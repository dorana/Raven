local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "ptBR" then return end

local spells = {
["Purgatório"] = {
114556,
123982,
235308,
},
["Tempestade Totêmica"] = {
114562,
},
["Tank Target Summon Trigger"] = {
114563,
},
["Evocar Alvo do Tanque"] = {
114564,
},
["Canhão da Grande Mimosa"] = {
114565,
114568,
},
["Mira da Máquina de Guerra"] = {
114570,
},
["Bai Gon: Training Complete"] = {
114575,
},
["Lançar Melão"] = {
114576,
114593,
294510,
},
["Evocar Melão"] = {
114577,
},
["Queimar o Pergaminho"] = {
114580,
127403,
},
["Teleporte para o Início do Cenário"] = {
114583,
319055,
},
["Ponto Empoeirado"] = {
114584,
},
["Veneno de Yoon"] = {
114586,
},
["Pipa do Fung"] = {
114587,
},
["Canal de Raios [RESERVA]"] = {
114588,
},
["Usar Melão"] = {
114590,
},
["Feitiço da Manopla"] = {
114595,
},
["Limpar Feitiço da Manopla"] = {
114596,
},
["Guinchado do Sha"] = {
114599,
122527,
},
["Oferenda do Mestre Shang Xi"] = {
114600,
},
["Aura de Evento Final"] = {
114606,
},
["Cancel Final Event Aura"] = {
114607,
},
["Mover para o primeiro marco"] = {
114609,
},
["A Chama do Mestre"] = {
114610,
},
["Create The Master's Flame"] = {
114611,
},
["Incenso de Jasmim"] = {
114612,
},
["The Master's Flame, Cosmetic"] = {
114613,
},
["Incenso de Sálvia-prata"] = {
114618,
114619,
127769,
127771,
},
["Ping de Treinamento Aldeia Barbatana de Pérola"] = {
114622,
},
["Criar Pagamento do Mestre dos Temperos Jin Jao"] = {
114623,
},
["Criar Pagamento do Comerciante Jambeezi"] = {
114625,
},
["Criar Pagamento da Estalajadeira Lei Lan"] = {
114627,
},
["Criar Pagamento de Lolo Lio"] = {
114628,
},
["Fiado só amanhã: Threatening Stance"] = {
114630,
},
["Farmhand Freedom: Summon Yaungol Overseer"] = {
114631,
},
["Incenso Curativo"] = {
114632,
167281,
167282,
410250,
},
["Incenso Enfurecedor"] = {
114633,
},
["Sha: que terror!: Evocar Guardião de Anduin"] = {
114640,
132342,
},
["Aura de Esperança"] = {
114644,
1289629,
},
["Olhar Assombroso"] = {
114646,
114650,
},
["Remédio da Floresta"] = {
114648,
},
["Receber Remédio da Floresta"] = {
114649,
},
["Explosão de Esperança"] = {
114651,
},
["Galinha Perdida"] = {
114652,
},
["Round 'Em Up: Interaction Spell"] = {
114653,
},
["Ilusão Aquosa Removida"] = {
114655,
},
["Ilusão Flamejante Removida"] = {
114656,
},
["Iaque Capturado"] = {
114661,
},
["Elixir de Reabastecimento da Blanche"] = {
114663,
121951,
122076,
},
["Round 'Em Up: Area Trigger Dummy"] = {
114665,
},
["Entregar Galinha Perdida"] = {
114667,
},
["Pegar Galinha."] = {
114668,
},
["Mergulhar o Galo Amoroso"] = {
114669,
},
["Galo Amoroso"] = {
114670,
},
["Chutar Galinha Selvagem"] = {
114671,
},
["Galinha Selvagem do Prado"] = {
114672,
},
["Pulo de Galinha"] = {
114673,
},
["Totem da Tempestade Passivo"] = {
114674,
},
["Expor a Marmota Disfarçada"] = {
114676,
},
["Marmota Disfarçada"] = {
114677,
},
["Chicken Chasing: Create Chicken"] = {
114678,
},
["Taxi Spline - Glassfin Village to Ka Pao Rise"] = {
114679,
},
["Flame Spout Shadow"] = {
114688,
},
["Bomba de Ácido"] = {
114697,
115110,
115455,
115457,
115458,
330496,
448675,
448678,
448679,
448722,
449839,
449848,
451994,
452027,
454000,
},
["Summon Amberleaf Troublemaker"] = {
114698,
},
["New Holy Hand Grenade of the Resistance"] = {
114706,
},
["Cosmetic - Chef's Hat visual for Yaungol"] = {
114707,
},
["Percent Stat Buff"] = {
114708,
},
["Forcecast Summon Amberleaf Troublemaker"] = {
114710,
},
["Stamina Buff"] = {
114713,
},
["Coxa de Falcão-da-planície Grelhada"] = {
114714,
},
["Goró Tutti-frutti"] = {
114715,
},
["Bônus de Aceleração"] = {
114719,
},
["Melee and Ranged Haste Percent"] = {
114720,
},
["Bônus de Crít"] = {
114721,
},
["Mastery Buff"] = {
114722,
},
["Vehicle: Hide Self and Passengers (Invis 1)(Broke)"] = {
114723,
},
["Spell Damage % Taken Debuff"] = {
114724,
},
["Reduce Armor 12 % Debuff"] = {
114727,
},
["Damage Taken % Debuff"] = {
114729,
},
["Reduce Damage Dealt Percent Debuff"] = {
114730,
},
["Reduce Cast Speed Percent Debuff"] = {
114732,
},
["Barril de Óleo Explosivo"] = {
114737,
114890,
123767,
},
["Desativar Missões Diárias Bônus"] = {
114741,
},
["Refazer a Cerveja"] = {
114742,
},
["Roubar a Chama do Mestre"] = {
114746,
},
["Wermingue Wascally: Pegar Tubérculos"] = {
114747,
},
["Efeito de Raio de Desespero de Chi-Ji"] = {
114748,
},
["Wermingue Wascally: Comer Tubérculos"] = {
114749,
},
["Ativador de Raio de Desespero de Chi-Ji"] = {
114750,
},
["Rejuvenescimento do Alquimista"] = {
114751,
},
["Poção de Cura Magistral"] = {
114752,
},
["Poção das Montanhas"] = {
114753,
},
["Elixir de Mantídeo"] = {
114755,
},
["Elixir do Armamento"] = {
114756,
},
["Elixir do Monge"] = {
114758,
},
["Elixir da Cachoeira"] = {
114759,
},
["Poção do Poder Mogu"] = {
114760,
},
["Óleo Profano"] = {
114761,
127562,
127563,
},
["Elixir da Perfeição"] = {
114762,
},
["Elixir dos Espelhos"] = {
114763,
},
["Transmutar: Coração do Rio"] = {
114766,
},
["Transmutar: Jade Selvagem"] = {
114767,
},
["Frasco de Botões da Primavera"] = {
114769,
116539,
},
["Frasco da Terra"] = {
114770,
},
["Frasco do Calor do Sol"] = {
114771,
},
["Frasco das Folhas Caídas"] = {
114772,
},
["Frasco da Mordida do Inverno"] = {
114773,
},
["Poção de Mana Magistral"] = {
114775,
},
["Transmutar: Ônix Vermelho"] = {
114776,
},
["Transmutar: Ametista Imperial"] = {
114777,
},
["Transmutar: Resplendor do Sol"] = {
114778,
},
["Poção da Sorte"] = {
114779,
135855,
},
["Transmutar: Aço Vivo"] = {
114780,
},
["Transmutar: Diamante Primevo"] = {
114781,
},
["Transmutar: Barra de Tríllio"] = {
114783,
},
["Transmutar: Rubi Primordial"] = {
114784,
},
["Evocar Tuffi"] = {
114788,
},
["Pássaro Canouro"] = {
114789,
},
["Lágrimas de Bebê"] = {
114791,
},
["Bebê Chorão Hozen"] = {
114792,
},
["Ancinho Pandaren"] = {
114796,
},
["Poção Ácida Polifórmica"] = {
114800,
124293,
124294,
124295,
124934,
},
["Chute do Aerialista"] = {
114805,
},
["Borrifo de Bolhas"] = {
114811,
},
["Impacto Ácido Polifórmico."] = {
114821,
},
["Shen-zin Su's Turtle Head Emerged"] = {
114825,
},
["Serenata do Pássaro Canouro"] = {
114826,
},
["Cancelar Uniforme"] = {
114839,
},
["Round 'Em Up: Flavor Yak Rope Channel"] = {
114840,
255536,
},
["Chamado do Desespero"] = {
114849,
},
["Efeito de Chamado do Desespero"] = {
114850,
},
["Exploding Shot Ground Impact"] = {
114853,
},
["Call of Despair Target Picker [DNT]"] = {
114856,
},
["Exploding Shot Ground"] = {
114861,
},
["Poção de Força Bruta"] = {
114874,
},
["Barril de Combustível"] = {
114875,
},
["Archery Target Dummy Ride Vehicle"] = {
114878,
},
["Garrada do Falcão"] = {
114881,
},
["Quest Turn-In"] = {
114883,
},
["See Shen-zin Su's Turtle Head Emerged"] = {
114885,
},
["See Shen-zin Su's Turtle Head Emerge"] = {
114888,
},
["Totem Passivo de Baluarte Pétreo"] = {
114889,
},
["See Shen-zin Su's Turtle Head Look Left"] = {
114892,
},
["Baluarte Pétreo"] = {
114893,
164597,
166584,
395871,
462844,
},
["Enfeitiçar Daggin"] = {
114894,
},
["Launch Quest - Yakity Yak"] = {
114895,
117769,
},
["General Trigger to Shen-zin Su + Talk Anim 0"] = {
114898,
},
["Finalizar Combate Justo"] = {
114901,
},
["Flame Thrower Cosmetic"] = {
114902,
},
["Chamas Cosméticas"] = {
114904,
},
["Cosmetic Flames"] = {
114905,
114910,
160132,
},
["Correndo"] = {
114907,
149669,
382177,
382488,
386383,
387551,
387797,
395101,
395124,
395126,
395127,
395128,
395698,
395701,
395702,
439335,
466411,
471634,
471914,
473873,
1285129,
1285569,
1285727,
},
["Velocidade do Tigre"] = {
114909,
},
["Chow Farmstead: Area Trigger Farmer Chow Talk Controller Aura"] = {
114912,
},
["Quebrando Tudo"] = {
114914,
},
["Tempestade de Éter"] = {
114923,
},
["Espinhaço da Serpente Pós-apocalipse"] = {
114926,
},
["Expurgo de Raios"] = {
114927,
},
["Cosmetic Earthquake (10s)"] = {
114928,
},
["Cerveja do Inchaço"] = {
114929,
},
["Cervejante Borbulhante"] = {
114931,
140393,
},
["Maltado Leveduro"] = {
114932,
},
["Cervejante Espumante"] = {
114933,
114934,
119418,
},
["A Determinação da Juta"] = {
114935,
},
["Transição Heroica"] = {
114936,
120193,
},
["Player Farm - Plot 1 Guardian Aura"] = {
114937,
},
["Player Farm - Plot 2 Guardian Aura"] = {
114938,
},
["Freeze Anim (Ready 2H)"] = {
114946,
},
["Freeze Anim (Ready 2HL)"] = {
114947,
},
["Pilha de Corpos"] = {
114951,
},
["Tempestade Etérea"] = {
114954,
114956,
187250,
187254,
187255,
188537,
188551,
188558,
188561,
189893,
240763,
240782,
240784,
240790,
260324,
260325,
260326,
260327,
},
["Acender Incenso"] = {
114957,
1270474,
},
["Freeze Anim (Combat Wound)"] = {
114958,
},
["Freeze Anim (Stun)"] = {
114959,
},
["Incenso: Juta Ardente"] = {
114960,
114961,
},
["Player Farm - Tutorial Quest - Getting the Seeds"] = {
114968,
},
["Animada"] = {
114969,
},
["A Zandalari Troll?: Soulraiser's Channel"] = {
114970,
},
["Seletor de Alvo da Bomba Tigre"] = {
114981,
},
["Iluminação de Tocha"] = {
114998,
},
["Evocar Ódio Sufocante"] = {
115002,
},
["Debuff Spam Test"] = {
115005,
},
["Raiva Hozen"] = {
115006,
},
["Torpedo de Chi"] = {
115008,
118600,
118601,
119085,
119539,
},
["Energia do Foco"] = {
115009,
115433,
},
["Garra do Ódio"] = {
115010,
},
["Pegar Mochila de Carregador"] = {
115011,
},
["Interagir com Carregador"] = {
115012,
},
["Ataque do Pântano"] = {
115013,
},
["Esporos Mortais"] = {
115016,
116612,
},
["Gás do Pântano"] = {
115017,
116560,
135494,
135495,
135496,
},
["Toque Carregado"] = {
115020,
115021,
1236132,
1236161,
1236277,
1241242,
},
["Cavalgar Raigonn"] = {
115022,
115023,
115085,
},
["Ovo Imaculado de Garça"] = {
115027,
},
["Clava"] = {
115028,
},
["Tacar Lama"] = {
115030,
},
["Forma de Montaria"] = {
115034,
210053,
},
["Jornada Herbal de Ling-Ting"] = {
115037,
},
["Vermingue Dourado Pego"] = {
115038,
},
["Golpe Hozen"] = {
115041,
},
["Mogujia: Area Trigger Bao Jian Talk Controller Aura"] = {
115042,
},
["Crédito de Abate - Ovo Imaculado de Grou"] = {
115044,
},
["Player Farm - Tutorial Quest - Harvest"] = {
115047,
},
["Player Farm - Tutorial Quest - General Trigger to Yoon"] = {
115049,
},
["Great Wall Boss 3 Add Spawn Periodic Effect"] = {
115051,
},
["Great Wall Boss 3 Add Spawn Periodic Trigger"] = {
115052,
},
["Player Farm - Tutorial Despawn Growing Cabbages"] = {
115053,
},
["Explosivo"] = {
115055,
155612,
158371,
170518,
412651,
412652,
412653,
412662,
469987,
1239166,
1241182,
},
["Golpe da Cerveja Explosiva"] = {
115058,
115075,
},
["Player Farm - Tutorial Summon Ripe Cabbage"] = {
115061,
},
["Colher Repolho Verde Extra-rápido"] = {
115063,
},
["Cântico do Vidente de Barro"] = {
115065,
},
["Player Farm - Tutorial Crop Loot - Tutorial Cabbage"] = {
115067,
},
["Desmembramento instantâneo"] = {
115068,
},
["Cambalear"] = {
115069,
124255,
322522,
324393,
1249735,
},
["A Zandalari Troll?: Ribbon of Souls Fountain"] = {
115071,
},
["Expelir o Mal"] = {
115072,
115129,
122400,
122405,
123367,
322101,
322102,
322104,
344939,
451968,
},
["Coragem Flamejante"] = {
115079,
},
["Garra Feroz"] = {
115083,
},
["Mod de Velocidade de Montaria: 40% da Velocidade no Chão"] = {
115084,
},
["Veneno Furioso"] = {
115087,
},
["Sparkles Visual"] = {
115088,
},
["Player Farm - Criteria Debug - 00 All Untilled Soil"] = {
115089,
},
["Correndo de Medo"] = {
115093,
},
["Evocar Manifestação do Medo"] = {
115094,
},
["Sifonar Água"] = {
115097,
124667,
},
["Onda de Chi"] = {
115098,
132463,
132464,
132466,
132467,
173527,
173545,
282354,
282370,
282371,
282372,
282373,
283776,
283958,
283959,
283962,
283965,
450380,
450391,
},
["Botão de Força da Cerveja Explosiva de Blanche"] = {
115101,
},
["Summon Shazboodle Exposition 001"] = {
115102,
},
["Evocar Guia Experiente"] = {
115115,
},
["Erguer Cruzado Caído"] = {
115139,
115140,
},
["Creature Spawner - Flying Mantids"] = {
115141,
115142,
},
["Panda Archer Instakill Flying Mantid"] = {
115146,
128514,
},
["Summon Empowering Spirits"] = {
115147,
},
["Summon Spirits Visual Periodic"] = {
115149,
},
["Summon Spirits Effect"] = {
115150,
154272,
},
["Brumas da Renovação"] = {
115151,
119607,
119611,
126608,
127735,
144080,
147769,
347561,
387999,
448430,
1238851,
1242480,
},
["Dança Aquática"] = {
115152,
115153,
},
["Interromper Ameaça"] = {
115155,
},
["Energizando Zumbi"] = {
115157,
},
["Corte Giratório"] = {
115160,
115161,
},
["Permanent Feign Death (Drowned Anim Kit + Stun)"] = {
115162,
},
["Águas Corrompidas"] = {
115165,
115167,
117227,
128027,
128028,
147351,
239503,
455219,
455220,
},
["Ver Momo no Espinhaço da Serpente"] = {
115171,
},
["Bruma Calmante"] = {
115175,
117899,
125759,
129952,
131121,
131572,
132218,
165129,
165510,
172826,
193778,
198533,
209195,
209525,
248887,
260170,
328283,
344239,
1260617,
1268958,
},
["Meditação Zen"] = {
115176,
209153,
328682,
},
["Taxi Spline - Serpent's Spine to VotFW"] = {
115177,
},
["Aparecimento de Momo"] = {
115179,
},
["Névoa Estonteante"] = {
115180,
116330,
118022,
},
["Barragem de Garra"] = {
115183,
},
["Esfera de Medo Passiva"] = {
115187,
},
["Esfera do Medo"] = {
115188,
},
["Choque Tóxico"] = {
115195,
},
["Force Cast See Momo"] = {
115200,
},
["Monkey Idol Ritual Beam"] = {
115201,
115572,
115699,
},
["Cerveja Fortificante"] = {
115203,
120954,
122498,
201318,
243435,
292300,
325208,
388917,
458604,
},
["Sacrificar Xamã Hozen"] = {
115206,
115256,
115257,
},
["Force Cast See Jade Serpent Ride"] = {
115207,
},
["Monkey Idol: Summon Hozen 001"] = {
115208,
},
["Esferas de Medo"] = {
115211,
},
["Hydrolance Precast"] = {
115220,
},
["Summon Refugee"] = {
115221,
115223,
115230,
115267,
115285,
},
["Desnorteado"] = {
115226,
167831,
207342,
229600,
242085,
256050,
261435,
339683,
354330,
376392,
382025,
385185,
1243388,
1243389,
},
["Hydrolance Precast Top"] = {
115227,
},
["Sha Trash Visual"] = {
115228,
},
["Hydrolance Precast Bottom"] = {
115229,
},
["Monkey Idol Impact"] = {
115235,
},
["Energizar Zumbi"] = {
115239,
115249,
115250,
},
["Investida com Escudo Caótico 1"] = {
115241,
},
["Investida com Escudo Caótico 2"] = {
115242,
},
["Investida com Escudo Caótico 3"] = {
115243,
},
["Player Farm - Despawn Crop"] = {
115244,
},
["Investida com Escudo Sombrio 1"] = {
115245,
},
["Investida com Escudo Sombrio 2"] = {
115246,
},
["Investida com Escudo Sombrio 3"] = {
115247,
},
["Kunchon Corrompido"] = {
115248,
},
["Monkey Idol: Explode Idol 002"] = {
115251,
},
["Monkey Idol: Explode Idol 003"] = {
115252,
},
["Spawn Visual"] = {
115253,
180976,
202679,
254267,
254273,
388314,
},
["Botar Ovo"] = {
115254,
134367,
255505,
340188,
},
["Empower Zombie Transform"] = {
115258,
},
["Botar Ovos"] = {
115259,
255516,
367469,
367473,
368265,
1276388,
1276389,
1276390,
1313541,
1313542,
},
["Monkey Idol: Summon Hozen 002"] = {
115260,
},
["Monkey Idol: Summon Hozen 003"] = {
115261,
},
["Consumir Filhote"] = {
115263,
115280,
},
["Pegar Peixe com Lança - Erro"] = {
115264,
},
["Caravan Cart Start Trigger"] = {
115265,
},
["Arca das Almas Esquecidas"] = {
115272,
},
["Calcinar Magia"] = {
115276,
173512,
},
["Ox Cart Barrels"] = {
115283,
},
["Elixir Energizante"] = {
115288,
},
["Ventania Espiritual"] = {
115289,
115290,
115291,
},
["Girantes"] = {
115292,
},
["Emergir da Neve - Kun Lai"] = {
115293,
},
["Chá de Mana"] = {
115294,
115867,
115869,
173330,
197908,
459636,
},
["Guarda"] = {
115295,
128849,
171452,
173343,
263060,
263063,
272880,
333693,
450384,
1249564,
1298064,
1304368,
1313549,
1319915,
1319916,
1328705,
},
["Expulsar Alma"] = {
115297,
115299,
115304,
115305,
115548,
},
["Creature - Fire Lotus Incense"] = {
115300,
},
["The Show Must Go On!: Surge Visual"] = {
115301,
},
["Quilen Freeze Standing Anim Kit"] = {
115302,
116412,
118468,
},
["Challenge Accepted: See Invis 15 Aura"] = {
115303,
},
["Cerveja Pele de Ferro"] = {
115308,
322119,
},
["Alma Expulsa"] = {
115309,
1225199,
1242304,
},
["Evocar Estátua de Serpente de Jade"] = {
115313,
395487,
},
["Evocar Estátua do Boi Negro"] = {
115315,
163178,
},
["Despawn All Passengers"] = {
115318,
},
["Estrela de Arremesso"] = {
115319,
},
["Estrelas de Arremesso"] = {
115320,
125512,
},
["Player Farm - Tutorial Area Aura"] = {
115322,
},
["Batida de Cauda"] = {
115326,
131626,
136870,
381357,
1283467,
},
["Player Farm - Tutorial Summon Untilled Soil"] = {
115327,
},
["Player Farm - Tutorial Summon Parched Cabbage"] = {
115329,
},
["Espetar"] = {
115330,
115376,
195512,
195513,
242092,
242093,
249919,
},
["Player Farm - Tutorial Summon Tilled Soil"] = {
115331,
},
["Player Farm - Tutorial Summon Growing Cabbage"] = {
115333,
},
["Summon Ji"] = {
115335,
115336,
115494,
117597,
118500,
120749,
},
["Summon Jojo"] = {
115337,
115338,
115495,
120345,
},
["Ping Jaluu"] = {
115342,
},
["Summon Mandori Gate NPCs"] = {
115343,
},
["Trigger Mandori Gate NPCs"] = {
115345,
},
["Trigger Pei-Wu Gate NPCs"] = {
115346,
},
["Plantar Repolho Verde Extra-rápido"] = {
115347,
},
["Redução de Velocidade de Movimento"] = {
115348,
115349,
},
["Fixar Ira"] = {
115350,
},
["Summon Pei-Wu Gate NPCs"] = {
115351,
},
["Aysa Guardian Aura"] = {
115352,
},
["Ji Guardian Aura"] = {
115353,
},
["Jojo Guardian Aura"] = {
115354,
},
["Garra Feral"] = {
115355,
385824,
},
["Golpe de Vento"] = {
115356,
115357,
145375,
262117,
1223950,
},
["Traquinagem"] = {
115358,
1304551,
1304552,
1304553,
1304554,
1304830,
},
["Summon Mogu Assassin"] = {
115359,
115384,
},
["Golpe de Vento com Mão Secundária"] = {
115360,
},
["In Tents Channeling: Shield Generator"] = {
115367,
},
["Pegar Peixe com Lança"] = {
115369,
},
["Suicídio Silencioso"] = {
115372,
149421,
163832,
167319,
173279,
177623,
186875,
204576,
241441,
241442,
245885,
257510,
257511,
257520,
257521,
257523,
257524,
258045,
258046,
265245,
265246,
283087,
283089,
290407,
291103,
291104,
291259,
291260,
298149,
325159,
328036,
328041,
331371,
339099,
344817,
346363,
349877,
349878,
349897,
352307,
352313,
352314,
361529,
361530,
361637,
362335,
362340,
362923,
363745,
363747,
366579,
373122,
373125,
456524,
1245160,
1245162,
1249819,
1250955,
1256755,
1256758,
1289091,
},
["Player Farm - Criteria Debug - All Tutorial Untilled"] = {
115383,
},
["Tutorial Completado"] = {
115387,
},
["Bicada"] = {
115388,
119594,
121908,
129081,
129083,
134537,
162921,
171186,
222179,
229126,
255975,
256498,
258823,
265347,
316974,
331044,
331046,
340798,
355664,
377344,
392322,
394628,
429803,
1243939,
1244958,
1250996,
1264402,
},
["Morte de Carpa Voadora"] = {
115389,
},
["Player Farm - Criteria Debug - All Tutorial Parched"] = {
115390,
},
["Player Farm - Criteria Debug - All Tutorial Growing"] = {
115391,
},
["Sinalizador de Mana"] = {
115394,
218449,
},
["Summon Mogu Marauder"] = {
115395,
},
["Cerveja do Boi Negro"] = {
115399,
},
["Summon Mogu Deathcaller"] = {
115400,
},
["Suprimentos do Vagonete de Ji-Lu"] = {
115402,
},
["Golpe do Espírito de Jade"] = {
115405,
},
["Cancelar Pacto Necrótico"] = {
115406,
},
["Cortina de Sombra"] = {
115407,
},
["Shadow Curtain Stalker Cosmetic"] = {
115409,
},
["Maldição de Shan'ze"] = {
115417,
},
["Força Tempestuosa"] = {
115419,
115421,
128137,
261825,
263776,
263777,
263778,
263779,
274822,
274829,
376467,
376475,
376755,
376760,
376767,
404461,
404465,
451580,
451582,
451585,
1251369,
1276798,
1289059,
1289062,
1289065,
1289086,
1289090,
1292460,
1310712,
1310713,
1310714,
1310715,
1310716,
1310717,
1311803,
1315239,
1327777,
},
["Trigger Hermit Hut NPCs"] = {
115420,
},
["Aparição Shan'ze"] = {
115423,
115432,
115434,
115439,
},
["Summon He Softfoot"] = {
115424,
126846,
127673,
},
["Summon Mandori Door"] = {
115426,
},
["Conquista de Feitiço Krastinoviano"] = {
115427,
},
["Focus Energy Aura Canceller"] = {
115429,
},
["Cosmetic - Red Arrow"] = {
115431,
},
["Summon Pei-Wu Door"] = {
115435,
},
["Cutilada Selvagem"] = {
115436,
123997,
123998,
265019,
369563,
395753,
},
["Colocar Explosivos"] = {
115437,
},
["Mandori Gate Entrance Credit"] = {
115442,
},
["Pei-Wu Gate Entrance Credit"] = {
115443,
},
["Lilian Voss Achievement Spell"] = {
115444,
},
["Vagonete de Ji-Lu"] = {
115445,
},
["See Quest Invis 29"] = {
115446,
128574,
},
["See Quest Invis 28"] = {
115447,
},
["See Quest Invis 27"] = {
115448,
},
["See Quest Invis 26"] = {
115449,
},
["Desintoxicação"] = {
115450,
173335,
209192,
218164,
},
["Soltar o Velho Pu Pu"] = {
115452,
116424,
},
["Dentro do barril não adianta: Holding 8 Kegs"] = {
115454,
},
["Dentro do barril não adianta: Holding 6 Kegs"] = {
115461,
},
["Dentro do barril não adianta: Holding 4 Kegs"] = {
115462,
},
["Dentro do barril não adianta: Holding 2 Kegs"] = {
115463,
},
["Esfera Curativa"] = {
115464,
123033,
123055,
125355,
128641,
128643,
128824,
163212,
202531,
205234,
224863,
386049,
386057,
},
["Evocar Vagonete de Ji-Lu"] = {
115468,
},
["Vagonete de Caravana do Monte Neverest"] = {
115475,
},
["Vão Andando"] = {
115479,
123733,
154955,
},
["Pulverizador Antigo"] = {
115481,
},
["Malícia"] = {
115482,
147209,
147229,
1290779,
1290991,
1309774,
},
["Infestado!"] = {
115483,
},
["Player Farm - Summon Infested Green Cabbage"] = {
115484,
},
["Retorcido"] = {
115489,
},
["Player Farm - Summon Wiggling Green Cabbage"] = {
115490,
},
["Summon Hermit Hut NPCs"] = {
115491,
},
["In Tents Channeling: Jilvici Fire Beam"] = {
115499,
},
["Colher Vegetal Retorcido"] = {
115503,
203311,
},
["Start Quest"] = {
115508,
},
["Punho Trovejante"] = {
115509,
455250,
},
["Armadilha Espiritual Shan’ze"] = {
115510,
},
["Libertar Carregador"] = {
115512,
},
["Player Farm - Wiggling Demon Ping"] = {
115513,
},
["Evocar Iaques de Ji-Lu"] = {
115514,
},
["Morte do Baiacu Espinhoso"] = {
115516,
},
["Salto Incapacitante"] = {
115517,
115521,
},
["Player Farm - Summon Voracious Virmen"] = {
115518,
},
["Efeito de Retorção"] = {
115520,
},
["Espírito Enfurecido"] = {
115523,
115524,
115542,
115570,
},
["Wiggling Trigger Aura"] = {
115525,
},
["Evocar Iaques de Ji-Lu 2"] = {
115526,
},
["Fuga do Baiacu Espinhoso"] = {
115527,
},
["Cutilada Espiritual"] = {
115530,
},
["Corrente Farpada"] = {
115531,
115534,
138142,
176552,
178045,
178046,
182529,
},
["Attack Me"] = {
115532,
116344,
116418,
116458,
136411,
},
["Cosmetic - Ball & Chain"] = {
115533,
},
["Evocar Emboscador Mogu"] = {
115538,
},
["Pandaren Prisoners: Interaction Spell"] = {
115540,
},
["Iaques Vão Andando"] = {
115541,
},
["Golpes Desequilibrantes"] = {
115545,
},
["Barris Explosivos"] = {
115550,
1223744,
},
["Barrels of Fun: Wear Barrel Visual"] = {
115553,
},
["Fúria Quílen"] = {
115561,
},
["Chutar o Macaco"] = {
115562,
},
["Player Farm - Wiggling Crop Complete Script Cast"] = {
115563,
},
["Despawn Visual"] = {
115564,
187968,
201956,
},
["Player Farm - Wiggling Crop Complete"] = {
115566,
},
["Monkey Idol: Explode Idol 004"] = {
115567,
},
["Explode Statue Demon Creator Forcecast"] = {
115568,
},
["Player Farm - Crop Appears Poof"] = {
115571,
},
["Summon Shado-Pan Scout"] = {
115577,
},
["Clarão de Aço"] = {
115579,
115581,
115582,
115614,
115615,
115616,
115617,
115627,
115629,
126484,
245998,
268352,
268355,
268356,
268357,
268359,
268373,
268408,
1276630,
},
["Creature - Snow Visual on Cart"] = {
115584,
},
["Trigger Snow Visual"] = {
115585,
},
["Tentadora"] = {
115588,
},
["Player Farm - Summon Alluring Cabbage"] = {
115589,
},
["Evocar Mantídeo Colossal"] = {
115590,
},
["Proteger Vegetais Tentadores"] = {
115591,
},
["Inside the Bug"] = {
115592,
},
["Player Farm - Summon Swooping Plainshawk"] = {
115594,
},
["Player Farm - Alluring Demon Ping"] = {
115595,
},
["Player Farm - Alluring Crop Complete Script Cast"] = {
115596,
},
["Player Farm - Alluring Crop Complete"] = {
115597,
},
["Acertar Mogu na Cara"] = {
115600,
},
["Evocar Lutador Hozen"] = {
115601,
},
["The Savior of Stoneplow: Bug Death"] = {
115603,
},
["Senhorita Fanny"] = {
115605,
},
["The Savior of Stoneplow: Eye Injury"] = {
115608,
},
["Evocar o Outro Shuzborno"] = {
115609,
},
["Auntie Stormstout Cosmetic"] = {
115618,
},
["Salto Brumaré"] = {
115619,
115620,
},
["Águas Evocantes"] = {
115622,
},
["Entorse"] = {
115623,
},
["Jin'yu Corpse Cosmetic"] = {
115624,
},
["Defesas Enfraquecidas"] = {
115630,
159709,
167179,
418755,
},
["Maestria: Sessão de Porrada"] = {
115636,
},
["Unstable Energy Cosmetic"] = {
115637,
},
["Salivar"] = {
115639,
441517,
441519,
441529,
},
["Player Farm - Plot 1 Harvest Cooldown"] = {
115641,
},
["CSA Area Trigger Dummy Timer Aura, Self"] = {
115644,
118501,
},
["Player Farm - Plot 2 Harvest Cooldown"] = {
115645,
},
["Launch Quest - Silverback Payback"] = {
115653,
},
["Dente Perfurante"] = {
115656,
115657,
126922,
170373,
},
["Acenando"] = {
115658,
213360,
},
["Barrels of Fun: Explosion Check"] = {
115659,
},
["Soco Apimentado"] = {
115660,
},
["Lascas de Rocha Verde"] = {
115661,
115662,
115663,
117761,
117762,
},
["Barrels of Fun: Eastern Oil Rig Kill Credit"] = {
115669,
},
["Monkey Idol: Abandon"] = {
115671,
},
["Arma do Pilar Animal"] = {
115672,
},
["Roda Punk"] = {
115674,
},
["Convicção Irrestrita"] = {
115675,
},
["Arremetida Ofensiva"] = {
115676,
115704,
115735,
115736,
115739,
115769,
120789,
120794,
120800,
120807,
120813,
122329,
122519,
122520,
220470,
220471,
261528,
261529,
351567,
433821,
},
["Soco do Dragão"] = {
115680,
},
["Barrels of Fun: Oil Gusher"] = {
115683,
},
["Barrels of Fun: Eastern Oil Rig Cosmetic Aura"] = {
115684,
},
["Barrels of Fun: Cosmetic Phasing Area Check"] = {
115685,
},
["Monkey Idol: Abandon 2"] = {
115686,
},
["Barrels of Fun: Southern Oil Rig Cosmetic Aura"] = {
115688,
},
["Barrels of Fun: Western Oil Rig Cosmetic Aura"] = {
115690,
},
["Usando uma Mochila de Carregador"] = {
115711,
},
["Rafting"] = {
115716,
115841,
116032,
},
["Rafting Visual, Basic"] = {
115720,
},
["Lágrimas de Mogu"] = {
115724,
},
["Player Farm - Summon Plump Green Cabbage"] = {
115726,
},
["Reversão: Punhos de Raio"] = {
115730,
118302,
},
["Desbloquear Torneira de Cerveja"] = {
115732,
},
["Punho Atordoante"] = {
115734,
},
["Summon Packless Packer"] = {
115737,
},
["Espírito da Lança"] = {
115740,
},
["Espírito do Escudo"] = {
115741,
},
["Espírito do Cajado"] = {
115742,
},
["Espírito do Punho"] = {
115743,
},
["Briga de Bêbado"] = {
115744,
},
["Pedra Maciça"] = {
115745,
416233,
},
["Seta Vil"] = {
115746,
131390,
173506,
199100,
211769,
217439,
224082,
229912,
235191,
235906,
235950,
237578,
239022,
240921,
423587,
1242355,
},
["Dança da Lâmina"] = {
115748,
},
["Packless Packer Check"] = {
115749,
},
["Chute Furacão"] = {
115753,
115754,
},
["Barragem de Suprimentos"] = {
115759,
115805,
115806,
116066,
},
["Impacto de Chi"] = {
115761,
126644,
},
["Chapéu de Pirata Hozen"] = {
115762,
},
["Emboscada Sombria"] = {
115763,
115765,
314373,
325245,
331818,
333353,
333442,
333443,
333444,
361189,
361191,
361192,
1272283,
},
["Açoite Vil"] = {
115770,
119913,
247604,
},
["Forma Verdadeira"] = {
115771,
115791,
115792,
115827,
115828,
115829,
151334,
419661,
},
["Lâminas Serrilhadas"] = {
115773,
294901,
1246225,
},
["Grômulo Sem Mochila"] = {
115777,
},
["Rafting Visual, Raccoon"] = {
115779,
},
["Impacto Óptico"] = {
115781,
119911,
173947,
173949,
173954,
174492,
174493,
174494,
174496,
174497,
174498,
},
["Packless Packer pack ping"] = {
115783,
},
["Packless Packer pack ping aura"] = {
115784,
},
["Criar Regador Enferrujado"] = {
115785,
},
["Barrels of Fun: Lit Fuse"] = {
115786,
},
["Sherp it Up Credit"] = {
115787,
},
["Trapaça"] = {
115788,
115809,
115812,
115813,
115814,
115816,
115825,
115826,
126750,
126751,
126752,
166878,
},
["Escudo Impenetrável de Ordo"] = {
115789,
},
["Criar Pulverizador Antigo"] = {
115794,
},
["Barrels of Fun: Southern Oil Rig Kill Credit"] = {
115795,
},
["Barrels of Fun: Western Oil Rig Kill Credit"] = {
115796,
},
["Ferimentos Mortais"] = {
115804,
201075,
201091,
213667,
246249,
378782,
410497,
1261062,
},
["Impacto da Barragem de Suprimentos"] = {
115807,
115880,
115883,
},
["Sherpen Packages Ping"] = {
115810,
},
["Barreira de Nulificação"] = {
115811,
115817,
115856,
120472,
156803,
163134,
163612,
183126,
183131,
264422,
462846,
462847,
462856,
},
["Controle do vagonete"] = {
115815,
115900,
},
["Summon Mogu Executioner"] = {
115818,
115819,
115820,
115822,
},
["Ressequida"] = {
115824,
},
["Tempestade de Ira"] = {
115831,
115832,
119915,
159033,
159034,
},
["Resgatando Yombo"] = {
115835,
},
["Bravura da Matriarca"] = {
115838,
},
["Summon Yombo Companion"] = {
115839,
},
["Sobrecarga de Cobalto"] = {
115840,
},
["Sobrecarga de Jade"] = {
115842,
},
["Sobrecarga de Jaspe"] = {
115843,
},
["Sobrecarga de Ametista"] = {
115844,
},
["Yombo Rescue Credit"] = {
115845,
},
["Easterly Rest: Area Trigger Shademaster Kiryn Talk Controller Aura"] = {
115847,
},
["Forcecast Yombo Rescue Credit"] = {
115849,
},
["Rapidez do Chifre-prateado"] = {
115850,
},
["Petrificação de Cobalto"] = {
115852,
115861,
115864,
131268,
},
["Ira do Estorninho"] = {
115853,
},
["Yombo Yak: General Trigger to Yombo 01"] = {
115854,
},
["Puxe!"] = {
115857,
},
["Player Farm - Summon Stubborn Weed"] = {
115858,
},
["Stubborn Periodic Trigger"] = {
115863,
},
["Cosmetic - Sit Chair High (Lower/Upper Body - High/Low Priority) (Anim Kit)"] = {
115865,
},
["Reanimar"] = {
115870,
155213,
259531,
319149,
},
["Summon Kamu"] = {
115872,
},
["Determinação Furiosa"] = {
115876,
},
["Totalmente Petrificado"] = {
115877,
125091,
210138,
},
["Aranitas Vorazes"] = {
115878,
115881,
115884,
},
["Teimosa"] = {
115894,
},
["Queimado até a morte"] = {
115895,
},
["Bota fogo"] = {
115896,
},
["Yak Herd Quest Credit"] = {
115897,
},
["Forcecast Yak Herder Credit"] = {
115898,
},
["Summon White Tiger"] = {
115901,
},
["Fúria do Tigre Branco"] = {
115903,
115960,
},
["Limitar Carroça"] = {
115904,
116488,
116490,
116491,
116492,
430207,
},
["Despawn Area Triggers"] = {
115905,
124044,
138175,
165609,
172595,
276861,
},
["Solo Limpo"] = {
115906,
},
["Proteção do Altar"] = {
115908,
117750,
117751,
},
["Mortalha da Reversão"] = {
115911,
115958,
115972,
},
["Sabedoria dos Quatro Ventos"] = {
115913,
115916,
},
["Travel Incense: Summon Incense"] = {
115919,
},
["Yaungol Infestado de Sha: Infestado de Sha"] = {
115920,
},
["Snatch Master's Flame Say Trigger"] = {
115930,
},
["Corrente Nhoc Nhoc"] = {
115938,
},
["Cutilada da Fera"] = {
115939,
118455,
118459,
268877,
433984,
433998,
},
["Rosnado Furioso"] = {
115949,
},
["Rapina"] = {
115957,
144285,
178503,
},
["Pisotear Solo Ocupado"] = {
115961,
},
["Player Farm - Summon Squatting Virmen"] = {
115963,
},
["Mojo Potente"] = {
115964,
},
["Proteger os Jovens"] = {
115965,
115968,
240369,
240370,
},
["Player Farm - Occupied Demon Ping"] = {
115966,
},
["Player Farm - Occupied Soil Complete Script Cast"] = {
115967,
},
["Player Farm - Summon Occupied Soil"] = {
115969,
},
["Player Farm - Occupied Soil Complete"] = {
115970,
},
["Protegido"] = {
115971,
132103,
133249,
221484,
229584,
262305,
280072,
298013,
363582,
368860,
406304,
434396,
435443,
435584,
462132,
1250023,
1250061,
1312578,
},
["Garras de Gato"] = {
115973,
},
["Player Farm - Summon Smothered Cabbage"] = {
115975,
},
["Ira da Serpente Jade"] = {
115976,
115988,
},
["Exuberância"] = {
115977,
151156,
167237,
172881,
172882,
172883,
173006,
173008,
173011,
203651,
203652,
219270,
227370,
337563,
337564,
337565,
338474,
338578,
344885,
344886,
344892,
375542,
419975,
422416,
429009,
441412,
441414,
441417,
441418,
441419,
441420,
441469,
1301989,
},
["Alcance Espiritual"] = {
115982,
116158,
118421,
},
["Player Farm - Summon Encroaching Weed"] = {
115985,
},
["Raio Jade"] = {
115986,
116017,
117406,
120869,
126612,
},
["Player Farm - Reverse Cast Summon Encroaching Weed"] = {
115987,
},
["Rugido Estilhaçante"] = {
115990,
146897,
147204,
155529,
158866,
175209,
176604,
211786,
211787,
211788,
211792,
},
["Player Farm - Smothered Crop Complete"] = {
115991,
},
["Erva Invasora Arrancada"] = {
115992,
},
["Bonecas Vodus"] = {
115999,
116000,
},
["Porta de Cenoura"] = {
116005,
},
["Petrificação de Jade"] = {
116006,
116008,
116009,
131269,
},
["Punho de Trovão"] = {
116007,
238131,
242387,
242390,
392985,
393565,
393566,
},
["Veneno Brilhojade"] = {
116010,
},
["Fúria do Punho de Trovão"] = {
116013,
},
["Epicentro"] = {
116018,
116040,
116937,
142551,
142552,
159043,
159044,
159045,
162277,
374819,
},
["Dano próprio 30k"] = {
116020,
},
["Dano próprio 100k"] = {
116021,
},
["Dano próprio 10k"] = {
116022,
},
["Experienced Guide Despawn Trigger"] = {
116024,
},
["Despawn Experiended Guide"] = {
116025,
},
["Febre do Pântano"] = {
116026,
183695,
256034,
},
["Grummle Threat Nuke"] = {
116028,
},
["Grummle Threat Nuke Aura"] = {
116029,
},
["Grummle Ambusher Threat Nuke"] = {
116030,
},
["Grummle Ambusher Threat Nuke Aura"] = {
116031,
},
["Canção de Ninar"] = {
116034,
},
["Rafting Visual, Bombs & Fishing Barrel"] = {
116035,
},
["Petrificação de Jaspe"] = {
116036,
116038,
116044,
131270,
},
["Player Farm - Summon Wild Green Cabbage"] = {
116037,
},
["Petrificação de Amestista"] = {
116057,
116063,
131255,
},
["Petrificação de Ametista"] = {
116060,
},
["Chamas Gormali"] = {
116070,
116071,
},
["Big Monkey Idol Impact"] = {
116072,
},
["Muque"] = {
116073,
306638,
306668,
466525,
},
["Olhar Fulminante do Macaco Furioso!"] = {
116076,
},
["Evocar Rokko"] = {
116083,
},
["Surra de Cipó"] = {
116084,
},
["Control Visual (Horde)"] = {
116085,
430220,
},
["Control Visual (Alliance)"] = {
116086,
430221,
},
["Incenso Iaque"] = {
116088,
},
["Summon Black Ox"] = {
116090,
},
["Força do Boi Negro"] = {
116091,
116096,
443110,
443112,
443113,
443127,
},
["Além-vida"] = {
116092,
117032,
196707,
322719,
},
["Incenso Iaque (aceso)"] = {
116093,
},
["Investida de Boi"] = {
116098,
116099,
147385,
147386,
196728,
},
["Dominância"] = {
116100,
145620,
145632,
328865,
386831,
},
["The Hozen King: Summon Tassle"] = {
116101,
},
["The Hozen King: Summon Yakshoe 02"] = {
116102,
},
["The Hozen King: Summon Rabbitsfoot 01"] = {
116103,
},
["The Hozen King: Summon Exposition Controller"] = {
116104,
},
["The Hozen King: Summon Actors"] = {
116106,
},
["Player Farm - Wild Crop Dominated"] = {
116109,
},
["Player Farm - Wild Crop Complete"] = {
116110,
},
["Bomba de Pesca Goblínica"] = {
116111,
},
["The Hozen King: Summon Chomp Chomp"] = {
116112,
},
["Goblin Fishing Bomb Impact"] = {
116113,
},
["Ocupado"] = {
116114,
263998,
273302,
276034,
286945,
286975,
309515,
1282608,
},
["The Hozen King: Chomp Chomp Credit"] = {
116115,
},
["Player Farm - Summon Runty Green Cabbage"] = {
116116,
},
["Banzé"] = {
116117,
},
["Runty Crop Jump Proc Trigger"] = {
116118,
},
["Pegar Vegetais do Banzé"] = {
116119,
},
["Runty Crop Complete"] = {
116120,
},
["Runty Crop Cleanup Aura"] = {
116137,
},
["Holed Up: Cosmetic Phasing Area Check"] = {
116138,
},
["Ódio Sanguinário"] = {
116140,
127953,
127955,
127956,
148295,
242952,
242953,
251937,
263187,
385827,
},
["Runty Crop Complete Script Cast"] = {
116141,
},
["Escondido: Evocar Jin Barril Quente"] = {
116145,
},
["Escondido: Aura de Jin Barril Quente"] = {
116146,
},
["Holed Up: Summon Mayor Firebough"] = {
116147,
},
["Holed Up: Summon Old Lady Fung"] = {
116149,
},
["Holed Up: Summon Sya Zhong"] = {
116151,
},
["Houndmaster Base Vehicle Record"] = {
116152,
},
["Poder Celestial"] = {
116153,
},
["Punhos de Raio"] = {
116157,
116200,
116225,
116282,
116283,
116291,
116292,
116295,
118533,
118570,
124643,
},
["Runty Crop Boss Whisper"] = {
116159,
},
["Veneno Lampejante"] = {
116160,
},
["No Além"] = {
116161,
116166,
116195,
116260,
216094,
216108,
242866,
245249,
253032,
255441,
255442,
373025,
373026,
373033,
413771,
413772,
},
["Runty Visual: Cabbage"] = {
116165,
},
["Pequena Rajada de Poeira"] = {
116169,
},
["Reposição de Cahchorro 1"] = {
116171,
},
["Evocar Totem Espiritual"] = {
116173,
116174,
116964,
},
["Summon Child 1"] = {
116190,
116196,
},
["Summon Child 2"] = {
116191,
116197,
},
["Névoa Tóxica"] = {
116192,
116193,
116194,
117777,
117778,
144089,
},
["Cobalto Vivo"] = {
116199,
},
["Summon Child 3"] = {
116201,
},
["Player Farm - Summon Tangled Green Cabbage"] = {
116215,
},
["Névoa Sufocante"] = {
116217,
140682,
186338,
186339,
186347,
241182,
241183,
241184,
278823,
},
["CSA Area Trigger Dummy Timer Aura A"] = {
116219,
127973,
131599,
131654,
137519,
194571,
},
["CSA Area Trigger Dummy Timer Aura B"] = {
116220,
127974,
131600,
138041,
},
["CSA Area Trigger Dummy Timer Aura C"] = {
116221,
127975,
138053,
},
["Cutilada do Cachorro"] = {
116222,
},
["Estilhaços de Jade"] = {
116223,
},
["Dentes Rasgantes"] = {
116224,
357938,
},
["Lançar Saque"] = {
116226,
117995,
},
["Fio Frágil da Vida"] = {
116227,
121475,
},
["Reposição de Cahchorro 2"] = {
116229,
},
["Emaranhado"] = {
116233,
203321,
263196,
265277,
408556,
408777,
412051,
431612,
440179,
463278,
1237380,
1247202,
1252101,
1259356,
1303827,
},
["Poça Ametista"] = {
116235,
130774,
132301,
},
["Tanglevine Beam"] = {
116236,
},
["Despawn Summons"] = {
116237,
118263,
207301,
208217,
256020,
259334,
358286,
},
["Puxando Vinhas Emaranhadas"] = {
116242,
203318,
},
["Reverse Cast Tanglevine Beam"] = {
116243,
},
["Tangled Crop Complete"] = {
116248,
},
["Asas da Esperança"] = {
116252,
116253,
116254,
},
["Espeto de Ódio"] = {
116255,
116256,
},
["Veneno Esmeralda"] = {
116258,
},
["Yeast Spawn Cosmetic"] = {
116259,
},
["MODELO DE FERRARIA"] = {
116266,
},
["Golden Verming Achievement Spell"] = {
116270,
},
["Conquista de Feitiço Grudenta"] = {
116271,
},
["Explosão da Mina de Cobalto"] = {
116281,
},
["Smash! Achievement Spell"] = {
116286,
},
["Finale Completion Phase"] = {
116289,
116290,
135646,
135820,
},
["Flag Control Visual"] = {
116296,
},
["Desaparecedor de Saltídeos"] = {
116299,
},
["Jade Vivo"] = {
116301,
},
["Jaspe Vivo"] = {
116304,
},
["Summon Leven Dawnblade"] = {
116306,
},
["Player Farm - Plots 5-8"] = {
116309,
},
["Player Farm - Summon Plot 3"] = {
116310,
},
["Player Farm - Summon Plot 4"] = {
116311,
},
["Player Farm - Summon Plot 5"] = {
116314,
},
["Player Farm - Summon Plot 6"] = {
116315,
},
["Player Farm - Summon Plot 7"] = {
116316,
},
["Horde Hub Swap Scene"] = {
116317,
},
["Golden Verming Cosmetic"] = {
116320,
},
["Ametista Vivo"] = {
116322,
},
["Monkey Idol: Statue 1 Destroyed"] = {
116326,
},
["Monkey Idol: Idol Status Check"] = {
116327,
},
["Player Farm - Plot 3 Guardian Aura"] = {
116331,
},
["Player Farm - Plot 4 Guardian Aura"] = {
116332,
},
["Player Farm - Plot 5 Guardian Aura"] = {
116333,
},
["Player Farm - Plot 6 Guardian Aura"] = {
116334,
},
["Player Farm - Plot 7 Guardian Aura"] = {
116336,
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
["Nahassa Injured Anim"] = {
116342,
},
["Mordida Mortal Febril"] = {
116343,
},
["Player Farm - Plots 9-12"] = {
116347,
},
["Morrendo"] = {
116348,
208394,
208396,
384640,
436197,
436198,
},
["Jogar Sementes de Repolho Verde"] = {
116356,
},
["Arado Superior"] = {
116357,
},
["Master Plow Effect - Untilled Soil"] = {
116358,
},
["Plow Charge Trigger"] = {
116359,
},
["Monkey Idol: Statue 2 Destroyed"] = {
116360,
},
["Monkey Idol: Statue 3 Destroyed"] = {
116361,
},
["Força do Espírito"] = {
116363,
274762,
274771,
274774,
387276,
},
["Velocidade Arcana"] = {
116364,
116365,
116939,
},
["Boss Emote - PH"] = {
116368,
},
["Evocar Carpa Magrela"] = {
116369,
},
["Monkey Idol: Statue 5 Destroyed"] = {
116370,
},
["Pescaria Hozen"] = {
116371,
119734,
},
["Carregando um Peixe"] = {
116375,
129722,
184091,
},
["USE ME"] = {
116391,
116395,
},
["Packless Packer Cleanup"] = {
116400,
},
["Trigger Snow Visual (Off)"] = {
116402,
},
["The Show Must Go On!: Fire Rockets"] = {
116407,
},
["Fisgar Peixe"] = {
116408,
},
["Disparando"] = {
116413,
189100,
263397,
263701,
279640,
290203,
452681,
452689,
452694,
},
["Forcecast Attack Me"] = {
116419,
},
["Physical Proc Trinket"] = {
116420,
},
["Meditation Timer Bar"] = {
116421,
},
["Bônus de Berloque 1"] = {
116422,
},
["Ídolo Catador Hozen"] = {
116425,
},
["All Caster Proc Trinket"] = {
116426,
},
["Healer Proc Trinket"] = {
116427,
},
["Spell DPS Proc Trinket"] = {
116428,
},
["Medalhão do Grilo Cantador"] = {
116431,
116432,
117642,
117652,
},
["Medalhão da Víbora do Bosque"] = {
116435,
116436,
117643,
117653,
},
["Medalhão da Víbora Coral"] = {
116437,
116438,
},
["The Show Must Go On!: Cannon A Aura"] = {
116440,
},
["The Show Must Go On!: Cannon A Kill Credit"] = {
116442,
},
["The Show Must Go On!: Reset Cannon Animation"] = {
116443,
},
["The Show Must Go On!: Cannon B Aura"] = {
116444,
},
["The Show Must Go On!: Cannon B Kill Credit"] = {
116445,
},
["The Show Must Go On!: Cannon C Aura"] = {
116446,
},
["The Show Must Go On!: Cannon C Kill Credit"] = {
116447,
},
["Medalhão Cevada Flamejante"] = {
116448,
116449,
117645,
117655,
},
["Ídolo de Moscâmbar"] = {
116450,
116451,
117646,
117656,
},
["Emblema de Conta de Seda"] = {
116452,
116453,
117647,
117657,
},
["Emblema da Moa Espelhada"] = {
116454,
116455,
},
["Emblema Pataverde"] = {
116456,
116457,
},
["Descargas de Vida"] = {
116460,
116461,
117650,
117660,
},
["Ídolo de Jade Fumê"] = {
116462,
116463,
117651,
117661,
},
["Huck Fish Visual"] = {
116465,
129726,
},
["Holed Up: Goo Flow State Wheat Beer"] = {
116466,
},
["Shado-Pan Retreat: Area Trigger Master Chong Talk Controller Aura"] = {
116469,
},
["Angry Monkey Totem"] = {
116470,
},
["Olhos do Ídolo"] = {
116472,
121892,
122390,
},
["Summon Grummle Yak Herd"] = {
116473,
},
["Armadilha de Estacas Fluviaço"] = {
116474,
},
["Completou Teste"] = {
116477,
},
["Evocar Vagonetes"] = {
116478,
116479,
},
["Make Vehicle"] = {
116480,
160363,
},
["Explosão da Cesta"] = {
116482,
},
["Golden Banana FX"] = {
116483,
},
["A Banana Dourada"] = {
116484,
116485,
},
["Ride Player"] = {
116489,
},
["Essência Misteriosa"] = {
116497,
},
["Fragmento Etéreo"] = {
116498,
},
["Cristal de Sha"] = {
116499,
},
["Cutucar Armadilha Fluviaço"] = {
116500,
},
["Abandonar Teste"] = {
116502,
},
["Soltando Bombas"] = {
116503,
},
["Lute Pela Vida"] = {
116504,
116506,
},
["Ladrilhos Energizados"] = {
116505,
116507,
116509,
116541,
116542,
116561,
116579,
},
["Abater Grômulo"] = {
116511,
},
["Summon Zhi"] = {
116517,
},
["Aura de Zhi, o Harmonioso"] = {
116519,
},
["Summon Golden Lotus Warrior"] = {
116520,
116521,
},
["Lançar Balsa"] = {
116528,
},
["Reduzir Potência"] = {
116529,
127260,
127321,
263780,
311403,
},
["Cerveja Kobeyaque"] = {
116532,
},
["Jabe no Tubarão"] = {
116533,
},
["Meia Armadura"] = {
116537,
},
["Armadura Completa"] = {
116540,
},
["Visual: Punch Shark"] = {
116544,
},
["Explosivos Trólicos"] = {
116545,
},
["Conduto de Energia"] = {
116546,
116598,
116604,
116661,
116663,
132265,
154294,
154315,
166168,
177587,
337724,
},
["Clear the Battlements: Spearthrower Spear Cosmetic"] = {
116547,
},
["Parede de Falange"] = {
116549,
135339,
},
["Pancada Energizante"] = {
116550,
116556,
},
["Move Slide"] = {
116552,
},
["Disparar Canhão Antiaéreo"] = {
116553,
116554,
116555,
},
["Desativar Conduto de Energia"] = {
116558,
},
["Abandon Vehicle"] = {
116559,
250663,
252301,
253317,
254375,
},
["Evocar Bomba Trólica"] = {
116564,
},
["Lança de Raio"] = {
116570,
116614,
116625,
136828,
},
["Bênção do Caminhante das Águas"] = {
116571,
},
["Armas Elétricas"] = {
116580,
},
["Centelha de Fogo Indômito"] = {
116583,
116586,
116587,
116717,
116784,
116924,
116925,
},
["Old Poot Poot Aura"] = {
116585,
},
["Cosmetic - Hiding Grummle Hat"] = {
116588,
},
["Montando o Velho Pu Pu"] = {
116589,
},
["Névoa do Andarilho das Lendas"] = {
116590,
},
["Old Poot Poot Aura Ping"] = {
116597,
},
["Retaliar"] = {
116599,
118546,
118547,
193090,
193109,
307345,
333431,
1238623,
1250178,
1259830,
},
["Reação Rápida"] = {
116600,
},
["Timer Aura to Teleport"] = {
116601,
117755,
},
["Timer Aura to Update"] = {
116603,
},
["Caçada Trólica"] = {
116606,
116607,
116608,
120942,
},
["Escalada de Montanha"] = {
116609,
},
["See Lorewalker Mist"] = {
116611,
},
["Swirling Mists Visual"] = {
116613,
},
["Croc Tale: Summon Actor A"] = {
116618,
},
["Croc Tale: Summon Actor B"] = {
116619,
},
["Great Wall Boss 3 Big Add Spawn Periodic Effect"] = {
116620,
},
["Great Wall Boss 3 Big Add Spawn Periodic Trigger"] = {
116621,
},
["Croc Tale: Summon Actor C"] = {
116622,
},
["Croc Tale: Transform to Crocolisk"] = {
116623,
},
["Círculo de Jade"] = {
116624,
116632,
},
["Croc Tale: Transform to Fish"] = {
116626,
},
["Croc Tale: Transform to Shark"] = {
116627,
},
["Croc Tale: Transform to Hozen"] = {
116628,
},
["Croc Tale: Transform to Pandaren"] = {
116629,
},
["Croc Tale: Summon Controller"] = {
116630,
},
["Ensinamentos do Monastério"] = {
116645,
202090,
},
["Shark Ride Grip Aura"] = {
116668,
},
["Vivificar"] = {
116670,
157851,
242693,
242694,
283006,
283775,
290817,
458601,
},
["Segura Firme"] = {
116671,
269442,
},
["Tranco de Tubarão"] = {
116672,
},
["Energia da Criação"] = {
116673,
116805,
117734,
117735,
117766,
127758,
176794,
177478,
},
["Energy Cascade Targeting"] = {
116674,
},
["Shark Ride Periodic Energize Trigger"] = {
116679,
},
["Chá do Foco do Trovão"] = {
116680,
231876,
},
["Shark Grip Periodic Controller Aura"] = {
116682,
},
["Empurrar Margaridas"] = {
116683,
},
["Push Daisy Aura"] = {
116684,
},
["Keg Bob-Omb!: Treelauncher Spear Cosmetic"] = {
116687,
},
["Water Spout Warning"] = {
116695,
118029,
},
["Water Spout Burst"] = {
116696,
118030,
},
["Trigger Random Water Spout"] = {
116697,
},
["Presença de Chi-Ji"] = {
116701,
},
["Aura da Presença de Chi-Ji"] = {
116702,
},
["Cosmetic - Loot Sparkles LARGE (Mod Aura Vision 2)"] = {
116703,
},
["Dádiva da Garça Ceruleana"] = {
116704,
},
["Golpe Mão de Lança"] = {
116705,
131772,
173320,
209150,
282315,
283774,
},
["Dádiva da Garça de Bronze"] = {
116707,
},
["Dádiva da Garça Carmesim"] = {
116708,
},
["Ligeireza"] = {
116710,
253065,
},
["Atrair Chamas"] = {
116711,
246903,
},
["Bônus de Berloque 2"] = {
116718,
},
["Bônus de Berloque 3"] = {
116719,
},
["Medalhão do Catador"] = {
116720,
116763,
},
["Emblema do Catador"] = {
116721,
116764,
},
["Medalha do Catador"] = {
116722,
116765,
},
["Insígnia do Catador"] = {
116723,
116766,
},
["Distintivo do Catador"] = {
116724,
116767,
},
["Queda de Raio"] = {
116725,
123795,
123798,
127252,
127467,
127552,
138271,
138272,
138273,
229471,
229479,
242284,
274085,
330757,
373487,
373494,
373535,
373555,
373557,
373565,
375451,
390361,
397358,
400635,
427514,
427515,
427516,
427517,
},
["Fúria dos Presa Quebrada"] = {
116738,
},
["Sacrificar Grômulo"] = {
116758,
},
["Chute Blecaute!"] = {
116768,
},
["Defesa Concentrada"] = {
116778,
},
["Gás Titânico"] = {
116779,
116782,
116803,
118320,
118327,
},
["USEME"] = {
116780,
},
["Regaining Honor: Zhen's Banner - Player"] = {
116785,
},
["Fogo de Arquimonde"] = {
116787,
},
["Regaining Honor: Summon Zhen's Banner"] = {
116788,
},
["Emboscada do Macaco"] = {
116792,
},
["Evocar Emboscada do Macaco"] = {
116794,
116795,
116796,
},
["Montaria Zandalari"] = {
116797,
116806,
116807,
116884,
},
["Cavalgar Kher Shan"] = {
116798,
},
["Marcar Depósito de Kafa'boda"] = {
116799,
},
["Regaining Honor: Carrying Zhen's Banner"] = {
116800,
},
["AICast: Get Kafa'goot Beans"] = {
116801,
},
["Avatar de Jade"] = {
116802,
},
["Golpe Oportunista"] = {
116808,
116809,
274254,
316322,
1217999,
},
["Summon Water Spout"] = {
116810,
},
["Armadura Magnética"] = {
116815,
117193,
},
["Infusão em Fogo Indômito"] = {
116816,
116817,
116821,
116927,
116929,
116940,
271014,
271615,
460198,
},
["Magnetizado"] = {
116818,
117195,
386756,
386773,
},
["Estado Emboscado"] = {
116820,
},
["Conduto para o Reino Espiritual"] = {
116827,
122180,
122181,
},
["Regaining Honor: Zhen's Banner - Humongous"] = {
116828,
},
["Energia Concentrada"] = {
116829,
295246,
295248,
295251,
295252,
299335,
299337,
},
["Bagarai"] = {
116830,
116831,
116832,
},
["Canalizando"] = {
116833,
171199,
171201,
244818,
248445,
250853,
250897,
254735,
269022,
272181,
274382,
274385,
274390,
274632,
340069,
350817,
359491,
374474,
384952,
443309,
463255,
1285407,
1289512,
1298321,
1298404,
1314419,
},
["Arco Devastador"] = {
116835,
117003,
117005,
117006,
124946,
126032,
},
["Luxúria do Tigre"] = {
116841,
124009,
},
["Anel da Paz"] = {
116844,
142895,
237371,
},
["Bananarangue"] = {
116845,
125311,
125317,
125321,
},
["Rolling Downhill: Quest Accept"] = {
116846,
},
["Vento Impetuoso de Jade"] = {
116847,
148187,
163316,
163317,
237618,
261715,
281955,
443626,
451505,
},
["Entregando um Barril Bomba"] = {
116848,
},
["Casulo de Vida"] = {
116849,
165128,
209194,
343744,
},
["Expressão do Chefe de Segurando no Tubarão Negativo"] = {
116861,
},
["Noia de Kafa"] = {
116863,
116958,
117164,
},
["Ressaca de Kafa"] = {
116864,
116952,
},
["Efeito Doido de Kafa"] = {
116865,
},
["Doido de Kafa"] = {
116866,
116953,
1258023,
},
["Teach Visual (DNT)"] = {
116882,
},
["Mortalha do Purgatório"] = {
116888,
},
["Change Seat - 1"] = {
116891,
},
["Change Seat - 2"] = {
116894,
},
["Change Seat - 3"] = {
116895,
},
["Change Seat - 4"] = {
116896,
},
["Change Seat - 5"] = {
116897,
},
["Change Seat - 6"] = {
116898,
},
["Change Seat - 7"] = {
116899,
},
["Change Seat - 8"] = {
116900,
},
["Quest - Kun-Lai Summit - Summon Keg Bomb"] = {
116913,
},
["Barril Bomba"] = {
116914,
121010,
121011,
122425,
125279,
},
["Rolling Downhill: Keg Bomb Run -> Walk"] = {
116919,
},
["Reversão: Centelha de Fogo Indômito"] = {
116922,
118307,
},
["Bomba Tigre"] = {
116923,
117037,
117060,
},
["Keg Bob-Omb!: Keg Bomb Exit Spell"] = {
116928,
},
["Keg Bob-Omb!: Keg Bomb Exit Master"] = {
116930,
},
["Keg Bob-Omb!: Proximity Master"] = {
116933,
},
["Keg Bob-Omb!: Proximity Master Effect"] = {
116934,
},
["Mascote Mecânico Totalmente Armificado"] = {
116935,
},
["Reversão: Epicentro"] = {
116936,
118300,
},
["Reversão: Velocidade Arcana"] = {
116938,
118305,
},
["Summon Red Crane"] = {
116941,
142716,
},
["Tiger Master Weapon Aura (Left)"] = {
116944,
},
["Tiger Master Weapon Aura (Right)"] = {
116945,
},
["Keg Bob-Omb!: Shoot Me Master"] = {
116950,
},
["Keg Bob-Omb!: Shoot Me Master Effect"] = {
116951,
},
["Pulso de Energia (Positivo)"] = {
116954,
},
["Pulso de Energia (Negativa)"] = {
116955,
},
["Pandaren Alliance Teleport"] = {
116957,
},
["Keg Bob-Omb!: Cosmetic Shoot - Always Miss"] = {
116959,
},
["Corte do Vento do Tigre"] = {
116960,
116961,
},
["Pandaren Horde Teleport"] = {
116962,
},
["Grande Troll Zandalari"] = {
116966,
},
["Asas da Segurança"] = {
116967,
},
["Arc Left"] = {
116968,
},
["Mordida Destruidora"] = {
116970,
309801,
},
["Arc Right"] = {
116971,
},
["Arc Center"] = {
116972,
},
["Cascata de Energia"] = {
116973,
116975,
116976,
116978,
116991,
117318,
119722,
122198,
122199,
},
["Pedra Estilhaçante"] = {
116977,
309802,
334932,
},
["Gate of Winter's Blossom: Area Trigger Wu Kao Blake Talk Controller Aura"] = {
116979,
},
["Aura de Fortificar Pedra"] = {
116980,
},
["Retorno da Bomba Tigre"] = {
116981,
},
["Frenesi Protetor"] = {
116982,
145365,
161182,
175586,
},
["Comer"] = {
117705,
134321,
192410,
192418,
192419,
213306,
213392,
236747,
248211,
250264,
257823,
258168,
258270,
267631,
270392,
276030,
280927,
283383,
360693,
392481,
407750,
413736,
1216742,
1217108,
1232891,
},
["Drenagem de Energia"] = {
117707,
181500,
181502,
181503,
212103,
},
["Gate of Winter's Blossom: Area Trigger Tiger Adept Leesa Li Talk Controller Aura"] = {
116983,
},
["Cradle of Chi-Ji: Summon Thelonius"] = {
116984,
},
["Cradle of Chi-Ji: Summon Kuo-Na"] = {
116986,
},
["Cradle of Chi-Ji: Summon Yan"] = {
116987,
},
["Gate of Winter's Blossom: Area Trigger Wu Kao Maikee Talk Controller Aura"] = {
116988,
},
["Trigger Ji Guardian Exit"] = {
116992,
},
["Chamas Ônix"] = {
116996,
},
["Go Shadow"] = {
116999,
},
["Become Boss Shadow"] = {
117001,
},
["Acessa o Mundo Espiritual"] = {
117002,
},
["Avatar do Desespero"] = {
117007,
},
["Stand Anim Replacement"] = {
117008,
1217447,
},
["Elementalista Primevo"] = {
117013,
},
["Ba Lo-Fo"] = {
117015,
},
["Summon Aysa, Cave of Scrolls Intro COVER"] = {
117016,
},
["Challenge Accepted: See Invis 16 Aura"] = {
117017,
},
["Easterly Rest: Area Trigger Rivett Clutchpop Talk Controller Aura"] = {
117029,
},
["Trigger Jump to Front Right"] = {
117033,
},
["Trigger Jump to Front Left"] = {
117034,
},
["Trigger Jump to Back Right"] = {
117035,
},
["Trigger Jump to Back Left"] = {
117036,
},
["Trigger Continuous Water Spouts"] = {
117038,
},
["Easterly Rest: Area Trigger General Nazgrim Talk Controller Aura"] = {
117049,
},
["Capacete das Profundezas 2.0"] = {
117053,
},
["Water Spout Quest Credit"] = {
117054,
},
["Water Spout Geyser Aura"] = {
117057,
118031,
},
["Cradle of Chi-Ji: Friendly Aura"] = {
117074,
},
["Vento do Tigre"] = {
117078,
117079,
117089,
},
["Westerly Rest: Area Trigger Sully Talk Controller Aura"] = {
117082,
},
["Sonhos Travessos do Chapéu dos Tolos"] = {
117100,
},
["Westerly Rest: Area Trigger Mishka Talk Controller Aura"] = {
117107,
},
["Westerly Rest: Area Trigger Admiral Taylor Talk Controller Aura"] = {
117117,
},
["Escudo Sifonante"] = {
117203,
117209,
117240,
117716,
117717,
117736,
117740,
117744,
117754,
117763,
117781,
118071,
118384,
118523,
121296,
},
["Cruzado de Direita"] = {
117215,
},
["Massa Crítica"] = {
117216,
201668,
231630,
276900,
278407,
304841,
},
["Corrupted Waters"] = {
117217,
},
["Chute Varredor"] = {
117222,
},
["Reflexos do Caos"] = {
117225,
},
["Energizado"] = {
117230,
127395,
137969,
138947,
138948,
145050,
148714,
173264,
173676,
184258,
190678,
190765,
233960,
237937,
294949,
297318,
362326,
363278,
363279,
365637,
370573,
371058,
401019,
407213,
441182,
1234531,
1246554,
1253206,
1287498,
},
["Cleansing Waters"] = {
117250,
117268,
},
["Fúria Controlada"] = {
117275,
},
["Bomba Tigre: EXPLODIR!"] = {
117279,
},
["Batida do Fundo do Mar"] = {
117287,
},
["Retorno do Vento do Tigre"] = {
117298,
},
["Phase Transition (Shield)"] = {
117303,
},
["Rolamento de Combate"] = {
117312,
117314,
117326,
},
["Cura Sedenta de Sangue"] = {
117313,
1283442,
},
["Evocar Cascata de Energia"] = {
117338,
117339,
122200,
},
["Corrupção Opressora"] = {
117351,
117353,
291233,
},
["Garra de Torno"] = {
117372,
129438,
},
["Caranguejar!"] = {
117380,
},
["Chafurdar no Desespero"] = {
117385,
},
["Seletor de Alvo do Vento do Tigre"] = {
117391,
},
["Matriz de Energia (Negativa)"] = {
117393,
},
["Matriz de Energia (Positiva)"] = {
117394,
},
["A Fair Trade: Summon Kota Kon"] = {
117397,
},
["Summon Deep Sea Aggressor"] = {
117400,
},
["Forcecast Summon Deep Sea Aggressor"] = {
117403,
},
["A Fair Trade: Summon Burrberry"] = {
117404,
},
["Salto Agressivo"] = {
117407,
160334,
160335,
},
["A Fair Trade: Pick up Burrberry"] = {
117410,
},
["Panela de Beberagem"] = {
117426,
},
["Tocha Giratória"] = {
117428,
},
["Bolhas Verdes"] = {
117429,
},
["Ver Tocha Quebrada"] = {
117432,
},
["Choque da Enguia Dojani"] = {
117434,
},
["Escarro Profano"] = {
117440,
},
["Ruptura de Mar Profundo"] = {
117456,
117467,
},
["Evocar Tocaieiro Sumprush"] = {
117458,
},
["Summon Torch"] = {
117461,
},
["Saquear Tocha"] = {
117469,
},
["Garrafada Curativa dos Pandarens"] = {
117472,
},
["Está Vindo para Cá!"] = {
117474,
117475,
},
["Raiva Líquida"] = {
117476,
456933,
1304364,
},
["Torch Trigger"] = {
117477,
},
["Estocada Iminente"] = {
117485,
},
["Atira-lanças"] = {
117490,
},
["Deep Sea Nightmare Completion, See Invis 10"] = {
117491,
},
["See Invis: Deep Sea Nightmare Completion"] = {
117492,
},
["Aysa Crashed Ship Guardian Aura"] = {
117496,
},
["A Fair Trade: Completion Event"] = {
117498,
},
["Forcecast Summon Aysa, Cinematic Intro"] = {
117499,
},
["Filhote de Tocaieiro"] = {
117502,
},
["Sombras Imortais"] = {
117504,
117506,
117514,
117529,
250502,
250503,
},
["Xiao Li Healing Tracker Proc"] = {
117505,
},
["Xiao Heal Tracker Dummy"] = {
117508,
},
["Toque do Sha"] = {
117510,
117519,
},
["Phase Shift: Destroyed Fishing Village Intro State"] = {
117527,
},
["Quest - Kun-Lai Summit - Emergency Care:Award Heal Credit"] = {
117534,
},
["Ancient Evil Quest Abandon"] = {
117535,
},
["Sombras Aglutinantes"] = {
117539,
117558,
117590,
391242,
391243,
391244,
},
["Xiao Follower Summon"] = {
117542,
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
["Acumulo de Encolhimento"] = {
117550,
117554,
},
["Deep Sea Boss Death Invis/Phase"] = {
117555,
},
["Monte-me"] = {
117559,
117560,
117893,
117894,
369313,
369314,
},
["Colhendo Dúvida"] = {
117570,
117571,
},
["Ping Beast"] = {
117578,
134928,
},
["Porrete"] = {
117586,
259872,
288819,
},
["Golgoss Summon FX"] = {
117593,
},
["Ji Crashed Ship Guardian Aura"] = {
117598,
},
["Forcecast Summon Ji, Cinematic Intro"] = {
117600,
},
["Raiva do Sha"] = {
117609,
},
["Forcecast Cinematic Blackout"] = {
117610,
},
["Visual do Disparo Aprisionador"] = {
117614,
118306,
},
["Cinematic End Credit/Teleport"] = {
117615,
},
["The Burlap Grind: Begin Ride"] = {
117621,
},
["Suicídio, sem Sangue, sem Registro"] = {
117624,
},
["Quest - Kun-Lai Summit - Emergency Care:Escort Despawn Force"] = {
117641,
},
["Medalhão da Cobra Coral"] = {
117644,
117654,
},
["Emblema do Corre-espelhos"] = {
117648,
117658,
},
["Ídolo Pataverde"] = {
117649,
117659,
},
["Quest - Kun-Lai Summit - Emergency Care: Despawn Summons"] = {
117662,
},
["Evocar Sementinos"] = {
117664,
119093,
131110,
},
["Limites da Realidade"] = {
117665,
131498,
},
["Summon Shado-Pan 1"] = {
117670,
},
["Lanche de Hozen"] = {
117671,
117673,
},
["Hozen Snack - Stun and Trigger"] = {
117672,
},
["Ride Vehicle Seat 2 (Death Cancels)"] = {
117674,
},
["Mão Pesada"] = {
117675,
117676,
156135,
156138,
179003,
179004,
416192,
1235088,
},
["Poison Visual Effect"] = {
117678,
},
["Veneno Escama-da-sombra"] = {
117681,
},
["Suor Sombrio"] = {
117682,
},
["Sombras Carregadas"] = {
117684,
117685,
},
["Trigger Ambush Event"] = {
117686,
},
["Evocar Guerreiro Mogu"] = {
117689,
117742,
},
["Máscara de Sha - Raiva"] = {
117691,
},
["Estandarte"] = {
117692,
255296,
378085,
394130,
394132,
394133,
394290,
394812,
394813,
394815,
421899,
422539,
422540,
422543,
},
["Fragmento de Cristal de Jade"] = {
117702,
},
["Evocar Sho Lien"] = {
117703,
},
["Bomba de Fumaça!"] = {
117704,
},
["Grito Enlouquecedor"] = {
117708,
},
["Crush Trigger"] = {
117709,
},
["Vórtice de Energia"] = {
117713,
129472,
129473,
132233,
},
["Malho do Desespero"] = {
117715,
},
["Alma Frágil"] = {
117723,
},
["Vórtice de Carga"] = {
117727,
118965,
118983,
},
["Fazendo a Passagem"] = {
117730,
},
["Líder do Bando"] = {
117738,
117760,
140070,
202626,
202636,
289241,
},
["Armadilha Espiritual Shan'ze"] = {
117741,
117743,
},
["Alliance Hub Swap Scene"] = {
117745,
},
["Evocar Fagulha Titânica"] = {
117746,
},
["Nazgrim Chat Timer Aura"] = {
117764,
},
["Taxi Spline - Neverrest Peak -> Valley of Emperors"] = {
117768,
},
["Parede de Luz Pronta"] = {
117770,
117775,
},
["Mão Pesada (Passiva)"] = {
117771,
},
["Sacar Escudo"] = {
117776,
},
["Mostra os Chifres!"] = {
117779,
},
["Uivo Selvagem"] = {
117780,
},
["A cura de Shen-zin Su"] = {
117783,
},
["Curando a ferida de Shen-zin Su"] = {
117784,
117932,
},
["Taylor Chat Timer Aura"] = {
117785,
},
["Abatendo Animal"] = {
117787,
},
["Plantar Estandarte"] = {
117788,
},
["Energia Estável"] = {
117789,
},
["Começar Cena Tartaruga Curada"] = {
117790,
},
["Throw Torches A"] = {
117792,
},
["Throw Torches B"] = {
117794,
},
["Throw Torches C"] = {
117796,
},
["Throw Torches D"] = {
117798,
},
["Throw Torches E"] = {
117800,
},
["Throw Torches F"] = {
117802,
},
["Arremessar Tochas"] = {
117805,
},
["Usando Tochas"] = {
117806,
},
["Bastião de Poder"] = {
117809,
144569,
},
["Super Profanação"] = {
117811,
},
["Repulsão de Jahesh"] = {
117813,
},
["Vontade dos Tocaieiros da Bruma Efeito"] = {
117815,
},
["Vontade dos Tocaieiros da Bruma"] = {
117817,
},
["Escudo de Raio de Jahesh"] = {
117820,
},
["Queimando Incenso de Juta"] = {
117821,
},
["Cosmetic - Fireball to Random Loc"] = {
117822,
},
["Lançar Cerveja"] = {
117830,
276213,
1238359,
},
["Pensamento Louco"] = {
117833,
},
["Delirante"] = {
117837,
295850,
},
["Garra de Tigre"] = {
117840,
},
["Fortalecido"] = {
117843,
126736,
},
["Remove Wreckage Ping"] = {
117848,
},
["Chute da Sombra"] = {
117851,
117852,
},
["Eu fui atingido!"] = {
117853,
},
["Oportunidade Crescente"] = {
117854,
132422,
},
["Destroços Soltos"] = {
117855,
},
["Summon Possessed Loose Wreckage"] = {
117857,
},
["Evocar Alvo do Boi"] = {
117859,
},
["Ox Target Summon Trigger"] = {
117860,
},
["Parede de Luz"] = {
117865,
117964,
117999,
},
["Campeão da Luz"] = {
117866,
120268,
},
["Ataque Dorsobrilho"] = {
117867,
117872,
},
["Impulso do Boi"] = {
117868,
117869,
},
["Toque dos Titãs"] = {
117870,
117874,
117875,
117876,
130287,
},
["Unbalanced Strike Periodic Check Forcecast"] = {
117871,
},
["Destroços Voadores"] = {
117873,
},
["Lança de Orbiss"] = {
117879,
},
["Cospe-bucho"] = {
117880,
117881,
},
["Evocar Chute da Sombra"] = {
117883,
117884,
},
["Mudando de Fase"] = {
117885,
117886,
},
["Brew Bubble Visual"] = {
117890,
},
["Comida de Peixe"] = {
117897,
117898,
222682,
},
["Liberar Vapor"] = {
117900,
182779,
270400,
463949,
},
["Coletar Vapor"] = {
117901,
},
["Gather Steam Aura"] = {
117902,
},
["Ghostly Visual"] = {
117904,
},
["Essência Corrompida Maior"] = {
117905,
118190,
},
["Maestria: Lutador Evasivo"] = {
117906,
},
["Maestria: Rajada de Brumas"] = {
117907,
},
["Ordens para Flanquear"] = {
117910,
},
["Fluxo de Estabilidade"] = {
117911,
117912,
},
["Aniquilação Total"] = {
117914,
129711,
132232,
},
["Golpe Descendente"] = {
117917,
117918,
251166,
271449,
277294,
316954,
342570,
357932,
},
["Energia Propagante"] = {
117919,
117944,
117945,
258220,
258226,
1221483,
1221484,
},
["Ataques Massivos"] = {
117920,
175745,
},
["Ataque Massivo"] = {
117921,
175756,
},
["Menina Bonita"] = {
117922,
},
["Summon Taran"] = {
117927,
},
["Summon Taoshi"] = {
117929,
119745,
121549,
121675,
121773,
122467,
124158,
129220,
129221,
},
["Sopro de Lama"] = {
117931,
},
["Mists' Opportunity: Summon Orbiss"] = {
117937,
},
["Mists' Opportunity: Summon Golgoss"] = {
117938,
},
["Mists' Opportunity: Summon Arconiss"] = {
117939,
},
["Cosmetic - Caster Death"] = {
117940,
},
["Mists' Opportunity: Complete"] = {
117941,
},
["Expelled Corruption"] = {
117943,
},
["Cosmetic - Grummlecrate"] = {
117947,
},
["Circuito Fechado"] = {
117949,
117951,
},
["Fighting Healer Rescued Aura"] = {
117950,
},
["Raio Jade Crepitante"] = {
117952,
117953,
117959,
123333,
131576,
172724,
209181,
390255,
},
["Materializar Protetor"] = {
117954,
117958,
},
["Corrupção Expelida"] = {
117955,
144480,
144547,
145134,
370023,
370024,
370025,
},
["Desarmar Armadilha"] = {
117956,
},
["Sopro Celestial"] = {
117960,
124947,
199640,
199641,
199656,
214411,
325210,
325212,
325213,
},
["Escudo Impenetrável"] = {
117961,
139230,
},
["Choque Jade Crepitante"] = {
117962,
449891,
},
["Quest - Start Funeral Event"] = {
117963,
},
["Quest - Kun-Lai Summit - Spawn Gravestone 2"] = {
117965,
},
["Quest - Kun-Lai Summit - Spawn Gravestone 3"] = {
117966,
},
["Quest - Kun-Lai Summit - Spawn Incense"] = {
117968,
},
["Shen-zin Su Pain Shake"] = {
117969,
},
["Quest - Kun-Lai Summit - Spawn Li Po"] = {
117970,
},
["Summon Suna"] = {
117974,
},
["Expelir Corrupção"] = {
117975,
144479,
144548,
145064,
258165,
258177,
258190,
258194,
},
["Quest - Kun-Lai Summit - Funeral:Escort Despawn Force"] = {
117978,
},
["Quest - Kun-Lai Summit - Funeral: Despawn Summons"] = {
117981,
},
["Cavalgue Como o Vento"] = {
117983,
},
["Coice do Troll Arrombador de Portas"] = {
117985,
},
["Cancel Injured Sailor Rescue Aura"] = {
117987,
},
["Rugido do Dragão"] = {
118000,
163011,
167242,
177477,
189302,
290764,
},
["Control Visual (Neutral)"] = {
118001,
185401,
430178,
},
["Ataque de Cara"] = {
118002,
},
["Evocar Núcleos"] = {
118010,
118011,
118012,
118013,
118014,
118015,
118016,
},
["Abandonar Jung Duk"] = {
118017,
},
["Spectre Kill Credit"] = {
118020,
},
["Descarga"] = {
118023,
118299,
136692,
136935,
137166,
137172,
138820,
139398,
139399,
161629,
223579,
260262,
260267,
261714,
283005,
291540,
299986,
314357,
332196,
344334,
368956,
404188,
1278010,
},
["Verificador de Núcleo"] = {
118024,
},
["SpecialUnarmed w/ Gong Song"] = {
118026,
},
["Jorro d'Água de Shu"] = {
118027,
},
["Water Spout Laugh Trigger"] = {
118033,
128576,
},
["Water Spirit Laugh"] = {
118035,
},
["Despawn Water and Earth"] = {
118037,
},
["Morte pela Espada"] = {
118038,
236385,
315948,
},
["Terracotta Stone Cosmetic"] = {
118039,
138401,
},
["Lightning Storm"] = {
118040,
118053,
118054,
118055,
118064,
},
["Terracotta Spawn Visual Spawned"] = {
118042,
},
["Mordida Febril"] = {
118043,
},
["Saqueado"] = {
118048,
118050,
118856,
},
["Controlador de Núcleo"] = {
118052,
},
["Chomp Chomp Credit - Event"] = {
118056,
},
["Dano Vodu"] = {
118058,
118059,
},
["Terracotta Spawn Visual Skybeam Medium"] = {
118060,
},
["Jogando Bananas"] = {
118061,
},
["Permanent Feign Death (Sit High Anim Kit + Stun)"] = {
118062,
},
["Terracotta Spawn Visual Skybeam Small"] = {
118063,
},
["Terracotta Spawn Visual Skybeam Large"] = {
118065,
},
["Macaco Furioso!"] = {
118072,
},
["O Doutor Chegou"] = {
118076,
},
["Modified Gear Level (5.0 Testing Only)"] = {
118078,
},
["Shadowy Minion Cosmetic Spell"] = {
118086,
138719,
},
["Evocar Orbe do Lacaio Sombrio"] = {
118087,
},
["Caminhante das Águas Lazúli"] = {
118089,
},
["Areia nos Olhos"] = {
118090,
397161,
},
["Perseguir Conselho dos Menores"] = {
118095,
},
["Cervahaha"] = {
118099,
},
["Botar Fogo"] = {
118103,
},
["Force Reaction Sparring Trainees BACKUP"] = {
118107,
},
["Force Reaction Jaomin Ro BACKUP"] = {
118108,
},
["Force Reaction Tushui Monks BACKUP"] = {
118109,
},
["Minion of Fear Controller"] = {
118110,
},
["Summon Xiao Tu"] = {
118115,
118119,
},
["Alta Energia"] = {
118118,
},
["Carga de Núcleo"] = {
118120,
},
["Chuva de Flechas"] = {
118121,
118122,
118138,
118151,
119525,
174632,
174633,
174635,
174637,
219287,
219288,
219289,
219291,
261572,
269324,
269325,
269334,
269338,
274937,
274939,
306774,
306777,
306779,
330102,
330103,
330111,
330112,
384476,
384477,
384479,
384866,
432239,
432353,
438965,
439559,
440021,
440032,
453258,
453261,
453264,
472537,
472546,
472548,
472556,
472567,
472570,
472632,
472634,
472668,
474668,
474669,
474671,
474686,
1216449,
1216450,
1216451,
1216454,
1261577,
1261590,
1261643,
1279950,
1279967,
1280012,
1297810,
1297811,
1297812,
},
["Rastreamento de Núcleo"] = {
118124,
118129,
},
["Incenso de Lírio-das-neves"] = {
118131,
127768,
127772,
},
["Vapores Flutuantes do Lírio-das-neves"] = {
118132,
},
["Incenso: Lírio-das-neves"] = {
118133,
},
["Minion of Fear Summon"] = {
118134,
},
["Imobilizado por Flecha"] = {
118135,
118136,
118145,
154960,
},
["Morte Instantânea por Chuva de Flechas"] = {
118137,
},
["Mãe Enfurecida"] = {
118139,
229904,
},
["Beliscão!"] = {
118140,
},
["Flecha Imobilizante"] = {
118141,
},
["Casca Grossa"] = {
118142,
142667,
245638,
265133,
},
["Evocar Espírito do Vale"] = {
118143,
},
["Evocar Espírito Agradecido"] = {
118148,
},
["Evocar Espírito Inquieto"] = {
118149,
},
["Evocar Espírito da Tumba"] = {
118150,
},
["Mão Leve"] = {
118162,
145211,
295108,
341543,
381839,
391983,
397132,
413407,
},
["Roubo Descarado"] = {
118163,
},
["Cavando"] = {
118164,
130732,
150864,
163682,
167553,
171372,
171373,
246726,
246857,
254080,
259523,
259724,
266072,
296434,
363325,
369997,
369998,
370464,
376778,
390753,
433043,
434489,
1216541,
1240554,
1244389,
1247037,
1261280,
1273297,
},
["Terracotta Spawn Visual Spawn-In"] = {
118165,
},
["Transformar: Espreitador Invisível"] = {
118169,
143563,
228474,
334636,
334651,
336633,
414161,
},
["Cosmetic - Combat Attack Unarmed"] = {
118179,
153797,
},
["Cosmetic - Combat Attack Unarmed Special"] = {
118180,
},
["Cosmetic - Combat Attack Monk Off. Unarmed"] = {
118182,
},
["Cosmetic - Combat Attack Monk Off. Unarmed Off"] = {
118183,
},
["Cosmetic - Combat Attack Monk Off. Unarmed Special"] = {
118184,
},
["Impacto no Alvo de Treinamento"] = {
118185,
},
["Essência do Medo Maior"] = {
118186,
},
["Cosmetic - Combat Special Attack 2H"] = {
118187,
},
["Trigger Phase A1"] = {
118188,
},
["Trigger Phase A"] = {
118189,
},
["Essência Corrompida"] = {
118191,
},
["Cosmetic - Combat Attack 2HL"] = {
118192,
},
["Reversão: Ressonância Arcana"] = {
118194,
118304,
},
["Reversão: Lança Flamejante"] = {
118197,
118308,
},
["Essência do Medo"] = {
118198,
151137,
},
["Find Mei Kill Credit"] = {
118199,
},
["Find Wu Peng Kill Credit"] = {
118200,
},
["Cosmetic - Combat Attack Offhand (Thrust)"] = {
118201,
},
["Turtle Healed Cinematic Timer Aura"] = {
118202,
},
["Pipe Burst Visual"] = {
118203,
},
["Inactive Visual"] = {
118205,
118861,
118862,
119310,
},
["Ativação"] = {
118212,
292958,
306020,
321865,
341317,
341330,
341392,
351059,
361212,
368633,
370576,
374913,
376735,
383510,
383526,
383893,
383894,
384448,
386198,
389353,
390961,
392577,
398709,
400982,
401363,
401475,
432034,
432094,
434044,
441376,
443459,
},
["Cancelar Ativação"] = {
118219,
},
["Sha Mask"] = {
118221,
},
["Lançar Pérola"] = {
118222,
},
["Névoas Devoradores"] = {
118223,
},
["Poça da Harmonia"] = {
118224,
118321,
118369,
},
["Lançar Arma"] = {
118225,
176805,
},
["Luz Harmoniosa"] = {
118226,
405799,
},
["Start Turtle Healed Stun/Phase Update"] = {
118232,
},
["Turtle Healed Phase Timer Aura"] = {
118233,
},
["Difusão Misteriosa"] = {
118237,
},
["Estilhaçamento Etéreo"] = {
118238,
},
["Estilhaço do Sha"] = {
118239,
},
["Quest - Kiun-Lai Summit - Give Explosives"] = {
118245,
},
["Summon Yalia"] = {
118246,
},
["Troll Scene - Reclaiming Thunder God"] = {
118249,
},
["A Vaporeira"] = {
118251,
125899,
},
["The Mantidote: Mask Visual"] = {
118252,
},
["Ver Totens"] = {
118254,
},
["Criar Poça de Leite"] = {
118255,
},
["Presença do Sha"] = {
118258,
},
["Ódio Cego"] = {
118259,
145226,
145227,
145571,
145573,
145613,
},
["Poça Fumegante"] = {
118260,
},
["Bitter Brew Aura"] = {
118262,
},
["Cosmetic - Red Ghost Aura"] = {
118265,
},
["Abandonar"] = {
118266,
119069,
121971,
229898,
229921,
244753,
261941,
263068,
270440,
301903,
305283,
320849,
344491,
363512,
363513,
363862,
363863,
365525,
365526,
366630,
366637,
367566,
471000,
1241919,
1260278,
1281871,
1293954,
1295829,
},
["Perda de Extensão da Atenção"] = {
118269,
},
["Pó de Café Espresso"] = {
118270,
},
["Aroma de Espresso"] = {
118272,
118278,
},
["Extensão da Atenção Perdida"] = {
118274,
},
["Grandy"] = {
118276,
},
["Seeker's Folly Weather - Heavy Snow"] = {
118277,
},
["Luta Aquática"] = {
118279,
},
["Elemental do Fogo Primevo"] = {
118291,
383421,
},
["Evocar Mascote de Batalha"] = {
118301,
},
["Energias Irradiantes"] = {
118310,
118313,
118992,
122741,
},
["Escudo Mogu"] = {
118314,
121242,
},
["Quest - North Fissure Kill Credit"] = {
118315,
},
["Quest - East Fissure Kill Credit"] = {
118317,
},
["Quest - South Fissure Kill Credit"] = {
118318,
},
["Inactive Visual Freeze"] = {
118319,
},
["Elemental da Terra Primevo"] = {
118323,
},
["Harmonia"] = {
118329,
118332,
128182,
},
["Posicionar Totem da Harmonia"] = {
118330,
118527,
},
["Ventos Favoráveis"] = {
118331,
284573,
},
["Aço Inquieto (DND)"] = {
118333,
},
["Sussurro do Vento"] = {
118336,
},
["Quest - The Fall of Shai Xu - Summon Lawspeaker"] = {
118341,
},
["Quest - Kun-Lai Summit - The Fall of Shai Xu: Despawn Summons"] = {
118344,
},
["Caminho do Vento"] = {
118346,
},
["Barril-mochila do Mestre Cervejeiro"] = {
118348,
},
["Explosão de Ódio"] = {
118349,
124257,
},
["Infusão Harmoniosa"] = {
118351,
},
["Snow Boulder to Bounce"] = {
118352,
},
["Emboscada Veloz"] = {
118353,
118355,
384290,
},
["Whisperwind Periodic"] = {
118354,
},
["Snow Boulder Generator Visual"] = {
118356,
},
["Quest - Unsettled Spirit - Kill Credit"] = {
118362,
},
["Snow Boulder to End"] = {
118363,
},
["Quest - Father and Son Reunion - Summon Wu-Peng"] = {
118364,
},
["Energizar 1/s"] = {
118365,
},
["Quest - Fall of Shai Hu - Unit Frame"] = {
118366,
},
["Ataque das Mil Patas"] = {
118367,
118368,
},
["Cortar Pescoço"] = {
118370,
},
["Marca de Cheiro"] = {
118383,
},
["Golpe Veloz"] = {
118385,
128238,
141190,
141199,
246121,
246180,
333841,
442914,
442917,
},
["Reversão: Escudo Sifonante"] = {
118386,
118389,
118464,
118465,
118471,
},
["Tripas de Ferro"] = {
118387,
},
["Bloqueio de Barriga"] = {
118388,
},
["Summon Sha Precast"] = {
118392,
118508,
118971,
119005,
},
["Summon Sha"] = {
118393,
118422,
118970,
134439,
},
["Evocar Carneirinho Desgarrado"] = {
118394,
},
["Out of Bounds -> Jade Forest (Alliance)"] = {
118396,
},
["Out of Bounds -> Jade Forest (Horde)"] = {
118398,
},
["Fugir das Garras"] = {
118400,
},
["Estrondo Bugalu"] = {
118401,
140890,
},
["Joga um Cabum"] = {
118402,
140891,
},
["O Bugalu Explosivo"] = {
118403,
140894,
},
["Consumido pelo ódio"] = {
118406,
},
["Castorzinho"] = {
118413,
},
["Porquinho-espinho"] = {
118414,
},
["Guaxinito"] = {
118417,
},
["Caminhantezinho das Águas"] = {
118418,
},
["Lontrinha"] = {
118419,
},
["Procurar Tanques"] = {
118423,
},
["Raio de Núcleo"] = {
118430,
},
["Potencialização Raivosa"] = {
118431,
},
["Mochila de Explosivos Hozen"] = {
118432,
140895,
},
["Primeiro Golpe"] = {
118434,
325069,
325381,
330681,
330783,
},
["A Caixabum"] = {
118436,
},
["Cosmetic - Shadow Nova"] = {
118437,
159167,
186854,
},
["Seething Hatred Guardian Aura"] = {
118439,
},
["Cabum Encaixotado"] = {
118440,
},
["Urn Breaking Dust Cloud"] = {
118445,
},
["Evocar Lha-Po"] = {
118447,
},
["Quest - Kun-Lai Summit - Shai Hu Kill Credit"] = {
118453,
},
["Bênção da Grande Mãe"] = {
118454,
},
["Destino Final"] = {
118469,
},
["Reiniciar Engenho"] = {
118476,
},
["Energizar Bastão"] = {
118484,
118487,
118492,
118684,
118761,
118904,
},
["Phase Transition (Spear)"] = {
118485,
},
["Phase Transition (Staff)"] = {
118486,
},
["Bastão de Ativação"] = {
118488,
},
["Faça um pedido"] = {
118496,
},
["Jogar moeda"] = {
118497,
138170,
173930,
},
["Cintilar de Moeda"] = {
118498,
},
["Tuscajado Giratório"] = {
118502,
},
["A Morte Vem de Cima"] = {
118505,
126743,
126744,
142232,
142263,
142264,
142265,
144126,
144208,
144210,
147010,
152150,
156327,
156527,
160156,
160157,
163786,
164061,
173021,
173022,
175245,
175246,
175247,
178070,
178153,
178236,
215212,
269512,
269513,
311767,
311774,
1216709,
1216734,
1216735,
1216743,
1216747,
1227426,
1227430,
1244098,
1250732,
1253310,
1277696,
},
["Inspiração do Sha"] = {
118507,
},
["Mau Olhado"] = {
118509,
118510,
},
["Aparecimento do Canhoneiro"] = {
118511,
},
["Batida de Cajado"] = {
118512,
},
["Golpe Petrificante"] = {
118514,
},
["Mogu Ghost Cosmetic"] = {
118516,
134090,
},
["Cuspir Seda"] = {
118518,
129916,
},
["Faixa de Seda"] = {
118519,
439208,
},
["Kill Credit - Kang Bramblestaff"] = {
118520,
},
["Possuído pela Raiva"] = {
118521,
118775,
118987,
121154,
131901,
},
["Impacto Elemental: Acerto Crítico"] = {
118522,
},
["Impacto da Raiva"] = {
118525,
},
["Bloco de Pedra"] = {
118529,
177626,
196161,
204899,
204905,
313762,
313763,
313765,
},
["Seta Espiritual"] = {
118530,
121224,
136509,
151253,
154450,
294453,
322767,
323057,
326319,
341084,
348020,
417310,
1216135,
1270408,
1299464,
1299465,
},
["Talho Infectado"] = {
118532,
},
["Celestial Boss Status Checker"] = {
118534,
118536,
},
["Erupção do Sha"] = {
118535,
118537,
118626,
118629,
130061,
130062,
130063,
130065,
130066,
130069,
133558,
133559,
133566,
133567,
133570,
135300,
143498,
395869,
397503,
},
["Choque e Admiração"] = {
118538,
118539,
129434,
},
["Desarmado"] = {
118542,
124252,
152164,
153465,
179667,
196892,
204724,
223559,
243158,
409694,
1217979,
1245347,
},
["Summon Hatred Sha"] = {
118543,
},
["Golpe em Pânico"] = {
118544,
},
["Blessing of the Inkgill Cosmetic"] = {
118545,
},
["Serpent Wave Summon (N)"] = {
118549,
},
["Battle Keg"] = {
118550,
131732,
},
["Serpent Wave Summon"] = {
118551,
},
["Pele em Pedra"] = {
118552,
127249,
129782,
203685,
250499,
300722,
309055,
314587,
314589,
314591,
319602,
319603,
327411,
328206,
},
["Chicote de Cauda"] = {
118555,
130781,
196287,
232297,
275341,
383722,
1299461,
},
["Jogar Rede"] = {
118558,
122254,
127667,
127668,
189459,
204790,
399933,
399935,
},
["Paz"] = {
118559,
},
["Tiro Duplo"] = {
118561,
126556,
126568,
126572,
133084,
325232,
336963,
},
["Torrente de Vida"] = {
118564,
118566,
382482,
},
["General Trigger to Shen-zin Su + Talk Anim 1"] = {
118571,
},
["General Trigger to Shen-zin Su + Turn Head"] = {
118572,
},
["Gnash"] = {
118573,
118576,
266288,
},
["Salto de Mola"] = {
118578,
118579,
},
["Libertar Espírito"] = {
118580,
191316,
192615,
221859,
221860,
232027,
232073,
232074,
232075,
232076,
232077,
234833,
234834,
234836,
234837,
234838,
234839,
234841,
234842,
234843,
234844,
234845,
234846,
234847,
234849,
234850,
234851,
234852,
234854,
234855,
234856,
234857,
234858,
1292788,
},
["Portal Espiritual"] = {
118581,
118661,
},
["Encarar"] = {
118582,
118583,
352535,
},
["Kill Credit - Brewmaster Chani"] = {
118588,
},
["Quest - The Fall of Shai Xu - Summon Shai Hu"] = {
118589,
},
["Water Cosmetic"] = {
118595,
},
["Proteção de Zian"] = {
118596,
},
["Boop!"] = {
118597,
},
["Jogar Vegetais"] = {
118602,
},
["Kill Credit - The Streetfighter"] = {
118603,
},
["Medahão da Encarnação das Brumas"] = {
118606,
},
["Medalhão Pontazul"] = {
118607,
118617,
},
["Medalhão do Texugo"] = {
118608,
118618,
},
["Medalhão do Espancador"] = {
118609,
118619,
},
["Medalhão do Canoro da Clareira"] = {
118610,
118620,
},
["Entalhe Sedonato"] = {
118611,
118621,
},
["Emblema do Arquivista"] = {
118612,
118622,
},
["Pena do Pega-carpa"] = {
118613,
118623,
},
["Pena de Beliscador da Clareira"] = {
118614,
},
["Ídolo da Caçadora da Selva"] = {
118615,
118625,
},
["Medalhão da Encarnação das Brumas"] = {
118616,
},
["Pena de Pinceiro da Clareira"] = {
118624,
},
["Reanimar Guarda Imperial"] = {
118628,
},
["Óleo de Curiss"] = {
118630,
118631,
},
["Banhado em Raiva"] = {
118633,
},
["Remédio da Mata"] = {
118634,
},
["Escudo Irascível"] = {
118638,
},
["Esfera Curativa de Ashyo, o Esperto"] = {
118639,
118640,
},
["Kill Credit - Ken-Ken"] = {
118641,
},
["Ruthers Aura"] = {
118642,
},
["Alvoroço de Ken-Ken"] = {
118644,
118645,
},
["Agarrar Oponente"] = {
118647,
},
["Para o Corner!"] = {
118648,
},
["Agarrado!"] = {
118649,
1266402,
1266409,
1266466,
1266506,
1266519,
1266525,
1277195,
1284127,
},
["Crescimento Gigantesco - 500%"] = {
118652,
141920,
},
["Forcecast Body Slam"] = {
118653,
},
["Não dê mole. Demole!"] = {
118654,
},
["Explosão de Lançar Pérola"] = {
118659,
},
["Rebola-pula"] = {
118663,
294037,
},
["Giro de Cauda"] = {
118665,
1231061,
},
["Jogar Nabo"] = {
118667,
},
["Reiniciar Bastões"] = {
118668,
},
["Liberar o Tesouro"] = {
118671,
118673,
},
["Fase 1"] = {
118677,
1227401,
},
["Damage Disciple of Tian"] = {
118678,
},
["Santuário da Honra"] = {
118680,
},
["Objeto Estrangeiro!"] = {
118681,
},
["Colocando meus pés no chão!"] = {
118682,
},
["Rabo de Mola"] = {
118686,
},
["O Balde Refrescante"] = {
118687,
},
["Estraçalhar!"] = {
118693,
},
["Água Purificada"] = {
118714,
},
["Barragem Berserker"] = {
118715,
118736,
212166,
212179,
},
["Fase 3"] = {
118716,
1225222,
},
["Pipa Pandarênica"] = {
118737,
130985,
247124,
283673,
},
["Medalhão da Floresta Desvanecida"] = {
118750,
118762,
},
["Emblema da Floresta Desvanecida"] = {
118751,
118763,
},
["Medalha da Floresta Desvanecida"] = {
118752,
118764,
},
["Insígnia da Floresta Desvanecida"] = {
118753,
118765,
},
["Distintivo da Floresta Desvanecida"] = {
118754,
118766,
},
["Montar na Caravana"] = {
118767,
268492,
},
["Jogar Caçarola"] = {
118781,
},
["Troll Scene - Resurrecting Thunder God"] = {
118786,
},
["Estouro de Resina"] = {
118787,
},
["Ejetar Passageiros 1-4"] = {
118792,
},
["Bastão de Ativação Atrasada"] = {
118794,
119497,
},
["Resíduo de Resina"] = {
118795,
},
["Conquista Completada"] = {
118797,
240382,
},
["Itens conjurados"] = {
118812,
},
["Soprar Pólen"] = {
118819,
},
["Giro Zin"] = {
118823,
118851,
},
["Activate Focus Cosmetic"] = {
118853,
118896,
118898,
},
["Update Zone Auras"] = {
118854,
245418,
259321,
269632,
309742,
309743,
344479,
},
["Pata de Cauda-de-mola da Sorte"] = {
118866,
118876,
},
["Folha de Milho"] = {
118867,
118877,
},
["Rabo de Raposa da Sombra"] = {
118868,
118878,
},
["Chifre de Mushan"] = {
118869,
118879,
},
["Dente de Colmilhuda"] = {
118870,
118880,
},
["Asa de Sedonata"] = {
118871,
118881,
},
["Pena de Águia-da-planície"] = {
118872,
118882,
},
["Pé de \"Coelho\" da Sorte"] = {
118873,
118883,
},
["Carapaça de Torniquete"] = {
118874,
118884,
},
["Chifre de Cauda-castanha"] = {
118875,
118885,
},
["Caravan Visual"] = {
118891,
},
["Roubar Essência"] = {
118894,
137799,
167844,
167845,
347045,
355646,
},
["Aura Guardiã da Caravana"] = {
118900,
},
["Summon Mushan"] = {
118901,
},
["Corda Esquerda"] = {
118902,
},
["Maldição da Letargia"] = {
118903,
183902,
284470,
351451,
351939,
351941,
420486,
},
["Totem Capacitor"] = {
118905,
125720,
135622,
192058,
292164,
362919,
397230,
397231,
397232,
},
["Recuperar Força"] = {
118906,
118907,
129046,
},
["Summon Caravan 2"] = {
118908,
},
["Delay Timer"] = {
118909,
},
["Summon Mushan 2"] = {
118910,
},
["Kill Credit - Clever Ashyo"] = {
118911,
},
["Kill Credit - Master Boom Boom"] = {
118913,
},
["Immolate (Blue) (Only visible to Caster)"] = {
118915,
},
["Chapéu Hozen"] = {
118916,
},
["Respeito"] = {
118918,
279852,
279853,
279858,
279859,
279860,
279861,
279862,
279863,
279864,
279865,
279866,
472779,
},
["Phase Shifted"] = {
118921,
},
["Smoke From Fire Slow, Small"] = {
118923,
},
["Conversa Espiritual"] = {
118927,
},
["Kill Credit - The Wrestler"] = {
118928,
},
["Cego de Raiva"] = {
118937,
},
["Armadilha de Raiva Cegante"] = {
118938,
},
["Escala Passiva"] = {
118939,
},
["Mestre Historiador Nuvem Feliz"] = {
118943,
},
["Tablet Kill Credit"] = {
118949,
},
["Morreu com Medo"] = {
118950,
118951,
},
["Dar Paz"] = {
118952,
121297,
},
["The Tongue of Ba-Shon: Summon Lorewalker Cho"] = {
118953,
},
["The Tongue of Ba-Shon: Objective Complete"] = {
118957,
},
["Protetor Férreo"] = {
118958,
},
["Defesa Férrea"] = {
118960,
},
["Glintrok Anim Replacement Set"] = {
118967,
},
["Escalpelar"] = {
118972,
},
["Kill Credit - Master Windfur"] = {
118978,
},
["Poder do Comandante"] = {
118982,
},
["Roubar Máscara"] = {
118984,
},
["Add Steal Mask Spell"] = {
118985,
},
["Contra a Força Não há Argumento"] = {
118986,
},
["Inspiração Temerária"] = {
118988,
129262,
},
["Dentada"] = {
118990,
},
["Quest - Kun-Lai Summit - Malevolent Fury Killed"] = {
118991,
},
["Quest - Kun-Lai Summit - Malevolent Fury Leash"] = {
118993,
},
["Saurok Achievement Aura"] = {
118994,
},
["ClearAllStringIDs"] = {
118995,
},
["The Tongue of Ba-Shon: Begin"] = {
118996,
},
["Efeito de Portal: Esperança de Grito Infernal"] = {
118998,
},
["The Tongue of Ba-Shon: Cho's Meditation"] = {
118999,
},
["Efeito de Portal: Pontal do Naufrágio"] = {
119000,
},
["Ativar Feiticeiro"] = {
119003,
},
["Soco de Duas Polegadas"] = {
119004,
},
["Chute Feroz"] = {
119006,
},
["MODELO DE ALQUIMIA"] = {
119009,
},
["Chute Cruel"] = {
119010,
},
["Lei Shen's Tomb - Remains Intact"] = {
119011,
},
["Poção Maravilhosa"] = {
119013,
},
["Seeker's Point: See Quest Invis 5"] = {
119016,
},
["The Tongue of Ba-Shon: Cancel See Cho Aura"] = {
119017,
},
["Trigger Phase B1"] = {
119020,
},
["Cosmetic - Gunpowder Cask Smoke"] = {
119035,
},
["Explodir Armas"] = {
119037,
},
["Arma de Mantídeo Voador"] = {
119038,
119039,
},
["Explodir Ovos"] = {
119043,
},
["Copy Threat List To Target"] = {
119044,
},
["Flag on Corpse"] = {
119045,
},
["Ovos de Mantídeo Voador"] = {
119046,
},
["Fake Stealth Despawn"] = {
119047,
},
["Transcendência Clonar Alvo"] = {
119051,
},
["Transcendence Clone Target Trigger"] = {
119052,
},
["Transcendence Clone Visual"] = {
119053,
},
["Receber Língua de Ba-Shon"] = {
119056,
},
["Ba Lo-Poft"] = {
119057,
},
["Armação da Manopla"] = {
119058,
},
["Taxi Spline - Valley -> Whispercloud Rise"] = {
119059,
},
["Summon Tai Ho"] = {
119061,
122092,
},
["Taxi Spline - Whispercloud Rise to Zouchin Village"] = {
119066,
},
["Provocar Sha"] = {
119067,
},
["Trovoada de Malte"] = {
119070,
},
["Permanent Feign Death (Stun, Untrackable)"] = {
119073,
133407,
154633,
},
["Tapa das Mil Mãos"] = {
119074,
119075,
},
["Glintrok Scout Warning Visual"] = {
119076,
},
["Fluido como a Água"] = {
119077,
},
["Águas Paradas São Profundas"] = {
119078,
132225,
},
["Baluarte Negro"] = {
119083,
149601,
248804,
451288,
451305,
451310,
459186,
},
["Seta Penetrante"] = {
119086,
129075,
129077,
},
["Cerveja Rocha Verde Volátil"] = {
119090,
119091,
},
["Conjurar Crias do Terror"] = {
119108,
119312,
119317,
119370,
119371,
119372,
},
["Protocolo de Aura de Explosão Padrão"] = {
119295,
},
["Caneca Pandarênica"] = {
119296,
},
["Investida Infernal"] = {
119299,
119405,
},
["Elementos Distorcidos"] = {
119300,
142296,
},
["Chute Giratório Temerário"] = {
119301,
},
["Meteoro Vil"] = {
119302,
169008,
169276,
169277,
169300,
178624,
178669,
182577,
186471,
186472,
187121,
187129,
199031,
199036,
199044,
199049,
212379,
214048,
214052,
214054,
214057,
214060,
218962,
218966,
218969,
222325,
1322286,
1322288,
1322290,
},
["Tocha do Desafio"] = {
119303,
},
["Cancel Challenger's Torch"] = {
119304,
},
["Fluxo de Lâminas"] = {
119311,
119314,
119315,
119337,
119338,
123126,
123127,
123128,
124320,
124321,
},
["Giant Cave Bat Cosmetic"] = {
119319,
},
["Tesouro de Glintrok - Cálice"] = {
119341,
},
["Bombas"] = {
119342,
167180,
274805,
274816,
},
["Tesouro de Glintrok - Baú"] = {
119343,
},
["Armadilha de Estacas Shado-Pan Aberta"] = {
119344,
},
["Sitiar"] = {
119345,
119346,
119347,
1227330,
1227331,
1227384,
1227470,
1227472,
1237120,
1247194,
},
["Armadilha de Estacas Shado-Pan Armada"] = {
119348,
},
["Armar Armadilha de Estacas Shado-Pan"] = {
119349,
},
["Tesouro de Glintrok - Saco"] = {
119350,
},
["Golpe Sik'thik"] = {
119354,
},
["Poder da Concentração"] = {
119358,
304951,
},
["Estátua de Jade"] = {
119364,
},
["Ativar Senhor da Guerra"] = {
119375,
},
["Explosivo de Cerco"] = {
119376,
119377,
119380,
119386,
119388,
119393,
},
["Ativar Bandido"] = {
119378,
},
["Ativar Louco"] = {
119379,
},
["Rasteira"] = {
119381,
128787,
164392,
166637,
174417,
285270,
292306,
394017,
397899,
458605,
},
["Pulo de Jade"] = {
119382,
131209,
},
["Slaver Slap"] = {
119389,
},
["Armadilha de Estacas Shado-Pan"] = {
119391,
},
["Onda do Boi em Disparada"] = {
119392,
121948,
123687,
125084,
},
["Fragmentos de Terror"] = {
119394,
119401,
119402,
},
["Sopro do Medo"] = {
119414,
125786,
129098,
},
["Zero Energy + Custom Regen"] = {
119417,
120284,
133958,
},
["Shado-Pan Spike Trap Explosion Forcecast"] = {
119421,
},
["Shado-Pan Spike Trap Object Summon"] = {
119422,
},
["Stealth Mantid Transform"] = {
119423,
},
["Shado-Pan Spike Trap Summon Forcecast"] = {
119429,
},
["Sinalizador Shado-Pan"] = {
119431,
119432,
123193,
},
["Corrente de Escravos Mogus"] = {
119435,
},
["Levantar a Lava (Borrifo)"] = {
119436,
},
["Venda de Zin'Jun"] = {
119437,
119617,
},
["Kill Credit - Hackiss"] = {
119439,
},
["Kill Credit - Tankiss"] = {
119440,
},
["APLICAR Venda de Zin'Jun"] = {
119441,
},
["Kill Credit - Healiss"] = {
119442,
},
["Raiva Infinita"] = {
119446,
119586,
119587,
119592,
202296,
209459,
280283,
347416,
347417,
347519,
456105,
456106,
456107,
456108,
},
["Macaco nas suas costas!"] = {
119451,
},
["Tacão"] = {
119452,
119453,
},
["Atualizar Estágio"] = {
119461,
},
["Treinamento de Mascote de Batalha"] = {
119467,
125610,
},
["Ativar um líder de clã"] = {
119475,
},
["Baluarte"] = {
119476,
158198,
160523,
160533,
204652,
265010,
265013,
270839,
279410,
285160,
373905,
373914,
381649,
395093,
},
["Evocar Matias"] = {
119484,
},
["Cólera Liberada"] = {
119488,
119489,
334938,
456281,
456283,
},
["Energizar -1/s"] = {
119490,
},
["Caveira Sinistra"] = {
119495,
119519,
119534,
},
["Soco de Pata"] = {
119496,
},
["Initialize Clan Leaders Encounter"] = {
119501,
},
["Socar Você"] = {
119504,
},
["Chutar Você"] = {
119506,
},
["Esmurrar Você"] = {
119510,
119511,
},
["Ataque Esmagador"] = {
119513,
176526,
176527,
176528,
278751,
278824,
278826,
},
["Ataques Esmagadores"] = {
119514,
},
["Rolamento Carrinho de Mão"] = {
119517,
119520,
119540,
},
["Soco Roda"] = {
119526,
},
["CPR: Breathe"] = {
119527,
},
["Atacar Clã Rival"] = {
119533,
},
["Chute Mancha Solar"] = {
119535,
119536,
},
["Criar Caos"] = {
119537,
119679,
},
["Quest - Kun-Lai Summit - Sha Pool Effect"] = {
119542,
},
["Energizar 2/s"] = {
119545,
},
["Energizar -4/s"] = {
119546,
},
["Wounded Crewman Healing Tracker Proc"] = {
119550,
},
["Wounded Crewman Heal Tracker Dummy"] = {
119551,
},
["Tristeza Esmagadora"] = {
119556,
},
["Ping Zin'Jun's Left Hand"] = {
119562,
},
["Quest - Kun-Lai Summit - Loremaster Staff Bunny Visual"] = {
119563,
},
["Super Bandagem"] = {
119564,
},
["Golpes Selvagens"] = {
119569,
180163,
180170,
190683,
190684,
382946,
392778,
},
["Despawn Persistent/Area Triggers"] = {
119581,
},
["Cerveja Purificante"] = {
119582,
},
["Quest - Kun-Lai Summit - Summon Staff Pers. Invis"] = {
119585,
},
["Quest - Kun-Lai Summit - Gorai Event Force Player Summon Staff"] = {
119588,
},
["Quest - Kun-Lai Summit - Jinyu Mere Staff Event Dummy"] = {
119591,
},
["Gargalhada Sinistra"] = {
119593,
119692,
119693,
129147,
129234,
129235,
129236,
},
["Pensamentos Amargos"] = {
119601,
119610,
456639,
},
["Shadow on Ground Visual"] = {
119606,
122106,
},
["Extração do Sha"] = {
119613,
120030,
},
["Quest - Kun-Lai Summit - Gorai Event Summon Sha"] = {
119614,
},
["Quest - Kun-Lai Summit - Gorai Event Force Player Summon Sha"] = {
119615,
},
["Summon Scout Wei-chin"] = {
119616,
},
["Quest - Kun-Lai Summit - Start Gorai Event"] = {
119621,
},
["Ira Crescente"] = {
119622,
119637,
456112,
456113,
},
["Summon Scout Jai-gan"] = {
119623,
},
["Summon Scout Ying"] = {
119624,
},
["Summon Scout Long"] = {
119625,
},
["Comportamento Agressivo"] = {
119626,
456291,
},
["Runas Terrestres"] = {
119627,
},
["Escudos Refletores"] = {
119630,
119632,
},
["Quest - Kun-Lai Summit - Cancel Mei Stun"] = {
119631,
},
["It Takes A Village Quest Credit"] = {
119636,
},
["Helping Shu Quest Credit"] = {
119644,
},
["Helping Doshu Quest Credit"] = {
119646,
},
["Evocar Shomi"] = {
119648,
129570,
},
["Uso de Energia"] = {
119650,
},
["Uso de Mana"] = {
119651,
},
["Escudo de Proteção"] = {
119661,
142427,
422943,
},
["Armamento de Bomba"] = {
119663,
},
["Pegar Tesouro!"] = {
119664,
},
["Cosmetic - Rope (Base -> Base)"] = {
119666,
},
["Armadilha de Fogo"] = {
119667,
120309,
155623,
434048,
},
["Jogar Tesouro"] = {
119668,
},
["Desarmamento de Bomba"] = {
119672,
},
["Área de Desarmamento de Bomba"] = {
119680,
},
["Fedido no Toletis!"] = {
119681,
},
["Feder a Vila!"] = {
119683,
},
["Forcecast Boom Defuse"] = {
119687,
},
["Pique Sônico"] = {
119688,
119694,
},
["Flecha de Força"] = {
119695,
},
["Carregando Explosivos"] = {
119698,
121986,
346686,
},
["Flechas de Força"] = {
119699,
},
["Benção Guelra-pintada"] = {
119701,
},
["Bomba Armada"] = {
119702,
},
["Evocar Soldado Mantídeo"] = {
119706,
119781,
},
["Quest - Kun-Lai Summit - Cleansing the Mere: Trigger Waterspeaker"] = {
119718,
},
["Niuzao's Knockback Aura"] = {
119726,
},
["Repulsão de Niuzao"] = {
119727,
},
["Jogar Jade no Chão"] = {
119728,
},
["Quest - Kun-Lai Summit - Gorai Staff Quest Dummy"] = {
119729,
},
["Abandon \"Make A Fighter Out of Me\" Clean Up"] = {
119730,
},
["Cancel Make Vehicle"] = {
119735,
},
["Cancel Fight For Your Life"] = {
119736,
},
["Quest - Kun-Lai Summit - Cleansing Wounds Summon Sha"] = {
119737,
},
["Quest - Kun-Lai Summit - Cleansing Wounds Force Player Summon Sha"] = {
119738,
},
["Quest - Kun-Lai Summit - Gorai Staff Quest Kill Pool"] = {
119739,
},
["Pote de Fogo"] = {
119743,
},
["Taoshi Guardian Aura"] = {
119744,
129110,
},
["Levantar Tijolo Solto"] = {
119746,
},
["Armadilha de Raio"] = {
119747,
119748,
120354,
266483,
},
["Quest - Kun-Lai Summit - Accept Waterspeaker's Staff"] = {
119753,
},
["Aproximação de Ataque"] = {
119775,
144774,
290437,
},
["Quest - Kun-Lai Summit - Rescue Dissenter"] = {
119777,
},
["AICast Summon Taoshi"] = {
119779,
},
["Evocar Esfera Curativa"] = {
119796,
},
["Wounded NPC Healing Tracker Proc"] = {
119800,
},
["Wounded NPC Heal Tracker Dummy Aura"] = {
119802,
},
["CSA Area Trigger Dummy Timer Aura D"] = {
119844,
127976,
138066,
},
["CSA Area Trigger Dummy Timer Aura E"] = {
119846,
127977,
},
["Largar Arma"] = {
119847,
119848,
},
["Anim Replacement - Walk to Sprint"] = {
119851,
},
["Interagir com a Torre"] = {
119854,
},
["Jogar Barril Fora"] = {
119855,
119857,
120457,
120508,
},
["Slow Bomb Visual"] = {
119863,
},
["Rolando"] = {
119865,
136823,
388329,
398085,
405950,
408506,
},
["Trigger Taoshi Final Exit"] = {
119868,
},
["Sha of Anger Clear-Out Spell Effect"] = {
119870,
},
["Sha of Anger Clear-Out Spell Main"] = {
119871,
},
["Trapped: Dusty SleepUp"] = {
119876,
},
["Quest - Kun-Lai Summit - Finish Gorai Event"] = {
119877,
},
["Quest - Kun-Lai Summit - Summon Mei for Event"] = {
119878,
},
["Sha Light Beacon"] = {
119879,
},
["Chave de Ferro Fantasma"] = {
119880,
},
["Quest - Kun-Lai Summit - Clean Up Ritual Event"] = {
119882,
},
["Trigger Mantid Bombs"] = {
119883,
},
["Evocar Xuen Final"] = {
119889,
},
["Quest - The Fall of Shai Xu - Summon Lawspeaker (Area Version)"] = {
119891,
},
["Leite de Iaque"] = {
119892,
},
["Levantar a Lava (Sem Respingos)"] = {
119896,
},
["Trogg On Fire"] = {
119897,
},
["Comandar Demônio"] = {
119898,
},
["Cauterizar Mestre"] = {
119899,
137179,
},
["Evocar Peixe Ajudante"] = {
119900,
119926,
},
["Estouro de Lava Corrompido"] = {
119903,
},
["Sobrescrever Comandar Demônio"] = {
119904,
},
["Taoshi Force Stealth"] = {
119908,
},
["Fazer Carinho"] = {
119912,
366812,
366979,
367319,
373227,
427686,
428973,
},
["Oferecer Comida"] = {
119916,
},
["Empurrãozinho"] = {
119917,
},
["Aproxime-se com Cuidado"] = {
119918,
},
["Interagir com Rútero"] = {
119919,
},
["Fonte de Vida"] = {
119920,
119921,
127957,
128011,
128016,
169120,
169121,
169123,
279875,
337209,
},
["Mann's Man: Summon Hao Rubble"] = {
119923,
},
["Bolha"] = {
119924,
172702,
228168,
255565,
255566,
258478,
260660,
260662,
262642,
267642,
273275,
273290,
276122,
281962,
299628,
397391,
397392,
427096,
427772,
429435,
429437,
430246,
452748,
469817,
469819,
469821,
1217453,
1217493,
1225808,
1244250,
},
["Fraqueza"] = {
119925,
},
["Remover Dúvida"] = {
119934,
},
["Quest - Kun-Lai Summit - Shai-Hu Death Ping"] = {
119935,
},
["Pescaria Jinyu"] = {
119936,
},
["Poça de Seiva"] = {
119939,
120591,
120593,
123112,
},
["Resíduo de Seiva"] = {
119941,
120070,
},
["Momo Appears Cloud"] = {
119947,
},
["Repulsão do Rútero"] = {
119950,
},
["Mordida do Rútero"] = {
119951,
},
["Luz Propagante"] = {
119952,
158409,
158410,
},
["Evocar Rútero"] = {
119953,
120108,
},
["Summon Bluesaddle"] = {
119954,
},
["Summon Bag-of-Rocks"] = {
119955,
},
["Spray Pavoroso"] = {
119956,
119958,
119983,
119985,
120047,
},
["Quilen Pounce Targeting"] = {
119957,
},
["Bênção dos Barbatana de Pérola"] = {
119966,
},
["Desmoronamento das Minas de Jade"] = {
119967,
},
["Summon Experienced Guide (Gossip)"] = {
119968,
},
["Quest - Father and Son Reunion - Wu-Peng Rescued"] = {
119969,
},
["Quilen Pounce Recovery"] = {
119970,
},
["Desmoronamento das Minas de Jade Queda da Poeira"] = {
119972,
},
["Quest - Father and Son Reunion - Award Kill Credit"] = {
119977,
},
["Fire Lotus Incense (Visual)"] = {
119978,
},
["Dervixe Giratório"] = {
119981,
119982,
119994,
120063,
121251,
121252,
135696,
261506,
261508,
261510,
261511,
},
["Canoa de Jinyu"] = {
119987,
},
["Vara de Pescar"] = {
119989,
150189,
225317,
253105,
253128,
377829,
454446,
454447,
457186,
457311,
457312,
457313,
457314,
457315,
457316,
1214875,
1237759,
},
["Evocar Seivículo"] = {
119990,
119991,
120071,
},
["Transcendência: Transferência"] = {
119996,
434766,
},
["Summon Mogu Fleshrender Event"] = {
120012,
},
["Calma Antes da Tempestade"] = {
120014,
},
["Suicídio Sangrento"] = {
120022,
},
["Abalo Sísmico"] = {
120024,
142849,
142851,
143586,
162228,
175289,
262054,
263692,
272433,
272434,
274018,
297746,
297747,
308454,
308455,
308463,
374073,
374075,
407502,
407503,
408543,
408544,
409397,
409438,
409601,
440992,
450183,
1276317,
1276320,
1276323,
1276863,
},
["Fuga da Cadeia"] = {
120025,
},
["Quest - Father and Son Reunion - Summon Completion Wu-Peng"] = {
120028,
},
["Espírito de Jade (Passiva)"] = {
120033,
},
["Quest - Kun-Lai Summit - Gorai to Staff Beam Dummy"] = {
120039,
},
["Pantera de Ônix Ornamentada"] = {
120043,
120045,
},
["Fresco Scene"] = {
120049,
120134,
132208,
},
["Investida Claudicante"] = {
120051,
120052,
134526,
134527,
136335,
142587,
142588,
145077,
145079,
145081,
183801,
183802,
183805,
274951,
274952,
274954,
274955,
1232597,
1232600,
1232601,
1232603,
},
["Quest - Kun-Lai Summit - The Ritual - Cleansing Corpse Kill Credit + Phase"] = {
120058,
},
["Veículo de Montaria"] = {
120059,
127827,
130811,
137338,
144706,
},
["Comer Trog"] = {
120064,
},
["Nuvem de Almíscar"] = {
120066,
120067,
120068,
},
["Domar Felino Celestial"] = {
120072,
},
["Quest - Kun-Lai Summit - Corpse Cleansing Dummy"] = {
120073,
},
["Rasgo Cruel"] = {
120076,
},
["Trombada de Iaque"] = {
120077,
},
["Boss Emote - Emperor 5"] = {
120078,
},
["Laçar Iaque"] = {
120084,
},
["Quest - Kun-Lai Summit - Cleansing the Mere: Despawn Summons"] = {
120085,
},
["Incitar Frenesi"] = {
120093,
206725,
},
["Evocar Lâminas"] = {
120094,
},
["Golpe Corrompido"] = {
120096,
206727,
},
["Execução de Mantídeo"] = {
120104,
},
["Quest - Kun-Lai Summit - Player Summon Quest Staff"] = {
120105,
},
["Hora do Adjules Chow"] = {
120113,
},
["Cena de Intro da Horda"] = {
120114,
},
["Quest - Kun-Lai Summit - Force Player Cleanup Sha"] = {
120116,
},
["Quest - Kun-Lai Summit - Cleanup Sha Pools"] = {
120121,
},
["Bastidor de Armas"] = {
120122,
},
["Poção de Força bruta"] = {
120125,
},
["Poção de Cura Instável"] = {
120126,
},
["Poção de Força Opressiva"] = {
120127,
},
["What's Mined Is Yours: Completion"] = {
120128,
},
["Marcador Mantídeo Azul"] = {
120130,
},
["Marcador Mantídeo Vermelho"] = {
120133,
},
["Marcador Mantídeo Verde"] = {
120135,
},
["Besta"] = {
120137,
191757,
334920,
},
["Quest - Kun-Lai Summit - Cleanup Sha Pool Visual"] = {
120138,
},
["Evocar Bestas"] = {
120139,
},
["Efeito de Portal: Dalaran, Antigo"] = {
120144,
228507,
},
["Teleporte Antigo: Dalaran"] = {
120145,
},
["Portal Antigo: Dalaran"] = {
120146,
121848,
221237,
228508,
},
["Wounded Defender Despawn Aura"] = {
120150,
},
["Wounded Defender Healing Tracker Proc"] = {
120152,
},
["What's Mined Is Yours: Ping Foreman"] = {
120153,
},
["Summon Ku-Mo"] = {
120154,
122096,
127968,
},
["Wounded Defender Heal Tracker Dummy Aura"] = {
120156,
},
["What's Mined Is Yours: Mann Love"] = {
120158,
},
["Transformado em Pedra"] = {
120162,
319611,
1235273,
},
["Sprite Ejected"] = {
120164,
},
["Moeda das Bênçãos"] = {
120171,
120181,
},
["Moeda da Serendipidade"] = {
120172,
120182,
},
["Moeda da Sorte"] = {
120173,
120183,
1248970,
1248971,
},
["Moeda da Boa Sorte"] = {
120174,
120184,
},
["Moeda Sorte-sim"] = {
120175,
120185,
},
["Marca do Andarilho das Lendas"] = {
120176,
120186,
},
["Emblema do Andarilho das Lendas"] = {
120177,
120187,
},
["Signo do Andarilho das Lendas"] = {
120178,
120188,
},
["Medalhão do Andarilho das Lendas"] = {
120179,
120189,
},
["Insígnia do Andarilho das Lendas"] = {
120180,
120190,
},
["Canhão Dragão"] = {
120205,
120232,
120706,
120707,
125644,
125646,
},
["Força Mortal"] = {
120215,
120783,
},
["Pure Light Visual"] = {
120216,
},
["Sopro do Ódio"] = {
120222,
120223,
120929,
127706,
},
["Track Switch Visual (Opened)"] = {
120228,
},
["Track Switch Visual (Closed)"] = {
120229,
},
["Spawn Fodder 01"] = {
120230,
120231,
},
["Spawn Fodder 02"] = {
120233,
120234,
},
["Spawn Fodder 03"] = {
120239,
120240,
},
["Spawn Fodder 04"] = {
120241,
120242,
},
["General Trigger - 30 - Self"] = {
120253,
},
["Marca do Alpinista"] = {
120254,
120259,
},
["Medalha do Alpinista"] = {
120255,
120260,
},
["Emblema do Alpinista"] = {
120256,
120261,
},
["Insígnia do Alpinista"] = {
120257,
120262,
},
["Distintivo do Alpinista"] = {
120258,
120263,
},
["Chamas do Conquistador"] = {
120266,
},
["Piche Cáustico"] = {
120269,
120778,
121440,
121441,
121442,
121443,
126336,
128359,
},
["Lento"] = {
120270,
128358,
239448,
255304,
288560,
},
["Dragon Cannon AICast"] = {
120276,
},
["Jeweled Macaw Aura"] = {
120279,
},
["Jeweled Macaw Aggro"] = {
120280,
},
["Ping Jeweled Macaw"] = {
120281,
},
["Summon Sik'thik Limb"] = {
120282,
},
["Infestado"] = {
120283,
170423,
174761,
204504,
204506,
260477,
269781,
310620,
328418,
434500,
452250,
1245672,
1245742,
1271961,
1292236,
1296338,
1296341,
1296345,
1296346,
},
["Transferir Luz"] = {
120285,
},
["Cosmetic Fighting"] = {
120286,
120287,
},
["Vastidão Medonha"] = {
120289,
},
["Conclusão Barbatana de Pérola"] = {
120290,
},
["Flag Fireworks"] = {
120291,
120294,
120295,
},
["Enviar Onda"] = {
120293,
},
["Spawn Fodder Master"] = {
120297,
120307,
},
["Cria do Ódio"] = {
120298,
},
["Voodoo Dolls in 5"] = {
120299,
},
["Vincular Espírito"] = {
120300,
122024,
122025,
124822,
211967,
228394,
228395,
228470,
255589,
375751,
1263634,
},
["Grito Horrendo"] = {
120304,
120310,
},
["Quest - Kun-Lai Summit - Defense of Shado-Pan Completion Ping (NLC)"] = {
120311,
},
["Testar Estado do Âmbar"] = {
120313,
},
["Voodoo Dolls Recast"] = {
120323,
},
["Marca do Imperador"] = {
120325,
120329,
120330,
120331,
},
["Quest - Arrow Visual"] = {
120326,
},
["Save Cliffhanger 1"] = {
120327,
},
["Save Cliffhanger 2"] = {
120328,
},
["Stormwind Pandaren Intro: Despawn Summons/Refresh Phase"] = {
120346,
},
["Trigger Fire Trap"] = {
120349,
},
["Evocar Varian"] = {
120352,
135297,
},
["Nau da Aliança Periódica"] = {
120356,
},
["Gerenciador de Boneca Vodu"] = {
120357,
},
["Barragem"] = {
120360,
120361,
188822,
216149,
216150,
216151,
218947,
218959,
285053,
285054,
312467,
312468,
312473,
350108,
358306,
358308,
358312,
358317,
358318,
363350,
363351,
364374,
364375,
459796,
1258489,
1258495,
1258499,
1260642,
1260643,
1260648,
1260701,
1290573,
1299830,
},
["Quest - Kun-Lai Summit - Light Incense Kill Credit"] = {
120362,
},
["Luz Pura"] = {
120363,
120366,
442960,
442961,
454653,
},
["Armadilha de Repulsão"] = {
120365,
137744,
149489,
},
["Eu Fico Com Isso!"] = {
120368,
},
["Trigger Zuni Whisper"] = {
120370,
},
["Rasteira do Pilar"] = {
120372,
},
["Magias Selvagens"] = {
120373,
},
["Mod Scale 105-110%"] = {
120374,
123169,
},
["Mod Scale 115-120%"] = {
120375,
123168,
},
["Trigger Guards to Jump"] = {
120376,
},
["Ataque Espiritual"] = {
120377,
129095,
246884,
246889,
},
["Mod Scale 95-100%"] = {
120379,
123167,
},
["Challenge Mode Start - Send Event"] = {
120382,
},
["Golpe do Pilar"] = {
120383,
},
["Submergir Magnaw"] = {
120384,
},
["Set Spawn Location"] = {
120385,
},
["Reverse General Trigger 1"] = {
120386,
253614,
258014,
},
["Trigger Guards to Jump 1"] = {
120387,
},
["Buscar a Luz"] = {
120388,
120392,
120441,
129122,
},
["Trigger Guard 3"] = {
120393,
},
["Trevas Eternas"] = {
120394,
120406,
201153,
201172,
227179,
307048,
307533,
307540,
307547,
307808,
307809,
428266,
428267,
428276,
428283,
},
["Tartalisca-dragão Verde"] = {
120395,
},
["Trigger Guard 4"] = {
120396,
},
["Dread Spawn Visual"] = {
120397,
},
["Possessão do Sha"] = {
120398,
},
["Portador do Barril"] = {
120399,
},
["Sprite Holding Volatile Orb, Both Hands Holding"] = {
120401,
},
["Carregando Piche Cáustico"] = {
120402,
123032,
},
["Barrel Ride Vehicle, Ready"] = {
120403,
},
["Grab Barrel"] = {
120405,
},
["Energia Completa"] = {
120409,
},
["Sprite Holding Volatile Orb"] = {
120412,
},
["Barril Preparado"] = {
120413,
},
["Jogar Orbe Volátil"] = {
120416,
120429,
120430,
120495,
128184,
128219,
128225,
},
["Reverse General Trigger 3"] = {
120417,
},
["Varian's Phase/Invis Aura"] = {
120418,
},
["Interact Transition"] = {
120419,
},
["Lançar Espada Shado-Pan"] = {
120431,
120432,
},
["Espinho do Sha"] = {
120438,
},
["Eliminar Assolar"] = {
120439,
},
["Salto Mogu"] = {
120443,
120444,
},
["Drenar Barril"] = {
120447,
120448,
120462,
120474,
},
["Secou"] = {
120450,
},
["Looney Toons Smoke Combat"] = {
120452,
},
["Conjurar Cria do Medo"] = {
120453,
132018,
},
["Challenge Mode Start - Channel"] = {
120454,
},
["Zero de Energia"] = {
120470,
},
["Drenar Barril (Base)"] = {
120473,
},
["Shado-Pan Sword Flavor Aura"] = {
120486,
},
["Giro de Espada"] = {
120487,
120489,
},
["Chute Descontrolado"] = {
120488,
},
["Sword Whirl Allowed Aura"] = {
120490,
},
["Taxi: Serpent's Spine to East Temple"] = {
120491,
},
["Conduzindo os Últimos Ritos"] = {
120492,
},
["Quest - Kun-Lai Summit - Shado-Pan Spirit Visuals"] = {
120493,
},
["Quest - Kun-Lai Summit - Shado-Pan Spirit Visuals pt. 2"] = {
120494,
},
["Quest - Kun-Lai Summit - Liu of the Thousand Blows Kill Credit"] = {
120496,
},
["Quest - Kun-Lai Summit - Summon Liu Spirit"] = {
120497,
},
["Quest - Kun-Lai Summit - Force Player to Summon Liu Spirit"] = {
120498,
},
["Pick Shockwave Target"] = {
120499,
},
["Evocar Saqueador Mushan"] = {
120500,
},
["Largar Espada Shado-pan"] = {
120503,
120504,
},
["Chutar o Barril"] = {
120505,
122419,
},
["Quest - Kun-Lai Summit - To The Wall! Flight Path"] = {
120506,
},
["Panterinha Safira"] = {
120507,
131898,
},
["Ping"] = {
120510,
120602,
120603,
155683,
159713,
171579,
187018,
190305,
190320,
191491,
191922,
192080,
192137,
193182,
193438,
194156,
194254,
194276,
194309,
194460,
194502,
194893,
194928,
195438,
195554,
195790,
195840,
197004,
197085,
197086,
197236,
197351,
197768,
198264,
198302,
198328,
198366,
198556,
198561,
198568,
198579,
198584,
199029,
199106,
199487,
199893,
199908,
199964,
200231,
201306,
201388,
203290,
206791,
209369,
210090,
210190,
210740,
210741,
212607,
212715,
214043,
214823,
218222,
218248,
218528,
218586,
219105,
219431,
220545,
220853,
221271,
225647,
225672,
237745,
239506,
239509,
239510,
239983,
240182,
241448,
241685,
241686,
242744,
243927,
243938,
244008,
244110,
244344,
244744,
244870,
244905,
245511,
245901,
246572,
246732,
246847,
247449,
248027,
250045,
250046,
250935,
250936,
251268,
251489,
251507,
252292,
253958,
254085,
254141,
254368,
254553,
254555,
254698,
255699,
256029,
256045,
256131,
256463,
256648,
257064,
257203,
258005,
258164,
258716,
258991,
259030,
259062,
259063,
259166,
259262,
259460,
259465,
259657,
259775,
260453,
261532,
261980,
262186,
262345,
263091,
263195,
263283,
263565,
263580,
263965,
263966,
264413,
265260,
265617,
265620,
265622,
265718,
266917,
267826,
268228,
268238,
268354,
268386,
268560,
268785,
268786,
268787,
269852,
272607,
272608,
275238,
275307,
275308,
276668,
278166,
278228,
279528,
281968,
281969,
281970,
281971,
282148,
283286,
283287,
283293,
283294,
283300,
283301,
283302,
283303,
283304,
283305,
283712,
283713,
283714,
283715,
283716,
283717,
283721,
283723,
283724,
283726,
283727,
283728,
283729,
283730,
283731,
283732,
283733,
283734,
283735,
283737,
283738,
283739,
283742,
283743,
283746,
283747,
283748,
283749,
283750,
283751,
283753,
283754,
283755,
284096,
284166,
285963,
286528,
287205,
287625,
290077,
290078,
290079,
290080,
291321,
291785,
292193,
292647,
292960,
294207,
294447,
294531,
295994,
296109,
298003,
299097,
299270,
299786,
299787,
300520,
300521,
300837,
300930,
305354,
305355,
305511,
305520,
306491,
306496,
306497,
306522,
306570,
306612,
307900,
308563,
308918,
310009,
310342,
311602,
311645,
311652,
311656,
311661,
311664,
311666,
311667,
311668,
315064,
318411,
318412,
318414,
318415,
318416,
318417,
319604,
319677,
320745,
321971,
329718,
331684,
331740,
332622,
332623,
332624,
332625,
333013,
333036,
334088,
336466,
343586,
343587,
343639,
364508,
364559,
364712,
364877,
365447,
385338,
388543,
392267,
398924,
405913,
430917,
430940,
432261,
433512,
445793,
463116,
463117,
463118,
463119,
463120,
463121,
463122,
463123,
463124,
463126,
463127,
463128,
466589,
470688,
1225396,
1225439,
1230307,
1233774,
1238784,
1246133,
1256927,
1321643,
},
["Forcecast Drain Barrel"] = {
120511,
120513,
},
["Large Blue Aura"] = {
120518,
},
["Quest - Kun-Lai Summit - Shado-Master Zhiyao Kill Credit"] = {
120535,
},
["Quest - Kun-Lai Summit - Summon Zhiyao Spirit"] = {
120536,
},
["Quest - Kun-Lai Summit - Force Player to Summon Zhiyao Spirit"] = {
120537,
},
["Botão da Bomba"] = {
120538,
},
["Chute-os da Muralha!"] = {
120546,
},
["Defensor do Portal"] = {
120547,
},
["Valley of Power Scenario: Skybox Effect"] = {
120549,
},
["Efeito do Punho da Serpente Celeste"] = {
120550,
},
["O humilde grômulo"] = {
120557,
},
["Proteção contra Bombardeio"] = {
120561,
},
["Efeito de Transformar em Grômulo"] = {
120565,
},
["Transformar em Grômulo"] = {
120566,
},
["Cena em que Varian Leva um Soco"] = {
120568,
},
["Bandagem Infundida em Cintron"] = {
120573,
},
["Ator da História do Andarilho das Lendas"] = {
120576,
},
["Hora de História: O Humilde Grômulo"] = {
120580,
},
["Glifo dos Céus"] = {
120581,
124433,
124466,
},
["Forcecast The Humble Grummle"] = {
120582,
},
["Spray de Seiva"] = {
120586,
},
["Sobrecarga de Impacto Elemental"] = {
120588,
429697,
},
["Hora da História"] = {
120589,
131378,
433172,
441492,
441793,
451240,
1298009,
1301003,
},
["Resin Weave Cosmetic"] = {
120596,
},
["Pose"] = {
120613,
120650,
120651,
},
["Quest - Kun-Lai Summit - Shiya Boldblade Kill Credit"] = {
120622,
},
["Quest - Kun-Lai Summit - Summon Shiya Spirit"] = {
120623,
},
["Quest - Kun-Lai Summit - Force Player to Summon Shiya Spirit"] = {
120625,
},
["Evocar Sobe-parede Girateia"] = {
120627,
},
["Encolha-se de Terror"] = {
120629,
132608,
},
["Temporização do Jato d'Água e do Agachamento"] = {
120638,
},
["Bronze"] = {
120661,
415564,
443452,
443453,
443520,
1229352,
1229353,
1229354,
1254431,
},
["Pedra"] = {
120663,
138155,
141067,
141070,
168975,
173540,
173584,
190832,
267336,
267377,
279973,
279976,
},
["Nu e Amedrontado"] = {
120669,
131852,
131853,
},
["Disparos de Canhão na Intro da Horda"] = {
120673,
},
["Evocar Orbe do Rasgador das Alma"] = {
120674,
},
["Soul Severer Cosmetic Spell"] = {
120677,
131692,
},
["Fera Atroz"] = {
120679,
120694,
121118,
122802,
122804,
122806,
122807,
122809,
122811,
126213,
126214,
126215,
126216,
132764,
138574,
138580,
139226,
139227,
149365,
170357,
170358,
170359,
170360,
170361,
170362,
170363,
170364,
191184,
204397,
204409,
204410,
204411,
204412,
204413,
204415,
204416,
204417,
204418,
204419,
204420,
204422,
204423,
204424,
204425,
204426,
204427,
204428,
204429,
204430,
204431,
204432,
204433,
204434,
204480,
204494,
204507,
204512,
204514,
204516,
204518,
204520,
204521,
204522,
204523,
204524,
204525,
204526,
204527,
204528,
204530,
204532,
204533,
204534,
204546,
204548,
204550,
204552,
204554,
204555,
204556,
204557,
204558,
204560,
204561,
204565,
204568,
204569,
204571,
204572,
204583,
204584,
204585,
204614,
204619,
204621,
204622,
204623,
204627,
204629,
204630,
204632,
204633,
204636,
212381,
212382,
212386,
212388,
212389,
212396,
212397,
215778,
219199,
224573,
224574,
224575,
224576,
224577,
224578,
255283,
281036,
290138,
290139,
290140,
290141,
290142,
290143,
290144,
290145,
290146,
290148,
304051,
306229,
306230,
347914,
347915,
347916,
347917,
347918,
347919,
347920,
347921,
459556,
459562,
459566,
459569,
459884,
1283814,
1283816,
1283817,
1283818,
1306960,
1308188,
},
["Essência de Fantasma"] = {
120681,
120764,
120805,
120808,
120943,
121109,
121131,
121132,
},
["ACERTOS de Disparos de Canhão na Intro da Horda"] = {
120682,
},
["Sono de Crocolisco"] = {
120683,
},
["Shoot Me Aura"] = {
120685,
},
["Shadow Explosion, Cosmetic"] = {
120686,
},
["Lançar Mistura Explosiva"] = {
120688,
},
["Shadow Explosion, Cosmetic (CREATURE)"] = {
120689,
},
["Vila Zouchin - Ataque Zandalari"] = {
120690,
},
["Fires of Anger"] = {
120698,
},
["Repulsão, Área 150"] = {
120702,
},
["Transformation Smoke Visual"] = {
120704,
},
["Disparos de Canhão da Aliança na Intro da Horda"] = {
120705,
},
["Devolver Alma"] = {
120715,
364263,
},
["Espírito Revitalizado"] = {
120717,
},
["Reverse Cast Ride (Allow Aura While Dead)"] = {
120718,
},
["Cosmetic - Eat Raw Meat"] = {
120719,
129363,
},
["Lorewalker Stage Effect - Light Beam: Feralas Blue"] = {
120720,
},
["Ping em Girateia"] = {
120737,
},
["Summon Yak - Neverrest Cart - 1"] = {
120739,
},
["Summon Yak - Neverrest Cart - 2"] = {
120740,
},
["Summon Ji-Lu's Cart -> Vehicle"] = {
120741,
},
["Nuvem da Raiva"] = {
120743,
120824,
142432,
},
["Hate Periodic (DNT)"] = {
120744,
},
["Exército Mantídeo"] = {
120745,
123463,
},
["Orgrimmar Pandaren Intro: Despawn Summons/Refresh Phase"] = {
120750,
},
["Arma-dragão Shado-Pan"] = {
120751,
120754,
120876,
120964,
129115,
129116,
},
["Arremesso de Glaive"] = {
120755,
120756,
120761,
121414,
135559,
135582,
136062,
196916,
213831,
273608,
273771,
275316,
275317,
289895,
289896,
424234,
1295035,
1295048,
1295060,
1309913,
},
["Lutador Desvairado"] = {
120757,
},
["Velocidade Ascendente"] = {
120758,
},
["Quest - Kun-Lai Summit - Taxi Path Off Wall"] = {
120762,
},
["Quest - Kun-Lai Summit - Summon Lao-Chin for Transition off Wall"] = {
120763,
},
["Amplificação"] = {
120765,
120803,
120804,
120806,
146051,
179934,
236628,
},
["Encantamento do Âmbar"] = {
120766,
120814,
},
["Launch Quest - The Lorewalkers"] = {
120771,
},
["Caustic Tar Clear Boss Buff"] = {
120772,
},
["Pequeno Patife"] = {
120776,
120777,
},
["Canalizar Chamas"] = {
120784,
164615,
164616,
},
["Cascata"] = {
120786,
120840,
121135,
121146,
121148,
127628,
127630,
127631,
127632,
260883,
260884,
260885,
260886,
277190,
277191,
277192,
277197,
},
["Não: Chamas de Área da Arma-dragão"] = {
120796,
},
["Atormentar"] = {
120810,
351090,
},
["Quest - Kun-Lai Summit - Keg Bomb Movement Tracker"] = {
120812,
},
["Incansável"] = {
120817,
196029,
240956,
316877,
326597,
336128,
391755,
393895,
1316494,
},
["Grande Tartalisca-dragão Vermelha"] = {
120822,
},
["Imunidade a Fixar"] = {
120832,
},
["Evocar Sortudo Cordazul"] = {
120833,
},
["Penedo"] = {
120834,
120835,
120836,
120858,
431264,
},
["Totalmente Bombardeado"] = {
120841,
},
["Incendiar Barril"] = {
120842,
},
["Detonação do Barril"] = {
120843,
},
["Encantamento do Absinto"] = {
120848,
120849,
},
["Encantamento do Som"] = {
120850,
120851,
120883,
120884,
},
["Encantamento do Vento"] = {
120852,
120853,
},
["Flechas Pandarens 01 Pilha"] = {
120856,
},
["Quest - Kun-Lai - Move Player Back to Start Point"] = {
120857,
},
["Repulsão de Sanguigelo"] = {
120859,
},
["Frozengore's Knockback Aura"] = {
120860,
},
["Replace Stand with Dance"] = {
120861,
},
["Replace Stand with Cheer"] = {
120862,
},
["Replace Stand with Rude"] = {
120863,
},
["Replace Stand with Shout"] = {
120864,
},
["Replace Stand with Laugh"] = {
120866,
},
["Replace Stand with Applaud"] = {
120867,
},
["Não: Som do Pop"] = {
120874,
},
["Não: Filhote nas Chamas de Área da Arma-dragão"] = {
120889,
},
["Ping Aura"] = {
120915,
121256,
133481,
144354,
},
["Spawn Invisibility, 5 sec"] = {
120918,
},
["Spawn Invisibility, 8 sec"] = {
120919,
},
["Spawn Invisibility, 10 sec"] = {
120920,
},
["Spawn Invisibility, 2 sec"] = {
120921,
},
["Quest - Kun-Lai Summit - To the Last Man Summons - Lao-Chin (Start)"] = {
120922,
},
["Quest - Kun-Lai Summit - To the Last Man Summons - Ban"] = {
120923,
},
["Quest - Kun-Lai Summit - To the Last Man Summons - Suna"] = {
120924,
},
["Quest - Kun-Lai Summit - To the Last Man Summons - Lin"] = {
120925,
},
["Anim de Auto Montaria de Saurok"] = {
120927,
},
["Corto você!"] = {
120928,
},
["Quest - Generic Quest Ping"] = {
120931,
},
["Ódio Explosivo"] = {
120932,
},
["Quest - Kun-Lai Summit - Summon Barrel Bunny"] = {
120933,
},
["Quest - Kun-Lai Summit - Force Creator to Summon Barrel Bunny"] = {
120934,
},
["Raiva Ascendente"] = {
120935,
421994,
},
["Apagão!"] = {
120936,
},
["Quest - Kun-Lai Summit - Launch Yaungol Oil Barrel"] = {
120937,
},
["Golpe Ardente"] = {
120939,
402793,
402795,
414489,
},
["Residue Aura"] = {
120940,
},
["Ladrilho do Chão"] = {
120941,
},
["Sha"] = {
120944,
148071,
},
["Suco do Mu"] = {
120945,
},
["Casca de Resina"] = {
120946,
120955,
121095,
},
["Cho Cho Vai Vai!"] = {
120947,
},
["Armadilha Escorregadia"] = {
120950,
},
["Armadilha de Parada"] = {
120951,
},
["Quest - Generic Quest Ping 2"] = {
120952,
},
["Descendo pelo Buraco: Teia de Lann"] = {
120953,
},
["Quest - Kun-Lai Summit - To the Last Man Event Cleanup"] = {
120956,
},
["Quest - Kun-Lai Summit - Force Demon Creator Cleanup"] = {
120957,
},
["Granada Pandarênica Improvisada"] = {
120963,
},
["Bomba de Fumaça do Templo do Leste"] = {
120967,
},
["Quest - Kun-Lai Summit - To the Last Man Event Cleanup 2"] = {
120973,
},
["Detectar Jogador"] = {
120979,
},
["Quest - Kun-Lai Summit - To the Last Man Summons - Camera"] = {
120988,
},
["Quest - Kun-Lai Summit - Board Camera"] = {
120991,
},
["Quest - Kun-Lai Summit - Force Demon Creator Board Camera Vehicle"] = {
120992,
},
["Quest - Kun-Lai Summit - Camera Channel Beam"] = {
120999,
},
["Remove 85% Flag on Mantid"] = {
121001,
},
["Periodic Aura, Remove 85% Flag on Mantid"] = {
121002,
},
["Evocar Yeti Furioso"] = {
121003,
},
["Trigger Rampaging Yeti"] = {
121005,
},
["Chutar Barril Bomba"] = {
121009,
},
["Lufada de Ar"] = {
121029,
},
["Harmonização com Mana"] = {
121039,
},
["Fúria Opressiva"] = {
121073,
},
["Eliminar Essência de Fantasma"] = {
121088,
},
["Quest - Generic Quest Ping 3"] = {
121096,
},
["Patada Decapitante"] = {
121100,
},
["Quest - Kun-Lai Summit - Launch Finish This!"] = {
121108,
},
["Challenge Mode - 3 Second Warning"] = {
121110,
},
["Trama de Resina"] = {
121114,
},
["Aprisionado em resina"] = {
121116,
121448,
},
["Hellscream's Gift: Teleport Out Blackout"] = {
121123,
},
["Notificação de Toque da Morte"] = {
121125,
1221044,
},
["Acionador de Notificação de Toque da Morte"] = {
121128,
},
["Definir foco"] = {
121136,
},
["Shoot Focus"] = {
121137,
},
["Forçar Evocar Garrosh"] = {
121139,
},
["Quest - Kun-Lai Summit - Summon Suna for Transition"] = {
121140,
},
["Quest - Kun-Lai Summit - Summon Ban for Ride"] = {
121142,
},
["Quest - Kun-Lai Summit - Board Balloon"] = {
121143,
},
["Quest - Kun-Lai Summit - Force Demon Creator Board Baloon"] = {
121144,
},
["Quest - Kun-Lai Summit - Summon Baloon for Ride"] = {
121145,
},
["Quest - Kun-Lai Summit - Board Balloon Seat 3"] = {
121149,
},
["Quest - Kun-Lai Summit - Force Demon Creator Board Baloon Seat 3"] = {
121150,
},
["Quest - Kun-Lai Summit - End Baloon Ride"] = {
121151,
},
["Challenge Mode - 2 Second Warning"] = {
121155,
},
["Challenge Mode - 1 Second Warning"] = {
121156,
},
["Challenge Mode - 0 Second GO"] = {
121157,
},
["Challenge Mode - Completed Emote"] = {
121158,
},
["Challenge Mode - Difficulty Aura"] = {
121159,
},
["Despawn"] = {
121169,
150822,
193254,
208488,
272919,
284807,
286159,
},
["Lançar Escudo"] = {
121173,
},
["Erupção de Chamas"] = {
121174,
157467,
376783,
394652,
413005,
454837,
},
["Evocar Gu'jaw"] = {
121178,
},
["Evocar Gor'jaw"] = {
121179,
},
["Contemplação"] = {
121183,
342175,
},
["Quest - Kun-Lai Summit - Summon Ban Guardian"] = {
121187,
},
["Evocar Cria de Gu'jaw"] = {
121191,
},
["Inscrição da Presa do Tigre Maior"] = {
121192,
126997,
},
["Inscrição da Garra do Tigre Maior"] = {
121193,
126996,
},
["Inscrição do Chifre do Boi Maior"] = {
121194,
126994,
},
["Inscrição da Asa da Garça Maior"] = {
121195,
126995,
},
["Paragão 5"] = {
121198,
},
["Quest - Kun-Lai Summit - Ban Summons Cleanup"] = {
121199,
},
["Carregando Fardo de Feno"] = {
121202,
121204,
121206,
121207,
121208,
121209,
},
["Chegada de Gor'jaw"] = {
121203,
},
["Quest - Kun-Lai Summit - Summon Ban for Monastery"] = {
121205,
},
["Carregando Cesta de Piquenique"] = {
121210,
121211,
121212,
121213,
121214,
121215,
},
["Carregando Cesta de Grãos"] = {
121216,
121218,
121222,
121225,
121226,
121227,
},
["Yellow Ball Aura"] = {
121217,
},
["Purple Ball Aura"] = {
121219,
},
["Green Ball Aura"] = {
121220,
},
["Orange Ball Aura"] = {
121221,
},
["Seta Espiritual Inferior"] = {
121229,
},
["Hawkmaster with Hawk Aura"] = {
121240,
},
["Into the Mists Scene"] = {
121243,
},
["Espírito da Fúria"] = {
121244,
},
["Into the Mists MASTER"] = {
121248,
},
["Cutucar Você!"] = {
121249,
},
["Pancada de Barril"] = {
121253,
121255,
123063,
128847,
165148,
172780,
202482,
202484,
209152,
242686,
317495,
330911,
432228,
432229,
},
["Expressão do chefe"] = {
121254,
122133,
122182,
},
["Quest - Kun-Lai Summit - Yaungol Oil Effect"] = {
121258,
},
["Lançar Fardo de Feno"] = {
121264,
},
["Jogar Cesta de Piquenique"] = {
121266,
},
["Jogando Cesta de Grãos"] = {
121269,
},
["Summon Niuzao Strongarm"] = {
121270,
},
["Spawn Mantid Fliers Aura"] = {
121276,
},
["Quest - Kun-Lai Summit - Ban Quest Ping"] = {
121277,
},
["Golpes Poderosos"] = {
121283,
420792,
420793,
},
["Flauta de Grômulo"] = {
121294,
140960,
},
["Disparo do Canhão de Nurong"] = {
121298,
121299,
},
["Mogu Spectre Visual"] = {
121303,
},
["Summon Personal Nurong's Gun Vehicle"] = {
121307,
},
["Nurong's Gun Vehicle Visual Aura"] = {
121321,
},
["Zouchin Village (Cloudy/Light Rain)"] = {
121323,
},
["Resina Maleável"] = {
121421,
121422,
},
["Resina Seca Rápido"] = {
121447,
122063,
},
["Lâmina Sombria"] = {
121473,
200647,
200662,
274061,
277524,
},
["Lâmina Sombria de Mão Secundária"] = {
121474,
},
["Bênção do Parlágua"] = {
121483,
216528,
},
["Fede com eles"] = {
121484,
},
["Diapasão Klaxxi"] = {
121490,
121527,
122779,
122796,
126372,
126377,
},
["Pulso Ressonante"] = {
121491,
121492,
121503,
121515,
121516,
121530,
121531,
121539,
121540,
128460,
128461,
286840,
},
["Resonating Pulse Despawn"] = {
121493,
},
["ScaryCam"] = {
121529,
},
["Medo do Escuro"] = {
121532,
125745,
296800,
307261,
430823,
1266682,
},
["Vômito Ambarino"] = {
121533,
123472,
},
["Ping Random Unburrow Bunny"] = {
121534,
},
["Rifle de Francoatirador Ferro Negro"] = {
121535,
},
["Pena Angelical"] = {
121536,
121557,
158624,
},
["See Quest Invis 05 (Paragon 1)"] = {
121537,
},
["Self Submerge Trigger"] = {
121538,
},
["Summon Fei Li"] = {
121542,
},
["Into the Mists TELEPORT TIMER"] = {
121543,
},
["Into the Mists MASTER 02"] = {
121544,
},
["Into the Mists Scene - JF"] = {
121545,
},
["Jade Forest - Unlearned Flight to Cliffside 01"] = {
121553,
},
["Jade Forest - Unlearned Flight to Cliffside 02"] = {
121554,
},
["Jade Forest - Unlearned Flight to Cliffside 03"] = {
121555,
},
["Jade Forest - Unlearned Flight to Cliffside 04"] = {
121556,
},
["Replace Stand with No"] = {
121568,
},
["Replace Stand with Cry"] = {
121569,
},
["Replace Stand with Ready 1H"] = {
121571,
},
["Portal Effect: Wreck of the Sky Shark"] = {
121574,
121606,
},
["Barragem de Canhão"] = {
121577,
121600,
121605,
121607,
121608,
121609,
121610,
121611,
121613,
127529,
127530,
127531,
142058,
148159,
155280,
155281,
155282,
155283,
155284,
155295,
155296,
156128,
156129,
168129,
168148,
168384,
168385,
168390,
168511,
168514,
168515,
168537,
168539,
168540,
168541,
168552,
168820,
168822,
168927,
168929,
169079,
172593,
172594,
172596,
172597,
173470,
173477,
173479,
175118,
175119,
175144,
175145,
176126,
176127,
176128,
176129,
176131,
256369,
256371,
256372,
257304,
257305,
257309,
257310,
257453,
257540,
257583,
257585,
257753,
257962,
257963,
257964,
257965,
258850,
259301,
260283,
260341,
260343,
260956,
274421,
274488,
274490,
275883,
280673,
280674,
280676,
280677,
280678,
280679,
281591,
281926,
282363,
282377,
282378,
284820,
286290,
347370,
433047,
1312590,
1312593,
1312594,
},
["Seta de Raiva"] = {
121596,
357135,
},
["Mordida de Mosca-da-seiva"] = {
121602,
},
["Cria um Alvo de Arqueiros"] = {
121618,
},
["Galleon Anim Replacement Set"] = {
121619,
},
["Entre um Saurok e uma Espada"] = {
121626,
},
["Forcecast Between a Saurok and a Hard Place"] = {
121627,
},
["Jogar Fora Escudo Antimotim"] = {
121628,
121629,
},
["The Klaxxi Council: Begin Taxi"] = {
121637,
},
["Hora da História: Entre um Saurok e uma Espada"] = {
121643,
124938,
},
["Forcecast Riot Shield Throw Away"] = {
121649,
},
["Drop All Remaining Archery Targets"] = {
121654,
},
["Grunt Aura - Melee"] = {
121658,
},
["Grunt Reaction - Melee"] = {
121660,
},
["Grunt Reaction - Ranged"] = {
121661,
121724,
},
["Grunt Aura - Ranged"] = {
121662,
},
["Summon Taran Zhu"] = {
121676,
122468,
208411,
},
["Cosmetic - Small Dust (Thunder King Tablet)"] = {
121684,
},
["Cão"] = {
121717,
},
["Mount/Morph World Impact Only"] = {
121720,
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
["Lançar Tijolo"] = {
121762,
},
["To Bridge Earth and Sky: Cancel Aura"] = {
121766,
},
["Destino dos Kor'thik"] = {
121774,
121782,
121784,
},
["Ring Worm Intro Teleport"] = {
121776,
},
["Start Ring Worm Intro Camera"] = {
121780,
},
["Ring Worm Intro Camrea Teleport Timer"] = {
121781,
},
["Ring Worm Intro Guardian Ping and Phase Update"] = {
121785,
},
["Ring Worm Quest Start Guardian Ping"] = {
121786,
},
["Corda Shado-Pan"] = {
121798,
130559,
},
["Destino dos Sra'thik"] = {
121802,
121803,
121804,
},
["Montaria de Recrute um Amigo III"] = {
121805,
},
["Destino dos Zar'thik"] = {
121807,
121809,
121812,
},
["Sabedoria de Combate"] = {
121817,
129914,
453327,
453328,
453334,
},
["Noturnala Obsidiana"] = {
121820,
},
["Shado-Pan Rope Aura"] = {
121831,
},
["Engastar Cristal Ressoante Klaxxi"] = {
121833,
},
["Pantera Safira"] = {
121836,
121842,
},
["Pantera de Jade"] = {
121837,
121844,
},
["Pantera Rubi"] = {
121838,
121841,
},
["Pantera de Pedra Solar"] = {
121839,
121843,
},
["Pegar Barril"] = {
121863,
},
["Pegar Caneca"] = {
121864,
},
["Vô fedê você!"] = {
121865,
127657,
127659,
},
["Evocar Barril de Pólvora"] = {
121868,
},
["Evocar Cadáver do Totem de Ungá"] = {
121869,
},
["Arremessar Barril de Pólvora"] = {
121870,
206200,
},
["Arremesso de Cutelo"] = {
121871,
121872,
121888,
},
["Estado do alvo do Barril de Pólvora"] = {
121873,
},
["Prisão de Âmbar"] = {
121874,
121876,
121881,
121885,
127266,
129078,
417736,
417759,
417778,
417786,
},
["Cê tá fedido!"] = {
121875,
},
["Efeito do Gancho"] = {
121877,
},
["Cerveja Selvagem de Ungá Coletada"] = {
121878,
130268,
},
["BA-BAM!"] = {
121879,
121918,
},
["Sendo Esmagado"] = {
121883,
},
["Coração Caótico"] = {
121884,
449880,
449887,
},
["Jogar Cerveja Selvagem de Ungá no Caldeirão"] = {
121886,
},
["Eye Trigger Ping"] = {
121887,
},
["Alvo do Barril de Pólvora"] = {
121889,
},
["Olhos Veem Você"] = {
121890,
},
["Arremessar Garrafa Quebrada"] = {
121891,
},
["Pegando Escorbuto"] = {
121893,
},
["Evocar Arara"] = {
121894,
},
["Evocar Laranja Escorbuto"] = {
121895,
},
["Evocar Pássaros"] = {
121899,
},
["Evocar Laranja Escorbuto (Jogador)"] = {
121901,
},
["Cancelar Lançar Cutelo"] = {
121904,
},
["Caneca Coletada"] = {
121906,
},
["Barril Coletado"] = {
121907,
131760,
},
["Comendo a Laranja"] = {
121909,
},
["Escorbuto"] = {
121910,
121914,
141962,
},
["Chamado dos Pássaros"] = {
121911,
},
["Vitamina C"] = {
121913,
141517,
142132,
},
["Chute no Crânio"] = {
121915,
137707,
},
["Transformação em Geist"] = {
121916,
},
["Unga Jungle Brew Keg Scaling Aura"] = {
121917,
},
["Evocar Tirolesa"] = {
121919,
121944,
121952,
121956,
186906,
187364,
},
["Glifo de Berrante do Inverno"] = {
121920,
},
["Comer Banana"] = {
121921,
121925,
1216998,
1217000,
},
["Romper Âmbar: Iniciado"] = {
121922,
132572,
},
["Responder ao Arremesso da Laranja"] = {
121923,
},
["Responder a Coleta da Laranja"] = {
121924,
},
["Unga Brew Keg Scaling Aura Cover"] = {
121926,
},
["Forçar Jogador a fazer Ping para Jogar"] = {
121927,
},
["Forçar Jogador a fazer Ping para Pegar"] = {
121928,
},
["Atordoar Capitão Fedô"] = {
121929,
},
["Fixar no Carregador de Laranjas"] = {
121930,
},
["Estado do Canhão"] = {
121932,
},
["Aura do Caneco de Babam"] = {
121933,
},
["Cerveja Selvagem de Ungá"] = {
121934,
},
["Totem da Ilha do Macaco"] = {
121936,
},
["Olhar do Macaco Furioso"] = {
121937,
},
["Largar Cerveja"] = {
121938,
122131,
123538,
130262,
217067,
1236302,
},
["Evocar Cerveja"] = {
121939,
130263,
},
["Roubar Laranja"] = {
121940,
},
["Refresco do Bô"] = {
121941,
},
["Barril do Chefe Coletado"] = {
121942,
},
["Barra de Progresso da Preparação de Ungá"] = {
121943,
},
["Send Event Cauldron Event Completion"] = {
121945,
},
["Aura dos Barris de Pólvora de Babam"] = {
121946,
},
["Uma maçã por dia..."] = {
121947,
},
["Crescimento Parasitário"] = {
121949,
122359,
123227,
123265,
123278,
123279,
123280,
123409,
123410,
123411,
123412,
123413,
123414,
123415,
124366,
124367,
124374,
124376,
168885,
},
["Frustração"] = {
121950,
1280821,
},
["Cura do Mestre Cervejeiro Bô"] = {
121953,
},
["Foguete Ba-Bam"] = {
121954,
121958,
},
["Brewmaster Bo's Healing Aura"] = {
121955,
},
["Fantasia - Chihozen Binono"] = {
121959,
},
["Cutilada de Punho"] = {
121960,
},
["Redemoinho Barragem de Foguetes"] = {
121962,
},
["Jogar a Cerveja Ungá Derramada no Caldeirão"] = {
121963,
},
["Evocar Poça de Cerveja Ruim"] = {
121964,
},
["Bombardeiro da Selva"] = {
121965,
},
["Evocar Cerveja Derramada"] = {
121969,
123204,
},
["Explosão de Lançar Barril"] = {
121972,
},
["Curar Escorbuto"] = {
121973,
},
["Respingo de Cerveja"] = {
121974,
131309,
},
["Barril Quebrando"] = {
121975,
},
["Aura do Barril de Chihozen Binono"] = {
121976,
},
["Desaparecer Laranja"] = {
121977,
},
["Escorbuto Estourado!"] = {
121978,
},
["Ciclone Tropical"] = {
121979,
121983,
121985,
},
["Remover Aura de Pegar"] = {
121980,
},
["Estouro Instável"] = {
121981,
121982,
121984,
128303,
128322,
128324,
128325,
128326,
329521,
329836,
329858,
385290,
385291,
385294,
424077,
424195,
458040,
},
["Encantar Arma - Arma Mágica"] = {
121988,
},
["Arma Mágica (DND)"] = {
121992,
},
["Bisturi de Âmbar"] = {
121994,
121995,
},
["Âmbar Derretido"] = {
122004,
122005,
},
["Enchantment Passive Test"] = {
122008,
},
["Lançar Caneca Flamejante"] = {
122010,
122022,
},
["Mantid Wave Controller"] = {
122019,
},
["The Klaxxi Council: Taxi Broadcasts"] = {
122020,
},
["Rastrear Mascotes"] = {
122026,
1244920,
1244922,
1245325,
},
["Set Alternate Power to 0"] = {
122040,
},
["Navegar no Navio Pirata Hozen"] = {
122060,
},
["Resina Corrosiva"] = {
122064,
122123,
128425,
128427,
128428,
129005,
},
["Agarrão Parceiro"] = {
122068,
},
["Preparando"] = {
122069,
126681,
154331,
208439,
359626,
361332,
361416,
361468,
361647,
384419,
384438,
384457,
399076,
405326,
439170,
1227656,
1246767,
1249576,
1287236,
},
["The Klaxxi Council: Kill Credit"] = {
122070,
},
["Copiar Pontos de Vida"] = {
122074,
},
["Efeito Secundário de Qualquer Acerto Nocivo"] = {
122077,
},
["Medo da Morte"] = {
122078,
296810,
},
["Entregador da Bomba"] = {
122079,
},
["Bomba da Praia"] = {
122080,
},
["The Klaxxi Council: Trigger Set 01"] = {
122084,
},
["The Klaxxi Council: Trigger Kil'ruk 01"] = {
122085,
},
["Explosão da Bomba da Praia"] = {
122087,
},
["Escolta em andamento"] = {
122088,
122089,
},
["Aura Abrasadora GRANDE"] = {
122091,
},
["Pandalizado"] = {
122099,
},
["Sinalizador de Canhão"] = {
122101,
},
["Impacto do Canhão"] = {
122103,
125456,
270013,
436216,
},
["Evocar Batu"] = {
122104,
},
["Escolhido de Eluna"] = {
122114,
},
["Medo do Abandono"] = {
122119,
},
["Medo de Altura"] = {
122120,
1301304,
1301323,
1301325,
1301327,
1301329,
1302835,
1313538,
1321888,
1329772,
},
["Iaque Muito Mau"] = {
122124,
},
["Poça de Resina Corrosiva"] = {
122125,
},
["Visual de Jogar Barril"] = {
122129,
},
["Libertar Serpente"] = {
122132,
},
["Casca de Lenha"] = {
122134,
},
["Evocar Fantasma de Urnas - Evocar"] = {
122137,
},
["Evocar Emboscador Ungá"] = {
122148,
},
["Impaciente"] = {
122149,
146497,
198923,
198924,
215996,
216715,
216831,
216908,
221296,
227380,
231421,
422415,
422417,
422430,
422432,
},
["Ajuda de Rikkitun"] = {
122153,
},
["Redirecionamento Kil'ruk"] = {
122156,
},
["Garras de Aço"] = {
122157,
},
["Anjo da Morte"] = {
122158,
123075,
131767,
141859,
148652,
434905,
441733,
443761,
},
["Mochila de Cerveja Pandarênica"] = {
122159,
},
["Bombas a caminho!"] = {
122160,
122207,
124439,
},
["Motherseed Visual Aura"] = {
122162,
},
["Cavalgar Barril"] = {
122163,
122169,
},
["Levitar Semente-mãe"] = {
122165,
},
["Reverter Lançamento de Aniquilar"] = {
122166,
},
["Cosmetic - Loot Sparkles - GREEN"] = {
122170,
},
["Canto Rikkitun"] = {
122171,
122957,
128415,
},
["Summon Ancient Haunt"] = {
122172,
},
["Forcecast Summon Ancient Haunt"] = {
122173,
},
["Recolher Restos Mortais"] = {
122177,
122187,
122188,
},
["Evoca Pássaro Grande"] = {
122178,
},
["Orbe das Sombras"] = {
122183,
},
["Evocar Espreitador de Barril"] = {
122184,
125918,
},
["Health Stalker"] = {
122185,
},
["Efeito do portal: Ungá Ingô"] = {
122186,
},
["Medicamento Hozen Antigo"] = {
122190,
},
["Névoa Rejuvenescedora de Bô"] = {
122192,
122194,
123898,
123908,
126667,
},
["Kill Credit WEST"] = {
122195,
},
["Kill Credit SOUTHEAST"] = {
122196,
},
["Kill Credit NORTHEAST"] = {
122197,
},
["Alvo Sônico"] = {
122201,
},
["Quest - Townlong Steppes - Destroy Yak"] = {
122202,
},
["Seleção de alvo do Barril"] = {
122205,
122537,
},
["Cachaça Barriga de Ferro"] = {
122206,
},
["Labareda Jade"] = {
122208,
122210,
},
["Apelo ao Aniquilador dos Ventos"] = {
122209,
},
["Queimadura de Jade"] = {
122211,
},
["Jade Blaze Periodic (DNT)"] = {
122212,
},
["Hui Gigante"] = {
122213,
},
["Set Anchor Point"] = {
122219,
},
["Lançamento Reverso de Montaria S3 (Alvo do Assento 1)"] = {
122227,
},
["Lançamento Reverso de Montaria S4 (Alvo do Assento 2)"] = {
122228,
},
["Piche Cristalizado"] = {
122246,
},
["Procurar Canhoneiros"] = {
122247,
},
["Light's Hammer Cosmetic"] = {
122257,
122258,
158407,
158408,
338929,
},
["Cerveja Amaldiçoada"] = {
122260,
},
["PRK Test II"] = {
122261,
},
["Trança das Dez Canções"] = {
122688,
122698,
},
["Trilhas de Disparos de Canhão da Aliança na Intro da Horda"] = {
122262,
},
["Complete \"Make A Fighter Out of Me\" Clean Up"] = {
122264,
},
["Cancel Aura: Angel of Death Preview"] = {
122265,
},
["Relíquia das Terras Devastadas"] = {
122266,
122273,
},
["Signo das Terras Devastadas"] = {
122267,
122274,
},
["Emblema das Terras Devastadas"] = {
122268,
122275,
},
["Insígnia das Terras Devastadas"] = {
122269,
122276,
},
["Distintivo das Terras Devastadas"] = {
122270,
122277,
},
["Shomi Kill Credit"] = {
122271,
124304,
124306,
},
["Shomi Quest Giver Record On"] = {
122272,
},
["Atenuar Ferimento"] = {
122278,
123715,
175395,
},
["Elixir Curativo"] = {
122280,
122281,
427296,
428439,
467281,
},
["Guardar Barril"] = {
122297,
155438,
},
["Aura Guardiã de Fei Li"] = {
122298,
},
["Cancelar Lança de Empalação"] = {
122299,
},
["Visual do Psicodemônio"] = {
122300,
},
["Quest - Townlong Steppes - Summon Hopping Ghosts"] = {
122308,
},
["Marca das Catacumbas"] = {
122309,
122319,
},
["Signo das Catacumbas"] = {
122310,
122320,
},
["Emblema das Catacumbas"] = {
122311,
122321,
},
["Medalhão das Catacumbas"] = {
122312,
122322,
},
["Símbolo das Catacumbas"] = {
122313,
122323,
},
["Signo da Compaixão"] = {
122314,
122324,
},
["Signo da Fidelidade"] = {
122315,
122325,
},
["Signo da Graça"] = {
122316,
122326,
},
["Signo da Paciência"] = {
122317,
122327,
},
["Signo da Devoção"] = {
122318,
122328,
},
["Quest - Townlong Steppes - Summon Hopping Ghosts 4"] = {
122330,
},
["Quest - Townlong Steppes - Summon Hopping Ghosts 3"] = {
122331,
},
["Quest - Townlong Steppes - Summon Hopping Ghosts 2"] = {
122332,
},
["Sonic Ring Visual [DNT]"] = {
122334,
},
["Cosmético - Armadilha de Almas"] = {
122335,
},
["Anel Sônico"] = {
122336,
},
["Mil Punhos"] = {
122337,
},
["Escolher Fei Li"] = {
122338,
},
["Escolher Flor Nívea"] = {
122339,
},
["Escolher Yalia Sábio Sussurro"] = {
122340,
},
["Temporizador de Cena 01"] = {
122341,
},
["Locate Paragon 4 Quest Credit"] = {
122342,
},
["Cortar para a Escuridão"] = {
122343,
},
["Has Barrel"] = {
122345,
},
["Designação do Barril"] = {
122346,
122347,
130294,
},
["Aura Corrosiva"] = {
122348,
122349,
},
["Barris"] = {
122353,
},
["Summon Snow Blossom"] = {
122356,
},
["Summon Yalia Sagewhisper"] = {
122357,
},
["Navegar de volta no Navio Pirata Hozen"] = {
122361,
},
["Summon Sonic Rings - Tri Shot"] = {
122362,
},
["Clear Barrel Delivery"] = {
122363,
},
["Summon Sonic Rings - 4 Diagonals"] = {
122365,
122366,
122367,
122368,
},
["Remoldar Vida"] = {
122370,
122784,
124136,
},
["Mata-Hozen"] = {
122373,
},
["Pré-lançar Matador de Hozen"] = {
122374,
},
["Summon Sonic Rings - Sprial Clockwise"] = {
122375,
},
["Largar Barril"] = {
122376,
},
["Summon Sonic Rings - Ripple"] = {
122377,
},
["Desespero de Zhu: Reposição de Quintessência de Uwe-Mo"] = {
122384,
},
["Forcecast Barrel Drop"] = {
122385,
},
["Armadura de Perna de Escamas de Ferro"] = {
122386,
124128,
},
["Armadura de Perna de Couro Sombrio"] = {
122387,
124129,
},
["Armadura de Perna de Couro da Fúria"] = {
122388,
124127,
},
["Golpe Âmbar"] = {
122389,
},
["Disparar Besta"] = {
122391,
165426,
182106,
265499,
276657,
329020,
376942,
377722,
},
["Magilinha Cerúlea Maior"] = {
122392,
125555,
},
["Magilinha Perolada Maior"] = {
122393,
125554,
},
["Lutando para se Controlar"] = {
122395,
},
["Disparar Defensor"] = {
122397,
},
["Explosão de Âmbar"] = {
122398,
122402,
133603,
143967,
312246,
312261,
},
["Covardes!"] = {
122399,
},
["Frenesi de Peixe"] = {
122404,
},
["Chuva de Lâminas"] = {
122406,
122407,
239081,
239082,
239083,
393270,
393278,
393282,
393289,
},
["Golpe Kor'thik"] = {
122409,
123962,
123963,
},
["Lançar Arma da Mão Principal"] = {
122410,
},
["Rik Rik Nervoso"] = {
122411,
},
["Tacar"] = {
122413,
122418,
122420,
185902,
185903,
185966,
185979,
359951,
},
["Derramando Cerveja"] = {
122414,
},
["Derramando Cerveja (Pegar)"] = {
122417,
},
["Flecha com Ponta Incendiária"] = {
122423,
126328,
129119,
},
["Acender Fogo da Cerveja"] = {
122424,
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
["Rolha Estourada"] = {
122436,
},
["Summon Sonic Rings - Quad Shot"] = {
122437,
},
["Sha Ativo"] = {
122438,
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
386941,
394514,
},
["Quest - Townlong Steppes - Summon Protector Yi"] = {
122441,
},
["Evocar Lao-Chin"] = {
122442,
122459,
122463,
125250,
},
["Drenagem de Energia e 50% dos PV"] = {
122452,
},
["Ouro Ativo"] = {
122453,
124176,
},
["Pisada de Tartaruga"] = {
122462,
122466,
122469,
},
["Toque do Karma"] = {
122470,
124280,
125174,
},
["Ping - Player is <= 50% Health"] = {
122471,
},
["Ping - Player is <= 25% Health"] = {
122472,
},
["Generic - Register with Demon Creator as Health Listener"] = {
122476,
},
["Aura do Barril de Ookie"] = {
122478,
},
["Snatch Master's Flame Backup Aura Timer"] = {
122483,
},
["Forced Open Edict of Temperance"] = {
122484,
},
["Comer Peixe"] = {
122485,
122493,
164468,
168473,
182518,
182520,
210187,
214223,
1307051,
},
["Forced Open Edict of Temperance Aura"] = {
122486,
},
["Aspecto do Falcão"] = {
122487,
204593,
204597,
},
["Aspecto do Guepardo"] = {
122489,
186257,
186258,
186283,
203233,
263829,
343241,
356781,
391082,
391337,
},
["Aspecto da Matilha"] = {
122490,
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
["Cosmetic Shadow Channel"] = {
122499,
177757,
184330,
184801,
},
["Engrandalhecer"] = {
122500,
},
["Pó de Cenoura"] = {
122501,
},
["Arroz-foguete"] = {
122502,
},
["Âmbar Ardente"] = {
122503,
122504,
123020,
},
["Generic - Unregister with Demon Creator as Health Listener"] = {
122505,
},
["Trigger Lao-Chin Holdout Finished Line"] = {
122508,
},
["Summon Sonic Rings - Backwards"] = {
122511,
},
["Summon Sonic Rings - Forward and Back"] = {
122512,
},
["Consumir Âmbar"] = {
122516,
123156,
},
["Clear Has Barrel"] = {
122518,
},
["Trigger Lao-Chin Holdout Turn-in Despawn"] = {
122521,
},
["Drenar Barril (Topo)"] = {
122522,
},
["Queimar Cadáver de Mantídeo"] = {
122523,
},
["Summon Mantid Shooting Gallery Boss Aura"] = {
122525,
},
["Summon Mantid Shooting Gallery Boss"] = {
122526,
},
["Espírito Feérico"] = {
122529,
122564,
122567,
123309,
123311,
},
["Despertar brusco: Sussurro do Chefe 1"] = {
122530,
},
["Flying Boss Kill Credit"] = {
122533,
},
["Despertar brusco: Pulso Sônico"] = {
122536,
},
["Carapaça de Âmbar"] = {
122540,
},
["Despertar brusco: Malik Surge"] = {
122544,
},
["See Quest Invis 06 (Paragon 2)"] = {
122545,
},
["Missão - Explosão de Cerveja Visual"] = {
122546,
},
["Boss Proximity Aura"] = {
122548,
},
["Teleporte para o Festival da Cerveja da Lua"] = {
122549,
},
["Rude Wakening: Trigger Malik 01"] = {
122550,
},
["Limpando a Prateleira"] = {
122553,
},
["The Challenger's Ring: Summon Snow Blossom Actor"] = {
122554,
},
["Mutação Concentrada"] = {
122556,
},
["The Challenger's Ring: Summon Snow Blossom Fighter"] = {
122557,
},
["Generic - Timer Aura"] = {
122558,
},
["See Corpse Aura"] = {
122559,
},
["Invisible Corpse Aura"] = {
122560,
},
["Force Nearby Players to Phase Update"] = {
122561,
},
["Summon Nurong"] = {
122563,
124159,
125249,
129162,
},
["Treinando Shomi"] = {
122565,
},
["Start Spyglass Camera"] = {
122566,
},
["Elmo da Guarda Espiritual"] = {
122568,
},
["Omoplatas da Guarda Espiritual"] = {
122569,
},
["Peitoral da Guarda Espiritual"] = {
122570,
},
["Manoplas da Guarda Espiritual"] = {
122571,
},
["Coxotes da Guarda Espiritual"] = {
122572,
},
["Braçadeiras da Guarda Espiritual"] = {
122573,
},
["Botas da Guarda Espiritual"] = {
122574,
},
["Cinto da Guarda Espiritual"] = {
122575,
},
["Elmo da Forja Espectral"] = {
122576,
},
["Omoplatas da Forja Espectral"] = {
122577,
},
["Peitoral da Forja Espectral"] = {
122578,
},
["Manoplas da Forja Espectral"] = {
122579,
},
["Coxotes da Forja Espectral"] = {
122580,
},
["Braçadeiras da Forja Espectral"] = {
122581,
},
["Botas da Forja Espectral"] = {
122582,
},
["Cinto da Forja Espectral"] = {
122583,
},
["Elmo de Finoaço"] = {
122584,
},
["Omoplatas de Finoaço"] = {
122585,
},
["Peitoral de Finoaço"] = {
122586,
},
["Manoplas de Finoaço"] = {
122587,
},
["Coxotes de Finoaço"] = {
122588,
},
["Braçadeiras de Finoaço"] = {
122589,
},
["Botas de Finoaço"] = {
122590,
},
["Cinto de Finoaço"] = {
122591,
},
["Elmo da Guarda Espiritual Magistral"] = {
122592,
},
["Omoplatas da Guarda Espiritual Magistrais"] = {
122593,
},
["Peitoral da Guarda Espiritual Magistral"] = {
122594,
},
["Manoplas da Guarda Espiritual Magistrais"] = {
122595,
},
["Coxotes da Guarda Espiritual Magistrais"] = {
122596,
},
["Braçadeiras da Guarda Espiritual Magistrais"] = {
122597,
},
["Botas da Guarda Espiritual Magistrais"] = {
122598,
},
["Cinto da Guarda Espiritual Magistral"] = {
122599,
},
["Elmo de Finoaço Magistral"] = {
122608,
},
["Omoplatas de Finoaço Magistrais"] = {
122609,
},
["Peitoral de Finoaço Magistral"] = {
122610,
},
["Manoplas de Finoaço Magistrais"] = {
122611,
},
["Coxotes de Finoaço Magistrais"] = {
122612,
},
["Braçadeiras de Finoaço Magistrais"] = {
122613,
},
["Botas de Finoaço Magistrais"] = {
122614,
},
["Cinto de Finoaço Magistral"] = {
122615,
},
["Elmo Retaliador do Rival"] = {
122616,
},
["Omoplatas Retaliadoras do Rival"] = {
122617,
},
["Peitoral Retaliador do Rival"] = {
122618,
},
["Manoplas Retaliadoras do Rival"] = {
122619,
},
["Coxotes Retaliadores do Rival"] = {
122620,
},
["Braçadeiras Retaliadoras do Rival"] = {
122621,
},
["Botas Retaliadoras do Rival"] = {
122622,
},
["Cinto Retaliador do Rival"] = {
122623,
},
["Elmo Espiritual do Rival"] = {
122624,
},
["Omoplatas Espirituais do Rival"] = {
122625,
},
["Peitoral Espiritual do Rival"] = {
122626,
},
["Manoplas Espirituais do Rival"] = {
122627,
},
["Coxotes Espirituais do Rival"] = {
122628,
},
["Braçadeiras Espirituais do Rival"] = {
122629,
},
["Botas Espirituais do Rival"] = {
122630,
},
["Cinto Espiritual do Rival"] = {
122631,
},
["Fivela de Cinto de Aço Vivo"] = {
122632,
131467,
},
["Chave-mestra Fantasma"] = {
122633,
130100,
},
["Escudo de Finoaço"] = {
122635,
},
["Escudo da Guarda Espiritual"] = {
122636,
},
["Machado de Armação de Forja"] = {
122637,
},
["Lâmina da Forja Espectral"] = {
122638,
},
["Martelo Espectral"] = {
122639,
},
["Lâmina Espectral Dizimadora"] = {
122640,
},
["Fragmento Fantasma"] = {
122641,
},
["Escudo de Finoaço Magistral"] = {
122642,
},
["Escudo da Guarda Espiritual Magistral"] = {
122643,
},
["Machado de Armação de Forja Magistral"] = {
122644,
},
["Lâmina da Forja Espectral Magistral"] = {
122645,
},
["Martelo Espectral Magistral"] = {
122646,
},
["Lâmina Espectral Dizimadora Magistral"] = {
122647,
},
["Fragmento Fantasma Magistral"] = {
122648,
},
["Peitoral do Aniquilador Fantasma"] = {
122649,
},
["Manoplas do Aniquilador Fantasma"] = {
122650,
},
["Peitoral de Aço Vivo"] = {
122651,
},
["Manoplas de Aço Vivo"] = {
122652,
},
["Peitoral de Aço Ancião"] = {
122653,
},
["Manoplas de Aço Ancião"] = {
122654,
},
["Aldeões Cumprimentam Você"] = {
122657,
122658,
},
["Cosmetic - Drink In Chair"] = {
122659,
},
["MODELO DE JOALHERIA"] = {
122660,
},
["Anel Ornado"] = {
122661,
},
["Gargantilha Fogo da Sombra"] = {
122662,
},
["Pedra-ladina da Vidência"] = {
122663,
},
["Coração da Terra"] = {
122664,
},
["Anel Sombrio de Pedra-ladina"] = {
122665,
},
["Sinete do Lorde"] = {
122666,
},
["Anel da Queda Leonina"] = {
122667,
},
["Anel de Sangue"] = {
122668,
},
["Reflexo do Mar"] = {
122669,
},
["Amuleto de Quebragolem"] = {
122670,
},
["Corrente da Viúva"] = {
122671,
},
["Círculo do Mago Celeste"] = {
122672,
},
["Pingente de Opala Tigre"] = {
122673,
},
["Olho-de-serpente Delicado"] = {
122674,
},
["Olho-de-serpente Vistoso"] = {
122675,
},
["Olho-de-serpente Brilhante"] = {
122676,
},
["Olho-de-serpente Faiscante"] = {
122677,
},
["Olho-de-serpente Sólido"] = {
122678,
},
["Olho-de-serpente Sutil"] = {
122679,
},
["Olho-de-serpente Liso"] = {
122680,
},
["Olho-de-serpente Rígido"] = {
122681,
},
["Olho-de-serpente Veloz"] = {
122682,
},
["Olho-de-serpente Preciso"] = {
122683,
},
["Olho-de-serpente Fraturado"] = {
122684,
},
["Olho-de-serpente Dardejante"] = {
122685,
},
["Relíquia do Verme do Medo"] = {
122686,
122696,
},
["Amuleto das Dez Canções"] = {
122687,
122697,
},
["Nó das Dez Canções"] = {
122689,
122699,
},
["Distintivo do Verme do Medo"] = {
122690,
122700,
},
["Relíquia de Kypari Zar"] = {
122691,
122701,
},
["Signo de Kypari Zar"] = {
122692,
122702,
},
["Emblema de Kypari Zar"] = {
122693,
122703,
},
["Insígnia de Kypari Zar"] = {
122694,
122704,
},
["Distintivo de Kypari Zar"] = {
122695,
122705,
},
["Cancelamento de Ruídos"] = {
122706,
122707,
},
["Grande Iaque da Expedição"] = {
122708,
122729,
},
["Força e Verve"] = {
122713,
122718,
314333,
314385,
314431,
314432,
},
["Diligência do Andarilho das Lendas"] = {
122714,
},
["Portal Effect: Shado-Pan Garrison"] = {
122716,
138816,
138819,
},
["Portal: Guarnição Shado-Pan"] = {
122717,
138818,
},
["Coletando Vulto"] = {
122720,
},
["Coletar Vulto"] = {
122721,
122722,
122723,
122724,
},
["Emitir Vulto"] = {
122725,
},
["Portal: Shan'ze Dao"] = {
122726,
},
["Portal Effect: Shan'ze Dao"] = {
122727,
},
["A Cry in the Dark: Trigger Set 01"] = {
122728,
},
["Create Noise Cancelling Area Trigger"] = {
122731,
},
["Jade Raccoon Despawn Aura - HW"] = {
122732,
},
["Jade Raccoon Despawn"] = {
122733,
},
["Cones Quebrados"] = {
122737,
},
["Converter"] = {
122740,
308380,
},
["The Challenger's Ring: Despawn Summons"] = {
122742,
},
["The Challenger's Ring: Summon Yalia Sagewhisper Fighter"] = {
122746,
},
["Chamado dos Espíritos Afiados"] = {
122747,
},
["Peixim"] = {
122748,
},
["Pedir ao Místico Chapéu de Pássaro que Saia."] = {
122750,
},
["Pedir ao Primo Mãomole que Saia"] = {
122751,
},
["Pontos Fracos"] = {
122757,
123235,
123423,
123424,
123425,
123426,
123427,
123428,
},
["Exalar"] = {
122760,
122761,
418269,
418308,
},
["Abandonar Ringue do Desafiante"] = {
122762,
},
["Aura Guardiã de Flor Nívea"] = {
122765,
},
["Aura Guardiã de Yalia"] = {
122766,
},
["Sombras do Medo"] = {
122767,
122768,
125843,
},
["Forcecast Ping Fighter"] = {
122772,
},
["Ping Fighter"] = {
122776,
},
["Magia Difusa"] = {
122783,
1243287,
},
["Feixe de Âmbar"] = {
122785,
128110,
},
["The Challenger's Ring: Summon Yalia Actor"] = {
122787,
},
["Update Phases and Summon Rocks"] = {
122788,
},
["Âmbar Borbulhante"] = {
122790,
122977,
125719,
128912,
},
["Yi Guardian Aura"] = {
122793,
},
["Repulsão do Âmbar"] = {
122798,
},
["Atados por madeira: Criar Madeira"] = {
122817,
},
["Pó de Purpurino"] = {
122823,
122825,
122826,
122833,
},
["Test Vehicle"] = {
122824,
147984,
},
["Bandagens Shado-pan"] = {
122829,
},
["Chao Guardian Aura"] = {
122830,
},
["Estapear Purpurino"] = {
122834,
},
["Blasterboot Jump 02"] = {
122836,
},
["Summon Kaz'tik Visual"] = {
122837,
},
["Talho da Tormenta"] = {
122838,
122839,
122842,
122850,
122853,
122854,
125689,
125690,
125692,
472662,
},
["Céu Ativo do Sha"] = {
122841,
},
["Blasterboot Jump 01"] = {
122846,
},
["Blasterboot Visual"] = {
122848,
},
["Rosnado do Cachorro"] = {
122849,
},
["Alerta do Raide: Estou Parado em Águas Purificadoras"] = {
122851,
},
["Sopro Solar"] = {
122855,
123105,
},
["Cachorros Me Odeiam"] = {
122856,
},
["Banho de Luz"] = {
122858,
279872,
279873,
279874,
1256384,
},
["Cancelar Fixação da Aura nos Jogadores"] = {
122859,
},
["Estandarte do Lótus Dourado"] = {
122863,
},
["QA Test Stun"] = {
122865,
},
["QA Test Root"] = {
122866,
},
["QA Test Proc Root"] = {
122867,
},
["QA Test Proc Stun"] = {
122868,
},
["QA Test Fear"] = {
122869,
},
["QA Test Horror"] = {
122870,
},
["Provocar Cachorro"] = {
122875,
},
["QA Test Disarm"] = {
122876,
},
["QA Test Cyclone"] = {
122878,
},
["QA Test Incapacitate (Mez DR)"] = {
122879,
122880,
},
["Seta Instável"] = {
122881,
122907,
122938,
},
["QA Test Silence"] = {
122882,
},
["QA Test Charm"] = {
122883,
},
["QA Test 50% snare"] = {
122885,
},
["QA Test 70% Snare"] = {
122886,
},
["QA Test Interrupt"] = {
122887,
},
["QA Test 25% Heal Reduction"] = {
122889,
},
["QA Test Sprint"] = {
122891,
},
["QA Test Damage Absorb"] = {
122892,
},
["QA Test Heal Absorb"] = {
122893,
},
["Relíquia Rastejante"] = {
122896,
122901,
},
["Signo Rastejante"] = {
122897,
122902,
},
["Emblema Rastejante"] = {
122898,
122903,
},
["Insígnia Rastejante"] = {
122899,
122904,
},
["Distintivo Rastejante"] = {
122900,
122905,
},
["QA Test -100% Energy Regen"] = {
122906,
},
["QA Test Cast 50% Speed Reduction"] = {
122909,
},
["QA Test Cast 100% Speed Reduction"] = {
122910,
},
["Houndmaster Dog Chow"] = {
122911,
},
["Shinyseed Visual Aura"] = {
122915,
},
["Houndmaster Braun Eaten"] = {
122916,
},
["Relíquia do Sonho Dourado"] = {
122917,
122922,
},
["Signo do Sonho Dourado"] = {
122918,
122923,
},
["Emblema do Sonho Dourado"] = {
122919,
122924,
},
["Insígnia do Sonho Dourado"] = {
122920,
122925,
},
["Distintivo do Sonho Dourado"] = {
122921,
122926,
},
["Salto do Cachorro para o Chefe"] = {
122927,
122929,
122932,
},
["Limpar Garganta"] = {
122933,
},
["Colher Flor"] = {
122934,
},
["Keg Delivery Credit"] = {
122935,
},
["Rescue Captive Spirit Ping"] = {
122937,
},
["Levitar Rochas"] = {
122940,
},
["Summon Kaz'tik Precast"] = {
122943,
},
["Estado do Âmbar de Iyyokuk"] = {
122945,
},
["Evocar Sha Instável"] = {
122946,
122952,
122953,
122954,
},
["Statue Freeze Standing Anim Kit"] = {
122947,
},
["Golpe Oculto"] = {
122949,
122982,
122994,
123017,
125242,
},
["Estado do Âmbar de Vovó Malte do Trovão"] = {
122951,
},
["Rugido Provocador"] = {
122959,
309675,
404467,
423120,
},
["Elder Shu Bandage Visual"] = {
122961,
},
["Atenuando"] = {
122970,
},
["Quest - Townlong Steppes - Summon Chao the Voice"] = {
122971,
},
["Salvaguarda"] = {
122972,
122973,
223657,
223658,
259121,
335196,
335198,
401467,
424654,
424655,
1251390,
1251392,
1251393,
1285978,
},
["Tempestade Celestial"] = {
122976,
123013,
138634,
138637,
198053,
1234752,
},
["Evocar Terror Encarnado"] = {
122995,
122996,
},
["Corrupção Celestial"] = {
122997,
},
["Linguista Arcano"] = {
122998,
122999,
210086,
1235476,
1257704,
1302361,
},
["Âmbar Volátil"] = {
123014,
123198,
},
["Estado do Âmbar de Han"] = {
123015,
},
["Concentração Celestial"] = {
123016,
},
["Bombardeiro Sônico"] = {
123021,
123029,
123057,
123065,
128112,
},
["Evocar Terrorzinho"] = {
123026,
123027,
123038,
123508,
},
["Raiva de Shan'ze"] = {
123031,
},
["Esfera Negra"] = {
123034,
123364,
123366,
},
["Mantid Barrel Interact"] = {
123035,
},
["Pavor"] = {
123036,
341492,
404300,
404307,
404310,
450097,
1301354,
1320915,
1329781,
1329859,
},
["Player Throw Barrel"] = {
123039,
},
["Dobramentes"] = {
123040,
132604,
200174,
284485,
292573,
382109,
1230339,
1280137,
},
["Create Stunned White Petal Carp Item"] = {
123041,
},
["Observar Combate"] = {
123042,
123650,
},
["Quest - Townlong Steppes - Summon Lao-Chin"] = {
123046,
},
["Lao-Chin Guardian Aura"] = {
123047,
},
["Evocar Han Malte do Trovão"] = {
123048,
},
["Sorver Poder"] = {
123050,
200010,
262484,
262485,
284621,
284622,
343727,
},
["Kaz'tik Emerges Ground Effect"] = {
123053,
},
["Summon Stunned Whitepetal Carp"] = {
123056,
},
["Desestabilizar"] = {
123059,
157657,
163466,
263902,
334688,
334695,
351091,
351092,
352886,
359688,
372632,
408805,
413070,
},
["Libertar-se"] = {
123060,
146708,
154147,
154152,
168509,
175051,
193017,
257322,
257325,
286778,
303675,
341409,
341410,
388558,
417462,
453499,
1223090,
1224419,
1290613,
},
["Pesca de Ren"] = {
123061,
},
["Rocha Verde Inicial"] = {
123064,
},
["Chuva Celestial"] = {
123067,
125075,
},
["Comer Gazela: Carne"] = {
123068,
},
["Comer Gazela: Osso"] = {
123069,
},
["Comer Gazela"] = {
123070,
},
["Item - Death Knight T14 DPS 2P Bonus"] = {
123077,
},
["Item - Death Knight T14 DPS 4P Bonus"] = {
123078,
},
["Item - Death Knight T14 Blood 2P Bonus"] = {
123079,
},
["Item - Death Knight T14 Blood 4P Bonus"] = {
123080,
},
["Bodum"] = {
123081,
},
["Item - Druid T14 Balance 2P Bonus"] = {
123082,
},
["Item - Druid T14 Balance 4P Bonus"] = {
123083,
},
["Item - Druid T14 Feral 2P Bonus"] = {
123084,
},
["Item - Druid T14 Feral 4P Bonus"] = {
123085,
},
["Item - Druid T14 Guardian 2P Bonus"] = {
123086,
},
["Item - Druid T14 Guardian 4P Bonus"] = {
123087,
},
["Item - Druid T14 Restoration 2P Bonus"] = {
123088,
},
["Item - Druid T14 Restoration 4P Bonus"] = {
123089,
},
["Item - Hunter T14 2P Bonus"] = {
123090,
},
["Item - Hunter T14 4P Bonus"] = {
123091,
},
["Sonic Divebomb Visual"] = {
123094,
},
["Taran Zhu Kill - Achievement"] = {
123095,
},
["Master Snowdrift Kill - Achievement"] = {
123096,
},
["Item - Mage T14 2P Bonus"] = {
123097,
},
["Item - Mage T14 4P Bonus"] = {
123101,
},
["Item - Paladin T14 Holy 2P Bonus"] = {
123102,
},
["Item - Paladin T14 Holy 4P Bonus"] = {
123103,
},
["Item - Paladin T14 Protection 2P Bonus"] = {
123104,
},
["Item - Paladin T14 Protection 4P Bonus"] = {
123107,
},
["Item - Paladin T14 Retribution 2P Bonus"] = {
123108,
},
["Item - Paladin T14 Retribution 4P Bonus"] = {
123110,
},
["Item - Priest T14 Healer 2P Bonus"] = {
123111,
},
["Item - Priest T14 Healer 4P Bonus"] = {
123113,
},
["Item - Priest T14 Shadow 2P Bonus"] = {
123114,
},
["Item - Priest T14 Shadow 4P Bonus"] = {
123115,
},
["Item - Rogue T14 2P Bonus"] = {
123116,
},
["Sha Corruption Cosmetic"] = {
123117,
},
["Neófito"] = {
123119,
},
["Borrifar"] = {
123121,
123249,
141355,
141415,
141426,
141492,
141493,
141494,
160932,
231856,
395878,
1220877,
1220881,
1258121,
1280427,
},
["Item - Rogue T14 4P Bonus"] = {
123122,
},
["Item - Shaman T14 Elemental 2P Bonus"] = {
123123,
},
["Item - Shaman T14 Elemental 4P Bonus"] = {
123124,
},
["Cosmetic Sha Corruption"] = {
123125,
},
["CK TEST STATE FX"] = {
123131,
},
["Item - Shaman T14 Enhancement 2P Bonus"] = {
123132,
},
["Item - Shaman T14 Enhancement 4P Bonus"] = {
123133,
},
["Item - Shaman T14 Restoration 2P Bonus"] = {
123134,
},
["Item - Shaman T14 Restoration 4P Bonus"] = {
123135,
},
["Item - Warlock T14 2P Bonus"] = {
123136,
},
["Roubando Cerveja"] = {
123137,
},
["Item - Warlock T14 4P Bonus"] = {
123141,
},
["Item - Warrior T14 DPS 2P Bonus"] = {
123142,
},
["Evocar Barril Roubado"] = {
123143,
},
["Item - Warrior T14 DPS 4P Bonus"] = {
123144,
},
["Cerva Medonha"] = {
123145,
},
["Item - Warrior T14 Protection 2P Bonus"] = {
123146,
},
["Item - Warrior T14 Protection 4P Bonus"] = {
123147,
},
["Criar Cerva Medonha"] = {
123148,
},
["Item - Monk T14 Windwalker 2P Bonus"] = {
123149,
},
["Item - Monk T14 Windwalker 4P Bonus"] = {
123150,
},
["Servir Cerva Medonha"] = {
123151,
},
["Item - Monk T14 Mistweaver 2P Bonus"] = {
123152,
},
["Item - Monk T14 Mistweaver 4P Bonus"] = {
123153,
},
["Fists of Fury Visual Target"] = {
123154,
},
["Analgésico"] = {
123155,
123211,
123688,
127703,
127704,
128202,
},
["Item - Monk T14 Brewmaster 2P Bonus"] = {
123157,
},
["Item - Monk T14 Brewmaster 4P Bonus"] = {
123159,
},
["Garça Carmesim de Montaria"] = {
123160,
},
["Cosmetic - Sit Chair Med (Lower/Upper Body - High/Low Priority) (Anim Kit)"] = {
123161,
},
["Crédito de Abate - Viúva Pataverde"] = {
123163,
},
["Espalhar Pó Espiritual"] = {
123164,
},
["Evocar Lya"] = {
123172,
123186,
},
["Passo do Ar"] = {
123173,
123175,
123180,
123459,
123460,
123462,
},
["Kill Credit - Pandriarch Windfur"] = {
123174,
},
["Kill Credit - Pandriarch Bramblestaff"] = {
123176,
},
["Kill Credit - Pandriarch Goldendraft"] = {
123178,
},
["Amedrontada"] = {
123181,
123263,
},
["Iaque de Kafa"] = {
123182,
},
["Proteção Contra Arremetida Ofensiva"] = {
123183,
},
["Campo de Dissonância"] = {
123184,
123255,
123596,
123627,
124856,
124945,
128353,
},
["Sun Breath Trigger"] = {
123185,
},
["Evocar Olon"] = {
123187,
},
["Evocar Vu"] = {
123188,
},
["Kill Credit 01"] = {
123190,
},
["Kill Credit 02"] = {
123191,
},
["Mestre Cervejeiro 03 Estágio 1 Completado"] = {
123195,
},
["Mestre Cervejeiro Bô Escoltado"] = {
123196,
123201,
},
["Lançar Barris Explosivos"] = {
123199,
},
["Preserved in Amber: Summon Bunny"] = {
123200,
},
["Transformar: Kil'ruk, o Aniquilador dos Ventos"] = {
123202,
},
["Summon Dominated Saurok"] = {
123203,
},
["Dominação de Shao-Tien"] = {
123205,
125156,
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
["Orlatisco"] = {
123212,
},
["Corvo Guilneano"] = {
123214,
},
["Mantid Barrel Active"] = {
123215,
},
["Hino de Batalha"] = {
123216,
123219,
123223,
298717,
},
["Mantid Barrel Inactive"] = {
123218,
},
["Feixe de Controle Mental de Iyyokuk"] = {
123220,
},
["Evocar Quílen de Jade para Saque"] = {
123224,
},
["Forquilha da Ruína"] = {
123226,
},
["Feixe de Estase Mantídeo"] = {
123228,
},
["Sha: que terror!: Controlador do Guardião de Anduin"] = {
123230,
},
["Cabine do Grômulo A"] = {
123236,
},
["Cabine do Grômulo B"] = {
123240,
},
["MAESTRIA da Chaleira de Cho"] = {
123246,
},
["Summon Dominated Saurok Boss"] = {
123247,
},
["Proteger"] = {
123250,
123493,
123494,
123505,
130589,
130590,
130592,
197134,
221521,
221524,
221528,
310841,
},
["Disputa"] = {
123251,
123253,
},
["Cancelar Sombras do Medo"] = {
123252,
},
["Evocar Papa Rikkitun"] = {
123256,
},
["Forked Blade Visual"] = {
123261,
},
["Evocar Lâmina Bifurcada"] = {
123264,
},
["Snow Mound State Visual"] = {
123269,
},
["Encantamento do Rikkitun"] = {
123270,
},
["Mogu Ritual Beam"] = {
123271,
},
["Golden Mogu Statue Opened Aura"] = {
123276,
},
["Quebrar Estátua Dourada"] = {
123277,
123283,
123284,
123285,
},
["Golden Mogu Statue Closed Aura"] = {
123281,
},
["Summon Chao for Ring Transition"] = {
123282,
},
["Summon Chao for Fight"] = {
123286,
},
["Golden Mogu Statue Destroyed Aura"] = {
123291,
},
["Cancel Chao Fight Aura"] = {
123294,
},
["Summon Saurok Attacker"] = {
123295,
},
["Summon Mogu Caster Attacker"] = {
123296,
},
["Summon Mogu Melee Attacker"] = {
123297,
},
["Forcecast Summon Saurok Attacker"] = {
123298,
},
["Forcecast Summon Mogu Melee Attacker"] = {
123299,
},
["Forcecast Summon Mogu Caster Attacker"] = {
123300,
},
["Queimar Estandarte de Shao-Tien"] = {
123301,
},
["Mascote Desenjaulado"] = {
123302,
},
["Podando"] = {
123303,
123304,
160328,
374519,
},
["Árvore Sendo Podada"] = {
123305,
},
["Summmon Vehicle"] = {
123306,
},
["Árvore Terminada"] = {
123307,
},
["See Shapeless Tree"] = {
123308,
},
["See Shaped Tree"] = {
123310,
},
["Stay A While Scene"] = {
123312,
},
["Player Farm - Criteria Debug - All Parched Green Cabbage"] = {
123313,
},
["Force Player to Summon Scene"] = {
123314,
},
["Evocar Caçadora"] = {
123315,
},
["Player Farm Quest Invisibility 27"] = {
123316,
},
["Céu Noturno"] = {
123318,
},
["Ping Cho: Start"] = {
123319,
},
["Ping Cho: Tree Start"] = {
123320,
},
["Ping Cho: Tree Finish"] = {
123321,
},
["Ping Cho: Paint Start"] = {
123322,
},
["Ping Cho: Paint Finish Anduin"] = {
123323,
},
["Ping Cho: Paint Finish Sexy"] = {
123324,
},
["Ping Cho: Paint Finish Abstract"] = {
123325,
},
["Ping Cho: Paint Finish Heroic"] = {
123326,
},
["Ping Cho: Bird Start"] = {
123327,
},
["Ping Cho: Bird Finish"] = {
123328,
},
["Ping Cho: UNUSED"] = {
123329,
},
["Summon Personal Cho"] = {
123331,
132354,
},
["Player Farm - Summon Parched Juicycrunch Carrot"] = {
123335,
},
["Player Farm - Summon Infested Juicycrunch Carrot"] = {
123336,
},
["Ambush Quest Credit"] = {
123337,
},
["Player Farm - Summon Wiggling Juicycrunch Carrot"] = {
123338,
},
["Player Farm - Summon Alluring Juicycrunch Carrot"] = {
123339,
},
["Player Farm - Summon Smothered Juicycrunch Carrot"] = {
123340,
},
["Player Farm - Summon Wild Juicycrunch Carrot"] = {
123341,
},
["Summon Lao-Chin for Ring Transition"] = {
123342,
},
["Pintando"] = {
123343,
123346,
123925,
123926,
123927,
431586,
431616,
444022,
445631,
445779,
1272819,
},
["Runty Visual: Carrot"] = {
123345,
},
["Player Farm - Summon Runty Juicycrunch Carrot"] = {
123347,
},
["Picture Being Painted 01"] = {
123348,
},
["Player Farm - Summon Tangled Juicycrunch Carrot"] = {
123349,
},
["Player Farm - Summon Growing Juicycrunch Carrot"] = {
123350,
},
["Summon Lao-Chin for Fight"] = {
123351,
},
["Picture Being Painted 02"] = {
123352,
},
["Colher Cenoura Mordelícia"] = {
123353,
},
["Player Farm - Summon Ripe Juicycrunch Carrot"] = {
123354,
},
["Colher Repolho Verde Parrudo"] = {
123355,
},
["Colher Cenoura Mordelícia Parruda"] = {
123356,
},
["Player Farm - Summon Plump Juicycrunch Carrot"] = {
123357,
},
["Player Farm - Summon Bursting Green Cabbage"] = {
123358,
},
["Cancel Aura"] = {
123359,
150192,
150205,
155019,
155020,
155945,
180742,
181034,
181108,
184081,
188015,
198610,
200453,
200785,
201235,
201987,
202002,
203992,
205705,
208208,
210806,
213384,
215022,
215839,
217871,
218616,
219421,
220010,
221727,
221861,
226784,
230956,
231639,
232206,
232814,
233108,
233345,
233852,
233964,
235057,
237629,
243156,
244118,
247286,
247404,
248215,
250971,
253858,
254217,
254518,
254740,
254957,
255520,
255959,
255964,
256023,
256169,
259345,
260484,
260558,
266503,
269923,
272579,
272922,
273311,
275035,
275474,
280397,
280399,
280558,
280603,
281453,
285941,
293061,
296353,
298547,
299798,
300040,
307942,
309487,
309489,
314097,
318283,
319907,
320043,
327680,
329901,
330337,
330993,
332844,
334055,
337950,
338188,
340487,
344212,
344364,
344365,
344515,
344623,
345051,
345587,
345746,
348942,
352333,
352910,
353042,
354110,
355163,
355800,
373841,
373844,
382300,
},
["Player Farm - Summon Bursting Juicycrunch Carrot"] = {
123360,
},
["Plantar Cenoura Mordelícia"] = {
123361,
},
["Lançar Sementes de Cenoura Mordelícia"] = {
123362,
},
["Activate General Lien Aura"] = {
123363,
},
["Remove General's Aura"] = {
123365,
},
["Runty Visual: Scallions"] = {
123370,
},
["Pintura Terminada"] = {
123371,
123922,
123923,
123924,
},
["Player Farm - Summon Alluring Scallions"] = {
123372,
},
["See Painting - Anduin"] = {
123373,
},
["Ver Arte de Cho"] = {
123374,
},
["Colher Cebolinhas"] = {
123375,
},
["Player Farm - Summon Bursting Scallions"] = {
123376,
},
["Player Farm - Summon Growing Scallions"] = {
123377,
},
["Player Farm - Summon Infested Scallions"] = {
123378,
},
["Player Farm - Summon Parched Scallions"] = {
123379,
},
["Colher Cebolinhas Parrudas"] = {
123380,
},
["Player Farm - Summon Plump Scallions"] = {
123381,
},
["Player Farm - Summon Ripe Scallions"] = {
123382,
},
["Player Farm - Summon Runty Scallions"] = {
123383,
},
["Player Farm - Summon Smothered Scallions"] = {
123384,
},
["Player Farm - Summon Tangled Scallions"] = {
123385,
},
["Player Farm - Summon Wiggling Scallions"] = {
123386,
},
["Player Farm - Summon Wild Scallions"] = {
123387,
},
["Plantar Cebolinhas"] = {
123388,
},
["Lançar Sementes de Cebolinha"] = {
123389,
},
["Quest - Townlong Steppes - Bravo Summon Lao-Chin"] = {
123396,
},
["Quest - Townlong Steppes - Bravo Summon Chao the Voice"] = {
123397,
},
["Quest - Townlong Steppes - Bravo Summon Protector Yi"] = {
123398,
},
["Flor de Fogo Giratória"] = {
123407,
202077,
},
["Armadura Desmantelada"] = {
123417,
},
["Launch Capper Quest"] = {
123418,
128958,
},
["Desmantelar Armadura"] = {
123419,
},
["Golpes Vitais"] = {
123421,
},
["Sangramento Arterial"] = {
123422,
440995,
},
["Ride Vehicle (Front Right Leg)"] = {
123430,
},
["Ride Vehicle (Front Left Leg)"] = {
123431,
},
["Ride Vehicle (Back Left Leg)"] = {
123432,
},
["Ride Vehicle (Back Right Leg)"] = {
123433,
},
["Perfurar Garganta"] = {
123434,
},
["Talho Embaçante"] = {
123437,
},
["Afaste-se!"] = {
123441,
123461,
123467,
},
["Runty Visual: Mogu Pumpkin"] = {
123442,
},
["Re-Animate Visual"] = {
123443,
},
["Player Farm - Summon Alluring Mogu Pumpkin"] = {
123444,
},
["Colher Abóbora Mogu"] = {
123445,
},
["Player Farm - Summon Bursting Mogu Pumpkin"] = {
123446,
},
["Re-Animate Channel Visual 1"] = {
123447,
},
["Player Farm - Summon Growing Mogu Pumpkin"] = {
123448,
},
["Player Farm - Summon Infested Mogu Pumpkin"] = {
123449,
},
["Player Farm - Summon Parched Mogu Pumpkin"] = {
123450,
},
["Colher Abóbora Mogu Parruda"] = {
123451,
},
["Player Farm - Summon Plump Mogu Pumpkin"] = {
123452,
},
["Player Farm - Summon Ripe Mogu Pumpkin"] = {
123453,
},
["Player Farm - Summon Runty Mogu Pumpkin"] = {
123454,
},
["Player Farm - Summon Smothered Mogu Pumpkin"] = {
123455,
},
["Test"] = {
123456,
142210,
149025,
155568,
163570,
182000,
185404,
186282,
186284,
187976,
194066,
199479,
199480,
199482,
200030,
202362,
210215,
220836,
222594,
226756,
227504,
235657,
235830,
236758,
241920,
243439,
249913,
250927,
255919,
258652,
263427,
264927,
269299,
275510,
276648,
288816,
293513,
295015,
295219,
300587,
307209,
307415,
309861,
311287,
321184,
324310,
361906,
361907,
361908,
416075,
416106,
427825,
469729,
1213284,
1225971,
1226643,
1233431,
1241798,
1256372,
1260213,
1290539,
1305954,
},
["Player Farm - Summon Wiggling Mogu Pumpkin"] = {
123457,
},
["Player Farm - Summon Wild Mogu Pumpkin"] = {
123458,
},
["Evocar Cho"] = {
123464,
123630,
460936,
465799,
466137,
469064,
473781,
474134,
1215620,
},
["Romper Âmbar"] = {
123469,
123786,
124106,
127900,
},
["Intensificar"] = {
123470,
123471,
132254,
},
["Ataque Opressivo"] = {
123474,
252331,
},
["Use Standing"] = {
123475,
},
["Player Farm - Summon Tangled Mogu Pumpkin"] = {
123478,
},
["Evocar Korven, o Escolado"] = {
123479,
123677,
},
["Colheita de Espíritos"] = {
123480,
123559,
},
["Evocar Lâminas Mantídeas"] = {
123482,
},
["Mantid Blades Visual"] = {
123484,
},
["Plantar Abóbora Mogu"] = {
123485,
},
["Lançar Sementes de Abóbora Mogu"] = {
123486,
},
["Batida de Mandíbula"] = {
123490,
315947,
},
["Armadura de Ciclone"] = {
123491,
},
["Recompor Perna"] = {
123495,
123796,
},
["Protegida por Raios"] = {
123496,
},
["Ventos de Tormenta"] = {
123497,
},
["Âmbar Vivo"] = {
123498,
123501,
291556,
},
["Devoção Imorredoura"] = {
123502,
1291727,
},
["Resíduo de Âmbar"] = {
123503,
123674,
},
["Descarga Sônica"] = {
123504,
123506,
123591,
123592,
123593,
123594,
},
["Gu Cloudstrike Teleport Cosmetic"] = {
123507,
},
["Summon Dominated Pandaren"] = {
123511,
125149,
},
["Runty Visual: Red Blossom Leek"] = {
123512,
},
["Player Farm - Summon Alluring Red Blossom Leek"] = {
123513,
},
["Trigger Controlled Pandaren Freedom"] = {
123515,
},
["Colher da Árvore de Flor de Inverno"] = {
123516,
},
["Player Farm - Summon Bursting Red Blossom Leek"] = {
123517,
},
["Player Farm - Summon Growing Red Blossom Leek"] = {
123518,
},
["Controlled Pandaren Freedom Credit"] = {
123519,
},
["Player Farm - Summon Infested Red Blossom Leek"] = {
123520,
},
["Player Farm - Summon Parched Red Blossom Leek"] = {
123521,
},
["Colher Alho-poró de Florada Vermelha Parrudo"] = {
123522,
},
["Player Farm - Summon Plump Red Blossom Leek"] = {
123523,
},
["Colher Alho-poró de Florada Vermelha"] = {
123524,
},
["Player Farm - Summon Ripe Red Blossom Leek"] = {
123525,
},
["Player Farm - Summon Runty Red Blossom Leek"] = {
123526,
},
["Player Farm - Summon Smothered Red Blossom Leek"] = {
123527,
},
["Player Farm - Summon Tangled Red Blossom Leek"] = {
123528,
},
["Player Farm - Summon Wiggling Red Blossom Leek"] = {
123529,
},
["Harmonizar com Kypari Vos"] = {
123531,
},
["Player Farm - Summon Wild Red Blossom Leek"] = {
123532,
},
["Plantar Alho-poró de Florada Vermelha"] = {
123535,
},
["Lançar Sementes de Alho-poró de Florada Vermelha"] = {
123537,
},
["Alimentar a Fera"] = {
123539,
338565,
338568,
338647,
338669,
342218,
342233,
342234,
342235,
342238,
342274,
},
["Runty Visual: Pink Turnip"] = {
123541,
},
["Decifrando"] = {
123542,
123545,
123602,
364892,
366214,
366215,
373854,
380552,
380553,
380554,
380555,
380556,
380558,
380559,
380560,
380561,
380562,
380563,
380564,
380565,
380566,
380567,
380568,
380569,
380570,
380571,
380572,
380573,
380574,
380575,
380576,
380577,
380578,
380579,
380580,
380581,
380582,
380583,
380584,
380585,
380586,
380587,
380588,
380589,
380590,
380591,
380592,
380593,
380594,
380595,
380596,
380597,
380598,
380599,
380600,
380601,
380602,
380603,
380604,
380605,
380606,
380607,
380608,
380609,
380610,
380611,
380612,
380613,
380614,
380615,
380683,
380684,
380686,
380687,
380688,
380689,
380690,
380691,
380692,
380693,
380694,
380695,
380696,
380697,
380698,
380699,
380700,
380701,
380702,
380703,
380704,
380705,
380706,
380707,
380708,
380709,
380710,
380711,
380712,
380713,
380714,
380715,
380716,
380718,
380719,
380720,
380721,
380722,
380723,
380724,
380725,
380726,
380727,
380728,
380729,
380731,
380732,
380733,
380734,
380735,
380736,
380737,
380738,
380739,
380740,
380741,
380742,
380743,
380744,
380745,
380746,
380747,
380748,
380749,
380750,
380752,
380943,
380944,
380945,
380946,
380947,
380948,
380949,
380950,
380951,
380952,
380953,
380954,
380955,
380956,
380957,
380958,
380959,
380960,
380961,
380962,
380963,
380964,
380965,
380966,
380967,
380968,
380969,
380970,
380971,
380972,
380973,
380974,
380975,
380976,
380977,
380978,
380979,
380980,
380981,
380982,
380983,
380984,
380985,
380986,
380987,
380988,
380989,
380990,
380991,
380992,
380993,
380994,
380995,
380996,
380997,
380998,
380999,
381000,
381001,
381002,
381003,
381004,
381005,
381176,
381177,
381178,
381179,
381180,
381181,
381182,
381183,
381184,
381185,
381186,
381187,
381188,
381189,
381190,
381191,
381192,
381193,
381194,
381195,
381196,
381197,
381198,
381199,
381200,
381201,
381202,
381203,
381204,
381205,
381206,
381207,
381208,
381209,
381210,
381211,
381212,
381213,
381214,
381215,
381216,
381217,
381218,
381219,
381220,
381221,
381222,
381223,
381224,
381225,
381226,
381227,
381228,
381229,
381233,
381234,
381235,
385631,
394780,
394789,
398365,
398368,
398369,
398371,
398372,
398374,
398375,
399865,
399866,
399867,
399868,
399869,
399870,
399871,
399872,
399873,
399874,
399875,
399876,
399877,
399878,
399879,
399880,
399881,
399882,
399883,
399884,
399885,
399886,
399887,
399888,
399889,
399890,
399891,
399892,
399893,
399894,
399895,
399896,
399897,
399898,
399899,
399900,
399901,
399902,
399903,
399904,
399905,
399906,
399907,
399908,
399909,
399910,
399911,
399912,
399913,
399914,
399915,
399916,
399917,
399918,
399919,
399920,
399921,
399922,
399924,
399925,
399926,
399927,
399928,
399929,
399930,
399931,
399932,
409482,
410722,
410775,
417096,
417097,
417098,
417099,
417100,
417101,
417102,
417103,
417104,
417105,
417106,
417107,
417108,
417110,
417111,
417112,
417113,
417114,
417115,
417116,
417117,
417118,
417119,
417461,
417877,
417879,
417880,
417882,
417883,
418518,
419941,
420460,
420708,
421623,
421628,
424532,
425647,
425815,
425817,
425835,
425844,
425845,
425862,
425863,
425865,
425866,
425868,
425869,
425870,
426085,
426087,
431005,
434849,
439420,
451741,
},
["QA Test -100% Focus Regen"] = {
123543,
},
["Monolith 02 Master"] = {
123544,
},
["Monolith 02 Kill Credit"] = {
123546,
},
["Spirit Spiral Visual"] = {
123547,
},
["Colher Nabo Rosa"] = {
123548,
},
["Colher Nabo Rosa Parrudo"] = {
123549,
},
["Player Farm - Summon Alluring Pink Turnip"] = {
123550,
},
["Player Farm - Summon Bursting Pink Turnip"] = {
123551,
},
["Player Farm - Summon Growing Pink Turnip"] = {
123552,
},
["Player Farm - Summon Infested Pink Turnip"] = {
123553,
},
["Player Farm - Summon Parched Pink Turnip"] = {
123554,
},
["Player Farm - Summon Plump Pink Turnip"] = {
123555,
},
["Player Farm - Summon Ripe Pink Turnip"] = {
123556,
},
["Player Farm - Summon Runty Pink Turnip"] = {
123557,
},
["Player Farm - Summon Smothered Pink Turnip"] = {
123558,
},
["Player Farm - Summon Tangled Pink Turnip"] = {
123560,
},
["Player Farm - Summon Wiggling Pink Turnip"] = {
123561,
},
["Player Farm - Summon Wild Pink Turnip"] = {
123562,
},
["Floating Vortex Effect"] = {
123563,
},
["Mutação do Âmbar"] = {
123564,
128035,
128043,
},
["Plantar Nabo Rosa"] = {
123565,
},
["Lançar Sementes de Nabo Rosa"] = {
123566,
},
["Lançar Sementes de Nabo Branco"] = {
123567,
},
["Plantar Nabo Branco"] = {
123568,
},
["Runty Visual: White Turnip"] = {
123569,
},
["Colher Nabo Branco"] = {
123570,
},
["Colher Nabo Branco Parrudo"] = {
123571,
},
["Player Farm - Summon Alluring White Turnip"] = {
123572,
},
["Player Farm - Summon Bursting White Turnip"] = {
123573,
},
["Player Farm - Summon Growing White Turnip"] = {
123574,
},
["Player Farm - Summon Infested White Turnip"] = {
123575,
},
["Player Farm - Summon Parched White Turnip"] = {
123576,
},
["Player Farm - Summon Plump White Turnip"] = {
123577,
},
["Player Farm - Summon Ripe White Turnip"] = {
123578,
},
["Player Farm - Summon Runty White Turnip"] = {
123579,
},
["Player Farm - Summon Smothered White Turnip"] = {
123580,
},
["Player Farm - Summon Tangled White Turnip"] = {
123581,
},
["Player Farm - Summon Wiggling White Turnip"] = {
123582,
},
["Player Farm - Summon Wild White Turnip"] = {
123583,
},
["Summon Blue Puzzle Rune"] = {
123587,
},
["Monolith 01 Master"] = {
123589,
},
["Monolith 03 Master"] = {
123590,
},
["Summon Red Puzzle Rune"] = {
123595,
},
["Tempestade Liberada"] = {
123597,
123598,
123599,
123600,
123616,
123639,
123640,
123643,
123644,
123645,
123805,
123814,
123815,
123820,
124023,
124024,
124025,
124033,
124305,
124324,
124783,
124785,
130908,
1252373,
1252413,
1262713,
1262761,
1262830,
},
["Evocar Pipa do Fung (Vermelho)"] = {
123601,
},
["Saurok Jump"] = {
123603,
},
["Monolith 02 Stun"] = {
123606,
},
["Voltar para Meia Colina"] = {
123608,
147511,
},
["Reformar"] = {
123609,
143469,
361282,
361442,
448718,
462126,
},
["Evocar Pipa do Fung (Azul)"] = {
123611,
},
["Cancel Blue Rune Stack"] = {
123612,
},
["Trava Rúnica"] = {
123613,
349813,
435211,
435255,
},
["Evocar Pipa do Fung (Amarelo)"] = {
123614,
},
["Cosmetic - Earth Channel Unburrying (Omni w/World effects)"] = {
123615,
287100,
},
["Evocar Pipa do Fung (Verde)"] = {
123617,
},
["Momentos Finais"] = {
123619,
},
["Reflexo Turvo"] = {
123620,
},
["Impulso Zeloso"] = {
123622,
123626,
123638,
},
["Ping Cho - Monolith 02"] = {
123623,
},
["Impacto Nublado"] = {
123625,
},
["Purifying Brew Cosmetic"] = {
123631,
},
["Super Purifying Brew Cosmetic"] = {
123634,
},
["Superchute Blecaute"] = {
123635,
},
["Shuffle Cosmetic"] = {
123636,
},
["Super Guard Cosmetic"] = {
123637,
},
["Desaparecer com Korven"] = {
123641,
},
["Elusive Brew Cosmetic"] = {
123642,
},
["Dampen Harm Cosmetic"] = {
123653,
},
["Golpe Traumático"] = {
123655,
150807,
151092,
},
["Dizzying Haze Cosmetic"] = {
123656,
},
["Breath of Fire Cosmetic"] = {
123657,
},
["Ox Statue Shield Cosmetic"] = {
123658,
},
["Keg Smash Cosmetic"] = {
123662,
},
["Summon Thunder Cleft Conversation Bunny 1"] = {
123666,
},
["Summon Thunder Cleft Conversation Bunny 2"] = {
123672,
},
["Detectar Invisibilidade 11"] = {
123675,
},
["Detectar Invisibilidade 29"] = {
123678,
},
["Criar Item Artefato Mogu Antigo"] = {
123681,
},
["Open Anim, Freeze on Final Frame"] = {
123683,
},
["Demon Creator Update Auras and Phases"] = {
123684,
},
["Cajado da Família"] = {
123691,
},
["Sugar Peste"] = {
123693,
123694,
},
["Disparar Carroça de Guerra"] = {
123700,
},
["Limpar Piche Cáustico"] = {
123701,
},
["Pulso Sônico"] = {
123703,
123704,
124673,
143226,
143227,
143228,
143229,
143230,
143231,
143232,
143233,
143234,
143236,
143237,
143238,
143240,
220150,
220152,
220154,
220155,
220157,
293986,
300628,
},
["Névoa Assustadora"] = {
123705,
123712,
123797,
},
["Olhos da Imperatriz"] = {
123707,
},
["Dessaturar"] = {
123708,
124663,
125650,
129290,
129291,
129292,
164429,
326120,
},
["Fôlego de Mazu"] = {
123709,
123710,
},
["Servo da Imperatriz"] = {
123713,
123723,
},
["A Luz do Dia"] = {
123716,
123717,
123816,
131988,
},
["Summon Sonic Rings - Three Spokes"] = {
123719,
},
["Evocar Lodo Bombulante"] = {
123724,
},
["Script Cast Family Tree Spell"] = {
123732,
},
["Summon Whispercloud's Balloon -> Vehicle"] = {
123734,
},
["Guinchado Medonho"] = {
123735,
248831,
466063,
},
["Ondas de Guinchado Medonho"] = {
123743,
},
["Tocar Gongo do Templo do Tigre"] = {
123744,
},
["See Orcs"] = {
123749,
},
["See Undead"] = {
123751,
},
["See Tauren"] = {
123752,
},
["See Troll"] = {
123753,
},
["See Blood Elf"] = {
123754,
},
["See Goblin"] = {
123755,
},
["See Pandaren"] = {
123756,
},
["Summon Whispercloud's Balloon -> Vehicle (Short Ride Down)"] = {
123758,
},
["Script See Invis - Race Specific"] = {
123759,
},
["+1 Chá de Mana"] = {
123760,
},
["Summon Whispercloud's Balloon -> Vehicle (Short Ride Up)"] = {
123769,
},
["Plantar Semente Dourada"] = {
123771,
},
["Plantar Sementes da Harmonia"] = {
123772,
},
["Plantar Semente de Raiz-de-cobra"] = {
123773,
},
["Plantar Semente Enigma"] = {
123774,
},
["Plantar Semente de Bulbo do Mago"] = {
123775,
},
["Plantar Semente de Soja"] = {
123776,
},
["Plantar Semente Sinistra"] = {
123777,
},
["Nabo Terrível"] = {
123778,
},
["Glifo da Trilha Ardente"] = {
123779,
123781,
},
["Trilha Ardente"] = {
123780,
197521,
231911,
231912,
376754,
376756,
388728,
388759,
},
["Plantar Árvore de Flor de Outono"] = {
123782,
},
["Barris num Barco"] = {
123783,
},
["Grilo Vermelho"] = {
123784,
},
["Quebrar âmbar: Evocar Amber"] = {
123785,
124105,
},
["Grito de Terror"] = {
123788,
123792,
282690,
},
["Entrar na Arena"] = {
123789,
165271,
326132,
1303061,
},
["Canção da Imperatriz"] = {
123790,
123791,
123793,
127551,
130133,
132236,
218263,
314304,
314305,
314306,
},
["Trigger Lightning Trap"] = {
123800,
},
["O Andarilho da Fonte"] = {
123806,
125019,
},
["Feromônios do Zelo"] = {
123811,
123812,
123833,
124018,
},
["Energia do Sha"] = {
123819,
125296,
125464,
145809,
145810,
437544,
},
["Statue Frozen Kneel"] = {
123821,
},
["Statue Frozen Ready2H"] = {
123822,
},
["Statue Frozen Ready2HL"] = {
123823,
},
["Statue Frozen ReadyBow"] = {
123824,
},
["Statue Frozen Sheath"] = {
123825,
},
["Statue Frozen Special 2H, Ver 1"] = {
123826,
},
["Statue Frozen Special 2H, Ver 2"] = {
123827,
},
["FX Test - Missile - Target"] = {
123828,
},
["Cópia de Ameaça Danificada"] = {
123834,
123835,
},
["Fala de Morte do Vizir Estado"] = {
123837,
},
["Infusor de Filhotes"] = {
123838,
},
["Coração do Medo"] = {
123840,
123845,
123846,
125638,
125639,
130680,
},
["Fala de Morte do Vizir 1"] = {
123841,
},
["Filhote Distorcido"] = {
123842,
},
["Fala de Morte do Vizir 2"] = {
123843,
},
["Fala de Morte do Vizir 3"] = {
123844,
},
["Investida Sanguinária"] = {
123849,
123985,
123988,
344922,
344950,
344951,
446533,
446535,
446537,
1302645,
1302649,
1302658,
},
["Evocar Come-carne Escama Salgada"] = {
123850,
},
["Investida Esmagadora"] = {
123851,
159015,
159025,
159027,
160244,
160245,
160246,
163236,
175920,
175924,
183605,
183606,
183618,
183619,
183620,
183628,
186369,
203777,
203778,
203780,
262493,
262500,
262506,
299212,
302221,
302223,
302232,
302236,
436271,
447128,
447130,
447148,
447172,
447177,
465006,
465011,
},
["Escornada"] = {
123852,
124015,
136445,
136761,
255004,
255113,
},
["Immolate Visual Silent"] = {
123853,
},
["Cosmetic - On Fire - Silent"] = {
123855,
},
["Cosmetic - Flame Patch - Small"] = {
123859,
},
["Smoke From Fire Fast - Small"] = {
123860,
},
["Catando Marisco"] = {
123864,
},
["Salto de Filhote"] = {
123872,
},
["Queimar Casulos de Aranhas Teiacinza"] = {
123873,
123878,
123879,
123881,
},
["Coletar Pó Mágico Materializado"] = {
123880,
},
["Escorpião de Âmbar"] = {
123886,
},
["Goat Twitch Trigger"] = {
123887,
},
["Aura de Verificação da Névoa Rejuvenescedora de Bô"] = {
123888,
},
["Ping a Aura de Verificação da Névoa Rejuvenescedora de Bô"] = {
123889,
},
["Plantar Árvore de Flor da Primavera"] = {
123890,
},
["Plantar Árvore de Flor de Inverno"] = {
123891,
},
["Plantar Broto de Flor de Outono"] = {
123892,
},
["Plantar Semente de Flor da Primavera"] = {
123893,
},
["Plantar Broto de Flor de Inverno"] = {
123894,
},
["Plantar Semente de Kyparita"] = {
123895,
},
["Summon Shomi (Balloon Ride)"] = {
123896,
},
["Summon Shomi (Force Cast)"] = {
123897,
},
["Trigger Shomi Ruins Response"] = {
123899,
},
["Evocar Xuen, o Tigre Branco"] = {
123904,
331643,
358518,
},
["Sprite Sit"] = {
123906,
},
["Statue Frozen SitGround"] = {
123907,
},
["Cobra na Cara"] = {
123909,
},
["Atualizador de Conquistas"] = {
123910,
123912,
},
["Armadilha de Cobra Come-cara"] = {
123913,
},
["Raiva do Arvoroso"] = {
123914,
},
["Sentindo-se Relaxado"] = {
123915,
},
["Semente da Dúvida"] = {
123916,
123944,
126149,
322892,
324001,
335907,
},
["Armadilha de Fumaça Lenta"] = {
123917,
},
["See Painting - Sexy"] = {
123919,
},
["See Painting - Abstract"] = {
123920,
},
["See Painting - Hero"] = {
123921,
},
["Girar Pedra"] = {
123928,
123929,
},
["Summon Cho"] = {
123932,
},
["Mau Temperamento"] = {
123933,
},
["Barrel Explosion Periodic Trigger"] = {
123935,
},
["Devolver Banana"] = {
123942,
},
["Blasting Barrel (Kick Me Visual)"] = {
123943,
},
["Alimentando"] = {
123945,
204449,
255363,
279777,
280093,
302648,
311190,
312451,
312461,
317008,
1271289,
1276291,
1281689,
},
["Pássaros Terminados"] = {
123946,
},
["Dessaturar 100%"] = {
123948,
},
["Jogar Sementes para os Pássaros"] = {
123949,
},
["Encolher Globo d'Água"] = {
123950,
},
["Evocar Globo d'Água"] = {
123953,
},
["Medo Eterno de Si Mesmo"] = {
123954,
},
["Linha de Chamas"] = {
123959,
123960,
},
["Cosmetic - Kneel and Use"] = {
123964,
230497,
281448,
},
["Trilha de Fogo"] = {
123968,
123969,
123970,
123971,
123972,
123973,
123975,
123977,
157364,
157420,
167270,
170778,
170779,
170780,
176343,
176344,
176347,
181772,
},
["Abretrilhas"] = {
123976,
},
["Mod Scale 95-120%"] = {
123978,
127595,
127596,
},
["Perdição"] = {
123981,
199158,
1248726,
1328164,
1328184,
1328197,
1328199,
1328202,
1328204,
1328250,
},
["Hozen Faction Set"] = {
123984,
124141,
},
["Estouro de Chi"] = {
123986,
125817,
130654,
148135,
148729,
207533,
260535,
261682,
353938,
460485,
460490,
461404,
},
["AI Cast Hozen Faction"] = {
123989,
},
["Garalon Cosmetic Intro"] = {
123991,
},
["Serpente das Nuvens Lazúli"] = {
123992,
},
["Serpente das Nuvens Dourada"] = {
123993,
},
["Raio Tigre Crepitante"] = {
123996,
125930,
125932,
},
["Crackling Tiger Lightning Driver"] = {
123999,
},
["Peixinho Dourado"] = {
124000,
},
["Matador de Hozen"] = {
124001,
124013,
},
["Desvairado"] = {
124004,
1243765,
1243948,
1262743,
1262744,
1287366,
},
["Pezada Maciça"] = {
124005,
},
["Test - Holy Avenger Cosmetic"] = {
124006,
},
["Salto do Tigre"] = {
124007,
163162,
},
["Ping Mogu Statue Mount Bunny"] = {
124008,
},
["Mogu Statue Falling Dust Explosion"] = {
124016,
136700,
},
["Fúria do Sangue"] = {
124019,
134959,
134963,
134974,
135548,
142879,
142890,
151548,
172623,
175743,
193001,
214458,
253254,
257797,
259275,
259284,
371727,
},
["Mogu Statue Falling Start"] = {
124020,
136699,
},
["Mogu Statue Dummy Ping"] = {
124021,
},
["Storm Unleashed Ride Me"] = {
124026,
124027,
124258,
},
["Seta Flamejante"] = {
124028,
124030,
124139,
124140,
124793,
150997,
150999,
151000,
},
["Sopa de Torniquete"] = {
124029,
},
["Croquete de Krasarang"] = {
124032,
},
["+8 Pesca"] = {
124034,
},
["Visual de Rafting, Barril de Pesca"] = {
124035,
},
["Canoa dos Pescadores"] = {
124036,
},
["Quest - Kun-Lai - Move Player Back to Start Point (halfway)"] = {
124037,
},
["Agitar Poça"] = {
124039,
},
["Create Fire Trap Area Trigger"] = {
124042,
},
["Create Lightning Trap Area Trigger"] = {
124043,
},
["Create Cloud Trap Area Trigger"] = {
124045,
},
["Create Arrow Trap Area Trigger"] = {
124046,
},
["Chá de Ginseng"] = {
124052,
},
["Infusão da Bruxa de Jade"] = {
124053,
},
["Café da Manhã do Cervejeiro Louco"] = {
124054,
},
["Pheromone Cant Be Hit Aura"] = {
124056,
},
["Quest - Start Post-Barrel Yaungol Boss Scene"] = {
124057,
},
["Quest - Start Scene Event on Objective Completion"] = {
124059,
},
["Quest - End Post-Barrel Boss Cutscene"] = {
124063,
},
["Cosmetic - Reading Pandaren Book"] = {
124064,
},
["Catapult Channel"] = {
124067,
},
["Defensor Impávido"] = {
124071,
395182,
},
["Update Zone Auras and Phase Shift on Tap List"] = {
124074,
},
["DEBUG - Evaluate Condition"] = {
124076,
125338,
},
["Cosmetic - Camera State Visual"] = {
124078,
},
["Dawn's Blossom Conversation Starter 1"] = {
124079,
},
["Pulso Zen"] = {
124081,
198487,
388609,
388668,
405426,
405430,
405441,
446326,
446334,
},
["Dawn's Blossom Conversation Starter 2"] = {
124082,
},
["Catapult Precast"] = {
124083,
},
["Evocar Zéfiro"] = {
124085,
189018,
189476,
190248,
},
["Summon Curious Cub 1"] = {
124088,
},
["Kit de Armadura do Sha"] = {
124091,
124628,
},
["Resina Grudenta"] = {
124092,
124095,
124097,
124310,
124695,
124706,
124748,
127875,
129150,
130136,
},
["Cosmetic - Pandaren Drink PA Gourd"] = {
124093,
},
["Filhotes Interesseiros"] = {
124094,
},
["Quest - Summon Ban's Balloon"] = {
124096,
},
["Projeto Teste"] = {
124102,
},
["Zandalari Behemoth Kill Credit"] = {
124103,
},
["Ping Nazgrim"] = {
124109,
131591,
132358,
132405,
132619,
},
["Ping Nazgrim 02"] = {
124110,
},
["Quest - Kun-Lai Summit - Cancel Baloon Ride"] = {
124111,
},
["See Quest Invisibility 16"] = {
124113,
},
["Lorewalker Cho Tracking Quest Flagged"] = {
124114,
},
["Armadura de Perna Fortalecida"] = {
124116,
124125,
},
["Sha: que terror!: Desaparecer Guardião de Anduin"] = {
124117,
},
["Armadura de Perna Tocada pelo Sha"] = {
124118,
124124,
},
["Armadura de Perna Brutal"] = {
124119,
124126,
},
["Show Blacksmith Weapon"] = {
124120,
},
["Exaustão do Orbe"] = {
124121,
},
["Quest - Kun-Lai Summit - Despawn Balloon"] = {
124122,
},
["Quest - Teleport Player to Vehicle Dest"] = {
124123,
},
["Summon Curious Cub 2"] = {
124130,
},
["Summon Curious Cub 3"] = {
124131,
},
["Summon Curious Cub 4"] = {
124132,
},
["Summon Curious Cub 5"] = {
124133,
},
["Estado da Mochila"] = {
124143,
},
["Test Summon Current Area"] = {
124144,
},
["Emote Shout (No Sheathe)"] = {
124145,
},
["Cosmetic - Snowshoe on Foot"] = {
124148,
},
["Receita de Culinária"] = {
124149,
},
["Verminguinho Feral"] = {
124152,
130800,
},
["Trombada na Cara"] = {
124156,
},
["Summon Tenwu"] = {
124157,
},
["Mortalha do Ladino"] = {
124165,
},
["Mortalha do Assassino"] = {
124166,
},
["Camuflagem Wu Kao"] = {
124167,
},
["Exhausted Villagers Action Trigger"] = {
124168,
},
["Escolher Tenwu"] = {
124169,
},
["Escolher Taoshi"] = {
124170,
},
["Escolher Nurong"] = {
124171,
},
["Vontade da Imperatriz"] = {
124172,
124173,
},
["Queimar Tenda Shao-Tien"] = {
124174,
},
["Spearthrower Cosmetic"] = {
124177,
},
["Destrancando Jaula de Shao-Tien"] = {
124178,
},
["Trigger Shomi Ruins Response 01"] = {
124179,
},
["+4 Esfolamento"] = {
124181,
},
["Ímpeto Furioso"] = {
124182,
124183,
124186,
124187,
124192,
368406,
368408,
},
["Summon Golden Lotus Captive, 2HL"] = {
124189,
},
["Evocar Suprimentos"] = {
124191,
279143,
},
["Summon Golden Lotus Captive, Sword/Shield"] = {
124193,
},
["Summon Golden Lotus Captive, Healer"] = {
124194,
},
["Summon Golden Lotus Captive, Archer"] = {
124195,
},
["Despawn Spawned Captive"] = {
124203,
},
["Chapéu de Monge Macaco"] = {
124204,
},
["Retornar à Klaxxi'vess"] = {
124206,
128698,
},
["Cosmetic - Rope (Base -> LeftHand, Demon Creator)"] = {
124209,
},
["Bolo de Arroz Socado"] = {
124223,
},
["Coalhada de Queijo de Iaque"] = {
124224,
},
["Carne Seca de Peixe Tostada"] = {
124225,
},
["Pêssegos Secos"] = {
124226,
},
["Palitos de Cogumelos Secos"] = {
124227,
},
["Casulo de Bicho-da-seda Fervido"] = {
124228,
},
["Bolinho de Feijão Vermelho"] = {
124229,
},
["Iogurte Azedo"] = {
124230,
},
["Curry Verde de Peixe"] = {
124231,
},
["Torta de Pêssego"] = {
124232,
},
["Palitos de Cogumelos Branqueados"] = {
124233,
},
["Espeto de Galinha com Amendoim"] = {
124234,
},
["Correnteza"] = {
124236,
179381,
179476,
179480,
179481,
182667,
195284,
195288,
195396,
264144,
264166,
265366,
268689,
289487,
289490,
299777,
299805,
299900,
355451,
388529,
389872,
389875,
389876,
396869,
427727,
427728,
1298212,
},
["Salvador Kun-Lai"] = {
124251,
},
["Evocar Xaril, a Mente Envenenada"] = {
124256,
124435,
},
["Fumaça de Sra'vess"] = {
124272,
},
["Cambalear Intenso"] = {
124273,
},
["Cambalear Moderado"] = {
124274,
},
["Cambalear Leve"] = {
124275,
},
["Evocar Toya"] = {
124276,
},
["Sra'vess Smoke, Small"] = {
124279,
},
["Armazenar Transformação"] = {
124281,
},
["Frasco de Bebida"] = {
124282,
124298,
124299,
315780,
315782,
315783,
315784,
315785,
},
["Golpes Cruéis"] = {
124292,
124296,
392777,
},
["Raiva Ressoante"] = {
124297,
128106,
367910,
367937,
},
["Colocar Bomba de Gás"] = {
124301,
},
["Punho de Hui"] = {
124303,
},
["Armadilha Venenosa de He"] = {
124308,
},
["Uivo do Berserker"] = {
124309,
},
["Líder do Clã Kargesh"] = {
124311,
},
["Feitiço de Evocação de Juiz"] = {
124313,
},
["He's Poison Trap Credit"] = {
124314,
},
["Fumaça da Bomba de Gás"] = {
124316,
},
["Apetite por Sangue"] = {
124318,
124326,
159714,
206333,
340682,
384665,
1285598,
},
["Salto Aprisionador"] = {
124319,
124322,
124666,
384529,
384531,
384558,
},
["Coletar Olho"] = {
124323,
},
["Teleporte para o Palácio Mogu'shan"] = {
124325,
124328,
},
["Criar Olho de Espantanoso"] = {
124329,
},
["Armadilha para Peixe Pandarênica"] = {
124332,
},
["Colocar Explosivos Shado-Pan"] = {
124340,
124369,
124370,
124371,
124391,
124392,
124393,
124394,
},
["Explode Statue A"] = {
124343,
},
["Evocar Pote de Âmbar"] = {
124344,
124364,
},
["Pedaço de Pedra Voador"] = {
124345,
124346,
124358,
124361,
},
["Chamas da Arma-dragão"] = {
124347,
},
["Fluxo de Âmbar"] = {
124348,
},
["+4 Perícia de Mineração"] = {
124349,
},
["+3 Mineração, Esfolamento e Herborismo"] = {
124351,
},
["Mogu'shan Palace - Achievement - Jade Quilen - Success"] = {
124352,
},
["+4 Herborismo"] = {
124353,
},
["Extrator de Seiva"] = {
124354,
},
["Mineração Fantasma"] = {
124357,
124360,
},
["Pedaço de Brasa Voador"] = {
124362,
},
["Imundo"] = {
124368,
179709,
464536,
},
["Explode Statue B"] = {
124372,
},
["Explode Statue C"] = {
124373,
},
["Explode Statue D"] = {
124375,
},
["Summon Elder Hou"] = {
124383,
},
["Summon Elder Chi"] = {
124384,
},
["Anglers Wharf - Saurok Camp - Panda Help AOE"] = {
124385,
},
["Evocar Tigre Hozen"] = {
124386,
},
["Topada"] = {
124387,
130299,
262944,
},
["Explode Tank A"] = {
124395,
},
["Explode Tank B"] = {
124396,
},
["Explode Tank C"] = {
124397,
},
["Explode Tank D"] = {
124398,
},
["Flying Tank Front"] = {
124399,
124404,
},
["Flying Tank Middle"] = {
124400,
124405,
},
["Flying Tank Rear"] = {
124401,
124406,
},
["Flying Tank Wheel"] = {
124402,
124407,
},
["Serpente das Nuvens de Jade Trovejante"] = {
124408,
},
["Enemies At Our Door - Abandon Clean Up"] = {
124410,
},
["Sinal de Fumaça Azul"] = {
124411,
},
["Enemies At Our Door - Abandon Clean Up (Summon)"] = {
124413,
},
["Ignorar combate até ser atingido por jogador ou mascote"] = {
124418,
},
["Trigger Shom Whisper"] = {
124419,
},
["Ataque Desarmado em Combate"] = {
124421,
},
["Quest - Kun-Lai Summit - Summon Farhmands pt. 1"] = {
124422,
},
["Quest - Kun-Lai Summit - Summon Farhmands pt. 2"] = {
124423,
},
["Quest - Kun-Lai Summit - Summon Farhmands pt. 3"] = {
124424,
},
["Quest - Kun-Lai Summit - Summon Farhmands pt. 4"] = {
124426,
},
["Pó de Luxomelo"] = {
124427,
},
["Periodic Grookin Ping"] = {
124437,
},
["Ping em Grookin"] = {
124438,
},
["Incineração Vil"] = {
124472,
128658,
179096,
182582,
182588,
182595,
184630,
184839,
219395,
230333,
233798,
236608,
238985,
},
["Concentração Zen"] = {
124487,
124488,
209583,
},
["Perseguição Incansável"] = {
124489,
125127,
315918,
315945,
340545,
340546,
377801,
389819,
393897,
394828,
394829,
444776,
446040,
446044,
1262514,
1262516,
1262517,
},
["Pisar no Olho da Imperatriz"] = {
124493,
},
["Furtividade do Olho da Imperatriz"] = {
124496,
},
["Ping no Alvo"] = {
124498,
359527,
359697,
363153,
},
["Trilha de Feromônios do Olho da Imperatriz"] = {
124499,
},
["Ping em Paraquedista"] = {
124500,
},
["Dádiva do Boi"] = {
124502,
124503,
124506,
124507,
178173,
213458,
213460,
213464,
213816,
214416,
214417,
214418,
214420,
219556,
},
["Terreno da Águia"] = {
124504,
},
["Aplicar Periódico"] = {
124509,
},
["Fogo de Braseiro"] = {
124510,
124512,
124513,
},
["Apagar o Fogo de Braseiro"] = {
124511,
},
["Tocha!"] = {
124514,
},
["Barragem de Bico"] = {
124515,
},
["Furada de Bico"] = {
124516,
},
["Torpedo de Espinho"] = {
124517,
124522,
},
["Evocar Fogo de Braseiro"] = {
124518,
},
["Rastreamento de Feromônio"] = {
124519,
124688,
},
["Pheromone Tracking Proc Aura"] = {
124520,
},
["Barril!"] = {
124523,
},
["Gema Faiscante"] = {
124524,
},
["Evocar Barril Cair da Bruma Roubado"] = {
124525,
},
["Mecanismo de Defesa Secreto"] = {
124527,
},
["Apagar Chamas dos Braseiros"] = {
124528,
},
["Mantídeo de Ferro"] = {
124529,
},
["Capitão Jack Evocar Hozen"] = {
124530,
},
["Desligar Lâminas"] = {
124531,
124534,
124540,
},
["Vira-Aço"] = {
124532,
127716,
},
["Destruir Hozens"] = {
124533,
},
["Vermelho Bang: Capitão Jack"] = {
124535,
},
["Generic Mod Aura Vision Detection - Quest Zone-Specific 01"] = {
124536,
},
["Ativar Mecanismo"] = {
124537,
},
["Trigger Shield Throw Away"] = {
124545,
},
["Draco do Crepúsculo do Gladiador Cataclísmico"] = {
124550,
},
["Marca de Skeer"] = {
124555,
},
["Sono Profundo do Bêbado"] = {
124557,
},
["Reforços de Perna Primevos"] = {
124559,
124564,
124567,
},
["Reforços de Perna Dracônicos"] = {
124561,
124566,
124569,
},
["Reforços de Perna Pesados"] = {
124563,
124565,
124568,
},
["Armação de Defesa"] = {
124570,
},
["Elmo de Escama da Névoa"] = {
124571,
},
["Ombreiras de Escama da Névoa"] = {
124572,
},
["Couraça de Escama da Névoa"] = {
124573,
},
["Luvas de Escama da Névoa"] = {
124574,
},
["Perneiras de Escama da Névoa"] = {
124575,
},
["Braceletes de Escama da Névoa"] = {
124576,
},
["Botas de Escama da Névoa"] = {
124577,
},
["Cinta de Escama da Névoa"] = {
124578,
},
["Elmo Escamarraio"] = {
124579,
},
["Omoplatas Escamarraio"] = {
124580,
},
["Couraça Escamarraio"] = {
124581,
},
["Luvas Escamarraio"] = {
124582,
},
["Perneiras Escamarraio"] = {
124583,
},
["Braçadeiras Escamarraio"] = {
124584,
},
["Botas Escamarraio"] = {
124585,
},
["Cinto Escamarraio"] = {
124586,
},
["Elmo de Couro de Serpe do Combatente"] = {
124587,
},
["Omoplatas de Couro de Serpe do Combatente"] = {
124588,
},
["Couraça de Couro de Serpe do Combatente"] = {
124589,
},
["Luvas de Couro de Serpe do Combatente"] = {
124590,
},
["Perneiras de Couro de Serpe do Combatente"] = {
124591,
},
["Braçadeiras de Couro de Serpe do Combatente"] = {
124592,
},
["Botas de Couro de Serpe do Combatente"] = {
124593,
},
["Cinto de Couro de Serpe do Combatente"] = {
124594,
},
["Elmo de Escama do Combatente"] = {
124595,
},
["Omoplatas de Escama do Combatente"] = {
124596,
},
["Couraça de Escama do Combatente"] = {
124597,
},
["Luvas de Escama do Combatente"] = {
124598,
},
["Perneiras de Escama do Combatente"] = {
124599,
},
["Braçadeiras de Escama do Combatente"] = {
124600,
},
["Botas de Escama do Combatente"] = {
124601,
},
["Cinto de Escama do Combatente"] = {
124602,
},
["Elmo de Couro do Combatente"] = {
124603,
},
["Omoplatas de Couro do Combatente"] = {
124604,
},
["Couraça de Couro do Combatente"] = {
124605,
},
["Luvas de Couro do Combatente"] = {
124606,
},
["Perneiras de Couro do Combatente"] = {
124607,
},
["Braçadeiras de Couro do Combatente"] = {
124608,
},
["Botas de Couro do Combatente"] = {
124609,
},
["Cinto de Couro do Combatente"] = {
124610,
},
["Elmo de Escama de Dragão do Combatente"] = {
124611,
},
["Omoplatas de Escama de Dragão do Combatente"] = {
124612,
},
["Couraça de Escama de Dragão do Combatente"] = {
124613,
},
["Luvas de Escama de Dragão do Combatente"] = {
124614,
},
["Perneiras de Escama de Dragão do Combatente"] = {
124615,
},
["Braçadeiras de Escama de Dragão do Combatente"] = {
124616,
},
["Botas de Escama de Dragão do Combatente"] = {
124617,
},
["Cinto de Escama de Dragão do Combatente"] = {
124618,
},
["Couraça Sombreante"] = {
124619,
},
["Luvas Sombreantes"] = {
124620,
},
["Colete Sangue Selvagem"] = {
124621,
},
["Luvas Sangue Selvagem"] = {
124622,
},
["Veste do Guarda-vidas"] = {
124623,
},
["Luvas do Guarda-vidas"] = {
124624,
},
["Couraça da Harmonia Terrana"] = {
124625,
},
["Luvas da Harmonia Terrana"] = {
124626,
},
["Clâmide de Escama da Névoa"] = {
124635,
},
["Clâmide Escamarraio"] = {
124636,
},
["Manto do Golpe Rápido"] = {
124637,
},
["Couraça do Nêmesis"] = {
124638,
},
["Luvas do Assassino"] = {
124639,
},
["Veste do Fogo Noturno"] = {
124640,
},
["Luvas de Couro de Runa Viva"] = {
124641,
},
["Couraça Rompe-procelas"] = {
124642,
},
["Indumentária de Sangue e Ossos"] = {
124644,
},
["Luvas do Senhor dos Corvos"] = {
124645,
},
["Quest - General Trigger 1 to Farmhand QG"] = {
124646,
},
["Great Wall Corner B Destroyed"] = {
124656,
},
["Poção do Fôlego de Mazu"] = {
124657,
},
["Quílen Imperial"] = {
124659,
},
["Quilenzinho Sortudo"] = {
124660,
},
["Prisão Rúnica Mogu"] = {
124665,
129039,
129579,
},
["Sonic Pulse Visual"] = {
124668,
},
["Evocar Pulso Sônico"] = {
124669,
},
["Fim Rancoroso"] = {
124674,
131409,
},
["Estado do Raio-corda"] = {
124676,
},
["Great Wall Bonfire Dummy Flame"] = {
124677,
},
["Talho Cortante"] = {
124678,
261910,
276887,
},
["Extrato de Âmbar"] = {
124679,
},
["Bruma Envolvente"] = {
124682,
209193,
212414,
227345,
231605,
274062,
317602,
344008,
344240,
},
["Ódio Devorador"] = {
124683,
124685,
},
["Infectado"] = {
124689,
124696,
166628,
182098,
202167,
266008,
388461,
},
["Puro Ódio"] = {
124690,
},
["Caminho da Grelha"] = {
124693,
124694,
145279,
},
["Posicionar Cerveja Selvagem de Krasarang"] = {
124697,
124703,
},
["Evocar Verme Âmbar"] = {
124699,
},
["Salto da Larva de Âmbar"] = {
124705,
},
["Arco-íris de Nyan-Ti"] = {
124709,
},
["Lâminas Incapacitantes"] = {
124710,
},
["Cancel Pheromone Tracking"] = {
124712,
},
["Ativando Sinalizadores"] = {
124718,
},
["Estado de Nyan-Ti"] = {
124719,
},
["Quest - Krasarang Wilds - Anglers Fishing - Summon Shark"] = {
124720,
},
["Emissão Sônica"] = {
124729,
},
["Roubando Mel!"] = {
124735,
},
["Quest - Kun-Lai Summit - Round 'em Up Dummy Aura"] = {
124740,
},
["Escavar Cosmético"] = {
124752,
},
["Mina Mantídea"] = {
124774,
124776,
124780,
124781,
124788,
126739,
},
["Cerveja Selvagem de Krasarang"] = {
124782,
124791,
124792,
124853,
},
["Double Phase Update! What does it mean?!"] = {
124784,
},
["Detonação Sombria"] = {
124797,
124956,
124975,
232512,
232513,
232514,
455374,
461480,
},
["Beliscar"] = {
124800,
},
["Triturar e Despedaçar"] = {
124809,
},
["Reflexão de Feitiço em Massa"] = {
124817,
172497,
},
["Resina Regenerativa"] = {
124820,
},
["Armadura Encharcada de Veneno"] = {
124821,
},
["Destruir Vontade"] = {
124824,
},
["Ataque da Cerveja"] = {
124825,
124828,
124830,
124831,
124834,
124848,
125263,
},
["Kaz'tik Force Cast on Player"] = {
124826,
},
["Gases Venenosos"] = {
124827,
},
["Golpe Desestabilizador"] = {
124829,
},
["Morder Tornozelo"] = {
124832,
130306,
},
["Veneno Imbuído"] = {
124833,
},
["Filhote Enfurecido"] = {
124840,
},
["Trevas Espessantes"] = {
124842,
124843,
124844,
},
["Evocar Filhotes Mordida Gelada"] = {
124846,
},
["Terror Devorador"] = {
124847,
124849,
125459,
},
["By The Sea Abandon Clean Up Master"] = {
124852,
},
["Barril de Fogos de Artifício"] = {
124858,
124901,
125035,
180802,
443461,
443465,
443475,
443478,
447369,
},
["Aguilhão Corrosivo"] = {
124859,
384474,
},
["Dança da Chuva"] = {
124860,
124864,
124866,
124867,
290250,
1264306,
1264316,
1264317,
1264318,
},
["Visões da Morte"] = {
124862,
124863,
124868,
140115,
140385,
154635,
154636,
},
["Armar Barril de Fogos de Artifício"] = {
124870,
124871,
124900,
},
["NEW The Mission: Summon Stealth Bomber 1"] = {
124898,
},
["Explosão de Fogos de Artifício"] = {
124904,
},
["Sha do Medo"] = {
124905,
},
["Tocha de Shao-Tien"] = {
124906,
},
["Apagar Incêndio no Telhado"] = {
124907,
309357,
},
["Incêndio no Telhado"] = {
124908,
126857,
},
["Faíscas Verdes"] = {
124909,
125143,
148188,
},
["Super Impacto de Chi"] = {
124910,
124911,
124914,
124970,
125267,
125337,
},
["Cosmetic - Drink On Ground"] = {
124918,
},
["Lorewalker Stage Effect - Gold Light"] = {
124919,
},
["Evocar Filhote Mordida Gelada"] = {
124920,
124921,
124922,
124923,
124924,
},
["Mortar Team Active Visual"] = {
124925,
},
["Montaria com Espada Especial"] = {
124928,
},
["Grain Added Visual"] = {
124936,
},
["Water Added Visual"] = {
124937,
},
["Snot Added Visual"] = {
124941,
},
["Mortar Team Asleep Visual"] = {
124942,
},
["Equipe de Morteiros"] = {
124943,
125280,
},
["Cerveja Pandarênica"] = {
124950,
131798,
149021,
},
["Cuspida Torpe"] = {
124951,
251488,
256851,
1286778,
1286785,
1286869,
1286974,
},
["Poça de Cuspe"] = {
124952,
124953,
141013,
},
["Fire Mortar Periodic Trigger"] = {
124957,
},
["Disparar Morteiro"] = {
124958,
124961,
},
["Crab Trap Visual"] = {
124959,
},
["Boia de Emergência do Salta-névoa"] = {
124960,
},
["Evocar Poça de Cuspe"] = {
124962,
},
["Entregar Vara de Pescar Pandarênica Antiga"] = {
124964,
124973,
},
["Quest - Shadow Detonation Targetting"] = {
124965,
},
["Vigília da Natureza"] = {
124974,
124988,
124991,
199297,
},
["Steam Visual"] = {
124978,
145209,
},
["Evocar Quílen"] = {
124980,
},
["Caixa-de-céu da Floresta de Jade"] = {
124985,
},
["Coloca um Emissor de Ondas de Pulso"] = {
124992,
125025,
125026,
},
["Great Wall Corner A Destroyed"] = {
124995,
},
["Ping de Resgatar Aldeões Encurralados"] = {
124996,
},
["Great Wall Corner C Destroyed"] = {
124999,
},
["Evocar Ceifadores Escravizados"] = {
125002,
},
["Evocar Ceifador Escravizado"] = {
125003,
125006,
125007,
125008,
125009,
},
["Raio de Força"] = {
125011,
211012,
233696,
},
["Lanche de Batenaz"] = {
125016,
},
["Dádiva do Âmbar"] = {
125021,
},
["Dog Food: Kill Credit"] = {
125022,
},
["Fadiga"] = {
125024,
224033,
1312505,
},
["Emissor de Ondas de Pulso"] = {
125027,
125029,
125284,
},
["Quest - Deep Breath Targetting"] = {
125031,
},
["Onda de Pulso"] = {
125032,
125034,
},
["Portador do Escudo"] = {
125037,
125285,
157945,
},
["Efeito de Respiração Profunda"] = {
125040,
},
["Local de Defesa"] = {
125041,
},
["Pegar"] = {
125048,
125050,
125056,
224108,
262767,
262820,
289021,
303470,
312244,
312290,
312291,
312292,
312293,
312294,
312295,
312296,
312297,
312298,
312299,
312300,
312301,
312302,
312303,
312304,
312305,
312306,
312307,
312308,
317224,
318207,
323328,
329193,
338268,
342833,
343139,
346732,
349292,
356345,
356349,
356350,
365920,
365938,
365945,
366681,
370480,
377924,
383927,
384768,
386974,
388711,
396205,
420810,
437491,
437581,
437653,
437732,
437810,
438131,
439016,
439017,
1217707,
1217820,
1231621,
1240806,
1241211,
1253756,
1286986,
1290975,
1302186,
},
["Puxar Dentes Trituradores"] = {
125055,
},
["Test - Exorcism Cosmetic"] = {
125057,
},
["Brumas adentro CANCELAR"] = {
125060,
},
["Varredura da Serpente"] = {
125063,
125990,
},
["Evocar Kaz'tik, o Manipulador"] = {
125064,
},
["Reunited Quest Abandon Clean-Up"] = {
125065,
},
["Acordando Kovok"] = {
125066,
125636,
},
["Macarrão Instantâneo no Ponto Certo"] = {
125067,
},
["Cuspe de Âmbar"] = {
125069,
125072,
},
["Chá de Cevada Torrada"] = {
125078,
},
["Chá de Leite com Pera"] = {
125080,
},
["Lançador de Rede"] = {
125082,
125086,
172775,
},
["Net Launcher Periodic"] = {
125083,
},
["Invadindo Sua Mente"] = {
125088,
},
["Borrifo de Âmbar"] = {
125093,
131655,
},
["Recuar"] = {
125098,
125100,
125119,
191441,
226361,
234791,
234792,
413366,
},
["Cancelar Chuva Celestial"] = {
125101,
},
["Taxi: East Temple to Grookin' Hill"] = {
125111,
},
["Evento do Tecelão da Névoa"] = {
125112,
},
["Pêssegos Fatiados"] = {
125117,
},
["Tecendo a Névoa"] = {
125118,
125125,
125128,
125272,
167732,
214921,
},
["Salmão Apimentado"] = {
125120,
},
["Sopa de Ave Selvagem com Ginseng"] = {
125121,
},
["Pudim de Arroz"] = {
125122,
},
["Lascas de Legumes Apimentadas"] = {
125123,
},
["Ímpeto Quílen"] = {
125124,
},
["Quest - Shado-Pan Finale - Award Join Battle Credit"] = {
125131,
132765,
},
["Taxi: East Temple to Glassfin Village"] = {
125132,
},
["Entregar Lenhador Pandarênico Antigo"] = {
125134,
125135,
},
["Evocar Caçador Escamamuco"] = {
125136,
},
["Ajustar Potência para 100%"] = {
125137,
307028,
},
["Evocar Xamã Escamamuco"] = {
125138,
},
["Evocar Estripador Escamamuco"] = {
125139,
},
["Evocar Matador Escamamuco"] = {
125140,
},
["Banquete da Grelha"] = {
125141,
126492,
126532,
},
["Grande Banquete da Grelha"] = {
125142,
126494,
},
["Bônus Guarda Pétrea"] = {
125144,
},
["Saque da Guarda Pétrea"] = {
125145,
},
["Determinação de Tenwu"] = {
125146,
125295,
},
["Chute do Tigre Ascendente"] = {
125152,
},
["Mineração de Gemas Pandaren"] = {
125153,
},
["Garoupa com Filhotes"] = {
125157,
},
["Quest - Shado-Pan Finale - Update Zone Auras and Phase Shift to Tap List"] = {
125158,
},
["Dominated Pandaren Freedom Credit"] = {
125159,
},
["Quest - Shado-Pan Finale - Summon Induction Scene Bunny"] = {
125162,
},
["Isca de Pescar Pandarênica Antiga"] = {
125164,
},
["Aljava de Arqueiro Zouchin"] = {
125165,
},
["Antigo Talismã de Pesca Pandarênico"] = {
125167,
},
["Paragão de Estátua de Âmbar"] = {
125175,
},
["Bênção da Serpente"] = {
125178,
125261,
137290,
},
["Summon Villager 1"] = {
125181,
},
["Cutilada Poderosa"] = {
125182,
146605,
},
["Evocar Barrilha"] = {
125183,
},
["Summon Villager 2"] = {
125184,
},
["Veneno por Procuração"] = {
125185,
},
["Bonus Roll Test"] = {
125186,
},
["Evocar Megabruto Listranegra"] = {
125187,
},
["Forcecast Summon Megabrute"] = {
125190,
},
["Play Jade Forest Battle Movie"] = {
125191,
},
["Ultra-cerveja"] = {
125194,
125287,
},
["Escolta do Mestre Cervejeiro Bô Iniciada"] = {
125205,
},
["Zouchin Village Intro Tracking Quest Flagged"] = {
125208,
},
["Shomi Ruins Tracking"] = {
125210,
},
["Eu sou um ponto fraco"] = {
125211,
},
["Trigger Shomi Beach Response 01"] = {
125213,
},
["Shomi Beach Tracking"] = {
125214,
},
["Trigger Shomi Strand Response 01"] = {
125216,
},
["Shomi Strand Tracking"] = {
125217,
},
["Na Caverna"] = {
125235,
},
["Aguilhão Espiritual"] = {
125236,
},
["Grômulo Aterrorizado"] = {
125239,
},
["Rasgar a realidade"] = {
125240,
},
["Nuvem do Caos"] = {
125241,
},
["Canhão de Arpão"] = {
125243,
474540,
474544,
474548,
474550,
474634,
1213161,
1213286,
1213287,
1213311,
1213348,
},
["Leviathan Weak Point Hit Confirm Face"] = {
125246,
},
["Pergaminho do Portador do Pergaminho"] = {
125247,
},
["Evocar Taoshi"] = {
125248,
138405,
138944,
302853,
},
["Evocar Ban Coração de Urso"] = {
125251,
},
["Evocar Taran Zhu"] = {
125252,
129611,
130890,
130891,
130963,
131735,
131758,
141571,
},
["Rons's Test Misc"] = {
125255,
},
["Entregar Prensa de Kafa"] = {
125264,
125266,
},
["Pegue o Tesouro e Corra!"] = {
125265,
125772,
139812,
},
["Ordenar Dispersão"] = {
125274,
},
["Censura da Agonia"] = {
125278,
},
["Lançar Redes"] = {
125281,
},
["Energia do Kafa"] = {
125282,
450669,
1289374,
},
["Estocada com Lâmina Dupla"] = {
125286,
125288,
},
["Dedos Sugadores"] = {
125290,
},
["Carapaça de Fogo"] = {
125292,
},
["Inicializar Passagem de Bombardeio do Sha"] = {
125294,
},
["Avançar"] = {
125304,
125306,
125307,
237849,
238432,
382295,
382296,
426302,
},
["Leviathan Weak Point Hit Confirm Left"] = {
125308,
},
["Leviathan Weak Point Hit Confirm Right"] = {
125309,
},
["Mogu'shan Palace - Spotlight"] = {
125313,
},
["A revanche do marinheiro: Evocar Salta-névoa Jr."] = {
125319,
},
["Defesa de Morte Instantânea"] = {
125320,
},
["Emboscada Flotilhasa"] = {
125323,
125326,
276903,
276904,
},
["Leviathan Weak Point Hit Confirm Rear"] = {
125328,
},
["Pancada de Yeti"] = {
125330,
125331,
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
["Postura Furtiva de Mantídeo"] = {
125336,
},
["Test - Crusader Strike Cosmetic"] = {
125339,
},
["Barril Explosivo de Emergência"] = {
125341,
125342,
},
["Cai Fora, Clandestino!"] = {
125348,
},
["Mordida Rançosa"] = {
125353,
},
["Aprendiz da Culinária Pandarênica"] = {
125354,
},
["Aprendiz da Culinária Pandarênica 2"] = {
125356,
},
["Saliva Grudenta"] = {
125357,
125375,
},
["Bola de Cuspe"] = {
125358,
},
["Enfraquecimento Mental"] = {
125360,
},
["Caminho do Yaungol"] = {
125364,
125366,
},
["Jogar Imundície"] = {
125365,
},
["Recuperando-se."] = {
125367,
125368,
},
["Touro Vermelho de Kun-Lai"] = {
125369,
125371,
},
["Evocar Mishi"] = {
125374,
125747,
125796,
125812,
125821,
125944,
125952,
125966,
129254,
129260,
130259,
130549,
},
["Mishi Voluntary Exit - Blackout"] = {
125378,
},
["Fly and Invis"] = {
125380,
},
["Mishi Voluntary Exit - Master"] = {
125381,
},
["Veículo de Montaria do Raggis"] = {
125386,
},
["Machado de Qobi"] = {
125395,
125401,
125412,
125414,
125416,
},
["QUAD Dominar a Pesca"] = {
125396,
},
["Sha Effects"] = {
125397,
},
["Investida Subterrânea - Escolha um Alvo"] = {
125400,
},
["Sha Portal Effects"] = {
125406,
},
["Investida Subterrânea"] = {
125408,
433677,
433683,
433688,
433689,
433731,
434284,
435095,
439506,
448537,
1237195,
1237199,
},
["Summon Personal Crane 1"] = {
125411,
},
["Elo da Bravura"] = {
125417,
125419,
125422,
125892,
128973,
},
["Mancha de Óleo"] = {
125418,
125421,
196749,
196750,
196751,
266975,
266976,
266979,
266985,
278087,
278089,
278100,
293723,
331422,
459679,
459683,
459685,
468129,
473910,
},
["Summon Personal Crane 2"] = {
125420,
},
["Possível podar a árvore"] = {
125423,
},
["Entregar Lâmina Infundida em Jade"] = {
125424,
125425,
},
["Emanação de Âmbar"] = {
125426,
125429,
},
["Cortar até o Osso"] = {
125431,
125436,
162295,
222789,
1270709,
1270840,
},
["Infusão de Âmbar"] = {
125432,
},
["Possível pintar retrato"] = {
125434,
},
["Possível alimentar os pássaros"] = {
125435,
},
["Canhão Portátil de Cho"] = {
125437,
},
["Reviver Mascotes de Batalha"] = {
125439,
},
["Trigger Elder Chi"] = {
125442,
},
["Trigger Elder Hou"] = {
125443,
},
["Trigger Prisoner"] = {
125445,
},
["Interrogation Tracking"] = {
125447,
},
["Lançar Explosivo Mantídeo"] = {
125448,
},
["Espírito Cindido"] = {
125450,
125615,
125616,
125617,
125618,
417353,
417354,
417357,
417359,
417361,
417371,
417600,
417616,
417628,
},
["Corrupção Final"] = {
125451,
},
["Explosivo para Catapulta"] = {
125453,
},
["Fragmento de Espírito"] = {
125454,
184222,
},
["Reeltime Strategy: Summon Jiao Spawn"] = {
125455,
},
["Reverse Cast Copy Damage with Summons"] = {
125457,
},
["Solavancar a Linha"] = {
125460,
},
["Reeltime Strategy: AICast Tug Line 1"] = {
125461,
},
["Portal Explodido"] = {
125463,
},
["Reeltime Strategy: General Trigger to Ju Lien"] = {
125465,
},
["Carretel de emoções"] = {
125466,
},
["Root Self (Permanent)"] = {
125467,
},
["Carretel de emoções: Objetivo Completo"] = {
125468,
},
["Lorewalker Cho Aura"] = {
125469,
},
["Critérios Completados"] = {
125470,
},
["Eject Teleport  Boss Emote"] = {
125472,
},
["Delay Aura"] = {
125473,
254968,
},
["Balde de Óleo Inflamável"] = {
125475,
},
["Tocha Shado-pan"] = {
125476,
128944,
128996,
},
["Óleo Inflamável"] = {
125477,
},
["Pegar Lírio-do-pântano"] = {
125479,
},
["Talho Calcinante"] = {
125480,
246444,
422649,
},
["Teceluma"] = {
125487,
},
["Umbralume"] = {
125488,
},
["Picada Ardente"] = {
125490,
},
["Quebra-escudos"] = {
125492,
125493,
125506,
125507,
},
["Panelada"] = {
125494,
},
["Glóbulo de Âmbar"] = {
125498,
125501,
142189,
142190,
},
["Sinalizado de Âmbar"] = {
125502,
},
["Giro das Estrelas"] = {
125504,
},
["Ambargedom"] = {
125508,
},
["Velocidade do Jinja"] = {
125509,
125510,
},
["Limpar Escudo Antimotim"] = {
125514,
},
["Evocar Gongo Pessoal"] = {
125515,
},
["Force Player to Summon Gong"] = {
125516,
},
["TAILORING TEMPLATE"] = {
125519,
},
["Capuz Lã do Vento"] = {
125523,
},
["Ombros de Lã do Vento"] = {
125524,
},
["Túnica de Lã-de-vento"] = {
125525,
},
["Luvas de Lã do Vento"] = {
125526,
},
["Calças de Lã do Vento"] = {
125527,
},
["Braçadeiras de Lã do Vento"] = {
125528,
},
["Botas de Lã do Vento"] = {
125529,
},
["Cinto de Lã do Vento"] = {
125530,
},
["Capucho de Seda do Combatente"] = {
125531,
},
["Sobreveste de Seda do Combatente"] = {
125532,
},
["Indumentária de Seda do Combatente"] = {
125533,
},
["Mitenes de Seda do Combatente"] = {
125534,
},
["Calças de Seda do Combatente"] = {
125535,
},
["Manilhas de Seda do Combatente"] = {
125536,
},
["Palmilhas de Seda do Combatente"] = {
125537,
},
["Cinto de Seda do Combatente"] = {
125538,
},
["Capucho de Cetim do Combatente"] = {
125539,
},
["Sobreveste de Cetim do Combatente"] = {
125540,
},
["Indumentária de Cetim do Combatente"] = {
125541,
},
["Mitenes de Cetim do Combatente"] = {
125542,
},
["Calças de Cetim do Combatente"] = {
125543,
},
["Manilhas de Cetim do Combatente"] = {
125544,
},
["Palmilhas de Cetim do Combatente"] = {
125545,
},
["Cinto de Cetim do Combatente"] = {
125546,
},
["Grandes Vestes do Torce-feitiços"] = {
125547,
},
["Luvas do Torce-feitiços"] = {
125548,
},
["Vestes da Criação"] = {
125549,
},
["Luvas da Criação"] = {
125550,
},
["Peça de Lã do Vento"] = {
125551,
},
["Magilinha Perolada"] = {
125552,
131863,
},
["Magilinha Cerúlea"] = {
125553,
131862,
},
["Algibeira Real"] = {
125556,
},
["Seda Imperial"] = {
125557,
},
["Vestes do Governo Eterno"] = {
125558,
},
["Luvas Imperiais de Seda"] = {
125559,
},
["Legado do Imperador"] = {
125560,
},
["Queda d'Água dos Sauroks"] = {
125563,
},
["Cosmetic - Sleep Zzz - Small Zs"] = {
125567,
189742,
},
["Rebentação Afiada"] = {
125568,
},
["Recolhendo Âmbar"] = {
125569,
125573,
},
["Atração Selvagem"] = {
125570,
},
["Limpar Anims do Escudo Antimotim"] = {
125577,
},
["Chute do Ciclone"] = {
125579,
125580,
},
["Nímbus"] = {
125581,
131685,
},
["Evocar Impacto de Raio Jade"] = {
125582,
},
["Círculo"] = {
125583,
1286217,
1287263,
1288208,
},
["Caminho da Wok"] = {
125584,
125585,
145283,
},
["Caminho da Panela"] = {
125586,
125590,
145281,
},
["Caminho da Vaporeira"] = {
125587,
125591,
145282,
},
["Caminho do Forno"] = {
125588,
125592,
145280,
},
["Caminho da Brassagem"] = {
125589,
125593,
145278,
},
["Banquete da Wok"] = {
125594,
126495,
126541,
},
["Grande Banquete da Wok"] = {
125595,
126496,
},
["Banquete da Panela"] = {
125596,
126497,
126542,
},
["Grande Banquete da Panela"] = {
125597,
126498,
},
["Banquete da Vaporeira"] = {
125598,
126499,
126543,
},
["Grande Banquete da Vaporeira"] = {
125599,
126500,
},
["Banquete do Forno"] = {
125600,
126501,
126544,
},
["Grande Banquete do Forno"] = {
125601,
126502,
},
["Banquete da Infusão"] = {
125602,
126503,
126545,
},
["Grande Banquete da Infusão"] = {
125603,
126504,
},
["Chuva Grossa"] = {
125605,
},
["Apontar!"] = {
125609,
},
["Foguete de Ruk-Ruk"] = {
125612,
125613,
},
["Kill Credit - Heal Battle Pets Quest"] = {
125614,
},
["Cart Control Capture Point Unit East"] = {
125620,
430211,
},
["Impacto de Raio Jade"] = {
125626,
},
["Cosmetic Jade Lightning"] = {
125628,
},
["Fonte de Corrupção do Sha"] = {
125630,
125631,
125651,
125666,
},
["Lâmina do Sumiço"] = {
125633,
125657,
},
["Chamar Nomi"] = {
125634,
},
["Barril de Peixes nas Costas"] = {
125635,
},
["Gatilho de Acordar Kovok"] = {
125637,
},
["Evocar Kovok"] = {
125641,
125922,
125989,
},
["Kovok Force Cast Summon"] = {
125642,
},
["Desarranjo Arcano"] = {
125645,
},
["Abraço Parasítico"] = {
125652,
},
["The Mariner's Revenge: Phase Aura"] = {
125653,
},
["Névoa Envolvente"] = {
125668,
125693,
},
["Emissive Bug Test"] = {
125682,
},
["Salta-névoa Jr."] = {
125685,
},
["Rum com Essência de Banana"] = {
125686,
126655,
},
["Cart Control Capture Point Unit North"] = {
125695,
},
["Cart Control Capture Point Unit South"] = {
125696,
},
["Player Vehicle Aura"] = {
125697,
},
["Ruk-K-Bum"] = {
125699,
125887,
},
["Fogos de Artifício de Cho"] = {
125700,
125923,
},
["Combinação de Resina Pequena"] = {
125701,
125703,
},
["Combinação de Resina Grande"] = {
125704,
125705,
},
["Canalização de Corrupção"] = {
125706,
125713,
130022,
130023,
279189,
},
["A revanche do marinheiro: Evocar Molúria"] = {
125709,
},
["Resin Trap Trigger"] = {
125711,
},
["Evocar Resina Grande"] = {
125712,
},
["Talho de Vento"] = {
125714,
125716,
126419,
126421,
126426,
131594,
131595,
131596,
276901,
304167,
385315,
385711,
385716,
385719,
},
["Ping em Vítima"] = {
125715,
125925,
},
["Força da Corrupção"] = {
125718,
},
["Tocha do Caldeirão de Óleo Quente (e Atordoar)"] = {
125721,
},
["Picada Venenosa"] = {
125722,
169376,
256468,
366418,
},
["Nuvem de Escorpião-jamanta"] = {
125723,
},
["Ataque Decepcionante"] = {
125728,
},
["Atrasar Atualização"] = {
125729,
},
["Cancelar Âmbar"] = {
125730,
},
["Passo Rápido"] = {
125734,
125741,
125742,
401013,
419959,
420084,
420086,
420100,
420113,
},
["Reverência Respeitosa"] = {
125735,
},
["Terrores Noturnos"] = {
125736,
277953,
1301313,
},
["Nazgrim Kill Credit Strip See Invis"] = {
125737,
},
["Emboscada do Roedor do Pântano"] = {
125738,
125749,
},
["Honra"] = {
125739,
},
["Kovok Rastreando"] = {
125743,
},
["A revanche do marinheiro: Feitiço para sair do barco"] = {
125744,
},
["Force Cast Summon (Vehicle Seat)"] = {
125746,
},
["Disfarce de Ovelha"] = {
125748,
},
["A revanche do marinheiro"] = {
125750,
},
["The Mariner's Revenge: Reverse Cast Ride and Controller Aura"] = {
125751,
},
["Evocar Krungko"] = {
125752,
},
["Player Summon Nazgrim and Mishi"] = {
125757,
},
["Medo Opressor"] = {
125758,
},
["Trevas Envolventes"] = {
125760,
160510,
},
["test"] = {
125761,
127469,
244059,
},
["A revanche do marinheiro: Proa Destruída"] = {
125776,
},
["A revanche do marinheiro: Bombordo Destruído"] = {
125777,
},
["A revanche do marinheiro: Estibordo Destruído"] = {
125778,
},
["A revanche do marinheiro: Popa Destruída"] = {
125779,
},
["A revanche do marinheiro: Objetivos Completados"] = {
125780,
},
["Heart of Fear - Zor'lok - Achievement - Loot Bug"] = {
125784,
},
["Parasita Zeloso"] = {
125785,
},
["Test - Highlighting Test - Highlighting On"] = {
125788,
},
["Test - Highlighting Test - Highlighting Off"] = {
125789,
},
["Player Summon Kiryn and Mishi"] = {
125793,
},
["Evocar Kiryn"] = {
125794,
131004,
},
["Test World FX Aura"] = {
125795,
},
["Cura Mascotes de Batalha"] = {
125801,
},
["Névoa Curadora"] = {
125802,
130770,
148728,
239765,
263496,
},
["Armadilha de Âmbar"] = {
125803,
125826,
127880,
129161,
129191,
},
["Kyrin Kill Credit Strip See Invis"] = {
125804,
},
["Som Desestabilizador"] = {
125805,
276882,
},
["Player Summon Shokia and Mishi"] = {
125807,
},
["Golpe Quase Oculto"] = {
125809,
125810,
125811,
},
["Shokia Kill Credit Strip See Invis"] = {
125814,
},
["Player Summon Rivett and Mishi"] = {
125815,
},
["Rivett Kill Credit Strip See Invis"] = {
125818,
},
["Experienced Guide Despawn Aura"] = {
125819,
},
["Evocar Armadilha de Âmbar"] = {
125823,
},
["Borrifo Cáustico"] = {
125825,
125845,
276890,
276898,
},
["Busto de Mazu"] = {
125828,
},
["Resíduo Cáustico"] = {
125830,
1296602,
1296667,
1306721,
},
["Um Brinde a Você"] = {
125836,
},
["Homem em Chamas"] = {
125844,
125852,
125861,
},
["Trabalhador Empenhado"] = {
125864,
},
["Colmeia Bombástica Tóxica"] = {
125865,
125866,
125875,
125876,
125908,
},
["Alto feito pipa"] = {
125868,
},
["Vômito Tóxico"] = {
125870,
125871,
137735,
137736,
259500,
373051,
1250937,
},
["Glifo da Posição de Luta"] = {
125872,
},
["Posição de Luta"] = {
125874,
},
["Pão Fresco"] = {
125879,
},
["Quente e Tostadinho"] = {
125880,
},
["Voo Zen"] = {
125883,
195197,
223445,
},
["Evocar Nurong para Transição do Ringue"] = {
125884,
},
[" Ruk-K-Bum"] = {
125885,
},
["Lâmina Sônica"] = {
125886,
125888,
},
["Livro de Receitas do Aprendiz"] = {
125889,
125890,
},
["Liberação do Sha do Ódio"] = {
125891,
},
["Evocar Nurong para Lutar"] = {
125897,
},
["Livro de Receitas do Profissional"] = {
125898,
},
["Sha Cosmetic Smoke"] = {
125904,
},
["Grito de Devastação"] = {
125907,
238110,
243011,
387522,
387547,
},
["Evocar Barril de Cerveja Amarga"] = {
125911,
},
["Montar em Barril de Cerveja Amarga"] = {
125912,
125913,
},
["Tiro Demolidor"] = {
125914,
125915,
133432,
165980,
},
["Explosão de Cerveja Amarga"] = {
125916,
},
["Gong de Ka Pao"] = {
125917,
},
["Seleção de Alvo do Barril de Cerveja Amarga"] = {
125919,
},
["Macaco na Cara!"] = {
125921,
125926,
125929,
},
["Evocar Kaz'tik"] = {
125924,
},
["Player Summon Taylor and Mishi"] = {
125928,
},
["Glifo do Raio Tigre Crepitante"] = {
125931,
},
["Olho Vigilante"] = {
125933,
125935,
125936,
225346,
225347,
225348,
225349,
308658,
308660,
1226600,
1256692,
1256705,
1256779,
1257092,
1257356,
1259636,
1271580,
1271608,
1271609,
1271611,
1271612,
1282243,
1286027,
},
["Transição da Evocação de Cho"] = {
125934,
},
["Evocar Tenwu para Transição do Ringue"] = {
125938,
},
["Evocar Tenwu para Lutar"] = {
125939,
},
["Abandon \"Kovok Training\" Clean Up"] = {
125940,
},
["Tacar Suor"] = {
125943,
},
["Evocar Poça de Suor"] = {
125945,
},
["Pés Pegajosos"] = {
125946,
},
["Taylor Kill Credit Strip See Invis"] = {
125947,
},
["Player Summon Mishka and Mishi"] = {
125948,
},
["Intervir à Força"] = {
125951,
125954,
},
["Mishka Kill Credit Strip See Invis"] = {
125956,
},
["Vigilância de Tankiss"] = {
125957,
},
["Punho de Chi"] = {
125959,
},
["Ping de Lançador de Fogos de Artifício Sobrecarregado"] = {
125961,
},
["Player Summon Sully and Mishi"] = {
125963,
},
["Lançador de Fogos de Artifício Inativo"] = {
125964,
},
["Sully Kill Credit Strip See Invis"] = {
125968,
},
["Ping bem-sucedido de Lançador de Fogos de Artifício Sobrecarregado"] = {
125969,
},
["AICast Overpacked Firework"] = {
125970,
},
["Murro no Chão"] = {
125971,
},
["Toque da Flauta"] = {
125975,
125976,
125977,
141559,
141563,
141564,
141565,
},
["Coração Partido de Kovok"] = {
125979,
},
["Flor d'Água"] = {
125980,
125981,
125982,
125984,
147439,
147440,
147441,
147442,
428309,
},
["Chama Rodopiante"] = {
125985,
125999,
126004,
404896,
404897,
404910,
1279180,
1279181,
},
["Lâmina de Brasa"] = {
125987,
},
["Atordoado pelos fogos de artifício."] = {
125992,
},
["Em algum lugar lá dentro: Feitiço de Interação"] = {
125993,
},
["Feeding Kovok Credit"] = {
125994,
},
["Pilequinho"] = {
126002,
},
["Poça Elétrica"] = {
126006,
128141,
128142,
129655,
129657,
129695,
132020,
309667,
309668,
309669,
},
["Estourar Barril"] = {
126010,
126521,
130834,
},
["Assalto Aéreo"] = {
126011,
126013,
126017,
},
["Ativar Artefato"] = {
126022,
},
["Apagado"] = {
126025,
134690,
134702,
134747,
140430,
174794,
},
["Meleca Grudenta"] = {
126026,
265569,
265574,
405905,
},
["Gorejowl Sword Cosmetic"] = {
126028,
},
["Achievement Verification Aura"] = {
126029,
},
["Carapaça Protetora"] = {
126030,
130728,
133615,
219060,
355538,
355539,
},
["Chamas Imoladoras"] = {
126031,
},
["Mogu Runes (Horizontal)"] = {
126038,
},
["Estoque Enferrujado"] = {
126042,
127513,
147645,
147694,
},
["Evocar Dafeng"] = {
126043,
},
["Sound Effect: Travel Form"] = {
126044,
},
["Salto de Landissangre"] = {
126047,
},
["Ira do Manipulador"] = {
126049,
128853,
128854,
},
["Sound Effect: Stag Form"] = {
126056,
},
["Pheromone Trail Test"] = {
126057,
},
["Filé Delicioso!"] = {
126058,
},
["Urro Enevoado"] = {
126061,
},
["Sol Calcinante"] = {
126064,
},
["Runa Devoradora"] = {
126065,
},
["Rapidez do Planador"] = {
126066,
},
["Test - Scale Stack Removal"] = {
126067,
},
["Proteção Rúnica Mogu"] = {
126068,
},
["Dispel Magic Test"] = {
126070,
},
["AICast: Socket Klaxxi Resonating Crystal"] = {
126071,
},
["Malho Cruel"] = {
126072,
267637,
458096,
1281543,
},
["Ativar Busca de Espreitador"] = {
126073,
},
["Névoa Férrea"] = {
126076,
126078,
},
["Summon Chat Bunny"] = {
126081,
146345,
146719,
147627,
},
["Runa de Poder Mogu"] = {
126082,
145458,
145460,
145461,
255475,
255476,
},
["Runa Curativa"] = {
126085,
},
["Runa Azul Mogu"] = {
126092,
},
["Runa Vermelha Mogu"] = {
126093,
},
["Glifo da Val'kyr"] = {
126094,
126696,
},
["Verificador de Abocanhar"] = {
126100,
126101,
},
["Animar Quílen"] = {
126102,
},
["Abocanhar"] = {
126104,
126131,
126132,
127635,
131169,
200506,
204727,
219167,
226169,
253408,
254981,
266285,
275100,
289491,
340414,
369828,
385145,
398988,
398997,
420853,
450440,
456138,
456271,
471076,
1227962,
1232610,
1236494,
1244258,
1295920,
1310257,
},
["Garrada Selvagem"] = {
126105,
126106,
},
["Pulo do Gato Esmagador"] = {
126107,
126108,
},
["Cara ou Coroa"] = {
126109,
},
["Marcar Estoque Mantídeo de Wodin"] = {
126110,
},
["Efeito do Âmbar Chamejante"] = {
126116,
},
["Ovo Podre"] = {
126117,
286675,
},
["Dardo Letárgico"] = {
126118,
},
["Campo de Dissonância Corrompido"] = {
126121,
126122,
},
["Confissão"] = {
126123,
197708,
},
["Alimente-me"] = {
126124,
312325,
},
["Corromper Campo de Dissonância"] = {
126125,
130715,
},
["Chamas da Dúvida"] = {
126128,
126130,
398300,
398301,
},
["Ninho do Pássaro"] = {
126129,
},
["Vincular Raio"] = {
126136,
},
["Lightspring Trigger"] = {
126137,
},
["Condutor da Fonte de Luz"] = {
126138,
372840,
},
["Seta do Sha"] = {
126139,
128872,
131376,
134826,
143290,
143293,
143295,
},
["Dúvida Crescente"] = {
126143,
126147,
},
["Cerveja dos Quatro Sentidos"] = {
126144,
126654,
},
["Pássaro Comendo"] = {
126146,
},
["Biscoito de Crocodilo"] = {
126148,
126157,
126158,
126178,
},
["Dúvida Sobrepujante"] = {
126151,
},
["Talking Skull: Skull State Visual"] = {
126155,
},
["Lâminas Infalíveis"] = {
126156,
},
["Summon Faction Choice Lead-in Controller"] = {
126162,
},
["Firework Cosmetic 1"] = {
126169,
267315,
},
["Keg Aura"] = {
126176,
},
["Golpe Dominador"] = {
126177,
126189,
126194,
169117,
169119,
},
["Fundir Estilhaços"] = {
126180,
},
["Força Esmagadora"] = {
126181,
339617,
382764,
},
["Remover Proteções"] = {
126182,
},
["Mogu Runes (Vertical)"] = {
126183,
},
["Pássaro Arranhando"] = {
126186,
},
["Mandíbula do Ódio"] = {
126187,
127620,
},
["Mortalha Nímbica"] = {
126188,
},
["Evocar Almas Escravizadas"] = {
126190,
126192,
},
["Boca Suja"] = {
126195,
130311,
},
["Força Oculta"] = {
126196,
},
["Mínimo de Nível de Perícia"] = {
126197,
},
["Nível de Perícia"] = {
126198,
},
["Alma Cindida"] = {
126200,
126228,
206506,
229524,
229534,
230951,
230981,
262966,
267196,
267622,
278275,
337687,
367769,
},
["Dilacerar Alma"] = {
126202,
126203,
126206,
126390,
155008,
183132,
216387,
216391,
224541,
224542,
238144,
242834,
},
["Choque de Dez Trovões"] = {
126205,
},
["Martelo dos Dez Trovões"] = {
126207,
},
["Lâmina Infundida em Jade"] = {
126208,
},
["Fogo Yaungol"] = {
126211,
126212,
},
["Segurando Ratim"] = {
126217,
},
["Evocar Ratim"] = {
126219,
},
["Joga o ratim."] = {
126221,
},
["Crocitar Estridente"] = {
126223,
287174,
},
["Trapaça de Culinária"] = {
126225,
},
["Peso-pedra"] = {
126226,
},
["Emote - Attack Unarmed State"] = {
126234,
},
["Batida Esmagadora"] = {
126235,
127480,
131377,
152689,
152697,
152698,
152700,
152701,
152702,
152703,
152708,
163182,
178493,
217325,
224512,
260177,
262004,
272710,
272711,
272712,
272713,
278222,
286763,
288421,
288496,
310614,
317231,
329908,
355950,
1312084,
},
["Item - Proc Armor"] = {
126237,
126534,
},
["Experiência Celestial MASTER"] = {
126238,
},
["Dominação de Shao-Tien Maior"] = {
126245,
},
["Saltídeo"] = {
126247,
},
["Clear Tracking Quests - A Celestial Experience ABANDON"] = {
126248,
},
["Andarilho Aquático"] = {
126249,
},
["Fim da Hora da História"] = {
126250,
},
["Moedor"] = {
126251,
},
["Combat Sound Loop"] = {
126252,
},
["Rasgar Carne"] = {
126253,
131108,
223967,
299923,
314531,
386640,
},
["Instintos Ferozes"] = {
126254,
},
["Quest - Townlong Steppes - Give Stealth Daily Items"] = {
126258,
},
["Coração de Fogo"] = {
126260,
363671,
364472,
364523,
460942,
},
["Libertar Almas"] = {
126263,
126264,
126265,
126299,
154837,
154839,
336820,
357219,
357220,
357221,
1271067,
1271075,
},
["Item - Proc Intellect"] = {
126268,
138896,
},
["Empalar a Carne"] = {
126269,
},
["Frasco de Sangue Icoroso"] = {
126270,
},
["Aura Tall - Blue"] = {
126271,
135610,
},
["Aura Tall - Purple"] = {
126272,
135609,
151531,
},
["Summon Event Bunny 00"] = {
126273,
},
["Sombras Rachadas"] = {
126274,
},
["Ferroada do Aniquilador de Cadáveres"] = {
126275,
126563,
},
["Aura Tall - Red"] = {
126276,
135608,
},
["Chute Forte"] = {
126277,
},
["Summon Freezing Water Area Trigger"] = {
126280,
},
["Destruição Elemental"] = {
126281,
126282,
126284,
168038,
},
["Água Congelante"] = {
126285,
},
["Quest - Townlong Steppes - Flag Wu Kao Loot Tracking Quest"] = {
126286,
},
["Ruína Fumegante"] = {
126287,
126289,
126296,
},
["Pistola Dragônica Goblínica, Modelo II"] = {
126293,
126294,
127128,
},
["Partir Crânio"] = {
126295,
},
["Test - Townlong Steppes - Give Stealth Daily Items"] = {
126302,
},
["Asas de Mantídeo"] = {
126303,
126315,
126320,
127498,
129605,
132272,
132273,
132274,
132441,
142480,
279559,
279630,
279633,
279967,
281330,
},
["Flagquest Xuen Chat"] = {
126306,
},
["O Punho de Ferro"] = {
126307,
},
["Soro Paralisante"] = {
126308,
126310,
},
["Trotar pela Superfície"] = {
126311,
},
["Injeção Corrosiva"] = {
126312,
},
["Nuvem Corrosiva"] = {
126313,
},
["Quest - Townlong Steppes - Shado-Pan Stealth Daily Started"] = {
126314,
},
["Asas Verdes de Mantídeo"] = {
126316,
},
["Buzinaço"] = {
126318,
197828,
240288,
},
["Projétil Congelado"] = {
126321,
},
["Arremesso Devastador"] = {
126322,
126876,
},
["Mistura Misteriosamente Deliciosa"] = {
126324,
},
["Sha Fight 01 MASTER"] = {
126327,
},
["Cerveja Vodu"] = {
126331,
127638,
127639,
},
["Teleporte para Posto de Combate"] = {
126333,
},
["Sha Birth 01"] = {
126335,
},
["Golpe do Lótus"] = {
126338,
},
["Expor Vulnerabilidade"] = {
126340,
},
["Mestre Forrageador"] = {
126342,
},
["Talking Skull: Gandling Dead"] = {
126343,
},
["Toque do Bagateiro"] = {
126344,
},
["Evocar Espírito da Violência"] = {
126349,
},
["Empunhando Espada"] = {
126351,
164911,
164912,
},
["Atirar Espada"] = {
126352,
199574,
199577,
199578,
},
["Grito de Guerra de Impérion"] = {
126353,
},
["Golpe Esmagador"] = {
126356,
127492,
148133,
158141,
158146,
158301,
176727,
176728,
},
["Gosma de Verme"] = {
126357,
126361,
126363,
341666,
341668,
},
["Algemas"] = {
126359,
},
["Mil Golpes"] = {
126366,
126367,
},
["Flagquest Violence Kill"] = {
126368,
},
["Ataque Oculto"] = {
126374,
126376,
},
["Tempestade de Corvos"] = {
126379,
126394,
126399,
126424,
1276366,
1276367,
1276370,
1276371,
1276374,
1276375,
1276376,
1276915,
},
["Cristalização Fracionada"] = {
126380,
},
["Bênção de Shek'zeer"] = {
126381,
},
["Hozens nas Brumas"] = {
126382,
},
["Caudas de Peixe"] = {
126383,
},
["Granito Vermelho"] = {
126384,
},
["O Sombrio Coração dos Mogus"] = {
126385,
},
["Pelo que vale a pena lutar"] = {
126386,
},
["A Canção dos Yaungóis"] = {
126387,
},
["Coração do Enxame Mantídeo"] = {
126388,
},
["Planador Goblínico"] = {
126389,
126392,
292427,
391616,
1217107,
1217113,
1217114,
1218606,
},
["Pedestal TAR - Treinamento, Monge"] = {
126391,
},
["Os Sete Fardos de Shaohao"] = {
126395,
},
["A balada de Liu Lang"] = {
126396,
},
["Arremetida Impetuosa"] = {
126397,
},
["Granito Verde"] = {
126401,
},
["Granito Azul"] = {
126405,
},
["Hesik Emerges Ground Effect"] = {
126407,
},
["Estocada Direta"] = {
126408,
144391,
168361,
185732,
222859,
226873,
256529,
274115,
334751,
336241,
},
["Sha Fight 02 MASTER"] = {
126409,
},
["Zelo Temerário"] = {
126410,
},
["Sha Birth 02"] = {
126411,
},
["Não Caia"] = {
126412,
278975,
},
["Evocar Espírito da Ira"] = {
126413,
},
["Patas Flamejantes"] = {
126414,
},
["Pata Flamejante"] = {
126416,
},
["Fragmento"] = {
126417,
126418,
126422,
194325,
194327,
194344,
194345,
194375,
194381,
194847,
198551,
225482,
250193,
260258,
302447,
302448,
302449,
302451,
302461,
302463,
303176,
303177,
448610,
},
["Flagquest Anger Kill"] = {
126425,
},
["Theramore Fire Bunny Visual A"] = {
126427,
},
["Flag Tracking for Hisek"] = {
126428,
},
["Bruma"] = {
126429,
126430,
126435,
},
["Theramore Fire Bunny Visual B"] = {
126431,
},
["Theramore Fire Bunny Visual C"] = {
126432,
},
["Campeão Tushui"] = {
126434,
},
["Campeão Huojin"] = {
126436,
},
["Gás Corrosivo"] = {
126437,
126441,
126442,
},
["Flag Tracking for Zarik"] = {
126438,
},
["Evocar Kor'ik"] = {
126439,
},
["Dread Wastes - Despawn All Summons & Update Auras"] = {
126446,
},
["Rastreamento de Hesik Limpo"] = {
126447,
},
["Sopro do Príncipe Negro"] = {
126448,
126716,
131808,
131809,
136204,
136205,
136206,
},
["Esmagar Revolta"] = {
126455,
},
["Perfurar Bruma"] = {
126457,
},
["Blingtron 4000"] = {
126459,
127129,
},
["Levante dos Pandarens"] = {
126460,
},
["Bigorna Termal"] = {
126462,
127131,
},
["Evocar Hisekk (Versão 2)"] = {
126464,
},
["Jaula Espiritual"] = {
126466,
126485,
126486,
126510,
},
["Energizar Mana"] = {
126467,
},
["Item - Proc Mana Energize"] = {
126468,
},
["Oprimir os Fracos"] = {
126471,
126479,
389788,
389806,
},
["Predação"] = {
126473,
126476,
447061,
447066,
447068,
447076,
447085,
447091,
447111,
447140,
447207,
447208,
447231,
455191,
459932,
459936,
465050,
},
["Congelamento Rápido"] = {
126478,
245518,
378901,
378906,
},
["Ver a Verdade"] = {
126481,
},
["Item - Attacks Proc Haste"] = {
126482,
},
["Páginas Levadas pelo Vento"] = {
126483,
},
["Theramore Embers Bunny Visual"] = {
126488,
},
["Item - Attack Crits Proc Agi"] = {
126490,
250075,
},
["Rope Visual"] = {
126493,
169304,
191279,
191283,
},
["Curruption of War Clean-up"] = {
126505,
},
["Corruption Within Clean Up (Despawn Zarik)"] = {
126506,
},
["Foguete de Kypário Esgotado"] = {
126507,
127138,
},
["Giramundo Geossíncrono"] = {
126508,
127139,
},
["Investida Kunchong"] = {
126512,
126515,
126517,
126518,
126560,
},
["Posição de Ataque"] = {
126513,
},
["Item - Attacks Proc Crit"] = {
126516,
},
["Lições do Mestre da Escuridão"] = {
126519,
250047,
},
["Gotejar Veneno"] = {
126523,
126527,
126529,
126574,
259146,
},
["Sha Fight 03 MASTER"] = {
126530,
},
["Restos Perpétuos"] = {
126546,
126547,
},
["Sha Birth 03"] = {
126548,
},
["Evocar Espírito do Ódio"] = {
126549,
126550,
},
["Item - Proc Agility"] = {
126552,
138700,
226990,
},
["Descer pela Corda"] = {
126553,
},
["Sininho de Vento Yaungol"] = {
126555,
},
["Investida Yaungol"] = {
126558,
},
["Garras Devastadoras"] = {
126561,
127601,
},
["Transformação de Garrosh"] = {
126562,
},
["Transformação de Varian"] = {
126564,
},
["Yaungol Wind Chime Cancel"] = {
126565,
},
["Evocar Familiar Arcano"] = {
126566,
126589,
161986,
296255,
},
["Evocar Familiar Fogoso"] = {
126569,
126587,
},
["Evocar Familiar Gelado"] = {
126570,
126586,
},
["Queimando!"] = {
126573,
266132,
293593,
312466,
},
["Evocar Piscina de Chamas"] = {
126575,
},
["Jarra em Chamas"] = {
126576,
},
["Inteligência Interior"] = {
126577,
},
["Conjurar Familiar"] = {
126578,
},
["Item - Periodics Proc Int"] = {
126579,
},
["Flecha de Fogo do Inferno"] = {
126581,
},
["Poder Inabalável"] = {
126582,
},
["Item - Proc Strength"] = {
126583,
138701,
138871,
148901,
},
["Teias Grudentas"] = {
126584,
434096,
436072,
436073,
436075,
439780,
},
["Segredos Arcanos"] = {
126588,
},
["Item - Heals Proc Int"] = {
126590,
},
["Flagquest Hatred Kill"] = {
126592,
},
["Cutelo da Precisão"] = {
126596,
},
["Estatueta de Senhor da Guerra de Jade"] = {
126597,
},
["Marca do Traidor"] = {
126598,
},
["Investida com Espada"] = {
126601,
},
["Pergaminho dos Ancestrais Reverenciados"] = {
126606,
},
["Quest - Townlong Steppes - Summon N Shado-Pan Trainee"] = {
126607,
},
["Quest - Townlong Steppes - Summon C Shado-Pan Trainee"] = {
126609,
},
["Urtigão"] = {
126615,
},
["Saltar para Longe"] = {
126617,
},
["Giro Garrevolta"] = {
126619,
126620,
},
["Perícia em Combate"] = {
126623,
},
["Quest - Townlong Steppes - Summon S Shado-Pan Trainee"] = {
126624,
},
["Impacto Odiado"] = {
126628,
},
["Redemoinho da Fúria"] = {
126632,
126633,
},
["Summon Event Bunny 01"] = {
126635,
},
["Summon Event Bunny 02"] = {
126637,
},
["Summon Event Bunny 03"] = {
126638,
},
["Item - Heals Proc Versatility"] = {
126641,
},
["Cosmetic Flame"] = {
126642,
126645,
},
["Estouro de Carroça de Guerra"] = {
126643,
},
["Intocável"] = {
126646,
295277,
295278,
},
["Item - Hits Proc Dodge"] = {
126647,
},
["Ataques Implacáveis"] = {
126649,
},
["Item - Hits Proc Critical Strike"] = {
126650,
},
["Trigger Hisek Farewell"] = {
126651,
},
["Chamar Enxameadores"] = {
126652,
},
["Cosmetic Visual"] = {
126653,
138274,
138275,
154273,
266070,
311345,
435564,
435572,
435583,
1225828,
},
["A Tocha da Força"] = {
126656,
},
["Diligência"] = {
126657,
193538,
193539,
318892,
339992,
374267,
1231608,
},
["Item - Hits Proc Haste"] = {
126658,
},
["Línguas Aceleradas"] = {
126659,
},
["Item - Spell Hits Proc Haste"] = {
126660,
138704,
},
["Warrior Charge Drop Fire Periodic"] = {
126661,
},
["Criar Cristal Ressoante"] = {
126662,
},
["Cuspe venenoso"] = {
126669,
258945,
},
["Evocar Wrathion - A"] = {
126670,
135794,
135805,
},
["Evocar Wrathion - H"] = {
126671,
135795,
135806,
},
["Evocar Cena Correta"] = {
126672,
173154,
},
["Evocar Tong"] = {
126673,
135793,
135803,
147322,
},
["Summon Main FX Bunny"] = {
126674,
126715,
},
["Pele Espinhosa"] = {
126675,
168041,
168491,
351897,
},
["Summon Rock FX Bunny"] = {
126676,
},
["Summon Flag - A"] = {
126677,
},
["Summon Flag - H"] = {
126678,
},
["Tong Segurando uma Bandeja"] = {
126680,
},
["Tong Segurando o Copo de Wrathion"] = {
126682,
},
["Wrathion Segura o Drink"] = {
126685,
},
["Efeito Pré-explosão do Globo"] = {
126686,
},
["Globe FX Spell 02"] = {
126688,
},
["Globe FX Spell Explosion"] = {
126689,
},
["Globe FX Rock Spell 01"] = {
126691,
},
["Globe FX Rock Spell 02"] = {
126692,
},
["Misc Event Spell 01"] = {
126693,
126711,
},
["Visual de Meteoros Vis Pequerruchos"] = {
126694,
},
["As Val'kyren"] = {
126695,
},
["Kill Credit and Cleanup"] = {
126698,
135792,
135802,
167842,
169319,
169472,
169746,
170199,
170590,
170610,
180336,
186593,
186787,
},
["Encantar Serpente"] = {
126709,
},
["Kill Chat Bunny"] = {
126710,
},
["Gatilho de Missão Cumprida"] = {
126712,
135808,
},
["Finale Spell Effects Scene"] = {
126713,
},
["Raio de Wrathion"] = {
126717,
},
["Power Spell FX"] = {
126718,
186630,
},
["Wisdom Spell FX"] = {
126719,
},
["Raio do Medo"] = {
126720,
},
["Spell FX State 01"] = {
126721,
},
["Spell FX State 02"] = {
126722,
},
["Lançamento de Feitiços de Wrathion"] = {
126723,
},
["Falando com Wrathion"] = {
126724,
},
["Sopro de Fogo de Wrathion"] = {
126725,
},
["Cleanup and Kill Credit"] = {
126726,
},
["Transformação de Wrathion"] = {
126729,
190882,
372334,
373043,
373342,
373397,
373399,
373400,
},
["Rapidez da Clareira"] = {
126730,
},
["Estandarte Saurok"] = {
126732,
},
["Molas Sinápticas"] = {
126734,
},
["Presença Encorajadora"] = {
126735,
},
["Detonar Todas as Bombas"] = {
126737,
},
["Presença do Guardião"] = {
126740,
207672,
},
["Guardado"] = {
126741,
},
["Impacto Venenoso"] = {
126742,
131979,
146606,
216510,
224459,
330640,
330641,
330642,
330643,
396475,
},
["Glifo dos Amigos Sombrios"] = {
126745,
126800,
},
["Marca dos Klaxxi"] = {
126749,
},
["Enxame Feérico"] = {
126753,
209749,
},
["Piscina de Chamas"] = {
126754,
},
["Buraco de Minhoca: Pandária"] = {
126755,
},
["Teleporte (DNT)"] = {
126756,
126757,
126758,
126759,
126760,
126761,
126762,
126763,
126764,
126765,
126766,
126767,
126768,
126769,
126770,
126771,
126772,
126773,
126774,
126775,
126776,
126777,
126778,
126779,
126780,
126781,
126782,
126783,
126784,
126785,
169523,
},
["Cutilada Lótus"] = {
126786,
},
["Lâminas dos Ungidos"] = {
126787,
126843,
},
["Ao pó voltarás: Concentração de Feitiço do Cadáver da Alta-inquisidora Cristalba"] = {
126789,
},
["Cuspe de Sha"] = {
126790,
126792,
130914,
},
["Ao pó voltarás: Evocar Alvo Anímico da Alta-inquisidora Cristalba"] = {
126791,
},
["Garra Pétrea"] = {
126793,
},
["Deflexão Sra'thik"] = {
126794,
},
["Ao pó voltarás: Míssil Espectral"] = {
126795,
},
["O Brilho"] = {
126796,
},
["Amigos Sombrios"] = {
126797,
},
["Golpe Talhante"] = {
126799,
136680,
},
["Ao pó voltarás: Evocar Inextinguível"] = {
126802,
},
["Abrir Jaula Kunchong"] = {
126803,
},
["Cantando"] = {
126804,
245524,
332343,
347182,
347183,
},
["Cosmetic - Arcane Blast (No Log - Impact Only)"] = {
126807,
},
["Desestimular"] = {
126808,
181697,
224507,
337107,
351907,
352492,
352891,
},
["Vontade Esmaecida"] = {
126809,
},
["Cena do Portal"] = {
126811,
},
["Limite de velocidade mínima 75%"] = {
126812,
},
["Vontade Quebrada"] = {
126813,
181702,
211020,
235891,
235946,
357160,
},
["Campo de Atenuação"] = {
126816,
407428,
},
["Statue Frozen Slam Prep"] = {
126817,
139778,
288983,
},
["Uivo Ensurdecedor"] = {
126818,
148029,
214431,
236594,
241347,
241348,
260409,
265534,
296523,
318995,
},
["Esmagamento de Jade"] = {
126822,
},
["Chamando Apoio Aéreo"] = {
126823,
},
["Rompimento Sônico"] = {
126825,
},
["Ao pó voltarás: Evocar Mão da Providência"] = {
126832,
},
["Create Statue Smash Area Trigger"] = {
126836,
140171,
},
["Senta a Pua!"] = {
126838,
},
["Ressonância Klaxxi"] = {
126841,
},
["Ambargésico"] = {
126842,
276888,
},
["Dança do Lótus"] = {
126844,
126847,
},
["Amostra de Seiva Imperial"] = {
126845,
},
["Placa-sangue Obstinada"] = {
126850,
},
["Manoplas do Comando de Batalha"] = {
126851,
},
["Loriga Ornamentada do Mestre"] = {
126852,
},
["Punhos de Guerra Forjados em Sangue"] = {
126853,
},
["Guarda-peito da Fé Ilimitada"] = {
126854,
},
["Manoplas da Devoção Infinita"] = {
126855,
},
["Tocha Bataari"] = {
126860,
126897,
126898,
126899,
},
["Evocar Ren Língua de Fogo"] = {
126861,
},
["Conquista da Laranja"] = {
126863,
},
["Impedir a Terra Queimada"] = {
126868,
},
["Ferro Fantasma Dobrado"] = {
126869,
},
["Create Speed Boost Area Trigger"] = {
126871,
},
["Sufocar"] = {
126872,
147853,
222183,
452733,
1250129,
1250130,
1250131,
1250132,
1250133,
},
["Mina de Feromônios"] = {
126873,
126875,
},
["Desativação Ousada"] = {
126874,
126878,
},
["Faíscas, etc."] = {
126879,
130213,
},
["Força do Granito"] = {
126880,
},
["O Poder do Rei Trovão"] = {
126881,
126883,
},
["Provocar Zangão"] = {
126882,
},
["Limpar Zangão"] = {
126884,
},
["Dragonete Mecânico Pandarênico"] = {
126885,
127135,
},
["Talho Lateral"] = {
126887,
},
["Quebra-asa"] = {
126889,
226794,
226796,
233229,
},
["Ensinamentos Ancestrais do Monastério"] = {
126890,
337172,
347553,
347572,
},
["Peregrinação Zen"] = {
126892,
194004,
194011,
200617,
239211,
293866,
},
["Zen Pilgrimage/Death Gate/Moonglade Storage Aura I"] = {
126893,
},
["Peregrinação Zen: Retornar"] = {
126895,
126896,
},
["Eu Posso Ter Um Ícone"] = {
126900,
},
["Dilaceração Mortal"] = {
126901,
},
["Investida Destrutiva"] = {
126905,
126906,
},
["Fúria da Sombra"] = {
126911,
126914,
126916,
224529,
224530,
},
["Chamado do Trovão"] = {
126913,
126915,
126917,
136789,
224523,
224524,
334564,
334566,
334568,
378241,
421740,
},
["Aguilhão Mental"] = {
126919,
145550,
154415,
157043,
171852,
175812,
194519,
194527,
201038,
201039,
204028,
235825,
},
["Escudo de Almas"] = {
126920,
},
["Égide do Guarda do Enxame"] = {
126926,
},
["Canto de Pássaro Dadivoso"] = {
126927,
},
["Carapaça"] = {
126928,
},
["Canção da Garça"] = {
126929,
126931,
},
["Encaixotar Artefato Restaurado"] = {
126935,
196451,
196452,
},
["Magia Recuperada"] = {
126936,
126940,
},
["Salva de Âmbar"] = {
126937,
126938,
126939,
126941,
},
["Taran Zhu Challenge Mode Credit"] = {
126942,
},
["Golpes Letais"] = {
126946,
126947,
310712,
311166,
311167,
311177,
311192,
311197,
311198,
311201,
455485,
},
["Strife+Peril Challenge Mode Credit"] = {
126948,
},
["Trial of the King Challenge Mode Credit"] = {
126952,
},
["Magnetita do Andarilho das Lendas"] = {
126956,
126993,
},
["Mapa do Andarilho das Lendas"] = {
126957,
126992,
},
["Toque de Nalak'sha"] = {
126958,
126966,
},
["Cordas da Rede"] = {
126964,
},
["Dádiva do Poder"] = {
126967,
126972,
126974,
212718,
1266972,
1279740,
1279753,
1290972,
1290973,
},
["Lamplighter Aura"] = {
126968,
126986,
},
["Fúria do Guardião"] = {
126970,
},
["Energia Bruta"] = {
126973,
},
["Jade Líquido"] = {
126975,
126976,
},
["Reconstrução Aprimorada"] = {
126978,
126980,
},
["Reconstrução Incompleta"] = {
126979,
},
["Reconstruindo"] = {
126985,
},
["Cerveja de Ella"] = {
126987,
127141,
},
["Garça de Origami"] = {
126988,
126990,
130918,
},
["Rã de Origami"] = {
126989,
126991,
130957,
},
["Carregando uma Lanterna do Festival"] = {
126998,
126999,
131104,
},
["Arremessar uma Lanterna do Festival"] = {
127000,
},
["Vortex Visibility"] = {
127005,
},
["Pipa de Yu'lon"] = {
127006,
127007,
},
["Pipa de Chi-ji"] = {
127008,
127009,
},
["Inscrição do Chifre do Boi"] = {
127012,
127019,
},
["Inscrição da Asa da Garça"] = {
127013,
127018,
},
["Inscrição da Garra do Tigre"] = {
127014,
127017,
},
["Inscrição da Presa do Tigre"] = {
127015,
127016,
},
["Pacote de Mantimentos"] = {
127025,
127026,
127027,
127028,
127029,
127030,
127031,
127032,
127033,
127034,
127035,
127036,
127037,
127038,
127039,
127040,
127041,
127042,
127043,
127044,
127045,
127046,
127047,
127049,
127050,
127051,
127052,
127053,
127054,
127055,
127056,
127057,
127058,
127059,
127060,
127061,
127062,
127063,
127064,
127065,
127066,
127067,
140087,
},
["Saco de Ingredientes"] = {
127068,
},
["Abrir Saco de Pêssegos Pandarênicos"] = {
127070,
},
["Abrir Saco de Pimenta do Reino"] = {
127071,
},
["Abrir Saco de Farinha de Arroz"] = {
127072,
},
["Abrir Saco de Carne Moída"] = {
127073,
},
["Abrir Saco de Bife de Tigre Cru"] = {
127074,
},
["Abrir Saco de Bifes de Mushan"] = {
127075,
},
["Abrir Saco de Carne Crua de Tartaruga"] = {
127076,
},
["Abrir Saco de Carne Crua de Caranguejo"] = {
127077,
},
["Abrir Saco de Peitos de Ave Selvagem"] = {
127078,
},
["Abrir Saco de Repolho Verde"] = {
127079,
},
["Abrir Saco de Cenouras Mordelícia"] = {
127080,
},
["Abrir Saco de Abóboras Mogus"] = {
127081,
},
["Abrir Saco de Cebolinhas"] = {
127082,
},
["Abrir Saco de Alho-poró de Florada Vermelha"] = {
127083,
},
["Abrir Saco de Ginseng"] = {
127084,
},
["Abrir Saco de Uvas-de-bruxa"] = {
127085,
},
["Abrir Saco de Abóbora Jade"] = {
127086,
},
["Abrir Saco de Melão Listrado"] = {
127087,
},
["Abrir Saco de Nabo Rosa"] = {
127088,
},
["Abrir Saco de Nabos Brancos"] = {
127089,
},
["Abrir Saco de Arroz"] = {
127090,
},
["Abrir Saco de Leite de Iaque"] = {
127091,
},
["Abrir Saco de Molho de Soja Centenário"] = {
127092,
},
["Abrir Saco de Macarrão Instantâneo"] = {
127093,
},
["Abrir Saco de Piramboias de Jade"] = {
127094,
},
["Abrir Saco de Camarões-grilo Gigantes"] = {
127095,
},
["Abrir Saco de Salmão Imperial"] = {
127096,
},
["Abrir Saco de Mandarins Vermelhos"] = {
127097,
},
["Abrir Saco de Gourami-tigre"] = {
127098,
},
["Abrir Saco de Peixes-zebra"] = {
127099,
},
["Abrir Saco de Polvos dos Recifes"] = {
127100,
},
["Abrir Saco de Peixes-espátula de Krasarang"] = {
127101,
},
["Abrir Saco de Carpa Dourada"] = {
127102,
},
["Abrir Saco de Carne de Peito Macia"] = {
127103,
},
["Abrir Saco de Bifes de Contrafilé"] = {
127104,
},
["Abrir Saco de Peixe-espinho"] = {
127105,
},
["Abrir Saco de Carne de Torniquete"] = {
127106,
},
["Abrir Saco de Cogumelo-agulha"] = {
127107,
},
["Abrir Saco de Casulos de Bicho-da-seda"] = {
127108,
},
["Abrir Saco de Feijão Vermelho"] = {
127109,
},
["Abrir Saco de Ovos Caipiras"] = {
127110,
},
["Setas de Ferro Fantasma"] = {
127113,
},
["Pólvora Altamente Explosiva"] = {
127114,
},
["Armadura Retinal Leve"] = {
127117,
},
["Armadura Retinal Ágil"] = {
127118,
},
["Armadura Retinal Camuflada"] = {
127119,
},
["Armadura Retinal Mortal"] = {
127120,
},
["Armadura Retinal Energizada"] = {
127121,
},
["Armadura Retinal Reforçada"] = {
127122,
127123,
},
["Óculos de Perfurar Bruma"] = {
127130,
},
["Gerador de Buraco de Minhoca: Pandária"] = {
127132,
},
["Dragonete de Ferro Fantasma"] = {
127134,
},
["Rifle de Francoatirador de Trílio"] = {
127137,
},
["Barril do Mestre Cervejeiro Honorário"] = {
127145,
136280,
136281,
136285,
136288,
136290,
136291,
305690,
},
["Treino de Brincar de Pegar!"] = {
127152,
},
["Serpente das Nuvens de Ônix"] = {
127154,
},
["Serpente das Nuvens Carmesim"] = {
127156,
},
["Serpente das Nuvens de Ônix Celestial"] = {
127158,
},
["Desorientação"] = {
127159,
156266,
},
["Teleporte para Fora do Lago"] = {
127160,
},
["Serpente das Nuvens Carmesim Celestial"] = {
127161,
},
["Serpente das Nuvens Dourada Celestial"] = {
127164,
},
["Yu'lei, Irmã de Jade"] = {
127165,
},
["Serpente das Nuvens Lazúli Celestial"] = {
127169,
},
["Serpente das Nuvens Astral"] = {
127170,
},
["Reputação no Esconderijo Guo-Lai Antigo"] = {
127172,
},
["Unlocking Ancient Guo-Lai Cache"] = {
127173,
},
["Garça Lazúli de Montaria"] = {
127174,
},
["Eu tem bomba!"] = {
127175,
127226,
127231,
127232,
127235,
127242,
},
["Garça Dourada de Montaria"] = {
127176,
},
["Garça de Montaria Régia"] = {
127177,
},
["Garça Selvagem de Montaria"] = {
127178,
},
["Garça Albina de Montaria"] = {
127180,
},
["Golpe Compressor"] = {
127189,
158664,
319380,
335308,
355063,
},
["Lembrança do Sr. Castiga"] = {
127196,
127205,
127206,
127207,
129571,
},
["Iaque de Montaria Negro"] = {
127209,
},
["Modesto Iaque da Expedição"] = {
127213,
},
["Iaque de Montaria Cinzento"] = {
127216,
},
["Iaque de Montaria Loiro"] = {
127220,
},
["Visões da Loucura"] = {
127230,
273949,
273950,
273951,
274004,
274016,
274052,
1282609,
},
["Libertar Filhotes"] = {
127233,
234639,
},
["Fatal Blow Trigger"] = {
127234,
},
["[PH] Mogu Pain Barrier"] = {
127237,
},
["Kidnapped Puppy Cosmetic"] = {
127238,
127239,
127240,
127241,
},
["Evocar Guerreiro de Terracota"] = {
127247,
},
["Conhecimento Ancestral"] = {
127250,
221646,
221648,
237949,
237952,
},
["Vórtice de Raios"] = {
127251,
189063,
},
["Varredura de Raio"] = {
127253,
},
["Ruína de Jade"] = {
127258,
},
["Pisada de Jade"] = {
127259,
},
["Vínculo Pétreo"] = {
127261,
337412,
337465,
337467,
},
["Aplicações de Dor"] = {
127262,
},
["Ritual Ancestral"] = {
127263,
129861,
334280,
341387,
},
["Dor"] = {
127264,
185244,
187724,
249194,
350766,
},
["Evocar Redemoinho de Lâminas"] = {
127265,
},
["Frenesi Eterno"] = {
127269,
},
["Terapia de Choque"] = {
127270,
},
["Caminhante das Águas Carmesim"] = {
127271,
},
["Caminhante das Águas Laranja"] = {
127272,
},
["Caminhante das Águas de Jade"] = {
127274,
},
["Marcado para Execução"] = {
127275,
1263355,
},
["[PH] Mogu Pain Barrier Periodic"] = {
127277,
},
["Caminhante das Águas Dourado"] = {
127278,
},
["Escolher Alvo para Terapia de Choque"] = {
127279,
},
["Aguilhão Linguavil"] = {
127280,
},
["Mágica Roubada"] = {
127281,
},
["Liberar Tornado"] = {
127282,
},
["Frenesi da Tempestade"] = {
127283,
399052,
399053,
462695,
},
["Crescimento Simbiótico"] = {
127284,
129712,
129713,
129714,
129715,
129716,
129717,
129718,
129719,
129720,
129721,
},
["Água Brilhante"] = {
127285,
},
["Tartalisca-dragão Negra"] = {
127286,
},
["Tartalisca-dragão Azul"] = {
127287,
},
["Tartalisca-dragão Castanha"] = {
127288,
},
["Tartalisca-dragão Roxa"] = {
127289,
},
["Tartalisca-dragão Vermelha"] = {
127290,
},
["Gotícula"] = {
127291,
},
["Lente d'Água"] = {
127292,
196963,
},
["Grande Tartalisca-dragão Verde"] = {
127293,
},
["Choque do Andarilhos das Lendas"] = {
127294,
},
["Grande Tartalisca-dragão Negra"] = {
127295,
},
["Spawn Flash 1"] = {
127296,
},
["Spawn Flash 2"] = {
127297,
},
["Spawn Flash 3"] = {
127298,
},
["Força Implacável"] = {
127299,
298407,
298409,
298444,
298445,
298448,
298449,
298450,
299375,
299377,
302917,
302932,
304038,
},
["RP Event Spell 04"] = {
127300,
},
["RP Event Spell 05"] = {
127301,
},
["Grande Tartalisca-dragão Azul"] = {
127302,
},
["Focus State Cosmetic - Initial Inactive State"] = {
127303,
},
["Focus State Cosmetic - Damaged State"] = {
127304,
},
["Focus State Cosmetic - Activate State"] = {
127305,
},
["Focus State Cosmetic"] = {
127306,
127307,
},
["Grande Tartalisca-dragão Castanha"] = {
127308,
},
["Berloque Afanado"] = {
127309,
127312,
127317,
},
["Grande Tartalisca-dragão Roxa"] = {
127310,
},
["Evocar Salyin Batedor da Guerra"] = {
127311,
},
["Grito de Guerra de Salyin"] = {
127313,
129867,
129868,
},
["Imagem do Espelho do Céu"] = {
127315,
129803,
},
["Rapidez da Natureza"] = {
127316,
132158,
378081,
448898,
},
["Brisa Suave"] = {
127318,
129659,
185224,
185227,
},
["Espírito do Vale"] = {
127319,
},
["Banana Mágica"] = {
127320,
129618,
129620,
},
["Oferenda de Paz"] = {
127322,
},
["Explosão da Praia"] = {
127323,
130157,
130158,
},
["Evocar Wikky Prestativo"] = {
127325,
130195,
},
["Evocar Filhotes de Boca-do-inferno"] = {
127326,
},
["Trigger Scenario Achievement 01"] = {
127327,
},
["Véu dos Wu Kao"] = {
127330,
},
["Onda de Dor"] = {
127332,
363539,
1248191,
},
["Evocar Onda de Dor"] = {
127334,
},
["Estouro do Sha"] = {
127335,
127707,
128017,
128200,
131532,
131580,
131584,
},
["Vórtice do Sha"] = {
127336,
146024,
146029,
146034,
146037,
149142,
149220,
149221,
},
["Acordar Vestígios de Ódio"] = {
127338,
},
["Sha da Lança"] = {
127339,
},
["Fixação Furiosa"] = {
127340,
},
["Anomalia Catastrófica"] = {
127341,
132256,
},
["Poça de Bile"] = {
127343,
156351,
156352,
156355,
156356,
157537,
1277043,
1277045,
1277049,
},
["Detonador de Cadáver"] = {
127344,
},
["Rede de Segurança"] = {
127345,
127346,
127347,
127348,
174945,
203801,
203805,
203806,
246002,
246003,
246004,
246321,
255772,
256532,
320568,
321206,
329584,
334613,
343472,
},
["Névoas Venenosas"] = {
127349,
127350,
146996,
},
["Mestre das Marionetes"] = {
127351,
127355,
127811,
127822,
142701,
},
["Defesa em Falange"] = {
127352,
274834,
},
["Pergaminho Explosivo"] = {
127353,
127371,
127381,
},
["Pedra do Caminhante das Águas"] = {
127354,
},
["Busque e Destrua"] = {
127356,
127357,
127358,
127359,
127859,
127860,
127861,
},
["Força Medonha"] = {
127360,
131174,
},
["Tentáculos de Energia Agarradiços"] = {
127362,
127364,
127366,
127367,
127369,
129724,
},
["Sabedoria Medonha"] = {
127365,
},
["Rapidez Medonha"] = {
127368,
},
["Chuva de sangue"] = {
127370,
},
["Soro Instável"] = {
127372,
127373,
127767,
170308,
170320,
170336,
},
["Salto em Rampa"] = {
127374,
},
["Rei da Velocidade"] = {
127375,
127376,
},
["Pintura Encomendada"] = {
127378,
128924,
},
["Filhos da Tumba"] = {
127379,
127794,
127795,
131324,
},
["Lucidez Silenciosa"] = {
127382,
},
["Escolher Alguém para Curar"] = {
127383,
},
["Pergaminho Energizante"] = {
127384,
127392,
},
["Área das Lâminas do Ringue da Sobrevivência"] = {
127385,
},
["Barra de Energia das Lâminas do Ringue da Sobrevivência"] = {
127386,
},
["Survival Ring Blades Success Credit"] = {
127387,
},
["Área do Trovão do Ringue da Sobrevivência"] = {
127388,
},
["Barra de Energia do Trovão do Ringue da Sobrevivência"] = {
127389,
},
["Survival Ring Thunder Success Credit"] = {
127390,
},
["Disco de Jade Entalhado"] = {
127391,
128925,
},
["Espadas Rodopiantes"] = {
127393,
127693,
127694,
},
["Bola Quicante"] = {
127394,
127696,
},
["Explosivo Shado-Pan"] = {
127396,
},
["Bomba de Fragmentação de Efeito Retardado"] = {
127397,
127851,
},
["Quebrar Jaula Mantídea"] = {
127400,
},
["Pergaminho Flamejante"] = {
127401,
},
["Jaula Mantídea Quebrada"] = {
127402,
},
["Lança Dourada"] = {
127404,
},
["Conquista do Barril Furado"] = {
127406,
},
["Conquista Não Derramareis Mal Algum"] = {
127407,
},
["Arremessar Fogo"] = {
127409,
141403,
141405,
},
["Conquista Não Balance o Barril"] = {
127410,
},
["Conquista Grupo dos Seis"] = {
127411,
},
["Chamado Primevo"] = {
127414,
},
["Arrombar Porta"] = {
127417,
127418,
127419,
127420,
127421,
313978,
314003,
1257218,
1257219,
},
["Aura of Frenzied Assault"] = {
127423,
},
["Golpe Forçoso"] = {
127425,
},
["Armadilha de Flecha"] = {
127426,
127473,
127478,
220147,
298295,
298297,
},
["Chute de Canela"] = {
127434,
332394,
},
["Rastro de Basilisco"] = {
127439,
127440,
},
["Rastro de Caminhante das Águas"] = {
127441,
127442,
},
["Rastro de Pernalta do Charco"] = {
127443,
127444,
},
["Rastro de Garça"] = {
127445,
127446,
},
["Rastro de Porco-espinho"] = {
127448,
127449,
},
["Rastro de Quílen"] = {
127451,
127452,
},
["Rastro de Bode"] = {
127454,
127455,
},
["Rastro de Tartalisca-dragão"] = {
127458,
127459,
},
["Rastro de Tigre Siberiano"] = {
127460,
127461,
},
["Força de Jade"] = {
127462,
},
["Evocar Martar"] = {
127464,
},
["Magia Ancestral"] = {
127466,
},
["Consumido pelo Ódio"] = {
127470,
128813,
},
["Liberar Ódio"] = {
127474,
},
["Tinta Encarnada"] = {
127475,
128926,
},
["Lâminas Giratórias do Chefe"] = {
127476,
127477,
},
["Armadura Frontal"] = {
127479,
131421,
},
["Monumento Entalhado"] = {
127481,
128928,
},
["Torturar a Mente"] = {
127483,
},
["Sucumbir às Sombras"] = {
127484,
},
["Energização de Sombra"] = {
127485,
127486,
170579,
},
["Chuva de Sombras"] = {
127487,
127488,
},
["Presença de Comando"] = {
127489,
127490,
127491,
},
["Eco de Zor'lok"] = {
127496,
127541,
127542,
127543,
127544,
130297,
130298,
136208,
},
["Blindagem de Kyparita"] = {
127500,
},
["Quest - Kun-Lai Summit - Despawn Farmhands"] = {
127501,
132964,
},
["Air Totem Transform"] = {
127503,
152821,
},
["Granada Experimental de Korven"] = {
127506,
},
["Luta de Faca Hozen"] = {
127509,
127510,
},
["Army Transform"] = {
127517,
},
["Banana Boat"] = {
127520,
127523,
},
["Spiked Ghoul Transform"] = {
127525,
},
["Super Zombie Transform"] = {
127526,
},
["Skeleton Transform"] = {
127527,
147157,
},
["Northrend Skeleton Transform"] = {
127528,
},
["Assento de Passageiro do Iaque B"] = {
127532,
},
["Fleshbeast Transform"] = {
127533,
},
["Geist Transform"] = {
127534,
},
["Lightning Trap Barker (TEST)"] = {
127537,
},
["Assento de Passageiro do Iaque A"] = {
127539,
},
["Ecoando"] = {
127545,
},
["Munificência"] = {
127549,
},
["Destino Compartilhado"] = {
127557,
179907,
179908,
179909,
179910,
179914,
179924,
181085,
185053,
187859,
387467,
387471,
387477,
449704,
450591,
450593,
450630,
1226830,
1226842,
},
["De Bunda no Chão!"] = {
127558,
245008,
},
["Frenesi da Banana"] = {
127559,
},
["Golpes Frenéticos"] = {
127560,
127561,
140148,
150380,
150382,
173897,
258398,
294029,
1217377,
},
["Mogu Runes (Pitch Forward 120) DNT"] = {
127566,
},
["Mogu Runes (Pitch Forward 180) DNT"] = {
127567,
},
["Rebrilhante"] = {
127569,
},
["Sussurro dos Espíritos"] = {
127570,
177592,
},
["Karma"] = {
127572,
},
["Item - Healing Proc Spellpower"] = {
127573,
},
["Perfeição"] = {
127575,
},
["Remover Cortina de Fumaça"] = {
127576,
},
["Palavra Final"] = {
127577,
319286,
},
["Mascote Garça"] = {
127579,
},
["Mascote Porco-espinho"] = {
127580,
},
["Mascote Caminhante das Águas"] = {
127581,
},
["Mascote Quílen"] = {
127582,
},
["Mascote Bode"] = {
127583,
},
["Mascote Basilisco"] = {
127584,
},
["Suicídio do Sha"] = {
127585,
},
["Defender a Linha"] = {
127586,
127587,
325070,
325374,
325601,
325612,
325613,
},
["Perturbar Bulbo de Esporo Mortal"] = {
127588,
},
["Sha of Anger Skybox"] = {
127589,
127592,
},
["Abrir Bulbo de Esporo Mortal"] = {
127593,
},
["Corda Direita"] = {
127594,
},
["Ancestral Brewmaster Cosmetic (Male Pandaren)"] = {
127600,
},
["Congelar Elmo de Batalha"] = {
127602,
},
["Only Hover Idle [DNT]"] = {
127603,
},
["Activate Mogu Runes [DNT]"] = {
127605,
},
["Bulbo de Esporo Mortal"] = {
127606,
},
["Proteção do Shao-Tien"] = {
127607,
},
["Ícone de Equipamento"] = {
127610,
},
["Cancelar Troca de Hub da Horda"] = {
127613,
},
["Troca de Hub da Horda Completa"] = {
127614,
},
["Alive Aura - Refresh (DNT)"] = {
127615,
},
["Dead Aura - Refresh (DNT)"] = {
127616,
},
["Bulbo de Esporo Mortal: Evocar Sha"] = {
127617,
},
["Esfacelado"] = {
127619,
},
["Marcador Vermelho de Ativação da Estátua da Runa Mogu"] = {
127624,
},
["Forcecast See Totems"] = {
127633,
},
["Escravizador de Almas"] = {
127640,
},
["Base de Âmbar Estilhaçada"] = {
127641,
128831,
},
["Míssil do Pavio da Alma"] = {
127642,
},
["Lançamento Reverso do Míssil do Pavio da Alma"] = {
127644,
},
["Doença do Âmbar"] = {
127646,
},
["Temporizador de Atraso"] = {
127651,
127656,
},
["Surgimento do Sha"] = {
127653,
},
["Atraso do Ódio"] = {
127660,
127661,
},
["Olhar do Assassino"] = {
127662,
},
["Fumaça Vermelha Wu Kao"] = {
127664,
},
["Fumaça Evasiva Wu Kao"] = {
127669,
},
["Forcecast Timer Delay"] = {
127670,
127671,
},
["Cage Capture Blackout Aura"] = {
127675,
128310,
},
["Forçar Apagão"] = {
127677,
},
["Create Statue Aggro Area Trigger"] = {
127686,
},
["Estremecimento da Câmera no Pré-lançamento de Evocar Sha"] = {
127689,
},
["Create Twirling Blade Area Trigger"] = {
127695,
},
["Tanking Proc Trinket"] = {
127697,
},
["Ódio Atrasado"] = {
127698,
},
["Frost Visual"] = {
127700,
215533,
},
["Terracotta Army Force Into Arena Spell"] = {
127708,
127712,
},
["Borrifo de Veneno"] = {
127714,
172727,
173052,
178123,
178125,
202411,
202414,
310245,
1225921,
1225955,
1226031,
1226120,
1226139,
1247395,
1247396,
1264265,
1264303,
1271339,
1288115,
1300351,
},
["Bomba de Melancia"] = {
127721,
128519,
128520,
},
["Coberto de Melancia"] = {
127723,
},
["Sha Corruption"] = {
127731,
},
["Cosmetic Lightning Spell"] = {
127732,
},
["Generic - 3 Sec. Dummy Aura (Self)"] = {
127736,
},
["Esfera de Maldição"] = {
127737,
127741,
},
["Inoculação da Matriarca"] = {
127742,
},
["Cosmetic Breakdown Spell"] = {
127743,
},
["Evocar Escorpídeo"] = {
127745,
127747,
127748,
127749,
127750,
127751,
127752,
127753,
},
["Evocar Matriarcas dos Escorpídeos"] = {
127746,
},
["Encantar Criatura da Floresta"] = {
127757,
},
["Console Quebrado"] = {
127760,
},
["Jump to Boss Fight Position [DNT]"] = {
127761,
},
["Conquistas de Feitiço"] = {
127762,
},
["Infinite Energy Spawn"] = {
127764,
},
["Infinite Energy Summon"] = {
127765,
},
["Energia do Kafa Grãofino"] = {
127770,
},
["Aclimatação"] = {
127773,
373926,
},
["Mist Visual"] = {
127774,
},
["Character Procedural Effect Bug"] = {
127775,
},
["Force Cast Target to General Trigger on Summoned Wu-Peng"] = {
127779,
},
["Spawn Flash 3 Periodic"] = {
127781,
},
["Cura do Festival da Cerveja da Lua"] = {
127782,
},
["Spawn Flash 2 Periodic"] = {
127783,
},
["Bolo Grômulo"] = {
127784,
127843,
},
["Spawn Flash 1 Periodic"] = {
127785,
},
["Cerveja de Verão do Cevada Flamejante"] = {
127787,
127788,
127791,
127844,
128444,
},
["Barril de Verão do Cevada Flamejante"] = {
127789,
},
["Infinite Energy Transform"] = {
127790,
},
["Nabo Laranja Pintado"] = {
127792,
127821,
},
["Barril Reserva de Furor Ébrio"] = {
127793,
},
["Salto de Ferro"] = {
127798,
180885,
180888,
180889,
},
["Bug do Animkit do Jeremy"] = {
127799,
},
["Saco de Pancadas de Nabo"] = {
127800,
},
["Compostagem"] = {
127801,
},
["Arma de Tinta para Nabo"] = {
127803,
},
["Forma de Jade"] = {
127804,
},
["Elegon Spawn Cosmetic"] = {
127808,
},
["Serpentinha Trovejante"] = {
127813,
},
["Grilo Cantador"] = {
127815,
},
["Garcinha de Jade"] = {
127816,
},
["Evocar Veículo do Clube do Rolamento, Grande Muralha"] = {
127817,
},
["Nabo Pintado"] = {
127819,
127820,
128521,
128522,
},
["Determinação de Carregador"] = {
127825,
},
["Equipar Marmota Portátil"] = {
127826,
},
["Marmota Portátil"] = {
127829,
},
["Chutar Marmota"] = {
127831,
127832,
127849,
131259,
133300,
},
["Taxidermia"] = {
127833,
},
["Gancho Sônico"] = {
127840,
127867,
127869,
},
["Revive Pets - Pet Heal Visual"] = {
127841,
},
["Psycho Mantid: Summon Lann"] = {
127845,
},
["Bônus de Medo"] = {
127846,
},
["Cevada Flamejante Light"] = {
127848,
},
["Thaumaturgist's Aura"] = {
127850,
},
["Hozu Party Hat 2"] = {
127852,
},
["Hozu Party Hat 3"] = {
127853,
},
["Hozu Party Hat 4"] = {
127854,
},
["Barril Explosivo"] = {
127858,
128274,
142262,
146981,
149330,
149338,
156283,
214326,
222667,
246893,
325153,
388867,
1232846,
},
["Barril Chutável"] = {
127863,
127864,
},
["Flying Kick Dummy"] = {
127866,
},
["Barril Volátil"] = {
127868,
187308,
187309,
288240,
463218,
463220,
463223,
1232751,
},
["Escarradeira de Shushen"] = {
127871,
127874,
},
["Borrowed Time (DND)"] = {
127873,
},
["Movimento na Barriga"] = {
127881,
},
["Delícia contorcente"] = {
127882,
},
["Marmota Classuda"] = {
127888,
},
["1001 Agulhas"] = {
127889,
},
["Preserved in Amber: Tik Dies"] = {
127892,
},
["Preserved in Amber: Phase Transition"] = {
127893,
},
["Aura Sônica"] = {
127898,
},
["Preserved in Amber: Kil'ruk Waken 01"] = {
127899,
},
["Olhar Calcinante de Fedô"] = {
127902,
127978,
127979,
127980,
127981,
127982,
127983,
127984,
127985,
127986,
127988,
127989,
127990,
127991,
127993,
128018,
128024,
128054,
},
["Olhar Concentrado"] = {
127903,
127912,
127916,
127921,
127994,
127995,
127996,
127997,
127998,
127999,
128000,
128001,
128002,
128004,
128005,
128007,
128008,
128009,
139340,
139344,
139345,
139347,
139532,
198006,
204996,
321384,
336068,
},
["Estado do Âmbar Estilhaçado"] = {
127904,
},
["Preserved in Amber: Objective Effect"] = {
127906,
},
["Fosforescência"] = {
127907,
127913,
},
["Voz da Imperatriz"] = {
127908,
},
["Lâmina Esmagadora"] = {
127909,
},
["Kil'ruk Visual State"] = {
127911,
},
["Explosão de Bicho: Osso"] = {
127917,
},
["Procurando o pai: Evocar Ku-Yao"] = {
127918,
},
["Explosão de Bicho: Carne"] = {
127919,
},
["Explosão de Bicho: Carne Ensanguentada"] = {
127920,
},
["Ondas Concussivas"] = {
127922,
},
["Ataque de Cauda"] = {
127935,
405971,
},
["Hunter Fireworks Red Streak (DND)"] = {
127936,
},
["Hunter Fireworks Roman Candle (DND)"] = {
127937,
},
["Torrente de Ventania"] = {
127948,
127950,
},
["Hunter Fireworks Yellow Rose (DND)"] = {
127951,
},
["Corrupção Jiao"] = {
127954,
},
["Gekkan Challenge Mode Credit"] = {
127958,
},
["Retornar à Guarnição do Sol Poente"] = {
127960,
},
["Hunter Fireworks Blue Dots (DND)"] = {
127961,
},
["Lançamento de Evocar Guia"] = {
127964,
},
["Forçar Lançamento de Evocar Guia"] = {
127965,
},
["Pegando o jeito"] = {
127966,
},
["Evocar Ku-Yao"] = {
127969,
},
["Estado da Criocâmara Mantídea"] = {
127970,
},
["Roll Course Start Blackout Aura"] = {
127971,
},
["Mordida Sangrenta"] = {
127987,
128013,
166347,
166348,
330443,
330445,
367481,
384136,
396654,
473067,
},
["Louco por Sangue"] = {
127992,
128006,
},
["Teleporte para Recrutador"] = {
128003,
},
["Peguei uma!"] = {
128010,
},
["Salto pela Fenda"] = {
128019,
},
["Roll Course End Blackout Aura"] = {
128020,
},
["Talho Medonho"] = {
128022,
276876,
1257920,
},
["Subsistência Simbiótica"] = {
128023,
},
["Garra Medonha"] = {
128026,
},
["Summon Dream Brew Bunny"] = {
128029,
},
["Golpe Imperial"] = {
128031,
},
["Cuspe de Resina"] = {
128032,
},
["Renomear Diabrete Vil"] = {
128036,
},
["Cancelar Troca de Hub da Aliança"] = {
128037,
},
["Renomear Senhor do Caos"] = {
128038,
},
["Renomear Shivarra"] = {
128039,
},
["Cena de Troca de Hub da Aliança Completada"] = {
128040,
},
["Renomear Observador"] = {
128041,
},
["Renomear Guardião Colérico"] = {
128042,
},
["Golpes Rápidos"] = {
128046,
128047,
424161,
},
["Create Gap Jump Area Trigger"] = {
128048,
},
["Nevoeiro Negro"] = {
128049,
},
["Olhar Perfurante"] = {
128056,
183135,
297003,
297053,
297057,
300768,
300784,
300785,
336497,
},
["Despawn Trigger"] = {
128058,
},
["Forçar Lançamento de Cerveja Água na Boca"] = {
128060,
},
["Muco e Bile"] = {
128061,
128063,
},
["Create Tar Pool Area Trigger"] = {
128062,
},
["Veneno Lancinante"] = {
128064,
257892,
257893,
275836,
},
["Poço de Piche!"] = {
128065,
},
["Inhaca"] = {
128066,
128083,
331462,
},
["Quebra-chão"] = {
128067,
389113,
389117,
389133,
},
["Preserved in Amber: Kil'ruk Waken 02"] = {
128068,
},
["The Klaxxi Council: Kil'ruk Taxi Ride Aura"] = {
128069,
},
["Bile Medonha"] = {
128075,
128076,
},
["Teia Medonha"] = {
128079,
},
["Teia da Aranha"] = {
128082,
128084,
},
["Bomba Química de Proximidade"] = {
128086,
},
["Mordisco Feroz"] = {
128087,
},
["AdE Imune"] = {
128095,
},
["Gás do Brejo"] = {
128101,
128102,
154612,
154613,
154615,
},
["Toxina Venenosa"] = {
128103,
},
["Chamado dos Céus"] = {
128105,
},
["Erguer Terra"] = {
128107,
128116,
128117,
128121,
128125,
},
["Açoite do Pântano"] = {
128108,
},
["Giro de Cabeça"] = {
128114,
},
["Investida Mushan"] = {
128118,
128119,
},
["Ajuste Sônico"] = {
128120,
},
["Alterações Cirúrgicas"] = {
128122,
129023,
129027,
},
["Charco"] = {
128124,
},
["Raise Earth Targeting"] = {
128126,
128127,
},
["Lamaçal"] = {
128128,
128129,
316075,
316078,
316497,
316498,
},
["Sussurros Sônicos"] = {
128133,
},
["Kaz'tik Exit Trigger"] = {
128138,
},
["Kaz'tik Exit Force Cast"] = {
128139,
},
["Listar Missão de Limpar o Portão"] = {
128140,
},
["Lightning Pool Primer Aura"] = {
128147,
},
["Campo de Sombra"] = {
128148,
128149,
128154,
},
["Concha de Gokk'lok"] = {
128150,
128151,
128152,
},
["Estado do Conselho Klaxxi"] = {
128155,
},
["Visão Mental Klaxxi"] = {
128160,
},
["Trigger Shou Gossip"] = {
128161,
},
["Ativar Cristal Ressoante Zan'thik"] = {
128162,
},
["Carregando Balde"] = {
128164,
239387,
239397,
272333,
1239523,
},
["Árvore Memorial"] = {
128165,
},
["Semente do Desespero"] = {
128166,
},
["Armadilha de Kunchong"] = {
128167,
128172,
},
["Vazio do Desespero"] = {
128170,
},
["Jogar Bola de Neve"] = {
128173,
175261,
175262,
385143,
},
["Hatred Sha Aura"] = {
128175,
},
["Balde de Comida de Cachorro Suculenta"] = {
128176,
128179,
},
["Gema Espiritual Shan'ze"] = {
128178,
},
["Totem da Harmonia"] = {
128180,
},
["Quest - Knockdown"] = {
128183,
},
["Alimente a fera"] = {
128185,
},
["Promessas douradas: Lançamento"] = {
128186,
},
["Circular Alvo"] = {
128187,
},
["Nibbler Cosmetic"] = {
128188,
},
["Evocar Dardejante"] = {
128189,
},
["Nurong's Gun Player Visual Aura"] = {
128190,
},
["Disparo da Arma de Nurong"] = {
128191,
},
["Como Vim Parar Aqui?"] = {
128197,
},
["Ímpeto de Pulo da Reentrada na Cervejaria"] = {
128198,
},
["Evocar Sha Pequeno"] = {
128204,
134679,
},
["Diálogo 1 do Sobrinho Prego Torto"] = {
128208,
},
["Force Cast 1"] = {
128209,
},
["Impulso Triunfante"] = {
128211,
139803,
},
["Poshaído"] = {
128212,
},
["Trigger Instruction"] = {
128214,
},
["Dodge Test"] = {
128215,
},
["See Invis: Sha of Hatred Completion"] = {
128221,
},
["Sha of Hatred Invis/Phase"] = {
128223,
},
["Staying Connected Clean-Up"] = {
128226,
},
["Fogos de Artifício do Coração da Serpente"] = {
128227,
128262,
146641,
},
["Fogos de Artifício da Grande Celebração"] = {
128228,
128261,
146642,
},
["Fogos de Artifício Celestiais"] = {
128229,
128260,
146640,
1246888,
},
["Quest - Dread Wastes - Dreadspore Bulb Script Effect"] = {
128230,
},
["Unstable Energy Idle Cosmetic"] = {
128234,
128235,
},
["[DNT] Periodically Drop Bombs"] = {
128241,
},
["Cosmetic Wheat Brew Spawn"] = {
128242,
},
["Cosmetic Medium Brew Spawn"] = {
128243,
},
["Cosmetic Dark Brew Spawn"] = {
128244,
},
["Fermentar o Trigo Final Principal"] = {
128253,
},
["Efeito de Trigo do Final da Brassagem"] = {
128254,
},
["Fermentação Final Média Principal"] = {
128255,
},
["Efeito Médio de Fermentação Final"] = {
128256,
},
["Fermentação Final Escura Principal"] = {
128257,
},
["Efeito Escuro de Fermentação Final"] = {
128258,
},
["Cosmetic - Channel Omni, Orange"] = {
128263,
},
["Cosmetic - Channel Omni, Blue"] = {
128264,
},
["Cosmetic - Channel Omni, Red"] = {
128265,
},
["Sik'vess Door Opening Aura"] = {
128266,
},
["Terror"] = {
128268,
242391,
},
["Animkit de Festa de Dança"] = {
128271,
},
["Pulo do Tigre"] = {
128272,
128273,
},
["Cremar"] = {
128275,
201079,
257200,
268811,
351649,
470203,
470356,
},
["Mutação"] = {
128276,
128284,
136178,
143336,
143337,
184894,
187153,
310092,
310118,
310119,
310120,
},
["Pulo do Filhote"] = {
128277,
},
["[DNT] Explosion"] = {
128280,
411297,
413199,
413439,
414291,
428774,
439521,
},
["Impaciência Terrível"] = {
128282,
128803,
},
["Consumir Duende"] = {
128283,
},
["Efeito de Patinação no Gelo"] = {
128285,
128976,
},
["Corrente de Arma de Aço Vivo"] = {
128286,
131929,
},
["Pavor Devastador"] = {
128287,
204729,
204731,
},
["Conquista Matar Guarda Pétrea"] = {
128288,
},
["Piquenique Pandarênico"] = {
128289,
128321,
},
["Cervejita Galerosa"] = {
128290,
},
["Impulso Ansioso"] = {
128291,
},
["Águas da Vida"] = {
128292,
},
["Mantídeo Potencializado pelo Sha"] = {
128293,
},
["Cerveja Triplamente Filtrada"] = {
128295,
},
["Ninho de Ovos"] = {
128296,
},
["Horror Deformado"] = {
128297,
},
["Cerveja de Jin Barril Quente"] = {
128298,
128301,
128320,
},
["Poder do Pavor"] = {
128299,
},
["Golpes Medonhos"] = {
128300,
},
["Preocupações com Tamanho"] = {
128302,
},
["[DNT] Roundhouse Picker"] = {
128306,
},
["Bebida Borbulhante"] = {
128307,
},
["Água Borbulhante"] = {
128308,
128312,
213794,
240480,
},
["Firework Cosmetic 2"] = {
128313,
267318,
},
["Firework Cosmetic 3"] = {
128314,
267322,
},
["Firework Cosmetic 4"] = {
128315,
},
["Firework Cosmetic 5"] = {
128316,
},
["Firework Cosmetic 6"] = {
128317,
},
["Firework Cosmetic 7"] = {
128318,
},
["Firework Cosmetic 8"] = {
128319,
},
["Feeder 0 Gathered Aura"] = {
128323,
},
["Jogar Cachaça Barriga de Ferro"] = {
128327,
},
["Máscara de Ken-Ken"] = {
128328,
},
["Evocar Lança de Pesca Morsana"] = {
128329,
},
["R. P. Walker Interact Credit"] = {
128330,
},
["Feeder 1 Gathered Aura"] = {
128331,
},
["Feeder 2 Gathered Aura"] = {
128332,
},
["Feeder 3 Gathered Aura"] = {
128333,
},
["Feeder 4 Gathered Aura"] = {
128334,
},
["Feeder 5 Gathered Aura"] = {
128335,
},
["Xícara de Kafa"] = {
128337,
},
["Alcançar o Vazio"] = {
128339,
128340,
},
["Mod Scale 95-120% + Sha Birth"] = {
128342,
},
["Energia do Caos"] = {
128343,
186072,
267255,
267260,
283173,
283174,
283179,
285973,
285980,
285982,
286314,
1225836,
1233771,
1233813,
1233998,
1234957,
1235498,
1235514,
1236143,
1236147,
1236149,
1238130,
1238150,
1238151,
1239478,
1239495,
1241895,
1241896,
1242124,
1242126,
1247040,
1253784,
1257097,
1259839,
1259840,
1260263,
1260725,
1261319,
1276169,
1281901,
},
["Explosão de Alquimia Yuan"] = {
128345,
},
["Lança Morsana Afiada"] = {
128357,
},
["Grito de Guerra"] = {
128360,
201597,
257383,
265081,
276699,
276873,
277203,
314217,
410496,
412479,
1299744,
},
["[DNT] Summon Mini Storm"] = {
128362,
},
["Lobo Empanturrado"] = {
128363,
},
["Raposa de Pelúcia"] = {
128364,
},
["Bomba do Ben"] = {
128365,
},
["Diário de Pesca do Nat"] = {
128366,
},
["Biscoitos de Chao"] = {
128367,
},
["Kor'thik Havoc Anims"] = {
128369,
},
["In Her Clutch: Trigger Vor 01"] = {
128370,
},
["In Her Clutch: Trigger Vor 02"] = {
128372,
},
["In Her Clutch: Trigger Vor 03"] = {
128373,
},
["Pagoda Blackout Aura"] = {
128374,
},
["Na ninhada dela: Conclusão de Evento"] = {
128375,
},
["Campo Sônico"] = {
128381,
128384,
128385,
129097,
151431,
151432,
151465,
152748,
},
["Cosmetic - Shadow Summon"] = {
128382,
},
["Veneno Mantídeo"] = {
128386,
128387,
},
["Vegetron 4000"] = {
128389,
128390,
128507,
},
["Dia de Sol"] = {
128393,
128394,
128396,
},
["Ira da Imperatriz"] = {
128395,
},
["Theramore Scene Complete"] = {
128397,
},
["Proteção do Âmbar"] = {
128398,
},
["Farpa Envenenada"] = {
128407,
277248,
},
["Defesa do Combatente"] = {
128410,
128411,
},
["Avançar Sujeira"] = {
128412,
},
["Choque Hozen"] = {
128413,
},
["Demonstração de Fúria"] = {
128414,
128416,
},
["Gêiser de Sombra"] = {
128417,
128421,
},
["Shadow Geyser [DNT]"] = {
128420,
},
["Golpes Amplos"] = {
128424,
},
["Chifre"] = {
128429,
},
["Escudo dos Jilvici: Canalização de Fogo Jilvici"] = {
128430,
},
["Secar"] = {
128437,
},
["Soltar Bomba"] = {
128438,
271439,
1223207,
},
["Quest - Hammer in Hand - Cosmetic"] = {
128439,
},
["Golpes Perfurantes"] = {
128440,
},
["Monção em Miniatura"] = {
128441,
},
["Relíquia de Xuen"] = {
128445,
128989,
},
["Cena da Explosão de Theramore"] = {
128446,
},
["Deathknell - Monk Intro Trigger"] = {
128447,
},
["Flogisto"] = {
128448,
},
["Leão de Chácara de Gurthan"] = {
128449,
},
["Ping na Guarda de Gurthan"] = {
128452,
},
["Tapa de Castor"] = {
128459,
},
["Loucura do Açúcar"] = {
128465,
234243,
},
["Cuspir Sementes"] = {
128466,
128484,
},
["Cuspir Semente"] = {
128467,
},
["Estocada Dupla"] = {
128510,
},
["Osso Espinhoso"] = {
128511,
329365,
},
["Parede de Chamas"] = {
128517,
128518,
128540,
128541,
128542,
128543,
132661,
132662,
132663,
132664,
132665,
132666,
463487,
463488,
463489,
463490,
463492,
},
["Fiandeira de Maripozilla"] = {
128524,
128525,
},
["Ventos do Norte"] = {
128527,
128528,
128532,
131742,
222931,
222935,
222936,
},
["Flamelager Kegwell Despawn Aura"] = {
128529,
},
["Flamelager Keg Despawn"] = {
128530,
},
["Absorção do Cão"] = {
128534,
},
["Salto de Investida do Cão"] = {
128535,
128536,
},
["Cosmetic - Drink Undead Plague Brew"] = {
128537,
},
["Jade Raccoon Despawn Self"] = {
128539,
},
["Achievement Credit"] = {
128545,
163440,
176251,
176331,
186386,
208120,
219241,
220169,
220171,
232699,
232700,
261953,
261968,
296413,
298285,
328803,
392319,
392729,
1313428,
1313432,
},
["Evocar Kor'ik e Jogadores"] = {
128546,
},
["Garalon Cosmetic Intro Done"] = {
128547,
},
["Instakill Panda Defender 1"] = {
128548,
},
["Garalon Cosmetic Intro Done 2"] = {
128549,
},
["Arremesso Forçado"] = {
128550,
},
["Evocar Adjuntos"] = {
128552,
},
["Ambush Event Trigger"] = {
128553,
},
["Manipulação Mantídea"] = {
128554,
},
["Esmagamento Maciço"] = {
128555,
183001,
346813,
472896,
},
["Extending Our Coverage - Abandon"] = {
128556,
},
["Evocar Laminasa 1"] = {
128557,
},
["Evocar Laminasa 2"] = {
128558,
},
["Trigger Shek'zeer Wingblades"] = {
128559,
},
["Ambush Clean-Up Despawn"] = {
128561,
},
["Cosmetic - Loot Sparkles (5.00)"] = {
128571,
},
["Agro da Guarda de Gurthan"] = {
128572,
},
["Bastão de Três Metros"] = {
128575,
},
["Aura de Voo"] = {
128577,
},
["Remover Aplicação de Aura de Voo"] = {
128578,
},
["Semente do Medo"] = {
128579,
},
["Almadilha de Tigle!"] = {
128580,
},
["Trigger Kor'ik Despawn"] = {
128581,
},
["Evocar Monge do Templo do Tigre"] = {
128585,
},
["Aysa Congrats Trigger Aura"] = {
128588,
},
["Temporizador dos Agradecimentos de Aysa"] = {
128589,
},
["Equipar o bastão de três metros"] = {
128590,
},
["Evocar Desafiante"] = {
128592,
},
["Expressão da Guarda de Gurthan"] = {
128593,
},
["Condicionamento de Combate"] = {
128595,
},
["Weak Points Cosmetic"] = {
128596,
128599,
128600,
128601,
},
["Aysa Cave of Scrolls Comp Timer Aura"] = {
128598,
},
["Salto de Vermingue"] = {
128602,
128604,
128605,
},
["Quest - Kun-Lai Summit - The Fall of Shai Xu: Cancel Unit Frame"] = {
128618,
},
["The Savior of Stoneplow: Head Break"] = {
128619,
},
["Reação Violenta"] = {
128620,
246724,
260231,
403694,
403845,
450664,
},
["Rugido Vermingue"] = {
128621,
},
["Colher Âmbar"] = {
128623,
},
["Runa do Sol"] = {
128624,
},
["Runa da Terra"] = {
128625,
172684,
172687,
172812,
172815,
172821,
375418,
},
["The Savior of Stoneplow: Eat Player"] = {
128626,
},
["The Savior of Stoneplow: Eye Injury State"] = {
128627,
},
["The Savior of Stoneplow: Head Break State"] = {
128628,
},
["Escavar para Longe"] = {
128629,
128633,
},
["Evocar Baderneiro"] = {
128636,
128637,
},
["Sealed Plate Transform"] = {
128638,
},
["Tem Nabo"] = {
128639,
},
["Tributo do Sol"] = {
128642,
},
["Tributo da Terra"] = {
128645,
},
["Defending Cart Aura"] = {
128646,
},
["Corromper Filhote"] = {
128647,
},
["Evocar Enxame Mantídeo: Linear"] = {
128649,
},
["Três por três completo"] = {
128650,
},
["Transporte até Alagados"] = {
128655,
},
["Teia da Aranha[DNT]"] = {
128659,
},
["Cosmetic - Green Ghost Aura"] = {
128665,
},
["Self On Fire"] = {
128667,
},
["Taxi to Lake of Stars"] = {
128671,
},
["Feixe do Sha"] = {
128676,
},
["[DNT] Mantid Spear"] = {
128677,
},
["Weapon Equip Timed Instruction Aura"] = {
128680,
},
["Fale novamente com Klaxxi'vess"] = {
128697,
},
["Suprimentos Saqueados"] = {
128699,
},
["Evocar Enxame Mantídeo: Menor"] = {
128707,
},
["Abandon The Poisoned Mind"] = {
128710,
},
["Abandon Dark Skies"] = {
128711,
},
["Amber Despawn"] = {
128713,
},
["Vórtice Soprador"] = {
128716,
128717,
393809,
393812,
393819,
393823,
},
["[DNT]Change Seat - 3"] = {
128723,
},
["Bomba Nuclear Captora"] = {
128724,
},
["Marmota Solitária"] = {
128725,
128727,
},
["Jogar Panda da Torre"] = {
128726,
128728,
},
["Quest - Kun-Lai Summit - Summon Doshu"] = {
128729,
},
["Quest - Kun-Lai Summit - Summon Li Hai"] = {
128730,
},
["Quest - Kun-Lai Summit - Summon Elder Chi"] = {
128731,
},
["Quest - Kun-Lai Summit - Summon Shu"] = {
128732,
},
["Quest - Kun-Lai Summit - Summon Elder Hou"] = {
128733,
},
["Quest - Kun-Lai Summit - Summon Koa"] = {
128734,
},
["Quest - Kun-Lai Summit - Summon Liu Ze"] = {
128735,
},
["Quest - Kun-Lai Summit - Summon Lorewalker Cho"] = {
128736,
},
["Hisek Quest Giver Record - ON"] = {
128737,
},
["Impacto do Pouso do Mastro de Equilíbrio"] = {
128738,
},
["Substitui o Incenso da Lótus de Fogo"] = {
128743,
},
["Comandante Preparado"] = {
128744,
},
["Wrath of the Empress Periodic Impact"] = {
128745,
},
["Cena do Sha da Dúvida"] = {
128746,
},
["Senta o Dedo!"] = {
128751,
128753,
},
["The Klaxxi Council: Completion Event"] = {
128752,
},
["The Klaxxi Council: Trigger Set 02"] = {
128754,
},
["The Klaxxi Council: Trigger Set 03"] = {
128755,
},
["The Klaxxi Council: Trigger Kil'ruk 02"] = {
128756,
},
["The Klaxxi Council: Trigger Kil'ruk 03"] = {
128757,
},
["The Klaxxi Council: Trigger Vor 01"] = {
128758,
},
["The Klaxxi Council: Trigger Vor 02"] = {
128759,
},
["The Klaxxi Council: Trigger Vor 03"] = {
128760,
},
["Ping Genérico"] = {
128761,
209849,
},
["Cena Final do Arado de Pedra"] = {
128763,
},
["Cena Final do Arado de Pedra: Abandonar Vídeo"] = {
128764,
},
["In Her Clutch: Malik Visual State"] = {
128765,
},
["Na ninhada dela: Evocar Malik"] = {
128767,
},
["Entregar Talismã do Manipulador"] = {
128769,
128770,
},
["Na ninhada dela: Desaparecer com Malik"] = {
128771,
},
["Na ninhada dela: Abandonar Limpeza"] = {
128772,
},
["Multidão do Templo do Tigre"] = {
128773,
},
["Verificador de Estado"] = {
128775,
128776,
},
["Spawn Generator A (1)"] = {
128777,
},
["Cria da Ira"] = {
128778,
},
["Canal do Sha"] = {
128779,
},
["Teleportar para Fogueira"] = {
128780,
},
["Spawn Generator A (0)"] = {
128781,
},
["Sha Imapct  State"] = {
128782,
},
["Vire-a"] = {
128783,
128855,
128857,
128876,
128877,
128878,
128879,
129338,
129339,
},
["Na ninhada dela: Lançamento da IA de Despertar Malik"] = {
128786,
},
["Intro Visual"] = {
128788,
},
["Deifinir Anim Reserva para Mogu Lançador Atirado"] = {
128789,
},
["Evocar Zeppy"] = {
128791,
},
["Out of Bounds -> Valley of the Four Winds (Horde)"] = {
128792,
},
["Raposacóptero"] = {
128793,
},
["Out of Bounds -> Valley of the Four Winds (Alliance)"] = {
128794,
},
["Evocar Raposacóptero"] = {
128797,
},
["Trigger Aysa Wind Chamber Rear, Summon"] = {
128801,
},
["Até o Nível 86"] = {
128802,
},
["In Her Clutch: Dread Quickening Visual"] = {
128804,
},
["Rat Selection Aura"] = {
128805,
},
["Mogu Patrol Cosmetic"] = {
128807,
},
["Forcecast Summon Master Shang Xi, Dragon Fight Completion"] = {
128808,
},
["Orgulho Ferido"] = {
128809,
144358,
},
["The Most Interesting Questgiver In The World"] = {
128811,
},
["Raio de Fissura do Sha"] = {
128812,
},
["Lançamento da IA de Evocar Balão de Ar Quente"] = {
128815,
},
["Carregando Âmbar Medonho"] = {
128817,
},
["Esferas Curativas"] = {
128822,
128825,
128826,
128828,
1243418,
},
["Teleportar para Templo da Serpente de Jade"] = {
128832,
128833,
},
["Strafing Run Visual 2"] = {
128840,
},
["Strafing Run Visual Periodic 1"] = {
128841,
},
["Colisão"] = {
128843,
128844,
128845,
128846,
133254,
133255,
143027,
143028,
143030,
226689,
226695,
234501,
247996,
247997,
257279,
261527,
272028,
293544,
293545,
293720,
298587,
298588,
324312,
324382,
324383,
324384,
324385,
328975,
330909,
355919,
361143,
390804,
463316,
472834,
1228292,
1247198,
1291226,
1293117,
},
["Forcecast Summon Walking Stick, Blossoming"] = {
128850,
},
["Master Shang Spirit Transform"] = {
128851,
},
["Evocar Enfeite de Mesa"] = {
128856,
},
["Visgo Doentio de Qi'tar"] = {
128858,
},
["Barra de Progresso da Fonte de Vida"] = {
128864,
},
["Chamado da Morte"] = {
128865,
128869,
188375,
188398,
},
["Corrupção do Sha Qi'tar"] = {
128866,
},
["Acender o Barril"] = {
128873,
},
["A Cry From Darkness: Trigger Qi'tar"] = {
128875,
},
["Velocidade do Guardião do Enxame"] = {
128882,
128887,
},
["Despertar Ancestral"] = {
128884,
128891,
128900,
128901,
211943,
315195,
315202,
382309,
382311,
},
["Quilen Freeze Sit Anim Kit"] = {
128886,
136704,
},
["Trigger Kovok Summon Visual"] = {
128892,
},
["Perturbação"] = {
128893,
267257,
375467,
375474,
387248,
1287574,
1295390,
1295600,
},
["Sha Derrotado"] = {
128894,
},
["Kovok Summon Visual - Force Cast"] = {
128895,
},
["Fúria do Sanguinário"] = {
128896,
128897,
},
["Aura Multi-Canceller"] = {
128898,
},
["Carneiro Tostado"] = {
128899,
},
["Contra-ataque do Carneiro"] = {
128902,
},
["Corrompido pelo Sha"] = {
128906,
144941,
144942,
},
["Abrindo o Cofre Antigo"] = {
128908,
},
["Sha Hands Cosmetic"] = {
128909,
},
["Enxameador Mantídeo Potencializado pelo Sha"] = {
128915,
},
["Evocar Leng, o Incansável"] = {
128920,
},
["Crédito da Fonte da Vida"] = {
128921,
},
["Retrato de Madame Goya"] = {
128922,
128927,
},
["Ativar Guardas da Urna Quílen"] = {
128923,
},
["Lightning Trap (Create Area Trigger)"] = {
128929,
},
["Carga de Cerveja Pele de Ferro"] = {
128939,
},
["Tintura de Sangue de Tigre"] = {
128940,
},
["Mestre Cervejeiro Bô Perturbado"] = {
128941,
},
["Inspiração Ciclônica"] = {
128943,
131526,
},
["Test Area Fill Spell (For Terrie)"] = {
128945,
},
["Evocar Egbert"] = {
128946,
},
["Luzes Celestiais"] = {
128948,
165320,
},
["Carregador da Chama"] = {
128949,
},
["Cena de Chegada ao Templo Leste"] = {
128950,
},
["Talho do Atormentador"] = {
128954,
},
["Bloody Explosion Base"] = {
128956,
},
["Esquadrilha da fumaça"] = {
128959,
},
["Runa do Sofrimento"] = {
128962,
128964,
},
["Derrubar e Moer"] = {
128963,
128965,
128966,
},
["Braseiro Aceso"] = {
128968,
432391,
432392,
432397,
432398,
},
["Tigre Shado-Pan"] = {
128971,
},
["[DNT] Green Mist"] = {
128974,
},
["Sussurro do Chefe para Lista de Toque"] = {
128975,
},
["Chegada ao Templo Leste: Atraso no Teleporte"] = {
128977,
},
["Espírito do Sha"] = {
128980,
},
["[DNT] Fireflies"] = {
128981,
},
["Enxame Klaxxi'vess"] = {
128983,
},
["Bênção dos Celestiais"] = {
128984,
128985,
128986,
128987,
},
["Proteção dos Celestiais"] = {
128988,
},
["Relíquia de Yu'lon"] = {
128990,
},
["Relíquia de Chi Ji"] = {
128991,
},
["Explosão Mantídea: Cabeça"] = {
128992,
},
["Explosão Mantídea: Perna"] = {
128993,
},
["Explosão Mantídea: Tenaz"] = {
128994,
},
["Explosão Mantídea"] = {
128995,
},
["Reave: Cosmetic Attacks"] = {
129004,
},
["Anjo da Morte: Ping na Batida do Coração"] = {
129006,
},
["Aguilhão Zijin"] = {
129007,
},
["Fogo da Torre Sônica"] = {
129008,
},
["Fantasma Saltante"] = {
129010,
},
["[DNT]Paoquin Hollow - Zijin Hollowfly spawn spell"] = {
129011,
},
["Chapéu de Vermingue"] = {
129015,
},
["Salto da Vitória"] = {
129017,
},
["Cena de Serpente de Jade"] = {
129021,
},
["Runa Antiga de Ataque"] = {
129024,
129031,
129942,
},
["Ira Descontrolada"] = {
129025,
198731,
198732,
262226,
262227,
},
["Tem Melancia"] = {
129026,
},
["Ataque Tenso"] = {
129030,
167062,
},
["Girar Ancinho"] = {
129034,
129036,
},
["Evocar Barril Gostoso"] = {
129047,
},
["Cerveja Gostosa"] = {
129048,
},
["Resgatar Serpente"] = {
129049,
},
["Free Webbed Creature ON QUEST"] = {
129063,
},
["Free Webbed Creature NOT ON QUEST"] = {
129065,
},
["Cosmetic Sha Bolt"] = {
129067,
},
["Sha Cosmetic Casting"] = {
129072,
},
["Morte Shuriken"] = {
129074,
},
["Perfuração Arcana"] = {
129079,
412455,
412457,
412461,
412462,
412465,
},
["O Escudo do Imperador"] = {
129085,
},
["Canal Âmbar"] = {
129086,
},
["Escolher um companheiro Shado-Pan"] = {
129087,
},
["Medir Nível de Influência do Sha"] = {
129089,
},
["Chefe Taoshi Evoca Reforços"] = {
129093,
},
["Pernas de Gafanhoto"] = {
129099,
},
["Míssil de Cristal do Sha"] = {
129102,
},
["Salto de Gafanhoto"] = {
129107,
129108,
},
["[DNT] Blackout Kick Selector"] = {
129114,
},
["Comer Ovelha"] = {
129117,
},
["Ovelha Cadente"] = {
129118,
129123,
},
["Vertex Color Dark Red"] = {
129128,
},
["Ploft de Ovelha"] = {
129129,
},
["Trigger Lao-Chin Holdout Starting Line"] = {
129133,
},
["Leque de Penas"] = {
129135,
129137,
},
["Trigger Lao-Chin Holdout Finished Line Timer"] = {
129136,
},
["Sha Visual"] = {
129142,
},
["Crocitar!"] = {
129145,
129146,
},
["Collateral Damage Aura"] = {
129151,
},
["Collateral Damage Credit"] = {
129152,
},
["Verificação de Pontos de Vida de Chefe Voador"] = {
129158,
},
["Proteção da Guarda Negra"] = {
129159,
},
["Bênção de Pena-branca"] = {
129163,
},
["Poça Sombria"] = {
129165,
129167,
181079,
181082,
204345,
355137,
},
["Globo do Sha"] = {
129178,
129183,
129187,
129189,
129190,
132214,
132220,
},
["Sha Energy Low Visual PH"] = {
129185,
},
["Fusão Mental Klaxxi"] = {
129204,
129226,
129231,
130281,
},
["Arcanjo Negro"] = {
129208,
197871,
197874,
1218211,
},
["Míssil Sônico da Fusão Mental Klaxxi"] = {
129217,
},
["Míssil Sônico da Fusão Mental Klaxxi 02"] = {
129228,
},
["Míssil Sônico da Fusão Mental Klaxxi 03"] = {
129230,
},
["Fusão Mental Klaxxi Periódica 03"] = {
129233,
},
["Doce como o mel: Forçar Reação"] = {
129237,
},
["Fusão Mental Periódica Klaxxi"] = {
129238,
129239,
},
["Forçar Lançamento Aleatório de Terra Queimada"] = {
129245,
},
["Scorched Earth Periodic Aura"] = {
129246,
129248,
},
["Scorched Earth Exclusion Aura"] = {
129247,
},
["Barril de Cerveja Volátil"] = {
129255,
129256,
},
["Lâminas Encharcadas de Veneno"] = {
129258,
},
["Cosmetic - Amber Bug Zap"] = {
129263,
130192,
},
["State Visual: Mogu Statue 01 Broken Base"] = {
129271,
},
["Cabeçada do Jojo, Lançamento de Reeds"] = {
129272,
},
["Quebra de Estátua Mogu: Míssil da Cabeça"] = {
129273,
},
["Dest Explosão de Poeira"] = {
129274,
},
["Quebra de Estátua Mogu: Míssil do Ombro"] = {
129275,
},
["Quebra de Estátua Mogu: Míssil do Braço"] = {
129276,
},
["AICast: Chutar Destruidor Vazio"] = {
129278,
},
["Investida do Mascote com Salto"] = {
129279,
},
["Saltar pela Argola"] = {
129280,
129312,
129313,
},
["Investida do Mascote"] = {
129281,
},
["Shado-pan é mano, mano"] = {
129288,
},
["Ver Wrathion na Taverna"] = {
129289,
},
["Cabeçada do Jojo, Lançamento de Tábuas"] = {
129293,
},
["Cabeçada do Jojo, Bloqueia Lançamento de Feitiços"] = {
129294,
},
["Quebra de Estátua Mogu: Míssil da Arma"] = {
129295,
},
["Cabeçada do Jojo, Lançamento do Pilar"] = {
129297,
},
["Kill Credit: Blackguard Stalwart"] = {
129299,
},
["Kill Credit: Omnia Mage"] = {
129300,
},
["Kill Credit: Omnia Mage (frost)"] = {
129301,
},
["Kill Credit: Wu Kao Hawkmaster"] = {
129302,
},
["Kill Credit: Blackguard Battlemaster"] = {
129303,
},
["Estado Nocauteado do Jojo"] = {
129304,
},
["Kill Credit: Omnia Priest"] = {
129305,
},
["Kill Credit: Wu Kao Rogue"] = {
129306,
},
["Mil Mordiscos"] = {
129307,
},
["Kill Credit: Blackguard Brewmaster"] = {
129308,
},
["Kill Credit: Wu Kao Assassin"] = {
129309,
},
["Evocar Anel de Nuvens"] = {
129314,
},
["Orc Carregando Bambu"] = {
129315,
},
["Coração de Ouro"] = {
129324,
},
["Lightning Storm Visual 1"] = {
129326,
},
["Conjurar Jarra de Almas"] = {
129327,
},
["Míssil Atalma"] = {
129328,
},
["Lightning Visual"] = {
129329,
152476,
},
["Ressonância Kypari"] = {
129331,
},
["Delora Yell Exclusion 1"] = {
129332,
},
["Delora Yell Exclusion 2"] = {
129333,
},
["Delora Yell Exclusion 3"] = {
129334,
},
["Delora Yell Exclusion 4"] = {
129335,
},
["Evocar Bandeira de Corrida"] = {
129336,
129435,
},
["Evocar Linha de Chegada"] = {
129337,
129436,
},
["Lançamento AICast do Resgate do Marinheiro Ferido Baseado no Sexo"] = {
129341,
},
["Em uma Nuvem"] = {
129342,
129600,
},
["Yak Attack Credit"] = {
129344,
},
["Mel"] = {
129349,
},
["Botar Mel"] = {
129350,
},
["Criar Espírito da Harmonia"] = {
129352,
},
["[DNT] Kick Players into Play"] = {
129353,
129354,
},
["[DNT] Jump into Play"] = {
129355,
},
["Dominado pela Ira"] = {
129356,
},
["Churrascão de Yaungol!"] = {
129358,
},
["Aura de Churrascão de Yaungol!"] = {
129360,
},
["Cena do Chefe Yaungol"] = {
129361,
},
["Plantar Explosivo Wu Kao"] = {
129362,
},
["Summon Seething Sha Trigger"] = {
129364,
},
["Evocar Sha Fumegante"] = {
129365,
129366,
},
["Explosão da Bomba de Wu Kao"] = {
129367,
},
["Esperança de Lei"] = {
129368,
},
["Bênção do Boi Negro"] = {
129369,
},
["Som do Pavio"] = {
129370,
},
["Bênção da Serpente de Jade"] = {
129371,
1238901,
},
["Bênção do Tigre Branco"] = {
129372,
},
["Bênção da Garça Vermelha"] = {
129374,
},
["Canhão em Chamas"] = {
129380,
},
["Criatura Pipa"] = {
129387,
},
["Evento Cabeça Explode Klaxxi"] = {
129388,
},
["Lançar Saurok"] = {
129389,
},
["Um pedido urgente: Pegar Cajado"] = {
129390,
},
["Vortex Cleanup"] = {
129391,
},
["Surging Light Visual"] = {
129392,
},
["Canalização do Tempestário"] = {
129393,
},
["Conversa de Kai"] = {
129395,
},
["Caixa-de-céu do Tempestário"] = {
129397,
},
["Configuração de Evento Cabeça Explode Klaxxi"] = {
129398,
},
["Forçar Lançamento de Cabeça Explode de Klaxxi'va Ik"] = {
129400,
},
["Stormcaller Small Lightning Effect"] = {
129401,
},
["Stormcaller Destroyed Aura"] = {
129402,
},
["Crédito de Tempestário 1"] = {
129403,
},
["Crédito do Tempestário 2"] = {
129404,
},
["Crédito do Tempestário 3"] = {
129405,
},
["Crédito do Tempestário 4"] = {
129406,
},
["Stormcaller Destroyed Burst Visual"] = {
129407,
},
["Celesgarra"] = {
129408,
148625,
},
["[DNT] Mantid Jump Into Fly"] = {
129414,
},
["Uma ponte entre terra e céu: Abandonar Limpeza"] = {
129416,
},
["Coleira de Enforcamento"] = {
129417,
},
["Ressonância Medonha"] = {
129419,
},
["Feixe Mental Pavoroso"] = {
129420,
},
["Comunicação Medonha"] = {
129421,
},
["Míssil Sônico da Fusão Mental Horrenda"] = {
129422,
},
["Mina de Cobalto"] = {
129424,
129425,
129426,
129428,
129455,
129460,
},
["Raiva dos Anciãos"] = {
129427,
},
["Sibila e Cospe"] = {
129437,
},
["Seeker's Body Shrine Trigger"] = {
129446,
},
["Pei-Back: Trigger PZ Warn"] = {
129447,
},
["Seeker's Breath Shrine Trigger"] = {
129448,
},
["Tortura com Raios"] = {
129450,
129451,
280601,
},
["Seeker's Heart Shrine Trigger"] = {
129452,
},
["Mudança na Redefinição da Facção"] = {
129454,
130099,
},
["Pancada Maciça"] = {
129457,
267412,
355806,
1230087,
1230089,
1230091,
1230144,
1231195,
1242095,
1242096,
1242097,
1242822,
1249206,
},
["Nuvem de Salto Mogu"] = {
129458,
},
["Rede Saurok"] = {
129459,
},
["Pegar Caranguejo"] = {
129461,
},
["Chute da Garça"] = {
129463,
},
["Cantilenda"] = {
129464,
},
["Cena do Portão Celestial"] = {
129465,
},
["Remar a Canoa"] = {
129466,
},
["Esmagamento de Kunchong"] = {
129477,
129478,
},
["Rastro de Jangada (Pequeno)"] = {
129479,
},
["Ver Tong na Taverna"] = {
129483,
},
["Trigger Cho Instructions"] = {
129484,
},
["Odor Cáustico"] = {
129488,
},
["Trigger Cho Instructions/Phase Update"] = {
129489,
},
["Tumba dos Conquistadores - Crédito de Descoberta"] = {
129490,
},
["Cosmetic - Drink Pandaren Mug"] = {
129491,
},
["Pulo do Predador"] = {
129496,
},
["Encontrão"] = {
129497,
354349,
},
["Âmbar Restaurador"] = {
129498,
},
["Medo de Longo Alcance"] = {
129499,
},
["Uivo Terrível"] = {
129502,
176603,
183303,
184076,
217462,
297018,
298844,
320600,
330438,
355212,
455013,
1258624,
},
["O que espreita por trás"] = {
129504,
},
["Invasão Zouchin"] = {
129506,
},
["Limpeza de Invasão Zouchin"] = {
129509,
},
["O Que Espreita Por Trás"] = {
129510,
},
["Trigger Cho Despawn"] = {
129511,
},
["Player Farm - Plot 8 Guardian Aura"] = {
129514,
},
["Player Farm - Plot 9 Guardian Aura"] = {
129516,
},
["Player Farm - Plot 10 Guardian Aura"] = {
129517,
},
["Player Farm - Plot 11 Guardian Aura"] = {
129518,
},
["Player Farm - Plot 12 Guardian Aura"] = {
129519,
},
["Player Farm - Plot 13 Guardian Aura"] = {
129520,
},
["Player Farm - Plot 14 Guardian Aura"] = {
129521,
},
["Player Farm - Plot 15 Guardian Aura"] = {
129522,
},
["Player Farm - Plot 16 Guardian Aura"] = {
129523,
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
["Bato em você!"] = {
129531,
},
["Player Farm - Plot 15 Harvest Cooldown"] = {
129532,
},
["Player Farm - Plot 16 Harvest Cooldown"] = {
129533,
},
["VO Ocioso"] = {
129535,
},
["Crec!"] = {
129537,
},
["Gyrocopter Landing FX"] = {
129538,
},
["VO Ocioso da Aliança"] = {
129540,
},
["Player Farm - Summon Plot 8"] = {
129543,
},
["Player Farm - Summon Plot 9"] = {
129544,
},
["Player Farm - Summon Plot 10"] = {
129545,
},
["Player Farm - Summon Plot 11"] = {
129546,
},
["Player Farm - Summon Plot 12"] = {
129547,
},
["Player Farm - Summon Plot 13"] = {
129548,
},
["Player Farm - Summon Plot 14"] = {
129549,
},
["Player Farm - Summon Plot 15"] = {
129550,
},
["Player Farm - Summon Plot 16"] = {
129551,
},
["Fênix Pandarênica Carmesim"] = {
129552,
},
["Runa Mogu da Paralisia"] = {
129554,
},
["Pé Quente!"] = {
129555,
129556,
},
["Portal para Kun-Lai"] = {
129557,
},
["Mãos de Sha"] = {
129558,
},
["Player Farm - Plots 13-16"] = {
129559,
},
["Taxi Spline - Zouchin -> Isle of Reckoning"] = {
129561,
},
["Cosmetic - Earth Channel (World Effect Only)"] = {
129563,
},
["Golpe de Fogo"] = {
129564,
244899,
326455,
},
["Taxi Spline - Isle of Reckoning -> Zouchin"] = {
129565,
},
["Estouro de Chamas"] = {
129567,
213760,
213761,
},
["Atingido pelo Sha"] = {
129572,
},
["Tem Cabeça"] = {
129573,
},
["Evocar Defensor Lótus Dourado"] = {
129574,
139730,
},
["Correntes da Tortura"] = {
129575,
129577,
},
["Evocar Lao Pés Leves"] = {
129576,
},
["Sha Canalizando"] = {
129580,
129581,
134841,
},
["Carga do Carro de Boi 1"] = {
129582,
},
["Lótus do Carro de Boi 2"] = {
129583,
},
["Passe de Nível!"] = {
129584,
},
["Gravação de Veículo de Carga em Vagonete"] = {
129585,
},
["[DNT] Jump to Center"] = {
129588,
},
["Forçar Alvo a Evocar Taran Zhu"] = {
129599,
},
["Atados por madeira: Feitiço de Interação com Carcaça Ressequida"] = {
129604,
},
["Golpe Aterrorizante"] = {
129606,
},
["Dreadspore Bulb Trigger Effect"] = {
129607,
},
["Ensopado de Zasha - Calmo"] = {
129610,
},
["Bombardeio de Shao-Tien"] = {
129613,
},
["Strip See Invis"] = {
129615,
},
["Petisco de Peixe"] = {
129617,
},
["Plantar Semente de Cacto Cortavento"] = {
129623,
},
["Ensopado de Zasha - Espirrando"] = {
129625,
},
["Bandeira de Corrida 1"] = {
129627,
},
["Plantar Semente de Rapteira"] = {
129628,
},
["Tem Baldes d'Água"] = {
129629,
130837,
136008,
},
["Mini Bomba de Mana"] = {
129635,
129739,
},
["Ataque dos Céus"] = {
129638,
129639,
129869,
},
["Bandeira de Corrida 2"] = {
129640,
},
["Bandeira de Corrida 3"] = {
129641,
},
["Bandeira de Corrida 4"] = {
129642,
},
["Bandeira de Corrida 5"] = {
129644,
},
["Bandeira de Corrida 6"] = {
129645,
},
["Bandeira de Corrida 7"] = {
129646,
},
["Bandeira de Corrida 8"] = {
129647,
},
["Bandeira de Corrida 9"] = {
129648,
},
["Bandeira de Corrida"] = {
129649,
},
["Carregando Madeira Serrada"] = {
129651,
},
["Canção Calmante do Cantador"] = {
129656,
133073,
},
["Fazenda do Jogador - Evocar Semente Enigma Tentadora"] = {
129660,
},
["Carregar Peixe"] = {
129661,
204006,
274513,
385849,
438942,
},
["Fazenda do Jogador - Evocar Semente Enigma Crescente"] = {
129662,
},
["Fazenda do Jogador - Evocar Semente Enigma Infestada"] = {
129663,
},
["Fazenda do Jogador - Evocar Semente Enigma Ressequida"] = {
129664,
},
["Fazenda do Jogador - Evocar Semente Enigma Nanica"] = {
129665,
},
["Fazenda do Jogador - Evocar Semente Enigma Sufocada"] = {
129666,
},
["Fazenda do Jogador - Evocar Semente Enigma Enraizada"] = {
129667,
},
["Fazenda do Jogador - Evocar Semente Enigma Retorcida"] = {
129668,
},
["Arremesso de Pena"] = {
129669,
},
["Fazenda do Jogador - Evocar Semente Enigma Selvagem"] = {
129670,
},
["Recompensa da Conquista Andarilho das Lendas"] = {
129671,
},
["Colher Lótus Dourado"] = {
129673,
},
["Colher Chapéu dos Tolos"] = {
129674,
},
["Colher Lírio-das-neves"] = {
129675,
},
["Colher Flor-de-seda"] = {
129676,
},
["Fogos de Artifício Pandarens Cosmético 1 Principal"] = {
129677,
},
["Essência Encantada"] = {
129678,
129688,
},
["Fogos de Artifício Pandarens Cosmético 1"] = {
129679,
},
["Fogos de Artifício Pandarens Cosmético 2"] = {
129680,
},
["Fogos de Artifício Pandarens Cosmético 3"] = {
129681,
},
["Fogos de Artifício Pandarens Cosmético 4"] = {
129682,
},
["Fogos de Artifício Pandarens Cosmético 5"] = {
129683,
},
["Fogos de Artifício Pandarens Cosmético 6"] = {
129684,
},
["Fogos de Artifício Pandarens Cosmético 7"] = {
129685,
},
["Fogos de Artifício Pandarens Cosmético 8"] = {
129686,
},
["Colher Folha de Chá Verde"] = {
129687,
},
["Fazenda do Jogador - Evocar Lótus Dourado"] = {
129689,
},
["Fazenda do Jogador - Evocar Chapéu dos Tolos"] = {
129690,
},
["Fazenda do Jogador - Evocar Folha de Chá Verde"] = {
129691,
},
["Fazenda do Jogador - Evocar Flor-de-seda"] = {
129692,
},
["Fazenda do Jogador - Evocar Lírio-das-neves"] = {
129693,
},
["Evocar Lançador de Fogos de Artifício"] = {
129694,
131984,
},
["Cura zen"] = {
129700,
},
["Nevoeiro Sorrateiro"] = {
129701,
129729,
},
["Fogos de Artifício Pandarens Cosmético 2 Principal"] = {
129702,
},
["Fogos de Artifício Pandarens Cosmético 3 Principal"] = {
129703,
},
["Fogos de Artifício Pandaren Cosméticos Principais"] = {
129704,
131982,
},
["Colher Papoula-da-chuva"] = {
129705,
},
["Fazenda do Jogador - Evocar Papoula-da-chuva"] = {
129706,
},
["Fogos de Artifício Pandarens Cosméticos 4 Principais"] = {
129707,
},
["Fogos de Artifício Pandarens Cosmético 5 Principal"] = {
129708,
},
["Fogos de Artifício Pandarens Cosmético 6 Principal"] = {
129709,
},
["Fogos de Artifício Pandarens Cosmético 7 Principal"] = {
129710,
},
["Raio de Pipa"] = {
129725,
194685,
194803,
},
["Chamas Persistentes"] = {
129727,
129730,
244476,
244477,
244497,
244504,
244505,
244517,
244518,
245184,
356472,
356845,
356846,
359514,
409320,
422604,
},
["Torre Corrompida Visual"] = {
129728,
},
["Velo Dourado Principal"] = {
129737,
},
["Efeito do Velo Dourado"] = {
129743,
},
["Efeito do Velo Dourado 2"] = {
129750,
},
["Efeito do Velo Dourado 3"] = {
129751,
},
["Efeito do Velo Dourado 4"] = {
129752,
},
["Transformação Recruta Capanga Masculino"] = {
129753,
},
["Guarda de Lâmina"] = {
129754,
},
["Prisão Pétrea"] = {
129755,
236514,
290623,
353983,
441779,
1304171,
},
["Feitiço de Teste do Ryan"] = {
129756,
},
["Colher Raiz-de-cobra"] = {
129757,
},
["Feitiço de Teste do Ryan 2"] = {
129759,
},
["Fazenda do Jogador - Evocar Raiz-de-cobra Tentadora"] = {
129760,
},
["Fazenda do Jogador - Evocar Raiz-de-cobra Crescente"] = {
129761,
},
["Fazenda do Jogador - Evocar Raiz-de-cobra Infestada"] = {
129762,
},
["Fazenda do Jogador - Evocar Raiz-de-cobra Ressequida"] = {
129763,
},
["Fazenda do Jogador - Evocar Raiz-de-cobra"] = {
129764,
},
["Fazenda do Jogador - Evocar Raiz-de-cobra Nanica"] = {
129765,
},
["Fazenda do Jogador - Evocar Raiz-de-cobra Sufocada"] = {
129766,
},
["Fazenda do Jogador - Evocar Raiz-de-cobra Enraizada"] = {
129767,
},
["Fazenda do Jogador - Evocar Raiz-de-cobra Retorcida"] = {
129768,
},
["Fazenda do Jogador - Evocar Raiz-de-cobra Selvagem"] = {
129769,
},
["Criança Pandarena Carregando Saco"] = {
129770,
},
["Corrida Contra o Relógio"] = {
129772,
},
["Cena Trólica - Ressuscitando o Deus Trovão - Limpeza"] = {
129774,
},
["Piscina de Mel"] = {
129775,
129776,
130134,
130135,
},
["Limpeza da Cena do Chefe Yaungol"] = {
129778,
},
["Desvanecimento da Cena do Chefe Yaungol"] = {
129779,
},
["Inspirar Defensor do Templo da Garça"] = {
129783,
129786,
129791,
},
["Canalização do Ritual da Estátua, Frente Direita"] = {
129784,
},
["Canalização do Ritual da Estátua, Traseira Direita"] = {
129788,
},
["Canalizar Ritual da Estátua, Traseira Esquerda"] = {
129789,
},
["Canalizar Ritual da Estátua, Frente Esquerda"] = {
129790,
},
["Aura de Carregamento do Ritual da Estátua"] = {
129792,
},
["Langor"] = {
129793,
},
["Vigor Esperançoso"] = {
129794,
},
["Colher Bulbo do Mago"] = {
129796,
},
["Fazenda do Jogador - Evocar Bulbo do Mago Tentador"] = {
129797,
},
["Fazenda do Jogador - Evocar Bulbo do Mago Crescente"] = {
129798,
},
["Fazenda do Jogador - Evocar Bulbo do Mago Infestado"] = {
129799,
},
["Fazenda do Jogador - Evocar Bulbo do Mago Ressequido"] = {
129800,
},
["Fazenda do Jogador - Evocar Bulbo do Mago Nanico"] = {
129801,
},
["Fazenda do Jogador - Evocar Bulbo do Mago Sufocado"] = {
129802,
},
["Fazenda do Jogador - Evocar Bulbo do Mago"] = {
129804,
},
["Fazenda do Jogador - Evocar Bulbo do Mago Enraizado"] = {
129805,
},
["Fazenda do Jogador - Evocar Bulbo do Mago Retorcido"] = {
129806,
},
["Fazenda do Jogador - Evocar Bulbo do Mago Selvagem"] = {
129807,
},
["Suicídio da Estátua Gigante"] = {
129808,
},
["Alfa do Visual dos Jogadores no Reino Espiritual"] = {
129810,
},
["Caos Espiritual"] = {
129811,
},
["Estado Visual do Espírito de Pandaren Cativo"] = {
129813,
},
["Colher Cacto Cortavento"] = {
129814,
},
["Fazenda do Jogador - Evocar Cacto Cortavento Sedutor"] = {
129818,
},
["Fazenda do Jogador - Evocar Cacto Cortavento Crescente"] = {
129819,
},
["Fazenda do Jogador - Evocar Cacto Cortavento Infestado"] = {
129820,
},
["Fazenda do Jogador - Evocar Cacto Cortavento Ressequido"] = {
129821,
},
["Fazenda do Jogador - Evocar Cacto Cortavento Nanico"] = {
129822,
},
["Fazenda do Jogador - Evocar Cacto Cortavento Sufocado"] = {
129823,
},
["Fazenda do Jogador - Evocar Cacto Cortavento"] = {
129824,
},
["Fazenda do Jogador - Evocar Cacto Cortavento Enraizado"] = {
129825,
},
["Fazenda do Jogador - Evocar Cacto Cortavento Retorcido"] = {
129826,
},
["Fazenda do Jogador - Evocar Cacto Cortavento Selvagem"] = {
129827,
},
["Jogador Atordoado e Invis"] = {
129829,
},
["Melodia de Flauta de Pã"] = {
129836,
},
["Cena Completada"] = {
129838,
154695,
},
["Puxar para Perto"] = {
129839,
129840,
129841,
},
["Colher Rapteira"] = {
129843,
},
["Fazenda do Jogador - Evocar Rapteira Tentadora"] = {
129845,
},
["Fazenda do Jogador - Evocar Rapteira Crescente"] = {
129846,
},
["Fazenda do Jogador - Evocar Rapteira Infestada"] = {
129848,
},
["Fazenda do Jogador - Evocar Rapteira Ressequida"] = {
129849,
},
["Fazenda do Jogador - Evocar Rapteira Nanica"] = {
129850,
},
["Fazenda do Jogador - Evocar Rapteira Sufocada"] = {
129852,
},
["Fazenda do Jogador - Evocar Rapteira"] = {
129853,
},
["Fazenda do Jogador - Evocar Rapteira Enraizada"] = {
129854,
},
["Fazenda do Jogador - Evocar Rapteira Retorcida"] = {
129855,
},
["Fazenda do Jogador - Evocar Rapteira Selvagem"] = {
129856,
},
["Estouro de Força"] = {
129858,
},
["Plantar Semente de Campainha"] = {
129863,
},
["Distração de Salyin"] = {
129864,
},
["Quebrar Tábua"] = {
129865,
129871,
},
["Degradado"] = {
129866,
129913,
1241135,
1242619,
1242756,
},
["Test Beam"] = {
129870,
134893,
},
["Quebrar Tábua: Madeira"] = {
129872,
},
["Cervejástico"] = {
129874,
},
["Evocar Baozão"] = {
129875,
},
["Evocar Ningna"] = {
129876,
},
["Evocar Qua-Ro"] = {
129878,
},
["Evocar Suchi"] = {
129879,
},
["Evocar Ás"] = {
129880,
},
["Evocar Kovok -> Veículo"] = {
129882,
},
["Uná Buná"] = {
129884,
},
["Colher Campainha"] = {
129887,
},
["Raio do Luz de Espírito Cativo Resgatado (CSA)"] = {
129890,
},
["Tábuas de Madeira Quebráveis"] = {
129892,
},
["Tábuas de Bambu Quebráveis"] = {
129893,
},
["Pilha de Blocos Quebráveis"] = {
129894,
},
["Poder JxJ 300"] = {
129895,
},
["Resiliência 600"] = {
129896,
},
["Poder JxJ 400"] = {
129897,
},
["Poder JxJ 1000"] = {
129898,
},
["Fazenda do Jogador - Evocar Campainha Tentadora"] = {
129900,
},
["Fazenda do Jogador - Evocar Campainha Crescente"] = {
129902,
},
["Fazenda do Jogador - Evocar Campainha Infestada"] = {
129903,
},
["Fazenda do Jogador - Evocar Campainha"] = {
129904,
},
["Fazenda do Jogador - Evocar Campainha Ressequida"] = {
129905,
},
["Fazenda do Jogador - Evocar Campainha Nanica"] = {
129906,
},
["Fazenda do Jogador - Evocar Campainha Sufocada"] = {
129907,
},
["Fazenda do Jogador - Evocar Campainha Enraizada"] = {
129908,
},
["Fazenda do Jogador - Evocar Campainha Retorcida"] = {
129910,
},
["Fazenda do Jogador - Evocar Campainha Selvagem"] = {
129911,
},
["Quebrar Tábua: Pedra"] = {
129912,
},
["Ira de Chi-Ji"] = {
129917,
},
["Serpente das Nuvens Trovejante Augusta"] = {
129918,
},
["Bênção de Chi-Ji"] = {
129919,
},
["Criar Gatilho de Área de Runa Vermelha Mogu"] = {
129920,
},
["Torrente de Desespero"] = {
129921,
129930,
},
["Aguilhão Venenoso"] = {
129922,
293054,
298528,
313105,
313616,
313622,
1296003,
},
["Efeito Base de Transformação do Sha"] = {
129925,
130458,
133945,
135634,
},
["Dádiva de Chi-Ji"] = {
129926,
129929,
159931,
},
["Câmera Inicial"] = {
129931,
},
["Tigre de Montaria Shado-pan Verde"] = {
129932,
},
["Efeito de Transformação do Sha no Braço Direito"] = {
129933,
130459,
135490,
},
["Tigre de Montaria Shado-pan Azul"] = {
129934,
},
["Tigre de Montaria Shado-pan Vermelho"] = {
129935,
},
["Efeito de Transformação do Braço Esquerdo do Sha"] = {
129941,
130460,
},
["Transformação do Sha"] = {
129943,
130461,
135633,
135635,
135636,
135637,
135639,
},
["Armadilha Rúnica"] = {
129945,
139798,
287412,
353348,
},
["Crédito de Abate de Quid"] = {
129949,
},
["Crédito de Abate de Aetha"] = {
129950,
},
["Prosseguimento"] = {
129953,
141156,
},
["Explosão de Negação"] = {
129957,
129965,
},
["Fluxo"] = {
129960,
},
["Evocar Rato"] = {
129961,
270146,
412374,
412375,
412376,
},
["Efeito de Bolhas da Transformação do Sha"] = {
129967,
130462,
133977,
},
["Expressão - '3'"] = {
129968,
},
["Expressão - '2'"] = {
129969,
},
["Expressão - '1'"] = {
129970,
},
["Ressurreição do Rei Trovão 2"] = {
129971,
},
["Teleporte para Oceano"] = {
129972,
130005,
130006,
130007,
130009,
},
["Plantar Uvas-de-bruxa"] = {
129974,
},
["Plantar Abóbora Jade"] = {
129976,
},
["Plantar Melão Listrado"] = {
129978,
},
["Dinastia de Aço"] = {
129980,
},
["Colher Uvas-de-bruxa"] = {
129983,
},
["Colher Uvas-de-bruxa Roliças"] = {
129984,
},
["Aura de Apagão no Oceano"] = {
129986,
},
["Lâmina de Vento"] = {
129987,
139125,
139136,
},
["Recarga de Ameaça de Thassarian"] = {
129989,
132709,
},
["Recarga de Poder dos Ermos Gélidos"] = {
129990,
},
["Fazenda do Jogador - Evocar Uvas-de-bruxa Selvagem"] = {
129991,
},
["Fazenda do Jogador - Evocar Uvas-de-bruxa Retorcidas"] = {
129992,
},
["Fazenda do Jogador - Evocar Uvas-de-bruxa Tentadoras"] = {
129993,
},
["Fazenda do Jogador - Evocar Uvas-de-bruxa Estourantes"] = {
129994,
},
["Fazenda do Jogador - Evocar Uvas-de-bruxa Crescentes"] = {
129995,
},
["Fazenda do Jogador - Evocar Uvas-de-bruxa Infestadas"] = {
129996,
},
["Fazenda do Jogador - Evocar Uvas-de-bruxa Ressequidas"] = {
129997,
},
["Fase de NPC Teleporte para Oceano"] = {
129998,
},
["Fazenda do Jogador - Evocar Uvas-de-bruxa Roliças"] = {
129999,
},
["Fazenda do Jogador - Uvas-de-bruxa Maduras"] = {
130000,
},
["Fazenda do Jogador - Evocar Uvas-de-bruxa Nanicas"] = {
130001,
},
["Ping em NPC para Teleporte Oceânico"] = {
130002,
},
["Fazenda do Jogador - Evocar Uvas-de-bruxa Sufocadas"] = {
130003,
},
["Fazenda do Jogador - Evocar Uvas-de-bruxa Enraizadas"] = {
130004,
},
["Explosão do Sha Liberado"] = {
130008,
},
["Aura de Listagem de Pandarando todo dia"] = {
130010,
},
["Esferas Ameaçadoras"] = {
130014,
130015,
130016,
130017,
130018,
130019,
130020,
},
["Esfera Ameaçadora"] = {
130021,
},
["Projetar Força"] = {
130024,
},
["Colher Abóbora Jade"] = {
130025,
},
["Colher Abóbora Jade Roliça"] = {
130026,
},
["Combo de Socos"] = {
130027,
},
["Fazenda do Jogador - Evocar Abóbora Jade Tentadora"] = {
130028,
},
["Fazenda do Jogador - Abóbora Jade Estourante"] = {
130029,
},
["Fazenda do Jogador - Evocar Abóbora Jade Crescente"] = {
130030,
},
["Fazenda do Jogador - Evocar Abóbora Jade Infestada"] = {
130031,
},
["Fazenda do Jogador - Evocar Abóbora Jade Ressequida"] = {
130032,
},
["Fazenda do Jogador - Evocar Abóbora Jade Roliça"] = {
130033,
},
["Fazenda do Jogador - Evocar Abóbora Jade Madura"] = {
130034,
},
["Fazenda do Jogador - Evocar Abóbora Jade Nanica"] = {
130035,
},
["Fazenda do Jogador - Evocar Abóbora Jade Sufocada"] = {
130036,
},
["Fazenda do Jogador - Evocar Abóbora Jade Enraizada"] = {
130037,
},
["Fazenda do Jogador - Evocar Abóbora Jade Retorcida"] = {
130038,
},
["Criar Pá Amassada"] = {
131195,
},
["Fazenda do Jogador - Evocar Abóbora Jade Selvagem"] = {
130039,
},
["Combo de Chutes"] = {
130040,
},
["Lavaiaque"] = {
130041,
},
["Colher Melão Listrado"] = {
130042,
},
["Colher Melão Listrado Roliço"] = {
130043,
},
["Fazenda do Jogador - Evocar Melão Listrado Tentador"] = {
130045,
},
["Fazenda do Jogador - Evocar Melão Listrado Estourante"] = {
130046,
},
["Fazenda do Jogador - Evocar Melão Listrado Crescente"] = {
130047,
},
["Fazenda do Jogador - Evocar Melão Listrado Infestado"] = {
130048,
},
["Fazenda do Jogador - Evocar Melão Listrado Ressequido"] = {
130049,
},
["Fazenda do Jogador - Evocar Melão Listrado Roliço"] = {
130050,
},
["Fazenda do Jogador - Evocar Melão Listrado Maduro"] = {
130051,
},
["Fazenda do Jogador - Evocar Melão Listrado Nanico"] = {
130052,
},
["Fazenda do Jogador - Evocar Melão Listrado Sufocado"] = {
130053,
},
["Fazenda do Jogador - Evocar Melão Listrado Enraizado"] = {
130054,
},
["Fazenda do Jogador - Evocar Melão Listrado Retorcido"] = {
130055,
},
["Fazenda do Jogador - Evocar Melão Listrado Selvagem"] = {
130056,
},
["Aura de Desaparecimento do Guerreiro de Terracota"] = {
130067,
},
["Desaparecer com Guerreiro de Terracota"] = {
130068,
},
["Aura de Desaparecimento do Redemoinho de Lâminas"] = {
130070,
},
["Desaparecer com Redemoinho de Lâminas"] = {
130071,
},
["Esmagar Barril em Chamas"] = {
130073,
131120,
131453,
131664,
131831,
131832,
131833,
},
["Parado no Mastro de Equilíbrio"] = {
130074,
130076,
},
["Ressurreição do Rei Trovão 1"] = {
130075,
},
["Estouro de Char"] = {
130080,
},
["Capacete de Mergulho de Emergência Roubado"] = {
130082,
},
["Destruição de Fogo"] = {
130083,
418217,
},
["Meditando"] = {
130084,
131604,
131769,
204637,
206184,
253768,
253810,
309369,
320718,
320728,
320961,
326044,
342964,
342966,
347912,
},
["Conjurar Imagem"] = {
130085,
},
["Bode de Montaria Marrom"] = {
130086,
},
["Contador de adicionais"] = {
130090,
273990,
},
["Nuvem Flutuante Vermelha"] = {
130092,
},
["Estado do Sementino Agourento"] = {
130093,
},
["Remover Contador de adicionais"] = {
130094,
},
["Fazenda do Jogador - Evocar Sementino Agourento"] = {
130095,
},
["Monk Jab Override Glyph Clearing"] = {
130097,
},
["Estado do Visual da Imagem"] = {
130101,
},
["Evocar Anji Luz do Outono"] = {
130102,
131176,
},
["Marcar Missão para Ver Portas"] = {
130103,
},
["Evocar Kun Luz do Outono"] = {
130104,
131175,
},
["Evocar Sun Coração Tenro"] = {
130105,
},
["Aura Temporizadora de Listagem da Missão"] = {
130106,
},
["Desaparecer com Martar"] = {
130107,
},
["Aura de Desaparecimento do Martar"] = {
130108,
},
["Colher Nabo Terrível"] = {
130109,
},
["Fazenda do Jogador - Evocar Nabo Terrível"] = {
130110,
},
["Aura de Desaparecimento do Boca-do-inferno"] = {
130112,
},
["Desaparecer com Boca-do-inferno"] = {
130113,
},
["Garra do Medo"] = {
130115,
140340,
140341,
140342,
140344,
},
["Batida com Pá"] = {
130116,
},
["Desaparecer com Filhotes Sequestrados"] = {
130118,
},
["Aura de Desaparecimento dos Filhotes Sequestrados"] = {
130119,
},
["Terror Liberado"] = {
130120,
},
["Moeda da Sorte de Scotty"] = {
130121,
},
["Bode de Montaria Branco"] = {
130137,
},
["Bode de Montaria Negro"] = {
130138,
},
["Soltar Vespas"] = {
130139,
130161,
},
["Colher Árvore de Flor de Outono"] = {
130140,
},
["Sopro do Sha"] = {
130142,
131027,
131627,
131631,
},
["Fazenda do Jogador - Evocar Árvore de Flor de Outono"] = {
130143,
},
["Infestar Aranhas"] = {
130144,
},
["+10 de Culinária de Pandária"] = {
130145,
130147,
130704,
},
["Evocar Broto Tranquilo"] = {
130146,
},
["Fazenda do Jogador - Evocar Broto de Flor de Outono"] = {
130148,
},
["Evocar Desarmamento do Mestre"] = {
130152,
},
["Onda de Desespero"] = {
130153,
},
["Desaparecimento de Broto Tranquilo"] = {
130155,
},
["Aura de Desaparecimento do Broto Tranquilo"] = {
130156,
},
["Toque Feérico"] = {
130159,
},
["Sorte-sim"] = {
130160,
130165,
130166,
130169,
130180,
130182,
140971,
},
["Disparo Automático Total"] = {
130163,
130630,
133705,
},
["Visual do Broto de Flor de Outono"] = {
130164,
},
["Visual do Broto de Flor da Primavera"] = {
130167,
},
["Colher Árvore de Flor da Primavera"] = {
130168,
},
["Plantar Broto de Flor da Primavera"] = {
130170,
},
["Fazenda do Jogador - Broto de Árvore de Flor da Primavera"] = {
130171,
},
["Fazenda do Jogador - Evocar Árvore de Flor da Primavera"] = {
130172,
},
["Boneca Sorte-sim"] = {
130173,
},
["Visual de Broto de Flor de Inverno"] = {
130174,
},
["Fazenda do Jogador - Evocar Broto de Flor de Inverno"] = {
130175,
},
["Fazenda do Jogador - Evocar Árvore de Flor de Inverno"] = {
130176,
},
["Cirurgia de Foguete"] = {
130177,
},
["Eclipse lunático"] = {
130178,
},
["Soltar Vespas Mártires"] = {
130179,
},
["Feito um Duende"] = {
130181,
130184,
},
["Ruptura do Açúcar"] = {
130183,
},
["Lâmina de Cirurgia"] = {
130185,
},
["Wikky Prestativo"] = {
130186,
130194,
},
["Talho de Laminosserra"] = {
130187,
},
["O poder final: Aura Controladora de Gatilho de Área do Alerta de Jaluu"] = {
130190,
},
["O poder final: Aura Controladora de Gatilho de Área da Conversa sobre Ter Asas de Jaluu"] = {
130193,
},
["Crédito de Abate de Wikky Prestativo"] = {
130200,
},
["Fazenda do Jogador - Ferramenta - Esguichador 1"] = {
130204,
},
["Fazenda do Jogador - Ferramenta - Esguichador 2"] = {
130206,
},
["Jogar Grãos"] = {
130207,
130208,
130209,
130212,
},
["Grito de Morte"] = {
130214,
},
["Detecção de Invis da Missão"] = {
130215,
},
["Fazenda do Jogador - Evocar Ferramentas"] = {
130217,
},
["Baboseira Indecifrável"] = {
130218,
},
["Pancada no Joelho"] = {
130219,
130220,
},
["Aspecto da Fera"] = {
130221,
191384,
},
["Fazenda do Jogador - Ferramenta - Evocar Esguichador 1"] = {
130222,
},
["Fazenda do Jogador - Ferramenta - Desaparecer com Esguichador 1"] = {
130223,
},
["Force Summon Master Disarm"] = {
130224,
},
["Fazenda do Jogador - Ferramenta - Evocar Esguichador 2"] = {
130225,
},
["Fazenda do Jogador - Ferramenta - Desaparecer com Esguichador 2"] = {
130226,
},
["Evocar Teng Malte Fulminante"] = {
130229,
},
["Aura Guardiã de Teng Malte Fulminante"] = {
130230,
},
["Teste - Evocar Vis de Minduim Pessoal"] = {
130232,
},
["Lançamento Reverso de Explosão do Canhão"] = {
130233,
},
["Gatilho da Explosão do Canhão"] = {
130234,
},
["Emissor de Ondas de Pulso 1"] = {
130235,
},
["Gatilho de Agro da Pilha de Neve"] = {
130236,
},
["Explosão do Canhão"] = {
130237,
132807,
274338,
276291,
286505,
},
["Emissor de Ondas de Pulso 2"] = {
130240,
},
["Destruir + Destruído Loop"] = {
130242,
},
["Desfile Rikkitun"] = {
130243,
},
["Player Farm - Criteria Debug - 02 All Infested"] = {
130244,
},
["Player Farm - Criteria Debug - 01 All Parched"] = {
130245,
},
["Lançamento Reverso de Explosão do Barril"] = {
130246,
},
["Gatilho da Explosão do Barril"] = {
130247,
},
["Cerveja Vazante"] = {
130251,
130255,
},
["Fazenda do Jogador - Ferramenta - Desaparecer com Emissor de Ondas de Pulso 1"] = {
130252,
},
["Fazenda do Jogador - Ferramenta - Evocar Emissor de Ondas de Pulso 1"] = {
130253,
},
["Fazenda do Jogador - Ferramenta - Evocar Emissor de Ondas de Pulso 2"] = {
130254,
},
["Fazenda do Jogador - Ferramenta - Desaparecer com Emissor de Ondas de Pulso 2"] = {
130256,
},
["Lançamento Reverso de Veículo de Montaria (Assento 2 Aliança, Assento 3 Horda)"] = {
130258,
},
["Dúvida"] = {
130267,
313189,
329438,
401492,
443438,
448562,
1278214,
},
["Evocar o Mestre da Fuga"] = {
130270,
},
["Invis de Missão de Monge"] = {
130271,
},
["Evocar o Mestre Tod"] = {
130272,
},
["Evocar o Mestre Interromper"] = {
130273,
},
["Evocar Atordoamento do Mestre"] = {
130274,
},
["Evocar Puxão Mestre"] = {
130275,
},
["Evocar Rolamento do Mestre"] = {
130276,
},
["Evocar Mastro de Equilíbrio"] = {
130278,
},
["Evocar Adicionar Mastro de Equilíbrio"] = {
130279,
131471,
},
["Iluminação"] = {
130283,
243470,
255343,
287299,
291372,
292878,
294468,
294469,
294470,
303992,
306589,
307868,
320162,
321387,
321388,
321390,
358441,
382657,
387993,
391586,
414138,
414378,
416271,
416273,
417970,
417971,
418485,
418488,
427062,
427552,
431423,
1217242,
1218313,
1226758,
1226761,
1228430,
1236652,
1248807,
1248820,
1248822,
1248900,
1248948,
1248990,
1248995,
1248998,
1249004,
1249007,
1315946,
},
["Pulso de Conquista de Elegon"] = {
130284,
},
["Expurgar Todas as Penalidades"] = {
130286,
},
["Giro das Trevas"] = {
130288,
130289,
},
["Surto de Desespero"] = {
130292,
130293,
},
["[DNT] Create Noise Cancelling Zone on Zor'lok"] = {
130296,
},
["Trombada"] = {
130302,
148313,
148315,
151788,
151789,
151791,
253712,
278232,
341928,
357367,
357371,
373929,
401192,
},
["Create Bonus Noise Cancelling Area Trigger [DNT]"] = {
130303,
},
["Desaparecer com Todas as Evocações (Missão do Tubarão dos Pescadores)"] = {
130304,
},
["MoP: Aura de Início do Filme de Introdução da Horda"] = {
130305,
},
["Desaparecer com Taylor e Lusshan"] = {
130307,
},
["Patas Sujas"] = {
130308,
130313,
1284800,
},
["Bola de Terra"] = {
130310,
},
["Chamas de Poder"] = {
130317,
130388,
425606,
425610,
},
["The Mission: Teleport Player"] = {
130321,
},
["Barril de Garça"] = {
130322,
},
["Evocar Girocóptero do Celesfogo"] = {
130323,
},
["Canção da Harmonia"] = {
130325,
},
["Charada de Aço"] = {
130326,
},
["Chamar Ataque Aéreo"] = {
130373,
131071,
131072,
275356,
275357,
275387,
275426,
275427,
275438,
275449,
448017,
},
["Marcar Alvo"] = {
130374,
130375,
130376,
130377,
186849,
186851,
186852,
186858,
186860,
186867,
186868,
252103,
285800,
285801,
286098,
286099,
333543,
432171,
},
["Cuspir Fogaréu"] = {
130389,
},
["Correntes de Jaspe"] = {
130395,
130403,
130404,
},
["Foguete Torpedo"] = {
130396,
130721,
131284,
131458,
133728,
133730,
133941,
157601,
157603,
},
["Aura do Caos"] = {
130397,
163535,
174857,
427555,
451695,
463270,
},
["Saltar em Mola"] = {
130398,
},
["Picaretada"] = {
130406,
261227,
370545,
},
["Mistério das Brumas"] = {
130407,
},
["MoP: REPRODUZIR Filme de Introdução da Horda"] = {
130409,
},
["Evocar Xhu'daggab"] = {
130410,
131868,
},
["Aura do Filme A Arte da Guerra"] = {
130412,
},
["Sinalizador Nazgrim"] = {
130415,
130871,
},
["Cosmetic - HoldRifle and Kneel"] = {
130416,
},
["Talho e Estocada"] = {
130417,
},
["Estocada Heroica"] = {
130418,
135818,
273767,
},
["Golpe de Escudo"] = {
130419,
},
["Filme da Saída do Balão Pandaren"] = {
130420,
132212,
},
["Aura de Temporização do Filme da Saída do Balão Pandaren"] = {
130422,
132211,
},
["Missão Empurrar o Pico da Serenidade"] = {
130425,
130426,
130427,
130428,
130429,
130430,
130431,
131473,
},
["Preparar Poções"] = {
130435,
},
["Reflexão Calma"] = {
130436,
},
["Autoimolação"] = {
130443,
},
["Efeito do Sinalizador de Sully"] = {
130444,
130545,
},
["Explosão da Carroça de Guerra"] = {
130445,
},
["Evocar Torreta do Girocóptero"] = {
130446,
},
["Aura de Girocóptero Anti-Bob"] = {
130455,
},
["Runas de Xhu'daggab"] = {
130456,
},
["Runas do Diabrete Selvagem"] = {
130457,
},
["Explosão de Raiva"] = {
130464,
130465,
},
["Ivory Starling Cosmetic"] = {
130467,
},
["Sinalizador do Sully"] = {
130469,
130546,
},
["Mordida Indisciplinada"] = {
130478,
},
["Batida Projetada"] = {
130479,
},
["Disparar Dummy de Explosões"] = {
130482,
},
["Quilen Statuette Despawn Aura"] = {
130484,
},
["Quilen Statuette Despawn"] = {
130485,
},
["Encontrão com Escudo"] = {
130488,
},
["Olhar de Ga'trul"] = {
130489,
},
["Cosmetic - Combat Attack Unarmed Variant"] = {
130490,
},
["Cosmetic - Kneel (Force Tier)"] = {
130491,
},
["Fogo da Artilharia"] = {
130495,
130496,
130497,
285669,
285670,
442710,
},
["Evocar Girocóptero do Rogers"] = {
130499,
},
["Conquista Passiva [DNT]"] = {
130501,
},
["Explosão do Navio 1"] = {
130502,
},
["Carga da Carroça de Guerra"] = {
130504,
},
["Enraizar com Congelamento Colorido"] = {
130508,
},
["Não Lance Feitiços em Mim"] = {
130509,
},
["Míssil do Barril da Carroça de Guerra"] = {
130511,
},
["Foguetes Bêbados da Carroça de Guerra"] = {
130512,
},
["Explosão do Navio"] = {
130513,
139560,
205995,
},
["Fogos de Artifício dos Explosivos 3"] = {
130520,
},
["Machadada"] = {
130521,
137732,
185177,
279003,
311549,
343592,
343596,
343598,
343600,
343602,
1222853,
},
["Efeito da Explosão dos Suprimentos"] = {
130523,
},
["Alvo Jogador Aleatório"] = {
130526,
},
["Cai dentro do combate"] = {
130528,
130530,
},
["Queimando coisas"] = {
130529,
135453,
},
["Sha Pillar Channel"] = {
130531,
},
["Explosão do Navio 2"] = {
130532,
},
["Explosão do Navio 3"] = {
130533,
},
["Rapidez do Espírito"] = {
130534,
139794,
276266,
},
["Gatilho de Área Criar Runa Verde Mogu"] = {
130535,
},
["Explosão do Navio - Navio 10"] = {
130536,
},
["Explosão do Navio - Final"] = {
130537,
},
["De Frente pro Raio de Canal"] = {
130538,
},
["Explosão do Navio - Navio 11"] = {
130540,
},
["Explosão do Navio - Navio 8"] = {
130541,
},
["Explosão do Navio - Navio 9"] = {
130542,
},
["Barricada Estourada"] = {
130547,
130867,
},
["Explosão de Madeira"] = {
130548,
130556,
137662,
144381,
144382,
238464,
284489,
},
["Bunny de Evocar Míssil de Barricada 1"] = {
130553,
130862,
141299,
},
["Evocar Bunny de Míssil da Barricada 2"] = {
130554,
130581,
130876,
130882,
},
["Tendas em Chamas"] = {
130555,
},
["Kypari Pillars Channel"] = {
130557,
},
["Bunny de Evocar Explosão de Barricada 1"] = {
130558,
130864,
141302,
},
["Explosão da Barricada"] = {
130561,
},
["Explosões da Barricada Rápidas"] = {
130562,
},
["Carregar Munição"] = {
130563,
246201,
246311,
},
["Vômito de Tubarão"] = {
130564,
},
["Desaparecimento à Distância do Evocador"] = {
130569,
},
["Summon Slimy Fish-Getter"] = {
130571,
},
["Gatilho Geral 10 para Espiões Abandonarem os Atores"] = {
130573,
},
["Forçar Gatilho Geral 10 para Espiões Abandonarem os Atores"] = {
130574,
},
["Visual de Evocar Mantídeo"] = {
130575,
},
["Mantid Scent Visual"] = {
130576,
},
["Fedor Insuportável"] = {
130577,
407189,
407351,
407426,
407437,
411940,
411947,
411950,
411964,
411965,
411966,
412049,
},
["Evocar Bunny de Míssil da Barricada 3"] = {
130579,
130879,
130887,
},
["Evocar Bunny de Míssil da Barricada 4"] = {
130580,
130880,
},
["Imolação - Em Si"] = {
130585,
},
["Summon Slimy Brewstealer"] = {
130591,
},
["Disparar Bunnies de Míssil da Barricada 1-2"] = {
130605,
130863,
},
["Disparar Bunnies de Míssil da Barricada 3-4"] = {
130606,
130881,
},
["[DNT] Injured"] = {
130607,
},
["Bravura dos Anciãos"] = {
130609,
},
["Monge"] = {
130610,
137022,
462088,
},
["[DNT] Dummy Heal"] = {
130612,
},
["Brewmaster Vendor Visual Aura"] = {
130619,
},
["Ga'trul confrontado"] = {
130623,
},
["Círculo Demoníaco Maior: Teleporte"] = {
130624,
},
["Teleporte de Ga'trul"] = {
130625,
},
["A ferramenta certa: Evocar Ga'trul"] = {
130626,
},
["A ferramenta certa: Evocar Rell"] = {
130627,
},
["Ataque ao Posto Garrosh'ar"] = {
130628,
130729,
130797,
},
["Faca de Vela"] = {
130632,
},
["Folhas de Linha"] = {
130633,
},
["Ameaçar Mestre Cervejeiro Bô"] = {
130635,
},
["Alerta de Sobrecarregado"] = {
130638,
},
["Got A Big'un"] = {
130639,
130640,
},
["Canhão da Aliança na Intro da Horda ATINGE"] = {
130641,
},
["Canhão da Aliança na Intro da Horda ATINGE (VISUAL)"] = {
130642,
},
["O Ganchuk"] = {
130643,
131083,
},
["Spray Pavoroso Marcador (Cheng Kang)"] = {
130644,
},
["Spray Pavoroso Marcador (Yang Guoshi)"] = {
130645,
},
["Spray Pavoroso Marcador (Jinlun Kun)"] = {
130646,
},
["Espírito da Vida"] = {
130649,
},
["Espírito da Água"] = {
130650,
224204,
},
["Sorte do Lótus"] = {
130653,
},
["Pedra-ladina Tensa"] = {
130655,
},
["Pedra-ladina do Assassino"] = {
130656,
},
["Ametista Imperial do Assassino"] = {
130657,
},
["Ametista Imperial Tensa"] = {
130658,
},
["Jinyu: Segurando 3 Barris"] = {
130659,
},
["Jinyu: Segurando 2 Barris"] = {
130660,
},
["Jinyu: Segurando 1 Barril"] = {
130661,
},
["Fogo Antiaéreo do Retalhador"] = {
130663,
},
["Fuso de Seda"] = {
130665,
},
["Beemote Indisciplinado"] = {
130678,
},
["Faxina na casa: Kit de Anim do Barril de Juga"] = {
130681,
},
["Girocóptero Avariado"] = {
130682,
130894,
},
["Girocóptero Avariado 2"] = {
130683,
},
["Gatilho Geral 7 para Hisek"] = {
130684,
},
["Gatilho Geral 29 para Hisek"] = {
130685,
},
["Forçar Gatilho Geral 7 para Kor'ik"] = {
130689,
},
["Forçar Gatilho Geral 29 para Kor'ik"] = {
130694,
},
["Portal: Aldeia do Mel"] = {
130696,
},
["Gatilho Geral 11 para Hisek"] = {
130697,
},
["Efeito de Portal: Aldeia do Mel"] = {
130698,
},
["Forçar Gatilho Geral 11 para Hisek"] = {
130699,
},
["Aura de Violência"] = {
130700,
355841,
355849,
355855,
},
["Influência Destrutiva"] = {
130701,
145075,
},
["Portal: Aldeia Pata'don"] = {
130702,
},
["Efeito de Portal: Aldeia Pata'don"] = {
130703,
},
["Velado"] = {
130706,
367512,
367572,
371446,
},
["Movimento de Tentáculo Mascote [DND]"] = {
130707,
130708,
130709,
},
["Trilhas de Disparos de Canhão da Aliança na Intro da Horda ESPECIAL"] = {
130717,
},
["Evocar Mestre do Girocóptero do Celesfogo, Sul da Cidade"] = {
130720,
},
["Cadáver Mushan Ensanguentado"] = {
130722,
},
["Fim da Cena Brumas Adentro"] = {
130723,
},
["Corte no Larápio Saurok"] = {
130724,
},
["Evocar Mestre do Girocóptero do Celesfogo, Retalhador 1"] = {
130725,
},
["Tentáculo de Jade"] = {
130726,
},
["Bode Doido de Kafa"] = {
130730,
},
["Espirofoguetes"] = {
130731,
},
["Enxameador Corrompido"] = {
130744,
1301331,
},
["Tentando Equipar a Bolsa"] = {
130747,
},
["Excepcional de Força (Escalonando)"] = {
130749,
},
["Pedestal da Esperança: Teleporte de Chi Ji para Fantasmas"] = {
130751,
},
["Domo Balrissa: Teleporte de Chi Ji para Fantasmas"] = {
130752,
},
["Pavilhão Angkhal: Teleporte de Chi Ji para Fantasmas"] = {
130753,
},
["Fogo na Belonave Cosmético"] = {
130755,
},
["Maior de Aparo"] = {
130758,
},
["Vênus"] = {
130759,
},
["Ritual Kunzen Cosmético"] = {
130765,
},
["Aríete de Ovelha"] = {
130769,
371244,
},
["The Mariner's Revenge: Jiao Wounded All"] = {
130771,
},
["Tacar Pedra"] = {
130775,
130777,
163077,
191509,
191530,
},
["Visual de Mariposa Matriarca"] = {
130776,
},
["Meu olho!"] = {
130785,
},
["Dá as calças!"] = {
130788,
},
["Ping em Sully"] = {
130789,
},
["HMC Dummy Effect Periodic Aura A"] = {
130792,
199826,
},
["Evocar Mestre do Girocóptero do Celesfogo, Global na Cidade"] = {
130794,
},
["Evocar Armadilha de Banana"] = {
130802,
},
["Aura de Filme A Ordem do Rei"] = {
130804,
},
["MoP: REPRODUZIR Filme de Introdução da Aliança"] = {
130805,
},
["Evocar Fantasma de Urnas - Mestre"] = {
130806,
},
["Cosmético - Apontar Rifle, Ajoelhar e Disparar"] = {
130808,
130809,
168048,
},
["Prep de Teleporte"] = {
130810,
130832,
},
["Cancelar Apagão"] = {
130812,
},
["Barris Explosivos - Voando"] = {
130813,
},
["Enviado da Aliança: Evocar Mishka"] = {
130814,
},
["O custo da guerra: Evocar Rell"] = {
130815,
},
["Caixas Explosivas - Voando"] = {
130816,
},
["Bolsas Explosivas - Voando"] = {
130817,
},
["Você Não Pegar!"] = {
130818,
},
["Chapéu Estiloso"] = {
130819,
130820,
130822,
},
["Podre"] = {
130825,
433099,
433649,
},
["Efeito de Sinalizador Explosivo"] = {
130826,
130873,
},
["Evocar Mestre do Girocóptero do Celesfogo, Nau 1"] = {
130829,
},
["Que nojo!"] = {
130830,
},
["Explodir Nabo Podre"] = {
130831,
},
["Teleporte Demoníaco"] = {
130833,
130842,
211705,
211706,
221758,
},
["Arremessar Balde d'Água - Peões"] = {
130835,
},
["Desleixado"] = {
130836,
},
["Chumbado"] = {
130838,
},
["Missão - Final dos Shado-pan - Ping - Jogador tem 25% ou menos dos Pontos de Vida"] = {
130839,
},
["Missão - Final dos Shado-pan - Ping - Jogador tem 50% ou menos dos Pontos de Vida"] = {
130841,
},
["Tentáculo Mascote"] = {
130843,
},
["Carregar Madeira"] = {
130846,
131791,
160888,
167958,
244453,
258648,
268469,
329640,
},
["Evocar Mestre do Girocóptero do Celesfogo, Nau 2"] = {
130847,
},
["Chuva de Meteoros"] = {
130848,
130849,
130850,
165864,
214553,
214560,
214561,
214564,
214565,
284408,
1264126,
1264128,
1264129,
1264130,
1288400,
1291767,
1291769,
1291770,
1291771,
},
["Terrivelmente Ferido"] = {
130852,
},
["Cosmético - Mãos Quentes"] = {
130853,
},
["Marcador de Explosivos"] = {
130856,
},
["Enviado da Aliança: Ping em Teng 01"] = {
130858,
},
["Enviado da Aliança: Ping em Sunke Khang"] = {
130859,
},
["Patrulhas da Defesa do Celesfogo"] = {
130860,
},
["Fingir de Morto Permanente (Atordoado, Somente Anim)"] = {
130865,
},
["Enviado da Aliança: Evento de Conclusão"] = {
130866,
},
["Enviado da Aliança: Evocar Daniel"] = {
130868,
},
["Enviado da Aliança: Evocar Stanton"] = {
130869,
},
["Enviado da Aliança: Carregando Fuzileiro 01"] = {
130870,
},
["Enviado da Aliança: Carregando Fuzileiro 02"] = {
130872,
},
["Enviado da Aliança: Carregando Fuzileiro 03"] = {
130874,
},
["Definir Rep do Ladino"] = {
130877,
},
["Estrondo do Nabo"] = {
130878,
},
["Evocar Paraquedas do Celesfogo"] = {
130883,
},
["Evocar Bunny de Míssil da Barricada 5"] = {
130884,
},
["Evocar Bunny de Míssil da Barricada 6"] = {
130885,
},
["Disparar Bunnies de Míssil da Barricada 5-6"] = {
130886,
},
["Iaque Furioso"] = {
130895,
},
["Impacto Vil"] = {
130900,
154221,
167092,
174422,
174729,
178837,
181131,
181132,
181134,
181871,
183868,
186214,
186216,
186820,
193545,
195884,
197613,
197624,
200582,
206433,
208426,
209017,
215848,
215849,
217522,
217523,
217524,
217525,
217802,
222156,
229056,
230484,
230487,
236566,
238489,
238490,
239635,
239636,
240381,
241688,
241689,
241690,
241691,
248624,
248626,
249887,
254147,
389277,
423087,
423093,
423097,
},
["Enviado da Aliança: Ping em Stanton"] = {
130901,
},
["Bolsa de Gelo"] = {
130902,
130968,
},
["Enviado da Aliança: Ping em Daniel"] = {
130903,
},
["Enviado da Aliança: Ping em Mishka 01"] = {
130904,
},
["Enviado da Aliança: Ping em Mishka 02"] = {
130905,
},
["Dúvida Perturbadora"] = {
130906,
130910,
130911,
130912,
259868,
},
["Enviado da Aliança: Ping em Teng 02"] = {
130907,
},
["Enviado da Aliança: Ping em Sunke Khang 02"] = {
130909,
},
["forçar"] = {
130921,
},
["fazer a garça fazer alguma coisa"] = {
130922,
},
["Rejeição"] = {
130925,
1270528,
1270529,
},
["Enviado da Aliança: Limpeza"] = {
130927,
},
["Moscas Asinha"] = {
130928,
130930,
130931,
130934,
},
["Submergir Abóbora"] = {
130929,
130932,
},
["Demolir os Demolidores"] = {
130933,
133089,
},
["Teleporte de Portal Demoníaco"] = {
130936,
130943,
130944,
130945,
130946,
130947,
},
["Filme da Queda da Belonave"] = {
130937,
},
["Espinhos Agarrantes"] = {
130939,
},
["voo"] = {
130941,
},
["Lançamento de Feitiços de Wrathion 02"] = {
130942,
},
["Desmarcar a Si"] = {
130949,
},
["Lançamento de Feitiços de Wrathion 03"] = {
130950,
},
["Evocar Belonave da Aliança"] = {
130951,
},
["Paraquedas do Celesfogo"] = {
130952,
185004,
186356,
},
["Mudança de Fase de Ga'trul"] = {
130954,
},
["Gatilho do General Nazgrim 1"] = {
130959,
},
["Corda de Rapel"] = {
130960,
261721,
},
["Evocar Belonave da Aliança - Saída"] = {
130961,
},
["Filho de Gailleon"] = {
130965,
},
["Dissipar 2"] = {
130967,
},
["Aura de Corda de Rapel"] = {
130970,
131992,
261744,
},
["Cápsula de Pólvora"] = {
130973,
130994,
},
["Efeito no Chão do Sha 1"] = {
130974,
},
["Vermingue Adormecido"] = {
130979,
130983,
},
["Porco Feliz"] = {
130984,
},
["Comer Porquim"] = {
130986,
},
["Porco Sonolento"] = {
130990,
},
["Crédito de Abate de Doren"] = {
130992,
},
["Ping em Doren"] = {
130993,
},
["Evocar Torreta da Belonave, Esquerda"] = {
130996,
},
["Evocar Torreta da Belonave, Meio"] = {
130997,
},
["Evocar Torreta da Belonave, Direita"] = {
130998,
},
["Evocar Nazgrim (MESTRE)"] = {
131001,
},
["Evocar Zin"] = {
131006,
},
["Mudança de Fase de Konk"] = {
131008,
},
["Ovo de Aranha Cosmético"] = {
131009,
},
["Tentáculos do Sha"] = {
131011,
131012,
},
["Estouro do Saco de Ovos"] = {
131013,
1262627,
},
["Interlúdio - Final Naval"] = {
131014,
},
["Conjunto de Anim do Girocóptero, MountFlightRun"] = {
131017,
},
["Conjunto de Anim do Girocóptero, MountFlightBackwards"] = {
131018,
},
["Conjunto de Anim do Girocóptero, CustomSpell01"] = {
131019,
},
["Conjunto de Anim do Girocóptero, Takeoff + MountFlightRun"] = {
131020,
},
["Prematuro"] = {
131021,
},
["Evocar Filhote de Teia do Eco"] = {
131023,
},
["Conjunto de Anim do Girocóptero, Chão"] = {
131025,
},
["Rebarbas do Sha"] = {
131031,
131032,
},
["Toxina Teia do Eco"] = {
131033,
},
["[DNT] Make Player Vehicle"] = {
131035,
},
["Presas de Brasa"] = {
131036,
},
["Sangue Escaldante"] = {
131040,
213686,
},
["Fingir de Morto Permanente (Poça de Sangue e Moscas)"] = {
131041,
407677,
},
["Gongo do Desafio"] = {
131042,
},
["Batida Trovejante"] = {
131043,
139379,
289937,
369703,
},
["Investida do Sha"] = {
131044,
},
["Player Farm - Harvest Rep"] = {
131047,
},
["Círculo Monástico"] = {
131048,
},
["Gongável"] = {
131049,
131050,
},
["Acender o Braseiro Forte"] = {
131051,
},
["Marca de Korven"] = {
131052,
},
["The Mission Scene - JF"] = {
131057,
},
["The Mission Scene End"] = {
131059,
},
["Criar Arado Superior"] = {
131060,
},
["Carregar Estado do Canhão Pandaren"] = {
131062,
},
["Segurando Pulverizador Antigo"] = {
131063,
},
["Segurando Regador"] = {
131064,
163424,
},
["Segurando Arado"] = {
131065,
},
["Soco de Capanga"] = {
131066,
313795,
339926,
352322,
},
["Injetar Toxina"] = {
131067,
131068,
},
["Impulso com Escudo"] = {
131070,
135519,
135521,
204133,
204141,
},
["Feral Spirit Mastery Effect"] = {
131073,
},
["Ataque do girocóptero"] = {
131074,
131075,
},
["Segurando Sombrinha"] = {
131076,
},
["Detecção Espiritual"] = {
131082,
},
["Corrosão Âmbar"] = {
131085,
},
["Esmagar Rosto"] = {
131090,
},
["Arremesse Sementes de Uvas-de-bruxa"] = {
131093,
},
["Arremesse Sementes de Abóbora Jade"] = {
131094,
},
["Arremesse Sementes de Melão Listrado"] = {
131095,
},
["Dúvida Esmagadora"] = {
131097,
131098,
282432,
282437,
287762,
322262,
327474,
336581,
1271463,
},
["Evocar Mestre Boi"] = {
131102,
},
["Dúvida Sorrateira"] = {
131105,
131106,
131107,
},
["Mordida de Tubarão"] = {
131109,
142293,
223968,
268623,
268624,
},
["[DNT] Shark Attack"] = {
131111,
},
["Batida de Barril"] = {
131124,
155397,
155398,
155417,
155418,
256589,
256594,
},
["Bolha de Cerveja"] = {
131127,
131143,
131157,
},
["Cosmetic - Parachute Back-Pack"] = {
131129,
},
["Rasgo de Garra"] = {
131130,
134366,
251176,
259374,
264681,
270331,
271145,
311109,
317077,
330815,
331045,
331072,
340016,
375201,
384366,
400050,
454613,
1232354,
1264398,
},
["Recuperação do Ajudante"] = {
131132,
},
["Chen Carrega um Barril"] = {
131144,
},
["Caça Sangrenta"] = {
131145,
},
["Sedento de Sangue"] = {
131147,
135544,
141851,
148655,
173414,
256313,
256315,
311343,
445406,
445407,
445419,
445452,
445909,
445916,
471186,
1285600,
1320602,
},
["Brew Bubble Summon Trigger"] = {
131148,
},
["Brew Bubble Summon Effect"] = {
131149,
},
["Marca do Guepardo"] = {
131151,
},
["Glifo do Leopardo"] = {
131152,
},
["Vareta de Cutucar"] = {
131154,
265699,
},
["Boneco da Haste de Montaria"] = {
131158,
},
["Brew Bubble Instakill"] = {
131161,
},
["Equilibrar-se no Mastro de Equilíbrio"] = {
131163,
},
["Chamado Medonho"] = {
131164,
131167,
257032,
387391,
387392,
387393,
},
["Knock on Wood: Force Reaction"] = {
131165,
},
["Espantalho Pandarênico"] = {
131171,
},
["Veneno Deimoscama"] = {
131173,
},
["Arrancar"] = {
131177,
186839,
199652,
235964,
247687,
267633,
276797,
336795,
393514,
432585,
1299680,
1299682,
1299684,
1299703,
1301681,
1301690,
1312811,
1312812,
},
["Espantalho Pandarênico - Corvo"] = {
131178,
},
["Announce Akkokoz Spawn"] = {
131179,
},
["Announce Shoxtik Spawn"] = {
131180,
},
["Announce Terror Spawn"] = {
131181,
},
["Estilhaços de Âmbar"] = {
131182,
131183,
131184,
131185,
131186,
},
["Limpar Plantação"] = {
131187,
},
["Segurando Pá"] = {
131188,
},
["Ship Explosion 4"] = {
131189,
},
["Pilhagem"] = {
131190,
151797,
155380,
166787,
431680,
432526,
432527,
432528,
437470,
437639,
437682,
437683,
},
["Airship Crash 1"] = {
131192,
},
["Evocar Girocóptero de Doren"] = {
131194,
},
["Evocar Malik"] = {
131196,
131427,
},
["Evocar Zor'lok"] = {
131197,
},
["Grito de Batalha"] = {
131198,
369788,
392334,
405668,
418062,
424419,
426035,
448384,
448399,
1241562,
1275878,
1295161,
},
["Uivo da Matricarca do Covil"] = {
131199,
},
["Foguete da Flor de Jade"] = {
131200,
131258,
146649,
},
["Grito de Zor'lok"] = {
131201,
},
["Açoite Serrilhado"] = {
131203,
143327,
143328,
145370,
145381,
155701,
},
["Caminho da Serpente de Jade"] = {
131204,
},
["Caminho do Malte"] = {
131205,
},
["Caminho do Shado-pan"] = {
131206,
},
["Cosmetic Fire"] = {
131207,
},
["Em Luto"] = {
131208,
},
["Foguete da Flor de Outono"] = {
131210,
131256,
146651,
},
["Equipamento do Faz-tudo Brilhante"] = {
131211,
},
["Equipamento do Faz-tudo Fraturado"] = {
131212,
},
["Equipamento do Faz-tudo Preciso"] = {
131213,
},
["Equipamento do Faz-tudo Rápido"] = {
131214,
},
["Equipamento do Faz-tudo Rígido"] = {
131215,
},
["Equipamento do Faz-tudo Suave"] = {
131216,
},
["Equipamento do Faz-tudo Faiscante"] = {
131217,
},
["Equipamento do Faz-tudo Sutil"] = {
131218,
},
["Teleporte Zen"] = {
131220,
},
["Zen"] = {
131221,
},
["Caminho do Rei Mogu"] = {
131222,
},
["Runty Visual: Witchberries"] = {
131224,
},
["Caminho do Sol Poente"] = {
131225,
},
["Runty Visual: Striped Melon"] = {
131227,
},
["Caminho do Boi Negro"] = {
131228,
},
["Caminho da Mitra Escarlate"] = {
131229,
},
["Coletar Água de Mil Anos"] = {
131230,
},
["Caminho da Lâmina Escarlate"] = {
131231,
},
["Caminho do Necromante"] = {
131232,
},
["À Sombra"] = {
131233,
449682,
461890,
469970,
},
["Sombras Adentro"] = {
131235,
176519,
176521,
176522,
183666,
183789,
197414,
245856,
245864,
245871,
422965,
},
["Evocar Kil'ruk"] = {
131236,
},
["Runty Visual: Jade Squash"] = {
131237,
},
["Runty Visual: Enigma Seed"] = {
131238,
},
["Runty Visual: Magebulb"] = {
131239,
},
["Runty Visual: Raptorleaf"] = {
131240,
},
["Runty Visual: Snakeroot"] = {
131242,
},
["Runty Visual: Songbell"] = {
131243,
},
["Runty Visual: Windshear Cactus"] = {
131244,
},
["Caminho do Desafiante"] = {
131245,
131246,
131247,
131248,
131249,
131250,
131251,
131252,
131253,
},
["Canalização da Flor de Jade"] = {
131254,
},
["Chamar Trabalhadores"] = {
131257,
368528,
368763,
},
["Teleportado"] = {
131263,
131265,
131277,
1243416,
},
["Enxame de Insetos"] = {
131272,
131273,
131274,
131275,
},
["Evocar Gina Garra de Barro"] = {
131280,
},
["Vote 1 Complete"] = {
131281,
},
["Mestre Espreitador"] = {
131283,
},
["Erupção Sônica"] = {
131287,
131290,
131292,
},
["Proteção da Morte"] = {
131288,
207273,
},
["Duplo da Passagem de Bombardeio do Girocóptero"] = {
131291,
},
["Player Farm - Criteria Debug - 03 All Wiggling"] = {
131293,
},
["Player Farm - Criteria Debug - 04 All Alluring"] = {
131294,
},
["Player Farm - Criteria Debug - 05 All Smothered"] = {
131295,
},
["Player Farm - Criteria Debug - 06 All Wild"] = {
131296,
},
["Player Farm - Criteria Debug - 07 All Runty"] = {
131297,
},
["Player Farm - Criteria Debug - 08 All Tangled"] = {
131298,
},
["Player Farm - Criteria Debug - 09 All Bursting"] = {
131299,
},
["Player Farm - Criteria Debug - 10 All Growing"] = {
131300,
},
["Player Farm - Criteria Debug - 11 All Ripe"] = {
131301,
},
["Player Farm - Criteria Debug - 12 All Plump"] = {
131302,
},
["Monk Quest Invis (TEST)"] = {
131304,
},
["Player Farm - Criteria Debug - 00 All Tilled Soil"] = {
131305,
},
["Evocar Monstro de Depuração"] = {
131306,
},
["Minigostosura Mágica"] = {
131307,
},
["Cheio de Dúvida"] = {
131308,
131812,
},
["Vômito Aquoso"] = {
131315,
},
["Cerveja Derramada"] = {
131316,
},
["Foguete da Aliança"] = {
131317,
171072,
},
["Foguete da Horda"] = {
131318,
171073,
},
["Energizar Lâminas"] = {
131320,
},
["Vote 3 Complete"] = {
131323,
},
["Desenterrar Cadáver"] = {
131325,
},
["Pegou um Vermingue"] = {
131327,
},
["Pegou uma Águia-das-planícies"] = {
131328,
},
["Pegou uma Cornopelo"] = {
131330,
},
["Evocar Nana Garra de Barro"] = {
131332,
},
["Vote 4 Complete"] = {
131334,
},
["Poção Ardente de Xaril"] = {
131337,
131340,
},
["Brawl Sound - Alliance, Fight (DNT)"] = {
131338,
},
["Trapos de Tecido"] = {
131339,
},
["Priorities - Update Phases/Flag Tracking"] = {
131341,
},
["Priorities - Update Phases/Un-Flag Tracking"] = {
131342,
},
["Poção de Cura de Xaril"] = {
131343,
131344,
},
["Crédito de Encontrar o Prefeito"] = {
131345,
},
["Mão do Manipulador"] = {
131346,
},
["Planar"] = {
131347,
196353,
197130,
197154,
220444,
230255,
257023,
320521,
358731,
358733,
358734,
358735,
358736,
369733,
465733,
471217,
1258009,
1266494,
1267209,
},
["Visual do Horror Gélido"] = {
131348,
},
["Vote 5 Complete"] = {
131349,
},
["Vote 6 Complete"] = {
131351,
},
["Fogos de Artifício de Pandária"] = {
131353,
},
["Airship Crash 2"] = {
131354,
},
["Pó de Vinhas Emaranhadas"] = {
131355,
203319,
},
["Horror Gélido"] = {
131356,
},
["Evocar Kai-Lin"] = {
131357,
},
["Airship Crash 3"] = {
131358,
},
["General Trigger 7 to Gi-Oh"] = {
131362,
},
["Force General Trigger 7 to Gi-Oh"] = {
131363,
},
["Evocar Guia"] = {
131365,
},
["Cancelar Mod Aura Visão"] = {
131366,
},
["Iniciar Tour"] = {
131367,
},
["Cosmetic - Parachute"] = {
131372,
141430,
371726,
},
["Evocar Gina"] = {
131373,
149357,
},
["Evocar Nana"] = {
131374,
},
["Bater de Medo"] = {
131375,
},
["Maldição de Ga'trul"] = {
131379,
131380,
},
["Efeitos de Sha de Nazgrim"] = {
131382,
},
["Poça de Feromônios"] = {
131383,
131384,
},
["Chuva de Feromônios"] = {
131386,
},
["Tremor Secundário"] = {
131388,
131389,
131393,
143712,
157853,
164933,
193167,
193171,
210712,
273221,
362025,
369650,
369651,
373500,
386398,
386400,
395667,
395668,
395669,
1260188,
1260190,
1273067,
1273077,
1273107,
1273108,
1273110,
1275549,
1275550,
1275551,
1276581,
1276583,
1276584,
1276588,
1276811,
1276812,
1276813,
1276817,
1276824,
1276828,
1276829,
1276830,
1276832,
1276833,
1276834,
1276835,
1283255,
1283920,
1299210,
1310500,
1310501,
1313690,
},
["Ruína de Ga'trul"] = {
131391,
131392,
},
["Insetos Enxameantes"] = {
131394,
251730,
251735,
},
["Evocar Gi-Oh"] = {
131396,
131426,
},
["Evocar Gi-Oh Perto da Ellie"] = {
131397,
},
["Pose Defensiva"] = {
131399,
},
["World Generic Dismount/Cancel Shapeshift (Self)"] = {
131403,
},
["Pó de Erva Teimosa"] = {
131405,
},
["Espeto de Âmbar"] = {
131407,
131408,
},
["Converter Força - Atirar Barril"] = {
131413,
},
["Aura Companheiro Erva Invasora"] = {
131416,
},
["Priorities - Gi-Oh Holding 1 Keg"] = {
131417,
},
["Priorities - Gi-Oh Holding 3 Kegs"] = {
131418,
},
["Priorities - Gi-Oh Holding 5 Kegs"] = {
131419,
},
["Priorities - Quest Credit"] = {
131423,
},
["Golpe na Moleira"] = {
131424,
},
["CKS Area Trigger Dummy Timer Aura, Self"] = {
131425,
131778,
},
["Ódio de Voress'thalik"] = {
131428,
},
["Priorities - Gi-Oh Holding 2 Kegs"] = {
131433,
},
["Priorities - Gi-Oh Holding 4 Kegs"] = {
131434,
},
["Priorities - Gi-Oh Holding 6 Kegs"] = {
131435,
},
["Ship 1 Explosive Check Stacker"] = {
131439,
},
["Ship 2 Explosive Check Stacker"] = {
131443,
},
["Energias Vis"] = {
131446,
},
["Tempestade Vil"] = {
131447,
181862,
187086,
206363,
206558,
206564,
216038,
216039,
216720,
217810,
221078,
221079,
221080,
221081,
231915,
231917,
242985,
442949,
},
["Abandon \"Priorities\" Clean Up"] = {
131449,
},
["Provando Néctar"] = {
131450,
},
["The Final Blow: General Trigger to Actors"] = {
131454,
},
["The Final Blow: General Trigger Convo Bunny"] = {
131456,
},
["Priorities - Gi-Oh - Idle Chatter"] = {
131457,
},
["Evocar Lírio-do-pântano"] = {
131461,
},
["Segurando Alvo de Arqueiros"] = {
131462,
},
["Priorities - Completion Trigger"] = {
131463,
},
["Espigão de Escudo de Ferro Fantasma"] = {
131464,
131465,
131928,
},
["Ping Honeydew Village Actors"] = {
131466,
},
["Ping Taran Zhu Completion Event"] = {
131470,
},
["Limitador Salto Chefe"] = {
131472,
},
["Estale o chicote"] = {
131485,
},
["Atraente"] = {
131486,
187725,
},
["Melhores Amigos"] = {
131493,
303624,
303746,
},
["Player Farm - Initial Critiera Setup"] = {
131494,
},
["Arco Rosa Cosmético"] = {
131495,
},
["Salto na Parede"] = {
131496,
131497,
},
["Delora Lionheart Healing Phase Ping Area Trigger"] = {
131501,
},
["Korga Strongmane Healing Phase Ping Area Trigger"] = {
131502,
},
["Parlágua"] = {
131503,
143860,
},
["Possibilitador Destemido"] = {
131504,
},
["Estrondo da Tartaruga"] = {
131505,
},
["Shavasplosão"] = {
131506,
},
["Tentar Usar Veículo"] = {
131507,
},
["Banimento Descontrolado"] = {
131510,
},
["Ferroada de Abelha"] = {
131511,
},
["Depurar Velocidade de Vagonete da Mina"] = {
131518,
},
["Estado de Sonho Dourado"] = {
131519,
},
["Poção da Velocidade Louca"] = {
131520,
},
["Ashyo's Vision: Summon Golden Dream Visual Bunny"] = {
131525,
},
["Alliance Insignia Visual"] = {
131527,
},
["Visual de Insígnia da Horda"] = {
131528,
},
["Sha Shooter Spawn [DNT]"] = {
131531,
},
["Estouro de Janela"] = {
131533,
},
["Airship Crash 1b"] = {
131535,
},
["Item - Druid PvP Set Balance 4P Bonus"] = {
131536,
},
["Item - Druid PvP Set Feral 4P Bonus"] = {
131537,
},
["The Golden Dream: Ping Yan 01"] = {
131539,
},
["The Golden Dream: Ping Yan 02"] = {
131540,
},
["The Golden Dream: Ping Yan 03"] = {
131541,
},
["Garra Incansável"] = {
131542,
131547,
136410,
},
["Orbe Gelado"] = {
131543,
},
["Estilhaços Gelados"] = {
131545,
131546,
375876,
375877,
375878,
380179,
},
["Tempestade Relampejante Aprimorada"] = {
131549,
},
["Evocar Orbes Gelados"] = {
131550,
},
["Evocar Orbe Gelado"] = {
131551,
131552,
},
["Raio de Calor."] = {
131553,
},
["Arma Geloflama"] = {
131554,
},
["Égide do Andarilho Espiritual"] = {
131557,
131558,
378077,
378078,
},
["Picadinho"] = {
131560,
131568,
131569,
131571,
131585,
},
["Chá de Mana da Dissipação"] = {
131561,
},
["Bônus de Alcance de Punhos da Fúria"] = {
131562,
},
["Kit de Faz-tudo"] = {
131563,
},
["Intensidade Arcana"] = {
131564,
142978,
375618,
},
["Arremessar Faca Envenenada"] = {
131565,
},
["Item - Priest PvP Set Discipline/Holy 4P Bonus"] = {
131566,
},
["Evocar Ladrão de Fazendas Kunzen"] = {
131573,
},
["Machado de Nazgrim"] = {
131579,
},
["Elo de Conchas"] = {
131582,
},
["Evocar o Lorde-garra"] = {
131583,
},
["Become Tapped by Target (1 dmg) - Current Target"] = {
131586,
},
["Dádiva das Profundezas"] = {
131587,
262997,
303587,
},
["Sha Twist[DNT]"] = {
131588,
},
["Aguilhão"] = {
131589,
143376,
143377,
144276,
144277,
167119,
259408,
260635,
261886,
267545,
270828,
275080,
275171,
},
["Espírito da Água Pandaren"] = {
131590,
},
["Coração do Rio"] = {
131593,
},
["[DNT] Sha Transform FX Both Weapons (Until Cancelled)"] = {
131598,
},
["Frenesi Induzido pelo Sha"] = {
131601,
131602,
},
["Erupção de Âmbar"] = {
131614,
131620,
131622,
276871,
276930,
276931,
},
["Item - Mage PvP Set 2P Bonus"] = {
131618,
},
["Item - Mage PvP Set 4P Bonus"] = {
131619,
},
["Generic Dummy Aura 2"] = {
131621,
134577,
143823,
},
["Evocar Doren"] = {
131625,
},
["Cosmetic Shield"] = {
131628,
131629,
},
["Tempestade Sônica"] = {
131630,
},
["Item - Warlock PvP Set 2P Bonus"] = {
131632,
},
["Item - Paladin PvP Set Retribution 2P Bonus"] = {
131633,
},
["Cruzada"] = {
131634,
384392,
1253598,
},
["Theramore Scene Prevention Aura"] = {
131636,
},
["Chuva do Sha"] = {
131640,
131641,
},
["Force General Trigger to Paratroopers"] = {
131645,
},
["Evocar Rogers para o Discurso de Reagrupamento"] = {
131647,
},
["Mudança de Fase de Doren"] = {
131648,
},
["Machado de Nazgrim - Embainhado"] = {
131651,
},
["Punho Esmagante"] = {
131652,
136146,
136147,
},
["Corrupção Concentrada"] = {
131653,
},
["Na Pilha"] = {
131658,
},
["Facada Feroz"] = {
131661,
131662,
},
["Trocar Bandeiras"] = {
131663,
},
["Item - Paladin PvP Set Holy 4P Bonus"] = {
131665,
},
["Item - Warrior PvP Set 4P Bonus"] = {
131668,
},
["Soltar os Cachorros"] = {
131681,
},
["Rubi Primordial"] = {
131686,
},
["Vermelho"] = {
131687,
243755,
261129,
309971,
466243,
},
["Jade Selvagem"] = {
131688,
},
["Garra Espectral"] = {
131689,
319669,
},
["Ônix Rubro"] = {
131690,
},
["Ametista Imperial"] = {
131691,
},
["Runa das Sombras"] = {
131696,
152688,
152690,
152696,
163143,
164698,
164699,
164700,
170039,
170041,
170042,
227438,
453744,
},
["Summon Swallowed Spearscamp"] = {
131709,
},
["Puxar a Linha"] = {
131712,
131715,
131718,
},
["Reeltime Strategy: AICast Tug Line 2"] = {
131713,
},
["Reeltime Strategy: AICast Tug Line 3"] = {
131716,
},
["Reeltime Strategy: AICast Tug Line 4"] = {
131719,
},
["Nova de Poeira"] = {
131721,
},
["Reeltime Strategy: Summon Jiao Tentacle"] = {
131722,
},
["Reeltime Strategy: Summon Master Angler Ju Lien"] = {
131723,
},
["Justiça Anfíbia"] = {
131725,
},
["Talho Corrompido"] = {
131726,
135728,
135807,
},
["Reeltime Strategy: Ju Lien's Catch"] = {
131728,
},
["Ódio Devastador"] = {
131729,
135776,
},
["Reeltime Strategy: Serpent Rod Missile"] = {
131730,
},
["Pancadas a Esmo"] = {
131733,
131734,
},
["Recarga de Cascaferro Reduzida"] = {
131739,
},
["Reeltime Strategy: Ride Jiao Tentacle"] = {
131741,
},
["Golpe de Veneno"] = {
131743,
},
["Reeltime Strategy: Summon Jiao Spawn 02"] = {
131746,
},
["Reeltime Strategy: Summon Jiao Spawn 03"] = {
131747,
},
["Reeltime Strategy: Summon Jiao Spawn 04"] = {
131748,
},
["Ten Foot Pole Vehicle Visual"] = {
131750,
},
["Psycho Mantid: Summon Tik vs Kree'zot Bunny"] = {
131751,
},
["Psycho Mantid: Ping Kree'zot 01"] = {
131752,
},
["Psycho Mantid: Ping Kree'zot 02"] = {
131753,
},
["Psycho Mantid: Ping Tik 01"] = {
131754,
},
["The Right Tool for the Right Job: General Trigger to Actors"] = {
131756,
},
["Segredos da Pedra"] = {
131759,
},
["Golpe com Duas Mãos"] = {
131762,
140112,
},
["Golpe com Uma Mão"] = {
131763,
},
["Rapidez Felina"] = {
131768,
},
["Bloody Water Cosmetic"] = {
131770,
},
["Só uma bananeira..."] = {
131775,
},
["Olho-de-serpente"] = {
131776,
},
["Saurok Superdesenvolvido"] = {
131777,
},
["Teleporta o jogador para Klaxxi'vess"] = {
131779,
},
["Evocar Kovok, o Destruidor"] = {
131780,
},
["Abandon Test Drive"] = {
131782,
},
["Elmo de Cerveja"] = {
131785,
278290,
},
["The Mariner's Revenge: Ping Soggy 01"] = {
131789,
},
["The Mariner's Revenge: Ping Soggy 02"] = {
131793,
},
["The Mariner's Revenge: Ping Soggy 03"] = {
131794,
},
["The Mariner's Revenge: Ping Soggy 04"] = {
131795,
},
["The Mariner's Revenge: Ping Soggy 05"] = {
131796,
},
["Alvo do Jorro d'Água"] = {
131799,
131802,
},
["The Mariner's Revenge: Summon Jiao Actor"] = {
131805,
},
["Jogar Cerveja Pandarênica"] = {
131806,
},
["Despawn Kovok"] = {
131807,
},
["Febre dos arpões"] = {
131810,
},
["The Mariner's Revenge: Ping Soggy 06 (Completion)"] = {
131811,
},
["Bomba de Vento"] = {
131813,
131814,
131830,
131835,
131836,
131842,
},
["The Mariner's Revenge: Jiao Lightning"] = {
131815,
},
["The Mariner's Revenge: Summon Lightning Bunny"] = {
131816,
},
["The Mariner's Revenge: Summon Lightning Bunny 2"] = {
131817,
},
["The Mariner's Revenge: Abandon Boat"] = {
131818,
},
["O goró do macaco louco"] = {
131819,
},
["Barril de Goró do Macaco Louco"] = {
131821,
},
["Mazu's Bounty: Summon Ju Lien"] = {
131822,
},
["Mazu's Bounty: Summon Ka'roz"] = {
131823,
},
["Mazu's Bounty: Completion"] = {
131824,
},
["Mazu's Bounty: Summon Ka'roz Amber"] = {
131825,
},
["Ka'roz Visual State"] = {
131826,
},
["Mazu's Bounty: Get off me, insolent crabs!"] = {
131827,
},
["Explosão de Dinamite"] = {
131838,
133215,
133986,
257863,
279186,
311818,
},
["Paragon Chat Reverse Cast"] = {
131839,
},
["Paragon Chat Ping - Kil'ruk and Ka'roz"] = {
131840,
},
["Paragon Chat - Kil'ruk and Ka'roz"] = {
131841,
},
["Empalado por uma Lança"] = {
131843,
},
["Empalado por uma Espada"] = {
131846,
301093,
},
["Máquina de Guerra"] = {
131847,
262231,
262232,
},
["Ondulações do Barco a Remo"] = {
131850,
},
["Teng Segurando 1 Barril"] = {
131855,
},
["Teng Segurando 2 Barris"] = {
131856,
},
["Teng Segurando 3 Barris"] = {
131857,
},
["Teng Segurando 4 Barris"] = {
131858,
},
["Teng Segurando 5 Barris"] = {
131859,
},
["Teng Segurando 6 Barris"] = {
131860,
},
["Defense Nuke"] = {
131864,
},
["Pelego Magnífico"] = {
131865,
},
["Summon Rell's Gyrocopter"] = {
131866,
},
["Orc Carregando Bala de Canhão"] = {
131870,
},
["Paragon Chat: Kil'ruk 01"] = {
131872,
},
["Paragon Chat: Kil'ruk 02"] = {
131873,
},
["Paragon Chat: Ka'roz 01"] = {
131874,
},
["Paragon Chat: GT to Kaz'tik"] = {
131875,
},
["Paragon Chat: GT to Rik'kal"] = {
131876,
},
["Paragon Chat: GT to Skeer"] = {
131877,
},
["Paragon Chat: GT to Xaril"] = {
131878,
},
["Paragon Chat: GT to Hisek"] = {
131879,
},
["Paragon Chat: GT to Korven"] = {
131880,
},
["Paragon Chat: GT to Iyyokuk"] = {
131881,
},
["Vazamento"] = {
131882,
326282,
1307374,
1307378,
1307380,
1307381,
},
["Paragon Chat Ping - Rik'kal and Skeer"] = {
131884,
},
["Paragon Chat - Rik'kal and Skeer"] = {
131885,
},
["Paragon Chat Ping - Xaril and Hisek"] = {
131886,
},
["Paragon Chat Ping - Kaz'tik and Korven"] = {
131887,
},
["Paragon Chat Ping - Rik'kal and Kaz'tik"] = {
131888,
},
["Paragon Chat Ping - Skeer and Iyyokuk"] = {
131889,
},
["Ping Saurok"] = {
131892,
},
["Paragon Chat - Xaril and Hisek"] = {
131893,
},
["Golpes Sangrentos"] = {
131896,
},
["Malvado"] = {
131899,
},
["Paragon Chat - Kaz'tik and Korven"] = {
131902,
},
["Rifle de Francoatirador de Kearnen"] = {
131904,
},
["Paragon Chat - Rik'kal and Kaz'tik"] = {
131906,
},
["Fedorento"] = {
131909,
328053,
470373,
470376,
1218064,
},
["Zangado"] = {
131910,
},
["Chifrante"] = {
131911,
},
["Zangado e Malvado"] = {
131913,
},
["Chifrante e Fedorento"] = {
131914,
},
["Zangado e Chifrante"] = {
131917,
},
["Malvado e Fedorento"] = {
131918,
},
["Malvado, Fedorento, Zangado e Chifrante"] = {
131920,
},
["Paragon Chat - Skeer and Iyyokuk"] = {
131921,
},
["Castigado"] = {
131924,
},
["[DNT] Shado-pan Jump"] = {
131927,
131937,
131938,
131939,
},
["Pontos de Bravura +20"] = {
131933,
},
["Pontos de Bravura +10"] = {
131935,
},
["Pontos de Bravura +5"] = {
131936,
},
["Bola de Meleca Grudenta"] = {
131940,
131941,
},
["Waterspeaker Staff Visual"] = {
131943,
},
["Alliance Intro Cannonfire"] = {
131945,
},
["Force Cast - Dummy to Rocks"] = {
131953,
},
["The Dissector Wakens: Summon Rik'kal"] = {
131958,
},
["The Dissector Wakens: Boss Whisper 1"] = {
131959,
},
["Trigger Force Cast - Summon Kaz'tik"] = {
131964,
},
["Force Cast - Summon Kaz'tik"] = {
131965,
},
["Kaz'tik Summon Kovok Trigger"] = {
131967,
},
["Force Cast - Summon Kovok - Feed or Be Eaten"] = {
131969,
},
["Graça do Vento"] = {
131970,
131971,
131972,
382516,
382821,
414607,
414609,
414610,
414614,
414615,
414619,
414627,
},
["Teleporta o jogador para Ji"] = {
131974,
},
["Teleport Trigger"] = {
131975,
},
["Ally/Horde Argument Trigger Aura"] = {
131983,
},
["Cuspe de Teia"] = {
131986,
},
["Summon Feast Visual"] = {
131989,
},
["Canção da Curativa do Cantador"] = {
131990,
},
["Clear Buffs"] = {
131997,
},
["Clear Debuffs"] = {
131998,
},
["Surra Medonha"] = {
132000,
132007,
},
["Generic Area Trigger Aura"] = {
132001,
},
["Explosão Abrasadora c/ Projéteis"] = {
132002,
133844,
},
["Auto-enraizamento"] = {
132014,
},
["Levado pelo Vento"] = {
132019,
235019,
235021,
288329,
288391,
},
["Become Tapped by Target's Passed GUID (1 dmg) - Current Target"] = {
132033,
},
["Serpente das Nuvens Rubi Trovejante"] = {
132036,
},
["General Trigger 3 to Raccoon"] = {
132038,
},
["Force General Trigger 3 to Raccoon"] = {
132039,
},
["Cancel Lordaeron Cutscene"] = {
132043,
},
["Crescimento de Kovok - 5%"] = {
132049,
},
["Crescimento de Kovok - 10%"] = {
132050,
},
["Crescimento de Kovok - 15%"] = {
132051,
},
["Crescimento de Kovok - 20%"] = {
132052,
},
["Crescimento de Kovok - 25%"] = {
132053,
},
["Crescimento de Kovok - 30%"] = {
132054,
},
["Jump to Combat Spot 02"] = {
132055,
},
["Player Farm - Horde Phase Cast"] = {
132056,
},
["Qobi's Axe Aura DNT"] = {
132057,
},
["Player Farm - Horde Phase 0"] = {
132058,
},
["Player Farm - Horde Phase 1"] = {
132059,
},
["Player Farm - Horde Phase 2"] = {
132060,
},
["Investida do Kovok com Salto"] = {
132062,
},
["Player Farm - Horde Phase 3"] = {
132063,
},
["Player Farm - Horde Phase 4"] = {
132064,
},
["Player Farm - Horde Phase 5"] = {
132065,
},
["Player Farm - Horde Phase 6"] = {
132066,
},
["Player Farm - Horde Phase 7"] = {
132067,
},
["Player Farm - Horde Phase 8"] = {
132068,
},
["Player Farm - Horde Phase 9"] = {
132069,
},
["Player Farm - Horde Phase 10"] = {
132070,
},
["Player Farm - Horde Phase 11"] = {
132071,
},
["Player Farm - Horde Phase 12"] = {
132072,
},
["Player Farm - Horde Phase 13"] = {
132073,
},
["Player Farm - Horde Phase 14"] = {
132074,
},
["Player Farm - Horde Phase 15"] = {
132075,
},
["Player Farm - Alliance Phase 0"] = {
132076,
},
["Player Farm - Alliance Phase 1"] = {
132077,
},
["Player Farm - Alliance Phase 2"] = {
132078,
},
["Player Farm - Alliance Phase 3"] = {
132079,
},
["Player Farm - Alliance Phase 4"] = {
132080,
},
["Player Farm - Alliance Phase 5"] = {
132081,
},
["Player Farm - Alliance Phase 6"] = {
132082,
},
["Player Farm - Alliance Phase 7"] = {
132083,
},
["Player Farm - Alliance Phase 8"] = {
132084,
},
["Player Farm - Alliance Phase 9"] = {
132085,
},
["Player Farm - Alliance Phase 10"] = {
132086,
},
["Player Farm - Alliance Phase 11"] = {
132087,
},
["Player Farm - Alliance Phase 12"] = {
132088,
},
["Player Farm - Alliance Phase 13"] = {
132089,
},
["Player Farm - Alliance Phase 14"] = {
132090,
},
["Player Farm - Alliance Phase 15"] = {
132091,
},
["Player Farm - Alliance Phase Cast"] = {
132092,
},
["Desespero Congelado"] = {
132093,
},
["Desespero Congelado Visual"] = {
132094,
},
["Grito de Desespero"] = {
132095,
},
["Silent Assassin - Tracking Aura"] = {
132097,
},
["Saída do Covarde"] = {
132098,
},
["Silent Assassin - Forcecast Tracking Aura"] = {
132100,
},
["Silent Assassin Credit"] = {
132101,
},
["Zone Restriction - Redridge"] = {
132108,
},
["Silent Assassin - Tracking Aura - Credit Ready"] = {
132110,
},
["Recuperar Livro"] = {
132111,
},
["[DNT] Clear .EchoLocation on my creator"] = {
132112,
},
["Adjunct Sha Spawn Visual"] = {
132114,
},
["Assassino Silencioso"] = {
132115,
},
["Fênix Pandarênica Cinzenta"] = {
132117,
},
["Fênix Pandarênica Esmeralda"] = {
132118,
},
["Fênix Pandarênica Violeta"] = {
132119,
},
["Jump to Combat Spot 01"] = {
132121,
},
["Jump to Combat Spot 03"] = {
132122,
},
["The Rumpus: Count Combatants"] = {
132126,
},
["The Debriefing 01: Credit"] = {
132159,
},
["Generic - Despawn Guardian when Aura Removed from Demon Creator"] = {
132160,
},
["Summon Zin'Jun - Area Aura"] = {
132161,
},
["Abandon - Clean Up All Spawns"] = {
132166,
},
["Airship Crash 1c"] = {
132170,
},
["Saque de Feng, o Amaldiçoado"] = {
132171,
},
["Saque de Gara'jal, o Atador de Almas"] = {
132172,
},
["Saque dos Espectros dos Reis"] = {
132173,
},
["Saque de Elegon"] = {
132174,
},
["Will of the Emperor Loot"] = {
132175,
},
["Saque do Vizir Imperial Zor'lok"] = {
132176,
},
["Saque do Mestre de Espadas Tayak"] = {
132177,
},
["Saque de Garalon"] = {
132178,
},
["Wind Lord Mel'jarak Loot"] = {
132179,
},
["Saque do Molda-âmbar Un'sok"] = {
132180,
},
["Saque da Grã-imperatriz Shek'zeer"] = {
132181,
},
["Protectors of the Endless Loot"] = {
132182,
},
["Saque de Tsulong"] = {
132183,
},
["Saque de Lei Shi"] = {
132184,
},
["Saque do Sha do Medo"] = {
132185,
},
["Protectors of the Endless (Elite) Loot"] = {
132186,
},
["Saque do Sha da Raiva"] = {
132187,
132336,
},
["Saque de Gailleon"] = {
132188,
132335,
},
["Bônus Feng, o Amaldiçoado"] = {
132189,
},
["Bônus Gara'jal, o Atador de Almas"] = {
132190,
},
["Bônus Espectros dos Reis"] = {
132191,
},
["Bônus Elegon"] = {
132192,
},
["Will of the Emperor Bonus"] = {
132193,
},
["Bônus Vizir Imperial Zor'lok"] = {
132194,
},
["Bônus Mestre de Espadas Ta'yak"] = {
132195,
},
["Bônus Garalon"] = {
132196,
},
["Wind Lord Mel'jarak Bonus"] = {
132197,
},
["Bônus Molda-âmbar Un'sok"] = {
132198,
},
["Bônus Grã-imperatriz Shek'zeer"] = {
132199,
},
["Protectors of the Endless Bonus"] = {
132200,
},
["Bônus Tsulong"] = {
132201,
},
["Bônus Lei Shi"] = {
132202,
},
["Bônus Sha do Medo"] = {
132203,
},
["Protectors of the Endless (Elite) Bonus"] = {
132204,
},
["Bônus Sha da Raiva"] = {
132205,
},
["Bônus Gailleon"] = {
132206,
},
["Airship Crash 1e (aura)"] = {
132207,
},
["Efeito Visual: Árvore da Vida"] = {
132213,
},
["Lorewalker Cho riding Cloud Despawn Ping"] = {
132216,
},
["Ping nos Atores da Vila Zouchin"] = {
132217,
},
["Um acerto!"] = {
132219,
},
["FX_Uni_Zeppelin_Propeller_Blades_Loop"] = {
132221,
},
["Energias Desestabilizantes"] = {
132222,
},
["FX_AllianceGunship_Idle_Main_Loop"] = {
132223,
},
["FX_Hordegunship_Idle_Loop"] = {
132224,
},
["Desestabilizado"] = {
132226,
369631,
369632,
1219731,
1245292,
1264427,
1264431,
1265412,
},
["Sufoco"] = {
132230,
},
["Torre com Sonar Kypari Zar"] = {
132231,
},
["Raio de Concentração Empírea"] = {
132234,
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
["Criar Clorofila Viscosa"] = {
132251,
},
["Concentração Vinculada"] = {
132257,
132258,
},
["Cancelar Cena"] = {
132261,
},
["Paragon 09-  Forçar Lançar Evocar"] = {
132262,
},
["Obliteração"] = {
132275,
187893,
207256,
212497,
231255,
231257,
254353,
281238,
281327,
},
["Relíquias de Guo-Lai"] = {
132278,
},
["Relíquia do Rei Trovão"] = {
132279,
},
["Teleportar Aliança"] = {
132290,
},
["Reversão: Sombra Ardente"] = {
132292,
132296,
},
["Reversão: Açoite de Raio"] = {
132293,
132297,
},
["Reversão: Choque Arcano"] = {
132294,
132298,
},
["Dummy Nada"] = {
132304,
132394,
132395,
132396,
132397,
132398,
},
["Old Age and Treachery: Ping Soggy 01"] = {
132309,
},
["Old Age and Treachery: Ping Soggy 02"] = {
132310,
},
["Old Age and Treachery: Ping Soggy 03"] = {
132311,
},
["Old Age and Treachery: Ping Soggy 04"] = {
132312,
},
["Old Age and Treachery: Ping Soggy 05"] = {
132313,
},
["Old Age and Treachery: Ping Soggy 06"] = {
132314,
},
["Old Age and Treachery: Ping Soggy 07"] = {
132315,
},
["Evocar Cervo Empilhável"] = {
133371,
},
["Old Age and Treachery: Ping Soggy 08"] = {
132316,
},
["Old Age And Treachery: Completion Event"] = {
132317,
},
["Old Age and Treachery: Ping Soggy 09"] = {
132318,
},
["Old Age and Treachery: Ping Soggy 10"] = {
132320,
},
["Old Age and Treachery: Soggy Reading"] = {
132325,
},
["Abandonar Se anima, Uwe-Mo"] = {
132326,
},
["Cancelar Aura Invis Ashyo + Ativar Evocação"] = {
132330,
},
["Pula-Sombrinhas"] = {
132332,
},
["Cancelar Aura Invis Ashyo + Ativar Evocação (Visão)"] = {
132333,
},
["Sha: que terror! - Abandonar Limpeza"] = {
132337,
},
["Player Farm - Alluring Crop Reset"] = {
132340,
},
["Player Farm - Alluring Crop Reset Script Cast"] = {
132341,
},
["Player Farm - Wiggling Crop Reset"] = {
132343,
},
["Player Farm - Wiggling Crop Reset Script Cast"] = {
132344,
},
["Intelecto Aumentado 01"] = {
132346,
132348,
132349,
},
["FX_JF_SquadronBunny_Flavor"] = {
132350,
},
["Criar Substituto Escrutínio"] = {
132351,
},
["Player Farm - Occupied Soil Reset"] = {
132352,
},
["Player Farm - Occupied Soil Reset Script Cast"] = {
132353,
},
["GO_TU_River_Blood_Loop"] = {
132373,
},
["GO_PA_TurtleShrine_01_Spell2_FireLoop"] = {
132376,
},
["GO_PA_TurtleShrine_01_Spell6_EarthLoop"] = {
132377,
},
["GO_PA_TurtleShrine_01_Spell8_AirLoop"] = {
132378,
},
["Cosmetic - Emote Death (Only Seen By Target)"] = {
132381,
},
["Gates of Grim Batol Quest Flagging, Alliance"] = {
132385,
},
["Clear Visit with Lorewalker Cho Quest [INTERNAL ONLY]"] = {
132386,
},
["Cleansing Breath [Do Not Translate]"] = {
132387,
},
["Cena da Cerveja dos Sonhos"] = {
132401,
},
["Force Player to Enter Dream Cutscene [INTERNAL ONLY]"] = {
132426,
},
["What's Mined Is Yours: Summon Foreman Mann Actor"] = {
132427,
},
["Kill Credit to Demon Creator"] = {
132447,
132448,
132449,
132450,
155480,
},
["Canção de Sun-Lute"] = {
132452,
},
["Lançamento Reverso de Montaria 3 (CRIADOR DEMÔNIO) [USO INTERNO]"] = {
132470,
},
["Jogar Pelota"] = {
132480,
},
["Devolver Pelota"] = {
132483,
},
["Summon Transition Cho - Clean Up"] = {
132562,
},
["Chutar Bola"] = {
132563,
1221338,
1299338,
},
["Devolver Bola"] = {
132564,
},
["Assopra o Apito de Negraluna"] = {
132568,
},
["Mariposa Imperial"] = {
132574,
},
["Evocar Niuzao, o Boi Negro"] = {
132578,
196729,
331642,
358520,
395267,
},
["Casulo de Bicho-da-seda"] = {
132579,
},
["Bicho-da-seda Imperial"] = {
132580,
},
["Poder JxJ aumentado (Valor de Arma de Duas-mãos JxJ)"] = {
132586,
},
["Evocar Alvo Arco-íris"] = {
132601,
},
["Sha-cal das Sombras"] = {
132602,
},
["O Dissecador Acorda: Aura Guardiã Rik'kal"] = {
132611,
},
["Paragon 04 -  Force Cast Summon"] = {
132617,
},
["Portal: Vale das Flores Eternas"] = {
132620,
132622,
132624,
132626,
},
["Teleporte: Vale das Flores Eternas"] = {
132621,
132627,
},
["Efeito de Portal: Vale das Flores Eternas"] = {
132623,
132625,
},
["Teleportar Para Dentro"] = {
132629,
300738,
346256,
1230316,
},
["Swarmling Anim Override"] = {
132631,
},
["Teleportar Para Fora"] = {
132632,
245039,
248640,
257338,
300621,
389272,
1232027,
1248115,
},
["Na Arena (Luta)"] = {
132633,
},
["Na fila para Briga"] = {
132639,
},
["Announcer Control Aura"] = {
132640,
134727,
},
["Reset Forest Hozen to Hated"] = {
132645,
},
["Fazenda do Jogador - Atualização das 3"] = {
132654,
},
["Rajada Elétrica"] = {
132673,
},
["Escudo Insular"] = {
132675,
},
["Girocóptero em Queda"] = {
132678,
},
["Raio de Escudo"] = {
132685,
132692,
151699,
241023,
265153,
},
["Fruta Podre"] = {
132689,
132690,
},
["Carregar Caixote"] = {
132693,
145619,
163078,
163941,
163958,
169187,
171209,
178039,
178182,
184665,
185340,
193394,
229996,
237691,
244105,
249661,
261745,
262247,
262249,
263903,
263908,
264938,
268463,
268843,
268850,
268945,
284050,
287319,
299076,
306707,
308208,
312431,
317395,
319519,
319990,
333495,
453999,
460124,
472744,
1227920,
1237805,
1247899,
1257167,
1303820,
},
["9º Aniversário do WoW"] = {
132700,
},
["Poça de Óleo"] = {
132701,
269401,
295177,
},
["Escorregando no óleo"] = {
132702,
},
["Evocar Bruma Condensada"] = {
132703,
},
["Terror Rastejante"] = {
132704,
},
["Ira de Ogudei"] = {
132710,
},
["HaT Bot Combo Point Generator"] = {
132713,
},
["HaT Bot Trigger Buff Spell"] = {
132716,
},
["Reverse Cast Growing Aura"] = {
132727,
},
["Evocar Óleo"] = {
132733,
},
["Orbe de Cura"] = {
132742,
132744,
139249,
141688,
274151,
354341,
354343,
354344,
354347,
354348,
1241959,
1241961,
1241964,
1241969,
},
["Ritual antigo"] = {
132753,
},
["Filhote Espectral"] = {
132759,
},
["Filhote de Negraluna"] = {
132762,
132783,
132784,
},
["Bigorna de Ferraria"] = {
132772,
132774,
},
["Lâminas Afiadas"] = {
132775,
272911,
272913,
272916,
383341,
394894,
},
["Evocar Balanço de Corda"] = {
132776,
132822,
132823,
132949,
132968,
132969,
141133,
142852,
142853,
142854,
142886,
142887,
142888,
},
["Moscaluz de Negraluna"] = {
132785,
},
["Saltar a Bordo"] = {
132786,
},
["Evocar Escalador de Rede"] = {
132787,
},
["Mistura Especial"] = {
132790,
},
["Caçador de Tesouro"] = {
132791,
},
["Canhão!"] = {
132808,
},
["Evocar Lobo Veloz"] = {
132813,
},
["Carregar Suprimentos"] = {
132816,
387871,
},
["Interromper Passageiro 1"] = {
132819,
},
["Balanço de Corda Smawh"] = {
132824,
},
["Salto de Balanço de Corda"] = {
132825,
},
["Evocar Ogudei"] = {
132826,
},
["Evocar Barco a Remo"] = {
132828,
217902,
284776,
},
["Tocha do Canhoneiro"] = {
132830,
132831,
},
["Cápsula de Descida Goblin"] = {
132933,
},
["Cápsula de Descida Goblin Pousada"] = {
132934,
},
["Three Quarter Circle Area Trigger"] = {
132937,
},
["Espadachim"] = {
132941,
132942,
141438,
269297,
438036,
},
["Evocar Papagaio"] = {
132944,
},
["Goblin Drill Boss Aura"] = {
132945,
},
["Espada na Boca"] = {
132948,
},
["Concluir Recarga"] = {
132953,
134001,
138997,
138998,
},
["Aljava de Picaretas de Mineração"] = {
132954,
},
["Poço Antigravitacional"] = {
132970,
},
["Fogo de Vela"] = {
132973,
},
["Vazio"] = {
132976,
151181,
287863,
294152,
325967,
1242492,
1242504,
},
["Armando"] = {
132977,
155652,
167920,
169448,
169449,
237764,
265138,
269295,
291162,
291555,
441766,
1294841,
},
["Queda de Precisão"] = {
132978,
132979,
},
["Disparo"] = {
132982,
132983,
183397,
191754,
206097,
},
["Bomba!"] = {
132991,
132993,
133923,
133925,
208004,
208006,
412273,
412274,
},
["Evocar Bomba de Gás"] = {
132992,
},
["Canhões do Ponto de Dominação"] = {
132994,
},
["Desembarcar Tropa"] = {
132997,
},
["Bomba Grudenta"] = {
132998,
132999,
141674,
191241,
191244,
220931,
220932,
275704,
275705,
275707,
275727,
391671,
391673,
1214715,
1214716,
1214718,
1214724,
1262390,
1262391,
},
["Chamar Goblin"] = {
133000,
},
["Evocar Manancial de Cura"] = {
133006,
133007,
134595,
134662,
},
["Conjunto de Bombas"] = {
133013,
283884,
},
["Conjurar Minas Instáveis"] = {
133015,
},
["Mina Instável"] = {
133016,
133019,
},
["Protegido por Minas Instáveis"] = {
133018,
},
["Cerca Baixa"] = {
133020,
},
["Pipa Pandarênica de Jade"] = {
133023,
},
["Tubérculo de Raiz-estalo"] = {
133024,
},
["Lançar Missão: Ruína da anciã (H)"] = {
133025,
},
["Lançar Missão: O fim de um ancião (H)"] = {
133026,
},
["Lançar Missão: Vitória colossal (H)"] = {
133027,
},
["Lançar Missão: Ruína da anciã (A)"] = {
133028,
},
["Lançar Missão: O fim de um ancião (A)"] = {
133029,
},
["Cancel Tenwu Fight Aura"] = {
133374,
},
["Lançar Missão: Vitória colossal (A)"] = {
133030,
},
["Plantar Fragmento de Portal Instável"] = {
133036,
},
["Zot!"] = {
133038,
160184,
},
["Player Farm - Summon Unstable Portal Shard"] = {
133039,
},
["Visual de Fragmento de Portal"] = {
133041,
},
["Estabilizar Fragmento de Portal"] = {
133043,
},
["Player Farm - Unstable Portal Shard Reset"] = {
133044,
},
["Enxame Saurok"] = {
133046,
133394,
},
["Evocar Armadilha de Estase"] = {
133047,
},
["Armadilha de Estase"] = {
133049,
133051,
133054,
133055,
247637,
247641,
248224,
326271,
326272,
326274,
326275,
326302,
326303,
342920,
362857,
362882,
362883,
362884,
362885,
362892,
362894,
362895,
363687,
364993,
365006,
365014,
403570,
1294835,
1294839,
},
["Carapaça Colossal"] = {
133058,
133060,
},
["Salvar Suprimentos da Horda"] = {
133061,
},
["Estilhaçar Carapaça"] = {
133064,
1318607,
1318613,
1318618,
},
["Campo de Choque"] = {
133065,
133150,
133156,
133159,
160197,
460474,
460576,
461008,
461021,
471745,
471746,
1216655,
},
["Kit de Engenheiro/Sabotador"] = {
133067,
},
["Canção Ensurdecedora do Cantador"] = {
133068,
},
["Tiro Triplo"] = {
133083,
142222,
336727,
1296220,
1297854,
1297869,
1297876,
1298632,
1298633,
1307573,
},
["Pintar Demolidores"] = {
133086,
},
["Demolidores da Praia \"Testados\""] = {
133090,
},
["Summon Adds Dummy"] = {
133091,
},
["Send Trigger to Vol'jin"] = {
133092,
},
["Player Farm - Summon Portal Shard"] = {
133094,
},
["Cinco Tiros"] = {
133095,
},
["Forçar Reações de Vol'jin"] = {
133102,
},
["Coletar Fragmento de Portal"] = {
133106,
},
["Criar Rocha"] = {
133107,
},
["Rock Projectile to Explosion"] = {
133108,
},
["Canhão Automático"] = {
133111,
133113,
133114,
133116,
133117,
133148,
133149,
133153,
},
["Jatos de Água"] = {
133121,
},
["Vínculo de Vida Aleatório"] = {
133124,
133125,
133304,
},
["Special Ability Dummy"] = {
133126,
},
["Send Explosion Trigger to Nearby Rocks"] = {
133127,
133894,
},
["Distract-o-matic 9000 - Bone Visual"] = {
133128,
},
["Ilusionista"] = {
133129,
},
["Evocar Krasari Ancião"] = {
133132,
},
["Player Farm - Summon Stable Portal Shard"] = {
133134,
},
["Chuva de Bombas"] = {
133135,
435465,
435468,
435469,
435557,
},
["Modo de Espera"] = {
133136,
},
["Ativo"] = {
133137,
334099,
},
["Player Farm - Reverse Cast Summon Rift Stalker"] = {
133138,
},
["Player Farm - Summon Rift Stalker"] = {
133140,
},
["Autodestruição do Aparelho de Cura"] = {
133141,
},
["Evoca uma Garça Coroa Rubra Anciã"] = {
133143,
},
["Engodomático 9000"] = {
133144,
},
["Distract-O-Matic 9000 Clean Up"] = {
133145,
},
["Mana Cheio"] = {
133146,
},
["Campo de Regeneração"] = {
133147,
},
["Evocar Torniquete Colossal"] = {
133152,
},
["Massacre Gnômico"] = {
133155,
},
["Vômito Leproso"] = {
133157,
},
["Teleporte de Emergência"] = {
133161,
133162,
133264,
304941,
},
["Infiltrar Ponto de Dominação"] = {
133163,
},
["Escavar para o Ponto de Dominação"] = {
133164,
},
["Ativar Dispositivo"] = {
133166,
391240,
},
["Escavando"] = {
133168,
133356,
263632,
267499,
267500,
315350,
332986,
403456,
408911,
411817,
413411,
413542,
421122,
421310,
455805,
457514,
457517,
457518,
457695,
457705,
457709,
457716,
457738,
457739,
457744,
457745,
457746,
457747,
457748,
457749,
457750,
457751,
457752,
457753,
457802,
464613,
},
["Ultra Tunelador Tipo V"] = {
133170,
},
["Evasiva Determinada"] = {
133171,
},
["Evento de Captura da Garça (H)"] = {
133173,
},
["Evento de Captura do Tigre (H)"] = {
133174,
},
["Wounded Alliance Healing Tracker Proc"] = {
133175,
},
["Evento de Captura do Caranguejo (H)"] = {
133177,
},
["Evento de Captura da Garça (A)"] = {
133178,
},
["Evento de Captura do Tigre (A)"] = {
133179,
},
["Evento de Captura do Caranguejo (A)"] = {
133180,
},
["Evocar Cercomático 4000"] = {
133185,
},
["Cercomático 4000"] = {
133186,
},
["Mortalha dos Olhos"] = {
133192,
},
["Transformar Olho da Proteção"] = {
133193,
},
["Raio Óptico"] = {
133195,
133198,
133199,
169903,
170918,
211776,
211777,
211778,
219426,
253634,
253640,
253644,
},
["Evocar Epicus Maximus"] = {
133200,
},
["Cancel Shroud of Eyes Visual"] = {
133201,
},
["Puro Rock'n Roll"] = {
133202,
133203,
133204,
133205,
},
["Olhar Maligno"] = {
133206,
133207,
133208,
133210,
133211,
},
["Barragem de Foguetes Goblínicos"] = {
133212,
133223,
133225,
133226,
133228,
133229,
133234,
},
["Raio de Energia"] = {
133214,
1216342,
1300375,
},
["Spawn Boss Emote"] = {
133217,
},
["Shroud Down Boss Emote"] = {
133218,
},
["Minas Terrestres Goblínicas"] = {
133219,
133220,
133221,
133235,
},
["Destructolaser"] = {
133222,
133232,
133233,
133250,
234780,
1259725,
1259736,
1259780,
},
["Dispositivo Goblínico"] = {
133227,
},
["Pancada no Chão"] = {
133238,
},
["Player Farm - Unstable Portal Shard Complete"] = {
133239,
},
["Player Farm - Unstable Portal Shard Complete Script Cast"] = {
133241,
},
["Player Farm - Unstable Portal Shard Reset Script Cast"] = {
133242,
},
["Player Farm - Unstable Demon Ping"] = {
133243,
},
["Atualizando Dados de Cerco"] = {
133244,
},
["Configurar Cerco"] = {
133245,
133257,
133301,
133337,
},
["Chamar"] = {
133246,
133258,
238427,
448010,
461044,
},
["Fragmento de Portal de Orgrimmar"] = {
133247,
136259,
},
["Stand Variation 1 Loop"] = {
133252,
},
["Salto Para Trás"] = {
133256,
},
["Esmagador Azul"] = {
133262,
133263,
},
["Fragmento de Portal de Ventobravo"] = {
133266,
136258,
},
["Disparo da Equipe de Morteiros"] = {
133267,
133358,
133857,
},
["Evocar Holograma de Epicus"] = {
133269,
},
["Evocar Alvo de Investida"] = {
133270,
},
["Fragmento de Portal do Penhasco do Trovão"] = {
133271,
136257,
},
["Fragmento de Portal da Cidade Baixa"] = {
133272,
136256,
},
["Fragmento de Portal de Luaprata"] = {
133273,
136253,
},
["Fragmento de Portal de Altaforja"] = {
133274,
136255,
},
["Fragmento de Portal de Darnassus"] = {
133275,
136254,
},
["Fragmento de Portal de Exodar"] = {
133276,
136252,
},
["Item - Conjunto JxJ de Guerreiro 4P Bônus"] = {
133277,
},
["Configure Siege - Clean Up"] = {
133280,
},
["Prep Escavar"] = {
133281,
},
["Transmissão de Mekkatorque"] = {
133283,
},
["Escavação Completada"] = {
133284,
},
["Ping Jinyu"] = {
133285,
},
["Atiçadores Quentes"] = {
133286,
133287,
},
["Segredos Perversos"] = {
133288,
},
["Chamas da Glória Cadente"] = {
133289,
133292,
},
["Sopro da Glória Cadente"] = {
133290,
133310,
133334,
},
["Chamas Voláteis"] = {
133294,
133299,
133303,
133430,
133531,
134740,
134744,
1309931,
1309932,
},
["Clear Smoke From Queue"] = {
133295,
},
["Riddoh Enfurecido"] = {
133296,
},
["Balão de Bate-papo"] = {
133297,
140584,
140722,
140812,
156354,
206770,
211565,
383101,
384528,
394090,
394125,
394142,
},
["Consequência do Raio Encolhedor"] = {
133306,
},
["Arnês de Soldado"] = {
133307,
},
["Progresso de Construção Jinyu"] = {
133311,
},
["Mirar Raio"] = {
133316,
},
["Verificação Periódica de Construção"] = {
133317,
133850,
134087,
134568,
135262,
},
["Movimento da Barra de Construção"] = {
133318,
133852,
134088,
134569,
135270,
},
["Bombas a Caminho"] = {
133329,
},
["Efeito de Repulsão"] = {
133331,
},
["Evocar Ba-bomba"] = {
133340,
133367,
},
["Ruína Sombria"] = {
133341,
244911,
244913,
244917,
},
["Kerplosão Iminente"] = {
133342,
},
["Choque Torpe"] = {
133345,
},
["Zona Negra"] = {
133346,
133349,
},
["Morte do Carcereiro de Terracota"] = {
133353,
},
["Raio de Fotoplasma"] = {
133357,
133361,
},
["Chamas Enfurecedoras"] = {
133359,
134543,
134545,
134717,
134718,
},
["Discombobumorfanador Megafantástico"] = {
133362,
},
["Dinamite Elétrica"] = {
133363,
133576,
1264968,
},
["Cervo Empilhável"] = {
133370,
136136,
},
["Cancel Nurong Fight Aura"] = {
133375,
},
["Cancel Lao-Chin Fight Aura"] = {
133376,
},
["Poder Esmagador"] = {
133379,
136913,
137553,
139368,
171480,
197432,
206623,
206657,
206658,
206665,
206668,
211927,
219823,
221655,
221656,
228770,
237139,
282914,
320780,
320782,
320785,
320786,
329605,
329607,
329831,
336225,
342359,
350146,
351064,
351086,
351108,
387279,
387283,
422594,
1225802,
},
["Training Bell Pole Exit Exclusion Aura"] = {
133381,
},
["Bem Abastecido"] = {
133383,
134104,
134474,
134802,
134888,
},
["Fuga do Camponês c/Madeira"] = {
133389,
},
["Evocar Camponês Fugindo com Madeira"] = {
133390,
},
["Transformar Pilha de Madeira"] = {
133391,
},
["Well Supplied Bunny Report"] = {
133392,
134108,
134625,
},
["Barris de Pólvora"] = {
133393,
},
["Estouro de Pólvora"] = {
133395,
},
["Evocar Cristais de Poder"] = {
133398,
133399,
133639,
133648,
},
["Impacto Poderoso"] = {
133400,
136844,
},
["Clear Player Auras"] = {
133401,
},
["Destruir Suprimentos da Horda"] = {
133402,
},
["Queimando Suprimentos"] = {
133403,
171861,
},
["Suprimentos da Horda"] = {
133404,
},
["Centelha de Mecânico"] = {
133405,
},
["Queimar Suprimentos"] = {
133406,
254450,
263846,
},
["Evocar Presença da Garça"] = {
133409,
},
["Presença da Garça"] = {
133410,
},
["Evocar Presença do Caranguejo"] = {
133411,
},
["Presença do Caranguejo"] = {
133412,
},
["Evocar Presença do Tigre"] = {
133413,
},
["Presença do Tigre"] = {
133414,
},
["Portal Instável"] = {
133415,
133417,
133514,
133515,
133516,
133517,
207139,
226797,
255802,
255804,
255805,
464998,
464999,
1272599,
1272601,
1272602,
1272611,
},
["Atualizar Bônus Comprável"] = {
133416,
},
["Fuga do Bruto Korkog"] = {
133419,
},
["Teleporte para o Ancoradouro do Leão"] = {
133420,
},
["Teleporte para o Acampamento Goblínico"] = {
133421,
},
["Teleporte para Celesfogo"] = {
133422,
},
["Teleporte para Ponto de Dominação"] = {
133423,
},
["Spray de Piche"] = {
133424,
},
["Luz do Guardião"] = {
133426,
},
["Enchant Test Finding Instant Procs"] = {
133429,
},
["Well Fed Bunny Report - JINYU"] = {
133431,
},
["Mochila Visual"] = {
133445,
141258,
},
["Cave Discovery Trigger"] = {
133453,
},
["Water Walking Area Trigger"] = {
133454,
},
["Supremacia da Horda"] = {
133455,
134956,
},
["Supremacia da Aliança"] = {
133456,
134946,
},
["Sobrecarga de Explosão"] = {
133458,
133459,
},
["Herói de Azeroth"] = {
133460,
},
["Arrebentar Caixote"] = {
133462,
170058,
},
["Foguete Explosivo"] = {
133463,
},
["Aura de Prevenção"] = {
133466,
197723,
197725,
227084,
231603,
236783,
258370,
258732,
258733,
258734,
305265,
},
["Revanche dos Que Se Foram"] = {
133467,
},
["Poder Mogu"] = {
133468,
133475,
133869,
138013,
138017,
},
["Projetor Holográfico do Príncipe Mercador"] = {
133469,
},
["Potencialização da Runa Mogu"] = {
133471,
},
["Poder Mogu Corrompido"] = {
133472,
133477,
134037,
134038,
136265,
},
["Arma de Lança Flamejante"] = {
133473,
},
["Impacto da Lança Flamejante"] = {
133474,
},
["Cavucobô Reprogramado"] = {
133476,
134130,
},
["Gerar Enxameantes Corrompidos"] = {
133478,
133490,
},
["O Fededor de Espiões"] = {
133479,
},
["Transform Paratrooper Boss"] = {
133487,
},
["Jinyu Trap Attack - Boss Emote"] = {
133497,
},
["Proteção Negra"] = {
133499,
133500,
263654,
270421,
},
["Mantícora Explosiva"] = {
133502,
},
["Transformar Paraquedista"] = {
133503,
},
["Mantícora Explosiva de Pelúcia"] = {
133504,
},
["Molotov Borraquilha"] = {
133505,
},
["Molotov!"] = {
133507,
},
["Encher Barra Vil"] = {
133509,
},
["Cancel Fel Bar"] = {
133510,
},
["Fel Infusion: Kill Credit"] = {
133511,
},
["Docks Sentry Point Tracker Aura"] = {
133512,
},
["Test Area Trigger"] = {
133518,
},
["Mercenário Contratado"] = {
133519,
133520,
133521,
133522,
133523,
133524,
133525,
133718,
133719,
133720,
133721,
133722,
133723,
133724,
},
["Inspired Bunny Report"] = {
133526,
133930,
134117,
135420,
},
["Armadura Volátil"] = {
133527,
133532,
},
["Barracks Floor 2 Sentry Point Tracker Aura"] = {
133528,
},
["Recurso Precioso: Vazamento de Óleo"] = {
133529,
},
["Precious Resource Trigger"] = {
133534,
},
["Colocar Sentinela"] = {
133536,
133543,
133544,
344266,
},
["Force Cast Attacker Summon"] = {
133537,
},
["Brado de Batalha Retumbante"] = {
133540,
},
["Aceno de Lâmina Célere"] = {
133541,
},
["Juramento Elemental Vinculante"] = {
133545,
},
["Fio do Valor - Queimando"] = {
133546,
},
["A Desafiadora - Queimando"] = {
133547,
},
["Remove Mod Aura Vision"] = {
133549,
135487,
136974,
},
["Marcador de Raio"] = {
133550,
},
["Sabotar Reservatório de Pólvora"] = {
133552,
},
["Boat Targeting Dummy"] = {
133553,
},
["Periodic Boat Targetting Dummy Trigger"] = {
133554,
},
["Detonar Navio"] = {
133555,
},
["Teleporte para o Santuário das Duas Luas"] = {
133560,
},
["Sha Eruption Targeting"] = {
133561,
133562,
},
["Teleporte para o Santuário das Sete Estrelas"] = {
133563,
},
["Teleporte para Orgrimmar"] = {
133565,
135383,
148032,
148034,
192758,
208517,
473998,
},
["Torch Visual"] = {
133569,
},
["Explosão na Praia"] = {
133571,
},
["Contratar Mago"] = {
133574,
133781,
},
["Contratar Paladino"] = {
133575,
133782,
},
["Contratar Sacerdote"] = {
133577,
133783,
},
["Fill Fel: Forcecast"] = {
133578,
},
["Contratar Druida"] = {
133579,
133784,
},
["Contratar Guerreiro"] = {
133580,
133785,
},
["Contratar Ladino"] = {
133581,
133786,
},
["Contratar Xamã"] = {
133582,
133787,
},
["Rastro do Barco de Guerra"] = {
133583,
},
["Abastecer Portal: Posto Avançado Foguetelouco"] = {
133584,
},
["Abastecer Portal: Orgrimmar"] = {
133585,
},
["Abastecer Portal: Santuário das Duas Luas"] = {
133586,
},
["Cast Water Walking on Self"] = {
133589,
},
["Banquete do Ponto de Dominação"] = {
133590,
133591,
},
["Parasita Negro"] = {
133597,
},
["Recolhendo Ferro"] = {
133599,
},
["Chutado"] = {
133600,
},
["Durumu Debuff 2A"] = {
133601,
},
["Durumu Debuff 2B"] = {
133602,
},
["Disparo de Calibre Grosso"] = {
133604,
},
["Gathering Iron - Force Cast"] = {
133605,
},
["Linhas de Fogo"] = {
133610,
133611,
133614,
},
["Bomba Altamente Explosiva"] = {
133612,
274042,
283870,
283871,
283876,
283899,
},
["Cosmetic - Large Puff Of Smoke"] = {
133616,
},
["Egg Hatch Trigger"] = {
133620,
},
["Gerar Enxameante Corrompido"] = {
133621,
},
["Trigger Nearby Eggs"] = {
133622,
},
["Fogo de Francoatirador Antiaéreo"] = {
133623,
},
["Francoatirador Alertado"] = {
133624,
},
["Se voar, alertar Francoatiradores"] = {
133625,
},
["Runnin' On Empty Trigger Gossip"] = {
133626,
},
["Aura de Dominação"] = {
133629,
174126,
174128,
},
["Proficiência Maravilhosa"] = {
133630,
},
["Item - Attacks Proc Mastery"] = {
133631,
},
["Trabalho Manual"] = {
133632,
},
["Trigger JINYU Trap: Master"] = {
133637,
},
["Armadilha Jinyu"] = {
133640,
133641,
133642,
133643,
133644,
133645,
},
["Missile Tracker"] = {
133646,
},
["Reduzir Ameaça de Vol'jin"] = {
133647,
},
["Ruíííííííííína!"] = {
133649,
133650,
133651,
},
["Caixote Visual"] = {
133652,
},
["Trigger Driver to Throw Bomb"] = {
133657,
},
["Summon Bubble-Trap Vehicle"] = {
133659,
},
["Blood Pool Transform"] = {
133660,
},
["Feitiço Temporário"] = {
133665,
133666,
133667,
133668,
133669,
},
["Raios Azuis"] = {
133672,
133675,
133677,
133678,
134122,
136119,
139126,
},
["Rastros de Bicho-da-seda"] = {
133673,
133674,
},
["Passagem Explosiva"] = {
133676,
133703,
},
["Autodestruir!"] = {
133679,
},
["Trap Prevention Aura"] = {
133680,
},
["Guarda Contratado"] = {
133690,
133691,
133692,
133693,
133745,
133746,
133747,
133748,
134400,
134401,
134402,
134403,
203894,
},
["Contratar Guardas"] = {
133695,
133696,
133697,
133698,
134404,
134405,
},
["Summon Ambusher - Precious Resource"] = {
133699,
},
["Summon Ambusher - Runnin' On Empty"] = {
133701,
},
["Evocar Runa Mogu"] = {
133706,
},
["Vol'jin Boat Trigger"] = {
133709,
133761,
},
["Impacto do Disparo Antiaéreo"] = {
133710,
},
["Disparo Antiaéreo"] = {
133711,
},
["Acender Sinal de Fumaça"] = {
133712,
},
["Matar Emboscador"] = {
133715,
},
["Banquete do Ancoradouro do Leão"] = {
133727,
133791,
},
["Luz Infravermelha"] = {
133731,
133732,
133733,
133734,
134123,
136120,
139128,
},
["Investigação"] = {
133749,
133750,
272251,
272253,
272254,
350689,
357689,
374011,
374894,
382035,
412937,
432246,
433617,
435847,
},
["Olhar Sério"] = {
133765,
},
["Corte Arterial"] = {
133768,
},
["Marker Dummy Aura"] = {
133773,
},
["Raio Desintegrador"] = {
133775,
133776,
133778,
136316,
136317,
136318,
175275,
183653,
183656,
207980,
207981,
310341,
310347,
1215197,
1215226,
1215228,
1215481,
1215488,
1215517,
1215830,
1236979,
},
["Conjurar Portal: Celesfogo"] = {
133788,
},
["Conjurar Portal: Santuário das Sete Estrelas"] = {
133789,
},
["Conjurar Portal: Ventobravo"] = {
133790,
},
["Olhar Duradouro"] = {
133792,
133793,
134040,
134626,
138467,
140495,
194942,
194945,
194946,
196460,
196502,
196503,
196504,
201395,
201396,
392193,
1215490,
1215494,
1215585,
1296964,
1296965,
},
["Evocar Feições"] = {
133797,
},
["Ping Gnomes"] = {
133799,
},
["Metal Pesado"] = {
133800,
134955,
135078,
152517,
152519,
152770,
152772,
189266,
189267,
448416,
},
["Nova da Morte"] = {
133804,
318900,
344875,
456346,
1215096,
},
["Destravar Tomo"] = {
133806,
},
["Borrifo de Mercúrio"] = {
133809,
133810,
},
["Estouro de Proximidade"] = {
133811,
},
["Summon Paratrooper"] = {
133812,
136188,
},
["Evocar Armadilha de Serpente"] = {
133814,
},
["Summon Goob Assistant"] = {
133815,
133862,
},
["Mercúrio"] = {
133816,
197479,
197481,
},
["Pancada Devastadora"] = {
133817,
133819,
133820,
356306,
465071,
465102,
1267136,
1267137,
1267138,
},
["Lançar Madeira"] = {
133818,
},
["Stack 'Em High! - Quest Credit"] = {
133821,
},
["Stack 'Em High - Goob Carrying Lumber - 1"] = {
133824,
},
["Cone"] = {
133827,
133828,
133829,
1213927,
},
["Rastreador de Visão"] = {
133835,
},
["[DND] Wolf Elite Visual"] = {
133836,
},
["O Desprezo de Hekima"] = {
133837,
142623,
},
["Stack 'Em High - Goob Carrying Lumber - 2"] = {
133842,
},
["Stack 'Em High - Goob Carrying Lumber - 3"] = {
133846,
},
["Stack 'Em High - Goob Carrying Lumber - 4"] = {
133848,
},
["Progresso da construção GNÔMICA"] = {
133849,
},
["Stack 'Em High - Goob Carrying Lumber - 5"] = {
133851,
},
["Stack 'Em High - Goob Carrying Lumber - 6"] = {
133853,
},
["Stack 'Em High - Goob Carrying Lumber - 7"] = {
133854,
},
["Stack 'Em High - Goob Carrying Lumber - 8"] = {
133855,
},
["Stack 'Em High - Goob Carrying Lumber - 9"] = {
133856,
},
["Harden Skin Check"] = {
133861,
},
["Abandon \"Stack 'Em High\" Clean Up"] = {
133863,
},
["\"Stack 'Em High\" - Completion Trigger"] = {
133864,
},
["Harden Skin Cancel"] = {
133865,
},
["Well Fed Bunny Report - GNOME"] = {
133866,
},
["Stack 'Em High - Completion Trigger"] = {
133867,
},
["Force Cast - Stack 'Em High - Completion Trigger"] = {
133868,
},
["Stack 'Em High - Completion Trigger to Trixel"] = {
133871,
},
["Force Cast - Stack 'Em High - Completion Trigger to Quickchop"] = {
133872,
},
["Lumber Collection Tracking Complete"] = {
133873,
},
["Bem Lubrificado"] = {
133876,
135075,
},
["Well Lubricated Bunny Report"] = {
133877,
},
["Coletar Óleo de Cobra"] = {
133878,
},
["Vestir Rato Torpe"] = {
133881,
},
["Mecanoexplosivo Gnômico"] = {
133882,
133885,
133886,
133934,
133935,
},
["Queimando Navio"] = {
133884,
},
["Raio Medicinal"] = {
133889,
},
["Campo de Proteção"] = {
133890,
285339,
303048,
331315,
331322,
331344,
341382,
341384,
341525,
341527,
348547,
},
["Fogos da Fúria"] = {
133893,
},
["Poeira de Trabalho"] = {
133906,
},
["Transformação da Bugiganga"] = {
133907,
},
["Habilitador de Bomba de Gás"] = {
133914,
},
["Summon Alliance Supply Drop"] = {
133921,
},
["Bombas!"] = {
133922,
277459,
277462,
},
["Gnome Trap Attack - Boss Emote"] = {
133924,
},
["Goblin Carregando Madeira"] = {
133927,
},
["Acionar Bombomático"] = {
133932,
},
["Tão Furtivo"] = {
133936,
},
["\"Novas\" e \"Melhoradas\" Lentes Infravermelhas de Calor"] = {
133937,
133938,
},
["Sopro Pétreo Furioso"] = {
133939,
133946,
},
["Remover Aura de Óculos"] = {
133940,
},
["Trigger GNOME Trap: Master"] = {
133947,
},
["Armadilha GNÔMICA"] = {
133948,
133949,
133950,
133951,
133952,
133953,
},
["Controle Remoto Universal-Explosão"] = {
133955,
},
["Frutinha-do-cacarejo"] = {
133956,
},
["Explosão Órquica"] = {
133959,
},
["Curto-circuito!"] = {
133961,
},
["Force Cast - Explode the Machine"] = {
133962,
},
["Trocar Arma"] = {
133966,
},
["Inherit Vehicle's Threat List"] = {
133967,
},
["Bombardeiro"] = {
133968,
277255,
300302,
322724,
322725,
324480,
324482,
459859,
1311963,
},
["Bloqueio de Casco"] = {
133971,
140054,
},
["Goremaw Spawned - Boss Emote"] = {
133972,
},
["Morian Spawned - Boss Emote"] = {
133973,
},
["Casco Giratório"] = {
133974,
134011,
140443,
},
["Cutilada de Jade"] = {
133976,
},
["Soldier Area Trigger"] = {
133978,
},
["Cápsula de Detonação"] = {
133979,
},
["Explosão de Cápsula de Detonação"] = {
133980,
},
["Toque de Purificação"] = {
133985,
},
["Undo Sha Transform FX Right Arm"] = {
133987,
},
["Threat to All Players"] = {
133988,
},
["Ressuscita Mascotes de Batalha"] = {
133994,
},
["Undo Sha Transform FX Left Arm"] = {
133995,
},
["Você não parece muito bem..."] = {
133996,
},
["Incendiando Carroça"] = {
133999,
},
["Varian Interact Spell"] = {
134009,
},
["Memória da Lua Negra"] = {
134013,
140217,
},
["Evocar Cria das Trevas"] = {
134014,
},
["Jinyu Trap COMPLETION SPELL"] = {
134015,
},
["Gnome Trap COMPLETION SPELL"] = {
134016,
},
["Pandaren Trap COMPLETION SPELL"] = {
134017,
},
["Night Elf Trap COMPLETION SPELL"] = {
134018,
},
["Dwarf Trap COMPLETION SPELL"] = {
134019,
},
["Human Trap COMPLETION SPELL"] = {
134020,
},
["Bombardeio Aéreo"] = {
134021,
338695,
338696,
338697,
440263,
440283,
},
["Mortar Controller Aura"] = {
134022,
},
["Memória da Lâmina Afiada"] = {
134023,
140216,
},
["Pedra de Regresso de Vol'jin"] = {
134026,
},
["Evocar Morcego"] = {
134027,
252163,
},
["Olhar"] = {
134029,
195503,
},
["Chutar Casco"] = {
134030,
134031,
134073,
},
["Preparado da Fortitude"] = {
134033,
},
["Memória de Eternévoa"] = {
134039,
140215,
},
["The Might of the Warchief: Gro'tash Kill Credit"] = {
134041,
},
["The Might of the Warchief: Trigger Garrosh - Gro'tash Found"] = {
134042,
},
["The Might of the Warchief: Trigger Garrosh - Grizzle Found"] = {
134043,
},
["Preparado da Raiva"] = {
134045,
},
["Evocar Ajuda da Tormenta"] = {
134047,
},
["Cavalgando na Tormenta"] = {
134048,
},
["The Might of the Warchief: Grizzle Kill Credit"] = {
134049,
},
["Preparado da Velocidade"] = {
134050,
},
["Forcecast Ride the Tempest"] = {
134051,
},
["Preparado da Defesa"] = {
134052,
},
["Invasor de Darnassus"] = {
134053,
},
["The Horde is Family - Abandon"] = {
134054,
134669,
},
["Encantamento de Portal Fendessol"] = {
134055,
},
["Chamado da Tormenta"] = {
134060,
376097,
376332,
},
["Ping Dwarves"] = {
134063,
},
["The Might of the Warchief: Summon Garrosh Guardian"] = {
134064,
},
["Hydra Boss Status Checker"] = {
134065,
},
["The Might of the Warchief: Trigger Gro'tash Salute"] = {
134067,
},
["The Might of the Warchief: Trigger Grizzle 01"] = {
134068,
},
["The Might of the Warchief: Trigger Grizzle 02"] = {
134069,
},
["Head Dead"] = {
134072,
134095,
},
["Fase Roubando os sinos"] = {
134074,
},
["Teleporte Rápido"] = {
134075,
},
["Invasão de Darnassus: Crédito"] = {
134076,
},
["Acupuntura"] = {
134077,
},
["The Might of the Warchief: Summon Garrosh Guardian Nearby"] = {
134078,
},
["Fase de Bolha de Segurança da Horda"] = {
134079,
},
["Ver Acupuntura"] = {
134081,
},
["Domination Point: Horde Landing Cinematic [UNUSED]"] = {
134082,
},
["Domination Point: Teleport and Phase Update"] = {
134083,
},
["Cosmetic - Crystalsong Sparkles (1.25)"] = {
134085,
},
["Progresso da construção Enânica"] = {
134086,
},
["Meet the Scout: Garrosh Lands"] = {
134089,
136170,
},
["Concussão de Casco"] = {
134091,
134092,
136431,
},
["Fornecer Comida"] = {
134093,
},
["Resolvendo o problema"] = {
134096,
},
["Well Fed Bunny Report - DWARF"] = {
134097,
},
["Destruir Coxa Carnuda"] = {
134098,
},
["Destruir Rações de Batalha"] = {
134100,
},
["Fornecer Lenha"] = {
134103,
},
["Destruir Raiz Quebradiça"] = {
134105,
},
["Pulso Detectado"] = {
134109,
},
["Procurando Intrusos"] = {
134110,
},
["Bubble Trap Death Aura"] = {
134114,
},
["Dwarf Trap Attack - Boss Emote"] = {
134115,
},
["Shield Channel Point State"] = {
134121,
},
["Comenda do Ancoradouro do Leão"] = {
134125,
},
["Comenda do Ponto de Dominação"] = {
134126,
},
["Combatente da Horda"] = {
134127,
},
["Combatente da Aliança"] = {
134128,
},
["Estandartes da Horda"] = {
134131,
134141,
},
["Caixote de Roedores"] = {
134132,
134137,
134142,
134148,
},
["Obelisco do Engano"] = {
134133,
134138,
134143,
134149,
},
["Altar da Visão da Mente"] = {
134134,
134139,
134144,
134150,
},
["Cavucobôs Reprogramados"] = {
134135,
134140,
134146,
134151,
},
["Estandartes da Aliança"] = {
134136,
134147,
},
["Teleporte da Aeronau"] = {
134152,
},
["Fornecer Munição"] = {
134153,
267561,
},
["Carregado para Caçar Ursos"] = {
134155,
134160,
134479,
},
["Destruir Bala de Canhão Não Explodida"] = {
134161,
},
["Loaded for Bear Bunny Report"] = {
134162,
},
["Teleporte de Barco"] = {
134163,
361030,
387780,
},
["Disparo de Fragmentação"] = {
134164,
246140,
246148,
246151,
246158,
248730,
268081,
268082,
},
["Selvagem"] = {
134165,
134166,
134167,
134168,
134184,
134185,
134213,
134215,
137750,
137751,
137752,
137753,
207872,
},
["Disintegration Beam Precast"] = {
134169,
},
["Efeito de Salva"] = {
134170,
},
["Evocar Cabeça de Fogo Principal"] = {
134176,
},
["Evocar Cabeça de Gelo Principal"] = {
134177,
},
["Evocar Cabeça de Veneno Principal"] = {
134178,
},
["Evocar Cabeça Arcana Principal"] = {
134179,
},
["Contemplem! A Cerveja do Metal!"] = {
134180,
},
["Mina de Mana Fendessol"] = {
134181,
},
["Create Sunreaver Mana Mine Area Trigger"] = {
134182,
},
["Sunreaver Mana Mine Poke Trigger"] = {
134183,
},
["Almofariz"] = {
134186,
134188,
},
["Chute Voador do Macaco"] = {
134187,
},
["Head Location Reserved"] = {
134189,
},
["Trigger DWARF Trap: Master"] = {
134190,
},
["Armadilha ENÂNICA"] = {
134191,
134192,
134193,
134194,
134195,
134196,
},
["Head Move"] = {
134197,
},
["Ping Cannon 01"] = {
134198,
},
["Ping Cannon 02"] = {
134199,
},
["Ping Cannon 03"] = {
134200,
},
["Ping Cannon 00"] = {
134201,
},
["Considerado confiável pelos Grislíngua"] = {
134206,
},
["Evocar Fragmento de Alma Voraz"] = {
134207,
},
["Fenda Anímica"] = {
134208,
184591,
184606,
184611,
184619,
184628,
184631,
188288,
239001,
239004,
336806,
336807,
336809,
338599,
338601,
342328,
344864,
},
["Memória do Relicário"] = {
134210,
},
["Cria do Relicário"] = {
134211,
},
["Fluxo de Mana"] = {
134212,
},
["Deaggro > 60yds"] = {
134218,
153565,
},
["Head Front"] = {
134221,
},
["Summon Anduin 1"] = {
134222,
},
["Hopping Gost Summon Visuals"] = {
134226,
},
["Summon Hopping Ghost"] = {
134227,
},
["Kill Credit: Anduin Escort"] = {
134228,
},
["Despawn Spirit Summon Bunnies"] = {
134231,
},
["Blue Beam Precast"] = {
134236,
},
["Raio da Morte Visual"] = {
134238,
136217,
},
["Fúria de Meng-do"] = {
134240,
},
["Percepção de Gen-li"] = {
134241,
},
["Inveja do Campeão"] = {
134242,
},
["Teleporte Aleatório"] = {
134243,
},
["Set Health Relative to Master"] = {
134246,
},
["Golpe Estrondoso"] = {
134249,
230482,
},
["Impacto Insano"] = {
134250,
134478,
},
["Jump to target"] = {
134253,
140575,
},
["Evocar o Mestre Cervejeiro do Metal"] = {
134254,
},
["Vomitado"] = {
134255,
1315378,
134256,
138309,
153413,
228650,
445811,
},
["Summon Feed Pool"] = {
134259,
139020,
139285,
139286,
140578,
},
["Sinta o Sabor"] = {
134261,
134262,
},
["Barril da Irmandade"] = {
134263,
},
["Test Current Location"] = {
134264,
},
["Suingue de Montaria Hozen"] = {
134275,
},
["Kill Credit: The Monkey King"] = {
134276,
},
["Destruir todo Saque"] = {
134278,
},
["Avaliação"] = {
134280,
418456,
},
["Perfume Fragrante"] = {
134281,
},
["Colônia Barata"] = {
134282,
},
["Rubi Caro"] = {
134283,
},
["Safira Brilhante"] = {
134284,
},
["Gato de Jade"] = {
134285,
},
["Gargantilha de Rubi"] = {
134286,
},
["Gargantilha de Pedra Mágica"] = {
134287,
},
["Anel de Diamante"] = {
134288,
137372,
},
["Anel de Rubi"] = {
134289,
},
["Anel de Ouro"] = {
134290,
},
["Pequena Pilha de Ouro"] = {
134291,
},
["Grande Pilha de Ouro"] = {
134292,
},
["Cálice Dourado"] = {
134293,
},
["Estátua de Elfo Superior"] = {
134294,
},
["Poção Dourada"] = {
134295,
},
["Travessa Dourada"] = {
134296,
},
["Lã"] = {
134297,
},
["Joias da Família"] = {
134298,
},
["Retrato Ornamentado"] = {
134300,
},
["Braceletes de Corda"] = {
134301,
},
["Escudo Órquico Antigo"] = {
134302,
},
["Lâmina Rúnica"] = {
134303,
256921,
256922,
337680,
338469,
},
["Ping My Summoner"] = {
134317,
},
["Pilhar!"] = {
134323,
},
["Incubado"] = {
134335,
134347,
},
["Abrir Baú"] = {
134337,
320060,
332582,
332694,
333078,
333287,
333288,
333289,
333290,
336647,
337030,
337310,
340703,
342081,
376661,
1237592,
1263978,
1283823,
1331623,
},
["Largar Penas"] = {
134338,
140016,
},
["Asas Dedalianas"] = {
134339,
140014,
},
["Interrompido"] = {
134340,
},
["Chão Gélido"] = {
134341,
134694,
139875,
139877,
139909,
139922,
216310,
372053,
372055,
372545,
374466,
385169,
388175,
394783,
395317,
},
["Confiança de Akama"] = {
134342,
},
["Glóbulo Ácido"] = {
134343,
134344,
252498,
326020,
326021,
326022,
},
["Spawn - Ride Demon Creator Vehicle"] = {
134348,
},
["Bomba de Éter"] = {
134349,
134350,
134351,
134373,
},
["Golem Celeste"] = {
134359,
139192,
},
["Corrente de Ar Descendente"] = {
134370,
199345,
199348,
199351,
214340,
214342,
215024,
220855,
396012,
396014,
396015,
},
["Dwarf Trap Complete - Boss Emote"] = {
134371,
},
["Crocitar"] = {
134375,
138923,
138926,
152360,
311130,
311131,
311132,
},
["Cálamos"] = {
134380,
134381,
138052,
138620,
138638,
138639,
138650,
140801,
140934,
158540,
158542,
158564,
158567,
311110,
311112,
311117,
330699,
330702,
},
["Barão do Petróleo"] = {
134382,
},
["Comando Mogu"] = {
134383,
134934,
},
["Snicobomba"] = {
134384,
134387,
},
["Snicobomba - Evocar"] = {
134386,
},
["Horde Exit Plane Teleport"] = {
134388,
},
["Brasa"] = {
134389,
134390,
134391,
},
["Trilha de Visgo"] = {
134397,
134398,
142466,
196237,
196238,
320305,
344001,
363080,
363084,
363194,
364004,
399692,
412424,
412425,
441855,
441856,
446252,
446253,
474153,
474154,
474155,
1217746,
1246981,
},
["Cinder Trigger"] = {
134406,
134629,
},
["Ray of Frost Trigger"] = {
134407,
134630,
},
["Acid Rain Trigger"] = {
134408,
134631,
},
["Nether Bomb Trigger"] = {
134409,
134632,
},
["Fingir de Morto Permanente (Death Var 1 Anim Kit + Stun)"] = {
134413,
},
["Rádula Abrasiva"] = {
134414,
},
["Devorados"] = {
134415,
150983,
180018,
},
["Estilhaçar Jade"] = {
134416,
},
["Libertar o Rei Macaco"] = {
134417,
134418,
},
["Marca do Caçador Verde"] = {
134419,
},
["Lutar contra o Senhor da Guerra de Jade"] = {
134420,
},
["Summon Genn Greymane"] = {
134435,
197648,
},
["Summon Farseer Nobundo"] = {
134436,
},
["Summon Tyrande Whisperwind"] = {
134437,
},
["Summon Jaina Proudmoore"] = {
134438,
},
["Force Cast Summon Farseer Nobundo"] = {
134441,
},
["Force Cast Summon Genn Greymane"] = {
134442,
},
["Force Cast Summon Jaina Proudmoore"] = {
134443,
},
["Force Cast Summon Tyrande Whisperwind"] = {
134444,
},
["Force Cast Summon Sha"] = {
134445,
},
["Criar Larva"] = {
134446,
261422,
},
["Pedra de Batalha Elemental Impecável"] = {
134448,
},
["Ruína Cambiante"] = {
134452,
},
["Summon King Varian"] = {
134468,
},
["Force Cast Summon King Varian"] = {
134469,
},
["Luciferase"] = {
134470,
134472,
139536,
},
["Ping Pandaren"] = {
134471,
},
["Abandon Heart Of The Alliance"] = {
134480,
},
["Corpse Spider Spawn"] = {
134481,
},
["Pedra de Batalha Feral Impecável"] = {
134482,
},
["Corpse Spider Web Spawn"] = {
134483,
},
["Pedra de Batalha dos Bichos Impecável"] = {
134484,
},
["Pedra de Batalha Voadora Impecável"] = {
134486,
},
["Pedra de Batalha Mágica Impecável"] = {
134487,
},
["Pedra de Batalha Aquática Impecável"] = {
134488,
},
["Pedra de Batalha Mecânica Impecável"] = {
134489,
},
["Pedra de Batalha dos Mortos-vivos Impecável"] = {
134490,
},
["Pedra de Batalha dos Humanoides Impecável"] = {
134491,
},
["Pedra de Batalha dos Draconianos Impecável"] = {
134492,
},
["Complete Heart Of The Alliance"] = {
134493,
},
["Pedra de Batalha Elemental Polida"] = {
134494,
},
["Pedra de Batalha Feral Polida"] = {
134495,
},
["Pedra de Batalha Polida"] = {
134496,
},
["Pedra de Batalha Voadora Polida"] = {
134497,
},
["Pedra de Batalha Mágica Polida"] = {
134498,
},
["Pedra de Batalha Aquática Polida"] = {
134499,
},
["Head Recently Cast"] = {
134500,
},
["Pedra de Batalha Mecânica Polida"] = {
134501,
},
["Pedra de Batalha dos Mortos-vivos Polida"] = {
134502,
},
["Pedra de Batalha dos Humanoides Polida"] = {
134503,
},
["Pedra de Batalha dos Draconianos Polida"] = {
134504,
},
["Head Trigger Cast"] = {
134507,
},
["Pedra de Batalha Aquática Perfeita"] = {
134508,
},
["Estase do Sha"] = {
134511,
},
["Pedra de Batalha Feral Perfeita"] = {
134512,
},
["Aparição de Sha"] = {
134513,
},
["Pedra de Batalha dos Bichos Perfeita"] = {
134514,
},
["Pedra de Batalha dos Draconianos Perfeita"] = {
134515,
},
["Pedra de Batalha Elemental Perfeita"] = {
134516,
},
["Pedra de Batalha Voadora Perfeita"] = {
134517,
},
["Pedra de Batalha dos Humanoides Perfeita"] = {
134518,
},
["Pedra de Batalha Mágica Perfeita"] = {
134519,
},
["Pedra de Batalha Mecânica Perfeita"] = {
134520,
},
["Pedra de Batalha dos Mortos-vivos Perfeita"] = {
134521,
},
["Vestindo-se para matar"] = {
134522,
222256,
},
["Ambient Corpse Spider Spawn"] = {
134523,
},
["Ambient Corpse Anchor Spawn"] = {
134529,
},
["Fio de Teia"] = {
134531,
192703,
218072,
218203,
},
["Pura Emoção"] = {
134533,
},
["Espírito Raivoso"] = {
134534,
},
["Gatinho Borralheiro"] = {
134538,
},
["Muco Ácido"] = {
134540,
},
["Fazedor de Bombas"] = {
134541,
},
["Grito de Guerra de Grito Infernal"] = {
134542,
},
["Ruins Portal Click"] = {
134550,
},
["Spawn Conversation Stalker"] = {
134553,
134575,
135777,
},
["Party Trigger"] = {
134557,
},
["Música do Blingtron"] = {
134558,
134559,
},
["Summon Lor'themar Speech"] = {
134560,
},
["Cancel Lor'themar Speech"] = {
134561,
},
["Sparkrocket Portal Click"] = {
134562,
},
["Bolsa do Brigão"] = {
134565,
},
["Bolsa Cheia do Brigão"] = {
134566,
},
["Progresso da construção Pandarênica"] = {
134567,
},
["Corcel da Ventania"] = {
134573,
},
["Memória do Cume"] = {
134574,
},
["Icewall Spawn Spell"] = {
134576,
137361,
},
["Lion's Landing Defense Skybox"] = {
134578,
},
["Distance Tracker"] = {
134579,
},
["5.1 Intro Quest - Horde"] = {
134582,
},
["5.1 Intro Quest - Alliance"] = {
134583,
},
["Barreira Emocional"] = {
134584,
},
["Luvas da Bipsi"] = {
134585,
},
["Terminar Muralha de Gelo"] = {
134586,
},
["Kit de S.H.A.R.K."] = {
134590,
},
["Summon Conversation Stalker"] = {
134606,
135907,
146318,
147225,
148024,
149898,
151368,
151960,
151961,
154880,
155765,
163818,
165054,
165063,
169046,
},
["Abandon \"The Path Less Traveled\" Clean Up"] = {
134607,
},
["Entrar no Templo Negro"] = {
134608,
},
["Fran/Riddoh Abatido"] = {
134612,
},
["Frio"] = {
134614,
},
["Morno"] = {
134615,
},
["Quente"] = {
134616,
400746,
},
["O destino de Dalaran"] = {
134617,
},
["The Fate of Dalaran - Credit"] = {
134618,
},
["Configuração de Veículo"] = {
134620,
},
["Well Fed Bunny Report - PANDAREN"] = {
134622,
},
["Má Sorte"] = {
134624,
},
["Efeito de Portal: Ancoradouro do Leão"] = {
134627,
},
["+10% de EXP da Mascote de Batalha"] = {
134635,
},
["Evocar Anomalia Arcana"] = {
134638,
1230132,
},
["Enchendo o Barril"] = {
134641,
},
["Nós trupica mas não cai"] = {
134642,
134701,
},
["Destruir Barril Fora do Lugar"] = {
134643,
},
["Pedra de Batalha Impecável"] = {
134644,
},
["Pedra de Batalha Perfeita"] = {
134645,
},
["Cinzas Flamejantes"] = {
134648,
134756,
134758,
135052,
136330,
137668,
162476,
162477,
162478,
162498,
162558,
},
["Anomalia Visual"] = {
134649,
},
["Baluarte de Escudos"] = {
134650,
},
["Lion's Landing: Teleport and Phase Update"] = {
134652,
},
["Lion's Landing: Cinematic Aura"] = {
134653,
},
["Detected (Sound)"] = {
134654,
},
["Destruir Ferro Krasari"] = {
134655,
},
["Hair of the Dog Bunny Report"] = {
134657,
},
["Inimigo Encontrado"] = {
134659,
},
["Depositando Fogo Líquido"] = {
134661,
},
["Coletar Fogo Líquido"] = {
134663,
},
["Mordiscado"] = {
134668,
},
["Verificar Colocação do Caldeirão"] = {
134670,
134922,
},
["Criar Sentinela"] = {
134671,
},
["Summon Sha - Random - Master"] = {
134672,
},
["Fornecer Caldeirão"] = {
134673,
134684,
134923,
},
["Evocar Sha Grande"] = {
134675,
},
["Destruir Fogo Líquido"] = {
134676,
},
["Evocar Sentinela"] = {
134677,
274933,
275634,
275655,
292402,
302473,
},
["Fornecer Metal"] = {
134680,
},
["Depositando Lúpulo da Selva"] = {
134681,
},
["Destruir Lúpulo da Selva"] = {
134682,
},
["Summon Soulbreaker"] = {
134683,
},
["Forcecast Summon Soulbreaker"] = {
134685,
},
["Depositando Água Beijada pelo Espírito"] = {
134686,
},
["Destruir Água Beijada pelo Espírito"] = {
134687,
},
["Golpe Devastador"] = {
134688,
172982,
172983,
174930,
185509,
204235,
230438,
248375,
296976,
421865,
421867,
},
["Lúcido"] = {
134689,
134700,
134746,
},
["Ray of Frost Area Trigger"] = {
134692,
},
["Acordar Pandaren"] = {
134695,
},
["Wake Pandaren Effect"] = {
134696,
134855,
},
["Ordenhando"] = {
134697,
},
["Criar Leite de Iaque Fresco"] = {
134698,
},
["Brewing Visual"] = {
134703,
},
["Pandaren Trap ASLEEP - Boss Emote"] = {
134704,
},
["Update Phase Shift"] = {
134715,
384178,
1216840,
},
["Apoio Financeiro: Herói"] = {
134719,
},
["Apoio Financeiro: Monstro"] = {
134720,
},
["Investimento de Risco"] = {
134723,
},
["Recompensa do Financiador"] = {
134724,
134725,
},
["Criar Disfarce de Kor'kron"] = {
134731,
},
["Fadiga de Batalha"] = {
134732,
206868,
207650,
},
["Disfarce de Kor'kron"] = {
134733,
134734,
134736,
141886,
141892,
141893,
},
["PvP Rules Enabled (HARDCODED)"] = {
134735,
},
["Pick Charge Target Summon Dest"] = {
134737,
},
["Semente de Terraviva"] = {
134743,
134745,
},
["Florescer de Terraviva"] = {
134748,
},
["Zandalari Spell Focus Cosmetic"] = {
134749,
},
["Near Cone Slice"] = {
134751,
},
["Near Mid Cone Slice"] = {
134752,
},
["Mid Cone Slice"] = {
134753,
},
["Far Mid Cone Slice"] = {
134754,
},
["Olho Inflamado"] = {
134755,
140502,
196306,
203064,
203065,
203066,
203067,
203068,
203069,
203070,
203071,
203072,
203073,
203074,
203075,
203076,
203077,
203079,
229954,
229967,
229968,
247330,
247332,
247358,
247360,
253703,
1249587,
},
["Padrão da Sentinela do Olho"] = {
134757,
196303,
},
["Proc Test"] = {
134760,
381462,
},
["Pedra de Batalha dos Bichos Polida"] = {
134761,
},
["Begin Day E Questing"] = {
134764,
},
["Soulbreaker Clean-Up"] = {
134765,
},
["Armas Disponíveis"] = {
134766,
},
["Correntes da Fé"] = {
134767,
},
["Fúria da Luz"] = {
134768,
250281,
250282,
250283,
286447,
286740,
415731,
415732,
415735,
415736,
},
["Cai Fora!"] = {
134772,
352159,
356559,
357799,
456632,
456650,
},
["Begin Day E Questing pt. 2"] = {
134773,
},
["Drenar"] = {
134776,
180424,
180425,
180445,
180446,
181068,
187340,
202658,
202706,
202707,
202716,
202717,
212568,
214427,
215482,
216433,
216435,
222487,
222488,
247739,
247742,
266173,
267237,
308055,
318242,
322065,
326077,
326079,
329085,
330746,
334732,
339460,
339472,
},
["Estocada Devastadora"] = {
134777,
},
["Begin Day E Questing pt. 3"] = {
134783,
},
["Corvos de Izu"] = {
134784,
134785,
},
["Golpe Esfacelante"] = {
134788,
143494,
147674,
244882,
254317,
259406,
261646,
274633,
390256,
1250394,
1270274,
1270351,
1315446,
},
["Família Morta"] = {
134789,
},
["Fúria Emplumada"] = {
134790,
},
["Orestes Guardian Aura"] = {
134792,
},
["Aenea Guardian Aura"] = {
134793,
},
["Guincho Desorientador"] = {
134795,
},
["Brado de Convocação do Rei Varian Wrynn"] = {
134796,
},
["Estandarte do Rei Varian Wrynn"] = {
134797,
},
["A King Among Men: Summon Varian Guardian"] = {
134798,
},
["A King Among Men: Summon Varian Guardian Nearby"] = {
134799,
},
["Conduto Elétrico"] = {
134800,
134803,
134808,
},
["Begin Day E Questing pt. 4"] = {
134801,
},
["Mentalidade de Enxame"] = {
134805,
},
["Clear Death Beam Visual"] = {
134806,
},
["Tower Test"] = {
134807,
},
["Marcador de Raio (e Bomba)"] = {
134809,
},
["Far Cone Slice"] = {
134814,
},
["Teste"] = {
134816,
161360,
277254,
297248,
297250,
297251,
303089,
303094,
303927,
306308,
308568,
316514,
344828,
395073,
395384,
400000,
413223,
425698,
429238,
430146,
434267,
436653,
436685,
437545,
438951,
452025,
453352,
453789,
453795,
453805,
453806,
456471,
456678,
462293,
1232551,
1257743,
1272354,
1274960,
},
["A King Among Men: Trigger Varian - Troteman Found"] = {
134817,
136025,
},
["A King Among Men: Trigger Varian - Hilda Found"] = {
134818,
},
["Energia Descarregada"] = {
134820,
134821,
137446,
},
["Chute Nocauteante"] = {
134823,
189467,
197251,
},
["Descarga Visual"] = {
134824,
134825,
134827,
},
["AK Test"] = {
134830,
},
["Iron Fisted Bunny Report"] = {
134834,
},
["Swarm Mentality Hidden Periodic Trigger Buff"] = {
134835,
},
["Swarm Mentality Creature Counter Hidden Spell"] = {
134836,
},
["A King Among Men: Troteman Kill Credit"] = {
134837,
},
["A King Among Men: Trigger Troteman 01"] = {
134838,
},
["A King Among Men: Trigger Troteman 02"] = {
134839,
},
["A King Among Men: Hilda Kill Credit"] = {
134840,
},
["A King Among Men: Trigger Hilda 01"] = {
134842,
},
["Drenar Energia + Medidor Visual"] = {
134843,
},
["A King Among Men: Trigger Hilda 02"] = {
134844,
},
["A King Among Men: Trigger Hilda 03"] = {
134845,
},
["A King Among Men: Trigger Hilda 04"] = {
134846,
},
["Mecafolião"] = {
134847,
},
["Estranha Energia"] = {
134850,
146427,
165313,
},
["Montar Nuvem"] = {
134854,
},
["Grito de Guerra Zandalari"] = {
134856,
},
["Campo temporal: Desaceleração"] = {
134858,
},
["Kill Credit: Rommath"] = {
134861,
},
["Kill Credit: Aethas"] = {
134862,
},
["Impacto de Barriga"] = {
134864,
134872,
},
["Cena do Vinho da Memória"] = {
134866,
},
["Sucumbindo às Emoções"] = {
134867,
},
["Memory Wine Scene: Init"] = {
134868,
},
["Memory Wine Scene: Dummy Aura"] = {
134869,
},
["Passividade"] = {
134875,
},
["Começar Vigilância"] = {
134877,
},
["Setas do Sha"] = {
134878,
},
["Reverse Sha Channeling"] = {
134880,
135844,
},
["Boss Emote - Use Disguise"] = {
134881,
},
["Cervexplosivo"] = {
134884,
},
["Disfarce de Grômulo"] = {
134886,
},
["Disparo do Canhão Dragão"] = {
134890,
},
["Espírito do Fogo Pandaren"] = {
134892,
},
["Espírito do Ar Pandaren"] = {
134894,
},
["Espírito da Terra Pandaren"] = {
134895,
},
["Trigger PANDAREN Trap: Master"] = {
134899,
},
["Armadilha PANDARÊNICA"] = {
134901,
134902,
134903,
134904,
134905,
134906,
},
["Saia da Feira!"] = {
134908,
},
["Guard Area Trigger"] = {
134909,
},
["ALMÔNDEGA IRADO!"] = {
134911,
},
["Evocar Mago de Barriga"] = {
134914,
},
["Teleporte: Casa de Bort"] = {
134917,
},
["Banheira de Cerveja"] = {
134918,
},
["Pisada Terremoto"] = {
134920,
},
["Destruir Óleo de Cobra"] = {
134924,
},
["Lança de Qon de Ferro"] = {
134927,
},
["Andarilho de Negraluna"] = {
134931,
},
["Não Ative Novamente"] = {
134939,
},
["Aura Gélida do Sr. Bigglesworth"] = {
134940,
},
["Ping Garrosh"] = {
134942,
168783,
},
["Determinação do Soldado Raso"] = {
134944,
},
["Treinamento da AVIN"] = {
134945,
},
["Pegada do Sha"] = {
134948,
},
["Shan Kien vs. Player Reverse Sha Channeling"] = {
134949,
},
["Evocar Garrosh Grito Infernal"] = {
134951,
},
["Fornecer Metal Pesado"] = {
134952,
},
["Tenacidade do Bruto"] = {
134953,
},
["Elite Kor'kron"] = {
134954,
},
["Heavy Metal Bunny Report"] = {
134957,
},
["Ping Garrosh - Reaction"] = {
134960,
},
["Garrosh Smells You Area Trigger"] = {
134961,
},
["Salto de Garrosh"] = {
134968,
},
["Assistência Arcana"] = {
134969,
},
["Escuta Bem Disfarçada"] = {
134970,
},
["Cosmetic - Heroic Leap Effect"] = {
134971,
},
["Certeza Absoluta"] = {
134976,
135080,
},
["Voice of the Gods Scene: Init"] = {
134978,
},
["Voice of the Gods Scene: Dummy Aura"] = {
134979,
},
["Voice of the Gods Scene"] = {
134980,
},
["Meet the Scout: Varian Lands"] = {
134985,
},
["Poção do Poder do Brigão"] = {
134986,
},
["Poção da Astúcia do Brigão"] = {
134987,
},
["A King Among Men: Trigger Lynna Salute"] = {
134988,
},
["Poção da Destreza do Brigão"] = {
134989,
},
["Decodificando"] = {
134993,
167981,
},
["Meet the Scout: Summon Hilda Actor"] = {
134996,
},
["O Nariz Sabe"] = {
134997,
},
["Poção de Cura do Brigão"] = {
134998,
},
["Três Quartos de Torta"] = {
134999,
196307,
},
["Inicializador de Incorporealidade Incompleta"] = {
135002,
},
["Ray of Frost Cleanup"] = {
135010,
},
["Solução Química de Kafa de Aceleração do Helix"] = {
135011,
},
["Ping Nero"] = {
135012,
},
["Senhor da Guerra de Jade Derrotado"] = {
135013,
},
["Lançar Fruta Podre"] = {
135014,
},
["Chute de Garrosh"] = {
135020,
},
["Agent Townsley Credit"] = {
135021,
},
["Dragão do Carrossel"] = {
135022,
},
["Grifo do Carrossel"] = {
135023,
},
["Evocar Lor'themar"] = {
135024,
135204,
138088,
138097,
139721,
282535,
282536,
298486,
301779,
301780,
},
["Murloc do Carrossel"] = {
135025,
},
["Foguete do Carrossel"] = {
135026,
},
["Mantícora do Carrossel"] = {
135027,
},
["Clear Shan Kien Aura"] = {
135028,
},
["Arcane Cast Visual - Instant"] = {
135030,
},
["Evocar Cachorro"] = {
135037,
314487,
314496,
},
["Usando uma Rosa"] = {
135038,
},
["Flor Adorável"] = {
135040,
},
["Usando Óculos"] = {
135041,
},
["Usando um Chapéu Bobo"] = {
135042,
},
["Evocar Máquina de Festa"] = {
135043,
},
["Ping \"To Catch A Spy\" Actors - 1"] = {
135044,
},
["Ping \"To Catch A Spy\" Actors - 2"] = {
135045,
},
["Ping \"To Catch A Spy\" Actors - 3"] = {
135046,
},
["Ping \"To Catch A Spy\" Actors - 4"] = {
135047,
},
["Ping \"To Catch A Spy\" Actors - 5"] = {
135048,
},
["Ping \"To Catch A Spy\" Actors - 6"] = {
135049,
},
["See the Monkey King"] = {
135050,
},
["Correntes de Prisioneiro"] = {
135051,
415784,
415785,
},
["O Trono do Rei"] = {
135054,
},
["O cabo"] = {
135055,
},
["Salto Interdimensional"] = {
135056,
},
["Montar a Marreta"] = {
135057,
},
["Chute!"] = {
135062,
},
["Take Drink - Mogu Melon twist"] = {
135063,
},
["Take Drink - Rusty Dagger"] = {
135064,
},
["Take Drink - Pink Marmot"] = {
135065,
},
["Create Drink - Pink Marmot"] = {
135066,
},
["Create Drink - Rusty Dagger"] = {
135067,
},
["Create Drink - Mogu Melon Twist"] = {
135068,
},
["Find Connelly - Kill Credit"] = {
135069,
},
["Summon Connelly"] = {
135070,
},
["Alliance Exit Plane Teleport"] = {
135071,
},
["Convite para Área VIP"] = {
135072,
},
["Poção de Cura Mega Potente do Brigão"] = {
135081,
},
["Favor de Amigo"] = {
135082,
},
["A Marreta Harmônica"] = {
135087,
},
["Gerador de Algoritmo de Predição de Ataque"] = {
135088,
},
["The Harmonic Mallet - Clean-up"] = {
135089,
},
["Trovejado"] = {
135091,
135095,
135096,
135098,
199042,
199045,
213913,
217383,
217384,
255817,
257516,
396278,
396342,
1235657,
1242210,
1242356,
1242419,
},
["Bênção Ancestral Pandarênica"] = {
135094,
},
["Darnassus Dome Edge FX"] = {
135099,
},
["Drenar o Fraco"] = {
135101,
135102,
135103,
},
["Autodesarmamento"] = {
135104,
140569,
189017,
197795,
334662,
},
["Bomba de Chamas"] = {
135110,
217111,
217112,
217113,
217136,
},
["Sacar Lança"] = {
135111,
},
["Extensão de Chamas"] = {
135112,
136309,
},
["Summon Sha from Energized Iron pt. 1"] = {
135113,
},
["Summon Sha from Rock pt. 2"] = {
135117,
},
["Evocar Sarannha"] = {
135119,
135126,
135198,
135208,
},
["Summon Ore from Energized Iron pt. 3"] = {
135122,
},
["Summon Ore from Energized Iron pt. 2"] = {
135123,
},
["Estilhaços de Rubi visual"] = {
135125,
},
["Evocar Rommath"] = {
135127,
135128,
135130,
135131,
135192,
135195,
135202,
},
["Mão do Mago"] = {
135129,
135173,
135174,
135177,
},
["Evocar Avartu"] = {
135135,
},
["Ego Inflado"] = {
135137,
144380,
335019,
},
["Instance Portal Dummy"] = {
135139,
135209,
},
["Resiliência Congelada"] = {
135142,
135144,
},
["Trovão Estrondoso"] = {
135143,
135150,
135151,
135153,
396423,
397110,
436707,
1214324,
1214325,
1214326,
},
["Motor de Combustão Externa"] = {
135148,
135149,
},
["Jogando Sujo"] = {
135152,
},
["Giro de Bala de Canhão"] = {
135154,
135160,
},
["Ride Segacedi"] = {
135155,
},
["Pegapega"] = {
135156,
},
["Área de Furtividade"] = {
135157,
156136,
},
["Anim Replacement - Swim to Fall"] = {
135159,
},
["Divine Bell Completion Phase"] = {
135165,
135167,
135231,
135232,
},
["Soar o Alarme"] = {
135166,
},
["Summon Darnassian Mage"] = {
135168,
},
["The Divine Bell - Alliance Scene"] = {
135169,
},
["Teleporte da Jaina"] = {
135170,
334184,
343882,
344947,
},
["Arremessar Livros"] = {
135171,
},
["Jaina's Teleport Aura"] = {
135172,
},
["Arremessar Poções"] = {
135175,
},
["Arremessar Espadas"] = {
135178,
},
["Evocar Imagem"] = {
135179,
135180,
135181,
135182,
135183,
135184,
135185,
135186,
135187,
135188,
135189,
135190,
},
["Raio de Prata"] = {
135193,
},
["Teleporte para os Esgotos"] = {
135194,
},
["Evocar Aethas"] = {
135196,
135203,
135278,
138102,
139723,
},
["Falcodrago"] = {
135197,
1266372,
},
["Zona Morta: Esquerda"] = {
135199,
},
["Evocar Halduron"] = {
135205,
136045,
},
["Ping Night Elves"] = {
135210,
},
["Teleporte de Aryna"] = {
135211,
135221,
},
["Evocar Ishi"] = {
135212,
135214,
},
["Summon Orestes Area Aura"] = {
135215,
},
["Summon Aenea Area Aura"] = {
135216,
},
["Bombas Aniquiladoras"] = {
135219,
135222,
},
["Disparo Encantado"] = {
135220,
138781,
},
["Zona Morta: Direita"] = {
135223,
},
["Spray Bicho-xô Mão na roda"] = {
135224,
},
["Zona Morta: Costas"] = {
135225,
159723,
},
["Evocar Fragmentos de Xisto"] = {
135226,
},
["Reação Adversa"] = {
135227,
1286134,
},
["Summon Controller Delay"] = {
135247,
},
["Chefe Ingô Ingô"] = {
135248,
},
["Energias Coalescentes"] = {
135250,
},
["Mordida Dolorosa"] = {
135251,
147568,
147569,
147589,
202293,
250208,
300856,
389562,
392733,
},
["Aranha Descarnada Gigante"] = {
135254,
},
["Abominação Fúngica"] = {
135255,
},
["Sr. Bigglesworth"] = {
135256,
},
["Filhotinho Remendado"] = {
135257,
},
["Arauto das Chamas"] = {
135258,
},
["Diabrete Flamecerne"] = {
135259,
},
["Progresso da construção noctiélfica."] = {
135260,
},
["Núcleo de Pedra-borralho"] = {
135261,
},
["Filhote Bravo"] = {
135263,
},
["Chrominius"] = {
135264,
},
["Dragoguarda Garra da Morte"] = {
135265,
},
["Glóbulo de Viscidus"] = {
135266,
},
["Ídolo Anubisath"] = {
135267,
},
["Matamentes em Miniatura"] = {
135268,
},
["Dispare uma Salva"] = {
135269,
161447,
},
["Bastão de Aríete"] = {
135271,
},
["Evocar Jaina"] = {
135277,
135295,
135893,
139026,
139027,
139720,
298088,
302560,
302561,
302909,
302911,
356714,
},
["Summon Sunreaver A"] = {
135280,
},
["Summon Sunreaver B"] = {
135281,
},
["Summon Sunreaver C"] = {
135282,
},
["Summon Sunreaver D"] = {
135283,
},
["Summon Sunreaver E"] = {
135284,
},
["Unhas e Dentes"] = {
135286,
135288,
135601,
162245,
162246,
391602,
},
["Dynamite Visual"] = {
135290,
},
["Well Fed Bunny Report - NIGHT ELF"] = {
135291,
},
["Detonador de Explosivos"] = {
135292,
},
["Armadilha de Piche"] = {
135299,
187698,
187699,
187700,
256678,
256679,
256682,
256688,
454591,
454592,
454593,
},
["Cidadão Fendessol Evacuado"] = {
135301,
},
["Intimidar Cidadão Fendessol"] = {
135303,
},
["Provocar Cidadão Fendessol"] = {
135304,
},
["Revistar Soldado Caído"] = {
135305,
},
["Enxertando"] = {
135306,
},
["Enxertado"] = {
135307,
135441,
},
["Grafted In Bunny Report"] = {
135308,
},
["Espreitador em Chamas"] = {
135311,
},
["Fogo de Pólvora"] = {
135314,
},
["Mantícora de Montaria"] = {
135316,
274103,
306164,
},
["Encher Balde"] = {
135317,
420052,
},
["Queimadura de Pólvora"] = {
135318,
},
["Fill Bucket Effect"] = {
135319,
},
["Hidratado"] = {
135320,
135437,
1279691,
1280337,
},
["Water Bucket Bunny Report"] = {
135321,
},
["Dirt Mound Deposit Check"] = {
135322,
},
["Fertilizar a Terra"] = {
135323,
},
["Estapear Cidadão Fendessol"] = {
135324,
},
["Solo Fértil"] = {
135325,
135439,
},
["Fertile Ground Bunny Report - NIGHT ELF"] = {
135326,
},
["Teleporte para Luaprata"] = {
135327,
255827,
284983,
1297914,
1297915,
},
["Lágrima dos Sin'dorei"] = {
135330,
},
["HMC Dummy Effect Current Target 5"] = {
135332,
},
["HMC Dummy Effect Current Target 6"] = {
135333,
},
["HMC Dummy Effect Current Target 7"] = {
135334,
},
["HMC Dummy Effect Current Target 8"] = {
135335,
},
["Summon Tak-Tak's Kite B"] = {
135336,
},
["Nhoc Nhoc Nhoc"] = {
135342,
204726,
},
["Facas Ensanguentadas"] = {
135343,
},
["Arrancar!"] = {
135344,
},
["Ajuda de Aliado"] = {
135351,
},
["Formação de Falange"] = {
135356,
},
["Defesa Impenetrável"] = {
135360,
},
["Zona Morta: Frente"] = {
135361,
},
["Phalanx Formation - Phalanx Wall Area Trigger"] = {
135363,
},
["Summon Tak-Tak's Kite C"] = {
135364,
},
["Summon Tak-Tak's Kite D"] = {
135365,
},
["Summon Tak-Tak's Kite E"] = {
135366,
},
["Summon Tak-Tak's Kite F"] = {
135367,
},
["Summon Tak-Tak's Kite H"] = {
135368,
},
["Summon Tak-Tak's Kite I"] = {
135369,
},
["Summon Tak-Tak's Kite L"] = {
135370,
},
["Mutilação"] = {
135371,
190324,
},
["Perdedor Chateado"] = {
135372,
135379,
},
["Picareta Giratória"] = {
135374,
135375,
135402,
270379,
271441,
},
["Engarrafado"] = {
135376,
},
["Summon Fennie's Kite C"] = {
135380,
},
["Atiçar a Turba"] = {
135387,
294312,
},
["Pó do Sono Encantado"] = {
135388,
},
["Summon Fennie's Kite E"] = {
135390,
},
["Summon Fennie's Kite F"] = {
135391,
},
["Summon Fennie's Kite G"] = {
135392,
},
["Summon Fennie's Kite H"] = {
135393,
},
["Summon Fennie's Kite J"] = {
135394,
},
["Summon Fennie's Kite L"] = {
135395,
},
["Golpe Sedento de Sangue"] = {
135396,
},
["Hozen Brawler Ping"] = {
135398,
},
["Hozen Braler - Engaged"] = {
135399,
},
["Impacto de Bala de Canhão"] = {
135400,
},
["Super Marmota"] = {
135401,
},
["Atiçando a Turba"] = {
135408,
},
["Ping Loose Soil"] = {
135409,
},
["Evocar Trepadeira Selvagem"] = {
135410,
},
["Night Elf Trap Attack - Boss Emote"] = {
135411,
},
["Arcane Submission Bunny State"] = {
135412,
},
["Submissão Arcana"] = {
135413,
135482,
135485,
},
["Grande Grifo Encouraçado"] = {
135416,
},
["Grande Mantícora Encouraçada"] = {
135418,
},
["Lorewalker Stage Effect - Light Beam: Feralas Green"] = {
135419,
},
["Investida Brutal"] = {
135421,
135427,
135429,
198493,
198497,
198803,
221140,
221141,
221143,
247183,
247186,
273429,
273431,
453950,
453951,
453954,
453955,
453958,
1214751,
1214752,
},
["Choque Remoto Reconfigurado"] = {
135422,
},
["Ping the Jade Warlord"] = {
135423,
},
["Regatar Falcodrago"] = {
135424,
},
["Mirar para Ferir"] = {
135426,
},
["Hozen-Fu Effect"] = {
135430,
},
["Hozen-Fu"] = {
135432,
},
["Guarda de Honra"] = {
135433,
},
["Bota na Cabeça"] = {
135434,
135865,
},
["Sufoque-os!"] = {
135443,
},
["Sufoque-os"] = {
135444,
},
["Jogar Melancia Podre"] = {
135446,
},
["Você Fede!"] = {
135451,
},
["Abandon The Monkey King"] = {
135452,
},
["Carregar Tanque principal"] = {
135454,
},
["Tocando"] = {
135456,
135822,
260289,
268833,
342222,
342568,
1266314,
},
["Lançando Explosivo Instável"] = {
135458,
},
["Update Phases"] = {
135460,
143944,
155164,
190978,
284644,
294488,
295441,
295442,
296611,
308985,
308987,
368681,
370256,
},
["Radius Marker (with arrow)"] = {
135464,
135913,
},
["Trigger NIGHT ELF Trap: Master"] = {
135471,
},
["Armadilha Noctiélfica"] = {
135474,
135475,
135476,
135477,
135478,
135479,
},
["Necessary Breaks Trigger"] = {
135480,
},
["Summon Anduin 2"] = {
135481,
},
["Quebrando tudo: Vazamento de Óleo"] = {
135483,
},
["Enraizado"] = {
135484,
203239,
213150,
325933,
430160,
431769,
1213157,
1250253,
},
["Mate-me Fantástico"] = {
135488,
},
["Entangliing Root Visual"] = {
135489,
},
["Impacto de Glaive"] = {
135492,
},
["Twinbraid Kill Credit"] = {
135493,
},
["Mau Hálito"] = {
135499,
135500,
142994,
184464,
188476,
200781,
200786,
200789,
208504,
208505,
219583,
219598,
221303,
221304,
253679,
},
["Periodic Abort Trigger"] = {
135501,
136793,
},
["Trigger Connelly Farewell"] = {
135505,
},
["Trigger Connelly Greeting"] = {
135506,
},
["Jogos Mentais"] = {
135507,
323673,
323701,
323705,
323706,
323707,
337051,
375901,
375902,
375903,
375904,
375905,
440339,
},
["Raízes Antigas"] = {
135508,
},
["Pensamentos Atormentados"] = {
135510,
},
["Exploding Crates - Flying"] = {
135512,
},
["Gêiser de Petróleo"] = {
135514,
271735,
},
["Continue Atacando!"] = {
135522,
},
["Embalo de Combate"] = {
135524,
},
["Corpo Reforjado"] = {
135529,
},
["Pouso do Assento Ejetor do Quebrapedra"] = {
135530,
},
["Alma Reforjada"] = {
135531,
},
["Mente Reforjada"] = {
135532,
},
["Hot Oil Cauldron Ride Vehicle Aura"] = {
135539,
},
["Transformação de Ishi"] = {
135541,
135543,
135638,
},
["Escudo Quebrado"] = {
135542,
1294563,
},
["Barreira de Força"] = {
135545,
210716,
227173,
1213815,
},
["Batida de Glaive"] = {
135552,
135554,
135555,
135577,
135578,
135579,
},
["Marcador Reforjado"] = {
135556,
},
["Glaive Celeste"] = {
135563,
135564,
135580,
135581,
},
["Caçador Gracioso"] = {
135568,
},
["Mãos Ligeiras"] = {
135569,
},
["Ventos Velozes"] = {
135570,
135583,
136161,
136574,
136590,
136591,
136592,
136596,
137654,
137656,
137710,
137711,
176559,
376346,
382118,
383871,
384910,
384935,
384940,
384946,
385154,
467341,
1254670,
},
["Summon Wild Treants"] = {
135571,
},
["Buraco de Minhoca Portátil"] = {
135572,
},
["Buraco de Minhoca puxa o alvo"] = {
135573,
136095,
136096,
136097,
136308,
},
["Foguete de Salva"] = {
135574,
136109,
136110,
136284,
136297,
},
["Barco de Guerra Cosmético"] = {
135575,
},
["Extra Action Button Cover Spell"] = {
135576,
},
["Transform - Cosmetic Visual"] = {
135586,
},
["Granada"] = {
135592,
273918,
273919,
},
["Bomba de Raios"] = {
135594,
136023,
136307,
257531,
257663,
257664,
257665,
257666,
257667,
265488,
265489,
265490,
272301,
273978,
},
["Rio de Dor"] = {
135595,
},
["Stage 2 - Boss Emote"] = {
135598,
},
["Mina Terrestre Portátil"] = {
135599,
136106,
136107,
},
["Ativar Ovelha Explosiva"] = {
135604,
},
["Detonar Ovelha"] = {
135605,
},
["Segredos Imortais"] = {
135607,
},
["Soprando Fogo"] = {
135612,
135613,
},
["Atiçar as Chamas"] = {
135614,
329425,
329426,
393827,
},
["Pierre"] = {
135615,
138824,
139196,
},
["Tiro de Artilharia"] = {
135616,
285928,
},
["Embalo de Investida"] = {
135617,
},
["Golpe Vencedor"] = {
135619,
},
["Grande Bagata"] = {
135625,
135626,
},
["Periodic Garrosh Yell"] = {
135627,
},
["Onda do Sha"] = {
135628,
135629,
135630,
136112,
136114,
136115,
},
["Cano de Atirar Ativado por Alavanca"] = {
135631,
135632,
},
["Encantar Âmbar"] = {
135641,
},
["Encantar Mishka"] = {
135642,
},
["Vingança Imortal"] = {
135643,
},
["5.1 Finale Scene - Horde"] = {
135648,
},
["Projétil de Francoatirador"] = {
135651,
},
["Encantar Sully"] = {
135653,
},
["Colocar Foguetes"] = {
135654,
},
["Colocar bombas"] = {
135655,
},
["Colocar Cano de Atirar"] = {
135656,
},
["Evocar Bombas Aniquiladoras"] = {
135657,
},
["Summon Boomsticks"] = {
135658,
},
["Evocar Foguetes"] = {
135659,
},
["Time Expired Keep Working - Boss Emote"] = {
135660,
},
["Manual Labor Boss Emote"] = {
135661,
},
["Progress Rate Boss Emote"] = {
135662,
},
["A King Among Men: Varian Guardian Controller"] = {
135668,
},
["Thrall Guardian Aura"] = {
135669,
},
["Pancada Iaque"] = {
135675,
},
["Quest - Generic Quest Ping Self"] = {
135677,
},
["Ataque Iaque"] = {
135679,
135686,
},
["Corrente da Difusão"] = {
135681,
135990,
135991,
135992,
135993,
135994,
},
["Seta Propagante"] = {
135683,
136361,
136366,
136372,
136391,
136395,
138706,
389675,
389678,
},
["Summon Sunny"] = {
135687,
},
["Graveto do Tenente Jacobson"] = {
135688,
},
["Pegando Graveto"] = {
135690,
},
["Plus Five Boss Emote"] = {
135697,
},
["Ira Liberada"] = {
135698,
145212,
145214,
145216,
},
["Efeito do Portal: Ponto de Dominação"] = {
135702,
},
["Grande Comenda do Pescador"] = {
135704,
},
["Prevention Aura - Laborer's Tool"] = {
135706,
},
["Laborer's Tool Boss Emote"] = {
135708,
},
["Summon Fetching Stick"] = {
135709,
},
["Grande Comenda da Operação: Muralha de Escudos"] = {
135710,
},
["Grande Comenda da Ofensiva de Dominância"] = {
135711,
},
["Grande Comenda dos Andarilhos das Lendas"] = {
135712,
},
["Grande Comenda da Ordem da Serpente das Nuvens"] = {
135713,
},
["Grande Comenda dos Lavradores"] = {
135714,
},
["Grande Comenda Shado-pan"] = {
135715,
},
["Grande Comenda dos Celestiais Majestosos"] = {
135716,
},
["Grande Comenda do Lótus Dourado"] = {
135717,
},
["Ride Vehicle - Lt Ethan Jacobson"] = {
135718,
},
["Grande Comenda dos Klaxxi"] = {
135719,
275036,
},
["Ride Vehicle - Sunny"] = {
135720,
},
["Battle Rations Boss Emote"] = {
135721,
},
["Prevention Aura - Battle Rations"] = {
135722,
},
["A King Among Men: Complete"] = {
135723,
},
["Brittle Roots Boss Emote"] = {
135724,
},
["Prevention Aura - Brittle Roots"] = {
135725,
},
["Cosmetic - Lightning State"] = {
135727,
},
["Jungle Hops Boss Emote"] = {
135729,
},
["Prevention Aura - Jungle Hops"] = {
135730,
},
["Forcecast Summon Conversation Stalker"] = {
135735,
},
["Krasari Iron Boss Emote"] = {
135736,
},
["Prevention Aura - Krasari Iron"] = {
135737,
},
["Labareda do Sha"] = {
135738,
135750,
135753,
135766,
135767,
},
["Investida do Mestre de Espadas"] = {
135739,
135749,
},
["Liquid Fire Boss Emote"] = {
135740,
},
["Prevention Aura - Liquid Fire"] = {
135741,
},
["Giro Despedaçador"] = {
135742,
135743,
},
["Meaty Haunch Boss Emote"] = {
135744,
},
["Prevention Aura - Meaty Haunch"] = {
135745,
},
["Misplaced Keg Boss Emote"] = {
135747,
},
["Prevention Aura - Misplaced Keg"] = {
135748,
},
["Snake Oil Boss Emote"] = {
135751,
},
["Prevention Aura - Snake Oil"] = {
135752,
},
["Sha Blaze Effect Radius"] = {
135754,
},
["Salvação do Protetor"] = {
135755,
135759,
135760,
135763,
},
["Spirit-Kissed Water Boss Emote"] = {
135756,
},
["Prevention Aura - Spirit-Kissed Water"] = {
135757,
},
["Summon Conversation Stalker 2"] = {
135758,
},
["Unexploded Cannonball Boss Emote"] = {
135761,
},
["Prevention Aura - Unexploded Cannonball"] = {
135762,
},
["Adorned Sceptre Boss Emote"] = {
135765,
},
["Soggy Journal Boss Emote"] = {
135768,
},
["Devastação do Sha"] = {
135769,
},
["Aura Tall - Yellow [BASE]"] = {
135770,
},
["Zona do Sha"] = {
135771,
},
["See Thrall"] = {
135772,
},
["Dúvida Devoradora"] = {
135773,
},
["Marca de Orestes"] = {
135774,
},
["Desespero Devorador"] = {
135775,
},
["Medo Devorador"] = {
135778,
},
["Tristeza Infinita"] = {
135779,
135784,
135811,
},
["Pesadelos Infinitos"] = {
135780,
135809,
},
["Bloodhilt Kill Credit"] = {
135785,
},
["Derrote o Cervejeiro de Metal"] = {
135786,
},
["Battleground Kill Credit - Mine"] = {
135787,
},
["Battleground Kill Credit - Kotmogu"] = {
135788,
},
["Anduin - Guardian Aura"] = {
135789,
},
["Generic Effects Spell 01"] = {
135790,
135800,
},
["Generic Effects Spell 02"] = {
135791,
135801,
},
["See Tong's Food in Tavern"] = {
135796,
},
["Tong Segurando Comida"] = {
135797,
},
["Feitiço da Estátua do Rei Macaco"] = {
135798,
},
["Alliance Epilogue Scene"] = {
135799,
},
["See Jewel Chest in Tavern"] = {
135804,
136145,
},
["Quest Completion Check"] = {
135812,
136398,
142214,
},
["Lion's Landing: Varian Scene - Summon Varian"] = {
135814,
},
["Launch Quest: The Sacred Mallet (tracking)"] = {
135819,
},
["Kill Credit: The Harmonic Ointment"] = {
135823,
},
["Defesa Construída"] = {
135824,
},
["Kill Credit: The Head"] = {
135825,
},
["Kill Credit: The Handle"] = {
135826,
},
["Rebuilding the Mallet - Clean-up"] = {
135827,
},
["Reconstruindo a Marreta"] = {
135828,
},
["Lion's Landing: Varian Scene - Summon Anduin"] = {
135829,
},
["Lion's Landing: Varian Scene - Summon Hilda"] = {
135830,
},
["Barragem de Morteiro da Bertha"] = {
135832,
135833,
135834,
135835,
135836,
135837,
135838,
},
["Desespero Absoluto"] = {
135839,
135841,
135842,
136067,
},
["Quest - VoEB 5.1 - Sha Pool Effect"] = {
135840,
},
["Inevitabilidade"] = {
135843,
253021,
278683,
279720,
305128,
321432,
407295,
407341,
407343,
407346,
407347,
407348,
411784,
},
["Ligar B.E.R.T.H.A."] = {
135845,
},
["Advice Prevention Aura"] = {
135846,
},
["Ondas Infinitas"] = {
135847,
135848,
},
["Luz do Dia"] = {
135850,
137401,
137403,
137432,
137493,
137494,
138801,
138803,
138804,
138822,
138823,
},
["Mau Presságio"] = {
135852,
135853,
},
["Pub Discovery Credit"] = {
135854,
},
["5.1 Finale Scene - Alliance"] = {
135858,
},
["Efeito do Frenesi de Lâminas"] = {
135863,
},
["Frenesi de Lâminas"] = {
135864,
},
["Varredura de Lâminas"] = {
135867,
248606,
},
["Sabotado"] = {
135873,
135875,
135876,
},
["Cheiro de Ventos Reconfortantes"] = {
135874,
},
["Incenso de Ventos Reconfortantes"] = {
135877,
},
["Cheiro de Tempestade Violenta"] = {
135879,
},
["Incenso de Tempestade Violenta"] = {
135880,
},
["Incenso dos Ventos Reconfortantes Aceso"] = {
135881,
},
["Incenso de Tempestade Violenta Aceso"] = {
135882,
},
["Ressalva Condescendente"] = {
135883,
},
["Armadilha de Teleporte da Sala Cabum de Bizmo Chamada"] = {
135884,
},
["Evocar Portal para Darnassus"] = {
135888,
},
["Penetra!"] = {
135891,
},
["O que tinha que ser feito"] = {
135894,
},
["What Had To Be Done - Scene, Clean-up"] = {
135895,
},
["Abandonar O Sino Divino"] = {
135896,
},
["Armadilha de Teleporte da Sala Cabum de Bizmo"] = {
135898,
},
["Cintilante"] = {
135903,
227422,
},
["Summon Fennie"] = {
135912,
},
["Domination Point: Garrosh Scene - Summon Garrosh"] = {
135915,
},
["Domination Point: Garrosh Scene - Summon Rak'gor"] = {
135916,
},
["Domination Point: Garrosh Scene - Summon Vol'jin"] = {
135917,
},
["Domination Point: Garrosh Scene - Summon Kor'kron Bodyguard"] = {
135919,
},
["One Last Grasp - Scene"] = {
135923,
},
["One Last Grasp - Scene Clean Up"] = {
135924,
},
["Palavra Sagrada: Punição"] = {
135925,
},
["Scenario Breadcrumb - Horde"] = {
135926,
},
["Scenario Breadcrumb - Alliance"] = {
135927,
},
["Poder Liberado"] = {
135931,
136038,
206477,
229511,
232697,
277340,
1226834,
1259196,
},
["Explosão de Emocional"] = {
135932,
},
["A King Among Men: Summon Alliance Flag"] = {
135933,
},
["The Might of the Warchief: Summon Horde Flag"] = {
135934,
},
["Petisco de Bicho da Ella"] = {
135935,
},
["Alliance Fire Warning Area Trigger"] = {
135942,
},
["Horde Fire Warning Area Trigger"] = {
135943,
},
["Odiadores odiarão Gatilho"] = {
135947,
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
["Ancoradouro do Leão: Vídeo"] = {
135953,
},
["Domination Point: Horde Landing Cinematic"] = {
135954,
135955,
},
["JLR Hotfix 000"] = {
135956,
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
["Ping Bouncers Reject"] = {
135963,
},
["Ping Bouncers Admission"] = {
135964,
},
["[DND] A.C.E. Kit"] = {
135965,
},
["[DND] A.C.E. Jets"] = {
135966,
},
["Rifle de Feixe"] = {
135967,
},
["Encantar Kromthar"] = {
135968,
},
["Encantar Nazgrim"] = {
135969,
},
["General Trigger 11 to Valve Bunny"] = {
135988,
},
["General Trigger 12 to Valve Bunny"] = {
135989,
},
["Intelecto Aumentado 550"] = {
136002,
},
["Agilidade Aumentada 550"] = {
136003,
},
["Força Aumentada 550"] = {
136004,
},
["Randomizador de Armadilhas"] = {
136005,
},
["Cosmetic - Putting Out Fires"] = {
136006,
},
["Cosmetic - Putting Out Fires Backpack"] = {
136007,
},
["Intro Scene"] = {
136027,
137570,
199357,
225150,
236522,
238486,
},
["Medidor Visual Nível 2"] = {
136034,
},
["Medidor Visual Nível 3"] = {
136035,
},
["Golpe Primordial"] = {
136037,
},
["Cancel Intro Scene"] = {
136039,
},
["Criar Fluido de Sapo"] = {
136040,
},
["Disfarce Sargerei: Cancelar"] = {
136041,
},
["Play Scene: Arcane Trail Path"] = {
136043,
},
["Piscina Mutagênica"] = {
136049,
},
["Sangue Malformado"] = {
136050,
},
["Coagular Sangue"] = {
136051,
273451,
278548,
278550,
278553,
278557,
311508,
},
["The Might of the Warchief: Garrosh Guardian Controller"] = {
136065,
},
["The Might of the Warchief: Complete"] = {
136066,
},
["Atingido por Míssil"] = {
136076,
},
["Tag Bell Credit"] = {
136077,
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
["Rasga-chaga"] = {
136081,
},
["Agulha e Linha"] = {
136083,
},
["Identificar Fraqueza"] = {
136084,
},
["Bloqueio de Vapor"] = {
136085,
},
["Graça do Arqueiro"] = {
136086,
},
["Aquece-coração"] = {
136087,
},
["Mira Certeira"] = {
136088,
174410,
175633,
204089,
204090,
256037,
256038,
256039,
256044,
321460,
},
["Visão Arcana"] = {
136089,
180443,
227080,
305022,
},
["Amuleto do Reparador"] = {
136090,
},
["Bravura Cavaleiresca"] = {
136091,
},
["Durabilidade Superior"] = {
136092,
},
["Escrutínio"] = {
136102,
136105,
350238,
350271,
350523,
},
["Invisibilidade da Fera do Nevoeiro Vermelho"] = {
136116,
},
["Invisibilidade da Fera do Nevoeiro Amarelo"] = {
136117,
},
["Invisibilidade da Fera do Nevoeiro Azul"] = {
136118,
},
["Florir Carmesim"] = {
136122,
},
["Estouro de Âmbar"] = {
136123,
313751,
},
["Estandarte da Aliança Visual"] = {
136126,
},
["Estandarte da Horda Visual"] = {
136127,
},
["Evocar Fera do Nevoeiro - Vermelha"] = {
136128,
},
["Evocar Fera do Nevoeiro - Amarela"] = {
136129,
},
["Evocar Fera do Nevoeiro - Azul"] = {
136130,
},
["Disparo Automático"] = {
136139,
136140,
},
["Meet the Scout: Varian Exit Spell"] = {
136142,
},
["Invite to Brawl'gar Arena [DNT]"] = {
136143,
236113,
},
["Invite to Bizmo's Brawlpub [DNT]"] = {
136144,
236112,
},
["Convite Encharcado de Sangue"] = {
136149,
},
["Ciclone Gélido"] = {
136153,
390006,
390111,
390118,
},
["Espeto Cáustico"] = {
136154,
},
["Incendiar Ciclone"] = {
136159,
},
["Grande Grifo"] = {
136163,
},
["Grande Mantícora"] = {
136164,
},
["Felicidade Cosmética"] = {
136169,
},
["Armadura de Âmbar"] = {
136174,
},
["Retaliação Âmbar"] = {
136175,
},
["Visão Aprimorada"] = {
136180,
378004,
440365,
},
["Visão Debilitada"] = {
136181,
},
["Sinapses Aprimoradas"] = {
136182,
},
["Sinapses Entorpecidas"] = {
136183,
},
["Ossos Fortes"] = {
136184,
},
["Mente Límpida"] = {
136186,
307873,
319507,
337707,
373445,
},
["Mente Anuviada"] = {
136187,
307784,
},
["Seta de Areia"] = {
136189,
136190,
138739,
138740,
141264,
258139,
261920,
418605,
418607,
},
["Trigger Creature Despawn Actions [NO NOT LOCALIZE]"] = {
136191,
},
["Raio Propagante"] = {
136193,
136198,
136199,
136224,
136226,
138434,
138435,
138473,
139106,
191976,
191978,
218531,
283097,
303127,
},
["Cancel Aura - Memory of Shadowmoon"] = {
136200,
},
["Cancel Aura - Memory of Blade's Edge"] = {
136201,
},
["Cancel Aura - Memory of Netherstorm"] = {
136202,
},
["Transmutar Primordius"] = {
136203,
137060,
},
["Sacos Ventrais"] = {
136210,
136211,
},
["Wrathion - OCL - Add Prismatic Socket Dummy"] = {
136212,
},
["Wrathion - OCL - Add Prismatic Socket Effect"] = {
136213,
},
["Pouso"] = {
136214,
350452,
375670,
400894,
},
["Bexiga de Gás"] = {
136215,
},
["Gás Cáustico"] = {
136216,
},
["Espinhos Acídicos"] = {
136218,
},
["Explosão Acídica"] = {
136219,
136220,
136856,
},
["Jade Guardian Reset Check"] = {
136223,
},
["Glândulas Patogênicas"] = {
136225,
},
["Agente Patogênico Volátil"] = {
136228,
136231,
},
["Whole Room Slice 1"] = {
136232,
},
["Whole Room Slice 2"] = {
136233,
},
["Whole Room Slice 3"] = {
136234,
},
["Whole Room Slice 4"] = {
136235,
},
["Whole Room Slice 5"] = {
136236,
},
["Whole Room Slice 6"] = {
136237,
},
["Whole Room Slice 7"] = {
136238,
},
["Whole Room Slice 8"] = {
136239,
},
["Whole Room Slice 9"] = {
136240,
},
["Whole Room Slice 10"] = {
136241,
},
["Whole Room Slice 11"] = {
136242,
138534,
},
["Whole Room Slice 12"] = {
136243,
138535,
},
["Whole Room Slice 13"] = {
136244,
138536,
},
["Incremento Metabólico"] = {
136245,
},
["Pústulas Irrompendo"] = {
136246,
},
["Erupção da Pústula"] = {
136247,
136248,
136249,
140499,
351094,
352095,
},
["Labirinto de Plataforma de Durumu"] = {
136251,
136315,
},
["Legendary Events Cleanup Spell [INTERNAL ONLY]"] = {
136262,
},
["+250 Pontos de Honra"] = {
136267,
},
["Olho-de-serpente Resplandescente"] = {
136269,
},
["Olho-de-serpente Luzidio"] = {
136270,
},
["Olho-de-serpente Obstinado"] = {
136272,
},
["Olho-de-serpente Tenso"] = {
136273,
},
["Olho-de-serpente do Assassino"] = {
136274,
},
["Olho-de-serpente Misterioso"] = {
136275,
},
["Chamado de Tórtus"] = {
136294,
},
["Aura Guardiã de Jaina"] = {
136299,
},
["Jinyu Trap Kill Credit for Achievement"] = {
136300,
},
["Dwarf Trap Kill Credit for Achievement"] = {
136301,
},
["Pandaren Trap Kill Credit for Achievement"] = {
136302,
},
["Gnome Trap Kill Credit for Achievement"] = {
136303,
},
["Night Elf Trap Kill Credit for Achievement"] = {
136304,
},
["Tocha da Força Apagada"] = {
136312,
},
["Reacender Tocha da Força"] = {
136313,
},
["Brawl Sound - Alliance, Pre-Fight (DNT)"] = {
136328,
},
["Brawl Sound - Horde, Fight (DNT)"] = {
136329,
},
["Arco de Nova"] = {
136338,
149180,
},
["Nuvem de Tempestade"] = {
136340,
136345,
139900,
139901,
},
["Escudo Estático"] = {
136341,
136342,
136343,
},
["Destrancar Portal"] = {
136344,
},
["Flaming Head Visuals"] = {
136354,
},
["Flaming Head Explode"] = {
136356,
136365,
},
["Flaming Head Periodic"] = {
136369,
},
["Scared Pterodactyl Aura"] = {
136371,
},
["Seta Propagante Propagada"] = {
136373,
},
["Reputação com Hozens da Floresta"] = {
136375,
},
["Toque da Lâmina Ritualística"] = {
136377,
},
["Bônus de Nalak"] = {
136381,
},
["Tesouro Nalak"] = {
136382,
},
["Evocar Cabeças Flamejantes"] = {
136387,
},
["Bouncing Bolt Trigger"] = {
136397,
},
["A segunda chance de Taradormi"] = {
136399,
},
["Gritacéu Encouraçado"] = {
136400,
},
["Manipulação Mogu"] = {
136401,
},
["Summon Flaming Heads SetFacing"] = {
136402,
},
["Taradormi - Go Back in Time Flag"] = {
136404,
},
["Taradormi - Back to the Future Flag"] = {
136406,
},
["Taradormi - Go Back in Time Teleport"] = {
136407,
},
["Taradormi - Back to the Future Teleport"] = {
136408,
},
["Reverse Cast Attack Me"] = {
136412,
},
["Alma de Gara'jal"] = {
136423,
},
["Polimorfia: Bode"] = {
136426,
136794,
},
["Kirin Tor Perimeter Ward Area Trigger Aura"] = {
136427,
},
["Kirin Tor Perimeter Ward Player Ping"] = {
136430,
},
["Olhos do Kirin Tor"] = {
136432,
},
["Carregar Proteção de Perímetro Kirin Tor"] = {
136436,
},
["Choque Potencializado"] = {
136438,
136607,
},
["Kirin Tor Perimeter Ward Despawn Ping"] = {
136440,
},
["Evocar Chifrebravo"] = {
136443,
},
["Investida Chifrebravo"] = {
136444,
136649,
},
["Salto Saurok"] = {
136448,
136453,
136454,
136455,
136456,
136457,
136458,
136459,
136460,
},
["Sangue Congelado"] = {
136449,
136450,
136451,
136452,
136520,
137664,
295795,
},
["Pele dos Sauroks"] = {
136461,
138496,
},
["Presença Persistente"] = {
136467,
},
["Rebento de Horridon"] = {
136471,
},
["Tiro Retaliatório"] = {
136473,
142699,
147362,
173892,
426240,
},
["Cutilada Incendiária"] = {
136475,
},
["Talho de Fusão"] = {
136478,
},
["Chamando a Fera"] = {
136483,
136776,
137428,
},
["Grimório Soprante"] = {
136484,
},
["Twisted Spirit Charge at Summoner"] = {
136485,
},
["Detonar Espírito"] = {
136486,
},
["Totem de Nova Elétrica"] = {
136487,
160854,
160864,
},
["Reverse Cast Twisted Spirit Summon"] = {
136488,
},
["Cavalgar Demossauro"] = {
136496,
136497,
136499,
136529,
260709,
290895,
},
["Arnês do Demossauro"] = {
136503,
},
["Atacante Horrendo"] = {
136505,
},
["Torção Espiritual"] = {
136506,
140433,
},
["Portal Negro"] = {
136508,
1266028,
},
["Liberdade!"] = {
136510,
170624,
264137,
},
["Maldição da Confusão"] = {
136512,
136513,
},
["Pular para a Borda do Ninho"] = {
136518,
},
["Forçar o Demônio Criador a Me Montar"] = {
136522,
149079,
152139,
154279,
155737,
164022,
164023,
167605,
167606,
288310,
430386,
1287920,
},
["Gatilho de Rede de Segurança"] = {
136524,
},
["Evocar Escravo Saurok"] = {
136527,
},
["Arma Conflagrada"] = {
136528,
136538,
},
["Poção"] = {
136533,
396981,
},
["Pisar na Barata de Ihgaluk"] = {
136535,
},
["Aura da Barata de Ihgaluk"] = {
136536,
},
["Atacar o Boneco!"] = {
136537,
},
["Carregando Ovo"] = {
136540,
298895,
},
["Inspirado pelo Tenente"] = {
136542,
},
["Evocar Esfera de Raios"] = {
136543,
},
["Visual da Explosão do Altar Destruído"] = {
136545,
},
["Visual do Amontoado de Carne Fétida"] = {
136547,
},
["Vinculação de Fetiche"] = {
136549,
},
["Efeito de Destruição do Altar Zandalari"] = {
136550,
},
["Vincular a Fetiche"] = {
136551,
},
["Evocar Vermes de Sangue"] = {
136552,
},
["Thunder King Raid - Durumu - Whole Room Maze - Whole Slice 1x"] = {
136553,
},
["Thunder King Raid - Durumu - Whole Room Maze - Whole Slice 2x"] = {
136554,
},
["Thunder King Raid - Durumu - Whole Room Maze - Whole Slice 3x"] = {
136555,
},
["Thunder King Raid - Durumu - Whole Room Maze - Whole Slice 4x"] = {
136556,
},
["Thunder King Raid - Durumu - Whole Room Maze - Whole Slice 5x"] = {
136557,
},
["Thunder King Raid - Durumu - Whole Room Maze - Whole Slice 6x"] = {
136558,
},
["Thunder King Raid - Durumu - Whole Room Maze - Whole Slice 7x"] = {
136559,
},
["Thunder King Raid - Durumu - Whole Room Maze - Whole Slice 8x"] = {
136560,
},
["Thunder King Raid - Durumu - Whole Room Maze - Whole Slice 9x"] = {
136561,
},
["Thunder King Raid - Durumu - Whole Room Maze - Whole Slice 10x"] = {
136562,
},
["Imundície"] = {
136563,
136565,
136571,
142661,
144064,
144066,
324190,
},
["Crédito 3 Altar Zandalari"] = {
136567,
},
["Emitir Imundície"] = {
136568,
136595,
},
["Seta Congelada"] = {
136572,
136573,
},
["Pináculo Espiritual"] = {
136578,
},
["Rompimento Anímico"] = {
136579,
152979,
},
["Feixe Anímico"] = {
136580,
136924,
192474,
231203,
232216,
232239,
232645,
245286,
250751,
259786,
},
["Choque Anímico"] = {
136581,
},
["Cartola de Negraluna"] = {
136583,
},
["Crédito de Abate: Demossauro x Escornante"] = {
136588,
},
["Chamar Ripi"] = {
136597,
},
["Imundície Trêmula de Elite"] = {
136598,
},
["Boné de Pesca de Negraluna"] = {
136600,
},
["Desfraldar a Bandeira"] = {
136601,
},
["Erguer"] = {
136602,
},
["Olhar Austero"] = {
136603,
136616,
136618,
136619,
},
["Dominar o Pterodáctilo"] = {
136605,
136631,
},
["Proteção Fendessol"] = {
136608,
},
["Ping do Jogador da Proteção do Perímetro Fendessol"] = {
136609,
},
["Ping de Despawn da Proteção do Perímetro Fendessol"] = {
136610,
},
["Carregar Proteção do Perímetro Fendessol"] = {
136611,
},
["Aura do Ativador da Proteção do Perímetro Fendessol"] = {
136612,
},
["Laçar Sáurio"] = {
136613,
},
["Despawnar Cadáveres"] = {
136624,
},
["Raiva Atormentada"] = {
136625,
183418,
1300590,
},
["Manto do Fendessol"] = {
136626,
136627,
136628,
136629,
136635,
137123,
},
["Escurecer"] = {
136630,
167161,
234405,
240188,
},
["Dar ao Participante Pterodáctilo o Crédito da Missão"] = {
136633,
},
["Loa da Ferocidade"] = {
136638,
},
["Loa da Constituição"] = {
136642,
},
["Ihgaluk Alfa"] = {
136643,
},
["Veneno Vivo"] = {
136645,
136646,
},
["Aura Cosmética da Efusão Venenosa"] = {
136647,
},
["Liberar Loa"] = {
136648,
},
["Canalizar para o Prisioneiro"] = {
136650,
},
["QA Test - Push Loot - Force Mailer"] = {
136651,
},
["Carregando Capacitor"] = {
136652,
},
["Investida Retalhadora"] = {
136653,
136654,
164641,
164643,
168186,
168187,
406315,
406317,
406318,
406358,
406362,
406365,
406370,
406372,
406373,
406999,
413076,
},
["Apreensão da Sentinela do Olho"] = {
136655,
},
["Apreendido"] = {
136657,
293892,
},
["Veículo de Montarias Anímicas"] = {
136660,
},
["Choque Anímico: Reverso"] = {
136661,
},
["Guia Espiritual"] = {
136671,
1289508,
},
["Aura da Área das Garras Espirituais"] = {
136672,
},
["Capacitor Drenado"] = {
136674,
},
["Garras Espirituais"] = {
136676,
},
["Pancar"] = {
136679,
},
["Agarrar na Parede"] = {
136684,
},
["Evocar Morcegos"] = {
136685,
136686,
},
["Lótus da Lua"] = {
136690,
136714,
136721,
137191,
137192,
452921,
},
["Correntes Eletrificadas"] = {
136695,
},
["Cancel Mogu Manipulation on Death"] = {
136703,
},
["Evocar Cascalho da Tumba"] = {
136705,
},
["Abominação Descontrolada"] = {
136709,
},
["Evocar Ancestrais Reanimados"] = {
136715,
},
["Rugido Horrendo"] = {
136716,
450492,
},
["Luz do Sol Fulgurante"] = {
136719,
},
["Esporos do Sono"] = {
136722,
1292223,
},
["Assustar Gritacéu"] = {
136726,
},
["Estouro Fantasma"] = {
136727,
136736,
},
["Lightning Elemental Cosmetic"] = {
136731,
140753,
},
["Cosmetic - Freeze Legs (no anim)"] = {
136732,
140658,
},
["Estouro de Fantasmas de Dinossauro"] = {
136733,
136734,
136745,
},
["Esmagar Oferenda Zandalari"] = {
136735,
},
["Runa da Tempestade"] = {
136737,
},
["Patada Dupla"] = {
136739,
136740,
136741,
136770,
138772,
138773,
138774,
143940,
162138,
162139,
162140,
251022,
251023,
307289,
307291,
307292,
},
["Grilhões de Raio - Braço Esquerdo"] = {
136746,
},
["Picadinho de Saurok"] = {
136747,
138398,
},
["Loa Potente"] = {
136749,
136931,
},
["Grilhões - Braço Direito"] = {
136750,
},
["Barragem Cósmica"] = {
136752,
136768,
137164,
137749,
1260286,
1260290,
1260301,
1260306,
1260741,
1263393,
1263614,
1263632,
},
["Garras Cortantes"] = {
136753,
259597,
265529,
278397,
465829,
},
["Morte do Deus-bruto"] = {
136755,
},
["Impacto de Investida de Escornante"] = {
136759,
},
["Guerreiro Cidadão"] = {
136760,
},
["Escornante Implacável"] = {
136762,
},
["Ídolo do Elo Espiritual"] = {
136764,
},
["Punção Tripla"] = {
136767,
138768,
260610,
1270248,
},
["Poção Zandalari"] = {
136772,
},
["Ferocidade do Jaguar"] = {
136775,
},
["Velocidade do Jaguar"] = {
136777,
},
["Espreita do Jaguar"] = {
136778,
},
["Ponto Fraco"] = {
136780,
136781,
238068,
341537,
},
["Estrela"] = {
136783,
352840,
},
["JZ TEST - Path Area Trigger"] = {
136785,
},
["Emancipação Arcana"] = {
136792,
136798,
136804,
},
["Recomposição de Dino"] = {
136797,
138770,
259417,
},
["Feitiço de Evocação do Tubarão dos Esgotos"] = {
136802,
},
["Alertar Fera de Batalha"] = {
136803,
136805,
},
["Investida da Fera de Batalha"] = {
136809,
},
["Enfeitiçar Gritacéu"] = {
136810,
},
["Evocar Basilisco"] = {
136811,
217612,
361074,
},
["Cheiro de Carne"] = {
136816,
136818,
384425,
},
["Grito Bestial"] = {
136817,
},
["Enxame de Saurídeos!"] = {
136820,
},
["Vontade Debilitada"] = {
136822,
},
["SPLASH!"] = {
136831,
},
["Veneno de Saurídeo"] = {
136832,
271876,
},
["Empurrando"] = {
136833,
259729,
279678,
302668,
302676,
372998,
373002,
429733,
429969,
443076,
},
["Spear Mouth Visual"] = {
136834,
},
["Saltar para o Ponto de Salto de Gronn"] = {
136835,
},
["Maligno"] = {
136840,
},
["Explosão de Gosma"] = {
136841,
193938,
},
["Chicote de Raio"] = {
136845,
136846,
136850,
137499,
201097,
201099,
201100,
201101,
201308,
212014,
212015,
},
["Quicksilver Area Trigger"] = {
136849,
},
["Evocar Adicional Saurok"] = {
136858,
},
["Fortificado"] = {
136864,
157252,
293709,
1271523,
},
["Blindagem Refletora"] = {
136865,
},
["Surra de Dois Gumes"] = {
136866,
137328,
137330,
139973,
139976,
},
["Escudo Potente"] = {
136868,
},
["Lightning Rod Summon Cosmetic"] = {
136873,
},
["Lightning Rod Transform"] = {
136874,
},
["Evocar Para-raios"] = {
136875,
},
["Espólios de Pandária"] = {
136882,
142482,
142560,
142941,
142943,
144838,
145121,
145125,
145997,
146584,
148761,
149038,
149039,
149040,
149041,
149044,
149045,
149050,
149051,
},
["Dano a você mesmo 50%"] = {
136890,
},
["Call Lightning (Cosmetic, 4.0 scale)"] = {
136891,
},
["Evocar Tumba de Gelo"] = {
136893,
136929,
},
["Lâminas Banhadas em Mercúrio"] = {
136897,
},
["Create Shockwave - Center"] = {
136900,
},
["Socar a Terra"] = {
136901,
},
["Ataque Frígido"] = {
136903,
136904,
136910,
136911,
},
["Ataque Giratório"] = {
136905,
136906,
},
["Create Shockwave - Left"] = {
136907,
},
["Create Shockwave - Right"] = {
136908,
},
["Encantamento de Gura"] = {
136909,
},
["Cria de Mercúrio"] = {
136912,
},
["Pegando um Rastejante Peçonhento"] = {
136915,
},
["Escolher alvo para Socar a Terra"] = {
136916,
},
["Create Shockwave - Leftmost"] = {
136920,
},
["Create Shockwave - Rightmost"] = {
136921,
},
["Explosão Incendiária"] = {
136925,
221308,
229083,
258714,
465028,
467571,
467572,
472178,
1309651,
},
["Frostbite Screen Effect"] = {
136926,
},
["Limpar Tumbas"] = {
136927,
},
["Troca de Alma"] = {
136930,
136947,
357516,
357521,
},
["Jogadores Próximos"] = {
136936,
},
["Sendo Comido"] = {
136946,
},
["HMC Dummy Effect Demon Creator 2"] = {
136949,
},
["Jogar o Rastejante"] = {
136950,
},
["Anel de Anima"] = {
136954,
136955,
136956,
136957,
136958,
136959,
136960,
136962,
138671,
138672,
138673,
138674,
138675,
138676,
138978,
},
["Arremesso do Chama-feras"] = {
136963,
},
["Machado Arremessado"] = {
136964,
},
["Explosão do Caldeirão Transbordante"] = {
136965,
},
["Caldeirão Explodindo"] = {
136966,
},
["Loot Pterodactyl Hatchling Ping"] = {
136968,
},
["Sifão de Ressonância"] = {
136970,
},
["Espírito Interior"] = {
136972,
},
["See Spirits Within (Mod Aura Vision 1)"] = {
136973,
},
["Desvanecimento do Sol"] = {
136975,
},
["Rugido de Liberdade"] = {
136976,
},
["Sangria"] = {
136978,
136979,
136981,
137689,
137690,
137691,
137692,
137696,
206473,
207690,
},
["Infusão sanguinária"] = {
136980,
},
["Lua"] = {
136982,
},
["Infundindo em Loa"] = {
136988,
},
["Cura Sombria"] = {
136993,
310842,
},
["Evocar Constructo Desativado"] = {
136994,
137688,
},
["Agente Mutagênico Mortal"] = {
136995,
},
["Evocar Constructo Enterrado"] = {
136996,
137672,
},
["Evocar Constructo Defeituoso"] = {
136997,
137701,
},
["Evocar Constructo Irritado"] = {
136998,
137695,
},
["Olho em Chamas Encontrado"] = {
137002,
},
["Desvanecimento da Lua"] = {
137003,
},
["Cavaleiro da Morte"] = {
137005,
462062,
},
["Cavaleiro da Morte Gélido"] = {
137006,
462063,
1256915,
},
["Cavaleiro da Morte Profano"] = {
137007,
462064,
1256918,
},
["Cavaleiro da Morte de Sangue"] = {
137008,
462061,
1256916,
},
["Druida"] = {
137009,
226997,
302329,
462069,
},
["Druida Guardião"] = {
137010,
462071,
1256993,
},
["Druida Feral"] = {
137011,
462070,
1256992,
},
["Druida de Restauração"] = {
137012,
462073,
1256995,
},
["Druida de Equilíbrio"] = {
137013,
462068,
1256996,
},
["Caçador"] = {
137014,
226996,
295682,
462080,
},
["Caçador do Domínio das Feras"] = {
137015,
},
["Caçador de Precisão"] = {
137016,
462081,
1256940,
},
["Caçador de Sobrevivência"] = {
137017,
462082,
1256941,
},
["Mago"] = {
137018,
154053,
154056,
226995,
462084,
},
["Mago de Fogo"] = {
137019,
169830,
462085,
1256911,
},
["Mago de Gelo"] = {
137020,
169831,
462086,
1256913,
1285457,
},
["Mago Arcano"] = {
137021,
169832,
462083,
1256909,
},
["Monge Mestre Cervejeiro"] = {
137023,
462087,
1256978,
1258153,
},
["Monge Tecelão da Névoa"] = {
137024,
428200,
462090,
1258138,
},
["Monge Andarilho do Vento"] = {
137025,
462091,
1222923,
1258122,
},
["Paladino"] = {
137026,
226994,
462092,
},
["Paladino de Retribuição"] = {
137027,
412314,
462096,
1258011,
},
["Paladino de Proteção"] = {
137028,
462095,
1256936,
1305063,
},
["Paladino Sagrado"] = {
137029,
428076,
462093,
1258016,
},
["Sacerdote"] = {
137030,
226993,
462097,
},
["Sacerdote Sagrado"] = {
137031,
462099,
1238052,
},
["Sacerdote de Disciplina"] = {
137032,
462098,
1256903,
},
["Sacerdote de Sombra"] = {
137033,
462101,
1256905,
},
["Ladino"] = {
137034,
226989,
462103,
472910,
},
["Ladino de Subterfúgio"] = {
137035,
316590,
462105,
1256946,
},
["Ladino Fora da Lei"] = {
137036,
462104,
1256947,
},
["Ladino de Assassinato"] = {
137037,
462102,
1256950,
},
["Xamã"] = {
137038,
226987,
462106,
},
["Xamã de Restauração"] = {
137039,
462110,
1256945,
},
["Xamã Elemental"] = {
137040,
462107,
1231772,
},
["Xamã de Aperfeiçoamento"] = {
137041,
462108,
1214207,
},
["Bruxo"] = {
137042,
157902,
157903,
226977,
462112,
462481,
},
["Bruxo de Suplício"] = {
137043,
462111,
1256906,
},
["Bruxo de Demonologia"] = {
137044,
462113,
1256907,
},
["Condutos Sobrecarregados"] = {
137045,
137073,
137146,
137150,
139872,
},
["Bruxo de Destruição"] = {
137046,
462114,
1256908,
},
["Guerreiro"] = {
137047,
226978,
299981,
452193,
458015,
458018,
462116,
},
["Guerreiro de Proteção"] = {
137048,
462119,
1258163,
},
["Guerreiro em Armas"] = {
137049,
299985,
462115,
1256919,
},
["Guerreiro de Fúria"] = {
137050,
462117,
1257520,
},
["Primordius Proximity Check"] = {
137051,
137052,
},
["Olho Cego Encontrado"] = {
137053,
},
["Olho Frio Encontrado"] = {
137054,
},
["Destruir Jarra de Almas"] = {
137063,
},
["Primordius Intro Cosmetic"] = {
137064,
},
["Jarra de Almas"] = {
137065,
},
["Imbuir em Vida"] = {
137068,
},
["Recuperar Lança"] = {
137070,
137072,
},
["Giro de Lança"] = {
137077,
137079,
},
["Arcane Orb - Visual"] = {
137078,
},
["Test Spell 2"] = {
137080,
193646,
256466,
},
["Calor Corporal"] = {
137084,
},
["Névoas"] = {
137086,
},
["Olho Pálido Encontrado"] = {
137089,
},
["Summon Fog Beast - White [DNT]"] = {
137090,
},
["Invisibilidade da Fera do Nevoeiro Branco"] = {
137092,
},
["Espírito Indócil"] = {
137093,
137094,
146317,
467006,
467224,
468414,
1215055,
},
["Perfurar o Véu"] = {
137095,
341274,
341275,
1245483,
},
["Revelado"] = {
137097,
192752,
216744,
332361,
359243,
386150,
413175,
},
["Mod Scale 10%"] = {
137098,
},
["Vincular Água"] = {
137099,
137100,
},
["Shipyard Progression Scenario - Night Skybox"] = {
137101,
},
["Luz Intensa"] = {
137103,
137104,
137152,
},
["IoTK - Mines/Forge - Itoka Encounter - Ball Lightning - Create Area Trigger (NLC)"] = {
137109,
},
["Mão do Túmulo"] = {
137110,
137111,
137112,
},
["Lightning Surge Periodic"] = {
137113,
},
["Captador de Raios"] = {
137114,
},
["Evocar Espírito Indócil"] = {
137116,
},
["Florescer Lótus da Lua"] = {
137118,
},
["Entrar em um Sarcófago Próximo"] = {
137119,
},
["Lançar Estrela"] = {
137120,
137139,
},
["Drenar Espírito"] = {
137125,
137128,
138872,
310163,
319310,
},
["Cosmetic Black Cloud"] = {
137126,
},
["Evocar Espírito Drenador"] = {
137127,
},
["Coluna de Trovão"] = {
137132,
},
["Cosmetic - Ghost Aura"] = {
137135,
137321,
137549,
137649,
151033,
},
["Evocar Trovoasa"] = {
137136,
140559,
},
["Estado Estelar"] = {
137138,
138039,
138140,
},
["Talho Espiritual"] = {
137140,
137560,
},
["Céu Estrelado"] = {
137141,
137193,
},
["Anel de Trovão"] = {
137142,
224862,
},
["Água Condutora"] = {
137145,
137168,
137276,
137277,
137340,
137676,
137694,
137978,
138470,
138568,
138647,
},
["Circuitos Sobrecarregados"] = {
137153,
137169,
137170,
137171,
137176,
140210,
},
["Fase 1 - Encontro"] = {
137156,
},
["Crédito da Fase 2"] = {
137157,
},
["Crédito da Fase 3"] = {
137158,
},
["Crédito de Cenário Completado"] = {
137159,
139547,
140173,
},
["Arremesso Trovejante"] = {
137161,
137167,
137173,
137175,
137180,
137370,
137371,
140567,
140580,
140594,
140595,
140597,
140605,
140606,
140612,
},
["Transformação Abençoada"] = {
137181,
137198,
137199,
},
["Generic - Despawn Persistent Area Auras (100 yards)"] = {
137182,
},
["Céu Ensolarado"] = {
137183,
},
["Evocar Olho Austero"] = {
137185,
},
["Cortina de Fogo"] = {
137188,
169131,
196406,
295419,
377014,
465910,
467249,
},
["Esconder Lótus da Lua"] = {
137195,
},
["Reaparecer Lótus da Lua"] = {
137196,
},
["Evocar Falcossangue Fendessol"] = {
137197,
},
["Espírito Loa Abençoado"] = {
137200,
137201,
137202,
137203,
137287,
},
["Blessed Time Out Visual"] = {
137204,
},
["Fogo e Enxofre"] = {
137209,
196408,
348519,
348528,
348532,
348539,
351808,
351810,
351811,
351824,
351833,
},
["Montar a Estátua"] = {
137217,
},
["Cavalgar Pterodáctilo Voador"] = {
137218,
},
["Sobrecarga Derretida"] = {
137221,
},
["Floor Teleport Dummy"] = {
137222,
137234,
},
["Evocar Orbe de Teleporte Pareada"] = {
137223,
},
["Lightning Ball Transform"] = {
137224,
},
["Carregando a Cabeça"] = {
137225,
},
["Summon Downward Transport Stalker"] = {
137235,
},
["Forma de Dino"] = {
137237,
138771,
},
["Dardo Sonífero"] = {
137238,
},
["Summon Upward Transport Stalker"] = {
137239,
},
["Casco Rachado"] = {
137240,
},
["Investida Contra a Parede"] = {
137241,
137242,
137243,
137244,
},
["Criar Perseguidor Zandalari"] = {
137245,
},
["Gatilho de Abstração"] = {
137248,
},
["Máscara Espiritual"] = {
137251,
138860,
245469,
248675,
},
["Sentinela"] = {
137254,
139808,
157609,
199130,
206817,
232176,
232185,
232398,
236348,
271783,
284720,
284721,
284727,
284728,
285846,
298200,
301410,
385438,
389539,
393504,
393505,
393506,
450369,
450387,
1253599,
1277684,
},
["Moganita Carregada"] = {
137257,
},
["Force Passengers Back to Thunderwing"] = {
137258,
},
["Largar Moganita Carregada"] = {
137259,
},
["Essência de Moganita"] = {
137262,
},
["Give Player Jump on Me Button"] = {
137264,
},
["Periodic Button Tech Applicator"] = {
137265,
},
["Salta Para o Navio"] = {
137266,
},
["A Voz do Rei Trovão"] = {
137270,
},
["Create Zandalari Pursuers Wave 2"] = {
137272,
},
["Create Zandalari Pursuers Wave 3"] = {
137273,
},
["Tesouros do Rei Trovão"] = {
137275,
},
["Sarcophagus Effect Dummy"] = {
137278,
},
["General Trigger 5 to Current Target"] = {
137279,
},
["Enterrado Vivo!"] = {
137280,
},
["Seletor de Feitiço"] = {
137281,
274318,
},
["Marca de Taoshi"] = {
137282,
},
["Bênção do Escornante"] = {
137291,
},
["Bênção da Hidra"] = {
137292,
},
["Bênção da Águia"] = {
137293,
},
["Dor de Cabeça"] = {
137294,
1251620,
1251622,
1251623,
},
["Trigger Guardian Tak'u Event"] = {
137295,
},
["Bônus Mestre"] = {
137296,
},
["Armar Bomba Tática de Mana"] = {
137297,
137487,
137489,
},
["See Tactical Mana Bomb Placement - Boat Locations"] = {
137298,
137515,
},
["Sacrifício Final"] = {
137299,
137345,
199450,
199452,
299890,
304729,
306800,
318234,
322352,
},
["Presente Abençoado"] = {
137303,
},
["Golem Event - Fire Beam"] = {
137304,
},
["Golem Event - Earth Beam"] = {
137305,
},
["Golem Event - Water Beam"] = {
137306,
},
["Golem Event - Wind Beam"] = {
137307,
},
["Cancelar Luz do Dia"] = {
137308,
},
["Infiltrando no Ancoradouro do Mar Revolto"] = {
137309,
140639,
140683,
},
["Criar Perseguidor Zandalari Chefe"] = {
137310,
},
["Ambush Override Aura"] = {
137312,
},
["Ping Boss For Dismount"] = {
137316,
},
["Escudo de Força Arcano Amarelo"] = {
137317,
},
["Tecelão da Névoa"] = {
137319,
198920,
223241,
226727,
},
["Cosmetic - Buried Aura"] = {
137322,
},
["Scale Passengers"] = {
137324,
137325,
},
["Saurok Despawn Trigger"] = {
137327,
},
["Barreira Espiritual"] = {
137329,
235113,
235620,
235732,
235734,
273040,
},
["Fera de Pesadelos"] = {
137332,
137341,
137375,
},
["Evocar Espírito Guerreiro Mogu"] = {
137333,
},
["Raiva de Kros"] = {
137334,
},
["Saurok Death Trigger"] = {
137335,
},
["Explosão de Bomba Tática de Mana"] = {
137337,
137486,
137488,
},
["Thunderstorm - Test"] = {
137343,
},
["Ira dos Loa"] = {
137344,
137347,
},
["Queimando Navios da Aliança"] = {
137346,
},
["Remover Aura de Tak'u"] = {
137348,
},
["Remover Bônus de Vento de Tak'u"] = {
137349,
},
["Espírito Loa Ensombrecido"] = {
137350,
137351,
137352,
137353,
137395,
137520,
},
["Remover Bônus de Fogo de Tak'u"] = {
137355,
},
["Remover Bônus de Terra de Tak'u"] = {
137356,
},
["Remover Bônus de Água de Tak'u"] = {
137357,
},
["Cosmetic - Turn Invisible"] = {
137358,
},
["Alma Marcada"] = {
137359,
352316,
450629,
},
["Pegar itens"] = {
137373,
},
["Detonação do Raio Concentrado"] = {
137374,
139211,
},
["Lightning Field Trigger"] = {
137377,
},
["Face Breath Point"] = {
137379,
},
["Estado do Tocaieiro"] = {
137380,
},
["Cosmetic - Soul Harvest"] = {
137383,
},
["Quebra-combo"] = {
137384,
262107,
},
["Evocar Espírito Guerreiro Mogu (Feixe)"] = {
137386,
},
["Gerar Tocaieiro"] = {
137387,
},
["Dom Ensombrecido"] = {
137390,
137407,
},
["Despertar Tocaieiros"] = {
137394,
},
["Tocaieiros Escurecidos"] = {
137396,
},
["Ira Espiritual"] = {
137397,
137400,
137402,
1308093,
1308125,
1308437,
1308479,
1308639,
},
["Shadowed Time Out Visual"] = {
137398,
},
["Lágrimas do Sol"] = {
137404,
137405,
138744,
138745,
138746,
},
["Expor Tocaieiros"] = {
137406,
140128,
},
["Leque de Chamas"] = {
137408,
137409,
},
["Resplendor Fulgurante"] = {
137410,
137411,
137474,
137475,
139412,
155277,
155382,
155484,
},
["Chamas da Paixão"] = {
137412,
137414,
137415,
137416,
137417,
},
["Cometa de Gelo"] = {
137418,
137419,
137420,
137495,
137722,
137723,
137739,
138795,
138797,
138798,
138799,
140855,
170032,
231413,
231414,
231419,
},
["Gelo Derretido"] = {
137421,
},
["Saraivada de Flechas"] = {
137424,
137509,
150598,
150599,
150604,
150606,
150610,
166039,
167249,
167250,
167251,
167266,
167290,
167293,
167294,
167354,
167368,
167369,
200343,
200344,
200345,
200643,
204492,
204500,
204501,
208068,
208069,
208071,
235838,
235839,
235840,
284052,
284053,
1308113,
1308116,
},
["Shadowy Suicide - Visual Only"] = {
137426,
},
["Guardião Tak'u: 0% de energia"] = {
137430,
},
["Guardian Tak'u - Regen Energy"] = {
137431,
},
["Controlar Horridon"] = {
137433,
137442,
137443,
137444,
},
["Encarar Suen"] = {
137436,
137724,
},
["Sombras Gélidas"] = {
137439,
137440,
137725,
},
["Explosivos Entregues"] = {
137441,
},
["Evocar Orbe do Controle"] = {
137445,
137447,
137448,
137449,
},
["Follow Slowing Aura"] = {
137450,
},
["Reverse Cast Follow Slowing Aura"] = {
137451,
},
["Explosão de Poeira da Reanimação do Golem"] = {
137453,
},
["Avançar para o Passo 3"] = {
137454,
},
["Rugido Agudo"] = {
137457,
138766,
260344,
393832,
458092,
1281531,
},
["Chamado Atroz"] = {
137458,
},
["Relâmpago"] = {
137462,
137516,
137561,
137569,
137588,
137597,
137647,
137740,
138012,
138720,
138826,
139130,
139511,
139712,
139713,
141004,
187090,
187091,
187093,
196114,
229662,
237552,
253867,
276278,
283187,
283209,
284078,
284087,
284097,
300420,
300596,
310057,
310066,
310851,
312051,
356702,
356704,
356744,
356745,
363758,
372139,
376078,
376082,
376087,
376356,
376385,
376681,
376736,
376737,
376739,
},
["Fogo da Serpente"] = {
137463,
137578,
},
["Ira do Escornante"] = {
137464,
137518,
},
["Ondas da Hidra"] = {
137465,
},
["Rajadas do Falcão"] = {
137466,
137537,
137539,
},
["See Tactical Mana Bomb Placement - Crate Locations"] = {
137467,
137513,
},
["See Tactical Mana Bomb Placement - Construct Locations"] = {
137468,
137514,
},
["Wall Explosion Scene Phase"] = {
137469,
},
["Event Dummy Controller"] = {
137470,
},
["Vibração do Passeio de Carrossel"] = {
137471,
},
["Acendendo Pavio"] = {
137472,
},
["Detonar Bomba"] = {
137473,
},
["Avivamento Trovejante"] = {
137476,
137477,
},
["Stand Variation 0 Loop"] = {
137478,
},
["Fissura de Raios"] = {
137479,
137480,
137484,
137485,
139464,
139467,
139468,
140031,
},
["Wall Explosion Scene"] = {
137490,
},
["Inferno Nuclear"] = {
137491,
137492,
137524,
},
["Hail of Arrows Targetting"] = {
137496,
},
["Gritar por Comida"] = {
137500,
},
["Construindo um Constructo"] = {
137503,
},
["Impacto da Franja"] = {
137505,
},
["Feixe de Fogo Espiritual"] = {
137508,
137511,
139895,
254971,
254979,
255007,
255008,
265455,
265456,
267305,
},
["Corrente Partida"] = {
137522,
},
["Queimando Navios da Horda"] = {
137523,
},
["Explosão da Parede"] = {
137525,
},
["Incubar"] = {
137526,
1292904,
},
["Condução de Raio Concentrado"] = {
137530,
},
["Força das Marés"] = {
137531,
137715,
137716,
137717,
137718,
138688,
138689,
140863,
220628,
220636,
220638,
246729,
277044,
277045,
},
["Evocar Centelha de Poder"] = {
137538,
},
["Início do Tornado"] = {
137540,
},
["Seta Carregada"] = {
137542,
162257,
162261,
162263,
220569,
220581,
220597,
259744,
266056,
288128,
288129,
303607,
368294,
},
["Seta Carregada Periódica"] = {
137543,
},
["Evocar Metal Carregado"] = {
137544,
},
["Lançar Metal Carregado"] = {
137545,
},
["Alvo de Lançar Metal Carregado"] = {
137547,
},
["Wall Exploded: Scenario Credit"] = {
137548,
},
["Desejo de Viver"] = {
137551,
},
["Bônus Oondasta"] = {
137554,
},
["Overwhelming Power Visual Effect"] = {
137557,
},
["Carregando os Cristais de Vidência"] = {
137564,
231646,
},
["Panda Vermelho"] = {
137568,
},
["Intro Scene Completion"] = {
137571,
},
["Interromper"] = {
137574,
183752,
183781,
195439,
218903,
287410,
324694,
433133,
},
["Nível de Conduto"] = {
137581,
137606,
137607,
137611,
139271,
139272,
139273,
},
["DEBUG - Evaluate Modifier Tree"] = {
137583,
},
["Reboque de Carga"] = {
137589,
},
["Tempus Repit"] = {
137590,
},
["Gatilho de Aceleração"] = {
137592,
},
["Gatilho de Fortitude"] = {
137594,
},
["Lightning Strike Charges Trigger"] = {
137595,
},
["Capacitância"] = {
137596,
266511,
306873,
1270724,
},
["Proteção do Rei Trovão"] = {
137598,
},
["Canalizar Forja do Trovão"] = {
137599,
},
["Combat Dummy Count Down"] = {
137600,
},
["Controller Aura"] = {
137601,
},
["Eletrocussão"] = {
137604,
155201,
161769,
268020,
355683,
},
["Água Eletrizada"] = {
137605,
137608,
137609,
137610,
141086,
141087,
141088,
141089,
141090,
141091,
141092,
141093,
},
["Terreno Traiçoeiro"] = {
137614,
137629,
},
["Legion Invasion POI 1"] = {
137615,
208133,
},
["Transformação Ritualista"] = {
137618,
137898,
137899,
137900,
137902,
137903,
137904,
137906,
137944,
137945,
137946,
137947,
137948,
137949,
137951,
137952,
137953,
137954,
137955,
137956,
137957,
137958,
137959,
137960,
},
["Desativando"] = {
137622,
163144,
163163,
163346,
185904,
201919,
203297,
206722,
235820,
240933,
243086,
251684,
285353,
298538,
298555,
298557,
314180,
332183,
362310,
374872,
407415,
440034,
1230535,
1249674,
},
["Trigger Guardian Tak'u Event - Instruction"] = {
137624,
},
["Lightning Empowerment Cast"] = {
137625,
},
["Trigger Guardian Tak'u Event - Instruction - Stop"] = {
137628,
},
["Trigger Guardian Tak'u Event - Reset Scout"] = {
137630,
},
["Lightning Empowerment Impact"] = {
137631,
},
["Sobrecarga!"] = {
137632,
140973,
140974,
277473,
277474,
460582,
474419,
474430,
474432,
1300222,
},
["Sewer Entrance/Exit Visual"] = {
137634,
},
["Viajar para a Cidadela TK"] = {
137635,
},
["Viajar para a Entrada dos Esgotos"] = {
137636,
},
["Tempestade, Terra e Fogo"] = {
137639,
138080,
138081,
138083,
138104,
138121,
138123,
138130,
178452,
178453,
196860,
229852,
229860,
229861,
229862,
231627,
411102,
},
["Alma Ensombrecida"] = {
137650,
},
["Devolver Lança"] = {
137651,
137712,
137713,
137714,
},
["Ira de Batalha"] = {
137653,
186480,
},
["Lança Engastada"] = {
137658,
},
["Farpas de Madeira"] = {
137665,
137667,
},
["Durumu Eye Spawn"] = {
137674,
139077,
},
["[Teste] Estouro de Velocidade"] = {
137681,
137682,
},
["Defesa Enfraquecida"] = {
137683,
},
["Launch Spear Targeting"] = {
137684,
},
["Controlador de Habilidade"] = {
137719,
},
["Trigger Lu'lin"] = {
137720,
},
["Trigger Suen"] = {
137721,
},
["Cancelar Submersão"] = {
137726,
},
["Kill Credit: Scout Captain Elsia"] = {
137728,
},
["Cuspe de Gelo"] = {
137733,
137734,
},
["Controlador de Luz do Dia"] = {
137738,
},
["Kill Credit: Scout Captain Daelin"] = {
137741,
},
["Cuspe Arcano"] = {
137742,
137743,
1241596,
},
["Magia Ardente"] = {
137746,
},
["Elixir da Lua de Jade"] = {
137755,
},
["Grevas de Aço Assombrado"] = {
137766,
},
["Barrete de Aço Assombrado"] = {
137767,
},
["Botinas de Aço Assombrado"] = {
137768,
},
["Grande Elmo de Aço Assombrado"] = {
137769,
},
["Coturnos de Aço Assombrado"] = {
137770,
},
["Cimeira de Aço Assombrado"] = {
137771,
},
["Manoplas em Escamas Artesanais do Gladiador Terrível"] = {
137772,
},
["Elmo em Escamas Artesanal do Gladiador Terrível"] = {
137773,
},
["Guarda-pernas em Escamas Artesanais do Gladiador Terrível"] = {
137774,
},
["Omoplatas em Escamas Artesanais do Gladiador Terrível"] = {
137775,
},
["Cinto da Crueldade Artesanal do Gladiador Terrível"] = {
137776,
137822,
},
["Cinto da Meditação Artesanal do Gladiador Terrível"] = {
137777,
137814,
},
["Grevas da Vivacidade Artesanais do Gladiador Terrível"] = {
137778,
},
["Grevas da Meditação Artesanais do Gladiador Terrível"] = {
137779,
},
["Braçadeiras da Perícia Artesanais do Gladiador Terrível"] = {
137780,
},
["Braçadeiras da Meditação Artesanais do Gladiador Terrível"] = {
137781,
},
["Couraça Ornamentada Artesanal do Gladiador Terrível"] = {
137782,
},
["Luvas Ornamentadas Artesanais do Gladiador Terrível"] = {
137783,
},
["Barrete Ornamentado Artesanal do Gladiador Terrível"] = {
137784,
},
["Coxotes Ornamentados Artesanais do Gladiador Terrível"] = {
137785,
},
["Espaldares Ornamentados Artesanais do Gladiador Terrível"] = {
137786,
},
["Cinturão da Precisão Artesanal do Gladiador Terrível"] = {
137787,
},
["Cinturão da Perícia Artesanal do Gladiador Terrível"] = {
137788,
},
["Coturnos da Crueldade Artesanais do Gladiador Terrível"] = {
137789,
},
["Coturnos da Vivacidade Artesanais do Gladiador Terrível"] = {
137790,
},
["Braçais da Proficiência Artesanais do Gladiador Terrível"] = {
137791,
},
["Braçais da Vivacidade Artesanais do Gladiador Terrível"] = {
137792,
},
["Peito d'Armas de Placa Artesanal do Gladiador Terrível"] = {
137793,
},
["Manoplas de Placa Artesanais do Gladiador Terrível"] = {
137794,
},
["Elmo de Placa Artesanal do Gladiador Terrível"] = {
137795,
},
["Guarda-pernas de Placa Artesanais do Gladiador Terrível"] = {
137796,
},
["Omoplatas de Placa Artesanais do Gladiador Terrível"] = {
137797,
},
["Luvas de Couro de Dragão Artesanais do Gladiador Terrível"] = {
137809,
},
["Elmo de Couro de Dragão Artesanal do Gladiador Terrível"] = {
137810,
},
["Guarda-pernas de Couro de Dragão Artesanais do Gladiador Terrível"] = {
137811,
},
["Vestes de Couro de Dragão Artesanais do Gladiador Terrível"] = {
137812,
},
["Espaldares de Couro de Dragão Artesanais do Gladiador Terrível"] = {
137813,
},
["Guarda-pés da Meditação Artesanais de Couro do Gladiador Terrível"] = {
137815,
},
["Braceletes da Meditação Artesanais do Gladiador Terrível"] = {
137816,
},
["Luvas de Couro de Kodo Artesanais do Gladiador Terrível"] = {
137817,
},
["Elmo de Couro de Kodo Artesanal do Gladiador Terrível"] = {
137818,
},
["Guarda-pernas de Couro de Kodo Artesanais do Gladiador Terrível"] = {
137819,
},
["Vestes de Couro de Kodo Artesanais do Gladiador Terrível"] = {
137820,
},
["Espaldares de Couro de Kodo Artesanais do Gladiador Terrível"] = {
137821,
},
["Guarda-pés da Diligência Artesanais de Couro do Gladiador Terrível"] = {
137823,
},
["Braceletes da Perícia Artesanais do Gladiador Terrível"] = {
137824,
},
["Luvas de Couro de Serpe Artesanais do Gladiador Terrível"] = {
137825,
},
["Elmo de Couro de Serpe Artesanal do Gladiador Terrível"] = {
137826,
},
["Guarda-pernas de Couro de Serpe Artesanais do Gladiador Terrível"] = {
137827,
},
["Vestes de Couro de Serpe Artesanais do Gladiador Terrível"] = {
137828,
},
["Espaldares de Couro de Serpe Artesanais do Gladiador Terrível"] = {
137829,
},
["Cintel da Crueldade Artesanal do Gladiador Terrível"] = {
137830,
},
["Botas da Vivacidade Artesanais do Gladiador Terrível"] = {
137831,
},
["Braceleiras da Precisão Artesanais do Gladiador Terrível"] = {
137832,
},
["Luvas de Pele de Ferro Artesanais do Gladiador Terrível"] = {
137833,
},
["Elmo de Pele de Ferro Artesanal do Gladiador Terrível"] = {
137834,
},
["Guarda-pernas de Pele de Ferro Artesanais do Gladiador Terrível"] = {
137835,
},
["Espaldares de Pele de Ferro Artesanais do Gladiador Terrível"] = {
137836,
},
["Túnica de Pele de Ferro Artesanal do Gladiador Temível"] = {
137837,
},
["Luvas de Pele de Cobre Artesanais do Gladiador Terrível"] = {
137838,
},
["Elmo de Pele de Cobre Artesanal do Gladiador Terrível"] = {
137839,
},
["Guarda-pernas de Pele de Cobre Artesanais do Gladiador Terrível"] = {
137840,
},
["Espaldares de Pele de Cobre Artesanais do Gladiador Terrível"] = {
137841,
},
["Túnica de Pele de Cobre Artesanal do Gladiador Terrível"] = {
137842,
},
["Cintel da Precisão Artesanal do Gladiador Terrível"] = {
137843,
},
["Botas da Crueldade Artesanais do Gladiador Terrível"] = {
137844,
},
["Braceleiras da Vivacidade Artesanais do Gladiador Terrível"] = {
137845,
},
["Túnica de Couro Artesanal do Gladiador Terrível"] = {
137846,
},
["Luvas de Couro do Artesanais Gladiador Terrível"] = {
137847,
},
["Elmo de Couro Artesanal do Gladiador Terrível"] = {
137848,
},
["Guarda-pernas de Couro Artesanais do Gladiador Terrível"] = {
137849,
},
["Espaldares de Couro Artesanais do Gladiador Terrível"] = {
137850,
},
["Elos da Crueldade Artesanais do Gladiador Terrível"] = {
137851,
},
["Elos da Precisão Artesanais do Gladiador Terrível"] = {
137852,
},
["Escarpes da Crueldade Artesanais do Gladiador Terrível"] = {
137853,
},
["Escarpes da Vivacidade Artesanais do Gladiador Terrível"] = {
137854,
},
["Munhequeiras da Vivacidade Artesanais do Gladiador Terrível"] = {
137855,
},
["Munhequeiras da Precisão Artesanais do Gladiador Terrível"] = {
137856,
},
["Armadura Encadeada Artesanal do Gladiador Terrível"] = {
137857,
},
["Manoplas Encadeadas Artesanais do Gladiador Terrível"] = {
137858,
},
["Elmo Encadeado Artesanal do Gladiador Terrível"] = {
137859,
},
["Perneiras Encadeadas Artesanais do Gladiador Terrível"] = {
137860,
},
["Espaldares Encadeados Artesanais do Gladiador Terrível"] = {
137861,
},
["Cinta da Meditação Artesanal do Gladiador Terrível"] = {
137862,
},
["Guarda-pés da Vivacidade Artesanais de Malha do Gladiador Terrível"] = {
137863,
},
["Guarda-pés da Diligência Artesanais de Malha do Gladiador Terrível"] = {
137864,
},
["Embraces da Perícia Artesanais do Gladiador Terrível"] = {
137865,
},
["Embraces da Meditação Artesanais do Gladiador Terrível"] = {
137866,
},
["Armadura de Cota Anilhada Artesanal do Gladiador Terrível"] = {
137867,
},
["Manoplas de Cota Anilhada Artesanais do Gladiador Terrível"] = {
137868,
},
["Elmo de Cota Anilhada Artesanal do Gladiador Terrível"] = {
137869,
},
["Perneiras de Cota Anilhada Artesanais do Gladiador Terrível"] = {
137870,
},
["Espaldares de Cota Anilhada Artesanais do Gladiador Terrível"] = {
137871,
},
["Armadura Articulada Artesanal do Gladiador Terrível"] = {
137872,
},
["Manoplas Articuladas Artesanais do Gladiador Terrível"] = {
137873,
},
["Elmo Articulado Artesanal do Gladiador Terrível"] = {
137874,
},
["Perneiras Articuladas Artesanais do Gladiador Terrível"] = {
137875,
},
["Espaldares Articulados Artesanais do Gladiador Terrível"] = {
137876,
},
["Cinta da Crueldade Artesanal do Gladiador Terrível"] = {
137877,
},
["Armadura de Malha Artesanal do Gladiador Terrível"] = {
137878,
},
["Manoplas de Malha Artesanais do Gladiador Terrível"] = {
137879,
},
["Elmo de Malha Artesanal do Gladiador Terrível"] = {
137880,
},
["Perneiras de Malha Artesanais do Gladiador Terrível"] = {
137881,
},
["Espaldares de Malha Artesanais do Gladiador Terrível"] = {
137882,
},
["Evocar Essência das Tempestades"] = {
137883,
},
["Evocar Elemental do Raio"] = {
137885,
145000,
391410,
},
["Blood Beam Cosmetic"] = {
137886,
},
["Concluir missão"] = {
137887,
},
["Jeremy's Test Missile"] = {
137888,
},
["Force Cast Threat"] = {
137890,
},
["Destino Tortuoso"] = {
137891,
137893,
137943,
137950,
137962,
137963,
137964,
137965,
137967,
137972,
137975,
137986,
},
["Difusão de Raios"] = {
137905,
},
["Capa da Crueldade Artesanal do Gladiador Terrível"] = {
137907,
},
["Capa da Perícia Artesanal do Gladiador Terrível"] = {
137908,
},
["Cordão da Crueldade Artesanal do Gladiador Terrível"] = {
137909,
},
["Cordão da Precisão Artesanal do Gladiador Terrível"] = {
137910,
},
["Cordão da Meditação Artesanal do Gladiador Terrível"] = {
137911,
},
["Botinas da Crueldade Artesanais do Gladiador Terrível"] = {
137912,
},
["Botinas da Vivacidade Artesanais do Gladiador Terrível"] = {
137913,
},
["Botinas da Meditação Artesanais do Gladiador Terrível"] = {
137914,
},
["Manilhas da Precisão Artesanais do Gladiador Terrível"] = {
137915,
},
["Manilhas da Perícia Artesanais do Gladiador Terrível"] = {
137916,
},
["Manilhas da Meditação Artesanais do Gladiador Terrível"] = {
137917,
},
["Clâmide da Crueldade Artesanal do Gladiador Terrível"] = {
137918,
},
["Clâmide da Perícia Artesanal do Gladiador Terrível"] = {
137919,
},
["Clâmide da Meditação Artesanal do Gladiador Terrível"] = {
137920,
},
["Protetores de Mão de Seda Artesanais do Gladiador Terrível"] = {
137921,
},
["Capucho de Seda Artesanal do Gladiador Terrível"] = {
137922,
},
["Calçotes de Seda Artesanais do Gladiador Terrível"] = {
137923,
},
["Veste de Seda Artesanal do Gladiador Terrível"] = {
137924,
},
["Sobreveste de Seda Artesanal do Gladiador Terrível"] = {
137925,
},
["Luvas de Lunatrama Artesanais do Gladiador Terrível"] = {
137926,
},
["Elmo de Lunatrama Artesanal do Gladiador Terrível"] = {
137927,
},
["Perneiras de Lunatrama Artesanais do Gladiador Terrível"] = {
137928,
},
["Veste de Lunatrama Artesanal do Gladiador Terrível"] = {
137929,
},
["Dragonas de Lunatrama Artesanais do Gladiador Terrível"] = {
137930,
},
["Luvas de Cetim Artesanais do Gladiador Terrível"] = {
137931,
},
["Capuz de Cetim Artesanal do Gladiador Terrível"] = {
137932,
},
["Perneiras de Cetim Artesanais do Gladiador Terrível"] = {
137933,
},
["Veste de Cetim Artesanal do Gladiador Terrível"] = {
137934,
},
["Dragonas de Cetim Artesanais do Gladiador Terrível"] = {
137935,
},
["Manto da Vivacidade Artesanal do Gladiador Terrível"] = {
137936,
},
["Manto da Perícia Artesanal do Gladiador Terrível"] = {
137937,
},
["Protetores de Mão de Tramavil Artesanais do Gladiador Terrível"] = {
137938,
},
["Capucho de Tramavil Artesanal do Gladiador Terrível"] = {
137939,
},
["Calçotes de Tramavil Artesanais do Gladiador Terrível"] = {
137940,
},
["Traje de Tramavil Artesanal do Gladiador Terrível"] = {
137941,
},
["Sobreveste de Tramavil Artesanal do Gladiador Terrível"] = {
137942,
},
["Cosmetic - Health Equalize"] = {
137970,
},
["Nevoeiro Ocultante"] = {
137973,
288812,
336556,
},
["Arenídeo Vivo"] = {
137977,
},
["Sangue Tóxico"] = {
137980,
169218,
169267,
170759,
177911,
210504,
210505,
395997,
},
["Sangue Etéreo"] = {
137981,
},
["Electrically Charged Creature Counter Hidden Spell"] = {
137982,
},
["Electrically Charged Hidden Periodic Trigger Buff"] = {
137983,
},
["Convocar Trovão"] = {
137984,
137997,
260068,
263540,
263544,
263563,
263600,
263603,
},
["Eletricidade Estática"] = {
137985,
212190,
258886,
258888,
381965,
},
["Ativar Raio Ritual"] = {
137992,
137993,
},
["Raio Ritual de Longo Alcance"] = {
137994,
},
["Raio Ritual de Curto Alcance"] = {
137995,
},
["Impacto Concentrado"] = {
137996,
138000,
181912,
181913,
181927,
188043,
204468,
204471,
204483,
209932,
237353,
330755,
},
["Armadilha de Bola de Fogo"] = {
138001,
},
["Fluidez"] = {
138002,
},
["Anular Mágica"] = {
138004,
176476,
1256009,
1256026,
1269637,
1277795,
1277796,
1294516,
1294519,
1294630,
1294631,
},
["Armadilha de Dissipação"] = {
138005,
},
["Águas Eletrizadas"] = {
138006,
},
["Potencialização de Raio"] = {
138016,
222041,
},
["Reiniciar Golem"] = {
138020,
},
["Teleporte: Ilha do Rei Trovão"] = {
138021,
138023,
},
["Efeito de Portal: Ilha do Rei Trovão"] = {
138022,
138024,
},
["Start Boss Fight"] = {
138031,
},
["Sobrecarregar Condutos"] = {
138032,
},
["Grade de Cristal de Defesa"] = {
138034,
},
["Enxame de Escaravelhos"] = {
138036,
138061,
313746,
366302,
366303,
},
["Aparição Horripilante"] = {
138040,
140480,
216881,
216882,
216884,
228555,
264407,
408817,
410294,
},
["Chuva de meteoros"] = {
138042,
138045,
138107,
139248,
},
["Espírito Vingativo"] = {
138043,
139003,
222271,
227747,
245383,
250501,
255482,
},
["Impacto do Trovão"] = {
138044,
},
["Broche de Escaravelho"] = {
138046,
},
["Máscara Tribal"] = {
138047,
},
["Mapa das Estrelas"] = {
138048,
220936,
},
["Patuá Espiritual"] = {
138049,
},
["Signo Trovejante"] = {
138050,
},
["Zandalari Rare Aura Multicaster"] = {
138051,
},
["Realizar Ritual"] = {
138054,
423935,
423936,
423937,
1289911,
1289912,
},
["Investigar"] = {
138055,
138074,
242005,
242370,
242852,
440479,
1268821,
1269199,
1298252,
},
["Sombreado Azul"] = {
138059,
},
["Sombreado Vermelho"] = {
138065,
},
["Missão do Cenário: Ataque a Zeb'tula"] = {
138068,
},
["Sombreado Amarelo"] = {
138069,
},
["Amplificador"] = {
138070,
},
["Sombreado Verde"] = {
138071,
},
["Sifonar Cristal"] = {
138072,
},
["Manto do Rei Trovão"] = {
138073,
138079,
},
["Crystal Siphon - Award Item"] = {
138075,
},
["Ladrilho Ativo"] = {
138076,
},
["Microssentinela Fendessol"] = {
138082,
},
["Morde-joelho Zandalari"] = {
138087,
},
["Cosmetic - Lightning Pillar Beam"] = {
138090,
},
["Cosmetic - Lightning Pillar Spark"] = {
138091,
138152,
138153,
},
["Contador de Runas"] = {
138093,
},
["Redutor do contador de runas"] = {
138094,
},
["Barragem de Lanças"] = {
138095,
138096,
138098,
154567,
154584,
},
["Balestra de Cerco"] = {
138100,
325477,
325529,
325558,
325574,
},
["Evocar Saurok"] = {
138101,
138115,
},
["Evocar Golem"] = {
138103,
288175,
},
["Disparo de Balista - Cena"] = {
138105,
139305,
139393,
139394,
},
["Cem Lanças"] = {
138108,
},
["Encantamento de Haqin"] = {
138110,
},
["Invocar Estátua"] = {
138112,
139039,
},
["Moonbeam State World"] = {
138114,
},
["Blood Orb Visual"] = {
138116,
},
["Barreira de Cerco"] = {
138117,
},
["Transfusão"] = {
138118,
138378,
138399,
138908,
138909,
255575,
255577,
255835,
255836,
256958,
260665,
260666,
260667,
260668,
274795,
274797,
274806,
288977,
1265574,
1265577,
1280386,
},
["Cosmetic - Blood Beam"] = {
138119,
},
["General Trigger 7 to Aethas"] = {
138124,
},
["Force General Trigger 7 to Aethas"] = {
138125,
},
["Item - Warrior T15 DPS 4P Bonus"] = {
138126,
},
["Abandon \"Life Blood\" Clean-Up"] = {
138128,
},
["Item - Warlock T15 DPS 2P Bonus"] = {
138129,
},
["Condução de Fissura de Raios"] = {
138133,
},
["Item - Bruxo T15 DPS 4P Bônus"] = {
138134,
},
["Item - Shaman T15 Enhancement 2P Bonus"] = {
138136,
},
["Céu Negro"] = {
138137,
149455,
149456,
150274,
150280,
151691,
153578,
160741,
160742,
160781,
160782,
160783,
160786,
160790,
160927,
160928,
161165,
},
["Pancada Brutal"] = {
138138,
176947,
176968,
176989,
176995,
177033,
258135,
258172,
275358,
309882,
315932,
424621,
},
["Item - Shaman T15 Enhancement 4P Bonus"] = {
138141,
},
["Bênção do Animus"] = {
138143,
138147,
},
["Item - Shaman T15 Elemental 4P Bonus"] = {
138144,
},
["Item - Shaman T15 Elemental 2P Bonus"] = {
138145,
},
["Item - Rogue T15 2P Bonus"] = {
138148,
},
["Evocar Fantasma Mogu"] = {
138149,
},
["Item - Rogue T15 4P Bonus"] = {
138150,
},
["Frenesi Elétrico"] = {
138154,
471285,
},
["Item - Priest T15 Shadow 2P Bonus"] = {
138156,
},
["Item - Priest T15 Shadow 4P Bonus"] = {
138158,
},
["Item - Paladin T15 Retribution 2P Bonus"] = {
138159,
},
["Decorações de Barco Zandalari"] = {
138160,
},
["Filho de Animus"] = {
138161,
},
["Item - Paladin T15 Retribution 4P Bonus"] = {
138164,
},
["Poça de Meleca"] = {
138171,
138173,
},
["Armadilha Trovejante"] = {
138172,
138178,
138179,
},
["Item - Monk T15 Windwalker 2P Bonus"] = {
138177,
},
["Constelação da Garça"] = {
138180,
},
["Escolher Deus Animal"] = {
138182,
},
["Spirit Channeling Cosmetic"] = {
138183,
},
["Não interagível"] = {
138185,
138942,
140561,
249823,
253280,
253281,
},
["Invocar Espírito da Garça"] = {
138186,
138189,
138207,
},
["Salte para Saltar para o Ninho"] = {
138188,
},
["Lightning Storm Visual"] = {
138192,
138193,
138194,
},
["Item - Cavaleiro da Morte T15 Sangue 2P Bônus"] = {
138195,
},
["Item - Death Knight T15 Blood 4P Bonus"] = {
138197,
},
["Estrela 1"] = {
138199,
138200,
},
["Dádiva de Lei Shen"] = {
138201,
},
["Estrela 2"] = {
138202,
138203,
},
["Estrela 7"] = {
138204,
138205,
},
["Raio de Poeira Estelar"] = {
138206,
},
["Bolsa do Sobrevivente"] = {
138208,
138213,
138215,
138243,
},
["Deixar Poço de Alimentação"] = {
138209,
},
["Item - Druid T15 Guardian 2P Bonus"] = {
138216,
},
["Regeneração Aprimorada"] = {
138217,
},
["Estrela 3"] = {
138218,
138219,
},
["Estrela 4"] = {
138220,
138221,
},
["Item - Druid T15 Guardian 4P Bonus"] = {
138222,
},
["Estrela 5"] = {
138223,
138224,
},
["Raiva Profunda"] = {
138225,
},
["Estrela 6"] = {
138226,
138227,
},
["Talho Cósmico"] = {
138229,
138232,
},
["Cancel Phase"] = {
138230,
254354,
},
["Item - Monk T15 Brewmaster 2P Bonus"] = {
138231,
},
["Cambaleando"] = {
138233,
},
["Pulso Elétrico"] = {
138235,
138239,
146759,
154335,
154345,
},
["Item - Monk T15 Brewmaster 4P Bonus"] = {
138236,
},
["Purificador"] = {
138237,
246745,
300963,
300990,
},
["Item - Paladin T15 Protection 2P Bonus"] = {
138238,
},
["Escudo da Glória"] = {
138242,
},
["Item - Paladin T15 Protection 4P Bonus"] = {
138244,
},
["Despawn Chi-Ji"] = {
138245,
},
["Lightning Charge - Award Item"] = {
138247,
},
["Despawn Niuzao"] = {
138251,
},
["Despawn Xuen"] = {
138252,
},
["Despawn Yu'lon"] = {
138253,
},
["Invocar Espírito do Boi"] = {
138254,
138256,
138259,
},
["Dummy Aura - Restrict Event"] = {
138255,
},
["Ativar Trono do Rei Trovão"] = {
138258,
},
["Constelação do Boi"] = {
138260,
},
["Constelação do Tigre"] = {
138261,
},
["Constelação da Serpente"] = {
138262,
},
["Invocar Espírito do Tigre"] = {
138263,
138264,
138265,
138657,
},
["Invocar Espírito da Serpente"] = {
138266,
138267,
},
["Invocar Serpente"] = {
138268,
},
["Onda Elétrica"] = {
138270,
293573,
293577,
293578,
293579,
},
["Caixa de Constructo Fendessol"] = {
138278,
},
["Item - Warrior T15 Protection 2P Bonus"] = {
138280,
},
["Item - Warrior T15 Protection 4P Bonus"] = {
138281,
},
["Cancelar Raios"] = {
138283,
},
["Item - Druid T15 Restoration 2P Bonus"] = {
138284,
},
["Porquinho-espinho Espectral"] = {
138285,
},
["Item - Druid T15 Restoration 4P Bonus"] = {
138286,
},
["Escornante Atrofiado"] = {
138287,
},
["Anima Instável"] = {
138288,
138294,
138295,
},
["Item - Monk T15 Mistweaver 4P Bonus"] = {
138289,
},
["Item - Monk T15 Mistweaver 2P Bonus"] = {
138290,
},
["Item - Paladin T15 Holy 2P Bonus"] = {
138291,
},
["Item - Paladin T15 Holy 4P Bonus"] = {
138292,
},
["Item - Priest T15 Healer 2P Bonus"] = {
138293,
},
["Explosão de Anima"] = {
138296,
140998,
},
["Vita Instável"] = {
138297,
138308,
138370,
138371,
306202,
306211,
306257,
306273,
306798,
316003,
316005,
},
["Fortitude do Boi"] = {
138298,
138300,
},
["Item - Priest T15 Healer 4P Bonus"] = {
138301,
},
["Aparição Dourada"] = {
138302,
},
["Item - Shaman T15 Restoration 2P Bonus"] = {
138303,
},
["Item - Shaman T15 Restoration 4P Bonus"] = {
138305,
},
["Vitalidade da Serpente"] = {
138306,
},
["Esfera de Energia"] = {
138310,
138311,
140674,
327565,
},
["Impulso da Garça"] = {
138314,
138318,
144470,
144495,
436852,
436855,
436865,
},
["Item - Monk T15 Windwalker 4P Bonus"] = {
138315,
},
["Item - Mage T15 2P Bonus"] = {
138316,
},
["Poço de Alimentação"] = {
138319,
},
["Materiais para Criação"] = {
138321,
},
["Anima Visual"] = {
138322,
},
["Evocar Essência de Anima"] = {
138323,
},
["Evocar Essência de Vita"] = {
138324,
},
["Absorver Anima"] = {
138325,
},
["Absorver Vita"] = {
138326,
},
["Atrair Anima"] = {
138327,
},
["Atrair Vita"] = {
138328,
306090,
},
["Anima Liberada"] = {
138329,
},
["Vita Liberada"] = {
138330,
306115,
},
["Imbuído em Anima"] = {
138331,
},
["Imbuído em Vita"] = {
138332,
},
["Golpe Assassino"] = {
138333,
},
["Anima Borbulhante"] = {
138335,
138336,
},
["Sinalizador Cauterizante"] = {
138337,
306877,
},
["Evocar Horror Sanguíneo"] = {
138338,
},
["Evocar Espreitador Estalante"] = {
138339,
},
["Estalar"] = {
138340,
192637,
199805,
199807,
199808,
199818,
355577,
355579,
355581,
428609,
428610,
428611,
428612,
1235052,
1235058,
},
["Salva Sanguínea"] = {
138341,
},
["Zandalari Reanimado"] = {
138342,
},
["Item - Death Knight T15 DPS 2P Bonus"] = {
138343,
},
["A profecia Zandalari"] = {
138344,
},
["Ribombar do Trovão"] = {
138345,
},
["Deuses e Monstros"] = {
138346,
},
["Item - Death Knight T15 DPS 4P Bonus"] = {
138347,
},
["Item - Druid T15 Balance 2P Bonus"] = {
138348,
},
["Ferida Estática"] = {
138349,
138389,
},
["Item - Druid T15 Balance 4P Bonus"] = {
138350,
},
["Graça da Natureza"] = {
138351,
218927,
219009,
219023,
344352,
393958,
393959,
450347,
},
["Item - Druid T15 Feral 2P Bonus"] = {
138352,
},
["Saurok Dead Aura"] = {
138353,
},
["Não Pular"] = {
138356,
},
["Item - Druid T15 Feral 4P Bonus"] = {
138357,
},
["Pular para Plataforma do Chefe"] = {
138359,
},
["Jump to Boss Platform Area Trigger"] = {
138360,
},
["Evocar Falcotrom"] = {
138363,
},
["Saurok Dead Aura Effect (2)"] = {
138364,
},
["Item - Hunter T15 2P Bonus"] = {
138365,
},
["Flecha de Raio"] = {
138366,
},
["Item - Hunter T15 4P Bonus"] = {
138367,
},
["Plantar Arma Mogu"] = {
138368,
},
["Alter Item Test"] = {
138369,
},
["Sensibilidade a Vita"] = {
138372,
},
["Item - Mage T15 4P Bonus"] = {
138376,
},
["Ataque Desarmado"] = {
138377,
1219715,
1248474,
},
["Panda Pelossol"] = {
138380,
},
["Panda Nevado"] = {
138381,
},
["Panda da Montanha"] = {
138382,
},
["Saurok Dead Aura Mark"] = {
138383,
},
["Capacidade de Anima: 4"] = {
138384,
},
["Capacidade de Anima: 8"] = {
138385,
},
["Capacidade de Anima: 36"] = {
138386,
},
["Capacidade de Anima: 100"] = {
138387,
},
["Cristal de Defesa"] = {
138388,
170920,
170923,
181073,
245842,
245844,
},
["Multiplicador de Ameaça de Tanque"] = {
138390,
},
["Macho Alfa"] = {
138391,
},
["Asas Vermelhas de Mantídeo"] = {
138392,
},
["Asas Azuis de Mantídeo"] = {
138393,
},
["Vertex Color Gray (100%)"] = {
138394,
},
["Máscara Ancestral"] = {
138395,
},
["Ferido Criticamente"] = {
138400,
138409,
},
["Durumu Platform Maze -aktest"] = {
138402,
},
["Whole Room Slice Whole Slice -aktest"] = {
138403,
},
["Force Player to Jump to Boss Platform"] = {
138406,
},
["Summon Taoshi Aura"] = {
138407,
},
["Stealth Spawn Spell"] = {
138416,
},
["Insígnia Shado-Pan Roubada"] = {
138417,
},
["Insígnia Klaxxi Roubada"] = {
138418,
},
["Insígnia Celestial Roubada"] = {
138419,
},
["Insígnia do Lótus Dourado Roubada"] = {
138420,
},
["Confiança de Kros"] = {
138422,
},
["Escornante Primordial de Cobalto"] = {
138423,
},
["Escornante Primordial de Âmbar"] = {
138424,
},
["Escornante Primordial de Ardósia"] = {
138425,
},
["Escornante Primordial de Jade"] = {
138426,
},
["Frenesi de Berserker"] = {
138427,
138540,
},
["Whole Room Slice Whole Slice -aktest B"] = {
138428,
},
["Whole Room Slice Whole Slice -aktest C"] = {
138429,
},
["Sabedoria Ancestral Zandalari"] = {
138430,
},
["Alliance Exalted Event - Lightning Beam"] = {
138431,
},
["Canalização de Chamas"] = {
138432,
},
["Batida de Bruto"] = {
138433,
},
["Usando Aljava"] = {
138441,
},
["Hotfix 138442"] = {
138442,
},
["Sopro Florescente"] = {
138443,
146446,
},
["Chuva de Paulada"] = {
138444,
138445,
},
["Plantíneo Carregando Carne"] = {
138446,
},
["Energias Remanescentes"] = {
138450,
309755,
},
["Elo de Aceleração"] = {
138451,
138452,
138453,
},
["Repulsivo"] = {
138454,
138471,
},
["Gangorra"] = {
138455,
139997,
142096,
144323,
144390,
144399,
},
["Forge Fire Summon Controller"] = {
138456,
},
["Forge Fire Wave Summon"] = {
138457,
},
["Forge Fire Wave Summon (N)"] = {
138458,
},
["Forge Fire Wave Summon (E)"] = {
138459,
},
["Forge Fire Wave Summon (S)"] = {
138460,
},
["Forge Fire Wave Summon (W)"] = {
138461,
},
["Forge Fire Wave Visual"] = {
138462,
},
["Forge Fire Wave Periodic"] = {
138463,
},
["Onda de Fogo de Forja"] = {
138465,
},
["Forge Fire Wave Stalker Periodic"] = {
138466,
},
["Fogo de Forja"] = {
138468,
138469,
210347,
325694,
325702,
325719,
},
["Vontade Forte"] = {
138472,
},
["Periodic Stealth Trigger"] = {
138474,
},
["Espinho Eriçado"] = {
138478,
},
["Rajada de Dentes"] = {
138479,
138481,
},
["Despertar Carmesim"] = {
138480,
138485,
138541,
},
["Despertar Carmesim (Lento)"] = {
138482,
},
["Alma Negra"] = {
138483,
206227,
},
["Despertar Carmesim (Médio)"] = {
138484,
},
["Encantamento de Deng"] = {
138487,
},
["Canalização de Areia"] = {
138488,
},
["Peste Devoradora"] = {
138490,
369128,
},
["Impactossauro"] = {
138492,
},
["Palavra de Poder: Dinossauro"] = {
138493,
165169,
},
["Chão Arenoso"] = {
138495,
},
["Fenda Elétrica"] = {
138507,
138508,
138512,
},
["Internal Maze Test Slice 11 [DNT]"] = {
138520,
},
["Sopro da Tempestade"] = {
138539,
138573,
138583,
139605,
139613,
},
["Rare Chest Tracking Quest"] = {
138542,
},
["Rare Boss Tracking Quest"] = {
138543,
},
["Despertar Carmesim (Rápido)"] = {
138544,
},
["Rare Drop Tracking Quest"] = {
138545,
},
["Detecção de Salto"] = {
138546,
138552,
138567,
},
["Começar P3"] = {
138547,
177489,
},
["Bola e Corrente Visual"] = {
138551,
},
["Estilhaços de Alma"] = {
138556,
245402,
246985,
295443,
310681,
},
["Brasas Ardentes"] = {
138557,
142298,
142692,
250128,
250691,
387028,
387036,
397376,
1243630,
1243631,
1243632,
1243633,
1243634,
},
["Maldição da Ruína Final"] = {
138558,
},
["Agonia Excruciante"] = {
138560,
340588,
340589,
},
["Aura da Onipotência"] = {
138563,
},
["Batida Explosiva"] = {
138569,
},
["Evocar Bola e Corrente"] = {
138570,
},
["Splash Aura High"] = {
138581,
},
["Splash Aura Low"] = {
138582,
},
["Semente da Destruição Terrível"] = {
138587,
138588,
},
["Botas de Couro de Quílen"] = {
138589,
},
["Elmo de Couro de Quílen"] = {
138590,
},
["Escarpes do Andarilho do Medo"] = {
138591,
},
["Elmo do Andarilho do Medo"] = {
138592,
},
["Guarda-pés do Guardião dos Espíritos"] = {
138593,
},
["Elmo do Guardião dos Espíritos"] = {
138594,
},
["Escarpes da Serpente das Nuvens"] = {
138595,
},
["Elmo da Serpente das Nuvens"] = {
138596,
},
["Botinas das Flores Cadentes"] = {
138597,
},
["Capucho das Flores Cadentes"] = {
138598,
},
["Sandálias das Flores Cadentes"] = {
138599,
},
["Capuz das Flores Cadentes"] = {
138600,
},
["Sabedoria Fendessol"] = {
138606,
},
["Troca de Matéria"] = {
138609,
138613,
138615,
138618,
},
["Núcleo de Fogo"] = {
138610,
},
["Diabrete Travesso"] = {
138621,
},
["Teleporte para Piparote"] = {
138623,
237605,
},
["Rugido Celestial"] = {
138624,
},
["Teleporte para Arena de Brig'ga Fea"] = {
138625,
},
["Rare Boss War Effort Progress"] = {
138626,
138635,
},
["Capturar"] = {
138627,
298558,
312508,
334675,
343564,
},
["Irritação"] = {
138629,
240584,
387262,
399777,
},
["Defesa Astral"] = {
138630,
},
["Campeão Fendessol"] = {
138631,
},
["Chute Mortal"] = {
138632,
},
["Rare Boss War Effort Forcecast"] = {
138633,
},
["Raptor Primevo Branco-osso"] = {
138640,
},
["Raptor Primevo Vermelho"] = {
138641,
},
["Raptor Primevo Preto"] = {
138642,
},
["Raptor Primevo Verde"] = {
138643,
},
["Sifonar Anima"] = {
138644,
},
["Diligência Abençoada de Xuen"] = {
138645,
138855,
},
["Lingote de Aço Relâmpago"] = {
138646,
},
["Ressuscitar Nalak"] = {
138648,
},
["Launch Riding Quest"] = {
138654,
},
["Evocar Espírito do Tigre"] = {
138656,
},
["Toque do Animus"] = {
138659,
},
["Impacto de Investida"] = {
138661,
138847,
},
["Taoshi Salta Para o Navio"] = {
138663,
},
["Rare Boss Kill Tracker Aura"] = {
138665,
},
["Rare Chest Opened Tracker Aura"] = {
138666,
},
["Círculo Divino de Renovação"] = {
138667,
},
["Baluarte Gélido"] = {
138668,
},
["Renovação Divina"] = {
138669,
},
["Rare Ritual Stone Flagquest, OnLoot"] = {
138670,
},
["Fendimento Sombrio"] = {
138677,
},
["Congelamento Glacial"] = {
138678,
138687,
142321,
142322,
},
["Despawn Ice Comet"] = {
138679,
},
["Colocar Âmago das Almas Potencializado"] = {
138680,
},
["Evocar Diabretes Selvagens"] = {
138685,
138748,
},
["Disfarce de Escornante"] = {
138686,
},
["Totem de Congelamento Glacial"] = {
138690,
142320,
},
["Fonte de Anima"] = {
138691,
138694,
138697,
138707,
},
["Fixação do Pequeno Sha"] = {
138692,
},
["Impacto de Terra"] = {
138696,
148105,
177158,
270459,
},
["Superluminal"] = {
138699,
},
["Evocar Gara'jal"] = {
138705,
},
["Channelcast"] = {
138709,
},
["Soco Giratório"] = {
138717,
},
["Perseguição Elétrica"] = {
138721,
},
["Summon Sentry Laser Bunny"] = {
138722,
139807,
157611,
232175,
298202,
},
["Evocar Constelação"] = {
138723,
},
["Sangue Vital"] = {
138724,
274418,
274419,
274420,
295078,
295117,
295132,
295137,
295165,
295166,
298627,
299333,
305694,
386646,
386647,
1264296,
1264304,
},
["Point of Light Visual"] = {
138725,
},
["Shadowy Minion Controller Spawn"] = {
138726,
},
["Mudança de Tática"] = {
138728,
},
["FORÇA TOTAL"] = {
138729,
138734,
138738,
138749,
339315,
339317,
339318,
339319,
},
["Evocar Lacaios Sombrios"] = {
138730,
},
["Ionização"] = {
138732,
138733,
1219039,
},
["Lâminas"] = {
138737,
},
["Areia Sufocantes"] = {
138742,
},
["Condução de Ionização"] = {
138743,
},
["Evocar Caçadores Vis"] = {
138751,
138752,
237855,
},
["Evocar Senhor da Perdição"] = {
138754,
138755,
181281,
},
["Lâminas de Renataki"] = {
138756,
},
["Item - Proc Stacking Agility"] = {
138757,
},
["Item - Proc Stacking Strength"] = {
138758,
},
["Penas da Fúria"] = {
138759,
},
["Potente"] = {
138760,
1249169,
},
["Choque Disruptor"] = {
138763,
139867,
139869,
339311,
},
["Fingir de Morto Permanente - Personalizado"] = {
138767,
192921,
},
["Investida Tricorne"] = {
138769,
138777,
255002,
255005,
260611,
260612,
},
["Energizar Golem"] = {
138780,
286256,
},
["Raio de Vuxulai"] = {
138786,
},
["Evocar Lorde Abissal"] = {
138787,
138789,
434400,
},
["Item - Proc Stacking Intellect"] = {
138790,
},
["Machado do Mestre Forjador"] = {
138791,
},
["Generic Test Spell (DLA)"] = {
138800,
},
["Ponto de Luz"] = {
138802,
},
["Anvil Click Dummy"] = {
138805,
},
["Brilliant Light Visual"] = {
138807,
},
["Evocar Anjo Vingativo"] = {
138808,
138810,
},
["Despawn Sentry Laser Bunny"] = {
138809,
139811,
157612,
298244,
},
["Sentry Beam"] = {
138812,
139810,
157549,
157618,
},
["Sopro de Chama Vil"] = {
138813,
138814,
202598,
1216512,
1216514,
},
["Teleporte: Guarnição Shado-Pan"] = {
138815,
},
["Chamacéu"] = {
138817,
},
["Escornante Pigmeu"] = {
138825,
},
["Impacto Celeste"] = {
138828,
224689,
224694,
237352,
},
["Sifão Demoníaco"] = {
138829,
},
["Proteção Celeste do Kirin Tor"] = {
138830,
237350,
},
["Esmagamento Elétrico"] = {
138831,
138832,
204991,
},
["Bruma Grudenta"] = {
138833,
},
["Surto do Trovão"] = {
138834,
},
["Item - Proc Mana Per Time"] = {
138849,
},
["Feed Pool Spawn Spell"] = {
138854,
139284,
},
["Descoberto!"] = {
138857,
138954,
139809,
168455,
201935,
213044,
225488,
241829,
264786,
264798,
271247,
273372,
1258376,
},
["Matar Dohaman"] = {
138859,
},
["Sangue de Poder"] = {
138864,
},
["Item - Proc Mastery On Dodge"] = {
138865,
},
["Elixir Sangue do Capeta"] = {
138866,
},
["Strike Anvil Cosmetic"] = {
138875,
},
["Gume Planar, Renascido"] = {
138876,
},
["Lua Crescente, Renascida"] = {
138877,
},
["Gume Planar Negro, Renascido"] = {
138878,
},
["Fendelua, Renascido"] = {
138879,
},
["Gume Perverso dos Planos, Renascido"] = {
138880,
},
["Sangreluna, Renascido"] = {
138881,
},
["Martelo de Punhodraco, Renascido"] = {
138882,
},
["Trovão, Renascido"] = {
138883,
},
["Trovão Profundo, Renascido"] = {
138884,
},
["Presa do Dragão, Renascida"] = {
138885,
},
["Golpe de Dragão, Renascido"] = {
138886,
},
["Arauto da Tormenta, Renascido"] = {
138887,
},
["Flamiguarda, Renascida"] = {
138888,
},
["Lâmina do Coração de Leão, Renascida"] = {
138889,
},
["Brasaguarda, Renascida"] = {
138890,
},
["Campeão Coração de Leão, Renascido"] = {
138891,
},
["Ardenfúria, Renascida"] = {
138892,
},
["Carrasco Coração de Leão, Renascido"] = {
138893,
},
["Item - Proc Haste"] = {
138894,
177090,
177104,
},
["Sopro de Muitas Mentes"] = {
138898,
},
["Sabedoria do Pacto de Prata"] = {
138899,
},
["Baluarte Divino"] = {
138901,
138902,
160638,
160644,
394101,
},
["Feed Jumps Down to Hatchling"] = {
138904,
},
["Jump to Target Above Hatchling, Drop"] = {
138907,
},
["Cria de G'nathus"] = {
138913,
},
["Beam to Jump Target (Non-Hatchling)"] = {
138914,
},
["Beam to Jump Target (Hatchling)"] = {
138915,
},
["Passo Camuflado"] = {
138916,
},
["Thunder Pterodactyl State"] = {
138917,
},
["Feed Appearance Spell (Alternate Color)"] = {
138918,
},
["Item - Proc Absorb"] = {
138924,
},
["Proteção Zandalari"] = {
138925,
},
["Essência Flamejante"] = {
138927,
160211,
},
["Spec Test"] = {
138928,
},
["Sucesso!"] = {
138930,
},
["Falha!"] = {
138933,
287005,
},
["Batida de Estrela"] = {
138935,
},
["Evocar Cajado de Antônidas"] = {
138936,
},
["Loucura Juju"] = {
138938,
},
["Item - Attacks Proc Agility and Voodoo Gnomes"] = {
138939,
},
["Evocar Constelações"] = {
138940,
},
["Alliance Exalted Event - Lightning Beam - 02"] = {
138943,
},
["Summon Taoshi Maintain Aura"] = {
138945,
},
["Summon Taoshi Area Trigger Aura"] = {
138946,
},
["Absorver Mal"] = {
138950,
},
["Flutuar"] = {
138951,
297892,
429472,
429473,
1230623,
},
["Jogador Atacado"] = {
138952,
},
["Provocar Alvo"] = {
138953,
},
["AI Reaction Aura"] = {
138955,
},
["Item - Proc Charges For Strength Transform"] = {
138957,
},
["Centelha de Zandalar"] = {
138958,
},
["Guerreiro Zandalari"] = {
138960,
},
["Criar Item Filhote de Pterrorasa Trovejante Selvagem"] = {
138961,
},
["Mira Perfeita"] = {
138963,
},
["Item - Spell Damage Proc 100% Critical Strike"] = {
138964,
},
["Bênção de Zuldazar"] = {
138967,
},
["Item - Proc Charges For Use Absorb"] = {
138968,
},
["Item - Proc Heal Below 35%"] = {
138972,
},
["O Vento Recuperador"] = {
138973,
},
["Meter Visual Level 2 (45s)"] = {
138974,
},
["Meter Visual Level 3 (45s)"] = {
138975,
},
["Rajada Iminente"] = {
138976,
},
["Barreira de Almas"] = {
138979,
187603,
263648,
333856,
333857,
333878,
333879,
336350,
1265924,
},
["Missão do Cenário: A Queda de Shan Bu"] = {
138980,
139371,
},
["Eletricamente Carregado - Estado"] = {
138981,
},
["Martelo do Mestre Forjador"] = {
138982,
},
["Cajado do Mestre Forjador"] = {
138983,
},
["Securing A Future - Abandon - Clean-Up"] = {
138984,
},
["Ciclone Giratório"] = {
138985,
138986,
198371,
198409,
},
["Crane Rush Temp"] = {
138987,
},
["Lightning - State"] = {
138988,
},
["Detonação Violenta do Raio Concentrado"] = {
138990,
},
["Forjado em Trovão"] = {
138991,
138992,
},
["Copiar Feixe"] = {
139001,
},
["No Quadrante Norte"] = {
139006,
},
["No Quadrante Leste"] = {
139007,
},
["No Quadrante Sul"] = {
139008,
},
["No Quadrante Oeste"] = {
139009,
},
["Agachar"] = {
139014,
},
["Bênção do Trovão"] = {
139015,
},
["Bordão Ribombante de Antônidas"] = {
139030,
},
["Violetas e Mirtilos"] = {
139031,
139033,
},
["Convocar Essência"] = {
139040,
},
["Plano Astral"] = {
139041,
139050,
},
["Evocar Plano Astral"] = {
139043,
},
["Frente"] = {
139044,
334368,
334374,
371200,
},
["PvE Choice Tracking Quest"] = {
139045,
139047,
},
["PvP Choice Tracking Quest"] = {
139046,
139048,
},
["Launch PvE/PvP Choice"] = {
139049,
139861,
140461,
140462,
140463,
140464,
140465,
140466,
},
["Conquista Falha"] = {
139052,
},
["Voltar-se para Jogador"] = {
139053,
139359,
140749,
279804,
},
["Falha: Cinzas Flamejantes"] = {
139054,
},
["Falha: Sangue Congelado"] = {
139055,
},
["Falha: Nuvem Tempestuosa"] = {
139056,
},
["Falha: Totalmente Congelado"] = {
139057,
},
["Falha: Ventos Velozes"] = {
139058,
},
["Devorar Escravidão"] = {
139060,
},
["Conferido: Nuvem Tempestuosa"] = {
139061,
},
["Conferido: Totalmente Congelado"] = {
139062,
},
["Conferido: Ventos Velozes"] = {
139063,
},
["Conferido: Sangue Congelado"] = {
139064,
},
["Conferido: Cinzas Flamejantes"] = {
139065,
},
["Limpar Falhas"] = {
139066,
},
["Anima Corrompido"] = {
139071,
},
["Vita Corrompido"] = {
139072,
},
["Decadência"] = {
139073,
139074,
142401,
142403,
142447,
142448,
211383,
276040,
},
["Anima Distorcida"] = {
139075,
},
["Vita Pervertido"] = {
139078,
},
["Durumu tem Passageiro no Olho 1"] = {
139079,
},
["Durumu tem Passageiro no Olho 2"] = {
139080,
},
["Durumu tem Passageiro no Olho 3"] = {
139081,
},
["Durumu tem Passageiro no Olho 4"] = {
139082,
},
["Durumu tem Passageiro no Olho 5"] = {
139083,
},
["Durumu tem Passageiro no Olho 6"] = {
139084,
},
["Durumu tem Passageiro no Olho 7"] = {
139085,
},
["Durumu tem Passageiro no Olho 8"] = {
139086,
},
["Raio da Decadência"] = {
139087,
179101,
336630,
},
["Cosmetic - Red Pool"] = {
139088,
180573,
},
["Feitiço de Evocação de Durumu"] = {
139089,
},
["Evocar Guardião do Ninho"] = {
139090,
},
["Salvar IDs"] = {
139101,
},
["Teleporte Cosmético (E)"] = {
139102,
},
["Teleporte Cosmético (N)"] = {
139103,
},
["Teleporte Cosmético (W)"] = {
139104,
},
["Teleporte Cosmético (S)"] = {
139105,
},
["Adagas Mentais"] = {
139107,
139108,
},
["Dentada Sangrenta"] = {
139113,
},
["Item - Attacks Proc Highest Rating"] = {
139116,
},
["Dádiva do Trovão"] = {
139118,
139119,
},
["Salto Dilacerador"] = {
139122,
139135,
},
["Evocar Pterrorasa"] = {
139123,
},
["Resistência Astral"] = {
139127,
},
["Listagem de Missão Chave Sala Saque"] = {
139131,
},
["Wall Scene Completion"] = {
139132,
},
["Mandante"] = {
139133,
391151,
},
["Item - Crits Proc Intellect"] = {
139134,
},
["Pré-alvo da Tempestade Elétrica"] = {
139137,
},
["Aniquilar Demônios"] = {
139141,
},
["Invisibilidade da Fera do Nevoeiro Laranja"] = {
139143,
},
["Listagem de Missão Trovoasa Capturado"] = {
139145,
},
["Liberar Sangue"] = {
139146,
},
["Estouro Mutagênico"] = {
139147,
139169,
},
["Filhote de Ji-Kun"] = {
139148,
},
["Invisibilidade da Fera do nevoeiro Laranja"] = {
139150,
},
["Invisibilidade da Fera do Nevoeiro Verde"] = {
139151,
},
["Encontrado"] = {
139152,
1255850,
},
["Escornante Nanico"] = {
139153,
},
["Evocar Fera do Nevoeiro Laranja"] = {
139154,
},
["Evocar Fera do Nevoeiro Roxa"] = {
139155,
},
["Evocar Fera do Nevoeiro Verde"] = {
139156,
},
["Posição de Sentido"] = {
139164,
241457,
474053,
},
["Suave, Mas Firme"] = {
139168,
289547,
},
["Olho da Brutalidade"] = {
139170,
},
["Item - Crits Proc Stacking Crit"] = {
139171,
},
["Espeto de Gelo"] = {
139174,
139177,
139180,
139181,
283889,
283891,
283892,
372314,
372315,
},
["Perna Quebrada Anduin"] = {
139175,
},
["Fonte de Energia Peculiar de Jard"] = {
139176,
143743,
},
["Balanço do Sino"] = {
139179,
},
["Passe"] = {
139183,
289552,
},
["Escudos Cristalino"] = {
139184,
},
["Coluna de Raios"] = {
139185,
139187,
},
["Banimento Eterno"] = {
139186,
139388,
215976,
215977,
215987,
216007,
228196,
},
["O Poder da Tempestade"] = {
139188,
},
["Item - Proc Charges For Smart Heal"] = {
139190,
},
["Salto no Ar"] = {
139191,
139194,
},
["Recepção"] = {
139193,
289549,
},
["Restauração do Infinito"] = {
139195,
},
["Unidade de Refrigeração Avançada"] = {
139197,
},
["Acesso à Sala do Tesouro"] = {
139199,
},
["Drenar Energia Vil"] = {
139200,
},
["Rastreamento do Raio Azul"] = {
139202,
},
["Rastreamento Infravermelho"] = {
139204,
},
["Visões de Grandeza"] = {
139205,
},
["Selo dos Loa"] = {
139212,
295973,
},
["Marca dos Loa"] = {
139213,
},
["Arma Tempestuosa"] = {
139218,
139220,
139319,
139320,
},
["Poça de Sangue"] = {
139219,
146012,
151080,
153018,
291535,
398919,
},
["Gota de Sangue"] = {
139221,
139222,
146011,
151039,
151040,
195601,
277982,
278059,
},
["Julgamento dos Loa"] = {
139223,
271689,
},
["Largado"] = {
139224,
149860,
205515,
208774,
210728,
210729,
289548,
},
["Clear Quest (Dominance Offensive I)"] = {
139225,
},
["Luz dos Loa"] = {
139228,
271668,
271670,
286235,
},
["Ilusão de Troll"] = {
139229,
},
["Zandalari Eyeball Cosmetic"] = {
139232,
},
["See Wrathion Upstairs"] = {
139244,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
