local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["Stun Bot High Energy Warning Visual"] = {
286041,
},
["Sanguinated Feast Bunny Cosmetic"] = {
286049,
},
["Banquete Sanguinolento"] = {
287108,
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
286130,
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
["Engrenagem Azul"] = {
286226,
},
["Decreto da Luz"] = {
286231,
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
["Sinalizando Canhoneiros"] = {
286332,
},
["Salvaguarda do Gladiador"] = {
286342,
288756,
293809,
},
["Waiting: Enough for Now"] = {
286352,
},
["Amedrontado!"] = {
286363,
1233788,
},
["Canhão do Demolidor"] = {
286364,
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
286392,
326732,
},
["Evocar Ceifador"] = {
286398,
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
["Núcleo Necrótico"] = {
286431,
286433,
},
["Tempestade de Jade Rodopiante"] = {
286436,
},
["Oceano"] = {
286442,
286444,
},
["Combo Necrótico"] = {
286450,
289568,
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
["Ataque Energizado"] = {
286473,
},
["Peninha"] = {
302954,
},
["Stun Bot Death Visual"] = {
286479,
},
["Conversa: Basta por Ora"] = {
286485,
},
["Espíritos Harmoniosos"] = {
286487,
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
286579,
},
["Música da Ravina Brado Guerreiro da Aliança"] = {
286575,
},
["Crédito do Cetro Trocado"] = {
286578,
},
["Correndo para salvar a vida!"] = {
286583,
},
["Música da Preparação"] = {
286584,
},
["Dança de Chi-Ji"] = {
286586,
325201,
438439,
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
["Canalização do Portal da Exodar"] = {
286636,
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
["Gerar Núcleo de Energia"] = {
286702,
286712,
},
["Onicanalização Natural"] = {
286705,
},
["Varrição Mental"] = {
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
["Arremesso Periódico de Caixa"] = {
286781,
},
["Comandar Bwefya"] = {
286782,
},
["Munição de Azerita"] = {
286783,
286800,
286890,
286918,
},
["Cancel Conversation (DNT)"] = {
286787,
287458,
287479,
},
["Gume Pestilento"] = {
286802,
286803,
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
286834,
},
["Conversa: Reclamação"] = {
286839,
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
["Foguete Goblínico - Jogador (Lançamento Reverso)"] = {
286858,
},
["Cancelar Conversa: Reclamação"] = {
286859,
},
["Cascata Ressoante"] = {
286861,
286888,
},
["Bifocais Biônicos Sobretensos"] = {
286864,
},
["Tecnóculos Telescópicos Sobretensos"] = {
286867,
},
["Optovisores Ortogonais Sobretensos"] = {
286870,
},
["Supralupas Sintéticas Sobretensas"] = {
286873,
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
["Interagir (Evocar Bombardeiro Experimental do Relé)"] = {
286912,
},
["Drew Test"] = {
358608,
},
["Pedra Marítima do Alquimista"] = {
286921,
},
["Capitão Hartford"] = {
286924,
},
["Bombardeiro do Relé - Jogador (Lançamento Reverso)"] = {
286925,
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
["Tradição dos Barbabronze"] = {
286946,
290845,
},
["Tradição dos Sin'dorei"] = {
286948,
290839,
},
["Trovão Tectônico"] = {
286967,
286976,
},
["Crédito de Início do Rp"] = {
286950,
},
["Crédito de Conclusão do Rp"] = {
286951,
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
["Comandar Elemental da Água"] = {
286970,
},
["Impacto da Borrasca"] = {
286973,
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
["Gerar Visual do Escudo"] = {
287025,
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
["Fúria de Xuen"] = {
287062,
287063,
396166,
396167,
396168,
440833,
},
["Flechas Negras"] = {
287069,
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
1218155,
1303397,
},
["Comando de Xal'atath"] = {
287076,
},
["Membro da Brigada do Cidadão"] = {
287079,
},
["Fissura Congelada"] = {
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
287097,
},
["Domar Urso"] = {
287095,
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
},
["Teleporte Mal Calculado"] = {
287114,
},
["Consertos de Emergência"] = {
287118,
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
287157,
438302,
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
["Explosão do Cavalete de Munição"] = {
287168,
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
["Fogo da Artilharia do A.M.O.D."] = {
287228,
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
["Armamento do Protótipo"] = {
287246,
},
["Wavecrest Gryphon - Exit at End"] = {
287249,
},
["Yeti Amarrado"] = {
287252,
},
["Fulgor de Luz"] = {
287269,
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
287303,
287331,
287334,
377251,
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
465120,
465127,
465128,
466715,
469675,
469917,
1300670,
},
["Reino de N'Zoth"] = {
287298,
},
["Viragem da Maré"] = {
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
["Exército Tiki - Lançamento Reverso de Aura de Montaria (Ritual)"] = {
287327,
},
["Foguete de Defesa"] = {
287329,
287335,
},
["Fim Inevitável"] = {
287333,
288576,
454434,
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
1214936,
1233653,
1233864,
1260750,
},
["Revelação Súbita"] = {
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
["Examinador"] = {
287364,
287366,
287367,
287495,
288317,
288323,
},
["Fatia Sombria"] = {
361057,
362653,
362654,
},
["Poder Opressor"] = {
287370,
},
["Bastião da Força"] = {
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
["Túnel Caótico"] = {
287423,
},
["Máscara dos Espíritos"] = {
287429,
},
["Canalização do Portal de Luaprata"] = {
287432,
},
["Feixe Congelado"] = {
375573,
},
["Poção do Olho Desvelador"] = {
287447,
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
["Surto Anormal"] = {
287511,
},
["Casca Causticada"] = {
287520,
},
["Pacote de Explosivos"] = {
287530,
},
["Evocar Fúria da Maré"] = {
287536,
},
["Brejo Pestilento"] = {
287539,
288483,
},
["Lançar Praga"] = {
287541,
287542,
},
["Evocar Pestinídeo"] = {
287551,
287552,
287553,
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
287690,
},
["Misturas do Boticário"] = {
287633,
},
["Disparo em Linha"] = {
287632,
287666,
},
["Ping Jaina to Start RP Leaving Docks"] = {
287641,
},
["Rp Depart Event Trigger for Okri and Taelia"] = {
287647,
},
["Lâminas Ecoantes"] = {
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
287664,
287665,
287668,
287669,
287674,
},
["Punhos Turbo"] = {
287681,
},
["Forma de Naga"] = {
287684,
},
["Evocar Zekhan"] = {
287694,
287698,
},
["Crédito - Combustível Cheio"] = {
287695,
},
["Estratagema Superior"] = {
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
287801,
287802,
},
["Atenção de N'Zoth"] = {
287769,
301125,
},
["Reverter Ameaça"] = {
342928,
372163,
372204,
372215,
},
["Cai fora!"] = {
287772,
},
["Pulsar Arcânico"] = {
287784,
287790,
305179,
},
["Talismã Ankh Ancestral"] = {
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
["Luta ou Fuga"] = {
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
287830,
388491,
388496,
},
["Canhão Portátil Improvisado"] = {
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
290024,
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
319126,
},
["Frenesi Voldunai"] = {
287873,
},
["Inspiring Charge - End"] = {
287875,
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
},
["Potencialização Maior da Tempestade"] = {
287889,
},
["Queiminação!"] = {
287895,
},
["Apertando botão"] = {
287897,
287899,
},
["Varrida de Lâmina"] = {
287926,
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
["Tamborejar"] = {
287992,
1301398,
},
["Bruma Terrível"] = {
287994,
},
["Raptorzinho Zandalari"] = {
287996,
},
["Ascendido"] = {
287998,
296484,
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
["Aviah - Exit at End"] = {
288007,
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
295643,
},
["Jogador Entra na Masmorra"] = {
288025,
},
["Pão de Baga Selvagem"] = {
288027,
288028,
},
["Carne com Batata e Especiarias"] = {
288030,
288032,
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
["Elemental Jorrante"] = {
288045,
},
["Lançamento de Bloquear Feitiço da Mascote"] = {
288047,
},
["Gota de Água Ascendente"] = {
288052,
},
["Ferocidade Descontrolada"] = {
288060,
389603,
},
["Pilotar"] = {
288065,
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
288146,
288158,
288202,
302331,
},
["Aço Frio, Sangue Quente"] = {
288084,
288085,
288087,
383959,
383978,
},
["Meteoro do Caos"] = {
288081,
288082,
1220484,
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
289163,
},
["Lampejo para o Ponto de Intermissão"] = {
288096,
289886,
},
["Runogravura"] = {
288097,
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
["Bico Calcinante"] = {
466064,
1283541,
},
["Pensamento Veloz"] = {
288125,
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
["Colocar Lanterna"] = {
288155,
288157,
288512,
},
["G.A.N.A."] = {
288156,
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
["Marca da Tempestade"] = {
288190,
288192,
},
["Marca dos Mares"] = {
288191,
288195,
},
["Barganha de Bwonsamdi Cumprida"] = {
288194,
},
["Parar Manobrar Canhão"] = {
288208,
},
["Banda de Artilharia"] = {
288209,
},
["Ritualística dos Ritos da Morte"] = {
288217,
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
["Suprir Explosivos"] = {
288236,
},
["Controlador da Cria de Laminária"] = {
288245,
},
["Surpresa do Latafuso"] = {
288272,
},
["Vazamento de Vapor"] = {
288271,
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
["Chão Ártico"] = {
288408,
288409,
288510,
},
["Painel Solto"] = {
288299,
},
["Ossos Explosivos"] = {
288306,
288316,
288318,
},
["Vetor da Peste"] = {
288314,
1313767,
},
["Conserto do Teleporte"] = {
288326,
},
["Garra Pontiaguda de Kimbul"] = {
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
["Raio Glacial"] = {
288347,
288400,
300083,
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
["Evocar Mascote Mina Rastejante"] = {
288357,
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
["Definir Sanidade"] = {
288439,
},
["Precipitação de Gelo"] = {
288479,
288484,
},
["Doomsoul - Reverse Cast Ride Aura"] = {
288442,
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
["Alma Ruinosa à Solta!"] = {
288478,
},
["Sopro da Peste"] = {
315077,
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
["Quintin Cosmetic Cast"] = {
288498,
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
1232106,
},
["Cancel: Doomsoul Spells (Launch)"] = {
288514,
},
["Comida de Ravassauro"] = {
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
["Efeito da Morte"] = {
288542,
288556,
},
["Caos Dominado"] = {
288550,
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
["Corações"] = {
288594,
288607,
},
["Arcane Harpoon Visual Effect [DNT]"] = {
288596,
},
["Mapa de Patrulha da 7ª Legião"] = {
288605,
},
["Mapa de Patrulha da Brigada da Honra"] = {
288608,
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
},
["Glória da Alvorada"] = {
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
["Lança Estilhaçante"] = {
288665,
288799,
323056,
337124,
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
["Blink to Intermission Spot Center"] = {
288713,
},
["Queda Ígnea"] = {
288717,
384033,
384035,
384038,
406689,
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
["Evocar Fogo-fátuo Furioso"] = {
288737,
288738,
},
["Pedregulho Confinador"] = {
288739,
288741,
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
388112,
},
["Prancha de Nodoso"] = {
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
["Convocar Raptor"] = {
288828,
},
["Suporte Vital"] = {
288831,
},
["Canhão Devastador Mk. II"] = {
288832,
},
["Manezão do Mordidão"] = {
288835,
},
["Atirar Mercadorias"] = {
288840,
288842,
290355,
356706,
},
["Alma Reanimada"] = {
288844,
},
["Lâmina Rúnica Sangrenta"] = {
288845,
288846,
288847,
289347,
289348,
289349,
},
["Astúcia do Necromante"] = {
1278154,
},
["Jukebox de Meerah"] = {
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
["On Death Aura"] = {
288869,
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
["Alliance Army Charges (DNT)"] = {
288876,
},
["Hora da Colheita"] = {
288880,
288882,
363885,
363887,
364173,
367954,
},
["Macaco Morto-vivo"] = {
288900,
},
["Macaco Necrótico"] = {
288902,
},
["Macaco Mortal"] = {
288905,
},
["Horripilante"] = {
288915,
},
["Bate na Madeira"] = {
288923,
},
["Impacto Necrótico"] = {
305073,
334805,
345132,
345133,
345136,
},
["[DNT] Carry Toolbox"] = {
288929,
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
["Acender Fogueira de Acampamento"] = {
288945,
},
["Restaurar Sanidade"] = {
288946,
316459,
1226774,
},
["Conventículo Traiçoeiro"] = {
288964,
288981,
288989,
289007,
289014,
},
["Resiliência Mental"] = {
288961,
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
288997,
288999,
},
["[DNT] Create Conversation: To Drop-Off Point"] = {
288974,
},
["De Olhos Abertos"] = {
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
["Chamado do Cavalga-morcegos"] = {
289074,
289075,
},
["Evocar Balista"] = {
289076,
},
["The Arena Calls: On Aura Removed Start Quest"] = {
289081,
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
["Aro de Olho-de-kraken Marítimo"] = {
289179,
},
["Jaina RP Phase Change 01"] = {
289183,
},
["Capucho Sobressalente de Patrulheira Sombria"] = {
289184,
291147,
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
["Glaive Sombria"] = {
289202,
289204,
289205,
289206,
289207,
289295,
304404,
},
["Libertar Abominação"] = {
289203,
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
["Gol'Bolar Mine Aura"] = {
289278,
},
["RPPM Debug 1"] = {
289282,
},
["RPPM Debug 2"] = {
289286,
},
["RPPM Debug 3"] = {
289288,
},
["RPPM Debug 4"] = {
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
},
["Bestial Throw Target"] = {
289307,
},
["Glifo das Marés"] = {
289311,
},
["Estouro de Selvageria"] = {
289315,
},
["Estratégia de Saída"] = {
289323,
289324,
},
["Transformação de Elemental da Maré"] = {
289326,
},
["Unbound Water Elemental Transform"] = {
289328,
},
["Voo do Biela"] = {
289333,
289460,
},
["Resíduo de Mana"] = {
289336,
289338,
},
["Death of Rastakhan"] = {
289344,
},
["Glifo de Rastro da Tempestade"] = {
289351,
},
["Transformação do Elemental da Água Trovamare"] = {
289358,
},
["Despawn Shredder"] = {
289361,
},
["Invocação Pandêmica"] = {
386759,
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
["Fardo da Morte"] = {
289423,
},
["Imunidade a Atropelo"] = {
289426,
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
["Interagir (Evocar Lobo Guerreiro da Brigada da Honra WAT)"] = {
289477,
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
369538,
370780,
370803,
370806,
372926,
373438,
388601,
389104,
},
["Esplendor Incandescente"] = {
289523,
289590,
},
["Inteligência Incandescente"] = {
289524,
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
289532,
},
["Bufê de Café da Manhã da Presa de Ouro"] = {
289534,
290762,
},
["Tigela de Baiacu Chamejante"] = {
291106,
291121,
291122,
},
["Chuá"] = {
289540,
289541,
289543,
289544,
289546,
},
["Dragão oculto"] = {
289542,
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
["Saída de Emergência"] = {
289616,
1221540,
1222883,
1222887,
1271709,
1279785,
},
["Puxando o Grandão"] = {
289624,
},
["Finish Airship Showdown (DNT)"] = {
289628,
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
["Espadada"] = {
289636,
},
["[DNT] Bar Fill Aura"] = {
289643,
},
["Escudo Centelhante"] = {
289644,
},
["Lurker Attack Controller"] = {
289646,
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
["[DNT] Ulfar 02"] = {
289765,
},
["[DNT] Ulfar 03"] = {
289766,
},
["[DNT] Ulfar 04"] = {
289767,
},
["Peão Vivo"] = {
289773,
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
["Corrida de Grong"] = {
289819,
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
["Área da Missão da Minas Rastejante"] = {
289851,
},
["Carregado e Engatilhado"] = {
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
["Técnica Refinada"] = {
289872,
},
["Morte que Tudo Toca"] = {
289890,
289892,
},
["Abertura"] = {
289894,
363159,
461486,
461749,
466220,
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
["Player Test"] = {
289942,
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
289999,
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
},
["Cancelamento do Voo do Biela"] = {
290034,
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
["Confinamento da Luz"] = {
290093,
290096,
290100,
290101,
290102,
290103,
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
["Rp Start Credit"] = {
290135,
},
["Boss Emote Passed Points 0 @ Zone [DNT]"] = {
290137,
},
["Cancel Vehicle Auras + Teleport"] = {
290147,
},
["Rojão do Orgulho do Leão"] = {
300368,
307956,
},
["Transmorfador Etéreo"] = {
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
},
["Praga do Fogo"] = {
290212,
},
["Floração Integral"] = {
421419,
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
1242597,
1271199,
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
290235,
},
["Caminho Dourado"] = {
290244,
339114,
377128,
},
["Jóquei de Mecanoide"] = {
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
290283,
},
["Fúria da Guerreira da Noite"] = {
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
["Coroa da Opulência"] = {
290334,
},
["Sabor da Vitória"] = {
290337,
290340,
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
290397,
},
["Love Heart [DNT]"] = {
290368,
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
},
["Tradição dos Shu'halo"] = {
290470,
291621,
},
["Chouriço de Boralus"] = {
290471,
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
290790,
291140,
291141,
},
["Ancient Shrine Summon Trigger"] = {
290499,
},
["Espectral"] = {
290506,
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
},
["Flag Quest - Battletorn Blue"] = {
290520,
},
["Eletrozapeador 5000"] = {
290524,
290560,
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
["[DNT] Soggoth Aggro Whisper"] = {
290569,
},
["Peças Perdidas"] = {
290576,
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
300892,
},
["Arma 4"] = {
290611,
},
["Kneel + Use"] = {
290590,
},
["Reenergiza-robô"] = {
290594,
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
356716,
},
["[DNT] Quest Highlight"] = {
290607,
292026,
},
["Teleport [DNT]"] = {
290613,
290614,
290615,
290616,
304999,
325122,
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
397458,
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
447211,
448076,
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
["Decaimento Alastrante"] = {
332125,
},
["Uivo Debilitante"] = {
290626,
},
["Lançador de Fogos de Artifício de Azerita"] = {
291134,
},
["Terra"] = {
290630,
405656,
405657,
427817,
448534,
448541,
449270,
449272,
449291,
449882,
449883,
449884,
450031,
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
},
["Estandarte de Guerra de Reagrupamento"] = {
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
["Trigger Player Mirroring"] = {
290647,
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
["Quest Credit: Meet Magni in Nazmir"] = {
290795,
},
["AI Cast Quest Credit: Meet Magni in Nazmir"] = {
290796,
},
["Tutorial - Camera (DNT)"] = {
290798,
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
["Spark Bot Complete (DNT)"] = {
290882,
},
["Poder Limitado"] = {
290888,
},
["Assento no Julgamento"] = {
290891,
},
["Entalhe"] = {
290896,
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
["[DNT] Solving"] = {
291088,
},
["Supralupas Sintéticas Imbuídas"] = {
291089,
},
["Tecnóculos Telescópicos Imbuídos"] = {
291091,
},
["Bifocais Biônicos Imbuídos"] = {
291093,
},
["Optovisores Ortogonais Imbuídos"] = {
291095,
},
["[DNT] Cancel Vehicle"] = {
291097,
1225020,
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
["Examinar Robô"] = {
291192,
},
["Ação de Giro"] = {
291194,
},
["Carregado com Eletricidade"] = {
291196,
},
["Janela de Construção: Estação de Recarga 1"] = {
291197,
},
["Cosmético - Corvo com Pergaminho"] = {
291201,
},
["Mecanolobo Abatido"] = {
291204,
291205,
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
["Therazane Capture Cosmetic"] = {
291302,
},
["Anvil and Ormhun Captured - Quest Complete"] = {
291303,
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
291438,
409613,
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
291475,
291476,
291477,
291479,
291480,
},
["Gas Trap"] = {
291482,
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
291554,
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
["Remove Aura-Learn Special Recipes - The Beat Goes On (DNT)"] = {
291536,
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
["Add Key (DNT)"] = {
291550,
},
["Ruptura da Tempestade"] = {
291558,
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
295904,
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
["Evocar Orbe de Plasma"] = {
291837,
},
["Recalibrar"] = {
296243,
302377,
302378,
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
292064,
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
302183,
302195,
302199,
419926,
419929,
419930,
419931,
473650,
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
["Follow Shaw"] = {
292145,
},
["Clonar Nola"] = {
292147,
},
["Play Scene ZDB"] = {
292153,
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
292261,
},
["Atirar Casco de Tartaruga"] = {
292263,
292287,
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
292353,
292367,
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
},
["Abraço de Bwonsamdi"] = {
292360,
},
["Abraço de Pa'kul"] = {
292361,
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
["Cheirassangue"] = {
292441,
292442,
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
292566,
292570,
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
["Forçar Especialização"] = {
292644,
},
["BM Spec Confirmation Dialogue"] = {
292645,
},
["Tempestade Nímbus"] = {
292648,
295157,
},
["Extração"] = {
292649,
385032,
400315,
400841,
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
["Formação"] = {
292661,
359199,
412321,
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
467787,
467788,
},
["Contribuir com Moeda (75) - Tutorial da Perfuratriz"] = {
292676,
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
["Delormi Close Portal (DNT)"] = {
292765,
},
["A Stitch in Time - Delormi Mend Rift (DNT)"] = {
292766,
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
["Reiniciar o Temporizador"] = {
292809,
},
["Migração dos Caranguejos"] = {
292811,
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
1216901,
},
["[DNT] Failsafe Rowboat"] = {
292830,
},
["[DNT] Rowboat Failsafe"] = {
292832,
292833,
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
["Sistema Sobrecarregado!"] = {
292915,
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
["Cosmetic Spirit Hold - Giant"] = {
292941,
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
["Água Eletrificada"] = {
292964,
303471,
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
["Manifestação Atroz - Emergir"] = {
292973,
},
["Fluxo da Sala"] = {
292978,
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
["Baú da Armaria"] = {
293018,
},
["Presente Imorredouro de Azeroth"] = {
293019,
294650,
294653,
294655,
295872,
298080,
298081,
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
303846,
308205,
347943,
352100,
},
["Resistência de Obleron x3"] = {
293027,
},
["Proteção Irredutível"] = {
299544,
},
["Invocação da Mãe da Vida"] = {
299520,
299521,
},
["Julgamento de Gnomecan"] = {
293033,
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
1224809,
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
["Fanatismo Neonato"] = {
293503,
},
["Nível 6"] = {
293508,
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
["Rastro de Fogo"] = {
293594,
393537,
393539,
393546,
393548,
393567,
},
["Comunhão com Eluna"] = {
293603,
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
["Agitando a Água"] = {
293656,
},
["Autonomia Neural"] = {
293664,
},
["Centelha Cerceante"] = {
293666,
293830,
293835,
293841,
},
["Desaparecimento do Óculus"] = {
293668,
},
["Lâmina Encadeada"] = {
293670,
},
["Óculos de Peixes Secretos"] = {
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
["Som da Montanha-russa - Limpar Tudo"] = {
293797,
},
["Teleporte para Forte da Vitória"] = {
293799,
},
["Teleporte para Guarda de Camporrubro"] = {
293800,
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
293923,
359565,
369297,
396187,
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
["Escalonar!"] = {
293862,
},
["Leaving Spell Ping"] = {
293863,
},
["Comunhão com a Mãe Terra"] = {
293864,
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
["Na Armaria"] = {
293950,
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
["Robô Morto"] = {
294054,
},
["Teleportar Para Fora da Estrada Onírica Esmeralda"] = {
294057,
},
["Foguetes Altamente Explosivos"] = {
294098,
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
294095,
294099,
},
["N-RG1A-100 - Dano Periódico"] = {
294097,
},
["Sangue drenado"] = {
294100,
328897,
},
["[DNT] Communing with Jani Clean-up"] = {
294106,
},
["Mandíbulas Metálicas"] = {
294107,
298894,
331548,
},
["Tapar Fenda"] = {
294116,
294118,
294125,
294132,
294595,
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
},
["Poder Primevo: Rapidez do Felino"] = {
294142,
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
["Portal para a Realidade"] = {
294166,
},
["Poder Primevo"] = {
294168,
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
["Saída de Vapor Ocultante"] = {
294198,
294201,
294212,
294215,
294267,
294270,
294272,
},
["Hidratação"] = {
294203,
365873,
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
["Protocolo da Espinha de Ferro"] = {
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
294710,
294712,
295535,
295538,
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
["[DNT] Working"] = {
294268,
294269,
294528,
},
["Carregar Caixote (Gnomo)"] = {
294281,
},
["Salto com Garras"] = {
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
294541,
294993,
295002,
297100,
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
["Levar para Casa"] = {
294381,
295555,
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
},
["Orbe do Términus"] = {
294410,
},
["Tubarão Terrestre G99.99"] = {
294420,
},
["Enchants - Weapon - Axe - LIA"] = {
294421,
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
["Ameaça Detectada"] = {
294455,
294739,
294740,
401078,
},
["Embelezar"] = {
294459,
294467,
},
["Sendo Arrastado"] = {
294461,
317436,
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
},
["Alvo Disponível"] = {
294489,
294490,
344516,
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
391572,
},
["Evocar Saltídeos"] = {
294501,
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
["[DNT] Chained"] = {
294520,
294521,
326527,
326529,
342630,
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
["Tempestade de Chaves"] = {
294554,
294556,
294558,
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
["PvP Rune Cooldown Reset Visual"] = {
294566,
},
["Presença Rejuvenescedora de Mylune"] = {
294567,
},
["Primeiro Dia"] = {
294570,
},
["Controlador da Sala do Portal"] = {
294574,
},
["Travessia da Fenda"] = {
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
303842,
347944,
352102,
},
["Salto de Hati"] = {
294580,
},
["Deu errado!"] = {
294585,
},
["Boiling Cauldron Cosmetic - Zandalar"] = {
294589,
},
["Ventos de Obleron"] = {
303844,
347945,
358020,
},
["Talismã de Obleron"] = {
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
["Efemeridade de Obleron"] = {
303847,
347947,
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
294608,
294618,
294647,
295007,
298681,
308159,
},
["Peçonha de Obleron"] = {
303843,
347948,
358015,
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
["Criar Consumível"] = {
294624,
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
["Phase: Guards Pre-Rescue"] = {
294635,
},
["Phase: Guards Post-Rescue"] = {
294636,
},
["Cosmetic - Custom Spell 01 Loop Aura"] = {
294641,
},
["Evocar Catador de Dragatralha"] = {
294644,
},
["Brutamontes Preparado"] = {
294646,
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
["Domar Hati"] = {
294672,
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
295285,
},
["Imbuir Coração de Azeroth"] = {
294718,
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
},
["Manoplas de Placa do Combatente Notório"] = {
294751,
},
["Grevas de Placa do Combatente Notório"] = {
294754,
},
["Escudo do Combatente Notório"] = {
294757,
},
["Cinta de Placa do Combatente Notório"] = {
294760,
},
["Guarda-braços de Placa do Combatente Notório"] = {
294763,
},
["Alfanje do Combatente Notório"] = {
294766,
},
["Quebra-deque do Combatente Notório"] = {
294769,
},
["Magilâmina do Combatente Notório"] = {
294772,
},
["Estoque do Combatente Notório"] = {
294775,
},
["Arma de Haste do Combatente Notório"] = {
294778,
},
["Cetro Mágico do Combatente Notório"] = {
294781,
},
["Abotocador do Combatente Notório"] = {
294784,
},
["Destruidor de Tempestaço do Combatente Notório"] = {
294787,
},
["Receptáculo Cinzelado do Combatente Notório"] = {
294790,
},
["Cajado Intuitivo do Combatente Notório"] = {
294793,
},
["Botinas de Couro do Combatente Notório"] = {
294796,
},
["Manoplas de Couro do Combatente Notório"] = {
294799,
},
["Perneiras de Couro do Combatente Notório"] = {
294802,
},
["Cinta de Couro do Combatente Notório"] = {
294805,
},
["Guarda-braços de Couro do Combatente Notório"] = {
294808,
},
["Botinas de Malha do Combatente Notório"] = {
294811,
},
["Manoplas de Malha do Combatente Notório"] = {
294814,
},
["Perneiras de Malha do Combatente Notório"] = {
294817,
},
["Cinta de Malha do Combatente Notório"] = {
294820,
},
["Guarda-braços de Malha do Combatente Notório"] = {
294823,
},
["Arco do Combatente Notório"] = {
294826,
},
["Manto de Cetim do Combatente Notório"] = {
294829,
},
["Botas de Cetim do Combatente Notório"] = {
294832,
},
["Meias-luvas de Cetim do Combatente Notório"] = {
294835,
},
["Calças de Cetim do Combatente Notório"] = {
294838,
},
["Cinto de Cetim do Combatente Notório"] = {
294841,
},
["Braçadeiras de Cetim do Combatente Notório"] = {
294844,
},
["Cápsula Telúrica"] = {
294849,
403681,
},
["Planta Imperceptível"] = {
294850,
},
["Silenciador"] = {
294852,
},
["Ativar Planta"] = {
294853,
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
},
["Faíscas de Defeito"] = {
300156,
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
294910,
294919,
294920,
294922,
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
294945,
294946,
295306,
295307,
},
["Chumbo Pesado"] = {
294927,
},
["Pérola de Mana Instável"] = {
294935,
294965,
294979,
295003,
295004,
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
388103,
465224,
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
["Geleia de Água-viva"] = {
294986,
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
["Sobrecarga de Azerita"] = {
295019,
299990,
},
["Perscrutação"] = {
295022,
},
["Acovardamento do Ferreiro"] = {
295033,
},
["[DNT] Pilot Boat"] = {
295036,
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
["Evocar Oceano Hipercomprimido"] = {
296238,
424067,
424071,
},
["Toque do Sempiterno"] = {
295046,
295048,
295098,
295119,
295129,
295308,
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
["[DNT] Flower"] = {
295111,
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
["Neutralizar Ameaça"] = {
295128,
295130,
},
["Vitalidade Drenada"] = {
295134,
},
["[DNT] Fire Bow at Target"] = {
295135,
},
["Barragem Sobrepujante"] = {
295138,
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
["Passofundo"] = {
295167,
295221,
},
["Ressonância da Veia do Mundo"] = {
295206,
295210,
298628,
299334,
313310,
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
},
["Janela de Construção: Torreta Lança-chamas 2"] = {
295191,
},
["Janela de Construção: Torreta Lança-chamas 3"] = {
295192,
},
["Pacto Imortal"] = {
295608,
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
["Essência da Íris Focalizadora"] = {
295253,
},
["Maré Arrebatadora"] = {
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
298094,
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
["Chama do Caos"] = {
295318,
},
["Ascendendo"] = {
295319,
},
["Kill Credit: Brinestone Shards collected"] = {
295322,
},
["[DNT] Ascension"] = {
295329,
},
["Teleporte para os Salões Escarlates"] = {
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
295376,
295377,
295378,
295379,
295380,
299349,
299353,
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
295392,
},
["Brush With Death - Scene Complete/Canceled (DNT)"] = {
295400,
},
["Impacto do Escudo da Terra"] = {
295407,
},
["Presente Insidioso"] = {
295408,
295504,
295505,
297572,
},
["Proteção do Marinheiro"] = {
295423,
},
["Peçonha Transbordante"] = {
295421,
},
["Teleporte: Gol Koval"] = {
295424,
},
["Emergência de Tinta"] = {
295448,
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
["Vigor Efêmero"] = {
295431,
},
["Detector de Robochave"] = {
295434,
},
["Recuperando Arpão"] = {
295435,
},
["Amarra Mental"] = {
295498,
295539,
295550,
},
["Dor Fantasma"] = {
296154,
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
["[DNT] Grant Rep + Flag Tracking Quest"] = {
295466,
},
["Tarragrue Cosmetic"] = {
295467,
},
["Rei da Montanha"] = {
295470,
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
["Torre Acima"] = {
295518,
305167,
320688,
320967,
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
296415,
},
["Baú da Gorja"] = {
295627,
295628,
295629,
295630,
},
["Pilhar"] = {
295637,
362928,
434747,
},
["Equipar-se com Escudo"] = {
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
},
["Choose Sword or Staff (DNT)"] = {
295653,
},
["Aura da Misericórdia"] = {
295654,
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
["Criar Ativação em Área do Bônus da Runa de Aceleração"] = {
295663,
},
["Escolher 3 Armas"] = {
295665,
},
["Visão Ardente de N'Zoth"] = {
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
},
["Barreira de Anulação"] = {
295749,
295750,
295842,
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
},
["[DNT] Beacon Participation"] = {
295797,
295798,
},
["Pré-ocultamento de Interface"] = {
295801,
},
["[DNT] Credit - Beacon 01"] = {
295802,
},
["Cena Cancelada, Ativar Tudo"] = {
295806,
},
["Corroded Coilbearer Visual"] = {
295813,
},
["Corroded Coilbot Visual"] = {
295820,
},
["Post Intro Conversation"] = {
295824,
315773,
318334,
318432,
},
["Corrente Arquejante"] = {
298413,
298421,
305048,
305857,
307167,
307224,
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
299354,
299357,
302352,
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
433042,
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
["Ratoeiras"] = {
295942,
295943,
295944,
},
["Fluido Coruscasca"] = {
295949,
},
["Marcador de Caminhada Temporal de Warlords"] = {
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
308204,
},
["Killing Time - Begin Boss Fight (DNT)"] = {
295968,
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
["Coroa da Obstinação"] = {
295997,
308203,
},
["Obstinação"] = {
295998,
385427,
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
["Clima Chuvoso"] = {
296026,
},
["Recarregar Cristal"] = {
296027,
},
["Blitz do Conquistador"] = {
296438,
},
["Arconte da Justiça"] = {
296441,
},
["Invocar Armamentos"] = {
296440,
},
["Carapaça Guardiã"] = {
299542,
},
["Golpe Arrebatador"] = {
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
299523,
},
["Artífice do Tempo"] = {
299518,
299519,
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
["Cosmético - Aura de Pesadelo"] = {
296093,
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
["Boss Spawn - Sound Only"] = {
296134,
319958,
319959,
319960,
344970,
},
["Poço da Existência"] = {
298305,
298346,
298348,
298349,
299530,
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
296145,
},
["Depósito de Osmenita"] = {
296147,
296149,
},
["Impacto de Ventilação"] = {
299957,
299960,
299961,
299962,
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
["Circle Test"] = {
296153,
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
["Míssil de Metal Raro (Peças Sobressalentes) 1"] = {
296171,
},
["General Trigger 17 to Dogs [DNT]"] = {
296173,
},
["Arremessar Fruto"] = {
296174,
},
["Carregar Barril (Azerita) Ajoelhado"] = {
296175,
},
["Carregar Azerita Ajoelhado"] = {
296180,
},
["Míssil de Metal Raro 1"] = {
296187,
296311,
},
["Carregar Pilha de Bombas Ajoelhado"] = {
296188,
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
299529,
},
["Mochila Voadora (Só Chamas)"] = {
296198,
},
["Cancel All Carry Auras"] = {
296205,
},
["Essência do Coração"] = {
296208,
298554,
},
["Robô Sentinela"] = {
296218,
296219,
296227,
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
299559,
299560,
},
["Explosão Verde"] = {
296224,
},
["Suco"] = {
296226,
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
296897,
},
["Empurrão de Dá uma ajudinha, irmão?"] = {
296256,
},
["Large Tesla Coils Area Trigger and Periodic"] = {
296258,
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
["Evocar Elementais Corrompidos"] = {
296283,
296293,
296312,
},
["Botão de Evocar"] = {
296285,
},
["Play Scene To Announce Boss Fight Start"] = {
296287,
},
["Acúmulo de Raiva"] = {
296289,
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
["Ejetar!!"] = {
296308,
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
298130,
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
["Uivo de Fúria"] = {
296356,
},
["Maintain Summon Guardian - Avatar of Sacrifice (DNT)"] = {
296357,
},
["Patrulhando o Palácio"] = {
296360,
},
["Totem of Concealment Trigger [DNT]"] = {
296370,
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
["Carga da Barra de Energia da Bobina de Tesla Grande"] = {
296384,
},
["Receptor de Rádio Criptografado"] = {
296386,
},
["Rádio Descartável"] = {
296387,
},
["Play Exit RTC (horde) [DNT]"] = {
296394,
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
["Evocar Hidromante Pinassangre"] = {
296425,
},
["Está Ficando Bonito"] = {
296429,
},
["Evocar Caranguejo"] = {
296431,
},
["Alfanjes"] = {
296436,
},
["Abraço dos Loas"] = {
296451,
},
["Perseguição Voraz"] = {
296452,
403039,
426662,
426663,
},
["Sumir de Vez"] = {
341907,
341918,
},
["Greasemonkey Skysneaker - Player (Reverse Cast)"] = {
296461,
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
313892,
},
["Alteração Binária do Clima"] = {
296486,
296574,
},
["Legado da Umbralâmina"] = {
313836,
},
["Legado do Grão-lorde"] = {
313843,
},
["Legado do Senhor da Batalha"] = {
313857,
},
["Legado do Matador"] = {
313821,
},
["Legado do Senhor da Morte"] = {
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
["Crescimento de Coral"] = {
296534,
296554,
296556,
296569,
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
["Escudo do Poder"] = {
296571,
},
["Destroying Tumor Credit"] = {
296572,
},
["PvP Rune Rejuv Visual (New)"] = {
296579,
},
["PvP Rune Berserking Visual (New)"] = {
296582,
},
["PvP Rune Speed Visual (New)"] = {
296583,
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
["Expresso do Tubarão Baleia"] = {
296594,
305379,
},
["CAREK-371"] = {
296595,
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
["Gral Entra"] = {
296621,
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
360521,
370297,
370299,
405896,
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
["Controlando Vigia"] = {
296649,
296652,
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
296671,
404819,
404829,
},
["Mover Barra"] = {
296666,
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
["Separação de Poder"] = {
296716,
},
["8.2 Junkyard Dungeon - Teleport Effect"] = {
296719,
},
["Interagir (Evocar Disco do Guardião)"] = {
296720,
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
["[DNT] Solar Channel Directed"] = {
296727,
},
["Sheza's Prized Leather - Aggressive Faction (DNT)"] = {
296728,
},
["Erupção Venenosa"] = {
391539,
391611,
},
["Teleporte: Pico do Pináculo"] = {
296730,
297103,
},
["Curar Geomante"] = {
296749,
},
["Destruidor de Sanidade"] = {
296756,
},
["Aprimorar Item"] = {
301701,
301772,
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
296854,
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
["Escolhido do Rei Sol"] = {
296779,
},
["Evocar Yu'lon"] = {
296783,
},
["Mecaciclo Modelo W"] = {
304162,
},
["Cancel Mechaspider - Test Drive"] = {
296789,
},
["Sapatos de Montaria Infláveis"] = {
296790,
296863,
301413,
},
["Favor de Chi-Ji"] = {
296793,
299726,
},
["Chamas da Esperança"] = {
296794,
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
["Evocar Chi-Ji"] = {
296802,
},
["Estandarte de Batalha dos Ramkahen"] = {
296804,
296808,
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
["Almamorta"] = {
296835,
},
["Barda Confortável do Cavalgante"] = {
296837,
299293,
301411,
324735,
},
["Check Repair Cost (DNT)"] = {
296843,
},
["Engrenagem Consertada"] = {
296845,
},
["Aura Opressora"] = {
296846,
},
["Veredito Fanático"] = {
296850,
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
["Azerita Arqueante"] = {
296930,
296938,
296939,
296940,
296941,
296942,
296943,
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
},
["Devastado"] = {
297012,
313985,
1304948,
},
["Eco da Alma"] = {
297025,
297026,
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
},
["Refeição Alimentadora Nutritiva de Geração Otimizada"] = {
297105,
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
["Elixires de Slen"] = {
297067,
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
297075,
297077,
},
["Big Meca do Meca Donaldo"] = {
297078,
297079,
},
["Batata Canoa Assada"] = {
297081,
297082,
},
["Risole Frito no Abi'sal"] = {
297084,
297085,
},
["Carnisseca"] = {
297087,
297088,
},
["Sela-quedas"] = {
297090,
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
297120,
297122,
298182,
298183,
298273,
298277,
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
["Amuleto Abandonado"] = {
297154,
},
["Varinha do Caos"] = {
297155,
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
297191,
},
["Mente Perdida"] = {
297176,
302896,
316864,
316865,
319927,
322092,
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
["Incineração Volátil"] = {
297202,
313271,
},
["Vincular os Ímpios"] = {
297207,
297211,
297214,
297221,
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
["Surto da Maré"] = {
297594,
},
["[DNT] Charge Barrier"] = {
297235,
},
["Beijo Sombrio"] = {
297236,
},
["Coral Regenerativo"] = {
297238,
302836,
302844,
302851,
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
},
["Mente Perdida foi Coletada"] = {
297247,
},
["[DNT] AI Cast Ping"] = {
297253,
},
["Fome sem Fim"] = {
297294,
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
["Push Conversation"] = {
297317,
},
["Estouro Zeloso"] = {
297319,
297320,
297323,
},
["Estouro Violento"] = {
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
297546,
297547,
298184,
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
297542,
297544,
298185,
310530,
316007,
},
["Chaves dos Grilhões"] = {
297413,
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
390530,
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
297579,
},
["Estado de Gnomecânico"] = {
297581,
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
303121,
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
["Placas de Casco do Passo Leve"] = {
297729,
301412,
},
["Mochila-foguete de Ferrúgia"] = {
297735,
},
["Caminhante das Águas dos Pescadores"] = {
297744,
297871,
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
297851,
301947,
301949,
},
["Ferramentas Encantadas de Ladrões"] = {
297833,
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
["Disparo de Sucata Incandescente"] = {
297855,
},
["Evocar Canhão de Sucata"] = {
297856,
},
["Projétil de Sucata"] = {
297858,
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
["Coração Amaldiçoado"] = {
297898,
297900,
342239,
343416,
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
["Evocar Escolta Kyriana"] = {
297967,
297968,
},
["Eye of Fire Scene (DNT)"] = {
297973,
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
360092,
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
297994,
},
["Pacto da Versatilidade"] = {
297991,
},
["Pacto da Maestria"] = {
298001,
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
["Pacto do Acerto Crítico"] = {
298010,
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
["Tracking Quest Complete - Weapon - Special Delivery"] = {
298032,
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
299411,
},
["Poder Resplandecente"] = {
298072,
},
["Linfa Gotejante"] = {
298077,
298100,
298102,
298103,
299095,
305225,
305227,
},
["Evocar Shaw"] = {
298089,
},
["Aura Segura Oculta de Entrem em Formação"] = {
298090,
},
["Cancelar Manter Evocações"] = {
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
["Small Fire (Cosmetic) (Smaller)"] = {
298099,
},
["Gêiser Instável"] = {
298106,
},
["Bunny Kill"] = {
298108,
},
["Zagaia"] = {
298110,
298113,
298114,
},
["Orbe Marítimo"] = {
298111,
298116,
},
["Orbes de Raios"] = {
298132,
},
["Cobertura de Visgo"] = {
298125,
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
374206,
374207,
},
["Caixa de Batalha"] = {
298137,
},
["Insígnia da Resistência Ferrúgia"] = {
298138,
},
["Requisições de Ferrúgia"] = {
298140,
},
["Sub-rotina: Otimização"] = {
298141,
},
["Zin'antida"] = {
298142,
298144,
},
["Ping Squirt Bot"] = {
298145,
298216,
},
["Poção de Batalha Superior da Agilidade"] = {
298729,
298730,
},
["Poção de Batalha Superior do Intelecto"] = {
298741,
298742,
},
["Poção de Batalha Superior do Vigor"] = {
298747,
298748,
},
["Poção de Batalha Superior da Força"] = {
298750,
298751,
},
["Poção Superior de Pele de Aço"] = {
298734,
298735,
},
["Poção de Reconstituição"] = {
298737,
298738,
},
["[DNT] Sausage Tracking"] = {
298162,
303207,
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
298203,
},
["Área da Luta"] = {
298195,
354030,
},
["Corrida dos Murlocs!"] = {
298206,
},
["Coberto de Cartas"] = {
298211,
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
298726,
298727,
},
["Efeito de Congelamento de Visão"] = {
298226,
},
["Vision Arc Area Trigger"] = {
298227,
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
["Poção de Determinação Focada"] = {
298744,
298745,
},
["Lança Carregada"] = {
298320,
298422,
301078,
321009,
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
["Memória de Sonhos Lúcidos"] = {
298357,
298376,
298377,
299372,
299374,
300120,
303399,
303412,
},
["Luz Bioluminescente"] = {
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
["Send Event - Group Splits Up"] = {
298374,
},
["[DNT] Reset Chowdown"] = {
298392,
},
["Indulgência Sombria"] = {
298394,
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
["Esmagar Ovo"] = {
298426,
},
["Salpico Amniótico"] = {
298465,
305246,
},
["Inteligência do Maquinista"] = {
300693,
300718,
300761,
300762,
300769,
},
["Restauração Oceânica"] = {
298437,
298512,
300786,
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
["[DNT] Arcane State"] = {
298470,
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
["Atirar Lixo"] = {
298485,
298491,
300525,
324127,
324129,
324147,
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
["[DNT] Ping Kalec 4"] = {
298507,
},
["Exaustão Externa"] = {
298508,
298509,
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
["Poder do Racha-mundos"] = {
298568,
},
["Energizar Proteção Ancestral"] = {
298567,
},
["Alma Drenada"] = {
298569,
},
["Arma de Sucata de Trogg 4"] = {
298570,
},
["Tempestade Tectônica"] = {
298572,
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
384904,
386547,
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
["Olhar de Zharessa"] = {
298599,
299413,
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
["Maré Revigorante"] = {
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
304465,
},
["[DNT] Skeleton Break"] = {
298720,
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
385971,
385974,
386544,
387691,
396817,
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
["Profanar Proteção"] = {
298822,
298824,
298825,
298868,
},
["Dispositivo Antigravitacional de Emergência"] = {
298823,
},
["Conceder Ânimus a Krelun"] = {
298827,
},
["Krelun"] = {
298828,
},
["Conversão do Caos"] = {
298829,
},
["Ataque de Dragão Concluído"] = {
298830,
},
["Translado Elétrico"] = {
298833,
298881,
298882,
298888,
298889,
298890,
},
["Excursão Final"] = {
298834,
298944,
299125,
},
["Frasco Maior das Correntes Marítimas"] = {
298842,
298843,
},
["Frasco Maior das Profundezas Infinitas"] = {
298846,
298847,
},
["Frasco Maior do Horizonte Vasto"] = {
298850,
298851,
},
["Frasco Maior da Correnteza"] = {
298853,
298854,
},
["Apêndices Açoitadores"] = {
298857,
312258,
},
["Caldeirão Místico Maior"] = {
298860,
298862,
298863,
},
["Pranto Lastimoso"] = {
298872,
298876,
},
["BfA 8.2 Patch Quest Launch"] = {
298879,
},
["Gila Cruzalinha - Tomando Notas"] = {
298880,
},
["Cifra do Clarividente"] = {
298883,
},
["Invocação do Clarividente"] = {
298885,
},
["Mito do Clarividente"] = {
298886,
},
["Ultimato do Clarividente"] = {
298887,
},
["Labareda Avassaladora"] = {
298963,
},
["Temp Scene (DNT)"] = {
298896,
},
["Tranco"] = {
299112,
},
["Rodar!"] = {
298898,
298900,
},
["Light Fog (DNT)"] = {
298899,
},
["Socapa Necrótica"] = {
298906,
},
["Ventos da Resistência"] = {
298910,
},
["Choque Derretido"] = {
298911,
},
["Trituração em Massa de Zin'antida"] = {
298927,
},
["Identificar Amigo/Inimigo"] = {
298928,
},
["Tinta Castanha"] = {
298929,
},
["Ativa a Forja do Coração de Azeroth"] = {
298931,
},
["Tampar"] = {
298933,
},
["Aparência de Elemental"] = {
298934,
},
["Evocar Guardiã Ralia"] = {
298937,
},
["Lacrar Barreira de Fogo"] = {
298939,
},
["Ranca-porca"] = {
298940,
298942,
},
["Enviar Ping a Ruperto e Ralia"] = {
298941,
},
["Estouro Vaporoso"] = {
298943,
},
["Estalo da Patola"] = {
298945,
},
["Atropelamento"] = {
298947,
298957,
},
["Resistores Eletromagnéticos"] = {
298950,
},
["Ventania Envolvente"] = {
298951,
},
["Frenesi das Feras"] = {
298954,
},
["Erupção Cáustica"] = {
358058,
358059,
358060,
373927,
395363,
449033,
449034,
},
["Reivindicando..."] = {
298962,
298967,
298987,
300844,
300845,
300846,
},
["Pristy - Advice - Polite (JDA)"] = {
298964,
},
["Casco-de-batalha Endurecido"] = {
298966,
298968,
},
["Pristy - Advice - Angry (JDA)"] = {
298970,
},
["Filme de Introdução de Nazjatar"] = {
298972,
298976,
299078,
299079,
299081,
},
["Segurar Richter"] = {
298973,
},
["Christy - Advice - Polite (JDA)"] = {
298980,
},
["Christy - Advice - Angry (JDA)"] = {
298981,
},
["Prince - Advice - Polite (JDA)"] = {
298982,
},
["Prince - Advice - Angry (JDA)"] = {
298983,
},
["Céu Submerso"] = {
298988,
},
["Chamando Profundezas"] = {
298989,
298990,
},
["Purificados pelo Fogo"] = {
298991,
},
["Pedra do Alquimista Abissal"] = {
298995,
},
["Guarda-pernas de Osmenita"] = {
298998,
},
["Cinturão de Osmenita"] = {
299001,
},
["Supralupas Sintéticas Abissais"] = {
299004,
},
["Tecnóculos Telescópicos Abissais"] = {
299007,
},
["Bifocais Biônicos Abissais"] = {
299010,
},
["Optovisores Ortogonais Abissais"] = {
299013,
},
["Aro de Olho-de-leviatã"] = {
299016,
},
["Botas de Couro Desencavadas"] = {
299019,
},
["Perneiras de Couro Desencavadas"] = {
299022,
},
["Botas Galgarroca"] = {
299025,
},
["Grevas Galgarroca"] = {
299028,
},
["Luvas de Seda-marinha Dourados"] = {
299031,
},
["Calções de Seda-marinha Dourados"] = {
299034,
},
["Construction - Gears Visual - Flame Turret"] = {
299044,
},
["Construction - Gears Visual - Launch Pad"] = {
299045,
},
["Scene Linger (DNT)"] = {
299052,
305665,
306153,
306288,
344301,
344303,
344385,
344934,
354006,
357533,
361474,
},
["Análise de Trajetória"] = {
299054,
},
["Olho Atento"] = {
299066,
},
["Encantar Águas"] = {
299068,
299069,
299272,
},
["Atraso de Cena"] = {
299070,
},
["Abandonar M:56043"] = {
299071,
299073,
299074,
},
["Seguir em Frente"] = {
299077,
},
["[DNT] 8.1.5 Outland Shadowmoon Valley Hotfix for Kul Tiran Netherwing Rep Bug WOW8-91333 (ELM)"] = {
299082,
},
["Controle Territorial"] = {
299090,
},
["Voo para Revendreth"] = {
299092,
344599,
},
["Claque-claque Tremespinha"] = {
299100,
},
["Gerador de Buraco de Minhoca: Kul Tiraz"] = {
299105,
},
["Gerador de Buraco de Minhoca: Zandalar"] = {
299106,
},
["Abandonar M:56044"] = {
299116,
299117,
299118,
},
["Voo para o Bastião"] = {
299119,
344595,
},
["Voo para Maldraxxus"] = {
299120,
334503,
344589,
},
["Voo para Ardena"] = {
299121,
344600,
},
["20% Wrapper - Rustbolt Rebellion"] = {
299123,
},
["5% Wrapper - Rustbolt Rebellion"] = {
299124,
},
["Robô Disfarçador do Mercado Negro"] = {
299126,
},
["Rádio do Mercado Negro Criptografado"] = {
299128,
300275,
},
["Futuro Alternativo"] = {
299129,
},
["NRG-100 Interact Creature Visuals"] = {
299130,
},
["Evocar Monorroda da Izira"] = {
299132,
},
["Anim Replacement - Gnome Bar"] = {
299136,
},
["Escanear Banco de Dados"] = {
299143,
},
["GLOBAL - Hide Players (DNT)"] = {
299141,
322722,
},
["Imune"] = {
327177,
347865,
1310611,
},
["Scenario Complete"] = {
299154,
},
["Excluir Ponto da Nuvem de Fumaça"] = {
299160,
299162,
},
["[DNT] Conversation: Ebonhorn"] = {
299161,
},
["Condition Aura - The Dragon's Spine"] = {
299163,
},
["Arcana Instável"] = {
299165,
299166,
},
["Esmagamento Arenoso"] = {
299169,
},
["Combinar Geleias"] = {
299176,
299177,
},
["Aura de Rastreamento"] = {
299179,
300096,
311285,
414784,
},
["Visão de N'Zoth"] = {
306114,
307237,
307254,
308880,
311745,
318448,
},
["Excluir Ponto de Carregamento do Mecaciclo"] = {
299185,
299187,
},
["Aprimoramento de Aventureiro Experimental"] = {
299186,
299536,
299537,
},
["Impérvio"] = {
299189,
331036,
},
["Incumbência do Campeão"] = {
299190,
299197,
},
["Lâmina Espancadora"] = {
299192,
},
["Fechamento"] = {
299194,
350178,
350387,
},
["Poder da Bruma"] = {
299196,
},
["_JKL - ChangeVehicleTest - Ride"] = {
299202,
},
["Pacto dos Kyrianos"] = {
299204,
299294,
},
["Pacto dos Venthyr"] = {
299205,
299295,
},
["Pacto dos Feérios Noturnos"] = {
299206,
299351,
},
["Pacto dos Necrolordes"] = {
299207,
},
["Tretas de Tonque"] = {
299208,
299211,
},
["[DNT] Objective 02 Participation"] = {
299228,
299229,
},
["[DNT] Rune Tracker"] = {
299230,
299233,
},
["[DNT] Check Runes"] = {
299231,
},
["[DNT] Credit - Objective 02"] = {
299232,
},
["Limpeza de Cancelar Auras"] = {
299245,
},
["[DNT] Carry Weapons"] = {
299247,
},
["Sofram!"] = {
299249,
},
["Obedeçam!"] = {
299251,
},
["Marchem!"] = {
299252,
305387,
},
["Parado!"] = {
299253,
305488,
305499,
},
["Fiquem Juntos!"] = {
299254,
},
["Resistam Sós!"] = {
299255,
305365,
},
["Cosmetic - SitGround and Drink Breakable (Kaja Cola)"] = {
299262,
},
["Aura de Uso de Veículo"] = {
299263,
},
["Tostado"] = {
299284,
},
["Desvanecimento de Deslocamento Temporal"] = {
299285,
},
["Placas de Casco Suavizadas com Monelita"] = {
299291,
},
["Ondas no Espaço"] = {
302731,
302732,
302778,
302780,
302864,
302910,
302982,
302983,
},
["[DNT] Keg Tapping"] = {
299339,
},
["Pacto dos Senhores da Morte"] = {
299352,
},
["Agarrão Óctuplo"] = {
299379,
},
["Victory Scene (DNT)"] = {
299380,
},
["E Um Tubarão Também!"] = {
299381,
},
["Fog Cloud [DNT]"] = {
299390,
},
["Chamado de Fogo"] = {
378255,
},
["Burning Embrace"] = {
299396,
},
["[DNT] Hivemother Rep Turn-In"] = {
299397,
299398,
299399,
303685,
},
["[DNT] Drone Rep Turn-In"] = {
299402,
299403,
299404,
303704,
},
["[DNT] Honey Bee Rep Turn-In"] = {
299405,
299406,
299407,
303709,
},
["[DNT] Queen Rep Turn-In"] = {
299408,
299409,
299410,
303707,
},
["Saltar pra Fora da Fumaça"] = {
299420,
},
["Translado Elétrico da Fumaça"] = {
299422,
},
["Barragem Gélida"] = {
300552,
300553,
300554,
300555,
},
["Pisão Zangado"] = {
299434,
299806,
299807,
},
["Decreto Amparado"] = {
299440,
},
["Cosmetic - Chef's Hat visual for Ogres"] = {
299441,
},
["Totem Of Concealment Area Trigger Cancel [DNT]"] = {
299442,
},
["[DNT] Despawn Stalker"] = {
299446,
},
["Aprimoramentos de Terremoto"] = {
299454,
},
["Pylon 1"] = {
299456,
},
["Protocolo de Desmontagem"] = {
299457,
301990,
},
["Estátua Mogu"] = {
299461,
},
["Lâminas Arcanas"] = {
299468,
299470,
},
["Redemoinho Sombrio"] = {
299472,
323927,
323928,
324108,
348749,
},
["Talho Estripador"] = {
299474,
},
["B.A.R.R.A.R"] = {
299477,
299479,
},
["Pylon 2"] = {
299476,
},
["Colocar Carne de Marisco"] = {
299478,
},
["Ping Green Drakes"] = {
299480,
},
["Carga Titânica"] = {
299481,
299493,
299614,
},
["Entrada Proibida"] = {
299482,
},
["Around Front Door (DNT)"] = {
299483,
},
["Around Cooking Area (DNT)"] = {
299486,
},
["Técnica de Herborismo: Zin'antida (Grau 3)"] = {
299487,
306371,
306372,
},
["Pylon 3"] = {
299488,
},
["Perturbar"] = {
299491,
},
["Larga o Dedo e Mete o Pé"] = {
299496,
299497,
299500,
},
["Tecnogiro"] = {
299498,
},
["Espadachim Inowari"] = {
299501,
299896,
},
["Nanofatiador"] = {
299502,
},
["[DNT] Ping Stalker"] = {
299505,
325615,
335824,
},
["Técnica de mineração: Depósito de Osmenita (Grau 3)"] = {
299543,
306361,
306362,
},
["Ping Kalec"] = {
299547,
300213,
},
["Teleporte: Andar I"] = {
299548,
},
["Mover Estátua"] = {
299549,
299553,
},
["Primeira Posição"] = {
299556,
},
["Segunda Posição"] = {
299558,
},
["Terceira Posição"] = {
299561,
},
["Granadas de Sucata"] = {
299562,
},
["Teleporte de Ventobravo"] = {
299565,
},
["Arcane Beam A to B [DNT]"] = {
299567,
},
["Pergaminho do Poder Explosivo"] = {
299569,
299576,
299577,
299589,
299693,
},
["Teleporte Arcano"] = {
299570,
1254582,
1254588,
1254589,
1254590,
1261168,
1261169,
1261175,
1276119,
},
["Arcane Beam B to C [DNT]"] = {
299571,
},
["Arcane Beam C to D [DNT]"] = {
299573,
},
["Arcane Beam D to A [DNT]"] = {
299574,
},
["Resíduo Ancestral"] = {
299585,
301759,
301764,
},
["Quicar na Água-viva"] = {
299586,
299592,
},
["Bruma Necrótica"] = {
299590,
},
["Véu de Medo"] = {
299591,
299616,
},
["Matar Corrupção"] = {
299622,
},
["Inspetor de Engrenagens Multifresa"] = {
299623,
},
["Cosca"] = {
299626,
},
["Prismatic Barrier, Cosmetic [DNT]"] = {
299627,
},
["Vitória na Batalha por Nazjatar"] = {
299631,
299632,
},
["Música da Aliança da Intro do Evento JxJ de Nazjatar"] = {
299645,
},
["Música da Horda da Intro do Evento JxJ de Nazjatar"] = {
299646,
},
["Derrota na Batalha por Nazjatar"] = {
299647,
299648,
},
["Conceder Honra"] = {
299649,
1262703,
1270835,
},
["Atirar Granadas Loucamente"] = {
299654,
299655,
},
["[DNT] Lantern Tracker"] = {
299656,
},
["[DNT] Check Lanterns"] = {
299657,
},
["[DNT] Credit - Objective 03 Complete"] = {
299658,
},
["Técnica de mineração: Estrato de Osmenita (Grau 3)"] = {
299659,
},
["Contrato: Ankoanos"] = {
299666,
299667,
},
["Contrato: Libertos"] = {
299669,
299670,
},
["Nutrição Aquosa"] = {
299663,
},
["xxxDummy Visual Spell"] = {
299690,
},
["Mochila Voadora (Com Chamas + Anims)"] = {
299692,
},
["Fingir de Morto Permanente (Afogado 0%)"] = {
299700,
},
["Transbordamento"] = {
299704,
299713,
422820,
1262281,
},
["Dar Ordem a Jack"] = {
299715,
},
["Favor de Yu'lon"] = {
299725,
299810,
},
["Favor de Xuen"] = {
299727,
299853,
},
["Favor de Niuzao"] = {
299728,
299812,
},
["Animação Personalizada"] = {
299729,
},
["Cosmetic - Hold Salute (Gnome)"] = {
299730,
},
["Escolha Celestial"] = {
299732,
},
["Evocar Presa"] = {
299733,
},
["Evocar Simetria"] = {
299735,
299736,
299737,
},
["Lamionda"] = {
299743,
},
["Convocação de Batalha"] = {
299745,
304224,
},
["Apunhalada Profunda"] = {
299750,
},
["Lança com Gancho"] = {
299751,
299799,
},
["Aura do Espreitador das Ideias"] = {
299754,
304212,
},
["Dança das Ondas"] = {
299756,
304225,
},
["Camuflagem de Coral Intumescido"] = {
299759,
},
["Escudo de Aparo de Zanj'ir"] = {
299762,
},
["Cristal das Marés"] = {
299764,
},
["Garra de Dracolisco da Sorte"] = {
299766,
},
["Sentido Estratégico"] = {
299767,
299872,
},
["Lanceta e Estoque"] = {
299768,
449768,
},
["Corte Baixo"] = {
299769,
299871,
},
["Barbatanas das Profundezas"] = {
299770,
},
["Presas Profundas"] = {
299771,
},
["Batida Tsunami"] = {
299772,
299904,
},
["Golpe de Náutilo"] = {
299773,
},
["Golpe de Concha"] = {
299774,
},
["Amuleto Craquento"] = {
299776,
},
["Concha Petricálcio"] = {
299783,
},
["Força do Alquimista"] = {
299788,
},
["Agilidade do Alquimista"] = {
299789,
},
["Intelecto do Alquimista"] = {
299790,
},
["Atraso Segredo"] = {
299793,
},
["Tem Dados"] = {
299794,
299795,
299797,
368221,
},
["Bancos de Dados Vazios"] = {
299796,
},
["Favorecimento de Azshara"] = {
299808,
},
["Murloc Carregando"] = {
299814,
1287350,
},
["[DNT] Teleport - Halls of Origination"] = {
299816,
306696,
},
["Pilar Final"] = {
299817,
299916,
},
["[DNT] Ping Wolf"] = {
299820,
},
["Transformar Lobo"] = {
299823,
},
["Soltar Rede"] = {
299827,
},
["Estouro Glacial"] = {
299854,
},
["[DNT] Flag Tracking Quest: Talked to Barry"] = {
299829,
},
["Test (DNT)"] = {
299840,
310966,
374325,
1285448,
},
["Replicador de Aracnomoto"] = {
299841,
299842,
299847,
301499,
},
["Claridade Celestial"] = {
299849,
},
["[DNT] Credit - Objective Complete"] = {
299851,
313446,
},
["Evocar Xuen"] = {
299852,
},
["Linha de visão"] = {
299860,
299862,
},
["Aprimoramento de Aventureiro Avançado"] = {
299864,
},
["Armadilha Mental"] = {
304342,
304343,
},
["Play Exit RTC Alliance [DNT]"] = {
299868,
},
["Efeito de Portal: Nazjatar"] = {
299874,
300293,
},
["Terra no porto"] = {
299877,
},
["Investir Proteção de Poder"] = {
299886,
},
["Aplicar Descansando"] = {
299902,
344344,
384058,
1283251,
},
["Fake Rock - Player (Reverse Cast)"] = {
299907,
},
["Evocar Fio-afiado Energizado"] = {
299920,
},
["Jogador está Perto da Forja do Coração"] = {
299921,
},
["Evocar Ferrujoide Energizado"] = {
299924,
},
["Evocar Aracnomoto Energizada"] = {
299926,
299927,
},
["Alquimia Abissal"] = {
299928,
},
["Barreira de Boi"] = {
299929,
},
["Destroços do Rei"] = {
299950,
},
["Aprimoramento de Aventureiro Extraordinário"] = {
299952,
},
["Interagir (Ir de Mochila Voadora ao convés Submarino)"] = {
299953,
},
["Curve-se ante a Rainha"] = {
299963,
299964,
},
["Reagrupar os Pinassangre"] = {
299967,
299972,
299976,
299978,
},
["Tussel Tonks Boss Spawn Conversation"] = {
299969,
},
["Lâmina Vibradora"] = {
299979,
299983,
},
["Tussel Tonks Boss Defeated Conversation"] = {
299980,
},
["Cerco"] = {
299987,
299993,
300032,
300037,
300080,
300101,
301596,
301598,
307904,
307907,
333172,
333174,
},
["Joalheria Abissal"] = {
300006,
},
["Encantamento Abissal"] = {
300007,
},
["Escrivania Abissal"] = {
300008,
300014,
},
["Mount Construction Tracking Quest 1 (no Phase Shift) (Right Bot Job)"] = {
300021,
},
["Resistência a Ácido"] = {
304105,
},
["Evocar Harpia"] = {
300026,
300035,
300821,
},
["Prince Area Trigger"] = {
300029,
},
["Harpia Atrapalha Brok"] = {
300030,
},
["Passivo de Krelun"] = {
300033,
},
["Culinária Abissal"] = {
300034,
300036,
},
["KUJO Intro Conversation"] = {
300042,
},
["Ferraria Abissal"] = {
300044,
},
["Conveyor Gauntlet Conversation"] = {
300045,
},
["Couraria Abissal"] = {
300048,
},
["Alfaiataria Abissal"] = {
300051,
},
["Engenharia Abissal"] = {
300056,
},
["Quest Boss Hunter Killer - Player Tester"] = {
300060,
300084,
},
["Pesca Abissal"] = {
300068,
},
["Herborismo Abissal"] = {
300070,
},
["Dom da Veia do Mundo"] = {
300071,
300843,
300851,
324052,
},
["Esfolamento Abissal"] = {
300072,
},
["Mineração Abissal"] = {
300073,
},
["Surto de Pressão"] = {
300074,
302208,
},
["Falha Catastrófica"] = {
300076,
},
["Ao Abandonar, Gerar Tentáculos"] = {
300090,
},
["Explosão Mecânica"] = {
300092,
403636,
},
["Fumaça de Escapamento"] = {
468713,
1216987,
},
["Estandarte de Guerra da Aliança"] = {
300922,
},
["Ajuda de Kee-La"] = {
300107,
},
["Pendão de Guerra da Aliança"] = {
300314,
},
["Debatendo-se"] = {
300110,
301061,
},
["Corrente de Ânima"] = {
300113,
},
["Clarividente Ori"] = {
300116,
},
["Transmissão: Maçarico do Mestre Sucateiro"] = {
300121,
},
["Maçarico do Mestre Sucateiro"] = {
300122,
},
["Elo-bit Acelerado"] = {
301886,
},
["Elo-bit Protetor"] = {
301884,
},
["Capacete de Trogg 4 (Óculos)"] = {
300130,
},
["Pedra Divinatória"] = {
300135,
300328,
},
["Estourar Ovo"] = {
300137,
},
["Torreta Mecarrastejante"] = {
300138,
},
["Pendão de Guerra da Horda"] = {
300925,
},
["Estandarte de Guerra da Horda"] = {
300923,
},
["Corcel da Maré"] = {
300152,
},
["[DNT] Chowdown Organizer"] = {
300158,
},
["[DNT] Cosmetic - Flower Base (Medium)"] = {
300164,
},
["Interface Pessoa – Computador"] = {
300168,
},
["Procurar Tesouro"] = {
300169,
},
["Coração Movido à Corda"] = {
300170,
300173,
300174,
300210,
},
["Transmissão: Aprimoramento de Aventureiro Experimental"] = {
300176,
},
["Transmissão: Bateria Externa de Bichômato"] = {
300178,
},
["Transmissão: Apontador Laser de Mecafelino"] = {
300179,
},
["Riding Macaw - Exit at Start"] = {
300180,
},
["Transmissão: Tubarão Terrestre G99.99"] = {
300181,
},
["Transmissão: Galinha-foguete de Emergência"] = {
300182,
},
["Transmissão: Armadilha de Sucata"] = {
300183,
},
["Transmissão: Insígnia da Resistência Ferrúgia"] = {
300184,
},
["Transmissão: Requisições de Ferrúgia"] = {
300185,
},
["Transmissão: Gela-barril de Ferrúgia"] = {
300186,
},
["Transmissão: Gramofone de Ferrúgia"] = {
300187,
},
["Transmissão: Dispositivo de Transferência Protocolar"] = {
300189,
},
["Transmissão: Mecapetisco"] = {
300190,
},
["Transmissão: Relé de Digitalização Holográfica"] = {
300191,
},
["Transmissão: Kit de Reparos Emergenciais"] = {
300192,
},
["Transmissão: Bateria Externa de Emergência"] = {
300193,
},
["Transmissão: Manjubinhas Enlatadas"] = {
300194,
},
["Scrap Cannon Cosmetic"] = {
300195,
},
["Transmissão: CAREK-371"] = {
300196,
},
["Transmissão: Caixa de Batalha"] = {
300197,
},
["Transmissão: Aprimoramento de Aventureiro Extraordinário"] = {
300198,
},
["Transmissão: Aprimoramento de Aventureiro Avançado"] = {
300199,
},
["Transmissão: Deslocador Pessoal de Tempo"] = {
300208,
},
["Transmissão: Roborrifador Laranja"] = {
300209,
},
["Bloqueado"] = {
300212,
1283778,
},
["Voo Desbloqueado: Kua'fon"] = {
300214,
},
["Transmissão: Roborrifador Verde"] = {
300215,
},
["Transmissão: Roborrifador Azul"] = {
300216,
},
["Transmissão: Garra-mecânica"] = {
300217,
},
["Transmissão: Microrrobô XD"] = {
300218,
},
["Transmissão: Diferencial Sincronizado Perfeitamente"] = {
300219,
},
["Transmissão: Mochila Antigravidade"] = {
300220,
},
["Transmissão: Torreta de Bolso de Ferrúgia"] = {
300221,
},
["Transmissão: Gangue dos Azucrinatrons"] = {
300222,
},
["Muro da Sanidade"] = {
300223,
300264,
305934,
},
["Transmissão: Rádio do Mercado Negro Criptografado"] = {
300224,
},
["Transmissão: Cartão Perfurado Gerado Procedimentalmente"] = {
300225,
},
["Upload: TK32[DNT]"] = {
300226,
},
["Upload: TK33[DNT]"] = {
300227,
},
["Upload: TK34[DNT]"] = {
300228,
},
["Upload: TK35 [DNT]"] = {
300229,
},
["Upload: TK36[DNT]"] = {
300230,
},
["Upload: TK37[DNT]"] = {
300231,
},
["Upload: TK38[DNT]"] = {
300232,
},
["Upload: TK39[DNT]"] = {
300233,
},
["Upload: TK40[DNT]"] = {
300234,
},
["Upload: TK41[DNT]"] = {
300235,
},
["Upload: TK42[DNT]"] = {
300236,
},
["Upload: TK43[DNT]"] = {
300237,
},
["[DNT] Client Scene"] = {
300238,
},
["Upload: TK44[DNT]"] = {
300239,
},
["Ouvir"] = {
300243,
300247,
300248,
300249,
300250,
300252,
300253,
300254,
300255,
300256,
300262,
300263,
363968,
457345,
460991,
473360,
},
["Desativar Proteção Ancestral"] = {
300258,
300298,
300299,
300301,
300303,
300304,
300305,
300306,
300311,
300327,
300329,
300330,
300339,
300340,
300341,
300343,
300350,
300891,
},
["Sussurrando"] = {
300259,
},
["Deslocador Pessoal de Tempo"] = {
300265,
},
["Roborrifador Laranja"] = {
300266,
},
["Roborrifador Verde"] = {
300267,
},
["Roborrifador Azul"] = {
300268,
},
["Garra-mecânica"] = {
300269,
},
["Microrrobô XD"] = {
300270,
},
["Diferencial Sincronizado Perfeitamente"] = {
300271,
},
["Mochila Antigravidade"] = {
300272,
303841,
},
["Torreta de Bolso de Ferrúgia"] = {
300273,
302843,
},
["Gangue dos Azucrinatrons"] = {
300274,
302883,
},
["Ovo da Incubadora"] = {
300276,
},
["Cartão Perfurado Gerado Procedimentalmente"] = {
300277,
},
["Oscilador Galvânico"] = {
300278,
},
["Velobinas Encadeadas"] = {
300279,
},
["TK34[DNT]"] = {
300280,
},
["TK35[DNT]"] = {
300281,
},
["TK36[DNT]"] = {
300282,
},
["TK37[DNT]"] = {
300283,
},
["TK38[DNT]"] = {
300284,
},
["TK39[DNT]"] = {
300285,
},
["TK40[DNT]"] = {
300286,
},
["TK41[DNT]"] = {
300287,
},
["TK42[DNT]"] = {
300288,
},
["TK43[DNT]"] = {
300289,
},
["TK44[DNT]"] = {
300290,
},
["Caixote E.S.T.E.P.E."] = {
300291,
},
["[DNT] Chowdown Winner"] = {
300295,
},
["Espirro da Maré"] = {
300309,
},
["Água Flutuante"] = {
300313,
},
["Enviar Ping a Alexstrasza"] = {
300315,
300316,
300317,
306353,
306354,
306355,
},
["Shadowy Ghost Pet Visual"] = {
300319,
},
["Ideias - Gasganete - Horda"] = {
300320,
},
["Ideias - Gasganete - Aliança"] = {
300321,
},
["Ideias - Príncipe Erazmin"] = {
300322,
},
["Ideias - Superchispa - Aliança"] = {
300323,
},
["Ideias - Superchispa - Horda"] = {
300324,
},
["Grilo Dourado"] = {
300325,
},
["Ideias - Aren Engrenália"] = {
300326,
},
["Ideias - Christy Socapeça"] = {
300331,
},
["Ideias - Grizzek"] = {
300333,
},
["Ideias - Safretinha"] = {
300336,
},
["Ideias - Reciclador Cataplau"] = {
300338,
},
["Adepto Ursino"] = {
300346,
},
["Teleporte da Crona"] = {
300347,
},
["Teleporte de Merithra"] = {
300348,
},
["Adepto Felino"] = {
300349,
},
["Punho Ascendente"] = {
300351,
300353,
300354,
300355,
320759,
},
["Ideias - Flipo Carga-rápida"] = {
300356,
},
["Ideias - Prisca Carga-rápida"] = {
300357,
},
["Ideias - Ricket"] = {
300358,
},
["Ideias - Rolha Guardagago"] = {
300360,
},
["Ideias - Fúsio Molachispa"] = {
300361,
},
["Final Word Visual"] = {
300362,
},
["Limpar penalidades da luta"] = {
300376,
},
["Montar Asacéu Lazúli"] = {
300377,
},
["[DNT] Remove Item"] = {
300380,
414389,
414435,
415966,
440796,
449346,
454946,
1247692,
1278995,
1284595,
1289570,
1289577,
},
["Controle de Afixo"] = {
300383,
},
["Dizimador"] = {
300385,
360561,
360562,
360858,
364488,
364493,
364942,
364943,
1270704,
},
["[DNT] Cosmetic - Hozen Squid Hat"] = {
300389,
},
["Após Christy Socapeça"] = {
300390,
},
["10% do Revestimento - Rebelião Ferrúgia"] = {
300391,
},
["Evocar Izira Rodagasta"] = {
300392,
300393,
},
["Ping Dragons"] = {
300397,
},
["Teleporte de Alexstrasza"] = {
300398,
},
["[DNT] Ping Huxzar 1"] = {
300399,
},
["[DNT] Ping Elryna 1"] = {
300400,
},
["[DNT] Ping Snapdragon 1"] = {
300401,
},
["Cena de Ritual"] = {
300402,
},
["Punhos Trovejantes"] = {
300403,
300404,
},
["[DNT] Cosmetic - Hozen Squid Head"] = {
300405,
},
["[DNT] Brew Channel"] = {
300406,
},
["Gigante Superempolgado"] = {
300408,
},
["Cosmético - Ídolo Hozen"] = {
300413,
},
["Atando"] = {
300416,
},
["Jorrando"] = {
300417,
},
["[DNT] Create Complimentary Brewfest Sampler"] = {
300418,
},
["Ninando"] = {
300419,
},
["Comandando"] = {
300421,
301064,
},
["[DNT] Brew Omni"] = {
300422,
},
["Recebendo Reforços"] = {
300423,
300984,
300985,
300986,
300987,
},
["[DNT] Brew Explosion"] = {
300425,
},
["Entrada do Palácio"] = {
300430,
305611,
305613,
},
["Substituindo a Bateria"] = {
300431,
},
["Purificar Coração Corrompido"] = {
300437,
},
["Velocidade Menor de Movimento+"] = {
300438,
},
["[DNT] Brewfest Reveler"] = {
300441,
300442,
300443,
300444,
300445,
300446,
300447,
300448,
300449,
300450,
300451,
300452,
300453,
300454,
300455,
300456,
300457,
300458,
300459,
300460,
300461,
300462,
},
["[DNT] Laser Eyes"] = {
300463,
},
["Dispositivo Computacional de Bolso"] = {
300465,
},
["Mostrar Todos os Diagramas"] = {
300467,
},
["[DNT] Kua Kill Credit"] = {
300468,
},
["[DNT] Event Creatures Alive"] = {
300469,
},
["Mortalha da Determinação"] = {
318389,
},
["Damaged Visual FX"] = {
300471,
},
["Evocar Padeiro"] = {
300475,
},
["Jump Trigger Visual"] = {
300477,
332479,
338297,
},
["Dividir e Conquistar"] = {
300478,
300480,
305415,
307331,
307332,
384689,
384691,
403549,
403727,
},
["Chefe 01 Derrotado"] = {
300482,
305618,
305619,
},
["Rainha Azshara Provoca"] = {
300483,
},
["Recrutador Falso"] = {
300484,
},
["Energizar Proteção de Poder"] = {
300490,
303175,
303697,
},
["Recarga de Salto"] = {
300495,
},
["Erupção Fanática"] = {
300500,
},
["Alertar Jogadores do Dogma Maníaco"] = {
300501,
},
["Proficiência Arcana"] = {
300502,
385441,
},
["[DNT] Unpowered"] = {
300505,
},
["[DNT] Maintain Summon: Kelya"] = {
300506,
300509,
},
["Desenvolvendo novas invenções"] = {
300507,
},
["Suicídio Silencioso (Fogo)"] = {
300510,
},
["Esconder Diagramas Bloqueados"] = {
300511,
},
["[DNT] Ping Kelya 1"] = {
300513,
},
["[DNT] Power Beam"] = {
300516,
300767,
300776,
300778,
300779,
300780,
300781,
300782,
300783,
1230797,
},
["Criaturas de Evento Derrotadas"] = {
300517,
},
["Entalhador de Mentes"] = {
300526,
300529,
},
["Dissonância Cognitiva"] = {
300527,
},
["Destruição Cognitiva"] = {
300528,
},
["Compras!"] = {
300533,
300534,
300535,
300536,
300537,
300538,
},
["[DNT] Place Blessing"] = {
300540,
},
["Colocar Bênção"] = {
300541,
},
["Canção da Esperança"] = {
300543,
300544,
},
["Ruptura Potente"] = {
300546,
},
["PvP Supply Drop Open - Horde Wins (Nazjatar)"] = {
300558,
},
["PvP Supply Drop Open - Alliance Wins (Nazjatar)"] = {
300559,
},
["[DNT] Summon Magni"] = {
300564,
300565,
311104,
311105,
},
["Sala Central Revelada"] = {
300567,
},
["Aproximação do Chefe Enguia"] = {
300568,
},
["Sobrecarga de Arquivamento"] = {
300569,
300572,
},
["Primeira Fonte de Poder Destruída"] = {
300570,
},
["Estátua de Jogador"] = {
300571,
300583,
300589,
},
["Perseverança"] = {
300573,
300575,
300576,
300577,
308443,
312927,
312928,
},
["Evocar Estátua de Jogador"] = {
300574,
300588,
},
["Aproximação do Chefe Raiva"] = {
300578,
300992,
},
["Vontade da Rainha Naga"] = {
300579,
},
["Última Fonte de Poder Destruída"] = {
300580,
},
["Uma Presença Sombria no Palácio"] = {
300581,
},
["Grimpagris Traída"] = {
300582,
},
["Grimpagris Derrotada"] = {
300585,
},
["Aproximação da Incubadora"] = {
300586,
},
["Gêiser Jorrante"] = {
427702,
466823,
},
["Aproximação do Conselho Naga"] = {
300591,
},
["Conselho Naga Derrotado"] = {
300594,
},
["Aproximação de Arauto de N'Zoth"] = {
300597,
},
["Corrupção Arquivística"] = {
300598,
},
["Lança Perfurante"] = {
300600,
300601,
300602,
300604,
300607,
302709,
454352,
454357,
},
["[DNT] Summon Alemental Keg"] = {
300603,
302811,
},
["Arauto de N'Zoth Derrotado"] = {
300608,
},
["Mordida Penetrante"] = {
300610,
357953,
},
["Alga Aprisionadora"] = {
300653,
},
["Verificação de Equipamento de Montaria no Login"] = {
300617,
},
["Prospecção em Massa de Osmenita"] = {
300619,
},
["Escudo Cristalino"] = {
300620,
},
["Acesso: Estação de Recarga"] = {
300623,
300627,
300765,
300794,
},
["Escudo Estilhaçado"] = {
300626,
423246,
},
["Evocar Shandris Plumaluna"] = {
300632,
301420,
},
["Shandris Plumaluna está Perto"] = {
300633,
301415,
},
["Pesadelo Crescente"] = {
300636,
300732,
},
["Corvo - Mate-me"] = {
300637,
},
["Cancelar + Iniciar Diálogo"] = {
300639,
},
["A Primeira Arcanista Thalyssra está Perto"] = {
300641,
},
["Forçar Permitir Montarias Terrestres"] = {
300644,
},
["[DNT] Conversation - First Pack Death"] = {
300649,
},
["20% do Revestimento - Rebelião Ferrúgia"] = {
300652,
300654,
301803,
},
["Evocar Escama"] = {
300655,
300823,
},
["[DNT] Ping - Trap Room RP"] = {
300658,
},
["Recrutas"] = {
300662,
300666,
300680,
},
["Evocar Guardião Lindim"] = {
300664,
},
["Nevoeiro Tóxico"] = {
300670,
},
["[DNT] Ping Direhorn - Near Grass"] = {
300673,
},
["Evocar Guardião Alarian"] = {
300677,
},
["[DNT] Update Phases"] = {
300679,
301744,
359620,
368213,
418843,
440618,
440623,
453079,
1288753,
},
["Multiplicador de Potência"] = {
300690,
300691,
300795,
300801,
300802,
300809,
300893,
355782,
1244443,
1244446,
},
["Alma Resiliente"] = {
316911,
340843,
457427,
},
["Fulminatron Giratório"] = {
300696,
300708,
},
["Evocar Guardião Bjorn"] = {
300697,
300700,
},
["Ponta de Peçonha Gélida"] = {
300698,
300699,
},
["[DNT] Conversation - First Trap Deactivated"] = {
300703,
},
["[DNT] Conversation - Last Trap Deactivated"] = {
300704,
},
["Poção da Fúria Descontrolada"] = {
300749,
300750,
},
["Evocar Coelhinho a Laser"] = {
300716,
315359,
},
["Chão Séptico"] = {
300719,
},
["Raio do Fulminatron Giratório"] = {
300721,
},
["Cancel NRG-100 Auras + Flag Tracking Quest"] = {
300726,
},
["Evocar Guardiã Kee-La"] = {
300727,
},
["Porta das Sombras"] = {
319284,
320706,
337252,
337254,
341820,
345375,
345376,
346422,
346466,
346479,
346482,
346512,
347023,
},
["Guilhotina Saciada"] = {
300733,
},
["[DNT] Ping - Watcher Boss Defeated"] = {
300737,
},
["Subida Elétrica"] = {
300740,
},
["Poção da Recomposição Selvagem"] = {
300752,
300753,
},
["Insatiable Torment [DNT]"] = {
300742,
},
["Escudo do Corruptor"] = {
300746,
},
["Garra Celestial"] = {
300747,
},
["Criar Beladona"] = {
300748,
},
["Impacto Fulminante"] = {
300755,
},
["Ágata Sábia Abrangente"] = {
300756,
},
["[DNT] Console Visual"] = {
300758,
359941,
},
["[DNT] Powered"] = {
300763,
},
["Segurar Galinha"] = {
300766,
},
["Lâmina do Exterminador"] = {
300771,
},
["Onda Visguenta"] = {
300774,
300777,
300787,
},
["Acesso Comprado"] = {
300790,
},
["[DNT] Cooldown"] = {
300792,
397482,
},
["Toque do Oculto"] = {
300796,
},
["[DNT] Wayshrine Vehicle"] = {
300799,
},
["Marés Rodopiantes"] = {
300806,
},
["Baluarte Místico"] = {
300814,
},
["Catalizza - Reclama (JDA)"] = {
300815,
},
["Harpia Atrapalha Horda"] = {
300819,
},
["Compêndio Altaneiro da Cisão"] = {
302188,
},
["Kill Credit: Heart Forge"] = {
300831,
},
["Crédito de Abate: Interação Elevada"] = {
300833,
},
["[DNT] Summon Dark Iron Cog"] = {
300834,
302812,
},
["Ping Alliance to Summon Harpy (DNT)"] = {
300836,
},
["Roborrifo Preso"] = {
300838,
},
["Prisão Líquida"] = {
300842,
},
["Resíduo do Caos"] = {
300847,
329577,
},
["Descarga Controlada"] = {
300848,
},
["Ping Rupert to Summon Harpy (DNT)"] = {
300849,
},
["Console Titânico"] = {
300850,
301632,
},
["Erupção Flamejante"] = {
300853,
300865,
300910,
},
["Cover Spell - Trigger Explosives"] = {
300854,
},
["[DNT] Cosmetic - Shield Visual"] = {
300862,
},
["Enviar Ping a Ruperto para Cancelar Evocação"] = {
300863,
},
["Essência de Azeroth"] = {
300866,
301483,
},
["Set Player as Loyalist [DNT]"] = {
300871,
},
["Crédito de Abate: Interação Menor"] = {
300881,
309491,
},
["Enjoo de Inversão"] = {
300882,
300883,
300888,
300889,
300957,
},
["Destruir Fonte de Poder"] = {
300884,
},
["Temporizador de Caminho do Roborrifo"] = {
300886,
300950,
},
["Casulo Aqir"] = {
300887,
},
["[DNT] Knockback"] = {
300890,
316366,
397451,
449122,
452330,
1222792,
1237239,
1289972,
1308204,
},
["Armadura de Forjetérea"] = {
300896,
},
["[DNT] Direhorn Transfer"] = {
300897,
},
["Âmago das Almas Copioso"] = {
300898,
300908,
300909,
300945,
},
["Sentinela Vigilante"] = {
300905,
300911,
300912,
},
["Gatilho de Cena"] = {
300906,
301870,
},
["Compêndio Altaneiro das Tempestades"] = {
300919,
302189,
},
["Orbe dos Afogados"] = {
300914,
300916,
300926,
300931,
},
["Cancelar Reino da Fantasia"] = {
300915,
},
["Salmorita"] = {
300918,
},
["Aquafílico"] = {
300921,
},
["Shadowlands Herbalism"] = {
300932,
},
["5% do Revestimento - Rebelião Ferrúgia"] = {
300936,
},
["Evocar Sucatinho"] = {
300937,
},
["Cosmetic - Ranishu Eat Trash Cube - Breakable"] = {
300941,
},
["O que tem na caixa?"] = {
300942,
},
["Desbloqueio de Espaço no Coração de Azeroth"] = {
300949,
},
["[DNT] Credit - Step 5 Complete"] = {
300951,
},
["Cáustico"] = {
300954,
},
["Enferrujado"] = {
300955,
},
["Espantar"] = {
300956,
1222210,
},
["[DNT] Faceless Whisper"] = {
300958,
},
["[DNT] Conversation - Faceless Boss Defeated"] = {
300959,
},
["[DNT] Void Base"] = {
300964,
},
["Bateria de Mana Engenhosa"] = {
300970,
300971,
300989,
307216,
},
["Not Ready For Quest Credit"] = {
300977,
300981,
},
["[DNT] Emerald Dragonscale"] = {
300979,
},
["[DNT] Hold Barrel"] = {
300988,
322471,
370110,
370798,
},
["Fazendo Reconhecimento do Palácio"] = {
300994,
},
["[DNT] Ping - Lift Taken"] = {
300995,
},
["Choque de Faísca"] = {
301002,
301004,
301005,
},
["Icor Sombrio"] = {
323461,
},
["Placeholder's Teleport Start"] = {
301011,
},
["Placeholder's Teleport"] = {
301012,
},
["OOX-35/MG"] = {
302102,
302148,
},
["Ping do Julgamento"] = {
301059,
301071,
},
["Enviar Ping a Vigia"] = {
301060,
},
["[DNT] Hold Barrel Run"] = {
301066,
},
["[DNT] Credit - Scenario Complete"] = {
301070,
304268,
316230,
},
["Teleporte: Câmara do Coração"] = {
301072,
},
["[DNT] Summon Interrogator's Whisper"] = {
301077,
},
["Coletar Saque"] = {
301080,
301086,
301090,
},
["Atualizar Fases - Sombra de Asas Pretas"] = {
301082,
},
["Pesca de Enguia da Fonte Termal"] = {
301092,
},
["Entrando nas Catacumbas"] = {
301097,
314429,
},
["Ping Companion"] = {
301103,
301235,
},
["[DNT] Summon Hozen Totem"] = {
301105,
302813,
},
["Mordida Negra"] = {
301121,
},
["Rolar"] = {
301122,
301142,
327007,
388810,
},
["Bolha Caótica"] = {
1234321,
1256022,
1256043,
},
["Preparando Grifo"] = {
301139,
},
["Seguidor: Capitão"] = {
301140,
},
["Cheat Death - test spell DNT"] = {
301144,
},
["Gryphon Ride Complete (DNT)"] = {
301165,
},
["Repeteco"] = {
301244,
303126,
304409,
},
["Linhas de Energia"] = {
301171,
301172,
301173,
},
["Morte do Robô"] = {
301181,
},
["Cosmetic - Sleep Zzz - Back Sleeper"] = {
301182,
},
["Cosmetic Crash"] = {
301183,
},
["Examinar Feridas"] = {
301186,
},
["Console"] = {
301188,
1232540,
},
["Play Scene - Waterfall Ship"] = {
301198,
},
["Scott Test Vehicle Record"] = {
301201,
},
["Encher"] = {
301276,
301277,
301997,
301998,
302000,
},
["Poção de Cura Abissal"] = {
301310,
301311,
},
["[DNT] Timer Aura"] = {
301334,
395459,
395627,
395628,
395629,
436082,
},
["[DNT] Event Complete"] = {
301339,
},
["Manta de Sela da Brisa do Mar"] = {
301378,
301403,
},
["[DNT] All Waves Complete"] = {
301390,
},
["[DNT] Wave Counter"] = {
301391,
301464,
},
["Bexiga de Couro Desencavada"] = {
301405,
},
["Decreto: Repeteco"] = {
301408,
},
["Superengrenagens"] = {
301418,
301473,
},
["Estouro Controlado"] = {
301424,
301425,
305787,
},
["Tussel Tonks Boss Aggro Conversation"] = {
301429,
},
["Evocar Muralha d'Água"] = {
301432,
},
["Campo de Força Temporário"] = {
301434,
301561,
},
["Rastrear Nathanos"] = {
301463,
301720,
301746,
301747,
},
["Agressão Geleificada"] = {
301465,
},
["Cosmetic - Hold Toolbox"] = {
301466,
},
["To Nazjatar! [DNT]"] = {
301467,
301468,
301469,
301470,
},
["Kill Credit - Ritual Incremented"] = {
301471,
},
["Saindo das Catacumbas"] = {
301472,
},
["Água Potencializada"] = {
301474,
301481,
397222,
},
["Desativar Água"] = {
301475,
301482,
301763,
},
["Canalizar Energia"] = {
301476,
301478,
301749,
301752,
1293867,
1303967,
},
["Espinho Perfurante"] = {
322736,
379986,
},
["Bateria Grátis"] = {
301479,
},
["Revival Vehicle Record"] = {
301480,
},
["Ritual Complete - Trigger Attack (DNT)"] = {
301485,
},
["Olhoz Galináceoz"] = {
301487,
},
["Circuito de Ferocidade"] = {
301490,
},
["Canalito da Tempestade"] = {
301493,
},
["Machado Esmagador"] = {
301496,
301498,
301533,
456655,
456656,
456658,
},
["Dentro da Arena"] = {
301501,
},
["Afixando Válvula de Alívio de Pressão"] = {
301505,
301555,
301566,
},
["[DNT] Tier 1 Chest"] = {
301507,
},
["[DNT] Tier 2 Chest"] = {
301508,
},
["[DNT] Tier 7 Chest"] = {
301509,
},
["[DNT] Tier 6 Chest"] = {
301510,
},
["[DNT] Tier 5 Chest"] = {
301511,
},
["[DNT] Tier 4 Chest"] = {
301512,
},
["[DNT] Tier 3 Chest"] = {
301513,
},
["Out of Bounds Tester"] = {
301514,
301515,
},
["Pico de Energia Colossal"] = {
301518,
},
["Fogo Potencializado"] = {
301519,
301563,
372979,
397220,
},
["Desativar Fogo"] = {
301520,
301568,
},
["Obter Escama Carregada"] = {
301654,
},
["Potencializar Escama Dormente"] = {
301527,
},
["Cancelar Potencializar Escama Dormente"] = {
301529,
},
["Supercondutor"] = {
301531,
},
["Terra Potencializada"] = {
301546,
301571,
},
["Desativar Terra"] = {
301547,
301573,
},
["[DNT] Participation Credit"] = {
301551,
308295,
312842,
313000,
313004,
313027,
313150,
313510,
313544,
313596,
314011,
314098,
314189,
315620,
317379,
},
["Aliviando Pressão"] = {
301552,
301556,
301569,
},
["Mestre de Voo: Kelya Lunapoente"] = {
301553,
},
["Deflexão Anodizada"] = {
301554,
},
["Cosmetic - Smoking"] = {
301560,
301565,
301567,
},
["Apertar o Grande Botão Vermelho"] = {
301572,
},
["Dispensar Shandris"] = {
301577,
},
["Poção de Cura Espiritual"] = {
301578,
},
["Eliminar Poças Próximas"] = {
301582,
},
["Laceração Direcionada"] = {
301583,
},
["Portão dos Doppel"] = {
301584,
301593,
},
["Provocação de Azshara 01"] = {
301585,
},
["Grito de Pré-lançamento da Onda Tóxica"] = {
301586,
},
["Carregar Livros Nagas"] = {
301588,
},
["Armadilha da Máquina - Jogador (Lançamento Reverso)"] = {
301594,
},
["Statue (DNT)"] = {
301614,
},
["Cliente do Bar"] = {
301615,
},
["Propagação"] = {
301616,
},
["Cancelar: Propagação"] = {
301617,
},
["Provocação de Azshara 02"] = {
301618,
},
["[DNT] Mug Offhand"] = {
301619,
},
["Evocar Doppel Gangue"] = {
301620,
},
["Descartar Dejetômato"] = {
301623,
301872,
},
["Erupção Elemental"] = {
301625,
},
["Relíquia do Império Negro"] = {
301699,
},
["[DNT] Flower Patch + Sunshaft"] = {
301630,
},
["[DNT] Flower Patch"] = {
301635,
},
["Incrementar Estado do Mundo"] = {
301636,
348834,
348835,
},
["Morte do Doppel Gângster"] = {
301637,
},
["Missão Invis 6"] = {
301639,
},
["Chitterspine Corpse Pile"] = {
301640,
},
["Poder Caótico"] = {
301643,
301644,
432225,
432226,
},
["Walton Conversation"] = {
301645,
},
["Contribuir: Valor de Recurso (40%)"] = {
301646,
},
["Contribuir: Valor de Recurso (16%)"] = {
301649,
},
["Contribuir: Valor de Recurso (80%)"] = {
301650,
},
["Contribuir: Valor de Recurso (6%)"] = {
301652,
},
["Destino Desolado"] = {
301653,
301665,
},
["[DNT] Scale of the Blue Aspect"] = {
301655,
},
["Colapso Mental"] = {
316771,
},
["Corrente da Alma"] = {
301944,
1242867,
1242882,
1242883,
1242900,
1245948,
1245978,
},
["Investir contra o Dest"] = {
301664,
},
["Estouro da Natureza"] = {
301666,
301668,
},
["Teleporte de Kalecgos"] = {
301669,
},
["PTR ONLY Set 8.1.5 Loyalist Choice [DNT]"] = {
301672,
},
["PTR ONLY Set 8.1.5 Non-Loyalist Choice [DNT]"] = {
301673,
},
["[DNT] Ellen Shadow State"] = {
301675,
},
["Kill Credit: Doppel Gate Event"] = {
301678,
},
["Boneco de Tiro Rápido"] = {
301682,
},
["Poção de Mana Espiritual"] = {
301683,
},
["Correntes d'Alma"] = {
301710,
342153,
353531,
353532,
354081,
354082,
},
["Monitor Vital"] = {
301685,
474287,
},
["Drill Rig Tutorial: Send Event"] = {
301688,
},
["Saraivada de Andarilhos"] = {
301690,
301694,
301721,
},
["Olho dos Andarilhos"] = {
301693,
},
["PH Nazjatar Upgrade"] = {
301695,
301696,
301697,
301698,
301700,
301702,
301703,
301704,
301705,
301706,
},
["Potencializar Item"] = {
301708,
},
["Memória Arcana"] = {
301713,
},
["Kill Credit: Threat List"] = {
301718,
302154,
344116,
344119,
344201,
344319,
},
["Barragem de Andarilhos"] = {
301723,
},
["Memória do Pacto"] = {
301727,
314461,
},
["[DNT] Tankard Main Hand"] = {
301728,
},
["Atualização da Conversa de Baine"] = {
301731,
},
["Esmagamento Pneumático"] = {
301734,
},
["Arcanocristal Bêntico - Ativar"] = {
301736,
301761,
305204,
},
["Arcanocristal Bêntico - Desativar"] = {
301738,
301762,
},
["Arcanocristal Bêntico"] = {
301739,
301758,
},
["Cheio de Dejetos"] = {
301740,
},
["Entrar na Fase"] = {
301743,
},
["Servir Travessa"] = {
301745,
466054,
},
["Fixar em Tess"] = {
301750,
},
["Soltar Dejetos"] = {
301751,
},
["Arcanocristal Piroclásmico"] = {
301765,
301900,
},
["Arcanocristal Piroclásmico - Ativar"] = {
301766,
301898,
305205,
},
["Arcanocristal Piroclásmico - Desativar"] = {
301767,
301899,
},
["Tormento Sombrio"] = {
301769,
},
["Rastrear Tess"] = {
301775,
},
["Reproduzir Cena - Avistando o Exército"] = {
301776,
},
["Vazio - Base"] = {
301777,
},
["Construction - Gears Visual - Reclamation Rig"] = {
301782,
},
["Evocar Guerreiro Humano"] = {
301783,
},
["Contribuição com o Maquinário de Reivindicação"] = {
301784,
},
["AOE Kill Credit: Reclamation Rig"] = {
301785,
},
["Ping Alliance to Capture Horde (DNT)"] = {
301787,
},
["Holographic Visual"] = {
301789,
301806,
},
["Arcanocristal Lítico"] = {
301791,
301859,
},
["[DNT] Check for Toy"] = {
301792,
},
["Arcanocristal Lítico - Ativar"] = {
301793,
301896,
305207,
},
["Arcanocristal Lítico - Desativar"] = {
301794,
301897,
},
["Evocar Lutador"] = {
301796,
},
["Evocar Guerreiro Elfo Noturno"] = {
301797,
},
["Entrada do Fenecido"] = {
301810,
},
["Chefe da Missão Caçador Assassino - Adicionar Jogadores à Lista de Ameaças"] = {
301811,
301812,
301813,
},
["Summon Cosmetic"] = {
301814,
},
["Dança do Caos"] = {
301819,
301847,
401134,
405284,
405285,
},
["Contribuir: Valor de Recurso (60%)"] = {
301824,
},
["Toque de Silivaz"] = {
301825,
},
["Spam de Peguem Eles!"] = {
301827,
},
["Toque de Pashmar"] = {
301829,
},
["Aborrecido"] = {
301831,
},
["Fervor Fanático"] = {
314383,
},
["Soco Pistonante"] = {
301844,
451128,
456611,
},
["Evocar Norbit"] = {
301845,
301848,
302310,
},
["Remover Interação da Mente Perdida"] = {
301846,
},
["Summoned Nuke Bot - Abandon Vehicle"] = {
301852,
},
["Pulo do Piratômato"] = {
301860,
},
["Reunir Exército"] = {
301863,
},
["Corrida Aquática"] = {
301865,
},
["Mega-aturdir"] = {
301866,
},
["Encontrar Jogador"] = {
301868,
},
["Gramofone: Gnomeregan"] = {
301873,
},
["Escolha de Música: Sem Música"] = {
301874,
},
["Escolha de Música: Gnomeregan"] = {
301878,
},
["Repulsão em Área"] = {
301880,
316883,
},
["Estado de Projeção"] = {
301904,
302327,
},
["Teleport to Capper Boss"] = {
301905,
},
["[DNT] Loot Cooldown"] = {
301906,
},
["Provocação de Azshara 03"] = {
301909,
},
["Provocação de Azshara 04"] = {
301910,
},
["Pra Cima!"] = {
301912,
369954,
370397,
},
["Concluído"] = {
301926,
364848,
1286799,
1286803,
1290785,
1290786,
1298544,
1299083,
},
["Aceitar \"O laboratório de Mardivas\""] = {
301927,
},
["Evocar Okani"] = {
301934,
302607,
},
["Pronto para Brindar"] = {
301939,
},
["Vínculo de Manapuff: Stratholme"] = {
301941,
},
["Já Travado"] = {
301942,
},
["[DNT] Honey Smash"] = {
301943,
},
["Brinde à Resistência"] = {
301945,
},
["Tempestade de Chamas do Crepúsculo"] = {
302090,
302099,
},
["Cosmetic - BarPatronStand and Drink Breakable (Gnome Mug)"] = {
301953,
},
["[DNT] Credit - Eastern Marker Examined"] = {
301955,
},
["[DNT] Credit - Western Marker Examined"] = {
301956,
},
["[DNT] Credit - Southern Marker Examined"] = {
301957,
},
["[DNT] Credit - Accord Formed"] = {
301958,
},
["Reproduzir Cena de Azshara"] = {
301959,
},
["Cosmetic - SitChairLow and Drink Breakable (Gnome Mug)"] = {
301960,
},
["[DNT] Conversation - Amathet RP"] = {
301962,
},
["[DNT] Conversation - Aqir RP"] = {
301964,
},
["[DNT] Conversation - N'Zoth RP"] = {
301965,
},
["[DNT] Conversation - Accord RP"] = {
301966,
},
["[DNT] Credit - Threat Complete"] = {
301970,
},
["[DNT] Launch Amathet Threat"] = {
301971,
},
["Evocar Oculeth"] = {
301978,
301983,
},
["Teleporte para Câmara do Coração"] = {
301979,
315926,
},
["Abandonar Missão - \"Eles fizeram sua escolha\""] = {
301980,
},
["Limpeza da Pedramar"] = {
302002,
},
["Couro Desencavado"] = {
302007,
302011,
},
["Técnica de Esfolamento: Couro Desencavado (Grau 1)"] = {
302008,
},
["Técnica de Esfolamento: Couro Desencavado (Grau 2)"] = {
302012,
},
["Técnica de Esfolamento: Couro Desencavado (Grau 3)"] = {
302013,
},
["Escama Pétrea"] = {
302014,
302016,
},
["Tentativa de Reconstruir"] = {
302017,
302018,
},
["Desmantelada"] = {
302019,
313781,
},
["Falar com Janius"] = {
302020,
},
["Neri nos Destroços"] = {
302024,
},
["Sobrepujado por Sussurros"] = {
302026,
},
["Favorecimento da Rainha"] = {
302029,
},
["Desgosto da Rainha"] = {
304757,
304758,
304759,
304760,
304761,
304762,
304763,
304766,
304768,
304770,
304771,
},
["Resistam Sós - Correto"] = {
302041,
},
["Entrem em Formação - Correto"] = {
302042,
},
["Sentença Deferida - Correta"] = {
302043,
},
["Obedeçam ou Sofram - Correto"] = {
302044,
},
["Repetir Tarefa Correto"] = {
302045,
},
["Ecodivisão"] = {
302046,
302051,
302085,
},
["Desagrado da Rainha"] = {
302047,
},
["[DNT] Ping - \"To Ramkahen\" Started"] = {
302050,
},
["Verificação de Conquista da Corte da Rainha"] = {
302054,
},
["Reproduzir RTC: Magni, Wrathion"] = {
302057,
302058,
},
["Saraivada de Setas Centelhantes"] = {
302088,
},
["Recompensa do Combatente Notório"] = {
302061,
302062,
302063,
302064,
302065,
},
["Recompensa do Desafiante Notório"] = {
302066,
302067,
302068,
302069,
302070,
},
["Recompensa do Duelista Notório"] = {
302071,
302072,
302073,
302074,
302075,
},
["Recompensa do Rival Notório"] = {
302076,
302077,
302078,
302079,
302080,
},
["Recompensa do Elite Notório"] = {
302081,
},
["Channel Ley Line"] = {
302084,
302091,
302095,
},
["Ping: Run to Oglethorpe"] = {
302086,
},
["Ping: Explode"] = {
302092,
},
["Ping: Guardian"] = {
302093,
},
["Ping: Battle Pet"] = {
302094,
},
["Wandering Phantasm Cosmetic"] = {
302097,
},
["Paladin Spawn Cosmetic"] = {
302101,
},
["Algarola da Neri"] = {
302108,
},
["[DNT] Teleport"] = {
302109,
302113,
302114,
302899,
304807,
311598,
314190,
314632,
314645,
314670,
318317,
319583,
319614,
320150,
321238,
321474,
326225,
329983,
335331,
339548,
339762,
342209,
347261,
347271,
351476,
352497,
353526,
353607,
353608,
353610,
353662,
358839,
359404,
359405,
359406,
360057,
360276,
360306,
360307,
365582,
366210,
372609,
376189,
376277,
385463,
404622,
406972,
406997,
422412,
425834,
430100,
430107,
430136,
430515,
431746,
433976,
438352,
441512,
457309,
466098,
466122,
466129,
466134,
466140,
466161,
468218,
469739,
469741,
469885,
469887,
471189,
473787,
1226497,
1227795,
1227911,
1238221,
1239272,
1239408,
1239464,
1239466,
1239467,
1239468,
1239469,
1239470,
1239471,
1239472,
1239529,
1239858,
1239943,
1239945,
1239946,
1239951,
1239959,
1240057,
1240372,
1240861,
1240866,
1243957,
1257710,
1265791,
1266224,
1269327,
1270725,
1271531,
1271532,
1271533,
1272461,
1272466,
1273130,
1273149,
1279625,
1281347,
1285817,
1286096,
1286153,
1286179,
1286261,
1286410,
1286419,
1286547,
1286588,
1286999,
1287054,
1287303,
1287345,
1289907,
1293600,
1294918,
1295255,
1318852,
1319068,
1319275,
},
["Abaixo da Unidade de Opressão Aérea HK-8"] = {
302111,
},
["Music Choice: TBD"] = {
302115,
302116,
302118,
302120,
302122,
},
["Investida do Colmilhão Velho"] = {
302117,
302121,
302124,
302126,
},
["Escolha de Música: Lista Completa"] = {
302123,
},
["Vinil: Gnomeregan Até Morrer"] = {
302127,
},
["Blackmane Cosmetic State"] = {
302129,
},
["Cosmético - Cabeça de Lula Mareskárnio"] = {
302130,
},
["Estado de Armadilha Fechada"] = {
302132,
},
["Vinil: Tempestade Cerebral de Mimiron"] = {
302133,
},
["Vinil: Batalha de Gnomeregan"] = {
302134,
},
["Vinil: Nas Profundezas de Ulduar"] = {
302136,
},
["Vinil: Triunfo de Gnomeregan"] = {
302137,
},
["Estado de Armadilha Aberta"] = {
302138,
302142,
302151,
302152,
},
["Blackmane Supercharged Cosmetic State"] = {
302149,
},
["Levado"] = {
302155,
302156,
},
["Loucura da Lesma!"] = {
302163,
302168,
302174,
},
["Cápsula de Escravo da Neri"] = {
302164,
},
["[DNT] Halls of Origination Image"] = {
302172,
},
["Visgo Estranho"] = {
302179,
},
["[DNT] Mogu'shan Vaults Image"] = {
302184,
},
["Para Voar"] = {
302186,
},
["Compêndio Altaneiro do Baluarte Místico"] = {
302190,
},
["Inserindo Miúdos"] = {
302194,
},
["Cosmetic - Dance Aura"] = {
302212,
},
["Envoltório Energizado"] = {
302213,
},
["Dafne Gingabruta: Tocar Música"] = {
302214,
},
["OOX-Bomber/MG - Player (Reverse Cast)"] = {
302218,
},
["U.I. do Feitiço Evocar Norbit"] = {
302220,
},
["Crescimento Esplendoroso"] = {
302222,
328015,
328016,
},
["Raízes Solapantes"] = {
302251,
},
["Primeira Arcanista Thalyssra Está Perto"] = {
302227,
},
["Evocar Primeira Arcanista Thalyssra"] = {
302228,
},
["Dispensar Thalyssra"] = {
302229,
},
["PTR ONLY Template Character War Campaign fixup [DNT]"] = {
302231,
},
["Cancelar: Raio-corda"] = {
302233,
},
["Investigando os Rumores"] = {
302238,
302239,
},
["Em Busca da Chave"] = {
302245,
302246,
},
["No Rastro da Veia do Mundo"] = {
302247,
},
["Fissura da Loucura"] = {
302255,
},
["Serviçais Caídos: Elemental do Oblívio"] = {
302259,
},
["Conhecimento do Explorador da Visão"] = {
302260,
},
["Conhecimento do Explorador da Visão: +10% Lembranças Purificadas"] = {
302261,
},
["Bolsão de Neri"] = {
302264,
},
["Bolsão de Xablau"] = {
302265,
},
["Fúria da Rainha"] = {
302284,
440188,
},
["Estala-espinha"] = {
302288,
},
["Conversa com Usha Ranca-olho"] = {
302290,
},
["Norbit: Alerta de Saída da Área"] = {
302292,
},
["Garra Cortante"] = {
302295,
388745,
464825,
},
["Conversa com Grumbol Vilmartelo"] = {
302296,
},
["Cosmetic - SitGround and Drink Breakable (Gnome Mug)"] = {
302298,
},
["20% do Revestimento - Saída do Norbit"] = {
302306,
},
["Dispositivo de Orientação Remota"] = {
302311,
},
["Crédito de Abate: Kalecgos Encontrado"] = {
302313,
},
["Receber Equipamentos de Guerreiro"] = {
302316,
},
["[UNUSED]Controlling"] = {
302320,
},
["[UNUSED]Enter Mine-Bot Vehicle [DNT]"] = {
302321,
},
["Absorção de Essência"] = {
302326,
},
["[UNUSED]Remove Mine"] = {
302328,
},
["The Restless Cabal [DNT]"] = {
302334,
},
["Moving Mine-Bot 5000 Knockback Effect [DNT]"] = {
302345,
},
["Concha do Mar Profundo"] = {
302350,
302568,
},
["[UNUSED]Tampering Deterrent Field"] = {
302351,
},
["Boneco de VO de Pisar Fundo"] = {
302353,
},
["Boneco de VO de Combustão"] = {
302354,
},
["Garganta do Caos"] = {
1271194,
},
["Anima da Vida Concentrada"] = {
302372,
},
["Expurgo da Loucura"] = {
302373,
},
["Azeroth Mini: Izira Engreneira"] = {
302389,
302506,
},
["Base da Azeroth Mini"] = {
302391,
},
["Azeroth Mini - Varredura de luta"] = {
302392,
},
["Azeroth Mini - Vamos lutar"] = {
302393,
},
["Cosmetic - ChannelCastOmni Breakable (Priest - Void)"] = {
302397,
},
["Cosmetic - ChannelCastOmni Breakable (Druid - Nature)"] = {
302400,
},
["Explosão da Miniatura de Azeroth"] = {
302401,
},
["Cosmetic - Using Wrench Breakable"] = {
302403,
1282575,
},
["Miniatura de Azeroth: Bitola Blocão"] = {
302404,
},
["Azeroth Mini: Robochave"] = {
302405,
303145,
},
["Visão sem Vistas"] = {
302406,
},
["Miniatura de Azeroth: Roadtrogg"] = {
302407,
},
["Base de Exibição de Azeroth Mini: Gnomecan"] = {
302408,
},
["Traje de Roadtrogg (Mini)"] = {
302409,
},
["Imagem Arcana"] = {
401648,
1228033,
1228034,
},
["Controlador de Energia"] = {
302413,
312019,
312498,
381759,
382827,
385423,
390784,
391094,
401897,
439749,
443357,
464555,
},
["Azeroth Mini: Superchispa"] = {
302416,
302557,
},
["Miniatura de Azeroth: Gasganete"] = {
302422,
},
["Miniatura de Azeroth: HK-8"] = {
302423,
},
["Miniatura de Azeroth: Rei Gnomecan"] = {
302424,
},
["Azeroth Mini: Erazmin"] = {
302425,
302519,
},
["Miniatura de Azeroth: Rolha Guardagago"] = {
302426,
},
["Canhão do Matador Caçador (mini)"] = {
302427,
},
["Pode Curar Chifre de Ébano"] = {
302430,
},
["Nível de Poder"] = {
302432,
302433,
302434,
302435,
302436,
302437,
302438,
302439,
302440,
302441,
302442,
302443,
302573,
},
["Azeroth Mini: Multifresa"] = {
302444,
302582,
},
["Trilha de Gelo"] = {
302452,
302453,
302522,
},
["[DNT] Summon Eye Spy Whisper"] = {
302458,
},
["[DNT] Pheromone Trail"] = {
302462,
},
["Azeroth Mini - Morte Instantânea"] = {
302464,
},
["Vasculhando"] = {
302471,
307070,
327844,
331337,
384145,
391032,
391034,
396582,
397613,
1234109,
1235128,
1290260,
1290360,
},
["Laceração Fantasmagórica"] = {
302474,
},
["Mordida Assombrada"] = {
302475,
},
["Digitalizador Semifacetado"] = {
302485,
305256,
},
["Evocar Civil"] = {
302479,
},
["Activate Ward - CustomSpell01"] = {
302482,
},
["Activate Ward - CustomSpell02"] = {
302484,
},
["Evocar Mão"] = {
302486,
310048,
},
["Reduto Arcano"] = {
302490,
},
["Dafne Gingabruta: Fone do DJ"] = {
302495,
},
["Relicário Aquoso"] = {
302496,
304540,
304541,
304542,
304543,
304544,
304609,
304615,
304616,
304651,
304652,
304653,
304654,
304655,
304656,
304657,
304658,
304659,
},
["Furor Florescente do Campo de Batalha"] = {
302499,
},
["Azeroth Mini: Neno Pechadas"] = {
302505,
302576,
},
["Picada Final"] = {
302507,
441485,
441489,
443487,
450697,
},
["Trogg Defeated Conversation"] = {
302510,
},
["Azeroth Mini: Bitola Blocão"] = {
302511,
},
["Gunker Defeated Conversation"] = {
302514,
},
["Corpo Exposto"] = {
302515,
},
["Junker Gang Defeated Conversation"] = {
302516,
},
["Azeroth Mini: Gasganete"] = {
302518,
},
["HK enroute to the Heaps Conversation"] = {
302520,
},
["HK a caminho de Ferro-velho do Bitola"] = {
302526,
},
["HK a caminho de Covil dos Sucatosso"] = {
302527,
},
["Soltar Lata Dragada"] = {
302528,
},
["Aliviando o Peso"] = {
302529,
304547,
304586,
},
["HK a caminho do Depósito Ferro Elétrico"] = {
302532,
},
["Lata Dragada"] = {
302533,
},
["Lodo Vivificado"] = {
302535,
302649,
312787,
},
["Marés Furiosas"] = {
302538,
302539,
302542,
},
["Jogadores entram no Ferro-velho do Bitola"] = {
302544,
},
["Javelin of Suramar (DNT)"] = {
302545,
302548,
},
["Fundo do Mar Rachado"] = {
302546,
},
["Delimitar RP de Introdução"] = {
302549,
},
["Azeroth Mini: Roadtrogg"] = {
302551,
},
["Jogadores entram no Covil dos Sucatosso"] = {
302553,
},
["Rei Trogg Grita com Jogadores"] = {
302554,
},
["Alerta de HK"] = {
302556,
},
["Azeroth Mini: HK-8"] = {
302559,
},
["Fae Boss 01 - Visibility and Conversation"] = {
302566,
},
["Play Scene - Seeing the Army"] = {
302567,
},
["Naga Channel"] = {
302569,
},
["Vivificando"] = {
302570,
302650,
},
["Azeroth Mini: Rei Gnomecan"] = {
302572,
},
["Azeroth Mini: Rolha Guardagago"] = {
302574,
},
["Marcar Azeroth Mini: Junkbrat"] = {
302575,
},
["Exúvia Espinhosa"] = {
302578,
},
["Jogadores Entram nos Destroços"] = {
302581,
},
["Azeroth Mini: Devastatrônico"] = {
302584,
302586,
},
["[DNT] Teleport - Mogu'shan Palace"] = {
302590,
},
["Saída de Veículo"] = {
302598,
},
["Fortitude na Linha de Frente"] = {
302599,
},
["Burnout VO Dummy"] = {
302600,
},
["Mão de Neptulon"] = {
302602,
},
["Play Scene - Meeting Azshara"] = {
302609,
},
["Passivo"] = {
302612,
302793,
428569,
},
["test knockback"] = {
302613,
},
["Pequena Algarola da Neri"] = {
302615,
},
["Flecha de Azeroth Mini"] = {
302616,
},
["Shared Aura"] = {
302625,
302627,
302628,
302629,
302630,
302631,
302632,
},
["Caracterização de Neri 01"] = {
302626,
},
["Caracterização de Neri 08"] = {
302634,
},
["Tenente Centauro Naga Presente"] = {
302638,
},
["Poen Pocket Trigger"] = {
302641,
},
["Dádiva das Marés"] = {
302642,
},
["Base de Exibição de Azeroth Mini: Nazjatar"] = {
302643,
302644,
},
["Corrupção Kypari"] = {
302647,
302741,
},
["Azeroth Mini: X-Lady Silazsi"] = {
302652,
},
["Azeroth Mini: X-Turg"] = {
302653,
},
["Finished Ralia's Ritual Aura (DNT)"] = {
302654,
},
["Azeroth Mini: X-Ulmath"] = {
302655,
},
["Cosmetic Unlock"] = {
302658,
},
["Neri POI Gate"] = {
302660,
},
["Neri Tremespinha"] = {
302661,
},
["Vim POI Gate"] = {
302663,
},
["Vim POI Tidestone"] = {
302665,
},
["Grama da Algarola da Neri, comprida"] = {
302666,
},
["Grama da Algarola da Neri, curta"] = {
302667,
},
["Distorcer a Realidade"] = {
302669,
302670,
},
["Boca-de-leão de Neri"] = {
302672,
},
["[DNT] Statue Visual"] = {
302673,
306901,
},
["Hidráxis"] = {
302675,
},
["Vim POI Zin-Azshari"] = {
302678,
},
["Neri POI Zin-Azshari"] = {
302679,
},
["Summon Wind (DNT)"] = {
302683,
},
["Neri - Quebrar Ovos"] = {
302684,
},
["Anti-Gravity Pack[DNT]"] = {
302685,
},
["Esperar"] = {
302686,
333028,
},
["Poen POI Nar'anan"] = {
302688,
},
["[DNT] Puzzle Solved"] = {
302705,
},
["Caracterização de Neri 02"] = {
302715,
},
["Caracterização de Neri 03"] = {
302716,
},
["Caracterização de Neri 04"] = {
302717,
},
["Caracterização de Neri 05"] = {
302719,
},
["Caracterização de Neri 06"] = {
302720,
},
["Troféu do Bate-rango da CervaFest"] = {
302723,
302750,
},
["[DNT] Summon Collision"] = {
302725,
},
["Retornar a Hidráxis"] = {
302726,
},
["Caracterização de Neri 07"] = {
302727,
},
["Caracterização de Neri 09"] = {
302728,
},
["Caracterização de Neri 10"] = {
302729,
},
["Campeão do Bate-rango da CervaFest"] = {
302730,
},
["Caracterização do Xablau 01"] = {
302737,
},
["Caracterização do Xablau 02"] = {
302738,
},
["Caracterização do Xablau 03"] = {
302739,
},
["Caracterização do Xablau 04"] = {
302740,
},
["Caracterização do Xablau 05"] = {
302742,
},
["Caracterização do Xablau 06"] = {
302743,
},
["Caracterização do Xablau 07"] = {
302744,
},
["Caracterização do Xablau 08"] = {
302745,
},
["Caracterização do Xablau 09"] = {
302746,
},
["Caracterização do Xablau 10"] = {
302747,
},
["Explosão de Aranha Motocéfala"] = {
302748,
},
["Carne de Enguia do Xablau"] = {
302749,
},
["Conchas do Xablau"] = {
302751,
},
["Água do Xablau"] = {
302752,
},
["Coleira do Xablau"] = {
302753,
},
["Ovo de Raia do Xablau"] = {
302754,
},
["Carne de Raia do Xablau"] = {
302755,
},
["Aura - Ground/Swim Interrupt"] = {
302756,
},
["Pergaminhos do Xablau"] = {
302757,
},
["Glória do Bate-rango da CervaFest"] = {
302758,
302759,
304930,
},
["Bocada do Leviatã"] = {
302763,
},
["Anti-Gravity Backpack - Reverse Cast Ride [DNT]"] = {
302765,
},
["Carregando Bicho Indefeso"] = {
302766,
302787,
},
["Duração de Mudança de Resistam Sós"] = {
302767,
},
["Desafiando a Gravidade"] = {
302771,
1239219,
},
["Algas Luminosas"] = {
302775,
},
["[UNUSED]Remove Mine Success Visual [DNT]"] = {
302777,
},
["Onda Sinuosa Potencializada"] = {
302779,
},
["Duração de Mudança de Entrem em Formação"] = {
302781,
},
["Duração de Mudança da Sentença Deferida"] = {
302782,
},
["Duração de Mudança de Obedeçam ou Sofram"] = {
302783,
},
["Duração de Mudança do Repeteco"] = {
302784,
},
["[DNT] Long Walk"] = {
302786,
302788,
302789,
},
["Raia-profunda Espectral Veloz"] = {
302794,
},
["Transmagneto Espectral Veloz"] = {
302795,
},
["Grifo Espectral Blindado Veloz"] = {
302796,
},
["Pterrordax Espectral Veloz"] = {
302797,
},
["Gossip Cooldown [DNT]"] = {
302801,
},
["[DNT] Bee On Wall"] = {
302802,
},
["Soltar Bicho Indefeso"] = {
302803,
},
["[DNT] Bee On Wall 02"] = {
302804,
},
["[DNT] Bee On Wall 03"] = {
302805,
},
["Hozen do Evento Derrotado"] = {
302806,
},
["8.2 Junkyard Dungeon - Sludge Boss - Achievement Critter - 01 Cosmetics"] = {
302817,
},
["Caracterização do Vim 01"] = {
302821,
},
["Caracterização do Vim 02"] = {
302822,
},
["Caracterização do Vim 03"] = {
302823,
},
["Caracterização do Vim 04"] = {
302824,
},
["Caracterização do Vim 05"] = {
302825,
},
["Caracterização do Vim 06"] = {
302826,
},
["Caracterização do Vim 07"] = {
302827,
},
["Caracterização do Vim 08"] = {
302828,
},
["Caracterização do Vim 09"] = {
302829,
},
["Caracterização do Vim 10"] = {
302830,
},
["Explosão da Missão do Vim"] = {
302831,
},
["Rompante da Missão do Vim"] = {
302832,
},
["Hidra da Missão do Vim"] = {
302833,
},
["Revelação da Missão do Vim"] = {
302834,
},
["Intruso!"] = {
302835,
336498,
},
["[DNT] Fade Out + Trigger Teleport"] = {
302838,
},
["[DNT] Fade Out"] = {
302839,
312216,
312220,
314007,
388775,
431768,
},
["Muitas Picadas Dolorosas"] = {
302842,
},
["Holosfera Visual"] = {
302845,
},
["Gerar Ameaça"] = {
302846,
},
["Digestão Bioelétrica"] = {
302852,
302857,
302862,
},
["Taoshi Está Por Perto"] = {
302854,
},
["First Pedestal Ping (DNT)"] = {
302871,
},
["Second Pedestal Ping (DNT)"] = {
302872,
},
["Third Pedestal Ping (DNT)"] = {
302873,
},
["Fourth Pedestal Ping (DNT)"] = {
302874,
},
["Ralia Ping (DNT)"] = {
302875,
},
["Verificação de Conclusão da Batalha"] = {
302876,
},
["Aura Inicial"] = {
302877,
},
["Escudo Inexaurível"] = {
302879,
302898,
},
["Teleporte: Andar J"] = {
302881,
},
["Técnica de Esfolamento: Escama Pétrea (Grau 1)"] = {
302886,
},
["Técnica de Esfolamento: Escama Pétrea (Grau 2)"] = {
302887,
},
["Técnica de Esfolamento: Escama Pétrea (Grau 3)"] = {
302888,
},
["[DNT] Trigger Wall Spears"] = {
302889,
},
["Canalização de Essência"] = {
1255417,
},
["Azeroth Mini: Safroneta"] = {
302891,
302894,
},
["Azucrinar"] = {
302893,
326756,
457425,
},
["Azucrinado"] = {
302895,
326761,
},
["Registro de Energizar"] = {
302897,
},
["[DNT] Summon Bee"] = {
1271106,
1271336,
1275660,
},
["[DNT] Trigger Fade + Execute Teleport Delay"] = {
302902,
},
["[DNT] Arrival Ping"] = {
302903,
},
["Runa Vantus: Rainha Azshara"] = {
302913,
302914,
},
["Alteração de Realidade"] = {
302916,
302952,
302953,
302957,
302961,
302962,
302984,
302985,
},
["Armadilha de Lança"] = {
302919,
303743,
303744,
1249670,
1253933,
1278795,
1293592,
1295880,
1295881,
},
["Lady Priscilla Grimpagris"] = {
302920,
},
["Sifão"] = {
302921,
},
["Sobrecarregado de Azerita"] = {
302922,
},
["[DNT] Zoratroid Death"] = {
302925,
},
["Stand Alone Mythic Area Trigger"] = {
302934,
},
["Cara de Tacho"] = {
302935,
},
["Form Ranks Mythic Area Trigger"] = {
302938,
},
["Repeat Performance Mythic Area Trigger"] = {
302941,
},
["Deferred Sentence Mythic Area Trigger"] = {
302942,
},
["Captura da Presa"] = {
302943,
398782,
},
["Obey or Suffer Mythic Area Trigger"] = {
302944,
},
["ABELHAS?!"] = {
302945,
},
["Vingança dos Mortos"] = {
302946,
},
["Transmissão: Projetos de Recurso"] = {
302947,
},
["Batida Condutora"] = {
302948,
},
["Feitiço de Promulgação de Decreto"] = {
302959,
},
["Chegada de Azshara"] = {
302974,
},
["Charged Cog Visual"] = {
302975,
},
["Ascensão de Grimpagris"] = {
302976,
},
["Criar Saque"] = {
302978,
},
["Fatiamento da Mente"] = {
302979,
},
["Endless Tincture of Renewed Combat (DNT)"] = {
302996,
},
["Siren's Alchemist Stone (DNT)"] = {
302997,
},
["Bonequinho de Safroneta Flaivvers"] = {
303000,
},
["Efeito Secundário"] = {
303001,
329535,
329546,
},
["Brewfest - Alliance - Tapping Of The Keg - Event Starting - SOUND"] = {
303004,
},
["Coração Arcano"] = {
303211,
},
["Leal até o Fim"] = {
303250,
303365,
},
["Marés Ondulantes"] = {
303388,
},
["Brewfest - Alliance -InvasionEvent - EventStart - SOUND"] = {
303010,
},
["Brewfest - Alliance - InvasionEvent - EventEnd - SOUND"] = {
303013,
},
["Brewfest - Alliance - Tapping Of The Keg - CountDown Cheers - SOUND"] = {
303014,
},
["Brewfest - Alliance - Tapping Of The Keg - Final Cheer - SOUND"] = {
303015,
},
["Montaria Subaquática de Nazjatar"] = {
303016,
},
["[DNT] Teleport: Thundetotem"] = {
303019,
},
["Placeholder [DNT]"] = {
303029,
303031,
303032,
},
["Edict of the Myrmidon - Controller (DNT)"] = {
303040,
},
["Édito do Mirmidão"] = {
303041,
},
["Edict of the Sea Witch - Controller (DNT)"] = {
303042,
},
["Baixar a Barreira de Proteção"] = {
303043,
305186,
},
["Édito da Bruxa do Mar"] = {
303044,
},
["Retornar à Proteção"] = {
303047,
},
["Medidor de Engasgo"] = {
303051,
303232,
},
["Summon Cole (DNT)"] = {
303064,
},
["Summon Cole - Combat Training (DNT)"] = {
303065,
306397,
},
["Roped (DNT)"] = {
303067,
},
["Summon Rupert - Combat Training (DNT)"] = {
303068,
},
["Brewfest - Horde - Tapping Of The Keg - Event Starting - SOUND"] = {
303069,
},
["Brewfest - Horde - Tapping Of The Keg - Final Cheer - SOUND"] = {
303070,
},
["Brewfest - Horde - Tapping Of The Keg - CountDown Cheers - SOUND"] = {
303071,
},
["Brewfest - Horde - InvasionEvent - EventEnd - SOUND"] = {
303072,
},
["Brewfest - Horde -InvasionEvent - EventStart - SOUND"] = {
303073,
},
["Multiplier Dummy Aura (DNT)"] = {
303074,
},
["Canalização"] = {
333966,
336283,
336309,
336312,
337380,
337382,
337386,
337394,
337451,
338617,
339283,
339313,
339464,
341389,
344146,
344637,
1250718,
},
["Crackling Orb Cosmetics"] = {
303079,
},
["Jump Behind (DNT)"] = {
312755,
312757,
},
["Cole Aura - Phase 1 (DNT)"] = {
303083,
},
["Contribuir com Baterias (1) - Plataforma de Lançamento 1"] = {
303086,
},
["Contribuir com Baterias (1) - Plataforma de Lançamento 2"] = {
303087,
},
["Contribuir com Baterias (1) - Plataforma de Lançamento 3"] = {
303088,
},
["Contribuir com Baterias (1) - Plataforma de Lançamento 4"] = {
303090,
},
["Contribuir com Baterias (1) - Plataforma de Lançamento 5"] = {
303091,
},
["Contribuir com Baterias (1) - Plataforma de Lançamento 6"] = {
303092,
},
["Contribuir com Baterias (1) - Plataforma de Lançamento 7"] = {
303093,
},
["Raio Escalonador"] = {
303097,
},
["Azeroth Mini - Response Combat Ping"] = {
303098,
},
["Seta de Cancelamento de Azeroth Mini"] = {
303107,
},
["Cole Aura - Phase 2 (DNT)"] = {
303108,
},
["Cole Aura - Phase 3 (DNT)"] = {
303116,
},
["Combat Training Complete (DNT)"] = {
303120,
317091,
},
["Rope Training Complete (DNT)"] = {
303122,
},
["Corrente Purificante"] = {
303125,
},
["Recipientes de Energia"] = {
303128,
},
["Reproduzir Cena - Navio na Cachoeira"] = {
303129,
},
["Azeroth Mini - Luta com Você - Derrota"] = {
303130,
},
["Azeroth Mini - Luta com Você - Sua Vez"] = {
303131,
},
["Baiacu Explosivo"] = {
305313,
305314,
305315,
305331,
},
["Azeroth Mini - Luta com Você - Fim da Luta"] = {
303136,
},
["Play Scene Meet Other Faction (Alliance)"] = {
303138,
},
["Azeroth Mini - Battle You - AOE SPECIAL Attack"] = {
303139,
},
["Azeroth Mini - Battle You - BEGIN - SPECIAL Attack"] = {
303140,
},
["Explosão de Azeroth Mini"] = {
303143,
},
["Azeroth Mini - Especial do Superchispa"] = {
303159,
},
["Escudo Coralino"] = {
303160,
},
["Azeroth Mini: Pascal-R31"] = {
303163,
303170,
},
["Azeroth Mini - Esquilo"] = {
303164,
},
["Feedback"] = {
303168,
303644,
1241316,
},
["Azeroth Mini: Bichômato"] = {
303171,
303173,
},
["Azeroth Mini - Limpeza"] = {
303174,
},
["Vínculo Elétrico"] = {
303184,
304856,
305692,
305693,
},
["Em Formação"] = {
303188,
},
["Raiva Abissal"] = {
303197,
303198,
455307,
},
["Widget Aura"] = {
303208,
},
["Onipotência"] = {
303212,
},
["Ping Rupert (DNT)"] = {
303216,
},
["Escravização de Espírito"] = {
303217,
303219,
},
["Chamariz"] = {
303223,
303224,
303759,
303797,
303799,
303801,
342166,
342167,
342187,
342196,
440553,
440562,
},
["Comando da Rainha"] = {
303225,
303244,
399071,
399073,
},
["Fixar em Taoshi"] = {
303229,
},
["Encantamento Esperançoso"] = {
303230,
},
["Random Talk Trigger"] = {
303231,
},
["Remover Ações Errantes"] = {
303235,
},
["Campo Anti-invasão"] = {
303252,
},
["Fúria do Senhor da Maré"] = {
303260,
399069,
},
["Flag Flight Point - Alliance"] = {
303261,
},
["Evocar: Warg da Morte"] = {
303263,
},
["Flag Flight Point - Horde"] = {
303271,
},
["Visão do Óbito"] = {
303431,
},
["Expurgar Bola de Fogo"] = {
303281,
},
["Presa da Caçadora"] = {
303298,
},
["Cancelar Campo Anti-invasão"] = {
303307,
},
["Corte de Cabelo"] = {
303309,
303323,
303435,
},
["Saída da Área da Missão"] = {
303313,
},
["Abate Instantâneo da Saída da Área da Missão"] = {
303314,
},
["Pintura do Mecafelino"] = {
303315,
},
["Conceder Lembranças"] = {
303317,
304950,
304994,
304995,
307687,
},
["Carregando Pergaminhos"] = {
303321,
},
["Pop!"] = {
1258150,
},
["Definir Quantidade de Moeda"] = {
303329,
303331,
303336,
303337,
303340,
303341,
303354,
303394,
303395,
},
["Colmeia"] = {
303330,
},
["8.2 Nazjatar - Week 1 - Horde - Eel Raid Boss - Spawn SOUND [DNT]"] = {
303335,
},
["[DNT] N'Zoth Whispers"] = {
303338,
303434,
304833,
},
["Supimpa"] = {
338348,
373765,
},
["Salva de Azerita"] = {
303351,
},
["Carga Bioelétrica"] = {
303580,
},
["Tesouro dos Mares"] = {
303355,
},
["Frenesi Delirante"] = {
303584,
},
["Aprimoramento de Apito do Mestre de Voo: Nazjatar"] = {
303357,
},
["[DNT] Aviana Wind  Missile"] = {
303359,
},
["[DNT] Aviana Wind Missile"] = {
303360,
},
["Disparo Espinhoso"] = {
303364,
1266090,
},
["Jorro Eletrificado"] = {
303446,
},
["Carga Liberada"] = {
303385,
303387,
},
["Evocar Guardião de Presas"] = {
303377,
},
["Teleporte para Acampamento da Confluência das Marés"] = {
303383,
},
["8.2 Nazjatar - Week 1 - Horde - Eel Raid Boss - Despawn SOUND [DNT]"] = {
303393,
304863,
},
["Ameaça: Uldum"] = {
303402,
},
["Activate Power Meter - Stand"] = {
303407,
},
["Activate Power Meter - Hold"] = {
303410,
},
["Activate Power Meter - Decay"] = {
303411,
},
["Activate Power Meter - CustomSpell01"] = {
303413,
},
["Activate Power Meter - CustomSpell02"] = {
303414,
},
["Activate Power Meter - CustomSpell03"] = {
303415,
},
["Activate Power Meter - Open"] = {
303416,
},
["Activate Power Meter - Opened"] = {
303417,
},
["Activate Power Meter - Close"] = {
303418,
},
["Activate Power Meter - Closed"] = {
303419,
},
["Activate Power Meter - Birth"] = {
303420,
},
["Bret Test Item Create"] = {
303425,
},
["Ritual Complete - Burst (DNT)"] = {
303429,
},
["Mineratron 5000"] = {
303442,
},
["Conviva da Rainha"] = {
303445,
},
["Make NPCs Neutral to Alliance ForceReact [DNT]"] = {
303452,
},
["Grande Cutilada"] = {
303453,
},
["Maquinações Titânicas"] = {
303457,
},
["Máscara Sem-rosto do Audacioso"] = {
313414,
313436,
314714,
},
["[DNT] Shared Health"] = {
303461,
303462,
1232682,
1232683,
1232687,
1282451,
1282452,
},
["Sabedoria do Voo"] = {
303466,
},
["Wekemara World Boss - Player Tester"] = {
303477,
303479,
},
["Subjugar Brutamontes"] = {
303481,
},
["Sangue de N'Zoth"] = {
303483,
307559,
},
["Water Lightning Visual"] = {
303486,
},
["Natação"] = {
303487,
333688,
403075,
},
["Assadeira do Junkbrat"] = {
303489,
303490,
303769,
},
["Water Channel Visual"] = {
303494,
},
["Aniquilação de Pedregulho"] = {
303497,
},
["Coral Sanguinário"] = {
303520,
444434,
},
["Exit Mine-Bot Vehicle [DNT]"] = {
303507,
},
["[DNT] Caverns of Time Portal Channel"] = {
303508,
},
["Portal para as Cavernas do Tempo"] = {
303510,
466599,
466601,
},
["Desemaranhar"] = {
466282,
1287805,
},
["[DNT]Summon: Tier 1 Stalker"] = {
303527,
},
["Intrepidez de Azshara"] = {
303531,
303534,
},
["Perfeição de Azshara"] = {
303535,
},
["Astúcia de Azshara"] = {
303537,
},
["[DNT] Mount Acquisition Cover"] = {
303538,
},
["Crueldade de Azshara"] = {
303539,
},
["Tracking Quest Complete - Weapon - Last Weapon"] = {
303544,
},
["Correntes Reconfortantes"] = {
303546,
},
["[DNT] Drone Hatch Scene"] = {
303547,
},
["[DNT] Honey Bee Hatch Scene"] = {
303548,
},
["[DNT] Queen Hatch Scene"] = {
303549,
},
["[DNT] Teleport + Fade In"] = {
303551,
},
["Montar em Serpente"] = {
303555,
},
["Comer Queijo"] = {
303557,
},
["[UNUSED]Remove Impediment Visual [DNT]"] = {
303561,
},
["Lança Peçonhenta"] = {
1295790,
1295799,
1295800,
},
["Coral Navalha"] = {
303565,
303568,
303570,
303572,
},
["Evocar: Aranha Medonha"] = {
303578,
303751,
},
["Resíduo Sanguíneo"] = {
303597,
303682,
},
["Placa Lógica Crítica"] = {
303590,
305340,
306402,
306403,
},
["Placa Lógica Rápida"] = {
303592,
305341,
306404,
306405,
},
["Placa Lógica Magistral"] = {
303595,
305342,
306406,
306407,
},
["Placa Lógica Versátil"] = {
303596,
305343,
306409,
306410,
},
["Cosmetic - Sit + Work on Arm [DNT]"] = {
303599,
},
["Máscara Sem-rosto dos Aflitos"] = {
313417,
313438,
314717,
},
["Bênção da Lua"] = {
303601,
303860,
1253825,
},
["Ritual da Lua"] = {
303602,
303721,
},
["Arma de Haste Energizada"] = {
303605,
303606,
},
["Alma Perene"] = {
1287105,
},
["Caixa de Foguete"] = {
303615,
},
["Jogo - Ativo"] = {
303617,
},
["Jogo - Ativo - Cancelar"] = {
303620,
},
["O Melhor de Nós"] = {
303626,
},
["Ponche Oceânico Bioluminescente"] = {
303628,
},
["Encanto"] = {
303631,
303632,
},
["Lâminas Imbuídas em Tempestade"] = {
303677,
},
["Evocar Energizado"] = {
303681,
},
["[DNT] Statue Effect"] = {
303683,
},
["Enchendo..."] = {
452896,
452898,
},
["Tornado Estrepitante"] = {
303690,
303694,
},
["[DNT] Awaken"] = {
303691,
},
["Aprender Essência de Azerita"] = {
303703,
},
["[DNT] Rep Delay"] = {
303705,
303708,
303710,
},
["Dragador Capturado - Recompensa 001"] = {
303715,
},
["Tempestade dos Eternos"] = {
303723,
303724,
},
["Disparo de Fogos de Artifício"] = {
303720,
},
["Aniquilação Purificante"] = {
303736,
303742,
303755,
303757,
},
["Veículo de Serpente"] = {
303730,
},
["[DNT] Trigger Ceiling Spears"] = {
303740,
},
["Abate Esmagador"] = {
303741,
},
["Reconhecimento do Palácio"] = {
303749,
305280,
},
["Sentinela Congelada"] = {
303752,
},
["Enviar Ping a Passageiro"] = {
303754,
307171,
366464,
444988,
},
["Remover Bandeira de Duelo"] = {
303763,
},
["Participação"] = {
303764,
},
["Catapulta"] = {
303789,
},
["[DNT] Ping Tiles"] = {
303790,
303792,
303806,
},
["[DNT] Air Tile Trigger"] = {
303791,
},
["[DNT] Storm Tile Trigger"] = {
303793,
},
["[DNT] Storm Tile Active"] = {
303796,
},
["Exército de Azshara"] = {
303802,
306176,
306177,
},
["Peste das Chamas"] = {
303803,
303805,
303811,
},
["[DNT] Fire Tile Trigger"] = {
303807,
},
["Aspirador de Manjubinha - Cancelar"] = {
303809,
},
["Campo de Opressão"] = {
303810,
},
["[DNT] Fire Tile Active"] = {
303812,
},
["Void Periodic Visual"] = {
303813,
303814,
304331,
304332,
},
["[DNT] Air Tile Active"] = {
303815,
},
["Stage 2 Area Trigger Loc 2 Attack [DNT]"] = {
303817,
},
["Water Periodic Visual"] = {
303821,
303822,
304329,
304330,
},
["Conflito"] = {
303823,
303892,
303894,
304086,
304088,
304121,
304375,
304720,
304724,
304775,
308986,
},
["Conflito e Tribulação"] = {
303824,
303868,
303891,
303897,
304014,
304015,
304016,
304017,
304018,
304019,
304020,
304021,
304022,
304023,
305350,
305352,
},
["Escudo Majestoso"] = {
303829,
},
["Purificação Eliminada"] = {
303839,
},
["Tisana de Cura Alquímica"] = {
303851,
},
["Anel do Amante Amaldiçoado"] = {
303855,
304923,
304943,
},
["[DNT] Tiles Reset"] = {
303861,
},
["Armadilha de Redemoinho"] = {
303862,
303863,
},
["[DNT] Ping Shandris"] = {
303865,
342915,
342916,
},
["Limpar Moeda"] = {
303866,
},
["Flag Tracking Quest [DNT]"] = {
303884,
453564,
453565,
455046,
455047,
455048,
455049,
455051,
455053,
469629,
470113,
470121,
470134,
473103,
473104,
473105,
473106,
473107,
473108,
473109,
1215176,
1218654,
1218655,
1218656,
1218657,
1218658,
1218659,
1218660,
1218661,
1218662,
1218663,
1218664,
1218665,
1218666,
1218667,
1234082,
},
["Sem EXP/Saque"] = {
303887,
},
["Engolir Inteiro"] = {
303895,
},
["Arcane Wall [DNT]"] = {
303896,
},
["Evocar: Elemental do Orgulho"] = {
303900,
},
["[DNT] Ping - Secret Stairs Open"] = {
303901,
},
["8.2 Nazjatar - World Boss - Bonus Roll - Ulmath"] = {
303908,
},
["8.2 Nazjatar - World Boss - Bonus Roll - Wekemara"] = {
303910,
},
["8.2 Nazjatar - World Boss - Bonus Roll Prompt"] = {
303912,
303914,
},
["Abate do Algano"] = {
303918,
},
["Engraxado"] = {
303924,
},
["Lâminas da Tempestade"] = {
303935,
},
["Influência do Encantador"] = {
303943,
},
["Meca-perfeição Turbo"] = {
303947,
},
["Mecaranha"] = {
303948,
},
["Reforço"] = {
354328,
359933,
384262,
455670,
},
["[DNT] Conversation - Statue Moved"] = {
303959,
},
["[DNT] Conversation - Tile Pressed"] = {
303960,
},
["Perda de Sanidade"] = {
303964,
314365,
314366,
},
["Incubação de Zoatroide"] = {
305322,
305338,
},
["Pancada de Água-viva"] = {
305346,
},
["Retornar à Entrada"] = {
303967,
},
["Martelão Martelado"] = {
303968,
},
["Pintura do Aerodeslizador"] = {
303991,
},
["Azeroth Mini - Cogstar Visual"] = {
303996,
},
["Azeroth Mini - Cogstar Effect"] = {
303999,
},
["Azeroth Mini - Ciência"] = {
304001,
304003,
304004,
},
["Exit Macaw Check"] = {
304024,
},
["Glifo das Profundezas Sombrias"] = {
304028,
},
["Glifo de Fúria Vaporífera"] = {
304031,
},
["Glifo das Ondas Frias"] = {
304034,
},
["Glifo de Abelhas Atrozes"] = {
304039,
},
["Transformação do Elemental da Água das Profundezas Sombrias"] = {
304044,
},
["Transformação do Elemental da Água Vaporoso"] = {
304045,
},
["Transformação do Elemental da Água da Onda Encapelada"] = {
304046,
},
["Tribulação"] = {
304055,
304056,
304081,
304089,
304123,
304125,
304533,
305148,
305723,
},
["Condutor"] = {
304063,
},
["Drenar Orgulho"] = {
304087,
},
["[DNT] Conversation - Underground Door Opened"] = {
304094,
},
["Atualizar Registro de Veículo de Renascimento"] = {
304099,
},
["[DNT] Conversation - First Door Opened"] = {
304100,
},
["Marca da Aniquilação"] = {
304106,
},
["Sucata Enferrujada"] = {
304113,
},
["Naga Centaur/Council Reuseable Spell 01"] = {
304127,
},
["Naga Centaur/Council Reuseable Spell 03"] = {
304130,
},
["Naga Centaur/Council Reuseable Spell 04"] = {
304131,
},
["Naga Centaur/Council Reuseable Spell 05"] = {
304132,
},
["Naga Centaur/Council Reuseable Spell 06"] = {
304133,
},
["Naga Centaur/Council Reuseable Spell 07"] = {
304135,
},
["Naga Centaur/Council Reuseable Spell 08"] = {
304136,
},
["Masmorra de Drustvar - No Caminho - Teste de Fracasso"] = {
304138,
},
["Naga Centaur/Council Reuseable Spell 11"] = {
304140,
},
["Naga Centaur/Council Reuseable Spell 12"] = {
304141,
},
["Naga Centaur/Council Reuseable Spell 13"] = {
304142,
},
["Naga Centaur/Council Reuseable Spell 14"] = {
304143,
},
["Revendreth Reuseable Spell 02"] = {
304145,
},
["Revendreth Reuseable Spell 03"] = {
304147,
},
["Revendreth Reuseable Spell 04"] = {
304148,
},
["Revendreth Reuseable Spell 05"] = {
304149,
},
["Revendreth Reuseable Spell 06"] = {
304150,
},
["Revendreth Reuseable Spell 07"] = {
304152,
},
["Revendreth Reuseable Spell 08"] = {
304153,
},
["Revendreth Reuseable Spell 09"] = {
304154,
},
["Revendreth Reuseable Spell 10"] = {
304155,
},
["Revendreth Reuseable Spell 11"] = {
304156,
},
["Revendreth Reuseable Spell 13"] = {
304158,
},
["Revendreth Reuseable Spell 14"] = {
304159,
},
["[DNT] Conversation - Step 05 Complete"] = {
304174,
},
["Enviar Ping a M.A.D.R.E."] = {
304181,
},
["Paulada Severa"] = {
304182,
},
["Self Stun - (Visual only)"] = {
304184,
},
["Simpatia"] = {
304198,
},
["Mangual de Tentáculo"] = {
304205,
304207,
304208,
304232,
304248,
},
["Stormling Spawn Visual"] = {
304210,
},
["Aura de Condição"] = {
304219,
305537,
309551,
309559,
315471,
315994,
315998,
317637,
317638,
341899,
},
["See Recap Cutscene [ DNT]"] = {
304220,
305210,
305364,
314460,
},
["Tomando uma golada..."] = {
304223,
},
["[DNT] Boss Defeat Backup"] = {
304233,
},
["Simpatia: Grau 1"] = {
304234,
},
["Memória das Profundezas"] = {
304237,
304238,
304239,
304272,
304336,
304448,
304449,
304450,
},
["Realidade Distorciva"] = {
304241,
},
["[DNT] Clear Quest Highlight"] = {
304250,
},
["Olho Vigilante de Saurfang"] = {
304252,
},
["Cosmetic Flare"] = {
304257,
432189,
},
["Cosmetic Spirit Chains"] = {
304263,
},
["[DNT] Ping - Engine Activated"] = {
304265,
},
["Sussurros Calmantes"] = {
304274,
},
["Jaula de Almas"] = {
304276,
304279,
307845,
307846,
324457,
324458,
327651,
},
["Corrupção Descontrolada"] = {
304282,
304285,
},
["Activate Titan Console - Stand"] = {
304283,
},
["Activate Titan Console - Open, Opened"] = {
304284,
},
["Activate Titan Console - Custom1"] = {
304286,
},
["Activate Titan Console - Close, Closed"] = {
304287,
},
["Activate Titan Console - Custom2"] = {
304288,
},
["Activate Titan Console - Custom3"] = {
304289,
},
["[DNT] Ping - HoA Linked"] = {
304290,
},
["Fixar Thrall"] = {
304291,
304293,
},
["Fixar Saurfang"] = {
304292,
304294,
},
["Criar Coroa"] = {
304295,
},
["[DNT] Self Screen Shake"] = {
304296,
},
["Mostrar Cajado"] = {
304299,
},
["Teleporte para o Templo da Serpente de Jade"] = {
304304,
},
["Botas de Placa do Combatente Portentoso"] = {
304307,
},
["Manoplas de Placa do Combatente Portentoso"] = {
304308,
},
["Teleporte para Fora do Templo da Serpente de Jade"] = {
304309,
},
["[DNT] Entrance Teleport"] = {
304310,
},
["Atemporalidade"] = {
304311,
},
["Grevas de Placa do Combatente Portentoso"] = {
304312,
},
["[DNT] Exit Teleport"] = {
304313,
469299,
},
["Escudo do Combatente Portentoso"] = {
304314,
},
["Cinta de Placa do Combatente Portentoso"] = {
304315,
},
["Guarda-braços de Placa do Combatente Portentoso"] = {
304317,
},
["Alfanje do Combatente Portentoso"] = {
304318,
},
["Quebra-deque do Combatente Portentoso"] = {
304320,
},
["Magilâmina do Combatente Portentoso"] = {
304322,
},
["Estoque do Combatente Portentoso"] = {
304323,
},
["Arma de Haste do Combatente Portentoso"] = {
304324,
},
["Canalização de Caos Direcionada"] = {
304326,
},
["Emanações Cáusticas"] = {
304359,
},
["Check"] = {
304378,
},
["[DNT] Credit - Ambush Defeated"] = {
304381,
},
["Whisper Points 0 @ Target"] = {
304383,
},
["Ajudante Autômato"] = {
304385,
304390,
304407,
304408,
304467,
304468,
},
["Placeholder Cutscene Announce [DNT]"] = {
304393,
},
["Propriedade Perdida"] = {
304394,
},
["Evocar Ajudante Autômato"] = {
304395,
},
["Acesso Restrito"] = {
304396,
},
["Sharas'dal"] = {
304397,
},
["Teleporte: Monte Navalha"] = {
304399,
305209,
},
["Salva Glacial"] = {
1239736,
1239743,
1241412,
},
["Leão Autômato"] = {
304405,
},
["Pretor"] = {
304411,
},
["Botinas de Couro do Combatente Portentoso"] = {
304412,
},
["Manoplas de Couro do Combatente Portentoso"] = {
304415,
},
["Perneiras de Couro do Combatente Portentoso"] = {
304418,
},
["Cinta de Couro do Combatente Portentoso"] = {
304421,
},
["Guarda-braços de Couro do Combatente Portentoso"] = {
304424,
},
["Botinas de Malha do Combatente Portentoso"] = {
304427,
},
["Manoplas de Malha do Combatente Portentoso"] = {
304430,
},
["Perneiras de Malha do Combatente Portentoso"] = {
304433,
},
["Cinta de Malha do Combatente Portentoso"] = {
304436,
},
["Guarda-braços de Malha do Combatente Portentoso"] = {
304439,
},
["Arco do Combatente Portentoso"] = {
304442,
},
["ForceCast - CustomSpell02"] = {
304445,
},
["Forcecast - Activate Ward - CustomSpell01"] = {
304446,
},
["Bocarra da Hidra"] = {
304451,
304453,
},
["[DNT] Enable The Haunting"] = {
304455,
},
["Incinerado"] = {
304464,
305034,
305037,
},
["Medidor de Vida"] = {
304466,
},
["Golias"] = {
304469,
},
["Torre do Carcereiro"] = {
304470,
},
["Caldeirão Fervente"] = {
304474,
},
["Massa de Almas"] = {
304477,
304478,
},
["Ping [DNT]"] = {
304480,
333076,
333166,
334020,
337358,
339441,
339537,
387537,
388495,
389022,
393613,
393614,
393755,
393920,
393921,
393922,
393923,
393924,
393925,
393926,
393927,
393928,
397743,
398598,
401206,
403277,
405184,
405185,
408825,
409851,
414529,
416875,
419971,
420357,
420583,
420978,
421078,
422802,
437089,
437106,
441241,
443137,
447108,
456301,
458848,
463683,
1223089,
1225148,
1229047,
1237812,
1238019,
1243815,
1288035,
},
["Alga Agarradora"] = {
304535,
},
["Transformação de Janius"] = {
304497,
},
["Grifo de Montaria"] = {
304498,
},
["Quiet Aura [DNT]"] = {
304499,
304742,
},
["Waterwall Reaction [DNT]"] = {
304506,
},
["Charco Derradeiro"] = {
304510,
},
["[DNT] Fake Melee"] = {
304513,
304515,
304516,
304517,
},
["Cleansing Light Visual 1"] = {
304521,
},
["Cara-de-clava está Perto"] = {
304522,
},
["Evocar Cara-de-clava"] = {
304524,
305960,
312504,
},
["Evocar Lorde Camarista"] = {
304527,
},
["Lorde Camarista está Perto"] = {
304528,
},
["[DNT] Building"] = {
304536,
},
["Fragmento de Sanidade"] = {
313284,
313285,
313305,
313306,
313307,
313315,
313316,
313322,
317892,
317893,
317895,
317913,
},
["Gunker Player Tester"] = {
304554,
304555,
},
["Restauração de Sanidade"] = {
304557,
},
["Luz Purificante Próxima"] = {
304558,
},
["Manto de Cetim do Combatente Portentoso"] = {
304565,
},
["Botas de Cetim do Combatente Portentoso"] = {
304568,
},
["Meias-luvas de Cetim do Combatente Portentoso"] = {
304571,
},
["Calças de Cetim do Combatente Portentoso"] = {
304574,
},
["Cinto de Cetim do Combatente Portentoso"] = {
304577,
},
["Braçadeiras de Cetim do Combatente Portentoso"] = {
304580,
},
["[DNT] Lightning Strike"] = {
304585,
1266683,
1266685,
1266691,
1266693,
},
["[DNT] Hangin' Out"] = {
304587,
304588,
},
["Andar na Carruagem do Retiro Sombrio"] = {
304590,
304592,
304977,
304978,
347864,
},
["[DNT] Event - Intro Scene 01"] = {
304593,
},
["[DNT] Event - Intro Scene 02"] = {
304594,
},
["[DNT] Event - Zan-Tien Scene"] = {
304595,
},
["[DNT] Event - Dokani Scene"] = {
304599,
},
["[DNT] Event - Baruk Scene"] = {
304600,
},
["[DNT] Event - Rajani Scene"] = {
304601,
},
["Maldição das Marés"] = {
304603,
304604,
304605,
304606,
},
["Sinalizador Titânico"] = {
304610,
304622,
304670,
305470,
},
["Maldição das Marés: Decomposição"] = {
304611,
},
["Maldição das Marés: Pressão"] = {
304612,
},
["Maldição das Marés: Água Negra"] = {
304614,
},
["Repulsão para Segurança"] = {
304626,
},
["Disciplina dos Lamionda"] = {
304627,
},
["Atadura Lamacenta"] = {
304661,
},
["Primeira Página de Diário"] = {
304669,
304674,
},
["[DNT] Ping - Rajani Guards Reset"] = {
304671,
},
["Limpar Páginas de Diário"] = {
304677,
304695,
},
["[DNT] Phase Exception - Stormspeaker"] = {
304678,
},
["Swim Down [DNT]"] = {
304679,
},
["[DNT] Event - Spawn Ra-den"] = {
304680,
},
["Swim UP [DNT]"] = {
304681,
},
["Cosmético - Canalização de Sangue"] = {
304682,
304683,
},
["Evocar Dracolisco"] = {
304685,
304687,
304688,
304689,
304690,
},
["Blood Magic Visual"] = {
304686,
},
["Segunda Página de Diário"] = {
304691,
},
["Primeira e Segunda Páginas de Diário"] = {
304694,
},
["Ataque do Búzio"] = {
304698,
},
["Conhecimento Abissal"] = {
304700,
316286,
},
["Conchavalha"] = {
304703,
304705,
304706,
},
["Terceira Página de Diário"] = {
304702,
},
["Kill Credit: Catacombs Reached"] = {
304704,
},
["Primeira, Segunda e Terceira Páginas de Diário"] = {
304707,
},
["[DNT] Clean Up Journal Pages"] = {
304708,
},
["Barbatanas Afiadas"] = {
304712,
},
["Limpar Ferroadas"] = {
304713,
},
["Iridescência Rutilante"] = {
304717,
},
["Serpeio Dimensional"] = {
304723,
},
["Pé Ligeiro"] = {
304730,
},
["Velocidade Sangrenta"] = {
304732,
},
["Fortitude Espiritual"] = {
304734,
},
["Regurgitar Presa"] = {
304737,
},
["Dom do Caçador de Magos"] = {
304739,
305458,
305460,
310549,
},
["Random 100yd Dummy, 1 Target limit [DNT]"] = {
304743,
},
["Talk [DNT]"] = {
304744,
306804,
352242,
352249,
352251,
397872,
397876,
397910,
397916,
397921,
},
["Ping Anduin to Start RP W/ Genn  [DNT]"] = {
304748,
},
["Orders Credit: Mages [DNT]"] = {
304749,
},
["Orders Credit: Thunder Bluff [DNT]"] = {
304750,
},
["Orders Credit: Rear Gate [DNT]"] = {
304751,
},
["Junkyard Dungeon Hardmode Tester"] = {
304772,
},
["HK a caminho da Seção de Sujeira do Caçador-assassino"] = {
304773,
},
["See Gates of Orgrimmar Cutscene [ DNT]"] = {
304776,
305254,
305790,
314401,
},
["Estatueta de Gato Cristalina"] = {
304777,
304778,
304779,
304780,
304781,
304782,
304783,
304784,
304785,
304786,
},
["Impacto da Rocha Marinha"] = {
304796,
},
["Desfibrilação Craniana Emergencial"] = {
304815,
304816,
317864,
317865,
472161,
},
["Manipular"] = {
304824,
},
["Kill Credit: Blackwing Descent Reached"] = {
304836,
},
["Forçar Reação 2"] = {
304837,
},
["Impacto do Tridente"] = {
304842,
},
["Procedimentos de Vivificação"] = {
304844,
},
["Estribos de Rato-da-gorja"] = {
304845,
},
["Procedimentos de Purificação"] = {
304846,
},
["Participante da Batalha por Nazjatar"] = {
304851,
307930,
},
["Propensão Singular para a Sanidade"] = {
304852,
304853,
312544,
312545,
471497,
},
["Pesquisa da M.A.D.R.E."] = {
304854,
},
["RTC EXAMPLE (DNT)"] = {
304857,
},
["Talk to me, goose [DNT]"] = {
304862,
},
["Chica Grita com os Jogadores"] = {
304868,
},
["Finalização de Azshara"] = {
304869,
},
["Inversão: Sorvessangue"] = {
304873,
},
["Inversão: Afogamento"] = {
304876,
},
["Inversão: Aterrorizado"] = {
304878,
},
["Inversão: Medo de Morrer"] = {
304881,
},
["Inversão: Pés de Chumbo"] = {
304883,
},
["Inversão: Dessincronizado"] = {
304884,
311314,
},
["Inversão: Desconfiado"] = {
304885,
},
["Inversão: Confuso"] = {
304891,
},
["Inversão: Truque Óptico"] = {
304893,
},
["Inversão: Mente Avoada"] = {
304894,
},
["Luz de Azshara"] = {
304895,
},
["Inversão: Exposto"] = {
304896,
},
["Inversão: Resmungar Descontroladamente"] = {
304897,
},
["Célula de Ânima Voraz"] = {
304899,
},
["Expedição Bem-sucedida"] = {
304901,
},
["Benesse Bêntica"] = {
304904,
},
["Arnês de Canaz Almamorta"] = {
304912,
304914,
304917,
},
["Arreios do Perscrutador da Gorja"] = {
304915,
304916,
304918,
},
["Azshara Cosmetic Phase"] = {
304926,
},
["JasonTest BadAuraIteration"] = {
304932,
},
["Gerar Tormento"] = {
304937,
},
["Sussurros de Azshara"] = {
304939,
},
["Fortaleza Sombria"] = {
337878,
356825,
},
["Bebendo..."] = {
304944,
},
["Manter"] = {
304945,
304947,
},
["Honor Him Ping [ DNT]"] = {
304955,
},
["Reproduzir Cena - Encontro com Azshara"] = {
304957,
},
["Faça sua Parte!"] = {
304959,
305601,
},
["Qualificado para Recompensas"] = {
304966,
},
["Armamentos Decaídos"] = {
337881,
355696,
},
["Preço Divino"] = {
312952,
326011,
375609,
1248644,
1248646,
1248659,
},
["Substituindo"] = {
304972,
471222,
},
["Gritos do Caos"] = {
393919,
},
["Cavernas do Tempo"] = {
304981,
304982,
304983,
304984,
304985,
304986,
304987,
304988,
304989,
453147,
},
["Iniciar Boas-vindas a Revendreth"] = {
304991,
},
["Lascálgida"] = {
305119,
},
["Carregando um Vaso"] = {
305001,
},
["Taco de Hematoma"] = {
305008,
321928,
},
["Hematoma"] = {
305009,
},
["Teleporte: Nazjatar"] = {
305017,
305019,
1262375,
1285607,
},
["Play Exit IGC Alliance [DNT]"] = {
305018,
},
["Influência de N'Zoth"] = {
305023,
},
["Escornante Punho de Prata"] = {
305032,
},
["Ventos Ofuscantes"] = {
305046,
},
["Luva Potente de Yel'Shir"] = {
305054,
305055,
305060,
},
["Visão Kyriana"] = {
305056,
},
["Chamado do Conservador"] = {
305057,
},
["Anel"] = {
305058,
305059,
305062,
305063,
305064,
305065,
320514,
},
["Escort Area Trigger"] = {
305061,
},
["Carapaça de Muda"] = {
305066,
},
["Has Data"] = {
305067,
},
["Montado em Javali Gigante"] = {
305068,
321670,
},
["Transmissão: Transportador Ultrasseguro: Gnomecan"] = {
305072,
},
["[DNT] Void Beam"] = {
305076,
},
["Tradição de Kezan"] = {
305084,
313605,
},
["Final Novo"] = {
305086,
305088,
},
["[DNT] \"An End to the End\" - Combat Start Area Trigger"] = {
305087,
},
["A Pedra de Pecado"] = {
305096,
},
["[DNT] Generic - Kyrian Channel Directed"] = {
305097,
},
["[DNT] Generic - Kyrian Channel Omni"] = {
305098,
},
["[DNT] Generic - Kyrian Beam Channel"] = {
305099,
},
["[DNT] Generic - Dark Kyrian Channel Omni"] = {
305100,
},
["Antiguidades de Nazjatar"] = {
305101,
},
["[DNT] Generic - Dark Kyrian Channel Directed"] = {
305102,
},
["[DNT] Generic - Dark Kyrian Beam Channel"] = {
305103,
},
["Estátua de Denathrius"] = {
305104,
},
["Voar Para Cima"] = {
305110,
},
["Estabilizador de Mente Sincronizado"] = {
305111,
305118,
318307,
472166,
},
["Pegar Bolha"] = {
305114,
305701,
},
["Junte-se a Mim"] = {
305115,
305703,
},
["Tornar-se Eu"] = {
305116,
305452,
317085,
},
["Aprimoramento Bêntico"] = {
305120,
305121,
},
["Carapaça Endurecida com Azerita"] = {
305141,
},
["[DNT] Ping Shadow-Pan Bomb"] = {
305144,
},
["Claridade Portátil"] = {
305146,
},
["Munições Shado-Pan"] = {
305149,
305150,
},
["Orbe da Restauração de Sanidade"] = {
305152,
308040,
308064,
308088,
314952,
314955,
},
["Largar Munições"] = {
305154,
1241257,
},
["Copiar"] = {
305156,
305158,
},
["Volta Olímpica"] = {
305157,
305173,
305175,
},
["Transmissão: Granada de Sucata"] = {
305160,
},
["Entocador"] = {
305162,
428572,
429842,
459681,
459682,
},
["Cannon Blast (DNT)"] = {
305163,
305164,
},
["Global - Failure Message - Not In Combat [DNT]"] = {
305165,
},
["Global - Failure Message - Not Right Now [DNT]"] = {
305166,
},
["Cajado Intuitivo do Combatente Portentoso"] = {
305168,
},
["Especialista em Empreendimentos Experimentais"] = {
305169,
},
["Speak with Baine Credit [DNT]"] = {
305176,
},
["Honrando Saurfang"] = {
305181,
306700,
},
["Loucura: Vendo Coisas"] = {
305189,
},
["Pular Lição do Amigo"] = {
305199,
},
["[DNT] Credit - Vil'Thik War Wagon"] = {
305201,
},
["[DNT] Destroyed"] = {
305202,
305257,
309347,
347769,
403951,
},
["[DNT] Light Damage"] = {
305203,
},
["Montar Pipa de Chen"] = {
305206,
},
["[DNT] Medium Damage"] = {
305208,
},
["[DNT] Heavy Damage"] = {
305211,
},
["Carga Lazúli"] = {
305213,
},
["Carga Escarlate"] = {
305214,
},
["Carga Viridiana"] = {
305217,
},
["Carga Ametista"] = {
305218,
},
["Camarista está Perto"] = {
305223,
305224,
},
["Sino da Humildade"] = {
305228,
305357,
},
["Mantícora para Orgrimmar"] = {
305234,
},
["[DNT] Credit: Egg Chamber"] = {
305235,
},
["Placeholder Clientscene Announce [DNT]"] = {
305255,
},
["Domo de Proteção"] = {
305259,
},
["Reproduzir RTC: M.A.D.R.E., Magni e os Dragões"] = {
305261,
305262,
},
["Autoridade do Guardião"] = {
305266,
305309,
},
["[DNT] Egg Chamber Tracker"] = {
305267,
},
["[DNT] Check Egg Chambers"] = {
305268,
},
["Jaula da Alma Portátil"] = {
305269,
},
["[DNT] Credit: Objective 02"] = {
305272,
},
["Ampola do Potencial Perdido"] = {
305273,
},
["Armamentos Sombrios"] = {
305274,
305276,
},
["Abate Bêntica"] = {
305275,
},
["Extrator de Medula"] = {
305287,
},
["Protetor Descarnado"] = {
305288,
305289,
308198,
},
["Acordo do Prisioneiro"] = {
305295,
},
["Irradiar Orgulho"] = {
305294,
},
["Retorno à Humildade"] = {
305300,
306368,
},
["Lança-chamas Shado-Pan"] = {
305301,
},
["Coletar Alma"] = {
305306,
305311,
305312,
},
["Bolsa do Corretor"] = {
305308,
331668,
331669,
331670,
331671,
},
["Speed Limit [DNT]"] = {
305317,
},
["NPE - Alliance - General Aura"] = {
305324,
},
["Viajar para Sucatópolis"] = {
305325,
306977,
},
["Mardivas"] = {
305333,
305370,
},
["Gerar Caos"] = {
305344,
},
["Corte de Onda"] = {
305348,
},
["Open Sea (DNT)"] = {
305351,
327210,
},
["[DNT] Sleeping Bat"] = {
305358,
},
["Pedra Moldadora"] = {
305363,
},
["[DNT][UNUSED]PH Ping"] = {
305374,
},
["Desestabilização Experimental"] = {
305380,
305381,
305385,
312620,
312621,
472261,
472263,
472264,
1215082,
},
["Blindagem Removida"] = {
305393,
},
["Liberdade Descomunal"] = {
305394,
},
["Speak with Eitrigg Credit [DNT]"] = {
305396,
305423,
},
["Speak with Gallywix Credit [DNT]"] = {
305397,
},
["Speak with Overlord G Credit [DNT]"] = {
305398,
},
["Montar em Cavalo-marinho"] = {
305400,
305402,
},
["Ainda Não Consegue Voar"] = {
305407,
},
["Efeitos de Morte de Mekkatorque"] = {
305412,
},
["Light Fog + Rain (DNT)"] = {
305416,
},
["Medium Fog + Rain (DNT)"] = {
305418,
305420,
},
["Heavy Fog + Rain (DNT)"] = {
305421,
305422,
},
["Ship Crash (DNT)"] = {
305425,
325131,
344881,
344882,
346797,
346799,
347654,
},
["Eitrigg Defeated Credit [DNT]"] = {
305426,
},
["Emersão do Chefe"] = {
305430,
},
["Disparo de Canhão Mogu"] = {
305444,
},
["Knocked Down (DNT)"] = {
305445,
344889,
},
["Crashed On Island (DNT)"] = {
305446,
325133,
},
["Criatura - Definir Mana em 10%"] = {
305448,
},
["Rastrear Alma"] = {
305465,
305514,
305517,
305521,
305526,
305664,
306693,
},
["Genérico - Cancelar Aura de Andar sobre a Água"] = {
305454,
},
["Olhos Arrepiantes"] = {
305457,
305461,
305495,
},
["Fase Cosmética de Azshara"] = {
305462,
},
["Pouso Forçado"] = {
305464,
325136,
},
["Ping Chamberlain"] = {
305466,
},
["Brilho Azul do Jardim"] = {
305467,
},
["Pilotando Pipa de Chen"] = {
305468,
},
["Stormwraith Spawn Visual [DNT]"] = {
305474,
},
["Escort - Visibility and Conversation"] = {
305477,
},
["Powerful Foe - Visibility and Conversation"] = {
305479,
},
["Moeda Flutuante"] = {
305482,
},
["Ping Fire Bunnies"] = {
305486,
},
["Recrutar Varlassen"] = {
305487,
},
["Ocupante da Incubadora"] = {
305491,
},
["Manter Guardião: a Espreitadora Medonha"] = {
305492,
305493,
},
["Evocar Eitrigg/Orc Capturado"] = {
305502,
},
["Speak with Eitrigg Credit and Defect! [DNT]"] = {
305505,
},
["Totem Destroyed (DNT)"] = {
305507,
},
["Cosmético - Fogo + Trilha de Fumaça"] = {
305508,
},
["Investigando..."] = {
305512,
305516,
305667,
310140,
463465,
},
["Necrotic Ritual (DNT)"] = {
305513,
319128,
319136,
},
["Libertar Iaque"] = {
305519,
},
["Riding Scout O Matic 500 (DNT)"] = {
305522,
305523,
},
["Parar de Rastrear Alma"] = {
305527,
},
["Cosmético - Ajoelhar-se e Canalizar"] = {
305529,
},
["Speak with Genn Credit [DNT]"] = {
305530,
},
["Switch to Seat 2, Trigger Event (DNT)"] = {
305532,
},
["Mudar para Assento 1"] = {
305533,
},
["Coletar Barris de Malte do Trovão"] = {
305535,
306544,
},
["Colocar Explosivo"] = {
305538,
305558,
},
["Kill Credit - End Personal Phase"] = {
305540,
},
["Potencializando"] = {
305541,
306817,
309650,
316918,
316920,
343291,
343292,
343766,
346298,
349900,
350620,
350621,
352185,
355654,
355655,
355656,
355657,
355658,
355659,
355660,
359271,
359279,
362547,
362548,
362549,
362550,
362551,
362552,
465339,
469069,
},
["Coletar Barril"] = {
305542,
},
["Controlar Local"] = {
305546,
305552,
305553,
305814,
305816,
305864,
306261,
306263,
306266,
306269,
307473,
345291,
354170,
421005,
421007,
421050,
421051,
421053,
},
["Evocar Iaque - Malte do Trovão"] = {
305547,
},
["Dispensar Batedotron"] = {
305548,
},
["Efeitos de Azshara"] = {
305550,
},
["Conversa da Geração do Chefe dos Tonques de Treta"] = {
305551,
},
["Balista Protetora"] = {
305555,
},
["Ping Vehicle (DNT)"] = {
305559,
352183,
376665,
},
["Control Location - Attacker Ping"] = {
305560,
},
["Dummy 1"] = {
305563,
},
["Dummy 2"] = {
305564,
},
["Barris em Iaque"] = {
305565,
305581,
305582,
305583,
305593,
305594,
305595,
305767,
},
["Placeholder RTC"] = {
305566,
306388,
},
["Abrir Portal do Caos"] = {
1228477,
1280018,
},
["Projétil Necrótico"] = {
305573,
},
["Evocar Myskio"] = {
305574,
},
["Campo Ritualístico"] = {
1307919,
},
["Evocar Orbe do Caos"] = {
305579,
312603,
},
["[DNT] Training Lightblade Tracker"] = {
305585,
},
["Coletar Barris de Lúpulo Errante"] = {
305586,
306551,
},
["[DNT] Check Training Lightblades"] = {
305587,
},
["Coletar Barris de Áurea Cevada"] = {
305588,
306639,
},
["Evocar Iaque - Lúpulo Errante"] = {
305590,
},
["Evocar Iaque - Áurea Cevada"] = {
305591,
},
["Viajar para a Costa Selvagem"] = {
305598,
},
["Desfecho"] = {
305600,
},
["Gooooooooooooooooooool!!!"] = {
305607,
},
["Dispersão Necrótica"] = {
305622,
},
["Semente da Levitação"] = {
305623,
},
["Amortalhado"] = {
305628,
356352,
},
["Asas Pretas"] = {
305663,
},
["Remover Almirante Garrick"] = {
305666,
},
["Material Explosivo"] = {
305674,
305717,
305718,
},
["Alerta de Tarratrom A"] = {
305673,
},
["Alerta de Tarratrom B"] = {
305677,
},
["Alerta de Tarratrom C"] = {
305678,
},
["Ventilador de Gelo"] = {
305680,
},
["Diálogo de Introdução de KUJO"] = {
305684,
},
["Trigger Chatty Citizens [ DNT]"] = {
305685,
310030,
310040,
},
["Kill Credit: Bolt of Cloth Found"] = {
305688,
},
["Kill Credit: Old Gods Book Found"] = {
305689,
},
["Seta Para Cima"] = {
305691,
},
["Tour das Pedras de Pecado 001"] = {
305695,
},
["Tour de Limpeza das Pedras de Pecado"] = {
305696,
305704,
},
["Tour das Pedras de Pecado 002"] = {
305700,
},
["Trigger Eitrigg go stand captive [ DNT]"] = {
305702,
},
["Tour das Pedras de Pecado 003"] = {
305705,
},
["Tour das Pedras de Pecado 004"] = {
305707,
},
["Cancel Tied up Aura [ DNT]"] = {
305709,
},
["Ping Nathanos for Rp exit  [DNT]"] = {
305711,
},
["General Draven"] = {
305713,
305714,
305715,
},
["Redimensionando"] = {
313269,
325345,
},
["Acerto Redimensionador"] = {
305721,
305724,
305742,
},
["[INTERNAL, DNT] Mana Plus"] = {
305725,
},
["[INTERNAL, DNT] Mana Minus"] = {
305726,
},
["Ativar Ventilador de Gelo"] = {
305728,
},
["Ativar Ventilador de Chamas"] = {
305733,
},
["Sobrepor Ataque Automático"] = {
305739,
305740,
308613,
354295,
355796,
390757,
390761,
471484,
},
["Orientação"] = {
305745,
305746,
305748,
},
["Summon Lindie Springstock Guardian (DNT)"] = {
305750,
},
["Zagaia da Justiça"] = {
305752,
},
["Carregando Zagaia"] = {
305753,
324308,
},
["Ping Lindie (DNT)"] = {
305754,
},
["Lindie Desummon (DNT)"] = {
305756,
},
["Dançando"] = {
305757,
307537,
357452,
454570,
},
["Sem misericórdia"] = {
305759,
},
["Olho do Carcereiro"] = {
305760,
315525,
336355,
347216,
348782,
348783,
351068,
},
["Loyalist Override Aura [DNT]"] = {
305763,
},
["Está Perto da Beirada da Ponte"] = {
305770,
},
["Summon Darkmaul Plains Questgivers (DNT)"] = {
305776,
305777,
305778,
305779,
},
["Montar em Iaque"] = {
305789,
305928,
306306,
},
["Lá no Sul"] = {
305808,
305811,
},
["Rumo ao Norte"] = {
305809,
},
["Viagem ao Sul"] = {
305812,
},
["Lançamento Invertido do Sul"] = {
305813,
},
["Boar Charge Convo (DNT)"] = {
305815,
},
["Montado em Iaque"] = {
305819,
305927,
},
["Cancelar Iaque de Montaria"] = {
305821,
305906,
305929,
306173,
},
["Proteção da Morte Necrótica"] = {
305825,
305828,
305829,
305854,
},
["Cancel All Skeletal Army Spells (DNT)"] = {
305830,
},
["Echelon's Watchful Gaze [DNT]"] = {
305831,
},
["[DNT] Solar Beam"] = {
305834,
305878,
315386,
},
["Destruidor de Tempestaço do Combatente Portentoso"] = {
305860,
},
["Abotocador do Combatente Portentoso"] = {
305863,
},
["[DNT] Floating Journal"] = {
305865,
},
["Favada de Mel"] = {
305867,
},
["[DNT] Solar Rays"] = {
305868,
},
["[DNT] Empowered"] = {
305869,
1240049,
1240050,
},
["Visual de Estátua"] = {
305871,
},
["[DNT] Ping Mirror Controller"] = {
305874,
},
["Controlar Local - Remover Lentamente"] = {
305876,
},
["Pelo com Mel"] = {
305877,
},
["[DNT] In Trigger"] = {
305879,
},
["[DNT] Lens Tracker"] = {
305883,
},
["[DNT] Objective Credit"] = {
305884,
306180,
306201,
307356,
307544,
307958,
308039,
308301,
312844,
312999,
313022,
313029,
313156,
313225,
313243,
313466,
313520,
313540,
314015,
314034,
314072,
314094,
314192,
315456,
315461,
315464,
315625,
315665,
315728,
316946,
317318,
317371,
317470,
317520,
317560,
317689,
321158,
},
["Tranca Arcana"] = {
370678,
},
["Reunion (DNT)"] = {
305893,
326678,
},
["Lançamento Reverso de Montaria Assento 7"] = {
305895,
319663,
},
["[DNT] Credit - Statue Pushed"] = {
305896,
306903,
},
["Evocar Drog"] = {
305899,
},
["Há Dragadores por Perto"] = {
305903,
},
["Suturino Puxando"] = {
305904,
},
["Pisada de Escalon"] = {
305914,
},
["[DNT] Buried"] = {
305923,
305965,
305967,
305986,
315349,
},
["Pedra de Pecado"] = {
305924,
},
["Lançamento Reverso: Aura de Montaria"] = {
305925,
},
["[DNT] Summon Amathet Healer"] = {
305931,
},
["[DNT] Summon Amathet Melee"] = {
305932,
},
["[DNT] Summon Amathet Paladin"] = {
305933,
},
["Descarte Oportuno e Flamejante"] = {
305935,
},
["Cetro Mágico do Combatente Portentoso"] = {
305936,
},
["[DNT] Death Effect"] = {
305939,
},
["Receptáculo Cinzelado do Combatente Portentoso"] = {
305952,
},
["Ping Chen to Ride Yak"] = {
305955,
},
["Ping Li Li to Ride Yak"] = {
305956,
},
["Ordenar às Evocações que Montem"] = {
305957,
},
["Evocar Rasgão"] = {
305962,
},
["Jogar Cerveja"] = {
305963,
},
["Zunir Cerveja"] = {
305964,
306599,
},
["Zona de Voo Restrito!"] = {
305969,
},
["Autorização de Voo"] = {
305970,
},
["Imagem Espelhada de Alvo de Espionagem"] = {
305972,
305998,
305999,
},
["Vergonha! Vergonha! Vergonha!"] = {
305973,
},
["Vignette Triggered Conversation"] = {
305976,
305984,
305985,
306003,
306073,
},
["Remoção de Há Dragadores por Perto"] = {
305979,
},
["Ping Dredgers"] = {
305983,
},
["Repreensão da Acusadora"] = {
305988,
},
["Ping Dredgers 02"] = {
305989,
},
["Eavesdrop Target Visual"] = {
305990,
},
["Lançar Fruta"] = {
305991,
367111,
367175,
},
["Espionando"] = {
306000,
1227171,
1227199,
},
["Trap Visuals"] = {
306002,
},
["Ping: Honored Fearstalkers"] = {
306006,
},
["Boneco de AdE"] = {
306007,
306072,
},
["[DNT] Ping Gems"] = {
306024,
},
["[DNT] Activated"] = {
306025,
},
["[DNT] Gem Visual"] = {
306027,
},
["Lendo Pedra de Pecado"] = {
306246,
306248,
306250,
306251,
310270,
310276,
310282,
310287,
310294,
310301,
310307,
319046,
319050,
},
["Serviçais Caídos: Inquisidor Gnshal"] = {
306075,
},
["Serviçais Caídos: Rexxar"] = {
306076,
},
["Dívida Pendente"] = {
306077,
},
["NPC Hide (DNT)"] = {
306088,
306122,
},
["NPC Cancel Hide (DNT)"] = {
306089,
306123,
306155,
},
["Materiais de Destruição"] = {
306091,
},
["Chamar Vita"] = {
306092,
},
["[DNT] Launch Quest"] = {
306094,
442338,
442351,
442354,
443365,
443367,
443368,
469570,
469571,
470001,
470002,
470003,
1228253,
1228255,
1228256,
1228257,
1228258,
1228259,
1228385,
1228387,
1228388,
1228389,
1228390,
1228391,
1228392,
1228393,
1228394,
1228395,
1228396,
1228397,
1228398,
1228399,
1228400,
1228401,
1228402,
1228403,
1228404,
1228405,
1228406,
1228407,
1228408,
1228409,
1228410,
1228411,
1228412,
1228413,
1228414,
1228415,
1228416,
1228417,
1228418,
1228419,
1228420,
1228421,
1228422,
1228423,
1228424,
1228425,
1228426,
1228427,
1228428,
1229085,
1229086,
1229087,
1229088,
1229089,
1229090,
1229091,
1229092,
1229093,
1229094,
1229095,
1229096,
1229097,
1229098,
1229099,
1229100,
1229101,
1229102,
1229103,
1229104,
1229105,
1229106,
1229107,
1229108,
1229109,
1229110,
1229111,
1229112,
1229113,
1229250,
1229251,
1229252,
1229253,
1229254,
1229257,
1229273,
1229277,
1229349,
1229351,
1229356,
1229357,
1229358,
1229359,
1229360,
1229361,
1235856,
1242651,
1242652,
1242653,
1242655,
1242656,
1242657,
1242658,
1242659,
1242660,
1242661,
1242663,
1252969,
1252970,
1252971,
1252972,
1301556,
1301557,
1301558,
1310048,
1310049,
1310050,
1310057,
1310063,
1310066,
1310067,
1310068,
1310069,
1318528,
1318530,
1318531,
1318533,
1318534,
1326877,
},
["Receive Necrotic Gems (DNT)"] = {
306096,
},
["Visual de Luz Purificante 2"] = {
306098,
},
["Visual de Luz Purificante 3"] = {
306099,
},
["Zephyr State (DNT)"] = {
306102,
},
["Puxão Inevitável"] = {
306106,
},
["Ride Austin Huxworth (DNT)"] = {
306112,
},
["Riding Austin Huxworth (DNT)"] = {
306113,
},
["Cancel Austin Huxworth Vehicle (DNT)"] = {
306116,
},
["Mutação Infecciosa"] = {
306121,
},
["Efeito de Levar Cadáver"] = {
306124,
},
["Sussurros"] = {
306128,
306132,
306138,
},
["Escoltar Aspirante"] = {
306130,
},
["Armadura Pessoal X-52"] = {
307174,
313293,
313300,
313421,
313728,
},
["Crédito de Abate: Exércitos Mogus Sondados"] = {
306134,
},
["Summon Meredy Huntswell (DNT)"] = {
306143,
},
["[DNT] Hauling"] = {
306144,
},
["Summon Austin Huxworth (DNT)"] = {
306145,
},
["[DNT] Check Gems"] = {
306147,
},
["[DNT] Scout Assignment"] = {
306148,
},
["Mantícora para Monte Navalha"] = {
306151,
},
["Ativar Teste D"] = {
306157,
},
["Encontrar Denathrius"] = {
306159,
315617,
},
["Luz Revivescente"] = {
306161,
},
["Raio Revivente"] = {
306162,
},
["Ghoul Attack (DNT)"] = {
306166,
},
["Remove Weapons (DNT)"] = {
306167,
},
["Atrair Caos"] = {
306168,
1281379,
},
["Chamar Caos"] = {
306169,
429553,
},
["Retornar ao Portão"] = {
306185,
},
["Evocar Magni"] = {
306171,
306172,
},
["Ver Conversa"] = {
306174,
306607,
},
["Eu Tenho Veículo"] = {
306178,
},
["[DNT] Crystal Tracker"] = {
306179,
},
["Aura de Pressão"] = {
306181,
},
["Portador de Mente Perdida"] = {
306186,
},
["[DNT] Credit - Power Crystal"] = {
306189,
},
["Uivando de Dor"] = {
306199,
},
["Ruína do Orgulhoso"] = {
306210,
306213,
307352,
},
["Teleporte de Baú de Bônus"] = {
306212,
306215,
306221,
306239,
},
["Em Deslocamento"] = {
306217,
},
["Voltar à Vida"] = {
306218,
306232,
306237,
306244,
},
["Loucura: Falha Crítica"] = {
306220,
},
["Passagem para as Terras Sombrias"] = {
306223,
306233,
306238,
306245,
341278,
},
["Conversa de Introdução de Wrathion"] = {
306227,
},
["[DNT] Ping Prisoner"] = {
306235,
316382,
316933,
},
["Loucura: Pés Calcinados"] = {
306241,
},
["Perto do Inquisidor Sorin"] = {
306252,
},
["Perto do Inquisidor Predo"] = {
306253,
},
["Perto da Inquisidora Otília"] = {
306254,
},
["Pés Calcinados"] = {
306255,
306275,
313963,
},
["Camarista Invade a Catedral"] = {
306262,
},
["[DNT] Barking"] = {
306264,
306265,
},
["Lorde Camarista Voando Rápido"] = {
306267,
},
["[DNT] Prisoner Tracker"] = {
306270,
},
["[DNT] Spawn Boss"] = {
306271,
306558,
336120,
336130,
336131,
345707,
345708,
346457,
},
["Veterano Calejado"] = {
306272,
},
["Control Location - Boss Spawn"] = {
306274,
},
["[DNT] Kill Credit: Anima Collector 2"] = {
306276,
},
["Exposição à Instabilidade"] = {
306279,
},
["Lightning Bolt (DNT)"] = {
306285,
},
["Teleportar para Acusadora Voando na Catedral"] = {
306286,
},
["Ritual Proibido"] = {
440306,
440324,
440326,
440606,
440680,
440754,
440913,
440914,
442239,
454778,
1291717,
1291719,
1291720,
1291776,
1291866,
1291902,
1292868,
1292871,
},
["[DNT] Kill Credit: Anima Collector 3"] = {
306291,
},
["[DNT] Kill Credit: Anima Collector 1"] = {
306292,
347626,
},
["Mana Proibido"] = {
306293,
312367,
},
["Apagar Evacuação"] = {
306297,
},
["Cancelar Mudança de Fase"] = {
306302,
},
["Ritual da Acusadora"] = {
306303,
},
["Cosméticos de Criatura de Alma Voraz"] = {
306307,
},
["Cosmético de Invisibilidade de Esfoladura da Alma"] = {
306309,
},
["Orbe de Animatéria"] = {
306316,
320582,
},
["Seta de Poder"] = {
306317,
308959,
308961,
309415,
319682,
327940,
331526,
345389,
345626,
},
["Ping: Huntmaster Banefist"] = {
306320,
},
["Escoltando a Acusadora"] = {
306329,
306330,
},
["Accuser Trap Visuals [DNT]"] = {
306335,
},
["See Sylvanas RTC Cutscene [ DNT]"] = {
306343,
},
["Summon Area Trigger"] = {
306345,
307889,
340777,
375272,
},
["Extração de Ânima"] = {
306346,
321250,
321254,
323368,
},
["Knockback Hint (DNT)"] = {
306357,
377541,
},
["Técnica de mineração: Jazida de Osmenita (Grau 3)"] = {
306363,
306364,
},
["Cancelar: Escoltando a Acusadora"] = {
306367,
},
["Evocar Anímato Mentecapto"] = {
306369,
},
["Loucura: Míope"] = {
306370,
},
["Infusão de Animatéria"] = {
306373,
306416,
306490,
306492,
},
["Míope"] = {
306375,
309895,
309896,
309897,
309898,
},
["Acusadora Entregue"] = {
306376,
},
["Extrair Ânima"] = {
306378,
313816,
323973,
323978,
323980,
},
["Cancelar: Visuais de Armadilha da Acusadora"] = {
306379,
},
["Fim de Animatéria"] = {
306382,
},
["Ambient Pedestal Ping"] = {
306385,
},
["Magia Consumida"] = {
306386,
306387,
},
["Serrar"] = {
306389,
319906,
328799,
},
["Generic - Eject All Player Passengers"] = {
306390,
},
["Evocar Anímato Enfurecido"] = {
306401,
},
["OLD AURA [DNT]"] = {
306411,
},
["Loucura: Dessincronizado"] = {
306413,
},
["Razor Hill Army Client Scene Aura"] = {
306414,
},
["Nomeado e Envergonhado"] = {
306415,
306428,
306429,
306430,
310367,
310368,
310369,
310370,
310371,
310372,
310373,
319045,
319048,
319051,
319816,
},
["Bound (DNT)"] = {
306417,
319104,
319171,
},
["Aberto"] = {
306420,
},
["Evocar Anímato Desnorteado"] = {
306422,
306518,
306561,
},
["[DNT] Start Conversation"] = {
306425,
332190,
347358,
362031,
363071,
369321,
372698,
374901,
382642,
391879,
398263,
401995,
407109,
408409,
420595,
422825,
431071,
431072,
431073,
431074,
431355,
432435,
433120,
433866,
433924,
434468,
434775,
439176,
446076,
448538,
448540,
450350,
450368,
470496,
473082,
1214527,
1223025,
1223102,
1226580,
1226699,
1226713,
1226716,
1226726,
1226826,
1227647,
1234268,
1235296,
1235759,
1237367,
1237657,
1238934,
1239246,
1239253,
1240139,
1242451,
1244545,
1245753,
1245754,
1248846,
1258487,
1285710,
1285761,
1285771,
1285782,
1285789,
1285796,
1285814,
1285831,
1285832,
1285841,
1285843,
1285848,
1291489,
1294013,
1295005,
1316380,
1317522,
1317523,
1317524,
1317525,
1317526,
1317527,
1317529,
1317530,
1317531,
1317532,
1317533,
1317534,
1317535,
1317536,
1317537,
1317538,
1317539,
1317571,
1317573,
1317575,
1317576,
1317577,
},
["Novonome de Animatéria"] = {
306437,
},
["Guiando os Perdidos"] = {
306439,
306460,
306461,
306462,
},
["Meet with Sylvanas Credit [DNT]"] = {
306444,
},
["Arremesso de Colmeia"] = {
306445,
},
["Invólucro Umbrático"] = {
306447,
},
["Excesso de Glicose"] = {
306449,
306795,
306797,
},
["Integrante do Pacto do Bastião"] = {
306451,
},
["Elixir Toletoso"] = {
306468,
306472,
},
["Portador da Marreta Abençoada"] = {
306469,
},
["Runa Vantus: Wrathion, o Imperador Negro"] = {
306475,
306498,
},
["Runa Vantus: O Profeta Skitra"] = {
306476,
306504,
},
["Runa Vantus: Inquisidora Sombria Zanesh"] = {
306477,
306503,
},
["Runa Vantus: A Mente Coletiva"] = {
306478,
306502,
},
["Runa Vantus: Vexiona"] = {
306479,
306499,
},
["Runas Vantus: Maut"] = {
306480,
306505,
},
["Runa Vantus: Shad'har, o Insaciável"] = {
306484,
306501,
},
["Runa Vantus: Drest'agath"] = {
306485,
306500,
},
["Negação em Área do Obelisco Ritualístico"] = {
306493,
},
["Evocar Obelisco Ritualístico"] = {
306495,
},
["Pancada Grudenta"] = {
306511,
306512,
306514,
},
["Uivo Esquecido"] = {
306523,
},
["Bebida Deliciosa"] = {
306525,
},
["Chamado do Alfa"] = {
306527,
449937,
},
["Libertar Mobi"] = {
306528,
},
["Evocar Iaque"] = {
306530,
306559,
},
["Loucura: Sombras Assombrosas"] = {
306531,
},
["Sombras Assombrosas"] = {
306532,
310173,
},
["Arremetida Espectral"] = {
306533,
306536,
},
["Pés Grudentos"] = {
306539,
},
["Enviar Ping para Mobi"] = {
306540,
306549,
306554,
},
["[DNT] Web Spinning"] = {
306547,
},
["[DNT] Spider Tracker"] = {
306557,
},
["Speak with Lenara Credit [DNT]"] = {
306560,
},
["Bênção Kyriana"] = {
306563,
306565,
},
["Expurgando"] = {
306566,
},
["Retribuição Maldraxxi"] = {
306571,
306572,
},
["Dádiva de Ardena"] = {
306573,
306574,
},
["Gratidão dos Venthyr"] = {
306575,
306577,
},
["Cancelar Evocação de Iaque"] = {
306580,
},
["Tirar Espada das Minhas Costas"] = {
306590,
},
["Algibeira Ensanguentada"] = {
306591,
},
["Algibeira de Recompensa da Natureza"] = {
306592,
},
["Algibeira de Moedas Venthyr"] = {
306593,
},
["Oferta de Almas"] = {
306594,
342027,
},
["Varrer Alma"] = {
306595,
309696,
},
["Harmonizado"] = {
306596,
362426,
372195,
459158,
459924,
},
["Caos Instável"] = {
306597,
306603,
306605,
306626,
306628,
306641,
316084,
316085,
316248,
1215163,
},
["[DNT] Remove Attunement"] = {
306598,
},
["Botas de Bellaton"] = {
306604,
},
["Carregando Gosma Miscível"] = {
306606,
},
["Gancho do Estripador"] = {
306609,
306610,
306611,
},
["Raízes da Árvore Onírica"] = {
306615,
306623,
},
["[DNT] Dark Sermon 01"] = {
306620,
},
["[DNT] Dark Sermon 02"] = {
306621,
},
["[DNT] Dark Sermon 03"] = {
306622,
},
["[DNT] Talk to Aspirants: Neutral Response"] = {
306624,
},
["Cilício de Denathrius"] = {
306625,
},
["Carregando Muco Mefítico"] = {
306630,
},
["Escudo da Serenidade"] = {
306633,
},
["Carregando Óleo Viscoso"] = {
306636,
},
["Tanque de Mistura"] = {
306640,
306664,
306665,
306666,
306728,
306737,
306741,
306742,
306744,
306781,
306782,
306783,
},
["Arremessar Muco Mefítico"] = {
306648,
},
["Pantera Agachada"] = {
306652,
306672,
},
["Arremessar Gosma Miscível"] = {
306657,
},
["Jogar Óleo Viscoso"] = {
306659,
},
["Emanação de Alma"] = {
306662,
319811,
358189,
358190,
358192,
},
["Seu Reflexo - Futuro"] = {
306675,
},
["Seu Reflexo - Passado"] = {
306676,
},
["Seu Reflexo"] = {
306677,
306699,
},
["Encaixotando o Sombrio"] = {
306680,
},
["[DNT] Positive Ping"] = {
306681,
387749,
},
["[DNT] Neutral Ping"] = {
306683,
},
["Serviçais Caídos: Vez'okk, o Trevoso"] = {
306685,
},
["Espelho Seu - Imagem"] = {
306686,
306698,
307565,
},
["8.2 Nazjatar - Chefe Mundial - Aviso de Rolagem Extra"] = {
306687,
},
["[UNUSED]Crush!"] = {
306689,
},
["Miasma Vivo"] = {
306692,
},
["Vale da Pureza"] = {
307066,
307609,
307740,
},
["Gosma Miscível"] = {
306713,
},
["Muco Mefítico"] = {
306719,
},
["[DNT] Digging Assignment"] = {
306720,
},
["[DNT] Guard Assignment"] = {
306721,
},
["Óleo Viscoso"] = {
306722,
},
["[DNT] Armory Assignment"] = {
306723,
},
["[DNT] Medic Assignment"] = {
306724,
},
["Curou Chifre de Ébano"] = {
306725,
},
["Cancelar Chifre de Ébano Curado"] = {
306727,
},
["Cataclismo Ardente"] = {
306948,
306949,
306956,
},
["[DNT] Smash Door"] = {
306743,
},
["Montar na Aranha"] = {
306745,
},
["Dizimado"] = {
306746,
309860,
365423,
},
["Sair da Aranha"] = {
306747,
313121,
},
["Brilho de Borda"] = {
306753,
306754,
306755,
306757,
306759,
306760,
306761,
323806,
328196,
343487,
1264173,
},
["Foice d’Alma"] = {
306771,
},
["Foice Gigantesca"] = {
306772,
},
["Corrupção Pútrida"] = {
383599,
383602,
383603,
383766,
383768,
},
["Das Chamas"] = {
306778,
},
["Temporary Teleport: Cathedral Interior [DNT]"] = {
306784,
},
["Aura de Combate"] = {
306787,
306839,
},
["Temporary Teleport: Accuser's Chamber [DNT]"] = {
306790,
},
["Resultados inesperados"] = {
306791,
},
["Temporary Teleport: Cathedral Exterior [DNT]"] = {
306792,
},
["Início do Combate"] = {
306793,
},
["Incitar Corrupção"] = {
306796,
306855,
308090,
},
["Consumição Torpe"] = {
306802,
},
["R.A.I.O."] = {
306808,
},
["[DNT] Anima Collector Defender Aura"] = {
306809,
},
["Caldeirão do Esqueleto"] = {
306810,
},
["Carregar Ampola"] = {
306812,
},
["Jared's Script Test Spell"] = {
306815,
},
["[UNUSED]Zapper Disintegration"] = {
306816,
},
["Conversa da Acusadora"] = {
306826,
},
["Decreto Elísio"] = {
312941,
},
["Cancelar: Conversa da Acusadora"] = {
306832,
},
["Início de Evento de Combate"] = {
306835,
},
["Agressão Temerária"] = {
306844,
},
["[DNT] Pacify - Silence"] = {
306846,
},
["Concentrated Flame Cooldown (DNT)"] = {
306848,
},
["Battle of the Spires - Spawn Boss"] = {
306859,
},
["Chamar Espreitador Estalante"] = {
306865,
},
["Chamar Caçador do Caos"] = {
306866,
},
["Credit [DNT]"] = {
306868,
306869,
306871,
374759,
404502,
404969,
429905,
452774,
452782,
452784,
452938,
456892,
468293,
470326,
472388,
473271,
473273,
473275,
1215766,
1216054,
1220841,
1231817,
1252034,
1252035,
1252036,
1252037,
1252038,
1252039,
1252040,
1252041,
1252042,
1252043,
1252044,
1259068,
1296042,
1296071,
1296083,
1296084,
},
["Dádiva do Caos"] = {
306878,
306981,
306983,
306996,
},
["Slug Jump"] = {
306879,
},
["Manter Ritual de Evocação"] = {
306880,
},
["Coletor de Ânima"] = {
324034,
327012,
332864,
336816,
},
["[DNT] Anima Collector"] = {
306885,
},
["Orgrimmar Army Client Scene Aura"] = {
306887,
},
["Loucura: Não Olhe"] = {
306888,
306889,
},
["Não Olhe"] = {
306890,
},
["Cego"] = {
306891,
},
["Drenar Ânima"] = {
306892,
319572,
319573,
319574,
319728,
327658,
335856,
335859,
340701,
353988,
354230,
},
["[DNT][UNUSED] Area Trigger"] = {
306897,
},
["An Abyssal Opportunity - Quest Aura (DNT)"] = {
306906,
},
["[DNT] Condition Aura"] = {
306918,
324696,
324697,
},
["Sombras de Almamorta"] = {
306919,
},
["[DNT] 8.2 Hotfix Fixing pacing mission tracking quest not being flagged in 8.1.5 Bug WOW8-107336"] = {
306925,
},
["Invólucro Tóxico"] = {
306931,
},
["Invólucro Entrópico"] = {
306933,
},
["Ignorar Cor da Barra de Energia (Umbrática)"] = {
306943,
},
["Ignorar Cor da Barra de Energia (Borbulhando)"] = {
306944,
},
["Ignorar Cor da Barra de Energia (Entrópico)"] = {
306945,
},
["Fim da Fase B"] = {
306947,
},
["Loucura: Ilusões Sinistras"] = {
306954,
306955,
306960,
319653,
},
["Recém-corrompido"] = {
306968,
},
["Dádiva do Caos (Registro de Veículo do Jogador)"] = {
306970,
},
["Bomba de Loucura"] = {
316197,
},
["Dádiva do Caos (Manter Registros de Veículo do Jogador)"] = {
306980,
},
["Bomba de Insanidade"] = {
316224,
},
["Membrana Adaptativa"] = {
306988,
306990,
},
["Fase B da Recarga de Energia"] = {
306998,
},
["Olhar Perspicaz"] = {
307001,
352172,
366489,
},
["Infiltrar"] = {
307002,
457883,
461166,
},
["Manter Adoração"] = {
307004,
},
["Marcador dos Limites da Arena"] = {
307005,
},
["Estátua de Warg da Morte"] = {
307009,
},
["Extrair Energia"] = {
307014,
310016,
371449,
371540,
},
["[DNT] Player Count Aura"] = {
307021,
307022,
307025,
370147,
370149,
370154,
410803,
410804,
410805,
414228,
414230,
414234,
415517,
415518,
415519,
415543,
415544,
415545,
},
["[DNT] Controller Periodic"] = {
307027,
410891,
415531,
415535,
432302,
},
["Portal Sombrio"] = {
307029,
307043,
460370,
},
["Exército do Desfiladeiro - Cena do Cliente - Aura"] = {
307032,
},
["Evocar Sectário Fanático"] = {
307034,
},
["Exército do Desfiladeiro - Cena do Cliente - Cancelar Aura"] = {
307036,
},
["Evocar Sectário Sinistro"] = {
307038,
},
["Evocar Sectário Enfeitiçado"] = {
307039,
},
["Evocar Sectário da Vontade Férrea"] = {
307040,
},
["Massa Regenerativa"] = {
307058,
},
["GGO - Teste - Fissura Espacial"] = {
307067,
},
["GGO - Teste - Fissura Espacial - Lançamento"] = {
307068,
},
["Evocar Espreitador Rochoso"] = {
307069,
},
["Síntese"] = {
307071,
307079,
307080,
311018,
},
["Poder dos Escolhidos"] = {
307116,
307141,
316009,
338479,
338500,
338513,
338533,
338545,
338546,
338549,
338550,
338551,
338571,
338572,
338573,
338574,
338575,
},
["Purity's Vale"] = {
307081,
},
["Rasgador Medonho"] = {
307082,
307084,
},
["Caldeirão Eterno"] = {
307150,
},
["9.0 Professions - REUSE"] = {
307088,
307090,
307091,
},
["Poção da Agilidade Espectral"] = {
307093,
},
["Poção das Sombras Endurecidas"] = {
307094,
},
["Poção da Clareza Espiritual"] = {
307095,
},
["Poção do Intelecto Espectral"] = {
307096,
},
["Poção do Vigor Espectral"] = {
307097,
},
["Poção da Força Espectral"] = {
307098,
},
["Despertando Espreitador Rochoso"] = {
307099,
307226,
},
["Antipeçonha Espiritual"] = {
307100,
},
["Frasco de Poder Espectral"] = {
307101,
},
["Frasco de Vigor Espectral"] = {
307103,
},
["Bornal do Alquimista"] = {
307105,
},
["9.0 Alchemy - Modified Crafting Reagent 02"] = {
307106,
},
["9.0 Alchemy - Modified Crafting Reagent 03"] = {
307107,
},
["9.0 Alchemy - Modified Crafting Reagent 04"] = {
307108,
},
["Espreitador Rochoso Controlado"] = {
307113,
},
["Óleo do Núcleo Sombrio"] = {
307118,
},
["Óleo do Embalsamador"] = {
307119,
321393,
321442,
321444,
},
["Botão-da-morte Moído"] = {
307120,
},
["Tocha-da-vigília Moída"] = {
307121,
},
["Broto-de-viúva Moído"] = {
307122,
},
["Radicerne Moída"] = {
307123,
},
["Glória-da-ascenção Moída"] = {
307124,
},
["Beladona Moída"] = {
307125,
},
["Tentáculo Coberto de Tumores"] = {
307130,
307131,
307178,
307228,
307259,
313130,
313131,
313418,
313419,
313618,
313619,
317344,
317348,
317356,
317484,
},
["Aprendendo Segredos de N'Zoth"] = {
307132,
},
["Segredos de Ferraria de N'Zoth"] = {
307133,
},
["Segredos de Engenharia de N'Zoth"] = {
307134,
},
["Segredos de Alquimia de N'Zoth"] = {
307135,
},
["Segredos de Joalheria de N'Zoth"] = {
307136,
},
["Segredos de Couraria de N'Zoth"] = {
307137,
},
["Segredos de Alfaiataria de N'Zoth"] = {
307138,
},
["General Draven Trigger 001"] = {
307139,
},
["Lingote de Umbromedo"] = {
307142,
307611,
},
["Transmutação do 9.0: 04"] = {
307145,
},
["Transmutação do 9.0: 05"] = {
307146,
},
["Transmutação do 9.0: 06"] = {
307147,
},
["Transmutação do 9.0: 07"] = {
307148,
},
["Transmutação do 9.0: 08"] = {
307149,
},
["Jaula Mental"] = {
307169,
},
["Foco do Caos"] = {
307172,
307175,
307176,
307219,
307220,
307221,
},
["Chapéu Supimpa"] = {
307179,
},
["Tentáculo Aterrorizante"] = {
307180,
},
["Flor Linda"] = {
307181,
},
["[DNT] Automaton Caravan"] = {
307182,
},
["Pedra de Alquimia Espiritual"] = {
307200,
},
["Gatilho de Fracasso de Mente Coletiva"] = {
307204,
},
["Dizimador do Crepúsculo"] = {
310225,
310237,
310238,
},
["Cancelamento Fracassado de Espalhar Chefes"] = {
307210,
},
["Stack Bosses Failure Prevention Dummy"] = {
307215,
},
["General Draven Trigger 002"] = {
307229,
},
["General Draven Trigger 003"] = {
307230,
},
["Caos Ecoante"] = {
307236,
1225878,
1225879,
},
["Eco do Caos"] = {
1239409,
},
["Semblante da Sombra Mortal"] = {
307238,
316559,
},
["Despedida Realizada"] = {
307239,
},
["Desertor de Nazjatar"] = {
307241,
},
["Desertor de Nazjatar - Rastreador de Estilhaço"] = {
307242,
},
["Nazjatar Deserter"] = {
307243,
},
["World State Tracker"] = {
307244,
309017,
},
["Barrilete de Aéter"] = {
307252,
},
["Drenagem de Sanidade"] = {
307255,
},
["Loucura: Sedento de Sangue"] = {
307257,
311344,
},
["Hemorragia Horrenda"] = {
307270,
},
["Alma Torturada Acorrentada"] = {
307272,
},
["Olho Inquieto"] = {
307273,
},
["Tentókulus"] = {
307276,
307301,
},
["[DNT] Encroaching Shadows (Recently Targeted)"] = {
307280,
},
["Controlando o Mineratron 5000"] = {
307286,
},
["Reverse Cast Dummy Spell (Current Target)"] = {
307288,
},
["Estabelecendo Conexão"] = {
307294,
},
["Stonehead Pickup + Throw Outside (Reverse Cast)"] = {
307295,
},
["Calia Visível"] = {
307298,
},
["Puxar Globo Ocular Concluído"] = {
307300,
},
["Evento de Patrulheiro"] = {
307302,
},
["Permanent Feign Death [DNT]"] = {
307309,
},
["Atravessando a Rede"] = {
307310,
308356,
343935,
343936,
343938,
343939,
343940,
343941,
343945,
343946,
},
["Pegar Cabeça-de-pedra (Lançamento Inverso)"] = {
307321,
},
["Stonehead Pickup + Throw Inside (Reverse Cast)"] = {
307322,
307341,
},
["Stonehead Pickup + Hold (Reverse Cast)"] = {
307324,
},
["Energizado por Ânima"] = {
307326,
},
["Expelir Ânima"] = {
307327,
307329,
308003,
324248,
324249,
},
["[DNT] Shadowy Dome State"] = {
307336,
},
["Vínculo de Almas: Nadjia, a Lâmina da Névoa"] = {
307337,
345653,
},
["Interligação"] = {
307340,
312810,
},
["[DNT] Mending Amber"] = {
307342,
},
["Liberte-me (Fora)"] = {
307347,
307348,
343293,
},
["Conversa: Réplica do Encarregado"] = {
307353,
307360,
},
["[DNT] Credit - Mending Amber"] = {
307355,
},
["Cancel Conversation: Welcome"] = {
307362,
},
["Nadjia, a Lâmina da Névoa, Está Perto"] = {
307363,
},
["Evocar Nadjia, a Lâmina da Névoa"] = {
307364,
360338,
},
["Ping Messengers"] = {
307366,
},
["Lesser Aqir Dummy"] = {
307369,
},
["Cosmetic - ChannelCastOmni Breakable (Anima Orb)"] = {
307379,
},
["Poção dos Exorcismos Potencializados"] = {
307381,
},
["Poção do Fogo Fantasma"] = {
307382,
},
["Poção do Despertar Divino"] = {
307383,
},
["Poção de Fixação Mortal"] = {
307384,
},
["[DNT] Hive Tracker"] = {
307385,
},
["Forjando Carta de Condenação"] = {
307386,
},
["[DNT] Spawn Queen"] = {
307387,
},
["Aumentado"] = {
307391,
309455,
314785,
},
["Aumentando"] = {
307392,
},
["Aura de Detecção"] = {
307393,
436330,
},
["Liberte-me (Dentro)"] = {
307394,
},
["Ataque Detestável"] = {
310315,
311268,
},
["Perdendo Sinal!"] = {
307398,
},
["[DNT] TEMP: Elevator Skip - UP"] = {
307404,
},
["[DNT] TEMP: Elevator Skip - DOWN"] = {
307406,
},
["Expulsão de Emoção"] = {
307407,
307409,
},
["[DNT] Small Emotion Spawn"] = {
307412,
},
["[DNT] Big Emotion Spawn"] = {
307413,
},
["LUIS TEST - Enchant"] = {
307414,
},
["Visual de Encantamento - Teste - LIA"] = {
307418,
},
["Voo com Draka"] = {
307422,
332742,
},
["[DNT] Kill Credit: Bell 01"] = {
307428,
},
["[DNT] Kill Credit: Bell 02"] = {
307429,
},
["[DNT] Kill Credit: Bell 03"] = {
307430,
},
["Fleshbeast Spawn In"] = {
307431,
},
["Soando"] = {
308244,
308582,
309575,
316947,
327357,
327358,
327361,
353440,
},
["Evocar Meerah"] = {
307437,
},
["Meerah Está Perto"] = {
307439,
},
["Fagulha Radiante"] = {
312950,
},
["Projeção Ilusória"] = {
307445,
313349,
},
["Resposta"] = {
307446,
307447,
307448,
307498,
307499,
307500,
307503,
307504,
307505,
},
["Attach to Player [DNT]"] = {
307449,
364880,
365564,
365566,
},
["Chamado de Habilidade: Incineração 01"] = {
307450,
},
["Chamado de Habilidade: Incineração 02"] = {
307451,
},
["Alerta de Habilidade - Cataclismo Ardente 01"] = {
307455,
},
["Alerta de Habilidade - Cataclismo Ardente 02"] = {
307456,
},
["Chamado de Habilidade: Fim da Fase B"] = {
307457,
},
["Chamado de Habilidade: Início da Fase B"] = {
307458,
},
["Carriage Ride Conversation"] = {
307459,
},
["Mata Jogador 01"] = {
307460,
},
["Consumir Marca"] = {
307461,
},
["Mata Jogador 02"] = {
307462,
},
["Mata Jogador"] = {
307463,
329868,
329869,
329870,
331419,
331420,
331421,
333414,
333415,
333416,
},
["Crédito de Abate: Marca dos Amalgamados"] = {
307466,
},
["[DNT] Dark Beer Bubbles"] = {
307468,
},
["Esmagar e Dissolver Cobertura"] = {
307469,
},
["Dragando"] = {
307474,
307934,
324206,
329902,
337703,
337872,
337906,
337908,
},
["Fofoca de Conquistas"] = {
307475,
},
["Manter Veículo de Dragador"] = {
307477,
},
["Segurando Dragador"] = {
307479,
307926,
},
["Arremessar Dragador"] = {
307480,
},
["Botão de Arremesso"] = {
307481,
},
["Alterac Valley Mob Scaling Aura"] = {
307483,
},
["[DNT] Decal + Spawn"] = {
307484,
},
["Aura de Grude Vivo"] = {
307487,
},
["Ganho Periódico de Velocidade do Grude Vivo"] = {
307489,
},
["Comitiva de Theotar"] = {
307508,
309026,
},
["Sanity Lost [DNT]"] = {
307509,
},
["Vulnerável à Luz"] = {
307511,
324682,
},
["Envolto em Trevas"] = {
307512,
382507,
},
["Sobrepujado pela Luz"] = {
307513,
},
["Materiais Aproveitados"] = {
307515,
},
["Maestria em Sanidade"] = {
307517,
},
["Caçador de Visões"] = {
307518,
312562,
312583,
312585,
472265,
472266,
472267,
},
["Visão Límpida"] = {
307519,
312628,
312629,
472238,
472246,
472248,
},
["Cartografia de Visões"] = {
307520,
},
["Reorganização da Visão"] = {
307525,
},
["Manual de Operação do Orbe"] = {
307527,
470990,
},
["[DNT] Self Periodic Stun"] = {
307534,
319744,
},
["Canalização de Ânima"] = {
307535,
},
["[DNT] Noodle Cart"] = {
307536,
},
["[DNT] Broken Cart"] = {
307538,
},
["Conversation Blocker: Dark Start [DNT]"] = {
307539,
344777,
376628,
},
["Conversation Blocker: Dark End [DNT]"] = {
307541,
},
["Conversation Blocker: Light Start [DNT]"] = {
307542,
},
["Conversation Blocker: Light End [DNT]"] = {
307543,
},
["Evocar: Engolidor Devorador"] = {
307548,
},
["Evocar: Ameaças de Dragador [Venthyr]"] = {
307549,
},
["Remove All Sanity Aura Stacks [DNT]"] = {
307550,
},
["Selecionar Visão"] = {
307551,
},
["Status: 75% Sanity [DNT]"] = {
307554,
},
["Status: 50% Sanity [DNT]"] = {
307555,
},
["Status: 25% Sanity [DNT]"] = {
307556,
},
["Status: 0% Sanity [DNT]"] = {
307557,
},
["Corpo de N'Zoth"] = {
307558,
},
["Sangue Ácido"] = {
307561,
},
["Presença de N'Zoth"] = {
307562,
},
["Atacar Inimigos Mais Perto"] = {
307568,
},
["Abrir Porta Trancada"] = {
307570,
},
["Fingir de Morto Permanente (Kit de Animações de Terreno)"] = {
307573,
},
["Evocar: Vândalo da Poça de Lodo"] = {
307578,
337460,
},
["Dádiva de Absorção do Chefe"] = {
307579,
},
["Dismiss Pronk [DNT]"] = {
307580,
},
["[DNT] Generic - Kyrian Beam"] = {
307584,
},
["[DNT] Reverse Missile"] = {
307585,
342685,
356396,
1266046,
1266047,
},
["[DNT] Energize Taplist: Minus Mob"] = {
307590,
},
["Recompensa do Bosque"] = {
307595,
},
["Jardim Exuberante"] = {
307597,
},
["Bosque Banhado de Sol"] = {
307598,
307602,
},
["Chamar Enxame de Escaravelhos"] = {
307599,
},
["[DNT] Ping Dredger"] = {
307600,
},
["Convocar Enxame Voador - Grupo 1"] = {
307601,
},
["Pegar - Segurar"] = {
307604,
},
["Cobertura Obscura"] = {
307605,
307612,
},
["Pegar - Esperar"] = {
307606,
},
["Inside Carapace (P2-P3)"] = {
307607,
},
["Pegar - Procurar"] = {
307614,
},
["Inside Carapace (P4)"] = {
307617,
},
["[DNT] Ping Dredgers Objective Complete"] = {
307624,
307924,
},
["Ascensão Fanática"] = {
307625,
310826,
},
["Evocar Escolta Venthyr"] = {
307626,
307627,
},
["Pegar - Arremessando"] = {
307628,
},
["Evocar Escolta Feéria"] = {
307629,
307630,
},
["Evocar Escolta de Necrolorde"] = {
307633,
307634,
},
["Quest - Self Stun (2 sec, Hidden)"] = {
307640,
},
["Pegar - Impacto"] = {
307643,
},
["Sabedoria e Fúria"] = {
307647,
},
["Engaste de Elétio"] = {
307648,
},
["9.0 Blacksmithing - Crafted Reagent 03"] = {
307649,
},
["9.0 Blacksmithing - Crafted Reagent 04"] = {
307650,
},
["Abraço da Sabedoria"] = {
307660,
},
["Entregando Árvore"] = {
307661,
307662,
},
["Peitoral Cerimonioso"] = {
307663,
},
["Escarpes Cerimoniosos"] = {
307664,
},
["Manoplas Cerimoniosas"] = {
307665,
},
["Elmo Cerimonioso"] = {
307666,
},
["Grevas Cerimoniosas"] = {
307667,
},
["Brafoneiras Cerimoniosas"] = {
307668,
},
["Cinta Cerimoniosa"] = {
307669,
},
["Guarda-braços Cerimonioso"] = {
307670,
},
["Escudo Cerimonioso"] = {
307671,
},
["Machado Cerimonioso"] = {
307672,
},
["Fúria Avassaladora"] = {
307673,
},
["Maça Cerimoniosa"] = {
307674,
},
["Florete Cerimonioso"] = {
307675,
},
["Retalhador Cerimonioso"] = {
307676,
},
["Arrebentador Cerimonioso"] = {
307677,
},
["Espadão Cerimonioso"] = {
307678,
},
["Lâmina Cerimoniosa"] = {
307679,
},
["Estoque Cerimonioso"] = {
307680,
},
["Lança Cerimoniosa"] = {
307681,
},
["Glaive de Guerra Cerimoniosa"] = {
307682,
},
["[DNT] Inactive"] = {
307693,
},
["Guarda-braços de Umbromedo"] = {
307705,
332006,
332041,
338976,
},
["Cinta de Umbromedo"] = {
307706,
332007,
332042,
338975,
},
["Brafoneiras de Umbromedo"] = {
307707,
332008,
332043,
338974,
},
["Grevas de Umbromedo"] = {
307708,
332009,
332044,
338972,
},
["Elmo de Umbromedo"] = {
307709,
332010,
332045,
338971,
},
["Manoplas de Umbromedo"] = {
307710,
332011,
332046,
338970,
},
["Escarpes de Umbromedo"] = {
307711,
332012,
332047,
338969,
},
["Peitoral de Umbromedo"] = {
307712,
332013,
332048,
338968,
},
["Ilusão do Profeta"] = {
307713,
307714,
307788,
},
["Pedra de Afiar Porosa"] = {
307717,
},
["Pedra de Afiar Sombreada"] = {
307718,
},
["Contrapeso Poroso"] = {
307719,
},
["Contrapeso Sombreado"] = {
307720,
},
["Chave-mestra de Laestrita"] = {
307721,
},
["Assistente de Raide"] = {
307726,
},
["Fungomante"] = {
307727,
343009,
},
["[DNT] Summon Amber-Mender"] = {
307728,
},
["Barreira da Maré"] = {
307731,
307748,
},
["Start Conversation [DNT]"] = {
307734,
374187,
374240,
374279,
375003,
375290,
375780,
376407,
376689,
382943,
398579,
399991,
403004,
418797,
419394,
419439,
419550,
422406,
433479,
433480,
436083,
439080,
439140,
439145,
453353,
453851,
454217,
},
["Force Cast: Max Sanity Lost Auras [DNT]"] = {
307735,
},
["Max Sanity Lost Auras [DNT]"] = {
307736,
},
["Ventos do Bastião"] = {
307738,
},
["[DNT] Summon Warrior"] = {
307739,
},
["Comandar o Bosque"] = {
307741,
},
["Recomposição Âmbar"] = {
307742,
},
["Teleport Behind Target [DNT]"] = {
307745,
390557,
396357,
},
["Nadjia, a Lâmina da Névoa"] = {
307749,
307755,
},
["[DNT] Transition to Top Temple"] = {
307750,
307751,
307752,
307754,
},
["Manutenção de Rede"] = {
307753,
},
["Fixar no Tanque"] = {
307756,
},
["Feixe de Raiz de Cogumelo"] = {
307757,
},
["Crédito de Abate: Obelisco Preto"] = {
307758,
},
["[DNT] Force Cast: Ping Location"] = {
307762,
},
["Purificação Calcinante"] = {
307763,
},
["Apresentando Lembranças"] = {
307764,
},
["[DNT] Ping Cosmetic Spawns"] = {
307766,
},
["Holofote de Multidão"] = {
307767,
307782,
},
["Enviar Ping à Safretinha"] = {
307768,
},
["Desconcertado"] = {
307769,
},
["Holofote do Palco"] = {
307770,
},
["[DNT] Purity Area Trigger"] = {
307774,
},
["Reproduzir RTC: Roubo de Fada"] = {
307777,
307778,
},
["[DNT] Ping All Cosmetic Spawns"] = {
307779,
},
["Durma Agora"] = {
307780,
307781,
},
["Carcaça Recuperável"] = {
307787,
307789,
327021,
},
["Substituir Nome: Salão do Duque Enlouquecido"] = {
307791,
},
["Introdução de Conquistas"] = {
307792,
},
["Enviar Ping a Defensores"] = {
307794,
},
["Procurar Jogadores Vivos"] = {
307796,
320187,
337075,
},
["Fragmento de Arconte"] = {
307797,
307804,
307824,
307830,
308015,
},
["Exibir"] = {
307798,
334095,
334098,
334115,
334116,
334118,
334121,
334122,
334124,
334125,
334126,
334127,
334164,
334165,
1286089,
1286092,
},
["Espírito Drenado"] = {
307800,
},
["Poeira de Arrastamento de Fragmento de Arconte"] = {
307801,
},
["Immune Silence/Pacify/No Actions [DNT]"] = {
307813,
},
["Esfera do Escurecimento"] = {
307814,
},
["Cancel Chamber Conversations"] = {
307815,
},
["Fragmento de Arconte - Contribuir"] = {
307816,
307825,
},
["Confuso"] = {
307817,
1317497,
},
["Tapeado"] = {
307819,
},
["Maw Cosmetic Aura"] = {
307823,
},
["Fragmento de Arconte - Salto"] = {
307827,
},
["Fragmento de Arconte - Explosão"] = {
307829,
345647,
},
["Servo de N'Zoth"] = {
316587,
},
["Proibido Dançar"] = {
307833,
},
["EotJ: Add Points (100)"] = {
307834,
},
["Outside Carapace (P1)"] = {
307857,
},
["Devorar Espírito"] = {
387823,
388449,
},
["Ping Greeters"] = {
307862,
320736,
320738,
345185,
},
["Lança do Bastião"] = {
312957,
324497,
324499,
324500,
},
["Ajuda Temporária"] = {
307886,
},
["Crédito de Abate: Sorvedor de Espíritos"] = {
307888,
},
["[DNT] Ping Pandaren"] = {
307891,
312436,
},
["Pedra de Regresso - Etéreo - TESTE"] = {
307896,
},
["Marreta Usada"] = {
307898,
},
["Cosmetic Phase"] = {
307899,
326167,
},
["Summon Tubbins [DNT]"] = {
307901,
309011,
309034,
324584,
},
["Truco e Treco"] = {
307902,
309009,
309033,
},
["Crédito de Abate: Objetivo de Ameaça"] = {
307903,
},
["Correntes Opressoras"] = {
307909,
},
["Autodestruição 02 do Mineratron 5000 - Visual da Explosão"] = {
307910,
},
["Throw Frond [DNT]"] = {
307913,
344771,
404508,
},
["Vínculos Negros"] = {
307914,
},
["Kill Credit: Arrived at Dying Tree"] = {
307915,
},
["Reproduzir RTC: Árvore Morrendo - Chegada"] = {
307916,
307917,
},
["Cancel Hivemind Area Triggers"] = {
307925,
},
["Viséctus - Procurar Inimigos"] = {
307928,
},
["Dragador Estático"] = {
307933,
},
["Despedaçar Psiquê"] = {
309680,
},
["Erupção Umbrática"] = {
307943,
307944,
308157,
1272130,
},
["Periodic Send Event"] = {
307946,
},
["Throw Gravel [DNT]"] = {
307948,
344772,
},
["Carregando Lobo"] = {
307949,
},
["Evocar Agrilhoador de Carne Cerzida"] = {
307960,
},
["Reconectado"] = {
307965,
324869,
},
["Impacto de Anulação"] = {
307966,
},
["[DNT] Credit - Object Broken"] = {
307973,
},
["Throw Shroom [DNT]"] = {
307975,
344774,
},
["Evocar Horror Suturado de Aço"] = {
307979,
},
["Throw Root [DNT]"] = {
307980,
344773,
},
["Throw Thorn [DNT]"] = {
307982,
344775,
},
["Partida"] = {
308001,
333678,
346532,
364788,
386403,
},
["Restaurar Ânima"] = {
308004,
308019,
},
["Anomalia Anímica"] = {
308016,
308041,
},
["[DNT] Encased"] = {
308017,
},
["Carapaça Rompida"] = {
308028,
},
["Limpar Aura"] = {
308024,
},
["Transbordamento Borbulhante"] = {
308025,
308149,
314735,
315885,
315886,
315888,
},
["[DNT] Klaxxi Mind Meld Sonic Missile"] = {
308032,
},
["Fragmento de Arconte - Projétil Brilhoso"] = {
308034,
},
["Essência de Vita"] = {
308035,
},
["Cosmetic - Beer Beam Channel (Dredger Formation)"] = {
308045,
},
["Evocar Corl"] = {
308047,
308048,
},
["Acalmar Corl"] = {
308050,
},
["Maldraxxus - Build an Abom - Tracking Progress Aura"] = {
308051,
},
["Botinus"] = {
308052,
308053,
308054,
},
["Infestação dos Aqir"] = {
308058,
},
["Chamar Mestre"] = {
308060,
},
["Golpe do Mestre"] = {
308068,
},
["Evocar Hanrax Hug'oth"] = {
308069,
308070,
},
["Revés Agravante"] = {
308073,
},
["Sombras Infusas"] = {
308080,
309785,
},
["Usar Disfarce"] = {
308081,
},
["Bola de Praia"] = {
308082,
308102,
},
["Cancelar: Truco e Treco"] = {
308085,
},
["Cancel All Tea Auras"] = {
308086,
},
["Obelisco Preto"] = {
308091,
},
["Evento de Onda"] = {
308092,
},
["Inferno Estrondoso"] = {
308097,
},
["Bola da Sabedoria"] = {
308109,
},
["Botinus Bebe!"] = {
308113,
},
["Beber Lodo"] = {
308114,
308117,
},
["Na Poça de Dragadores"] = {
308115,
},
["Alma Kyriana"] = {
308116,
},
["Caveira na Cabeça"] = {
308119,
},
["Bola da Sabedoria Pontapé"] = {
308120,
},
["Evocar Salvador - Lobo Fantasma"] = {
308121,
308122,
},
["Arrastando Casulo"] = {
308125,
},
["Evocar Salvador - Fauno"] = {
308127,
308128,
},
["Carregando Casulo"] = {
308129,
309758,
309764,
309765,
327928,
352988,
353381,
},
["Adicionar Cartilagem Reforçada"] = {
308133,
308344,
},
["Adicionar Suturas de Aço Entorpecente"] = {
308134,
308345,
},
["Adicionar Osso Inscrito com Runas"] = {
308135,
308347,
},
["Evocação de Retrospectro"] = {
308144,
308145,
},
["Vínculo de Luz"] = {
308165,
},
["Mente Coletiva"] = {
308166,
313707,
},
["Acúmulo Entrópico"] = {
308167,
308169,
308173,
},
["Comerciante de Máscaras - Missão Cumprida"] = {
308180,
},
["Meditate Cosmetic"] = {
308191,
},
["Lumepedra Perdida"] = {
308197,
},
["Trapos da Forma Sombria"] = {
308202,
},
["Ender Visual"] = {
308213,
},
["Início do Resgate"] = {
308220,
},
["Reinforced Gristle - Visual"] = {
308223,
},
["Trigger Remove Reinforced Gristle"] = {
308224,
},
["Trigger Remove Numbingsteel Sutures"] = {
308225,
},
["Trigger Remove Runescribed Bone"] = {
308226,
},
["Numbingsteel Sutures - Visual"] = {
308230,
},
["Runescribed Bone - Visual"] = {
308231,
},
["Arremessar Cartilagem Reforçada"] = {
308232,
},
["Arremessar Suturas de Aço Entorpecente"] = {
308233,
},
["Arremessar Osso Inscrito com Runas"] = {
308234,
},
["Vendo Lembranças..."] = {
308235,
},
["Manto do Pacto"] = {
308237,
308238,
},
["Presenciar o Passado"] = {
308239,
308243,
320547,
345527,
},
["Carroça de Casulos Vazio"] = {
308240,
},
["GOOOOOOOOOOOOOOOOOOOOOOOOOOLLLLLLLLLLLLL"] = {
308241,
},
["Teleporte: Fortaleza Elísia"] = {
308242,
},
["Rebels on the Road - Quest Accept"] = {
308246,
},
["Evocar Tarratrom"] = {
308251,
308252,
},
["Autocorreção"] = {
308253,
},
["Maldraxxus - Event - Hanarx - Comment Aura"] = {
308257,
},
["Carroça de Casulos Cheia"] = {
308261,
},
["Evocar Messana"] = {
308263,
308264,
},
["Destruir Pino"] = {
308267,
},
["Reunir Sombras"] = {
308268,
308351,
1262901,
1263593,
},
["Manto de Ve'nari"] = {
308270,
345014,
345015,
350923,
},
["Lâmina Rúnica Ancestral"] = {
308272,
308273,
},
["Faca Rúnica Ancestral"] = {
308274,
308276,
336552,
},
["Esporos Enredantes"] = {
325094,
},
["Adicionar Pele de Abominação"] = {
308281,
308331,
},
["Módulo Vital"] = {
308282,
},
["Cajado Rúnico Ancestral"] = {
308283,
},
["Jaula"] = {
308290,
},
["Jogar Bola de Praia (Outro, Devagar)"] = {
308291,
},
["Conversation - Xem'altan's Discovery"] = {
308292,
},
["Trigger Collect Skin"] = {
308293,
},
["Abomination Skin - Visual"] = {
308294,
},
["[DNT] Wait 2 Seconds then Phase Shift"] = {
308297,
308298,
},
["[DNT] Knockback Trigger"] = {
308300,
334185,
334186,
},
["[DNT] Running a Muck Clean Up"] = {
308302,
},
["[DNT] Destroy Visual"] = {
308304,
},
["Evocar Diabretes (Evocar)"] = {
308309,
},
["Treino da Prova de Tempo"] = {
308312,
308393,
},
["Pelego Reforçado a Aço Escolhido"] = {
308314,
},
["Dissolução de Fogo"] = {
308318,
},
["Adicionar Cabeça de Abominação"] = {
308326,
308330,
},
["Alma Inabalável Escolhida"] = {
308327,
},
["Trigger Collect Head"] = {
308328,
},
["Escolher Cartilagem Reforçada"] = {
308332,
},
["Escolher Suturas de Aço Entorpecente"] = {
308333,
},
["Escolher Osso Inscrito com Runas."] = {
308334,
},
["Restaurando - Feitiço de Cobertura"] = {
308338,
},
["Pegar Bola de Praia"] = {
308343,
},
["Forja de Essência"] = {
308348,
308362,
308364,
308379,
308382,
308383,
308384,
},
["Bastão de Aéter"] = {
308350,
308999,
},
["Event - Abom"] = {
308353,
},
["Jorro Crescente"] = {
319366,
347526,
347527,
408303,
},
["Servir"] = {
308365,
308370,
},
["Aqir Drone Spawn Visuals"] = {
308367,
},
["Evocar Ratos"] = {
308368,
308371,
308376,
1233274,
1233437,
1233439,
1233462,
},
["Margarida"] = {
311796,
},
["Sair da Rede"] = {
308372,
343937,
},
["Regeneração Aberrante"] = {
308373,
},
["Flight Conversation"] = {
308374,
},
["Icor Imbuído em Caos"] = {
310670,
310964,
310968,
317989,
317990,
},
["Redetérea"] = {
308385,
},
["Quebrar Grilhões"] = {
308386,
308387,
},
["Estouro de Ânima"] = {
319457,
346377,
},
["Remove a Stack of Maldraxxus - Build an Abom - Tracking Progress"] = {
308389,
},
["Adiciona Puxão na Sutura"] = {
308391,
308572,
},
["Puxão do Suturino Concluído"] = {
308392,
},
["Feixe de Suturino Puxando"] = {
308394,
},
["Compilando Lembrança..."] = {
308396,
},
["Costelinha Marinada ao Caramelo"] = {
308397,
},
["TESTE DO LUIS - Encantamento - Visual da Base"] = {
308398,
},
["Suflê de Espinhapina com Fritas"] = {
308400,
},
["Banquete Surpreendentemente Palatável"] = {
308402,
},
["Ensopado de Espinha com Canela"] = {
308404,
},
["Geleia de Carne da Coroa Tenebrosa"] = {
308405,
},
["Canapé de Caviar"] = {
308410,
},
["Bolinhos de Olho-de-tauren Confeitados"] = {
308411,
},
["Bolinhos de Maçã Carnuda"] = {
308412,
},
["Ravióli Iridescente com Molho de Maçã"] = {
308413,
},
["Vitamina de Carne em Conserva"] = {
308414,
},
["Torta de Carne com Banana"] = {
308415,
},
["Canaz-calado"] = {
308416,
},
["Baby-beef de Serafim"] = {
308417,
},
["Chambaril no Bafo"] = {
308419,
},
["Peixe-esqueleto Frito"] = {
308420,
},
["Salsichas Doces de Guelraprata"] = {
308425,
},
["Bife à la Mode"] = {
308426,
},
["Lâminas Maculadas de Caos"] = {
308438,
},
["Atravessar Rumo aos Estipes"] = {
308436,
},
["Atravessar Rumo ao Círculo"] = {
308437,
},
["[DNT] Credit: Objective 15"] = {
308441,
},
["Teleport To Target Unit[DNT]"] = {
308447,
},
["Protocolo de Restauração"] = {
308451,
308453,
308485,
393430,
393561,
},
["Escolher os Braços"] = {
308461,
},
["Trigger Collect Arm"] = {
308464,
},
["Brasas da Fornalha"] = {
308471,
},
["Espalhando..."] = {
308472,
},
["Adicionar Braços de Abominação"] = {
308473,
308477,
},
["Fingir de Morto Permanente (Atordoar, Não Rastreável, Imune, WADead01)"] = {
308479,
},
["Fingir de Morto Permanente (Atordoar, Não Rastreável, Imune, WADead02)"] = {
308480,
},
["Fingir de Morto Permanente (Atordoar, Não Rastreável, Imune, WADead03)"] = {
308482,
},
["Flecha Ressonante"] = {
312947,
},
["Sentry In Range [DNT]"] = {
308492,
},
["Mira Travada"] = {
308493,
},
["Sombras Instáveis"] = {
422732,
},
["Reverse Cast: Missile Shot [DNT]"] = {
308501,
},
["Absorção de Dano Oculta"] = {
308503,
},
["Franguinho"] = {
308528,
},
["Scene (DNT)"] = {
308560,
374268,
374337,
374354,
374359,
375019,
377274,
377528,
385836,
392476,
392925,
457958,
467578,
468054,
473156,
},
["Esfolamento de Shadowlands"] = {
308570,
},
["Trigger Remove Pull the Stitches Tight"] = {
308573,
},
["Signo de Sectário"] = {
308576,
308577,
308578,
},
["Kneeling (DNT)"] = {
308580,
308586,
308587,
308588,
308589,
},
["Visibility (DNT)"] = {
308581,
308583,
308584,
308585,
},
["Ilusão: Areia Cortante"] = {
308595,
},
["[DNT] Generic - Void Beam Channel"] = {
308597,
415115,
},
["Ânima da Vida Concentrada"] = {
308598,
343803,
343804,
343805,
343806,
343807,
343808,
343809,
343810,
343811,
343812,
343813,
343814,
343815,
},
["Slab (DNT)"] = {
308600,
},
["The Anathema's Fate Kill Credit"] = {
308603,
},
["Game - Active - Cancel"] = {
308615,
},
["Game - Active"] = {
308616,
},
["Teleporte para Necrópole"] = {
308619,
311805,
345893,
},
["Controlador de Comerciante da Caminhada Temporal"] = {
308620,
},
["Fila para Caminhada Temporal: Terras do Fogo"] = {
308623,
},
["Campo Magnético Pulsante"] = {
308625,
},
["Staff Cosmetic"] = {
308626,
},
["Atrair Ânima"] = {
308627,
337221,
337383,
337387,
337395,
},
["Crédito de Abate: Executor de N'Zoth"] = {
308628,
},
["Chained (DNT)"] = {
308642,
308644,
308647,
324228,
324229,
358155,
},
["Foguetes Movidos à Corda"] = {
402744,
},
["Raio Magnético Pulsante"] = {
308649,
},
["Visual de Lodo Volátil"] = {
308652,
309724,
},
["Puxando Espada"] = {
308655,
308663,
308666,
333095,
333236,
333237,
333246,
333247,
333248,
333249,
334462,
},
["Consertar Brinquedo"] = {
308664,
},
["Infusão de Ânima"] = {
308671,
309768,
310771,
311637,
313830,
314846,
315744,
317160,
317754,
318009,
318340,
318341,
319782,
319783,
319849,
319882,
320761,
320860,
328197,
330763,
330781,
331918,
332406,
332538,
333074,
334709,
341271,
343386,
343531,
344750,
},
["Resquício de Insanidade"] = {
308674,
308686,
308711,
308784,
308809,
},
["Filamento Magnético Pulsante"] = {
308678,
},
["Escamas de Wrathion"] = {
308797,
},
["Evocar Olho do Caos"] = {
308704,
},
["Puxando Braço"] = {
308683,
308684,
334455,
334457,
},
["Unidade de Cabeça do Capacitor Magnético"] = {
308691,
308693,
},
["[DNT] Kill Credit: Food or Drink"] = {
308692,
},
["Teleport Outside"] = {
308695,
311199,
},
["Evocar Gatilho de Área"] = {
308696,
308697,
308698,
308699,
308700,
308701,
},
["Mudança Cromática"] = {
308702,
},
["Ilusão: Frio Espectral"] = {
308725,
},
["Introdução do Clássico"] = {
308710,
},
["Introdução de BC"] = {
308712,
},
["Introdução de Wrath"] = {
308713,
},
["Introdução de Cata"] = {
308715,
},
["Introdução de Mists"] = {
308718,
},
["Introdução de Warlords"] = {
308719,
},
["Introdução de Legion"] = {
308720,
},
["Introdução de BfA"] = {
308721,
},
["Ping Anathema - Death"] = {
308722,
},
["Ping Anathema - Relinquish"] = {
308723,
},
["Lembrança do Portão da Ira"] = {
308724,
},
["Lembrança dos Worgen"] = {
308727,
},
["Lembrança dos Goblins"] = {
308732,
},
["Lembrança da Queda do Lich Rei"] = {
308736,
},
["Alma Dragônica - Ato 1"] = {
308737,
},
["Alma Dragônica - Ato 2"] = {
308738,
},
["Alma Dragônica - Ato 3"] = {
308739,
},
["Alma Dragônica - Ato 4"] = {
308741,
},
["Lembrança do Cerco a Orgrimmar"] = {
308743,
308744,
308745,
},
["Warlord Baron Visual"] = {
308746,
},
["Bola Babada de Kala"] = {
308747,
},
["Lembrança da Derrota de Arquimonde"] = {
308749,
},
["Slobber Ball Visual"] = {
308750,
},
["[DNT] Extra Action Button"] = {
308753,
311241,
314752,
327026,
334696,
343905,
454627,
},
["Purificação Ritual"] = {
308754,
},
["[DNT] Kill Credit: Bathe in Pool"] = {
308755,
},
["[DNT] Kill Credit: Record Your Arrival"] = {
308758,
},
["Consumir Resquício de Insanidade"] = {
308761,
308781,
},
["Procurando Rebenta-trem de Corda"] = {
308763,
},
["Abalador de Mundo"] = {
308768,
308812,
339353,
},
["Elevação Suprema"] = {
308769,
308789,
336397,
},
["Tanque Neles"] = {
308770,
308772,
308777,
},
["Indicador de Arena"] = {
308775,
},
["Crédito de Abate: Foco do Ritual"] = {
308778,
},
["Libertar Dragador"] = {
308782,
},
["Jogar Bola Babada"] = {
308783,
337218,
},
["Cancel Conversation [DNT]"] = {
308785,
312153,
384176,
417142,
440309,
442735,
442750,
1227971,
1276280,
},
["Transferência Realizada"] = {
308788,
308795,
},
["[DNT] Summon Kyrian Guardian"] = {
308792,
308793,
},
["Controlador de Facção"] = {
308794,
325164,
},
["Esforço Monstruoso"] = {
308798,
327020,
},
["Ocular Foco de Criação"] = {
308800,
},
["[PH] Maldraxxus Covenant Power"] = {
308802,
},
["Golpes Insanos"] = {
330618,
},
["Estátua de Obsidiana"] = {
308805,
},
["[DNT] Player Has Looted A Chest"] = {
308806,
},
["Interface de Abominação"] = {
308808,
},
["Evocar Príncipe Renathal"] = {
308815,
309378,
},
["Manter Evocação: Príncipe Renathal"] = {
308816,
309379,
},
["Abelha na Ânfora"] = {
308818,
},
["Thanthaldis - Shadowy Ghost Visual 01 (DNT)"] = {
308822,
},
["Thanthaldis - Shadowy Ghost Visual 02 (DNT)"] = {
308823,
},
["Thanthaldis - Shadowy Ghost Visual 03 (DNT)"] = {
308824,
},
["Thanthaldis  - Shadowy Ghost Visual 04 (DNT)"] = {
308825,
},
["Erguer Arma"] = {
308826,
308829,
},
["Vislumbre do Passado"] = {
308827,
308835,
},
["Trégua Temporária"] = {
308828,
},
["Jorek Ironside - Shadowy Ghost Visual 01 (DNT)"] = {
308831,
},
["Jorek Ironside - Shadowy Ghost Visual 02 (DNT)"] = {
308832,
},
["Jorek Ironside - Shadowy Ghost Visual 03 (DNT)"] = {
308833,
},
["Jorek Ironside - Shadowy Ghost Visual 04 (DNT)"] = {
308834,
},
["Visual de Protótipo"] = {
308836,
},
["Na Fase Mental"] = {
308842,
},
["Na Fase Física"] = {
308843,
},
["Emissão Torpe"] = {
308850,
308851,
},
["Periódico de Mascote de Batalha"] = {
308853,
312625,
346589,
1224593,
},
["Evocar Guardião Quílen"] = {
308857,
},
["Ânima"] = {
308858,
318062,
318070,
318085,
345126,
347718,
347719,
347748,
},
["Chute do Vento Crescente"] = {
308863,
},
["Pronto para Temperar Arma"] = {
308881,
},
["Generic - Spawn Alpha (90%)"] = {
308882,
},
["Estado de Tocado pelo Caos com Alfa"] = {
308883,
},
["Garras do Senhor Rochoso"] = {
308886,
},
["Coberto de Ânima"] = {
308889,
},
["Couro Desolado"] = {
308895,
},
["Pelego Calejado"] = {
308896,
},
["Couro Desolado Pesado"] = {
308899,
},
["Caught [DNT]"] = {
308901,
353243,
1251412,
1252153,
},
["[DNT]"] = {
308902,
311808,
464267,
464268,
464269,
464270,
464282,
464306,
464307,
465748,
467614,
468084,
472290,
472904,
472928,
472930,
1224591,
1234567,
1249747,
1249749,
1253794,
1259649,
1259650,
1259792,
1260494,
1261764,
1261821,
1261923,
1261943,
1261983,
1262016,
1262024,
1262723,
1262724,
1263068,
1263089,
1263090,
1263096,
1263612,
1264574,
1264888,
1266169,
1266179,
1266204,
1266303,
1267114,
1269196,
1269975,
1269987,
1270014,
1270069,
1270152,
1270202,
1270332,
1270334,
1270339,
1270493,
1270657,
1270961,
1271445,
1276605,
1277652,
1280053,
1281069,
1281976,
1282229,
1282579,
1282878,
1284479,
1284481,
1285203,
1285436,
1285438,
1285439,
1285440,
1288370,
1289308,
1298308,
1298383,
1298435,
1298436,
1302244,
1302288,
1302557,
1303156,
1303976,
1304013,
1306451,
1306487,
1310159,
1314979,
1314984,
1315026,
1321372,
1321685,
1321693,
1321982,
1328397,
1328398,
1328421,
1328528,
},
["Evocar Heirmir"] = {
308909,
308910,
352584,
},
["Devorar Manifestação"] = {
309316,
},
["Azevinho Selvagem"] = {
308929,
},
["Kill Credit: Escaped Dying Tree"] = {
308924,
309646,
},
["Reproduzir RTC: Árvore Morrendo - Saída"] = {
308925,
308926,
},
["Rena Selvagem"] = {
308930,
},
["Cosmético de Geração de Tentáculo"] = {
308933,
},
["Ping Fairy"] = {
308934,
309464,
},
["Teste de Jogador"] = {
308935,
},
["Loucura Agarradora"] = {
308940,
308943,
},
["Espasmos de Agonia"] = {
308941,
},
["[DNT] Well 1"] = {
308942,
},
["Saco de Cobras"] = {
308944,
308946,
},
["Impacto Errante"] = {
308953,
308957,
315388,
315400,
315401,
318901,
},
["Guarda-sol Artesanal"] = {
308963,
340430,
},
["Surras Contínuas"] = {
308967,
308970,
1231046,
},
["Empoeirado"] = {
308969,
330406,
},
["Carregando Guarda-sol"] = {
308974,
},
["[DNT] Absorb Well 1"] = {
308977,
},
["Mensageiro Montado"] = {
308981,
308982,
},
["Erupção Sangrenta"] = {
308983,
},
["Cancelar Mensageiro Montado"] = {
308988,
310156,
},
["Carrying Teapot [DNT]"] = {
308989,
},
["Acessar"] = {
308990,
},
["[DNT] Blood Shield"] = {
308991,
},
["Aprimorar Moral"] = {
309000,
1231048,
},
["[DNT] Well 2"] = {
309002,
},
["Bomba de Ânima"] = {
309005,
309066,
309294,
322514,
329027,
},
["Agente Oculto"] = {
309007,
},
["Fairy Magic (Cosmetic)"] = {
309012,
},
["Evocar Filhotes"] = {
309014,
309409,
},
["Pegar Insetelícia"] = {
309016,
},
["A Todo Vapor"] = {
309018,
1285572,
},
["Atiçando"] = {
309019,
},
["Canhão de Convés"] = {
309020,
},
["RP Ping"] = {
309022,
},
["Summon: Theotar [DNT]"] = {
309025,
},
["Kill Credit: Get to the Waning Grove"] = {
309027,
},
["Kill Credit: Followed Faun to Cave"] = {
309028,
},
["Carregando um martelo."] = {
309036,
},
["Couraria de Shadowlands"] = {
309038,
309039,
},
["Summon Gubbins [DNT]"] = {
309040,
324768,
324772,
},
["Abelha Voadora"] = {
309041,
},
["Portão da Mente"] = {
312127,
},
["Cancel Guardian Aura"] = {
309048,
309542,
},
["Crédito de Abate: Tesouro Pequeno"] = {
309052,
319608,
},
["Crédito de Abate: Tesouro Grande"] = {
309053,
},
["Talho Terrível"] = {
309061,
309062,
309063,
},
["Pilar Estelar"] = {
309065,
},
["Tambores da Ferocidade Mortífera"] = {
309173,
},
["Botinas de Couro Desolado"] = {
309174,
},
["Colete de Couro Desolado"] = {
309175,
},
["Manoplas de Couro Desolado"] = {
309176,
},
["Elmo de Couro Desolado"] = {
309177,
},
["Perneiras de Couro Desolado"] = {
309178,
},
["Brafoneiras de Couro Desolado"] = {
309179,
},
["Cinta de Couro Desolado"] = {
309180,
},
["Guarda-braços de Couro Desolado"] = {
309181,
},
["Botinas de Escama Desolada"] = {
309182,
},
["Colete de Escama Desolada"] = {
309183,
},
["Manoplas de Escama Desolada"] = {
309184,
},
["Elmo de Escama Desolada"] = {
309185,
},
["Grevas de Escama Desolada"] = {
309186,
},
["Brafoneiras de Escama Desolada"] = {
309187,
},
["Cinta de Escama Desolada"] = {
309188,
},
["Guarda-braços de Escama Desolada"] = {
309189,
},
["Soqueira Revestida de Ossos"] = {
309190,
},
["Cestus de Couro Desolado"] = {
309191,
},
["Arco Composto"] = {
309192,
},
["Besta Composta"] = {
309193,
},
["Botinas de Courúmbreo"] = {
309198,
332014,
332049,
338980,
},
["Colete de Courúmbreo"] = {
309199,
332015,
332050,
338979,
},
["Manoplas de Courúmbreo"] = {
309200,
332016,
332051,
338981,
},
["Elmo de Courúmbreo"] = {
309201,
332017,
332052,
338982,
},
["Perneiras de Courúmbreo"] = {
309202,
332018,
332053,
338983,
},
["Brafoneiras de Courúmbreo"] = {
309203,
332019,
332054,
338984,
},
["Cinta de Courúmbreo"] = {
309204,
332020,
332055,
338985,
},
["Guarda-braços de Courúmbreo"] = {
309205,
332021,
332056,
338986,
},
["Botinas Tritura-ossos"] = {
309206,
332022,
332057,
338988,
},
["Colete Tritura-ossos"] = {
309207,
332023,
332058,
338987,
},
["Manoplas Tritura-ossos"] = {
309208,
332024,
332059,
338989,
},
["Elmo Tritura-ossos"] = {
309209,
332025,
332060,
338990,
},
["Grevas Tritura-ossos"] = {
309210,
332026,
332061,
338991,
},
["Brafoneiras Tritura-ossos"] = {
309211,
332027,
332062,
338992,
},
["Cinta Tritura-ossos"] = {
309212,
332028,
332063,
338993,
},
["Guarda-braços Tritura-ossos"] = {
309213,
332029,
332064,
338994,
},
["Couro Malévolo"] = {
309214,
},
["Couro Pecaminoso"] = {
309215,
},
["Couro Necrótico"] = {
309216,
},
["Couro Purificado"] = {
309217,
},
["Botinas Umbrenvoltas"] = {
309230,
},
["Colete Umbrenvolto"] = {
309231,
},
["Manoplas Umbrenvoltas"] = {
309232,
},
["Elmo Umbrenvolto"] = {
309233,
},
["Perneiras Umbrenvoltas"] = {
309234,
},
["Brafoneiras Umbrenvoltas"] = {
309235,
},
["Cinta Umbrenvolta"] = {
309236,
},
["Guarda-braços Umbrenvolto"] = {
309237,
},
["Botinas de Trevescama"] = {
309238,
},
["Colete de Trevescama"] = {
309239,
},
["Manoplas de Trevescama"] = {
309240,
},
["Elmo de Trevescama"] = {
309241,
},
["Perneiras de Trevescama"] = {
309242,
},
["Brafoneiras de Trevescama"] = {
309243,
},
["Cinta de Trevescama"] = {
309244,
},
["Guarda-braços de Trevescama"] = {
309245,
},
["Consciência Decepada"] = {
315163,
315222,
315224,
315263,
},
["Mel Flor do Mar"] = {
309298,
},
["Erupção Solar"] = {
309308,
},
["Summon: Sybille [DNT]"] = {
309306,
},
["Carregar Caixote de Garrafas Aberto"] = {
309313,
328844,
341255,
341303,
356178,
},
["[DNT] Ping Chaise Left"] = {
309314,
},
["[DNT] Ping Chaise Right"] = {
309319,
},
["[DNT] Aura 1"] = {
309320,
},
["[DNT] Aura 2"] = {
309321,
},
["Relocação"] = {
463022,
463053,
},
["Para a Árvore"] = {
309323,
},
["Cancelar Para a Árvore"] = {
309324,
309334,
},
["[DNT] Well Barrier"] = {
309325,
},
["Inibir Poço"] = {
309327,
},
["Ver Príncipe no Poço 1"] = {
309330,
},
["Príncipe no Poço 1"] = {
309331,
},
["[DNT] Test Aura"] = {
309332,
345719,
1298580,
},
["Previously (DNT)"] = {
309333,
310962,
},
["Shift Phase, Reset and Despawn [DNT]"] = {
309337,
},
["Trigger Event: Well 1 End"] = {
309339,
309340,
},
["Draka Visual"] = {
309351,
309518,
},
["[DNT] Holding Bucket"] = {
309358,
313233,
313465,
},
["Carregando Javali"] = {
309361,
},
["Ambush 1 [DNT]"] = {
309374,
},
["[DNT] Scroll of Remembrance"] = {
309375,
309380,
},
["Ver Príncipe no Poço 2"] = {
309381,
},
["Vorpália"] = {
309383,
},
["Gorja adentro"] = {
309386,
},
["Evocar Orbe-guia"] = {
309393,
},
["Teleportar à Força até o Local"] = {
309394,
309791,
312131,
312133,
324212,
324213,
334209,
360776,
},
["Portal para a Necrópole - Loc de Patrulha"] = {
309395,
309792,
},
["Conforto"] = {
309397,
315060,
1232538,
},
["Tirna Rowen Enfrentando Ondas"] = {
309401,
},
["Ping: Animate Warg [DNT]"] = {
309405,
},
["Trigger Event: Well 2 End"] = {
309406,
309407,
},
["Cancelar Tirna Rowen Enfrentando Ondas"] = {
309408,
},
["Maintain Summon: Blisterback [DNT]"] = {
309412,
},
["Summon Blisterback [DNT]"] = {
309413,
},
["Ver Príncipe no Final"] = {
309414,
},
["Inspiração do Ceifador"] = {
309417,
},
["Force Cast: Summon [DNT]"] = {
309419,
309486,
313725,
},
["Mod Phase: Personal - Tithelord"] = {
309421,
},
["Ping: Talk + Ambush [DNT]"] = {
309422,
},
["Lápis-lazúli Instável"] = {
309423,
309425,
},
["Escolhido do Templo da Pureza"] = {
309424,
},
["Daily Bang Visual"] = {
309426,
},
["Ping Krelnor"] = {
309428,
},
["Ambush 2 [DNT]"] = {
309430,
309521,
},
["Nova de Ódio"] = {
309435,
309446,
},
["Glifo de Porções Opulentas"] = {
309440,
},
["[DNT] Brazier"] = {
309448,
},
["[DNT] Quest Complete: Tap List"] = {
309450,
},
["Indumentária: Vestimenta do Viajante Eterno"] = {
309452,
},
["Alma Nobre: Fatigada"] = {
309457,
},
["Alma Nobre"] = {
309458,
309459,
},
["O Profeta Skitra"] = {
309461,
},
["Esconderijo de Costel"] = {
309462,
},
["Evocar Espreitador Vil e Diabrete (Evocar)"] = {
309468,
},
["Evocar Espreitadores Vis (Evocar)"] = {
309469,
},
["Summon: Ashgul Loc 1 [DNT]"] = {
309474,
},
["Summon: Ashgul Loc 2 [DNT]"] = {
309475,
},
["Evocar Lorde Vil e Diabretes (Evocar)"] = {
309478,
},
["Evocar Lordes Vis (Evocar)"] = {
309481,
},
["Evocar Lorde Abissal (Evocar)"] = {
309482,
},
["Evocar Guardião Vorpália"] = {
309483,
},
["Vorpália está Perto"] = {
309484,
},
["Summon: Boss Loc 1 [DNT]"] = {
309485,
},
["Ping: Enter Camp [DNT]"] = {
309488,
383029,
},
["[DNT] Messana Ping"] = {
309490,
312385,
},
["Evocar Guardião de Renathal"] = {
309494,
},
["Renathal está Perto"] = {
309496,
},
["Holding Chisel + Gem Work"] = {
309502,
},
["Force Cast: Maintain Summon [DNT]"] = {
309505,
},
["Maintain Summons: Vulca + Wicklick [DNT]"] = {
309506,
},
["Summon Vulca [DNT]"] = {
309508,
324579,
},
["Teleporte: Pecádia"] = {
309509,
309970,
325467,
325758,
325897,
325898,
325900,
325901,
},
["Summon Wicklick [DNT]"] = {
309510,
},
["Clean Up Personal Phase"] = {
309517,
},
["Ambush 3 [DNT]"] = {
309520,
},
["Técnica: Glifo de Porções Opulentas"] = {
309523,
},
["Coleta nas Terras Sombrias"] = {
323316,
},
["Fúria da Primogênita"] = {
309533,
309536,
},
["Entrar no Acampamento"] = {
309538,
},
["[DNT] Ride Theonara"] = {
309540,
},
["Group Conversation: Ambush Exit [DNT]"] = {
309541,
348417,
348419,
348421,
},
["Feixe de Luz de Pecádia"] = {
309543,
},
["Controlador"] = {
309549,
350893,
366523,
368997,
368998,
370238,
372551,
372763,
372764,
373019,
373021,
374555,
374558,
374587,
374637,
374643,
374644,
374647,
383776,
388411,
388412,
388413,
388467,
388468,
388469,
388471,
388492,
1215880,
1242020,
1255297,
},
["Lança Agthiana"] = {
309554,
},
["Dreno de Ânima"] = {
309556,
309560,
315698,
315699,
335334,
335681,
341335,
},
["Pecádia Desbloqueada"] = {
309558,
},
["[DNT] Placeholder Broadcast"] = {
309564,
},
["Kill Credit: Follow the Fairy"] = {
309570,
},
["Kill Credit: Fairy Caught Up To"] = {
309574,
},
["Poder Evolutivo"] = {
309592,
314893,
},
["Kill Credit: Backup Got to Waning Grove"] = {
309601,
},
["Exibir Sobreposição de Cor"] = {
309605,
310178,
323466,
331569,
382054,
404575,
408412,
408444,
440590,
1217175,
1224574,
1225230,
1235414,
1236166,
1247531,
1251590,
1289861,
1289862,
},
["Regresso Abrigado"] = {
323929,
},
["Força Trevosa"] = {
323932,
},
["Graça Eterna"] = {
324200,
324202,
},
["Vigor Ascendido"] = {
324224,
324226,
},
["Revelação Pecaminosa"] = {
324260,
},
["Paramentos de Véu de Inverno"] = {
309626,
309692,
309693,
309694,
},
["Orientação Celestial"] = {
324748,
},
["Pelego Calejado Pesado Encantado"] = {
309637,
},
["Seda Desluminada Encantada"] = {
309638,
},
["Cristal Eterno"] = {
309645,
},
["Steph Test"] = {
309647,
},
["Polimorfia Maculada"] = {
312346,
},
["Entrando no Campo de Batalha"] = {
309649,
},
["Golem de Ânima"] = {
309653,
319865,
},
["Encapsulado"] = {
309660,
311222,
},
["Dádiva das Tempestades"] = {
309673,
},
["Cosmético"] = {
309677,
312849,
313369,
313487,
313515,
313516,
313517,
313519,
313521,
313522,
313523,
398236,
398251,
1224564,
1224566,
1290719,
},
["Psiquê Despedaçada"] = {
309681,
},
["Mente Iluminada"] = {
309683,
309684,
309685,
309686,
},
["Escolhido do Templo da Sabedoria"] = {
309689,
},
["Mente Iluminada: Sobrecarregada"] = {
309690,
},
["Any Choice Made Ping"] = {
309695,
},
["Revestimento Cáustico"] = {
309707,
},
["Dádiva de Mosquiteira"] = {
309710,
},
["Evocar Miliciano"] = {
309715,
},
["À Frente do Ataque"] = {
309716,
},
["Estátua Masculina de Alanegra"] = {
309722,
},
["Visual do Lodo Borbulhante"] = {
309725,
},
["Visual do Lodo Entrópico"] = {
309730,
},
["_JKL - Mod Healing Test"] = {
309734,
},
["[DNT] Cosmetic - Heart State (Lower Visual)"] = {
309737,
},
["Ping Faun"] = {
309738,
313380,
313383,
313940,
},
["Ping Ghost Wolf"] = {
309739,
},
["[DNT] Etherwyrm Anima Suck Channel"] = {
309740,
},
["[DNT] Anima Missile Reverse"] = {
309741,
310987,
},
["Esmagamento Furioso"] = {
309744,
385005,
387670,
},
["Para a Gruta"] = {
309750,
},
["Cancelar Para a Gruta"] = {
309751,
309753,
},
["Território Perigoso"] = {
309754,
},
["A Pé!"] = {
309759,
},
["Cancelar Carregando Casulo"] = {
309761,
},
["Start Battle RTC [DNT]"] = {
309769,
309770,
},
["Mira de Patrulha"] = {
309772,
1283791,
},
["Vínculo com Erro"] = {
309773,
},
["Drible Vil"] = {
309775,
},
["Composteiro de Isca"] = {
309778,
348365,
},
["Totem de Isca de Gormíneo"] = {
309779,
329210,
},
["_JKL - Instant Cast"] = {
309787,
},
["Carregar Barril [Duplicata de 306708]"] = {
309789,
},
["Crédito de Abate: Rasgo do Caos"] = {
309793,
},
["[DNT] Rejuvenate Pod"] = {
309795,
309796,
},
["[DNT] Cancel All \"Balance of Nature\" Auras"] = {
309798,
},
["Fingir de Morto Permanente (Flutuando)"] = {
309800,
},
["Escrivania de Shadowlands"] = {
309804,
309805,
},
["Gormíneos Atraídos"] = {
309806,
},
["Cuspe de Jade"] = {
309807,
},
["Ordens da Rainha"] = {
309808,
},
["Estouro de Jade"] = {
309809,
309811,
309813,
},
["Criar Diálogo TH"] = {
309810,
},
["Perder Composteiro"] = {
309814,
},
["Kill Credit: Primal Alkorn Saved"] = {
309815,
},
["Start Conversation / Flag Tracking Quest"] = {
309816,
},
["Alquimia de Shadowlands"] = {
309822,
309823,
},
["Ferraria de Shadowlands"] = {
309827,
309828,
},
["Culinária de Shadowlands"] = {
309830,
309831,
},
["Encantamento de Shadowlands"] = {
309832,
309833,
},
["Pulo do Lobo"] = {
309844,
309845,
},
["[DNT] Ping: Level 01"] = {
309846,
},
["[DNT] Ping: Level 02"] = {
309847,
},
["[DNT] Ping: Level 03"] = {
309848,
},
["[DNT] Decay"] = {
309851,
},
["[DNT] Energize"] = {
309855,
457542,
},
["[DNT] Praetor Self Heal Periodic"] = {
309856,
},
["[DNT] Communicator"] = {
309862,
},
["Investida com Salto 5 m para Frente/Longe do Alvo"] = {
309863,
321003,
},
["Objetivo de Caubói de Composteiro"] = {
309864,
309884,
309885,
},
["Kill Credit: Elder Dunmira Saved"] = {
309867,
},
["Bebendo Leite"] = {
309868,
},
["Chocar Cedo"] = {
309870,
},
["Remédio de Combate"] = {
309871,
},
["[DNT] Test Convo"] = {
309872,
},
["Entregar Composteiro"] = {
309873,
309878,
309879,
},
["[DNT] Dunmira Saved"] = {
309874,
},
["[DNT] Alkorn Saved"] = {
309875,
},
["Verificação Periódica de Pontos de Vida"] = {
309876,
},
["Dunmira Chocada"] = {
309880,
309881,
},
["[DNT] \"Balance of Nature\" Completed"] = {
309888,
},
["Ai, Meus Circuitos - PUG-E"] = {
309891,
},
["Desafiante Golias"] = {
309892,
},
["[DNT] Aura Ping Periodic"] = {
309900,
},
["[DNT] Apply Instakill Aura to Taplist"] = {
309902,
},
["[DNT] Kill Me Sequence"] = {
309903,
},
["[DNT] Ping Goliath"] = {
309904,
335157,
},
["Efeito de Portal: Thanator"] = {
309907,
},
["Ânima Sobrepujante"] = {
309908,
328010,
348195,
},
["[DNT] Kill Credit + Sanctuary"] = {
309950,
},
["Olho de N'Zoth"] = {
311454,
},
["Forçar Lançamento da Matriz de Comando"] = {
309967,
},
["Recompor Ânima"] = {
309968,
},
["Fumaça e Fogo"] = {
309969,
},
["Evocar a Curadora"] = {
309973,
},
["Evocar Devahia"] = {
309974,
},
["Evocar Tenaval"] = {
309975,
},
["Resgate de Venthyr"] = {
309976,
},
["Alkorn Chocado"] = {
309979,
309981,
},
["Engolir Energia"] = {
309985,
309995,
309996,
316336,
},
["Véu de Angústia"] = {
309988,
},
["Equipe do Pistônio"] = {
309989,
},
["Light Cannon Test"] = {
309998,
310002,
},
["Corona Caótica"] = {
312482,
},
["Máscara Sem-rosto da Ponte Destruída"] = {
313413,
313435,
314713,
},
["Máscara Sem-rosto da Noite Longa"] = {
313416,
313437,
314716,
},
["Máscara Sem-rosto da Imaginação Sombria"] = {
313415,
313433,
314715,
},
["Canalização do Canhão de Luz"] = {
310013,
},
["Walkup Conversation"] = {
310014,
311770,
},
["Vínculos Carregados"] = {
310018,
310021,
},
["Redimensionamento dos Vínculos Carregados"] = {
310020,
},
["Rasante de Módulo"] = {
310029,
},
["Alvorada"] = {
310031,
450304,
450312,
450323,
},
["Batida Furiosa"] = {
310032,
310033,
310103,
310104,
361204,
361208,
361288,
361327,
456714,
},
["Living Chow Controller"] = {
310035,
},
["Cavalgante de Aranha"] = {
310038,
},
["Evocar Pistônio"] = {
310050,
},
["Xilotecelagem"] = {
310052,
},
["[DNT] Destroy Construct"] = {
310054,
},
["Evocar Guardião do Caos"] = {
310055,
},
["Comandar Constructo"] = {
310056,
},
["Carregando Casulo Exaurido"] = {
310058,
},
["Cancelar Carregando Casulo Exaurido"] = {
310059,
},
["[DNT] Trigger Wave Event"] = {
310061,
310350,
},
["Carregando Trás-do-vento"] = {
310067,
},
["Atraso da Punição sem Tanque"] = {
310070,
},
["Bens Exóticos"] = {
310071,
},
["Agarra Mental"] = {
312209,
315772,
315834,
315876,
316027,
317295,
},
["Cancelar Desperto para o Caos em Área"] = {
310074,
},
["Aura de Vinculação de Desperto para o Caos"] = {
310075,
},
["Kill Credit: Composter Herded"] = {
310076,
},
["Ping Docile Composter"] = {
310077,
},
["Erupção Espinhal"] = {
310078,
310079,
310080,
310081,
310082,
310083,
310090,
456973,
},
["Obtendo Lucro: Mais 10"] = {
310084,
},
["Obtendo Lucro: Mais 5"] = {
310086,
},
["Obtendo Lucro: Mais 20"] = {
310087,
},
["Obtendo Lucro: Mais 30"] = {
310088,
},
["Shadowy Ghost Visual (Green)"] = {
310091,
},
["[DNT] Kill Credit to Everyone In Phase"] = {
310094,
},
["Limpeza de Trás-do-vento"] = {
310096,
},
["Cão Se Foi"] = {
310097,
},
["Evocar Metamorfo"] = {
310098,
310100,
310101,
310102,
310111,
},
["Cosmético Fásico de N'Zoth"] = {
310099,
},
["Galho de Rebanho de Gorm"] = {
333840,
},
["Bomba de Portal"] = {
310106,
},
["Manter Gangue do Valvulino"] = {
310108,
},
["Desvanecimento da Fase do Caos"] = {
310122,
},
["Evocar Módulo"] = {
310123,
},
["Saindo da Área do Módulo"] = {
310125,
},
["Carapaça Psíquica"] = {
310126,
},
["Ódio Eterno"] = {
310130,
310131,
},
["Entrega do Módulo"] = {
310132,
},
["Warmode Shift - Saurfang and Alliance [DNT]"] = {
310133,
},
["Aura do Cão Se Foi"] = {
310139,
},
["Forma da Alma"] = {
321080,
321081,
321119,
321123,
321203,
321204,
326151,
326152,
326153,
326154,
326157,
326158,
326161,
326162,
326165,
326166,
326168,
326169,
326173,
326174,
326178,
326179,
326181,
326182,
326184,
326185,
326186,
326187,
326191,
326192,
326195,
326196,
326197,
326198,
326200,
326201,
326202,
326203,
326204,
326205,
326207,
326208,
326209,
326210,
326212,
326213,
326215,
326216,
333206,
333207,
336693,
349209,
349210,
349212,
349213,
349214,
349215,
349216,
349217,
349218,
349219,
349220,
349221,
349222,
349223,
349225,
349226,
349366,
349573,
349575,
349577,
349580,
349581,
349585,
349586,
349589,
349601,
349602,
349603,
349604,
349605,
349606,
349607,
359903,
359969,
359970,
359971,
359972,
360020,
360021,
360470,
360471,
360475,
360476,
360478,
360479,
360480,
360481,
360483,
360484,
360485,
360486,
360489,
360490,
360491,
360492,
360493,
360494,
360495,
360497,
360499,
360500,
360501,
360502,
360503,
360504,
360505,
360506,
360628,
360629,
360632,
366133,
366134,
366499,
366500,
366501,
366503,
366504,
366505,
366506,
366507,
366508,
366509,
366510,
366511,
366512,
366513,
366516,
366517,
366519,
366520,
366525,
366526,
366528,
366529,
366530,
366531,
366532,
366533,
366534,
366535,
366536,
366537,
367285,
367286,
},
["\"To Tirna Vaal\" - On Arrival Conversation"] = {
310144,
},
["Combine as runas - Fácil"] = {
310145,
},
["Combine as runas - Normal"] = {
310147,
},
["Combine as runas - Difícil"] = {
310148,
},
["Combine as Runas - Dificílimo"] = {
310149,
},
["Combine as Runas - Dificilíssimo"] = {
310150,
},
["Combine as Runas - Vitória"] = {
310151,
310152,
310153,
310154,
310155,
310166,
},
["Ping Riders"] = {
310158,
},
["Foco Abissal"] = {
310160,
},
["Detecção de Visgo"] = {
310161,
313054,
},
["Summon: Crypt Reward 1 [DNT]"] = {
310162,
},
["Summon: Crypt Reward 2 [DNT]"] = {
310164,
},
["Summon: Crypt Reward 3 [DNT]"] = {
310165,
},
["Summon: Crypt Reward 4 [DNT]"] = {
310167,
},
["Summon: Crypt Reward 5 [DNT]"] = {
310168,
},
["Summon: Crypt Reward 6 [DNT]"] = {
310169,
},
["Summon: Crypt Reward 7 [DNT]"] = {
310170,
},
["Summon: Crypt Reward 8 [DNT]"] = {
310171,
},
["Summon: Crypt Reward 9 [DNT]"] = {
310172,
},
["Summon: Crypt Reward 10 [DNT]"] = {
310176,
},
["Manifestação do Medo"] = {
310180,
},
["Flag Tracking Quest: Dunmira Saved"] = {
310187,
},
["Flag Tracking Quest: Alkorn Saved"] = {
310188,
},
["Força Humilde"] = {
310193,
},
["Vasculhando Destroços"] = {
310194,
},
["Carregamento de Módulo"] = {
310199,
},
["Teleporte Especular: Criptas da Catedral (para Casa)"] = {
310200,
},
["Tempo de Barril"] = {
310201,
},
["Cavando Túnel de Fuga"] = {
310202,
1214187,
},
["Barril da Felicidade"] = {
310209,
},
["Lembramento"] = {
310210,
},
["Matriz Totêmica"] = {
310212,
310218,
310219,
310220,
310221,
310222,
},
["Flor de Aguafunda"] = {
310227,
310232,
},
["Evocar Xennir"] = {
310229,
337183,
337184,
},
["Multiplicadores de Combate"] = {
310233,
},
["Summon Temel: Inquisitor 1 [DNT]"] = {
310241,
},
["Agarre do Caos"] = {
310246,
310247,
313280,
313291,
1233794,
1233797,
},
["Ler Pedra de Pecado do Inquisidor Sorin"] = {
310248,
},
["Ceifar Ânima"] = {
310249,
},
["Exterior"] = {
310250,
},
["Sussurrar a Xennir"] = {
310252,
},
["Obtendo Lucro: Mercadorias Vis Coletadas"] = {
310253,
},
["Summon Temel: Inquisitor 2 [DNT]"] = {
310258,
},
["Ler Pedra de Pecado do Inquisidor Predo"] = {
310259,
},
["Summon Temel: Inquisitor 3 [DNT]"] = {
310263,
},
["Ler Pedra de Pecado da Inquisidora Otília"] = {
310264,
},
["Summon Temel: Inquisitor 4 [DNT]"] = {
310268,
},
["Ler Pedra de Pecado do Inquisidor Traiano"] = {
310269,
},
["Summon Temel: Inquisitor 5 [DNT]"] = {
310274,
},
["Ler Pedra de Pecado da Alta-inquisidora Gabi"] = {
310275,
},
["Summon Temel: Inquisitor 6 [DNT]"] = {
310280,
},
["Ler Pedra de Pecado da Alta-inquisidora Radu"] = {
310281,
},
["Summon Temel: Inquisitor 7 [DNT]"] = {
310285,
},
["Ler Pedra de Pecado da Alta-inquisidora Magda"] = {
310286,
},
["Summon Temel: Inquisitor 8 [DNT]"] = {
310292,
},
["Ler Pedra de Pecado do Alto-inquisidor Dacian"] = {
310293,
},
["[DNT] Soul Ping"] = {
310296,
},
["Summon Temel: Inquisitor 9 [DNT]"] = {
310299,
},
["Ler Pedra de Pecado do Grão-inquisidor Nico"] = {
310300,
},
["Skybox"] = {
310302,
},
["Summon Temel: Inquisitor 10 [DNT]"] = {
310305,
},
["Ler Pedra de Pecado da Grã-inquisidora Aurica"] = {
310306,
},
["Vulnerabilidade Volátil"] = {
310309,
},
["Arrastar Alma"] = {
310312,
},
["Transferência de Ameaça de Wekemara"] = {
310317,
},
["Olhar do Corruptor"] = {
310319,
310320,
310321,
310334,
310433,
},
["Disfarce de D'yet"] = {
310336,
310338,
},
["Lotado de Cabeças"] = {
310337,
},
["Aqir Ácido"] = {
310349,
},
["[DNT] Conversation - First Pack RP"] = {
310344,
},
["Resmungos de Insanidade"] = {
310351,
310352,
310359,
310380,
310381,
},
["Imunidade do Inquisidor"] = {
310364,
},
["Sacrificar para N'Zoth"] = {
310397,
},
["Pronto para Sacrificar"] = {
310400,
},
["[DNT] Ping - Beam Puzzle Backup"] = {
310401,
},
["Frenesi Devorador"] = {
315194,
1264670,
1264678,
1264755,
},
["Pagar Dízimo de Ânima"] = {
310408,
319038,
319059,
348597,
},
["Inversão: Míope"] = {
310450,
},
["Inversão: Não Olhe"] = {
310451,
},
["Armas de Ordem"] = {
312106,
312951,
387179,
387185,
},
["[DNT] Create Bearer Scroll"] = {
310456,
},
["[DNT] Create Watcher Scroll"] = {
310457,
},
["[DNT] Create Collector Scroll"] = {
310458,
},
["[DNT] Clean Up Soul Drag"] = {
310459,
},
["Inversão: Pés Calcinados"] = {
310462,
},
["[DNT] Soul Ping End"] = {
310465,
},
["Tamanho de Fada"] = {
310466,
},
["Faerie Sized - Cancel"] = {
310467,
},
["Cancel Aura: Hunting Inquisitor 01 [DNT]"] = {
310473,
},
["Miasma do Caos"] = {
310478,
310499,
},
["Granada Quebra-nozes"] = {
310484,
},
["Mina Terrestre Sombria"] = {
310485,
321346,
},
["Lançador de Boleadeira e Bombas"] = {
310486,
},
["Botas Redistribuidoras de Embalo"] = {
310490,
322231,
},
["Canhão Arrastador Gravimétrico"] = {
310492,
341717,
},
["P3G4-4LM4"] = {
310493,
330609,
},
["Translocador Dimensional"] = {
310495,
},
["Eletrossalto"] = {
310496,
321425,
},
["Retaliador de Dano"] = {
310497,
321476,
321503,
},
["Cancel Aura: Hunting Inquisitor 02 [DNT]"] = {
310498,
},
["Supralupas Ectoplásmicas Flexíveis"] = {
310501,
},
["Cancel Aura: Hunting Inquisitor 03 [DNT]"] = {
310503,
},
["Supralupas Ectoplásmicas Aterradas"] = {
310504,
},
["Cancel Aura: Hunting Inquisitor 04 [DNT]"] = {
310505,
},
["Cancel Aura: Hunting Inquisitor 05 [DNT]"] = {
310506,
},
["Supralupas Ectoplásmicas Articuladas"] = {
310507,
},
["Cancel Aura: Hunting Inquisitor 06 [DNT]"] = {
310508,
},
["Supralupas Ectoplásmicas Reforçadas"] = {
310509,
},
["Cancel Aura: Hunting Inquisitor 07 [DNT]"] = {
310510,
},
["Cancel Aura: Hunting Inquisitor 08 [DNT]"] = {
310511,
},
["Cancel Aura: Hunting Inquisitor 09 [DNT]"] = {
310512,
},
["Microcapacitor Necrostático"] = {
310513,
339564,
},
["Cancel Aura: Hunting Inquisitor 10 [DNT]"] = {
310514,
},
["Aceleradores Hidrodinâmicos"] = {
310515,
},
["9.0 Engineering - Modified Crafting Reagent 03"] = {
310516,
},
["9.0 Engineering - Modified Crafting Reagent 04"] = {
310517,
},
["Punhado de Parafusos de Laestrita"] = {
310522,
},
["9.0 Professions - REUSE ME"] = {
310523,
},
["Abrasivo Poroso de Polimento"] = {
310524,
},
["Mola Espiralada Mortal"] = {
310525,
},
["Conjunto de Engrenagens Movidas a Verme"] = {
310526,
},
["9.0 Engineering - Reagent 06"] = {
310528,
},
["9.0 Engineering - Reagent 07"] = {
310529,
},
["9.0 Engineering - Reagent 08"] = {
310532,
},
["Aumentador de Alvo Óptico"] = {
310533,
321533,
330038,
},
["Mira Reflexiva Infraverde"] = {
310534,
321532,
329666,
},
["Inversor de Precisão da Força Vital"] = {
310536,
},
["Engenharia de Shadowlands"] = {
310539,
310542,
},
["Aplicações do Primevo Alkorn"] = {
310551,
},
["Iniciar Aplicações de Equilíbrio da Natureza"] = {
310553,
310558,
310569,
},
["Beam Visual"] = {
356005,
},
["Dano a Dunmira"] = {
310559,
},
["Alkorn se Deteriora"] = {
310560,
312863,
},
["Resmungos de Traição"] = {
310563,
},
["Resplendor de Azeroth"] = {
314819,
319258,
},
["Aplicações d Anciã Dunmira"] = {
310566,
},
["Traído"] = {
310567,
},
["Carregar Bandeja de Aspirante"] = {
310568,
328840,
338429,
358517,
358539,
},
["[DNT] Heal Dunmira"] = {
310570,
},
["[DNT] Damage Alkorn"] = {
310571,
},
["Cancel All \"Balance of Nature\" Auras"] = {
310572,
312822,
},
["Cancel All Deterioration Auras"] = {
310575,
},
["[DNT] Cancel In Pod Choice Vehicle"] = {
310577,
},
["[DNT] Kill Credit: Prepare the Forge"] = {
310585,
324946,
},
["Subjugando"] = {
310586,
311775,
311848,
330931,
330938,
330948,
},
["Cosmetic Cloak"] = {
310587,
},
["Summon Soul [DNT]"] = {
310589,
310628,
311777,
311788,
311878,
},
["Protetor Vigilante"] = {
310592,
310595,
310597,
310599,
310600,
310601,
310602,
},
["[DNT] Raw Material Visual"] = {
310598,
},
["[DNT] Commune with Tirna Vaal"] = {
310612,
},
["Disfarce de Perjuro"] = {
310616,
},
["Ping Soul Guardians [DNT]"] = {
310618,
},
["Reverse Cast: Ritual Beam [DNT]"] = {
310621,
311995,
},
["Comungando com Tirna Vaal"] = {
310622,
},
["Comunga com Tirna Vaal"] = {
310624,
},
["Reverse Cast: Summon Soul [DNT]"] = {
310626,
},
["Carregar Pedaço de Constructo"] = {
310630,
312488,
312589,
319398,
319399,
},
["Carregar Bandeja de Aspirante com Carretel"] = {
310632,
},
["Carregar Tecido"] = {
310634,
},
["[DNT] Stack Test"] = {
310636,
},
["[DNT] Kill Credit: Aura Stacks"] = {
310637,
},
["Calor da Forja"] = {
310638,
},
["Surto de Ânima"] = {
310639,
},
["[DNT] Low Heat Warning"] = {
310641,
},
["[DNT] High Heat Warning"] = {
310642,
},
["[DNT] Anima Surge"] = {
310645,
},
["Adicionar Combustível"] = {
310646,
},
["Abrir Exaustor"] = {
310647,
},
["[DNT] All Dialogue Cooldown"] = {
310650,
},
["[DNT] Forge Heat Area Restriction"] = {
310651,
},
["Bound Soul [DNT]"] = {
310652,
316770,
317279,
317280,
318404,
319576,
329361,
344901,
346745,
350912,
351354,
},
["Evocar Escaravelhos"] = {
310654,
},
["Animar Primevo Alkorn"] = {
310655,
},
["Backup Credit"] = {
310657,
342424,
1242169,
},
["Animar Anciã Dunmira"] = {
310658,
},
["Soul Ritual: Soul to Well [DNT]"] = {
310661,
316885,
325557,
},
["Isca de Linguado Perdido"] = {
310663,
},
["Isca de Olho-de-tauren Iridescente"] = {
310664,
},
["Isca de Lúcio Guelraprata"] = {
310665,
},
["Isca de Peixe-esqueleto Esburacado"] = {
310666,
},
["Isca de Piranha Espinhapina"] = {
310667,
},
["Isca de Thade Elísio"] = {
310668,
},
["Vara de Pescar Trançada"] = {
310669,
},
["[DNT] Just Right Warning"] = {
310673,
},
["Pesca de Shadowlands"] = {
310675,
310676,
},
["[DNT] Cosmetic - Periodic Explosion"] = {
310678,
},
["Cinturão de Crânios"] = {
310679,
},
["[DNT] Armor Piece Cosmetic"] = {
310683,
},
["[DNT] Event Interrupt"] = {
310684,
},
["[DNT] Kill Credit: Assist Forgelite"] = {
310685,
},
["Transform [DNT]"] = {
310686,
400593,
431566,
465540,
467096,
},
["Aguentando Firme"] = {
310687,
},
["Regressão Pervertida"] = {
310688,
310691,
310692,
310693,
310694,
310695,
310696,
310697,
310698,
310699,
310703,
},
["Chamas Ceifadoras"] = {
310705,
310710,
310711,
311194,
311195,
311202,
311947,
311959,
311964,
},
["Carregar Bandeja de Aspirante com Orbe de Ânima"] = {
310702,
},
["Extermínio de Elite"] = {
310720,
312456,
472241,
1215782,
1215783,
},
["Bênção Humilde"] = {
310722,
},
["Trapped Soul [DNT]"] = {
310729,
},
["Summon Abomination - Reset"] = {
310742,
},
["Rever Memória"] = {
310743,
},
["O Mestre das Mentiras"] = {
310747,
},
["Mercadorias Vis"] = {
310751,
310759,
},
["Teleporte: Durotar"] = {
310752,
},
["Carregar Pergaminhos na Bandeja"] = {
310757,
},
["[DNT] Challenge Aspirant 01"] = {
310760,
},
["[DNT] Challenge Aspirant 02"] = {
310761,
},
["Ceifa Depravada"] = {
310765,
327016,
},
["Chamado às Profundezas"] = {
310766,
},
["Evocar Artefato Antigo"] = {
310767,
},
["Disfarce Disponível"] = {
310774,
},
["Stoneborn Can Wake [DNT]"] = {
310778,
},
["Estátua de Litonato"] = {
310782,
310978,
319098,
329351,
},
["Bombear Sangue"] = {
310788,
310793,
319005,
319006,
},
["Generic Ride Aura Seat 1 with Flight"] = {
310791,
},
["Paciência de Andira"] = {
310805,
328074,
},
["O Jogo Está em Andamento"] = {
310812,
},
["Você Não Tem Graça!"] = {
310813,
},
["Keeping Conversation"] = {
310816,
},
["Resposta Adequada"] = {
310820,
},
["Reator de Faísca"] = {
310827,
},
["Golpe Desorientador"] = {
310830,
},
["Armas Carregadas"] = {
310835,
},
["Void Trap Ping"] = {
310837,
},
["Anel de Nuvem Vertical"] = {
310850,
},
["[DNT] Feign Death - Azerite Shards"] = {
310853,
},
["Evocar Fauno"] = {
310854,
310867,
313367,
313368,
},
["Carregar Bobina"] = {
310857,
},
["[DNT] Kill Credit: First Cleansing Completed"] = {
310858,
},
["[DNT] Magni Teleport Out"] = {
310859,
},
["[DNT] Kill Credit: Vesper of Clarity"] = {
310860,
},
["[DNT] Kill Credit: Reflect on Life"] = {
310861,
},
["[DNT] Kill Credit: Don the Vestments"] = {
310862,
},
["Sino Tocado"] = {
310864,
},
["Sandálias de Tecido Amortalhado"] = {
310869,
},
["Veste de Tecido Amortalhado"] = {
310870,
},
["Capa de Tecido Amortalhado"] = {
310871,
},
["Meias-luvas de Tecido Amortalhado"] = {
310872,
},
["Capuz de Tecido Amortalhado"] = {
310873,
},
["Calças de Tecido Amortalhado"] = {
310874,
},
["Espaldares de Tecido Amortalhado"] = {
310875,
},
["Cinto de Tecido Amortalhado"] = {
310876,
},
["Braçadeiras de Tecido Amortalhado"] = {
310877,
},
["Sandálias de Véu Atroz"] = {
310878,
332030,
332065,
338997,
350378,
},
["Veste de Véu Atroz"] = {
310879,
332031,
332066,
338996,
},
["Capa de Véu Atroz"] = {
310880,
332032,
332067,
338995,
},
["Meias-luvas de Véu Atroz"] = {
310881,
332033,
332068,
338998,
},
["Capuz de Véu Atroz"] = {
310882,
332034,
332069,
339000,
},
["Calças de Véu Atroz"] = {
310883,
332035,
332070,
339001,
},
["Espaldares de Véu Atroz"] = {
310884,
332036,
332071,
339002,
},
["Cinto de Véu Atroz"] = {
310885,
332037,
332072,
339003,
},
["Braçadeiras de Véu Atroz"] = {
310886,
332038,
332073,
339004,
},
["Palmilhas de Malha Umbrática"] = {
310896,
},
["Túnica de Malha Umbrática"] = {
310897,
},
["Mitenes de Malha Umbrática"] = {
310899,
},
["Capucho de Malha Umbrática"] = {
310900,
},
["Calçotes de Malha Umbrática"] = {
310901,
},
["Dragonas de Malha Umbrática"] = {
310902,
},
["Cordão de Malha Umbrática"] = {
310903,
},
["Manilhas de Malha Umbrática"] = {
310904,
},
["Bandagem de Tecido Amortalhado Pesada"] = {
310923,
},
["Bandagem de Tecido Amortalhado"] = {
310924,
},
["Bornal do Artesão"] = {
310933,
},
["Encantamento de Magilinha 01"] = {
310941,
310946,
},
["Encantamento de Magilinha 02"] = {
310942,
310947,
},
["Encantamento de Magilinha 03"] = {
310943,
310948,
},
["Alfaiataria de Shadowlands"] = {
310949,
310950,
},
["Batida Carregada"] = {
310951,
368466,
368714,
},
["Amiga Borboleta"] = {
310953,
},
["Fingir de Morto Permanente (Vinculado, Sentado)"] = {
310955,
},
["Periodic: Cast Missile [DNT]"] = {
310970,
312025,
354470,
},
["Missile: Summon Manifestation [DNT]"] = {
310972,
312026,
354471,
},
["Rastro de Aéter"] = {
310974,
310975,
},
["Summon Manifestation [DNT]"] = {
310977,
312027,
354472,
},
["Coisas Aleatórias da Gorja"] = {
310981,
310982,
},
["Asas de Biguilim"] = {
310988,
310989,
310993,
337699,
337700,
347904,
},
["Fique Aqui"] = {
310990,
1269335,
},
["Cosmetic - ChannelCastOmni Breakable (Revendreth Anima)"] = {
310991,
},
["Planador de Biguilim"] = {
310994,
310997,
343514,
},
["Carregar Cadeira"] = {
310995,
},
["Pouso de Biguilim"] = {
310996,
},
["Armadilha de Cesta Acionada"] = {
310998,
311771,
},
["Evocar Wig'nit"] = {
310999,
311006,
},
["Carregar Relíquias Ajoelhado"] = {
311001,
},
["Carregar Chaleira"] = {
311008,
},
["Cosmetic - Hold Candelabra (Dredger)"] = {
311009,
},
["Discussion Credit"] = {
311011,
311012,
},
["Erupção Monstruosa"] = {
311014,
311016,
},
["Evocar Esquilo Espiritual"] = {
311022,
311024,
328233,
},
["[DNT] Unused"] = {
311026,
},
["Médico da Peste"] = {
311033,
},
["Gratidão Inefável"] = {
311035,
},
["[DNT] Summon Malfunctioning Gatamatos"] = {
311038,
},
["[DNT] Force Cast Meditation"] = {
311044,
},
["Evocar Lontra Espiritual"] = {
311047,
311048,
},
["Banhando"] = {
311049,
},
["Defesa Constante"] = {
311052,
},
["Chegar"] = {
311053,
},
["Evocar Gato Espiritual"] = {
311055,
311056,
},
["Maw Cosmetic"] = {
311057,
313045,
326326,
347433,
},
["Coberto de Pó Brilhante"] = {
311058,
},
["Evocar Coruja Espiritual"] = {
311059,
311060,
},
["Inspecionar Cesta"] = {
311062,
},
["[DNT] Soul Mirror Cover"] = {
311063,
},
["[DNT] Trigger 01"] = {
311064,
},
["[DNT] Credit Ping"] = {
311067,
},
["Introspecção Profunda"] = {
311068,
311077,
311079,
},
["[DNT] Summon Wave 01 Creature"] = {
311070,
},
["Rapidez Enlouquecida"] = {
311074,
311081,
311084,
},
["[DNT] Summon Wave 02 Creature"] = {
311076,
},
["[DNT] Trigger 02"] = {
311078,
},
["Enterrado"] = {
311080,
},
["[DNT] Trigger 03"] = {
311082,
},
["Kyriano"] = {
311083,
},
["Clareza Sobrepujante"] = {
311085,
},
["Cancel and Cleanup conversations [DNT]"] = {
311087,
},
["Enterrar Gorm"] = {
311088,
},
["Controlador de Domo"] = {
311089,
318797,
318800,
},
["Caos Condensado"] = {
311091,
},
["Ping Squirrel"] = {
311092,
326677,
},
["Pendurado na Parede"] = {
311096,
312354,
},
["Cancelar Enterrar Gorm"] = {
311100,
},
["Cancelar Todas as Evocações de Espírito"] = {
311101,
},
["[DNT] Magni Teleport In"] = {
311102,
},
["Hálito Refrescante e Mentolado"] = {
311103,
},
["Cordões de Teia Diáfana"] = {
311107,
},
["Ammi Conversation"] = {
311108,
},
["Tem Que Dançar"] = {
311113,
311773,
},
["Segurar Maçã"] = {
311114,
},
["Bofetada de Asa de Biguilim"] = {
311115,
},
["Acabou de Resgatar Lontra Espiritual"] = {
311118,
},
["Acabou de Resgatar Gato Espiritual"] = {
311119,
},
["Acabou de Resgatar Coruja Espiritual"] = {
311120,
},
["Carapaça Serrilhada"] = {
311121,
},
["Filho das Runas"] = {
311125,
},
["Corte do Inverno"] = {
311126,
},
["Pecádia"] = {
311127,
},
["[DNT] Ping - Sanctuary RP"] = {
311128,
},
["Energia Calmante"] = {
311129,
},
["Seta de Ânima"] = {
311133,
318221,
319296,
319297,
324526,
327014,
328601,
336768,
},
["Cosmetic - Pouring Liquid"] = {
311134,
316196,
},
["Gatamatos está Perto"] = {
311135,
311157,
347859,
},
["Inspecionar Apanhador de Sonhos"] = {
311136,
},
["Bônus de Ânima"] = {
311137,
},
["Regeneração de Ânima"] = {
311138,
326540,
330775,
330937,
345563,
},
["Kill Credit: Dreamcatcher Filled"] = {
311140,
},
["Periodic - Credit for filling Dreamcatcher"] = {
311141,
},
["[DNT] Dismiss Gatamatos"] = {
311142,
},
["Posicionamento"] = {
311144,
311288,
311305,
311370,
321207,
323329,
323364,
327962,
334890,
},
["Cadence Conversation"] = {
311146,
},
["Conversa do Grupo 1"] = {
311147,
},
["Conversa do Grupo 2"] = {
311150,
},
["Conversa do Grupo 3"] = {
311151,
},
["Conversa do Grupo 4"] = {
311152,
},
["Conversa do Grupo 5"] = {
311153,
},
["Apagar Todas as Escolhas"] = {
311154,
},
["[DNT] Summon Gatamatos"] = {
311156,
347860,
},
["Regeneração Pesadelar"] = {
311161,
},
["Mãe das Serpentes"] = {
311165,
311169,
311170,
311171,
},
["Cadeira Ornada"] = {
311174,
311175,
},
["Imbuído em Ânima"] = {
311179,
324623,
346390,
},
["Defensora de Thanator"] = {
311180,
},
["Teleporte Especular: Torre de Rubrelav"] = {
311183,
},
["Cosmetic - ChannelCastOmni Breakable (Venthyr - Sinstone + Anima)"] = {
311191,
},
["Poder Elísio"] = {
311193,
},
["Carregar Pedra de Pecado 1"] = {
311196,
},
["Leve-me para Gnomecan"] = {
311204,
},
["Salve o Rei!"] = {
311208,
},
["Força Unificada"] = {
311210,
311211,
311212,
311213,
311304,
311306,
313643,
},
["Anel da Purificação"] = {
311224,
},
["Confiscando..."] = {
311229,
},
["Orbe-guia"] = {
311231,
},
["Ovos Vivazes"] = {
311242,
},
["[DNT] Cosmetic Area Trigger"] = {
311243,
},
["Desaparecimento das Evocações do Orbe-guia"] = {
311244,
},
["Graça de Calístene"] = {
311245,
},
["[DNT] Placeholder RP Ping"] = {
311246,
},
["Placeholder: Covenent Ability"] = {
311251,
},
["Ânima Drenada"] = {
311253,
311298,
319895,
},
["Coilhead Kill"] = {
311254,
},
["Kill Credit: Dreamcatcher Reached"] = {
311263,
},
["Evocação das Profundezas"] = {
311266,
},
["Poder de Arremesso"] = {
311271,
},
["Coletar Poder"] = {
311274,
},
["Cadáver Infestado"] = {
311275,
},
["Missiva Traidora"] = {
311276,
},
["Regeneração de Aéter"] = {
311277,
},
["Carregando Barril de Ânima"] = {
311278,
311286,
},
["Espanando Ânima"] = {
311281,
311282,
311283,
311284,
},
["Peludonna"] = {
311289,
},
["Abominação do Bastião"] = {
311290,
343929,
},
["Totem de Véspera"] = {
312955,
},
["[DNT] Broken Effect"] = {
311294,
},
["Fila para a Costa Negra (Heroico)"] = {
311301,
},
["[DNT] Broken Floor"] = {
311307,
},
["Inversão: Perseguido por Sombras"] = {
311312,
},
["[DNT] Summon Tentacle"] = {
311313,
},
["Conversation: Sitting"] = {
311319,
},
["Padrões de Tormento"] = {
311330,
311334,
311335,
311336,
311395,
},
["Fila para a Batalha da Costa Negra (Heroico)"] = {
311337,
311341,
},
["Transformação de Cão do Inferno"] = {
311346,
311347,
311350,
311352,
311356,
311357,
},
["[DNT] Tentacle Death"] = {
311351,
311353,
},
["Coroa de Flores de Guna"] = {
311354,
},
["Void Realm Phase In"] = {
311358,
},
["Obtendo a Abelha de Montaria"] = {
311359,
},
["Pedido"] = {
311360,
},
["Kill Credit: Eat the Grand Feast"] = {
311365,
},
["Toque do Corruptor"] = {
311401,
},
["[DNT] Generic - Flying Kyrian Beam Channel"] = {
311374,
336607,
},
["[DNT] Generic - Flying Kyrian Channel Omni"] = {
311375,
},
["[DNT] Generic - Flying Kyrian Channel Directed"] = {
311376,
},
["[DNT] Collapsing"] = {
311377,
311379,
},
["Emanações Crepusculares"] = {
311378,
311380,
},
["Sincronizando..."] = {
311384,
},
["Entrando em Colapso"] = {
311387,
311565,
311620,
},
["Loucura: Entomofobia"] = {
311389,
311390,
311521,
311524,
311525,
311526,
311527,
},
["[DNT] Channel Anima"] = {
311391,
311393,
},
["Feixe de Cabo Estático"] = {
311396,
},
["[DNT] Shock"] = {
311397,
},
["Floreio de Lâmina"] = {
311399,
311400,
},
["Batimentos Acelerados"] = {
311402,
},
["Tinta Umbrática"] = {
311405,
},
["Tinta Luminosa"] = {
311406,
},
["Códice dos Recém-falecidos"] = {
311408,
},
["Trituração em Massa de Mortaçoite"] = {
311413,
},
["Trituração em Massa de Tocha-da-vigília"] = {
311414,
},
["Trituração em Massa de Broto-de-viúva"] = {
311415,
},
["Trituração em Massa de Radicerne"] = {
311416,
},
["Trituração em Massa de Glória-da-ascenção"] = {
311417,
},
["Trituração em Massa de Beladona"] = {
311418,
},
["Édito do Roubo de Túmulos"] = {
311423,
311650,
},
["Códice da Mente Plácida"] = {
324028,
},
["Tomo da Mente Plácida"] = {
311425,
321923,
},
["Carta de Negraluna da Morte"] = {
311441,
},
["[DNT] [REUSE ME] [MTMM]"] = {
311443,
},
["Runa Vantus: Guinchasa"] = {
311445,
311500,
},
["Runa Vantus: Destruidor Faminto"] = {
311446,
311501,
},
["Runa Vantus: Artífice Xy'mox"] = {
311447,
311502,
367123,
367124,
},
["Runa Vantus: Salvação do Rei Sol"] = {
311448,
311503,
},
["Runa Vantus: Lady Verva Venumbra"] = {
311449,
311504,
},
["Runa Vantus: O Conselho de Sangue"] = {
311450,
311505,
},
["Runa Vantus: Punholodo"] = {
311451,
311506,
},
["Runa Vantus: Generais da Legião de Pedra"] = {
311452,
311507,
},
["Cosméticos de Criatura Controlada por Esfoladura da Alma"] = {
311455,
},
["Ás de Putrescência"] = {
311464,
},
["Dois de Putrescência"] = {
311465,
},
["Três de Putrescência"] = {
311466,
},
["Quatro de Putrescência"] = {
311467,
},
["Cinco de Putrescência"] = {
311468,
},
["Seis de Putrescência"] = {
311469,
},
["Sete de Putrescência"] = {
311470,
},
["Oito de Putrescência"] = {
311471,
},
["Ás de Repouso"] = {
311474,
},
["Dois de Repouso"] = {
311475,
},
["Três de Repouso"] = {
311476,
},
["Quatro de Repouso"] = {
311477,
},
["Cinco de Repouso"] = {
311478,
},
["Seis de Repouso"] = {
311479,
},
["Sete de Repouso"] = {
311480,
},
["Oito de Repouso"] = {
311481,
},
["Ás de Voracidade"] = {
311483,
},
["Dois de Voracidade"] = {
311484,
},
["Três de Voracidade"] = {
311485,
},
["Quatro de Voracidade"] = {
311486,
},
["Cinco de Voracidade"] = {
311487,
},
["Seis de Voracidade"] = {
311488,
},
["Sete de Voracidade"] = {
311489,
},
["Oito de Voracidade"] = {
311490,
},
["Aceleração Voraz"] = {
311491,
},
["Ás de Indomável"] = {
311492,
},
["Dois de Indomável"] = {
311493,
},
["Três de Indomável"] = {
311494,
},
["Quatro de Indomável"] = {
311495,
},
["Cinco de Indomável"] = {
311496,
},
["Seis de Indomável"] = {
311497,
},
["Sete de Indomável"] = {
311498,
},
["Oito de Indomável"] = {
311499,
},
["Evocar Fantasmas"] = {
311511,
},
["[DNT] Germinating Spore"] = {
311514,
},
["Ressuscitação"] = {
311518,
},
["Vire a chave!"] = {
311519,
},
["Olhar Pesadelar"] = {
311520,
311522,
311523,
},
["Explosão Emocional"] = {
311537,
},
["Evocar MekkaT"] = {
311542,
},
["Cosméticos de Criatura de Alma Açoitada"] = {
311543,
},
["Ping de Combate"] = {
311553,
311554,
431854,
436276,
459361,
},
["[DNT] Origination Protocol Image"] = {
311555,
},
["Loucura: Intenção Volátil"] = {
311560,
},
["Intenção Volátil"] = {
311558,
311631,
311638,
},
["[DNT] Summon Minos Mobs"] = {
311559,
},
["[DNT] Summon Nikolon"] = {
311566,
351247,
},
["[DNT] Dummy Ping - Leave Area Trigger"] = {
311567,
},
["[DNT] Dummy Ping - Enter Area Trigger"] = {
311569,
},
["Despertando Mekkatorque"] = {
311573,
},
["Órgão Danificado"] = {
311577,
},
["Convidado"] = {
311578,
333385,
},
["[DNT] Personal Phase"] = {
311580,
315286,
321154,
350822,
},
["[DNT] Instantly Despawn Personal Phase"] = {
311582,
},
["[DNT] Force Nearby Players to Send Event"] = {
311585,
311588,
311590,
},
["[DNT] Send Event 02"] = {
311586,
},
["[DNT] Send Event 03"] = {
311587,
},
["[DNT] Send Event 04"] = {
311589,
},
["Void Orb Stalker Visual"] = {
311591,
},
["Feixe do Orbe do Caos"] = {
311592,
},
["[DNT] Attack of the Dark Kyrian RTC - FTB"] = {
311593,
},
["Receptáculo das Visões Horrendas"] = {
311594,
311597,
311599,
313708,
313710,
},
["[DNT] Attack of the Dark Kyrian RTC"] = {
311595,
},
["[DNT] Formation Selection"] = {
311601,
311604,
311605,
},
["Gerar Psychus"] = {
311609,
},
["Transformação do Espreitador do Olho da Mente"] = {
311610,
},
["Exibição da Necrópole"] = {
311611,
323907,
},
["Escolha de Expansão - Aliança"] = {
311616,
},
["Lente Decifradora"] = {
311617,
311618,
311640,
},
["Teleporte do Olho da Mente"] = {
311621,
},
["Torrente Ardente"] = {
311624,
},
["Baralho de Repouso"] = {
333812,
},
["Arremessar Saco Pesado de Moedas"] = {
311630,
311635,
},
["Saco Pesado de Moedas"] = {
311633,
311644,
},
["Olho Misterioso"] = {
311636,
321044,
},
["Vento Medonho"] = {
1260720,
},
["Kill Credit: All Gorm Burrows Collapsed"] = {
311642,
},
["Bruma Enxameante"] = {
337043,
},
["Restaurar Foco"] = {
311653,
},
["Revolvimento"] = {
311655,
},
["Evocar Matriarca Gorm"] = {
311658,
312446,
},
["Engolido Inteiro"] = {
311659,
},
["Chegada da Matriarca Gorm"] = {
311662,
},
["Cosmetic - Hold Lantern - Breakable (Venthyr)"] = {
311665,
},
["Cancel Shortcut Summon (DNT)"] = {
311669,
344030,
397930,
},
["Evocar Dragão Voador"] = {
311670,
397925,
},
["Shortcut Summon (DNT)"] = {
311671,
311779,
311874,
344033,
397926,
},
["Cancel Vehicle Shortcut (DNT)"] = {
311673,
344031,
397929,
},
["Visgo Pestífero"] = {
311675,
311676,
},
["Auxílio Dracônico"] = {
311677,
397924,
},
["Cultist Boss - Arena Visuals"] = {
311679,
},
["Busca pela Ordem"] = {
311682,
311735,
311739,
323388,
323419,
340772,
340809,
340810,
340820,
340821,
},
["Guardião das Runas"] = {
311683,
311693,
},
["Rune Visual Zap"] = {
311684,
},
["Coluna do Guardião das Almas"] = {
311688,
},
["Pináculo do Guardião das Almas"] = {
311689,
},
["Salto Aéreo para as Clareiras de Tirisfal"] = {
311694,
},
["Instalação da Matriz"] = {
311702,
},
["Instruindo..."] = {
311710,
},
["Peste Readaptada"] = {
311713,
},
["Tomar a Cidade"] = {
311718,
},
["Escolta Não Concluída"] = {
311719,
},
["Refugo da Peste"] = {
311723,
},
["Conceder Elixir"] = {
311725,
},
["Fly to Shield Hill (DNT)"] = {
311728,
311729,
},
["Shield Hill Teleport (DNT)"] = {
311737,
},
["Ride Hippogryph (DNT)"] = {
311740,
311741,
311742,
311751,
},
["Empowered Flying [DNT]"] = {
311752,
},
["Empowered Flying - Moving Fast [DNT]"] = {
311753,
},
["Rastreamento Desativado"] = {
311754,
311968,
},
["Rastreamento Ativado"] = {
311755,
311971,
},
["Aviso: Estrondo"] = {
311757,
},
["Trap Self [DNT]"] = {
311762,
317352,
319710,
319929,
},
["Casa Espinheira"] = {
311768,
},
["Ganho de Sanidade"] = {
311776,
},
["Casa Prímula"] = {
311781,
},
["Casa Venumbra"] = {
311782,
},
["Casa Vinacre"] = {
311783,
},
["Casa Lamanegra"] = {
311784,
},
["Casa Sacrílega"] = {
311785,
},
["Entrada no Veículo Um de Biguilim"] = {
311787,
},
["Encolher e Recrescer (1 s)"] = {
311790,
},
["Aura de Movimento da Margarida"] = {
311793,
},
["Acusadora Deixa a Cripta"] = {
311797,
},
["Conselho Útil"] = {
311801,
311802,
311803,
},
["[DNT] Summon Andira"] = {
311804,
312096,
},
["Ouvir o Anúncio"] = {
311817,
},
["Matriarca Gorm Afugentada"] = {
311821,
312654,
312673,
},
["Recompensa do Desafiante Corrompido"] = {
311822,
311823,
311824,
311825,
311826,
},
["Rastrear Matriarca Gorm"] = {
311827,
311965,
},
["80% de Vida"] = {
311833,
},
["70% dos Pontos de Vida"] = {
311834,
},
["60% de Vida"] = {
311835,
},
["Recompensa do Combatente Corrompido"] = {
311838,
311839,
311840,
311841,
311842,
},
["Recompensa do Rival Corrompido"] = {
311844,
313403,
313405,
313407,
313411,
},
["Andira está próxima"] = {
311846,
312097,
},
["Mantendo as Velas Acesas"] = {
311847,
},
["Jarro da Pureza"] = {
311851,
},
["Evocar Erazmin"] = {
311854,
},
["Equipe de Invasão de Cidade"] = {
311855,
},
["Jarro do Celeiro"] = {
311858,
},
["Drusa de Joia Versátil"] = {
311859,
},
["Recompensa de Elite Corrompida"] = {
311860,
},
["Jarra de Jade"] = {
311862,
},
["Drusa de Joia Mortal"] = {
311863,
},
["Drusa de Joia Primorosa"] = {
311864,
},
["Drusa de Joia Veloz"] = {
311865,
},
["Doblete de Joia Versátil"] = {
311866,
},
["Doblete de Joia Abrangente"] = {
311867,
},
["Doblete de Joia Mortal"] = {
311868,
},
["Doblete de Joia Primorosa"] = {
311869,
},
["Doblete de Joia Revitalizante"] = {
325492,
},
["Doblete de Joia Veloz"] = {
311871,
},
["Convocar Pipa da Li Li"] = {
311873,
},
["9.x Joalheria - Lapidar Gema de Atributo Primário - FOR"] = {
311875,
},
["9.x Joalheria - Lapidar Gema de Atributo Primário - AGI"] = {
311876,
},
["9.x Joalheria - Lapidar Gema de Atributo Primário - INT"] = {
311879,
},
["Elo de Laestrita Mortal"] = {
311880,
},
["Elo de Laestrita Veloz"] = {
311881,
},
["Elo de Laestrita Primorosa"] = {
311882,
},
["Elo de Laestrita Versátil"] = {
311883,
},
["Anel de Pecavyr Mortal"] = {
311884,
},
["Anel de Oxxeína Veloz"] = {
311885,
},
["Anel de Faedro Primoroso"] = {
311886,
},
["Anel de Solênio Versátil"] = {
311887,
},
["Arremesso de Frisbee"] = {
311889,
311922,
},
["Exibição"] = {
311890,
},
["[DNT] Demi Lich Minigame Tracking Aura"] = {
311892,
},
["Marcado Pelo Caos"] = {
311893,
311912,
311986,
},
["Remove a Stack of Demi Lich Minigame Tracking Aura"] = {
311894,
},
["Definir Indumentária 1"] = {
311895,
},
["Trigger Remove Candle"] = {
311896,
},
["Kill Credit: Gorm Matriarch Final Found"] = {
311900,
},
["Simpatia de Guna"] = {
311901,
},
["Gargantilha de Laestrita Mortal"] = {
311902,
},
["Gargantilha de Laestrita Veloz"] = {
311903,
},
["Gargantilha de Laestrita Primorosa"] = {
311904,
},
["Gargantilha de Laestrita Versátil"] = {
311905,
},
["Colar de Pecavyr Mortal"] = {
311906,
},
["Colar de Oxxeína Veloz"] = {
311907,
},
["Colar de Faedro Primoroso"] = {
311908,
},
["Colar de Solênio Versátil"] = {
311909,
},
["Definir Indumentária 2"] = {
311910,
},
["Definir Indumentária 3"] = {
311911,
},
["Desaparecimento de Todas as Almas"] = {
311913,
},
["Escutar"] = {
311915,
374669,
374953,
375008,
1290502,
},
["Fly to Mistmantle (DNT)"] = {
311917,
311918,
},
["Aplausos!"] = {
311927,
},
["Prospecção em Massa de Laestrita"] = {
311948,
},
["Prospecção em Massa de Solênio"] = {
311949,
},
["Prospecção em Massa de Oxxeína"] = {
311950,
},
["Prospecção em Massa de Faedro"] = {
311951,
},
["Prospecção em Massa de Pecavyr"] = {
311952,
},
["Prospecção em Massa de Elétio"] = {
311953,
},
["[DNT] Track Gorm Matriarch"] = {
311955,
},
["Fly to Lea Stonepaw (DNT)"] = {
311956,
311958,
},
["[DNT] Tracking Off"] = {
311961,
},
["[DNT] Tracking On"] = {
311962,
},
["Joalheria de Shadowlands"] = {
311967,
311969,
},
["Cancelar Todos os Rastreamentos"] = {
311974,
},
["Bound Soul: Kael'thas [DNT]"] = {
311978,
},
["Âncora da Sanidade"] = {
311980,
311983,
311987,
},
["Teleport To Current Target [DNT]"] = {
311982,
400070,
1314439,
1314443,
},
["Learn Zen Pilgrimage (DNT)"] = {
311988,
},
["Abrir Visão"] = {
311992,
311996,
},
["Kill Credit: Foreman Magrok confronted"] = {
311994,
},
["Escolha de Expansão - Horda"] = {
311997,
343923,
},
["Espinho na Pata"] = {
311999,
312006,
312011,
},
["Ritual Crew [DNT]"] = {
312000,
},
["Summon: The Accuser [DNT]"] = {
312002,
312074,
},
["Summon: Ritualist 1 [DNT]"] = {
312004,
},
["Summon: Ritualist 2 [DNT]"] = {
312005,
},
["Fuja"] = {
312007,
},
["Maintain Summon: Soul 3 [DNT]"] = {
312009,
},
["Summon Soul 2 [DNT]"] = {
312012,
},
["Summon Soul 3 [DNT]"] = {
312013,
},
["[DNT] Trigger Larion"] = {
312016,
},
["Removendo Espinho"] = {
312018,
},
["Maintain Summon: Soul 2 [DNT]"] = {
312020,
},
["Summon Soul 1 [DNT]"] = {
312021,
},
["Summon Soul 4 [DNT]"] = {
312022,
},
["Maintain Summon: Soul 4 [DNT]"] = {
312023,
},
["Portal para as Ilhas Errantes"] = {
312037,
},
["Carregando uma Pedra"] = {
312038,
344408,
},
["Leal a Sylvana"] = {
312041,
},
["Com o Saurfang"] = {
312042,
},
["Uma Horda"] = {
312043,
},
["Participating in Rituals [DNT]"] = {
312045,
},
["Q04 Complete [DNT]"] = {
312046,
},
["Mão na Pedra"] = {
312047,
},
["Summon: Ritualist 3 [DNT]"] = {
312048,
},
["Vintage do Nomi"] = {
312055,
},
["Fornecer Energia"] = {
312052,
},
["Clear Mekka Wake"] = {
312059,
},
["Ativar Guerda"] = {
312060,
},
["Disfarce de Ritualista Venthyr"] = {
312061,
312062,
312064,
},
["Venthyr Ritualist Disguise [DNT]"] = {
312065,
},
["Ocultamento da Identidade"] = {
312066,
},
["Judgment Ritual Crew [DNT]"] = {
312067,
},
["Summon: Soul [DNT]"] = {
312068,
},
["Summon: Inquisitor Traian [DNT]"] = {
312069,
},
["Summon: Judge 1 [DNT]"] = {
312070,
},
["Summon: Judge 2 [DNT]"] = {
312071,
},
["Summon: Judge 3 [DNT]"] = {
312072,
},
["Summon: Judge 4 [DNT]"] = {
312073,
},
["Q05 Complete [DNT]"] = {
312076,
},
["Carga de Ossos"] = {
312082,
},
["[DNT] Dismiss Andira"] = {
312092,
},
["Visuais de Grilhão de Azshara"] = {
312094,
},
["Petisco Delicioso"] = {
312099,
312311,
312316,
458068,
},
["Colisão de Azshara"] = {
312100,
312103,
},
["Taxi Nodes (DNT)"] = {
312112,
395968,
},
["Intercessão"] = {
312123,
1270841,
},
["Teleporte para o Telhado da Necrópole"] = {
312132,
},
["Teleporte para o Comando da Necrópole"] = {
312134,
},
["Extinto"] = {
312142,
424820,
428516,
},
["Segurando Espigão Ósseo"] = {
312150,
},
["Discurso Ouvido"] = {
312151,
},
["Combat Phase Aura Two"] = {
312152,
},
["Afirmação"] = {
312159,
},
["Evocar Ismini"] = {
312161,
313482,
},
["Cancelar Bombardeiro"] = {
312164,
},
["Cancel Aura [DNT]"] = {
312167,
317759,
334038,
335739,
336817,
337941,
343992,
347100,
354515,
368153,
381892,
384635,
392829,
400567,
400828,
406568,
408020,
409543,
412763,
413362,
418470,
421185,
430701,
433994,
446653,
448081,
450159,
453360,
463692,
472577,
1214497,
1215179,
1224272,
1224292,
1224358,
1228269,
1228270,
1228271,
1232339,
1235673,
1237161,
1240496,
1240548,
1240752,
1241645,
1246741,
1250070,
1288971,
},
["Say Goodbye [DNT]"] = {
312170,
},
["Opened Crypt For Quest [DNT]"] = {
312172,
},
["Criptas de Expiação"] = {
312173,
},
["[INTERNAL, DNT] Mana Full"] = {
312177,
},
["[INTERNAL, DNT] Mana None"] = {
312179,
},
["Check For Key [DNT]"] = {
312180,
312181,
},
["Twigin - Ping"] = {
312184,
},
["Destroy All Atonement Crypt Keys [DNT]"] = {
312185,
},
["Entrada no Veículo Dois de Biguilim"] = {
312187,
},
["Summon: Crypt Reward Quest [DNT]"] = {
312188,
},
["Cosmético de Impacto do Orbe do Caos"] = {
312191,
},
["Passeio de Biguilim"] = {
312192,
312195,
312238,
323349,
328070,
334617,
353176,
},
["Ritual do Destemor"] = {
312193,
},
["[DNT] Flyover/Crowd Client Scene"] = {
312197,
},
["Agrilhoar os Indignos"] = {
312940,
},
["Lamaçal de Il'gynoth"] = {
312203,
312204,
},
["Wrathion Defeated Teleport"] = {
312206,
312245,
312259,
},
["Chamado de N'Zoth"] = {
312210,
},
["Farejar Encrenca"] = {
312215,
},
["[DNT] Fade In"] = {
312217,
319584,
1281759,
},
["Testemunhar"] = {
312218,
313036,
313037,
},
["Guard Defeated Credit"] = {
312221,
},
["[DNT] Leave Area Trigger"] = {
312223,
},
["Serviçais Caídos: Therum Baixaforja"] = {
312226,
},
["Serviçais Caídos: Senhor dos Escravos Ul'rok"] = {
312228,
},
["Serviçais Caídos: Lorde Supremo Shaw"] = {
312229,
},
["Serviçais Caídos: Magíster Umbric"] = {
312230,
},
["Soul Flay Invisiblity Cosmetic"] = {
312233,
},
["Send Event: Build Temel [DNT]"] = {
312235,
},
["Evocar Vermes"] = {
312236,
312240,
313134,
},
["Complete: Cast Other Spells [DNT]"] = {
312239,
},
["Biguilim"] = {
312241,
323350,
334619,
353178,
},
["A Bruma"] = {
312242,
},
["Hibernação de Âmbar"] = {
312248,
312249,
},
["Inside Carapace (P2-P3 Right Side)"] = {
312250,
},
["Inside Carapace (P2-P3 Left Side)"] = {
312251,
},
["Mortalha de Fumaça"] = {
312266,
},
["Sufocamento pela Fumaça"] = {
312267,
},
["Investigar Cadáver"] = {
312269,
},
["Ativação do Espelho"] = {
312270,
},
["Inside Carapace (P2-P3 Center)"] = {
312312,
},
["Passive Zone Aura"] = {
312313,
},
["Evocar Ajudante: Grenich"] = {
312317,
},
["Criatura das Sombras"] = {
312318,
},
["Evocar Ajudante: Grond"] = {
312319,
},
["Talho de Filhote"] = {
312320,
},
["Dízimo Expurgante"] = {
312956,
},
["Coalescer Ânima"] = {
312608,
},
["Varado de Fome"] = {
312329,
},
["Teleporte Especular: Casa"] = {
312330,
},
["Cadeia de Comando"] = {
312334,
312335,
},
["South Voidwoken Soak"] = {
312337,
},
["Isca de Essência Vultuosa"] = {
312340,
312341,
},
["Pingente Ululante"] = {
312342,
312343,
},
["Shared: Mirror Visuals [DNT]"] = {
312344,
},
["Teleporte Especular: Torre"] = {
312345,
},
["Carapaça Explosiva"] = {
312347,
312349,
312350,
},
["Discurso do Rei"] = {
312348,
},
["Voidwoken Soak Visual Area Trigger"] = {
312351,
},
["Voidwoken Soak Visuals"] = {
312352,
},
["Espírito de Urso"] = {
312355,
},
["Perto da Morte"] = {
312356,
1250012,
1253905,
},
["Absorções de Despertas para o Caos"] = {
312358,
},
["Absorção de Desperto para o Caos - Oeste"] = {
312359,
},
["Absorção de Desperto para o Caos - Leste"] = {
312361,
},
["Trap Visuals [DNT]"] = {
312362,
315506,
},
["Kill Credit: Large Treasure"] = {
312363,
316381,
},
["Kill Credit: Small Treasure"] = {
312364,
312899,
},
["Teleporte Especular: Fosso"] = {
312366,
},
["Teleporte Especular: Casa (Do Fosso)"] = {
312369,
},
["Montar Acampamento"] = {
312370,
},
["Aura Maligna"] = {
312371,
},
["Evocar Ajudante: Gorjador"] = {
312373,
},
["Cancelar Atordoamento"] = {
312375,
},
["Chained (Devourer) [DNT]"] = {
312377,
},
["Ping Escort"] = {
312387,
},
["Pendurado no Teto"] = {
312395,
},
["[DNT] Ping Summon"] = {
312396,
363312,
415786,
444809,
444814,
1249103,
1249150,
1249275,
1249289,
},
["Voidwoken Soak Missile Effect"] = {
312399,
},
["Battle Pet - Generic - Jump Charge Forward [DNT]"] = {
312405,
},
["Malho Saltador"] = {
312407,
312410,
1258460,
1258461,
1258462,
1258463,
1258464,
},
["Núcleo de Ânima"] = {
312412,
},
["Cancel Soaked Voidwoken"] = {
312416,
},
["Group Conversation: Ritual 1"] = {
312421,
325566,
},
["Group Conversation: Ritual 2"] = {
312422,
325567,
},
["Remexer a Bolsa"] = {
312425,
},
["Rituais Venthyr"] = {
312427,
},
["[DNT] Fog FX"] = {
312432,
},
["Cancel: Venthyr Ritualist Disguise [DNT]"] = {
312433,
},
["Teleporte Especular: Criptas da Catedral (para as Criptas)"] = {
312435,
},
["Evocar Kota"] = {
312437,
312439,
},
["Olhar do Inquisidor"] = {
312438,
386401,
386402,
386448,
},
["Evocar Sha'lor"] = {
312440,
312441,
},
["[DNT] Override Anims"] = {
312442,
},
["[DNT] Yellow Aura"] = {
312445,
},
["[DNT] Friendly Shader + Threat Increase"] = {
312449,
359209,
},
["[DNT] Hostile Shader"] = {
312450,
},
["Cancelar Engolido Inteiro"] = {
312452,
312453,
},
["Arma Cruel"] = {
312457,
},
["Melhorando"] = {
312458,
},
["Retomada"] = {
312459,
360115,
360965,
361580,
364966,
365970,
365973,
365974,
368684,
368691,
368692,
},
["Pendurado no Arbusto"] = {
312460,
},
["[DNT] Praetor Transform"] = {
312462,
},
["Escape (DNT)"] = {
312463,
325531,
},
["Pedra Nível 2"] = {
312465,
},
["Cosmetic Zap Test"] = {
312471,
},
["Tentóculo"] = {
312474,
},
["[DNT] Goliath Transform"] = {
312487,
},
["Como Si Mesmo"] = {
312489,
},
["[DNT] Mirror Image Spawn + Shader"] = {
312495,
},
["[DNT] Piing Tol'Vir"] = {
312501,
},
["Cara-de-clava Capturado"] = {
312503,
},
["Evocar Ácaro Voraz"] = {
312505,
},
["Conversation Music [DNT]"] = {
312506,
},
["Corrida do Cara-de-clava"] = {
312507,
},
["[DNT] Pheromone Trail Engaged"] = {
312509,
},
["[DNT] Covered in Pheromones"] = {
312510,
},
["Ataque Sônico"] = {
312511,
312512,
312513,
},
["Coberto de Feromônios"] = {
312514,
312579,
312581,
312663,
312664,
312665,
312667,
312668,
312669,
384066,
},
["N'Zoth"] = {
312521,
316763,
},
["Ping - Nit"] = {
312525,
},
["Carne Imbuída"] = {
312532,
312598,
},
["Entalhes Rúnicos"] = {
312533,
312536,
},
["Ânima Voraz"] = {
312535,
312538,
312539,
},
["[DNT] Void Channel Omni"] = {
312540,
},
["[DNT] Void Channel Directed"] = {
312543,
},
["Essência Simbiótica"] = {
312547,
312610,
},
["Algibeira da Caçada"] = {
312549,
312604,
312606,
313068,
313069,
348041,
348042,
357815,
357816,
359122,
},
["Garras Anormais"] = {
312552,
312601,
313012,
},
["Mão Mordida"] = {
312590,
},
["Cachorro Bonzinho"] = {
312592,
},
["Poeira ao Ventobravo"] = {
312593,
},
["Maestria em Visões"] = {
312594,
},
["Ambience (DNT)"] = {
312605,
},
["Evocar Orbe"] = {
312611,
312613,
313025,
1217016,
},
["Energias do Caos"] = {
1245067,
},
["Orbe do Caos Evocado"] = {
312615,
},
["Cancelar Todas as Aplicações de Feromônio"] = {
312618,
},
["No Salão das Feras"] = {
312623,
},
["Poça de Lodo"] = {
312627,
312635,
312636,
},
["Carregar Autômato"] = {
312639,
},
["Inicia o Ato 1, Xavius"] = {
312641,
},
["Enxame Voraz"] = {
443507,
1234826,
1234827,
1250079,
},
["Iniciar Ato 2, Gul'dan"] = {
312651,
},
["[DNT] Ping Slime"] = {
312652,
},
["[DNT] Hungering"] = {
312653,
},
["[DNT] Standing Army"] = {
312656,
},
["[DNT] Emberward Lightbeam"] = {
312659,
},
["Provisões Estígias"] = {
312670,
312671,
312672,
},
["Iniciar Ato 3, Kil'jaeden"] = {
312675,
},
["Entre Viagens (velho, não usar)"] = {
312689,
},
["Cancelar Evocação do Lobo Fantasma"] = {
312704,
},
["Cancelar Evocação do Fauno"] = {
312705,
313384,
313385,
},
["Dissipar Efeito da Ilusão"] = {
312708,
},
["Convocar Enxame Voador"] = {
312710,
},
["Convocar Enxame Voador - Grupo 2"] = {
312711,
},
["[DNT] Ping Captive"] = {
312713,
1223335,
},
["Reverberações Psíquicas"] = {
312721,
},
["Réplica de Conhecimento"] = {
313046,
},
["[DNT] Generic Life Burden Shader"] = {
312726,
},
["[DNT] Create Conversation: Speak to Fotima"] = {
312728,
},
["Discharge (DNT)"] = {
312731,
},
["Iniciar Ato 4, Argus"] = {
312736,
},
["Convite do Mestre"] = {
312740,
},
["Forge Letter [DNT]"] = {
312746,
},
["Chamar Pesadelo"] = {
312747,
},
["Ânima Residual"] = {
312748,
},
["Tirar Fardo"] = {
314342,
321046,
333751,
348559,
},
["Atrair Pesadelo"] = {
312750,
},
["PH Phalynx"] = {
312756,
},
["PH Epic Phalynx"] = {
312758,
},
["[DNT] Kill Credit: Assist Helene"] = {
312760,
},
["Predador Dourado"] = {
312772,
},
["[DNT] Ring Bell Large"] = {
312780,
},
["Cancelar Fingir de Morto"] = {
312781,
448490,
},
["Convergência"] = {
312784,
},
["Vivificação"] = {
312785,
},
["Cosmetic - Levitate Books - Breakable (Venthyr)"] = {
312786,
},
["Segurando Travessa"] = {
312791,
},
["Arremesso de Lodo"] = {
312792,
312819,
312821,
312850,
335244,
335259,
},
["[DNT] Ring Bell Medium"] = {
312797,
},
["[DNT] Ring Bell Small"] = {
312798,
},
["[DNT] Despawn Clones"] = {
312800,
403354,
418822,
},
["[DNT] Maw Teleport"] = {
312801,
312802,
},
["Mandar Míssil!"] = {
312803,
},
["Fragmentação"] = {
336398,
377628,
377634,
401152,
},
["Desconexão de Tirna Vaal"] = {
312812,
},
["Correspondência Aérea"] = {
312817,
},
["[DNT] Eject"] = {
312825,
343542,
},
["[DNT] Mograine Ping"] = {
312829,
},
["Correspondência"] = {
312830,
313111,
},
["[DNT] Chuain Ping"] = {
312834,
},
["Saque Peneirado"] = {
312835,
312837,
312838,
},
["Memórias Anamnésicas"] = {
312840,
312841,
312847,
},
["[DNT] Life Burden Channel"] = {
312846,
},
["Cosmetic - UseStanding Breakable (Anima)"] = {
312848,
},
["Reverberações Concêntricas"] = {
312854,
312856,
312857,
312858,
312860,
},
["Vasculhando Caixa de Correio"] = {
312859,
312881,
},
["[DNT] Generic Life Burden Shader (Large Creatures)"] = {
312861,
},
["Dunmira se Deteriora"] = {
312864,
312865,
},
["Efeito Periódico de Evocar Zangões"] = {
312868,
},
["Evocar Zangões"] = {
312869,
431960,
449072,
458271,
1285810,
},
["[DNT] Out of Combat"] = {
312870,
},
["[DNT] In Combat"] = {
312871,
312938,
},
["Lodo Borbulhante"] = {
312874,
},
["Kill Credit: Portal Summons"] = {
312876,
},
["Dissipar Efeitos"] = {
312877,
},
["Bubbling Sludge - Ping"] = {
312878,
},
["Manter Evocações: Táxi"] = {
312880,
},
["Evocar: Táxi"] = {
312882,
},
["Dedinho Chavoso"] = {
312890,
},
["Trigger Self and Plagueborn Slime"] = {
312892,
},
["[DNT] Observer Base"] = {
312894,
},
["Mestre Artífice"] = {
312896,
},
["Augúrio Volátil"] = {
312897,
312901,
},
["[DNT] Abandon Spell"] = {
312898,
319586,
},
["[DNT] Void Channel Epic"] = {
312903,
},
["[DNT] Send Event: Stop 01"] = {
312904,
},
["[DNT] Send Event: Stop 02"] = {
312905,
},
["[DNT] Send Event: Stop 03"] = {
312906,
},
["Em Andamento"] = {
312907,
1230928,
},
["Mecanismo de Emergência"] = {
312916,
313010,
396112,
396114,
},
["Escoltar Comissário"] = {
312918,
},
["Conversa - Alleria e Arator - Jogador Entra na Catedral"] = {
312921,
},
["Análise de Combate"] = {
312923,
313424,
},
["Gerador de Luz Hiperorgânica"] = {
312924,
313514,
313531,
313535,
317121,
317730,
351978,
351985,
},
["Fake Xavius Credit [DNT]"] = {
312925,
},
["Ato 1, Iniciar!"] = {
312929,
},
["Act 1 ongoing [DNT]"] = {
312935,
},
["Cancel Xavius Exclusion Aura [DNT]"] = {
312937,
},
["Geração de Tentáculo"] = {
312939,
},
["Act 2 ongoing [DNT]"] = {
312943,
},
["Ato 2, Iniciar!"] = {
312945,
},
["Fake Gul'dan Credit [DNT]"] = {
312948,
},
["Cancel Gul'dan Exclusion Aura [DNT]"] = {
312949,
},
["Dom dos Ascendidos"] = {
312953,
},
["Reprimenda Ecoante"] = {
312954,
375912,
375913,
375914,
375915,
375916,
385616,
470669,
470671,
470672,
},
["Revelação dos Perdidos"] = {
312958,
},
["Act 3 ongoing [DNT]"] = {
312959,
},
["Ato 3, Iniciar!"] = {
312960,
},
["Cancel Kil'jaeden Exclusion Aura [DNT]"] = {
312961,
},
["Fake Kil'jaeden Credit [DNT]"] = {
312962,
},
["Um Presente"] = {
312963,
},
["Visgo Absorvente"] = {
312967,
312968,
},
["Ato 4, Iniciar!"] = {
312969,
},
["Act 4 ongoing [DNT]"] = {
312970,
},
["Cancel Argus Exclusion Aura [DNT]"] = {
312972,
},
["Fake Argus Credit [DNT]"] = {
312974,
},
["Alma Extinta"] = {
312975,
},
["Minha Ilha"] = {
312976,
},
["Curvar-se em Agradecimento"] = {
312977,
},
["Curvar-se em Agradecimento!"] = {
312981,
},
["Summon: Mite [DNT]"] = {
312982,
},
["Carroça de Prisioneiros"] = {
312984,
},
["Colar de Dentes"] = {
312985,
312986,
},
["Olho da Mente Recuando"] = {
312989,
},
["[DNT] Add Covenant Ability"] = {
312994,
},
["Interact Forbidden Books [DNT]"] = {
312995,
},
["Pesadelo Instável"] = {
313002,
313003,
313077,
313133,
316035,
},
["[DNT] Grant Covenant Ability"] = {
313006,
},
["Bicada Ígnea"] = {
313014,
},
["Falha Recente"] = {
313015,
},
["Orbe Solar Evocado"] = {
313018,
},
["Evocar Orbe Solar"] = {
313023,
313028,
},
["Mostrar os Dentes"] = {
313026,
},
["Deteriorando"] = {
313032,
313038,
},
["Desaparecimento do Portal do Caos"] = {
313034,
412726,
},
["[DNT] Ritual"] = {
313044,
313969,
382269,
},
["Evocar Prímula"] = {
313047,
313313,
347735,
},
["Manter Evocação: Prímula"] = {
313048,
},
["Brazier Anima Visual [DNT]"] = {
313049,
},
["Esmagar Mundo"] = {
313050,
313051,
},
["Bênção da Fada"] = {
313053,
},
["Local do Acampamento"] = {
313055,
},
["Asas de Fada"] = {
313056,
331325,
},
["Aura - Interromper Terra/Nado"] = {
313057,
},
["Anima Lure: Set World State [DNT]"] = {
313059,
},
["Carregando um Resíduo de Luz"] = {
313064,
},
["Empalamento com Luz"] = {
313065,
},
["Élia Fala"] = {
313070,
},
["Aidê Fala"] = {
313071,
},
["Peji Fala"] = {
313072,
},
["Fala de Quimby"] = {
313073,
},
["Floresca Fala"] = {
313074,
},
["Regêncio Fala"] = {
313075,
},
["Evocar Fura-tutano Rei"] = {
313076,
},
["Manter Módulo"] = {
313078,
},
["Ponto Inicial do Módulo"] = {
313080,
},
["Zone Yell [DNT]"] = {
313083,
},
["Ataque de Enxame"] = {
313084,
313086,
1258042,
1258052,
},
["Carregando Espinho"] = {
313098,
},
["[DNT] Periodic Ping Self"] = {
313099,
313100,
},
["Ampola de Cura"] = {
317821,
},
["Carregar Bandeja de Aspirante com Pequena Pilha de Frutas"] = {
313115,
328847,
},
["[DNT] Carry Crate Dynamic"] = {
313120,
},
["Luta com a Máscara"] = {
313122,
},
["Carregar Lata de Ânima"] = {
313123,
323986,
},
["Controlar Bandeiras do Ponto"] = {
313126,
},
["Mentecapto"] = {
313129,
313935,
},
["Gerar Martelo"] = {
313138,
},
["Chama da Forja"] = {
313140,
313141,
},
["Golpe Cacofônico"] = {
313143,
313144,
313145,
},
["\"Sempre Dá para Melhorar\" - Conversa de Chegada"] = {
313147,
},
["Raios de Cura"] = {
313151,
313152,
},
["Carregar Bandeja de Aspirante com Grampos"] = {
313163,
},
["Desativar Modo Difícil"] = {
313164,
},
["Correr (Substituição da Animação)"] = {
313165,
},
["Fúria Espontânea"] = {
313188,
},
["Conversation: Escort Start [DNT]"] = {
313178,
376645,
},
["[DNT] Skybox"] = {
313179,
328755,
},
["Conversation: Animate Warg [DNT]"] = {
313180,
},
["Conversa de Aceitação \"Olhos em Você\""] = {
313181,
},
["Conversation: View Asylum [DNT]"] = {
313183,
},
["Conversation: Enter Camp [DNT]"] = {
313185,
},
["Em Fase de Emboscada"] = {
313192,
313214,
},
["Cancelar Todas as Auras de Emboscada da Gorja"] = {
313196,
},
["Surto Histérico"] = {
313199,
},
["Rebeldes na Estrada"] = {
313218,
},
["Rebeldes na Estrada - Aceitar Missão"] = {
313219,
},
["[DNT] Clear Buff Bot Buffs"] = {
313221,
},
["Group Warning: Theotar Disappears [DNT]"] = {
313223,
},
["Force Target's Party to Cast Spell Points 0 [DNT]"] = {
313234,
344778,
},
["Cloak Rank [DNT]"] = {
313236,
313237,
313238,
1216620,
1216622,
},
["Imagens da Absolvição"] = {
313239,
},
["Imaginação Sombria"] = {
313247,
315971,
315975,
315976,
315979,
},
["Ride to Covenant Hall [DNT]"] = {
313256,
},
["Instalação do Torso"] = {
313257,
},
["Energizar Terror"] = {
313262,
},
["Perdido num Pesadelo"] = {
313263,
313266,
313268,
},
["Quilboar Sleep (DNT)"] = {
313265,
},
["Carga Plantada"] = {
313289,
329601,
329602,
},
["Ponte Queimada"] = {
313292,
313294,
},
["Evocar Christy"] = {
313295,
313357,
},
["Evocar Sapador"] = {
313297,
313302,
},
["Evocar Mevix"] = {
313298,
313304,
},
["Bombardeio Kyriano"] = {
313299,
323021,
},
["Soco Dissimulado"] = {
313311,
},
["Fulminação de Sapador A"] = {
313314,
},
["Barreira de Repulsão"] = {
313318,
},
["\"Olhos em Você\" - Conversa de Chegada"] = {
313323,
},
["Freed Expedition Member (DNT)"] = {
313324,
325524,
},
["Mente Herdada"] = {
313326,
},
["Coisa do Além - Invisibilidade"] = {
313327,
},
["Zagaia Anímica"] = {
313329,
352116,
},
["Graça do Príncipe Negro"] = {
313330,
},
["Ensinamentos do Bastião"] = {
313335,
326532,
340757,
340835,
341085,
341168,
},
["Golpe do Além"] = {
313336,
},
["Carregar Pedra de Pecado"] = {
313341,
313351,
340629,
},
["Carregar Pedra de Pecado 02"] = {
313346,
},
["Habilidade do Pacto"] = {
313347,
},
["Espreitador do Pergaminho"] = {
313350,
},
["Fulminação do Sapador C"] = {
313354,
},
["Trigger Remove Synch"] = {
313356,
},
["Fulminação do Sapador B"] = {
313358,
},
["Sincronizar"] = {
313360,
},
["FX Test Beam"] = {
313366,
},
["Fulminação do Sapador FINAL"] = {
313371,
},
["Old Wounds (DNT)"] = {
313373,
},
["Flower Path [DNT]"] = {
313374,
},
["Quebrar Destroços"] = {
313375,
},
["Fazer o Juramento"] = {
313376,
335923,
},
["Fazer Juramento"] = {
313378,
},
["Pergaminho Sobrenatural - Aura de Aparecimento"] = {
313390,
},
["Recompensa do Duelista Corrompido"] = {
313412,
},
["Reator AQUI"] = {
313422,
},
["Ping Primrose"] = {
313426,
313546,
313547,
313548,
313772,
},
["Encarar a Verdade - Aura de Cobertura de Verdades Ignoradas"] = {
313427,
},
["Máscara Sem-rosto"] = {
313428,
},
["Kill Credit: Talk to Theotar If Have Guardian [DNT]"] = {
313432,
},
["Force Demon Creator's Party to Cast Conversation [DNT]"] = {
313434,
328616,
348418,
348420,
348422,
},
["Escudo Indomável"] = {
315090,
},
["Setting Stage [DNT]"] = {
313447,
},
["Peso do Mundo"] = {
313449,
},
["Especial Sem Pavio"] = {
313450,
},
["Sincronização"] = {
313452,
},
["Definir Pacto: Kyrianos"] = {
313455,
},
["Montar Palco"] = {
313457,
},
["Retratar Sargeras"] = {
313458,
},
["Carrying Huge Sword [DNT]"] = {
313459,
},
["Máscaras Sem-rosto"] = {
313471,
1233529,
1234356,
},
["BUG - MaintainAura on Debuff - B"] = {
313472,
},
["BUG - MaintainAura on Debuff - A"] = {
313473,
},
["Imunidade à Gelogeada"] = {
313475,
},
["Cassetete Goblínico"] = {
313476,
},
["Cancel: Sargeras Costume [ DNT]"] = {
313479,
},
["[DNT] Parachute Delay"] = {
313481,
400498,
},
["[DNT] Generic - Dark Kyrian Beam Channel on Stalkers"] = {
313485,
},
["Pedra da Gorja Calibrada Usada"] = {
313486,
},
["Void Hivemind Cosmetics"] = {
313488,
},
["[DNT] Unlock Assaults"] = {
313489,
313490,
},
["Poison Hivemind Cosmetics"] = {
313491,
},
["Acerto de Tanque Mítico"] = {
313493,
},
["Ride Gryphon (DNT)"] = {
313495,
313496,
327263,
},
["Esmaaagaaar!"] = {
313497,
},
["[DNT] Stoneshaper Ritual"] = {
313501,
},
["Whisper Test (DNT)"] = {
313502,
},
["Pre-Finale Conversation"] = {
313511,
},
["[DNT] Break"] = {
313513,
315689,
},
["Correntes da Solidão"] = {
313518,
},
["Disparo Rastreador"] = {
313526,
313527,
313528,
317173,
317176,
317387,
},
["Apunhalar o Mundo"] = {
313536,
313538,
},
["Arcane Burst (DNT)"] = {
313541,
},
["Cancel: Huge Sword [ DNT]"] = {
313543,
345711,
},
["Feitiço de Conclusão"] = {
313545,
316667,
},
["Runa Vantus: Ra-den, o Espoliado"] = {
313549,
313550,
},
["Runa Vantus: Il'gynoth, a Corrupção Reencarnada"] = {
313551,
313552,
},
["Runa Vantus: Carapaça de N'Zoth"] = {
313553,
313554,
},
["Runa Vantus: N'Zoth, o Corruptor"] = {
313555,
313556,
},
["Retratar Nathanos"] = {
313557,
},
["Queima de Teldrassil"] = {
313558,
313559,
},
["Ara'lon na Atividade"] = {
313560,
},
["Cancelar Ara'lon na Atividade"] = {
313561,
313563,
},
["Sela Pavorosa"] = {
313565,
},
["Núcleo de Ódio"] = {
313566,
313582,
},
["Visão Penetrante de Corraph"] = {
313567,
313570,
},
["Voo do Dragão"] = {
313571,
},
["Sapatos de Alma Leve"] = {
313572,
313573,
},
["Propósito da Pedra da Gorja Encontrado (Alerta de Raide)"] = {
313574,
},
["Iniciar \"Sob Cada Pedra da Gorja\""] = {
313575,
},
["Saída de Fura-tutano Rei"] = {
313577,
313617,
},
["Resistência Elísia"] = {
313579,
314226,
},
["Zelo do Aspirante"] = {
313580,
314222,
},
["Vento Favorável Efêmero"] = {
313581,
},
["Event Trigger"] = {
313584,
313585,
313586,
},
["Exaurir Escudos"] = {
313587,
},
["Gerar Manifestação"] = {
313588,
313589,
},
["Cancel: Nathanos Costume [ DNT]"] = {
313590,
},
["Equestre Pedestre"] = {
313591,
},
["Gerar Chefe"] = {
313592,
313593,
},
["Poder de Azeroth(R)"] = {
313595,
},
["Prisão Necromântica"] = {
313597,
},
["Missão Oferecida"] = {
313602,
},
["Perdido num Livro"] = {
313603,
},
["Aguilhão Tóxico"] = {
313607,
},
["Sair de Ny'alotha"] = {
313613,
},
["Estouro Regenerativo"] = {
313615,
},
["[DNT] Spire State VFX"] = {
313624,
},
["Necrorritual"] = {
313626,
},
["Psiquê Despedaçada - Aura"] = {
313627,
},
["[DNT] Revendreth Anima Beam"] = {
313635,
328512,
},
["Moldura Agressivamente Rápida Escolhida"] = {
313644,
},
["Esqueleto não Perecível Escolhido"] = {
313645,
},
["Pelego Especializado Escolhido"] = {
313646,
},
["Concentração em Ismini"] = {
313647,
},
["Pelego Indomável Escolhido"] = {
313654,
},
["Pele Magnífica Escolhida"] = {
313655,
},
["Molde Regenerativo Escolhido"] = {
313656,
},
["Absorver Azerita"] = {
313657,
},
["Carne Transcendida Escolhida"] = {
313658,
},
["Devoradora de Almas"] = {
313659,
313661,
},
["Garrick Ping (DNT)"] = {
313664,
},
["Disparo Fragmentado"] = {
313666,
474310,
},
["[DNT] Dark Gateway"] = {
313668,
},
["[DNT] Dissolve In"] = {
313677,
1227552,
},
["Cancel: Horse Head Costume [ DNT]"] = {
313678,
},
["Equino Sublime"] = {
313679,
},
["Alaria Injured (DNT)"] = {
313682,
},
["[DNT] Stop Ping"] = {
313683,
},
["Evocar Estilhaço de Âmbar"] = {
313685,
},
["[DNT] Resume Ping"] = {
313686,
},
["[DNT] Summon: Watcher Emil"] = {
313687,
313758,
},
["[DNT] Despawn Units"] = {
313690,
319786,
358893,
},
["Palma de Tentáculo da Anulação"] = {
313691,
},
["Alma Duradoura Escolhida"] = {
313693,
},
["Alma Ambiciosa Escolhida"] = {
313694,
},
["Escolher Abom Construída"] = {
313695,
},
["Pilar de Arenito"] = {
313699,
},
["Esmagamento de Arenito"] = {
313702,
},
["Alma Incomum Escolhida"] = {
313705,
},
["Kill Monitor"] = {
313706,
},
["Stage Hand Magic [DNT]"] = {
313709,
},
["Sair de Thanator"] = {
313711,
324063,
329266,
330346,
342838,
},
["Luta com \"Anduin\""] = {
313713,
},
["Summon: Anduin [ DNT]"] = {
313714,
},
["Sem Minas"] = {
313717,
},
["Armadura Pessoal X-52: Sobrecarga"] = {
313719,
},
["Chamar Terror do Pesadelo"] = {
313721,
},
["Sombras Rodopiantes"] = {
313723,
},
["Summon Sinstone [DNT]"] = {
313724,
},
["One Time Alliance Faction Swap Cleanup"] = {
313727,
},
["Devastação Abissal"] = {
313737,
313738,
313739,
313740,
313741,
313742,
},
["[DNT] Dummy"] = {
313745,
413932,
463475,
474677,
1222217,
1223547,
1223548,
1223580,
1233919,
1241049,
1242839,
1256678,
1264031,
},
["Baluarte dos Heróis"] = {
313749,
},
["Arremessar Arenito"] = {
313752,
313754,
},
["Atirar Comissários"] = {
313757,
313769,
},
["Event - Player Starts Over"] = {
313761,
313780,
},
["Legado do Clarividente"] = {
313766,
},
["Mekkaclonador"] = {
313767,
},
["Força do Ferreiro"] = {
313770,
},
["Saurfang from pre-7.0 Should not be visible phase update"] = {
313771,
},
["Trocando"] = {
313774,
},
["Clear Skies (DNT)"] = {
313775,
},
["Punhos do Delírio"] = {
313794,
},
["Sanções severas"] = {
313790,
339927,
},
["Flipo 1"] = {
313791,
},
["Flipo 2"] = {
313792,
},
["[DNT] Cloned LT"] = {
313796,
},
["Cifra do Matador"] = {
313817,
},
["Dádiva do Matador"] = {
313818,
},
["Lição do Matador"] = {
313819,
},
["Invocação do Matador"] = {
313820,
},
["Mito do Matador"] = {
313822,
},
["Ultimato do Matador"] = {
313823,
},
["Cifra do Arquidruida"] = {
313824,
},
["Dádiva do Arquidruida"] = {
313825,
},
["Lição do Arquidruida"] = {
313826,
},
["Invocação do Arquidruida"] = {
313827,
},
["Legado do Arquidruida"] = {
313828,
},
["Mito do Arquidruida"] = {
313829,
},
["Ultimato do Arquidruida"] = {
313831,
},
["Cifra da Umbralâmina"] = {
313832,
},
["Dádiva do Umbralâmina"] = {
313833,
},
["Lição do Umbralâmina"] = {
313834,
},
["Invocação do Umbralâmina"] = {
313835,
},
["Mito do Umbralâmina"] = {
313837,
},
["Ultimato do Umbralâmina"] = {
313838,
},
["Cifra do Grão-lorde"] = {
313839,
},
["Dádiva do Grão-lorde"] = {
313840,
},
["Lição do Grão-lorde"] = {
313841,
},
["Invocação do Grão-lorde"] = {
313842,
},
["Mito do Grão-lorde"] = {
313844,
},
["Ultimato do Grão-lorde"] = {
313845,
},
["Cifra do Senhor da Morte"] = {
313846,
},
["Dádiva do Senhor da Morte"] = {
313847,
},
["Lição do Senhor da Morte"] = {
313848,
},
["Invocação do Senhor da Morte"] = {
313849,
},
["Mito do Senhor da Morte"] = {
313851,
},
["Ultimato do Senhor da Morte"] = {
313852,
},
["Cifra do Senhor da Batalha"] = {
313853,
},
["Dádiva do Senhor da Batalha"] = {
313854,
},
["Lição do Senhor da Batalha"] = {
313855,
},
["Invocação do Senhor da Batalha"] = {
313856,
},
["Mito do Senhor da Batalha"] = {
313858,
},
["Ultimato do Senhor da Batalha"] = {
313859,
},
["Cifra do Grão-mestre"] = {
313860,
},
["Dádiva do Grão-mestre"] = {
313861,
},
["Lição do Grão-mestre"] = {
313862,
},
["Invocação do Grão-mestre"] = {
313863,
},
["Legado do Grão-mestre"] = {
313864,
},
["Mito do Grão-mestre"] = {
313865,
},
["Ultimato do Grão-mestre"] = {
313866,
},
["Cifra do Arquimago"] = {
313867,
},
["Dádiva do Arquimago"] = {
313868,
},
["Lição do Arquimago"] = {
313869,
},
["Invocação do Arquimago"] = {
313870,
},
["Legado do Arquimago"] = {
313871,
},
["Mito do Arquimago"] = {
313872,
},
["Ultimato do Arquimago"] = {
313873,
},
["Cifra do Senhor do Éter"] = {
313874,
},
["Dádiva do Senhor do Éter"] = {
313875,
},
["Lição do Senhora do Éter"] = {
313876,
},
["Invocação do Senhor do Éter"] = {
313877,
},
["Legado do Senhor do Éter"] = {
313878,
},
["Mito do Senhor do Éter"] = {
313879,
},
["Ultimato do Senhor do Éter"] = {
313880,
},
["Cifra do Mestre da Caça"] = {
313881,
},
["Dádiva do Mestre da Caça"] = {
313882,
},
["Lição do Mestre da Caça"] = {
313883,
},
["Invocação do Mestre da Caça"] = {
313884,
},
["Legado do Mestre da Caça"] = {
313885,
},
["Mito do Mestre da Caça"] = {
313886,
},
["Ultimato do Mestre da Caça"] = {
313887,
},
["Cifra do Sumo Sacerdote"] = {
313888,
},
["Dádiva do Sumo Sacerdote"] = {
313889,
},
["Lição do Sumo Sacerdote"] = {
313890,
},
["Invocação do Sumo Sacerdote"] = {
313891,
},
["Mito do Sumo Sacerdote"] = {
313893,
},
["Ultimato do Sumo Sacerdote"] = {
313894,
},
["Olho Triplamente Calcinado"] = {
313900,
},
["Cronograma do Executor"] = {
313902,
},
["Transmogrificado"] = {
313904,
313906,
313907,
313908,
313909,
313911,
313913,
313914,
313915,
},
["[DNT] Spire Destroyed"] = {
313910,
},
["[DNT] Goliath Vehicle"] = {
313912,
320084,
338720,
338721,
},
["Inquirição"] = {
313916,
},
["[DNT] Ny'alothan Rift VFX"] = {
313924,
},
["Acender a Fagulha"] = {
313925,
},
["Ataque Direcionado"] = {
313926,
320854,
},
["Ataque Onidirecional"] = {
313927,
},
["Feixe de Ânima"] = {
315801,
324587,
473467,
},
["Esmagamento"] = {
313938,
},
["Cajado Necrótico"] = {
313944,
},
["Portal de Ny'alotha"] = {
313949,
315071,
315080,
315214,
323391,
326057,
},
["Totem do Chefe Ancestral"] = {
313952,
},
["Zangão Instável"] = {
313953,
},
["Misturando Poções da Poça"] = {
313954,
},
["Essência Etérea"] = {
313961,
},
["Maré Turbulenta"] = {
313962,
},
["Detector de Almas"] = {
313965,
},
["Mordida Circular"] = {
313966,
},
["Ny'alotha"] = {
313975,
314778,
314860,
314886,
314910,
314925,
314954,
315126,
315796,
315964,
317819,
317827,
317855,
317856,
317858,
318568,
320347,
320612,
},
["Maldição do Caos"] = {
313977,
},
["Talho Devastador"] = {
313980,
},
["Niya na Atividade"] = {
313983,
},
["Cancelar Niya na Atividade"] = {
313984,
313987,
},
["Cavalgar Sombra Sinistra"] = {
313986,
346268,
},
["Crypt Trap [DNT]"] = {
313990,
313992,
313995,
},
["Reverence Credit"] = {
313993,
},
["Clear - Mixing Pool Potions"] = {
313997,
},
["Maintain Summon: Kael'thas [DNT]"] = {
313998,
314417,
314420,
314423,
314425,
315473,
333189,
},
["Orientando Kael'thas Andassol"] = {
313999,
314419,
314421,
314422,
314424,
315475,
333190,
},
["Iniciar \"Tente Não Explodir\""] = {
314001,
},
["Siege Engine Area trigger Aura [ DNT]"] = {
314005,
},
["Siege Engine Area trigger Aura Cancel [ DNT]"] = {
314006,
},
["Order Kael'thas [DNT]"] = {
314010,
314029,
314038,
},
["Summon Jrokgar (DNT)"] = {
314012,
},
["Aplicações da Pedra da Gorja"] = {
314014,
},
["Esvaziar Aplicações da Pedra da Gorja"] = {
314016,
},
["Ride Jrokgar (DNT)"] = {
314017,
},
["Encher Aplicações da Pedra da Gorja"] = {
314019,
},
["Drenando"] = {
314021,
325737,
326971,
326975,
333584,
339469,
346490,
392250,
392254,
399312,
409907,
409908,
416111,
469376,
1231833,
1244330,
},
["Sacrificando Ânima"] = {
314023,
314030,
314039,
},
["Disparado!"] = {
314024,
383954,
441275,
463860,
},
["[DNT] Completion Effect"] = {
314027,
},
["Nariz da Sorte"] = {
314037,
},
["Manifesto da Loucura: Capítulo Dois"] = {
314040,
},
["Ping Threat List [DNT]"] = {
314049,
314821,
315575,
},
["Ping Simona [DNT]"] = {
314052,
},
["Cancel Everything On Abandon [DNT]"] = {
314056,
},
["PvP Rune Berserking Visual"] = {
314057,
},
["Anima Interrupt - With Knockdown [DNT]"] = {
314060,
},
["[DNT] Challenge Aspirant 03"] = {
314061,
},
["Send Event [DNT]"] = {
314062,
319187,
333528,
333615,
356132,
357486,
365978,
371881,
374526,
375220,
376604,
383043,
387430,
390874,
398093,
398094,
398095,
398097,
398112,
400083,
400084,
400316,
400318,
401226,
408532,
410278,
410308,
410309,
419201,
425842,
429941,
439337,
439463,
449359,
453063,
453092,
453095,
453097,
453102,
458608,
459083,
459561,
1224471,
1224586,
1236508,
1236827,
1238061,
1238062,
1249124,
1253832,
1255659,
1277937,
1277958,
1277959,
1277960,
1277961,
1277962,
1277963,
1284776,
},
["Ping Simona: Despawn [DNT]"] = {
314063,
},
["Reverse Cast: Trapped Soul [DNT]"] = {
314064,
},
["Tradição dos Gnomecânicos"] = {
314068,
},
["Tradição dos Vulperas"] = {
314069,
},
["Coágulo Gosmento"] = {
314071,
314073,
},
["Transferência de Ânima"] = {
314076,
},
["Empestear a Terra"] = {
314082,
},
["Bandeira de Desmonte"] = {
314155,
},
["Chute da Noite sem Luar"] = {
314083,
},
["Conhecimento de Nomes"] = {
314084,
314086,
},
["Enriquecido"] = {
314087,
},
["Sino da Recordação"] = {
314089,
315989,
315990,
},
["Peças Úteis"] = {
314090,
314091,
314093,
314096,
},
["Do Not Offer Q03c [DNT]"] = {
314095,
},
["Florete do Destemor"] = {
314099,
314101,
},
["Partes Inúteis"] = {
314100,
},
["Sprint - No Visual"] = {
314103,
},
["Lâminas Encharcadas de Peçonha"] = {
314106,
},
["Transição de Fase da Mente"] = {
314108,
},
["Foco do Caos Potencializado"] = {
314109,
},
["Foco do Caos Medonho"] = {
314110,
},
["Trocado"] = {
314112,
},
["Voo da Acusadora para a Estátua"] = {
314114,
},
["Orbes de Insanidade"] = {
314122,
314138,
},
["[DNT] Create Turtles"] = {
314124,
402785,
},
["Achievement Trigger Horde"] = {
314126,
},
["Achievement Trigger Alliance"] = {
314127,
},
["Mind Phase Skybox"] = {
314128,
},
["Ping Self - Prison Break [DNT]"] = {
314131,
},
["Ogre Credit (DNT)"] = {
314136,
},
["AOE Kill Credit: Prisoner Released [DNT]"] = {
314137,
},
["Cancel: Be Reverence Auras [ DNT]"] = {
314140,
},
["Cancel: Anduin Auras [ DNT]"] = {
314141,
},
["Esfregando Chão (c/ Escova e Bolhas)"] = {
314143,
},
["\"Try Not to Explode\" - Full Conversation"] = {
314145,
},
["Cuidados com o Cavalo"] = {
314148,
},
["Lança Penetrante"] = {
314153,
314158,
314160,
},
["Arma Imbuída em Caos"] = {
1281517,
1281760,
},
["Gatilho de Área da Mina Antissabotagem"] = {
314157,
},
["[DNT] Teleport to Under Archivam"] = {
314159,
},
["Pó de Lótus-da-morte"] = {
314163,
},
["Evocar Desmontador"] = {
314164,
},
["Gatilho de Área da Mina de Bônus"] = {
314166,
},
["Caldeirão"] = {
314167,
},
["Espelho Amaldiçoado!"] = {
314168,
314169,
315219,
315220,
},
["Marcar Desmonte"] = {
314170,
},
["[DNT] Cover"] = {
314171,
422025,
431397,
434748,
462295,
1241897,
1260048,
1282093,
1282122,
1282126,
1282154,
1282834,
1288591,
1289648,
1306717,
1306718,
},
["Pedra da Gorja Ara'lon"] = {
314172,
},
["Pedra da Gorja Niya"] = {
314173,
},
["Cancelar Pedra da Gorja Ara'lon"] = {
314174,
314175,
},
["Cancelar Pedra da Gorja Niya"] = {
314176,
314177,
},
["Açoite do Pecado"] = {
314182,
},
["Muralha do Pecado"] = {
314183,
343842,
344825,
},
["Carregando a Pedra de Pecado"] = {
314185,
},
["Evocar Desmantelador"] = {
314200,
320021,
},
["Heal Wounds Credit"] = {
314201,
},
["Baluarte Recíproco"] = {
314203,
},
["Cosmetic - Work With Hammer (Dredger)"] = {
314207,
},
["Desmontar Constructo"] = {
314208,
},
["Cosmetic - Open Jar (Dredger)"] = {
314209,
},
["Cosmetic - Carrying Crate (Dredger)"] = {
314211,
},
["Desaparecimento de Objeto do Ritual"] = {
314212,
},
["Cosmetic - Holding Platter (Dredger)"] = {
314213,
},
["Brilho do Diamante"] = {
314214,
},
["Vínculo de Manapuff: Abismo Rocha Negra"] = {
314215,
},
["Missile: Send Event 1 [DNT]"] = {
314220,
},
["Send Event - Small Manifestation 1 [DNT]"] = {
314221,
},
["Prop Tentacle [DNT]"] = {
314223,
},
["Solas Fulgorígneas"] = {
314225,
},
["Pressa do Ascendente"] = {
314227,
},
["Sino do Meditador Ancestral"] = {
314228,
},
["Ode à Humildade"] = {
314229,
},
["Olhos do Infindável"] = {
314230,
},
["Grilhão Reforçado"] = {
314231,
},
["Elmo Negro de Nuren"] = {
314232,
314691,
},
["Cilício Forjado em Ódio"] = {
314233,
},
["Gargantilha Infernal Perversa"] = {
314234,
314702,
},
["Corrente do Opressor"] = {
314235,
},
["Mangual de Mercur"] = {
314236,
},
["Máscara do Dominador Alado"] = {
314237,
314725,
},
["Marca da Morte Abrasadora"] = {
314238,
},
["Garra do Devorador de Almas"] = {
314239,
},
["Cinzas d'Alma Sacrificais"] = {
314240,
314732,
},
["Trapos Abrasivos de Thanator"] = {
314241,
},
["Fio da Morte"] = {
314242,
},
["Aspecto de Almamorta"] = {
314243,
},
["Quartzita Endurecida pelo Inferno"] = {
314244,
},
["Supermira das Almas"] = {
314245,
},
["Atiradeira do Oculto"] = {
314246,
335537,
335541,
},
["Pacto dos Espreita-almas"] = {
314247,
356263,
},
["Topázio com Marcas de Ânima"] = {
314248,
},
["Pergaminho do Meditador Arcano"] = {
314249,
},
["Badulaque Alado"] = {
314250,
},
["Palavras Há Muito Proibidas"] = {
314251,
},
["Assertividade de Urael"] = {
314252,
},
["Prece do Teurgo"] = {
314253,
},
["Sopro do Refúgio"] = {
314254,
},
["Óleo para Armas Manchado de Ânima"] = {
314255,
},
["Sapatilhas Enegrecidas pela Gorja"] = {
314256,
},
["Armadura de Ordem Esquecida"] = {
314257,
},
["Báculo do Equilíbrio"] = {
314258,
},
["Brasas do Carrilhão"] = {
314260,
},
["Cinto do Vingador Górjuro"] = {
314262,
},
["Badalo Descomunal"] = {
314264,
},
["Pedra da Fé"] = {
314266,
327370,
},
["Voto Profundo"] = {
314267,
327469,
},
["Segundo Coro"] = {
314268,
327468,
},
["Marca da Fé Cegante"] = {
314269,
},
["Prece Atendida"] = {
314270,
},
["Mortalha Enegrecida"] = {
314271,
},
["Anel Trapaceiro Elísio"] = {
314272,
},
["Punho do Levegume"] = {
314273,
},
["Sinete Estridente"] = {
314274,
},
["Pluma Pungente"] = {
314275,
},
["Barganha do Solfa-sombras"] = {
314276,
},
["Corda de Harpa Afiada"] = {
314277,
},
["Munhequeiras do Zelo Selvagem"] = {
314278,
},
["Generosidade do Vidente Alado"] = {
314279,
333264,
},
["Espírito Imponderável"] = {
314280,
},
["Fragmento do Vento Vesperal"] = {
314281,
333262,
},
["Broche do Espírito do Vale"] = {
314282,
},
["Véspera Diamantina"] = {
314283,
333261,
},
["Tomo da Tomada"] = {
314284,
},
["Coletor do Dízimo"] = {
314285,
},
["Estilhaço de Slath'gerrar"] = {
314286,
},
["Palavra Encalacrante"] = {
314287,
},
["Detritos da Alma Definhante"] = {
314288,
332873,
332876,
356255,
356641,
360953,
},
["Cinzas e Ânima"] = {
314289,
},
["Elmo Bélico Kyriano"] = {
314290,
},
["Ombreiras Elísias"] = {
314291,
},
["Sinete do Perfurapedra"] = {
314292,
},
["Prolegômeno Ancestral"] = {
314293,
},
["Voto Entalhado na Alma"] = {
314294,
},
["Pontas de Lança da Eternidade"] = {
314295,
314654,
},
["Pegar Espécime"] = {
314302,
},
["Carregando um Espécime"] = {
314303,
315035,
315036,
},
["Evocar Zanguarda"] = {
314307,
},
["Rompe-espírito"] = {
314308,
1250992,
1251023,
1251024,
1253767,
},
["Cancel Hivemind Area Triggers on Tek'ris"] = {
314313,
},
["Cancel Hivemind Area Triggers on Ka'zir"] = {
314314,
},
["Horde Achievement Trigger Spell"] = {
314318,
},
["Alliance Achievement Trigger Spell"] = {
314319,
},
["Investigação da Pedra da Gorja"] = {
314320,
321825,
321835,
},
["Despedaçar Carapaça"] = {
314322,
},
["Golpear o Chão"] = {
314326,
},
["Send Event - Small Manifestation 2 [DNT]"] = {
314327,
},
["Missile: Send Event 2 [DNT]"] = {
314328,
},
["Enxame Sibilante"] = {
314331,
314335,
443982,
449610,
},
["Missile: Send Event 3 [DNT]"] = {
314334,
},
["Send Event - Big Manifestation  [DNT]"] = {
314336,
},
["Aura de Conquista de Drest'agath"] = {
314338,
},
["Manifestação Selvagem"] = {
314339,
},
["Erupção Torpe"] = {
330614,
},
["Gravitas"] = {
314341,
},
["Anima Destruction - With Explosion [DNT]"] = {
314343,
},
["Engasgo Nóxio"] = {
314347,
},
["Construção de Espírito"] = {
314350,
},
["Iniciar Eventos da Pedra da Gorja"] = {
314352,
},
["Iniciar Aplicações da Pedra da Gorja"] = {
314353,
},
["Quebrar Conexão"] = {
314355,
},
["Reproduzir RTC: [PPV] Vinheta da Paragona da Pureza"] = {
314358,
},
["Liturgia Blasfema"] = {
314367,
314369,
},
["Reduzir Energia"] = {
314368,
314391,
},
["Localizar Lich"] = {
314370,
},
["Aumentar Energia"] = {
314376,
314388,
},
["Silenciar as Massas"] = {
314377,
314380,
314381,
314382,
},
["Pedra de Pecado de Kael'thas"] = {
314379,
},
["[DNT] Cleanup"] = {
314389,
350678,
430651,
430886,
431323,
433545,
433692,
469181,
},
["Massa Instável"] = {
314398,
351626,
351629,
351630,
},
["[DNT] Summon Malicious Growth"] = {
314402,
},
["Mortalha de Fumaça Removida"] = {
314404,
},
["Final, Iniciar!"] = {
314408,
321125,
},
["Azshara ongoing [DNT]"] = {
314409,
},
["Ato 5, Iniciar!"] = {
314410,
},
["Dúvida Persistente"] = {
322816,
},
["Iniciar Ato 6, N'Zoth"] = {
314412,
},
["N'Zoth Ongoing [DNT]"] = {
314415,
},
["Ruptura Volátil"] = {
314426,
},
["Aumento de Tartaruga"] = {
314427,
},
["Redução de Tartaruga"] = {
314428,
},
["Fonte Sanguínea"] = {
314433,
314443,
},
["Seletor de Feitiço de Shek'zara"] = {
314434,
},
["Aumento de Galganuvens"] = {
314435,
},
["Redução de Galganuvens"] = {
314436,
},
["Aumento de Vulpin"] = {
314438,
},
["Evocar Ara'lon"] = {
314439,
314441,
},
["Redução de Vulpin"] = {
314440,
},
["Aumento de Larião"] = {
314444,
},
["Começar Evocação de Árvores Caídas"] = {
314445,
},
["Redução de Larião"] = {
314446,
},
["Evocar Niya"] = {
314447,
314448,
},
["Terrapin Visual"] = {
314453,
},
["Estocada Espancadora"] = {
314454,
},
["Fase em Convergência"] = {
314456,
},
["[INTERNAL, DNT] Encounter Cleanup"] = {
314468,
},
["Terror Cascateante"] = {
314477,
},
["Golpe de Ânima"] = {
314479,
323341,
},
["Cancel Azshara Exclusion Aura [DNT]"] = {
314480,
},
["Fake Azshara Credit [DNT]"] = {
314482,
},
["Convocar Terror Noturno"] = {
314484,
},
["Tank Joins (DNT)"] = {
314485,
},
["Fake N'Zoth Credit [DNT]"] = {
314490,
},
["[DNT] Fearbreaker"] = {
314495,
},
["8.3 N'Zoth Threats - World Boss - Bonus Roll Prompt - Mogu"] = {
314500,
314501,
},
["Cancelar Evocação de Ara'lon"] = {
314505,
314506,
},
["8.3 N'Zoth Threats - World Boss - Bonus Roll Prompt - Grand Empress"] = {
314507,
314512,
},
["8.3 N'Zoth Threats - World Boss - Bonus Roll Prompt - Sun King"] = {
314508,
314513,
},
["8.3 N'Zoth Threats - World Boss - Bonus Roll Prompt - Aqir"] = {
314509,
314514,
},
["Cancelar Evocação de Niya"] = {
314510,
314511,
},
["[DNT] Scene"] = {
314515,
314548,
314712,
314788,
314830,
314832,
315114,
315115,
315159,
319354,
319355,
339134,
416814,
434471,
470916,
1223646,
1223953,
1233374,
1248174,
},
["Caminhada Caótica"] = {
315344,
},
["N'Zoth Defeated [DNT]"] = {
314523,
},
["Tasty Bone Location Ping location"] = {
314525,
},
["Onda de Tremor"] = {
314527,
},
["Carrying Suspicious Crate [DNT]"] = {
314528,
},
["Drop Crate [DNT]"] = {
314529,
},
["Leave (DNT)"] = {
314532,
1236773,
},
["MOP - Floresta de Jade - Batida"] = {
314534,
},
["Summon Crate [DNT]"] = {
314535,
},
["MOP: Introdução da Horda"] = {
314537,
},
["MOP: Introdução da Aliança"] = {
314538,
},
["MOP - Barco de Tartaruga - Explosão"] = {
314539,
},
["[DNT] Summon Ravenous Fleshfiend"] = {
314541,
},
["MOP - Estátua de Jade - Destruição"] = {
314542,
},
["MOP - Passeio de Balão - Replay"] = {
314543,
},
["MOP - Pouso da Nave da Aliança - Replay"] = {
314544,
},
["MOP - Pouso da Nave da Horda - Replay"] = {
314545,
},
["Confronto na Sala do Trono de Lordaeron - Aliança"] = {
314547,
},
["Confronto na Sala do Trono de Lordaeron - Horda"] = {
314549,
},
["O Cerco de Lordaeron: Virada da Maré"] = {
314550,
},
["Chegada a Zandalar - Horda"] = {
314551,
},
["Acordo de Rastakhan com Bwonsamdi"] = {
314552,
},
["Cão Come Vermes"] = {
314553,
},
["Chegada a Kul Tiraz"] = {
314554,
},
["Evocar Acusadora"] = {
314555,
314638,
358160,
},
["Reino do Tormento"] = {
314556,
},
["Terror da Costa Negra"] = {
314557,
},
["Um Reencontro Inesperado"] = {
314560,
},
["Introdução de Ascensão de Azshara - Aliança"] = {
314562,
},
["Introdução de Ascensão de Azshara - Horda"] = {
314563,
},
["Final do Palácio Eterno de Azshara"] = {
314564,
},
["Priest Join (DNT)"] = {
314567,
},
["DPS 1 Joins (DNT)"] = {
314570,
},
["DPS 2 Joins (DNT)"] = {
314571,
},
["Dog Ping Sinew Chewers"] = {
314580,
},
["Nexus Sombrio"] = {
314581,
},
["[DNT] Summon Mindrend Tentacle"] = {
314588,
},
["Send Event: Fly Away [DNT]"] = {
314595,
},
["Desaparecimento de Kael'thas"] = {
314596,
},
["Blocker: No Kael'thas Aura"] = {
314603,
},
["Garras Aniquilantes"] = {
314618,
316598,
455543,
},
["Ritual do Caos Ny'alothano"] = {
314624,
314626,
314627,
},
["Definir Vida (Aleatória 1%-5%)"] = {
314629,
},
["[DNT] Whispers of N'Zoth"] = {
314639,
},
["Deixar Acusadora"] = {
314640,
},
["Encruzilhada"] = {
314642,
},
["Ride the Carriage [DNT]"] = {
314651,
},
["Visible Ride Aura TBD Seat 7"] = {
314652,
347762,
},
["Visible Ride Aura TBD Seat 8"] = {
314653,
347763,
},
["Areias Convulsivas"] = {
314659,
},
["Carriage Interact [DNT]"] = {
314661,
},
["Summon Manifestations 1 [DNT]"] = {
314666,
314672,
314673,
},
["Centelha de Força Resoluta"] = {
314678,
314679,
},
["Necrotic Weather Effect (DNT)"] = {
314675,
},
["Ping Guardians: Kael'thas Hop On Carriage [DNT]"] = {
314677,
},
["Evocar Fera do Bastião"] = {
314683,
},
["Sopro do Espírito Sempiterno"] = {
314685,
314686,
},
["Desbloquear Console Arcade"] = {
314688,
314692,
},
["[DNT] Eternal Forge Located"] = {
314690,
},
["Puriana Fermentada"] = {
314693,
},
["Healbot AI Mk I"] = {
314694,
314695,
},
["RP Scene Convo"] = {
314697,
315190,
315196,
315199,
315201,
315247,
315250,
315405,
315406,
315407,
315426,
315428,
315429,
315431,
315452,
315485,
315490,
315492,
315522,
315650,
315651,
317951,
317979,
317983,
332453,
332483,
332486,
332490,
332502,
},
["Espinhos-navalha"] = {
314698,
314727,
316679,
316680,
},
["[DNT] Kyrian FX 01"] = {
314700,
},
["[DNT] Kyrian FX 02"] = {
314704,
},
["Teleporte de Zanesh"] = {
314707,
},
["Luz do Sol Concentrada"] = {
314719,
},
["Aumento de Quantidade de Frutas"] = {
314710,
},
["[DNT] Kyrian FX 03"] = {
314738,
},
["[DNT] Kyrian Missile - Base to Chest"] = {
314739,
},
["\"Bem no coração\" Abandonada"] = {
314740,
},
["Revelar Sifão"] = {
314741,
314747,
314753,
},
["Reproduzir RTC: Árvore Caída Enxameada"] = {
314743,
314744,
},
["[DNT] FlyFly"] = {
314746,
},
["Lata de Ânima"] = {
314749,
314783,
323931,
},
["[DNT] Anima Beam"] = {
314750,
},
["[DNT] Empowered Area Aura (0.5 Scale)"] = {
314751,
},
["Banhar-se"] = {
314756,
},
["Na Área da Missão"] = {
314757,
343949,
369377,
},
["Cosmetic Dust Base"] = {
314760,
},
["Cuspir Baú"] = {
314762,
},
["Bomba de Fada"] = {
314765,
335706,
},
["Orientação de Theotar"] = {
314767,
314768,
332321,
},
["Dádiva da Lady Lunamora"] = {
314772,
332435,
335686,
335914,
335916,
344131,
},
["Cancelar Asas de Fada"] = {
314773,
335494,
335716,
335717,
},
["Kill Credit: Normal Interact"] = {
314775,
},
["Kill Credit: Small Interact"] = {
314776,
},
["Enviar Ping à Rastreadora Samara"] = {
314779,
314780,
},
["Segurar Tocha Assustadora"] = {
314786,
333397,
},
["Poder Cambiante"] = {
337435,
},
["Espelhos do Tormento"] = {
337048,
},
["Ativar Braseiro Guard'almas"] = {
314799,
},
["Errante Infestado"] = {
314800,
},
["Ar Rarefeito"] = {
314805,
314919,
},
["Segurando a Tocha de Guard'almas"] = {
314809,
},
["[DNT] Enable Threat Zones"] = {
314811,
344134,
},
["Arco do Abalo Anímico"] = {
314814,
314815,
},
["[DNT] Red Anima State"] = {
314818,
},
["Ping Lady Dana'triss [DNT]"] = {
314822,
},
["Ataque Extra"] = {
314827,
},
["Especialista em Armas de Duas Mãos"] = {
314829,
},
["[DNT] Zone Ambience"] = {
314831,
},
["Bombardeio Concluído"] = {
314833,
335712,
350255,
366460,
399676,
400501,
},
["Cosmetic Orb Channel"] = {
314837,
},
["Provocação de Krator Gol"] = {
314839,
},
["Carregar Necrocristal"] = {
314841,
},
["Fingir de Morto Permanente (Atordoar, Não Rastreável, Imune, WADead04)"] = {
314842,
},
["Arco Estilhaçalma"] = {
314845,
314848,
},
["Absolvição Anímica"] = {
314849,
},
["Colisão-relâmpago de Sombras"] = {
314855,
},
["Presas Manchadas de Caos"] = {
314861,
},
["Torrente Venenosa"] = {
314876,
},
["Portal para Loucura"] = {
314877,
},
["Estrebuchando"] = {
314878,
},
["Onda de Histeria"] = {
314880,
},
["Anima-bound Wraps - Turn-in"] = {
314888,
},
["Tentáculo Irruptivo"] = {
314894,
314895,
314896,
314897,
315578,
315579,
315580,
315582,
315600,
315601,
},
["Viséctus"] = {
314898,
331833,
},
["Cosmetic - Goo Puddle"] = {
314899,
},
["Covil da Matriarca Gorm Localizado"] = {
314900,
},
["Expressão de Caverna da Matriarca 1"] = {
314901,
314902,
},
["Surto de Alma"] = {
314912,
348134,
},
["Summon Manifestations 2 [DNT]"] = {
314913,
314914,
314915,
},
["Summon Manifestations 3 [DNT]"] = {
314918,
},
["Halo Fragmentado"] = {
314920,
314922,
314930,
},
["Forma de Águia"] = {
314921,
},
["Drenar Núcleo de Ânima"] = {
314923,
},
["Buzzer Beater Achievement Tester"] = {
314928,
},
["Olho do Carcereiro: Surto de Alma"] = {
314932,
},
["Sentinela Necrótica"] = {
314934,
},
["Sintonizando Coração"] = {
315005,
315007,
},
["Botão da Área da Runa 1"] = {
314941,
},
["\"Restless Dreamer\" First Conversation"] = {
314945,
},
["Tudo Conversado"] = {
314946,
},
["Test Summon Void Orb"] = {
314947,
},
["Dome Cosmetic"] = {
314948,
315089,
},
["Olho do Carcereiro: Caçado"] = {
314949,
},
["Fog FX"] = {
314950,
},
["[DNT] LT Ghost VFX"] = {
314951,
},
["Barbatana-do-caos Assada"] = {
314959,
},
["K'Bab"] = {
314960,
},
["Delícia Dúbia"] = {
314961,
},
["Goulash Tenebroso"] = {
314962,
},
["Triscadente Grelhado"] = {
314963,
},
["Cancel and Cleanup Quest 01 [DNT]"] = {
314964,
},
["Cancel and Cleanup Quest 04 [DNT]"] = {
314965,
},
["Scene 1A - Jealousy [DNT]"] = {
314968,
},
["Scene 1B - Arrogance [DNT]"] = {
314971,
},
["Scene 1C - Greed [DNT]"] = {
314972,
},
["Scene 2A - Lich King [DNT]"] = {
314976,
},
["Scene 2B - Void Lords [DNT]"] = {
314977,
},
["Scene 2C - Burning Legion [DNT]"] = {
314978,
},
["Scene 3 - All of Them [DNT]"] = {
314979,
},
["Start Inquisition [DNT]"] = {
314981,
},
["Force Cast: Determine Which Step I'm On [DNT]"] = {
314982,
},
["Send Event: Sins 1 [DNT]"] = {
314983,
},
["Send Event: Sins 2 [DNT]"] = {
314984,
},
["Send Event: Sins 3 [DNT]"] = {
314985,
},
["Retratar Xavius"] = {
314989,
344486,
},
["Cleanup NPCs"] = {
314990,
},
["Retratar Illidan"] = {
314991,
},
["Coletar Mana"] = {
314997,
315204,
315236,
},
["Cinzel Sombrio"] = {
1260707,
},
["Marcador de Runas"] = {
315001,
},
["Botão da Área da Runa 2"] = {
315004,
},
["Botão da Área da Runa 3"] = {
315006,
},
["\"A Sonhadora Incansável\" Abandonada"] = {
315008,
},
["\"A Sonhadora Incansável\" Concluída"] = {
315009,
},
["Missile: Expelled Anima (Kael'thas Visions) [DNT]"] = {
315015,
},
["Visuais de Portal se Fechando"] = {
315017,
},
["Rastreador Sentinela"] = {
315020,
},
["Missile: Absorb Anima [DNT]"] = {
315021,
},
["Cutucador Sentinela"] = {
315022,
315023,
427826,
},
["Sentry Ping (DNT)"] = {
315024,
315028,
315030,
315031,
315032,
315033,
},
["[DNT] Teleport - Chamber of Heart"] = {
315034,
},
["Despawn All Clones [DNT]"] = {
315044,
376453,
397522,
397546,
407050,
1280216,
},
["Evocar Espécime Evoluído"] = {
315045,
315047,
315048,
315049,
315050,
315051,
},
["Masmorra de Batalha de Mascotes: Abismo Rocha Negra"] = {
315054,
},
["Cosmético de Ajoelhar-se"] = {
315055,
},
["Sentinela Visível"] = {
315057,
},
["Feitiço de Conquista do Dueto Inseto A"] = {
315058,
},
["Recipiente de Ânima"] = {
315061,
},
["Sins Credit"] = {
315068,
315069,
},
["Ping Self and Summons On Lich Death [DNT]"] = {
315078,
},
["Chamas da Fúria"] = {
389694,
395001,
},
["Dentes de Dragão"] = {
315087,
},
["Ilusão Venthyr"] = {
315091,
},
["Investida Férrea"] = {
315095,
},
["Transição de Entrada de Fase da Mente"] = {
315096,
315103,
315106,
315185,
316986,
317774,
},
["Câmara Viva"] = {
315097,
},
["Pega"] = {
315107,
},
["Evocar Fogo-fátuo de Ânima"] = {
315109,
},
["Lembrança"] = {
315116,
340429,
},
["Feitiço de Conquista do Dueto Inseto B"] = {
315117,
},
["Portal em Ativação"] = {
315118,
315119,
},
["Feitiço de Conquista do Dueto Inseto C"] = {
315120,
},
["Cobertura de Conquista do Dueto Inseto"] = {
315128,
},
["Queda na Confiança"] = {
315130,
},
["Entrar nas Visões"] = {
315136,
},
["O Tarratrom Está Próximo"] = {
315137,
},
["Desativar Dorna da Peste"] = {
315141,
},
["Seguir o Rastro"] = {
315143,
},
["Potencializando Signo de Mortificina"] = {
315144,
315170,
315172,
315173,
},
["Sair das Visões"] = {
315147,
},
["Cosmetic - Runes"] = {
315148,
315167,
315171,
315174,
},
["Imbuir a Chama Eterna"] = {
315151,
},
["Ping Huln"] = {
315153,
315239,
315824,
315835,
315836,
315837,
321788,
},
["Olho da Corrupção"] = {
315154,
315169,
},
["Entrar no Fim do Sonho"] = {
315223,
337455,
},
["Defesas da Biblioteca"] = {
315156,
315158,
},
["Deixar o Fim do Sonho"] = {
337450,
},
["[DNT] Convo - Pre-Attack"] = {
315162,
},
["Construção do Espelho"] = {
315165,
},
["Chat Whisper Points 0 @ Target"] = {
315181,
},
["Draining Anima [DNT]"] = {
315183,
},
["Grandes Ilusões"] = {
315184,
315186,
318392,
318393,
319694,
319695,
319701,
},
["Archivist Visual"] = {
315188,
},
["[DNT] Black Empire Image"] = {
315191,
},
["Livro Selvagem"] = {
315192,
315193,
},
["[COSMETIC, DNT] Intro 2"] = {
315200,
},
["Coletando Mana"] = {
315205,
},
["[DNT] Countess Mirror Teleport"] = {
315210,
315213,
},
["Áreas em Chamas"] = {
315212,
315238,
},
["Oferecer Mana"] = {
315216,
315227,
315228,
},
["Evocar Huln"] = {
315217,
323389,
},
["Manter Evocação: Huln"] = {
315218,
},
["Crescimento Ósseo"] = {
315245,
},
["Glimmerflies"] = {
315230,
},
["Cosmetic - Obelisk"] = {
315232,
},
["Hino da Pureza"] = {
315233,
338911,
},
["Cabeça Fumegante"] = {
315248,
},
["Ping Accuser, Kael'thas and Draka"] = {
315249,
},
["Fase 3: O Profeta"] = {
315253,
},
["Discípulos Ilusórios"] = {
315255,
315256,
},
["Pane de Segurança"] = {
315260,
315262,
},
["[DNT] Countess Mirror Teleport Back"] = {
315264,
},
["Portal de Vita"] = {
315265,
},
["Tocha Flotilhasa"] = {
315266,
},
["Coroa dos Ceifadores"] = {
315268,
315570,
315684,
332853,
354219,
},
["Equipando-se"] = {
315271,
},
["[DNT] Summon Dellorah"] = {
315274,
315275,
319459,
},
["Teleporte Especular: Para Maldraxxus"] = {
315280,
},
["Teleporte Especular: De Maldraxxus"] = {
315283,
},
["[DNT] Wave Event 01"] = {
315284,
},
["Acender Espreitadores"] = {
315307,
},
["Espreitadores de Obscurecimento"] = {
315308,
},
["Bridão Espectral"] = {
315314,
},
["Introdução do Lorde dos Dízimos"] = {
315318,
},
["Interferência no Cristal de Comando"] = {
315320,
},
["Acampamento"] = {
315322,
315327,
},
["Ysera"] = {
315323,
315332,
},
["[DNT] Send Event - Stage 1 Done"] = {
315324,
},
["The Tithelord Intro - Mihaela"] = {
315325,
},
["The Tithelord Intro 03 - Clean Up"] = {
315328,
},
["The Tithelord Intro 04 - Clean Up Mihaela Only"] = {
315329,
},
["Barraca"] = {
315331,
},
["[DNT] Mirror to Countess"] = {
315333,
},
["Fogueira de Acampamento"] = {
315334,
315335,
398818,
},
["[DNT] Wave Event 02"] = {
315337,
},
["[DNT] Wave Event 03"] = {
315338,
},
["No Meio da Testa"] = {
315341,
},
["Início do Apanhador de Sonhos A"] = {
315343,
},
["[DNT] Sand Pile"] = {
315346,
},
["Litonatos - Limpar"] = {
315347,
},
["Ping Ysera"] = {
335999,
},
["Ysera Morta"] = {
315351,
315500,
},
["Alterador de Montaria"] = {
315356,
315357,
},
["Observação do Larião"] = {
315361,
},
["Garras da Condessa"] = {
315365,
},
["Caravana"] = {
315368,
},
["Explosão Sagrada"] = {
315369,
},
["Glaive do Sofrimento"] = {
315373,
},
["Conferir Distância"] = {
315374,
315375,
315376,
},
["Início do Apanhador de Sonhos B"] = {
315377,
},
["Início do Apanhador de Sonhos C"] = {
315378,
},
["Manter Evocações: Shandris"] = {
315380,
},
["Evocar: Shandris"] = {
315381,
},
["Manter Evocações: Qadarin"] = {
315382,
},
["Evocar: Qadarin"] = {
315384,
},
["Portal Eye Cosmetic"] = {
315389,
},
["Chat Whisper Points 0 @ Self"] = {
315390,
},
["Sifonar Ânima"] = {
315394,
317926,
317944,
319620,
319625,
320419,
321114,
321116,
327617,
328195,
329391,
334256,
350074,
351938,
352908,
},
["Fim do Apanhador de Sonhos"] = {
315397,
},
["Dreamcatcher A Credit"] = {
315398,
},
["Teleporte: Necrópole"] = {
315402,
320594,
334637,
353033,
},
["Sussurro de Il'gynoth"] = {
315403,
315404,
315478,
315479,
315483,
315486,
315487,
},
["Cancelar Voando"] = {
315408,
315409,
},
["[DNT] Stomp"] = {
315412,
},
["Pisando"] = {
315413,
466865,
1237659,
},
["[DNT] Emerging"] = {
315420,
},
["Concluir Fim do Sonho"] = {
315421,
},
["Dreamcatcher B Credit"] = {
315423,
},
["Dreamcatcher C Credit"] = {
315424,
},
["[DNT] Mikanikos Holding Bubble of Crown Materials"] = {
315425,
},
["Tomo da Iguarias Inefáveis"] = {
315434,
},
["[DNT] Metals"] = {
315438,
},
["[DNT] Splat"] = {
315439,
},
["Avanço Alado"] = {
315441,
316845,
},
["Tributo da Morte"] = {
324165,
337430,
},
["Membro da Abominação"] = {
323950,
335486,
335933,
383315,
431048,
},
["Vida de Ysera Cai"] = {
315444,
315447,
},
["Guardar Toldo"] = {
315445,
},
["Pegar Toldo"] = {
315446,
},
["Death Credit"] = {
315448,
},
["Cast Guardians [DNT]"] = {
315450,
},
["Clear Guardians [DNT]"] = {
315451,
345747,
345748,
},
["Colocar Montaria nas Barras"] = {
315462,
315488,
315489,
},
["Cosmetic Hang Upside Down"] = {
315463,
},
["[DNT] Bell Cosmetic 1"] = {
315469,
},
["Cancelar Aura de Condição"] = {
315472,
},
["[DNT] Bell Cosmetic 2"] = {
315474,
},
["Encaixe"] = {
315476,
},
["[DNT] Bell Cosmetic 3"] = {
315477,
},
["Draven Voa Espelho Adentro"] = {
315482,
},
["[DNT] Obsidian"] = {
315484,
},
["Cosmetic - Offhand Book"] = {
315493,
},
["Negação em Área do Obelisco Ritualístico Grande"] = {
315494,
},
["Calor Calcinante"] = {
315497,
408851,
},
["[INTERNAL, DNT] Kill Trash"] = {
315498,
330494,
},
["[DNT] Eternal Flame"] = {
315499,
},
["Visuais"] = {
315501,
315503,
315693,
},
["[DNT] Trigger Summons"] = {
315504,
},
["Válido"] = {
315509,
},
["Ping Skeletons [DNT]"] = {
315510,
339439,
},
["[DNT] Mikanikos Work on Forge"] = {
315518,
315519,
},
["Inanimate Skeleton [DNT]"] = {
315523,
},
["[DNT] Summon Alwin"] = {
315528,
},
["Primoroso"] = {
320253,
},
["Cosmetic Stoneform"] = {
315536,
330971,
335592,
339421,
345968,
},
["[DNT] Emissary Tracker: Amathet"] = {
315538,
315539,
},
["Book Tornado Visuals [DNT]"] = {
315540,
},
["[DNT] Emissary Tracker: Aqir"] = {
315541,
315542,
},
["Expedito"] = {
320257,
},
["[DNT] Emissary Tracker: Mantid"] = {
315547,
315548,
},
["Versátil"] = {
320259,
},
["[DNT] Emissary Tracker: Mogu"] = {
315550,
315551,
},
["Grave"] = {
320261,
},
["[DNT] Emissary Tracker: N'Zoth (Uldum)"] = {
315555,
315556,
},
["[DNT] Emissary Tracker: N'Zoth (Vale)"] = {
315559,
315560,
},
["Tyrande Chega"] = {
315566,
315568,
},
["Alteração de Fase de Voras"] = {
315567,
},
["Vislumbre de Clareza"] = {
315573,
},
["Ping Necromancer [DNT]"] = {
315577,
},
["No Templo"] = {
315581,
},
["Maldição dos Ceifadores"] = {
315583,
315612,
},
["Vita Carregada"] = {
315787,
316522,
},
["Autoridade de Revendreth"] = {
315593,
329350,
329887,
329896,
340716,
341092,
341093,
341174,
},
["Habilidade Venthyr"] = {
315594,
},
["Imunidade a Miasma"] = {
315596,
},
["Evocar Emeni"] = {
315598,
315599,
315934,
315935,
322731,
322732,
359896,
359897,
},
["Incorporação"] = {
315610,
},
["Alvim está Próximo"] = {
315614,
},
["Bunny Shouter [DNT]"] = {
315615,
},
["[DNT] Cancel Alwin Aura"] = {
315619,
},
["Mente Agrilhoada"] = {
315624,
},
["Evocar Delos"] = {
315630,
315631,
},
["Puxando Conduíte de Enzima"] = {
315634,
},
["Feixe do Conduíte Anímico"] = {
315635,
315670,
},
["Conversation to Threat List [DNT]"] = {
315636,
315646,
315652,
315653,
315654,
315655,
},
["Ping Self - If Demon Creator Fails Condition"] = {
315639,
},
["[DNT] Maintain Aura: Crown of the Harvesters 01"] = {
315641,
},
["[DNT] Credit - Void Conduit"] = {
315644,
315726,
},
["Kill Credit to Threat List [DNT]"] = {
315657,
},
["Ligar Conduíte Anímico"] = {
315661,
315662,
},
["Puxando Conduíte de Bile"] = {
315666,
},
["Kill Credit: Interrogation Complete [DNT]"] = {
315669,
},
["Tentáculo Espancador"] = {
315673,
315820,
},
["Cancelar Conduíte Anímico"] = {
315676,
},
["Favor de N'Zoth"] = {
315678,
315679,
},
["Emeni"] = {
325188,
},
["[DNT] Maintain Aura: Crown of the Harvesters 02"] = {
315686,
},
["Instilar Vida"] = {
315687,
},
["Combinando..."] = {
315688,
},
["Evocação dos Demônios de Pecádia"] = {
315692,
},
["Summon Crystal [DNT]"] = {
315694,
},
["Summon Gargoyle [DNT]"] = {
315701,
},
["Desprezo"] = {
355236,
355238,
1232507,
},
["Espasmos de Desmembramento"] = {
315712,
315713,
315714,
},
["Fingir de Morto Permanente (Crit Wound Anim Kit + Stun) (No Movement)"] = {
315719,
},
["Ofensiva"] = {
315720,
324425,
324429,
396718,
397474,
},
["[DNT] Ping Fans"] = {
315721,
},
["Salta-almas"] = {
315729,
},
["Pureza da Alma do Mundo"] = {
315730,
316922,
},
["Ping Speaker"] = {
315731,
},
["[DNT] Ping Questgivers"] = {
315735,
315861,
327047,
327081,
},
["Constructo"] = {
315738,
323564,
},
["Carregando Corpo"] = {
315739,
339358,
339429,
},
["Conduíte Anímico Energizado"] = {
315741,
315743,
},
["Golpe Imbuído em Ânima"] = {
315745,
},
["Agonia Periódica - Atualizador de Estado do Mundo"] = {
315754,
},
["Autoridade Concedida"] = {
315755,
},
["Mordida de Canaz-sombra"] = {
315757,
},
["Mortalha do Caos"] = {
315763,
315774,
1227516,
},
["Interact (Summon General Draven) [DNT]"] = {
315768,
},
["Reverse Cast: Ride [DNT]"] = {
315770,
319947,
356476,
362604,
},
["Anim Test - Cast to Channel"] = {
315775,
},
["Anim Test - Submerge to Submerged to Emerge"] = {
315776,
},
["[DNT] Ping Plague Deviser"] = {
315777,
},
["[DNT] Ping Plague Deviser - Cauldron Last"] = {
315778,
},
["[DNT] Ping Plague Deviser - Venom Last"] = {
315779,
},
["[DNT] Ping Plague Deviser - Spores Last"] = {
315781,
},
["Enlameado"] = {
315786,
},
["Initial Rp Credit [DNT]"] = {
315792,
},
["[DNT] Force Cast - Ping"] = {
315795,
},
["[DNT] Cancel - Instill Life"] = {
315797,
},
["Aleijador"] = {
315802,
315803,
315804,
315805,
315806,
},
["Geodo de Azerita Luminosa"] = {
315809,
},
["Proteção da Inteligência Inimaginável"] = {
315810,
},
["Distintivo do Guardião Resplandecente"] = {
315811,
},
["Mistura Fermentada"] = {
315814,
},
["[DNT] Spell Haste Scaling w/ Group Size"] = {
315815,
},
["Poção Picante"] = {
315817,
},
["Julgamento Final"] = {
315822,
315825,
315828,
},
["Capuz"] = {
315831,
},
["[DNT] Bell of Transport"] = {
315833,
},
["Geração de Visgo"] = {
315839,
},
["Poção Morosa"] = {
315845,
316100,
},
["Poção Asquerosa"] = {
315849,
},
["[DNT] Piing Prisoner"] = {
315852,
},
["Shift Phase [DNT]"] = {
315855,
329411,
331351,
342289,
352240,
354181,
422421,
},
["Cancel Shift Phase and Despawn [DNT]"] = {
343915,
348399,
},
["Desastres em Série"] = {
315857,
},
["Banco de Dados de Pesquisa Arquivística"] = {
315863,
},
["Portal Tenebroso"] = {
315864,
},
["Atirar Recipiente de Ânima"] = {
315869,
346242,
},
["Evocar: Maximus"] = {
315870,
},
["Evocar: Floki"] = {
315871,
},
["Anim Test - ReadySpellOmni -> SpellCastOmni -> ChannelCast"] = {
315873,
},
["Anim Test - ReadyOmni to CustomSpell01"] = {
315874,
},
["Fúria de N'Zoth"] = {
315875,
316198,
},
["Alma Emeni Escolhida"] = {
315883,
},
["Cancel Shift Phase [DNT]"] = {
354187,
},
["[DNT] IN Redelav Hall"] = {
315898,
},
["Morte Sináptica"] = {
315899,
},
["Desaparecimento de Aqir Ácido"] = {
315905,
},
["Borda de Tentáculo"] = {
315908,
315909,
315917,
315922,
315923,
},
["[DNT] Start 8.3 Main Line"] = {
315911,
315912,
315914,
315915,
},
["Limpeza de Trinchar Devorador"] = {
315920,
},
["Crédito: Restos de Dragão"] = {
315925,
},
["Missões Pós-Emeni"] = {
315929,
},
["Energizar Ra-den"] = {
315950,
},
["Geração do Véu da Angústia"] = {
315953,
},
["Bastão da Reivindicação"] = {
315956,
},
["Pacificar Gorm"] = {
315957,
},
["Teleporte para Gnomecan"] = {
315958,
319451,
},
["Em Pânico"] = {
333215,
},
["[DNT] Condemn Soul"] = {
315977,
},
["[DNT] Relinquish Soul"] = {
315981,
},
["[DNT] Create Loot"] = {
315986,
},
["Olhar Malevolente"] = {
315991,
},
["Solidão Apavorante"] = {
315999,
},
["[DNT] Spawn Adds"] = {
316000,
316001,
},
["Comer Lodo Volátil"] = {
316002,
},
["Resiliência do Aspecto"] = {
316006,
},
["Pegar Colecionável"] = {
316010,
},
["Comer Carcaça Tóxica"] = {
316030,
},
["Comer Carcaça Entrópica"] = {
316031,
},
["Enter Garden ping [DNT]"] = {
316032,
},
["Evocar Comida"] = {
316038,
},
["Ordenar que Comida Monte"] = {
316039,
},
["Evocar Espírito Fragmentado"] = {
316041,
},
["Enter Garden credit [DNT]"] = {
316048,
},
["Gargoyle - Mount Anim Replacements"] = {
316055,
},
["Puxar Corrente da Ponte Levadiça"] = {
316058,
},
["Solo Irruptivo"] = {
429839,
},
["Máquina de Ânima"] = {
316064,
316083,
},
["Existência Corrompida"] = {
316065,
317276,
},
["[DNT] Shadow of Vexiona VFX"] = {
316067,
},
["Lançar Lodo"] = {
316072,
348018,
},
["Cena, Pequena"] = {
316076,
},
["Cristal Quebrado"] = {
316079,
},
["Grilhões Espirituais"] = {
316082,
},
["[DNT] Candle Ping"] = {
316091,
},
["De Joelhos"] = {
316094,
},
["Segurar Osso"] = {
316095,
},
["Devorar Ânima"] = {
316096,
316419,
316423,
320307,
350503,
350597,
365268,
},
["[DNT] Enter Phase First Time Cooldown Aura"] = {
316098,
},
["Torpicada"] = {
316102,
316105,
},
["[DNT] Failsafe Teleport"] = {
316114,
},
["Golpeador Mortal"] = {
316141,
},
["Trovoante"] = {
316152,
},
["Start Event [DNT]"] = {
316190,
356074,
356376,
375060,
391908,
407587,
},
["[DNT] Candle Ping 2"] = {
316195,
},
["Terror Despertado"] = {
316200,
316223,
1313762,
1313763,
1314096,
1314097,
1314100,
1314101,
},
["Mythic Add Creature Cosmetics"] = {
316210,
},
["Cuspir Sujeira"] = {
316213,
},
["Mirada de Viséctus"] = {
316221,
331824,
337568,
},
["[DNT] Hide Players - Exit Vehicle Cancels"] = {
316228,
},
["Perdida"] = {
316233,
},
["Ataques Amplos"] = {
316235,
316916,
384510,
384512,
440231,
1229313,
},
["Malditos!"] = {
316238,
318329,
},
["Placeholder Event Announce: Self [DNT]"] = {
316240,
},
["Obelisco do Pânico"] = {
316241,
},
["Animar Cascalho"] = {
316244,
},
["Pergaminho de Teleporte"] = {
316255,
},
["Evocar Ta'eran"] = {
316268,
316277,
},
["Alvo de gatilho de Poça Elétrica"] = {
316269,
},
["Aura de Alvo de gatilho de Poça Elétrica"] = {
316270,
},
["Vestuário de Dândi"] = {
316272,
},
["Sobreposição Corpo a Corpo do Chefe dos Sectários"] = {
316273,
},
["Toque da Dor"] = {
316274,
},
["Placeholder Event Announce: Dest [DNT]"] = {
316280,
},
["Infestação"] = {
316285,
336782,
1294443,
},
["Conhecimento Retalhador"] = {
316287,
},
["Test [DNT]"] = {
316288,
383890,
401185,
407126,
434971,
452083,
1233427,
1279440,
1279578,
},
["Defend Qadarin credit [DNT]"] = {
316291,
},
["Conhecimento do Caos"] = {
316292,
},
["Cosmetic Boss Submerge"] = {
316299,
316300,
317288,
},
["Tenazes"] = {
316311,
317528,
},
["Bubbling Overflow Cosmetic Missile"] = {
316312,
316313,
},
["Torrão de Terra"] = {
316314,
316315,
317531,
317532,
317533,
},
["[DNT] Sinstone Golem Chest"] = {
316316,
},
["Tentáculos da Câmara do Coração"] = {
316324,
},
["Essência Protegida"] = {
316325,
},
["[DNT] Unstable Memory"] = {
316328,
316365,
},
["Ler Pecados"] = {
316329,
},
["[DNT] Well Fed"] = {
316330,
316335,
316342,
},
["Focinheira da Forjetérea"] = {
316338,
},
["Velocidade do Casco"] = {
316341,
325938,
334829,
354268,
},
["Ataque com Chifre"] = {
316344,
},
["[DNT] Treasure Chest Spawn"] = {
316345,
316346,
},
["Enfurecimento Voraz"] = {
316354,
},
["Repulsão Inicial da Queda de Pluma com Asas"] = {
316356,
},
["Asas Vestigiais"] = {
316357,
342417,
},
["Essência Duradoura do Ser Alado"] = {
316359,
},
["Lanhada"] = {
316360,
},
["Alerta de Lunamora"] = {
316363,
},
["Domínio das Sombras"] = {
316368,
},
["Kill Credit: Korayn Found"] = {
316369,
},
["Ping Korayn"] = {
316370,
330559,
330599,
330601,
330603,
334868,
},
["Vórtice de Ardena"] = {
316379,
316380,
},
["Domínio do Caos"] = {
316384,
},
["Ping - Bloody Lump"] = {
316388,
},
["Carregar Almofada"] = {
316394,
},
["Shandris Depart ping [DNT]"] = {
316395,
345117,
345118,
},
["Carregar Planta"] = {
316396,
},
["[INTERNAL, DNT] Phase Control - A"] = {
316398,
},
["[INTERNAL, DNT] Phase Control - B"] = {
316399,
},
["Maintain Summons: Thiernax Ride [DNT]"] = {
316400,
},
["Summon: Thiernax Ride [DNT]"] = {
316401,
},
["Executar Aprimorado"] = {
316402,
316405,
397569,
397708,
1292024,
},
["[DNT] Ping Vashj to Read"] = {
316407,
},
["Golpe com Planta"] = {
316408,
},
["Cóptero Teleguiado"] = {
316410,
},
["Statue Visual"] = {
316415,
},
["[DNT] Generic - Devourer Gorger Beam"] = {
316416,
354217,
},
["Carregar Cápsula de Fuga"] = {
316417,
},
["Cancel Maintain Summons: Thiernax Ride [DNT]"] = {
316418,
},
["Caça Selvagem na Atividade"] = {
316420,
},
["Fio Afiado"] = {
316422,
1272138,
},
["Transportando Cápsula"] = {
316426,
},
["[DNT] Anima Missile Transform"] = {
316429,
},
["Ping - Dundae"] = {
316436,
},
["Destreza Marcial"] = {
316440,
1273062,
},
["[DNT] Ping Followers to Despawn"] = {
316446,
},
["Bastão Consertador Adquirido"] = {
316447,
},
["[DNT] Ny'alotha Trinket Aura"] = {
316455,
},
["Osteodonte Atordoado"] = {
316456,
316495,
343754,
343757,
},
["[DNT] Ny'alotha Trinket Aura CANCEL"] = {
316457,
},
["Gargalhada Ilusória"] = {
316458,
},
["Osteodonte Ensacado"] = {
316462,
},
["Cosmetic - Confused State (Head)"] = {
316465,
1246086,
},
["Osteodonte Recém-nascido"] = {
316466,
316554,
316555,
344814,
},
["[DNT] Ride Vehicle"] = {
316471,
316472,
322787,
344320,
348004,
359445,
381667,
414281,
430586,
446893,
453074,
462799,
465410,
465413,
1225031,
1228484,
1233795,
1290647,
1293882,
},
["Teleporte para Corte"] = {
316475,
},
["Defense Repaired Credit"] = {
316476,
},
["[DNT] Eject Passenger"] = {
316478,
},
["Coçador de Cadáver"] = {
316480,
326757,
326758,
326759,
326760,
},
["Peçonha de Fura-coração"] = {
316483,
316496,
316524,
},
["[DNT] Aspirant Ritual"] = {
316487,
316488,
316489,
317909,
317921,
317933,
},
["Bomba Incendiária Mantídea"] = {
316492,
316500,
316512,
316516,
},
["Velocidade dos Quatro Ventos"] = {
316530,
},
["Transformação Aterradora"] = {
316532,
316581,
316603,
},
["Carregando Almofada"] = {
316535,
},
["Evocar: Thiernax"] = {
316539,
319103,
319172,
},
["Maintain Summons: Thiernax (Guardian) [DNT]"] = {
316540,
319105,
319173,
},
["Loucura: Transtorno Tripolar"] = {
316557,
},
["Explosão Carnuda"] = {
316558,
},
["Cosmetic Noxious Meat Pile"] = {
316570,
},
["Cosmetic Entropic Meat Pile"] = {
316576,
},
["Feromônios Garrâmbar"] = {
316579,
316586,
316592,
},
["Jogar Cascalho"] = {
316580,
322734,
323058,
369831,
},
["Cruzar o Véu"] = {
316596,
316654,
347285,
354841,
365766,
365879,
},
["[DNT] Kill Credit - Rescue Stewards"] = {
316597,
},
["Shazam!"] = {
316601,
316602,
316613,
},
["Cancel Maintain Summons: Thiernax (Guardian) [DNT]"] = {
316604,
319106,
319174,
},
["Idioma Vulpera"] = {
316614,
},
["Devorar Vitalidade"] = {
365400,
365401,
365420,
},
["Transfusão Rúnica Aprimorada"] = {
316616,
},
["Toxina Enfurecedora"] = {
316618,
316633,
316636,
},
["Limpar Dissolução"] = {
316624,
},
["[DNT] Ping Stewards"] = {
316638,
},
["[DNT] Benchflip"] = {
316639,
},
["[DNT] Tableflip"] = {
316640,
},
["[DNT] Throw Fencepost"] = {
316641,
},
["Controlando Thiernax"] = {
316649,
},
["Evocar Faia"] = {
316655,
317240,
321781,
},
["Faia Está por Perto"] = {
316656,
317239,
},
["Cancel Revive Override Button Aura [DNT]"] = {
316659,
},
["Enxame Sombrio"] = {
316663,
316674,
},
["[DNT] Redridge Farmer Vehicle"] = {
316665,
},
["Essência do Caos Instável"] = {
316672,
1215067,
1215076,
1215087,
1215093,
1215099,
1215101,
1215121,
1243586,
1243588,
1243602,
1243605,
1243613,
1243615,
1243616,
1250675,
},
["Cancel Maintain Summons & Override: Eventide Orchard [DNT]"] = {
316685,
},
["Tolbliteração"] = {
316687,
316692,
},
["Escopeta Confiável"] = {
316689,
},
["Queijo Irresistível"] = {
316693,
343087,
},
["Limonada da Berta"] = {
316696,
},
["Chuva de Livros"] = {
316697,
316700,
},
["Loucura: Poder Prometido"] = {
316707,
},
["[DNT] Generic - Devourer Mite Beam"] = {
316708,
},
["Núcleo de Fusão Carregado"] = {
316709,
},
["Reproduzir Cena: Crise em Machadada"] = {
316715,
},
["Reproduzir Cena com Efeito de Script"] = {
316719,
319080,
},
["[DNT] Start Mogu Assault"] = {
316720,
316721,
},
["[DNT] Credit - Tolbliteration"] = {
316726,
},
["Destruir Fetiche Sombrio"] = {
316731,
},
["[INTERNAL, DNT ]Override Display Power (Bastion Anima)"] = {
316735,
},
["Ping - Slime Combine"] = {
316742,
},
["Wrathion"] = {
316743,
316747,
316748,
370505,
412562,
},
["Jogar Poção Misteriosa"] = {
316749,
316750,
316757,
316758,
316894,
317480,
},
["Cisto Queimado"] = {
316751,
},
["Mescla de Sangue"] = {
316752,
},
["Poder Prometido"] = {
316762,
316772,
},
["Chegada do Sangue"] = {
316765,
},
["Suprimir Ressurreição"] = {
316769,
},
["Fim Antecipado da Fase B"] = {
316775,
316812,
},
["Visual com Manto Oculto, Suprime Revestimento dos Ombros"] = {
316776,
},
["Sifão de Ânima"] = {
316787,
334848,
334870,
334924,
334925,
334930,
348285,
348290,
},
["Anima Siphon: +40 [DNT]"] = {
316793,
},
["Fim Antecipado da Fase B (Mítico)"] = {
316796,
},
["Voltar à Catedral"] = {
316797,
},
["Sifão de Ânima Carregado"] = {
316798,
},
["Verdades Inefáveis"] = {
316799,
316801,
},
["Transbordamento Rúnico"] = {
316803,
},
["Anima Siphon: Check % [DNT]"] = {
316804,
},
["Dummy Vehicle Ping"] = {
316805,
},
["Conceder Poder"] = {
316807,
316808,
316888,
},
["Remove a Stack of Bestow Power [DNT]"] = {
316810,
},
["Anima Siphon: +10 [DNT]"] = {
316811,
},
["Apêndice Retorcido"] = {
316815,
1227295,
1227296,
1227300,
1303681,
1303682,
1303683,
1303684,
},
["Ovo Fumegante"] = {
316816,
},
["Cosmetic Empowerment Channel"] = {
316817,
},
["Cinzento"] = {
316820,
355559,
},
["[DNT] Cancel - Anima Siphon"] = {
316824,
},
["Terra Fraturada"] = {
316837,
1240233,
},
["Geada Aprimorada"] = {
316838,
},
["Fingir de Morto Permanente (Atordoar, Somente Anim)"] = {
316839,
},
["Tutorial - Health (DNT)"] = {
316840,
316841,
},
["Atrator de Fantom Instável"] = {
316850,
},
["Maintain Summon: Soul 1 [DNT]"] = {
316851,
},
["Proteção Obsidiana"] = {
316852,
401279,
},
["Chained to Reliquary [DNT]"] = {
316854,
325556,
},
["Fúria dos Litonatos"] = {
316856,
},
["Ping Creature"] = {
316860,
},
["Miasma de Pó de Pedra"] = {
316861,
316862,
},
["Ataque Supurante Aprimorado"] = {
316867,
},
["Puxando Fio"] = {
316868,
},
["Evocação Necromântica"] = {
316874,
},
["Jurar Lealdade"] = {
316884,
316907,
},
["Barragem de Ânima"] = {
316887,
321914,
321915,
321916,
321917,
321922,
323317,
325939,
325940,
325941,
325943,
325948,
337717,
339027,
339030,
346632,
346748,
},
["[DNT] Channel Amber Omni"] = {
316889,
},
["[DNT] Cancel - Bestow Power"] = {
316891,
},
["Objetivo Difícil 2 das Visões Horrendas"] = {
316895,
},
["Objetivo Difícil 1 das Visões Horrendas"] = {
316897,
},
["Objetivo Médio 1 das Visões Horrendas"] = {
316899,
},
["Objetivo Médio 2 das Visões Horrendas"] = {
316900,
},
["Olhos da Floresta"] = {
316904,
316909,
},
["Espião Próximo"] = {
316905,
},
["Orbes de Sanidade Disponíveis"] = {
316910,
},
["Pisotear Comida"] = {
316919,
316921,
316924,
},
["Fluidos Gástricos"] = {
316923,
316925,
},
["Thiernax Depart ping [DNT]"] = {
316928,
},
["Cast guardian ping spell [DNT]"] = {
316931,
},
["Tutorial - LFD (DNT)"] = {
316938,
},
["Testemunhar Alma"] = {
316939,
325109,
},
["Geração de Assassino"] = {
316940,
},
["[DNT] Scene Transition"] = {
316943,
},
["Blade Area Denial Visual"] = {
316948,
},
["[DNT] Cancel Redridge Farmer Vehicle"] = {
316953,
},
["Speak to Herne Credit"] = {
316957,
},
["Consagração Cinzenta"] = {
337050,
},
["Olho Arrancado de N'Zoth"] = {
316964,
316988,
316989,
},
["Chamado das Lâminas"] = {
316968,
},
["8.3 Raid - Ny'alotha - Push Loot - Boss 12"] = {
316969,
},
["Portal: Coroa de Gelo"] = {
336360,
336365,
},
["Ping Garrick (DNT)"] = {
316982,
},
["\"Defender of Azeroth\": Speak with Highlord Darion Mograine [DNT]"] = {
316983,
},
["Ping Garrick to ride Boar (DNT)"] = {
316984,
},
["Segurando o Núcleo de Ânimus"] = {
316998,
},
["Aura de MAV"] = {
317002,
317732,
},
["Ping Dead"] = {
317005,
},
["Marca Pecaminosa"] = {
337044,
},
["Ping Vashj"] = {
317011,
},
["Carregar Barril de Frutas"] = {
317012,
},
["[DNT] Ping Vashj to Eat Animus core"] = {
317015,
},
["Flecha Potencializada"] = {
317018,
317971,
352666,
},
["Projétil de Ânima"] = {
317024,
317026,
321267,
325547,
326043,
326048,
326066,
326067,
328093,
328095,
328100,
328101,
328104,
328105,
328106,
328107,
328108,
328109,
328110,
328111,
328236,
328243,
328911,
332826,
},
["Reinício de Evento"] = {
317056,
},
["Tutor Demoníaca"] = {
317062,
},
["Provisões Errantes"] = {
317067,
},
["Geração de Chefe"] = {
317068,
},
["Containment Cell Visuals"] = {
317070,
317095,
317096,
317145,
340472,
343473,
},
["Aprender Executar"] = {
317072,
},
["Hjalmar the Undying (DNT)"] = {
317074,
317283,
},
["Tutorial - Begin Class Quest (DNT)"] = {
317078,
},
["Teleporte Especular: Mansão Montespinho"] = {
317079,
},
["[DNT] Ping Vashj to Torture Prisoner"] = {
317080,
},
["Agrilhoamento"] = {
317081,
317094,
350491,
},
["Alma Orgulhosa"] = {
317082,
},
["Imorredouro"] = {
317083,
358679,
},
["[DNT] Maintain Aura: Summon Prideful Soul"] = {
317084,
},
["Interrogatório Potencializado"] = {
317086,
},
["Reproduzir RTC: Fim da Linha"] = {
317087,
317089,
317098,
},
["Amarração"] = {
317093,
317243,
317244,
317543,
},
["Kill Credit: Corruption Tumor"] = {
317097,
317162,
},
["Aprender Veneno Instantâneo"] = {
317100,
},
["Evocar: Deimorcego"] = {
317101,
},
["Visuais da Cela de Contenção"] = {
317105,
324119,
332458,
},
["Feasting Soul Eater Area Trigger"] = {
317108,
319421,
319422,
},
["Companheiro de Matilha"] = {
317109,
},
["Líder da Matilha"] = {
317110,
},
["Reproduzir RTC: [???] Centuriões Saem"] = {
317111,
},
["Alertar Espreita-almas"] = {
317115,
},
["Convite"] = {
317116,
},
["Transição da Fase 2"] = {
317123,
317132,
317134,
317144,
317146,
},
["[DNT] Credit - Tutorial Rare Kill"] = {
317124,
},
["Draining Channel [DNT]"] = {
317126,
},
["Humildade de Quírus"] = {
317128,
},
["Gerar Ceifador"] = {
317129,
},
["Sangue Vampírico Aprimorado"] = {
317133,
},
["Sala do Portal"] = {
317135,
},
["Comandar Alma"] = {
317139,
317182,
317183,
},
["Anim Replacement - Mistress Dyrax"] = {
317140,
},
["Dissolução de Saída de Paladino (STM)"] = {
317142,
},
["Devastação do Crepúsculo"] = {
1225042,
1225043,
},
["Chão -> Base do Templo"] = {
317150,
},
["Cutilada Gigantesca"] = {
317151,
317188,
320729,
},
["Transferir Vita"] = {
317152,
},
["Base do Templo -> Chão"] = {
317153,
},
["Substituir: Prelúdio do Pavor"] = {
317154,
},
["Transferir Caos"] = {
317156,
},
["Sabedoria de Thênios"] = {
317161,
},
["Massa Reativa"] = {
317163,
317164,
},
["Necromante Acorrentado"] = {
317167,
},
["[DNT] Ping Mephiles"] = {
317168,
},
["Direto"] = {
317169,
},
["Potencialização Necrótica"] = {
317170,
319392,
355948,
355959,
},
["Testemunho de Droman Aliothe"] = {
317171,
},
["Transferir Pesadelo"] = {
317174,
},
["[DNT] Ping Vashj to Start Ritual"] = {
317178,
},
["Pureza da Vesífona"] = {
317180,
},
["Coragem de Xândria"] = {
317181,
},
["Ping - Ladder Boss Opponents"] = {
317184,
317187,
},
["Testemunho de Droman Tashmur"] = {
317185,
},
["Bloqueador: Permanecer na Fase de Combate"] = {
317186,
},
["Ombros Fortes"] = {
317192,
},
["Evocar Temélios"] = {
317195,
},
["Quest Invisibility 1 (DNT)"] = {
317196,
},
["Golpes Rúnicos"] = {
317198,
},
["Evocar Stilios"] = {
317199,
},
["Evocar Koryfis"] = {
317201,
},
["Visão do Engano"] = {
317203,
},
["Corte Curtinho"] = {
317205,
},
["Gutgruk (DNT)"] = {
317207,
},
["Gutgruk the Tough (DNT)"] = {
317208,
},
["Caveira Tocada pelo Caos"] = {
317211,
},
["Mãos Tocadas pelo Caos"] = {
317212,
},
["Ceifagelo"] = {
317214,
1230301,
1230306,
},
["[DNT] Eating"] = {
317215,
362744,
1277477,
},
["Souvenir de Totem Tocado pelo Caos"] = {
317217,
317218,
317925,
},
["Necrotic Field (DNT)"] = {
317220,
},
["[DNT] Ping Vashj and Mephiles to End Ritual"] = {
317235,
},
["Evocar: Arruinador Medonho"] = {
317236,
317248,
},
["AI Cast - Ringing"] = {
317241,
},
["Cosmetic - Venthyr Bell"] = {
317246,
},
["Barreira Necrótica"] = {
331032,
},
["Estrelas Infinitas"] = {
1227210,
1227212,
},
["[DNT] Infesting"] = {
317261,
},
["Aplicações de MAV"] = {
317263,
},
["Testemunho de Korayn"] = {
317264,
},
["AFM Widget Best Cat"] = {
317268,
},
["Ping Stilios"] = {
317269,
317572,
},
["Ping Koryfis"] = {
317270,
317271,
},
["Failure Credit (DNT)"] = {
317281,
},
["Ping Themelios"] = {
317282,
317573,
},
["Tutora Demoníaca"] = {
317284,
},
["Fase Mental"] = {
317296,
},
["[DNT] Ping Body"] = {
317298,
},
["[DNT] Burning"] = {
317299,
317305,
353675,
1306219,
1306237,
},
["Atualizar"] = {
317300,
317316,
343549,
431791,
},
["Poder de Maldraxxus"] = {
317304,
317685,
320050,
325863,
334387,
334388,
339446,
341090,
341091,
341170,
356699,
362180,
362181,
},
["[DNT] Kill Credit - Crystal 1"] = {
317306,
},
["Começar Luta"] = {
317307,
},
["[DNT] Despawn Bodies"] = {
317308,
},
["\"Defender of Azeroth\": 01 Death Gate Master [DNT]"] = {
317309,
},
["Canal de Raios Kyriano"] = {
317310,
317746,
321534,
331309,
},
["[DNT] Kill Credit - Crystal 2"] = {
317312,
},
["[DNT] Kill Credit - Crystal 3"] = {
317313,
},
["[DNT] Kill Credit - Crystal 4"] = {
317314,
},
["[DNT] Place Here"] = {
317317,
},
["[DNT] Toss Scroll"] = {
317322,
},
["[DNT] Toss Thing"] = {
317323,
},
["Bandeja de Pergaminhos"] = {
317325,
},
["[DNT] Checkpoint 1"] = {
317332,
},
["[DNT] Checkpoint 2"] = {
317333,
},
["[DNT] Checkpoint 3"] = {
317334,
},
["Testemunho da Lady Lunamora"] = {
317335,
},
["[DNT] Checkpoint 4"] = {
317336,
},
["Cancelar Todas as Conversas"] = {
317338,
},
["Reproduzir IGC: Renascido"] = {
317340,
317342,
},
["Alma Relutante"] = {
317341,
338646,
},
["Acometido por Medo"] = {
317345,
317347,
},
["Refletindo sobre Erros do Passado"] = {
317346,
},
["Evocar Lindim"] = {
317351,
322525,
},
["Lindim Estocamola"] = {
317353,
343532,
},
["Disrupção do Caos"] = {
317357,
317363,
},
["Porta-almas"] = {
317361,
317984,
318346,
318424,
321415,
324466,
324467,
324470,
327192,
330521,
335791,
335792,
339505,
339506,
343511,
343640,
343977,
343978,
344832,
346784,
350136,
},
["Projéteis de Lich"] = {
317365,
317366,
317369,
317393,
317399,
},
["Forçar o Ataque"] = {
317373,
317376,
317592,
},
["Alma Obstinada"] = {
317381,
},
["[DNT] Cosmetic Death Spawn State"] = {
317384,
},
["Pregando Tábuas"] = {
317390,
325380,
325407,
325417,
},
["Boneco de Alvejamento de Jogador dos Projéteis de Lich"] = {
317396,
},
["Proteção (Bolha)"] = {
317400,
317402,
},
["Proteger Pedra de Pecado da Acusadora"] = {
317403,
},
["Martelo e Cinzel"] = {
317406,
1219534,
},
["[DNT] Cosmetic Cannibalize Spawn State"] = {
317421,
},
["Pós-Diálogo de Introdução"] = {
317424,
317671,
},
["Chamber of Heart RP Scene Script"] = {
317425,
},
["Arrastar Mefiles"] = {
317431,
320169,
},
["[DNT] Cancel - Dragging Mephiles"] = {
317437,
},
["Essência de Chi-Ji"] = {
317439,
317444,
},
["[DNT] Bat Event Over"] = {
317450,
},
["Flag Quest - Convo Seen (DNT)"] = {
317481,
},
["[DNT] Trap Placed"] = {
317486,
317600,
317604,
317606,
317607,
317608,
317609,
317611,
317613,
},
["[DNT] Spear of Courage"] = {
317487,
},
["[DNT] Cosmetic ChannelOmni Spawn State"] = {
317492,
},
["Vínculo Corruptor"] = {
317503,
},
["Carregar Cascalho"] = {
317508,
},
["Puxada na Perna"] = {
317509,
},
["Feixe de Puxada na Perna"] = {
317510,
},
["Fustigar"] = {
317511,
},
["Encerrar Evocação"] = {
317524,
},
["Empunhar Serra"] = {
317526,
},
["Auxílio a Marileth"] = {
317534,
},
["Ping Marileth"] = {
317540,
},
["Atirar Poção"] = {
317541,
1227502,
},
["[DNT] Ping NPC"] = {
317542,
1217722,
},
["Perna de Ácaro Escavador"] = {
317544,
},
["Lança-chamas Errante"] = {
317550,
},
["Voidwalker Missile Left (DNT)"] = {
317556,
},
["Ensinar: Portão da Morte"] = {
317557,
},
["Estocada Rasante"] = {
317559,
317561,
},
["Pisada do Caos"] = {
317563,
},
["Voidwalker Missile Right (DNT)"] = {
317564,
},
["Carregar Orbe de Exercício"] = {
317568,
},
["Alma Aterrorizada"] = {
317569,
317577,
},
["Carregar Vários Caixotes"] = {
317570,
},
["Limpeza de Ombros Fortes"] = {
317575,
},
["Terrified Soul Area Trigger"] = {
317576,
319423,
319424,
},
["Cobertura do Olho da Câmara do Coração"] = {
317578,
},
["[DNT] Mage Armor"] = {
317580,
},
["Killing Blow 1H"] = {
317590,
},
["Dueling Warlord Cosmetic Fighting"] = {
317593,
},
["[DNT] Spinning"] = {
317594,
317603,
},
["Destruição do Recipiente de Âmbar"] = {
317596,
},
["[DNT] Trap Triggered"] = {
1327938,
},
["Queima de Corpos"] = {
317615,
},
["Aprisionamento Gravitacional"] = {
317618,
317640,
},
["[DNT] Scourge Attack"] = {
317619,
317629,
},
["General Kaal derrotado"] = {
317620,
},
["Peçonha Tocada pela Gorja"] = {
317622,
317623,
317624,
317655,
317657,
},
["[DNT] Ping Egg"] = {
317633,
},
["[DNT] Cancel Scourge Attack"] = {
317636,
},
["Purificação Titânica"] = {
317647,
},
["[DNT] Cocoon"] = {
317651,
317690,
},
["Ping Summoning Controller"] = {
317654,
},
["Peçonha Insidiosa"] = {
1302621,
1302624,
1302625,
1302662,
1303478,
},
["Raiva do Corruptor"] = {
317669,
},
["Shackled Soul Area Trigger"] = {
317674,
319425,
319426,
},
["[DNT] Throw Bottle Vehicle"] = {
317677,
},
["Nuvem de Ânima"] = {
317678,
},
["Projéteis do Sino"] = {
317680,
317681,
},
["Armadilha Engatilhada"] = {
317683,
},
["[DNT] Hold Bottle"] = {
317684,
},
["[DNT] Explode"] = {
317686,
433552,
436715,
1295169,
},
["Iniciar Assalto"] = {
317687,
},
["[DNT] Cancel - Carriage Ride"] = {
317688,
},
["Correntes Necróticas"] = {
317691,
317709,
317712,
317737,
317738,
321270,
335687,
},
["Aprender Habilidade/Perícia"] = {
317692,
},
["Evocar Alma Vingativa"] = {
317694,
},
["Efeito de Ferimento"] = {
317696,
},
["Bonespike Visual"] = {
317698,
},
["Evocar Tormir"] = {
317701,
},
["[DNT] Throw Javelin"] = {
317702,
317739,
},
["Ausência de Dano de PNJ Abaixo dos Pontos% de Substituição"] = {
317703,
318002,
369446,
},
["Cipós Enredantes"] = {
317705,
},
["Projéteis Curativos Kyrianos"] = {
317714,
317715,
},
["Efeito de Ferimento no Voo"] = {
317717,
},
["Visão Velada"] = {
317719,
},
["Aplicação de Fase"] = {
317722,
317725,
},
["Feério Livre"] = {
317734,
332884,
},
["Cura do Tece-sonhos"] = {
317735,
},
["Arremesso de Caixote"] = {
317747,
321404,
},
["Puxando Vinhas"] = {
317758,
},
["Corruption Death (DNT)"] = {
317762,
},
["Reputação Ganha"] = {
317766,
},
["Salto com Zagaia"] = {
317770,
317771,
317815,
317820,
},
["Geração de Paragão"] = {
317772,
},
["[DNT] Anima State Chest"] = {
317777,
317914,
},
["Erupção Estígia"] = {
317779,
317781,
1295025,
1295261,
1295563,
},
["Ping Warbeast"] = {
317784,
},
["Alforje de Alpaca"] = {
317795,
},
["Abismo da Alma Periódico"] = {
317803,
},
["Cálamo Mágico (Sem Fala)"] = {
317809,
},
["Soul Hole Area Trigger"] = {
317810,
319427,
319428,
},
["Cipós Foicespeto"] = {
317811,
},
["Remover Vinhas Foicespeto"] = {
317812,
317813,
},
["Gatilho do Fosso"] = {
317814,
},
["Extraindo Histórias"] = {
317817,
},
["Abom Explosion Credit"] = {
317822,
},
["Cena de Explosão da Abom"] = {
317823,
},
["[DNT] Visions Food Buff"] = {
317828,
},
["[DNT] Credit - Elite Objective Complete"] = {
317831,
317833,
},
["Kill Credit: Elite Objective"] = {
317834,
},
["Instruções de Niya"] = {
317837,
},
["Florete no Lobo"] = {
317842,
},
["Lâmina Irradiante"] = {
317853,
},
["Potencialização Dracônica"] = {
317859,
},
["Sangue Roubado"] = {
317861,
},
["Cenário do Final do Aquecimento de Maldraxxus"] = {
317867,
},
["Espírito Energizado"] = {
317878,
319444,
351078,
},
["Tutorial - Mounts (DNT)"] = {
317879,
},
["Tutorial - Specs (DNT)"] = {
317881,
},
["Bênção do Caos"] = {
317885,
},
["Salto para Dest, Ancorar"] = {
317886,
},
["[DNT] Credit - War Wagon"] = {
317887,
},
["[DNT] Credit - War Wagon Objective Complete"] = {
317888,
},
["[DNT] Ping Vashj to Run Off to Ritual Site"] = {
317889,
},
["Tocar Flauta"] = {
317891,
345815,
},
["Estilhaço de Sanidade"] = {
317896,
},
["Adaga Lascapedra"] = {
317899,
},
["Beber Ampola Misteriosa"] = {
317910,
},
["Corte com Navalha"] = {
317916,
},
["Fase de Extração de Memória"] = {
317917,
},
["Colocando Aranha"] = {
317919,
317922,
317924,
},
["Rapidez Estígia"] = {
317923,
},
["[DNT] Enrage Ready"] = {
317930,
},
["[DNT] Activate Stalkers"] = {
317937,
},
["[DNT] Generic - Kyrian Cast Omni"] = {
317945,
},
["[DNT] Deactivate Stalkers"] = {
317946,
},
["Cola de Gorm"] = {
317950,
317952,
317954,
317960,
},
["[DNT] Ping Vashj to Fight Mor'Bitan"] = {
317949,
},
["Interact (Send Event) [DNT]"] = {
317953,
319580,
319928,
351855,
359771,
362591,
362989,
397361,
},
["Atirador de Feitiços"] = {
317957,
},
["Passo Lampejante"] = {
317958,
322292,
327811,
329013,
329749,
329750,
337780,
338837,
339913,
342005,
357199,
},
["Cosmetic - Explode, then Burn"] = {
317961,
},
["Tempestade Areeira"] = {
317962,
317972,
1283123,
},
["[DNT] Ping Vashj to Shoot Mor'Bitan"] = {
317964,
},
["[DNT] Spear Visual"] = {
317977,
387029,
},
["Imbuir em Ânima"] = {
317982,
},
["Tutorial - Holy Power (DNT)"] = {
317993,
317994,
},
["Guardião Inerte"] = {
317995,
},
["Evocar Rechonchudo"] = {
317996,
},
["Evocar Carlinhos"] = {
317997,
350680,
350681,
},
["Quest Launch [DNT]"] = {
318004,
416710,
},
["Desafio do Senhor da Guerra"] = {
318006,
},
["Golpe de Duelo"] = {
318007,
318012,
318023,
},
["Alma Obliterada"] = {
318010,
318011,
},
["Duel Soak Visual Area Trigger"] = {
318018,
},
["Duel Soak Visuals"] = {
318019,
318020,
},
["Lança Necrótica"] = {
318022,
},
["Coletar Ovinho"] = {
318027,
318033,
318042,
318047,
318048,
318050,
318054,
},
["Coletar Ovo"] = {
318029,
},
["Fixação de Duelo"] = {
318030,
},
["Evocar Defensor"] = {
318031,
},
["[DNT] Summon Stingers"] = {
318034,
318035,
},
["Evocar Lançador"] = {
318036,
},
["Cobertura de Duelo"] = {
318037,
},
["[DNT] Warning Bell"] = {
318041,
318043,
},
["Reservas de Ânima"] = {
318046,
321927,
},
["Summon: Quest Crypt 1 [DNT]"] = {
318053,
},
["Poder das Lâminas"] = {
318055,
318057,
},
["Summon: Quest Crypt 2 [DNT]"] = {
318056,
},
["Determinação Humilde"] = {
318058,
},
["Imunidade a Concentração"] = {
318060,
},
["[DNT] Aqir Egg"] = {
318061,
},
["Anima-Filled [DNT]"] = {
318064,
},
["Summon: Quest Crypt 3 [DNT]"] = {
318067,
},
["Summon: Quest Crypt 4 [DNT]"] = {
318072,
},
["Adormecimento"] = {
318073,
318074,
318075,
},
["Machado Profano"] = {
318080,
318081,
},
["Coração de Emeni"] = {
318082,
},
["Stone Fiend on Arm [DNT]"] = {
318083,
},
["Travessia de Dimensões"] = {
318092,
318093,
319314,
319341,
},
["[DNT] Gyrocopter Rope"] = {
318099,
},
["[DNT] Carry Incubator"] = {
318100,
},
["[DNT] Marked"] = {
318101,
},
["Summon Temel: QUEST [DNT]"] = {
318103,
},
["Ping - Marileth"] = {
318104,
},
["Véspera do Véu Alado"] = {
318105,
},
["Bênção do Príncipe Negro"] = {
318108,
},
["Anel de Necromancia"] = {
318119,
},
["Deslize Sombrio"] = {
318121,
318126,
},
["[DNT] Dark Sermon 04"] = {
318130,
},
["[DNT] Dark Sermon 05"] = {
318131,
},
["[DNT] Dark Sermon 06"] = {
318132,
},
["Bênção dos Malditos"] = {
318133,
},
["Depuração"] = {
318134,
},
["Ping Mograine"] = {
318136,
},
["[DNT] Advance Stage"] = {
318138,
},
["[DNT] Credit - Egg Hatched"] = {
318139,
},
["Cosmetic Unstable Afterimage"] = {
318142,
},
["Presa Oca de Deimorcego"] = {
318145,
},
["Matar"] = {
318147,
318204,
327772,
327774,
355269,
442424,
},
["Aura da Trompa"] = {
318153,
},
["[DNT] Credit - Yu'gaz Picked"] = {
318155,
},
["Liberar Memória"] = {
318156,
318167,
318175,
318176,
318177,
318353,
},
["[DNT] Credit - Bitey Picked"] = {
318157,
},
["[DNT] Credit - Reginald Picked"] = {
318160,
},
["[DNT] Credit - Spike Picked"] = {
318161,
},
["Dissolvedor de Insetos"] = {
318172,
319189,
},
["Bone Wing Visual"] = {
318166,
},
["[DNT] Place Meat"] = {
318168,
},
["[DNT] Ping - Beast Meat"] = {
318169,
},
["[DNT] Ping - Bug Meat"] = {
318171,
},
["[DNT] Ping - Void Meat"] = {
318182,
},
["O Caçador da Galha"] = {
318186,
},
["A Guerreira da Noite"] = {
318188,
},
["[DNT] Hop"] = {
318191,
},
["Horizonte de Eventos"] = {
319261,
1234898,
1234899,
1234900,
1234901,
1235291,
1252819,
1257711,
1257713,
1257916,
1257921,
1257922,
1257923,
1260359,
},
["[DNT] Necro Orb"] = {
318199,
},
["[DNT] Ping - Void Meat (Daily)"] = {
318200,
},
["Estouro Sagrado"] = {
318205,
318206,
},
["[DNT] Ping - Amathet Toys"] = {
318203,
},
["[DNT] Ping - Sandstone Hatchling"] = {
318209,
},
["Projétil do Estilhaço de Alma"] = {
318215,
},
["Inércia Mortífera"] = {
1250271,
1250272,
},
["[DNT] Ping - Mogu Anima"] = {
318228,
},
["Poder do Senhor da Guerra"] = {
318238,
},
["Death (DNT)"] = {
318240,
},
["Evocar Asavelada"] = {
318241,
},
["[DNT] Ping - Royal Jelly"] = {
318244,
},
["[DNT] Credit - Royal Jelly"] = {
318249,
},
["Vigia do Dano Instável"] = {
318253,
},
["Sobrecarga de Ânima"] = {
318259,
325599,
325600,
},
["Begin Conversation"] = {
318288,
318290,
318291,
318292,
},
["Bênção da Arconte"] = {
318295,
323104,
335435,
},
["Nulificar"] = {
318296,
},
["Detector de Calor"] = {
318298,
},
["Filhote de Farpassombra"] = {
318320,
318328,
318330,
},
["[DNT] Change Name - Bitey"] = {
318310,
},
["[DNT] Play RTC: Kleia's Ascension"] = {
318313,
},
["Alertar Zelek"] = {
318314,
},
["Awaken (DNT)"] = {
318318,
},
["[DNT] Minus Kill"] = {
318322,
},
["[DNT] Normal  Kill"] = {
318323,
},
["[DNT] Elite Kill"] = {
318324,
},
["[DNT] Rare Kill"] = {
318325,
},
["[DNT] Rare Elite Kill"] = {
318326,
},
["Listen to Moonberry Credit [DNT]"] = {
318331,
},
["[DNT] Credit - Training Complete"] = {
318332,
},
["[DNT] Level Up"] = {
318338,
},
["Avatar das Terras Sombrias"] = {
318339,
318342,
318344,
},
["[DNT] Generic - Kyrian Ready Omni"] = {
318343,
},
["Sunset (DNT)"] = {
318347,
},
["[DNT] Kill"] = {
318348,
},
["Fluxo de Alma"] = {
318350,
318366,
},
["Cerveja Malte do Trovão"] = {
318352,
},
["Visuals"] = {
318354,
327438,
338943,
1250483,
},
["Limpeza da Guerreira da Noite"] = {
318355,
},
["[DNT] Change Name - Yu'gaz"] = {
318356,
},
["[DNT] Change Name - Reginald"] = {
318357,
},
["[DNT] Change Name - Spike"] = {
318358,
},
["Liberando Ânima"] = {
318362,
319923,
328858,
},
["[DNT] Hatchling Dance"] = {
318372,
},
["Rastreador de Conquista de Barriga cheia no desfiladeiro"] = {
318373,
},
["Missile: Summon Manifestation (Flavor) [DNT]"] = {
318374,
},
["Periodic: Cast Missile (Flavor) [DNT]"] = {
318375,
},
["Summon Manifestation (Flavor) [DNT]"] = {
318376,
},
["Alvejamento da Seta de Âmbar"] = {
318377,
},
["Aconselhamento Qualificado de Emeni"] = {
318379,
},
["Efeito da Margem da Câmara do Coração"] = {
318380,
},
["Absorção de Carga"] = {
318382,
318383,
318395,
},
["Aconselhamento Qualificado de Marileth"] = {
318390,
},
["Fedor Imundo do Grande Verme"] = {
318391,
318619,
},
["Hálito do Além"] = {
318394,
},
["Sangue Reconstituído"] = {
318396,
},
["[DNT] Flag Daily Tracker"] = {
318398,
},
["Play Scene - Cosmetic Flavor"] = {
318399,
},
["Aconselhamento Qualificado de Are'lon"] = {
318400,
},
["Cosmetic - Stoneskin - Gargoyle"] = {
318401,
},
["Empurrar Carrinho de Mão"] = {
318403,
352558,
1255304,
},
["Pancada Amaciante"] = {
318406,
},
["Sussurros Dissonantes"] = {
318491,
},
["Poção Verde"] = {
318425,
409636,
},
["Sopamim"] = {
318426,
318987,
},
["[DNT] Gateway to Beyond"] = {
318533,
},
["[DNT] Portal Cast Enabled"] = {
318535,
},
["[DNT] Jump Out"] = {
318545,
},
["Exibição Particular"] = {
318546,
},
["Deixar Incubadora"] = {
318549,
},
["Mutação Vil'thik"] = {
318550,
},
["Lança de Ânima"] = {
318563,
318577,
318578,
318599,
318703,
318885,
318903,
318914,
319345,
332918,
332980,
332988,
},
["Caça a Raposa"] = {
318582,
},
["Jatos da Tubulação"] = {
318587,
},
["O Plano"] = {
318591,
},
["Proclamação Torpe"] = {
326417,
},
["Andar 6"] = {
318624,
},
["Andar 11"] = {
318627,
},
["Andar 16"] = {
318628,
},
["Evocar Paranomos"] = {
318633,
},
["Lacaios!"] = {
318634,
318936,
348772,
},
["Evocar Pegagita"] = {
318637,
},
["Evocar Bobo"] = {
318639,
},
["Evocar  Rasgão"] = {
318642,
},
["Piso 1"] = {
318648,
},
["Carinha Escorregadio"] = {
318679,
},
["Patife!"] = {
318680,
442414,
442415,
1281715,
},
["Tropeçou"] = {
318685,
},
["Pegar Reni"] = {
318692,
318693,
},
["[DNT] Curling"] = {
318695,
},
["[DNT] Immune To Bolster"] = {
318696,
},
["Ódio Voraz"] = {
318706,
318811,
318816,
318837,
318845,
319057,
319115,
319476,
},
["Dar Sinal a Paranomos"] = {
318709,
318719,
},
["Potencialização de Ânima"] = {
318718,
},
["Pegue essa Raposa!"] = {
318722,
318726,
318733,
318802,
318803,
318882,
318883,
},
["Chamar Pegagita"] = {
318731,
318732,
318749,
318750,
},
["Cronômetro da Fuga"] = {
318735,
},
["Cancelar Caça a Raposa"] = {
318752,
},
["Perseguir Rato"] = {
318753,
},
["Chamar o Bobo"] = {
318756,
318757,
},
["Geração do Psicófago"] = {
318766,
318767,
},
["Coletar Ânima"] = {
318776,
318778,
322476,
},
["Ghostly Cosmetic (Hover, Allow While Dead)"] = {
318781,
},
["Fogo-fátuo de Ânima"] = {
318792,
},
["Cancel All Maintain Summons/Despawn Personal Phase [DNT]"] = {
318794,
},
["Talho de Lâmina"] = {
318796,
},
["Erguer Espectros"] = {
318798,
330788,
},
["Gume Talhante"] = {
318807,
},
["Portal para o Paraíso"] = {
318820,
},
["Clareira Etérea"] = {
318826,
},
["Golpes Irrompentes"] = {
318835,
318841,
318857,
},
["Cosmetic Summon In Gargoyle Male"] = {
318858,
324237,
344872,
},
["Escudo Voraz"] = {
318860,
},
["Moscas Persistentes"] = {
318862,
},
["Fedor Imundo do Além"] = {
318872,
},
["Passiva Oculta de Reni"] = {
318886,
},
["Lampejo de Reni"] = {
318887,
},
["Você É Interessante"] = {
318902,
318904,
},
["Bumelâmina"] = {
318911,
318979,
318992,
},
["Espírito Agarrador"] = {
318924,
318925,
},
["Autoteleporte do Espírito Agarrador"] = {
318928,
},
["Traquinagens Vulpinas"] = {
318939,
},
["Lâmina do Pecado"] = {
319009,
},
["Arroto Purulento"] = {
334927,
},
["Próximo Reino!"] = {
318953,
},
["Seletor de Habilidade"] = {
318954,
},
["Mansão dos Lacaios"] = {
318959,
},
["Matéria Escura"] = {
1230978,
1230979,
1230988,
1231003,
1253616,
},
["Punho de Krengaath"] = {
318988,
318996,
318997,
319077,
319087,
319088,
319092,
319093,
319094,
319095,
319096,
},
["Aura Simulada de Punho de Krengaath"] = {
318989,
},
["Armadura da Garra Letal"] = {
318998,
},
["Voz do Carcereiro"] = {
319000,
},
["Mergulho Voraz"] = {
319002,
319014,
1245404,
1245406,
1245839,
1248151,
1248153,
1257693,
1259403,
1259824,
},
["Frenesi Desesperado"] = {
319011,
},
["Passo Enevoado"] = {
319012,
337887,
},
["[DNT] Burrow"] = {
319018,
319024,
319025,
},
["Exúvia Regenerativa"] = {
319021,
},
["Rajada Negra"] = {
319026,
357192,
},
["Estocada Aprimorada"] = {
319032,
},
["Socar Árvore"] = {
319034,
},
["[DNT] Mustered Wagon"] = {
319036,
},
["[DNT] Mustering"] = {
319037,
},
["Pesos de Elétio"] = {
319041,
347968,
},
["Ler Pedra de Pecado da Inquisidora Estélia"] = {
319043,
},
["Gorgoa"] = {
319044,
326951,
},
["Ler a Pedra de Pecado do Inquisidor Vilhelme"] = {
319049,
},
["Evocar Alma Vencida"] = {
319052,
},
["Véu de Elétio"] = {
319056,
356954,
},
["Andar 21"] = {
319060,
},
["Andar 26"] = {
319061,
},
["[DNT] Credit Check"] = {
319062,
319072,
},
["Veneno Ferino Aprimorado"] = {
319066,
},
["[DNT] Willowblossom Gossip Convo 1"] = {
319067,
},
["[DNT] Willowblossom Gossip Convo 2"] = {
319068,
},
["[DNT] Willowblossom Gossip Convo 3"] = {
319069,
},
["[DNT] Willowblossom Combat Convo 1"] = {
319073,
},
["[DNT] Willowblossom Combat Convo 2"] = {
319074,
},
["[DNT] Create Tonal Mallet"] = {
319075,
},
["Reproduzir Cena: Dinheiro Fácil"] = {
319081,
347682,
},
["Rebelde Alanegra"] = {
319083,
321933,
321941,
328220,
},
["Chamariz de Bruma"] = {
319085,
319086,
319089,
},
["Lightspawn Freed (DNT)"] = {
319108,
},
["Combinando"] = {
1242050,
},
["Speak with Alexstrasza Credit"] = {
319114,
},
["[DNT] Ping - Watcher Doors Closing"] = {
319116,
},
["Executor Litonato Dormente"] = {
319118,
},
["Construction Window: Stoneborn Executor [DNT]"] = {
319119,
},
["Dummy [DNT]"] = {
319121,
321423,
413019,
1284128,
1284181,
1284760,
1284761,
1284762,
1284763,
1284764,
1284765,
1284766,
1284767,
1284768,
1284769,
1284770,
1284771,
1284772,
1284773,
1284774,
1285703,
1302798,
1302799,
},
["Contribute Anima [DNT]"] = {
319122,
},
["Ping Alexstrasza for RP"] = {
319123,
},
["[DNT] Wielding Fearbreaker"] = {
319130,
},
["Cancelar Ala do Ensopado"] = {
319133,
},
["Light Ritual (DNT)"] = {
319137,
},
["Override: Inquisitor Stelia [DNT]"] = {
319143,
},
["Alma Preso pelo Ácaro"] = {
319144,
},
["Teleporte para o Ácaro"] = {
319146,
},
["Ping Varlassen 1"] = {
319154,
},
["Impacto de Ânima"] = {
319155,
319156,
353592,
364194,
368731,
},
["Ask for Secret Credit"] = {
319159,
},
["[DNT] Cancel Convo - Uldir Diagnostic"] = {
319161,
},
["[DNT] Cancel Convo - Network Diagnostics"] = {
319162,
},
["[DNT] Cancel Convo - Uldaman Diagnostics"] = {
319163,
},
["[DNT] Cancel Convo - Ulduar Diagnostics"] = {
319164,
},
["[DNT] Cancel Convo - Chamber Intro"] = {
319165,
},
["Return with Book Credit"] = {
319166,
},
["Cancelar Gatilho de Repulsão"] = {
319169,
},
["[DNT] Titan Channel"] = {
319170,
},
["Countercurse Channel Done credit"] = {
319176,
},
["Lançar Contramaldição"] = {
319177,
345021,
345227,
},
["Cosmetic Glow"] = {
319179,
},
["Canalizar Portal"] = {
319180,
319183,
1241576,
1268963,
},
["Realizar Contramaldição!"] = {
319181,
},
["[DNT] Generic - Dark Kyrian Drain Beam Channel on Stalkers"] = {
319182,
},
["Rugido Petrificante"] = {
319186,
},
["Feixe Devorador"] = {
319193,
319436,
},
["Kill Credit: Destroy Statue [DNT]"] = {
319195,
388737,
},
["Kill Credit: Dig Dirt [DNT]"] = {
319196,
},
["Kill Credit: Destroy Planks 2 [DNT]"] = {
319198,
},
["Kill Credit: Destroy Planks 3 [DNT]"] = {
319200,
},
["Kill Credit: Open Shutters [DNT]"] = {
319201,
319396,
},
["Conversa Acabar com Eles do Meu Jeito"] = {
319202,
},
["Kill Credit: Light Candle 1 [DNT]"] = {
319203,
},
["Kill Credit: Light Candle 2 [DNT]"] = {
319204,
},
["Kill Credit: Light Candle 3 [DNT]"] = {
319205,
},
["Difusor de Elétio"] = {
319206,
347969,
356851,
},
["Cinza Petrificante"] = {
319207,
},
["Voz Reconfortante"] = {
319211,
},
["Crisálida Potencializada"] = {
319213,
},
["Cuidador de Casulos"] = {
350041,
},
["Tutorial -  Remind Use Item"] = {
319220,
},
["Estouro de Purpurina"] = {
319400,
},
["Projétil Sequencial do Grito Petrificante"] = {
319225,
},
["Invocação Irascível"] = {
319229,
},
["Pacto Profano"] = {
319230,
319232,
319255,
},
["[DNT] Scene - Restart Forge"] = {
319242,
319888,
320205,
320206,
},
["Sifonar Raiva"] = {
319490,
},
["Kill Credit: Light Candle 4 [DNT]"] = {
319252,
},
["Feixe de Atração"] = {
319254,
},
["Ping Bunny + Update Phase [DNT]"] = {
319256,
},
["Desarmar Contramedida"] = {
319257,
},
["[DNT] Cancel - Webbed"] = {
319263,
},
["[DNT] Magni Exclusion"] = {
319264,
319265,
},
["Evento de Repulsão de Atração"] = {
319267,
},
["Focinheira de Elétio"] = {
319276,
},
["Veterano da Quarta Guerra"] = {
319278,
},
["Alambique de Elétio"] = {
319279,
},
["Sinalizador de Elétio"] = {
319280,
},
["Cabaça Vital de Elétio"] = {
319281,
},
["Generic Dust Poof Visual - Charge or Leap arrival Visual"] = {
319283,
},
["Lágrima de Elétio"] = {
319285,
},
["Lanterna de Elétio"] = {
319287,
},
["Incensário de Elétio"] = {
319288,
},
["Absorção Anímica"] = {
319291,
},
["[DNT] Scene - Uldum Intro"] = {
319299,
319302,
319303,
},
["Ping Varlassen 2"] = {
319300,
},
["Conferidor do Círculo de Cogumelos"] = {
319301,
},
["Evocar Macabro"] = {
319306,
},
["Kill Credit: End of the Road"] = {
319313,
},
["Rosa da Meia-noite"] = {
319315,
},
["Energia Anímica"] = {
319316,
},
["[DNT] Credit - Zan-Tien Lore"] = {
319317,
},
["[DNT] Credit - Dokani Lore"] = {
319318,
},
["[DNT] Credit - Baruk Lore"] = {
319319,
},
["[DNT] Credit - Rajani Lore"] = {
319320,
},
["[DNT] Event - Serpent Masters Read"] = {
319321,
319329,
},
["[DNT] Event - Will of Stone Read"] = {
319322,
319331,
},
["[DNT] Event - Power Through Blood Read"] = {
319323,
319330,
},
["[DNT] Event - Origins Read"] = {
319324,
319332,
},
["Matriarca Aparece"] = {
319333,
319378,
319379,
},
["Cancelar Matriarca"] = {
319337,
},
["[DNT] Blood Casting"] = {
319338,
},
["[DNT] Blood Channel"] = {
319339,
},
["[DNT] Channel Lightning"] = {
319340,
},
["[DNT] Subjugation"] = {
319342,
},
["Reencarnação Aprimorada"] = {
319352,
},
["[DNT] Phalynx Transform"] = {
319358,
},
["Kill Credit: Find Fragment [DNT]"] = {
319359,
359612,
},
["Test  AOE Sinstone Golem Spell"] = {
319360,
319362,
},
["Evocar Graw'uhdo"] = {
319361,
},
["Plantando Cogumelo"] = {
319368,
},
["[DNT] Mirror Bunny Ping"] = {
319377,
},
["[DNT] Teleport - Back to Palace"] = {
319381,
},
["[DNT] Generic - Dark Kyrian Beam Channel Omni on Stalkers"] = {
319382,
},
["Saindo..."] = {
319387,
},
["Fórmula de Dissecação"] = {
319388,
319418,
},
["Ping Tizo"] = {
319389,
},
["Kill Credit: Destroy Planks 1 [DNT]"] = {
319393,
},
["Destruição do Caos"] = {
319402,
},
["[DNT] Scene - Restart Engine"] = {
319405,
319410,
319413,
},
["Pecado Coalescido"] = {
319406,
},
["Rakheo Area Trigger"] = {
319407,
},
["Faesto, Gênese dos Éons"] = {
319408,
319590,
319901,
320241,
334043,
348164,
},
["Andar 31"] = {
319412,
},
["[DNT] Javelin Throw"] = {
319415,
},
["Mordidas Bruxuleantes"] = {
319429,
319536,
},
["[DNT] POI Prereq"] = {
319430,
},
["Copy Appearance"] = {
319431,
319542,
},
["Cosmetic Transform: Revendreth Statues"] = {
319433,
},
["Cosmetic Cancel All Stoneborn Transforms"] = {
319434,
},
["Casca Desalmada"] = {
319435,
},
["Invisível e Espreitador"] = {
319437,
319461,
},
["Evocar Convulsio Mortis"] = {
319438,
},
["Garrassangre"] = {
319439,
},
["Trap Triggered"] = {
319446,
354273,
},
["[DNT] Ping - Reset Gossip"] = {
319448,
},
["Temporizador do Controlador de Espeto"] = {
319450,
319464,
319468,
319577,
319833,
331555,
331559,
331563,
},
["Espeto"] = {
319452,
319455,
319469,
319837,
378757,
},
["[DNT] Suppress Gossip"] = {
319453,
},
["Chamado do Druida Ancião"] = {
426784,
426790,
},
["Puxão na Gavinha"] = {
319456,
},
["[DNT] Ping - Questline Complete"] = {
319458,
},
["Comment Ping Emeni"] = {
319462,
},
["Pulso de Combate de Dionae"] = {
319463,
319467,
319471,
},
["Iniciar Cenário do Final de Maldraxxus"] = {
319466,
},
["[DNT] Reset Names"] = {
319472,
},
["[DNT] Ping - Mount Up"] = {
319474,
},
["Clemência dos Perjuros"] = {
319475,
},
["Geração de Chefe - Apenas som"] = {
319486,
},
["Ping Dredgers [DNT]"] = {
319491,
},
["Uprooting Creature - Uprooting [DNT]"] = {
319492,
},
["Olho do Carcereiro: Grau Atual 00"] = {
319493,
},
["Olho do Carcereiro: Grau Atual 01"] = {
319494,
},
["Olho do Carcereiro: Grau Atual 02"] = {
319495,
},
["Olho do Carcereiro: Grau Atual 03"] = {
319496,
},
["Uprooting Creature - Cleanup [DNT]"] = {
319498,
},
["Dummy Bat Hanging Anim"] = {
319499,
},
["Olho do Carcereiro: Grau Atual 04"] = {
319503,
},
["Esfolamento Meticuloso"] = {
319508,
319511,
322776,
322792,
},
["Morte da Matriarca"] = {
319512,
},
["Anomalia Desconhecida"] = {
319513,
319520,
},
["Sifão de Ódio"] = {
319514,
},
["[DNT] See Mikanikos Hammer"] = {
319516,
},
["Uprooting Creature - Complete [DNT]"] = {
319518,
},
["Sair da Batalha"] = {
319523,
},
["Arremessar Martelo Kyriano"] = {
319525,
},
["Evocação Periódica de Atacantes"] = {
319527,
319530,
336765,
336766,
},
["[DNT] Summon Kyrian"] = {
319528,
321429,
321430,
321431,
325592,
325598,
330787,
331002,
335065,
335066,
339462,
},
["Sombrio (Necromântico)"] = {
319540,
},
["Rajada de Asas"] = {
319541,
319559,
319569,
374797,
390861,
466820,
},
["Cálice Transbordante"] = {
319544,
336839,
},
["[DNT] Kill Credit: Vesper"] = {
319550,
},
["Clima da Tempestade de Poeira"] = {
319554,
},
["Construir Barricada Improvisada"] = {
319556,
},
["Barricada"] = {
319557,
1301577,
1301578,
1301579,
1301580,
1301582,
1301583,
1301584,
1301585,
},
["Martelo de Dragador"] = {
319565,
},
["Override: Inquisitor Vilhelm [DNT]"] = {
319570,
},
["Communing channel done credit"] = {
319578,
},
["Busca por Presa de Ânima"] = {
319579,
319582,
},
["[DNT] Countdown"] = {
319581,
344064,
416721,
},
["[DNT] Grant Supplies"] = {
319587,
319596,
},
["Eject All Players [DNT]"] = {
319588,
},
["Salto Estilhaçador de Pedra"] = {
319941,
319962,
},
["[DNT] Talking Heads 01"] = {
319593,
},
["[DNT] Talking Heads 02"] = {
319594,
327153,
},
["[DNT] Talking Heads 03"] = {
319595,
327157,
},
["Sacrificado para N'Zoth"] = {
319601,
},
["Desbloquear Atalho"] = {
319605,
319649,
},
["Shortcut - Floor 11"] = {
319607,
},
["[DNT] Fade to White"] = {
319612,
342205,
351497,
},
["[DNT] Fade From White"] = {
319613,
325536,
},
["[DNT] Completion Dummy Ping"] = {
319615,
},
["Energização de Escalon"] = {
319616,
},
["Armadilha de Deslocamento"] = {
319619,
319627,
319634,
319636,
320155,
320183,
334199,
},
["[DNT] Paralytic Toxin"] = {
319621,
},
["Realinhamento da Mira da Maldracita"] = {
319622,
},
["Andar Mais Alto"] = {
319624,
},
["Parasita Fantasmagórico"] = {
473577,
},
["Hide Death Knights (DNT)"] = {
319630,
},
["Summon Shandris (DNT)"] = {
319631,
319635,
320110,
320111,
320119,
323677,
323678,
},
["AdE com Morte Instantânea"] = {
319638,
332910,
},
["[DNT] Anima Ward Ping"] = {
319640,
},
["Teleport to Ledge [DNT]"] = {
319641,
},
["Door of Shadows Teleport Visuals [DNT]"] = {
319642,
},
["Reflexos Empíreos"] = {
319644,
},
["[DNT] Gauntlet Right"] = {
319647,
},
["Barganha do Corretor"] = {
319648,
},
["Cabeçada Cruel"] = {
319650,
},
["Carry Sinstone Medium 3 [DNT]"] = {
319656,
},
["[DNT] Gauntlet Left"] = {
319658,
},
["[DNT] Breastplate"] = {
319659,
},
["[DNT] Neckplate"] = {
319660,
},
["Ignorar Cor da Barra de Energia (Azul)"] = {
319662,
},
["[DNT] Credit - Minus Kill"] = {
319665,
},
["[DNT] Transition to Boss Phase"] = {
319667,
319670,
327424,
},
["[DNT] Transition To Boss Phase"] = {
319668,
},
["Projétil de Poder Subjugador"] = {
319673,
332357,
},
["AICast: Despawn Personal Phase [DNT]"] = {
319675,
340697,
353003,
},
["Atordoado e Nocauteado"] = {
319680,
},
["Blocker: No Phase Aura"] = {
319681,
},
["8.3 N'Zoth Raid - Obsidian Destroyer - Boss - [INTERNAL] Damage Add - 01 Damage - TJS"] = {
319683,
},
["Essência Viva"] = {
319684,
330470,
},
["[DNT] Fearstalker Slain By Accuser"] = {
319700,
},
["Torrente de Sangue"] = {
326389,
},
["[DNT] Place Crystal"] = {
319704,
},
["[DNT] Red Shadowy Effect"] = {
319705,
},
["[DNT] Sabotage Obelisk"] = {
319708,
},
["Bote Escaramuçador"] = {
319711,
319714,
},
["Investida de Jaganata"] = {
319713,
319715,
319718,
},
["Estouro da Guerreira da Noite"] = {
319716,
320052,
349950,
355272,
},
["Salto da Gorja para Cócirus"] = {
319721,
319722,
328867,
328941,
348311,
350000,
350001,
350004,
},
["Projeção Maculada"] = {
319723,
},
["[DNT] Generic - Kyrian Impact"] = {
319725,
},
["[DNT] Eridia Conversation"] = {
319726,
},
["Rugido Empíreo"] = {
319727,
},
["Reverse Cast: Drain Anima [DNT]"] = {
319730,
},
["[DNT] HoO Interior"] = {
319731,
},
["Corpo de Visgo Vivo"] = {
319732,
324366,
324377,
},
["Chamado de Pedra"] = {
319733,
319734,
},
["[DNT] Activate Obelisk"] = {
319736,
},
["Evocar o Domagorm Tizo"] = {
319740,
},
["Luz Refletida"] = {
319742,
319771,
319772,
321411,
321493,
},
["[DNT] Rendle Work on Gargon"] = {
319747,
319748,
},
["CH03 Personal Phase"] = {
319750,
},
["Salto da Gorja para Campos da Tormenta"] = {
319751,
319752,
},
["Salto da Gorja para Crisol dos Malditos"] = {
319754,
319756,
},
["Entrada do Condutor Eficiente"] = {
319755,
},
["Entrada do Conduíte de Sobrevivência"] = {
319757,
},
["Entrada do Conduíte Utilitário"] = {
319758,
},
["[DNT] Cancel Conversation"] = {
338602,
345190,
361131,
361862,
363803,
364056,
364260,
365079,
366481,
366482,
366483,
366485,
366487,
366502,
366568,
366569,
366570,
366572,
366761,
366772,
366783,
368752,
368834,
369228,
369441,
369449,
370116,
371474,
371481,
373697,
373719,
373847,
374078,
374435,
374464,
374843,
383324,
383360,
383966,
392857,
392975,
394360,
394374,
394510,
394511,
396837,
397345,
397944,
399955,
400560,
403055,
403343,
403572,
403581,
404081,
408240,
440690,
440692,
440693,
463400,
464254,
1221546,
1221547,
1221548,
1221669,
1224336,
1224361,
1224687,
1235103,
1236672,
1236673,
},
["Controlador do Perambulador da Mascote"] = {
319762,
},
["ForceCast: Conversation 1 [DNT]"] = {
319763,
},
["Conversation 1 [DNT]"] = {
319764,
},
["Olho do Carcereiro: Adicionar Pontos"] = {
319766,
319769,
335346,
335348,
335350,
335352,
335353,
340449,
343018,
345040,
345049,
345603,
347464,
347465,
347466,
347467,
347468,
347469,
347470,
347471,
347472,
347473,
347474,
347475,
347476,
347477,
347478,
347479,
348182,
348183,
348594,
354832,
},
["Start Private Conversation [DNT]"] = {
319767,
},
["Chamar Visgo"] = {
324459,
324490,
326247,
326273,
327067,
327224,
327228,
327587,
327600,
327605,
327614,
333417,
333418,
333419,
1255703,
1255705,
},
["Convergir"] = {
319779,
},
["Consumir Visgo"] = {
319780,
},
["[DNT] Sin'dane Ping"] = {
319784,
},
["Night Warrior Charge (DNT)"] = {
319785,
},
["Empowered Visuals Only [DNT]"] = {
319810,
},
["Na Fenda"] = {
319818,
},
["Mordida Régia"] = {
319821,
},
["Proteção do Lorde Camarista"] = {
319823,
},
["[DNT] Play RTC: Workshop Move Out"] = {
319824,
},
["Espeto de Metal"] = {
319834,
319838,
331554,
331558,
331562,
},
["[DNT] Credit - Banner Interact"] = {
319839,
},
["[DNT] Credit - Zara'thik War Banner"] = {
319841,
},
["Ping Breach Controller"] = {
319842,
},
["Terra dos Mortos"] = {
319887,
},
["Estado da Barreira de Almas"] = {
319884,
},
["Ping Breach Members"] = {
319885,
},
["Rechace d'Alma"] = {
319886,
},
["Tainted Anima Crystal Ping"] = {
319893,
},
["Projétil de Drenagem de Ânima Maculada"] = {
319896,
},
["Substituição de Ataque Automático"] = {
319905,
320578,
320590,
},
["Sopro de Ânima"] = {
319917,
},
["Visão do Pecado"] = {
319911,
},
["Abominação Descosturada"] = {
320406,
},
["Teleporte Especular: Santuário dos Loucos"] = {
319932,
},
["Transformação do Cristal de Ânima Maculado"] = {
319933,
},
["[DNT] Teleport: Dredhaven"] = {
319934,
},
["Projeção de Ânima"] = {
319937,
323728,
},
["Retratar Gul'dan"] = {
319945,
},
["Test Jump Up"] = {
319946,
},
["Tempestade de Shurikens Aprimorada"] = {
319951,
},
["Void Control <NYI>"] = {
319953,
},
["Lançamento Reverso de Montaria Assento 2"] = {
319955,
320318,
364983,
},
["[DNT] Diffuse Flower"] = {
319961,
},
["Mirror Teleport: The Shrouded Asylum - 1b"] = {
319963,
},
["Entrar no Cenário"] = {
319964,
341823,
434492,
},
["Frenesi Deslindante"] = {
319966,
363027,
363028,
},
["[DNT] Collect Rune of Adroit Ingenuity"] = {
319967,
},
["Controlador de Tesouro"] = {
319968,
},
["[DNT] Ping Plague Deviser to Say Goodbye (First Location)"] = {
319971,
},
["Flor Difusora"] = {
319972,
},
["Sobreposição de Longo Alcance"] = {
319985,
},
["Mordida Fétida"] = {
323885,
},
["Drum Cosmetic"] = {
319999,
},
["Cutilada Sinistra"] = {
320002,
},
["Skeletal Archer Cosmetics"] = {
320024,
},
["[DNT] Cosmetic Boss Channel"] = {
320025,
},
["Reanimado"] = {
320026,
412468,
},
["Death's Door (DNT)"] = {
320027,
338598,
},
["Treasure Key Placeholder"] = {
320031,
320032,
},
["Chama do Conhecimento"] = {
320033,
},
["Barreira Necromântica"] = {
320036,
},
["Ilusão Luzente"] = {
320041,
320071,
320077,
320078,
320098,
320134,
320773,
320776,
},
["[DNT] Anima Barrier"] = {
320042,
},
["[DNT] Barrier Periodic"] = {
320044,
},
["Incorporação de Ânima"] = {
320046,
},
["[DNT] Anima Missile"] = {
320047,
357133,
357134,
},
["Poder da Guerreira da Noite"] = {
320049,
349949,
355270,
355442,
},
["Trancado"] = {
320051,
320172,
320173,
320457,
320458,
320459,
320460,
320482,
352837,
352884,
355276,
355277,
355278,
1237384,
1303092,
1303301,
1303306,
1303307,
1303311,
1303312,
1303313,
1303314,
1303972,
1308919,
1309193,
1310203,
},
["Monitor"] = {
320054,
398048,
1218374,
1220409,
1296364,
1296365,
},
["Vazamento Tóxico"] = {
320066,
320068,
329603,
},
["Cura da Guerreira da Noite"] = {
320064,
349951,
355273,
},
["Return [DNT]"] = {
320073,
338859,
339077,
339078,
339082,
339083,
339084,
339085,
339086,
339087,
339088,
339089,
1241968,
},
["Oribos - Portal Entre Andares - Cima - Norte"] = {
320074,
},
["Oribos - Portal Entre Andares - Baixo - Norte"] = {
320083,
},
["Shandris Joins (DNT)"] = {
320086,
},
["Tyrande Joins (DNT)"] = {
320087,
},
["[DNT] Paragon Shield Channel"] = {
320088,
},
["Teleporte: Área A"] = {
320089,
},
["Vórtice de Aço"] = {
320091,
320094,
320095,
324082,
},
["Grande Chifre do Runicervo"] = {
320092,
320096,
},
["Sangue e Glória"] = {
320102,
320112,
320114,
320287,
},
["Condutor de Almas"] = {
320108,
320118,
},
["Pegar Chave"] = {
320109,
},
["Gosma Irrompente"] = {
320113,
320115,
334579,
341593,
341595,
343999,
344000,
},
["Forma de Bruma"] = {
320116,
},
["Colocar Jogadores na Arena"] = {
320117,
320315,
320316,
320330,
},
["Visgo Injetado"] = {
320129,
},
["Magia Por Toda Parte"] = {
320122,
},
["[DNT] Spell Visual - Necro Casting"] = {
320124,
},
["[DNT] Has Spear"] = {
320126,
},
["Arroz de Festa"] = {
320127,
320209,
},
["Arrotar Lodo"] = {
320138,
320159,
320161,
320163,
320368,
320369,
320373,
320375,
343667,
343668,
343669,
343670,
},
["Serra Elétrica"] = {
320144,
320145,
330434,
450580,
452715,
452716,
1214653,
},
["PvP Mechanic Dueling Ring Area Trigger"] = {
320149,
},
["[DNT] Flavor Area Trigger"] = {
320151,
},
["Jogar Serra Elétrica"] = {
320168,
326523,
326536,
},
["Summon Garrick - Combat Training (DNT)"] = {
320175,
},
["Olho do Carcereiro: Evocar Canaz-sombra Maléfico"] = {
320176,
},
["Olho do Carcereiro: Evocar Sentinela Górjura"] = {
320181,
},
["Olho do Carcereiro: Evocar Espreitador Górjuro"] = {
320189,
},
["Olho do Carcereiro: Evocar Tece-almas Górjuro"] = {
320190,
},
["Olho do Carcereiro: Evocar Guarda Górjuro"] = {
320191,
},
["Olho do Carcereiro: Evocar Inquisidor Górjuro"] = {
320192,
},
["Olho do Carcereiro: Evocar Agrilhoador Górjuro"] = {
320193,
},
["[DNT] Cosmetic Kyrian Melee Periodic"] = {
320194,
},
["Olho do Carcereiro: Guardanegra Górjura"] = {
320195,
},
["[DNT] Cosmetic Kyrian Melee Faked Attack"] = {
320198,
},
["[DNT] Cosmetic Kyrian Melee Faked Combo"] = {
320199,
},
["Agulha Suturítica"] = {
320200,
334487,
},
["Olho do Carcereiro: Evocar Causamortis Ankoros"] = {
320201,
},
["Olho do Carcereiro: Evocar Grallox"] = {
320202,
},
["Olho do Carcereiro: Evocar Interceptador Blieforn"] = {
320203,
},
["Summon Garrick - (STM)"] = {
320211,
},
["Necrosseta"] = {
320214,
339223,
342358,
1254433,
},
["Gormíneo Explosivo"] = {
320215,
},
["Checking Main Ability Used (DNT)"] = {
320220,
},
["Tutorial - Check Resource"] = {
320222,
},
["Tutorial - Player Has Enough Points (DNT)"] = {
320223,
},
["Dissolução de Casulo"] = {
320228,
320231,
},
["Aggro Ping [DNT]"] = {
320233,
},
["Cria de Devorador"] = {
320236,
320237,
331258,
368559,
},
["Stacking Test 1"] = {
320238,
},
["[DNT] Kill Mor'Bitan -- AOE"] = {
320239,
},
["Stacking Test 2"] = {
320240,
},
["[DNT] Remove Phaestus"] = {
320242,
},
["Visgo Gosmento"] = {
320255,
320256,
320263,
320282,
320283,
320290,
320778,
343918,
},
["O Golpe Final"] = {
320245,
347594,
},
["Combat Pt 2 Base Tutorial - Point System Start"] = {
320246,
},
["Combat Tutorial Pt 2 - Ability Reminder"] = {
320247,
},
["Combat Tutorial Pt 2 - Clear Tutorials"] = {
320250,
},
["Combat Tutorial Pt 2 - Point Usage Reminder"] = {
320251,
},
["Combat Tutorial Pt 2 - Tutorial Finished"] = {
320260,
},
["Mecânica JxJ - Expurgar Penalidades"] = {
320265,
},
["Comment Ping Vashj"] = {
320270,
},
["Armadilha de Deslocamento - DEPURAÇÃO"] = {
320271,
320275,
},
["Paul's Test Spell"] = {
320273,
},
["Check Player Class, Change Trigger (DNT)"] = {
320274,
},
["Tutorial - Check Combo Points"] = {
320284,
},
["Esmagar Visgo"] = {
320286,
320777,
343674,
344002,
},
["Segurar Lanterna de Ânima"] = {
320288,
329000,
333398,
},
["Rogue - Eviscerate Proc (DNT)"] = {
320289,
},
["Comunhão com a Morte"] = {
342360,
},
["Gerar Runas"] = {
320295,
376722,
},
["Ossos Pingando"] = {
320309,
},
["Campo dos Sonhos"] = {
320302,
},
["Lança de Calíope"] = {
320311,
},
["Raiva Engolida"] = {
320313,
},
["Pó da Sorte"] = {
320322,
320401,
},
["Comment Ping Helpers"] = {
320323,
},
["Garrick Charge to Dest (DNT)"] = {
320324,
},
["Charge Check (DNT)"] = {
320325,
320595,
320597,
},
["Onda de Impacto Deslocada"] = {
320326,
320327,
324090,
},
["Ping - Ardenweald Approach"] = {
320339,
},
["Warrior - Charge Proc (DNT)"] = {
320340,
320344,
},
["Despertar Criação"] = {
320358,
334612,
348371,
},
["Interrupção Aprimorada"] = {
320361,
},
["[DNT] Upstairs"] = {
320371,
355555,
},
["[DNT] Downstairs"] = {
320372,
355556,
},
["Proteção Aprimorada (NYI)"] = {
320383,
},
["Combat Tutorial Pt 2 - Rage (DNT)"] = {
320385,
},
["Glaives Ricocheteantes"] = {
320386,
},
["Glaive Perfeitamente Balanceada"] = {
320387,
},
["Tutorial de Combate Pt 2 - Lembrete de Raiva"] = {
320388,
},
["[DNT] Stewards Riding Bron"] = {
320389,
320395,
320396,
320399,
},
["Slam Check (DNT)"] = {
320394,
},
["Coberto de Visgo"] = {
346524,
410190,
410193,
462249,
},
["[DNT] Right Chains"] = {
320403,
},
["Ping Passenger 2"] = {
320404,
},
["[DNT] Left Chains"] = {
320410,
},
["[DNT] Chain Ping"] = {
320411,
320414,
},
["Visual de Matar"] = {
320415,
},
["Rastro Ardente"] = {
320416,
},
["Signo da Aflição Aprimorado"] = {
320418,
},
["Ímpeto do Caos"] = {
320421,
427793,
428160,
428393,
},
["Ping - Whisper Vyn"] = {
320423,
},
["Remover Destroços"] = {
320425,
},
["Ping - Bone Growth"] = {
320432,
},
["Usando Catalisador"] = {
320433,
},
["Ping - Angier"] = {
320434,
},
["Ping - Xennir"] = {
320435,
},
["Ping - Wig'nit"] = {
320436,
},
["Ping - Guard Talk"] = {
320454,
320855,
},
["Trinchar Tendão"] = {
320463,
323793,
},
["_JKL - Spell Visual Scene Script Test"] = {
320469,
},
["Gerar Alavancas"] = {
320471,
376655,
1283771,
},
["Alavanca"] = {
320475,
320477,
324356,
324373,
418471,
418472,
418473,
1283775,
1283776,
},
["Cambaleado"] = {
320480,
409599,
410699,
},
["[DNT] Hold Broom"] = {
320533,
},
["Santo da Pedra Oca"] = {
320559,
},
["AICast: Hollow Rock Disguise [DNT]"] = {
320565,
},
["Skip Engine of Nalak'sha Scenario [DNT]"] = {
320570,
},
["Skip Halls of Origination Scenario [DNT]"] = {
320572,
},
["[DNT] Summon Trigger"] = {
320575,
},
["Amigueza do Cabeça-de-pedra"] = {
320577,
},
["Liberte-me (Queda)"] = {
320579,
339199,
},
["Create Light Snack [DNT]"] = {
320581,
},
["Charge Knockback (DNT)"] = {
320583,
320585,
320605,
320767,
},
["[DNT] Spell Visual - Necromancer Channeling"] = {
320584,
336780,
},
["Penas de Larião"] = {
320588,
},
["Arremessar Carne"] = {
334747,
1273082,
1273083,
1291387,
},
["Enxame de Inimigos"] = {
320592,
427024,
},
["Vômito Esguichante"] = {
320697,
320699,
320700,
441097,
441126,
441130,
},
["Retratando Kil'jaeden"] = {
320599,
},
["Rosnado Enfurecedor"] = {
320602,
1214656,
},
["Retratando Argus, o Descriador"] = {
320603,
},
["Combat Pt 2 DOT Tutorial (DNT)"] = {
320604,
},
["Aggro Radius Check (DNT)"] = {
320606,
320649,
320705,
320741,
320766,
328550,
},
["Proper Attack Check (DNT)"] = {
320607,
},
["Ranged - Root (DNT)"] = {
320608,
},
["Check Corruption DoT (DNT)"] = {
320609,
},
["Giro Espancador"] = {
320611,
320617,
},
["Decrepitude"] = {
320615,
},
["Devoramento Sanguinário"] = {
320614,
320630,
},
["Sifão de Visgo"] = {
320618,
320619,
320620,
320627,
341080,
},
["Combate Pt 2 - Tutorial de DpT"] = {
320622,
320625,
320626,
320629,
},
["[DNT] Messana Ping 2"] = {
320623,
},
["[DNT] Messana Ping 3"] = {
320624,
},
["Necrolaser"] = {
320632,
},
["Evocar Varíola Fragmentada"] = {
320634,
},
["Vínculos Vingativos"] = {
320635,
},
["Cascata de Cinzas"] = {
320648,
320650,
},
["Revele-se!"] = {
441796,
441932,
448309,
},
["Combo Brutal"] = {
320644,
},
["Check Shadow Word: Pain DoT (DNT)"] = {
320652,
},
["Evocar Reldorn"] = {
320653,
},
["Ceifa Encadeada"] = {
337054,
},
["Decal Test - LIA - DO NOT USE"] = {
320675,
},
["Determinação de Xândria"] = {
320677,
320680,
},
["Ping Reldorn"] = {
320681,
320682,
320683,
321055,
321288,
},
["Exaustão de Fenda"] = {
320686,
},
["Harvest Thoughts"] = {
320689,
320690,
},
["Bird Cave Personal Phase SHift"] = {
320691,
},
["Start Conversation and Fight"] = {
320694,
},
["Garra Óssea"] = {
320696,
},
["Teleportador da Biblioteca"] = {
320698,
325099,
},
["Provimento de Ânima"] = {
320704,
320712,
},
["Estandarte de Guerra Cruel"] = {
320707,
320709,
320716,
332736,
347629,
347630,
},
["Set Clear Skies DEBUG (DNT)"] = {
320713,
},
["Set Medium Fog DEBUG (DNT)"] = {
320714,
},
["Shaman - Melee Checker (DNT)"] = {
320719,
},
["Brilhinhos da Morte"] = {
320721,
},
["Sobrescrever Ataque Automático"] = {
320724,
320732,
},
["[DNT] Void Chest Effect"] = {
320725,
},
["Exumação Colossal"] = {
320726,
},
["Recepcionistas na Atividade"] = {
320731,
320808,
321180,
},
["Cancelar Recepcionistas na Atividade"] = {
320733,
320809,
321181,
321182,
},
["Knockback (DNT)"] = {
320735,
},
["Reproduzir RTC: Chegada do Drusto Malvadão"] = {
320742,
320743,
},
["Ping Garrick Check Finish (DNT)"] = {
320757,
},
["Play RTC: Fairy Theft"] = {
320758,
},
["Vagalhão de Mana"] = {
320763,
1217525,
},
["Quest Interact Visual"] = {
320764,
},
["Check Moonfire DoT (DNT)"] = {
320769,
},
["Fúria Incontida"] = {
320770,
343006,
},
["Estilhaço Gelado"] = {
320771,
},
["[DNT] Ritual Tower Personal Phase"] = {
320781,
},
["Esquilo-bomba Mecânico"] = {
320793,
},
["9.0 Carregar Barril de Maldraxxus"] = {
320796,
},
["Escort Spawn Safety"] = {
320797,
},
["Carregar Destroços"] = {
320799,
},
["Espreitador do Limiar"] = {
320800,
320820,
},
["Garra Faminta"] = {
320803,
},
["Golpe Crescente"] = {
320805,
},
["Rastreador de Missão de Gallath"] = {
320810,
},
["[DNT] Broker Channel on Cage"] = {
320812,
},
["Burning Cataclysm"] = {
320817,
},
["Mão do Caos"] = {
320824,
320826,
},
["Rastreador de Missão - Renavyth"] = {
320828,
},
["Check Pet (DNT)"] = {
320833,
},
["Hiper-harmonizar Ânima"] = {
320838,
},
["Equip Saw + Mace"] = {
320841,
},
["Frango Aéreo de Propulsão Astronômica"] = {
320844,
},
["Rastreador de Missão de Fantoriax"] = {
320845,
},
["Aprender Porta das Sombras"] = {
320846,
},
["Rastreador de Missão de Indri"] = {
320850,
},
["Aprender Domar Fera"] = {
320852,
},
["Pilha de Cadáveres"] = {
320857,
321108,
334119,
335007,
335008,
},
["Aprender Habilidades de Caçador"] = {
320858,
},
["Don't See Kee-La (DNT)"] = {
320867,
},
["Palavrório Apavorante"] = {
320868,
320964,
},
["Retalhos com Nódoas de Luz"] = {
320869,
},
["Foco do Clarão Ecoante"] = {
320870,
321008,
},
["Furor do Vândalo"] = {
320871,
321152,
},
["Acúmulo de Cura"] = {
320872,
321153,
},
["Lanterna Calcinante"] = {
320873,
},
["Bênção da Sacerdotisa Caída"] = {
320874,
},
["Estribilho Consumidor"] = {
320875,
},
["Avidez da Flama Sacra"] = {
320876,
},
["Marca do Protetor Íntegro"] = {
320877,
321168,
},
["Sagrada Pedra Infernal"] = {
320878,
321171,
},
["Devora-ideias"] = {
320879,
},
["Delonga da Dor"] = {
320880,
},
["Schadenfreude"] = {
320881,
},
["Atiçadores Mentais Incandescentes"] = {
320882,
},
["Bolsa de Ratos Mortos"] = {
320883,
},
["Impulsor"] = {
320884,
},
["Impulsor Modificado"] = {
320885,
},
["Cajado Catártico"] = {
320886,
321197,
},
["Salmo da Dor Rompida"] = {
320887,
},
["Explosão da Mente"] = {
320888,
},
["Diário de Pensamentos Necróticos"] = {
320889,
},
["Punga Psíquica"] = {
320890,
},
["Comando de Contágio"] = {
320891,
},
["Fios do Titereiro"] = {
320892,
444294,
452778,
},
["Incensário da Crueldade"] = {
320893,
},
["Guantes Anímicos"] = {
320894,
},
["Faixa de Juta Grossa"] = {
320895,
},
["Mortalha Encantada"] = {
320896,
},
["Cobertor Quentinho"] = {
320897,
321286,
},
["Pergaminho do Perscrutador"] = {
320898,
321629,
},
["Varinha Azeitada"] = {
320899,
},
["Lente do Pandemônio"] = {
320900,
},
["Chapéu Prodigiarcano"] = {
320901,
321634,
},
["Marca do Bombardeiro"] = {
320902,
},
["Convite ao Caos"] = {
320903,
321661,
321665,
321667,
},
["Pele de Mana"] = {
320904,
},
["Prisma de Safira"] = {
320905,
},
["Pergaminho de Explosição"] = {
320906,
321594,
},
["Espelho Polido com Esmero"] = {
320907,
},
["Alma Congelada do Feiticeiro"] = {
320908,
},
["Ensinamentos Sobrenaturais"] = {
320909,
},
["Escudo Constelar"] = {
320910,
321417,
},
["Medalhão Resoluto"] = {
320911,
},
["Frasco Túndrico"] = {
320912,
},
["Meias Semprequentes"] = {
320913,
},
["Ampulheta do Cronomante"] = {
320914,
},
["Sincelo Atroz"] = {
320915,
348007,
},
["Proteção do Triuno"] = {
320916,
},
["Tesserato Engarrafado"] = {
320917,
},
["Ecos de Elisande"] = {
320919,
},
["Paradoxo da Quebra Temporal"] = {
320920,
},
["Envoltório de Runatrama"] = {
320921,
},
["Garatujas do Teurgo Louco"] = {
320922,
},
["Detector de Pulso Arcânico"] = {
320923,
},
["Fio da Tessitura Temporal"] = {
320924,
},
["Lâmina Dimensional"] = {
320925,
321706,
330766,
},
["Arte do Mago Lampejante"] = {
320926,
},
["Diamante Obnubilado"] = {
320927,
},
["Efígie Caótica"] = {
320928,
322214,
},
["Sinete do Sussurro Sombrio"] = {
320930,
},
["Socapa do Glutão"] = {
320931,
},
["Marca do Poder Emprestado"] = {
320932,
342824,
},
["Escudo contra Orvalho"] = {
320933,
},
["Insígnia do Senhor do Reino"] = {
320934,
},
["Coração de Endereth"] = {
320935,
322326,
322335,
},
["Travessa de Almas"] = {
320936,
322247,
322249,
},
["Tocha da Detonação"] = {
320937,
},
["Espetos do Inferno"] = {
320938,
},
["Ampola de Dissolução"] = {
320939,
322136,
},
["Olho de Endereth"] = {
320940,
},
["Bolsa do Buraco das Almas"] = {
320941,
322157,
},
["Correntes Sufocantes"] = {
320942,
},
["Pacto da Grossura"] = {
320943,
322360,
},
["Pacto do Fogo do Inferno"] = {
320944,
},
["Pacto da Intimidade Infernal"] = {
320945,
322421,
},
["Beijo da Temeridade"] = {
320946,
},
["Cinzas Amaldiçoadas"] = {
320947,
},
["Corrente Sedenta"] = {
320948,
},
["Sussurros dos Carcereiro"] = {
320949,
},
["Praga Sacrificial"] = {
320950,
},
["Garra de Endereth"] = {
320951,
},
["Semblante da Letalidade"] = {
320952,
350958,
},
["Determinação de Zovaal"] = {
320954,
},
["Arte da Passagem de Sangue"] = {
320955,
322168,
},
["Língua Decepada"] = {
320956,
322454,
322455,
},
["Barganha do Bruxo"] = {
320957,
},
["Amarras Encadeadas"] = {
320968,
320969,
320970,
355583,
},
["[DNT] Ping Krexus to do RP"] = {
320971,
},
["Presença Esperançosa"] = {
320972,
320979,
},
["[DNT] Ping Vashj and Draka to Leave Necropolis"] = {
320978,
},
["Forja pela Conquista"] = {
320982,
321243,
321245,
321248,
341266,
341268,
347578,
354495,
354501,
354503,
354506,
354508,
354512,
354513,
354611,
354618,
354621,
354622,
354623,
354624,
354627,
372882,
372883,
372884,
372885,
372886,
372887,
372888,
},
["Cor do Vértice: Laranja"] = {
320983,
},
["Summon Kee-La (DNT)"] = {
320984,
321015,
321016,
},
["[DNT] Hand of Courage"] = {
320987,
},
["[DNT] Summon Hand of Courage"] = {
320988,
},
["Talho Rápido"] = {
320989,
321001,
323786,
},
["Fade to Black (DNT)"] = {
320990,
321004,
406497,
},
["[DNT] Found All"] = {
320992,
},
["Meditating (DNT)"] = {
320996,
},
["Summon Master Hight (DNT)"] = {
320997,
},
["Imagem Espelhada do Dançarino da Névoa Régio"] = {
320998,
331591,
},
["Investida com Salto 5 m para Longe do Alvo"] = {
321002,
},
["Knowledge! (DNT)"] = {
321007,
},
["Névoa Santificada"] = {
321019,
},
["Teleport to Dest"] = {
321022,
},
["Recompor Centurião"] = {
321024,
322142,
348192,
356522,
},
["Tinta Tranquila"] = {
321029,
},
["[DNT] Reclaim Anima Ping"] = {
321031,
},
["Estouro Nojento"] = {
321039,
},
["Coleta do Coração"] = {
321042,
},
["Corte Vital"] = {
321043,
},
["Estandarte de Guerra Sedento de Sangue"] = {
321045,
321050,
321053,
},
["Caçador da Galha"] = {
321057,
},
["Abandonar \"Nossa terra resiste\""] = {
321058,
},
["Cancelar Enfrentando Ondas"] = {
321059,
},
["Hanging Hook Visual"] = {
321060,
},
["Pecado Remido"] = {
321063,
321070,
},
["Retratar Azshara"] = {
321064,
},
["Estandarte de Guerra Impávido"] = {
321065,
321066,
321071,
},
["AI Cast - Empowering"] = {
321074,
},
["Kyrianos"] = {
321076,
341774,
},
["Feérios Noturnos"] = {
321077,
341779,
},
["Necrolordes"] = {
321078,
341782,
},
["Venthyr"] = {
321079,
341778,
},
["[DNT] Play Scene Placeholder"] = {
321082,
321083,
321084,
321093,
321097,
321098,
},
["Druid Ritual (DNT)"] = {
321091,
},
["Teleporte Especular: Pecádia - Nível Superior"] = {
321092,
},
["Teleporte Especular: Pecádia - Nível Inferior"] = {
321094,
},
["Garras Perfurantes"] = {
321099,
},
["Rajada de Poeira da Movimentação"] = {
321100,
},
["Efeito de Rajada de Poeira da Movimentação"] = {
321101,
},
["Receber Primeira Habilidade"] = {
321109,
321110,
},
["Fogo Cruzado de Essência"] = {
321112,
},
["Conversation Area"] = {
321118,
},
["OLD DO NOT USE [DNT]"] = {
321121,
},
["Ato 7, Iniciar!"] = {
321122,
322676,
},
["Senthii clear out Ping [DNT]"] = {
321128,
},
["Morte de G'huun"] = {
321129,
},
["Ember Court - Scenario - Group Queue [DNT]"] = {
321137,
},
["Ember Court - Scenario - Teleport Out [DNT]"] = {
321138,
},
["Golpe Obstrutor"] = {
321141,
330940,
},
["Ato 6, Iniciar!"] = {
321143,
321145,
},
["G'huun Fight ongoing [DNT]"] = {
321144,
},
["DNT - TEST PvP UPGRADE SPELL"] = {
321146,
},
["Summon Meredy + Cole (DNT)"] = {
321147,
321148,
321149,
},
["Luminosidade Calcinante"] = {
321155,
},
["Receive Ice Mote - (DNT)"] = {
321160,
},
["Grade Laser"] = {
321161,
323201,
},
["Arte da Cura Fantômica"] = {
321162,
},
["Ativar Táxi 01"] = {
321169,
},
["Freezing Trap Ping (DNT)"] = {
321170,
},
["Summon Ralia + Stalker (DNT)"] = {
321174,
321175,
321176,
},
["Cancel Summon Aura (DNT)"] = {
321187,
},
["Rato-da-gorja Morto"] = {
321189,
362524,
362554,
362555,
},
["[DNT] Dummy Reverse Missile"] = {
321190,
},
["[DNT] Event Placeholder"] = {
321191,
},
["Manter Evocação: Reldorn"] = {
321193,
},
["Transporte da Abominação"] = {
321194,
},
["Coragem Inspiradora"] = {
321198,
},
["Cancel G'huun Exclusion Aura [DNT]"] = {
321202,
},
["Update Happiness [DNT]"] = {
321205,
},
["[DNT] Curator Vehicle"] = {
321211,
322005,
},
["Marca da Ilusão"] = {
321212,
},
["Dissipação da Ilusão"] = {
321213,
321435,
},
["[DNT] Name Override"] = {
321214,
},
["Contágio Rápido"] = {
321217,
321224,
321228,
},
["Dissolve Aura"] = {
321219,
},
["[DNT] Summon Pelagos"] = {
321221,
321222,
326276,
326531,
326905,
355095,
355096,
362013,
362015,
363664,
},
["Carregando Ânima de Tirna Vaal"] = {
321223,
},
["Gosma Coagulante"] = {
321447,
333747,
},
["Ganchos Pendurados"] = {
321232,
321903,
},
["Espalhar"] = {
321233,
},
["Carregar Barril, Gosma Laranja, Ajoelhando-se"] = {
321236,
},
["Carregar Barril, Gosma Laranja, Despejar"] = {
321237,
},
["[DNT] Summon Dredger"] = {
321239,
321252,
},
["Carregar Barril, Vazio, Com Fim Ajoelhando-se"] = {
321241,
},
["Desvanecer para Branco"] = {
321242,
470538,
1215146,
1227753,
1246614,
1279402,
1287304,
},
["Colheita Final"] = {
327241,
327242,
327243,
333635,
333770,
},
["Substituir Cor da Barra de Energia"] = {
321255,
341160,
360944,
388184,
},
["Campo de Ânima"] = {
321256,
321336,
323791,
324388,
324392,
328135,
345589,
348473,
},
["Retratar M.A.D.R.E."] = {
321261,
},
["Florescer Espinhoso"] = {
321263,
321300,
321301,
321302,
321303,
321304,
321305,
321306,
321307,
321308,
},
["Evocar Óleo Viscoso"] = {
321265,
},
["Dissolução de Saída Necro"] = {
321266,
344898,
1285693,
},
["[DNT] Ping Flying Captive"] = {
321273,
},
["Bile Coagulada"] = {
321279,
},
["Expulsão Coagulada"] = {
322369,
},
["Treino de Pontaria"] = {
376456,
376457,
},
["Palavra de Poder: Abraço"] = {
321289,
},
["Morte e Loucura"] = {
321291,
},
["Bomboleadeira"] = {
321375,
},
["Esfera de Luz"] = {
321296,
},
["Acorrentamento"] = {
321309,
335360,
357940,
},
["Chain Harvest"] = {
321310,
},
["Brotação Estranha"] = {
321313,
},
["Preto"] = {
321314,
},
["Injeção de Visgo"] = {
321320,
333534,
341108,
341109,
341110,
358234,
},
["Discover: Honor 1 [DNT]"] = {
321322,
},
["[DNT] Play RTC"] = {
321323,
353985,
420674,
420688,
431832,
},
["Feixe da Brotação Estranha"] = {
321325,
},
["Select: Honor 1 [DNT]"] = {
321327,
},
["Unselect: Honor 1 [DNT]"] = {
321328,
},
["Teleporte para Pecádia"] = {
321332,
338221,
},
["Update Spawns (Choices) [DNT]"] = {
321333,
},
["Corroedor de Constructos"] = {
321339,
423851,
},
["Scout-o-Matic Ping (DNT)"] = {
321340,
},
["Gor'groth Scene (DNT)"] = {
321342,
326626,
},
["Poder do Ceifador"] = {
321345,
321347,
321348,
},
["Disfarce Imitativo"] = {
321350,
321359,
361096,
361102,
361103,
361104,
361105,
361106,
361107,
361108,
361111,
361112,
361113,
361114,
361115,
361116,
361117,
365624,
365634,
365662,
},
["I am the Prince of Parties [DNT]"] = {
321351,
},
["Clear: Party Leader Aura [DNT]"] = {
321353,
},
["Make Me: Party Leader [DNT]"] = {
321354,
},
["Célula de Ânima"] = {
321357,
348100,
354267,
355590,
355678,
355680,
355681,
356051,
356052,
356053,
357921,
359510,
359511,
359512,
},
["Orbes da Morte"] = {
321360,
},
["Orbe Necrótico"] = {
321399,
},
["Barragem Carmesim"] = {
321364,
321365,
321366,
},
["Recarregar Ânima"] = {
321367,
324046,
327280,
},
["Missão Iniciada"] = {
321376,
},
["Círculo de Prece"] = {
321377,
321379,
},
["Evocar Gancho Pendurado"] = {
321400,
},
["Estufamento"] = {
457359,
457388,
1217381,
1220890,
},
["Renascimento Profano"] = {
321403,
},
["[DNT] Conversation 01"] = {
321407,
321408,
},
["[DNT] Force Conversation"] = {
321409,
},
["Gancho de Ceifar"] = {
321410,
330490,
330492,
330493,
330497,
330518,
},
["[DNT]Abom Visual"] = {
321412,
},
["Fingir de Morto Permanente (Atordoar, Não Rastreável, Imune, Ânima do Bastião)"] = {
321414,
},
["Abstração Aprimorada"] = {
321420,
},
["Player Choice Window: Guests of Honor [DNT]"] = {
321421,
},
["Send Invitation: Honor 1 [DNT]"] = {
321424,
},
["Engenharia Perfeita"] = {
321427,
},
["Intuição do Teurgo Louco"] = {
321433,
},
["Lançamento de Grudinho"] = {
321434,
},
["Libélumes"] = {
321436,
322245,
322264,
322265,
322266,
},
["More Wings: Area Trigger Dummy"] = {
321437,
},
["Nova de Ânima"] = {
321438,
},
["[DNT] Collect Lucent Heart"] = {
321440,
},
["Proteção Carmesim"] = {
321441,
},
["Intelecto do Teurgo Louco"] = {
321445,
},
["9.0 Bastion - Steward Workshop - More Wings Dummy Aura"] = {
321449,
},
["Player Choice Window: Guests [DNT]"] = {
343884,
},
["Player Choice Window: Amenities [DNT]"] = {
321452,
},
["Player Choice Window: Decorations [DNT]"] = {
321454,
},
["Player Choice Window: Entertainment [DNT]"] = {
321455,
},
["Player Choice Window: Refreshments [DNT]"] = {
321456,
},
["Player Choice Window: Security [DNT]"] = {
321457,
},
["Deu Errado!"] = {
321458,
},
["Engenharia Problemática"] = {
321459,
},
["Send Invitation: Honor 2 [DNT]"] = {
321462,
},
["Send Invitation: Honor 3 [DNT]"] = {
321463,
},
["Send Invitation: Honor 4 [DNT]"] = {
321464,
},
["Send Invitation: Honor 5 [DNT]"] = {
321465,
},
["Send Invitation: Honor 6 [DNT]"] = {
321466,
},
["Grilhões Aprisionadores"] = {
321468,
321469,
},
["Erro de Translocador Dimensional"] = {
321470,
},
["[DNT] Dummy Ping Kleia"] = {
321472,
},
["[TEMP] Teleport to Maldraxxus"] = {
321475,
334190,
},
["Pelagos está Próximo"] = {
321477,
},
["Evocar Pelagos"] = {
321478,
321782,
363242,
363243,
363678,
363679,
363680,
},
["Discover: Honor 2 [DNT]"] = {
321479,
},
["Discover: Honor 3 [DNT]"] = {
321480,
},
["Discover: Honor 4 [DNT]"] = {
321481,
},
["Discover: Honor 5 [DNT]"] = {
321482,
},
["Discover: Honor 6 [DNT]"] = {
321483,
},
["Select: Honor 2 [DNT]"] = {
321490,
},
["Select: Honor 3 [DNT]"] = {
321491,
},
["Select: Honor 4 [DNT]"] = {
321492,
},
["Select: Honor 5 [DNT]"] = {
321494,
},
["Select: Honor 6 [DNT]"] = {
321495,
},
["Unselect: Honor 2 [DNT]"] = {
321496,
},
["Unselect: Honor 3 [DNT]"] = {
321497,
},
["Unselect: Honor 4 [DNT]"] = {
321498,
},
["Unselect: Honor 5 [DNT]"] = {
321499,
},
["Unselect: Honor 6 [DNT]"] = {
321500,
},
["Mochila de Pelagos"] = {
321501,
},
["Fantom"] = {
321504,
321506,
321517,
332153,
332155,
},
["Atraso do Gancho Pendurado"] = {
321509,
},
["Mercadorias Inter-reinos"] = {
321512,
},
["Bomba de Grude"] = {
321514,
},
["Derramamento de Sangue"] = {
321530,
321538,
1272099,
},
["Burning Escape (DNT)"] = {
321537,
322355,
},
["Discover: VIP 1 [DNT]"] = {
321545,
},
["Select: VIP 1 [DNT]"] = {
321548,
},
["Unselect: VIP 1 [DNT]"] = {
321549,
},
["Discover: VIP 2 [DNT]"] = {
321550,
},
["Select: VIP 2 [DNT]"] = {
321552,
},
["Unselect: VIP 2 [DNT]"] = {
321553,
},
["Discover: VIP 3 [DNT]"] = {
321554,
},
["Select: VIP 3 [DNT]"] = {
321556,
},
["Unselect: VIP 3 [DNT]"] = {
321557,
},
["Koe e Koa"] = {
321559,
},
["Recarga de Energia Vermelha"] = {
321561,
},
["Recarga de Energia Azul"] = {
321562,
},
["Balista de Cerco"] = {
321564,
321565,
326224,
326230,
327790,
345237,
345238,
345239,
345242,
345243,
345244,
},
["Evocar Asafúria"] = {
321566,
321567,
},
["Asafúria"] = {
321568,
},
["Evocar Asafúria, Redefinir"] = {
321569,
},
["Golpe de Lança Heirmir"] = {
321571,
},
["Ping - Draka"] = {
321573,
},
["Gateway Visual"] = {
321574,
},
["Aura Imorredoura"] = {
328575,
},
["Gancho Pendurado"] = {
321577,
},
["Seta de Fada"] = {
321579,
},
["Agulha de Tecer o Tempo"] = {
321580,
330743,
330745,
},
["Aguardar Julgamento da Rainha"] = {
321581,
},
["À Espera do Julgamento da Rainha"] = {
321582,
321587,
},
["Discover: VIP 4 [DNT]"] = {
321583,
},
["Discover: VIP 5 [DNT]"] = {
321585,
},
["Discover: VIP 6 [DNT]"] = {
321588,
},
["Discover: VIP 7 [DNT]"] = {
321590,
},
["Discover: VIP 8 [DNT]"] = {
321592,
},
["Discover: VIP 9 [DNT]"] = {
321596,
},
["Discover: VIP 10 [DNT]"] = {
321598,
},
["Discover: VIP 11 [DNT]"] = {
321600,
},
["Discover: VIP 12 [DNT]"] = {
321602,
},
["Discover: VIP 13 [DNT]"] = {
321604,
},
["Discover: VIP 14 [DNT]"] = {
321606,
},
["Discover: VIP 15 [DNT]"] = {
321608,
},
["Discover: Decoration 1 [DNT]"] = {
321610,
},
["Discover: Decoration 2 [DNT]"] = {
321612,
},
["Discover: Decoration 3 [DNT]"] = {
321614,
},
["Discover: Decoration 4 [DNT]"] = {
321616,
},
["Discover: Entertainment 1 [DNT]"] = {
321618,
},
["Discover: Entertainment 2 [DNT]"] = {
321620,
},
["Discover: Entertainment 3 [DNT]"] = {
321622,
},
["Fora da Carapaça (P1)"] = {
321631,
321632,
},
["Aprisionamento do Buraco Negro"] = {
321636,
},
["Discover: Entertainment 4 [DNT]"] = {
321638,
},
["Discover: Refreshment 1 [DNT]"] = {
321640,
},
["Discover: Refreshment 2 [DNT]"] = {
321642,
},
["Discover: Refreshment 3 [DNT]"] = {
321644,
},
["Discover: Refreshment 4 [DNT]"] = {
321646,
},
["Discover: Security 1 [DNT]"] = {
321648,
},
["Discover: Security 2 [DNT]"] = {
321650,
},
["Espigões Ósseos"] = {
321757,
331240,
1305706,
1305770,
},
["Flecha Branca"] = {
321653,
},
["Discover: Security 3 [DNT]"] = {
321655,
},
["Discover: Security 4 [DNT]"] = {
321657,
},
["Propágulos Espinhosos"] = {
321659,
321660,
321931,
},
["Scenario Start [DNT]"] = {
321663,
},
["Definir Pacto: Maldraxxus"] = {
321679,
335949,
},
["Seletor de Poça"] = {
321680,
},
["Pacto de Maldraxxus"] = {
321681,
},
["Moldacarne"] = {
321687,
},
["Ritual Scene - Main Beam (DNT)"] = {
321690,
},
["Ritual Scene - Harpy Beam (DNT)"] = {
321691,
},
["Ritual Scene - Hrun Beam (DNT)"] = {
321692,
},
["Ritual Scene - Ogre Citadel (DNT)"] = {
321693,
},
["[DNT] Anima Channel"] = {
321694,
},
["Arremesso de Visgo"] = {
321698,
321784,
329178,
},
["Força de Muitos"] = {
321700,
345749,
},
["Veias Gélidas Aprimoradas"] = {
321702,
},
["Barreira Fulgurante Aprimorada"] = {
321708,
},
["Left Hand Is Full [DNT]"] = {
321716,
},
["[DNT] Spawn Manifestation"] = {
321718,
},
["[DNT] Summon Manifestaton Small"] = {
321721,
},
["[DNT] Summon Steward"] = {
321722,
328688,
328689,
328690,
328691,
328692,
328693,
335943,
},
["[DNT] Ping Steward: Enter Combat"] = {
321726,
321731,
},
["[DNT] Leave Combat"] = {
321727,
321728,
321732,
1242120,
1242121,
},
["[DNT] Summon Pride Boss"] = {
321735,
321736,
},
["Right Hand Is Full [DNT]"] = {
321737,
},
["[DNT] Summon Manifestation"] = {
321741,
},
["Barreira Prismática Aprimorada"] = {
321745,
},
["Reverberar Ânima"] = {
321746,
321801,
},
["Reproduzir RTC: Emboscada da Gorja"] = {
321750,
321751,
},
["Sorvo"] = {
321753,
327624,
327960,
},
["[DNT] Warm Up Lich Assault Scenario"] = {
321760,
},
["Cancelar Caça"] = {
321761,
},
["Evocar Kleia"] = {
321762,
353770,
353772,
363229,
363230,
},
["Erguer a Lâmina Rúnica"] = {
321765,
321767,
321800,
335925,
},
["Reverse Cast Ride Hanging Hook - Vehicle Seat 1"] = {
321766,
},
["Holding Chalice[DNT]"] = {
321773,
},
["Ânima Rodopiante"] = {
321776,
},
["Desaparecimento Enevoado"] = {
321779,
},
["Sombras Vivas"] = {
321785,
321789,
},
["Catástrofe Iminente"] = {
337055,
},
["Reverse Cast: Shadow Infusion [DNT]"] = {
321795,
},
["Fingir de Morto Permanente (Atordoar, Não Rastreável, Imune, Ânima do Bastião, WASit01/Stun)"] = {
321796,
},
["[DNT] Spawn: Endlurker"] = {
321797,
},
["Ping - Sword Raisers"] = {
321803,
},
["Erguer Espada"] = {
321804,
},
["Carregar Barril (Necromante)"] = {
321805,
},
["Tempestade Necrótica (Cosmético 01)"] = {
321806,
},
["Esfolamento Ósseo"] = {
321807,
},
["Ajustar Estado do Mundo: Limpeza (JDA)"] = {
321808,
},
["Ajustar Estado do Mundo: Perigo (JDA)"] = {
321809,
},
["Ajustar Estado do Mundo: Pompa (JDA)"] = {
321810,
},
["Ajustar Estado do Mundo: Empolgação (JDA)"] = {
321811,
},
["Ajustar Estado do Mundo: Formalidade (JDA)"] = {
321812,
},
["Tripas Voláteis"] = {
321822,
},
["Estaca de Ânima"] = {
321827,
},
["Adoleta"] = {
321830,
},
["Limpeza Geral"] = {
321829,
328014,
336662,
337923,
357147,
},
["Update Spawns (Upgrade) [DNT]"] = {
321838,
},
["Ping Self: Start Work (+Attribute) [DNT]"] = {
321840,
},
["Ping Self: Stop Work [DNT]"] = {
321841,
},
["Lança de Treinamento"] = {
321842,
},
["[DNT] Training Sequence"] = {
321848,
},
["[DNT] Expecting Strike"] = {
321849,
},
["[DNT] Block Cover"] = {
321850,
},
["[DNT] Attack Cover"] = {
321851,
},
["[DNT] Expecting Sweep"] = {
321852,
},
["[DNT] Parry Cover"] = {
321853,
355860,
},
["[DNT] Kill Credit: Hit"] = {
321854,
355848,
},
["[DNT] Cancel Auras"] = {
321855,
355345,
361970,
365429,
390385,
414175,
427227,
428437,
428925,
429155,
430650,
443420,
457933,
1217799,
1220420,
1265753,
1288892,
1318397,
1318448,
1318453,
1318565,
1318578,
1326880,
},
["[DNT] Kill Credit: Streak"] = {
321858,
355844,
},
["[DNT] Small Empowered Area"] = {
321860,
355674,
},
["Client Scene Fae Audience [DNT]"] = {
321867,
},
["Evocar Mikâniko"] = {
321870,
},
["Marca de Congelamento"] = {
321886,
326180,
326183,
326194,
341709,
},
["[DNT] Abandon \"Through Glass\" Cleanup"] = {
321876,
},
["[DNT] Ornate Chair"] = {
321880,
321882,
},
["Dragon's Flight - Feather Fall (DNT)"] = {
321883,
},
["Exílio Sombrio"] = {
321889,
327531,
432525,
},
["Evocar Maculume"] = {
321888,
},
["Fixação da Marca de Congelamento"] = {
321891,
326223,
},
["QA Debug - SpellGetStartCooldownCategory success debugger"] = {
321896,
},
["Update All Spawns [DNT]"] = {
321897,
},
["Plataforma Superior"] = {
321900,
},
["Plataforma Inferior"] = {
321901,
},
["Atraso do Gancho Pendurado de Abominação Pequena"] = {
321902,
},
["Necrotic Storm (Cosmetic 02)"] = {
321904,
},
["Fórum dos Próceres"] = {
321906,
},
["Evaporação de Ânima"] = {
321907,
},
["Campo Necrótico"] = {
321912,
330104,
},
["Montar na Abominação"] = {
321913,
},
["[DNT] Conditional Quest Glow"] = {
321918,
1218329,
1219524,
},
["Play Socialize Anims [DNT]"] = {
321919,
},
["Vinculando"] = {
321920,
343059,
343070,
343076,
350400,
1233302,
},
["Play Flatter Anims [DNT]"] = {
321921,
},
["Poder de Classe"] = {
321924,
},
["Give Credit for My Work [DNT]"] = {
321932,
},
["Dispensar Inimigo Enfeitiçado"] = {
321934,
},
["Armamento Empíreo"] = {
321936,
323313,
323319,
323375,
324427,
324444,
},
["Zunir Passageiro"] = {
321939,
},
["Estátua de Litonata"] = {
321940,
340483,
},
["Aparato Explosivo Localizado"] = {
321948,
},
["Afago da Luz"] = {
321950,
},
["Bat Wings"] = {
321957,
},
["Duel Me [DNT]"] = {
321960,
},
["Carregar Balista"] = {
321962,
1214359,
},
["Duel Me (Target) [DNT]"] = {
321963,
},
["Vontade Abalada"] = {
321966,
1272143,
},
["Ping de Qualquer Opção Escolhida"] = {
321967,
},
["Pólen Desnorteante"] = {
343128,
},
["Duel Attacks [DNT]"] = {
321969,
},
["Munição Balística"] = {
321970,
},
["Holding Fae Chalice [DNT]"] = {
321972,
},
["Canalizar Ânima"] = {
321980,
342262,
},
["[DNT] Back Up - Start Assault Scenario"] = {
321982,
},
["Carregar Vaso, Cheio de Cristais, Ajoelhado"] = {
321988,
},
["Clean Up (DNT)"] = {
321989,
343753,
},
["Carregar Vela"] = {
321990,
333472,
344880,
},
["[DNT] Channel Anima (Shield)"] = {
321991,
},
["Magic Show [DNT]"] = {
321996,
},
["Magic Show: Visuals [DNT]"] = {
321998,
},
["Sombras Reanimadas"] = {
322000,
322002,
322004,
329080,
},
["[DNT] Crystal Amplify Tracking Aura"] = {
322007,
},
["[DNT] Remove a Stack of Crystal Amplifier Tracking Aura"] = {
322008,
},
["[DNT] Crystal Amplifier Ping"] = {
322009,
},
["[DNT] Generic - Flying Kyrian Channel Omni With Area"] = {
322011,
},
["[DNT] Kel'Thuzad Summon Bone Guard"] = {
322016,
},
["[DNT] Bat Vehicle"] = {
322017,
},
["Cancel Storm (DNT)"] = {
322018,
},
["Blue Slime Pool Cosmetic Visual"] = {
322019,
},
["Red Slime Pool Cosmetic Visual"] = {
322020,
},
["Chá do Truco"] = {
322021,
},
["Decreto do Campeão"] = {
322023,
322054,
},
["Dente de Canaz-sombra"] = {
322024,
},
["Limiar do Ódio"] = {
322025,
},
["Baluarte Afiado"] = {
322026,
},
["Estandarte de Guerra de Zovaal"] = {
322027,
},
["Lâmina Propulsora"] = {
322028,
},
["Leque de Espadas Longas"] = {
322029,
},
["Coração do Furacão"] = {
322030,
329122,
},
["Solas Manchadas"] = {
322031,
322081,
},
["Inércia Fumegante"] = {
322032,
329316,
},
["Gafanhoto Desidratado"] = {
322033,
},
["Pedra da Cidadela Imóvel"] = {
322034,
},
["Comando Pleonexiano"] = {
322035,
329165,
},
["Pedra-ume Manchada de Sangue"] = {
322036,
},
["Fanfarronice do Vencedor"] = {
322037,
},
["Carpaccio Suculento"] = {
322038,
},
["Faca Arranhada"] = {
322039,
322084,
},
["Cálice do Passo Longo"] = {
322040,
},
["Trança do Velocista"] = {
322041,
},
["Visor de Ventania"] = {
322042,
},
["Cordas Vocais Ressonantes"] = {
322043,
322091,
},
["Trompa de Guerra do Jaganata"] = {
322044,
},
["Ofuscamento Temeroso"] = {
322045,
},
["Raiva Plena"] = {
322046,
},
["Soqueira de Bronze do Brigão"] = {
322047,
},
["Sinete da Fúria Interminável"] = {
322048,
},
["Talismã do Furor"] = {
322049,
},
["Marca do Masoquismo"] = {
322050,
},
["Determinação do Senhor da Guerra"] = {
322051,
},
["Intimidador do Mestre das Lâminas"] = {
322052,
},
["Rasgador de Tendão"] = {
322053,
},
["Oferecer Chá"] = {
322061,
322733,
336677,
336680,
336688,
},
["Living Shadows (Permanent) [DNT]"] = {
322066,
},
["No Free Hands [DNT]"] = {
322067,
},
["Placeholder Scene"] = {
322068,
333164,
377239,
},
["[DNT] Countess to Crypt Teleport"] = {
322083,
},
["Redefinir Auras"] = {
322085,
},
["Cor da Barra de Poder"] = {
322086,
383684,
406308,
442460,
442461,
442462,
442463,
},
["[DNT] Pelagos Vehicle"] = {
322089,
329048,
345562,
},
["[DNT] Grubby Vehicle"] = {
322090,
},
["Evocar Thales"] = {
322094,
},
["Ajudando Thales"] = {
322095,
},
["Retratando N'Zoth"] = {
322096,
},
["Toque da Morte Aprimorado"] = {
322113,
},
["Trajetória"] = {
322121,
322122,
},
["Segurar Teia-de-almas"] = {
322123,
},
["Depositar Carta"] = {
322124,
},
["Carta Roubada"] = {
322125,
},
["[DNT] Flight Test"] = {
322126,
},
["Tecer Ânima"] = {
322130,
322132,
},
["Doidão de Ânima"] = {
322135,
},
["Pinças Esmagadoras"] = {
322139,
},
["Lâmina de Ânima"] = {
322146,
},
["Digestores de Gormíneo"] = {
322322,
},
["Kill Credit: Stolen Missives delivered"] = {
322152,
},
["Excluir Itens"] = {
322153,
323770,
},
["Desconfiança Crescente"] = {
322169,
322207,
342481,
},
["Select: VIP 4 [DNT]"] = {
322180,
},
["Unselect: VIP 4 [DNT]"] = {
322181,
},
["Unselect: VIP 5 [DNT]"] = {
322184,
},
["Select: VIP 5 [DNT]"] = {
322185,
},
["Unselect: VIP 6 [DNT]"] = {
322186,
},
["Select: VIP 6 [DNT]"] = {
322188,
},
["Unselect: VIP 7 [DNT]"] = {
322189,
},
["Select: VIP 7 [DNT]"] = {
322190,
},
["Unselect: VIP 8 [DNT]"] = {
322191,
},
["Select: VIP 8 [DNT]"] = {
322192,
},
["Zagaia Carregada"] = {
342969,
342970,
},
["Unselect: VIP 9 [DNT]"] = {
322194,
},
["Select: VIP 9 [DNT]"] = {
322195,
},
["Unselect: VIP 10 [DNT]"] = {
322196,
},
["Select: VIP 10 [DNT]"] = {
322197,
},
["Select: VIP 11 [DNT]"] = {
322198,
},
["Unselect: VIP 11 [DNT]"] = {
322199,
},
["Select: VIP 12 [DNT]"] = {
322200,
},
["Unselect: VIP 12 [DNT]"] = {
322201,
},
["Select: VIP 13 [DNT]"] = {
322203,
},
["Unselect: VIP 13 [DNT]"] = {
322204,
},
["Select: VIP 14 [DNT]"] = {
322205,
},
["Unselect: VIP 14 [DNT]"] = {
322206,
},
["Select: VIP 15 [DNT]"] = {
322208,
},
["Unselect: VIP 15 [DNT]"] = {
322209,
},
["Lança da Coragem"] = {
322215,
327501,
327504,
327527,
},
["9.0 Carregar Armadura de Maldraxxus"] = {
322217,
333395,
},
["Arremesso de Armadura"] = {
322221,
322235,
},
["Canalização de Usar Sentado/de Pé"] = {
322222,
},
["Bússola de Ânima"] = {
322225,
},
["Empurrar Carrinho de Mão Vazio"] = {
322226,
},
["[REUSE ME] [MTMM]"] = {
322228,
},
["Na Liderança!"] = {
322229,
},
["Dictate to Floating Scroll [DNT]"] = {
322230,
},
["Carry Bundle of Letters [DNT]"] = {
322234,
326993,
},
["Seguido pela Dupla de Comissários"] = {
322238,
330563,
},
["Ping de Evocações"] = {
322241,
364093,
386929,
386932,
},
["Mira do Orbe da Desconfiança"] = {
322250,
},
["Início de Raça"] = {
322251,
},
["Crescimento Fibroso"] = {
322254,
322272,
322290,
331531,
},
["Feixe de Crescimento Fibroso"] = {
322257,
},
["Controlar Constructo"] = {
322259,
322273,
322440,
},
["Arranhão Desesperado"] = {
322271,
},
["Golpe Valente"] = {
322281,
},
["Corrida!"] = {
322291,
},
["Segurando Coração da Árvore"] = {
322295,
332408,
344488,
},
["Muito Bem Descansado"] = {
322296,
},
["Cosmetic - Kyrian Gurney"] = {
322300,
},
["Poção de Ânima Sacrifical"] = {
322301,
},
["Renathal e a Curadora"] = {
322310,
},
["Pintado de Preto"] = {
322314,
},
["Ping Summons 01"] = {
322315,
},
["Rastreador de Cadáveres"] = {
322320,
333871,
},
["Randomize Guests [DNT]"] = {
322321,
},
["Ping Summons 02"] = {
322323,
},
["Ânima Sacrifical"] = {
322324,
},
["Energização"] = {
322337,
1242177,
1247181,
},
["Cosmetic - Anima Bloom"] = {
322342,
},
["Libertar Ânima"] = {
322343,
},
["[DNT] Ping Herculon"] = {
322344,
},
["[DNT] Area Kill Credit"] = {
322345,
325645,
1330704,
},
["Corrida de Carrinho de Mão"] = {
322347,
},
["[DNT] Ping Kleia"] = {
322348,
331776,
},
["[DNT] Periodic Dummy Ping + Threat Mod"] = {
322349,
353080,
},
["[DNT] AOE Taunt"] = {
322351,
353085,
1226154,
},
["FX Test Enchant - High"] = {
322354,
},
["Bile Rançosa"] = {
342093,
},
["Suporte Aéreo"] = {
322363,
322426,
322428,
322430,
322452,
335843,
337985,
},
["Disparo de Catapulta"] = {
322367,
},
["Golpe Devotado"] = {
322370,
},
["Select: Decoration 1 [DNT]"] = {
322377,
},
["Unselect: Decoration 1 [DNT]"] = {
322378,
},
["Select: Decoration 2 [DNT]"] = {
322379,
},
["Unselect: Decoration 2 [DNT]"] = {
322380,
},
["Unselect: Decoration 3 [DNT]"] = {
322381,
},
["Select: Decoration 3 [DNT]"] = {
322382,
},
["Unselect: Decoration 4 [DNT]"] = {
322383,
},
["Select: Decoration 4 [DNT]"] = {
322384,
},
["Select: Entertainment 1 [DNT]"] = {
322385,
},
["Unselect: Entertainment 1 [DNT]"] = {
322386,
},
["Select: Entertainment 2 [DNT]"] = {
322387,
},
["Unselect: Entertainment 2 [DNT]"] = {
322388,
},
["Select: Entertainment 3 [DNT]"] = {
322389,
},
["Unselect: Entertainment 3 [DNT]"] = {
322390,
},
["Unselect: Entertainment 4 [DNT]"] = {
322391,
},
["Select: Entertainment 4 [DNT]"] = {
322392,
},
["Select: Refreshment 1 [DNT]"] = {
322393,
},
["Unselect: Refreshment 1 [DNT]"] = {
322394,
},
["Select: Refreshment 2 [DNT]"] = {
322395,
},
["Unselect: Refreshment 2 [DNT]"] = {
322396,
},
["Select: Refreshment 3 [DNT]"] = {
322397,
},
["Unselect: Refreshment 3 [DNT]"] = {
322398,
},
["Select: Refreshment 4 [DNT]"] = {
322399,
},
["Unselect: Refreshment 4 [DNT]"] = {
322400,
},
["Select: Security 1 [DNT]"] = {
322401,
},
["Unselect: Security 1 [DNT]"] = {
322402,
},
["Select: Security 2 [DNT]"] = {
322403,
},
["Unselect: Security 2 [DNT]"] = {
322404,
},
["Select: Security 3 [DNT]"] = {
322405,
},
["Unselect: Security 3 [DNT]"] = {
322407,
},
["Select: Security 4 [DNT]"] = {
322408,
},
["Unselect: Security 4 [DNT]"] = {
322409,
},
["Corrida Concluída"] = {
322412,
373922,
373951,
},
["Verificar Posição"] = {
322413,
},
["Fratura Escarpada"] = {
322417,
328170,
},
["Captured Glimmerfly - Maintain Cosmetic Visuals"] = {
322419,
},
["Nível de Ânima"] = {
322425,
327058,
327065,
},
["Talho Decepador"] = {
322429,
375919,
},
["[DNT] Display Color Override"] = {
322472,
},
["Colisão Pestilenta"] = {
322474,
322479,
322480,
322481,
322482,
322483,
322484,
322485,
331289,
331290,
},
["Brotação"] = {
328708,
},
["Floor Scene"] = {
322498,
322528,
322529,
322531,
322532,
322533,
322534,
322536,
324414,
328783,
},
["Fenda de Ânima"] = {
322504,
322511,
322520,
322543,
322549,
322575,
322707,
322742,
322935,
341988,
341991,
341995,
347723,
349972,
350232,
350738,
350754,
351287,
352362,
352363,
352406,
352409,
352410,
352480,
352481,
352482,
354185,
354285,
},
["Pecado Concentrado"] = {
322506,
},
["Cerveja Celestial"] = {
322507,
425965,
},
["Na Esquerda"] = {
322508,
},
["Na Direita"] = {
322509,
},
["Cerveja Celestial Aprimorada"] = {
322510,
},
["Aura de Bombardeio"] = {
322513,
},
["Derramamento de Ânima"] = {
322526,
326278,
326281,
},
["Raio de Luz Refletida"] = {
322530,
},
["Aura de Interrupção de Consumo"] = {
322535,
},
["Câmara de Audiência com a Rainha - Táxi para Cima"] = {
322539,
322586,
},
["Extraindo Poder"] = {
322541,
},
["Câmara de Audiência com a Rainha - Táxi para Baixo"] = {
322542,
322666,
},
["Incubação Acelerada"] = {
322550,
322551,
},
["Alinhar Espelho"] = {
322553,
},
["Limpeza de Isca de Gormíneo"] = {
322556,
},
["[DNT] General Trigger 77"] = {
322559,
},
["Marcar a Presa"] = {
322570,
},
["Fixação de Marcar a Presa"] = {
322572,
},
["Efeitos Luminosos"] = {
322582,
},
["Revocação Elísia"] = {
322584,
},
["Peitoral de Aço Umbrático"] = {
322587,
},
["Escarpes de Aço Umbrático"] = {
322588,
},
["Manoplas de Aço Umbrático"] = {
322589,
},
["Grevas de Aço Umbrático"] = {
322591,
},
["Cinta de Aço Umbrático"] = {
322594,
},
["Guarda-braços de Aço Umbrático"] = {
322595,
},
["Elo Mental"] = {
322649,
331432,
},
["Expulsão Ácida"] = {
322651,
322654,
322658,
322706,
322709,
},
["Redefinir Variável de Dano Periódico"] = {
322656,
},
["Arremesso Corajoso"] = {
322659,
},
["[DNT] Placeholder RTC: Sin'dane Confrontation"] = {
322660,
},
["Poder Vinculado"] = {
322664,
326122,
},
["Efeito Conjurado"] = {
322667,
},
["[DNT] Kel'Thuzad Ping"] = {
322668,
},
["Retratando Jaina"] = {
322669,
},
["[DNT] Player Too Close"] = {
322671,
},
["[DNT] Extreme Anima Removal"] = {
322672,
},
["[DNT] Placeholder RTC: Sin'dane Moment"] = {
322673,
333614,
},
["Retratando a Capitã Zandalari"] = {
322674,
},
["Jaina ongoing [DNT]"] = {
322677,
},
["Fake Jaina Credit [DNT]"] = {
322678,
},
["Cancel Jaina Exclusion Aura [DNT]"] = {
322679,
},
["Stun [DNT]"] = {
322680,
},
["Cancel Blizzard [DNT]"] = {
322687,
},
["Evocar Ponto Laser"] = {
322688,
},
["Choque de Ânima"] = {
322689,
},
["Quest Aura Removal"] = {
322691,
378401,
},
["Cancel Chained (DNT)"] = {
322699,
},
["[DNT] Maw Trip: Raid Warning"] = {
322701,
},
["Papão Espectral"] = {
322702,
},
["Caminhar"] = {
322703,
348309,
1220994,
1231458,
1247949,
1248469,
1249458,
1329899,
},
["CANCELAR Papão Espectral"] = {
322710,
},
["Luz Sacrílega Refratada"] = {
322711,
322913,
322918,
323006,
},
["Assombração pelas Costas"] = {
322713,
},
["Voo com Xândria"] = {
322714,
325221,
334761,
351962,
352198,
},
["Esmagar Coisas"] = {
322715,
},
["Altar Harmonizado"] = {
322717,
},
["Segurar Rocha"] = {
322718,
},
["Ajustar Estado do Mundo: Felicidade Extra (JDA)"] = {
322728,
},
["Investida Onírica"] = {
322752,
322765,
322769,
322770,
345462,
},
["Siga-me"] = {
322755,
431848,
},
["Pedra de Pecado Inferior"] = {
322764,
322970,
},
["Barragem Fervente"] = {
322768,
322780,
},
["Escombros"] = {
322778,
},
["Arremessar Rocha para Cima"] = {
322782,
},
["Modificador de Escala 90-100%"] = {
322791,
345408,
372691,
},
["Unlock Ember Court [DNT]"] = {
322794,
},
["Ganchos de Carne"] = {
322795,
},
["Ferida Perversa"] = {
322796,
327814,
331415,
339163,
},
["+10 Esfolamento"] = {
322799,
},
["Substituir Cor da Barra de Energia (Vermelho)"] = {
322800,
335561,
},
["Restringir Gancho Pendurado"] = {
322804,
},
["Investida Onírica - Auto-Repulsão"] = {
322807,
},
["Acendendo Velas"] = {
322809,
},
["Aura de Escala das Terras Sombrias"] = {
322810,
},
["Semente do Abismo"] = {
322814,
322815,
335817,
},
["Summon Fire Elemental [DNT]"] = {
322820,
333628,
},
["Constrição Aérea"] = {
322821,
},
["Raiva do Caçador"] = {
322822,
322987,
},
["Quebra-vontades"] = {
322823,
323024,
323026,
},
["Pingente Vilnato"] = {
322824,
326467,
},
["Tocha Vilnata"] = {
322825,
},
["Escudo Vilnato"] = {
322826,
},
["Lâminas Ósseas Afiadíssimas"] = {
322827,
},
["Raridade de Vidro Demoníaco"] = {
322828,
},
["Envoltório da Fúria"] = {
322829,
323076,
},
["Avidez do Espreitador da Escuridão"] = {
322830,
},
["Íris Fantômica"] = {
322831,
323153,
},
["Medalhão do Clarão Sombrio"] = {
322832,
},
["Escudo da Fúria Interminável"] = {
322833,
323220,
352138,
352139,
},
["Casco Furioso"] = {
322834,
},
["Marca do Ogro"] = {
322835,
326486,
},
["Sinete Cambiante"] = {
322836,
},
["Olho Cadavérico"] = {
322837,
326502,
},
["Asa Frenética"] = {
322838,
348338,
},
["Fuga Célere"] = {
322839,
324917,
},
["Força Célere"] = {
322840,
},
["Fúria Célere"] = {
322841,
324919,
},
["Correntes Soturnas"] = {
322842,
},
["Forca Espinhosa do Atormentador"] = {
322843,
},
["Venda da Concentração"] = {
322844,
326510,
},
["Espinho Vara-coração"] = {
322845,
326553,
},
["Presagórjea Ressonante"] = {
322846,
},
["Atiçamento Sinistro"] = {
322847,
},
["Torrente Imolante"] = {
322848,
},
["Bibe do Manáfago"] = {
322849,
},
["Pedra do Adejo"] = {
322850,
},
["Rasgalmas de Zovaal"] = {
322851,
326581,
},
["Pelego Cinzento"] = {
322852,
322997,
},
["Bolsa do Guarda-caça"] = {
322853,
},
["Faixa do Guarda-caça"] = {
322854,
},
["Fetiche Fantômico"] = {
322855,
},
["Arte da Cavalgada sem Fim"] = {
322856,
},
["Sinete do Espreitador de Feras"] = {
322857,
331186,
},
["Envoltório do Espreitador de Feras"] = {
322858,
},
["Mocassins da Ascensão"] = {
322859,
},
["Anel de Estilhaços Odioso"] = {
322860,
331357,
331362,
331363,
},
["Flauta de Skoldus"] = {
322861,
},
["Petisco do Comedor de Almas"] = {
322862,
},
["Colar Ósseo"] = {
322863,
},
["Flauta Impecável de Skoldus"] = {
322864,
},
["Algibeira da Mira Certeira"] = {
322865,
331365,
331366,
350350,
},
["Rações do Acrobata"] = {
322866,
331179,
},
["Visão do Acrobata"] = {
322867,
},
["Cravos Cadavéricos"] = {
322868,
331187,
331188,
348662,
},
["Navalha do Acrobata"] = {
322869,
331369,
},
["Fêmur Felino"] = {
322870,
331193,
},
["Ventos Lavrados"] = {
322872,
},
["Signo das Carapaças"] = {
322873,
},
["Fastígio Queloniano"] = {
322874,
331300,
},
["Emblema da Euforia"] = {
322875,
331190,
},
["Bandagens de Couraça Selvagem"] = {
322876,
},
["Farpas de Permafrio"] = {
322877,
},
["Audácia do Peleiro"] = {
322878,
331283,
331284,
},
["Molho Apetitoso"] = {
322880,
},
["Estratagema Covarde"] = {
322881,
331355,
331356,
336748,
364469,
},
["[DNT] Teleport Player"] = {
322885,
325269,
328057,
},
["Carregando Água Imbuída em Ânima"] = {
322889,
},
["[DNT] Summon Captive"] = {
322894,
},
["Borrasca Lúgubre"] = {
322895,
322898,
322969,
322976,
323891,
324104,
},
["Teleporte Especular: Exterior de Pecádia"] = {
322896,
},
["Teleporte Especular: Interior de Pecádia"] = {
322897,
},
["Autolevel (DNT)"] = {
322899,
},
["Convocar Larva de Gormíneo"] = {
322905,
322909,
},
["\"Ajuda\""] = {
322906,
},
["[DNT] Lich Name Randomization"] = {
322911,
},
["Concentração em Kaal"] = {
322914,
},
["Escondendo-se Atrás da Ruptura"] = {
322916,
322919,
322957,
},
["Submersão de Poeira"] = {
322920,
},
["Lança da Arconte"] = {
322921,
322923,
322924,
322958,
322959,
322962,
322966,
328417,
330480,
330483,
333773,
333774,
333775,
},
["Ember Court - Scenario - Tutorial: Queue Solo [DNT]"] = {
322925,
},
["Pancada Esfacelante"] = {
322936,
1235214,
1245784,
1245788,
1245789,
},
["Retornar à Carruagem"] = {
322937,
},
["Arremessar Destroços"] = {
322943,
322945,
322974,
323432,
346036,
},
["Convidado de Honra"] = {
322955,
399316,
},
["Fiat Lux"] = {
322956,
},
["Cerveja Fortificante: Determinação"] = {
322960,
},
["Chapéu do Chá das Cinco"] = {
322964,
322971,
322973,
},
["Countdown to Gust of Wind [DNT]"] = {
322975,
},
["Visões da Luz Sacrílega"] = {
322982,
},
["[DNT] Summon Bell"] = {
322979,
},
["[DNT] Area Trigger Aura on Summon"] = {
322981,
},
["Carrilhão da Pureza"] = {
322983,
323054,
},
["[DNT] Ping Chime: Minus Mob"] = {
322986,
},
["Raio de Kyriano Górjura"] = {
322988,
},
["[DNT] Ping Chime: Normal Mob"] = {
322990,
},
["[DNT] Ping Chime: Lt. Mob"] = {
322992,
},
["[DNT] Ping Chime: Elite Mob"] = {
322994,
},
["Pedra de Pecado Emergente"] = {
322998,
},
["Cacos de Vidro"] = {
323001,
},
["Perder-se em Pensamentos"] = {
325010,
},
["Discutir Sabores de Chá"] = {
325015,
},
["Desfrutar do Aroma"] = {
325016,
},
["Distorcido pelo Caos"] = {
323008,
},
["Liberar Ânima"] = {
323010,
337490,
},
["Escudo de Ânima"] = {
323013,
333874,
},
["Calcinação Sagrada"] = {
323017,
},
["[DNT] On Mob Death"] = {
323027,
},
["Poder do Carcereiro"] = {
323028,
323032,
323045,
323324,
323331,
},
["Hold Candles [DNT]"] = {
323030,
},
["Evocar Malévolo Formal"] = {
323034,
},
["Mordomo Malévolo Formal"] = {
323035,
},
["Asas Laminadas"] = {
323037,
},
["Add Advert to Boot the Beaut [DNT]"] = {
323039,
323040,
323041,
323042,
},
["Calcinação"] = {
413904,
},
["[DNT] Painted Light Red"] = {
323047,
},
["Update Spawns (Random) [DNT]"] = {
323049,
},
["Impact: EmoteTalk [DNT]"] = {
323053,
},
["A Arconte"] = {
323061,
},
["Luz Coalescida"] = {
323062,
},
["Aura de Prevenção de Coleira de Gancho Pendurado"] = {
323063,
},
["Cancelar Aura de Prevenção de Coleira de Gancho Pendurado"] = {
323065,
},
["Matriz de Comando Ativada"] = {
323066,
},
["Lista de Convidados"] = {
323073,
},
["Ressonância Maléfica"] = {
323075,
323092,
323112,
323113,
1310732,
1310733,
1310734,
},
["[DNT] Painted Light Green"] = {
323077,
},
["[DNT] Painted Light Purple"] = {
323078,
},
["Chaveiro do Carlinhos"] = {
323079,
},
["Ânima Bruta"] = {
323080,
330683,
336562,
},
["Evocar Laser de Maldracita - Aura"] = {
323087,
},
["Fragmento de Vida"] = {
323088,
323100,
323958,
345496,
345505,
},
["Revestimento Sem Fricção do Ooz"] = {
323536,
},
["Evocar Cristal de Maldracita"] = {
323093,
},
["[DNT] Missile"] = {
342221,
420489,
421585,
421586,
421588,
},
["Troca de Rochas"] = {
323101,
},
["Evocar Laser de Maldracita - Aura - Cancelar"] = {
323102,
},
["Voo com Xândria para a Necrópole"] = {
323103,
},
["Colisão Telecinética"] = {
323124,
323126,
323223,
},
["Deslocamento Sombrio"] = {
339020,
339994,
},
["[DNT] Zone Aura: Unempowered Bell"] = {
323119,
},
["[DNT] Zone Aura: Empowered Bell"] = {
323120,
},
["Carrilhão da Pureza Potencializada"] = {
323121,
},
["Tempestade Estelar de Ânima"] = {
323576,
345503,
},
["Tom da Pureza"] = {
323127,
323128,
},
["Repulsão Telecinética"] = {
323129,
323134,
323135,
},
["Bewildering Pollen (Lockout Aura)"] = {
323145,
},
["[DNT] Ping Alexandros and Xandria to Fight Antolyte"] = {
323147,
},
["Escorno de Ânima"] = {
323155,
323157,
},
["Sabotagem Cruel"] = {
323159,
323207,
},
["Acusado"] = {
323162,
},
["Acusação"] = {
323164,
331299,
},
["Lighting Kit 1"] = {
323165,
},
["Imbuir Catalisador"] = {
324624,
},
["Poder do Laser de Maldracita"] = {
323175,
},
["[DNT] General Trigger 6 - Distract"] = {
323176,
},
["Lágrimas da Floresta"] = {
323187,
323203,
},
["[DNT] Crystal Ping"] = {
323200,
},
["Do Not Give Attribute Credit [DNT]"] = {
323204,
},
["Wrong Answer [DNT]"] = {
323205,
},
["Parasol - Venthyr Female [DNT]"] = {
323206,
},
["Aura Cast Unit Test"] = {
323214,
},
["Renovação de Ânima"] = {
323395,
323400,
},
["Sofrimento Desenfreado"] = {
323230,
323232,
1236954,
1236955,
},
["Periodic: Cast Missile (Ember Court) [DNT]"] = {
323233,
},
["Missile: Summon Manifestation (Ember Court) [DNT]"] = {
323234,
},
["Summon Manifestation (Ember Court) [DNT]"] = {
323235,
},
["Voar com Xândria para o Templo da Coragem"] = {
323306,
},
["Evocar Triquilim"] = {
323307,
323308,
},
["Upgrade Catalyst To Rare (temp name)"] = {
323310,
},
["[DNT] Necro Ping"] = {
323314,
329816,
},
["[DNT] General Trigger 7 - Get Brush"] = {
323321,
},
["FX Test Enchant - Low"] = {
323326,
},
["Gancho de Carne da Pancada Amaciante"] = {
323327,
332629,
},
["Segurar Pedregulho"] = {
323335,
},
["[DNT] Spider Ping"] = {
323338,
328119,
},
["Temel!"] = {
323339,
},
["Escuridão Aderente"] = {
419670,
},
["Sentença de Xândria"] = {
323403,
},
["Teste de Thanator"] = {
323369,
323817,
323818,
324132,
},
["Ghost Shadowy Visual"] = {
323370,
},
["[DNT] Ping Questgiver"] = {
323371,
325135,
},
["Guarda-sol \"Totalmente Seguro\" de Theotar"] = {
323374,
323408,
323472,
},
["[DNT] Near Training Gem"] = {
323377,
},
["[DNT] Summon Area Trigger"] = {
323379,
324962,
325576,
335369,
},
["Liberar Pecado"] = {
323380,
323381,
328341,
},
["[DNT] Anima Pick Up Visual"] = {
323383,
},
["Impacto da Coleta de Ânima"] = {
323384,
},
["[DNT] Clean Up"] = {
323386,
338645,
422309,
422311,
1285468,
},
["Ritual da Desgraça"] = {
323392,
323393,
323398,
328791,
328861,
328872,
328893,
343986,
},
["Monitor de Cura"] = {
323397,
},
["Reflexo da Culpa"] = {
323402,
},
["Mensagem Importante"] = {
323404,
},
["Pedra de Pecado Estilhaçante"] = {
323405,
},
["Ferida Grosseira"] = {
323406,
},
["Estágio: Iniciar Acepipes"] = {
323417,
},
["Fuga!"] = {
323420,
332128,
336171,
350180,
},
["Marca Inferior do Cruzado"] = {
323421,
},
["Marca do Cruzado"] = {
323422,
334208,
},
["Marca Superior do Cruzado"] = {
323423,
},
["Vamos Voar de Guarda-sol"] = {
323424,
},
["Pouso de Visgo"] = {
323426,
},
["Dissolução de Entrada do Bastião"] = {
323429,
325635,
},
["Fim de Local"] = {
323430,
},
["Comer Mundo"] = {
323433,
323873,
},
["Exit Vignette"] = {
323439,
},
["Vignette Area Trigger"] = {
323440,
},
["Penalidade Oculta de Orgulho"] = {
323441,
},
["Glamour de Reldorn"] = {
323447,
323448,
},
["Handmade Parasol (Permanent) [DNT]"] = {
323449,
},
["Contador de Canalização"] = {
323451,
323452,
323512,
323513,
345159,
345160,
},
["[DNT] Moonberry Dye"] = {
323453,
},
["Visual [DNT]"] = {
323454,
324282,
396939,
404787,
405163,
405889,
406715,
409193,
409393,
409731,
409737,
409753,
409781,
409823,
409827,
410302,
410304,
410348,
410350,
411951,
411953,
412404,
412511,
413952,
416239,
422249,
422640,
433864,
433868,
454499,
463995,
464229,
470568,
471868,
472381,
472623,
474706,
474708,
1219669,
1223043,
1224016,
1224529,
1224530,
1224549,
1224648,
1226644,
1227354,
1227364,
1227374,
1231321,
1231647,
1232744,
1235124,
1243647,
1256886,
1257050,
1263162,
1265049,
1270642,
1270854,
1270878,
1270891,
1270892,
1285021,
1285023,
1287952,
},
["Holding Chalice [DNT]"] = {
323465,
},
["Queda de Dragador"] = {
323467,
},
["[DNT] Anima Impact"] = {
323469,
},
["Arremessar Cutelo"] = {
323471,
323489,
323496,
327389,
},
["Evocar General Draven"] = {
323475,
},
["Ritual do Desafio"] = {
323479,
},
["Arremesso"] = {
323483,
},
["Resgate!"] = {
323484,
323487,
},
["I'm Busy [DNT]"] = {
323490,
},
["Bombardeamento Kyriano"] = {
323493,
323494,
323519,
334908,
334910,
353231,
},
["Efeito Mítico de Bomba de Ânima"] = {
323495,
},
["[DNT] Fake Combat"] = {
323522,
323532,
1263298,
1318896,
},
["[DNT] Fake Attack"] = {
323525,
323530,
323533,
323534,
1263299,
1263300,
},
["Passo: Iniciar Cerimônia de Encerramento"] = {
323527,
},
["Entrar em Thanator"] = {
323528,
328145,
328160,
334551,
338288,
342935,
},
["Passo: Iniciar Tributo"] = {
323529,
323776,
},
["Arauto da Festa"] = {
323535,
},
["[DNT] Channel Anima (Ritual Crystals)"] = {
323539,
},
["Sussurro da Fada"] = {
323541,
},
["Estátua de Brutamontes Litonato"] = {
323550,
},
["Credit - Sinstone A Examined [DNT]"] = {
323555,
},
["Arremessar Gelatina"] = {
323563,
327880,
},
["Bagunça"] = {
323565,
323571,
454729,
454732,
454736,
458133,
},
["Borrifo Roxo"] = {
323566,
1216110,
},
["Borrifo Verde"] = {
323568,
326671,
1216108,
},
["Peste Ondulante"] = {
328031,
330098,
331922,
},
["Investida Ensanguentada"] = {
323575,
328032,
},
["A Cena da Corte"] = {
323577,
323578,
323579,
342829,
},
["Free Hands [DNT]"] = {
323580,
},
["Espelho Nathriano"] = {
323581,
323582,
345767,
},
["Dessert Destruction [DNT]"] = {
323584,
},
["Portal da Necrópole"] = {
338899,
338900,
},
["Verificando"] = {
323586,
384104,
388416,
416077,
437024,
},
["Bênção dos Olhos"] = {
323591,
},
["Holding Cake [DNT]"] = {
323595,
344322,
},
["Cortejo Espectral"] = {
323597,
323743,
},
["Ambrosia Saltito de Mel"] = {
323603,
},
["Saltito de Mel"] = {
323604,
},
["Fixação Assombrosa"] = {
323605,
323656,
},
["Devastação Sombria"] = {
324170,
1304925,
1304929,
1304930,
1304947,
1316062,
},
["Botinas de Alma"] = {
323612,
},
["Sacrifício Inabalável"] = {
323610,
},
["Fardo do Pecado"] = {
323611,
326693,
338569,
361609,
365318,
365320,
},
["Pecado Transbordante"] = {
323613,
323635,
},
["Pulso de Crescimento de Casulo do Jardim"] = {
323616,
},
["Imbuir Espírito"] = {
347873,
347875,
347876,
347877,
347878,
347879,
347880,
347881,
347882,
347883,
347884,
347885,
},
["Batendo Carteira"] = {
323622,
323691,
323698,
},
["Jardim de Ardena Incomum"] = {
323628,
},
["Jardim de Ardena Raro"] = {
323630,
},
["[DNT] Consume Souls"] = {
323631,
},
["Jardim de Ardena Épico"] = {
323632,
},
["[DNT] Eating Souls"] = {
323633,
333869,
},
["A Caçada"] = {
337431,
345396,
345422,
348302,
362221,
370973,
1227669,
1227809,
1227811,
1227838,
1227847,
1237067,
1245835,
1252509,
1252535,
1301674,
1305801,
1305802,
1305805,
1305808,
},
["Cuspe Tocado pela Gorja"] = {
323643,
323644,
323645,
},
["Holding Mushroom 1 [DNT]"] = {
323653,
},
["Flagelação"] = {
337052,
349939,
},
["Estouro Gasoso"] = {
323661,
323664,
341695,
341696,
},
["Veneno Massacrante"] = {
323658,
},
["Feitiços Kyrianos"] = {
323663,
},
["Credit - Sinstone B Examined [DNT]"] = {
323671,
},
["Credit - Sinstone C Examined [DNT]"] = {
323672,
},
["Golpes Devastadores"] = {
323675,
323676,
},
["Fenda Agarradora - Cosméticos de Criatura"] = {
323686,
},
["Carne Maculada"] = {
323694,
},
["Orbe de Comunicação"] = {
323697,
},
["Ping Self: Start Work (-Attribute) [DNT]"] = {
323700,
},
["Exanimação"] = {
323702,
323709,
},
["Tubbins's Tea (Permanent) [DNT]"] = {
323704,
},
["Baluarte Necrótico"] = {
323713,
349868,
},
["Mergulho Kyriano"] = {
323715,
323717,
332689,
332690,
332870,
332872,
},
["Pó de Ilusionismo"] = {
323723,
},
["Folhas Temporais"] = {
323725,
},
["Disfarce da Lua"] = {
323729,
},
["Anim Replacement - Hover"] = {
323731,
},
["Teleporte Especular: Pecádia"] = {
323738,
},
["Impacto Residual"] = {
353396,
353403,
},
["Semblante Efêmero"] = {
323741,
},
["Teleporte Especular: Câmara Esquecida"] = {
323742,
},
["Cosmético de Círculo Pontilhado"] = {
323745,
323747,
},
["Chamado ao Bastião"] = {
323746,
323751,
},
["Pisar em Carne"] = {
323748,
},
["Recipiente da Expiação"] = {
323749,
335365,
335368,
},
["Aparecimentos Iniciais"] = {
323756,
},
["Carne Residual"] = {
323759,
},
["Torso Eterno"] = {
323879,
},
["Vínculos Eternos"] = {
323923,
},
["Teleporte Especular: Reduto das Brasas"] = {
323763,
},
["Ping de Massacre"] = {
323765,
},
["Desafio de Emeni"] = {
323766,
},
["Lançamento da IA - Consertando"] = {
323767,
},
["Crédito de Abate: Abrir Baú Desgastado"] = {
323774,
},
["Ira Dominante"] = {
323778,
},
["Visuais de Gás Asfixiante"] = {
323784,
},
["Botão-da-noite Selvagem"] = {
323787,
},
["Manifestação de Inveja"] = {
323788,
323789,
},
["Roteiro de Cena"] = {
323795,
},
["Combinar Pó d'Alma"] = {
323796,
},
["Combinar Estilhaço Sagrado"] = {
323797,
},
["Ping de Coleta"] = {
323803,
},
["Stand Var 0"] = {
323805,
},
["Borrão Perfurante"] = {
323810,
323821,
335915,
},
["Piercing Blur Cosmetic Shadowy Visual"] = {
323814,
},
["Vingadora Perjura"] = {
323816,
},
["Baluarte Eterno - Topo"] = {
323820,
},
["Imbuído - VISUAIS DE TESTE"] = {
323830,
},
["Renascimento Amaldiçoado"] = {
323835,
323837,
},
["Abrir Porta Nebulosa"] = {
323839,
323844,
},
["Impulso Perverso"] = {
323845,
323846,
323880,
},
["Neutralizar Catalisador"] = {
323847,
},
["Soul Cosmetics"] = {
323850,
},
["Pulso do Além"] = {
323852,
},
["Palavra de Nathria"] = {
323858,
323859,
},
["Escavação Virulenta"] = {
323860,
},
["Algibeira da Peste de Marileth"] = {
323870,
},
["Aura da Forja"] = {
323868,
},
["Spotlight Cosmetic"] = {
323869,
},
["Play Scene (DNT)"] = {
323872,
324492,
344999,
346561,
346600,
406718,
456357,
},
["Credit - Ingredient A Mixed [DNT]"] = {
323874,
},
["Credit - Compelled Venthyr Resolved [DNT]"] = {
323875,
},
["Envolvimento Brumal"] = {
323881,
323888,
},
["Obliterar Alma"] = {
323890,
323994,
325114,
},
["Podar os Galhos"] = {
323883,
323886,
325465,
},
["Mojo Maior do Bwonsamdi"] = {
323884,
},
["Credit - Poison Ready [DNT]"] = {
323887,
},
["Alma da Gorja"] = {
323906,
346798,
},
["Teleporte: Trono do Prócer"] = {
323912,
324272,
338624,
345729,
},
["Litonato Portando Lata de Ânima"] = {
323922,
},
["Teleporte para Jardim de Ardena"] = {
323933,
324002,
},
["Iniciar Conversa"] = {
325198,
325199,
325200,
401149,
404237,
404345,
404346,
404347,
404348,
404349,
404350,
404351,
404352,
404353,
404354,
404985,
404986,
404987,
404988,
410697,
410986,
},
["Catar Arma"] = {
323937,
323955,
},
["Rastreador de Missão Índigo"] = {
323939,
},
["Rastreador de Missão - Calix"] = {
323942,
},
["Rastreador de Missão - Serra"] = {
323948,
},
["Rastreador de Missão - Moriaz"] = {
323949,
},
["Desprendimento"] = {
323953,
323993,
324053,
324056,
324060,
},
["Remover Cabeça"] = {
323963,
344247,
344249,
345574,
345575,
345576,
},
["Desaparecimento de Paragão"] = {
323960,
},
["Resistir ao Controle"] = {
323966,
},
["Fugir do Controle"] = {
323968,
},
["Lar da Morte"] = {
323970,
},
["Reviver Aqui"] = {
323974,
},
["[DNT] Kill Credit: Colossus"] = {
323975,
},
["[DNT] Kill Credit: Goliath 02"] = {
323976,
},
["Túnel/Clima Intermediário"] = {
323977,
343644,
},
["[DNT] Kill Credit: Goliath 01"] = {
323979,
},
["Conexão Vital"] = {
323981,
323983,
323984,
},
["[DNT] Cancel Barrel Aura"] = {
323985,
},
["Fluxo Envigorante"] = {
323987,
325025,
},
["Presença Contundente"] = {
323989,
323990,
},
["Raio de Tigre Potencializado"] = {
323999,
},
["Aconselhador"] = {
324005,
},
["Mercadora G'exa - Testador de Jogador"] = {
324006,
324007,
},
["Dilacerar Almas"] = {
324012,
336749,
1259682,
1259683,
1259684,
},
["Ping: Combat Stage Started (JDA)"] = {
324013,
},
["Ping: Entertainment Stage Started (JDA)"] = {
324014,
},
["Necrosfera"] = {
324018,
324032,
},
["Aterrissagem Esmagadora"] = {
324019,
},
["No Combat Credit [DNT]"] = {
324020,
362698,
},
["Carta de Negraluna de Voracidade"] = {
324035,
},
["Carta de Negraluna de Repouso"] = {
324036,
},
["Carta de Negraluna de Putrescência"] = {
324037,
},
["Carta de Negraluna de Indomável"] = {
324039,
},
["Borrifo de Espírito de Equipe"] = {
324040,
},
["AI Cast - Ingredient Mixed [DNT]"] = {
324055,
},
["Lançar Quebraossos"] = {
324061,
},
["Espigão Ósseo Serrilhado"] = {
324073,
324074,
325333,
328547,
328548,
328549,
335940,
341277,
343217,
385424,
394036,
394038,
455366,
},
["Por Honra - Piloto de Missão Mundial"] = {
324075,
},
["Kill Credit: For Honor"] = {
324077,
324078,
},
["Summon Vol'jin (DNT)"] = {
324080,
324081,
},
["Resplendor Rutilante"] = {
324092,
325747,
325752,
327107,
337778,
372986,
},
["Kit de Armadura Desolado"] = {
324087,
},
["Essência de Z'rali"] = {
324089,
},
["Transcender a Carne"] = {
324091,
},
["Clue 01  (DNT)"] = {
324093,
},
["Clue 02  (DNT)"] = {
324095,
},
["Cada Um por Si"] = {
324099,
},
["Teleporte: Toxxulanar"] = {
324100,
},
["[DNT] Greeter Image Spawn"] = {
324101,
},
["[DNT] Armor Rack Credit"] = {
324107,
},
["Ativar Caixote de Corretor"] = {
324111,
},
["Jogar Lixo"] = {
324115,
354572,
},
["[DNT] Spawn Slime"] = {
324116,
324120,
},
["Feitiço de Interação de Cobertura"] = {
324117,
324124,
324302,
330056,
330058,
},
["Conjurar Baú de Lembranças"] = {
324130,
},
["[DNT] Spawn Caster"] = {
324133,
324134,
},
["[DNT] Spawn Melee"] = {
324135,
324136,
324137,
},
["[DNT] Summon Kleia"] = {
324138,
325731,
326904,
331177,
331792,
331793,
},
["[DNT] Spawn Void Lord"] = {
324139,
324140,
},
["Estandarte do Conquistador"] = {
335931,
},
["[DNT] Ping Kleia 02"] = {
324144,
},
["Disparo Esfolador"] = {
337046,
},
["[DNT] Spawn Voidcaller"] = {
324151,
324152,
},
["Cinzelando"] = {
324155,
324157,
},
["Estado de Vórtice"] = {
324158,
},
["Carregando Pinha-de-ânima"] = {
324159,
},
["Trauma Curado"] = {
324161,
},
["[DNT]UseStanding: Fungus"] = {
324162,
},
["AI Cast - Propose Toast [DNT]"] = {
324166,
},
["Drenando Ânima"] = {
324167,
},
["Jogar Pinha-de-ânima"] = {
324168,
},
["Kill Credit: Seed Hunting"] = {
324169,
},
["[DNT] Bench Kicker"] = {
324173,
324174,
},
["Projétil de Impulso Perverso"] = {
324175,
324176,
324177,
},
["Empurrar Carrinho de Mão de Fungo"] = {
324178,
},
["Fera do Brejo"] = {
324187,
},
["Evoca a Paragona da Pureza"] = {
324188,
},
["Graça Purificante"] = {
324189,
324191,
},
["Summon Ashamane (DNT)"] = {
324192,
},
["Summon Ashamane  (DNT)"] = {
324193,
},
["Missiva de Versatilidade"] = {
324195,
},
["Missiva de Maestria"] = {
324196,
},
["Missiva de Acerto Crítico"] = {
324197,
},
["Missiva de Aceleração"] = {
324198,
},
["Furtividade de Ashamane"] = {
324203,
324207,
},
["Investida do Caçador Sombrio"] = {
324204,
},
["Investida de Vol'jin"] = {
324208,
},
["Colapso Gasoso"] = {
324217,
324218,
},
["Portal para Corretor - Loc de Patrulha"] = {
324214,
324219,
334210,
},
["Ashamane's Stealth (DNT)"] = {
324215,
},
["Mortraz"] = {
335936,
},
["Reduto Espreitador"] = {
324222,
324238,
324241,
324245,
324257,
324264,
},
["Ritual Kyriano"] = {
324223,
},
["Forma da Morte"] = {
324227,
324233,
},
["Lâmina de Serra"] = {
324230,
324232,
},
["Masmorra das Catacumbas - Dissolução de Venthyr"] = {
324234,
},
["Retirada do General Kaal"] = {
324244,
},
["Trabalho de Reconstrução"] = {
324246,
},
["Sinful Revelation - Passive (DNT)"] = {
324250,
},
["Summon Hir'eek (DNT)"] = {
324255,
324261,
},
["Summon Shadra (DNT)"] = {
324267,
324268,
},
["[DNT] Crown and Seed Cosmetic"] = {
324275,
},
["[DNT] Vyraz Spawns Ping"] = {
324276,
},
["[DNT] Marileth Ping"] = {
324279,
},
["Cela de Contenção"] = {
324281,
},
["Carregar Estandarte"] = {
324286,
},
["Constelação de Deidade"] = {
324287,
324337,
324339,
324340,
342065,
345609,
},
["Lança de Vinhas"] = {
324336,
324341,
},
["Semblante Sombrio"] = {
324291,
},
["Forja das Almas"] = {
324292,
357623,
},
["Show Attributes Sidebar [DNT]"] = {
324294,
},
["Ambush Test"] = {
324296,
324299,
},
["Barra de Energia do Escudo do Visgo"] = {
324300,
},
["Tomo Ritualístico"] = {
324303,
},
["Barra de Energia do Visgo"] = {
324304,
},
["Sobrecarregar Ânima"] = {
324317,
},
["[DNT] Heirmir Ping"] = {
324313,
},
["Cajado Proscrito"] = {
324316,
},
["Ember Court: Owner Aura (Periodic) [DNT]"] = {
324318,
},
["Kill Credit [DNT]"] = {
334029,
334395,
338355,
338725,
338830,
339138,
347099,
350409,
350779,
350820,
351647,
351751,
351802,
351803,
351804,
351817,
352004,
370755,
371658,
374404,
377916,
382198,
382881,
384199,
385430,
385437,
385439,
385445,
385447,
385526,
387530,
388494,
390390,
398169,
398554,
398972,
400118,
400167,
400170,
400178,
400194,
400257,
400551,
400552,
400553,
400558,
401499,
404253,
406567,
406930,
407455,
407588,
407634,
408312,
410767,
413055,
414037,
414292,
416079,
416838,
417024,
418169,
418195,
418494,
418495,
418496,
418761,
419122,
419142,
420506,
421995,
423446,
423528,
424480,
424485,
424486,
427131,
430943,
431069,
432413,
433278,
434280,
435418,
435419,
435430,
435431,
435432,
435462,
435495,
436183,
438858,
439423,
440304,
441401,
441847,
441862,
441873,
442724,
442738,
446263,
446366,
446375,
447095,
448214,
450161,
450398,
450655,
450656,
450657,
451534,
451544,
451545,
451566,
458398,
458435,
459046,
459758,
460632,
461271,
461620,
461899,
462380,
462484,
462485,
462652,
463141,
464049,
464050,
464051,
464052,
464153,
464154,
464155,
464156,
464715,
464831,
466704,
466887,
470957,
471879,
474371,
1214868,
1215151,
1215723,
1215772,
1215939,
1215954,
1215976,
1216117,
1216184,
1216452,
1216707,
1217118,
1218449,
1218455,
1218460,
1219200,
1219300,
1222962,
1222971,
1224017,
1224440,
1224910,
1225153,
1225376,
1225538,
1226519,
1226762,
1226764,
1226765,
1227003,
1227326,
1227504,
1227506,
1227522,
1228517,
1231451,
1231474,
1235607,
1236529,
1236885,
1237582,
1237912,
1237994,
1238081,
1238313,
1238688,
1244236,
1244338,
1248961,
1248968,
1251768,
1252422,
1254243,
1254327,
1256258,
1260491,
1276486,
1277010,
1278048,
1279527,
1279781,
1282460,
1282476,
1284743,
1284744,
1284745,
1284746,
1284747,
1284748,
1286181,
1286866,
1288138,
1288353,
1288445,
1288448,
1288468,
1296493,
1296494,
1319904,
},
["Máscara do Bwonsamdi"] = {
324322,
324324,
},
["Língua Amarrada"] = {
324325,
324338,
324379,
},
["Maldição da Ruína Aprimorada"] = {
324326,
},
["Escaramuça"] = {
324327,
328198,
334325,
},
["Maw Bestiary Test"] = {
324328,
},
["Force Cast: Play Socialize Anims [DNT]"] = {
324342,
},
["[DNT] Combat Blocker"] = {
324344,
},
["[DNT] Swirl Cosmetic"] = {
324347,
},
["Trégua do Crepúsculo"] = {
324355,
},
["Persuadir"] = {
324359,
324364,
1246748,
},
["Perseguição Crepuscular"] = {
324367,
},
["Salva Atenuada"] = {
324368,
324369,
},
["Rolo de Corda"] = {
324371,
406461,
},
["Foice Fria"] = {
324381,
},
["Espinhos Frígidos"] = {
324387,
},
["Espinhos da Tumba"] = {
324390,
},
["Florete Equipado"] = {
324404,
},
["[DNT] Eat Me"] = {
324410,
},
["Draining Essence (DNT)"] = {
324411,
335387,
335391,
},
["Comer Casulo"] = {
324413,
},
["[DNT] Ping Alexandros and Xandria to Chat about Bastion"] = {
324415,
},
["Evocar Muco Mefítico"] = {
324416,
},
["Ânima de Vol'jin"] = {
324419,
},
["Projétil de Ataque Relâmpago Atroz"] = {
324421,
324423,
},
["PARA: Grupo 1"] = {
324422,
},
["PARA: Local Inicial"] = {
324426,
340135,
340136,
340137,
340138,
},
["Gauntlet Controller Aura"] = {
324430,
},
["Tocou no Fim"] = {
324433,
337930,
},
["Flag Quest: WQ13a (Theotar) [DNT]"] = {
324434,
},
["Flag Quest: WQ13b (Vulca) [DNT]"] = {
324435,
},
["Flag Quest: WQ13c (Gubbins and Tubbins) [DNT]"] = {
324436,
},
["Flag Quest: WQ13d (Lost Sybille) [DNT]"] = {
324437,
},
["[DNT] Test Sound Anima Bastion Channel Beam"] = {
324446,
},
["Talho Dilacerador"] = {
324447,
},
["Barda de Couro Desolado"] = {
324456,
},
["Chamado a Zolramus"] = {
324455,
325850,
},
["Evocar Visgo Vivo"] = {
324460,
},
["[DNT] Sha'lor Gormling Reactions"] = {
324461,
324462,
},
["[DNT] Cancel Sha'lor Gormling Reactions"] = {
324468,
},
["PARA: Sem Saída 1"] = {
324472,
},
["Pré-lançamento"] = {
324474,
326029,
},
["Fonte de Ânima"] = {
324475,
327472,
327473,
327482,
327485,
327493,
328467,
328470,
328471,
338007,
338009,
338012,
},
["PARA: Grupo 2"] = {
324476,
},
["[DNT] Test Sound Anima Bastion Channel Omni"] = {
324486,
},
["PARA: Sem Saída 2"] = {
324487,
},
["PARA: Grupo 3"] = {
324489,
},
["Ping Summons [DNT]"] = {
324495,
},
["Iniciar General Kaal em Combate"] = {
324496,
},
["PARA: Sem Saída 3"] = {
324502,
},
["Onda de Visgo"] = {
324506,
324511,
324513,
324740,
326243,
332865,
333420,
333421,
333422,
448506,
448570,
453036,
453037,
453068,
},
["[DNT] Summon: Famu the Infinite"] = {
324507,
324508,
},
["Chá de Sombras Vivas"] = {
324521,
},
["Pisão Empesteado"] = {
324527,
331236,
333424,
333425,
333426,
446477,
},
["Ping Scout"] = {
324529,
},
["PARA: Grupo 4"] = {
324530,
},
["[DNT] Brazier Visual 01"] = {
324531,
},
["PARA: Grupo 5"] = {
324532,
},
["[DNT] Brazier Visual 02"] = {
324533,
},
["Death Elemental Cosmetics"] = {
324534,
},
["Porcalhão da Festa"] = {
324535,
346526,
346527,
346584,
346802,
},
["Libélumes no Barbante"] = {
324537,
324551,
330812,
359105,
},
["PARA: Sem Saída 4"] = {
324538,
},
["Na Provação"] = {
324539,
},
["[DNT] Beam"] = {
324543,
},
["Interact (Fade to Black and Summon) [DNT]"] = {
324544,
324570,
324580,
324585,
333407,
},
["Cancelar Libélumes"] = {
324546,
},
["Vasculhando Área"] = {
324548,
324633,
},
["Summon Lost Sybille [DNT]"] = {
324550,
},
["PARA: Sem Saída 5"] = {
324552,
},
["PARA: Final"] = {
324553,
},
["Reverse Cast: Lost Sybille Ride [DNT]"] = {
324555,
},
["Credit - Dredger 1 (Cob)  Questioned Credit  [DNT]"] = {
324556,
},
["Credit - Dredger 2 (Dob)  Questioned Credit  [DNT]"] = {
324560,
},
["Credit - Dredger 3 (Slob)  Questioned Credit  [DNT]"] = {
324561,
},
["Ânima Cascateante"] = {
324563,
324564,
324565,
324566,
324643,
324646,
324647,
324648,
},
["Summon Theotar [DNT]"] = {
324571,
},
["Reverse Cast: Theotar Ride [DNT]"] = {
324572,
},
["Reverse Cast: Vulca Ride [DNT]"] = {
324577,
},
["Feitiço de Iniciante"] = {
324578,
},
["Reverse Cast: Tubbins Ride [DNT]"] = {
324583,
},
["Verificador de Alvos da Provação"] = {
324588,
},
["Conversa - Introdução da Masmorra"] = {
324590,
},
["Espanando Chaleira da Sorte"] = {
324591,
},
["AICast: Find Teapot [DNT]"] = {
324592,
},
["Para Oribos"] = {
324594,
351237,
},
["Segurando Cinzel + Lapidando Gema (Sentado)"] = {
324597,
},
["Estado de Cinzas"] = {
324598,
},
["Drinking Tea With Parasol (Sitting) [DNT]"] = {
324602,
},
["Ventos Cinzentos"] = {
324603,
},
["Drinking Two Teas (Sitting) [DNT]"] = {
324606,
},
["Brasa Fumegante"] = {
324607,
},
["Plantar Semente d'Alma"] = {
324625,
},
["Liberando Espírito Restaurado"] = {
324626,
},
["Check: Skip to Start 2 Location [DNT]"] = {
324628,
347702,
},
["[DNT] Kill Credit: Activate Extractor"] = {
324630,
},
["Chamado Revigorante"] = {
324634,
324636,
324638,
},
["Forçado a Servir"] = {
324639,
},
["Tirando Guarda-sol"] = {
324640,
},
["AICast: Find Parasol [DNT]"] = {
324641,
},
["Has Tools [DNT]"] = {
324642,
},
["[DNT] Expel Anima"] = {
324644,
},
["[DNT] Broker Chain on Cage"] = {
324645,
},
["Abrir Guarda-sol"] = {
324651,
},
["Evocar Paragão da Humildade"] = {
324653,
},
["[DNT] Kneel Stun"] = {
324655,
},
["[DNT] Ruiner Smash"] = {
324658,
},
["[DNT] Combat Tracker"] = {
324668,
376809,
},
["Impacto Arcôntico"] = {
324670,
324671,
324705,
},
["Sair do Cenário"] = {
324672,
},
["Ping Ghost"] = {
324673,
},
["Parasol - Venthyr Male [DNT]"] = {
324676,
},
["Summon: Venthyr Loc 1 [DNT]"] = {
324677,
},
["Summon: Venthyr Loc 2 [DNT]"] = {
324678,
},
["Force Cast: Ambushers [DNT]"] = {
324679,
324828,
},
["Carregar Pinha-de-ânima"] = {
324681,
},
["Paixão por Sementes"] = {
324684,
},
["Evocar Pinha-de-ânima"] = {
324685,
},
["Enviar Ping a Litonato"] = {
324686,
},
["Torrente de Cinzas"] = {
324691,
324692,
358625,
},
["Teste de Banda de Ânima"] = {
324700,
},
["Dissolução da Essência de Zrali"] = {
324703,
},
["Porta da Cela"] = {
324704,
324769,
324820,
325354,
328353,
328369,
329469,
},
["Dissolução Cosmética de Zrali"] = {
324707,
},
["Hold Tea - Venthyr [DNT]"] = {
324710,
325899,
},
["AICast: Find Toolkit [DNT]"] = {
324715,
},
["Inspecionando Ferramentas de Vidraçaria"] = {
324716,
},
["Bênção do Resquício Anímico"] = {
324717,
},
["Ativação - Guarda-almas"] = {
324720,
},
["Despedaçar Estilhaços"] = {
324722,
},
["Revelador de Pista"] = {
324723,
331482,
331517,
},
["Nova Profana"] = {
337069,
},
["Obstinado"] = {
324725,
324734,
457529,
},
["Ardena - Jardim - Tutorial - Abandonar"] = {
324726,
},
["Base de Pista"] = {
324727,
},
["Aura do Defensor"] = {
324736,
},
["Evocar Comissário"] = {
324739,
328519,
329312,
332574,
341232,
341233,
341297,
341299,
},
["Teleporte da Arconte"] = {
324741,
},
["Gatilho de Enfurecimento"] = {
324742,
},
["Entregar Frasco"] = {
324743,
324792,
325806,
325809,
325838,
325841,
},
["Sombras Escuras"] = {
324745,
},
["Celestial Guidance - Proc (DNT)"] = {
324747,
},
["Carry Tray [DNT]"] = {
324749,
},
["Evocar Cão de Ossos"] = {
324751,
324752,
},
["Simplório"] = {
324754,
},
["Baú do Tesouro"] = {
324756,
},
["Transferir Ânima"] = {
324759,
324760,
350762,
},
["Manifestação da Ganância"] = {
324761,
324763,
},
["Relatório de Campo da Floresta do Crepúsculo"] = {
324764,
},
["Relatório de Campo de Cristarrubra"] = {
324765,
},
["Relatório de Campo de Elwynn"] = {
324766,
},
["Transformar em Semente"] = {
324767,
344527,
358856,
},
["Sinalizador Fúngico"] = {
324770,
},
["Largar Baú do Tesouro"] = {
324771,
324774,
},
["Sobrecarregado pela Luz"] = {
324775,
},
["Cobertura de Arbusto Espinhoso"] = {
324776,
},
["Fortalecido pelas Sombras"] = {
324777,
},
["Javali Comendo"] = {
324778,
},
["Ardena - Jardim - Tutorial - Abandonar Fase 3"] = {
324780,
},
["Carregar Casulo"] = {
324782,
},
["Ardena - Jardim - Tutorial - Abandonar Fase 4"] = {
324783,
},
["Ardena - Jardim - Tutorial - Abandonar Fase 5"] = {
324784,
},
["Discurso Motivacional"] = {
324785,
351979,
},
["Irmãos Encrenca"] = {
324790,
324794,
351989,
351991,
},
["Carry Bottle [DNT]"] = {
324791,
},
["Match Target's Facing [DNT]"] = {
324793,
337591,
337596,
},
["Impacto de Visgo"] = {
324795,
408719,
412483,
412485,
412549,
},
["Pistola de Gosma"] = {
324796,
},
["Time Lost [DNT]"] = {
324801,
},
["Tracking Spell [DNT]"] = {
324802,
324805,
325008,
325102,
342493,
342530,
342653,
},
["Vendor Access [DNT]"] = {
324803,
},
["Ritual do Alívio"] = {
324804,
},
["Mission Access [DNT]"] = {
324806,
},
["Dismiss [DNT]"] = {
324807,
325422,
358931,
},
["Status: 0% Time [DNT]"] = {
324808,
},
["Status: 25% Time [DNT]"] = {
324809,
},
["Status: 50% Time [DNT]"] = {
324810,
},
["Status: 75% Time [DNT]"] = {
324811,
},
["[DNT] Ping Kyrian to follow Alexandros"] = {
324815,
},
["Punch Repeatedly [DNT]"] = {
324817,
351990,
},
["Cancel: Punch Repeatedly [DNT]"] = {
324818,
},
["Sacudindo a Fechadura"] = {
324819,
},
["Flecha do Aspirante"] = {
324821,
326099,
},
["Arco do Aspirante"] = {
324822,
},
["[DNT] Flag: Bridge Crossed"] = {
324823,
},
["[DNT] Summon Darion"] = {
324826,
324827,
325479,
327516,
333606,
333657,
},
["Summon: Ghoul Loc 1 [DNT]"] = {
324829,
},
["Summon: Ghoul Loc 2 [DNT]"] = {
324830,
},
["Deformado pela Luz"] = {
324832,
},
["Caminhada Óssea"] = {
324833,
},
["Corrupção - Inércia Mortífera 2"] = {
324837,
},
["[DNT] Ping Xandria and Draka to Chat"] = {
324838,
},
["Corrupção - Inércia Mortífera 3"] = {
324839,
},
["[DNT] Body Backpack"] = {
324843,
},
["Mancha Monstruosa"] = {
324844,
},
["Corrupção - Caos Ecoante 3"] = {
324845,
},
["Corrupção - Caos Ecoante 2"] = {
324848,
},
["Corrupção - Caos Ecoante 1"] = {
324850,
},
["Corrupção - Expedito 3"] = {
324851,
},
["Corrupção - Expedito 2"] = {
324852,
},
["Corrupção - Expedito 1"] = {
324853,
},
["Corrupção - Trespassar 3"] = {
324854,
},
["Alma Vulnerável"] = {
324855,
324971,
},
["Corrupção - Trespassar 2"] = {
324856,
},
["Corrupção - Trespassar 1"] = {
324857,
},
["Corrupção - Primoroso 3"] = {
324858,
},
["Corrupção - Primoroso 2"] = {
324860,
},
["Corrupção - Primoroso 1"] = {
324861,
},
["Corrupção - Versátil 1"] = {
324862,
},
["Visão do Futuro"] = {
324863,
347818,
347820,
},
["Corrupção - Versátil 2"] = {
324864,
},
["Corrupção - Versátil 3"] = {
324865,
},
["Corrupção - Severo 1"] = {
324866,
},
["Corrupção - Severo 2"] = {
324868,
},
["Corrupção - Severo 3"] = {
324870,
},
["Contenção de Ânima"] = {
324871,
},
["Corrupção - Evasivo 3"] = {
324874,
},
["Corrupção - Evasivo 2"] = {
324875,
},
["Corrupção - Canalizador 1"] = {
324877,
},
["Remover Aplicação"] = {
324878,
398387,
},
["Corrupção - Canalizador 2"] = {
324879,
},
["Corrupção - Canalizador 3"] = {
324880,
},
["Corrupção - Vislumbre de Clareza"] = {
324881,
},
["Corrupção - Ritual do Caos 1"] = {
324882,
},
["Corrupção - Ritual do Caos 2"] = {
324884,
},
["Corrupção - Ritual do Caos 3"] = {
324885,
},
["Corrupção - Apêndice Retorcido 1"] = {
324886,
},
["Corrupção - Apêndice Retorcido 2"] = {
324887,
},
["Corrupção - Apêndice Retorcido 3"] = {
324888,
},
["Corrupção - Estrelas Infinitas 1"] = {
324889,
},
["Corrupção - Estrelas Infinitas 2"] = {
324890,
},
["Corrupção - Estrelas Infinitas 3"] = {
324891,
},
["Corrupção - Vitalidade Fervilhante 1"] = {
324892,
},
["Corrupção - Vitalidade Fervilhante 2"] = {
324893,
},
["Corrupção - Vitalidade Fervilhante 3"] = {
324894,
},
["Corrupção - Evasivo 1"] = {
324895,
},
["Corrupção - Pulso Acelerado 1"] = {
324896,
},
["Corrupção - Pulso Acelerado 2"] = {
324897,
},
["Corrupção - Pulso Acelerado 3"] = {
324898,
},
["Corrupção - Mente Afiada 1"] = {
324899,
},
["Corrupção - Mente Afiada 2"] = {
324900,
},
["Corrupção - Mente Afiada 3"] = {
324901,
},
["Corrupção - Ferida Torrente"] = {
324902,
},
["Corrupção - Verdade Inefável 1"] = {
324903,
},
["Corrupção - Verdade Inefável 2"] = {
324904,
},
["Corrupção - Devastação do Crepúsculo 1"] = {
324905,
},
["Corrupção - Devastação do Crepúsculo 2"] = {
324906,
},
["Corrupção - Devastação do Crepúsculo 3"] = {
324907,
},
["Espancamento Furioso"] = {
324909,
324922,
337683,
340818,
340819,
},
["Enviar Evento - Ta'eran"] = {
324916,
},
["Arremesso de Glóbulo"] = {
324920,
},
["Estouro de Espinheiro"] = {
324923,
341895,
426587,
1234743,
},
["[DNT] Summon Spell Focus"] = {
324925,
324942,
},
["Reproduzir RTC: Vínculo de Almas com Mikâniko"] = {
324927,
},
["Vontade de Lisônia"] = {
324929,
},
["Carregar Materiais Brutos"] = {
324930,
},
["Iniciar Conversa Particular"] = {
324931,
324934,
324935,
324936,
324938,
324939,
324940,
324941,
324943,
324944,
324945,
324949,
324950,
324951,
324952,
324953,
348184,
348185,
348188,
},
["[DNT] Kill Credit: Raw Materials"] = {
324932,
},
["[DNT] Cancel Carry Aura"] = {
324933,
},
["Espanando"] = {
324937,
},
["[DNT] Summon Alluvium"] = {
324947,
},
["Extraindo Tutano Maldraxxi"] = {
324948,
},
["Breakable BarSweepStand"] = {
324954,
},
["Refletir"] = {
324955,
324956,
324959,
324960,
324963,
324964,
},
["[DNT] Sika Read Scroll"] = {
324957,
},
["[DNT] Mod Phase Shift : Cave Forge with Heirmir"] = {
324958,
},
["[DNT] Sophone Holds the Flame"] = {
324961,
},
["[DNT] Kill Credit: Creatures"] = {
324965,
324967,
324969,
},
["O Estandarte do Prócer"] = {
324966,
324968,
324970,
},
["Procurar Catalisador"] = {
324981,
324985,
},
["Mordida do Véu da Névoa"] = {
324986,
324987,
},
["Disparo Anunciado: Cabeça"] = {
324992,
325033,
},
["Disparo Anunciado: Braço"] = {
324993,
325034,
},
["Disparo Anunciado: Perna"] = {
324994,
325036,
},
["Thanator"] = {
324995,
324996,
324999,
325007,
325044,
325045,
325047,
325049,
325050,
325051,
325053,
325054,
325055,
325623,
325625,
},
["Lâminas de Muitos Olhos"] = {
325001,
325002,
},
["Drinking Tea (Sitting) [DNT]"] = {
325003,
450327,
},
["Essência Esgotada"] = {
325011,
},
["Tempo de Refletir"] = {
325012,
},
["Talent Access [DNT]"] = {
325014,
},
["Ardenweald - Garden - Tutorial - Phase 6 abandon"] = {
325017,
},
["Sitting [DNT]"] = {
325018,
},
["Mineração de Shadowlands"] = {
325019,
},
["Rasgo no Véu da Névoa"] = {
325021,
},
["Revés Serrilhado"] = {
325022,
329321,
342250,
344993,
358224,
},
["Mandíbulas Rochosas"] = {
325024,
329324,
},
["State FX"] = {
325026,
},
["Chakram da Morte"] = {
335932,
},
["Da Carne"] = {
325029,
},
["Identificando Catalisador"] = {
325039,
},
["Selecionar Nortúndria"] = {
325042,
},
["Ajoelho"] = {
325061,
},
["Extrair Pecados"] = {
325063,
326542,
},
["Pecados e Sofrimento"] = {
325064,
339615,
342288,
},
["Chifre da Caçada Selvagem"] = {
325268,
},
["Encarar seus Inimigos"] = {
372126,
372127,
},
["Summon Warlord Grimaxe (DNT)"] = {
325075,
325076,
},
["Campeão Ascendente"] = {
325077,
334704,
},
["Lutando no Círculo"] = {
325078,
},
["Marcar Pontos de Voo"] = {
325083,
325086,
328167,
328194,
328200,
328202,
328207,
},
["Ping Guardians: Go Away [DNT]"] = {
325088,
},
["Maintain Summon: Chitchat [DNT]"] = {
325089,
},
["Summon Chitchat [DNT]"] = {
325090,
},
["Chi Purificado"] = {
325092,
},
["Sair da Passagem de Bombardeio com Xândria"] = {
325096,
},
["Visual de Porta Ilusória"] = {
325097,
},
["[DNT] Empower Pauldrons"] = {
325098,
},
["[DNT] Empower Pauldrons Visual"] = {
325100,
},
["Lisonjeado"] = {
325101,
},
["Flattery Access [DNT]"] = {
325103,
},
["Cumprimentar"] = {
325104,
},
["Barra de Energia da Lâmina Venenosa"] = {
325105,
},
["[DNT] Gorger Stomp"] = {
325106,
},
["Summon Throg (DNT)"] = {
325107,
},
["Summon Throg - Combat Training (DNT)"] = {
325108,
},
["[DNT] Despawn Kleia"] = {
325110,
},
["Interact (Send Event) - Witherfall Ruins [DNT]"] = {
325111,
},
["Guarda-sol Roubado"] = {
325112,
},
["[DNT] Abandon Quest"] = {
325113,
361681,
468976,
470481,
1223584,
1224559,
1224571,
1260509,
1260510,
},
["Liberação de Ânima"] = {
339073,
339100,
},
["Kill Credit: Find Parasol [DNT]"] = {
325120,
},
["[DNT] Ping: Crucible Complete"] = {
325123,
},
["AICast: Place Parasol [DNT]"] = {
325124,
},
["Horde Introduction (DNT)"] = {
325125,
},
["Reproduzindo Cena do Guarda-sol"] = {
325126,
},
["Evocar Comedor de Almas"] = {
325127,
325176,
347222,
},
["Lisonja"] = {
325129,
},
["Procurando Kit de Ferramentas"] = {
325132,
},
["AICast: Loot Crate [DNT]"] = {
325134,
},
["Mission Disabled [DNT]"] = {
325138,
},
["Restos Kyrianos"] = {
325141,
325152,
},
["Talent Visual [DNT]"] = {
325144,
325146,
},
["Abrir Recipiente de Ânima"] = {
325145,
},
["AICast: Place Toolkit [DNT]"] = {
325148,
},
["Colocando Kit de Ferramentas de Vulca"] = {
325149,
},
["Membros Deslindados"] = {
325151,
},
["Disparador de Seda"] = {
325154,
325155,
325637,
},
["AICast: Loot Teapot [DNT]"] = {
325156,
},
["Pegando Chaleira Largada"] = {
325157,
},
["Contém Golias"] = {
325158,
},
["Dragador Convocado"] = {
325160,
},
["AICast: Place Teapot [DNT]"] = {
325161,
},
["Colocando Chaleira do Truco"] = {
325162,
},
["[DNT] Anima Barrier - Parallel to Ground"] = {
325167,
},
["Teleport to Finale Scenario [DNT]"] = {
325168,
},
["Assassina da Ninhada"] = {
325170,
332314,
},
["Escudo Valente"] = {
325171,
},
["Check: Skip to Start 3 Location [DNT]"] = {
325172,
},
["Check: Skip to Start 4 Location [DNT]"] = {
325173,
},
["Visual Sombrio de Fantasma"] = {
325175,
},
["Chamas Celestiais"] = {
325177,
1263353,
},
["[DNT] Dummy - Nothing Happens"] = {
325178,
351618,
},
["Animar Temorcego"] = {
325179,
325185,
325187,
},
["Summon Grimaxe - Combat Training (DNT)"] = {
325180,
325181,
},
["Contundir"] = {
325182,
},
["Ataque Contundente"] = {
325183,
},
["Ânima Livre"] = {
325186,
341130,
341183,
341249,
344136,
344137,
344138,
},
["Escudo Descartado"] = {
325189,
325191,
328050,
328051,
328397,
},
["Evocar Corretor"] = {
325192,
325193,
},
["Evocar Chi-Ji, a Garça Vermelha"] = {
343818,
343821,
},
["Latido"] = {
325204,
},
["Screen Effect: Bright Light [DNT]"] = {
325206,
},
["Screen Effect: Dark Spot [DNT]"] = {
325207,
},
["Invocar Chi-Ji, a Garça Vermelha"] = {
325211,
},
["Cerveja Pó de Osso"] = {
335937,
},
["Glifo de Destruição"] = {
325219,
},
["Cifra Caótica"] = {
325220,
},
["Injeção de Ânima"] = {
325223,
},
["Leque de Lâmina Venenosas"] = {
325230,
},
["[DNT] Vision"] = {
325231,
358840,
},
["Tral'ruthen"] = {
325235,
},
["Breakable WAScrubbing 01 (Upper Only)"] = {
325237,
},
["Segurando Lápide"] = {
325239,
},
["Carregar Pilha de Caixotes (2)"] = {
325242,
},
["Carregar Pilha de Caixotes (3)"] = {
325244,
},
["Carregar Esporo"] = {
325247,
},
["Prospecção: Shadowlands"] = {
325248,
},
["Impacto de Escavação"] = {
325250,
},
["Pecado do Orgulho"] = {
325251,
},
["Foco do Orgulho"] = {
325252,
},
["Ping Emeni Stitchyard"] = {
325253,
},
["Espetos de Ferro"] = {
325254,
325257,
325260,
325261,
325262,
351872,
},
["Mestre da Morte"] = {
408375,
},
["Luxúria Ardente"] = {
325263,
},
["Aproveite o Momento"] = {
394745,
},
["Mete Bala!"] = {
325266,
},
["Ira Devota"] = {
325272,
},
["Poder Sedentário"] = {
325276,
},
["Celeridade Preguiçosa"] = {
325282,
},
["Corpo do Constructo: \"Cordi\""] = {
325284,
},
["Barra de Poder"] = {
325285,
},
["[DNT] Energize Missile"] = {
325286,
},
["Seta Dizimadora"] = {
335942,
},
["[DNT] Ping: Jaina Found"] = {
325290,
},
["Devoção Fervente"] = {
325291,
},
["[DNT] Energize Medium"] = {
325292,
},
["[DNT] Event: DKs Advance to Calcis"] = {
325293,
},
["Kill Credit: Alexandros Area Secured"] = {
325295,
},
["Summon Warlord Breka (DNT)"] = {
325301,
325302,
},
["Escolha da Gorja"] = {
325310,
},
["Efeito de Tela"] = {
325311,
367709,
369625,
},
["Ativar Runa de Elite"] = {
325313,
325317,
},
["Movimento Acelerado"] = {
325316,
},
["Pecado da Inveja"] = {
325320,
},
["[DNT] Scene - Kyrian Ambush"] = {
325323,
},
["9.0 Jewelcrafting - Gem Counter (DNT)"] = {
325328,
},
["9.0 Jewelcrafting - Cut Blue Gem (DNT)"] = {
325329,
},
["Círculos Feérios"] = {
325330,
},
["Fechar Recipiente de Ânima"] = {
325332,
},
["Dissolução de Maldraxxus"] = {
325334,
},
["Straddling Jewel Doublet - Aura (DNT)"] = {
325335,
},
["Gerar Impacto"] = {
325337,
1221950,
},
["Energizar Meio"] = {
325339,
},
["Energizar Projétil"] = {
325340,
},
["Forçar Lançamento de Energizar"] = {
325342,
},
["[DNT] Heirmir Moves to Forge"] = {
325343,
},
["Torghast - Elite Rune Boss Aura"] = {
325344,
},
["Redimensionador Sobrecarregado"] = {
325347,
325348,
},
["Inveja Faminta"] = {
325349,
},
["Fragmentos Destrutivos"] = {
325350,
},
["Sortilégio"] = {
325352,
328776,
},
["Imunidade ao Projétil do Glifo de Destruição"] = {
325353,
},
["Lança Górjura"] = {
325355,
331241,
335027,
335064,
352195,
353406,
},
["[DNT] Placeholder RTC - Week 7"] = {
325358,
},
["Rito de Supremacia"] = {
325371,
325390,
325723,
325724,
325791,
327440,
},
["Impacto do Redimensionador"] = {
325364,
},
["Re-Sizer Blast (DNT)"] = {
325365,
},
["Pontos de Combo"] = {
325367,
},
["Re-sizer Slaughter (DNT)"] = {
325368,
},
["Mograine Carregado"] = {
325370,
326631,
},
["Taxa de Regeneração de Energia"] = {
325372,
},
["[DNT] Test Sound Anima Bastion Forsworn Channel Beam"] = {
325375,
},
["Consumir Ponto de Combo"] = {
325376,
},
["[DNT] Placeholder RTC : Ossium Horror Spawn"] = {
325377,
333529,
347266,
},
["Graça Restauradora"] = {
325378,
},
["Expor Desejos"] = {
325379,
331911,
331968,
331969,
331970,
341621,
},
["Escolha"] = {
325383,
325409,
325410,
422092,
422101,
428561,
442306,
449861,
463366,
1228224,
1267127,
1299491,
1299492,
},
["Coberto de Vergônteos"] = {
325388,
},
["Cancelar 1 Aplicação de Coberto de Vergônteos"] = {
325389,
},
["Botão Extra de Ação"] = {
325391,
336664,
},
["Nenhum Vergônteo em Mim"] = {
325392,
},
["Temp Objective Check (DNT)"] = {
325394,
},
["Tecer Clones Sombrios"] = {
325396,
},
["Open Door + Reset All [DNT]"] = {
325398,
},
["Terralém Selecionada"] = {
325400,
},
["Rough Landing (DNT)"] = {
325401,
},
["[DNT] Validated Conversation Begin"] = {
325402,
},
["[DNT] Calcis Teleport"] = {
325403,
325405,
325411,
325412,
},
["Lâmina Rúnica Carregada"] = {
325404,
335589,
352724,
},
["[DNT] Bootus Conversation"] = {
325414,
},
["Shadowlands Soul - Anim Replacements [DNT]"] = {
325416,
},
["Reabsorver Ânima"] = {
325424,
325433,
344840,
},
["Evocar Sinistracha"] = {
325428,
325429,
},
["Voo com Kynthia"] = {
325431,
},
["[DNT] Body Burst"] = {
325432,
},
["[DNT] In Range"] = {
325434,
},
["[DNT] Out of Range"] = {
325435,
334303,
},
["[DNT] Range Trigger"] = {
325436,
334304,
},
["Arremessar Gostosura"] = {
325438,
},
["[DNT] Summon Jaina"] = {
325439,
326478,
326479,
327512,
},
["Ataque Arrebatador"] = {
325440,
},
["Spawn FX"] = {
325441,
327231,
328335,
328599,
336544,
336548,
336557,
339293,
},
["Vencido"] = {
325442,
},
["Incubação Concluída"] = {
325445,
},
["Guerreiro Inicial"] = {
325446,
},
["[DNT] Goo Pool"] = {
325449,
},
["Corpo do Constructo: \"Rosatroz\""] = {
325451,
},
["Corpo de Constructo: \"Mart\""] = {
325452,
},
["Corpo de Constructo: \"Papa-mosca\""] = {
325453,
},
["Corpo de Constructo: \"Átticus\""] = {
325454,
},
["Evocar Mão da Coragem"] = {
325455,
},
["Corpo de Constructo: \"Miru\""] = {
325458,
},
["Coberto de Gosma"] = {
325460,
},
["Teleporte: Aldeia de Orgúlia"] = {
325462,
},
["Clones Kyrianos"] = {
325463,
},
["Cosmetic - Kneel With Plate (Meats, Long Plate) (Dredger)"] = {
325466,
},
["Engolindo"] = {
325470,
},
["[DNT] Riding Necropolis"] = {
325471,
},
["[DNT] Summon Thrall"] = {
325472,
326488,
326491,
327517,
},
["[DNT] Calcis Escort"] = {
325473,
},
["[DNT] Event: Calcis Ambush 01"] = {
325475,
},
["9.0 Jewelcrafting - Cut Green Gem (DNT)"] = {
325480,
},
["9.0 Jewelcrafting - Cut Orange Gem (DNT)"] = {
325481,
},
["9.0 Jewelcrafting - Cut Purple Gem (DNT)"] = {
325482,
},
["9.0 Jewelcrafting - Cut Red Gem (DNT)"] = {
325483,
},
["9.0 Jewelcrafting - Cut Yellow Gem (DNT)"] = {
325484,
},
["Evocar: Ácaro Devorador"] = {
325488,
325603,
345885,
345951,
},
["[DNT] Summon DK 01"] = {
325489,
},
["[DNT] Summon DK 02"] = {
325490,
},
["Conversation - Blightbone Entrance"] = {
325491,
},
["[DNT] Summon DK 03"] = {
325493,
327564,
},
["[DNT] Summon DK 04"] = {
325494,
327566,
},
["[DNT] Summon DK 05"] = {
325495,
327567,
},
["Liberar Fardos"] = {
325504,
325516,
336572,
},
["[DNT] Extractor FX"] = {
325499,
},
["[DNT] Extractor FX 02"] = {
325500,
},
["TEST - Experience Bonus +5%"] = {
325505,
},
["Golpe de Concussão"] = {
325506,
341308,
341471,
341472,
427382,
474223,
},
["[DNT] Summon DK 06"] = {
325508,
327568,
},
["Ânima de Hálkias"] = {
325509,
},
["[DNT] Summon DK 07"] = {
325510,
327569,
},
["[DNT] Summon DK 08"] = {
325511,
},
["[DNT] Mikanikos Rune Display"] = {
325515,
},
["[DNT] Summon DK 09"] = {
325517,
},
["[DNT] Summon DK 10"] = {
325518,
},
["[DNT] Summon DK 11"] = {
325520,
},
["[DNT] Summon DK 12"] = {
325521,
},
["Estocada Mortal"] = {
325523,
392854,
},
["[DNT] Phase Exclusion"] = {
325525,
329824,
1327647,
},
["Fardo Conjunto"] = {
325528,
},
["Pandária Selecionada"] = {
325530,
},
["[DNT] Event: Calcis Ambush 02"] = {
325532,
},
["[PH] Extractor Shenanigans"] = {
325533,
325540,
},
["Draenor Selecionado"] = {
325534,
},
["Cataclismo Selecionado"] = {
325537,
},
["Legião Selecionada"] = {
325539,
},
["Mortalha de Ânima"] = {
325541,
325542,
343948,
348736,
350924,
350926,
350932,
},
["Liberar Fardo"] = {
327133,
},
["[DNT] Event: Calcis Ambush 03"] = {
325546,
},
["Lâminas Venenosas"] = {
331742,
},
["Talho Citotóxico"] = {
325552,
333434,
333437,
333438,
},
["See Summons [DNT]"] = {
325555,
},
["Phased [DNT]"] = {
325559,
342265,
},
["Don't See Summons [DNT]"] = {
325561,
},
["9.0 Carregar Munição de Balista"] = {
325562,
326019,
},
["Vontade Imorredoura"] = {
325563,
325565,
325569,
325572,
326744,
},
["Interact  (Summon Saddle Ready Tauralus)"] = {
325573,
},
["Aguardar Bênção da Rainha"] = {
325583,
},
["Recebendo Benção"] = {
325584,
},
["Abençoado pela Rainha Invernal"] = {
325585,
},
["Evocar: Ameaças de Dragador"] = {
325588,
345906,
345954,
},
["Fragmentos de Sombra"] = {
325593,
325611,
327125,
335307,
},
["Atravessar Rumo ao Coração da Floresta"] = {
325602,
},
["Esmagamento Ecoante"] = {
325605,
325632,
},
["Atravessar Rumo à Serra Desabada"] = {
325607,
},
["Extrair Lembrança"] = {
325609,
},
["[DNT] Mirror Channel"] = {
325610,
325978,
},
["Atravessar Rumo ao Bosque Plácido"] = {
325614,
},
["Atravessar Rumo aos Baixios da Vida"] = {
325616,
},
["Atravessar Rumo à Floresta do Entardecer"] = {
325617,
},
["Atravessar Rumo à Gormeia"] = {
325618,
},
["Atravessar Rumo a Tirna Scithe"] = {
325619,
},
["Atravessar Rumo ao Domínio do Ancião"] = {
325620,
},
["Atravessar Rumo à Boca da Mata"] = {
325621,
},
["[DNT] Ping: DKs Run"] = {
325622,
},
["Cifra de Relocação"] = {
325848,
334775,
},
["Rumo ao Desconhecido"] = {
325626,
325627,
325628,
325629,
325657,
325658,
325660,
325663,
336475,
336480,
343559,
343573,
},
["[DNT] Lysonia Transform"] = {
325630,
332728,
},
["Ping Dead Kyrian"] = {
325633,
},
["Crystal FX"] = {
325638,
},
["Dentro do Círculo"] = {
325641,
325668,
325669,
325670,
325671,
325672,
325674,
325675,
325676,
325677,
325678,
325679,
325680,
325681,
325682,
325683,
325685,
325686,
325688,
355203,
},
["[DNT] Janet Transform"] = {
325643,
},
["[DNT] Summon DK A"] = {
325646,
325648,
},
["Colapso Cósmico"] = {
1234261,
1234263,
1234264,
1234270,
1234271,
1234273,
1247002,
1253764,
},
["[DNT] Summon DK B"] = {
325649,
325652,
},
["Conversation - Blightbone Exit"] = {
325650,
},
["Ressonador Arcôntico"] = {
325653,
325656,
},
["Conversation - Amarth Approach"] = {
325654,
},
["Evocar Imbuidor"] = {
325655,
},
["Conversation - Amarth/Xandria Encounter"] = {
325664,
},
["Conversation - Amarth Death"] = {
325666,
},
["Conversation - Zolramus Entrance"] = {
325667,
},
["Cosmetic Sin Removal"] = {
325689,
},
["Conversation - Nalthor Intro"] = {
325690,
},
["Teias de Seda"] = {
325692,
},
["Terras Sombrias - Estado de Som Ambiente - Núcleo"] = {
325693,
},
["Shadowlands - Ambient Sound State - Override Positive"] = {
325695,
},
["[DNT] Summon Flight"] = {
325703,
325712,
},
["Pegar Disparador de Seda"] = {
325707,
},
["Absorver Pecado"] = {
325708,
325715,
},
["Shadowlands - Ambient Sound State - Override Negative"] = {
325709,
},
["Shadowlands - Ambient Sound State - Nearby Threat"] = {
325710,
},
["[DNT] Drop Combat"] = {
325711,
325746,
},
["Maldade Irrestrita"] = {
325717,
325750,
},
["Adicionar Ponto de Combo"] = {
325720,
},
["Confluência Anímica"] = {
325726,
337263,
},
["Enxame Adaptável"] = {
335935,
},
["Granada de Estilhaços Ósseos"] = {
325728,
},
["Todos os Cristais Drenados"] = {
325729,
},
["[DNT] Summon Mikanikos"] = {
325730,
},
["Tapa-olho de Herne"] = {
325734,
},
["Barreira de Ânima"] = {
325735,
331021,
},
["[DNT] Anima Shield"] = {
325736,
},
["Ativar Casulo de Semente Selvagem"] = {
325739,
},
["[RP ONLY] Cosmetic Transform: Revendreth Statues"] = {
325741,
},
["Semente de Maldraxxus"] = {
325743,
},
["Fornecer Seda"] = {
325744,
326098,
},
["Carregar Bandeja"] = {
325745,
325824,
325825,
},
["Faction Check (DNT)"] = {
325749,
},
["Summon Mithdran + Stalker (DNT)"] = {
325751,
325753,
},
["Parâmetros de Iluminação: Salão de Skoldus"] = {
325755,
},
["Teleporte: Terraço Eternal"] = {
325756,
},
["Parâmetros de Iluminação: Câmaras de Fratura"] = {
325759,
},
["Parâmetros de Iluminação: Forjas da Alma"] = {
325760,
},
["Parâmetros de Iluminação: Interstício Frigicordis"] = {
325761,
},
["Parâmetros de Iluminação: Mort'regar"] = {
325762,
},
["Parâmetros de Iluminação: Recônditos Superiores"] = {
325766,
},
["Ânima Engarrafada"] = {
331975,
331976,
331977,
331980,
},
["Approach [DNT]"] = {
325770,
},
["[DNT] Ping Mikanikos - Cache 01"] = {
325771,
},
["[DNT] Ping Mikanikos - Cache 02"] = {
325772,
},
["Iniciar Missões Introdutórias de Oribos"] = {
325773,
},
["Forçar Missão Introdutória de Oribos"] = {
325775,
},
["Teleporte: Salões da Expiação"] = {
325777,
},
["Teleporte: Mata da Perdição"] = {
325778,
},
["Projéteis de Cristais"] = {
325779,
},
["Teleporte: Bastilha da Dominância"] = {
325780,
},
["Teleporte: Bosque do Provimento"] = {
325781,
},
["[DNT] Ping Steward"] = {
325785,
1270496,
},
["Jorro de Dúvida"] = {
325790,
},
["Forjado pela Honra"] = {
325792,
325794,
325795,
325796,
341517,
341518,
347579,
349965,
349966,
349967,
349968,
349969,
349970,
349971,
354537,
354595,
354596,
354599,
354604,
354606,
354608,
372875,
372876,
372877,
372878,
372879,
372880,
372881,
},
["Frasco de Luz"] = {
325800,
},
["Frasco da Dor"] = {
325801,
},
["Nuvem Tóxica"] = {
325811,
},
["Coleta de Seda"] = {
325813,
325843,
},
["Summon Tamable Pet (DNT)"] = {
325816,
325817,
},
["[DNT] Cosmetic Spawn State Dead"] = {
325819,
344800,
387851,
398936,
413591,
421412,
421906,
421907,
463462,
},
["Produção de Pé-de-seda"] = {
325822,
},
["[DNT] Kill Credit: Gain Entry"] = {
325826,
},
["Marcador de Lista"] = {
325828,
},
["Poder Necrótico"] = {
325829,
325832,
},
["Cálice Sem Fundo"] = {
325830,
325865,
},
["Na Lista"] = {
325837,
},
["Semente de Revendreth"] = {
325845,
},
["Ping de Marcador de Lista"] = {
325853,
},
["Tornado de Ossos"] = {
325854,
},
["Race Check for Critter (DNT)"] = {
325857,
325945,
},
["Consumir Pecado"] = {
326840,
},
["Pedra do Parlamento"] = {
325867,
325870,
},
["[DNT] Cosmetic Spawn State HandsClosed"] = {
325871,
},
["Maldição da Obliteração"] = {
325872,
},
["Puxar Corrente de Cela"] = {
325874,
329129,
},
["Drenar Cadáver"] = {
325880,
},
["Gritos Angustiados"] = {
326038,
326042,
},
["Thânikos Sai Voando"] = {
325884,
},
["Tremor Secundário Ancestral"] = {
337446,
},
["Estrigídeo"] = {
325887,
},
["Poder Maldraxxi"] = {
325888,
325889,
},
["Orbes de Vistanegra"] = {
325890,
},
["Pecado Consumido"] = {
325891,
},
["Flag Anima Service [DNT]"] = {
325894,
},
["Anima Pending [DNT]"] = {
325895,
},
["Anima Reward [DNT]"] = {
325896,
},
["Flag Souls Service [DNT]"] = {
325902,
},
["Souls Pending [DNT]"] = {
325903,
},
["Souls Reward [DNT]"] = {
325904,
},
["[DNT] Ping: Calcis Ambush 01"] = {
325905,
},
["[DNT] Ping: Calcis Ambush 02"] = {
325906,
},
["[DNT] Ping: Calcis Ambush 03"] = {
325907,
},
["Mograine está Próximo"] = {
325911,
},
["Trigger Fighting [DNT]"] = {
325918,
},
["Trigger Healing [DNT]"] = {
325919,
},
["Trigger Buffing [DNT]"] = {
325920,
},
["Ânima Concentrada"] = {
331588,
331589,
331590,
332674,
332675,
332676,
},
["Pecados do Passado"] = {
326036,
332494,
332495,
332496,
339610,
},
["Evocar Veículo de Colosso"] = {
325930,
},
["Contagem regressiva para Vergônteos"] = {
325944,
325951,
},
["Arremessar Visgo"] = {
325947,
339201,
339202,
339208,
339725,
341239,
342742,
342768,
},
["Teleporte para Arena"] = {
325949,
334133,
334134,
351893,
357627,
},
["Coletar Lembrança"] = {
325955,
},
["[DNT] AOE Kill Credit"] = {
325956,
},
["Forçar Saída do Veículo"] = {
325957,
},
["Batedor Ensombrecido"] = {
325958,
},
["Evocar Thânikos"] = {
325962,
},
["Ritual de Dimitri"] = {
325963,
},
["Salto da Gorja para Ve'nari"] = {
325968,
325969,
},
["[DNT] Dummy Missile"] = {
325970,
325991,
327171,
1224490,
1224520,
1224522,
},
["Anima Disabled [DNT]"] = {
325971,
},
["Souls Disabled [DNT]"] = {
325972,
},
["Fighting Disabled [DNT]"] = {
325973,
},
["Healing Disabled [DNT]"] = {
325974,
},
["Buffing Disabled [DNT]"] = {
325976,
},
["Morte Ritualística"] = {
325982,
},
["Teleporte para Sala da Juíza"] = {
325986,
},
["Blocker Aura: Lord Chamberlain Talking Head [DNT]"] = {
325987,
},
["Carregando Gerta Jr."] = {
325989,
325996,
},
["Cancelar Carregamento de Gerta Jr."] = {
325990,
325997,
},
["Preparar Justa"] = {
325992,
330687,
330689,
},
["Visgado"] = {
336415,
411117,
},
["Ânima Recebida"] = {
325995,
},
["Marcha dos Penitentes"] = {
328222,
328264,
328274,
328277,
},
["Tomando Cuidado"] = {
326002,
},
["Feixe de Cadáver"] = {
326004,
326006,
326025,
},
["Elmo de Madeira"] = {
326007,
},
["Produzindo Seda"] = {
326009,
},
["P4 Transition PH [UNUSED]"] = {
326010,
},
["[DNT] Kill Credit: Help Kleia"] = {
326014,
},
["[DNT] Blue Jade Lightning State"] = {
326015,
},
["Healing Aura [DNT]"] = {
326023,
},
["Frasco Curativo"] = {
326024,
},
["Buffing Aura [DNT]"] = {
326026,
},
["Frasco da Maestria"] = {
326027,
},
["Cosmetic - Ready Spell Directed Channel (Holy)"] = {
326028,
},
["Chamas Atormentadoras"] = {
326031,
},
["Alimentação Incansável"] = {
326032,
326047,
},
["Summon Herbert + Throg (DNT)"] = {
326033,
326034,
326035,
},
["[DNT] Revendreth Hologram"] = {
326037,
},
["Summon Bo (DNT)"] = {
326045,
326070,
326072,
},
["[DNT] Convo: Boss RP"] = {
326051,
},
["Destilar Essência"] = {
326052,
},
["Onda Primordial"] = {
335941,
398809,
},
["Teleporte da Sala da Juíza"] = {
326060,
},
["Teleporte: Casa dos Olhos"] = {
326061,
},
["Teleporte: Casa dos Rituais"] = {
326063,
},
["Teleporte: Casa das Pestes"] = {
326065,
},
["Teleportar: Recluso Remanso de Seis"] = {
326071,
},
["Orbe do Imbuidor"] = {
326073,
326075,
},
["[DNT] Trigger Event"] = {
326074,
474723,
},
["Bênção do Imbuidor"] = {
326078,
},
["Teleporte para Recipiente"] = {
326084,
},
["Ataque Pungente"] = {
326090,
},
["Estandarte de Muitos Olhos"] = {
326091,
},
["Teia de Ânima"] = {
326139,
},
["[DNT] Fragment Shader"] = {
326095,
},
["Evocar: Presa da Morte"] = {
326097,
326111,
},
["[DNT] Delay Transition Out"] = {
326100,
326101,
},
["Essência de Lisônia"] = {
326102,
},
["[DNT] Create Conversation"] = {
326103,
326130,
326131,
436228,
441030,
441069,
441194,
444637,
447452,
447454,
447455,
448321,
453272,
457488,
467191,
467192,
467193,
471498,
471501,
471502,
471503,
},
["Mueh'zala"] = {
326104,
326107,
326108,
326148,
326150,
326211,
327429,
327442,
327443,
327444,
327554,
334565,
334578,
334740,
334807,
334813,
},
["Evocar Apolon"] = {
326109,
},
["[DNT] Conversation Begin + Despawn Clones"] = {
326110,
},
["Apolon em Posição"] = {
326112,
},
["Artemede em Posição"] = {
326113,
},
["Evocar Artemede"] = {
326114,
},
["Teleporte: Buraco na Parede"] = {
326115,
},
["Dentro dos Limites"] = {
326118,
332961,
},
["Baine Cosmetic"] = {
326121,
},
["Ataque de Necrofogo"] = {
326125,
326126,
},
["Carregando Visgo"] = {
326128,
},
["Randomize Name: Pride [DNT]"] = {
326129,
},
["Sofrimento Prolongado"] = {
326134,
339605,
},
["Bunny Aura [DNT]"] = {
326137,
},
["Colocando Elmo"] = {
326140,
326141,
336284,
},
["Near Cage [DNT]"] = {
326142,
},
["Jaula da Humildade"] = {
326144,
326145,
},
["Open Object [DNT]"] = {
326147,
},
["Close Object [DNT]"] = {
326149,
},
["Estilhaçar Realidade"] = {
327147,
},
["Evocar Táxi de Larião"] = {
326172,
326716,
326717,
},
["[DNT] Zap Construct"] = {
326189,
328752,
},
["Moldar Ânima"] = {
326206,
},
["[DNT] Mod Speed Flight 150%"] = {
326214,
},
["Caído"] = {
326217,
383718,
},
["Credit - Anima Container Emptied [DNT]"] = {
326218,
},
["Ansiedade Insidiosa"] = {
326261,
326262,
326264,
329436,
329439,
329440,
},
["Evocar o Senhor da Guerra Bekka"] = {
326232,
},
["Summon Shuja Grimaxe (DNT)"] = {
326233,
},
["Summon Herbert Gloomburstl (DNT)"] = {
326234,
},
["Summon Wrathion (DNT)"] = {
326235,
},
["Corneta Retumbante"] = {
326236,
326237,
},
["Maintain Summons: Soulbinds [DNT]"] = {
326238,
},
["Evocar: Niya"] = {
326239,
},
["Evocar: Tece-sonhos"] = {
326240,
},
["Evocar: Korayn"] = {
326241,
},
["Tocar Alaúde"] = {
326244,
},
["Arremessar Gosma"] = {
326245,
},
["Efeitos Táticos"] = {
326246,
},
["Conversation - Workshop Event A"] = {
326255,
},
["Dominando"] = {
326267,
359710,
360697,
},
["Apreender Almas"] = {
326265,
},
["Conversation - Workshop Event B"] = {
326268,
},
["Conversation - Workshop Event C"] = {
326269,
},
["Conversation - Workshop Event D"] = {
326270,
},
["[DNT] Gutter Out"] = {
326283,
},
["[DNT] Bad Event Cooldown"] = {
326284,
},
["Credit - Tithed Anima from Interaction [DNT]"] = {
326286,
},
["Arrombando Porta"] = {
326288,
326292,
},
["Golpes Inigualáveis"] = {
326293,
},
["Kill Credit: Soul Well"] = {
326296,
},
["Hit Me! [DNT]"] = {
326299,
},
["[DNT] Phase Set: Stunned Shade Boss"] = {
326301,
},
["Ride Wyvern (DNT)"] = {
326304,
},
["Armadilha de Estase - Autoteleporte"] = {
326305,
},
["Ride Wyvern Confirm (DNT)"] = {
326306,
},
["Cavalgar Mantícora"] = {
326310,
},
["Teleporte de Orgrimmar"] = {
326311,
},
["Trompa de Guerra do Barão"] = {
326314,
},
["Golpe Gigantesco"] = {
326316,
462974,
466824,
},
["[DNT] Summon Shade"] = {
326317,
326318,
1254390,
1254391,
},
["[DNT] Shackled"] = {
326320,
},
["Ritual de Ânima"] = {
326321,
326327,
326331,
},
["[DNT] Convo: Shade Boss Stunned"] = {
326323,
},
["[DNT] Convo: Shade Stunned"] = {
326324,
},
["[DNT] Convo: Shade Boss Aggro"] = {
326325,
},
["[DNT] Despawn Pelagos"] = {
326328,
},
["[DNT] Ping: 10 Started"] = {
326330,
},
["Steward Name Override [DNT]"] = {
326333,
326336,
326337,
326338,
326339,
326340,
326341,
326342,
326343,
326344,
326345,
326346,
326347,
326348,
326349,
326350,
326351,
326352,
326353,
326354,
326355,
326356,
326357,
326358,
326359,
326361,
326363,
326364,
326365,
326366,
},
["[DNT] Shackle Shade"] = {
326334,
},
["[DNT] Clear Cooldown"] = {
326335,
},
["Credit - Double Tithed Anima from Interaction [DNT]"] = {
326378,
},
["Corpo do Constructo: \"Nina\""] = {
326379,
},
["Corpo de Constructo: \"Bolsa de Gás\""] = {
326380,
},
["[DNT] Summon Minion"] = {
326382,
338693,
},
["Teleporte para Atrás de Kael'thas"] = {
326383,
},
["Cosmetic Channeling on Kael'thas"] = {
326385,
},
["[DNT] Dominating"] = {
326388,
},
["Cobertura de Centelha Caótica"] = {
326395,
},
["Drink Tea (Sitting) [DNT]"] = {
326401,
},
["[DNT] Ping: Calcis Escort End"] = {
326402,
},
["[DNT] Event: Calcis Escort End"] = {
326403,
},
["Corpo do Constructo: \"Professor\""] = {
326406,
},
["Corpo do Constructo: \"Palito de Dente\""] = {
326407,
},
["Corpo de Constructo: \"Mãe Teixeira\""] = {
326408,
},
["Bolo-surpresa Suturado"] = {
326448,
},
["Preserve summon (DNT)"] = {
326414,
},
["Asas Kyrianas"] = {
326415,
},
["Ventos da Sabedoria"] = {
326419,
369687,
},
["Brasas Duradouras"] = {
461145,
},
["Credit - Tithed Anima from Interaction Donation [DNT]"] = {
326431,
},
["Teleporte para Sala de Transporte"] = {
326435,
},
["9.0 - Oribos - Intro - Credit for Quest 8"] = {
326436,
},
["Tremor Pecaminoso"] = {
326438,
326441,
},
["[DNT] Athanos Periodic Heal"] = {
326439,
},
["Cancel Followers [DNT]"] = {
326443,
},
["Removendo Cuidadosamente"] = {
326445,
},
["Fatia Animada"] = {
326447,
},
["Pegar Fatia"] = {
326449,
},
["Feras Fiéis"] = {
326450,
},
["Animar Pecado"] = {
326451,
326452,
},
["Arremessar Guirlanda"] = {
326458,
},
["Singularidade Escurecida"] = {
326461,
326465,
},
["Impacto Entocador"] = {
326463,
326530,
},
["Espeto Entocador"] = {
326464,
326575,
},
["[DNT] Carry Jello Mold"] = {
326471,
},
["[DNT] DO NOT USE, REUSE ME"] = {
326476,
},
["[DNT] Holding Shard"] = {
326477,
},
["Evocar Item Recuperável"] = {
326481,
},
["Pegar Item Recuperável"] = {
326485,
326487,
},
["[DNT] Quest Accept"] = {
326492,
464492,
464622,
1223274,
1223276,
1223279,
1223340,
1223463,
1223465,
1223833,
1224024,
1237704,
1265792,
1265811,
1277419,
},
["[DNT] Quest Complete"] = {
326493,
332579,
461889,
469857,
469858,
469859,
1239477,
1246448,
1248671,
1248768,
1266009,
1277213,
1277217,
1277542,
1284594,
},
["Orbe Estranho"] = {
326494,
326496,
326497,
329252,
},
["Evocar Recuperável"] = {
326495,
},
["Chave Usada"] = {
326499,
326500,
326501,
329245,
329247,
329253,
},
["[DNT] Generic - Kyrian Nova"] = {
326505,
},
["Steward Spawn VFX [DNT]"] = {
326506,
},
["[DNT] Anima Hands"] = {
326515,
},
["Chamar Cordi"] = {
326517,
},
["[DNT] Chosen Steward"] = {
326519,
326522,
326535,
},
["Habilidade Exclusiva"] = {
326526,
},
["[DNT] Maintain Summon: Pelagos"] = {
326528,
},
["EotJ: Add Points (1500)"] = {
326533,
},
["[DNT] Teleport Up"] = {
326537,
334706,
359064,
366349,
400306,
},
["[DNT] Teleport Down"] = {
326539,
334705,
359063,
},
["Drinking Tea (Sitting Chair) [DNT]"] = {
326541,
},
["[DNT] Bell Missile 01"] = {
326543,
},
["[DNT] Vesiphone Channel"] = {
326545,
},
["[DNT] Bell Missile 02"] = {
326548,
},
["[DNT] Bell Missile 03"] = {
326549,
},
["Voar para o Templo da Coragem"] = {
326551,
},
["Evocar Cuidador de Ovos Xapra'la"] = {
326554,
},
["Ruína Ardente"] = {
326563,
},
["Reproduzir RTC: Ataque de Maldraxxus"] = {
326566,
326567,
},
["[DNT] Ping: Anduin/Sylvanas Scene"] = {
326569,
},
["Armamentos Vinculados"] = {
326570,
},
["Teleporte para Plataforma Superior"] = {
326571,
326587,
},
["testevent (DNT)"] = {
326573,
},
["Libertar Vulto Imortal"] = {
326576,
326577,
},
["Embaixador de Thanator"] = {
326579,
},
["Ímpeto Carmesim"] = {
326584,
326586,
341474,
341475,
},
["[DNT] Fix Beacon"] = {
326585,
},
["Geada Violenta"] = {
326589,
},
["Consertando Sinalizador"] = {
326594,
},
["[DNT] Beacon Working"] = {
326595,
},
["Olho do Carcereiro:|CFFff2020 +1000 |R"] = {
326596,
},
["Ativando Sinalizador"] = {
326598,
326600,
326612,
},
["Testar |CFF1eff00Estígia |R"] = {
326601,
},
["Dardos de Carapaça"] = {
326602,
326606,
326610,
},
["Projétil de Golpes Rápidos"] = {
326603,
326621,
326622,
},
["[DNT] Activating Beacon"] = {
326605,
},
["Virar Pedra"] = {
1235270,
1235271,
1235762,
},
["[DNT] Chained Anims"] = {
326608,
},
["Armífera"] = {
326609,
},
["[DNT] Credit: Right Lock Opened"] = {
326611,
326614,
},
["[DNT] Credit: Left Lock Opened"] = {
326615,
326616,
},
["Ataque Ceifador"] = {
326623,
},
["Riding Choppy Booster Mk 5 (DNT)"] = {
326624,
326625,
},
["[DNT] Summon Anduin"] = {
326627,
326628,
327520,
429611,
},
["Summon Cork Fizzlepop (DNT)"] = {
326634,
},
["Summon Cork (DNT)"] = {
326635,
},
["Arremetida Evisceradora"] = {
326641,
326642,
326644,
},
["[DNT] Ping: Shackled Soul"] = {
326649,
},
["Desagro > 60 m"] = {
326652,
326653,
},
["Ânima Recuperada"] = {
326655,
},
["Barreira Terrível"] = {
326661,
},
["Potencialização Kyriana"] = {
326663,
},
["[DNT] Well 1 Cosmetic Fighters"] = {
326673,
},
["Cosmetic Sin Chanel"] = {
326676,
},
["Brado do Grão-mestre"] = {
326682,
},
["Forçar Evento Legal no Jogo"] = {
326685,
},
["Cortar e Talhar"] = {
326694,
},
["[DNT] Break Will"] = {
326695,
334881,
},
["[DNT] Scary Pose"] = {
326702,
},
["Potencialização da Inveja"] = {
326706,
326708,
326709,
326714,
326715,
326719,
342472,
},
["Dor Purificadora"] = {
327040,
},
["Suporte de Orbe"] = {
326711,
},
["Barragem Invejosa"] = {
326721,
326722,
326781,
},
["[DNT] Ping: Tremaculum Portal Found"] = {
326724,
},
["Teleporte de Sono"] = {
326728,
},
["Espalhando Pólen"] = {
326729,
},
["Simpatia da Plateia"] = {
326736,
326738,
326740,
},
["Simpatia do Filho da Lâmina"] = {
326737,
},
["Simpatia do Constructo"] = {
326739,
},
["Bolsa de Rastejantes Sinistros"] = {
326751,
326752,
326753,
326754,
326755,
326762,
},
["[DNT] Test Spell TJS"] = {
326765,
},
["Kill Credit: Slimed Player"] = {
326766,
},
["Missão Mundial de JxJ - Marcador de Abates"] = {
326767,
},
["Observador de Pedra"] = {
1235809,
1237660,
1237670,
},
["Druidas Espirituais na Atividade"] = {
326772,
},
["Cancelar Druidas Espirituais na Atividade"] = {
326773,
},
["Fogueira"] = {
326774,
327922,
428746,
},
["[DNT] Summon Theonara"] = {
326779,
},
["Calor Duradouro"] = {
326786,
},
["Cosmetic - ChannelCastOmni (Revendreth Anima + Devourer Magic)"] = {
326789,
},
["Recarregamento Radiante"] = {
326790,
},
["Runa da Sangradura"] = {
326801,
326805,
326808,
333114,
},
["[DNT] Well 2 Cosmetic Fighters"] = {
326803,
},
["[DNT] Negative Ping"] = {
326811,
387750,
},
["Cosmetic Illusion Behavior"] = {
326812,
},
["Presença Insuportável"] = {
326825,
448843,
},
["Amarras Medonhas"] = {
346537,
346538,
},
["[DNT] Play RTC: Meet the Archon"] = {
326828,
},
["Sucumbir à Dúvida"] = {
326834,
328441,
334039,
},
["Largar Chave"] = {
326839,
326841,
326842,
326843,
326844,
326845,
329250,
329251,
},
["Preço em Sangue"] = {
326857,
326988,
326994,
327373,
327436,
328527,
328842,
339188,
339196,
},
["Baluarte Ruinoso"] = {
326853,
},
["Teleport - Sinfall"] = {
326854,
},
["Runa da Proteção Mágica"] = {
326855,
326864,
333115,
356337,
},
["Evocar: Transporte de Pecádia"] = {
326856,
},
["Manter Evocação: Transporte de Pecádia"] = {
326859,
},
["Ordem Decaída"] = {
327001,
328284,
329434,
330905,
335684,
339482,
347826,
},
["Cosmetic Ready2HL Aura"] = {
326862,
},
["TEST - Generic Bunny Spawn Aura (DNT)"] = {
326865,
},
["Sem Esconderijo: Usar Veículo do Mestre Foreski"] = {
326870,
},
["Distúrbio Orgânico Súbito"] = {
326871,
},
["Tentáculo de Visgo"] = {
326872,
326873,
329667,
329673,
},
["Mordidas no Tornozelo"] = {
326874,
326875,
326878,
326879,
326922,
},
["Tornozelos Despedaçados"] = {
326876,
},
["Kirin Lumicasco"] = {
326877,
},
["Montaria Kirin Lumicasco"] = {
326880,
},
["Montaria Espreitador Vulpin"] = {
326882,
},
["Montaria de Larião"] = {
326883,
},
["Espreitador Vulpin"] = {
326884,
},
["Larião"] = {
326885,
},
["Corrida Esquiva"] = {
326886,
},
["Voo Selvagem"] = {
326887,
},
["Influência do Carcereiro"] = {
326894,
328048,
347790,
},
["Absorver Venthyr Morto"] = {
326895,
},
["[DNT] Ward Activated"] = {
326896,
344379,
},
["[DNT] Ping: By and Down Started"] = {
326897,
},
["Ilusão de Bruma Gloriosa"] = {
326898,
},
["Braço Rígido"] = {
326900,
326901,
},
["[DNT] Kleia is Near"] = {
326902,
},
["Atadura Imbuídas em Ânima"] = {
326903,
},
["[DNT] Pelagos is Near"] = {
326907,
},
["Cosmetic Devourer Rift"] = {
326908,
},
["Runa da Histeria"] = {
326911,
326913,
326918,
333113,
},
["Mira Restritiva"] = {
326912,
355426,
},
["Absorver Proteções Venthyr"] = {
326916,
},
["[DNT] Conversation: Assist Helene"] = {
326917,
},
["[DNT] Movement Force Cancel"] = {
326919,
},
["Cosmetic - Stealth Ready1H Breakable (Out of Combat)"] = {
326921,
},
["Devourer Absorb VFX Review"] = {
326927,
},
["[DNT] Broken Ground"] = {
326928,
},
["[DNT] Canoe"] = {
326929,
},
["Missile: Summon Manifestation - Darkhaven [DNT]"] = {
326931,
},
["[DNT] Cookfire"] = {
326932,
},
["Detecção de Invis"] = {
326934,
},
["[DNT] Big Drum"] = {
326935,
},
["Chains [DNT]"] = {
326936,
},
["Golpe Cortante Triplo"] = {
326941,
326947,
326949,
326954,
326978,
326981,
327025,
327038,
327054,
327156,
327212,
},
["[DNT] Helya's Tentacles"] = {
326942,
326943,
},
["[DNT] Baby Tauren"] = {
326944,
},
["Start Private TH Conversation"] = {
326955,
326957,
},
["[DNT] Ping Pelagos"] = {
326956,
336058,
367660,
},
["Cosmetic Writing w/ Quill"] = {
326962,
},
["Evocar Gladiador Descontrolado"] = {
326963,
},
["Injured Ally - Kill Credit"] = {
326964,
},
["Amarra Necrótica"] = {
326965,
},
["Injured Ally - Credit Aura"] = {
326966,
},
["Onda de Almas"] = {
326970,
326972,
326979,
327008,
327009,
},
["Fechar Portão"] = {
326976,
},
["Runa da Sede Infinita"] = {
326977,
326984,
},
["Cosmetic - Eat/Drink (Trigger Emote)"] = {
326985,
},
["Knockback Test"] = {
326986,
},
["Holding Chisel + Slime Work (Sitting)"] = {
326989,
},
["Absolvendo Keltesh"] = {
326990,
},
["Aro Espinhento"] = {
326991,
},
["Periodic: Cast Missile  [DNT]"] = {
326992,
},
["Summon Manifestation - Darkhaven[DNT]"] = {
326995,
},
["Evocar Gosma Miscível"] = {
326996,
},
["Abom Rider - Anim Overrides"] = {
326998,
},
["Chamar Papa-mosca"] = {
327003,
},
["Cosmetic - Eat Breakable (Orc Steak)"] = {
327010,
},
["Cosmetic Anima Drain (Venthyr Target)"] = {
327011,
},
["Cosmetic Anima Drain (Ghoul Target)"] = {
327015,
},
["Seta Ajudante de Thanator"] = {
327017,
},
["Depraved Harvest [DNT]"] = {
327018,
},
["Ímpeto Biqueiro"] = {
327023,
327024,
},
["Bamboleio"] = {
327029,
},
["Credit - Participated in Atonement Ritual [DNT]"] = {
327031,
},
["[DNT] Clear Tracking Quests"] = {
327043,
327045,
327046,
398640,
417004,
422471,
},
["Confluência Anímica Saqueada"] = {
327048,
},
["Cuidar de Larva de Bicho-da-seda"] = {
327049,
},
["Blindagem da Eternidade Saqueada"] = {
327050,
},
["Ressonador Arcôntico Saqueado"] = {
327051,
},
["[DNT] Eridia's Hammer"] = {
327053,
},
["Cuidar de Gormíneo"] = {
327060,
},
["Naco Viscoso"] = {
327076,
327077,
327305,
327311,
327589,
327590,
327591,
327593,
327594,
327595,
339213,
339214,
339215,
339216,
},
["Runa do Apocalipse"] = {
327082,
327087,
333116,
},
["Sonho da Sombra"] = {
327083,
},
["Fora do Sonho"] = {
327084,
},
["Restaurar Constructo"] = {
327090,
329066,
},
["Reforço Abominável"] = {
327091,
},
["Credit - Questioned Soul of Keltesh [DNT]"] = {
327094,
},
["Bwonsamdi"] = {
327103,
327117,
327742,
327743,
327744,
327745,
327747,
327756,
327862,
329919,
329938,
331583,
334097,
334101,
334552,
334628,
334635,
334744,
},
["Pisão Feelino"] = {
337436,
},
["Repelir Kaal pt. 1"] = {
327106,
},
["Repelir Kaal pt. 2"] = {
327109,
},
["Repelir Kaal pt. 0"] = {
327111,
},
["Temperado a Fogo"] = {
327112,
},
["No Sonho"] = {
327113,
},
["Manifestação Engarrafada"] = {
327120,
},
["Cancelar Aura Temperado a Fogo"] = {
327115,
},
["[DNT] Force Demon Creator to Summon Enemy"] = {
327118,
},
["[DNT] Summon Enemy"] = {
327119,
},
["[DNT] Fly Wounded"] = {
327121,
},
["[DEPURAÇÃO] Adicionar Aplicação de Pecado"] = {
327124,
},
["[DEPURAÇÃO] Remover Aplicação de Pecado"] = {
327126,
},
["Remendar Carne"] = {
327127,
327130,
327134,
327884,
},
["Sabriel, a Cutilóssea"] = {
327136,
},
["[DNT] Corrupted Bell"] = {
327141,
327142,
327143,
},
["Convocação à Pedra"] = {
327145,
},
["Camada de Base da Gorja"] = {
327150,
},
["[DNT] Talking Heads 01B"] = {
327152,
},
["Start Private Conversation"] = {
327165,
},
["Primeiro Inimigo Abatido"] = {
327167,
},
["Ping Overburdened Soul [DNT]"] = {
327168,
},
["[DNT] Ping Controller"] = {
327170,
473479,
1216752,
},
["[DNT] Kill Credit: All Burdens"] = {
327174,
},
["[DNT] Kill Credit: Fragment"] = {
327175,
},
["Voar para Chefe 1"] = {
327176,
345725,
},
["Conserto de Espelho"] = {
327180,
},
["Voar para o Início"] = {
327181,
},
["Ameaça de Esporo Putrefato"] = {
327182,
327254,
},
["Voar para Chefe 3"] = {
327183,
327184,
},
["Monstruoso"] = {
327187,
},
["Create Fractured Anima Crystal [DNT]"] = {
327190,
},
["Totem"] = {
327191,
},
["Emote Work"] = {
327198,
},
["UI: Miserable [DNT]"] = {
327199,
},
["UI: Uncomfortable [DNT]"] = {
327200,
},
["UI: Happy [DNT]"] = {
327201,
},
["UI: Elated [DNT]"] = {
327202,
},
["Chamar Átticus"] = {
327204,
},
["[DNT] Scene: Jailer Intro"] = {
327205,
327206,
},
["[DNT] Carry Baine"] = {
327208,
},
["[DNT] Credit: Anduin Defended"] = {
327213,
},
["Atmosfera: Bagunçada"] = {
327214,
},
["Atmosfera: Limpa"] = {
327215,
},
["Atmosfera: Segura"] = {
327216,
},
["Atmosfera: Perigosa"] = {
327217,
},
["Atmosfera: Humilde"] = {
327218,
},
["Atmosfera: Pomposa"] = {
327219,
},
["Atmosfera: Empolgante"] = {
327220,
},
["Atmosfera: Relaxante"] = {
327221,
},
["Atmosfera: Casual"] = {
327222,
},
["Atmosfera: Formal"] = {
327223,
},
["Lua Table Test"] = {
327226,
},
["Arrotar Peste"] = {
327234,
327235,
327236,
327237,
327239,
327272,
},
["Quebra-coluna"] = {
327240,
},
["[DNT] Cinematic Scale"] = {
327244,
},
["Elo"] = {
327245,
},
["Carga de Ânima"] = {
350636,
350913,
},
["Voar para Chefe 4"] = {
327250,
327265,
327266,
327268,
327269,
327281,
327283,
},
["Impacto de Gormíneo"] = {
327260,
339635,
},
["Ride Gryphon Confirm (DNT)"] = {
327261,
},
["Armadilha de Ânima"] = {
327287,
327295,
327322,
327621,
327622,
},
["Redirecionamento Elemental"] = {
327277,
327282,
},
["Frente Fria"] = {
327327,
327330,
382114,
},
["Salto Certo"] = {
327285,
327286,
327288,
327290,
327292,
327293,
},
["1500 Estígias"] = {
327289,
},
["[DNT] Toss Gormling"] = {
327291,
336070,
},
["Discover: VIP 16 [DNT]"] = {
327297,
},
["Select: VIP 16 [DNT]"] = {
327298,
},
["Unselect: VIP 16 [DNT]"] = {
327300,
},
["Select: VIP 17 [DNT]"] = {
327301,
},
["Discover: VIP 17 [DNT]"] = {
327302,
},
["Unselect: VIP 17 [DNT]"] = {
327304,
},
["Select: VIP 18 [DNT]"] = {
327306,
},
["Discover: VIP 18 [DNT]"] = {
327307,
},
["Unselect: VIP 18 [DNT]"] = {
327309,
},
["Select: VIP 19 [DNT]"] = {
327310,
},
["Discover: VIP 19 [DNT]"] = {
327312,
},
["Unselect: VIP 19 [DNT]"] = {
327314,
},
["Select: VIP 20 [DNT]"] = {
327316,
},
["Discover: VIP 20 [DNT]"] = {
327317,
},
["Unselect: VIP 20 [DNT]"] = {
327319,
},
["[DNT] Forsworn Avoidance"] = {
327323,
327324,
},
["Ímpeto Gélido"] = {
327325,
327326,
327338,
},
["[DNT] Picking Up"] = {
327328,
},
["Ensopado de Ânima"] = {
327329,
},
["[DNT] Can Pick Up Gormling"] = {
327335,
},
["Evocar Retorno de Gormíneo"] = {
327337,
339636,
346011,
},
["Bagunçada"] = {
327339,
327446,
},
["Limpo"] = {
327340,
327447,
336512,
},
["Segura"] = {
327341,
327448,
336268,
},
["Perigosa"] = {
327342,
327449,
},
["Humilde"] = {
327343,
327450,
333163,
},
["Decadente"] = {
327344,
327451,
346750,
376140,
},
["Persiga!"] = {
327345,
327350,
327423,
},
["Empolgante"] = {
327346,
327452,
333322,
},
["Relaxante"] = {
327347,
327453,
336502,
},
["Casual"] = {
327348,
327454,
},
["Formal"] = {
327349,
327455,
335870,
},
["Arganaz Eclia"] = {
327352,
423852,
},
["Aperto Primevo"] = {
327353,
327359,
327418,
327555,
335033,
344378,
344380,
344397,
344399,
344416,
},
["Evocar Cadavraz"] = {
333524,
},
["[DNT] Splints"] = {
327362,
},
["Tocha da Humildade"] = {
327363,
},
["Comando Disciplinar"] = {
327371,
},
["Disciplinary Command - Frost Aura (DNT)"] = {
327366,
},
["Chapéu-rubro Comestível"] = {
327367,
},
["Disciplinary Command - Fire Aura (DNT)"] = {
327368,
},
["Disciplinary Command - Arcane Aura (DNT)"] = {
327369,
},
["Ventos Pestilentos"] = {
327392,
327394,
327395,
327431,
327543,
329964,
329966,
},
["Signo Vinculador"] = {
327409,
},
["Sphere of Displacement Cosmetics"] = {
327410,
},
["Purificar Dúvida"] = {
327417,
},
["Você Foi Avisado..."] = {
327421,
},
["Graça do Desolado"] = {
327425,
},
["Viajar para Ardena"] = {
327428,
},
["Toque da Gorja"] = {
327430,
327433,
},
["Ping Tirnenn Greeter"] = {
327434,
},
["Folhas Caem"] = {
327435,
328768,
},
["[DNT] Ping Paragon"] = {
327445,
},
["Borrifo de Gosma"] = {
327459,
},
["[DNT] Instructor Ping"] = {
327460,
},
["Jorro de Ânima"] = {
327476,
},
["Cosmetic Sleep State"] = {
327477,
},
["Plague Cosmetic"] = {
327484,
},
["Coleta de Runa"] = {
327486,
},
["Canalização de Peste"] = {
327487,
},
["Sumon Area Trigger"] = {
327488,
},
["Potencial Expandido"] = {
327495,
},
["Slimed Cosmetic"] = {
327490,
327494,
328964,
},
["Estocada Evasiva"] = {
327497,
327503,
327610,
},
["\"Welcome to Ardenweald\" Conversation"] = {
327500,
},
["[DNT] Uther Callout"] = {
327502,
},
["Grilhões Emplumados"] = {
327513,
},
["Seguindo o Cheiro"] = {
327514,
},
["[DNT] Cauldron Escort"] = {
327522,
},
["Portal para Bastião"] = {
327523,
},
["Imunidade a Dano"] = {
327526,
1297619,
},
["Bolha de Jaula do Corretor"] = {
327529,
},
["Evocar Mariposa"] = {
327534,
},
["9.0 Ardenweald - Garden - Deity - Generic - Thank you"] = {
327535,
},
["Prece Gloriosa"] = {
327536,
327563,
},
["Fortemente Desconfiado"] = {
327542,
},
["Slime Tentacle Cosmetic"] = {
327544,
327545,
327546,
327547,
},
["Chamar Mart"] = {
327557,
},
["Lunamora na Atividade"] = {
327558,
},
["Cancelar Lunamora na Atividade"] = {
327559,
},
["Play Movie - Teleport"] = {
327570,
},
["Feixe da Mão Esquerda"] = {
327572,
},
["Feixe de Jaula do Corretor"] = {
327573,
},
["Ping Guards"] = {
327575,
327576,
},
["[DNT] Play RTC: Soulbind with Kleia"] = {
327578,
},
["Feixe da Mão Direita"] = {
327579,
},
["Chamar Rosatroz"] = {
331279,
},
["[DNT] Ping: DK Last Stand"] = {
327582,
},
["[DNT] Event: DK Last Stand"] = {
327583,
},
["Evocar: Dor"] = {
327588,
},
["Remover Lírio-da-noite"] = {
327592,
},
["Experimentando"] = {
327596,
},
["Modificador de Escala +25%"] = {
327601,
},
["Impeding Brood Spell Visuals"] = {
327602,
},
["Valsa de Sangue"] = {
327615,
327616,
327721,
327722,
327723,
327724,
327725,
327726,
327727,
327728,
345436,
345439,
345442,
345443,
345444,
346824,
346833,
346836,
},
["Kill Credit: Start Scenario [DNT]"] = {
327620,
},
["Esmagalmas"] = {
327646,
},
["Arremessar Barril de Peste"] = {
327650,
340441,
},
["Boas-vindas a Ardena"] = {
327652,
},
["Guardiões Feérios"] = {
337439,
},
["Cancel Hjalmar (DNT)"] = {
327663,
},
["[DNT] Event: Shacklers Spawn"] = {
327673,
},
["Saraivada Sombria"] = {
327675,
327683,
327692,
328033,
},
["Evocar Vergônteo"] = {
327696,
328425,
},
["[DNT] Conversation"] = {
327698,
327717,
327718,
327719,
328001,
348149,
348150,
348151,
348152,
348153,
348154,
348155,
348156,
358350,
358351,
365114,
365115,
365116,
365118,
365164,
365197,
365415,
368933,
368934,
368988,
406224,
406228,
406679,
406748,
406749,
406750,
407328,
407861,
407863,
416280,
417849,
421610,
421611,
421735,
422537,
429366,
429368,
434390,
455964,
455998,
456008,
456013,
456018,
456483,
456582,
456583,
456734,
457885,
459288,
462396,
462397,
463546,
472608,
472609,
472610,
472611,
1216510,
1226878,
1226985,
1227188,
1227774,
1231789,
1238157,
1239463,
1239473,
1239474,
1241681,
1241726,
1241802,
1241803,
1242809,
1243280,
1243283,
1243284,
1247634,
1247646,
1247694,
1248476,
1250883,
1259917,
1260234,
1260246,
1261582,
1261701,
1261848,
1262091,
1262296,
1262347,
1263024,
1264519,
1270912,
1276208,
1280885,
1282092,
1286095,
1286195,
1286220,
1286227,
1286374,
1286392,
1286409,
1286546,
1286587,
1286660,
1287037,
1292409,
1292410,
1292411,
},
["Pagou Dízimo Demais"] = {
327713,
},
["[DNT] Conversation Cover"] = {
327716,
400778,
400795,
},
["Andar na Carruagem do Retiro Sombrio - Limpar"] = {
327720,
},
["[DNT] Cosmetic Channel"] = {
327729,
327730,
327734,
343505,
1226593,
1226615,
1259405,
1259406,
1259448,
1259449,
1259478,
1259479,
1264056,
1264057,
},
["Ícone"] = {
327735,
327736,
327737,
327738,
},
["[DNT] Giggling"] = {
327746,
},
["[DNT] Summon Shackler 01"] = {
327748,
},
["[DNT] Summon Shackler 02"] = {
327749,
},
["[DNT] Summon Shackler 03"] = {
327750,
},
["[DNT] Summon Shackler 04"] = {
327751,
},
["[DNT] Summon Shacklers"] = {
327752,
},
["Armadilha Violadora de Almas"] = {
327753,
327755,
336575,
336579,
},
["Armamentos de Quebrafé"] = {
327759,
},
["Poço da Negação"] = {
327761,
327762,
327765,
348040,
356922,
361254,
},
["Lágrima"] = {
327770,
},
["Sinos Dissonantes"] = {
327801,
327802,
327805,
},
["Kill Credit: First Cave"] = {
327776,
},
["Kill Credit: Followed the Fairy"] = {
327777,
},
["Esfera Vinculadora"] = {
327778,
},
["Caçador Noturno"] = {
327779,
327796,
327804,
327810,
327815,
327849,
332213,
334873,
361742,
361743,
361744,
361745,
361746,
361783,
361785,
366161,
366162,
366163,
366164,
366174,
378766,
},
["UI: Very Happy [DNT]"] = {
327781,
},
["Determinação Imperturbável"] = {
329570,
},
["[DNT] Carry Maldraxxus Crate"] = {
327784,
},
["Guarda Implacável"] = {
327787,
327788,
334842,
},
["[DNT] Ping: Soul Anchor"] = {
327791,
328610,
},
["Conversation Start"] = {
327792,
327833,
327834,
327835,
327836,
},
["Réquiem da Ruína"] = {
452164,
},
["Animações de Urna"] = {
327798,
},
["Urna Potencializada"] = {
327803,
},
["Evocar Rolho"] = {
327807,
327964,
},
["Elo Enigmático"] = {
327809,
327816,
327817,
367321,
},
["Night Hunter"] = {
327813,
},
["Update Score [DNT]"] = {
327819,
},
["Kill Credit: Search For Clues"] = {
327822,
},
["Decomposição de Pimenta da Morte"] = {
327825,
},
["Ramo Rejuvenescedor"] = {
327831,
343657,
},
["Toque da Noite"] = {
327842,
361784,
},
["Simpatia da Baronesa Vashj"] = {
327847,
},
["Descartar Lixo"] = {
327848,
469258,
},
["Estima da Baronesa Vashj"] = {
327850,
},
["Dom da Baronesa Vashj"] = {
327856,
},
["Algibeira de Saronita"] = {
327857,
330001,
},
["Traçando Círculo Ritual"] = {
327859,
},
["[DNT] Activating"] = {
327866,
327871,
327896,
},
["Vasculhar Destroços"] = {
327867,
},
["Rolho Espouqueiro"] = {
327873,
343534,
},
["Bico Praguejado"] = {
327878,
327882,
328029,
369254,
},
["[DNT] Kill Workshop Trash"] = {
327883,
},
["Tormento Eruptivo"] = {
1236965,
},
["Cristal de Fantasmas"] = {
328171,
},
["Fervor de Bwonsamdi"] = {
331547,
},
["Esmagamento de Saronita"] = {
327897,
},
["Registro Concluído"] = {
327898,
},
["Espíritos Fugazes"] = {
340756,
},
["Pose Dramática"] = {
327900,
},
["Upgrade Catalyst To Epic (temp name)"] = {
327904,
},
["Vandalizar"] = {
327907,
327909,
352300,
352301,
400218,
414764,
414766,
},
["VIPs: First Greeting [DNT]"] = {
327908,
},
["Semente de Ardena"] = {
327910,
342202,
347694,
347758,
347759,
},
["[DNT] Boss Emote at Self"] = {
327917,
327919,
327931,
413949,
413950,
433730,
434632,
450897,
454994,
454995,
473908,
473914,
1237027,
1271781,
1280278,
1280592,
1308899,
1308900,
1308901,
1308920,
1308921,
1312015,
},
["Anel de Umbromedo"] = {
327920,
332039,
332074,
338978,
},
["Colar de Umbromedo"] = {
327921,
332040,
332075,
338977,
},
["Semente do Bastião"] = {
327924,
},
["Trigger the Trap"] = {
327927,
327929,
346740,
},
["[DNT] Hold Chains"] = {
327933,
},
["Carniçal das Cinzas"] = {
327936,
},
["Drenar Colosso"] = {
327950,
327951,
},
["Foice"] = {
327953,
343616,
343617,
343619,
343620,
343621,
},
["Ampola de Ânima Condensada"] = {
327955,
327956,
327957,
327958,
327961,
},
["Bell Tribute Tracking Aura 01"] = {
327966,
},
["Foice d'Alma"] = {
327967,
333722,
343593,
343597,
343599,
343601,
343603,
},
["Steward Cooldown Reset [DNT]"] = {
327978,
},
["[DNT] Ping Clones"] = {
327986,
355399,
359441,
362004,
369242,
369245,
383702,
385433,
386337,
392852,
472669,
},
["[DNT] Cancel Conversation 01"] = {
327987,
},
["[DNT] Cancel Conversation 02"] = {
327988,
},
["[DNT] Cancel Conversation 03"] = {
327989,
},
["Elevação Ressonante"] = {
327994,
},
["Lembranças Incoerentes"] = {
327996,
},
["[DNT] Override Volatile Faction"] = {
327997,
},
["Mod Velocidade -20%"] = {
327998,
},
["Mod Velocidade 50%"] = {
327999,
},
["Carregando Lixo"] = {
328006,
},
["Missile: Summon Trash Pile [DNT]"] = {
328007,
},
["Summon Trash Pile [DNT]"] = {
328008,
},
["Dump Trash [DNT]"] = {
328009,
},
["Smelly Trash Visuals [DNT]"] = {
328011,
},
["Chocagem do Brejo"] = {
328017,
},
["Carga de Piolho-de-sangue"] = {
328018,
},
["Escavação Pestilenta"] = {
329240,
},
["Base do Furapeste"] = {
328020,
},
["Carregar Barril, Gosma Azul, Despejar"] = {
328026,
},
["Carregar Barril, Gosma Azul, Ajoelhando-se"] = {
328027,
},
["Empesteado Comido"] = {
328028,
},
["Questioned Bela [DNT]"] = {
328030,
},
["Lançar Ânima"] = {
328034,
},
["Bombardeio de Saronita"] = {
328038,
328039,
328040,
},
["\"Aid for the Forest\" Conversation"] = {
328045,
},
["Esmagar Alma"] = {
328046,
},
["Casulos na Carroça"] = {
328049,
},
["Canalizar Arma"] = {
328058,
328415,
},
["9.0 Ardenweald - Garden - DEBUG - Gardentaur - 1h bag"] = {
328059,
},
["Fúria das Plumas"] = {
328062,
},
["9.0 Ardenweald - Garden - DEBUG - Gardentaur - 4h bag"] = {
328063,
},
["9.0 Ardenweald - Garden - DEBUG - Gardentaur - 8h bag"] = {
328064,
},
["9.0 Ardenweald - Garden - DEBUG - Gardentaur - weekly bag"] = {
328065,
},
["Kill Credit: Wagonmaster"] = {
328068,
},
["Mordida Engolidora"] = {
328072,
328084,
},
["Cancelar Manutenção de Veículo"] = {
328073,
},
["Queda dos (In)dignos"] = {
328079,
328086,
328089,
328090,
328091,
328103,
},
["Queda dos Indignos"] = {
328096,
328098,
334015,
},
["Xufa"] = {
328097,
332649,
334756,
},
["Martelo de Forja Esquecido"] = {
328099,
328126,
328128,
328130,
328131,
},
["Lançamento Reverso de Montaria Assento 8"] = {
328121,
},
["Bênção do Verão"] = {
337438,
},
["Pedra Imorredoura"] = {
328124,
},
["Avivar as Chamas"] = {
333483,
335934,
336862,
342357,
350644,
},
["Influência Impressionante"] = {
328136,
},
["Visão Cega"] = {
328230,
},
["Cosméticos de Objeto Podre de Raide"] = {
328157,
},
["[DNT] Reset Ping Aura"] = {
328164,
387568,
},
["Manter Distância"] = {
328165,
328168,
328182,
},
["[DNT] Player Tier Choice: Boss 1"] = {
328169,
},
["[DNT] Scene: Maw Exit"] = {
328172,
328173,
},
["Tempestade Fúngica"] = {
328177,
330423,
340480,
340633,
461446,
},
["Delinear Estado"] = {
328183,
328184,
328185,
328186,
328187,
328188,
328189,
},
["Sargento Krashj"] = {
328191,
},
["Cancelar Xufa"] = {
328199,
},
["Martelo do Subjugador"] = {
335939,
},
["[DNT] Ping Xandria to Fly Up in Separation Chamber"] = {
328208,
},
["[DNT] Begin Sin'dane Convo"] = {
328209,
},
["9.0 Ardena - Jardim - Tutorial - Crédito de Abate por Coletar Casulo"] = {
328213,
},
["Trombeta de Ébano"] = {
328215,
328216,
328218,
328221,
328224,
},
["Flag Flight Points"] = {
328223,
328226,
328227,
328238,
328246,
328247,
328249,
328255,
328267,
328356,
328358,
328359,
328361,
328364,
328366,
328371,
328373,
328375,
328376,
328379,
328381,
328384,
328385,
328386,
328387,
328388,
328419,
328420,
328426,
328428,
328449,
328455,
328459,
328460,
328469,
328478,
344387,
344390,
},
["Kill Credit: Master Sha'lor"] = {
328228,
},
["Chisel Stone [DNT]"] = {
328229,
},
["Espíritos Selvagens"] = {
337434,
},
["Standing Portal Visual A"] = {
328232,
},
["9.0 Oribos intro - Activate Bastion Gate - Credit"] = {
328234,
},
["Grounded Portal Visual A"] = {
328235,
},
["Ferramentas de Dragador"] = {
328241,
},
["Rubi Estilhaçante"] = {
328254,
335540,
},
["[DNT] Set World State: Tier 1"] = {
328259,
},
["Vínculo de Amizade"] = {
458791,
},
["[DNT] Set World State: Tier 2"] = {
328268,
},
["[DNT] Set World State: Tier 3"] = {
328269,
},
["[DNT] Set World State: Tier 4"] = {
328270,
},
["Bênção das Estações"] = {
440338,
},
["Esquiva Ligeira"] = {
328286,
},
["Abominação Kyriana"] = {
328294,
},
["[DNT] Maldracite Tracking Aura"] = {
328297,
},
["[DNT] Remove a Stack of Maldracite Tracking Aura"] = {
328298,
},
["[DNT] Maldracite Ping"] = {
328299,
},
["Sepse"] = {
337440,
},
["[DNT] Summon Gormling"] = {
328311,
},
["Pancada Furiosa"] = {
456278,
},
["Núcleo de Golias Sobrecarregado"] = {
328321,
},
["Remendão"] = {
328324,
},
["Zagaia Sangrenta"] = {
328325,
328351,
328392,
328393,
328396,
},
["Aranha Grudenta"] = {
328326,
},
["Esfregando Parede (c/ Escova e Bolhas)"] = {
328329,
},
["Teleporte de Vulto para Arena"] = {
328333,
},
["Peçonhento"] = {
328339,
},
["Círculo Ritual"] = {
344211,
346453,
401445,
428052,
},
["Evocar: Kréuzer"] = {
328349,
},
["Manter Guardião: Kréuzer"] = {
328350,
},
["[DNT] Ping Krusher"] = {
328352,
},
["Update PZone Auras - Demon Creator - Long Range"] = {
328354,
},
["Hora de Ir"] = {
328357,
348445,
1218046,
},
["[DNT] Sylvanas Poof"] = {
328360,
},
["Ritual dos Ritos da Morte"] = {
328362,
},
["[DNT] Flag Quest: Jaina's Staff"] = {
328372,
},
["Peçonha Perfurante"] = {
328380,
328394,
},
["Ânima Descarregada"] = {
328398,
328399,
},
["Furtivinhos"] = {
328400,
328402,
},
["Furtivinho"] = {
328403,
},
["Maw Corpses (DNT)"] = {
328405,
},
["Summon Shandris Feathermoon (DNT)"] = {
328407,
328408,
},
["Teleporte do Buraco de Minhoca A para B Cobertura"] = {
328422,
},
["Teleporte do Buraco de Minhoca B para A Cobertura"] = {
328423,
},
["Impacto de Lunamora"] = {
328430,
},
["Evocar: Fiamedo"] = {
328433,
},
["Aura de Intimidação"] = {
328435,
},
["Morte/Atordoamento Permanente"] = {
328436,
},
["[DNT] Teleport: Forlorn Respite"] = {
328439,
328440,
335263,
},
["Enforcamento/Afogamento Permanente"] = {
328443,
},
["[DNT] Ping: Mouths of Madness Started"] = {
328444,
},
["Crescente Intenso"] = {
328450,
328451,
},
["Diminuendo"] = {
328452,
},
["Opressão"] = {
328454,
1242182,
},
["Erguendo Correntes"] = {
328456,
},
["Empalamento/Afogamento Permanente"] = {
328457,
334963,
334965,
343650,
343651,
},
["Atordoamento/Empalamento Permanente"] = {
328464,
},
["Mergulho Empíreo"] = {
328474,
328488,
},
["[DNT] Teleport LFG Dungeon: Path of Ascension"] = {
328476,
333914,
336473,
342278,
},
["Olho no Alvo"] = {
328477,
328479,
},
["Dança Macabra"] = {
328480,
328485,
328495,
328497,
328500,
330959,
331006,
344181,
347215,
347217,
382528,
393969,
1217068,
1221039,
1221040,
1318836,
1318837,
1318838,
1318840,
1318841,
1318844,
1318960,
1320875,
1320876,
1320877,
1327885,
1327886,
1327887,
1327896,
1327914,
1327928,
1327977,
1328561,
1328562,
1328563,
1328564,
1328566,
1328571,
1328941,
1328942,
1328943,
},
["[DNT] Ping: Tentacles Kill DKs"] = {
328481,
},
["[DNT] Ping: DK Death"] = {
328482,
},
["Kill Credit: Droman Krelnor"] = {
328484,
},
["Vapores Revigorantes"] = {
328490,
},
["Aromatizante das Fadas"] = {
328491,
328499,
},
["[DNT] Ping: Baine Recovers"] = {
328502,
},
["Lembranças Roubadas"] = {
328504,
},
["Banquete de Ânima"] = {
339886,
},
["Bênção do Orador Sombrio"] = {
328507,
},
["Pintura de Guerra Vorkai"] = {
328508,
},
["Teia Letárgica"] = {
328511,
328513,
},
["Encantador de Gorms"] = {
328515,
},
["Evocar Guarda-conchas"] = {
328516,
},
["[DNT] Revendreth Anima Cloud"] = {
328517,
},
["Graça da Arconte"] = {
328521,
331963,
331965,
332422,
332463,
347460,
},
["Ascensão Divina"] = {
329541,
329543,
387560,
},
["Colisão de Estátua"] = {
328551,
1237645,
},
["Evocar Cruzada Renn"] = {
328552,
328554,
},
["Forças de Mueh'zala"] = {
328560,
328594,
333057,
},
["Ambush Phase"] = {
328561,
435506,
},
["Teleporte: Baluarte do Mestre"] = {
328562,
},
["Teleporte: Exterior de Pecádia"] = {
328563,
},
["Ping Crusader Renn"] = {
328564,
328568,
},
["[DNT] Ping: Hidden Knives Complete"] = {
328565,
},
["Summon Quest Boss (DNT)"] = {
328569,
328570,
},
["Maw Explosion (DNT)"] = {
328571,
},
["Surto Fulgurante"] = {
329515,
},
["Shandris Ping (DNT)"] = {
328577,
},
["Eliminar Ativadores/Bônus de Área"] = {
328581,
},
["Glória Kyriana"] = {
328582,
328587,
328588,
},
["Canalização de Brownie"] = {
328589,
},
["Empinar"] = {
328591,
333835,
343932,
344415,
},
["Rebolar"] = {
328592,
333836,
343933,
},
["Requebrar"] = {
328596,
333838,
343934,
},
["Restaurar Poder"] = {
328602,
},
["Aprender Evocar Comissário"] = {
328604,
},
["Group Conversation: Ambush 3 Exit [DNT]"] = {
328608,
},
["Tribute Tracking Aura 02"] = {
328609,
},
["Conversation: Boss Spawn [DNT]"] = {
328611,
},
["Conversation: Boss Death [DNT]"] = {
328612,
},
["Sarah test"] = {
328613,
},
["Group Conversation: Ambush Boss Exit [DNT]"] = {
328617,
},
["Conversation: Speed Up [DNT]"] = {
328618,
},
["Ping: Start Boss [DNT]"] = {
328619,
},
["Theotar Diary: Blocker Aura [DNT]"] = {
328621,
},
["Theotar Diary: Kind [DNT]"] = {
328623,
328676,
},
["Theotar Diary: Funny [DNT]"] = {
328624,
328677,
},
["Theotar Diary: Mean [DNT]"] = {
328625,
328675,
},
["Theotar Diary: Flirty [DNT]"] = {
328626,
328678,
},
["Theotar Diary: Serious [DNT]"] = {
328627,
328674,
},
["Theotar Diary: Read 01 [DNT]"] = {
328628,
},
["Theotar Diary: Read 02 [DNT]"] = {
328631,
},
["Theotar Diary: Read 03 [DNT]"] = {
328632,
},
["Theotar Diary: Read 04 [DNT]"] = {
328633,
},
["Despejando Poção"] = {
328640,
328641,
},
["[DNT] Bors Death Ping"] = {
328642,
},
["[DNT] Bors Lich Ping"] = {
328643,
},
["[DNT] Becoming - To Lich or Not To Lich"] = {
328644,
},
["Evocar Adrestes"] = {
328647,
},
["Shandris Linger (DNT)"] = {
328649,
},
["Reset Interaction [DNT]"] = {
328650,
},
["[DNT] Yar Ping"] = {
328652,
},
["Fixação Ardente"] = {
328654,
328655,
},
["Quest Invisibility 29 (DNT)"] = {
328656,
},
["Plumagem Fumegante"] = {
328659,
},
["[DNT] Impact Gormling"] = {
328668,
},
["Rolamento Aprimorado"] = {
328669,
},
["Provocação Acelerada"] = {
328670,
},
["Override Energy Bar Color + Energize (Orange)"] = {
328671,
},
["Theotar Diary: Clear All Writing Quests [DNT]"] = {
328672,
},
["9.0 Oribos intro - Activate Bastion Gate"] = {
328679,
},
["Tribute Tracking Aura 03"] = {
328681,
},
["Cancel Aura Points 0 @ Demon Creator [DNT]"] = {
328683,
357384,
},
["[DNT] Ping Steward 01"] = {
328694,
},
["[DNT] Ping Steward 02"] = {
328695,
},
["[DNT] Ping Steward 03"] = {
328696,
},
["[DNT] Ping Steward 04"] = {
328697,
},
["[DNT] Ping Steward 05"] = {
328698,
},
["[DNT] Ping Steward 06"] = {
328699,
},
["Iniciar Escalada"] = {
328700,
},
["9.0 Carregar Bomba de Maldraxxus"] = {
328701,
},
["Escada de Cipó"] = {
328703,
328710,
},
["Lampejo Estilhaçador"] = {
328711,
328714,
328715,
328727,
},
["Reproduzir RTC: Audiência com a Rainha"] = {
328713,
328716,
},
["Domo da Sombra Ancestral"] = {
328718,
},
["Dança Mortal"] = {
328725,
356608,
},
["Medalhão de Estrada"] = {
328730,
},
["Brasas da Fênix"] = {
328731,
},
["Fragmento do Resplendor"] = {
328753,
328754,
},
["Evocar Fênix"] = {
328739,
370787,
1249779,
},
["Reproduzir RTC: Vínculo de Almas com Nadjia"] = {
328744,
},
["Kill Credit: Soulbind with Nadjia"] = {
328747,
},
["Substituição da Animação"] = {
328749,
420089,
},
["[DNT] Placeholder: Glittering Falls"] = {
328751,
},
["Nível de Energia da Semente Anímica"] = {
328765,
},
["Absorção de Ânima"] = {
328793,
},
["Credit: Speak with Moonberry"] = {
328771,
},
["Emboscada Devoradora"] = {
328773,
},
["Segurar Corda"] = {
328775,
},
["Canção da Teceteia"] = {
328779,
328780,
328782,
},
["Edge of Annhiliation Cosmetic"] = {
328786,
349296,
},
["Carregar Alma"] = {
328787,
330043,
},
["Lançar Alma"] = {
328788,
},
["[DNT] Teleport: Frozen Throne"] = {
328796,
},
["Força de Movimentação Quebradora de Mundos"] = {
328798,
},
["9.0 Oribos intro - Activate Bastion Gate - Overseer"] = {
328800,
},
["Força de Movimento do Gume da Aniquilação"] = {
328801,
},
["Anima Acorn 01 Empty (DNT)"] = {
328802,
},
["[DNT] Teleport to Middle"] = {
328804,
},
["[DNT] Teleport to Bottom"] = {
328805,
},
["Anima Acorn 01 Full  (DNT)"] = {
328812,
},
["Anima Acorn 02 Empty (DNT)"] = {
328814,
},
["Anima Acorn 02 Full (DNT)"] = {
328816,
},
["Anima Acorn 03 Empty (DNT)"] = {
328817,
},
["Anima Acorn 03 Full (DNT)"] = {
328818,
},
["Anima Acorn 04 Empty (DNT)"] = {
328819,
},
["Anima Acorn 04 Full (DNT)"] = {
328820,
},
["Anima Acorn 05 Empty (DNT)"] = {
328821,
},
["Anima Acorn 05 Full (DNT)"] = {
328823,
},
["Anima Acorn Determiner (DNT)"] = {
328824,
},
["[DNT] Bolvar Stand"] = {
328827,
},
["Ping - Demoralized Soldier"] = {
328828,
328838,
328922,
},
["Acorn Filled (DNT)"] = {
328829,
},
["[DNT] Dummy Interact Aura"] = {
328830,
},
["Dança do Ceifador"] = {
328831,
328833,
},
["[DNT] Kill Credit: Chore"] = {
328834,
},
["[DNT] Ping Chore 01"] = {
328835,
},
["Presença Impositiva"] = {
328839,
330545,
330546,
355228,
355231,
1305007,
1305008,
},
["Steward Hold Broom (NOT SWEEPING ANIM)"] = {
328841,
},
["[DNT] Cancel Channel Anima (Ritual Bones)"] = {
328843,
},
["Raiva Moribunda"] = {
328846,
},
["Pod Filled (DNT)"] = {
328849,
},
["[DNT] Cancel Revendreth Anima Beam"] = {
328850,
},
["[DNT] Anima Canister Ping"] = {
328851,
},
["Preso a Ferro"] = {
328852,
},
["Mordida Sanguinante"] = {
328857,
328887,
328912,
328914,
328915,
},
["Despertar Zayhad"] = {
328862,
328881,
331633,
},
["Cancelar Lunamora"] = {
328863,
},
["[DNT] Shard of Domination 01"] = {
328866,
359553,
},
["Pecados Ardilosos"] = {
328884,
},
["[DNT] Shard of Domination 02"] = {
328874,
359554,
},
["[DNT] Shard of Domination 03"] = {
328876,
359555,
},
["[DNT] Shard of Domination 04"] = {
328877,
359556,
},
["Gume da Aniquilação"] = {
328878,
328899,
},
["Dormant -> Wake [DNT]"] = {
328883,
},
["Castigo Maior"] = {
328894,
332871,
},
["Teleporte: Sem Gorja"] = {
328886,
},
["[DNT] Shard Base FX"] = {
328888,
359552,
},
["[DNT] Shard of Domination Main"] = {
328892,
359557,
},
["Remornia"] = {
328895,
330871,
378018,
},
["[DNT] Domination Beam"] = {
328896,
},
["Destruir Maldracita"] = {
328905,
},
["Brilho Invejável"] = {
328981,
},
["[DEPURAÇÃO] Teleporte pro Andar de Baixo"] = {
328907,
},
["Espada Animada"] = {
328916,
},
["Summon Dreamweaver (DNT)"] = {
328918,
328919,
},
["Weapon Rack [DNT]"] = {
328920,
},
["Mortalha de Sangue"] = {
328921,
340036,
343995,
},
["Transfusão Feéria"] = {
337441,
},
["Periodic Check Demon Creator Distance (DNT)"] = {
328924,
},
["Descartar"] = {
328931,
1218638,
1280594,
1280599,
1280623,
1280653,
1280654,
},
["Seguir o Líder"] = {
328932,
329099,
},
["Evocar Magia Negra"] = {
328938,
},
["TEMP MAW RUN"] = {
328943,
},
["[DNT] Necro Zone Ping"] = {
328949,
},
["Empanturrada de Sangue"] = {
328961,
420079,
},
["Fertilizante"] = {
328965,
434586,
},
["Distance Check (DNT)"] = {
328966,
328967,
328968,
},
["Cancel Dreamweaver (DNT)"] = {
328973,
},
["Velocidade Animada"] = {
328978,
},
["Hanging Chain [DNT]"] = {
328982,
},
["Zeloso"] = {
328983,
328987,
},
["[DNT] Portal Trigger"] = {
328984,
329018,
},
["Standing Portal Visual B"] = {
328990,
},
["Grounded Portal Visual B"] = {
328991,
},
["[DNT] Ping Chore 02"] = {
328992,
},
["[DNT] Ping Chore 03"] = {
328993,
},
["[DNT] Ping Chore 04"] = {
328995,
},
["[DNT] Ping Chore 05"] = {
328996,
},
["[DNT] Ping Chore 06"] = {
328997,
},
["Sonar Ecoante"] = {
329002,
329005,
329362,
343022,
},
["General Alver"] = {
329003,
333642,
},
["O Sinal para o Ataque"] = {
329006,
},
["Maestro"] = {
329009,
},
["Convocar Retirada"] = {
329011,
},
["Extraindo Lembrança"] = {
329017,
329019,
329021,
334021,
336568,
336678,
337138,
337366,
337489,
339387,
339568,
339817,
340372,
340387,
},
["Rastreador de Missão - Almôndega"] = {
329025,
},
["[DNT] Maw Dissolve"] = {
329026,
352986,
},
["Missile: Summon Manifestation (Flavor, Level Up) [DNT]"] = {
329029,
},
["Periodic: Cast Missile (Flavor, Level Up) [DNT]"] = {
329030,
},
["Summon Manifestation (Flavor, Level Up) [DNT]"] = {
329031,
},
["Empanturrar"] = {
329032,
443336,
443342,
443361,
443511,
450042,
450532,
1307098,
1307144,
},
["Levantar Cálice - Dragadores"] = {
329034,
},
["Guillotine <NYI>"] = {
329036,
},
["Fúria Sanguinária"] = {
329038,
465211,
},
["Sonolência Esmeralda"] = {
329042,
378424,
},
["Jetpack Cosmetic Jump"] = {
329043,
329050,
329051,
329052,
329053,
},
["Credit/summon maintains: Speak with Moonberry"] = {
329054,
},
["Shadow Mending <NYI>"] = {
329056,
},
["Esporos Encolhedores"] = {
329059,
},
["Esporos do Vigor"] = {
329060,
},
["Esporos Fortificantes"] = {
329062,
},
["Send Event: Flowers placed"] = {
329063,
},
["Credit: Flowers placed"] = {
329064,
},
["Evocar: Lunamora"] = {
329067,
},
["Water Walk Cosmetic"] = {
329068,
},
["Distance Check Aura"] = {
329069,
},
["Ping Fae to do Start Text (DNT)"] = {
329071,
},
["Ping Fae to do Leave Combat Text (DNT)"] = {
329072,
},
["Ping Fae to do Death Text (DNT)"] = {
329073,
},
["Estripar Hidra"] = {
329075,
},
["Credit - Nadjia is hiding [DNT]"] = {
329076,
},
["Update Zone Aura After 0.5 Sec (DNT)"] = {
329077,
345054,
},
["Explosão do Barril"] = {
329084,
},
["Zonzeira"] = {
329086,
},
["Cerveja Zonzeira"] = {
329087,
},
["Evocar: Silvar Amedrontado"] = {
329091,
},
["Manter: Silvar Amedrontado"] = {
329092,
},
["Cancelar Silvar Amedrontado"] = {
329093,
},
["Cancelar Tudo ao Abandonar"] = {
329094,
329403,
},
["Tutor Corretor Pegar Orbe"] = {
329095,
},
["Corretor Pegar Orbe Registro de Veículo do Jogador"] = {
329101,
},
["Trombeta de Batalha"] = {
329102,
},
["Extinção"] = {
1238764,
1238765,
1238766,
1238774,
1238775,
1245734,
1252455,
},
["[DNT] Pelagos Vehicle Cancel"] = {
329108,
},
["Ofensiva Telecinética"] = {
329109,
329113,
329168,
329170,
329171,
329172,
329258,
1237642,
},
["[DNT] Kleia Vehicle"] = {
329114,
345564,
},
["[DNT] Kleia Vehicle Cancel"] = {
329115,
},
["[DNT] Mikanikos Vehicle"] = {
329117,
345565,
345570,
345571,
345724,
},
["[DNT] Mikanikos Vehicle Cancel"] = {
329118,
},
["Chefe do Tesouro Temporário"] = {
329119,
},
["[UNUSED]The Battle for Lordaeron: Unlearned Taxi to Nathanos atop the Gates of Orgrimmar"] = {
329120,
},
["Teleporte: Distrito do Cálice"] = {
329125,
},
["Portal para Ardena"] = {
329128,
462480,
},
["Portal para Revendreth"] = {
329130,
1251565,
},
["Expulsão de Ânima"] = {
335721,
},
["Portal para Oribos"] = {
329132,
329135,
332557,
359412,
361238,
},
["[DNT] Bron Pet"] = {
329133,
},
["Largar Semente de Extinção"] = {
329134,
},
["[DNT] Start Encounter"] = {
329138,
329159,
329160,
343896,
343899,
343900,
343902,
343904,
343906,
343907,
343908,
343909,
343910,
},
["Coletar Chave"] = {
329140,
},
["Manter: Vergônteos Perseguidores"] = {
329141,
329148,
329150,
329152,
},
["Evocar: Vergônteos Perseguidores"] = {
329143,
329149,
329153,
329154,
},
["Cancelar Vergônteos Perseguidores"] = {
329144,
},
["Reforços Almaforjados"] = {
329146,
},
["Animar Guardião"] = {
329151,
},
["Manter Cobertura: Vergônteos Perseguidores"] = {
329155,
},
["Cobertura do Teleporte"] = {
329157,
},
["Chuva de Essência"] = {
329162,
329164,
},
["Enfrentar as Consequências"] = {
329176,
},
["Carregando Estilhaço"] = {
329185,
329254,
329255,
329257,
361730,
361813,
361822,
361825,
},
["Ressonância do Infortúnio"] = {
329204,
329206,
329231,
},
["Fortitude Incontida"] = {
329207,
},
["Isca de Gormíneo"] = {
329209,
},
["Lâmina de Abate Voraz"] = {
329213,
329214,
},
["Arremetida Visguenta"] = {
329215,
329216,
329217,
330026,
},
["Staff Orders Done [DNT]"] = {
329218,
},
["Ping Faun [DNT]"] = {
329219,
},
["Create Guest List Item [DNT]"] = {
329229,
},
["Credit - Elevator Used [DNT]"] = {
329230,
},
["Comandar Vorpália"] = {
329235,
},
["Comandando Vorpália."] = {
329236,
},
["Máscara do Terror Pleno"] = {
329237,
},
["Fantasma Volátil"] = {
329241,
329242,
},
["Raiz da Extinção"] = {
329243,
329769,
329982,
},
["Ping sobre Si de Lunamora"] = {
329259,
},
["Oribos - Portal Between Floors - UP - South"] = {
329261,
},
["Portal Entre Andares"] = {
329265,
347653,
347656,
},
["Espelho Deformado"] = {
329268,
},
["[DNT] Play Conversation"] = {
329269,
330878,
359479,
359785,
361129,
361325,
361861,
363802,
363930,
363931,
364054,
364055,
364057,
364067,
364071,
364081,
365077,
365078,
365280,
367957,
367958,
368006,
368705,
368711,
368753,
368827,
368886,
369122,
371661,
373695,
373696,
373718,
373848,
373849,
374072,
374434,
374838,
374970,
377627,
383322,
383449,
383456,
384107,
386234,
389109,
389110,
394380,
414329,
418406,
421347,
434535,
435540,
435541,
440700,
440897,
441905,
470570,
470704,
470773,
1249264,
1250237,
1279017,
1279055,
1279388,
1279389,
1279390,
1281315,
1287158,
1288556,
1288827,
1320857,
},
["[DNT] Credit: Shard 01"] = {
329270,
},
["[DNT] Credit: Shard 02"] = {
329271,
},
["[DNT] Credit: Shard 03"] = {
329272,
},
["[DNT] Credit: Shard 04"] = {
329273,
},
["Caldeirão Troante"] = {
329275,
329277,
329278,
347335,
},
["Credit - Other Books Found [DNT]"] = {
329279,
},
["[DNT] Event: Frozen Throne Phase Reset"] = {
329280,
},
["Limitador do Alfa de Revendreth"] = {
329282,
},
["Corneta Acústica Umbrática"] = {
329283,
},
["Desbravador de Draenor"] = {
329284,
},
["Credit - Book A (Divine) Found Credit  [DNT]"] = {
329285,
},
["Credit - Book B (Logic) Found Credit  [DNT]"] = {
329286,
},
["Credit - Book C (Varietals) Found Credit  [DNT]"] = {
329287,
},
["Música do Bastião"] = {
344893,
344894,
344895,
344896,
344897,
},
["Harpa Kyriana"] = {
329290,
},
["Instrumentos Kyrianos: Gongo Benevolente"] = {
329291,
},
["Lâminas Vorpais"] = {
329292,
329297,
329311,
},
["Ferida Vorpal"] = {
329293,
},
["Boneco - Somente Pacífico"] = {
329294,
},
["Miasma Glutônico"] = {
330578,
332900,
},
["Ira Pavorosa"] = {
329296,
},
["Eco do Pandemônio"] = {
329300,
},
["Salva de Ânima"] = {
329301,
},
["Vorpal Blades Sword Cosmetic"] = {
329302,
},
["Cobertura da Lâmina Vorpal"] = {
329303,
},
["Statue Tribute Tracking Aura 001 - Vestibule of Eternity"] = {
329313,
},
["Lâmina Vorpal"] = {
329315,
},
["Dreamtenders Move (DNT)"] = {
329317,
},
["Fingir de Morto (Sentado)"] = {
329320,
},
["Ânima Estilhaçada"] = {
329323,
},
["Receive Animacone (DNT)"] = {
329327,
329342,
},
["Fundamentos da Lodação de Dragador"] = {
329329,
},
["Crânio Loquaz"] = {
329335,
},
["Fúria do Carcereiro"] = {
329338,
329339,
},
["Copy Item Visuals Example"] = {
329341,
},
["Finished Infusing (DNT)"] = {
329343,
},
["Credit: Speak with Korenth"] = {
329344,
},
["Sinete dos Reis Atormentados"] = {
329345,
347829,
382949,
382950,
},
["Harpa Harmoniosa"] = {
329348,
329354,
329472,
},
["No Drinking [DNT]"] = {
329355,
},
["Overburdened [DNT]"] = {
329359,
},
["Scoreboard [DNT]"] = {
329363,
},
["[INTERNAL, DNT] Blood Full"] = {
329371,
},
["[INTERNAL, DNT] Blood Empty"] = {
329372,
},
["Credit: Speak with Corl"] = {
329389,
},
["Credit: Speak with Corl 2"] = {
329390,
},
["Armadilha do Espreitador"] = {
329392,
329393,
},
["Pandemônio"] = {
387509,
},
["Credit: Speak with Upset Sylvar"] = {
329399,
},
["Credit: Examine Elder"] = {
329400,
},
["Chuva Negra"] = {
329409,
339908,
341460,
},
["Manter: Silvar Angustiado"] = {
329405,
},
["Evocar: Silvar Angustiado"] = {
329406,
},
["Cancelar Silvar Angustiado"] = {
329408,
},
["Cancel Phase Shift & Despawn"] = {
329412,
331832,
},
["Convocação"] = {
350831,
1216948,
1217093,
},
["Ceifador da Morte"] = {
329416,
329417,
359117,
},
["A Arte Perdida dos Espelhos"] = {
329427,
},
["Escamas de Trauma"] = {
329428,
329429,
},
["Letargia Voraz"] = {
329449,
},
["Drop Plate [DNT]"] = {
329451,
},
["Punho de Ogundimu"] = {
329452,
329454,
},
["Abrindo Fenda"] = {
329461,
329462,
329463,
329464,
345031,
},
["[DNT] Ritual Stance"] = {
329476,
},
["Carregar Louça"] = {
329477,
},
["Pedras Canoras de Batalha"] = {
329482,
},
["Pedras Canoras da Coragem"] = {
329483,
},
["Pedras Canoras da Intimidação"] = {
329484,
},
["Pedras Canoras da Bravura"] = {
329485,
},
["Pedras Canoras do Terror"] = {
329486,
},
["Habilidade do Pacto de Ardena"] = {
329487,
},
["Pedras Canoras da Inquietação"] = {
329488,
},
["Pedras Canoras"] = {
329489,
},
["Barreira de Vida"] = {
329510,
},
["Terra Definhada"] = {
329534,
},
["Broto de Putrissarça"] = {
329540,
329548,
},
["Essência dos Ancestrais"] = {
329537,
},
["Baluarte Astral"] = {
329538,
377933,
},
["Enganei você!"] = {
329562,
},
["Evocar Fonte de Essência"] = {
329565,
},
["Chamas do Caldeirão"] = {
329572,
378266,
},
["Ampola das Águas Calmantes"] = {
329573,
},
["Relíquia de Tsunami"] = {
329576,
329579,
330988,
},
["Garrafa de Voragem Serpenteante"] = {
329580,
350121,
},
["Brinde com Convidado"] = {
329581,
},
["Atirar Fragmento"] = {
384279,
},
["Criar Pretzel de Cerveja da CervaFest"] = {
329583,
},
["Kill credit and send swap event 1"] = {
329587,
},
["Fragmentos da Obscuridade"] = {
329588,
},
["Núcleo Elemental"] = {
329590,
329591,
329592,
},
["Enviar Troca de Evento 2"] = {
329594,
},
["Vitória-régia Sorvedora"] = {
329595,
330512,
},
["Carga Detonada"] = {
329600,
},
["Remexido"] = {
329610,
},
["Aggro Conversation"] = {
329614,
},
["Leave Combat Conversation"] = {
329616,
},
["Diretiva do Carcereiro"] = {
329628,
},
["Fixate Ping Spell"] = {
329629,
},
["Assassina Alanegra"] = {
329630,
330340,
330341,
330342,
},
["Transformação: Assassina Alanegra"] = {
329631,
330343,
330344,
330345,
},
["Ovo Imbuído na Luz"] = {
329632,
},
["Garras Caçadoras"] = {
329635,
329642,
},
["Forma de Pedra Endurecida"] = {
329636,
329808,
},
["Sugador de Alma"] = {
329645,
},
["Guiando Veículo 1"] = {
329653,
},
["[DNT] Missteps Lich Ping"] = {
329658,
},
["Mordida Laivada de Ânima"] = {
329672,
},
["Ping - Soldier Talk"] = {
329683,
},
["Semblante Ululante"] = {
329689,
},
["Hastaguerra de Draka"] = {
350536,
350537,
350539,
350540,
350546,
355358,
},
["Inativador Gravimétrico"] = {
329692,
330742,
339672,
341765,
},
["Espírito Duradouro"] = {
329693,
337811,
},
["GGO - FX Test Beam"] = {
329694,
},
["Iniciar o Coral"] = {
329697,
},
["Revés Ponderoso"] = {
329698,
},
["Orbe Medonho"] = {
329703,
329704,
},
["Coral Carmesim"] = {
329807,
344803,
344820,
},
["Seleção de Alvo do Orbe Medonho"] = {
329712,
},
["\"Origins\" Dreamer Conversation"] = {
329713,
},
["Libertar Constructo Escravizado"] = {
329714,
},
["\"Future\" Dreamer Conversation"] = {
329715,
},
["Agressor Alanegra"] = {
329716,
342300,
342303,
342304,
},
["Transformar: Agressor Alanegra"] = {
329717,
342302,
342305,
342306,
},
["Expungir"] = {
432601,
},
["Moonberry's News (DNT)"] = {
329721,
},
["Sangue Geado"] = {
329726,
},
["Forma Pétrea"] = {
329727,
},
["Águas Inalcançáveis"] = {
329732,
329767,
},
["Enfraquecida"] = {
329759,
},
["Disparo Transversal"] = {
329764,
329765,
},
["Reconstrução Parcial"] = {
329766,
},
["Correntes da Devastação"] = {
329768,
329771,
329772,
336736,
336737,
},
["Coragem Pontual"] = {
335171,
335172,
},
["Fenda de Devorador"] = {
329782,
363122,
},
["Chicote do Vidente da Morte"] = {
329789,
347646,
},
["Teleporte Histérico"] = {
329790,
329871,
},
["Mochila Voadora Ativada"] = {
329792,
},
["Ratos-da-gorja no Gelo"] = {
329793,
329794,
},
["Covenant Empower (DNT)"] = {
329795,
329876,
},
["Cordão de Presas e Garras"] = {
329796,
},
["Gerar Defensores"] = {
329797,
},
["Pedra do Tremor Profundo"] = {
329798,
},
["Guirlanda de Ervas"] = {
329799,
},
["Placa de Pau-aço"] = {
329800,
},
["Essência do Espírito da Lua"] = {
329802,
},
["Couro Endurecido pela Peste"] = {
329803,
},
["Escudo dos Espíritos"] = {
329805,
329806,
},
["Espeto do Guardião do Gelo"] = {
329811,
329814,
},
["[DNT] Viren Ping"] = {
329812,
},
["[DNT] Kill Credit: Chest 1"] = {
329813,
},
["Pedras de Afinidade"] = {
329815,
334586,
334596,
334597,
334598,
},
["Fluxos Contínuos"] = {
329817,
},
["Asas Cosméticas"] = {
329819,
},
["Ativador de Reação JxJ da Arena do Bastião"] = {
329820,
},
["Sino da Morte da Arena do Bastião JxJ (Somente Som)"] = {
329821,
},
["[DNT] Random FX"] = {
329822,
329823,
},
["Animar Besta"] = {
329825,
},
["[DNT] Summon Jaina Tornado"] = {
329826,
},
["Standing Portal Visual C"] = {
329829,
},
["Grounded Portal Visual C"] = {
329830,
},
["Sementes de Extinção"] = {
340787,
},
["Vertedouro de Ânima"] = {
329837,
},
["Estaca"] = {
329842,
329881,
329882,
329884,
},
["Evocar Felino"] = {
329850,
329851,
329885,
329888,
423802,
},
["Medida de Detecção"] = {
329854,
},
["[DNT] Jaina Tornado Visual"] = {
329856,
},
["Algibeira do Vidente da Morte"] = {
329857,
},
["GGO - Test Decal"] = {
329859,
},
["Queda dos (in)Dignos"] = {
329864,
329866,
346432,
346436,
},
["Depressão Dominadora"] = {
329867,
},
["Totem da Garra de Sombra"] = {
331532,
},
["Redemoinho Arcano"] = {
329874,
},
["Soltar Corrente"] = {
329880,
},
["Pedregulho Enegrecido"] = {
329883,
329886,
},
["[DNT] Test"] = {
329891,
373355,
418250,
430110,
438001,
464459,
465327,
465876,
466293,
1223990,
1226309,
1230329,
1255782,
1264092,
1283963,
},
["[DNT] Jaina Precast"] = {
329892,
},
["[DNT] Arcane Explosion"] = {
329893,
329894,
},
["Porta para Oribos"] = {
329911,
},
["Porta para o Bastião"] = {
329932,
},
["Porta para Maldraxxus"] = {
329935,
},
["Gargantilha do Vidente da Morte"] = {
329937,
329941,
},
["Porta para Ardena"] = {
329942,
},
["Porta para Revendreth"] = {
329945,
},
["Rasgo Dimensional Limpa Portais Ativos"] = {
329947,
},
["Porta para a Gorja"] = {
329948,
353627,
},
["Sangue dos Heróis"] = {
329949,
329950,
},
["Treinamento Completo"] = {
329954,
},
["Cancelar Forma de Basalto"] = {
329956,
},
["Cancelar Forma de Granito"] = {
329957,
},
["Anel de Pétrus"] = {
329959,
},
["Barganha de Lycara"] = {
329960,
329961,
},
["Espíritos Furiosos"] = {
329962,
},
["Rédeas do Vidente da Morte"] = {
329963,
},
["Juramento dos Druidas"] = {
329968,
},
["Talismã Silvático"] = {
329969,
},
["Vagalhão Orbital"] = {
329970,
383197,
1303480,
},
["[Internal, DNT] Cower Safety Infinite"] = {
329979,
},
["Client Scene Check (DNT)"] = {
329980,
},
["Movement Force Immunity Dummy"] = {
329981,
},
["Garra Rochosa"] = {
329985,
},
["Surrar"] = {
329986,
342219,
},
["Minério de Saronita"] = {
329988,
},
["Revés Rochoso"] = {
329990,
339604,
},
["Lâminas Vorpais Chefe Periódico"] = {
329993,
},
["Checagem de Inimigos Vivos"] = {
329995,
},
["Serviçal Dragador"] = {
330002,
330107,
330139,
330294,
},
["Catch Player (DNT)"] = {
330007,
},
["Enterrada Bem-sucedida"] = {
330009,
},
["Souls Small Placeholder"] = {
330015,
330017,
330018,
},
["Blocker Aura: Random Actions [DNT]"] = {
330028,
},
["Chave Prateada do Comissário"] = {
330032,
},
["Comando: Massacre"] = {
330041,
330042,
},
["Braseiros Guard'almas"] = {
330046,
},
["Ping Guests"] = {
330047,
},
["Cosmetic Hanging Chain"] = {
330050,
331278,
},
["Activate Brazier [DNT]"] = {
330051,
},
["Ride Stag (DNT)"] = {
330052,
330054,
332776,
},
["Ping Dredger [DNT]"] = {
330053,
},
["Chupa Essa!"] = {
330055,
},
["[DNT] Hold Runeblade"] = {
330070,
},
["Rastreador de Armas"] = {
330075,
},
["Metamorfo Liberto"] = {
330131,
330729,
330730,
330748,
330761,
330762,
330764,
330768,
},
["Statue Tribute Tracking Aura 002 - Annaros"] = {
330083,
},
["Solicitando Atendimento"] = {
330084,
},
["Precisa de Comida"] = {
330086,
},
["Precisa de Bebida"] = {
330087,
},
["Reduzir Felicidade"] = {
330093,
},
["Permitir Enterrada"] = {
330094,
},
["Vorkai Posessed Feign Death (DNT)"] = {
330097,
},
["Charge (DNT)"] = {
330108,
330121,
},
["[DNT] Ping: Weapon Rack"] = {
330109,
},
["Transformar: Serviçal Dragador"] = {
330110,
},
["Servir Comida"] = {
330113,
},
["Batendo em Você"] = {
330117,
},
["Obter Gema Esquerda"] = {
330119,
},
["Kill Credit: Happiness"] = {
330122,
330276,
347778,
},
["Servir Bebida"] = {
330123,
1228185,
1240300,
},
["Statue Tribute Tracking Aura"] = {
330124,
330732,
330930,
331020,
331025,
331394,
331397,
331424,
331682,
},
["Obter Gema Direita"] = {
330125,
},
["Relíquia do Passado I"] = {
330134,
330144,
330149,
330154,
330159,
330164,
330169,
330174,
330180,
330186,
330191,
330196,
330201,
330206,
330211,
330216,
330222,
330227,
330232,
330237,
330242,
330247,
330252,
330257,
},
["Solução"] = {
330136,
},
["Relíquia do Passado II"] = {
330140,
330145,
330150,
330155,
330160,
330165,
330170,
330175,
330181,
330187,
330192,
330197,
330202,
330207,
330212,
330218,
330223,
330228,
330233,
330238,
330243,
330248,
330253,
330258,
},
["Relíquia do Passado III"] = {
330141,
330146,
330151,
330156,
330161,
330166,
330171,
330176,
330183,
330188,
330193,
330198,
330203,
330208,
330213,
330219,
330224,
330229,
330234,
330239,
330244,
330249,
330254,
330259,
},
["Relíquia do Passado IV"] = {
330142,
330147,
330152,
330157,
330162,
330167,
330172,
330177,
330184,
330189,
330194,
330199,
330204,
330209,
330214,
330220,
330225,
330230,
330235,
330240,
330245,
330250,
330255,
330260,
},
["Relíquia do Passado V"] = {
330143,
330148,
330153,
330158,
330163,
330168,
330173,
330178,
330185,
330190,
330195,
330200,
330205,
330210,
330215,
330221,
330226,
330231,
330236,
330241,
330246,
330251,
330256,
330261,
},
["Coração do Vidente da Morte"] = {
330179,
},
["Call RTC: Move Into Combat Phase 2 [DNT]"] = {
330265,
},
["Kael'thas Prison: Beams [DNT]"] = {
330266,
344833,
344839,
},
["Call RTC: Move Into Combat Phase 2 - Credit [DNT]"] = {
330267,
},
["Call RTC: Move Out of Combat Phase 2 [DNT]"] = {
330268,
},
["Rato do Lodo"] = {
330270,
},
["Kael'thas Prison: Chain Hands [DNT]"] = {
330272,
},
["Notar Rato do Lodo"] = {
330273,
},
["Faixa de Lycara"] = {
330274,
},
["Kill Credit: Kael'thas Released [DNT]"] = {
330277,
},
["Kael'thas Prison: Self [DNT]"] = {
330278,
},
["Souls Placeholder"] = {
330282,
},
["Olhar do Quebrador"] = {
330285,
},
["Desaparecimento de Unidades Evocadas"] = {
330288,
},
["Resquício de Gelo"] = {
330296,
},
["Travessia Anímica"] = {
330297,
},
["[DNT] Delete Armor on Abandon"] = {
330300,
},
["[DNT] Ping - Thales"] = {
330302,
330310,
330311,
},
["Ajoelhar-se + Curvar-se"] = {
330303,
},
["Kael'thas Prison: Break Out [DNT]"] = {
330304,
330313,
},
["[DNT] Left Chain"] = {
330308,
},
["[DNT] Right Chain"] = {
330314,
},
["Terra Estilhaçada"] = {
330316,
330317,
330318,
330319,
},
["Rápido!"] = {
330320,
},
["Dispositivo Quântico Inescrutável"] = {
330363,
},
["Rajada Torrencial"] = {
330324,
},
["[DNT] Soul Siphon"] = {
330333,
346364,
346367,
346450,
355622,
},
["Entrar em Combate"] = {
330336,
},
["Area Smoke [DNT]"] = {
330339,
},
["[DNT] Torture Soul"] = {
330358,
},
["[DNT] Attack Soul"] = {
330362,
330365,
330369,
},
["Sentir Almas"] = {
330375,
},
["Cosmetic - Stealth ReadyCrossbow Breakable (Out of Combat)"] = {
330381,
},
["Clava do Guardião"] = {
330383,
346052,
381819,
},
["In Forbidden Library Area [DNT]"] = {
330384,
},
["Cinzas Cegantes"] = {
330402,
},
["[DNT] Ping - Abom"] = {
330413,
},
["Coleira Ripa-carne"] = {
330414,
},
["Teste de Voo"] = {
330431,
},
["Aprisionar Alma"] = {
352838,
358227,
},
["Dissolver Mão Principal"] = {
330439,
},
["Grito Silenciador"] = {
330440,
},
["[DNT] Maw Channel Omni"] = {
330444,
},
["Drain Nightseed (DNT)"] = {
330446,
},
["Garra Descomunal"] = {
330455,
},
["Rachadura no Chão Física"] = {
330459,
},
["Drust Magic Leak (DNT)"] = {
330465,
},
["Aura do Portão"] = {
330463,
},
["[DNT] Thales - Ping END"] = {
330464,
},
["\"Repulsão\" da Investida com Salto"] = {
330476,
},
["Área de Morte Instantânea"] = {
330489,
},
["Agarrão do Gárgula"] = {
330491,
},
["[DNT] Ping: \"Draw Out the Darkness\" Started"] = {
330503,
},
["Kali - Test Enchant Weapons"] = {
330504,
},
["Evocar Korayn"] = {
330505,
330506,
330979,
},
["Estilhaçamento"] = {
330508,
375922,
375928,
375931,
385000,
385006,
},
["Bichinho do Amor"] = {
330509,
},
["Resgatar Alma"] = {
331627,
341826,
342615,
363049,
363066,
},
["Acerto do Gancho de Ceifar"] = {
330516,
},
["Bound Soul: Venthyr [DNT]"] = {
330519,
344827,
},
["Harvesting Hook Visual"] = {
330520,
},
["Soul Ritual: Soul to Well (Kael'thas) [DNT]"] = {
330522,
},
["Couraça Blindada"] = {
330526,
357295,
},
["Disparar Cobertura do Projétil do Devorador"] = {
330527,
},
["Comer Venthyr"] = {
330528,
},
["Zagaia Kyriana"] = {
330529,
},
["Cancelar Evocação de Korayn"] = {
330531,
},
["Seta Serrilhada"] = {
330532,
},
["Conclusão da Missão Validada"] = {
330538,
},
["Pedra Nível 3"] = {
330541,
},
["[DNT] Anima Ward"] = {
330543,
},
["[DNT] Escaping Soul"] = {
330547,
},
["[DNT] Stun Thrall"] = {
330549,
},
["9.0 Carregar Maldraxxus Escudo Kyriano"] = {
330550,
},
["Mojo do Tecelão de Encantos"] = {
330551,
},
["Ouve Só!"] = {
330552,
330554,
},
["Estilhaço Gélido"] = {
330553,
},
["Soul Ritual: Manifestation to Soul (Kael'thas) [DNT]"] = {
330557,
},
["Koe"] = {
330564,
},
["Koa"] = {
330567,
},
["Transfusão Espinhal"] = {
330582,
330587,
},
["Fenda da Seta da Morte"] = {
330571,
347855,
},
["[DNT] Channel on Baine"] = {
330570,
},
["Seguido por Hípocos"] = {
330575,
},
["Hípocos"] = {
330576,
},
["Olhos Treinados"] = {
330577,
},
["Malabarista do Fogo"] = {
330579,
},
["Bloodbound [UNUSED]"] = {
330581,
},
["Holding Animacone, 1 (DNT)"] = {
330591,
},
["Ping - Kua and Kou"] = {
330585,
},
["Clamor Aleatório do Rio das Almas"] = {
330589,
},
["Mão da Destruição"] = {
330613,
330622,
330625,
330649,
337854,
337855,
361786,
361787,
361791,
},
["Sem Maca"] = {
330620,
},
["Trapped (DNT)"] = {
330623,
},
["Pré-lançamento Frontal de Erupção Torpe"] = {
330626,
},
["Evocar Gigante"] = {
330628,
330629,
330645,
},
["Dínamo de Gravidade"] = {
330630,
350234,
},
["Golpe do Caçador"] = {
330633,
330679,
330680,
330684,
345313,
435085,
435091,
},
["Pré-lançamento Traseiro em Ambas as Pontas"] = {
330637,
},
["Queijo Tentador"] = {
330638,
},
["Raízes Teleportadoras"] = {
330639,
330644,
},
["Convocação da Mágoa"] = {
330686,
330869,
330870,
330872,
344850,
},
["Cosmetic - Combat Wound Loop - Breakable"] = {
330651,
},
["Garrafa de Pinga"] = {
330652,
},
["Manto de Espinhos"] = {
330653,
},
["Escritos de Lycara"] = {
330657,
330658,
330661,
330662,
330663,
},
["Cosmetic - Hold Lantern - Breakable (Venthyr, Right Hand)"] = {
330660,
},
["Graveto de Lycara"] = {
330666,
330668,
},
["Cosmetic - Hold Lantern - (Venthyr, Right Hand)"] = {
330667,
},
["Espinheiro Curioso"] = {
330670,
},
["Detonador Remoto de Ovelha"] = {
330671,
330674,
},
["Dentes Tintos de Sangue"] = {
330672,
330673,
},
["Teleport (Exit Vehicle) [DNT]"] = {
330688,
},
["Disparar Cobertura de Projétil Venthyr"] = {
330690,
},
["Ride (Tauren) [DNT]"] = {
330691,
347764,
},
["Medo Crescente"] = {
330701,
330727,
},
["Ping Wracked Scout"] = {
330707,
},
["Largar Presa"] = {
330710,
330719,
330731,
330791,
331113,
331919,
},
["Guincho Estrepitoso"] = {
330711,
330712,
330713,
336005,
345936,
},
["Aprender Ilusão de Transmogrificação"] = {
330714,
},
["Cobertura de Comer Venthyr"] = {
330715,
},
["Roubar Lança"] = {
330717,
},
["9.0 Maw - Outdoor - Impossible Burden - Passenger - Aura"] = {
330728,
},
["Make Key Active [DNT]"] = {
330735,
},
["Runecarver Starting State (DNT)"] = {
330750,
},
["Drust Magic Dissipate (DNT)"] = {
330758,
330760,
},
["Summon Niya  (DNT)"] = {
330769,
},
["Summon Niya (DNT)"] = {
330771,
331841,
},
["Filactério do Lich"] = {
330952,
},
["Confusão Interior"] = {
330776,
330777,
330778,
330799,
},
["Golpes Aéreos"] = {
330795,
330808,
330811,
},
["[DNT] Mawsworn Lance Visual"] = {
330796,
},
["Cosmetic Channel Behavior"] = {
330797,
},
["[DNT] Kyrian Assault"] = {
330800,
334181,
335067,
},
["Kill Credit: Broken Mirror Restored"] = {
330809,
},
["Passo Fantasmal"] = {
330817,
},
["Teleporte: Câmara Esquecida"] = {
330818,
},
["Teleporte: Hospício Amortalhado"] = {
330819,
},
["Evocar Skoldus"] = {
330832,
},
["Evocar Entrada"] = {
330844,
},
["Aguardar"] = {
330845,
},
["Conduítes Sobrecarregados"] = {
330847,
},
["Passos Errados"] = {
347218,
347219,
},
["Congelamento Insidioso"] = {
330855,
330860,
},
["Truques da Caçada Selvagem"] = {
330856,
},
["Evocar Morcego Desgovernado"] = {
330857,
},
["Sair da Masmorra"] = {
330865,
330866,
345721,
345723,
},
["Transição F3 de Remornia"] = {
330881,
330882,
330885,
},
["[DNT] Sneaky"] = {
330883,
},
["Emersão de Ekforas"] = {
330886,
},
["[DNT] Ping - Mevix"] = {
330887,
},
["Evocar Imagem de Kaal"] = {
330892,
},
["Borrão Perfurante Falso"] = {
330893,
},
["Teleporte para o Topo"] = {
330902,
343197,
},
["Escaravelho Radilenha"] = {
330904,
},
["Theater of Pain - Teleporter to the Top Cosmetics"] = {
330908,
},
["Tragada das Chamas da Meia-noite"] = {
330915,
330916,
},
["Mandar Ordens de Abate a Voadores"] = {
330917,
},
["Evocar Brutamontes"] = {
330918,
},
["Máscara Enfurecida"] = {
342870,
342871,
},
["Estouro de Magia Corrompida"] = {
330922,
},
["Cosmetic - Explode, then Burn (4 seconds) (Small)"] = {
330925,
},
["[DNT] Cancel Kyrian Assault"] = {
330928,
},
["Fissura Gélida"] = {
330954,
},
["Passos Incríveis"] = {
330960,
},
["Tolos a Dançar"] = {
330964,
346826,
346827,
346830,
346846,
346856,
},
["Quadros do Castelão"] = {
330965,
346788,
346795,
346796,
},
["Pular do Pedestal"] = {
330974,
},
["Cogumelo Molenga"] = {
330975,
331028,
331029,
331030,
331031,
336328,
336332,
336334,
342083,
344442,
},
["Esporos Molengas"] = {
330976,
336326,
},
["Draining (DNT)"] = {
330977,
331053,
},
["Serviçais Dragadores"] = {
330978,
},
["Expurgar Orgulho"] = {
330980,
},
["Investida com Salto RP da Abominação Pequena do Teatro da Dor"] = {
330981,
},
["GGO - Test Spell - Dissolve"] = {
330985,
},
["Salvando"] = {
330987,
},
["Fase Lisa"] = {
330990,
},
["Temp Phase Aura"] = {
330991,
},
["Evocar Pretor Recuperado"] = {
330994,
330995,
},
["Summoned Salvaged Praetor - Abandon Vehicle"] = {
330996,
},
["Retornar ao Andar"] = {
331004,
},
["Manifestação do Pavor"] = {
331017,
331018,
331019,
1285840,
1285842,
1285844,
1285846,
1290316,
1308729,
},
["Lady Verva Venumbra"] = {
331022,
},
["Atrair Pecador"] = {
331023,
331391,
},
["Pretor Resgatado"] = {
331024,
331099,
},
["[DNT] Generic - Dark Kyrian Beam Channel Reverse on Stalkers"] = {
331027,
},
["Vehicle: Fake Treasure Chest [DNT]"] = {
331033,
},
["Missile: Summon Treasure Chest [DNT]"] = {
331037,
},
["Summon Treasure Chest [DNT]"] = {
331038,
},
["Anim Replacement - Walk over Run"] = {
331039,
},
["Read Floating Necromancy Book [DNT]"] = {
331040,
341438,
356368,
},
["Destruir Todos os Livros (JDA)"] = {
331041,
},
["Expressão de Sibilo"] = {
331043,
},
["Just Act Natural: Quest Abandon [DNT]"] = {
331049,
},
["Hide Missiles (DNT)"] = {
331050,
},
["Anima Dispersion (DNT)"] = {
331051,
},
["Mark of Humility: WMO Exit [DNT]"] = {
331055,
},
["You Go First: WMO Exit [DNT]"] = {
331056,
},
["Heart Destroy (DNT)"] = {
331057,
},
["Mark of Knowledge: WMO Exit [DNT]"] = {
331060,
},
["Cancel Personal Phase Trigger"] = {
331062,
},
["Plumagem Irruptiva"] = {
331066,
},
["[DNT] Ping - Sharrex and Malkrex"] = {
331100,
},
["Evocar Mestre de Espadas Mevix"] = {
331101,
},
["Evocar Secutor Mevix"] = {
331102,
},
["Soulfused Construct - Abandon Vehicle"] = {
331104,
},
["Constructo de Almas Fundidas"] = {
331105,
331106,
331107,
331208,
332280,
},
["Cobertura Pegajosa"] = {
331108,
331479,
446483,
452133,
1233890,
},
["Cancelar Teia-de-almas"] = {
331112,
},
["Essência de Ardena"] = {
331114,
331117,
331119,
331120,
341086,
341089,
341166,
},
["Cosmetic - Drink Breakable (Venthyr Chalice) VISUAL BROKEN DO NOT USE"] = {
331115,
},
["Hold Chalice(Simple) - Venthyr [DNT]"] = {
331116,
},
["Relatório do Monte Navalha"] = {
331118,
},
["Relatório da Barreira Dranosh'ar"] = {
331121,
},
["Manifestar Ira"] = {
331129,
331130,
331131,
},
["Truque do Cipó"] = {
331132,
331142,
331723,
},
["Modificador de Escala 180%"] = {
331136,
},
["Derrubada das Barreiras"] = {
331138,
334135,
},
["[DNT] Ping: Out of Formation"] = {
331141,
},
["Apply Personal Phase"] = {
331144,
},
["Matou um Coisa-ruim"] = {
331147,
},
["Tormento: Olho de Skoldus"] = {
331148,
331226,
331228,
331229,
},
["Tormento: Tropas Fraturadas"] = {
331149,
331175,
331176,
331219,
},
["Tormento: Sopro de Frigicordis"] = {
331151,
},
["Retribuição em Cascata"] = {
331152,
331157,
331234,
},
["Tormento: Ecos de Mort'regar"] = {
331153,
},
["Tormento: Poder dos Recônditos Superiores"] = {
331154,
},
["Poder Traumático"] = {
331160,
},
["Grande Punho Azul"] = {
331161,
331163,
},
["Cancel Boggart Aura"] = {
331164,
},
["Kill Credit: Collector Location"] = {
331167,
},
["Kill Credit: Old Gate Location"] = {
331168,
},
["Consumption Prefight Visual"] = {
331169,
},
["Relatório do Posto Remoto"] = {
331171,
},
["Falling FX"] = {
331178,
},
["Mira Perfurante"] = {
331183,
342707,
},
["Farpas Ósseas"] = {
331185,
},
["Ver Furtivos"] = {
331189,
424301,
},
["Glamour"] = {
331191,
333755,
439153,
},
["Rato Amedrontado"] = {
331194,
331195,
331196,
},
["Brasas da Forja da Alma"] = {
331197,
},
["|CFF34ccebBagunçada|R"] = {
331198,
332259,
},
["|CFF34ccebLimpa|R"] = {
331199,
332260,
},
["|CFFdb453dSegura|R"] = {
331200,
332261,
},
["|CFFdb453dPerigosa|R"] = {
331201,
332262,
},
["|CFF1b8729Humilde|R"] = {
331202,
332263,
},
["|CFF1b8729Pomposa|R"] = {
331203,
332264,
},
["|CFFfbdd52Relaxante|R"] = {
331204,
332266,
},
["|CFFfbdd52Empolgante|R"] = {
331205,
332267,
},
["|CFFfb95ffCasual|R"] = {
331206,
332268,
},
["|CFFfb95ffFormal|R"] = {
331207,
332269,
},
["Investida Imprudente"] = {
331212,
339067,
339068,
339069,
1217300,
1217301,
1217302,
},
["Busca"] = {
331218,
331220,
340626,
359845,
359881,
359882,
359883,
370300,
},
["Ajustar Estado do Mundo: Temporizador (JDA)"] = {
331221,
},
["Sepultado"] = {
331225,
395798,
},
["Determinação Demoníaca"] = {
331227,
},
["[DNT] Kyrian AoE Heal"] = {
331231,
352521,
},
["[DNT] Generic - Flying Kyrian Channel Omni (Maw)"] = {
331233,
},
["Defeito..."] = {
331239,
331244,
331247,
331326,
469575,
},
["Conexão Profunda"] = {
342079,
},
["Seletor de Feitiço dos Ecos da Chacina"] = {
331252,
},
["Perspectiva de Kleia"] = {
331259,
},
["[DNT] Spell Override"] = {
331260,
},
["First Totem Conversation"] = {
331261,
},
["Second Totem Conversation"] = {
331262,
},
["Third Totem Conversation"] = {
331264,
},
["Fourth Totem Conversation"] = {
331265,
},
["Sinalizador de Ânima"] = {
331266,
},
["[DNT] Phase Shift Aura"] = {
331267,
},
["Final de Nathanos"] = {
331268,
},
["Kill Credit: Redelav Location"] = {
331272,
},
["Kill Credit: Chalice Location"] = {
331273,
},
["Guarda Inquebrantável"] = {
331275,
},
["Jump Back Point 01"] = {
331276,
},
["Jump Back Point 02"] = {
331277,
},
["Test Script (DNT)"] = {
331280,
331327,
426143,
},
["Estouro de Piche"] = {
331287,
},
["Extração do Poço das Almas"] = {
331291,
},
["Ping Fae Rider"] = {
331294,
},
["Pena Perjura"] = {
331296,
331297,
},
["Marrão Estígio"] = {
331312,
},
["[DNT] tjs test"] = {
331313,
},
["Impacto Destrutivo"] = {
331314,
332969,
},
["Korayn na Atividade"] = {
331317,
},
["Cancelar Korayn na Atividade"] = {
331318,
},
["Oribos - Portal Between Floors - Bastion - TEMP"] = {
331324,
},
["Oribos - Portal Between Floors - Revendreth - TEMP"] = {
331329,
},
["Oribos - Portal Between Floors - Ardenweald - TEMP"] = {
331331,
},
["Oribos - Portal Between Floors - Maldraxxus - TEMP"] = {
331335,
},
["Comida Petrificada de Ajudante"] = {
331338,
331339,
331350,
},
["Meneio Pestífero"] = {
331340,
},
["Almas Abundantes"] = {
331345,
},
["Frenesi Irrefreável"] = {
331347,
},
["Credit: Deliver Message"] = {
331364,
},
["Signo de Skoldus"] = {
331367,
331368,
},
["Pinhão de Aço d'Alma"] = {
331370,
331430,
},
["Espírito Revitalizante"] = {
331375,
},
["Kyrestia, a Primogênita"] = {
331378,
},
["Nível de Limpeza"] = {
331380,
336477,
},
["Nível de Perigo"] = {
331382,
},
["Nível de Pompa"] = {
331383,
},
["Nível de Empolgação"] = {
331384,
},
["Nível de Formalidade"] = {
331385,
336486,
},
["Poder de Monge"] = {
331386,
},
["Penas das Cem Revoadas"] = {
331390,
},
["[DNT] Scene: Sylvanas and Anduin"] = {
331392,
331393,
},
["Manto Evasivo"] = {
331401,
},
["Tutuzinho"] = {
331403,
331437,
},
["Disfarce de Constructo"] = {
331404,
},
["[DNT] Ping Aspirant"] = {
337454,
},
["[DNT] Ice Figure"] = {
331406,
331436,
331659,
},
["Teste de Jogador de Sangue e Glória"] = {
331408,
},
["Air Phase"] = {
331409,
},
["Carne Cosmética"] = {
331411,
},
["Compaixão, a Lâmina da Humildade"] = {
331413,
331423,
331707,
334831,
},
["Bomba de Constructo"] = {
331414,
339009,
},
["Credit: Final RP"] = {
331417,
},
["Monitor de Área Segura"] = {
331425,
},
["Técnica do Tigre Veloz"] = {
331426,
},
["Broto Saltitante"] = {
331428,
333748,
},
["Chutar Tutuzinho"] = {
331429,
331435,
},
["Golpes do Tigre Impetuosos"] = {
331431,
},
["Ataduras de Perna Fortificadas"] = {
331439,
},
["[DNT] Ping: Despawn Scene Actors"] = {
331441,
},
["Dinastia Celestial"] = {
331442,
331446,
442818,
442850,
},
["Initial Maze Hint Conversation"] = {
331443,
},
["Chamar Tutuzinho"] = {
331444,
},
["Lâmina Rúnica Chamejante"] = {
331445,
331795,
},
["Propensão Demoníaca"] = {
331447,
},
["Reivindicar Runa"] = {
331450,
331567,
},
["Standing Stone Hint Conversation"] = {
331452,
},
["Maze Door Hint Conversation"] = {
331453,
},
["Maze Mistake Hint Conversation"] = {
331454,
},
["Espelho Amplificador"] = {
331455,
331461,
},
["Destruir Recipiente de Ânima"] = {
331456,
},
["Período de Passo de Dança"] = {
331458,
343903,
},
["Cristal Embaçado"] = {
331463,
331464,
},
["Maze Mistake Taunt Conversation 1"] = {
331469,
},
["Maze Mistake Taunt Conversation 2"] = {
331470,
},
["Maze Mistake Taunt Conversation 3"] = {
331471,
},
["Maze Correct Answer Conversation 1"] = {
331473,
},
["Maze Correct Answer Conversation 2"] = {
331474,
},
["Maze Correct Answer Conversation 3"] = {
331475,
},
["Saco de Olhos de Rato-da-gorja"] = {
331476,
331477,
},
["Hálito Duvidoso"] = {
331478,
},
["Disfarce Chique"] = {
331480,
331683,
},
["Nuvem Infectada"] = {
331483,
331502,
},
["Move Guests [DNT]"] = {
331486,
331487,
331488,
331489,
331490,
331491,
331662,
},
["Calada da Noite"] = {
331492,
331493,
331497,
},
["Investida Valorosa"] = {
331494,
331495,
331496,
},
["Signo da Clareza"] = {
331499,
331500,
331501,
331553,
},
["Devos"] = {
331505,
},
["Técnica dos 36 Pontos de Pressão"] = {
331511,
},
["Botinas de Treino Pesado"] = {
331512,
387638,
392982,
},
["Pedra-pivô Acrobática"] = {
331514,
},
["O Chamado dos Cavaleiros"] = {
331519,
},
["[DNT] Event: Sylvanas/Jailer"] = {
331522,
},
["Dose Corrosiva"] = {
331528,
},
["Chute Merecido"] = {
331529,
},
["Como um Sapo"] = {
445769,
},
["Lata Sobrecarregada"] = {
331538,
331540,
331541,
331544,
},
["[DNT] Rage Gain"] = {
331542,
353705,
359025,
},
["Chave da Jaula"] = {
331545,
},
["Cage Opened [DNT]"] = {
331546,
},
["Constructo de Ânima"] = {
331549,
},
["[DNT] Channel on Collector"] = {
331568,
},
["[DNT] Event: Heroes"] = {
331570,
},
["Mist Caller Defeat Conversation"] = {
331572,
},
["Culpa Desmedida"] = {
331573,
},
["Dispersar Brumas"] = {
331574,
331578,
},
["Mestres do Passinho"] = {
331577,
346035,
},
["Amizades subterrâneas"] = {
331579,
},
["Apuros Familiares"] = {
331582,
},
["Duelista Inabalável"] = {
382904,
384305,
},
["Concentrar Ânima"] = {
331844,
331870,
331872,
331873,
332834,
332846,
332848,
332941,
332942,
332943,
339522,
343749,
343750,
343751,
344366,
},
["Caçador de Emoções"] = {
377964,
456087,
},
["[DNT] Event: Souls"] = {
331587,
},
["Pisotear Larva"] = {
331594,
},
["Final Closing RP Conversation"] = {
331599,
},
["Intro Tredova Conversation"] = {
331600,
},
["Squish Aura"] = {
331601,
},
["Estandarte Opressor"] = {
331603,
331606,
331613,
331618,
},
["[DNT] Purge Pride"] = {
331608,
},
["Filtro da Forjalita"] = {
333882,
333940,
},
["Ferrolho de Aço d'Alma"] = {
332542,
},
["Método de Acerto"] = {
331620,
331622,
383696,
},
["Larvas Ardentes"] = {
331629,
331631,
331632,
},
["Recital Sombrio"] = {
331634,
331636,
331637,
331639,
334741,
334742,
334824,
},
["Comentário"] = {
331640,
},
["Mapa de Constelações"] = {
331641,
},
["Cerveja Tocada pela Morte"] = {
331647,
331649,
},
["Rolamentos Fluentes de Chi"] = {
331650,
331652,
347703,
},
["Amostras Amplificadas"] = {
331654,
},
["Toque de Elegância"] = {
331655,
},
["Carregar Cesta (Drusto) Ajoelhando-se"] = {
331658,
},
["Karma Ruim"] = {
331660,
},
["Conhecimento Roubado"] = {
331661,
331666,
331678,
364900,
},
["Tigres Ondulantes"] = {
331663,
331665,
},
["Estatuetas de Tigre e Garça"] = {
331667,
346004,
},
["Estilo do Tigre"] = {
331672,
},
["Estilo da Garça"] = {
331673,
446260,
446264,
},
["Reagrupar Reforços"] = {
331675,
331701,
},
["Guilhotina Voadora Mortal"] = {
331679,
394923,
},
["Enchant Visual - Test - GGO"] = {
331680,
},
["Eliminar Perjuros Restantes"] = {
331685,
},
["Manter: Penaleve"] = {
331686,
},
["Evocar: Penaleve"] = {
331687,
},
["Area Trigger Test"] = {
331691,
},
["[DNT] Summon Draven Lift"] = {
331700,
},
["Carta Escarlate"] = {
331702,
331704,
331705,
331706,
},
["[DNT] Trigger Draven"] = {
331703,
},
["[DNT] Summon Life Burden"] = {
331709,
},
["Summon Niya  + Vehicle (DNT)"] = {
331710,
},
["Summon Cradle (DNT)"] = {
331711,
},
["[DNT] Channel Start Conversation + Cooldown Aura"] = {
331712,
},
["[DNT] Charge Blade"] = {
331713,
331716,
331744,
331746,
},
["Ping Featherlight [DNT]"] = {
331714,
},
["Cancelar Manter Penaleve"] = {
331715,
},
["Inevitável (Reiniciar Provocar)"] = {
331722,
},
["Plumagem Resiliente"] = {
338019,
},
["Catacomb Dungeon - General Draven Comments on Boss 01 Death"] = {
331727,
},
["PvP Mechanic Pet Saver Aura"] = {
331728,
},
["Summon Spriggan (DNT)"] = {
331729,
331733,
331734,
331750,
331751,
331752,
331753,
},
["Atirar no Traidor"] = {
331730,
},
["Kill Credit: Sinstone Fragment"] = {
331731,
},
["Check Player Distance (DNT)"] = {
331735,
331755,
331757,
331758,
331761,
},
["A Grande Revelação"] = {
331737,
},
["Catacomb Dungeon - General Draven Orders Z'rali Pickup, Kaal interjects"] = {
331738,
},
["Alvoroço Triturante"] = {
331743,
331745,
},
["Kill Credit: Catalyst Chosen"] = {
331756,
},
["[DNT] Transform + Override Name"] = {
331759,
},
["Oferenda de Puriana"] = {
331760,
},
["Escudo Necrótico"] = {
331762,
339291,
1280264,
},
["Grilhões do Carcereiro"] = {
331763,
},
["Return Tea Set [DNT]"] = {
331764,
},
["[DNT] Summon Burdens Periodic"] = {
331768,
},
["Criar Chave"] = {
331769,
341952,
},
["Desviador de Ânima - Sinalização de Missão"] = {
331770,
331771,
},
["Diverter Weather Aura - Bastion - 1"] = {
331772,
},
["Diverter Weather Aura - Ardenweald  - 1"] = {
331773,
},
["Montar Pretor Esquerdo"] = {
331774,
},
["Montar Pretor Direito"] = {
331775,
},
["Jogador Chega no Chefe"] = {
331777,
},
["Ataque Condolente"] = {
331778,
331779,
},
["Montar Esfolasa"] = {
331780,
},
["Convocação da Perda"] = {
331782,
331787,
331788,
331790,
},
["Destrancar Porta"] = {
331794,
331798,
},
["Ímpeto do Carrasco"] = {
331796,
331799,
331802,
},
["Convocação da Dor"] = {
331803,
331806,
331808,
331810,
},
["Massacre Divino"] = {
331815,
},
["Credit - Matyas Journal Found Credit  [DNT]"] = {
331821,
},
["Tempesgema Rodopiante"] = {
331823,
331825,
},
["Katamawri"] = {
331826,
331828,
331829,
},
["Perseguir Draven"] = {
331827,
},
["Voadora na Fuça"] = {
331830,
331831,
},
["Equilíbrio do Boi"] = {
331834,
331835,
},
["Carregando um Esporo"] = {
331837,
},
["Atirar Esporo"] = {
331838,
},
["Soltar Cesta"] = {
331839,
},
["Jogar Veneno"] = {
331842,
},
["4U-4U"] = {
331846,
331847,
},
["Ping 10 (DNT)"] = {
331848,
},
["Fúria de Lâminas"] = {
331850,
},
["Canção Reconfortante"] = {
331852,
331904,
331905,
345812,
346013,
},
["Conflagração Craniana"] = {
331865,
},
["Amplidão Horrenda"] = {
331895,
},
["Perfuratriz"] = {
331907,
},
["[DNT] Outside Gate"] = {
331908,
},
["[DNT] Inside Gate"] = {
331912,
},
["[DNT] Trigger Conversation: Speak to Kleia 02"] = {
331914,
},
["[DNT] Trigger Conversation: Speak to Kleia 03"] = {
331915,
},
["Gancho da Morte"] = {
331916,
331917,
350557,
},
["Tomo de Esgrima"] = {
331921,
},
["Golpe"] = {
331923,
337200,
339912,
358255,
385655,
389269,
404921,
432598,
447937,
448015,
448042,
1217597,
1240680,
1257611,
1291241,
1291242,
1291273,
1293159,
1293160,
1293161,
},
["Ajustar Estado do Mundo: Pontuação Extra (JDA)"] = {
331924,
},
["Kill Credit: Might"] = {
331928,
},
["Kill Credit: Renewal"] = {
331929,
},
["Kill Credit: Power"] = {
331930,
},
["Supercepa"] = {
331931,
390283,
1282554,
},
["Amálgama de Pecado"] = {
331936,
331946,
331947,
331951,
331952,
331953,
331954,
331955,
331956,
331957,
331958,
332094,
332095,
332096,
332097,
332098,
332099,
332100,
332101,
332102,
332112,
332113,
332114,
332115,
332116,
332117,
332118,
332119,
332120,
332123,
},
["Ambição Pairadora"] = {
331960,
332265,
},
["Ira de Aliothe"] = {
331961,
331964,
},
["Desejo"] = {
331972,
437124,
437153,
},
["Bonus Happiness: +10 [DNT]"] = {
331979,
},
["Theater of Pain Dungeon Intro Conversation"] = {
331981,
},
["Ferimento Debilitante"] = {
331982,
},
["Ping 20 (DNT)"] = {
331983,
},
["Cospebile"] = {
331984,
331995,
},
["Correntes da Supressão"] = {
331986,
339274,
339288,
339289,
339305,
339306,
339307,
},
["[DNT] Ping Kleia 01"] = {
331987,
},
["[INTERNAL, DNT] Rage Full"] = {
331988,
},
["Theater of Pain Arena Boss Defeated Conversation"] = {
331990,
},
["[INTERNAL, DNT] Rage Empty"] = {
331991,
},
["Bombardeio Concentrado"] = {
331992,
332150,
340051,
},
["Espólios"] = {
331994,
},
["Theater of Pain Wing Boss Defeated Conversation 01"] = {
332000,
},
["Mistura Monstruosa"] = {
332001,
332004,
},
["Devorar Fantom"] = {
333527,
},
["Theater of Pain Wing Boss Defeated Conversation 02"] = {
332003,
},
["[DNT] Validated Accept Conversation"] = {
332005,
},
["Theater of Pain Wing Boss Defeated Conversation 03"] = {
332080,
},
["Bile Dissolvente"] = {
332082,
},
["Horrorscape - TESTING"] = {
332131,
},
["Theater of Pain Warlord Boss Approach Conversation"] = {
332135,
},
["Theater of Pain Abom Boss Approach Conversation"] = {
332141,
},
["First Soulweb Conversation"] = {
332144,
},
["Second Soulweb Conversation"] = {
332146,
},
["Third Soulweb Conversation"] = {
332147,
},
["Play Sequenced Conversation"] = {
332148,
335811,
},
["Início do Confronto"] = {
332151,
},
["Falha no Confronto"] = {
332152,
},
["Theater of Pain Lich Boss Approach Conversation"] = {
332154,
},
["Giros Adicionais"] = {
332158,
},
["Fome de Fantom"] = {
332159,
},
["[DNT] Horse FX"] = {
332161,
},
["Pedra da Fome"] = {
332163,
},
["[DNT] Platform Pet Saver"] = {
332166,
},
["Catalisador de Ânima"] = {
332173,
332174,
},
["Mordretha Cosmetic Spawn"] = {
332175,
},
["Credit: Speak with Korenth + Dance [DNT]"] = {
332176,
},
["[DNT] Death Plane P1"] = {
332178,
399503,
399506,
399508,
440442,
463732,
},
["Arremesso com Investida"] = {
332180,
332254,
332293,
332399,
332442,
},
["Devoração em Massa"] = {
332273,
},
["[DNT] Necro Zone End Ping"] = {
332182,
},
["Colapso Estrutural"] = {
332184,
332810,
332811,
332812,
332814,
332815,
332817,
},
["Adaga Tinta de Sangue"] = {
332185,
332192,
},
["Bolsa Coaxante"] = {
332186,
332611,
},
["Morte do Jogador"] = {
332187,
332188,
332189,
332193,
},
["Theater of Pain Mordretha RP Conversation"] = {
332195,
},
["Fundação em Colapso"] = {
332197,
332241,
},
["Medrormônios"] = {
332199,
},
["Cristal de Deslocamento Perpétuo"] = {
332200,
},
["Estilhaço Fumegante de Teleporte"] = {
332201,
332205,
348403,
},
["Modretha Cosmetic Spawn"] = {
332202,
332203,
},
["Música e Dança"] = {
332204,
},
["Ampola de Sangue Maculado"] = {
332206,
},
["Cancel All Conversations"] = {
332208,
347754,
},
["Ring Visual"] = {
332209,
345617,
389796,
},
["Guinchador-do-vale Ciscador"] = {
332210,
},
["Emissor Oculto"] = {
332212,
},
["Ring Credit"] = {
332215,
345618,
},
["Estridor-do-vale Ciscador"] = {
332218,
},
["Cancel: Bird vehicle [DNT]"] = {
332222,
},
["Play Conversation"] = {
332225,
341653,
341654,
341655,
342178,
342450,
342451,
342452,
342515,
343631,
343735,
343736,
343921,
344681,
345166,
345173,
345751,
352734,
353141,
353285,
353939,
353940,
356905,
356907,
356961,
358851,
},
["Limpar Z'rali"] = {
332226,
},
["[DNT] Ping Mevix"] = {
332227,
},
["Name Override"] = {
332229,
},
["Pós-teleporte de Estripança"] = {
332230,
},
["Ofensiva Aérea"] = {
332231,
332233,
332237,
332238,
332249,
332279,
460063,
460065,
},
["Evocar Silvar"] = {
332240,
335579,
},
["[DNT] Kel'Thuzad Kyrian Ping"] = {
332258,
},
["Gatilho de Salto"] = {
332270,
},
["Desaparecimento (com Atraso)"] = {
332271,
},
["Avaliar Fraqueza"] = {
332272,
},
["Teleporte para a Gorja"] = {
332274,
},
["|CFFfbdd52Felicidade Extra|R"] = {
332276,
},
["|CFF34ccebBônus de Tempo|R"] = {
332277,
},
["Teia da Ninhada"] = {
332282,
},
["[DNT] Ping - THales"] = {
332283,
},
["[DNT] Maw Portal"] = {
332284,
},
["Fallen Tree - Heart - Personal Phase"] = {
332287,
},
["[DNT] Maw Effect"] = {
332290,
},
["Fome Crescente"] = {
1229674,
},
["Fallen Tree - Heart - Normal Phase"] = {
332298,
},
["Fallen Tree - Heart - Phase Aura"] = {
332302,
},
["Cancel Fallen Tree - Heart - Phase Aura"] = {
332303,
},
["Planador Navestruz"] = {
342503,
},
["Bênção do Cavaleiro do Sol"] = {
332309,
},
["Proximidade Escaldante"] = {
341599,
},
["[DNT] Scouting Marker"] = {
332312,
},
["Assassinos da Ninhada"] = {
332313,
333439,
333440,
333441,
},
["Pisada Destrutiva"] = {
332318,
332358,
332845,
347761,
},
["Colheita dos Ossos"] = {
332337,
332346,
},
["Crédito de Abate: Barreira"] = {
332322,
},
["Param de Luz Intermediário (Oribos para Bastião)"] = {
332323,
},
["Ver Tormento de Thrall"] = {
332324,
},
["Pingar Silvar"] = {
332325,
},
["Sacrifício Devotado"] = {
332329,
332699,
},
["Ciscar"] = {
332338,
},
["Ciscada"] = {
332339,
},
["Canto de Acasalamento"] = {
332341,
},
["[DNT] Speed Boost"] = {
332342,
1217502,
1241902,
1241903,
},
["A Caçada Selvagem"] = {
332344,
332345,
},
["Stabbed (DNT)"] = {
332347,
},
["Efeito da Evasão"] = {
332352,
},
["Valeshrieker 10% credit [DNT]"] = {
332353,
},
["C03: Não Requer Teleportador Marcador de PDI"] = {
332355,
},
["Valeshrieker 20% credit [DNT]"] = {
332356,
},
["Abandon Quest [DNT]"] = {
332359,
344094,
383030,
429497,
450010,
459172,
1219221,
},
["Boss Emote: Twig Snap! [DNT]"] = {
332363,
},
["Bird Tells player to cancel bird vehicle [DNT]"] = {
332364,
},
["Dragão de Gelo Fantasmagórico"] = {
332367,
},
["Efeito de Tela da Floresta Enevoada"] = {
332368,
},
["Mira da Furtividade"] = {
332369,
},
["Dano da Furtividade"] = {
332370,
},
["Detectar Ânima"] = {
346205,
},
["Repulsão para Fora dos Limites da Arena"] = {
332378,
345665,
},
["Chamado de Habilidade: Cria Maligna"] = {
332380,
332381,
332382,
},
["Chamado de Habilidade: Colisão Pestilenta"] = {
332384,
332385,
332386,
},
["Chamado de Habilidade: Arremetida Visguenta"] = {
332389,
332391,
332395,
},
["Orbe de Ânima"] = {
332390,
332393,
332402,
338938,
338952,
342651,
},
["Teia Mortuária"] = {
332397,
},
["Manopla Despedaçada"] = {
332398,
},
["Vestígio de Esperança"] = {
332401,
},
["Contas de Oração Profanadas"] = {
332407,
},
["Medalhão Alado"] = {
332409,
},
["Introdução da Repulsão para Fora dos Limites da Passagem"] = {
332411,
},
["[DNT] Sundancer Interact Cover"] = {
332418,
},
["[DNT] Ping Sundancer: One Aura"] = {
332419,
},
["[DNT] Ping Sundancer: Both Auras"] = {
332420,
},
["[DNT] Ping Sundancer: No Auras"] = {
332421,
},
["Troca Zelosa"] = {
332427,
},
["Param de Luz Intermediário (Bastião para Oribos)"] = {
332438,
},
["Fundação Abalada"] = {
332443,
332444,
345987,
345988,
},
["Param de Luz Intermediário (Oribos para Revendreth)"] = {
332445,
},
["Param de Luz Intermediário (Revendreth para Oribos)"] = {
332447,
},
["Grab Ara'lon (DNT)"] = {
332454,
},
["Enraivecedora"] = {
332459,
354077,
354083,
354085,
354086,
},
["Eco de Dresaelus"] = {
332461,
348957,
},
["Talhos Amplos"] = {
332473,
332499,
332503,
332752,
332768,
332771,
},
["Pingar Theotar"] = {
332476,
},
["Quicada na Nuvem"] = {
332481,
338298,
},
["Horn Fall (DNT)"] = {
332485,
332488,
},
["Hold the Horn (DNT)"] = {
332491,
},
["Chamado da Caçada Selvagem"] = {
332492,
337361,
345119,
347742,
},
["Holding Chalices [DNT]"] = {
332493,
},
["Fome de Ânima"] = {
332497,
},
["Consumir Ânima"] = {
332498,
},
["Barbatanada"] = {
332500,
},
["Desmaiado"] = {
332501,
},
["Morfado"] = {
332508,
},
["[DNT] Soothe Spell Override"] = {
332511,
},
["[DNT] Success State Aura"] = {
332515,
},
["Prado da Morte"] = {
332517,
332523,
335180,
},
["[DNT] Push Mount to Taplist"] = {
332518,
},
["Grande Quicada na Nuvem"] = {
332522,
338301,
},
["Coletar Artefatos"] = {
332524,
},
["Maintain: Featherlight [DNT]"] = {
332527,
},
["Summon: Featherlight [DNT]"] = {
332528,
},
["Cancel: Featherlight [DNT]"] = {
332529,
},
["Sapo de Bolsa"] = {
332530,
},
["Fortitude Irrestrita"] = {
332532,
},
["Turíbulo Forjado em Almas"] = {
332534,
332536,
},
["Rédeas Tocadas na Alma"] = {
332539,
},
["Édito da Ordem Antigo"] = {
332540,
},
["Essência Radiante"] = {
332541,
},
["Poça Entrópica"] = {
332543,
350242,
},
["Anel do Alívio"] = {
332545,
},
["Animar Armamentos"] = {
332546,
332547,
},
["Mecânica JxJ - Expressão do Chefe"] = {
332549,
},
["Hurl Spear 01 (DNT)"] = {
332553,
332554,
},
["Ping Sylvar"] = {
332555,
},
["Desmontar e Atualizar Interações"] = {
332556,
},
["Patrol [DNT]"] = {
332564,
},
["Lança Cravadora"] = {
332568,
332569,
},
["Vestes de Lich"] = {
332573,
},
["Peitoral Alterado"] = {
332575,
},
["Suco Alargador de Ossos"] = {
332578,
332580,
},
["Mark of Humiliity / Knowledge: Quest Accept Conversation"] = {
332583,
},
["Lâmina Inextinguível"] = {
332584,
},
["Credit: Talk to Te'zan [DNT]"] = {
332586,
},
["Teoria da Justiça"] = {
332592,
},
["[DNT] Kill Them All Ping"] = {
332593,
},
["Metamorfose de Mariposa-de-ardena"] = {
332595,
332596,
},
["Sinstone Stories [DNT]"] = {
332597,
},
["Brisa Rejuvenescedora"] = {
332599,
},
["Exterminador"] = {
332603,
},
["Credit Trigger Visual"] = {
332604,
},
["Percepção Penetrante"] = {
332610,
},
["Surto de Pestilência"] = {
332615,
},
["Dor Estilhaçante"] = {
332619,
332620,
332621,
333223,
339148,
},
["Preço Mortal"] = {
332627,
},
["Caçada Espreitadora"] = {
332628,
},
["Golpe Fatal com Uma Mão"] = {
332631,
},
["Elevator Hook Visual"] = {
332632,
},
["Pilotar Gancho de Carne - Salvador do Ajudante"] = {
332633,
},
["Pilotar Gancho de Carne"] = {
332634,
},
["Abandonar Gancho de Carne"] = {
332637,
},
["Abandonar Gancho de Carne - Investida com Salto"] = {
332638,
},
["Luz de Gancho de Carne"] = {
332641,
},
["Pó Onírico"] = {
425311,
},
["Tentação em Massa"] = {
337587,
},
["Glide Home Trigger Visual"] = {
332644,
},
["Remover Alvo de Impacto Incandescente"] = {
332663,
},
["Abandonar Gancho de Carne - Cancelar Salvador do Ajudante"] = {
332667,
},
["Combate Glorioso"] = {
332670,
},
["Ping Storage Warden"] = {
332677,
},
["Aproximação do Chefe"] = {
332680,
},
["Cosmetic Draw Back In"] = {
332681,
},
["Impacto Estilhaçante"] = {
332683,
332963,
332989,
359856,
359869,
364138,
},
["Pestífero"] = {
332685,
332688,
352135,
352136,
390175,
390178,
},
["Fardo de Penitência"] = {
332686,
},
["Venda do Companheiro Morto"] = {
332691,
},
["Trap Armed [DNT]"] = {
332702,
},
["Rune Trap [DNT]"] = {
332704,
332709,
332711,
339383,
339384,
},
["[DNT] Absorb Power"] = {
332713,
332730,
},
["Força de Movimento"] = {
332716,
},
["Talho Perjuro"] = {
332717,
},
["Slime Visual"] = {
332718,
},
["Credit: Talk to Moonberry [DNT]"] = {
332719,
333043,
},
["Impacto Maléfico"] = {
332745,
332750,
416341,
},
["Top Barrier Visual"] = {
332721,
345060,
},
["Bateu na Barreira"] = {
332722,
},
["Bottom Barrier Visual"] = {
332726,
345061,
354135,
},
["Evocando Demônios"] = {
332732,
},
["Lente de Noctilatrus"] = {
332739,
},
["Abom Trash Missile Gauntlet Target Aura"] = {
332743,
},
["Infecção!"] = {
332748,
344401,
},
["Interact (Summon Wicklick) [DNT]"] = {
332751,
},
["Kaal Stone Phase End Conversation"] = {
332757,
},
["Reverse Cast Ride: Waiter [DNT]"] = {
332759,
},
["Cosmetic Can't Heal Kael'thas Shader"] = {
332760,
},
["Impacto Dizimador"] = {
332761,
332763,
332774,
},
["Talismã Cinzelado de Caos"] = {
332762,
332764,
},
["Limpeza Poderosa"] = {
342989,
342990,
343578,
},
["Sombra Engarrafada"] = {
332775,
332784,
},
["Teleport Cheat (DNT)"] = {
332779,
337452,
},
["Teleporte Inicial"] = {
332780,
332781,
},
["[DNT] Event Incrementer"] = {
332782,
332822,
},
["Servir Bolo"] = {
332783,
},
["Prova de Pureza"] = {
332785,
},
["Trigger NPCs (DNT)"] = {
332786,
},
["Investida de Mira Certeira"] = {
332788,
},
["Com Sede"] = {
332789,
441408,
1287967,
},
["Holding Bastion Bottle [DNT]"] = {
332791,
},
["Finesse Fatal"] = {
332793,
332795,
332796,
},
["Sinalizador de Sangue"] = {
332799,
332802,
},
["Visor de Pendraco"] = {
332800,
332801,
},
["Martelete do Verdadeiro Julgamento"] = {
332803,
},
["Julgado: Indigno"] = {
332804,
},
["Julgado: Digno"] = {
332805,
},
["Distintivo do Paragão Louco"] = {
332806,
},
["Pluma de Frigicordis"] = {
332807,
},
["Égide Estilhaçada do Pendraco"] = {
332808,
},
["Escort (DNT)"] = {
332809,
333329,
},
["[DNT] Visual State"] = {
332816,
},
["Servir Bebidas"] = {
332818,
345368,
345370,
},
["Theater of Pain End of Dungeon RP Conversation"] = {
332819,
},
["Sai da Frente!"] = {
332820,
},
["Entrega urgente"] = {
332821,
},
["Absorvendo Impurezas"] = {
332824,
},
["Rejuvenescimento da Caçada Selvagem"] = {
332825,
},
["Golpes Inclementes"] = {
332833,
332835,
},
["Conversation: Stew [DNT]"] = {
332837,
},
["Interrogating [DNT]"] = {
332840,
},
["Conversation: Boxty [DNT]"] = {
332843,
},
["Reflexão: Assolar"] = {
332849,
333210,
},
["Ressoar"] = {
332851,
332852,
333335,
333336,
342506,
342511,
342514,
343574,
343575,
344407,
},
["Evocar Nacos Viscosos"] = {
332854,
332858,
339212,
339220,
},
["Na Arena do Estripança"] = {
332859,
},
["Proteção de Noctilatrus"] = {
332861,
},
["Ceifado"] = {
332867,
343187,
},
["Fenda do Alçapão"] = {
332868,
332875,
332878,
332893,
},
["Artefato Brilhante"] = {
332874,
},
["Algibeira de Pó d'Alma"] = {
332880,
},
["Stage 2 [DNT]"] = {
332881,
},
["Remover Alvo de Castigo Maior"] = {
332885,
},
["Credit: Talk to Moonberry again after RTC [DNT]"] = {
332886,
},
["Montículo de Cinzas Fumegante"] = {
332887,
332896,
},
["Receptáculo de Alma Esgotado"] = {
332897,
},
["Espelho"] = {
332898,
420179,
},
["Close [DNT]"] = {
332901,
},
["Ping - Stage 1 [DNT]"] = {
332906,
},
["Raizame Fenecido"] = {
332907,
},
["PH Devourer Mite (Green)"] = {
332908,
},
["Conversation: Draven Approaches"] = {
332914,
},
["Conversing [DNT]"] = {
332916,
},
["Atiçador Tinto de Sangue"] = {
332924,
},
["Sifonar Tempestade"] = {
332934,
384267,
},
["Doing Ritual (DNT)"] = {
332933,
},
["Center Barrier Visual"] = {
332935,
},
["Victory Trigger Visual"] = {
332938,
},
["Marca da Conquistabefe"] = {
332939,
332940,
},
["Concluir Teleporte"] = {
332945,
},
["Broche de Pendraco"] = {
332947,
332948,
},
["Mordida do Queixo de Tutano"] = {
332955,
},
["Fulminador Corporal"] = {
332958,
},
["Glow (DNT)"] = {
332959,
332994,
},
["Disparo Corporal"] = {
332960,
332983,
},
["Cavalgantes, Atacar!"] = {
332962,
332971,
332972,
},
["[DNT] Despawn Boss Memory"] = {
332964,
},
["Fragmentos Estilhaçantes"] = {
332965,
},
["Fenda do Alçapão - Sem Ação"] = {
332970,
},
["Ping Ara'lon"] = {
332973,
},
["Matou um Drusto"] = {
332974,
},
["[DNT] Marileth Flashback RP"] = {
332975,
},
["[DNT] Miso Flashback RP"] = {
332976,
},
["[DNT] Set World State: Boss 1"] = {
332977,
},
["[DNT] Icecrown Teleporter Visual"] = {
332978,
},
["Lança Aprisionadora"] = {
332981,
332985,
332990,
337770,
338336,
},
["Peste Paralítica"] = {
332984,
},
["Dreamweaver Knocked Back (DNT)"] = {
332987,
},
["Pó Dissolvente"] = {
332993,
},
["Nightmares (DNT)"] = {
332996,
332999,
},
["[DNT] Teleport: Icecrown Lower"] = {
332997,
},
["Summon: Attacker [DNT]"] = {
332998,
},
["Dissolução de Aspirante"] = {
333001,
},
["Missão de Bombardeio"] = {
333003,
},
["Bandeira de Facção"] = {
333004,
342843,
},
["Summon: Poison [DNT]"] = {
333005,
},
["Veneno Soporífero"] = {
333009,
},
["Veneno Selvagem"] = {
333010,
},
["Liberar Veneno"] = {
333015,
},
["Aura de Stradama"] = {
333016,
},
["[DNT] Ping Units to Despawn"] = {
333019,
},
["Encarceramento de Jaina"] = {
333022,
},
["Ídolo das Almas Perdidas"] = {
333024,
},
["Mitenes Amaldiçoadas"] = {
333029,
333037,
},
["Olho de Vidro da Perfeição"] = {
333038,
},
["Grilhões Inquebráveis"] = {
333041,
},
["Explosão Perpétua Contida"] = {
333042,
},
["Segurar Lata de Ânima"] = {
333044,
},
["Prova de Humildade"] = {
333045,
},
["Fenda do Alçapão - Queda Segura"] = {
333046,
},
["Summon: Ysera Escort Cradle [DNT]"] = {
333050,
333053,
},
["Cancel: spirit cradle [DNT]"] = {
333056,
},
["Alcance de Xândria"] = {
333059,
333062,
333065,
333092,
},
["Prova de Coragem"] = {
333063,
},
["Teleportar Cadáver de Chefe Guerreiro"] = {
333064,
},
["Caçador de Runas"] = {
333067,
},
["Prova de Sabedoria"] = {
333068,
},
["Prova de lealdade"] = {
333070,
334070,
},
["Ataque de Frigicordis"] = {
333071,
333072,
333088,
},
["Teleportar Cadáver de Chefe Bruxo"] = {
333073,
},
["Teleportar Cadáver de Chefe Mago"] = {
333075,
},
["Aura Aprisionadora"] = {
333077,
},
["Anima Crystal [DNT]"] = {
333079,
},
["Encantamento de Arma Rúnica"] = {
333080,
},
["[DNT] Ping Shade: Low Health"] = {
333082,
333086,
},
["Lança da Escuridão"] = {
333090,
},
["Cristal de Contenção Instável"] = {
333093,
},
["Cerimônia de Medalhão"] = {
333094,
333205,
333749,
334384,
},
["Holding Ooze [DNT]"] = {
333106,
},
["Formality: -5 [DNT]"] = {
333112,
},
["Do Ocaso à Aurora"] = {
333121,
385125,
409436,
409439,
409441,
},
["Bênção do Anoitecer"] = {
333123,
337757,
385126,
1241945,
},
["Praga Pétrea"] = {
333124,
},
["Cena da Jaula"] = {
333125,
333126,
333127,
333128,
333129,
333130,
333131,
333132,
333133,
333134,
333135,
},
["Trap Door RP  Necromancer Cosmetics"] = {
333138,
},
["Teleportar Jogadores para Terminal Central"] = {
333139,
},
["Ping Dreamweaver (DNT)"] = {
333142,
},
["Fungus: Quest Complete [DNT]"] = {
333143,
},
["Remover Alvo de Golpes Rápidos"] = {
333150,
},
["Dreamweaver Convo (DNT)"] = {
333152,
345388,
},
["Dreamweaver Ping (DNT)"] = {
333154,
},
["Arena Floor Client Scene"] = {
333156,
},
["Substância Volátil"] = {
333157,
333162,
333173,
},
["Sinister Reflection (Disarm While Hidden) [DNT]"] = {
333165,
},
["Teste de Pureza"] = {
333168,
},
["Cobertura Volátil"] = {
333178,
333252,
343627,
},
["[DNT] Send Event: Reward Collected"] = {
333180,
},
["Parâmetros de Iluminação: Saguão"] = {
333183,
},
["Mortalha Feéria"] = {
333184,
333487,
344012,
},
["Serving Platter [DNT]"] = {
333185,
},
["Aura de Teste"] = {
333187,
423784,
1294691,
},
["Segurar Jarro"] = {
333191,
},
["Aura de Interface + Temporizador"] = {
333193,
},
["Cancel Interface Aura + Timer"] = {
333194,
},
["[DNT] Jump"] = {
333197,
448075,
1215853,
1219646,
1220491,
1287597,
1300804,
1313137,
1313760,
1313964,
1314191,
1319274,
},
["[DNT] Set World State: Win Encounter"] = {
333198,
},
["Revolta Necrótica"] = {
1306112,
1306115,
1306205,
},
["[DNT] Leave Encounter"] = {
333200,
347051,
347052,
347057,
},
["Forge Permission Slip [DNT]"] = {
333202,
},
["Cinzelo"] = {
333203,
},
["[DNT] POI Condition"] = {
333208,
},
["Pisantes do Arauto"] = {
333209,
333780,
333907,
333916,
335836,
345406,
},
["Confrontar Lembranças"] = {
333211,
333274,
333275,
333277,
333278,
333279,
333280,
333282,
333283,
},
["Patuá de Fortitude"] = {
333220,
333226,
},
["Purificar Impurezas"] = {
333224,
},
["Raiva Imorredoura"] = {
356490,
356492,
},
["Grashaal Stone Phase End Conversation"] = {
333228,
},
["Tridente do Eco Profundo"] = {
333230,
336818,
337204,
345409,
},
["Ativar Amarras"] = {
333232,
},
["[DNT] Summon Impurity"] = {
333233,
},
["Investida com Chifres"] = {
333234,
333235,
342589,
342590,
398394,
398553,
},
["Resíduo Emocional"] = {
333239,
},
["Descontrole Enraivecido"] = {
333241,
333242,
449339,
},
["Barragem Ascendente"] = {
333244,
333307,
333318,
361276,
},
["Aggro [DNT]"] = {
333257,
},
["Machado de Arremesso Maldraxxi"] = {
333259,
333260,
333272,
333273,
},
["Aprender Projeto"] = {
333263,
333378,
333380,
333383,
335616,
},
["Criação: Tridente do Eco Profundo"] = {
333265,
},
["Criação: Patuá de Fortitude"] = {
333266,
},
["Smoke [DNT]"] = {
333267,
414632,
1292091,
1303985,
},
["Smoke (Ground) [DNT]"] = {
333268,
},
["Interact (Send Event) - House Briarbane [DNT]"] = {
333269,
},
["Playing Lute [DNT]"] = {
333271,
},
["Corcel Enlouquecido"] = {
333276,
},
["Lembrança Couraçada"] = {
333284,
344953,
},
["Recordação Veloz"] = {
333285,
},
["Recordação Presciente"] = {
333286,
343181,
},
["Playing Violin [DNT]"] = {
333291,
},
["Ventos da Morte"] = {
333294,
},
["Bone Spear Cosmetic"] = {
333295,
},
["Sentidos Apurados"] = {
333302,
434734,
440798,
441951,
},
["[DNT] Collect Rune of Banded Strength"] = {
333303,
},
["Bênção do Rei Sol"] = {
333314,
333315,
383882,
383886,
},
["Transform: Soul [DNT]"] = {
333316,
},
["Caminho de Táxi de 1 a 2 - Direita"] = {
333317,
},
["Chama de Agthia"] = {
333320,
333363,
333364,
333365,
},
["Quest Complete: Flute [DNT]"] = {
333321,
},
["Quest Complete: Violin [DNT]"] = {
333323,
},
["Quest Complete: Lute [DNT]"] = {
333326,
},
["Entrecasca Corrompida"] = {
333327,
},
["Fragmentos de Osso Fossilizado"] = {
333334,
333337,
},
["Reconfortando"] = {
333338,
371844,
383198,
383199,
},
["Bastão de Elemental Estilhaçado"] = {
333339,
333340,
},
["Baú Ressonante"] = {
333341,
333342,
333343,
333345,
333346,
333347,
333650,
333651,
333652,
333653,
333654,
},
["Ampulheta de Pó d'Alma"] = {
333344,
},
["Folha Cristalina"] = {
333348,
},
["Talo de Espinho Sangrento"] = {
333349,
},
["Botinada"] = {
333350,
},
["Espírito Corajoso"] = {
333351,
},
["Sementes do Crescimento Desenfreado"] = {
333352,
358945,
},
["Manopla Manchada de Sangue"] = {
333355,
},
["Conduíte Elemental"] = {
333357,
390388,
390393,
1262845,
},
["Escravização Sombria"] = {
333358,
},
["Safety Net (DNT)"] = {
333361,
},
["Ampola de Gelo de Lich"] = {
333362,
344618,
345411,
},
["Coração de Elemental Cristalizado"] = {
333366,
333371,
333375,
},
["Disfarce de Casa Iracunda"] = {
333369,
333370,
},
["Canalização Drusta"] = {
333368,
},
["Frasco de Serenidade"] = {
333372,
344884,
344918,
345413,
},
["Égide Forjada pelo Espírito"] = {
333374,
343950,
343972,
344013,
345410,
},
["Marca Perversa"] = {
333377,
},
["[DNT] Encounter Complete Ping"] = {
333381,
},
["[DNT] Quest Credit to Tap List"] = {
333382,
334120,
},
["Você não tem permissão!"] = {
333384,
334050,
},
["Acumulador Tóxico"] = {
333388,
},
["Precisa se Alimentar!"] = {
333392,
342746,
},
["Conversation: Decline Transformation [DNT]"] = {
333404,
},
["Duplicata de Xena"] = {
333405,
},
["Summon Iven [DNT]"] = {
333408,
},
["Reverse Cast: Iven Ride [DNT]"] = {
333411,
},
["Matar Jogador"] = {
333446,
333447,
333448,
363091,
},
["Lich Wing Taxi Cosmetic"] = {
333451,
},
["Cancel Lich Wing Taxi Cosmetic and Pacify"] = {
333452,
},
["Taxi Path 1 to 2 Right - Return"] = {
333453,
},
["Caminho de Táxi de 1 a 2 - Esquerda"] = {
333454,
},
["Taxi Path 1 to 2  Left - Return"] = {
333455,
},
["Taxi Path - 2 Right to 3"] = {
333456,
},
["Taxi Path - 2 Right to 3 - Return"] = {
333457,
},
["Taxi Path - 2 Left to 3"] = {
333458,
},
["Taxi Path - 2 Left to 3 - Return"] = {
333459,
},
["Taxi Path - 3 to 4 Left"] = {
333460,
},
["Taxi Path - 3 to 4 Left - Return"] = {
333461,
},
["Taxi Path - 3 to 4 Right"] = {
333462,
},
["Taxi Path - 3 to 4 Right - Return"] = {
333463,
},
["Taxi Path - 4 Left to 5"] = {
333464,
},
["Taxi Path - 4 Left to 5 - Return"] = {
333465,
},
["Taxi Path - 4 Right to 5"] = {
333466,
},
["Taxi Path - 4 Right to 5 - Return"] = {
333467,
},
["Taxi Path - 5 to 6"] = {
333468,
333826,
},
["Taxi Path - 5 to 6 - Return"] = {
333469,
},
["Coroa do Coveiro"] = {
333471,
},
["Examinar Corpo"] = {
333473,
333474,
333475,
},
["Cortar Bucho"] = {
333477,
333478,
},
["Contrato Calcinado por Vileza"] = {
333480,
},
["Sentidos Alertas"] = {
333490,
},
["Ara'lon"] = {
333491,
334451,
},
["Interagir (Evocar Tauralus Pronto para a Batalha)"] = {
333494,
},
["Ignitor Vil"] = {
333496,
333497,
},
["Pólen de Rosa Medonha"] = {
333498,
333542,
333597,
},
["Evocar Ta'lani"] = {
333499,
},
["Poder de Ladino"] = {
333500,
},
["Bolsa de Cinzas d'Alma"] = {
333501,
},
["Espiral Irascível Escorregadia"] = {
333502,
},
["Primeiros Passos"] = {
333503,
333504,
},
["Espeto Rompedor"] = {
333505,
},
["Vínculo Acorrentado Infindável"] = {
333506,
333507,
},
["A Última Lâmina"] = {
333508,
},
["Pergaminho de Aviso Prévio"] = {
333509,
},
["Graxa Firmadora"] = {
333510,
},
["Pó-das-sombras Revigorante"] = {
333511,
382523,
},
["Geodos de Ônix Inquietos"] = {
333512,
},
["Gerador I"] = {
333513,
},
["Skip to Tribute [DNT]"] = {
333515,
},
["Problem 1: Losing Control [DNT]"] = {
333516,
},
["Problem 2: Losing Confidence [DNT]"] = {
333517,
},
["Problem 3: Confused [DNT]"] = {
333518,
},
["Guiar Iven"] = {
333519,
},
["Encorajar Iven"] = {
333520,
},
["Instruir Iven"] = {
333521,
},
["Assumir a Liderança"] = {
333522,
},
["Canalização de Monstro Drusto"] = {
333525,
},
["Óleo de Sagração"] = {
333530,
},
["Zagaia Fura-coração"] = {
333533,
339375,
339378,
339510,
},
["Fonte de Rejuvenescimento"] = {
333535,
},
["Ping Corpsehound"] = {
333536,
},
["Golpes de Oportunidade"] = {
333537,
333540,
333541,
342055,
},
["Theater of Pain Storm Visual"] = {
333538,
},
["Catalisador da Criação"] = {
333545,
},
["Sinalizador de Ressonância Pretoriano"] = {
333546,
},
["Cristal Caçador de Almas"] = {
333547,
},
["Chave do Cair da Cinza"] = {
333548,
},
["Guarda da Humildade"] = {
333549,
336663,
},
["Isca 10"] = {
333550,
},
["Ping Self - At Vehicle Delivery (DNT)"] = {
333551,
336656,
},
["Sopro de Frigicordis"] = {
333553,
},
["Pluma de Dragão"] = {
333554,
},
["[DNT] Ping Nearby Memory"] = {
333555,
},
["[DNT] Small Memories Trigger"] = {
333556,
},
["Ping - Stage 5 [DNT]"] = {
333557,
},
["[DNT] Transform Ping"] = {
333559,
},
["Caminho da Ganância"] = {
333560,
333563,
333564,
347319,
},
["[DNT] Jump Charge Dest"] = {
333562,
},
["Announce Conversation"] = {
333573,
333574,
333576,
},
["Ecos de Mort'regar"] = {
333575,
},
["Event Ends Conversation"] = {
333577,
333578,
333586,
333587,
333588,
333589,
},
["Poder dos Recônditos Superiores"] = {
333579,
},
["Celeridade do Pecado!"] = {
333580,
},
["Forca Contorcida"] = {
333585,
},
["Bigorna do Find'orgulho"] = {
333598,
333599,
},
["[DNT] Ping: Darion Exit Portal"] = {
333603,
},
["[DNT] Teleport: Acherus"] = {
333607,
},
["[DNT] Summon Death Gate"] = {
333609,
},
["[DNT] Shadow Teleport Effect"] = {
333617,
},
["Destilação de Pecado"] = {
333620,
333621,
},
["Disfarce de Possuído"] = {
339295,
},
["Dilaceração Óssea"] = {
333630,
},
["Ecos Torturados"] = {
333633,
},
["[DNT] Final Harvest Eligible"] = {
333636,
333639,
},
["[DNT] Final Harvest Ping"] = {
333638,
},
["Mordretha Cosmetics"] = {
333640,
},
["Oribos - Portal to Zones - Ardenweald - TEMP"] = {
333646,
},
["Scenario End [DNT]"] = {
333647,
333649,
},
["Kill Credit: Autumnal Rise Investigated"] = {
333662,
},
["Despawn Bunny Clones [DNT]"] = {
333663,
},
["Fúria de Theotar"] = {
333666,
},
["Animações: Voar -> Nadar (Litonato)"] = {
333667,
},
["Criando Suspeita"] = {
333668,
},
["Despawn All Bunny Clones [DNT]"] = {
333671,
},
["Salto da Gorja para Depressão de Revendreth"] = {
333674,
333675,
},
["Três Escolhem Um"] = {
333683,
333685,
333686,
},
["Baba de Gorm"] = {
333684,
},
["Remover Pilha"] = {
333691,
333884,
},
["[DNT] Scroll 01"] = {
333694,
},
["[DNT] Scroll 02"] = {
333695,
},
["[DNT] Scroll 03"] = {
333696,
},
["[DNT] Scroll 04"] = {
333697,
},
["[DNT] Scroll 05"] = {
333698,
},
["[DNT] Scroll 06"] = {
333699,
},
["Diving Plank [DNT]"] = {
333700,
333702,
333970,
},
["[DNT] Send Event: Spawn Echo"] = {
333701,
},
["Interact (Summon Gorm) [DNT]"] = {
333704,
},
["Reverse Cast Ride: Gorm [DNT]"] = {
333707,
},
["Despawn Upset House Briarbane [DNT]"] = {
333715,
},
["Ânimo Renovado"] = {
333723,
},
["Ride Balthazar (DNT)"] = {
333727,
},
["Teleporte para Tirna Vaal"] = {
333730,
},
["Repouso Gentil"] = {
333732,
},
["Arrow Pointing [DNT]"] = {
333738,
333754,
},
["Animação de Atordoamento"] = {
333741,
},
["Shared Ping 1 [DNT]"] = {
333744,
},
["Barrel Piles [DNT]"] = {
333746,
},
["Shared Ping 2 [DNT]"] = {
333750,
},
["Escape Tunnel [DNT]"] = {
333753,
},
["Shared Ping 3 [DNT]"] = {
333758,
},
["Avental de Couro"] = {
333759,
333760,
},
["Boleadeira de Caça"] = {
333761,
},
["Ampola de Veneno Oculto"] = {
333763,
345373,
},
["Cargas Distrativas"] = {
333765,
333766,
},
["Badulaque Tétrico"] = {
333771,
333772,
},
["Remover Clone Pessoal"] = {
333776,
},
["[DNT] Placeholder: Dusty Burrows"] = {
333778,
},
["Olhar Humilde"] = {
333779,
},
["[DNT] Send Event: Turn in Tome"] = {
333781,
},
["[DNT] Soul Snack"] = {
333782,
333784,
},
["Borlas Costuradas com Tendão"] = {
333786,
},
["Cria da Luz Vinculada"] = {
346419,
},
["Tira de cima!"] = {
333810,
},
["Pólen Medonho"] = {
333811,
343889,
},
["Ping Delivery Trigger Bunny (DNT)"] = {
333825,
},
["Evocar Fungreto"] = {
333828,
},
["Fungreto"] = {
333829,
},
["Furor Fungoriano"] = {
333831,
},
["Fungreto Aliado"] = {
333833,
},
["Golpes Velozes"] = {
333839,
383459,
},
["Pancada Desequilibrante"] = {
333845,
},
["Tinta Vermelha"] = {
333847,
},
["Produzindo Gris de Gorm"] = {
333848,
},
["Cardoeiro"] = {
333851,
333853,
},
["Coletar Pólen"] = {
333852,
417845,
},
["Gancho Fúngico"] = {
333854,
347313,
},
["Desbloquear Limite de Mascotes"] = {
333855,
},
["Galhardete Repulsivo"] = {
333858,
350605,
},
["[DNT] Drag Soul"] = {
333859,
},
["Lâmina Ricocheteante"] = {
333861,
},
["[DNT] Carry Treasure"] = {
333862,
},
["Terrorasinha Crepuscular"] = {
333863,
},
["Acesso Remoto da Rede de Teleportação"] = {
333866,
},
["Rede de Teleportação - Feitiço de Rastreamento"] = {
333867,
},
["Rede de Teleporte Remoto"] = {
333873,
333886,
},
["Sinalizador Elísio"] = {
333876,
333877,
},
["[DNT] Summon Chest"] = {
333880,
334123,
366725,
411166,
411704,
411728,
},
["[DNT] Flag Quest: Tap List"] = {
333881,
},
["Area Trigger [DNT]"] = {
333888,
399280,
1223714,
1237254,
1248102,
},
["Rede Vorkai"] = {
333890,
351876,
},
["Fetiche Odioso"] = {
333891,
333892,
},
["Elixir Feeriamente Potencializado"] = {
333893,
},
["Investigar Corpo"] = {
333894,
444751,
},
["Rede de Teleportação Grau 1"] = {
333896,
},
["Secreção Torpe"] = {
333897,
},
["Rede de Teleportação Grau 2"] = {
333898,
},
["Rede de Teleportação Grau 3"] = {
333899,
},
["Dusty Burrows - Cave 1 - Phase Enter"] = {
333900,
},
["Dusty Burrows - Cave 1 - Phase Leave"] = {
333901,
},
["Alma Desatante"] = {
333903,
333905,
333906,
333928,
334915,
},
["Teste de Lealdade"] = {
333909,
},
["Faz-tudo"] = {
333910,
},
["Chama da Devoção"] = {
333912,
333959,
},
["Laceração Perversa"] = {
333913,
},
["Essência Sombria"] = {
333917,
333926,
},
["Bênção de Lealdade"] = {
333918,
333922,
333924,
},
["Lâmpada das Fadas"] = {
333923,
},
["Catalisador de Exuberância"] = {
333927,
},
["Flopping [DNT]"] = {
333933,
},
["Pomo de Madeira Viva"] = {
333937,
},
["[DNT] Building Anima"] = {
333942,
},
["Distorção Necrótica"] = {
333944,
333962,
},
["Ânima Escoante"] = {
333945,
},
["Acionar Fornecedor"] = {
333947,
333960,
356463,
356464,
},
["Draven Vehicle Aura"] = {
333948,
},
["Semente Selvagem Petrificada"] = {
333949,
333953,
},
["Dusty Burrows - Cave 2 - Phase Enter"] = {
333955,
},
["Dusty Burrows - Cave 2 - Phase Leave"] = {
333958,
},
["Vigília de Bron"] = {
333963,
},
["Ensinar Ponto de Voo de Oribos"] = {
333965,
},
["Interact (Summon Niya) [DNT]"] = {
333967,
},
["ForceCast: Pick Me Up [DNT]"] = {
333972,
333991,
},
["ReverseCast: Pick Me Up [DNT]"] = {
333973,
},
["Cutelo do Gladiador"] = {
333975,
347645,
},
["Reflexão: Massacre"] = {
333978,
333980,
},
["Absorption Aura (DNT)"] = {
333981,
},
["UI: Carrying Grouper [DNT]"] = {
333983,
},
["Cancel: UI: Carrying Grouper [DNT]"] = {
333984,
},
["Golpe Expurgador"] = {
333985,
},
["Salto Apressado"] = {
333986,
333988,
},
["ReverseCast: Collecting [DNT]"] = {
333990,
},
["UI: Carrying Gormling [DNT]"] = {
333993,
},
["Cancel: UI: Carrying Gormling [DNT]"] = {
333994,
},
["Livro-caixa Incriminador"] = {
333996,
},
["Cabeçada Esmagadora"] = {
333997,
},
["Tunneling [DNT]"] = {
333998,
},
["Dusty Burrows - Matriarch's Den - Phase Enter"] = {
334000,
},
["Barreira do Templo da Lealdade"] = {
334003,
},
["Salto Reverberante"] = {
334004,
334009,
334093,
334106,
334110,
334129,
337644,
339164,
342566,
},
["Pedra de Pecado Perpétua"] = {
334005,
},
["Estandarte de Guerra do Gladiador"] = {
334006,
334007,
340404,
},
["Delivering Supplies [DNT]"] = {
334013,
},
["Z'rali Rides Player Riding Aura"] = {
334014,
},
["[DNT] Maw Dissolve In"] = {
334018,
},
["Investida Sedenta de Sangue"] = {
334023,
334025,
385832,
385833,
385834,
397099,
},
["Drop Target [DNT]"] = {
334026,
},
["Colocar Conduíte de Estígia"] = {
334027,
},
["Amarras do Aspirante"] = {
334030,
},
["Visibilidade de Portal"] = {
334031,
334032,
334258,
334259,
334260,
},
["Constructo Instável"] = {
334034,
},
["Verificação Z Periódica de Z'rali"] = {
334035,
},
["Ping Vehicle [DNT]"] = {
334037,
1245741,
1245861,
},
["[DNT] Summon Weapon"] = {
334042,
},
["Expressão de Caverna da Matriarca 2"] = {
334044,
334045,
},
["Knockback [DNT]"] = {
334047,
454715,
464679,
465455,
471995,
},
["Maus auspícios"] = {
334049,
},
["Funil da Morte"] = {
334061,
},
["Zumbi Criado"] = {
334062,
},
["Desenterrar Alma"] = {
334063,
},
["Ejeção Volátil"] = {
334191,
336408,
336413,
336467,
339257,
1226111,
},
["Soulkeeper Enter (DNT)"] = {
334074,
334075,
},
["[DNT] Equip Herald's Footpads"] = {
334078,
},
["Uma Canção Negra"] = {
334081,
335814,
335822,
},
["Release (DNT)"] = {
334086,
},
["Nevoeiro Cáustico"] = {
334092,
},
["Carry Revendreth Barrel [DNT]"] = {
334102,
},
["[DNT] Ping Hand of Courage"] = {
334104,
},
["[DNT] Ping Hand of Courage - Pause"] = {
334113,
},
["[DNT] Pause Control Aura"] = {
334114,
},
["[DNT] Stone Explosion"] = {
334117,
},
["Runa Vantus: Sir Denathrius"] = {
334131,
334136,
},
["Runa Vantus: Guarda-caça Altimor"] = {
334132,
334137,
},
["[DNT] Malfunction"] = {
334140,
},
["Fendas da Seta da Morte"] = {
334163,
336924,
342933,
},
["[DNT] Credit: Waystone Open"] = {
334173,
},
["Create Trigger"] = {
334178,
395866,
},
["Ondas de Escuridão"] = {
334243,
},
["Bonding (DNT)"] = {
334188,
},
["Param de Luz Intermediário (Oribos para Ardena)"] = {
334193,
},
["Param de Luz Intermediário (Ardena para Oribos)"] = {
334197,
334370,
},
["Gerar Clone de Kah-Delen"] = {
334198,
},
["Soul Bond (DNT)"] = {
334201,
334202,
334232,
334233,
334235,
334237,
334238,
334240,
},
["Baralho de Negraluna: Indomável em Recarga"] = {
334206,
},
["[DNT] Disperse"] = {
334212,
},
["[DNT] Credit: Jailer's Forces Appear 01"] = {
334213,
},
["[DNT] Credit: Jailer's Forces Appear 02"] = {
334214,
},
["[DNT] Credit: Jailer's Forces Encroach"] = {
334215,
},
["Slow Missiles  (DNT)"] = {
334217,
},
["Baralho de Negraluna: Putrescência em Recarga"] = {
334229,
},
["Medium Missiles (DNT)"] = {
334230,
},
["Fast  Missiles (DNT)"] = {
334236,
},
["Colisão Forçada"] = {
334239,
},
["Baralho de Negraluna: Repouso em Recarga"] = {
334249,
},
["Zoom!"] = {
334251,
334253,
},
["Baralho de Negraluna: Voracidade em Recarga"] = {
334255,
},
["Aprisionado na Luz"] = {
334257,
},
["Breakout [DNT]"] = {
334261,
},
["Conversation [DNT]"] = {
334272,
343557,
343561,
343570,
375316,
447928,
449894,
449898,
449899,
449900,
449901,
462649,
462650,
466430,
467136,
467147,
470181,
1213802,
1213806,
1213807,
1213808,
1213828,
1213880,
1213881,
1213944,
1213949,
1213962,
1241428,
1254361,
1256878,
},
["Projétil Principal"] = {
334273,
339457,
},
["Reading Book (Sitting) [DNT]"] = {
334276,
345979,
},
["Conversation Target"] = {
334279,
},
["Controle do Espelho"] = {
334286,
},
["Antagonizar"] = {
334287,
343298,
},
["Dádiva de Paciência"] = {
334289,
},
["Dádiva de Conhecimento"] = {
334291,
},
["Dádiva de Percepção"] = {
334296,
},
["Mirror Base [DNT]"] = {
334297,
},
["Cleanup Conversation"] = {
334299,
339470,
},
["Runa de Rituais"] = {
334300,
334327,
334328,
},
["Dádiva do Julgamento"] = {
334310,
},
["Activate Mirror [DNT]"] = {
334312,
},
["Trago da Paz do Meio-dia"] = {
334314,
},
["Summon: Ash Ghoul [DNT]"] = {
334316,
},
["Shared: Mirror Visuals (Dissolve In Only) [DNT]"] = {
334318,
},
["Putrefação Purulenta"] = {
334321,
338470,
348170,
},
["Cacetada Motivacional"] = {
334323,
334324,
},
["Porretada Contundente"] = {
334326,
},
["Runa de Constructos"] = {
334330,
334331,
334332,
},
["Pegar Caixa"] = {
334333,
},
["Botas Gigantes"] = {
334337,
},
["Inspiração do Campo de Batalha"] = {
334344,
},
["Bravura no Campo de Batalha"] = {
334346,
},
["[DNT] Blood Splat (Purple)"] = {
334347,
},
["Visão Lunar"] = {
334353,
334414,
},
["[DNT] Obelisk Ping"] = {
334355,
},
["Summon Beam Bunny [DNT]"] = {
334356,
},
["Trás"] = {
334369,
334375,
},
["Movimentação"] = {
334371,
},
["Niya Linger (DNT)"] = {
334376,
},
["Velino Explosivo"] = {
334377,
},
["Libertar Espécime"] = {
334381,
},
["[DNT] Kill Credit: Rift"] = {
334385,
},
["Habilidade do Pacto de Maldraxxus"] = {
334390,
},
["Trago do Crepúsculo Minguante"] = {
334393,
334400,
},
["[DNT] Smoldering"] = {
334399,
},
["Param de Luz Intermediário (Maldraxxus para Oribos)"] = {
334401,
},
["Param de Luz Intermediário (Oribos para Maldraxxus)"] = {
334402,
},
["Tiro Disperso"] = {
334404,
335230,
},
["[DNT] Wrong Incense Order"] = {
334410,
},
["Semente de Pau-ferro Preservada"] = {
334412,
},
["[DNT] Adrestes Summoned"] = {
334424,
},
["[DNT] Medium Fire Effect"] = {
334425,
},
["Ilusão Feéria"] = {
334430,
},
["Mirror Teleport [DNT]"] = {
334434,
334437,
334441,
334442,
334445,
334446,
334449,
334450,
},
["\"Pedra da Alma Emprestada\""] = {
334439,
},
["Atração Acarina"] = {
334444,
},
["Espelhos Misteriosos"] = {
334454,
},
["Espírito Silencioso"] = {
334459,
334460,
},
["Summon: Praetor [DNT]"] = {
334464,
},
["Summon: Elemental [DNT]"] = {
334465,
},
["Summon: Drust Man [DNT]"] = {
334466,
},
["Summon: Drust Female [DNT]"] = {
334467,
},
["Summon: Super Zombie [DNT]"] = {
334468,
},
["Summon: Spriggan Rare [DNT]"] = {
334469,
},
["Cosmetic Ritual Channel  (Omni)"] = {
334471,
},
["Mask 1: Outcast [DNT]"] = {
334472,
},
["Medium 1: Urn [DNT]"] = {
334473,
},
["Gosma de Ovo de Gorm"] = {
334477,
},
["Clonar Visgo"] = {
334478,
},
["On Spawn Slime Perimeter (DNT)"] = {
334479,
},
["Medo de Visgo"] = {
334480,
},
["Reached Slime Delivery Point (DNT)"] = {
334481,
},
["Colocando Fetiche"] = {
334483,
},
["Arrancar Carne"] = {
334488,
416743,
454951,
},
["Checagem de Absorção de Dano da General Kaal"] = {
334492,
},
["Pó Brilhante Soporífero"] = {
339777,
},
["Chapéu de Festa Rosa"] = {
355383,
},
["Poder de Bryndaor"] = {
334502,
},
["Vínculo do Guarda-caça"] = {
334504,
334671,
334685,
335118,
},
["Sono de Pó Brilhante"] = {
334505,
339769,
},
["[DNT] Ping: First Clue"] = {
334506,
},
["[DNT] Ping: Second Clue"] = {
334507,
},
["[DNT] Ping: Third Clue"] = {
334508,
},
["Batida do Senhor da Guerra"] = {
334509,
},
["Teleporte para o Teatro da Dor"] = {
334510,
},
["A1/S1"] = {
334514,
},
["A1/S2"] = {
334515,
},
["A2/S1"] = {
334516,
},
["A2/S2"] = {
334517,
},
["A2/S3"] = {
334518,
},
["A3/S1"] = {
334519,
},
["A4/S1"] = {
334520,
},
["A5/S1"] = {
334521,
},
["Peças Sobressalentes"] = {
334524,
334550,
334611,
340751,
},
["Arma Rúnica Carmesim"] = {
334526,
},
["Escorno Enlerdante"] = {
334529,
334530,
},
["Escudo de Láguas"] = {
334532,
},
["Lançar Pesquisa"] = {
334534,
},
["Bico Rasgante"] = {
334535,
},
["Ira de Tirnenn"] = {
334669,
},
["Caixote Sobressalente"] = {
334545,
},
["Coração do Brasão: Missão Cumprida"] = {
334557,
},
["Credit - Rury Agrees [DNT]"] = {
334560,
},
["Credit - Awool Agrees [DNT]"] = {
334569,
},
["Raio Elemental"] = {
334570,
},
["Acertar Abertura Esquerda"] = {
334572,
334574,
},
["Conquista Fingir de Morto"] = {
334573,
},
["Esmagamento Terrano"] = {
407591,
407596,
407597,
407599,
407601,
},
["Acertar Abertura Direita"] = {
334576,
334577,
},
["Dominação do Sanguinávido"] = {
350914,
},
["Benesse de Koltirus"] = {
334584,
},
["Armadilha de Ta'saran"] = {
334587,
},
["Rapidez do Urso - Impacto"] = {
334590,
},
["Sucessão de Almas"] = {
334592,
352140,
},
["Rapidez do Urso - Rapidez"] = {
334593,
},
["Fire Ping"] = {
334594,
334600,
334601,
},
["Corrupção Drusta"] = {
334595,
},
["Bear Rush - Area Trigger"] = {
334599,
},
["Bear Rush - Area Trigger cancel"] = {
334602,
},
["Justiça do Cartel Ta"] = {
334603,
334648,
},
["Folha na Água"] = {
334604,
},
["Evocar Peças Sobressalentes"] = {
334607,
334608,
},
["Fixação Mentecapta"] = {
334609,
},
["Caçar Presa"] = {
334610,
383693,
},
["[DNT] Compassion Spawn Effect"] = {
334621,
},
["Detonação Abissal"] = {
334626,
343481,
1236343,
},
["Conduítes Estilhaçados"] = {
334630,
},
["Jogar Presente"] = {
334631,
},
["Bound to Bwonsamdi (DNT)"] = {
334632,
},
["Cosmetic Anima Drain"] = {
334633,
},
["No Esgoto"] = {
334638,
},
["No Anfiteatro"] = {
334639,
},
["Aperitivo"] = {
334640,
},
["Near Cliff [DNT]"] = {
334642,
},
["Lança do Dever"] = {
334643,
334649,
334652,
334659,
334684,
},
["Area Trigger: Yellow Arrow [DNT]"] = {
334650,
378416,
378419,
378421,
378422,
1225620,
},
["Fora d'Água"] = {
334654,
},
["Queimar Flores"] = {
334655,
},
["Petiscos"] = {
334656,
334657,
},
["ExperiLANCial"] = {
334658,
},
["Gritos Amedrontados"] = {
334664,
},
["Cancel: Dragging Thief [DNT]"] = {
334665,
},
["Examinar Presente"] = {
334666,
},
["Trigger: Cancel [DNT]"] = {
334668,
},
["Alma Enleada"] = {
334672,
},
["Back to Lily Pad (DNT)"] = {
334682,
},
["Captura"] = {
334690,
334940,
335011,
336122,
336187,
345178,
357094,
444432,
444436,
451516,
1251414,
},
["Estandarte Feério"] = {
334694,
},
["[DNT] Player Summoned Portal"] = {
334698,
},
["[DNT] Enter Rift - Missile"] = {
334701,
335420,
},
["[DNT] Periodic"] = {
334703,
335419,
392059,
1249360,
1293573,
1298326,
},
["[DNT] Enter Rift - Dissolve"] = {
334707,
335421,
354693,
355469,
},
["Dentro da Fenda"] = {
334710,
},
["[DNT] Transition Aura + Trigger Missile, Phase Aura, Teleport"] = {
334711,
},
["[DNT] Memorial Shrine Tracking Aura"] = {
334719,
},
["Alvo Ferido"] = {
334721,
},
["Guantes do Eterno"] = {
334722,
},
["Dummy Targeter [DNT]"] = {
334723,
},
["[DNT] Give Memorial Shrine Key"] = {
334726,
},
["Medalhão de Pendraco"] = {
334730,
334731,
},
["Credit - Slanknen Agrees [DNT]"] = {
334734,
},
["Portentos Sombrios"] = {
334735,
},
["Evocar Vulto da Alma"] = {
334736,
},
["Summon: Rare [DNT]"] = {
334737,
},
["Dissolução de Entrada da Rainha Invernal"] = {
334738,
},
["Dissolução de Entrada de Ardena"] = {
334739,
},
["O Olho do Carcereiro"] = {
334745,
},
["Acesso à Thanator"] = {
334746,
},
["Frente Unificada"] = {
334752,
334753,
},
["Question [DNT]"] = {
334754,
},
["Shades of Bargast Death Cosmetic"] = {
334760,
},
["Ping Dreamweaver"] = {
334762,
},
["Cosmetic - Healing Circle"] = {
334763,
},
["Dilaceração Cardíaca"] = {
377655,
377656,
},
["Alimentar-se de Venthyr Mortos"] = {
334766,
},
["Bênção do Tece-sonhos"] = {
334767,
},
["Tomo de Poder"] = {
400657,
},
["Levar Garrafas na Bandeja"] = {
334777,
},
["Ping Sentry"] = {
334780,
334790,
},
["Cosmetic - Ready Rifle"] = {
334781,
},
["Dá para Ver Minha Casa Daqui"] = {
334782,
},
["Crânio"] = {
334788,
334822,
},
["Barreira da Morte-viva"] = {
334791,
},
["Comandar Bargast"] = {
335126,
},
["Energia Sanguínea"] = {
1284727,
},
["Blood Beam (DNT)"] = {
334799,
},
["Presença Inspiralada"] = {
334804,
},
["Remove Barrier - Event [DNT]"] = {
334803,
},
["Conhecimento Espiritual"] = {
334809,
},
["Evocar Crânio"] = {
334815,
},
["Ripped Soul Ghost Visual"] = {
334816,
},
["Limpar Penalidades do Jogador"] = {
334817,
},
["Estandarte Drusto"] = {
334818,
},
["Ping Niya"] = {
334830,
},
["Bênção de Niya"] = {
334832,
},
["Fetiche Imbuído"] = {
334835,
},
["Substituição de Feitiço"] = {
334838,
334839,
334861,
334892,
},
["Flor-de-brilho"] = {
334840,
},
["Cosmetic - Speed Circle"] = {
334843,
},
["Pés Gélidos"] = {
334849,
396713,
417568,
},
["Cancel High and Dry (DNT)"] = {
334847,
},
["Tocar Harpa Feéria"] = {
334853,
},
["Defend Yourself [DNT]"] = {
334859,
},
["Cosmetic - Damage Circle"] = {
334862,
},
["Lodo Cáustico"] = {
357203,
},
["Eficiência do Caçador"] = {
334865,
},
["Evocar Presa da Morte"] = {
334867,
},
["Bênção de Korayn"] = {
334869,
},
["Tocar Tambor Feério"] = {
334871,
},
["Soltar Caixa-forte"] = {
334876,
334877,
},
["Lodo Grudento"] = {
334878,
},
["Investida Vitoriosa"] = {
334879,
},
["Cloned Slime Perimeter (DNT)"] = {
334880,
},
["Monstruosidade Frenética"] = {
334895,
334896,
},
["Estelifólia Lazúli"] = {
334891,
},
["Fungonírio Sarapintado"] = {
334894,
},
["Tormento da Alma"] = {
334897,
},
["Bola de Visgo"] = {
334903,
},
["Ataque de Xândria"] = {
334905,
},
["[DNT] Gateway Shard Active Visual"] = {
334906,
},
["Atmosfera Opressiva"] = {
334952,
},
["Gerar Estado Morto (Sem Anim)"] = {
334911,
},
["Arma de Haste"] = {
334922,
},
["[DNT] Ping: Bridge Reached"] = {
334931,
},
["Ping Healer"] = {
334946,
},
["Cria Colossal"] = {
334947,
},
["Deslocamento Espacial"] = {
334951,
},
["Evocar Sentinela Ryleth"] = {
334954,
},
["Ressonância Harmônica"] = {
334959,
},
["Chamas da Coragem"] = {
335117,
335987,
335998,
345337,
},
["Carne Estilhaçada"] = {
334964,
},
["Golias: Desativado"] = {
334966,
},
["Guincho Enraivecedor"] = {
334967,
},
["Deslocamento da Essência"] = {
334972,
335457,
336614,
338563,
342639,
342644,
342645,
346280,
},
["Temporizador 1"] = {
334978,
},
["Temporizador 2"] = {
334979,
},
["Temporizador 3"] = {
334981,
},
["Cordão de Contas"] = {
334992,
},
["Lança Óssea"] = {
334995,
335296,
342675,
},
["Poder JxJ da Batalha de Mascotes"] = {
334997,
},
["Nuvem Estelar"] = {
335001,
335002,
335003,
},
["[DNT] Cosmetic Missile"] = {
335006,
395568,
395569,
395570,
395571,
},
["Serra-de-osso"] = {
335009,
345105,
345172,
345175,
},
["Vitalidade Brutal"] = {
335010,
384036,
},
["Pó Coruscante"] = {
335012,
},
["Ânima Volátil"] = {
349989,
},
["Alertar Guardiões"] = {
335023,
},
["Vontade de Thros"] = {
335025,
},
["Jogar Pedaço de Madeira"] = {
335026,
335166,
},
["[DNT] Event - Waystone Charged"] = {
335037,
},
["Caçador de Pecados"] = {
335038,
335114,
335115,
335116,
},
["Impacto do Pedaço de Madeira"] = {
335039,
},
["Baluarte do Golias"] = {
335047,
338639,
},
["Essência do Fogo da Morte"] = {
335051,
},
["Aflições Desenfreadas"] = {
335052,
},
["Brasa Levemente Faiscante"] = {
335054,
335057,
},
["OdC: Pontos definidos (0)"] = {
335058,
},
["Marcador de Energia Negativa"] = {
335069,
345693,
},
["Marreta Cristalina de Forja"] = {
335073,
},
["Randomize Name: Violence (Expelled) [DNT]"] = {
335075,
},
["Randomize Name: Gluttony (Expelled) [DNT]"] = {
335078,
},
["Correntes do Carcereiro"] = {
335084,
335086,
338906,
},
["Espeto Suave Pequeno"] = {
335088,
},
["[DNT] Ping Units"] = {
335093,
335094,
},
["Estilhaço de Vidro Opalino"] = {
335095,
},
["[DNT] Cosmetic - Hephaesius Forging"] = {
335104,
},
["Credit - Banner Planted [DNT]"] = {
335106,
},
["Drop Anima Canister [DNT]"] = {
335108,
},
["Jogar Entulho"] = {
335109,
},
["Soltar Entulho"] = {
335110,
},
["Marca do Guarda-caça"] = {
335111,
335112,
335113,
},
["Comandar Margore"] = {
335120,
},
["Evocar Visguinho"] = {
335121,
354829,
354859,
358997,
358998,
},
["Boneco de Garras Serrilhadas"] = {
335122,
},
["Visgo Obtido"] = {
335124,
},
["Boneco Rasgar Alma"] = {
335125,
},
["Comandar Hécutis"] = {
335127,
},
["Salto do Visgo"] = {
335128,
},
["Acumulador de Material Aquoso"] = {
335130,
335708,
},
["[DNT] Ritual Corpse - WADead04"] = {
335132,
},
["Crasher 1: Complete [DNT]"] = {
335133,
},
["[DNT] OmniChannel"] = {
335134,
},
["Crasher 2: Complete [DNT]"] = {
335135,
},
["Crasher 3: Complete [DNT]"] = {
335136,
},
["Crasher 4: Complete [DNT]"] = {
335137,
},
["Crasher 5: Complete [DNT]"] = {
335138,
},
["Lançamento de Lodo"] = {
335139,
},
["Coberto de Lodo"] = {
335140,
335245,
335246,
344109,
346510,
},
["[DNT] PriestChannel"] = {
335144,
},
["[DNT] Cosmetic Missiles"] = {
335145,
335146,
335147,
336501,
},
["Símbolo da Espiral Etérea"] = {
335148,
},
["Símbolo do Flagelo"] = {
335149,
},
["Símbolo do Destruidor"] = {
335150,
},
["Símbolo das Brumas"] = {
335151,
},
["Símbolo de Ferro"] = {
335152,
},
["[DNT] Feign Death State"] = {
335153,
335162,
335163,
451019,
1224353,
},
["[DNT] Collapsed Goliath Buff"] = {
335154,
335155,
},
["[DNT] Fix Goliath"] = {
335156,
},
["Amuleto em Recarga"] = {
335167,
},
["[DNT] Ping Hephaesius"] = {
335168,
},
["[DNT] Ping Vashj to Head to Whisperer Vyn"] = {
335169,
},
["Transformar em Oculto"] = {
335176,
},
["Death Anima [DNT]"] = {
335178,
},
["Reproduzir RTC: Semente Selvagem Danificada"] = {
335179,
},
["Mísseis da Névoa"] = {
335182,
335183,
},
["Frost Anima [DNT]"] = {
335184,
},
["Batida Glutônica"] = {
335187,
1216009,
},
["Summoner Anima [DNT]"] = {
335188,
},
["Enfraquecer Vontade"] = {
335190,
},
["[DNT] Hide Chest for RP"] = {
335191,
},
["[DNT] Show Chest"] = {
335192,
},
["[DNT] Start Larion RP"] = {
335194,
},
["[DNT] Cancel Larion RP"] = {
335195,
},
["[DNT] Summon Kleia and Uther"] = {
335207,
335213,
},
["Covered in Muck [DNT]"] = {
335212,
},
["Gancho de Locomoção"] = {
335248,
},
["Checkpoint 0 - Mistveil Tangle [DNT]"] = {
335217,
},
["Channel Anima [DNT]"] = {
335224,
},
["Donzela de Ferro"] = {
335225,
335226,
348465,
348680,
348681,
},
["Checkpoint Failed - Mistveil Tangle [DNT]"] = {
335227,
341992,
},
["Maw Testing"] = {
335228,
347132,
},
["Senhor do Trovão"] = {
385840,
},
["Jaganata Cinzento"] = {
335232,
335234,
392536,
392537,
},
["Esmagamento Devorador"] = {
1221152,
},
["Atacar a Muralha"] = {
335242,
},
["[DNT] DK Shadow Channel"] = {
335247,
},
["Evocar Ve'nari"] = {
335249,
358144,
},
["A Corte das Brasas"] = {
335252,
},
["A Condessa"] = {
335254,
},
["Mikâniko"] = {
335256,
},
["Édito de Apresentação"] = {
335258,
},
["Esmaga-osso Inclemente"] = {
335260,
346574,
383316,
383317,
},
["[DNT] Teleport: The Maw"] = {
335262,
},
["[DNT] Teleport: Detrithos"] = {
335264,
},
["Senhor da Batalha"] = {
346369,
346370,
386630,
386631,
386632,
},
["Manifestation Power [DNT]"] = {
335277,
},
["Roca-de-muitas-guerras"] = {
335280,
335288,
335701,
},
["Laçar Roca"] = {
335283,
},
["Seletor de Alvo de Descontrole"] = {
335285,
386627,
},
["Percepção Afiada"] = {
335289,
335290,
335917,
335921,
346548,
},
["Carne em Pânico"] = {
335291,
},
["Vínculo Acorrentado"] = {
335293,
335294,
335300,
335468,
335779,
340551,
342430,
},
["Corrente Rompida"] = {
335295,
},
["Punhos Gigantes"] = {
335297,
335298,
},
["Efeito Cosmético da Lança Óssea"] = {
335299,
},
["Grilhões Serrilhados"] = {
335305,
335306,
342080,
},
["Do Thing [DNT]"] = {
335309,
},
["Proteção do Alvo de Uivo Petrificante"] = {
335310,
},
["Summon: Devourer (Swarmer) [DNT]"] = {
335311,
},
["Summon: Devourer (Mite) [DNT]"] = {
335312,
},
["Égide do Protetor"] = {
335313,
},
["Summon: Devourer (Gorger) [DNT]"] = {
335314,
},
["Summon: Devourer (Worldeater) [DNT]"] = {
335315,
},
["Gorja de Thros"] = {
335316,
},
["Comandar Conversa de Margore"] = {
335318,
},
["Comandar Conversa de Bargast"] = {
335319,
},
["Comandar Conversa de Hécutis"] = {
335320,
},
["Conversa da Transformação Sombria"] = {
335321,
},
["Desejo Oculto"] = {
335375,
335377,
},
["[DNT] Rift FX"] = {
335323,
},
["Jump [DNT]"] = {
335325,
335329,
355821,
355825,
356428,
356454,
391911,
1256912,
},
["OdC: Adicionar pontos (1000)"] = {
335333,
},
["Quebrafé"] = {
335344,
357727,
364237,
},
["Erupção Voraz"] = {
1236586,
1239791,
1243310,
},
["Batida Encadeada"] = {
335354,
335470,
335471,
335472,
335473,
339190,
341716,
346269,
347515,
},
["Rochamoto"] = {
335361,
335371,
341101,
348698,
},
["[DNT] Leave Phase"] = {
335363,
335364,
},
["[DNT] Periodic Trigger"] = {
335366,
},
["Estufado"] = {
335367,
1240377,
1285031,
},
["Ânima Devorada"] = {
335370,
342694,
},
["[DNT] Pillar Counter"] = {
335376,
},
["RTC: Meet the Countess [DNT]"] = {
335378,
335384,
},
["Velocidade de Movimento de Alma Rasgada"] = {
335379,
335381,
},
["Expressão para Sucesso do Jogador"] = {
335382,
335394,
},
["Ikaran's Promise (DNT)"] = {
335383,
},
["Carne Decadente"] = {
335390,
},
["Brutalize (DNT)"] = {
335393,
},
["Clora's Promise (DNT)"] = {
335402,
},
["Summon Vol'jin in Beastwarrens (DNT)"] = {
335403,
335410,
},
["Evocar Conservador"] = {
335407,
},
["Holograma + Nome"] = {
335408,
},
["Conversa entre Urso e Dragão"] = {
335409,
},
["[DNT] Remornia (Clickable Box)"] = {
335411,
},
["Golpe Cambiante"] = {
335412,
},
["Golpe Deslocado"] = {
335413,
},
["Track Hir'eek (DNT)"] = {
335414,
},
["[DNT] Kill Credit: Exit Rift"] = {
335415,
},
["Olho do Carcereiro: Farol da Alma"] = {
335417,
},
["[DNT] Transition Aura + Trigger Credit, Cancel Phase Aura, Teleport"] = {
335418,
},
["Ping Vol'jin (DNT)"] = {
335422,
},
["Seguidora: Thela Sorve-alma"] = {
335423,
},
["Esporas Tocadas na Alma"] = {
335424,
},
["Seguidor: Cavo Tumbabem"] = {
335425,
},
["Seguidor: Nerith Alanegra"] = {
335426,
},
["Seguidor: Tacarrochas"] = {
335427,
},
["Track Shadra (DNT)"] = {
335428,
},
["Seguidor: Kaletar, o Reparador"] = {
335429,
},
["Seguidor: Ayeleth, o Despojado"] = {
335430,
},
["Rezan Fades (DNT)"] = {
335436,
},
["Rezan's Essence (DNT)"] = {
335440,
},
["Pluma Dourada"] = {
335441,
},
["Lorde Herne assume posição"] = {
335442,
},
["Fome Cinzenta"] = {
335448,
},
["Oportunista"] = {
335452,
427055,
436462,
444774,
456120,
},
["Track Ashamane Pt 1 (DNT)"] = {
335453,
},
["Track Ashamane Pt 2 (DNT)"] = {
335454,
},
["Track Ashamane Pt 3 (DNT)"] = {
335455,
},
["Corrente Restritiva"] = {
335465,
335476,
},
["[DNT] Anima Crystal Shard Complete 01"] = {
335466,
},
["Olho do Carcereiro: Grau Atual 05"] = {
335478,
},
["Selecionou Battle for Azeroth"] = {
335482,
},
["Rastreador de Missão de Almôndega"] = {
335483,
},
["Sinseeker Conversation"] = {
335488,
},
["[DNT] Summon Aspirant"] = {
335489,
},
["[DNT] Ping: Enter Trigger"] = {
335492,
},
["Rugido Mutilador"] = {
335518,
335519,
},
["[DNT] Ping: Leave Trigger"] = {
335496,
},
["Meneio Forte"] = {
335497,
335523,
335553,
335556,
},
["[DNT] Apply Trigger to Unit"] = {
335498,
},
["Extensão Sombria"] = {
335501,
},
["Olho do Carcereiro: Ordem de Execução"] = {
335503,
},
["Rastreador de Missão de Tacarrochas"] = {
335504,
},
["[DNT] Anima Crystal Shard Complete 02"] = {
335506,
},
["[DNT] Anima Crystal Shard Complete 03"] = {
335507,
},
["[DNT] Anima Crystal Shard Complete 04"] = {
335508,
},
["[DNT] Anima Crystal Shard Complete 05"] = {
335510,
},
["[DNT] Anima Crystal Shard Complete 06"] = {
335512,
},
["[DNT] Anima Crystal Shard Complete 07"] = {
335513,
},
["Leda's Promise (DNT)"] = {
335515,
},
["Armadilha de Espelho"] = {
335516,
335527,
350494,
350495,
350497,
350499,
},
["Irrefreável"] = {
335522,
352471,
371791,
371890,
1249247,
1249248,
},
["Juramento dos Ceifadores"] = {
335533,
335539,
},
["Rastreador de Missão de Thela"] = {
335534,
},
["[DNT] Anima Crystal Shard Complete 08"] = {
335535,
},
["[DNT] Anima Crystal Shard Complete 09"] = {
335543,
},
["Empower Area [DNT]"] = {
335545,
},
["Explosion (DNT)"] = {
335547,
},
["Sophone's Promise (DNT)"] = {
335548,
},
["[DNT] Anima Crystal Shard Complete 10"] = {
335551,
},
["Missão Rastreador de Kaletar"] = {
335554,
},
["Cadência de Fujieda"] = {
335558,
383918,
383919,
},
["Pêndulo da Ruína Iminente"] = {
335557,
},
["[DNT] Anima Crystal Shard Complete 11"] = {
335560,
},
["Lança-chakram"] = {
335562,
},
["[DNT] Anima Crystal Shard Complete 12"] = {
335563,
},
["[DNT] Anima Crystal Shard Complete 13"] = {
335565,
},
["Saco de Munições"] = {
335566,
},
["[DNT] Anima Crystal Shard Complete 14"] = {
335568,
},
["[DNT] Anima Crystal Shard Complete 15"] = {
335569,
},
["[DNT] Anima Crystal Shard Complete 16"] = {
335570,
},
["Taxi Path - Beat Boss"] = {
335571,
},
["[DNT] Anima Crystal Shard Complete 17"] = {
335572,
},
["Desaparecer Silvar"] = {
335573,
},
["Taxi Path - Beat Boss Return"] = {
335575,
},
["Vigília do Sábio"] = {
335842,
},
["Rastreador de Missão Ayeleth"] = {
335580,
335585,
},
["Carregando Fonte de Essência"] = {
335581,
},
["[DNT] Anima Crystal Shard Complete 18"] = {
335583,
},
["[DNT] Anima Crystal Shard Complete 19"] = {
335584,
},
["Extermínio Imediato"] = {
335586,
348974,
359383,
},
["[DNT] Anima Crystal Shard Complete 20"] = {
335588,
},
["[DNT] Anima Crystal Shard Complete 21"] = {
335590,
},
["Criação: Patuá da Vivacidade"] = {
335591,
},
["Patuá da Vivacidade"] = {
335593,
335596,
1239928,
},
["Determinação do Berserker"] = {
335597,
},
["Presente Selecionado"] = {
335595,
335807,
},
["Onda de Choque Estremecedora"] = {
335599,
335604,
335637,
335669,
335670,
335676,
335682,
},
["Algibeira de Pólen Chamejante"] = {
335600,
},
["Estilhaço de Vidro Prateado"] = {
335601,
},
["Patuá da Persistência"] = {
335602,
335603,
},
["Criação: Patuá da Persistência"] = {
335605,
},
["Grânulo da Sede de Sangue"] = {
335607,
},
["Fragmento Majestoso de Galhada"] = {
335608,
},
["[DNT] Anima Crystal Shard Complete 22"] = {
335609,
},
["Cápsula de Puro Luar"] = {
335611,
},
["[DNT] Anima Crystal Shard Complete 23"] = {
335613,
},
["[DNT] Anima Crystal Shard Complete 24"] = {
335615,
},
["Drinking Chalice (Sitting) [DNT]"] = {
335617,
},
["Patuá de Bônus 4"] = {
335618,
},
["Patuá da Discórdia"] = {
335619,
338128,
338129,
},
["Ponta de Flecha Serrilhada"] = {
335620,
},
["[DNT] Anima Crystal Shard Complete 25"] = {
335621,
},
["[DNT] Anima Crystal Shard Complete 26"] = {
335622,
},
["[DNT] Anima Crystal Shard Complete 27"] = {
335625,
},
["Patuá do Foco"] = {
335626,
345032,
345034,
345035,
345036,
},
["[DNT] Anima Crystal Shard Complete 28"] = {
335627,
},
["[DNT] Anima Crystal Shard Complete 29"] = {
335628,
},
["Corda de Arco Ensanguentado"] = {
335630,
},
["[DNT] Anima Crystal Shard Complete 30"] = {
335631,
},
["Mira do Causamortis"] = {
335632,
},
["[DNT] Anima Crystal Shard Complete 31"] = {
335634,
},
["[DNT] Anima Crystal Shard Complete 32"] = {
335636,
},
["[DNT] Anima Crystal Shard Complete 33"] = {
335638,
},
["[DNT] Anima Crystal Shard Complete 34"] = {
335639,
},
["[DNT] Anima Crystal Shard Complete 35"] = {
335640,
},
["Sangue da Fera Ressecado"] = {
335643,
},
["Grânulo de Pólen Branco"] = {
335644,
},
["Inseto Perfeitamente Preservado"] = {
335645,
},
["[DNT] Anima Crystal Shard Complete 36"] = {
335647,
},
["[DNT] Anima Crystal Shard Complete 37"] = {
335648,
},
["[DNT] Anima Crystal Shard Complete 38"] = {
335649,
},
["[DNT] Anima Crystal Shard Complete 39"] = {
335650,
},
["[DNT] Anima Crystal Shard Complete 40"] = {
335651,
},
["[DNT] Anima Crystal Shard Complete 41"] = {
335652,
},
["[DNT] Anima Crystal Shard Complete 42"] = {
335653,
},
["[DNT] Anima Crystal Shard Complete 43"] = {
335654,
},
["[DNT] Anima Crystal Shard Complete 44"] = {
335655,
},
["[DNT] Anima Crystal Shard Complete 45"] = {
335656,
},
["[DNT] Anima Crystal Shard Complete 46"] = {
335657,
},
["[DNT] Anima Crystal Shard Complete 47"] = {
335658,
},
["[DNT] Anima Crystal Shard Complete 48"] = {
335659,
},
["[DNT] Anima Crystal Shard Complete 49"] = {
335660,
},
["[DNT] Anima Crystal Shard Complete 50"] = {
335661,
},
["Taxi Path - Shortcut Forward"] = {
335662,
},
["Ativar Atalho Adiante"] = {
335663,
},
["[DNT] Teleport: Waystone"] = {
335665,
},
["Ripped Soul Despawn Cosmetic"] = {
335672,
},
["Batalha Celeste RTC"] = {
335673,
},
["Desagrilhoar"] = {
335683,
},
["Steward Hold Broom (NOT SWEEPING ANIM) - Breakable"] = {
335688,
},
["Pétala de Flor Seca"] = {
335689,
},
["Lançar-reverso outra metade (CRIADOR DEMÔNIO)"] = {
335692,
},
["Descansado"] = {
335693,
},
["Criação: Kit do Ferreiro Kyriano"] = {
335696,
},
["Carregamento Protegido"] = {
335697,
335815,
335819,
},
["Signo das Memórias Assombrosas"] = {
335705,
},
["Viajar ao Conservatório da Rainha"] = {
335702,
},
["Conservatório da Rainha"] = {
335703,
335787,
344292,
344304,
},
["Evocar Condenado"] = {
335709,
335732,
335835,
},
["Seguidor: Citéquio"] = {
335715,
},
["Represália"] = {
335734,
},
["Hound Death Conversation 01"] = {
335722,
},
["Hound Death Conversation 02"] = {
335726,
},
["Hound Death Conversation 03"] = {
335727,
},
["Desaparecimento do Evocador Ausente"] = {
335728,
},
["Enjoo de ânima"] = {
335730,
},
["Lançamento Potencializado"] = {
335735,
335736,
},
["Desconforto"] = {
335738,
},
["Anel de Amizade Gêmeo"] = {
335741,
},
["Seguidora: Teliah"] = {
335742,
},
["Seguidor: Teléthacas"] = {
335743,
},
["Investida Gigantesca"] = {
335744,
335748,
335756,
335761,
396600,
396601,
},
["Grow Aura"] = {
335745,
},
["Evocação de Alma"] = {
335746,
},
["Lasca de Casca Endurecida"] = {
335747,
},
["Summon Memories [DNT]"] = {
335749,
},
["Missile: Summon Memories [DNT]"] = {
335750,
},
["Rolo de Fio"] = {
335754,
},
["Reverberação Sísmica"] = {
335759,
335760,
382956,
},
["Tocando uma Canção"] = {
335763,
},
["Gotícula de Espírito Coalescido"] = {
335766,
},
["Puxão Inexorável"] = {
335767,
},
["Fraturar Alma"] = {
335768,
335794,
335801,
336856,
350022,
350023,
350030,
350033,
350035,
353986,
353987,
353993,
},
["Credit - Gazed into the Mirror [DNT]"] = {
335770,
},
["Cristal de Concentração de Energia"] = {
335771,
},
["Stand Here [DNT]"] = {
335772,
},
["Venthyr Valsador"] = {
335773,
},
["Escudo Implacável"] = {
335774,
335775,
335776,
335777,
335778,
346693,
},
["Batalha"] = {
335780,
336014,
336015,
336016,
1310134,
},
["[DNT] Send Event to Khaliiq"] = {
335782,
},
["Viaje a partir do Conservatório da Rainha"] = {
335786,
},
["Rastreador de Missão de Citéquio"] = {
335788,
},
["Kill Credit: Soulbind with Draven"] = {
335790,
},
["Ping Spell Bunny"] = {
335797,
},
["Rastreador de Missão de Teliah"] = {
335799,
335818,
335830,
335841,
},
["Arremessar Lança Selvagem"] = {
335802,
},
["Carregando Lança Selvagem"] = {
335803,
},
["Tropas de Mograine"] = {
335804,
},
["Bastião da Arconte"] = {
335805,
},
["[DNT] Shielded Charging"] = {
335808,
},
["\"Restless Dreamer\" Second Conversation"] = {
335810,
},
["Ataque Kyriano"] = {
335813,
},
["Anima Ring [DNT]"] = {
335823,
},
["[DNT] Fel Reaver Spawn"] = {
335827,
},
["[DNT] Ping Self"] = {
335828,
356473,
},
["Libertar Mograine"] = {
335829,
},
["Usar Equipamento"] = {
335832,
},
["Kleia Skill 2 (DNT)"] = {
335833,
},
["Kleia Skill 3 (DNT)"] = {
335834,
},
["Cemitério"] = {
335838,
1242218,
},
["Kill Credit: Soulbind with Theotar"] = {
335846,
},
["Quebra de Ilusão"] = {
335848,
335850,
},
["Patuá da Energização"] = {
335849,
},
["Amuleto de Bônus 7"] = {
335854,
},
["Teleporte do Corretor"] = {
335855,
},
["Ride dragon [DNT]"] = {
335860,
},
["Bomba de Larvas"] = {
335865,
335866,
335867,
335869,
335877,
},
["Pedrada de Pecado"] = {
335868,
},
["Quest Complete: Ancient Sinstone [DNT]"] = {
335871,
},
["Esporear Roca"] = {
335876,
},
["Infestação Perdurável"] = {
335881,
340649,
},
["Bater Asas!"] = {
335883,
},
["Retorno de Temel"] = {
335884,
},
["Temel Aura"] = {
335885,
},
["Harmonia Terrana"] = {
382020,
},
["Pós-extensão Sombria"] = {
335887,
},
["Núcleo Marítimo Primevo"] = {
382045,
},
["Voar para Fora da Extensão Sombria"] = {
335890,
},
["Totem das Marés do Andarilho Espiritual"] = {
335892,
404522,
404523,
},
["Concentração Natural de Jonat"] = {
335894,
347815,
},
["Atuadores de Lava Primevos"] = {
335896,
},
["Engolidor de Mensageiros"] = {
335898,
},
["Legado da Bruxa Glacial"] = {
335901,
},
["Avistado!"] = {
335900,
335970,
441129,
},
["Allied Forces [dnt]"] = {
335905,
},
["Cancelar Puxão Inexorável"] = {
335906,
},
["Prato Principal"] = {
335908,
},
["Sobremesa"] = {
335909,
},
["Redemoinho Necrótico"] = {
335918,
},
["Moldagem de Teia"] = {
335919,
},
["Restaurar Teia-de-almas"] = {
335920,
},
["[DNT] Javelin Visual"] = {
335922,
},
["Vínculo de Visgo"] = {
335926,
},
["Espírito de Galinha na Cabeça"] = {
335929,
},
["Julgamento Apurado"] = {
335930,
},
["Pulso Congelante"] = {
335938,
335955,
},
["[DNT] Heraclor Kills a Unit"] = {
335950,
},
["Memória"] = {
335967,
336285,
457305,
457321,
457876,
},
["Poder do Prócer"] = {
335958,
335959,
335961,
361409,
361667,
},
["Cancelar Extensão Sombria"] = {
335964,
},
["Cancel Stand Here [DNT]"] = {
335971,
},
["Evocar Colisão de Barricada"] = {
335973,
},
["Farol da Coragem"] = {
335975,
},
["Coluna Vertebral"] = {
338057,
},
["Evocação do Come-vidas"] = {
335985,
},
["Randomize Guests: Group A [DNT]"] = {
335989,
},
["Randomize Guests: Group B [DNT]"] = {
335990,
},
["Randomize Guests: Group C [DNT]"] = {
335991,
},
["Randomize Guests: Group D [DNT]"] = {
335992,
},
["Encantar Teia-de-almas"] = {
335993,
},
["Tardenelo Molenga"] = {
335994,
335995,
},
["Ira Abrasadora"] = {
336004,
},
["Remove final Barrier - Event [DNT]"] = {
336001,
},
["Ira da Rainha"] = {
336006,
},
["O Penitente"] = {
336009,
},
["Remove: 1 Extra Invitation [DNT]"] = {
336013,
},
["Limpar Batalha"] = {
336017,
},
["Chefe 01 RP Investir contra o Dest"] = {
336023,
},
["Chefe 01 RP Derrubar"] = {
336025,
},
["Ma'nolama"] = {
338058,
},
["Rastreador de Missão de Ispirião"] = {
336035,
},
["Barreira do Oblívio"] = {
336037,
},
["Esfolasa Repulsivo"] = {
1263383,
},
["Rocarne Serrosso"] = {
338052,
},
["[DNT] Create Items"] = {
336049,
},
["Aura: Do Things After Exit Scenario [DNT]"] = {
336050,
},
["Jorro Virulento"] = {
336051,
336056,
},
["Destruir Barricada"] = {
336053,
336634,
},
["Espreitador da Floresta"] = {
336054,
},
["Memórias Enraizadas"] = {
336059,
344931,
344932,
},
["Investida Viscosa"] = {
336061,
336090,
336105,
},
["Ressurgência Magmática da Voz dos Ventos"] = {
336065,
378268,
},
["Pôr na Sacola"] = {
336073,
336260,
338472,
339618,
339680,
339746,
},
["Kaal Statue Stop Intro Conversation"] = {
336081,
},
["Grashaal Statue Stop Intro Conversation"] = {
336089,
},
["Pôr Gormíneo na Sacola"] = {
336092,
336109,
339620,
339621,
},
["[DNT] Summon Abomination"] = {
336094,
},
["Mostra a Grana Aí"] = {
336095,
336198,
},
["Vapores Desconcertantes"] = {
336096,
},
["Bruma-fátua Capturada"] = {
336097,
},
["Matar Abominação"] = {
336099,
336106,
},
["Ping da Barricada"] = {
336100,
},
["Remover Aura Guardiã do Jogador"] = {
336112,
},
["Ofensiva Alanegra"] = {
336114,
336115,
},
["Impacto de Poeira"] = {
336116,
359905,
},
["Potencialização Ritual"] = {
336117,
336119,
1289234,
},
["Carregar Bolsa de Gorm"] = {
336118,
},
["Gormônios"] = {
336123,
},
["Adição"] = {
336124,
},
["Knockerbocker's Wares [DNT]"] = {
336129,
336189,
336274,
},
["Marcando"] = {
336132,
467431,
},
["Onda de Choque Estilhaçante"] = {
336137,
},
["Eu tive um sonho, vou te contar: Cena no Cliente"] = {
336138,
},
["Cuidado com os Sapatos!"] = {
336140,
},
["Andar Tranquilo"] = {
336147,
343296,
},
["Estilo Impecável"] = {
336150,
},
["MM Ativa"] = {
336152,
},
["Pôr Sapo na Mochila"] = {
336156,
},
["Reservas de Draka"] = {
336157,
},
["Serviço Expresso"] = {
336160,
},
["Joyful Aura (DNT)"] = {
336179,
},
["Ingredientes Refinados"] = {
336184,
},
["Nhoc! Nhoc! Nhoc!"] = {
336185,
},
["Chopping (DNT)"] = {
336186,
},
["Presa Solitária"] = {
336190,
336258,
},
["Vitória Indelével"] = {
336191,
336642,
},
["Maestria da Alma - Artífices"] = {
336194,
},
["Maestria da Alma - Arquitetos"] = {
336195,
},
["Maestria da Alma - Tecelões de Ânima"] = {
336196,
},
["Maestria da Alma - Todos"] = {
336197,
},
["Sozinho na Escuridão"] = {
336201,
},
["WAWheelBarrowStand [DNT]"] = {
336202,
},
["[DNT] Ping: Darion Pull"] = {
336205,
},
["[DNT] Pull Player"] = {
336207,
},
["Armadilha de Corretor"] = {
336208,
336209,
},
["Juramento do Soldado"] = {
336210,
336212,
},
["Quest Complete: Faulty Fireworks [DNT]"] = {
336213,
},
["Forma de Duelo"] = {
336236,
},
["Seguidor: Jubilasa"] = {
336220,
},
["Seguidora: Folha-da-tardinha"] = {
336221,
},
["Golpe do Duelista"] = {
336222,
},
["Seguidora: Karynmwylyann"] = {
336223,
},
["Seguidor: Chalkyth"] = {
336224,
},
["Seguidor: Lloth'wellyn"] = {
336226,
},
["Seguidora: Yira'lya"] = {
336227,
},
["Tiro do Duelista"] = {
336234,
},
["Mexericos"] = {
336391,
336457,
},
["Sinal de Agradecimento"] = {
336245,
},
["Alma da Festa"] = {
336247,
},
["Rastreador de Missão de Jubilasa"] = {
336248,
},
["Kill Credit: Wayward Gormling"] = {
336251,
},
["Arremesso de Gosma"] = {
468725,
},
["Rastreador de Missão de Folha-da-tardinha"] = {
336259,
},
["Rastreador de Missão de Karynmwylyann"] = {
336261,
},
["Rastreador de Missão de Chalkyth"] = {
336263,
},
["Aura de Mord'rethar"] = {
336264,
},
["Rastreador de Missão de Lloth'wellyn"] = {
336265,
},
["Concentração Célere"] = {
373474,
},
["Evocar Orbe de Teleporte"] = {
336275,
},
["Recuperação de Memórias"] = {
336278,
},
["[DNT] Set World State: Boss 2"] = {
336280,
},
["[DNT] Player Tier Choice: Boss 2"] = {
336281,
},
["[DNT] Player Tier Choice: Boss 3"] = {
336286,
},
["[DNT] Player Tier Choice: Boss 4"] = {
336287,
},
["[DNT] Player Tier Choice: Boss 5"] = {
336288,
},
["[DNT] Player Tier Choice: Boss 6"] = {
336289,
},
["[DNT] Player Tier Choice: Boss 7"] = {
336290,
},
["[DNT] Player Tier Choice: Boss 8"] = {
336291,
},
["Sinal para Avançar"] = {
336293,
350204,
},
["[DNT] Player Tier Choice: Boss 9"] = {
336294,
},
["[DNT] Player Tier Choice: Boss 10"] = {
336295,
},
["[DNT] Set World State: Boss 3"] = {
336297,
},
["[DNT] Set World State: Boss 4"] = {
336298,
},
["[DNT] Set World State: Boss 5"] = {
336299,
},
["[DNT] Set World State: Boss 6"] = {
336300,
},
["[DNT] Set World State: Boss 7"] = {
336302,
},
["[DNT] Set World State: Boss 8"] = {
336303,
},
["[DNT] Set World State: Boss 9"] = {
336304,
},
["[DNT] Set World State: Boss 10"] = {
336305,
},
["Farinha de Raiz de Semente Selvagem"] = {
336307,
},
["Validated Objectives Completed (DNT)"] = {
336308,
},
["Zayhad Final Credit (DNT)"] = {
336310,
},
["Aranitas Bebês"] = {
336320,
},
["Teleport From Finale Scenario [DNT]"] = {
336324,
},
["Depositar Ânima"] = {
336767,
360537,
360634,
},
["Bounding Shroom [DNT]"] = {
336329,
336330,
336331,
336333,
336335,
336336,
},
["[DNT] Ping Gormlings"] = {
336346,
338487,
339622,
339731,
342118,
342119,
342120,
342121,
},
["Recovering Memories (DNT)"] = {
336353,
},
["Energia Ígnea"] = {
336358,
374031,
},
["Evocar Visgos"] = {
336361,
405589,
405590,
},
["Presente Generoso"] = {
336362,
336378,
},
["Ping Self: Find Rare Mushroom [DNT]"] = {
336363,
},
["Crédito de TP"] = {
336366,
},
["Perk 7: Quest Complete [DNT]"] = {
336368,
},
["Sombras Cauterizantes"] = {
459990,
459992,
},
["Resistência Crítica"] = {
336372,
},
["[DNT] Return Hammer"] = {
336375,
},
["Dar Presente Generoso"] = {
336376,
},
["Negação Perigosa"] = {
336379,
},
["[DNT] Dummy Visual"] = {
336381,
462561,
},
["Cancel Rooted Memories (DNT)"] = {
336386,
},
["Esfera de Essência Selada"] = {
336387,
},
["Peso da Contrição"] = {
336388,
336404,
},
["Evocar: Carrinho de Mão"] = {
336403,
},
["Gossip Blocker [DNT]"] = {
336410,
},
["Qualidade"] = {
336411,
1264994,
1264995,
1265651,
1265652,
1265653,
1265654,
1265655,
1265656,
1265657,
1265658,
1265710,
1265711,
1265712,
},
["A Tocha do Desafio"] = {
336414,
},
["Legendary Crafting - Rune 01 (DNT)"] = {
336419,
},
["Legendary Crafting - Rune 02 (DNT)"] = {
336421,
},
["Legendary Crafting - Rune 03 (DNT)"] = {
336422,
},
["Legendary Crafting - Rune 04 (DNT)"] = {
336423,
},
["Legendary Crafting - Rune 05 (DNT)"] = {
336424,
},
["Legendary Crafting - Rune 06 (DNT)"] = {
336425,
},
["Legendary Crafting - Rune 07 (DNT)"] = {
336426,
},
["Legendary Crafting - Rune 08 (DNT)"] = {
336427,
},
["Legendary Crafting - Rune 09 (DNT)"] = {
336428,
},
["Legendary Crafting - Rune 10 (DNT)"] = {
336429,
},
["Legendary Crafting - Rune 11 (DNT)"] = {
336430,
},
["Legendary Crafting - Rune 12 (DNT)"] = {
336431,
},
["Legendary Crafting - Armor - Boots (DNT)"] = {
336432,
},
["Legendary Crafting - Armor - Bracers (DNT)"] = {
336433,
},
["Legendary Crafting - Armor - Chest (DNT)"] = {
336434,
},
["Legendary Crafting - Armor - Gloves (DNT)"] = {
336435,
},
["Legendary Crafting - Armor - Head (DNT)"] = {
336436,
},
["Legendary Crafting - Armor - Neck (DNT)"] = {
336437,
},
["Legendary Crafting - Armor - Ring (DNT)"] = {
336438,
},
["Legendary Crafting - Armor - Cloak (DNT)"] = {
336439,
},
["Legendary Crafting - Armor - Shoulder (DNT)"] = {
336440,
},
["Legendary Crafting - Armor - Waist (DNT)"] = {
336441,
},
["Acender a Chama do Desafio"] = {
336442,
},
["Legendary Crafting - Armor - Pants (DNT)"] = {
336443,
},
["Baluarte de Maldraxxus"] = {
336449,
336450,
336451,
357426,
357427,
357428,
},
["Fúria Interior"] = {
336452,
},
["Credit - Asked for Transport to Mushroom Ring [DNT]"] = {
336455,
},
["[DNT] Replace Hammer"] = {
336459,
},
["Met Marasmius (DNT)"] = {
336462,
},
["Credit - Met Marasmius [DNT]"] = {
336464,
},
["Convocação de Aperto Congelado"] = {
336468,
},
["[DNT] Slime Trigger"] = {
336474,
},
["Credit Eligible"] = {
336476,
},
["Dissolução de Entrada"] = {
336481,
336553,
358125,
447249,
1223872,
1301414,
},
["Atmosfera da Corte"] = {
336483,
336484,
},
["Cinzas de Ossos de Morto-vivo"] = {
336485,
},
["On the Island (DNT)"] = {
336487,
},
["Vela Consagrada"] = {
336489,
},
["Tributo e Humor dos Convidados"] = {
336490,
},
["Pontuação Total"] = {
336491,
},
["Flor de Fogo Seca"] = {
336492,
},
["Folha Caída Imaculada"] = {
336493,
},
["Credit - Got Compost [DNT]"] = {
336495,
},
["Destinos Interligados"] = {
336496,
},
["[DNT] Periodic Dummy Ping"] = {
336500,
},
["Quest Complete: Court Gossip [DNT]"] = {
336503,
},
["[DNT] Dummy Ping"] = {
336504,
340859,
350759,
350781,
460235,
465263,
467038,
1219693,
1221651,
1221656,
1221667,
1224347,
1224402,
1224518,
1250001,
},
["Tutorial Scenario Start [DNT]"] = {
336510,
},
["Criar Garrafa"] = {
336511,
},
["Quest Complete: Blob of Slime [DNT]"] = {
336513,
},
["Bagata Menor"] = {
336519,
},
["Talho Imperdoável"] = {
336515,
},
["Acha Rúnica Maldraxxi"] = {
336516,
},
["Teste de Cura/Dano Críticos Aumentados em 50%"] = {
336518,
},
["10% do dano de crítico da Seta Sombria - modificador de %"] = {
336521,
},
["Propulsão Gélida"] = {
336522,
378433,
},
["Quest Complete: Cluster of Seeds [DNT]"] = {
336523,
},
["Cancelar Bagata Menor"] = {
336525,
},
["Golpes Calculados"] = {
336526,
},
["Deslocamento Cronomágico"] = {
336545,
},
["Cajado Rúnico Maldraxxi"] = {
336546,
346551,
},
["Vitralvo Consagrado"] = {
336549,
},
["Lâmina Rúnica Maldraxxi"] = {
336550,
},
["Conduíte Anímico"] = {
336551,
336555,
},
["Olhar Purificante"] = {
336559,
336561,
},
["Jato Devorador"] = {
336599,
337495,
358118,
},
["Ânima Abrasadora"] = {
336563,
},
["Martelo da Purificação"] = {
336566,
},
["Mordida de Gelo"] = {
336569,
},
["Ira Íntegra"] = {
336578,
},
["Bug - Track target in channel issue"] = {
336594,
},
["Ofensiva Coordenada"] = {
336598,
336602,
},
["Desbloquear Conduíte"] = {
336604,
},
["Disparo Medonho"] = {
336605,
},
["Arco Medonho"] = {
336611,
},
["Correia de Couro Desgastado"] = {
336612,
},
["Proteção do Inverno"] = {
336613,
382424,
},
["Brasa Escurecida"] = {
336615,
336619,
},
["Vínculo de Xuen"] = {
336616,
345690,
392986,
393058,
},
["Temporizador da Corte das Brasas"] = {
336617,
336620,
336622,
336623,
},
["Baluarte da Lealdade"] = {
336618,
336621,
},
["9.0 Carregar Carretel de Linha de Maldraxxus"] = {
336624,
},
["Tomo dos Dominados"] = {
336625,
},
["Evocar Carretel de Cordelâmina"] = {
336627,
},
["Arma de Haste Eterna"] = {
336628,
336629,
},
["Sopro Aterrador"] = {
336632,
336637,
336638,
342330,
},
["Fenda Devoradora"] = {
336641,
336833,
336835,
337493,
337497,
358093,
440311,
440314,
440315,
440316,
440317,
454783,
},
["Sextante Calibrado"] = {
336643,
},
["Evocar Colisão de Baluarte de Esqueleto"] = {
336645,
},
["Medo da Perda"] = {
336652,
},
["Provação: Mortino Maluco"] = {
336655,
},
["Saída de Fênix Renascida"] = {
336658,
},
["Comando: Alvoroço"] = {
336659,
},
["Um Novo Amigo"] = {
336665,
},
["[DNT] Torch Activated"] = {
336670,
336682,
336683,
336684,
336685,
},
["Interact - Grouper [DNT]"] = {
336672,
},
["[DNT] Summon Trap"] = {
336673,
362598,
},
["Provação: Athanos"] = {
336675,
},
["Chá Formal de Estefano"] = {
336681,
},
["Needs Tea [DNT]"] = {
336690,
},
["Struggling Fish [DNT]"] = {
336691,
},
["Aprender Forma da Alma"] = {
336692,
},
["Estandarte de Desafio"] = {
336694,
},
["Promovido"] = {
336695,
340344,
},
["Lançamento Reverso: Desafio (JDA)"] = {
336696,
336698,
340347,
},
["Duelo Casual"] = {
336697,
},
["Maintain: Moonberry [DNT]"] = {
336699,
},
["Summon: Moonberry [DNT]"] = {
336700,
353106,
},
["Cancel Maintain Moonberry [DNT]"] = {
336701,
},
["Receber Dádiva"] = {
336703,
336704,
337624,
},
["Não Interagível"] = {
336705,
},
["No Guard Gossip [DNT]"] = {
336706,
},
["Evocar Rastejantes"] = {
336709,
},
["Livro de Rituais"] = {
336717,
336718,
336719,
},
["Ritual da Decomposição"] = {
436844,
},
["Credit - Got Large Candle Stub [DNT]"] = {
336723,
},
["Credit - Got Small Candle Stub [DNT]"] = {
336724,
},
["Credit - Got Candle Drip [DNT]"] = {
336725,
},
["Flecha Imbuída"] = {
336728,
},
["Equilíbrio Elemental"] = {
336731,
336732,
336733,
347348,
347349,
378271,
378272,
378273,
378274,
378275,
378277,
},
["Elementos Profundamente Enraizados"] = {
378270,
},
["Instrumentos de Caça do Rosarães"] = {
336744,
378759,
378761,
},
["Sino Elísio Silencioso"] = {
336750,
},
["Lança Selvagem"] = {
336753,
336754,
},
["Vincular Manifestação"] = {
336756,
},
["Restauração Eriçada"] = {
336757,
},
["Cajado de Sarça"] = {
336760,
},
["Vínculo de Jade"] = {
336773,
388031,
},
["Summon Devourer [DNT]"] = {
336776,
},
["Surto Aterrador"] = {
336777,
},
["[DNT] Glutharn's Chest Locked"] = {
336781,
},
["Cancel Slaughter Ping"] = {
336785,
},
["Placement Visual"] = {
336786,
},
["Mordretha Spawn RP Aura"] = {
336793,
},
["Fluxo Imobilizador"] = {
336796,
336797,
336799,
},
["Táxi para o Topo"] = {
336800,
342640,
},
["Scenario Completed [DNT]"] = {
336802,
},
["Ejeção Instável"] = {
1236932,
},
["Garras Escarpadas"] = {
336810,
},
["Brumas Resplandecentes"] = {
336812,
388020,
},
["Equipamento Danificado"] = {
336814,
},
["Catalyst Beam Visual"] = {
336815,
},
["Comando Atroz"] = {
378743,
},
["Cascata Infernal"] = {
336821,
},
["Picada de Naja do Ardilante"] = {
336826,
},
["Esmagamento Debilitante"] = {
336834,
1236957,
},
["[DNT] Generic - Flying Kyrian Channel Omni Special"] = {
336836,
},
["Ysera Bombing Run (DNT)"] = {
336840,
},
["Fendas Vis"] = {
336842,
336843,
344858,
344860,
344861,
344863,
},
["Presas Perfurantes do Caçador de Rylaks"] = {
336845,
},
["Imagem Conjurada"] = {
336846,
},
["Glaive Collection (DNT)"] = {
336847,
},
["Arqueologia 9.0 - Poder"] = {
336848,
},
["Concentração Real da Garra da Águia"] = {
336851,
389449,
389450,
},
["Ingredientes Fortificantes"] = {
336853,
336874,
},
["Colapso Devorador"] = {
345636,
},
["Ping Tender"] = {
336855,
},
["Espião Possuído"] = {
336860,
},
["Núcleo de Abominação Pulsante"] = {
336864,
336871,
},
["Tiros Sobretensos"] = {
336869,
391559,
391561,
},
["Ardil do Espreitador de Serpentes"] = {
378888,
},
["Prodígio Arcano"] = {
336873,
},
["Send Event: Mortal Soul Image [DNT]"] = {
336876,
},
["Send Event: Winter Queen Image [DNT]"] = {
336877,
},
["Segredos da Vigília Alerta"] = {
336892,
},
["Empower Area (soulshape) [DNT]"] = {
336883,
},
["Dormência Prolongada"] = {
336884,
336887,
},
["Precisão Etérea"] = {
336886,
383782,
},
["Acrobacia Estonteante"] = {
336890,
336891,
},
["Gêmeos da Sacerdotisa do Sol"] = {
373466,
},
["Marca do Franco-atirador"] = {
336898,
},
["Quélara, a Muralha Laminada"] = {
336905,
336906,
},
["Fragmentos de Osso do Açougueiro"] = {
336908,
347827,
},
["O Arauto da Festa"] = {
336909,
},
["Adventures Debug - Revendreth"] = {
336944,
336989,
},
["Adventures Debug - Bastion"] = {
336954,
338323,
},
["Vulcão Ativo"] = {
336956,
337188,
337198,
337199,
338289,
},
["Vulcões Adormecidos"] = {
336957,
},
["Vulcão Adormecido"] = {
336958,
},
["Adventures Debug - Ardenweald"] = {
336959,
338350,
},
["Armadilha Vinculadora"] = {
336971,
336975,
},
["Gritos Sobrenaturais"] = {
346652,
},
["Chãos Gélidos"] = {
336973,
},
["Soul Warden Spell Visual"] = {
336985,
337016,
337017,
337018,
},
["Disciplina do Bosque"] = {
336992,
},
["Update Timers [DNT]"] = {
336993,
},
["Dádiva do Lich"] = {
336999,
},
["[DNT] Absorption Complete FX"] = {
337004,
},
["Agarrão Poderoso"] = {
337006,
337679,
337711,
341713,
},
["Sono da Sonhadora"] = {
337014,
},
["Entrada no Veículo de Biguilim"] = {
337019,
337740,
337895,
},
["[DNT] Cosmetic - Purity Beam 01"] = {
337022,
},
["[DNT] Cosmetic - Purity Beam 02"] = {
337023,
},
["[DNT] Bron Vehicle"] = {
337025,
343529,
},
["[DNT] Cosmetic - Purity Beam 03"] = {
337033,
},
["(DNT) Mikanikos FX Aura"] = {
337034,
344027,
},
["[DNT] Cosmetic - Lysonia Beam 01"] = {
337035,
},
["Vórtice de Ânima"] = {
344443,
344447,
},
["[DNT] Generic - Kyrian Beam Channel on Stalkers"] = {
337040,
},
["Conhecimento do Ritualista"] = {
337041,
},
["Relíquia de Sinergia Demoníaca"] = {
337060,
},
["Ira dos Ascendidos"] = {
337058,
},
["Habilidade de Classe dos Venthyr"] = {
337059,
},
["Veto de Acesso à Área"] = {
337062,
},
["Excisão"] = {
337071,
1307498,
},
["Simpatia de Mikâniko"] = {
337076,
},
["Estima de Mikâniko"] = {
337077,
},
["Transferência Veloz"] = {
337078,
},
["Bênção de Mikâniko"] = {
337080,
},
["Credit - Convinced Nadjia[DNT]"] = {
337081,
},
["Cosmetic FX"] = {
337083,
337094,
},
["Técnica Acrobática"] = {
337084,
},
["Malícia Sifonada"] = {
337087,
},
["Simpatia de Lunamora"] = {
337091,
},
["Estima de Lunamora"] = {
337092,
},
["Cor"] = {
337093,
},
["Bênção de Lunamora"] = {
337095,
},
["Renovação do Sol Nascente"] = {
337099,
},
["Tempestade de Ânima"] = {
366233,
},
["Cerveja Escaldante"] = {
337119,
383698,
},
["Ira Maléfica"] = {
337125,
387013,
387014,
},
["Criocongelamento"] = {
337123,
382292,
},
["Criar Bilhete"] = {
337127,
},
["Novo Recruta"] = {
342978,
343512,
343515,
},
["Provação: Équitra"] = {
337133,
},
["Efervescência Celestial"] = {
337134,
},
["Potencial Implosivo"] = {
337139,
},
["Energia Redirecionada"] = {
337136,
},
["Chamado Medonho do Inquisidor Sombrio"] = {
337142,
342997,
},
["Amuleto de Eurídea"] = {
337150,
},
["Simpatia da Condessa"] = {
337145,
},
["Estima da Condessa"] = {
337147,
},
["Bênção da Condessa"] = {
337148,
},
["Concentração Inquietante"] = {
337154,
337155,
384042,
384043,
},
["Volcano Cosmetic"] = {
337158,
},
["Núcleo Ardente da Tormentaranha"] = {
337161,
},
["Profundezas da Insanidade"] = {
337162,
383922,
},
["Evocar Mesa do Suturador"] = {
337165,
},
["Loucura dos Azj'Aqir"] = {
337170,
387400,
387409,
387413,
387414,
},
["Quest Complete: Ember Court Scenario [DNT"] = {
337171,
},
["Recipiente dos Intentos Malévolos"] = {
337173,
},
["Credit - Recruiting Poster Placed [DNT]"] = {
337174,
},
["Sou um Pássaro"] = {
337179,
},
["Cancelar Sou um Pássaro"] = {
337181,
},
["Arena Boss - Plague Doctor Spawn Cosmetic"] = {
337185,
},
["Arena Boss - Necromancer Spawn Cosmetic"] = {
337186,
},
["Habilidade de Classe dos Kyrianos"] = {
337187,
},
["Habilidade de Classe dos Necrolordes"] = {
337190,
},
["Habilidade de Classe dos Feérios Noturnos"] = {
337191,
339043,
},
["Marca do Magus"] = {
337192,
},
["Cosmetic - Rune Lock (DNT)"] = {
337195,
},
["Enchente Arcana"] = {
337202,
},
["Lança do Banimento"] = {
337207,
},
["[DNT] Equip Deep Echo Trident"] = {
337208,
},
["Rapidez Derretida"] = {
337211,
337277,
},
["Screen FX"] = {
337213,
},
["Ping First Cave Clones"] = {
337216,
},
["Cosmetic Wall Busting"] = {
337219,
337233,
337236,
},
["Pacificação Parasitária"] = {
337220,
337235,
},
["Evocar Alma Semienterrada"] = {
337222,
},
["Warlord Boss - PvP Mechanic - Winner Emote"] = {
337223,
},
["Acrescência Flamejante"] = {
337224,
},
["Sussurro de Yu'lon"] = {
337267,
337268,
388038,
388040,
388044,
},
["Adventures Debug - All"] = {
337229,
},
["Warlord Boss - PvP Mechanic - Loser Emote"] = {
337230,
},
["Adventures Debug - Maldraxxus"] = {
337232,
341313,
},
["Cancel Phase Shift & Cancel Bird"] = {
337234,
},
["Conectando"] = {
337237,
337385,
337391,
337396,
},
["Soulshaped Audience [dnt]"] = {
337239,
},
["Astúcia do Arquimago"] = {
337240,
},
["Chi Nutrimental"] = {
337241,
387765,
},
["REUSE ME [DNT]"] = {
337243,
},
["Evocar Alexandros Mograine"] = {
337245,
},
["Bloqueador de Gelo"] = {
337248,
342056,
},
["Incapacitação Parasitária"] = {
337249,
337251,
},
["Passo Evasivo"] = {
337250,
},
["Dominação Parasitária"] = {
337253,
337255,
},
["Estátua da Legião de Pedra (Masculino)"] = {
337256,
},
["Tormenta do Arauto da Luz"] = {
383396,
383427,
423591,
},
["Andar Com o Boi"] = {
337264,
},
["Initial Spawns [DNT]"] = {
337266,
},
["Brawling Flame <NYI>"] = {
337271,
},
["Mordretha Floor Test"] = {
337274,
},
["[DNT] Aura of Darkness"] = {
337281,
337284,
},
["Adicionar Verificador"] = {
337283,
},
["Golpear com Clareza"] = {
337286,
},
["Último Barrilete do Malte do Trovão"] = {
383707,
},
["Summon Covenant Ability Bunny"] = {
337289,
},
["Despejo Poderoso"] = {
337994,
},
["Capacitor do Último Imperador"] = {
392989,
1248213,
},
["Lúpulo de Tutano"] = {
337295,
392987,
},
["Toque Fatal"] = {
394123,
450832,
},
["Deleite do Invocador"] = {
388661,
},
["Reflexos Imbuídos"] = {
337301,
},
["Desprezo Cruel"] = {
337302,
383885,
},
["Caminho dos Feérios"] = {
337303,
},
["Kill Credit: Soulbind with Niya"] = {
337306,
},
["Praga Necrótica"] = {
337308,
337309,
337321,
},
["Credit - Sootible Hat [DNT]"] = {
337314,
},
["Summon Covenant Ability Aura"] = {
337320,
},
["Runecarver Break Free (DNT)"] = {
337325,
},
["Efeito de Círculo"] = {
337330,
338839,
},
["Cancelar Efeito de Círculo"] = {
337331,
},
["Palma do Tigre Veloz"] = {
337332,
393049,
},
["Raiva Entrópica"] = {
337333,
},
["Beira-céu de Cascais"] = {
337340,
344021,
358759,
},
["Exaustão de Beira-céu"] = {
337341,
},
["Surra Tripla"] = {
337349,
},
["Matriz Hexagonal"] = {
337355,
},
["Provação: Calístene"] = {
337360,
},
["Farpa da Morte"] = {
337364,
337369,
337480,
339350,
339352,
339354,
339355,
},
["Mansidão"] = {
337363,
348242,
},
["Núcleo de Centurião Inerte"] = {
337367,
},
["[DNT] Death Missile"] = {
337370,
342157,
},
["Faedro Derretido"] = {
337374,
},
["[DNT] Charged Core"] = {
337375,
},
["Carregar Unidade"] = {
337376,
},
["Fada Vibrante"] = {
337378,
},
["Fada Murcha"] = {
337379,
},
["[DNT] Unlock Ansid's Cage"] = {
337384,
},
["Aprender Moldacarne"] = {
337388,
},
["Falar com a Usurpadora Simona na Torre da Muralha Negra"] = {
337390,
},
["Credit: Examine Elder (Backup)"] = {
337393,
},
["Fendas Anímicas"] = {
344856,
},
["Credit: \"Granny\" Slain (Backup)"] = {
337398,
},
["Credit: \"Nelwyn\" Confronted (Backup)"] = {
337400,
},
["Credit: Mire Tricksters Slain (Backup)"] = {
337401,
},
["Credit: Found Tirna Vaal (Backup)"] = {
337404,
},
["Abraço da Florescência Drusta"] = {
337405,
},
["Compartilhamento de Vida"] = {
337407,
337411,
455359,
455360,
},
["Credit: Continued Down Road 1 (Backup)"] = {
337409,
},
["Credit: Speak With Upset Sylvar (Backup)"] = {
337410,
},
["Queda de Gelo"] = {
337415,
},
["Raiva Sombrafarpa"] = {
337419,
},
["Guia Recrutado"] = {
337421,
},
["[DNT] Give Currency"] = {
337423,
},
["AICast: Queue [DNT]"] = {
337424,
},
["Avaliar Matriz"] = {
337425,
337572,
337573,
337574,
340865,
},
["Pontas de Flecha Brutas"] = {
337426,
},
["Fardo de Pontas de Flecha de Espreitador"] = {
337427,
},
["[DNT] Bron Vehicle Cancel"] = {
337428,
},
["Resgatar Cativos"] = {
337442,
},
["Chefe Aprisionado"] = {
337443,
},
["AICast: Queue (Tutorial) [DNT]"] = {
337447,
},
["Credit (DNT)"] = {
337449,
344959,
345941,
457956,
467577,
468056,
},
["Trapped FX"] = {
337453,
},
["Devorar Flor"] = {
337457,
},
["Evocar: Coletor da Poça de Lodo"] = {
337461,
},
["Efeito de Aparecimento"] = {
337464,
350934,
},
["Lança Estilhaçante - Convo 01"] = {
337468,
},
["Lança Estilhaçante - Convo 02"] = {
337469,
},
["Lágrima da Manhã"] = {
387991,
},
["Brotos Farpantes"] = {
337478,
337479,
339349,
},
["Equipamentos de Batalha de Xuen"] = {
392993,
},
["Ignição de Jade"] = {
392979,
},
["Provação: Azaruux"] = {
337488,
},
["Batida Aniquiladora"] = {
337491,
},
["Empurrando Carrinho de Mão"] = {
337498,
344651,
348014,
},
["Solicitar pausa"] = {
337499,
},
["Vara na Roda"] = {
337500,
},
["Don't Show Spear [DNT]"] = {
337503,
},
["Angústia Coletiva"] = {
390152,
},
["Taste Test"] = {
337505,
},
["Toast: Crasher 1 (Bar Fill) [DNT]"] = {
337507,
},
["Lanterna de Luz Ardente"] = {
337512,
},
["Complete: Event (Normal) [DNT]"] = {
337514,
},
["Complete: Event (Elite) [DNT]"] = {
337515,
},
["Lanterna de Fogo Perene"] = {
337517,
},
["Ideia Inesperada"] = {
337518,
},
["Toast: Crasher 1 (Boss) [DNT]"] = {
337519,
},
["Toast: Crasher 2 (Boss) [DNT]"] = {
337521,
},
["Toast: Crasher 2 (Bar Fill) [DNT]"] = {
337522,
},
["Toast: Crasher 3 (Boss) [DNT]"] = {
337523,
},
["Toast: Crasher 3 (Bar Fill) [DNT]"] = {
337524,
},
["Toast: Crasher 4 (Boss) [DNT]"] = {
337525,
},
["Toast: Crasher 4 (Bar Fill) [DNT]"] = {
337526,
},
["Toast: Crasher 5 (Boss) [DNT]"] = {
337527,
},
["Toast: Crasher 5 (Bar Fill) [DNT]"] = {
337528,
},
["Potencialização de Meio-gigante"] = {
345871,
},
["Holding Mug [DNT]"] = {
337533,
345982,
},
["Bênção do Clarão Sombrio"] = {
350726,
389708,
391345,
},
["Cartola Supimpa"] = {
337535,
},
["Swimsuit [DNT]"] = {
337536,
},
["Muck Jump Visuals [DNT]"] = {
337537,
},
["Delay Toggle (5 Min) [DNT]"] = {
337538,
},
["Bandeira Fora da Lei"] = {
337540,
},
["Fortificação de Chama Vil"] = {
337546,
389705,
393009,
},
["Teoria do Caos"] = {
389687,
390195,
},
["Boneca Fidedigna"] = {
337554,
},
["Boneca Rosa"] = {
337555,
},
["Raiva Derretida"] = {
337557,
},
["Lâminas Caóticas"] = {
337567,
408122,
},
["Energia de Chi"] = {
337571,
393057,
},
["Nova Fada"] = {
337575,
342612,
342613,
345434,
345685,
},
["Zelador de Fadas"] = {
337582,
},
["Hold Chalice(Fancy) - Venthyr [DNT]"] = {
337584,
346009,
},
["A Proteção Pétrea"] = {
337585,
337590,
347962,
347963,
357524,
357525,
},
["Teleport to Target (Object) [DNT]"] = {
337593,
},
["Uivo Pesadelar"] = {
337635,
},
["[DNT] Channel Necromancy Omni"] = {
337602,
342326,
},
["Explosivo de Ansídio"] = {
337605,
},
["Carga Armada"] = {
337606,
},
["Aficionado por Ânima"] = {
337607,
},
["Protected From Light [DNT]"] = {
337609,
},
["Carga de Demolição"] = {
337610,
},
["Uivador Errático"] = {
337613,
348027,
356914,
},
["Filactério da Dor"] = {
337618,
},
["Escudo Kyriano Polido"] = {
337619,
},
["Forma Instável"] = {
337620,
347980,
378965,
1277301,
},
["Escudo Kyriano Manchado"] = {
337621,
},
["[DNT] Vehicle Cancel and Reapply"] = {
337623,
},
["Escudo Kyriano Reforjado"] = {
337626,
},
["Poder: Dor"] = {
337627,
337692,
},
["Filactério do Sofrimento"] = {
337628,
},
["Poder: Sofrimento"] = {
337630,
337693,
},
["Filactério da Morte"] = {
337632,
},
["Poder: Morte"] = {
337634,
337695,
},
["Filactério da Destruição"] = {
337636,
},
["Poder: Destruição"] = {
337637,
337696,
},
["Embalo da Vanguarda"] = {
345046,
383314,
416869,
},
["Sorte do Finnan"] = {
337639,
},
["Weaken [DNT]"] = {
337642,
},
["Farinha de Osso Quebradiço"] = {
337645,
337646,
},
["Geração de Energia"] = {
337652,
},
["Resiliência dos Tirnenns"] = {
337654,
},
["O Quinto Crânio"] = {
337657,
337658,
352065,
352067,
357839,
357840,
357841,
},
["Drust Vacuum (DNT)"] = {
337660,
},
["Imagem Translúcida"] = {
337661,
337662,
373446,
373447,
},
["Exposto ao Perigo"] = {
337666,
},
["Summon: Gargoyle [DNT]"] = {
337669,
},
["Execução Inescapável"] = {
337677,
},
["Movimentos Graciosos"] = {
337678,
390620,
},
["Julgamento do Magistrado"] = {
337682,
},
["Realimentação Fragmentada"] = {
337686,
},
["Teleporte: Nível Superior"] = {
337688,
},
["Teleporte: Nível Inferior"] = {
337689,
},
["Linked Wormhole Cosmetics"] = {
337702,
},
["Resiliência Gelada"] = {
337704,
},
["Diálogo de Yero"] = {
337706,
},
["[DNT] Despawn Dredgers"] = {
337708,
337713,
},
["Alma Caridosa"] = {
337715,
373452,
},
["Presa Furacórdia"] = {
337719,
337720,
348048,
348049,
},
["Cosmetic - UseStanding Breakable (Revendreth Anima, 3 sec Duration)"] = {
337722,
},
["Cosmetic - Settle Cast"] = {
337725,
},
["Expulsão Carregada"] = {
337726,
},
["Amuleto de Laceração de Kerim"] = {
337728,
},
["Orbe Ionizado"] = {
337730,
},
["Cosmetic Aura Opened"] = {
337731,
},
["Cosmetic Deposit Anima"] = {
337732,
},
["Leque da Desolação"] = {
337735,
337758,
337769,
337975,
346723,
346724,
346725,
},
["[DNT] Taming Complete"] = {
337736,
},
["[DNT] Place Runic Keystone"] = {
337737,
},
["Combo do Quebrador de Pedras"] = {
337739,
339645,
},
["Dilúvio Torpe"] = {
337743,
1286461,
1286464,
},
["Enxofre Abrasador"] = {
337745,
337753,
337755,
337760,
337761,
},
["Inspiração da Luz"] = {
337748,
373450,
},
["Atrator de Fantom Fraturado"] = {
337750,
},
["[DNT] Flayedwing Taxi"] = {
337751,
},
["Domando o Esfolasa"] = {
337752,
},
["[DNT] Begin Taming"] = {
337759,
},
["Poder aos Outros"] = {
337762,
},
["Carapaça Reforçada"] = {
337764,
},
["Invólucro de Atrator Reforçado"] = {
337765,
},
["Patuá da Rapidez"] = {
337794,
338384,
},
["Anima Diverter Visual State"] = {
337771,
337772,
337773,
337774,
},
["Inflorescência da Nascente do Sol"] = {
392907,
398901,
},
["Tornar-se Kyriano"] = {
337779,
360992,
},
["Tornar-se Necrolorde"] = {
337781,
361033,
},
["Tornar-se Venthyr"] = {
337782,
361039,
},
["Tornar-se Feério Noturno"] = {
337784,
361041,
},
["Transformação Dolorosa"] = {
337786,
372991,
},
["[DNT] Energy Level Tracking"] = {
337788,
},
["Corte Rente"] = {
337791,
},
["Cabeça Cheia de Cabelo"] = {
337792,
},
["Fonte de Almas"] = {
337793,
},
["Gel pra Trás"] = {
337795,
},
["Espetim"] = {
337796,
},
["Tapar"] = {
337797,
},
["Torso à Mostra"] = {
337798,
},
["Efeitos do Espreitador Moraa"] = {
337799,
},
["Camiseta de Manga Curta"] = {
337800,
},
["Camisa de Manga Longa"] = {
337801,
},
["Pigmento Preto"] = {
337802,
},
["Pigmento Azul"] = {
337803,
},
["Pigmento Verde"] = {
337804,
},
["Pigmento Vermelho"] = {
337805,
},
["Corante de Pigmento Azul"] = {
337806,
1268984,
1269226,
},
["Corante de Pigmento Verde"] = {
337807,
1268985,
1269230,
},
["Corante de Pigmento Roxo"] = {
337808,
1269057,
1269231,
},
["Torturar Alma"] = {
337809,
338063,
},
["Corante de Pigmento Vermelho"] = {
337810,
1268998,
1269229,
},
["Quebrassombra, a Aurora do Sol"] = {
337815,
},
["Quadrante Norte"] = {
337813,
},
["Quadrante Leste"] = {
337814,
},
["Quadrante Sul"] = {
337817,
},
["Quadrante Oeste"] = {
337818,
},
["Conjurar Vulto"] = {
337821,
},
["Frio Acelerado"] = {
337822,
},
["Crowd (DNT)"] = {
337823,
344879,
350802,
359966,
},
["[DNT] Taming Step Credit"] = {
337826,
},
["Assustado e Panicado"] = {
337827,
},
["[DNT] Announce Soothe"] = {
337828,
},
["[DNT] Announce Hold"] = {
337829,
},
["[DNT] Announce Praise"] = {
337830,
},
["Bata as Asas"] = {
337832,
},
["Talvez Dê Certo"] = {
337833,
},
["[DNT] Successful Remove Aura Visual"] = {
337834,
},
["Segurar Firme"] = {
337837,
356151,
},
["Baluarte da Fúria Íntegra"] = {
337848,
386652,
386653,
},
["Quadrante Central"] = {
337860,
},
["Preparar Quadrantes"] = {
337861,
},
["Estratagema de Flanqueamento"] = {
337862,
337864,
337866,
338156,
},
["Soulkeeper Exit (DNT)"] = {
337863,
},
["[DNT] Despawn Dredger"] = {
337867,
},
["Controlar Dispositivo"] = {
337868,
337882,
338014,
343350,
},
["Vanish (DNT)"] = {
337869,
337871,
},
["Evocar Dárion"] = {
337870,
},
["Missão Mundial de Dragador Cumprida"] = {
337873,
},
["Aniquilador Caótico"] = {
337875,
},
["Aplicando \"Arma Secreta\""] = {
337877,
},
["Estado de Fluidez de Combate"] = {
337883,
},
["Peste Definhante"] = {
337884,
},
["Ativando Medidas de Controle"] = {
337885,
},
["[DNT] Bron Spawn Spell"] = {
337886,
},
["[DNT] Send Event: Fight Lost"] = {
337888,
},
["[DNT] Teleport Safety"] = {
337890,
344643,
344648,
},
["Penitência Veloz"] = {
337891,
},
["Corta-estripa"] = {
337893,
337894,
},
["Anímato de Estígia"] = {
337896,
},
["Carregado de Estígia"] = {
337897,
},
["Existência Fugaz"] = {
337899,
337904,
},
["Cicatrizes Caóticas"] = {
337901,
337902,
337903,
},
["Portal do Corretor"] = {
337905,
},
["Estratagema de Formação Estreita"] = {
337907,
337910,
337911,
338153,
},
["Zumbificação Aprimorada"] = {
337912,
},
["[DNT] Generic - Flying Kyrian Channel - ReadySpell Anim"] = {
337913,
},
["Recomposição Focalizada"] = {
337914,
337939,
},
["Evocar Cobaia"] = {
337915,
},
["Ping Dreamweaver [DNT]"] = {
337917,
},
["Melancolia Instável"] = {
337919,
337920,
337922,
},
["Lacração"] = {
338056,
},
["ALERTA: Instabilidade de Controle"] = {
337931,
},
["Complete [DNT]"] = {
337932,
},
["Golpe Erradicante"] = {
337934,
337936,
},
["Forma Claudicante"] = {
337938,
337940,
337942,
348043,
348044,
348045,
},
["Voar para Tresmálium"] = {
337944,
},
["Palavras Ressonantes"] = {
337947,
},
["Credit - Activated Right Pylon [DNT]"] = {
337949,
},
["Credit - Activated Left Pylon [DNT]"] = {
337951,
},
["Fome de Carne"] = {
337952,
},
["Recuperação Mental"] = {
337954,
},
["Credit - Activated Center Pylon [DNT]"] = {
337955,
},
["Voar para as Galerias Ferais"] = {
337962,
},
["Proteção Astral"] = {
337964,
},
["[DNT] Set World State: Soulbind Selection"] = {
337965,
},
["Ascensão Corajosa"] = {
337966,
},
["Feixe de Hiperluz"] = {
337967,
},
["Ossos Endurecidos"] = {
337972,
},
["Águas Refrescantes"] = {
337974,
378211,
393905,
},
["Credit - Got Emeni's Remains [DNT]"] = {
337976,
},
["Evocar Litonato"] = {
337977,
},
["[DNT] Generic - Kyrian Beam Channel (No Aura Cancels)"] = {
337978,
},
["Transfusão Purulenta"] = {
337979,
},
["Aceitar a Morte"] = {
337980,
},
["Credit - Placing Emeni's Remains [DNT]"] = {
337983,
},
["Gelo Eterno"] = {
337988,
376938,
},
["Malha Aérea"] = {
337990,
},
["First Real Scenario Done [DNT]"] = {
337991,
},
["Cancel Flower Conversation [DNT]"] = {
337999,
},
["Furtividade de Xennir"] = {
338006,
},
["Surto Derretido"] = {
338010,
},
["Raio Absorvente"] = {
338016,
},
["Derrapada Faiscante"] = {
338017,
338112,
338114,
},
["Evocar Bron"] = {
338021,
338132,
},
["Pó de Mariposa Irritante"] = {
338024,
},
["Flecha de Fumaça"] = {
338031,
338032,
},
["[DNT] Kalisthene Cleanup"] = {
338034,
},
["Corpo de Constructo: \"Felipe Ferro\""] = {
338037,
},
["Véu Nebuloso"] = {
338038,
},
["Corpo do Constructo: \"Guilhotina\""] = {
338039,
},
["Corpo do Constructo: \"Sabrina\""] = {
338040,
},
["Corpo do Constructo: \"Naxx\""] = {
338043,
},
["Luz da Semente de Ânima"] = {
338045,
},
["Amarras do Bem-estar"] = {
338046,
342173,
},
["Carregando Semente de Ânima"] = {
338047,
},
["Ressonância Espiritual"] = {
338048,
},
["Comando do Guardião"] = {
338051,
338053,
},
["Bagata Incapacitante"] = {
338054,
},
["Saco de Doces do Biguilim"] = {
338059,
},
["[DNT] Cleanup Debuffs"] = {
338061,
},
["[DNT] Frozen Ground Initial Pool"] = {
338064,
},
["Chamar General Draven"] = {
338067,
338068,
338083,
338084,
338086,
347696,
},
["Smoke Arrow (DNT)"] = {
338071,
},
["Unha do Dedão Estraçalhada de Gruul"] = {
338072,
},
["Chamar General Draven Convo"] = {
338087,
},
["Vento Fugaz"] = {
338089,
338093,
},
["Navalha Pesada Endurecida"] = {
338090,
},
["Navalha Pesada Maleável"] = {
338091,
},
["Algemas Orgulhosas"] = {
338094,
},
["Correntes de Manilhas Temperadas"] = {
338095,
},
["Correntes de Manilhas Maleáveis"] = {
338096,
},
["Manilhas Vinculantes"] = {
338097,
},
["[DNT] Remove Darkness"] = {
338098,
347377,
},
["Torta de Maçã de Ardena"] = {
338100,
},
["Crosta de Torta de Aveia"] = {
338101,
},
["Maçãs de Ardena Fatiadas"] = {
338102,
},
["Imune a Distração"] = {
338104,
},
["Ensopado do Comissário"] = {
338105,
},
["Caldo de Osso de Ruminante"] = {
338106,
},
["Legumes Cortados"] = {
338107,
},
["Carne-seca de Aranha"] = {
338110,
},
["Carne Grossa de Aranha"] = {
338113,
},
["Molho de Brasas"] = {
338115,
},
["Espetinhos de Carne"] = {
338116,
},
["Costeletas Queimadas"] = {
338117,
},
["Fulminseto"] = {
338119,
},
["Lança de Mira Certa"] = {
338121,
},
["Cristal Inquebrável"] = {
338123,
},
["Marca Inextinguível"] = {
338125,
},
["Feign Death (REUSE ME)"] = {
338133,
},
["Energia Baixa"] = {
338134,
},
["Ritual de Traçar Almas"] = {
338135,
338136,
338143,
},
["Ressecado"] = {
338137,
},
["Furor Calcinante"] = {
338140,
347687,
347688,
386954,
386956,
386963,
386965,
},
["Summon Dogs [DNT]"] = {
338144,
342268,
342269,
},
["[DNT] Ping Group to Fight Borgulla"] = {
338145,
},
["Em Área de Veículo"] = {
338149,
},
["Chuva de Rubi"] = {
338165,
},
["Nojento"] = {
338183,
},
["Shandris Heal (DNT)"] = {
338189,
338206,
},
["Poção do Repouso Invernal"] = {
338190,
},
["Sono Líquido"] = {
338191,
},
["Raiz-de-sonho Moída"] = {
338192,
},
["Frasco de Disciplina Mesurada"] = {
338194,
},
["Determinação Destilada"] = {
338195,
},
["Flor-da-brisa Pulverizada"] = {
338196,
},
["Tisana da Força Grotesca"] = {
338198,
},
["Óleo Brutal"] = {
338199,
},
["Ossos Esmagados"] = {
338200,
},
["Elixir de Humildade"] = {
338202,
},
["Inscrição Refinada"] = {
338203,
},
["Suco de Arbusto Espinhoso"] = {
338204,
},
["Runa dos Escolhidos"] = {
338208,
338209,
338211,
},
["Pilha Energizada"] = {
338210,
},
["Cabo Elétrico"] = {
338212,
},
["Martelo Hidráulico"] = {
338213,
},
["Montagem de Pistão"] = {
338214,
},
["Parafusos Endurecidos"] = {
338216,
},
["Lança-estacas Óssea"] = {
338217,
},
["Tubo de Oxxeína Reforçado com Ossos"] = {
338218,
},
["Punhado de Parafusos de Oxxeína"] = {
338219,
},
["Pistola do Duelista"] = {
338220,
},
["Cano de Pecavyr"] = {
338222,
},
["Mecanismo de Acionamento de Pecavyr"] = {
338223,
},
["Tomando o Trono"] = {
338224,
},
["Hinário da Trégua"] = {
338225,
},
["Pergaminho de Versos Relaxantes"] = {
338226,
},
["Tinta de Baga-de-ardena"] = {
338227,
},
["Invocação do Dever"] = {
338228,
},
["Poema do Dever"] = {
338229,
},
["Tinta Opalina"] = {
338230,
},
["Litania do Poder"] = {
338231,
},
["Pergaminho da Força Obstinada"] = {
338232,
},
["Tinta Necrótica"] = {
338233,
},
["Catálogo de Pecados"] = {
338234,
},
["Pergaminho do Castigo"] = {
338235,
},
["Tinta do Orgulho"] = {
338236,
},
["Tensões Aguçadas"] = {
338237,
},
["Pulseira Cravejada de Gemas"] = {
338238,
},
["Elo de Faedro Gravado"] = {
338239,
},
["Gemas Polidas"] = {
338240,
},
["Colar de Kyranita Rebrilhante"] = {
338241,
},
["Penduricalho de Kyranita"] = {
338242,
},
["Cabo de Solênio"] = {
338243,
},
["Anel de Cristal Entalhado"] = {
338244,
},
["Cristal Oco"] = {
338245,
},
["Cristal Facetado"] = {
338246,
},
["Gargantilha Sinistra"] = {
338247,
},
["Miçanga Brilhante"] = {
338248,
},
["Corrente de Pecavyr Refinada"] = {
338249,
},
["Catalyst Beam Missile Visual"] = {
338250,
},
["9.0 Anima Diversion - Grant Channeled Anima"] = {
338251,
},
["Couro de Runicervo Tingido"] = {
338253,
},
["Correia de Couro de Runicervo"] = {
338254,
},
["Aljava de Couro do Espreitador"] = {
338255,
},
["DNT - Test Push Currency Spell"] = {
338256,
},
["Arnês de Couraço"] = {
338257,
},
["Cinto de Couraço"] = {
338258,
},
["Correia de Couraço"] = {
338259,
},
["Punho Cravejado de Ossos"] = {
338260,
},
["Pelego Limpo"] = {
338262,
},
["Botas de Couro Cortesãs"] = {
338263,
},
["Sola Torturada"] = {
338264,
},
["Couro Amaciado"] = {
338265,
},
["Manto da Camuflagem"] = {
338267,
},
["Peça de Seda-de-ardena"] = {
338269,
},
["Tecido de Seda-de-ardena"] = {
338270,
},
["Túnica de Teia Diáfana Entretecida"] = {
338271,
},
["Peça de Teia Diáfana"] = {
338272,
},
["Tecido de Teia Diáfana"] = {
338273,
},
["Semente de Hidra"] = {
338274,
},
["Capuz Assombrante"] = {
338275,
},
["Peça de Tacitrama"] = {
338276,
},
["Tacitrama"] = {
338277,
},
["Tapeçaria Assomante"] = {
338278,
},
["Peça de Trama-do-orgulho"] = {
338279,
},
["Tecido de Trama-do-orgulho"] = {
338280,
},
["Largar Semente"] = {
338282,
},
["Rocha"] = {
338290,
338292,
338299,
338314,
338316,
340062,
344974,
381720,
381843,
386121,
386122,
},
["Final Cov 6 Quest: Kalisthene Guardian Aura"] = {
338302,
},
["Ping Curator"] = {
338304,
},
["Fermata Feéria"] = {
338305,
},
["Terra e Céu"] = {
338307,
},
["Agarro Interminável"] = {
338311,
},
["Alma Ursina"] = {
338313,
},
["Percepções Estilhaçadas"] = {
338315,
},
["Dádiva de Aliothe"] = {
338317,
},
["Ventos Bravios"] = {
338318,
376726,
376728,
376729,
376730,
390288,
},
["Aparições Assombradoras"] = {
338319,
},
["Abandonar \"Batalha pelo Vale do Inverno\""] = {
338320,
},
["Remover Bônus"] = {
338327,
},
["[DNT] Cleanse"] = {
338328,
},
["Abraço da Terra"] = {
338329,
},
["Apetite Insaciável"] = {
338330,
},
["Devorador de Mentes"] = {
338332,
},
["Vincular Comedor de Almas"] = {
338334,
338337,
342176,
342210,
},
["Sombras Raivosas"] = {
338338,
373426,
},
["Correntes Rodopiantes"] = {
338339,
378094,
},
["Eco Dissonantes"] = {
338342,
},
["Precipitação Pesada"] = {
338343,
},
["Oração Sagrada"] = {
338345,
},
["Concentração da Natureza"] = {
338346,
382019,
},
["Nutrido"] = {
338349,
},
["Banho de Entranhas"] = {
442603,
452766,
459066,
461919,
461921,
},
["Pedras de Pecado do Inquisidor"] = {
338354,
},
["Quest Complete [DNT]"] = {
338356,
338826,
343739,
349796,
351087,
351105,
351106,
351107,
351176,
352893,
390818,
404948,
405840,
411875,
411876,
411878,
411879,
411880,
411881,
411882,
411883,
411884,
411885,
411886,
411887,
411888,
411889,
411890,
411891,
413020,
421689,
421745,
421779,
421780,
421787,
421789,
421790,
421792,
421793,
421794,
421795,
421796,
421797,
421798,
421799,
421800,
439942,
473722,
474680,
1223641,
1302388,
},
["Vórtice Horrendo"] = {
338360,
338361,
},
["Kill Credits: End of Scenario [DNT]"] = {
338364,
},
["Molten Rush Stalker Cosmetic"] = {
338365,
},
["Repulsão de Vulcão"] = {
338368,
},
["Conversa Fiada"] = {
338369,
338373,
338376,
},
["Lançamento Reverso: Conversa Fiada (Velocidade) (JDA)"] = {
338370,
},
["Viajante Renomado"] = {
338371,
358112,
},
["Lutador Renomado"] = {
338372,
},
["Lançamento Reverso: Conversa Fiada (Luta) (JDA)"] = {
338374,
},
["Sobrevivente Renomado"] = {
338375,
},
["ReverseCast: Small Talk (Survival) [DNT]"] = {
338377,
},
["Bombardeio Mágico"] = {
338382,
339221,
},
["Chapéu Festivo"] = {
338383,
400761,
400762,
400763,
400764,
400840,
401047,
421317,
421335,
421336,
421342,
421351,
421403,
421404,
421405,
426012,
426013,
426014,
474275,
474277,
474278,
474295,
1269583,
1324621,
1324641,
1324647,
1324716,
1324733,
},
["Drop Stolen Memento [DNT]"] = {
338398,
},
["Summon Memento [DNT]"] = {
338399,
},
["Evocar Pós-imagem"] = {
338400,
338402,
338403,
},
["Revés Sorvedouro"] = {
338401,
},
["Ventos Glaciais"] = {
338407,
338408,
338416,
338418,
338420,
338421,
355055,
355056,
355059,
355061,
},
["+1 Ferraria de Shadowlands"] = {
338413,
},
["Espelho da Vaidade"] = {
338443,
338497,
338586,
},
["Tortura Ociosa"] = {
338415,
342060,
},
["Ocultar Espelho"] = {
338417,
338584,
},
["+1 Alquimia de Shadowlands"] = {
338422,
},
["Capturar Reflexo"] = {
338423,
338583,
},
["+1 Culinária de Shadowlands"] = {
338424,
},
["+1 Encantamento de Shadowlands"] = {
338425,
},
["+1 Engenharia de Shadowlands"] = {
338426,
},
["+1 Pesca de Shadowlands"] = {
338427,
},
["+1 Herborismo de Shadowlands"] = {
338428,
},
["+1 Escrivania de Shadowlands"] = {
338430,
},
["+1 Joalheria de Shadowlands"] = {
338431,
},
["+1 Couraria de Shadowlands"] = {
338432,
},
["+1 Mineração de Shadowlands"] = {
338433,
},
["+1 Esfolamento de Shadowlands"] = {
338436,
},
["+1 Alfaiataria de Shadowlands"] = {
338437,
},
["[DNT] Create Lesser Phial"] = {
338441,
},
["[DNT] Cooldown Aura"] = {
338442,
358511,
},
["Cancel All Vanity Auras"] = {
338444,
348832,
},
["Obliterador de Insetos"] = {
338448,
},
["Rede Frágil"] = {
338450,
},
["Evocar Projéteis da Habilidade do Pacto"] = {
338451,
338478,
},
["Quebrada"] = {
338452,
},
["Matar Jaganatas"] = {
338467,
338473,
},
["[DNT] Infectious Attacks"] = {
338475,
342954,
},
["Abandonar Missão ou Veículo"] = {
338476,
},
["Eco de Eonar"] = {
338489,
347458,
347660,
347662,
347663,
347665,
},
["Decoration 2: Quest Complete [DNT]"] = {
338483,
},
["Efeito de Brilho"] = {
338484,
},
["Missão Invis de Gormíneo"] = {
338485,
},
["Transe de Conversão"] = {
338486,
},
["Frenesi Liberto"] = {
338492,
376905,
},
["Labareda Engarrafada de Fagulhante"] = {
338505,
},
["Redefinir Pacto"] = {
338503,
},
["Fixação Mórbida"] = {
338504,
338606,
338610,
343555,
343556,
343558,
},
["Relação Simbiótica"] = {
1301638,
},
["Detestável"] = {
338510,
},
["Flauta Feéria"] = {
338511,
338698,
339726,
339733,
},
["Olhar da Morte"] = {
338512,
338515,
},
["Chaga Debilitante"] = {
338516,
},
["Glacial Spike Cosmetic"] = {
338517,
346559,
},
["Canção de Batalha"] = {
338518,
338522,
},
["Ter Flauta Feéria"] = {
338519,
338521,
339727,
339729,
},
["Increase Danger [DNT]"] = {
338520,
},
["Red Trail [DNT]"] = {
338526,
},
["Seguidora: Rahel"] = {
338527,
},
["Seguidor: Cabeça-de-pedra"] = {
338528,
},
["Seguidora: Simone"] = {
338529,
},
["Seguidor: Sibila Perdida"] = {
338530,
},
["Seguidora: Vulca"] = {
338531,
},
["Seguidor: Bogdan"] = {
338532,
},
["Seguidora: Nemeia"] = {
338534,
},
["Seguidor: Pelódis"] = {
338535,
},
["Seguidora: Sika"] = {
338536,
},
["Seguidora: Clora"] = {
338537,
},
["Seguidor: Apolon"] = {
338538,
},
["Seguidor: Bron"] = {
338539,
},
["Amarras do Moldacarne"] = {
338540,
},
["Seguidor: Discípulo Kosmas"] = {
338541,
},
["Seguidora: Guardiã Kota"] = {
338543,
},
["Seguidor: Te'zan"] = {
338544,
},
["Seguidor: Mestre Sha'lor"] = {
338547,
},
["Seguidor: Qadarin"] = {
338548,
},
["Seguidora: Vigia Flor Vespertina"] = {
338552,
},
["Convocação dos Mortos"] = {
338553,
},
["Seguidor: Grunumcruek"] = {
338555,
},
["Visibility [DNT]"] = {
338557,
},
["Decrease Danger [DNT]"] = {
338558,
},
["Vanish Visual"] = {
338559,
},
["Poça Geradora de Comedor de Vida"] = {
338562,
},
["Peste Duradoura"] = {
338566,
},
["Ember Court: Remove Hide Need [DNT]"] = {
338567,
},
["Armadura Abençoada dos Caídos"] = {
338570,
},
["Trauma Coletivo"] = {
338581,
},
["Estátua Cinzelada"] = {
338592,
338594,
338595,
338613,
338713,
341811,
},
["Revolta da Morte"] = {
401305,
},
["Destruir Chave do Torturador"] = {
338603,
},
["Bônus de Felicidade"] = {
338605,
350433,
},
["VIP 3: Quest Complete [DNT]"] = {
338607,
},
["Juramento do Druida Ancião"] = {
338643,
},
["Trespassar Alma"] = {
338609,
350475,
},
["[DNT] Cosmetic - Gormling Burrow"] = {
338611,
338640,
339741,
},
["Seta Malévola"] = {
338615,
},
["Colmeia Podre Pulsante"] = {
338623,
353749,
},
["Guarda da Nobreza"] = {
338618,
},
["Asas de Ânima"] = {
338626,
},
["Penumbra Impenetrável"] = {
338628,
},
["Nulificador de combate 07-X"] = {
338630,
},
["Perscrutar a Thanator"] = {
338632,
},
["Anular!"] = {
338633,
},
["Criação Conjunta"] = {
338634,
338635,
},
["Separar Carne"] = {
338636,
},
["Increase Calm [DNT]"] = {
338641,
},
["Increase Excitement [DNT]"] = {
338642,
},
["Testing Complete"] = {
338644,
},
["Pegar Mosquitos de Fogo"] = {
338648,
},
["Increase Cleanliness [DNT]"] = {
338649,
},
["Obliterar Mosquitos de Fogo"] = {
338655,
},
["Animar Mão"] = {
338656,
340620,
340658,
},
["Círculo de Vida e Morte"] = {
391969,
400320,
469012,
},
["Canaz-sombra Roubado"] = {
338659,
},
["Increase Messy [DNT]"] = {
338660,
},
["Cosmetic Steward Sunglasses"] = {
338663,
},
["Proliferação"] = {
338664,
},
["Canaz-sombra Ocioso"] = {
338667,
},
["Pulsar Arcânico Primordial"] = {
338825,
338828,
393960,
393961,
},
["Roubar Canaz-sombra"] = {
338670,
348176,
},
["Defensor Vil"] = {
338671,
},
["Traje Formal"] = {
338672,
},
["Traje Casual"] = {
338673,
},
["Absorção de Alma"] = {
338676,
},
["Tinta Viscosa"] = {
338682,
},
["Aspecto do Lumicasco"] = {
338691,
338692,
},
["Chained, Loa (DNT)"] = {
338702,
},
["Carga Fulminadora"] = {
338703,
},
["Transmitir Energia"] = {
338704,
},
["Acender Braseiro"] = {
338707,
338709,
},
["[INTERNAL] Powerup Exclusion Aura"] = {
338708,
},
["Aparência de Litonato"] = {
338711,
},
["Chamas Protetoras"] = {
338714,
},
["Cinzelar"] = {
338716,
},
["Tocha Cerimonial"] = {
338718,
},
["Módulo de Conversão de Energia"] = {
338722,
},
["Tocha na Mão"] = {
338723,
},
["Energia Cumulativa"] = {
338724,
},
["Chained Loa, Shadra (DNT)"] = {
338727,
},
["Núcleo de Centurião Volátil"] = {
338728,
},
["Ânima Carregada"] = {
338729,
},
["Ânima Instável"] = {
338739,
},
["Coração da Batida Eterna"] = {
347966,
355663,
},
["Jogar Núcleo"] = {
338734,
},
["Credit + Play Scene"] = {
338735,
},
["Ingrediente Um Pouco Efervescente"] = {
348800,
348801,
348802,
348803,
},
["[DNT] Reality"] = {
338737,
339197,
},
["Chamado Divino"] = {
338741,
338748,
},
["Talho do Ceifador"] = {
338742,
},
["Sacrifício de Vitalidade"] = {
338746,
},
["Promover a Banda"] = {
338745,
},
["Desativar Recipiente"] = {
338749,
},
["Ativar Recipiente"] = {
338750,
},
["Chamar os Famintos"] = {
338761,
},
["Runicervo Majestoso"] = {
338752,
338753,
},
["Gerar Comedor de Almas"] = {
338759,
},
["Escorregão"] = {
338762,
391295,
},
["Uóxton"] = {
338763,
},
["Goroba"] = {
338764,
1221339,
},
["Giba"] = {
338765,
},
["Martelinho"] = {
338766,
},
["Hugo"] = {
338767,
},
["Lodino Lamazal III"] = {
338768,
},
["Mocotó"] = {
338769,
},
["Tirso"] = {
338770,
},
["Rifo"] = {
338771,
},
["Rafo"] = {
338772,
},
["Dragamilson"] = {
338773,
},
["Furdunço"] = {
338774,
},
["Mozão"] = {
338775,
},
["Panturra"] = {
338776,
},
["Iniciar Perseguição"] = {
338777,
},
["Chico Lama"] = {
338778,
},
["Dodô"] = {
338779,
},
["Esfregão"] = {
338780,
1252187,
},
["Alfred"] = {
338781,
},
["[DNT] Forge Stack Counter"] = {
338785,
},
["[DNT] Forge Cone"] = {
338786,
},
["Palavras Protetoras"] = {
338787,
},
["Promote the Band [DNT]"] = {
338792,
},
["Restauração Estilhaçada"] = {
338793,
389824,
},
["Fred"] = {
338794,
},
["Hegor"] = {
338795,
},
["Aborrecimento"] = {
338796,
426641,
},
["Tiete da Banda Cálice Perdido"] = {
338797,
},
["Roadie da Banda Cálice Perdido"] = {
338798,
},
["Aceleração de Fogovil"] = {
338799,
389846,
},
["Meu Nome É"] = {
338801,
338805,
338806,
338807,
338808,
338809,
338810,
338811,
338812,
338813,
338814,
338815,
338816,
338817,
338818,
338819,
338820,
338821,
338822,
338823,
338824,
},
["Quest Abandon [DNT]"] = {
338827,
344844,
355470,
355471,
355472,
408142,
1298662,
},
["Infusão Verdejante"] = {
392410,
},
["Consumição Voraz"] = {
338835,
349637,
445019,
445132,
},
["Evocar Projéteis da Braçadeira do Pacto"] = {
338841,
338842,
338843,
},
["Cutilada de Osso"] = {
338846,
},
["Rastejo Espinhal"] = {
338848,
339122,
},
["Restos Indisciplinados"] = {
338849,
339252,
},
["Senhor dos Caídos"] = {
338850,
},
["Arraigar"] = {
440118,
455496,
},
["Gosma Corrente"] = {
338860,
338861,
},
["Inveja Ceifada"] = {
338869,
338874,
},
["Explosão da Terra"] = {
338864,
},
["Preparando Carga"] = {
338866,
},
["Saraivada de Pedras"] = {
338867,
426417,
},
["Lodo Endurecido"] = {
338872,
},
["Derramamento de Óleo"] = {
338873,
413853,
467844,
1215673,
1216332,
1216333,
1218516,
},
["Arauto da Fúria"] = {
338904,
338913,
},
["Refúgio dos Malditos"] = {
338907,
339676,
354444,
},
["[DNT] Menacing Stance"] = {
338908,
},
["Hino da Sabedoria"] = {
338909,
},
["Hino da Humildade"] = {
338910,
},
["Hino da Coragem"] = {
338912,
},
["[DNT] Teleport to Quest Start"] = {
338918,
341583,
341930,
344459,
},
["Gerar Engolidor da Beira do Mundo"] = {
338919,
},
["Filtragem de Ar Pessoal"] = {
338920,
},
["Martelo da Retaliação"] = {
338931,
338932,
390523,
405397,
},
["Pétalas Cortantes"] = {
338935,
},
["Cortador de Folhas"] = {
338940,
338941,
},
["[DNT] Scene - Kyrian Abduction"] = {
338942,
},
["Capa do Subterfúgio de V'lara"] = {
338949,
347986,
},
["Marca da Penitência"] = {
338950,
345709,
},
["Evocar Xândria"] = {
338961,
},
["Ataque Farpado"] = {
338962,
370742,
441294,
},
["Estridor Atordoante"] = {
339007,
},
["Grande Ruptura"] = {
339012,
},
["Marca Debilitada"] = {
339018,
},
["Mordida de Dragão"] = {
339021,
},
["Mordida Revitalizante"] = {
339031,
},
["Chamados do Pacto"] = {
339036,
339037,
339038,
339041,
},
["Reunir Enxameantes"] = {
339042,
},
["Promessa Demoníaca"] = {
339048,
},
["[DNT] Flagquest: Death Gate"] = {
339050,
},
["Fúria de Ursoc Lembrada"] = {
345048,
},
["Soltura Potencializada"] = {
339059,
},
["[DNT] Pillar Respawn Knockback"] = {
339071,
},
["[DNT] Pillar Destruction FX"] = {
339072,
},
["[DNT] Clearquest: Death Gate"] = {
339074,
},
["Aparência de Comando"] = {
339076,
},
["Teleporte: Área B"] = {
339079,
},
["Teleporte: Área C"] = {
339081,
},
["Área de Gatilho de Cenário"] = {
339090,
339135,
339136,
346397,
},
["Fechamento de \"Uma passagem só de ida para o coração\" - Câmara Nova"] = {
339092,
},
["[DNT] Set Accomplishment - Revendreth"] = {
339094,
},
["[DNT] Set Accomplishment - Maldraxxus"] = {
339095,
},
["[DNT] Set Accomplishment - Bastion"] = {
339096,
},
["[DNT] Set Accomplishment - Ardenweald"] = {
339097,
},
["Ping Ruiners"] = {
339101,
339117,
},
["Ânima Incendiária"] = {
339102,
339106,
},
["Runecarver Unlock - Teleport Player (DNT)"] = {
339104,
},
["RP Cena 01 Convo"] = {
339108,
},
["Entalha-coração"] = {
339112,
},
["Projéteis do Coração"] = {
339115,
339116,
},
["Chegada do Coração"] = {
339118,
},
["Tornar-se Vulto"] = {
339123,
1264043,
1264051,
1264099,
},
["Concentração Pura"] = {
339124,
},
["Remove Disguise"] = {
339125,
},
["Celeridade Vil"] = {
339130,
},
["Anseio do Predador-alfa"] = {
339140,
391881,
391882,
},
["Olho da Simetria Temível"] = {
339142,
339143,
},
["Badulaque Olho-de-gato"] = {
339145,
},
["Perdida nas Trevas"] = {
339149,
},
["Equipes de Dragadores"] = {
339150,
},
["Ofensiva Incansável"] = {
339151,
389977,
},
["Clear All Cleaning Tracking Quests [DNT]"] = {
339152,
},
["Flechas Peçonhentas"] = {
339155,
},
["Sem Paraquedas"] = {
339158,
},
["Modo Fácil"] = {
339161,
},
["Hora do Chá"] = {
339166,
},
["Evocar Kyriano"] = {
339171,
358877,
},
["Teleporte de Fim do Mundo"] = {
339177,
},
["Batida Encadeada (Enraizamento)"] = {
339181,
},
["Réquiem Elísio"] = {
339182,
},
["Extração Essencial"] = {
339183,
},
["Colheita Abundante"] = {
339185,
},
["Sangramento Encadeado"] = {
339189,
},
["[DNT] Kill Credit: Chest 2"] = {
339191,
},
["[DNT] Kill Credit: Chest 3"] = {
339192,
},
["[DNT] Kill Credit: Mantle"] = {
339198,
},
["Dispensar Mograine"] = {
339200,
},
["Kill Credit: All Jars [DNT]"] = {
339204,
},
["Kill Credit: 1 Jar [DNT]"] = {
339205,
},
["Visgo Vivo"] = {
339206,
343785,
343786,
343787,
},
["Dançando com o Destino"] = {
339228,
389978,
},
["Ferida Exposta"] = {
410147,
},
["Glaive Serrilhada"] = {
339230,
390154,
},
["Inferno Crescente"] = {
339231,
390158,
},
["Luz da Expiação"] = {
339234,
339235,
},
["Visual de Espreitador"] = {
339238,
},
["Seguidora: Ashraka"] = {
339245,
},
["Seguidora: Come-perna"] = {
339246,
},
["Seguidora: Talethi"] = {
339247,
},
["Seguidor: Zertora"] = {
339248,
},
["Seguidora: Leva-troco"] = {
339249,
},
["Seguidora: Velkein"] = {
339250,
},
["Malicioso"] = {
339254,
341189,
341194,
350961,
350962,
},
["Pedido de Conversa do Grão-lorde"] = {
339255,
},
["Controlador de Colisão do Pedestal"] = {
339258,
},
["Veredito Penetrante"] = {
339259,
},
["Golpe Malicioso"] = {
339260,
339263,
339266,
},
["Vantagem do Atirador Perito"] = {
339264,
},
["Barda da Luz"] = {
339268,
},
["Entrar na Thanator"] = {
339269,
339304,
344389,
344642,
},
["Barreira Resoluta"] = {
339272,
389359,
},
["Miúdos Projetados"] = {
339277,
},
["Chamado de Lisônia"] = {
339278,
},
["Arca Contrabandeada"] = {
339280,
},
["Vitalidade Acrescida"] = {
339282,
386613,
},
["[DNT] Apply Phase"] = {
339285,
},
["Transformação de Mortanis"] = {
339286,
},
["Evocar Miúdos"] = {
339287,
},
["Vislumbrar as Trevas"] = {
339290,
339323,
},
["Deturpar o Mal"] = {
339292,
},
["9.0 Oribos intro - Activate Revendreth Gate - Credit"] = {
339294,
},
["[DNT] Summon Alderyn"] = {
339299,
339300,
},
["Gorm Explosivo"] = {
339302,
},
["Golpes Rápidos Restituem Carga"] = {
339308,
},
["[DNT] Summon Myn'ir"] = {
339310,
339312,
},
["Kaal Draven Conversation 1"] = {
339314,
},
["Bênçãos Ecoantes"] = {
339316,
387801,
},
["Acendimento do Braseiro"] = {
339327,
},
["[DNT] Kill Credit: Restore Instructor"] = {
339328,
},
["Sagacidade de Norgannon"] = {
339443,
339445,
},
["Cair da Noite"] = {
339342,
},
["Julgamento da Juíza"] = {
339567,
},
["Proclamação de Sephuz"] = {
339463,
345675,
},
["Atrator de Fantom Estável"] = {
339360,
},
["[DNT] Summon Oculus"] = {
339356,
339357,
},
["Resting Book [DNT]"] = {
339362,
},
["Conquista do Guarda-caça Altimor - Verificação de Margore"] = {
339363,
},
["Conquista do Guarda-caça Altimor - Margore Concluído"] = {
339365,
},
["[DNT] Phase: Acolyte's Corpse"] = {
339366,
},
["Meneio Laminado"] = {
339368,
},
["Punição Lancinante"] = {
339370,
},
["Quitina Impenetrável"] = {
339373,
},
["Rastro da Verdade"] = {
339374,
383350,
403696,
},
["Harmonia dos Tortollanos"] = {
339377,
},
["Vulto de Terror"] = {
339379,
},
["No Chão!"] = {
339394,
},
["Conquista do Guarda-caça Altimor - Verificação de Bargast"] = {
339395,
},
["Conquista do Guarda-caça Altimor - Bargast Concluído"] = {
339396,
},
["Vento Rejuvenescedor"] = {
339399,
385539,
},
["Repor Entretenimento"] = {
339730,
},
["Conquista do Guarda-caça Altimor - Verificação de Hécutis"] = {
339401,
},
["Salva do Coração do Pecado"] = {
339402,
339405,
339407,
339409,
339410,
},
["Conquista do Guarda-caça Altimor - Hécutis Concluído"] = {
339403,
},
["Trabalhando no Caso!"] = {
339404,
429556,
},
["Case Closed [DNT]"] = {
339406,
},
["Embalo Demoníaco"] = {
339411,
},
["Ocultação da Justiça"] = {
339413,
},
["Cancel Case Aura [DNT]"] = {
339414,
},
["Portão"] = {
339417,
341339,
344641,
},
["Lançamento da IA"] = {
339418,
342343,
344628,
},
["Âncora de Atracamento"] = {
339422,
},
["Fornalha d'Alma"] = {
339423,
339424,
391165,
391166,
391172,
},
["Caos Voraz"] = {
339426,
339969,
339980,
345218,
445428,
},
["Desatar Cadáver"] = {
339428,
},
["[DNT] Vorkai Run to Spawn"] = {
339435,
},
["Palavras Mágicas"] = {
339436,
339438,
339477,
339491,
},
["[DNT] Ping Instructor"] = {
339442,
},
["[DNT] Ping Tap List"] = {
339449,
1258868,
},
["Chamar Sabrina"] = {
339456,
},
["Tesouro da Pena"] = {
339452,
},
["Mirada Corruptora"] = {
339455,
},
["Resiliência do Caçador"] = {
339459,
339461,
},
["Encomendar Escultura"] = {
339466,
},
["Pegando Tomo"] = {
339467,
},
["Surprise 9: Quest Complete [DNT]"] = {
339468,
},
["Holding Torch [DNT]"] = {
339473,
},
["Cancelar Tudo"] = {
339479,
355191,
355255,
355314,
364579,
431167,
448622,
},
["Agonia Retumbante"] = {
339481,
},
["Açoite de Ânima"] = {
339483,
339489,
339514,
339519,
},
["Proteção Basáltica"] = {
339486,
},
["Gerar Evento"] = {
339487,
345336,
359500,
374063,
},
["Proteção Granítica"] = {
339494,
},
["Estender Escolha do Pacto para Alts"] = {
339497,
},
["Estender Missão de Escolha do Pacto para Alts"] = {
339499,
},
["Nocividade Concentrada"] = {
339500,
399668,
},
["[DNT] Loot Aura"] = {
339502,
339503,
},
["Forja Eterna -> Capela de Miri"] = {
339504,
},
["Essência de Demônio de Fantom"] = {
339507,
},
["Socapa Ilusória"] = {
339508,
339509,
339515,
345391,
},
["Capela de Miri -> Forja Eterna"] = {
339512,
},
["Mina de Cogumelo"] = {
339513,
340851,
},
["Comando Virtuoso"] = {
339518,
383304,
},
["Visual Fantasmagórico do Teatro da Dor"] = {
339520,
},
["Prova: Alderyn e Myn'ir"] = {
339523,
},
["Ecos da Chacina - Boneco de Gladiador (1 para 2)"] = {
339524,
},
["9.0 Gorja - Thanator - Conceder Atributo - Porta-almas"] = {
339526,
},
["Ecos da Chacina - Boneco de Gladiador (2 para 1)"] = {
339530,
},
["Vindicação do Templário"] = {
339531,
383274,
},
["Erradicação Desesperada"] = {
339579,
},
["NPE - Horda - Aura de General"] = {
339533,
},
["Teleporte para Local Seguro"] = {
339535,
},
["[DNT] Carrying Crate"] = {
339539,
404036,
422098,
},
["Evocar Aranitas"] = {
339540,
394918,
394920,
},
["Transmutar Estígia"] = {
339541,
339549,
},
["[DNT] Ping Vehicle"] = {
339542,
1289157,
},
["[DNT] Fade to Black"] = {
339543,
339544,
339761,
339763,
351474,
351475,
360055,
360056,
365580,
365581,
366208,
366209,
366973,
366997,
369445,
422408,
422411,
447184,
473865,
473866,
1223128,
1247586,
1247587,
1247589,
1247590,
1293629,
},
["Evocar Eco de Gladiador"] = {
339551,
339566,
339792,
339802,
339804,
339807,
339808,
339809,
339853,
},
["Vigor do Guepardo"] = {
339558,
},
["Eco de Batalha Escafeder-se"] = {
339561,
},
["Fed Oats (DNT)"] = {
339562,
},
["Rosa Sanguínea Murcha"] = {
339563,
},
["Buquê de Rosas Sanguíneas Murchas"] = {
339565,
},
["Coletar Rastejante"] = {
339571,
339572,
},
["Ecos da Chacina"] = {
339575,
},
["Buquê de Rosas Sanguíneas Florescentes"] = {
339574,
},
["Seta Definhante"] = {
339576,
},
["Cancel Drust Vacuum [DNT]"] = {
339580,
},
["Forçar Missão de Redenção do Pacto"] = {
339582,
339773,
339774,
339775,
},
["Groomed Blanchy (DNT)"] = {
339583,
},
["Focinheira de Demônio"] = {
339587,
339589,
388111,
394933,
1266329,
},
["Aranita Ponta-escarlate"] = {
339591,
},
["Blanchy Horseshoes (DNT)"] = {
339594,
},
["Watered Blanchy (DNT)"] = {
339595,
},
["Blanket for Blanchy (DNT)"] = {
339597,
},
["[DNT] Detection Circle"] = {
339598,
},
["Abater a Presa"] = {
339599,
345424,
345425,
},
["Pedra Rompente"] = {
339600,
339601,
339602,
},
["Infernaz da Gorja Derrotado Convo"] = {
339616,
},
["Explosion [DNT]"] = {
339624,
339628,
},
["Gate Aura"] = {
339627,
},
["Summon Sentry Blair"] = {
339630,
},
["Aproximação de Kel'Thuzad Convo"] = {
339633,
},
["AdE de Alma Rasgada"] = {
339638,
},
["Summon Sentry Lenuvas"] = {
339640,
},
["Fogo Crepitante"] = {
339644,
391178,
},
["Vampire Barrel [DNT]"] = {
339653,
},
["Espreitadores Carnívoros"] = {
339656,
339673,
386194,
386195,
},
["Repor Decoração"] = {
339657,
},
["Machado Espectral"] = {
339658,
},
["[DNT] Ping Acolyte"] = {
339659,
339662,
339666,
339667,
},
["Cleaning Complete: Decorations [DNT]"] = {
339661,
},
["Imbuir Rubis"] = {
339665,
339702,
},
["O Conde"] = {
339705,
},
["Guinchador de Pecádia"] = {
353587,
},
["Sina Decidida"] = {
339681,
339754,
339758,
},
["Summon Stone Fiend [DNT]"] = {
339687,
},
["Fraqueza: Poça Virulenta"] = {
339688,
},
["[DNT] DK Channel"] = {
339689,
},
["Instakill [DNT]"] = {
339691,
339696,
408587,
},
["Perigo: Terreno Congelante"] = {
339692,
},
["Tornar-se Kyriano de Novo"] = {
339694,
360991,
},
["Sopro Devorador"] = {
339703,
},
["Apetite Feroz"] = {
339704,
},
["Kill Credit: Lost Sinstone"] = {
339710,
},
["[DNT] Create Scroll"] = {
339711,
},
["Ímpeto da Manada"] = {
339713,
340415,
},
["Evocar Eco de Cavalgante de Touro"] = {
339714,
339887,
340366,
},
["[DNT] Summon Goliath"] = {
339715,
},
["[DNT] Dispel Disguise"] = {
339716,
},
["Evocar Arsenal"] = {
339717,
},
["[DNT] Summon Praetor"] = {
339719,
},
["[DNT] Summon Phalynx"] = {
339720,
},
["Rastejante do Charco Jovem"] = {
339722,
},
["Meteoro Pulverizante"] = {
342544,
},
["Cleaning Complete: Entertainment [DNT]"] = {
339732,
},
["Apples for Blanchy (DNT)"] = {
339734,
},
["Totalmente Desperto"] = {
415179,
},
["Aplicando Glamour"] = {
339739,
},
["Arrow [DNT]"] = {
339740,
456279,
472277,
},
["Ovo da Gorja"] = {
339743,
339752,
},
["[DNT] Create Book"] = {
339748,
},
["[DNT] Create Quill"] = {
339749,
},
["Uno com a Fera"] = {
339750,
},
["Tornar-se Venthyr de Novo"] = {
339755,
361037,
},
["Tornar-se Necrolorde de Novo"] = {
339756,
361036,
},
["Tornar-se Feério Noturno de Novo"] = {
339757,
361038,
},
["[DNT] Soulseeker Crystal Charge"] = {
339760,
},
["Get Grooming Brush (DNT)"] = {
339765,
},
["Alma do Tirano"] = {
339766,
},
["Skip Oribos Intro (DNT)"] = {
339771,
},
["[DNT] Kill Credit: Soulseeker Crystal Charged"] = {
339779,
},
["Primus Staff Cosmetic"] = {
339780,
},
["Get Horseshoe (DNT)"] = {
339785,
},
["Cleaning Complete: Refreshments [DNT]"] = {
339786,
},
["Reposição: Acepipes"] = {
339787,
},
["Fúria Traída"] = {
339801,
339815,
},
["Enxame de Ratos"] = {
339803,
},
["Malho de Rato-da-gorja"] = {
339820,
339828,
},
["Retrieve Staff Cosmetic"] = {
339829,
},
["Cajado Prócer Equipado"] = {
339831,
},
["Cleaning Complete: Security [DNT]"] = {
339837,
},
["Reposição: Segurança"] = {
339839,
},
["Bote do Rato-da-gorja"] = {
339844,
354346,
},
["Comando Vil"] = {
339845,
339848,
},
["Toast: Amenities - Decoration 1 (Fires) [DNT]"] = {
339850,
351055,
},
["Toast: Amenities - Decoration 2 (Memories) [DNT]"] = {
339851,
},
["Toast: Amenities - Decoration 2 (Thief) [DNT]"] = {
339852,
},
["Toast: Amenities - Decoration 3 (Mirrors) [DNT]"] = {
339854,
},
["Toast: Amenities - Decoration 3 (Prisoners) [DNT]"] = {
339855,
},
["Toast: Amenities - Entertainment 1 (Quiz) [DNT]"] = {
339856,
},
["Toast: Amenities - Entertainment 1 (Ritual) [DNT]"] = {
339857,
},
["Toast: Amenities - Entertainment 2 (Cleaner) [DNT]"] = {
339858,
},
["Toast: Amenities - Entertainment 2 (Ride Gorm) [DNT]"] = {
339859,
},
["Toast: Amenities - Entertainment 3 (Band) [DNT]"] = {
339860,
},
["Toast: Amenities - Entertainment 3 (Dance) [DNT]"] = {
339861,
},
["Toast: Amenities - Refreshment 1 (Serve Tea) [DNT]"] = {
339863,
351076,
},
["Toast: Amenities - Refreshment 2 (Food Fight) [DNT]"] = {
339864,
},
["Toast: Amenities - Refreshment 2 (Waiter) [DNT]"] = {
339865,
},
["Toast: Amenities - Refreshment 3 (Forage) [DNT]"] = {
339866,
},
["Toast: Amenities - Refreshment 3 (Planters) [DNT]"] = {
339867,
},
["Toast: Surprise 1 [DNT]"] = {
339868,
},
["Toast: Surprise 8 [DNT]"] = {
339875,
},
["Toast: Surprise 9 [DNT]"] = {
339876,
},
["Toast: Surprise 10 [DNT]"] = {
339877,
},
["Toast: Surprise 12 [DNT]"] = {
339879,
},
["Toast: Surprise 13 [DNT]"] = {
339880,
},
["Toast: Surprise 14 [DNT]"] = {
339881,
},
["Toast: Surprise 15 [DNT]"] = {
339882,
},
["Orbe de Ânima Enorme"] = {
339883,
339884,
},
["Infecção de Ânima"] = {
339885,
},
["Devastação Dúplice"] = {
339890,
},
["Restos Cinzentos"] = {
339892,
387252,
},
["Repetir Decreto"] = {
339895,
},
["Motor de Combustão"] = {
339896,
339986,
},
["Teleportador VFX"] = {
339902,
},
["Arrepender-se"] = {
339903,
},
["Margrave Sin'dane"] = {
339909,
},
["Lança do Destino"] = {
339916,
339917,
339919,
339953,
340142,
343479,
},
["Rastro Necromântico"] = {
339918,
339968,
391964,
391979,
},
["Concentração do Atirador de Elite"] = {
339920,
},
["Dragonas da Vitória Eterna"] = {
339923,
},
["Projéteis Brutais"] = {
339924,
339928,
339929,
},
["Reverberações Destrutivas"] = {
339939,
},
["Abandonar Missão - Audiência com a Juíza"] = {
339940,
},
["Soul Well Credit"] = {
339941,
},
["Equilíbrio de Todas as Coisas"] = {
394048,
},
["Mordida de Falince"] = {
339947,
},
["Perturbar da paz"] = {
339948,
},
["Aerial Offensive Target Aura"] = {
339951,
},
["Patada Metálica"] = {
339954,
},
["Anima Spawn"] = {
339955,
},
["[DNT] Placeholder RTC : Kel'Thuzad Defeated"] = {
339964,
},
["Névoas Pacificadoras"] = {
339966,
339978,
},
["Terceiro Olho"] = {
339970,
},
["Caos Engolfante"] = {
339971,
},
["Corrente Mortal"] = {
339973,
},
["Arremetida Animática"] = {
339977,
340139,
340141,
},
["Catedrático"] = {
340020,
},
["Dedicação Desmedida"] = {
339987,
387814,
387815,
},
["Armistício Convo"] = {
339988,
},
["Teleporte de Empanturrar de Sangue"] = {
339989,
},
["Desenlace Convo"] = {
339993,
},
["Choose Bastion (DNT)"] = {
339995,
},
["Despawn [DNT]"] = {
339996,
345212,
1264635,
},
["Choose Maldraxxus (DNT)"] = {
340001,
},
["Redenção de Balmedar Convo"] = {
340003,
},
["Choose Ardenweald  (DNT)"] = {
340005,
},
["Choque Vingativo"] = {
340006,
},
["Choose Revendreth (DNT)"] = {
340008,
},
["Punir os Culpados"] = {
340012,
},
["Shadowlands Alt Check (DNT)"] = {
340017,
340497,
344434,
},
["Kel'Thuzad Derrotado"] = {
340021,
},
["Certificado de Mordomo Dragador"] = {
340022,
},
["Defensor Resoluto"] = {
340023,
385422,
},
["Nika"] = {
340024,
},
["Escrutínio Aumentado"] = {
340028,
},
["Decreto Real"] = {
340030,
},
["Precisão Poderosa"] = {
340033,
},
["Brafoneiras do Império"] = {
340035,
},
["Aerial Offensive Disable Target Aura"] = {
340039,
},
["Marca Infernal"] = {
340041,
340048,
387475,
387478,
},
["Cifra de Ofuscação"] = {
340050,
},
["Stylish Parasol - WIP"] = {
340052,
},
["Green Parasol - WIP"] = {
340054,
},
["Purple Party Parasol - WIP"] = {
340055,
},
["Perfurador de Coração"] = {
340058,
},
["Poça Chocadeira"] = {
340063,
},
["Verificação de Critérios"] = {
340064,
},
["Piiiiii!"] = {
409378,
},
["Arrotar Órgãos"] = {
340071,
340072,
},
["Lâmina Tóxica Minúscula"] = {
343474,
381800,
},
["Biltre Ousado"] = {
340426,
381797,
},
["Vimes do Peleverde"] = {
340573,
386823,
394131,
},
["Patuá da Perspicácia"] = {
340580,
},
["Bacamarte Escondido"] = {
340587,
},
["Fragmento da Alma de Akaari"] = {
341111,
},
["O Apodrecido"] = {
341134,
382015,
394203,
},
["Rastro de Estreleta"] = {
340093,
},
["Marca do Assassino Mestre"] = {
340094,
},
["Dead End 1 [DNT]"] = {
340099,
},
["Coletar Estreleta"] = {
340101,
},
["Vínculo de Ânima"] = {
340106,
},
["Prova: Corinto Covarde"] = {
340105,
},
["Prova: Pesadelo Cascafarpa"] = {
340108,
},
["Dead End 2 [DNT]"] = {
340113,
},
["Angústia Enfurecedora"] = {
340117,
},
["Sair da Thanator"] = {
340120,
340121,
344451,
344452,
344453,
344454,
344455,
344456,
344457,
344497,
344644,
348349,
359600,
},
["Dead End 3 [DNT]"] = {
340123,
},
["Dead End 4 [DNT]"] = {
340124,
},
["Dead End 5 [DNT]"] = {
340125,
},
["Return 2 [DNT]"] = {
340126,
},
["Return 3 [DNT]"] = {
340127,
},
["Return 4 [DNT]"] = {
340128,
},
["Return 5 [DNT]"] = {
340129,
},
["Evocar Competidor Fantasmagórico"] = {
340132,
},
["Ornate Mirror [DNT]"] = {
340133,
},
["Rodopio Lamicélere"] = {
340144,
},
["Ataques Carregados"] = {
340146,
},
["Salto Celestino"] = {
340149,
},
["[DNT] Waves Done Ping"] = {
340150,
},
["[DNT] Prereq: Broker Caravan"] = {
340151,
},
["Asas Kyrianas Regurgitadas"] = {
340155,
340156,
},
["Lança Celestina"] = {
340154,
340157,
},
["Serventia Pétrea"] = {
340159,
340217,
340223,
340454,
340457,
340462,
340463,
},
["Sopro Radiante"] = {
340163,
},
["Coletar Ensinamentos"] = {
340164,
340181,
340187,
340195,
},
["Flutuação Fúngica"] = {
340167,
340173,
340179,
},
["[DNT] Lich Visual"] = {
340175,
},
["Olhos do Lich"] = {
340177,
},
["O Longo Verão"] = {
340185,
},
["Orgulhoso"] = {
340186,
340384,
340880,
342333,
},
["Poço do Resplendor"] = {
340189,
340470,
},
["Poder Íntegro"] = {
340192,
},
["Ingredientes Especiais"] = {
340196,
340198,
340199,
},
["Chacoalho da Gorja"] = {
340201,
},
["Maldição do Pacto de Renagal"] = {
340202,
},
["Discernimento Consagrado"] = {
340212,
},
["[DNT] Broker Caravan"] = {
340205,
},
["Maldição do Legado de Teramanik"] = {
340206,
},
["Esconder e Esperar"] = {
340215,
340216,
340220,
},
["Clareza Ressonante"] = {
340218,
},
["Remove Aura-Learn Special Recipes - Inscription Ardenweald"] = {
340221,
},
["Espancamento Incansável"] = {
340224,
340226,
340228,
340236,
340240,
},
["Dízimo de Alma"] = {
340229,
},
["Remove Aura-Learn Special Recipes - Alchemy Revendreth"] = {
340230,
},
["Remove Aura-Learn Special Recipes - Blacksmithing Revendreth"] = {
340231,
},
["Remove Aura-Learn Special Recipes - Cooking Revendreth"] = {
340232,
},
["Remove Aura-Learn Special Recipes - Enchanting Ardenweald"] = {
340233,
},
["Remove Aura-Learn Special Recipes - Engineering Ardenweald"] = {
340234,
},
["Remove Aura-Learn Special Recipes - Jewelcrafting Revendreth"] = {
340235,
},
["Remove Aura-Learn Special Recipes - Leatherworking Revendreth"] = {
340237,
},
["Remove Aura-Learn Special Recipes - Tailoring Revendreth"] = {
340239,
},
["Grant Covenant Spells (DNT)"] = {
340243,
},
["Remove Aura-Learn Special Recipes - Cooking Ardenweald"] = {
340244,
},
["Remove Aura-Learn Special Recipes - Blacksmithing Ardenweald"] = {
340245,
},
["Remove Aura-Learn Special Recipes - Alchemy Ardenweald"] = {
340246,
},
["Remove Aura-Learn Special Recipes - Tailoring Ardenweald"] = {
340247,
},
["Remove Aura-Learn Special Recipes - Leatherworking Ardenweald"] = {
340248,
},
["Remove Aura-Learn Special Recipes - Jewelcrafting Ardenweald"] = {
340249,
},
["Remove Aura-Learn Special Recipes - Cooking Bastion"] = {
340250,
},
["Remove Aura-Learn Special Recipes - Blacksmithing Bastion"] = {
340251,
},
["Remove Aura-Learn Special Recipes - Alchemy Bastion"] = {
340252,
},
["Remove Aura-Learn Special Recipes - Inscription Bastion"] = {
340253,
},
["Remove Aura-Learn Special Recipes - Engineering Bastion"] = {
340254,
},
["Remove Aura-Learn Special Recipes - Enchanting Bastion"] = {
340255,
},
["Remove Aura-Learn Special Recipes - Tailoring Bastion"] = {
340256,
},
["Remove Aura-Learn Special Recipes - Leatherworking Bastion"] = {
340257,
},
["Remove Aura-Learn Special Recipes - Jewelcrafting Bastion"] = {
340258,
},
["Remove Aura-Learn Special Recipes - Tailoring Maldraxxus"] = {
340259,
},
["Remove Aura-Learn Special Recipes - Leatherworking Maldraxxus"] = {
340260,
},
["Remove Aura-Learn Special Recipes - Jewelcrafting Maldraxxus"] = {
340261,
},
["Remove Aura-Learn Special Recipes - Inscription Maldraxxus"] = {
340262,
},
["Remove Aura-Learn Special Recipes - Engineering Maldraxxus"] = {
340263,
},
["Remove Aura-Learn Special Recipes - Enchanting Maldraxxus"] = {
340264,
},
["Remove Aura-Learn Special Recipes - Cooking Maldraxxus"] = {
340265,
},
["Remove Aura-Learn Special Recipes - Blacksmithing Maldraxxus"] = {
340266,
},
["Remove Aura-Learn Special Recipes - Alchemy Maldraxxus"] = {
340267,
},
["Dizimação Fatal"] = {
340268,
},
["Remove Aura-Learn Special Recipes - Enchanting Revendreth"] = {
340269,
},
["Remove Aura-Learn Special Recipes - Engineering Revendreth"] = {
340270,
},
["Remover Aura - Aprender Receitas Especiais - Escrivania de Revendreth"] = {
340272,
},
["Seletor de Feitiço do Ossoguarda LT"] = {
340287,
},
["Manifestação do Orgulho"] = {
340290,
340381,
340382,
340383,
},
["Beam Rune to Boss [DNT]"] = {
340296,
},
["Barreira Rúnica de Ancoragem"] = {
340297,
},
["Do Not Give Butler Credit [DNT]"] = {
340302,
},
["Give Butler Credit [DNT]"] = {
340303,
},
["Initialize Butler [DNT]"] = {
340306,
},
["Frenesi de Escarafunda"] = {
340308,
340309,
},
["Modos de Ardena"] = {
340312,
},
["Origem Catastrófica"] = {
340316,
},
["Selecionador de Preguiça"] = {
340317,
},
["Selecionador de Luxúria"] = {
340318,
},
["Selecionador de Ganância"] = {
340319,
},
["Etiqueta do Bastião"] = {
340323,
344557,
},
["Coração Voraz"] = {
340325,
340332,
340335,
},
["Costumes de Maldraxxus"] = {
340326,
},
["Modos de Revendreth"] = {
340327,
},
["Mordomo Blecaute"] = {
340328,
},
["Bastion Manners - Visuals [DNT]"] = {
340338,
},
["Treinamento para Promoção"] = {
340346,
},
["Comedor de Almas"] = {
340348,
363324,
363331,
368566,
415010,
},
["Percepção do Duelista"] = {
340349,
},
["Acesso à Fortaleza da Perdição"] = {
340350,
},
["Acesso às Galerias Ferais"] = {
340351,
},
["Yeet Self [DNT]"] = {
340353,
},
["Remove Final Barrier [DNT]"] = {
340354,
},
["Recruta Leal"] = {
340360,
340362,
340442,
340443,
},
["Maldição dos Ritos de Demoltrov"] = {
340361,
},
["[DNT] Necro Dissolve Out"] = {
340368,
},
["[DNT] Necrotic Bolt"] = {
340369,
342620,
},
["Prova: Thran'tiok"] = {
340371,
},
["Descontrole Sangrento"] = {
340374,
340375,
},
["Escorno"] = {
340376,
},
["[DNT] Generic - Maldraxxus Nova"] = {
340377,
},
["Comando dos Necrolordes"] = {
349928,
},
["Talho de Sabriel"] = {
340380,
340389,
},
["Cutilada Óssea"] = {
340385,
},
["Prova: Nuuminuuru"] = {
340388,
},
["Fetiche de Purificação"] = {
340418,
},
["Chifre Pesado"] = {
340392,
},
["Em Apuros"] = {
340394,
457513,
},
["Evocar Monstro"] = {
340396,
},
["Forma Drusta"] = {
340397,
},
["[DNT] Play Flute"] = {
340400,
},
["Feixe Drusto"] = {
340402,
},
["[DNT] Ping Rider"] = {
340406,
},
["Ostentação Beligerante"] = {
342495,
342595,
},
["[DNT] Ping Lunarwind"] = {
340408,
},
["Focus Empowered [DNT]"] = {
340420,
},
["[DNT] Ping Group to Cancel Fight Against Borgulla"] = {
340427,
},
["[DNT] Ping Group to Finish Fight Against Borgulla"] = {
340428,
},
["Selecionador de Ânima"] = {
340432,
},
["Shadowlands Complete (DNT)"] = {
340436,
},
["Cancel Bloody Thrash Meteor Visual"] = {
340437,
},
["Rastreador de Missão Talethi"] = {
340440,
340447,
},
["Rastreador de Missão Zertora"] = {
340444,
},
["Incensário de Sombras Sufocantes"] = {
340445,
340585,
},
["Marca da Inveja"] = {
340446,
},
["Farpela Dançante de Tollar"] = {
340448,
},
["Forma das Trevas"] = {
340451,
},
["Rastreador de Missão Velkein"] = {
340455,
},
["Chamar Palito de Dente"] = {
340466,
},
["Coletar Arma"] = {
340468,
},
["[DNT] Curator's Mirror Corpse Teleport"] = {
340475,
},
["[DNT] Crypt Corpse Catcher"] = {
340476,
345377,
348039,
},
["Tempestade Fúngica Explosiva"] = {
340482,
},
["Tranquilizando"] = {
345140,
1251519,
1287985,
},
["Báculo Tranquilizador"] = {
340485,
340486,
340491,
},
["Troca de Braseiro"] = {
340490,
},
["Batida Aterrorizante"] = {
427001,
427002,
451116,
451117,
},
["Espírito Pacificado"] = {
340502,
},
["Zerekriss"] = {
340505,
},
["Libertar Corina"] = {
340507,
},
["Remover Espíritos"] = {
340509,
},
["Test Sparkles"] = {
340510,
},
["Cancel Test Sparkles"] = {
340511,
},
["Olhar Empalador"] = {
340512,
340528,
},
["[DNT] KT Ritual Channel"] = {
340513,
},
["[DNT] Convo: Reagents Placed"] = {
340515,
},
["[DNT] Coffer Opened"] = {
340518,
},
["[DNT] KT Stab"] = {
340521,
},
["[DNT] Event: KT Ritual Fails"] = {
340522,
},
["[DNT] Event: KT Calls Guards"] = {
340523,
},
["[DNT] Necromantic Feedback"] = {
340525,
},
["Duro Feito Casca"] = {
340529,
},
["Rodízio"] = {
340530,
340535,
},
["[DNT] Play IGC: Uther 2.5D"] = {
340531,
},
["Reação Necromântica"] = {
340532,
},
["[DNT] Kick"] = {
340536,
340537,
340538,
},
["Carne Misteriosa"] = {
340539,
340548,
},
["Vigor Ursino"] = {
340540,
377842,
},
["Determinação Inata"] = {
340543,
377811,
},
["Estimular Regeneração"] = {
340544,
},
["Crescimento Irrefreável"] = {
340549,
382559,
},
["Pronto para Tudo"] = {
340550,
341535,
},
["Agressão Incontida"] = {
340552,
393334,
393348,
393358,
393407,
},
["Instintos Bem Aguçados"] = {
340553,
340556,
377847,
382912,
},
["Bastão do Atormentador"] = {
340650,
},
["Coletar Pinha-de-ânima"] = {
340557,
},
["Poeira Revolvida"] = {
442412,
},
["Pedra-sangrenta Diabólica"] = {
340562,
},
["Pancada Gieger"] = {
340567,
},
["Activate Object - CustomSpell01"] = {
340572,
},
["Activate Object - CustomSpell04"] = {
340574,
345942,
345943,
345944,
345945,
345946,
},
["Activate Object - CustomSpell05"] = {
340575,
},
["Activate Object - CustomSpell06"] = {
340576,
},
["Activate Object - CustomSpell07"] = {
340577,
},
["Percepção Superficial"] = {
340582,
},
["Percepção Moderada"] = {
340583,
},
["Percepção Aguçada"] = {
340584,
},
["Atormentar Alma"] = {
345024,
345025,
346990,
},
["Batida Desconcertante"] = {
340593,
},
["[DNT] Launch Quests: Jailbreak"] = {
340595,
340598,
},
["Verificação de Vida do Vulto de Alma"] = {
340599,
},
["Finalização: Ruptura"] = {
340601,
385951,
},
["Finalização: Pólvora Negra"] = {
340603,
385948,
},
["Pierced Soul Ghost Visual"] = {
340604,
},
["Coletar Baú de Ânima"] = {
340606,
},
["Combatente Selvagem"] = {
340609,
},
["Expelir Gás"] = {
340611,
},
["Formação 1 Correta"] = {
340615,
},
["Surto de Clareza"] = {
340616,
392220,
1272262,
},
["Vestindo"] = {
340618,
},
["Reciclagem Floral"] = {
340621,
},
["Rastreador de Missão de Leva-troco"] = {
340624,
},
["Escoriação"] = {
340627,
392466,
},
["Formação 2 Correta"] = {
340632,
},
["Fétido"] = {
340645,
340654,
},
["Mangual Selvagem de Tollar"] = {
340643,
340644,
340651,
},
["[DNT] Teleport: KT's Cell"] = {
340652,
},
["Anima Charge [DNT]"] = {
340657,
},
["Hammer Throw"] = {
340659,
},
["Cifra de Inflação"] = {
340660,
340661,
340667,
340669,
},
["[DNT] Summon Balmedar"] = {
340664,
340665,
},
["Entregar Fichas Raras"] = {
340671,
},
["Glóbulo de Escuridão Nauseante"] = {
340672,
},
["Frasco de Fortificação Oculto de Tollar"] = {
340676,
},
["Gratidão do Comissário"] = {
340680,
},
["Externalizar Raiva"] = {
340681,
340689,
340695,
340713,
},
["[DNT] Summon Sapphrion"] = {
340684,
},
["Véu da Melancolia"] = {
340685,
340687,
341719,
341720,
},
["Caçador Incessante"] = {
340686,
},
["Ar Gelado"] = {
340690,
},
["Raiva Externalizada"] = {
340693,
},
["Emboscada Súbita"] = {
340694,
384667,
},
["Covenant Choice Personal Phase"] = {
340699,
},
["Instinto Carnívoro"] = {
340705,
390902,
},
["Alinhamento Preciso"] = {
340706,
},
["Examinar Sucata"] = {
340709,
},
["Sublevação Perversa"] = {
340712,
342496,
342525,
},
["Formação 3 Correta"] = {
340715,
},
["Intensidade Umbrática"] = {
340719,
383195,
},
["Inspiração Estelar"] = {
340720,
383194,
},
["Membro Estufado"] = {
340725,
},
["Frenesi da Baronesa"] = {
340727,
},
["Aperto Fatal"] = {
340728,
},
["Bomba de Dança Macabra"] = {
340729,
340730,
},
["Impulso do Arco-íris"] = {
340733,
340734,
340736,
},
["Chromie Time Kick (DNT)"] = {
340741,
},
["Areias do Desespero"] = {
340742,
},
["Jimi"] = {
340743,
},
["Chave Estranhamente Intangível"] = {
340745,
347967,
},
["Carregar Folhas"] = {
340752,
},
["Chute Temporal de Crona"] = {
340753,
},
["[DNT] Summon Sapphiron"] = {
340754,
},
["Agarrador Protético"] = {
340755,
},
["Chromie Time Port, Stormwind (DNT)"] = {
340765,
},
["Manto da Morte"] = {
1250402,
1250403,
},
["Pergaminho de Teleportação de Crona"] = {
340767,
341159,
341251,
341265,
},
["[DNT] Take Staff"] = {
340771,
340780,
},
["Antolhos Propositais de Tollar"] = {
340774,
},
["Gema de Treinamento Próxima"] = {
340776,
},
["Emersão de Gelo"] = {
340778,
},
["[DNT] Hold Staff"] = {
340779,
},
["[DNT] Overpower"] = {
340782,
},
["Portal para o Ápice da Dominação"] = {
340785,
340829,
},
["[DNT] Send Event - Borgulla"] = {
340790,
},
["[DNT] Fight Borgulla - Cover Spell"] = {
340791,
},
["Ping Spawner"] = {
340792,
},
["Entalhes Enrodilhados"] = {
340801,
340804,
340830,
347972,
347973,
},
["Mudança Sísmica"] = {
340803,
340817,
341087,
342437,
},
["[DNT] Credit: Kel'Thuzad"] = {
340813,
},
["Chamusco de Alma"] = {
340824,
},
["[DNT] Send Event - Gutter"] = {
340833,
},
["[DNT] Fight Gutter - Cover Spell"] = {
340834,
},
["Escuridão Descontrolada"] = {
340836,
},
["Portal do Ápice da Dominação"] = {
340840,
},
["Revestimento Abrasivo"] = {
340846,
},
["Arpéu Estígio"] = {
340853,
340868,
},
["Ceifador de Sombras"] = {
340850,
340855,
340856,
},
["Convidado Indesejável"] = {
340857,
},
["Calça Arriada!"] = {
340858,
},
["Ready to Open [DNT]"] = {
340863,
},
["Palavra Perjura: Escudo"] = {
340867,
},
["Explodindo de Orgulho"] = {
340873,
},
["Chamado Ecoante"] = {
340876,
},
["Tapa Gasoso"] = {
340879,
},
["Evocar os Caídos"] = {
340884,
340887,
},
["[DNT] Ping Pox"] = {
340886,
340889,
341088,
},
["Prazer de Voar"] = {
340890,
348644,
348646,
348647,
348654,
348655,
348656,
},
["Open Chamber Door [DNT]"] = {
340916,
},
["Carrasco Amorfo"] = {
340928,
340969,
},
["Impacto Travesso"] = {
340975,
357399,
},
["Professions - Reuse"] = {
341000,
},
["Exoneração"] = {
341067,
341078,
342504,
342507,
},
["Gás Potencializador"] = {
341083,
},
["Hospedeiro de Enxame"] = {
341095,
},
["Aperfeiçoamento de Constructo"] = {
341096,
},
["Libertação da Morte"] = {
341098,
},
["Mãos Afiadas"] = {
341099,
},
["Pedregulho Fraturado"] = {
341102,
341483,
},
["Eclipse Total"] = {
1240206,
},
["[DNT] Dragged"] = {
341112,
341119,
341121,
},
["[DNT] Summon Corpse"] = {
341113,
341123,
},
["Robusto"] = {
341114,
341115,
},
["Cascos Ligeiros"] = {
341117,
},
["Cortador de Ossos"] = {
341127,
},
["Perda Solidária"] = {
341128,
},
["Harmonização com Ânima"] = {
341132,
},
["Ping Mushroom"] = {
341139,
341156,
341157,
},
["Compost Aura"] = {
341141,
},
["Absorver Ânima"] = {
341147,
},
["Evocar Ânima Livre"] = {
341148,
341216,
341287,
},
["Emersão de Gorm"] = {
341152,
},
["Carregar Prisma Especular"] = {
341158,
},
["Desafio de Calístene"] = {
341162,
341348,
},
["Coletando Esporos"] = {
341164,
},
["Agilidade Mental"] = {
341167,
},
["[DNT] Acolyte Disguise: Base"] = {
341171,
},
["Coletar Amostra de Esporo"] = {
341172,
},
["Disfarce de Acólito"] = {
341238,
341243,
341244,
341326,
341327,
341328,
341329,
341332,
341333,
341921,
341924,
},
["Frenesi do Caos"] = {
341176,
1245952,
},
["Chamada de Habilidade: Chuva Infecciosa"] = {
341180,
},
["Comeu Cogumelo"] = {
341182,
},
["Desenvoltura no Campo de Batalha"] = {
341203,
341204,
},
["Mapa de Patrulha - Opção dos Kyrianos Concluída"] = {
341210,
},
["Besta Górjura"] = {
341212,
},
["Evocar Gargono Leal"] = {
341218,
},
["Mapa de Patrulha - Opção de Ardena Concluída"] = {
341224,
},
["Mapa de Patrulha - Opção de Maldraxxus Concluída"] = {
341225,
},
["Mapa de Patrulha - Opção de Revendreth Concluída"] = {
341227,
},
["Colocar Galhada"] = {
341229,
},
["Transbordando de Experiência"] = {
341235,
},
["Visão Além do Aroma"] = {
341236,
},
["Tesouro do Capataz"] = {
341237,
348233,
},
["Coro do Camarista"] = {
341245,
},
["Golpe Pungente"] = {
341246,
},
["Chromie Quest Launch (DNT)"] = {
341247,
344596,
347004,
},
["Descanso Maximizado"] = {
341248,
341381,
},
["Raiva Repulsiva"] = {
341250,
},
["Remove Aura (DNT)"] = {
341252,
348235,
},
["Sortilégio Criassombras"] = {
341290,
},
["Clear Chromie Time + Scroll (DNT)"] = {
341270,
},
["Fraturas Súbitas"] = {
341272,
},
["Retorno à Vida"] = {
341279,
},
["Renascido"] = {
341280,
},
["Cosmetic - Chef's Hat visual for Dredgers"] = {
341283,
},
["Rede Magistral do Emboscador"] = {
341351,
},
["Destroços Fraturados"] = {
341305,
341306,
341307,
},
["Choque Séptico"] = {
341309,
},
["Cicatrizes Açoitadoras"] = {
341310,
},
["Ir até a Rainha Invernal"] = {
341314,
},
["Cancel Move (DNT)"] = {
341315,
},
["Espírito Fugaz"] = {
341318,
},
["[DNT]Primus Rock Visual"] = {
341319,
},
["Semente de Ânima Energizada"] = {
341320,
},
["Evocar Espreitador do Coletor de Ânima"] = {
341321,
},
["Tree Upgrade Stage 1 (DNT)"] = {
341322,
},
["Tiro Repelidor"] = {
341346,
},
["Escuridão Incontrolável"] = {
343174,
},
["Destruição Controlada"] = {
383669,
},
["Sumiço dos Clones"] = {
341336,
341400,
341634,
344636,
384155,
425859,
448260,
458807,
464572,
472757,
1230703,
},
["Projétil da Chave"] = {
341338,
344639,
},
["Solo Definhante"] = {
341344,
},
["[DNT] Throw Spear"] = {
341345,
341568,
341573,
341574,
341575,
341577,
},
["Fechar Jaula de Ânima"] = {
341347,
},
["Conjunção Mortal"] = {
341350,
},
["Infusão Profana"] = {
341456,
},
["Caçador de Almas"] = {
341359,
341455,
341487,
},
["Rio de Tormento"] = {
341454,
341528,
},
["Chama Congelada"] = {
341362,
341452,
341511,
341512,
341513,
},
["Proteção do Arquilich"] = {
341365,
},
["Garras do Vazio"] = {
341366,
341371,
341372,
341636,
358827,
},
["Dictate Cosmetic Behavior"] = {
341368,
},
["Danação"] = {
355456,
356381,
},
["Reproduzir RTC: Morte da Mão da Coragem"] = {
341377,
},
["Lealdade Profunda"] = {
341378,
},
["Represália Eterna"] = {
341379,
341665,
},
["[DNT] Reset Acolyte Disguise"] = {
341386,
},
["Censura Dolorosa"] = {
341391,
341419,
341731,
341733,
},
["Atualizar Auras/Fases do Jogador Após 5 s"] = {
341394,
},
["Julgar Penitência"] = {
341402,
},
["Erguer com Cuidado"] = {
341403,
},
["Explosão Orbital"] = {
341405,
},
["Atirar Bomba Pestilenta"] = {
341407,
},
["Seguidor: Secutor Mevix"] = {
341412,
},
["Seguidora: Guna Gorgosso"] = {
341413,
},
["Seguidora: Rencissa, o Dínamo"] = {
341414,
},
["Seguidora: Khaliaq"] = {
341415,
},
["Seguidor: Pestento"] = {
341417,
},
["Seguidor: Rathan"] = {
341418,
},
["Alugando"] = {
341425,
},
["Ativar Forja de Vínculos"] = {
341431,
},
["Fogo Fulgurante"] = {
341433,
341578,
},
["Efeito no Chão"] = {
341434,
},
["Attack2HL (Target Reacts - Randomized)"] = {
341437,
},
["EOTJ Rare Trigger"] = {
341439,
348091,
},
["Confluência dos Elementos"] = {
341446,
},
["Enxame Evoluído"] = {
341447,
},
["Frente da Matilha"] = {
341450,
377835,
},
["Afixo da Gorja Pré-lançamento do 9.0"] = {
341462,
},
["Anima Collected [DNT]"] = {
341476,
},
["Adjust World State: Bonus Happiness - ALL GUESTS (JDA)"] = {
341477,
},
["Estilhaços Fragmentários"] = {
341480,
341481,
},
["Impacto Fraturado"] = {
341482,
341484,
},
["Luz Sangrenta"] = {
341489,
344234,
344235,
},
["Lanterna Sangrenta"] = {
341490,
341684,
341690,
343303,
344124,
344126,
345307,
},
["Aparições Sombrias"] = {
341491,
},
["Ocultação nas Sombras"] = {
341529,
341530,
382515,
386165,
},
["Decisões Rápidas"] = {
341531,
382503,
},
["Desvanecer no Nada"] = {
341532,
341533,
382514,
386237,
},
["Artimanha Ágil"] = {
341534,
378803,
},
["Katar Envenenado"] = {
341536,
},
["Mutilar, Destroçar"] = {
341538,
},
["Venenos Letais"] = {
341539,
},
["Perigo Triplo"] = {
341540,
1214935,
},
["Erupção Espreitante"] = {
341547,
342498,
},
["Chances Ampliadas"] = {
341546,
},
["Adagas Cravadas"] = {
341549,
341550,
382517,
383405,
},
["Bombardeio Litonato"] = {
341555,
341558,
341561,
341563,
353233,
},
["Execução Planejada"] = {
341556,
382508,
},
["Stiletto Staccato"] = {
341559,
382509,
},
["Veias Perfuradas"] = {
341567,
341572,
382518,
394254,
426602,
},
["[DNT] Attack Player"] = {
341570,
},
["Espalha-praga Experimental"] = {
341582,
341588,
341613,
},
["Penalidade de Morte do Olho do Carcereiro"] = {
341584,
},
["Pegando Emprestado Espalha-praga Experimental"] = {
341585,
},
["Fluido Experimental"] = {
341591,
},
["[DNT] Reset Scenario and Teleport"] = {
341594,
345762,
1222891,
},
["Desenergização"] = {
341601,
346619,
349274,
349912,
363447,
363448,
363449,
},
["Coro de Almas Mortas"] = {
341645,
341646,
348979,
},
["[DNT] Perfect Strike"] = {
341603,
},
["[DNT] Perfect Sweep"] = {
341604,
},
["[DNT] Perfect Parry"] = {
341605,
355859,
},
["[DNT] Kill Credit: Perfect"] = {
341606,
355846,
},
["Visão Além do Véu"] = {
341607,
},
["[DNT] Kill Credit: Miss"] = {
341609,
355847,
},
["Adrestes Summoned Beacon (DNT)"] = {
341610,
},
["Retorno à Existência"] = {
341614,
},
["Experiência de Upgrade - BfA / Shadowlands - Teleporte do Grifo"] = {
341618,
},
["Expor Cognição"] = {
341623,
},
["Expor Coração"] = {
341625,
},
["Desaparecimento da Alma"] = {
341626,
341633,
344948,
},
["Aplicar Fluido Experimental"] = {
341627,
341628,
},
["Queda com Guarda-sol"] = {
341630,
341677,
341680,
431962,
431995,
431999,
432002,
},
["Kill Credit: Focus Placed"] = {
341631,
},
["Sobrecarga Experimental"] = {
341632,
},
["[DNT] Reset Buffs"] = {
341642,
},
["[DNT] Summon Carcaeus"] = {
341644,
341647,
},
["Vem Brincar de Buscar!"] = {
341657,
341702,
},
["Um Entre Muitos"] = {
341658,
},
["[DNT] Sword and Shield Visual"] = {
341660,
},
["Vermes Agradecidos"] = {
341664,
},
["Credit - Offered Invite to Paragon [DNT]"] = {
341667,
},
["Plummet [DNT]"] = {
341669,
341676,
341679,
431982,
},
["Ataque da Couraça"] = {
341672,
},
["Evocar Lanterna"] = {
341686,
341687,
},
["Cabeça de Arremesso"] = {
342782,
},
["[DNT] Item Clean Up"] = {
341699,
},
["Amplificador Ecoante"] = {
341710,
},
["Despawn FX"] = {
341712,
},
["Summon Visual"] = {
341718,
341729,
},
["Estatuetas Estridentes"] = {
341721,
},
["Fúria do Campeão Congelado"] = {
341725,
377076,
377077,
},
["Apaziguar Alma"] = {
341726,
350067,
},
["Reset Tracking Quests"] = {
341736,
},
["Fratura Aural"] = {
341737,
},
["Orbe Improvavelmente Movente"] = {
341745,
},
["[DNT] Driver Immunities"] = {
341748,
},
["Apanhador de Almas Pendente"] = {
341753,
341756,
},
["[DNT] Cancel Ritual"] = {
341758,
},
["Sustança Transicional"] = {
341762,
},
["Orbe Volátil"] = {
341764,
},
["Espinho da Tumba"] = {
341771,
},
["Urdidura Incorpórea"] = {
341780,
},
["Perfurapeste"] = {
341785,
},
["Portal de Thros"] = {
341789,
},
["[DNT] Credit: Ritual Completed"] = {
341791,
},
["Aura da Chave"] = {
341794,
},
["Pestinídeo"] = {
341797,
},
["Marca da Instabilidade"] = {
341798,
},
["Poça Estígia"] = {
341809,
},
["Contemplação Comedida"] = {
341824,
},
["Ídolo Deturpado"] = {
341805,
},
["Ampulheta Retorcida"] = {
341813,
},
["Égide das Almas Perdidas"] = {
341817,
},
["Abrir Jaula de Almas"] = {
341819,
},
["Chamado Estígio"] = {
341830,
341832,
341846,
341848,
},
["Success [DNT]"] = {
341834,
456756,
1231337,
1231652,
1231678,
},
["Lista de Verificação: Aura de Forçar Lançamento"] = {
341835,
360924,
},
["Cajado do Prócer"] = {
341836,
},
["Glória do Bastião"] = {
341837,
341838,
},
["Domar"] = {
341841,
},
["Colher Sementes"] = {
341845,
},
["Sopro Sombrigélido"] = {
341858,
},
["Conversa Enfurecedora"] = {
341888,
},
["Gelo Instável"] = {
341904,
341905,
341906,
394823,
426919,
},
["Esporosão"] = {
341916,
},
["[DNT] Spear Override"] = {
341917,
},
["Armas de Treinamento"] = {
341925,
},
["[DNT] Sword and Board Override"] = {
341934,
},
["[DNT] Perfect Attack"] = {
341938,
342006,
},
["[DNT] Perfect Block"] = {
341940,
},
["[DNT] Perfect Bash"] = {
341943,
},
["[DNT] Bash Cover"] = {
341944,
},
["Drenador de Essência"] = {
341951,
},
["As Mãos Espectrais de Arcadne"] = {
341954,
},
["Evocando Emeni"] = {
341961,
},
["Contrição Forçada"] = {
341962,
341970,
341972,
341986,
341989,
342039,
342043,
342044,
},
["Summon Emeni [DNT]"] = {
341963,
},
["Crescimento Completo"] = {
341965,
},
["BUG - Large Aura Icons flag doesn't affect target frames"] = {
341967,
},
["Rouba-coração"] = {
341968,
},
["Bulbo do Cortesão da Noite"] = {
341971,
},
["Sortilégio da Explosão das Almas"] = {
341978,
},
["Small Abom Caster Cosmetics"] = {
341974,
},
["Empower Area (Induction) [DNT]"] = {
341975,
},
["Esforço da Coroa de Gelo"] = {
341980,
},
["Esforço Constante"] = {
341981,
},
["Swearing Oath [DNT]"] = {
341984,
},
["Induto de Treinamento"] = {
341985,
},
["Martelo do Forjalita"] = {
341987,
342042,
343410,
},
["Machado Necrótico"] = {
341994,
},
["Mochila do Cortesão da Noite"] = {
341996,
},
["[DNT] Credit: Anima Siphoned (Medium)"] = {
341998,
},
["[DNT] Credit: Anima Siphoned (Large)"] = {
341999,
},
["Cosmetic - Cat Boots"] = {
342003,
},
["[DNT] Unarmed Override"] = {
342004,
},
["[DNT] Expecting Attack"] = {
342007,
},
["Marca Banqueteante de Arcadne"] = {
342008,
},
["[DNT] Perfect Kick"] = {
342009,
},
["Torrente de Adagas"] = {
342014,
},
["[DNT] Expecting Kick"] = {
342011,
},
["[DNT] Perfect Dodge"] = {
342012,
},
["[DNT] Dodge Cover"] = {
342013,
},
["Litonato Leal"] = {
342021,
342165,
},
["Máscara Ritualística de Arcadne"] = {
342023,
},
["Olhoneta"] = {
342035,
},
["Dia de Maldade de Emeni"] = {
342033,
342087,
},
["Necropolis Overview Cutscene (DNT)"] = {
342041,
},
["Bem Treinado"] = {
342051,
},
["Carapaça Górjura"] = {
342057,
365594,
},
["Bênção da Alma Vinculada"] = {
342059,
},
["Criação de Arte"] = {
342062,
},
["[DNT] Blood Gain"] = {
342063,
},
["Take Pigment (DNT)"] = {
342064,
},
["Esporos Saltitantes"] = {
342070,
342099,
},
["Ecolocalização"] = {
342074,
342075,
342077,
342731,
373545,
373547,
409769,
412480,
412550,
412554,
},
["Nome Riscado da Lista"] = {
342085,
},
["Área Nevada"] = {
342086,
1236194,
1236412,
1236427,
},
["Vestes do Colaborador"] = {
342094,
},
["Chamar Companheiro de Matilha"] = {
342100,
},
["Seguidor: Molako"] = {
342101,
},
["Seguidor: Ispirião"] = {
342102,
},
["Seguidora: Hala"] = {
342104,
},
["Slaycation Done [DNT]"] = {
342108,
},
["Remove TBYB Auras"] = {
342111,
},
["Barrier Target - Sound Only"] = {
342117,
344638,
345114,
345975,
346540,
347777,
347852,
},
["[DNT] Kyrian Ready Omni"] = {
342123,
},
["Salto Brutal"] = {
342124,
342125,
342126,
},
["[DNT] Jail Backup"] = {
342128,
342129,
},
["Ping Defiled Engineer"] = {
342131,
},
["Chuva de Sabedoria"] = {
342141,
342143,
342148,
},
["Free Transmog [DNT]"] = {
342151,
},
["Núcleo Colossal"] = {
342158,
},
["Kill Credit: Charge the Core"] = {
342161,
},
["Pegar Núcleo"] = {
342169,
},
["[DNT] Carry Core"] = {
342170,
356063,
},
["Inserir Núcleo"] = {
342188,
},
["Bênção Litonata"] = {
342189,
},
["[DNT] Ping Colossus"] = {
342192,
},
["O Botão"] = {
342193,
},
["Chaves do Mestre de Matilha"] = {
342195,
342220,
},
["[DNT] Balmedar's Portal"] = {
342197,
},
["[DNT] Summon Portal"] = {
342198,
413266,
},
["[DNT] Ping: Balmedar Open Portal"] = {
342201,
},
["Dissolver Almas Fundidas"] = {
342203,
},
["[DNT] Balmedar Cast Directed"] = {
342206,
},
["[DNT] Fade from White"] = {
342208,
},
["Set Falir Tracking Quest"] = {
342211,
},
["Preparar Felir"] = {
342212,
},
["[DNT] Teleport: Seat of the Priumus"] = {
342213,
},
["Glenzu Original (DNT)"] = {
342214,
},
["[DNT] Force Demon Creator to Fade"] = {
342215,
351495,
},
["Meleca de Gorm Extrapegajosa"] = {
342224,
},
["Boas-vindas do Príncipe Decaído"] = {
342217,
},
["Relaxa!"] = {
342223,
},
["Trigger Falir Quest"] = {
342226,
},
["TEST - Runecarving (DNT)"] = {
342230,
},
["Eco Arcano"] = {
1228220,
},
["Desafiando para um Duelo"] = {
342236,
},
["Teste dos Recrutas"] = {
342237,
},
["Alterar Tempo"] = {
347402,
348490,
},
["Massacre Perverso"] = {
342253,
342254,
},
["Convocar Forças das Sombras"] = {
342256,
342257,
342258,
342259,
342260,
},
["Lançamento Reverso: Duelo (JDA)"] = {
342263,
},
["Veias Ígneas"] = {
342266,
},
["[DNT] Kill Credit: Steward"] = {
342267,
},
["Controle Necrótico"] = {
342284,
342301,
},
["Queda Lenta + Queda Segura"] = {
342286,
348053,
1285736,
},
["Pecados e Sofrimento Inferiores"] = {
342287,
},
["Pecados e Sofrimento Superiores"] = {
342290,
},
["Cancel Phase Shift and Despawn [DNT]"] = {
342291,
},
["Fenda Górjea"] = {
342292,
},
["Lufadinha"] = {
342296,
},
["Rotacionador de Feitiços da Fase 1 do Curador Corretor"] = {
342297,
},
["Mecânico Comissário"] = {
342298,
352323,
},
["Dar Rede"] = {
342299,
},
["Percepção Eterna"] = {
342315,
},
["Salto Taquiônico"] = {
342317,
348275,
348279,
361034,
363125,
366941,
},
["Legendary Crafting - Teach Recipes - Blacksmithing (DNT)"] = {
342323,
},
["Legendary Crafting - Teach Recipes - Jewelcrafting (DNT)"] = {
342324,
},
["Legendary Crafting - Teach Recipes - Leatherworking (DNT)"] = {
342325,
},
["Legendary Crafting - Teach Recipes - Tailoring (DNT)"] = {
342327,
},
["Troca de Acessório"] = {
342329,
},
["Absorção Desalmada"] = {
342331,
},
["Enjoo de Buraco de Minhoca"] = {
342341,
},
["Subir aos Céus"] = {
342361,
342369,
372610,
376744,
377920,
386451,
396737,
1227916,
},
["Aumento da Velocidade de Movimento do Espírito Fugaz"] = {
342363,
},
["Wormhole A Lockout Aura"] = {
342367,
},
["Wormhole B Lockout Aura"] = {
342368,
},
["Concentração Feéria"] = {
342371,
},
["Sarmentos Feérios"] = {
342372,
},
["Tormentos Persistentes"] = {
342374,
},
["Ruminação Maliciosa"] = {
342376,
},
["Broker Curator Phase 2 Spell Rotator"] = {
342379,
},
["Broker Curator Phase 3 Spell Rotator"] = {
342380,
},
["Sementes de Extinção Míticas"] = {
342381,
},
["Infusão de Necropoder"] = {
342382,
342384,
},
["Mythic Crystal of Phantasms Ping"] = {
342383,
},
["Mythic Root of Extinction Ping"] = {
342385,
},
["Ciclo Pestífero Perdido da Baronesa"] = {
342387,
},
["Mythic Edge of Annihilation Ping"] = {
342388,
},
["Guiando Veículo 2"] = {
342389,
},
["Detonador de Almas de Maldo"] = {
342390,
},
["Cutilada de Abate"] = {
342391,
},
["Pisão Desafiador"] = {
342392,
342393,
},
["Lanterna do Júbilo Feério"] = {
342399,
},
["Voo Aterrorizante"] = {
342400,
342401,
342403,
342407,
342408,
342545,
},
["Rugido Vitorioso"] = {
342404,
},
["Estado Vitorioso"] = {
342405,
},
["Cogumelos Fioníricos"] = {
342409,
},
["Luvas do Mentemante"] = {
342411,
},
["Inoculação da Mente"] = {
342412,
},
["Berrador Mental Rachado"] = {
342413,
342414,
},
["Estratagema de Talbadar"] = {
342416,
},
["Pacote de Engenharia"] = {
342418,
},
["Mete na Corrente!"] = {
342419,
342420,
346955,
},
["Instruções Operacionais"] = {
342421,
},
["Armadura do Dançarino da Lâmina"] = {
342423,
342426,
},
["Sobrescrever Animação"] = {
342429,
360249,
360250,
376629,
},
["Cerveja Empapuçante"] = {
342444,
},
["Carbonatação Corrosiva"] = {
342445,
342446,
},
["Coroa de Flores"] = {
342447,
},
["Halo da Pureza"] = {
342448,
},
["Caldo de Osso Sem Coar"] = {
342453,
},
["Protetor Craniano"] = {
342454,
},
["Lente do Olho Vermelho"] = {
342455,
},
["Dança Contagiante"] = {
342456,
342457,
342856,
342861,
347342,
347347,
347355,
347364,
},
["Tremor Secundário Feério"] = {
342458,
342459,
348631,
},
["[DNT] Steward Selfie"] = {
342460,
342461,
},
["Rajada de Zagaias"] = {
342462,
342464,
},
["Só um Arranhãozinho"] = {
342463,
},
["Pássaro da Felicidade"] = {
342468,
},
["Teleporte de Kael'thas RP para Arena"] = {
342469,
},
["Ânima Profusa"] = {
342471,
},
["Kael'thas RP Teleportar para Longe"] = {
342473,
},
["[DNT] Carrying Crystal"] = {
342476,
},
["[DNT] Ping Steward Bard"] = {
342477,
342482,
},
["Bolsa de Seis Léguas"] = {
342483,
},
["Atenuamento Estígio"] = {
342484,
342485,
},
["Mestre da Travessa Caldinho"] = {
342490,
},
["9.0 Carry Maldraxxus Platter"] = {
342491,
},
["Posicionar o Sinalizador de Observação"] = {
342492,
},
["Bank Access [DNT]"] = {
342501,
},
["[DNT] Remove Items"] = {
342502,
447435,
},
["[DNT] Taming Failure Aura"] = {
342512,
},
["[DNT] Taming Failure Aura Remove Stack"] = {
342517,
},
["Refeição Empírea"] = {
342521,
342523,
},
["Tiros Calculados"] = {
342522,
},
["Disparos Generalizados"] = {
342526,
342529,
345635,
},
["Mail Access [DNT]"] = {
342527,
},
["[DNT] Abandon Flayedwing"] = {
342528,
},
["Lich Cosmetic Empowerment Channel"] = {
342533,
},
["Self Channel Cosmetic"] = {
342538,
},
["Aprimorador Neural de Ajudante"] = {
342540,
342541,
},
["Glândula Odorífera de Rato-da-gorja"] = {
342546,
342547,
},
["Empanturrado de Ratos-da-gorja"] = {
342549,
342556,
},
["[DNT] Corpse Pile Backup"] = {
342550,
},
["Elevação do Verme"] = {
342553,
},
["Abominação Abandonada"] = {
342558,
},
["Distorção da Estígia"] = {
342571,
347206,
347207,
},
["Summon Kobold Spirit (DNT)"] = {
344307,
344308,
},
["Torrão da Terra"] = {
342588,
},
["Echo Bullrider Cosmetic Missile"] = {
342575,
},
["Cobertura da Investida com Chifres"] = {
342591,
},
["Gave Revendreth Hat (DNT)"] = {
342594,
},
["Gave Maldraxxus Hat (DNT)"] = {
342596,
},
["Gave Bastion Hat (DNT)"] = {
342597,
},
["Gave Ardenweald Hat (DNT)"] = {
342598,
},
["Recompensa do Combatente Pecaminoso"] = {
342602,
345506,
345507,
345508,
345509,
},
["Recompensa do Desafiante Pecaminoso"] = {
342603,
345510,
345511,
345512,
345513,
},
["Recompensa do Rival Pecaminoso"] = {
342604,
345514,
345515,
345516,
345517,
},
["Recompensa do Duelista Pecaminoso"] = {
342605,
},
["Recompensa do Gladiador Pecaminoso"] = {
342608,
},
["Imunidade ao Poder de Maldraxxus"] = {
342610,
},
["Cancel Aura 342610"] = {
342611,
},
["Alma Salva"] = {
342616,
},
["Ataque Abominável"] = {
342618,
1238114,
},
["[DNT] LocReadySpellCast"] = {
342619,
},
["Início de Cenário FTB"] = {
342622,
},
["Repelir Kaal pt. 0 v2"] = {
342624,
},
["Florescência Drusta"] = {
342625,
342646,
342649,
},
["Sutura Malévola"] = {
342632,
},
["Vencedor do Duelo"] = {
342635,
},
["Flag Stormwind Extraction Complete (DNT)"] = {
342636,
},
["Carona Férrea"] = {
342638,
347220,
},
["Cobertura de Ânima"] = {
342647,
},
["Cobertura de Ânima Volátil"] = {
342648,
},
["Crafting Access [DNT]"] = {
342650,
},
["Infusão de Ânima Volátil"] = {
342655,
},
["Consumir Ânima Volátil"] = {
342659,
},
["Fortalecer Extrator"] = {
342661,
342663,
},
["Fêmur Musofóbico"] = {
342664,
},
["Caçador Asa do Deserto"] = {
365050,
},
["Cervídeo Régio Pálido"] = {
365040,
},
["PH Progenitor Spider"] = {
342677,
},
["Esvoaçante Vespoide"] = {
365046,
},
["Plantando Bomba"] = {
342679,
},
["Evocação de Engolidor"] = {
342682,
342683,
342684,
342687,
},
["PH Progenitor Wombat"] = {
342686,
},
["Manter Aura de Engolidor"] = {
342688,
342711,
342713,
342714,
},
["Ânima Volátil Devorada"] = {
342697,
},
["Infecção de Ânima Volátil"] = {
342698,
},
["Devorar Ânima Volátil"] = {
342700,
},
["Tormenta Infecta"] = {
342703,
},
["Carne Volátil"] = {
342710,
},
["Despejo Irapétrea"] = {
342712,
342722,
},
["Reproduzir RTC: Aprimoramento de Peça Central"] = {
342716,
342724,
},
["Upgrade Heart of the Forest 01 to 02 Credit [DNT]"] = {
342718,
},
["Upgrade Heart of the Forest 01 to 02 [DNT]"] = {
342719,
},
["Upgrade Heart of the Forest 02 to 03 Credit [DNT]"] = {
342720,
},
["Upgrade Heart of the Forest 02 to 03 [DNT]"] = {
342721,
},
["Montar em Ginete do Pesar"] = {
342727,
342756,
},
["Trajes Adequados"] = {
342730,
},
["Banquete Voraz"] = {
342732,
342733,
342735,
343271,
343272,
343273,
1290505,
1290516,
1290654,
1290662,
1290722,
1310211,
},
["Fingir de Morto Permanente (Sem Anim de Morte)"] = {
342734,
},
["Sutural"] = {
342737,
},
["Cosmetic Slime Missile Volley"] = {
342738,
342739,
},
["Patada Voraz"] = {
342740,
343274,
},
["Zolramus"] = {
342743,
},
["Congelamento Criogênico"] = {
342747,
342755,
},
["Nervos Congelados"] = {
342748,
},
["Cosmetic Slime Missile Volley Large"] = {
342749,
342750,
},
["Pergaminho de Bolhas"] = {
342760,
},
["Bubble Easter Egg (DNT)"] = {
342763,
},
["Phantasma Demon Cosmetic (DNT)"] = {
342766,
},
["Inspecionar Coercivo Górjuro"] = {
342769,
},
["Mortalha de Xennir"] = {
342773,
},
["Poder dos Perjuros"] = {
342778,
342784,
342790,
},
["Tributo do Margrave Krexus"] = {
342786,
},
["Arremessar Cadáver"] = {
342787,
},
["Base de Exibição de Terras Sombrias Mini: Grão-mestre Vole"] = {
342792,
},
["[DNT] Returned"] = {
342798,
343569,
343577,
},
["Melhor Amigo do Constructo"] = {
342803,
342825,
},
["Tormenta de Glaive"] = {
342857,
1244557,
},
["Suturrex"] = {
342821,
},
["Credit - Grandmaster Vole Convinced [DNT]"] = {
342827,
},
["Modo Difícil Concluído"] = {
342828,
342975,
},
["End Scene Event (DNT)"] = {
342831,
},
["Overseer Story Gossip (DNT)"] = {
342832,
},
["Grand Theft Shadehound Credit"] = {
342836,
},
["[DNT] Shadowlands - Sound Squisher"] = {
342837,
},
["Bolsa do Coletor Kash"] = {
342841,
},
["Mochila de Queda Segura"] = {
342842,
},
["Gato Grudento"] = {
342845,
},
["Borboletas"] = {
342846,
},
["Chapéu do Mágico"] = {
342851,
},
["Guinchado Ecoante"] = {
342862,
342863,
342864,
342865,
342866,
},
["Tornado do Saber"] = {
342878,
},
["Pretor Recuperado Evocado - Abandonar Veículo"] = {
342879,
},
["Poção de Passagem Desimpedida"] = {
342887,
},
["Olhar Agourento"] = {
342893,
},
["Desafiante Ascendido"] = {
342894,
},
["Monóculo de Intelectual"] = {
342895,
},
["Arma Sobressalente"] = {
342899,
},
["Infusão de Poder Ilimitado"] = {
342901,
},
["Caroneiro"] = {
342902,
},
["Muco Vomitado"] = {
342906,
},
["9.0 - Terras Sombrias - Oribos - Voar para o Bastião"] = {
342908,
},
["Chamar Garraguarda"] = {
342912,
},
["[DNT] Ping Khaliiq to do RP"] = {
342913,
},
["Ping Shandris"] = {
342917,
342918,
},
["Descenso"] = {
342919,
342921,
342923,
},
["[DNT] Summon Nelves"] = {
342927,
342944,
},
["Legendary Crafting - Finished - Cancel Auras"] = {
342930,
},
["Função na Caçada: Presa"] = {
342940,
},
["Função na Caçada: Predador"] = {
342942,
},
["DK Mount react Cooldown [DNT]"] = {
342943,
},
["[DNT] Summon Elves"] = {
342946,
342951,
},
["Presença Projetada"] = {
342950,
},
["Vehicle Teleport [DNT]"] = {
342956,
},
["Verificação de Status de Recompensa da Caçada"] = {
342959,
342960,
},
["Arremetida Canina"] = {
342963,
342965,
},
["Barreira de Osseína"] = {
342980,
},
["Fios da Pureza"] = {
342981,
},
["Resposta Errada"] = {
342982,
345057,
1287951,
},
["Efígie da Borrasca Pétrea"] = {
342985,
},
["Whisper [DNT]"] = {
342994,
},
["Patada às Cegas"] = {
343005,
},
["Visitante Inoportuno"] = {
343007,
343008,
},
["Norgannon's Sagacity - Move While Casting Aura (DNT)"] = {
343012,
},
["Recompensas da Caçada"] = {
343015,
347101,
347178,
347179,
347180,
348752,
348753,
348754,
348755,
},
["Impulso Vil Aprimorado"] = {
343017,
},
["Descenso Mortal"] = {
343020,
343021,
},
["Luz Lunar"] = {
343028,
},
["Segunda Batalha Celeste RTC"] = {
343030,
},
["Teleporte Primordial"] = {
343033,
344666,
344668,
344669,
344670,
345883,
345886,
345887,
},
["Send Event - Arena Greeting"] = {
343034,
343066,
},
["[DNT] Bugfix Spell"] = {
343045,
343760,
343761,
343762,
343901,
343962,
343985,
344204,
344381,
1235309,
1235311,
},
["Cleanup Aura"] = {
343049,
},
["Set Ohm Tracking Quest"] = {
343051,
},
["Preparar Ohm"] = {
343052,
},
["Ataque Entalhador"] = {
343055,
},
["Mestre Quebrafé"] = {
343061,
},
["Carapaça Férrea"] = {
343062,
},
["Investida Divina"] = {
343064,
343065,
343079,
},
["Show UI Widget [DNT]"] = {
343073,
348828,
348829,
348980,
350717,
},
["Cadáver Entediado"] = {
343074,
343075,
},
["Espeto Endurecido"] = {
343078,
343081,
},
["Talho de Paragão"] = {
343083,
},
["Shuriken Ricocheteante"] = {
343085,
343086,
},
["Lágrimas de Luto"] = {
343093,
},
["Marca do Artesão I"] = {
343099,
343184,
343195,
343204,
343679,
343684,
343691,
343697,
},
["Marca do Artesão II"] = {
343100,
343185,
343193,
343202,
343678,
343683,
343689,
343696,
},
["Frio Pungente"] = {
343101,
},
["Marca do Artesão III"] = {
343695,
},
["Marca do Artesão da Ilha Acorrentada"] = {
343103,
343188,
343189,
343200,
343676,
343694,
},
["Um Eco nas Trevas"] = {
343106,
},
["Dobrar da Véspera"] = {
343107,
},
["Vitória Maior"] = {
343108,
},
["Vitória Menor"] = {
343109,
},
["Redenção ao Redentor"] = {
343114,
343116,
345633,
},
["Selo do Cruzado"] = {
385728,
416770,
},
["Átticus"] = {
343123,
},
["Baú Gigante de Tesouro Épico"] = {
343124,
},
["Baluarte Pecalma"] = {
343126,
343135,
},
["Preparado de Calor Mortal"] = {
343148,
},
["Pisada Soberba"] = {
343149,
},
["[DNT] Generic Kyrian Vision Shader"] = {
343156,
},
["The Highlord's Vision Conversation"] = {
343157,
},
["Runa Congeladora de Almas"] = {
343158,
343166,
},
["Bicho-espinha"] = {
343161,
},
["Pedra em Erupção"] = {
343162,
343164,
343319,
},
["Obter Bicho-espinha"] = {
343163,
},
["Send Event - Food Vendor Greeting"] = {
343167,
},
["Teleporte para o Fundo"] = {
343168,
},
["A Mournblade Born Conversation"] = {
343176,
},
["The Jailer's Grasp Conversation"] = {
343178,
},
["The Jailer's Grasp 02 Conversation"] = {
343179,
},
["Ruína Ressonante"] = {
343203,
},
["Golpe do Caos Aprimorado"] = {
343206,
},
["Cutilada Concentrada"] = {
343207,
},
["Competidor Desonrado"] = {
343210,
},
["Projeção de Treinamento"] = {
343213,
343218,
},
["Fragmentos Ósseos Fraturados"] = {
343220,
},
["Ossos Ocos"] = {
343221,
},
["Passeio Silencioso"] = {
343227,
343234,
346704,
},
["Táxi Azul"] = {
343229,
343254,
345938,
},
["Bolsa de Ossos Elastoméricos"] = {
343231,
},
["Chagas Venenosas Ferventes"] = {
343237,
},
["Berserk: Assolar"] = {
343240,
},
["Projeção Auxiliar"] = {
343243,
},
["Injetores Venenosos de Reserva"] = {
343245,
},
["Fugir da Realidade"] = {
394110,
},
["Impulso Envenenado"] = {
343251,
},
["Massacre a Tiracolo"] = {
343255,
343256,
},
["Último Capítulo"] = {
343258,
},
["Espólios do Pecado"] = {
343270,
},
["Mesa de Centro"] = {
343286,
},
["Devorar Rato-da-gorja"] = {
343297,
},
["Estado de Alma Voando"] = {
343300,
},
["Meandering Story [DNT]"] = {
343301,
343310,
},
["Light Reading [DNT]"] = {
343307,
351175,
},
["Escudo Sanguíneo"] = {
343309,
},
["Despedaçamento Sanguíneo"] = {
343313,
},
["Pedra Desperta"] = {
343314,
343315,
345308,
345309,
345310,
345311,
},
["Maldição da Hargitas"] = {
343318,
},
["Maldição de Caraman"] = {
343321,
},
["Maldição de Moldovaak"] = {
343324,
},
["Maldição de Sindrel"] = {
343326,
},
["[DNT] Riding Aura"] = {
343327,
349773,
351276,
355341,
},
["[DNT] - Flavor 1"] = {
343328,
451304,
},
["[DNT] - Flavor 2"] = {
343329,
343800,
451919,
},
["[DNT] - Flavor 3"] = {
343330,
452139,
},
["[DNT] - Flavor 4"] = {
343331,
452173,
},
["[DNT] - Flavor 5"] = {
343332,
465988,
},
["[DNT] - Flavor 6"] = {
343333,
465991,
},
["[DNT] - Flavor 7"] = {
343334,
},
["[DNT] - Flavor 8"] = {
343335,
},
["[DNT] - Flavor 9"] = {
343336,
},
["[DNT] - Flavor 11"] = {
343338,
},
["[DNT] - Flavor 20"] = {
343339,
},
["[DNT] - Flavor 12"] = {
343340,
},
["[DNT] - Flavor 13"] = {
343341,
},
["[DNT] - Flavor 14"] = {
343342,
},
["[DNT] - Flavor 15"] = {
343343,
},
["[DNT] - Flavor 16"] = {
343344,
},
["[DNT] - Flavor 17"] = {
343345,
},
["[DNT] - Flavor 18"] = {
343346,
},
["[DNT] - Flavor 19"] = {
343347,
},
["[DNT] Lantern Riding"] = {
343349,
},
["[DNT] Lantern Teleport Self"] = {
343352,
},
["[DNT] Cancel Lantern Aura"] = {
343354,
},
["Impulso Gasoso"] = {
343358,
},
["Golpes Pútridos"] = {
343360,
},
["Set Lia Tracking Quest"] = {
343361,
},
["Preparar Lia"] = {
343363,
},
["Horrores Vorazes"] = {
344762,
},
["Dispensar Dragador"] = {
343373,
348799,
},
["Presença do Rei"] = {
343376,
},
["Açoites Espinhentos"] = {
343377,
},
["Dor Prolongada"] = {
343379,
},
["Ampola de Peçonha Sedenta"] = {
343380,
},
["Algibeira de Ampolas Organizadas"] = {
343381,
},
["Armamentos de Malha Umbrática"] = {
343382,
},
["Jaula de Ânima Transbordante"] = {
343388,
},
["Pisantes Silenciosos"] = {
343389,
343390,
343391,
},
["Rastros de Manto Cintilante"] = {
343392,
343439,
},
["Trama Pétrea"] = {
343400,
},
["Resistência às Intempéries"] = {
343404,
343405,
347523,
},
["Placas de Armadura Caninas"] = {
343406,
343407,
},
["Rapidez do Mensageiro"] = {
343408,
343409,
},
["Cortes Contritos"] = {
343412,
},
["Xale de Prisma Drapejado"] = {
343442,
343444,
},
["Mistura de Mercúrio"] = {
343446,
},
["Munhequeiras do Potencial Fluente"] = {
343449,
347525,
},
["Areia Soporosa Aterrorizante"] = {
343450,
343779,
},
["Rasgadores de Veia"] = {
343451,
343770,
},
["Metrônomo Silencioso"] = {
343452,
343782,
},
["Arremessar Semente Levemente Chamejante"] = {
343453,
343457,
},
["Correntes de Arma Celestiais"] = {
343454,
},
["Cancel Toss a Faintly Glowing Seed Overlay [DNT]"] = {
343455,
},
["Soqueiras Laminadas"] = {
343456,
},
["Palmilhas Feérias"] = {
343458,
},
["Fade Unconscious (DNT)"] = {
343459,
},
["Toss a Faintly Glowing Seed Area Trigger  [DNT]"] = {
343460,
},
["Balança da Ordem"] = {
343461,
343825,
},
["Pisões Cambaleantes"] = {
343468,
},
["Teleport to Recovery Chamber (DNT)"] = {
343469,
},
["Escudo Tritura-ossos"] = {
343470,
344423,
},
["9.0 Runecarver Memory - The Jailer (DNT)"] = {
343477,
471098,
},
["[DNT] Test of Faith Damage Amp"] = {
343480,
},
["Chamado de Crona"] = {
343485,
343486,
},
["Vulto Malévolo"] = {
343488,
343491,
},
["[DNT] What We Ride In the Shadows"] = {
343490,
},
["Jailer Take Memories - Runecarver RTC (DNT)"] = {
343492,
},
["Projeção Defensiva"] = {
343500,
},
["[DNT] Area Trigger Stun"] = {
343507,
},
["Shadowlands - Sound Squisher"] = {
343510,
},
["Tempestuosa"] = {
344429,
345898,
},
["[DNT] Waypoint 01"] = {
343523,
344591,
},
["[DNT] Waypoint 02"] = {
343524,
344592,
},
["[DNT] Waypoint 03"] = {
343525,
344593,
},
["[DNT] Waypoint 04"] = {
343526,
344594,
},
["Teleporte para Fora da Necrópole"] = {
343585,
},
["[DNT] Quaking Shockwave"] = {
343588,
},
["[DNT] Test of Faith Slowfall"] = {
343590,
},
["Evocar Garça Subjugada"] = {
343595,
},
["Estouro Estígio"] = {
343604,
1302487,
},
["[DNT] Showing Lich Assault"] = {
343608,
},
["[DNT] Pelagos Spawn Aura"] = {
343614,
},
["[DNT] Event: \"On Blackened Wings\" Started"] = {
343624,
},
["Mark 1"] = {
343628,
},
["Mark 2"] = {
343629,
},
["Mark 3"] = {
343630,
},
["Coleta de Tecidos das Terras Sombrias"] = {
343634,
},
["Cosmetic - Rope (Chest-> LeftHand, Demon Creator)"] = {
343645,
},
["Solstício"] = {
343647,
343648,
},
["[DNT] Racial Callouts"] = {
343649,
},
["[DNT] Ping Clones to Despawn/Update Phase"] = {
343653,
},
["Harmonia Celestial"] = {
343655,
1242405,
},
["[DNT] Trigger Despawn/Update with Delay [6s]"] = {
343658,
},
["Marca do Artesão Novato"] = {
343659,
343660,
343661,
343662,
343675,
343680,
343686,
343693,
},
["Cutilada Encadeada"] = {
343664,
},
["[DNT] Lantern Impact Effects"] = {
343665,
},
["Erguer Estandarte"] = {
344444,
},
["Maestria: Tecelagem Sombria"] = {
343690,
},
["Reset Phase"] = {
343703,
355905,
},
["Ping Heron Delivery (DNT)"] = {
343704,
},
["Harmonizando Almas"] = {
343707,
},
["Carry Ingredients (DNT)"] = {
343715,
},
["Emissário do Humildade"] = {
343720,
},
["Lições Aprendidas"] = {
343728,
},
["Reflexão Interior"] = {
343729,
},
["Rastreando Suprimentos de Culinária"] = {
343740,
},
["Cerveja Purificante Aprimorada"] = {
343743,
},
["Surpresa de Banana"] = {
343745,
},
["[DNT] Passenger Leaving Mikanikos Involuntary"] = {
343746,
},
["[DNT] Passenger Leaving Mikanikos Voluntary"] = {
343747,
},
["Escapamento de Supressão"] = {
343748,
347066,
347093,
},
["Chef Olho de Peixe"] = {
343756,
},
["Óbito Súbito"] = {
343769,
423136,
429844,
},
["[DNT] Credit: Tormented Amalgamation"] = {
343771,
343772,
},
["Pedra do Rolamento Eterno"] = {
343788,
343789,
348722,
},
["Nuvem de Penas"] = {
343790,
343791,
343792,
},
["Vento Engarrafado"] = {
343793,
343794,
},
["Munhequeiras dos Mestre Zen"] = {
343795,
},
["Theater of Pain - Portal Switch Cosmetics"] = {
343798,
},
["Laço Celestial"] = {
343822,
343823,
343824,
},
["Puxar para Baixo"] = {
343826,
},
["Lâmina Pesada"] = {
343828,
},
["[DNT] Passenger Begin Riding Bron"] = {
343831,
345671,
},
["[DNT] Passenger Begin Riding Mikanikos"] = {
343832,
},
["Espremendo"] = {
343833,
1231426,
1266800,
1283802,
1287548,
},
["[DNT] Follow Trigger"] = {
343834,
},
["Concluir Missão Mundial - Alquimia de Ardena"] = {
343837,
},
["[DNT] Passenger Leaving Bron Involuntary"] = {
343838,
},
["Junto e Misturado"] = {
343839,
},
["Concluir Missão Mundial - Alquimia do Bastião"] = {
343841,
},
["Evocar Caçadores"] = {
345225,
},
["Concluir Missão Mundial - Alquimia de Maldraxxus"] = {
343843,
},
["Concluir Missão Mundial - Alquimia de Revendreth"] = {
343844,
},
["Concluir Missão Mundial - Ferraria do Bastião"] = {
343845,
},
["Concluir Missão Mundial - Ferraria de Maldraxxus"] = {
343846,
},
["Concluir Missão Mundial - Ferraria de Revendreth"] = {
343847,
},
["Concluir Missão Mundial - Ferraria de Ardena"] = {
343848,
},
["Concluir Missão Mundial - Culinária de Revendreth"] = {
343849,
},
["Concluir Missão Mundial - Culinária do Bastião"] = {
343850,
},
["Concluir Missão Mundial - Culinária de Maldraxxus"] = {
343851,
},
["Concluir Missão Mundial - Culinária de Ardena"] = {
343852,
},
["Concluir Missão Mundial - Encantamento do Bastião"] = {
343853,
},
["Concluir Missão Mundial - Encantamento de Maldraxxus"] = {
343854,
},
["Concluir Missão Mundial - Encantamento de Revendreth"] = {
343855,
},
["Concluir Missão Mundial - Encantamento de Ardena"] = {
343856,
},
["Concluir Missão Mundial - Engenharia de Ardena"] = {
343857,
},
["Concluir Missão Mundial - Engenharia do Bastião"] = {
343858,
},
["Concluir Missão Mundial - Engenharia de Maldraxxus"] = {
343859,
},
["Concluir Missão Mundial - Engenharia de Revendreth"] = {
343860,
},
["Concluir Missão Mundial - Escrivania de Revendreth"] = {
343861,
},
["Concluir Missão Mundial - Escrivania de Maldraxxus"] = {
343862,
},
["Concluir Missão Mundial - Escrivania do Bastião"] = {
343863,
},
["Concluir Missão Mundial - Escrivania de Ardena"] = {
343864,
},
["Concluir Missão Mundial - Joalheria de Revendreth"] = {
343866,
},
["Concluir Missão Mundial - Joalheria de Maldraxxus"] = {
343867,
},
["Concluir Missão Mundial - Joalheria do Bastião"] = {
343869,
},
["Concluir Missão Mundial - Joalheria de Ardena"] = {
343870,
},
["Concluir Missão Mundial - Couraria de Revendreth"] = {
343871,
},
["Concluir Missão Mundial - Couraria de Maldraxxus"] = {
343872,
},
["Concluir Missão Mundial - Couraria do Bastião"] = {
343873,
},
["Concluir Missão Mundial - Couraria de Ardena"] = {
343874,
},
["Concluir Missão Mundial - Alfaiataria de Revendreth"] = {
343875,
},
["Concluir Missão Mundial - Alfaiataria de Maldraxxus"] = {
343876,
},
["Concluir Missão Mundial - Alfaiataria do Bastião"] = {
343877,
},
["Concluir Missão Mundial - Alfaiataria de Ardena"] = {
343878,
},
["Mordretha Spawn RP Conversation"] = {
343880,
},
["Rasgo Serrilhado"] = {
343881,
},
["RotS - Test Copy (DNT)"] = {
343886,
},
["Caçada Selvagem na Atividade"] = {
343887,
343888,
},
["Ímpeto Odioso"] = {
343893,
343894,
},
["Alma-suja"] = {
343895,
},
["[DNT] Kill Credit: Destroy Scroll"] = {
343897,
},
["Efígie Alma-suja"] = {
343898,
},
["O Olho Vigilante Dele"] = {
343922,
},
["Time Skip Prompt (DNT)"] = {
343925,
},
["[DNT] Event: \"Though the Shattered Sky\" Started"] = {
343944,
},
["9.0 Maldraxxus - Construir Abominação - Acessórios - Visuais de Cabeça (evocado)"] = {
343955,
},
["Vínculo de Pedra de Pecado"] = {
344354,
344355,
344356,
},
["[DNT] Bookkeeper Mnemis Spawn"] = {
343961,
},
["Vínculo Val'kyr"] = {
345928,
345929,
345930,
},
["Enviar Ping a Cativo"] = {
343966,
345401,
},
["Efeitos de Morte"] = {
343969,
343970,
343993,
},
["[DNT] Acolyte Spawn"] = {
343974,
},
["Limpeza de Isca Gormínea"] = {
343975,
345614,
},
["Congelado no Lugar"] = {
343980,
1265778,
},
["Spiritforged Aegis"] = {
343984,
},
["Forçar Enchimento da Barra"] = {
343991,
344085,
344105,
344187,
},
["[DNT] Bloodgorge"] = {
343994,
},
["Furar Carne"] = {
344003,
344004,
346305,
},
["Ensinar Nodo de Transporte: Repouso do Herói"] = {
344010,
},
["[DNT] Equip Spiritforged Aegis"] = {
344014,
},
["Dispensando"] = {
344016,
},
["9.0 Maldraxxus - Construir Abominação - Acessórios - Visuais de Ombros (evocado)"] = {
344017,
},
["9.0 Maldraxxus - Construir Abominação - Acessórios - Visuais de Costas (evocado)"] = {
344018,
},
["9.0 Maldraxxus - Construir Abominação - Acessórios - Visuais Diversos - Bandeira Pirata (evocado)"] = {
344024,
},
["[DNT] Summon Sylvar"] = {
344025,
344038,
},
["9.0 Maldraxxus - Construir Abominação - Acessórios - Visuais Diversos - Borboletas (evocado)"] = {
344028,
},
["9.0 Maldraxxus - Construir Abominação - Acessórios - Visuais de Cabeça (gerado)"] = {
344029,
},
["Foguete Alugado"] = {
344032,
},
["Foguete Alugado do Nublacuca"] = {
344034,
},
["Aura de Rastreamento de Tributo à Estátua"] = {
344036,
},
["Sondando"] = {
344039,
},
["Treasure"] = {
344042,
344043,
344044,
344045,
344046,
344047,
344048,
344049,
},
["Escolher Armadura de Batalha"] = {
344051,
},
["Vínculo Profundo"] = {
344052,
344053,
344057,
344059,
344060,
344061,
344068,
344069,
344070,
344072,
344073,
344074,
344076,
344077,
344078,
344079,
344080,
344081,
344087,
344088,
344089,
344090,
344091,
344093,
353870,
353871,
353886,
353887,
354025,
354026,
354129,
354130,
354195,
354196,
354204,
354205,
354252,
354253,
354257,
354258,
},
["Ativador de Tristeza à Deriva"] = {
344055,
},
["[DNT] Ping Andira"] = {
344058,
},
["Espeto Glutão"] = {
344153,
344154,
344155,
344158,
},
["Enviar Ping a Silvar"] = {
344065,
},
["Amarras Reforçadas"] = {
344066,
},
["[DNT] Refuge of Revendreth"] = {
344071,
},
["Runas Voláteis"] = {
344075,
},
["Chapéu do Dândi"] = {
344095,
},
["Suporte de Vela Elegante"] = {
344096,
},
["Piolho-de-cadáver Treinado"] = {
344097,
},
["Chapéu de Cozinheiro"] = {
344100,
},
["Chapéu de Ovo"] = {
344101,
},
["Sombrinha Comemorativa"] = {
344107,
},
["Equipamento de Pesca"] = {
344108,
},
["Barril de Peixe"] = {
344110,
410949,
},
["9.0 Maldraxxus - Construir Abominação - Acessórios - Visuais - Instruções Operacionais (evocado)"] = {
344115,
},
["Retorno Sináptico"] = {
344118,
},
["Clear Chromie Time (DNT)"] = {
344122,
},
["Cancel Polymorph (DNT)"] = {
344123,
},
["Lâmina Célere Poderosa"] = {
344128,
},
["[DNT] Kill Credit: Tidy Sparring Area"] = {
344132,
},
["[DNT] Clear Tracking Quest"] = {
344140,
344142,
362557,
443555,
1232810,
1257020,
},
["[DNT] Tracking Quest Cover"] = {
344144,
344145,
362558,
},
["Contenção de Visgo Contagioso"] = {
344147,
},
["Fórmula Purificadora"] = {
344148,
344149,
344150,
},
["Enviar Ping a Kyriano Morto"] = {
344151,
},
["Voar para Cálcis"] = {
344160,
},
["Voar para Zovaal"] = {
344161,
350396,
},
["Countdown"] = {
344162,
344163,
344164,
468946,
468947,
468948,
468951,
468953,
},
["Voar para o Crisol"] = {
344165,
},
["Voar para o Tresmálium"] = {
344167,
},
["Pedestal da Travessia da Fenda"] = {
344169,
},
["Explosion"] = {
344170,
},
["Fadiga da Fenda"] = {
344171,
},
["Check Attackers (DNT)"] = {
344178,
344183,
},
["Check Death  (DNT)"] = {
344180,
},
["Honra e Dominação"] = {
344182,
},
["Nível 60"] = {
344202,
},
["Evocar Trabucão"] = {
345226,
},
["9.0 Maldraxxus - Construir Abominação - Acessórios - Visuais Diversos - Bandeira de Facção (evocado)"] = {
344223,
},
["9.0 Maldraxxus - Construir Abominação - Acessórios - Visuais Diversos - Arma Sobressalente (evocado)"] = {
344224,
},
["Credit - Finished Art RP [DNT]"] = {
344246,
},
["Scene End  (DNT)"] = {
344267,
344386,
},
["Ysera: Dragon to Elf [DNT]"] = {
344302,
},
["[DNT] Cancel Conversation: Purity Complete"] = {
344306,
},
["Sombras do Infortúnio"] = {
344313,
344315,
344830,
345556,
345557,
},
["Poção da Velocidade do Mentor Espiritual"] = {
344316,
},
["Represália do Infortúnio"] = {
344317,
},
["[DNT] Cancel Ride Aura"] = {
344321,
},
["[DNT] Animacone Collected 01"] = {
344327,
},
["[DNT] Cancel Animacones Collected"] = {
344328,
},
["[DNT] Tranquil Pools Bonus Objective Completed"] = {
344329,
},
["[DNT] Animacone Collected 02"] = {
344331,
},
["[DNT] Animacone Collected 03"] = {
344332,
},
["[DNT] Animacone Collected 04"] = {
344333,
},
["Glifo do Camaleão Veloz"] = {
344336,
},
["Glifo do Camaleão Aquático"] = {
344338,
},
["Glifo do Camaleão Aéreo"] = {
344342,
},
["Sentinela Teimosa"] = {
344345,
347673,
},
["Malícia Anormal"] = {
344358,
389811,
},
["Artes Ancestrais"] = {
344359,
1268932,
1268936,
1268939,
1269163,
},
["Determinação do Liberador"] = {
344395,
},
["Anima Visual Test"] = {
344396,
},
["[DNT] Undeath's Mark"] = {
344398,
},
["Dar Guarda-sol"] = {
344406,
352284,
},
["Canaz-sombra Contido"] = {
344410,
},
["Convocar Atormentados"] = {
344411,
346487,
},
["Câmara da Juíza"] = {
344420,
351743,
},
["Borralho Estabilizante"] = {
344428,
},
["Jogar Cinzas"] = {
344430,
},
["A Seu Serviço"] = {
344432,
},
["Tormento Ululante"] = {
344435,
},
["Tormento Apagador de Lembranças"] = {
344436,
},
["Extração de Memória"] = {
344440,
},
["[DNT] Fixate Warning"] = {
344445,
},
["[DNT] Flight Hygiene"] = {
344446,
},
["Escória de Alma"] = {
344449,
344458,
344460,
},
["Shared: Mirror Visuals (Dissolve Out Only) [DNT]"] = {
344450,
},
["[DNT] Unleash Missile"] = {
344468,
},
["Explosão de Orbe"] = {
344469,
344470,
},
["Criassombras"] = {
344471,
},
["Poder Puro"] = {
344472,
346380,
},
["Update Phase Shift and Zone Aura"] = {
344473,
},
["Player Is Near Forge of Bonds [DNT]"] = {
344476,
},
["[DNT] Cosmetic Face Dest"] = {
344480,
},
["Dissipar Visão"] = {
344490,
},
["Erupção Reverberante"] = {
344495,
344496,
344682,
344685,
344710,
344718,
344719,
},
["Conversa de Liberar Margore"] = {
344499,
},
["Trilha do Cliente"] = {
344517,
},
["Olfato Aguçado"] = {
344533,
},
["Etiqueta Venthyr"] = {
344551,
},
["Protocolos Maldraxxi"] = {
344555,
},
["Etiqueta de Ardena"] = {
344556,
},
["Pigmento de Lodo Preto"] = {
344558,
},
["Pigmento de Lodo Azul"] = {
344559,
345904,
},
["Pigmento de Lodo Verde"] = {
344560,
},
["Pigmento de Lodo Borbulhante"] = {
344561,
},
["Coifa de Dragador de Couro"] = {
344562,
},
["Corte de Cabelo Espetado"] = {
344563,
},
["Corte de Cabelo Leve e Solto"] = {
344564,
},
["Corte Clássico"] = {
344565,
},
["Gibão de Manga Comprida"] = {
344568,
},
["Gibão de Manga Curta"] = {
344569,
},
["Deimorcego Infante"] = {
344570,
},
["Pônei Profano"] = {
344571,
},
["Reflexão Profunda"] = {
344580,
},
["Estilhaços de Lembrança Esmaecida"] = {
344581,
344583,
},
["Ensinamentos Esfarrapados"] = {
344588,
},
["Efeito de Portal: Oribos"] = {
344603,
359475,
},
["Criar Cena"] = {
344604,
344826,
344940,
},
["Puxar Corrente de Cofre"] = {
344607,
},
["Ensinar Nodo de Transporte"] = {
344609,
344610,
344611,
344612,
387233,
},
["Tutorial Removal (DNT)"] = {
344616,
344619,
344622,
344630,
344633,
344635,
},
["Ativação do Portão"] = {
344617,
344996,
344997,
344998,
},
["[DNT] PVP Chaos"] = {
344624,
},
["Iniciar a Corrida"] = {
344647,
},
["Nova de Gelo de Lich"] = {
344650,
},
["Tratador de Morte da Gorja"] = {
344654,
},
["Vulnerabilidade Reverberante"] = {
344655,
},
["[DNT] Periodic PVP Trigger"] = {
344656,
},
["Turalyon Throne Sit"] = {
344660,
},
["Frasco de Esclarecimento"] = {
344671,
344672,
344673,
},
["9.0 Maldraxxus - Construir Abominação - Acessórios - Visuais de Ombros (gerado)"] = {
344674,
},
["9.0 Maldraxxus - Construir Abominação - Acessórios - Visuais de Costas (gerado)"] = {
344675,
},
["9.0 Maldraxxus - Construir Abominação - Acessórios - Visuais Diversos - Borboletas (gerado)"] = {
344676,
},
["9.0 Maldraxxus - Construir Abominação - Acessórios - Visuais Diversos - Bandeira de Facção (gerado)"] = {
344677,
},
["9.0 Maldraxxus - Construir Abominação - Acessórios - Visuais Diversos - Arma Sobressalente (gerado)"] = {
344678,
},
["[DNT] Flying Spawn"] = {
345235,
},
["9.0 Maldraxxus - Construir Abominação - Acessórios - Visuais - Instruções Operacionais (gerado)"] = {
344679,
},
["9.0 Maldraxxus - Construir Abominação - Acessórios - Visuais Diversos - Bandeira Pirata (gerado)"] = {
344680,
},
["Proteções da Serpente"] = {
344720,
},
["Proteção à Pestilência"] = {
344741,
},
["Ações em Azeroth: Aura Guardiã de Missão Cumprida de Alonso"] = {
344749,
},
["Vínculo de Almas: Pelagos"] = {
344756,
345645,
},
["Vínculo de Almas: Kleia"] = {
344757,
345646,
},
["Vínculo de Almas: Mikâniko"] = {
344758,
345648,
},
["Aprender Habilidade de Classe + Kyriana"] = {
344763,
},
["Cabeça de Abóbora"] = {
344765,
1258787,
},
["Fungo Craniano"] = {
344766,
},
["Coroa Indigna"] = {
344770,
},
["Force Target's Party to Cancel Conversation (Points 0) [DNT]"] = {
344779,
},
["Concede Ânima-reserva"] = {
344780,
},
["Penitência por Vulgaridade"] = {
344786,
344787,
344788,
344789,
344790,
},
["Cogumelos Dorsais"] = {
344796,
},
["Mochila de Gravidade Desenergizada"] = {
344797,
},
["Bichano de Ombro"] = {
344798,
},
["[DNT] Jump Dest"] = {
344799,
},
["Redefinir Histórico de Pactos de Alts"] = {
344804,
},
["Redefinir TODO o Histórico de Pacto"] = {
344805,
},
["Redefinir Troca de Pacto para Alts"] = {
344807,
},
["Feérios Noturnos - Redefinir Troca de Pacto para Alts"] = {
344808,
},
["Kyrianos - Redefinir Troca de Pacto para Alts"] = {
344809,
},
["Venthyr - Redefinir Troca de Pacto para Alts"] = {
344810,
},
["Necrolordes - Redefinir Troca de Pacto para Alts"] = {
344811,
},
["Feérios Noturnos - Redefinir TODO o Histórico de Pacto"] = {
344812,
359349,
359819,
},
["Kyrianos - Redefinir TODO o Histórico de Pacto"] = {
344813,
359348,
359820,
},
["Venthyr - Redefinir TODO o Histórico de Pacto"] = {
344815,
359347,
359821,
},
["Necrolordes - Redefinir TODO o Histórico de Pacto"] = {
344816,
359346,
359823,
},
["[DNT] Carry Crate"] = {
344822,
1290500,
1313863,
},
["[DNT] Hold Sack"] = {
344823,
370791,
},
["[DNT] Read Scroll"] = {
344824,
},
["Complete Objective [DNT]"] = {
344834,
},
["[DNT] Shared Health Idle"] = {
344835,
344837,
},
["Quest Abandon: Teleport [DNT]"] = {
344845,
344846,
},
["Elegia Dissonante"] = {
344847,
},
["Previsão de Tristeza à Deriva"] = {
344853,
},
["Desaparecimento do Chamado das Evocações"] = {
344877,
},
["Soulkeeper Attach (DNT)"] = {
344903,
344905,
344906,
},
["[DNT] Exit Scenario"] = {
344920,
},
["Estripa"] = {
344923,
},
["Reposição"] = {
344929,
461092,
461097,
461116,
461117,
},
["Ambiência"] = {
344937,
},
["Reproduzir Vídeo de Shadowlands"] = {
344964,
},
["Vínculo de Almas: Arquiteto da Peste Marileth"] = {
344967,
345650,
},
["Vínculo de Almas: Emeni"] = {
344968,
},
["Vínculo de Almas: Osseira Heirmir"] = {
344969,
345649,
},
["9.0 Maldraxxus - Arena Saftey Trigger - Cancel all Containment Auras (MDE)"] = {
345006,
},
["Substituição de Contêineres"] = {
345013,
},
["Predador Sorrateiro"] = {
345020,
},
["Anel de Proteção"] = {
345023,
345026,
345412,
345978,
},
["Cena: SiT"] = {
345033,
},
["Flag Tracking Quest: Runecarver Jailer Memory (DNT)"] = {
345039,
},
["Constructo de Almas Fundidas - Abandonar Veículo"] = {
345041,
},
["Placing (DNT)"] = {
345042,
},
["Talking Head (DNT)"] = {
345043,
},
["Báculo de Reserva"] = {
345052,
},
["Atirar Moeda"] = {
345055,
436654,
},
["[DNT] Blinded by the Light - Cutscene Complete"] = {
345058,
},
["Modo Difícil"] = {
345065,
},
["Evocar Saqueável"] = {
345069,
345070,
},
["Evocar Reservânima Volátil"] = {
345072,
},
["Evocar Casulo de Ânima Instável"] = {
345073,
},
["Evocar Reservânima Explosivo"] = {
345074,
},
["Evocar Recipiente de Ânima Perigoso"] = {
345075,
},
["Aprendiz Pronto"] = {
345085,
345087,
345088,
345089,
345090,
345091,
345092,
345093,
345094,
345095,
345096,
345097,
},
["Aprendiz em Recarga"] = {
345086,
},
["Traz o Trabucão"] = {
345100,
},
["Talhasa"] = {
345102,
345182,
345183,
},
["Amigos Penosos"] = {
345107,
},
["Convocação da Caçada"] = {
345110,
},
["Cravespinhos"] = {
345111,
},
["Pó de Piscadinha"] = {
345112,
345168,
},
["Reanimador Espectrofásico Descartável"] = {
345179,
},
["[DNT] Jailer Holds Baine"] = {
345139,
},
["Stygia Collected (DNT)"] = {
345141,
},
["Estilhaços Calcinantes"] = {
345142,
345143,
},
["Ecos do Sofrimento"] = {
345145,
345146,
345149,
345150,
345152,
345153,
},
["Chamas Resfriadas"] = {
345156,
345157,
},
["Soulkeeper Obtained (DNT)"] = {
345158,
},
["Desafio de Zo'sorg"] = {
345161,
345162,
345921,
345922,
345923,
},
["Derrota no Desafio de Zo'sorg"] = {
345163,
345164,
},
["Efeito de Entrega do Artefato"] = {
345165,
},
["Artefato Oculto Descoberto"] = {
345171,
},
["Complete Daily Rep Tracking Quest"] = {
345184,
},
["[DNT] Maw Channel Omni Hover"] = {
345192,
},
["Soul Ward (DNT)"] = {
345197,
345198,
},
["[DNT] Cooldown Reset and Energy Clear"] = {
345200,
358832,
},
["Amuleto de Kel'Thuzad"] = {
345203,
},
["Play Flute - Dredgers (DNT)"] = {
345222,
1222966,
1222972,
},
["Evocar Comissários"] = {
345224,
},
["Soltando Almas"] = {
345240,
345276,
345277,
345278,
348836,
348837,
348838,
348839,
348840,
348841,
348842,
348843,
348844,
348845,
348846,
348847,
348848,
},
["Souls Released (DNT)"] = {
345241,
},
["Reverse Cast: Attack1H (Target Parry) [DNT]"] = {
345247,
},
["Reverse Cast: Attack1H (Target CombatWound) [DNT]"] = {
345248,
},
["Cosmetic - Attack1HPierce (Target CombatWound) [DNT]"] = {
345249,
},
["Reverse Cast: Attack1HPierce (Target CombatWound) [DNT]"] = {
345250,
},
["Duel: Victory [DNT]"] = {
345253,
},
["Special1H>CombatWound [DNT]"] = {
345255,
},
["Tributo a Krexus"] = {
345257,
345269,
345270,
345271,
345272,
},
["Duel: Defeat [DNT]"] = {
345261,
},
["Reverse Cast: Special1H (Target CombatWound) [DNT]"] = {
345262,
},
["Krexxus Ping"] = {
345268,
},
["Grito de Guerra de Krexus"] = {
345274,
},
["Crypt Trigger"] = {
345281,
},
["Raio da Eternidade"] = {
345286,
345287,
},
["[DNT] Pulse Threat"] = {
345288,
345290,
345830,
},
["Knockback Self 3 [DNT]"] = {
345289,
},
["Travessia para o Bosque Plácido"] = {
345302,
},
["Dentro da Necrópole"] = {
345303,
},
["Jogar Vinho"] = {
345304,
},
["Vigília do Carcereiro"] = {
345312,
},
["Racha-crânio"] = {
345315,
},
["Glifo de Assimilação"] = {
345320,
},
["Corte no Pescoço"] = {
345321,
},
["Ping Instructor"] = {
345322,
},
["Prudência"] = {
345325,
},
["Batendo em Você 2020"] = {
345326,
},
["[DNT] Player Buff Enable Footpads"] = {
345327,
},
["Silêncio da Sepultura"] = {
345329,
},
["[DNT] Player Buff Enable Spear"] = {
345330,
},
["[DNT] Player Buff Enable Phial"] = {
345332,
},
["[DNT] Player Buff Enable Ring"] = {
345333,
},
["[DNT] Player Buff Enable Vial"] = {
345334,
},
["Cargas"] = {
345338,
},
["[DNT] PoA Playtest Cheat"] = {
345346,
},
["Escala"] = {
345347,
},
["Copy Me"] = {
345348,
345386,
},
["[DNT] Magister Soul Channel"] = {
345355,
},
["Cancelar Cargas"] = {
345356,
},
["Raiva Odiosa"] = {
345361,
},
["Infusão de Lodo"] = {
345364,
},
["Consertando..."] = {
345367,
345369,
},
["[DNT] Shadowlands - Sound Squisher - Cancel Aura"] = {
345374,
},
["Ressaca na certa"] = {
345384,
},
["Sementes de Catalisador"] = {
345387,
},
["[DNT] Z'rali Rescue Credit"] = {
345394,
},
["Desafio do Paragão"] = {
345398,
345399,
},
["[DNT] Player Buff Enable Aegis"] = {
345403,
},
["Marcar Missão - Jaula de Nina"] = {
345404,
},
["Altar da Dominação"] = {
345405,
},
["Expor Orgulho"] = {
345415,
345418,
},
["[DNT] Prideful Atonement"] = {
345416,
},
["Inquisidor Piedoso"] = {
345419,
},
["Saw Bwonsamdi (DNT)"] = {
345430,
},
["[DNT] Corpse Catcher"] = {
345438,
1243400,
1243402,
},
["[DNT] Ping Brokers"] = {
345440,
},
["Proteção Simbiótica"] = {
345441,
},
["[DNT] Flag Quest: Intro Complete"] = {
345445,
345446,
},
["Desbloqueio da Balsa Kultirena"] = {
345450,
},
["[DNT] Convo: \"Through the Shattered Sky\" Started"] = {
345458,
},
["Intro da Gorja - Cena do Cadáver 01"] = {
345460,
},
["Mordisco Gigante"] = {
345461,
},
["Intro da Gorja - Cena do Cadáver 02"] = {
345467,
},
["Intro da Gorja - Cena do Cadáver 03"] = {
345468,
},
["[DNT] Flag Tracking Event"] = {
345470,
345472,
345473,
345475,
345476,
345477,
345478,
345479,
345480,
},
["Dom da Arconte"] = {
345484,
345485,
345537,
345538,
},
["[DNT] Sire Denathrius Slain"] = {
345481,
},
["Avançar O preço da informação"] = {
345486,
},
["Avançar Interrogando os habitantes"] = {
345491,
},
["Is This A Repeat? [DNT]"] = {
345492,
},
["Bênção do Arconte"] = {
345499,
},
["[DNT] Contrivance Protection"] = {
345518,
},
["Arquejo da Multidão"] = {
345519,
},
["Esmagamento de Manopla"] = {
345520,
357081,
358748,
365723,
},
["Confusão do Teurgo Louco"] = {
345524,
},
["[DNT] Ping-Vole"] = {
345529,
},
["Chamas Necróticas"] = {
345532,
},
["[DNT] Equipment VFX Enabler Cover Spell"] = {
345572,
},
["Cabeça Removida"] = {
345579,
345597,
},
["Choque Piroclástico"] = {
345594,
},
["Carcaça Inútil"] = {
345596,
},
["Atira uma Semente"] = {
345599,
345605,
345621,
},
["Flag Quest (DNT)"] = {
345600,
},
["[DNT] Lucille Untied"] = {
345601,
},
["[DNT] [ASC] - The Blade is Forged"] = {
345602,
345911,
},
["Reposição da Alma"] = {
345606,
345607,
},
["Forjatelo Esquecido"] = {
345608,
},
["Toss A Seed Aura [ DNT]"] = {
345610,
},
["[DNT] The Jailer's Grasp"] = {
345611,
345612,
},
["Bênção da Serenidade"] = {
345615,
},
["Cabeça Obtida"] = {
345619,
},
["Reproduzir Introdução da Juíza"] = {
345622,
},
["Estouro da Morte"] = {
345623,
},
["Remorso"] = {
345632,
},
["Vínculo de Almas: Niya"] = {
345641,
},
["Vínculo de Almas: Tece-sonhos"] = {
345643,
},
["Vínculo de Almas: Capitã de Caça Korayn"] = {
345644,
},
["Vínculo de Almas: Princesa Emeni"] = {
345651,
},
["Vínculo de Almas: General Draven"] = {
345652,
372692,
},
["Vínculo de Almas: Theotar"] = {
345654,
372694,
},
["[DNT] Crystal Active West (MDE)"] = {
345657,
},
["[DNT] Crystal Active East (MDE)"] = {
345663,
},
["Toque do Aspirante"] = {
345666,
},
["[DNT] Snapped"] = {
345670,
},
["Infusão de Carne"] = {
345672,
},
["[DNT] A Mourneblade Born"] = {
345682,
},
["Vantagem do Vencedor"] = {
345686,
},
["Exemplo - Específico para Montaria"] = {
345692,
},
["Rapidez Feéria"] = {
345694,
},
["Favorecimento Realizado"] = {
345702,
},
["Requisições Cumpridas"] = {
345703,
},
["Kit do Ferreiro Kyriano"] = {
345713,
},
["Tornando-se Venthyr"] = {
345715,
},
["Para Trás!"] = {
345717,
345718,
},
["Restrictive Targeting"] = {
345720,
353530,
},
["Grupo Reunido"] = {
345722,
},
["Avançar Explore mais a Thanator"] = {
345733,
},
["Avançar Procurando Thrall"] = {
345736,
},
["União com as Sombras"] = {
345737,
},
["[DNT] Gurney Visual"] = {
345752,
},
["Bolsa de Carteiro do Comissário"] = {
345757,
},
["[DNT] RTC - SIN"] = {
345759,
},
["Ábaco Dourado"] = {
345760,
},
["Célula de Contenção"] = {
345763,
345764,
345765,
348031,
348032,
},
["Protocolo de Contenção"] = {
345766,
347925,
},
["Redefinir"] = {
345768,
361740,
373906,
397457,
403560,
406541,
407101,
407105,
407106,
407130,
412817,
},
["Guardião dos Feérios"] = {
345769,
345771,
},
["Apreensão de Contrabando"] = {
345996,
345997,
346006,
346096,
},
["[DNT] Summon Memory"] = {
345784,
345785,
},
["Cinto de Ferramentas do Artífice"] = {
345786,
},
["[DNT] Ring"] = {
345792,
},
["[DNT] Jaina Teleport"] = {
345813,
},
["[DNT] Jaina Teleport: Thrall"] = {
345816,
},
["[DNT] Jaina Teleport: Mograine"] = {
345817,
},
["[DNT] Jaina Teleport: DK 01"] = {
345818,
},
["[DNT] Jaina Teleport: DK 02"] = {
345819,
},
["[DNT] Stack Counter"] = {
345821,
},
["[DNT] Stack Counter 01"] = {
345822,
},
["[DNT] Stack Counter 02"] = {
345823,
},
["[DNT] Stack Counter 03"] = {
345824,
},
["[DNT] Stack Counter 04"] = {
345825,
},
["[DNT] Prince Renathal - Abandon"] = {
345826,
},
["[DNT] Threat +60% and Pulse 100"] = {
345827,
},
["Predestinação"] = {
345829,
},
["[DNT] Harvester of Wrath - Phase"] = {
345834,
},
["Enchanted Instrument [DNT]"] = {
345839,
345855,
345860,
},
["Evocar Demônio Formal"] = {
345856,
},
["Mordomo Demônio Formal"] = {
345857,
},
["Frenesi Focado"] = {
345862,
1244544,
},
["Medidas de Segurança"] = {
345869,
345870,
},
["[DNT] Spawn Note Periodic Controller"] = {
345873,
},
["Onda da Morte"] = {
345889,
351100,
357871,
},
["Carry Winter Veil Gift [DNT]"] = {
345888,
},
["Theotar - Winter Veil [DNT]"] = {
345890,
},
["[DNT] In Jail"] = {
345891,
},
["Medalhão de Serviço"] = {
345894,
},
["Brinquedo Favorito do Gelequito"] = {
345907,
345908,
},
["[DNT] Jaina Beam"] = {
345903,
},
["[DNT] Jailer Beam"] = {
345909,
},
["Véspera da Convocação"] = {
345916,
},
["[DNT] Afterlives: Revendreth"] = {
345913,
},
["Dredger: Hold Paper Airplane [DNT]"] = {
345920,
},
["Fish Head on Invis Stalker [DNT]"] = {
345924,
},
["Segurando Cinzel + Lapidando Gema"] = {
345925,
},
["Parada Súbita"] = {
345926,
},
["[DNT] Player Appearance"] = {
345940,
345948,
345949,
345950,
345952,
345953,
},
["Ping Slime"] = {
345947,
345959,
345960,
},
["Crescendo..."] = {
345961,
376876,
},
["[DNT] Interact Cover"] = {
345967,
},
["Rastreador de Missão de Croman"] = {
345969,
},
["legal"] = {
345974,
},
["Summon Baby Slime"] = {
345983,
},
["Prontidão para o Combate"] = {
393463,
},
["Bolsa de Tecido Amortalhado"] = {
345985,
},
["Bornal de Seda Desluminada"] = {
345986,
},
["Protocolo de Ataque"] = {
345991,
345993,
345994,
345995,
},
["Segurança Armada"] = {
345992,
346195,
346201,
348274,
348366,
348731,
},
["Tornar Inerte"] = {
345999,
1317846,
},
["[DNT] Test Cooldowns"] = {
346005,
},
["Pular Tutoriais do Pacto"] = {
346015,
346016,
346017,
346018,
},
["Instruções de Armadura de Umbromedo"] = {
346019,
},
["Desenhos de Joias de Umbromedo"] = {
346020,
},
["Instruções de Armadura de Tritura-ossos"] = {
346021,
},
["Instruções de Armadura de Courúmbreo"] = {
346022,
},
["Instruções de Armadura de Véu Atroz"] = {
346023,
},
["Play Spotlight Bunny Legion Backup [DNT]"] = {
346024,
},
["Learn Spell - Cosmetic - Caster Only (DNT)"] = {
346025,
},
["Cesta Sem Fim"] = {
346026,
},
["Capture Players (DNT)"] = {
346031,
},
["Re-apply Aura (DNT)"] = {
346033,
346203,
},
["Arrombando Cadeados"] = {
346047,
},
["Armas Forjadas na Gorja"] = {
346048,
346049,
346050,
346051,
346053,
346054,
346056,
},
["Segurança Cifrada"] = {
346058,
},
["[DNT] Sleep State"] = {
346062,
346063,
},
["Cosmetic Anima Chest"] = {
346064,
},
["Indicador do Portal Ativo"] = {
346065,
1242879,
},
["Indicador do Portal-alvo Laranja"] = {
346066,
},
["[DNT] Egg Spawn"] = {
346067,
},
["Indicador do Portal-alvo Amarelo"] = {
346068,
},
["Indicador do Portal-alvo Verde"] = {
346069,
},
["Indicador do Portal-alvo Azul"] = {
346070,
},
["Indicador do Portal-alvo Roxo"] = {
346071,
},
["Ver Portal Ativo"] = {
346072,
},
["Ver Indicador do Portal-alvo Laranja"] = {
346073,
},
["Ver Indicador do Portal-alvo Amarelo"] = {
346074,
},
["Ver Indicador do Portal-alvo Ver Verde"] = {
346075,
},
["Perturbando"] = {
346076,
},
["Ver Indicador do Portal-alvo Ver Azul"] = {
346077,
},
["Ver Indicador do Portal-alvo Ver Roxo"] = {
346078,
},
["[DNT] Summon Devourer"] = {
346079,
},
["[DNT] Reverse Cast"] = {
346081,
449505,
},
["Show Red Portal Area Trigger"] = {
346082,
},
["Show Orange Portal Area Trigger"] = {
346083,
},
["Show Yellow Portal Area Trigger"] = {
346085,
},
["Show Green Portal Area Trigger"] = {
346086,
},
["Show Blue Portal Area Trigger"] = {
346087,
},
["Show Purple Portal Area Trigger"] = {
346088,
},
["Armadura da Dominação"] = {
346095,
},
["Festive Globgrog"] = {
346098,
},
["Area Trigger Friction Test"] = {
346099,
},
["Festive Devos"] = {
346100,
},
["Festive Denathrius"] = {
346101,
},
["Festive Council of Blood"] = {
346102,
346110,
},
["Windwalker Monk Two-Hand Adjustment"] = {
346104,
},
["Ruína Decepante"] = {
346105,
346106,
346265,
346266,
346267,
350549,
},
["Play Spotlight Bunny Stab World Backup [DNT]"] = {
346108,
},
["Abraço Facial"] = {
346109,
},
["Trama Sombria - Passivo de Ativação de Mascote"] = {
346112,
},
["Play Spotlight Bunny BFA Backup [DNT]"] = {
346114,
},
["Meneios Rasgantes"] = {
346116,
346876,
346877,
},
["Entranhas do Caos"] = {
346117,
},
["[DNT] Force Cast"] = {
346118,
},
["[DNT] Summon Mite"] = {
346119,
},
["Toque das Chamas"] = {
346121,
357392,
370176,
},
["Serpente do Visgo"] = {
346141,
},
["Festive Corrus"] = {
346144,
},
["Festive Decayspeaker"] = {
346146,
},
["Festive Longbranch"] = {
346147,
},
["Festive Zelgar"] = {
346148,
},
["Festive Thonar"] = {
346149,
},
["Verificação de Jogadores na Instância"] = {
346150,
},
["Festive Skoldus"] = {
346153,
},
["Projétil, Depois Guiar"] = {
346155,
},
["Festive Soulmass"] = {
346156,
},
["Festive Kosarus"] = {
346158,
},
["Festive Malleare"] = {
346159,
},
["Festive Sentinel"] = {
346161,
},
["Festive Watchers of Death"] = {
346162,
},
["Festive Warden of Souls"] = {
346163,
},
["Festive Binder Baritas"] = {
346164,
},
["History of Corruption [DNT]"] = {
346166,
},
["Festive Synod"] = {
346175,
},
["Abduzido"] = {
346882,
1307160,
},
["Festive Cromwell"] = {
346178,
},
["Abduzir"] = {
346180,
346892,
1307153,
1307155,
},
["[DNT] PoA Boss Tracker"] = {
346183,
346190,
},
["Personal Phase (DNT)"] = {
346185,
352741,
},
["Target (DNT)"] = {
346187,
},
["Clear Stun (DNT)"] = {
346194,
},
["Clear Personal Phase (DNT)"] = {
346196,
},
["Cover (DNT)"] = {
346197,
},
["Wall (DNT)"] = {
346198,
358338,
},
["Sair do tutorial"] = {
346199,
346200,
453420,
453430,
},
["Absorbing (DNT)"] = {
346206,
346207,
346211,
372189,
},
["Andassombras"] = {
457057,
},
["Forçar Solvente"] = {
346213,
},
["Ativar Reservatório de Santuário"] = {
346214,
},
["Player Is Near Sanctum Reservoir [DNT]"] = {
346215,
},
["Acesso à Thanator: Corredores Serpenteantes"] = {
346217,
},
["Base da Luz Azul"] = {
346218,
},
["Base da Luz Amarela"] = {
346220,
},
["Base da Luz Vermelha"] = {
346222,
},
["Cosméticos de Abomininha Lançadora"] = {
346223,
},
["Sofrimento Coalescido"] = {
346224,
346225,
},
["Estígia Fumegante"] = {
346227,
346229,
},
["Shutoff Valve"] = {
346231,
},
["Remessa Rápida"] = {
346232,
346233,
346355,
346356,
346357,
},
["Portal Area Trigger Visual"] = {
346234,
},
["Area Trigger Movement Controller"] = {
346235,
},
["Broker Teleport In (DNT)"] = {
346238,
},
["Tonteamento Incalculável"] = {
346239,
346376,
},
["Recomposição de Ânima"] = {
346241,
},
["Despedaçar Determinação"] = {
1228438,
1228439,
},
["[DNT] Archon Invis Aura"] = {
346249,
},
["Create Crypt Key [DNT]"] = {
346254,
},
["Filhote de Mascote"] = {
346258,
},
["Coragem de Mascote"] = {
346259,
},
["[DNT] Immunity Aura"] = {
346261,
346262,
347181,
},
["Natureza Mais Sombria"] = {
346263,
347837,
},
["Display (DNT)"] = {
346271,
346272,
346273,
347351,
347522,
},
["Dummy (DNT)"] = {
346274,
346275,
},
["Orbe de Contenção"] = {
346277,
346281,
346282,
346290,
},
["Mawrat Strike (DNT)"] = {
346283,
346284,
},
["Líquidos Perigosos"] = {
346286,
},
["Entrega de Correspondência: Líquidos Perigosos"] = {
346287,
},
["Entrega de Correspondência"] = {
346288,
346292,
346381,
346382,
},
["Chuva de Cartas"] = {
346293,
346294,
346741,
346742,
347346,
},
["Caixa-forte"] = {
346299,
346300,
346302,
},
["Tumulto Violento"] = {
346314,
347537,
},
["[DNT] Credit: Monument Built"] = {
346306,
},
["Mordiscar Carne"] = {
346307,
355392,
},
["[DNT] Credit: Ebon Runeblade"] = {
346309,
},
["Cuidar da Alma"] = {
346310,
},
["Bênção dos Kyrianos"] = {
346311,
351992,
},
["Devourer Feed (Flying)"] = {
346313,
},
["Lanterna da Força"] = {
346315,
346319,
},
["[DNT] Shadowlands - Sound Squisher - VO"] = {
346316,
},
["Pilha de Almas"] = {
346317,
},
["Substituir Cor da Barra de Energia (Azul)"] = {
346322,
},
["Dádiva de Corretor"] = {
346326,
},
["Libertar Corretor"] = {
346327,
},
["Trap Protection"] = {
346328,
},
["Líquidos Derramados"] = {
346763,
},
["[DNT] Trap Trigger"] = {
346331,
},
["Um Suplício de Demônios"] = {
346332,
346394,
},
["[DNT] Animate Trap"] = {
346333,
},
["Open Cage (DNT)"] = {
346334,
},
["[DNT]  Rope"] = {
346335,
346337,
346341,
},
["Reclamão"] = {
346338,
},
["Onda de Desintegração"] = {
346339,
361000,
},
["Ferocidade Desvinculada"] = {
1296898,
},
["UI: Angry [DNT]"] = {
346342,
},
["Reclamar"] = {
346344,
},
["Reproduzir RTC: Ativar Aventuras"] = {
346345,
346580,
346582,
346633,
},
["Bola de Rato"] = {
346349,
},
["Sinseeker Soak Visual"] = {
346352,
346353,
346354,
},
["Barrage - 0.25 Seconds - (STM)"] = {
346358,
},
["Broker Barrage (DNT)"] = {
346359,
},
["Broker Teleport Out  (DNT)"] = {
346366,
},
["Cast: EmoteTalk or EmotePoint [DNT]"] = {
346368,
},
["[DNT] Summon Mites"] = {
346378,
366314,
},
["Protetor Pedraqueixo"] = {
346379,
},
["[DNT] Visitor Aura"] = {
346383,
},
["Projétil de Dreno de Ânima"] = {
346384,
},
["Vanishing (DNT)"] = {
346391,
},
["Transação Suspeita"] = {
346392,
},
["Re-Direct (DNT)"] = {
346393,
},
["Return to the Mortal Realm [DNT]"] = {
346398,
346399,
},
["Pickup Package Area Trigger"] = {
346401,
},
["Ride Vehicle Aura"] = {
346402,
},
["Mercadorias Instáveis"] = {
346403,
346947,
347248,
356374,
369133,
369134,
1257733,
},
["Jogar Pacote"] = {
346404,
369138,
},
["Investida com Salto do Pacote"] = {
346405,
346406,
369140,
369141,
},
["Mascote Redemoinho/Dormir/MontariaEspecial"] = {
346407,
},
["Torrente Selvagem"] = {
346410,
},
["[DNT] Package Ignore Gravity"] = {
346412,
},
["Trato Sombrio"] = {
346415,
},
["Trato Feito"] = {
346416,
},
["Tornar Ativo"] = {
346417,
},
["Pacote Entregue"] = {
346420,
},
["Combate Forçado"] = {
346425,
},
["Alerta de Armamento Vil"] = {
346426,
},
["Alerta de Vultos-da-morte"] = {
346430,
},
["Lâminas de Abate"] = {
346431,
346433,
},
["Modificador de Ameaça de Tanque"] = {
346434,
413765,
},
["[DNT] Verify Code"] = {
346435,
},
["[DNT] Left Rein"] = {
346440,
356664,
375629,
381596,
382567,
1235626,
},
["[DNT] Right Rein"] = {
346441,
356665,
375628,
1235628,
},
["Aviso do Raide de Urtz"] = {
346443,
346445,
346448,
},
["Evocar Vidente da Morte"] = {
346451,
},
["Aviso de Raide de Drolkrad"] = {
346452,
},
["Branco"] = {
346454,
},
["Active Mirror [DNT]"] = {
346456,
},
["Ira Glacial"] = {
346459,
346525,
352999,
362566,
},
["[DNT] Emergency Mirror"] = {
346461,
},
["Aviso de Raide de Devmorte"] = {
346464,
},
["Aviso de Raide de Ti'or"] = {
346465,
},
["Atividade Suspeita"] = {
346470,
},
["Comando do Ciclo"] = {
346471,
},
["Reproduzir RTC: Ativar Condutor de Ânima"] = {
346472,
346595,
346641,
346645,
},
["[DNT] Code Display"] = {
346474,
346475,
346476,
346477,
346478,
},
["Chamado dos Atormentados"] = {
346485,
},
["[DNT] Boss Spawn"] = {
346491,
346493,
346494,
352653,
},
["Guarda Alada Espectral"] = {
346495,
},
["Corrente do Céu"] = {
346496,
346546,
346552,
347226,
347230,
},
["Reproduzir RTC: Ativar Caminho da Ascensão"] = {
346498,
},
["Reproduzir RTC: Ativar Rede de Teleporte"] = {
346501,
346568,
346583,
346646,
346647,
},
["Batelada de Pacotes"] = {
346509,
},
["Quest"] = {
346511,
385659,
385660,
385662,
385666,
385667,
385668,
385669,
385670,
385671,
385672,
385674,
385675,
385676,
385677,
385678,
385679,
385680,
385682,
385683,
385684,
385685,
385686,
385687,
385688,
385689,
385690,
426020,
426021,
426022,
426023,
426024,
426025,
444381,
444382,
444383,
444385,
444386,
444387,
444388,
444389,
444390,
444391,
444392,
444393,
444394,
444395,
444396,
444397,
444398,
444399,
444400,
444402,
444403,
444404,
444405,
444406,
466688,
466689,
466690,
466691,
471806,
471807,
471808,
471809,
},
["[DNT] Solution Display"] = {
346515,
346516,
346517,
346518,
346519,
346535,
346553,
346555,
346556,
346557,
},
["Coberto de Cruor"] = {
346520,
},
["Coberto de Pus"] = {
346521,
},
["Abate de Remornia"] = {
346533,
},
["Ping Soul"] = {
346536,
},
["Corrente de Âncora"] = {
346547,
},
["AICast: Start Escort [DNT]"] = {
346550,
},
["Escort: Aura Applied [DNT]"] = {
346560,
},
["Cobrindo Arma"] = {
346564,
},
["Percepção Roubada"] = {
346565,
346566,
},
["Corrente do Céu Ancorada"] = {
346569,
},
["[DNT] Credit: Listen to Bolvar"] = {
346573,
},
["Anchored Check (DNT)"] = {
346577,
},
["Chain Immune (DNT)"] = {
346581,
},
["Veículo de Visgato"] = {
346587,
354528,
},
["Reproduzir RTC: Ativar Fábrica de Abominações"] = {
346601,
},
["Segurando Livro"] = {
346606,
385229,
},
["Soul Ward State (DNT)"] = {
346609,
},
["Canalizador Fásico"] = {
346615,
},
["Tormento Sifonado"] = {
346616,
346626,
},
["Ensinar Nodo de Transporte: Reduto Tétrico"] = {
346617,
},
["Ensinar Nodo de Transporte: Campo de Refugiados"] = {
346618,
},
["Ensinar Nodo de Transporte: Retiro Sombrio"] = {
346620,
},
["[DNT] Credit: Siphoner Full"] = {
346621,
},
["Mordisco Voraz"] = {
346624,
},
["Alma Esvaziada"] = {
346625,
},
["Canaz-sombra Enfurecido"] = {
346627,
},
["Golpe Punitivo"] = {
346629,
354857,
},
["Conhecimento de Rota de Voo dos Kyrianos"] = {
346635,
},
["Conhecimento de Rota de Voo dos Venthyr"] = {
346636,
},
["Conhecimento de Rota de Voo dos Necrolorde"] = {
346637,
},
["Conhecimento de Rota de Voo dos Feérios Noturnos"] = {
346638,
},
["Reproduzir RTC: Ativar Corte das Brasas"] = {
346640,
},
["Reproduzir RTC: Ativar Conservatório da Rainha"] = {
346648,
},
["[DNT] Fox Ping"] = {
346650,
},
["Erupção Orgulhosa"] = {
346655,
},
["Bombardeio Estígio"] = {
346659,
346662,
346689,
346691,
},
["Criação: Cinto de Ferramentas do Artífice"] = {
346666,
},
["Criação: Patuá da Discórdia"] = {
346667,
},
["Criação: Patuá do Foco"] = {
346668,
},
["Criação: Patuá da Rapidez"] = {
346669,
},
["Criação: Refeição Empírea"] = {
346670,
},
["Criação: Ábaco Dourado"] = {
346671,
},
["Criação: Medalhão de Serviço"] = {
346672,
},
["Criação: Frasco de Serenidade"] = {
346673,
},
["Criação: Anel de Proteção"] = {
346674,
},
["Criação: Planador Navestruz"] = {
346675,
},
["Criação: Égide Forjada pelo Espírito"] = {
346676,
},
["Criação: Bolsa de Carteiro do Comissário"] = {
346677,
},
["Criação: Véspera da Convocação"] = {
346678,
},
["Criação: Ampola de Gelo de Lich"] = {
346679,
},
["Criação: Pisantes do Arauto"] = {
346680,
},
["Espetos Anímicos"] = {
346681,
346705,
346762,
346775,
346776,
346777,
346778,
},
["Ouvinte de Dano de Espetos Anímicos"] = {
346682,
},
["Riposta do Duelista"] = {
346690,
},
["Evocar Atendente Obediente"] = {
346692,
346695,
346696,
},
["Criar Carrilhão"] = {
346699,
},
["Reação Emotiva"] = {
346700,
},
["Evocar Pedra de Pecado"] = {
346702,
},
["Expiação dos Abdutores"] = {
346707,
},
["Expiação dos Profanadores"] = {
346708,
},
["Expiação dos Traidores"] = {
346710,
},
["Expiação dos Desgraçados"] = {
346711,
},
["Expiação dos Vingativos"] = {
346712,
347284,
347288,
},
["Expiação dos Tiranos"] = {
346713,
},
["Expiação dos Arquivistas"] = {
346714,
},
["Expiação dos Conspiradores"] = {
346715,
},
["Expiação dos Predadores"] = {
346716,
},
["Expiação dos Ascendidos"] = {
346717,
},
["Serenata"] = {
365072,
},
["Local de Oração"] = {
346720,
},
["Enviar Ping a Alexandros"] = {
346721,
},
["Infecção Estígia"] = {
1294993,
1295022,
1295080,
1299950,
},
["Efeitos de Garrosh"] = {
346726,
},
["Repair Bell [DNT]"] = {
346729,
346873,
346894,
346896,
346898,
346900,
346902,
346904,
346906,
346908,
},
["Correntes do Céu"] = {
346733,
},
["Mordida Estrepitante"] = {
346737,
},
["Fingir de Morto Permanente (Poça de Sangue Negro e Moscas, sem anim)"] = {
346738,
},
["Bell Duration [DNT]"] = {
346739,
},
["[DNT] Stanikos Aura"] = {
346743,
},
["Debug (DNT)"] = {
346744,
},
["Baba de Vulto"] = {
346754,
},
["Ve'rayn Summon (DNT)"] = {
346756,
346757,
},
["Ping Ve'rayn (DNT)"] = {
346759,
},
["Gain Conduit Energy [DNT]"] = {
346760,
356732,
},
["Soco de Ouro"] = {
346761,
},
["Ciclo Descontaminante"] = {
346766,
366826,
},
["Procurar Corpo"] = {
346768,
},
["Mordida Extenuante"] = {
346770,
},
["Abdução Súbita"] = {
346771,
346773,
346779,
346780,
},
["Give Loot (DNT)"] = {
346774,
},
["Acumulando Pesquisas"] = {
346781,
347019,
},
["Mensageiro de Pedra de Pecado"] = {
346782,
},
["Chaves da Cripta"] = {
346783,
},
["[DNT] Check Achievements"] = {
346787,
},
["Olho do Carcereiro: Abdutores Alados"] = {
346789,
},
["Lâmina Pecaminosa"] = {
346790,
346792,
346793,
346794,
},
["Channeling"] = {
346804,
346806,
346815,
},
["Rugido Dilacerante"] = {
346807,
355256,
1307109,
},
["Sinstone Chest Looted [DNT]"] = {
346816,
},
["[DNT] Tormented"] = {
346817,
346855,
},
["Território de Caça"] = {
346820,
},
["Dissolução de Gorja"] = {
346821,
},
["Golpe Quietus"] = {
346822,
},
["Cutilada Furiosa"] = {
346823,
},
["Teleportar e Desaparecer"] = {
346825,
},
["[DNT] Achievement Tracking"] = {
346837,
346838,
346839,
346865,
},
["Talismã do Desafio Designado"] = {
346850,
},
["Mastigo"] = {
346848,
},
["[DNT] Power Phase: 2"] = {
346851,
},
["[DNT] Power Phase: 3"] = {
346852,
},
["[DNT] Ping Soul"] = {
346858,
},
["Open (DNT)"] = {
346860,
},
["Abdução Alada"] = {
346880,
346881,
},
["Dois Pés Esquerdos"] = {
346891,
346912,
346932,
},
["Ring Bell [DNT]"] = {
346910,
346911,
},
["Sussurros Infinitos"] = {
346914,
},
["Fúria do Castelão"] = {
346933,
346934,
346935,
},
["Health Check (DNT)"] = {
346936,
},
["Dor Tortuosa"] = {
346937,
346939,
},
["Segurar Boca"] = {
346941,
},
["Buttons (DNT)"] = {
346943,
},
["Entrega de Correspondência: Mercadorias Instáveis"] = {
346946,
},
["Controladora do Portal Ativo"] = {
346948,
},
["Geração de Besta"] = {
346951,
},
["Teleporte da Horda Pandarênico"] = {
346952,
},
["Expurgo pelo Fogo"] = {
346957,
346964,
347036,
348359,
348360,
359415,
},
["Estilhaço de Nascente"] = {
346958,
},
["Ordem de Pagamento"] = {
346962,
346966,
346967,
},
["Cosmetic (DNT)"] = {
346963,
346965,
},
["[DNT] Summon Vault Defender"] = {
346971,
},
["Corrente de Cartas"] = {
346979,
346981,
346984,
347025,
347071,
},
["Defesa Potencializada"] = {
346980,
},
["Armadura Esmagada"] = {
346986,
374642,
},
["[DNT] Glimmerflies"] = {
346988,
},
["Relocação de Alta Tecnologia"] = {
346994,
},
["[DNT] Bron Eject Launch to Point"] = {
346997,
347259,
},
["Give Conjured Refreshment [DNT]"] = {
347001,
347002,
347003,
347005,
347006,
347007,
347009,
347010,
347011,
347012,
},
["Habilidade de Constructo"] = {
347013,
},
["Desconversão Titânica"] = {
347028,
},
["Costura Bem Apertada"] = {
347024,
},
["[DNT] Wave Tracking Aura"] = {
347026,
358821,
358822,
},
["[DNT] To the Moon"] = {
347027,
},
["Corrente de Cartas 2"] = {
347029,
347030,
347031,
347041,
347114,
347513,
},
["[DNT] Hide North Widget"] = {
347038,
},
["[DNT] Hide South Widget"] = {
347039,
},
["[DNT] Mysteries of Death - Complete"] = {
347040,
},
["Giro de Corrente de Cartas"] = {
347043,
},
["Evocar Cadáver"] = {
347053,
356282,
},
["[DNT] Jen's Test Trigger"] = {
347056,
},
["[DNT] Cleanup on Abandon"] = {
347061,
},
["[DNT] Mikanikos Vehicle Self Targetted"] = {
347063,
},
["[DNT] Bron Vent VFX"] = {
347067,
},
["Transfusão Rúnica Estígia"] = {
347073,
},
["Palavra de Revocação"] = {
347086,
350687,
352763,
352764,
},
["Colisão Titânica"] = {
347094,
},
["Detonação Estígia"] = {
347095,
347096,
},
["Escudo de Segurança"] = {
347097,
},
["Rockjaw Protector Summon (DNT)"] = {
347098,
},
["Tomar Embaixada - Cancelar Cena"] = {
347126,
},
["Atacar o Horror Óssium"] = {
347127,
},
["Quebra da Carapaça"] = {
347128,
},
["Exposure - Right"] = {
347134,
},
["Exposure - Top"] = {
347135,
},
["Exposure - Left"] = {
347136,
},
["Exposure - Bottom"] = {
347137,
},
["Exposure - Top Right"] = {
347138,
},
["Exposure - Top Left"] = {
347139,
},
["Exposure - Bottom Left"] = {
347140,
},
["Exposure - Bottom Right"] = {
347141,
},
["Conduíte de Padecimento"] = {
347147,
347186,
},
["Técnica Tripla"] = {
347152,
348706,
348707,
352343,
1245751,
1245756,
},
["Golpe de Gancho"] = {
347151,
348058,
353595,
353596,
},
["Rajada Tempestuosa"] = {
347156,
347157,
},
["Forja de Runas"] = {
347158,
},
["Rugido do Constructo"] = {
347161,
},
["Ventos do Infinito"] = {
347162,
347382,
347383,
347398,
},
["Kill Credit: Mawrat"] = {
347170,
},
["Ouvir Chamado do Gostinho do Pacto"] = {
347171,
},
["Arremessar Garrafa do Bastião"] = {
347172,
},
["Banquete de Frutos do Mar Açucarados"] = {
347174,
347177,
},
["[DNT] Animation Aura"] = {
347187,
347188,
347189,
},
["Presente Festivo"] = {
347190,
347192,
},
["Espalhar Alegria das Festas"] = {
347191,
},
["Proteção do Ancião"] = {
347195,
},
["Rosas Infinitas de Theotar"] = {
347197,
347198,
},
["Drag Geode (DNT)"] = {
347199,
347200,
},
["Velas Românticas"] = {
347201,
},
["Iluminação Romântica"] = {
347202,
},
["Colônia Atraente do Theotar"] = {
347203,
},
["Perfume Sedutor do Theotar"] = {
347204,
},
["Ira do Carcereiro"] = {
347208,
1234582,
},
["Alimentado pela Violência"] = {
347213,
347214,
383103,
383104,
},
["Passo Flanqueante"] = {
347225,
351225,
},
["test - ljs"] = {
347229,
},
["Caos Estígio"] = {
347246,
347247,
},
["Activate Object - Open"] = {
347252,
},
["Activate Object - Close"] = {
347253,
},
["Party Hat [DNT]"] = {
347257,
347258,
},
["Afterimage Cosmetics"] = {
347262,
},
["Quest Launch: BFA (DNT)"] = {
347264,
},
["Exclusion [DNT]"] = {
347267,
},
["Relocador"] = {
347268,
347272,
347275,
347276,
347300,
347301,
347302,
347303,
347309,
347310,
347311,
347312,
347729,
347730,
347731,
347732,
347803,
347804,
347805,
347806,
347821,
347823,
347824,
347825,
347838,
347994,
347996,
348261,
348262,
1245210,
},
["Correntes da Eternidade"] = {
347269,
347554,
347556,
350280,
354173,
},
["9.0 Oribos - Azeroth Visitors - Thassarian and Koltira - RA"] = {
347270,
},
["Esmagamento Aniquilante"] = {
347274,
357108,
},
["[DNT] Convo: Withering Presence Aggro"] = {
347278,
},
["[DNT] Convo: Withering Presence Mid-Fight"] = {
347279,
},
["[DNT] Cancel Convo: Icecrown Intro"] = {
347287,
},
["Fingir de Morto Permanente (Poça de Sangue)"] = {
347289,
},
["Alma Fugitiva"] = {
347290,
},
["Eco do Oblívio"] = {
347291,
352997,
357621,
362568,
},
["Phylactery Death Cosmetic"] = {
347293,
347505,
},
["Pulso de Disrupção"] = {
387862,
},
["Tiro de Metralha"] = {
347366,
347367,
347371,
347373,
347375,
348246,
348247,
348317,
348318,
348322,
348323,
348324,
348325,
348327,
348328,
},
["Olhar do Carcereiro"] = {
347369,
347939,
348313,
348314,
352342,
352344,
352346,
353630,
353636,
},
["Dance Area Trigger"] = {
347376,
},
["Grapple Point"] = {
347379,
},
["[DNT] Energy Coloration"] = {
347380,
},
["Limbo"] = {
347384,
},
["Acionar Relocadores"] = {
347392,
1245377,
1246898,
},
["Lançar Relocadores"] = {
347396,
347397,
347997,
},
["Angustiar"] = {
347404,
},
["[DNT] Dionae Defeated"] = {
347406,
},
["Deslocamento Dimensional"] = {
347773,
},
["Random Package Visual (Thunderfury)"] = {
347415,
},
["Summon Hand Pet (DNT)"] = {
347420,
},
["Mares Mortais"] = {
347422,
347423,
354497,
},
["Relocadores"] = {
347426,
358783,
},
["Voltar à Praia em Segurança"] = {
347430,
347431,
},
["[DNT] Summon Blocker"] = {
347453,
},
["Deidade Genérica"] = {
347456,
},
["Olho do Carcereiro: Sem Grau 5"] = {
347459,
},
["Shuri"] = {
1245580,
},
["Níveis de Item do JxJ Não Ranqueado"] = {
347492,
347503,
356141,
356142,
},
["Esqueleto Morto"] = {
347502,
},
["The Final Pieces - Quest Kill Credit (DNT)"] = {
347506,
},
["Adição de Reviver"] = {
347507,
},
["Banquete Chiquérrimo de Negraluna"] = {
347508,
347511,
},
["Salva de Precisão"] = {
347516,
},
["Random Package Visual (Ardenweald)"] = {
347530,
},
["Random Package Visual (Bastion)"] = {
347531,
},
["Random Package Visual (Maldraxxus)"] = {
347532,
},
["Random Package Visual (Venthyr)"] = {
347533,
},
["Random Package Visual (Gold)"] = {
347534,
},
["Random Package Visual (Weapons)"] = {
347535,
},
["Verificação de Voo"] = {
347540,
347547,
},
["Cancel Fade (DNT)"] = {
347541,
},
["Boss Death [DNT]"] = {
347542,
},
["Boss Despawn [DNT]"] = {
347543,
},
["End Wave 1 [DNT]"] = {
347544,
},
["End Wave 2 [DNT]"] = {
347545,
},
["Start Wave 1 [DNT]"] = {
347546,
},
["Tiro da Patrulheira"] = {
347548,
1236622,
},
["Start Trail [DNT]"] = {
347557,
377816,
},
["Patrulheira (Arco)"] = {
347560,
},
["Vergontear"] = {
347565,
347573,
},
["[DNT] Delayed Credit: Calcis Escort"] = {
347574,
},
["[DNT] Credit: Calcis Escort"] = {
347575,
},
["[DNT] Bron Aggro Aura"] = {
347593,
},
["[DNT] Bron Immune CC Aura"] = {
347595,
},
["Jogado da Carruagem"] = {
347598,
358841,
},
["Sylvana"] = {
347608,
348143,
349938,
350903,
350904,
350905,
350906,
350943,
351863,
351890,
351928,
352206,
352845,
353687,
354968,
354970,
355073,
355347,
355348,
355369,
355488,
355490,
355537,
356562,
356848,
356849,
356850,
356902,
357041,
357097,
357098,
357101,
357104,
357105,
357722,
357723,
357724,
357725,
357734,
357758,
357762,
357765,
357766,
357887,
358485,
358550,
358586,
358794,
358806,
358815,
358816,
358817,
358844,
358985,
359062,
359429,
359430,
359431,
366539,
400215,
421832,
},
["[DNT] Mikanikos Aura Transfer"] = {
347612,
},
["Lâmina Veloz"] = {
347623,
347744,
347780,
355830,
355831,
355832,
355833,
},
["[DNT] Dummy Do Nothing"] = {
347624,
},
["Lâmina de Energia"] = {
347632,
},
["Estrela de Energia"] = {
347635,
},
["Fase: Pós-resgate dos Guardas"] = {
347639,
},
["Burning Impact (Audio Only) [DNT]"] = {
347640,
347641,
347642,
347643,
},
["Evocar Falince"] = {
347644,
},
["Seed of the Abyss"] = {
347648,
},
["Oribos - Portal Between Floors - UP - West"] = {
347651,
},
["Oribos - Portal Between Floors - UP - East"] = {
347659,
},
["Adaga Sombria"] = {
467741,
},
["Névoa Voraz"] = {
347679,
347683,
347712,
347715,
347733,
347740,
347747,
347755,
352987,
353058,
354080,
354087,
354093,
356064,
},
["Vigília Necrótica"] = {
347674,
},
["[DNT] Maw VFX Test Controller"] = {
347689,
},
["[DNT] Maw VFX Test"] = {
347691,
347692,
347693,
347695,
347697,
347699,
},
["Poder do General Draven"] = {
347698,
347700,
},
["Create Backpack"] = {
347701,
},
["Reunir Relocadores"] = {
347705,
347706,
347708,
347998,
},
["Kill Credit: Security Selected [DNT]"] = {
347707,
},
["Kill Credit: Refreshment Selected [DNT]"] = {
347709,
},
["Kill Credit: Entertainment Selected [DNT]"] = {
347710,
},
["Kill Credit: Decoration Selected [DNT]"] = {
347711,
},
["Abridor de Cartas"] = {
347716,
},
["Núcleo de Fissão"] = {
347717,
},
["Kassir: +10 Bonus Happiness [DNT]"] = {
347722,
},
["Revoada!"] = {
347727,
347728,
347743,
},
["Dissolução do Portal"] = {
347734,
358807,
},
["Abrir Pacote"] = {
347738,
},
["Music (DNT)"] = {
347753,
347890,
347892,
},
["[DNT] Hit Stalkers"] = {
347770,
},
["Entrega Expressa"] = {
474765,
474766,
556607,
},
["Área Expressa"] = {
347772,
},
["Mão do Carcereiro"] = {
347795,
353618,
},
["Flecha Farpada"] = {
347807,
},
["Fênix Coluna de Fogo"] = {
347813,
},
["Disparo de Correspondência"] = {
347814,
347822,
},
["Catalisador das Cinzas"] = {
347819,
390370,
390371,
},
["[DNT] 9.0 Shadowlands - Steward Song Controller - RTPC Aura"] = {
347853,
},
["[DNT] Credit: Cauldron Escort"] = {
347856,
347857,
},
["[DNT] Flash"] = {
347863,
},
["[DNT] Crowd Meter"] = {
347900,
},
["Correspondência Indesejada"] = {
347902,
347903,
},
["Runecarver RTC - Breaking Free - Broadcast (DNT)"] = {
347911,
},
["Dummy Package Missile"] = {
347922,
},
["Fogo Devastador"] = {
466990,
},
["Cosmetic Letter Spit"] = {
347931,
347932,
},
["Spy Reveal Enabled"] = {
347937,
},
["Arremesso de Pacote Amassado"] = {
347938,
347942,
},
["Destruir Correspondência"] = {
347956,
347959,
},
["Armadura Corporal Giratória"] = {
347992,
353422,
365745,
},
["Lâmina do Tira-vida"] = {
347976,
},
["Warlord Lt Safety Aura"] = {
347987,
},
["Dez de Torres"] = {
347988,
347990,
347991,
352787,
354172,
},
["Investida do Senhor da Guerra na Porta"] = {
347995,
},
["Fala Recente"] = {
348000,
},
["Ping Random Unique Customer"] = {
348002,
},
["Selo de Postagem"] = {
348008,
},
["Patrulheira (Adaga)"] = {
348010,
},
["Sacola na Mão"] = {
348015,
},
["Cosmetic Ground Sit/UseStanding Breakable - RZN"] = {
348016,
},
["Feitiço de Correção de Erros"] = {
348028,
},
["Ping do Alto-falante"] = {
348052,
},
["Seta Ocular"] = {
348070,
348737,
348981,
351141,
},
["Aura da Voz"] = {
348057,
},
["Rebimboca Retorcida"] = {
348059,
},
["Mãos Místicas Desencarnadas"] = {
348068,
348073,
356919,
},
["Conferir Brinquedos e Mascotes"] = {
348066,
},
["Fratura da Alma"] = {
358611,
358613,
358616,
},
["Lança Ofensiva"] = {
348074,
},
["Network Maintenance [DNT]"] = {
348079,
},
["[DNT] Dummy Spell"] = {
348086,
1236316,
1237358,
1240495,
1240536,
1287361,
1294128,
1294129,
1294247,
},
["Eye of the Jailer: Add Points"] = {
348090,
},
["Invocar a Terra"] = {
355064,
},
["Torre de Ânima"] = {
348101,
348104,
348110,
348111,
348112,
},
["Sifonando Ânima..."] = {
348103,
},
["Torre de Ânima A"] = {
348105,
},
["Poderes da Gorja"] = {
348106,
352276,
},
["Torre de Ânima B"] = {
348113,
},
["Torre de Ânima C"] = {
348114,
},
["Torre de Ânima D"] = {
348115,
},
["Expurgar Poderes da Gorja"] = {
348116,
348120,
},
["Ejeção Estígia"] = {
348117,
348118,
},
["Conviva Gentil"] = {
348119,
},
["Reiniciar Missões de Rastreamento"] = {
348122,
},
["Reacoplar"] = {
348124,
},
["Feitiço de Montaria Direita"] = {
348126,
353415,
},
["Reacoplar Direito"] = {
348127,
},
["Armamento Total"] = {
348128,
},
["Body Armor Left Cosmetic"] = {
348129,
353423,
},
["Sino Divino do Instrutor"] = {
348138,
},
["[DNT] Leap Of Faith Cooldown Reset"] = {
348142,
},
["Cena de Jeremy com Texto"] = {
348144,
},
["Forma de Banshee"] = {
350564,
352690,
353224,
359361,
},
["[DNT] Launch 8.3 Breadcrumb Quest"] = {
348158,
},
["Tempo Aplacado"] = {
348173,
348174,
348695,
},
["POI Information 001"] = {
348200,
},
["POI Information 002"] = {
348202,
},
["POI Information 003"] = {
348204,
},
["POI Information 004"] = {
348205,
},
["POI Information 005"] = {
348206,
},
["POI Information 006"] = {
348207,
},
["POI Information 007"] = {
348208,
},
["POI Information 008"] = {
348209,
},
["POI Information 009"] = {
348210,
},
["POI Information 010"] = {
348211,
},
["POI Information 011"] = {
348212,
},
["POI Information 012"] = {
348213,
},
["POI Information 013"] = {
348214,
},
["POI Information 014"] = {
348215,
},
["POI Information 015"] = {
348216,
},
["POI Information 016"] = {
348217,
},
["POI Information 017"] = {
348218,
},
["POI Information 018"] = {
348219,
},
["POI Information 019"] = {
348220,
},
["POI Information 020"] = {
348221,
},
["[DNT] Passenger Protection Aura"] = {
348223,
},
["Safety"] = {
348227,
},
["Conversation (DNT)"] = {
348237,
348238,
348239,
348240,
351988,
372695,
373289,
394756,
1287506,
1287713,
1287918,
1292167,
1292168,
1292176,
1292181,
1292183,
1292186,
},
["Chromie Time Ejection"] = {
348248,
},
["Raiva Manifesta"] = {
348252,
},
["Inicializador da Grade"] = {
348253,
},
["Nos Espetos"] = {
348256,
348257,
},
["Animação Pré-lançamento de Chão de Espetos"] = {
348258,
},
["Animação de Lançamento de Chão de Espetos"] = {
348259,
},
["Ativar Espreitadores dos Espetos"] = {
348260,
},
["[DNT] Leap Into Battle"] = {
348269,
},
["Aniquilação Direcionada"] = {
348273,
348384,
},
["Reacoplando"] = {
348276,
},
["Expurgar Poderes"] = {
348287,
348288,
},
["Poder da Gorja"] = {
348289,
},
["Torre Grande"] = {
348291,
},
["Torre Pequena"] = {
348292,
},
["[DNT] Boundary Fallback"] = {
348294,
},
["[DNT] Boundary Crowd Shove"] = {
348295,
},
["[DNT] Crowd Checker"] = {
348296,
},
["Ataque da Patrulheira"] = {
348299,
},
["Onda de Armadilhas de Estacas"] = {
348301,
},
["[DNT] Drumset EAB"] = {
348308,
},
["Padrão de Espetos 01: Xadrez Alternante"] = {
348316,
},
["Wakeru"] = {
348326,
348333,
},
["Lá Vem Chuva!"] = {
348330,
1214135,
1214453,
1214454,
1214455,
},
["Sobrescrever Chuva"] = {
348332,
},
["[DNT] Energy Regen"] = {
348336,
},
["Padrão de Espetos 02: Quadrado em Colapso"] = {
348351,
},
["[DNT] Spike Balls Area Trigger"] = {
348354,
},
["Piso da Célula de Contenção"] = {
348358,
},
["Bola de Espetos"] = {
348363,
},
["Jeremy's Test Path Spell"] = {
348368,
},
["Jeremy's Test Taxi Path Visual Start"] = {
348369,
},
["Jeremy's Test Taxi Path Visual End"] = {
348370,
},
["[DNT] Hit Notes"] = {
348375,
},
["[DNT] Despawn Timer"] = {
348376,
},
["[DNT] Hold Aura"] = {
348377,
},
["Mísseis da Matriz de Defesa"] = {
348381,
},
["Barra com Espetos"] = {
348390,
},
["Soul Shard Cosmetic"] = {
348395,
},
["Remoção de Aura de Azerita"] = {
348396,
},
["[DNT] Check Stage Positions"] = {
348397,
359438,
},
["Abertura da Fenda"] = {
348402,
},
["[DNT] Exit Instance"] = {
348404,
348405,
},
["Chave de Olhos"] = {
348408,
},
["Criação de Artefatos Lendários"] = {
348409,
},
["Memória de N'Zoth"] = {
348416,
},
["Gemido Penetrante"] = {
445207,
},
["Cópia"] = {
348429,
348430,
362419,
362420,
},
["[DNT] Orange Rune Pick Up"] = {
348435,
},
["[DNT] Security Panel Trigger"] = {
348438,
},
["[DNT] Yellow Rune Pick Up"] = {
348452,
},
["[DNT] Green Rune Pick Up"] = {
348453,
},
["[DNT] Blue Rune Pick Up"] = {
348454,
},
["[DNT] Purple Rune Pick Up"] = {
348455,
},
["Armadilha de Agrilhochamas"] = {
348456,
348460,
348461,
359261,
359487,
},
["Salto Taquiônico à Esquerda"] = {
348457,
},
["Salto Taquiônico à Direita"] = {
348458,
},
["Mina de Alma"] = {
348462,
359110,
359111,
},
["Manto Duradouro de Ve'nari"] = {
348466,
},
["Capture Target Area Trigger"] = {
348469,
},
["Força de Movimento Periódica"] = {
348470,
348471,
350147,
350148,
350149,
350150,
},
["Defensor Vigilante"] = {
348472,
},
["Garra do Tormento"] = {
350151,
},
["Ruína Espetosa"] = {
348475,
},
["Substituição da Animação de Ocioso"] = {
348480,
},
["Cabeça de Machado Talhada"] = {
348482,
},
["Medalhão Manchado"] = {
348483,
348484,
348485,
},
["Arremesso de Barril de Pólvora"] = {
348499,
348500,
348501,
348502,
348705,
},
["Martelo Reverberante"] = {
348508,
348513,
356317,
359035,
},
["[DNT] Green Verification Aura"] = {
348509,
},
["[DNT] Yellow Verification Aura"] = {
348510,
},
["[DNT] Orange Verification Aura"] = {
348514,
},
["[DNT] Blue Verification Aura"] = {
348515,
},
["[DNT] Purple Verification Aura"] = {
348516,
},
["[DNT] Bypass Channel Orange"] = {
348521,
},
["[DNT] Bypass Channel Yellow"] = {
348522,
},
["[DNT] Bypass Channel Green"] = {
348525,
},
["[DNT] Bypass Channel Blue"] = {
348526,
},
["[DNT] Bypass Channel Purple"] = {
348527,
},
["[DNT] Titan Console Display"] = {
348544,
},
["[DNT] Break Free"] = {
348549,
},
["Falsa"] = {
348550,
},
["[DNT] Guitar EAB"] = {
348552,
},
["[DNT] Interact with Instrument"] = {
348553,
},
["Substituir Cor da Barra de Energia (Cinza)"] = {
348555,
},
["Jogar Bebida"] = {
348566,
},
["Jazz"] = {
348567,
350319,
},
["Esmagamento da Alma"] = {
348578,
348579,
},
["Ativar Espetos"] = {
348583,
},
["Crédito de Abate: Vínculo de Almas com Tece-sonhos"] = {
348589,
},
["Crédito de Abate: Vínculo de Almas com Korayn"] = {
348590,
},
["Intermediário do Padrão de Espetos"] = {
348598,
355110,
355527,
355531,
355532,
359193,
},
["Salto Enânico"] = {
348601,
},
["Apodrecer Ânima"] = {
348743,
},
["[DNT] Bron Driver Record Aura"] = {
348624,
},
["Telelampejo"] = {
348625,
},
["Tiro Desconsagrante"] = {
387429,
},
["Visual (DNT)"] = {
348630,
},
["Sifão de Estígia"] = {
348713,
348714,
},
["Coleta de Estilhaço de Alma"] = {
348652,
},
["Pular para o Pedestal"] = {
348664,
},
["Intervalo da Armadilha de Estacas na Entrada"] = {
348665,
},
["Test Spewl"] = {
348715,
},
["[DNT] Ride Strafe Vehicle"] = {
348719,
349020,
},
["[DNT] Cancel Tribute Tracking Aura"] = {
348720,
},
["Tiro Letal"] = {
348726,
},
["Cosmetic Arm Left"] = {
348728,
},
["Cosmetic Arm Right"] = {
348729,
},
["Cosmetic Arms Both"] = {
348730,
},
["Avanço em Câmara do Tormento: Thrall"] = {
348732,
},
["Broker Curator MoveForce Reduction [DNT]"] = {
348741,
},
["Cosmetic Spawn Spell"] = {
348781,
},
["Entrar no Filactério"] = {
348785,
352190,
354539,
},
["Barra de Energia de Raiva"] = {
348786,
},
["Filactério"] = {
348787,
348790,
352199,
},
["Prototranca Cantárica"] = {
348792,
365840,
366107,
},
["Sair do Filactério"] = {
348794,
351923,
351924,
352194,
354591,
},
["Escudo Estígio Sombrio"] = {
348805,
},
["Open Window: Tuskarr Foundation [DNT]"] = {
348849,
},
["Choice: Fishing Raft (Tuskarr) [DNT]"] = {
348850,
},
["Choice: Dummy [DNT]"] = {
348851,
},
["Canoa de Pesca Morsana"] = {
348852,
348854,
},
["Summon: Fishing Raft [DNT]"] = {
348853,
},
["Soro de Leite de Foca Pungente"] = {
348855,
},
["Incenso Ancestral"] = {
348857,
},
["Pescaria Sonolenta"] = {
348858,
},
["Fishing Raft (Construction) [DNT]"] = {
348860,
},
["Site: Foundation (Tuskarr) [DNT]"] = {
348861,
},
["Summon: Platform (Tuskarr) [DNT]"] = {
348862,
},
["Summon: Banner (Tuskarr) [DNT]"] = {
348863,
},
["Summon: Spell Focus (Tuskarr) [DNT]"] = {
348864,
},
["Summon: Fish Rack (Tuskarr) [DNT]"] = {
348866,
},
["Coesão Necrótica"] = {
348873,
348880,
348883,
348886,
348887,
348889,
348890,
},
["Conduítes"] = {
348869,
},
["Knockback All Nearby (Construction Site Spawn) [DNT]"] = {
348884,
},
["Aproximar Zoom do Rifle de Mira Extremo"] = {
348893,
},
["Rifle de Mira Extremo"] = {
348894,
348914,
348918,
348922,
348937,
348938,
348939,
348941,
348945,
348950,
348956,
348973,
},
["Summon: Fishing Pole (Tuskarr) [DNT]"] = {
348895,
},
["Summon: Small Basket (Tuskarr) [DNT]"] = {
348897,
},
["Summon: Large Basket (Tuskarr) [DNT]"] = {
348898,
},
["Summon: Tacklebox (Tuskarr) [DNT]"] = {
348899,
},
["Fishing Raft (Built) [DNT]"] = {
348901,
},
["Construction Done: Ping [DNT]"] = {
348902,
},
["Quitina Desolada"] = {
348904,
},
["Summon: Fishing Raft (Interact) [DNT]"] = {
348913,
},
["Summon: Tuskarr Fisher [DNT]"] = {
348917,
348920,
},
["Summon: Foreman (Tuskarr) [DNT]"] = {
348924,
},
["Comendo Peixe"] = {
348925,
},
["Summon: Fish Lamppost (Tuskarr) [DNT]"] = {
348927,
},
["Raft Launch [DNT]"] = {
348932,
},
["Periodic: On Water Check [DNT]"] = {
348934,
},
["Remove: 2 Infused Rubies [DNT]"] = {
348935,
},
["Afastar Zoom do Rifle de Mira Extremo"] = {
348936,
348946,
},
["Extreme Scope Rifle (Visual Effect)"] = {
348954,
},
["Intro Phase 1 Conversation"] = {
348960,
},
["Granada de Estilhaço de Corrente"] = {
348963,
},
["Ninho de Tecevil"] = {
348964,
},
["Explosão de Estilhaço de Corrente"] = {
348965,
348966,
348967,
348968,
},
["Immune"] = {
348970,
},
["Nevoeiro Agourento"] = {
348971,
},
["Teleporte para Salões da Expiação -> SUL"] = {
348975,
},
["Teleporte para Salões da Expiação -> NORTE"] = {
348976,
},
["Grilhões do Fomentador da Guerra"] = {
348985,
350415,
},
["Grilhão do Fomentador da Guerra"] = {
348986,
348987,
348988,
348989,
348990,
350485,
350778,
350927,
351133,
352769,
353197,
353198,
358842,
},
["Confirm [DNT]"] = {
348991,
348993,
348994,
348995,
348996,
348997,
348998,
348999,
349000,
349001,
},
["Confirmation Check [DNT]"] = {
359566,
},
["[DNT] Energy Timer"] = {
349004,
},
["Oferta"] = {
349015,
},
["[DNT] Vehicle Check"] = {
349016,
349018,
},
["Botão de Oferta"] = {
349017,
},
["Botão de Cancelar Oferta"] = {
349019,
},
["Summon: Choice Interact (Tuskarr) [DNT]"] = {
349023,
},
["Summon: Construction Interact (Tuskarr) [DNT]"] = {
349024,
},
["Summon: Vignette (Fishing Raft) [DNT]"] = {
349025,
},
["Riff de Guitarra"] = {
349026,
},
["Mirada da Morte Titânica"] = {
349030,
349031,
349035,
352811,
352812,
352814,
352826,
},
["Objective: Collect Wood [DNT]"] = {
349032,
},
["Objective: Collect Rope [DNT]"] = {
349033,
},
["Objective: Collect Fishing Gear [DNT]"] = {
349034,
},
["Summon: Wood Pile (Tuskarr) [DNT]"] = {
349036,
},
["Summon: Rope (Tuskarr) [DNT]"] = {
349037,
},
["Summon: Fishing Gear (Tuskarr) [DNT]"] = {
349038,
},
["Check: Wood Pile (Tuskarr) [DNT]"] = {
349040,
},
["Check: Rope (Tuskarr) [DNT]"] = {
349041,
},
["Check: Fishing Gear (Tuskarr) [DNT]"] = {
349042,
},
["Free Conduit Energy [DNT]"] = {
349043,
},
["Reboque do Canteiro de Obras"] = {
349044,
},
["Controller: Gathering [DNT]"] = {
349045,
},
["Carregando Madeira"] = {
349048,
},
["Piso de Gelo"] = {
1236214,
},
["[DNT] Listened to Briefing"] = {
349052,
},
["Evocar Dragão Mecânico"] = {
349062,
349078,
},
["[DNT] Portal Opened"] = {
349075,
},
["Portal para Tranquillien"] = {
349076,
},
["Granada Nulificadora"] = {
349087,
},
["Jaula de Energia"] = {
349091,
357150,
357832,
},
["Darkmoon Dance Competition - Play Scene - Normal Difficulty"] = {
349094,
},
["Summon: Lord Renard[DNT]"] = {
349097,
},
["Eco das Terras Sombrias"] = {
349102,
},
["Dança da Galinha"] = {
349103,
349633,
},
["Bombear com Punho"] = {
349105,
349636,
},
["Disfarce de Humano Supimpa"] = {
349107,
365767,
},
["Pular Fora"] = {
349108,
},
["Gather: Check Materials [DNT]"] = {
349112,
},
["Teleporte!"] = {
349116,
366105,
},
["Gather: Turn In Materials [DNT]"] = {
349126,
},
["Descer no Dragão Mecânico"] = {
349128,
349227,
349491,
},
["Subir no Dragão Mecânico"] = {
349129,
349224,
349489,
},
["Visual de Aparecimento"] = {
349138,
},
["Seta Resplandecente"] = {
349141,
},
["Carregando Corda"] = {
349144,
},
["Carregando Equipamento de Pesca"] = {
349148,
},
["Séquito de Lorde Renard"] = {
349151,
349252,
},
["Summon: Lord Renard [DNT]"] = {
349153,
},
["Dragão Mecânico"] = {
349155,
},
["Mechanical Dragon - Climb Trigger"] = {
349165,
},
["Mechanical Dragon - Volume1 - Main"] = {
349173,
},
["Mechanical Dragon - Path X-2"] = {
349174,
},
["Mechanical Dragon - Upper to Mid Via Offramp"] = {
349175,
},
["Bênção Sanguínea"] = {
349176,
},
["[DNT] Southeast Arrival"] = {
349182,
},
["[DNT] Southwest Arrival"] = {
349183,
},
["[DNT] North Arrival"] = {
349188,
},
["Remove Disguise Allowed [DNT]"] = {
349245,
},
["Cancel All Auras [DNT]"] = {
349251,
},
["Disguise and Summon (dnt)"] = {
349254,
},
["Mechanical Dragon - Volume2"] = {
349255,
},
["Summon: Lady Renata [DNT]"] = {
349256,
},
["Mechanical Dragon - Path 2-3"] = {
349257,
},
["Phase 2 Intro Conversation"] = {
349268,
},
["Arremessar Partisan"] = {
349270,
},
["Partisan Pronto"] = {
349271,
},
["Aprontar Partisan"] = {
349273,
},
["Phase 2 Robot Activation Conversation"] = {
349280,
},
["Construction Done: Remove Auras [DNT]"] = {
349281,
},
["Whistlewind Monitor [DNT]"] = {
349282,
349348,
},
["Whistlewind Hook [DNT]"] = {
349291,
349303,
349329,
},
["Evocar Amálgama da Ira"] = {
349294,
},
["Gancho do Ventapita"] = {
349378,
349430,
349462,
},
["Visuals: Carrying Rope [DNT]"] = {
349304,
},
["Visuals: Carrying Wood [DNT]"] = {
349312,
},
["Visuals: Carrying Fishing Gear [DNT]"] = {
349314,
},
["Gancho da Corrente de Vento"] = {
349315,
},
["Bigodificar!"] = {
349322,
349323,
349352,
349353,
349369,
349371,
349524,
349525,
349526,
366478,
366515,
366527,
},
["Edge of Annihilation Weapon Cosmetic"] = {
349333,
},
["Objective: Kill Attackers [DNT]"] = {
349334,
},
["Objective: Kill Boss [DNT]"] = {
349335,
},
["Controller: Defend [DNT]"] = {
349336,
},
["Guarda do Canteiro de Obras"] = {
349338,
},
["Anel da Determinação"] = {
349342,
349343,
},
["[DNT] Ring of Determination - Down"] = {
349349,
},
["[DNT] Ring of Determination - Up"] = {
349350,
},
["[DNT] Entered Ring"] = {
349357,
},
["Viagem"] = {
349367,
349426,
},
["Reforço do Sino"] = {
349396,
349453,
},
["Transformação da Corrupção"] = {
349405,
},
["Correntes da Dominação"] = {
349451,
},
["Check: Wave Attackers (Tuskarr) [DNT]"] = {
349421,
},
["Summon: Murloc (Melee) [DNT]"] = {
349423,
},
["Summon: Murloc (Caster) [DNT]"] = {
349424,
},
["Check: Boss (Tuskarr) [DNT]"] = {
349427,
},
["Summon: Murloc King [DNT]"] = {
349433,
},
["[DNT] Race Won"] = {
349442,
368176,
},
["Cancel Alleria Moustache override [DNT]"] = {
349454,
},
["Cancel Bird Moustache Override [DNT]"] = {
349455,
},
["[DNT] Race Started"] = {
349460,
},
["Evocar Salandria"] = {
349465,
},
["Treinamento de Salandria"] = {
349466,
},
["Enviar Ping a Vandellor"] = {
349468,
},
["Enviar Ping a Salandria"] = {
349476,
},
["Anel Sinistro"] = {
349477,
349481,
},
["Refestelo Voraz"] = {
349496,
349629,
},
["Bala de Vento"] = {
349503,
},
["Credit: Valley of Heroes 01 [dnt]"] = {
349509,
},
["Credit: Valley of Heroes 00 [dnt]"] = {
349511,
},
["Credit: Valley of Heroes 02 [dnt]"] = {
349513,
},
["Credit: Valley of Heroes 03 [dnt]"] = {
349514,
},
["Objective: Stomp Pests [DNT]"] = {
349516,
},
["Exterminador do Canteiro de Obras"] = {
349517,
},
["Controller: Stomp [DNT]"] = {
349518,
},
["Check: Pests (Tuskarr) [DNT]"] = {
349519,
},
["Summon: Rat [DNT]"] = {
349520,
},
["Summon: Snail [DNT]"] = {
349521,
},
["Pisada nas Pragas"] = {
349527,
349528,
},
["Cancel turalyon Moustache override [DNT]"] = {
349529,
},
["Bota de Pragas"] = {
349530,
349531,
},
["Site: Foundation (Gnoll Monster) [DNT]"] = {
349541,
},
["Choice: Cages (Gnoll Monster) [DNT]"] = {
349543,
},
["Cages (Construction) [DNT]"] = {
349545,
},
["Cages (Built) [DNT]"] = {
349546,
},
["Summon:  Platform (Gnoll) [DNT]"] = {
349548,
},
["[DNT] Brew 1"] = {
349549,
},
["[DNT] Ranseur Discussion"] = {
349550,
},
["Segurar Detector"] = {
349552,
},
["[DNT] Brew 2"] = {
349554,
},
["[DNT] Brew 3"] = {
349555,
},
["Propulsores de Dragão Mecânico"] = {
349557,
349668,
},
["[DNT] Brew 4"] = {
349558,
},
["[DNT] Brew 5"] = {
349559,
},
["Égide da Proteção"] = {
349562,
372298,
403654,
},
["Montar no Corcel"] = {
349567,
},
["Mechanical Dragon - Upper to Mid - Dive"] = {
349583,
},
["Mechanical Dragon - Upper To Mid - Dive"] = {
349592,
},
["Mechanical Dragon - Path 1-1b Cut Right"] = {
349596,
},
["Mechanical Dragon - Volume1 - Cut Right"] = {
349608,
},
["[DNT] Push Engraver"] = {
349611,
},
["Credit: General Hammond [dnt]"] = {
349622,
},
["Venceslau Ventapita"] = {
349631,
349649,
},
["Garra da Fome"] = {
349653,
349658,
},
["Impacto de Azerita do Dragão Mecânico"] = {
349665,
349673,
349732,
349742,
349758,
},
["[DNT] Final Strike"] = {
349670,
},
["[DNT] Ping Thurgaden"] = {
349676,
},
["Summon: Gnoll Foreman [DNT]"] = {
349749,
},
["Summon: Construction Table (Gnoll Monster) [DNT]"] = {
349751,
},
["Summon: Cage (Gnoll) [DNT]"] = {
349752,
},
["Summon: Banner (Gnoll) [DNT]"] = {
349756,
},
["Summon: Barrel (Gnoll) [DNT]"] = {
349763,
},
["Summon: Crate (Gnoll) [DNT]"] = {
349764,
},
["Summon: Bag (Gnoll) [DNT]"] = {
349765,
},
["Summon: Awning (Gnoll) [DNT]"] = {
349766,
},
["Objective: Workers [DNT]"] = {
349768,
},
["Controller: Workers (Monster) [DNT]"] = {
349769,
},
["Check: Gnoll Worker (Monster) [DNT]"] = {
349770,
},
["Solo de Sax"] = {
349771,
},
["[DNT] Vocal EAB"] = {
349772,
},
["[DNT] Trumpet EAB"] = {
349788,
},
["Deslizada de Trompete"] = {
349789,
},
["Relatório de Avaliação"] = {
349793,
},
["Consumição Total"] = {
349797,
349798,
349800,
349803,
349808,
},
["[DNT] Spawn Dissolve + Bats"] = {
349809,
},
["Criação de Item de Teste"] = {
349812,
},
["Peça de Centurião"] = {
349820,
349828,
349833,
},
["Peça de Constructo"] = {
349821,
349822,
349825,
349829,
349830,
349831,
349832,
349834,
349835,
349837,
349838,
353764,
},
["[DNT] Note spawning"] = {
349827,
},
["Boost 2.0 [Hunter] - Grant Generic Hunter Pet"] = {
349836,
},
["Matriz da Barreira de Energia"] = {
349839,
349841,
349913,
349930,
},
["Foreman Killed: Ping [DNT]"] = {
349842,
},
["Carga Necrótica"] = {
349845,
},
["Controlar Centurião Sobrecarregado"] = {
349846,
},
["Evocar Centurião Sobrecarregado"] = {
349847,
349849,
},
["Summoned Necrotic Bulwark - Abandon Vehicle"] = {
349848,
},
["Interface de Evocar Baluarte Necrótico"] = {
349851,
},
["Flor de Ânima"] = {
349852,
},
["Ascensão do Passo Puro"] = {
349853,
},
["Capucho da Influência"] = {
349859,
},
["Delírio Estígio"] = {
349864,
},
["Manter Almas"] = {
349870,
349871,
},
["Rastreador de Estígia"] = {
349872,
},
["[DNT] Rampart Loc 1"] = {
349875,
},
["[DNT] Rampart Loc 2"] = {
349876,
},
["Cone de Dor A"] = {
349879,
},
["Cone de Dor B"] = {
349880,
},
["Cone de Dor C"] = {
349881,
},
["Cone de Dor D"] = {
349882,
},
["[DNT] Rampart Loc 3"] = {
349883,
},
["Seletor de Cone de Dor"] = {
349888,
},
["[DNT] No Parry"] = {
349892,
},
["[DNT] Client A - Perdition Hold"] = {
349894,
349903,
},
["[DNT] Client B - Perdition Hold"] = {
349896,
349904,
},
["[DNT] Client D - Perdition Hold"] = {
349901,
},
["[DNT] Client C - Perdition Hold"] = {
349905,
},
["Deslocamento Rúnico"] = {
349906,
},
["Orbe do Tormento"] = {
349908,
349909,
350676,
},
["[DNT] Uther Vehicle"] = {
349914,
},
["Pedra Rúnica Desgastada"] = {
349916,
349917,
351074,
},
["Evocar Assassinos"] = {
349922,
},
["Test Sound - Broker Music Short Activate B [DNT]"] = {
349925,
},
["Test Sound - Broker Music Hero Aura [DNT]"] = {
349926,
},
["Atenuamento de Estígia"] = {
349931,
350884,
},
["Protocolo de Flagelação"] = {
349934,
349940,
349942,
},
["Play IGC: Bastion"] = {
349936,
349937,
349946,
},
["Grampo de Cabelo de Tório"] = {
349944,
349996,
},
["Cancel Aura - Bastion"] = {
349945,
},
["[DNT] Battle of Ardenweald Completed"] = {
349947,
},
["[DNT] Summon Shackler"] = {
349957,
349958,
349959,
349963,
349964,
},
["Disparo da Zerekriss"] = {
349975,
349990,
350014,
350130,
357186,
},
["Arrasto de Correntes"] = {
349978,
355180,
356009,
358760,
410299,
},
["Erupções Atormentadas"] = {
349985,
352933,
},
["Protocolo de Ventilação"] = {
349987,
},
["Modificador 1"] = {
349991,
},
["Modificador 2"] = {
349992,
},
["Modificador 3"] = {
349993,
},
["Modificador de Inimigo 1"] = {
349994,
},
["Modificador de Inimigo 2"] = {
349995,
},
["Bruma Densa"] = {
349998,
},
["Glória da Fortaleza Celeste"] = {
350005,
},
["Mão Despedaçada de Gargulmar"] = {
350007,
},
["Lâmina Eterna de Ágata"] = {
350012,
350016,
350017,
350018,
350024,
350027,
350031,
350032,
350700,
355551,
},
["[DNT] Attendant Work"] = {
350029,
},
["Alma Fraturada"] = {
353069,
354002,
},
["Olhar Esmagador de Artura"] = {
350036,
350038,
350039,
355670,
},
["Núcleo de Ânima Exposto"] = {
350037,
},
["Fila para os Salões de Contenção"] = {
350042,
},
["Fila para o Descenso Carmesim"] = {
350043,
},
["Fila para o Coração da Corrupção"] = {
350044,
},
["Fila para a Defesa de Dazar'alor"] = {
350046,
},
["Fila para a Barganha Mortal"] = {
350047,
},
["Fila para Vitória ou Morte"] = {
350048,
},
["Fila para o Cerco de Dazar'alor"] = {
350049,
},
["Fila para a Queda do Império"] = {
350050,
},
["Fila para a Força da Aliança"] = {
350051,
},
["Fila para o Caldeirão das Tempestades"] = {
350052,
},
["Fila para a Grande Recepção"] = {
350053,
},
["Fila para o Abismo dos Devotos"] = {
350054,
},
["Fila para o Círculo das Estrelas"] = {
350055,
},
["Fila para a Visão do Destino"] = {
350056,
},
["Fila para os Salões da Devoção"] = {
350057,
},
["Fila para a Dádiva da Carne"] = {
350058,
},
["Fila para o Sonho do Despertar"] = {
350059,
},
["Cascalho Antigo"] = {
350060,
350061,
350063,
},
["Lâmina dos Mareskárnio"] = {
350065,
},
["Golpe Descendente de Aradne"] = {
350078,
350081,
350083,
350084,
350085,
350087,
350093,
350674,
355715,
355717,
355722,
355726,
355727,
355728,
},
["Aniquilação Giratória"] = {
350086,
350090,
},
["[DNT] Battle Ring"] = {
350092,
467650,
1236925,
1236929,
},
["[DNT] Battle Ring Attacker Ping"] = {
350094,
1236931,
},
["Estouro de Agonia"] = {
350096,
350691,
},
["Correntes da Danação"] = {
350101,
350102,
},
["Réquiem Pesaroso de Brynja"] = {
350104,
350107,
350111,
},
["Agente de"] = {
350105,
},
["Lócus do Pesar"] = {
350112,
},
["[NYI] Hot Streak"] = {
350115,
},
["Dissolução de Entrada Necro"] = {
350114,
1296477,
1312046,
},
["Matador de Ratos-da-gorja"] = {
350590,
},
["Alma de Arconte"] = {
350117,
},
["Precognição"] = {
350124,
350135,
},
["Fantomtástico"] = {
350127,
},
["Poder Fantomtástico"] = {
350128,
},
["Técnica Sombria"] = {
350129,
},
["Sinete da Aparição Caótica"] = {
350140,
},
["Aparição Caótica"] = {
350141,
350142,
358930,
451234,
451235,
455316,
},
["Defender o Ponto"] = {
350153,
362482,
},
["Égide Reluzente de Annhylde"] = {
350154,
350155,
350157,
350158,
355592,
355594,
},
["Defender Local"] = {
350156,
350194,
},
["Evoca a Carruagem do Príncipe"] = {
350160,
},
["Carruagem do Príncipe"] = {
350161,
353343,
353352,
353359,
},
["Conjunção Fadada"] = {
353043,
},
["Torghast XP Display [DNT]"] = {
350170,
},
["Fantom Roubado"] = {
350177,
350257,
},
["Impacto Potente de Dália"] = {
350179,
350183,
},
["Devolver Fantom"] = {
350182,
359341,
},
["Entrando na Lembrança"] = {
350186,
350187,
350192,
},
["Fantom Instável"] = {
350188,
},
["Barra de Energia de Tormento"] = {
350189,
},
["Evocar: Ladrão de Fantom"] = {
350190,
350420,
},
["Ataque Interminável"] = {
350202,
350205,
},
["Flecha Pessoal"] = {
350203,
},
["Talho Repetido"] = {
350206,
358644,
},
["Fixação Detestável"] = {
350209,
},
["Prévia do Cone de Dor"] = {
350210,
350214,
350215,
350216,
},
["Míssil da Prévia do Cone de Dor"] = {
350211,
},
["Vínculo de Runa"] = {
350212,
350213,
},
["Piedade"] = {
350218,
350230,
352819,
353284,
354498,
},
["Phase 2 Trigger"] = {
350221,
350222,
},
["Impiedade"] = {
350223,
1266328,
},
["Ch 3 Notes (DNT)"] = {
350224,
},
["Phase 3 Trigger"] = {
350225,
350226,
},
["Projétil da Área nos Céus"] = {
350227,
421646,
421661,
},
["Toggle 20% Pass Notes (DNT)"] = {
350235,
350236,
},
["Prévia do Cone de Eco de Dor"] = {
350244,
350245,
350246,
},
["Bobina de Tesla Esgotada"] = {
350248,
},
["Removedor Rúnico"] = {
350250,
350251,
350253,
350256,
350258,
350259,
350589,
350593,
350594,
},
["Núcleo Elemental Puro"] = {
350252,
},
["Venci"] = {
350254,
},
["Ritual dos Afogados"] = {
350261,
},
["Cancelar Aplicações"] = {
350264,
350265,
},
["Proteção do Sortílego"] = {
350267,
},
["Transformação em Górjuro"] = {
350268,
},
["Desabilitado"] = {
350270,
397498,
397723,
397891,
397895,
},
["Canaz-sombra Feral"] = {
350275,
},
["Carcaça Couraçada"] = {
350276,
},
["Conversão Avérjura"] = {
350279,
},
["RSVP Permanente"] = {
350282,
},
["[DNT] Attendant Hand Orb"] = {
350285,
},
["Salto Necrótico"] = {
350310,
},
["[DNT] Rampart Loc 4"] = {
350340,
},
["Cancel Vehicle Aura"] = {
350344,
355233,
355235,
},
["Asas da Raiva"] = {
350374,
352757,
},
["[DNT] Rampart Loc 5"] = {
350376,
},
["Procissão da Tristeza"] = {
350390,
},
["Criação Estígia"] = {
350398,
},
["Barra Estígia"] = {
350399,
},
["Traduzido"] = {
350405,
350406,
},
["Reproduzir RTC"] = {
350410,
353843,
359651,
359732,
361291,
361718,
362530,
363699,
364774,
364959,
},
["Grito Infernal"] = {
350411,
351946,
357776,
},
["Verificação de Energia"] = {
350412,
364918,
},
["[DNT] Eye Ping"] = {
350414,
},
["Equitação Abissal: Aura Guardiã do Cavalo-marinho Abissal"] = {
350416,
},
["Fase da Bigorna"] = {
350418,
},
["Evocar Ratos-da-gorja"] = {
350431,
},
["Caça aos Ovos de Theotar"] = {
350429,
},
["Egg 1: Quest Complete [DNT]"] = {
350435,
},
["Find Huln Credit [DNT]"] = {
350436,
},
["Conexão Cortada"] = {
350438,
350538,
1287587,
1292858,
},
["Egg 2: Quest Complete [DNT]"] = {
350439,
},
["Ligação"] = {
350440,
},
["Egg 3: Quest Complete [DNT]"] = {
350442,
},
["Egg 4: Quest Complete [DNT]"] = {
350443,
},
["Cancelar 350445"] = {
350446,
},
["Diplomacia Ovoxcepcional"] = {
350451,
},
["Lente Perfurante"] = {
350453,
350803,
},
["De Ovo Virado"] = {
350454,
},
["[DNT] Soul Shader"] = {
350460,
},
["Potencializar Transformação"] = {
350463,
352611,
357008,
},
["Chamado das Val'kyren"] = {
350467,
350744,
351288,
351301,
351304,
355597,
355713,
},
["End Ritual [DNT]"] = {
350471,
},
["Moratória"] = {
350473,
350481,
},
["[DNT] Hopper Ping"] = {
350474,
},
["[DNT] Blocker Aura"] = {
350476,
464636,
},
["Gatilhos de Distância"] = {
350477,
},
["Proximidade"] = {
350478,
350526,
350533,
},
["Vetor do Arquivista"] = {
350479,
},
["Canalização da Gorja"] = {
350480,
350696,
},
["[DNT] Ride Drum Vehicle"] = {
350484,
},
["Reivindicar Pontuação"] = {
350487,
},
["Objetivo Concluído"] = {
350493,
},
["Neutralização de Ameaça"] = {
356092,
356098,
356101,
},
["[DNT] Relic Detector"] = {
350500,
},
["Speak with Khaliiq Credi [DNT]"] = {
350501,
},
["Ataque Necrótico"] = {
350508,
350509,
350510,
},
["[DNT] Empower Soul"] = {
350512,
},
["Tormento Inexorável"] = {
350518,
410511,
},
["Infiltrador Senhor do Medo"] = {
350521,
350527,
350531,
351511,
352431,
352432,
352433,
352447,
359943,
364876,
},
["[DNT] Push Horn"] = {
350522,
},
["Retorno ao Front"] = {
350535,
},
["Fragmentos do Destino"] = {
350550,
356758,
356767,
},
["[DNT] Anim State: Hold"] = {
350543,
},
["Controlar a Necrópole"] = {
350547,
},
["Abate da Banshee"] = {
350552,
},
["Chamado da Eternidade"] = {
351213,
353041,
353430,
357116,
357736,
},
["Cosmetic - Sleep (Zzz only) - Small Zs [Break on Movement/Combat]"] = {
350558,
},
["[DNT] Phicks Test Spell"] = {
350565,
},
["[DNT] Conversation Cancel"] = {
350566,
},
["Evocação Imaterial"] = {
350571,
},
["Precisa de Cuidados"] = {
350573,
},
["Segurar Balde d'Água"] = {
350574,
},
["Apropriação dos Ossos"] = {
350575,
350576,
350577,
},
["Salto da Banshee"] = {
350581,
},
["Escudo de Kleia"] = {
350582,
},
["[DNT] Soul Mirror"] = {
350584,
},
["[DNT] Wooden Explosion"] = {
350585,
},
["Olhos de Zerekriss"] = {
350587,
},
["Missão Cumprida: Diária"] = {
350595,
359319,
},
["Evocar: Esfolasa"] = {
350599,
350600,
},
["Speak with Vashj Credit [DNT]"] = {
350601,
},
["Ping Flayedwing"] = {
350602,
},
["Cadafalso Incendiado"] = {
350603,
},
["Letargia da Desesperança"] = {
350604,
},
["Poder dos Lobo do Gelo"] = {
350607,
},
["Revelar Senhor do Medo!"] = {
350609,
},
["Ping to Start RP [dnt]"] = {
350611,
},
["Cancelar Evocação: Esfolasa"] = {
350612,
},
["Chamar Górjuro"] = {
350615,
},
["Imortalmente Ferido"] = {
350616,
},
["Evocar Fantasma da Dor B"] = {
350622,
},
["Evocar Fantasma da Dor C"] = {
350623,
},
["Evocar Fantasma da Dor D"] = {
350624,
},
["Theotar - Holidays [DNT]"] = {
350628,
},
["Sentimento Saltitante"] = {
350630,
},
["Choice: Parasol [DNT]"] = {
350633,
},
["Chá Inspirador de Theotar"] = {
350634,
},
["Choice: Why [DNT]"] = {
350635,
},
["Dredger Juggle Torch [DNT]"] = {
350638,
},
["Reverse Ride Danica (DNT)"] = {
350643,
},
["[DNT] Spawn Visuals"] = {
350645,
368952,
369167,
369253,
1219472,
},
["Marca do Tormento"] = {
353746,
354293,
},
["[DNT] Instrument Rack Visuals"] = {
350651,
},
["Guitarra"] = {
350654,
},
["Trompetista"] = {
350655,
},
["Saxofonista"] = {
350656,
},
["Trompa"] = {
350658,
},
["Barra de Energia do Fantasma da Dor"] = {
350659,
},
["Ferimento"] = {
350661,
389956,
},
["Responsabilidade do Reabastecimento"] = {
350667,
},
["Aura de Rancor"] = {
350671,
354439,
354440,
354441,
},
["Verificação de 100 de Energia de Fantasma da Dor"] = {
350673,
},
["Spawn Visual Spell"] = {
350677,
},
["Grupo de Caça a Senhores do Medo"] = {
350683,
},
["Evocar Kael'thas"] = {
350684,
},
["Alma Comestível"] = {
350685,
350686,
350688,
350697,
350699,
},
["Resíduo de Estígia"] = {
350690,
},
["Evocar Baronesa Vashj"] = {
350693,
},
["[DNT] Kill Credit: Ceremony"] = {
350695,
},
["[DNT] Eye Bite Override"] = {
350698,
},
["Arquivando"] = {
350704,
350705,
},
["Estado de Fuga"] = {
350706,
350770,
350948,
351958,
},
["[DNT] Credit: Rare Relic Analyzed"] = {
350707,
},
["Iniciar Missões do Estágio 2 do Arquivista"] = {
350709,
},
["Enviado Diplomático"] = {
350714,
},
["Montar Viscoso"] = {
350716,
},
["Carlinhos"] = {
350719,
351050,
},
["Arauto das Chamas de Theotar"] = {
350722,
},
["Bile Ascendente"] = {
350723,
350724,
},
["Cavalgando o Visgo"] = {
350725,
350728,
},
["[DNT] Ready Spotlight"] = {
350729,
352137,
},
["[DNT] Start Note Sequence"] = {
350730,
358024,
},
["Improvisação de Trompa"] = {
350731,
359291,
},
["Padrão de Eliminação"] = {
350735,
},
["Maw Power (Start at 45)  [DNT]"] = {
350739,
},
["Maw Power (Start at 00)  [DNT]"] = {
350740,
},
["Maw Power (Start at 80)  [DNT]"] = {
350741,
},
["Energize (Fills in 45s) [DNT]"] = {
350742,
},
["Energize (Fills in 70s/50s for N and LFR) [DNT]"] = {
350743,
},
["Avanço de Skyja"] = {
350745,
},
["Visgo Projétil"] = {
350749,
350750,
357013,
},
["Attendant Wounded Visual (DNT)"] = {
350757,
350955,
350956,
351154,
},
["Olhar Aniquilador"] = {
350764,
351189,
351413,
351421,
},
["Força dos Malditos"] = {
350765,
},
["[DNT] Kill Credit: Kill Objective"] = {
350767,
350895,
354452,
},
["[DNT] Teleport to Bastion"] = {
350768,
354423,
354454,
357688,
},
["Drenar Val'kyr"] = {
350771,
},
["Send Event: Draka Leaves Loc 1 [DNT]"] = {
350774,
351046,
},
["Pé na Bunda!"] = {
350775,
},
["[DNT] Instrument Sheath Visuals"] = {
350776,
},
["[DNT] Vehicle Invis - Hide Driver"] = {
350784,
},
["[DNT] Summon"] = {
350789,
350791,
350792,
350793,
350794,
350795,
368517,
368772,
368780,
368782,
368784,
368786,
368872,
368878,
368879,
368880,
369087,
369115,
369120,
369121,
369171,
375098,
375482,
399781,
399794,
399795,
399796,
399981,
406544,
407080,
408765,
408766,
417262,
418772,
419191,
419513,
421587,
425826,
425973,
426005,
431529,
434229,
435649,
435716,
436013,
436025,
437179,
437211,
437213,
437217,
441726,
444447,
456796,
459660,
463041,
1221333,
1225510,
1227138,
1227139,
1231785,
1250160,
1250410,
1267130,
1268712,
1279053,
1279386,
1279391,
1279393,
1281343,
1281367,
1281369,
1281430,
1287203,
1287218,
1297430,
1297434,
1297436,
1298356,
1298358,
1301828,
},
["[DNT] Vocal Area Trigger Visual"] = {
350790,
},
["Tirania Deflagrada"] = {
358843,
},
["Última Hora"] = {
350805,
350811,
350838,
350841,
350843,
},
["Bola Espinhosa"] = {
350806,
350872,
},
["Saque Extra: Essência Ofuscante"] = {
350818,
},
["Waygate Scene (DNT)"] = {
350821,
},
["Barreira Animática"] = {
350824,
350825,
},
["Vínculo Mortal"] = {
350828,
351143,
354772,
},
["Espírito Desencarnado"] = {
350829,
354015,
354042,
},
["Start Stitching [DNT]"] = {
350833,
},
["Stitching [DNT]"] = {
350834,
350863,
350864,
350887,
350888,
357838,
},
["Ecos da Dor"] = {
350835,
357733,
},
["Decrement Aura Stack [DNT]"] = {
350836,
},
["[DNT] Death Plane"] = {
350840,
362386,
366746,
385600,
427195,
427196,
429985,
465059,
1234589,
1325797,
1325803,
},
["[DNT] Kill Credit: Champion Chosen"] = {
350845,
},
["Feixe de Desolação"] = {
350846,
358610,
},
["Evocar Vislau Cisne"] = {
350848,
350879,
},
["Evocar Papa-mosca"] = {
350849,
350883,
},
["Evocar Mestre de Pústula Yetch"] = {
350850,
350881,
},
["Evocar Kearnen, a Lâmina"] = {
350852,
350859,
},
["Evocar Cortador Barbato"] = {
350853,
350886,
},
["Choque de Hiperluz"] = {
350854,
350856,
350860,
351493,
356499,
},
["Incursão Veloz"] = {
350855,
},
["9.1 Maw Assault - Maldraxxus - Clean up Champion Quests (MDE)"] = {
350861,
},
["Matador de Desafios"] = {
350871,
350873,
},
["[DNT] Sound Loop Intro"] = {
350878,
},
["Matador de Lacaios"] = {
350880,
350882,
},
["Dissolução do Prócer"] = {
350890,
},
["[DNT] Conversation Timing Aura"] = {
350891,
},
["Caçando com Khaliaq."] = {
350896,
350897,
},
["Animação"] = {
350898,
387730,
1303334,
},
["Drenar Encantamento"] = {
350900,
},
["Impacto Fervente"] = {
350907,
},
["[DNT] Ghost Timing Aura"] = {
350908,
},
["Bálsamo d'Alma"] = {
350909,
350911,
356775,
356776,
},
["Roubar Instrumento"] = {
350915,
},
["Dura da Segurança"] = {
350916,
359028,
},
["[DNT] Shield Visuals"] = {
350917,
},
["Campeão da Morte"] = {
350918,
},
["Controle Coletivo"] = {
350919,
},
["Relíquia do Progenitor"] = {
350920,
354492,
},
["Grito Ameaçador"] = {
350922,
},
["Efeitos de Aparecimento de Ladrão"] = {
350925,
},
["Sifonar Fantom"] = {
350928,
},
["Campeã da Morte"] = {
350930,
},
["Proteção Fantasmática"] = {
350931,
},
["Portal da Gorja"] = {
350933,
354738,
355107,
470258,
472564,
472940,
},
["Equipamento Mnemônico"] = {
351698,
351699,
351700,
},
["Ve'nari Summon (DNT)"] = {
350937,
350938,
},
["Sentado e Bebendo"] = {
350939,
},
["Ve'nari Stealth Gauntlet (DNT)"] = {
350942,
},
["Korthia Scene (DNT)"] = {
350949,
},
["Ping Ve'nari (DNT)"] = {
350950,
},
["Disparar Besta contra o Alvo"] = {
350952,
361912,
},
["Eye of the Jailer Scene (DNT)"] = {
350953,
},
["Find Clue Credit [DNT]"] = {
350954,
},
["Ve'nari Check for Player Distance (DNT)"] = {
350957,
},
["Salvo"] = {
350963,
},
["Padrão de Espetos 03: Quatro Quadrantes"] = {
350965,
},
["Padrão de Espetos 04: Cruz e Inverso"] = {
350966,
},
["Réquiem do Pavor"] = {
351043,
},
["Som de Dor"] = {
351045,
},
["Ataque Indireto"] = {
351047,
},
["Parada"] = {
351060,
},
["Relocar Relíquias"] = {
351061,
},
["Remover dos Cenários"] = {
351065,
},
["Evoca: Asatáxi"] = {
351071,
351072,
},
["Mawsworn Troops (DNT)"] = {
351079,
},
["Evocar: Kleia"] = {
351083,
351084,
352266,
352267,
},
["[DNT] Teleporter Visual"] = {
351085,
352548,
429341,
},
["Fragmentação de Energia"] = {
351098,
},
["Cancelar Evocação: Kleia"] = {
351097,
},
["Phase Transition"] = {
351102,
385989,
},
["Ataque Relâmpago de Shurikens"] = {
351119,
351120,
351121,
},
["[DNT] Vehicle Channel"] = {
351128,
},
["Propulsão à Frente"] = {
351134,
352154,
352165,
352170,
352176,
352356,
352477,
352478,
352697,
354235,
354321,
393801,
408096,
408661,
456844,
469825,
1264272,
},
["Bênção do Dragão"] = {
351135,
352153,
352166,
352168,
352174,
352485,
352699,
354236,
354237,
354320,
},
["Cutscene Test (DNT)"] = {
351137,
},
["Padrão de Espetos 05: Colunas em Direções Aleatórias"] = {
351144,
},
["Melhores Juntos"] = {
472357,
},
["Convocar Brutamontes"] = {
351150,
},
["[DNT] Impaled by a Spear"] = {
351151,
},
["Ping Kleia"] = {
351152,
352864,
},
["[DNT] Despawn Escort"] = {
351161,
351162,
},
["Evocar Primeira Criatura"] = {
351164,
},
["Iniciar Segunda Onda"] = {
351165,
351183,
351184,
},
["[DNT] Summon Kah-Than"] = {
351166,
351167,
351367,
351368,
},
["[DNT] Dismiss Kah-Than"] = {
351168,
351681,
},
["Lança do Coração Verdadeiro"] = {
351169,
351936,
356062,
356553,
},
["Portal Arrive (DNT)"] = {
351171,
357511,
},
["Bolvar Arrives (DNT)"] = {
351177,
},
["Ataque Açoitante"] = {
351178,
351179,
351181,
},
["Ferida Açoitante"] = {
351180,
},
["Padrão de Espetos 06: Linhas em Direções Aleatórias"] = {
351186,
},
["[DNT] Deny Aura"] = {
351192,
},
["Raio de Corretor Potencializado"] = {
351196,
},
["Erguer Cadafalsos"] = {
351203,
},
["Festa de Revelação de Quélara"] = {
351204,
},
["Nal'ragas"] = {
351207,
},
["Limpeza da Festa de Revelação de Quélara"] = {
351208,
},
["Enfurecido!"] = {
351243,
},
["Sofrimento Moribundo"] = {
351215,
351994,
},
["Tormento Revivido"] = {
351216,
351218,
351219,
351220,
351227,
351576,
351577,
351578,
351579,
352304,
352667,
354584,
},
["Odyn Informed Conversation [DNT]"] = {
351224,
},
["Forma Paisana"] = {
351239,
367996,
368437,
376785,
376787,
379034,
382916,
1253995,
1254008,
},
["[DNT] Nikolon and Uther are Near"] = {
351246,
},
["Maintain Guardians [DNT]"] = {
351249,
},
["With Moonberry [dnt]"] = {
351250,
},
["With Cudgelface [dnt]"] = {
351251,
},
["[DNT] Kill Ping Kah-Than"] = {
351254,
},
["[DNT] Artifact Ping Kah-Than"] = {
351255,
351256,
351257,
351258,
},
["Criando Trombeta"] = {
351260,
},
["Forging Minigame Tracking Aura (DNT)"] = {
351261,
1221244,
1253481,
},
["Forging Minigame Failed (DNT)"] = {
351262,
1221248,
1253084,
},
["Add Flux (DNT)"] = {
351263,
},
["Add Bone Dust (DNT)"] = {
351264,
},
["Add Mead (DNT)"] = {
351265,
},
["Trigger Flux Visual (DNT)"] = {
351266,
1221294,
},
["Trigger Bone Dust Visual (DNT)"] = {
351267,
},
["Trigger Mead Visual (DNT)"] = {
351268,
},
["Remove a Stack of Forging Minigame Tracking Aura (DNT)"] = {
351269,
1221297,
1253170,
},
["Trigger Remove Flux (DNT)"] = {
351270,
},
["Trigger Remove Bone Dust (DNT)"] = {
351271,
},
["Trigger Remove Mead (DNT)"] = {
351272,
},
["Credit - Horn Bindings Placed [DNT]"] = {
351273,
},
["Bind Ilskahorn (DNT)"] = {
351274,
},
["Transporte de Mercadorias"] = {
351275,
},
["Darkmoon Dance Competition - Play Scene - Pro"] = {
351277,
},
["Darkmoon Dance Competition - Play Scene - Master"] = {
351278,
},
["Gorja"] = {
351279,
352902,
},
["Draka - Spawn Aura"] = {
351280,
},
["Send Event: Dredger Pickup [DNT]"] = {
351282,
},
["PH Leather Glove Cantrip"] = {
351283,
},
["PH Leather Gloves Cantrip"] = {
351284,
},
["Ira de Renathal"] = {
351285,
351693,
},
["Ping Prisoners (DNT)"] = {
351286,
},
["Brasas de Forja"] = {
351293,
351300,
383912,
},
["Enviar Evento de Jogo para Gerar Clone"] = {
351294,
},
["Guarda-sol à Prova de Gorja"] = {
351295,
},
["Brasas Virulentas"] = {
351296,
},
["[DNT] Ping Nikolon"] = {
351297,
351302,
},
["[DNT] Permanent Feign Death - Protector"] = {
351299,
},
["Cena: Aparição de Mal'Ganis"] = {
351303,
},
["Primeira Técnica"] = {
351316,
},
["[DNT] Sound Loop Middle"] = {
351309,
},
["[DNT] Sound Loop End"] = {
351310,
},
["Destroying (DNT)"] = {
351311,
},
["[DNT] Kill Credit: Anima Collector"] = {
351313,
},
["[DNT] Set Music to Zero"] = {
351315,
},
["Dragging Attendant (DNT)"] = {
351318,
351321,
},
["[DNT] Cypher: Glyphic (Basic)"] = {
351322,
},
["Permanent Feign Death (Untrackable)"] = {
351325,
},
["Glamour Litonato"] = {
351329,
},
["Evocar Navrataal"] = {
351331,
},
["[DNT] Fractal Lore (Small)"] = {
351332,
},
["Montar em Navrataal"] = {
351333,
},
["[DNT] Credit: Small Console Activated"] = {
351335,
},
["[DNT] Activate Console: Lore (Small, Random)"] = {
351336,
},
["O Escreve-sinas Revelado"] = {
351344,
},
["Quest Launch - Birds of a Feather [DNT]"] = {
351346,
},
["[DNT] Set Music to One"] = {
351348,
},
["Summon Painphantom"] = {
351349,
351350,
351351,
351774,
351775,
351776,
351968,
},
["Transferal (DNT)"] = {
351352,
},
["Carry Fae Lamp [DNT]"] = {
351356,
352453,
},
["[DNT] Generic - Kyrian Ready Omni 50%"] = {
351361,
},
["Novo Jogo"] = {
351370,
1252128,
},
["Chama do Eterno"] = {
351371,
351381,
},
["[DNT] Ping Kah-Than Quest Done"] = {
351373,
},
["[DNT] Nothing Happens"] = {
351374,
},
["[DNT] Fractal Lore (Very Small)"] = {
351375,
},
["Marca de Frigicordis"] = {
351378,
},
["Marca de Skoldus"] = {
351379,
},
["Marca das Câmaras de Fratura"] = {
351382,
},
["Ping - Everlasting Flame"] = {
351395,
},
["Marca dos Recônditos Superiores"] = {
351397,
},
["Cajado Despedaçado"] = {
351398,
},
["[DNT] Chain Pile Visual"] = {
351400,
},
["Prototranca Mezônica"] = {
351405,
366042,
366106,
},
["Actuate Lever on Staff"] = {
351411,
},
["Teleport to Floor"] = {
351418,
},
["Teleporte para Andar"] = {
351428,
352495,
},
["Cosmetic - Attack2HL (Target Parry)"] = {
351443,
},
["Teleportador de Fluxo Anímico"] = {
351448,
},
["Riposto da Primeira Técnica"] = {
351450,
},
["Reiniciar Jogo"] = {
351453,
351478,
351842,
351942,
352349,
},
["Grab [DNT]"] = {
351458,
},
["Maw Dead State (DNT)"] = {
351460,
},
["Jogo Resta Um"] = {
351461,
},
["[DNT] Dominate"] = {
351463,
365010,
},
["Stunned [DNT]"] = {
351464,
},
["Muito Confuso"] = {
351465,
},
["Montar no Centurião"] = {
351468,
},
["Aura da Sombra"] = {
351470,
},
["Aura da Alma"] = {
351471,
},
["Aura do Gelo"] = {
351472,
},
["Aura da Gorja"] = {
351473,
},
["Rajada do Centurião"] = {
351494,
},
["Senhora do Medo - Tavian"] = {
351501,
},
["Bubble Spell and Ping Allies"] = {
351515,
},
["Summon Boss Guardian"] = {
351526,
},
["Arremessar Rosa"] = {
351529,
},
["Heirmir Summon (DNT)"] = {
351530,
351532,
},
["Bênção da Alma Resiliente"] = {
351534,
},
["Golpes Decrescentes"] = {
351550,
},
["Pressionar Botão no Cabo"] = {
351558,
},
["Credit - Odyn Informed [DNT]"] = {
351560,
},
["[DNT] Entered Room"] = {
351563,
353838,
},
["Cajado Despedaçado 2"] = {
351566,
},
["Cajado Despedaçado 3"] = {
351568,
},
["Experimentar Tudo!"] = {
351569,
},
["Truque da Lunamora"] = {
351572,
351688,
351848,
353364,
},
["Senhor do Medo - Solivane"] = {
351573,
},
["Senhora do Medo - Nadras"] = {
351574,
},
["Prévia do Tormento Revivido"] = {
351584,
351585,
351586,
351587,
},
["Receptáculo do Tormento"] = {
351588,
},
["Escória"] = {
351589,
351591,
351603,
},
["Ping Heirmir (DNT)"] = {
351590,
351595,
},
["First Anima Trail (DNT)"] = {
351604,
},
["[DNT] Kill Credit: Anima Channeler"] = {
351606,
},
["[DNT] Kill Credit: Anima Gate Controller"] = {
351608,
},
["[DNT] Loaded"] = {
351611,
},
["[DNT] Play Beam Scene"] = {
351614,
},
["[DNT] Summon Devourer Mauler"] = {
351617,
},
["Espetos Empaladores"] = {
351621,
449038,
449040,
449045,
449047,
449049,
449050,
449051,
449061,
449062,
449064,
449065,
},
["Forma de Dracthyr"] = {
351624,
},
["Leap to Battle (DNT)"] = {
351628,
},
["[DNT] Generic Arbiter Vision Shader"] = {
351638,
},
["Largar Mercadorias"] = {
351645,
},
["Nova de Hiperluz"] = {
351665,
},
["Primus's Message (DNT)"] = {
351648,
},
["[DNT] Periodic Riding Check"] = {
351656,
},
["Play RTC"] = {
351659,
351660,
352824,
},
["Soar o Sino"] = {
351674,
},
["Send Event: Move to Hub 2 [DNT]"] = {
351677,
352892,
},
["Teleporte do Sino"] = {
351678,
},
["Invocar Destino"] = {
353044,
},
["[DNT] Stone Gorging"] = {
351691,
351692,
},
["Teleporte: Espelho 1A"] = {
351695,
},
["Comerciante"] = {
351704,
393594,
1218097,
1262247,
},
["[DNT] Summon Bell Loc A"] = {
351707,
},
["Teleporte: Espelho 1B"] = {
351709,
},
["[DNT] Summon Bell Loc B"] = {
351710,
},
["[DNT] Summon Bell Loc C"] = {
351711,
},
["Teleporte: Espelho 2A"] = {
351712,
},
["Teleporte: Espelho 2B"] = {
351713,
},
["Teleporte: Espelho 3B"] = {
351714,
},
["Teleporte: Espelho 4B"] = {
351715,
},
["Teleporte: Espelho 3A"] = {
351716,
},
["Leaving Scholar's Den (DNT)"] = {
351718,
},
["Teleporte: Espelho 4A"] = {
351720,
},
["Reforçado: Irrefreável"] = {
351721,
351722,
351725,
363245,
363246,
},
["Restauração da Relíquia"] = {
351723,
352332,
356978,
356979,
356980,
356989,
356991,
356992,
356993,
356994,
356996,
356997,
356999,
357000,
357001,
357002,
357005,
357006,
357007,
357009,
357010,
},
["Summon: Anima Wyrm"] = {
351737,
351739,
},
["Gladiador da Torre"] = {
351738,
},
["Rotação de Feitiços de Corretor Potencializado"] = {
351740,
},
["Cancel Summon: Anima Wyrm"] = {
351741,
},
["[DNT] Message to Player"] = {
351742,
355397,
355878,
},
["[DNT] End Fatescribe Phase"] = {
351745,
},
["[DNT] Reveal Abandon"] = {
351746,
},
["Sombra e Chá Fresco"] = {
351747,
},
["A Vida é um Aperitivo"] = {
351748,
},
["Focused Light Beam [DNT]"] = {
351749,
351805,
351806,
351807,
351812,
351813,
351814,
351815,
354241,
},
["Prendas"] = {
351750,
354024,
},
["Almas Amaldiçoadas"] = {
351752,
},
["Maldição do Resquício Anímico"] = {
351753,
},
["Sensor Matricial"] = {
351754,
},
["Matrix Beacon (DNT)"] = {
351755,
},
["[DNT] Client A - Zovaal's Cauldron"] = {
351756,
351757,
},
["Phase 01"] = {
351763,
351764,
351765,
},
["[DNT] Dreadlord Change"] = {
351772,
},
["[DNT] Quest Accept Ping Kah-Than"] = {
351777,
},
["[DNT] Ready For Ruins"] = {
351778,
354437,
},
["[DNT] Dummy Aura"] = {
351780,
395415,
403197,
410782,
431827,
432619,
436281,
450717,
450722,
450723,
450724,
456443,
458323,
459847,
464690,
464891,
464892,
464898,
464900,
464901,
464902,
464913,
1223575,
1223576,
1223577,
1224516,
1228286,
1233100,
1234715,
1235772,
1235773,
1235774,
1235823,
1240294,
1240467,
1240490,
1240491,
1240492,
1250464,
1250465,
1250466,
1253943,
1300972,
},
["[DNT] Cave Found Ping Kah-Than"] = {
351781,
},
["Portal from Korthia Hub to Ve'nari TEMP(DNT)"] = {
351782,
},
["[DNT] Is Search Complete"] = {
351786,
},
["Transfer Failure (DNT)"] = {
351788,
},
["[DNT] Journal Ping Kah-Than"] = {
351789,
},
["[DNT] Incense Ping Kah-Than"] = {
351790,
},
["[DNT] Ruins Complete Ping Kah-Than"] = {
351791,
},
["Protocolo de Segurança de Transferência"] = {
351792,
},
["Visão Clara"] = {
351793,
},
["Credit - Aural Sequencer 1 Placed [DNT]"] = {
351795,
},
["Credit - Aural Sequencer 2 Placed [DNT]"] = {
351796,
},
["Credit - Aural Sequencer 3 Placed [DNT]"] = {
351797,
},
["Feathers Found [DNT]"] = {
351798,
},
["Ping Helya to React (DNT)"] = {
351800,
},
["Maw Power (Give +40 Energy)  [DNT]"] = {
351801,
},
["Poder Sobrenatural"] = {
351809,
470433,
},
["Iniciar RTC: Morto do Chefe da Gorja"] = {
351819,
},
["End RTC: Maw Boss Death [DNT]"] = {
351820,
},
["Boss Dead [DNT]"] = {
351823,
},
["Estocador de Ânima"] = {
351828,
351829,
351830,
351831,
353225,
353226,
},
["[DNT] Revealed Ping Fatescribe"] = {
351839,
},
["Combinação"] = {
351843,
},
["Hidden FX [DNT]"] = {
351846,
353054,
},
["Manto Etéreo"] = {
351849,
457022,
},
["Doença do Ratamite"] = {
351850,
},
["Ethereal Cloak Button [DNT]"] = {
351851,
},
["Hear Plan Credit [DNT]"] = {
351853,
},
["Disguise Obtained Credit [DNT]"] = {
351854,
},
["Cosmetic - Alpha State 0% (while Dead) (MDE)"] = {
351858,
},
["Portal de Saída do Filactério"] = {
351860,
},
["Impacto Rochoso"] = {
351862,
357136,
357137,
357138,
357139,
},
["Não se Mexa"] = {
351865,
},
["Preparados Caóticos"] = {
351866,
},
["Golpes Sorvedouros"] = {
382258,
},
["Destruição Vingativa"] = {
351875,
352292,
},
["Force Cast [DNT]"] = {
351879,
},
["Jump to Caster [DNT]"] = {
351880,
},
["Rastreando Ira"] = {
351881,
352005,
},
["Soar a Trombeta"] = {
351894,
},
["Limpeza dos Preparados Caóticos"] = {
351898,
},
["Galinha do Rio das Almas"] = {
351899,
352919,
353996,
},
["Evocar Gatamatos"] = {
351900,
351901,
351906,
},
["Evocar Andira"] = {
351902,
},
["Recompensas"] = {
351903,
},
["In Scenario (DNT)"] = {
351904,
},
["Enter the Phylactery"] = {
351908,
},
["Inspecionar Alma"] = {
351909,
351910,
},
["Alma Digna"] = {
351911,
},
["Appear (DNT)"] = {
351925,
},
["Warm Up Primus Scenario - (STM)"] = {
351929,
},
["[DNT] Periodic Wave Spawn Control Aura"] = {
351930,
},
["Mawsworn Invis (DNT)"] = {
351932,
},
["Interact (Summon Tubbins) [DNT]"] = {
351933,
},
["Summon: Gubbins [DNT]"] = {
351940,
},
["[DNT] In Market Tracking Aura"] = {
351943,
},
["Quebra-cabeça de Deslizar"] = {
351944,
},
["Clue 1 Credit [DNT]"] = {
351947,
},
["Clue 2 Credit [DNT]"] = {
351949,
},
["Clue 3 Credit [DNT]"] = {
351950,
},
["Clue 4 Credit [DNT]"] = {
351951,
},
["Alvo Valioso"] = {
351956,
},
["Carregando Maça"] = {
351959,
},
["Maça Estática"] = {
358919,
},
["Primus Beam (DNT)"] = {
351963,
},
["Ritual da Corte dos Ceifadores"] = {
351964,
},
["Jailer Beam (DNT)"] = {
351965,
},
["Energias Erráticas"] = {
351971,
351974,
353400,
453331,
453332,
},
["Invocar Rosatroz"] = {
351967,
},
["Bloodlet Tracker - Girs"] = {
351970,
},
["Sangue da Matilha"] = {
351977,
},
["Bloodlet Tracker - Frekki"] = {
351980,
},
["Bloodlet Tracker - Hrodvetni"] = {
351981,
},
["Bloodlet Tracker - Vargir"] = {
351982,
},
["Bloodlet Tracker - Vanargun"] = {
351983,
},
["Tiro Ancorador"] = {
351995,
352345,
},
["Servir Chá"] = {
351996,
},
["Chá Ascendente de Theotar"] = {
351997,
},
["Medalhão da Ira"] = {
351999,
356125,
357453,
358534,
},
["[DNT] Client B - Zovaal's Cauldron"] = {
352001,
},
["Evocar Restos A"] = {
352006,
352007,
352008,
},
["Evocar Restos B"] = {
352009,
352010,
},
["Evocar Restos C"] = {
352011,
},
["Evocar Restos D"] = {
352012,
},
["Angustiado"] = {
352014,
1250739,
},
["Seamless Transfer to Scenario (DNT)"] = {
352015,
},
["Atormentador de Almas"] = {
352037,
354165,
},
["Ativar Núcleo de Energia A"] = {
352017,
},
["Fim de Pular para o Pedestal"] = {
352024,
},
["Magia Pervertida"] = {
352027,
352033,
},
["Cosmetic - Fireball Always misses"] = {
352050,
},
["Surto Necrótico"] = {
352051,
362778,
1296213,
1296229,
1296230,
1296387,
1296436,
},
["Bolas Espinhosas"] = {
352052,
358989,
359400,
359495,
},
["Protocolo de Vigilância"] = {
355165,
},
["Pouso de Xândria"] = {
352056,
},
["Cloud Visual (DNT)"] = {
352064,
},
["Reagrupar Soldado"] = {
352068,
352078,
1221759,
1221761,
1221789,
},
["Cancel Active Energy Core Trigger Player"] = {
352071,
},
["Tear dos Destinos"] = {
352075,
352088,
352232,
352235,
352236,
352237,
352243,
352244,
352762,
352765,
353006,
353007,
353015,
353499,
353549,
353576,
353583,
353600,
356513,
356514,
359356,
},
["Elevador Subindo"] = {
352076,
354967,
356555,
473581,
},
["[DNT] In Combat Ping"] = {
352077,
},
["[DNT] Out of Combat Ping"] = {
352079,
},
["[DNT] Cower Trigger"] = {
352080,
},
["Exit Arena (DNT)"] = {
352087,
},
["Enter Arena (DNT)"] = {
352089,
},
["Marcha dos Renegados"] = {
352090,
359354,
},
["Corrida Rápida Kyriana"] = {
352093,
352111,
},
["Potencialização da Thanator"] = {
352101,
},
["Retomada em Massa"] = {
352112,
},
["Livre de Tormento"] = {
352113,
352114,
},
["Perseverança Potencializada"] = {
352118,
352577,
352594,
},
["[DNT] Ground Visuals"] = {
352119,
},
["[DNT] Merchant Trade Area Visuals"] = {
352120,
},
["[DNT] Prepurchase Glow"] = {
352121,
},
["[DNT] Player Trade EAB"] = {
352122,
},
["Mercador"] = {
352124,
},
["Opala Fosca"] = {
352125,
},
["Tecido Surrado"] = {
352127,
},
["Pão Chocho"] = {
352128,
},
["Temperos Baratos"] = {
352129,
},
["Frasco Danificado"] = {
352130,
},
["Martelo de Guerra Rachado"] = {
352131,
},
["Diário Desgastado"] = {
352132,
},
["Bateria Comum"] = {
352133,
},
["Crânio Empoeirado"] = {
352134,
},
["Pranto da Banshee"] = {
352142,
352143,
},
["Saída de Ar"] = {
352157,
352982,
},
["Peguei!"] = {
352160,
},
["[DNT] Wrapper Phase 2"] = {
352178,
},
["Cosmetic - Sit and Chug (DNT)"] = {
352179,
},
["Núcleo Forjado em Chamas"] = {
352181,
},
["Dentro do Filactério"] = {
352191,
},
["[DNT] Teleport to Spires of Ascension"] = {
352193,
},
["Coletar Fragmento de Alma"] = {
352196,
},
["Portal from Skyhold to Oribos (DNT)"] = {
352197,
},
["[DNT] Cancel Dummy Aura"] = {
352200,
},
["Bolsa Abarrotada"] = {
352201,
359108,
1244017,
},
["Cancel Carrying Venari Bag (DNT)"] = {
352202,
},
["Asked Ve'nari About Bag (DNT)"] = {
352203,
},
["Quest Launch - Overhearing Here [DNT]"] = {
352204,
},
["Mal'Ganis Revelado"] = {
352207,
},
["Got Newly Forged Horn (DNT)"] = {
352210,
},
["Fusão Pavorosa"] = {
352214,
352257,
352258,
352269,
355155,
},
["[DNT] Spirit Transform"] = {
352217,
352218,
352219,
352221,
352222,
358869,
358870,
},
["Sair do Cenário do Prócer"] = {
352224,
},
["Postura de Guardião"] = {
352226,
},
["Os Nathrezim - Ao Abandonar"] = {
352227,
},
["Carrinho de Mão de Chá"] = {
352294,
},
["Ruína Volátil"] = {
352229,
352234,
363249,
},
["Serpe de Ânima"] = {
352245,
352246,
361261,
362921,
362922,
},
["Mal'Ganis Derrotado"] = {
352253,
354213,
354221,
},
["Evocar: Marileth"] = {
352254,
352255,
},
["Select Conversation [DNT]"] = {
352256,
369108,
},
["Ritual da Dor"] = {
352262,
352264,
352265,
},
["Ping: Kill Credit [DNT]"] = {
352261,
353950,
},
["Alvoroçando"] = {
352263,
352844,
352854,
},
["A Legião de Pedra"] = {
352275,
},
["Move to Front of Primus (DNT)"] = {
352277,
},
["Coração Forte"] = {
352280,
},
["Bind Val'kyr to Ilskahorn (DNT)"] = {
352281,
},
["Mente Forte"] = {
352282,
},
["Guarda-sol de Batalha do Treco"] = {
352285,
},
["Surprised [dnt]"] = {
352286,
},
["Ping Gubbins [DNT]"] = {
352287,
},
["Degustação"] = {
352295,
},
["Interact (Summon Temel) [DNT]"] = {
352297,
},
["Veneno de Sangue de Gorm"] = {
352302,
},
["[DNT] Inside Boss Death Plane"] = {
352305,
362387,
366747,
},
["Pinha-de-ânima"] = {
352315,
},
["Credit - Ve'nari Consulted About Maw [DNT]"] = {
352324,
},
["Ve'nari Consulted Conversation [DNT]"] = {
352326,
},
["Chamas da Forja da Alma"] = {
352327,
355707,
},
["[DNT] Learn Bananas"] = {
352329,
},
["Subjugado!"] = {
352335,
},
["TALK TO sTONEWRIGHT cREDITt [DNT]"] = {
352339,
},
["Ofensiva dos Malditos"] = {
352348,
},
["Damas Bagateadas"] = {
352351,
},
["Ping Ve'nari Debug (DNT)"] = {
352352,
},
["[DNT] Incoming Appearance"] = {
352353,
},
["Missile: Ground [DNT]"] = {
352359,
},
["Presença das Forjas da Alma"] = {
352360,
},
["Bater e Largar"] = {
352361,
},
["Presença do Frigicordis"] = {
352364,
},
["Forma Fásica"] = {
352367,
},
["Resquício dos Tormentos Esquecidos"] = {
352368,
352571,
352573,
352575,
352576,
352578,
352579,
},
["Caminho até a Chave do Escudo"] = {
352369,
352412,
},
["Caminho da Chave do Escudo"] = {
352370,
},
["Presença de Mort'regar"] = {
352377,
},
["Resquício: Poder dos Recônditos Superiores"] = {
352382,
352473,
353651,
353653,
353654,
353655,
353657,
},
["Ativar Núcleo de Energia"] = {
352383,
},
["Resquício: Ecos de Mort'regar"] = {
352389,
352491,
353668,
353671,
353672,
353673,
353674,
},
["Agarre do Torturador"] = {
352388,
352425,
},
["Resquício: Calor da Forja da Alma"] = {
352398,
353676,
353678,
353679,
353680,
353681,
},
["Agarre Modificado"] = {
352396,
352401,
352413,
406255,
441731,
1243006,
},
["Copy"] = {
352399,
},
["Clone Me!"] = {
352402,
},
["[DNT] Portal Visual"] = {
352418,
356525,
358479,
358685,
427697,
446560,
451020,
1226766,
1269294,
1318521,
},
["Sofrendo"] = {
393984,
},
["Kill Credit: Poison Enemy [DNT]"] = {
352428,
},
["Blocker: Already Poisoned [DNT]"] = {
352434,
},
["Arremesso Maldraxxi"] = {
352438,
357780,
},
["Vestígio das Origens"] = {
352439,
352443,
352444,
352445,
},
["Arremesso Casual"] = {
352440,
},
["Coroa de Flores de Dragador"] = {
352442,
},
["Missile: Random [DNT]"] = {
352454,
363011,
363896,
},
["Grieving Visuals (DNT)"] = {
352455,
},
["Festa-surpresa!"] = {
352456,
},
["Cancel Grieving (DNT)"] = {
352457,
},
["Credit - Tears of the Damned Collected  [DNT]"] = {
352458,
},
["Done: Ping Temel [DNT]"] = {
352459,
},
["Presente de Boas-vindas Personalizado de Lunamora"] = {
352460,
352642,
},
["Presente de Boas-vindas de Lunamora"] = {
352461,
352640,
354711,
},
["On Upper Ramparts [DNT]"] = {
352462,
},
["[DNT] Death Plane Suicide"] = {
352464,
352466,
352467,
353943,
363081,
369263,
395208,
409996,
451729,
451753,
1222808,
},
["[DNT] Heart of the Tarragrue"] = {
352468,
},
["[DNT] Cosmetic Kyrian Flying Faked Attack"] = {
352487,
},
["[DNT] Ping Defender"] = {
352488,
},
["[DNT] Cosmetic Stoneborn Flying Faked Attack"] = {
352490,
},
["Altar Activate [DNT]"] = {
352499,
352525,
},
["Lead Ritual Wagon [dnt]"] = {
352505,
355221,
},
["Leading wagon [dnt]"] = {
352507,
},
["[DNT] Cosmetic Abomination Faked Attack"] = {
352509,
},
["Winter Queen's Blessing - Summon Creature"] = {
352510,
},
["[DNT] Cosmetic Venthyr Faked Attack"] = {
352529,
},
["Kevin's Wrath Absorb"] = {
352532,
},
["[DNT] Ire Visual"] = {
352537,
},
["Second Anima Trail (DNT)"] = {
352539,
},
["Criando Inhaca"] = {
352541,
},
["Summon: Stinky [DNT]"] = {
352545,
352711,
},
["Gerar Inimigo"] = {
352557,
},
["Finalizando com Estilo"] = {
352565,
},
["[DNT] Summon Bell Loc D"] = {
352566,
},
["[DNT] Summon Bell Loc E"] = {
352567,
},
["[DNT] Summon Bell Loc D - Delay"] = {
352568,
},
["[DNT] Summon Bell Loc E - Delay"] = {
352569,
},
["Cosmetic Transform: CDI 0 (Accepts Override Points)"] = {
352570,
360001,
389756,
431183,
},
["Investir à Frente"] = {
352581,
},
["Evocar Tal-Galan"] = {
352582,
},
["Suprimentos Ritualísticos"] = {
352585,
352586,
354826,
355195,
},
["Evocar Kah-Rev"] = {
352587,
},
["Ruína Eterna"] = {
352588,
455585,
},
["Barragem de Sentinela"] = {
352592,
352593,
},
["Alvoroço Potencializado"] = {
352595,
352596,
},
["Evocar Tal-Yor"] = {
352597,
352598,
},
["Evocar Tal-Rahl"] = {
352599,
352600,
},
["Poder Inexplicável"] = {
352601,
352602,
352603,
352604,
352605,
352606,
},
["Cena re Revelação de Vashj"] = {
352608,
},
["Hora da Festa"] = {
352609,
352618,
},
["Encantador"] = {
352610,
352619,
},
["Visão Perfeita"] = {
352612,
440661,
},
["Gente de Teatro"] = {
352613,
352620,
},
["De Óculos"] = {
352614,
352621,
},
["Visual Maneiro"] = {
352615,
352622,
},
["Leitor de Fim de Semana"] = {
352616,
352623,
},
["Descoladérrimo"] = {
352617,
352624,
},
["Ping Gorm: Eat Me! [DNT]"] = {
352625,
},
["Comendo Cadáveres"] = {
352627,
},
["Comido"] = {
352628,
406991,
1271301,
},
["Kill Credit: Eat Corpse [DNT]"] = {
352629,
},
["Gorm Chains [DNT]"] = {
352630,
},
["Projétil de Tormento A"] = {
352633,
352637,
},
["Projétil de Tormento B"] = {
352634,
352638,
},
["Projétil de Tormento C"] = {
352635,
352639,
},
["Projétil de Tormento D"] = {
352636,
352641,
},
["Ritual Set up Credit [DNT]"] = {
352643,
},
["Ritual ready to Start Credit [DNT]"] = {
352644,
},
["Ajudar no Ritual"] = {
352647,
},
["Trigger Tyrande Combat"] = {
352648,
},
["Furacórdio da Patrulheira"] = {
443993,
444001,
},
["Furacórdio do Patrulheiro"] = {
352651,
},
["Torment Shackle Cosmetic"] = {
352654,
352656,
352657,
},
["Grilhões de Tormento"] = {
352658,
},
["Cosmetic Pursuit Beam"] = {
352659,
},
["Cena re Revelação de Vashj Concluída"] = {
352662,
},
["Disparo da Sentinela"] = {
385501,
385517,
385524,
},
["Visão dos Ceifadores"] = {
352669,
},
["Collect Sigil Credit [DNT]"] = {
352670,
},
["Cover Spell (DNT)"] = {
352673,
1290608,
},
["Ping Rescuees (DNT)"] = {
352675,
},
["Criando Bolho"] = {
352679,
},
["Criando Raízo"] = {
352680,
},
["Criando Gosmo"] = {
352681,
},
["Criando Glub-glub"] = {
352682,
},
["Criando Sombra"] = {
352683,
},
["Arrastado"] = {
352684,
353255,
},
["Summon: Shadow [DNT]"] = {
352685,
352706,
},
["Summon: Goo Goo [DNT]"] = {
352686,
352707,
},
["Summon: Roots [DNT]"] = {
352687,
352708,
},
["Summon: Creep [DNT]"] = {
352688,
352709,
},
["Summon: Bubbles [DNT]"] = {
352689,
352710,
},
["Ping Guardians (DNT)"] = {
352693,
},
["Boss Spawn Conversation [DNT]"] = {
352701,
},
["Intervenção Incidental"] = {
352703,
352754,
},
["Air Battle [DNT]"] = {
352721,
358743,
358756,
375228,
},
["Area Trigger: Circle Ground [DNT]"] = {
352722,
376695,
400058,
400060,
403258,
406338,
406350,
406383,
406384,
},
["Turn in Gorm [DNT]"] = {
352723,
},
["Dark Ascended Conversation"] = {
352726,
},
["Bubbles [DNT]"] = {
352727,
},
["Soul Devourer Conversation [DNT]"] = {
352730,
},
["Dreadbark Elder Conversation [DNT]"] = {
352731,
},
["Intercessor Conversation [DNT]"] = {
352732,
},
["Malleus Conversation [DNT]"] = {
352733,
},
["Deadsoul Mass Conversation [DNT]"] = {
352735,
},
["Ectoplasmic Devourer Conversation [DNT]"] = {
352736,
},
["Open Vault (DNT)"] = {
352739,
},
["Evocar Dígitos Vivos"] = {
352745,
352746,
352750,
352751,
352758,
352759,
},
["Brasa da Forja da Alma"] = {
352748,
352755,
358540,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
