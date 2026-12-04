local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "ptBR" then return end

local spells = {
["Reverberações do Pesadelo"] = {
189448,
},
["Absorver clone do sonho"] = {
189449,
},
["Tesouro Pequeno"] = {
189461,
},
["Evocar Tesouro Pequeno"] = {
189462,
189485,
},
["Na Área de Sanguinávido"] = {
189465,
},
["Chute Rodopiante"] = {
189469,
197250,
229843,
229851,
},
["Revelação de Varedis Almavil"] = {
189475,
189501,
},
["Sonhos Distorcidos"] = {
189479,
189625,
},
["Urso Peliçado"] = {
189481,
201285,
},
["Plague Effect"] = {
189490,
196245,
},
["Evocar Infernal Corpulento"] = {
189491,
189494,
189495,
},
["Onda Enorme"] = {
189492,
},
["Não será alvo de Lança Explosiva"] = {
189496,
189765,
},
["Addie diz: Caverna"] = {
189499,
},
["Esmagamento de Ogron"] = {
189500,
},
["As Lâminas Gêmeas do Enganador"] = {
189523,
189524,
189525,
189916,
201010,
201012,
},
["Ira do Enganador"] = {
189527,
},
["Flagelo de Almas"] = {
189531,
},
["Calcinalma"] = {
189532,
189946,
},
["Flamalma"] = {
189536,
189944,
189945,
},
["Semear Campo"] = {
189542,
},
["Visual de Estandarte"] = {
189543,
},
["Erupção Anímica"] = {
189545,
189546,
205101,
205102,
236158,
236160,
266187,
270617,
340683,
},
["Espírito Devorador"] = {
189551,
},
["Casca Instável"] = {
189552,
426351,
},
["Dor Devoradora"] = {
189554,
189555,
},
["Cutilada Vampírica"] = {
189557,
198894,
204947,
217134,
222165,
224008,
249226,
},
["Bolsa de Gostosuras de Esquilo do Skoller"] = {
189561,
189656,
189837,
},
["Torpor"] = {
189564,
189565,
},
["Energizar Constructo"] = {
189566,
},
["Tortura"] = {
189572,
353682,
356955,
},
["Evocar Plataforma do Kirin Tor"] = {
189574,
},
["Construção do Estaleiro Aliado"] = {
189575,
189576,
},
["Construção do Estaleiro da Horda"] = {
189577,
189579,
},
["Evocar Pilar do Kirin Tor"] = {
189578,
},
["Construção do Núcleo de Tanaan da Horda"] = {
189580,
189581,
},
["Construção do Núcleo de Tanaan da Aliança"] = {
189582,
189583,
},
["Invasão de Tanaan da Aliança"] = {
189584,
189585,
},
["Invasão de Tanaan da Horda"] = {
189586,
189587,
},
["Raide: Intro de Arquimonde"] = {
189588,
189589,
189672,
},
["Raide: Outro de Arquimonde"] = {
189590,
189591,
189790,
},
["Protocolo: Pacificador"] = {
189592,
189593,
},
["Protocolo: Destruição"] = {
189594,
},
["Protocolo: Controle Coletivo"] = {
189595,
189596,
},
["Chamas da Forja"] = {
189601,
246645,
246646,
338157,
358728,
359033,
},
["Entrance -> Antechamber"] = {
189610,
},
["Colisão Celeste"] = {
189613,
},
["BOT - Stat Test 2"] = {
189615,
},
["BUG - effect redorder bug"] = {
189619,
},
["Entrance -> Halls of Blood"] = {
189620,
},
["Leyflame Burner Scene A"] = {
189621,
},
["Leyflame Burner Scene B"] = {
189622,
},
["Leyflame Burner Scene C"] = {
189623,
},
["Queimador de Chama de Meridiano"] = {
189624,
},
["Worgen Transform"] = {
189626,
199240,
199241,
199256,
204638,
249098,
},
["Gorefiend -> Nexus"] = {
189638,
},
["Abraço do Enganador"] = {
189640,
},
["Entrance -> Nexus"] = {
189647,
},
["Empurrado à Arena"] = {
189648,
},
["Nexus -> Mannoroth"] = {
189652,
},
["Force Cast - Kick to Arena"] = {
189653,
},
["Canalizar Hadggar"] = {
189654,
},
["Teleporte: Fortaleza Illidari"] = {
189662,
},
["Semente Mágica"] = {
189664,
},
["Entrance -> Mannoroth"] = {
189665,
},
["Entrance -> Black Gate"] = {
189666,
},
["Chamas Vraikalen"] = {
189667,
},
["Mannoroth -> Black Gate"] = {
189669,
},
["Cela para Contenção"] = {
189670,
},
["Aguardente Courofumo"] = {
189671,
},
["Teleporte de Entrada de Área"] = {
189676,
},
["A Murder of Crows (Visuals)"] = {
189681,
},
["A Murder of Crows (Visual 002)"] = {
189682,
},
["Xavius Event TRACKING"] = {
189685,
},
["Boleadeira de Harpia"] = {
189689,
189700,
},
["Para a Tribo dos Chifre Celeste"] = {
189692,
},
["Smolderhide Thicket: Force Reaction"] = {
189693,
},
["Warrior Skyjump - Start"] = {
189695,
},
["Parede de Arbustos"] = {
189696,
},
["Investida Flamejante Demoníaca"] = {
189698,
},
["Explosão Flamejante"] = {
189699,
},
["Arroto Ignóbil"] = {
189707,
197735,
323501,
323503,
340594,
340596,
},
["Punição Espectral"] = {
189708,
189709,
},
["Força da Alcateia"] = {
189715,
},
["Cancel/Complete Scene - Magnar Intro"] = {
189718,
},
["Magnar Intro Scene"] = {
189721,
},
["Tempestade Espectral"] = {
189725,
189726,
},
["Demon Hunter Tank"] = {
189728,
},
["Imp Companion Test"] = {
189731,
},
["The Call of Icecrown - Abandon"] = {
189732,
189733,
192442,
},
["Virando"] = {
189734,
204510,
},
["Vigfus Reveal Scene"] = {
189740,
},
["Cancel/Complete Scene - Vigfus"] = {
189741,
},
["Bênção da Árvore do Mundo"] = {
189744,
},
["Recomposição Natural"] = {
189749,
260386,
260387,
270581,
},
["Absorver Totens"] = {
189751,
},
["Armadura dos Antigos"] = {
189754,
},
["Infusão da Natureza"] = {
189757,
242199,
},
["Essência de Nordrassil"] = {
189760,
},
["Rugido de Ysera"] = {
189763,
},
["Meeting With the Queen: Play Scene"] = {
189767,
},
["Sementes da Árvore do Mundo"] = {
189768,
},
["Conhecimento dos Antigos"] = {
189772,
},
["Correntes Vis Potencializadas"] = {
189775,
189776,
189777,
189778,
},
["Buraco Negro Potencializado"] = {
189779,
189780,
},
["Singularidade Potencializada"] = {
189781,
},
["Fragmento Vil"] = {
189783,
},
["Akkelion Defeated Tracker [DO NOT TRANSLATE]"] = {
189784,
},
["Summon Drake to Fight"] = {
189785,
},
["Essência da Natureza"] = {
189787,
189800,
},
["Omnus Defeated Tracker [DO NOT TRANSLATE]"] = {
189789,
},
["Surto Terreno"] = {
189797,
217027,
217029,
217031,
355508,
},
["Trilha de Chamas"] = {
189799,
227778,
388729,
388733,
393833,
393838,
},
["Pulo do Alto"] = {
189802,
},
["Bênção de Malorne"] = {
189803,
213178,
},
["Arremesso de Vela"] = {
189805,
},
["Ciclo Elétrico do Caos"] = {
189806,
},
["Você Pegou Vela"] = {
189807,
},
["Hidden Mythic Copydamage [DO NOT TRANSLATE]"] = {
189808,
},
["Marca de Mal'ganis"] = {
189812,
},
["Invasão"] = {
189818,
277614,
279483,
280771,
280774,
291261,
291262,
291629,
295055,
295057,
},
["Mal'Ganis Credit"] = {
189819,
},
["Visão da Legião"] = {
189822,
},
["Concede 1 Ponto de Invasão"] = {
189824,
},
["Fardo do Necromante"] = {
189829,
},
["Bombeiro"] = {
189830,
},
["Summon Screeching Felbat"] = {
189831,
},
["Convocação Estridente"] = {
189835,
},
["Screeching Felbat Despawn Ping"] = {
189836,
},
["Teleporte para o Estaleiro"] = {
189838,
189842,
189843,
},
["Diálogo de Elothir"] = {
189839,
189840,
189841,
},
["Ritual da Morte"] = {
189844,
},
["Drogbar Weights - Bicep Curl"] = {
189845,
},
["Targeting Exclusion Aura"] = {
189846,
},
["Kill Credit: Demon Detainment"] = {
189847,
191833,
191987,
},
["Selecionar Aliado"] = {
189848,
},
["Drogbar Weights - Walking Bicep Curls"] = {
189850,
},
["Demon Detainment: Finished"] = {
189851,
},
["Flechado"] = {
189852,
190076,
},
["Mente Tranquila"] = {
189857,
194850,
403521,
},
["Start Socrethar Ejection Convo [DO NOT TRANSLATE]"] = {
189861,
},
["Mochila de Bombeiro da Empreendimentos S.A."] = {
189863,
},
["EFF Area Trigger Dummy Timer Aura A"] = {
189864,
},
["Hidrobomba"] = {
189865,
257880,
374332,
374342,
378943,
378949,
},
["Vignette (Rally the Wilds) Buff Received"] = {
189866,
},
["Colocando a carne no lugar"] = {
189867,
},
["A carne foi comida"] = {
189868,
},
["Poder do Arquidruida"] = {
189870,
213121,
392302,
},
["Construct Detonation [DO NOT TRANSLATE]"] = {
189871,
},
["Lembrança da Árvore Mãe"] = {
189877,
339064,
},
["Clear All Auras"] = {
189878,
},
["Yrel VO Delay"] = {
189879,
},
["Estrela do Caos"] = {
189894,
1253759,
1253761,
1253763,
1254000,
},
["Estrela do Caos - Fixar"] = {
189895,
},
["Detonação Caótica"] = {
189896,
1282899,
},
["Summon Deucus"] = {
189900,
},
["Summon Svena and Scene"] = {
189901,
},
["Summon Khadgar"] = {
189902,
202367,
},
["Evento - Entrar em combate contra Sanguinávido"] = {
189903,
},
["Reverter Lançamento de Encantar"] = {
189905,
190239,
197215,
},
["Halteres Drogbares"] = {
189910,
411554,
},
["Envenenado e Vulnerável"] = {
189911,
},
["Carregar Pesos"] = {
189912,
189915,
191382,
},
["Talho do Pesadelo"] = {
189913,
},
["Prisão do Pesadelo"] = {
189914,
},
["Ritual de Vinculação Anímica"] = {
189919,
189927,
},
["Retalhador de Rocha"] = {
189920,
189929,
189983,
189988,
189989,
},
["Jeremy's Test Client Scene"] = {
189922,
},
["Toque Druídico"] = {
189923,
189924,
195823,
195893,
195896,
195899,
203206,
},
["Ameaça Aumentada"] = {
189926,
},
["Evocações do Ritualista"] = {
189930,
},
["Gaze of the Sufferer: Averted"] = {
189932,
},
["Olhar do Sofredor"] = {
189933,
189934,
},
["Gaze of the Sufferer: Heartbeat Ping"] = {
189935,
},
["Souleater's Bond: Severed"] = {
189936,
},
["Vínculo da Devoralmas"] = {
189937,
189938,
},
["Abraço do Tecetrevas"] = {
189939,
189942,
},
["Darkweaver's Embrace: Heartbeat Ping"] = {
189940,
},
["Darkweaver's Embrace: Released"] = {
189941,
},
["Kill Credit: Coven Bloodscreamer"] = {
189948,
},
["Standing Beside Train [INTERNAL ONLY]"] = {
189954,
},
["Summon Vengeful Harpy"] = {
189955,
},
["Fel Flame Impact"] = {
189956,
},
["Fel Meteor Explosion"] = {
189959,
189961,
},
["Pedido Urgente: Estaleiro"] = {
189962,
191353,
191358,
191359,
191360,
191361,
191362,
191363,
191364,
191365,
191366,
191367,
191368,
191373,
},
["Ritualist FX Bunny Ping"] = {
189965,
},
["Nightmare Torment Dungeon LEVEL 1 PH"] = {
189968,
},
["Remove Nightmare Torment Dungeon LEVEL 1 PH"] = {
189969,
},
["Nightmare Torment Dungeon LEVEL 2 PH"] = {
189970,
},
["Remove Nightmare Torment Dungeon LEVEL 2 PH"] = {
189971,
},
["Nightmare Torment Dungeon LEVEL 3 PH"] = {
189972,
},
["Remove Nightmare Torment Dungeon LEVEL 3 PH"] = {
189974,
},
["Ritualist Target Ping"] = {
189976,
},
["7.0 Val'sharah - TEST - twh SELF"] = {
189985,
},
["Evocar Xavius"] = {
189993,
190934,
193120,
},
["Summon Scene"] = {
189997,
207598,
207657,
},
["Espreitador Vil Illidari"] = {
189998,
},
["Guardião do Bosque"] = {
189999,
218722,
218723,
218724,
},
["Criar carregamento - Estaleiro - Destróier - Tutorial"] = {
190000,
190001,
},
["AOE Dummy"] = {
190005,
},
["Estouro Rochoso"] = {
190008,
},
["Vulto Sorvedor"] = {
190017,
},
["Perseguição Sombria"] = {
190018,
1267121,
1267122,
1267124,
},
["Petiska"] = {
190020,
},
["Definir Vida 1 com Animação de Morte"] = {
190023,
},
["Nightmare Torment Dungeon LEVEL 4 PH"] = {
190031,
},
["Remove Nightmare Torment Dungeon LEVEL 4 PH"] = {
190032,
},
["Evocar Brilhapata"] = {
190035,
},
["Evocar Murkidan"] = {
190036,
},
["Golpe Sangrevil"] = {
190043,
},
["Corrupção Sangrevil"] = {
190044,
190045,
},
["Cosmetic Trash Fel Beam [DO NOT TRANSLATE]"] = {
190046,
},
["Cosmetic Trash Void Beam [DO NOT TRANSLATE]"] = {
190047,
},
["Vale POI Event TRACKING"] = {
190055,
},
["EFF Area Trigger Dummy Timer Aura B"] = {
190056,
},
["Armas Imbuídas em Lava"] = {
190057,
190058,
},
["Atingido por Sylvana"] = {
190059,
190061,
},
["Raiva Induzida"] = {
190060,
},
["Erupção do Pesadelo"] = {
190063,
190066,
200686,
},
["Fel Fire Elemental Boss Spawn"] = {
190065,
},
["Energia Vil Transbordante"] = {
190068,
190070,
190071,
190077,
},
["Evoca um Ciclone Chifre Celeste"] = {
190069,
},
["Enfeitiçar"] = {
190074,
197905,
211470,
264127,
264204,
},
["Limpeza do Zéfiro"] = {
190075,
},
["Cena de Fechamento do Zéfiro"] = {
190079,
},
["Vínculo Incompleto"] = {
190087,
190466,
326503,
326534,
326557,
326561,
326564,
},
["Summon Death Gate"] = {
190089,
},
["Special - Frost Death Knight Quest Launch"] = {
190092,
},
["6.2 Mythic Dungeon - Slag Mines - Bonus Roll - Boss 01"] = {
190093,
},
["6.2 Mythic Dungeon - Slag Mines - Bonus Roll - Boss 02"] = {
190095,
},
["6.2 Mythic Dungeon - Slag Mines - Bonus Roll - Boss 03"] = {
190096,
},
["6.2 Mythic Dungeon - Slag Mines - Bonus Roll - Boss 04"] = {
190097,
},
["6.2 Mythic Dungeon - Skyreach - Bonus Roll - Boss 01"] = {
190098,
},
["6.2 Mythic Dungeon - Skyreach - Bonus Roll - Boss 02"] = {
190099,
},
["6.2 Mythic Dungeon - Skyreach - Bonus Roll - Boss 03"] = {
190100,
},
["6.2 Mythic Dungeon - Skyreach - Bonus Roll - Boss 04"] = {
190101,
},
["6.2 Mythic Dungeon - Grimrail - Bonus Roll - Boss 01"] = {
190102,
},
["6.2 Mythic Dungeon - Grimrail - Bonus Roll - Boss 02"] = {
190103,
},
["6.2 Mythic Dungeon - Grimrail - Bonus Roll - Boss 03"] = {
190104,
},
["6.2 Mythic Dungeon - Burial Grounds - Bonus Roll - Boss 01"] = {
190105,
},
["6.2 Mythic Dungeon - Burial Grounds - Bonus Roll - Boss 02"] = {
190106,
},
["6.2 Mythic Dungeon - Burial Grounds - Bonus Roll - Boss 03"] = {
190107,
},
["6.2 Mythic Dungeon - Burial Grounds - Bonus Roll - Boss 04"] = {
190108,
},
["6.2 Mythic Dungeon - Auchindoun - Bonus Roll - Boss 01"] = {
190109,
},
["6.2 Mythic Dungeon - Auchindoun - Bonus Roll - Boss 02"] = {
190111,
},
["6.2 Mythic Dungeon - Auchindoun - Bonus Roll - Boss 03"] = {
190112,
},
["6.2 Mythic Dungeon - Auchindoun - Bonus Roll - Boss 04"] = {
190113,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll - Boss 01"] = {
190114,
},
["Bradensbrook - Thorntons Conversation"] = {
190116,
},
["Permitir feitiços da fase 2"] = {
190117,
},
["Permitir feitiços da fase 3"] = {
190118,
},
["Ataque do Deimoguarda"] = {
190121,
},
["Flecha Envenenada"] = {
190122,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll - Boss 02"] = {
190123,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll - Boss 03"] = {
190124,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll - Boss 04"] = {
190125,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll - Boss 05"] = {
190126,
},
["6.2 Mythic Dungeon - Iron Docks - Bonus Roll - Boss 01"] = {
190127,
},
["6.2 Mythic Dungeon - Iron Docks - Bonus Roll - Boss 02"] = {
190128,
},
["6.2 Mythic Dungeon - Iron Docks - Bonus Roll - Boss 03"] = {
190129,
},
["6.2 Mythic Dungeon - Iron Docks - Bonus Roll - Boss 04"] = {
190130,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll - Boss 01"] = {
190131,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll - Boss 02"] = {
190134,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll - Boss 03"] = {
190135,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll - Boss 04"] = {
190136,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll - Boss 05"] = {
190137,
},
["6.2 Mythic Dungeon - Slag Mines - Bonus Roll Prompt - Boss 01"] = {
190138,
},
["6.2 Mythic Dungeon - Slag Mines - Bonus Roll Prompt - Boss 02"] = {
190139,
},
["6.2 Mythic Dungeon - Slag Mines - Bonus Roll Prompt - Boss 03"] = {
190140,
},
["6.2 Mythic Dungeon - Slag Mines - Bonus Roll Prompt - Boss 04"] = {
190141,
},
["6.2 Mythic Dungeon - Skyreach - Bonus Roll Prompt - Boss 01"] = {
190142,
},
["6.2 Mythic Dungeon - Skyreach - Bonus Roll Prompt - Boss 02"] = {
190143,
},
["6.2 Mythic Dungeon - Skyreach - Bonus Roll Prompt - Boss 03"] = {
190144,
},
["6.2 Mythic Dungeon - Skyreach - Bonus Roll Prompt - Boss 04"] = {
190146,
},
["6.2 Mythic Dungeon - Grimrail - Bonus Roll Prompt - Boss 01"] = {
190147,
},
["6.2 Mythic Dungeon - Grimrail - Bonus Roll Prompt - Boss 02"] = {
190148,
},
["6.2 Mythic Dungeon - Grimrail - Bonus Roll Prompt - Boss 03"] = {
190149,
},
["6.2 Mythic Dungeon - Burial Grounds - Bonus Roll Prompt - Boss 01"] = {
190150,
},
["6.2 Mythic Dungeon - Burial Grounds - Bonus Roll Prompt - Boss 02"] = {
190151,
},
["6.2 Mythic Dungeon - Burial Grounds - Bonus Roll Prompt - Boss 03"] = {
190152,
},
["6.2 Mythic Dungeon - Burial Grounds - Bonus Roll Prompt - Boss 04"] = {
190153,
},
["6.2 Mythic Dungeon - Auchindoun - Bonus Roll Prompt - Boss 01"] = {
190154,
},
["6.2 Mythic Dungeon - Auchindoun - Bonus Roll Prompt - Boss 02"] = {
190155,
},
["6.2 Mythic Dungeon - Auchindoun - Bonus Roll Prompt - Boss 03"] = {
190156,
},
["6.2 Mythic Dungeon - Auchindoun - Bonus Roll Prompt - Boss 04"] = {
190157,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll Prompt - Boss 01"] = {
190158,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll Prompt - Boss 02"] = {
190159,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll Prompt - Boss 03"] = {
190160,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll Prompt - Boss 04"] = {
190162,
},
["6.2 Mythic Dungeon - Everbloom - Bonus Roll Prompt - Boss 05"] = {
190163,
},
["6.2 Mythic Dungeon - Iron Docks - Bonus Roll Prompt - Boss 01"] = {
190164,
},
["6.2 Mythic Dungeon - Iron Docks - Bonus Roll Prompt - Boss 02"] = {
190165,
},
["6.2 Mythic Dungeon - Iron Docks - Bonus Roll Prompt - Boss 03"] = {
190166,
},
["6.2 Mythic Dungeon - Iron Docks - Bonus Roll Prompt - Boss 04"] = {
190167,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll Prompt - Boss 01"] = {
190168,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll Prompt - Boss 02"] = {
190170,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll Prompt - Boss 03"] = {
190171,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll Prompt - Boss 04"] = {
190172,
},
["6.2 Mythic Dungeon - Blackrock Spire - Bonus Roll Prompt - Boss 05"] = {
190173,
},
["Havi se Transforma para Odyn"] = {
190176,
},
["Transform Trigger"] = {
190178,
},
["Kill Credit: Burn the Candle at Both Ends"] = {
190179,
},
["Adquirir Mapa do Tesouro: Selva de Tanaan"] = {
190180,
},
["Seiva Mágica"] = {
190182,
},
["Ritualist Fel Orb Bunny Ping"] = {
190183,
},
["Prep de Teleporte para o Portão da Morte"] = {
190184,
},
["Legion Scaling Aura"] = {
190188,
},
["Summon Reward Chest"] = {
190189,
195706,
},
["Chave de Boca Pesada"] = {
190190,
},
["Cosmetic - Fel Missiles"] = {
190191,
},
["Escudo de Repulsão Gnômico"] = {
190192,
},
["Sopro do Pesadelo"] = {
190193,
190197,
190206,
192754,
197049,
197056,
197503,
204667,
208291,
208292,
215821,
218824,
315440,
412888,
},
["Reviravolta Vil"] = {
190194,
},
["Canalizar Totem"] = {
190199,
},
["Prender Sabre"] = {
190200,
},
["Transformar: Fúria de Cristal"] = {
190208,
},
["Nightmare Totem Aura"] = {
190209,
},
["Fazer Amizade com a Tartaruga"] = {
190210,
},
["Corrupted Moonclaw Aura"] = {
190211,
},
["Genérico - Ataque Desarmado - Morte Instantânea Corpo a Corpo"] = {
190213,
},
["Gryphon Rider Dummy Aura"] = {
190215,
190219,
},
["Ping Gryphon Rider"] = {
190216,
190217,
190221,
190222,
},
["Proteção da Chama da Ruína"] = {
190227,
},
["Convocar Bombardeio!"] = {
190228,
},
["Retirada Vingativa"] = {
190229,
195327,
198793,
198795,
198813,
200899,
218205,
232709,
290291,
290292,
344866,
1227875,
1227882,
1227892,
},
["Alçar Voo"] = {
190236,
196617,
},
["Projéteis Explosivos"] = {
190240,
190242,
190243,
190249,
},
["6.2 Shipyard - Replace Destroyer Blueprint"] = {
190241,
},
["[UNUSED]"] = {
190245,
192343,
192382,
192554,
192555,
196678,
282847,
},
["6.2 Shipyard - Replace Blast Furnace Blueprint"] = {
190247,
},
["Ataque de Cabeça"] = {
190250,
190254,
196618,
196655,
324407,
324408,
},
["Rescue Townie Dummy Ping Self"] = {
190260,
},
["Coração do Dragão da Tempestade"] = {
190276,
},
["Efeito de Raio do Coração do Dragão da Tempestade"] = {
190285,
},
["Resgatar Filhote"] = {
190286,
},
["Summon Rescued Hatchling"] = {
190288,
192608,
},
["Rescued Hatchling Leave Periodic"] = {
190290,
},
["Test Charge"] = {
190293,
},
["Summon Stalker"] = {
190294,
272939,
},
["Salto Cortante"] = {
190297,
190298,
194881,
207876,
1251569,
},
["Guardião Saúda"] = {
190299,
190318,
},
["Saltitar"] = {
190302,
190304,
},
["Brilhapata"] = {
190303,
},
["Canal de Combate de Fase Mítica"] = {
190310,
},
["Shalis Caçassombra"] = {
190311,
},
["Ascensão Etérea"] = {
190313,
190314,
190327,
},
["Disparo de Sombra Ardente"] = {
190315,
278027,
284051,
330062,
330063,
331254,
331416,
},
["Knockback [Do Not Translate]"] = {
190322,
},
["Manda o Jogador Arrancar meu Coração"] = {
190328,
},
["Especial de Helbrim"] = {
190337,
},
["Portal para Tanaan"] = {
190343,
},
["Estandarte Argênteo"] = {
190349,
},
["Flechas Embebidas em Peste"] = {
190351,
190353,
190354,
190364,
208027,
208050,
208054,
208055,
289718,
289720,
289721,
289722,
304523,
},
["Dummy to Elothir Bunny"] = {
190352,
},
["Trompa de Guerra Argêntea"] = {
190359,
190360,
},
["Nightmare Corruption Spreading Melee ability [PH]"] = {
190361,
},
["Nightmare Corruption Spreading Ranged ability [PH]"] = {
190363,
},
["Subbed in Melee ability [PH]"] = {
190365,
},
["Subbed in Ranged ability [PH]"] = {
190366,
},
["Gatilho Amor Ajudante-Montaria Genérico"] = {
190368,
},
["Evocar Jale"] = {
190369,
190370,
},
["Feitiço de Teste do 11º Aniversário"] = {
190378,
},
["Trituração em Massa de Erválgida"] = {
190381,
},
["Trituração em Massa de Ervígnea"] = {
190382,
},
["Trituração em Massa de Papa-mosca de Gorgrond"] = {
190383,
},
["Trituração em Massa de Florestrela"] = {
190384,
},
["Trituração em Massa de Ponta-de-seta de Nagrand"] = {
190385,
},
["Trituração em Massa de Orquídea de Talador"] = {
190386,
},
["Evocador -> Mannoroth"] = {
190393,
},
["Sombra Concentrada"] = {
190398,
},
["Toque da Legião"] = {
190400,
},
["P4 Transform"] = {
190401,
},
["Gritos de Insanidade"] = {
190406,
190407,
},
["Chakram in Flight - Right"] = {
190409,
},
["Glaive Giratória"] = {
190410,
203482,
203639,
290066,
290067,
314491,
},
["Chakram in Flight - Left"] = {
190412,
},
["Regeneração Anímica"] = {
190413,
},
["Conduto da Alma"] = {
190418,
190423,
190424,
},
["Spawn Set Health 1 and State Dead"] = {
190425,
},
["Chakram Arrived - Main Hand"] = {
190431,
},
["Chakram Arrived - Off Hand"] = {
190432,
},
["Bebedeira de Ambrosia"] = {
190434,
},
["Arremesso de Bicho"] = {
190436,
},
["Area Trigger"] = {
190437,
190438,
197825,
212757,
233540,
250444,
256048,
287902,
287903,
287904,
287905,
287906,
287907,
287908,
287909,
287910,
287911,
287912,
287913,
326959,
327954,
414860,
422349,
},
["Sifão de Relíquia"] = {
190442,
},
["Blindagem de Chakram"] = {
190443,
},
["Liberar Mana"] = {
190450,
226019,
226057,
226077,
},
["Ignorar Dor"] = {
190456,
316778,
1277297,
},
["Orientação dos Correventos"] = {
190457,
378905,
424571,
},
["A Porta dos Fundos"] = {
190465,
},
["Disparo Anunciado"] = {
190467,
324984,
352501,
352865,
1231995,
},
["Occulus"] = {
190476,
},
["Fragmento Flutuante"] = {
190483,
},
["Soul 01"] = {
190484,
},
["Mumuzinho"] = {
190491,
191226,
},
["Fulminação"] = {
190493,
193777,
260111,
},
["Work"] = {
190496,
},
["Soul 02"] = {
190500,
},
["Soul 03"] = {
190501,
},
["Nether Portal FX"] = {
190502,
},
["Carapaça Curativa"] = {
190503,
203924,
},
["Corrupção Fervente"] = {
190506,
190508,
190510,
190511,
190512,
190513,
190518,
190519,
190521,
190524,
190525,
190530,
190589,
190590,
223490,
224114,
224115,
224116,
316036,
316056,
316062,
},
["Potencialização da Lava do Totem da Tormenta"] = {
190507,
},
["Lei da Selva"] = {
190514,
190515,
264735,
281195,
400926,
},
["Evocar Portal Etéreo"] = {
190517,
},
["Devoralmas"] = {
190531,
214904,
},
["Poção de Pústulas Borbulhantes"] = {
190532,
},
["Ashran Dominance Weekly"] = {
190538,
190539,
},
["Ashran Dominance Repeatable"] = {
190540,
190541,
},
["Summon Baby"] = {
190545,
},
["Dragon Hologram Visual"] = {
190546,
},
["Colhendo Ovos"] = {
190547,
},
["Colhendo Pedaços de Murloc"] = {
190548,
},
["Rulers Hologram Visual"] = {
190549,
},
["Bile"] = {
190551,
190552,
316258,
316259,
},
["Colhendo Bolsas de Aranha"] = {
190554,
},
["Holograma do Jogador"] = {
190556,
},
["Evocar Controlador do Rei"] = {
190557,
},
["Cosmetic - Fel Beam"] = {
190558,
236739,
},
["Jarro de Aranhas"] = {
190559,
239943,
},
["Evocar Rei Guerreiro"] = {
190560,
},
["Evocar Rei Místico"] = {
190561,
},
["Evocar Rei Cavalgante de Dragão"] = {
190562,
},
["Evocar Rainha Dama Escudeira"] = {
190563,
},
["Kings Move Trigger"] = {
190564,
},
["Kings Point Trigger"] = {
190565,
},
["Kings Despawn Trigger"] = {
190566,
},
["Desmoralizado"] = {
190570,
228466,
1217530,
1264094,
1264795,
},
["Pallas"] = {
190583,
},
["Dáusia Bemboa"] = {
190584,
},
["Sacerdote Solar Vayx"] = {
190585,
},
["Magnar Set All"] = {
190588,
},
["Redenção de Ysera"] = {
190595,
},
["Evocar Fera do Pesadelo"] = {
190597,
},
["Engulfed Felstalker Cosmetics"] = {
190600,
},
["Extrato Vil Experimental"] = {
190603,
},
["Orbe de Brasavil"] = {
190604,
190620,
239320,
239323,
239326,
},
["Construir Poço de Petróleo"] = {
190606,
},
["Fel Orb Cosmetics"] = {
190609,
},
["Assault on Mardum: Legion Portal Explosion"] = {
190610,
},
["Teia Vilinfusa"] = {
190611,
190612,
190613,
192573,
},
["Veneno Vil Corrosivo"] = {
190616,
},
["Exuberância Corrompida"] = {
190617,
190624,
192562,
192702,
},
["Poder Temporal"] = {
190623,
},
["Cura de Vínculo Anímico"] = {
190625,
},
["Criando Feixe"] = {
190626,
},
["Dáusia Faiscala"] = {
190631,
},
["Abre-trilhas"] = {
190632,
199921,
231390,
261678,
441347,
441348,
441352,
441355,
441357,
444849,
},
["Ensinamentos dos Saberon: Abre-trilhas"] = {
190633,
},
["Estandarte dos Caçadores de Cabeças de Vol'jin"] = {
190634,
},
["Estandarte da Mão do Profeta"] = {
190639,
},
["Estandarte dos Espreitapresa"] = {
190640,
},
["Estandarte da Ordem dos Despertos"] = {
190641,
},
["Armas Melhoradas pela Tempestade"] = {
190648,
},
["Armas Melhoradas com Fogo"] = {
190649,
},
["Marca do Lich Rei"] = {
190652,
191295,
},
["Vestes Cerimoniais de Karabor"] = {
190653,
190657,
},
["Equipamento de Batalha do Bruto do Lobo do Gelo"] = {
190655,
190660,
},
["Drogbar \"Fishing\" Throw"] = {
190671,
196121,
},
["Drogbar \"Fishing\" Smash"] = {
190672,
},
["Alma Devorada"] = {
190674,
254341,
254347,
},
["Drogbar \"Fishing\" Mouth Fling"] = {
190675,
196123,
},
["Tomo Kaldorei"] = {
190677,
},
["Flamáquila Flamejante"] = {
190681,
},
["Filhote Selvagem"] = {
190682,
},
["Canalização do Rei Místico"] = {
190685,
},
["Evocar Fonte do Caos"] = {
190686,
190726,
},
["Javiltusco Eriçado"] = {
190690,
},
["Vórtice de Alma"] = {
190693,
204462,
204465,
204493,
204499,
206757,
206765,
206883,
206884,
206885,
208581,
295857,
},
["BOT - Stats - Enchants"] = {
190695,
},
["Queda Vil"] = {
190697,
190700,
190702,
200538,
200541,
200552,
200559,
234718,
251999,
252000,
},
["Fonte do Caos"] = {
190698,
190703,
190706,
190721,
273780,
277591,
},
["Evocar Controlador de Dragões"] = {
190707,
},
["Evocar Dragão"] = {
190708,
369717,
395564,
395572,
396409,
396479,
398102,
398103,
398104,
398105,
398109,
400540,
},
["Galinha Encantada"] = {
190710,
},
["Fúria Aprimorada"] = {
190712,
},
["Dragons Powered Visual"] = {
190715,
},
["Evocar Tauren Totem de Sangue"] = {
190716,
},
["Trenó Instável"] = {
190720,
},
["Evocar Baine Casco Sangrento"] = {
190729,
326294,
326295,
},
["Evocar Andarilho Espiritual Chifre de Ébano"] = {
190730,
191562,
},
["Mayla está Perto"] = {
190731,
191564,
},
["Maestria: Sábio"] = {
190740,
},
["Eye On the Prize: Inquisitor Baleful Dies 01"] = {
190742,
},
["Kings Powered Visual"] = {
190745,
},
["Dragon Roar Trigger"] = {
190749,
},
["Dragon Breath Trigger"] = {
190750,
},
["Livre Vontade"] = {
190751,
},
["Óleo para Armas Antivil"] = {
190755,
},
["Check for Players Aura - 30 Yards"] = {
190756,
},
["BOT - Poção Universal - 6.x"] = {
190757,
},
["Storm Visual"] = {
190758,
},
["Energizar Runa da Morte"] = {
190759,
192559,
},
["Visual de Aparecimento de Zeradar"] = {
190760,
},
["Concentração de Zeradar"] = {
190761,
},
["Zeradar"] = {
190762,
},
["Watchers Powered Visual"] = {
190763,
},
["Onda de Choque Psiônica"] = {
190764,
},
["Murkidan Passivo"] = {
190766,
190767,
},
["Voando"] = {
190771,
235892,
251698,
251942,
298219,
309444,
309467,
315352,
315411,
333872,
355544,
356465,
455561,
455566,
455570,
455575,
455581,
455603,
455605,
455607,
},
["Holograma Ativado"] = {
190773,
},
["Obtendo Unguento"] = {
190775,
},
["Contingência de Socrethar"] = {
190776,
},
["Ashbringer Credit"] = {
190777,
},
["Tempestade Incontida"] = {
190782,
190783,
471382,
471394,
},
["Corcel Divino"] = {
190784,
220509,
221883,
221885,
221886,
221887,
254471,
254472,
254473,
254474,
276111,
276112,
294133,
317911,
348489,
353094,
363608,
433693,
453804,
1253723,
1253874,
1253881,
1272854,
1289616,
1289617,
},
["Ovos Vis e Presunto"] = {
190788,
190829,
190834,
},
["Cancel Blackout"] = {
190790,
},
["Vídeo Lendário do 6.1"] = {
190791,
190792,
},
["Enter the Illidari: Coilskar - Play Scene"] = {
190793,
},
["The Blades of the Fallen Prince Scene End"] = {
190794,
},
["Apanhador de Cadáver"] = {
190805,
1264787,
1275454,
},
["Fixar Estrela do Caos"] = {
190806,
190807,
190808,
},
["Buscar Presa"] = {
190809,
190810,
190811,
299843,
},
["Visual do Portal"] = {
190813,
235390,
},
["Visual da Runa"] = {
190814,
},
["Impacto de Carniça"] = {
190816,
},
["Armadilha do Éter"] = {
190820,
},
["Trevas Perversas"] = {
190821,
},
["Fantasia de Gnoll"] = {
190826,
},
["Tormentária Inflável"] = {
190831,
},
["Fantasia Soberba de VanCleef"] = {
190837,
},
["3% Credit"] = {
190839,
},
["2% Credit"] = {
190840,
193190,
},
["Enter the Illidari: Shivarra - Play Scene"] = {
190851,
},
["Legado dos Correventos"] = {
190852,
190854,
406425,
406449,
},
["Encontre-se com Wrathion"] = {
190864,
},
["Palavra do Acerto Crítico"] = {
190866,
190992,
191009,
},
["Palavra da Aceleração"] = {
190867,
190993,
191010,
},
["Palavra da Maestria"] = {
190868,
190994,
191011,
},
["Palavra da Versatilidade"] = {
190869,
190995,
191012,
211546,
},
["Vinculação do Acerto Crítico"] = {
190870,
190996,
191013,
},
["Vinculação da Aceleração"] = {
190871,
190997,
191014,
},
["Vinculação da Maestria"] = {
190872,
190998,
191015,
},
["Vinculação da Versatilidade"] = {
190873,
190999,
191016,
},
["Palavra da Força"] = {
190874,
191000,
191017,
},
["Palavra da Agilidade"] = {
190875,
191001,
191018,
},
["Palavra do Intelecto"] = {
190876,
191002,
191019,
},
["Vinculação da Força"] = {
190877,
191003,
191020,
},
["Vinculação da Agilidade"] = {
190878,
191004,
191021,
},
["Vinculação do Intelecto"] = {
190879,
191005,
191022,
},
["Chain Dummy Beam"] = {
190880,
},
["Kill Credit: Ebyssian"] = {
190885,
},
["Evocar Lorde Maximiliano Tyrosus"] = {
190886,
},
["Marca da Garra"] = {
190888,
190892,
190909,
191006,
191023,
},
["Marca do Exército Distante"] = {
190889,
190893,
191007,
191024,
191380,
},
["Marca do Sátiro Oculto"] = {
190890,
190894,
191008,
191025,
191080,
191259,
},
["Chifre de Helheim"] = {
190895,
190896,
190906,
190911,
190916,
190920,
},
["Disparo de Pesadelo"] = {
190897,
},
["Lâmina de Arremesso"] = {
190898,
191026,
191029,
},
["Evocar Oakin Touro de Ferro"] = {
190902,
190903,
},
["Bênção de Yotnar"] = {
190904,
190905,
},
["Trial of Might Credit"] = {
190908,
},
["Veja Lalla Teceluz se teleportar"] = {
190912,
},
["Forma Fantasmagórica"] = {
190917,
},
["Vrykul Spirit Spawn Cosmetics"] = {
190918,
},
["Orbes Guardiões"] = {
190919,
190921,
190940,
190942,
},
["Red Shadowy Aura"] = {
190924,
},
["Summon Spider Pet"] = {
190926,
},
["Morte do Defensor Titânico"] = {
190930,
},
["Segurar a Cabeça de Yotnar"] = {
190939,
},
["Arremessar a Cabeça de Yotnar"] = {
190941,
},
["Rastreador de Cena"] = {
190944,
190964,
},
["Create Area Trigger - XP"] = {
190946,
},
["Evocar Deus-Rei"] = {
190947,
},
["Portal do Deus-Rei"] = {
190948,
},
["Dádiva do Coletor"] = {
190949,
190954,
},
["Dádiva do Caça-Gemas"] = {
190950,
190955,
},
["Dádiva do Ceifeiro"] = {
190951,
190956,
},
["Dádiva do Açougueiro"] = {
190952,
190957,
},
["Create Area Trigger - Rep"] = {
190961,
},
["Create Area Trigger - Artifact XP"] = {
190962,
},
["Create Area Trigger - Trade Mats"] = {
190963,
},
["Teleporte da Caverna da Provação para a Caverna Pequena"] = {
190967,
190983,
196790,
},
["Cerveja Misteriosa"] = {
190968,
},
["Cerveja Misteriosa Removida"] = {
190969,
},
["Herborismo Ágil"] = {
190970,
255034,
},
["Mineração Ágil"] = {
190971,
255037,
},
["Foice das Almas"] = {
190972,
190975,
205350,
},
["Esfolamento Ágil"] = {
190973,
255038,
},
["Sondagem Ágil"] = {
190974,
255039,
},
["Viljavardo Mortusco"] = {
190977,
},
["Toque Drogbar"] = {
190980,
},
["Herborismo da Legião"] = {
190988,
},
["Mineração da Legião"] = {
190989,
},
["Esfolamento da Legião"] = {
190990,
},
["Sondagem da Legião"] = {
190991,
},
["Ativar Noturnália"] = {
191036,
191301,
},
["Ativar Véu de Inverno"] = {
191040,
},
["Desativar Feriados"] = {
191041,
},
["Flecha de Vento"] = {
191043,
},
["Controlador de Poder Lunar"] = {
191046,
},
["test spell for patt"] = {
191047,
},
["Chamado do Caçador"] = {
191048,
191070,
191323,
210642,
301722,
},
["Corrida a Nado"] = {
191049,
},
["Estátua Adormecida"] = {
191054,
191821,
},
["Agrilhoado"] = {
191057,
229157,
230347,
264049,
291602,
291855,
319753,
327674,
335612,
335633,
344210,
430643,
},
["Call of the Hunter Periodic"] = {
191060,
},
["Saraivada de Flechas Eólicas"] = {
191061,
},
["Shadowy Ghost Cosmetic Spell Blue"] = {
191065,
},
["Rufador Tauren"] = {
191069,
},
["Caldeirão Encantado"] = {
191071,
191074,
},
["Tocha Encantada"] = {
191072,
191075,
},
["Caneta Encantada"] = {
191073,
191076,
},
["Choque do Meridiano"] = {
191077,
222924,
},
["Braseiro de Luz Meridiana"] = {
191078,
223297,
},
["Apresentar Armas"] = {
191084,
191090,
},
["INTERNAL BOT - 10 Minute Drain"] = {
191085,
},
["Pingando."] = {
191087,
},
["Banir para o Geodomo"] = {
191088,
},
["Give Me Sight Beyond Sight: Clear Spectral Sight Cooldown"] = {
191092,
},
["Give Me Sight Beyond Sight: Cancel Periodic Trigger Aura"] = {
191096,
},
["Whirlwind"] = {
191098,
250392,
250395,
},
["Colossus Smash"] = {
191100,
240184,
},
["Arremesso em Rajadas"] = {
191102,
},
["Eco dos Titãs"] = {
191103,
},
["Tirana Velhari de Véu de Inverno"] = {
191105,
},
["Eco de Helheim"] = {
191106,
},
["O Aniquilador Feliz"] = {
191107,
},
["Eco da Tempestade"] = {
191108,
},
["Evocar Navarrogg"] = {
191109,
191110,
192536,
192537,
233558,
233559,
},
["Give Me Sight Beyond Sight: Jace Darkweaver Option 1 Gossip"] = {
191126,
},
["Tempestades Rodopiantes"] = {
191127,
191149,
191160,
191162,
210845,
},
["Impositor Ancestral de Véu de Inverno"] = {
191128,
},
["Arauto Ancestral de Véu de Inverno"] = {
191129,
},
["Suserano Ancestral de Véu de Inverno"] = {
191130,
},
["Wolf Pack Attack: Critter Taunt 01"] = {
191133,
},
["Bola de Neve Selvagem"] = {
191135,
},
["Conversa na Tenda dos Espíritos"] = {
191142,
195622,
},
["Generic Magic Invisibility"] = {
191143,
},
["Resgatar Criança"] = {
191145,
},
["Wolf Pack Attack: Critter Taunt 02"] = {
191147,
},
["Evoca Mayla Alta Montanha"] = {
191148,
},
["Oferenda Sacrificial"] = {
191151,
},
["Espírito de Morashu"] = {
191152,
},
["OLD - Teleport Warrior to Suicide Mission"] = {
191154,
},
["Ebonhorn Escort Control"] = {
191155,
191156,
},
["Foco no Jogador"] = {
191157,
191158,
274228,
274229,
},
["Drenar Luz do Orbe"] = {
191159,
191166,
191169,
191171,
},
["Evocar Orbe Vil"] = {
191161,
},
["Dispersão de Bichos"] = {
191163,
196973,
},
["Globo de Neve"] = {
191165,
219624,
219626,
219643,
219644,
219645,
246235,
246236,
253969,
253973,
1216698,
},
["Ebonhorn Escort Clean Up"] = {
191172,
},
["Drogbar Weights - Overhead Press"] = {
191173,
},
["Fel Invisibility"] = {
191174,
191175,
},
["Bombarda Endotérmica"] = {
191176,
},
["Kill Credit: Spoke with Odyn"] = {
191178,
},
["Regras do Torneio Ativas"] = {
191180,
},
["Explosão de Neve"] = {
191181,
},
["Fel Creeper: Descend from Ceiling Web Channel"] = {
191183,
},
["Nova Tempestuosa"] = {
191186,
191187,
382434,
382449,
385120,
390463,
390464,
390465,
},
["Núcleo Flamejante"] = {
191192,
191193,
},
["Fantasia Soberba de Asa da Morte"] = {
191194,
},
["Fantasia de Gárgula"] = {
191204,
191210,
},
["Fantasia de Nerubiano"] = {
191205,
191211,
},
["Fantasia de Entidade"] = {
191206,
191208,
},
["Golpe Amplo Fulgurante"] = {
191207,
233048,
252005,
288368,
},
["Sidra Frisante de Maçã"] = {
191212,
},
["Bola de Neve Amarela"] = {
191214,
},
["Ilusão: Garras do Inverno"] = {
191215,
217452,
},
["Tendo o Coração Arrancado"] = {
191217,
},
["Limpeza da Escolta do Chefe"] = {
191218,
},
["\"Duende Festivo\""] = {
191219,
},
["Owl Statue Visual"] = {
191235,
191287,
191297,
},
["Introdução à Ferraria com Pedra de Meridiano"] = {
191237,
},
["Cosmético - Expressão - Comer Biscoito"] = {
191242,
},
["Ferraria com Pedra de Meridiano para Iniciantes"] = {
191243,
},
["Velocidade das Val'kyren"] = {
191245,
},
["Pegando"] = {
191246,
191273,
208159,
248965,
259057,
260536,
262823,
263723,
265610,
267328,
272615,
277093,
278103,
278104,
284559,
284565,
284682,
284683,
284766,
284767,
285494,
285503,
285600,
286685,
286686,
286751,
286752,
286767,
286768,
290695,
295903,
296433,
298960,
339745,
348492,
348493,
358928,
360720,
361728,
361814,
361821,
361827,
361898,
369947,
374651,
381562,
386739,
386777,
387177,
387435,
387794,
387990,
405056,
405471,
405911,
405947,
417894,
441032,
443468,
451402,
463043,
470702,
1249075,
1253891,
1267204,
1269002,
1282839,
1287241,
},
["Banimento de Asa da Morte"] = {
191254,
194994,
},
["Criar carregamento - Estaleiro - Destróier - Tutorial 2"] = {
191256,
191372,
},
["Limpar Botões de Ação de Valgrin"] = {
191257,
},
["Gerar Diabrete do Pesadelo"] = {
191262,
},
["Cosmético - Bomba Disfarçada"] = {
191277,
},
["Cosmético - Robô de Dinamite"] = {
191280,
},
["Ferro Nitroso"] = {
191282,
},
["Trompa da Bravura"] = {
191284,
228012,
228871,
228874,
},
["Presente Estranho"] = {
191285,
191291,
191298,
191299,
},
["Morteiro Flamejante"] = {
191289,
191290,
},
["Ativar Lutadores Festivos"] = {
191300,
},
["Ativar Hóspedes Hediondos"] = {
191302,
},
["Ativar Cerveja da Bruxa"] = {
191303,
},
["Ativar Rastejantes Sinistros"] = {
191304,
},
["Pacote de Festa Haja Luz"] = {
191305,
},
["Árvores e Presentes"] = {
191306,
},
["Trenós e Arremessadores de Neve"] = {
191307,
},
["Guardas e Cheize"] = {
191308,
},
["Visco e Meias"] = {
191309,
},
["Lacaio de Rabugentus"] = {
191314,
},
["Orders for Your Captains: Play Scene - Ashtongue"] = {
191315,
},
["Trompa de Valhallas"] = {
191318,
191322,
191327,
},
["Receita: Peitoral de Pedra de Meridiano"] = {
191324,
},
["Sopro de Corrupção"] = {
191325,
191326,
199329,
199332,
337741,
339393,
339397,
339398,
1305395,
},
["Hearthstone"] = {
191329,
},
["Receita: Manoplas de Pedra de Meridiano"] = {
191330,
},
["Receita: Ferraduras de Pedra de Meridiano"] = {
191331,
},
["Crédito pela Morte: Fofoca de Equipamento Naval"] = {
191333,
},
["Maestria: Companheiro de Caça"] = {
191334,
},
["Companheiro de Caça"] = {
191335,
191336,
201096,
376280,
},
["Lista de Receitas: Forja Meridional Avançada"] = {
191338,
},
["Matança Veloz"] = {
191339,
191342,
},
["Efeito de Bomba Espiritual"] = {
191340,
},
["Estouro de Energia Arcana"] = {
191343,
},
["Vault Credit"] = {
191346,
},
["Kill Credit: Forged Weapon"] = {
191347,
},
["Receita: Guarda-braços de Pedra de Meridiano"] = {
191348,
},
["Ira Cristalina"] = {
191350,
},
["Estado de Voo do Senhor do Medo"] = {
191351,
},
["Receita: Grevas de Pedra de Meridiano"] = {
191354,
},
["Lamber Feridas"] = {
191379,
235060,
},
["Estilhaços Perfurantes"] = {
191395,
191396,
191417,
191418,
191422,
226291,
226296,
226303,
226304,
226305,
259959,
259960,
370764,
370765,
},
["Astúcia Bestial"] = {
191397,
},
["Play Scene: Gryan Tirion Funeral Speech"] = {
191398,
191399,
},
["Orders for Your Captains: Play Scene - Coilskar"] = {
191400,
},
["Disparo de Ruptura"] = {
191401,
},
["Orders for Your Captains: Play Scene - Shivarra"] = {
191402,
},
["Rumores Vis"] = {
191403,
},
["Verificação de Lançar Bola"] = {
191404,
},
["Convocação Real"] = {
191405,
191467,
},
["Ferocidade Bestial"] = {
191413,
},
["Tenacidade Bestial"] = {
191414,
},
["E Vocês nos Conhecerão pelo Rastro Deixado pelos nossos Mortos"] = {
191415,
},
["Feixe de Tormento"] = {
191416,
},
["Espiral Mortífera"] = {
191419,
334949,
},
["Crepitação Vil"] = {
191423,
},
["Fixando"] = {
192535,
},
["Send Order Formation Celebration Event"] = {
191424,
},
["Filhote de Gorjagris"] = {
191425,
},
["Play Scene: Death Knight - Order Pronouncement Speech"] = {
191426,
},
["Summon Svena"] = {
191431,
},
["Dedo Podre"] = {
191442,
390275,
390276,
},
["Cleanup Clones"] = {
191445,
},
["Bang, Bang Bang!"] = {
191447,
191448,
191468,
},
["Modificador de Escala 95-120%"] = {
191450,
},
["Stop the Bombardment: Legion Devastator Fire"] = {
191454,
},
["Crédito pela Morte: Oronok no Núcleo"] = {
191457,
},
["Quest Credit - Leyweaver Erenyi"] = {
191458,
},
["Forja Meridional Chifre de Ferro"] = {
191462,
},
["Blade Dancer Spawn"] = {
191463,
},
["Runa Vantus: Ursoc"] = {
191464,
192808,
192860,
192891,
208843,
},
["Sobrevoo"] = {
191465,
},
["Reforços Illidari"] = {
191466,
236780,
237196,
238015,
},
["Salto Aéreo até Dalaran"] = {
191473,
191474,
},
["Warrior Skyjump - Impact Visual"] = {
191477,
},
["Libertando o Senhor da Batalha Gaardoun"] = {
191481,
},
["INTERNAL BOT - 5 Minute Drain"] = {
191482,
},
["Pestígero"] = {
191485,
},
["A Cruzada Mais Sombria"] = {
191488,
},
["Flagelar o Infiel"] = {
191492,
191494,
265147,
269357,
},
["Chamar o Trovão"] = {
191493,
260897,
},
["O Chão Treme"] = {
191499,
},
["Crédito pela Morte - Docas Construídas"] = {
191501,
},
["Imbuir em Lava"] = {
191504,
},
["Impacto de Luz"] = {
191508,
228216,
235877,
358410,
},
["Elementalista"] = {
191512,
1260667,
},
["Cosmético - Expressão - Comer Bola de Neve"] = {
191518,
},
["Seguidor: Grão-lorde Dárion Mograine"] = {
191521,
},
["Maestria: Companheiros Ligados"] = {
191528,
191529,
},
["Repulsão do Buraco Negro"] = {
191536,
},
["Sobreposição Corpo a Corpo"] = {
191541,
191585,
},
["Helheim"] = {
191542,
191543,
191558,
191559,
191560,
191806,
191835,
191849,
194496,
196024,
196025,
201147,
203081,
203154,
},
["Ás de Domínio"] = {
191545,
},
["Fertilizante Medonho"] = {
191546,
},
["Dois de Domínio"] = {
191548,
},
["Três de Domínio"] = {
191549,
},
["Quatro de Domínio"] = {
191550,
},
["Cinco de Domínio"] = {
191551,
},
["Seis de Domínio"] = {
191552,
},
["Sete de Domínio"] = {
191553,
},
["Oito de Domínio"] = {
191554,
},
["Baralho de Domínio"] = {
191563,
191654,
},
["Durabilidade Letal"] = {
191565,
},
["Stop the Bombardment: Devastator Frost State"] = {
191568,
},
["Proteção dos Elementos"] = {
191569,
},
["Cura Xamanística"] = {
191580,
191582,
191591,
},
["Spawn Evil Saris"] = {
191583,
},
["Resistência Profana"] = {
191584,
389682,
},
["Peste Virulenta"] = {
191587,
263691,
441277,
},
["Tatuagens Rúnicas"] = {
191592,
191593,
191594,
224466,
224467,
224468,
239106,
239107,
},
["Pesadelo Emaranhado"] = {
191596,
},
["Harmonização Terrana"] = {
191598,
},
["Destruir Raízes"] = {
191601,
},
["Ás de Fogo do Inferno"] = {
191603,
},
["Dois de Fogo do Inferno"] = {
191604,
},
["Três de Fogo do Inferno"] = {
191605,
},
["Quatro de Fogo do Inferno"] = {
191606,
},
["Cinco de Fogo do Inferno"] = {
191607,
},
["Seis de Fogo do Inferno"] = {
191608,
},
["Sete de Fogo do Inferno"] = {
191609,
},
["Oito de Fogo do Inferno"] = {
191610,
},
["Baralho de Fogo do Inferno"] = {
191611,
191655,
},
["Canecada"] = {
191614,
},
["Ás de Promessas"] = {
191615,
},
["Dois de Promessas"] = {
191616,
},
["Três de Promessas"] = {
191617,
},
["Quatro de Promessas"] = {
191618,
},
["Cinco de Promessas"] = {
191619,
},
["Seis de Promessas"] = {
191620,
},
["Sete de Promessas"] = {
191621,
},
["Oito de Promessas"] = {
191622,
},
["Baralho de Promessas"] = {
191623,
191656,
},
["Ás de Imortalidade"] = {
191624,
},
["Dois de Imortalidade"] = {
191625,
},
["Três de Imortalidade"] = {
191626,
},
["Quatro de Imortalidade"] = {
191627,
},
["Cinco de Imortalidade"] = {
191628,
},
["Seis de Imortalidade"] = {
191629,
},
["Sete de Imortalidade"] = {
191630,
},
["Oito de Imortalidade"] = {
191631,
},
["Baralho de Imortalidade"] = {
191632,
191657,
},
["Celesterror Pairante"] = {
191633,
},
["Guardião da Tempestade"] = {
191634,
205495,
214864,
320137,
350247,
383009,
392714,
392763,
},
["Portal para o Submundo"] = {
191636,
191637,
},
["Charge"] = {
191643,
236599,
240180,
},
["Desbravamento de Draenor"] = {
191645,
},
["Aprender Desbravamento de Draenor"] = {
191646,
},
["Início de Caçador de Demônios"] = {
191649,
193284,
},
["Evocar Adaira Boa Forja"] = {
191658,
},
["Carta de Negraluna da Legião"] = {
191659,
192859,
192890,
},
["Shuffle Aura"] = {
191661,
},
["Enter the Illidari: Summon Ashtongue Stalker"] = {
191662,
},
["Enter the Illidari: Shivarra - Soul Missiles 02"] = {
191664,
},
["The Gauntlet Event: Devastator Bombardment to Random StringID 01"] = {
191666,
},
["Bombardeio Devastador"] = {
191667,
243699,
243700,
245035,
245036,
246223,
246231,
},
["Enter the Illidari: Summon Coilskar Sea-Caller"] = {
191668,
},
["The Gauntlet Event: Devastator Bombardment to Player"] = {
191669,
},
["Enter the Illidari: Summon Shivarra Destroyer"] = {
191671,
},
["Fedor"] = {
191672,
191673,
315304,
407056,
1276078,
},
["Receita: Cinta de Pedra de Meridiano"] = {
191674,
},
["The Invasion Begins: Banner Planted Client-Side Scene"] = {
191677,
},
["Hatching Harpy Egg Aura"] = {
191679,
},
["Pisotear Ovo de Harpia Chocando"] = {
191681,
},
["Erupção Virulenta"] = {
191685,
412895,
412901,
412902,
412903,
412905,
},
["Lançar Anel de Pedra"] = {
191689,
},
["Receita: Botas de Pedra de Meridiano"] = {
191690,
},
["Chama de Vela Roxa"] = {
191695,
197784,
},
["Pedralúmen: Abandonar"] = {
191699,
205642,
},
["Lista de Receitas: Forja Meridional de Grão-mestre"] = {
191704,
},
["Usar a Canoa"] = {
191714,
},
["Summon Lightning Elemental"] = {
191716,
},
["Fúria das Tempestades"] = {
191717,
},
["Puxão Gravitacional"] = {
191719,
191721,
205984,
214167,
214335,
1263403,
1263449,
1278245,
},
["Guerra"] = {
191728,
327096,
},
["Pestilência"] = {
191729,
233614,
233631,
277234,
316278,
316279,
327093,
333413,
344716,
},
["Exércitos dos Condenados"] = {
191731,
},
["Cintilação"] = {
191738,
212653,
227423,
228521,
228524,
236645,
370821,
1294067,
},
["Ruína Dupla"] = {
191741,
218571,
218572,
},
["Lançamento Repetido de Intelecto Arcano"] = {
191744,
},
["Flagelo dos Mundos"] = {
191747,
191748,
},
["Crescimento Gigantesco - 200%"] = {
191749,
},
["Necrobomba"] = {
191758,
},
["O Trôpego"] = {
191760,
},
["Enviar Ping para Batedor"] = {
191763,
},
["Vento Contra"] = {
191769,
191770,
390865,
},
["Vento a Favor"] = {
191771,
191772,
},
["6.2 Estaleiro - Tutorial Parte 4 - Evocar - Aliança"] = {
191776,
191796,
},
["Catando"] = {
191778,
},
["Modificador de Escala 200%"] = {
191779,
},
["Conversa de Vethir"] = {
191780,
},
["Summon Arator"] = {
191782,
},
["Guardião Ferido"] = {
191788,
},
["Duelar"] = {
191789,
191878,
210056,
447088,
},
["7.0 Dalaran - Apply Adverts to Player"] = {
191791,
},
["Ventos Violentos"] = {
191792,
191794,
191797,
191798,
191805,
192649,
217947,
218124,
218141,
218144,
218145,
218537,
218539,
225149,
367243,
451380,
451381,
451382,
451383,
451384,
},
["Duel 2"] = {
191793,
},
["Ídolos Pestilentos"] = {
191795,
191810,
},
["Espíritos Vis"] = {
191800,
191892,
201173,
207971,
234152,
240327,
240329,
240340,
},
["Vethir Talk Trigger"] = {
191801,
191802,
193485,
193493,
},
["Escolhido de Azsuna"] = {
191808,
},
["Escolhido Val'sharah"] = {
191809,
},
["Escolhido de Trommheim"] = {
191812,
},
["Escolhido de Alta Montanha"] = {
191813,
},
["Ativar Caixa-de-céu de Chuva"] = {
191815,
},
["Ativar Caixa-de-céu de Raio"] = {
191816,
},
["Estado de Fome de Silgryn"] = {
191817,
},
["Ponte Explodindo"] = {
191819,
},
["Fantasma Dormindo"] = {
191820,
},
["Impacto Furioso"] = {
191823,
202765,
216833,
236798,
236799,
400959,
},
["Caveira do Manda-chuva"] = {
191824,
201095,
},
["Estado de Fome de Thalyssra"] = {
191825,
},
["Ataque Pedregoso"] = {
191826,
191834,
191836,
191852,
191854,
},
["Destruindo Espalhador Vil"] = {
191827,
207501,
},
["7.0 Dalaran - Angry Dog"] = {
191828,
},
["Mais Espírito!"] = {
191830,
},
["Grapple Credit"] = {
191831,
},
["7.0 Dalaran - Rince Winded - Summon Angry Dog"] = {
191832,
},
["Desaparecimento de Guardas de Não-Feriado "] = {
191838,
},
["Procurar Tanque"] = {
191842,
},
["Flor do Memorial"] = {
191846,
},
["Shieldmaiden Spawn Cosmetics"] = {
191851,
},
["Chamas Furiosas"] = {
191853,
202919,
394044,
394045,
394073,
1216687,
},
["Ferida Tóxica"] = {
191855,
},
["7.0 Dalaran - Angry Dog Interact"] = {
191860,
},
["Poder da Voragem"] = {
191861,
191877,
},
["Molten Regeneration [NEEDS VISUAL]"] = {
191862,
},
["Sem Caveira"] = {
191872,
},
["Evocar Rosalyn"] = {
191874,
},
["Rosalyn está Próxima"] = {
191875,
},
["Demon Detainment: Weaken Demon 02"] = {
191879,
},
["Demon Detainment: Weaken Demon 01"] = {
191880,
},
["Pentagolpe"] = {
191883,
191884,
191885,
},
["Rajada de Brumas"] = {
191894,
328748,
343819,
347647,
},
["Animation Test - ArtMainLoop"] = {
191895,
192574,
},
["Olmyr The Enlightned - Spawn Cosmetics"] = {
191899,
},
["Casco Serrilhado"] = {
191904,
},
["Aprisionamento"] = {
191905,
191925,
205596,
285602,
287203,
287216,
287518,
289182,
329173,
334589,
358494,
},
["Picareta de Ronos"] = {
191910,
},
["Animation Test - ArtFistsLoop"] = {
191912,
192575,
},
["Animation Test - ArtDualLoop - Glaives"] = {
191913,
},
["Animation Test - ArtBowLoop"] = {
191914,
192577,
},
["Rodopiando"] = {
191917,
},
["Bengalinha Doce"] = {
191920,
},
["Cavaleira da Morte - Ordenar Formação"] = {
191921,
},
["Transformar: Cortador Terrano"] = {
191923,
},
["Mystic Empowerment: Holy"] = {
191924,
192133,
192152,
},
["Rune Effect"] = {
191926,
},
["Solsten - Spawn Cosmetics"] = {
191932,
192147,
},
["Saudação de Amal'thazad"] = {
191936,
191984,
},
["Domar Arru"] = {
191937,
},
["Saudação de Lady Alistra"] = {
191939,
191986,
},
["Saudação de Lorde Thorval"] = {
191940,
191985,
},
["Ataques Sombrios"] = {
191941,
204151,
215658,
215659,
363073,
},
["Técnica de mineração: Depósito de Pedra de Meridiano"] = {
191943,
191947,
191950,
},
["Técnica de mineração: Estrato de Pedra de Meridiano"] = {
191944,
191951,
191952,
},
["Técnica de mineração: Pedra de Meridiano Viva"] = {
191945,
191953,
191954,
},
["Estouro Sórdido"] = {
191955,
191974,
194242,
},
["Técnica de mineração: Depósito de Vilardósia"] = {
191956,
191957,
191958,
},
["Técnica de mineração: Estrato de Vilardósia"] = {
191959,
191961,
191963,
},
["Lança Farpada"] = {
191960,
191972,
191980,
192024,
194673,
194674,
198927,
201238,
215400,
265376,
},
["Estilhaço de Cerco"] = {
191962,
},
["Técnica de mineração: Vilardósia Viva"] = {
191964,
191965,
191966,
},
["Rabugentino"] = {
191967,
},
["Técnica de mineração: Enxofre Infernal"] = {
191968,
191969,
191971,
},
["Guerreiro Morte Fingida e Evocar"] = {
191979,
205720,
},
["Impacto Congelante"] = {
191982,
191988,
191990,
285173,
285177,
285179,
285181,
285184,
336046,
336047,
336148,
336149,
336282,
336313,
352378,
352379,
352380,
352381,
356249,
},
["Mergulho Teleportador do Guerreiro"] = {
191983,
193446,
},
["Cancel Scene"] = {
191991,
200644,
},
["Espírito Regressante"] = {
191993,
191996,
},
["Alma Acorrentada"] = {
191998,
305316,
305320,
307266,
307305,
308216,
},
["Energias Sombrias"] = {
191999,
204153,
204154,
235091,
},
["Mystic Empowerment: Thunder"] = {
192008,
192132,
192150,
},
["O momento dos amadores: Caçador Invis"] = {
192009,
},
["Summon Hydra Spawn"] = {
192010,
},
["Posicionar Seguidor: Lorde Maximiliano Tyrosus"] = {
192011,
},
["Posicionar Seguidor: Vindicante Boros"] = {
192012,
},
["Posicionar Seguidor: Aponi Crina Clara"] = {
192013,
},
["Lanterna das Trevas"] = {
192015,
192019,
195460,
199825,
228619,
228621,
},
["Mortalha da Concentração"] = {
192016,
},
["Lança de Luz"] = {
192017,
198058,
198059,
198060,
198072,
198284,
198285,
198396,
200988,
202054,
202055,
202058,
214203,
221872,
227697,
227712,
227785,
228870,
233270,
406977,
406978,
406979,
406980,
423111,
423113,
423115,
423116,
441435,
441717,
441815,
441816,
441818,
442124,
448053,
448054,
},
["Verificação de Ysera em Combate"] = {
192025,
192026,
},
["Turbilhão de Almas"] = {
192032,
241118,
241645,
242898,
},
["Posicionar Seguidor: Lady Liadrin"] = {
192036,
},
["Expelir Luz"] = {
192044,
192048,
192067,
192070,
192095,
192102,
214198,
214200,
228028,
228029,
228030,
},
["Gerar Garra-de-Sabre"] = {
192045,
},
["Aura de Ritual"] = {
192051,
231328,
231333,
},
["Gritos de Desespero"] = {
192061,
},
["Bone Effect"] = {
192062,
},
["Vendaval"] = {
192063,
361149,
},
["Mograine's Oath Quest Complete"] = {
192064,
},
["Magnar Conversation Finale"] = {
192065,
},
["Pés de Vento"] = {
192066,
197166,
238088,
240777,
362510,
},
["Summon Bone Effect"] = {
192069,
},
["Totem de Vento Súbito"] = {
192077,
192078,
},
["Vento Súbito"] = {
192082,
},
["Salte para a Fortaleza Celeste"] = {
192084,
192085,
},
["Aceleração da Fera do Pesadelo"] = {
192086,
},
["Ataque Calcinante"] = {
192087,
268429,
},
["Espírito Gracioso"] = {
192088,
},
["Retalhador Inativo"] = {
192093,
},
["Elemental Instável"] = {
192101,
},
["Recolher Glaive"] = {
192105,
192107,
},
["Estilhaçamento Ritual"] = {
192110,
197731,
},
["Grito Estilhaçante"] = {
192115,
192116,
235969,
236515,
236772,
238418,
255776,
},
["Chute de Isca"] = {
192117,
},
["Levante-se!"] = {
192118,
195699,
},
["Comer Rações"] = {
192119,
},
["Bênção do Sabre-da-noite"] = {
192122,
},
["Duel Aura Check"] = {
192124,
},
["Bênção do Urso"] = {
192127,
},
["Mystic Empowerment Tracker"] = {
192130,
},
["On Felbat Wings: Unlearned Taxi Illidari Foothold --> The Fel Hammer"] = {
192136,
},
["Return to the Black Temple: Quest Completion"] = {
192140,
},
["Return to the Black Temple: Teleport"] = {
192141,
},
["Seguidor: Nazgrel"] = {
192144,
},
["Revelar Balnazzar"] = {
192145,
192146,
},
["Quebrar Pedra"] = {
192148,
286008,
286009,
},
["Seguidora: Lynore Golpevento"] = {
192151,
},
["ABRA POR FAVOR"] = {
192154,
193272,
},
["Cancel Runestone Summon"] = {
192159,
192160,
192161,
},
["Tecelã Espectral"] = {
192162,
},
["Saco de Aranhas"] = {
192164,
192165,
},
["Saco de Aranhas Espectrais"] = {
192166,
192167,
},
["Banir Baú (Azul)"] = {
192168,
},
["Conversa de Havi"] = {
192170,
},
["Fatiando"] = {
192171,
1234313,
1234317,
1259446,
},
["Mexendo"] = {
192172,
192175,
251713,
256523,
257808,
259900,
412711,
425836,
459007,
459008,
459010,
459011,
1263624,
},
["Tempestade Atroz"] = {
192173,
},
["Mexer Ensopado"] = {
192176,
},
["Ciclone Retalhador"] = {
192177,
192179,
192180,
192181,
192182,
192183,
192184,
},
["Navarrogg Teleport"] = {
192186,
},
["AI Brain - AI Need - Remove Need (Override Points)"] = {
192187,
},
["Liberar Altruis: Mestre"] = {
192192,
},
["Fragmento da Determinação"] = {
192197,
192207,
},
["Verificando Conteúdo"] = {
192199,
},
["Teleporte: Alta Montanha"] = {
192201,
},
["Alma Miserável"] = {
192209,
192212,
},
["Personal Clone Prevention Aura"] = {
192210,
192213,
239981,
239982,
},
["Summon Fragment"] = {
192211,
192487,
192490,
},
["Maintain Summon Fragment"] = {
192216,
192488,
192491,
},
["Soltando"] = {
192217,
192387,
192493,
195039,
212117,
230905,
231196,
233758,
233792,
245621,
251546,
251744,
252830,
255889,
256330,
258654,
261753,
264831,
285718,
289185,
352607,
445711,
},
["Sem guardas."] = {
192221,
},
["Totem de Magma Líquido"] = {
192222,
192223,
192226,
},
["Moeda de Muitas Caras"] = {
192225,
},
["Their Numbers Are Legion: Bridge TH Conversation + Kill Credit"] = {
192228,
},
["Guardas dos Esgotos"] = {
192229,
223203,
},
["Magma Líquido"] = {
192231,
375204,
},
["7.0 Dalaran - Apply Shopkeeper Greet Advert"] = {
192232,
},
["Poção de Proteção Vil"] = {
192233,
},
["Fusão Elemental"] = {
192235,
},
["Receita: Barra de Demonaço"] = {
192236,
},
["Receita: Guarda-braços de Demonaço"] = {
192239,
},
["Ativar JxJ"] = {
192243,
},
["Desativar JxJ"] = {
192244,
},
["Cosmetic Holding Barrier"] = {
192245,
},
["Tempestade Poderosa"] = {
192246,
210797,
372524,
372526,
},
["Fúria Encadeada"] = {
192247,
},
["Personal Clone Event A 1"] = {
192248,
},
["BOT - Player Health Regen"] = {
192251,
},
["Destruindo Ceifalmas"] = {
192252,
201623,
231491,
},
["Freeze"] = {
192255,
},
["Their Numbers Are Legion: Soul Harvester Destroyed 02 - Missile"] = {
192256,
},
["Their Numbers Are Legion: Soul Fragment, Demon Variant"] = {
192258,
},
["Escavar Falso"] = {
192259,
192301,
},
["Marca do Espreitador"] = {
192260,
193548,
193564,
195696,
},
["Generic - Timer Aura - Duration from Points (Override in Milliseconds)"] = {
192261,
},
["Convocando"] = {
192262,
},
["Illidari Moribundo"] = {
192264,
},
["Convocação do Mestre"] = {
192265,
},
["Aproximação da Curva do Rio"] = {
192268,
197459,
202106,
},
["Furtando"] = {
192272,
210216,
210217,
},
["Coletando Partes de Tartaruga"] = {
192273,
},
["Enter the Illidari: Ashtongue - Quest Complete"] = {
192275,
},
["Coletando Amostras de Sangue"] = {
192276,
},
["Dummy Burrow End"] = {
192277,
},
["Structure Stabilizer Presence Test"] = {
192279,
},
["Summon Thassarian"] = {
192282,
},
["Evocar Koltirus"] = {
192285,
192290,
},
["Summon Koltira"] = {
192286,
},
["Um Banquete para os Olhos"] = {
192287,
192333,
},
["Evocar Seguidor Cavaleiro da Morte"] = {
192292,
},
["Teleporte: Sala dos Retratos"] = {
192293,
},
["Structure Explosion on Random Bunny"] = {
192294,
},
["Structure Explosion on All Bunnies"] = {
192296,
},
["Summon Ashildir"] = {
192298,
192470,
},
["Maintain Summon Ashildir"] = {
192299,
192471,
},
["Dummy Burrow (2nd Effect)"] = {
192302,
},
["Despawn Ashildir"] = {
192308,
},
["7.0 Dalaran - Apply Reaction Advert to Player"] = {
192309,
},
["Lâminas Tóxicas"] = {
192310,
269298,
269302,
1307348,
},
["Entregar Amostras"] = {
192313,
192314,
},
["Desvanecer nas Sombras"] = {
192323,
233206,
234705,
239428,
239429,
239454,
},
["Lâminas Balanceadas"] = {
192326,
201470,
},
["Seguidor: Nazgrim"] = {
192332,
},
["Extraindo Toxinas"] = {
192334,
},
["Generic - Timer Aura - Duration from Points (Override in Seconds)"] = {
192338,
},
["Ping Test"] = {
192339,
},
["Seguidor: Thassarian"] = {
192341,
},
["Andarilho Sombrio"] = {
192345,
},
["Mestre Assassino"] = {
192349,
255989,
256735,
470676,
},
["Their Numbers Are Legion: Soul Harvester - Soul Siphon"] = {
192352,
},
["Summon Lorna Taxi 1"] = {
192354,
},
["Summon Evan O'Shivers"] = {
192356,
},
["Larry Test 1"] = {
192360,
},
["Semente Corrompida"] = {
192361,
192371,
192383,
430046,
430047,
430048,
430050,
430426,
430430,
430431,
432845,
},
["Aproximação da Mesa"] = {
192363,
213725,
},
["Summon Lorna Taxi 2"] = {
192364,
},
["Larry Test 2"] = {
192365,
},
["Summon Lorna Taxi 3"] = {
192368,
},
["Navarrogg Arrival Teleport"] = {
192369,
},
["Summon Water Elemental"] = {
192372,
201271,
},
["Arrastar Objeto"] = {
192374,
},
["Ping da Explosão"] = {
192375,
},
["Facas Envenenadas"] = {
192376,
192380,
},
["Barra de EXP de Addie"] = {
192381,
195742,
197877,
},
["Necessidade de Matar"] = {
192384,
242164,
},
["Seguidor Obtido"] = {
192385,
192386,
},
["Maldição das Profundezas"] = {
192388,
217146,
220565,
220570,
440622,
470588,
},
["Dominância de Helya"] = {
192395,
},
["Kill Credit: Level Up Journeyman"] = {
192396,
},
["Transformação Profissional de Addie"] = {
192397,
},
["Ligação Demoníaca"] = {
192399,
},
["Coletando Amostras de Praga"] = {
192408,
},
["Marcar"] = {
192409,
192411,
},
["Você perdeu"] = {
192413,
},
["Cosmetic - EmoteEat Rat - EJL"] = {
192416,
},
["Cosmetic - SitGround"] = {
192417,
},
["Rapidez Sombria"] = {
192422,
},
["Surto de Toxinas"] = {
192424,
192425,
},
["Summon -  Charon's Key - Free Souls: Cursed Kvaldir"] = {
192426,
},
["Das Sombras"] = {
192428,
192431,
192432,
192434,
192439,
193642,
320003,
},
["Summon -  Charon's Key - Free Souls: Cursed Kvaldir - Follower"] = {
192429,
},
["Marcar Jogador"] = {
192430,
},
["Despawn Charon's Key"] = {
192435,
},
["Evocar Desafiante do Fomentador da Guerra"] = {
192443,
192466,
192468,
},
["Adaga Maculada"] = {
192445,
192469,
},
["Teleporte: Val'sharah"] = {
192446,
},
["Perseverança Temível"] = {
192447,
},
["Escudo de Carne"] = {
192453,
319289,
319290,
319357,
323190,
323249,
338435,
338438,
341977,
341983,
356240,
},
["Removendo Lâmina Maculada"] = {
192456,
},
["Rasga-veia"] = {
192457,
},
["Coagulopatia"] = {
192460,
391477,
391481,
},
["Podridão Voraz"] = {
192464,
},
["Teleporte: O Celesfogo"] = {
192465,
},
["Warbrave Oro Escort"] = {
192467,
192727,
205051,
},
["Fantasia Minúscula de Espantalho"] = {
192472,
},
["Flanco Podre"] = {
192475,
},
["Teleporte: A Frota da Dama Sombria"] = {
192477,
},
["Test Subject"] = {
192478,
},
["Preparativos para o Ritual"] = {
192482,
},
["Algas Marinhas"] = {
192483,
217128,
},
["Transição Vil"] = {
192484,
},
["Gathering Distilled Extract"] = {
192494,
},
["Carregando Extrato Destilado"] = {
192496,
},
["Segurando o Orbe de Odyn"] = {
192498,
},
["Jogar Extrato"] = {
192499,
},
["Ping Chain Bunnies"] = {
192500,
},
["Immolation Aura"] = {
192502,
193609,
},
["Cancel Fragment of Will"] = {
192509,
},
["Cancel Fragment of Might"] = {
192510,
},
["Cancel Fragment of Valor"] = {
192512,
},
["Dança das Trevas"] = {
192514,
},
["Cancel Maintain Summon Ashildir"] = {
192518,
192684,
},
["Sujeira dos Esgotos Reutilizada"] = {
192528,
},
["Cosmetic - Bear Swipe"] = {
192531,
},
["Nascimento de Larva"] = {
192532,
192534,
},
["Removendo Maldição"] = {
192533,
},
["Montar Val'kyr"] = {
192541,
},
["Presas Vampíricas"] = {
192542,
192543,
192544,
208793,
208794,
208795,
238686,
238687,
},
["Banquete de Sangue"] = {
192548,
219711,
255239,
263235,
263236,
263295,
263803,
280426,
391386,
391389,
433537,
433825,
433827,
433828,
465275,
1308607,
1308610,
1308698,
},
["Camarote da Noturnália"] = {
192556,
},
["Estilhaçamento Esquelético"] = {
192558,
225062,
},
["Liberar Altruis: Verificar"] = {
192560,
},
["Pega fogo!"] = {
192561,
},
["Enviar Ping para Carcereiro Apodrecido"] = {
192564,
},
["Sede Infinita"] = {
192567,
210081,
210083,
216019,
326982,
333119,
341383,
},
["Boca do Inferno"] = {
192570,
},
["Fogo Rápido"] = {
192572,
},
["Animation Test - ArtDualLoop"] = {
192576,
},
["Portal Beam"] = {
192578,
},
["Poder de Aegwynn"] = {
192581,
193779,
211002,
},
["Feixe do Inquisidor"] = {
192596,
192597,
},
["Bomba de Pus"] = {
192598,
},
["Reaplicando Extrato"] = {
192599,
},
["Pináculo do Infortúnio"] = {
192603,
},
["Before We're Overrun: Spire of Woe - Area Trigger"] = {
192604,
},
["Conversation: Illidan's Chamber Arrival"] = {
192605,
},
["Ashildir Talk Trigger"] = {
192606,
},
["Val'kyr Periodic"] = {
192616,
},
["Dilúvio Arrasador"] = {
192617,
192619,
192620,
},
["Piroclasta"] = {
192621,
248604,
},
["Fúria de Ra-den"] = {
192623,
192624,
192625,
210167,
},
["Conversation: Combat A"] = {
192626,
},
["Conversation: Combat B"] = {
192627,
},
["Conversation: Combat C"] = {
192628,
},
["Inferno Vulcânico"] = {
192630,
205532,
205533,
},
["Águas Ascendentes"] = {
192632,
192633,
216197,
288068,
289885,
314150,
314152,
314154,
314162,
},
["Kill Credit - Cursed Vrykul"] = {
192634,
},
["Bifrost"] = {
192635,
215634,
},
["Esmaga-tempestade"] = {
192636,
},
["Capturando Verme"] = {
192638,
},
["Verme Capturado"] = {
192639,
},
["Lançapeste"] = {
192641,
},
["Obliterum Test Conversation"] = {
192650,
},
["Explosão de Braçadeiras"] = {
192655,
},
["Bolsa de Truques"] = {
192657,
192661,
312411,
318128,
},
["Corte Potencializado"] = {
192658,
194528,
},
["Council Credit"] = {
192659,
},
["Council Conversation"] = {
192662,
},
["Conversation: Argument"] = {
192663,
},
["Before We're Overrun: Fel Beam"] = {
192664,
196652,
196653,
196654,
},
["Égide da Legião"] = {
192665,
221754,
},
["Leaving Helheim Effect"] = {
192668,
},
["Teleporte de Saída de Helheim"] = {
192669,
192670,
192671,
192672,
},
["Tornado Místico"] = {
192673,
192675,
192679,
192680,
192681,
193014,
304170,
304171,
304172,
304175,
304176,
},
["Algumacoisa Vil"] = {
192674,
},
["Levitate Bunny Eject"] = {
192676,
},
["Portal do Lorde Abissal"] = {
192682,
},
["Ashildir Run Trigger"] = {
192683,
},
["Cancel Aura - Holding Charon's Key"] = {
192685,
},
["Bomba Pressurizada da Legião"] = {
192686,
192687,
},
["Interagir: Uriah"] = {
192690,
},
["Tempestades Furiosas"] = {
192696,
198361,
},
["Valkyra Fly Visual"] = {
192699,
},
["Torrente de Almas"] = {
192714,
199514,
199515,
199516,
199519,
},
["Their Numbers Are Legion: Torrent of Souls Beam"] = {
192715,
},
["RECUSO!"] = {
192724,
192725,
},
["Golpes com Raio"] = {
192728,
384450,
384451,
434969,
473333,
1223916,
},
["Pergaminho do Conhecimento Esquecido"] = {
192729,
192730,
192731,
192748,
192749,
192802,
},
["Relâmpagos"] = {
192732,
192736,
192737,
192741,
192796,
192989,
192990,
},
["Catapult AttackThrown"] = {
192733,
},
["Catapult Close"] = {
192734,
},
["Val'kyr Spawn Cosmetics"] = {
192735,
},
["Conversation: Gnome Pilot Banter"] = {
192738,
},
["Pool of Judgement: Play \"Harbingers\" Movie"] = {
192739,
},
["Pool of Judgement: Trigger Event"] = {
192740,
},
["Disfarce Convincente de Bicho"] = {
192744,
194690,
194691,
194692,
194693,
195427,
},
["Domínio de Helya"] = {
192747,
},
["Velado em Sombras"] = {
192750,
204461,
},
["Signal Flare (Horde)"] = {
192755,
},
["Conversation: Khadgar"] = {
192756,
},
["Ruína dos Reis"] = {
192759,
192760,
192853,
214320,
214905,
222062,
385627,
394095,
},
["Runa Vantus: Nythendra"] = {
192761,
192809,
192861,
192892,
208844,
},
["Runa Vantus: Il'gynoth, o Coração da Corrupção"] = {
192762,
192810,
192862,
192893,
208845,
},
["Runa Vantus: Dragões do Pesadelo"] = {
192763,
192811,
192863,
192894,
208846,
},
["Runa Vantus: Xavius"] = {
192764,
192812,
192864,
192895,
208847,
},
["Runa Vantus: Elerethe Renferal"] = {
192765,
192813,
192865,
192896,
208848,
},
["Runa Vantus: Cenarius"] = {
192766,
192814,
192866,
192897,
208849,
},
["Runa Vantus: Skorpyron"] = {
192767,
192815,
192867,
192898,
208850,
},
["Runa Vantus: Anomalia Cronomática"] = {
192768,
192816,
192868,
192899,
208851,
},
["Runa Vantus: Trilliax"] = {
192769,
192817,
192869,
192900,
208852,
},
["Runa Vantus: Magilâmina Aluriel"] = {
192770,
192818,
192870,
192901,
208853,
},
["Runa Vantus: Taecondrius"] = {
192771,
192819,
192871,
192902,
208854,
},
["Runa Vantus: Alto-botânico Tel'arn"] = {
192772,
192820,
192872,
192903,
208855,
},
["Runa Vantus: Krosus"] = {
192773,
192821,
192873,
192904,
208856,
},
["Runa Vantus: Áugure Estelar Etraeus"] = {
192774,
192822,
192874,
192905,
208857,
},
["Runa Vantus: Grã-magistra Elisande"] = {
192775,
192823,
192875,
192906,
208858,
},
["Runa Vantus: Gul'dan"] = {
192776,
192824,
192876,
192907,
208859,
235167,
},
["Kit de Romance Apimentado"] = {
192804,
211981,
},
["Glifo do Desvanecimento Fantasmagórico"] = {
192838,
219669,
},
["Grimório do Diabrete Vil"] = {
192839,
219425,
},
["Glifo de Fagulhas"] = {
192840,
219573,
},
["Glifo do Blecaute"] = {
192841,
219693,
},
["Glifo da Sentinela"] = {
192842,
},
["Glifo do Raio da Garça Crepitante"] = {
192843,
219513,
},
["Glifo do Raptor Espectral"] = {
192844,
212631,
},
["Glifo da Chama Estelar"] = {
192845,
212462,
},
["Glifo da Rainha"] = {
192846,
212642,
},
["Glifo de Almas Tocadas pela Vileza"] = {
192849,
219713,
},
["Glifo das Chamas Crepitantes"] = {
192850,
219831,
},
["Glifo das Asas Inativas"] = {
192851,
220083,
220179,
},
["Glifo das Asas Esfarrapadas"] = {
192852,
220221,
220226,
},
["Tarô da Profecia"] = {
192854,
192855,
192856,
},
["Consumível Arcano Pequeno"] = {
192857,
},
["Rep de Thalyssra - Pequena"] = {
192858,
},
["10 de Mana Ancestral"] = {
192922,
},
["Sangue do Assassinado"] = {
192923,
192925,
},
["Assinar o Contrato"] = {
192924,
},
["Consumível Arcano Grande"] = {
192926,
},
["Consumível Arcano Enorme"] = {
192927,
},
["Teleporte para o Flashback de Huln"] = {
192934,
193751,
},
["Garra de Dargrul"] = {
192936,
195593,
195596,
195602,
},
["Maestria Vil"] = {
192939,
234244,
},
["Impulso Carniceiro"] = {
192949,
192950,
192951,
},
["7.0 Dalaran - Push Advert - Mammoth Parade - BJI"] = {
192957,
},
["7.0 Dalaran - Impose Need - Mammoth Parade - BJI"] = {
192958,
},
["Receita: Glifo de Classe"] = {
192962,
},
["Terminando"] = {
192963,
},
["Council Conversation - Quest Accept"] = {
192965,
},
["Lightning Strikes Targeted"] = {
192966,
},
["Golpe de Mestre"] = {
192967,
291481,
},
["Lançar Frisbee"] = {
192968,
},
["Devolver Frisbee"] = {
192982,
},
["Adicionar Moeda"] = {
192983,
},
["Grito de Fúria"] = {
192985,
},
["Subtrair Moeda"] = {
192994,
},
["Huln Flashback: Summon Vehicle"] = {
192995,
193750,
194244,
},
["Entalhe Selvagem"] = {
192997,
193237,
},
["Red Aura - Self"] = {
193000,
},
["7.0 Dalaran - Mammoth Parade Initialize - BJI"] = {
193003,
},
["Receita: Tarô da Profecia"] = {
193005,
193386,
193527,
},
["Cárcere do Carcereiro"] = {
193006,
193009,
193010,
193057,
193059,
203923,
},
["Profanador do Bosque"] = {
193007,
},
["Pisão Arpoador"] = {
193008,
193718,
193719,
193722,
225478,
},
["Postura de Combate"] = {
193011,
463906,
464877,
465221,
467598,
467600,
1272844,
},
["Investida Escornante"] = {
193016,
193091,
194564,
},
["Bolhas Gasosas"] = {
193018,
},
["Harmonização de Obliterum"] = {
193020,
},
["Obliterum Helper (DO NOT DISPLAY)"] = {
193021,
},
["Canalizar Poder do Artefato"] = {
193025,
},
["Alimentar Thalyssra"] = {
193044,
193123,
223434,
},
["Energizar Thalyssra"] = {
193045,
193126,
},
["Explosão Gasosa"] = {
193047,
214972,
},
["Receita: Glifo das Asas Inativas"] = {
193049,
},
["Receita: Glifo de Almas Tocadas pela Vileza"] = {
193050,
},
["Chamado aos Mares"] = {
193051,
193054,
193055,
},
["Summon Storm Drakes"] = {
193052,
},
["[DNT] Camera Shake"] = {
193053,
199586,
322075,
},
["Tempestade Curativa"] = {
193058,
215257,
},
["Duna"] = {
193060,
193061,
193064,
193066,
},
["Ping Thrall"] = {
193062,
193321,
1289576,
1289703,
},
["Luz Protetora"] = {
193063,
193065,
198745,
},
["Generic Dismount Flyer Area Aura"] = {
193068,
369240,
},
["Canalizar Câmara do Caos"] = {
193071,
193084,
193087,
},
["Reuse"] = {
193072,
296052,
349124,
394533,
395149,
396240,
408169,
414369,
473970,
474567,
},
["A Tormenta Vindoura"] = {
193073,
},
["Generic Teleport Safe Loc"] = {
193074,
},
["Generic Teleport Flying/Falling Player To Safe Loc Area Aura"] = {
193076,
},
["Colocando Curativos"] = {
193077,
},
["30 de Mana Ancestral"] = {
193080,
},
["70 de Mana Ancestral"] = {
193081,
},
["Golpe Amplo Sangrador"] = {
193083,
193092,
},
["Ritual de Baric - Ver Runas"] = {
193086,
},
["Summon Finale Vehicle"] = {
193094,
265479,
},
["Descendo o Martelo"] = {
193100,
},
["TBC Timewalking Marker"] = {
193101,
},
["WLK Timewalking Marker"] = {
193102,
},
["Max-Level Quest Event Marker"] = {
193103,
},
["Skirmish Event Quest Marker"] = {
193104,
},
["Dungeon Event Quest Marker"] = {
193105,
},
["Battleground Event Quest Marker"] = {
193106,
},
["Pet Battle Event Quest Marker"] = {
193107,
},
["Lâminas da Luz"] = {
193108,
403664,
},
["Pilar de Voragem Potencializado"] = {
193114,
},
["Lâmina da Luz"] = {
193115,
214081,
288791,
},
["Em Busca da Luz"] = {
193116,
193117,
},
["Summon Darahir"] = {
193122,
},
["Destruir Proteção"] = {
193124,
},
["Alimentar Silgryn"] = {
193129,
193130,
},
["Spawn Overseer Felorax"] = {
193131,
},
["Energizar Silgryn"] = {
193132,
193133,
},
["Castigo"] = {
193134,
227854,
319212,
319215,
319221,
},
["Evocar Mograine"] = {
193136,
193137,
312788,
312789,
325912,
444248,
454393,
},
["Tauren Petrificado"] = {
193139,
},
["Posicionar Seguidor: Grão-lorde Dárion Mograine"] = {
193140,
},
["Posicionar Seguidor: Thassarian"] = {
193141,
},
["Posicionar Seguidor: Koltirus Tecemorte"] = {
193142,
},
["Ídolo da Raiva"] = {
193143,
193144,
200933,
273809,
},
["Enaltecer"] = {
193145,
193146,
193151,
},
["Animation Test - ArtDualLoop - Sword + Shield"] = {
193156,
},
["Ressurgência da Luz"] = {
193157,
},
["Animation Test - ArtDualLoop - Swords"] = {
193158,
},
["Animation Test - ArtDualLoop - Daggers"] = {
193160,
},
["Animation Test - ArtDualLoop - Mace + Offhand"] = {
193161,
},
["Animation Test - ArtDualLoop - Maces"] = {
193162,
},
["Guardião da Alcateia"] = {
193170,
},
["Impacto Elemental Carregado por Voragem"] = {
193172,
193197,
},
["Mania"] = {
193173,
195290,
},
["Kill Credit: Illidari Prisoner"] = {
193174,
},
["7.0 Item - Vignette - Stormheim - Wolf Pack Proc"] = {
193179,
},
["Em qual número de feitiço nós estamos mesmo?"] = {
193181,
},
["Investida Turbo"] = {
193187,
193188,
465456,
465462,
465463,
465497,
465503,
465506,
465507,
466124,
},
["5% Credit"] = {
193191,
197885,
},
["Chutar Taça"] = {
193194,
193203,
},
["Fortaleza da Mente"] = {
193195,
},
["Conduíte de Tempestade"] = {
193196,
329530,
1217092,
1223529,
},
["Teleport: Out of Priest Void"] = {
193198,
},
["Teleport: Priest Void"] = {
193199,
},
["Diz ao jogador para lançar Impacto Elemental"] = {
193200,
},
["Barracks Destroyed Text"] = {
193201,
193204,
},
["Malfurion Holdout Kill Credit"] = {
193202,
},
["Em brasa"] = {
193209,
193210,
195188,
},
["Tichondrius Kill Credit"] = {
193212,
232584,
232585,
},
["Umbilicus Eternus"] = {
193213,
193249,
193320,
391517,
391519,
391527,
},
["Lâmina Dançante"] = {
193214,
193233,
193234,
193235,
228003,
228004,
228006,
228007,
229115,
241859,
241860,
241861,
241862,
247261,
247262,
247264,
247269,
247270,
423082,
423086,
423089,
423092,
423100,
423103,
423106,
423107,
},
["Jaula Kvaldir"] = {
193215,
204001,
204002,
204003,
204005,
204057,
204058,
204059,
204060,
},
["Taça Sangrevil"] = {
193217,
},
["Moonbeam Visual"] = {
193218,
},
["Eche'ro Dummy"] = {
193220,
},
["Equipar Glaives de Guerra"] = {
193228,
193780,
},
["Our Last Hope: On Abandon"] = {
193230,
},
["Ventos Defletores da Garça"] = {
193231,
193232,
},
["O fogo dos céus"] = {
193243,
},
["Conversa com Refugiado"] = {
193246,
},
["Test State Spell"] = {
193247,
},
["Pergaminhos da Garça"] = {
193248,
193250,
},
["Subida para um terreno elevado - Abandonar"] = {
193251,
},
["Presa avistada"] = {
193252,
},
["Credit - Shard Collected"] = {
193253,
},
["Sangrando Abundantemente"] = {
193261,
},
["Credit - Vethir Freed"] = {
193262,
},
["Lembrança da Natureza"] = {
193264,
},
["Transform - Seacursed Spearman"] = {
193266,
},
["Pegada Esmagadora"] = {
193268,
193276,
209824,
},
["Ativar Poça de Essência"] = {
193269,
193277,
193278,
},
["Arrebentar Parede"] = {
193275,
209827,
},
["Filho do Sanguinolento"] = {
193279,
},
["Vigor Vraikal"] = {
193283,
},
["Cancelar Investida de Huln"] = {
193286,
},
["Visão dos Vraikalen"] = {
193287,
},
["Cosmetic - Alpha State 10%"] = {
193288,
272647,
},
["Repulsão das Brumas"] = {
193289,
},
["Diário de Herborismo"] = {
193290,
},
["7.0 Stormheim - Vignette Reward - Head Squid - BJI"] = {
193291,
},
["Aethril"] = {
193292,
193293,
193294,
211262,
211268,
},
["Folha-de-sonho"] = {
193295,
193296,
193297,
211263,
211269,
},
["Flor-de-raposa"] = {
193298,
193299,
193300,
211085,
211264,
},
["Fjarnskaggl"] = {
193301,
193302,
193303,
211098,
211266,
},
["Rosa-da-luz-estelar"] = {
193304,
193305,
193306,
211100,
211267,
},
["Maltevil"] = {
193307,
193308,
193309,
211090,
211265,
},
["Arremessar Barco de Brinquedo Vraikalen"] = {
193310,
},
["Dádiva de Aviana"] = {
193313,
296240,
},
["Golpe de Sorte"] = {
193316,
208244,
285171,
315508,
473248,
1214909,
},
["Convocar Vethir"] = {
193327,
193328,
193329,
193330,
193336,
193341,
193342,
},
["Memória do Espírito de Helheim"] = {
193333,
},
["Jump to Fury Scenario"] = {
193334,
193335,
},
["Mordida de Fenri"] = {
193339,
193340,
},
["Template - Cone AoE Weapon % Damage"] = {
193343,
},
["Gema Incrustada de Cracas"] = {
193345,
},
["Precisão Inclemente"] = {
193357,
},
["Corpo a Corpo Proficiente"] = {
193358,
315997,
1259469,
},
["Postura Perfeita"] = {
193359,
},
["ABuczacki Test Spell"] = {
193360,
},
["Enviar Ping para Vethir"] = {
193362,
},
["Receita: Pergaminho do Conhecimento Esquecido"] = {
193363,
},
["Absorvendo"] = {
193365,
217184,
239492,
280636,
290822,
291566,
294032,
294034,
342342,
342345,
342346,
342347,
},
["Mana Aterrado"] = {
193366,
},
["Crispin"] = {
193368,
},
["Arcane Orb Visual"] = {
193369,
},
["Negociações Anfibianas"] = {
193370,
194133,
},
["Chamado ao Caos"] = {
193371,
247795,
281032,
281033,
316826,
325696,
325698,
325706,
403382,
408487,
1227304,
},
["Grito das Profundezas"] = {
193375,
193376,
},
["Portal Astral"] = {
193377,
204688,
206486,
210252,
1254872,
1254873,
},
["Herbalism Trap - Aethril"] = {
193378,
},
["Herbalism Trap - Dreamleaf (Healthy)"] = {
193379,
},
["Herbalism Trap - Dreamleaf (Nightmare)"] = {
193380,
},
["Armadilha de Herborismo - Flor-de-raposa"] = {
193381,
},
["Armadilha de Herborismo - Fjarnskaggl"] = {
193382,
},
["Armadilha de Herborismo - Rosa-da-luz-estelar"] = {
193383,
},
["Armadilha de Herborismo - Maltevil"] = {
193384,
},
["Apedrejado"] = {
193385,
},
["The Keystone: Quest Completion -  Play Metamorphosis Scene"] = {
193387,
},
["Emmigosa"] = {
193388,
},
["Limpar Espelhos"] = {
193389,
},
["Começou Virando à Esquerda"] = {
193390,
},
["Começou Virando à Direita"] = {
193391,
},
["Foguinho"] = {
193401,
453266,
},
["Activate Object - Custom"] = {
193405,
},
["Vínculo com Jogador"] = {
193407,
},
["Summon Restless Ancestor"] = {
193410,
},
["Player Teather Visual"] = {
193413,
},
["Ghost State V2 (Blue)"] = {
193414,
246418,
},
["Técnica de Herborismo: Aethril (Grau 1)"] = {
193415,
},
["Técnica de Herborismo: Aethril (Grau 2)"] = {
193416,
},
["Técnica de Herborismo: Aethril (Grau 3)"] = {
193417,
},
["Técnica de Herborismo: Folha-de-sonho (Grau 1)"] = {
193418,
},
["Técnica de Herborismo: Folha-de-sonho (Grau 2)"] = {
193419,
},
["Técnica de Herborismo: Folha-de-sonho (Grau 3)"] = {
193420,
},
["Técnica de Herborismo: Flor-de-raposa (Grau 1)"] = {
193421,
},
["Técnica de Herborismo: Flor-de-raposa (Grau 2)"] = {
193422,
},
["Técnica de Herborismo: Flor-de-raposa (Grau 3)"] = {
193423,
},
["Técnica de Herborismo: Fjarnskaggl (Grau 1)"] = {
193424,
},
["Técnica de Herborismo: Fjarnskaggl (Grau 2)"] = {
193425,
},
["Técnica de Herborismo: Fjarnskaggl (Grau 3)"] = {
193426,
},
["Técnica de Herborismo: Rosa-da-luz-estelar (Grau 1)"] = {
193427,
},
["Técnica de Herborismo: Rosa-da-luz-estelar (Grau 2)"] = {
193428,
},
["Técnica de Herborismo: Rosa-da-luz-estelar (Grau 3)"] = {
193429,
},
["Técnica de Herborismo: Maltevil (Grau 1)"] = {
193430,
},
["Técnica de Herborismo: Maltevil (Grau 2)"] = {
193431,
},
["Técnica de Herborismo: Maltevil (Grau 3)"] = {
193432,
},
["Geleia Aguatorpe"] = {
193434,
},
["Evocação de Eche'ro"] = {
193436,
193437,
},
["Fall of Ysera Kill Credit"] = {
193441,
193519,
},
["ABuczacki Test Spell 2 (AJB)"] = {
193442,
},
["Área de Ativação da Bolha de Ar"] = {
193447,
},
["Shaman Events Debug"] = {
193450,
},
["Olhar da Legião"] = {
193456,
224804,
224805,
230150,
230152,
},
["Emaranhamento de Eche'ro"] = {
193464,
},
["Maestria: Treinamento de Franco-atirador"] = {
193468,
},
["Chamado ao Caos Eterno"] = {
193470,
336214,
336216,
344751,
344753,
},
["Contrato de Mercenário"] = {
193472,
193475,
1246360,
1246361,
1248320,
},
["Eu sou O MARTELO DA PERDIÇÃO"] = {
193474,
},
["Facho de Luz"] = {
193476,
},
["Receita: Carta de Negraluna da Legião"] = {
193479,
},
["Desafiar o Rei Tor"] = {
193481,
},
["Desafiar o Rei Ranulf"] = {
193482,
},
["Desafiar o Rei Bjorn"] = {
193483,
},
["Desafiar o Rei Haldor"] = {
193484,
},
["Sintonia Tempestuosa"] = {
193491,
197150,
197153,
211882,
},
["OLD -  Fly to Broken Shore"] = {
193492,
},
["Vingança de Fathnyr"] = {
193495,
},
["Proc de Vingança de Fathnyr"] = {
193498,
},
["Entrar na fila para Ashran como facção oposta"] = {
193499,
},
["Dano a si mesmo 20%"] = {
193500,
},
["Retornar ao Valhallas"] = {
193501,
},
["Doomhammer Rocks Visual"] = {
193503,
},
["Vethir Land Trigger"] = {
193504,
},
["Bombardeio Vil"] = {
193506,
193507,
194689,
221129,
221130,
221133,
221134,
221135,
234067,
234068,
235083,
235084,
235085,
235982,
235998,
242723,
242728,
242729,
244150,
244532,
244533,
244536,
245219,
246220,
251092,
251093,
337775,
337849,
345604,
360850,
360852,
360854,
360855,
371764,
389969,
389972,
389973,
},
["Estilhaços Aguilhoantes"] = {
193508,
193509,
193511,
193512,
193999,
},
["Dragonetinho Filho da Tempestade"] = {
193514,
},
["Valarjar Ghost Visual"] = {
193515,
},
["Summon Torgus"] = {
193516,
193699,
},
["Nightmare Flight Test"] = {
193517,
},
["Transformação de Havi"] = {
193518,
230410,
},
["Start: Demon Hunters - Play Scene"] = {
193525,
},
["Summon Tharillon"] = {
193528,
},
["Madeira Morta"] = {
193529,
},
["Aspecto do Indomado"] = {
193530,
},
["Estratagema Profundo"] = {
193531,
},
["Concentração Firme"] = {
193533,
193534,
},
["Receita: Romance Apimentado"] = {
193542,
},
["Doomhammer Approach Aura"] = {
193544,
},
["Estômago de Ferro"] = {
193546,
},
["Infusão de Cristal Vil"] = {
193547,
},
["Bloodtotem War Harness Visual"] = {
193551,
},
["Montar Veículo"] = {
193555,
},
["Summon Nightfallen"] = {
193560,
193561,
},
["Summon Nightmare Creeper"] = {
193562,
},
["Peixes Pesados"] = {
193563,
},
["Levante, Caído"] = {
193566,
193594,
203775,
},
["Pedaços de Flor-de-raposa"] = {
193567,
193568,
193569,
193570,
},
["Provocado!"] = {
193571,
463742,
},
["Manamaníaco Energizado"] = {
193572,
},
["Summon Frenzied Fox"] = {
193573,
},
["Revocar Glaive"] = {
193575,
211068,
},
["Fazendo Espetinho"] = {
193576,
193577,
227837,
},
["Vincular Alma"] = {
193582,
212107,
212108,
212110,
212112,
212129,
212130,
215259,
270920,
330810,
},
["Instruções de Francis Serbacon"] = {
193586,
},
["Manamaníaco Potencializado"] = {
193588,
},
["Manamaníaco Empíreo"] = {
193589,
},
["Teleport: Suramar Intro"] = {
193590,
},
["Enviar Ping para Havi"] = {
193593,
},
["Nova Estática"] = {
193597,
220079,
},
["Giro de Tentáculo"] = {
193598,
193599,
},
["Summon Archmage 2"] = {
193602,
},
["Mancha de Tinta"] = {
193603,
},
["Arcane Shield Visual"] = {
193606,
245698,
},
["Semente Vil"] = {
193612,
193613,
193615,
},
["Catalizando Sequência Arcana"] = {
193618,
},
["Instruções de Bill Spearshaker"] = {
193621,
},
["Martelo de Khaz'goroth"] = {
193622,
},
["Truque com Sombras"] = {
193623,
},
["Excesso de Raio"] = {
193624,
193625,
},
["Teleporte: Castelo do Escudo Tonante (Área JxJ)"] = {
193626,
},
["Teleporte: Posto Avançado Lança de Guerra (Área JxJ)"] = {
193627,
},
["Impulso Melancólico"] = {
193628,
193630,
193634,
},
["Estouro Aquático"] = {
193636,
233371,
240066,
241514,
241989,
},
["Ira do Dragão"] = {
193638,
193692,
193693,
193791,
193792,
193793,
193794,
193819,
250251,
},
["Abocanhar o Osso"] = {
193639,
},
["Planejamento Elaborado"] = {
193640,
193641,
},
["Estilhaçamento Mental"] = {
193643,
},
["À Dor"] = {
193644,
},
["O Abraço da Morte"] = {
193645,
},
["Ideias de Insanidade"] = {
193647,
},
["Cosmetic - Knocked Out"] = {
193649,
193650,
},
["Backwards dash prototype"] = {
193653,
},
["Impulso de Brasavil"] = {
193658,
193659,
193660,
222035,
222036,
},
["Chama da Desgraça"] = {
193661,
193662,
193706,
193708,
201149,
207509,
207510,
},
["Águia Amaldiçoadora"] = {
193666,
},
["Remando"] = {
193667,
202034,
217888,
274493,
288893,
288908,
},
["Lâmina Brutal"] = {
193668,
},
["Fissura Dimensional Básico"] = {
193669,
193671,
193672,
193673,
193674,
193675,
193676,
193677,
},
["Roca Amaldiçoada"] = {
193670,
},
["Backwards dash prototype B"] = {
193678,
},
["Tsunami Aguabranca"] = {
193679,
},
["Chifre Celeste Filhote"] = {
193680,
},
["Espectro"] = {
193681,
195138,
216764,
243828,
243904,
244132,
468317,
},
["Chamar Tempestade"] = {
193682,
193683,
},
["Névoa dos Vigias"] = {
193684,
},
["Fall of Ysera phase 2 to 3 play scene"] = {
193685,
},
["Talho Rasgado"] = {
193686,
400941,
},
["Summon Sand Piper"] = {
193687,
},
["Generic Teleport Flying/Falling Player To Safe Loc Area Aura (Draenor)"] = {
193690,
},
["Generic Teleport Safe Loc (Draenor)"] = {
193691,
},
["Corcel de Guerra Prestigioso"] = {
193695,
},
["Bum!"] = {
193697,
},
["Maldição da Bruxa"] = {
193698,
193700,
193712,
193716,
193717,
193720,
194197,
},
["Prece Sagrada"] = {
193703,
193715,
193725,
193734,
193741,
193823,
193835,
193836,
193855,
193858,
193881,
193882,
193961,
193962,
193994,
193995,
196600,
},
["Pronto para Cavalgar"] = {
193707,
},
["Warrior Order Formation Scene"] = {
193709,
},
["Cancel/Complete Scene - Order Formation"] = {
193711,
},
["Núcleo Infernal Fumegante"] = {
193713,
193714,
241200,
241201,
},
["Deslocamento Zen"] = {
193721,
},
["Permanent Feign Death (Dead, untrackable, Immune, Burned Visual - Fel)"] = {
193723,
},
["Viagem Zen"] = {
193724,
193733,
},
["Ira de Aggramar"] = {
193735,
193736,
},
["Permanent Feign Death (Dead, untrackable, Immune, Burned Visual - Fel Flames)"] = {
193742,
},
["Égide de Aggramar"] = {
193743,
193765,
193769,
193781,
193783,
193940,
193983,
193988,
193991,
194001,
194043,
194126,
202709,
202711,
234083,
234104,
234114,
234125,
235062,
235065,
235072,
235469,
235485,
235486,
235550,
235552,
238406,
238410,
239349,
239350,
241387,
},
["Recuperando o Martelo da Perdição"] = {
193745,
193746,
193747,
193749,
},
["Receita: Glifo das Asas Esfarrapadas"] = {
193748,
},
["Gateway: The Fel Hammer"] = {
193752,
203582,
},
["Caminhar no Sonho"] = {
193753,
204874,
208746,
293887,
377082,
383816,
414271,
428077,
428102,
428641,
431820,
},
["Centelha dos Naarus"] = {
193757,
205041,
},
["Ritual de Retorno"] = {
193758,
205573,
},
["Teleporte: Salão do Guardião"] = {
193759,
204287,
214991,
216920,
},
["Lâmina Maculada"] = {
193760,
},
["Ira Gasta"] = {
193763,
},
["Olhar de Magna"] = {
193764,
},
["Impacto Faiscante"] = {
193766,
193770,
},
["Cosmetic - Spell Visuals Test"] = {
193771,
},
["Eletrocutado"] = {
193772,
194902,
244748,
250224,
268021,
291534,
396553,
396556,
413567,
},
["Coletar Amostras de Raiz"] = {
193775,
},
["Extraindo Amostras"] = {
193776,
201044,
},
["Destrói Estrutura da Legião"] = {
193782,
},
["Cultivar Aethril"] = {
193784,
193809,
},
["Cultivar Folha-de-sonho"] = {
193785,
193810,
},
["Cultivar Flor-de-raposa"] = {
193787,
193811,
},
["Cultivar Fjarnskaggl"] = {
193788,
193812,
},
["Cultivar Rosa-da-luz-estelar"] = {
193789,
193813,
},
["Cultivar Maltevil"] = {
193790,
193814,
},
["Plantar Aethril"] = {
193795,
},
["Plantar Folha-de-sonho"] = {
193797,
},
["Plantar Flor-de-raposa"] = {
193798,
},
["Plantar Fjarnskaggl"] = {
193799,
},
["Plantar Rosa-da-luz-estelar"] = {
193800,
},
["Plantar Maltevil"] = {
193801,
},
["Plantar Semente"] = {
193802,
251904,
394172,
394183,
394186,
394187,
394190,
394191,
394192,
394193,
442847,
442849,
442851,
442852,
442853,
442870,
442871,
442872,
442873,
442874,
442875,
442877,
442878,
442879,
442880,
442882,
442883,
442884,
442885,
442886,
1223248,
1223249,
1223250,
1223251,
1223252,
1224740,
1224741,
1224742,
1224743,
1224744,
1224745,
1224746,
1224747,
1224748,
1224750,
1224753,
1224754,
1224755,
1224756,
1224757,
},
["Teleporte: Comerciantes de JxJ de Escudo Tonante"] = {
193807,
},
["Teleporte: Comerciantes de JxJ da Lança de Guerra"] = {
193808,
},
["Update Zone Auras and Phase Shift"] = {
193815,
},
["Saiu de Ashran recentemente"] = {
193816,
},
["Liberar Fúria"] = {
193817,
196799,
},
["Ragnarok"] = {
193826,
193827,
193828,
193845,
202494,
},
["Botarangue de Bico Espetado"] = {
193832,
},
["Arma Murloc"] = {
193834,
},
["Benção do Grande Pai"] = {
193837,
},
["Perdido no Tempo"] = {
193838,
203935,
1246797,
},
["Tatuando"] = {
193839,
},
["Frenesi de Coração Partido"] = {
193843,
},
["Espirro de Cerveja"] = {
193851,
},
["Dividir"] = {
193852,
347249,
347414,
1245634,
},
["Tinta do Parlaossos"] = {
193854,
},
["Chutar Tigela"] = {
193856,
209991,
},
["Graça de Eonar"] = {
193857,
193859,
193871,
193873,
},
["Graça Divina de Eluna"] = {
193860,
},
["Ping Target"] = {
193866,
241831,
327211,
330955,
333014,
344492,
444293,
},
["Graça Desvanecida"] = {
193867,
},
["Teleporte para dentro"] = {
193869,
},
["Tatuagens Inscritas com Runas"] = {
193872,
},
["Abolir Magia"] = {
193874,
196297,
196352,
196360,
},
["Rapidez Mental"] = {
193877,
195305,
213540,
213546,
213549,
213552,
213555,
},
["Iniciação"] = {
193878,
213539,
213541,
213547,
213550,
213553,
213556,
225596,
},
["Linha de Pensamento"] = {
193879,
195637,
195640,
213542,
213545,
213548,
213551,
213554,
228775,
},
["Disco de Norgannon"] = {
193880,
},
["Fuga Zen"] = {
193889,
194151,
},
["Fel Stone Destruction"] = {
193890,
},
["DH_Template_Passive"] = {
193891,
},
["Clone Sombrio"] = {
193892,
193893,
193894,
193895,
197701,
209233,
209234,
209235,
219083,
219085,
227652,
227653,
227654,
249072,
249073,
324979,
325169,
325444,
325928,
326199,
326698,
331820,
332281,
347280,
},
["Demônio Renascido"] = {
193897,
},
["Summon Hunter Pet - Plainstrider"] = {
193917,
},
["A Final Offer: Kil'jaeden Base FX"] = {
193920,
},
["Manada Furiosa"] = {
193923,
193924,
201430,
201591,
201594,
201610,
201631,
1258344,
1258345,
},
["Estilhaço de Empalação"] = {
193941,
},
["Poça de Gosma"] = {
193942,
194006,
},
["Broot"] = {
193943,
},
["Criar Armadilha de Campo de Estática"] = {
193945,
},
["Huln Flashback: Eche'ro Found"] = {
193946,
},
["Viking Murloc"] = {
193947,
193948,
193949,
193950,
},
["Cuspe Farpado"] = {
193951,
275113,
},
["Teia Farpada"] = {
193953,
193956,
215023,
260044,
},
["Urso"] = {
193954,
1266182,
},
["Dust Bunny Visual"] = {
193955,
},
["Arremessar Barco de Brinquedo Vraikalen - Impacto"] = {
193957,
},
["Armadilha de Urso Kvaldir"] = {
193958,
},
["História Esquecida"] = {
193959,
},
["Fúria de Golganneth"] = {
193960,
245933,
246488,
246489,
246739,
246763,
246769,
246770,
246772,
258065,
260806,
},
["Armamento Vraikal"] = {
193965,
193971,
193974,
},
["Navalhas"] = {
193967,
193968,
193969,
193973,
207174,
},
["Metamorfose de Mercenário"] = {
193970,
},
["Exaustão Titânica"] = {
193972,
},
["Skovald Intro Conversation"] = {
193975,
201938,
},
["Evocar Da-Nel"] = {
193978,
224344,
},
["Fire Effect"] = {
193981,
},
["The Coming Storm 1"] = {
193982,
},
["Cosmetic - Channel - Shackled Spirit Beam"] = {
193990,
},
["Baluarte de Khaz'goroth"] = {
193993,
194012,
},
["Força Revogada"] = {
193996,
},
["Destino do Impulso de Salto"] = {
194000,
},
["Sombras Rastejantes"] = {
194002,
232664,
232672,
234369,
234370,
234382,
},
["Tremer de Medo"] = {
194005,
},
["Test for the Aegis"] = {
194008,
},
["Test for Aegis"] = {
194009,
},
["Manual do Espreitador"] = {
194013,
},
["Ghost State V2 (Blue w/ Alpha)"] = {
194014,
310785,
},
["Eu tinha a Égide"] = {
194015,
},
["Corrupção do Caos"] = {
194016,
307019,
313283,
316821,
316822,
427329,
427433,
427461,
430511,
449292,
464919,
471002,
471024,
1237906,
1239052,
1256268,
1262937,
},
["Fortitude Mental"] = {
194018,
194022,
377065,
377066,
},
["Before the Storm Credit"] = {
194020,
},
["Prosperar nas Sombras"] = {
194024,
194025,
},
["Pensamentos Sinistros"] = {
194026,
},
["7.0 Stalker's Mark Special Loot - JPCH"] = {
194028,
},
["Liberar Kayn: Mestre"] = {
194029,
},
["Explosion Trigger"] = {
194040,
},
["Attachment Test"] = {
194045,
},
["Rylak Espectral Veloz"] = {
194046,
},
["Seta de Thalyssra"] = {
194047,
},
["Abrasar Arcano"] = {
194049,
237253,
},
["Gushing Wounds"] = {
194051,
194052,
},
["Frenesi da Morte"] = {
194053,
},
["Visão do Espreitador"] = {
194054,
},
["Saraivada de Setas de Thalyssra"] = {
194055,
195220,
195235,
},
["Erupção Pétrea"] = {
194056,
},
["Embalar Pertences"] = {
194057,
},
["Ping Nearby Stag"] = {
194061,
},
["Chamar Cervo"] = {
194062,
},
["Amor de Mãe"] = {
194064,
194070,
194071,
216319,
216320,
239859,
239860,
239863,
},
["Fluido Malevo"] = {
194073,
194091,
203527,
211833,
216689,
218157,
232128,
232129,
232130,
247267,
},
["Gravidade"] = {
194074,
194081,
213038,
213039,
213040,
1227548,
1228525,
1261173,
1261174,
1273103,
1273105,
},
["Poção da Fuga Covarde"] = {
194076,
},
["Estouro de Pesadelo"] = {
194080,
},
["Sonhos Atormentados"] = {
194085,
},
["Cosmetic - Kvaldir Fog Shield"] = {
194087,
},
["Unused"] = {
194092,
247820,
429884,
429886,
},
["Liberar as Sombras"] = {
194093,
377814,
},
["Huln Kill Stack"] = {
194094,
},
["Estouro Infernal"] = {
194098,
194100,
},
["Lodo Venenoso"] = {
194101,
194102,
},
["Pancada Venenosa"] = {
194106,
},
["Skyhorn War Harness Visual"] = {
194109,
},
["Dádiva da Tempestade"] = {
194110,
},
["Tome a Égide!"] = {
194112,
},
["Huln Flashback: Huln Eche'ro Credit"] = {
194115,
},
["Fase da Bruxa das Cinzas"] = {
194117,
},
["Chifrada Enfurecida"] = {
194118,
},
["Self Slow"] = {
194125,
},
["7.0 Dalaran - Shoe Shiner Disappear"] = {
194127,
},
["Tempestária Mylra"] = {
194134,
194212,
218153,
},
["Mylra Mount and Earth Shield Check Aura"] = {
194135,
},
["Pisada Desnorteante"] = {
194136,
194138,
194139,
},
["Lançar Corda de Subir"] = {
194137,
},
["Fel Stone Destruction Event"] = {
194141,
},
["Modificador de Escala -80%"] = {
194145,
},
["Holograma da Legião"] = {
194150,
},
["Desvanecer Fuga Zen"] = {
194152,
},
["Emergência do Anciente"] = {
194159,
},
["Couro Pétreo"] = {
194161,
194162,
194163,
},
["Escamarraio"] = {
194164,
194165,
194166,
},
["Couro Vil"] = {
194167,
194168,
194169,
},
["Dente Inteiro"] = {
194170,
},
["Garra Inteira"] = {
194171,
},
["Horror de Pesadelo"] = {
194172,
},
["Carniçaria da Legião"] = {
194173,
},
["Diário de Esfolamento"] = {
194174,
},
["Summon Hologram"] = {
194177,
},
["Evocar Anciente Protetor"] = {
194178,
},
["Esfera de Insanidade"] = {
194179,
194182,
194200,
194225,
194230,
194238,
},
["Before the Storm - Abandon"] = {
194181,
197174,
197175,
},
["Totem de Magma de Mylra"] = {
194183,
194188,
},
["Mordida Horrenda"] = {
194184,
},
["Mylra's Magma Totem Passive"] = {
194187,
},
["Surpresa de Aranha"] = {
194189,
},
["É você, surpresa!"] = {
194195,
},
["Pegando as Armíferas"] = {
194198,
194199,
194201,
},
["Evocação de Cenarius"] = {
194202,
},
["Estripamento da legião"] = {
194203,
},
["6TD_Web_B03 State"] = {
194204,
},
["Frio da Coroa de Gelo"] = {
194206,
},
["Espinhos Vis"] = {
194208,
194211,
194217,
194219,
194297,
199094,
199096,
199099,
199188,
199447,
},
["Queda de Ysera"] = {
194213,
232602,
298921,
},
["Aegis of Aggramar"] = {
194214,
},
["Foice Cósmica"] = {
194216,
194218,
194666,
194667,
198580,
205330,
227038,
},
["Estilhaço Perfurante"] = {
194220,
194221,
1216204,
},
["Atire quando quiser"] = {
194224,
},
["Canção Mortal"] = {
194228,
194241,
215588,
},
["Summon Shackled Servitor"] = {
194231,
},
["Espelho Perdido no Tempo"] = {
194233,
194812,
},
["Superaceleração da Reignição"] = {
194234,
},
["Espelho Interdimensional"] = {
194236,
194292,
194334,
194335,
194342,
194343,
194351,
194368,
194371,
194372,
194373,
194374,
194388,
194389,
194395,
194396,
194399,
194400,
194404,
194405,
194409,
194410,
194411,
194412,
194416,
194420,
194491,
194492,
194518,
194520,
195307,
195308,
195818,
195819,
},
["Paranoia Piroclásmica"] = {
194239,
},
["Aura Sórdida"] = {
194243,
},
["Canto Mortal"] = {
194245,
},
["Evocar Aviash"] = {
194255,
194256,
194359,
198214,
198216,
283259,
283264,
},
["Evocar Lasan Chifre Celeste"] = {
194258,
},
["Servidor Agrilhoado"] = {
194259,
194260,
},
["A Bruxa-Rainha - Limpar"] = {
194263,
},
["Capturar Kodo"] = {
194264,
194271,
},
["Bastão Explosivo de Cequatrum"] = {
194267,
194268,
194270,
194299,
194302,
194303,
194304,
194307,
194336,
194337,
},
["Dor Excruciante"] = {
194273,
194274,
358770,
},
["Arremessar Machadinha da Mantícora"] = {
194275,
},
["Estrepes"] = {
194278,
352936,
353071,
357306,
453458,
453459,
453460,
453461,
453462,
453464,
453465,
453466,
453467,
453468,
453469,
459998,
460004,
460005,
460006,
1294900,
1294910,
1294916,
1294917,
1294925,
1309846,
1309850,
1309856,
1315057,
},
["Summon Priestess Driana"] = {
194285,
},
["Reative Constructo Arcano"] = {
194290,
},
["Porquinho Vil"] = {
194294,
},
["Marcado para Punição"] = {
194296,
},
["Axe Impact"] = {
194300,
},
["Fúria Bestial"] = {
194306,
256971,
256986,
},
["Grandes Bolas de Fogo"] = {
194313,
},
["Consumição Eterna"] = {
194314,
},
["Pele Derretida"] = {
194315,
},
["Lampejo Cauterizante"] = {
194316,
194318,
280015,
280173,
280177,
},
["Sopro Hórrido"] = {
194317,
231340,
231351,
231353,
231354,
231356,
231359,
},
["Test Periodc"] = {
194322,
},
["Hidden No More: Eye Beam 01 [Male]"] = {
194326,
},
["Encantamento Pirético"] = {
194329,
194331,
},
["Geleia Pesada"] = {
194330,
},
["Sob o Feixe"] = {
194333,
},
["Reward 1 Invasion Credit"] = {
194338,
},
["The Coming Storm 2"] = {
194339,
},
["The Coming Storm 3"] = {
194340,
},
["The Coming Storm 4"] = {
194341,
},
["Desmantelamento"] = {
194349,
237243,
248566,
248593,
248594,
248595,
251834,
},
["Remover Foco"] = {
194350,
},
["Geth'xun Attempts to Grab Doomhammer - Scene"] = {
194353,
},
["Flamescowl Aura"] = {
194354,
},
["Sorte Sombria"] = {
194356,
},
["Aranha de Creche"] = {
194357,
},
["Cuidar"] = {
194361,
194370,
342614,
},
["Scene Cleanup"] = {
194362,
},
["Hidden No More: Eye Beam 02"] = {
194366,
},
["Hidden No More: Quest Abandon"] = {
194376,
},
["Bruma dos Sonhos"] = {
194377,
},
["Eco Perdido no Tempo"] = {
194380,
194391,
194671,
},
["Afinidade Meridional"] = {
194383,
},
["Rapineiro Vigia-noite"] = {
194393,
},
["Início do Visgo do Murquinho"] = {
194394,
},
["Caminho da Naja"] = {
194397,
},
["Raízes Podres"] = {
194401,
},
["Cobra Cuspideira"] = {
194407,
237838,
257891,
},
["Deathwing Fiery Ghost Visual"] = {
194413,
},
["Jaula Anímica"] = {
194414,
194426,
200063,
},
["Vídeo de Suramar"] = {
194415,
298925,
},
["Infusão de Saylanna"] = {
194417,
194418,
194419,
},
["Remover Infusão de Saylanna"] = {
194422,
},
["Skull Artifact Visual"] = {
194428,
},
["Nightmare Bomb [PH EFFECT]"] = {
194433,
},
["Punhalada Empesteada"] = {
194436,
},
["Coberto de visgo!"] = {
194440,
},
["Barril de Seis Quilos"] = {
194442,
194443,
},
["Lança de Eyir"] = {
194444,
194454,
},
["Visão de Escamas"] = {
194448,
},
["Spray Vil"] = {
194452,
418034,
1253811,
1253813,
},
["Bomba de Dispersão"] = {
194457,
194458,
},
["Vontade da Grã-lâmina"] = {
194462,
},
["Falcodrago Eclipse"] = {
194464,
},
["Convalescença"] = {
194465,
194507,
},
["Bicar"] = {
194469,
271295,
},
["Transferência de Pórtico"] = {
194471,
194474,
194477,
194479,
},
["Teleporte do Flashback de Huln"] = {
194472,
194587,
231726,
},
["Cutilada Infernal"] = {
194473,
219020,
239166,
252007,
},
["Runa Sagrada"] = {
194475,
194476,
1327807,
1327832,
1327833,
1327834,
1328016,
},
["Lançar Bandagem"] = {
194478,
},
["Marca dos Grislíngua"] = {
194481,
},
["Summon Belamy Brigands"] = {
194483,
},
["Force Players to Summon Mylra"] = {
194485,
},
["Salto com Lança"] = {
194489,
194490,
277495,
277496,
},
["Force Cast - Encircling Winds"] = {
194494,
},
["Agrilhoar Alma"] = {
194497,
194531,
327080,
327499,
},
["Lançar Chave de Boca"] = {
194498,
},
["Dama Escudeira Capturada"] = {
194499,
},
["Pisada Devastadora"] = {
194500,
225249,
313967,
},
["Sopro Atormentador"] = {
194501,
},
["Ataque Velado"] = {
194506,
202174,
202434,
226245,
226493,
277046,
},
["Palavra de Poder: Resplendor"] = {
194509,
218589,
},
["Luz Concentrada"] = {
194513,
290120,
292371,
292373,
292387,
292389,
292391,
292392,
292393,
292394,
292395,
292396,
292414,
292415,
339984,
1238436,
1238705,
1238712,
1241688,
1280061,
1281669,
},
["Salto da Aspirante"] = {
194515,
194516,
},
["Determinação dos Vraikalen"] = {
194524,
},
["Determinação dos Anões de Ferro"] = {
194525,
},
["Determinação dos Taunka"] = {
194526,
},
["Incitar Loucura"] = {
194529,
194533,
},
["Testing Lock"] = {
194530,
},
["Entalhador de Runas Capturado"] = {
194532,
},
["Palavra Sagrada: Santuário"] = {
194536,
194537,
},
["Summon Brackish Deluge"] = {
194540,
},
["Remover Afinidade Meridional"] = {
194542,
},
["Vontade de Nortúndria"] = {
194544,
},
["Aviltado"] = {
194546,
226203,
233757,
233795,
235009,
236632,
1266762,
},
["Saída pela Esquerda"] = {
194549,
},
["Saída pela Direita"] = {
194550,
},
["Set Self to Pit Lord Death Phase"] = {
194551,
},
["Comenda do Kirin Tor"] = {
194553,
},
["Explo-gema"] = {
194555,
},
["Summon Phoenix Egg"] = {
194556,
194567,
},
["Comenda da Lâmina de Ébano"] = {
194558,
},
["Comenda da Cruzada Argêntea"] = {
194559,
},
["Comenda dos Filhos de Hodir"] = {
194561,
},
["Comenda do Repouso das Serpes"] = {
194562,
},
["Evocar Fomentador da Guerra Cabeçada"] = {
194563,
},
["Assento do Amor"] = {
194565,
194582,
194623,
},
["Conversation: Khadgar & Saurfang"] = {
194566,
},
["Comenda do Consórcio"] = {
194568,
},
["Comenda dos Sha'tar"] = {
194569,
},
["Comenda de Thrallmar"] = {
194570,
},
["Infusion Credit"] = {
194572,
217196,
},
["Chamas da Vida"] = {
194573,
},
["Comenda da Fortaleza da Honra"] = {
194574,
},
["Comenda da Expedição Cenariana"] = {
194575,
},
["Comenda dos Defensores do Tempo"] = {
194576,
},
["Item - Hourglass of Eternity Mirror Image"] = {
194577,
},
["Comenda do Bairro Inferior"] = {
194578,
},
["Item - Ampulheta da Eternidade - Evocar"] = {
194579,
},
["Substituir Combate desarmado por 1M"] = {
194580,
},
["Item - Ampulheta da Eternidade - Forçar Lançamento do Jogador"] = {
194581,
},
["Martelo Ósseo"] = {
194583,
},
["Largar o Dedo"] = {
194594,
194595,
371952,
474190,
},
["Loucura de Morfael"] = {
194596,
},
["Tormento Primevo"] = {
194598,
},
["O momento dos amadores: Confronte a Caçadora"] = {
194600,
},
["Mácula do Mar"] = {
194602,
197262,
197264,
197517,
198110,
215670,
215672,
215695,
227937,
228054,
228088,
228102,
228515,
230268,
231329,
231459,
232375,
},
["Grito Desalmado"] = {
194603,
194841,
},
["Lança da Angústia"] = {
194604,
235923,
235924,
235932,
235933,
238442,
242605,
242606,
242607,
242608,
242796,
243644,
246708,
332251,
},
["Comenda da Expedição da Horda"] = {
194609,
},
["Seta Velada"] = {
194610,
},
["Patada Agonizante"] = {
194612,
},
["Comenda da Vanguarda da Aliança"] = {
194613,
},
["Disparo Selvagem"] = {
194614,
},
["Grito da Harpia"] = {
194616,
},
["Conjurar Olho do Infortúnio"] = {
194620,
},
["Conjurar Olhos do Infortúnio"] = {
194621,
},
["Bug Testing - Tier Transition"] = {
194622,
},
["Send Event - Inn Greeting"] = {
194624,
},
["Beam TEST"] = {
194628,
},
["Expurgar Veneno"] = {
194629,
194630,
194631,
244994,
245525,
},
["Encolhimento do Sifão de Mana"] = {
194634,
},
["Item - Ampulheta da Eternidade - Evocar Sussurro"] = {
194635,
},
["Dilaceração Maldita"] = {
194636,
},
["Maldição da Esperança"] = {
194640,
},
["Play drum 3, summon NPCs, kill credit"] = {
194647,
},
["Item - Ampulheta da Eternidade - Desaparecer Sussurro"] = {
194652,
},
["Longevidade Rúnica"] = {
194653,
},
["Acúmulo de Encolhimento do Sifão de Mana"] = {
194654,
},
["Decomposição Rápida"] = {
194662,
250241,
250694,
250696,
250697,
255203,
},
["Fúria Fantasmagórica"] = {
194663,
228611,
},
["Espírito da Jornada"] = {
194669,
208158,
214530,
256697,
368054,
368071,
368793,
368812,
},
["Em Meio ao Fogo e às Chamas"] = {
194676,
194677,
},
["Bile Podre"] = {
194686,
194687,
194688,
208044,
},
["Braceletes de Couro Bélico"] = {
194695,
194703,
194711,
},
["Cinto de Couro Bélico"] = {
194696,
194704,
194716,
},
["Guarda-ombros de Couro Bélico"] = {
194697,
194705,
194717,
},
["Calças de Couro Bélico"] = {
194698,
194706,
194712,
},
["Máscara de Couro Bélico"] = {
194699,
194707,
194713,
},
["Luvas de Couro Bélico"] = {
194700,
194708,
194714,
},
["Pisantes de Couro Bélico"] = {
194701,
194709,
194715,
},
["Gibão de Couro Bélico"] = {
194702,
194710,
194718,
},
["Braceletes de Couro Medonho"] = {
194719,
194727,
194787,
},
["Cinto de Couro Medonho"] = {
194720,
194728,
194788,
},
["Guarda-ombros de Couro Medonho"] = {
194721,
194729,
194789,
},
["Calças de Couro Medonho"] = {
194722,
194730,
194786,
},
["Máscara de Couro Medonho"] = {
194723,
194731,
194784,
},
["Luvas de Couro Medonho"] = {
194724,
194732,
194790,
},
["Pisantes de Couro Medonho"] = {
194725,
194733,
194785,
},
["Gibão de Couro Medonho"] = {
194726,
194734,
194791,
},
["Embraces Batalhantes"] = {
194735,
194743,
194751,
},
["Cinturão Batalhante"] = {
194736,
194744,
194756,
},
["Espaldares Batalhantes"] = {
194737,
194745,
194757,
},
["Perneiras Batalhantes"] = {
194738,
194746,
194752,
},
["Elmo Batalhante"] = {
194739,
194747,
194753,
},
["Guantes Batalhantes"] = {
194740,
194748,
194754,
},
["Botinas Batalhantes"] = {
194741,
194749,
194755,
},
["Cota Batalhante"] = {
194742,
194750,
194758,
},
["Embraces de Tumbescama"] = {
194759,
194767,
194796,
},
["Cinturão de Tumbescama"] = {
194760,
194768,
194797,
},
["Espaldares de Tumbescama"] = {
194761,
194769,
194798,
},
["Perneiras de Tumbescama"] = {
194762,
194770,
194792,
},
["Elmo de Tumbescama"] = {
194763,
194771,
194794,
},
["Guantes de Tumbescama"] = {
194764,
194772,
194799,
},
["Botinas de Tumbescama"] = {
194765,
194773,
194793,
},
["Cota de Tumbescama"] = {
194766,
194774,
194795,
},
["Argola Flamejante"] = {
194775,
213325,
},
["Cama de Couro para Mascote"] = {
194776,
},
["Coleira de Couro para Ajudante"] = {
194778,
213314,
},
["Assento do Amor de Couro"] = {
194779,
},
["Arnês de Montaria do Chifrancião"] = {
194780,
},
["General Trigger 10 to Chained Stuff"] = {
194802,
},
["Play drum 2, summon NPC, kill credit"] = {
194804,
},
["Play drum 1, summon NPCs, kill credit"] = {
194805,
},
["Mãe dos Diabretes"] = {
194806,
},
["Presa de Grisbocarra"] = {
194807,
},
["Lista de Receitas: Botas das Ilhas Partidas"] = {
194813,
},
["Drelanim Murmuréolo"] = {
194814,
194816,
205733,
205737,
205738,
},
["Técnica de Esfolamento: Couro Pétreo (Grau 1)"] = {
194817,
},
["Técnica de Esfolamento: Couro Pétreo (Grau 2)"] = {
194818,
},
["Técnica de Esfolamento: Couro Pétreo (Grau 3)"] = {
194819,
},
["Técnica de Esfolamento: Escamarraio (Grau 1)"] = {
194820,
},
["Técnica de Esfolamento: Escamarraio (Grau 2)"] = {
194821,
},
["Técnica de Esfolamento: Escamarraio (Grau 3)"] = {
194822,
},
["Técnica de Esfolamento: Couro Vil (Grau 1)"] = {
194823,
},
["Técnica de Esfolamento: Couro Vil (Grau 2)"] = {
194824,
},
["Técnica de Esfolamento: Couro Vil (Grau 3)"] = {
194825,
},
["Técnica de Esfolamento: Dentes Inteiros"] = {
194826,
},
["Técnica de Esfolamento: Garras Inteiras"] = {
194827,
},
["Técnica de Esfolamento: Carniçaria da Legião"] = {
194828,
},
["Técnica de Esfolamento: Estripamento da legião"] = {
194829,
},
["Receita: Gibão de Couro Bélico"] = {
194830,
},
["Exumar"] = {
194837,
},
["Test Legion Creep"] = {
194838,
},
["Tempestade Óssea"] = {
194844,
196528,
196545,
264700,
273384,
285267,
285268,
285269,
300667,
315178,
315180,
315543,
320196,
320197,
331223,
331224,
332567,
357480,
400413,
1305698,
1305699,
1305764,
1305765,
},
["Armadilha de Energia"] = {
194845,
194848,
194863,
194867,
},
["Start Scenario"] = {
194854,
195504,
199359,
199362,
200171,
200172,
200213,
200224,
201617,
201618,
202500,
202501,
203241,
203243,
},
["Granada de Fogo de Dragão"] = {
194855,
194858,
},
["Ping Nearby Bear"] = {
194857,
},
["Conflagração de Fogo de Dragão"] = {
194859,
},
["Lista de Receitas: Armadura de Couro Bélico"] = {
194862,
},
["Salto!"] = {
194864,
194874,
194908,
194934,
194944,
194950,
},
["Flecha Tóxica"] = {
194868,
},
["Controlador do Sifão de Mana"] = {
194869,
194870,
},
["Risstyn Convo 01"] = {
194876,
},
["Test Legion Spike"] = {
194877,
},
["Garras Gélidas"] = {
194878,
194879,
241267,
287626,
1292206,
1297953,
},
["Sanguessuga"] = {
194887,
194888,
215638,
215639,
},
["Summon drogbar for drum quest"] = {
194889,
},
["Receita: Armadura Batalhante"] = {
194891,
},
["Receita: Cota Batalhante"] = {
194892,
},
["Gestate Dummy"] = {
194894,
},
["Uivo Incapacitante"] = {
194896,
360096,
},
["Drum 3, summon NPC 2"] = {
194897,
},
["Receita: Elmos das Ilhas Partidas"] = {
194898,
},
["Passar de Nível: Aprendiz"] = {
194901,
},
["Possuir Fera Vil"] = {
194903,
},
["Play drum 3 summon drogbar"] = {
194905,
},
["Drum 3 aura"] = {
194906,
},
["Sub-Zero"] = {
194907,
195752,
},
["Sem Remorso"] = {
194910,
},
["Ventos Penetrantes"] = {
194911,
289625,
314132,
314134,
},
["Avanço Glacial"] = {
194913,
195975,
232752,
281491,
391892,
394500,
},
["Todos Serão Servos"] = {
194916,
},
["Pústulas Pestilentas"] = {
194917,
220211,
},
["Arma Rúnica Pestilenta"] = {
194918,
195758,
},
["Fortitude Congélida Melhorada"] = {
194920,
},
["Provocar Guardas"] = {
194923,
194967,
194968,
},
["Além dos Portais"] = {
194926,
},
["Fel Secrets: Choice - Havoc/Vengeance"] = {
194938,
},
["Fel Secrets: Havoc Spec Chosen"] = {
194939,
},
["Fel Secrets: Vengeance Spec Chosen"] = {
194940,
},
["Dominação Desencadeada"] = {
194947,
245058,
245061,
},
["Receita: Guarda-ombros de Couro Bélico"] = {
194948,
},
["Lista de Receitas: Couraria Altamontesa"] = {
194952,
},
["Genn Taunt Dreadguard 04"] = {
194954,
},
["Genn Taunt Dreadguard 01"] = {
194955,
},
["Subir de Nível: Profissional"] = {
194957,
},
["Lista de Receitas: Couraria Azsuniana"] = {
194959,
},
["Ecos da Alma"] = {
194960,
194966,
194969,
194981,
330462,
},
["Tempo de serviço em Ashran"] = {
194961,
},
["Subir de Nível: Perito"] = {
194962,
},
["Receita: Espaldares Batalhantes"] = {
194965,
},
["Play drum 2, summon NPC 2, cast"] = {
194974,
},
["Play drum 2, summon NPC 3"] = {
194975,
},
["Receita: Gibão de Couro Bélico (Grau 2)"] = {
194976,
},
["Martelo de Khazgoroth"] = {
194984,
194985,
},
["Vraikal Caído"] = {
194988,
203038,
203058,
},
["Play drum 1, summon NPC 2"] = {
194989,
},
["Armadilha Vil"] = {
194990,
194991,
214735,
214806,
254943,
},
["Cry Havoc and Let Slip the Illidari!: Allari Taught"] = {
194996,
},
["Lista de Receitas: Couraria Altamontesa Avançada"] = {
194997,
},
["Quest Complete: Exorcism"] = {
195002,
},
["Lista de Receitas: Couraria Azsuniana Avançada"] = {
195003,
},
["Teleportar para segundo"] = {
195009,
},
["Chi - Teleport to First"] = {
195010,
},
["Teleportar para terceiro"] = {
195012,
},
["Cry Havoc and Let Slip the Illidari!: Cyana Taught"] = {
195019,
},
["Cry Havoc and Let Slip the Illidari!: Kayn Taught"] = {
195020,
},
["Cry Havoc and Let Slip the Illidari!: Kor'vas Taught"] = {
195021,
},
["Cry Havoc and Let Slip the Illidari!: Mannethrel Taught"] = {
195022,
},
["Selo do Tempo"] = {
195023,
},
["Ascensão de Mayla"] = {
195026,
},
["Nuvem de Fumaça Ondulante"] = {
195027,
},
["Piloto de Retalhador"] = {
195029,
},
["Golpe Desafiador"] = {
195031,
195033,
195035,
195036,
195038,
224473,
231448,
260040,
},
["Nível de Radiação"] = {
195034,
},
["Águas Rejuvenescedoras"] = {
195043,
195046,
195060,
267602,
267606,
300557,
},
["Summon Zinnin"] = {
195044,
195045,
},
["Estraçalhar Aterrorizante"] = {
195047,
},
["Navarrogg Exit Teleport"] = {
195048,
},
["Grudes Perfuradores"] = {
195049,
},
["Olhar de Raio"] = {
195051,
195054,
195058,
195061,
210156,
210157,
210160,
210161,
235826,
235828,
235829,
235831,
253990,
253991,
253993,
253994,
},
["Ativador da Viscoerva"] = {
195053,
},
["Ping - Viscoerva"] = {
195055,
},
["Invisible Man Transform"] = {
195056,
207185,
284366,
},
["Chamado das Lâminas de Guerra"] = {
195057,
195151,
195154,
208338,
208464,
},
["Cosmetic - Channel - Helya Empowers Warswords"] = {
195062,
},
["Summon Jubeka"] = {
195065,
195066,
},
["Summon Shinfel"] = {
195067,
195068,
},
["Assumindo a Liderança da Harmonia Telúrica"] = {
195070,
},
["Libertar Kayn e Altruis"] = {
195075,
},
["Ordem da Harmonia Telúrica"] = {
195078,
},
["Transformação Gnômica"] = {
195086,
},
["Barragem Podre"] = {
195087,
195088,
},
["Saudação da Enfermeira Yang"] = {
195089,
195090,
},
["Destruir Ceifalmas"] = {
195091,
},
["Criar Receita de Couraria"] = {
195093,
},
["Talho de Coral"] = {
195094,
},
["Lista de Receitas: Couraria Altamontesa Artesanal"] = {
195098,
},
["Scout It Out: Back to Camp"] = {
195100,
},
["Lista de Receitas: Couraria Azsuniana Artesanal"] = {
195101,
},
["Colocar Baú do Defensor"] = {
195102,
},
["Carapaça Espinhenta"] = {
195103,
195104,
219171,
219174,
298909,
298938,
369823,
369826,
457872,
457873,
},
["Vulto de Xavius"] = {
195106,
208728,
209014,
},
["Dungeon Temp Nightmare Shader"] = {
195110,
},
["Visão do Martelo"] = {
195111,
},
["Visão da Esperança"] = {
195117,
},
["Force General Trigger to Kayn"] = {
195124,
},
["Consertando o Núcleo"] = {
195130,
},
["Marca Aldrachi"] = {
195131,
},
["Convocar Espíritos da Terra"] = {
195132,
195134,
},
["The Invasion of Niskara: Quest Abandon"] = {
195133,
},
["Ebyssian Conversation"] = {
195135,
},
["Summon Red Cloud"] = {
195136,
},
["Permanent Feign Death (Drowned Anim Kit)"] = {
195137,
231580,
},
["Evocar os Pedrescura"] = {
195144,
195145,
},
["Evocar os Chifre Celeste"] = {
195146,
195148,
},
["Evocar os Crina Corrente"] = {
195149,
195150,
},
["Stop the Bombardment: Illidari Foothold Demon Ward Area Trigger"] = {
195152,
},
["Stop the Bombardment: Demon Ward Defense Missile 01"] = {
195153,
},
["Cosmetic - Skin Hippogryph"] = {
195156,
},
["Push Item - Hide of Icehowl"] = {
195157,
},
["Push Item - Hide of Occu'thar"] = {
195158,
},
["Push Item - Hide of Horridon"] = {
195159,
},
["Push Item - Hide of Fenryr"] = {
195160,
},
["Push Item - Scale of Drakol'nir"] = {
195161,
},
["Push Item - Scale of Netherspite"] = {
195162,
},
["Push Item - Scale of Sartharion"] = {
195163,
},
["Push Item - Scale of Garalon"] = {
195164,
},
["Push Item - Scale of Serpentrix"] = {
195165,
},
["Push Item - Enormous Hippogryph Scale"] = {
195166,
},
["Consequência"] = {
195170,
202145,
1239041,
1239044,
},
["Conversation"] = {
195173,
195174,
195180,
195190,
195192,
195193,
195194,
195195,
195196,
195198,
195199,
195200,
195201,
195202,
195203,
195204,
195205,
195206,
195207,
195210,
195211,
195229,
195261,
195262,
195274,
195275,
195276,
195277,
195278,
195280,
195281,
195414,
195466,
195469,
195496,
195522,
195524,
195563,
195565,
195569,
195629,
195788,
195887,
195889,
195890,
195891,
195892,
195946,
195951,
195952,
195953,
195954,
195955,
195956,
195957,
195958,
195960,
195961,
195963,
195964,
195965,
195966,
195967,
195968,
195969,
195971,
195972,
195973,
195976,
195977,
195979,
195980,
195981,
195982,
196109,
196110,
196112,
196113,
196119,
196124,
196139,
196140,
196141,
196165,
196377,
196378,
197402,
197580,
197583,
197592,
197664,
197668,
197675,
197837,
197838,
197840,
197841,
197842,
199066,
199068,
199069,
199070,
199071,
199072,
199073,
199074,
199076,
199077,
199078,
199079,
199080,
199211,
199218,
199222,
199225,
199244,
199320,
199321,
199322,
199323,
199493,
199588,
199611,
199628,
199633,
199634,
199636,
199647,
199648,
199669,
199670,
199729,
199730,
199731,
199732,
199733,
199774,
199924,
199925,
199926,
199927,
199928,
199929,
199930,
199931,
199933,
199934,
199936,
199937,
199938,
199939,
199940,
199941,
199943,
199945,
199946,
199947,
199949,
199950,
200012,
200118,
200119,
200120,
200121,
200123,
200124,
200125,
200130,
200131,
200132,
200133,
200140,
200142,
200233,
200234,
200235,
200455,
200519,
201650,
203291,
203989,
204941,
205328,
209578,
209822,
209823,
213487,
213493,
213514,
214296,
214300,
214703,
214710,
223706,
223788,
223789,
223790,
223791,
223792,
223793,
223794,
223795,
223796,
223797,
223798,
223987,
224010,
224217,
224287,
224294,
224296,
236552,
236554,
236557,
237860,
239064,
239065,
239074,
239075,
240021,
240024,
240044,
240049,
240053,
240056,
240057,
240058,
240060,
241439,
242336,
242337,
242338,
242339,
242340,
242342,
242349,
242354,
243494,
244109,
244116,
244889,
245043,
245116,
245117,
246802,
246987,
246988,
246990,
247822,
247823,
247824,
248282,
248283,
248284,
248285,
248286,
248287,
248431,
248432,
248433,
248434,
248994,
250094,
250129,
250180,
250181,
250518,
250561,
250562,
250563,
250564,
250565,
250566,
250667,
250668,
250920,
250972,
251066,
251099,
251194,
251214,
251250,
251252,
251255,
251256,
251343,
251348,
251950,
251951,
252058,
252059,
252069,
252079,
252081,
252160,
252161,
252218,
252223,
252224,
252225,
252226,
252227,
252228,
252229,
252332,
252333,
252466,
252467,
252491,
252492,
252604,
252805,
252806,
252807,
252808,
252809,
252810,
252811,
252812,
252813,
252814,
252815,
252816,
252817,
252818,
252819,
252820,
252821,
252822,
252823,
252824,
252825,
252826,
252898,
252899,
252900,
252901,
252999,
253225,
253315,
253316,
253388,
253389,
253392,
253393,
253637,
253638,
253792,
253800,
253811,
253812,
253835,
253836,
255003,
255766,
255823,
255962,
256541,
256839,
256840,
256844,
256904,
256905,
256906,
256907,
256908,
258350,
258542,
259238,
259636,
259637,
259638,
259639,
259640,
259641,
259642,
259643,
259644,
259645,
259646,
259647,
259648,
259649,
259650,
259651,
259652,
259653,
259987,
260637,
260862,
260863,
261408,
261449,
261450,
261451,
261452,
261453,
261454,
261455,
261456,
261493,
261494,
261495,
262179,
262180,
262181,
263044,
263045,
263047,
263048,
263061,
263062,
263131,
263132,
263161,
263162,
263230,
263233,
263298,
263300,
263387,
263388,
263456,
263457,
263507,
263508,
263836,
263837,
264601,
264602,
264695,
264696,
264707,
264716,
264717,
264718,
264719,
264721,
264722,
264723,
264724,
264726,
264727,
264728,
264729,
264781,
264782,
264808,
264809,
264822,
264824,
264850,
264851,
264932,
264933,
264934,
265058,
265059,
265406,
265795,
265796,
267123,
267124,
267125,
267126,
267151,
267352,
267353,
267363,
267365,
267829,
267946,
268090,
268092,
268093,
268097,
268098,
268100,
268102,
268104,
268105,
268106,
268107,
268108,
268109,
268110,
268111,
268112,
268113,
268114,
268115,
268116,
268117,
268118,
268119,
268120,
268121,
268123,
268124,
268132,
268133,
268134,
268135,
268136,
268137,
268138,
268139,
268141,
268142,
268143,
268145,
268146,
268147,
268149,
268150,
268151,
268152,
268154,
268155,
268156,
268157,
268159,
268160,
268161,
268162,
268163,
268164,
268181,
268182,
268189,
268190,
268318,
268319,
268320,
268321,
268323,
268324,
268325,
268326,
268327,
268328,
268367,
268368,
268379,
268380,
268404,
268406,
268445,
268449,
268453,
268454,
268455,
268456,
268487,
268488,
268588,
268601,
268606,
268614,
268628,
268630,
268633,
268635,
268687,
268688,
268821,
268822,
269012,
269014,
269158,
269159,
269488,
269489,
270712,
270715,
270716,
270725,
270726,
270728,
270729,
270730,
270731,
270732,
270733,
270735,
270736,
270737,
270738,
270739,
270740,
270741,
270743,
270744,
270745,
270746,
270747,
270748,
270749,
270750,
270751,
270752,
270753,
270754,
270755,
270761,
270762,
270763,
270764,
270765,
270766,
270768,
270769,
270770,
270771,
270772,
270773,
270774,
270775,
270776,
270777,
270778,
270779,
270780,
270781,
270782,
270783,
270784,
270786,
270787,
270788,
270789,
270790,
270791,
270792,
270793,
270794,
270795,
270796,
270797,
270798,
270799,
270800,
270801,
270802,
270803,
270805,
270806,
270807,
270821,
270822,
270840,
270847,
270848,
270849,
270850,
270851,
270852,
270853,
270854,
270855,
270856,
270857,
270858,
270859,
270860,
270861,
270862,
270863,
270864,
270880,
270883,
270884,
270906,
270907,
270909,
270911,
270912,
270913,
270914,
270915,
270916,
270917,
270918,
270919,
271081,
271082,
271085,
271086,
271088,
271089,
271090,
271091,
271235,
271236,
271469,
271470,
271471,
271472,
271473,
271474,
271475,
271476,
271477,
271478,
271506,
271507,
271512,
271513,
271514,
271515,
271516,
271517,
271521,
271522,
271523,
271524,
271525,
272198,
272199,
273442,
273582,
273584,
273585,
273586,
273588,
273589,
273590,
273591,
273592,
273593,
273594,
273595,
273596,
273648,
273649,
273879,
273880,
273881,
273882,
273894,
273925,
273926,
273928,
273929,
274622,
274640,
274641,
274666,
274667,
274668,
274669,
274670,
274672,
274673,
274674,
274675,
274677,
274678,
274679,
274681,
274863,
274864,
274865,
274866,
274867,
274868,
274869,
274870,
274871,
274872,
274873,
274874,
274875,
274876,
274877,
274878,
274879,
274880,
274881,
274882,
274883,
274884,
275075,
275938,
275939,
275941,
275942,
275943,
275944,
275945,
275946,
275947,
275948,
275949,
275950,
275951,
275952,
278238,
278451,
278453,
278586,
278590,
279188,
279192,
279279,
279280,
279625,
279627,
281500,
281645,
281646,
281647,
281649,
281693,
281697,
281967,
281972,
282639,
282640,
282641,
282643,
282644,
282645,
282646,
282647,
282648,
282649,
282650,
282651,
282652,
282653,
282654,
282655,
282656,
282657,
282658,
282659,
282660,
282661,
283115,
283116,
283119,
283120,
283154,
283155,
283355,
283356,
283568,
283569,
283702,
283703,
283820,
283821,
283822,
286013,
286014,
286507,
286513,
286678,
286679,
287148,
287248,
287489,
287555,
287577,
287584,
287618,
288367,
288762,
288805,
288886,
289008,
289010,
289020,
289029,
289046,
289049,
289056,
289227,
289231,
289309,
292546,
292548,
292549,
292554,
295103,
295104,
295105,
295106,
297884,
297885,
297886,
297887,
298506,
298773,
298775,
298778,
298780,
299633,
299634,
299635,
299636,
299637,
299638,
299639,
299640,
299641,
299642,
299643,
299644,
300089,
300094,
300592,
300725,
303066,
316681,
316682,
327033,
327034,
327035,
327036,
327333,
331184,
331720,
331724,
333025,
333026,
333169,
338440,
339592,
344514,
1229004,
},
["Chapéu de Pirata"] = {
195175,
195184,
195208,
195209,
240354,
252046,
257086,
258160,
272859,
283236,
344769,
},
["Tridente Sashj'tar"] = {
195179,
195186,
},
["Talho Medular"] = {
195182,
290541,
290558,
316746,
},
["Conversar com Cativo Naufragado"] = {
195183,
},
["Contramedida"] = {
195189,
1298988,
},
["Ativar Contramedidas"] = {
195213,
196169,
200364,
},
["Tapa-olho"] = {
195219,
284907,
},
["Startquest Choice 1"] = {
195221,
},
["Açoite Trovejante"] = {
195222,
207835,
213430,
},
["Startquest Choice 2"] = {
195223,
},
["Startquest Choice 3"] = {
195224,
},
["Stop the Bombardment: Legion Devastator Missile Visual"] = {
195226,
},
["Câmara Fria"] = {
195227,
198229,
},
["Summon Archmage 3"] = {
195228,
},
["Permanent Feign Death (Burned, Stun, Untrackable, Uninteractible, Immune)"] = {
195230,
},
["Helya Emerge"] = {
195231,
},
["Almas Consumidas"] = {
195233,
},
["Chamar Aquáticos"] = {
195234,
},
["Modificador de Escala -90%"] = {
195239,
},
["Guelras de Navalha"] = {
195240,
},
["Receita: Argola Flamejante"] = {
195241,
},
["Almas Coletadas"] = {
195242,
254974,
},
["Luz nos seus Pés"] = {
195244,
199401,
199407,
},
["Interact demon vellum, summon NPCs, kill credit"] = {
195246,
},
["Bolha-prisão"] = {
195253,
},
["Foice Giratória"] = {
195254,
196517,
224718,
},
["Larry Test Polymorph Blue Jewel"] = {
195257,
},
["Faca de Esfolamento da Mãe"] = {
195258,
195260,
},
["Evocações da Arquimaga Modera"] = {
195264,
},
["Céus Escuros"] = {
195265,
},
["Arte da Morte"] = {
195266,
},
["Poder de Mil Garças"] = {
195269,
},
["Entrar no Redemoinho"] = {
195271,
196756,
},
["Armadura Reforçada"] = {
195282,
212277,
232046,
232244,
253084,
267279,
},
["Embalo de Fogo"] = {
195283,
1224108,
1224110,
},
["Summon Kor'vas Bloodthorn"] = {
195286,
},
["Evocar Kayn Solfúria"] = {
195287,
222951,
},
["Punhos dos Ventos"] = {
195291,
},
["Brado Debilitante"] = {
195293,
219053,
258128,
},
["Karma Bom"] = {
195295,
195312,
195318,
280195,
285594,
},
["Entrar no Redemoinho Maior"] = {
195296,
},
["Foco Espiritual"] = {
195298,
280197,
},
["Estado Fantasma"] = {
195299,
1239978,
},
["Transferir o Poder"] = {
195300,
195321,
395342,
},
["Projeção Arcana"] = {
195301,
225212,
303674,
1303983,
},
["Turbilhão Aquático"] = {
195309,
},
["Salto do Erasmus"] = {
195310,
},
["Interact Dormant Quill, kill credit"] = {
195313,
},
["Receita: Arnês de Cavagaldura de Couro"] = {
195314,
},
["Carícia Gelada"] = {
195315,
},
["Era do Gelo"] = {
195317,
},
["Interact Dormant Broom, kill credit"] = {
195319,
},
["Livre Estou"] = {
195322,
212378,
212416,
},
["Expurgar Fenecidos"] = {
195325,
197242,
},
["Lista de Receitas: Couraria Vil"] = {
195326,
},
["Defensor dos Fracos"] = {
195329,
195330,
},
["General Trigger (Override Points) (AE)"] = {
195331,
295385,
413171,
},
["Forjado pelo Demônio"] = {
195333,
},
["Interact Dormant Lantern, kill credit"] = {
195337,
},
["Finish druid quest, kill credit"] = {
195339,
},
["Chamado do Artefato"] = {
195343,
},
["Chamado do Cristal"] = {
195344,
},
["Veias Congeladas"] = {
195345,
},
["Clareza de Pensamento"] = {
195351,
},
["A Fúria das Tempestades"] = {
195352,
},
["Quest Accept"] = {
195353,
356686,
},
["Escudo de Alodi"] = {
195354,
},
["Formação da Ordem dos Magos"] = {
195356,
},
["GoGoGo Cancel"] = {
195358,
},
["Juramento do Clarividente"] = {
195359,
381785,
381786,
},
["Andar de Avião"] = {
195361,
},
["Energia da Nascente da Noite"] = {
195362,
214571,
214572,
214577,
},
["Fúria Colérica"] = {
195363,
197156,
222266,
391078,
451327,
463457,
},
["Cancel Fly Plane"] = {
195364,
},
["Ondino Fétido"] = {
195368,
},
["Aventureiro Folhacardo"] = {
195369,
},
["Gatinho Sabre Erguido"] = {
195370,
},
["Leave satyr at Felblaze, kill credit"] = {
195371,
},
["Leave satyr at temple, kill credit"] = {
195373,
},
["Demon Flyover Scene"] = {
195374,
},
["Bolha Periódica"] = {
195375,
},
["Falar com os Espíritos da Água"] = {
195376,
},
["Atador da Luz Meridiana"] = {
195379,
},
["Murquinho é amigo dos murlocs"] = {
195382,
},
["Leylight Binder - Red"] = {
195384,
},
["Leylight Binder - Orange"] = {
195385,
},
["Dádiva do Torneio"] = {
195386,
},
["Golpes Suavizados"] = {
195389,
},
["Spawn Demons"] = {
195390,
},
["Justador"] = {
195391,
214626,
},
["Create TH Conversation"] = {
195398,
195404,
195406,
195408,
195411,
195413,
195415,
195426,
195436,
195443,
197276,
197389,
197404,
197405,
198671,
198701,
198705,
198707,
198710,
198711,
199122,
199123,
199124,
199125,
199583,
199608,
200668,
200670,
200673,
200690,
200792,
200801,
200893,
200894,
200895,
200971,
201029,
201034,
201103,
201104,
201105,
201106,
201107,
201254,
201282,
201338,
201339,
201341,
201851,
201878,
201912,
201914,
201916,
201955,
202050,
202185,
202738,
203799,
204096,
204097,
204098,
204103,
204104,
204105,
204106,
204107,
204108,
204111,
204112,
204113,
204115,
204116,
204117,
204187,
204188,
204189,
204296,
204297,
204298,
206571,
206713,
206772,
206773,
206990,
207008,
207153,
207464,
207468,
207470,
207474,
207475,
207476,
207478,
207521,
207522,
207530,
207539,
207585,
207660,
207661,
208241,
208356,
208358,
208360,
208374,
208389,
208390,
208393,
208395,
208404,
208455,
208456,
208476,
208477,
209147,
209295,
209299,
209319,
209320,
209345,
209362,
209372,
209382,
209383,
209384,
209392,
209445,
209451,
209535,
210459,
210473,
210497,
210640,
210668,
210717,
211216,
211420,
211456,
211463,
211560,
211564,
211688,
211690,
211694,
211728,
211730,
211731,
211738,
211753,
211820,
211823,
211824,
211826,
211827,
211960,
212050,
214080,
214874,
215162,
215163,
215379,
215408,
215609,
216237,
218937,
218939,
228475,
228498,
228680,
228681,
231307,
232540,
232570,
232571,
246077,
246079,
246226,
246227,
247047,
247052,
247053,
247055,
250200,
250202,
251632,
251633,
251848,
251850,
251886,
251887,
262068,
262866,
268661,
275716,
},
["Estouro de Ventania"] = {
195399,
195403,
356335,
},
["Recuo Sombrio"] = {
195402,
196625,
},
["Berloque JxJ de Mercenário"] = {
195405,
},
["Exibição do Torneio"] = {
195407,
},
["Canalizar Magia"] = {
195417,
195421,
196658,
196660,
196676,
196706,
196711,
196715,
200274,
200447,
},
["Recusa de Serviço"] = {
195431,
195437,
},
["Prisão Rúnica"] = {
195442,
195464,
},
["Gelado até a Alma"] = {
195446,
195448,
288980,
338325,
},
["Lâmina Soturna"] = {
195452,
203867,
222018,
224991,
},
["Summon Aethas"] = {
195454,
},
["Efeitos do Bastão Syxsehnz"] = {
195461,
},
["Crédito de Começo do Folhacardo Afanador"] = {
195468,
},
["Acionar Baú com Armadilha"] = {
195470,
},
["Visgo Abrasivo"] = {
195473,
},
["Runa Estilhaçada"] = {
195474,
195493,
198962,
228391,
277486,
},
["Eu sou um Arpão"] = {
195476,
},
["Deixar Veículo de Murquinho"] = {
195477,
231127,
},
["Condição para Deixar o Veículo de Murquinho"] = {
195478,
},
["Entusiasmo e Vigor"] = {
195483,
195488,
195497,
},
["Baú Não Tão Inocente"] = {
195484,
},
["Armadilha de Baú do Tesouro Desarmada"] = {
195492,
},
["Summon Spiders"] = {
195494,
197408,
},
["Broche de Prata Guilneano"] = {
195498,
},
["Especial de Borraquilha"] = {
195499,
195500,
195502,
},
["Cofre de Bar"] = {
195501,
},
["Pavio Curto"] = {
195505,
196326,
229621,
473115,
473117,
473119,
},
["Machado Afiado"] = {
195506,
195508,
},
["Feridas Corrompidas"] = {
195507,
205631,
},
["Disfarce de Folhacardo"] = {
195509,
},
["EJETAR!"] = {
195510,
},
["The Invasion Begins: Throw Glaives"] = {
195514,
},
["Dilaceração Sombria"] = {
195520,
252709,
},
["Montar Cavalo-marinho Sashj'tar"] = {
195527,
},
["Ventania Tempestuosa"] = {
195531,
195538,
},
["Sol Congelado"] = {
195532,
195533,
195536,
},
["Summon Vampiric Felbat"] = {
195537,
},
["Corte Selvagem"] = {
195540,
},
["Mini Totem do Pesadelo"] = {
195545,
},
["Remove Passive Health Regen (70%)"] = {
195548,
},
["Teleportar para Gelo"] = {
195549,
},
["Despawn Council"] = {
195550,
196044,
},
["Respawn Council"] = {
195551,
196045,
},
["Nobambo está em movimento"] = {
195552,
},
["Ping Council"] = {
195553,
196042,
199318,
},
["Summon Mage Portal"] = {
195555,
},
["Medo Fraco"] = {
195556,
},
["Phase Prereq"] = {
195557,
196043,
199195,
199876,
200488,
259785,
261016,
261927,
},
["Martelo da Justiça Suprema"] = {
195558,
195583,
},
["Renovação Interior"] = {
195559,
195606,
},
["Nuvem de Fogo"] = {
195560,
195566,
},
["Bicada Cegante"] = {
195561,
233400,
258822,
291399,
394746,
},
["Pão com Manteiga de Amendoim e Geleia"] = {
195562,
},
["Banido"] = {
195564,
},
["Portal em Queda"] = {
195570,
195572,
},
["Esmagamento Sórdido"] = {
195571,
253987,
},
["Porrada Esmagadora"] = {
195575,
},
["Bruma Revolta"] = {
195576,
195577,
},
["Lança Fantasma"] = {
195579,
},
["Lança dos Malditos"] = {
195580,
},
["Mordida Infernal"] = {
195581,
198603,
},
["Estocada Fantasmagórica"] = {
195582,
},
["Barril Fumegante"] = {
195586,
195598,
195603,
},
["Piscada Flamejante"] = {
195590,
195631,
195632,
195669,
},
["Bola d'Água"] = {
195595,
240478,
247041,
257968,
258050,
1297596,
},
["Rápido como o Vento"] = {
195599,
195605,
},
["Sincelo Preto"] = {
195600,
195609,
195611,
},
["Abrir Portal da Legião"] = {
195604,
},
["Forçar Medalhão Mercenário"] = {
195607,
},
["Kill Credit: \"Bad Intentions\" Feathersong Quest Gossip"] = {
195612,
},
["Item - Pocket Portal Imp Summon"] = {
195613,
},
["Criar Caixote de Armaduras de Malha"] = {
195614,
},
["Gelo Preto"] = {
195615,
},
["Montaria de Mercenário"] = {
195616,
195714,
195715,
195716,
195717,
195718,
195719,
195721,
195722,
195723,
195725,
195729,
195730,
261409,
261410,
261411,
261412,
281140,
281141,
},
["Path of Huln - Start Ping"] = {
195623,
},
["Spirit Journey Cancel"] = {
195624,
},
["Portal do Pesadelo de Bolso Periódico"] = {
195626,
},
["Oportunidade"] = {
195627,
279876,
473192,
1254567,
},
["Lutador Evasivo"] = {
195630,
},
["Tesouro Enganado"] = {
195633,
},
["Fogos de Artifício para Armadilha do Tesouro"] = {
195634,
},
["Vai e Volta"] = {
195639,
},
["Baú do Tesouro Desarmado"] = {
195641,
},
["Irrupção de Poeira"] = {
195642,
242050,
246559,
262758,
262845,
319737,
322346,
322910,
},
["The Gauntlet Event: The Gauntlet Event TH Warning Conversation"] = {
195644,
},
["Cancel Nobundo Aura"] = {
195648,
},
["Tesouro Sem Fim"] = {
195649,
},
["Ventos Contrários"] = {
195650,
195651,
195653,
196061,
196062,
209867,
209868,
216748,
216749,
388369,
388398,
388401,
388407,
388410,
388988,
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
["Memória de Convergência"] = {
195655,
},
["Fim do Tesouro"] = {
195663,
},
["Gateway Trigger"] = {
195670,
},
["Tambor Alto"] = {
195672,
206155,
206159,
},
["Chifres Afiados"] = {
195673,
},
["Blazesight Occulus Summon Cosmetics"] = {
195678,
},
["Vermes de Sangue"] = {
195679,
197531,
198494,
282157,
},
["Último Baú do Tesouro"] = {
195680,
},
["Tambor Médio"] = {
195681,
206156,
},
["Olhar Incendiário"] = {
195682,
195688,
195703,
},
["Tambor Baixo"] = {
195685,
},
["Tambor Mais Baixo"] = {
195686,
},
["Lower Drum Aura"] = {
195687,
},
["Low Drum Aura"] = {
195689,
},
["Medium Drum Aura"] = {
195690,
},
["High Drum Aura"] = {
195691,
},
["Acionar Tesouro Sem Fim"] = {
195692,
},
["Drum Jump Aura"] = {
195695,
},
["Ascendência Vil"] = {
195697,
195705,
},
["Drump Jump Aura"] = {
195698,
},
["Summon Fury Manifestation"] = {
195700,
},
["Localizar Bicho"] = {
195702,
},
["Encontrou Bicho"] = {
195704,
},
["Visão do Aspecto Verde"] = {
195708,
},
["Medalhão Honorável"] = {
195710,
},
["Summon Lohfal Riverhide"] = {
195711,
},
["Kill Credit: Level Up Expert"] = {
195713,
},
["Garradas Selvagens"] = {
195720,
253984,
369157,
369160,
},
["Surra Selvática"] = {
195724,
270121,
275086,
1303481,
1303488,
1303490,
},
["Item - Pocket Portal Imp Instakill"] = {
195733,
},
["Escolhido de Sargeras"] = {
195734,
195735,
197436,
},
["Red Cloud Cosmetic"] = {
195736,
},
["Nevoeiro Vol Sombrio"] = {
195741,
},
["Feixe Rosa"] = {
195743,
},
["Saraivada Antiaérea"] = {
195744,
},
["Rivermane War Harness Visual"] = {
195746,
},
["Summon Halewa Lightwind"] = {
195749,
},
["Summon Worn Doll"] = {
195753,
},
["Summon Garuu Stonetail"] = {
195754,
},
["Corrente Eterna"] = {
195755,
},
["Examinando Corpo"] = {
195759,
},
["Discos Titânicos"] = {
195762,
195763,
},
["Impacto Purificador"] = {
195764,
195770,
218842,
},
["Ativar Orbe Guardião"] = {
195765,
},
["Conversa de Wrathion"] = {
195766,
},
["Malho Negro"] = {
195767,
},
["Titan Orb Cosmetics"] = {
195768,
},
["Redução do Poder do Redemoinho"] = {
195769,
},
["Ataduras Vis"] = {
195772,
195773,
226351,
},
["Presença Plumaluna"] = {
195775,
},
["Febre Plumaluna"] = {
195776,
},
["Summon Voidwalkers"] = {
195778,
195779,
195780,
195781,
},
["Summon Moonfeather Statue"] = {
195782,
},
["Lágrimas Infelizes"] = {
195784,
195786,
195787,
},
["Ping Jubeka"] = {
195785,
199213,
},
["Talho Ardente"] = {
195789,
204669,
204694,
270368,
},
["Quarentena"] = {
195791,
195804,
195808,
195820,
195846,
},
["Drum 1 Visual Aura"] = {
195792,
},
["Drum 2 Visual Aura"] = {
195796,
},
["Drum 3 Visual Aura"] = {
195797,
},
["Ventos Sibilantes estão falando com o jogador"] = {
195798,
},
["Matriz de Defesa Forjada em Luz"] = {
195799,
195807,
195811,
195824,
},
["Pena de Luniscante"] = {
195802,
},
["Summon Torgrul"] = {
195803,
},
["Muda do Luniscante"] = {
195805,
},
["Butim do Vigilante do Caminho"] = {
195806,
},
["Gazua Adornada"] = {
195809,
195881,
},
["Sensação de Luniscante"] = {
195810,
},
["Cristal Corpus"] = {
195814,
},
["Coruje-se da Febre"] = {
195816,
},
["Ping Zinnin"] = {
195817,
196041,
199209,
},
["Seat of Command: Jace's Demon Ward Area Trigger"] = {
195821,
},
["Sentinela Forjada em Luz"] = {
195822,
},
["Kill Credit: \"End of the Line\" Feathersong Quest Gossip"] = {
195825,
},
["Quebrar Quarentena"] = {
195826,
},
["Illidari Area Trigger"] = {
195834,
},
["Moonfeather Fever Spread"] = {
195837,
},
["Unused - Moonfeather Fever Spread"] = {
195839,
},
["Unused - Moonfeather Presence"] = {
195841,
},
["Hub Intro Ping"] = {
195844,
},
["Portal Reins"] = {
195847,
},
["Âmbar Escuro Letal"] = {
195848,
},
["Azsunita Veloz"] = {
195849,
},
["Pedra Celeste Versátil"] = {
195850,
},
["Opala da Rainha Primorosa"] = {
195851,
},
["Olho da Profecia Mortal"] = {
195852,
},
["Aurorita Célere"] = {
195853,
},
["Safira da Voragem Versátil"] = {
195854,
},
["Rubiscuro Primoroso"] = {
195855,
},
["Aro de Âmbar Escuro"] = {
195856,
195902,
195923,
},
["Aro de Pedra Celeste"] = {
195857,
195903,
195924,
},
["Aro de Azsunita"] = {
195858,
195904,
195925,
},
["Pingente de Âmbar Escuro"] = {
195859,
195905,
195926,
},
["Pingente de Pedra Celeste"] = {
195860,
195906,
195927,
},
["Pingente de Azsunita"] = {
195861,
195907,
195928,
},
["Elo Profético"] = {
195862,
195908,
195929,
},
["Elo da Voragem"] = {
195863,
195909,
195930,
},
["Elo de Aurorita"] = {
195864,
195910,
195931,
},
["Pingente de Rubiscuro Mágico"] = {
195865,
195911,
195932,
},
["Medalhão de Aurorita Abençoado"] = {
195866,
195912,
195933,
},
["Gargantilha de Pandemonita Pervertida"] = {
195867,
195913,
195934,
},
["Pingente de Rubiscuro Sutil"] = {
195868,
195914,
195935,
},
["Colar da Profecia Sereno"] = {
195869,
195915,
195936,
},
["Gargantilha de Pandemonita Vingativa"] = {
195870,
195916,
195937,
},
["Amuleto da Voragem Silvestre"] = {
195871,
195917,
195938,
},
["Colar da Profecia Intrépido"] = {
195872,
195918,
195939,
},
["Amuleto da Voragem Ancestral"] = {
195873,
195919,
195940,
},
["Medalhão de Aurorita Íntegro"] = {
195874,
195920,
195941,
},
["Gorjal de Pedrafúria Furioso"] = {
195875,
195921,
195942,
},
["Gorjal de Pedrafúria Cruel"] = {
195876,
195922,
195943,
},
["Olho de Sabre"] = {
195877,
},
["Olho de Sabre da Força"] = {
195878,
},
["Olho de Sabre da Agilidade"] = {
195879,
},
["Olho de Sabre do Intelecto"] = {
195880,
},
["JoiaCraft"] = {
195882,
196067,
},
["Pedra-da-fala"] = {
195883,
},
["Nevoeiro Místico"] = {
195886,
196026,
},
["Thalyssra Transition Guardian Aura"] = {
195888,
228954,
},
["Mapa da Missão"] = {
195894,
},
["Adaptado"] = {
195901,
336139,
},
["Evocação do Sangue"] = {
195947,
195959,
203381,
203405,
203452,
},
["Caminho das Folhas de Elothir"] = {
195948,
},
["Caminho de Elothir"] = {
195949,
},
["Bloco de Geada"] = {
195962,
},
["Mist Vulpes Passive"] = {
195974,
},
["Martelo de Ferreiro"] = {
195978,
389594,
},
["Gelo Frágil"] = {
195983,
201155,
},
["7.0 Stalker's Mark Special Loot Bomb- JPCH"] = {
195990,
},
["Amigo de Bolso"] = {
195991,
},
["Amizade de Bolso"] = {
195994,
},
["Sangue Ladino"] = {
196000,
196001,
},
["Demon Hunter: Initial Spell"] = {
196002,
},
["The Invasion of Niskara: See phaseableMO Fel Hammer"] = {
196003,
},
["Esmagamento com Pedregulho Flamejante"] = {
196011,
},
["Fire Boulder 00"] = {
196012,
196014,
196016,
196018,
},
["Fire Boulder 01"] = {
196013,
196015,
196017,
196019,
},
["Agarrar Felo'melorn"] = {
196020,
196021,
196022,
},
["Felo'melorn"] = {
196023,
},
["_JKL Hover Test"] = {
196032,
},
["_JKL Speed Cap low"] = {
196036,
},
["_JKL Speed Cap high"] = {
196037,
},
["_JKL High Speed"] = {
196038,
},
["Ping Shinfel"] = {
196040,
},
["Elixir dos Penacanto"] = {
196046,
},
["Protocolo de Supressão"] = {
196047,
196068,
196070,
196072,
196074,
196213,
245276,
},
["Interagir: Fjolrik"] = {
196048,
203190,
},
["Interagir: Stokalfr"] = {
196049,
203198,
},
["Imagem Espelhada FOF"] = {
196050,
},
["FOF Visual Dummy"] = {
196051,
},
["Summon Soul"] = {
196053,
196073,
},
["Criar Escama de Dragão Azul"] = {
196054,
},
["Salto Duplo"] = {
196055,
371587,
396850,
396853,
404605,
404606,
},
["Huln Flashback: Longer Blackout"] = {
196056,
},
["Receita: Cota Batalhante (Grau 2)"] = {
196065,
},
["Coletando Espinhascos"] = {
196069,
},
["Espreitador Vil"] = {
196075,
196077,
},
["Chutes Tornado"] = {
196082,
261683,
},
["Descer ao Geodomo"] = {
196083,
207282,
},
["Portal Explosion"] = {
196084,
},
["Força Purificante"] = {
196088,
196115,
},
["Consumo de Amigo de Bolso"] = {
196089,
},
["Nota de Kel'danath 01-02"] = {
196091,
},
["Nota de Kel'danath 03"] = {
196092,
},
["Teleporte para a Grota Pedrescura"] = {
196094,
196095,
},
["Segurando o Caldeirão Drogbariano"] = {
196096,
},
["Contorça-se em Agonia"] = {
196102,
},
["Contágio"] = {
196105,
267242,
337959,
337961,
453096,
},
["Mrrglrr!"] = {
196107,
196108,
},
["Garras Serrilhadas"] = {
196111,
200409,
273624,
286673,
286674,
334971,
1237601,
1269908,
},
["Kill Credit for Scenario Completion"] = {
196116,
},
["Inspecionando Diário"] = {
196117,
},
["Golpe Amplo Decepador"] = {
196122,
275090,
},
["Garras Ardentes"] = {
196126,
401325,
401327,
401330,
401339,
403120,
417928,
424646,
1253519,
1253520,
1253521,
},
["Trombada do Malho Imponente"] = {
196130,
},
["Aplicação do Tambor Trovejante"] = {
196131,
},
["Thunder Drum Circle Credit"] = {
196132,
},
["Ímpeto da Maré"] = {
196133,
196135,
393006,
393011,
393012,
393013,
393023,
393025,
393026,
393033,
393046,
},
["Ataque à Fundição"] = {
196134,
},
["Moldagem de Runas Instável"] = {
196136,
},
["Rachador da Rocha Negra"] = {
196138,
},
["Areias Cegantes"] = {
196154,
},
["Reconhecimento da Crematória"] = {
196163,
196168,
196193,
196212,
196323,
196324,
},
["Purificar Alma"] = {
196166,
323436,
},
["Acovardar Canalizado"] = {
196167,
},
["Nota de Kel'danath 04"] = {
196172,
},
["Nota de Kel'danath 07"] = {
196173,
},
["Nota de Kel'danath 08"] = {
196174,
},
["Carapaça Blindada"] = {
196175,
448179,
},
["Summon Guardian - Taldranis"] = {
196176,
},
["Maintained Summon Guardian - Taldranis"] = {
196177,
},
["Testing the Metal - Kill Credit"] = {
196182,
},
["Estilhaço de Carapaça Blindada"] = {
196183,
},
["Assumindo Controle"] = {
196184,
203269,
203438,
203442,
203459,
1220421,
1231305,
1232586,
},
["Kel'danath Note Cover Spell"] = {
196185,
},
["Garras Sangrentas"] = {
196189,
239543,
239545,
296261,
296263,
385737,
},
["Pulo da Ponte"] = {
196191,
},
["Banir Falso"] = {
196192,
},
["Suspiro Trovejante"] = {
196198,
},
["Garras Esmagadoras"] = {
196201,
196203,
},
["Rasgando Tempo e Espaço"] = {
196204,
},
["Resummon Council"] = {
196205,
},
["Mestre do Desastre"] = {
196211,
},
["Instabilidade Caótica"] = {
196217,
},
["Conversa: Refugiados Crina Corrente 001"] = {
196219,
},
["Lâmina Ondulante"] = {
196220,
196221,
},
["Plantar as Sementes"] = {
196226,
},
["Chamas Residuais"] = {
196227,
411894,
411895,
411896,
},
["Summoned Effect"] = {
196229,
199249,
},
["Pega-almas"] = {
196234,
196236,
},
["Trono de Comando"] = {
196235,
196288,
196404,
},
["Cura da Natureza Aprimorada"] = {
196240,
392378,
},
["Conversa: Civis Totem de Sangue 001"] = {
196241,
},
["Purificação Aprimorada"] = {
196248,
393024,
},
["Purificar o Espírito Aprimorado"] = {
196250,
383016,
},
["Summon Mistress of Misery"] = {
196251,
202726,
},
["Summon Grimguard"] = {
196252,
202728,
},
["Purificação da Alma"] = {
196257,
},
["Fogo do Céu"] = {
196258,
},
["Cura Natural"] = {
196259,
},
["Desintoxicação Dupla"] = {
196260,
},
["Desintoxicação Rápida"] = {
196261,
},
["Vigor Profano"] = {
196263,
428921,
},
["Send Event - Objective Complete"] = {
196264,
199498,
200135,
200263,
},
["Reconhecimento de G'Hanir"] = {
196265,
196266,
},
["Lançamento de Maçã"] = {
196267,
196268,
},
["Inspiração Sombria"] = {
196269,
196606,
267157,
274264,
},
["Espreitadores do Medo Aprimorados"] = {
196272,
196275,
},
["Mão da Ruína"] = {
196283,
},
["Modificador de Escala 85-100%"] = {
196285,
},
["Talho Desajeitado"] = {
196289,
},
["Tempestade Turbulenta"] = {
196296,
196298,
196299,
278719,
279513,
279515,
},
["Seta Demoníaca"] = {
196300,
242955,
264178,
280127,
280381,
403090,
418539,
464915,
},
["Devorador de Vida"] = {
196301,
},
["Poder da Terra"] = {
196302,
},
["Luta Eterna"] = {
196304,
196305,
},
["Fatia de Cone Próxima"] = {
196308,
},
["Fatia de Cone Média Próxima"] = {
196309,
},
["Fatia de Cone Média"] = {
196310,
},
["Fatia de Cone Média Afastada"] = {
196311,
},
["Fatia de Cone Afastada"] = {
196312,
},
["Evocar Coletador"] = {
196315,
196405,
},
["Colher Plantações"] = {
196317,
},
["Queda Pesada"] = {
196319,
},
["Impacto da Fênix"] = {
196325,
},
["Fênix Renascida"] = {
196327,
205393,
205409,
215773,
215775,
328736,
453123,
1219304,
1219305,
},
["Iguaria Brisazúli"] = {
196328,
},
["Evocar Matador"] = {
196329,
196407,
},
["Evocar Basilisco Morto do Matador"] = {
196330,
},
["Magni Visita"] = {
196333,
},
["[PH] Mana Missile"] = {
196334,
196336,
},
["Rugido do Draco"] = {
196335,
},
["Evocar Cara da Vela"] = {
196337,
},
["Trago da Caminhada no Mar"] = {
196338,
196344,
206905,
},
["Sair do Teleporte"] = {
196340,
290763,
292712,
362201,
364414,
},
["Abraço de Zanzil"] = {
196342,
},
["Abraço Doloroso de Zanzil"] = {
196343,
},
["Salto Penoso"] = {
196346,
196348,
196354,
197709,
198095,
198269,
203600,
},
["Visita Especial"] = {
196350,
},
["Eitrigg Visita"] = {
196351,
},
["Confiar na Luz"] = {
196355,
196356,
},
["Pode Rezar"] = {
196358,
391186,
},
["[PH] Arcane Nova"] = {
196359,
},
["Desintoxicação Purificante"] = {
196365,
196369,
},
["Evocar Cara Minerador"] = {
196367,
},
["Canal Vil"] = {
196368,
213626,
233436,
233446,
234798,
234859,
468600,
},
["Artifact Shrine XP Boost"] = {
196374,
},
["Pelagem de Couro Pétreo Raspado"] = {
196375,
},
["Rasgo Penoso"] = {
196376,
},
["Couro Pétreo Curtido"] = {
196379,
},
["Corda de Arrasto do Basilisco"] = {
196380,
},
["Reação Arcana"] = {
196381,
211773,
},
["Revestimento de Couro Pétreo"] = {
196382,
},
["Gáspea de Couro Pétreo"] = {
196383,
},
["Exterior de Bota de Couro Pétreo"] = {
196384,
},
["Tira de Couro Pétreo"] = {
196385,
208615,
},
["Ping Player"] = {
196386,
196389,
220707,
223936,
234666,
235024,
235203,
235577,
241599,
244648,
250017,
},
["Couro Vil Raspado"] = {
196387,
},
["Couro Vil Curtido"] = {
196388,
},
["Pó do Basilisco"] = {
196390,
},
["Sobrecarga de Mana"] = {
196392,
296072,
296074,
296075,
299522,
299624,
299875,
299876,
},
["Correia de Couro Vil"] = {
196395,
},
["Montaria de Couro Pétreo"] = {
196397,
196648,
208705,
},
["Sabedoria das Ondas"] = {
196398,
196915,
},
["Summon Calydus"] = {
196400,
196401,
},
["Disco de Pedra"] = {
196402,
197483,
},
["Milagre Divino"] = {
196409,
226277,
},
["Erradicação"] = {
196412,
196414,
224943,
244969,
246408,
249114,
269456,
269484,
1281727,
},
["Luz nas Trevas"] = {
196415,
471668,
},
["Serenidade Agora"] = {
196416,
},
["Remove Tracking"] = {
196417,
},
["Reverência"] = {
196418,
219874,
},
["Concentração na Luz"] = {
196419,
210979,
210980,
},
["Passo Solar"] = {
196420,
},
["Sacrifício Eterno"] = {
196423,
},
["A batalha da Chapada Nevada"] = {
196424,
},
["Base de Bota de Couro Pétreo"] = {
196425,
},
["Candle Dude After Credit"] = {
196426,
},
["Botas Robustas de Couro Pétreo"] = {
196427,
},
["Máscara de Couro Bélico Bruta"] = {
196428,
},
["Palavras de Cura"] = {
196430,
},
["Remover Tomos"] = {
196431,
196433,
196435,
196436,
},
["Orientação Sagrada"] = {
196434,
},
["Guardiões da Luz"] = {
196437,
196463,
},
["Fúria das Chamas"] = {
196438,
},
["Cama de Couro Pétreo"] = {
196442,
},
["Receita: Cama para Mascote"] = {
196443,
},
["Receita: Coleira para Mascote"] = {
196445,
},
["Carpunhal"] = {
196446,
},
["Canalizar Fogo Demoníaco"] = {
196447,
196448,
196449,
224322,
281362,
409889,
409890,
1217771,
1217786,
1217787,
},
["Helya"] = {
196450,
196522,
197022,
197067,
197088,
197710,
197717,
197734,
198180,
201126,
228546,
228772,
228778,
228847,
231269,
232229,
232230,
234204,
234205,
243200,
},
["Trompa do Escudeiro de Prata"] = {
196454,
},
["Fire - Intro Boss"] = {
196455,
},
["Braçadeiras de Couro Vil"] = {
196456,
},
["Manilhas de Couro Vil"] = {
196457,
},
["Rapidez dos Ventos"] = {
196458,
},
["Arremesso de Cerco"] = {
196459,
196465,
},
["Conversa: Provocação de Frag de Torok"] = {
196464,
},
["Conversation: Torok Kill Quest Taunt"] = {
196466,
},
["Testeira de Couro Pétreo"] = {
196467,
},
["Crineira de Couro Pétreo"] = {
196468,
},
["Caparazão de Couro Pétreo"] = {
196469,
},
["Recipiente Vidroleta"] = {
196470,
},
["Patuá de Pedra de Meridiano Inerte"] = {
196471,
},
["Frasco de Vinho do Silêncio"] = {
196472,
},
["Tapeçaria Altaneira de Antes da Guerra"] = {
196473,
},
["Abridor de Cartas de Nobre"] = {
196474,
},
["Tambor de Trilha"] = {
196475,
},
["Anzol de Osso de Alce"] = {
196476,
},
["Lumepedra Polida à Mão"] = {
196477,
},
["Realejo Drogbar"] = {
196478,
},
["Arco Petralenha"] = {
196479,
},
["Taça de Diabrete"] = {
196480,
},
["Diário de Pele Arrancada"] = {
196481,
},
["Abissal Deformado"] = {
196482,
},
["Orbe do Caos Interior"] = {
196483,
},
["Cota de Galgodente"] = {
196484,
},
["Force Leatherworking"] = {
196485,
},
["Renovação Purificada"] = {
196487,
196488,
},
["Preces Santificadas"] = {
196489,
196490,
},
["Bolha de Sashj'tar"] = {
196491,
},
["Renovação da Fé"] = {
196492,
196529,
196532,
210994,
},
["Channel Magic - Small Artifact XP"] = {
196493,
},
["Perfurar a Bolha de Sashj'tar"] = {
196494,
},
["Salto Voraz"] = {
196495,
196496,
196497,
197549,
197556,
197558,
197560,
200115,
215662,
221324,
221325,
253605,
459751,
459753,
462027,
},
["Terra Indócil"] = {
196498,
366102,
366104,
366111,
366114,
366115,
395559,
395560,
395561,
395562,
395563,
395565,
},
["Channel Magic - Medium Artifact XP"] = {
196499,
},
["Channel Magic - Large Artifact XP"] = {
196500,
},
["Comunhão com a Terra"] = {
196505,
},
["Force Player to Commune with the Earth"] = {
196507,
},
["Frenesi da Garra"] = {
196512,
213735,
213736,
283067,
283072,
467021,
},
["Vinculação Mágica"] = {
196515,
},
["Fire - Boss Defeated"] = {
196520,
},
["Summon Starlight Focus"] = {
196521,
},
["Demon Detainment: Quest Complete"] = {
196523,
},
["Sinalizador da Luz Estelar"] = {
196525,
196531,
196535,
196554,
196572,
},
["Starlight Focus Visual"] = {
196527,
},
["Armadilha do Guardião"] = {
196533,
196544,
196579,
196580,
196584,
196585,
226093,
226098,
226099,
227215,
227216,
228624,
},
["Socorro dos Caídos"] = {
196537,
196539,
196547,
196548,
196551,
},
["Respeito dos Sargereis"] = {
196540,
},
["Fé Focada"] = {
196542,
},
["Conflagração do Caos"] = {
196546,
219195,
387108,
},
["Consumição Fenecida"] = {
196549,
215884,
},
["Cuidando..."] = {
196556,
},
["Summon Raging Earth"] = {
196557,
},
["Recomposição Veloz"] = {
196559,
},
["Som de Verme"] = {
196560,
196564,
},
["Fire - Boss Fight"] = {
196561,
},
["Magia Volátil"] = {
196562,
196570,
196764,
215857,
215859,
444966,
444967,
},
["Abyssal Spawn"] = {
196565,
196568,
},
["Fire - Boss Shout"] = {
196571,
},
["Receita: Montaria de Couro Pétreo"] = {
196574,
},
["Feixe de Reconforto"] = {
196577,
},
["Bênção de T'uure"] = {
196578,
196644,
},
["Olho Cristalino de Undravius"] = {
196583,
},
["Fissura Dimensional"] = {
196586,
},
["Estouro da Alma"] = {
196587,
239409,
257395,
270160,
270161,
307023,
},
["Summon Miniboss A"] = {
196588,
196619,
},
["Summon Miniboss B"] = {
196589,
196620,
},
["Summon Miniboss C"] = {
196590,
196646,
},
["Ofuscamento Mortal"] = {
196591,
237236,
},
["Deslizamento Temporal"] = {
196592,
},
["Cura Abundante"] = {
196596,
},
["Fé Renovada"] = {
196601,
341997,
},
["Servo Divino"] = {
196602,
},
["Delírio de Poder"] = {
196605,
216125,
},
["Monções"] = {
196609,
196610,
196613,
196614,
196622,
196624,
196629,
196630,
196632,
196634,
196635,
},
["Livre de Todo Mal"] = {
196611,
},
["Conversation: Kor'vas Quest Accept"] = {
196626,
},
["Adventuring Anxieties - Kill Credit"] = {
196628,
},
["Nota de Kel'danath 06"] = {
196631,
},
["Nota de Kel'danath 05"] = {
196636,
},
["Vruuuuuum"] = {
196637,
196638,
},
["Lágrima Sombria"] = {
196639,
219107,
394235,
440208,
},
["Summon Pacified Earth"] = {
196640,
},
["Carneiro de Batalha"] = {
196641,
},
["Kodo de Batalha"] = {
196642,
},
["Marcador de Missão de Evento de Batalha de Mascotes"] = {
196645,
},
["Esmaaaa-gaaaa"] = {
196647,
},
["Influência dos Astros"] = {
196649,
196663,
},
["A New Direction: Choice - Kayn/Altruis"] = {
196650,
},
["Riscado"] = {
196656,
226783,
315277,
315281,
315282,
320249,
},
["A New Direction: Chose Kayn"] = {
196661,
},
["A New Direction: Chose Altruis"] = {
196662,
},
["Ressonância Mágica"] = {
196665,
},
["Ressonância Gélida"] = {
196666,
},
["Matéria do Universo"] = {
196667,
},
["Gatilho de Matéria do Universo"] = {
196668,
},
["Corrupção Purgante"] = {
196669,
},
["Puxão"] = {
196672,
220599,
350006,
350009,
447411,
447440,
450191,
450199,
450343,
450345,
450357,
452096,
452100,
456519,
456521,
461820,
},
["Garras de Navalha"] = {
196673,
196682,
203303,
203304,
222790,
256261,
},
["Andarilho dos Planos"] = {
196674,
196675,
},
["Kill Credit: Hunting Skill"] = {
196679,
196680,
212840,
},
["Espírito de Eche'ro"] = {
196681,
},
["Evoque os Naarus"] = {
196684,
196685,
196687,
},
["Send Victory Ping"] = {
196689,
},
["Send Defeat Ping"] = {
196690,
},
["Passar Xamã Qualificado de Nível - Terra"] = {
196692,
},
["Voz Psíquica"] = {
196704,
},
["Imagem Divina"] = {
196705,
336400,
336401,
392988,
392990,
405216,
405963,
409387,
409395,
},
["Aethas"] = {
196708,
},
["Lorde das Chamas"] = {
196710,
215320,
224103,
224105,
226802,
226804,
},
["Lançar 50 Pontos"] = {
196712,
},
["50 Point Torch (Catch)"] = {
196713,
},
["Juggle Torch (Other, Slow)"] = {
196714,
},
["Juggle Torch (Other, Medium)"] = {
196716,
},
["Juggle Torch (Other, Fast)"] = {
196717,
},
["Pancada de Barril!"] = {
196720,
},
["Luz Cervejeira"] = {
196721,
325093,
},
["Alma do Místico Sacrificado"] = {
196724,
},
["Entrega Especial"] = {
196730,
196732,
196733,
196734,
287049,
287054,
1217874,
},
["Sacrificando Sevis Flameluz"] = {
196731,
},
["Sacrifício de Sevis - Eu"] = {
196735,
},
["Combo de Apagão"] = {
196736,
228563,
},
["Alta Tolerância"] = {
196737,
},
["Sessão de Golpes"] = {
196740,
196741,
},
["Órbita de Chi"] = {
196743,
196744,
196745,
196746,
196747,
196748,
},
["Diabrete Furioso"] = {
196753,
},
["Summon the Bradley"] = {
196754,
},
["Fazer Pipa Chifre Celeste"] = {
196757,
},
["Pipa Chifre Celeste Abandonada"] = {
196759,
},
["Portal do Diabrete"] = {
196760,
},
["Kill Credit: Level Up Apprentice"] = {
196761,
},
["Concentração Interior"] = {
196762,
196773,
390693,
},
["Imp Generator Portal Aura"] = {
196763,
},
["Diabretes Furiosos"] = {
196765,
},
["Summon: Brandolf"] = {
196766,
},
["Manter Evocação: Brandolf"] = {
196767,
},
["Pipa Chifre Celeste de Pena de Roca"] = {
196768,
},
["Gerador de Diabrete"] = {
196777,
},
["Anel de Osso de Águia Esculpido"] = {
196784,
},
["Mãos de Raio"] = {
196786,
220062,
},
["Vínculo Etéreo"] = {
196789,
196804,
196805,
196806,
196824,
196835,
203583,
203584,
203585,
203586,
203587,
203588,
203589,
203590,
207810,
207811,
207812,
},
["Deslocamento Pétreo"] = {
196791,
246935,
},
["Colocar Carpa"] = {
196792,
},
["Summon Flying Machine"] = {
196793,
196794,
},
["Summon Voidwalker"] = {
196795,
},
["Olhar Vil"] = {
196796,
196797,
200594,
213198,
224982,
224984,
239201,
248486,
248542,
},
["Carregar Barricada Drogbar"] = {
196803,
},
["Desolação Arcana"] = {
196807,
217986,
217995,
218000,
},
["Golpe de Mo'arg"] = {
196808,
},
["Erupção de Luz"] = {
196812,
220285,
235510,
235511,
235512,
235518,
235520,
464047,
1243852,
1246583,
1246729,
1282416,
},
["Luz Abençoada"] = {
196813,
},
["Sopro da Morte"] = {
196814,
331084,
331085,
331098,
332839,
346244,
346247,
374982,
375309,
375435,
375468,
375756,
386928,
414540,
414543,
469060,
469063,
},
["Fixar Barricada Drogbar"] = {
196815,
},
["Luz Serena"] = {
196816,
},
["Carpa Brinquedo Água Validar"] = {
196820,
},
["Prisões Abertas"] = {
196821,
196992,
196993,
197009,
197010,
},
["Alma de caçadora: Armadilha Oculta"] = {
196823,
},
["Barril Instável"] = {
196827,
},
["Glaive Rodopiante"] = {
196829,
196830,
},
["Sled Vehicle Visual"] = {
196831,
},
["Barrel Vehicle Visual"] = {
196832,
},
["Câmara da Alma"] = {
196833,
},
["Carpa Brinquedo Tempo Esgotado Desaparecimento"] = {
196837,
},
["Lançar Câmara da Alma"] = {
196841,
},
["Lançar Barricada Drogbar"] = {
196842,
196843,
},
["Alma Estilhaçada"] = {
196844,
196845,
218886,
321127,
1226493,
1296107,
},
["Majestosidade do Chifrancião"] = {
196847,
},
["Barril Flutuante"] = {
196848,
},
["Fenecido Empalado"] = {
196849,
},
["Play Summon Ysera Scene"] = {
196850,
},
["Fio de Ferro"] = {
196861,
256148,
},
["Battle Bonds - Kill Credit"] = {
196863,
},
["Mestre Envenenador"] = {
196864,
378436,
},
["Ping Oakin Touro de Ferro"] = {
196865,
},
["Pilfered Provisions Start Credit"] = {
196872,
},
["Cosmetic - Druid Morph Impact (5x)"] = {
196873,
},
["Conversa: Provocação do Cristal Pedrescura de Torok"] = {
196878,
},
["Preces Solenes"] = {
196879,
},
["Summon Scrapper"] = {
196880,
},
["Estocada Feral"] = {
196881,
196884,
202498,
202505,
215802,
1262328,
1263592,
1263594,
},
["Impacto Espiritual"] = {
196883,
274817,
298366,
},
["Sem Compaixão"] = {
196885,
198324,
198330,
228631,
228632,
228633,
},
["Bruma do Senhor do Medo"] = {
196890,
196891,
196934,
},
["Mar Indócil"] = {
196900,
},
["Demonstone Aura"] = {
196904,
},
["Raio de detecção do tubarão"] = {
196906,
},
["Evocar Pena Nevada"] = {
196908,
219906,
224263,
},
["Hunter Artifacts - Dalaran Aura"] = {
196909,
},
["Erguer Sorrateiro"] = {
196910,
198832,
198837,
248312,
},
["Técnicas Sombrias"] = {
196911,
196912,
426595,
},
["Loucura ou Brilhantismo"] = {
196920,
},
["Bater e Correr"] = {
196922,
462784,
462797,
1213890,
1219716,
},
["Mártir Fervoroso"] = {
196923,
223316,
225833,
},
["Poder do Cruzado"] = {
196926,
},
["Grupo de Abordagem"] = {
196927,
209752,
209754,
},
["Engole-alma"] = {
196930,
212746,
213003,
},
["Habilidade com Gancho"] = {
196931,
},
["Totem Vodu"] = {
196932,
196935,
268984,
268990,
269050,
297423,
},
["Explosivo Potente"] = {
196933,
246111,
455559,
455560,
455562,
455565,
455567,
455568,
469386,
470033,
},
["Saque Rápido"] = {
196938,
260381,
260382,
434701,
459794,
473380,
1279347,
},
["Destino Sinistro"] = {
196943,
327393,
327396,
327397,
367932,
},
["Mestre das Sombras"] = {
196945,
196976,
196980,
238500,
252091,
},
["Disparada Sombria"] = {
196948,
196949,
},
["Summon Shark"] = {
196950,
},
["Varinha de Hadggar"] = {
196952,
197024,
},
["Start Conversation"] = {
196954,
198417,
212441,
212442,
212443,
212444,
212445,
222500,
222525,
234102,
234307,
243326,
257353,
257360,
257361,
257362,
257365,
262222,
262258,
270135,
270138,
279106,
279107,
279113,
281483,
289130,
289136,
289455,
290018,
290126,
301801,
301932,
301967,
302785,
304195,
320643,
332715,
340775,
341211,
342336,
343471,
344409,
352437,
352770,
352989,
352990,
410921,
410922,
410923,
410924,
410925,
410926,
410927,
410928,
410929,
},
["Barragem Ardente"] = {
196956,
196967,
},
["Frost DK - Entrance"] = {
196966,
},
["[DNT] Feeding Time"] = {
196968,
},
["Marcador de Caminhada Temporal TBC"] = {
196969,
472067,
},
["Marcador de Caminhada Temporal WLK"] = {
196970,
472068,
},
["Suramar Intro - Preload Personal Phase"] = {
196972,
},
["Tiro de Bicho"] = {
196974,
},
["Conversation - Disgraced Runecarver"] = {
196975,
},
["Lançamento Arcano Direcionado"] = {
196978,
},
["Shadow Imp Spawn"] = {
196981,
},
["Energia Vil Violenta"] = {
196987,
196988,
196989,
197184,
204762,
204763,
},
["Água Viva"] = {
196994,
},
["CM Gélido - Trono 1"] = {
196999,
},
["Manobrabilidade"] = {
197000,
197003,
201188,
433871,
442254,
442255,
},
["Frost DK - Complete 1"] = {
197001,
197079,
},
["Green Shadowy Aura"] = {
197005,
},
["Entrar na Balista Sashj'tar"] = {
197006,
},
["Intenção de Matar"] = {
197007,
381630,
},
["Disparar os lasers!"] = {
197008,
197043,
},
["Living Water Aura Visual and Area Trigger"] = {
197011,
},
["Mordida Sanguessuga"] = {
197013,
256475,
262589,
265725,
265735,
314451,
361313,
},
["Shark Summon Aura"] = {
197015,
},
["Jeremy's Roots"] = {
197018,
},
["Fedeguito"] = {
197019,
197028,
},
["Mecanostruz"] = {
197021,
},
["Indo ao Ponto"] = {
197023,
},
["Eco Arcano Tênue"] = {
197027,
},
["Ping do Eco"] = {
197029,
197094,
197095,
},
["Tentáculo Sanguíneo"] = {
197035,
},
["Ativar Objetos da Prisão"] = {
197037,
},
["Perito da Selva"] = {
197038,
},
["Disparar os Lasers"] = {
197041,
},
["Portal de Investida"] = {
197048,
},
["Esconder Tyrosus"] = {
197057,
197058,
},
["Litocasca"] = {
197061,
},
["Frost DK - Complete 2"] = {
197063,
},
["Frost DK - Complete 3"] = {
197065,
},
["Investida Bravia"] = {
197066,
197508,
},
["Collecting Spirits Credit"] = {
197068,
},
["Destruir Incubadora"] = {
197069,
},
["Barragem de Pedregulhos"] = {
197070,
197074,
197077,
},
["Eco de Deciframento"] = {
197071,
},
["Blood Tendril Periodic"] = {
197072,
},
["Start Split Conversation"] = {
197075,
},
["Líder da Alcateia"] = {
197080,
452155,
452195,
},
["Fenda Rochosa"] = {
197081,
197082,
},
["Banquete da Alma"] = {
197083,
205310,
205311,
},
["Stahp"] = {
197087,
},
["Eco Arcano Lampejante"] = {
197089,
},
["Eco Arcano Pulsante"] = {
197090,
},
["Neurotoxina"] = {
197091,
206328,
273563,
280032,
},
["Blade Credit"] = {
197092,
},
["Restless Sea Victory Reward (Shrine 01)"] = {
197093,
},
["Sussurro da Morte"] = {
197096,
197097,
228417,
228570,
228587,
228589,
228591,
345864,
345963,
1299401,
},
["Cosmetic - Magic Channel Omni (State)"] = {
197100,
},
["Polimorfia: Peixe"] = {
197105,
197106,
197109,
197110,
197113,
254177,
},
["Dano de Batalha"] = {
197108,
286932,
},
["Tentáculo Perfurante"] = {
197112,
197117,
197186,
197596,
197597,
},
["Rastejar"] = {
197114,
214825,
214827,
217349,
407366,
},
["Tormented Earth Visual"] = {
197116,
},
["Launch Mardum Scenario"] = {
197118,
},
["General Trigger 10 to Hunter NPCs"] = {
197122,
},
["Player Choice"] = {
197124,
197135,
197143,
197999,
198000,
198257,
198430,
198431,
198902,
198922,
199411,
199654,
199699,
199700,
199985,
199992,
201092,
201343,
201344,
203654,
205790,
},
["Traquinagem Duradoura"] = {
197126,
},
["Sagrado"] = {
197128,
199701,
222872,
223840,
226350,
226633,
},
["Arremesso de Faca"] = {
197131,
278092,
278093,
278096,
328969,
440105,
440107,
448030,
},
["Arremesso de Faca - Pontos +1"] = {
197132,
},
["Arremesso de Faca - Pontos +5"] = {
197133,
},
["Send Rune Game Event and Destroy"] = {
197136,
},
["Reflexos Naturais"] = {
197138,
},
["Concentração dos Titãs"] = {
197139,
},
["Cobras Cuspideiras"] = {
197140,
},
["Esmagamento Tectônico"] = {
197145,
275905,
275907,
1307110,
},
["Summon Tormentor 01 (Minion)"] = {
197146,
},
["Golpe de Mão Principal"] = {
197148,
315414,
},
["General Trigger 20 to Hunter NPCs"] = {
197149,
},
["Mirror Spawn"] = {
197151,
},
["Summon Tormentor 02 (Minion)"] = {
197158,
},
["Summon Tormentor 03 (Boss)"] = {
197159,
},
["Casco de Mimiron"] = {
197160,
197161,
},
["Mandíbula do Trovão"] = {
197162,
197163,
},
["Areias Agitadas"] = {
197164,
197165,
},
["Subjugar Terra"] = {
197169,
197223,
},
["Send Disgraved Runecarver Event"] = {
197170,
},
["Revelar Atormentadores"] = {
197176,
},
["Kill Credit: \"A Way Back In\" Astoril Quest Gossip"] = {
197177,
},
["Vantagem do Caçador"] = {
197178,
211138,
},
["Visão Fantasma"] = {
197182,
197183,
},
["Perfuratriz Vil"] = {
197185,
199105,
224081,
},
["Banquete dos Vermes"] = {
197196,
197212,
},
["Dakaar Shadow Visual"] = {
197200,
},
["Frostmourne Aura 2"] = {
197202,
},
["Lançar missão de introdução das docas"] = {
197203,
197204,
},
["Fúria do Ar"] = {
197211,
400972,
},
["Cisão"] = {
197214,
197619,
216170,
417447,
451385,
451386,
457531,
467283,
},
["Portal de Ysera"] = {
197216,
},
["Socorro contra Queda"] = {
197225,
},
["Ajoelhar"] = {
197227,
},
["Play Scene: Monk - Order Pronouncement Speech"] = {
197229,
},
["Monk - Order Formation"] = {
197230,
},
["Faca Silenciosa"] = {
197231,
},
["Fluxo Sufocante"] = {
197232,
},
["Beijo do Demônio"] = {
197233,
},
["Rasgatripa"] = {
197234,
222491,
257790,
266937,
269031,
270668,
},
["Golpe de Precisão"] = {
197235,
},
["Apunhalada Energética"] = {
197237,
197239,
},
["Sopro Gasoso"] = {
197240,
197247,
197360,
219254,
219255,
},
["Reflexos Felinos"] = {
197241,
202624,
202627,
210144,
210145,
210146,
210147,
210148,
239290,
239291,
263892,
1258404,
},
["Nuvem Gasosa"] = {
197243,
197245,
219257,
220044,
},
["Armadura Fantasmagórica"] = {
197244,
},
["Spawn Imps"] = {
197246,
},
["Mestre das Feras"] = {
197248,
215779,
378007,
},
["Hati HP Tracker"] = {
197249,
},
["Língua Gancheada"] = {
197252,
197253,
},
["The Frozen Flame - Abandon"] = {
197254,
197255,
},
["Sombras Tremeluzentes"] = {
197256,
220136,
},
["Pé-de-cabra"] = {
197257,
},
["Glaive Vil"] = {
197258,
197263,
197327,
197328,
197333,
197334,
},
["Clarão de Esperança"] = {
197268,
197336,
197341,
232707,
232708,
},
["Feixe de Malfurion"] = {
197269,
},
["Faster Than Light Trigger"] = {
197270,
},
["Névoa Sugadora de Espíritos"] = {
197273,
},
["Tempestiro"] = {
197278,
197370,
197371,
},
["Test - Tic Tac Toe interact"] = {
197280,
},
["CSA Test Spell"] = {
197320,
},
["Arena de Raios"] = {
197325,
},
["Cancelar Cena do Cliente: Flashback Pré-Huln"] = {
197331,
},
["Barril Ambulante"] = {
197332,
197362,
212045,
212046,
212083,
},
["Bênção de Eche'ro"] = {
197342,
},
["Desbravador"] = {
197343,
228350,
},
["Vínculo de Hati"] = {
197344,
197401,
282143,
},
["Gradação por Nível de Item"] = {
197345,
197352,
197378,
202569,
202571,
202592,
},
["Chen Segurando Barrica e Cajado"] = {
197347,
},
["Armadilha Cruel"] = {
197348,
197349,
197379,
197757,
204348,
204384,
204435,
204436,
204440,
395834,
395835,
395836,
395837,
},
["Pinçar"] = {
197350,
},
["Summon Cloud Serpent"] = {
197353,
211870,
},
["Surto do Deus da Tempestade"] = {
197354,
197465,
197466,
},
["Cat Boss Reveal Scene"] = {
197355,
},
["Cancel/Complete Scene - Hunter Boss"] = {
197356,
},
["Boneco de Área de Efeito"] = {
197357,
212111,
},
["Vínculo com Ventobravo"] = {
197364,
},
["Profundezas Esmagadoras"] = {
197365,
292227,
303825,
303828,
428542,
1280155,
1280858,
1280860,
1280861,
1280863,
},
["Vínculo com Orgrimmar"] = {
197366,
},
["Sobrepor Poder da Fúria"] = {
197367,
},
["Mordida do Destino"] = {
197369,
},
["Especial do Trovão"] = {
197373,
},
["Borrifador para Insetos Cosmético"] = {
197377,
},
["Arma Amolada"] = {
197382,
},
["Grito do Pesadelo"] = {
197384,
},
["Detalhes da Bolsa"] = {
197387,
},
["Tempestuoso"] = {
197388,
211145,
211146,
211147,
211148,
215771,
255028,
255127,
258300,
1239182,
},
["Finalização: Eviscerar"] = {
197393,
197496,
340600,
385949,
},
["Ganhando Energia"] = {
197394,
},
["Finalização: Lâmina Soturna"] = {
197395,
197498,
},
["Vínculo Sombrio"] = {
197396,
197400,
},
["Seta de Mana"] = {
197397,
211169,
389583,
},
["Cerveja Curativa"] = {
197403,
198339,
202519,
204341,
305959,
},
["Finalização"] = {
197406,
340089,
},
["Sombra Cosmética"] = {
197407,
},
["Vídeo do Funeral"] = {
197410,
},
["Visão Escalar"] = {
197412,
},
["Sifão de Meridiano"] = {
197413,
197417,
1285923,
1285925,
},
["Nixxer da Fase da Curva do Rio"] = {
197416,
},
["Talho Vingativo"] = {
197418,
197429,
},
["Tempo Tempestuoso"] = {
197420,
200699,
398498,
398512,
398515,
398520,
398521,
398522,
398589,
398590,
404503,
404506,
404566,
404568,
404570,
404572,
404581,
404582,
},
["Riverbend Approach - Clean-Up"] = {
197424,
},
["Bote Mortal"] = {
197425,
197426,
321729,
321734,
321744,
1233459,
1270557,
1270560,
},
["Talho Vil"] = {
197427,
203637,
203641,
205046,
217939,
219047,
226730,
240202,
241212,
248509,
1293415,
1293418,
1294763,
},
["Mesa Approach - Clean-Up"] = {
197435,
},
["Avatar da Vingança"] = {
197438,
197796,
197802,
204984,
},
["Ativação de Emergência"] = {
197440,
197441,
},
["Peso Pena"] = {
197443,
},
["Raio Koda"] = {
197445,
},
["Sinalizador do Arauto da Luz"] = {
197446,
},
["Cutilada Demoníaca"] = {
197450,
},
["Raio Elothir"] = {
197452,
},
["Vento Cegante"] = {
197455,
},
["Escudo do Guardião"] = {
197456,
},
["Para o Front"] = {
197457,
},
["Kill Credit: Understone Breacher"] = {
197458,
},
["Voo para as Cataratas Silvestres"] = {
197460,
},
["Mesa Approach - Teleport 05"] = {
197461,
},
["Rio Subterrâneo"] = {
197462,
},
["Profundezas Sem Fundo"] = {
197467,
},
["Esperança Renovada"] = {
197469,
},
["Força da Alma"] = {
197470,
197535,
197548,
309525,
},
["Ael'yith - Intro"] = {
197472,
197522,
},
["Evocar Fantasma da Bruma"] = {
197473,
},
["Ael'yith - Tyndrissen"] = {
197474,
},
["Ael'yith - Ishkaneth"] = {
197475,
},
["Ael'yith - Getting Madder"] = {
197476,
},
["Ael'yith - Siphon Destroyed"] = {
197477,
},
["Object Placement Visual"] = {
197485,
},
["Mordida da Rainha"] = {
197486,
197493,
},
["Kill Credit/Teleport - Summon Ysera Scene"] = {
197487,
},
["Afinidade com Equilíbrio"] = {
197488,
197632,
},
["Instalar Armadilha"] = {
197489,
},
["Afinidade Feral"] = {
197490,
202155,
202157,
},
["Afinidade com Guardião"] = {
197491,
217615,
},
["Afinidade com Restauração"] = {
197492,
},
["Sangue Colérico"] = {
197500,
1331260,
},
["Ashran - Ativar Habilitar Montarias Voadoras"] = {
197510,
},
["Glaive Lunar Detonadora"] = {
197513,
},
["Credit - Revil Convinced"] = {
197516,
},
["Influência Astral"] = {
197524,
},
["Mordida Apodrecedora"] = {
197525,
197534,
},
["General Trigger 40 to Hunter NPCs"] = {
197533,
},
["General Trigger 30 to Hunter NPCs"] = {
197536,
},
["Canalizador Destruído"] = {
197544,
},
["Glaive Brutal"] = {
197546,
},
["General Trigger 45 to Hunter NPCs"] = {
197553,
},
["General Trigger 99 to Hunter NPCs"] = {
197555,
},
["Matança de Demônios 500"] = {
197557,
},
["Oro's Overlook: Event Start"] = {
197559,
},
["Bravura do Vingador"] = {
197561,
290495,
},
["Evocar Coelhinho de Bate-papo"] = {
197566,
},
["Teleporte para Campinho de Caça"] = {
197575,
},
["Teleporte para Salão do Mulso"] = {
197577,
},
["Erupção Vil"] = {
197579,
211881,
218621,
223800,
223801,
225084,
225238,
225256,
225258,
225266,
225267,
228896,
228903,
228904,
228905,
230120,
230123,
234346,
238492,
240361,
240494,
241555,
250903,
250906,
251748,
251749,
251750,
1218093,
1294766,
},
["Jato de Bile"] = {
197582,
197594,
},
["Hess 3 Tribos Completa"] = {
197585,
197588,
},
["Marcado pelo Verme"] = {
197591,
},
["Malgalor chega"] = {
197593,
197685,
},
["Kill Credit: \"Quality of Life\" Iadreth Found"] = {
197600,
},
["Abraço das Trevas"] = {
197603,
197604,
},
["Multidão"] = {
197607,
225288,
},
["Sangue de Demônio"] = {
197608,
197609,
},
["Segunda Shuriken"] = {
197610,
197611,
},
["General Trigger 50 to Hunter NPCs"] = {
197612,
},
["Cat Boss Runs To Cave Scene"] = {
197615,
},
["Cancel/Complete Scene - Boss To Cave"] = {
197616,
},
["Enxame de Ninhada"] = {
197627,
},
["Ensinar Pontos de voo"] = {
197631,
197633,
197634,
244467,
244468,
244469,
244470,
},
["Corrupted Wounds - AI Cast"] = {
197635,
},
["The Dawning Light - Abandon"] = {
197636,
},
["Raio da Preservação"] = {
197642,
},
["Exército Solitário"] = {
197643,
333672,
},
["Sombras Explosivas"] = {
197645,
201025,
201028,
229160,
229161,
},
["Levando a Lança"] = {
197649,
197650,
197651,
},
["Conversa com a Caçadora Noviça"] = {
197652,
},
["Val'sharah Playtest"] = {
197654,
},
["Conversa: Caçadoras Noviças"] = {
197655,
},
["Force Reaction 1 = Enemy"] = {
197656,
},
["Ebonhorn Air Event"] = {
197657,
},
["Koda Green Shout FX"] = {
197665,
},
["Impacto do Portal Koda"] = {
197667,
},
["Portal Precast Visual"] = {
197669,
},
["Lâmina da Ruína"] = {
197670,
340082,
350422,
350448,
381673,
},
["Mãos da Natureza de Elothir"] = {
197671,
},
["Pode deixar"] = {
197672,
},
["Raios Oculares"] = {
197674,
197687,
197696,
197703,
},
["Force Jewelcrafting"] = {
197676,
},
["Genn Greymane Follow-Up Conversation"] = {
197678,
},
["Remover Feridas Corrompidas"] = {
197679,
},
["Play Summon Ysera Scene REVISED"] = {
197680,
},
["Terror Inquebrantável"] = {
197681,
},
["Scenario - Advance Step Dummy Spell"] = {
197682,
},
["Phase"] = {
197683,
285821,
},
["Reactivate Ward Credit"] = {
197684,
},
["Evocar Cristal Negrastilha"] = {
197686,
},
["Feral Overrides Passive"] = {
197692,
},
["Conversa: Inflamar Crias"] = {
197693,
},
["Vela de Comando: Completa"] = {
197698,
},
["Envenenado por Veneno Vil"] = {
197702,
},
["Teste de Jared"] = {
197705,
},
["Vestimenta da Disciplina"] = {
197711,
216135,
},
["A Dor Está na sua Mente"] = {
197713,
},
["Investida Anciã"] = {
197714,
197718,
197719,
197720,
},
["O Limiar entre a Luz e as Trevas"] = {
197715,
},
["Genérico — Tremor leve da câmera com Impacto (Apenas jogadores — raio de 150 m)"] = {
197722,
},
["Force EyeBeam"] = {
197726,
197732,
},
["Agoureiro"] = {
197727,
205755,
1247499,
1253676,
1264087,
1265768,
},
["Anduin Intro Conversation"] = {
197728,
197865,
},
["Escudo de Fé"] = {
197729,
368424,
368861,
},
["Ping Anduin for Reaction on Enter"] = {
197730,
},
["Gancho Brutal"] = {
197733,
},
["Mirada do Predador"] = {
197736,
197737,
197738,
288836,
289418,
298073,
298075,
},
["Dissolver Cristal"] = {
197741,
},
["Queima Vil"] = {
197747,
216829,
},
["Trilha Vil"] = {
197748,
},
["Águas Turbulentas"] = {
197752,
197753,
197858,
358298,
394493,
394495,
394497,
394507,
},
["Summon Taxi to Val'sharah"] = {
197754,
},
["Conversation - Player Intro"] = {
197755,
},
["Kill Credit: Portal to Val'sharah"] = {
197756,
},
["Fire - Boss Talk"] = {
197760,
},
["Template Spell"] = {
197761,
237625,
},
["Ganhar Tempo"] = {
197762,
197763,
221723,
390691,
390692,
392663,
},
["Velocidade do Devotado"] = {
197766,
197767,
},
["Armadilha de Cristal"] = {
197769,
197771,
197773,
},
["Escolhido pela Luz"] = {
197772,
197775,
},
["Test Client Scene"] = {
197777,
},
["Tentáculo"] = {
197778,
201178,
201300,
269430,
277141,
285205,
306259,
405697,
405701,
405767,
405831,
407737,
407742,
407743,
},
["Domando as Sombras"] = {
197779,
},
["Luz Compartilhada"] = {
197781,
210027,
},
["Pele Noturna"] = {
197782,
},
["Salve-se: Teleporte, Loc Intermediária"] = {
197790,
},
["Salve-se: Evocar Veículo Farondis, Loc Intermediária"] = {
197791,
},
["Leaders Conversation + Kill Credit"] = {
197794,
},
["Golpe Aniquilador"] = {
197807,
197829,
},
["Malfurion - Pré-lançamento - Mãos da Natureza"] = {
197808,
},
["Malfurion - Mãos da Natureza"] = {
197809,
},
["Batida Cruel"] = {
197810,
},
["Barreira para o Devoto"] = {
197815,
},
["Enveloping Darkness: Periodic Aura"] = {
197820,
},
["Solo de Brasavil"] = {
197821,
},
["Enveloping Darkness: Periodic Trigger"] = {
197822,
},
["Dê a carta de Varian ao jogador"] = {
197826,
},
["Sigurd Kill Credit"] = {
197830,
},
["Fé Corrompida"] = {
197831,
197832,
},
["The Fel Hammer Beam Event: Fel Beam from Top to Bottom Bunny"] = {
197833,
},
["Tempestade de Shurikens"] = {
197835,
203869,
212743,
224990,
235847,
1269340,
1269678,
1279401,
},
["The Fel Hammer Beam Event: Bottom Bunny Fel Orb & Grow Aura"] = {
197836,
},
["Ventos Tormentosos"] = {
197839,
198213,
400142,
417368,
},
["The Fel Hammer Beam Event: Shrink Aura"] = {
197843,
},
["The Fel Hammer Beam Event: Top Bunny Grow Aura"] = {
197844,
},
["The Fel Hammer Beam Event: Top Bunny Orb Aura"] = {
197845,
},
["As Luzes Mais Claras, as Sombras Mais Escuras"] = {
197846,
},
["The Fel Hammer Beam Event: Lady-in-Waiting Beam"] = {
197847,
},
["Porrada Esmagadora Potencializada"] = {
197854,
},
["Surra Infernal"] = {
197856,
197857,
},
["Viajar para Pandária"] = {
197869,
201202,
206575,
220623,
220907,
},
["Gosma Pustulenta"] = {
197870,
200422,
},
["Genn Outdoor Approach Conversation"] = {
197872,
197876,
},
["Machado com Runas Cinzeladas"] = {
197880,
197882,
},
["7.0 Artifacts - All Weapons - General Weapon Equipped Passive (CSA)"] = {
197886,
},
["Explosão da Viscoerva"] = {
197887,
},
["Send General Trigger 89"] = {
197888,
197893,
},
["Trovão Concentrado"] = {
197895,
},
["Set Self to Clawdayshus Phase"] = {
197898,
},
["Silhueta"] = {
197899,
},
["Véu de Névoa"] = {
197900,
},
["Warrior Order Formation - Dalaran Aura"] = {
197902,
},
["Paz de espírito"] = {
197903,
},
["Botas Empoeiradas"] = {
197906,
},
["Kobold Quests: Leave Throne"] = {
197907,
},
["Poder Astral"] = {
197911,
},
["Contrafeitiço Concentrado"] = {
197913,
},
["Sombras Trevosíssimas"] = {
197914,
197917,
216212,
},
["Ciclos de Vida"] = {
197915,
197916,
197919,
},
["Luzes Brilhantíssimas"] = {
197918,
},
["Meet with Saurfang Credit"] = {
197921,
},
["Caveira Amaldiçoada"] = {
197926,
201841,
201861,
1299730,
1299732,
1299733,
1299736,
1303876,
1303886,
1305344,
1305352,
1305353,
},
["\"Meet with Vol'jin\" Credit"] = {
197927,
},
["Ira da Tempestade"] = {
197929,
197930,
392352,
},
["Desenho: Pedra Celeste Versátil"] = {
197931,
},
["Ventos Bofetadores"] = {
197932,
197933,
251884,
251889,
404855,
},
["Cosmetic - Healing Wave"] = {
197935,
},
["Desafiar Reis Vraikalen"] = {
197940,
},
["Conversation - Horde Leaders"] = {
197944,
},
["Drenar Vontade"] = {
197950,
},
["Compaixão"] = {
197951,
336674,
},
["Interagir: Firmar Fjolrik"] = {
197955,
},
["Cauteloso"] = {
197957,
},
["Interagir: Cutucar Fjolrik"] = {
197958,
},
["Imagem do Pesadelo"] = {
197960,
204969,
204971,
207637,
209647,
},
["Marca Rúnica"] = {
197961,
197963,
197964,
197965,
197966,
197967,
197968,
197971,
197972,
197975,
197977,
198381,
227483,
227484,
227485,
227487,
227488,
227602,
227610,
229197,
229198,
229199,
229200,
229201,
229601,
229602,
229603,
229604,
229605,
229612,
229613,
229614,
229615,
229616,
231297,
231311,
231342,
231344,
231345,
231346,
231384,
256885,
256887,
264104,
264105,
354926,
354927,
354928,
357046,
1224801,
1224842,
1224845,
1225787,
1225792,
1225796,
1268925,
},
["Cacofonia Estrondosa"] = {
197969,
197982,
197984,
197986,
197988,
197989,
208642,
},
["Block Scene"] = {
197970,
},
["Rosalyn diz: Ponte"] = {
197973,
},
["Golpe Quebra-ossos"] = {
197974,
200261,
},
["Cosmetic - Shadowstep Visual"] = {
197976,
},
["Start Escort"] = {
197978,
205692,
},
["Summon Revil"] = {
197979,
197981,
198266,
198267,
198481,
198482,
199625,
199626,
199657,
},
["Cacofonia Pesadelar"] = {
197980,
},
["Fora de Alcance"] = {
197983,
205697,
235173,
243749,
},
["Comandar Tornado"] = {
197987,
},
["Range Check Trigger"] = {
197990,
205693,
},
["Chapéu de Jackie"] = {
197993,
},
["Accept Saurfang's Offer Credit"] = {
197994,
},
["Nascente"] = {
197995,
197997,
198117,
},
["Evocar Guardião Titânico"] = {
197998,
},
["Retomar Escolta"] = {
198001,
205700,
235176,
292203,
},
["Ímpeto de Atropelamento"] = {
198002,
198003,
198004,
198007,
198009,
198093,
198102,
204881,
},
["Amigos pra vida toda (tá, neutros)"] = {
198005,
},
["Armas"] = {
198008,
223045,
223048,
223049,
226692,
226693,
247917,
247922,
247928,
},
["Retomar Escolta Baixa"] = {
198012,
205699,
235172,
},
["Virar a Mesa"] = {
198020,
198023,
198027,
385782,
385790,
386206,
386214,
},
["Solo Cristalino"] = {
198024,
198028,
215898,
216470,
216488,
470381,
},
["Martelo Divino"] = {
198034,
198137,
432929,
1236942,
1249047,
},
["Golpe do Templário"] = {
198036,
},
["Stage 1 RP"] = {
198043,
},
["Stage 2 RP"] = {
198044,
},
["Stage 3 RP"] = {
198045,
},
["Stage 4 RP"] = {
198046,
},
["Stage 5 RP"] = {
198047,
},
["Stage 6 RP"] = {
198048,
},
["Aura of Haste <NYI>"] = {
198055,
},
["Aura of Mastery <NYI>"] = {
198056,
},
["Aura of Vengeance <NYI>"] = {
198057,
},
["Cue Mylra Spawn Actions"] = {
198061,
},
["Armadura de Vento Etéreo"] = {
198062,
},
["Determinação Abrasadora"] = {
198063,
221404,
233973,
},
["Manto Prismático"] = {
198064,
198065,
},
["Aura - Mylra has Fallen"] = {
198066,
},
["Poder do Lado Escuro"] = {
198068,
198069,
225795,
277905,
},
["Pecado de Muitos"] = {
198074,
198076,
280391,
280398,
},
["Estilhaçar Lanças"] = {
198077,
231013,
231019,
},
["Fragmento Chamejante"] = {
198078,
198088,
205807,
227781,
227782,
315671,
315674,
315685,
315690,
315691,
315848,
315894,
},
["Olhar Odioso"] = {
198079,
331209,
339057,
},
["Investida Odiosa"] = {
198080,
198250,
224188,
},
["7.0 Jewelcrafting - Startquest Choice 1"] = {
198082,
198218,
199429,
},
["7.0 Jewelcrafting - Startquest Choice 2"] = {
198083,
198219,
199430,
},
["7.0 Jewelcrafting - Startquest Choice 3"] = {
198084,
198220,
199431,
},
["Desenho: Âmbar Escuro Letal"] = {
198085,
},
["1st Ambush Ping"] = {
198087,
},
["Evocar Cavalgante Negro"] = {
198089,
198090,
198091,
198191,
198192,
198193,
198195,
198205,
198206,
198210,
},
["Veneno Rastejante"] = {
198092,
198097,
354895,
354896,
},
["Gelo denso"] = {
198096,
},
["Mover Seguidor"] = {
198098,
},
["Glaive de Guerra Saqueadora"] = {
198101,
},
["Barreling Impact"] = {
198109,
},
["Escudo Temporal"] = {
198111,
401280,
1244673,
},
["Queda do Meridiano: Cena Vista - Dragão Ergue Cristal Grande"] = {
198113,
},
["Ondulações Temporais"] = {
198116,
},
["Rokmora Ability Callout 01"] = {
198122,
},
["Estilhaçamento Profundo"] = {
198123,
198124,
1247025,
},
["Rokmora Ability Callout 02"] = {
198125,
},
["Adagas Voadoras"] = {
198128,
381631,
},
["Desenho: Azsunita Veloz"] = {
198129,
},
["Desenho: Opala da Rainha Primorosa"] = {
198130,
},
["Ventos Coléricos"] = {
198133,
384637,
386849,
401178,
401217,
401227,
},
["Rokmora Callout 01"] = {
198135,
},
["Rokmora Callout 02"] = {
198136,
},
["Shield Visual"] = {
198138,
},
["Forma de Gelo"] = {
198144,
},
["Jatos Esmagadores"] = {
198146,
},
["PvP Stats - Set Stats - Script Effect"] = {
198147,
},
["Frio Concentrado"] = {
198148,
441396,
441400,
441402,
},
["Atormentar os Fracos"] = {
198151,
252906,
252907,
},
["Poder Concentrado"] = {
198155,
228790,
287071,
375796,
414379,
1261448,
},
["Invisibilidade em Massa"] = {
198158,
327659,
327872,
327876,
328503,
333103,
414664,
},
["Return to the Black Temple: Keystone Activated Beam"] = {
198159,
},
["Flight Path: Thunder Totem"] = {
198160,
},
["Summon Leeching Spiders"] = {
198164,
},
["Fechar Piso"] = {
198165,
},
["Abrir piso"] = {
198167,
},
["O Veterano"] = {
198173,
},
["Teleporte para o Castelo Grommash"] = {
198174,
198175,
},
["Teleporte de Andarilho do Vento"] = {
198176,
},
["Summon Val'kyr"] = {
198179,
198526,
198527,
198528,
198530,
},
["Atrasar Escolta"] = {
198181,
205701,
235170,
},
["Seguidor: Eitrigg"] = {
198182,
},
["Voar para a Muralha Celeste"] = {
198183,
199305,
199309,
199310,
199506,
},
["2nd Ambush Trigger"] = {
198184,
},
["Relâmpago Desperto"] = {
198186,
},
["Vínculo de Honra"] = {
198187,
198188,
},
["Indigno"] = {
198189,
198190,
231755,
334016,
355951,
414022,
1312424,
},
["2nd Ambush Ping"] = {
198196,
},
["Genn Greymane Main Conversation"] = {
198197,
},
["Restaurar Dignidade"] = {
198198,
},
["Ping Outdoor Genn and Retinue for Departure"] = {
198199,
},
["Gatilho de Atmosfera de Escolta"] = {
198200,
},
["3rd Ambush Trigger"] = {
198203,
},
["Aranha Sorvedora"] = {
198204,
},
["Conversation - Alfhild Saves Player"] = {
198208,
},
["Montar no Grifo Guilneano"] = {
198209,
},
["Area Trigger 3"] = {
198212,
},
["Dispensar Revil"] = {
198215,
198268,
199627,
},
["Boxear"] = {
198217,
266116,
},
["Falou Recentemente"] = {
198223,
366817,
},
["Começar Luta de Equipes"] = {
198224,
},
["Desmaiou Recentemente"] = {
198225,
},
["Intro Conversation"] = {
198226,
198227,
204004,
204161,
204168,
204173,
204177,
204670,
204673,
204675,
204997,
205010,
205529,
206322,
206324,
206325,
206437,
206501,
206511,
206518,
206521,
206522,
206582,
206691,
206692,
206693,
206703,
206736,
207015,
207019,
207021,
207024,
207026,
207031,
207211,
207482,
208251,
208254,
208259,
208261,
208263,
208265,
208267,
208303,
208305,
208310,
208441,
208449,
208457,
208484,
208502,
208603,
208632,
208711,
208745,
208750,
208754,
208787,
208810,
208933,
208976,
209051,
209053,
209074,
209077,
209143,
209265,
209305,
209327,
209361,
209397,
209550,
209588,
209710,
209736,
209750,
209759,
209761,
209763,
209770,
209772,
209774,
209776,
209899,
209922,
209995,
210192,
210407,
210440,
210561,
210627,
210709,
210869,
211323,
211351,
211355,
211358,
211360,
211363,
211373,
211518,
211595,
211604,
211608,
211620,
211651,
211889,
212249,
212344,
212345,
212346,
212347,
212417,
212446,
213067,
213069,
213071,
213073,
213346,
213926,
213928,
214387,
214981,
214983,
215340,
215360,
215371,
215473,
215610,
215612,
215614,
215616,
215676,
215823,
215894,
215958,
215989,
216049,
216052,
216061,
216081,
216083,
216102,
216148,
216737,
217405,
217406,
217407,
217408,
217409,
217775,
217797,
218030,
218031,
218032,
218033,
218034,
218037,
218044,
218045,
218046,
218047,
218048,
218049,
218050,
218066,
218067,
218068,
218069,
218070,
218071,
218074,
218364,
218978,
218980,
218981,
218982,
218984,
218985,
219850,
220798,
220800,
220804,
220806,
220809,
220811,
220813,
220818,
220820,
220822,
220824,
220826,
220828,
220830,
220833,
220837,
220858,
220863,
220866,
221066,
221072,
221073,
221074,
221077,
221125,
221644,
221712,
221716,
221717,
221850,
221852,
221854,
221870,
221879,
221888,
221892,
221894,
222107,
222263,
222496,
222698,
222700,
222708,
222718,
222721,
222723,
222729,
222732,
222736,
222739,
222742,
222745,
222750,
222753,
222757,
222765,
222817,
222940,
223072,
223073,
223139,
223293,
223319,
223349,
223367,
223680,
223859,
223877,
223879,
223881,
223883,
223888,
223890,
223906,
223909,
224493,
224644,
224645,
226485,
226488,
226490,
226981,
226985,
226986,
227863,
228892,
229047,
229078,
229446,
229472,
229552,
229801,
229814,
229891,
229896,
229901,
230019,
230127,
230128,
230129,
230130,
230131,
230151,
230393,
230402,
230895,
231011,
231128,
231274,
231365,
231366,
231471,
231472,
231473,
231474,
231475,
231476,
231477,
231478,
231703,
231712,
231883,
232064,
232288,
232333,
232410,
232420,
232614,
232625,
232970,
233042,
233825,
233889,
234116,
234118,
234465,
234467,
234470,
234471,
234484,
234486,
234601,
234695,
234708,
234961,
234963,
234981,
234982,
234988,
235000,
235066,
235093,
235145,
235147,
235149,
235233,
235244,
235290,
235428,
235481,
235546,
235548,
235549,
235593,
235632,
235634,
235636,
235643,
235668,
235671,
235717,
235771,
235865,
236080,
236083,
236084,
236085,
236090,
236091,
236092,
236096,
236097,
236098,
236099,
236100,
236250,
236266,
236270,
236331,
236342,
236533,
236580,
236759,
237224,
237334,
237556,
237694,
237717,
237877,
238248,
239025,
239028,
239030,
239032,
239034,
239036,
239062,
239332,
239347,
239801,
239839,
239841,
239844,
239848,
239850,
239853,
239857,
239861,
239864,
239866,
239868,
239869,
239872,
239889,
239894,
240407,
240489,
240587,
240597,
240615,
240617,
240619,
240714,
240722,
240756,
241029,
241037,
241051,
241054,
241073,
241075,
241080,
241086,
241126,
242095,
245641,
245896,
247657,
247658,
247659,
247662,
247664,
247665,
248569,
251424,
251426,
251428,
251430,
251432,
251434,
251436,
251438,
251440,
253017,
254319,
257080,
257082,
257083,
258268,
258894,
258934,
259118,
262386,
263000,
263491,
263530,
263804,
263879,
263888,
264842,
266302,
267130,
267284,
267392,
267438,
267505,
268289,
270937,
270940,
270943,
270944,
270947,
270948,
271060,
271065,
271067,
271118,
271119,
271122,
271123,
271124,
271125,
271126,
271127,
271128,
271129,
271130,
271131,
271150,
271151,
271153,
271155,
271159,
271161,
272158,
272159,
272160,
272963,
272964,
272965,
272966,
272967,
273158,
273163,
273187,
273205,
273207,
273210,
273212,
273399,
273407,
273425,
273575,
273579,
273638,
273877,
273883,
273965,
274028,
274035,
274422,
274950,
274966,
275048,
275114,
275285,
275289,
275501,
275503,
275505,
275519,
275520,
275521,
275533,
275534,
275536,
275626,
275643,
276043,
276044,
276052,
276062,
276063,
276064,
276073,
276075,
276077,
276269,
276271,
276284,
276288,
276843,
276875,
276877,
277640,
281337,
281339,
281856,
281857,
306966,
306993,
306997,
318284,
326850,
327537,
327969,
327971,
328810,
329055,
329179,
329356,
329897,
330949,
331358,
331373,
331466,
331625,
332138,
332219,
332587,
333324,
333822,
335666,
336018,
},
["Martelo das Tempestades"] = {
198228,
},
["Ver Tesouro"] = {
198230,
},
["Invólucro de Ovo"] = {
198231,
},
["Summon Demon Trapper"] = {
198232,
},
["Ovos de Aranha"] = {
198235,
198237,
214799,
},
["Forjado em Lava"] = {
198236,
},
["Espírito da Voragem"] = {
198238,
198240,
204880,
},
["Chocando"] = {
198239,
219533,
237751,
240319,
241560,
241561,
246850,
254135,
256610,
258735,
260901,
295575,
},
["Ceifador Brutal"] = {
198245,
214168,
214169,
228780,
228784,
},
["Windwalker - Intro"] = {
198246,
},
["Afluência de Ventos"] = {
198247,
},
["Cura Elemental"] = {
198248,
198249,
},
["Devorador de Essência"] = {
198251,
415479,
415673,
415676,
},
["Tempestade Radiante"] = {
198263,
201006,
201008,
},
["Pegue o seu Pedaço"] = {
198265,
198368,
},
["Investida Pirata"] = {
198270,
198272,
198336,
228638,
},
["Follow Messenger Grozrug Credit"] = {
198274,
},
["Summon Wraith"] = {
198276,
198278,
198279,
},
["Desenho: Aro de Pedra Celeste"] = {
198280,
},
["Desenho: Aro de Âmbar Escuro"] = {
198281,
},
["Desenho: Aro de Azsunita"] = {
198282,
},
["Credit - Camp Investigated"] = {
198287,
},
["Intro Narrator"] = {
198289,
},
["Escaravelho Adornado de Li Li"] = {
198291,
},
["Golpes de Vento"] = {
198292,
198293,
262112,
262114,
},
["Kill Credit: \"Mglrgrs Of Our Grmlgrlr\""] = {
198295,
208920,
215134,
},
["Tempestades Convergentes"] = {
198300,
384363,
420305,
},
["Construindo a Pira de Throndyr"] = {
198301,
},
["Cordana Intro"] = {
198309,
198312,
},
["See Treasure: Tracking Quest"] = {
198316,
198319,
198344,
},
["Summon Li Li"] = {
198322,
211890,
},
["Jace's Escort Conversation"] = {
198325,
},
["Aviso de Li Li para realizar Vento Cegante"] = {
198326,
},
["Attune the Compass"] = {
198333,
198335,
198424,
198425,
198444,
198445,
},
["Gerar Flamescama"] = {
198338,
},
["Vigor de Brandolf"] = {
198346,
},
["Colheita da Voragem"] = {
198349,
},
["[UNUSED]Equip Fel-Infused Warglaives"] = {
198352,
},
["Puxão Espiritual"] = {
198354,
},
["Conversation: Immolanth Accept"] = {
198359,
},
["Alvoroço Primevo"] = {
198360,
198376,
198379,
198386,
198387,
},
["Summon Quest Flavor NPC"] = {
198362,
},
["Rajada de Tempestade"] = {
198367,
344357,
429038,
444486,
},
["Ventos Benéficos"] = {
198369,
198370,
},
["Cavalgar Vorgos"] = {
198373,
},
["Socalesk Pedrescura"] = {
198380,
},
["Atirar Cristal Pedrescura"] = {
198382,
198383,
213924,
},
["Runic Brand"] = {
198391,
},
["Discórdia Ecoante"] = {
198392,
},
["Botão de Conclusão Temporário"] = {
198403,
},
["Grito Gela-ossos"] = {
198405,
228609,
},
["Seta Necrótica"] = {
198407,
259602,
259771,
288210,
304244,
304258,
312674,
318243,
318822,
320170,
320171,
320462,
323724,
325386,
327188,
327532,
329041,
330784,
332650,
333544,
337647,
340365,
348017,
433053,
1216475,
1216476,
1217138,
1250666,
1250668,
1250672,
1250676,
1260738,
1261326,
1297055,
1297086,
},
["Infusão Necrótica"] = {
198410,
},
["Salva Necrótica"] = {
198414,
288300,
317367,
328445,
328446,
339129,
350583,
350588,
361571,
361613,
451268,
},
["TBD <NYI>"] = {
198423,
},
["Morte da Alma"] = {
198426,
},
["Devorar os Vivos"] = {
198427,
},
["Golpe da Montanha"] = {
198428,
198475,
216290,
216292,
},
["Domínio das Feras"] = {
198433,
226324,
},
["Lobo Alfa"] = {
198434,
198453,
198455,
198486,
234994,
},
["Sobrevivência"] = {
198435,
208031,
223729,
226331,
},
["Atirador Perito"] = {
198436,
},
["Náufrago"] = {
198437,
198438,
198926,
},
["PvP Stats - Spec Stat Template - All Specs"] = {
198439,
},
["Uivo"] = {
198442,
228567,
239668,
258074,
258167,
274968,
338468,
344438,
},
["Point Trigger"] = {
198447,
},
["Point Area Trigger"] = {
198450,
},
["Machado Rúnico"] = {
198451,
212342,
212368,
},
["Portal da Legião — Teleportador Ligado"] = {
198452,
},
["Holy Weapon Equipped Passive"] = {
198456,
},
["Fel Weapon Equipped Passive"] = {
198457,
},
["Shadow Weapon Equipped Passive"] = {
198458,
},
["Blood Weapon Equipped Passive"] = {
198459,
},
["Passiva de Arma de Fogo Equipada"] = {
198460,
},
["Soul Weapon Equipped Passive"] = {
198461,
},
["Lightning Weapon Equipped Passive"] = {
198463,
},
["Water Weapon Equipped Passive"] = {
198465,
},
["Wind Weapon Equipped Passive"] = {
198466,
},
["Arcane Weapon Equipped Passive"] = {
198467,
},
["Ice Weapon Equipped Passive"] = {
198468,
},
["Brew Weapon Equipped Passive"] = {
198469,
},
["Mist Weapon Equipped Passive"] = {
198471,
},
["Nature Weapon Equipped Passive"] = {
198472,
},
["Poder Infernal"] = {
198479,
198488,
228792,
228793,
},
["Bebam, Camaradas"] = {
198489,
198491,
212210,
354425,
},
["Corredor da Morte"] = {
198490,
217959,
},
["Caçada de Sangue"] = {
198492,
198498,
198708,
},
["Vomitada Vil"] = {
198501,
},
["Alcance do Homem Morto"] = {
198504,
},
["Lobos da Perdição"] = {
198505,
226015,
},
["Postura da Montanha"] = {
198509,
198510,
198564,
198565,
198569,
198616,
198617,
198619,
198630,
198631,
198713,
214423,
216249,
216250,
225928,
},
["Pisada Esmaga-ossos"] = {
198511,
},
["Fogueira Relâmpago"] = {
198513,
},
["Sinal de Morcevil"] = {
198515,
},
["AOE Credit"] = {
198516,
198531,
},
["Morto Não Conta História"] = {
198517,
},
["Trigger Val'kyr"] = {
198522,
198523,
198536,
198539,
198540,
198542,
},
["Pilhar Armadura"] = {
198529,
208535,
},
["Conversation - Necromancer Mystics"] = {
198532,
},
["Accept Quest (Ping Questgiver)"] = {
198534,
},
["Marca das Valkiras"] = {
198535,
},
["Conversation - Helarjar Sentry"] = {
198537,
},
["Conversation - Helarjar Commander"] = {
198538,
},
["Ritual da Ascensão"] = {
198546,
},
["Corte Decepador"] = {
198553,
},
["Revil Talk Trigger"] = {
198554,
},
["Quebra-espinha"] = {
198559,
198563,
},
["Conversation - Boss Spawn"] = {
198562,
},
["Attack Ping"] = {
198566,
234050,
},
["Phantasm Area Trigger"] = {
198567,
},
["Teleporte Fantasma"] = {
198570,
},
["Amaciante"] = {
198571,
198572,
},
["Equipar Espada"] = {
198573,
},
["Ysera To Nightmare - Talking Head"] = {
198574,
},
["Conversation - Helya and the Blades"] = {
198575,
},
["Golpe Concussivo"] = {
198576,
},
["Soco Feroz"] = {
198577,
214575,
468750,
},
["Ysera Circling Nightmare - Talking Head 01"] = {
198578,
},
["Ysera Circling Nightmare - Talking Head 02"] = {
198581,
},
["Ysera Circling Nightmare - Talking Head 03"] = {
198582,
},
["Flight Conversation 2"] = {
198585,
},
["Flight Conversation 1"] = {
198586,
},
["Flight Conversation 3"] = {
198587,
},
["Flight Conversation 4"] = {
198588,
},
["Catacombs Spirit Visual"] = {
198591,
198721,
},
["Base de Armadilha Espiritual"] = {
198592,
},
["Ysera At Cave - Talking Head"] = {
198593,
},
["Matar Vorgos"] = {
198596,
},
["Golpeforte"] = {
198599,
198605,
215429,
215430,
215553,
},
["Canal de Armadilha Espiritual"] = {
198601,
},
["Despawn Azoran"] = {
198602,
},
["Examinando Cadáver de Elfo Superior"] = {
198606,
},
["Temporizador de Corrida de Lado"] = {
198609,
},
["Conversation - Helya Post Fight 1"] = {
198611,
198612,
},
["Máquina de Raiva"] = {
198613,
198614,
},
["Estouro Trovejante"] = {
198618,
198625,
198626,
198627,
198629,
198632,
198633,
198634,
198636,
198637,
198655,
198656,
198657,
198659,
198660,
198662,
198663,
198667,
198668,
198669,
198672,
198673,
198676,
198677,
198678,
198679,
198680,
198681,
198682,
198683,
198684,
198685,
198686,
198687,
198689,
198690,
198691,
198693,
198694,
198695,
198696,
198697,
198698,
198699,
198700,
393206,
},
["Bruls Before Jewels - Kill Credit"] = {
198620,
},
["Pronto para a Batalha"] = {
198621,
253900,
},
["Valhallas — Para a Área de Caça"] = {
198624,
},
["Talho Infalível"] = {
198635,
},
["Victory Line Conversation 1"] = {
198639,
},
["Victory Line Conversation 2"] = {
198640,
},
["Grande Banquete de Valhallas"] = {
198643,
},
["Victory Line Conversation 3"] = {
198644,
},
["Evocar Guardião - Jalesk"] = {
198645,
},
["Manter Evocar Guardião - Jalesk"] = {
198646,
},
["Aggro Line Conversation 1"] = {
198648,
},
["Aggro Line Conversation 2"] = {
198649,
},
["Aggro Line Conversation 3"] = {
198650,
},
["Espíritos Agarradores"] = {
198654,
199568,
199576,
224680,
224733,
},
["Espíritos Ósseos"] = {
198661,
},
["Carícia das Sombras"] = {
198665,
209427,
209708,
},
["Adaga no Escuro"] = {
198675,
198688,
337149,
},
["Summon Harpies"] = {
198692,
},
["Espírito Torturado"] = {
198702,
267226,
267227,
},
["Potencialização Espectral"] = {
198704,
},
["Summon Harpies 02"] = {
198706,
},
["Golpe Val'kyr"] = {
198715,
},
["High Explosive Bomb"] = {
198720,
},
["Fuga Saltitante"] = {
198722,
198792,
278079,
},
["Imbuir os Elementos"] = {
198735,
},
["Desencadear Ruína"] = {
198736,
199055,
},
["Orbe das Tempestades Destruído"] = {
198742,
},
["Luz dos Valorosos"] = {
198743,
},
["Ping Vorgos For Liftoff"] = {
198746,
},
["Bênção de Odyn"] = {
198747,
202160,
231410,
},
["Zaurac"] = {
198749,
198840,
},
["Complete Quest"] = {
198751,
213132,
},
["Espíritos"] = {
198753,
263222,
},
["Alvo Saltitante em Fuga"] = {
198759,
},
["Prancing Escape Validation Aura"] = {
198763,
},
["Desenho: Safira da Voragem Versátil"] = {
198797,
},
["Cogumelo Torpe"] = {
198799,
198910,
198915,
198937,
198953,
220369,
},
["Violência Gratuita"] = {
198802,
212991,
},
["Brutal Charge Cancel Aura"] = {
198805,
221142,
},
["Sombra do Colosso"] = {
198807,
429635,
},
["Catacombs Skull Visual"] = {
198809,
},
["Ularogg Ability Callout 03"] = {
198815,
},
["Canalização de Proteção Rúnica"] = {
198816,
},
["Pancada Ecoante"] = {
198821,
198827,
},
["Ularogg Callout 01"] = {
198822,
},
["Ularogg Callout 03"] = {
198823,
},
["Ularogg Ability Callout 02"] = {
198824,
},
["Ularogg Ability Callout 01"] = {
198825,
},
["Ularogg Ability Callout 04"] = {
198826,
},
["Colocar Aparência"] = {
198829,
199694,
},
["Totem de Muralha Terrana"] = {
198838,
},
["Muralha Terrana"] = {
198839,
201633,
201657,
},
["Summon Vereesa, trigger next spell"] = {
198848,
},
["Raiva Perpétua"] = {
198877,
411764,
412591,
412595,
412598,
},
["Remove Passive Health Regen (50%)"] = {
198879,
},
["Feridas Severamente Corrompidas"] = {
198880,
},
["Heavily Corrupted Wounds - AI Cast"] = {
198881,
},
["Remover Feridas Severamente Corrompidas"] = {
198882,
},
["Brumas Perigosas"] = {
198883,
},
["Super-revés"] = {
198884,
},
["Zaurac Dismount"] = {
198887,
},
["Interact: Stokalfr Quest Accept"] = {
198890,
},
["Tempestade Estalante"] = {
198892,
198895,
198899,
198900,
198901,
198903,
},
["Learn of the Fate of the Horde Credit"] = {
198893,
},
["Teleporte para o Funeral em Durotar"] = {
198896,
198897,
200282,
},
["Canção de Chi-Ji"] = {
198898,
198909,
284451,
284453,
286367,
286368,
286369,
286370,
},
["Andarilho do Vento"] = {
198905,
223242,
226728,
},
["Vile Mushroom Trigger"] = {
198907,
},
["Stop the Bombardment: Knockback from Devastator"] = {
198908,
},
["Estouro Torpe"] = {
198916,
},
["Mestre Cervejeiro"] = {
198921,
223240,
226726,
},
["Rumo à Aventura!"] = {
198932,
},
["Neutro com Jandvik"] = {
198938,
},
["Craniarma de Relampejo"] = {
198939,
198991,
199005,
},
["Agarrar Shinfel"] = {
198940,
198942,
198949,
198951,
199175,
},
["Voar até a Sentinela de Espírito"] = {
198941,
218564,
},
["Teleportar Caçador para Cenário"] = {
198946,
},
["Tempestade de Carniça"] = {
198947,
199032,
199035,
213890,
213902,
213903,
213904,
},
["Voar para Trommheim"] = {
198950,
199020,
207807,
209884,
209907,
209908,
210411,
210433,
210450,
224107,
},
["Véu da Meia-noite"] = {
198952,
199027,
},
["Carrion Storm Visual"] = {
198957,
213891,
213893,
213894,
},
["Gravação"] = {
198959,
263943,
},
["Aturdir Alma"] = {
198961,
200905,
206303,
312582,
},
["Céu Pútrido"] = {
198963,
},
["Garça"] = {
198964,
},
["Craniarma Tática"] = {
198965,
198992,
199006,
},
["Craniarma de Ferrolho"] = {
198966,
198993,
199007,
},
["Craniarma Reforçada"] = {
198967,
198994,
199008,
},
["Canhão Craniano Semiautomágico"] = {
198968,
198995,
199009,
},
["Canhão Craniano Serrado"] = {
198969,
198996,
199010,
},
["Canhão Craniano de Cano Duplo"] = {
198970,
198997,
199011,
},
["Canhão Craniano com Mira de Ferro"] = {
198971,
198998,
199012,
},
["Distribuidor de Balas Portátil"] = {
198972,
198999,
199013,
200271,
200297,
200341,
},
["Carga de Pólvora"] = {
198973,
199000,
199014,
200285,
200299,
202039,
},
["Arma de Curativos de Recarga Ativa"] = {
198974,
199001,
199015,
200287,
200300,
},
["Kit de Armas"] = {
198975,
199002,
199016,
199056,
199059,
199084,
200301,
},
["Martelo Automático"] = {
198976,
199003,
199017,
199109,
},
["Pilar Detector de Falhas"] = {
198977,
199004,
199018,
199115,
199117,
199923,
},
["Arma de Pé"] = {
198978,
202844,
},
["Gerador de Buraco de Minhoca Intra-Dalaran"] = {
198979,
},
["Tutorial de Modelo de Circuito de Blingtron"] = {
198980,
200015,
},
["Bateria de Demólitus"] = {
198982,
},
["Módulo de Demólitus: Modo de Geração de Buraco de Minhoca"] = {
198983,
200149,
200161,
},
["Módulo de Demólitus: Modo de Conserto"] = {
198984,
200087,
200158,
},
["Módulo de Demólitus: Modo de Detecção de Falhas"] = {
198985,
200106,
200159,
},
["Módulo de Demólitus: Modo de Exibição de Fogos de Artifício"] = {
198987,
200144,
200160,
},
["Módulo de Demólitus: Modo de Distribuição de Petiscos"] = {
198988,
200145,
200157,
},
["Módulo de Demólitus: Modo Ostentação"] = {
198989,
200146,
200155,
},
["Módulo de Demólitus: Modo de Combate Tripulado"] = {
198990,
200148,
200162,
},
["Poder Terrano"] = {
199019,
199022,
409689,
452472,
},
["Assassino do Moral"] = {
199023,
},
["7.0 Artifacts - Dalaran Aura"] = {
199028,
},
["Avanço das Valkiras"] = {
199033,
199034,
241840,
358411,
358412,
358423,
358574,
358575,
364967,
},
["Speak to the Warchief Credit"] = {
199039,
},
["Speak with Jace Credit"] = {
199046,
},
["Conversation - Funeral"] = {
199047,
},
["Talho Mortal"] = {
199050,
},
["General Trigger 99 (Override Points) (AE)"] = {
199052,
},
["Desencadear Lava"] = {
199053,
},
["Desencadear Raio"] = {
199054,
267205,
},
["Attend the Ceremony Credit"] = {
199057,
},
["Corte na Alma"] = {
199061,
228363,
},
["Summon Flying Apata"] = {
199065,
},
["Semblante Vil"] = {
199075,
199081,
199082,
224079,
224080,
},
["Hidden Intentions - Kill Credit"] = {
199083,
},
["Trilha da Guerra"] = {
199085,
199086,
199088,
},
["Pisada Retumbante"] = {
199090,
260275,
289511,
289515,
289519,
358475,
358477,
},
["Nuvem Hipnótica"] = {
199092,
199097,
199101,
199141,
199143,
204954,
},
["Coletando Cristais"] = {
199098,
},
["Machado Estilhaçante"] = {
199102,
199169,
},
["Espinho Vil"] = {
199104,
203330,
203331,
203335,
203338,
204075,
218146,
218311,
218322,
218335,
},
["Vórtice da Ruína"] = {
199107,
199116,
199121,
},
["Escornar Frenético"] = {
199108,
},
["Agonia Inimitável"] = {
199111,
},
["Corrupção Hedionda"] = {
199112,
},
["Failure Detection Aura"] = {
199118,
199119,
},
["Drenado até a carcaça"] = {
199120,
},
["Espada e Escudo"] = {
199127,
273444,
273445,
392533,
397843,
397844,
},
["Sombra Pura"] = {
199131,
},
["Creeping Doom / Pinning Spears Conversation 1"] = {
199133,
},
["Creeping Doom / Pinning Spears Conversation 2"] = {
199134,
},
["Creeping Doom / Pinning Spears Conversation 3"] = {
199135,
},
["Creeping Doom / Pinning Spears Conversation 4"] = {
199136,
},
["Petrifying Curse / Penetrating Spears Conversation 1"] = {
199137,
},
["Petrifying Curse / Penetrating Spears Conversation 2"] = {
199138,
},
["Petrifying Curse / Penetrating Spears Conversation 3"] = {
199139,
},
["Petrifying Curse / Penetrating Spears Conversation 4"] = {
199140,
},
["Investida Galopante"] = {
199146,
421851,
421852,
},
["Bárbaro"] = {
199148,
280745,
280746,
},
["Adam's Hunter's Mark Invisible Camera"] = {
199149,
},
["Jagganoth Esmaga"] = {
199150,
199154,
199156,
199162,
199166,
199170,
199189,
199190,
199191,
199192,
},
["Inerentemente Instável"] = {
199152,
},
["Sementes da Ruína"] = {
199153,
},
["Enxame Aguilhoante"] = {
199155,
199157,
201733,
291421,
313988,
313989,
438677,
438687,
438708,
441641,
448663,
448672,
448673,
450728,
452230,
452231,
452233,
456252,
460041,
},
["Lança Ácida"] = {
199159,
199161,
199164,
},
["Stinging Swarm Visual"] = {
199160,
},
["Encantamentos Sombrios"] = {
199163,
},
["Coçando!"] = {
199168,
},
["Língua Espinhenta"] = {
199176,
199178,
199187,
199335,
205417,
205418,
216910,
276314,
},
["Pulo no Pescoço"] = {
199179,
199182,
},
["Elerion Intro Conversation"] = {
199181,
},
["Energização de Vínculo Anímico"] = {
199183,
},
["Mordida Voraz"] = {
199185,
211877,
271782,
368514,
438471,
438945,
438949,
438950,
439200,
},
["Astúcia do Senhor do Medo"] = {
199193,
},
["Estilhaçada"] = {
199194,
},
["Summon Council/Calydus"] = {
199196,
},
["Flamígera"] = {
199197,
},
["Corrompida"] = {
199198,
463598,
473313,
},
["Cetro de Toryl"] = {
199200,
},
["Controle de Mau Humor"] = {
199201,
},
["Sede por Batalha"] = {
199202,
199203,
200847,
410311,
419602,
419603,
419604,
},
["Abatedouro"] = {
199204,
280747,
352998,
354788,
},
["Comanda a Terra"] = {
199207,
},
["Disparo Penetrante"] = {
199210,
},
["Sombras da Carne"] = {
199212,
},
["Longa e Sombria Noite da Alma"] = {
199214,
},
["Vraikal Afogado"] = {
199217,
},
["Almas Doces"] = {
199220,
199221,
386620,
386621,
},
["Dispensar Zinnin"] = {
199223,
},
["Dispensar Jubeka"] = {
199224,
},
["General Trigger 10 (Target Self and Summons)"] = {
199228,
},
["Muralha de Fogo Vil"] = {
199229,
199231,
199234,
},
["Teleporte: terminal 1"] = {
199236,
},
["Batida Atropelante"] = {
199237,
},
["Dreadlord Conversation"] = {
199239,
},
["Ravencrest Ghost Visual"] = {
199243,
},
["Arremessando Pedras"] = {
199245,
217010,
217011,
},
["Voraz"] = {
199246,
276000,
290705,
294187,
428750,
428751,
447412,
1306308,
},
["Salto Para a Segurança"] = {
199247,
199248,
},
["Ecos Fatais"] = {
199257,
1260229,
},
["Impelido à Loucura"] = {
199259,
199260,
},
["Desejo de Matar"] = {
199261,
331510,
},
["Tracking Quest - Stage 1 Demon Attack Complete"] = {
199262,
},
["Summon Prophet Velen"] = {
199263,
},
["Attune: Start to Hub 1"] = {
199264,
},
["Attune: Hub 1 to 1-1a"] = {
199265,
},
["Attune: Hub 1 to 1-2"] = {
199266,
},
["Attune: Hub 1 to Hub 2"] = {
199267,
},
["Attune: Hub 2 to Hub 1"] = {
199268,
},
["Attune: Hub 2 to 2-2"] = {
199269,
},
["Attune: Hub 2 to 2-3"] = {
199270,
},
["Attune: 1-1a to 1-1b"] = {
199271,
},
["Attune: 1-1b to Hub 1"] = {
199272,
},
["Attune: 1-2 to Start"] = {
199273,
},
["Attune: 2-1 to Hub 2"] = {
199274,
},
["Attune: 2-2 to Hub 2"] = {
199275,
},
["Attune: 2-3 to Hub 1"] = {
199276,
},
["Summon Arch Druid Hamuul Runetotem"] = {
199277,
},
["Teleporte: 1-1a"] = {
199278,
},
["Cerveja Renovadora"] = {
199279,
},
["Perdigoto Vil"] = {
199280,
},
["Horror Composto"] = {
199281,
199282,
231489,
},
["Teleporte: 1-1b"] = {
199283,
},
["Teleporte: 1-2"] = {
199285,
},
["Teleporte: terminal 2"] = {
199286,
},
["Teleporte: 2-1"] = {
199288,
},
["Harmonizar Raio: Amarelo"] = {
199291,
},
["Attune Beam: Green"] = {
199293,
},
["Attune Beam: Purple"] = {
199294,
},
["Teleporte: Início"] = {
199295,
},
["Pedra-da-lua Maior"] = {
199296,
},
["Estado do Portal de Ysera"] = {
199299,
},
["Criar uma Pedra do Portal da Legião Maior"] = {
199300,
},
["Ativar Portal Maior"] = {
199301,
222032,
},
["Demon Hunter Glide State"] = {
199303,
},
["Dragonetinho Nasce"] = {
199304,
},
["Tubarão!"] = {
199306,
199308,
199314,
199315,
262541,
262542,
262543,
262544,
},
["Evocar Redemoinho"] = {
199307,
},
["Chocar Dragonetinho"] = {
199313,
},
["Arquivar Morte de Chefe"] = {
199317,
},
["Dispensar Conselho"] = {
199319,
},
["Visão Divina"] = {
199324,
},
["Liberdade dos Desvinculados"] = {
199325,
},
["Golpe Muito Sinistro"] = {
199327,
},
["Purificar os Fracos"] = {
199330,
199360,
199427,
228473,
236184,
},
["Escravizar Beshtal"] = {
199336,
},
["Intro Conversation 2"] = {
199353,
225432,
},
["Intro Conversation 3"] = {
199354,
225433,
},
["Porto de Estágio 1"] = {
199358,
225152,
},
["Corte Rápido"] = {
199361,
},
["Agarrando Coelho"] = {
199363,
},
["Névoas Coalescentes"] = {
199364,
},
["Mortalha da Bruma"] = {
199365,
214478,
},
["Caminho do Tecelão da Névoa"] = {
199366,
},
["Proteção de Shaohao"] = {
199367,
},
["Legado do Cristacorvo"] = {
199368,
},
["Almas dos Amaldiçoados"] = {
199369,
216463,
216721,
216722,
216724,
244840,
},
["Cura Estendida"] = {
199372,
},
["Remédios Reconfortantes"] = {
199377,
},
["Condutor das Almas dos Amaldiçoados"] = {
199378,
231100,
},
["Infusão Vital"] = {
199380,
},
["Summon Ranger Orestes Guardian"] = {
199381,
},
["Corrente do Espírito"] = {
199384,
199387,
199391,
},
["Mourner Transform"] = {
199386,
},
["Abraço Fugaz"] = {
199388,
},
["Trilha na Neve"] = {
199390,
},
["Barrel Callout Convo"] = {
199392,
},
["Irrupção Esmagadora"] = {
199394,
199410,
199414,
199462,
199467,
199504,
199505,
},
["Mylra"] = {
199395,
},
["Marcha do Progresso"] = {
199398,
},
["Portal Arrive Conversation"] = {
199399,
},
["Leaders Funeral Intro Mourning Conversation"] = {
199400,
},
["Fornalha Vil"] = {
199402,
254402,
},
["Spiked Tongue Check Auras"] = {
199403,
},
["Absorver Carga"] = {
199404,
},
["Suplício"] = {
199405,
223296,
226494,
278860,
},
["Demonologia"] = {
199406,
223301,
226497,
},
["Tesouros de Suramar"] = {
199416,
},
["Desenho: Olho da Profecia Mortal"] = {
199417,
},
["Desenho: Aurorita Célere"] = {
199418,
},
["Desenho: Rubiscuro Primoroso"] = {
199419,
},
["Ritual Sagrado"] = {
199422,
199423,
},
["Puro de Coração"] = {
199424,
210540,
},
["Ritual Vil"] = {
199426,
199438,
252496,
},
["Luminescência"] = {
199428,
199435,
355575,
556606,
},
["Cadáver de Elfo Superior RP Finalizado"] = {
199434,
},
["Teleporte: 2-2"] = {
199436,
},
["Teleporte: 2-3"] = {
199437,
},
["Conversation: Arrival at Moonglade"] = {
199439,
},
["Ceifadora do Vento Morto"] = {
199440,
216708,
},
["Luz Vingativa"] = {
199441,
199443,
},
["Dissonância Temporal"] = {
199442,
},
["Jace Exit Conversation"] = {
199444,
},
["Trauma Mental"] = {
199445,
247776,
247777,
},
["Salto Distante"] = {
199453,
},
["Mãos Abençoadas"] = {
199454,
326734,
},
["Bênção de Triunfo"] = {
199455,
},
["Semear a Palavra"] = {
199456,
},
["Ajudante da Fogueira de Throndyr"] = {
199459,
},
["Pipa da Li Li"] = {
199463,
199464,
202474,
202475,
311877,
},
["Voo para Casa do Andarilho do Vento"] = {
199468,
},
["Salto em Retirada"] = {
199470,
199474,
199551,
},
["Ira da Consumição"] = {
199472,
199646,
337128,
337130,
387065,
387066,
},
["Pira de Throndyr"] = {
199473,
},
["Shoulderl Charge Cancel Aura"] = {
199478,
},
["Elo Psíquico"] = {
199484,
199486,
},
["Essência das Brumas"] = {
199485,
},
["Oniritrama"] = {
199488,
},
["Jace Intro Conversation"] = {
199489,
},
["Lançar Demônios entre Nós"] = {
199491,
},
["Summon Gryphon"] = {
199492,
199691,
},
["Summon Portal"] = {
199495,
199952,
203523,
},
["Ping Jaina for Exit"] = {
199496,
200110,
},
["Cosmetic Teleport Effect"] = {
199497,
},
["Pegar os Punhos do Paraíso"] = {
199499,
199500,
199501,
200107,
},
["Al'burq"] = {
199502,
224657,
},
["Investida com Impulso"] = {
199503,
},
["Semear a Palavra: Proteção"] = {
199507,
},
["Semear a Palavra: Liberdade"] = {
199508,
},
["Armadilhas Aprimoradas"] = {
199518,
343247,
},
["Ira do Cavaleiro"] = {
199521,
},
["Andarilho"] = {
199523,
199564,
},
["Bravura do Cavaleiro"] = {
199524,
213613,
},
["Desenho: Pedra-da-fala"] = {
199526,
},
["Mira Certa"] = {
199527,
199803,
338652,
},
["Uno com a Matilha"] = {
199528,
},
["Naja Assassina"] = {
199532,
201422,
},
["Aspect of the Beast - NYI"] = {
199533,
},
["Começa a Examinar Cadáver de Elfo Superior, Enviar Evento e Disparar Feitiço"] = {
199534,
},
["Misha, Charge! - NYI"] = {
199535,
},
["Bird of Prey - NYI"] = {
199538,
},
["Investida do Cruzado"] = {
199540,
},
["Corcel de Triunfo"] = {
199542,
199544,
199545,
},
["Teleporte: Bosque Onírico"] = {
199549,
204983,
},
["Can See Outdoor Genn"] = {
199550,
},
["Nova Carregada"] = {
199554,
},
["Demon Attack Client Scene"] = {
199555,
},
["Ataques Brutais"] = {
199556,
199557,
},
["Terminar Desvencilhar"] = {
199558,
},
["Summon Kite"] = {
199559,
},
["Senso de Justiça"] = {
199561,
199566,
},
["Start Karazhan Scenario"] = {
199562,
},
["Brumas de Vida"] = {
199563,
199565,
388548,
},
["Obliteração Negra"] = {
199567,
241672,
},
["Protocolo de Devastação"] = {
199571,
199580,
},
["Brumas Dançantes"] = {
199573,
388701,
},
["Alucinações"] = {
199579,
203152,
203382,
203515,
203516,
280752,
},
["Teleport Effect"] = {
199584,
},
["Caçada Demoníaca"] = {
199585,
},
["Summon Magni Bronzebeard"] = {
199587,
},
["Redemoinho de Almas"] = {
199589,
199594,
199595,
199596,
},
["Poder do Cerco Brutal"] = {
199590,
},
["Poder dos Penhascos Rochosos"] = {
199591,
},
["Poder da Tempestade Negra"] = {
199592,
},
["Poder do Abismo Gritante"] = {
199593,
},
["Desenho: Olho de Sabre"] = {
199597,
},
["Conversation: Meet Arch Druid"] = {
199599,
},
["Tesouro Enterrado"] = {
199600,
},
["Caveira e Ossos Cruzados"] = {
199603,
},
["The Invasion Begins: Silent Assist - 02 Ping"] = {
199610,
},
["Visões Fantasmagóricas"] = {
199612,
199616,
200885,
},
["Aparecer"] = {
199613,
241195,
},
["Vínculo dos Reis"] = {
199614,
199620,
199621,
199622,
},
["Assault on Mardum: Fel Spreader Fel Explosion"] = {
199617,
},
["Guard Demon Transform"] = {
199623,
199635,
199637,
199639,
},
["Modificador de Escala 15%"] = {
199624,
},
["Devoradora"] = {
199629,
199705,
330854,
},
["Dano a você mesmo 10%"] = {
199630,
},
["Ping Revil"] = {
199631,
199734,
},
["Feral"] = {
199649,
201403,
223258,
226747,
226774,
287224,
347840,
1238100,
},
["Armas Lendárias: Escolha do Jogador"] = {
199653,
},
["Dummy AOE Rat Alert"] = {
199655,
},
["Criar Fragmentos de Pedra Maior"] = {
199659,
},
["Kill Credit: \"One Small step for Magic\" Ritual Complete"] = {
199660,
},
["Forge FX"] = {
199664,
},
["Bênçãos de Yu'lon"] = {
199665,
199668,
199671,
210110,
},
["Passa Fogo Neles"] = {
199666,
},
["Adaga Maléfica"] = {
199674,
},
["Tower Destroyed 2"] = {
199675,
},
["Tower Destroyed 3"] = {
199676,
},
["Arganoth Lands Conversation"] = {
199677,
},
["Fúria do Trovão"] = {
199681,
},
["Crematória Estilhaçada"] = {
199684,
},
["Forçar Adição de Anúncio"] = {
199688,
199692,
199716,
},
["The Adventure Continues - Quest Complete"] = {
199696,
},
["Seguidor: Li Li Malte do Trovão"] = {
199697,
},
["Coureador Atordoa Jogador"] = {
199698,
},
["Coureador Ativa Atordoar"] = {
199702,
},
["Their Numbers Are Legion: Fel Beam"] = {
199707,
},
["Their Numbers Are Legion: Fel Beam 001"] = {
199708,
},
["Teleporte: Templo do Repouso das Serpes"] = {
199711,
},
["Artifact XP Missile Test Spell"] = {
199712,
},
["Artifact Destroy Object Test Spell"] = {
199713,
},
["Artifact Channel Test Spell"] = {
199714,
},
["Lava Weapon Equipped Passive"] = {
199715,
},
["Forçar Adição de Cérebro"] = {
199717,
250785,
},
["Move to Varian Conversation"] = {
199718,
},
["Mortalha do Inverno"] = {
199719,
214975,
228579,
359011,
372114,
372115,
1235829,
},
["Aura de Decomposição"] = {
199720,
199721,
232352,
234421,
234422,
241743,
363569,
},
["Febre da Cripta"] = {
199722,
},
["Vida e Morte"] = {
199723,
288855,
},
["Pandemia"] = {
199724,
199799,
},
["Grito Incontrolável"] = {
199726,
},
["Estrangular Revil"] = {
199735,
},
["Forma de Fantasma"] = {
199738,
199745,
207886,
267978,
},
["Pedra de Proteção Rúnica"] = {
199739,
199769,
},
["Chamar Ancestral"] = {
199741,
200969,
},
["Lábia"] = {
199743,
},
["Braceletes do Pesadelo"] = {
199752,
},
["Ulthalesh Saqueado"] = {
199756,
199771,
},
["Vileza Incandescente"] = {
199758,
199760,
199761,
199773,
222902,
1297667,
},
["Examinando o Tomo"] = {
199759,
},
["[DNT] Literally Jurassic Ping"] = {
199763,
},
["Prender Alma"] = {
199764,
199766,
351145,
351206,
351209,
351210,
},
["Ataque Poderoso"] = {
199772,
},
["Base de Drenar Alma"] = {
199781,
},
["Voar para as Clareiras de Tirisfal"] = {
199782,
199793,
199794,
},
["Desenho: Elo de Aurorita"] = {
199783,
},
["Desenho: Elo Profético"] = {
199784,
},
["Desenho: Elo da Voragem"] = {
199785,
},
["Conduíte"] = {
199787,
272450,
272451,
1214153,
1214154,
1214219,
1253625,
1253637,
1253654,
1253656,
1266599,
1270600,
1292463,
1302550,
},
["Desvanecer para o Sonho Esmeralda"] = {
199790,
199791,
200640,
206552,
206553,
},
["Runa Arcana"] = {
199792,
200480,
200483,
200629,
221769,
228518,
254082,
386493,
},
["Eu sou as Armas da Tempestade"] = {
199795,
},
["Ursoc's Lair: Spawn Scenario"] = {
199796,
},
["Orbe Protetor"] = {
199797,
},
["Barra de Energia"] = {
199800,
338726,
429974,
442274,
470364,
1310147,
},
["Brumas da Sabedoria de Shaohao"] = {
199806,
199875,
199877,
199878,
199879,
199880,
199881,
199882,
},
["Ataques Lampejo"] = {
199809,
199810,
199811,
199812,
199864,
},
["Ursoc's Lair: Stage 1 Conversation"] = {
199821,
},
["Psicodemônio"] = {
199824,
211522,
},
["Espírito Vil"] = {
199829,
199831,
199836,
},
["Ursoc's Lair: Scenario Credit"] = {
199830,
},
["Sempre Desembainhada"] = {
199832,
},
["Runa de Ativação"] = {
199840,
},
["Interação de Boneco"] = {
199841,
},
["Reverse Cast"] = {
199843,
200467,
},
["Punhal Glacial!"] = {
199844,
1222865,
},
["Açoite Psíquico"] = {
199845,
400572,
},
["Cancel Da-Nel"] = {
199846,
},
["Surra Maciça"] = {
199848,
},
["Insanidade Persistente"] = {
199849,
},
["San'layn"] = {
199855,
},
["Phase Change Conversation 1"] = {
199857,
},
["Phase Change Conversation 2"] = {
199858,
},
["Recuperando as Armas da Tempestade"] = {
199859,
199860,
199862,
199863,
},
["Fortificação Arcana"] = {
199861,
199865,
},
["Capacete"] = {
199867,
246839,
266932,
441807,
},
["Credit - Scenario Complete"] = {
199868,
200229,
},
["Absorção Rúnica"] = {
199871,
},
["Warm Up For Shadow Priest Acquisition Scenario"] = {
199874,
},
["Raio Liberado"] = {
199884,
199886,
},
["Brumas de Sheilun"] = {
199887,
199888,
199894,
},
["Meet with Khadgar Credit"] = {
199889,
},
["Boost 2.0 - UI Call - Unhighlight Spells"] = {
199891,
},
["Ursoc's Lair: Wave 1 Conversation"] = {
199897,
},
["Ursoc's Lair: Wave 2 Conversation"] = {
199898,
},
["Ursoc's Lair: Wave 3 Conversation"] = {
199899,
},
["Ursoc's Lair: Wave 4 Conversation"] = {
199900,
},
["Ursoc's Lair: Wave 5 Conversation"] = {
199901,
},
["Ursoc's Lair: Wave 6 Conversation"] = {
199902,
},
["Ursoc's Lair: Wave 7 Conversation"] = {
199903,
},
["Ursoc's Lair: Stage 4.1 Conversation"] = {
199904,
},
["Ursoc's Lair: Stage 4.3 Conversation"] = {
199906,
},
["Ursoc's Lair: Stage 4.5 Conversation"] = {
199909,
},
["Malfurion Escapes Conversation 1"] = {
199912,
},
["Generic Camera Scene With Text"] = {
199913,
397379,
463887,
},
["Direcionando Colisão de Sombras"] = {
199919,
288899,
288911,
},
["Dominância da Natureza"] = {
199922,
},
["Holy FX"] = {
199932,
},
["7.0 Zone Intro - Highmountain"] = {
199942,
},
["Olho de Azshara"] = {
199944,
},
["Sombra Energizada"] = {
199951,
},
["Recuperando as Garras de Ursoc"] = {
199953,
199960,
199963,
},
["Ruína da Fragilidade"] = {
199954,
},
["Conversation - Khadgar Walks Up Stairs"] = {
199955,
},
["Peçonha Etérea"] = {
199956,
200024,
200036,
200040,
},
["Painel"] = {
199958,
199959,
},
["Conversation - Summoned Khadgar Part 2 - Alliance"] = {
199961,
},
["Conversation - Summoned Khadgar Part 2 - Horde"] = {
199962,
},
["Concede Desenho: Pingente de Rubiscuro Mágico"] = {
199968,
},
["Concede Desenho: Medalhão de Aurorita Abençoado"] = {
199970,
},
["Funil de Vida Aprimorado"] = {
199973,
199998,
},
["Concede Desenho: Gargantilha de Pandemonita Pervertida"] = {
199974,
},
["Concede Desenho: Pingente de Rubiscuro Sutil"] = {
199975,
},
["Concede Desenho: Colar da Profecia Sereno"] = {
199976,
},
["Concede Desenho: Gargantilha de Pandemonita Vingativa"] = {
199977,
},
["Buraco de Minhoca Intra-Dalaran"] = {
199978,
199981,
209230,
},
["Concede Desenho: Amuleto da Voragem Silvestre"] = {
199979,
},
["Pilotar Canhão"] = {
199980,
},
["Concede Desenho: Colar da Profecia Intrépido"] = {
199982,
},
["Concede Desenho: Amuleto da Voragem Ancestral"] = {
199983,
},
["Concede Desenho: Medalhão de Aurorita Íntegro"] = {
199984,
},
["Concede Desenho: Gorjal de Pedrafúria Sedento de Sangue"] = {
199987,
},
["Concede Desenho: Gorjal de Pedrafúria Cruel"] = {
199988,
},
["Pare de canalizar"] = {
199989,
199990,
},
["Desenho: Colar de Classe"] = {
199991,
},
["Bala de Canhão Vil"] = {
199993,
200009,
203701,
203702,
234463,
234523,
234527,
234546,
234549,
241320,
241325,
242051,
},
["Portal Malfunction"] = {
199994,
},
["Larry Temporário"] = {
199995,
},
["Walk with Khadgar Credit"] = {
199996,
},
["Ticks Cosmetic"] = {
199997,
199999,
200000,
},
["Borrão de Sombras"] = {
200002,
200003,
},
["Portal Surge"] = {
200005,
200104,
200353,
},
["Aniquilação Vil"] = {
200006,
200007,
200008,
},
["Summoned Khadgar Part 2 Conversation Selector"] = {
200013,
},
["Agarrar Zelifrax"] = {
200016,
200017,
200018,
},
["Conversation - Violet Citadel Leaders"] = {
200019,
},
["Spoils Visuals"] = {
200020,
},
["Camera Shake - Very Large"] = {
200021,
208454,
},
["Evocar Vermetripa"] = {
200022,
},
["Foco de Virtude"] = {
200025,
},
["Trilha Corrosiva"] = {
200031,
200034,
200037,
200042,
200043,
},
["Summon Jailer"] = {
200032,
200038,
200039,
209260,
},
["Aprisionado"] = {
200033,
263330,
330635,
332278,
333229,
337114,
337727,
346027,
346191,
347929,
347930,
353446,
361880,
364683,
365193,
370902,
372781,
372782,
383780,
383837,
383839,
383841,
383842,
383868,
384057,
1224572,
1237836,
1237838,
1237843,
1312429,
1312464,
1312486,
1312488,
},
["Campo de Atenuação Sagrado"] = {
200035,
},
["Cancel Wormgut"] = {
200044,
},
["Mobilizing for War- Abandon"] = {
200045,
},
["Ativação de Pedra de Proteção"] = {
200047,
},
["Pesadelo Apocalíptico"] = {
200050,
200067,
204502,
221062,
221063,
221068,
221267,
221268,
431587,
431588,
},
["Olho de Azzorok"] = {
200060,
},
["Summon Reaves"] = {
200061,
200246,
},
["Arcane FX"] = {
200065,
},
["Sangue"] = {
200079,
223175,
226514,
412067,
412073,
1245001,
1245012,
1245053,
1245965,
1245969,
1245971,
1253221,
},
["Profano"] = {
200080,
223193,
226516,
},
["Teleporte: Estrada Onírica"] = {
200083,
200085,
204960,
205045,
206989,
213309,
433913,
},
["Conversation - Ritual Announce"] = {
200089,
},
["Os Mortos e os Condenados"] = {
200094,
202243,
},
["Extraindo Coração"] = {
200095,
},
["Listen to the Council of Six Credit"] = {
200097,
},
["Sacrificar Alma"] = {
200099,
200105,
},
["Mordida Maciça"] = {
200100,
},
["Almas Emprestadas"] = {
200101,
},
["Player Listening to Leaders"] = {
200102,
202552,
},
["Rede do Patrulheiro"] = {
200108,
206755,
},
["Livro Misterioso"] = {
200109,
231937,
},
["Fogo Apocalíptico"] = {
200111,
},
["Teleporte para a Costa"] = {
200112,
234325,
234328,
},
["Pegar Gorja dos Condenados"] = {
200114,
200134,
200136,
200143,
201206,
},
["Teleporte: Covil de Ursoc"] = {
200117,
},
["Cosmetic - Dalaran Portal"] = {
200127,
},
["Trilha de Luz"] = {
200128,
234946,
},
["Summon Infernal Protector"] = {
200129,
},
["Sound Test Object Spell"] = {
200137,
},
["Meet the Envoy Credit"] = {
200138,
},
["Conversation - Kirin Tor Envoy"] = {
200141,
},
["Grizzly Hills: Lea Arrival Conversation"] = {
200147,
},
["Desenho: Gazua Adornada"] = {
200151,
},
["Gorja dos Condenados"] = {
200152,
205138,
},
["Teleporte: Santuário de Ursoc"] = {
200164,
},
["Conversation - Player Enters First Area"] = {
200165,
},
["Kill Credit: Relic of Ursoc"] = {
200168,
},
["Debris Falls 01"] = {
200169,
203006,
},
["Moeda da Primeira Arcanista"] = {
200170,
},
["Debris Falls 02"] = {
200173,
},
["Sabrevil"] = {
200175,
200176,
},
["Muralha Sombria"] = {
200181,
241598,
241937,
},
["Rasgo Purulento"] = {
200182,
440084,
},
["Apoteose"] = {
200183,
},
["Assign Credit, Despawn Target"] = {
200184,
},
["Durotar Zone Aura"] = {
200187,
},
["Linfa do Pesadelo"] = {
200188,
200190,
200191,
212854,
},
["Reciclar"] = {
200193,
200355,
205775,
209157,
},
["Nova Ruinosa"] = {
200194,
},
["Summon Messenger"] = {
200197,
},
["Censura"] = {
200199,
},
["Modo de Martelo Automático"] = {
200204,
200205,
},
["[DNT] Pearl Throw"] = {
200207,
},
["Impacto de Água Salobra"] = {
200208,
201397,
},
["Anjo da Guarda"] = {
200209,
345108,
345201,
440151,
},
["Modo de Detecção de Falhas"] = {
200210,
200211,
414476,
},
["Modo de Exibição de Fogos de Artifício"] = {
200212,
200214,
367411,
},
["Modo de Distribuição de Petiscos"] = {
200215,
200216,
367415,
},
["Modo Ostentação"] = {
200217,
200218,
367412,
},
["Modo de Combate Tripulado"] = {
200219,
200220,
203465,
203466,
},
["Modo de Geração de Buraco de Minhoca"] = {
200221,
200222,
},
["Modo de Bigorna Térmica"] = {
200223,
200225,
},
["Chamado à Guerra"] = {
200226,
},
["Teia Emaranhada"] = {
200227,
200230,
200237,
200251,
200284,
200288,
248588,
248590,
248591,
248592,
},
["Evocar Occulus"] = {
200228,
},
["Monkey Test Visual - Primal Rage"] = {
200236,
},
["Devorar os Fracos"] = {
200238,
214224,
214229,
},
["Monkey Test Visual - Bubble Shield"] = {
200240,
},
["Monkey Test Visual - Electrocute"] = {
200241,
},
["Furtividade Maior"] = {
200244,
200544,
217930,
},
["Baron Silver Summon Felguard"] = {
200245,
},
["Fogo Descontrolado"] = {
200249,
200250,
},
["\"Learn the Fate of the Horde\" Credit"] = {
200252,
200253,
},
["Aceitando Sabrevil de Presente"] = {
200255,
},
["Phased Explosion"] = {
200256,
},
["Em Breve"] = {
200259,
205599,
205623,
205624,
264186,
265949,
268044,
270559,
271464,
275459,
279622,
319674,
322117,
432645,
1259001,
1264258,
1264973,
},
["Summon Arcane Minion"] = {
200260,
},
["Pegue Thas'dorah"] = {
200262,
200264,
200267,
200269,
},
["Turret Channel Aura"] = {
200266,
203193,
},
["Tiro de Torreta"] = {
200268,
203192,
},
["Encaixote Jalesk"] = {
200270,
},
["Desembaraço"] = {
200272,
233673,
253505,
316066,
318222,
},
["Accept Hitting the Books Quest Credit"] = {
200275,
},
["Conversation - Citadel Khadgar"] = {
200276,
},
["Disentanglement Effect"] = {
200277,
},
["Ping Khadgar for Exit"] = {
200278,
},
["Thas'dorah"] = {
200279,
},
["Postar Jalesk"] = {
200280,
},
["Attune: Start to Finale"] = {
200281,
},
["Teleporte: Início ao Final"] = {
200283,
},
["Abrir Caixote"] = {
200286,
},
["Paranoia Crescente"] = {
200289,
},
["Amplificar Suplícios"] = {
200290,
},
["Dança de Facas"] = {
200291,
200325,
235823,
235824,
241064,
241065,
},
["Toque Habilidoso"] = {
200293,
},
["Suplício Duradouro"] = {
200295,
},
["Trevas Expelidas"] = {
200296,
},
["Bênçãos do Punho de Prata"] = {
200298,
},
["Cavaleiro do Punho de Prata"] = {
200302,
211422,
218735,
218736,
218737,
},
["Cura-formas"] = {
200308,
236245,
236248,
236303,
236310,
236311,
236312,
},
["Shapemender Effect"] = {
200310,
},
["Templário da Luz"] = {
200311,
},
["Portal-Spawned Demon Visual"] = {
200312,
},
["Tratamento de Choque"] = {
200315,
},
["Justiça pelo Sacrifício"] = {
200316,
},
["Carvouro Derretido"] = {
200318,
},
["Cura Concentrada"] = {
200326,
},
["Terror Insuportável"] = {
200329,
241021,
241030,
},
["Armadilha do Telemante"] = {
200330,
296202,
296204,
301204,
301209,
},
["Sumiço de Gato"] = {
200334,
},
["Sempre Desembainhado, Só Mão Direita"] = {
200336,
},
["_Boost 2.0 - Despawn All"] = {
200337,
},
["Potencialização Demoníaca Melhorada"] = {
200339,
},
["Resistência Demoníaca"] = {
200340,
389590,
1266307,
},
["Morre ao longo de 10 segundos"] = {
200342,
},
["Jalesk na Loja"] = {
200346,
},
["Chama Avivada"] = {
200350,
},
["Investida Demoníaca"] = {
200352,
253036,
253037,
253040,
},
["Paranoia Induzida"] = {
200359,
},
["Girar para Cima"] = {
200360,
},
["Girar para Baixo"] = {
200361,
},
["Girar para a esquerda"] = {
200362,
},
["Girar para a direita"] = {
200363,
},
["Sair do Dispositivo de Lapidação de Joias"] = {
200365,
},
["Bloqueador de Cristal"] = {
200367,
},
["Earthquake Camera Shake 10s"] = {
200368,
208447,
242604,
},
["Açoite Infernal"] = {
200371,
},
["Averno"] = {
200372,
},
["Vindicante"] = {
200373,
200376,
},
["Fight Banter Conversation 01"] = {
200375,
},
["Tracking Quest - W1 - Intro to Illidari Complete"] = {
200377,
228347,
},
["Fight Banter Conversation 02"] = {
200380,
},
["Prosperidade"] = {
200383,
},
["Chuva de Diabretes"] = {
200393,
200394,
200398,
},
["Pelo Reforçado"] = {
200395,
393618,
},
["Resistência de Ursoc"] = {
200399,
280013,
280161,
280165,
393611,
},
["Carne Selvagem"] = {
200400,
},
["Teimosia"] = {
200401,
314344,
},
["Primavera Perpétua"] = {
200402,
},
["Limpar Registro de Comerciante"] = {
200403,
},
["Proteção da Luz"] = {
200407,
220073,
220103,
220108,
250893,
250895,
414382,
414397,
414399,
416799,
416806,
461243,
},
["Desenho: JoiaCraft"] = {
200410,
},
["Fortitude Bestial"] = {
200414,
},
["Instintos Afiados"] = {
200415,
},
["Surto Totêmico"] = {
200416,
338042,
381867,
},
["Imundo Vil"] = {
200417,
200420,
250302,
250303,
},
["A Luz Salva"] = {
200421,
200423,
211426,
},
["Summon Wisp Vehicle"] = {
200427,
},
["Proteção de Tyr"] = {
200430,
211210,
},
["Oculeth Talking Head 01"] = {
200432,
},
["Dádiva do Luniscante"] = {
200433,
},
["Pisada Selvagem"] = {
200436,
200437,
203916,
203917,
204562,
204563,
220959,
220961,
247106,
1258288,
},
["Mordidas Ferozes"] = {
200440,
},
["Eletrificado"] = {
200445,
300952,
303864,
394826,
1216461,
},
["Tormento Corruptor"] = {
200448,
},
["Há Braço de Urso"] = {
200450,
},
["Pedra Mágica"] = {
200451,
212225,
},
["Pedra de Vida da Legião"] = {
200452,
},
["Estripar Lebre"] = {
200454,
},
["Valendrel Quest Credit"] = {
200456,
},
["Capturar Lebre"] = {
200457,
},
["Test Force Cast (JAK)"] = {
200458,
},
["Hellfire Cannons Periodic 2"] = {
200462,
},
["Hellfire Cannons Periodic 3"] = {
200464,
},
["Rachadura Vil"] = {
200465,
224907,
},
["Melhorador Sônico de Ambiente"] = {
200466,
210413,
210437,
210563,
210624,
225005,
225006,
},
["Recalibrando"] = {
200468,
200469,
300759,
},
["Ativando Runa"] = {
200471,
259788,
259800,
259801,
259802,
},
["Asa Sombria"] = {
200472,
218451,
},
["Poder do Punho de Prata"] = {
200474,
200656,
200657,
219853,
},
["Modificador de Escala 25%"] = {
200477,
220520,
},
["Modificador de Escala 50%"] = {
200478,
},
["Segundo Alvorecer"] = {
200482,
278074,
431474,
456766,
},
["Espere Aqui"] = {
200484,
200593,
},
["Criar Âmbar Escuro Letal de Imitação"] = {
200485,
},
["Criar Azsunita Veloz de Imitação"] = {
200486,
},
["Criar Opala da Rainha Primorosa de Imitação"] = {
200487,
},
["Frenesi de Espreitador do Medo"] = {
200489,
},
["Uivo Abissal"] = {
200498,
450756,
464930,
},
["Seta do Caos Aprimorada"] = {
200501,
456951,
},
["Alma Angustiada"] = {
200502,
200510,
204455,
204456,
208102,
253628,
},
["Oculeth Talking Head 02"] = {
200505,
},
["Sopro Pantanoso"] = {
200507,
},
["Conversa: História de Kipp"] = {
200508,
},
["Almas Angustiadas"] = {
200511,
202606,
202607,
202608,
202609,
203697,
203698,
203699,
203700,
203789,
203792,
203918,
204457,
242034,
242035,
242036,
253627,
253629,
1259235,
},
["Patas Ensanguentadas"] = {
200515,
214995,
},
["Canhão Iônico"] = {
200520,
},
["Well of Souls Soul Visual"] = {
200521,
},
["Well of Souls Periodic Visual Effect"] = {
200522,
200523,
200524,
},
["Machado do Inferno"] = {
200525,
},
["Conversa: Guardas Kobolds"] = {
200534,
},
["Oferecer Foice"] = {
200537,
},
["Espirro de Sangue"] = {
200539,
200553,
267231,
},
["Apunhalar Valorn"] = {
200543,
},
["Ruína Devastadora"] = {
200546,
200548,
461917,
},
["Ativar Sinalizador"] = {
200547,
200556,
229400,
307953,
},
["Talhar Caça"] = {
200554,
},
["Morte de Valorn"] = {
200558,
},
["Lambendo Feridas"] = {
200561,
},
["Collect Credit: Animal Bits"] = {
200563,
},
["Acordado"] = {
200566,
235595,
},
["Queimadura Crescente"] = {
200567,
},
["Summon Fly-In Creatures"] = {
200569,
},
["Lâmina Fulgurante"] = {
200570,
200573,
403594,
},
["Iniciar Cenário"] = {
200574,
215653,
218015,
232169,
233202,
292027,
389597,
389621,
397735,
401289,
405490,
412898,
1293798,
},
["Weapon Trail Test"] = {
200577,
},
["Kill Credit: Mom'zula"] = {
200578,
},
["Rugido Enlouquecedor"] = {
200580,
304101,
357503,
},
["Fale com Ardonu"] = {
200581,
},
["Oculeth Talking Head 03"] = {
200583,
},
["Teleport: Start (From Drift)"] = {
200584,
},
["Boost 2.0 [Mage] - Reduce Cooldowns - Blink, Frost Nova"] = {
200585,
},
["Patada Purulenta"] = {
200589,
357505,
},
["Title Intro: Ursoc's Lair"] = {
200590,
},
["Abrir Portal Vil"] = {
200597,
},
["Oculeth Talking Head 04"] = {
200601,
},
["Oculeth Talking Head 05"] = {
200602,
},
["Oculeth Talking Head 06"] = {
200606,
},
["Oculeth Talking Head 07"] = {
200607,
},
["Cloud Cosmetics"] = {
200610,
},
["Portal Cosmetics"] = {
200611,
},
["Camera Cosmetics"] = {
200613,
215855,
},
["Ressonância Vil"] = {
200615,
234464,
234476,
241654,
},
["Rasgo Frenético"] = {
200620,
357827,
},
["Start Credit: Relief for Parim"] = {
200622,
},
["Zone Fly In - Master"] = {
200624,
},
["Mordida Enorme"] = {
200626,
},
["Atrair Vaga-lumes"] = {
200628,
},
["Guincho Enervante"] = {
200630,
200631,
},
["Raiva Sombria"] = {
200632,
},
["Valhallas - Do Campo de Caça"] = {
200633,
},
["Escultor de Magma"] = {
200637,
200641,
},
["Aroma de Papoula"] = {
200645,
},
["Mutação Profana"] = {
200646,
201934,
222372,
222393,
},
["Assault on Mardum: Destroying Fel Spreader 02"] = {
200649,
},
["Adam's Hunter's Mark Aura Random"] = {
200650,
},
["Libertação de Tyr"] = {
200652,
200653,
200654,
214855,
1241275,
},
["Chuva de Estrelas"] = {
200658,
204383,
204402,
204407,
213629,
213631,
213632,
213635,
278117,
278118,
278120,
278121,
417790,
417793,
417795,
424617,
424679,
424680,
440440,
440445,
1299372,
1299375,
1299376,
},
["Cuspe Pegajoso"] = {
200661,
436263,
439459,
439498,
439504,
441575,
},
["Forma de Aranha"] = {
200666,
},
["Cristal Rachado"] = {
200672,
227168,
},
["Turn Cancels Bug"] = {
200676,
},
["Cosmetic - Random 7XP Fel Ground Crack A01 or A02 [scale x0.50]"] = {
200681,
},
["Toxina do Pesadelo"] = {
200684,
},
["Semblante Estilhaçado"] = {
200689,
200691,
200692,
200696,
200701,
200702,
},
["Soterramento"] = {
200700,
200721,
200722,
200724,
208279,
208280,
208281,
214396,
214397,
241887,
241888,
241889,
314474,
314476,
314481,
355689,
358385,
363800,
386329,
386333,
386335,
398339,
398344,
398345,
398346,
398349,
398350,
398351,
398352,
398353,
398354,
398355,
398356,
398357,
398358,
398359,
398360,
398361,
398362,
398363,
400839,
401193,
414253,
414255,
414257,
},
["Comenda dos Vingadores de Hyjal"] = {
200706,
},
["Comenda dos Protetores de Baradin"] = {
200707,
},
["Comenda do Clã Presa do Dragão"] = {
200708,
},
["Comenda dos Guardiões de Hyjal"] = {
200709,
},
["Comenda do Punho de Grito Infernal"] = {
200710,
},
["Comenda de Ramkahen"] = {
200711,
},
["Comenda da Harmonia Telúrica"] = {
200712,
},
["Comenda de Therazane"] = {
200713,
},
["Comenda do Clã Martelo Feroz"] = {
200714,
},
["Passo do Caos"] = {
200718,
200719,
236993,
236994,
252771,
287275,
450480,
450483,
450497,
450958,
461040,
473215,
473293,
473294,
473295,
1223157,
1227299,
1227355,
1227359,
1227361,
1237205,
1239520,
1239526,
1246916,
},
["Colisão Fundida"] = {
200723,
200732,
217353,
217357,
241900,
241903,
241904,
247673,
247674,
337552,
},
["Borrasca Celestial"] = {
200726,
},
["Boost 2.0 [Mage|Frost] - Advanced Combat A - Watcher"] = {
200727,
},
["Marca de Mom'zula"] = {
200730,
},
["Summon Mom'zula's Hunter"] = {
200731,
},
["Abrasivo Aéreo"] = {
200733,
},
["Glide (TEST)"] = {
200734,
},
["Spider Scene"] = {
200735,
},
["Escolha Especial"] = {
200736,
},
["Glide (TEST, FOTF)"] = {
200737,
},
["Summon Spider"] = {
200739,
},
["Enredagem Vil"] = {
200748,
200750,
},
["Ativando Especialização"] = {
200749,
218386,
300166,
},
["Lançar Veneno"] = {
200751,
224453,
},
["Hidden No More: Eye Beam 01 [Female]"] = {
200754,
},
["Lacaio Volátil"] = {
200756,
},
["Lacaio Explosivo"] = {
200757,
},
["Lâmina Lúgubre"] = {
200758,
246332,
1269214,
1269669,
},
["Trevas Reconfortantes"] = {
200759,
393970,
393971,
},
["Raízes do Solo"] = {
200760,
},
["Desativação"] = {
200763,
200774,
322744,
439889,
1247229,
},
["Polinização Torpe"] = {
200764,
200766,
},
["Desafiar Odyn"] = {
200765,
227299,
},
["Carga Propulsora"] = {
200768,
200769,
200770,
200771,
},
["Escudo de Mana Roubado"] = {
200773,
},
["Magilâmina dos Filhos da Noite"] = {
200777,
200779,
},
["Emaranhado de Sombras"] = {
200778,
},
["Técnica Aprofundada"] = {
200780,
},
["Cuspe Demoníaco"] = {
200782,
200783,
},
["\"Beber\" Poção Ancestral"] = {
200784,
},
["Zumbificar"] = {
200787,
202888,
210128,
},
["Ativação Arcana"] = {
200790,
},
["Mount Gilnean Gryphon (Tess)"] = {
200791,
},
["Cajado dos Filhos da Noite"] = {
200794,
200795,
},
["Escudo dos Filhos da Noite"] = {
200796,
200797,
200823,
},
["Doug Test - Eye Beam"] = {
200798,
},
["Voar para a Ilha Errante"] = {
200799,
},
["Wooden"] = {
200807,
},
["Cata Timewalking Marker"] = {
200811,
200812,
},
["Meteor"] = {
200813,
},
["Garras de Sangue"] = {
200814,
200815,
},
["Terra Apodrecida"] = {
200817,
200822,
},
["Fogo Lunar Duplo"] = {
200818,
372567,
},
["Aperto de Cipó"] = {
200826,
},
["Almas Torturadas"] = {
200827,
200828,
200830,
},
["Súplica"] = {
200829,
},
["Convo - Marksman - Orestes Dies"] = {
200832,
},
["Imagens do Pesadelo"] = {
200833,
200834,
},
["Weeping Angel Area Trigger"] = {
200835,
},
["Efeito de Anjo Pranteador"] = {
200837,
},
["Alimentar Basilisco"] = {
200842,
},
["Boost 2.0 [Mage|Fire] - Advanced Combat B - Use Hot Streak Timer"] = {
200843,
},
["Boost 2.0 [Mage|Frost] - Advanced Combat B - Watcher"] = {
200844,
},
["Fúria dos Valarjares"] = {
200845,
241269,
},
["Orestes Torvis"] = {
200848,
},
["Ira e Fúria"] = {
200849,
386045,
392936,
392937,
},
["Pelo Adaptável"] = {
200850,
200940,
200941,
200942,
200943,
200944,
200945,
},
["Fúria do Adormecido"] = {
200851,
214844,
219432,
},
["Pelo Ensanguentado"] = {
200854,
201671,
1307881,
},
["Abraço do Pesadelo"] = {
200855,
},
["Raiva Descontrolada"] = {
200856,
},
["Cicatrizes de Batalha"] = {
200857,
200954,
},
["Sobrecarga de Escudo"] = {
200858,
},
["Loucura de Sangue"] = {
200859,
273420,
273423,
273428,
393950,
393951,
},
["Força Incomparável"] = {
200860,
200977,
},
["Berserker Enfurecido"] = {
200861,
},
["Console Sobrecarregado"] = {
200862,
},
["Pressentir Morte"] = {
200863,
200979,
},
["Summon Oculeth Guardian"] = {
200864,
},
["Maintain Summon: Oculeth Guardian"] = {
200865,
},
["Deathstone Visual"] = {
200867,
},
["Mestre da Tríade"] = {
200868,
},
["Ira de Helya"] = {
200870,
200980,
},
["Concentração no Caos"] = {
200871,
200876,
383485,
383486,
},
["Campeão de Odyn"] = {
200872,
200986,
},
["Chamas de Odyn"] = {
200874,
200996,
},
["Vínculo de Imagem"] = {
200887,
},
["Demon Hunter Wings"] = {
200888,
},
["Dummy Interact Initiate- Nightfallen Valendrel"] = {
200890,
},
["Summon Jace Darkweaver"] = {
200891,
},
["Telemancer's Trap Cosmetic"] = {
200903,
},
["Alma Aturdida"] = {
200904,
},
["Night Elf Statue Area Trigger"] = {
200915,
},
["Efeito de Estátua de Elfo Noturno"] = {
200917,
},
["Impacto de Escudo Vil"] = {
200918,
200919,
205080,
205081,
},
["A Luz da Alvorada"] = {
200920,
},
["Moderação da Luz"] = {
200923,
},
["Valendrel Quest Credit 3"] = {
200925,
},
["Send Event - Orestes Begin Death RP"] = {
200927,
},
["Solstício de Verão"] = {
200928,
},
["Pedra de Morte"] = {
200932,
200957,
201248,
324346,
324365,
},
["Criar Gema"] = {
200934,
212125,
212134,
212137,
398430,
},
["Baluarte Espinhento"] = {
200936,
200938,
200939,
200950,
},
["Seleção de Alvo da Pedra de Morte"] = {
200952,
201036,
},
["Posicionar Seguidora: Li Li"] = {
200955,
},
["Filho da Tempestade"] = {
200960,
200961,
200966,
212020,
212021,
212024,
212025,
232341,
},
["Ídolo da Recomposição"] = {
200962,
200964,
200965,
},
["Kill Credit: Speak to Dorion"] = {
200967,
},
["Summon: Dorion"] = {
200973,
},
["Aquecer"] = {
200981,
308487,
369512,
},
["Gatilho de Toque da Morte de Valendrel"] = {
200982,
},
["Oculeth Enfrenta Thwen"] = {
200983,
},
["Campo de Defesa Sombria"] = {
200984,
},
["Olhos Explosivos de Kethrazor"] = {
200987,
200998,
200999,
},
["Treasure Goblin Visual"] = {
200989,
},
["Potencialização Periódica"] = {
200991,
},
["Assalto Selvagem"] = {
200992,
200994,
444687,
444694,
444696,
},
["Olhos Verdes"] = {
200995,
},
["Toque das Estrelas"] = {
200997,
201000,
},
["Cataclysm Timewalking Marker"] = {
201001,
},
["Skoriamalho Tá Contigo!"] = {
201002,
201004,
201005,
},
["Armadura de Teleporte"] = {
201011,
},
["Cancel Aura: Oculeth Maintain Summon"] = {
201017,
},
["Fulminação Arcana"] = {
201021,
420138,
1215977,
1236263,
1249818,
1250550,
1250553,
1250555,
1277451,
1278882,
},
["Alfanje do Terror"] = {
201026,
233403,
},
["Olhos Vazantes de Kethrazor"] = {
201033,
},
["Olho Vazante de Kethrazor"] = {
201035,
},
["Poço de Loucura"] = {
201040,
},
["Loucura"] = {
201041,
255612,
305131,
305132,
305133,
305135,
305137,
305139,
311034,
312380,
324660,
1266768,
1269544,
},
["Arcano-Infusão"] = {
201053,
201059,
},
["Thwen Enfrenta Oculeth"] = {
201054,
},
["Oculeth's Bolt (Dest)"] = {
201056,
},
["Thwen Encounter Transition"] = {
201058,
},
["Poção de Frenesi"] = {
201061,
},
["Derrubado!"] = {
201062,
},
["Hiperativo"] = {
201063,
201064,
},
["Pisada Profanadora"] = {
201065,
},
["Flag Tracking Quest: Dorion Fed"] = {
201068,
},
["Lightforged Battery Cleanup"] = {
201069,
},
["Badulaque Rebrilhante do Gurboggle"] = {
201072,
201323,
},
["Grasping Roots [NYI]"] = {
201073,
},
["Boost 2.0 [Mage] - Area Trigger - Short Cooldowns"] = {
201074,
230771,
},
["Caçador de Cobras (Substituir)"] = {
201078,
},
["Táticas dos Mok'Nathal"] = {
201081,
},
["Caminho dos Mok'Nathal"] = {
201082,
},
["Boost 2.0 - SendEvent - Enable Area trigger"] = {
201083,
},
["Entrar no Grupo"] = {
201087,
201317,
207411,
207770,
210283,
212162,
212218,
235937,
235938,
235939,
},
["Pisão Dragônico"] = {
201088,
},
["Escravizado"] = {
201089,
204831,
211680,
222424,
268192,
299156,
303622,
323961,
},
["Cronihilante Infinito"] = {
201098,
},
["Reignite the Wards: Demon Hunter Ward Missile"] = {
201109,
},
["Their Numbers Are Legion: Destroying Stabilizer 02 - Dummy"] = {
201111,
},
["Destruindo Estabilizador"] = {
201112,
},
["Meeting With the Queen: Quest Accept"] = {
201114,
},
["Orders For Your Captains: Quest Accept"] = {
201115,
},
["Ping Lili"] = {
201116,
},
["Tormenta Furiosa"] = {
201119,
224865,
224866,
224867,
224868,
227804,
227811,
228674,
367797,
367798,
367801,
375066,
375082,
375424,
376637,
385490,
386916,
},
["Erupção de Raízes"] = {
201123,
201129,
201145,
},
["Explosion Ping 02"] = {
201130,
},
["Morte de Thwen"] = {
201131,
},
["Thwen Kill Credit"] = {
201132,
},
["Ping Legion Portal"] = {
201137,
201144,
206348,
206349,
},
["Kill Credit: FTW-001 located"] = {
201154,
},
["Thwen Encounter Teleport Out"] = {
201156,
},
["Piche Supergrudento"] = {
201158,
236699,
},
["Dedo Laser Delta X-tremo"] = {
201159,
},
["Trigger at Health 11"] = {
201160,
},
["React - Health Over 11"] = {
201161,
},
["Trigger at Health 99"] = {
201162,
},
["Seguidor: Ritssyn Esgardechama"] = {
201163,
},
["React - Health Over 99"] = {
201164,
},
["Seguidora: Guadalupe Crepistala"] = {
201166,
207253,
},
["Mestre-evocador"] = {
201169,
204551,
212628,
1240189,
},
["Simulador de Asa da Morte"] = {
201179,
201184,
},
["Vida Desabrida"] = {
201180,
201181,
201182,
201183,
},
["Florescer Purulento"] = {
201185,
201186,
},
["Summon Snapper"] = {
201187,
},
["Espíritos Gêmeos"] = {
201190,
},
["Erupção Medonha"] = {
201191,
},
["Carregando Oculeth"] = {
201194,
225473,
},
["Carregar Oculeth"] = {
201195,
},
["Grilhão de Sombra"] = {
201196,
252875,
252879,
270954,
1264041,
1264185,
1264186,
1264991,
},
["Pés Rápidos"] = {
201198,
201201,
388809,
1261543,
},
["Perito em Armadilha de Aço"] = {
201199,
},
["Pegar Oculeth"] = {
201200,
},
["Investida Dobrada"] = {
201203,
201225,
},
["Kill Credit: \"A Desperate Journey\" Wave 1"] = {
201204,
},
["Transição do Salão da Ordem"] = {
201205,
205574,
},
["Mensageiro Corvoforte"] = {
201208,
},
["Summon Stormforged"] = {
201209,
201221,
},
["Não Mate o Mensageiro"] = {
201212,
},
["Summon Stormforged Obliterator"] = {
201215,
},
["Crescimento Hibernador"] = {
201216,
},
["Kill Credit: \"A Desperate Journey\" Wave 2"] = {
201218,
},
["Garra Esmagadora"] = {
201219,
427670,
},
["Assalto Sanguíneo"] = {
201226,
201227,
201229,
201231,
436209,
},
["Abrir..."] = {
201228,
210480,
},
["Temporizador de Crescimento Hibernador"] = {
201230,
},
["Chutes Rodopiantes"] = {
201233,
},
["Entregar Mensagem"] = {
201234,
323382,
},
["Dádiva da Natureza"] = {
201236,
424997,
425397,
426983,
426984,
426985,
},
["Esquilo-bomba de Elemêntio"] = {
201240,
201241,
201243,
},
["Elmo Noctiélfico Ancestral"] = {
201244,
},
["Seta d'Água Fétida"] = {
201245,
},
["Jorro Imundo"] = {
201246,
201247,
},
["Smagalesk"] = {
201249,
201873,
},
["Explosão em Jaula"] = {
201252,
210482,
},
["Carta Lacrada"] = {
201253,
201264,
214082,
},
["Sombras Desmoronantes"] = {
201255,
201256,
201287,
303517,
303519,
},
["Guardião Colérico Acorrentado"] = {
201258,
},
["Guarda Vil Acorrentado"] = {
201260,
},
["7.0 Artifacts - Death Knight"] = {
201261,
223398,
226528,
},
["Lorde Vil Acorrentado"] = {
201262,
},
["Desarmando..."] = {
201265,
320140,
1257119,
1264640,
1264642,
},
["Cuspe Vil"] = {
201269,
201299,
211310,
211311,
213594,
213595,
213596,
213597,
213598,
213599,
230063,
230065,
250776,
250777,
253387,
1214545,
},
["Bomba de Sangue"] = {
201272,
201273,
254153,
254154,
1275964,
1302085,
1308982,
},
["Carta Destruída"] = {
201275,
201292,
},
["Nunca Deixe um Cavaleiro Para Trás"] = {
201277,
},
["Kill Credit: \"A Desperate Journey\" Wave 3"] = {
201280,
},
["Cervo Rochacórneo"] = {
201284,
},
["Rugido Cavernoso"] = {
201289,
356169,
},
["Explosão!"] = {
201291,
423629,
462877,
464682,
466722,
468026,
470405,
1221231,
},
["Míssil Rompe-névoa"] = {
201294,
},
["Summon Screeching Fel Bat"] = {
201296,
},
["Bomba de Esquilo-bomba"] = {
201302,
201303,
201305,
201311,
201313,
201443,
},
["Evocar Estilhaço de Rogg"] = {
201307,
},
["Uivo das Profundezas"] = {
201309,
},
["Coisa fina"] = {
201314,
},
["Cavalete de Armas"] = {
201315,
},
["Transform: Mountain Prowler"] = {
201316,
},
["Boss Reveal Scene: Shadow Priest"] = {
201321,
},
["Cancel/Complete Scene - Shadow Priest Boss Reveal"] = {
201322,
},
["Ativar Porta Secreta"] = {
201324,
209893,
},
["Permanent Feign Death (Spawn, Untrackable, No Stun)"] = {
201326,
},
["Torment Bonus Buff"] = {
201327,
},
["Compromisso de Sangue"] = {
201340,
201342,
201374,
202351,
202352,
},
["Combate"] = {
201346,
212700,
212702,
223586,
226393,
227005,
227006,
319729,
},
["Ponta da Espada de Brutarg"] = {
201348,
},
["Banquete Farto"] = {
201351,
201515,
201542,
201562,
},
["Banquete Opulento de Suramar"] = {
201352,
201516,
201543,
201563,
},
["Plantando Semente"] = {
201353,
205446,
205447,
206787,
208537,
},
["Enxame de Foguetes de Galinha"] = {
201356,
201384,
201385,
201386,
201387,
},
["Dragão em Dose Dupla"] = {
201357,
},
["Portal dos Filhos da Noite"] = {
201358,
210559,
},
["Mordida da Alma das Sombras"] = {
201361,
},
["Dreno da Alma das Sombras"] = {
201365,
},
["Transform: Rockhorn Stag"] = {
201366,
},
["Transform: Bristlefur Bear"] = {
201367,
},
["Foguete da Galinha-foguete"] = {
201369,
201377,
},
["Julgamento Divino"] = {
201371,
201378,
271581,
448515,
},
["Summoning Portal - Magus Solgaze"] = {
201373,
},
["Alimentando Basiliscos"] = {
201383,
},
["Galinha-foguete de Tório"] = {
201392,
201393,
},
["Summon Niskara Portal Visual"] = {
201398,
},
["Inferno do Pavor"] = {
201399,
201400,
315252,
315258,
316913,
},
["Matador de Demônio"] = {
201404,
201405,
201407,
226842,
255653,
473355,
},
["Visão do Caos"] = {
201409,
201410,
201456,
299218,
299225,
299227,
299234,
299278,
302419,
1220978,
1221016,
1231432,
1233380,
1241929,
},
["Pousar Oculeth"] = {
201412,
},
["Canela ao Sal e Pimenta"] = {
201413,
201524,
201544,
},
["Baluarte da Pureza"] = {
201414,
202052,
},
["Protótipo X"] = {
201415,
},
["Energia Excessiva"] = {
201416,
294096,
1254596,
1292280,
1297959,
1297960,
1297965,
},
["Anjo Pranteador Desiste"] = {
201417,
},
["Fel Hand Cosmetic With Sound"] = {
201418,
},
["Ventania Pranteadora"] = {
201419,
},
["Dilaceração Demoníaca"] = {
201429,
},
["Esquilo-bomba de Elemêntio Sobrecarregado"] = {
201432,
201433,
},
["Partir Gaiola"] = {
201437,
},
["Galinha-foguete de Tório Reforçada"] = {
201438,
201439,
},
["Toxina Nula"] = {
201440,
201445,
1227799,
1227800,
},
["Blindagem de Tório"] = {
201441,
},
["Estado de Fome de Oculeth"] = {
201446,
},
["Alimente Oculeth"] = {
201448,
201449,
},
["Energizar Oculeth"] = {
201450,
201451,
},
["Fúria Contida"] = {
201454,
},
["Caos Crítico"] = {
201455,
320413,
},
["Glaives Afiadas"] = {
201457,
},
["Raiva Demoníaca"] = {
201458,
},
["Sabedoria Illidari"] = {
201459,
389696,
},
["Demônios Libertados"] = {
201460,
},
["Vivas dos Piratas"] = {
201461,
201462,
},
["Fúria do Enganador"] = {
201463,
202120,
},
["Fúria dos Illidari"] = {
201467,
201627,
201628,
201789,
202796,
202799,
202809,
},
["Devorar as Almas"] = {
201468,
},
["Velocidade Demoníaca"] = {
201469,
242292,
},
["Demônios Interiores"] = {
201471,
202387,
202388,
267216,
279917,
337548,
337549,
337550,
},
["Raiva dos Illidari"] = {
201472,
217060,
217070,
226948,
},
["Angústia do Enganador"] = {
201473,
},
["Içar Velas"] = {
201474,
201475,
202180,
206911,
206917,
},
["Fedor Podre"] = {
201476,
201477,
},
["Toxina Parasítica"] = {
201485,
201487,
},
["Contaminação Parasítica"] = {
201486,
},
["Cutilada Pranteadora"] = {
201490,
316621,
},
["Cólera de Milévola"] = {
201491,
208114,
},
["Recoagulação"] = {
201495,
},
["Pinalimo Fritadão"] = {
201496,
201525,
201545,
},
["Trovarraia em Conserva"] = {
201497,
201526,
201546,
},
["Refri de Faronaar"] = {
201498,
201527,
201547,
},
["Costela Assada no Tempero"] = {
201499,
201528,
201548,
},
["Costelas de Meridiano"] = {
201500,
201529,
201549,
},
["Filé com Peixe de Suramar"] = {
201501,
201530,
201550,
},
["Barracuda Mrglgagh"] = {
201502,
201531,
201551,
},
["Trovarraia ao Perfume de Carpa"] = {
201503,
201532,
201552,
},
["Salmão à Drogbar"] = {
201504,
201533,
201553,
},
["O Magíster Faminto"] = {
201505,
201534,
201554,
},
["Salada Azshari"] = {
201506,
201535,
201555,
},
["Travessa de Iguarias dos Filhos da Noite"] = {
201507,
201536,
201556,
},
["Prato de Peixes Empanados em Sementes"] = {
201508,
201537,
201557,
},
["Wisp Area Trigger"] = {
201509,
},
["Efeito de Fogo-fátuo"] = {
201510,
},
["Peixelesk Especial"] = {
201511,
201538,
201558,
},
["Tiras de Cavala Seca"] = {
201512,
201539,
201559,
},
["Tartare de Urso"] = {
201513,
201540,
201560,
},
["Expandir"] = {
201518,
388567,
388622,
388623,
388624,
388625,
388626,
388630,
},
["Ataque Obliterador"] = {
201519,
},
["Matriarca do Covil"] = {
201522,
236180,
236181,
},
["Lodo Rodopiante"] = {
201566,
201567,
},
["Vômito Coagulado"] = {
201569,
201571,
201592,
201598,
201624,
},
["Set Health 25% with Death Anim (Spawn)"] = {
201570,
},
["Raiva de Milévola"] = {
201572,
},
["Bafo de Pimenta"] = {
201573,
201580,
225621,
225622,
225623,
225624,
},
["Corte Cáustico"] = {
201574,
},
["Conversation - Revil Escort"] = {
201575,
201576,
201577,
202016,
},
["Cosmetic Aura - Warglaive Visual"] = {
201578,
},
["Corrupção Arcana"] = {
201579,
},
["Turbo-Raio de Mega-Miniaturização"] = {
201581,
},
["Aplicando Unguento de Folhavento."] = {
201583,
},
["Diagrama: Martelo Automático"] = {
201584,
},
["Diagrama: Craniarmas"] = {
201585,
},
["Diagrama: Distribuidor de Balas Portátil"] = {
201587,
},
["Diagrama: Carga de Pólvora"] = {
201588,
},
["Diagrama: Bateria de Demólitus"] = {
201590,
},
["Diagrama: Módulo de Demólitus: Modo de Conserto"] = {
201593,
},
["Diagrama: Melhorador Sônico de Ambiente"] = {
201596,
},
["Kill Credit: Pathfinder Linny"] = {
201601,
},
["Diagrama: Gerador de Buraco de Minhoca Intra-Dalaran"] = {
201602,
},
["Diagrama: Arma de Curativos de Recarga Ativa"] = {
201603,
},
["Den Mother Targeting Effect"] = {
201604,
},
["Diagrama: Módulo de Demólitus: Modo Exibição de Fogos de Artifício"] = {
201605,
},
["Diagrama: Arma de Pé"] = {
201606,
},
["Diagrama: Kit de Armas"] = {
201607,
},
["Diagrama: Pilar Detector de Falhas"] = {
201608,
},
["Sopro Fantasmagórico"] = {
201609,
201620,
204825,
},
["Diagrama: Craniarmas Melhoradas"] = {
201611,
},
["Schematic: Trigger"] = {
201612,
},
["Diagrama: Módulo de Demólitus: Modo de Detecção de Falhas"] = {
201613,
},
["Diagrama: Módulo de Demólitus: Modo de Combate Tripulado"] = {
201614,
},
["Diagrama: Tutorial de Modelo de Circuito de Blingtron"] = {
201615,
},
["Diagrama: Módulo de Demólitus: Modo Ostentação"] = {
201616,
},
["Revistando Cadáver"] = {
201621,
},
["Batida Gélida"] = {
201625,
394641,
1249695,
},
["Destruir Signo da Guarda da Lua"] = {
201630,
},
["Clava de Luz"] = {
201645,
},
["Estouro Poluído"] = {
201646,
201654,
201655,
201656,
201662,
},
["Neve"] = {
201649,
1259783,
},
["Golpe Amaldiçoado"] = {
201651,
293458,
},
["Dargrul Ability Callout 01"] = {
201659,
},
["Dargrul Ability Callout 02"] = {
201661,
},
["Dargrul Ability Callout 03"] = {
201663,
},
["Dargrul Ability Callout 04"] = {
201665,
},
["Dargrul Ability Callout 05"] = {
201666,
},
["Manafiend Periodic Trigger"] = {
201667,
},
["Teleporte para Niskara"] = {
201674,
201678,
210180,
},
["Ysera To Nightmare - Talking Head Periodic Trigger"] = {
201675,
},
["Bacon"] = {
201676,
},
["Lesmas à Venda"] = {
201682,
},
["Bacon Crocante"] = {
201683,
201684,
201685,
},
["Lesmas Carnívoras"] = {
201687,
201688,
201689,
},
["Jogar Concha de Caracol"] = {
201691,
},
["Missões de Reaprender Mineração"] = {
201696,
},
["Alquimista da Legião"] = {
201697,
},
["Encantador da Legião"] = {
201698,
},
["Ferreiro da Legião"] = {
201699,
},
["Engenheiro da Legião"] = {
201700,
},
["Primeiros Socorros da Legião"] = {
201701,
},
["Herborista da Legião"] = {
201702,
},
["Escriba da Legião"] = {
201703,
},
["Joalheiro da Legião"] = {
201704,
},
["Coureiro da Legião"] = {
201705,
},
["Minerador da Legião"] = {
201706,
},
["Esfolador da Legião"] = {
201707,
},
["Alfaiate da Legião"] = {
201708,
},
["Arqueólogo da Legião"] = {
201709,
},
["Cozinheiro da Legião"] = {
201710,
},
["Chaves da Academia"] = {
201711,
201712,
},
["Cogumelos à Venda"] = {
201713,
},
["Impacto Sórdido"] = {
201714,
214720,
214721,
215589,
215590,
215591,
215592,
215593,
},
["Nham!"] = {
201715,
},
["Gosma Estourante"] = {
201716,
201949,
201950,
},
["Summon Moonfall Manafiend"] = {
201717,
},
["Curando Vigia Verdejante"] = {
201718,
},
["Summon Cursed Pile"] = {
201719,
},
["Equipamento de Explorador Submarino"] = {
201720,
201721,
},
["Imunidade a Veneno"] = {
201723,
},
["Raid Healing"] = {
201725,
},
["Alívio de Virid"] = {
201726,
},
["Martelo de Khaz'goroth Ativado"] = {
201727,
},
["Lágrimas de Eluna Ativadas"] = {
201728,
},
["Uh oh..."] = {
201729,
201751,
},
["Égide de Aggramar Ativada"] = {
201730,
},
["Pedramar de Golganneth Ativada"] = {
201731,
},
["Brado de Furacão"] = {
201736,
201954,
},
["Armadilha de Almas"] = {
201737,
201739,
1293100,
},
["Boia de Rebocador"] = {
201741,
231338,
},
["Ritual Cospe-Ossos"] = {
201743,
201744,
},
["Mira para Arma"] = {
201746,
},
["Medo Cego"] = {
201747,
},
["Caveira de Ritual"] = {
201748,
},
["Canalizando com Lâmina"] = {
201750,
},
["Hipnomelo"] = {
201755,
},
["Pescando"] = {
201756,
202834,
202843,
247829,
255498,
259561,
260037,
261762,
262860,
265700,
277915,
296495,
360716,
373299,
373301,
438491,
463743,
1234750,
1239033,
1239040,
1239227,
1241356,
1281811,
1281821,
1281822,
1281823,
1281824,
1281825,
1281827,
1281828,
1281829,
1281830,
1281831,
1281833,
},
["Vermetalo"] = {
201757,
},
["Marca dos Cavalgantes Negros"] = {
201763,
},
["Cogumente"] = {
201766,
},
["Tampa-verde"] = {
201767,
},
["Ossos do Ofício"] = {
201768,
},
["Alcance Debilitante"] = {
201769,
},
["Pegar a Lâmina"] = {
201775,
201776,
201777,
201778,
},
["Lâmina do Império Negro"] = {
201780,
205774,
285297,
291288,
},
["Cogumelo!"] = {
201781,
201782,
},
["Alerta de Intruso!"] = {
201785,
201786,
282974,
},
["Golpes com Mãos Pesadas"] = {
201787,
205003,
232054,
},
["Conversation - Death of the Deacon"] = {
201791,
},
["Revelar Almirante do Medo Elisa"] = {
201794,
},
["Cogumelo Tampinha"] = {
201798,
},
["Cogumelo Chapelão"] = {
201799,
},
["Pedramelo"] = {
201800,
},
["Cogumelo Vermetalo"] = {
201801,
201802,
},
["Fungo Flutuante"] = {
201803,
},
["Unha do Dedão de Skrog"] = {
201804,
202047,
},
["Visgo de Murloc Aromático"] = {
201805,
},
["Concha Perolada"] = {
201806,
},
["Broche de Peixe-Rainha Enferrujado"] = {
201807,
},
["Espinha Podre"] = {
201808,
202082,
},
["O Miado do Gato"] = {
201809,
},
["Minhoca do Pesadelo"] = {
201810,
},
["Folhacardo Afogado"] = {
201811,
},
["Lesma Marinha Fedida"] = {
201812,
202078,
},
["Isca de Salmão"] = {
201813,
},
["Ovo de Murloc Inchado"] = {
201814,
},
["Minhoca Congelada"] = {
201815,
},
["Anzol de Chifre de Alce"] = {
201816,
},
["Manjubinha Escamaprata"] = {
201817,
},
["Anel Vraikal Antigo"] = {
201818,
},
["Escama de Draco Mole"] = {
201819,
},
["Isca Encantada"] = {
201820,
240800,
},
["Estapear Murloc Adormecido"] = {
201821,
},
["Detrito Demoníaco"] = {
201822,
},
["Isca de Peixe-Machado"] = {
201823,
},
["Tubarão Furioso e Atordoado"] = {
201824,
},
["Gordura de Baleia em Decomposição"] = {
201825,
},
["Jogar de Volta"] = {
201826,
221474,
228539,
240138,
241501,
241504,
241515,
241516,
241517,
},
["Machado Encantado"] = {
201827,
},
["Laminegra Amaldiçoada"] = {
201830,
},
["Foice Fantasma"] = {
201831,
201833,
201947,
201984,
224724,
},
["Cólera Sombria"] = {
201834,
202074,
},
["Summon Felhunter"] = {
201836,
251422,
},
["Maldição de Isolamento"] = {
201839,
201842,
225568,
},
["Esqueleto-numa-Bolsa"] = {
201840,
201843,
},
["Gestão Rápida de Ninhada"] = {
201844,
},
["Spawn Fake Artifact"] = {
201849,
},
["Inseticida"] = {
201854,
201857,
204482,
},
["Demon Lord Despawn"] = {
201855,
},
["Bombardeio Vela Sangrenta"] = {
201856,
201860,
201871,
201906,
201907,
201908,
},
["Teleportation Portal Visual"] = {
201859,
},
["Alma Escurecida"] = {
201862,
},
["Chamado do Enxame"] = {
201863,
201866,
201868,
438249,
438801,
},
["Mente Amaldiçoada"] = {
201870,
215840,
},
["Embalo das Marés"] = {
201874,
201876,
},
["Pescaria de Peixe-rainha Amaldiçoado"] = {
201880,
201921,
201927,
},
["Pescaria de Perca Pinalimo"] = {
201881,
201922,
201928,
},
["Pescaria de Salmão Altamontês"] = {
201882,
201923,
201929,
},
["Pescaria de Trovarraia"] = {
201883,
201924,
201930,
},
["Pescaria de Carpa Escama Rúnica"] = {
201884,
201925,
201931,
},
["Pescaria de Barracuda Negra"] = {
201887,
201926,
201932,
},
["Estado de Sombra Enganadora"] = {
201888,
},
["Esporos de Algas"] = {
201890,
201895,
},
["Correnteza Submersa"] = {
201891,
216426,
216438,
382194,
383235,
},
["Canal Salobro"] = {
201893,
},
["Feral Kin - NYI"] = {
201894,
},
["Chamado das Profundezas"] = {
201896,
266494,
270183,
270184,
270185,
270186,
270187,
270483,
270484,
271028,
278313,
290183,
369605,
},
["Cosmetic - Artifact Soul Attack"] = {
201899,
},
["Mão Quente"] = {
201900,
215785,
},
["Portal Periodic"] = {
201901,
},
["Disparo Calcinante"] = {
201902,
203948,
220080,
220086,
220088,
383670,
383671,
393974,
},
["Esquish!"] = {
201903,
},
["Dark Drain 2"] = {
201905,
},
["Totemic Warrior - NYI"] = {
201911,
},
["Conversation - Death to Zakajz"] = {
201917,
},
["Curador de Basilisco"] = {
201936,
},
["Carne de Basilisco"] = {
201937,
},
["Rugido do Protetor"] = {
201939,
201940,
},
["Spawn Saboteur Visual"] = {
201942,
},
["Mais Sorte da Próxima Vez"] = {
201943,
},
["Tensão Superficial"] = {
201944,
216441,
1303626,
},
["Pesca de Sangue"] = {
201945,
},
["Mestre das Iscas"] = {
201946,
},
["Caminho do Linguado"] = {
201952,
216425,
},
["Monte de Carne Fresca"] = {
201958,
},
["Protótipo de Craniarma do Flintlocke"] = {
201963,
},
["Reativação"] = {
201976,
397702,
},
["Óculos Craniarma"] = {
201979,
},
["Jarra Cheia de Gosma"] = {
201980,
201999,
},
["Cancel Aura - Headgun Goggles"] = {
201982,
},
["Palidez Cadavérica"] = {
201995,
213726,
},
["Chamar Observador"] = {
201996,
},
["Dádiva dos Amaldiçoados"] = {
201997,
201998,
},
["Festerface Aggro VO"] = {
202000,
},
["Mãos Maculadas"] = {
202001,
},
["Kit Aranha"] = {
202008,
202009,
202010,
},
["Cosmetic - Holy Wards"] = {
202014,
202015,
},
["Predador"] = {
202021,
260257,
421693,
422137,
430664,
449864,
},
["Grande Jarro de Aranhas"] = {
202027,
},
["Send Event & Cancel Aura"] = {
202029,
},
["Perícia em Pesca"] = {
202030,
},
["Dente-de-sabre"] = {
202031,
391722,
},
["Feridas Feias"] = {
202032,
1265044,
},
["Set Health 10%"] = {
202035,
1224715,
},
["Halls of Valor Scenario Start Conversation"] = {
202036,
},
["Destruindo Tomo"] = {
202038,
},
["Protetor da Matilha"] = {
202043,
378986,
378987,
395336,
400202,
400204,
},
["Patada Feral"] = {
202045,
440143,
},
["Summon Priest Messenger"] = {
202051,
},
["Cosmetic - Holy Precast and Holy Flash Cast"] = {
202053,
},
["Bênção dos Murlocs"] = {
202056,
},
["Orientação de Eluna"] = {
202060,
273609,
393991,
},
["Arma de Ossos"] = {
202061,
255265,
},
["Ventos Frígidos"] = {
202062,
235224,
},
["Destruindo o Portal da Legião"] = {
202064,
221472,
224094,
224095,
224096,
233170,
},
["Bênção dos Folhacardos"] = {
202067,
},
["Gestar Ovos"] = {
202069,
},
["Lacerações Profundas"] = {
202070,
},
["Golpe Ossudo"] = {
202071,
208139,
},
["Tíbia"] = {
202072,
208140,
},
["Mutilação Enfurecida"] = {
202076,
202085,
},
["Barragem Salobra"] = {
202088,
202098,
},
["Druida Lorlathil"] = {
202091,
},
["Disguise02"] = {
202096,
},
["Soltando o Peixe"] = {
202099,
},
["Arremessar Osso"] = {
202104,
260136,
370598,
1229728,
1229729,
},
["Microcerveja"] = {
202107,
},
["Summon Faol in Tirisfal"] = {
202109,
202112,
},
["Rasgo Vil"] = {
202111,
202114,
202610,
203186,
203189,
203202,
203217,
203661,
205131,
216950,
219061,
219269,
251203,
},
["Evocar Carcereiro"] = {
202115,
},
["Mephistos 1"] = {
202116,
},
["Mephistos 2"] = {
202117,
},
["Mephistos 3"] = {
202118,
},
["Bastillax 4"] = {
202119,
},
["Carga da Nuvem de Hipnose"] = {
202121,
},
["Sedimento Ardente"] = {
202126,
202127,
202274,
410346,
410364,
},
["Rasgar a Alma"] = {
202128,
202177,
232706,
},
["Disfarce de Drog"] = {
202129,
},
["Isca Voraz"] = {
202130,
202132,
},
["Pesca Voraz"] = {
202131,
},
["Metamorfose Assustadora"] = {
202135,
220841,
},
["Signo do Silêncio"] = {
202137,
204490,
207682,
208709,
320417,
389809,
},
["Signo dos Grilhões"] = {
202138,
204834,
204843,
207665,
208673,
208674,
389807,
1214200,
1223592,
1223599,
1223621,
1223624,
1223637,
1223639,
1240890,
1240891,
1240897,
1240900,
1241210,
1245529,
},
["Signo da Aflição"] = {
202140,
207684,
207685,
208714,
389813,
1223443,
1223451,
1223452,
1225303,
},
["Derreter Sincelos"] = {
202141,
},
["Trigger: Mal'kess Killed"] = {
202144,
},
["Empty Energy [DNT]"] = {
202146,
205270,
205283,
247142,
347774,
},
["Graça do Filho da Noite"] = {
202148,
},
["Doug Test - Frontal Cone AOE Blizzard"] = {
202150,
},
["Summon: Brandolf to Jarl"] = {
202151,
},
["Hymdall Defeated Conversation"] = {
202152,
},
["Odyn VO - Hunting Ground Intro"] = {
202153,
},
["Provimento Vil"] = {
202154,
},
["Corrosivo"] = {
202158,
1289611,
},
["Odyn VO - Fenryr & Hymdall Defeated"] = {
202159,
},
["Evitar Ameaça"] = {
202162,
},
["Passos Amplos"] = {
202163,
202164,
},
["Vitória Iminente"] = {
202166,
202168,
283429,
296920,
458055,
1217880,
1235382,
},
["Abrasado"] = {
202169,
215478,
371875,
372450,
411754,
1257343,
1257348,
1257349,
1257350,
1271320,
},
["Legion Invasion (Small) Criteria Spell"] = {
202170,
},
["Cancel Legion Invasion (Small) Criteria Spell"] = {
202172,
},
["Ruína do Golias"] = {
202173,
202323,
},
["Reset Invasion Quests (Small)"] = {
202176,
},
["Cutilada Apocalíptica"] = {
202179,
},
["Kill Credit: Toryl Found"] = {
202186,
},
["Lança Quebra-gigante"] = {
202187,
202189,
202190,
202191,
202194,
202201,
202259,
203117,
},
["Totem da Ressonância"] = {
202188,
202192,
262417,
262419,
},
["Meditação Guiada"] = {
202200,
202248,
},
["Evocar Basilisco do Caçador"] = {
202203,
},
["Bombardeio Nefasto"] = {
202210,
202211,
202215,
},
["Cosmetic - Purple Cat Mark State (5.00)"] = {
202212,
},
["Players Cast VO Spell"] = {
202213,
},
["Céu"] = {
202216,
207069,
280528,
281433,
},
["Golpe de Mandíbula"] = {
202217,
221380,
258222,
450718,
},
["Kill Credit: Toryl Found (Threat List)"] = {
202219,
},
["Toryl Transform"] = {
202221,
202865,
},
["Garras Enredantes"] = {
202226,
},
["Kill Credit: Toryl Found (Aura Threat List)"] = {
202234,
},
["Lesma de Corrida Premiada"] = {
202241,
},
["Mordida Envenenada"] = {
202245,
},
["Conversation - Returned With Artifact"] = {
202250,
},
["Vivificado"] = {
202251,
},
["Ira do Matador de Gigantes"] = {
202258,
},
["Adaga da Distorção"] = {
202260,
},
["Trilha de Poeira Estelar"] = {
202263,
},
["Summon Calder"] = {
202264,
202548,
},
["Recongealing"] = {
202265,
},
["Meleca Pegajosa"] = {
202266,
},
["Portal Channel"] = {
202268,
},
["Bafo Incendiário"] = {
202272,
},
["Holy Wrath <NYI>"] = {
202275,
},
["Remove Calder's Aura"] = {
202276,
},
["Trilha de Fogo-fátuo"] = {
202279,
},
["Summon Eynar"] = {
202281,
202549,
},
["Remove Eynar's Aura"] = {
202282,
},
["Conversation - Revil Intro"] = {
202283,
},
["Caneco de Hidromel"] = {
202284,
202285,
202287,
202298,
},
["Brewmaster Staff Sheathing Passive"] = {
202286,
},
["Fúria Renovada"] = {
202288,
202289,
},
["Inabalável"] = {
202297,
352954,
352955,
352956,
352957,
352958,
1239581,
},
["Penas Cortantes"] = {
202302,
},
["Massacre Rastejante"] = {
202306,
202309,
227585,
},
["Prisioneiro da Legião"] = {
202308,
},
["Hiperfulminático Definitivo Marco III"] = {
202310,
},
["Destruição de Escudo"] = {
202312,
},
["Pluma Congelada"] = {
202313,
},
["Fervor da Batalha"] = {
202316,
316045,
1243871,
1246780,
},
["Bagata Fatigante"] = {
202318,
},
["Erguer Morto"] = {
202319,
202326,
202330,
202333,
202413,
227659,
228620,
},
["Teleporte: Salão da Ordem do Sacerdote"] = {
202324,
},
["Diversão do Millhouse"] = {
202329,
},
["Larry Test"] = {
202334,
202336,
235545,
},
["Barril Duplo"] = {
202335,
202346,
},
["Espinhos Entocados"] = {
202337,
},
["Estrelas Cadentes"] = {
202342,
202497,
1272339,
1282909,
1283436,
},
["Senhor das Estrelas"] = {
202345,
279709,
},
["Chama Estelar"] = {
202347,
212463,
366653,
1223418,
1223420,
},
["Pesquisa Culinária - Canelinha Magra"] = {
202349,
},
["Natures Balance - NYI"] = {
202356,
},
["Tormento Cristalino"] = {
202358,
},
["Comunhão Astral"] = {
202359,
400636,
450598,
450599,
},
["Bênção dos Ancientes"] = {
202360,
206492,
206498,
352105,
352106,
352107,
},
["Cova Rasa"] = {
202363,
},
["Cancel Odyn's Blessing"] = {
202366,
225585,
},
["Coice Potente do Boi"] = {
202370,
202372,
227996,
361618,
397248,
397249,
397250,
},
["Summon Rogues"] = {
202373,
202374,
202375,
202376,
202377,
202378,
202379,
202380,
},
["Summon Mages"] = {
202381,
202382,
202383,
},
["Lado Escuro da Lua"] = {
202384,
213062,
213063,
227688,
227689,
227690,
227691,
227692,
234668,
239306,
239307,
},
["Eu sou Sheilun, Cajado das Brumas"] = {
202385,
},
["Brilho do Crepúsculo"] = {
202386,
310741,
},
["Fogo do Cruzado"] = {
202390,
},
["Destruir Grilhões"] = {
202391,
},
["Boost 2.0 - Teleport Into Dungeon"] = {
202392,
},
["Inspiração de Brandolf"] = {
202393,
},
["Pesquisa Culinária - Ovo de Ave Selvagem"] = {
202395,
},
["Pesquisa Culinária - Costelões de Caça"] = {
202396,
},
["Pesquisa Culinária - Filé de Urso Gorduroso"] = {
202397,
},
["Pesquisa Culinária - Sangue Meridional"] = {
202398,
},
["Pesquisa Culinária - Peixe-rainha Amaldiçoado"] = {
202399,
},
["Pesquisa Culinária - Perca Pinalimo"] = {
202400,
},
["Pesquisa Culinária - Salmão Altamontês"] = {
202401,
},
["Pesquisa Culinária - Trovarraia"] = {
202402,
},
["Pesquisa Culinária - Carpa Escama Rúnica"] = {
202403,
},
["Pesquisa Culinária - Barracuda Negra"] = {
202404,
},
["Pesquisa Culinária - Naco de Bacon"] = {
202405,
},
["Viajar para Recife Crepuscular"] = {
202407,
},
["Chá Medicinal"] = {
202415,
},
["Ordem da Formação"] = {
202418,
},
["Guerreiro de Eluna"] = {
202425,
},
["Punhalada Solar"] = {
202426,
},
["Modificador de Escala 150%"] = {
202427,
},
["Neutralizar Magia"] = {
202428,
353502,
353503,
},
["Katarine para Brandolf"] = {
202429,
},
["Equilíbrio Natural"] = {
202430,
279649,
279652,
427324,
},
["Comer Pipoca"] = {
202432,
},
["Foice das Estrelas"] = {
202433,
},
["Recuperando Sheilun, Cajado das Brumas"] = {
202435,
202436,
202437,
202438,
},
["Vínculo Sashj'tar"] = {
202450,
},
["Vínculo Sashj'tar Destruído"] = {
202452,
},
["Splash FX"] = {
202456,
},
["Formação da Ordem dos Sacerdotes"] = {
202457,
},
["Fjolrik para Brandolf"] = {
202459,
},
["Maré de Sorte"] = {
202460,
202468,
216913,
216915,
},
["Fios Amaldiçoados"] = {
202463,
},
["Queimaduras de Fogo Solar"] = {
202466,
},
["Laith Spawn Effect"] = {
202467,
},
["Criteria - Complete Criteria Dummy"] = {
202469,
},
["Essência Maculada"] = {
202470,
202472,
228051,
228052,
232679,
232681,
240728,
242081,
},
["Teleporte para Solsten"] = {
202471,
202479,
},
["Baile de Máscaras"] = {
202477,
211086,
211135,
230370,
232767,
232951,
232967,
232968,
},
["Voar para Uldum"] = {
202478,
},
["Voar para o Deserto"] = {
202481,
},
["Gosma Virulenta"] = {
202483,
202485,
202487,
},
["Sinalizador de Telemancia"] = {
202488,
202489,
202581,
222981,
223069,
223077,
230914,
230915,
230916,
298713,
},
["Comer Cadáver"] = {
202490,
265474,
},
["Teleporte: Formação da Ordem do Posto"] = {
202491,
},
["Cura Ancestral"] = {
202495,
},
["Revil Convencido"] = {
202502,
204809,
},
["Revil Derrotado"] = {
202503,
202504,
204810,
204811,
},
["Dançarino das Lâminas"] = {
202507,
},
["A Colheita"] = {
202509,
202511,
391760,
},
["Summon Nomi"] = {
202510,
},
["Summon Oozing Beetle"] = {
202513,
202526,
},
["Sede do Destino"] = {
202514,
},
["Mandando Embora"] = {
202515,
},
["Golpe Afortunado"] = {
202521,
},
["Pistoleiro"] = {
202522,
},
["Brisa Refrescante"] = {
202523,
353508,
353509,
353557,
},
["Arauto do Destino"] = {
202524,
},
["Golpes Afortunados"] = {
202530,
},
["Carapaça Fantasmagórica"] = {
202533,
202534,
202536,
},
["Ordem Formada"] = {
202537,
},
["Campeã: Vanessa VanCleef"] = {
202538,
},
["Toryl Random Lines Trigger"] = {
202546,
},
["Toryl Random Lines Event"] = {
202547,
},
["Aplicando Bandagem"] = {
202550,
261622,
},
["Drenagem Sashj'tar"] = {
202551,
},
["Mapa do Tesouro"] = {
202554,
277457,
277460,
277506,
277513,
286788,
286792,
286793,
286794,
286795,
286796,
286797,
286798,
286830,
291150,
},
["Comungar com a Natureza"] = {
202556,
},
["Crédito da Água Negra"] = {
202558,
},
["Um Prato que se Come Frio"] = {
202560,
1234772,
},
["Render-se Jamais"] = {
202561,
279996,
},
["Spawn Corpse"] = {
202564,
202565,
},
["Visão Perfurante"] = {
202568,
},
["Vingança: Revanche"] = {
202573,
},
["Vingança: Ignorar Dor"] = {
202574,
},
["Domo da Bruma"] = {
202577,
205655,
},
["Bebendo Trago da Caminhada no Mar"] = {
202578,
},
["Pesquisa Culinária - Tiras de Cavala Seca"] = {
202580,
},
["Arrastando a Proa de Forgalash"] = {
202582,
},
["Summon: Forgalash's Prow"] = {
202584,
},
["AI Clear Target"] = {
202588,
202599,
208743,
208744,
228191,
},
["Armadura de Escama de Dragão"] = {
202589,
},
["Combo Mortal"] = {
202593,
262029,
262144,
339386,
401308,
401309,
},
["Ao Combate"] = {
202602,
202603,
232342,
235105,
240256,
288281,
288524,
},
["Teleporte: Terminal"] = {
202605,
224236,
232241,
263029,
},
["Éter Vigoroso"] = {
202611,
},
["Diagrama: Módulo de Demólitus"] = {
202616,
},
["[DND]Boost 2.0 - Target Dummy NPC Pointer"] = {
202617,
},
["Second Sight: Conversation"] = {
202620,
},
["Jaula do Carcereiro"] = {
202621,
357358,
357363,
},
["Encarceramento"] = {
202622,
202625,
363886,
},
["Into The Heavens - Abandon"] = {
202629,
202632,
},
["Into the Heavens  - Abandon"] = {
202630,
},
["Assustado!"] = {
202637,
},
["Evocar Ohn'ahra"] = {
202640,
},
["Credit - Karazhan Portal"] = {
202641,
},
["Oculeth Talking Head 08"] = {
202643,
},
["Prototype Pump-Action Bandage Gun - Heal Effect"] = {
202647,
},
["Prototype Pump-Action Bandage Gun - Version 1"] = {
202649,
},
["Ímpeto das Sombras"] = {
202650,
202677,
202682,
202694,
234440,
234441,
234920,
234922,
238315,
257317,
443837,
},
["Prototype Pump-Action Bandage Gun - Version 2"] = {
202651,
},
["Beijo do Vampiro"] = {
202652,
202676,
202766,
215206,
},
["Calibrando a Arma"] = {
202653,
202655,
},
["Prototype Pump-Action Bandage Gun - Version 3"] = {
202657,
},
["Enxame Sanguíneo"] = {
202659,
202785,
202944,
202947,
203364,
},
["Teleporte: Ruínas de Elune'eth"] = {
202664,
},
["Maldição dos Alfanjes do Terror"] = {
202665,
202668,
202669,
208245,
214862,
},
["Conversão do Deus do Caos"] = {
202678,
},
["Cabeça da Hidra"] = {
202680,
202681,
},
["Prototype Pump-Action Bandage Gun - Cover"] = {
202686,
},
["Rejuvenescimento Soturno"] = {
202691,
},
["Bandage Gun Aura"] = {
202692,
},
["Summon Tak-Tak's Kite (TO Scenario)"] = {
202693,
},
["Summon Spell Seeker"] = {
202696,
},
["Spell Seeker Dummy Aura"] = {
202699,
},
["Consagração Profanada"] = {
202703,
202704,
239008,
239010,
},
["Destino dos Alfanjes do Terror"] = {
202710,
202732,
},
["Fortuna dos Alfanjes do Terror"] = {
202712,
202730,
},
["Summon Murloc"] = {
202718,
},
["Kill Credit: \"A Desperate Journey\" Final Escort"] = {
202720,
},
["Estado Brilhante"] = {
202722,
204258,
},
["Katarine's Trigger"] = {
202723,
},
["Fjolrik's Trigger"] = {
202724,
},
["Stokalfr's Trigger"] = {
202725,
},
["Apodrecer e Definhar"] = {
202727,
343713,
},
["Mortos-que-andam"] = {
202731,
212610,
},
["Uma oferta que eles não podem recusar"] = {
202734,
202735,
},
["Bolsa de Ar Gosmenta"] = {
202736,
},
["Bênção de An'she"] = {
202739,
445200,
445206,
},
["Spell Seeker Dummy Aura 2"] = {
202741,
},
["Viajar para Pandária na Pipa"] = {
202742,
224985,
},
["Fortitude Amaldiçoada"] = {
202744,
202745,
},
["Táticas de Sobrevivência"] = {
202746,
202748,
},
["Dark Drain Void God Spell Bar"] = {
202749,
204919,
},
["Pedrapluma"] = {
202750,
},
["Ensinar Caminho do Táxi até Salão dos Exploradores"] = {
202752,
},
["Lâmina Oculta"] = {
202753,
202754,
441144,
441146,
459485,
},
["Engano"] = {
202755,
202757,
},
["Atribuir Barra de Feitiço de Sacerdote"] = {
202756,
},
["Summon Lilian Voss"] = {
202758,
},
["Spell Seeker Dummy Aura 3"] = {
202759,
},
["Spell Seeker Dummy Aura 4"] = {
202760,
},
["Praga da Banshee"] = {
202761,
202762,
357595,
358090,
358126,
358135,
359180,
},
["Grito de Stokalfr"] = {
202764,
},
["Meia-lua"] = {
202768,
274282,
373255,
},
["Tempo Nebuloso"] = {
202769,
202776,
},
["Fúria de Eluna"] = {
202770,
211545,
211547,
281871,
365640,
373269,
394111,
},
["Lua Cheia"] = {
202771,
274283,
373258,
1283447,
1283448,
1327569,
},
["Summon Nat Pagle"] = {
202775,
},
["Essência da Princesa de Sangue"] = {
202779,
202781,
202810,
232617,
},
["Summon Laser Beam Target"] = {
202780,
},
["Arnês do Basilisco"] = {
202786,
},
["Sobrescrever Lua Nova"] = {
202787,
274295,
373256,
},
["Sobrescrever Meia-lua"] = {
202788,
274297,
373259,
},
["Sobrescrever Lua Cheia"] = {
202789,
},
["Golpes Súbitos"] = {
202790,
390772,
},
["Pouncing Strikes Charge Effect"] = {
202794,
},
["Blood Princess - Mind Control Me"] = {
202798,
},
["Rei Pankalesk"] = {
202806,
},
["Sangrelix Fala"] = {
202807,
202884,
203301,
203302,
},
["Vitalidade Primeva"] = {
202808,
202812,
},
["Fedentino Fedorento"] = {
202811,
202813,
},
["Rejuvenescimento Profundo"] = {
202814,
},
["Agente: Lilian Voss"] = {
202815,
},
["Libertar Girinos"] = {
202816,
455422,
},
["Ganância"] = {
202820,
202822,
202823,
202824,
206356,
220050,
284940,
284943,
},
["Portal Periodic Elite"] = {
202827,
},
["Summon Tak-Tak's Kite (FROM Scenario)"] = {
202828,
},
["Warm Up Apocalypse Scenario"] = {
202830,
},
["Viajar para Tartaruga na Pipa"] = {
202831,
},
["Sombras Profundas"] = {
202832,
228668,
},
["Can Cast Ritual Spell"] = {
202835,
204544,
},
["Rede de Cadáver Aveludada"] = {
202836,
202838,
},
["Sopro de Stellagosa"] = {
202840,
202841,
202845,
},
["Avivamento Rápido"] = {
202842,
202890,
},
["Sangue por Sangue"] = {
202846,
233411,
356450,
356456,
},
["Impulso do Draco Etéreo"] = {
202847,
},
["Bacamarte"] = {
202848,
202895,
202897,
},
["Protótipo de Arma de Pé"] = {
202851,
},
["Bandagem de Tramasseda"] = {
202853,
202855,
202857,
},
["Tala de Tramasseda"] = {
202854,
202856,
202858,
},
["Evocar Demônio Inferior"] = {
202860,
224475,
233304,
},
["Caustivil"] = {
202861,
},
["Inverno Súbito"] = {
202864,
},
["Xavius Intro Conversation"] = {
202867,
},
["Evocar Irastilha"] = {
202868,
204769,
},
["Evocar Espreitador Vil"] = {
202869,
202870,
202871,
202963,
202964,
202966,
233317,
233318,
233319,
234247,
},
["Surto de Meridiano"] = {
202874,
202879,
},
["Evento Ritual de Sacerdote"] = {
202881,
},
["Boss 1 Death Conversation"] = {
202882,
},
["Boss 2 Death Conversation"] = {
202883,
},
["Fala Demoníaca"] = {
202885,
},
["Baluarte do Rompe-procelas"] = {
202889,
202891,
},
["Yang's Test Spell 01"] = {
202892,
},
["Benção de Uriah"] = {
202898,
202899,
},
["Orientação de Navarrogg"] = {
202904,
202905,
},
["Bênção da Fortuna"] = {
202907,
},
["Purificação Crina Corrente"] = {
202908,
202909,
},
["Morteiro Vil"] = {
202913,
202920,
229595,
229597,
254400,
},
["Mordida de Aranha"] = {
202914,
202933,
233022,
},
["Raspando Lowping"] = {
202921,
},
["Conversation Starter"] = {
202923,
202938,
374298,
374415,
},
["Xavius Precast"] = {
202924,
},
["Amortecido"] = {
202925,
202981,
},
["AI Cast - Player Cast - Shaving Lowping"] = {
202926,
},
["Impacto Vil Aleatório"] = {
202927,
},
["Copiando Diagrama"] = {
202929,
},
["AI Cast - Player Cast - Copy Head"] = {
202930,
},
["Conversation: Poachers 01"] = {
202931,
},
["Carregando Arpão Sashj'tar"] = {
202932,
},
["World Generic NPC Area Trigger - Player-Triggered - General Trigger 1 to Self - 120s Personal C/D"] = {
202935,
},
["Evocar Demônios Inferiores"] = {
202936,
224480,
233305,
},
["Fervor Lunar"] = {
202937,
282574,
},
["Conversation: Poachers 02"] = {
202939,
},
["Lua e Estrelas"] = {
202940,
202941,
233750,
233756,
234084,
},
["Dar uma Irastilha"] = {
202943,
},
["Kill Credit: Priest Promoted"] = {
202945,
},
["Their Numbers Are Legion: Stabilizer Fel Explosion"] = {
202948,
},
["Their Numbers Are Legion: Soul Harvester Fel Explosion"] = {
202951,
},
["Fell Emerge FX"] = {
202952,
},
["Summon Murloc Slave"] = {
202954,
},
["Sopro Infestado"] = {
202968,
202977,
202978,
204163,
},
["Bomba de Força"] = {
202974,
202975,
},
["Evocar Língua de Serpe"] = {
202979,
202983,
202984,
},
["Gema Bruta"] = {
202980,
203005,
242152,
},
["Domínio da Vida de Faol"] = {
202982,
},
["Conversation: Poachers 03"] = {
202985,
},
["Conversation: Poachers 04"] = {
202986,
},
["Conversation: Poachers 05"] = {
202987,
},
["Conversation: Poachers 06"] = {
202988,
},
["Evocar Mo'arg"] = {
202989,
202994,
},
["Conversation: Poachers 07"] = {
202990,
},
["Conversation: Poachers 08"] = {
202991,
},
["Boneco de Saque de Hipogrifo"] = {
202992,
},
["Cosmetic - Chains v2 (Left Hand --> Right Foot)"] = {
202993,
},
["Poder de Goldrinn"] = {
202996,
394046,
},
["Erradicação Arcana"] = {
202998,
210025,
},
["BlizzCon 15: Raio Ocular para Gary"] = {
202999,
},
["Presa de Goldrinn"] = {
203001,
394047,
},
["Espírito de Goldrinn"] = {
203002,
204628,
},
["Mundo das Trevas"] = {
203007,
},
["Resgatar Girino"] = {
203008,
203009,
},
["Boost 2.0 - SendEvent - Spawn Wave 2"] = {
203010,
},
["Seccionamento Arcano"] = {
203011,
210026,
},
["Boost 2.0 - SendEvent - Spawn Wave 3"] = {
203012,
},
["Boost 2.0 - SendEvent - Spawn Wave 4"] = {
203013,
},
["Boost 2.0 [Mage] - Final Challenge - Wave 2 - Start Conversation"] = {
203015,
},
["Disparo Duplo"] = {
203412,
203414,
203486,
260402,
473370,
},
["Boost 2.0 [Mage] - Final Challenge - Wave 3 - Start Conversation"] = {
203016,
},
["Boost 2.0 [Mage] - Final Challenge - Wave 4 - Start Conversation"] = {
203017,
},
["Toque da Lua"] = {
203018,
213672,
},
["Rebento do Céu Noturno"] = {
203019,
},
["Criar Diabretes"] = {
203020,
},
["Disparar Balista Sashj'tar"] = {
203021,
},
["Blade Dancer Spawn (B)"] = {
203022,
},
["Gemas Brutas"] = {
203023,
},
["Sopro Corrompido"] = {
203028,
204767,
228564,
228565,
228566,
232418,
},
["Liberação de Margrave"] = {
203030,
},
["Lançamento Reverso de Montaria Assento 1 Personalizado"] = {
203031,
},
["Ride Vehicle Custom"] = {
203032,
},
["Summon Riding Hippogryph"] = {
203034,
},
["Teleporte Terreno"] = {
203039,
},
["Empurrar o Cristal"] = {
203041,
},
["Boost 2.0 - Imp Spawn Point Effect"] = {
203042,
},
["Stokalfr para Brandolf"] = {
203043,
},
["Terra Infestada"] = {
203044,
203045,
203078,
203537,
204377,
204476,
221803,
221804,
},
["Colocar Torreta"] = {
203046,
203183,
203184,
203185,
203187,
203188,
},
["Ping Slaves for Escape"] = {
203047,
},
["Setas Sombrias"] = {
203049,
},
["Destruir Fragmentos"] = {
203051,
},
["Sucata"] = {
203053,
208378,
211151,
211154,
474222,
1223513,
},
["Archaeology Trap - Highmountain Tauren"] = {
203082,
},
["Marca de Ysondra"] = {
203083,
203102,
},
["Marca de Emeriss"] = {
203084,
203125,
224625,
},
["Marca de Taerar"] = {
203085,
203121,
224627,
},
["Marca de Lethon"] = {
203086,
203124,
224626,
},
["Force Detonation"] = {
203087,
},
["Boost 2.0 - General Aura"] = {
203089,
},
["Tiro Dundum"] = {
203092,
},
["Despawn Personal Turrets"] = {
203093,
},
["Evocar Espírito Tauren Nervoso"] = {
203094,
},
["Podridão"] = {
203095,
203096,
203097,
203535,
203536,
1244332,
1244334,
1245051,
1245055,
1253222,
},
["Archaeology Trap - Highborne"] = {
203098,
},
["Summon Angry Highborne Spirit"] = {
203099,
},
["Archaeology Trap - Demonic"] = {
203100,
},
["Summon Wyrmtongue Collector"] = {
203101,
},
["Raio da Pedra de Evocação"] = {
203103,
},
["Jogar Ampola"] = {
203104,
211994,
306959,
},
["Raio da Estação do Meridiano - Baixo"] = {
203106,
},
["Cutilada Cristalina"] = {
203107,
},
["Dilaceração das Sombras"] = {
203108,
203109,
228252,
430177,
},
["Pesadelo Adormecido"] = {
203110,
210034,
},
["Chieftain Spawn"] = {
203111,
},
["Larry Test Polymorph Morag Brute"] = {
203113,
281383,
},
["Giro Crepuscular"] = {
203114,
203115,
},
["Trauma de Sangue"] = {
203116,
},
["Limiar do Crepúsculo"] = {
203118,
203119,
},
["Alvo de Grande Valor"] = {
203120,
260912,
},
["Chieftain Despawn"] = {
203122,
},
["Convo Aggro Line"] = {
203127,
},
["Maestria em Tiro Certeiro"] = {
203129,
203132,
},
["Disparar e Rezar"] = {
203133,
203135,
466544,
466545,
466546,
469369,
1221299,
1225930,
},
["Convo Ability Callout 01"] = {
203134,
},
["Convo MC 01"] = {
203136,
},
["Convo MC 02"] = {
203137,
},
["Convo Death"] = {
203138,
},
["Fissura Sifonante"] = {
203146,
},
["Mana Instável"] = {
203148,
203439,
220871,
220872,
220875,
227502,
},
["Instintos Animais"] = {
203149,
204315,
232646,
},
["Tiro de Franco-atirador"] = {
203155,
348320,
348321,
},
["Fazer Juramento de Serviço"] = {
203156,
203240,
},
["Raio do Cristal"] = {
203158,
},
["Esmagar Conduíte"] = {
203159,
},
["Conduíte de Cristal"] = {
203162,
},
["Avancem, morcegos!"] = {
203163,
},
["Fixado!"] = {
203164,
},
["Summon Demon Hunters"] = {
203165,
203167,
203169,
203170,
},
["Corrente da Morte"] = {
203173,
203174,
203203,
},
["Sucumbir"] = {
203175,
396071,
},
["Impacto Acelerado"] = {
203176,
},
["Repercussões Violentas"] = {
203177,
},
["Cancel/Complete Scene - Margrave's Release"] = {
203181,
},
["Cutilada Tripla"] = {
203195,
},
["Seta de Água Fria"] = {
203200,
},
["Mestre das Selvas"] = {
203205,
},
["Visão de Portal"] = {
203211,
203220,
203221,
203222,
203223,
},
["Isca e Anzol"] = {
203213,
203214,
457034,
},
["Sifão Caótico"] = {
203215,
203246,
206815,
215322,
1227310,
1261763,
},
["Cosmetic - Earth Channel (ReadyUnarmed w/World effects)"] = {
203216,
},
["Aprisionar em Gelo"] = {
203218,
},
["Escapar"] = {
203219,
227172,
396224,
1256748,
},
["Ferida Recente"] = {
203224,
},
["Pele de Dragão"] = {
203225,
},
["Intolerância"] = {
203227,
},
["Luz da Atalaia"] = {
203229,
},
["Salto de Gigantes"] = {
203230,
},
["Reflect Generates Rage Proc Trigger"] = {
203231,
},
["Bando de Caça"] = {
203235,
},
["Ceifando Carne"] = {
203236,
},
["Enraged Darkshard Spawn Visual"] = {
203237,
},
["Garras Maléficas"] = {
203242,
},
["Borbulhando ao Limite"] = {
203251,
},
["Estilhaços de Tempo"] = {
203254,
},
["Segurando Ovo"] = {
203255,
},
["Escudo Gigante"] = {
203257,
},
["Conversation - Dreadlord Fight"] = {
203262,
203265,
203417,
203420,
203421,
203422,
203424,
203444,
203446,
203488,
204489,
205514,
},
["Acelerador de Chamas"] = {
203275,
203277,
203278,
453282,
453283,
},
["Pirocinese"] = {
203283,
},
["On Accept: Testing the Waters"] = {
203287,
},
["Camera Shake - Small"] = {
203288,
203289,
203746,
},
["Libertar os Bebeliscos"] = {
203293,
},
["Talho Vasto"] = {
203294,
204052,
263583,
},
["Disparar Arpão"] = {
203298,
},
["Impacto de Disparar Arpão"] = {
203299,
},
["Summon Jandvik Longboat"] = {
203305,
},
["Infested Breath - Grid Test Trigger"] = {
203307,
},
["Murquinho Ganha um Peixe"] = {
203308,
203309,
},
["Evocar Vermingue Voraz"] = {
203310,
},
["Guardião Lunapoente"] = {
203314,
},
["Fogos da Justiça"] = {
203316,
209785,
},
["Raio de Vinhas Emaranhadas"] = {
203320,
},
["Crop Appears Poof"] = {
203322,
},
["Esmagamento com a Clava"] = {
203323,
275882,
},
["Retorcendo-se"] = {
203324,
203325,
},
["Saltando"] = {
203332,
229445,
260415,
281076,
},
["Desencadeando"] = {
203333,
1225692,
},
["Grow And Taunt 1"] = {
203334,
},
["Gelo Diamantino"] = {
203340,
},
["Colher Vegetal Saltitante"] = {
203344,
},
["Barco Jandvik: Fim da Chaveta de Entrada"] = {
203345,
},
["Dummy Manafiend Interact"] = {
203347,
},
["Rugido Intolerável"] = {
203348,
},
["Attack and Assail Combat Aura"] = {
203349,
},
["Remove Aura: Attack and Assail"] = {
203350,
},
["Control Panel FX"] = {
203351,
},
["Convocar Chamas Sombrias"] = {
203352,
203353,
},
["Rompendo o Portal"] = {
203358,
},
["Marca do Guardião"] = {
203363,
203390,
},
["Lodo Infecto"] = {
203366,
},
["Evocar Mãe Matrona Malévola"] = {
203369,
},
["Detecção de Aura"] = {
203370,
},
["Agarrar Árvore"] = {
203371,
},
["Expulsar Sombras"] = {
203373,
205412,
223641,
223643,
243618,
317359,
},
["Seguidor: Emmarel Guardassombra"] = {
203376,
},
["Well of Souls FX"] = {
203380,
},
["Chen Segurando Barrica"] = {
203383,
},
["Imagem Sombria"] = {
203384,
203385,
203514,
217208,
217209,
217468,
226085,
226089,
266073,
310662,
310762,
},
["Chen Segurando Cajado"] = {
203386,
},
["Selo de Compromisso"] = {
203389,
},
["Resina Reativa"] = {
203399,
203406,
203407,
409785,
410063,
410065,
468146,
468152,
},
["Atirar Árvore"] = {
203400,
1276505,
},
["Fúria da Águia"] = {
203413,
203415,
214848,
},
["Cosmetic - Fel Meteor (KMS)"] = {
203425,
},
["Vovó Malte do Trovão"] = {
203427,
},
["Cervoquímico Jung"] = {
203428,
},
["Ponshu"] = {
203430,
},
["Labirintos"] = {
203433,
203599,
},
["Sufocar Meryl"] = {
203440,
},
["Drogue Forte"] = {
203441,
203575,
},
["Leite de Mamute"] = {
203443,
},
["Portal Maintenance"] = {
203448,
},
["Criar Disfarce"] = {
203449,
},
["Choque Energizado"] = {
203450,
},
["Drogue Azul"] = {
203451,
},
["Casca Reforçada"] = {
203453,
203454,
},
["Congealed Blood Trigger"] = {
203456,
},
["Dissipar Marca"] = {
203458,
203461,
471499,
},
["Vontade Infernal"] = {
203463,
},
["Spell Seeker Portal Area Trigger Summon"] = {
203464,
},
["Perseguição sem Fim"] = {
203467,
},
["Vislumbre"] = {
203468,
354489,
354610,
},
["Congealed Blood Destruct Trigger"] = {
203469,
},
["Reverse Cast Ride Vehicle (HC) on Demon Creator"] = {
203470,
},
["Congealed Blood Destruct Effect"] = {
203471,
},
["Evocar Parceiro de Bebedeira"] = {
203472,
},
["Summon Portal Bunny"] = {
203473,
},
["Meldir"] = {
203474,
},
["Chave Coletada"] = {
203475,
},
["Ash'alah Kill Credit"] = {
203476,
},
["Evocar Tyrande"] = {
203477,
},
["Summon Keystone"] = {
203481,
},
["Mission Control FX"] = {
203483,
},
["Drogue Zero"] = {
203491,
},
["Energizar Gigante do Mar"] = {
203492,
},
["Kill Credit: Primal Payback"] = {
203496,
},
["Summon Spiderling"] = {
203499,
},
["Jarra de Drogue"] = {
203501,
},
["Ping Communication Orb"] = {
203502,
203503,
},
["Summon Aegira"] = {
203504,
},
["Switch Impact"] = {
203506,
},
["Cerva Tempestuosa Amarga"] = {
203507,
},
["Cerva Tempestuosa Fraca"] = {
203508,
},
["Mulso Tempestuoso Fulgurante"] = {
203510,
},
["Frutos de Passagem"] = {
203511,
},
["Proteções Demoníacas"] = {
203513,
278386,
320381,
320382,
1227146,
1227161,
1277736,
},
["Provar Mulso Tempestuoso Fulgurante"] = {
203517,
},
["Provar Mulso Tempestuoso Fraco"] = {
203521,
},
["Provar Cerva Tempestuosa Amarga"] = {
203522,
},
["Fúria de Neltharion"] = {
203524,
203526,
214872,
1223268,
1223269,
},
["Re-use Toy Conversion"] = {
203531,
203532,
},
["Balangandã de Gelo Preto"] = {
203533,
},
["Esfera do Pesadelo"] = {
203540,
},
["Explosão Arcana Furiosa"] = {
203542,
},
["Champions: Summon Vehicle (Survival Hunter)"] = {
203544,
},
["Campeões: Evocar Veículo (Xamã)"] = {
203547,
},
["Impacto do Rio"] = {
203548,
203549,
},
["Fúria Cega"] = {
203550,
},
["Preparado"] = {
203551,
203650,
},
["Coração do Enxame"] = {
203552,
203561,
203635,
203636,
203647,
204545,
364152,
364155,
},
["Crescimento Concentrado"] = {
203553,
203554,
347621,
351236,
},
["Lâminas do Demônio"] = {
203555,
203796,
290272,
},
["Mestre da Glaive"] = {
203556,
213405,
389763,
},
["Presa Afiada"] = {
203566,
268803,
268816,
},
["Escamas do Guardador da Terra"] = {
203567,
203568,
},
["Cosmetic - Frosty Circle (Small)"] = {
203570,
},
["Despawn Mana Focuser"] = {
203572,
},
["Maçãs Envenenadas"] = {
203573,
},
["Escamas de Dragão"] = {
203576,
203581,
},
["Meu Amado Monstro"] = {
203577,
},
["Champions: Summon Vehicle (Skyhorn Air)"] = {
203598,
},
["Impacto Imolador"] = {
203603,
203609,
},
["Credit - Speak to Meryl"] = {
203604,
},
["Contender"] = {
203605,
1239027,
},
["Conversation - Formation Intro"] = {
203606,
204503,
},
["Cosmetic - Fel Explosion"] = {
203612,
},
["Greater Invisibility"] = {
203613,
},
["Sem Colarinho"] = {
203614,
},
["Chama Sombria Calcinante"] = {
203615,
},
["Evocar Lady S'theno"] = {
203616,
},
["Imolação em Chamas Sombrias"] = {
203617,
},
["Energia Caótica"] = {
203618,
203619,
203622,
205048,
205049,
205050,
214829,
214831,
234107,
236482,
236551,
239339,
239340,
324989,
324990,
324991,
324998,
},
["Cutilada Habilidosa"] = {
203621,
},
["Início de Primavera"] = {
203624,
428937,
},
["Impacto de Escória Sombrio"] = {
203625,
203626,
},
["Quebra-cabeças de Xamã Nível 01 Completo"] = {
203627,
},
["Quebra-cabeças de Xamã Nível 02 Completo"] = {
203628,
},
["Quebra-cabeças de Xamã Nível 03 Completo"] = {
203629,
},
["Quebra-cabeças de Xamã Nível 04 Completo"] = {
203630,
},
["Quebra-cabeças de Xamã Nível 05 Completo"] = {
203631,
},
["Serviçal: Lady S'theno"] = {
203633,
203663,
},
["Grito do Raptor"] = {
203638,
203640,
},
["Arcano"] = {
203642,
219834,
226028,
226029,
226030,
1239154,
},
["Anel-sinete de Elemêntio Eterno Nobre"] = {
203657,
},
["Champions: Summon Vehicle (Warrior)"] = {
203658,
},
["Start Interrogation Scene"] = {
203660,
},
["Atrair Filho da Noite"] = {
203662,
},
["Retalhar Carne"] = {
203666,
215920,
},
["Flor do Pesadelo"] = {
203667,
203672,
203686,
203687,
203690,
205278,
205945,
207681,
211497,
220938,
225699,
},
["Vai, Fofo"] = {
203669,
218955,
},
["Força Explosiva"] = {
203670,
333791,
333792,
},
["Trinchador Infernal"] = {
203673,
},
["Cena de Sênegos"] = {
203674,
},
["Transportar"] = {
203675,
241271,
245565,
245573,
},
["Evocar Senhor da Batalha Gaardoun"] = {
203676,
203721,
},
["Potencialização de Fogovil"] = {
203682,
},
["Tocado pelo Fogovil"] = {
203683,
},
["Cosmetic - Shine Bright"] = {
203692,
},
["Arremesso de Laje"] = {
203694,
203695,
},
["Estado de Patas de Urso"] = {
203696,
},
["Fazendo Amigos"] = {
203703,
203705,
336657,
},
["Mana Burn"] = {
203707,
},
["Estado de Chifres"] = {
203708,
},
["Dádiva das Selvas"] = {
203709,
1262034,
},
["Homem-foguete"] = {
203711,
},
["Vitória Nível 01"] = {
203714,
310213,
},
["Vitória Nível 02"] = {
203715,
310214,
},
["Vitória Nível 03"] = {
203716,
310215,
},
["Vitória Nível 04"] = {
203717,
310216,
},
["Vitória Nível 05"] = {
203718,
310217,
},
["Espinhos Demoníacos"] = {
203720,
203819,
321028,
391159,
},
["Salão da Ordem dos Caçadores"] = {
203722,
},
["Trigger"] = {
203723,
262078,
},
["Evocar Guerreiro Grislíngua"] = {
203725,
203726,
},
["Summon Monkey King"] = {
203730,
},
["Descenso do Mestre"] = {
203732,
203734,
},
["Ascensão do Mestre"] = {
203733,
203735,
},
["Summon Chen Stormstout"] = {
203737,
},
["Cuspir na Bebida"] = {
203739,
},
["Bênção de Aviana"] = {
203740,
203741,
},
["Anel Esmeralda"] = {
203743,
203744,
},
["Empurrão Suave"] = {
203745,
},
["Maestria: Sangue Vil"] = {
203747,
321299,
},
["Asas Cortadas"] = {
203748,
215094,
350748,
},
["Recompensa do Caçador"] = {
203749,
},
["Dissipar Ilusões"] = {
203750,
203887,
217756,
230392,
},
["Coureador Superior"] = {
203751,
},
["Astúcia do Caçador"] = {
203752,
},
["Regras de Combate"] = {
203754,
265895,
265896,
265898,
290008,
290009,
290010,
},
["Aspecto do Senhor Celeste"] = {
203755,
203927,
},
["Pelas Costas"] = {
203756,
},
["Bicada da Águia"] = {
203757,
},
["Farejar"] = {
203759,
391521,
391565,
400131,
411068,
},
["Detector"] = {
203761,
230368,
248705,
276675,
298085,
307007,
309748,
333670,
339781,
351410,
442041,
},
["Lançamento Reverso de Pilotar Barco Jandvik"] = {
203763,
},
["Pilotar Barco Jandvik"] = {
203764,
},
["Evocar Espírito Profanado"] = {
203766,
207573,
},
["Espírito Profanado"] = {
203768,
203772,
},
["Vinhas Profanadas"] = {
203770,
},
["Erupção Profanada"] = {
203771,
},
["Kill Credit: Attack and Assail"] = {
203773,
},
["Primeiro Vingador"] = {
203776,
327225,
},
["Ejetar Passageiro do Canhão Jandvik"] = {
203781,
},
["Mirada"] = {
203790,
203802,
203803,
203804,
205274,
220442,
255985,
255986,
312493,
359624,
},
["Último Defensor"] = {
203791,
},
["Marcador de Garranha"] = {
203807,
},
["Galhardete Honorável"] = {
203808,
203812,
203814,
},
["Corrupção do Sonho"] = {
203809,
204008,
204009,
204010,
204245,
205528,
},
["Sonolência"] = {
203810,
206006,
229596,
249238,
355561,
388053,
427044,
460879,
460881,
},
["Coelho do Chapéu"] = {
203811,
203818,
239529,
239540,
239560,
239561,
},
["Estouro Corrompido"] = {
203817,
203827,
203828,
},
["Anel de Diamante Preto Eterno"] = {
203820,
},
["Yalia Chega"] = {
203821,
},
["Expulsão do Bosque"] = {
203822,
226074,
},
["Chrono Shard Spawn Visual"] = {
203823,
},
["Chapéu de Akazamzarak"] = {
203826,
239526,
},
["Nada nas Minhas Mangas"] = {
203830,
},
["Divisão Temporal"] = {
203833,
},
["Brilliance Aura"] = {
203834,
203836,
},
["Chrono Shard Pulse Visual"] = {
203835,
203878,
},
["Sifonar Espírito"] = {
203837,
203839,
203840,
203888,
205474,
224438,
319560,
319562,
319563,
319940,
},
["Despawn Dummy"] = {
203841,
},
["Galhardete de Prestígio"] = {
203843,
203846,
203849,
},
["Galhardete da Elite"] = {
203844,
203847,
203850,
},
["Galhardete Estimado"] = {
203845,
203848,
203852,
},
["Dardejador do Aventureiro"] = {
203853,
},
["Nunca confie num mago"] = {
203857,
203863,
},
["Esforço Combinado"] = {
203860,
},
["Estatuificação"] = {
203862,
},
["Balão Pandaren"] = {
203866,
},
["Bênção de Shaohao"] = {
203870,
},
["Valtrois Talking Head 01"] = {
203873,
},
["Serviçal: Kayn Solfúria"] = {
203874,
},
["Serviçal: Altruis, o Sofredor"] = {
203875,
},
["Teleporte: Salão da Ordem dos Monges"] = {
203876,
},
["Summon Balloon"] = {
203877,
},
["Descarga de Centelha"] = {
203879,
203880,
},
["Summon Chrono Shard"] = {
203881,
},
["Banir no Tempo"] = {
203882,
203883,
203922,
203941,
215627,
},
["Cancel Cat Form"] = {
203885,
},
["Sentidos Arcanos"] = {
203886,
},
["Summon Jandvik Citizen 01"] = {
203889,
},
["Summon Underbelly Guard"] = {
203892,
},
["Retalho Flanqueante"] = {
203898,
294335,
},
["Summon Jandvik Citizen 02"] = {
203899,
},
["Summon Jandvik Citizen 03"] = {
203900,
},
["Summon Jandvik Citizen 04"] = {
203901,
},
["Summon Jandvik Citizen 05"] = {
203902,
},
["Summon Jandvik Citizen 06"] = {
203903,
},
["Summon Jandvik Citizen 07"] = {
203904,
},
["Summon Jandvik Citizen 08"] = {
203905,
},
["Summon Jandvik Citizen 09"] = {
203906,
},
["Summon Jandvik Citizen 10"] = {
203907,
},
["Summon Jandvik Citizen Master"] = {
203908,
},
["Escudo e Elmo"] = {
203910,
},
["Arena Teleport"] = {
203911,
},
["Protótipo F"] = {
203912,
383668,
},
["Protótipo D"] = {
203913,
},
["Banido no Tempo"] = {
203914,
},
["Marcador de Baleia à Vista"] = {
203915,
},
["Operador de Penalidade de Garranha"] = {
203919,
},
["Jump to Arms Scenario"] = {
203920,
203921,
},
["Tomando o Poder"] = {
203925,
210093,
210105,
210453,
210467,
210485,
210489,
210499,
210502,
},
["Lens Spawn Spell"] = {
203926,
},
["Summon Jandvik Warrior 01"] = {
203929,
},
["Summon Jandvik Warrior 02"] = {
203930,
},
["Summon Jandvik Warrior 03"] = {
203931,
},
["Summon Jandvik Warrior 04"] = {
203932,
},
["Summon Jandvik Warrior 05"] = {
203933,
},
["Summon Jandvik Warrior Master"] = {
203934,
},
["Summon Jandvik Warrior 06"] = {
203936,
},
["Summon Jandvik Warrior 07"] = {
203937,
},
["Summon Jandvik Warrior 08"] = {
203938,
},
["Summon Jandvik Warrior 09"] = {
203939,
},
["Summon Jandvik Warrior 10"] = {
203940,
},
["Totalmente Curado"] = {
203942,
203943,
},
["Remover Disfarce"] = {
203944,
},
["Espinheiras"] = {
203953,
203958,
213709,
1258177,
1258178,
1258179,
1258180,
1285733,
1322044,
1322045,
1322046,
1322047,
1330193,
},
["Talho Quebraterra"] = {
203956,
278720,
},
["Esconder em Plena Vista"] = {
203959,
},
["Valtrois Talking Head 02"] = {
203960,
},
["Guardião Galáctico"] = {
203964,
213708,
},
["A Lei da Selva"] = {
203965,
},
["Vínculo Pesadelar"] = {
203966,
203969,
},
["Acender a Pira de Throndyr"] = {
203967,
},
["Pisadura Selvagem"] = {
203968,
203971,
},
["IA Personalizada"] = {
203970,
208726,
208740,
211407,
211492,
},
["Valtrois Talking Head 03"] = {
203973,
},
["Guarda da Terra"] = {
203974,
203975,
},
["Reverter Forma de Viagem"] = {
203979,
255543,
287120,
},
["Fragmentos de Alma"] = {
203981,
210788,
1245577,
1245584,
},
["Ver Thisalee"] = {
203984,
},
["Teleporte do Navio da Legião"] = {
203985,
},
["Teleporte para Navio da Legião"] = {
203986,
217014,
},
["Abandon Call of the Wilds"] = {
203987,
},
["Despawn Library Portal"] = {
203990,
},
["Cosmetic Phase Aura"] = {
203991,
204519,
204535,
},
["Atirar Cristais Negrastilha"] = {
203993,
},
["Jogar Lúpulo"] = {
203994,
204392,
},
["Jogar Fungo negro"] = {
203995,
},
["Cerva Tempestuosa Perfeita"] = {
203997,
},
["Seguidor: Chen Malte do Trovão"] = {
203998,
},
["Arremessar Saco"] = {
203999,
},
["HMC TEST - KURT"] = {
204000,
},
["Outro Conversation"] = {
204007,
204164,
204169,
204174,
204183,
204672,
204674,
204676,
204998,
205008,
205068,
205530,
206321,
206326,
206327,
206438,
206502,
206512,
206520,
206523,
206524,
206584,
206694,
206695,
206696,
206708,
206752,
207016,
207020,
207022,
207023,
207027,
207032,
207213,
207486,
208252,
208256,
208260,
208262,
208264,
208266,
208268,
208304,
208306,
208318,
208442,
208450,
208458,
208485,
208503,
208604,
208633,
208712,
208747,
208751,
208756,
208788,
208812,
208975,
208977,
209052,
209054,
209075,
209078,
209144,
209266,
209306,
209328,
209398,
209551,
209589,
209711,
209738,
209751,
209760,
209762,
209766,
209771,
209773,
209775,
209777,
209900,
209924,
210193,
210408,
210442,
210564,
210629,
210710,
210870,
211324,
211352,
211356,
211359,
211361,
211365,
211374,
211597,
211606,
211609,
211622,
211652,
211909,
212239,
212348,
212349,
212350,
212351,
212419,
212447,
213068,
213070,
213072,
213074,
213347,
213927,
213929,
214389,
214982,
214984,
215341,
215361,
215372,
215474,
215611,
215613,
215615,
215617,
215677,
215831,
215897,
215959,
215990,
216051,
216053,
216063,
216084,
216104,
216147,
216742,
217418,
217419,
217420,
217422,
217423,
218038,
218039,
218040,
218041,
218042,
218043,
218051,
218053,
218054,
218055,
218056,
218057,
218058,
218059,
218060,
218061,
218062,
218063,
218064,
218065,
218970,
218971,
218972,
218973,
218974,
218975,
219851,
220797,
220801,
220805,
220808,
220810,
220812,
220815,
220819,
220821,
220823,
220825,
220827,
220829,
220832,
220834,
220838,
220859,
220864,
220867,
221108,
221109,
221110,
221111,
221112,
221650,
221851,
221853,
221855,
221871,
221880,
221889,
221893,
221895,
222264,
222498,
222699,
222704,
222710,
222720,
222722,
222724,
222731,
222734,
222737,
222740,
222743,
222747,
222751,
222756,
222758,
222768,
222821,
222941,
223074,
223075,
223140,
223294,
223320,
223351,
223368,
223502,
223681,
223860,
223878,
223880,
223882,
223885,
223889,
223891,
223907,
223910,
224494,
226487,
229049,
229070,
229089,
229365,
229474,
229483,
229669,
229673,
229883,
229892,
229897,
229910,
230020,
230132,
230133,
230134,
230135,
230136,
230157,
230281,
230282,
230321,
230409,
230429,
230430,
230486,
230495,
230857,
230879,
230897,
230939,
231223,
231369,
231370,
231479,
231480,
231481,
231482,
231483,
231484,
231485,
231486,
231714,
231743,
231887,
231888,
232035,
232334,
232622,
232969,
233142,
233145,
233826,
233890,
234117,
234120,
234466,
234468,
234469,
234474,
234485,
234487,
234605,
234699,
234709,
234962,
234964,
234983,
234984,
234992,
235001,
235067,
235094,
235146,
235148,
235184,
235238,
235282,
235291,
235441,
235482,
235547,
235594,
235633,
235635,
235637,
235644,
235670,
235672,
235718,
235772,
235867,
236081,
236087,
236088,
236089,
236093,
236094,
236095,
236101,
236102,
236103,
236104,
236105,
236260,
236268,
236271,
236332,
236534,
236579,
236581,
236760,
237225,
237335,
237557,
237695,
237701,
237718,
237878,
238249,
239027,
239029,
239035,
239067,
239333,
239348,
239802,
239840,
239845,
239849,
239851,
239854,
239858,
239862,
239867,
239873,
239890,
239895,
240408,
240491,
240589,
240613,
240616,
240618,
240620,
240715,
240723,
240757,
241031,
241038,
241052,
241053,
241071,
241074,
241079,
241085,
241127,
242096,
245643,
245897,
249021,
251017,
251425,
251427,
251429,
251431,
251433,
251435,
251437,
251439,
251441,
253016,
257081,
258895,
258937,
259119,
263805,
263880,
263890,
264843,
267131,
267285,
267393,
267439,
267506,
270941,
270942,
270945,
270946,
270950,
270951,
271061,
271064,
271066,
271152,
271154,
271156,
271158,
271160,
271162,
272161,
272162,
272163,
273160,
273165,
273188,
273206,
273208,
273211,
273213,
273400,
273410,
273426,
273576,
273580,
273639,
273966,
274029,
274037,
274423,
274953,
274967,
275088,
275115,
275286,
275290,
275627,
275645,
276270,
276273,
276285,
276287,
277642,
281347,
306967,
306994,
306999,
324712,
326852,
326861,
327538,
327970,
327972,
328811,
329057,
329180,
329357,
329899,
330950,
331361,
331374,
331467,
331626,
332139,
332220,
332589,
333823,
334426,
335667,
336019,
},
["Rugidos Guturais"] = {
204012,
},
["Bênção da Salvação"] = {
204013,
204015,
},
["King Mrgl Mrgl Intro Convo"] = {
204014,
204671,
},
["Ver Peixe"] = {
204016,
},
["King Mrgl Mrgl Outro Convo"] = {
204017,
204678,
},
["Bênção de Proteção Mágica"] = {
204018,
},
["Martelo Abençoado"] = {
204019,
204301,
229976,
250711,
250712,
250713,
250714,
264086,
264089,
290490,
332894,
332895,
343031,
343032,
343035,
343036,
343039,
343044,
362914,
362915,
397660,
397661,
397662,
397663,
397664,
397665,
420091,
420092,
},
["Julgamento do Cruzado"] = {
204023,
343113,
419876,
},
["Summon Test Vehicle"] = {
204026,
},
["Summon Moose"] = {
204027,
},
["Morrer de Fome"] = {
204029,
},
["Bomba Ocular"] = {
204032,
204039,
204118,
204121,
204123,
},
["Farmer Vehicle: Maintain"] = {
204033,
204047,
204049,
},
["Farmer Vehicle: Summon"] = {
204034,
204037,
},
["_JKL - push action set to player"] = {
204038,
},
["Chama Persistente"] = {
204050,
},
["Trigger Brandolf Comment"] = {
204055,
},
["Cintilação Fantasmagórica"] = {
204063,
204064,
1270630,
},
["Feixe Lunar"] = {
204066,
204069,
414613,
1270292,
},
["Potencialização do Espinho da Alma"] = {
204072,
},
["Protetor Íntegro"] = {
204074,
},
["Reward Chest FX"] = {
204076,
},
["Resistência Final"] = {
204077,
204079,
271411,
278804,
326329,
406984,
},
["Criomortis"] = {
204080,
204085,
233395,
},
["No Rastro"] = {
204081,
},
["Potencialização da Pedra da Alma"] = {
204091,
},
["Preso em Sombras"] = {
204093,
},
["Vultos de Taerar"] = {
204100,
204109,
204110,
},
["Galarthus and NB Ping"] = {
204102,
},
["Revés Abrasado"] = {
204114,
},
["Explosivos Fixados"] = {
204120,
},
["Tortura Sombria"] = {
204125,
},
["Evocar Chamariz"] = {
204126,
},
["Dungeon Tank Healing"] = {
204127,
},
["aedm2"] = {
204128,
},
["Espreitador da Tundra"] = {
204132,
279941,
279942,
},
["Conversation - Thoradin Torture"] = {
204134,
},
["Âmago Congelado"] = {
204135,
232520,
},
["Grub Spawn"] = {
204137,
},
["Escudo de Mana Potencializado"] = {
204138,
},
["Cavaleiro Templário"] = {
204139,
},
["Escudo dos Olhos"] = {
204140,
},
["Chamas Aprisionantes"] = {
204142,
204144,
},
["Desativar IA Personalizada"] = {
204145,
},
["Summon Reward Chest FX"] = {
204146,
},
["Sobrevento"] = {
204147,
204475,
204477,
214812,
223114,
226872,
385098,
385106,
},
["Winstonzinho"] = {
204148,
},
["Passo Acelerado"] = {
204149,
},
["Égide de Luz"] = {
204150,
204335,
215995,
216109,
227558,
237379,
237384,
241186,
243393,
243598,
244085,
248691,
248850,
353367,
358934,
},
["Summon Slifna"] = {
204152,
},
["Spotlight (Blue - World)"] = {
204158,
},
["Golpe Retumbante"] = {
204159,
204170,
},
["Assalto Gélido"] = {
204160,
204165,
204167,
204199,
305392,
426666,
427272,
},
["Ativar Chamariz"] = {
204162,
},
["Lobo de Guerra Prestigioso"] = {
204166,
},
["Energizar Valtrois"] = {
204176,
204178,
},
["Alimentar Valtrois"] = {
204182,
204184,
},
["Estado de Fome de Valtrois"] = {
204185,
},
["Provocação do Chamariz"] = {
204186,
},
["Protetor Selvagem"] = {
204190,
204205,
204358,
},
["Summon Trap Rune"] = {
204192,
},
["Expurgar o Mal"] = {
204197,
204213,
451738,
451740,
1250218,
1307439,
1307452,
1307453,
1307454,
1320475,
},
["Explosão de Escudo"] = {
204208,
},
["Desmantelar Balista"] = {
204214,
},
["Sombras Usurpadoras"] = {
204215,
251031,
307312,
307314,
307316,
307317,
307318,
307319,
391235,
449332,
449335,
449685,
453869,
453870,
472568,
},
["Pelas Costas!"] = {
204216,
},
["Marca dos Correventos"] = {
204219,
},
["Frenesi Raivoso"] = {
204222,
204223,
236153,
236665,
322930,
322931,
323640,
323641,
},
["Raiva de Sargeras"] = {
204225,
207417,
257869,
},
["Lâmina Sanguínea"] = {
204227,
241093,
260401,
458753,
460499,
460500,
},
["Cheiro de Naralax"] = {
204228,
},
["Ativar Porta"] = {
204229,
},
["Acampamento de Naralex"] = {
204230,
},
["Seguir o Cheiro"] = {
204231,
204233,
204234,
},
["Summon Rok'nash Eel"] = {
204232,
},
["Olho Tormentoso"] = {
204243,
234428,
240548,
},
["Summon Rok'nash Eel (Instant)"] = {
204244,
},
["Medo Tormentoso"] = {
204246,
},
["Águas Purificantes"] = {
204247,
204248,
333188,
},
["Event - Spawn Portals"] = {
204249,
},
["Cancel Following the Scent"] = {
204250,
},
["Sono Destroçado"] = {
204253,
},
["Eliminar Clones"] = {
204259,
345758,
},
["Força Rutilante"] = {
204263,
},
["Eye On the Prize: Taking Power 02"] = {
204265,
},
["Maestria em Vodu"] = {
204268,
},
["Águas Ondulantes"] = {
204269,
204281,
},
["World - Send General Trigger 1 To Self - 120s - 50% fail - Spawn"] = {
204272,
233476,
233477,
233478,
233479,
},
["Ânimo dos Clones"] = {
204274,
},
["Corte Arcano"] = {
204275,
205200,
},
["Projetor de Escudo"] = {
204278,
},
["Summon Portals"] = {
204279,
},
["Canhão de Tesla"] = {
204280,
230372,
},
["Armadilha Negra"] = {
204282,
},
["Estilhaço Partido"] = {
204284,
},
["LOS Blocker"] = {
204289,
204291,
209972,
209974,
},
["Fragmentos Cristalinos"] = {
204292,
204306,
204509,
209696,
209958,
},
["Serpent Queen Spawn Conversation"] = {
204299,
},
["Conversation - Tomb Intro"] = {
204318,
},
["Totem de Contragolpe"] = {
204331,
208990,
208997,
},
["Bolsada"] = {
204334,
},
["Mordida Furiosa"] = {
204339,
263840,
303183,
},
["Lanche de Har'kess"] = {
204340,
},
["Seta de Gelo (Míssil de Teste da Sarah)"] = {
204342,
},
["Conversation: Valtrois and Leylines (\"Feeding Shal'Aran\")"] = {
204346,
},
["Conversation: Quest Accept (\"Feeding Shal'Aran\")"] = {
204347,
},
["Impacto Rúnico"] = {
204351,
275980,
469131,
},
["Lobo do Trovão"] = {
204352,
204354,
},
["Cancelar Auras"] = {
204353,
292342,
292470,
300352,
305604,
347989,
387891,
430210,
},
["Objective Complete"] = {
204355,
},
["Cosmetic - Big Shadow Explosion"] = {
204356,
},
["Domando o Relâmpago"] = {
204357,
289874,
390397,
1257319,
},
["Cosmetic - Soulgorged"] = {
204360,
},
["Conversation - Tomb Corruption"] = {
204363,
},
["Conversation - Miniboss Emerges"] = {
204364,
},
["Líder do Clã"] = {
204365,
},
["Prisioneiros de Pedragris"] = {
204367,
204368,
207243,
207245,
},
["Assalto Mordepedra"] = {
204369,
204370,
},
["Chamado do Escorpídeo"] = {
204371,
204372,
210080,
210172,
},
["Corrente Arcana"] = {
204373,
204378,
204529,
204531,
211659,
214966,
214977,
470216,
},
["Recompensa Atapedras"] = {
204374,
204375,
},
["Cauda de Escorpídeo"] = {
204376,
209787,
209791,
441604,
441607,
},
["Fragmentos Ácidos"] = {
204381,
214651,
214652,
214654,
214657,
214718,
},
["Harmonização Elemental"] = {
204385,
1263288,
},
["Afinidade Aquática"] = {
204388,
},
["Gelo e Fogo"] = {
204389,
204391,
247526,
382886,
},
["Cosmetic - Miniboss Reveal"] = {
204394,
},
["Controlar Lava"] = {
204395,
236746,
},
["Summon Chen's Boat"] = {
204396,
},
["Terrafúria"] = {
204398,
204399,
},
["Mochila de Peste"] = {
204400,
342850,
},
["Teleporte: Hidromelaria de Aegira"] = {
204401,
},
["Tempestades Errantes"] = {
204403,
},
["Chen Segurando Saco"] = {
204404,
},
["Maquinações Vis: Vórtice de Alma"] = {
204405,
227056,
},
["Laço de Raio"] = {
204437,
305483,
305484,
305485,
371792,
},
["Aegira Talking Head 1"] = {
204438,
},
["Chen Talking Head 2"] = {
204439,
},
["Phased Movement"] = {
204441,
204442,
},
["Talho Relampejante"] = {
204443,
204444,
},
["Poça Sagrada"] = {
204445,
},
["Exoesqueleto Quitinoso"] = {
204448,
204975,
206947,
},
["Portal de Akazamzarak"] = {
204454,
},
["Lançar Retorno do Campeão"] = {
204458,
},
["Vulnerabilidade Exoesqueletal"] = {
204459,
},
["Podridão Volátil"] = {
204463,
204470,
204777,
},
["Disparar Gel Pestilento"] = {
204464,
},
["Safari Hat Test"] = {
204467,
},
["Espirrar Peste"] = {
204469,
204478,
},
["Escuridão Gelante"] = {
204472,
204479,
},
["Interromper Evocador"] = {
204474,
},
["Drenar Orbe"] = {
204487,
},
["Fúria dos Ventos Enevoada"] = {
204495,
204496,
204505,
},
["Escudo do Pesadelo"] = {
204511,
},
["Vontade de Azshara"] = {
204515,
},
["Exaustão da Alma"] = {
204517,
242037,
348434,
348978,
348983,
355376,
358164,
1300235,
1300516,
},
["Formação da Ordem dos Druidas"] = {
204538,
},
["Mirada Expurgadora"] = {
204539,
220640,
},
["Nature's Confluence 2"] = {
204541,
},
["Confluência da Natureza"] = {
204542,
},
["Atribuir Barra de Feitiço de Druida"] = {
204543,
},
["Seguidor: Mog'dorg, o Rugoso"] = {
204547,
},
["Seguidor: O Grande Akazamzarak"] = {
204570,
},
["Criar Runa de Armadilha"] = {
204575,
},
["Arpão de Naga"] = {
204579,
204580,
204586,
204587,
},
["Ativar Contramedida"] = {
204588,
},
["Tridente Naga Empalado"] = {
204589,
},
["Fragmentos Estalantes"] = {
204592,
204602,
204603,
204609,
204692,
217611,
},
["Machado Vraikal Empalado"] = {
204594,
},
["Conversation - Madness Conversation"] = {
204595,
},
["Ping Apothecary Curseheart"] = {
204600,
},
["Escudo de Hadggar"] = {
204601,
},
["Fel Prison Summon Trigger"] = {
204606,
},
["Origem da Garra da Morte"] = {
204610,
},
["Garra da Morte Sombria Falsa"] = {
204612,
204615,
204620,
},
["Fel Prison Instakill"] = {
204618,
},
["Aerialista"] = {
204624,
204626,
221171,
},
["Ping Captured Vrykul Aura"] = {
204634,
},
["Ping Captured Vrykul"] = {
204639,
},
["Baluarte Maior"] = {
204640,
},
["Embedded Artifact Visual on Corpse"] = {
204641,
},
["Terra em Choque"] = {
204647,
},
["Baluarte Menor"] = {
204648,
375995,
375996,
1239002,
},
["Imprudente"] = {
204653,
458580,
458592,
},
["Equilibrado"] = {
204654,
},
["Ceifa Sangrenta"] = {
204659,
204660,
},
["Adeus, Runa Totem"] = {
204662,
},
["Voo Runa Totem"] = {
204663,
},
["Remover Voo Runa Totem"] = {
204664,
},
["Naga Intro Convo"] = {
204679,
},
["Recuperação da Natureza"] = {
204680,
267277,
},
["Naga Outro Convo"] = {
204681,
},
["Sussurro Sombrio"] = {
204683,
},
["Iniciar Missão Cumprida"] = {
204687,
204826,
},
["Evocação da Pedra"] = {
204693,
},
["Enxame de Escorpídeos"] = {
204697,
204698,
},
["Summon Galarthus for Micro"] = {
204699,
},
["Summon NPC"] = {
204701,
209283,
291279,
294053,
299503,
299897,
300115,
334461,
},
["Gancho Enferrujado"] = {
204702,
},
["Bloco de Gelo 1.5"] = {
204704,
},
["Warrior Vehicle: Maintain"] = {
204705,
},
["Champion Vehicle: Teleport"] = {
204706,
},
["Vórtice Ciclônico"] = {
204713,
204851,
204854,
247049,
247051,
},
["Dwarf Female Carrying Sack"] = {
204716,
},
["Aéreo"] = {
204720,
},
["Ping do Boneco"] = {
204721,
},
["Quitina Volátil"] = {
204733,
210165,
},
["Flecha da Fênix"] = {
204734,
204850,
247048,
},
["Chuva de Fogovil"] = {
204736,
241985,
242026,
338409,
338410,
344546,
1215200,
1215201,
1216555,
1287454,
1294882,
1294884,
1294894,
1294895,
1294896,
},
["Quitina Tóxica"] = {
204742,
204744,
204748,
204751,
},
["Boss Reveal Scene: Arms Warrior"] = {
204743,
},
["Cancel/Complete Scene - Arms Warrior Boss Reveal"] = {
204746,
},
["Ride Vehicle (Cancel Shapeshift)"] = {
204749,
},
["Plantando o Estandarte Jandvik"] = {
204753,
204803,
204804,
204805,
204806,
204807,
205732,
},
["Allow Rot Cast"] = {
204755,
},
["Explosão Ardente"] = {
204757,
288221,
288393,
289469,
},
["Permanent Feign Death (NO Stun, Untrackable, Immune) var2"] = {
204758,
},
["Maldição de Eluna"] = {
204764,
},
["Tomando a Espada"] = {
204771,
206357,
206360,
},
["Cena de introdução de chegada voando a Voragem"] = {
204772,
},
["Afogar"] = {
204773,
1295664,
1295665,
204774,
303200,
1295666,
1295667,
1295668,
},
["Remove Self"] = {
204776,
},
["Viagem para a Voragem com Mylra"] = {
204780,
210079,
},
["Abandon Quest - Warrior Order Formation"] = {
204781,
205548,
},
["Abandon Quest - Prot Warrior"] = {
204782,
204783,
},
["Abandon Quest - Fury Warrior"] = {
204784,
204785,
},
["Abandon Quest - Shadow Priest"] = {
204786,
204787,
},
["Abandon Quest - Survival Hunter"] = {
204788,
204789,
},
["Maldição das Brumas"] = {
204795,
204802,
},
["Summon Test Burd DNT"] = {
204812,
},
["Warm Up Ulthalesh Scenario"] = {
204816,
},
["O Fim dos Dias Negros"] = {
204817,
},
["Cancelar Desvanecer Sombrio"] = {
204818,
},
["Ulthalesh"] = {
204819,
},
["Guiar Veículo de Gigante do Mar"] = {
204821,
},
["Lançamento Reverso de Guiar Veículo de Gigante do Mar"] = {
204823,
},
["Summon Sea Giant Vehicle"] = {
204824,
},
["Visgo Vil"] = {
204828,
204829,
204840,
209020,
209021,
209139,
236359,
},
["Summon Remulos"] = {
204836,
205654,
205709,
},
["AI Cast"] = {
204838,
216206,
216219,
216222,
216405,
221256,
223321,
223450,
224157,
224358,
234122,
236735,
236736,
236738,
245758,
245892,
248161,
249811,
251360,
259573,
277683,
281464,
286075,
291551,
292582,
292957,
298071,
310053,
311257,
311258,
311259,
315621,
315632,
317527,
319372,
329358,
334306,
341334,
},
["Voragem Giratória"] = {
204839,
205318,
},
["Coalescer Vileza"] = {
204845,
204846,
204847,
228665,
228666,
228667,
},
["Raízes Despertas"] = {
204852,
},
["Teleportar para a Curva do Rio"] = {
204855,
},
["Visgo Potencializado"] = {
204856,
},
["Portal de Risstyn"] = {
204857,
231030,
},
["Summon Risstyn's Portal"] = {
204858,
},
["Summon Risstyn"] = {
204860,
},
["Ping Risstyn - Exit Portal"] = {
204861,
},
["Rugido Materno"] = {
204866,
204869,
204907,
204908,
},
["Ativar Proteção Arcana"] = {
204867,
},
["Perímetro da Gatorujinha"] = {
204871,
211795,
},
["Medo da Gatorujinha"] = {
204872,
},
["Pele Congelada"] = {
204875,
},
["Summon Bileflinger"] = {
204882,
},
["Combinar Páginas"] = {
204888,
},
["Arcane Ward Visual"] = {
204889,
},
["Combinar Capítulos"] = {
204890,
},
["Cosmetic - Shadow Wall Flame"] = {
204891,
},
["Moedor de Ossos"] = {
204892,
204903,
},
["Veio Rico"] = {
204893,
204924,
204931,
},
["Transformar Insetos"] = {
204894,
220976,
},
["Talho na Alma"] = {
204895,
},
["Adaga Mortal Apocalíptica"] = {
204897,
},
["Champions: Summon Vehicle (Miner)"] = {
204900,
227017,
},
["Tacar Bile"] = {
204913,
},
["Castigador Divino"] = {
204914,
216762,
},
["Summon Fetid Deathstalker"] = {
204915,
},
["Sashj'tar Brainsucker Ping"] = {
204916,
},
["Mining Trap - Enormous Leystone Seam"] = {
204918,
},
["Alcance dos Vingadores"] = {
204920,
},
["Bênção do Serafim"] = {
204927,
205069,
210532,
213646,
225057,
225120,
248878,
290788,
290789,
},
["Peçonha da Naja"] = {
204928,
204937,
},
["Lei e Ordem"] = {
204934,
},
["Fúria Arcana"] = {
204935,
212004,
304180,
389686,
},
["Marca do Terror"] = {
204936,
},
["Summon Naralex"] = {
204938,
205869,
},
["Marca dos Amaldiçoados"] = {
204943,
204944,
},
["Ventos da Perdição"] = {
204945,
214284,
335902,
335903,
335904,
384352,
466772,
469270,
},
["Dreamgrove Aura"] = {
204949,
},
["Pó do Adormecimento"] = {
204952,
204953,
204955,
204958,
},
["Summon Shadow Beasts"] = {
204965,
204966,
},
["Mordida Farpada"] = {
204967,
},
["Farpas Hemorrágicas"] = {
204968,
},
["Tiro de Canhão do Gigante do Mar"] = {
204977,
},
["Impacto do Tiro de Canhão do Gigante do Mar"] = {
204978,
},
["Jurisdição"] = {
204979,
204980,
402971,
},
["Mining Trap - Massive Leystone Deposit"] = {
204981,
},
["Cosmetic - Oozeling"] = {
204985,
},
["Destrancando o depósito Sashj'tar"] = {
204992,
},
["Fartura"] = {
204993,
204994,
},
["Tempestade de Relâmpagos"] = {
205002,
266009,
266012,
266019,
266021,
266053,
266054,
266055,
},
["Pisada Quebra-mundo"] = {
205006,
205303,
},
["Mining Trap - Leystone Outcropping"] = {
205009,
},
["Morrer Por 3 Segundos"] = {
205012,
},
["Teleporte: Floresta do Crepúsculo"] = {
205013,
},
["Socar Parede"] = {
205017,
},
["Infested Corruptor Visuals"] = {
205018,
},
["_JKL - Multiple Resource Type"] = {
205019,
},
["Familiar Arcano"] = {
205022,
210126,
},
["Inverno Solitário"] = {
205024,
},
["Gelar Ossos"] = {
205027,
205766,
1308659,
},
["Toque Congelado"] = {
205030,
},
["Proteção de Gelo"] = {
205036,
1242228,
},
["Ventania Ártica"] = {
205038,
},
["Erosão"] = {
205039,
210134,
210154,
215702,
},
["Pedra do Portal de Dalaran"] = {
205040,
},
["Mente Infestada"] = {
205043,
225943,
},
["Cosmetic Empowering Aura"] = {
205052,
},
["Núcleo do Destruidor Pedra de Enxofre"] = {
205053,
206528,
206529,
206530,
206531,
206532,
206533,
206534,
206535,
206536,
206537,
206538,
206539,
206540,
206541,
},
["Estado de Luz"] = {
205056,
},
["Poder Oculto"] = {
205057,
216864,
},
["Mining Trap - Brimstone Destroyer Core"] = {
205060,
},
["Colar da Dominação"] = {
205061,
},
["Troca de Facção: Aliança"] = {
205062,
},
["Troca de Facção: Horda"] = {
205063,
},
["Torrente do Caos"] = {
205065,
214860,
263165,
289577,
304969,
305036,
307863,
307866,
317581,
317582,
317583,
1214665,
1214714,
1215010,
1215786,
1270344,
},
["Espalhar Infestação"] = {
205070,
},
["Descobrindo"] = {
205071,
205079,
205083,
205085,
205086,
205087,
205176,
205253,
205257,
205457,
216767,
},
["Remover Controle"] = {
205072,
},
["Summon Storm"] = {
205074,
},
["DW Weapon Equipped Passive"] = {
205075,
},
["2H Weapon Equipped Passive"] = {
205076,
},
["1H Weapon Equipped Passive"] = {
205077,
},
["Escudo da Ira"] = {
205082,
},
["Terror do Caos"] = {
205084,
},
["Fogo Fulgurante do Inferno"] = {
205088,
205089,
205258,
205259,
206881,
206882,
218624,
218625,
233160,
233161,
1246804,
1246805,
1297071,
1297074,
},
["Down to Azsuna: Unlearned Taxi Dalaran --> Azsuna - Alliance"] = {
205098,
},
["Viagem a Azsuna: Cena do Lado do Cliente - Título da Zona"] = {
205104,
},
["Tramalâmina"] = {
205106,
},
["Ataque Voraz"] = {
205107,
205108,
},
["Essência Drenada"] = {
205110,
444426,
1228086,
},
["Redemoinho Destrutivo"] = {
205115,
205116,
226386,
226389,
232208,
232211,
},
["Summon Books"] = {
205136,
},
["Summon Hunter Guide"] = {
205137,
},
["Armadilha de Herborismo - Flor-de-raposa Florescente"] = {
205139,
},
["Mão Pesada de Arcavon"] = {
205144,
},
["Fermentação Sinistra"] = {
205147,
243943,
},
["Entropia Reversa"] = {
205148,
266030,
},
["Force Equip"] = {
205152,
208779,
},
["Ruinelfo Ataca Construção"] = {
205153,
},
["Matriz de Imprinting de Meca-vínculo"] = {
205154,
209646,
},
["Green Slime Cosmetics"] = {
205156,
},
["Vigilante"] = {
205158,
205162,
214793,
225489,
254338,
346998,
},
["Brado Inspirador"] = {
205163,
212089,
},
["Feixe de Maltevil"] = {
205166,
},
["TEST Sea Giant Cannon Scatter Shot"] = {
205167,
},
["TEST Sea Giant Cannon Scatter Shot Controller"] = {
205168,
},
["Andar Personalizado dos Gorjalas"] = {
205174,
},
["Cacho de Flor-de-raposa"] = {
205177,
},
["Efígie Anímica"] = {
205178,
205247,
205260,
205277,
},
["Singularidade Fantasmática"] = {
205179,
205246,
205276,
},
["Evocar Clarão Sombrio"] = {
205180,
334183,
387278,
},
["Down to Azsuna: Teleport at End of Client-Side Scene"] = {
205182,
},
["Labareda Crepitante"] = {
205184,
372476,
372487,
372490,
429360,
1244310,
},
["Penalidade de Morte"] = {
205201,
},
["Down to Azsuna: Unlearned Taxi Dalaran --> Azsuna - Horde"] = {
205203,
},
["Down to Azsuna: Summon Khadgar in Raven Form"] = {
205204,
},
["Viagem a Azsuna: Cena do Lado do Cliente - Invasão Naga"] = {
205206,
},
["Frio Sepulcral"] = {
205209,
},
["Secret Door Channel - Staellis Left"] = {
205210,
},
["Secret Door Channel - Lady V Mid"] = {
205211,
},
["Secret Door Channel - Lord E Right"] = {
205212,
},
["Glóbulo Potencializado"] = {
205213,
},
["Empowered Globule Missile"] = {
205214,
},
["Empowered Globule Missile 02"] = {
205215,
},
["Empowered Globule Summon"] = {
205216,
},
["Cristal de Estase"] = {
205225,
205226,
205230,
205346,
},
["Quebrar Cristal"] = {
205227,
},
["Water Spout Spawn Aura"] = {
205229,
},
["Felhide Gargantuan Death"] = {
205241,
206588,
206590,
206591,
206592,
206593,
206594,
206595,
206596,
206597,
206598,
206599,
206600,
206601,
206602,
},
["Carga de Profundidade de Cequatrum"] = {
205244,
},
["TEST Sea Giant Charge"] = {
205249,
205262,
},
["Cancel Ritual Spell Bar"] = {
205263,
},
["Lançamento Inverso: Barril de Pólvora"] = {
205269,
},
["Boss 3 Defeated Convo"] = {
205271,
},
["Rastro de Cinzas"] = {
205273,
205290,
209122,
214083,
218001,
255937,
255941,
316993,
322723,
357856,
405345,
405350,
430476,
453868,
},
["Boss 4 Intro Convo"] = {
205275,
},
["Energize (Long, DNT)"] = {
205281,
},
["Energize (Short, DNT)"] = {
205282,
},
["Energize (+Energy, DNT)"] = {
205284,
},
["Armadilha de Esfolamento - Gargântua de Couro Vil"] = {
205285,
},
["Powder Keg Detonate"] = {
205286,
},
["Queda Segura do Verme"] = {
205288,
},
["Dádiva do Escorpídeo"] = {
205289,
},
["Haardgrim"] = {
205295,
},
["Alrik"] = {
205296,
},
["Chamas de Azzinoth"] = {
205312,
414977,
417468,
},
["Lança Vil"] = {
205313,
205315,
206966,
233810,
233821,
},
["Black Rook Hold Sun Test"] = {
205314,
},
["Golpe do Senhor dos Ventos"] = {
205320,
205414,
214854,
222029,
392983,
395519,
395521,
},
["Set Health (Random 15%-55%)"] = {
205322,
244971,
},
["Feitiço Malsucedido"] = {
205323,
},
["7.0 Artifacts - Druid"] = {
205324,
223830,
226769,
226780,
},
["Sylvanas Guardian Aura"] = {
205325,
},
["Brado Revigorante"] = {
205326,
205327,
},
["Melancolia"] = {
205329,
205866,
205868,
205870,
206758,
222873,
222876,
223197,
223200,
223201,
223205,
364031,
1266761,
},
["Ping Jale"] = {
205333,
},
["Voo para a Enseada do Naufrágio"] = {
205336,
},
["Visgo Resinoso"] = {
205338,
},
["Aguilhão de Lulinferno"] = {
205339,
},
["Escama do Guardião da Terra"] = {
205340,
208562,
208571,
},
["Chamas da Conflagração"] = {
205345,
},
["Phase Nixxer Tracking Flag"] = {
205349,
},
["Death Knight"] = {
205352,
},
["Double Jump"] = {
205354,
},
["Caçador de Demônios"] = {
205356,
212611,
217311,
462065,
},
["Paladin"] = {
205358,
},
["Disparo de Boleadeira"] = {
205365,
},
["Voar Alto para a Tenda Tirocerto"] = {
205366,
},
["Teleporte: Castelo Corvo Negro"] = {
205373,
426400,
},
["Teleporte: Bosque Corenegro"] = {
205374,
},
["Pilotando"] = {
205375,
},
["Teleporte: Olho de Azshara"] = {
205376,
},
["Teleporte: Salões da Bravura"] = {
205377,
213529,
228931,
232624,
},
["Teleporte: Covil de Neltharion"] = {
205379,
},
["Summon Guardian - Luron"] = {
205381,
},
["Despawn Luron"] = {
205382,
},
["Foice de Eluna"] = {
205387,
},
["Jarro Sashj'tar Flutuante"] = {
205388,
},
["Luron - Assign Kill Credit"] = {
205389,
},
["Teleporte: Catacumbas de Suramar"] = {
205390,
},
["Teleporte: Gorja das Almas"] = {
205392,
},
["Teleporte: Castelo Violeta"] = {
205394,
},
["Teleporte: Câmara das Guardiãs"] = {
205395,
},
["Clonar Gatinho"] = {
205396,
},
["Teleporte: Palácio de Suramar"] = {
205397,
},
["Fear"] = {
205398,
251419,
},
["Teleporte: Pesadelo Esmeralda"] = {
205399,
},
["Spearfishing Credit"] = {
205401,
},
["Luron - Summoned Aura"] = {
205402,
},
["Pescando com Lança"] = {
205405,
},
["Dádiva de Sheilun"] = {
205406,
214483,
214501,
214502,
399491,
399494,
399496,
399497,
399510,
},
["Grande Conjunção"] = {
205408,
},
["Warrior"] = {
205410,
},
["Instintos Desesperados"] = {
205411,
205478,
358528,
},
["Hunter Melee"] = {
205413,
},
["Smash Aura"] = {
205416,
},
["Em Construção"] = {
205419,
315336,
},
["Seta Plangente"] = {
205421,
205425,
230377,
278019,
347609,
348055,
348056,
348064,
354831,
355589,
355596,
355839,
357616,
357617,
357618,
392058,
392060,
392061,
398388,
459805,
459806,
459808,
},
["Globe of Azeroth Visual"] = {
205422,
},
["Comungando com Helya"] = {
205424,
209587,
},
["Warm Up Scythe Scenario"] = {
205426,
},
["Flag Treasure Quests"] = {
205427,
},
["Bitestone Enclave Crystal - Assign Kill Credit"] = {
205428,
},
["Signo: Caranguejo"] = {
205429,
},
["Stonedark Grotto Crystal - Assign Kill Credit"] = {
205430,
},
["Rockcrawler Chasm Crystal - Assign Kill Credit"] = {
205431,
},
["Greystone Enclave Crystal - Assign Kill Credit"] = {
205432,
},
["Mucksnout Den Crystal - Assign Kill Credit"] = {
205433,
},
["Carve"] = {
205435,
},
["Raptor Strike"] = {
205436,
},
["Laceration"] = {
205437,
},
["Marked Shot"] = {
205441,
250121,
250133,
},
["Hunter Ranged"] = {
205442,
},
["Armíferas da Bravura"] = {
205443,
208578,
},
["Signo: Lobo"] = {
205445,
},
["Conversation - Kathra Fight"] = {
205450,
205451,
205452,
205453,
205454,
205455,
205456,
},
["Despawn Kitten Ping"] = {
205463,
},
["Pesca com Patins Turbinados"] = {
205466,
222262,
},
["Sincelos"] = {
205473,
1246832,
},
["Id"] = {
205477,
205535,
},
["Nathanos Talking Head: Step 2"] = {
205479,
},
["Nathanos Talking Head: Step 3"] = {
205480,
},
["Nathanos Talking Head: Step 4 Part 1"] = {
205481,
},
["Nathanos Talking Head: Step 5 Part 1"] = {
205482,
},
["Nathanos Talking Head: Step 5 Part 2"] = {
205483,
},
["Estouro Estelar"] = {
205486,
356433,
356468,
356474,
356517,
356527,
356536,
358124,
358134,
405389,
406430,
421072,
1254384,
},
["Ver Ira do Cadáver de Dargrul"] = {
205489,
},
["Play Hub Intro Finale Scene"] = {
205490,
},
["Owlcat King Escort Dummy 1"] = {
205494,
},
["Owlcat King Escort Dummy 2"] = {
205496,
},
["Owlcat King Escort Dummy 3"] = {
205498,
},
["Missões de Reaprender Esfolamento"] = {
205500,
},
["Missões de Reaprender Herborismo"] = {
205501,
},
["Missões de Reaprender Alquimia"] = {
205502,
},
["Missões de Reaprender Ferraria"] = {
205503,
},
["Missões de Reaprender Encantamento"] = {
205504,
},
["Missões de Reaprender Engenharia"] = {
205505,
},
["Owlcat King Escort Dummy 4"] = {
205506,
},
["Missões de Reaprender Escrivania"] = {
205507,
},
["Missões de Reaprender Joalheria"] = {
205508,
},
["Missões de Reaprender Couraria"] = {
205509,
},
["Missões de Reaprender Alfaiataria"] = {
205510,
},
["Owlcat King Escort Dummy 5"] = {
205511,
},
["Preparado Cauterizante"] = {
205516,
},
["Nathanos Talking Head: Step 4 Part 2"] = {
205519,
},
["Curativo de Batalha"] = {
205522,
236262,
1271926,
},
["1H Weapon Equipped Passive - Dagger"] = {
205524,
},
["Relâmpago em Nevoeiro"] = {
205534,
},
["Summon Imp"] = {
205537,
205791,
205792,
205795,
205796,
211761,
211767,
212785,
},
["Potencialização do Pilar de Voragem"] = {
205538,
},
["Abandon Quest - Marks"] = {
205540,
},
["Grandes Chefes - Limpar"] = {
205542,
},
["Aura Fantasmática"] = {
205543,
205544,
329441,
},
["Fúria de Odyn"] = {
205545,
205546,
205547,
214871,
227625,
228902,
385059,
385060,
385062,
1223155,
1223156,
},
["Summon Wyrmy Tunkins"] = {
205550,
},
["Ejeção de Coroa"] = {
205554,
205556,
206464,
208276,
1237287,
1237345,
1237352,
1238176,
},
["Lorna Talking Head 01"] = {
205555,
},
["Lorna Talking Head 02"] = {
205557,
},
["Lorna Talking Head 03"] = {
205558,
},
["Lorna Talking Head 04"] = {
205559,
},
["Lorna Talking Head 05"] = {
205560,
},
["Lorna Talking Head 07"] = {
205561,
},
["Cosmetic - Shoot Bow"] = {
205562,
433191,
433542,
1241421,
1241423,
1241935,
1250395,
1254963,
1277984,
1303838,
},
["Coronal Ejection Visual"] = {
205563,
},
["Lorna Talking Head 06"] = {
205564,
},
["Rogers Talking Head 01"] = {
205565,
},
["Rogers Talking Head 02"] = {
205566,
},
["Rogers Talking Head 03"] = {
205568,
},
["Rogers Talking Head 04"] = {
205569,
},
["Lorna Talking Head 08"] = {
205570,
},
["Lorna Talking Head 09"] = {
205571,
},
["Kill Credit: Return to Dalaran"] = {
205575,
},
["The Dead and the Damned - Abandon"] = {
205576,
205577,
},
["Olhem para mim"] = {
205578,
},
["Exibido"] = {
205579,
426423,
426479,
449231,
},
["Parem de me olhar"] = {
205583,
},
["Remover Bônus de Aspirante"] = {
205586,
},
["Chamado de Pesadelos"] = {
205588,
223117,
223120,
},
["Garranha"] = {
205589,
208601,
208602,
},
["Caster Revamp - Precast Animation Test - Shaman"] = {
205590,
},
["Efeito de Potencialização de Pilar de Voragem"] = {
205591,
},
["Eco das Valkiras"] = {
205592,
205593,
},
["PH - No Charge CD During Battle Cry/Berserker Rage"] = {
205597,
205620,
},
["Desperte o Demônio Interior"] = {
205598,
207128,
},
["Lançar Carga de Profundidade"] = {
205600,
},
["Salto Impetuoso"] = {
205601,
},
["Caos Impetuoso"] = {
205602,
207532,
211495,
},
["Reverter Magia"] = {
205604,
},
["Melhorado"] = {
205607,
},
["Spawn Aura - Wyrmy Tunkins"] = {
205608,
},
["Miasma"] = {
205611,
212238,
272540,
341357,
341457,
358624,
358633,
358634,
377582,
1276325,
1276326,
1276327,
1276329,
1276330,
1276676,
1290231,
1290232,
},
["Enegrecido"] = {
205612,
},
["Apply Aura"] = {
205613,
205657,
205663,
205664,
205665,
205666,
205728,
},
["Summon Sea Turtle Vehicle"] = {
205615,
},
["Guiar Veículo de Tartaruga Marinha"] = {
205617,
},
["Lançamento Reverso de Guiar Veículo de Tartaruga Marinha"] = {
205618,
},
["TEST Throw Depth Charge"] = {
205622,
},
["Purificado pelas Chamas"] = {
205625,
208770,
},
["Caçada Eterna"] = {
205626,
208769,
},
["Aguilhões Serrilhados"] = {
205627,
208790,
208796,
212881,
},
["Atropelo Demoníaco"] = {
205629,
208645,
213491,
280744,
},
["Agarrão de Illidan"] = {
205630,
208175,
208618,
208813,
1233409,
1233417,
1233418,
1233579,
1233589,
},
["TEST Impact Depth Charge"] = {
205634,
},
["Sinalizador Assassino"] = {
205635,
},
["Cutilada Almavil"] = {
205646,
205811,
236543,
239352,
},
["Ejeção Vil"] = {
205649,
},
["Test Banner"] = {
205651,
},
["Passagem do Tempo"] = {
205653,
206819,
206828,
208640,
},
["Braceletes do Tormento Gélido de Toravon"] = {
205658,
205659,
},
["Fragmento Sombrigélido"] = {
205660,
208414,
341852,
},
["Ímpeto Selvagem"] = {
205673,
331316,
331319,
331320,
},
["Anomalia Cronomática"] = {
205674,
},
["Pirogênese de Alythessa"] = {
205675,
205678,
},
["Cacho de Aethril"] = {
205685,
},
["Cacho de Folha-de-Sonho"] = {
205686,
},
["Cacho de Fjarnskaggl"] = {
205687,
},
["Cacho de Rosa-da-luz-estelar"] = {
205688,
},
["Fera Atroz: Basilisco"] = {
205691,
209967,
1218223,
},
["Fera Atroz: Gorila"] = {
205694,
208548,
},
["Armadilha de Herborismo - Aethril Florescente"] = {
205695,
},
["Aviso de Carregar Pilar e Caminho da Destruição"] = {
205696,
},
["Relicário das Almas"] = {
205702,
},
["Colocar Lâmpada"] = {
205703,
},
["Alma do Fogo"] = {
205704,
337547,
391144,
},
["Sombras Assombradas"] = {
205706,
},
["Orbe Temporal"] = {
205707,
212874,
213000,
213001,
216030,
216032,
216033,
376329,
},
["Armadilha de Herborismo - Folha-de-sonho Florescente"] = {
205712,
},
["Armadilha de Herborismo - Fjarnskaggl Florescente"] = {
205713,
},
["Armadilha de Herborismo - Rosa-da-luz-estelar Florescente"] = {
205714,
},
["Abandon: To The Dreamgrove"] = {
205717,
205722,
},
["Angus Tempestacerva"] = {
205719,
},
["Ritual Intermitente"] = {
205721,
214811,
},
["Sede Rubra"] = {
205723,
},
["Summon Fake Artifact"] = {
205724,
},
["PH - Can Attack During Aspect of the Turtle"] = {
205730,
},
["Spawn Inconceivable"] = {
205739,
},
["Erupção Espreitadora"] = {
205741,
208237,
208322,
},
["Égide de Morgalash"] = {
205742,
205776,
},
["Pulo do Alto do Guerreiro - Pulo Final"] = {
205744,
},
["\"Sêo Puguim\""] = {
205751,
},
["Vínculo de Poder de Letendris"] = {
205753,
205756,
},
["Arcane Barrier Post Visual"] = {
205764,
},
["Aspect of the Turtle - Pacify Aura"] = {
205769,
},
["Fixação Tormentosa"] = {
205770,
205771,
},
["Summon Wyrmtongue"] = {
205772,
205819,
205823,
205824,
205825,
},
["Molde Frio"] = {
205778,
},
["Derreter Barra de Metal"] = {
205779,
},
["Detonação Tormentosa"] = {
205780,
205782,
205794,
},
["Criar Barra de Metal"] = {
205781,
},
["Aperfeiçoamento"] = {
205786,
223052,
},
["Elemental"] = {
205787,
223054,
},
["Nota de Kel'danath 09-10"] = {
205789,
},
["Player Choice - Clear"] = {
205793,
227834,
},
["Capuz do Desdém Eterno"] = {
205797,
},
["Barra Energética Ultradensa"] = {
205798,
},
["Opressor"] = {
205800,
},
["Mining Trap - Felslate Outcropping"] = {
205802,
},
["Mining Trap - Enormous Felslate Seam"] = {
205804,
},
["Mining Trap - Massive Felslate Deposit"] = {
205805,
},
["Larry Test Polymorph Keeper"] = {
205808,
},
["Carregando Carga de Elemêntio"] = {
205810,
},
["Pular do Alto até Alta Montanha"] = {
205813,
205814,
},
["Tracking Quest - Highmountain Teleport"] = {
205815,
},
["Coxotes de Osso de Ossorrange"] = {
205816,
216140,
},
["Summon Felstalker"] = {
205820,
205821,
205822,
},
["Escudo de Flamavil"] = {
205826,
205827,
214716,
214717,
217805,
217806,
240376,
240377,
1270411,
1270412,
},
["Sylvanas Attack Conversation - Intro 01"] = {
205831,
},
["Sylvanas Attack Conversation - Outro 01"] = {
205832,
},
["Greymane Attack Conversation - Intro 01"] = {
205833,
},
["Greymane Attack Conversation - Outro 01"] = {
205834,
},
["Domar Fera (Mecânico) Visual"] = {
205835,
},
["Consertar Balista"] = {
205836,
},
["Balista Consertada"] = {
205837,
},
["Balista Danificada"] = {
205839,
},
["Cumprimentar o Corcunda"] = {
205840,
},
["Ballista Spawn Effect"] = {
205841,
205845,
},
["O Sonho"] = {
205843,
206000,
206001,
206243,
},
["Lançar - Plantar Explosivos"] = {
205846,
},
["Lançar Nau de Batalha"] = {
205847,
205966,
},
["Diálogo de introdução"] = {
205859,
227831,
227835,
},
["Alliance Battleship"] = {
205860,
},
["Diálogo de encerramento"] = {
205861,
},
["TEST Ride Ballista"] = {
205864,
},
["TEST Ballista Vehicle Missile"] = {
205867,
},
["Summon Black Rook Hold Keys"] = {
205873,
},
["Slam - Right Hand Aura"] = {
205879,
},
["Slam - Left Hand Aura"] = {
205882,
},
["TEST Flight Aura"] = {
205883,
},
["Descarregado"] = {
205886,
},
["TEST Missile"] = {
205887,
},
["TEST Missile IMPACT"] = {
205889,
},
["Erupção Pestilenta"] = {
205902,
205903,
205931,
},
["A Todo Pano"] = {
205909,
},
["Bongesk Baixo"] = {
205911,
},
["Bongesk Médio"] = {
205914,
},
["Bongesk Alto"] = {
205915,
},
["Lançar Evocações de Artefato"] = {
205920,
},
["Canhões a Estibordo"] = {
205921,
},
["Traje de Hardrogg"] = {
205925,
},
["Bem Buffado"] = {
205929,
},
["Imunidade da Legião"] = {
205940,
},
["Marca do Arquidruida"] = {
205944,
},
["Exoesqueleto Imbuído"] = {
205947,
},
["Ieié Alto"] = {
205949,
},
["Ieié Médio"] = {
205950,
},
["Ieié Baixo"] = {
205951,
},
["Canhão do Ligeirinho"] = {
205959,
206163,
},
["Ar Quente"] = {
205960,
},
["Canhões Laterais"] = {
205961,
},
["Liberar Gás"] = {
205962,
},
["Engenhoca Baixa"] = {
205973,
},
["Engenhoca Média"] = {
205974,
},
["Engenhoca Alta"] = {
205975,
},
["Horde Battleship"] = {
205977,
},
["Vender"] = {
205997,
},
["Aparência do Jogador no Sonho"] = {
206002,
},
["Simulacro do Sonho"] = {
206005,
1241669,
1242507,
},
["Traje de Bongesk"] = {
206007,
},
["Indespertar"] = {
206008,
},
["Traje de Ieieiésk"] = {
206009,
},
["Traje de Tchuresk"] = {
206010,
},
["Cancel/Complete Scene - Druid Cheers"] = {
206018,
},
["No Navio"] = {
206024,
},
["Hackathon Racing Prototype (Sarah)"] = {
206025,
},
["Summon Tinkerbell"] = {
206026,
},
["Honrar a Memória do Brilhoso"] = {
206028,
},
["Toque de Mão"] = {
206029,
},
["Navio Destruído"] = {
206048,
250851,
},
["Cravada de Arco"] = {
206051,
},
["Perfuração com Flecha"] = {
206061,
},
["Conjunto do Pesadelo"] = {
206068,
},
["Meneio"] = {
206075,
250706,
317986,
},
["Sail"] = {
206077,
206084,
},
["Larry Test Polymorph Nymph"] = {
206098,
},
["Despertar para o Pesadelo"] = {
206101,
206103,
206109,
},
["Possessão de Jeremy"] = {
206124,
},
["Poder do Desafiante"] = {
206150,
},
["Fardo do Desafiante"] = {
206151,
},
["Entregar Pedra Maciça"] = {
206157,
},
["Entregar a Pedra Maciça"] = {
206158,
},
["Marca da Traição"] = {
206181,
206188,
206191,
206196,
206270,
},
["Levantando"] = {
206183,
258992,
},
["Teleporte para o Escritório do Chefe do Correio"] = {
206185,
260816,
260819,
},
["Desarmando"] = {
206190,
253607,
271434,
272937,
278927,
285763,
369524,
374590,
1248851,
1255147,
},
["TURTLE 02 Bomb Create Bomb Creature"] = {
206199,
},
["Detonar Barril de Pólvora"] = {
206202,
},
["TURTLE 06 Bomb Time Cast at Bunny"] = {
206203,
},
["Fogo do Inferno Líquido"] = {
206204,
206219,
206554,
206555,
206561,
206611,
206616,
206621,
206622,
206624,
243503,
243527,
280263,
280264,
280265,
},
["Powder Keg Self Explode"] = {
206205,
},
["Powder Keg Visual Aura"] = {
206208,
},
["Remove Powder Keg Aura"] = {
206217,
},
["Fogo Líquido do Inferno Potencializado"] = {
206220,
206581,
206586,
209191,
},
["Vínculos Vis Potencializados"] = {
206221,
206366,
206367,
206370,
206384,
209029,
209086,
},
["Vínculos Vis"] = {
206222,
206223,
206330,
206339,
206340,
206354,
206373,
206383,
206392,
206401,
206850,
209011,
211961,
211962,
353753,
353788,
353807,
353813,
354088,
},
["Entidade da Nascente da Noite"] = {
206225,
206255,
},
["Olho de Gul'dan"] = {
206226,
207718,
209270,
209277,
209324,
209454,
209463,
209518,
211133,
272131,
272142,
340761,
340762,
340764,
342535,
342536,
342537,
1250197,
1250208,
1250265,
1276700,
},
["Redoma de Tempo Congelado"] = {
206228,
208917,
211832,
},
["Parte-almas"] = {
206232,
206986,
208229,
208830,
211109,
220957,
221064,
221065,
},
["Retornar para a Tartaruga Marinha"] = {
206240,
},
["Hipnofobia"] = {
206242,
},
["Lançar Evocações de Baú"] = {
206244,
},
["Caixa-de-céu da Peste"] = {
206253,
},
["Encontro Vincula Aura (Sala Intacta)"] = {
206261,
},
["Burning Pitch"] = {
206280,
},
["Arquidruida"] = {
206300,
},
["Toogus Spawn Aura"] = {
206301,
},
["Toogus Vehicle Spawn Aura"] = {
206302,
},
["Azzinoth Manifesto"] = {
206305,
221148,
221149,
221151,
226932,
227264,
227277,
227281,
},
["Summon Bound Elemental"] = {
206306,
},
["Meteoro da Corrupção"] = {
206308,
206341,
206369,
207849,
224508,
},
["Noite Ilusória"] = {
206311,
206365,
206385,
206391,
465212,
466073,
467378,
},
["Vantagem Desleal"] = {
206317,
209417,
},
["Desolação Corrompedora"] = {
206323,
206362,
207834,
207983,
207984,
},
["Chamado das Selvas"] = {
206332,
336742,
359844,
361582,
361641,
361709,
361712,
362753,
362754,
},
["Corrente de Thrayn"] = {
206338,
281573,
},
["Estouro Vil"] = {
206351,
206352,
206388,
206620,
206627,
226717,
239573,
242733,
1216839,
1253497,
1311579,
},
["Marca de Malfurion"] = {
206353,
},
["Nova de Energia"] = {
206358,
},
["Summon Artifact Fragments"] = {
206359,
},
["Portal Spawn"] = {
206368,
},
["Trago de Peste Borbulhante"] = {
206372,
},
["Cosmetic - Spawn Legion Structure"] = {
206375,
},
["Projétil do Fragmento de Artefato"] = {
206379,
},
["Manopla da Fé de Tyr"] = {
206380,
},
["Trigger Artifact Explosion"] = {
206381,
},
["Roubar Luz"] = {
206387,
216944,
},
["PH - Healing Touch/Regrowth Reduce Swiftmend CD"] = {
206389,
},
["Estado de Renascimento de Zakajz"] = {
206390,
},
["Conversation - Boss Fight Start Conversation"] = {
206394,
},
["Criar Globo"] = {
206395,
},
["Iscabum"] = {
206396,
226650,
},
["Jornada de Zann'esu"] = {
206397,
226852,
},
["Flamavil"] = {
206398,
206399,
208384,
208893,
208904,
233003,
241994,
242013,
252014,
253612,
},
["Summon Guardian - Brann Bronzebeard"] = {
206404,
},
["Maintained Summon Guardian - Brann Bronzebeard"] = {
206405,
},
["Kill Credit: The Skyhorn"] = {
206410,
},
["Atirador Perito - Orestes capturado"] = {
206411,
},
["Canto da Senhora das Marés"] = {
206413,
},
["Location Kill Criteria"] = {
206414,
},
["Death Aura: Test Location"] = {
206415,
},
["Primeira Gota"] = {
206416,
462151,
},
["Bomba de Pesca"] = {
206417,
206419,
206421,
206422,
206423,
206425,
242043,
242046,
242048,
242052,
242054,
},
["Cancel Criteria Spell"] = {
206418,
},
["Conversation - Boss Fight Final Phase Conversation"] = {
206426,
},
["Jandvik's Last Hope Update Aura"] = {
206428,
},
["Senhora da Guerra"] = {
206429,
206436,
206439,
209577,
214870,
262161,
404529,
405698,
1223103,
1223108,
1223110,
},
["Explosão de Frio"] = {
206431,
206432,
228365,
228366,
},
["Shadowy Ghost Cosmetic Spawn Spell Green"] = {
206435,
},
["Abandon Quest - Arms Warrior"] = {
206441,
206445,
},
["Greetings Aura"] = {
206443,
206449,
206450,
},
["Lágrimas"] = {
206447,
},
["Executar Barra de Feitiço do Deus Antigo"] = {
206448,
},
["Dark Secrets - Brann Instruction 01"] = {
206451,
},
["Dark Secrets - Brann Instruction 02"] = {
206452,
},
["Dark Secrets - Brann Instruction 03"] = {
206453,
},
["Boost 2.0 - Wait For Player - Cover"] = {
206454,
},
["Executar!"] = {
206455,
206456,
},
["Boost 2.0 - Wait For Player"] = {
206457,
},
["Alma Talhada"] = {
206458,
206822,
227042,
},
["Summon Hess Highmountain"] = {
206461,
},
["Essência da Noite"] = {
206462,
206466,
465251,
465278,
},
["Golpes Terranos"] = {
206463,
207727,
},
["Dark Secrets - Kill Credit A"] = {
206465,
},
["Zakajz Drenado"] = {
206467,
},
["Kill Credit: Test Location"] = {
206468,
},
["Remover Quebra-vontades Contorcido"] = {
206469,
},
["Nome do Talento"] = {
206471,
},
["Enxame do Perscrutador"] = {
206474,
213238,
465204,
465205,
466147,
},
["Cutilada do Caos"] = {
206475,
209573,
209700,
236237,
1262335,
1280928,
},
["Exergia"] = {
206476,
208628,
},
["Apetite Demoníaco"] = {
206478,
210041,
},
["Peste da Carniça"] = {
206480,
212997,
223021,
465201,
465202,
},
["Vazamento Arcano"] = {
206482,
206484,
206487,
206488,
208875,
214182,
1238002,
},
["Despawn Legion Objects"] = {
206493,
206619,
},
["Frasco de Gás Anestésico"] = {
206494,
},
["Death Aura: Crossroads Portal #1"] = {
206495,
},
["Kill Credit: Crossroads Portal #1"] = {
206496,
},
["Barreira Ressonante"] = {
206497,
210296,
210336,
},
["Chamas de Sargeras"] = {
206499,
206503,
212686,
221603,
221605,
221606,
221783,
221784,
221785,
228190,
238074,
},
["Efluxo Vil"] = {
206513,
206514,
206515,
206525,
216952,
216953,
243505,
243506,
280248,
418122,
},
["Despawn Creep"] = {
206542,
212833,
},
["O Sonho Esmeralda"] = {
206556,
206812,
},
["O Maníaco"] = {
206557,
},
["O Zelador"] = {
206559,
208095,
208098,
},
["O Faxineiro"] = {
206560,
},
["Olhar Gélido"] = {
206565,
206569,
213126,
223411,
263626,
},
["Luz Roubada"] = {
206567,
},
["Quest Credit: Derelict Powder Keg"] = {
206568,
},
["Faxineiro"] = {
206570,
1218466,
},
["Investida do Dragão"] = {
206572,
206579,
1217487,
},
["Rasgo Ressonante"] = {
206574,
206580,
207261,
219617,
257703,
},
["Impacto do Cometa"] = {
206577,
206628,
},
["Acelerar a Passagem do Tempo"] = {
206578,
},
["Desacelerar a Passagem do Tempo"] = {
206587,
},
["Consertando Carroça..."] = {
206605,
209013,
},
["Clear Tracking Quest: Where's Our Wine?"] = {
206606,
},
["Partículas Cronométricas"] = {
206607,
},
["Liberação do Tempo"] = {
206608,
206609,
206610,
219964,
219965,
219966,
},
["Estouro Temporal"] = {
206612,
206613,
206614,
214049,
214050,
219982,
219984,
376679,
384652,
431695,
431698,
},
["Raízes do Pesadelo"] = {
206625,
218397,
},
["Kill Credit- Wagon Bunny"] = {
206626,
},
["Kill Credit- Barrel Bunny"] = {
206630,
},
["Coletando Grãos..."] = {
206631,
209039,
},
["Arrumando Caixote..."] = {
206632,
209040,
},
["Kill Credit- Crate Bunny"] = {
206633,
},
["Corrigindo Banco..."] = {
206634,
209038,
},
["Kill Credit- Bench Bunny"] = {
206635,
},
["Ruptura de Mana"] = {
206645,
206711,
206748,
206749,
},
["Olho de Leóteras"] = {
206649,
206650,
},
["Alma Obscurecida"] = {
206651,
222207,
222209,
222222,
440042,
441572,
},
["Mácula Obscurecida"] = {
206652,
442498,
},
["Lâminas de Pesadelo"] = {
206653,
206654,
206655,
206656,
209000,
209001,
209118,
211579,
211802,
341552,
341553,
341554,
341560,
341562,
342312,
342486,
342488,
},
["Bazar Mordepedra"] = {
206659,
206660,
},
["Experiência Eliminada"] = {
206662,
306600,
306715,
348443,
},
["Power Overwhelming"] = {
206664,
},
["Reforços de Fronteira"] = {
206666,
206667,
},
["Despawn Kitten Ping 2"] = {
206669,
},
["Flag Tracking Quest: Where's Our Wine?"] = {
206670,
},
["Comer Rochas"] = {
206671,
},
["Estilhaçar Essência"] = {
206675,
212519,
332239,
332250,
332255,
445466,
1235731,
},
["Estigma Calcinante"] = {
206677,
206678,
206679,
211633,
213145,
213148,
213152,
213157,
213166,
213179,
213181,
213182,
213227,
213566,
214341,
1235582,
},
["Purificação da Natureza"] = {
206681,
},
["Ressonância da Nascente da Noite"] = {
206682,
211452,
},
["Acréscimo Temporal"] = {
206683,
},
["Decréscimo Temporal"] = {
206684,
},
["Cuspe de Cobra"] = {
206685,
264059,
},
["Boost 2.0 [Rogue|Sub] - Event - On Eviscerate With 5 Combo Points"] = {
206686,
},
["Summon Haste Add"] = {
206697,
206699,
},
["Summon Slow Add"] = {
206698,
206700,
},
["Nevoeiro Asfixiante"] = {
206702,
272004,
272005,
272006,
412331,
},
["Boss Flames"] = {
206705,
},
["Raios Flamejantes"] = {
206710,
},
["Veículo do Chifre Celeste: Manter"] = {
206714,
},
["Veículo do Caçador de Sobrevivência: Manter"] = {
206715,
},
["Veículo do Xamã: Manter"] = {
206716,
},
["Summon Random Vehicle"] = {
206718,
},
["Teleporte da Guerra dos Antigos (Alta Montanha)"] = {
206720,
234251,
234252,
234253,
},
["Veículo do Minerador: Manter"] = {
206721,
},
["Cerco de Crawliac"] = {
206724,
206726,
},
["Player Cast Scene Summon"] = {
206734,
208443,
},
["Chamas Sagradas"] = {
206735,
207036,
406545,
},
["Obelisco Vil"] = {
206737,
206841,
206875,
210273,
229945,
229946,
229947,
229948,
229951,
229952,
229953,
229990,
353601,
353602,
353646,
},
["Colheita Negra"] = {
206744,
208806,
221807,
227757,
},
["Chamas Invasoras"] = {
206750,
206753,
224249,
},
["Zap2"] = {
206754,
},
["Random Vehicle Pre (Zone Aura)"] = {
206759,
211272,
},
["Garras da Sombra"] = {
206760,
263656,
263658,
306965,
},
["Renovação de Purificação"] = {
206761,
},
["Destruindo Fetiche"] = {
206766,
},
["Pesadelo Coagulado"] = {
206767,
},
["Corrupção Gosmenta"] = {
206774,
206846,
},
["Arrancar Essência"] = {
206775,
278501,
279449,
279450,
},
["Caos do Pesadelo"] = {
206776,
206777,
206778,
},
["Mortalha Sombria"] = {
206779,
208880,
426736,
1233735,
},
["Cancel Ride Azuregale Paddlefoot"] = {
206781,
},
["Presença Corrompedora"] = {
206782,
207581,
207607,
267508,
271198,
273295,
},
["Fatia Tóxica"] = {
206788,
206789,
206792,
206796,
206798,
},
["Brytag Quests Complete"] = {
206790,
},
["Nova"] = {
206794,
242396,
1232136,
1232145,
1272755,
},
["Arena Bounds"] = {
206797,
},
["Libertação de Brytag"] = {
206800,
},
["Raios Etéreos"] = {
206814,
},
["Furor de Limpeza"] = {
206820,
206821,
206824,
206834,
},
["Lento."] = {
206826,
212600,
},
["Bomba Alquímica"] = {
206831,
206832,
206833,
},
["Banquete Suculento"] = {
206835,
206838,
207502,
207503,
207505,
},
["Olhar de Vethriz"] = {
206840,
207627,
208533,
213910,
217770,
217771,
228286,
},
["Send Event - Orestes Death RP"] = {
206842,
},
["Lâmina Maculada de Caos"] = {
206845,
},
["Ferida Parasítica"] = {
206847,
212294,
227035,
227036,
227037,
},
["Saquear G'Hanir Corrompido"] = {
206858,
206859,
},
["Ursol aparece"] = {
206862,
},
["Despertar do Guardião"] = {
206863,
},
["Toxina Mental"] = {
206869,
206870,
206871,
},
["Desvanecer para a Realidade"] = {
206872,
},
["Corrupção: Realidade Imperscrutável"] = {
206876,
206878,
206879,
207160,
225900,
},
["Sapatos de Neve Muito Leves de Ullr"] = {
206889,
},
["Água Profanada"] = {
206890,
},
["Efêmero"] = {
206895,
326823,
},
["Alma Rasgada"] = {
206896,
319416,
351281,
},
["Summon Navarrogg"] = {
206897,
206898,
},
["Regeneração Entrópica"] = {
206899,
},
["Brinde de Petrícor"] = {
206902,
},
["Libertar a Fera"] = {
206910,
},
["Barragem Inconstante"] = {
206912,
208839,
209279,
},
["Summon Image of Kalec"] = {
206916,
},
["PH - Serendipity Has Chance To Fully Reset CD"] = {
206924,
},
["TEST - Color Grading Aura"] = {
206926,
},
["Sorvessangue"] = {
206931,
291338,
314980,
458687,
},
["Armadura Arcana"] = {
206932,
206952,
221510,
},
["Represália Sangrenta"] = {
206935,
},
["Ejeção Gélida"] = {
206936,
},
["Fissuras do Caos"] = {
206941,
206944,
206946,
206948,
},
["Slimeweed Trigger"] = {
206943,
},
["Nova Frígida"] = {
206949,
206953,
206954,
231205,
},
["PH Holy Words Trigger Serendipity On Other Holy Words"] = {
206950,
},
["Baiacão"] = {
206955,
206956,
},
["Visgo Maior"] = {
206957,
},
["Trema Diante de Mim"] = {
206961,
206962,
212390,
},
["Vontade da Necrópole"] = {
206967,
},
["Fenda no Casco"] = {
206972,
},
["Baluarte Repugnante"] = {
206974,
},
["Summon Guardian of G'Hanir"] = {
206979,
206981,
206982,
},
["Cria Vil Indisciplinado"] = {
206984,
},
["Campo de Dispersão"] = {
206985,
210332,
217830,
},
["Teleporte: Monte Hyjal"] = {
206987,
206988,
228274,
},
["Ataque aos Totem do Trovão"] = {
206992,
206993,
224824,
224827,
},
["Erupção dos Mares"] = {
206995,
206996,
206997,
206998,
206999,
207000,
208986,
208987,
208988,
208989,
208991,
208992,
208993,
208994,
},
["Raios Cerceadores"] = {
207001,
},
["Ursul"] = {
207007,
},
["Velocidade: Lenta"] = {
207011,
},
["Velocidade: Normal"] = {
207012,
},
["Velocidade: Rápida"] = {
207013,
},
["Desafio Alfa"] = {
207017,
},
["Intenção Assassina"] = {
207018,
252191,
252202,
},
["Ralhar"] = {
207025,
},
["Atormentador"] = {
207029,
240798,
},
["Tentáculo Chicoteante"] = {
207041,
},
["Sashj'tar Cannon Aura"] = {
207050,
},
["Sashj'tar Cannon Aura Dead"] = {
207054,
},
["Arpão Sashj'tar"] = {
207059,
},
["Nevoeiro Congelante"] = {
207060,
239891,
},
["Eficiência Assassina"] = {
207061,
207062,
},
["Estouro de Táquions"] = {
207063,
},
["Estouro Sashj'tar"] = {
207064,
},
["Energia Sagrada Instável"] = {
207066,
},
["Trovão do Titã"] = {
207068,
207081,
207094,
207097,
218635,
218638,
},
["Preenchimento Pequeno de Ira Sagrada"] = {
207070,
223673,
223675,
},
["Trigger at Health 34%"] = {
207075,
},
["Trigger at Health 99%"] = {
207077,
207107,
207534,
209379,
209380,
},
["Pontos de Vida em 99%"] = {
207078,
207109,
207535,
},
["Pontos de Vida em 34%"] = {
207080,
},
["Summon: Theryn Guardian"] = {
207082,
},
["Maintain Summon: Theryn"] = {
207083,
},
["Ira Sagrada Abrasante"] = {
207086,
},
["Correntes Marítimas"] = {
207088,
},
["_JKL - No Agro"] = {
207089,
},
["Ondas Massacrantes"] = {
207092,
},
["Mão de Flamavil"] = {
207098,
},
["Canalizar Ira Sagrada"] = {
207099,
},
["Vida Curta"] = {
207100,
},
["Mãos Vis"] = {
207101,
218209,
},
["Reverter Montar no Demólitus"] = {
207102,
224977,
},
["Montar no Demólitus"] = {
207103,
},
["Atenuação Rúnica"] = {
207104,
221322,
},
["Pontos de Vida em 16%"] = {
207105,
},
["Trigger at Health 16%"] = {
207106,
},
["Declínio"] = {
207108,
323438,
323488,
},
["Bandagens de Trama Tripla"] = {
207112,
},
["Pilha de Bandagens"] = {
207115,
},
["Desespero do Fosso"] = {
207117,
208483,
},
["Empuxo do Mar"] = {
207118,
210029,
210030,
210031,
210032,
210033,
},
["Summon Flesh Spawn"] = {
207121,
},
["Evoca Mylra em Dalaran"] = {
207124,
},
["Evoca Bicovento em Dalaran"] = {
207125,
},
["Crosta de Gelo"] = {
207126,
},
["Arma Rúnica Faminta"] = {
207127,
},
["Variante de Incremento de Poder Aleatória"] = {
207138,
},
["Quest Credit"] = {
207140,
207224,
292030,
302671,
316857,
406300,
426034,
426094,
426130,
426149,
426166,
432018,
432023,
433196,
436874,
},
["Destruição Limpadora"] = {
207141,
207327,
207328,
},
["Excreção do Caos"] = {
207143,
1231477,
1231482,
1231483,
},
["Presa Imobilizada"] = {
207144,
207149,
},
["Erupção do Caos"] = {
207145,
207148,
207381,
228360,
228361,
284506,
284511,
284512,
285431,
296492,
303870,
304709,
309819,
310003,
310004,
310005,
310011,
310012,
310015,
426315,
458153,
458158,
458160,
467998,
468008,
1228248,
1228250,
1228263,
1243854,
1250212,
1250214,
1250215,
1250427,
1252102,
1252104,
1252105,
1252107,
1264806,
1264931,
1264941,
1264943,
1264951,
1281524,
1282415,
1290937,
1310208,
1310209,
},
["Conversation: Valtrois Arrival"] = {
207152,
},
["Que as Brumas te Levem"] = {
207154,
207155,
},
["Infestação Grudafuça"] = {
207156,
207157,
},
["Entregando"] = {
207158,
227027,
227029,
412811,
},
["Ataque Sorrateiro Kobold"] = {
207159,
},
["Poder da Abominação"] = {
207161,
207165,
211831,
},
["Saraivada Cegante"] = {
207167,
317898,
},
["O Inverno está Chegando"] = {
207170,
207171,
211794,
391805,
},
["Destroy Artifact: Outlaw Rogue"] = {
207176,
},
["Destroy Artifact: Ret Paladin"] = {
207177,
},
["Destroy Artifact: Resto Druid"] = {
207178,
},
["Destroy Artifact: Vengeance Demon Hunter"] = {
207179,
},
["Mirror Image Spawn Cosmetic"] = {
207180,
},
["Destroy Artifact: Havoc Demon Hunter"] = {
207181,
},
["Mirror Image Death Cosmetic"] = {
207182,
},
["Retomar o Chifre Celeste"] = {
207183,
207184,
},
["Blindagem Volátil"] = {
207188,
},
["Ping Tyrande 1"] = {
207189,
},
["Seguidor: Taran Zhu"] = {
207190,
207217,
},
["Ping Tyrande 2"] = {
207191,
},
["Ping Tyrande 3"] = {
207192,
},
["Ping Tyrande 4"] = {
207193,
},
["Kell Quests Accepted"] = {
207198,
},
["Armas de Asa da Morte"] = {
207201,
207202,
207204,
207205,
},
["Escudo Gélido"] = {
207203,
440857,
},
["Ping Tyrande 0"] = {
207208,
},
["Destroy Artifact: Thas'dorah"] = {
207216,
},
["Destroy Artifact: Titanstrike"] = {
207218,
},
["Seguidor: O Rei Macaco"] = {
207219,
},
["Seguidor: Angus Punho de Ferro"] = {
207220,
},
["Seguidor: Hiro"] = {
207222,
},
["Seguidora: Sylara Cantaço"] = {
207223,
},
["Seguidora: Aegira"] = {
207225,
},
["Suspiro da Obliteração"] = {
207226,
207229,
215705,
},
["Construindo Balista"] = {
207227,
},
["Distorcer Nascente da Noite"] = {
207228,
207234,
},
["Arpão Improvisado"] = {
207231,
},
["Seguidor: Tempestária Mylra"] = {
207232,
211710,
},
["Seguidor: Lorde Hidráxis"] = {
207233,
},
["Seguidor: Celestos"] = {
207235,
},
["Seguidor: Nobambo"] = {
207236,
},
["Seguidor: Rehgar Terrafúria"] = {
207237,
},
["Seguidor: Scaldius"] = {
207238,
},
["Seguidor: Avalanchion"] = {
207239,
},
["Seguidor: Muln Terrafúria"] = {
207240,
},
["Divisão Sombria"] = {
207244,
207249,
207297,
207299,
304379,
304382,
304384,
304391,
342133,
342134,
},
["Seguidor: Calydus"] = {
207247,
},
["Seguidor: Jubeka Quebrassombra"] = {
207248,
},
["Seguidora: Kira Iralma"] = {
207250,
},
["Seguidor: Shinfel Jura de Praga"] = {
207251,
},
["Seguidor: Zinnin Smythe"] = {
207252,
},
["Seguidora: Gêmeas Eredar"] = {
207254,
},
["Gotas Potencializadas"] = {
207255,
},
["Gerador de Morcegos"] = {
207257,
},
["Decomposição Iminente"] = {
207258,
207274,
207275,
},
["Player Summons Vanessa"] = {
207259,
207270,
},
["Trigger at Health 5%"] = {
207262,
},
["Pontos de Vida em 5%"] = {
207263,
},
["Feridas Estouradas"] = {
207264,
207267,
295878,
},
["Espírito Esmeralda"] = {
207266,
},
["Febre do Ébano"] = {
207269,
},
["Conselho do Titã Sombrio"] = {
207271,
},
["Revelação de Destrumath"] = {
207276,
},
["Resistência Final de Belo'vir"] = {
207277,
207283,
},
["Confinamento Arcano"] = {
207278,
},
["Boost 2.0 - Drop Combat"] = {
207279,
},
["Rugido dos Sete Leões"] = {
207280,
207318,
},
["Ascendente da Rainha"] = {
207285,
207288,
},
["Suramar"] = {
207286,
455253,
},
["Set Self to Deathwarder Phase"] = {
207287,
},
["Ataque Profano"] = {
207289,
},
["Olhar Aprisionador"] = {
207293,
207488,
},
["Destroy Artifact: Blood Death Knight"] = {
207303,
},
["Castigador"] = {
207305,
},
["Destroy Artifact: Frost Death Knight"] = {
207306,
},
["Destroy Artifact: Unholy Death Knight"] = {
207307,
},
["Destroy Artifact: Balance Druid"] = {
207308,
},
["Destroy Artifact: Feral Druid"] = {
207309,
},
["Destroy Artifact: Guardian Druid"] = {
207310,
},
["Garras das Sombras"] = {
207311,
1241567,
1241569,
},
["Conversation: Saurfang"] = {
207312,
207463,
207466,
207747,
207848,
214279,
214958,
216190,
216191,
216199,
216201,
216202,
216203,
216207,
216208,
216238,
216239,
216280,
216281,
216283,
216284,
216285,
216286,
216287,
},
["Arroto Lodoso"] = {
207313,
301816,
302196,
332723,
332725,
332735,
332747,
},
["Destroy Artifact: Talonclaw"] = {
207314,
},
["Escudo de Cadáveres"] = {
207319,
212753,
},
["Tormento das Mil Almas"] = {
207320,
207324,
207325,
},
["Comedor de Feitiços"] = {
207321,
},
["Tyrande and Elothir 1"] = {
207322,
},
["Destroy Artifact: Arcane Mage"] = {
207329,
},
["Destroy Artifact: Fire Mage"] = {
207330,
},
["Destroy Artifact: Frost Mage"] = {
207331,
},
["Destroy Artifact: Brewmaster Monk"] = {
207332,
},
["Destroy Artifact: Mistweaver Monk"] = {
207334,
},
["Destroy Artifact: Windwalker Monk"] = {
207335,
},
["Destroy Artifact: Holy Paladin"] = {
207336,
},
["Destroy Artifact: Protection Paladin"] = {
207337,
},
["Destroy Artifact: Discipline Priest"] = {
207338,
},
["Destroy Artifact: Holy Priest"] = {
207339,
210423,
},
["Destroy Artifact: Shadow Priest"] = {
207340,
},
["Espírito do Zéfiro"] = {
207341,
},
["Desenho Aldrachi"] = {
207343,
391409,
},
["Roubo de Essência"] = {
207344,
},
["Essência Roubada"] = {
207345,
347046,
1244626,
1248061,
},
["Aura de Dor"] = {
207347,
1227151,
1227154,
},
["Enchente"] = {
207348,
407925,
},
["Árbitro Sombrio"] = {
207349,
212412,
},
["Fantasma na Bruma"] = {
207351,
207524,
207527,
},
["Lâminas de Guerra Afiadas"] = {
207352,
},
["Carícia da Mãe das Marés"] = {
207354,
209950,
},
["Senso de Urgência"] = {
207355,
208416,
},
["Correntes Refrescantes"] = {
207356,
},
["Acúmulo da Maré"] = {
207358,
},
["PH - Denounce Increases Damage"] = {
207359,
207367,
},
["Decreto da Rainha"] = {
207360,
208899,
299250,
302161,
302266,
302267,
},
["Destroy Artifact: Blades of the Fallen Prince"] = {
207361,
},
["Conservação Cumulativa"] = {
207362,
208205,
228948,
},
["Destroy Artifact: Maw of the Damned"] = {
207363,
},
["Poder das Ondas"] = {
207364,
209842,
209843,
220437,
220440,
227783,
227790,
227799,
267973,
289550,
289551,
289553,
289690,
397783,
397785,
},
["Destroy Artifact: Felo'melorn"] = {
207365,
},
["Teleport Violet Citadel Spire Up - Broken Isles"] = {
207368,
},
["Destroy Artifact: Fists of the Heavens"] = {
207369,
},
["Teleport Violet Citadel Spire Down - Broken Isles"] = {
207370,
},
["Teleport Violet Citadel Spire Down - Deadwind"] = {
207371,
},
["Boost 2.0 [Rogue|Assn] - Advanced Combat A - Watcher"] = {
207372,
},
["Céus Vis"] = {
207373,
},
["Teleport Violet Citadel Spire Up - Deadwind"] = {
207374,
},
["Infernal Force"] = {
207375,
},
["Destroy Artifact: Apocalypse"] = {
207377,
},
["Destroy Artifact: Deadwind Harvester"] = {
207378,
},
["Destroy Artifact: Scythe of Elune"] = {
207379,
},
["Abundância"] = {
207383,
207640,
396720,
396721,
430253,
462453,
462939,
462940,
470387,
1220518,
1239024,
1246779,
1248190,
1251294,
1279394,
},
["Flores Primaveris"] = {
207385,
207386,
},
["Traztormento"] = {
207387,
212988,
225413,
351931,
358270,
},
["Destroy Artifact: Assassination Rogue"] = {
207388,
},
["Destroy Artifact: Subtlety Rogue"] = {
207389,
},
["Destroy Artifact: Elemental Shaman"] = {
207390,
},
["Destroy Artifact: Enhancement Shaman"] = {
207391,
},
["Destroy Artifact: Restoration Shaman"] = {
207392,
},
["Destroy Artifact: Affliction Warlock"] = {
207393,
},
["Destroy Artifact: Demonology Warlock"] = {
207394,
},
["Destroy Artifact: Destruction Warlock"] = {
207395,
},
["Destroy Artifact: Arms Warrior"] = {
207396,
},
["Destroy Artifact: Fury Warrior"] = {
207397,
},
["Destroy Artifact: Protection Warrior"] = {
207398,
},
["Totem de Proteção Ancestral"] = {
207399,
},
["Pedra Mágica de Kel'danath"] = {
207402,
207404,
207862,
223622,
223768,
224552,
224553,
},
["Withered Guardian Aura Timer"] = {
207403,
},
["Destroy All Artifacts"] = {
207405,
},
["Entalhador de Alma"] = {
207407,
214740,
214743,
216188,
216192,
216196,
216218,
},
["Corrupção: Loucura"] = {
207409,
},
["Nova do Caos"] = {
207410,
207439,
224055,
271724,
274842,
302319,
329740,
446858,
446859,
1233962,
1234195,
},
["Zakajz Phase 2 Handler"] = {
207414,
},
["Area Trigger Cylinder Increment Scale Test"] = {
207415,
},
["Marca do Pesadelo"] = {
207419,
},
["Ping Tyrande 5"] = {
207425,
},
["Ping Tyrande 6"] = {
207426,
},
["Montar AshAlah de Tyrande"] = {
207427,
},
["Obra Magna de Xavaric"] = {
207428,
207472,
},
["Fenecido Enfeitiçado"] = {
207429,
},
["Energia em 100%"] = {
207430,
285891,
},
["Equipar G'Hanir Corrompido"] = {
207431,
},
["Criar G'Hanir Corrompido de Reforço"] = {
207432,
208482,
},
["Energia em 50%"] = {
207434,
},
["Temp Cleansing Orb Visual"] = {
207435,
},
["Atordoamento de Feitiço Removido"] = {
207436,
},
["Energia em 75%"] = {
207437,
},
["Passos de Aggramar"] = {
207438,
226974,
1221407,
1221408,
},
["Absorvendo Energia"] = {
207448,
207459,
211692,
},
["Credit - Breach Absorbed"] = {
207449,
211693,
},
["Fissura Sagrada"] = {
207452,
},
["Cosmetic Dissolve"] = {
207454,
},
["Nightmare Seed Spawn"] = {
207455,
},
["Summon Vehicle"] = {
207456,
207506,
207574,
207575,
209635,
283563,
},
["Jornada do Espírito da Curva do Rio"] = {
207457,
},
["Esporos de Semente-do-pesadelo"] = {
207458,
},
["Plantar Sementes-do-pesadelo"] = {
207460,
207471,
},
["Aposta de Caça"] = {
207461,
207473,
},
["Grande Preenchimento de Ira Sagrada"] = {
207477,
},
["Pontos de Vida em 35%"] = {
207479,
},
["Trigger at Health 35%"] = {
207480,
},
["Teleporte da Jornada Espiritual"] = {
207483,
},
["Cancel Bear Form"] = {
207484,
},
["Abandon Aura Cancels"] = {
207485,
225350,
},
["Desafio de Caça Completo"] = {
207489,
},
["Sobrecarga Cronométrica"] = {
207491,
},
["Caos Focalizado"] = {
207492,
244817,
244823,
244828,
244832,
244859,
244861,
244862,
},
["Energia Expelida"] = {
207493,
},
["Credit - Energy Expelled"] = {
207494,
},
["Proteção Ancestral"] = {
207495,
207498,
251727,
297051,
297114,
297115,
297305,
300822,
300825,
300826,
389170,
389438,
389442,
465022,
465023,
465024,
},
["Sobrecarga de Caos Focalizado"] = {
207496,
},
["Entrar no Canhão"] = {
207497,
},
["Impacto do Arpão"] = {
207499,
207500,
207504,
},
["Fel Spreader Explosion"] = {
207508,
},
["Arrumação"] = {
207513,
207531,
},
["Trigger at Health 65%"] = {
207515,
},
["Pontos de Vida em 65%"] = {
207517,
},
["Trigger at Health 90%"] = {
207518,
},
["Pontos de Vida em 90%"] = {
207519,
},
["Sinete Rutilante"] = {
207523,
},
["Ódio Infinito"] = {
207528,
213479,
213480,
},
["Credit - Any Needle Destroyed"] = {
207529,
},
["PH - Penance Mana Cost Reduction"] = {
207538,
},
["Feixes"] = {
207544,
337710,
},
["Diadema do Fogo de Dragão de Darckli"] = {
207547,
},
["Tolerância à Dor"] = {
207549,
},
["Teleporte - Câmara do Nexus"] = {
207551,
207901,
208013,
211719,
},
["Revivescência Totêmica"] = {
207553,
255234,
},
["Transe de An'juna"] = {
207555,
},
["Guarda de Uther"] = {
207558,
207559,
},
["G'Hanir, a Árvore Mãe"] = {
207560,
},
["G'Hanir"] = {
207561,
207562,
207563,
},
["Rochedo dos Guinchos"] = {
207571,
207572,
},
["Saqueando o Corpo"] = {
207577,
207590,
},
["Chamado da Árvore Mãe"] = {
207582,
207583,
},
["Expandir Conhecimento do Artefato"] = {
207586,
219978,
227852,
236302,
236477,
236488,
236489,
236490,
240745,
243176,
243177,
243178,
243182,
243183,
243187,
245133,
},
["Ilterendi, Joia da Coroa de Luaprata"] = {
207587,
207589,
},
["Criar Fetiche de Bagata"] = {
207596,
},
["Update Player Zone Auras"] = {
207597,
},
["Imortalidade de Heathcliff"] = {
207599,
},
["Talho Supurante"] = {
207601,
},
["Objeto Imortal"] = {
207603,
},
["Luz da Crematória"] = {
207604,
},
["Kill Credit: \"Apex Predator\""] = {
207605,
},
["Força de Fernando Marco"] = {
207614,
},
["Dádiva da Val'kyr Dourada"] = {
207628,
378279,
393879,
},
["Passo Pérfido"] = {
207629,
207706,
},
["Todd Borden Tribute - Spell Visual"] = {
207632,
},
["Sussurro dos Nathrezim"] = {
207633,
207635,
},
["Despertar do Sonho"] = {
207634,
207636,
207814,
},
["Summon Fierce Hatchling"] = {
207638,
},
["Summon Tak-Tak's Kite (TO Jade Forest 1)"] = {
207641,
},
["Summon Tak-Tak's Kite (TO Jade Forest 2)"] = {
207651,
},
["Summon Courier after Scenario"] = {
207653,
},
["Feridas do Pesadelo"] = {
207662,
},
["Ofuscamento do Pesadelo"] = {
207663,
},
["PH - Impacto Mental renova Palavra Sombria: Dor."] = {
207664,
},
["Signos Concentrados"] = {
207666,
},
["Mirror Image Aura"] = {
207669,
},
["Caçador de Dracos"] = {
207670,
207671,
},
["Monitorador de Energia"] = {
207677,
},
["Silenciar"] = {
207678,
215774,
247698,
},
["Dissolver"] = {
207679,
209267,
218089,
228572,
233280,
233680,
237075,
253647,
274467,
307472,
307478,
1230573,
1231037,
1233506,
1233690,
1246992,
1266417,
1292629,
},
["Descer para o Trono das Marés"] = {
207683,
},
["Armadilha de Cipó"] = {
207686,
},
["Summon Trapvine Totem"] = {
207687,
},
["Quartel"] = {
207688,
218416,
227295,
282317,
285158,
},
["Summon Ursol"] = {
207691,
},
["Cinidária, a Simbionte"] = {
207692,
},
["Ataque do Simbionte"] = {
207694,
},
["Flutuador de Lata de Minhocas"] = {
207695,
231291,
},
["Flutuador de Cabeça de Gato de Brinquedo"] = {
207696,
231319,
},
["Flutuador de Pato"] = {
207698,
231341,
},
["Flutuador de Murloc"] = {
207699,
231349,
},
["Boia Gigante"] = {
207700,
},
["Loucura de Mangaza"] = {
207701,
},
["Obscurecer"] = {
207702,
},
["Desobscurecer"] = {
207703,
},
["Demônio Desenfreado"] = {
207704,
},
["Spawn Wolves"] = {
207708,
},
["Canalizar Lançamento Direcionado"] = {
207710,
},
["Pedra-sangrenta"] = {
207711,
207757,
209984,
211664,
211682,
1218128,
1224133,
},
["Aumentar Nível de Item"] = {
207713,
208142,
211996,
211997,
240855,
240857,
240858,
428324,
436448,
436449,
436450,
436451,
436452,
436453,
436454,
440514,
440538,
1219105,
},
["Testemunho do Caos"] = {
207720,
},
["O Toque Doloroso dos Gêmeos"] = {
207721,
207724,
237373,
},
["Mochila do Viajante"] = {
207725,
},
["Kill Credit: Kira Iresoul"] = {
207726,
209987,
},
["Projétil Repulsivo"] = {
207729,
},
["Mulso? É Pra Já!"] = {
207733,
},
["Infusão de Esterco"] = {
207734,
},
["Cosmetic - Combat Attack 2HL - With Impact"] = {
207735,
},
["Duelo Sombrio"] = {
207736,
207756,
210558,
},
["Destino e Agonia"] = {
207737,
},
["Queimando Vivo"] = {
207739,
207760,
},
["Máscara de Gás de Devoto Vil"] = {
207743,
},
["Chave de Kalyndras"] = {
207745,
},
["Event - Azuregos Freed"] = {
207746,
},
["Ping Storm Drake"] = {
207749,
207751,
},
["Evento - Azuregos Curado"] = {
207750,
},
["Azuregos Transform"] = {
207752,
207763,
207897,
},
["Evocar Azuregos"] = {
207754,
207755,
211724,
211725,
},
["Conversation - Azuregos Greeting"] = {
207758,
},
["Controle da Pedra-sangrenta"] = {
207761,
209985,
},
["Soro do Pesadelo"] = {
207764,
},
["Coração de Pedra de Ayala"] = {
207767,
},
["Void Impact"] = {
207768,
207813,
},
["Soltar o Cinzento"] = {
207774,
207828,
},
["Fúria de Fujieda"] = {
207775,
207776,
},
["Fúria de Ceann-Ar"] = {
207779,
207780,
},
["Ritual dos Ventos"] = {
207781,
},
["Conversation - Azuregos Trapped"] = {
207782,
207783,
207784,
207785,
207786,
},
["Conversation - Azuregos Freed"] = {
207787,
207788,
207789,
207790,
211721,
211726,
},
["Ping Azuregos - Run to Librarium"] = {
207793,
208029,
},
["Summon Allari the Souleater"] = {
207795,
},
["Summon Opponent"] = {
207796,
207823,
207829,
},
["Event - Energy Boss Pre-Spawn"] = {
207797,
},
["Event - Energy Boss Spawn"] = {
207798,
},
["Divine JudgmentSpawn"] = {
207799,
},
["Levado pela Escuridão"] = {
207801,
},
["Trigger at Health 40"] = {
207808,
},
["React - Health Over 40"] = {
207809,
},
["Frasco da Noite Solene"] = {
207815,
208182,
210385,
215224,
},
["Evocação das Sombras"] = {
207816,
},
["Pistol Aura"] = {
207817,
},
["Vínculo de Força"] = {
207819,
207850,
},
["Inicializar - Normal"] = {
207821,
},
["Boost 2.0 - Temp - Damage Compensation"] = {
207822,
},
["Nova Corrompedora"] = {
207830,
225896,
},
["Grande Trígono"] = {
207831,
},
["Conjunção"] = {
207832,
},
["Ping Azuregos - Run to Rift"] = {
207836,
},
["Conversation - Rift"] = {
207837,
211763,
},
["Summon Azuregos"] = {
207838,
},
["Event - Rift Reached"] = {
207839,
},
["Ping Azuregos - Post-Librarium RP"] = {
207840,
},
["Manoplas Escamarraio de Kakushan"] = {
207841,
207844,
},
["Mãos Sacrificadas de Karrath"] = {
207845,
207846,
},
["Meneio Vil"] = {
207847,
},
["Fera Interior"] = {
207852,
207854,
207855,
},
["Mácula Enegrecida"] = {
207853,
},
["O Segundo Teste"] = {
207858,
},
["Descarga Sombria"] = {
207859,
},
["Abandono"] = {
207860,
208172,
210060,
},
["Estremecendo"] = {
207863,
1250766,
1250767,
1250959,
},
["Storm Aura"] = {
207864,
207869,
207875,
},
["Rajadas Potentes"] = {
207867,
},
["Adam's Hunter's Mark Aura Player Name"] = {
207874,
},
["PH - Blocks Generate Rage"] = {
207877,
},
["PH - Blocks Generate Rage - Energize"] = {
207878,
},
["Solicitar Receptáculo"] = {
207882,
208364,
},
["Revenant Transform"] = {
207884,
},
["Cristalino"] = {
207885,
309463,
},
["Erunak e Murquinho se Encontram"] = {
207894,
},
["Ping Azuregos - Nexus Portal RP"] = {
207896,
},
["PH - Radiance Heals More and Applies Full Duration Atonement"] = {
207898,
},
["Create Shipment - Troop - Monk - Niuzao - Ox Initiate"] = {
207899,
},
["Build Troop - Student of Niuzao - Ox Initiate"] = {
207900,
},
["Summon Defense Target"] = {
207902,
},
["Estouro de Lava Quebra-gelo"] = {
207904,
},
["Integrante do Grupo de Lea"] = {
207905,
208528,
},
["Intensidade Ardente"] = {
207906,
207907,
215813,
215815,
215816,
},
["Aft Rope Beam Beam"] = {
207910,
},
["Discurso de Nuvem Branda"] = {
207911,
},
["Bilaal Spawn"] = {
207916,
},
["Sucesso no Teste"] = {
207918,
},
["Costado Empesteado"] = {
207920,
207978,
},
["Ping Tyrande 7"] = {
207921,
},
["Fore Rope Beam Beam"] = {
207922,
},
["Summon Tak-Tak's Kite (TO Wandering Isle 1)"] = {
207924,
},
["Summon Tak-Tak's Kite (TO Wandering Isle 2)"] = {
207928,
},
["Estado das Mãos do Diabrete"] = {
207929,
},
["Spellbar Aura: Metal Bar"] = {
207931,
},
["Pedra de Lágrima de Eluna"] = {
207932,
},
["Boost 2.0 [Rogue|Assn] - Advanced Combat B - Watcher"] = {
207933,
},
["Derramar Escória"] = {
207934,
},
["Spellbar Aura: Molten Slag"] = {
207935,
},
["Spellbar Aura: Mold"] = {
207936,
},
["Ursol"] = {
207937,
},
["Edraith, Vínculos de Aglaya"] = {
207943,
},
["Ira da Luz Padrão"] = {
207945,
},
["Controlando"] = {
207949,
211759,
251385,
251387,
251566,
255574,
263791,
272689,
321675,
},
["Golpe Negro de Látega"] = {
207952,
207953,
337111,
386986,
},
["Chamas da Repreensão"] = {
207960,
},
["Kill Credit: The Grey One"] = {
207962,
},
["Centelha de Ira"] = {
207966,
},
["Fragmento da Exodar"] = {
207970,
},
["Nuvem Sombria"] = {
207986,
207987,
},
["Criteria: Barracks #1"] = {
207989,
},
["Cancel Aura: Barracks #1"] = {
207990,
},
["Summon Mayla Highmountain"] = {
207991,
},
["Mayla Alta Montanha está próxima"] = {
207992,
},
["Ira da Luz Controlada"] = {
207993,
207996,
},
["Olho da Espiral Etérea"] = {
207994,
},
["Fogo da Espiral Etérea"] = {
207995,
},
["Correntes Congeladas"] = {
207997,
208003,
232730,
414191,
414192,
},
["Calafrio da Espiral Etérea"] = {
207998,
},
["Choque da Espiral Etérea"] = {
207999,
},
["Começar o Teste"] = {
208000,
228814,
},
["Poder em um Recipiente"] = {
208002,
246978,
},
["Create Shipment - Troop - Monk - Xuen - Tiger Initiate"] = {
208016,
},
["Build Troop - Student of Xuen - Tiger Initiate"] = {
208017,
},
["Create Shipment - Troop - Monk - Chi-Ji - Crane Initiate"] = {
208018,
},
["Build Troop - Student of Chi-Ji - Crane Initiate"] = {
208019,
},
["Ping Tyrande 6.5"] = {
208020,
},
["Kill Credit: Ritssyn Flamescowl"] = {
208021,
211645,
},
["Summon Mayla"] = {
208022,
208023,
},
["Summon Graysky"] = {
208024,
208025,
},
["Vínculo do Caos"] = {
208026,
247835,
316635,
434402,
440456,
462661,
1243863,
1243881,
},
["Summon Cyclone"] = {
208037,
},
["Eclipse de Katsuo"] = {
208045,
},
["Bile Vil"] = {
208049,
251018,
},
["Segredo de Sephuz"] = {
208051,
208052,
226262,
228005,
234867,
236763,
},
["Summon Kal"] = {
208053,
},
["Liberação Cronométrica"] = {
208061,
},
["Summon Animals"] = {
208062,
},
["Summon Angus Ironfist"] = {
208063,
208417,
},
["Clarão de T'uure"] = {
208065,
},
["Evocar Urso"] = {
208066,
210585,
423783,
},
["Destroy Artifact: Light's Wrath"] = {
208067,
},
["Cancel Summon Bear"] = {
208070,
208074,
208077,
},
["Summon Roc"] = {
208073,
},
["Summon Cat"] = {
208076,
},
["Demônio da Treva Parasita"] = {
208079,
208641,
210425,
221087,
221089,
},
["Braceleiras de Ataque de Rhonin"] = {
208080,
208081,
},
["Summon Sylara Shadowheart"] = {
208084,
},
["Credit - Portal Taken"] = {
208087,
},
["Cutilada de Sombra Gélida"] = {
208088,
},
["Estratagema Perene"] = {
208091,
},
["Kill Credit: Shinfel Blightsworn"] = {
208092,
},
["Adélia fala com Erunak"] = {
208096,
},
["Imagem de Kalec"] = {
208097,
},
["Toque Ardente de Koralon"] = {
208099,
},
["Enter Combat Conversation"] = {
208104,
243034,
},
["Near Start Conversation"] = {
208105,
},
["Middle Conversation"] = {
208106,
},
["Near End Conversation"] = {
208107,
},
["Ysera Death Conversation"] = {
208108,
},
["Conversation - Nexus-Prince"] = {
208110,
208111,
208112,
208113,
},
["Xis"] = {
208115,
},
["Muito Irritada"] = {
208117,
},
["Você só está PIORANDO as coisas!"] = {
208122,
},
["Cancel Tracking Aura"] = {
208124,
228351,
232891,
},
["Shared Legion Invasion Complete/Abandon Spell"] = {
208129,
},
["Summon Attenuating Crystal"] = {
208132,
208136,
},
["Shared Legion Invasion Complete/Abandon Spell 2"] = {
208138,
},
["Acender Fogo"] = {
208143,
215625,
1275548,
},
["Começar"] = {
208144,
342976,
472364,
1217943,
},
["Iniciar Envio"] = {
208145,
228476,
},
["Garra da Lady Vashj"] = {
208146,
208147,
},
["Desvanecer Espírito da Jornada"] = {
208150,
},
["Cancel T1 Tracking Aura"] = {
208152,
},
["Kill Credit: Ernest Carlisle"] = {
208153,
},
["Pintura de Guerra"] = {
208154,
},
["Cancel Summon Attenuating Crystal"] = {
208155,
},
["Teleporte para a Chapada"] = {
208156,
},
["Nevoeiro do Espírito da Jornada"] = {
208160,
},
["Draugr, Cinturão do Rei Eterno"] = {
208161,
224166,
},
["Teleporte para o Sepulcro"] = {
208162,
},
["Cerva Tempestuosa"] = {
208163,
208169,
208187,
218569,
218574,
233192,
},
["Soltar Recipiente"] = {
208164,
},
["Alma Fenecida"] = {
208165,
236076,
346913,
1253842,
1253844,
1293781,
},
["Quebrando Vínculos"] = {
208171,
},
["Agarrão de Illidan: Lançar"] = {
208173,
},
["Peso da Terra"] = {
208177,
},
["Barrens - Rescue Site #1"] = {
208178,
208180,
},
["Shared Completion/Abandon Spell 2"] = {
208183,
},
["Shared Completion/Abandon Spell 1"] = {
208184,
208311,
},
["Bode Griscórneo"] = {
208185,
},
["Presença Obscura"] = {
208186,
208196,
216264,
216265,
368986,
1227624,
},
["TEMPLATE - Hearth Return Tech"] = {
208188,
},
["O apanhador de sonhos de esmeralda"] = {
208190,
},
["Essência da Infusão"] = {
208191,
},
["Mosquete de Sucata"] = {
208193,
},
["Raiva Isolada"] = {
208194,
208201,
208203,
},
["Bode Amarrado"] = {
208198,
},
["Energia Vil Manipulada"] = {
208199,
},
["Remover Corda"] = {
208204,
},
["Muda Nazjatar Intacta"] = {
208207,
},
["Atacantes de Ailuro"] = {
208209,
226014,
},
["Isolated Rage"] = {
208211,
},
["Save Hiro Event"] = {
208212,
208233,
208234,
208235,
208236,
},
["Predição de Norgannon"] = {
208213,
208215,
234797,
236373,
236374,
236375,
236380,
236430,
236431,
1221409,
1221410,
1221413,
1221414,
1221415,
},
["Pegada de Skysec"] = {
208218,
208219,
},
["Sabedoria de Aman'Thul"] = {
208220,
208221,
214062,
},
["Talho de Sabre"] = {
208222,
208223,
224807,
257616,
294741,
324405,
324406,
1233918,
},
["Salva de Mosquete"] = {
208226,
208227,
},
["Determinação Dupla"] = {
208228,
},
["Conversation: Give Elixir"] = {
208231,
},
["Summon Hiro: Summon"] = {
208238,
},
["Summon Hiro"] = {
208239,
208421,
},
["Kanthor Talking Head"] = {
208249,
},
["Essência de G'Hanir"] = {
208253,
214845,
218889,
},
["Conduto de Poder Arcano"] = {
208274,
210466,
},
["Infestação Debilitante"] = {
208278,
},
["Promessa de Eluna, a Deusa da Lua"] = {
208283,
},
["Poder de Eluna, a Deusa da Lua"] = {
208284,
},
["Formato de Pesadelo"] = {
208288,
208289,
},
["Poeira do Pesadelo"] = {
208290,
},
["Mirror Negative Clone"] = {
208293,
},
["Mirror Negative Clone Ride"] = {
208296,
208297,
},
["Death Aura: Rescue Site #1"] = {
208298,
},
["Lâminas de Guerra Aldrachi"] = {
208299,
208300,
208301,
208302,
208325,
},
["Possessed Murloc Conversation"] = {
208309,
},
["Barrens - Portal #1"] = {
208313,
208314,
},
["A Bengala do Selvamorfo"] = {
208319,
},
["Desafio de Toranaar"] = {
208323,
},
["Obter Anel"] = {
208327,
},
["Madeireiro de Combate"] = {
208328,
},
["Mente Controlada"] = {
208330,
},
["Adicionando Veneno"] = {
208331,
208333,
},
["Drenando..."] = {
208334,
208335,
234072,
234073,
},
["Encapsulamento Eterno de Elize"] = {
208342,
},
["Ruptura Caótica"] = {
208345,
301395,
1249708,
1252156,
1261246,
1261249,
1262036,
1263730,
1263964,
1263965,
1270184,
1279889,
1279890,
1279931,
1283465,
},
["Descarga Maculada"] = {
208355,
208362,
208363,
208385,
208386,
208387,
212124,
},
["Chamar Águia Esquelética"] = {
208357,
},
["Herói da Aliança"] = {
208359,
},
["Preparando Explosivos"] = {
208365,
208366,
1264533,
1264627,
},
["Sobrecarregando"] = {
208367,
208368,
283390,
293932,
328685,
328719,
412253,
1242835,
1270573,
1281883,
1293942,
1298106,
},
["Ecos do Caos"] = {
208369,
208413,
213531,
213534,
213650,
215668,
215669,
215875,
215879,
215906,
215918,
216295,
279157,
317092,
},
["Desligando"] = {
208370,
208371,
},
["Stage 3 Intro Conversation"] = {
208377,
224967,
},
["End of Stage Conversation"] = {
208379,
},
["Determinação Indomável"] = {
208380,
323775,
324650,
324928,
},
["Trigger at Health 49%"] = {
208381,
},
["Trevas do Necrotrevas"] = {
208392,
250243,
},
["Summon Li Li Stormstout"] = {
208397,
},
["Vontade de Valira"] = {
208402,
208403,
},
["Geloscuro Volátil"] = {
208405,
208406,
208409,
},
["Flecha"] = {
208407,
287997,
372516,
373099,
373100,
373102,
373103,
373104,
373105,
373115,
373117,
373118,
373119,
},
["Fúria de Liadrin Liberada"] = {
208408,
208410,
},
["Summon Sylara"] = {
208419,
},
["Disc Mount Effect"] = {
208423,
},
["Mortalha do Pesadelo"] = {
208424,
209951,
209957,
},
["Stage 3 Outro Conversation"] = {
208425,
},
["Drenar Magia"] = {
208427,
209485,
209490,
210241,
},
["Conversation: Mayla & Ulan 01"] = {
208429,
},
["Conversation: Mayla & Ulan 02"] = {
208430,
},
["Corrupção: Espiral da Loucura"] = {
208431,
},
["Passo do Sátiro das Sombras"] = {
208436,
208440,
224914,
},
["Val'sharah - Tyrande's Choice Scene - JSB"] = {
208444,
},
["Malfurion Kill Credit"] = {
208446,
},
["Sangarra"] = {
208451,
208465,
},
["Ídolo das Sombras"] = {
208462,
208463,
},
["Surra Necrótica"] = {
208470,
},
["Nightmare Aura"] = {
208474,
212515,
212521,
},
["Levantar Suspeita"] = {
208478,
248709,
254335,
276677,
307006,
333669,
351415,
442045,
},
["Summon Council"] = {
208479,
},
["Felflame Bug Test"] = {
208481,
},
["O Necronegro - Conclusão"] = {
208487,
},
["Herói da Horda"] = {
208489,
253081,
},
["Stage 4 Intro Conversation"] = {
208490,
},
["Power in a Vessel 01"] = {
208492,
},
["Power in a Vessel 02"] = {
208493,
},
["Power in a Vessel 03"] = {
208494,
},
["Krosus Emerge"] = {
208495,
},
["Poder em um Recipiente - Gatilho de Conversa"] = {
208497,
},
["Earthquake Camera Shake 3s"] = {
208509,
},
["Alma Cristalizada"] = {
208510,
},
["Adeus da Legião"] = {
208511,
},
["Stage 4 Krosus Conversation"] = {
208512,
},
["Broken Shore Complete"] = {
208513,
208516,
},
["Generic - Register with Target as Health Listener"] = {
208518,
},
["Generic - Unregister with Target as Health Listener"] = {
208519,
},
["Summon Lea"] = {
208521,
},
["Cancel Lea Aura"] = {
208526,
},
["Sylvanas Attack Conversation - Intro 02"] = {
208530,
},
["Greymane Attack Conversation - Intro 02"] = {
208531,
},
["Greymane Attack Conversation - Outro 02"] = {
208532,
},
["Proteção contra Surto"] = {
208534,
},
["Caminho Esmeralda"] = {
208538,
},
["Baluarte Rúnico"] = {
208542,
208544,
208547,
209177,
209307,
},
["Rosarães Guima - Sem Calças"] = {
208543,
},
["Espíritos Angustiados"] = {
208545,
208546,
213897,
213898,
216961,
},
["Bubble FX"] = {
208553,
},
["Summon Vortex"] = {
208554,
},
["Ping Tyrande 1 (Horde)"] = {
208555,
},
["Ping Tyrande 2 (Horde)"] = {
208556,
},
["Ping Tyrande 3 (Horde)"] = {
208557,
},
["Ping Tyrande 4 (Horde)"] = {
208558,
},
["Summon Elevator Vehicle"] = {
208560,
},
["Ping Tyrande 5 (horde)"] = {
208563,
},
["Ping Tyrande 6.5 (Horde)"] = {
208564,
},
["Sair do Elevador"] = {
208565,
},
["Essência Corruptora"] = {
208568,
208569,
317358,
1233526,
1241520,
1242262,
1242264,
1261531,
},
["Kanthor Talking Head 1"] = {
208575,
},
["Kanthor Talking Head 2"] = {
208576,
},
["Kanthor Talking Head 3"] = {
208577,
},
["Nêmesis"] = {
208579,
208605,
208607,
208608,
208609,
208610,
208611,
208612,
208613,
208614,
270471,
},
["Câmera do Elevador"] = {
208580,
},
["Comendo..."] = {
208584,
208585,
},
["Passo do Pesadelo"] = {
208586,
208688,
},
["Teleporte: Chefe Metamorfo"] = {
208587,
},
["Teleporte: Chefe Árvore Maligna"] = {
208588,
},
["Teleporte: Chefe Dragão da Pestilência"] = {
208591,
},
["Teleporte: Chefe Dragões do Pesadelo"] = {
208592,
},
["Teleporte: Chefe Xavius"] = {
208593,
},
["Teleporte: Chefe Cenarius"] = {
208594,
},
["Teleporte: Chefe Ursoc"] = {
208595,
},
["Pelagem de Couro Pétreo Curtido"] = {
208596,
},
["Visão Ofuscada"] = {
208597,
},
["Impacto Corrupto"] = {
208599,
},
["Arfada do Pesadelo"] = {
208620,
},
["Força Pervertida"] = {
208622,
352047,
352049,
},
["Ursoc's Lair: Reached Ursoc Conversation"] = {
208623,
},
["Sopro do Sono"] = {
208627,
},
["Fumaça do Sono"] = {
208629,
},
["Abandon Teleport"] = {
208630,
290257,
},
["Summon Boat"] = {
208631,
258829,
},
["Rare Spawn Affix Selector"] = {
208636,
},
["Cristal de Kalec Substituto"] = {
208638,
},
["Eco"] = {
208639,
211022,
213445,
219173,
219175,
219177,
219179,
235694,
364343,
384092,
},
["Águia Sentinela"] = {
208643,
},
["_JKL - Absorb Proc Test"] = {
208644,
},
["Banimento da Águia"] = {
208649,
},
["Tonto por Voar"] = {
208651,
},
["Fera Atroz: Falcão"] = {
208652,
208679,
208684,
208819,
240698,
},
["Onda Carniceira"] = {
208658,
208671,
208672,
},
["Anel Arcanético"] = {
208659,
208666,
208675,
208807,
208808,
208809,
209330,
225650,
228877,
228881,
229107,
229109,
232881,
232882,
},
["Teleporte: Escorpião de Cristal"] = {
208660,
},
["Teleporte: Anomalia Cronomática"] = {
208661,
},
["Teleporte: Sentinela Arcana"] = {
208662,
},
["Teleporte: Magilâmina"] = {
208663,
},
["Teleporte: Senhor do Medo"] = {
208664,
},
["Teleporte: Astromante"] = {
208665,
},
["Teleporte: Botânico"] = {
208667,
},
["Teleporte: Senhor da Ruína"] = {
208668,
},
["Teleporte: Magistra"] = {
208669,
},
["Teleporte: Gul'dan"] = {
208670,
},
["Summon Narrator"] = {
208676,
},
["Push Item - Hide of Dresaron"] = {
208677,
},
["Test Grip"] = {
208680,
},
["Vestes de Bucha"] = {
208681,
},
["Aprender Medalhão do Gladiador"] = {
208682,
},
["Medalhão do Gladiador"] = {
208683,
277179,
336126,
},
["Rugido Rompedor"] = {
208685,
},
["Lista de Fórmulas: Encantamentos de Mantos"] = {
208686,
},
["Dungeon Intro Convo"] = {
208687,
240707,
},
["Boss 03 Defeated Convo"] = {
208691,
},
["A Trapaça do Senhor do Medo"] = {
208692,
208693,
228224,
},
["Nightmare Spawn Cosmetics"] = {
208694,
},
["Fórmula: Choque do Meridiano"] = {
208698,
},
["Acrimônia de Al'Akir"] = {
208699,
},
["Summon Dryad and Treant"] = {
208700,
},
["Sair do Barco"] = {
208702,
208703,
258828,
259019,
},
["Moonbeam State World (3x)"] = {
208704,
},
["Serviço do Sanguinávido"] = {
208706,
},
["Vontade da Natureza"] = {
208707,
},
["Integrante do Grupo de Mylune"] = {
208708,
},
["Lição de Razúvio"] = {
208713,
},
["Doomhammer Off-hand Appearance Aura"] = {
208715,
},
["Integrante do Grupo do Guardião"] = {
208716,
},
["Martelo da Perdição na Mão Secundária Ativa"] = {
208717,
},
["Lista de Fórmulas: Encantamentos de Anéis"] = {
208718,
},
["Ecos da Grande Cisão"] = {
208722,
208723,
336215,
336217,
384087,
384088,
},
["Surra Esmagadora"] = {
208724,
},
["Tentáculos da Agonia"] = {
208727,
},
["Martelo da Perdição na Mão Secundária Dissolvendo"] = {
208729,
},
["Espreitadores Vis"] = {
208736,
},
["Às Trevas"] = {
208737,
360319,
363275,
363276,
},
["Núcleo Carregado de Emalon"] = {
208741,
208742,
},
["Corrupção: Sombras Esmagadoras"] = {
208748,
208860,
},
["Ping Player Health"] = {
208752,
208753,
},
["Summon Fel Stalkers"] = {
208757,
208758,
208759,
208761,
},
["Espancador"] = {
208762,
},
["Redenção de Nobambo"] = {
208763,
208764,
},
["Update Phase Shift and Despawn Summons (Demon Creator)"] = {
208768,
},
["Flor"] = {
208773,
211112,
226738,
226744,
226751,
226753,
228292,
},
["Reequilibradores Elementais"] = {
208776,
208777,
},
["Moose Guardian Aura"] = {
208781,
},
["Vontade Renovada de Koltirus"] = {
208782,
208783,
},
["PH - Essence Font Channeled While Moving"] = {
208785,
},
["Uvanimor, o Feio"] = {
208786,
208800,
},
["Máscara de Festa Encantada"] = {
208791,
208824,
1219468,
},
["Destroy Artifact: Claws of Ursoc"] = {
208792,
},
["When Dreams Become Nightmares - Abandon"] = {
208797,
208798,
208799,
},
["Aura de Distorção"] = {
208801,
208835,
},
["Corrosão Anímica"] = {
208802,
212140,
228265,
470218,
},
["PH - Soothing Mist Channeling Causes Instant Cast Enveloping Mist"] = {
208804,
208805,
},
["Pedra Rúnica"] = {
208811,
268500,
277867,
},
["Ativar Pedra Rúnica"] = {
208815,
208816,
216204,
},
["Arreio Improvisado"] = {
208817,
208820,
},
["Quest Credit for Speaking to Tyrande at Shala'nir"] = {
208818,
},
["Insanidade de Streten"] = {
208821,
208822,
},
["Estabilizadores Biônicos de Mo'arg"] = {
208826,
},
["Fúria dos Meio-gigantes"] = {
208827,
},
["Ira Gigantesca"] = {
208828,
},
["Carcereiro"] = {
208831,
209593,
212275,
},
["Kill Credit: Crossroads Portal #2"] = {
208832,
},
["Find the Book Credit"] = {
208833,
},
["Speak to Khadgar Credit"] = {
208834,
},
["Fórmula: Esfolamento de Legião"] = {
208836,
},
["Cerveja Imperial de Gai Plin"] = {
208837,
208840,
383700,
383701,
},
["Sessão de Batidas"] = {
208838,
219026,
219027,
219028,
219046,
333939,
},
["Ler"] = {
208841,
210401,
240226,
278436,
464912,
},
["Cenedril, Refletor do Ódio"] = {
208842,
},
["Entalhado no Tempo"] = {
208861,
210745,
},
["Orbe da Noite"] = {
208862,
},
["Deixar a Nascente da Noite"] = {
208863,
208865,
208866,
208867,
225485,
},
["Apply Phase"] = {
208864,
283273,
283533,
290887,
293978,
293979,
293981,
356700,
},
["Malevolência Sin'dorei"] = {
208868,
208871,
242690,
},
["Cria Vil Indisciplinada"] = {
208869,
208882,
},
["Sentidos Encantados"] = {
208874,
},
["Vinculação Rúnica"] = {
208876,
},
["Observação Fundamental"] = {
208878,
387035,
},
["Dádiva de Veri'thas"] = {
208881,
},
["Curar Petrificação"] = {
208883,
},
["Máscara Vodu do Caçador Sombrio"] = {
208884,
},
["Summon Time Elemental - Slow"] = {
208885,
209005,
211614,
},
["Summon Time Elemental - Fast"] = {
208886,
209007,
211616,
},
["Summon Time Elementals"] = {
208887,
},
["Regeneração do Caçador Sombrio"] = {
208888,
},
["Criar Pó da Traição"] = {
208889,
},
["Negação dos Meio-gigantes"] = {
208892,
},
["Kill Credit: Crossroads Portal #3"] = {
208894,
},
["Pisantes do Andatarde"] = {
208895,
},
["Encantamentos de Albavento"] = {
208896,
},
["Encantamentos de Alynflama"] = {
208897,
},
["Encantamentos de Driana"] = {
208898,
},
["Harpa"] = {
208900,
},
["Time Elemental Dies - Slow"] = {
208906,
209881,
},
["Algemas do Dessangramento de Mannoroth"] = {
208908,
},
["Raiva Revitalizante"] = {
208909,
},
["Laços Elétricos"] = {
208910,
208915,
208918,
208924,
208930,
209023,
},
["Time Elemental Dies - Fast"] = {
208911,
209882,
},
["Visão da Sentinela"] = {
208912,
208913,
},
["Change Mode - Time Elemental - Slow"] = {
208914,
},
["Change Mode - Time Elemental - Fast"] = {
208916,
},
["Joel Proxmap Debug"] = {
208919,
},
["Kill Credit: \"Delivering the Goods\" Objective 2"] = {
208921,
},
["Kill Credit: \"Delivering the Goods\" Objective 3"] = {
208922,
},
["Ruína Certeira"] = {
208927,
213394,
},
["Totem das Marés"] = {
208932,
209069,
233487,
},
["Ritos do Desafiante"] = {
208934,
},
["Ferimentos Calcinantes"] = {
208935,
222079,
372860,
},
["Nascente da Noite"] = {
208936,
217617,
},
["Nascimento das Chamas"] = {
208938,
},
["Caixa-de-céu de Astromante 1"] = {
208952,
},
["Caixa-de-céu de Astromante 2"] = {
208955,
},
["Boost 2.0 [All] - Begin Scenario"] = {
208956,
},
["Caixa-de-céu de Astromante 3"] = {
208957,
},
["Chamas Reveladoras"] = {
208958,
208959,
208960,
208961,
208962,
},
["Nevasca Reveladora"] = {
208965,
208966,
208967,
208968,
208969,
},
["Revistando"] = {
208973,
208974,
227067,
1243817,
},
["Energizar Brasa"] = {
208978,
208979,
211111,
},
["Raízes de Shaladrassil"] = {
208980,
233665,
},
["Nutrição de Shaladrassil"] = {
208981,
},
["Sacrifício de Loramus Talípedes"] = {
209002,
},
["Summon Valeera"] = {
209003,
},
["Conversation 1: Mayruna"] = {
209004,
},
["Lista de Fórmulas: Encantamentos de Mantos Avançados"] = {
209009,
},
["Kill Credit: Crossroads Portal #4"] = {
209010,
},
["Lista de Fórmulas: Mascotes Encantadas"] = {
209012,
},
["Lista de Fórmulas: Encantamentos de Anéis Avançados"] = {
209015,
},
["Estouro Vil Volátil"] = {
209019,
209024,
},
["Ataque Supressor"] = {
209027,
355637,
355638,
},
["Mudança de Camada de Tempo"] = {
209030,
},
["Vínculos de Terror"] = {
209032,
209034,
210449,
210451,
},
["Fortificação"] = {
209033,
213340,
213341,
307231,
389635,
389642,
390128,
390150,
},
["Insígnia dos Corvoforte"] = {
209041,
209043,
},
["Conversation 4: Solendra"] = {
209042,
},
["Conversation 3: Mythandros"] = {
209044,
},
["Conversation 2: Mardranel"] = {
209045,
},
["Consumição de Thal'kiel"] = {
209046,
211714,
211715,
211717,
},
["Owlkitten Perimeter (Spawn)"] = {
209048,
},
["Kill Credit: Crossroads Portal #5"] = {
209049,
},
["[DND] Start"] = {
209050,
},
["Portal Distorcido"] = {
209056,
209065,
},
["Ária de Aviana"] = {
209057,
},
["Despertar Brusco"] = {
209059,
281719,
},
["Summon Val'zuun"] = {
209060,
209830,
},
["PH - Marked Shot Always Hits Current Target"] = {
209061,
},
["Ventos de Hyjal"] = {
209062,
209430,
},
["Provocação de Aviana"] = {
209064,
227139,
},
["Portal para a Cidadela Sombrassangue"] = {
209066,
},
["Mortalha do Pesadelo Permite Interrupção"] = {
209079,
},
["Kill Credit: Crossroads Portal #6"] = {
209081,
},
["Golpe Violador"] = {
209082,
},
["Detonação Quixótica"] = {
209083,
209084,
209120,
},
["Perturbação Arcana"] = {
209085,
},
["Ping Echeyakee"] = {
209096,
},
["Kill Credit: Rescue Echeyakee"] = {
209100,
},
["Lascas de Pesadelo"] = {
209115,
},
["Kill Credit: Rescue Regthar Deathgate"] = {
209119,
},
["Subir uma Camada do Tempo"] = {
209123,
},
["Senhor do Medo"] = {
209127,
209142,
209148,
},
["Portão Infernal"] = {
209129,
211325,
211326,
},
["Comet Test"] = {
209131,
},
["Wave FX"] = {
209132,
},
["Summon Wave (Center)"] = {
209133,
},
["Cosmetic - Layline A"] = {
209137,
},
["Cometas"] = {
209141,
},
["Ataque Blecaute"] = {
209149,
},
["Illidari Stand: Jace Beam to Demon Ward"] = {
209151,
},
["Summon Wave (Left)"] = {
209155,
},
["Summon Wave (Right)"] = {
209156,
},
["Conspurcar Alma"] = {
209158,
},
["Scene: Enter Smolderon Throne"] = {
209159,
},
["Sopro de Serpente"] = {
209162,
211879,
211886,
272868,
272869,
285176,
285178,
},
["Tempo Desacelerado"] = {
209165,
240479,
306431,
347850,
358791,
361426,
361427,
377267,
},
["Tempo Acelerado"] = {
209166,
306427,
348062,
348171,
361428,
361429,
415089,
},
["Pego pela Onda"] = {
209167,
},
["Singularidade Expansiva"] = {
209168,
209169,
209170,
209171,
209172,
209174,
209186,
209187,
209433,
209500,
227794,
232974,
233009,
233010,
233011,
233012,
233013,
233064,
233065,
233066,
233067,
233068,
},
["Retaliação do Vigia"] = {
209173,
211984,
},
["Fantasia de Festa de Vertex"] = {
209175,
},
["Kill Credit: Crossroads Portal #7"] = {
209176,
},
["Runa Proibida"] = {
209182,
209183,
209189,
},
["Borrifo de Pilar"] = {
209184,
},
["Kill Credit: Rescue Tinkerer Sniggles"] = {
209185,
},
["Ferimentos com Maldição Vil"] = {
209190,
},
["Flag Daily Cooldown Tracking Quest"] = {
209197,
},
["Mod Aura Vision - Quest Zone-Specific 1"] = {
209198,
250328,
250332,
},
["Olho de Tyr"] = {
209202,
214856,
387174,
},
["Fantasia de Festa de Mariposa"] = {
209213,
},
["Fantasia de Festa de Zevra"] = {
209214,
},
["Tratar Febre"] = {
209215,
211353,
221988,
},
["Bastião da Verdade"] = {
209216,
},
["Julgamento Severo"] = {
209217,
},
["Consagração nas Chamas"] = {
209218,
379022,
},
["Vórtice Vil"] = {
209219,
},
["Defesa Inabalável"] = {
209220,
270531,
270532,
},
["PH Ao esquivar-se de um ataque, você gera Energia."] = {
209221,
209222,
},
["Espalhar as Sombras"] = {
209223,
},
["Determinação da Verdade"] = {
209224,
278076,
},
["Cruzado Íntegro"] = {
209226,
213570,
213571,
213572,
213573,
213574,
239293,
239294,
},
["End Cosmetic Combat Trigger"] = {
209227,
},
["Grilhões de Bryndaor"] = {
209228,
209232,
},
["Saído das Sombras"] = {
209240,
},
["Banir para Helheim"] = {
209241,
},
["Feixe Delfúrico"] = {
209242,
209244,
209246,
209248,
213716,
214278,
214295,
225654,
423628,
423634,
423635,
423636,
423746,
423771,
},
["Kill Credit: Defend Gold Road Tower"] = {
209243,
},
["Kill Credit: Rescue Erk"] = {
209253,
},
["Tampa de Chifre de Beber"] = {
209256,
391370,
},
["Vileza Incontida"] = {
209261,
},
["Caster Revamp - Precast Animation Test - Mage"] = {
209272,
},
["Caster Revamp - Precast Animation Test - Druid"] = {
209273,
},
["Caster Revamp - Precast Animation Test - Priest"] = {
209274,
},
["Caster Revamp - Precast Animation Test - Warlock"] = {
209275,
},
["Kilt Místico do Mestre Rúnico"] = {
209280,
209302,
},
["Signos Céleres"] = {
209281,
},
["Sacrifício do Justo"] = {
209285,
384820,
},
["Dungeon Workers Intro Rope"] = {
209286,
},
["Desgraça Negra"] = {
209288,
209294,
225898,
},
["Clarividente Nobambo"] = {
209289,
},
["Duplicar"] = {
209291,
209296,
209297,
1259171,
1259173,
1259174,
1259175,
},
["Eco Temporal"] = {
209292,
281328,
435263,
},
["Dispersão de Luz"] = {
209293,
},
["Fantasia de Festa de Fênix"] = {
209303,
},
["Camada de Gelo"] = {
209304,
},
["Aço Etéreo"] = {
209308,
},
["End Conversation"] = {
209310,
279115,
279117,
},
["Cordão da Infinidade"] = {
209311,
209316,
281263,
},
["Wave Event Intro Conversation"] = {
209312,
},
["Dungeon Workers Break Rope"] = {
209313,
209314,
},
["Consumição do Caos"] = {
209315,
209874,
243212,
250790,
1227351,
1255168,
},
["Cinzas Vis"] = {
209317,
209318,
449756,
},
["Purchase the Book Credit"] = {
209321,
},
["Feixe Carniceiro"] = {
209325,
209326,
},
["Verdades Dolorosas"] = {
209331,
209332,
209341,
},
["Névoa Amaldiçoada"] = {
209333,
209339,
},
["Boost 2.0 [Paladin|Ret] - Advanced Combat B - Watcher"] = {
209335,
},
["Boost 2.0 [Paladin|Ret] - Advanced Combat A - Watcher"] = {
209337,
},
["Absorver Alma"] = {
209342,
209343,
255517,
},
["Fel Orb Cosmetic"] = {
209344,
},
["Fel Orb Channel"] = {
209346,
},
["Worker Intro Convo"] = {
209347,
},
["Kill Credit: Defend Ratchet"] = {
209348,
},
["Boost 2.0 [Paladin+Priest] - Watch for Shield"] = {
209352,
},
["Boost 2.0 [Paladin+Priest] - On Shield"] = {
209353,
},
["Ilusões de Grandeza"] = {
209354,
},
["Large Blue Aura with Windfury Base"] = {
209355,
},
["Pura Magia"] = {
209359,
},
["Intro Sequence Trigger"] = {
209363,
},
["Convocar Val'kyr"] = {
209364,
209375,
417303,
417329,
417333,
},
["Spawn Cosmetics"] = {
209367,
214746,
217166,
217191,
217250,
240130,
245088,
249105,
263443,
295107,
297562,
301016,
302083,
345265,
346791,
},
["Golpe Claudicante"] = {
209370,
356234,
},
["Kill Credit: Rescue Wenikee Boltbucket"] = {
209373,
},
["Boss 01 Intro Convo"] = {
209374,
},
["Abstinência Fiel"] = {
209376,
},
["Shadowy Ghost Visual"] = {
209381,
211179,
213677,
226366,
231201,
250638,
251383,
259678,
295709,
312531,
312534,
},
["Windfury Totem Passive"] = {
209386,
},
["Corrupção Líquida"] = {
209387,
212855,
226471,
430179,
430183,
430186,
433067,
458017,
},
["Baluarte da Ordem"] = {
209388,
209389,
387740,
453043,
},
["Boss 01 Intro Ularogg Cast"] = {
209390,
},
["Kill Credit: Crossroads Portal #8"] = {
209391,
},
["Signo da Vinculação"] = {
209393,
319743,
},
["Boss 01 Intro Emerge"] = {
209394,
},
["Alma"] = {
209399,
283999,
291794,
323674,
413043,
},
["Ping Yowlon - Pushing the Boundaries"] = {
209401,
},
["Kill Credit: Defend Oil Rig"] = {
209403,
},
["Magia Seladora"] = {
209404,
},
["Intuição de Oneth"] = {
209405,
209406,
},
["Superconfiança de Oneth"] = {
209407,
},
["Event Trigger w/Validator"] = {
209408,
},
["Orbe do Ocaso"] = {
209410,
},
["Kill Credit - Arch-Desecrator Malithar"] = {
209411,
},
["Suprimir"] = {
209413,
257403,
334542,
334544,
334554,
334556,
334562,
338406,
},
["PH - Ferocious Bite Refreshes Rake/Thrash Duration Below 25%"] = {
209414,
},
["Startalon Summon w/Validator"] = {
209415,
},
["Mayruna Ping w/Validator"] = {
209416,
},
["Medicamento Crina Corrente"] = {
209418,
},
["Canalização Shivana"] = {
209419,
},
["Algemas Encharcadas do Peleverde"] = {
209420,
209423,
},
["Míssil de Canalização Shivana"] = {
209421,
},
["Summon Silverfang"] = {
209422,
},
["Dummy Ping Solendra and Mythandros"] = {
209424,
},
["Criar Almofariz e Pilão"] = {
209425,
},
["Launch Ghostship"] = {
209428,
},
["Ship Destroyed"] = {
209429,
},
["Caster Revamp - Precast Animation Test - Right"] = {
209431,
},
["Caster Revamp - Precast Animation Test - Left"] = {
209432,
},
["Mãos de Chamas"] = {
209435,
},
["Ciclone Sangrento"] = {
209436,
},
["Firework Launcher Anim Switcher"] = {
209437,
},
["Mãos Arcanas"] = {
209438,
},
["Glóbulo de Sangue"] = {
209439,
209440,
209446,
459379,
1300981,
},
["Recarga do Texto"] = {
209442,
},
["Infusão do Pesadelo"] = {
209443,
209444,
},
["Fel Fire Channel"] = {
209448,
},
["Cortador de Cabeças"] = {
209449,
260065,
},
["Braceletes Renomados do Rei Sol"] = {
209450,
},
["Habilidade Final de Kael'thas"] = {
209455,
},
["Cura do Globo"] = {
209456,
},
["Ser Pego por Grash"] = {
209457,
},
["dummy string ID"] = {
209458,
},
["Trabalhador Se Arrepende de Largar a Corda"] = {
209461,
},
["Um Contra Muitos"] = {
209462,
429637,
450988,
},
["Spawn Tentacles"] = {
209464,
},
["Sangue Inquieto"] = {
209466,
209467,
},
["Toque da Corrupção"] = {
209469,
},
["Óculus Instável"] = {
209470,
209475,
209486,
209491,
209503,
209505,
209506,
},
["Golpes Triturantes"] = {
209472,
},
["Impositor de Tyr"] = {
209474,
209478,
378285,
378286,
420426,
},
["Detonação Violenta"] = {
209477,
328986,
},
["Salão Aquático"] = {
209479,
},
["Poder de Thoradin"] = {
209480,
},
["Arpão Valarjar"] = {
209482,
209488,
},
["Avanço Tático"] = {
209483,
209484,
327832,
328334,
330961,
346528,
378951,
},
["Ser Pisado"] = {
209487,
},
["Olho Potencializado de Gul'dan"] = {
209489,
211107,
211132,
211152,
221728,
221731,
},
["Explorar a Fraqueza"] = {
209494,
383162,
},
["Espeto Medonho"] = {
209496,
},
["Espeto de Ferro Rebrilhante"] = {
209497,
},
["Espeto Consagrado"] = {
209498,
},
["Espeto de Chamas"] = {
209499,
},
["\"A Vilíquia\""] = {
209501,
},
["Choquinador"] = {
209502,
},
["Immolation Cosmetic"] = {
209504,
},
["Fibrila de Alma"] = {
209507,
},
["Fibrila Imaculada"] = {
209509,
},
["Marca Aqual"] = {
209510,
},
["Marca Straszan"] = {
209511,
},
["Energia Interrompida"] = {
209512,
224572,
227312,
},
["Verme Comendo Cadáver"] = {
209513,
},
["Navarogg Bloqueia a Passagem"] = {
209517,
},
["Artes Ancestrais do Tecelão da Névoa"] = {
209520,
233502,
},
["[DNT] Cup Throw Missile"] = {
209521,
},
["[DNT] Cup Throw Summon"] = {
209522,
},
["Sinalizando..."] = {
209523,
209524,
258830,
258831,
},
["Prisão Perpétua"] = {
209526,
209530,
209547,
},
["Anarquia"] = {
209527,
},
["Luz dos Titãs"] = {
209528,
209539,
209540,
378405,
378412,
},
["Summon Fel Tainted Blood"] = {
209529,
},
["Lookout Callout Convo"] = {
209531,
},
["Market Intro Convo"] = {
209536,
},
["Sinalizar para o Barco"] = {
209537,
},
["Paciência"] = {
209538,
},
["Toque de Zakajz"] = {
209541,
209933,
},
["Boost 2.0 [Hunter|Beast] - Advanced Combat A - Watcher"] = {
209542,
},
["Boost 2.0 [Hunter|Beast] - Advanced Combat B - Watcher"] = {
209543,
},
["Imolação Potencializada"] = {
209546,
},
["Vontade do Primeiro Rei"] = {
209548,
209553,
},
["Boss Death Conversation"] = {
209552,
},
["Concentração na Batalha"] = {
209554,
},
["Trigger Boros"] = {
209555,
},
["Periodic Skeleton Summon 1"] = {
209556,
},
["Periodic Skeleton Summon 2"] = {
209557,
},
["Conversation: Gryan Stoutmantle"] = {
209558,
209875,
209961,
209970,
210021,
210201,
214092,
214102,
217624,
217625,
217630,
217631,
217633,
217635,
217638,
217639,
217653,
217654,
217657,
217658,
217660,
217661,
217662,
217663,
},
["Medidas Defensivas"] = {
209559,
},
["Imbuir Bênçãos"] = {
209562,
209883,
},
["Estribos de Demonaço"] = {
209563,
209564,
233043,
},
["Sangue Corrompido de Zakajz"] = {
209566,
209567,
209569,
},
["Liberação Exotérmica"] = {
209568,
209571,
},
["Criar Pedra de Tahu"] = {
209570,
},
["Emote To Player Failure"] = {
209575,
},
["Use - Correct Grave"] = {
209576,
},
["Alcance de Strom'kar"] = {
209579,
209732,
209733,
},
["Debug Speed Boost"] = {
209581,
},
["Worm Approach Convo"] = {
209582,
},
["Chá da Concentração Zen"] = {
209584,
468430,
},
["Kill Credit: \"Estate Jewelry: Fascinating Fascinators\""] = {
209585,
},
["Summon Helhound"] = {
209586,
},
["Tempo Comprimido"] = {
209590,
209591,
209594,
},
["Temporálise"] = {
209595,
209596,
209623,
},
["Estouro Confluente"] = {
209597,
209598,
209599,
},
["Lorde Vil"] = {
209600,
209601,
212292,
},
["Surto de Lâmina"] = {
209602,
209613,
209667,
211335,
211337,
},
["Aro de Opala da Rainha"] = {
209603,
209606,
209609,
},
["Pingente de Opala da Rainha"] = {
209604,
209607,
209610,
},
["Elo Rubiscuro"] = {
209605,
209608,
209611,
},
["Imagem do Vento"] = {
209614,
},
["Ablação"] = {
209615,
211887,
},
["Armadura Arrebentada"] = {
209619,
},
["Recursão"] = {
209620,
209621,
},
["Psicose do Pesadelo"] = {
209622,
},
["Boss 03 Intro Mystic Cast"] = {
209625,
},
["Revelar Akaari"] = {
209626,
},
["Summon Creep Area Trigger"] = {
209627,
209631,
209734,
209735,
209880,
209889,
209916,
209917,
210178,
210179,
210404,
210405,
211806,
216126,
216127,
219165,
232868,
234690,
234691,
264691,
272750,
272751,
281849,
300118,
300119,
312475,
312476,
326000,
326001,
351051,
351052,
},
["Borrasca Perfurante"] = {
209628,
209630,
209671,
209675,
210534,
},
["Boss 03 Intro Convo"] = {
209629,
},
["Viajar para Dalaran"] = {
209633,
209634,
},
["Inquisidor"] = {
209637,
212293,
},
["Conversation - Tomb Corruption - Precast"] = {
209638,
},
["Conversation - Pummeling Tendrils"] = {
209639,
},
["Conversation - Pummeling Tendrils - Precast"] = {
209640,
},
["Boss 03 Intro Emerge"] = {
209641,
},
["Boss 03 Intro Eats Mystic"] = {
209642,
},
["Boia de Pedra de Meridiano"] = {
209645,
},
["Summon Orik 1"] = {
209652,
},
["Summon Orik 2"] = {
209653,
},
["Summon Orik 3"] = {
209654,
},
["Summon Tahu 1"] = {
209655,
},
["Summon Tahu 2"] = {
209656,
},
["Summon Tahu 3"] = {
209657,
},
["Trituração em Massa de Aethril"] = {
209658,
},
["Trituração em Massa de Folha-de-sonho"] = {
209659,
},
["Trituração em Massa de Flor-de-raposa"] = {
209660,
},
["Trituração em Massa de Fjarnskaggl"] = {
209661,
},
["Trituração em Massa de Rosa Luz-estelar"] = {
209662,
},
["Summon Gorvold 1"] = {
209663,
},
["Trituração em Massa de Maltevil"] = {
209664,
},
["Summon Gorvold 2"] = {
209665,
},
["Summon Gorvold 3"] = {
209666,
},
["Eu sou Sharas'dal, o Cetro dos Mares."] = {
209668,
},
["Consertando o Filtro - Levar Bebidas e Tecidos"] = {
209669,
},
["Kill Credit: \"Estate Jewelery: A Braggart's Brooch\""] = {
209673,
},
["Voragem Cortante"] = {
209676,
209678,
209741,
209742,
214980,
214985,
},
["Conversation - Ghost Vrykul Ritual"] = {
209680,
},
["Navarogg Desce pelo Buraco"] = {
209682,
},
["Sharas'dal, o Cetro dos Mares"] = {
209684,
209685,
},
["Kill Credit: Galius Miremoore"] = {
209686,
},
["DH_Template_Basic"] = {
209688,
},
["Druida da Garra"] = {
209690,
215200,
215202,
215203,
439460,
},
["Exosqueleto Cromático"] = {
209691,
},
["Alvoroço!"] = {
209694,
209697,
210972,
263571,
1251429,
},
["Confissão Forçada"] = {
209695,
328330,
328331,
},
["Boss 04 Intro Convo"] = {
209698,
},
["Boss 04 Defeated Convo"] = {
209702,
},
["Vrykul Ghost Scene"] = {
209705,
},
["Vínculo de Astúcia"] = {
209712,
209713,
},
["Invisível."] = {
209714,
212229,
212230,
},
["Vínculo de Crueldade"] = {
209717,
209719,
},
["Vínculo de Chamas"] = {
209722,
209723,
},
["Summon Nightmare Squirrel"] = {
209724,
},
["Complete Scene - Vrykul Ghost Scene"] = {
209726,
},
["Protetor do Bosque"] = {
209730,
209731,
},
["Summon Boros"] = {
209737,
209845,
},
["Akaari Empowerment FX"] = {
209739,
},
["Aura de Luniscante"] = {
209740,
209746,
},
["Portal Home Conversation"] = {
209743,
},
["Chamas Repositoras"] = {
209744,
209745,
},
["Esboroar"] = {
209755,
209757,
209764,
209768,
},
["Tomo Vil"] = {
209756,
211082,
},
["Purificando..."] = {
209765,
209767,
234079,
234080,
},
["Mordida do Gorjavil"] = {
209782,
209783,
209784,
209786,
220901,
426591,
426592,
426593,
1269217,
1269674,
1309274,
1309309,
},
["Flecha Congelante"] = {
209789,
209790,
},
["T.N.T."] = {
209793,
},
["Ping NPCs for Defeat"] = {
209796,
},
["Presas do Devorador"] = {
209809,
209810,
209816,
209817,
209818,
209819,
},
["Arcane Shield State (Pink)"] = {
209811,
},
["Ping Azuregos"] = {
209821,
},
["Pisar em Aranita"] = {
209829,
246449,
311575,
},
["Arcane Web Beam (Boss)"] = {
209833,
},
["Arcane Web Beam (Trash)"] = {
209834,
},
["Alma de Akaari"] = {
209835,
209836,
209837,
212204,
},
["Difusão Queimante"] = {
209839,
},
["Boros Chega"] = {
209844,
},
["Salva de Sincelos"] = {
209846,
209847,
209848,
210996,
211001,
211003,
},
["Cancel Boros"] = {
209850,
},
["Ferida Necrótica"] = {
209858,
223929,
233409,
356528,
357610,
458212,
},
["Pluma Vulcânica"] = {
209860,
209861,
209862,
357707,
357708,
371789,
},
["Força da Gravidade"] = {
209863,
209864,
209865,
209866,
},
["Boss Emote"] = {
209873,
216346,
246841,
250485,
},
["Cristais de Vagonete da Mina"] = {
209876,
},
["Doug Test - Teleport"] = {
209877,
},
["Custom AI - Player Aura"] = {
209878,
},
["Criar Cabelo de Hadggar"] = {
209886,
},
["Travessa Masculina"] = {
209887,
216452,
},
["Corredor de Entrada"] = {
209888,
},
["Abandon Quest - Prot Paladin"] = {
209890,
209891,
},
["Summon Active Vessel"] = {
209894,
},
["Force Cast Summon Vessel"] = {
209896,
},
["Interagir com Fofoca"] = {
209897,
},
["Máscara de Serviçal"] = {
209898,
},
["Travessa Feminina"] = {
209901,
216450,
},
["Sacrifício do Fanático"] = {
209902,
209906,
},
["Fixar Grash"] = {
209903,
},
["Despawn Nightmares"] = {
209909,
},
["Matéria-prima de Pesadelos"] = {
209915,
},
["Rachador de Magma"] = {
209920,
209921,
209926,
209930,
216368,
},
["Canalizando Pesadelo"] = {
209925,
},
["Pesadelo Rastejante"] = {
209928,
},
["Glóbulos d'Água"] = {
209929,
209931,
209935,
209937,
209938,
209939,
209998,
},
["Conjurar Glóbulos d'Água"] = {
209934,
},
["Pegada do Pesadelo"] = {
209941,
212240,
},
["Move os Aliados para fora dos Glóbulos d'Água"] = {
209942,
},
["Scenario - Summon Orik 1"] = {
209943,
},
["Summon Lespin"] = {
209944,
},
["Scenario - Summon Orik 2"] = {
209945,
},
["Scenario - Summon Orik 3"] = {
209946,
},
["Revolta de Rana"] = {
209949,
},
["Scenario - Summon Cato 1"] = {
209952,
},
["Scenario - Summon Cato 2"] = {
209953,
},
["Scenario - Summon Cato 3"] = {
209954,
},
["Summon Lespin Flunky 1"] = {
209955,
},
["Summon Lespin Flunky 2"] = {
209956,
},
["Forma de Viagem: Cervo"] = {
209959,
},
["Libertando Sylendra"] = {
209962,
},
["Colisão com Parede de Cristal"] = {
209963,
209964,
},
["Spawn Blood"] = {
209965,
209966,
},
["Pulso Ablativo"] = {
209971,
},
["Explosão Arrebatadora"] = {
209973,
211799,
},
["Segurando Taça de Vinho"] = {
209976,
},
["Examinar Altar de Malorne"] = {
209977,
},
["Summon Broll Bearmantle"] = {
209978,
210183,
},
["Controlar Pensamentos"] = {
209983,
},
["Summon Demon"] = {
209986,
210077,
},
["Pó de Mana Preparado"] = {
209988,
},
["Palavra de Poder: Expiação"] = {
209990,
},
["Exit Elevator (Cancel Scene)"] = {
209992,
},
["Cancel Execute Bar"] = {
209996,
},
["Sentar na Cadeira"] = {
210001,
210518,
271243,
279054,
},
["Espinhos Afiados"] = {
210003,
464739,
},
["General Trigger 46 to Hunter NPCs"] = {
210006,
},
["Elixir de Meridiano Fortificado"] = {
210007,
},
["General Trigger 98 to Boss"] = {
210009,
},
["Maintain Boros"] = {
210010,
},
["Ativar Boros"] = {
210011,
},
["Salvação das Alturas"] = {
210016,
},
["Orbe das Épocas"] = {
210022,
210023,
210024,
210275,
210577,
210578,
210581,
210582,
210588,
210589,
210591,
210592,
211618,
213739,
213955,
213956,
225655,
228944,
228949,
1261444,
},
["Scenario - Summon Orik 1a"] = {
210036,
},
["Scenario - Summon Cato 1a"] = {
210043,
},
["Azshara's Power - Abandon Teleport"] = {
210044,
},
["Azshara's Power - Abandon"] = {
210045,
},
["Boost 2.0 [Warlock|Aff] - Advanced Combat A - Watcher"] = {
210051,
},
["Boost 2.0 [Warlock|Aff] - Advanced Combat B - Watcher"] = {
210052,
},
["Bênção de Proteção Maior"] = {
210054,
210059,
},
["Set Self to Slumbering Nightmare Phase"] = {
210058,
},
["NPCs Jumps Down Hole of Dungeon Intro"] = {
210061,
},
["Substituir Insígnia"] = {
210062,
},
["Player Cleared"] = {
210063,
},
["Entrar no Salão das Sombras"] = {
210064,
212422,
},
["Teleporte: Terras Agrestes"] = {
210066,
},
["Manawraith Cosmetic Channel"] = {
210069,
},
["Boost 2.0 [Warlock] - Pause Regen & Burn Mana"] = {
210070,
},
["_JKL - Live update crash test"] = {
210071,
},
["_JKL - live update crash test 2"] = {
210072,
},
["Teleporte: Feralas"] = {
210073,
},
["Energia Ancestral"] = {
210075,
},
["Pular Teleporte de Chegada Voando"] = {
210076,
},
["Remover Selo de Ysondra"] = {
210078,
},
["Jorach Evocado"] = {
210082,
},
["Sinalizador da Vovó"] = {
210084,
},
["Before We're Overrun: Doom Commander Beliash Dies 01"] = {
210087,
},
["Before We're Overrun: Taking Power 02"] = {
210091,
},
["Ping Illidari"] = {
210096,
},
["Chave da Porta da Cela"] = {
210097,
},
["Jace Darkwaver Credit"] = {
210098,
},
["General Trigger 10 to Allies"] = {
210100,
},
["Hidden No More: Fel Lord Caza Dies 01"] = {
210101,
},
["Mercadorias"] = {
210106,
211129,
352123,
},
["Hidden No More: Taking Power 02"] = {
210107,
},
["General Trigger 16 to Allies"] = {
210111,
},
["Arrebanhando"] = {
210113,
},
["Emperor's Gift - Abandon"] = {
210114,
},
["Emperor's Gift - Abandon Teleport"] = {
210115,
},
["Trituração em Massa de Sementes de Yseralina"] = {
210116,
},
["Shadowy Ghost Visual V2"] = {
210118,
},
["Dummy Cone of Cold"] = {
210120,
},
["Examinar Pista 2"] = {
210123,
},
["Dummy Frostbolt"] = {
210127,
},
["Lanterna Chamejante"] = {
210129,
211095,
},
["Reanimação"] = {
210130,
210141,
210158,
228104,
234199,
323753,
323892,
328977,
346631,
410266,
1257716,
1257728,
1257729,
},
["Investida Atropelante"] = {
210131,
272272,
277530,
288518,
1255712,
1256086,
1257330,
1299674,
1299675,
1299676,
1299677,
1299679,
},
["Guarda Fiel"] = {
210132,
210133,
399295,
406385,
406395,
1268904,
},
["Mãos Eólicas"] = {
210140,
},
["Xavius Segurando as Lágrimas"] = {
210142,
},
["Footprints: Invisible"] = {
210149,
},
["Desgraça Tóxica"] = {
210150,
210159,
210164,
210166,
217828,
217851,
224719,
},
["Varredura Mortal"] = {
210152,
210153,
210155,
334107,
393054,
393055,
},
["Footprints: See Aura"] = {
210163,
},
["Criar Bebida Lunastre"] = {
210169,
},
["Kill Credit: Choose a Sixth"] = {
210174,
210175,
},
["Sair do Salão das Sombras"] = {
210176,
212425,
},
["Escudo com Espetos"] = {
210177,
213512,
277505,
},
["Reformando o Concílio"] = {
210181,
},
["Especial da Chama Azul"] = {
210182,
},
["Summon Rana Greathoof"] = {
210185,
210186,
},
["Abandonar Escolha"] = {
210188,
},
["Asas da Legião"] = {
210189,
},
["Forma do Caos 4"] = {
210196,
},
["Forma do Caos 3"] = {
210197,
},
["Forma do Caos 2"] = {
210198,
},
["Forma do Caos 1"] = {
210199,
},
["Fedor Imundo"] = {
210202,
},
["Insanity Level 1"] = {
210203,
},
["Insanity Level 2"] = {
210204,
},
["Infested Mind - Immunity Aura"] = {
210207,
},
["Summon Nightwatcher"] = {
210208,
210209,
210210,
210211,
},
["Apagar Glifo"] = {
210212,
},
["Cosmetic - Tahu Spirit Channeling"] = {
210218,
},
["Conversation: Ritssyn's Speech"] = {
210221,
},
["Aplaudir"] = {
210224,
216474,
241842,
248806,
387703,
418836,
419063,
436796,
453793,
453801,
453807,
466499,
1266754,
},
["General Trigger 15 to Allies"] = {
210225,
},
["Últimos Ritos"] = {
210226,
210321,
210322,
218425,
218604,
245610,
245622,
304129,
1259482,
1259483,
1264234,
},
["Descarga de Pesadelo"] = {
210227,
210234,
210236,
},
["Presas Pingando"] = {
210228,
210229,
269788,
},
["Perdurar"] = {
210238,
},
["Teleporte para Ulduar"] = {
210240,
292589,
},
["Teia da Dor"] = {
210242,
210245,
210254,
215288,
215300,
215303,
215307,
218656,
233485,
},
["Conversation: Golarb's Speech"] = {
210244,
},
["Segurar Kaya"] = {
210246,
},
["Despawn All Followers"] = {
210247,
},
["Desativar Sinalizador"] = {
210253,
},
["Bênção do Santuário"] = {
210256,
},
["Paralisia do Caos"] = {
210258,
},
["General Trigger 20 to Allies"] = {
210259,
},
["Crescimento Arcano"] = {
210260,
388818,
},
["Soar Alarme"] = {
210261,
},
["Morte Pesadelar"] = {
210262,
},
["Corrupção Manifesta"] = {
210264,
},
["Misturar Corante"] = {
210267,
},
["Boss Reveal Scene: Prot Paladin"] = {
210269,
},
["Pergaminho Encharcado"] = {
210270,
211087,
},
["Cancel/Complete Scene - Prot Paladin Boss Reveal"] = {
210271,
},
["Salvaguardas Antigas"] = {
210272,
226021,
227115,
227116,
302664,
},
["Pó Travajunta"] = {
210274,
210276,
210381,
},
["Céu de Pesadelo"] = {
210278,
},
["Pesadelos Rastejantes"] = {
210279,
210280,
},
["Início da Aranha"] = {
210284,
},
["Summon Nightmare Horror"] = {
210289,
},
["Espinheiras do Pesadelo"] = {
210290,
210311,
210312,
210315,
210316,
210331,
210337,
225808,
},
["Spider Transform"] = {
210292,
},
["Bird Transform"] = {
210293,
},
["Favorecimento Divino"] = {
210294,
210303,
460422,
1270916,
},
["Cycle Insanity"] = {
210297,
},
["Boost 2.0 [Hunter|Beast] - Set CD for BW for practice"] = {
210298,
},
["Voidform Base"] = {
210299,
},
["Um círculo intacto - Abandonar Teleporte"] = {
210300,
},
["Um círculo intacto - Abandonar"] = {
210301,
},
["Enxame de Espinheiras"] = {
210302,
},
["Carregar os Feridos"] = {
210304,
},
["Megacanalização de Gelo"] = {
210306,
},
["Forma de Alanegra"] = {
210308,
},
["Transformar Dissolução"] = {
210309,
},
["Golden Ghost Visual V2"] = {
210310,
},
["Transe do Crepúsculo"] = {
210313,
},
["Vingança Primária"] = {
210318,
},
["Beemote da Maré Morto"] = {
210325,
},
["Forma Aracnídea"] = {
210326,
},
["Rastejante de Teia"] = {
210327,
210644,
},
["Desfigurar"] = {
210329,
210330,
},
["Glifo da Fera Camaleônica"] = {
210333,
225532,
},
["A Fera Camaleônica"] = {
210334,
},
["Espinhos Medonhos"] = {
210340,
210342,
210601,
},
["Florescer Outonal"] = {
210343,
},
["Receita: Glifo das Chamas Crepitantes"] = {
210344,
},
["Aura de Espinhos Medonhos"] = {
210346,
},
["Summon Mana Kitten"] = {
210348,
},
["Seguidora: Zen'tabra"] = {
210349,
},
["Seguidor: Naralex"] = {
210350,
},
["Seguidor: Broll Mantursino"] = {
210351,
},
["Seguidora: Sylendra Verdecanto"] = {
210352,
},
["Join the Party - Jace"] = {
210353,
},
["Seguidor: Asaluz"] = {
210354,
},
["Seguidora: Mylune"] = {
210355,
},
["Seguidor: Hamuul Runa Totem"] = {
210356,
},
["Seguidor: Remulos"] = {
210357,
},
["Retornar a Dalaran"] = {
210358,
210359,
210360,
211980,
213022,
},
["General Trigger 99 to Allies"] = {
210364,
211697,
},
["Invisibilidade?"] = {
210365,
},
["Lançamento inicial de transformação em pássaro"] = {
210366,
},
["Pegar Aranita"] = {
210367,
},
["Escuridão antes da Aurora"] = {
210378,
210391,
},
["Ofensiva da Luz"] = {
210379,
212629,
},
["Tormento Permeliativo"] = {
210382,
210384,
210386,
210387,
210406,
210409,
210445,
210456,
210458,
211258,
211259,
211260,
211261,
225653,
},
["Siga-me, Doce Criaturinha"] = {
210389,
210390,
},
["Summon Withered Captive"] = {
210392,
},
["Summon Faerie Dragon"] = {
210393,
},
["Frasco Envenenado"] = {
210397,
},
["Retirando Flecha..."] = {
210402,
},
["Transformar Zeryxia"] = {
210403,
},
["Return of the Light - Abandon Teleport"] = {
210419,
},
["Summon Anarys Actor Female"] = {
210420,
},
["Mal-preparado"] = {
210421,
},
["Return of the Light - Abandon"] = {
210424,
},
["Elixir do Sonho de Ysera"] = {
210427,
},
["Teleporte: Trono do Crepúsculo"] = {
210431,
},
["Summon Anarys Actor Male"] = {
210432,
},
["Teleporte: Profundezas do Crepúsculo"] = {
210434,
},
["Chamar Vigia-noite Alerta"] = {
210435,
},
["Chamar Vigia-noite Despreparado"] = {
210436,
},
["Stop Gul'dan!: Crusher Dies 01"] = {
210439,
},
["Evocar PNJ"] = {
210441,
210620,
212664,
217285,
316409,
339110,
340044,
},
["Muln Terrafúria"] = {
210443,
},
["End of Phase 2"] = {
210457,
},
["Stop Gul'dan!: Taking Power 02"] = {
210461,
},
["Ajudar Jace"] = {
210468,
},
["Ativar Cristal"] = {
210469,
},
["heal10"] = {
210470,
},
["Objective 2 Complete"] = {
210474,
},
["Start Phase 3"] = {
210475,
},
["Mestre da Fuga"] = {
210476,
},
["Join the Party - Boja"] = {
210481,
212214,
},
["Forged in Fire: Immolanth Dies 01"] = {
210483,
},
["Forged in Fire: Taking Power 02"] = {
210486,
},
["Between Us and Freedom: Bastillax Dies 01"] = {
210493,
},
["Between Us and Freedom: Bastillax Dies 02"] = {
210496,
},
["Between Us and Freedom: Taking Power 02"] = {
210500,
},
["Poder Demoníaco"] = {
210508,
265273,
281870,
1276788,
},
["Marksman Temp Quiver Passive"] = {
210509,
},
["Holy Paladin Temp Libram Passive"] = {
210510,
},
["Objective 3 Boss Slain Convo"] = {
210511,
},
["Phase 3 - Boss Defeated"] = {
210512,
},
["Summon Moon Guard Captive"] = {
210513,
},
["Ativar Objeto Vil"] = {
210514,
},
["Captura de Mana"] = {
210516,
},
["Summon Anarys Quest Boss Male"] = {
210521,
},
["Summon Anarys Quest Boss Female"] = {
210522,
},
["Energizar Guardião"] = {
210523,
},
["Envenenado!"] = {
210524,
},
["Pode Erguer Copo"] = {
210531,
},
["Convoque os Vigias da Noite"] = {
210543,
210554,
},
["Ping for Anarys Male"] = {
210545,
},
["Epocheric Orb Falloff"] = {
210546,
},
["Asa Cortante"] = {
210547,
210553,
212842,
212853,
222140,
222142,
222143,
228743,
232747,
317908,
319275,
},
["Condition Aura"] = {
210548,
212732,
328044,
329045,
333934,
338281,
342029,
342030,
},
["Ritual da Natureza Selvagem"] = {
210552,
},
["Instintos Aguçados"] = {
210557,
},
["Create Shipment - Troop - Warlock - Acolyte - Black Harvest Initiate"] = {
210560,
},
["Construir Tropa - Bruxo A - Acólitos da Colheita Negra"] = {
210562,
},
["Create Shipment - Troop - Warlock - Imp - Imp"] = {
210565,
},
["Build Troop - Imp - Imp"] = {
210566,
},
["Construir Tropa - Demônios Guardas Vis"] = {
210567,
},
["Criar Carregamento - Tropa - Bruxo - Demônios Guardas Vis"] = {
210568,
239376,
},
["Presas de Navalha"] = {
210570,
},
["Poder Feral"] = {
210571,
},
["Energia de Ashamane"] = {
210579,
210583,
},
["Ping for Anarys Female"] = {
210587,
},
["Rasgar a Carne"] = {
210593,
},
["Anarys Guardian Aura"] = {
210596,
},
["Limpeza de Primavera"] = {
210598,
},
["Click Me Cosmetic"] = {
210599,
},
["Reforçado"] = {
210600,
409463,
410951,
1278773,
1291104,
1309499,
},
["Chamarés do Pretoriano"] = {
210604,
},
["Varrer Pátio"] = {
210605,
},
["Concentrador de Jonat, o Ancião"] = {
210606,
},
["Concentração de Jonat"] = {
210607,
},
["Canções de Guerra"] = {
210608,
210653,
},
["Pesadelos Destrutivos"] = {
210617,
210619,
216757,
},
["Portal Esmeralda"] = {
210625,
},
["Canções de Paz"] = {
210626,
210654,
},
["Canções da Legião"] = {
210628,
210656,
},
["Determinação Resoluta de Muze"] = {
210632,
},
["Martelada de Unha"] = {
210635,
},
["Raízes Endurecidas"] = {
210638,
},
["Maestria Totêmica"] = {
210643,
226772,
262395,
333925,
},
["Ruína Arcana"] = {
210645,
},
["Discurso de Malorne"] = {
210647,
},
["Tempestece"] = {
210648,
},
["Proteção de Ashamane"] = {
210650,
210655,
213557,
214274,
},
["Totem de Brasa"] = {
210657,
210658,
262398,
262399,
},
["Totem do Vento Favorável"] = {
210659,
210660,
262400,
262401,
},
["Fluxo Instável"] = {
210662,
232072,
},
["Falcoruja do Norte"] = {
210665,
},
["Ekospectro, Criador de Mundos"] = {
210667,
},
["Filhote de Coruja Guardiã"] = {
210669,
},
["Olho Extinto"] = {
210671,
},
["Olho Odioso"] = {
210672,
},
["Olho da Inquisição"] = {
210673,
},
["Dragonetinho Onírico"] = {
210674,
},
["Dragonetinho Apavorante"] = {
210675,
},
["Surra Sombria"] = {
210676,
210686,
210687,
1264485,
},
["Geleia do Cano de Esgoto"] = {
210677,
},
["Porquinho Escarpacosta"] = {
210678,
},
["Porquinho Marrom"] = {
210679,
},
["Porquinho Preto"] = {
210680,
},
["Porquinho Taumatúrgico"] = {
210681,
},
["Alarmobô"] = {
210682,
},
["Imitação de Blingtron"] = {
210683,
},
["Fixate Random Target"] = {
210685,
210744,
210746,
},
["Cria Vermelha"] = {
210690,
},
["Cria do Meridiano"] = {
210691,
},
["Cria Roxa"] = {
210692,
},
["Cria Amarela"] = {
210693,
},
["Filhote de Chifrancião"] = {
210694,
},
["Val'kyr Filha do Sol"] = {
210695,
},
["Serpim Tonquinho"] = {
210697,
},
["Bezerro Celestial"] = {
210698,
},
["Filhote de Morcevil"] = {
210699,
},
["Corginho"] = {
210701,
},
["Mordida de Ashamane"] = {
210702,
},
["Estrangulamento Sombrio"] = {
210703,
},
["Rasgar de Ashamane"] = {
210705,
},
["Ping Shae"] = {
210708,
},
["Algifúria"] = {
210714,
462816,
462818,
},
["Julgamento Sagrado"] = {
210715,
210718,
246973,
253806,
},
["Frenesi de Ashamane"] = {
210722,
210723,
214843,
217363,
217364,
},
["Ritual da Desvinculação"] = {
210724,
210763,
210768,
214953,
},
["Toque dos Magos"] = {
210725,
210824,
210833,
321507,
343215,
},
["Marca de Aluneth"] = {
210726,
211056,
211076,
211088,
214849,
224968,
},
["Retaaaaaardaar"] = {
210730,
210732,
},
["T'uure"] = {
210733,
210734,
},
["Phase 2 - Crystal Destroyed"] = {
210735,
},
["Boost 2.0 [Shaman|Ele] - Advanced Combat A - Watcher"] = {
210736,
},
["Boost 2.0 [Shaman|Ele] - Advanced Combat B - Watcher"] = {
210737,
},
["Introdução"] = {
210739,
},
["Tempestade Estática"] = {
210747,
210748,
210749,
},
["Aspecto da Raposa"] = {
210751,
1219162,
1223907,
},
["Aspecto do Falcodrago"] = {
210752,
},
["Aspecto do Macaco"] = {
210753,
435533,
},
["Aspecto da Víbora"] = {
210754,
},
["Aspecto da Águia de Ferro"] = {
210759,
},
["Invólucro do Pesadelo"] = {
210766,
},
["Warm Up For Holy Paladin Acquisition Scenario"] = {
210769,
},
["Ritual das Marés"] = {
210773,
210876,
},
["Abandon Quest - Holy Paladin"] = {
210779,
210784,
},
["Pesadelo Suprassombrio"] = {
210780,
210786,
},
["Reconstituição Negra"] = {
210781,
},
["Sombras Revolventes"] = {
210792,
210850,
210863,
210864,
210877,
214434,
221869,
316632,
316642,
316644,
316645,
316647,
316648,
316652,
341629,
342015,
},
["Trovão Nascente"] = {
210804,
},
["Luz de T'uure"] = {
210807,
},
["Anomalia Temporal!"] = {
210808,
371736,
},
["Water Aura"] = {
210809,
},
["Receita: Trituração em Massa de Sementes de Yseralina"] = {
210810,
},
["Receita: Trituração em Massa de Aethril"] = {
210811,
},
["Receita: Trituração em Massa de Folha-de-sonho"] = {
210812,
},
["Receita: Trituração em Massa de Flor-de-raposa"] = {
210813,
},
["Receita: Trituração em Massa de Fjarnskaggl"] = {
210814,
},
["Receita: Trituração em Massa de Rosa-da-luz-estelar"] = {
210815,
},
["Receita: Trituração em Massa de Maltevil"] = {
210816,
},
["Summon Ladder"] = {
210821,
},
["Terremoto de Ritual das Marés"] = {
210823,
},
["Final Boss Defeated Convo"] = {
210828,
},
["Pesca da Legião"] = {
210829,
271672,
271673,
},
["Final Boss Convo Complete"] = {
210834,
214499,
},
["Reativando"] = {
210836,
210841,
237220,
241313,
311031,
311032,
384045,
1235818,
1240165,
},
["Bem em Cima"] = {
210837,
},
["Generic Solo Experience Confirmation Dialogue"] = {
210839,
},
["Profanação de Razelikh"] = {
210840,
337544,
},
["Ping Ly'leth 03"] = {
210843,
},
["Osso Recolocado"] = {
210849,
211926,
221991,
},
["Criar Carregamento - Tropa - Mago - Aprendiz"] = {
210851,
},
["Clâmides de Áquerus"] = {
210852,
210862,
},
["Ataque Elemental"] = {
210853,
},
["Concentração da Proteção da Serpente"] = {
210855,
247571,
},
["Proteção da Serpente de Vol'jin"] = {
210858,
},
["Ferida Vil"] = {
210860,
},
["Germinando"] = {
210861,
},
["Brafoneiras do Mestre de Runas"] = {
210867,
},
["Texto Invocativo"] = {
210871,
210872,
},
["Pulso Carregado"] = {
210875,
355584,
},
["Construir Tropa - Elementais da Água Magos"] = {
210878,
},
["Construir Tropa - Aprendiz de Mago"] = {
210881,
},
["Build Troop - Mage C"] = {
210882,
},
["Construir Tropa - Cavaleiro da Morte - Carniçais"] = {
210883,
},
["Construir Tropa - Cavaleiro da Morte - Cavaleiros de Ébano"] = {
210884,
},
["Build Troop - Death Knight C"] = {
210885,
},
["Construir Tropa - Caçador de Demônios - Guerreiros Grislíngua"] = {
210886,
},
["Construir Tropa - Adepto Illidari Caçador de Demônios"] = {
210887,
},
["Build Troop - Demon Hunter C"] = {
210888,
},
["Construir Tropa - Dríades Druidesas"] = {
210889,
},
["Construir Tropa - Druida da Garra"] = {
210890,
},
["Berrante de Jale"] = {
210891,
210983,
},
["Construir Tropa - Druidas Guardiões do Bosque"] = {
210892,
},
["Construir Tropa - Caçadores Arqueiros"] = {
210893,
},
["Construir Tropa - Caçadores Rastreadores"] = {
210894,
},
["Build Troop - Hunter C"] = {
210895,
},
["Construir Tropa - Paladinos Escudeiros do Punho de Prata"] = {
210898,
},
["Construir Tropa - Paladinos Cavaleiros do Punho de Prata"] = {
210899,
},
["Build Troop - Paladin C"] = {
210900,
},
["Construir Tropa - Sacerdote - Acólitos"] = {
210901,
},
["Construir Tropa - Sacerdote - Zelotes"] = {
210902,
},
["Build Troop - Priest C"] = {
210903,
},
["Construir Tropa - Ladino - Bandoleiros"] = {
210904,
},
["Construir Tropa - Ladino - Piratas"] = {
210905,
},
["Build Troop - Rogue C"] = {
210906,
},
["Build Troop - Shaman A - Earthcallers"] = {
210907,
},
["Create Garrison and Confirm Solo Experience Package"] = {
210908,
},
["Construir Tropa - Xamã - Elementais Menores"] = {
210909,
},
["Construir Tropa - Xamã C - Ascendentes"] = {
210910,
},
["Construir Tropa - Guerreiro - Aspirante a Valarjar"] = {
210911,
},
["Construir Tropa - Guerreiro - Damas Escudeiras"] = {
210912,
},
["Rastro de destruição"] = {
210913,
210916,
},
["Build Troop - Warrior C"] = {
210914,
},
["Criar Carregamento - Tropa - Mago - Elementais da água"] = {
210915,
},
["Raízes Coligadas"] = {
210921,
210946,
},
["Caminho dos Shado-Pan"] = {
210924,
},
["Tratando"] = {
210925,
210926,
381536,
},
["Ataque Furtivo"] = {
210929,
212428,
},
["Sorte de Cervejeiro"] = {
210930,
},
["Olhar do Pesadelo"] = {
210931,
219030,
219031,
},
["Coração de Sombra"] = {
210932,
212352,
212458,
},
["Ira de Odyn"] = {
210935,
210937,
211316,
211393,
353012,
354128,
},
["Create Shipment - Troop - Mage - C"] = {
210936,
},
["Criar Carregamento - Tropa - Cavaleiro da Morte - Carniçais"] = {
210938,
},
["Criar Carregamento - Tropa - Cavaleiro da Morte - Cavaleiros de Ébano"] = {
210939,
},
["Create Shipment - Troop - Death Knight - C"] = {
210940,
},
["Criar Carregamento - Tropa - Caçador de Demônios - Guerreiros Grislíngua"] = {
210941,
},
["Criar Carregamento - Tropa - Caçador de Demônios - Adepto Illidari"] = {
210943,
},
["Create Shipment - Troop - Demon Hunter - C"] = {
210944,
},
["Criar Carregamento - Tropa - Druida - Dríades"] = {
210945,
},
["Sapling Visual"] = {
210947,
},
["Tempestade Negra"] = {
210948,
211033,
211038,
211049,
211122,
211124,
213936,
},
["Criar Carregamento - Tropa - Druida - Druida da Garra"] = {
210949,
},
["Criar Carregamento - Tropa - Druida - Guardiões do Bosque"] = {
210950,
},
["Criar Carregamento - Tropa - Caçador - Arqueiros"] = {
210951,
},
["Criar Carregamento - Tropa - Caçador - Rastreadores"] = {
210952,
},
["Create Shipment - Troop - Hunter - C"] = {
210953,
},
["Criar Carregamento - Tropa - Paladino - Escudeiros do Punho de Prata"] = {
210954,
},
["Criar Carregamento - Tropa - Paladino - Cavaleiros do Punho de Prata"] = {
210955,
},
["Create Shipment - Troop - Paladin - C"] = {
210956,
},
["Criar Carregamento - Tropa - Sacerdote - Acólitos"] = {
210957,
},
["Criar Carregamento - Tropa - Sacerdote - Zelotes"] = {
210958,
},
["Create Shipment - Troop - Priest - C"] = {
210959,
},
["Criar Carregamento - Tropa - Ladino - Bandoleiros"] = {
210960,
},
["Criar Carregamento - Tropa - Ladino - Piratas"] = {
210961,
},
["Create Shipment - Troop - Rogue - C"] = {
210962,
},
["Create Shipment - Troop - Shaman - A - Earthcallers"] = {
210963,
},
["Criar Carregamento - Tropa - Xamã - Elementais Menores"] = {
210964,
},
["Criar Carregamento - Tropa - Xamã - Ascendentes"] = {
210965,
},
["Criar Carregamento - Tropa - Guerreiro - Aspirante a Valarjar"] = {
210966,
},
["Criar Carregamento - Tropa - Guerreiro - Damas Escudeiras"] = {
210967,
},
["Create Shipment - Troop - Warrior - C"] = {
210968,
},
["Kirel Narak"] = {
210970,
},
["Dark Whispers - Abandon - Teleport"] = {
210981,
},
["Dark Whispers - Abandon"] = {
210982,
},
["Olho do Destino"] = {
210984,
},
["Dissolve Cleansed In"] = {
210988,
},
["Fúria da Gorja"] = {
210990,
228027,
228032,
228055,
228291,
228300,
228313,
230356,
},
["Espaldares de Pedra Obsidiana"] = {
210992,
210999,
},
["Barreira Trovarraio"] = {
210993,
},
["Ping Elder 2"] = {
210997,
},
["Ping Elder 3"] = {
210998,
},
["Ferida de Éter"] = {
211000,
},
["Potenciação"] = {
211005,
},
["Máscara de Imagem Espelhada"] = {
211006,
},
["Olho do Vórtice"] = {
211007,
},
["Update Interactions on Heartbeat"] = {
211024,
},
["Alma Sombria"] = {
211026,
241701,
241718,
},
["Ping Elder Reverse Cast 2"] = {
211030,
},
["Ping Elder Reverse Cast 3"] = {
211031,
},
["Ping Dreadlord"] = {
211035,
232762,
},
["Área de Celeridade"] = {
211037,
211064,
215131,
215132,
},
["Item - Death Knight T19 Blood 2P Bonus"] = {
211039,
},
["Item - Death Knight T19 Blood 4P Bonus"] = {
211041,
},
["Item - Death Knight T19 Frost 2P Bonus"] = {
211042,
},
["Cancel Ride Vehicle"] = {
211044,
211072,
234101,
},
["Item - Death Knight T19 Frost 4P Bonus"] = {
211045,
},
["Item - Death Knight T19 Unholy 2P Bonus"] = {
211047,
},
["Item - Death Knight T19 Unholy 4P Bonus"] = {
211050,
},
["Item - Demon Hunter T19 Havoc 2P Bonus"] = {
211054,
},
["State Visual Bug"] = {
211055,
},
["Marca do Caçador de Adam em Tudo"] = {
211059,
},
["Start"] = {
211066,
},
["Malorne Chega"] = {
211069,
},
["Start Channel"] = {
211070,
},
["Cerveja de Rosa-da-luz-estelar"] = {
211071,
},
["Pisada Ressecante"] = {
211073,
226816,
226821,
},
["Item - Demon Hunter T19 Havoc 4P Bonus"] = {
211074,
},
["Item - Demon Hunter T19 Vengeance 2P Bonus"] = {
211075,
},
["Item - Demon Hunter T19 Vengeance 4P Bonus"] = {
211077,
},
["Luz Reconfortante"] = {
211080,
236846,
},
["Águas Abundantes"] = {
211084,
},
["Potencialização Lunar"] = {
211091,
292664,
},
["Item - Druid T19 Balance 2P Bonus"] = {
211092,
},
["Anteparo das Trevas"] = {
211096,
},
["Gorja das Sombras"] = {
211099,
},
["Culinária Suculenta"] = {
211102,
},
["Item - Druid T19 Balance 4P Bonus"] = {
211104,
},
["Mãos Sujas"] = {
211105,
},
["A Ruína de Azeroth"] = {
211106,
},
["Destreza do Evocador"] = {
211108,
},
["Esporos Umbráticos"] = {
211110,
},
["Create Shipment - Troop - Monk - Celestials"] = {
211114,
},
["Phase Breach"] = {
211115,
},
["Build Troop - Celestial"] = {
211116,
},
["Ligação Rompida"] = {
211117,
294366,
294369,
294373,
345902,
1219550,
1219551,
1219554,
},
["Fornalha Infernal"] = {
211119,
},
["Teleportando"] = {
211120,
211121,
211584,
211593,
238532,
292670,
310060,
310062,
357969,
357983,
},
["Presáteras Afiadas"] = {
211123,
215111,
},
["Dimensão Paralela"] = {
211125,
},
["Ira da Legião"] = {
211126,
419331,
419332,
419333,
419334,
419335,
419336,
1247004,
1247005,
1247006,
1247007,
1247008,
1272245,
},
["Embate do Corvo Negro"] = {
211128,
211197,
211570,
220098,
},
["Determinação Firme"] = {
211131,
},
["Pó de Fada"] = {
211134,
211364,
284260,
319214,
319970,
320067,
323695,
332913,
342397,
342398,
373573,
},
["Ventos Torpes"] = {
211137,
240229,
240238,
264572,
264576,
264604,
355127,
355128,
},
["Item - Druid T19 Feral 2P Bonus"] = {
211140,
},
["Item - Druid T19 Feral 4P Bonus"] = {
211142,
},
["Summon Drunken Mage"] = {
211143,
},
["Elo Aberto"] = {
211144,
},
["Item - Druid T19 Guardian 2P Bonus"] = {
211149,
},
["Item - Druid T19 Guardian 4P Bonus"] = {
211150,
},
["Empalado!"] = {
211153,
},
["Estabilizar"] = {
211155,
211696,
221990,
408960,
1234024,
1264339,
1264425,
1264462,
1264463,
1264464,
},
["Ressecamento"] = {
211156,
},
["Evocar Guardescama"] = {
211157,
211159,
211163,
211164,
211166,
211167,
211175,
211281,
},
["Demo-cracia"] = {
211158,
416230,
},
["Defesas Naturais"] = {
211160,
1233585,
},
["50 de Mana Ancestral"] = {
211161,
222929,
},
["Item - Druid T19 Restoration 2P Bonus"] = {
211165,
},
["Criar Garrafa de Vinho Arcano Meio Cheia"] = {
211168,
},
["Item - Druid T19 Restoration 4P Bonus"] = {
211170,
232469,
},
["Taça de Vinho Arcano"] = {
211171,
},
["Item - Hunter T19 Beast Mastery 2P Bonus"] = {
211172,
},
["Pancada do Pesadelo"] = {
211178,
211180,
211182,
},
["Item - Hunter T19 Beast Mastery 4P Bonus"] = {
211181,
},
["Localizador de Demônios"] = {
211184,
},
["Congelado no Tempo"] = {
211187,
229899,
417587,
424924,
},
["Sopro Apodrecido"] = {
211188,
211189,
211192,
211196,
241879,
241881,
273475,
273599,
},
["Despertar Destrutivo"] = {
211191,
211198,
1277955,
1277956,
},
["Fissura Arcana"] = {
211200,
388901,
388902,
1279418,
},
["Arcane Energy Big Fill"] = {
211201,
},
["Summon Astral Spark"] = {
211202,
},
["Cortador Arcano"] = {
211204,
211205,
211209,
211217,
211221,
211424,
405281,
405306,
405315,
405341,
1277975,
1277978,
1277979,
1277980,
1277981,
1277982,
},
["Arcane Energy Small Fill"] = {
211206,
},
["5P-2x3D Ativado"] = {
211207,
},
["Chama Vil"] = {
211208,
211480,
216719,
236517,
403273,
},
["Especialização da Força"] = {
211211,
211214,
211215,
211222,
211223,
211225,
211226,
211227,
211228,
211229,
211230,
211231,
211232,
211233,
211234,
211235,
211236,
211237,
211238,
211239,
211240,
211241,
211242,
211243,
211244,
211245,
211246,
211247,
211248,
211249,
211250,
211251,
211252,
211253,
211254,
211255,
},
["Rei Trommheim"] = {
211212,
211213,
},
["Os Descartáveis"] = {
211218,
211219,
228906,
387600,
387601,
},
["Baixando"] = {
211257,
},
["Veículo de Pelurso: Manter"] = {
211270,
},
["Evocar Veículo Aleatório"] = {
211271,
},
["Veículo do Campeão: Teleporte"] = {
211273,
},
["Champions: Summon Vehicle (Furbolg)"] = {
211276,
},
["Boost 2.0 [Warrior|Arms] - Advanced Combat A - Watcher"] = {
211277,
},
["Teleporte da Guerra dos Antigos (Val'sharah)"] = {
211278,
234248,
234249,
234250,
},
["Boost 2.0 [Warrior|Arms] - Advanced Combat B - Watcher"] = {
211279,
},
["Obter Amostra de Sangue"] = {
211284,
211467,
},
["Kill Credit: Speak to Empyrean Society"] = {
211287,
},
["Nalthanis - Cosmetic Enchanting"] = {
211288,
},
["Garra de Urso"] = {
211290,
211292,
},
["Sangue Drenado"] = {
211291,
},
["Brilho Calcinante"] = {
211293,
211296,
211297,
211298,
211299,
211300,
211303,
211304,
211305,
343912,
343913,
410126,
410201,
},
["Postura de Arkethrax"] = {
211294,
},
["Veículo de Elfo Noturno: Manter"] = {
211301,
},
["Champions: Summon Vehicle (Night Elf)"] = {
211302,
},
["Feixe de Força"] = {
211307,
},
["Drain Life"] = {
211308,
243369,
},
["Vigor Artificial"] = {
211309,
},
["Q:42128 Abandon"] = {
211312,
},
["Retribuição do Arcebispo Benedictus"] = {
211317,
211336,
},
["Sarah Test"] = {
211318,
237549,
},
["Restituição"] = {
211319,
391124,
},
["Debug - Clear Hati Debuff"] = {
211320,
},
["Item - Hunter T19 Marksmanship 4P Bonus"] = {
211322,
},
["Item - Hunter T19 Marksmanship 2P Bonus"] = {
211331,
},
["Sarah Test 2"] = {
211334,
},
["Item - Hunter T19 Survival 2P Bonus"] = {
211340,
},
["Troubled Air Visual"] = {
211341,
},
["Prensa de Fusão"] = {
211342,
211343,
211901,
212203,
},
["Empyrean Arcane Beam (Cosmetic)"] = {
211350,
},
["Read Self"] = {
211366,
},
["Hammer Ghostly Visual"] = {
211367,
},
["Toque da Vida Pervertido"] = {
211368,
211462,
},
["Evil Butler Ability Callout 01"] = {
211371,
},
["Evil Butler Ability Callout 02"] = {
211372,
},
["Good Butler Ability Callout 01"] = {
211376,
},
["Whirlwind Area Trigger Aura"] = {
211377,
},
["Good Butler Ability Callout 05"] = {
211378,
},
["Item - Mage T19 Arcane 2P Bonus"] = {
211379,
},
["Imagem de Calindris"] = {
211380,
},
["Maniac Ability Callout 01"] = {
211381,
},
["Salto de Brasavil"] = {
211384,
},
["Item - Mage T19 Arcane 4P Bonus"] = {
211386,
},
["Poça de Brasavil"] = {
211387,
211391,
},
["Vento Perturbado"] = {
211388,
},
["Aliado de combate"] = {
211390,
},
["Pedra Pesada"] = {
211392,
211413,
211465,
},
["Item - Mage T19 Fire 2P Bonus"] = {
211394,
},
["Item - Mage T19 Fire 4P Bonus"] = {
211395,
},
["Summon Suramar Exile"] = {
211396,
},
["Champions: Summon Vehicle (Dryad)"] = {
211397,
},
["Veículo de Dríade: Manter"] = {
211398,
},
["Embalado"] = {
211399,
},
["Brasas Flutuantes"] = {
211401,
211408,
211412,
224375,
224376,
224377,
402736,
402738,
402742,
402745,
402746,
},
["Item - Mage T19 Frost 4P Bonus"] = {
211404,
},
["Canção Venenosa"] = {
211405,
},
["Item - Mage T19 Frost 2P Bonus"] = {
211411,
},
["Retirada Traiçoeira"] = {
211414,
211416,
},
["Item - Monk T19 Brewmaster 2P Bonus"] = {
211415,
},
["Item - Monk T19 Brewmaster 4P Bonus"] = {
211417,
},
["Item - Monk T19 Mistweaver 2P Bonus"] = {
211418,
},
["Desfraldar Ventos"] = {
211419,
},
["Erguendo"] = {
211421,
280646,
287718,
386543,
409298,
419911,
424527,
445460,
1225014,
1233793,
1311785,
},
["Item - Monk T19 Mistweaver 4P Bonus"] = {
211423,
},
["Item - Monk T19 Windwalker 2P Bonus"] = {
211427,
},
["Item - Monk T19 Windwalker 4P Bonus"] = {
211430,
},
["Chamar Pena Nevada"] = {
211431,
},
["Mestre do Combo"] = {
211432,
401299,
401301,
},
["Arcane Barrage (cosmetic)"] = {
211434,
},
["Al'maiesh, o Cordão da Esperança"] = {
211435,
211440,
211442,
211443,
},
["Item - Paladin T19 Holy 2P Bonus"] = {
211436,
},
["Item - Paladin T19 Holy 4P Bonus"] = {
211438,
},
["Vontade do Demônio Interior"] = {
211439,
227069,
228240,
},
["Soltar Pedra"] = {
211441,
},
["Item - Paladin T19 Retribution 2P Bonus"] = {
211444,
},
["Summon Malorne"] = {
211445,
},
["Uno com a Clareira"] = {
211446,
211447,
211580,
},
["Item - Paladin T19 Retribution 4P Bonus"] = {
211448,
},
["Rocha Largada"] = {
211458,
211460,
},
["Criatura Comendo"] = {
211459,
},
["Summon Whirlwind"] = {
211461,
},
["Ping Whirlwind to Move"] = {
211468,
},
["Soltar Aqui"] = {
211469,
},
["Toque do Escárnio"] = {
211471,
211472,
211487,
},
["Talho Sombrio"] = {
211473,
212028,
212030,
212071,
220304,
224607,
224611,
224612,
270601,
272012,
387607,
439621,
439686,
439687,
457502,
1311941,
1311942,
},
["Val'sharah War of the Ancients Aura"] = {
211474,
},
["Summon Whelp"] = {
211475,
},
["Veículo de Árvore: Manter"] = {
211479,
},
["Highmountain War of the Ancients Aura"] = {
211481,
},
["Thwen Encounter Transition Self"] = {
211482,
},
["Champions: Summon Vehicle (Tree)"] = {
211483,
},
["Tiro do Trovão"] = {
211484,
211486,
211488,
},
["Defeito Crítico"] = {
211485,
},
["Maestria de Signo"] = {
211489,
},
["Victory Condition Area Aura"] = {
211490,
},
["Emaranhamento Espinhoso"] = {
211493,
241750,
},
["Impulso para Talhar"] = {
211494,
},
["Zagaia do Pesadelo"] = {
211498,
211507,
},
["White Fluffy Cloud Transform"] = {
211500,
},
["Brilho do Orbe Sagrado"] = {
211502,
},
["Doroteia"] = {
211506,
},
["Solidão"] = {
211508,
211509,
211510,
221837,
},
["Black Rook Rumble - Teleport"] = {
211514,
211576,
218880,
},
["Electrolanche"] = {
211515,
211516,
},
["Troubled Air Victory Reward (Shrine 01)"] = {
211517,
},
["Cabeça de Lata"] = {
211519,
},
["Test Mastery"] = {
211521,
},
["Bruxa Má"] = {
211523,
},
["Romão"] = {
211524,
},
["Julianne"] = {
211525,
},
["Fantasia da Casa de Ópera"] = {
211527,
},
["Fórmula: Palavra da Versatilidade"] = {
211528,
},
["Sonho Acordado de Eluna"] = {
211531,
},
["Paramentos do Arcanista"] = {
211534,
},
["Traje Vilcórdio"] = {
211536,
},
["Armadura do Espreita-gigantes"] = {
211537,
},
["Armadura do Mantenedor da Lei"] = {
211538,
},
["Traje Cenariano"] = {
211539,
},
["Armadura do Matador Noturno"] = {
211540,
},
["A Terrafúria"] = {
211541,
},
["Vestimenta da Profecia"] = {
211542,
},
["Fantasia Tipo 1"] = {
211544,
},
["Cidadão de Dalaran"] = {
211548,
},
["Retomando Morheim"] = {
211549,
211550,
},
["Amortecedor"] = {
211551,
211552,
},
["Item - Paladin T19 Protection 2P Bonus"] = {
211553,
},
["Item - Paladin T19 Protection 4P Bonus"] = {
211554,
},
["Feixe de Estabilização"] = {
211555,
292595,
},
["Item - Priest T19 Discipline 2P Bonus"] = {
211556,
},
["Olhar da Justiça"] = {
211557,
243573,
},
["Fel Frozen (cosmetic)"] = {
211559,
},
["Item - Priest T19 Discipline 4P Bonus"] = {
211563,
},
["Lixo Extraordinário, o Retorno"] = {
211568,
211569,
},
["Summon Esara Verrix"] = {
211572,
},
["Esara Verrinde está perto."] = {
211573,
},
["Munch de Cristal"] = {
211574,
},
["Empower Weapon Visual"] = {
211577,
},
["À Luta!"] = {
211585,
211586,
298583,
1233817,
},
["Pegar Artefato Emprestado"] = {
211587,
},
["Generic - Criteria - Complete"] = {
211590,
},
["Borrow Artifact Effect"] = {
211594,
},
["Borrow Artifact Cancel"] = {
211600,
},
["Completion: Survey Says..."] = {
211602,
},
["Objective Complete: Survey Says..."] = {
211603,
},
["Brilho Sagrado Consumido"] = {
211605,
},
["Abordagem"] = {
211607,
250455,
250458,
399780,
},
["Túnel de Verme-meridiano"] = {
211611,
},
["Raízes Restauradoras"] = {
211612,
211619,
},
["Fogos de Artifício Encantados"] = {
211613,
211814,
211817,
},
["Sequence Conversation"] = {
211621,
},
["Voar para o Templo das Tempestades"] = {
211623,
211624,
211653,
211655,
},
["AI Clear Targets"] = {
211625,
},
["Summon Warp Rift"] = {
211626,
},
["Nightmare Ignore Movement Force"] = {
211627,
},
["Conversation Force Cast"] = {
211630,
},
["Ablução Caótica"] = {
211631,
},
["A Escuridão Infinita"] = {
211634,
},
["Item - Priest T19 Holy 2P Bonus"] = {
211638,
},
["Lançar Feitiço Útil"] = {
211639,
},
["Item - Priest T19 Holy 4P Bonus"] = {
211640,
},
["Summon Time-Scarred Fiend"] = {
211641,
},
["Summon Quantum Devourer"] = {
211642,
},
["Complete Event"] = {
211644,
211679,
211892,
},
["Item - Priest T19 Shadow 2P Bonus"] = {
211646,
},
["Owlkitten Perimeter (Spawn) Tutorial"] = {
211648,
},
["Toque do Purificador"] = {
211649,
},
["Launch Order Hall Tech Tree"] = {
211650,
},
["Item - Priest T19 Shadow 4P Bonus"] = {
211654,
},
["Estouro de Carniceiro"] = {
211656,
1307700,
},
["Conversation: Eredar Twins"] = {
211660,
},
["Item - Rogue T19 Subtlety 2P Bonus"] = {
211661,
},
["Entalhado em Sangue"] = {
211662,
},
["Item - Rogue T19 Subtlety 4P Bonus"] = {
211663,
},
["Item - Rogue T19 Outlaw 2P Bonus"] = {
211667,
},
["Item - Rogue T19 Outlaw 4P Bonus"] = {
211668,
},
["Esgrimir"] = {
211669,
},
["Vinculação de Wyrd"] = {
211670,
211683,
},
["Item - Rogue T19 Assassination 2P Bonus"] = {
211671,
},
["Carne Mutilada"] = {
211672,
340431,
381672,
394021,
},
["Item - Rogue T19 Assassination 4P Bonus"] = {
211673,
},
["Espinhos Caóticos das Profundezas"] = {
211674,
211675,
211676,
211677,
},
["Rasgo na Realidade"] = {
211678,
217458,
217719,
217723,
244016,
245628,
261417,
261421,
261431,
274849,
274904,
274916,
274918,
308995,
311830,
315765,
315766,
426131,
426133,
426136,
1291303,
1291423,
},
["Correntes da Legião"] = {
211684,
211686,
211689,
236727,
},
["Transe Concentrado"] = {
211685,
},
["Recuperando Armas..."] = {
211687,
},
["Energia Arcana Instável"] = {
211691,
211748,
211755,
},
["Preso no Caos"] = {
211698,
},
["Boss 1 Trigger"] = {
211700,
},
["Summon Overfiend"] = {
211701,
},
["Seguidor: Duque Hidráxis"] = {
211707,
},
["Seguidor: Duque Hidráxis - Adicionado"] = {
211708,
},
["Pulo do Gato Carinhoso"] = {
211709,
},
["Seguidor: Tempestária Mylra - Adicionada"] = {
211711,
},
["Sopro de Flamavil"] = {
211713,
},
["Atribuir Barra de Feitiço de Bruxo"] = {
211718,
},
["Discórdia de Thal'kiel"] = {
211720,
211727,
211729,
},
["Centelha Arcana"] = {
211737,
304808,
304809,
304810,
304811,
1270170,
},
["Ascensão Titânica"] = {
211739,
},
["Tremer Câmera Grande"] = {
211741,
},
["Caveira dos Eredar - Evocar"] = {
211743,
},
["Cosmetic Arcane Energy 1"] = {
211746,
236252,
},
["Cosmetic Arcane Energy 2"] = {
211747,
},
["Olhando Para a Escuridão"] = {
211749,
},
["Passovil"] = {
211752,
211754,
},
["Portal: Argus"] = {
211757,
211758,
},
["Aluneth Padrão"] = {
211760,
},
["Dissolver Vileza"] = {
211762,
232302,
235664,
237765,
256583,
1242137,
1245632,
},
["Forçar Equipamento"] = {
211764,
214715,
},
["Recuperando a Caveira dos Man'ari"] = {
211766,
},
["Echo of Aluneth Spawn"] = {
211768,
},
["Aluneth Controlado"] = {
211770,
211772,
},
["Profecias da Ruína"] = {
211771,
},
["Olho da Fera"] = {
211774,
211775,
},
["Ritual Aquático"] = {
211779,
274341,
274343,
287795,
287813,
430686,
},
["Tomo Exótico"] = {
211791,
},
["Lâminas do Caos"] = {
211796,
211797,
214796,
247938,
},
["Crescimento Miraculoso"] = {
211798,
},
["Fragmentos Voláteis"] = {
211801,
214660,
214661,
214662,
214663,
226279,
},
["Baú de Naga"] = {
211803,
},
["Erupção e Manifestação"] = {
211804,
},
["Summon Creep Area Trigger Periodic, Spawn"] = {
211807,
},
["Misturando Tinta"] = {
211808,
},
["Jogar Baú de Naga"] = {
211809,
},
["Totalmente Queimado"] = {
211812,
227108,
},
["Conversation: Sisters Controlled"] = {
211815,
},
["Iniciar Missão de Encaminhamento do Tutorial"] = {
211818,
211819,
212806,
213938,
214327,
214356,
214361,
215140,
216957,
218673,
218675,
218697,
218698,
},
["Cosmetic - Cataclysm Cast State"] = {
211821,
},
["Examinando Livro Exótico"] = {
211822,
},
["General Trigger 10 to Target"] = {
211825,
},
["Glifo do Salvador Fulgurante"] = {
211829,
225560,
},
["Salvador Fulgurante"] = {
211830,
},
["Punho de Prata"] = {
211838,
211842,
},
["Bomba de Fogo do Inferno"] = {
211840,
211841,
211843,
211844,
211847,
211849,
211891,
211894,
211895,
211896,
},
["Estocada de Dessangramento"] = {
211845,
211846,
},
["The Wrath of Azshara: Tidestone of Golganneth Scale & State Visual"] = {
211850,
},
["Guarda Cruel"] = {
211861,
211864,
},
["Tumba de Tyr Destruída"] = {
211862,
211867,
},
["Cosmetic - Falling Rocks"] = {
211871,
},
["Detonação Purificadora"] = {
211878,
213403,
},
["Warp Rift Visual"] = {
211880,
},
["Fechar Fenda Dimensional"] = {
211883,
},
["O Grande Gancho"] = {
211885,
},
["Demonology Skull Visual"] = {
211888,
},
["Esfregação"] = {
211897,
211907,
211948,
271691,
272097,
288850,
},
["Glifo do Olho do Inquisidor"] = {
211899,
225554,
},
["Olho do Inquisidor"] = {
211900,
386389,
},
["Conversation: Use the Bloodstone"] = {
211902,
},
["Summon Thurox"] = {
211908,
},
["Glifo do Olho do Demônio"] = {
211910,
},
["Olho do Demônio"] = {
211911,
},
["Summon Spellrune Trap"] = {
211922,
},
["Summon Warp Spark"] = {
211923,
},
["Reverse Cast Summon Warp Spark"] = {
211924,
},
["Bonus Kill Credit Credit: Survey Says..."] = {
211925,
},
["Armadilha de Runa Enfeitiçada"] = {
211928,
263089,
},
["Quantum Devourer Visual"] = {
211929,
},
["Devorador Quântico"] = {
211930,
},
["Bota Grande"] = {
211931,
},
["Sonho Ancestral"] = {
211935,
211939,
216512,
216516,
},
["Throw Stuff Primer"] = {
211950,
},
["Item - Shaman T19 Elemental 2P Bonus"] = {
211951,
},
["Aluneth"] = {
211954,
},
["Interrogar"] = {
211955,
217807,
220447,
440301,
1216647,
1216737,
},
["Jogar Vela"] = {
211956,
},
["Jogar Livro"] = {
211958,
233489,
316716,
473512,
},
["Jogar Caixote"] = {
211959,
240088,
286786,
},
["Item - Shaman T19 Elemental 4P Bonus"] = {
211963,
},
["Earthquake Camera Shake"] = {
211965,
245935,
246247,
},
["Conversation - Sisters"] = {
211966,
},
["Carregar Saque"] = {
211968,
},
["PH - Rampage Fury Generation On Hit"] = {
211969,
211971,
},
["Kit do Cervejeiro"] = {
211972,
211973,
},
["Jogar Caveira"] = {
211975,
},
["Toque Desvinculado"] = {
211976,
211989,
},
["Dar Sementes"] = {
211977,
},
["Azuregos Elf Form Prevention Aura"] = {
211978,
},
["Cancel Azuregos Elf Form Prevention Aura"] = {
211979,
},
["Vínculo Trovejante"] = {
211985,
291592,
292690,
},
["Item - Shaman T19 Enhancement 2P Bonus"] = {
211987,
},
["Item - Shaman T19 Enhancement 4P Bonus"] = {
211988,
},
["Essência Infinita"] = {
211990,
},
["Item - Shaman T19 Restoration 2P Bonus"] = {
211992,
},
["Item - Shaman T19 Restoration 4P Bonus"] = {
211993,
},
["Jogar Cobertor"] = {
211995,
},
["Conversation - TH - Stage 4"] = {
211998,
},
["Jogar Bolo"] = {
211999,
},
["Jogar Tormentária, Lâmina Sagrada do Perseguidor dos Ventos"] = {
212001,
},
["Item - Warlock T19 Affliction 2P Bonus"] = {
212002,
},
["Item - Warlock T19 Affliction 4P Bonus"] = {
212003,
},
["Item - Warlock T19 Demonology 2P Bonus"] = {
212005,
},
["Jogar Glaive de Guerra de Azzinoth"] = {
212006,
},
["Item - Warlock T19 Demonology 4P Bonus"] = {
212007,
},
["Jogar Bota"] = {
212008,
},
["Trovão Titânico"] = {
212009,
212010,
212011,
212012,
212013,
},
["Item - Warlock T19 Destruction 4P Bonus"] = {
212017,
},
["Item - Warlock T19 Destruction 2P Bonus"] = {
212018,
},
["Abraçar o Caos"] = {
212019,
432781,
432799,
432903,
438848,
456468,
},
["Arrota-Lodo"] = {
212027,
},
["Golpe Ousado"] = {
212033,
},
["Truques Baratos"] = {
212035,
212150,
213995,
},
["Decal Test"] = {
212038,
247241,
247244,
},
["Curar Companheiro da Aliança"] = {
212041,
},
["Barrel Transform"] = {
212042,
},
["Curar Companheiro da Horda"] = {
212043,
},
["Bebidas de Aluneth"] = {
212044,
212220,
228421,
},
["Vapores Curativos"] = {
212047,
212049,
212053,
},
["Visão Ancestral"] = {
212048,
256714,
1309117,
},
["Empyrean Door Conversation"] = {
212052,
},
["Grilhões da Vileza"] = {
212054,
214410,
214414,
226459,
236724,
},
["Empyrean Rotunda Conversation"] = {
212055,
},
["Lâminas Envenenadas"] = {
212061,
212064,
389243,
473794,
473795,
},
["The New Blood - Abandon"] = {
212062,
},
["Ritual Effect"] = {
212066,
},
["Tratar Queimaduras"] = {
212067,
212068,
221989,
},
["Potencialização Temporal"] = {
212074,
392659,
},
["Bomba Estrondosa"] = {
212075,
212122,
},
["Espírito Sequestrado"] = {
212078,
212120,
},
["Storm Channel w/ Lightning - Cosmetic"] = {
212079,
},
["Enter Building Conversation"] = {
212080,
},
["Barganha do Ladrão"] = {
212081,
213985,
354825,
354827,
},
["Devastação Vil"] = {
212084,
212105,
212106,
320639,
333105,
333110,
333120,
346502,
346503,
393831,
393834,
1227117,
1227119,
},
["Marés Cativas"] = {
212091,
212095,
212096,
212097,
212098,
212101,
212201,
},
["Farondis Credit"] = {
212092,
},
["Irisse Credit"] = {
212093,
},
["Garuhod Credit"] = {
212094,
},
["Investida Temporal"] = {
212099,
226845,
},
["Arcane Font Area Aura"] = {
212102,
212221,
212248,
228419,
},
["Golpe Temporal"] = {
212109,
212115,
222283,
412135,
412136,
412137,
412138,
419290,
419737,
420144,
},
["Fórmula: Bênção do Catador"] = {
212114,
},
["Despawn Out of Combat"] = {
212121,
},
["Uníssono"] = {
212123,
213804,
213872,
213884,
388477,
388478,
388479,
388480,
},
["World Quest - Achievement Cast"] = {
212128,
},
["A Marcha da Legião"] = {
212132,
228445,
228446,
},
["Fórmula: Dádiva dos Favorecidos"] = {
212139,
},
["Item - Warrior T19 Arms 2P Bonus"] = {
212149,
},
["Item - Warrior T19 Arms 4P Bonus"] = {
212156,
},
["Item - Warrior T19 Fury 2P Bonus"] = {
212157,
},
["Item - Warrior T19 Fury 4P Bonus"] = {
212158,
},
["Sarah's Test Ashbringer Impact"] = {
212164,
},
["Fúria da Maré"] = {
212165,
212177,
212184,
212185,
212186,
260599,
260691,
265235,
272960,
388532,
},
["Terreno Purificado"] = {
212170,
212639,
212681,
},
["Odr, Xale do Ymirjar"] = {
212172,
212173,
337163,
337164,
},
["Update Interactions, Phase Shift, and Zone Auras"] = {
212176,
},
["Neuxs Vault Final Completion"] = {
212180,
},
["Mage Order Return Launch"] = {
212181,
},
["Summon Wisps"] = {
212187,
212188,
212191,
212192,
212194,
},
["Nighteyes Credit Trigger"] = {
212189,
},
["Lança de Egyl"] = {
212196,
212969,
},
["Empyrean Door Conversation - Guard"] = {
212202,
},
["Criar: Frasco Rubro"] = {
212205,
},
["Cosmetic - Greater Holy Channeling"] = {
212206,
},
["Garra Estraçalhadora"] = {
212207,
256619,
256620,
270120,
275085,
288517,
},
["Ativação do Orbe Sagrado"] = {
212208,
},
["Arcane Font FX - Small"] = {
212209,
},
["Entrar no Grupo - Jace"] = {
212211,
},
["Join the Party - Boros"] = {
212212,
},
["Cosmetic - Big Holy Explosion"] = {
212213,
258781,
},
["Selo da Necrofantasia"] = {
212216,
},
["Controle é Tudo"] = {
212217,
354406,
354420,
},
["Arcane Font FX - Large"] = {
212222,
},
["Fórmula: Dádiva do Coletador"] = {
212226,
},
["Feixe de Fogovil"] = {
212228,
},
["Incubando"] = {
212231,
323618,
},
["Summon Drake"] = {
212233,
212235,
},
["Item - Warrior T19 Protection 2P Bonus"] = {
212237,
},
["Summon Dryad"] = {
212242,
212243,
},
["Item - Warrior T19 Protection 4P Bonus"] = {
212244,
},
["Bloqueio Crítico"] = {
212245,
},
["Estátua Quebradiça"] = {
212246,
},
["O Olhar de Ouro"] = {
212247,
},
["Evil Butler Transform Callout 03"] = {
212259,
},
["Evil Butler Transform Callout 04"] = {
212260,
},
["Evil Butler Transform Callout 05"] = {
212261,
},
["Maniac Transform Callout 02"] = {
212263,
},
["Maniac Transform Callout 03"] = {
212264,
},
["Maniac Transform Callout 04"] = {
212265,
},
["Maniac Transform Callout 05"] = {
212266,
},
["Embalo do Estrondor"] = {
212270,
},
["Forma do Caos do Mordoth"] = {
212271,
},
["Armamento Rebrilhante"] = {
212272,
},
["Vigia Perpétua"] = {
212273,
},
["Qa'pla, Ordem de Guerra de Eredun"] = {
212278,
336830,
},
["Create Shipment - Troop - Monk - Niuzao - Ox Adept"] = {
212279,
},
["Cosmetic - Void Lightning 2"] = {
212280,
},
["Build Troop - Student of Niuzao - Ox Adept"] = {
212281,
},
["Cremação"] = {
212282,
212327,
470363,
1289875,
1295269,
1303163,
1306664,
},
["Símbolos da Morte"] = {
212283,
227151,
247895,
319063,
328077,
},
["Pedra de Fogo"] = {
212284,
},
["Force Therazane Reaction"] = {
212285,
},
["Egoísta"] = {
212287,
},
["Legião Ardente"] = {
212291,
},
["Volatilidade Temporal"] = {
212297,
212302,
212320,
},
["Golem de Carne"] = {
212298,
},
["Cosmetic - Void Lightning 1"] = {
212300,
},
["POI Intro Conversation"] = {
212301,
},
["Good Butler Transform Callout 02"] = {
212308,
},
["Good Butler Transform Callout 03"] = {
212309,
},
["Good Butler Transform Callout 04"] = {
212310,
},
["Encantamento de Livro Dormente"] = {
212315,
212360,
},
["Nukitsuke"] = {
212326,
},
["Portão Arcano"] = {
212328,
},
["Garra do Predador-alfa"] = {
212329,
},
["Rotunda Mini Boss Completion Phase"] = {
212330,
},
["Cutelo"] = {
212333,
212335,
},
["Glifo do Tridente"] = {
212339,
225543,
},
["Enchanted Object Aura"] = {
212340,
},
["Tridente"] = {
212343,
},
["Glifo do Gancho"] = {
212354,
225541,
},
["Glifo do Caçador de Cabeças"] = {
212358,
},
["Caçador de Cabeças"] = {
212359,
411929,
411930,
},
["Fel Fire Channeling"] = {
212361,
},
["Procurar Aberração"] = {
212362,
},
["Encantamento de Caixote Dormente"] = {
212363,
212372,
212374,
},
["Cancel Creep Stack"] = {
212369,
},
["Interrogado"] = {
212370,
},
["Podridão e Decomposição"] = {
212371,
},
["Artifact Respec Visual Effect"] = {
212377,
},
["Bile Protetora"] = {
212384,
212385,
},
["Sifão dos Man'ari"] = {
212391,
},
["Encantamento da Caneta Dormente"] = {
212392,
},
["Create Shipment - Troop - Monk - Xuen - Tiger Adept"] = {
212394,
},
["Build Troop - Student of Xuen - Tiger Adept"] = {
212395,
},
["Fórmula: Caneta Encantada"] = {
212398,
},
["Hiro, o Curandeiro"] = {
212399,
213473,
},
["Cerveja do Hiro"] = {
212400,
212401,
},
["Summon Dryad Visual Missile"] = {
212402,
212409,
212432,
212433,
213025,
},
["Transformar Infernal"] = {
212405,
},
["Glifo de Aracnofobia"] = {
212407,
225535,
},
["Aracnofobia"] = {
212408,
1301593,
1301594,
},
["Glifo das Nêmeses de Rosarães"] = {
212410,
225536,
},
["Nêmese de Rosarães"] = {
212411,
},
["Adam's Clearall Everything"] = {
212413,
},
["Campeão da Acha Rúnica"] = {
212415,
},
["Nether Rift <NYI>"] = {
212418,
},
["Jogador Limpo"] = {
212420,
},
["Montaria Escarpeiro Fronte da Tempestade"] = {
212421,
},
["Disparo Sorrateiro"] = {
212423,
248856,
},
["Machados Rúnicos"] = {
212427,
},
["Shado-Pau"] = {
212435,
},
["Summon Monster Elementals"] = {
212450,
},
["Glifo do Sinalizador Anti-Grav Goblínico"] = {
212451,
225539,
},
["Sinalizador Anti-Grav Goblínico"] = {
212452,
},
["Chamar Lorde Vil"] = {
212459,
212460,
1217445,
},
["Nightmare Dissolve In"] = {
212461,
},
["Summon Wisps Visual"] = {
212466,
212467,
},
["Chamar Larvas de Sangue"] = {
212473,
212475,
212476,
},
["Imagem Projetada"] = {
212474,
1293950,
},
["Proximidades da Posto de Vigia"] = {
212479,
212480,
},
["Ravandwyr - Esara - Intro Conversation"] = {
212484,
},
["Fórmula: Herborismo de Legião"] = {
212485,
},
["PH Barreira aplica Expiação"] = {
212486,
},
["Fórmula: Sondagem de Legião"] = {
212487,
},
["Fórmula: Mineração de Legião"] = {
212488,
},
["Lançamento Montado"] = {
212493,
},
["Aniquilado"] = {
212494,
215458,
},
["Criar Runa Vil Empírea"] = {
212510,
},
["Shipwrecked Sailors: Launch Alliance Version of Quest"] = {
212516,
},
["Shipwrecked Sailors: Launch Horde Version of Quest"] = {
212517,
},
["Glifo de Gelo Rachado"] = {
212524,
225522,
},
["Gelo Rachado"] = {
212525,
261183,
378448,
},
["Glifo de Gelo Seco"] = {
212526,
},
["Gelo Seco"] = {
212527,
},
["Raio Laser"] = {
212529,
},
["Replicar: Marca de Gelo"] = {
212530,
},
["Teleportador de Astoril"] = {
212534,
},
["Corrupção de Garra Espectral"] = {
212536,
},
["Create Smuggler Area Trigger"] = {
212538,
},
["Botinas Travessas de Thraxi"] = {
212539,
},
["Esfera de Obliteração"] = {
212542,
},
["Boost 2.0 - Unkillable Target Dummy"] = {
212543,
},
["Ritual do Berserker"] = {
212544,
277480,
},
["BUG - Hide Damage Absorb UI"] = {
212545,
},
["Chamado do Despertar"] = {
212546,
213689,
233141,
453840,
453841,
},
["Emissão Vil"] = {
212547,
251972,
},
["Míssil Sagrado"] = {
212548,
},
["Conversation - TH - Stage 5"] = {
212550,
},
["Andar do Espectro"] = {
212552,
212654,
218999,
219006,
219014,
223804,
},
["Marca do Berserker"] = {
212553,
277499,
},
["Investida de Aríete"] = {
212554,
212555,
212556,
212557,
},
["Summon Fel Fury"] = {
212558,
},
["Boost 2.0 - Unkillable Target Dummy - Death Effect"] = {
212560,
},
["Cleansed Dissolve Out"] = {
212562,
},
["Nightmare Dissolve Out"] = {
212563,
},
["Encarada Questionadora"] = {
212564,
212565,
234425,
234426,
234427,
},
["Summon Tormenting Orb"] = {
212567,
212569,
},
["Abraço de Sangue Pétreo"] = {
212572,
},
["Botinas de Caça do Rosarães"] = {
212574,
212575,
},
["Heavy Cask"] = {
212578,
},
["Olho do Observador"] = {
212580,
},
["Teleporte: Pesadelo de Malorne"] = {
212581,
},
["Soltar Barril"] = {
212582,
289034,
},
["Incisão Ritualística"] = {
212583,
},
["Esara Summon Conversation"] = {
212584,
},
["Arena Bounds Level A"] = {
212585,
},
["Golpe de Asatempéria"] = {
212586,
212906,
},
["Arena Bounds Level B"] = {
212588,
},
["Arena Bounds Level C"] = {
212589,
},
["Arena Bounds Level D"] = {
212590,
},
["Arena Bounds Level E"] = {
212591,
},
["Mythic Insanity Level A"] = {
212592,
},
["Mythic Insanity Level B"] = {
212593,
},
["Mythic Insanity Level C"] = {
212594,
},
["Mythic Insanity Level D"] = {
212595,
},
["Drop Barrel (Vintner)"] = {
212596,
},
["Mythic Insanity Level E"] = {
212597,
},
["Carregando Vinho de Mana"] = {
212598,
},
["Flashwyrm Scene"] = {
212602,
},
["Summon Drakes"] = {
212603,
212604,
},
["Caçador de Demônios de Devastação"] = {
212612,
462066,
1256955,
},
["Caçador de Demônios de Vingança"] = {
212613,
462067,
1256959,
},
["Ativar Caixa-de-céu de Vento"] = {
212614,
},
["Ativar Caixa-de-céu de Furacão"] = {
212615,
},
["Empyrean Fel Frost Beam (Cosmetic)"] = {
212616,
},
["Diga Adeus"] = {
212617,
257000,
257001,
257002,
257003,
257039,
257041,
257087,
257089,
257098,
},
["Prazer pela Dor"] = {
212618,
},
["Chamar Caçador Vil"] = {
212619,
},
["Rastreador de Gente"] = {
212622,
212624,
},
["Terreno de Purificação"] = {
212630,
214249,
},
["Raptor Espectral"] = {
212633,
},
["Cascalhos"] = {
212634,
228353,
},
["Glifo de Cascalhos"] = {
212635,
225552,
},
["Glifo de Tremeluz"] = {
212636,
225551,
},
["Tremeluz"] = {
212637,
228355,
},
["Rede do Rastreador"] = {
212638,
361127,
},
["Bandagem de Recomposição"] = {
212640,
},
["Rainha"] = {
212643,
},
["Enregelado"] = {
212647,
1271683,
},
["Explosão da Marca de Gelo"] = {
212648,
},
["Snail Race Participant Achievement Credit"] = {
212657,
},
["Grupo de Caça"] = {
212658,
},
["Cosmetic - Wyrmtongue Carrying Whelps"] = {
212659,
},
["Inteligência de Dalaran"] = {
212660,
292848,
292849,
},
["Golpe Corajoso"] = {
212661,
212671,
212672,
},
["Empyrean Fel Aura (Cosmetic)"] = {
212662,
},
["Barão Scaldius"] = {
212665,
},
["Aura: Guardian Removal"] = {
212666,
234658,
236227,
},
["Alimentar Theryn"] = {
212674,
},
["Summon Inactive Vessel"] = {
212675,
},
["Zuuum!"] = {
212677,
385732,
1257917,
},
["Tiro Explosivo: Detonar!"] = {
212679,
},
["Cosmetic - SitChairMed and Read Scroll Breakable"] = {
212682,
},
["Ancient Allies: Abandon"] = {
212684,
},
["Fio de Teia de Cinzas"] = {
212685,
},
["Evocar Broll Mantursino"] = {
212687,
},
["Summon Sylendra Gladesong"] = {
212689,
},
["Summon Zen'tabra"] = {
212691,
},
["Summon Mylune"] = {
212693,
},
["Traje de Barulesk"] = {
212695,
},
["Create Arcwine"] = {
212703,
},
["Create Cask Arcwine"] = {
212705,
},
["Remove Cask"] = {
212706,
},
["Colhendo Nuvens"] = {
212707,
212708,
212709,
212710,
212711,
212712,
},
["Ira de Yvelyn"] = {
212713,
212714,
215416,
215418,
215419,
215420,
},
["Estandarte do Poder"] = {
212719,
},
["Purificar Terreno"] = {
212724,
295959,
},
["Mísseis de Fogo d'Alma"] = {
212725,
},
["Forças do pesadelo"] = {
212726,
212976,
212978,
},
["Detonar: Marca de Gelo"] = {
212734,
212735,
},
["Poça de Gelo"] = {
212736,
222138,
},
["Falcão Inferno"] = {
212737,
},
["Investida Obscura"] = {
212740,
212741,
212742,
},
["Vault Door Knockback W"] = {
212745,
},
["Libertar Dragonetes"] = {
212748,
},
["Zoom"] = {
212749,
320543,
},
["Slay Courier"] = {
212750,
},
["Dilatação de Recomposição"] = {
212751,
277036,
},
["Sacrifício Ignóbil"] = {
212756,
},
["World Quest - Achievement Cast - Force Cast Wrapper"] = {
212759,
212761,
},
["Conversation: Torok Taunt"] = {
212760,
212762,
},
["Andarilho Branco"] = {
212764,
212765,
},
["Morte de Livro"] = {
212766,
},
["Draco da Tempestade Comendo"] = {
212768,
},
["Teleportar para Torre de Comando"] = {
212769,
},
["Pujar"] = {
212773,
},
["Canalização do Demônio"] = {
212774,
236660,
249060,
},
["Comando do Jarl"] = {
212775,
},
["Fill Arcwine Skin"] = {
212779,
},
["Offer Wine"] = {
212781,
},
["Exercício de Varinha"] = {
212782,
},
["Create Full Arcwine Skin"] = {
212783,
},
["Tempestade de Olhos"] = {
212784,
212790,
212791,
},
["Desarraigar"] = {
212786,
212788,
264038,
275720,
276028,
278849,
418030,
1244277,
1244278,
1244316,
1244318,
1244325,
1255205,
1287091,
},
["Boost 2.0 [Warrior|Arms] - Set CD for CS for practice"] = {
212789,
},
["Marca de Argus"] = {
212794,
212795,
213740,
215413,
220109,
},
["Detonação de Geródio"] = {
212797,
},
["Lerdeza Marinha"] = {
212798,
212844,
212851,
},
["Sinalizador de Deslocamento"] = {
212799,
},
["Entre as Páginas"] = {
212804,
212949,
212956,
212957,
229726,
229731,
229735,
371003,
},
["Boost 2.0 - On Step Start Delay"] = {
212805,
},
["Iniciar Missão de Encaminhamento Mestre do Tutorial"] = {
212807,
},
["BELISCADO!"] = {
212808,
},
["Driftwood Kill Credit"] = {
212809,
},
["Recompensa de Pérola"] = {
212810,
},
["Catinga de Algas Marinhas"] = {
212811,
},
["???"] = {
212812,
459549,
},
["Estado de Nova Congelante"] = {
212815,
},
["Aceitação da Dor"] = {
212816,
},
["Óbito Ígneo"] = {
212817,
212818,
389220,
414585,
465094,
465095,
465096,
465268,
465276,
471541,
1307369,
1307371,
1307372,
},
["Vontade dos Illidari"] = {
212819,
389695,
},
["Quest Invisibility"] = {
212820,
},
["Out of Range"] = {
212822,
},
["Back in Range"] = {
212823,
},
["Range Checker - Far"] = {
212824,
228414,
},
["Too Close"] = {
212825,
},
["Estado de Alerta"] = {
212826,
},
["Estilhaçar Almas"] = {
212827,
418222,
418231,
},
["Valtrois Transition Guardian Aura"] = {
212828,
},
["Espinhos Defensivos"] = {
212829,
212871,
},
["Pulso de Táquions"] = {
212831,
},
["Summon Creep"] = {
212832,
212876,
},
["Choque Estrepitoso"] = {
212837,
212838,
212841,
},
["Portal de Sabotagem"] = {
212839,
},
["Alcance de Detecção Diminuído"] = {
212843,
},
["A Sabedoria do Conselho"] = {
212846,
},
["Lançando Magia de Gelo"] = {
212848,
},
["Clonar Granada"] = {
212849,
},
["Pedra de Batalha dos Bichos Imaculada"] = {
212856,
},
["Pedra de Batalha Elemental Imaculada"] = {
212857,
370241,
},
["Pedra de Batalha Mágica Imaculada"] = {
212858,
},
["Pedra de Batalha Draconiana Imaculada"] = {
212859,
},
["Pedra de Batalha Voadora Imaculada"] = {
212860,
},
["Pedra de Batalha Mecânica Imaculada"] = {
212861,
},
["Pedra de Batalha Feral Imaculada"] = {
212862,
},
["Pedra de Batalha Aquática Imaculada"] = {
212863,
},
["Pedra de Batalha Morta-viva Imaculada"] = {
212864,
},
["Felblaze Portal Phase"] = {
212865,
},
["Pedra de Batalha Humanoide Imaculada"] = {
212866,
},
["Trombeta do Impacto"] = {
212868,
},
["Sabedoria Acessível"] = {
212869,
212923,
},
["Summon Void Wraith"] = {
212870,
},
["Mutiladores Vermelhos Flamejantes"] = {
212875,
236757,
},
["7.0 Pet Battles - Pet Supplies"] = {
212883,
},
["Mystic Conversation"] = {
212890,
212891,
212892,
},
["Visão de Zoth"] = {
212893,
},
["Chamas Demoníacas"] = {
212894,
},
["Shimmerfield Effect"] = {
212896,
},
["Helya Conversation"] = {
212898,
212900,
212902,
212903,
212904,
212907,
212916,
212917,
212918,
212919,
},
["Detonação do Impacto Vil"] = {
212901,
},
["Cinticampo"] = {
212908,
},
["Book Credit 01"] = {
212912,
},
["Book Credit 02"] = {
212913,
},
["Book Credit 03"] = {
212914,
},
["Static Orb Spawn Cosmetics"] = {
212915,
},
["Derramamento Detestável"] = {
212920,
212928,
212930,
212933,
},
["Furtividade de Cinticampo"] = {
212922,
},
["Signo da Angústia"] = {
212926,
212927,
212931,
212932,
212934,
212937,
},
["Dádiva da Proteção"] = {
212929,
},
["Força de Sal'salabim"] = {
212935,
383697,
},
["Estandarte da Proteção"] = {
212936,
},
["Summon Lorin"] = {
212938,
},
["Summon Sylessa"] = {
212939,
},
["Summon Cyrille"] = {
212941,
},
["Reabsorção"] = {
212942,
382820,
382998,
},
["Braseiro da Harmonia Aquática"] = {
212945,
212946,
},
["Beam - Test - Crash"] = {
212947,
},
["Mark for Assassination"] = {
212952,
},
["Dádiva do Rejuvenescimento"] = {
212953,
212954,
},
["Summon Assassin Trio"] = {
212955,
},
["Atraso Interativo"] = {
212958,
},
["Summon Healer Trio"] = {
212959,
},
["Summon Damage Trio"] = {
212960,
},
["Meryl Very Sick Conversation"] = {
212961,
},
["Corrupção Aquática"] = {
212963,
},
["Estandarte do Rejuvenescimento"] = {
212964,
},
["Putrefação Torpe"] = {
212967,
212973,
456057,
},
["Rede do Escravizador"] = {
212968,
},
["Armadilha de Engodo"] = {
212970,
213002,
213004,
},
["Lamento de Lanathel"] = {
212974,
212975,
},
["Raiz de Carneiro"] = {
212977,
},
["Pisca-pisca"] = {
212979,
212982,
212983,
277888,
},
["Abalroar Repulsor"] = {
212980,
327099,
},
["Hiding in Basket"] = {
212984,
},
["End Invisibility"] = {
212985,
},
["Pluma Cintilante"] = {
212986,
212992,
212993,
213064,
221913,
221993,
221994,
222004,
},
["Summon Basket"] = {
212990,
},
["Recuperando as Presas de Ashamane"] = {
212994,
214714,
},
["Ping Basket"] = {
212995,
},
["Conversation - Lanigosa Arrives at Chasm"] = {
212996,
},
["Detonação de Armadilha"] = {
213005,
},
["Eject All Passengers and Despawn"] = {
213007,
},
["Sabedoria Relutante de Eldragosa"] = {
213008,
},
["Conversation - Jotun Defeated"] = {
213009,
},
["Lâminas de Guerra Chamuscadas"] = {
213010,
213011,
},
["Chamado Obscuro"] = {
213012,
},
["Grilhões de Varo'then"] = {
213014,
213019,
},
["Seed Shield Visual"] = {
213016,
},
["Alimentado pela Dor"] = {
213017,
},
["Conversation - Lanigosa Begins Fight"] = {
213018,
},
["Kill Credit: Jotun Defeated"] = {
213020,
},
["Conversation - Lanigosa After Fight"] = {
213021,
},
["Web Visual"] = {
213023,
},
["Stop the Bombardment: Demon Ward Defense Missile 02"] = {
213024,
},
["Substituição da Animação da Aranha"] = {
213027,
},
["Segredo Passivo"] = {
213028,
},
["Segredo"] = {
213030,
},
["Baú de Roupas: Cidadãos de Dalaran"] = {
213031,
213035,
},
["Baú de Roupas: Núcleo Derretido"] = {
213032,
213037,
},
["Baú de Roupas: Casa de Ópera de Karazhan"] = {
213033,
213036,
},
["Lobo Mau"] = {
213034,
},
["Rapel"] = {
213041,
233523,
},
["Repulsão/Derrubar"] = {
213042,
},
["Propulsores de Força"] = {
213043,
},
["Vapor Limpo"] = {
213045,
},
["Erupção de Vapor"] = {
213046,
248781,
442487,
442488,
},
["Chute Poderoso"] = {
213047,
},
["Corda Elástica"] = {
213048,
},
["Punhos de Obsidiana"] = {
213051,
},
["Sombras Iminentes"] = {
213052,
213056,
246940,
246941,
248523,
},
["Investida Rúnica de Fiora"] = {
213053,
},
["Detonação de Armadilha de Engodo"] = {
213054,
},
["Cambaleando a Esmo"] = {
213055,
},
["Revés de Armadilha"] = {
213060,
},
["Bungee Cord Cancel"] = {
213065,
},
["Portal: Retiro do Arquimago Vargoth"] = {
213075,
},
["Portal: Archmage Vargoth's Retreat (Teleport)"] = {
213076,
},
["Portal Effect: Archmage Vargoth's Retreat"] = {
213077,
},
["Veículo de Arremessar Rocha"] = {
213078,
252129,
372063,
387305,
387736,
440398,
1237850,
},
["Costume 01"] = {
213080,
},
["Atribuidor de Fantasia"] = {
213081,
213091,
225472,
},
["Test Flamestrike (Sarah)"] = {
213084,
},
["Costume 09"] = {
213089,
},
["Carne!"] = {
213090,
},
["Sobreposição de Ressurreição"] = {
213094,
317433,
},
["Costume 02"] = {
213095,
},
["Costume 03"] = {
213096,
},
["Costume 04"] = {
213097,
},
["Costume 05"] = {
213098,
},
["Costume 06"] = {
213099,
},
["Costume 07"] = {
213100,
},
["Costume 08"] = {
213101,
},
["Costume 10"] = {
213102,
},
["Costume 11"] = {
213103,
},
["Costume 12"] = {
213104,
},
["Costume 13"] = {
213105,
},
["Costume 14"] = {
213106,
},
["Costume 15"] = {
213107,
},
["Costume 16"] = {
213108,
},
["Rock Impact"] = {
213110,
},
["Toque Proibido do Mestre Oculto"] = {
213112,
213114,
},
["Viúva Dentessangue"] = {
213115,
},
["Vergonha"] = {
213116,
227679,
234109,
282115,
337569,
360726,
389942,
389943,
},
["Hatecoil Cannon Aura"] = {
213117,
},
["Arpão de Fogo"] = {
213118,
282887,
1253023,
1256708,
},
["Teleporte para o Retiro do Arquimago Vargoth"] = {
213119,
},
["Teleporte para fora do Retiro do Arquimago Vargoth"] = {
213120,
},
["Summon Eye"] = {
213122,
},
["Poça Venenosa"] = {
213123,
213124,
213781,
213789,
213790,
215489,
215492,
222925,
223065,
224860,
225046,
225519,
},
["Projéteis Pretos"] = {
213127,
},
["Cajado de Fillmaff"] = {
213128,
},
["Bungee Conversation"] = {
213129,
},
["Apetite Saudável"] = {
213133,
},
["Infernal Brasavil"] = {
213134,
},
["Naco de Carne Malcheirosa"] = {
213135,
},
["Aluno Talentoso"] = {
213136,
227678,
},
["Coberto de Carne"] = {
213138,
},
["Taming Dummy Aura 1"] = {
213139,
},
["Taming Dummy Aura 2"] = {
213140,
},
["Taming Dummy Aura 3"] = {
213141,
},
["Taming Dummy Aura 4"] = {
213142,
},
["Eu Esmaga"] = {
213144,
},
["Olhar Obscuro"] = {
213146,
308669,
308670,
308673,
},
["Montaria de Worg da Fronte da Tempestade"] = {
213147,
},
["Ataque de Engalfinhamento"] = {
213151,
},
["Helbrine, Corda do Espoliador da Bruma"] = {
213154,
},
["Marca de Helbrine"] = {
213156,
},
["Sanguinolhos Predatório"] = {
213158,
},
["Imparcialidade"] = {
213160,
},
["Rápido como as Águas do Rio"] = {
213161,
213177,
1263345,
1263346,
},
["Caçador Pena Nevada"] = {
213163,
},
["Bicaustero Brilhante"] = {
213164,
},
["Garraguda Viridiana"] = {
213165,
},
["Libertar Cora"] = {
213169,
},
["Conversation: Arcane Communion Quest Accept"] = {
213171,
},
["Ligação Empática"] = {
213172,
},
["Teleporte: Santuário de Malorne"] = {
213176,
},
["Cerveja Fogo de Dragão"] = {
213183,
227681,
383994,
387621,
},
["Seiva do Pesadelo"] = {
213187,
},
["Maldição dos Assombrados"] = {
213188,
},
["Summon Cursed Spirit"] = {
213189,
},
["Taming Dummy Aura 5"] = {
213199,
},
["Liberdade do Rebanho"] = {
213200,
},
["Cuspe de Raio"] = {
213201,
213202,
},
["Summon Personal Spy Basket"] = {
213203,
},
["Escondido na cesta"] = {
213204,
},
["Fim da Invisibilidade"] = {
213206,
},
["Patada do Pesadelo"] = {
213207,
},
["Tromba e Arrebenta"] = {
213208,
},
["Devorador Açorado"] = {
213209,
},
["Summon Sentry"] = {
213210,
339631,
339641,
},
["Summon Nuts"] = {
213211,
},
["Baile de máscaras"] = {
213213,
},
["Summon Iadreth"] = {
213215,
},
["Beam"] = {
213218,
},
["Olhar de Julgamento"] = {
213221,
213222,
213223,
314647,
314650,
314656,
317595,
},
["Nova do Pesadelo"] = {
213224,
},
["Marca do Lírio Crepuscular"] = {
213225,
},
["Recruta da Sociedade Empírea"] = {
213226,
},
["Disfarce de Filho da Noite"] = {
213228,
},
["Summon Horux"] = {
213230,
},
["Summon Zorux"] = {
213231,
},
["Ovos Podres"] = {
213232,
},
["Penetra"] = {
213233,
213235,
},
["Escudo-Relíquia"] = {
213234,
},
["Área da Verdade"] = {
213236,
213237,
},
["Ver a Relíquia"] = {
213246,
},
["Ishpip with Master Conversation"] = {
213247,
},
["Transmutar: Minério em Tecido"] = {
213248,
213259,
251310,
},
["Transmutar: Tecido em Peles"] = {
213249,
213260,
251314,
},
["Transmutar: Peles em Minério"] = {
213250,
213261,
},
["Transmutar: Minério em Planta"] = {
213251,
213262,
},
["Transmutar: Tecido em Plantas"] = {
213252,
213263,
},
["Transmutar: Peles em Plantas"] = {
213253,
213264,
},
["Transmutar: Peixe em Gemas"] = {
213254,
213266,
251822,
},
["Transmutar: Carne em Calças"] = {
213255,
213267,
},
["Transmutar: Carne em Ajudante"] = {
213256,
213268,
251808,
},
["Transmutar: Sangue de Sargeras"] = {
213257,
213271,
},
["Pedra de Fenda Instável"] = {
213258,
},
["Iadreth Ping - Intro"] = {
213265,
},
["Iadreth Ping - Wave 1 Complete"] = {
213269,
},
["Iadreth Ping - Wave 2 Complete"] = {
213270,
},
["Iadreth Ping - Banter Self"] = {
213272,
},
["Direitos de Sangue"] = {
213273,
},
["Detonar: Estigma Calcinante"] = {
213275,
213276,
},
["Atribuidor de Pistas"] = {
213280,
},
["Vileza Radioativa"] = {
213282,
213284,
213287,
213292,
},
["Atribuidor de Pista"] = {
213285,
225474,
},
["Lutando pela Glória!"] = {
213289,
},
["Criar Centelha"] = {
213293,
219297,
},
["Commander Area Trigger"] = {
213295,
},
["Cancel Commander Ping Aura"] = {
213296,
},
["Cozinhar Carne"] = {
213297,
262246,
},
["Arrepio Eriçado"] = {
213299,
},
["Cortando"] = {
213301,
219181,
252705,
258657,
282784,
325589,
327194,
398911,
450830,
1232311,
1243821,
},
["Indignação Íntegra"] = {
213304,
},
["Olhos Marotos"] = {
213305,
},
["Bife Carnudo"] = {
213308,
},
["Voo para Queda de Ashamane"] = {
213310,
213317,
213321,
213322,
},
["Iadreth Ping - Escort Complete"] = {
213311,
},
["Rugido da Matriarca do Covil"] = {
213312,
},
["Ping Ravenbear"] = {
213315,
},
["Hipogrifo do Bosque Onírico"] = {
213318,
213319,
213330,
213332,
},
["Sobrevivência Fracassou"] = {
213323,
},
["Detonar: Orbe Arcano"] = {
213328,
213390,
},
["Sacudir"] = {
213333,
402534,
},
["Voar para Bosque Onírico"] = {
213335,
213336,
},
["Cama para Mascote"] = {
213337,
299578,
},
["Grande Chifrancião do Norte"] = {
213339,
},
["Confinamento"] = {
213343,
259711,
296019,
296023,
302004,
355153,
356942,
356943,
},
["Nascimento em Terror e Corrupção"] = {
213345,
},
["Suramar Demon Reaction Ping - Citizen"] = {
213348,
},
["Infernal Flamífero"] = {
213349,
},
["Infernal de Fragmento Gélido"] = {
213350,
},
["Ritual de Corvurso"] = {
213351,
},
["Memory Actor Visual"] = {
213352,
},
["Batida do Terremoto"] = {
213354,
213355,
213356,
},
["Batendo Asas"] = {
213357,
},
["Justiça Absoluta de Akainu"] = {
213359,
},
["Perito em Sobrevivência"] = {
213362,
},
["O Temporizador Mítico dos Sonhos"] = {
213364,
},
["Alterar Dança"] = {
213365,
},
["Roadhog Visual"] = {
213366,
},
["Parar Dança"] = {
213367,
},
["Feral Druid Conversation"] = {
213368,
},
["Cura da Garça"] = {
213370,
213373,
},
["Cancel Dance"] = {
213371,
},
["Dispensar Lembrança"] = {
213372,
},
["Memory Interact Aura Wave 1"] = {
213374,
},
["Get Over Here"] = {
213375,
},
["Cerveja Vivificante"] = {
213376,
},
["Disparo Trovejante"] = {
213379,
},
["Falha de Ritual"] = {
213383,
},
["Conjurar Cerveja Turva"] = {
213387,
213388,
},
["Armadilhas Dispersas"] = {
213396,
213401,
213402,
213406,
213412,
404533,
},
["Queimadura Anímica"] = {
213398,
253599,
253600,
253601,
254959,
385899,
387626,
},
["Alma Errante"] = {
213404,
259485,
259616,
269834,
269840,
273825,
280204,
326404,
340516,
},
["Cerveja Turva"] = {
213408,
},
["Demoníaco"] = {
213410,
321453,
426115,
},
["Pobre Alma Desafortunada"] = {
213413,
},
["Intoxicação Alimentar"] = {
213416,
217846,
},
["Resultados de Naralex"] = {
213419,
},
["Essência de Alma"] = {
213422,
},
["Reação no Acampamento de Rosarães"] = {
213425,
},
["Impacto Varredor"] = {
213426,
367747,
},
["Dano Artificial"] = {
213428,
219655,
226829,
},
["Remover Itens"] = {
213429,
},
["Águia Roedora"] = {
213431,
},
["Battle Worm 2 (Skyhorn)"] = {
213433,
},
["Especial do Andarilho"] = {
213435,
213436,
213437,
213438,
},
["Battle Worm 1 (Rivermane)"] = {
213439,
},
["Battle Worm 3 (Stonedark)"] = {
213440,
},
["Alma Penada"] = {
213441,
},
["Totem Crina Corrente"] = {
213442,
213444,
},
["Salto de Zotstik"] = {
213446,
},
["Imp Despawn Timer"] = {
213452,
},
["Aperfeiçoamento de Forjavil"] = {
213453,
},
["Aura da Memória"] = {
213454,
1225806,
1225807,
},
["Ping Thalyssra (Scenes from a Memory)"] = {
213455,
},
["Memory Interact Aura Wave 2"] = {
213459,
},
["Memory Interact Aura Wave 3"] = {
213461,
},
["Remover Baile de Máscaras"] = {
213462,
226740,
232769,
},
["Fuzilaria dos Chifre Celeste"] = {
213467,
213474,
241897,
},
["Memory Interact Aura Wave 4"] = {
213468,
},
["Defesa de Chen"] = {
213471,
},
["Macaco Mágico"] = {
213472,
},
["Arremessar Glândula de Teia"] = {
213481,
},
["Criar Diamante"] = {
213482,
},
["Área de Teia"] = {
213483,
213484,
},
["Criar Gazuas"] = {
213485,
},
["Destruir Demônio"] = {
213488,
},
["Morte de Corvurso"] = {
213489,
},
["Bigode de Cerveja"] = {
213494,
213495,
214372,
214373,
},
["Bomba Improvisada"] = {
213500,
},
["Nevoeiro Arcano"] = {
213504,
},
["Pilotar Barco"] = {
213507,
258957,
262440,
},
["Frente Profanada"] = {
213515,
},
["Resurgence (debug)"] = {
213517,
},
["Novane de Lava"] = {
213518,
},
["Pedra de Batalha Imaculada"] = {
213521,
},
["Tripulação Amaldiçoada"] = {
213522,
213523,
213530,
249930,
249931,
249951,
},
["Bravio Curado"] = {
213524,
},
["Tripulante Despedaçado"] = {
213532,
213533,
},
["Blecaute"] = {
213535,
219694,
240183,
286481,
287706,
319678,
319679,
},
["Drake Dead Aura"] = {
213536,
},
["Arpão Sangrento"] = {
213537,
},
["Tiros Rápidos"] = {
213538,
},
["Recuperar a Chave de Mornath"] = {
213558,
},
["Giro Tóxico"] = {
213559,
},
["Drake Dead Aura Effect (2)"] = {
213561,
},
["Kill Credit: \"Estate Jewelery: Haute Claw-ture\""] = {
213562,
},
["Kill Credit: Murloc Finale"] = {
213563,
},
["Animar: Orbe Arcano"] = {
213564,
},
["Animar: Estigma Calcinante"] = {
213567,
},
["Vigia Lobo do Mar"] = {
213580,
213581,
213584,
213588,
213590,
},
["Impacto Estridente"] = {
213582,
238590,
336584,
},
["Barragem de Corrupção"] = {
213585,
213586,
213587,
213591,
213592,
},
["Evocar Pilar da Criação"] = {
213589,
},
["Máscara"] = {
213601,
1231362,
},
["Kill Credit: Arrexis Note Found"] = {
213603,
},
["Concluir evento"] = {
213604,
213671,
213684,
213827,
214149,
214150,
214151,
214152,
214153,
214154,
214155,
214156,
214157,
214159,
214160,
214161,
215436,
215437,
215438,
215439,
223916,
223927,
},
["Defesa Sagrada"] = {
213610,
233473,
234682,
240521,
},
["Convocação da Sombra"] = {
213612,
213637,
213639,
213641,
213643,
213647,
213649,
},
["Reviver Cavaleiro"] = {
213614,
213633,
213679,
213930,
215173,
215174,
215175,
215181,
217690,
217691,
217692,
220560,
220561,
220562,
224211,
224227,
},
["Detonar Broto"] = {
213615,
213619,
},
["O Santuário em Perigo"] = {
213616,
213675,
228497,
},
["Porta do Desaparecimento"] = {
213618,
},
["Sepulcro de Gelo"] = {
213621,
213622,
},
["Fúria Crepuscular"] = {
213627,
301973,
301977,
302006,
302009,
1270250,
},
["Purificar Doença"] = {
213634,
440006,
},
["Recruta do Boi"] = {
213636,
213727,
213729,
218101,
218102,
218103,
218113,
218114,
218115,
},
["Purificar Toxinas"] = {
213644,
426184,
440013,
},
["Espada de Chamas"] = {
213653,
},
["Purificação Espiritual"] = {
213654,
},
["Barreira de Energia Arcana"] = {
213655,
},
["Olho do Pavor"] = {
213656,
220242,
446261,
},
["Rugido de Terror"] = {
213657,
},
["Criar: Cerveja Ligeira"] = {
213658,
289922,
},
["Last Bunny Ping"] = {
213659,
},
["Third Bunny Ping"] = {
213660,
},
["Second Bunny Ping"] = {
213661,
},
["First Bunny Ping"] = {
213662,
},
["Teias Sufocantes"] = {
213663,
373027,
373048,
373085,
395306,
},
["Cerveja Ligeira"] = {
213664,
224551,
354540,
},
["Névoas Saqueadoras"] = {
213665,
},
["Revelação de Si"] = {
213668,
213683,
214677,
},
["Bola de Teia"] = {
213669,
227228,
},
["Teleportar: Banco de Alodi"] = {
213681,
},
["Cegueira Solar"] = {
213682,
},
["Ninhada Chamariz"] = {
213687,
241494,
},
["Millhouse Intro Conversation"] = {
213695,
},
["Cosmetic Arcane Lightning"] = {
213696,
},
["Wave 4 Timeout Aura"] = {
213700,
},
["Dar Refeição Conjurada"] = {
213704,
225715,
225722,
},
["Fim da Comunhão Arcana"] = {
213705,
},
["Kill Credit:Ly'leth Lunastre"] = {
213706,
},
["Desaparecer com Todas as Memórias"] = {
213707,
},
["Golpe Cuidadoso"] = {
213712,
},
["Águas Dadividas"] = {
213713,
213714,
213722,
},
["Equipar Espada de Espuma Verde"] = {
213715,
},
["Fourth Bunny Ping"] = {
213717,
},
["Fifth Bunny Ping"] = {
213718,
},
["Sixth Bunny Ping"] = {
213719,
},
["Seventh Bunny Ping"] = {
213720,
},
["Aura ao Beber Sangue de Sorte e Destino"] = {
213721,
},
["Consumir Almas"] = {
213723,
213732,
},
["Música das Profundezas"] = {
213728,
264241,
},
["Escória Solta"] = {
213730,
213731,
213733,
213734,
},
["Veneno de Aranita"] = {
213741,
213758,
},
["Escama de Ferro"] = {
213742,
},
["Areias Trêmulas"] = {
213743,
213748,
},
["Mana Wine Kill Credit"] = {
213751,
},
["Recruta do Tigre"] = {
213752,
213755,
213756,
218093,
218094,
218095,
218149,
218150,
218151,
},
["Atualizar Auras/Fases do Jogador Após 1 s"] = {
213759,
},
["Queimação"] = {
213763,
213765,
213768,
},
["Amalgamação Rastejante"] = {
213766,
},
["Recruta da Garça"] = {
213767,
213774,
213775,
},
["Gerar Terror Rastejante"] = {
213773,
213776,
},
["Impacto Ardente"] = {
213780,
},
["Conjurar Elemental"] = {
213783,
231053,
231670,
},
["Refeição Farta"] = {
213787,
273803,
},
["Criar Jaganata Azul"] = {
213792,
},
["Explosão de Gelo de Kalecgos"] = {
213798,
},
["Criar Jaganata Petróleo"] = {
213799,
},
["Criar Jaganata Verde"] = {
213800,
},
["Criar Jaganata Cinza"] = {
213802,
},
["Elementos Instáveis"] = {
213806,
},
["Estouro de Magia"] = {
213808,
213809,
},
["Summon Blue Juggernaut"] = {
213810,
},
["Summon Green Juggernaut"] = {
213812,
},
["Summon Teal Juggernaut"] = {
213813,
},
["Summon Grey Juggernaut"] = {
213814,
},
["Explosão de Gelo de Kalecgos Periódica"] = {
213817,
},
["Arma Secundária"] = {
213819,
384391,
384404,
},
["Learning"] = {
213820,
},
["Anel Curiosamente Carregado"] = {
213821,
},
["Guinchado Intenso"] = {
213822,
241876,
},
["Mandíbulas Devoradoras"] = {
213823,
},
["Ataque Dilacerante"] = {
213824,
},
["Conjurar Duendes da Chama"] = {
213825,
213832,
213841,
},
["Água Batida"] = {
213828,
},
["Carregar Bolsa"] = {
213834,
},
["Maldição da Seda"] = {
213836,
},
["Círculo Ritual Tênue"] = {
213837,
237784,
},
["Graça do Fogo-fátuo"] = {
213838,
226314,
},
["Chamas Radiantes"] = {
213839,
213840,
},
["Segurar Arma Secundária"] = {
213845,
},
["Atirar com Arma Secundária"] = {
213848,
},
["Protetor Fogo-fátuo"] = {
213849,
},
["Aperto Triturador"] = {
213851,
213856,
},
["Replicar: Orbe Arcano"] = {
213852,
},
["Animar: Marca de Gelo"] = {
213853,
},
["Encantamento Gélido"] = {
213864,
216389,
},
["Lava Vil"] = {
213865,
235263,
243091,
251701,
251702,
},
["Encantamento de Fogo"] = {
213867,
225726,
},
["Encantamento Mágico"] = {
213869,
},
["Encantamento Vil"] = {
213870,
},
["Kill Credit: Focus Taken"] = {
213880,
},
["Kyrtos Finale Cosmetic Phase"] = {
213881,
},
["Evocar Abominação Arcana"] = {
213885,
},
["Aumentar Saída"] = {
213889,
},
["Test Fireball"] = {
213892,
},
["Seta Cristalina"] = {
213895,
216243,
},
["Expulsão de Poder"] = {
213900,
},
["Boas-vindas na Queda de Ashamane"] = {
213906,
},
["Determinação Obstinada"] = {
213907,
213908,
214374,
214376,
216424,
318378,
},
["Essência dos Caídos"] = {
213911,
},
["Evocar Ira/Banshee"] = {
213912,
},
["Repercussão"] = {
213915,
},
["Arnês de Cão-magma Vil"] = {
213916,
},
["Decomposição Purulenta"] = {
214618,
},
["Memórias Aplicam Sombra de Interação"] = {
213917,
},
["Oferenda Sangrenta"] = {
213918,
},
["Raise Horseman Frost Aura"] = {
213919,
213920,
},
["The Shrine in Peril - Abandon"] = {
213922,
},
["Immortal Soul: Illidan Client-Side Scene - Altruis"] = {
213923,
},
["Aura de Reação do Demônio Presas do Devorador"] = {
213925,
},
["Raise Horseman - Aura"] = {
213932,
215201,
217693,
220847,
},
["Ataque com Arpão"] = {
213933,
},
["Evocar Água Sagaz Rosa"] = {
213937,
214307,
},
["Viajar com Presa de Ébano"] = {
213939,
213940,
213968,
214609,
},
["Talking Head Intro (What Lies in Moonfall)"] = {
213941,
},
["Aura de Interrupção da Evocação da Água Sagaz Rosa"] = {
213943,
226404,
},
["Viajar para Falanaar"] = {
213944,
213945,
},
["Teia em Chamas"] = {
213946,
},
["Evocar Corine"] = {
213948,
},
["General Trigger 20"] = {
213949,
},
["Rastreador de Corine"] = {
213950,
},
["General Trigger 21"] = {
213952,
},
["Remover Rastreador de Corine"] = {
213953,
},
["Segurar Bandeja"] = {
213954,
},
["Iniciar Q:42430"] = {
213957,
},
["Worg Comendo"] = {
213961,
},
["Ataque desesperado"] = {
213962,
265754,
271768,
},
["Praga Fulminante"] = {
213963,
341949,
},
["Millhouse Summon Conversation"] = {
213964,
},
["Aura: Remoção do Guardião"] = {
213965,
},
["Evocar Millhouse Manavento"] = {
213966,
},
["Millhouse Manavento está próximo"] = {
213967,
},
["Dádiva do Mártir"] = {
213969,
},
["Estouro Encantador"] = {
213975,
},
["Assassino Fantasma"] = {
213986,
216883,
},
["Infundir Essência"] = {
213987,
213991,
213992,
213993,
213994,
},
["Surto Rastejante"] = {
213988,
},
["Interruptor Destruído"] = {
213989,
213996,
},
["Perfuração de Estilhaço"] = {
213990,
},
["Soco na Porta"] = {
213997,
},
["Mergulho do Corvo"] = {
214001,
214002,
},
["Golpe de misericórdia"] = {
214003,
},
["Brincando com Fogo"] = {
214004,
214005,
214006,
214007,
},
["Desbloquear Portal"] = {
214008,
214009,
214010,
214011,
214012,
214013,
},
["Noite Sinistra"] = {
214023,
214024,
},
["Rastro de Cheiro"] = {
214025,
214026,
},
["Obcecado"] = {
214029,
},
["Magia Tênue"] = {
214030,
},
["Livre Estou v2"] = {
214031,
},
["Comando Demoníaco"] = {
214038,
},
["Mana Volátil"] = {
214039,
214040,
214041,
214042,
214044,
474512,
1215904,
1223001,
1223002,
},
["Cosmetic Chains"] = {
214055,
214056,
230352,
303684,
372544,
372546,
},
["Éter Crepitante"] = {
214058,
214061,
214072,
214173,
},
["Kill Credit: Daio Challenge Won"] = {
214059,
},
["Carregando Peixe"] = {
214064,
},
["Nascimento de Pesadelo"] = {
214065,
},
["Bomba Antipragas"] = {
214066,
214067,
214073,
214078,
},
["Conjurar Magispada"] = {
214068,
214069,
214070,
214071,
214087,
},
["Aluneth Charge Whispers Half-Hour Timer"] = {
214074,
},
["Aura de Barreira de Energia Arcana"] = {
214075,
},
["Sussurros de Investida de Aluneth"] = {
214077,
},
["Mensagem Codificada"] = {
214079,
218892,
},
["Kill Credit: Seal A"] = {
214084,
},
["Kill Credit: Seal B"] = {
214085,
},
["Kill Credit: Seal C"] = {
214086,
},
["Rect Blizzard Fill"] = {
214088,
},
["Scene: Moonfall Intro"] = {
214097,
},
["Evocar Bunny de Investida de Aluneth"] = {
214098,
},
["Voar para Faronaar"] = {
214099,
},
["Grapple Gun Visual"] = {
214101,
},
["Marca da Nascente da Noite"] = {
214104,
},
["Cenário de Aquisição de Aquecimento Para Mago de Gelo"] = {
214106,
},
["Abandon Quest - Frost Mage"] = {
214107,
214108,
},
["Habilidade de Disfarce"] = {
214111,
},
["Millhouse Artifact Vault Conversation"] = {
214113,
},
["Chama de Goró"] = {
214116,
},
["Jogar Goró"] = {
214117,
294902,
294903,
},
["Encharcado de Goró"] = {
214118,
},
["Evocar Draco Jovem"] = {
214119,
},
["Deslocar Campo"] = {
214122,
214123,
},
["Pacto de Sangue do Enganador"] = {
214131,
214134,
},
["Millhouse Artifact Vault Conversation 2"] = {
214132,
},
["Carregando Barril"] = {
214133,
217059,
},
["PH - Beacons Get Full Mastery Lightbringer Benefit"] = {
214135,
},
["Antitoxina Etérea"] = {
214140,
214142,
},
["Bomba do Vórtice"] = {
214145,
214178,
224158,
224161,
224162,
},
["Matilha de Almísken"] = {
214146,
},
["Jornada Espiritual"] = {
214147,
214170,
378106,
378107,
},
["Boost 2.0 [Warrior] - Full Rage"] = {
214148,
},
["Missão de Avanço: Abrigo Lunapoente"] = {
214172,
214174,
},
["Almísken Líder"] = {
214176,
},
["Golpes Demoníacos"] = {
214177,
214179,
214180,
},
["Estouro Melequento"] = {
214181,
223865,
},
["Scene: Moonfall Outro OLD"] = {
214188,
},
["Moonfall Holdout Outro Complete"] = {
214189,
},
["Luz da Tocha"] = {
214190,
1214180,
},
["Dummy Test Spell"] = {
214192,
},
["Valewalker Transition Guardian Aura"] = {
214193,
},
["Guirlanda Sombria"] = {
214197,
214199,
214201,
314536,
314569,
314579,
456295,
456297,
456309,
},
["Peso da Lei"] = {
214202,
1249271,
1327766,
1327776,
1327779,
},
["Corrupção Volátil"] = {
214204,
214216,
214220,
214227,
214230,
214231,
312595,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
