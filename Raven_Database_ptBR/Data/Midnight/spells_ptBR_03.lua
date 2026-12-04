local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "ptBR" then return end

local spells = {
["Triturar Armadura"] = {
42747,
52581,
63355,
64002,
76703,
121185,
196194,
275597,
277307,
357107,
357370,
396599,
1256561,
},
["Machado Sombrio"] = {
42748,
42751,
59720,
},
["Caldeirão de Gororoba Goblin"] = {
42753,
},
["Criar Guloseimas de Abóbora"] = {
42754,
},
["Gororoba Goblin"] = {
42755,
42760,
},
["Crédito da Morte de Razael"] = {
42756,
},
["Cavaleiro Sem Cabeça – Forçar Lançamento – Criar Guloseimas de Abóbora"] = {
42757,
},
["CervaFest – Ataque do Ferro Negro – Marcador de Barril"] = {
42761,
},
["Criar Gororoba Goblin"] = {
42762,
},
["Cadeira de Pescador"] = {
42766,
},
["Soltar Cão Pestilento"] = {
42769,
},
["Lançar Adaga"] = {
42772,
59685,
},
["Cavaleiro Sem Cabeça – Aura de Criar Guloseimas de Abóbora"] = {
42774,
},
["Criar Guloseimas de Abóbora (acumulável)"] = {
42775,
},
["Tigre Espectral"] = {
42776,
},
["Tigre Espectral Veloz"] = {
42777,
},
["Tapa Ressoante"] = {
42780,
57845,
59606,
},
["Upper Deck - Montaria de Tigre Espectral"] = {
42781,
},
["Boneco do Cão Pestilento"] = {
42785,
},
["Eco de Ymiron"] = {
42786,
43466,
},
["Alimentar Cão Pestilento"] = {
42788,
},
["Enviar Ping para Mestre"] = {
42789,
43393,
44159,
},
["Enfeitiçar Cão Pestilento"] = {
42790,
},
["Bandeira Recém-derrubada"] = {
42792,
50326,
50327,
},
["Queimar Corpo"] = {
42793,
169811,
244037,
},
["Feriado – CervaFest – Lançamento de Caneca Aleatório"] = {
42794,
},
["Morte Simulada de Ingvar"] = {
42795,
},
["Transformação de Ingvar"] = {
42796,
},
["CervaFest – Ferro Negro – Pegar Número Ativo"] = {
42797,
},
["CervaFest – Ferro Negro – Aura de Pegar Número Ativo"] = {
42798,
},
["Crédito de Morte de Lyana"] = {
42799,
},
["Evocar Fluxo de Larvas"] = {
42800,
},
["A Marca dos Illidari"] = {
42801,
},
["Raio da Rainha Angerboda na Reação 2"] = {
42808,
},
["Absorção de Alma da Rainha Angerboda"] = {
42809,
},
["Brilho Roxo Cosmético do Necrolorde"] = {
42810,
},
["Teleportar Outro"] = {
42811,
},
["Foguete Azul de Theramore"] = {
42813,
},
["Foguete amarelo de Theramore"] = {
42815,
},
["Foguete Roxo de Theramore"] = {
42816,
},
["Trompa do Arauto da Serpe"] = {
42817,
},
["Cavaleiro Sem Cabeça – Teleporte de Voo do Fogo-fátuo"] = {
42818,
},
["Cavaleiro Sem Cabeça – Míssil de Voo do Fogo-fátuo"] = {
42821,
},
["Abrindo Jaula de Gjalerbron"] = {
42822,
},
["Cavaleiro Sem Cabeça – Fogo-fátuo Invisível"] = {
42823,
},
["Resultado: Encolhimento"] = {
42824,
},
["Resultado: Divisão"] = {
42827,
},
["Resultado: Crescer e Explodir"] = {
42828,
},
["Chamas Caóticas"] = {
42829,
249224,
253092,
254106,
},
["Resultado: Crescer"] = {
42830,
},
["Resultado: Encolhimento e Extinguir"] = {
42831,
},
["Abrindo Grande Jaula de Gjalerbron"] = {
42836,
},
["Totem de Espírito (Fogo)"] = {
42837,
},
["Totem de Espírito (Água)"] = {
42838,
},
["Cavaleiro Sem Cabeça – Teleporte do Fogo-fátuo para o Cavaleiro"] = {
42839,
},
["Agro de Esfola-dragão"] = {
42864,
42865,
},
["Jogar Arpão Esfola-dragão"] = {
42870,
},
["Cosmético – Beber do Caneco"] = {
42871,
},
["Cavaleiro Sem Cabeça Clímax – Verso de Evocação"] = {
42878,
},
["Cavaleiro Sem Cabeça Clímax – Aura de Verso de Evocação"] = {
42879,
},
["Cosmético – Ataque de Combate 1M"] = {
42880,
44078,
},
["Transmissão de Valgarde 001"] = {
42881,
},
["Transmissão de Valgarde 002"] = {
42882,
},
["Transmissão de Valgarde 003"] = {
42883,
},
["Transmissão de Valgarde 004"] = {
42884,
},
["Transmissão de Valgarde 004-1"] = {
42885,
},
["Transmissão de Valgarde 004-2"] = {
42886,
},
["Transmissão de Valgarde 004-3"] = {
42887,
},
["Transmissão de Valgarde 004-4"] = {
42888,
},
["Cosmético – Ataque de Combate 2M"] = {
42889,
},
["Cosmético – Inimigo Derrubado de Combate"] = {
42895,
},
["Cosmético – Redemoinho de Combate"] = {
42901,
},
["Cosmético – Mão Secundária de Ataque de Combate"] = {
42902,
},
["Cosmético – Ataque Especial de Combate 1M"] = {
42903,
44079,
88124,
},
["Cosmetic - Combat Special Attack 2H (Whirlwind SFX)"] = {
42904,
},
["Tiro Transportado no Tempo"] = {
42905,
},
["Cosmético – Bloqueio com Escudo de Combate"] = {
42906,
},
["Cosmético – Trombada com Escudo de Combate"] = {
42907,
},
["Cosmético – Chute de Combate"] = {
42908,
80930,
124287,
},
["Cavaleiro Sem Cabeça Clímax – Verso de Evocação, Tremer, Médio"] = {
42909,
},
["Cavaleiro Sem Cabeça Clímax – Verso de Evocação, Tremer, Pouco"] = {
42910,
},
["Evocar Banshee"] = {
42912,
397479,
397480,
421088,
421089,
421091,
421092,
421093,
421094,
},
["Gostosura Travessa"] = {
42919,
44436,
},
["Eia!"] = {
42924,
75275,
267404,
},
["Carneiro Turrão"] = {
42936,
},
["Bloqueador de Transmissão de Valgarde"] = {
42948,
},
["Teleporte para Fortaleza Violácea"] = {
42953,
},
["Conjurar Refeição"] = {
42955,
42956,
43988,
74625,
92727,
92739,
92799,
92802,
92805,
92822,
92826,
116130,
116136,
167141,
167143,
176351,
190336,
236768,
428908,
},
["Cosmético – Próprio Derrubado de Combate"] = {
42963,
79304,
},
["Barriga Ruim"] = {
42966,
43049,
217869,
217870,
},
["Explosão Ígnea"] = {
42967,
171029,
},
["Removendo Arpão Esfola-dragão"] = {
42968,
},
["Desvanecimento de Explosão"] = {
42969,
},
["Cavaleiro Sem Cabeça – Queimadura (Cosmético)"] = {
42971,
},
["Carrasco"] = {
42974,
42976,
187431,
372261,
445584,
},
["Abrindo Jaula de Esfola-dragão"] = {
42981,
},
["Teleporte de Príncipe Vampiro"] = {
42982,
},
["Evocar Guerreiro de Valgarde"] = {
42984,
},
["Carneiro – Trote"] = {
42992,
},
["Carneiro – Trote Largo"] = {
42993,
},
["Carneiro – Galope"] = {
42994,
},
["Prisioneiro de Valgarde Livre"] = {
43006,
},
["Autodesaparecimento"] = {
43014,
168169,
168649,
414068,
},
["Evocar Mago de Valgarde"] = {
43028,
},
["Evocar Sacerdote de Valgarde"] = {
43030,
},
["Evocar Paladino de Valgarde"] = {
43032,
},
["Seta de Gelo Negra"] = {
43033,
},
["Cavaleiro Sem Cabeça – Míssil de Fuga do Fogo-fátuo"] = {
43034,
},
["Seta de Gelo Negra – Gelo"] = {
43035,
},
["Desmembrar Cadáver"] = {
43036,
},
["Repulsivo, mas necessário: Crédito pela Morte"] = {
43037,
},
["Insígnia de Comando da Guarda Oeste"] = {
43042,
},
["Torreta Lança-chamas Gnômica"] = {
43050,
},
["Luneta"] = {
43051,
80676,
80681,
83847,
104945,
130432,
133716,
141528,
146005,
155411,
156009,
156011,
159494,
172660,
202133,
220252,
268438,
275706,
277884,
288062,
372457,
396292,
401431,
401432,
401536,
},
["Fadiga de Carneiro"] = {
43052,
},
["Expelir Alma Vampírica"] = {
43053,
},
["Canal de Expelir Alma Vampírica"] = {
43054,
},
["Recolher Alma Vampírica"] = {
43055,
},
["Canal de Recolher Alma Vampírica"] = {
43056,
},
["Queime, Skorn, queime!: NO Crédito pela Morte"] = {
43058,
},
["Repulsivo, mas necessário: Vraikal ao Desmembrar"] = {
43059,
},
["Olhos da Águia"] = {
43060,
376185,
1236700,
1236701,
},
["Queime, Skorn, queime!: NE Crédito pela Morte"] = {
43061,
},
["Queime, Skorn, queime!: SO Crédito pela Morte"] = {
43063,
},
["Olhos da Águia: Forçar Lançamento do Jogador"] = {
43064,
},
["Queime, Skorn, queime!: Crédito pela Morte do Quartel"] = {
43065,
},
["Torres da morte certa: NO Crédito pela Morte"] = {
43067,
},
["Efeito do Sinalizador do Sargento"] = {
43068,
},
["Torres da morte certa: Tiro de Canhão de Skorn"] = {
43069,
},
["Invisibilidade Val'kyren Tipo 1"] = {
43070,
},
["Invisibilidade Val'kyren Tipo 1 (Detectada)"] = {
43071,
},
["Torres da morte certa: Morte Instantânea do Lançador da Torre"] = {
43072,
},
["Exercício de Caneca ao Alvo"] = {
43073,
43126,
},
["Táxi para Correventos"] = {
43074,
},
["Julgamento das Val'kyren"] = {
43075,
},
["Marcar Canhão"] = {
43076,
},
["Torres da morte certa: L Crédito pela Morte"] = {
43077,
},
["Quest – Howling Fjord – Guide Our Sights – FX Master"] = {
43080,
},
["Canhão de Ponto de Circunferência Aleatória Parte 01"] = {
43081,
},
["Canhão de Ponto de Circunferência Aleatória Parte 02"] = {
43082,
},
["Emprestar Luneta"] = {
43084,
43103,
},
["Cosmético – Preparar Estado Direcionado de Feitiço (Gelo)"] = {
43085,
},
["Torres da morte certa: SO Crédito pela Morte"] = {
43086,
},
["Torres da morte certa: SE Crédito pela Morte"] = {
43087,
},
["Pergaminho Vraikal de Ascensão"] = {
43089,
},
["Force Cast Blessed Vial Cleanup DND"] = {
43090,
},
["Pare a ascensão!: Evocar Alma de Meiodan"] = {
43091,
},
["Pare a ascensão!: Destruição da Alma de Meiodan"] = {
43092,
},
["Arremesso Atroz"] = {
43093,
},
["Valgarde Prisoner Credit"] = {
43094,
},
["Paralisia Gradativa"] = {
43095,
},
["Evocar Todos os Jogadores"] = {
43096,
43097,
},
["Teleportar para o Centro"] = {
43098,
156806,
},
["Cavaleiro Sem Cabeça Clímax – Comando, Cabeça Solicita Corpo"] = {
43101,
},
["Emblema dos Casco Invernal"] = {
43102,
},
["Ferida Profunda"] = {
43104,
270488,
278733,
311744,
314568,
320965,
},
["Cavaleiro Sem Cabeça Clímax – Regeneração do Corpo (Só pra confundir – removido ao morrer)"] = {
43105,
},
["Efeito do Sinalizador do Bravo"] = {
43106,
},
["Quebraossos"] = {
43108,
170650,
170652,
170658,
171799,
192538,
211936,
211941,
217515,
217516,
217542,
269188,
345128,
1220869,
},
["Evocar Lobo Espiritual"] = {
43110,
147071,
147794,
154438,
},
["Cavaleiro Sem Cabeça Clímax – Comando, Corpo manda Corpo se Mover"] = {
43111,
},
["Muralha de Fogo"] = {
43113,
43114,
91328,
91329,
91337,
91397,
91398,
123961,
},
["Ampola da Peste"] = {
43115,
},
["Giro do Cavaleiro"] = {
43116,
43118,
},
["Tempestade"] = {
43121,
136799,
136812,
136826,
148539,
148543,
156515,
156840,
156841,
158839,
161112,
196870,
196871,
272538,
286452,
286453,
290629,
374145,
374146,
374147,
385909,
396249,
396250,
396251,
409386,
429196,
434285,
434288,
434289,
1218182,
1218183,
1229074,
1241106,
1250268,
1287059,
1287072,
1287073,
1287078,
1287083,
1307324,
},
["Operação: Ira de Skorn: Criar Insígnia"] = {
43122,
},
["Skorn tem que cair!: Criar Ficha"] = {
43123,
},
["Investida do Raptor"] = {
43128,
},
["Cavaleiro Sem Cabeça – Fala"] = {
43129,
},
["Vinhas Assustadoras"] = {
43130,
},
["Gavinhas Vagarosas"] = {
43131,
},
["Estouro Venenoso"] = {
43132,
297477,
446700,
458814,
1221714,
},
["Chocar Aranitos"] = {
43134,
},
["Gosma Borbulhante"] = {
43135,
427449,
427559,
},
["Táxi de Teste no Mar"] = {
43136,
},
["Crédito de Morte de Reservista da Frota Norte"] = {
43138,
},
["Fingir e afogar-se"] = {
43141,
66419,
},
["Transfigurar"] = {
43142,
43573,
44054,
},
["Transformação de Halazzi"] = {
43143,
43145,
43271,
43272,
43293,
43311,
43615,
},
["Chocar Todos os Ovos"] = {
43144,
},
["Olhos da Águia: Enviar Evento para Gadanhaço"] = {
43146,
},
["Visual de Plumas"] = {
43147,
},
["Cavaleiro Sem Cabeça – Fogo Tamanho GRANDE"] = {
43148,
},
["Necrolorde: Raio Roxo"] = {
43151,
},
["Ímpeto do Lince"] = {
43152,
43153,
120699,
},
["Protetor de Barril da CervaFest"] = {
43156,
},
["Recipiente de Peste do Tilingaste"] = {
43157,
},
["Possui rifle de precisão"] = {
43158,
},
["Infusão de Alma"] = {
43159,
167752,
167770,
171378,
234141,
317103,
317104,
325665,
329184,
339232,
339243,
339244,
339281,
345805,
345806,
345807,
348407,
348412,
348413,
348414,
348415,
},
["Ovo verde, filhote verde: Evocar Protodragonete Empesteado"] = {
43160,
},
["Partículas Espirituais (verde – Baú)"] = {
43161,
},
["Visualização de Impacto do Elemental de Veneno"] = {
43166,
},
["Resgate de Mantenedor de Barril da CervaFest"] = {
43168,
},
["Presença do Esfola-dragão"] = {
43170,
43171,
},
["Carne Pestilenta do Tilingaste"] = {
43172,
},
["Gastrite dracônica: Crédito pela Morte"] = {
43174,
},
["Gastrite dracônica: Efeito de Script para o Mestre"] = {
43175,
},
["Distúrbio Estomacal"] = {
43176,
87352,
346115,
1290109,
},
["Gastrite dracônica: Efeito de Vômito do Protodraco"] = {
43177,
},
["Plantar Estandarte Renegado"] = {
43178,
},
["Cavaleiro Sem Cabeça – Queimadura (Cosmético), Base"] = {
43184,
},
["Testar Berrante"] = {
43189,
},
["Abrindo Jaula de Oluf"] = {
43190,
},
["Crédito de Ulf"] = {
43191,
},
["Crédito de Oric"] = {
43192,
},
["Crédito de Gunnar"] = {
43193,
},
["Luz Rutilante"] = {
43202,
43203,
43235,
182104,
321136,
327510,
442168,
},
["Proteção Rúnica"] = {
43453,
184932,
261266,
454788,
},
["Resgate de Mantenedor de Barril da CervaFest (Força)"] = {
43206,
},
["Redemoinho Flamejante"] = {
43208,
43213,
44090,
198607,
198608,
},
["Colocar Carne de Carneiro"] = {
43209,
},
["Rifle de Precisão"] = {
43210,
43211,
},
["Combinar Carne de Carneiro"] = {
43214,
},
["Pilar de Fogo"] = {
43216,
43218,
67714,
67760,
77970,
77971,
77973,
77995,
77998,
78006,
78010,
78017,
105636,
151601,
151602,
171110,
171111,
364041,
408611,
408614,
408616,
408619,
},
["Invisibilidade de Ares"] = {
43221,
43222,
43229,
},
["Bênção Maior dos Reis"] = {
43223,
},
["Servidor da Luz"] = {
43227,
},
["Guiado Pelos Juramentados MC"] = {
43228,
},
["Aura de Agro de Servidor"] = {
43230,
43231,
},
["Evocar Cão Pestilento"] = {
43232,
},
["Queimar Estrutura"] = {
43233,
},
["Evocar Worg Espreitador"] = {
43237,
},
["Desaparecimento de Criatura Capturada"] = {
43239,
},
["Dissipação em Massa – Cosmético"] = {
43241,
},
["Aceleração Fulgurante"] = {
43242,
},
["Cavaleiro Sem Cabeça – Criar Balde d'Água, Borrifo do Barril"] = {
43244,
},
["Rugido Alarmante"] = {
43249,
53048,
},
["Zul'Aman - Caixote Estoura"] = {
43255,
},
["Alvoroço do Lince"] = {
43256,
43257,
43290,
97922,
},
["Cosmético – Zul'Aman – Nuvem de Poeira"] = {
43258,
},
["Brewfest – Barker Bunny 1"] = {
43259,
},
["Brewfest – Barker Bunny 2"] = {
43260,
},
["Brewfest – Barker Bunny 3"] = {
43261,
},
["Brewfest – Barker Bunny 4"] = {
43262,
},
["Provocação do Carniçal"] = {
43263,
},
["Provocação Periódica"] = {
43264,
319545,
},
["Guerreiro de Gjalerbron: Velocidade de Montaria 100%"] = {
43266,
},
["Evocar Gigante de Pedra"] = {
43269,
},
["Prender Gigante de Pedra"] = {
43270,
},
["Desmontar do Urso"] = {
43274,
},
["Evocar Viúvas-negras Gélidas Bebês"] = {
43275,
},
["Evocar Morcego Garrumbra"] = {
43276,
},
["Evocar Worg Presa Sangrenta"] = {
43277,
},
["Evocar Lança-runa de Gjalerbron"] = {
43278,
},
["Evocar Guarda-sonhos de Gjalerbron"] = {
43279,
},
["Evocar Guerreiro de Gjalerbron"] = {
43280,
},
["Evocar Horror Pútrido"] = {
43281,
},
["Evocar Berserker Hiberfel"] = {
43282,
},
["Evocar Mateiro Hiberfel"] = {
43283,
},
["Evocar Nativo Hiberfel"] = {
43284,
},
["Evocar Oráculo Hiberfel"] = {
43285,
},
["Usar Serra-osso de Grick"] = {
43286,
},
["Prisioneiros do Bosque Fendido: Jogador na Missão"] = {
43287,
},
["Prisioneiros do Bosque Fendido: Jogador fora da Missão"] = {
43288,
},
["Evocar Batedor Libertado do Sussurro da Bruma"] = {
43289,
},
["Arremessar Garrafa"] = {
43291,
51661,
68552,
262164,
317675,
317676,
382038,
1215825,
1215826,
1215828,
1215829,
},
["Fallen Combatant Credit"] = {
43297,
},
["Atire!"] = {
43300,
},
["Cavaleiro Sem Cabeça Clímax – Curar Corpo"] = {
43306,
},
["Que façam guano nas calças!: Evocar Guano de Garra-negra"] = {
43307,
},
["Localizar Peixes"] = {
43308,
1306122,
},
["Nível do Carneiro – Neutro"] = {
43310,
},
["Prisão Elemental (Cosmética)"] = {
43312,
},
["Indicador do alvo"] = {
43313,
45723,
},
["Que façam guano nas calças!: Visual da Bombinha"] = {
43314,
},
["Insulto Vraikal"] = {
43315,
},
["Canalização Guardavento"] = {
43320,
},
["Risada de Criança Humana"] = {
43321,
},
["Definir Ajudantes de Malacrass"] = {
43322,
},
["Choro de Criança Humana"] = {
43323,
},
["Risada de Criança Orc"] = {
43324,
},
["Arpão de Oluf"] = {
43325,
48282,
},
["Largar Código Perdido"] = {
43326,
},
["Cosmético – Atordoar"] = {
43328,
},
["Evocar Alma Elemental"] = {
43329,
},
["Evocar Destino de Almas"] = {
43331,
},
["Carneiro Exausto"] = {
43332,
},
["Disparar Peste"] = {
43333,
44005,
72205,
194430,
341775,
},
["Julgamento da Feitora Val'kyr"] = {
43334,
},
["Pingente do Sedielle"] = {
43340,
49624,
},
["Fjord Sprite Redemption Credit"] = {
43341,
},
["Chuva de Guloseimas"] = {
43344,
},
["[DND] Brewfest - Quest - Speed Bunny Green"] = {
43345,
},
["[DND] Brewfest - Quest - Speed Bunny Yellow"] = {
43346,
},
["[DND] Brewfest - Quest - Speed Bunny Red"] = {
43347,
},
["Esmagar Cabeça"] = {
43348,
},
["Limpar Alma"] = {
43351,
},
["Núcleo de Gelo Encantado"] = {
43354,
},
["Cor do Vértice: Cinza"] = {
43355,
77131,
},
["Revés Feral"] = {
43357,
191153,
},
["Chamado da Fera"] = {
43359,
},
["Domesticar"] = {
43361,
},
["Régua"] = {
43363,
},
["A limpeza: Lançamento no Santuário"] = {
43365,
},
["Animação de Feitiço Personalizado de Vraikal"] = {
43366,
43367,
},
["Raio-corda"] = {
43368,
43785,
43834,
46674,
63413,
63605,
66206,
70153,
72664,
73113,
75221,
84167,
84168,
84171,
84172,
87490,
96190,
104884,
115048,
146113,
146126,
150725,
152312,
152315,
152316,
152317,
152876,
155760,
163315,
163610,
163611,
172527,
172528,
172551,
185355,
185356,
194305,
198194,
220958,
226884,
228846,
234103,
234112,
246824,
251711,
253318,
254495,
254764,
255729,
255730,
258144,
259225,
260055,
260733,
261932,
263704,
265294,
265429,
280571,
302230,
308574,
311829,
337285,
370168,
383663,
383673,
405398,
445314,
446742,
449148,
453241,
460129,
460130,
},
["Disfarce de Worg"] = {
43369,
68347,
},
["Provocação de Gorth"] = {
43370,
},
["Crédito de Morte de Bjorn"] = {
43371,
},
["Enchendo Frasco"] = {
43373,
43973,
},
["Misturando Sangue"] = {
43374,
43972,
},
["Misturando Sangue de Vraikal"] = {
43375,
},
["Mistura Fracassada"] = {
43376,
43378,
43970,
},
["Mistura Bem-sucedida"] = {
43377,
457731,
},
["A limpeza: Criar Disfarce de Worg"] = {
43379,
},
["Missão: Recuperando a Bolsa: Criar Bolsa do Boticário"] = {
43380,
},
["Spray Pestilento"] = {
43381,
54495,
},
["Setas Espirituais"] = {
43382,
43383,
139004,
139005,
140288,
140289,
245384,
245385,
259128,
},
["Crédito de Spray"] = {
43384,
},
["Boneco Vraikal Pestilento"] = {
43385,
},
["Batida Especial da Pepa"] = {
43386,
},
["Evocar Farpeixe do Norte"] = {
43387,
},
["Evocar Renegado Espião"] = {
43389,
},
["Evocar Belistisco de Caldemere"] = {
43390,
},
["Montar Abominação"] = {
43392,
},
["Invisibilidade do alvo"] = {
43396,
},
["Detectar invisibilidade do alvo"] = {
43398,
},
["Plagued Vrykul Force Credit"] = {
43399,
},
["Plagued Vrykul Explode Credit"] = {
43400,
},
["Cosmético – Explosão Sangrenta Verde – Grande"] = {
43401,
},
["Bombas de Precisão de Metalomalho"] = {
43403,
},
["Missão: Empesteie Isso!: Orehammer's Precision Bombs Dummy"] = {
43404,
},
["Aparência do PNJ de Fofoca – Elfa Sangrenta, Noturnália"] = {
43405,
},
["Aparência do PNJ de Fofoca – Elfo Sangrento, Noturnália"] = {
43406,
},
["Cortar"] = {
43410,
56129,
126747,
131978,
186474,
189263,
224667,
260716,
260717,
277575,
279039,
289597,
289638,
317890,
319686,
323015,
323019,
337625,
352676,
355558,
357217,
365707,
391356,
468622,
},
["Galeria de tiro!"] = {
43411,
43469,
43470,
43471,
},
["Arremessar Lança"] = {
43413,
50592,
50593,
51603,
51942,
54431,
54617,
55217,
64041,
65939,
69592,
71466,
75168,
75423,
99978,
100002,
100031,
106556,
115062,
116685,
123429,
131891,
132644,
134925,
134926,
136176,
136409,
136984,
136986,
136989,
137058,
137066,
137660,
139696,
139697,
139698,
140106,
149394,
164100,
173418,
173419,
182700,
192131,
193113,
197137,
198723,
205748,
211403,
215194,
215195,
217985,
219608,
227158,
231976,
232000,
232003,
236728,
238675,
238694,
241452,
241453,
244811,
255309,
255310,
255311,
261124,
262632,
267230,
270665,
270666,
270971,
273337,
273897,
285335,
286841,
286845,
286846,
286847,
299242,
316779,
318021,
320143,
321570,
346103,
369865,
370976,
370979,
370982,
381280,
385462,
392224,
392737,
392739,
427384,
447266,
447270,
447272,
1214509,
1214531,
1214532,
1255964,
1280665,
1300409,
1317426,
},
["Cosmético - Carga Explosiva com Repulsão em Área"] = {
43418,
},
["Missão: Empesteie Isso!: Crédito pela Morte"] = {
43419,
},
["Paralisado"] = {
43437,
129553,
133309,
163568,
213443,
444018,
},
["Ruína do Destino"] = {
43439,
},
["Sucesso no tutorial da galeria de tiro"] = {
43445,
},
["Efeito da Armadilha Explosiva"] = {
43446,
80595,
128961,
},
["Armadilha de Cobra"] = {
43449,
43485,
45145,
57879,
80004,
80007,
128952,
128960,
},
["Brewfest - apple trap - friendly DND"] = {
43450,
},
["Cosmética - Sinalizador de Fumaça Branca Pequeno"] = {
43452,
},
["Golpe Quase Sobrepujado"] = {
43456,
},
["Bola de Energia"] = {
43457,
137057,
137212,
1213841,
1270479,
1270481,
1270483,
},
["Segredos da Caveira de Dragão"] = {
43458,
},
["Visual da Boneca de Pano"] = {
43463,
},
["Cosmético - Fumaça Branca"] = {
43467,
94423,
122100,
},
["Segredos de Niffelvar"] = {
43468,
},
["Sucesso na galeria de tiro - nível fácil"] = {
43472,
},
["Sucesso na galeria de tiro – nível médio"] = {
43473,
},
["Sucesso na galeria de tiro – nível difícil"] = {
43474,
},
["Completar Missão Diária do Vale Alterac"] = {
43475,
69160,
69501,
},
["Completar Missão Diária do Olho da Tormenta"] = {
43477,
69156,
},
["Completar Missão Diária da Ravina Brado Guerreiro"] = {
43483,
69158,
69496,
69497,
69498,
},
["Completar Missão Diária da Bacia Arathi"] = {
43484,
69153,
69499,
69500,
},
["Evocar Guerreiros Amani'shi"] = {
43486,
},
["Evocar Águia Amani"] = {
43487,
},
["Ira do Lich Rei"] = {
43488,
50156,
},
["Garra do Lich Rei"] = {
43489,
},
["Criar Livro das Runas"] = {
43490,
},
["Brewfest - apple trap - Unfriendly DND"] = {
43492,
},
["Talassita Estável"] = {
43493,
},
["Teleportar para Zul'Aman"] = {
43495,
44985,
},
["Teleportar para Torre de Zepelim da Cidade Baixa"] = {
43496,
},
["Teleportar para Auberdine"] = {
43497,
},
["Reforços do CB - Aura de Efeito Secundário AoMorrer"] = {
43504,
},
["Peste Destruidora"] = {
43505,
43506,
},
["Magia Corrompida"] = {
43507,
43508,
330913,
330920,
331001,
331058,
332140,
335509,
335511,
335536,
},
["Forçar Dispensa do Cão Pestilento"] = {
43511,
},
["Cosmética - Bola de Fogo de Ashli"] = {
43515,
},
["Cosmética - Bola de Fogo de Ashli 01"] = {
43520,
},
["Criar Runanegra"] = {
43521,
},
["Cosmética - Bola de Fogo de Ashli 02"] = {
43525,
},
["Canalização do Murdis"] = {
43531,
},
["Brewfest - Daily - Relay Race - Force - Summon Ram"] = {
43533,
},
["Working For the Man"] = {
43534,
},
["Relay Race - Delivered Package - DND"] = {
43535,
},
["Despertar Esporo"] = {
43539,
},
["Cosmético – Pilar de Fogo"] = {
43541,
76006,
},
["Evocar Fangorn"] = {
43542,
},
["Arremessar Gelo"] = {
43543,
56099,
},
["Orbe Rúnico"] = {
43546,
},
["Espada Longa Pesada de Cobre"] = {
43549,
},
["Cosmético - Zul'Aman - Explosão de Jarro"] = {
43552,
},
["Evocar Crescimento da Hera"] = {
43554,
43555,
},
["Maldição do Sepulcro"] = {
43556,
},
["Ira de Gjalerbron"] = {
43560,
},
["Aparecimento de Máquina Toupeira"] = {
43563,
267935,
},
["Captive Stone Giant Kill Credit"] = {
43564,
},
["Runa de Comando"] = {
43565,
49859,
},
["Evocar Gigante Enfeitiçado"] = {
43566,
},
["Trigger Giant Summon"] = {
43567,
},
["Golpe Gélido"] = {
43568,
49143,
60951,
66047,
79895,
172742,
213793,
222026,
261211,
283527,
283528,
284226,
303409,
321633,
325464,
330736,
400515,
1305700,
1305762,
},
["Gelo"] = {
43569,
396252,
396253,
396254,
},
["Estado Gélido"] = {
43570,
147801,
325847,
},
["Vai pastar!: Ao digitar expressão /mão Boneco para Jogador"] = {
43572,
},
["Vácuo"] = {
43589,
},
["Lamento Psíquico"] = {
43590,
420027,
420030,
},
["Olhar Frio"] = {
43593,
43594,
43613,
},
["Impacto Eólico"] = {
43620,
77500,
85480,
85483,
86193,
87923,
89972,
93106,
115418,
124966,
124981,
127947,
131534,
138698,
164888,
173906,
251333,
251335,
268177,
370141,
370144,
371565,
392318,
393804,
396802,
397329,
436180,
443345,
471594,
1255922,
1255923,
1255925,
1255926,
},
["Ruptura Estática"] = {
43622,
44008,
61911,
61912,
63494,
63495,
64641,
1275864,
},
["Aparência do PNJ de Fofoca – Draenaia, Noturnália"] = {
43623,
},
["Aparência do PNJ de Fofoca – Draenei, Noturnália"] = {
43625,
},
["Aparência do PNJ de Fofoca – Anã, Noturnália"] = {
43626,
},
["Aparência do PNJ de Fofoca – Anão, Noturnália"] = {
43627,
},
["Aparência do PNJ de Fofoca – Gnomida, Noturnália"] = {
43628,
},
["Aparência do PNJ de Fofoca – Gnomo, Noturnália"] = {
43629,
},
["Aparência do PNJ de Fofoca – Goblina, Noturnália"] = {
43630,
},
["Aparência do PNJ de Fofoca – Goblin, Noturnália"] = {
43631,
},
["Aparência do PNJ de Fofoca – Humana, Noturnália"] = {
43632,
},
["Aparência do PNJ de Fofoca – Humano, Noturnália"] = {
43633,
},
["Aparência do PNJ de Fofoca – Elfa Noturna, Noturnália"] = {
43634,
},
["Aparência do PNJ de Fofoca – Elfo Noturno, Noturnália"] = {
43635,
},
["Aparência do PNJ de Fofoca – Orquisa, Noturnália"] = {
43636,
},
["Aparência do PNJ de Fofoca – Orc, Noturnália"] = {
43637,
},
["Aparência do PNJ de Fofoca – Taurena, Noturnália"] = {
43638,
},
["Aparência do PNJ de Fofoca – Tauren, Noturnália"] = {
43639,
},
["Aparência do PNJ de Fofoca – Trolesa, Noturnália"] = {
43640,
},
["Aparência do PNJ de Fofoca – Troll, Noturnália"] = {
43641,
},
["Aparência do PNJ de Fofoca – Morta-viva, Noturnália"] = {
43642,
},
["Aparência do PNJ de Fofoca – Morto-vivo, Noturnália"] = {
43643,
},
["Cosmético – Arremesso de Lança"] = {
43647,
},
["Tempestade Elétrica"] = {
43648,
43657,
44007,
137300,
137301,
162653,
162657,
162663,
212867,
212872,
212877,
212884,
212885,
384620,
384628,
384644,
394974,
1216443,
1216446,
1225207,
1262566,
1275868,
1286001,
},
["Enfraquecer Alma"] = {
43650,
},
["Arco de Sobrecarga Elétrica"] = {
43652,
},
["Arco Elétrico"] = {
43653,
43654,
43655,
43656,
43659,
63749,
235762,
255586,
255773,
255810,
278465,
},
["Pulso Gráfico da Sobrecarga Elétrica"] = {
43658,
},
["Brewfest - Throw Keg - DND"] = {
43660,
},
["Brewfest - Throw Keg - Player - DND"] = {
43662,
},
["Brewfest - Daily - Relay Race - Player - Turn In - DND"] = {
43663,
},
["Marca Profana"] = {
43664,
},
["Desativar Runas"] = {
43666,
235052,
278035,
402881,
},
["Feriado – CervaFest – Ferro Negro – Pegar Região – Aparecer"] = {
43668,
},
["Feriado – CervaFest – Ferro Negro – Pegar Região – É ORG"] = {
43669,
},
["Feriado – CervaFest – Ferro Negro – Pegar Região – É AF"] = {
43670,
},
["Guiar Veículo"] = {
43671,
43695,
47020,
47084,
47761,
48754,
49242,
52391,
56687,
57053,
57346,
59119,
60682,
60683,
61421,
61791,
63112,
63151,
63221,
63313,
63314,
63315,
63316,
63344,
63345,
63827,
64138,
64387,
64388,
65403,
65928,
66245,
67373,
67390,
67830,
68372,
68503,
69063,
69284,
69342,
69692,
69747,
70429,
70510,
70640,
72764,
76546,
77419,
77901,
78360,
78667,
78739,
78749,
78752,
78759,
78760,
78762,
78764,
83910,
84361,
84436,
84495,
84499,
84896,
85380,
86826,
87088,
87171,
87338,
87716,
87749,
88066,
88360,
89397,
89731,
89743,
93970,
94587,
94654,
94672,
94996,
95727,
95733,
96160,
96209,
96812,
98297,
98360,
98509,
98691,
98750,
98843,
98853,
99099,
99372,
99421,
99444,
101905,
101906,
106287,
107049,
107123,
110257,
113336,
114046,
115019,
115560,
115631,
119940,
129862,
130210,
132618,
134145,
137253,
144707,
144781,
148764,
153154,
153749,
155700,
160488,
161545,
162738,
163906,
164314,
164848,
173372,
173426,
173437,
178671,
178677,
178807,
183363,
183944,
183982,
184568,
188403,
188424,
188533,
188718,
188730,
190262,
190316,
192056,
192550,
198178,
205064,
207433,
211025,
211702,
213173,
215636,
215637,
218009,
218573,
224773,
224979,
225192,
225451,
226759,
227140,
227274,
240676,
243683,
245830,
248547,
250616,
250637,
250673,
251347,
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
261371,
261381,
263610,
263670,
263671,
264320,
264321,
264323,
266183,
266204,
268394,
268757,
270231,
270272,
270273,
272858,
272962,
275076,
279440,
279949,
280294,
280945,
280946,
280947,
280948,
280949,
280950,
280951,
280952,
280953,
280954,
280955,
280956,
280957,
280958,
280959,
280961,
280962,
281058,
281059,
281314,
281587,
281691,
281700,
286660,
288633,
291544,
292243,
294743,
295571,
296747,
297724,
300024,
300820,
304227,
305367,
305386,
305389,
307416,
308606,
308607,
308608,
317119,
317591,
319571,
320832,
328161,
330654,
330992,
332636,
332758,
333644,
333706,
333968,
334764,
335272,
335880,
338482,
340663,
342518,
344851,
345273,
346805,
355241,
355869,
356815,
356880,
364984,
365029,
365854,
365902,
365910,
371056,
374909,
381248,
387931,
396462,
396464,
400594,
407857,
415472,
415801,
417472,
419579,
421644,
422195,
426813,
427336,
427345,
427350,
427426,
427526,
427528,
430116,
430213,
430390,
431395,
432281,
432589,
434061,
436078,
438449,
438450,
438451,
438452,
438453,
438454,
438455,
438456,
438457,
438458,
438459,
438493,
443717,
445780,
452513,
452803,
459291,
464176,
1215210,
1215239,
1223660,
1225956,
1231054,
1232799,
1233892,
1236204,
1237719,
1243087,
1252122,
1256030,
1270680,
1271207,
1282528,
1285748,
1285900,
1287915,
1299045,
1325690,
},
["Criador de Flechas de Adamantita"] = {
43676,
},
["Ocioso"] = {
43680,
95784,
106187,
186596,
187959,
219003,
249642,
264052,
264304,
269088,
269457,
283153,
},
["Inativo"] = {
43681,
78726,
94028,
138089,
139352,
139752,
139767,
139769,
219004,
267775,
291256,
295540,
295557,
295558,
295559,
295560,
295561,
296741,
296742,
296743,
403954,
464696,
1311953,
},
["Worg alfa: Forçar Lançamento Ao Aceitar Missão"] = {
43682,
},
["Canalização de Imagem não Heroica"] = {
43685,
},
["Missão – Dispensar Cão Pestilento"] = {
43687,
},
["Urso Guerreiro Amani"] = {
43688,
55293,
},
["+20% de Chance de Acerto"] = {
43689,
},
["Canalização de Imagem Heroica"] = {
43691,
},
["Comparar Runas"] = {
43692,
},
["Image of Megalith Kill Credit"] = {
43693,
},
["Dentinho"] = {
43697,
142995,
},
["Bafo-bravo"] = {
43698,
142993,
},
["Isca Chapéu de Pescador"] = {
43699,
128587,
},
["Barco Sanguinélfico"] = {
43700,
},
["Controle do Barco de Gelo"] = {
43701,
},
["Subir no Barco Veloz"] = {
43702,
},
["Esquerda"] = {
43703,
261067,
334305,
334372,
1240838,
},
["Centro"] = {
43704,
},
["Direita"] = {
43705,
334367,
334373,
1240839,
},
["Sopa de Kranikola"] = {
43707,
},
["General Trigger 1"] = {
43709,
136195,
136683,
141482,
144752,
145317,
147025,
151307,
199762,
210121,
251024,
258187,
258227,
258269,
259212,
262782,
267341,
270162,
271545,
271974,
275436,
275804,
278868,
281179,
281180,
283306,
284657,
295143,
316761,
334264,
},
["Remédio Diabólico"] = {
43710,
},
["Cavaleiro Sem Cabeça – Começa Fogo Teste de Alvo (Guarda)"] = {
43711,
},
["Insânia Mojo"] = {
43712,
},
["Pele Endurecida"] = {
43713,
71586,
388825,
465534,
1216757,
},
["Isca Fresca de Farpeixe"] = {
43955,
},
["Brewfest - Relay Race - Intro - Force - Player to throw- DND"] = {
43714,
},
["Cavaleiro Sem Cabeça – Começa Fogo (Guarda)"] = {
43715,
},
["Chamado do Berserker"] = {
43716,
},
["Determinação Bruta"] = {
43717,
},
["Ensopado de Kaliri"] = {
43718,
},
["Aprendiz de Entregador"] = {
43719,
},
["Gatilho de Carneiro de Corrida da CervaFest – Corrida de Revezamento – Intro"] = {
43720,
},
["Erudito"] = {
43722,
},
["Escondidinho que o Demônio Grelhou"] = {
43723,
43753,
},
["Canja Espiritual"] = {
43724,
},
["Eletrizado"] = {
43730,
64930,
136615,
136691,
136693,
137892,
137895,
137896,
137897,
137901,
138788,
138821,
140139,
358168,
1235615,
1240378,
1261905,
},
["Descarga de Raios"] = {
43731,
43733,
134958,
386031,
},
["Remover Maldição Amani"] = {
43732,
},
["Graça Lunar"] = {
43740,
},
["Forçar Lançamento Missão – Ensopado superquente"] = {
43746,
},
["Brewfest - Daily - Relay Race - Player - Increase Mount Duration - DND"] = {
43755,
},
["Evocar Cofre de Patuás Amani"] = {
43756,
43824,
43825,
43826,
43835,
},
["Costeletas Tempestuosas"] = {
43758,
},
["Pinassangre Grelhado"] = {
43761,
},
["Talbuque Apimentado"] = {
43765,
},
["Controle de Máquina Voadora"] = {
43767,
},
["Controles de Máquina Voadora"] = {
43768,
},
["Foguetes"] = {
43769,
49688,
},
["Gancho de Escalada"] = {
43770,
125623,
145027,
158666,
164957,
167769,
172908,
173953,
176010,
176011,
182468,
183304,
183327,
195457,
201669,
218234,
218235,
218236,
218240,
218241,
219378,
219379,
219381,
219383,
219384,
219385,
219386,
219387,
219389,
219390,
227180,
230148,
230149,
268431,
286595,
286596,
286605,
286613,
286615,
286621,
286622,
286623,
286624,
286625,
291506,
292714,
292717,
292718,
292720,
292721,
292722,
295024,
308846,
308847,
308848,
308849,
311764,
311765,
313061,
313062,
313063,
319600,
319672,
324239,
324240,
324247,
324295,
324301,
324314,
324315,
324335,
324351,
333850,
335208,
335210,
347315,
347316,
347317,
347318,
347320,
347323,
347324,
347325,
347326,
347333,
347341,
352421,
352423,
352424,
404206,
404213,
404217,
404241,
406258,
406840,
406863,
407116,
408009,
408744,
412025,
413679,
413684,
413688,
413689,
413944,
414430,
414431,
414449,
431348,
439630,
441186,
441189,
441191,
441192,
441748,
458196,
458201,
458246,
459343,
464410,
470109,
474539,
1227011,
1241672,
1247581,
1259932,
},
["Guloseima para Ajudantes"] = {
43771,
142205,
},
["Iscas de Kibler"] = {
43772,
},
["Evocar Bolsa de Dinheiro"] = {
43774,
},
["Voo"] = {
43775,
315569,
344143,
355218,
359745,
360326,
369331,
369577,
382684,
382758,
382766,
398445,
434138,
434140,
434910,
441656,
441657,
441669,
441671,
441673,
441674,
446870,
1224111,
1224112,
48602,
49777,
52211,
59553,
61307,
61453,
106398,
133755,
140013,
152687,
161668,
161778,
162004,
162051,
168257,
189022,
193887,
193888,
224774,
226760,
286471,
286980,
313606,
315512,
315517,
},
["Muito Feliz"] = {
43776,
},
["Canalização de Lançamento Direcionado (sem efeitos)"] = {
43778,
45220,
},
["Bolo de Chocolate Delicioso"] = {
43779,
},
["Teleporte para Transporte do Mestre"] = {
43781,
},
["Penetração de Feitiço 14"] = {
43782,
},
["Aparecimento do Guarda"] = {
43783,
},
["Teleporte para Mestre como Transporte"] = {
43784,
},
["Teleporte para Transporte do Lançador"] = {
43786,
},
["Errar Gancho de Escalada"] = {
43787,
43788,
},
["Viga de Escalada"] = {
43789,
364950,
364951,
364953,
364954,
},
["Visual da Sacola"] = {
43790,
92373,
},
["Acerto do Gancho de Escalada"] = {
43791,
},
["Base do Acerto do Gancho de Escalada"] = {
43792,
},
["Teleporte para Transporte do Alvo"] = {
43794,
43795,
},
["Kill Credit: Deliver Sack"] = {
43796,
43806,
},
["Teleportar para Alvo"] = {
43797,
43798,
79383,
102818,
222356,
222956,
226068,
231020,
233097,
256734,
},
["Cavaleiro Sem Cabeça Clímax – Corpo sai de Combate"] = {
43805,
},
["Barrica de Chopp da CervaFest"] = {
43808,
},
["Criar Cerveja da CervaFest"] = {
43809,
100967,
},
["Serpe Gélida"] = {
43810,
},
["Transformação do LR"] = {
43811,
},
["Purgar Controle de Veículo"] = {
43813,
48205,
48367,
48706,
49087,
50068,
},
["Evocar Alvo 1"] = {
43814,
},
["Evocar Alvo 2"] = {
43815,
},
["Patuá do Dessangrador"] = {
43816,
},
["Ataque Concentrado"] = {
43817,
46392,
107850,
107851,
116525,
116990,
206891,
212625,
},
["Patuá de Mojo Potente"] = {
43818,
},
["Lucidez"] = {
43819,
127380,
129041,
129044,
129045,
129050,
129051,
129052,
129053,
129054,
129069,
129070,
137247,
137288,
137323,
137326,
137331,
},
["Patuá do Mandingueiro"] = {
43820,
},
["Sangue de Troll"] = {
43821,
},
["Patuá do Defensor Enraivecido"] = {
43822,
},
["Pele Grossa"] = {
43823,
71633,
71639,
142107,
263926,
263934,
282605,
320380,
},
["Gélido Lamento"] = {
43827,
189001,
376213,
470122,
},
["Visual de Feixe de Dinamite"] = {
43828,
},
["Emote State Work (Sheathed)"] = {
43831,
},
["Skorn: Aura Guardiã de Skorn"] = {
43832,
},
["Aumentar Vida"] = {
43833,
218194,
},
["Criar Lasca d'Alma"] = {
43836,
},
["Martelo do Poder Íntegro"] = {
43846,
},
["Cosmético – Canalização de Pulsação de Bruma de Neve"] = {
43863,
},
["Blue Floating Rune Bunny: Snow Mist Pulse"] = {
43865,
},
["Blue Floating Rune Bunny: Rune Aura"] = {
43866,
},
["Blue Floating Rune Bunny: Channel"] = {
43867,
},
["Blue Floating Rune Bunny: Summon Bunny 02"] = {
43868,
},
["Você é um Zumbi!"] = {
43869,
322502,
},
["Acampamento Flagelo de Mur'gul: Campo de Força de Fogo Roxo"] = {
43870,
},
["Controle mental"] = {
43871,
43875,
106185,
},
["Raio do Flagelo"] = {
43872,
},
["Risada do Cavaleiro Sem Cabeça"] = {
43873,
},
["Acampamento Flagelo de Mur'gul: Campo de Força Arcano Roxo x3"] = {
43874,
},
["Desmontar de Carneiro"] = {
43876,
},
["Cavaleiro Sem Cabeça Clímax – Efeito Secundário AoMatar"] = {
43877,
},
["Controlador do Cristal do Flagelo"] = {
43878,
50133,
},
["Carneiro de Trabalho Rápido de Ramstein"] = {
43880,
},
["Cavaleiro Sem Cabeça – Risada do Cavaleiro"] = {
43881,
},
["Boneco de Controlador do Cristal do Flagelo"] = {
43882,
},
["Carneiro de Corrida de Aluguel"] = {
43883,
},
["Cavaleiro Sem Cabeça – Risada Maníaca, Maníaco, Atrasado 17"] = {
43884,
},
["Cavaleiro Sem Cabeça – Risada do Cavaleiro, Maníaco"] = {
43885,
},
["Cavaleiro Sem Cabeça – Risada Maníaca, Maníaco, Atrasado 9"] = {
43886,
},
["Steel Gate Relic Drop-Off Zone Buff"] = {
43889,
},
["Invisibilidade Máquina Voadora"] = {
43890,
},
["Drop-Off Periodic"] = {
43891,
},
["Steel Gate Drop Off Check"] = {
43892,
},
["Cavaleiro Sem Cabeça – Risada Maníaca, Maníaco, Atrasado 8"] = {
43893,
},
["Cavaleiro Sem Cabeça – Risada do Cavaleiro, Tom Baixo"] = {
43894,
},
["Veneno de Lídio"] = {
43895,
},
["Carneiro da CervaFest"] = {
43899,
50870,
},
["Carneiro da CervaFest Veloz"] = {
43900,
},
["Cavaleiro Sem Cabeça Visual de Vulto"] = {
43904,
},
["Pra Lá de Bagdá"] = {
43905,
},
["Como um sapo"] = {
43906,
},
["Folião da CervaFest – Elfo Sangrento"] = {
43907,
},
["Folião da CervaFest – Draenei"] = {
43908,
},
["Folião da CervaFest – Anão"] = {
43909,
44337,
},
["Folião da CervaFest – Gnomo"] = {
43910,
},
["Folião da CervaFest – Goblin"] = {
43911,
44003,
},
["Folião da CervaFest – Humano"] = {
43912,
},
["Folião da CervaFest – Elfo Noturno"] = {
43913,
},
["Folião da CervaFest – Orc"] = {
43914,
},
["Folião da CervaFest – Tauren"] = {
43915,
},
["Folião da CervaFest – Troll"] = {
43916,
},
["Folião da CervaFest – Morto-vivo"] = {
43917,
},
["Cosmético - Zul'Aman - Sedução Visual"] = {
43919,
},
["Empurrar Mojo"] = {
43923,
},
["Hipogrifo de Guerra Cenariano"] = {
43927,
},
["Cauterizar"] = {
43930,
60211,
86949,
87023,
99618,
105565,
105569,
106860,
106886,
106888,
106889,
108840,
109045,
147997,
160097,
174104,
175557,
175558,
175620,
175906,
179735,
284481,
374699,
423131,
1286444,
},
["Giro Decisivo"] = {
43935,
43936,
},
["Prece da Fortitude"] = {
43939,
},
["Vale Alterac - Captura da Mina"] = {
43941,
},
["Gritalhão da CervaFest Armadilha D"] = {
43942,
},
["Gritalhão da CervaFest Armadilha E"] = {
43943,
},
["Você é um...! (Efeitos1)"] = {
43945,
},
["Morder!"] = {
43948,
322503,
333412,
},
["Guinada!"] = {
43949,
55743,
322779,
342745,
},
["Vômito!"] = {
43950,
43953,
43954,
48318,
51230,
323158,
323160,
},
["Esmaga-osso"] = {
43951,
43952,
377098,
377101,
377103,
},
["Aura Enraizadora"] = {
43956,
},
["Você está infectado!"] = {
43958,
},
["Evocar Fecundador Amani'shi"] = {
43962,
45340,
},
["Ignóbil!"] = {
43963,
},
["Você é um...!"] = {
43964,
43966,
43967,
43968,
},
["Patuá de Penas"] = {
43969,
},
["Infectar!"] = {
43974,
48953,
322500,
333394,
},
["Trocar Visão"] = {
43975,
43980,
},
["Lança-arpão Vraikal"] = {
43976,
43977,
44216,
44217,
},
["Crédito de Missão Pena-de-aço"] = {
43984,
},
["Arpão Abrasador"] = {
43986,
43990,
44213,
44214,
49727,
49728,
49756,
},
["Conjurar Mesa de Refeição"] = {
43987,
120053,
120054,
120055,
120056,
167145,
309495,
309497,
309499,
309500,
309501,
459085,
1284108,
},
["Equipe de Montagem da CervaFest – Goblin"] = {
43992,
},
["Morte por Gnomos Vodu"] = {
43995,
98275,
138941,
},
["Lança Abrasadora"] = {
43997,
43998,
44282,
44283,
},
["Cavaleiro Sem Cabeça – Risada Maníaca, Maníaco, outro, Atrasado 17"] = {
44000,
},
["Penetração de Feitiço Aumentada 35"] = {
44001,
},
["Usando Lança-arpão Vraikal"] = {
44002,
},
["Folião da CervaFest – Goblina"] = {
44004,
},
["Apanhador de Estrelas"] = {
44010,
},
["Jogar"] = {
44012,
221364,
361739,
369316,
369323,
369325,
369326,
369961,
370495,
370705,
371996,
372364,
374584,
374639,
385265,
385320,
385321,
385324,
391864,
393249,
398891,
398892,
398897,
398991,
399004,
399007,
399013,
399014,
399028,
399029,
413144,
421762,
421767,
1213351,
1213702,
1216973,
1219208,
1264215,
},
["Bola Aterrissa"] = {
44013,
},
["Bola Quica"] = {
44014,
},
["Pegar Bola"] = {
44015,
},
["Tem Cabeça de Abóbora"] = {
44016,
},
["Reação de Força do Mar Norte"] = {
44017,
},
["Disfarce de Pirata"] = {
44018,
},
["Tem a Bola"] = {
44021,
},
["Rastrear Lançamento"] = {
44022,
},
["Lançamento Curto"] = {
44023,
},
["Passe Longo"] = {
44024,
},
["Alvo de Arremesso (visual)"] = {
44025,
},
["Remover Seleção de Alvo de Monstro"] = {
44026,
},
["Lançamento Longo"] = {
44027,
},
["Alvo de Arremesso"] = {
44028,
},
["Retornar para o Reino Espiritual"] = {
44035,
},
["Fortitude Tremenda"] = {
44055,
55915,
55917,
67596,
84960,
92223,
99714,
99737,
102438,
105144,
126697,
137211,
144129,
},
["Aplicar Hotfix em Mim 010"] = {
44056,
},
["Aplicar Hotfix em Mim 001"] = {
44057,
},
["Aplicar Hotfix em Mim 002"] = {
44058,
},
["Aplicar Hotfix em Mim 003"] = {
44059,
},
["Player Farm - Tutorial Complete Criteria Fix"] = {
44060,
},
["Aplicar Hotfix em Mim 005"] = {
44061,
},
["Aplicar Hotfix em Mim 006"] = {
44062,
},
["Aplicar Hotfix em Mim 007"] = {
44063,
},
["Aplicar Hotfix em Mim 008"] = {
44064,
},
["Aplicar Hotfix em Mim 009"] = {
44065,
},
["Corrida de Revezamento – Possui Barril Portátil"] = {
44066,
},
["Marca do Fornecedor"] = {
44067,
},
["Marca do Acampamento"] = {
44068,
},
["Ver Marca do Fornecedor"] = {
44069,
},
["Ver Marca do Acampamento"] = {
44070,
},
["Teleporte: Instância Zul'Aman"] = {
44080,
},
["Portal de Regresso"] = {
44082,
},
["X"] = {
44084,
},
["Y"] = {
44085,
},
["Z"] = {
44086,
},
["MapID"] = {
44087,
},
["Teleporte: Posicionar Portal de Regresso"] = {
44088,
},
["Efeito de Portal: Altaforja"] = {
44089,
},
["Arpão Vraikal MC"] = {
44091,
44092,
44093,
44095,
44126,
44127,
44128,
44129,
},
["Folião da CervaFest – Anão Bêbado"] = {
44094,
},
["Folião da CervaFest – Goblin Bêbado"] = {
44096,
},
["\"Bem Alimentado\""] = {
44097,
44098,
44099,
44100,
44101,
44102,
44104,
44105,
44106,
69559,
},
["Bebida da CervaFest"] = {
44107,
44109,
44110,
44111,
44112,
44113,
44114,
44115,
44116,
65363,
69560,
69561,
419309,
},
["Evocar Destino da Irmã"] = {
44108,
},
["Plantando Estandarte da Aliança"] = {
44117,
},
["Encantamento de Molde - Braçadeiras"] = {
44119,
},
["Punhos da Fúria Arcana"] = {
44120,
},
["Drenar Chacra"] = {
44121,
},
["Essência Cósmica Inferior"] = {
44122,
},
["Essência Cósmica Maior"] = {
44123,
},
["Dominação da Aliança"] = {
44124,
},
["Arco"] = {
44125,
193466,
197431,
197434,
264135,
264138,
264151,
264162,
264163,
267792,
1215002,
},
["Totem de Elemental da Terra"] = {
44130,
73903,
},
["Drenar Poder"] = {
44131,
44132,
52884,
54314,
54315,
59354,
59355,
89840,
241009,
272149,
272186,
272312,
272445,
309607,
317740,
362205,
1214022,
1215376,
1215382,
1215541,
1241720,
1270267,
},
["Surfando Arpão"] = {
44140,
},
["Estado Flamejante"] = {
44143,
},
["Montar em Arpão"] = {
44145,
44149,
44162,
44165,
44215,
44247,
},
["Fogo"] = {
44146,
103795,
142950,
151467,
155860,
169011,
177849,
181568,
181569,
186242,
189518,
198744,
203648,
219835,
227600,
247451,
255781,
255782,
260294,
260305,
261845,
262993,
268332,
269441,
274548,
280932,
287493,
290631,
297914,
304483,
305353,
319497,
324283,
350641,
389118,
394527,
394531,
394532,
417252,
424439,
424440,
428597,
440928,
441018,
454734,
457552,
463244,
1216265,
1226014,
1226017,
1239503,
1247683,
1256136,
1304362,
1306242,
},
["Reflexão Flamejante"] = {
44147,
44148,
},
["Máquina Voadora Turbocarregada"] = {
44151,
44157,
},
["Enfeitiçar Gigante de Pedra"] = {
44152,
},
["Máquina Voadora"] = {
44153,
44155,
401638,
415693,
415766,
},
["Pring Master"] = {
44156,
},
["Set Reflection ID"] = {
44160,
},
["Evocar Espelho Refletor"] = {
44161,
},
["Refeição"] = {
44166,
57070,
57085,
57096,
57098,
57101,
57106,
57110,
57138,
57285,
57287,
57289,
57292,
57324,
57326,
57328,
57331,
57333,
57335,
57338,
57341,
57343,
57344,
57354,
57355,
57357,
57359,
57362,
57364,
57366,
57370,
57372,
57398,
58067,
58467,
58477,
58503,
58648,
59227,
61828,
62351,
64354,
66622,
84353,
92726,
92738,
92798,
92801,
92804,
95197,
104261,
104263,
104266,
104284,
104285,
104286,
104287,
104288,
104289,
104290,
104291,
104292,
104293,
104294,
104295,
104296,
124238,
124239,
124240,
124241,
124242,
124243,
124244,
124245,
124246,
124247,
124248,
124249,
124250,
125073,
125074,
125103,
125105,
125107,
125109,
125114,
125116,
128701,
130359,
130360,
130361,
130362,
130363,
130364,
130365,
130366,
130367,
130368,
130369,
130370,
130371,
130372,
131829,
142273,
142281,
142287,
145266,
145267,
145300,
145301,
145302,
145303,
148720,
148727,
148744,
148745,
148747,
148749,
160506,
160723,
160725,
160727,
160777,
160794,
160828,
160830,
160840,
160846,
160865,
160867,
160869,
160872,
160877,
160879,
160880,
160881,
160884,
160887,
160890,
160894,
160896,
160898,
160901,
160903,
167152,
174061,
174072,
174073,
174074,
174075,
174303,
174304,
174305,
174306,
174307,
174665,
177934,
180751,
180752,
180753,
180754,
180755,
180756,
188536,
188841,
192006,
193397,
201213,
201329,
201331,
201333,
201335,
201349,
225607,
225608,
225609,
225610,
225611,
225613,
225614,
225615,
225616,
225617,
225619,
230058,
232419,
232493,
232494,
257409,
257411,
257414,
257417,
257419,
257421,
257423,
257425,
272818,
286124,
288073,
288076,
294361,
296453,
297042,
297043,
297044,
297045,
297050,
308431,
308435,
308475,
308489,
308505,
308507,
308510,
308515,
308521,
308526,
382218,
382221,
382222,
382223,
382224,
382225,
382226,
382227,
382228,
382229,
382237,
382239,
382240,
382241,
382242,
382243,
382250,
382252,
382312,
382421,
382422,
383202,
398453,
403012,
426000,
454087,
454093,
454095,
454149,
454495,
455318,
455368,
456405,
456409,
456968,
457136,
457282,
457286,
457287,
457288,
457289,
457290,
457291,
457292,
457293,
457294,
457295,
457296,
457297,
457298,
457299,
457300,
457303,
461815,
467270,
473166,
1217216,
1219187,
1227060,
1232068,
1232070,
1232246,
1232249,
1232250,
1232251,
1232252,
1232253,
1232256,
1232257,
1232481,
1232483,
1232484,
1232485,
1232486,
1232487,
1232488,
1232489,
1232901,
1232902,
1232903,
1232905,
1232906,
1232907,
1232908,
1232909,
1232910,
1232913,
1232914,
1232915,
1232916,
1232917,
1232919,
1232920,
1232921,
1232925,
1232926,
1232927,
1232928,
1259662,
1269305,
1280485,
1283374,
1305158,
},
["Visual de Montar em Arpão"] = {
44167,
},
["Marca de Arpão"] = {
44179,
},
["Aboborado!"] = {
44185,
44212,
},
["Aparência do PNJ de Fofoca – Todos, CervaFest"] = {
44186,
},
["Salva de Arpões"] = {
44187,
},
["Lançar Arpão"] = {
44188,
48642,
51368,
292968,
298490,
298493,
},
["Modelo de Bônus do Feriado"] = {
44193,
},
["Retirada da Máquina Toupeira"] = {
44204,
},
["Efeito da Retirada da Máquina Toupeira"] = {
44210,
},
["Lapso Gravitacional – Teleporte Central"] = {
44218,
},
["Interruptor de Alma do Prisioneiro de Gjalerbron"] = {
44229,
},
["Evocar Lanterna de Abóbora Grande"] = {
44231,
},
["Eliminar Voo"] = {
44232,
},
["Retorno de Poder"] = {
44233,
47109,
},
["Cavaleiro Sem Cabeça Clímax – Visual de Cabeça (outro)"] = {
44241,
},
["Despojar Lanterna de Abóbora Grande"] = {
44242,
},
["Tem Lanterna de Abóbora Grande DESPOJOS"] = {
44245,
},
["Tem Lanterna de Abóbora Grande SAQUEADA"] = {
44246,
},
["Base do Balanço de Corda"] = {
44248,
},
["Balanço de Corda"] = {
44249,
169310,
},
["Tubo de Respiração"] = {
44250,
44258,
44270,
50002,
50003,
},
["Visual Periódico do Raio de Lapso Gravitacional"] = {
44251,
},
["Boia"] = {
44253,
208890,
281247,
1298521,
},
["Cavaleiro Sem Cabeça – Evocar Lanterna de Abóbora Grande, Míssil"] = {
44255,
},
["Ping de Capacete de Mergulho"] = {
44259,
44260,
},
["Gigantes adormecidos: Efeito do Bastão do Despertar"] = {
44261,
},
["CervaFest – Criar Carneiro da Corrida de Colheita"] = {
44262,
},
["Esfera Arcana Passiva"] = {
44263,
105216,
},
["Esfera Arcana"] = {
44264,
90698,
170352,
170354,
170355,
},
["Evocar Esfera Arcana"] = {
44265,
90700,
105240,
},
["Remendar"] = {
44274,
1225992,
1232549,
},
["Ovelha Muito Explosiva"] = {
44276,
},
["Ovelha Altamente Explosiva"] = {
44279,
},
["Táxi para Liga dos Exploradores"] = {
44280,
},
["Corda"] = {
44284,
69701,
69702,
72687,
167927,
167928,
171135,
171935,
208176,
247028,
248882,
250704,
252051,
255794,
259499,
272766,
278172,
285021,
285029,
285031,
301627,
301633,
421490,
421492,
464516,
1233231,
1256548,
1256572,
},
["Raízes Enredantes Aprimoradas"] = {
44293,
},
["Choques Aprimorados"] = {
44295,
},
["Grito Psíquico Aprimorado"] = {
44297,
196699,
},
["Palavra Sombria Aprimorada: Morte"] = {
44298,
},
["Totem de Aterramento Aprimorado"] = {
44299,
},
["Golpe do Cruzado Aprimorado"] = {
44300,
383254,
},
["Redução da Recarga Global do Lampejo"] = {
44301,
},
["Redução de Spam de Tempo de Lançamento da Bomba Nuclear"] = {
44302,
},
["Trenó de Cães"] = {
44303,
},
["Base de Corda de Trenó de Cães"] = {
44304,
},
["Você é um...! (Efeitos2)"] = {
44305,
},
["Evocação de Worg de Trenó de Cães"] = {
44306,
},
["Pieguice!"] = {
44307,
},
["Corda de Trenó de Cães"] = {
44308,
},
["Controlar Trenó de Cães"] = {
44309,
},
["Quest – LAB – Generic Short Range Flavor Ping"] = {
44310,
},
["Cabeça do Cavaleiro Invisível"] = {
44312,
},
["Mordida Devastadora"] = {
44313,
},
["Explosão Vil"] = {
44314,
158260,
179623,
179662,
180432,
182290,
189075,
191101,
192342,
197222,
200600,
217013,
226018,
226491,
229330,
233542,
237742,
239580,
240120,
241295,
250268,
250899,
386609,
1216572,
1289665,
},
["Vai Chamar o Hugo"] = {
44315,
},
["Draco Etéreo Impiedoso"] = {
44317,
44744,
},
["Raiva de Mana"] = {
44320,
44321,
204337,
},
["Evocar Energia Pura"] = {
44322,
46154,
46159,
},
["Caça com Falcão"] = {
44323,
44325,
44327,
44407,
44408,
44412,
44419,
44420,
50019,
},
["Saltar"] = {
44324,
47018,
71809,
71811,
72431,
81973,
81976,
81982,
82929,
86215,
86859,
101083,
107214,
116572,
143448,
149418,
149419,
154052,
163036,
164103,
190857,
190862,
198211,
199132,
200948,
200972,
213699,
213701,
218382,
218584,
220985,
238661,
238662,
245833,
246042,
248225,
265670,
267058,
267059,
267380,
268761,
268767,
268775,
268777,
274956,
285736,
320569,
347550,
393105,
393107,
393116,
393248,
393470,
393471,
393519,
431092,
1247082,
1247130,
1256899,
1256900,
1256901,
1256914,
1257818,
1257819,
1257820,
1257821,
1258158,
1258169,
1258170,
1258171,
1258172,
1269907,
1269913,
1269947,
},
["Pura Energia Passivo"] = {
44326,
},
["Retorno de Energia"] = {
44328,
44335,
44339,
},
["Boneco de Cristal Vil"] = {
44329,
},
["Aparo Senta"] = {
44330,
},
["Pedras Soltas"] = {
44331,
},
["Folião da CervaFest – Anã"] = {
44338,
},
["Seta de Energia"] = {
44342,
},
["Estado Arcano"] = {
44347,
},
["Ímpeto Aleatório Periódico"] = {
44350,
},
["Kyle Radue Táxi"] = {
44351,
},
["Visual de Cristal Vil"] = {
44355,
},
["Desmontar de Carneiro – Missão"] = {
44358,
},
["Aljava de Mil Penas"] = {
44359,
},
["Aura de Chicote de Corrida"] = {
44360,
},
["Enfrente-me!"] = {
44361,
},
["Face StringID – Facing Bunny"] = {
44362,
},
["Alimentando Falcão das Rochas"] = {
44363,
},
["Espoleta Falcão das Rochas"] = {
44364,
},
["Howling Fjord – Quest – Predator Dummy – LAB"] = {
44365,
},
["Fiorde Uivante – Missão, Boneco Predador Periódico"] = {
44366,
},
["Predator Pursuit Dummy"] = {
44367,
},
["Brewfest - Daily - Relay Race Accept - QUEST - DND"] = {
44368,
},
["Paquiderminho Rosado"] = {
44369,
},
["Chamado de Elekk Rosa"] = {
44370,
},
["CervaFest – Criar Carneiro da Corrida de Colheita (próprio)"] = {
44371,
},
["Equipe de Montagem da CervaFest – Anão"] = {
44372,
},
["Cristal Vil Cosmético"] = {
44374,
},
["Influenciar Dragonetinho"] = {
44375,
},
["Colocar Sinalizador"] = {
44381,
},
["Explosão de Canhão de Fogo"] = {
44382,
},
["Aura de Alerta do Gigante de Tempestade"] = {
44385,
},
["Som de Alerta do Gigante de Tempestade"] = {
44386,
},
["Emboscada Esfola-dragão"] = {
44387,
},
["Robô de Reparos em Campo 110G"] = {
44389,
44391,
},
["Explosão do Disparo Ígneo"] = {
44392,
},
["Infusão de Energia"] = {
44406,
467068,
467098,
},
["Cavaleiro Sem Cabeça – Acabou de Saquear Barril de Água"] = {
44410,
},
["Raio Cúbico"] = {
44411,
},
["Apagão"] = {
44415,
86673,
86788,
86825,
91202,
105065,
118261,
134112,
287712,
295992,
361399,
368662,
386532,
418566,
1313630,
},
["Catar"] = {
44422,
},
["Voar Alto"] = {
44423,
50024,
50325,
54170,
56712,
98027,
99321,
100957,
266954,
267153,
283677,
342977,
344995,
367961,
369536,
373646,
381322,
381437,
381553,
393513,
423066,
430747,
430833,
441313,
1259709,
},
["Fuga"] = {
44424,
144481,
144509,
174631,
178120,
178124,
178126,
178128,
234559,
244444,
246787,
279332,
320359,
323322,
329126,
373985,
397704,
399304,
400134,
423809,
428451,
428454,
428458,
432012,
1218691,
1248184,
1254830,
},
["Explosão Zumbi!"] = {
44426,
56528,
322781,
},
["Festival da Lua Cluster Credit Marker"] = {
44429,
},
["Festival da Lua Foguete Credit Marker"] = {
44430,
},
["Estado de Base Cúbico"] = {
44432,
},
["Evocar Vassouras e Esfregões"] = {
44433,
},
["Explosão Cúbica"] = {
44434,
},
["Sabão milagroso: Pirata Bêbado do Mar Norte Joga Garrafa"] = {
44435,
},
["Ovo Recolhido"] = {
44437,
},
["Sopa de Cavacorne"] = {
44438,
},
["Operador de Lançamento Livre de Ignimpacto"] = {
44448,
},
["Peixe-do-recife Delicioso"] = {
44454,
},
["Caminhos do coração: Efeito de Script de Lançamento Reverso de Personagem"] = {
44455,
},
["Caminhos do coração: Evocar Leão-do-recife Atraído"] = {
44456,
},
["Hozzer se Alimenta"] = {
44458,
},
["Amor Verdadeiro"] = {
44460,
228233,
},
["Caminhos do coração: Lançar Missão Cumprida no Mestre"] = {
44462,
},
["Caminhos do coração: Missão Cumprida"] = {
44463,
},
["Constructo da Runa Férrea"] = {
44464,
44465,
44553,
44554,
44564,
44565,
44602,
44603,
44685,
49984,
49985,
49986,
49988,
49989,
49990,
49991,
49992,
},
["Evocar Cubo de Energia do Éter (Solo)"] = {
44466,
},
["Poção de Recuperação do Mergulhador"] = {
44467,
},
["Impacto do Solo de Nuvem de Poeira"] = {
44468,
283149,
427193,
},
["Rainha Angerboda: Raio de Alma"] = {
44473,
},
["Campo de Atenuação Mágica"] = {
44475,
456680,
},
["Lançamento de Glaive"] = {
44478,
46028,
49481,
66456,
67034,
77743,
214162,
225945,
255423,
272037,
272038,
279721,
279722,
280460,
282853,
282854,
420746,
1215168,
},
["Selo da Ira"] = {
44480,
44481,
45095,
45096,
46030,
46031,
386901,
386905,
386911,
},
["Julgamento da Ira"] = {
44482,
45337,
46033,
},
["Potente de Vida"] = {
44492,
},
["Salto do Foguete"] = {
44498,
44608,
44626,
44687,
48030,
69070,
142512,
143312,
177632,
177633,
185366,
257764,
326799,
326804,
408034,
465996,
1216202,
1221050,
},
["Iron Rune Construct Credit 01"] = {
44499,
},
["Holiday - Brewfest - Daily - Relay Race - Create Tickets - DND"] = {
44501,
},
["Visual de Voo do Constructo da Runa Férrea"] = {
44502,
},
["Bola de Fogo Ignóbil"] = {
44503,
},
["Seta de Gelo Ignóbil"] = {
44504,
},
["Beber Infusão Vil"] = {
44505,
},
["Coletador"] = {
44506,
44507,
},
["Excepcional de Versatilidade"] = {
44510,
74231,
74237,
},
["Escola de Feitiços"] = {
44511,
},
["Criar Lingotes de Ferro Negro"] = {
44512,
},
["Maior de Ataque"] = {
44513,
44575,
60763,
},
["Evocar Diabrete Gumélion"] = {
44517,
48320,
},
["Armadura Vil"] = {
44520,
44977,
79954,
104938,
165735,
386124,
387846,
387847,
418611,
1257302,
},
["Preparação"] = {
44521,
422072,
460020,
1277933,
},
["Quebragelo"] = {
44524,
44525,
392950,
1285778,
},
["Odiar Monstro (Treino) (30 s)"] = {
44526,
},
["Odiar Monstro (Parceiro de Treino) (30 s)"] = {
44527,
},
["Maior de Fortitude"] = {
44528,
},
["Punhalada Ignóbil"] = {
44533,
},
["Golpe Ignóbil"] = {
44534,
},
["Raio Vil"] = {
44536,
44537,
46048,
46049,
46478,
46479,
46480,
66493,
66494,
66519,
66528,
67888,
102361,
180262,
181188,
181190,
181193,
181266,
183271,
183272,
183273,
184436,
184439,
185127,
193738,
193739,
193740,
218338,
218940,
229121,
229122,
229359,
229360,
231526,
239953,
243233,
247439,
247442,
248700,
248769,
1214650,
},
["Álcool de Ferro Negro"] = {
44540,
},
["Escaldado"] = {
44541,
},
["Mergulho da Águia"] = {
44542,
44732,
97315,
},
["Dedos Glaciais"] = {
44544,
112965,
126084,
},
["Abraço Mortal"] = {
44547,
},
["Coletar Dados"] = {
44550,
44610,
},
["Collect Data Credit"] = {
44551,
44611,
},
["Excepcional de Intelecto"] = {
44555,
},
["Blefe"] = {
44562,
44609,
},
["Bluff Quest Credit"] = {
44563,
44569,
},
["Cosmético de Energia Vil"] = {
44574,
},
["Guardavida"] = {
44576,
44578,
},
["Menor de Poder"] = {
44582,
},
["Maior de Vitalidade"] = {
44584,
},
["Armadura Excepcional"] = {
44588,
},
["Superior de Esquiva"] = {
44591,
74229,
},
["Excepcional de Poder Mágico"] = {
44592,
44629,
},
["Flagelicida"] = {
44595,
1226491,
1239184,
1239197,
1239201,
1239205,
1259089,
},
["Injetar Veneno"] = {
44599,
46046,
237254,
},
["Veneno Injetado"] = {
44600,
46047,
},
["Brewfest - Relay Race - Intro - Assign Kill Credit"] = {
44601,
},
["Encantamento de Aceleração de Feitiço"] = {
44604,
},
["Aceleração de Feitiço"] = {
44605,
},
["Trilhagelo"] = {
44615,
60623,
},
["Controle de Voo"] = {
44617,
44618,
44619,
44620,
44641,
44642,
},
["Matador de Gigantes"] = {
44621,
},
["Superatributos"] = {
44623,
44624,
114524,
},
["Homem de Armas"] = {
44625,
},
["+4 Para Todos os Atributos"] = {
44627,
},
["Maior de Selvageria"] = {
44630,
},
["Excepcional de Agilidade"] = {
44633,
},
["Maior de Poder Mágico"] = {
44635,
62948,
},
["Reputação e Linguagem"] = {
44643,
},
["Aura da Runa Férrea"] = {
44652,
44653,
},
["Elekk Dispersion Ray - Kill Credit"] = {
44654,
},
["Flying Reindeer"] = {
44655,
},
["Anão de Ferro Investigando"] = {
44656,
},
["Destruir Todos os Espíritos"] = {
44659,
},
["Transformação de Kalecgos em Kalec"] = {
44670,
},
["Camera Shake (No Sound)"] = {
44681,
136286,
136289,
},
["Delicate Sound of Thunder Credit"] = {
44682,
},
["Decolar"] = {
44686,
61516,
98737,
139021,
139022,
169803,
195526,
195547,
207186,
282205,
287441,
301177,
320520,
320768,
320783,
320819,
320821,
334750,
351306,
352152,
352167,
352171,
352175,
352192,
352484,
352698,
354238,
354319,
374763,
383363,
384752,
404191,
421909,
427706,
461107,
466827,
469194,
1227919,
1243349,
},
["Falha de Sistema"] = {
44688,
44741,
},
["Relay Race Accept Hidden Debuff - DND"] = {
44689,
},
["Base da Sobrecarga Elétrica"] = {
44735,
},
["Efeito de Salto do Foguete"] = {
44737,
},
["Headless Horseman Shade Duration (DND)"] = {
44738,
},
["Colocar Estandarte de Kael"] = {
44740,
},
["Hallow's End Candy, Female (DND)"] = {
44742,
},
["Hallow's End Candy, Male (DND)"] = {
44743,
},
["Trator de Cristal"] = {
44749,
},
["Visual de Transformação (Grande)"] = {
44750,
},
["Teste Crânio de Dragão"] = {
44754,
},
["Flocos de Neve"] = {
44755,
},
["Tremer Câmera - Med"] = {
44762,
},
["Reforço para Luvas"] = {
44769,
44770,
},
["Cor do Vértice: Amarelo"] = {
44772,
},
["Vórtice Vermelho Escuro"] = {
44773,
},
["Cor do Vértice: Marrom"] = {
44774,
},
["Evocar Super Protodraco"] = {
44775,
},
["Relâmpago Mortal"] = {
44776,
},
["Silencioso e Mortal"] = {
44777,
},
["Prisão de Isuldof"] = {
44778,
},
["Aura de Korf"] = {
44784,
},
["Aura de Fengir"] = {
44785,
},
["Aura de Rodin"] = {
44786,
},
["Raio de Rodin (Cabeça)"] = {
44787,
},
["Raio de Rodin (Torso)"] = {
44788,
},
["Raio de Rodin (Mão E.)"] = {
44789,
},
["Raio de Rodin (Base)"] = {
44790,
},
["Raio de Rodin (Mão D.)"] = {
44791,
},
["Chamado dos Kvaldir"] = {
44792,
},
["Diamante Fogocéu Caótico"] = {
44794,
},
["Efeito Crítico aumentado em 3%"] = {
44797,
},
["Lançar Bola"] = {
44798,
110557,
110558,
110559,
110576,
110577,
110579,
188393,
191266,
191274,
191278,
191317,
191429,
191430,
253418,
266135,
366940,
366950,
366951,
366953,
376310,
388323,
396322,
408121,
465265,
465274,
465277,
465301,
465306,
465308,
473390,
1276702,
1277120,
1277128,
},
["Visual Demoníaco"] = {
44800,
},
["Invisibilidade Espectral"] = {
44801,
},
["Cone do Gatilho Genérico 7"] = {
44804,
},
["Raiva Enlouquecida"] = {
44806,
44807,
},
["Raio do Cristal Verde"] = {
44808,
},
["Reino Espectral"] = {
44811,
44845,
44852,
46021,
},
["Consumir Carneiro"] = {
44812,
},
["Comendo"] = {
44813,
87351,
161715,
215357,
217242,
255474,
255477,
255481,
255778,
255779,
255859,
256394,
263160,
263834,
265362,
267585,
267840,
269655,
270678,
272045,
274636,
274639,
295751,
311325,
315112,
316844,
333793,
344208,
405450,
411802,
411803,
427853,
427856,
444653,
455289,
1309724,
},
["Coração Congelado de Isuldof"] = {
44814,
},
["Lançar Bala"] = {
44817,
},
["Pegar Bala"] = {
44818,
},
["Odiar Monstro (Parceiro de Treino) (>30% dos pontos de vida)"] = {
44819,
},
["Odiar Monstro (Treino) (<30%)"] = {
44820,
},
["Bola Quica na Cabeça do Jogador"] = {
44821,
},
["Rena Voadora"] = {
44824,
44825,
44827,
},
["Fúria da Tempestade"] = {
44826,
55461,
55462,
56277,
62702,
75945,
76232,
88132,
95723,
157375,
157382,
157384,
204450,
255740,
269005,
334175,
382098,
396006,
449100,
1239375,
},
["Crescimento Automático"] = {
44834,
62559,
77354,
139217,
179049,
},
["Interromper Mutilar"] = {
44835,
},
["Caindo"] = {
44848,
170942,
170947,
256852,
},
["Agarrar Bola de Neve"] = {
44849,
},
["Crescimento automático + Aceleração"] = {
44850,
69020,
},
["Crescimento Acelerado"] = {
44851,
369920,
},
["Fora de Fase"] = {
44855,
},
["Dispositivo de Alteração de Fase de Bash'ir"] = {
44856,
},
["Spray de Bola de Neve"] = {
44857,
},
["Canalizar Sangrevil"] = {
44864,
46319,
65427,
},
["Impacto Espectral"] = {
44866,
44869,
46648,
85536,
246442,
},
["Exaustão Espectral"] = {
44867,
},
["Raio Mestre do Portal do Áugure"] = {
44868,
},
["Efeito de Portal: Ilha Nascente do Sol"] = {
44870,
},
["Ilha Nascente do Sol Célula de Mana para Raio do Portal"] = {
44871,
},
["Anel Flamejante"] = {
44873,
44874,
46842,
},
["Captura Completa de Raptor"] = {
44875,
},
["Forçar Lançamento - Efeito de Portal: Ilha Nascente do Sol"] = {
44876,
},
["Mestre da Tocha Viva"] = {
44877,
},
["Tocha Viva"] = {
44879,
},
["Tocha Viva Cosmética"] = {
44880,
},
["Encantar Assolador"] = {
44881,
},
["Estado de Encantamento do Assolador do Espinho Afiado"] = {
44882,
},
["Encapsular"] = {
44883,
45063,
45661,
45662,
45665,
},
["Pré-visual de Evocar Brasavil"] = {
44885,
46350,
},
["Cajado da Fúria da Tempestade"] = {
44886,
},
["Chuva"] = {
44933,
381489,
},
["Marcação de Missão do Portal da Nascente do Sol"] = {
44934,
},
["Expor Raiz Espinhosa"] = {
44935,
},
["Quest – Fel Siphon Dummy"] = {
44936,
},
["Sifão Vil"] = {
44937,
133588,
212673,
217104,
220144,
240952,
1289901,
},
["Ataque com Pedregulho"] = {
44938,
44946,
44965,
44966,
58858,
},
["Ataque do Canhão"] = {
44939,
45008,
52541,
},
["[DNT] Lovely Fireworks"] = {
44940,
},
["Evocar Raiz Espinhosa"] = {
44941,
},
["Colocar Bandeira Pirata"] = {
44942,
},
["Quest – Living Flare – Unstable"] = {
44943,
},
["Sinalizador Vil"] = {
44944,
169338,
175487,
175488,
175489,
},
["Vulto Evanescente"] = {
44945,
},
["Quest – Living Flare – Credit"] = {
44947,
},
["Quest – Living Flare Detonator"] = {
44948,
},
["Redemoinho com a Mão Secundária"] = {
44949,
199851,
347362,
385234,
},
["Roupas Verdes de Inverno"] = {
44950,
},
["Botas de Inverno"] = {
44953,
},
["Roupas Vermelhas de Inverno"] = {
44958,
},
["Raio do Vínculo de Almas"] = {
44963,
},
["Fogo de Ataque com Pedregulho"] = {
44967,
},
["Missão - Diária de Nascente do Sol - Crédito de Proteção de Cristal"] = {
44969,
},
["Kit de Armadura de Couro Nodoso Pesado"] = {
44970,
},
["Aceleração de Arco Lendário"] = {
44972,
},
["Ativar Proteção de Cristal"] = {
44981,
},
["Capacitor Quebrado"] = {
44986,
},
["Descarga do Capacitor"] = {
44993,
52494,
136668,
295168,
295169,
295170,
295182,
295183,
295225,
295226,
295228,
295229,
295396,
295397,
295398,
295399,
299102,
300606,
314684,
1215417,
},
["Autoconserto"] = {
44994,
64383,
},
["Convertendo Sentinela"] = {
44997,
},
["Autodano"] = {
44998,
},
["Evocar Sentinela Convertida"] = {
44999,
},
["Efeito de Consertar"] = {
45000,
},
["Enviar Ping para Sentinela Convertida"] = {
45005,
},
["Converted Sentry Credit"] = {
45009,
},
["Impacto Protetor"] = {
45012,
45076,
},
["Ataque do Canhãozão"] = {
45013,
},
["Sobrecarga do Capacitor"] = {
45014,
},
["Bebida Festiva"] = {
45019,
45020,
},
["Sidra de Maçã Quente"] = {
45022,
},
["Consumição Vil"] = {
45023,
222958,
223056,
223064,
},
["Golpe Corruptor"] = {
45029,
},
["Empalar Emissário"] = {
45030,
},
["Maldição da Agonia Irrestrita"] = {
45032,
45034,
45050,
45083,
45084,
45085,
},
["Transformação Abissal"] = {
45033,
},
["Criar Flocos de Neve"] = {
45036,
},
["Teleportador da Legião"] = {
45038,
418557,
},
["Transe de Batalha"] = {
45040,
148561,
213857,
213858,
280748,
342139,
1262232,
1262233,
1279777,
},
["Percepção Combatente"] = {
45041,
74002,
},
["Círculo de Poder"] = {
45042,
45043,
161333,
161547,
},
["Poder Ilimitado"] = {
45044,
190922,
190923,
260895,
272737,
454391,
454394,
},
["Espoleta do Ataque do Canhãozão"] = {
45045,
},
["Chamas da Perdição"] = {
45046,
},
["Poção do Alquimista Louco"] = {
45051,
45061,
53750,
53895,
},
["Desdém"] = {
45053,
45354,
},
["Aumentar Dor"] = {
45054,
},
["Substituição da Facção do Robô do Feriado"] = {
45056,
},
["Manobras Evasivas"] = {
45057,
45058,
50240,
74160,
373549,
377067,
457533,
1251526,
},
["Recipiente dos Naarus"] = {
45059,
45064,
},
["Visual de Brasavil"] = {
45068,
},
["Evocar Brasavil"] = {
45069,
},
["Butim de Sorlof"] = {
45070,
},
["Missão - Diária da Nascente do Sol - Passagem de Bombardeio da Trilha da Morte"] = {
45071,
},
["Cargas Arcanas"] = {
45072,
},
["Quirosporinho"] = {
45082,
1268686,
},
["Efeito de Aura de Exaltado pela Ofensiva Sol Partido"] = {
45086,
},
["Aura de Exaltado pela Ofensiva Sol Partido"] = {
45087,
},
["Emissary of Hate Credit"] = {
45088,
},
["Emissary of Despair Credit"] = {
45089,
},
["Emissary of Dread Credit"] = {
45090,
},
["Facção, Treino"] = {
45091,
},
["Sombrinha Romântica"] = {
45093,
},
["Piquenique Romântico"] = {
45094,
45102,
45123,
},
["Algibeira do Coureiro"] = {
45100,
},
["Flecha Flamejante"] = {
45101,
54381,
54897,
55417,
64439,
74944,
82708,
99058,
111700,
111717,
111761,
120512,
120524,
126304,
128913,
135650,
167230,
167699,
224682,
224683,
224684,
254374,
254734,
1225864,
1225865,
1226280,
1226281,
1226621,
},
["Feriado - O Amor Está no Ar - Periódico da Refeição do Piquenique Romântico"] = {
45103,
},
["Justa"] = {
45105,
},
["Combate Final: Goc Crédito pela Morte"] = {
45106,
},
["Orbe de Controle de Murloc"] = {
45109,
},
["Escravos Guelraverde Libertados"] = {
45110,
},
["Missão - Diária da Nascente do Sol - Passagem de Bombardeio de Navio"] = {
45113,
},
["Feriado - O Amor Está no Ar - Partícula da Refeição do Piquenique Romântico"] = {
45114,
},
["Missão - Diária da Nascente do Sol - Bomba de Passagem de Bombardeio de Navio"] = {
45115,
},
["Bolsa de Muitos Pelegos"] = {
45117,
},
["Feriado - O Amor Está no Ar - Verificação do Piquenique Romântico Perto da Cesta"] = {
45119,
},
["Holiday - Love is in the Air - Romantic Picnic Meal Eat Visual"] = {
45120,
},
["Holiday - Love is in the Air - Romantic Picnic Drink Visual"] = {
45121,
},
["Procurando Amor"] = {
45124,
61738,
},
["Galinha Foguete"] = {
45125,
45202,
45252,
45255,
},
["Pipa de Dragão"] = {
45127,
266210,
},
["Arremessar Zepelim de Papel"] = {
45129,
65349,
65351,
65357,
},
["Impacto de Arremessar Avião de Papel, Zepelim"] = {
45130,
65350,
},
["Criar Avião de Papel, Zepelim"] = {
45131,
},
["Lançar Máquina Voadora de Papel"] = {
45133,
},
["Impacto de Lançar Avião de Papel, Máquina Voadora"] = {
45134,
},
["Criar Avião de Papel, Máquina Voadora"] = {
45135,
},
["Criar Avião de Papel"] = {
45136,
},
["Purificar Armamento de Ata'mal"] = {
45149,
},
["Talho Meteórico"] = {
45150,
88942,
217949,
233484,
},
["[DNT] Firework"] = {
45152,
},
["Soltar Fogos de Artifício"] = {
45153,
},
["Quest – Lose All Hit"] = {
45173,
},
["Porco Dourado"] = {
45174,
},
["Porco Prateado"] = {
45175,
},
["Enganou a Morte"] = {
45181,
},
["Ataque Aurolume"] = {
45187,
45188,
45189,
},
["Campo de Amostra de Meridiano"] = {
45191,
},
["Cordão de pipa"] = {
45192,
149049,
},
["Evocar Falcodrago"] = {
45193,
270965,
270967,
270968,
},
["Pipa - Raio Atinge Pipa Aura"] = {
45197,
},
["Clone-me!"] = {
45204,
126240,
188600,
282453,
321748,
434650,
1223732,
},
["Copiar Arma da Mão Secundária"] = {
45205,
45206,
149319,
216225,
},
["Upper Deck - Pipa - Aura Periódica de Raio"] = {
45207,
},
["Summon Lightning Bunny"] = {
45208,
},
[".Pipa - Raio Atinge Jogador"] = {
45209,
},
["Trigger 000 (Apenas se Evocado)"] = {
45211,
},
["Nuvem da Morte de Brutallus"] = {
45212,
},
["Nuvens Relampejantes Visual"] = {
45213,
},
["Estilhassol"] = {
45215,
},
["Ritual do Poder"] = {
45217,
45218,
},
["Raio de Porta"] = {
45221,
},
["Objeto de Zul'Aman Visual"] = {
45222,
},
["Tocando o Gongo"] = {
45225,
45226,
},
["Chuva de Meteoros Abissal"] = {
45227,
},
["Pirogênese"] = {
45230,
216259,
248757,
387095,
387096,
},
["Impacto Ígneo"] = {
45232,
60871,
92915,
93047,
193337,
194675,
318135,
1292488,
},
["Vontade Férrea"] = {
45242,
45243,
315532,
426401,
},
["Lâminas Sombrias"] = {
45248,
121471,
236571,
236573,
236577,
236591,
236593,
236604,
237666,
238460,
239419,
239422,
240970,
241588,
242004,
245281,
245290,
246329,
246374,
253263,
253264,
253265,
255819,
255846,
255847,
255856,
255857,
255870,
255880,
255881,
255882,
255883,
255884,
255903,
255904,
255905,
255906,
255907,
257702,
258932,
273547,
279043,
},
["Pipa - Céu Raio Atinge Pipa Aura"] = {
45251,
},
["Summon Sky Lightning Bunny"] = {
45253,
},
["Pancada Desnorteadora"] = {
45256,
216246,
216247,
216270,
218262,
},
["Karazhan – Xadrez – Matar Baú Bunny"] = {
45259,
},
["Karazhan – Xadrez – Forçar Jogador a Matar Bunny"] = {
45260,
},
["Using Steam Tonk Controller"] = {
45262,
},
["Visual da Imagem Sombria"] = {
45263,
},
["Dissecação de Baleia pelo Cuteleiro Bmurglbrm"] = {
45264,
},
["Visual da Ruptura Estática"] = {
45265,
61914,
},
["Robô-foguete"] = {
45266,
407464,
},
["Foco do Robô-foguete"] = {
45267,
407465,
},
["Concha Vazia do Rei"] = {
45274,
},
["Tem Tocha Flamejante"] = {
45275,
},
["Throw Torch"] = {
45276,
},
["Tocha Aterrissa"] = {
45277,
},
["Outro Traje do Rei Mrgl-Mrgl"] = {
45278,
},
["Jaula de Girino da Falésia Invernal Aberta - Lançamento de Jogador"] = {
45279,
444096,
},
["Dar Tocha (sem míssil)"] = {
45280,
},
["Raio Sobrecarregado"] = {
45284,
214816,
290405,
290406,
429711,
467148,
467149,
467150,
},
["Cadeia de Raios Sobrecarregada"] = {
45297,
218558,
290415,
290417,
429654,
},
["Tundra Boreana – Sabor da Bastilha Valentia – Colocar Ping Global na Fila"] = {
45307,
},
["Ancorar Aqui"] = {
45313,
178822,
},
["Tocha – Criar Tocha"] = {
45314,
},
["Render-se... Jamais!: Cancelar Aura de Disfarce"] = {
45316,
},
["10% de Perda de Durabilidade"] = {
45317,
},
["Nevoeiro dos Koaldir"] = {
45319,
},
["Você foi reinfectado!"] = {
45320,
},
["Devolvendo Artefato Vraikal"] = {
45323,
},
["Imbuído em Compreensão"] = {
45324,
},
["Imobilizado"] = {
45334,
362352,
394498,
472005,
},
["Armadura de Tonque Pesada"] = {
45335,
},
["Sobrecarga Elétrica"] = {
45336,
52341,
52492,
59038,
78999,
391967,
394890,
},
["Incitador Gatilho Ameaça Gatilho"] = {
45339,
},
["Aura de Chama Negra"] = {
45343,
47300,
},
["Jaula de Girino da Falésia Invernal Aberta - Lançamento de Jaula"] = {
45344,
},
["Chama Negra"] = {
45345,
},
["Tocado pelas Trevas"] = {
45347,
},
["Atingido pelas Chamas"] = {
45348,
},
["Missão - Diária da Nascente do Sol - Retorno de Passagem de Bombardeio de Navio"] = {
45353,
},
["Item - T7 Corpo a Corpo Berloque Base"] = {
45355,
},
["Escrivania"] = {
45357,
45358,
45359,
45360,
45361,
45363,
86008,
90441,
110417,
113011,
158748,
195115,
264494,
264495,
},
["Cuspir Fogo"] = {
45369,
90076,
90077,
376399,
390984,
392279,
407389,
407390,
407391,
413692,
413693,
1216848,
1249236,
1249237,
1249238,
1256811,
1264136,
1266739,
1266745,
1294633,
},
["Transformação da Lady Liadrin"] = {
45372,
},
["Fruta-sangue"] = {
45373,
45374,
},
["Escriba Aprendiz"] = {
45375,
},
["Escriba Profissional"] = {
45376,
},
["Escriba Perito"] = {
45377,
},
["Escriba Artífice"] = {
45378,
},
["Mestre Escriba"] = {
45379,
},
["Grão-mestre Escriba"] = {
45380,
},
["Cálamo de Prata"] = {
45381,
},
["Pergaminho do Vigor"] = {
45382,
},
["Cospe-fogo do Festival"] = {
45385,
},
["Ativar Aparecimento de Vapor Demoníaco"] = {
45388,
},
["Visual de Raio de Vapor Demoníaco"] = {
45389,
},
["Ciranda da Fita Dançarino Verificar Aura"] = {
45390,
},
["Evocar Vapor Demoníaco"] = {
45391,
45392,
},
["Revestimento Abençoado para Arma"] = {
45395,
},
["Revestimento Íntegro para Arma"] = {
45397,
},
["Rastro de Vapor Demoníaco Periódico"] = {
45399,
},
["Evocar Morto Fulgurante"] = {
45400,
},
["Retidão"] = {
45401,
},
["Vapor Demoníaco"] = {
45402,
46931,
},
["Abençoamento"] = {
45403,
},
["Esmagar sob o Pé"] = {
45404,
},
["Ciranda da Fita Dançarino Verificar"] = {
45405,
},
["Feriado – Solstício, Visual Periódico de Ciranda da Fita"] = {
45406,
},
["Reveler - Applause/Cheer"] = {
45407,
},
["Resposta do Folião – Aplauso/Incentivo"] = {
45409,
},
["Evocar Vapor Demoníaco (Rastro)"] = {
45410,
},
["Vapor Demoníaco Periódico"] = {
45411,
},
["Calcular Leituras Sísmicas"] = {
45414,
},
["Morto Chamejante Passivo"] = {
45415,
},
["Pés de Chamas"] = {
45416,
},
["Banho de Flores de Verão"] = {
45417,
},
["Dança do Fogo"] = {
45418,
66212,
},
["Invólucro de Teia Nerub'ar"] = {
45419,
},
["Visual de Espiral de Fogo da Ciranda da Fita"] = {
45421,
},
["Visual de Evocar Espiral de Fogo do Mastro da Fita"] = {
45422,
},
["Evocar Braseiro de Chamas Dançantes"] = {
45423,
},
["Braseiro de Chamas Dançantes"] = {
45426,
},
["Dança do Braseiro"] = {
45427,
408393,
},
["Percepção Arcana"] = {
45431,
293705,
},
["Guarda da Luz"] = {
45432,
},
["Apagar Fogueira"] = {
45437,
},
["Abrindo Prisão Arcana"] = {
45441,
},
["Esfoladura da Alma"] = {
45442,
47106,
50319,
230367,
306225,
306228,
306311,
306315,
306319,
328414,
358079,
},
["Apagar Fogueira, Evento"] = {
45443,
},
["Bênção da Fogueira"] = {
45444,
46366,
},
["Evocar Prisioneiro Arcano"] = {
45446,
45448,
},
["Jogador Forçar Lançamento Evocar Prisioneiro Arcano"] = {
45447,
},
["Resgate do Prisioneiro Arcano"] = {
45449,
},
["Bandeira Brado Guerreiro"] = {
45450,
},
["Pedra de Regresso Cosmética"] = {
45451,
75128,
83889,
101188,
1220723,
},
["Prisioneiro Arcano Crédito pela Morte"] = {
45456,
},
["Forma de Fogo"] = {
45457,
},
["Feriado – Solstício, Apagar Fogueira, Missão Completa"] = {
45458,
},
["Visual de Canalizar Fogo"] = {
45461,
},
["Canal de Caça-magos"] = {
45465,
},
["Golpe da Morte"] = {
45470,
49998,
53639,
60644,
71489,
196752,
278223,
282160,
282751,
283525,
283526,
290550,
295906,
340642,
342924,
},
["[PH] Holiday - Midsummer - Spike - Shake"] = {
45473,
},
["Tocha de Iracarpos"] = {
45474,
},
["[PH] Holiday - Midsummer - Spike - Summon"] = {
45475,
},
["[PH] Holiday - Midsummer - Defense"] = {
45476,
},
["Salvação da Luz"] = {
45478,
},
["Ira da Luz"] = {
45479,
207946,
207947,
207948,
208011,
208039,
214858,
215795,
219016,
219017,
219070,
219088,
373178,
1256367,
1256368,
1256369,
1256370,
1256371,
},
["Força da Luz"] = {
45480,
},
["Gorjal de Lançador da Nascente do Sol Exaltado"] = {
45481,
46569,
},
["Gorjal de Corpo a Corpo da Nascente do Sol Exaltado"] = {
45482,
},
["Gorjal de Tanque da Nascente do Sol Exaltado"] = {
45483,
},
["Gorjal de Curador da Nascente do Sol Exaltado"] = {
45484,
},
["Pegar Passageiro"] = {
45485,
61178,
98869,
139012,
139715,
177133,
178405,
193710,
},
["Estouro de Ovo"] = {
45490,
},
["Raio Roxo Necrótico"] = {
45491,
47848,
145872,
},
["Raio de Teia"] = {
45497,
66325,
69887,
69986,
210550,
441891,
451034,
453981,
457711,
464226,
},
["Explosão da Carga de Profundidade de Cequatrum"] = {
45502,
},
["Plantando Carga de Profundidade de Cequatrum"] = {
45503,
},
["Libertar Espírito de Kaskala"] = {
45504,
},
["Crédito de Fossa Nerub'ar (SO)"] = {
45505,
45506,
},
["Crédito de Fossa Nerub'ar (SE)"] = {
45507,
45508,
},
["Crédito de Fossa Nerub'ar (NO)"] = {
45509,
45510,
},
["Crédito de Fossa Nerub'ar (NE)"] = {
45511,
45512,
},
["Guerreiro Brado Guerreiro Libertado"] = {
45514,
},
["Teia de Nerub'ar Unidade Aleatória"] = {
45515,
45516,
45534,
45535,
},
["Brado de Comando"] = {
45517,
78823,
79733,
80983,
82061,
165750,
225998,
277466,
1295671,
},
["Dissipar Penalidade do Soldado Libertado"] = {
45522,
},
["Penalidade do Soldado Libertado"] = {
45523,
},
["Mago do Brado Guerreiro Libertado"] = {
45526,
},
["Xamã Brado Guerreiro Libertado"] = {
45527,
},
["Infecção Nerub'ar"] = {
45530,
},
["Rastejo Devorante"] = {
45531,
},
["Operário Brado Guerreiro Libertado"] = {
45532,
},
["Concluir Ritual do Ancestral"] = {
45536,
},
["Cosmético – Canalização de Raio Elétrico"] = {
45537,
},
["Bandagem de Friotrama"] = {
45545,
},
["Bandagem Grossa de Friotrama"] = {
45546,
},
["Ensopado Suculento de Orca"] = {
45547,
},
["Refeição Mamute"] = {
45549,
},
["Filé de Cavacorne"] = {
45550,
},
["Delícia de Verme"] = {
45551,
},
["Worg Assado"] = {
45552,
},
["Rinocerontes-quentes"] = {
45553,
},
["Grande Banquete"] = {
45554,
57301,
57337,
},
["Mega-refeição Mamute"] = {
45555,
},
["Filé Macio de Cavacorne"] = {
45556,
},
["Vermeburguer Temperado"] = {
45557,
},
["Worg Muito Queimado"] = {
45558,
},
["Rinocerontes-quentes do Barulho"] = {
45559,
},
["Rochatana Defumado"] = {
45560,
},
["Escamosso Grelhado"] = {
45561,
},
["Goby Refogado"] = {
45562,
},
["Mangangá Grelhado"] = {
45563,
},
["Salmão Defumado"] = {
45564,
},
["Peixe-urtiga Escaldado"] = {
45565,
},
["Picles de Presadente"] = {
45566,
},
["Mangangá do Norte Escaldado"] = {
45567,
},
["Salmão Estalinho"] = {
45568,
},
["Arraia Jamanta Assada"] = {
45569,
},
["Filé de Arraia Imperial"] = {
45570,
},
["Peixe-urtiga Azul Picante"] = {
45571,
},
["Totem do Fogo Magmute"] = {
45575,
},
["Cosmético – Nova Canalização de Raio de Fogo (Boca)"] = {
45576,
},
["Agrilhoamento de Espírito"] = {
45581,
105302,
105304,
},
["Nevoeiro da Corrupção"] = {
45582,
45714,
45717,
45726,
45782,
46411,
},
["Lançar Granada Gnômica"] = {
45583,
},
["Bombardear"] = {
45585,
45633,
45635,
86140,
86143,
86144,
149871,
149964,
149965,
165855,
165857,
165858,
178103,
195462,
195465,
195467,
195486,
195491,
195495,
331387,
331388,
366223,
366224,
366279,
375319,
375689,
375690,
375691,
375768,
376609,
395421,
395423,
398944,
398945,
399044,
399045,
406110,
406705,
406706,
406784,
411732,
411733,
419181,
419182,
423574,
423575,
423669,
423738,
423739,
423741,
424095,
424124,
},
["Gatilho do Bombardeio Superior"] = {
45586,
86139,
92751,
},
["Seta de Teia"] = {
45587,
45588,
431459,
431552,
431645,
434786,
443427,
449251,
449568,
451113,
457183,
457447,
458226,
},
["Carapaça de Ith'rix"] = {
45593,
},
["Primevo de Imperean"] = {
45594,
},
["Ponto de Ebulição: Umius em Alcance de Vida"] = {
45596,
},
["Ponto de Ebulição: Fervus em Alcance de Vida"] = {
45597,
},
["Ponto de Ebulição: Umius Crédito pela Morte"] = {
45598,
},
["Ponto de Ebulição: Fervus Crédito pela Morte"] = {
45599,
},
["Chamado do Tapete"] = {
45600,
45601,
},
["Voar no Tapete"] = {
45602,
45603,
},
["Cancelar Chamado do Tapete"] = {
45604,
},
["Visão do Ar: Crédito pela Morte"] = {
45605,
},
["Fetiche de Kaganishu"] = {
45606,
},
["Gatilho do Fetiche de Kaganishu"] = {
45607,
},
["Raio da Necrópole"] = {
45609,
45612,
45613,
45615,
},
["Pólen"] = {
45610,
},
["Correntes Arcanas"] = {
45611,
},
["Mortalha do Flagelo"] = {
45614,
},
["Detectar Jogador Oculto"] = {
45617,
},
["Gatilho do Bombardeio Médio"] = {
45622,
86138,
},
["Gatilho do Bombardeio Inferior"] = {
45623,
86136,
92750,
},
["Correntes Arcanas: Personagem Forçar Lançamento"] = {
45625,
},
["Correntes Arcanas: Evocar Caça-magos Encadeado"] = {
45626,
},
["Crédito do Templo A"] = {
45627,
},
["Crédito do Templo B"] = {
45628,
},
["Crédito do Templo C"] = {
45629,
},
["Correntes Arcanas: Canalização das Correntes"] = {
45630,
},
["Cosmético – Correntes para Escravizar a Si Próprio"] = {
45631,
},
["Correntes Arcanas Escravizadas: Personagem Forçar Lançamento"] = {
45632,
},
["Aguilhão Neural"] = {
45634,
},
["Névoa dos Kvaldir"] = {
45636,
50203,
54119,
68085,
228967,
231190,
233887,
240172,
},
["Névoa Marinha"] = {
45637,
49907,
},
["Malabarismo com Tocha"] = {
45638,
},
["Visões de Sombra"] = {
45640,
},
["Flor Ígnea"] = {
45641,
45642,
},
["Cosmético – Criar Item de Engenharia"] = {
45643,
},
["Malabarismo com Tocha (Pegar)"] = {
45644,
},
["Abdução: Missões Concluídas"] = {
45651,
},
["Posicionar Totem da Sábia Aeire"] = {
45653,
},
["Purificação de Caldeirão"] = {
45655,
},
["Purificação de Caldeirão (Periódico)"] = {
45656,
},
["Trevas de Mil Almas"] = {
45657,
46605,
238999,
239112,
239129,
239216,
243949,
},
["Chamado da Névoa"] = {
45658,
66308,
145430,
209154,
},
["Arremessar Tocha VELHO"] = {
45660,
},
["Gêiser Pestilento"] = {
45663,
},
["Raio da Legião"] = {
45664,
191472,
},
["Incendiar Cadáver"] = {
45667,
},
["Canhão Redutor Proto-Típico Ultra-Avançado da Abília"] = {
45668,
51912,
},
["Malabarismo com Tocha (Pegar, Missão)"] = {
45671,
},
["Encolhido"] = {
45672,
45675,
268131,
284168,
289574,
396234,
401074,
465157,
},
["Maior!"] = {
45673,
45674,
1289455,
},
["Malabarismo com Tocha (Missão, Errou)"] = {
45676,
},
["Amarelo"] = {
45677,
45678,
243762,
261137,
},
["Polimorfia: Abília Rodafrouxa"] = {
45683,
45684,
},
["Hah... : Magnatauro Ao Morrer 2"] = {
45685,
},
["Hah... : Magnatauro Crédito pela Morte"] = {
45686,
},
["Malabarismo com Tocha (Missão, Errou, Visual da Explosão)"] = {
45690,
},
["Hah... : Magnatauro Ao Morrer 1"] = {
45691,
},
["Usar Tocha Morsana"] = {
45692,
},
["Tochas Apanhadas"] = {
45693,
},
["Lager do Capitão Rumsey"] = {
45694,
45695,
},
["Dar Tocha (sem míssil, Missão)"] = {
45696,
},
["Linha de Pesca de Veraprata"] = {
45697,
},
["Chamas do Fracasso"] = {
45699,
},
["Ascensão do Velho Marinheiro"] = {
45700,
},
["Impacto do Aguilhão Neural"] = {
45702,
},
["Chamado do Velho Marinheiro"] = {
45703,
},
["Naked Caravan Guard - master Transform"] = {
45713,
},
["Treino de Arremesso de Tocha"] = {
45716,
},
["Sucesso no Treino de Arremesso de Tocha"] = {
45719,
46651,
},
["Invisibilidade do Alvo"] = {
45720,
},
["Possui Tocha de Treino"] = {
45722,
},
["Acertou o Braseiro!"] = {
45724,
},
["Detectar Invisibilidade do Alvo"] = {
45725,
},
["Exibir Globo de Sangue"] = {
45727,
},
["Evocar Fogo de Artifício"] = {
45728,
},
["Arremessar Fogo de Artifício"] = {
45729,
},
["Anzol Afiado"] = {
45731,
},
["Correntes Arcanas: Canalização das Correntes II"] = {
45735,
},
["Mutu Vê"] = {
45736,
},
["Dardo Flamejante"] = {
45737,
45740,
45741,
},
["Abdução: Missão Cumprida (Forçar Lançamento)"] = {
45739,
},
["Fincar Estandarte do Brado Guerreiro"] = {
45742,
},
["Supremacia de Batalha"] = {
45743,
},
["Foram os orcs, eu juro!: Fincar Estandarte Crédito pela Morte"] = {
45744,
},
["Glifo de Apelo Divino"] = {
45745,
},
["Explosão do Dardo Flamejante"] = {
45746,
},
["Metralhadora do Brado Guerreiro"] = {
45747,
},
["Soltar Mina Terrestre do Brado Guerreiro"] = {
45749,
45751,
45752,
45753,
45754,
45755,
45756,
45757,
},
["Barreira de Mina Terrestre"] = {
45750,
},
["Disfarce de Orc Brado Guerreiro"] = {
45759,
45760,
45762,
},
["Ruptura do Caos"] = {
45765,
194266,
1246585,
1246731,
1249257,
1253798,
1253838,
},
["Detonação de Mina Terrestre"] = {
45768,
},
["Radiação da Nascente do Sol"] = {
45769,
},
["Infecção de Flagelo"] = {
45771,
46708,
},
["Infusão Sombria"] = {
45772,
71516,
92048,
92050,
170180,
184237,
198943,
265397,
265401,
269006,
269007,
271059,
271814,
274456,
274908,
276167,
277074,
277135,
278312,
280596,
308083,
440626,
1229523,
1229524,
1229526,
1277554,
1293968,
1298490,
},
["Cosmético – Escudo Divino Azul"] = {
45775,
},
["Raio de Salrand"] = {
45777,
},
["Fissão de Fogovil"] = {
45779,
},
["Arremessar Detonador de Escudos de Berília"] = {
45780,
},
["Evocar Malévolo de Fogovil"] = {
45781,
46464,
174750,
},
["Clone de Reflexão Sinistra"] = {
45785,
},
["Correntes da Angústia"] = {
45788,
332216,
332217,
332223,
332951,
365209,
365212,
365219,
365221,
365222,
366946,
366947,
369808,
},
["Evocar Feitiço de Teste"] = {
45789,
},
["Evocar Detonador de Berília"] = {
45791,
},
["Malabarismo com Tocha (Outro, Lento)"] = {
45792,
},
["Remar Barco"] = {
45795,
},
["Explosão do Escudo de Berília"] = {
45796,
},
["Radiação Laranja"] = {
45797,
45857,
},
["Estado 04 Personalizado"] = {
45798,
},
["Estado 05 Personalizado"] = {
45799,
},
["Estado 08 Personalizado"] = {
45800,
},
["Soldado Morto"] = {
45801,
},
["Aberração Evocada"] = {
45802,
},
["Impacto Personalizado 06"] = {
45803,
},
["Impacto Personalizado 07"] = {
45804,
},
["Liberar Aberração"] = {
45805,
45949,
},
["Malabarismo com Tocha (Outro, Médio)"] = {
45806,
},
["Destrancando Jaula do Flagelo"] = {
45807,
},
["Correntes Har'koa"] = {
45808,
51577,
51579,
},
["Evocar Cofre de Salrand"] = {
45809,
},
["Cosmético – Estado de Ovo"] = {
45814,
},
["Malabarismo com Tocha (Outro, Rápido)"] = {
45816,
},
["Raio do Caldeirão da Praga"] = {
45820,
},
["Mestre Guerreiro de Sanguefrio"] = {
45822,
},
["Mestre Guerreiro da Torre do Pontal"] = {
45823,
},
["Mestre Guerreiro do Lobo do Gelo Oeste"] = {
45824,
},
["Círculo de Chamas Azuis"] = {
45825,
},
["Mestre Guerreiro do Lobo do Gelo Leste"] = {
45826,
},
["Major de Dun Baldar Norte"] = {
45828,
},
["Major de Dun Baldar Sul"] = {
45829,
},
["Major de Larpétreo"] = {
45830,
},
["Major de Asálgida"] = {
45831,
},
["Formaarcana"] = {
45832,
48019,
},
["Poder da Revoada Azul"] = {
45833,
224119,
},
["Sementes Purificadoras de Chapadalta"] = {
45834,
},
["Pó de Inibição da Tita"] = {
45835,
},
["Evocar Draco Azul"] = {
45836,
},
["Acabe com a peste/Tem algo...: Crédito pela Morte"] = {
45837,
},
["Imune a Possuir Draco"] = {
45838,
},
["Vingança da Revoada Azul"] = {
45839,
},
["Velejar Navio do Timoneiro (Capitão)"] = {
45841,
},
["Feiticeiro Aprisionado (Invis de Missão)"] = {
45842,
},
["Feiticeiro Aprisionado (Detectar Invis de Missão)"] = {
45844,
},
["Canalização de Gelo"] = {
45846,
75427,
110492,
117435,
176071,
192353,
194346,
258684,
348147,
348148,
351837,
351838,
352843,
354476,
354573,
354574,
355060,
374813,
384966,
1221449,
1303852,
},
["Escudo da Revoada Azul"] = {
45848,
47314,
},
["Tremer Câmera - Tremor"] = {
45849,
},
["Evocações de Carniçais"] = {
45850,
45861,
},
["Cosmético – Sopro do Dragão"] = {
45852,
},
["Inspecionar Fossas"] = {
45853,
},
["Prisioneiro Influenciado"] = {
45854,
},
["Nova de Gás"] = {
45855,
},
["Fôlego: Aceleração"] = {
45856,
49725,
},
["Fôlego: Revitalizar"] = {
45860,
},
["Cosmético – Incinerar em Alvo Aleatório"] = {
45863,
},
["Míssil Espectral"] = {
45864,
72585,
306872,
352700,
},
["Corrosão"] = {
45866,
70749,
70751,
202156,
313461,
406891,
406895,
406902,
406946,
407406,
407413,
407433,
407697,
407714,
407806,
419315,
419358,
434579,
439785,
},
["Talramas Soul Relay"] = {
45867,
},
["Relâmpago Aleatório Periódico (20 m, 1 s)"] = {
45869,
386106,
},
["Estado Energético de Carga Arcana / Elétrica"] = {
45870,
},
["Estado Energético de Carga Arcana / Elétrica (escala 0,1)"] = {
45871,
},
["Estado Principal da Montaria"] = {
45873,
},
["Desmontar Montaria"] = {
45874,
},
["Sanha"] = {
45876,
45901,
46384,
46385,
55218,
55219,
55220,
55221,
59823,
130201,
149957,
150912,
150914,
150917,
150948,
155247,
155248,
155416,
155531,
165622,
165625,
165631,
165635,
178875,
},
["Entregar Kodo"] = {
45877,
},
["Gêmeo Realmente Mau"] = {
45878,
},
["Promontório Âmbar para Penhasco de Berília"] = {
45883,
},
["Evocar Nuvem da Morte de Brutallus"] = {
45884,
},
["Chamusquito"] = {
45887,
236884,
},
["Concentração do Chamusquito"] = {
45888,
},
["Impacto do Chamusquito"] = {
45889,
},
["Chamusquito Escaldante"] = {
45890,
},
["Evocação de Reflexão Sinistra"] = {
45891,
},
["Reflexão Sinistra"] = {
45892,
330939,
332909,
333979,
339178,
366166,
},
["Classe de Reflexão Sinistra"] = {
45893,
},
["Penalidade de Dano Extra"] = {
45899,
},
["Golpe Sangrento"] = {
45902,
52374,
52377,
59130,
60945,
61696,
131895,
175335,
178820,
220890,
330400,
472216,
474335,
1214897,
},
["Selecionador de Alvo da Tocha"] = {
45907,
},
["Escudo de Sofrimento"] = {
45908,
50329,
},
["Bola de Fogo do Draco Mago-de-guerra"] = {
45913,
},
["Cisão Anímica"] = {
45917,
45918,
82215,
82219,
82220,
82255,
116278,
117337,
154803,
190485,
198703,
1286573,
1286617,
1286620,
1286628,
1286725,
1297885,
1307959,
1307967,
1308809,
1312630,
1312824,
1312825,
},
["Remover Bandeiras Carregadas"] = {
45919,
},
["Na Missão de Getry"] = {
45924,
},
["Ahune – Aura de Verso de Evocação"] = {
45926,
},
["Evocar Amigo"] = {
45927,
},
["Ahune – Feitiço de Verso de Evocação 1"] = {
45928,
},
["Ahune – Feitiço de Verso de Evocação 3"] = {
45929,
},
["Ahune – Feitiço de Verso de Evocação, fazer fogueira"] = {
45930,
},
["Abrir Badulaque do Gafamafo"] = {
45932,
},
["Abrir Badulaque do Mafagafo"] = {
45933,
},
["Malévolo Negro"] = {
45934,
45936,
45943,
45944,
},
["Cosmético – Cadeia de Raios (Impacto – Somente em si mesmo)"] = {
45935,
},
["Ahune – Visual de Evocação 1"] = {
45937,
},
["Ahune – Visual de Evocação 1.5"] = {
45938,
},
["Evocar Saque de Ahune"] = {
45939,
},
["Correntes da Prisão de Evanor"] = {
45940,
},
["Evocar Míssil do Saque de Ahune"] = {
45941,
},
["Evocar Alluvius"] = {
45942,
},
["Ahune – Chão Escorregadio"] = {
45945,
},
["Você Escorregou!"] = {
45946,
},
["Escorregar"] = {
45947,
110207,
134535,
142752,
301217,
301227,
},
["Cobertura de Óleo"] = {
45948,
52561,
},
["Evocar Lacaio 1"] = {
45951,
101075,
},
["Evocar Lacaio 2"] = {
45952,
101076,
},
["Evocar Lacaio 3"] = {
45953,
101077,
},
["Escudo de Ahune"] = {
45954,
},
["Aura de Controle de Desaparecimento de Lacaio"] = {
45955,
},
["Sinalizar Aliança"] = {
45956,
45958,
},
["Escoltando Desertor da Aliança"] = {
45957,
45961,
45981,
},
["Tempestade Astral"] = {
45959,
},
["Raio de Vapor Etéreo"] = {
45960,
},
["Aura de Sanguesporo"] = {
45962,
},
["Chamar Desertor da Aliança"] = {
45963,
45975,
},
["Visual de Encontrar Abertura"] = {
45964,
},
["Raio Caça-fantasmas"] = {
45967,
},
["Local do Avião Ocupado –> Mensagem de Avanco Potencial"] = {
45968,
},
["Local do Avião Disponível –> Mensagem Potencial"] = {
45969,
},
["Verificar Disponibilidade do Avião"] = {
45970,
},
["Foguetes Terrestres"] = {
45971,
74284,
131000,
},
["Explosão de Bomba"] = {
45972,
65779,
69370,
69618,
166680,
196034,
273209,
275558,
},
["Evocar Máquina Voadora do Portão de Aço"] = {
45973,
},
["Abrir Portal"] = {
45976,
45977,
67864,
190586,
190587,
200596,
327154,
327625,
327626,
327627,
327628,
327629,
327630,
327631,
350470,
352404,
413969,
440131,
456358,
473417,
1239175,
1241170,
1247317,
1278761,
1293106,
},
["Evocar Sentinela do Caos Evocadora"] = {
45978,
},
["Feixe Elemental"] = {
45979,
},
["Injeção de Maldição da Transformação"] = {
45980,
},
["Evocar Pai Refugiado"] = {
45982,
},
["Jogador Forçar Lançamento"] = {
45983,
46486,
},
["Mãos Quentes"] = {
45984,
},
["Assado de Esporo"] = {
45986,
},
["Mal-estar Sanguesporo"] = {
45987,
},
["Evocar Sentinela do Caos"] = {
45988,
54369,
},
["Visual de Evocar Sentinela do Caos Evocadora"] = {
45989,
},
["Coletar Óleo"] = {
45990,
115029,
117812,
117814,
},
["Evocar Coletor de Petróleo"] = {
45991,
},
["Táxi - Promontório Âmbar para Plataforma Penhasco de Berília"] = {
45992,
},
["Raio do Disparo Defendo"] = {
45993,
},
["Abertura do Portal Periódico"] = {
45994,
},
["Desgraça de Sanguesporo"] = {
45995,
45997,
46010,
},
["Trevas"] = {
45996,
46268,
46269,
109413,
116575,
117701,
137382,
137393,
138682,
138683,
138684,
184674,
184682,
196718,
228383,
232006,
232007,
},
["Trevas Periódico"] = {
45998,
},
["Pré-efeito de Trevas"] = {
45999,
},
["Evocar Malévolo Negro"] = {
46000,
46001,
46002,
46003,
46004,
46005,
46006,
46007,
46263,
},
["Energia Negativa"] = {
46008,
46285,
46289,
230329,
},
["Energia Negativa Periódico"] = {
46009,
46284,
},
["Cobertura de Óleo (pequena)"] = {
46011,
},
["Veneno de Sanguesporo"] = {
46012,
},
["Evocar Lady Evanor"] = {
46013,
},
["Derrubado"] = {
46014,
148030,
155068,
296829,
297911,
},
["Raio Negro"] = {
46015,
46016,
60985,
118917,
125238,
223939,
223944,
223946,
242471,
252438,
253932,
274102,
277189,
317956,
324141,
326712,
328411,
337616,
339904,
341131,
342159,
343287,
345552,
346843,
473715,
},
["Evocar Treme-treme"] = {
46017,
},
["Teleporte: Reino Espectral"] = {
46019,
},
["Teleporte: Reino Normal"] = {
46020,
},
["Evocar Sobrevivente do Biela"] = {
46022,
},
["A Chave de Fenda Ultrassônica"] = {
46023,
},
["Escuridão"] = {
46025,
203130,
203131,
207759,
209426,
278372,
288557,
307807,
309906,
311657,
312160,
320420,
336254,
339511,
340334,
347403,
348426,
360163,
360167,
361628,
397309,
397310,
397311,
398130,
398131,
398132,
444413,
457443,
457504,
462021,
1271537,
1271605,
1271606,
1271649,
1271809,
1276793,
1277239,
1279379,
1279380,
},
["Robô Reprogramado Crédito pela Morte"] = {
46027,
},
["Jogador Forçar Lançamento - Coletamático 55-D"] = {
46032,
},
["Evocar Coletamático 55-D Reprogramado"] = {
46034,
},
["Evocar Berserker"] = {
46037,
46040,
83701,
},
["Evocar Mago da Fúria"] = {
46038,
46039,
},
["Periódico de Evocar Elfos Sangrentos"] = {
46041,
},
["Script de Evocar Elfos Sangrentos"] = {
46050,
},
["Arremesso de Tocha (aterrissar)"] = {
46054,
},
["Penetração de Feitiço Aumentada 43"] = {
46055,
},
["Jogador Forçar Lançamento - Defendotanque 66D"] = {
46057,
},
["Evocar Defendotanque 66D Reprogramado"] = {
46058,
},
["Penetração de Feitiço Aumentada 40"] = {
46060,
},
["Jogador Forçar Lançamento - Varre-bô 004-B6"] = {
46062,
},
["Evocar Varre-bô 004-B6 Reprogramado"] = {
46063,
},
["Promontório Âmbar para Gelarra"] = {
46064,
},
["Jogador Forçar Lançamento - Varre-bô 005-B6"] = {
46065,
},
["Evocar Varre-bô 005-B6 Reprogramado"] = {
46066,
},
["Jogador Forçar Lançamento - Alarmobô 57-K"] = {
46067,
},
["Evocar Alarmobô 57-K Reprogramado"] = {
46068,
},
["Fracasso no Treino de Arremesso de Tocha"] = {
46070,
},
["Evocar Rebento do Caos"] = {
46071,
},
["Colocar Isca de lobo"] = {
46072,
},
["Remover Tochas"] = {
46074,
46084,
},
["Evocar Excremento de Lobo"] = {
46075,
},
["Arquimaga Evanor (Invis de Missão)"] = {
46076,
},
["Mortalha do Sectário da Morte"] = {
46077,
},
["Visão Justiceira"] = {
46078,
},
["Detectar Arquimaga Evanor (Detectar Invis de Missão)"] = {
46079,
},
["Flame Touched"] = {
46080,
},
["Sucesso no Treino de Apanhar Tocha"] = {
46081,
46654,
},
["Malabarismo com Tocha (Pegar, Missão Aceita)"] = {
46083,
},
["Colocar Pele Falsa"] = {
46085,
},
["Pulso Sombrio Periódico"] = {
46086,
},
["Pulso Sombrio"] = {
46087,
78649,
78650,
183173,
1231341,
},
["Evocar Solitário Refugiado"] = {
46094,
},
["Fúria de Feitiço"] = {
46102,
},
["Solstício – Ahune – Evocar Lacaio, Mais Baixo"] = {
46103,
},
["Capturado!"] = {
46104,
125822,
125824,
218191,
353109,
353229,
353480,
370823,
424061,
1214221,
1224385,
},
["Arremesso de Tocha (Sombra)"] = {
46105,
},
["Óculos da Maravilha Curativa XT68"] = {
46106,
},
["Lentes Justiceiras 3000"] = {
46107,
},
["Lentes de Supercura 9000"] = {
46108,
},
["Lunóculos de Hiper-aumento"] = {
46109,
},
["Óculos Primajustados"] = {
46110,
},
["Holóculos do Aniquilador"] = {
46111,
},
["Óculos Cinzelados com Raios"] = {
46112,
},
["Óculos Golpe-certeiro v3.0"] = {
46113,
},
["Lentes de Projeção da Desordem"] = {
46114,
},
["Óculos de Kório Duro"] = {
46115,
},
["Óculos Quad Golpe Mortal X44"] = {
46116,
},
["Arremesso de Tocha (Sombra), Rápido"] = {
46117,
},
["Arremesso de Tocha (Sombra), Médio"] = {
46118,
},
["Bênção da DruiPA"] = {
46119,
},
["Arremesso de Tocha (Sombra), Lento"] = {
46120,
},
["Arremesso de Tocha (Sombra), Em Si"] = {
46121,
},
["Anel do Poder Forjado"] = {
46122,
},
["Anel da Vida Fluida"] = {
46123,
},
["Anel de Kório Duro"] = {
46124,
},
["Pingente do Fogo Solar"] = {
46125,
},
["Amuleto da Vida Fluida"] = {
46126,
},
["Gargantilha de Kório Duro"] = {
46127,
},
["Mitenes do Fogo Solar"] = {
46128,
},
["Luvas da Luz Eterna"] = {
46129,
},
["Veste do Fogo Solar"] = {
46130,
},
["Veste da Luz Eterna"] = {
46131,
},
["Manoplas Solares de Couro"] = {
46132,
},
["Luvas-fênix do Seteiro"] = {
46133,
},
["Luvas do Crepúsculo Imortal"] = {
46134,
},
["Luvas de Escama Banhada de Sol"] = {
46135,
},
["Couraça Solar de Couro"] = {
46136,
},
["Abraço da Fênix"] = {
46137,
},
["Carapaça de Sol e Sombra"] = {
46138,
},
["Couraça de Escama Banhada de Sol"] = {
46139,
},
["Manoplas Abençoadas pelo Sol"] = {
46140,
},
["Manápulas de Kório Duro"] = {
46141,
},
["Peitoral Abençoado pelo Sol"] = {
46142,
},
["Evocar Míssil Lacaio, Lacaio 2"] = {
46143,
},
["Loriga de Kório Duro"] = {
46144,
},
["Tapa Frio"] = {
46145,
46198,
},
["[PH] Ahune  Spanky Hands"] = {
46146,
},
["Karen Come"] = {
46147,
},
["Periódico de Seta de Energia"] = {
46156,
},
["Acendedor da DruiPA"] = {
46157,
46158,
},
["Evocar Insígnia de Piloto"] = {
46166,
},
["Planos para o futuro: Criar Filhote da Clareira Nevada"] = {
46167,
46773,
},
["Biscoito para Mascote"] = {
46168,
},
["Afundar Destroços da Máquina Voadora"] = {
46171,
},
["Evocar Míssil Lacaio, Superior"] = {
46176,
},
["Abrir Todos os Portais"] = {
46177,
},
["Visual de Transformar Míssil"] = {
46178,
46208,
},
["Tocha Viva Instável Cosmético"] = {
46196,
},
["Foguéter X-51"] = {
46197,
},
["Foguéter X-51 X-TREMO"] = {
46199,
},
["Crédito de Filhote de Mamute"] = {
46200,
},
["Esmagar Armadilha de Mamute"] = {
46201,
},
["Máquina Climática Goblin"] = {
46203,
},
["Visual de Transformar Míssil Periódico"] = {
46205,
},
["Upper Deck - Montaria de Foguete"] = {
46206,
},
["Evocar Entropius"] = {
46217,
46818,
},
["Destruição Ardente"] = {
46218,
47287,
},
["Sangue Animal"] = {
46221,
46222,
},
["Aparecimento Cosmético de Entropius"] = {
46223,
},
["PuniçãoTemp"] = {
46224,
},
["Cosmético – Explosão Enorme – Teste"] = {
46225,
},
["Medalhão da Imunidade"] = {
46227,
},
["Buraco Negro Passivo"] = {
46228,
},
["Evocar Infernal Fulgurante"] = {
46229,
},
["Efeito do Buraco Negro"] = {
46230,
},
["Crédito de Escolta de Filhote de Mamute"] = {
46231,
},
["Chamar Órfão de Mamute"] = {
46232,
46233,
},
["Empatia de Feras"] = {
46234,
},
["Evocação de Buraco Negro Visual 2"] = {
46235,
46247,
},
["Visual de Fechar Abertura"] = {
46236,
},
["Dispensar Órfão de Mamute"] = {
46237,
},
["Singularidade"] = {
46238,
171346,
171350,
171355,
186549,
1217454,
1217457,
},
["Derrubar Urso"] = {
46239,
218890,
385556,
385557,
385877,
385878,
},
["Evocar Matador Guarda Vil"] = {
46241,
},
["Evocação de Buraco Negro Visual"] = {
46242,
},
["Evocar Mortífero Umbralâmina"] = {
46245,
46246,
},
["Cavalgando Mamute Macho Lanoso"] = {
46260,
},
["Área do Caos Periódico"] = {
46262,
},
["Efeito de Área do Caos"] = {
46264,
},
["Visual de Pré-efeito de Área de Caos"] = {
46265,
},
["Invisibilidade da Nuvem de Oshu'gun"] = {
46272,
},
["Óculos Multifásicos"] = {
46273,
46808,
},
["Provocação do Assolador"] = {
46276,
},
["Causar Dor"] = {
46277,
46278,
},
["Obter Leitura Multifásica"] = {
46281,
},
["Buraco Negro"] = {
46282,
62168,
62169,
138601,
138605,
169851,
172610,
183790,
186546,
186547,
229042,
229044,
371919,
371920,
371921,
419754,
419761,
419970,
419989,
420104,
420107,
420184,
1214719,
1222199,
1222274,
1222305,
1224400,
1230169,
1232987,
1233399,
1241228,
1246786,
1247807,
1262283,
1290082,
1296955,
1298741,
},
["Dispensar Batimento Cardíaco do Assolador do Espinho"] = {
46286,
},
["Defesa Infernal"] = {
46287,
},
["Varredura Tentacular"] = {
46290,
93708,
},
["Sopro do Cataclismo"] = {
46292,
},
["Canto de Vitória de K'iru"] = {
46302,
},
["Raiva Vingadora"] = {
46305,
},
["Criar Estilhaço Chama da Ruína"] = {
46306,
},
["Orbe de Vidência Crédito pela Morte"] = {
46307,
},
["Visual de Impacto de Encontrar Abertura"] = {
46309,
},
["Largar Alabarda de Guerra"] = {
46310,
},
["PNJ Malabarismo com Tocha (Pegar)"] = {
46313,
},
["Ahune – Ambiente de Chão Escorregadio"] = {
46314,
1249156,
},
["Investida do Mamute"] = {
46315,
55982,
390778,
390780,
391735,
392589,
394014,
},
["Rugido Trovejante"] = {
46316,
127254,
254872,
322093,
384318,
397364,
},
["Atropelo do Mamute"] = {
46317,
55980,
457660,
},
["Mestre de Crédito do Totem Capturado"] = {
46318,
},
["Ambiente Periódico Chão Escorregadio"] = {
46320,
},
["PNJ Malabarismo com Tocha"] = {
46321,
102882,
102888,
},
["PNJ Malabarismo com Tocha (Fazendo malabarismo)"] = {
46322,
350639,
},
["Totem Capturado (Aux)"] = {
46323,
},
["PNJ Malabarismo com Tocha (Sem Pegar)"] = {
46325,
},
["PNJ Malabarismo com Tocha II"] = {
46326,
350640,
},
["Totem Capturado (Aux2)"] = {
46328,
},
["Nascente do Sol Vínculo de Visão de Câmera"] = {
46330,
},
["Instrutor: Desaprender Talentos"] = {
46331,
},
["Sopro Flamejante de Solstício"] = {
46332,
},
["Fim de Encontrar Rio de Abertura"] = {
46333,
},
["Evocar Nedar"] = {
46335,
},
["Ataque de Raios contra Ahune"] = {
46336,
},
["Disfarce de Caranguejo"] = {
46337,
},
["Evocar Geni"] = {
46338,
},
["Disfarce de Fogueira"] = {
46339,
},
["Caixotes Carregados"] = {
46340,
},
["Gatilho do Visual de Encontrar Abertura"] = {
46341,
},
["Soltar Caixote"] = {
46342,
},
["Teleportar para as Cavernas do Tempo"] = {
46343,
},
["Gatilho do Visual de Encontrar Abertura (Canalizar)"] = {
46345,
},
["Atração Irresistível"] = {
46346,
48580,
},
["Retardar Criatura"] = {
46348,
},
["Fundir Kório Temperado"] = {
46353,
},
["Disparar Crédito de Geni"] = {
46357,
},
["Dar Crédito de Geni"] = {
46358,
},
["Summon Ice Spear Bunny"] = {
46359,
},
["Repulsão da Lança de Gelo"] = {
46360,
},
["Rede Reforçada"] = {
46361,
},
["Dar Kit de Emergência"] = {
46362,
},
["Ataque de Raios contra Ahune 2"] = {
46363,
},
["Prisão de Anveena"] = {
46367,
},
["Soprar Trompa Cenariana"] = {
46368,
},
["Evocar Objeto Lança de Gelo"] = {
46369,
},
["Aura de Controle da Lança de Gelo"] = {
46371,
},
["Selecionador de Alvo da Lança de Gelo"] = {
46372,
},
["Periódico de Totem Almeólico"] = {
46373,
},
["Aura de Totem Almeólico"] = {
46374,
},
["An Innocent Disguise: Quest Complete"] = {
46375,
},
["Alma do Ar"] = {
46376,
},
["Totem Kill Credit"] = {
46377,
},
["Windsoul Credt"] = {
46378,
},
["Plantar Totem Almeólico"] = {
46379,
},
["Evocar Míssil Lacaio, Lacaio 3"] = {
46382,
},
["Atordoamento Cenariano"] = {
46383,
},
["Curar Pelego de Caribu"] = {
46387,
},
["Poder da Torre Lobo do Gelo Leste"] = {
46388,
},
["Poder do Lobo do Gelo"] = {
46389,
},
["Honra de Lançatroz"] = {
46390,
46391,
},
["Ataque Brutal"] = {
46393,
98507,
175105,
201139,
201141,
},
["Bombardeio de Gelo"] = {
46396,
},
["Bombardear com Gelo"] = {
46397,
},
["Selecionador de Destino do Bombardeio de Gelo"] = {
46398,
},
["Transferência de Energia"] = {
46399,
217933,
263336,
263349,
263350,
311264,
311265,
450631,
1236240,
1236243,
1236252,
},
["Arma a Vapor"] = {
46400,
},
["Cosmético – Impacto de Canhão"] = {
46401,
78227,
},
["Ahune Ressurge"] = {
46402,
},
["Aurolita Veloz"] = {
46403,
},
["Talassita Vigorosa"] = {
46405,
},
["Impacto Amargo"] = {
46406,
46887,
60542,
},
["Lacaio 2 Raio, Enraizar a Si"] = {
46408,
},
["Drenagem de Energia de Anveena"] = {
46410,
},
["Autoatordoar de Ahune"] = {
46416,
},
["Mestre da tormenta: Tormenta da Tempestade Ao Alcance de Vida"] = {
46417,
},
["Mestre da tormenta: Tormenta da Tempestade Crédito pela Morte"] = {
46418,
},
["Cosmético – Explosão"] = {
46419,
60081,
64079,
76841,
},
["Evento – FIM"] = {
46420,
},
["Evento – Xamãs encontram abertura"] = {
46421,
},
["Evento – Xamãs procuram abertura"] = {
46422,
},
["Nevado"] = {
46423,
},
["Poder da Tempestade"] = {
46424,
46432,
63711,
65134,
266162,
266479,
266480,
274824,
284330,
285247,
285434,
285435,
304889,
304890,
383682,
385793,
},
["Ruginho"] = {
46425,
},
["Juca"] = {
46426,
126126,
},
["Suscetível à eletricidade: Missão Aceitar Forçar Lançamento"] = {
46429,
},
["Sincronizar Vida"] = {
46430,
59413,
},
["Repulsão de Espancamento de Ahune e Neve"] = {
46433,
},
["Exibir Globo de Transporte"] = {
46439,
},
["Clarão de Trevas"] = {
46442,
49668,
59004,
170784,
},
["Suscetível à eletricidade: Crédito pela Morte Direto para o Jogador"] = {
46443,
},
["Suscetível à eletricidade: Efeito de Script de Lançar no Mestre"] = {
46444,
},
["Suscetível à eletricidade: Crédito pela Morte por Ajudante"] = {
46445,
},
["Suscetível à eletricidade: Cancelar Aura do Poder da Tempestade"] = {
46446,
},
["Efeito de Portal: Baixo Naxxanar"] = {
46447,
},
["Efeito de Portal: Naxxanar Superior"] = {
46448,
47277,
},
["Efeito de Portal: Cidade-templo"] = {
46449,
},
["Portal: Baixo Naxxanar"] = {
46450,
},
["Portal: Alto Naxxanar (Horda)"] = {
46451,
},
["Portal: Cidade-templo de En'kilah"] = {
46452,
},
["Calafrio de granizo"] = {
46458,
46576,
},
["Marca do Assassino"] = {
46459,
143480,
145561,
},
["Calafrio de Granizo, Interno"] = {
46465,
},
["Teleportar e Transformar"] = {
46473,
},
["Sacrifício de Anveena"] = {
46474,
},
["Ativar Protetor Gumélion"] = {
46475,
},
["Protetor Gumélion Ativado"] = {
46476,
},
["Raio de Naxxanar 1"] = {
46477,
},
["Bofetada Infecciosa"] = {
46481,
},
["Raio de Naxxanar 2"] = {
46482,
},
["Doença Volátil"] = {
46483,
46484,
},
["O Apanhador de Almas da Grande Mãe"] = {
46485,
},
["Evocar Alma de Gnomo"] = {
46488,
},
["Raio de Naxxanar 3"] = {
46521,
},
["Estouro Congelante"] = {
46541,
73297,
321893,
},
["Aura Congelante"] = {
46542,
46885,
236589,
236590,
373817,
395953,
},
["Evocar Vagonete"] = {
46545,
},
["Ativar Reconstituidor Interdimensional"] = {
46547,
},
["Pancada"] = {
46548,
46566,
49966,
142996,
181305,
185780,
187165,
187167,
201152,
209904,
224666,
236367,
236368,
257556,
260615,
273569,
316218,
319843,
338005,
345627,
363377,
409281,
415753,
},
["Calafrio, Alterador Interno"] = {
46549,
},
["Suscetível à eletricidade: Ao Cumprir Missão"] = {
46550,
},
["Disparo Matador"] = {
46557,
},
["Forma Sagrada"] = {
46565,
248948,
},
["Bofetada de Vento"] = {
46568,
138764,
286540,
330389,
385036,
470182,
},
["[DND] Ribbon Pole Dancer XP"] = {
46570,
},
["Queimar Grãos"] = {
46574,
},
["Evocar Grão de Algures"] = {
46575,
},
["Ferido"] = {
46577,
77619,
96691,
97424,
119812,
120151,
130763,
130851,
138919,
138920,
145350,
146635,
148128,
155569,
163790,
168215,
170027,
182726,
186049,
189201,
190251,
191344,
191483,
197704,
198115,
200536,
208619,
209720,
214528,
218268,
219413,
224111,
224547,
227009,
229079,
233061,
233537,
233839,
235560,
245970,
246309,
250085,
253801,
255521,
255800,
258141,
261835,
267154,
273873,
279598,
282382,
284887,
284888,
297249,
297945,
298676,
298686,
298687,
300342,
303714,
309890,
310672,
316842,
330726,
336702,
342271,
346304,
352852,
352980,
354060,
355453,
365354,
370226,
373659,
376708,
377142,
377945,
384892,
400221,
400363,
403831,
405388,
406717,
421805,
423371,
425050,
426863,
429895,
430252,
431433,
432546,
434087,
434094,
439663,
449762,
450011,
450014,
457023,
463181,
464179,
464180,
469737,
471685,
1213275,
1213280,
1225980,
1231078,
1232107,
1232120,
1237385,
1239143,
1241225,
1254652,
1254653,
1254654,
1265409,
1267027,
1277862,
1289046,
1300800,
1300807,
1301648,
1301650,
1303807,
1303841,
},
["Gelo da Morte"] = {
46578,
46579,
46629,
46662,
},
["Cosmético – Comer"] = {
46581,
},
["Cosmético – Beber"] = {
46583,
70620,
},
["Quase Morto"] = {
46586,
},
["Ninja Grenade [PH]"] = {
46590,
},
["Semblante Heroico"] = {
46591,
},
["Summon Ahune Lieutenant"] = {
46592,
},
["Míssil e Raio do Fogo-fátuo"] = {
46593,
},
["Summon Ice Stone Lieutenant, Trigger"] = {
46595,
},
["Escudo Eterno"] = {
46596,
},
["Diamante Tempesterra Eterno"] = {
46597,
},
["Guiar Veículo Hardcoded"] = {
46598,
86319,
125095,
125684,
237873,
305112,
},
["Feniquinha"] = {
46599,
179160,
},
["Mana Âmbar de Fogocéu"] = {
46600,
},
["Diamante Fogocéu Incandescente"] = {
46601,
},
["Forçar Míssil de Voo do Fogo-fátuo"] = {
46603,
},
["Recipiente de Peste do Tilingaste Simulado"] = {
46606,
},
["Arpão de Draco"] = {
46607,
156973,
},
["Dragão Vermelho"] = {
46620,
},
["Táxi Worg"] = {
46621,
},
["Evocar Saque de Ahune, Heroico"] = {
46622,
},
["Evocar Míssil do Saque de Ahune, Heroico"] = {
46623,
},
["Raio de Gavinha Verde"] = {
46624,
},
["Varredura com Asa"] = {
46625,
46626,
46627,
373725,
373734,
373737,
},
["Falcostruz Branco Veloz"] = {
46628,
},
["Exercício de Arremesso de Tocha"] = {
46630,
},
["Cavalgar Worg"] = {
46631,
},
["Quebrar Gelo"] = {
46637,
46638,
47030,
204710,
},
["Jogador Boneco para Draco Azul"] = {
46641,
},
["5.000 Moedas de Ouro"] = {
46642,
},
["Foice Gélida"] = {
46643,
207230,
283556,
372331,
1230930,
1230933,
1237388,
1237652,
},
["Maximizar Lealdade e Felicidade do Ajudante"] = {
46649,
},
["Abrir Porta dos Fundos de Brutallus"] = {
46650,
46652,
},
["Campeão do Grito Infernal"] = {
46655,
46656,
},
["Retirante de Taunka'le"] = {
46657,
46658,
},
["Evocar Retirante"] = {
46659,
},
["Chamusquito Apagado"] = {
46660,
},
["Bola de neve enorme"] = {
46661,
},
["Ação Aleatória do Evacuado"] = {
46663,
46669,
},
["Raio Cosmético do Portal"] = {
46664,
85273,
97703,
},
["Raio do Portal do Nexus"] = {
46665,
},
["Evocar Refugiado"] = {
46667,
},
["IUPI!"] = {
46668,
98842,
134815,
290058,
290167,
423942,
},
["Monstro de Transbórea"] = {
46670,
},
["Gatilho de Capturar"] = {
46673,
},
["Subjugado"] = {
46675,
75039,
150847,
254703,
291289,
339408,
339843,
387244,
428064,
436142,
441439,
1289624,
},
["Travessia de Transbórea Concluída"] = {
46676,
},
["Evacuado Alcança Ermo das Serpes"] = {
46677,
},
["Vômito de Draco, Periódico"] = {
46678,
},
["Cosmético – Fogo Azul de Pólio Baixo"] = {
46679,
},
["Kebab Torrado de Urso"] = {
46684,
},
["Tundra Boreana – Missão – Esfolar Thassarian"] = {
46685,
},
["Criar Espreitador Dimensional Domado"] = {
46686,
},
["Ursobúrguer Suculento"] = {
46688,
},
["Criar Chama de Luaprata"] = {
46689,
},
["Criar Chama da Exodar"] = {
46690,
},
["Filhote de Draco Subjugado"] = {
46691,
},
["Desaparecimento do Evacuado"] = {
46692,
},
["Despir Auras"] = {
46693,
84680,
143049,
},
["Separação da Alma"] = {
46695,
},
["Entregar Draco"] = {
46696,
},
["Botas-foguete Xtremas Lite"] = {
46697,
},
["Não Requer Munição"] = {
46699,
},
["Quebrando"] = {
46700,
111453,
132414,
132415,
132416,
132417,
132418,
132419,
132420,
132421,
144229,
173533,
186538,
210028,
210989,
217073,
220045,
220046,
220047,
232182,
234177,
249518,
252320,
284290,
311972,
312001,
312003,
317649,
417201,
433144,
1266675,
1266676,
},
["Ping de Finalização de Draco"] = {
46702,
},
["Completar Imolação"] = {
46703,
},
["Bola de Fogo de Raelorasz"] = {
46704,
},
["Destruir Todos os Dracos"] = {
46707,
},
["Completou todas as Missões de Tocha"] = {
46709,
},
["Definir Bandeira: Todas as missões de devolver tocha foram concluídas"] = {
46711,
},
["Transmutar Metais"] = {
46713,
},
["Transmutar Elementos"] = {
46714,
},
["Transmutar Gemas"] = {
46715,
},
["Espreitador Dimensional de Estimação"] = {
46716,
},
["Morcego de Estimação"] = {
46717,
},
["Javali de Estimação"] = {
46718,
46758,
},
["Ave Carniceira de Estimação"] = {
46719,
},
["Gato de Estimação"] = {
46720,
},
["Falcodrago de Estimação"] = {
46721,
},
["Arraia Etérea de Estimação"] = {
46722,
},
["Ave de Rapina de Estimação"] = {
46723,
},
["Raptor de Estimação"] = {
46724,
67424,
67426,
},
["Assolador de Estimação"] = {
46725,
},
["Escorpídeo de Estimação"] = {
46726,
},
["Serpente de Estimação"] = {
46727,
},
["Aranha de Estimação"] = {
46728,
},
["Serpente Alada de Estimação"] = {
46729,
},
["Lobo de Estimação"] = {
46730,
325767,
},
["Cosmético – Soco"] = {
46731,
},
["Verificação de Tapa"] = {
46732,
46733,
},
["Espancamento – Derrubar para"] = {
46734,
},
["Spank – Force Bunny To Knock You To"] = {
46735,
},
["Tempo Personalizado"] = {
46736,
46737,
46738,
46739,
46740,
},
["Aura de Teleporte"] = {
46750,
231399,
231402,
},
["Tundra Boreana – Missão – Transformar em Valanar"] = {
46753,
},
["Abrir Prisão Arcana"] = {
46760,
},
["Facção – Ódio Próprio (10 s)"] = {
46761,
},
["Forçar Prisão Arcana"] = {
46764,
},
["Cosmético – Sangue Subaquático"] = {
46767,
},
["Soldado Adormecido"] = {
46769,
},
["Fogo Líquido de Eluna"] = {
46770,
},
["Calcinação Flamejante"] = {
46771,
},
["Estatueta – Jabuti Empíreo"] = {
46775,
},
["Estatueta – Javali de Kório"] = {
46776,
},
["Estatueta – Serpente Carmesim"] = {
46777,
},
["Estatueta – Pantera de Cantonegro"] = {
46778,
},
["Estatueta – Albatroz Espuma-marinha"] = {
46779,
},
["Jabuti Empíreo"] = {
46780,
},
["Javali de Kório"] = {
46782,
},
["Serpente Carmesim"] = {
46783,
},
["Pantera de Cantonegro"] = {
46784,
},
["Albatroz Espuma-marinha"] = {
46785,
48983,
},
["Disfarce Fantasma de Ahune"] = {
46786,
},
["Concentrador de Poder Azul"] = {
46789,
},
["Mate Loguhn: Missão Cumprida"] = {
46791,
},
["Mate Loguhn: Script de Missões Concluídas"] = {
46792,
},
["Ativar Concentração de Poder"] = {
46793,
},
["Aparência de PNJ – Harmonia Telúrica da Aliança"] = {
46794,
},
["Aparência de PNJ – Harmonia Telúrica da Horda"] = {
46795,
},
["Escudo Flamejante Azul"] = {
46796,
},
["Missão – Tundra Boreana – Preparar Carrinho de Explosivos"] = {
46797,
},
["Missão – Tundra Boreana – Evocar Carrinho de Explosivos"] = {
46798,
},
["Missão – Tundra Boreana – Evocar Carrinho de Explosivos – Fogo"] = {
46799,
},
["Missão – Tundra Boreana – Evocar Escavador do Flagelo"] = {
46800,
},
["Abrir Portal de Shattrath"] = {
46801,
},
["Talassita Régia"] = {
46803,
},
["Estado de Escudo Ígneo Negro"] = {
46804,
},
["Fraqueza de Madregos"] = {
46805,
},
["Transformação de Madregos"] = {
46806,
},
["Fazer Fantasma de Ahune Explodir"] = {
46809,
},
["Núcleo Congelado é Atingido"] = {
46810,
},
["Abertura do Portal"] = {
46811,
318897,
419600,
421205,
423825,
},
["Táxi - Plataforma Gelarra para Escudo de Transitus"] = {
46813,
},
["Gelarra para Transitus"] = {
46814,
},
["Lançar Pedregulho"] = {
46815,
50843,
52338,
55818,
57618,
59464,
59733,
59742,
62306,
67440,
75023,
78371,
84562,
84662,
84769,
93763,
114906,
124993,
125000,
133008,
145569,
150883,
150887,
150894,
150899,
150918,
160142,
166197,
166198,
166205,
166207,
167722,
177116,
177122,
177290,
186148,
190601,
213803,
226232,
257656,
257657,
257658,
264252,
264259,
269124,
269652,
270663,
270825,
271009,
271915,
274521,
275313,
275314,
275778,
275829,
276116,
279824,
279992,
280111,
280478,
280481,
280482,
282424,
282425,
282431,
288529,
288530,
320210,
341463,
358228,
358229,
358230,
388182,
388183,
388843,
420497,
420499,
420648,
426613,
428893,
440452,
450338,
450452,
454815,
470050,
470054,
1270550,
1270551,
1270552,
1270848,
1292233,
1305947,
1305948,
1305949,
},
["Criar Totem de Issliruk"] = {
46816,
},
["Cadáver de Entropius"] = {
46819,
},
["Lançar Árvore"] = {
46820,
},
["Labareda para Luz"] = {
46821,
},
["Ignição da Nascente do Sol!"] = {
46822,
71183,
},
["Fim de Aura de Madregos"] = {
46823,
},
["Missão de Encaminhamento do Guardião das Chamas"] = {
46825,
},
["Missão de Encaminhamento do Protetor das Chamas"] = {
46826,
},
["Grande Dançarino das Chamas"] = {
46827,
},
["Dança do Braseiro, Grande"] = {
46828,
},
["Fogos de Artifício e Área de Fogo do Mastro da Fita"] = {
46829,
},
["Aura do Lançador de Fogos de Artifício do Mastro da Fita, Longo"] = {
46830,
},
["Mana Peçonhento"] = {
46831,
},
["Eclipse Súbito"] = {
46832,
},
["Ira de Eluna"] = {
46833,
64823,
103919,
105073,
105075,
202911,
202912,
202916,
202917,
238519,
241243,
357439,
422534,
},
["Bônus de Recrescimento de Restauração"] = {
46834,
},
["Aura do Lançador de Fogos de Artifício do Mastro da Fita"] = {
46835,
},
["Pura Morte de Shattrath"] = {
46837,
46838,
},
["Luz Cegante de Shattrath"] = {
46839,
46840,
},
["Fuga para a Ilha de Quel'Danas"] = {
46841,
},
["Desaparecimento de Lacaios"] = {
46843,
},
["Fogos de Artifício do Poste de Fita"] = {
46847,
},
["Sinalizador de Raelorasz"] = {
46849,
},
["Bônus de Choque Sagrado"] = {
46851,
58000,
},
["Música do Poste de Fita"] = {
46852,
46896,
},
["Malygos em Gelarra"] = {
46853,
},
["Portal de Fogovil"] = {
46875,
229742,
245590,
},
["Teleporte para Ápice"] = {
46877,
},
["Atrasador de Evocar Repulsão da Lança de Gelo"] = {
46878,
},
["Teleporte para o Sacrário da Bruxa"] = {
46879,
46883,
},
["Teleporte para o Platô da Nascente do Sol"] = {
46880,
46884,
},
["Teleporte para Ápice."] = {
46881,
},
["Evocar Garrafa do Ahune"] = {
46888,
},
["Evocar Engradado do Ahune"] = {
46889,
},
["Erro – Não se pode fazer isso sobre uma montaria."] = {
46890,
},
["Evocar Saque de Ahune, Garrafas"] = {
46891,
},
["Evocar Saque de Ahune, Heroico, Garrafas"] = {
46892,
},
["Impacto do Pedregulho"] = {
46895,
47007,
80054,
139281,
},
["Bola de Fogo do Dragão"] = {
46900,
},
["Indicador de Alvo (Cosmético)"] = {
46901,
},
["Teleporte de Malygos"] = {
46902,
},
["Apagar Fogueira (Kit de Arte)"] = {
46903,
},
["Fogueira Leve (Kit de Arte)"] = {
46904,
},
["Evocar Objeto de Colisão"] = {
46905,
132606,
196986,
339261,
366152,
367430,
1271468,
1312653,
1312874,
},
["Raio da Agulha de Mana"] = {
46906,
},
["Estado de Portal Vil do Chefe"] = {
46907,
},
["Punhos de Titã"] = {
46917,
49152,
},
["Sopro Gelado"] = {
46925,
49888,
},
["Hálito Congelante!"] = {
46926,
49886,
},
["Cosmético – Tranquilidade"] = {
46928,
},
["Chamado do Frascotauro"] = {
46929,
},
["Cosmético – Escudo de Força Arcana (Azul)"] = {
46933,
},
["Cosmético – Escudo de Força Arcana (Azul x2)"] = {
46934,
},
["Pescando Gelo"] = {
46935,
},
["Verificar Captura da Bandeira"] = {
46936,
46937,
},
["Baba de sangue"] = {
46940,
},
["SDC Luaprata L70ETC Missão Cumprida NOVA"] = {
46956,
},
["Cosmético – Atordoamento (Permanente)"] = {
46957,
54852,
68352,
68369,
},
["Raio de Serpe Arcana"] = {
46960,
},
["Summon Ice Chest Bunny"] = {
46961,
},
["SDC Luaprata L70ETC Boneco NOVO"] = {
46962,
},
["Arremessar Camisa"] = {
46963,
},
["Kill Ice Chest Bunny"] = {
46964,
},
["Force Players to Kill Ice Chest Bunny"] = {
46965,
},
["Estado de Banimento Roxo - Fôlego"] = {
46967,
},
["Poste de Fita Fogo de Artifício"] = {
46969,
},
["SDC Luaprata L70ETC Ao Checar Missão"] = {
46970,
},
["Poste de Fita Fogo de Artifício (Anel)"] = {
46971,
},
["Evocar Faísca de Verão"] = {
46972,
},
["SDC Incentivar L70ETC de Luaprata"] = {
46974,
},
["Cavando a Neve"] = {
46976,
46977,
},
["Missão – Tundra Boreana – Táxi do Crepúsculo"] = {
46978,
},
["Permanecer Submerso"] = {
46981,
},
["Disparo de Fuzil Relâmpado"] = {
46982,
},
["Cosmético – Falar – Teste"] = {
46990,
},
["Random Circumference Point Tree Trunk"] = {
46992,
},
["Random Circumference Point Tree Leaf"] = {
46993,
},
["Random Circumference Point Small Tree"] = {
46994,
},
["Missão - FX Master Explosão de Árvore"] = {
46995,
},
["Invisibilidade dos Taunka"] = {
46996,
},
["Ver Invisibilidade dos Taunka"] = {
46997,
},
["Mestre da Invisibilidade do Ermo das Serpes"] = {
46998,
},
["Detectar Invisibilidade do Ermo das Serpes"] = {
46999,
},
["Emanações Nóxias"] = {
47002,
110292,
110295,
162501,
162903,
176371,
176373,
176374,
270030,
},
["Criar Pedregulho"] = {
47003,
},
["Foguete de Fogos de Artifício Vermelhos"] = {
47004,
},
["Arremessar Pedregulho"] = {
47005,
48431,
62245,
63484,
79671,
81632,
82394,
82546,
82547,
83946,
83947,
83948,
85589,
148717,
148751,
148752,
148753,
148767,
149042,
149043,
149451,
149831,
167719,
167723,
168270,
168279,
232232,
232233,
240018,
244890,
244893,
244988,
244989,
269793,
269794,
279436,
279437,
282679,
282680,
282815,
282816,
287705,
288095,
288278,
310768,
323336,
383232,
383233,
403283,
406669,
407131,
412416,
412418,
412475,
412477,
412589,
422796,
},
["Crédito por Lançar Pedregulho"] = {
47009,
},
["Juramento de Sangue da Horda"] = {
47010,
},
["Forçar Lançamento para Evocar Bino"] = {
47011,
},
["Dádiva dos Gigantes"] = {
47012,
},
["Evocar Bino"] = {
47013,
96605,
},
["Extensão da Atenção do Bino"] = {
47014,
},
["Carneiro do Ermo das Serpes"] = {
47015,
47016,
},
["Transformação Taunka"] = {
47022,
47023,
47024,
},
["Extensão da Atenção"] = {
47025,
},
["Bino Simulado 01"] = {
47027,
},
["Taunka Enfrente-me"] = {
47028,
},
["Taunka Jurado"] = {
47029,
},
["Pique-pega com Troll"] = {
47031,
},
["Dissimulação de Bino"] = {
47032,
},
["Aliado Presa Vermelha"] = {
47033,
},
["Aliado Patálgida"] = {
47034,
},
["Apagar"] = {
47035,
183878,
209080,
224730,
279531,
279532,
407658,
414140,
},
["Elekk de Guerra Veloz"] = {
47037,
},
["Almas do Ar Capturadas"] = {
47038,
},
["Restaurar Diário"] = {
47039,
},
["Montar Jaula"] = {
47042,
},
["Flauta dos Anciãos"] = {
47043,
},
["Cosmético – Estado Confuso Visual (Grande)"] = {
47044,
},
["Evocar Jaula do Caçador de Recompensas"] = {
47045,
},
["Pedra do Alquimista do Guardião"] = {
47046,
},
["Pedra do Alquimista do Feiticeiro"] = {
47048,
},
["Pedra do Alquimista do Redentor"] = {
47049,
},
["Pedra do Alquimista do Assassino"] = {
47050,
},
["Esmeralda Espuma-marinha Vigorosa"] = {
47053,
},
["Esmeralda Espuma-marinha Estável"] = {
47054,
},
["Lumepedra Temerária"] = {
47055,
},
["Olho-de-leão Veloz"] = {
47056,
},
["Sedução Fogosa"] = {
47057,
},
["Pedra Decifradora de Runas"] = {
47058,
},
["Altaneiro da Lua Serena: Agroar Arqueiro"] = {
47060,
},
["Profecia da Placa Rúnica"] = {
47062,
47063,
47064,
},
["Cancelar Sedução Fogosa"] = {
47065,
},
["Quem são eles: Crédito Pela Morte do Iniciado Sombrio"] = {
47068,
},
["Quem são eles: Crédito Pela Morte do Operário Sombrio"] = {
47069,
},
["Quem são eles: Crédito Pela Morte do Conselheiro Sombrio"] = {
47070,
},
["Substituir Jura de Sangue"] = {
47093,
},
["Vasculhe os cadáveres: Criar Efeitos Pessoais do Caça-magos"] = {
47096,
},
["Teleporte de Agulha de Mana"] = {
47097,
47324,
47325,
},
["Injunção de Oacha'noa"] = {
47098,
},
["Mordida de Yormungar"] = {
47099,
56103,
},
["Chamusquito de Verão Obtém Incenso"] = {
47104,
},
["Dar Incenso Faísca de Verão"] = {
47107,
},
["Eliminar Retorno de Energia"] = {
47108,
},
["Evocar Imagem de Drakuru"] = {
47110,
},
["Crescimento do Chamusquito"] = {
47114,
},
["Script Lançar Evocação da Imagem de Drakuru"] = {
47117,
},
["Prever Drakuru"] = {
47118,
47150,
47317,
47406,
},
["Drakuru (Missão Invis)"] = {
47119,
},
["Evocar Fogo-fátuo de Ragnaros"] = {
47120,
},
["Drakuru de Detecção de Faixa"] = {
47122,
},
["Evocar Faísca do Festival"] = {
47123,
},
["Estado de Expressão: Nadar Rápido"] = {
47127,
},
["Núcleo da Serpe das Cinzas"] = {
47128,
},
["Lanterna Totêmica"] = {
47129,
},
["Preparar Sismógrafo"] = {
47130,
},
["Beacon Totem"] = {
47131,
},
["Ghost Wolf"] = {
47133,
254414,
},
["Quest Complete"] = {
47134,
204099,
204101,
206864,
247289,
255197,
261514,
},
["Raio de Altaneiro da Lua Serena para Arcanimus"] = {
47137,
},
["Manusear: Não está em Missão mas tem Aura de Lançamento de Tocha"] = {
47143,
},
["[PH] Teleport: Valgarde -> Menethil"] = {
47144,
},
["[PH] Teleport to Theramore Dock"] = {
47145,
},
["[PH] Teleport: Stormwind -> Valiance Keep"] = {
47146,
},
["[PH] Teleport: Menethil -> Valgarde"] = {
47148,
},
["Script Lançar Evocação da Imagem de Drakuru 02"] = {
47149,
},
["[PH] Teleport: Valiance Keep -> Stormwind"] = {
47151,
},
["[PH] Teleport: Valiance Keep -> Westguard"] = {
47152,
},
["[PH] Teleport: Westguard -> Valiance Keep"] = {
47153,
},
["Esmagado!"] = {
47154,
167847,
167862,
172129,
172130,
254876,
255828,
255833,
446139,
460430,
460643,
},
["[PH] Teleport: Durotar -> Warsong Hold"] = {
47155,
},
["[PH] Teleport: Warsong Hold -> Durotar"] = {
47156,
},
["[PH] Teleport: Vengeance Landing -> Warsong Hold"] = {
47157,
},
["[PH] Teleport: Warsong Hold -> Vengeance Landing"] = {
47158,
},
["Isca de Tu'u'gwar"] = {
47159,
},
["[PH] Teleport: Tirisfal -> Vengeance Landing"] = {
47160,
},
["[PH] Teleport: Vengeance Landing -> Tirisfal"] = {
47161,
},
["[PH] Teleport: Unu'pe -> Moa'ki"] = {
47162,
},
["[PH] Teleport: Moa'ki -> Unu'pe"] = {
47163,
},
["[PH] Teleport: Moa'ki -> Kamagua"] = {
47164,
},
["[PH] Teleport: Kamagua -> Moa'ki"] = {
47165,
},
["Convertendo Colheiteiro"] = {
47166,
},
["Evocar Coletor Convertido"] = {
47167,
},
["Forçar Prisão (Azul)"] = {
47169,
},
["Empalar Leviroth"] = {
47170,
},
["Brewfest - Dark Iron Attack - Assign Kill Credit"] = {
47171,
},
["Cosmético – Sangue Subaquático (sem som)"] = {
47172,
},
["Brewfest - Dark Iron Attack - Intro -  Assign Kill Credit"] = {
47173,
},
["Infectar Troll do Gelo"] = {
47176,
},
["Efeito Pestilento em Si"] = {
47178,
},
["Sr. Pinote Vira Almoço"] = {
47184,
},
["Iluminação Espiritual"] = {
47189,
},
["[UNUSED]Toalu'u's Spiritual Incense"] = {
47190,
},
["Queiminação"] = {
47207,
68277,
73671,
134907,
},
["Queiminação Crédito pela Morte"] = {
47208,
},
["Cavando em Busca de Comida"] = {
47209,
47210,
47211,
},
["Evocar Cria"] = {
47212,
224445,
},
["Evocar Lebre Nevinhal"] = {
47213,
},
["Efeito de Queiminação"] = {
47214,
},
["Infusão Rúnica"] = {
47215,
48846,
},
["Presas Perfurantes"] = {
47216,
330391,
392053,
392054,
461850,
},
["Raiva Espumante"] = {
47217,
66759,
86872,
111405,
182666,
228174,
278143,
},
["Preparado para Teleporte"] = {
47219,
},
["msg de ERRO do Gatilho do Canal do Mastro da Fita"] = {
47227,
},
["Paraquedas de Exercício do Biela"] = {
47228,
},
["Criar Grogue Escuro de Mack"] = {
47244,
},
["Esterco"] = {
47254,
47255,
},
["Carta em Chamas"] = {
47256,
},
["Prisão Anub'ar"] = {
47272,
},
["Prisão da Bruma Boreal"] = {
47273,
},
["Evocar Lúrido"] = {
47276,
},
["Portal: Alto Naxxanar (Aliança)"] = {
47278,
},
["Tundra Boreana – Missão – Últimos Ritos Crédito"] = {
47279,
},
["Vidro Brilhante"] = {
47280,
},
["Tsunami de Oacha'noa's"] = {
47281,
},
["Abrasamento"] = {
47285,
78810,
101089,
101092,
101093,
148430,
148468,
186505,
186510,
251445,
254384,
},
["Beber Cerveja"] = {
47290,
174780,
174781,
175197,
271692,
271693,
403452,
436802,
1232892,
},
["Coletando Sangue Negro de Yogg-Saron"] = {
47291,
},
["Cria o Olho dos Profetas"] = {
47293,
},
["Evocar Aranhas Draconídeas"] = {
47302,
},
["Evocar Invasor Anub'ar"] = {
47303,
},
["Estandarte de Batalha Brado Guerreiro"] = {
47304,
},
["Carga Explosiva Potente"] = {
47305,
47306,
},
["Drakuru de Detecção de Faixa 02"] = {
47308,
},
["Missão – Objeto de Evocação de Explosão de Yormungar"] = {
47309,
47924,
47925,
},
["Desarme do Cervatroz"] = {
47310,
},
["Missão – Gerador de Feitiço de Explosão de Yormungar"] = {
47311,
},
["Evocar Carne de Yormungar"] = {
47315,
},
["Script Lançar Evocação da Imagem de Drakuru 03"] = {
47316,
},
["Evocar Mamute Ferido"] = {
47318,
},
["Lançar Pedregulho 2"] = {
47320,
},
["Feitiço de Teste do Ermo das Serpes 01"] = {
47321,
},
["Generic Dummy – (10y) – LAB"] = {
47323,
},
["Criar Item – Paraquedas de Exercício do Biela"] = {
47326,
},
["Pedestal TAR – Armadura, Tecido e Couro"] = {
47327,
},
["Na Mosca!"] = {
47328,
101871,
267022,
},
["Compulsão Rúnica"] = {
47329,
},
["Aura Gigante (Visual)"] = {
47330,
},
["Tem Cerveja Escura da Cerevísia"] = {
47331,
},
["Lançar Pedregulho 3"] = {
47332,
},
["Enviar Primeira Caneca"] = {
47333,
176346,
},
["Ley Line Beam (no cast kit)"] = {
47334,
},
["Visual do Impacto do Ciclone (Azul)"] = {
47335,
},
["Morte do Manipulador do Cristal"] = {
47336,
55801,
55803,
55805,
},
["Summon Fizzcrank Bomber Escort"] = {
47337,
},
["Alvo do Teleporte do Paraquedas do Biela"] = {
47338,
},
["Enviar Segunda Caneca"] = {
47339,
},
["Atordoamento da Cerevísia"] = {
47340,
},
["Solicitar Segunda Caneca"] = {
47344,
},
["Criar Cerveja Escura da Cerevísia"] = {
47345,
},
["Campo Arcano"] = {
47346,
},
["Pedestal TAR – Acessórios"] = {
47347,
},
["Pedestal TAR – Encantamentos"] = {
47348,
},
["Pedestal TAR – Gemas"] = {
47349,
},
["Pedestal TAR – Mercadorias Diversas"] = {
47350,
},
["Pedestal TAR – Armadura, Malha e Placas"] = {
47351,
},
["Pedestal TAR – Glifos, Tecido e Couro"] = {
47352,
},
["Pedestal TAR – Glifos, Malha e Placas"] = {
47353,
},
["Pedestal TAR – Armas"] = {
47354,
},
["Snowfall Elk Credit"] = {
47664,
},
["Pedestal TAR – Organizador da Arena"] = {
47355,
},
["Pedestal TAR – Senhor das Feras"] = {
47356,
},
["Pedestal TAR – Mestre de Pagamentos"] = {
47357,
},
["Pedestal TAR – Teleportador"] = {
47358,
},
["Pedestal TAR – Treinamento, Druida"] = {
47359,
},
["Pedestal TAR – Treinamento, Caçador"] = {
47360,
},
["Pedestal TAR – Treinamento, Mago"] = {
47361,
},
["Pedestal TAR – Treinamento, Paladino"] = {
47362,
},
["Pedestal TAR – Treinamento, Sacerdote"] = {
47363,
},
["Pedestal TAR – Treinamento, Ladino"] = {
47364,
},
["Pedestal TAR – Treinamento, Xamã"] = {
47365,
},
["Pedestal TAR – Treinamento, Bruxo"] = {
47366,
},
["Pedestal TAR – Treinamento, Guerreiro"] = {
47367,
},
["Pedestal TAR – Promotor de Lutas"] = {
47368,
},
["Aura de Controle de Enviar Caneca"] = {
47369,
},
["Seletor de Alvo de Enviar Caneca"] = {
47370,
176341,
},
["Cerveja Escura da Cerevísia"] = {
47371,
47376,
},
["Enviar Caneca Espumante DESATIVADO"] = {
47372,
},
["Estado do Ritual do Xamã Crepuscular"] = {
47373,
},
["Anel de Controle do Foco da Linha do Meridiano"] = {
47374,
},
["Evocar Capanga de Cervatroz"] = {
47375,
},
["Atordoamento da Cerevísia (consumir cerveja)"] = {
47377,
},
["Glória dos Antepassados"] = {
47378,
},
["Bênção da Bruma Boreal"] = {
47379,
},
["Salto da Bruma Boreal"] = {
47380,
},
["Checagem de Reagente (Mojo Congelado)"] = {
47381,
},
["Evocar Máquina Toupeira de Thor Modan"] = {
47384,
47385,
},
["Checagem de Reagente (Mojo do Zim'bo)"] = {
47386,
},
["Evocar Anão de Ferro Atacante"] = {
47387,
},
["Checagem de Reagente (Mojo Desesperado)"] = {
47389,
},
["The Focus on the Beach: Ley Line Focus Bunny Beam"] = {
47390,
},
["Informação da Linha do Meridiano"] = {
47391,
47473,
47636,
},
["O foco na praia: Missão Cumprida"] = {
47392,
},
["O foco na praia: Script de Cumprimento da Missão"] = {
47393,
},
["Bênção de Karun"] = {
47394,
},
["Invisibilidade da Bruma Boreal"] = {
47395,
},
["Ver Invisibilidade da Bruma Boreal"] = {
47396,
},
["Evocar Carcaça"] = {
47400,
},
["Abrindo a Prisão da Bruma Boreal"] = {
47402,
},
["Drakuru de Detecção de Faixa 03"] = {
47403,
},
["Máquina Toupeira de Thor Modan (Alt)"] = {
47404,
},
["Script Lançar Evocação da Imagem de Drakuru 04"] = {
47405,
},
["Desarme do Cervatroz (pré-lançar)"] = {
47407,
},
["Checagem de Reagente (Mojo Sagrado)"] = {
47408,
},
["Desarme do Cervatroz (crescer)"] = {
47409,
},
["Gatilho de Toupeira de Thor Modan"] = {
47410,
},
["Desarme do Cervatroz (girar)"] = {
47411,
},
["Destrancando a Prisão Anub'ar"] = {
47412,
},
["Summon Fizzcrank Bomber Flyby 01"] = {
47413,
},
["Summon Fizzcrank Bomber Flyby 02"] = {
47414,
},
["Invisibilidade de Agmar"] = {
47417,
47418,
},
["Sopro da Serpe Gélida"] = {
47420,
47421,
174092,
},
["Chamar Mantícora de Batalha Kor'kron"] = {
47423,
},
["Comandante de Ala Kor'kron"] = {
47424,
},
["Visual do Caçador Serpe Gélida"] = {
47428,
},
["Indigerível"] = {
47430,
},
["Capturar Cria de Yormungar"] = {
47431,
},
["Revanche do Minerador"] = {
47432,
},
["Flight"] = {
47433,
50296,
50345,
54421,
54422,
55034,
57403,
60534,
},
["Azulão"] = {
47434,
47438,
},
["Raspar Cuspe Corrosivo"] = {
47435,
},
["Perdição das Mangraferas"] = {
47441,
63507,
},
["Embarrilado!"] = {
47442,
51413,
},
["Guincho Pestilento"] = {
47443,
47444,
},
["Tirado do Barril"] = {
47445,
},
["Cuspe Corrosivo"] = {
47447,
47611,
222473,
222474,
238666,
387012,
391800,
394620,
394622,
462231,
462232,
462233,
1217633,
1218066,
1218067,
1228198,
1240565,
1240566,
1240567,
1291405,
1291478,
1293292,
1293295,
1293979,
1294089,
1295193,
},
["Aparecimento do Carniçal Reanimado"] = {
47448,
},
["Forçar Cria de Yormungar Capturada"] = {
47451,
},
["Canal do Ritual do Xamã Crepuscular"] = {
47452,
},
["Summon Fizzcrank Fighter"] = {
47453,
},
["Kit de Socorrista de Campo"] = {
47454,
},
["Evocar Nativo Morsano"] = {
47455,
},
["Feitiço de Transformação em Worgen"] = {
47456,
},
["Transformação em Worgen – Masculino"] = {
47457,
},
["Transformação em Worgen – Feminino"] = {
47458,
},
["Estado de Escudo de Força Azul"] = {
47459,
},
["Fizzcrank Pilot - Gett Off Plane"] = {
47460,
},
["Canal do Tecedor de Runas"] = {
47463,
},
["Autoatordoamento do Carniçal Reanimado"] = {
47466,
},
["Amuleto de Controle do Foco da Linha do Meridiano"] = {
47469,
},
["Atop the Woodlands: Ley Line Focus Bunny Beam"] = {
47472,
},
["Estrangular"] = {
47476,
51131,
55314,
55334,
66018,
68265,
91791,
155614,
155615,
155618,
187749,
265639,
320601,
1306144,
},
["Mordisco"] = {
47481,
91800,
116069,
260563,
263856,
295953,
301234,
332656,
335863,
340631,
346861,
382477,
466308,
},
["Abaixar-se"] = {
47484,
83010,
91838,
},
["Agendamento de Teleporte da Máquina Toupeira"] = {
47489,
},
["Visual do Sifão de Vida"] = {
47503,
},
["Summon Mole Machine PoV Bunny"] = {
47512,
},
["Evocar Máquina Toupeira"] = {
47514,
62899,
62919,
265404,
267936,
433642,
433643,
435558,
1217905,
1217906,
},
["Égide Divina"] = {
47515,
47753,
},
["Esconder e Cavar Jogador da Máquina Toupeira"] = {
47521,
},
["Teleporte de Máquina Toupeira ao Glutão Implacável"] = {
47523,
},
["Detectar Demônios"] = {
47524,
},
["Congelar Mente"] = {
47528,
53550,
173047,
282151,
283490,
413672,
},
["Casca dos Andarilhos"] = {
47530,
},
["Tremer Câmera - Pequeno"] = {
47533,
105196,
143583,
210428,
460795,
},
["Encolher-se de Medo"] = {
47534,
54196,
72321,
342900,
},
["Enlevo"] = {
47536,
1256849,
1256851,
1256853,
1257067,
1257068,
1257128,
1286687,
1286688,
},
["Penitência"] = {
47540,
47666,
47750,
47757,
47758,
54518,
54520,
66097,
66098,
69905,
69906,
71139,
135928,
135929,
163290,
163291,
165721,
171130,
171131,
172098,
172099,
175944,
176067,
176472,
176474,
186499,
186720,
186723,
186724,
196997,
196998,
197419,
198070,
222410,
222411,
222416,
234607,
234611,
241463,
241466,
262878,
262879,
270501,
279093,
279094,
279095,
279096,
279097,
279098,
281469,
284578,
284588,
284593,
284594,
284595,
284596,
286440,
286441,
286461,
315418,
315419,
332737,
1232567,
1232571,
},
["Extrair Poder"] = {
47542,
48508,
48627,
118018,
119355,
119360,
119387,
122547,
122551,
124014,
124967,
180185,
196090,
216976,
216977,
216978,
216983,
227503,
227961,
227963,
227973,
227974,
227975,
227976,
229576,
229577,
231522,
231541,
231610,
242734,
269116,
314115,
332372,
332373,
332376,
332387,
332388,
332403,
332432,
332433,
},
["Prisão Gélida"] = {
47543,
47854,
135289,
178077,
179056,
197644,
287496,
},
["Manopla do Pináculo Utgarde Periódico"] = {
47546,
},
["Efeito de Manopla do Pináculo Utgarde"] = {
47547,
},
["Criar Casca dos Andarilhos"] = {
47550,
},
["Nuvem Congelante"] = {
47563,
47574,
47579,
47593,
47594,
60020,
},
["Energizar Arma Rúnica"] = {
47568,
89831,
172986,
317230,
392962,
392963,
1230959,
1231100,
},
["Fortalecer os Antigos: Ao Interagir Boneco para Andarilho das Matas"] = {
47575,
},
["Dispersão"] = {
47585,
52972,
65544,
79811,
120044,
156868,
164444,
165766,
173206,
201250,
201251,
201257,
373016,
397275,
397276,
397278,
},
["Totalmente Congelado"] = {
47589,
47591,
76615,
76894,
78177,
79335,
127416,
134334,
136892,
141407,
141410,
143775,
143776,
143777,
159257,
159283,
159350,
185114,
185115,
185116,
206603,
207074,
276748,
285704,
285708,
287159,
287490,
288004,
289963,
289964,
290089,
290090,
314884,
372517,
373022,
373593,
373933,
374401,
389203,
391446,
397912,
458741,
1235682,
1255497,
1285777,
1287413,
1303635,
},
["Periódico da Nuvem Congelante (Esquerda)"] = {
47590,
},
["Periódico da Nuvem Congelante (Direita)"] = {
47592,
},
["Cosmético - Raio de Espírito Tecahuna"] = {
47601,
},
["Evocar Antigo Rei Drakkari"] = {
47602,
},
["Quebra-runas de Gavrocha"] = {
47604,
},
["No alto dos bosques: Missão Cumprida"] = {
47614,
},
["No alto dos bosques: Script de Missão Concluída"] = {
47615,
},
["Inoculação de Vida Selvagem"] = {
47627,
47628,
},
["Cuspe de Peçonha de Tecahuna"] = {
47629,
},
["Talismã de Controle do Foco da Linha do Meridiano"] = {
47634,
},
["The End of the Line: Ley Line Focus Bunny Beam"] = {
47635,
},
["O fim da linha: Missão Cumprida"] = {
47637,
},
["O fim da linha: Script de Missão Cumprida"] = {
47638,
},
["Partículas Espirituais (Roxo), super grande"] = {
47651,
},
["Crédito de Urso Ártico"] = {
47665,
},
["Despertar Subchefe"] = {
47669,
},
["Gortok Desperto"] = {
47670,
},
["Potente de Vigor"] = {
47672,
},
["Vínculo de Visão de Movimento"] = {
47673,
},
["Acessar Console de Controle"] = {
47674,
},
["Recentemente Inoculado"] = {
47675,
},
["Pouso do Jogador da Máquina Toupeira"] = {
47676,
},
["Túnel de Yormungar Passivo"] = {
47677,
},
["Broca de Gelo Passivo"] = {
47678,
},
["Agro Drakkari Antigo"] = {
47681,
},
["Rune Credit 1"] = {
47682,
},
["Rune Credit 2"] = {
47683,
},
["Rune Credit 3"] = {
47684,
},
["Rune Credit 4"] = {
47685,
},
["Fenda Caótica Visual"] = {
47686,
},
["Aura da Fenda Caótica"] = {
47687,
47733,
},
["Estouro de Energia Caótica"] = {
47688,
},
["Evocar Evocador de Lacaios da Máquina Toupeira"] = {
47690,
},
["Evocar Selecionador de Alvo da Máquina Toupeira"] = {
47691,
},
["Evocar Aparição Arcana"] = {
47692,
},
["Aparecimento – Raio Azul"] = {
47693,
227547,
},
["Correntes de Cristal"] = {
47698,
50997,
57050,
},
["Casca de Cristal"] = {
47699,
137552,
137633,
137648,
398391,
},
["Geada de Cristal"] = {
47700,
},
["Soar Gongos"] = {
47701,
},
["União Profana"] = {
47702,
47703,
50254,
},
["Grã-feiticeira Telestra (Arcano) Visual"] = {
47704,
},
["Grã-feiticeira Telestra (Fogo) Visual"] = {
47705,
},
["Grã-feiticeira Telestra (Gelo) Visual"] = {
47706,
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
["Clone de Telestra Morre (Fogo)"] = {
47711,
},
["Clone de Telestra Morre (Gelo)"] = {
47712,
},
["Clone de Telestra Morre (Arcano)"] = {
47713,
},
["Telestra Reaparece"] = {
47714,
},
["Modelo de Encantamento"] = {
47715,
},
["Carga de Cervatroz"] = {
47718,
},
["Drenar Gelo"] = {
47722,
},
["Tirar Gelo"] = {
47724,
50239,
},
["Farpa de Gelo"] = {
47729,
56937,
441380,
441382,
441383,
441385,
443722,
},
["Efeito do Gongo"] = {
47730,
},
["Aura de Evocação da Fenda Caótica"] = {
47732,
47742,
},
["Estouro de Energia Caótica Carregada"] = {
47737,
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
["Fechar Fendas"] = {
47745,
},
["Maldição de Jin'arrak"] = {
47746,
},
["Carregar Fendas"] = {
47747,
},
["Escudo do Abismo"] = {
47748,
},
["Combinar Partes do Diagrama"] = {
47752,
},
["Disciplina do Escudo"] = {
47755,
197045,
},
["Poço Gravitacional"] = {
47756,
47765,
79244,
79245,
79249,
79251,
79332,
79333,
83572,
83578,
89496,
92475,
95760,
132965,
175931,
175932,
186085,
225927,
225929,
225938,
246333,
246334,
246335,
246336,
246338,
246339,
249468,
395771,
396051,
396052,
396460,
396477,
396478,
1232394,
1255851,
1255854,
1255855,
1285488,
1285591,
1285594,
1285595,
1285630,
1285936,
1285937,
1285938,
},
["Aura de Luz do Ferro Negro, Azul"] = {
47759,
},
["Aura de Luz do Ferro Negro, Vermelha"] = {
47760,
},
["Efeito do Poço Gravitacional"] = {
47764,
},
["Cosmético - Raio do Espírito de Gan'jo"] = {
47767,
},
["Missão da Máter do Cavaleiro Sem Cabeça Aceita"] = {
47768,
},
["Jogar Dado"] = {
47770,
},
["Evento da Máter"] = {
47771,
},
["Bomba de Fogo"] = {
47773,
54684,
56934,
59234,
102263,
102482,
114696,
181887,
181888,
181999,
182005,
182281,
182516,
183821,
188697,
188698,
188699,
190377,
245316,
256375,
256377,
256381,
257006,
257008,
263167,
263176,
263177,
263178,
263179,
263378,
455052,
},
["Cavaleiro Sem Cabeça – Crédito de Missão, 2"] = {
47775,
},
["Jogue os Dados"] = {
47776,
95214,
},
["Soprar Neve"] = {
47778,
},
["Teleporte da Fortaleza Brado Guerreiro - Subir para o Nível Superior"] = {
47783,
},
["Teleporte da Fortaleza Brado Guerreiro - Descer para o Nível do Solo"] = {
47785,
},
["Distinção do Lorde Supremo"] = {
47786,
47787,
},
["Espírito Guardião"] = {
47788,
48153,
97983,
122845,
289623,
289626,
1247928,
},
["Armadilha Arcana"] = {
47789,
47790,
199765,
207137,
223784,
223785,
223787,
232986,
232987,
232988,
235914,
235917,
235922,
287411,
1238301,
},
["Arremessar Passageiro"] = {
47792,
62324,
195628,
},
["Evocar Golem de Guerra"] = {
47794,
},
["Purificação Fria"] = {
47795,
},
["Crédito de Carga do Golem de Guerra"] = {
47797,
},
["Evocar Vestígios de Múmia"] = {
47798,
},
["Carregar Golem de Guerra"] = {
47799,
},
["Teste de Proxy do Passageiro"] = {
47803,
},
["Raiva Imponente"] = {
47806,
},
["Foco de Cura"] = {
47807,
1247166,
},
["Mina Terrestre do Brado Guerreiro"] = {
47839,
},
["Cosmético – Aura de Fantasma Roxa"] = {
47840,
},
["Serra-carne"] = {
47849,
47909,
52054,
52055,
},
["Raio Flagelador"] = {
47850,
},
["Rota de Voo – Escudo de Transitus até Promontório Âmbar"] = {
47851,
},
["Rota de Voo – Escudo de Transitus até Fortaleza Brado Guerreiro"] = {
47852,
},
["Rota de Voo – Escudo de Transitus até Bastilha Valentia"] = {
47853,
},
["Maior de Velocidade"] = {
47898,
74256,
},
["Supervida"] = {
47900,
},
["Vitalidade de Tuskarr"] = {
47901,
},
["Sangue e Trovão"] = {
47902,
128206,
128207,
128210,
384277,
},
["Óleo Excepcional de Mana"] = {
47904,
},
["Evocar Golem de Guerra Carregado"] = {
47910,
},
["PEM"] = {
47911,
},
["Você é um...! (Pai)"] = {
47912,
},
["Você é um...! (PNJ)"] = {
47913,
55720,
55721,
55722,
55723,
55724,
55725,
55726,
55727,
},
["Montar no Zumbi"] = {
47914,
},
["Criar Zumbi Pestilento"] = {
47915,
},
["Combustível"] = {
47916,
99296,
272584,
272586,
277735,
},
["Controle de Tanque de Cerco"] = {
47917,
47963,
},
["Chamar Retalhador do Xink"] = {
47919,
},
["Retalhador do Xink"] = {
47920,
},
["Lançar Lâminas Serrilhadas"] = {
47921,
},
["Imunidade do Furiamalho"] = {
47922,
},
["Atordoado"] = {
47923,
65918,
78320,
154403,
164106,
204833,
206361,
211328,
220876,
238574,
262964,
265396,
280372,
285248,
311225,
311722,
315207,
316482,
333930,
338719,
347999,
365127,
365472,
372162,
375320,
377605,
378144,
382437,
385486,
406276,
421159,
442293,
444416,
448977,
451984,
461005,
463855,
469959,
473338,
1214201,
1215194,
1220897,
1222735,
1222894,
1234701,
1235707,
1236587,
1240079,
1245280,
1254899,
1256130,
1283974,
1287544,
1287582,
1288328,
1289584,
1291560,
1291583,
1293856,
1297796,
1298568,
1304390,
1306221,
},
["Você NÃO É um ...! (Jogador)"] = {
47926,
},
["[DND] Force Response - Salute (2. Emote)"] = {
47928,
},
["[DND] Force Response - Salute (1. Target)"] = {
47933,
},
["[DND] Force Response - Salute (0. Aura)"] = {
47934,
},
["Destruir Núcleo de Força"] = {
47935,
},
["Lâmina Retorcida"] = {
47938,
416996,
416998,
417003,
429398,
1240684,
1240709,
},
["Recolher Lenha"] = {
47939,
66795,
160906,
161011,
275164,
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
200338,
200551,
200571,
224900,
},
["Resgatar Soldado Ferido"] = {
47962,
},
["Kit de Reparos Emergenciais"] = {
47966,
291601,
},
["Soldado Resgatado"] = {
47967,
47968,
},
["Ajustar!"] = {
47969,
},
["Sangue de Loguhn"] = {
47970,
},
["O fogo líquido de Eluna: Fogo Azul"] = {
47972,
},
["Baluarte do Senhor da Guerra"] = {
47975,
},
["Raio de Conversão Flagelador"] = {
47976,
},
["Vassoura Mágica"] = {
47977,
},
["Abrir Jaula de Dun Argol"] = {
47978,
},
["Revocar Passageiros"] = {
47980,
},
["Táxi Hipogrifo para Invergarde"] = {
48013,
},
["Círculo Demoníaco"] = {
48018,
60854,
62037,
104163,
149989,
227724,
227725,
227726,
227732,
237249,
268358,
1213640,
},
["Círculo Demoníaco: Teleporte"] = {
48020,
1213645,
1262866,
},
["Cristal de Harmonização do Meridiano"] = {
48021,
},
["Libertar Alma"] = {
48022,
173803,
182355,
327185,
364592,
1314358,
},
["Montaria do Cavaleiro Sem Cabeça"] = {
48025,
},
["Elekk de Guerra Preto"] = {
48027,
},
["Missão do Mestre de Runas Reclusivo Cumprida"] = {
48028,
},
["Holofote da Cervejeira"] = {
48032,
},
["Holofote da Cervejeira Negra"] = {
48033,
},
["Destruir Estrutura de Invergarde"] = {
48034,
48035,
},
["Evocar a Cervejeira"] = {
48041,
68270,
101286,
178422,
286577,
},
["Evocar a Cervejeira Negra"] = {
48042,
68271,
101285,
286542,
286555,
},
["Orbe Visual"] = {
48044,
},
["Usar Câmera"] = {
48046,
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
["Imbuir Oferenda"] = {
48052,
},
["Enredar"] = {
48053,
99800,
},
["Iniciar Evento de Gortok"] = {
48055,
},
["Espírito Esportivo: Participante (Efeito)"] = {
48056,
},
["Espírito Esportivo: Vencedor (Efeito)"] = {
48057,
},
["Flor de Cristal"] = {
48058,
},
["Colocar Oferenda"] = {
48059,
50564,
121172,
179799,
179800,
325839,
325842,
},
["Jin'arrak se Alimenta"] = {
48060,
},
["Summon Offering Bunny"] = {
48061,
},
["Disfarce de Feitor da Runa Férrea"] = {
48064,
},
["Vagem"] = {
48082,
},
["Visual do Sacerdote Corvo"] = {
48083,
},
["Frio Intenso"] = {
48094,
48095,
},
["Sopro de Fogo Cristalino"] = {
48096,
57091,
},
["Aquecendo"] = {
48107,
56489,
158849,
173425,
179365,
179366,
183103,
195989,
201157,
224586,
224588,
346513,
423896,
1234200,
},
["Embalo de Fogo!"] = {
48108,
371924,
},
["Recarga de Rapidez da Natureza Reduzida (Xamã)"] = {
48109,
},
["Pergaminho do Intelecto"] = {
48114,
},
["Pergaminho de Versatilidade"] = {
48116,
},
["Pergaminho de Revocação"] = {
48129,
48248,
60320,
60321,
60322,
60323,
60324,
60325,
60326,
60327,
60328,
60329,
60330,
60331,
60332,
60333,
60334,
60335,
},
["Sopro Venenoso"] = {
48133,
59271,
63226,
63551,
144892,
454831,
454832,
470826,
470827,
1307204,
},
["Salpico de Ácido"] = {
48136,
59272,
183401,
183407,
183417,
202447,
202448,
},
["Visual da Carne do Canibalizar"] = {
48141,
},
["Aura Esquecida"] = {
48143,
},
["Jogadores Vencem – A – Evocar Planos do Anão Ferro Negro"] = {
48145,
},
["Aumentar Som de Conflagração do Cavaleiro"] = {
48148,
},
["Som de Conflagração do Cavaleiro"] = {
48149,
},
["Bunny Immolation"] = {
48150,
},
["Guarda Corvo"] = {
48154,
220982,
},
["Espírito Esportivo: Participante"] = {
48163,
},
["Espírito Esportivo: Vencedor"] = {
48164,
},
["Fogo Interior"] = {
48168,
165720,
375577,
387017,
423539,
423543,
423547,
427346,
427347,
428916,
428932,
429091,
429103,
429158,
429159,
430189,
444608,
1240031,
},
["Assombrar"] = {
48181,
171788,
183357,
1238499,
1238607,
1238767,
1238768,
1238918,
1239196,
},
["Bênção da Luz"] = {
48183,
54323,
71773,
71797,
182235,
182236,
220058,
241712,
286551,
319160,
334943,
1263768,
1278136,
1303796,
},
["Canal de Arugal"] = {
48185,
},
["Aura de Controle de Desaparecimento da Cervejeira"] = {
48186,
},
["You're a...! (Player Test #2)"] = {
48187,
},
["Ampola de Praga"] = {
48188,
59122,
286260,
286263,
286267,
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
178175,
192513,
203315,
268452,
268459,
289012,
341792,
341793,
343652,
400163,
},
["Fogo da Retidão"] = {
48198,
334936,
335481,
338556,
1227162,
1248715,
1307443,
1307446,
1307447,
1307449,
1316402,
1316403,
1316404,
1316405,
1320624,
1320642,
},
["Localizar Zumbi"] = {
48199,
},
["Aura do Curador"] = {
48200,
},
["Jogar Praga"] = {
48201,
},
["Canal de Enfurecimento Total de Arugal"] = {
48202,
},
["Kodo Entregue"] = {
48203,
48204,
},
["Cerveja Amarga"] = {
48208,
68272,
110168,
118256,
},
["Bomba Empesteada"] = {
48211,
48212,
69582,
71088,
83021,
289897,
289898,
},
["Fogo de Esfola-dragão Idoso"] = {
48213,
},
["Amostrar Energia"] = {
48218,
},
["Baralho de Ladinos"] = {
48221,
48234,
48235,
48236,
48238,
92241,
},
["Esmagar"] = {
48222,
48223,
48224,
49639,
50234,
59330,
64146,
64147,
65038,
65201,
73166,
106382,
106384,
106385,
107913,
122082,
122774,
123848,
124068,
137504,
138765,
150660,
151446,
151447,
151963,
152417,
152486,
152489,
165783,
165956,
165957,
166839,
175012,
180183,
180184,
187819,
188081,
188887,
195350,
216348,
220626,
226287,
250685,
250686,
251450,
254093,
254094,
257254,
260282,
260508,
270818,
272348,
272746,
273664,
278193,
283604,
283606,
283609,
283610,
289906,
292897,
296613,
296614,
297301,
299041,
299308,
303165,
303820,
307471,
307476,
313033,
313132,
317027,
326399,
334961,
355822,
356888,
358784,
358968,
358969,
372056,
401361,
429021,
435794,
445879,
446131,
446136,
450100,
450101,
450102,
450103,
450104,
455975,
456649,
1213850,
1213852,
1213853,
1213854,
1215267,
1239360,
1249707,
1258260,
1258264,
1258474,
1266814,
1266957,
1266964,
1266985,
1267026,
1320888,
1320889,
},
["Executar Renegado Prisioneiro"] = {
48227,
},
["Pegar Esqueleto"] = {
48232,
48285,
},
["Baralho de Espadas"] = {
48239,
48240,
48242,
48244,
92242,
},
["Talhar Crânio"] = {
48245,
},
["Tarô Misterioso"] = {
48247,
},
["Lançamento de Cerveja da CervaFest"] = {
48249,
},
["Finta Arriscada"] = {
48250,
},
["Protótipo de Aguilhão Neural"] = {
48252,
},
["Impacto do Protótipo de Aguilhão Neural"] = {
48254,
},
["Rugido Definhante"] = {
48256,
59267,
183270,
241962,
253433,
253787,
330118,
},
["Runa de Asvior"] = {
48262,
},
["Veterano da Terceira Guerra"] = {
48263,
316714,
},
["Runa de Ubbi"] = {
48264,
},
["Avanço da Morte"] = {
48265,
124285,
245256,
311984,
343257,
441749,
441751,
441752,
},
["Preparação do Ritual"] = {
48267,
459296,
},
["Caixa de Ratos"] = {
48268,
},
["Evocar Canalizadora Ritual 1"] = {
48271,
},
["Que eles não se levantem!: Evocar Rato"] = {
48272,
},
["Evocar Canalizadora Ritual 2"] = {
48274,
},
["Evocar Canalizadora Ritual 3"] = {
48275,
},
["Ritual da Espada"] = {
48276,
54148,
54159,
},
["Golpe Ritual"] = {
48277,
48331,
59930,
},
["Velocidade Rodopiante"] = {
48279,
},
["Arremessar Arpão"] = {
48283,
59633,
76881,
99861,
195475,
197751,
209476,
294434,
343058,
354032,
354039,
},
["Jogar Esqueleto"] = {
48284,
},
["Talho Atroz"] = {
48286,
224701,
},
["Mordida Poderosa"] = {
48287,
59840,
135340,
210575,
270595,
},
["Esmagamento com Maça"] = {
48288,
50731,
123649,
},
["Rebenque da Ofensiva"] = {
48290,
},
["Putrefação Fétida"] = {
48291,
59300,
193367,
204910,
204911,
228397,
228838,
232408,
},
["Talho Negro"] = {
48292,
169621,
193211,
247157,
},
["Corrente do Flamarauto"] = {
48293,
},
["Controlar Aspersor de Praga"] = {
48296,
},
["Entregar Arreios"] = {
48297,
49285,
},
["Novas montarias: Torneira da Peste"] = {
48298,
},
["Novas montarias: Transformação do Cavalo de Guerra Descarnado"] = {
48304,
},
["Aparência do PNJ de Fofoca – Todos, Espírito Esportivo"] = {
48305,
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
334204,
},
["Raio do Escudo de Transitus"] = {
48310,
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
["Periódico de Procura da Hiena à Espreita"] = {
48314,
},
["Efeito de Procura da Hiena à Espreita"] = {
48315,
},
["Canalizar Espírito -> Ymiron"] = {
48316,
},
["Pesadelo"] = {
48319,
96670,
109955,
151174,
162802,
200180,
209769,
209911,
210314,
233168,
373391,
373394,
386648,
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
["Evocar Grom'thar, o Arauto do Trovão"] = {
48328,
},
["Criar Sementes Âmbar"] = {
48330,
},
["Macaqueando!"] = {
48332,
},
["Macaqueando"] = {
48333,
120210,
120213,
121513,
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
393301,
},
["Raio do Escudo de Transitus Ramal (E para D)"] = {
48344,
},
["Bombas de Mestre de Cerco"] = {
48345,
},
["Meios para um fim: Evocar Cupim da Família Levine"] = {
48346,
},
["Bombardeie as balistas: FX Mestre"] = {
48347,
},
["Expressar Exclamação"] = {
48348,
},
["Expressar Ponto"] = {
48349,
},
["Bombardeie as balistas: Arco da Balista"] = {
48351,
},
["Bombardeie as balistas: Quadro da Balista"] = {
48352,
},
["Bombardeie as balistas: Projétil da Balista"] = {
48353,
},
["Bombardeie as balistas: Roda da Balista"] = {
48354,
},
["Invisibilidade de Invergarde Tipo A"] = {
48355,
},
["Ver Invisibilidade de Invergarde"] = {
48356,
},
["Invisibilidade de Invergarde Tipo B"] = {
48357,
},
["Ver Invisibilidade de Invergarde Tipo B"] = {
48358,
},
["Bexiga de Respiração de Tua'kea"] = {
48359,
},
["Dano"] = {
48360,
106550,
250589,
326667,
332133,
},
["Aura de Agro do Aldeão de Invergarde Indefeso"] = {
48361,
48362,
},
["Resgatar Aldeão"] = {
48363,
},
["Comandante de Grifo de Invergarde"] = {
48365,
},
["Árvore da Vida"] = {
48371,
53691,
180987,
193180,
282298,
282976,
},
["Puncionar Ferimento"] = {
48374,
70278,
81087,
175987,
184252,
191231,
222786,
},
["Raio do Escudo de Transitus Ramal (D para E)"] = {
48375,
},
["Pancada Marteladora"] = {
48376,
52773,
},
["Efeito de Pesadelo"] = {
48379,
},
["Fonte Espiritual"] = {
48380,
48381,
59320,
59321,
241576,
241577,
},
["Gemidos da Casinha"] = {
48382,
},
["Criar Raio da Fonte Espiritual"] = {
48385,
},
["Evocar Fonte Espiritual"] = {
48386,
},
["Raio do Escudo de Transitus Centro do Impacto"] = {
48387,
},
["Chamar Grifo de Invergarde"] = {
48388,
},
["Desembarcar Aldeão"] = {
48397,
},
["O Burro e a Cenoura"] = {
48401,
48534,
48556,
},
["Velocidade do Corvo"] = {
48403,
},
["Marcador de Estação de Grifo de Invergarde"] = {
48404,
},
["Espírito Esportivo"] = {
48406,
},
["Essência de Competitividade"] = {
48408,
},
["Detonação Rúnica"] = {
48416,
48419,
55030,
55031,
62526,
62527,
237908,
237910,
237911,
237912,
237914,
239021,
},
["Drakuru de Detecção de Faixa 04"] = {
48417,
},
["Cupins da Família Levine"] = {
48427,
},
["Arremessar Pedregulho Ósseo"] = {
48430,
},
["Chamas Fumegantes"] = {
48454,
48460,
288924,
},
["Água Escaldante do Boticário"] = {
48455,
},
["Fumaça de Retalhador"] = {
48456,
},
["Centelhas de Retalhador"] = {
48457,
},
["Periódico de Centelhas de Retalhador"] = {
48458,
},
["Aura de Retalhador"] = {
48471,
},
["Transformar - Aparência de Ajudante Abrigado"] = {
48478,
},
["Tocha Verdejante"] = {
48481,
},
["Feridas Infectadas"] = {
48484,
58180,
172733,
177144,
177335,
177336,
202214,
345208,
345209,
354571,
1259113,
},
["Marujo da Ofensiva: Balde d'Água"] = {
48490,
},
["Disparar Flecha Mágica"] = {
48497,
48530,
},
["Transformar - Espectador Soldado Raso da Bastilha Valentia"] = {
48498,
},
["Eclipse (Solar)"] = {
48517,
},
["Eclipse (Lunar)"] = {
48518,
},
["Sinner's Folly Fire Bunny: Periodic Fire Aura"] = {
48522,
},
["Subir no Retalhador"] = {
48533,
60944,
65765,
272851,
283035,
288616,
},
["Curto-circuito"] = {
48548,
51832,
52177,
61513,
65865,
257879,
266031,
266032,
266034,
267068,
267069,
277318,
277334,
277338,
291169,
294185,
297127,
297128,
299822,
300879,
301155,
301158,
361544,
393815,
397918,
430120,
474487,
474490,
474492,
1299991,
},
["Cinzas de Vordrassil"] = {
48549,
},
["Evocar Espírito de Ursoc"] = {
48550,
},
["Martelo da Tempestade Vingativo"] = {
48551,
48552,
48553,
},
["Açoite Rompe-céus"] = {
48555,
},
["Tiro pela Culatra"] = {
48558,
138619,
284516,
460386,
460388,
1234014,
1234027,
1234029,
},
["Visual da Fúria Sombria"] = {
48582,
},
["Golpe Rochoso"] = {
48583,
126218,
317877,
},
["Evocar Evocador de Espírito Vingador"] = {
48586,
48587,
48588,
48589,
},
["Espíritos Vingadores"] = {
48590,
},
["Cura Total de Si Mesmo Periódico"] = {
48591,
468568,
},
["Evocar Espírito Vingador"] = {
48592,
48593,
},
["Evocar Flamarauto"] = {
48595,
},
["Morte do Espírito"] = {
48596,
},
["Deixa para Montar no Flamarauto"] = {
48598,
},
["Runa do Vínculo"] = {
48599,
48601,
},
["Montar no Flamarauto"] = {
48600,
},
["Ferro de Marcar do Alto Executor"] = {
48603,
},
["Turbinar"] = {
48604,
220188,
293930,
293938,
299588,
367561,
434415,
446764,
450453,
453617,
468246,
472457,
1260647,
},
["Deixa de Evocar Flamarauto"] = {
48606,
},
["Entrega de Retalhador"] = {
48610,
},
["Evocar Fantasma de Dalronn"] = {
48612,
},
["Evocar Fantasma de Skarvald"] = {
48613,
},
["Torture o torturador: Impacto do Ferro de Marcar do Alto Executor"] = {
48614,
},
["Essência Obsidiana"] = {
48616,
},
["Desaparecer Retalhador"] = {
48617,
},
["Corrida de Troncos Aliança 01"] = {
48621,
},
["Início de Corrida de Troncos da Aliança 01"] = {
48622,
},
["Visual de Nascimento Morto"] = {
48624,
},
["Coletando Minério Estranho"] = {
48625,
},
["Periódico de Evocar Monstros da Forquilha"] = {
48630,
59275,
},
["Evocar Guerreiro Ymarjar - O"] = {
48631,
48632,
},
["Evocar Arpoador Ymarjar - O"] = {
48633,
},
["Evocar Arpoador Ymarjar - L"] = {
48634,
},
["Evocar Mandingueiro Ymarjar - O"] = {
48635,
},
["Evocar Mandingueiro Ymarjar - L"] = {
48636,
},
["Gatilho de Lançar Arpão"] = {
48641,
},
["Brinquedo do Ajudante – Bola de Buscar - Gatilho de Mudar Ação"] = {
48646,
},
["Espelho Mágico da Banshee"] = {
48648,
48679,
},
["Brinquedo do Ajudante – Bola de Buscar - Venha Cá"] = {
48649,
},
["Pet Toy - Fetch Ball - Throw Ball"] = {
48650,
173368,
173388,
173409,
},
["Evocar Cavalo de Ducal"] = {
48651,
},
["Gatilho do Cavalo de Ducal"] = {
48652,
},
["Gatilho de Cavalo – PNJ"] = {
48653,
},
["Dessemelhança perfeita: Evocar Soldado do Sacerdote"] = {
48654,
},
["Dessemelhança perfeita: Evocar Soldado do Sacerdote e Creditar Crédito"] = {
48655,
},
["Óleo Incandescente"] = {
48677,
48764,
125427,
125428,
126369,
126528,
132737,
262612,
278119,
295347,
417499,
417500,
464973,
},
["Montar em Cavalo de Ducal"] = {
48678,
},
["Evocar Worgen do Arroio Prateado"] = {
48681,
},
["Fuga do Arroio Prateado – Dummy Periódico"] = {
48682,
},
["Periódico da Fuga do Arroio Prateado"] = {
48683,
},
["Imbuir Poder"] = {
48685,
300968,
},
["Baforada da Explosão Sangrenta"] = {
48686,
56840,
},
["Dessemelhança perfeita: Script de Missão Cumprida"] = {
48692,
},
["Dessemelhança perfeita: Missão Cumprida"] = {
48693,
},
["Estado de Imbuir Escudo de Poder"] = {
48695,
},
["Evocar Espírito Esportivo"] = {
48704,
},
["Brinquedo do Ajudante – Bola de Buscar - Tem a Bola"] = {
48708,
},
["Aura de Controle do Desaparecimento do Espírito Esportivo"] = {
48709,
},
["Evocar Batedor Libertado da Aliança"] = {
48710,
},
["Marco Destrutivo"] = {
48711,
},
["Bastão da Compulsão"] = {
48712,
},
["Forçado"] = {
48714,
},
["Evocar Esqueleto Fumegante"] = {
48715,
},
["Evocar Constructo Fumegante"] = {
48718,
},
["Coleira de Corda de Mascote"] = {
48722,
},
["A denúncia: Comandante Jardel Crédito pela Morte"] = {
48723,
},
["A denúncia: Comandante Jardel Ao Morrer"] = {
48724,
},
["A denúncia: Mestre Canhoneiro Zenão Crédito pela Morte"] = {
48725,
},
["A denúncia: Mestre Canhoneiro Zenão Ao Morrer"] = {
48726,
},
["A denúncia: Ferreiro Bonhomme Crédito pela Morte"] = {
48727,
},
["A denúncia: Ferreiro Bonhomme Ao Morrer"] = {
48728,
},
["A denúncia: Mestre de Estábulo Mercio Crédito pela Morte"] = {
48729,
},
["A denúncia: Mestre de Estábulo Mercio Ao Morrer"] = {
48730,
},
["Robô Teleguiado de Quarteirão"] = {
48731,
},
["Explosão de Mina"] = {
48732,
49321,
262348,
275096,
279826,
463740,
470687,
},
["Pulso Destrutivo"] = {
48733,
},
["Barragem Destrutiva"] = {
48734,
},
["Carga do Marco Destrutivo"] = {
48735,
},
["Robô Substituto"] = {
48737,
},
["Pisotear Runa Necromântica"] = {
48738,
},
["Primeiro Respondente da Falésia Invernal"] = {
48739,
},
["Plantar Dinamite"] = {
48740,
},
["Plantando Bomba da Mina Invergarde"] = {
48741,
},
["Explosão de Mina Invergarde"] = {
48742,
},
["Crédito do Túnel Superior da Mina Invergarde"] = {
48744,
},
["Crédito do Túnel Inferior da Mina Invergarde"] = {
48745,
},
["Drenar Mina Superior"] = {
48746,
},
["Drenar Mina Inferior"] = {
48747,
},
["Absorver Imagem"] = {
48748,
},
["Início de Corrida de Troncos da Aliança"] = {
48749,
},
["Imagem do Necrólito das Profundezas Flamejantes"] = {
48750,
},
["Corrida de Troncos Aliança 00"] = {
48751,
},
["Pesca de Ursos"] = {
48752,
224216,
245603,
},
["Cair em desgraça: Aura Simulada Sino Tocado"] = {
48753,
},
["Teleport to Nexus Rings DND"] = {
48755,
},
["Cair em desgraça: Aura Simulada Anel Beijado"] = {
48756,
},
["Cair em desgraça: Evocar Abade-mor Landgren"] = {
48757,
},
["Evocar Alvo de Pesca"] = {
48758,
224214,
},
["A Fall from Grace: Bunny Force Cast"] = {
48759,
},
["Teleport to Coldarra DND"] = {
48760,
},
["Imagem de Sacerdote Corvo Escarlate"] = {
48761,
48763,
},
["Cair em desgraça: Imagem de Sacerdote Corvo Escarlate – Mestre"] = {
48762,
},
["Cair em desgraça: Missões Concluídas"] = {
48765,
},
["Cair em desgraça: Script de Missões Concluídas"] = {
48769,
},
["Visão de Serinar"] = {
48770,
},
["Cair em desgraça: Crédito pela Morte"] = {
48771,
},
["Remover Disfarce de Serinar e Visão"] = {
48772,
},
["Cair em desgraça: Guiar Veículo do Abade-mor"] = {
48773,
},
["Cair em desgraça: Aceitar Missão"] = {
48774,
},
["Raio de Cura"] = {
48775,
98319,
98320,
98321,
98325,
98326,
98327,
261540,
262631,
},
["Corcel da Morte de Áquerus"] = {
48778,
445194,
},
["Ligar Retalhador"] = {
48779,
},
["Fogo Pequeno"] = {
48780,
151561,
174148,
},
["Neltharion's Flame Fire Bunny: Periodic Fire Aura"] = {
48786,
},
["Chama de Neltharion"] = {
48790,
},
["Míssil Pteridópsida"] = {
48791,
},
["Fortitude Congélida"] = {
48792,
58130,
58837,
66023,
292152,
},
["Efeito de Míssil Pteridópsida"] = {
48793,
},
["Visual de Pteridópsida"] = {
48795,
},
["Invisibilidade de Invergarde Tipo C"] = {
48796,
},
["Ver Invisibilidade de Invergarde Tipo C"] = {
48797,
},
["Espreitador Invisível de Míssil Pteridópsida"] = {
48798,
},
["Efeito de Espreitador Invisível de Míssil Pteridópsida"] = {
48799,
},
["Injetor Rúnico de Cura"] = {
48807,
67489,
},
["Morte Vinculadora"] = {
48808,
},
["Vida Vinculadora"] = {
48809,
},
["Desaparecimento de Alma Esquecida"] = {
48811,
},
["Renovar Escaramuçador"] = {
48812,
},
["Crédito pela Morte"] = {
48813,
51111,
52030,
52038,
52039,
52220,
52224,
52228,
52253,
52346,
52590,
52675,
52680,
53101,
55960,
59591,
59876,
60040,
60042,
63566,
64096,
64506,
65184,
66028,
66788,
67776,
68331,
68663,
70010,
70582,
70584,
70615,
71012,
71451,
73118,
74898,
75081,
75385,
75515,
76131,
77422,
77550,
77572,
77683,
78014,
78108,
78282,
78304,
78513,
83996,
84187,
84196,
84203,
84345,
84565,
85362,
85363,
85364,
85366,
85595,
85946,
88127,
88241,
88266,
88270,
88617,
88618,
88817,
88818,
89096,
89179,
89193,
89324,
89407,
89563,
89576,
89694,
90430,
91122,
91883,
92439,
93107,
93694,
94439,
94534,
97409,
149127,
153806,
159732,
162528,
167803,
180316,
},
["Ver Porta da Morte"] = {
48814,
},
["Criar Elixir de Herassombra"] = {
48828,
},
["Crédito do Camponês Esquecido"] = {
48829,
},
["Crédito do Carabineiro Esquecido"] = {
48830,
},
["Crédito do Cavaleiro Esquecido"] = {
48831,
},
["Crédito do Capitão Esquecido"] = {
48832,
},
["Renovar Infantaria"] = {
48845,
},
["Fúria Feral"] = {
48848,
144865,
324835,
324836,
327144,
327146,
},
["Rugido Assustador"] = {
48849,
59422,
143426,
151545,
152235,
171155,
380730,
386063,
448449,
448452,
1245765,
},
["Mordida Vingativa"] = {
48850,
},
["Golpe Sepulcral"] = {
48851,
48852,
59079,
59080,
},
["Pureza Curadora"] = {
48855,
},
["Talho Múltiplo"] = {
48856,
},
["Alto-comandante Haraldo Serpecida : Táxi de Bastilha da Guarda Oeste para Bastilha Invergarde"] = {
48862,
},
["Esplendor de Cura"] = {
48863,
},
["Aura do Esquecido"] = {
48864,
},
["Graça Perfumada"] = {
48865,
},
["Canção de Orik"] = {
48866,
},
["Ataque Enlouquecido"] = {
48867,
211338,
211339,
},
["Rapidez do Clamacéus"] = {
48868,
48874,
},
["Vingança de Bambino"] = {
48869,
},
["Gatilho de Evocar Aranhas Draconídeas"] = {
48870,
},
["Talho Mutilante"] = {
48873,
282484,
284221,
},
["Marca da Fera"] = {
48876,
48877,
59233,
59237,
},
["Talho Perfurante"] = {
48878,
},
["Chave do Retalhador Remanufaturado"] = {
48881,
},
["Espíritos Redimidos"] = {
48882,
},
["Bala de Canela de Ignimpacto"] = {
48889,
},
["JU.G.U.I.N.H.A."] = {
48890,
},
["Bala Reconfortante de Hortelã"] = {
48891,
},
["Quebra-queixo Vil"] = {
48892,
},
["Fumaça Azul"] = {
48901,
},
["Pulso da Corrida do Gigante Rúnico"] = {
48903,
},
["Efeito do Pulso da Corrida do Gigante Rúnico"] = {
48904,
},
["Quem São Eles: Lançar de Recrutador"] = {
48917,
},
["Parar na Parede de Geist"] = {
48918,
},
["Salto de Parede de Geist"] = {
48919,
},
["Mordida Atroz"] = {
48920,
279362,
392131,
392132,
1214068,
},
["Andar na Parede de Geist"] = {
48930,
},
["Zevra Veloz"] = {
48954,
49322,
},
["Efeito de Evocar de Recrute um Amigo"] = {
48955,
},
["Início da Corrida de Troncos da Horda 01"] = {
48960,
},
["Corrida de Troncos da Horda 01"] = {
48961,
},
["Seta Incandescente Periódico"] = {
48964,
},
["Chamado do Noctífero"] = {
48966,
48967,
48968,
48969,
48970,
48971,
48973,
140453,
},
["Seta Incandescente"] = {
48972,
},
["Queimar Cadáver"] = {
48974,
58515,
85555,
136711,
155377,
155379,
155731,
170933,
180071,
252452,
443881,
},
["Arremessar Lâmina Serrilhada"] = {
48984,
},
["Sorriso Ofuscante"] = {
49007,
},
["Obliterar"] = {
49020,
56061,
67725,
72360,
137747,
148785,
149312,
159335,
171715,
171716,
185173,
193019,
193023,
193024,
196316,
204042,
222024,
276113,
283520,
283521,
325461,
350733,
355352,
355357,
356292,
358619,
358622,
358640,
358965,
358966,
358982,
445507,
1215568,
1264082,
1264084,
1293553,
1293554,
1293555,
1293556,
1293557,
1293558,
},
["Mandíbula Raivosa"] = {
49021,
},
["abrirtampadearmadilha"] = {
49022,
},
["Arma Rúnica Dançante"] = {
49028,
81256,
192566,
377671,
1237032,
1237128,
1264353,
},
["fechartampadearmadilha"] = {
49030,
1318374,
},
["Efeito de Autodestruição"] = {
49033,
},
["Forma Decadente"] = {
49039,
50397,
287081,
},
["Ejetar Mestre"] = {
49057,
},
["Ataque do Robô-foguete"] = {
49058,
},
["Horda, Odiar Monstro (Parceiro de Treino) (>30% dos pontos de vida)"] = {
49059,
},
["Sermão de Hallard"] = {
49061,
49062,
},
["Incendiar Combustível"] = {
49063,
135862,
135868,
135872,
},
["Evocar Carniçal Frígido"] = {
49068,
},
["Controle de Tanque a Vapor"] = {
49078,
},
["Evocar Nuvem de Fumaça"] = {
49079,
},
["Inferno Rubi"] = {
49080,
49426,
},
["Desembarcar Soldado"] = {
49081,
},
["Aparecimento do Bombardeio do Inferno Rubi"] = {
49082,
},
["Efeito do Bombardeio do Inferno Rubi"] = {
49083,
},
["Crédito de Trabalhador Retardatário da Empreendimentos S.A."] = {
49093,
},
["Experiência Extracorpórea"] = {
49097,
},
["Serra Gris – Missão – Arugal Teleporta de Volta"] = {
49098,
},
["Evocar Cadáver Fétido de Troll"] = {
49103,
},
["Evocar Cadáver Parrudo"] = {
49104,
},
["Evocar Lança-sombras Revivido"] = {
49105,
},
["Veículo: Mecha de Ogiva"] = {
49107,
},
["Desembarcar Gnomo"] = {
49109,
},
["Colocar Abotocador do Flagelo"] = {
49114,
},
["Sobrecarga de Gnomo"] = {
49117,
},
["Gnomoxplosão"] = {
49118,
},
["Raio Ígneo"] = {
49119,
170509,
184699,
246536,
419300,
420234,
421398,
423258,
423649,
423653,
423656,
428886,
1291473,
},
["Plague Wagon Credit"] = {
49122,
},
["Crédito pela Morte Carroça Pestilenta"] = {
49123,
},
["Crédito de Missão de Teste – Feitiço de Sair de Veículo"] = {
49124,
},
["Infectar Troll"] = {
49125,
},
["Reviver Carniçal"] = {
49126,
217050,
217069,
},
["Canal do Evento de Arugal"] = {
49128,
},
["Canal de Rotação de Arugal"] = {
49129,
},
["Invisibilidade do Evento de Arugal"] = {
49130,
},
["Crédito de Missão por Experiência Extracorpórea"] = {
49131,
},
["Chama Incandescente (Cadáver Ardente)"] = {
49132,
},
["Desaparecimento dos Passageiros 2, 3, 4"] = {
49133,
},
["Dardo Tranquilizante"] = {
49134,
286378,
465183,
468009,
474272,
1217095,
1267019,
1292893,
1293370,
1293459,
1293461,
},
["Enviar Ping para Tatiana"] = {
49135,
},
["Montar em Cavalo de Tatiana"] = {
49138,
},
["Feitiço para Desmontar Cavalo de Tatiana"] = {
49159,
},
["Evocar Tatiana"] = {
49162,
},
["Instabilidade Perpétua"] = {
49163,
459376,
459461,
},
["Licantropia"] = {
49170,
},
["Instabilidade Violenta"] = {
49171,
},
["Espírito do Lobo"] = {
49172,
49173,
49180,
},
["Montar Ogiva Propelida a Foguete"] = {
49177,
},
["Evocar Manipulador do Cristal"] = {
49179,
},
["Mecha de Ogiva"] = {
49181,
},
["Impacto Uivante"] = {
49184,
53536,
61061,
61066,
79896,
107116,
165740,
172750,
237680,
283498,
283501,
310386,
314864,
315937,
316800,
},
["Metralhadora da 7ª Legião"] = {
49190,
49191,
},
["Draco Etéreo Vingativo"] = {
49193,
},
["Flecha Rubi"] = {
49197,
},
["Flecha Rubi Periódico"] = {
49199,
},
["Evocar Gárgula"] = {
49206,
52602,
61777,
317250,
1242147,
},
["A defesa do Templo do Repouso das Serpes: Evocar Defensor do Repouso das Serpes"] = {
49207,
},
["Aparecimento do Bombardeio de Chamas Incandescentes"] = {
49209,
},
["Efeito do Bombardeio de Chamas Incandescentes"] = {
49210,
},
["Chama Incandescente"] = {
49211,
},
["A defesa do Templo do Repouso das Serpes: Script de Personagem Lançar de Fofoca"] = {
49213,
},
["Autodestruir"] = {
49215,
49216,
158644,
174486,
177032,
185149,
296522,
},
["Iniciar Sequência de Autodestruição"] = {
49218,
},
["Criar Ar Eterno"] = {
49234,
},
["Impacto Rubi"] = {
49241,
},
["Criar Fogo Eterno"] = {
49244,
},
["Criar Água Eterna"] = {
49245,
},
["Criar Sombra Eterna"] = {
49246,
},
["Criar Vida Eterna"] = {
49247,
},
["Criar Terra Eterna"] = {
49248,
},
["Desmontar"] = {
49249,
162175,
162570,
164493,
165505,
175755,
215641,
226801,
316404,
371419,
377042,
442986,
443007,
443012,
473551,
1246642,
1258776,
1294988,
},
["Ejetar da Ogiva"] = {
49251,
},
["Fundir Cobalto"] = {
49252,
},
["Defensor do Repouso das Serpes de Montaria"] = {
49256,
},
["Barco da Aliança para Torpedo"] = {
49257,
},
["Fundir Saronita"] = {
49258,
},
["Desaparecimento de Motorista"] = {
49259,
},
["Desmontar Passageiro"] = {
49261,
50077,
50078,
50079,
50080,
50081,
},
["Crédito pela Morte de Ejeção da Ogiva"] = {
49262,
},
["Explosão de Velocidade"] = {
49264,
57092,
66179,
101483,
108843,
116592,
126305,
255718,
307055,
},
["Pendurar Cenoura selvagem"] = {
49266,
},
["Deixa para Montar Mustangue"] = {
49267,
},
["Montar no Mustangue das Terras Altas"] = {
49282,
},
["Passageiro de Grifo de Invergarde"] = {
49288,
},
["Evocar Carrinho Bate-bate"] = {
49289,
},
["Explosão de Torpedo"] = {
49290,
},
["Corrupção Rubi"] = {
49292,
101732,
},
["Batida de Carrinho"] = {
49293,
270842,
459589,
},
["Batida para MIM"] = {
49294,
49298,
},
["Batida Certeira"] = {
49296,
},
["Batida de Foguete do Carrinho"] = {
49297,
},
["Batida de Carrinho, localizar Alvo"] = {
49299,
},
["Destino da Batida Certeira do Carrinho"] = {
49302,
},
["Aumento de Velocidade de Voo"] = {
49303,
},
["Evocar Necromante Frígido"] = {
49304,
},
["Teleport to Boss 1 DND"] = {
49305,
},
["Regeneração Total de Mana"] = {
49307,
},
["Reiniciar Verificação de Manopla do Pináculo Utgarde"] = {
49308,
},
["Visual de Mina de Proximidade"] = {
49310,
},
["Visual de Pulso de Mina de Proximidade"] = {
49311,
},
["Domar Cavacorne"] = {
49312,
},
["Aura de Área de Mina de Proximidade"] = {
49313,
},
["Defensor do Repouso das Serpes Convocado"] = {
49314,
},
["Canhão de Gelo"] = {
49315,
49316,
75833,
},
["Jogadores Vencem – H – Evocar Planos do Anão Ferro Negro"] = {
49318,
},
["Assustar Mustangue das Terras Altas"] = {
49319,
},
["Remover Aura de Proximidade Visual"] = {
49320,
},
["Crédito por Espantar Mustangue das Terras Altas"] = {
49323,
},
["Destino da Batida Certeira do Carrinho (Míssil Temporizado)"] = {
49324,
},
["Batida de Carrinho, resolução"] = {
49325,
},
["Batida de Carrinho, cena de morte: Piloto"] = {
49326,
},
["Batida de Carrinho, cena de morte: destroços"] = {
49327,
},
["Batida de Carrinho, cena de morte, Piloto Acabado"] = {
49328,
},
["Evocar Carniçal Frígido Atacante"] = {
49329,
},
["Detonação de Mina"] = {
49330,
},
["Mina Seguidora de Ogivas"] = {
49332,
},
["Prisão de Gelo"] = {
49333,
69708,
69769,
250898,
373239,
397252,
397253,
397254,
397255,
397256,
397257,
397258,
397259,
397260,
397261,
397262,
454786,
454787,
},
["Visual de Canibalizar"] = {
49334,
},
["Defensor do Repouso das Serpes versão 2: Transformar em forma de dragão."] = {
49335,
},
["Batida de Carrinho, cena de morte: capotagem do carrinho"] = {
49336,
},
["Batida de Carrinho, cena de morte: capotagem do carrinho Parent"] = {
49337,
},
["Batida de Carrinho, cena de morte: fogo da capotagem do carrinho"] = {
49338,
},
["Torpedo da Horda de Crédito pela Morte"] = {
49340,
},
["Bombardeio de Sopro de Gelo"] = {
49343,
99745,
},
["Chamar Draco Esmeralda"] = {
49345,
},
["Sela do Draco Esmeralda"] = {
49346,
},
["Plantando Bolota-rubi"] = {
49349,
},
["Controle-remoto do Carrinho Bate-bate"] = {
49352,
},
["Batida de Carrinho, cena de morte: capotagem do carrinho Get Dest"] = {
49353,
},
["Efeito Secundário de Instabilidade Perpétua"] = {
49355,
},
["Decompor Carne"] = {
49356,
320390,
327548,
327549,
327550,
327551,
},
["Transformação de Montaria da CervaFest"] = {
49357,
},
["Teleporte: Pedregal"] = {
49358,
},
["Teleporte: Theramore"] = {
49359,
292018,
},
["Portal: Theramore"] = {
49360,
121858,
},
["Portal: Pedregal"] = {
49361,
121856,
},
["Efeito de Portal: Theramore"] = {
49362,
},
["Efeito de Portal: Pedregal"] = {
49363,
},
["Retornar à Terra"] = {
49364,
85390,
85454,
85456,
157554,
157555,
},
["Desestabilizar o Santuário Dragônico Lazúli"] = {
49367,
},
["Batida de Carrinho, cena de morte, Evocar Motorista e Chamas"] = {
49368,
},
["BOTM – Cerveja do Bosque – Ódio do Esquilo"] = {
49764,
},
["Defensor do Repouso das Serpes: Desestabilizar o Efeito do Santuário Dragônico Lazúli"] = {
49370,
},
["Barco da Horda para Torpedo"] = {
49372,
},
["Kodo de Montaria da CervaFest"] = {
49378,
},
["Grande Kodo da CervaFest"] = {
49379,
},
["Carro CR (Vermelho) Olhar e Acalmar"] = {
49384,
},
["Troca de Cupons da CervaFest"] = {
49387,
},
["Ogiva Goblínica"] = {
49389,
},
["Invis do Esqueleto"] = {
49399,
},
["Evocar Esqueleto do Jogador"] = {
49400,
},
["Arremessar Bola de Neve"] = {
49404,
56753,
145361,
191476,
275631,
383353,
383354,
1235404,
},
["Gatilho de Provocação de Invasor"] = {
49405,
},
["Efeito de Provocação de Invasor"] = {
49406,
},
["Estado de Poder Arcano"] = {
49411,
},
["Generic Quest Invisibility 1"] = {
49414,
163465,
382756,
},
["Generic Quest Invisibility 2"] = {
49415,
},
["Generic Quest Invisibility Detection 1"] = {
49416,
},
["Generic Quest Invisibility Detection 2"] = {
49417,
},
["Que de Montar em Draco Esmeralda"] = {
49427,
},
["Controlar Cachorro"] = {
49428,
},
["Forçar Lançamento de Controlar Cachorro"] = {
49429,
},
["Deixa da Evocação do Esqueleto"] = {
49430,
},
["Deixa para Montar no Esqueleto"] = {
49433,
},
["Montar no Esqueleto"] = {
49434,
},
["Batida de Carrinho, morte: enraizar e pacificar"] = {
49439,
},
["Batida de Carrinho, Batida"] = {
49440,
},
["Contador de Mortes de Carrinho"] = {
49444,
},
["Reiniciar Contador de Mortes de Carrinho"] = {
49446,
},
["Rede Guaxinante"] = {
49453,
},
["Evocar Invasor A"] = {
49456,
},
["Evocar Invasor B"] = {
49457,
},
["Evocar Invasor C"] = {
49458,
},
["Que de Montar em Draco Âmbar"] = {
49459,
},
["Sela do Draco Âmbar"] = {
49460,
},
["Chamar Draco Âmbar"] = {
49461,
},
["Chamar Draco Rubi"] = {
49462,
},
["Que de Montar em Draco Rubi"] = {
49463,
},
["Sela do Draco Rubi"] = {
49464,
},
["Agendamento de Portal da Máquina Toupeira"] = {
49466,
},
["Usar Controle Remoto do Cervatroz"] = {
49468,
},
["Summon Mole Machine Hearth PoV Bunny"] = {
49469,
},
["Beber Café"] = {
49472,
1224602,
1224604,
},
["Aura do Lar da Máquina Toupeira Já em Teleporte"] = {
49476,
},
["Teleporte de Máquina Toupeira ao Lar"] = {
49493,
},
["Ficar Sóbrio"] = {
49494,
177784,
217236,
},
["Torpedo da Aliança de Crédito pela Morte"] = {
49510,
},
["Táxi para o Recanto das Estrelas"] = {
49511,
},
["Canal de Imagem Heroica"] = {
49515,
49517,
49519,
49524,
49525,
},
["Carro CR (Qualquer) Olhar, Vibração"] = {
49516,
},
["Maldição da Vida"] = {
49527,
59972,
83562,
},
["Salva Sombria"] = {
49528,
59973,
85482,
102992,
148515,
148516,
165418,
222939,
242469,
270930,
270931,
270932,
1305982,
1305983,
},
["Ruína Súbita"] = {
49530,
81340,
461135,
},
["Olhos de Águia"] = {
49546,
},
["Guarnecer Metralhadora de Invergarde"] = {
49547,
},
["Raio de Gelo"] = {
49549,
59211,
99490,
134313,
134315,
134316,
134318,
134319,
134984,
170520,
191555,
205021,
208141,
232279,
269748,
299748,
299801,
377112,
377114,
377115,
377116,
398874,
},
["Chamar Soldado Ferido"] = {
49550,
},
["Agro de Carniçal Sem Mente"] = {
49552,
49553,
},
["Evocar Soldado Ferido"] = {
49554,
},
["Explodir Cadáver"] = {
49555,
49618,
59807,
59809,
},
["Pegar Soldado Ferido"] = {
49556,
},
["Enviar Ping para Carabineiro"] = {
49557,
},
["Elixir de Sangue de Worg"] = {
49559,
},
["Transformação em Worgen"] = {
49561,
81908,
84798,
304954,
},
["Penas de Garraérea"] = {
49566,
},
["Garra da Morte"] = {
49575,
49576,
51399,
53276,
55719,
57602,
57603,
57604,
61094,
64429,
64430,
64431,
66017,
70564,
75814,
79894,
99123,
101397,
101987,
111570,
111573,
113021,
117757,
117758,
136934,
143403,
143404,
143405,
168562,
168563,
191650,
214455,
228348,
243487,
243912,
246250,
247679,
278284,
282126,
284345,
284346,
311977,
313629,
313636,
313641,
313642,
323831,
359098,
361126,
397224,
397225,
397226,
404852,
404854,
1233502,
1265009,
1265014,
1265314,
},
["Círculo da Vida: Evocar Garraérea Reencarnado"] = {
49581,
},
["Comandante de Metralhadora"] = {
49584,
},
["Sementes da Fúria da Natureza"] = {
49587,
},
["Toque da Vida"] = {
49617,
},
["O que cria também destrói: Banir Alvo"] = {
49620,
},
["Efervescência"] = {
49623,
},
["Sinalizador do Bravo"] = {
49625,
},
["Sinalizador do Sargento"] = {
49634,
},
["Reação de Força de Coureador"] = {
49640,
},
["Grifo da Ofensiva"] = {
49641,
},
["Rédeas de Grifo da Ofensiva"] = {
49642,
},
["Runa Guardiã"] = {
49643,
},
["Golpe Guardião"] = {
49644,
119843,
},
["Presença de Yogg-Saron"] = {
49646,
},
["Evocar Fissura"] = {
49648,
1259023,
},
["Efeito de Evocar Fissura"] = {
49649,
},
["Rachadura"] = {
49656,
76785,
76786,
161596,
161597,
161598,
161600,
161605,
213214,
213217,
213219,
248583,
364380,
381405,
381440,
381446,
381454,
381597,
381679,
406484,
1246076,
},
["Autoteleporte"] = {
49665,
180857,
},
["Visual do Portal das Sombras"] = {
49666,
},
["Explosão da Fenda"] = {
49667,
83992,
336646,
336648,
336653,
336654,
},
["Evocar Demônio das Sombras"] = {
49671,
135511,
},
["BOTM – Comerciante – Transformar – Aliança"] = {
49672,
},
["BOTM – Comerciante – Transformar – Horda"] = {
49673,
},
["Filactério de Thel'zan"] = {
49674,
},
["Pisada Rochosa"] = {
49675,
306203,
338863,
},
["Punho Rochoso"] = {
49676,
338858,
342425,
342599,
357218,
1237071,
},
["Sapatos Sociais"] = {
49677,
},
["Corrente de Arpão"] = {
49679,
49682,
49683,
49684,
},
["Veículo de Combate de Invérnia"] = {
49680,
},
["Veículo de Invérnia 2"] = {
49681,
},
["Mistério do Infinito: Efeito de Script Jogador Lança Imagem Espelhada"] = {
49686,
},
["Salva de Foguetes"] = {
49687,
87226,
153251,
153253,
176624,
286295,
},
["Canhão Dianteiro"] = {
49691,
49692,
49693,
},
["Evocar Filactério de Thel'zan"] = {
49695,
},
["Infectado (Somente Visual) (Pela Morte)"] = {
49702,
},
["Cosmético – Salva Arcana"] = {
49705,
},
["Cosmético – Impacto de Salva Arcana"] = {
49706,
},
["Veneno Instável"] = {
49709,
},
["Efeito Secundário da Arma Sombria"] = {
49713,
},
["Napalm"] = {
49714,
49716,
53420,
66186,
66195,
147136,
159100,
159315,
164788,
164789,
164790,
164879,
164882,
168126,
280140,
280142,
},
["Arma Negra"] = {
49715,
},
["Punho Rúnico"] = {
49717,
},
["Veículo de Invérnia (Bombardeiro)"] = {
49719,
},
["Portal de Thel'zan"] = {
49726,
},
["Soco Rúnico"] = {
49729,
52702,
53068,
59151,
64874,
64967,
},
["Mortiga"] = {
49730,
},
["Projeções e planos: Crédito por Morte"] = {
49731,
},
["Morte da Barata"] = {
49732,
},
["Infectado (Somente Visual) (Pequeno) (Pela Morte)"] = {
49733,
},
["Raios de Introdução de Thel'zan"] = {
49734,
},
["Semblante Aterrorizante"] = {
49735,
},
["Mistura Experimental"] = {
49736,
327740,
327741,
},
["BOTM – Cerveja de Fogo – Visual da Cerveja de Fogo"] = {
49737,
},
["Combustão Interna"] = {
49738,
266134,
266136,
457787,
457788,
457792,
},
["Conjurar Pedregulho"] = {
49742,
},
["Evocar Flores Rubiáceas"] = {
49743,
49744,
49745,
57584,
},
["Evocar Gerador de Flores Rubiáceas"] = {
49746,
},
["Criar Mistura Experimental"] = {
49747,
},
["Pancada Perfurante"] = {
49749,
277116,
},
["Toque de Mel"] = {
49750,
},
["Martelo da Retidão"] = {
49751,
},
["Runa da Destruição"] = {
49753,
49755,
52715,
56036,
56037,
126943,
126944,
126945,
172910,
172912,
175636,
175642,
204379,
204386,
360312,
360459,
360482,
362504,
},
["Vigiado"] = {
49754,
304795,
335401,
},
["BOTM – Cerveja do Bosque – Aura de Amor do Esquilo"] = {
49757,
},
["Granada Goblin de Propulsão a Foguete"] = {
49760,
49761,
49769,
311205,
},
["Instabilidade de Mistura Experimental"] = {
49763,
},
["Determinação de Fordragon"] = {
49765,
},
["Câmera de Longa Distância"] = {
49770,
},
["Controle de Arma Antiaérea"] = {
49771,
49797,
},
["Visual de Encolher + Medo"] = {
49774,
49775,
},
["Força o Mestre a Correr Automaticamente"] = {
49776,
},
["BOTM – Cerveja Floral – Evocar Flores"] = {
49798,
},
["BOTM – Cerveja Floral – Crescer"] = {
49801,
},
["Lacaios de Thel'zan"] = {
49808,
49809,
},
["Mina"] = {
49811,
49815,
},
["Mina de Ar"] = {
49814,
},
["Bruma do Estrangulamento"] = {
49816,
67022,
},
["Visão de Zelig"] = {
49817,
},
["Florzinha"] = {
49818,
},
["Gélido Lamento Envolta"] = {
49820,
},
["Inchado"] = {
49822,
106549,
180171,
245068,
247783,
},
["BOTM – Cerveja de Bolha – Evocar Bolha"] = {
49823,
},
["Arthas Convoca os Espíritos"] = {
49824,
49825,
},
["BOTM – Cerveja de Bolha – Pulsação de Bolha"] = {
49826,
},
["BOTM – Cerveja de Bolha – Autoaura de Bolha"] = {
49827,
},
["Aumentar Bolha"] = {
49828,
},
["Frostmourne Cavern Quest Credit"] = {
49829,
},
["BOTM – Cerveja de Bolha – Pop"] = {
49830,
},
["Carga de Choque"] = {
49836,
62493,
},
["BOTM – Cerveja de Bolha – Pop Visual"] = {
49837,
},
["Minas de Proximidade"] = {
49839,
63016,
63027,
65347,
},
["Lança de Choque"] = {
49840,
219551,
247367,
251032,
},
["Golpe Perturbador"] = {
49841,
},
["Mente Perturbada"] = {
49842,
},
["Sangue Contrariado dos Antepassados"] = {
49843,
},
["Usando Controle Remoto do Cervatroz"] = {
49844,
},
["Chamar Grifo de Valgarde"] = {
49845,
49848,
},
["Teleporte de Máquina Toupeira ao Glutão Implacável (Portal)"] = {
49846,
311220,
},
["Propulsão a Foguete"] = {
49847,
79430,
142005,
142015,
142016,
142018,
165445,
},
["Teste de Velocidade"] = {
49851,
},
["Pressa"] = {
49857,
},
["Make Bunny Summon Mole Machine"] = {
49858,
},
["BOTM – Arrotar Cerveja – Arroto Visual"] = {
49860,
},
["Fedor Poderoso"] = {
49862,
85253,
85254,
},
["Gasoso"] = {
49864,
158357,
158358,
},
["BOTM – Vomitar Cerveja – Visual de Vomitar"] = {
49867,
},
["Vomitado!"] = {
49870,
},
["Runa da Retribuição"] = {
49871,
52628,
},
["Autoempalamento de Leviroth"] = {
49882,
},
["O mistério do infinito: Aura de Imagem Espelhada do Futuro Você"] = {
49889,
},
["Ampulheta da Eternidade"] = {
49890,
60808,
},
["d"] = {
49891,
},
["Obter Alvo"] = {
49897,
},
["Ativar Braços Robóticos"] = {
49899,
},
["Evocar Atacante Infinito"] = {
49900,
},
["Evocar Destruidor Infinito"] = {
49901,
},
["Evocar Crono-mago infinito"] = {
49902,
},
["Evocar Rasgatempo Infinito"] = {
49905,
60887,
},
["Elekk Rosa"] = {
49908,
440415,
440423,
},
["O mistério do infinito: Aura de Classe de Espelho do Futuro Você"] = {
49925,
},
["O mistério do infinito: Evocar Futuro Você"] = {
49931,
},
["Bagata do Murloc"] = {
49935,
},
["O mistério do infinito: Forçar Lançamento para Jogador de Evocar Futuro Você"] = {
49942,
},
["Desbastar Aura do Mestre"] = {
49944,
},
["Laser Cortante"] = {
49945,
49947,
49957,
73867,
73873,
146001,
167118,
167216,
},
["Palha"] = {
49946,
},
["BOTM – Cerveja da Selva – Aura de Evocação da Loucura da Selva"] = {
49949,
},
["BOTM – Cerveja da Selva – Evocação da Loucura da Selva"] = {
49950,
},
["Evocar Kurzel"] = {
49952,
},
["BOTM – Cerveja da Selva – Mais Evocação da Loucura da Selva"] = {
49954,
},
["Ferimento Calcinante"] = {
49956,
211756,
},
["Evocar Xamã Drakkari"] = {
49958,
},
["Evocar Guardião Drakkari"] = {
49959,
},
["Evocar Drakkari Aleatório"] = {
49960,
},
["Ataque Lampejo"] = {
49961,
130393,
218326,
218333,
220930,
221128,
1284775,
},
["Loucura da Selva!"] = {
49962,
},
["BOTM – Cerveja da Selva – Música da Loucura da Selva"] = {
49963,
},
["Comerciante de Almas Etéreo"] = {
49964,
},
["BOTM – Cerveja da Selva – Loucura da Selva Assustada"] = {
49965,
},
["Táxi de Constructo da Runa Férrea"] = {
49975,
49976,
},
["Feitiço de Teste do Kyle (Uso Interno)"] = {
49977,
},
["Agentes Patogênicos Vorazes"] = {
49980,
49983,
},
["Efeito de Portal: Valgarde"] = {
49993,
},
["Efeito de Portal: Bastilha Valentia"] = {
49994,
},
["Efeito de Portal: Porto Vendeta"] = {
49995,
},
["Efeito de Portal: Fortaleza Brado Guerreiro"] = {
49996,
},
["Efeito de Portal: Retorno de Shattrath"] = {
49997,
},
["Jura de Sangue"] = {
50001,
50141,
},
["Canoa do Lu"] = {
50004,
50005,
},
["Montar Arpão Esfola-dragão"] = {
50006,
50007,
},
["BOTM – Cerveja da Selva – Aura de Invisibilidade da Selva"] = {
50008,
},
["Óculos Escuros Chiques"] = {
50009,
},
["BOTM – Cerveja da Selva – Efeito Visual da Loucura da Selva"] = {
50010,
},
["Sons de Arpão Esfola-dragão"] = {
50011,
},
["Ver Invisibilidade de Nozdormu"] = {
50012,
},
["Invisibilidade de Nozdormu"] = {
50013,
},
["O mistério do infinito: Sussurro do Futuro Você para o Controlador – Nozdormu"] = {
50014,
},
["Você é um...! (PNJ) Cena de Morte"] = {
50015,
},
["Crédito pela Morte do Aperto de Mão"] = {
50016,
},
["O mistério do infinito: Lançar Ampulheta Ver Invis no Mestre"] = {
50020,
},
["Trocar Elixir de Drakuru"] = {
50021,
},
["O mistério do infinito: Temporizador de Desaparecimento do Futuro Você"] = {
50022,
},
["O mistério do infinito: Sussurro do Futuro Você para o Controlador – Adeus"] = {
50023,
},
["Barril de Peste"] = {
50025,
57606,
59761,
84804,
85147,
85846,
89463,
91689,
188508,
282902,
282903,
283636,
283638,
286726,
287558,
301557,
301562,
327178,
327179,
329142,
340439,
340675,
341564,
},
["Visgo Pestilento"] = {
50026,
57607,
61858,
84802,
84803,
85145,
85146,
85844,
85845,
89461,
89462,
282904,
},
["Arrancar Alma"] = {
50027,
},
["Grifo Táxi para Bastilha da Guarda Oeste"] = {
50028,
},
["Soltar Múmia"] = {
50032,
},
["Crédito pela Morte de Múmia Troll Flagelada"] = {
50035,
},
["Cosmético da Energia do Nexus"] = {
50036,
51518,
},
["O mistério do infinito: Sussurro do Futuro Você para o Controlador – Aleatório"] = {
50037,
},
["Ferry de Harry"] = {
50038,
50039,
},
["Bordoadas Energizantes"] = {
50044,
50045,
59213,
59214,
},
["Roer Osso"] = {
50046,
},
["Osso Quebrado"] = {
50047,
},
["BOTM – Cerveja da Selva – Aura de Desaparecimento de Gnomo da Selva"] = {
50048,
},
["Aura de Ajudante Etéreo AoMatar"] = {
50050,
},
["Aura de Ajudante Etéreo"] = {
50051,
},
["Ajudante Etéreo AoEvocar"] = {
50052,
},
["Escudo Centrífugo"] = {
50053,
},
["Pés Ligeiros"] = {
50054,
},
["Aura de Ajudante Etéreo Remover"] = {
50055,
},
["Vísceras de aço"] = {
50056,
},
["O mistério do infinito: Aura de Visual/Som de Ampulheta da Eternidade"] = {
50057,
},
["Essência de Roubo AoMatar Ajudante - Pegar Alvo"] = {
50059,
},
["Soldado Abóbora"] = {
50062,
177946,
},
["Dar Ficha AoMatar Ajudante Etéreo (Míssil)"] = {
50063,
},
["Veículo de Pilotar do Orf"] = {
50064,
},
["Explosão de Abóbora"] = {
50066,
},
["Dar Ficha AoMatar Ajudante Etéreo"] = {
50067,
},
["Defensor do Repouso das Serpes: Aura de Voo"] = {
50069,
},
["Evocar Soldados Abóbora"] = {
50070,
177944,
},
["Evocar Míssil do Soldado Abóbora"] = {
50071,
177945,
},
["BOTM – Cerveja de Bolha – Ativar Míssil"] = {
50072,
},
["Defensor do Repouso das Serpes: Força o Jogador a Montar no Defensor do Repouso das Serpes"] = {
50073,
},
["Mutilar Carne"] = {
50075,
},
["Gancho Grosseiro"] = {
50084,
},
["Vínculo de Energia"] = {
50087,
50088,
296450,
330884,
330894,
352020,
352547,
},
["Ira do Padecimento"] = {
50089,
59856,
},
["Toque do Padecimento"] = {
50090,
},
["Aguilhão de Gelo"] = {
50094,
54532,
57454,
69134,
141413,
},
["[DND] BOTM - Honey Brew - Rooted"] = {
50095,
},
["Ice Spike Trigger"] = {
50097,
},
["Liberte a Fera!"] = {
50099,
},
["Essência de Roubo AoMatar Ajudante Etéreo"] = {
50101,
},
["Ulfang: Forçar Lançamento do Jogador Olhos da Águia"] = {
50102,
},
["Worg Alfa: Script de Missões Concluídas"] = {
50103,
},
["Worg Alfa: Missões Concluídas"] = {
50104,
},
["Furacão Violento"] = {
50105,
},
["Atrair Magia"] = {
50131,
50132,
58185,
100394,
100395,
},
["Teleporte – Gelarra, Escudo de Transitus até Promontório Âmbar"] = {
50135,
},
["Visual de Emergir"] = {
50142,
},
["Purga da Retidão"] = {
50146,
},
["Memórias Assombrosas"] = {
50153,
},
["Esfera de Proteção"] = {
50161,
},
["Agro do Tanque de Combustível"] = {
50162,
},
["Bastão do Despertar"] = {
50165,
},
["Sangue de Worg"] = {
50166,
},
["A Purificação: Evocar Confusão Interior"] = {
50167,
},
["Pancada com Barbatana"] = {
50169,
227185,
},
["Evocar Guardião Elekk Rosa"] = {
50180,
},
["Aura de Aceleração Arcana"] = {
50182,
56827,
76591,
},
["Aura de Vida do Elekk Rosa Desfilante"] = {
50186,
},
["Agitação Selvagem"] = {
50188,
50189,
238250,
240547,
240635,
256882,
256884,
259165,
357508,
357509,
409128,
1264355,
1264359,
},
["Sacola Botânica de Mika"] = {
50194,
},
["Toque Putrefatório"] = {
50196,
50197,
194982,
},
["Queimadura Mágica"] = {
50198,
56860,
1240754,
1240756,
1240763,
1240765,
},
["Cosmético – Faísca da Mão Direita"] = {
50200,
},
["Holofote (Pequeno)"] = {
50201,
},
["Mandíbula de Aço"] = {
50204,
},
["Ferver Sangue"] = {
50205,
55974,
65658,
},
["Vapor Escaldante"] = {
50206,
396877,
},
["Zéfiro"] = {
50215,
50216,
84638,
84651,
85734,
85740,
89813,
124087,
124089,
142521,
142525,
142844,
142850,
166778,
166795,
176257,
176263,
177135,
177137,
240954,
374227,
},
["A Purificação: Efeito de Script Jogador Lança Imagem Espelhada"] = {
50217,
},
["A Purificação: Imagem Espelhada de Confusão Interior"] = {
50218,
},
["A Purificação: Sussurro para Controlador de Confusão Interior – Aparecimento 01"] = {
50219,
},
["A Purificação: Sussurro para Controlador de Confusão Interior – Aparecimento 02"] = {
50221,
},
["A Purificação: Sussurro para Controlador de Confusão Interior – Pontos de Vida a 50%"] = {
50222,
},
["A Purificação: Sussurro para Controlador de Confusão Interior – Ao Morrer"] = {
50223,
},
["Visão-zumbi!"] = {
50224,
},
["Invisibilidade do Ermo das Serpes"] = {
50225,
50226,
},
["Agro Aleatório (Provocar)"] = {
50230,
50231,
92111,
92112,
},
["Ira Calcinante"] = {
50232,
209287,
219548,
254026,
254027,
254028,
254029,
421987,
421992,
422000,
423301,
},
["Holofote (Na Escala da Criatura)"] = {
50236,
473150,
},
["A Purificação: Confusão Interior Quando Morte Lançada no Mestre"] = {
50238,
},
["Cargas Evasivas"] = {
50241,
},
["1000001"] = {
50242,
},
["Ensinar Idioma"] = {
50243,
},
["Fininho"] = {
50245,
},
["1001000"] = {
50246,
},
["Caminho de Illidan"] = {
50247,
89733,
},
["Aura Evasiva"] = {
50248,
},
["Chamas do Caminho de Illidan"] = {
50249,
},
["Tirar Sangue"] = {
50250,
50252,
184371,
},
["Drenar Sangue"] = {
50251,
112896,
274787,
292349,
374598,
374606,
374609,
454871,
},
["Mártir"] = {
50253,
},
["Lança Envenenada"] = {
50255,
50258,
55521,
58967,
59331,
59334,
60988,
76516,
81249,
197959,
198904,
205736,
273671,
278178,
374221,
427376,
},
["Impacto Escaldante"] = {
50257,
},
["Dedos Leves"] = {
50261,
92680,
341311,
378427,
},
["Ataque Impetuoso"] = {
50262,
},
["Agilidade do Marinheiro"] = {
50263,
},
["Mmmrrrggglll Desmoralizante"] = {
50267,
80522,
},
["Descartar Óleo"] = {
50269,
},
["Magia Estabilizada"] = {
50275,
},
["Lançar Caneca"] = {
50276,
410133,
},
["Aula de Controle de Embarrilado"] = {
50278,
},
["Cópia de Escudo Elemental"] = {
50279,
},
["Cobertura Oleosa"] = {
50280,
},
["Espreitador Dimensional Preto"] = {
50281,
},
["Arremessar Relíquia"] = {
50282,
166145,
354616,
354620,
354637,
354694,
354695,
354701,
},
["Enxame Ofuscante"] = {
50283,
50284,
},
["Azure Dragon: On Death Force Cast Wyrmrest Defender to Whisper to Controller - Random"] = {
50287,
},
["Cruzada Argêntea, estamos partindo!: Crédito de Missão de Soldado Argênteo"] = {
50289,
},
["Fogo sobre as águas: Crédito pela Morte de Queima de Vela"] = {
50290,
},
["Alvo de Voo da Águia Imperial"] = {
50292,
},
["Teia Grudenta"] = {
50295,
246855,
446344,
446349,
446365,
},
["Errar Pedregulho"] = {
50298,
},
["Grão-mestre Socorrista"] = {
50299,
},
["Grão-mestre Herborista"] = {
50301,
},
["Spray de Estilhaços"] = {
50302,
57051,
},
["Gripe Suína"] = {
50303,
},
["Eclosão"] = {
50304,
77575,
196780,
196782,
},
["Surra a Chutes"] = {
50306,
50311,
},
["Grão-mestre Esfolador"] = {
50307,
},
["Grão-mestre Minerador"] = {
50309,
},
["Emersão da Máquina Toupeira"] = {
50313,
},
["Globo Espelhado"] = {
50314,
50315,
124526,
473080,
},
["Evocar Globo Espelhado"] = {
50317,
},
["Demo de Disco Voador"] = {
50320,
},
["Instintos de Sobrevivência"] = {
50322,
61336,
85842,
236156,
236157,
462449,
462472,
462647,
462655,
},
["Osso Afiado"] = {
50323,
},
["Veneno Sorvedouro"] = {
50328,
108211,
174130,
219549,
280716,
283647,
},
["Controle de Arpão Vraikal"] = {
50331,
},
["Perdição do Tolo"] = {
50332,
},
["Gancho do Flagelo"] = {
50335,
71140,
326480,
},
["Arpão Esfola-dragão"] = {
50337,
50338,
50339,
},
["Toque do Pesadelo"] = {
50341,
206855,
},
["Combinar Diagramas do Golem"] = {
50342,
},
["Comandante do Repouso das Serpes"] = {
50343,
},
["Funil Onírico"] = {
50344,
},
["Fúria Flamejante"] = {
50348,
50350,
50351,
50353,
50354,
50355,
50357,
},
["Injetar Peste"] = {
50356,
},
["Armadilha de Fosso"] = {
50360,
},
["Apodrecer Armadura"] = {
50361,
137737,
139838,
139839,
139840,
},
["Escudo Rochoso"] = {
50363,
50364,
175058,
257567,
452546,
},
["Mutação de Licor Etéreo"] = {
50368,
},
["Licor Etéreo"] = {
50369,
},
["Impacto de Vapor"] = {
50375,
52531,
59141,
66203,
93655,
128408,
147863,
157971,
157974,
157975,
160431,
173169,
216194,
288277,
336394,
336395,
396302,
419771,
},
["Nevoeiro Sanguesporo"] = {
50380,
},
["Cosmético – Atordoar (sem anim)"] = {
50381,
},
["Despertar Ancestrais"] = {
50382,
50383,
},
["Teste de Constructo de Carne"] = {
50389,
50390,
},
["Psicose"] = {
50396,
63795,
65301,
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
["Gelâmina"] = {
50401,
51714,
281425,
},
["Lançar Osso"] = {
50403,
81586,
82625,
115082,
221314,
267672,
372226,
372955,
},
["Trovão Forjado"] = {
50405,
},
["Chama Devoradora"] = {
50407,
50408,
63236,
63308,
64704,
64709,
64733,
64734,
412872,
448105,
},
["Golpe com Presa"] = {
50410,
},
["Carga do Magnatauro"] = {
50413,
52088,
52167,
52169,
},
["Feitiço da Morte"] = {
50415,
331676,
331677,
},
["Arma Mandíbulas de Gelo"] = {
50416,
50484,
61165,
61166,
},
["Essência Diluída de Etéreum"] = {
50425,
},
["Chamar Subjugador do Repouso das Serpes"] = {
50426,
},
["Elo Elemental de Água"] = {
50427,
},
["Wyrmrest Vanquisher Dummy"] = {
50428,
50429,
},
["Devorar Carniçal"] = {
50430,
50431,
50432,
50437,
},
["Fratura de Tornozelo"] = {
50433,
},
["Lançar Script Evocação da Imagem de Drakuru 05"] = {
50439,
},
["Visualizar Drakuru"] = {
50440,
},
["Verificação de Reagente (Mojo de Sobrevivência)"] = {
50441,
},
["Pré-visual de Aguilhão de Cristal"] = {
50442,
},
["Nutrição"] = {
50443,
88753,
88754,
388003,
},
["Evocar Drakuru"] = {
50446,
},
["Dardo Tempestuoso de Thiassi"] = {
50456,
},
["Zona Antimagia"] = {
50461,
50462,
51052,
52893,
52894,
53636,
53637,
79907,
135233,
145629,
162624,
162625,
164065,
164225,
165775,
222791,
332829,
332831,
357030,
361629,
396883,
397303,
397304,
397305,
397306,
397307,
397308,
401390,
401391,
401392,
401393,
},
["Mestre JxJ do Rio Negro"] = {
50467,
},
["Crédito por Morte no Rio Negro"] = {
50468,
},
["Ritmo dos Caídos"] = {
50470,
52579,
52621,
},
["Crédito Mestre da Fuga do Arroio Prateado"] = {
50471,
},
["Largar Foice de Antiok"] = {
50472,
},
["Escape from Silverbrook Credit"] = {
50473,
},
["Evocar Bando"] = {
50476,
50495,
50496,
},
["Esfera de Essência Etérea"] = {
50477,
},
["Impacto de Esfera de Essência Etérea"] = {
50478,
},
["Punhos de Titã para Escudo"] = {
50483,
},
["Visual de Objeto Criar Globo Espelhado"] = {
50487,
},
["Desembarcar Passageiros 1 & 2"] = {
50491,
},
["Ouvindo Música CHECK"] = {
50492,
},
["Ouvindo Música"] = {
50493,
},
["Mortalha de Relâmpagos"] = {
50494,
},
["Grito do Caos"] = {
50497,
50513,
},
["Ouvindo Música (Parent)"] = {
50499,
},
["Investida do Rinoceronte"] = {
50500,
55193,
},
["Colheita de Carne"] = {
50501,
},
["Estado do Oráculo Voz-da-chuva"] = {
50503,
},
["Sobressalto Arcano"] = {
50504,
304475,
1217556,
},
["Dispensar Gárgula"] = {
50515,
},
["Corsário Terrível"] = {
50517,
215841,
304062,
},
["Arrasto Profundo"] = {
50520,
},
["Pisada de Gorloc"] = {
50522,
},
["Visgo Paralisador"] = {
50523,
51137,
277106,
277107,
},
["Barragem de Fogos de Artifício"] = {
50530,
},
["Aparência do PNJ de Fofoca – Todos, Dia do Pirata"] = {
50531,
},
["Recrutador Adora Cerveja de Cervatroz"] = {
50532,
},
["Ataque com a Cauda"] = {
50533,
},
["Detonar Poder"] = {
50534,
50535,
50537,
50572,
182567,
425325,
},
["Impacto do Arroto"] = {
50538,
},
["Cosmético – Paraquedas Travado"] = {
50544,
},
["O Foco na Praia: Efeito de Anel de Controle do Foco da Linha do Meridiano"] = {
50546,
},
["No alto dos bosques: Efeito de Amuleto de Controle do Foco da Linha do Meridiano"] = {
50547,
},
["O fim da linha: Efeito de Talismã de Controle do Foco da Linha do Meridiano"] = {
50548,
},
["Visual de Entalhando a Pedra"] = {
50549,
},
["Recrutador da Horda dá um gole"] = {
50551,
},
["Recrutador da Horda prova Cerveja Atroz"] = {
50552,
},
["Entalhar Pedra"] = {
50554,
50562,
50563,
50568,
50569,
},
["Recrutador termina de beber"] = {
50555,
},
["Cavalgar Wilhelm"] = {
50556,
},
["Grifo para Chalé do Pinho Âmbar"] = {
50557,
50559,
50629,
},
["Evocar Mantícora de Batalha de Conquista"] = {
50560,
},
["Cutilada Arcana"] = {
50573,
225096,
252276,
372218,
372222,
},
["Estilhaço de Gelo"] = {
50578,
55046,
61269,
166869,
169384,
258076,
285253,
290621,
298021,
298246,
348953,
375950,
376885,
},
["Esfera Congelada"] = {
50579,
50580,
},
["Evocar Esferas Congeladas"] = {
50583,
50584,
50586,
},
["Pedregulho de Gelo"] = {
50588,
52613,
54673,
386222,
386264,
389683,
389900,
406432,
406434,
},
["Evocar Serfex, o Aniquilador"] = {
50595,
},
["Partículas Espirituais (Roxo) + Morto"] = {
50596,
},
["Estalagmite de Gelo"] = {
50597,
},
["Pergaminho do Intelecto II"] = {
50598,
},
["Pergaminho do Intelecto III"] = {
50599,
},
["Pergaminho do Intelecto IV"] = {
50600,
},
["Pergaminho do Intelecto V"] = {
50601,
},
["Pergaminho do Intelecto VI"] = {
50602,
},
["Pergaminho do Intelecto VII"] = {
50603,
},
["Pergaminho do Intelecto VIII"] = {
50604,
},
["Pergaminho de Versatilidade II"] = {
50605,
},
["Pergaminho de Versatilidade III"] = {
50606,
},
["Pergaminho de Versatilidade IV"] = {
50607,
},
["Pergaminho de Versatilidade V"] = {
50608,
},
["Pergaminho de Versatilidade VI"] = {
50609,
},
["Pergaminho de Versatilidade VII"] = {
50610,
},
["Pergaminho de Versatilidade VIII"] = {
50611,
},
["Pergaminho do Vigor II"] = {
50612,
},
["Pergaminho do Vigor III"] = {
50614,
},
["Pergaminho do Vigor IV"] = {
50616,
},
["Pergaminho do Vigor V"] = {
50617,
},
["Pergaminho do Vigor VI"] = {
50618,
},
["Pergaminho do Vigor VII"] = {
50619,
},
["Pergaminho do Vigor VIII"] = {
50620,
},
["Canal de Raios"] = {
50626,
50639,
50640,
52106,
64768,
99410,
111828,
134995,
138911,
138912,
140573,
140839,
185633,
199682,
},
["Montar no Rinoceronte"] = {
50628,
55526,
},
["Ejetar Todos os Passageiros"] = {
50630,
63109,
68576,
90416,
99792,
104321,
104325,
104327,
104328,
104329,
104331,
133664,
140641,
158747,
},
["Bebidas do Cervejeiro Ferro Negro"] = {
50631,
},
["Ligação para o Plano das Águas"] = {
50632,
},
["Crusade Recruit Kill Credit"] = {
50633,
},
["Captain Rupert Kill Credit"] = {
50634,
},
["Rugido Atormentado"] = {
50636,
},
["Quebra de Mana"] = {
50637,
50638,
203704,
},
["Jaqueta de Aykaramba"] = {
50644,
},
["Pantalonas de Aykaramba"] = {
50647,
},
["Cervejeiro Ferro Negro Dormindo"] = {
50650,
},
["Cervejeiro Ferro Negro Gabando-se"] = {
50651,
},
["Corte Gélido"] = {
50654,
50655,
},
["Cosmético – Fissura Sombria"] = {
50657,
155854,
},
["Raio Concentrado"] = {
50658,
137194,
137389,
137399,
137422,
137423,
137425,
137429,
137437,
139203,
139206,
139209,
139210,
139233,
193611,
193617,
201297,
201301,
215630,
215631,
215632,
338322,
360155,
360323,
360873,
362870,
385561,
385563,
385564,
1240203,
},
["Raio de Conversão"] = {
50659,
54491,
69578,
69856,
},
["Determinação Enfraquecida"] = {
50661,
147207,
150811,
310562,
331440,
},
["Forçar Evocação do Cruzado Jonas"] = {
50663,
50673,
},
["Evocar Cruzado Jonas"] = {
50664,
},
["Sangrando"] = {
50665,
50681,
50695,
167596,
179778,
179779,
179780,
222061,
243791,
243792,
267064,
320147,
341863,
464181,
1221097,
},
["Jonathan morrendo"] = {
50666,
},
["Cruzado Morre"] = {
50667,
},
["Crédito de Missão"] = {
50669,
72934,
73906,
167577,
232612,
},
["Aura Periódica"] = {
50670,
240788,
},
["Crédito pela Morte de Jonathan 01"] = {
50671,
},
["O Desmoralizador"] = {
50672,
50674,
},
["Bate-carne"] = {
50676,
50677,
},
["Evocação do Cruzado Jonas"] = {
50678,
},
["Jonas Morrendo"] = {
50679,
},
["Crédito pela Morte de Jonathan"] = {
50680,
},
["Rouquidão"] = {
50682,
},
["Crédito pela Morte de Jonas 01"] = {
50683,
},
["Crédito pela Morte de Jonas"] = {
50684,
},
["Golpe da Peste"] = {
50688,
52373,
52379,
54469,
55255,
55321,
56361,
57599,
58839,
58843,
59133,
59985,
60186,
61109,
61600,
67724,
69912,
71924,
79902,
164063,
178277,
222465,
271139,
},
["Presença Sanguínea"] = {
50689,
54476,
55212,
276093,
276094,
},
["Campo Imobilizador"] = {
50690,
},
["Forçar Evocação da Cruzada Josefina"] = {
50691,
},
["Evocação da Cruzada Josefina"] = {
50692,
},
["Josephine Morrendo"] = {
50693,
},
["Cervejeiro Lança Caneca"] = {
50696,
},
["Crédito pela Morte de Josefina 01"] = {
50698,
},
["Crédito pela Morte de Josefina"] = {
50699,
},
["Atirar Argamassa"] = {
50701,
},
["Mojo Modificado"] = {
50706,
},
["Dispensar Arma Rúnica"] = {
50707,
},
["Despir Aura Jonathan 01"] = {
50709,
},
["Despir Aura Jonathan"] = {
50710,
},
["Despir Aura Josefine 01"] = {
50711,
},
["Despir Aura Josefine"] = {
50712,
},
["Ofensiva Implacável"] = {
50713,
50714,
444780,
},
["Pele Carregada"] = {
50717,
50718,
59276,
59277,
},
["Conjurar Floco de Neve"] = {
50719,
},
["Despir Aura Jonas"] = {
50722,
},
["Despir Aura Jonas 01"] = {
50723,
},
["Estado do Oráculo de Piscabrilha"] = {
50726,
},
["Estado do Oráculo Brumurmúria"] = {
50727,
},
["Galinha Feralma: Invisibilidade"] = {
50734,
},
["Galinha Feralma: Ver Invisibilidade"] = {
50735,
},
["Evocar Guerrero"] = {
50736,
},
["Criar Medalhão Drakkari"] = {
50737,
},
["Transformação sem Chapéu de Dom Ramón"] = {
50738,
},
["Bando de Corvos"] = {
50740,
131637,
131894,
131900,
131951,
131952,
213835,
223952,
232321,
232322,
289738,
289739,
289741,
459759,
459760,
1232993,
},
["Combinação das Gosmas"] = {
50741,
50742,
},
["Evocar Lodo Férreo"] = {
50747,
},
["Esmagar Maçã"] = {
50749,
},
["Cura do Corvo"] = {
50750,
223953,
},
["Cavalgar para Posto Avançado 01"] = {
50751,
},
["Tempestade de Pesar"] = {
50752,
59772,
},
["Visual de Tranquilidade"] = {
50753,
},
["Esfera Instável Passivo"] = {
50756,
},
["Pulso da Esfera Instável"] = {
50757,
},
["Temporizador da Esfera Instável"] = {
50758,
},
["Detonação da Esfera"] = {
50759,
},
["Choque do Pesar"] = {
50760,
59726,
},
["Pilar do Sofrimento"] = {
50761,
59727,
},
["Puxão Mágico"] = {
50770,
51336,
},
["Estado do Arco Elétrico"] = {
50771,
},
["Visual de Evocar Montaria Profana"] = {
50772,
},
["[ph] exploding barrel trigger"] = {
50775,
},
["Visual de Aparecimento de Lodo Férreo"] = {
50777,
},
["Visual de Área de Caos"] = {
50778,
64469,
69422,
82397,
178673,
},
["Runa do Destino da Energia Primeva"] = {
50781,
},
["Energizar Núcleos"] = {
50785,
54069,
56251,
59372,
61407,
62136,
},
["Evocar Anão de Ferro"] = {
50789,
50790,
50791,
50794,
56243,
59860,
},
["Evocar Trogg de Ferro"] = {
50792,
50793,
59859,
},
["Portal de Zul'Drak"] = {
50795,
},
["Núcleo Centrífugo Passivo"] = {
50798,
},
["Evocar Gosma Toda-errada"] = {
50801,
50802,
50803,
59858,
},
["Núcleo Centrífugo Visual"] = {
50805,
},
["Óleo de Fígado de Murloc"] = {
50809,
},
["Curar Unidades Próximas"] = {
50817,
},
["Remoção de Caverna de Sussuro Serinar"] = {
50818,
},
["Remoção de Runa de Sussuro Serinar"] = {
50820,
},
["Remoção da Câmara de Sussuro Serinar"] = {
50821,
},
["Evocar Anão Terreno"] = {
50824,
50825,
50826,
},
["Garra Petrificante"] = {
50836,
},
["Anel de Raio"] = {
50840,
50841,
51849,
59848,
59849,
59861,
},
["Espelho de Sangue"] = {
50844,
50845,
70445,
70450,
70451,
70821,
70837,
70838,
71510,
206977,
221847,
264603,
264609,
264704,
272385,
},
["Dano de Espelho de Sangue"] = {
50846,
},
["Transpassar"] = {
50853,
105859,
208224,
208225,
261231,
261232,
273301,
277571,
301525,
301530,
301536,
301580,
301581,
323943,
341178,
341185,
1239396,
1239405,
1239407,
},
["Chute Lateral"] = {
50854,
81001,
},
["Mestre JxJ de Céu Azul"] = {
50855,
},
["Crédito por Morte em Céu Azul"] = {
50856,
},
["Mestre JxJ da Baía dos Empreendimentos"] = {
50857,
},
["Crédito por Morte na Baía dos Empreendimentos"] = {
50858,
},
["Voo para Sholazar"] = {
50859,
50860,
50861,
},
["Voo para Sholazar (Táxi)"] = {
50863,
},
["Ampulheta da Eternidade Próxima"] = {
50867,
},
["Kodo da CervaFest"] = {
50869,
},
["Dilaceração Selvagem"] = {
50871,
126668,
263854,
},
["Carga Montada"] = {
50876,
249197,
249524,
},
["Foguete (Sempre Erra)"] = {
50878,
},
["Blood Mirror (Target Picker)"] = {
50883,
},
["Foguete (Acerta Alvo)"] = {
50892,
},
["Fluidos Elementais Preciosos: Evocar Fissura de Água"] = {
50893,
},
["Rato de Zul'Drak"] = {
50894,
},
["Choque de Raio"] = {
50900,
59852,
62017,
93278,
171727,
178018,
235745,
},
["Armadura de Perna de Yormungar"] = {
50901,
50964,
},
["Armadura de Perna Nerubiana"] = {
50902,
50966,
},
["Julgamento da Ofensiva"] = {
50905,
},
["Selo da Ofensiva"] = {
50907,
50908,
},
["Blood Mirror (Transition Visual)"] = {
50910,
},
["Armadura de Perna de Escama de Serpe"] = {
50913,
},
["Validar Táxi para Invergarde"] = {
50914,
},
["Consagração Enraivecida"] = {
50915,
},
["Tocaieiros glutões: Criar Mantel de Cristais de Basilisco"] = {
50918,
},
["Criar Cristais de Basilisco"] = {
50919,
},
["Ofensiva Temerária"] = {
50920,
50921,
},
["Mergulho Sangrento"] = {
50922,
},
["Dash Gash PreSpell"] = {
50923,
},
["Dash Gash ReturnToTank"] = {
50924,
},
["Tocaieiros glutões: Criar Mantel de Rato de Zul'Drak"] = {
50926,
},
["Criar Rato de Zul'Drak"] = {
50927,
},
["Tocaieiros glutões: Evocar Basilisco Furtivo Sulcado"] = {
50928,
},
["Proteção contra Feras"] = {
50929,
},
["L70ETC Terremoto MENOR"] = {
50934,
},
["Couro Boreano Pesado"] = {
50936,
},
["Couraça Gelonata"] = {
50938,
},
["Perneiras Gelonatas"] = {
50939,
},
["Ombreiras Gelonatas"] = {
50940,
},
["Luvas Gelonatas"] = {
50941,
},
["Botas Gelonatas"] = {
50942,
},
["Cinto Gelonato"] = {
50943,
},
["Peito d'Armas Ártico"] = {
50944,
},
["Perneiras Árticas"] = {
50945,
},
["Ombreiras Árticas"] = {
50946,
},
["Luvas Árticas"] = {
50947,
},
["Botas Árticas"] = {
50948,
},
["Cinto Ártico"] = {
50949,
},
["Couraça de Escamagelo"] = {
50950,
},
["Perneiras de Escamagelo"] = {
50951,
},
["Omoplatas de Escamagelo"] = {
50952,
},
["Luvas de Escamagelo"] = {
50953,
},
["Botas de Escamagelo"] = {
50954,
},
["Cinto de Escamagelo"] = {
50955,
},
["Couraça Nerubiana"] = {
50956,
},
["Guarda-pernas Nerubianos"] = {
50957,
},
["Omoplatas Nerubianas"] = {
50958,
},
["Luvas Nerubianas"] = {
50959,
},
["Botas Nerubianas"] = {
50960,
},
["Cinto Nerubiano"] = {
50961,
},
["Kit de Armadura Boreana"] = {
50962,
},
["Kit de Armadura Boreana Pesada"] = {
50963,
},
["Armadura de Perna de Couro Álgido"] = {
50965,
60581,
},
["Armadura de Perna de Escama de Gelo"] = {
50967,
60582,
},
["Mala de Viagem do Coureador"] = {
50970,
},
["Bolsa de Mineração de Mamute"] = {
50971,
},
["Chapéu Cinzento"] = {
50972,
55248,
},
["Casquete do Norte"] = {
50973,
55247,
},
["Chapéu Confortável de Pele de Guaxinim"] = {
50974,
55246,
},
["O Atirador Perito Ríspido"] = {
50975,
55245,
},
["Aura de Garganta Irritada"] = {
50976,
},
["Portão da Morte"] = {
50977,
52751,
53822,
57890,
57892,
57910,
57911,
57916,
57917,
175526,
175527,
175528,
175530,
175531,
175532,
175533,
187751,
187753,
190088,
200428,
203485,
203489,
220016,
222995,
225224,
293890,
293891,
316999,
317000,
317464,
324690,
324698,
324702,
324729,
326960,
331524,
334644,
334944,
358872,
},
["Golpe Colossal"] = {
50978,
108126,
151854,
164491,
167105,
169587,
208086,
220145,
316411,
331288,
},
["Falanginho Assustado"] = {
50979,
},
["Cataclismo"] = {
50980,
68707,
68953,
80133,
80134,
100761,
102111,
106523,
106527,
106538,
138564,
138565,
152108,
157745,
195815,
237883,
237889,
237933,
237935,
237936,
242943,
},
["Conversão de Energia"] = {
50982,
79729,
360355,
360357,
360361,
360362,
366687,
},
["Surto Titânico"] = {
50983,
},
["Desescavar"] = {
50984,
},
["Bagaceira de Sulfuron"] = {
50986,
},
["Teleportar para Sholazar"] = {
50987,
},
["Resplendor do Tribunal"] = {
50988,
59870,
},
["Aura do Espírito Sanguíneo"] = {
50993,
},
["Pelego Enrijecido"] = {
50994,
},
["Presença Sanguínea Potencializada"] = {
50995,
},
["Evocar Espírito Sanguíneo"] = {
50998,
51204,
},
["Matéria Negra"] = {
51000,
51001,
51012,
59868,
65025,
248227,
254612,
255514,
255515,
},
["Chamar Capitão do Círculo Lazúli"] = {
51002,
51006,
51007,
51008,
},
["Evocar Alvo de Matéria Negra"] = {
51003,
51004,
},
["Triturar Ervas"] = {
51005,
169106,
210219,
302697,
302698,
302700,
302701,
302703,
302704,
},
["Deflexão da Alma"] = {
51009,
51011,
},
["Cerveja Atroz"] = {
51010,
},
["Dessangrar"] = {
51013,
203204,
425748,
1300791,
1300792,
1300793,
1300795,
1300806,
1301035,
1301397,
1313778,
1313783,
1313789,
1315736,
1315737,
},
["Evocar Raio Arcano"] = {
51014,
51017,
},
["Aura Fácil de Ingrediente Aleatório"] = {
51015,
},
["Seta Vampírica"] = {
51016,
},
["Buscar Betônica"] = {
51018,
},
["Raio Arcano Periódico"] = {
51019,
},
["Ativar Aparecimento de Raio Arcano"] = {
51022,
},
["ScriptBacamarte"] = {
51023,
},
["Visual de Raio Arcano"] = {
51024,
},
["Lançar Ingrediente"] = {
51025,
407047,
1276072,
},
["Criar Mantel de Medalhão Drakkari"] = {
51026,
},
["Evocar Patrulha Aérea da Empreendimentos S.A."] = {
51036,
},
["Capturar Galinha Desgarrada"] = {
51037,
},
["Flight to Sholazar Periodic"] = {
51038,
},
["Thassarian Fail Dummy"] = {
51039,
},
["Patrulha Aérea da Empreendimentos S.A. Periódica (Tiro Mortal)"] = {
51043,
},
["Foguetes da Patrulha Aérea da Empreendimentos S.A."] = {
51044,
},
["Verificação de Caldeirão"] = {
51046,
},
["Ter Betônica"] = {
51047,
},
["Próximo Ingrediente"] = {
51049,
},
["Evocar Lança-sombras da Runa Negra"] = {
51050,
},
["Evocar Golem de Ferro Zelador"] = {
51051,
},
["Amplificar Magia"] = {
51054,
59371,
70408,
120828,
120845,
120846,
120847,
},
["Buscar Ovo de Águia Avinagrado"] = {
51055,
},
["Ter Ovo de Águia Avinagrado"] = {
51056,
},
["Buscar Guano Pintado"] = {
51057,
},
["Ter Guano Pintado"] = {
51058,
},
["Buscar Asa Seca de Morcego"] = {
51059,
},
["Ter Asa Seca de Morcego"] = {
51060,
},
["Exército de Esqueletos"] = {
51061,
},
["Buscar Sidra Redonda Envelhecida"] = {
51062,
},
["Ter Sidra Redonda Envelhecida"] = {
51063,
},
["Buscar Dentes Pulverizados de Gárgula"] = {
51064,
},
["Ter Dentes Pulverizados de Gárgula"] = {
51065,
},
["Ensinar Ninja"] = {
51066,
},
["Buscar Verme de Lama Lodosa"] = {
51067,
},
["Ter Verme de Lama Lodosa"] = {
51068,
},
["Buscar Ovo Espinhento de Aranha"] = {
51069,
},
["Ter Ovo Espinhento de Aranha"] = {
51070,
},
["Voo para Sholazar (Aviso de Míssil)"] = {
51071,
},
["Buscar Cabeça de Arenque Peludo!"] = {
51072,
},
["Barragem de Sombras"] = {
51074,
196659,
231443,
231444,
231445,
231447,
232675,
232739,
232740,
232741,
232742,
234452,
254261,
254262,
269056,
272388,
273359,
281190,
281191,
394237,
395758,
395761,
397672,
397673,
397674,
397675,
397676,
397677,
440202,
1213791,
1213792,
1213795,
1213804,
1316577,
1316578,
1316702,
1316703,
},
["Ter Cabeça de Arenque Peludo"] = {
51075,
},
["Flight to Sholazar (Trigger Warning)"] = {
51076,
},
["Buscar Perspiração Pútrida de Pirata"] = {
51077,
},
["Ter Perspiração Pútrida de Pirata"] = {
51078,
},
["Buscar Água Engarrafada da Coroa de Gelo"] = {
51079,
},
["Ter Água Engarrafada da Coroa de Gelo"] = {
51080,
},
["Buscar Asas de Vespa"] = {
51081,
},
["Ter Asas de Vespa"] = {
51082,
},
["Buscar Mojo Prismático"] = {
51083,
},
["Ter Mojo Prismático"] = {
51084,
},
["Buscar Garra de Raptor"] = {
51085,
},
["Ter Garra de Raptor"] = {
51086,
},
["Buscar Semente Âmbar"] = {
51087,
},
["Ter Semente Âmbar"] = {
51088,
},
["Buscar Gelo Incandescente!"] = {
51089,
},
["Ter Gelo Incandescente"] = {
51090,
},
["Buscar Garra Encolhida de Dragão"] = {
51091,
},
["Ter Garra Encolhida de Dragão"] = {
51092,
},
["Buscar Muco Gelado de Serpente"] = {
51093,
},
["Ter Muco Gelado de Serpente"] = {
51094,
},
["Buscar Mucoporco Cristalizado"] = {
51095,
},
["Ter Mucoporco Cristalizado"] = {
51096,
},
["Buscar Cristais Triturados de Basilisco"] = {
51097,
},
["Ter Cristais Triturados de Basilisco"] = {
51098,
},
["Buscar Matatroll"] = {
51100,
},
["Ter Matatroll"] = {
51101,
},
["Buscar Linfa Congelada de Aranha"] = {
51102,
},
["Bomba Gélida"] = {
51103,
64623,
64624,
64625,
64627,
69845,
69846,
70521,
76682,
266155,
266156,
266158,
314869,
314874,
386781,
386881,
386910,
390612,
390614,
1260171,
1260194,
},
["Ter Linfa Congelada de Aranha"] = {
51104,
},
["Ingrediente Aleatório Médio"] = {
51105,
},
["Ingrediente Aleatório Difícil"] = {
51107,
},
["Explosão Arcana Potencializada"] = {
51110,
59377,
},
["Invisibilidade de Múncio Tirambaço (Mangal)"] = {
51113,
},
["Invisibilidade de Múncio Tirambaço (Acampamento)"] = {
51114,
},
["Detectar Invisibilidade de Múncio (Mangue)"] = {
51115,
},
["Detectar Invisibilidade de Múncio (Acampamento)"] = {
51116,
},
["Tinnitus"] = {
51120,
},
["Bomba Relógio"] = {
51121,
54962,
59376,
61393,
64068,
65130,
104781,
175631,
},
["Ataque de Raio Feroz"] = {
51122,
},
["Máquina Assassina"] = {
51124,
51128,
204143,
438833,
1250715,
},
["Olhar Calcinante"] = {
51125,
51136,
59866,
59867,
188513,
214415,
214419,
214421,
214422,
242711,
247320,
259133,
259136,
308945,
308962,
},
["Nova Forma de Sombra"] = {
51126,
55086,
},
["Detonação da Bomba Relógio"] = {
51132,
},
["Ingrediente Aleatório Fácil"] = {
51134,
},
["Reanimação do Flagelo"] = {
51139,
},
["Evocar Alvo de Olhar Calcinante"] = {
51146,
51147,
},
["Soldado Raso Argênteo Derrotado: Evocar Soldado Raso Argênteo Flagelado"] = {
51148,
},
["Evocar Espírito do Coiote"] = {
51149,
},
["Estilhaçamento de Cristal Visual"] = {
51150,
},
["Colocar Cristais do Pilar Beira-céu"] = {
51151,
},
["Aura de Ingrediente Aleatório Médio"] = {
51154,
},
["Chute de Cristal"] = {
51156,
},
["Aura de Ingrediente Aleatório Difícil"] = {
51157,
},
["Deslocamento Planar"] = {
51162,
153623,
},
["Atirador de Novelo Emaranhado"] = {
51165,
},
["Gerador de Raio Feroz"] = {
51169,
},
["Ataque Enraivecido"] = {
51170,
},
["Desaparecimento do Espírito do Coiote"] = {
51171,
52173,
},
["Relâmpago para Nuvem"] = {
51172,
},
["Um novelo emaranhado: Teias Envolventes - Efeito"] = {
51173,
},
["Evocar Dragonete do Meridiano"] = {
51175,
},
["Aura de Desaparecimento do Espírito do Coiote"] = {
51176,
},
["Evocar Goregek, o Caçador Pinhacerda"] = {
51186,
},
["Forcecast Summon Goregek"] = {
51187,
},
["Evocar Dajik, o Caça-vespas"] = {
51188,
},
["Evocar Zepik, o Caça-gorloc"] = {
51189,
},
["Evocar Lafu"] = {
51190,
},
["Evocar Jaloot"] = {
51191,
},
["Evocar Mútli"] = {
51192,
},
["Cosmético – Escudo de Força de Fogo (Vermelho)"] = {
51193,
},
["Cosmético – Fogo de Pólio Baixo"] = {
51195,
56274,
57931,
},
["Forcecast Summon Dajik"] = {
51196,
},
["Forcecast Summon Zepik"] = {
51197,
},
["Forcecast Summon Lafoo"] = {
51198,
},
["Forcecast Summon Jaloot"] = {
51199,
},
["Forcecast Summon Moodle"] = {
51200,
},
["Cosmético – Corpo com Fumaça"] = {
51201,
},
["Destruir Carniçal"] = {
51202,
},
["Mente Corroída"] = {
51203,
},
["Evocar Espírito Sanguíneo onKill"] = {
51205,
},
["Evocar Espírito Sanguíneo (Estouro de Míssil)"] = {
51208,
},
["Usar Incenso de Su-Rahm"] = {
51210,
},
["Desaparecimento dos Espíritos Sanguíneos"] = {
51212,
},
["Aura Ativa do Santuário do Clima"] = {
51213,
},
["Desaparecer Espírito Sanguíneo (visual)"] = {
51214,
},
["Desaparecer Prisioneiros de Valgarde"] = {
51215,
},
["Bonusinvis Alquimista Aprendiz"] = {
51216,
},
["Escravo de Goregek"] = {
51217,
},
["Feitiço de Teste do Kyle 2 (Uso Interno)"] = {
51220,
},
["Táxi para Posto Avançado da Liga dos Exploradores"] = {
51221,
},
["Sabor de Rota do Táxi"] = {
51222,
80010,
},
["Evocar Raptor"] = {
51224,
},
["Poder de Ataque Aumentado 30"] = {
51225,
},
["Crédito pela Morte de Asa Seca de Morcego"] = {
51226,
},
["Crédito pela Morte de Verme de Lama Lodosa"] = {
51227,
},
["Crédito pela Morte de Semente Âmbar"] = {
51228,
},
["Crédito pela Morte de Muco Gelado de Serpente"] = {
51229,
},
["Crédito pela Morte do Alquimista Bacamarte"] = {
51232,
},
["Captain Grondel Kill Credit"] = {
51233,
},
["Aura do Morro dos Feralma"] = {
51234,
},
["Passageiro 1 do Dan - Abandonar"] = {
51238,
},
["Aura do Refúgio Brumurmúria"] = {
51239,
},
["ZP - Retch! (Bunny Aura)"] = {
51241,
},
["ZP - Retch! (Bunny)"] = {
51242,
},
["Posicionar Estandarte"] = {
51247,
70511,
156222,
323154,
},
["Evocar Estandarte de Agente da Cruzada"] = {
51249,
},
["Ejetar Todos os Passageiros do Dan"] = {
51254,
},
["Chamas Fumegantes, Geist"] = {
51255,
},
["Correntes do Crocolisco Cativo"] = {
51256,
},
["Evocar Crocolisco Possuído"] = {
51257,
},
["Forcecast Summon Crocolisk"] = {
51258,
},
["Alerta de Limite"] = {
51259,
51272,
56966,
1290514,
},
["Vigor Aumentado 25"] = {
51263,
},
["Bênção de Zim'abwa"] = {
51265,
},
["Pilar de Gelo"] = {
51271,
167171,
281214,
316849,
},
["Agilidade Aumentada 15"] = {
51274,
},
["Incinerar Cadáver"] = {
51276,
},
["CpM de Soldado Raso Argênteo Derrotado"] = {
51279,
},
["Evocar Espírito Sanguíneo (Estouro Breve de Míssil)"] = {
51280,
},
["Aura Prévia do Espírito Sanguíneo"] = {
51282,
},
["Aura Prévia2 do Espírito Sanguíneo"] = {
51283,
},
["Alimentar Ajudante – Visual"] = {
51284,
},
["Golpe Sanguinário"] = {
51285,
77558,
87359,
186729,
262683,
262750,
445791,
},
["Evocar Serviçal de Freya"] = {
51286,
},
["Seta do Caos"] = {
51287,
69576,
77069,
79939,
116858,
135664,
138559,
156975,
161142,
163308,
164846,
170435,
170442,
170446,
178076,
183227,
183346,
185812,
186523,
186947,
189992,
192956,
193022,
196670,
205121,
211571,
213229,
215279,
215409,
216095,
230852,
235951,
243300,
295420,
394244,
394246,
418558,
434589,
474375,
1217169,
1240170,
1257298,
1275781,
},
["Matar Ajudante do Tribunal"] = {
51288,
51289,
},
["Sede de Almas"] = {
51290,
51291,
51292,
179870,
},
["Grão-mestre Pescador"] = {
51293,
64484,
},
["Grão-mestre Cozinheiro"] = {
51295,
},
["Grão-mestre Ferreiro"] = {
51298,
},
["Grão-mestre Coureiro"] = {
51301,
},
["Grão-mestre Alquimista"] = {
51303,
},
["Grão-mestre Engenheiro"] = {
51305,
},
["Determinação Resoluta"] = {
51307,
373456,
},
["Grão-mestre Alfaiate"] = {
51308,
},
["Grão-mestre Joalheiro"] = {
51310,
},
["Grão-mestre Encantador"] = {
51312,
},
["Um novelo emaranhado: Evocar Pulverizador da Peste Quebrado"] = {
51314,
},
["Toque Leproso"] = {
51315,
},
["Lobotomizar"] = {
51316,
163615,
},
["Evocar Crocolisco Enorme"] = {
51317,
},
["Boneco de Freya"] = {
51318,
},
["Disfarce de Samambaia-da-areia"] = {
51319,
},
["Evocar Xamã Vekjik"] = {
51321,
},
["Teias"] = {
51322,
157317,
433853,
1266741,
},
["Contagem Regressiva da Missão de Voz-da-chuva Ferido"] = {
51323,
},
["Disparar RJR"] = {
51330,
},
["Acertar Maçã"] = {
51331,
},
["Errar Maçã"] = {
51332,
},
["Escavando em Busca de Tesouro"] = {
51333,
51405,
290857,
290892,
},
["Freya Trigger Dummy"] = {
51335,
},
["Início da Escolta de Oráculo Ferido"] = {
51341,
},
["Evocar Teste de Bicho"] = {
51342,
},
["Efeito de Medo de Pinhavalha"] = {
51343,
},
["Aura de Medo de Pinhavalha"] = {
51344,
},
["Evoca Baú Drakkari Antigo"] = {
51345,
},
["Derrota da Empreendimentos S.A!"] = {
51346,
51348,
51351,
51352,
51353,
},
["Derrota da Empreendimentos S.A."] = {
51349,
51359,
51360,
},
["Bacia Sholazar – Videira de Freya"] = {
51354,
},
["Lançador de Arpões"] = {
51355,
},
["Vômito Torpe"] = {
51356,
54340,
},
["Evocar Aranha"] = {
51357,
149990,
183394,
309984,
1315902,
},
["Andar de trenó"] = {
51358,
},
["Canalização Sagrada"] = {
51361,
118247,
148466,
235056,
248351,
279250,
301178,
315366,
319931,
428789,
1227023,
1270886,
},
["Onda da Natureza"] = {
51365,
},
["Errar Maçã, Acertar Pássaro"] = {
51366,
},
["Pura maldade: Raízes Enredantes Visual"] = {
51367,
},
["Sinal para o Bicante Cair"] = {
51369,
},
["Evocar Espectro Drakkari"] = {
51370,
},
["Maçã Cai no Chão"] = {
51371,
},
["Canalização Elétrica e de Gelo"] = {
51380,
},
["Arremessar Granada"] = {
51381,
171720,
},
["Forcecast Summon Huge Crocolisk"] = {
51382,
},
["Arma Rúnica Congelada 2"] = {
51385,
},
["Arma Rúnica Congelada 3"] = {
51386,
},
["Arma Rúnica Congelada 4"] = {
51387,
},
["Arma Rúnica Congelada 5"] = {
51388,
},
["Pura maldade: Repulsão de Saronita"] = {
51393,
},
["Estado de Dizimar"] = {
51394,
},
["Força Vital"] = {
51395,
75026,
125179,
125180,
250030,
250043,
250048,
250467,
254269,
274149,
278891,
},
["Pura maldade: Cutelo de Korfax"] = {
51396,
},
["Escavar Cristal Rutilante"] = {
51397,
},
["Escavar Armadura Irisada"] = {
51398,
},
["Escavar Gema Faiscante"] = {
51400,
},
["Escavar Travessa Polida"] = {
51401,
},
["Escavar Tesouro Cintilante"] = {
51402,
},
["Desaparecimento dos Manipuladores do Cristal"] = {
51403,
},
["Chave do Cristal do Ritual"] = {
51404,
},
["Aura Escavando em Busca de Tesouro"] = {
51407,
},
["Grande Urso de Batalha"] = {
51412,
},
["Aura de Sopro Peçonhento"] = {
51414,
},
["Sopro Peçonhento"] = {
51415,
1290171,
1290174,
1293336,
1293337,
1299064,
1299065,
},
["Ping Escavando em Busca de Tesouro"] = {
51420,
},
["Golpe Destrutivo"] = {
51430,
},
["Liberação de Poder"] = {
51431,
},
["Evocar Serviçal Desmiolado"] = {
51433,
51436,
},
["Evocar Raspadeira"] = {
51435,
},
["Ossos Fumegantes"] = {
51437,
51438,
246917,
246918,
289352,
289353,
},
["Escavar Lebre Brilhante"] = {
51441,
},
["Bênção da Lebre Faiscante"] = {
51442,
},
["Escavar Inseto Irisado"] = {
51443,
},
["Brilho do Inseto Irisado"] = {
51444,
},
["Apresente-se à Tita: Táxi da Pista de Pouso do Biela até as Tocas da Morte"] = {
51446,
},
["Forcecast Set Oracle Friendly"] = {
51447,
},
["Missão Introdutória dos Oráculo Cumprida"] = {
51448,
},
["Corrupção Rúnica"] = {
51460,
51462,
},
["Semblante Vinculado ao Gelo"] = {
51461,
53274,
53275,
},
["Fúria de Feralma"] = {
51469,
},
["Poder Férreo"] = {
51484,
},
["Pele de Terra"] = {
51489,
},
["Tempestade Relampejante"] = {
51490,
52717,
53071,
55825,
57784,
59154,
60010,
71935,
77556,
79797,
80068,
204406,
204408,
221092,
222883,
227509,
228947,
238515,
252571,
252589,
252590,
252591,
270760,
281377,
371773,
372532,
385141,
385168,
385311,
397265,
397266,
397267,
1246513,
},
["Golpe Implacável"] = {
51491,
59039,
120672,
},
["Punho de Ferro"] = {
51494,
134832,
134833,
134859,
},
["Upper Deck - Montaria Ursina"] = {
51495,
},
["Raio Cinzelador"] = {
51496,
59034,
75184,
},
["Labareda Ardente"] = {
51500,
58579,
86087,
122012,
131781,
206224,
228193,
228197,
228200,
247912,
288494,
427247,
},
["Eliminar Missões de Patrulha"] = {
51506,
},
["Evocar Estilha"] = {
51507,
},
["G.R.A.N.A.D.A de Festa"] = {
51508,
51510,
},
["Eliminar Missões de Patrulha II"] = {
51509,
},
["Lançar Pedregulho de Gelo"] = {
51511,
51590,
},
["Égide de Neltharion"] = {
51512,
},
["Eliminar Missões de Patrulha troll"] = {
51515,
},
["Visual de Iniciado Cavaleiro da Morte"] = {
51519,
},
["Iniciado Cavaleiro da Morte (Humano)"] = {
51520,
},
["Iniciado Cavaleiro da Morte (Humana)"] = {
51534,
},
["Iniciado Cavaleiro da Morte (Elfo Noturno)"] = {
51535,
},
["Cavaleiro da Morte Iniciado (Elfa Noturna)"] = {
51536,
},
["Cavaleiro da Morte Iniciado (Anã)"] = {
51537,
},
["Iniciado Cavaleiro da Morte (Anão)"] = {
51538,
},
["Iniciado Cavaleiro da Morte (Gnomo)"] = {
51539,
},
["Iniciado Cavaleiro da Morte (Gnomida)"] = {
51540,
},
["Iniciado Cavaleiro da Morte (Draenei)"] = {
51541,
},
["Iniciado Cavaleiro da Morte (Draenaia)"] = {
51542,
},
["Iniciado Cavaleiro da Morte (Orc)"] = {
51543,
},
["Iniciado Cavaleiro da Morte (Orquisa)"] = {
51544,
},
["Iniciado Cavaleiro da Morte (Trolesa)"] = {
51545,
},
["Iniciado Cavaleiro da Morte (Troll)"] = {
51546,
},
["Iniciado Cavaleiro da Morte (Tauren)"] = {
51547,
},
["Iniciado Cavaleiro da Morte (Taurena)"] = {
51548,
},
["Iniciado Cavaleiro da Morte (Renegado)"] = {
51549,
},
["Iniciado Cavaleiro da Morte (Renegada)"] = {
51550,
},
["Iniciado Cavaleiro da Morte (Elfo Sangrento)"] = {
51551,
},
["Iniciado Cavaleiro da Morte (Elfa Sangrenta)"] = {
51552,
},
["Agarrar Carne nos Gadanhos"] = {
51553,
},
["Botas de Guardaquitina Pretas"] = {
51568,
},
["Perneiras Árticas Escuras"] = {
51569,
},
["Peito d'Armas Ártico Escuro"] = {
51570,
},
["Munhequeiras Árticas"] = {
51571,
},
["Elmo Ártico"] = {
51572,
},
["Patrulhando"] = {
51573,
237851,
},
["Despir Aura Patrulhando"] = {
51580,
},
["[DND] Creature Random Size (0 - 50)"] = {
51583,
},
["Torrente Gelada"] = {
51584,
209692,
},
["Estado do Chamabruma"] = {
51589,
},
["Pegar Filhote Primordial"] = {
51592,
51593,
},
["Evocar Filhote Primordial"] = {
51595,
},
["Encasulado: Jogador fora da Missão"] = {
51596,
51598,
},
["Evocar Cativo do Flagelo"] = {
51597,
},
["Evocar Soldado Raso Cativo"] = {
51599,
},
["Paulada"] = {
51601,
80146,
91050,
120738,
127433,
133160,
163126,
217490,
220956,
244888,
249864,
316068,
321881,
338004,
342248,
1236781,
},
["Correntes de Rhunok"] = {
51606,
51607,
},
["Apreensão Estática"] = {
51612,
59033,
},
["Sacerdote de Rhunok: Canal para Profeta"] = {
51616,
},
["Cosmético – Escudo de Força Arcana (Amarelo – Torso x1.25)"] = {
51619,
},
["Sombras Enraivecidas"] = {
51622,
57854,
},
["Batida de Coração do Guardião de Sholazar"] = {
51623,
},
["Escravo do Goregek"] = {
51624,
},
["Mistura Mortífera"] = {
51626,
197044,
},
["Energia Venenosa"] = {
51637,
},
["Fenda Elemental: Visual de Fissura do Ar"] = {
51638,
},
["Aura de Frondes Voz-da-chuva"] = {
51639,
},
["Colocar Bandeira de Provocação"] = {
51640,
},
["Aura de Refúgio Piscabrilha"] = {
51641,
},
["Aura do Assentamento do Povo da Lança"] = {
51642,
},
["Aura da Aldeia de Kartak"] = {
51643,
},
["Aura da Aldeia Mofâmbulo"] = {
51644,
},
["Aura de Pilar Beira-céu"] = {
51645,
},
["Evocar Terra Congelada"] = {
51648,
},
["Aura do Pilar Sangue da Vida"] = {
51649,
},
["Aura do Covil Pinhacerda"] = {
51650,
},
["Aura de Colmeia Safira"] = {
51651,
},
["Aura de Coração do Rio"] = {
51652,
},
["Aura do Guardião Guaxinante"] = {
51653,
},
["Aura Guardiã de Gorloc"] = {
51654,
},
["BOTM – Criar Garrafa de Cerveja Vazia"] = {
51655,
},
["Deixa para Montar Mamute"] = {
51656,
},
["Bandeira de Provocação"] = {
51657,
52605,
177735,
177736,
177740,
177741,
177760,
177761,
396061,
396063,
457161,
457165,
1272185,
1272188,
},
["Cavalgar Mamute Demolifante"] = {
51658,
},
["Colocar Arnês"] = {
51659,
},
["Entregar Mamute"] = {
51660,
},
["Har'koa no Altar de Har'koa: Invisibilidade"] = {
51666,
},
["Ir ao Ponto"] = {
51667,
197020,
},
["Canal de Bridão"] = {
51670,
},
["Aríete"] = {
51678,
54107,
54109,
62308,
62345,
62376,
67441,
67796,
78372,
81888,
93492,
142665,
149417,
156643,
156646,
160147,
160193,
248780,
264254,
287099,
327098,
394312,
394313,
},
["Pisada Traseira"] = {
51681,
1231329,
},
["Matança"] = {
51690,
57840,
57841,
57842,
61851,
133009,
133010,
163287,
163288,
170687,
194364,
305356,
305359,
305360,
307207,
318541,
319107,
385813,
385814,
424556,
424562,
424564,
470786,
474478,
474483,
1235074,
1235097,
1235100,
1248011,
1248012,
1248032,
1248035,
1248065,
1248603,
1249937,
1259915,
1263280,
},
["BOTM - Jogar Garrafa Vazia - Determinação"] = {
51694,
},
["BOTM - Jogar Garrafa Vazia - Atingir Criatura"] = {
51695,
},
["BOTM - Jogar Garrafa Vazia - Atingir Chão"] = {
51697,
},
["Honra Entre Ladrões"] = {
51699,
198031,
198032,
},
["Portal do Altar de Quetz'lun"] = {
51715,
},
["Arraiazinha Etérea"] = {
51716,
},
["Altar de Quetz'lun: Evocar Corpo Material"] = {
51717,
},
["Altar de Quetz'lun: Efeito de Script Jogador Lança Imagem Espelhada"] = {
51718,
},
["Altar de Quetz'lun: Aura de Imagem Espelhada do Corpo Material"] = {
51719,
},
["Domínio sobre Áquerus"] = {
51721,
54055,
},
["Leque de Facas"] = {
51723,
63753,
65955,
67706,
69921,
79584,
79851,
82789,
96098,
97667,
107105,
128044,
133085,
142163,
145422,
148140,
150981,
150982,
156676,
164463,
165755,
173104,
177105,
177119,
178053,
183936,
221515,
226063,
234278,
242485,
267354,
267357,
272380,
273606,
283676,
285005,
286361,
294868,
315951,
326459,
427000,
455907,
458582,
458639,
458654,
464353,
1216641,
1216642,
1247747,
1249931,
1260640,
1260641,
1297429,
1302106,
1302584,
},
["Completar Missão Tenris Sanguebreu (ARMADILHA)"] = {
51728,
},
["Bênção de Zim'torga"] = {
51729,
51749,
},
["Disparar (Rosarães Guima)"] = {
51736,
},
["Blasonar Lâmina Rúnica"] = {
51737,
51762,
51769,
51770,
51771,
},
["Rodar"] = {
51739,
51767,
328158,
328239,
330540,
},
["Efeito da Armadilha Imolante"] = {
51740,
},
["Suicídio (Sem Log)"] = {
51744,
63417,
},
["Sinalizar Rosarães para Atacar"] = {
51748,
},
["Gritos dos Mortos"] = {
51750,
193364,
214798,
214817,
},
["Pisada Pesada do Pisante"] = {
51752,
},
["Domadora de Elementos Dagoda: Canal de Gelo"] = {
51754,
},
["Montar Pisante"] = {
51757,
},
["Reflexão Ígnea"] = {
51758,
},
["Evocar e Montar Pisante"] = {
51759,
},
["Chuva de Trevas"] = {
51761,
52149,
52152,
52171,
52180,
157772,
157773,
157780,
157785,
178517,
178518,
429046,
429047,
429049,
},
["Reflexão Arcana"] = {
51766,
},
["Scourge Invasion Blood Vat Bunny"] = {
51773,
},
["Brewfest - Relay Race - Intro - Fail Quest"] = {
51778,
},
["Seta de Fogofrio"] = {
51779,
69869,
69984,
70616,
88079,
146762,
164313,
167677,
199219,
431044,
468655,
1295919,
1295925,
},
["Evocar Protetor da Runa Negra"] = {
51780,
},
["Descontrole Demente"] = {
51781,
51782,
},
["Descarga Estática"] = {
51783,
140472,
140474,
140475,
220227,
245745,
270610,
296518,
298675,
298682,
298683,
302384,
303366,
303367,
303370,
342243,
391717,
473983,
474174,
474179,
474189,
1218189,
1219504,
1251783,
},
["Golpe Espectral"] = {
51786,
72198,
174540,
224175,
294514,
329466,
},
["Seta Mística"] = {
51787,
337344,
},
["Alma Perdida"] = {
51788,
184646,
195268,
213407,
304043,
333801,
362055,
362342,
362472,
365641,
365650,
365652,
367770,
415007,
},
["Criar Armadilha Imolante"] = {
51790,
},
["Ping Periódico de Guaxinante"] = {
51791,
},
["Localização Periódica de Guaxinante"] = {
51792,
},
["Gorloc Location Periodic"] = {
51793,
},
["Gorloc Location Ping"] = {
51794,
},
["Canalização Sombria (10 s)"] = {
51795,
},
["Brewfest - Relay Race - Intro - Quest Complete"] = {
51798,
},
["Intelecto Rúnico"] = {
51799,
},
["Poder de Malygos"] = {
51800,
},
["Crescimento Cristalino"] = {
51805,
196776,
196783,
201165,
309442,
309456,
},
["Fluxo de Poder"] = {
51806,
385923,
462309,
1262719,
1262720,
},
["Portal de Arthas"] = {
51807,
},
["Fúria da Revoada Azul"] = {
51808,
},
["Verificador de Pontos de Vida de Brann"] = {
51810,
},
["Completar Missão Tenris Sanguebreu (ITEM)"] = {
51812,
},
["Líderes de Jin'alai: Evocar o Tesouro de Chalo, o Louco"] = {
51813,
},
["Líderes de Jin'alai: Evocar o Tesouro de Gawanil"] = {
51814,
},
["Líderes de Jin'alai: Evocar o Tesouro de Kutube'sa"] = {
51815,
},
["Tufão"] = {
51817,
55087,
61391,
88074,
88075,
91341,
97636,
97637,
132469,
144205,
162631,
164337,
292155,
292156,
371793,
421636,
421647,
424373,
},
["Sobressalto Potente"] = {
51819,
61514,
},
["Remover Itens do Escudeiro"] = {
51822,
},
["Drakuru do Flagelo de Arthas"] = {
51825,
},
["Transformação Drakuru"] = {
51834,
},
["Cosmético – Canalizar Omni"] = {
51835,
},
["Bananas Caem no Chão"] = {
51836,
},
["Laranja Cai no Chão"] = {
51837,
},
["Mamão Cai no Chão"] = {
51839,
},
["Desaparecimento do Atirador de Frutas"] = {
51840,
},
["Arauto da Peste"] = {
51841,
},
["Ping de Localização de Galinha"] = {
51843,
},
["Force Cast Fruit Drop Trigger"] = {
51844,
},
["Proteção de Freya"] = {
51845,
62906,
62907,
62947,
},
["Frango Assustado"] = {
51846,
},
["Bênção da Cervejeira"] = {
51847,
68269,
110167,
286589,
},
["Caldeirão Perturbado"] = {
51848,
},
["Morceguinho Vampírico"] = {
51851,
},
["Olho de Áquerus"] = {
51852,
57532,
},
["Machado do Mata-monstros"] = {
51853,
},
["Seta da Morte"] = {
51854,
51855,
220101,
264106,
341105,
},
["Retribuição Sétupla"] = {
51856,
},
["Cutilada Gélida"] = {
51857,
79093,
79810,
152432,
155289,
159240,
},
["Sifão de Áquerus"] = {
51858,
51859,
},
["Abrindo caminho em Jin'Alai: Evocar Akil'zon"] = {
51861,
},
["Abrindo caminho em Jin'Alai: Evocar Mestre de Deuses de Zul'aman"] = {
51862,
},
["Abrindo caminho em Jin'alai: Missão Cumprida Forçar Lançamento"] = {
51863,
},
["Jogador Evoca Nabunda"] = {
51864,
},
["Evocar Nabunda"] = {
51865,
},
["Chutar Nabunda"] = {
51866,
},
["Fala de Nabunda"] = {
51867,
},
["Fala Periódica de Nabunda"] = {
51868,
},
["Summon Nass Target Bunny"] = {
51869,
},
["Coletar Amostras de Cabelo"] = {
51870,
},
["Crédito pela Morte de Nabunda"] = {
51871,
},
["Amostras de Cabelo Coletadas"] = {
51872,
},
["Verme de Sangue"] = {
51873,
79893,
165763,
196361,
197509,
282186,
},
["Impacto de Vento Frio"] = {
51877,
191038,
},
["Talho de Gelo"] = {
51878,
},
["Corroer Carne"] = {
51879,
55856,
57076,
72728,
347000,
},
["Purificar Espírito"] = {
51886,
66056,
82341,
103550,
234893,
426213,
440012,
},
["Retornar Olho de Áquerus"] = {
51887,
52694,
},
["Evocar Olho de Áquerus"] = {
51888,
416753,
},
["Evocar Nabunda ao Aceitar Missão"] = {
51889,
},
["Voo do Olho de Áquerus"] = {
51890,
},
["Meus filhos acima de tudo: Evocar Filho de Har'koa Libertado"] = {
51891,
},
["Visual do Olho de Áquerus"] = {
51892,
},
["Bigodes de Har'koa"] = {
51895,
},
["Guinchado da Banshee"] = {
51897,
75438,
},
["Chamado dos Mortos"] = {
51900,
195585,
195587,
195588,
195589,
202441,
202442,
267958,
267959,
346084,
357205,
},
["Açoite Onírico"] = {
51901,
78921,
249237,
},
["Caos"] = {
51902,
51903,
211657,
244624,
286449,
286451,
450007,
453620,
1223198,
1232175,
1241892,
1244253,
1244254,
1244291,
1244296,
1244319,
1245052,
1253220,
},
["Evocar Carniçais na Cruzada Escarlate"] = {
51904,
54522,
},
["Death Knight Rune Weapon Scaling"] = {
51906,
},
["Disparar Pinhavalha"] = {
51907,
},
["Cosmético – Passo Furtivo"] = {
51908,
127511,
137091,
},
["Chutando Nobambo: Missão Concluída (Forçar Lançamento)"] = {
51909,
},
["Chutando Nabunda: Missão Concluída"] = {
51910,
},
["Determinação Imorredoura"] = {
51915,
180718,
185561,
191239,
1257914,
},
["Determinação Imorredoura (TORNAR VISÍVEL PARA O EVOCADOR APENAS)"] = {
51916,
},
["Impacto de Vapor Cosmético"] = {
51920,
},
["Sonho Falho"] = {
51922,
51928,
},
["Voo do Olho de Áquerus (Aceleração)"] = {
51923,
},
["Fantasia de Corsário"] = {
51926,
403606,
},
["Visual Decomposição_Morte"] = {
51927,
},
["Explosão Sangrenta (Verde)"] = {
51929,
},
["Transformação de Troll do Flagelo"] = {
51930,
},
["Jogar Laranja"] = {
51931,
121903,
},
["Jogar Banana"] = {
51932,
118006,
127412,
127413,
130803,
374095,
393945,
},
["Jogar Mamão"] = {
51933,
},
["Trigger Throw Orange"] = {
51934,
},
["Trigger Throw Bananas"] = {
51935,
},
["Trigger Throw Papaya"] = {
51936,
},
["Clarão Visual"] = {
51939,
},
["Etapas da Destilação Completas"] = {
51941,
},
["Destilação Completa"] = {
51943,
},
["Manobra Evasiva"] = {
51946,
173302,
},
["Crédito pela Morte de Margarita"] = {
51949,
},
["Amuleto da Sorte de Ferro Negro"] = {
51952,
},
["Cachimbo de Ferro Negro"] = {
51953,
},
["Alçado"] = {
51954,
},
["Bêbado Abjeto"] = {
51955,
},
["Chamado do Guardião da Vida"] = {
51957,
},
["Teleporte: Zul'Farrak"] = {
51958,
},
["Rede para Galinha"] = {
51959,
},
["Serpe Gélida de Montaria"] = {
51960,
},
["Cobertura de Galinha Capturada"] = {
51961,
},
["Oferecer Ponche da Selva"] = {
51962,
},
["Incenso do Atormentador"] = {
51964,
},
["Disfarce do Flagelo"] = {
51966,
52191,
52192,
52842,
},
["Mojo do Deus Urso Ártico"] = {
51967,
},
["Um fim para o sofrimento: Aceitação de Missão/Opção de Fofoca"] = {
51968,
},
["Instabilidade do Disfarce do Flagelo"] = {
51971,
},
["Crédito de Forja"] = {
51973,
51974,
},
["Crédito de Prefeitura"] = {
51976,
51977,
},
["Visgo de Yormungar"] = {
51978,
},
["Castelo Escarlate"] = {
51979,
},
["Crédito de Castelo Escarlate"] = {
51980,
},
["Crédito de Capela"] = {
51981,
51982,
},
["Olhos de Visão Longínqua"] = {
51985,
},
["Sobre um Cavalo Pálido"] = {
51986,
391817,
392096,
},
["Raios e Trovões"] = {
51995,
140177,
1288049,
1288074,
1288087,
1288092,
1288235,
1292518,
1314051,
},
["Mortalha"] = {
52006,
195517,
195519,
},
["Agente Mutagênico Etéreo"] = {
52009,
},
["Disfarce do Flagelo se Desfazendo"] = {
52010,
},
["Raio Renovador"] = {
52011,
},
["Quebrar e Rosnar"] = {
52021,
},
["Forma Férrea"] = {
52022,
},
["Evocar Bacia"] = {
52023,
},
["Atrair Carniçal"] = {
52037,
},
["Crédito de Conversação com Freya"] = {
52045,
},
["Bênção de Zim'rhuk"] = {
52051,
},
["Míssil Teleguiado"] = {
52053,
67192,
135546,
135547,
136348,
136352,
260811,
260813,
260815,
260829,
260835,
260836,
260837,
260838,
287575,
287576,
312108,
312109,
312126,
1227441,
1227442,
1228335,
},
["Teleporte de Sholazar para Un'goro"] = {
52056,
},
["Teleporte de Un'goro para Sholazar"] = {
52057,
},
["Medo Relâmpago"] = {
52061,
},
["Aura Periódica de Arremessar Bomba"] = {
52065,
},
["Chamado do Etimidiano"] = {
52066,
52081,
52082,
},
["Aura de Regeneração"] = {
52067,
57056,
},
["Gatilho de Remoção de Disfarce de Guardapeste"] = {
52068,
},
["Remoção de Disfarce de Guardapeste"] = {
52069,
},
["Evocar Anão Ousado"] = {
52070,
},
["Raiva Mortífera"] = {
52071,
},
["Anão Dá Laranja"] = {
52073,
},
["Anão Dá Bananas"] = {
52074,
},
["Imunidade de Cavalgante de Etimidiano"] = {
52075,
},
["Anão Dá Mamão"] = {
52076,
},
["Chamas Fumegantes Persistente"] = {
52077,
},
["Trigger Spawn Dwarf"] = {
52078,
},
["Impacto de Raio Feroz"] = {
52079,
},
["Rachadura de Osso"] = {
52080,
},
["Faca de Ahunae"] = {
52083,
52090,
},
["Script 01 de Teleporte de Drakuramas"] = {
52089,
},
["Teleporte de Drakuramas 01"] = {
52091,
},
["Carga Elétrica Temporária"] = {
52092,
52097,
},
["Efeito de Teleporte Cosmético"] = {
52096,
},
["Carregar"] = {
52098,
56458,
118025,
165873,
186669,
186677,
186678,
270103,
286612,
296266,
356711,
360356,
368497,
369324,
1214013,
1214027,
1303023,
1303507,
},
["Evocar Rastreador Feralma"] = {
52100,
},
["Punhos Ardentes"] = {
52101,
76086,
114807,
114808,
145583,
175593,
272668,
272669,
},
["Sono de Gorloc"] = {
52102,
},
["Animação de Caminhada Furtiva"] = {
52103,
},
["Pancada Ardente"] = {
52105,
},
["Soberanos de Invérnia"] = {
52108,
},
["Colocar Troncos"] = {
52115,
},
["Fragmentos Pulsantes"] = {
52117,
52118,
},
["Intensidade de Jaloot"] = {
52119,
},
["Larva de Sangue"] = {
52121,
249251,
},
["Raio da Máquina de Sangue"] = {
52122,
},
["Ataque do Anuviador Celeste"] = {
52124,
52125,
52147,
},
["Incitar Vermes"] = {
52126,
249249,
},
["Pancada Gigantesca"] = {
52139,
},
["Correntes de Mofâmbulo"] = {
52140,
},
["Olho de Negraluna"] = {
52141,
132789,
},
["Evocar Vítima de Mofâmbulo"] = {
52142,
},
["Evocar Runa Explosiva"] = {
52144,
249268,
},
["Cosmético – Amor"] = {
52148,
62011,
111786,
129486,
},
["Rede de Morcego"] = {
52151,
},
["Canhão Automático Montado"] = {
52153,
},
["Evocar Brilhantes"] = {
52156,
},
["Crédito de Missão Mofâmbulo"] = {
52157,
},
["Enviar Ping para Mofâmbulo Si Mesmo"] = {
52159,
},
["Pistas Corretas"] = {
52160,
},
["Gekgek's Say Trigger"] = {
52161,
},
["Gekgek's Say Periodic"] = {
52162,
},
["Pistas Incorretas"] = {
52163,
},
["Raio da Máquina de Sangue da Invasão do Flagelo, Tonel"] = {
52164,
},
["Cosmético – Atordoamento (sem anim)"] = {
52165,
},
["Blood Machine Bunny Dest Machine OnSpawn"] = {
52168,
},
["Devastar Vítima de Mofâmbulo"] = {
52170,
},
["Chapéu Famoso de Dom Ramón"] = {
52172,
},
["Decifrar"] = {
52175,
283065,
},
["Tumba dos Sem-coração"] = {
52182,
},
["Grilhões de Submissão"] = {
52185,
},
["Sinto um distúrbio: Evocar Felino de Har'koa"] = {
52186,
},
["Sinto um distúrbio: Personagem Forçar Lançamento de Fofoca"] = {
52187,
},
["Sinto um distúrbio: Abandonar Veículo"] = {
52189,
},
["Evocar Veículo Gárgula"] = {
52190,
},
["Forçar Lançamento de Disfarce do Flagelo"] = {
52193,
},
["Forçar Lançamento de Evocar Gárgula"] = {
52194,
},
["Conquistador Ninhálgida"] = {
52196,
},
["Pergaminho na Arca"] = {
52198,
},
["Vic's Plane Dummy"] = {
52199,
},
["Evocar Máquina Voadora do Vic"] = {
52200,
},
["Disparo de Gundam"] = {
52201,
52202,
},
["Voo de Gárgula: Abandonar Veículo"] = {
52203,
},
["Ejetar Passageiro 3"] = {
52205,
64631,
94673,
95204,
},
["Malho em Salto ao Rosto"] = {
52206,
52631,
69504,
71164,
83008,
},
["Devorar Humanoide"] = {
52207,
52632,
53110,
53111,
69503,
71163,
83007,
},
["Tesouros de Voz-da-chuva: Invisibilidade"] = {
52213,
},
["Tesouros de Voz-da-chuva: Ver Invisibilidade"] = {
52214,
},
["Kartak e Piscabrilha: Invisibilidade"] = {
52215,
},
["Kartak e Piscabrilha: Ver Invisibilidade"] = {
52217,
},
["Máquina Voadora do Vic"] = {
52218,
},
["O Sopro de Har'koa"] = {
52219,
},
["Caos da Fonte de Almas"] = {
52222,
},
["Chapinhar"] = {
52223,
152584,
},
["Cosmético – Feridas Infectadas"] = {
52225,
},
["Pousar Máquina Voadora"] = {
52226,
56793,
},
["Diluir Caldeirões da Praga"] = {
52227,
},
["Infectado com a Peste"] = {
52230,
},
["Efeito de Caldeirões Diluídos"] = {
52231,
},
["Evocar Guardapeste Alarmado"] = {
52232,
},
["Visual de Teleporte (Mal)"] = {
52233,
52235,
},
["Atraso de Evocar Estouro de Abóbora"] = {
52236,
},
["Pisada Estilhaçante"] = {
52237,
59529,
142771,
157291,
157307,
157308,
157310,
157311,
211785,
269674,
275552,
319188,
322978,
445559,
1257502,
1264344,
},
["Têmpera"] = {
52238,
52654,
52661,
308452,
1268828,
},
["Script 02 de Teleporte de Drakuramas"] = {
52239,
},
["Teleporte de Drakuramas 02"] = {
52240,
},
["Estado de Banimento Negro"] = {
52241,
},
["Base para Vingança: Canal do Caos da Fonte de Almas"] = {
52242,
},
["Radiação Laranja, Pequena"] = {
52243,
},
["Encantar Geist"] = {
52244,
},
["Colher Cristal da Praga"] = {
52245,
},
["Passageiro 2 do Dan - Abandonar"] = {
52246,
},
["Alvejar Cristal"] = {
52247,
},
["Crédito pela Morte – Geist Pestilento"] = {
52248,
},
["Bagata do Ar de Quetz'lun"] = {
52249,
},
["Bagata de Quetz'lun"] = {
52250,
},
["Vara Mandingada de Quetz'lun"] = {
52251,
},
["Canalizar Encantar"] = {
52252,
52389,
52487,
53102,
},
["Foguetes Ar-ar"] = {
52254,
},
["Motor em Chamas"] = {
52255,
},
["Validação da Máquina Voadora do Vic"] = {
52256,
},
["Evocar Cristal da Praga Colhido"] = {
52258,
},
["Vic's Flying Machine Aggro Dummy"] = {
52259,
},
["Vic's Flying Machine Aggro Periodic"] = {
52260,
},
["Cristal Cristal da Praga"] = {
52261,
},
["Encurralado e Enraivecido!"] = {
52262,
},
["Cavalo Roubado"] = {
52263,
},
["Entregar Cavalo Roubado"] = {
52264,
},
["Repo"] = {
52265,
},
["Chamar o Cavalgante Negro"] = {
52266,
},
["Desaparecimento de Cavalo"] = {
52267,
},
["Estouro de Raios"] = {
52269,
54916,
137233,
138196,
224128,
},
["Impacto Violento"] = {
52271,
168944,
168959,
168961,
279696,
279697,
},
["Arremesso de Pedregulho"] = {
52272,
139279,
139280,
167680,
167683,
176225,
258180,
258181,
258182,
276061,
355464,
355465,
399062,
399063,
468959,
468965,
468969,
468974,
},
["Consumir Gorloc"] = {
52274,
},
["Reino das Sombras"] = {
52275,
52357,
52359,
52693,
441868,
1266188,
},
["Evocar Kartak"] = {
52276,
},
["Evocar Corcel da Morte"] = {
52277,
52291,
52382,
},
["Bagata de Fogo de Quetz'lun"] = {
52278,
},
["O inferno treme de fúria: Alta-sacerdotisa Tua-Tua em Queimar"] = {
52279,
},
["Corcel Liberto"] = {
52280,
},
["Chama do Vidente"] = {
52281,
},
["Rugido do Senhor da Guerra"] = {
52283,
},
["Bagata de Gelo de Quetz'lun"] = {
52287,
},
["Evocar Cavalgante Negro de Áquerus"] = {
52289,
},
["Elementos Dominados"] = {
52290,
},
["Desaparecimento do Cavalgante Negro de Áquerus"] = {
52294,
},
["CDM 1"] = {
52298,
52299,
52300,
52301,
52312,
},
["O inferno treme de fúria: Sumo Sacerdote Hawinni em Congelar"] = {
52303,
},
["Carga Furiosa"] = {
52305,
52311,
101025,
138062,
138063,
202224,
202225,
272646,
364133,
364180,
364183,
364187,
392233,
392235,
392236,
392597,
418637,
418639,
418640,
418642,
425029,
425031,
455846,
455848,
455851,
455853,
},
["Muco Recolhido"] = {
52306,
},
["Escarro da Hidra"] = {
52307,
},
["Coletar Amostra de Muco"] = {
52308,
},
["Vontade do Guerreiro"] = {
52309,
},
["Iniciar Corrida de Corcel da Morte"] = {
52313,
52360,
},
["Colocar Cargas"] = {
52315,
},
["Defender"] = {
52317,
62552,
62719,
64100,
64101,
66482,
142174,
142392,
236018,
260830,
269110,
415971,
415975,
427342,
427359,
},
["Batida do Lenhador"] = {
52318,
},
["Réquiem do Cavaleiro"] = {
52319,
},
["O inferno treme de fúria:Pedaço de Gelo Ponto de Circunferência Aleatória"] = {
52320,
},
["Perseverança dos Deuses"] = {
52321,
52323,
},
["Detonar Cargas"] = {
52322,
},
["Explosão do Carroção do Flagelo"] = {
52324,
},
["Explodir Carroção do Flagelo: Rolamento"] = {
52325,
},
["Salto das Sombras"] = {
52327,
131266,
131271,
131276,
183742,
183758,
189187,
245738,
245741,
245742,
254143,
254144,
254151,
254585,
254586,
254587,
387673,
387680,
387693,
387698,
1234231,
1234232,
1234235,
},
["Gosma Maleável"] = {
52328,
},
["Explodir Carroção do Flagelo: Estrutura"] = {
52329,
},
["Explodir Carroção do Flagelo: Grade"] = {
52330,
},
["Explodir Carroção do Flagelo: Roda"] = {
52332,
},
["Evocar Soo-holu"] = {
52333,
},
["Gosma Bruta"] = {
52334,
},
["Derrubar Disfarce do Flagelo"] = {
52335,
},
["CDM 1 Ativar Míssil"] = {
52336,
52337,
},
["Espírito de Har'koa"] = {
52340,
},
["Mal Fervente"] = {
52342,
},
["Gatilho de Agro do Subchefe Kirk'Thir"] = {
52343,
},
["Mal Antigo"] = {
52345,
},
["Habilidades do Cavaleiro"] = {
52347,
},
["Iniciar Corrida"] = {
52348,
293258,
},
["Dominar"] = {
52349,
52350,
61343,
133774,
351758,
387606,
395102,
396275,
1252846,
1252848,
1252860,
1252861,
1260216,
1260217,
1273084,
1273085,
1273086,
1281780,
1281783,
},
["Proteção de Quetz'lun"] = {
52351,
},
["Devorar Carne"] = {
52352,
52467,
58758,
58762,
70393,
245101,
323696,
330586,
337943,
},
["Script Effect - Creature Capture GUID to Dot Variable"] = {
52353,
},
["Script Effect - Creature Attack GUID from Dot Variable"] = {
52354,
},
["Crédito de Crédito de Missão Cumprida"] = {
52355,
},
["Patas Velozes"] = {
52358,
},
["Corrida da Morte Completa"] = {
52361,
},
["Chamado do Cavaleiro"] = {
52362,
},
["Chamar Salanar"] = {
52363,
},
["Teleportar Defensores"] = {
52364,
},
["Dividir Teleporte (Horda) (Barco 1)"] = {
52365,
},
["Ritual de Quetz'lun"] = {
52366,
},
["Aqui se faz, aqui se paga: Ritual de Quetz'lun 02"] = {
52367,
},
["Detonar Explosivos"] = {
52369,
52371,
},
["Verificação Periódica de Desaparecimento"] = {
52370,
},
["Reivindicar Poder"] = {
52381,
265578,
},
["Cosmético – Efeito de Acovardar Periódico"] = {
52384,
},
["Cosmético – Acovardar Periódico"] = {
52385,
},
["You Reap What You Sow: Ritual Bunny Channel"] = {
52388,
},
["Encantar Serviçal de Drakuru"] = {
52390,
},
["Terra Queimada"] = {
52392,
52393,
78904,
84324,
114460,
114461,
114463,
114464,
114465,
126856,
126858,
126859,
126862,
126865,
129243,
146221,
146223,
146225,
146228,
146402,
146404,
151766,
151767,
151775,
194324,
227481,
227482,
247135,
247136,
},
["Enfurecer Feroz"] = {
52400,
},
["Força Atordoante"] = {
52402,
},
["Evocar Golem Derretido"] = {
52405,
},
["WotLK Prologue Light Beam"] = {
52407,
},
["Impacto de Cequatrum"] = {
52408,
66676,
},
["Destructive Ward Kill Credit"] = {
52409,
},
["Posicionar Carga de Cequatrum"] = {
52410,
54026,
},
["Pulso de Crédito pela Morte de Darmuk"] = {
52412,
52413,
},
["Arrastar Vagonete da Mina"] = {
52414,
52465,
52595,
},
["Carregando Cequatrum"] = {
52415,
},
["Evocar Vagonete da Mina"] = {
52416,
141550,
141554,
},
["Largar Carga de Cequatrum"] = {
52417,
},
["Carregar Cequatrum"] = {
52418,
66271,
},
["Deflexão"] = {
52419,
52420,
52879,
59181,
92614,
92615,
114274,
128346,
184778,
256711,
},
["Wyrmrest Defender: On Low Health Boss Emote to Controller - Random"] = {
52421,
},
["Script de Batida de Coração Tolerância zero"] = {
52422,
},
["Traumatismo Craniano"] = {
52425,
},
["Serviçal de Drakuru Batida de Coração Periódico"] = {
52426,
},
["WotLK Prologue Light Beam, minor"] = {
52427,
},
["Forçar Unidade a lançar Raio de Luz, menor"] = {
52428,
},
["Mente Distorcida"] = {
52430,
},
["Corpo Distorcido"] = {
52431,
},
["Golpe Imolante"] = {
52433,
59530,
},
["Canhão Escarlate"] = {
52435,
},
["Ataque do Canhão Escarlate"] = {
52436,
},
["Evocar Enxameador Estalanda"] = {
52438,
52439,
},
["Enxame"] = {
52440,
56158,
56159,
56281,
157920,
157921,
157936,
214450,
214456,
225202,
310414,
318452,
446272,
1266549,
1266553,
},
["Resfriar"] = {
52441,
52443,
74960,
},
["Mestre do Canhão Escarlate"] = {
52447,
},
["Evocar Infectante Rastejador Periódico"] = {
52448,
},
["Evocar Infectante Rastejador"] = {
52449,
52450,
},
["Evocar Carniçais"] = {
52451,
52478,
70612,
102603,
102604,
102607,
306097,
},
["Abrindo caminho em Jin'alai: Evocar Jan'alai"] = {
52452,
},
["Abrindo caminho em Jin'alai: Evocar Halazzi"] = {
52453,
},
["Abrindo caminho em Jin'alai: Evocar Nalorakk"] = {
52454,
},
["Supressão de Regeneração de Vida de Veículo JxJ"] = {
52455,
},
["Soldados de Drak'aguul"] = {
52457,
},
["Ordens de Drak'aguul"] = {
52458,
},
["Fim do Turno"] = {
52459,
},
["Enfurecimento Inexorável"] = {
52461,
53172,
54356,
},
["Esconder no Vagonete de Mina"] = {
52462,
52463,
},
["Evocar Minerador da Cruzada"] = {
52464,
},
["Maldição Drakkari"] = {
52466,
},
["Dádiva do Ceifador"] = {
52479,
52481,
52482,
},
["Explodir Carniçal"] = {
52480,
58825,
},
["Har'koa em Zim'torga: Invisibilidade e Escala Mod"] = {
52483,
},
["Zim'torga: Ver Har'koa na Invisibilidade de Zim'torga"] = {
52484,
},
["Altar de Har'koa: Ver Har'koa na Invisibilidade do Altar de Har'koa"] = {
52485,
},
["Aqui se faz, aqui se paga: Missão Concluída Forçar Lançamento"] = {
52486,
},
["Encantar Abominação Inchada"] = {
52488,
},
["Aqui se faz, aqui se paga: Reaparecer Bunnies Corrente"] = {
52489,
},
["Transformação de Carniçal de Minerador Escarlate"] = {
52490,
},
["Esclarecimento Elemental"] = {
52495,
},
["Soltar Gases"] = {
52497,
59564,
},
["Contador de Carniçal Escarlate"] = {
52500,
},
["Aura de Luniscante Potencializada"] = {
52503,
},
["Transformação de Fantasma de Minerador Escarlate"] = {
52505,
},
["Presença do Patafúria"] = {
52507,
},
["Rasgo na Costura"] = {
52508,
52510,
52811,
59576,
59579,
59580,
},
["Dádiva de Tharon'ja"] = {
52509,
},
["Missão de Rastreio da Facção Oráculo"] = {
52511,
},
["Invólucro de Teia – Matar Teias"] = {
52512,
},
["Gothik Ghoul Ping"] = {
52513,
52514,
},
["Missão de Rastreio da Facção Guaxinante"] = {
52515,
},
["Rasgo na Costura: Osso"] = {
52516,
},
["Crédito de Carniçal Escarlate"] = {
52517,
},
["Missão de Evocar Artruis Cumprida"] = {
52518,
},
["Explosão Carniçal"] = {
52519,
52672,
53278,
53632,
58137,
},
["Explodir Abominação: Carne"] = {
52520,
},
["Fulmina-carniçal"] = {
52521,
},
["Hemotoxina"] = {
52522,
52871,
58781,
58782,
354124,
1291471,
},
["Explodir Abominação: Carne Sangrenta"] = {
52523,
},
["Teias Ofuscantes"] = {
52524,
59365,
85826,
},
["Bílis Desprezível"] = {
52527,
58810,
245119,
},
["Dividir Teleporte (Horda) (Barco 2)"] = {
52528,
},
["Evocar Enguia Lodesliza"] = {
52533,
},
["Ativar Fixar"] = {
52536,
74926,
},
["Forçaritem Goregek"] = {
52542,
},
["Forçaritem Dajik"] = {
52544,
},
["Forçaritem Zepik"] = {
52545,
},
["Iniciar Verificação de Morte"] = {
52546,
},
["Forçaritem Lafu"] = {
52547,
},
["Forçaritem Jaloot"] = {
52548,
},
["Forçaritem Mútli"] = {
52549,
},
["Sono dos Guaxinantes"] = {
52550,
},
["Árvore da Vida Energizada"] = {
52553,
},
["Dispel Scarlet Ghoul Credit Counter"] = {
52555,
},
["Evocar Drostan"] = {
52556,
},
["Force Master to Cast Summon"] = {
52559,
},
["Evocar Sangue do Deus Antigo"] = {
52560,
},
["Capturador de Zumbis de Arthas"] = {
52562,
},
["Corrupção do Deus Antigo"] = {
52564,
82361,
82363,
},
["Explosão Tróllica"] = {
52565,
105310,
},
["Coxotes de Cobalto"] = {
52567,
},
["Cinto de Cobalto"] = {
52568,
},
["Botas de Cobalto"] = {
52569,
},
["Peito d'Armas de Cobalto"] = {
52570,
},
["Elmo de Cobalto"] = {
52571,
},
["Omoplatas de Cobalto"] = {
52572,
},
["Drostan ao Aparecer"] = {
52573,
},
["Lenha para a fogueira: Explosão Tróllica"] = {
52575,
},
["Pulso Eletromagnético"] = {
52576,
54735,
54750,
467559,
1213380,
},
["Explodir Troll: Carne"] = {
52578,
},
["Explodir Troll: Carne Sangrenta"] = {
52580,
},
["Visual da carne"] = {
52582,
},
["Influência do Deus Antigo"] = {
52583,
52584,
},
["Cue Drostan Response Set 1"] = {
52585,
},
["Designar Crédito pela Morte ao Mestre"] = {
52587,
64095,
},
["Fuga no Grifo Descarnado"] = {
52588,
},
["Fuga do Grifo Descarnado"] = {
52589,
},
["Forcecast See Chicken Invis"] = {
52591,
},
["Maldição da Fadiga"] = {
52592,
59368,
76094,
},
["Fingir de Morto de Abominação Inchada"] = {
52593,
},
["Forcecast See Treasure Invis"] = {
52594,
},
["Medalhão de Mam'toth"] = {
52596,
},
["Capítulo II"] = {
52597,
},
["Fortaleza de Ébano: Capítulo II, Caixa-de-céu"] = {
52598,
},
["Fora dos Limites"] = {
52599,
94754,
109432,
118397,
118399,
128795,
128796,
142149,
152374,
152375,
156738,
156739,
166613,
166614,
218436,
225470,
228160,
232719,
266308,
266312,
266314,
267186,
267187,
273157,
274142,
274144,
276744,
281599,
281610,
287713,
287714,
287901,
296303,
297458,
327419,
327420,
330262,
332967,
335858,
339747,
372535,
377810,
377868,
382607,
382609,
382612,
382613,
431390,
442297,
460058,
1226971,
1226974,
1235107,
1235109,
1240191,
1240196,
1248155,
1254406,
1254407,
1277739,
1278913,
},
["Mamute Enraivecido"] = {
52600,
},
["Aguilhão de Escorpídeo"] = {
52604,
},
["Mamute Enraivecido: Aura Esmagadora para Em Morte Crédito pela Morte"] = {
52607,
},
["Arremessar Lanterna"] = {
52608,
81764,
341689,
},
["Rugido Selvagem"] = {
52610,
62071,
},
["Guerreiro da Carranca Encantado: Guerreiro da Carranca Encantado Visual 01"] = {
52614,
},
["Gelito"] = {
52615,
154662,
170225,
170293,
},
["Evocar Chefe Drakkari"] = {
52616,
},
["Guerreiro da Carranca Encantado: Guerreiro da Carranca Encantado Visual 02"] = {
52617,
},
["Guerreiro da Carranca Encantado: Guerreiro da Carranca Encantado Visual 03"] = {
52618,
},
["Guerreiro da Carranca Encantado: Guerreiro da Carranca Encantado Visual de Brilho"] = {
52619,
},
["Crédito pela Morte de Chefe Drakkari"] = {
52620,
},
["Runa de Mofo"] = {
52622,
},
["Poder Rúnico"] = {
52623,
138214,
189096,
195191,
},
["Pós-combustão"] = {
52624,
59183,
279655,
},
["Espada no Peito"] = {
52625,
},
["Flechada na Cara"] = {
52627,
},
["Runas de Batalha"] = {
52630,
},
["Golpe Caótico"] = {
52633,
60590,
102598,
186292,
190224,
236992,
260269,
260270,
260272,
260273,
430157,
472271,
1226803,
1231882,
1240853,
1240854,
1269926,
},
["Escudo Caótico"] = {
52634,
58813,
102599,
115236,
115240,
132711,
146789,
146790,
157425,
177268,
181545,
202455,
286310,
302322,
314035,
316785,
443254,
457969,
1213562,
1215567,
1220595,
1252511,
1253593,
1253828,
1265994,
1293007,
},
["Deslocamento Temporal"] = {
52636,
61084,
80354,
99952,
99959,
102602,
167541,
167582,
178802,
178803,
207300,
220070,
220071,
225138,
225766,
225767,
225768,
225769,
225770,
225771,
225772,
288293,
294491,
296644,
299137,
299138,
299139,
299894,
382879,
383031,
418204,
419596,
435472,
435476,
},
["Ver Invisibilidade de Áquerus"] = {
52637,
},
["Gatilho de Camponês Covarde"] = {
52638,
},
["Força da Forja"] = {
52640,
314937,
374586,
374594,
374634,
374635,
374714,
374723,
},
["Capa de Molas"] = {
52641,
},
["Embotar Armas"] = {
52642,
52643,
59143,
59144,
},
["Baús mandingados: Mestre Bagata"] = {
52644,
},
["Aura de Área do Pontal Frio"] = {
52646,
},
["Bagata da Agonia"] = {
52647,
},
["Bagata de Línguas"] = {
52652,
},
["Removedor de Bagata da Carranca"] = {
52655,
},
["Cosmético – Atordoamento Permanente (Congelar Anim)"] = {
52656,
},
["Vórtice Temporal"] = {
52657,
58816,
102600,
245089,
424144,
},
["Sobrecarga Estática"] = {
52658,
52659,
53337,
76650,
92067,
92068,
135596,
136036,
191602,
},
["Onda Arcana"] = {
52660,
58817,
102601,
245090,
1239716,
},
["Visual da Centelha de Ionar"] = {
52662,
},
["Relâmpago Aleatório Visual"] = {
52663,
56327,
56914,
64785,
},
["Efeito de Raio Aleatório Visual"] = {
52664,
56328,
56915,
64784,
},
["Expulsão Infecciosa"] = {
52666,
58824,
},
["Gatilho de Visual de Centelha de Ionar"] = {
52667,
59833,
},
["Espada de Yara"] = {
52668,
},
["Cerimônia de Dervixe da Carranca"] = {
52669,
},
["Dervixe da Carranca Encantado: Visual de Brilho de Dervixe da Carranca Encantado"] = {
52670,
},
["Queimadura em Arco"] = {
52671,
59834,
},
["Tiki de Drek'maz"] = {
52673,
},
["Encantamento Mágico de Tiri"] = {
52674,
},
["Script 03 de Teleporte de Drakuramas"] = {
52676,
},
["Teleporte de Drakuramas 03"] = {
52677,
},
["Aura de Cetro de Teleporte"] = {
52678,
},
["Radiação Vermelha"] = {
52679,
54189,
76013,
},
["Raio Praga de Voltarus RH"] = {
52681,
},
["Desafio da Honra: Evocar Bandeira de Desafio Objeto"] = {
52682,
},
["Carniçal Escarlate"] = {
52683,
},
["Grifo do Flagelo"] = {
52685,
},
["Raio Praga de Voltarus LH"] = {
52686,
},
["Bombardeie as balistas: Repulsão"] = {
52687,
},
["Raio Praga de Voltarus 02"] = {
52688,
},
["Pulo do Carniçal"] = {
52689,
52690,
},
["Cavaleiro Morto"] = {
52692,
278259,
},
["Boneca Vodu"] = {
52695,
122151,
285402,
289948,
},
["Correntes Constringentes"] = {
52696,
58823,
79589,
139647,
},
["Beberagem Especial do Noth"] = {
52697,
},
["Runa de Tordon"] = {
52698,
},
["Fundir Runa"] = {
52699,
},
["Eletricamente Carregado"] = {
52700,
52701,
52710,
64889,
64975,
140268,
198733,
198734,
202886,
202887,
1287980,
},
["Totem-sentinela Carregado"] = {
52703,
},
["Choque da Sentinela"] = {
52705,
},
["Criar Caldeirão de Peste"] = {
52706,
},
["Ver Invisibilidade de Noth"] = {
52707,
},
["Roubar Carne"] = {
52708,
52709,
52711,
52712,
},
["Trama Rúnica"] = {
52713,
},
["Runa Revitalizante"] = {
52714,
},
["Aterrorizado"] = {
52716,
133494,
134544,
134863,
135079,
187463,
240278,
274190,
290022,
432663,
466943,
466945,
},
["Cue Drostan Response Set 2"] = {
52725,
},
["Cue Drostan Response Set 3"] = {
52726,
},
["Cue Drostan Response Set 4"] = {
52727,
},
["Cue Drostan Response Set 5"] = {
52728,
},
["Cue Drostan Response Set 6"] = {
52729,
},
["Cue Drostan Response Set 7"] = {
52730,
},
["Cue Drostan Response Set 8"] = {
52731,
},
["Gatilho de Cidadão Covarde"] = {
52732,
},
["Braçadeiras das Almas Acorrentadas"] = {
52733,
},
["Equilíbrio de Dajik"] = {
52734,
52735,
},
["Velino Encantável"] = {
52739,
},
["Jogar Arma"] = {
52740,
59259,
158659,
158660,
158662,
},
["Tintura da Reparadora Sombria"] = {
52741,
},
["Pancada na Cabeça"] = {
52743,
},
["Evocar Centelha"] = {
52746,
},
["Apetite Voraz"] = {
52748,
52749,
326054,
},
["Disparo Impactante"] = {
52754,
59148,
260372,
273647,
289386,
289391,
346832,
465939,
},
["Impacto Multidisparo"] = {
52755,
59147,
},
["Evocar Cadeira de Pescador de Drostan"] = {
52757,
},
["Flecha Perfurante"] = {
52758,
113479,
113559,
113564,
},
["Rede Farpada"] = {
52761,
146774,
259220,
294456,
303396,
414463,
414464,
414465,
415037,
1250189,
1250191,
},
["Arc Weld"] = {
52762,
52763,
},
["Flecha Serrilhada"] = {
52764,
},
["Prefeito Quimby"] = {
52768,
},
["Dispersar"] = {
52770,
83078,
83087,
88097,
88098,
88100,
88101,
123610,
129042,
129043,
221172,
221173,
221189,
221191,
233261,
237127,
237129,
237131,
270322,
286894,
289170,
326890,
},
["Golpe Infesto"] = {
52771,
58830,
69651,
75571,
140049,
239811,
},
["Maldição do Esforço"] = {
52772,
},
["Renovar Aço"] = {
52774,
59160,
},
["Evocar Escolta"] = {
52775,
243696,
1289982,
},
["Desaparecimento do Chispa"] = {
52776,
},
["Golpe Persuasivo"] = {
52781,
},
["Teleporte para Fortaleza de Ébano"] = {
52782,
},
["Teleporte para Terras Pestilentas Orientais"] = {
52784,
},
["Crédito de Missão de Interrogatório"] = {
52794,
},
["Evocar Vagem"] = {
52796,
},
["Interrogatório"] = {
52805,
52806,
224026,
231637,
295773,
295775,
295776,
295816,
295826,
295827,
345598,
345989,
346028,
347949,
348350,
353414,
},
["Fúria Derretida"] = {
52812,
60430,
77777,
96917,
103905,
141532,
141534,
388721,
388724,
457803,
458910,
},
["Ventos Árticos"] = {
52814,
162319,
162320,
},
["Chave do Senhor da Guerra Zol'maz"] = {
52815,
},
["Desordem: Âncora de Corrente de Akali EM Perturbação"] = {
52816,
},
["Glifo"] = {
52817,
},
["Derrame de Praga"] = {
52822,
},
["Germinar Flor de Dalaran"] = {
52828,
},
["Germinar Flor de Dalaran – Evocar Flores"] = {
52832,
},
["Desordem: Correntes de Akali - Pata Dianteira Esquerda"] = {
52833,
},
["Desordem: Correntes de Akali - Pata Dianteira Direita"] = {
52834,
},
["Desordem: Correntes de Akali - Pata Traseira Direita"] = {
52837,
},
["Desordem: Correntes de Akali - Pata Traseira Esquerda"] = {
52838,
},
["Aura de Evocar Escolta"] = {
52839,
},
["Desordem: Contra-ataque Aura de Akali"] = {
52841,
},
["Tinta Brilho da Lua"] = {
52843,
},
["Desordem: Canal de Atordoamento Invisível Pata Traseira"] = {
52844,
},
["Transformação de Montaria da CervaFest (Troca de Facção)"] = {
52845,
},
["Teleporte para Coren"] = {
52850,
},
["Escolta Dummy 00"] = {
52851,
},
["Victory"] = {
52852,
},
["Arco e Flecha dos Guaxinantes"] = {
52853,
52854,
},
["Cosmético – Fogo de Pólio Baixo (com Som)"] = {
52855,
71597,
},
["Submissão"] = {
52859,
},
["Desordem: Efeito de Drenar Poder"] = {
52860,
},
["Devorar Vento"] = {
52862,
},
["Teleporte de Traição Dakuru"] = {
52863,
},
["Devorar Água"] = {
52864,
},
["Pulso de Combate"] = {
52865,
},
["Cortavento"] = {
52870,
317258,
},
["Forçaitem Retalhador do Xink"] = {
52872,
},
["Ferida Aberta"] = {
52873,
96569,
96570,
97355,
97357,
1266488,
},
["Inversão do Oráculo"] = {
52876,
52877,
},
["Contra-ataque"] = {
52881,
52883,
106522,
213386,
213389,
249279,
249821,
253683,
255342,
401296,
},
["Armadilha de Estacas"] = {
52886,
52887,
189222,
189223,
324305,
324343,
331321,
331341,
331349,
331353,
400340,
},
["Tiro Envenenado"] = {
52889,
},
["Golpe Penetrante"] = {
52890,
91426,
},
["Canto de Vento e Água"] = {
52892,
},
["Atenuação de Feitiço"] = {
52896,
52898,
59176,
59177,
},
["Transformação de Koltirus"] = {
52899,
},
["Seta Trovejante"] = {
52905,
52906,
52907,
59167,
151153,
151154,
151160,
198595,
390449,
415901,
416557,
416729,
417210,
444407,
444418,
444420,
452335,
452445,
},
["Escavar Inseto Irritado"] = {
52917,
},
["Barreira Antimagia"] = {
52918,
205725,
205727,
},
["Nuvem Venenosa"] = {
52919,
141750,
142561,
156491,
156508,
156510,
361343,
361368,
438825,
438826,
438827,
438832,
},
["Esmagar Insetos Venenosos"] = {
52920,
},
["Arco Voltaico"] = {
52921,
52924,
105404,
107220,
107222,
107264,
107265,
111205,
111259,
115025,
115026,
115032,
115033,
185973,
195109,
218532,
227269,
227270,
229430,
251524,
251525,
261792,
263607,
459358,
1297778,
1297790,
1305810,
},
["A Penitência do Inquisitor"] = {
52922,
52923,
},
["Punição de Valroth"] = {
52926,
},
["Escavar Cobertura de Inseto Irritado"] = {
52928,
},
["Evocar Restos Mortais de Valroth"] = {
52929,
},
["Desordem: Missão Cumprida Forçar Lançamento"] = {
52932,
},
["Desordem: Evocar Mestre de Deuses de Zul'aman"] = {
52933,
},
["Desordem: Evocar Akil'zon"] = {
52934,
},
["Desordem: Evocar Halazzi"] = {
52935,
},
["Desordem: Evocar Jan'alai"] = {
52936,
},
["Desordem: Evocar Nalorakk"] = {
52937,
},
["Visgo Pungente"] = {
52938,
},
["Vômito de Visgo Pungente"] = {
52939,
},
["Hora de Nanar!"] = {
52940,
},
["Canto da Purificação"] = {
52941,
},
["Onda de Choque Pulsante"] = {
52942,
52961,
59836,
59837,
},
["Redemoinho de Raios"] = {
52943,
54429,
61915,
61916,
63482,
63483,
126522,
138190,
138191,
138198,
309666,
},
["Ver Invisibilidade da Capela"] = {
52950,
},
["Invisibilidade da Capela"] = {
52951,
},
["Cosmético – Estado Negro de Escudo de Força de Fogo"] = {
52952,
},
["Convocação do Profeta de Akali"] = {
52956,
},
["Nova Elétrica"] = {
52960,
56495,
56502,
57322,
59835,
64216,
65279,
77601,
84544,
136489,
136490,
140574,
140628,
160860,
160863,
220106,
235766,
235874,
270957,
278458,
358131,
},
["Recolher Água Tocada pelo Sol"] = {
52963,
},
["Frenesi de Centelhas"] = {
52964,
52965,
52966,
56322,
56323,
56324,
},
["Criar Cordissangue Tocado pelo Sol"] = {
52967,
},
["Raiva Cordissangue"] = {
52968,
},
["Rugido Cruel"] = {
52974,
259913,
},
["Absorção Frígida"] = {
52979,
52980,
},
["Ensanguentar Espada do Rejek"] = {
52981,
52992,
},
["Imunidade de Akali"] = {
52982,
},
["Atordoamento de Akali"] = {
52989,
},
["Duelo"] = {
52990,
62863,
88370,
236273,
236276,
237261,
290504,
290505,
},
["Bandeira de Duelo"] = {
52991,
88371,
192125,
275889,
303758,
1269623,
1277757,
},
["Ritual de Aniquilação de Akali"] = {
52993,
},
["Vitória em Duelo"] = {
52994,
88372,
},
["Duelo!"] = {
52996,
88369,
447171,
},
["Compulsão de Har'koa"] = {
53004,
},
["Glifo de Espinhos"] = {
53008,
},
["Convocação em Zol'heb: Remove Atordoamento de Akali"] = {
53010,
},
["Glifo de Resistência Selvagem"] = {
53013,
},
["Evocar Campeão Anub'ar"] = {
53014,
53064,
53090,
53826,
},
["Evocar Necromante Anub'ar"] = {
53015,
53066,
53092,
53827,
},
["Evocar Carnífice Anub'ar"] = {
53016,
53065,
53091,
53828,
},
["Domínio da Terra"] = {
53019,
56425,
},
["Trompa da Fecundidade"] = {
53020,
},
["Desafio de Har'koa"] = {
53029,
},
["Paraquedas do Cruzado"] = {
53031,
},
["Rajada de Garras"] = {
53032,
53033,
76490,
76491,
80365,
80367,
92796,
97776,
97777,
147557,
147558,
147559,
147560,
219858,
219859,
255211,
317846,
317847,
454367,
454370,
1320835,
1320837,
},
["Definir Vida Aleatória"] = {
53034,
147532,
},
["Evocar Campeão Anub'ar Periódico"] = {
53035,
},
["Evocar Necromante Anub'ar Periódico"] = {
53036,
},
["Evocar Carnífice Anub'ar Periódico"] = {
53037,
},
["Didjeridu da Contemplação"] = {
53038,
},
["Acionar Paraquedas"] = {
53039,
75741,
},
["Mixologia"] = {
53042,
},
["Urro Tempestuoso"] = {
53047,
},
["Rajada Carregada"] = {
53049,
53051,
54025,
61581,
61583,
61584,
377765,
},
["Kentaum"] = {
53056,
53285,
},
["Essência Cristalina"] = {
53058,
},
["Lança com Ponta Envenenada"] = {
53059,
54630,
59178,
413814,
1283001,
},
["Cobertura"] = {
53061,
188058,
263275,
263276,
263278,
266213,
267048,
267144,
272144,
272564,
},
["Colocar Árvore"] = {
53063,
},
["Criar Poder Verdadeiro da Tempestade"] = {
53067,
},
["Concentração Rúnica"] = {
53069,
59153,
61579,
61596,
139497,
},
["Ordem do Worgen"] = {
53070,
},
["Sangue de Worgen"] = {
53073,
53087,
53088,
53089,
},
["Bomba de Estilhaço"] = {
53074,
53075,
132712,
132715,
285275,
285276,
285285,
},
["Armadilha Volátil"] = {
53076,
53079,
334558,
334559,
334561,
334563,
},
["Armadilha Enredante"] = {
53077,
53078,
346320,
346323,
346325,
383974,
383979,
383986,
384148,
385356,
385359,
391226,
396124,
},
["Disfarce de Cruzado Escarlate"] = {
53081,
53083,
},
["Tyraelzinho"] = {
53082,
},
["Repulsão de Armadilha Volátil"] = {
53084,
},
["Criar Punho de Tyrael"] = {
53085,
},
["Disparo Veraprata"] = {
53093,
53193,
},
["Mordida de Worgen Infectado"] = {
53094,
53174,
},
["Chamado do Worgen"] = {
53095,
},
["Julgamento de Quetz'lun"] = {
53096,
},
["Portal: Áquerus"] = {
53097,
},
["Efeito de Portal: Portal: Áquerus"] = {
53098,
53099,
},
["Escolta Dummy 01"] = {
53100,
},
["Encantar Troll Mangrassang"] = {
53103,
},
["Holofote Flagelo"] = {
53104,
},
["Acherus Portal Dummy"] = {
53105,
},
["Gatilho de Reação de Campeão"] = {
53106,
},
["Capítulo III"] = {
53107,
},
["Crepúsculo Fictício"] = {
53108,
},
["Iniciar Crepúsculo Fictício"] = {
53109,
},
["Voo do Conquistador Ninhálgida"] = {
53112,
},
["Seta da Morte Congelada"] = {
53114,
53115,
55414,
},
["Agarramento Voador"] = {
53116,
},
["Ataque de Balista"] = {
53117,
53118,
434294,
434296,
434364,
434365,
434366,
445458,
},
["Dardo Flamejante Cosmético"] = {
53119,
},
["Teleporte: Dalaran — Nortúndria"] = {
53140,
},
["Efeito de Portal: Dalaran"] = {
53141,
},
["Portal: Dalaran - Nortúndria"] = {
53142,
121847,
},
["Cosmético – Escudo de Força Arcana (Verde) (x2.00)"] = {
53143,
},
["Lançar Explosivos da Empreendimentos S.A."] = {
53145,
},
["Ter Baba de Carniçal"] = {
53146,
},
["Ter Tripas de Abominação"] = {
53147,
},
["Ter Cristal da Praga"] = {
53149,
},
["Buscar Tripas de Abominação"] = {
53150,
},
["Buscar Baba de Carniçal"] = {
53153,
},
["Buscar Cristal da Praga"] = {
53158,
},
["Visual da Arma Rúnica Dançante"] = {
53160,
},
["Evocar Cabeça do Vigilante de Tempestade"] = {
53162,
},
["Desaparecimento do Escudeiro"] = {
53163,
},
["Capacete de Vigilante de Tempestade"] = {
53166,
},
["Montar no Rejek"] = {
53170,
},
["Evocar Cabeça de Vigilante de Tempestade"] = {
53171,
},
["Chamado de Ninhálgida"] = {
53173,
},
["Portas Frontais de Teia"] = {
53177,
},
["Porta Lateral de Teia"] = {
53185,
},
["Agro a Sasha"] = {
53206,
},
["Tiro Quimérico"] = {
53209,
53353,
80012,
171454,
171457,
204304,
342049,
344120,
344121,
},
["Apocalipse"] = {
53210,
53745,
99232,
183329,
183330,
202618,
202690,
214839,
220143,
256479,
275699,
316961,
343755,
343758,
1252004,
},
["Pós-apocalipse"] = {
53211,
53212,
},
["Cor do Vértice: Rosa"] = {
53213,
},
["Assassinar"] = {
53214,
60045,
60046,
60047,
64063,
179792,
179796,
325395,
333406,
341586,
341587,
341859,
341861,
411073,
411083,
415616,
415617,
415637,
442573,
1222005,
1222007,
1248339,
1249943,
1302558,
},
["Garra Gélida"] = {
53218,
53219,
},
["Tempestade Violenta"] = {
53229,
53250,
166976,
221800,
221802,
1299561,
1299626,
1299628,
1299646,
1303627,
},
["Disparos Perfurantes"] = {
53234,
},
["Energia Instável"] = {
53235,
62217,
62451,
62454,
62865,
62922,
116994,
116997,
227529,
227532,
242894,
247644,
247645,
247646,
295579,
295587,
295613,
350455,
365229,
365255,
420275,
423572,
435813,
438583,
438751,
464980,
1243905,
1262535,
1262536,
},
["Pulverizador da Peste: Explosão Enorme"] = {
53236,
},
["Mira Cuidadosa"] = {
53238,
63468,
260228,
393952,
},
["Eliminar Dádiva de Tharon'ja"] = {
53242,
},
["Gerador de Energia Instável"] = {
53247,
},
["Verificar Reinicialização"] = {
53255,
},
["Granada de Saronita"] = {
53261,
54466,
},
["Feras Exóticas"] = {
53270,
},
["Chamado do Mestre"] = {
53271,
54216,
62305,
272682,
357148,
384633,
384638,
387788,
387802,
387803,
1224810,
1241871,
},
["Explosivo de Isca"] = {
53273,
},
["Cristal da Garra Gélida"] = {
53279,
},
["Gatilho Volátil de Impacto"] = {
53281,
},
["Cristal da Tempestade Violenta"] = {
53286,
},
["Cristal de Energia Instável"] = {
53287,
},
["Voo – Onequah até o Campo da Luz"] = {
53288,
53289,
},
["Picadas Nocivas"] = {
53295,
53296,
},
["Voo – Cerro Oeste até o Campo da Luz"] = {
53310,
53311,
},
["Aparência do Crânio do Ajudante"] = {
53315,
},
["Crânio Fantasmagórico"] = {
53316,
},
["Teias Esmagadoras"] = {
53322,
59347,
},
["Auto-ovelha"] = {
53325,
},
["Jogar Isca de Lobo"] = {
53326,
},
["Crédito de Pousar Máquina Voadora"] = {
53328,
56794,
},
["Punir Morto-vivo"] = {
53329,
},
["Ossos Animados"] = {
53334,
53336,
78122,
78123,
90768,
90769,
466100,
},
["Voo sobre o Porto de Ventobravo – Pacífico"] = {
53335,
},
["Preparação do Disparo"] = {
53340,
},
["Runa da Gelâmina"] = {
53343,
332944,
},
["Runa do Cruzado Caído"] = {
53344,
},
["Ataque com Flechas"] = {
53345,
53348,
53349,
},
["Indicador de Morte Feralma"] = {
53346,
},
["Frenzyheart Kill Credit"] = {
53347,
},
["Névoa Extintora"] = {
53350,
},
["Tiro Mortal"] = {
53351,
79525,
79526,
173642,
184647,
221113,
221114,
317004,
319274,
320976,
435162,
435163,
1232550,
},
["Força dos Feralma"] = {
53355,
53357,
},
["Etymidian Exit Dummy"] = {
53364,
},
["Força Profana"] = {
53365,
278698,
},
["Poder dos Grandiosos"] = {
53371,
53372,
},
["Cerveja Forte do Cervaforte"] = {
53373,
},
["Ira Santificada"] = {
53376,
171648,
317866,
326731,
},
["Tempestade Divina"] = {
53385,
58127,
66006,
79970,
107107,
111338,
135404,
150674,
162641,
163888,
165744,
167993,
173087,
174333,
183897,
184043,
184857,
210369,
213843,
221720,
224239,
228256,
242701,
267345,
283588,
315943,
357849,
423593,
444705,
1235205,
1246765,
1250819,
1270856,
1272310,
1272311,
1272317,
1272332,
1272333,
1272334,
},
["GPDS (Geo-Posicionamento Dracônico via Satélite)"] = {
53389,
},
["Misturar Força Secreta dos Feralma"] = {
53392,
},
["Forçaritem Cerveja Forte do Cervaforte"] = {
53396,
},
["Nuvem Ácida"] = {
53400,
59419,
86071,
244742,
321225,
321227,
462283,
},
["Voo – Zim'torga até o Campo da Luz"] = {
53402,
53404,
},
["Capítulo IV (Epílogo)"] = {
53405,
},
["Garra de Teia"] = {
53406,
56640,
57731,
59106,
59420,
59421,
202462,
263996,
374713,
374716,
374733,
384991,
416746,
436353,
},
["Novo Ancorar Aqui"] = {
53415,
},
["Energizar Cristal Polido"] = {
53416,
},
["Teleportar para Salões Rochosos"] = {
53422,
53423,
},
["Arremessar Pelagem de Urso"] = {
53425,
},
["Forjar Runas"] = {
53428,
53431,
53441,
},
["Armadilha de Urso"] = {
53432,
61385,
191031,
191033,
199333,
199337,
199340,
199341,
199343,
203493,
203494,
216143,
220075,
282843,
282845,
},
["Teleportar para CdT Stratholme Fase 4"] = {
53435,
53436,
},
["Quebradorso"] = {
53437,
199541,
},
["Incitar Horror"] = {
53438,
},
["Estripador de Arcanita"] = {
53440,
57361,
},
["WotLK Prologue Frozen Shade Visual"] = {
53444,
},
["WotLK Prologue Frozen Shade, Summon"] = {
53447,
},
["WotLK Prologue Frozen Shade, Face Player"] = {
53449,
},
["WotLK Prologue Frozen Shade Summon Aura"] = {
53459,
},
["WotLK Prologue Frozen Shade Speech"] = {
53460,
},
["Tinta da Meia-noite"] = {
53462,
},
["Devolver Carne"] = {
53463,
},
["Dividir Teleporte (Aliança) (Barco 1)"] = {
53464,
},
["Dividir Teleporte (Aliança) (Barco 2)"] = {
53465,
},
["Mexer Caldeirão"] = {
53466,
54510,
},
["Enxame Sorvedouro"] = {
53467,
53468,
59430,
59431,
66118,
66125,
66240,
276669,
276671,
450632,
450634,
450636,
450637,
},
["Marcar Facção Oráculo como Amistosa"] = {
53475,
},
["Rugido de Sacrifício"] = {
53480,
67481,
278454,
},
["Sangue do Rinoceronte"] = {
53482,
280069,
},
["Marcar Facção Guaxinante como Honorável"] = {
53487,
},
["Cabeça-dura"] = {
53490,
63896,
},
["Forcecast Set Wolvar Honored"] = {
53492,
},
["Dardos Flamejantes"] = {
53496,
},
["Encurralado"] = {
53497,
161128,
383717,
403256,
},
["Emergir"] = {
53500,
54850,
56508,
65982,
66947,
66949,
75764,
76485,
81948,
82185,
93319,
120458,
120475,
134451,
157782,
157825,
157826,
158789,
183438,
196939,
197207,
214028,
227366,
249364,
253997,
255692,
255888,
257301,
259565,
259812,
264053,
265322,
276688,
316310,
317529,
337265,
337580,
354607,
359996,
367238,
370421,
400141,
409109,
412219,
414870,
426967,
427765,
431366,
432920,
442532,
445720,
448025,
454219,
454897,
457690,
457692,
457694,
463895,
463904,
463918,
466859,
1216960,
1219377,
1219378,
1232783,
1242600,
1284557,
1284582,
1290810,
1299756,
1300646,
1306084,
},
["Chamas Tremeluzentes"] = {
53504,
},
["A Crematória VO"] = {
53510,
},
["Frozen Shade, Clímax Aparecimento"] = {
53513,
},
["WotLK - Summon Frozen Shade, Climax"] = {
53518,
},
["Besouros da Carniça"] = {
53520,
53521,
431734,
461134,
},
["Evocar Ossos Frígidos"] = {
53525,
},
["Aparecimento do Aguilhão de Gelo"] = {
53539,
},
["Foco de Luz"] = {
53563,
53651,
53652,
88852,
177168,
177173,
177174,
214926,
295724,
295725,
465402,
1279302,
},
["Frio Voraz"] = {
53570,
61058,
79092,
105421,
},
["Infusão de Luz"] = {
53576,
54149,
128863,
234281,
235213,
235214,
240218,
241315,
242621,
250389,
253093,
253098,
253099,
356717,
458213,
1230304,
1258661,
1266837,
},
["Martelo do Íntegro"] = {
53595,
54423,
66867,
66903,
66904,
66905,
88263,
150627,
150628,
171922,
177896,
221647,
249690,
249691,
317854,
339091,
},
["Evocar Dardejador Anub'ar"] = {
53599,
},
["Escudo do Íntegro"] = {
53600,
132403,
264112,
290491,
415091,
420094,
1230795,
1251859,
1270616,
1270617,
},
["Dardo"] = {
53602,
59349,
120142,
120143,
246146,
259758,
307335,
332598,
354760,
},
["Degeneração"] = {
53605,
107558,
},
["Luz da Aurora"] = {
53606,
53644,
53645,
53658,
85222,
185984,
210376,
295710,
295712,
295736,
},
["Evocar Assassino Anub'ar"] = {
53609,
53610,
},
["Visual de Assassino Anub'ar Passivo"] = {
53611,
},
["Gatilho de Evocar Guardião Anub'ar"] = {
53613,
},
["Evocar Guardião Anub'ar"] = {
53614,
},
["Evocar Venomante Anub'ar"] = {
53615,
},
["Aura de Agro do Flagelo"] = {
53623,
53624,
},
["Aura de Agro do Herói"] = {
53627,
53628,
},
["Devastação Profana"] = {
53640,
53641,
115989,
115994,
460448,
},
["O Poder de Mograine"] = {
53642,
58361,
},
["Semente de Fogo"] = {
53649,
99026,
99587,
99588,
99589,
357434,
357583,
424504,
424505,
424507,
},
["Aparecimento de Alexandros Mograine"] = {
53667,
},
["Efeito Secundário de Presas Envenenadas"] = {
53668,
53703,
},
["Presas Envenenadas"] = {
53669,
53704,
175960,
254281,
274590,
275752,
275753,
276216,
276217,
316915,
316917,
369417,
369419,
472525,
472539,
},
["Banquete d'Alma"] = {
53677,
53685,
71203,
346157,
},
["Proteção do Herborista"] = {
53678,
},
["Carga de Mograine"] = {
53679,
53683,
},
["Repreensão"] = {
53680,
96231,
134008,
173085,
250288,
277600,
283616,
301160,
420090,
451441,
},
["Batalha de Garok"] = {
53681,
},
["Cinto da Tundra Verdejante"] = {
53686,
},
["Casquete da Tundra Verdejante"] = {
53687,
},
["Botas da Tundra Verdejante"] = {
53688,
},
["Braçadeiras da Tundra Verdejante"] = {
53689,
},
["Ombreiras da Tundra Verdejante"] = {
53690,
},
["Plague Strike"] = {
53694,
},
["Boneco de Vic"] = {
53697,
},
["Ventos Tenazes"] = {
53699,
53700,
210934,
210942,
210975,
210976,
210977,
210978,
251069,
268664,
},
["Renascimento da Crematória"] = {
53702,
},
["Carga de Tirion"] = {
53705,
53706,
},
["Script de Batida de Coração Em Patrulha"] = {
53707,
},
["Visual da Evocação Sombria"] = {
53708,
},
["Limpar SUBMissões de Patrulha DIÁRIA 00"] = {
53712,
},
["Limpar SUBMissões de Patrulha DIÁRIA 01"] = {
53713,
},
["Limpar SUBMissões de Patrulha DIÁRIA 02"] = {
53715,
},
["Limpar SUBMissões de Patrulha DIÁRIA 03"] = {
53716,
},
["Corpse Explosion"] = {
53717,
},
["Death and Decay"] = {
53721,
},
["Repulsão da Explosão de Cadáver"] = {
53730,
},
["Elixir de Ira"] = {
53746,
53841,
},
["Elixir da Versatilidade"] = {
53747,
53847,
},
["Potente de Força"] = {
53748,
74254,
},
["Elixir do Guru"] = {
53749,
53848,
},
["Elixir de Fortitude Potente"] = {
53751,
53898,
},
["Frasco Inferior de Resistência"] = {
53752,
53899,
},
["Sono do Pesadelo"] = {
53753,
},
["Frasco da Serpe Gélida"] = {
53755,
53901,
},
["Imunidade a Tontear"] = {
53757,
},
["Frasco de Sangue Pétreo"] = {
53758,
53902,
},
["Frasco da Raiva Infinita"] = {
53760,
53903,
},
["Indestrutível"] = {
53762,
},
["Versatilidade Poderosa"] = {
53764,
},
["Abrir Portal das Sombras"] = {
53765,
200603,
},
["Anti-Magic Shell"] = {
53766,
},
["Death Coil"] = {
53769,
},
["Visual Assombração do Flagelo"] = {
53770,
},
["Transmutar: Vida Eterna em Sombra"] = {
53771,
},
["Scourge Haunt Visual, Face Player and give GUID"] = {
53772,
},
["Transmutar: Vida Eterna em Fogo"] = {
53773,
},
["Transmutar: Fogo Eterno em Água"] = {
53774,
},
["Transmutar: Fogo Eterno em Vida"] = {
53775,
},
["Transmutar: Ar Eterno em Água"] = {
53776,
},
["Transmutar: Ar Eterno em Terra"] = {
53777,
},
["Transmutar: Sombra Eterna em Terra"] = {
53779,
},
["Transmutar: Sombra Eterna em Vida"] = {
53780,
},
["Transmutar: Terra Eterna em Ar"] = {
53781,
},
["Transmutar: Terra Eterna em Sombra"] = {
53782,
},
["Transmutar: Água Eterna em Ar"] = {
53783,
},
["Transmutar: Água Eterna em Fogo"] = {
53784,
},
["Forçar jogador a evocar Assombração do Flagelo"] = {
53786,
},
["Poção de Enjoo"] = {
53787,
},
["Visual de Bandeira de Draco"] = {
53797,
},
["Farnesim"] = {
53801,
},
["Óleo de Pigmeu"] = {
53805,
53806,
53808,
53812,
},
["Missão de Oráculo Ferido Pronta"] = {
53807,
},
["Empurrar Gargantilha Enfeitiçada"] = {
53810,
},
["Forcecast Summon Shaman"] = {
53815,
},
["Teach: Death Gate"] = {
53821,
58351,
},
["Mudança para Esperança da Luz"] = {
53823,
},
["Resposta de Gatilho"] = {
53829,
},
["Rubi Escarlate Vistoso"] = {
53830,
},
["Pedra-sangrenta Vistosa"] = {
53831,
},
["Pedra-sangrenta Delicada"] = {
53832,
},
["Poção Rúnica de Cura"] = {
53836,
},
["Poção Rúnica de Mana"] = {
53837,
},
["Poção de Cura Ressurgente"] = {
53838,
},
["Poção Gélida de Mana"] = {
53839,
},
["Elixir de Agilidade Potente"] = {
53840,
},
["Cristal do Sol Sutil"] = {
53843,
},
["Pedra-sangrenta Dardejante"] = {
53844,
},
["Cristal do Sol Liso"] = {
53845,
},
["Pedra-sangrenta Brilhante"] = {
53852,
},
["Calcedônia Rígida"] = {
53854,
},
["Cristal do Sol Veloz"] = {
53856,
},
["Cristal do Sol Místico"] = {
53857,
},
["Cristal Sombrio Soberano"] = {
53859,
},
["Cristal Sombrio Cambiante"] = {
53860,
},
["Cristal Sombrio Irisado"] = {
53861,
},
["Cristal Sombrio Misterioso"] = {
53865,
},
["Cristal Sombrio do Defensor"] = {
53869,
},
["Jade-escuro Serrilhado"] = {
53870,
},
["Cristal Sombrio do Guardião"] = {
53871,
},
["Citrino Grande Inscrito"] = {
53872,
},
["Cristal Sombrio Cinzelado"] = {
53873,
},
["Citrino Grande do Campeão"] = {
53874,
},
["Citrino Grande Resplandecente"] = {
53875,
},
["Citrino Grande Tenaz"] = {
53876,
},
["Citrino Grande Mortal"] = {
53877,
},
["Citrino Grande Luzidio"] = {
53879,
},
["Citrino Grande Hábil"] = {
53880,
},
["Citrino Grande Potente"] = {
53882,
},
["Cristal Sombrio Velado"] = {
53883,
},
["Citrino Grande Obstinado"] = {
53884,
},
["Citrino Grande Temerário"] = {
53885,
},
["Citrino Grande Impávido"] = {
53891,
},
["Cristal Sombrio Preciso"] = {
53892,
},
["Citrino Grande Resoluto"] = {
53893,
},
["Cristal Sombrio Eterno"] = {
53894,
},
["Poção de Pesadelos"] = {
53900,
},
["Poção Poderosa de Rejuvenescimento"] = {
53904,
},
["Poção Indestrutível"] = {
53905,
},
["Jade-escuro Ligeiro"] = {
53917,
},
["Jade-escuro Régio"] = {
53918,
},
["Jade-escuro Estável"] = {
53919,
},
["Jade-escuro Vigoroso"] = {
53920,
},
["Cristal Sombrio Purificado"] = {
53921,
},
["Jade-escuro Fumê"] = {
53922,
},
["Jade-escuro Relampejante"] = {
53923,
},
["Jade-escuro Turvo"] = {
53924,
},
["Jade-escuro Energizado"] = {
53925,
},
["Jade-escuro Radiante"] = {
53932,
},
["Jade-escuro Estilhaçado"] = {
53933,
},
["Calcedônia Maciça"] = {
53934,
},
["Poção Potente de Proteção contra o Arcano"] = {
53936,
},
["Poção Potente de Proteção contra o Gelo"] = {
53937,
},
["Poção Potente de Proteção contra a Sombra"] = {
53938,
},
["Poção Potente de Proteção contra o Fogo"] = {
53939,
},
["Calcedônia Rutilante"] = {
53941,
},
["Poção Potente de Proteção contra a Natureza"] = {
53942,
},
["Calcedônia Tempestuosa"] = {
53943,
},
["Rubi Escarlate Delicado"] = {
53945,
},
["Rubi Escarlate Brilhante"] = {
53946,
},
["Luz-do-outono Sutil"] = {
53948,
},
["Rubi Escarlate Dardejante"] = {
53949,
},
["Rubi Escarlate Exato"] = {
53951,
},
["Safira Celeste Maciça"] = {
53952,
},
["Safira Celeste Rutilante"] = {
53954,
},
["Safira Celeste Tempestuosa"] = {
53955,
},
["Luz-do-outono Lisa"] = {
53957,
},
["Safira Celeste Rígida"] = {
53958,
},
["Luz-do-outono Mística"] = {
53960,
},
["Luz-do-outono Veloz"] = {
53961,
},
["Opala-do-crepúsculo Soberana"] = {
53962,
},
["Opala-do-crepúsculo Cambiante"] = {
53963,
},
["Opala-do-crepúsculo Eterna"] = {
53965,
},
["Opala-do-crepúsculo Purificada"] = {
53966,
},
["Opala-do-crepúsculo Misteriosa"] = {
53968,
},
["Opala-do-crepúsculo do Defensor"] = {
53972,
},
["Opala-do-crepúsculo do Guardião"] = {
53974,
},
["Topázio Monarca Inscrito"] = {
53975,
},
["Opala-do-crepúsculo Cinzelada"] = {
53976,
},
["Topázio Monarca do Campeão"] = {
53977,
},
["Topázio Monarca Resplandecente"] = {
53978,
},
["Topázio Monarca Mortal"] = {
53979,
53988,
},
["Opala-do-crepúsculo Irisada"] = {
53980,
},
["Topázio Monarca Luzidio"] = {
53981,
},
["Topázio Monarca Potente"] = {
53984,
},
["Opala-do-crepúsculo Velada"] = {
53985,
},
["Topázio Monarca Obstinado"] = {
53986,
},
["Topázio Monarca Temerário"] = {
53987,
},
["Topázio Monarca Hábil"] = {
53991,
},
["Topázio Monarca Impávido"] = {
53993,
},
["Opala-do-crepúsculo Precisa"] = {
53994,
},
["Esmeralda-da-floresta Serrilhada"] = {
53996,
},
["Esmeralda-da-floresta Ligeira"] = {
53997,
},
["Esmeralda-da-floresta Régia"] = {
53998,
},
["Esmeralda-da-floresta Estável"] = {
54000,
},
["Esmeralda-da-floresta Vigorosa"] = {
54001,
},
["Esmeralda-da-floresta Fumê"] = {
54003,
},
["Esmeralda-da-floresta Turva"] = {
54005,
},
["Esmeralda-da-floresta Relampejante"] = {
54009,
},
["Esmeralda-da-floresta Energizada"] = {
54011,
},
["Esmeralda-da-floresta Radiante"] = {
54012,
},
["Esmeralda-da-floresta Estilhaçada"] = {
54014,
},
["Marcar Facção Oráculo como Honorável"] = {
54015,
},
["Forcecast Set Oracle Honored"] = {
54016,
},
["Pedra-sangrenta Exata"] = {
54017,
},
["Topázio Monarca Tenaz"] = {
54019,
},
["Transmutar: Poder Eterno"] = {
54020,
},
["Topázio Monarca Resoluto"] = {
54023,
},
["Res do Anjo da Cura da Fortaleza de Ébano"] = {
54027,
},
["Invasor!"] = {
54028,
54029,
63986,
63987,
63990,
63991,
225512,
225574,
},
["Dispensar Assombração do Flagelo"] = {
54035,
},
["Arremessar Souvenir Assombrado"] = {
54039,
},
["[PH] Dalaran Lamp Lighter"] = {
54040,
},
["Remover Souvenir Assombrado"] = {
54041,
},
["Acender Lâmpada"] = {
54047,
60535,
223388,
},
["Mordida Sombria"] = {
54049,
138750,
138956,
169883,
270599,
278732,
285239,
287974,
313929,
331412,
357124,
360861,
360874,
388743,
394463,
440266,
1217881,
1231356,
1231366,
1293101,
1296896,
},
["Missão Localizar Brumurmúria Cumprida"] = {
54056,
},
["Missão Localizar Mofâmbulo Cumprida"] = {
54057,
},
["Você é um...! (Efeitos4)"] = {
54059,
},
["Test – Get Attack Power"] = {
54060,
},
["Símbolo do Mata-monstros"] = {
54063,
},
["Forcecast Remove Retainer Items"] = {
54068,
},
["Retorno do Símbolo do Mata-monstros"] = {
54070,
},
["Adaga do Mata-monstros"] = {
54071,
},
["Bola de Repulsão Passivo"] = {
54072,
54075,
54077,
54078,
54079,
54080,
},
["Validar Táxi para o Recanto das Estrelas"] = {
54076,
},
["Água Sagrada do Mata-monstros"] = {
54086,
},
["Arremessar Cristal da Praga"] = {
54087,
},
["Abandonar Disfarce"] = {
54089,
},
["Kit do Mata-monstros"] = {
54092,
},
["Tornar-se Amigo do Dragonete Lazúli"] = {
54101,
},
["Evocar Esfera Etérea"] = {
54102,
54137,
54138,
61337,
61338,
61339,
},
["Névoa da Praga"] = {
54104,
54105,
},
["Chamar Dragonete Lazúli"] = {
54106,
},
["Chamar Teleporte do Guarda da Aliança de Dalaran"] = {
54108,
},
["Visual de Evocar Alvo"] = {
54111,
},
["Pegue a chave: Correntes de Vaelen - Mão Esquerda"] = {
54112,
},
["Coração da Fênix"] = {
54114,
55709,
},
["Explosão do Cristal da Praga"] = {
54115,
},
["Mana Baixo"] = {
54116,
227089,
227091,
},
["Armadilha de Teleporte do Guarda da Aliança de Dalaran"] = {
54126,
},
["Chamar Teleporte do Guarda da Horda de Dalaran"] = {
54128,
},
["Armadilha de Teleporte do Guarda da Horda de Dalaran"] = {
54129,
},
["Efeito Visual da Imagem de Arthas"] = {
54134,
},
["Golpe Poderoso"] = {
54135,
129636,
129859,
154632,
157005,
173582,
292903,
320734,
347091,
},
["Infusão de Sangue Empesteado"] = {
54136,
},
["Visual de Bola de Poder"] = {
54139,
54141,
},
["Transformação de Svala"] = {
54140,
54205,
},
["Arthas Transformando Svala"] = {
54142,
},
["Westfall Brigade Scout Size"] = {
54144,
},
["Você é um...! (Efeitos5)"] = {
54145,
},
["Você é um...! (Efeitos6)"] = {
54147,
},
["Socar Cara"] = {
54156,
54157,
},
["Você é um...! (Efeitos7)"] = {
54162,
},
["Evocar Jogadores"] = {
54164,
},
["Santuário do Criador"] = {
54166,
},
["Verificação de Arrastar Vagonete da Mina"] = {
54173,
},
["Estímulo"] = {
54174,
54175,
186885,
250829,
},
["Fervor de Zepik"] = {
54176,
54177,
},
["Resistência do Goregek"] = {
54178,
54179,
},
["Um fim para o sofrimento: Script de Conclusão de Missão"] = {
54182,
},
["Um fim para o sofrimento: Missão Concluída"] = {
54183,
},
["Talho com Garra"] = {
54185,
131133,
431640,
},
["Robô-foguete de Corda"] = {
54187,
},
["Lifeblood Dummy"] = {
54190,
},
["Sifão do Sangue Vital"] = {
54191,
},
["Fúria da Terra"] = {
54193,
169097,
429051,
429052,
429054,
429057,
},
["Ira da Terra"] = {
54195,
},
["Voo em Clima Frio"] = {
54197,
54198,
227026,
},
["Nightmare Vulnerability"] = {
54199,
},
["Saraivada de Salva Arcana"] = {
54202,
59483,
},
["Gatilho de Dano de Bola de Poder"] = {
54207,
59476,
},
["Arremessar Cristais de Portal"] = {
54209,
},
["Frasco de Puro Mojo"] = {
54212,
54213,
},
["Encarando Lich Rei"] = {
54215,
},
["Elixir de Força Potente"] = {
54218,
},
["Elixir de Proteção"] = {
54220,
},
["Poção de Velocidade"] = {
54221,
},
["Poção da Magia Selvagem"] = {
54222,
},
["Descoberta de Alquimia"] = {
54225,
},
["Impacto d'Água"] = {
54237,
59520,
77571,
148111,
172186,
195378,
241509,
267969,
270811,
299747,
307732,
388944,
389401,
400078,
414038,
443596,
445248,
449709,
450908,
},
["Verificar Aura de Duelo 01"] = {
54238,
},
["Patas de Gelo"] = {
54240,
60915,
},
["Basta"] = {
54245,
},
["Morte de Drakuru"] = {
54248,
},
["Queimadura de Lava"] = {
54249,
54251,
59470,
59594,
175294,
},
["Míssil de Crânio de Drakuru"] = {
54250,
},
["Aparecimento de Crânio de Drakuru"] = {
54253,
},
["Glóbulo de Água"] = {
54258,
54260,
54264,
54265,
54266,
54267,
54268,
},
["Salpico"] = {
54259,
297975,
297976,
297985,
297986,
298238,
298240,
298958,
335674,
},
["Aparecimento do Tomo Argênteo"] = {
54270,
},
["Redução da Recarga de Garra da Morte"] = {
54271,
},
["Aumentar Dano Mágico Morto-vivo 100"] = {
54288,
},
["Matador de Mortos-vivos 170"] = {
54289,
},
["Disparo de Teia"] = {
54290,
59362,
86834,
99847,
248552,
},
["WotLK Prologue Dual-plagued Brain Summon Aura"] = {
54295,
},
["Evocar Cavaleiro Argênteo (Aliança)"] = {
54296,
},
["WotLK Prologue Dual-plagued Brain, Summon"] = {
54298,
},
["WotLK Prologue Dual-plagued Brain Speech"] = {
54299,
},
["Evocar Matriarca Ursa de Guerra"] = {
54301,
56345,
},
["Aura de Controle de Desaparecimento do Cavaleiro Argênteo"] = {
54302,
},
["Forçar Postura do Jogador."] = {
54304,
},
["Folhas Fumegantes"] = {
54305,
},
["Bolha Protetora"] = {
54306,
},
["Evocar Cavaleiro Argênteo (Horda)"] = {
54307,
},
["Evocar Cavaleiro Argênteo"] = {
54308,
},
["Marca das Trevas"] = {
54309,
54310,
59352,
59353,
},
["Enxame de Escaravelhos da Cripta"] = {
54313,
54317,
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
111350,
141553,
141693,
141694,
141712,
147363,
},
["Visual do Ataque Desarmado"] = {
54325,
},
["Estandarte da Aurora Argêntea"] = {
54329,
54471,
},
["Ride TEST Skater"] = {
54335,
},
["Zuramat Ajudante"] = {
54341,
54351,
},
["Zuramat Ajudante 2"] = {
54342,
54358,
59747,
},
["Deslocado para o Caos"] = {
54343,
},
["Golpe Definhador"] = {
54345,
},
["Ataque 1h Cosmético"] = {
54350,
},
["Cano de Atirar Série \"S\""] = {
54353,
},
["Isca Explosiva"] = {
54359,
56463,
},
["Detonador Remoto"] = {
54360,
157267,
1296191,
},
["Deslocamento Caótico"] = {
54361,
59743,
108968,
118594,
134977,
155524,
157036,
157037,
201382,
207714,
207716,
208438,
278998,
287438,
289383,
290369,
291146,
302884,
309492,
309493,
316662,
},
["Reação da Força de Sybil"] = {
54376,
},
["Serra Gris – Expectador de Luta – Diz"] = {
54377,
},
["Estouro"] = {
54379,
81022,
105219,
121818,
122532,
125054,
131538,
151357,
151358,
151359,
151361,
173081,
175803,
179579,
193263,
213979,
221209,
221210,
221211,
234053,
234060,
234488,
234490,
234491,
234496,
240443,
243237,
263587,
263590,
267778,
269002,
309703,
324210,
334335,
336351,
336352,
340416,
355798,
355801,
357440,
357450,
362410,
362411,
364002,
364010,
364639,
364641,
366566,
372130,
373347,
374569,
375614,
378055,
378057,
383825,
388635,
395217,
412430,
422964,
422970,
441005,
454388,
458365,
458368,
458377,
458384,
458387,
463578,
463579,
463580,
463582,
466183,
1248453,
1250068,
1254944,
1262010,
1262064,
1262090,
1284965,
1301392,
1301395,
},
["Cópia de Atirar"] = {
54380,
},
["Míssil de Arco e Flecha"] = {
54383,
},
["Disparo Médio"] = {
54384,
},
["Vigilância de Darmuk"] = {
54386,
},
["Vínculo Ótico de Nível 1"] = {
54393,
},
["Vínculo Ótico de Nível 2"] = {
54394,
},
["Vínculo Ótico de Nível 3"] = {
54395,
},
["Vínculo Óptico"] = {
54396,
84298,
},
["Dança de Tyrael"] = {
54398,
},
["Muralha d'Água"] = {
54400,
301109,
301802,
396743,
},
["Impacto de Mina Terrestre"] = {
54402,
69725,
},
["Pedra do Flagelo"] = {
54403,
},
["Flecha de Exercício"] = {
54405,
},
["Boneco de Arco e Flecha"] = {
54407,
},
["Ergam-se dos cadáveres!: Evocar Ofensiva Escarlate Corrompida"] = {
54415,
},
["Raio de Dor"] = {
54416,
54438,
59523,
59525,
},
["Raio de Sofrimento"] = {
54417,
54442,
59524,
},
["Argent Tome Bunny Spawn"] = {
54418,
},
["Sabedoria Argêntea"] = {
54419,
},
["Levar Grifo"] = {
54420,
},
["Raio Forjado em Tempestade"] = {
54430,
},
["AA de Curtomada: Checagem de Agro"] = {
54432,
},
["Espaço Aéreo Hostil"] = {
54433,
},
["AA de Curtomada: Aura Periódica"] = {
54434,
},
["Random Circumference Point Feather Brown"] = {
54455,
},
["Random Circumference Point Feather Red"] = {
54456,
},
["Random Circumference Point Feather Blue"] = {
54457,
},
["Disfarce de Brunnhildar"] = {
54461,
},
["Raio do Artíficie"] = {
54464,
},
["Esmagamento com Salto ao Rosto"] = {
54468,
},
["Sangue de Sseratus"] = {
54482,
},
["Vigor de Sseratus"] = {
54483,
},
["Evocar Cobra Drakkari"] = {
54484,
},
["Alt do Puxão Magnético"] = {
54485,
},
["Ataque com Salto"] = {
54487,
56113,
61227,
64953,
84815,
164889,
172603,
172604,
172616,
373638,
},
["Glória Argêntea"] = {
54492,
},
["Evocar Spray Pestilento"] = {
54496,
},
["Armadura Inferior"] = {
54497,
},
["Invisibilidade de Missão 1"] = {
54500,
57744,
65050,
84346,
84762,
},
["Ver Invisibilidade de Missão 1"] = {
54502,
57745,
65051,
226041,
},
["Invisibilidade de Missão 2"] = {
54503,
65052,
},
["Ver Invisibilidade de Missão 2"] = {
54504,
65053,
},
["Escudo Pestilento"] = {
54512,
},
["Evocar Montaria Protodraco"] = {
54513,
},
["Ponta Gélida"] = {
54514,
54515,
},
["Loken Senta-se"] = {
54519,
},
["Mortalha da Escuridão"] = {
54524,
54525,
59745,
59746,
220110,
220111,
220112,
220113,
275007,
330466,
330467,
339128,
},
["Tormento"] = {
54526,
99253,
99254,
99255,
99256,
99258,
136885,
139550,
142934,
142942,
142983,
169900,
183349,
185245,
186454,
187553,
189963,
196778,
202615,
202634,
202635,
206470,
206472,
206483,
206485,
208109,
213527,
213528,
226269,
233103,
233104,
234406,
235020,
236548,
241858,
249155,
249156,
263037,
267427,
267430,
272890,
280943,
297912,
305907,
305912,
305916,
306197,
306208,
311332,
311368,
311369,
311383,
314026,
314075,
321048,
325121,
329305,
334282,
344908,
344911,
349873,
349893,
349974,
349976,
349977,
350071,
350072,
350073,
350217,
351194,
351580,
351581,
351582,
351583,
352158,
352209,
352631,
352655,
353023,
353087,
353800,
354488,
355909,
356571,
356573,
356576,
356599,
356605,
356695,
358435,
358452,
358524,
362401,
362415,
363710,
363724,
365182,
365183,
365184,
365185,
365436,
370071,
450094,
1245521,
1245522,
1245570,
1245574,
1245576,
},
["Saliva Corrosiva"] = {
54527,
84297,
174628,
1295097,
},
["Mina Terrestre Aprimorada"] = {
54536,
},
["Aviso de Proximidade de Mina Terrestre"] = {
54538,
},
["Arremessar Pedregulho de Gelo"] = {
54539,
},
["Abrindo Baú da Ofensiva Escarlate"] = {
54544,
},
["Evocar Saqueador Forjado em Tempestade"] = {
54547,
},
["Tiro de Arco Vraikalen"] = {
54548,
},
["Escudo Triangular de Cobalto"] = {
54550,
},
["Cinto de Saronita Temperada"] = {
54551,
},
["Botas de Saronita Temperada"] = {
54552,
},
["Peitoral de Saronita Temperada"] = {
54553,
},
["Coxotes de Saronita Temperada"] = {
54554,
},
["Elmo de Saronita Temperada"] = {
54555,
},
["Omoplatas de Saronita Temperada"] = {
54556,
},
["Defensor de Saronita"] = {
54557,
},
["Gatilho Periódico de Tiro de Arco Vraikalen"] = {
54558,
},
["Auto-Imolação e Derrubar (Curto)"] = {
54561,
},
["Urucubaca"] = {
54565,
},
["Táxi para Vanguarda da Morte"] = {
54567,
},
["Táxi para Sopro da Morte"] = {
54568,
},
["Verificação de Postura"] = {
54569,
54570,
54571,
},
["Ensinar Evocar Aletita"] = {
54573,
},
["Táxi para Fortaleza de Ébano"] = {
54574,
54575,
},
["Forçaritem C.M.O.R.R.E."] = {
54576,
},
["Arremessar C.M.O.R.R.E."] = {
54577,
},
["Cosmético da Espiral da Morte"] = {
54578,
},
["Coagular"] = {
54580,
446255,
},
["Gerador de Feitiço de Explosão de Mamute"] = {
54581,
},
["Plasma"] = {
54582,
54583,
},
["Explosivo Instável"] = {
54584,
},
["Crédito de Forjar Runas"] = {
54586,
},
["Gatilho de Aparecimento de Entocaiado"] = {
54587,
},
["Ventos Rodopiantes"] = {
54589,
77316,
77321,
77333,
139166,
139167,
139172,
158087,
165513,
201117,
201118,
391380,
},
["Golpe da Serpente"] = {
54593,
54594,
106823,
128409,
270872,
398253,
1293825,
1294982,
1306761,
1306763,
},
["Verificação de Forma"] = {
54595,
54596,
54597,
54598,
54599,
54600,
},
["Camponês Acorrentado (ME)"] = {
54602,
},
["Agilidade da Serpente"] = {
54603,
},
["Seta Cerebral: Teleporte para Geringontzan"] = {
54605,
},
["Presença Retardante de Quetz'lun"] = {
54606,
},
["Efeito Secundário da Marca Gélida"] = {
54608,
153614,
},
["Camponês Acorrentado (MD)"] = {
54610,
},
["Ensinar Evocar Jublinho"] = {
54611,
},
["Camponês Acorrentado (Peito)"] = {
54612,
},
["Camponês Acorrentado (Respiração)"] = {
54613,
},
["Leiloeiro a Vapor"] = {
54614,
},
["WotLK - Pick up Victim"] = {
54618,
},
["Ensinar Evocar Dardejante"] = {
54619,
},
["Cristal de Teleporte: Teleporte para Dalaran AICast Script"] = {
54620,
},
["Assento Ejetor"] = {
54621,
133037,
169031,
},
["WotLK - Get Picked Up"] = {
54622,
},
["Missão - Evocar Objeto Explosão de Mamute"] = {
54623,
54627,
54628,
},
["WotLK - Pick Me Up!"] = {
54624,
},
["Evocar Carne de Mamute"] = {
54625,
},
["Ensinar Evocar Filhote de Worg"] = {
54631,
},
["Garras de Gelo"] = {
54632,
198364,
198365,
},
["Ensinar Evocar Aranita Queimateia"] = {
54634,
},
["Mudança de Fase: Assalto de Garm"] = {
54635,
},
["Tiro Aleatório Vraikalen"] = {
54645,
},
["Queima Espiritual"] = {
54647,
54651,
1258502,
1258503,
},
["WotLK - Frost Wyrm - Find Victim"] = {
54656,
},
["Incorpóreo"] = {
54657,
158943,
167012,
206566,
398205,
408801,
410500,
410501,
410503,
410705,
410708,
410709,
1219457,
},
["WotLK - Frost Wyrm - Drop Victim"] = {
54660,
},
["Sanctuary"] = {
54661,
},
["Aniquilar Vítima"] = {
54662,
},
["Tiro de Arco Vraikalen Perdido"] = {
54664,
},
["Carga Sapadora"] = {
54666,
73457,
82867,
271437,
},
["Detonador... CARGA"] = {
54667,
},
["Destravando Prisão d'Alma"] = {
54669,
},
["Aparecimento de Transportador"] = {
54674,
},
["Ensinar Evocar Galinha Selvagem"] = {
54677,
},
["Força Bruta"] = {
54678,
179141,
1261046,
1261148,
},
["WotLK - Frost Wyrm - Get Dropped"] = {
54679,
},
["Mordida Monstruosa"] = {
54680,
125096,
127905,
269349,
},
["Em chamas"] = {
54683,
},
["Estrondo do Foguete"] = {
54685,
},
["WotLK - Frost Wyrm - Frost Blast"] = {
54686,
},
["Pés Frios"] = {
54687,
91978,
385701,
385706,
1268671,
1268673,
},
["Ensinar Evocar Lebrervo"] = {
54688,
},
["Sopro Tempestogélido"] = {
54689,
92380,
95725,
},
["Cosmético – Imolação (Corpo Inteiro) 6 s"] = {
54690,
},
["WotLK - Frost Wyrm - Frost Blast Timer"] = {
54691,
},
["Visual de Tiro de Arco Vraikalen Perdido"] = {
54692,
},
["Crédito pela Morte do Atacante de Garm"] = {
54693,
},
["Dummy Effect"] = {
54694,
139965,
},
["Item - Base de Angústia do Cavaleiro da Morte"] = {
54695,
},
["Ferida Gosmenta"] = {
54697,
388963,
},
["WotLK - Frost Wyrm - Shoot Wurm"] = {
54698,
},
["Teleporte para Coração de Áquerus"] = {
54699,
54700,
54742,
54744,
},
["WotLK - Frost Wyrm - Shoot Wurm Timer"] = {
54702,
},
["Rastrear Unidades Mecânicas"] = {
54705,
229533,
},
["Sonic Awareness (DND)"] = {
54707,
},
["UAL-LI"] = {
54710,
56472,
},
["Sucatinho"] = {
54711,
},
["Bomba de Cobalto"] = {
54712,
},
["WotLK - Frost Wyrm - Shoot Wurm, Find Loc"] = {
54713,
},
["Golpes Mortais"] = {
54715,
54716,
59454,
59455,
60341,
418058,
418059,
418060,
418061,
},
["Estado de Nevasca"] = {
54717,
},
["WotLK - Frost Wyrm - Shoot Wurm Anim"] = {
54720,
},
["Teleporte para Salão de Comando"] = {
54724,
54725,
54745,
54746,
},
["Montaria Alada da Lâmina de Ébano"] = {
54726,
54727,
54729,
},
["WotLK - Frost Wyrm - Shoot Wurm, find Shooters"] = {
54728,
},
["Gerador PEM"] = {
54736,
},
["Ativar Impacto da Nuvem de Poeira"] = {
54737,
},
["Estrela de Luz"] = {
54738,
54739,
},
["Impacto de Nuvem de Poeira (Maior)"] = {
54740,
},
["Glifo de Recrescimento"] = {
54743,
},
["Descarga Eletromagnética"] = {
54751,
},
["WotLK - Frost Wyrm - Shoot Wurm, find Shooters Timer"] = {
54752,
},
["Urso Polar Branco"] = {
54753,
},
["Glifo de Ira"] = {
54756,
},
["Piro-foguete"] = {
54757,
},
["Evocar Presagelo"] = {
54768,
150161,
},
["Serra de Ossos"] = {
54770,
54771,
163607,
163608,
233441,
233444,
234550,
248741,
},
["Electromagnetic Pulse (DND)"] = {
54773,
},
["Abandonar Veículo"] = {
54775,
92678,
159424,
169643,
182693,
218832,
264313,
266208,
267445,
270238,
270369,
305390,
319374,
1213659,
},
["Borrifo Pestilento"] = {
54780,
56538,
174593,
313176,
},
["Vraikal Gélido da Reação da Força"] = {
54784,
},
["Início de Trilha de Presagelo"] = {
54788,
},
["Cinto de Fragmentação"] = {
54793,
},
["Chamas Vodu"] = {
54795,
},
["Efeito Engatilhado de Flecha Flamejante"] = {
54798,
},
["Crédito pela Morte de Gigante Gélido (Por Veículo)"] = {
54799,
},
["Crédito pela Morte de Geloworg (Por Veículo)"] = {
54804,
},
["Gatilho de Poder Arcano"] = {
54806,
},
["Escudo Sônico"] = {
54808,
55019,
125001,
},
["Glifo de Rasgar"] = {
54818,
},
["Encharcado de Mojo"] = {
54819,
},
["Crédito pela Morte de Gigante Gélido 01"] = {
54822,
},
["Crédito pela Morte de Geloworg 01"] = {
54823,
},
["Glifo de Fogo Lunar"] = {
54829,
},
["Crédito pela Morte de Shartuul"] = {
54837,
},
["Espírito Purificado"] = {
54838,
54839,
450805,
450820,
450867,
},
["Capacitor de Trovões"] = {
54841,
1262635,
},
["Carga do Trovão"] = {
54842,
},
["Óculos de Raios-X"] = {
54844,
},
["Glifo de Fogo Estelar"] = {
54845,
},
["Salva de Mojo"] = {
54847,
54849,
59452,
59453,
},
["Emergir Evocação"] = {
54851,
},
["Evocar Constructo Pestilento"] = {
54862,
},
["Marca da Orca"] = {
54872,
},
["Criar Chave para Garganta Abrasadora"] = {
54880,
},
["Criar Chave para Arcatraz"] = {
54881,
},
["Criar Chave de Umbraforja"] = {
54882,
},
["Criar Chave-mestra"] = {
54883,
},
["Criar Chave dos Salões Despedaçados"] = {
54884,
},
["Criar a Chave do Mestre"] = {
54885,
},
["Criar Chave do Pular-o-mático 4000"] = {
54886,
},
["Efeito de Aparecimento do Elemental"] = {
54888,
83469,
},
["Detonação de Explosivo Instável"] = {
54892,
},
["Crédito pela Morte de Gigante Gélido (em si Mesmo)"] = {
54893,
},
["Aprisionamento Gélido"] = {
54894,
55045,
320788,
320790,
323730,
357298,
374623,
377501,
397385,
},
["Crédito pela Morte de Geloworg (em si Mesmo)"] = {
54896,
},
["Flying (DND)"] = {
54898,
112884,
},
["Repulsão 15"] = {
54899,
91593,
},
["Mísseis"] = {
54900,
54901,
183426,
324718,
328721,
328722,
328732,
328733,
},
["Traje Mecatrônico ZX-5103"] = {
54903,
},
["Laminosserra"] = {
54904,
76764,
164603,
175005,
175006,
286302,
294649,
294663,
307018,
319690,
319822,
324048,
350617,
470149,
},
["Ejeção de Protodraco"] = {
54906,
},
["Cavalgando Presagelo"] = {
54908,
},
["WotLK - Frost Wyrm - Slow following Wyrm"] = {
54914,
},
["WotLK - Frost Wyrm - Slow following Wyrm Timer"] = {
54915,
},
["Elmo Farpado de Cobalto"] = {
54917,
},
["Botas de Cobalto Farpadas"] = {
54918,
},
["Salto Aéreo"] = {
54932,
231166,
231167,
231168,
231173,
231179,
247825,
247832,
247865,
247953,
319738,
319741,
319746,
355017,
},
["Arpão das Hyldnir"] = {
54933,
},
["Omoplatas de Cobalto Farpadas"] = {
54941,
},
["Nuvem Laranja Cosmética"] = {
54942,
},
["Peito d'Armas Farpado de Cobalto"] = {
54944,
},
["Manoplas de Cobalto Farpadas"] = {
54945,
},
["Cinto Farpado de Cobalto"] = {
54946,
},
["Coxotes Farpado de Cobalto"] = {
54947,
},
["Braceleiras de Cobalto Farpadas"] = {
54948,
},
["Elmo de Cobalto com Chifres"] = {
54949,
},
["Asas Velozes"] = {
54950,
296128,
},
["Espetinho"] = {
54951,
104936,
299889,
314130,
384473,
417751,
},
["Protodraco Inicial"] = {
54952,
},
["Investida Empaladora"] = {
54956,
54958,
59827,
},
["Pisada Hedionda"] = {
54959,
},
["WotLK - Frost Wyrm - Drop Victim, Damage"] = {
54960,
},
["Foguete"] = {
54961,
150097,
166493,
171948,
195410,
195412,
231293,
286297,
},
["Célula de Energia do Teleporte"] = {
54963,
},
["Evocar e Montar Cão do Gelo"] = {
54964,
},
["Runa de Chamas de Bolthorn"] = {
54965,
54966,
59617,
59618,
},
["WotLK City Attacks Ice Block"] = {
54967,
},
["Chama Divina"] = {
54968,
},
["Evocar Constritora"] = {
54969,
270430,
},
["Seta Peçonhenta"] = {
54970,
59839,
124955,
305236,
305238,
1310680,
1310683,
1315829,
},
["Criar Tabardo de Batalha de Arathor"] = {
54971,
},
["Criar Tabardo de Batalha dos Profanadores"] = {
54973,
},
["Criar Tabardo do Cavaleiro Sangrento"] = {
54974,
},
["Criar Tabardo da Aurora Argêntea"] = {
54975,
},
["Criar Tabardo da Mão"] = {
54976,
},
["Criar Tabardo Verde Comemorativo dos Illidari"] = {
54977,
},
["Omoplatas Reforçadas de Cobalto"] = {
54978,
},
["Elmo Reforçado de Cobalto"] = {
54979,
},
["Coxotes Reforçados de Cobalto"] = {
54980,
},
["Peito d'Armas Reforçado de Cobalto"] = {
54981,
},
["Criar Tabardo Roxo Comemorativo dos Illidari"] = {
54982,
},
["Visual do Raio do Coração"] = {
54988,
},
["Correntes do Flagelo"] = {
54990,
55009,
},
["Enfrente-me"] = {
54991,
350231,
350559,
350560,
458214,
},
["Efeito de Script de Crédito pela Morte de Shartuul"] = {
54992,
},
["Cão do Gelo Periódico"] = {
54993,
},
["Evocar Perseguidor Forjado em Tempestade"] = {
54994,
},
["Delicioso Javali Assado"] = {
54995,
},
["Mancha de Gelo"] = {
54996,
},
["Traje de Inverno"] = {
55000,
},
["Forro de Flexitrama"] = {
55002,
},
["Traje da CervaFest"] = {
55005,
},
["Criar Tabardo do Conquistador"] = {
55006,
},
["Criar Tabardo do Protetor"] = {
55008,
},
["Barganha de Lok'lira"] = {
55012,
72914,
},
["Protetor de Saronita"] = {
55013,
},
["Baluarte de Saronita"] = {
55014,
},
["Manoplas de Saronita Temperada"] = {
55015,
},
["Braçadeiras de Saronita Temperada"] = {
55017,
},
["Percepção Sônica"] = {
55018,
},
["Irritar o Inimigo"] = {
55025,
},
["Expressar Chefe Cão do Gelo"] = {
55026,
},
["Temporizador de Irritar o Inimigo"] = {
55027,
},
["Evocar Protodraco Libertado"] = {
55028,
},
["Montar Protodraco Libertado"] = {
55029,
},
["Protodraco do Tornehylde Sem Cavaleiro"] = {
55032,
},
["Desaparecimento do Protodraco do Tornehylde"] = {
55033,
},
["Extintor de Incêndio"] = {
55035,
55037,
80209,
471345,
},
["Expressar Chefe Cão do Gelo 2"] = {
55036,
},
["Entrar em contato com Brann"] = {
55038,
61122,
},
["Gerador de Raios Gnômico"] = {
55039,
55069,
56469,
},
["Desaparecimento do Protodraco de Tornehylde Mestre"] = {
55042,
},
["Protodraco do Tornehylde Sem Cavaleiro Mestre"] = {
55043,
},
["Frieza: Impacto de Estilhaço de Gelo"] = {
55047,
},
["Prisioneiro Brunnhildar Libertado"] = {
55048,
},
["Crush Victim, NPC (DND)"] = {
55051,
},
["Salto de Varian"] = {
55054,
55365,
55367,
},
["Coxotes Brilhantes de Saronita"] = {
55055,
},
["Manoplas Brilhantes de Saronita"] = {
55056,
},
["Botas Brilhantes de Saronita"] = {
55057,
},
["Peitoral Brilhante de Saronita"] = {
55058,
},
["Andar Personalizado"] = {
55059,
},
["Julgamento do Árbitro"] = {
55063,
},
["Vingança para os Vargul: Evocar Thane Illskar, o Maldito"] = {
55064,
},
["Torre em Queda"] = {
55065,
},
["Poder Floral"] = {
55067,
1258018,
},
["Pikolino"] = {
55068,
},
["Sectário das Sombras: Feixe de Fumaça Azul"] = {
55070,
},
["Cuspe Flamejante"] = {
55071,
55072,
99996,
162904,
162905,
162911,
162912,
162925,
162939,
170452,
172574,
174791,
174792,
210859,
247573,
258216,
343002,
343003,
344726,
403593,
411157,
467519,
1250223,
1297026,
1305900,
1317598,
},
["Evocar Brunnhildar Libertada"] = {
55073,
},
["Cavalgar Protodraco"] = {
55074,
},
["Pingar Protodraco"] = {
55075,
},
["Mira Solar"] = {
55076,
56470,
},
["Peste Sanguínea"] = {
55078,
55264,
55322,
55973,
57601,
58840,
58844,
59984,
60950,
61111,
61601,
67722,
69911,
71923,
79901,
156368,
164327,
222466,
271140,
282129,
290539,
1235372,
},
["Nova Venenosa"] = {
55081,
59842,
68989,
150513,
184380,
220267,
224460,
267273,
338937,
343038,
437417,
438676,
438784,
438789,
438804,
438947,
440699,
440701,
440703,
447278,
450950,
452291,
452392,
453587,
454019,
455892,
1254304,
1254305,
1309061,
1309067,
},
["Mergulho da Ave"] = {
55082,
},
["Destrancar Grilhão"] = {
55083,
103878,
103879,
103880,
},
["Barril de Felicidade"] = {
55084,
55088,
},
["Desagrilhoado!"] = {
55085,
},
["Montar Máquina Voadora do Brann"] = {
55089,
56603,
290838,
},
["Garra de Slad'ran"] = {
55093,
},
["Febre do Gelo"] = {
55095,
67719,
67767,
69917,
195617,
195621,
283499,
292493,
314859,
1235371,
},
["Frenesi do Mojo"] = {
55096,
55163,
},
["Evocar Fantasma"] = {
55097,
55205,
102200,
133465,
177813,
229050,
},
["Invólucro de Serpentes"] = {
55099,
55126,
55128,
},
["Rugido Entorpecente"] = {
55100,
},
["Violência Determinada"] = {
55102,
59444,
},
["Punhalada Determinada"] = {
55104,
},
["Brado Entorpecente"] = {
55106,
},
["Corcel Luzente"] = {
55115,
},
["Invólucro de Serpentes – Matar Serpentes"] = {
55127,
},
["Fluxo de Dados"] = {
55134,
},
["Mira Furacórdio"] = {
55135,
56478,
},
["Iniciar Aproximação A"] = {
55137,
},
["Frost Blast Find Loc (DND)"] = {
55138,
},
["Pré-ejeção Brunhhildar"] = {
55141,
},
["Crédito pela Morte de Protodraco"] = {
55143,
},
["Crédito pela Morte de Vraikal Libertado"] = {
55144,
},
["Script de Crédito pela Morte de Libertado"] = {
55145,
},
["Dummy - LAB"] = {
55160,
55168,
},
["Recuperar Dados"] = {
55161,
},
["Oculário: Transformação"] = {
55162,
},
["Grifo Espectral Veloz"] = {
55164,
1289395,
},
["Combinar Fragmentos de Disco"] = {
55165,
},
["Periódico de Proto-Aterrissagem A"] = {
55167,
},
["Fogo-fátuo Voador Veloz"] = {
55173,
},
["Cutelo Amolado de Cobalto"] = {
55174,
},
["Fatiador Indômito de Cobalto"] = {
55177,
},
["Emboscador de Saronita"] = {
55179,
},
["Adaga de Saronita"] = {
55181,
},
["Porrete Furioso de Saronita"] = {
55182,
},
["Gume Corroído de Saronita"] = {
55183,
},
["Abrecorte Corroída de Saronita"] = {
55184,
},
["Esmaga-mentes de Saronita"] = {
55185,
},
["Guarda-peito da Conquista"] = {
55186,
},
["Coxotes da Conquista"] = {
55187,
},
["Disco Carregado"] = {
55197,
},
["Manto dos Céus Tempestuosos"] = {
55199,
},
["Gumepresto Robusto de Cobalto"] = {
55200,
},
["Amaciador de Cobalto"] = {
55201,
},
["Espadão de Cobalto Forjado"] = {
55203,
},
["Machado de Guerra Denteado de Cobalto"] = {
55204,
},
["Punhal Mortal de Saronita"] = {
55206,
},
["Fundir Aço Titânico"] = {
55208,
},
["Fundir Titânio"] = {
55211,
},
["Histeria"] = {
55213,
55975,
201146,
223894,
250505,
292971,
294670,
312677,
456707,
},
["Avalanche"] = {
55216,
69455,
74196,
74197,
164919,
164921,
164922,
164923,
165424,
183088,
183092,
183094,
183095,
183100,
207142,
207150,
219542,
219553,
219555,
219559,
219683,
219687,
219689,
219691,
237057,
237059,
237063,
237375,
237376,
257575,
257577,
257578,
258084,
258085,
258086,
258087,
285254,
287565,
287580,
287585,
288262,
288263,
288284,
288742,
375812,
375820,
375821,
386295,
393336,
393350,
393351,
393362,
393386,
419978,
419980,
419983,
419988,
420124,
},
["Presença Profana"] = {
55222,
},
["Liberar Patafúria"] = {
55223,
},
["Análise do Arquivista"] = {
55224,
},
["Resgate do Prisioneiro Libertado"] = {
55227,
},
["Periódico de Proto-Aterrissagem B"] = {
55228,
},
["Iniciar Aproximação B"] = {
55229,
},
["Periódico de Proto-Aterrissagem C"] = {
55230,
},
["Iniciar Aproximação C"] = {
55231,
},
["Sangue Vampírico"] = {
55233,
},
["Transição de Voar"] = {
55238,
},
["Correntes Monumentais"] = {
55240,
},
["Correntes Monumentais ME"] = {
55241,
},
["Canal de Corrente de Protodraco"] = {
55244,
},
["Talho Rodopiante"] = {
55249,
55250,
59824,
59825,
},
["Repulsão do Terror Crescente, Autoatordoamento"] = {
55251,
},
["Kit de Construção de Sucatinho"] = {
55252,
55254,
},
["Force Cast Initial Proto-Drake"] = {
55253,
},
["Aumentar Efeito de Cura Crítica em 3%"] = {
55256,
},
["Despawn Bunny"] = {
55257,
},
["Mergulho da Harpia"] = {
55263,
},
["Olhar Fatal"] = {
55269,
136854,
},
["Cartucho de Cerco"] = {
55274,
59392,
171605,
171606,
171641,
246826,
246837,
},
["2% do Total de Mana"] = {
55275,
},
["Fogo Baixo"] = {
55280,
},
["Cabo de Aviãozinho de Brinquedo"] = {
55281,
},
["+1% Valor de Bloqueio com Escudo"] = {
55283,
},
["Aríete de Cerco"] = {
55284,
},
["Falcão de Ataque Automático"] = {
55287,
},
["É só diversão: Oculário Morrendo"] = {
55288,
},
["É só diversão: Crédito pela Morte do Oculário"] = {
55289,
},
["Lançar Clava de Gelo"] = {
55290,
},
["Arremesso Periódico de Clava"] = {
55291,
},
["Desmontar do Corcel da Morte"] = {
55294,
},
["Impacto de Clava"] = {
55295,
},
["Beber Vinho"] = {
55296,
205641,
222930,
228114,
235276,
281705,
},
["Braceletes da Vingança"] = {
55298,
},
["Manoplas do Íntegro"] = {
55300,
},
["Protetores de Mão Assustadores"] = {
55301,
},
["Elmo do Comando"] = {
55302,
139002,
139011,
139937,
139939,
139940,
139941,
},
["Coxotes Assustadores"] = {
55303,
},
["Grevas do Íntegro"] = {
55304,
},
["Braçadeiras de Saronita Selvagem"] = {
55305,
},
["Brafoneiras de Saronita Selvagem"] = {
55306,
},
["Cinta de Saronita Selvagem"] = {
55307,
},
["Botas de Saronita Selvagem"] = {
55308,
},
["Manoplas de Saronita Selvagem"] = {
55309,
},
["Coxotes de Saronita Selvagem"] = {
55310,
},
["Cota de Saronita Selvagem"] = {
55311,
},
["Escudo Cranial de Saronita Selvagem"] = {
55312,
},
["Fome Voraz"] = {
55316,
173391,
331624,
338050,
338078,
342741,
343276,
361923,
361935,
361943,
361951,
444947,
445017,
445263,
445264,
445265,
445270,
},
["Revés Brutal"] = {
55319,
55324,
56586,
257412,
257426,
1275810,
},
["Desmontar do Rinoceronte"] = {
55325,
},
["+2% de Mana"] = {
55337,
},
["Regeneração de Vida em Terracerco Envigorante"] = {
55341,
},
["2% de aumento no valor de armadura proveniente dos itens"] = {
55344,
},
["Redução de 2% do Dano Mágico recebido"] = {
55345,
},
["Lentes Focalizadoras de Jade-escuro"] = {
55346,
56205,
},
["Evocar Lo'Gosh"] = {
55352,
},
["WotLK Prolgoue - Lo'Gosh Ghost Effect"] = {
55353,
},
["Duração do Medo reduzida em 10%"] = {
55357,
},
["Duração de Atordoamento reduzida em 10%"] = {
55358,
},
["Criar Baba Babosa de Carniçal"] = {
55363,
},
["Criar Capa de Baba de Carniçal"] = {
55364,
},
["Duração do Silêncio reduzida em 10%"] = {
55366,
},
["Evocar Stefan"] = {
55368,
},
["Destruidor de Aço Titânico"] = {
55369,
},
["Esmaga-ossos de Aço Titânico"] = {
55370,
},
["Guardião de Aço Titânico"] = {
55371,
},
["Elmo Pontiagudo de Aço Titânico"] = {
55372,
},
["Elmo de Aço Titânico Temperado"] = {
55373,
},
["Elmo Brilhante de Aço Titânico"] = {
55374,
},
["Botinas Pontiagudas de Aço Titânico"] = {
55375,
},
["Botinas de Aço Titânico Temperado"] = {
55376,
},
["Botinas Brilhantes de Aço Titânico"] = {
55377,
},
["Reduz em 10% a duração de Lerdeza/Enraizamento"] = {
55378,
},
["Rapidez de Farpacéu"] = {
55379,
55380,
},
["Evocar Mestre de Machados Gelonato"] = {
55383,
56116,
56564,
},
["Diamante Farpacéu Protegido"] = {
55384,
},
["Evocar Persistence Waypoint 00"] = {
55385,
},
["Diamante Farpacéu Incansável"] = {
55386,
},
["Diamante Farpacéu Esquecido"] = {
55387,
},
["Diamante Farpacéu Impassível"] = {
55388,
},
["Diamante Farpacéu Caótico"] = {
55389,
},
["Diamante Farpacéu Destrutivo"] = {
55390,
},
["Evocar Persistence Waypoint 01"] = {
55391,
},
["Diamante Farpacéu Incandescente"] = {
55392,
},
["Diamante Farpacéu Enigmático"] = {
55393,
},
["Diamante Farpacéu Ligeiro"] = {
55394,
},
["Diamante Farpacéu Trovejante"] = {
55395,
},
["Diamante Terracerco Sagaz"] = {
55396,
},
["Diamante Terracerco Fortificante"] = {
55397,
},
["Diamante Terracerco Eterno"] = {
55398,
},
["Diamante Terracerco Poderoso"] = {
55399,
},
["Diamante Terracerco Implacável"] = {
55400,
},
["Diamante Terracerco Austero"] = {
55401,
},
["Diamante Terracerco Persistente"] = {
55402,
},
["Diamante Terracerco Cortante"] = {
55403,
},
["Diamante Terracerco Revigorante"] = {
55404,
},
["Diamante Terracerco Rutilante"] = {
55405,
},
["Desaparecimento de Stefan"] = {
55406,
},
["Diamante Farpacéu Revitalizante"] = {
55407,
},
["FeitiçoPersonalizado de Navarius 01"] = {
55408,
},
["A Abóbada das Sombras: Mudança de Fase I"] = {
55409,
},
["Limparmissões"] = {
55410,
55411,
55412,
55413,
56518,
107081,
},
["Em Voltarus"] = {
55415,
},
["Leve feito pluma"] = {
55416,
217228,
},
["Aura do Crédito pela Morte"] = {
55418,
88271,
},
["Seta de Peste de Vargul"] = {
55419,
},
["Fogos de Artifício de Dalaran"] = {
55420,
243501,
},
["Arremesso do Gymer"] = {
55421,
},
["Sussuro de Crona"] = {
55423,
60499,
60507,
60508,
},
["Agarrado"] = {
55424,
98169,
205044,
217969,
366082,
430209,
1270656,
},
["Pancada do Gymer"] = {
55426,
55427,
},
["Urro do Gymer"] = {
55429,
},
["Parceiro do Gymer"] = {
55430,
},
["Summon Gymer"] = {
55431,
},
["Matar Flores"] = {
55432,
},
["Evocar Flor"] = {
55433,
61818,
130647,
221909,
},
["Mestre de Invisibilidade Zul'Drak (PNJ)"] = {
55434,
},
["Mestre de Invisibilidade Zul'Drak (PJ)"] = {
55435,
},
["Base de Cavalgar Rugelante"] = {
55457,
},
["Cavalgar Rugelante"] = {
55460,
},
["Dim Location Ping"] = {
55465,
},
["Dim Location Periodic"] = {
55466,
},
["Ping do Gnoll Selvagem do Morro"] = {
55468,
},
["Kill Credit Test"] = {
55469,
370263,
371939,
},
["Pular!"] = {
55473,
207917,
207923,
207925,
207926,
},
["Cosmético – Sono Zzz"] = {
55474,
84186,
104951,
104984,
110165,
171172,
172852,
178450,
323771,
367386,
},
["Plantar Canteiro de Flores"] = {
55475,
130648,
},
["Expressão do Chefe Mandíbulas de Gelo"] = {
55476,
},
["Expressão do Chefe Mandíbulas de Gelo 2"] = {
55477,
},
["Penetração de Feitiço Aumentada 9"] = {
55478,
},
["Forçar Obediência"] = {
55479,
323138,
},
["Caverna Desabante"] = {
55486,
407708,
407734,
407735,
407738,
407739,
407776,
407777,
407897,
407899,
407900,
},
["Cuspe Gélido"] = {
55510,
55511,
57833,
57834,
201493,
293055,
341883,
392482,
392724,
411159,
1262735,
1262739,
1277000,
},
["Clamor da Terra"] = {
55512,
60207,
89513,
172911,
175827,
175834,
178202,
299393,
},
["Pegada do Gymer"] = {
55516,
},
["Esmagar Carniçais"] = {
55517,
55519,
},
["Correntes da Obediência"] = {
55520,
},
["Plantar Feixe Explosivo"] = {
55522,
},
["Lançar Clava de Gelo2"] = {
55524,
},
["Explodindo a Tranca de Gymer"] = {
55525,
},
["Efeito de Montar no Rinoceronte"] = {
55527,
},
["Evocar Terreno"] = {
55528,
},
["Tranca de Gymer Explodida"] = {
55529,
},
["Mecanotoca"] = {
55531,
58961,
59100,
60866,
433865,
433875,
},
["Gema Perfeita"] = {
55534,
55790,
},
["Rede de Friotrama"] = {
55536,
55898,
},
["Ventos da Cura"] = {
55549,
195380,
195381,
373660,
382214,
387966,
450559,
450560,
},
["Faca Serrilhada"] = {
55550,
},
["Bater no Chão"] = {
55563,
},
["Aumenta Versatilidade 15"] = {
55564,
},
["Aumentar Poder Mágico 15"] = {
55565,
55595,
},
["Pancada Poderosa"] = {
55567,
58612,
},
["Evocar Gymer (Force)"] = {
55568,
},
["Explosão Vargul"] = {
55569,
55571,
},
["Sinal de Brann para Si"] = {
55578,
},
["Ativar o sinal de Brann."] = {
55579,
},
["Vínculo de Mana"] = {
55580,
55581,
55582,
},
["WotLK - Frost Wyrm - Shoot Wurm, Rifle"] = {
55586,
},
["Cavaleiro da Tartaruga Morsana FeitiçoPersonalizado01"] = {
55587,
},
["WotLK - Frost Wyrm - Shoot Wurm, Find Loc, Rifle"] = {
55588,
},
["Brann: Forçar o jogador a falar 1"] = {
55589,
},
["Brann: Forçar o jogador a falar 2"] = {
55590,
},
["Assear"] = {
55592,
},
["Aura Necrótica"] = {
55593,
199642,
201752,
201753,
214968,
228583,
305621,
},
["Aumentar Vigor 25"] = {
55596,
},
["Purificar Magia"] = {
55598,
},
["Golpe Perfurador"] = {
55603,
55605,
59022,
59023,
172361,
242376,
},
["Peste Mortal"] = {
55604,
55645,
72864,
72865,
72867,
72879,
72929,
136710,
},
["Início da Escolta de Minerador Goblin"] = {
55611,
},
["Missão de Minerador Goblin Pronta"] = {
55612,
},
["Missão de Minerador Goblin Cumprida"] = {
55616,
},
["Onda de Mojo"] = {
55626,
58993,
},
["Poça de Mojo"] = {
55627,
58994,
59451,
459168,
},
["Primeiro-tenente"] = {
55629,
},
["Magilinha Rutilante"] = {
55630,
56008,
},
["Magilinha Brilhante"] = {
55631,
56009,
},
["Magilinha Lazúli"] = {
55632,
56010,
},
["Corpo de Pedra"] = {
55633,
},
["Magilinha Safira"] = {
55634,
56011,
},
["Gymer 50%"] = {
55639,
},
["Regurgitar"] = {
55643,
134385,
180411,
222389,
222390,
237600,
237601,
264177,
264184,
264185,
264188,
308927,
308928,
308931,
310969,
313093,
333895,
1296050,
1296058,
1296067,
1296069,
1304491,
},
["Sanha!"] = {
55644,
174785,
174786,
},
["Gymer 15%"] = {
55649,
},
["Loop de Impacto de Nuvem de Poeira (Maior)"] = {
55653,
},
["Eterna Fivela de Cinto"] = {
55655,
55656,
},
["Crédito de Morte de Navarius"] = {
55660,
},
["Crédito pela Morte de Algar"] = {
55661,
},
["Crédito da Morte de Thrym"] = {
55662,
},
["Cosmético – Intoxicação Ébria (Visual Somente)"] = {
55664,
},
["Grito Petrificante"] = {
55676,
},
["Remover Aura de Caverna Desabante"] = {
55693,
},
["Teleportador Goblínico: Para K3"] = {
55695,
},
["Cosmético – Sono Zzz Quebrável"] = {
55701,
78677,
96007,
106562,
120703,
131727,
133131,
140387,
159510,
273800,
281690,
},
["Golpe de Naja"] = {
55703,
59020,
},
["Minerar Terra Encantada"] = {
55705,
},
["Escudo Sinistro"] = {
55706,
},
["Evocar Avião de Controle Remoto"] = {
55707,
},
["Visual da Nuvem Tempestuosa"] = {
55708,
},
["Coração Enfraquecido"] = {
55711,
},
["Evocar Águia com Script"] = {
55712,
},
["Terra Dilacerada"] = {
55715,
55800,
61897,
},
["Victorious Challenger Dummy"] = {
55716,
},
["Aperto da Morte"] = {
55718,
},
["Brinquedo da Mascote – Kit para Escovação de Ajudante – Mão Cintilante (E)"] = {
55731,
},
["Disparo Gelado"] = {
55735,
55736,
},
["Brinquedo da Mascote – Kit para Escovação de Ajudante – Mão Cintilante (D)"] = {
55738,
},
["Brinquedo da Mascote – Kit para Escovação de Ajudante – Sopro para Brilhar"] = {
55739,
},
["Acelerado"] = {
55742,
96980,
97142,
206825,
},
["Entrada do Elemental Vingativo de Fogo"] = {
55745,
},
["Fúria Argêntea"] = {
55747,
55748,
},
["Pancada Gelada"] = {
55755,
55756,
},
["Entrada do Elemental Vingativo de Terra"] = {
55759,
},
["Entrada do Elemental Vingativo da Água"] = {
55760,
},
["Entrada do Elemental Vingativo de Ar"] = {
55761,
},
["Salto do Orinoko"] = {
55762,
55930,
},
["Morsano Esmaga"] = {
55763,
384530,
},
["Cosmetic – Boulder State"] = {
55766,
},
["Terreno – Investida de Pedra"] = {
55770,
},
["Earthen – Boulder Rush (Charge)"] = {
55771,
},
["Earthen – Boulder Rush (Knockback)"] = {
55772,
},
["Horda Controla Mudança de Fase"] = {
55773,
60028,
},
["Aliança Controla Mudança de Fase"] = {
55774,
60027,
},
["Aura de Limparmissões"] = {
55778,
55779,
55780,
55781,
56517,
},
["Mudança de Fase 1: Foote Steppes"] = {
55782,
},
["Mudança de Fase 2: Foote Steppes"] = {
55783,
},
["Roubo de Mamute"] = {
55785,
},
["Ensinar"] = {
55787,
},
["Dragão em Queda"] = {
55788,
},
["Fingir de Morto de Dragão em Queda"] = {
55795,
},
["Pegue a chave: Correntes de Vaelen - Mão Direita"] = {
55796,
},
["Cataplasma Terreno"] = {
55797,
},
["Cura Concluída"] = {
55804,
},
["Ajuda dos Terranos"] = {
55808,
},
["Trigger Aid of the Earthen"] = {
55809,
},
["Estado de Portal Ígneo de Luz do Chefe"] = {
55810,
},
["Arremessar Penedo"] = {
55811,
65966,
72768,
218588,
220160,
220524,
226228,
},
["Arpão Flamejante"] = {
55812,
},
["Mordida de Eck"] = {
55813,
},
["Cuspe de Eck"] = {
55814,
},
["Salto de Eck"] = {
55815,
55837,
},
["Berserk de Eck"] = {
55816,
},
["Resíduo de Eck"] = {
55817,
},
["Evocar Golem de Ferro (Fase 1)"] = {
55819,
},
["Eliminar Guardião"] = {
55820,
},
["Pisada Enorme"] = {
55821,
55826,
71114,
122408,
139262,
164587,
175301,
216480,
253731,
277446,
286397,
288339,
288344,
298399,
306629,
355050,
373920,
373928,
455877,
1218117,
1290578,
},
["Evocar Guerreiro de Forjado em Tempestade (Fase 1)"] = {
55822,
},
["Force Cast Dispose of Guardian"] = {
55823,
},
["Raio Vermelho do Guardião do Repouso das Serpes"] = {
55824,
},
["Saltar Terreno"] = {
55832,
},
["Efeito de Aparecimento de Terrenos"] = {
55833,
},
["Braceleiras de Cobalto"] = {
55834,
},
["Manoplas de Cobalto"] = {
55835,
},
["Corrente de Arma de Titânio"] = {
55836,
55839,
},
["Raio Verde do Guardião do Repouso das Serpes"] = {
55838,
},
["Raio Azul do Guardião do Repouso das Serpes"] = {
55840,
},
["Raio Bronze do Guardião do Repouso das Serpes"] = {
55841,
},
["Boneco de Treinamento"] = {
55842,
55843,
},
["Terminar Luta, Garrosh"] = {
55844,
},
["Fagulha de Poder"] = {
55845,
55849,
55852,
56152,
368429,
368430,
},
["Caos Sombrio"] = {
55847,
59014,
80999,
136094,
263346,
391450,
},
["Vórtice"] = {
55853,
55873,
55883,
56105,
56237,
56256,
56263,
56264,
56265,
56266,
59666,
59668,
61068,
61071,
61072,
61073,
61074,
61075,
68446,
73040,
78972,
128078,
147304,
147305,
147308,
147321,
147515,
161035,
161038,
162432,
162548,
207868,
207871,
208550,
208551,
214183,
214184,
214185,
214239,
261832,
261833,
355901,
363524,
363610,
398870,
1282863,
1282877,
1282879,
1282894,
1284997,
1285008,
},
["Mudança de Fase 1: Gigantes de Gelo"] = {
55857,
},
["Mudança de Fase 2: Gigantes de Gelo"] = {
55858,
},
["Aparecimento de Yormungar"] = {
55859,
},
["Carga do Cavacorne"] = {
55860,
},
["Girar 360 (Rápido)"] = {
55861,
},
["Lâmina Trovejante"] = {
55864,
55866,
},
["Cópia do Cataclismo"] = {
55865,
},
["Barba Fedorenta"] = {
55867,
},
["WotLK - Frost Wyrm - Frost Blast Frost Ground"] = {
55868,
},
["Orbe de Chamas"] = {
55872,
186841,
186843,
186845,
186848,
187159,
187160,
187162,
187164,
187883,
187884,
187885,
187886,
},
["Ativar o Sinal do Gnomecânico Cativo"] = {
55874,
},
["Sinal do Gnomecânico Cativo"] = {
55875,
},
["Contaminação Pestilenta"] = {
55876,
},
["Comerciante - Joga Saco (Aberto em Cima)"] = {
55877,
},
["Comerciante - Joga Saco (Fechado)"] = {
55880,
},
["Orbe das Tempestades"] = {
55882,
},
["Orbe de Raios"] = {
55885,
},
["Orbe da Água"] = {
55888,
},
["Orbe de Gelo"] = {
55889,
253649,
253650,
253690,
253697,
288617,
288618,
288619,
288629,
288647,
288651,
},
["Comerciante - Jogar - Pedido - Saco (Fechado)"] = {
55890,
},
["Efeito de Aparecimento da Esfera Flamejante"] = {
55891,
},
["Comerciante - Jogar - Pedido - Saco (Aberto em Cima)"] = {
55894,
},
["Evocação da Esfera Flamejante"] = {
55895,
59511,
59512,
},
["Peça de Friotrama"] = {
55899,
},
["Peça de Friotrama Imbuída"] = {
55900,
},
["Perneiras de Tecido Crepuscular"] = {
55901,
},
["Omoplatas Tecidas com Gelo"] = {
55902,
},
["Veste Tecida com Gelo"] = {
55903,
},
["Luvas Tecidas com Gelo"] = {
55904,
},
["Botas Tecidas com Gelo"] = {
55906,
},
["Capucho Tecido com Gelo"] = {
55907,
},
["Cinto Tecido com Gelo"] = {
55908,
},
["Omoplatas Místicas Tecidas com Gelo"] = {
55910,
},
["Veste Mística Tecida com Gelo"] = {
55911,
},
["Impacto de Ar"] = {
55912,
75079,
81181,
83492,
},
["Munhequeiras Místicas Tecidas com Gelo"] = {
55913,
},
["Cinto de Tecido Crepuscular"] = {
55914,
},
["Onda de Magma"] = {
55916,
83018,
166988,
200404,
200418,
209947,
217090,
345454,
358747,
373742,
373756,
373762,
373767,
400950,
462987,
462988,
463057,
463145,
},
["Capucho de Tecido Crepuscular"] = {
55919,
},
["Munhequeiras de Tecido Crepuscular"] = {
55920,
},
["Veste de Tecido Crepuscular"] = {
55921,
},
["Luvas de Tecido Crepuscular"] = {
55922,
},
["Omoplatas de Tecido Crepuscular"] = {
55923,
},
["Botas de Tecido Crepuscular"] = {
55924,
},
["Perneiras Pretas de Tecido Crepuscular"] = {
55925,
},
["Esfera Flamejante Periódico"] = {
55926,
59508,
},
["Raio Calcinante"] = {
55927,
57748,
58938,
59509,
232569,
233295,
236880,
236885,
236955,
309701,
355495,
355496,
1253538,
1253539,
1253540,
1253541,
1253542,
1253543,
1253544,
1253908,
},
["Visual da Esfera de Chamas"] = {
55928,
71706,
},
["Conjurar Esfera Flamejante"] = {
55931,
},
["Comerciante - Joga Saco - Recebido"] = {
55932,
},
["Diga sua frase!"] = {
55933,
},
["Fogo Valkyrion"] = {
55934,
},
["Grite sua frase!"] = {
55935,
},
["Rasante"] = {
55936,
132947,
146687,
146693,
146694,
146698,
146699,
146700,
146702,
150132,
152223,
152225,
152661,
152662,
160933,
165222,
168696,
178716,
189603,
189605,
189607,
191765,
191766,
191767,
191774,
193592,
193596,
199258,
256244,
264208,
264607,
275346,
276108,
277800,
277801,
317370,
317378,
327458,
328937,
375613,
1266151,
1266165,
},
["Cheiro de Peixe"] = {
55937,
457450,
457452,
},
["Pinguins Famintos"] = {
55938,
},
["Limpe sua fila!"] = {
55939,
},
["Veste Preta de Tecido Crepuscular"] = {
55941,
},
["Evocar Águia de Batalha"] = {
55942,
},
["Munhequeiras Pretas de Tecido Crepuscular"] = {
55943,
},
["Espectador - Aura de Incentivo"] = {
55944,
},
["Espectador - Gatilho de Incentivo"] = {
55945,
},
["Evocar Suíças"] = {
55946,
},
["Efeito de Morte da Esfera Flamejante"] = {
55947,
},
["Portal Visual (Fechado)"] = {
55949,
},
["Arrancar Olho"] = {
55951,
55955,
82766,
83863,
86068,
90913,
115007,
116543,
117507,
120471,
183651,
183672,
185093,
258208,
},
["Mudança de Fase 3: Bigorna de Fjorn"] = {
55952,
},
["Forçar Reação Filhos de Hodir"] = {
55953,
},
["Cavalgando Snorri"] = {
55957,
},
["Abraço do Vampiro"] = {
55959,
59513,
},
["Guiar Snorri"] = {
55962,
},
["Canal de Cadeia Veranes"] = {
55963,
},
["Voo de Águia"] = {
55971,
},
["Deflexão de Feitiço"] = {
55976,
63077,
63089,
},
["Golpe no Coração"] = {
55978,
79885,
165760,
206930,
222418,
228645,
270133,
270151,
282134,
282611,
282613,
282618,
282625,
282629,
290534,
316575,
317090,
328287,
445504,
460501,
},
["Trombeta do Mamute"] = {
55981,
},
["Descanso Eterno"] = {
55983,
267924,
},
["Evocar Espírito de Gelo Gigante"] = {
55986,
},
["Bola de Fogo Devoradora"] = {
55987,
55988,
},
["Partículas Espirituais (Cadáver)"] = {
55989,
},
["Evocar Espírito de Anão de Gelo"] = {
55991,
},
["Evocar Espírito de Anão de Gelo 01"] = {
55992,
},
["Camisa Vermelha de Lenhador"] = {
55993,
},
["Camisa Azul de Lenhador"] = {
55994,
},
["Camisa Amarela de Lenhador"] = {
55995,
},
["Camisa Verde de Lenhador"] = {
55996,
},
["Camisa Vermelha de Operário"] = {
55997,
},
["Camisa Azul de Operário"] = {
55998,
},
["Camisa Rústica de Operário"] = {
55999,
},
["Camisa Verde de Operário"] = {
56000,
},
["Mortaluna"] = {
56001,
},
["Ebanotrama"] = {
56002,
},
["Feititrama"] = {
56003,
106043,
},
["Bolsa Abissal"] = {
56004,
},
["Bolsa Glacial"] = {
56005,
},
["Bolsa Misteriosa"] = {
56006,
},
["Bolsa de Friotrama"] = {
56007,
},
["Manto da Lua"] = {
56014,
},
["Manto dos Espíritos Congelados"] = {
56015,
},
["Manto do Fogo-fátuo"] = {
56016,
59817,
},
["Manto do Calafrio Mortal"] = {
56017,
59841,
},
["Chapéu da Ruína Invernal"] = {
56018,
},
["Botas Stalactus Sedosas"] = {
56019,
},
["Cinto de Cordão Congelado"] = {
56020,
},
["Calças de Lunálgida"] = {
56021,
},
["Meias-luvas Abençoadas pela Luz"] = {
56022,
},
["Sapatilhas da Aurora"] = {
56023,
},
["Veste de Mortaluna"] = {
56024,
},
["Luvas de Mortaluna"] = {
56025,
},
["Veste de Ebanotrama"] = {
56026,
},
["Luvas de Ebanotrama"] = {
56027,
},
["Veste de Feititrama"] = {
56028,
},
["Luvas de Feititrama"] = {
56029,
},
["Perneiras Tecidas com Gelo"] = {
56030,
},
["Munhequeiras Tecidas com Gelo"] = {
56031,
},
["Bastão de Disciplina"] = {
56033,
},
["Magilinha do Mestre"] = {
56034,
75154,
125496,
},
["Seta Pestilenta"] = {
56038,
182148,
221285,
235255,
277812,
320120,
328094,
416747,
432998,
1262941,
1277184,
},
["Magilinha Santificada"] = {
56039,
75155,
125497,
},
["Água Cristalizada"] = {
56040,
},
["Terra Cristalizada"] = {
56041,
},
["Fogo Cristalizado"] = {
56042,
},
["Vida Cristalizada"] = {
56043,
},
["Sombra Cristalizada"] = {
56044,
},
["Ar Cristalizado"] = {
56045,
},
["Raio do Portal"] = {
56046,
160020,
194560,
},
["Portal Aleatório"] = {
56047,
},
["Olho-do-dragão Vistoso"] = {
56049,
},
["Evocar Guerreiro de Ferro (Fase 1)"] = {
56050,
},
["Evocar Lançador de Ferro (Fase 1)"] = {
56051,
},
["Olho-do-dragão Delicado"] = {
56052,
},
["Olho-do-dragão Brilhante"] = {
56053,
},
["Olho-do-dragão Sutil"] = {
56055,
},
["Olho-do-dragão Dardejante"] = {
56056,
},
["Plataforma Selvagem: Ver a Invisibilidade do Instrutor Hroegar"] = {
56057,
},
["Pegue a chave: Invisibilidade do Instrutor Hroegar"] = {
56058,
},
["Espectador - Gatilho de Solicitar Comida"] = {
56059,
},
["Espectador - Aura de Solicitar Comida"] = {
56060,
},
["Espectador - Forçar a Falar"] = {
56066,
},
["Evocar Dragão Vermelho Companheiro"] = {
56070,
58846,
},
["Cavalgar Dragão Vermelho Companheiro"] = {
56071,
56072,
},
["Evocar Sucata Fumegante"] = {
56073,
},
["Visual da Esfera"] = {
56075,
56102,
},
["Olho-do-dragão Místico"] = {
56079,
},
["Evocar Nikita"] = {
56080,
},
["Olho-do-dragão Exato"] = {
56081,
},
["Evocar Bolinha"] = {
56082,
},
["Olho-do-dragão Veloz"] = {
56083,
},
["Olho-do-dragão Rígido"] = {
56084,
},
["Olho-do-dragão Liso"] = {
56085,
},
["Olho-do-dragão Maciço"] = {
56086,
},
["Olho-do-dragão Rutilante"] = {
56087,
},
["Olho-do-dragão Tempestuoso"] = {
56088,
},
["Devorar em Chamas"] = {
56092,
61621,
},
["Cosmético – Paraquedas"] = {
56093,
74401,
76403,
1224396,
1224397,
1224398,
},
["Comerciante - Aura de Latido"] = {
56094,
},
["Comerciante - Gatilho de Latido"] = {
56096,
},
["Pairar e Cair"] = {
56100,
56157,
60425,
255001,
},
["Evocar Sucata de Ferro Congelada"] = {
56101,
},
["Mordida de Worg"] = {
56114,
},
["Terminar Luta, Thrall está ferido"] = {
56115,
},
["Terminar Luta, Thrall"] = {
56117,
},
["Fumaça Fumarenta"] = {
56118,
},
["Evocar Enxameadores"] = {
56119,
},
["Evocar Guardião do Enxame"] = {
56120,
64397,
},
["Lebre de Rubi"] = {
56121,
},
["Comerciante - Joga Saco Para o Jogador - (Aberto em Cima)"] = {
56122,
},
["Comerciante - Joga Saco Para o Jogador - Criar Pipoca"] = {
56123,
},
["Comerciante - Joga Saco Para o Jogador - Criar Amendoim"] = {
56125,
},
["Comerciante - Joga Saco Para o Jogador - (Fechado)"] = {
56127,
},
["Cerveja – Rastreador de Bebidas"] = {
56128,
},
["Peste da Linhagem"] = {
56130,
59467,
341959,
},
["Reação de Força de Ursa de Guerra"] = {
56132,
56351,
},
["Visual de Sacrificar"] = {
56133,
},
["Pular do Ovo"] = {
56134,
},
["Efeito de Nova Congelante"] = {
56135,
79138,
},
["Tornozelo Torcido"] = {
56138,
},
["Comerciante - Joga Cerveja Para o Jogador - Criar Cerveja"] = {
56139,
},
["Evocar Fagulha de Poder"] = {
56140,
56142,
},
["Comerciante - Joga Cerveja Para o Jogador - Jogar"] = {
56141,
},
["Golfada Acidífera"] = {
56143,
275966,
291380,
},
["Comerciante - Joga Cerveja Para o Jogador - Conferir"] = {
56144,
},
["Ossos Doloridos"] = {
56147,
},
["Raio Sacrificante"] = {
56150,
},
["Aura Guardiã"] = {
56151,
56153,
66160,
},
["Begin Armor Test"] = {
56173,
},
["Serpente do Ocaso"] = {
56184,
},
["Force Cast Begin Armor Test"] = {
56185,
},
["Coruja de Safira"] = {
56186,
56187,
},
["Javali de Esmeralda"] = {
56188,
},
["Soprar Corneta de Guerra"] = {
56189,
282610,
},
["Lentes Focalizadoras de Cristal Sombrio"] = {
56190,
56206,
},
["Lentes Focalizadoras de Jade Sombra"] = {
56191,
56208,
},
["Destrancando Jaula de Jotunheim"] = {
56192,
},
["Anel de Pedra-sangrenta"] = {
56193,
},
["Anel de Rocha do Sol"] = {
56194,
},
["Pingente de Adaga de Jade"] = {
56195,
},
["Colar do Sol Sanguíneo"] = {
56196,
},
["Sinete dos Sonhos"] = {
56197,
},
["Gadgetzan Teleport"] = {
56198,
},
["Estatueta – Lebre de Rubi"] = {
56199,
},
["Touro Furioso"] = {
56200,
},
["Estatueta – Serpente do Ocaso"] = {
56201,
},
["Estatueta – Coruja de Safira"] = {
56202,
},
["Estatueta – Javali de Esmeralda"] = {
56203,
},
["Prisioneiros da Lâmina de Ébano: Evocação Cavaleiro Lâmina de Ébano – Humano)"] = {
56207,
},
["Prisioneiros da Lâmina de Ébano: Evocação Cavaleiro Lâmina de Ébano – Elfo Noturno)"] = {
56209,
},
["Prisioneiros da Lâmina de Ébano: Evocação Cavaleiro Lâmina de Ébano – Orc)"] = {
56212,
},
["Prisioneiros da Lâmina de Ébano: Evocação Cavaleiro Lâmina de Ébano – Troll)"] = {
56214,
},
["Dádiva do Arauto"] = {
56219,
},
["Canal de Valduran"] = {
56220,
},
["Corda de Teia"] = {
56223,
372137,
398274,
398895,
401024,
434868,
438871,
},
["Evocar Ponto de Repulsão"] = {
56225,
},
["Recuperar Cadáver"] = {
56227,
},
["Criar Olhos Forjados em Fogo"] = {
56230,
},
["Estoque de Aço Titânico"] = {
56234,
},
["Criar Fatia de Bolo de Chocolate"] = {
56236,
},
["Bolo Comemorativo de Chocolate"] = {
56245,
},
["Glifo de Guarda Vil"] = {
56246,
57263,
},
["Vehicle Exit Dummy - LAB"] = {
56252,
},
["Terminar Luta, Thrall se recupera"] = {
56253,
},
["Criar Fatia de Bolo Adorável"] = {
56254,
},
["Bolo Adorável"] = {
56255,
},
["Criar Fatia de Torta de Cereja"] = {
56260,
},
["Pastelão de Cereja"] = {
56261,
},
["AV Quest Invis Type A"] = {
56267,
56269,
},
["Buraco de Minhoca: Geringontzan"] = {
56273,
},
["Bomba de Petrenedo"] = {
56275,
},
["Ler Pronunciamento"] = {
56278,
},
["Clava da Justiça de Saronita"] = {
56280,
},
["Guarda Vil"] = {
56285,
},
["Pancadão do Thrall, Raio"] = {
56287,
},
["Pancadão do Thrall, Raio, Evocação"] = {
56300,
},
["Bunny do Elmo de Hodir: Invisibilidade"] = {
56304,
},
["Ver Invisibilidade de Missão 1 (Bunny de Aguilhão de Gelo)"] = {
56305,
},
["Juramento Quebrado"] = {
56310,
1272327,
1272338,
1272355,
1272365,
1272382,
1272430,
1272431,
1272434,
1272779,
1272789,
},
["Ensinar Buraco de Minhoca de Geringontzan"] = {
56311,
},
["Visual de Raio"] = {
56312,
60342,
306326,
306331,
306332,
306333,
},
["Evocar Worg Etéreo"] = {
56313,
},
["Espíritos Afins"] = {
56315,
88680,
312946,
326434,
326967,
327097,
},
["AA de Curtomada: Resposta Positiva"] = {
56320,
},
["Evocar Infiltrador"] = {
56325,
},
["Diga sua frase! Pós-ataque"] = {
56329,
},
["Perdição do Ferro"] = {
56330,
},
["Visual de Ovo Aberto"] = {
56335,
},
["Saltar para Plataforma"] = {
56346,
56347,
431952,
454402,
},
["Punhado de Parafusos de Cobalto"] = {
56349,
},
["Bomba de Saronita"] = {
56350,
61766,
},
["Soco Tempestuoso"] = {
56352,
},
["Espigão de Escudo de Titânio"] = {
56353,
56355,
56357,
},
["Cobertura de Laniférreo"] = {
56356,
},
["Gelo Partido"] = {
56377,
},
["Evocar Disco"] = {
56378,
},
["Feixe de Corrente de Lança"] = {
56379,
},
["Glifo de Bichomorfose"] = {
56382,
56986,
},
["Embalo Arcano"] = {
56384,
232062,
232063,
},
["Bomba das Profundezas Abandonadas"] = {
56385,
},
["Teste de Reconstrução de WMO"] = {
56389,
},
["Penetração de Feitiço Aumentada 24"] = {
56390,
},
["Penetração de Feitiço Aumentada 26"] = {
56391,
},
["Penetração de Feitiço Aumentada 34"] = {
56392,
},
["Alimentar Águia da Crista de Gelo"] = {
56393,
},
["Penetração de Feitiço Aumentada 36"] = {
56394,
},
["Penetração de Feitiço Aumentada 48"] = {
56395,
},
["Penetração de Feitiço Aumentada 53"] = {
56396,
},
["Penetração de Feitiço Aumentada 61"] = {
56398,
},
["Penetração de Feitiço Aumentada 68"] = {
56399,
},
["Muralha de Escudos de Aço Titânico"] = {
56400,
},
["Evitar Montaria"] = {
56401,
},
["Batida Estrondosa"] = {
56402,
},
["Injetor Rúnico de Mana"] = {
56403,
67490,
},
["Chama Alarmante"] = {
56404,
},
["Muralha de Teia Nerubiana"] = {
56406,
},
["Juramento Terrano"] = {
56409,
},
["Fé Cega"] = {
56410,
307411,
307419,
314416,
314418,
314437,
355893,
355894,
356070,
364828,
},
["Evocar Águia com Script Forçar Lançamento"] = {
56411,
},
["Emergir da Neve"] = {
56418,
},
["Submersão Nerubiana"] = {
56422,
},
["Evocar Cruzado Enredado"] = {
56423,
},
["Evocar Bomba Arcana"] = {
56429,
176471,
},
["Sobrecarga Arcana"] = {
56432,
56435,
56438,
88183,
88185,
90520,
110004,
138715,
138716,
221131,
221132,
222215,
222216,
388284,
388288,
388291,
404634,
404636,
404651,
404667,
404673,
409022,
470010,
470012,
470014,
470020,
470059,
1220497,
1220511,
1224432,
1238367,
1238369,
1238370,
1238446,
1238449,
1238450,
1238453,
1238454,
1238536,
1238537,
1238540,
1238541,
1238554,
1238555,
1241019,
1241022,
1241024,
1241030,
1241031,
1242237,
1242238,
1242241,
1242242,
},
["Cidade Ataca Defensor com o Aparecimento"] = {
56433,
},
["Converter-se em Defensor do Porto de Ventobravo"] = {
56434,
},
["Evocar Defensor do Porto de Ventobravo"] = {
56437,
},
["Defensor do porto ao desmontar"] = {
56440,
},
["Solicitar Defensor do Porto de Ventobravo"] = {
56442,
},
["Defensor do Porto de Ventobravo, Trombada com Escudo"] = {
56447,
},
["Resiliência Aumentada 100"] = {
56449,
56450,
56509,
},
["Altere-me"] = {
56452,
},
["Dardo de Cerco Congelado"] = {
56454,
57534,
57650,
57666,
57667,
},
["Picareta-martelo"] = {
56459,
},
["Bomba de Fragmentação de Cobalto"] = {
56460,
67769,
67890,
},
["Picareta Laminada"] = {
56461,
},
["Canivete \"Só-isso?\" Gnômico"] = {
56462,
},
["Capacitor Sobrecarregado"] = {
56464,
136667,
422368,
422380,
},
["Óculos de Neve Mecanizados"] = {
56465,
61481,
61482,
61483,
},
["Foguete Sônico"] = {
56466,
},
["Máquina de Ruídos"] = {
56467,
},
["Caixa de Bombas"] = {
56468,
},
["Tubo de Friaço"] = {
56471,
},
["Óculos Gnômicos de Raios-X"] = {
56473,
},
["Kit Injetor de Cura"] = {
56476,
},
["Kit Injetor de Mana"] = {
56477,
},
["Escopeta de Combate Blindada"] = {
56479,
},
["Óculos de Titânio Encouraçados"] = {
56480,
},
["Espectralizadores de Fraqueza"] = {
56481,
},
["Óculos de Titânio Carregados"] = {
56483,
},
["Óculos de Liquefação de Rostos"] = {
56484,
},
["A Fúria da Tempestade"] = {
56485,
},
["Óculos de Verdevisão"] = {
56486,
},
["Otimizador de Visão por Eletrofluxo"] = {
56487,
},
["Carga Sapadora Termal Global"] = {
56488,
56514,
61765,
},
["Montar Yormungar Domado"] = {
56493,
},
["Brilho de Elmo"] = {
56494,
},
["Elo de Impacto de Titânio"] = {
56496,
},
["Anel de Titânio Terraguarda"] = {
56497,
},
["Anel do Choque Místico de Titânio"] = {
56498,
},
["Gargantilha de Impacto de Titânio"] = {
56499,
},
["Corrente de Titânio Terraguarda"] = {
56500,
},
["Colar do Choque Místico de Titânio"] = {
56501,
},
["Sobrecarga de Poder"] = {
56505,
},
["Brilho de Elmo, Grande"] = {
56507,
},
["Ativar Banco de Dados Móvel"] = {
56510,
},
["Towers of Certain Doom: Tower Bunny Smoke Flare Effect"] = {
56511,
},
["Aura de Estado Submerso"] = {
56512,
96725,
},
["Golpe Yormungar"] = {
56513,
},
["Evocar Cruzado Liberto"] = {
56515,
56516,
},
["Elixir de Sangue de Mago Potente"] = {
56519,
},
["Bênção do Poder"] = {
56520,
79977,
93744,
133535,
165747,
329096,
},
["Bênção de Sabedoria"] = {
56521,
175365,
266502,
},
["Varredura de Dados"] = {
56523,
},
["Bênção dos Reis"] = {
56525,
58054,
72043,
79968,
165713,
189928,
211283,
237400,
242740,
332083,
351292,
},
["Mudança de Fase (Batalha do Colosso de Ferro)"] = {
56526,
},
["Atributos Elevados"] = {
56529,
},
["Pérola Encantada"] = {
56530,
},
["Lágrima Encantada"] = {
56531,
},
["Crédito pela Morte Templo da Invenção"] = {
56532,
},
["Crédito pela Morte Templo do Inverno"] = {
56533,
},
["Crédito pela Morte Templo da Vida"] = {
56534,
},
["Crédito pela Morte Templo da Ordem"] = {
56535,
},
["Force Cast Mount Tamed Jormungar"] = {
56537,
},
["Evocar Jokkum"] = {
56541,
},
["Ignóbil! Está No Verificador de Névoa"] = {
56543,
},
["Crédito pela Morte de Jokkum"] = {
56545,
},
["Braçadeiras de Saronita Ornada"] = {
56549,
},
["Brafoneiras de Saronita Ornada"] = {
56550,
},
["Cinta de Saronita Ornada"] = {
56551,
},
["Botas de Saronita Ornada"] = {
56552,
},
["Manoplas de Saronita Ornada"] = {
56553,
},
["Coxotes de Saronita Ornada"] = {
56554,
},
["Cota de Saronita Ornada"] = {
56555,
},
["Escudo Cranial de Saronita Ornada"] = {
56556,
},
["Mudança de Fase de Forçar lançamento 2: Foote Steppes"] = {
56557,
},
["Evocar Máquina Voadora"] = {
56558,
},
["Gemido Atrativo"] = {
56560,
322777,
},
["Trinchar Flanco de Urso"] = {
56562,
},
["Desaparecimento do Mestre de Machados Gelonato"] = {
56563,
},
["Mestre de Flanco de Urso"] = {
56565,
},
["Criar Flanco de Urso"] = {
56566,
},
["Sopro Refrescante"] = {
56567,
56568,
},
["Falha de Flanco de Urso"] = {
56569,
},
["Arpão de Fogo Rápido"] = {
56570,
56578,
},
["Aura Sombria"] = {
56572,
73304,
247836,
},
["Atrair Yorcuttar"] = {
56573,
},
["Óculos Congélidos de Visão Verdadeira"] = {
56574,
},
["Construir Demolidor"] = {
56575,
},
["Ovos de Frango Selvagem"] = {
56576,
},
["Evocar Flanco"] = {
56577,
},
["Veneno Viscoso"] = {
56580,
59108,
81630,
},
["Ver Brann Barbabronze"] = {
56582,
},
["Toxinas Combinadas"] = {
56583,
56584,
},
["Reserva de Energia"] = {
56585,
},
["Metamorfose de Bicho"] = {
56599,
},
["Montando Jokkum"] = {
56606,
},
["Boneco Máquina Voadora"] = {
56607,
},
["Atraído"] = {
56608,
228578,
228607,
334772,
335477,
},
["Jogador Lançar Evocar Jokkum"] = {
56609,
},
["Aliança Controla Mudança de Fase de Fábrica"] = {
56617,
},
["Horda Controla Mudança de Fase de Fábrica"] = {
56618,
},
["Chamas Ferventes"] = {
56620,
56647,
56657,
405355,
437721,
437733,
453909,
453989,
454318,
454319,
},
["Orbe do Trovão"] = {
56621,
56622,
},
["Teias Emaranhadas"] = {
56632,
217952,
217982,
217983,
},
["Tiro Firme"] = {
56641,
65867,
77443,
80015,
128957,
131991,
132031,
153677,
177113,
190115,
294572,
295324,
295325,
414634,
},
["Talho Triplo"] = {
56643,
56645,
279459,
},
["Fungo Potente"] = {
56648,
},
["Evocar Veranes e Thorim"] = {
56649,
},
["Jogador Lançar Evocar Veranes"] = {
56650,
},
["Gatilho de Salto de Máquina Voadora"] = {
56652,
},
["Periódico de Salto de Máquina Voadora"] = {
56655,
},
["Construir Demolidor (Forçar)"] = {
56659,
},
["Revelar Krolmir"] = {
56660,
},
["Construir Máquina de Cerco"] = {
56661,
61408,
},
["Construir Veículo de Cerco (Forçar)"] = {
56662,
61409,
},
["Construir Catapulta"] = {
56663,
},
["Construir Catapulta (Forçar)"] = {
56664,
},
["Construir Caça"] = {
56665,
},
["Construir Caça (Forçar)"] = {
56666,
},
["Construir Bombardeiro"] = {
56667,
},
["Construir Bombardeiro (Forçar)"] = {
56668,
},
["Construir Retalhador"] = {
56669,
},
["Construir Retalhador (Forçar)"] = {
56670,
},
["Lança de Hodir"] = {
56671,
},
["Serpe Montaria de Jogador"] = {
56672,
},
["Enfrentar Serpe"] = {
56673,
60863,
},
["Evocar Brann Barbabronze"] = {
56675,
94575,
191561,
226782,
},
["Evocar Yorg Tempestocórdio"] = {
56676,
},
["Repulsão de Loken"] = {
56677,
},
["Comandar Garraérea Argêntea"] = {
56678,
},
["Chamado da Garraérea Argêntea"] = {
56679,
56922,
},
["Reunião Barbabronze 1"] = {
56680,
},
["Campeão Argênteo"] = {
56681,
57819,
},
["Voo da Garraérea Argêntea"] = {
56682,
},
["Agarrar Cruzado Capturado"] = {
56683,
},
["Soltar Cruzado Capturado"] = {
56684,
},
["CSA Dummy Effect 1"] = {
56685,
},
["Ruptura Temporal"] = {
56686,
56691,
56693,
},
["Repulsão de Thorim"] = {
56688,
},
["Agarre"] = {
56689,
},
["Estocada de Lança"] = {
56690,
120775,
269096,
294326,
294327,
},
["Mandíbulas da Morte"] = {
56692,
60864,
},
["Martelo de Thorim"] = {
56695,
62911,
62912,
},
["Loken – Derrotar Thorim"] = {
56696,
},
["Evocar Magni Barbabronze"] = {
56697,
},
["Controlando Nergeld"] = {
56699,
},
["Crédito pela Morte de Serpe"] = {
56703,
},
["Esquivar de Garras"] = {
56704,
},
["Abrir Mandíbulas"] = {
56706,
},
["Aura da Esperança Perdida"] = {
56709,
56710,
61459,
61460,
},
["Canal de Imagem"] = {
56711,
56713,
},
["Saquear Vida"] = {
56715,
59114,
},
["Ventos Gélidos"] = {
56716,
},
["Canalizar Visual"] = {
56717,
},
["CSA Dummy Effect 2"] = {
56718,
},
["CSA Dummy Effect 3"] = {
56719,
},
["CSA Dummy Effect 4"] = {
56720,
},
["CSA Dummy Effect 5"] = {
56721,
},
["Reunião Barbabronze 2"] = {
56722,
},
["Reunião Barbabronze 3"] = {
56723,
},
["Reunião Barbabronze 4"] = {
56724,
},
["Reunião Barbabronze 5"] = {
56725,
},
["Teias Nerubianas"] = {
56726,
},
["Dente de Arngrim"] = {
56727,
},
["Olhos na Escuridão"] = {
56728,
},
["Salto Frenético"] = {
56729,
118748,
118749,
305966,
},
["Contrafeitiço Negro"] = {
56730,
59111,
},
["Crédito pela Morte de Yormungar Desencarnado"] = {
56731,
},
["Evocar Arngrin"] = {
56732,
},
["Reunião de Barbabronze Forçar Lançamento"] = {
56734,
},
["Pingar Yormungar"] = {
56738,
},
["Visual do Cogumelo Poderoso"] = {
56740,
},
["Visual do Cogumelo Venenoso"] = {
56741,
61566,
},
["Reunião Barbabronze Completa"] = {
56742,
},
["Beber Álcool"] = {
56745,
58952,
91292,
451982,
1304391,
},
["Rugido"] = {
56748,
66736,
140459,
172025,
188832,
226056,
286046,
286056,
286318,
288769,
338366,
374631,
466500,
470778,
1231939,
1231940,
1231941,
1231942,
1240905,
1242637,
1266759,
},
["Chamado do Flagelo"] = {
56749,
},
["Coletar Neve"] = {
56750,
},
["Acordar Snorri"] = {
56752,
},
["Crédito pela Morte, Elemental Vingativo Exasperado"] = {
56754,
},
["KC para Alvo Mestre"] = {
56755,
},
["Adormecer de Pé"] = {
56756,
},
["Feitiço de Sono Aleatório de Knut"] = {
56757,
},
["Sono Periódico de Knut"] = {
56758,
},
["Morder Knut"] = {
56759,
},
["Ativar o Sinal de Lança Veloz"] = {
56760,
},
["Sinal de Lança Veloz"] = {
56761,
},
["Estado do Totem do Chefe"] = {
56762,
},
["Fechar Fenda"] = {
56763,
253663,
333605,
334380,
364952,
473028,
},
["Fechar Fenda Periódico"] = {
56764,
},
["Plantar Totem do Chefe"] = {
56765,
},
["Ventos Uivantes"] = {
56766,
56767,
83066,
83089,
83094,
83566,
134947,
136569,
143929,
143937,
172624,
207055,
207056,
288099,
288169,
288199,
289861,
289866,
290053,
290284,
290535,
329526,
341355,
341459,
341509,
341510,
},
["Missão Invis Tipo 1"] = {
56768,
56779,
},
["Frenesi Vermelho"] = {
56769,
},
["Raio de Ventos Uivantes"] = {
56770,
},
["Ver Invis Tipo 1"] = {
56771,
56780,
},
["Ver Invis Tipo 2"] = {
56772,
},
["Ver Invis Tipo 3"] = {
56773,
},
["Ver Invis Tipo 4"] = {
56774,
},
["Ignóbil, Infectar."] = {
56781,
},
["Aura de Área Mestre de Dun Nifflelem"] = {
56782,
},
["Missão Invis Tipo 4"] = {
56783,
},
["Evocar Ancestral Perturbado"] = {
56784,
},
["ZP - Você é um...! (PNJ) Cena de Morte, Aparecimento"] = {
56787,
},
["Colocar Ovos Roubados"] = {
56788,
},
["Evocar Arpão"] = {
56789,
295404,
},
["Criar Arpão"] = {
56790,
389030,
},
["Validação da Máquina Voadora do Zak"] = {
56791,
},
["Máquina Voadora do Zak"] = {
56792,
},
["Matriarca Rosnagelo Arreada"] = {
56795,
},
["Período de Tempo Correto"] = {
56796,
},
["Período Incorreto"] = {
56797,
},
["Detecção"] = {
56814,
130315,
134637,
150428,
155182,
160080,
168805,
210108,
221846,
256977,
376345,
401077,
1261946,
},
["Para Aeronau da Coroa de Gelo (A) – Evocar Veículo"] = {
56839,
},
["Para Coroa de Gelo – Aeronau (A) – Aura – Aproximação"] = {
56852,
},
["Evocar Veículo Foguete"] = {
56859,
56899,
},
["Ventania"] = {
56861,
56907,
123499,
140208,
153719,
171398,
177460,
200931,
200947,
390421,
452221,
471545,
473837,
473922,
473934,
473935,
1217180,
1246227,
},
["Transformar-se em Casco Feroz"] = {
56863,
},
["Estado de Emersão"] = {
56864,
},
["Para Coroa de Gelo – Aeronau (A) – Aura – Gatilho de Aproximação"] = {
56865,
},
["Pilar de Raios"] = {
56868,
},
["Soltar Trompa da Fúria Elemental"] = {
56890,
56892,
},
["Trompa da Fúria Elemental"] = {
56893,
},
["Evocar Cartomante de Negraluna"] = {
56894,
},
["Golpe de Rinoceronte"] = {
56896,
},
["Chamada da Tempestade"] = {
56897,
289593,
289594,
289595,
377167,
377183,
},
["Poder do Martelo da História"] = {
56900,
},
["Vitória em Invérnia"] = {
56902,
},
["Para Coroa de Gelo – Jogador (A) – Aura – Desmonte"] = {
56904,
},
["Para Coroa de Gelo – Jogador – Aura (A) – Gatilho do Desmonte"] = {
56905,
},
["Raio do Rebento da Tempestade"] = {
56906,
},
["CSA Dummy Effect Self"] = {
56913,
},
["Piroataque"] = {
56916,
57557,
58903,
58907,
},
["Para Aeronau da Coroa de Gelo – Teleporte para Aeronau (A)"] = {
56917,
},
["Para Coroa de Gelo – Aura – Resposta da Aproximação"] = {
56918,
},
["Para Coroa de Gelo – Aura – Resposta do Desmonte"] = {
56921,
},
["Cancelar Controle da Garraérea Argêntea"] = {
56923,
},
["Gavinhas de Gelo"] = {
56925,
},
["Crédito pela Morte de História de Thorim"] = {
56940,
},
["Testemunhar Ajuste de Contas"] = {
56941,
},
["Glifo da Orca"] = {
56948,
},
["Glifo das Estrelas"] = {
56965,
114301,
},
["Glifo do Corcel Luzente"] = {
57032,
89401,
126666,
},
["Desaparecimento de Sinal para Rosarães"] = {
57042,
},
["Forçar Reação Tornehylde"] = {
57048,
},
["Evocar Águia de Batalha Forçar Lançamento"] = {
57049,
},
["Mini"] = {
57055,
},
["Coibição de Torvald"] = {
57057,
},
["Atração Arcana"] = {
57063,
},
["Conquista de Repulsão de Mina Terrestre"] = {
57064,
},
["Cosmético – Mamute de Raio Ígneo"] = {
57068,
},
["Cosmético – Cobra de Raio Ígneo"] = {
57071,
},
["Cosmético – Elemental de Raio Ígneo"] = {
57072,
},
["Salva de Setas Peçonhentas"] = {
57088,
136587,
147713,
},
["Teia Perversa"] = {
57089,
},
["Revivificar"] = {
57090,
228171,
},
["Aura de Conquista de Repulsão de Mina Terrestre"] = {
57099,
},
["Escudo Flamejante"] = {
57108,
75563,
75926,
90819,
90830,
99687,
99691,
100060,
131666,
397387,
470643,
},
["Espiral Perversa"] = {
57118,
},
["Estouro de Vida"] = {
57143,
},
["Glifo do Geist"] = {
57209,
58640,
},
["Glifo do Viveiro Profano"] = {
57224,
},
["Remover Poder do Cogumelo"] = {
57283,
},
["Olhos Estilhaçados"] = {
57290,
},
["Ponto"] = {
57305,
66735,
187469,
},
["Baralho de Lordes"] = {
57310,
57311,
57312,
57313,
57314,
57315,
57316,
57317,
},
["Trigger Test"] = {
57323,
209108,
},
["Berrante do Inverno"] = {
57330,
79891,
165762,
224678,
362079,
1229709,
1230243,
},
["Carta de Negraluna: Grandiosidade"] = {
57345,
},
["Recuperando"] = {
57347,
57380,
134070,
160349,
163947,
175024,
189687,
248636,
250958,
255082,
265502,
271237,
272614,
272686,
278105,
278106,
284151,
305151,
307315,
328421,
329453,
330831,
346221,
352820,
362453,
362456,
365598,
365599,
375864,
390752,
420034,
},
["Carregando uma GG-PF"] = {
57348,
296054,
},
["Colocar GG-PF"] = {
57349,
},
["Barreira Ilusória"] = {
57350,
},
["Berserker!"] = {
57351,
60196,
},
["Carta de Negraluna: Morte"] = {
57352,
60203,
},
["Bônus de Experiência de Herança +10%"] = {
57353,
},
["Minas Terrestres"] = {
57375,
},
["Condenação"] = {
57377,
312122,
357543,
},
["Carregando MTIs"] = {
57378,
},
["Colocar MTIs"] = {
57379,
},
["Sofrimento Obstinado"] = {
57381,
},
["Canhão Argênteo"] = {
57382,
57385,
},
["Ataque do Canhão Argênteo"] = {
57383,
57387,
57542,
},
["Bolha de 55 m"] = {
57384,
},
["Belisquete de Bicho"] = {
57388,
},
["Pancada Desesperada"] = {
57395,
},
["Banquete de Frutos do Mar"] = {
57397,
57423,
57426,
},
["Transparente"] = {
57400,
},
["Protodraco de Njorndar"] = {
57401,
},
["Protodraco de Jotunheim"] = {
57402,
},
["Fora de Jotunheim!"] = {
57404,
57611,
},
["Jato"] = {
57405,
},
["Nuvem Tempestuosa"] = {
57408,
57411,
62797,
65123,
65133,
83003,
83004,
92310,
135234,
135235,
136419,
136420,
136421,
136425,
137657,
137669,
213239,
213240,
414538,
414541,
414542,
414548,
1296168,
1296169,
},
["Linha Final Fracassa"] = {
57409,
},
["Linha Final Tem Sucesso"] = {
57410,
},
["Bomba do Juízo"] = {
57412,
57414,
},
["Sonho Vacilante"] = {
57413,
},
["O Juízo"] = {
57415,
},
["Imune a Tontear"] = {
57416,
},
["Para Aeronau da Coroa de Gelo – Teleporte para Aeronau (H)"] = {
57417,
},
["Para Aeronau da Coroa de Gelo (H) – Evocar Veículo"] = {
57418,
},
["Para Coroa de Gelo – Jogador (H) – Aura – Desmonte"] = {
57419,
},
["Coroa de Gelo – Jogador – Aura (H) – Gatilho do Desmonte"] = {
57420,
},
["Ensopado do Norte"] = {
57421,
57582,
},
["Para Coroa de Gelo – Aeronau (H) – Aura – Gatilho de Aproximação"] = {
57422,
},
["Para Coroa de Gelo – Aeronau (H) – Aura – Aproximação"] = {
57424,
},
["Transmutar: Diamante Farpacéu"] = {
57425,
},
["Transmutar: Diamante Terracerco"] = {
57427,
},
["Evocar Campo de Estática"] = {
57431,
},
["Pulso Arcano"] = {
57432,
218003,
218005,
218012,
260364,
260369,
277500,
299580,
299581,
423607,
1241462,
1243460,
1295977,
},
["Arenque Frito Picante"] = {
57433,
},
["Filé de Verme Rinolicioso"] = {
57434,
},
["Belisquete de Bichos"] = {
57435,
},
["Rinoceronte Saboroso"] = {
57436,
},
["Pargo Extremo"] = {
57437,
},
["Filé de Worg Esturricado"] = {
57438,
},
["Filé de Choco"] = {
57439,
},
["Delícias Temperadas de Mamute"] = {
57440,
},
["Pinadrago Esturricado"] = {
57441,
},
["Filé de Pinadrago"] = {
57442,
},
["Lanchinho do Rastreador"] = {
57443,
},
["Evocar Carne de Mamute Principal"] = {
57444,
},
["Cosmético – Estado de Espeto"] = {
57446,
},
["Mandíbulas de Gelo"] = {
57455,
57456,
61572,
227592,
},
["Tempestade Arcana"] = {
57459,
57473,
61693,
61694,
77896,
77908,
89160,
89161,
139594,
139596,
139607,
139609,
139620,
139624,
139625,
157857,
387111,
387112,
397653,
397654,
397655,
397656,
397657,
397658,
412814,
412815,
412816,
1227785,
},
["Para Aeronau da Coroa de Gelo – Jogador – Aura – Teleporte para Dalaran"] = {
57460,
},
["Para Aeronau da Coroa de Gelo – Jogador – Aura – Gatilho do Teleporte para Dalaran"] = {
57461,
},
["Carga Sapadora Periódica"] = {
57462,
},
["Rompante"] = {
57468,
},
["Torpe brincar com fogo!: Espalhe o Fogo"] = {
57469,
},
["Disparo de Carga Sapadora"] = {
57471,
},
["Para Coroa de Gelo – Serpe Gélida – Ataque"] = {
57474,
},
["Para Coroa de Gelo – Serpe Gélida – Evocação"] = {
57476,
},
["Para Coroa de Gelo – Serpe Gélida – Aura de Ataque"] = {
57478,
},
["Para Coroa de Gelo – Serpe Gélida – Gatilho da Aura de Ataque"] = {
57479,
},
["Raio Cinético"] = {
57480,
},
["A Bomba Nua"] = {
57489,
},
["Silêncio do Bibliotecário"] = {
57490,
},
["Tsunami Flamejante"] = {
57491,
60241,
76430,
},
["Aura de Dano do Tsunami Flamejante"] = {
57492,
76431,
},
["Visual do Tsunami Flamejante"] = {
57494,
},
["Insanidade"] = {
57496,
57508,
57509,
57510,
57511,
57512,
82812,
95809,
139381,
139382,
188541,
190669,
194251,
312678,
397527,
466821,
472320,
472440,
472443,
472507,
472518,
472713,
472766,
},
["Para Aeronau da Coroa de Gelo – Serpe Gélida – Esperando para Evocar – Aura"] = {
57498,
},
["Evocar Feição Retorcida (Fase 1)"] = {
57500,
},
["Evocar Feição Retorcida (Fase 2)"] = {
57501,
},
["Evocar Feição Retorcida (Fase 3)"] = {
57502,
},
["Evocar Feição Retorcida (Fase 4)"] = {
57503,
},
["Evocar Feição Retorcida (Fase 5)"] = {
57504,
},
["Aparecimento de Evocar Feição Retorcida"] = {
57506,
59982,
},
["Efeito de Aparecimento de Evocar Feição Retorcida"] = {
57507,
},
["Acordando de um Sonho Vacilante"] = {
57515,
57517,
},
["Zumbi Curador Vomitado"] = {
57523,
},
["Metanoia"] = {
57524,
},
["Para Coroa de Gelo – Serpe Gélida – Aura de Retirada"] = {
57525,
},
["Guinada! Efeito de Imunidade"] = {
57526,
},
["Para Coroa de Gelo – Serpe Gélida – Gatilho da Aura de Retirada"] = {
57527,
},
["Imagem Espelhada de Conto de Pesadelo"] = {
57528,
},
["Nightmare Figment Mirror Image Forcecast"] = {
57530,
},
["Seta de Cerco"] = {
57533,
383745,
383956,
},
["Portal: Clareira da Lua"] = {
57535,
},
["Forçar Lançamento Portal: Clareira da Lua"] = {
57536,
},
["Essência Partida"] = {
57537,
71906,
},
["Troca de Insanidade"] = {
57538,
},
["Efeito de Portal: Retorno da Clareira da Lua"] = {
57539,
},
["Portal: Retorno da Clareira da Lua"] = {
57541,
},
["Cosmético – DesarmadoEspecial"] = {
57543,
},
["Esconjurar o Mal Maior"] = {
57546,
},
["Toque das Val'kyren"] = {
57547,
57548,
67892,
288998,
289051,
},
["Agro de Tirion"] = {
57549,
57550,
},
["Visual de Feição Retorcida Passivo"] = {
57551,
},
["Cosmético – Canalizar Omni (Lançamento)"] = {
57552,
},
["Escape de Voltarus"] = {
57553,
},
["Para Aeronau da Coroa de Gelo – Teleporte para Aeronau (A) Forçar o Jogador a Lançar"] = {
57554,
},
["Visual da Morte de Feição Retorcida"] = {
57555,
},
["Para Aeronau da Coroa de Gelo – Teleporte para Aeronau (H) Forçar o Jogador a Lançar"] = {
57556,
},
["Eliminar Toda a Insanidade"] = {
57558,
},
["Aura de Ciclone"] = {
57560,
88313,
128463,
132669,
},
["Visual de Canalizar Insanidade"] = {
57561,
},
["Vanguarda Argêntea Capítulo II"] = {
57569,
},
["Sopro Sombrio"] = {
57570,
59126,
80213,
92173,
95536,
109667,
109669,
109673,
122752,
183710,
305515,
403836,
1231277,
1231287,
1307494,
1307501,
1307518,
1308214,
1308238,
},
["Golpe de Lava"] = {
57571,
57572,
57578,
57591,
57697,
74852,
74906,
76134,
76135,
76156,
76385,
80601,
81884,
82536,
98276,
98489,
98491,
126934,
165152,
},
["Atirador do Canhão Argênteo"] = {
57573,
},
["Torre Destruída"] = {
57575,
59136,
},
["Infusão de Raios"] = {
57580,
381935,
},
["Aeronau da Coroa de Gelo – H – Ataque – 03 Disparo de Canhão"] = {
57583,
},
["Consertar Prédio"] = {
57586,
57592,
},
["Roubar Arma de Longo Alcance"] = {
57587,
57590,
},
["Aura de Flor Rubiácea"] = {
57588,
},
["Copiar Arma de Longo Alcance"] = {
57593,
57594,
},
["Mutilar!"] = {
57596,
322775,
357860,
},
["Evocar Lágrimas de Dália"] = {
57597,
},
["Aura de Ciclone 2"] = {
57598,
58964,
},
["Alimentar o Canhão"] = {
57608,
},
["Aeronau da Coroa de Gelo – N – Ataque – Aura de Enfumaçar o Alvo"] = {
57613,
},
["Possuindo um Terror d'Água"] = {
57615,
},
["Veneno Pontagelo"] = {
57617,
},
["Deslocamento Crepuscular"] = {
57620,
57874,
61187,
61190,
75328,
85556,
86202,
86293,
86360,
88436,
89684,
92850,
93051,
93053,
93064,
106368,
106369,
},
["Aeronau da Coroa de Gelo – A – Ataque – Mandar Canhão Disparar"] = {
57625,
},
["Portal Visual"] = {
57630,
57872,
79754,
82847,
161007,
189614,
189637,
189668,
202178,
232277,
232744,
233165,
235448,
246447,
446146,
},
["Aeronau da Coroa de Gelo – A – Ataque – Mandar Canhão Disparar – Pares"] = {
57632,
},
["Magma"] = {
57634,
81114,
81118,
97151,
98472,
99907,
101619,
101819,
108773,
152343,
},
["Aeronau da Coroa de Gelo – A – Ataque – Mandar Canhão Disparar – Ímpares"] = {
57637,
},
["Aeronau da Coroa de Gelo – A – Ataque – Mandar Canhão Disparar – Todos"] = {
57638,
},
["Aeronau da Coroa de Gelo – A – Ataque – Mandar Canhão Disparar – Aleatório"] = {
57639,
},
["Aeronau da Coroa de Gelo – A – Ataque – Mandar Canhão Disparar – Único (FdA)"] = {
57642,
},
["Criar Maçã Fresca de Dalaran"] = {
57651,
},
["Tigela de Maçãs de Dalaran"] = {
57653,
},
["Portal: Efeito da Clareira da Lua"] = {
57654,
},
["Totem da Ira"] = {
57658,
63283,
204330,
208963,
208964,
460697,
},
["Aeronau da Coroa de Gelo – A – Ataque – Mandar Canhão Disparar – Único Começo A"] = {
57659,
},
["A arte de ser um terror d'água: Mod Pontos de Vida Regen %"] = {
57664,
},
["Forçar Lançamento Portal: Retorno da Clareira da Lua"] = {
57670,
},
["A arte de ser um terror d'água: Efeito de Script de Missão Concluída"] = {
57671,
},
["Runa do Destino da Intenção Funesta"] = {
57672,
},
["Argent Vanguard Chapter I"] = {
57673,
},
["Vanguarda Argêntea Capítulo III"] = {
57674,
},
["Vanguarda Argêntea Capítulo IV"] = {
57675,
},
["Efeito de Bolota Esmeralda"] = {
57678,
},
["Efeito do Sopro de Alexstrasza"] = {
57679,
},
["Forcecast Breath of Alexstrasza"] = {
57680,
},
["Flores do Sopro de Alexstrasza"] = {
57681,
},
["Chapter III Periodic Trigger"] = {
57682,
},
["Bolo de Carne de Cogumelo Infuso"] = {
57686,
},
["Visual de Portal de Teleporte"] = {
57687,
64416,
},
["Raiva Concentrada"] = {
57688,
57689,
104543,
207982,
},
["Tinta do Caçador"] = {
57703,
},
["Tinta do Leão"] = {
57704,
},
["Tinta de Aurestela"] = {
57706,
},
["Tinta Flamejade"] = {
57707,
},
["Tinta Real"] = {
57708,
},
["Tinta Celestial"] = {
57709,
},
["Tinta Abrasadora"] = {
57710,
},
["Tinta Cintilante"] = {
57711,
},
["Tinta do Céu"] = {
57712,
},
["Tinta Etérea"] = {
57713,
},
["Tinta Trevachama"] = {
57714,
},
["Tinta do Mar"] = {
57715,
},
["Tinta da Nevada"] = {
57716,
},
["Centelhas de Saque do Arpão"] = {
57718,
},
["Saciado"] = {
57724,
89267,
99359,
109891,
176850,
192423,
263537,
263556,
299863,
326809,
336650,
375330,
390872,
427010,
427437,
463981,
1235079,
1239149,
},
["Aeronau da Coroa de Gelo – A – Ataque – Aura de Alerta"] = {
57726,
},
["Runa do Destino dos Pés Ligeiros"] = {
57727,
},
["Bandeja de Queijo e Vinho"] = {
57729,
},
["Aeronau da Coroa de Gelo – H – Ataque – Mandar Canhão Disparar"] = {
57730,
},
["Aeronau da Coroa de Gelo – H – Ataque – Mandar Canhão Disparar – Todos"] = {
57732,
},
["Raiva Dragônica"] = {
57733,
58942,
375087,
375088,
},
["Aeronau da Coroa de Gelo – H – Ataque – Mandar Canhão Disparar – Aleatório"] = {
57734,
},
["Aeronau da Coroa de Gelo – H – Ataque – Mandar Canhão Disparar – Ímpares"] = {
57735,
},
["Aeronau da Coroa de Gelo – H – Ataque – Mandar Canhão Disparar – Pares"] = {
57736,
},
["Aeronau da Coroa de Gelo – H – Ataque – Mandar Canhão Disparar – Único (FdA)"] = {
57737,
},
["Aeronau da Coroa de Gelo – H – Ataque – Mandar Canhão Disparar – Único Começo A"] = {
57738,
},
["Aeronau da Coroa de Gelo – H – Ataque – Aura de Alerta"] = {
57739,
},
["Fúria Vingadora"] = {
57742,
},
["Evocar A'dal"] = {
57746,
},
["Evocar Espírito de Brindeiro"] = {
57747,
},
["Orbe Flamejante Periódico"] = {
57750,
58937,
},
["Evocação do Orbe Flamejante"] = {
57752,
},
["Conjurar Orbe Flamejante"] = {
57753,
},
["Arremesso Heroico"] = {
57755,
134967,
174529,
187895,
191523,
267801,
311696,
457977,
},
["Martelada"] = {
57759,
228164,
232207,
},
["Cesta de Mostardos-quentes"] = {
57760,
},
["Pairar (Sobrescrever Animação)"] = {
57764,
},
["Cozido Vegetariano"] = {
57768,
},
["Raio de Luz"] = {
57772,
114382,
154150,
179147,
179171,
286147,
334360,
1224345,
1233876,
1287905,
},
["Summon Light Bunny"] = {
57773,
},
["Evocar M'ori"] = {
57782,
},
["Evocar K'uri"] = {
57786,
},
["Forcecast Bridenbrad Ascension"] = {
57787,
},
["Canal Crepuscular"] = {
57797,
},
["Aeronau da Coroa de Gelo – N – Ataque – Pulso de Repulsão de Alvo"] = {
57800,
},
["Ativação do Cristal de Controle"] = {
57804,
},
["Aspergir Água Benta"] = {
57806,
},
["Alma Liberta de Cruzado"] = {
57808,
},
["Morte do Cavalga-dracos Vraikal"] = {
57809,
},
["Aeronau da Coroa de Gelo – N – Ataque – Aura de Disparar em Alvo"] = {
57816,
},
["Tem Tabardo"] = {
57818,
},
["Campeão de Ébano"] = {
57820,
},
["Campeão do Kirin Tor"] = {
57821,
138636,
},
["Campeão do Repouso das Serpes"] = {
57822,
},
["Aeronau da Coroa de Gelo – N – Ataque – Canhoneiro – Trabalhar em Canhão"] = {
57824,
},
["Aeronau da Coroa de Gelo – H – Ataque – Disparo de Canhão Dianteiro"] = {
57828,
},
["Dádiva do Crepúsculo"] = {
57835,
58766,
},
["Canal de Evocação"] = {
57836,
},
["Transformação de Súcubo"] = {
57837,
},
["Lançamento Forçado de Evocar Construtor Descarnado"] = {
57838,
},
["Evocar Construtor Descarnado"] = {
57839,
},
["Proteção contra Fogo Energizada com Mojo"] = {
57843,
},
["Marisco de Aguanegra"] = {
57844,
},
["Aeronau da Coroa de Gelo – A – Ataque – Derrubar Bala de Canhão"] = {
57848,
},
["Destruir Altar"] = {
57852,
},
["Cajado do Evocador Mestre"] = {
57853,
},
["Teleportar para Salões Relampejantes"] = {
57859,
57860,
},
["Rugido de Rhunok"] = {
57861,
},
["Glifo de Proporção Inferior"] = {
57870,
58301,
},
["Aeronau da Coroa de Gelo – H – Ataque – 02 Disparo de Canhão contra o Escudo"] = {
57871,
},
["Efeito de Salto"] = {
57883,
},
["Através do Olho: Crédito pela Morte ao Mestre"] = {
57884,
},
["Através do Olho: Evocar Imagem de um Sectário das Sombras"] = {
57885,
},
["Efeito de Aparecimento do Sistema de Defesa"] = {
57886,
},
["Visual de Sistema de Defesa"] = {
57887,
},
["Através do Olho: Olho do Lich Rei Fofoca Forçar Lançamento"] = {
57888,
},
["Usando o Olho do Lich Rei"] = {
57889,
},
["Através do Olho: Evocar Imagem de Vardmadra"] = {
57891,
},
["Proporção Inferior"] = {
57894,
58188,
},
["Portão de Teste"] = {
57895,
},
["Portal: Vale dos Ecos"] = {
57896,
57897,
},
["Portal para o Vale dos Ecos"] = {
57899,
},
["Visual de Dádiva dos Naarus"] = {
57901,
163439,
},
["Trompa de Guerra de Áquerus"] = {
57906,
},
["Tecido Manchado"] = {
57908,
},
["Evocar Carniçal"] = {
57913,
70617,
101198,
101200,
150736,
150739,
150740,
245067,
245168,
},
["Criar Tecido AICast"] = {
57914,
},
["Criar Tecido"] = {
57915,
257992,
},
["Foguete Teleguiado"] = {
57922,
93480,
93482,
},
["Harmonizar Martelo da História"] = {
57923,
57939,
},
["Truques do Ofício"] = {
57934,
59628,
70804,
212059,
212155,
221630,
1224098,
},
["Tormento Crepuscular"] = {
57935,
57938,
57948,
57988,
58835,
58853,
},
["Essência de Invérnia"] = {
57940,
58045,
},
["Dano Aumentado 1"] = {
57943,
},
["Dano Aumentado 3"] = {
57944,
},
["Aeronau da Coroa de Gelo – A – Ataque – 03 Disparo de Canhão"] = {
57945,
},
["Aeronau da Coroa de Gelo – N – Ataque – 03b Explosão de Canhão"] = {
57953,
},
["Glifo de Fogo dos Céus"] = {
57954,
58316,
},
["Posicionar Orbe Olhar da Morte"] = {
57957,
},
["Anomalias Planares"] = {
57959,
57963,
},
["Aeronau da Coroa de Gelo – A – Ataque – 01 Verificação de Alvo"] = {
57962,
},
["Agro das Anomalias Planares"] = {
57971,
},
["Impacto Planar"] = {
57976,
},
["Glifo de Vingança Alada"] = {
57979,
58312,
},
["Correntes da Mão Esquerda"] = {
57980,
329760,
},
["Correntes da Mão Direita"] = {
57983,
329761,
},
["Glifo de Agrilhoar Morto-vivo"] = {
57986,
58320,
},
["Morte do Demônio das Sombras"] = {
57989,
},
["Portal Periódico"] = {
58008,
},
["Canal do Portal"] = {
58012,
168650,
187028,
187029,
299303,
},
["Plantar Estandarte Abençoado"] = {
58013,
},
["Visual do Fardo do Flagelo"] = {
58016,
58020,
58022,
58023,
69703,
},
["Aeronau da Coroa de Gelo – A – Ataque – 02 Canhão Escudo Fogo"] = {
58021,
},
["Aeronau da Coroa de Gelo – A – Ataque – 02b Explosão de Canhão, Escudo"] = {
58024,
},
["Bênção da Cruzada"] = {
58026,
60597,
},
["Evocar Dragonete Crepuscular"] = {
58035,
},
["Corda de Geist Torpe"] = {
58036,
},
["Controlar Espreitador Ágil"] = {
58037,
},
["Destruir Lacre da Porta"] = {
58040,
202708,
},
["Brilho do Tesouro"] = {
58042,
},
["Evocar Equipe"] = {
58046,
},
["Evocar Alvanel"] = {
58047,
58048,
58049,
58050,
},
["Evocar Fardo do Flagelo"] = {
58051,
69690,
443886,
},
["Evocar Escudeiro"] = {
58052,
},
["Evocar Foguete Forçar Lançamento (Aliança)"] = {
58061,
},
["Evocar Foguete Forçar Lançamento (Horda)"] = {
58062,
},
["Desaparecimento da Equipe"] = {
58064,
},
["Ensopado de Marisco de Dalaran"] = {
58065,
},
["Amuleto de Jade Sangrento"] = {
58069,
},
["Círculo de Evocação"] = {
58071,
58072,
215388,
1223633,
},
["Estatueta de Mármore Faiscante"] = {
58073,
},
["Broche Solar Perverso"] = {
58074,
},
["Estatueta de Osso Intrincada"] = {
58075,
},
["Relíquia de Armadura Brilhante"] = {
58076,
},
["Antiguidade Solar Cambiante"] = {
58077,
},
["Astúcia de Kilrogg"] = {
58081,
},
["Eye of Kilrogg (DND)"] = {
58083,
},
["Vitória no Pináculo dos Cruzados"] = {
58084,
},
["Derreter Fragmentos Serrilhados"] = {
58085,
},
["Glifo de Poço das Almas"] = {
58094,
58341,
},
["Glifo de Ferida Torrente"] = {
58099,
58345,
},
["Corrente de Geist"] = {
58103,
},
["Glifo da Vitória Poderosa"] = {
58104,
58347,
},
["Poder de Shadron"] = {
58105,
},
["Forcecast: Control Lithe Stalker"] = {
58106,
},
["Cadeia do Remendeiro"] = {
58108,
},
["Cria Crédito pela Morte"] = {
58109,
},
["Pulso de Ameaça"] = {
58110,
58111,
58113,
58114,
},
["Aeronau da Coroa de Gelo – H – Ataque – 01 Verificação de Alvo"] = {
58112,
},
["Lindo Colar de Calcedônia"] = {
58115,
},
["Forçar Reação: Flagelo"] = {
58117,
},
["Revanche do Remendeiro"] = {
58118,
},
["Fim de Controle de Geist"] = {
58119,
},
["Início de Controle de Geist"] = {
58120,
},
["Evocar Espelho de Jogador"] = {
58122,
},
["Desaparecimento de Espelho de Jogador"] = {
58123,
288470,
},
["Crédito pela Morte de Mal'ganis"] = {
58124,
},
["Inscrição de Disciplina Superior"] = {
58126,
},
["Inscrição de Cunhalva"] = {
58128,
},
["Inscrição dos Reis"] = {
58129,
},
["Glifo do Lobo Espectral"] = {
58135,
58332,
},
["Fase da Usina de Carne"] = {
58139,
},
["Colar de Cristal Citrino"] = {
58141,
},
["Amuleto de Cristal de Calcedônia"] = {
58142,
},
["Anel Terrassombra"] = {
58143,
},
["Anel do Morticínio de Jade"] = {
58144,
},
["Anel da Guarda Pétrea"] = {
58145,
},
["Anel Sombraforte"] = {
58146,
},
["Anel do Poder Terreno"] = {
58147,
},
["Anel das Sombras Escarlates"] = {
58148,
},
["Anel Flaméolo"] = {
58149,
},
["Anel das Lágrimas do Norte"] = {
58150,
},
["Espreitador Ágil Subjugado"] = {
58151,
},
["Luz Profana"] = {
58153,
},
["Martelo da Injustiça"] = {
58154,
},
["Graça de Solarian"] = {
58157,
},
["O Ursol Camaleônico"] = {
58158,
},
["Marisco Jaggal"] = {
58160,
},
["Marisco Boca-grande"] = {
58165,
},
["Espólio JxJ de Invérnia - 5 Pilhas"] = {
58167,
},
["Marisco de Casca Grossa"] = {
58168,
},
["Espólio JxJ de Invérnia - 6 Pilhas"] = {
58169,
},
["Marisquinho com Cracas"] = {
58172,
},
["Espólio JxJ de Invérnia - 7 Pilhas"] = {
58174,
},
["Espólio JxJ de Invérnia - 8 Pilhas"] = {
58175,
},
["Espólio JxJ de Invérnia - 9 Pilhas"] = {
58176,
},
["Espólio JxJ de Invérnia - 10 Pilhas"] = {
58177,
},
["CSA Dummy Effect (25 yards)"] = {
58178,
},
["Crédito pela Morte de Geloworg 02"] = {
58183,
},
["Crédito pela Morte de Gigante Gélido 02"] = {
58184,
},
["Poder Transferido"] = {
58187,
58270,
},
["Geist Return Kill Credit"] = {
58190,
},
["Criar Cores do Mestre Historiador"] = {
58194,
},
["Pulso da Vigia de Gelo de Malykriss"] = {
58195,
},
["Pulso do Altar de Sacrifício Malykriss"] = {
58196,
},
["Pulso da Usina de Runas Malykriss"] = {
58197,
},
["Pulso da Forja Sangrenta Malykriss"] = {
58198,
},
["Corrente de Ferro"] = {
58203,
},
["VO de Intro de LK"] = {
58204,
58205,
},
["Aura de Arrastar Bomba do Flagelo"] = {
58206,
},
["Bloqueador VO do Lich Rei"] = {
58207,
},
["LichReiCdM001"] = {
58208,
},
["LichReiCdM002"] = {
58209,
},
["LichReiCdM003"] = {
58210,
},
["LichReiCdM004"] = {
58211,
},
["LichReiCdM005"] = {
58212,
},
["LichReiCdM006"] = {
58213,
},
["LichReiCdM007"] = {
58214,
},
["LichReiCdM008"] = {
58215,
},
["LichReiCdM009"] = {
58216,
},
["LichReiCdM0010"] = {
58217,
},
["LichReiCdM0011"] = {
58218,
},
["LichReiCdM0012"] = {
58219,
},
["LichReiCdM0013"] = {
58220,
},
["LichReiCdM0014"] = {
58221,
},
["LichReiCdM0015"] = {
58222,
},
["LichReiCdM0016"] = {
58223,
},
["Criar Tabardo do Explorador"] = {
58224,
},
["Scourge Bomb Trigger"] = {
58225,
},
["Aura de Bomba do Flagelo"] = {
58226,
},
["Criar Tabardo da Força Bruta"] = {
58230,
},
["Abominação Explosiva"] = {
58231,
},
["Vingança Alada"] = {
58244,
},
["Fogo dos Céus"] = {
58247,
115995,
357797,
359020,
359027,
359031,
453030,
},
["Lobo Espectral"] = {
58261,
92232,
160942,
173883,
173891,
174572,
},
["Sifão de Magia"] = {
58268,
},
["Forma de Pedra de Crioderma"] = {
58269,
},
["Poço das Almas"] = {
58275,
68820,
68853,
68854,
68863,
154507,
154509,
154510,
158798,
167291,
167296,
167305,
182149,
195092,
206507,
206939,
208536,
208803,
227719,
296956,
296961,
308427,
335542,
1250543,
1250544,
1250545,
1250969,
1250980,
1251600,
},
["Vitória Potente"] = {
58281,
},
["Arremessar"] = {
58282,
81020,
82617,
83368,
83386,
85257,
91314,
162083,
222012,
246458,
246621,
284950,
285166,
285186,
285759,
285880,
287034,
287036,
288320,
288321,
288969,
289084,
289129,
289139,
289252,
289255,
289291,
289365,
289370,
291514,
291624,
291784,
291786,
295851,
298979,
307894,
307895,
308175,
314492,
323682,
324059,
324070,
324357,
357187,
357198,
384498,
384503,
472466,
472468,
1268870,
1275632,
1282221,
1282223,
1304841,
1304859,
1304920,
1304926,
1304931,
1304932,
1304933,
1305115,
},
["Explosão de Gárgula"] = {
58285,
186068,
},
["Glifo do Ursol Camaleônico"] = {
58287,
107059,
},
["Ruptura do Escudo"] = {
58291,
},
["Aeronau da Coroa de Gelo – H – Proteger Aura do Lançador"] = {
58292,
},
["Voo – Para Aeronau da Coroa de Gelo (A) – Forçar Lançamento – Evocar Veículo"] = {
58349,
},
["Para Aeronau da Coroa de Gelo (N) – Forçar Resposta – Saudação (1. Alvo)"] = {
58350,
},
["Voo – Para Aeronau da Coroa de Gelo (H) – Forçar Lançamento – Evocar Veículo"] = {
58352,
},
["Capítulo V"] = {
58354,
},
["A vingança da banshee: Evoque Lady Noctibosque"] = {
58359,
},
["Morto Recentemente"] = {
58371,
},
["Apagador do Glifo de Pat"] = {
58401,
},
["Hateful Strike"] = {
58412,
},
["Crédito de Retalhoso"] = {
58416,
},
["Portal para Orgrimmar"] = {
58418,
58419,
59064,
60900,
60901,
60904,
332477,
349553,
370494,
393379,
1279697,
1282338,
},
["Portal para Ventobravo"] = {
58420,
58421,
59065,
60898,
332489,
370479,
393380,
412891,
433013,
467278,
467279,
},
["Golpes Implacáveis"] = {
58423,
98440,
373923,
1265787,
1265794,
1265795,
},
["Morticínio"] = {
58426,
58427,
},
["Estado Visual de Shandaral"] = {
58429,
},
["Cerveja Descerredonda"] = {
58441,
},
["Cerveja Clara Carbonatada"] = {
58442,
58443,
},
["Cerveja de Aveia Dente de Worg"] = {
58444,
58445,
},
["Cerveja \"Bafo de Dragão\""] = {
58446,
58447,
58454,
},
["Banquete Gigantesco"] = {
58465,
58466,
58527,
},
["Muitíssimo Bem Alimentado"] = {
58468,
},
["Potencialização Arcana"] = {
58469,
220094,
263941,
276741,
290532,
290579,
298375,
382554,
382558,
382591,
474407,
1254550,
},
["Lampejo Tático"] = {
58470,
69584,
},
["Pergaminho de Agilidade"] = {
58472,
},
["Pergaminho de Agilidade II"] = {
58473,
},
["Banquete Pequeno"] = {
58474,
58475,
58528,
},
["Pergaminho de Agilidade III"] = {
58476,
},
["Pergaminho de Agilidade IV"] = {
58478,
},
["Quase Bem Alimentado"] = {
58479,
},
["Pergaminho de Agilidade V"] = {
58480,
},
["Pergaminho de Agilidade VI"] = {
58481,
},
["Pergaminho de Agilidade VII"] = {
58482,
},
["Pergaminho de Agilidade VIII"] = {
58483,
},
["Pergaminho de Força"] = {
58484,
},
["Pergaminho de Força II"] = {
58485,
},
["Pergaminho de Força III"] = {
58486,
},
["Pergaminho de Força IV"] = {
58487,
},
["Pergaminho de Força V"] = {
58488,
},
["Pergaminho de Força VI"] = {
58489,
},
["Pergaminho de Força VII"] = {
58490,
},
["Pergaminho de Força VIII"] = {
58491,
},
["Anel de Titânio Selvagem"] = {
58492,
},
["Moicanomorfose!"] = {
58493,
69285,
},
["Derrota em Invérnia"] = {
58494,
},
["Triste"] = {
58496,
125036,
125258,
226032,
},
["Tocando o Tambor de Heb'Jin"] = {
58498,
},
["Feliz"] = {
58499,
438543,
439953,
},
["Furioso"] = {
58500,
100527,
103846,
118429,
118433,
123936,
156720,
160248,
288015,
1266326,
},
["Frasco da Bota de Ferro"] = {
58501,
},
["Amedrontado"] = {
58502,
120065,
209128,
218958,
240028,
276948,
294404,
294931,
294933,
389099,
410289,
1246711,
1256201,
1271282,
1271286,
},
["Golpe Agonizante"] = {
58504,
},
["Elo de Titânio Selvagem"] = {
58507,
},
["Revés Lateral"] = {
58508,
},
["Jogar Maçã Podre"] = {
58509,
135445,
},
["Impedância Mágica"] = {
58510,
},
["Aroma de Maçã Podre"] = {
58511,
},
["Bolinho Saboroso"] = {
58512,
},
["Jogar Banana Podre"] = {
58513,
135447,
},
["Aroma de Banana Podre"] = {
58514,
},
["Crédito pela Morte de Braseiro Ahn'kahet"] = {
58518,
},
["Mamute da Semana Passada"] = {
58521,
},
["Efeito de Braseiro Ahn'kahet"] = {
58522,
},
["Mariscos Ruins"] = {
58523,
194983,
195040,
},
["Controlar Vigia Eidolon"] = {
58524,
},
["Arenque Assombrado"] = {
58525,
},
["Prisão Lazúli"] = {
58526,
},
["Retornar para Ventobravo"] = {
58530,
},
["Return to Stormwind"] = {
58533,
},
["Congelamento Profundo"] = {
58534,
60511,
61224,
70380,
70381,
73986,
79130,
79465,
81429,
82107,
82140,
88000,
162614,
176278,
247680,
247683,
247684,
247685,
336977,
341936,
341937,
354629,
354631,
354635,
354638,
354639,
361158,
373931,
373934,
389492,
389587,
389762,
390258,
390322,
391026,
391035,
391068,
},
["Cadáver do Vigia"] = {
58539,
},
["Prisão Eidolon"] = {
58540,
},
["Salto de Fase"] = {
58541,
},
["Deslocar Fase"] = {
58543,
},
["Marcador do Ovo"] = {
58547,
},
["Etéreo"] = {
58548,
163671,
265591,
384443,
411201,
},
["Retornar para Orgrimmar"] = {
58551,
60699,
},
["Return to Orgrimmar"] = {
58552,
},
["Honorável"] = {
58553,
},
["Lok-Regar"] = {
58554,
},
["Grande Honra"] = {
58555,
},
["Honra Superior"] = {
58556,
},
["Honra Máxima"] = {
58557,
},
["Lok-Narash!"] = {
58558,
460558,
},
["Lok'tar"] = {
58559,
},
["Lok'tar ogar!"] = {
58560,
},
["Desensoberbecedor"] = {
58561,
},
["Alimentar Cão Pestilento Faminto"] = {
58562,
},
["Assassinar Vigia Inquieto"] = {
58563,
},
["Feed Hungering Plaguehound Credit"] = {
58564,
},
["Tomo Místico"] = {
58565,
},
["Lançamento Forçado de Evocar Esqueleto Incandescente"] = {
58566,
},
["Esqueleto Incandescente"] = {
58569,
},
["Magia Atraída"] = {
58592,
},
["Verificação de Esqueleto"] = {
58593,
},
["Mestre de Verificação de Esqueletos"] = {
58594,
},
["Explosão da Abominação"] = {
58596,
},
["Crédito da Abom"] = {
58599,
},
["Área de voo restrita"] = {
58600,
83100,
91604,
},
["Remover Auras de Voo"] = {
58601,
},
["Gatilho de Crédito de Abom para Mestre"] = {
58602,
},
["Draco Etéreo Brutal"] = {
58615,
},
["Glifo de Correntes de Gelo"] = {
58621,
},
["Teleporte para o Lago de Invérnia"] = {
58622,
58632,
58633,
58681,
59096,
},
["Rejuvenescimento Corrompido"] = {
58624,
},
["Tocha do Olakin"] = {
58641,
444035,
444036,
},
["Glifo de Viveiro Profano"] = {
58642,
},
["Evocar Bola da Sentinela do Caos"] = {
58650,
},
["Banir Cristal do Flagelo"] = {
58658,
},
["Gatilho de Banir Cristal de Flagelo"] = {
58662,
},
["Fim de Controle de Vulto"] = {
58664,
},
["Forcecast: Control Eidolon Watcher"] = {
58665,
},
["Maldição Meridional"] = {
58667,
},
["Transformação de Cyanigosa"] = {
58668,
},
["Feed Hungering Plaguehound Credit Trigger"] = {
58674,
},
["Estilhaços Rochosos"] = {
58678,
58689,
58692,
58695,
58696,
58941,
60883,
60884,
86771,
393306,
458672,
458673,
},
["Efeito de Chocar Ovos"] = {
58685,
59190,
},
["Energia Incontrolável"] = {
58688,
59281,
229571,
232687,
382630,
383685,
383687,
388951,
},
["Grifo de Ataque Descarnado Possuído"] = {
58698,
},
["Geist"] = {
58707,
219157,
219158,
219160,
},
["Visual do Escudo"] = {
58712,
94588,
},
["Viveiro Profano"] = {
58723,
},
["Imunidade Espiritual"] = {
58729,
95332,
},
["Fingir de Morto Permanente (Pularfim de Congelar)"] = {
58768,
},
["Bacanérrimo"] = {
58783,
},
["Fingir de Morto Permanente (Anim de Afogado)"] = {
58806,
},
["Aura Carniçal"] = {
58812,
},
["Órfão Fora"] = {
58818,
},
["Evocar Dragonete Crepuscular de Sartharion"] = {
58826,
},
["Herdar Lista de Ameaça do Mestre"] = {
58838,
},
["Canal de Destruir Plataforma"] = {
58842,
},
["Maldição da Carne Retorcida"] = {
58845,
},
["Raio do Sectário Verde"] = {
58847,
327279,
},
["Reanimar Cruzado Olakin"] = {
58856,
},
["Aeronau da Coroa de Gelo – A – Proteger Aura do Lançador"] = {
58860,
},
["Mudança de Fase 2: Malykriss"] = {
58863,
},
["Mudança de Fase 1: Malykriss"] = {
58865,
},
["Mudança de Fase 2: Cidadela da Coroa de Gelo"] = {
58866,
},
["Salto do Espírito"] = {
58867,
385412,
385434,
385825,
},
["Poção de Mana Infinita"] = {
58868,
},
["Mudança de Fase 1: Pedreira dos Lamentos"] = {
58869,
},
["Poção de Cura Infinita"] = {
58871,
},
["Andar Espiritual"] = {
58875,
58876,
90328,
273062,
273719,
296637,
441574,
441576,
441577,
441578,
1288761,
1288764,
1292540,
1310216,
1316746,
},
["Caçada Espiritual"] = {
58877,
58879,
},
["Irritar o Inimigo, Longe"] = {
58895,
},
["Temporizador de Irritar o Inimigo, Longe"] = {
58897,
},
["Lágrimas da Angústia"] = {
58901,
58904,
},
["Ecos do Passado"] = {
58902,
61623,
61624,
1263572,
},
["Batida Assaltante"] = {
58905,
},
["Criatura – Sussurro de Yogg-Saron"] = {
58906,
58908,
58909,
58910,
},
["O Líder Pródigo"] = {
58911,
},
["Tormenta da Morte"] = {
58912,
330597,
330605,
330606,
342939,
342941,
342949,
347858,
360707,
360708,
360709,
},
["Cutilada da Alma"] = {
58913,
179406,
195574,
223630,
228477,
228478,
247410,
321021,
387502,
1303106,
},
["Dádiva do Lich Rei"] = {
58915,
58916,
},
["Consumir Lacaios"] = {
58917,
58919,
},
["Detecção de Invisibilidade Após o Portão da Ira"] = {
58918,
59068,
},
["Aura de Missão da Horda"] = {
58922,
},
["Usar Chave de Boca"] = {
58925,
171989,
},
["Cosmético – Estado 02 Personalizado (Próprio)"] = {
58930,
},
["Após Fase do Portão da Ira"] = {
58932,
},
["Tem Todo o Conjunto de Solstício"] = {
58933,
},
["Desaparecimento de NPC Moribundo"] = {
58935,
},
["Evocar Dárion Mograine"] = {
58939,
221764,
325165,
325166,
},
["Ginga Vodu"] = {
58943,
},
["Boneco de Ódio"] = {
58945,
},
["Aura de Ódio"] = {
58946,
},
["Montar Morbidus"] = {
58949,
},
["Anel de Titânio Guardafria"] = {
58954,
},
["Aura de Missão da Aliança"] = {
58955,
},
["Presença do Mestre"] = {
58958,
},
["Desaparecimento de Soldado Moribundo"] = {
58959,
},
["Salto Esmagador"] = {
58960,
58963,
58974,
60894,
60895,
68506,
68507,
68508,
108474,
108479,
117623,
117632,
126323,
126329,
126334,
135003,
135005,
135006,
150745,
150746,
150751,
150818,
151270,
151809,
151811,
152176,
154889,
154891,
158502,
158811,
158812,
164817,
164818,
164819,
175450,
175451,
183700,
202910,
202934,
203945,
203946,
203947,
211953,
211957,
211964,
257662,
257679,
257688,
263043,
263046,
278703,
278705,
279847,
284719,
284725,
284730,
340305,
340310,
340311,
378222,
378223,
397897,
397898,
397903,
448863,
448864,
448865,
458676,
458677,
458679,
470727,
470756,
1266181,
1266183,
1279156,
1279158,
1306166,
1306168,
1306177,
1315571,
1315572,
},
["Evocar Cavaleiro da Morte Adepto"] = {
58962,
232724,
232725,
},
["Nuvem Sufocante"] = {
58965,
61672,
204707,
204708,
222189,
222190,
222193,
458678,
459545,
},
["Batida Assaltante, Arremessar Machado Desarmar"] = {
58976,
},
["Grande Urso da Blizzard"] = {
58983,
58997,
58999,
},
["Fusão Sombria"] = {
58984,
59646,
59721,
59722,
62196,
62199,
101675,
133929,
135201,
185087,
277806,
280643,
1281123,
1281131,
1281194,
},
["Transformação de Crona"] = {
58986,
374053,
374058,
374061,
},
["Crédito por Matar Infante Descarnado"] = {
58987,
},
["Base de Crédito por Matar Infante Descarnado"] = {
58988,
},
["Forçar Lançamento de Líder Pródigo"] = {
58989,
},
["Cadáver Explosivo"] = {
58995,
},
["Desaparecimento Sobre a Água (NYI)"] = {
58998,
},
["Rasgar Garganta"] = {
59008,
},
["Evocar Dummy"] = {
59036,
},
["A Soma é Maior do que as Partes: Animação de Congelamento de Nergeld"] = {
59037,
},
["O Campeão Escolhido"] = {
59041,
},
["Elixir de Ira Diluído"] = {
59042,
},
["A Noite Mais Escura"] = {
59043,
95678,
127890,
},
["Cosmético – Raio da Árvore de Canto Cristalino"] = {
59044,
},
["Pilotar Bombardeiro"] = {
59050,
312163,
},
["Bombardeiro Aparecendo"] = {
59051,
},
["Geada"] = {
59052,
59057,
300701,
415645,
422856,
1262754,
},
["Lançar Bomba"] = {
59059,
84467,
84468,
273204,
275557,
282730,
282731,
286616,
286617,
},
["Assento de Apoio"] = {
59060,
},
["Carregar Escudo"] = {
59061,
263076,
390590,
},
["WGH Phase"] = {
59062,
},
["Elixir de Poder Mágico Diluído"] = {
59066,
},
["Cosmético – Canal de Moldamana Lazúli"] = {
59069,
},
["Elixir Nublacuca Diluído"] = {
59070,
},
["Phase - Quest Zone-Specific 01"] = {
59073,
},
["Phase - Quest Zone-Specific 02"] = {
59074,
78644,
},
["Scourge Bomb Dragging Trigger"] = {
59075,
},
["Aura de Arrastar Bomba do Flagelo Desligada"] = {
59076,
},
["Explosão da Bomba do Flagelo"] = {
59078,
},
["Visual de Explosão de Destruir Plataforma"] = {
59084,
},
["Aderência em Arco"] = {
59085,
59086,
59097,
217725,
413818,
},
["Phase - Quest Zone-Specific 03"] = {
59087,
},
["Biscoito do Ajudante Feliz"] = {
59090,
},
["Montar Fantasa"] = {
59091,
},
["Scourge Bomb Kill Credit"] = {
59098,
},
["Evento de Destruir Plataforma"] = {
59099,
},
["Mordida de Mana"] = {
59105,
},
["Crédito do Remendeiro"] = {
59115,
},
["Crédito de Morte em Batalha do Flagelo"] = {
59120,
},
["Scourge Fight Kill Credit Dummy"] = {
59121,
},
["Cosmético – Atordoar + Imune Permanente (Congelar Anim)"] = {
59123,
},
["Vínculos Cristalinos"] = {
59124,
},
["Scourge Fight Kill Credit For Real"] = {
59129,
},
["Gargoyle Kill Credit"] = {
59132,
},
["Torre Danificada"] = {
59135,
},
["Gargoyle Kill Credit For Real"] = {
59137,
},
["Arremessar Arma"] = {
59138,
135676,
135691,
135878,
138775,
138785,
138793,
138993,
138996,
138999,
139000,
166081,
1263448,
},
["Atacante da Abóbada das Sombras Repulsão Autoatordoamento"] = {
59145,
},
["Atacante Arremessa em MIM"] = {
59150,
},
["Bombardeiro da Coroa de Gelo, Visão Distante"] = {
59184,
},
["Bombardeiro da Coroa de Gelo, Requerer Vínculo de Visão"] = {
59185,
},
["Trocar Assentos"] = {
59186,
229451,
229454,
229455,
229456,
},
["Forcecast: See Quest Invis 1"] = {
59187,
},
["+1000 Pesca"] = {
59188,
170052,
},
["Majestoso"] = {
59191,
},
["Baía dos Bombardeiros"] = {
59194,
},
["Torreta Antiaérea"] = {
59196,
},
["Recompensa de Construção Danificada"] = {
59201,
},
["Esperto"] = {
59202,
},
["Construção Intacta Defendida"] = {
59203,
},
["Essência Voraz do Deus Antigo"] = {
59206,
},
["Enraivecido"] = {
59208,
114582,
142708,
155628,
155633,
161601,
165657,
169303,
173950,
208829,
1235790,
},
["Cadáver Ardente"] = {
59216,
151808,
},
["Poder da Montanha"] = {
59224,
393041,
},
["Acabe com ele"] = {
59226,
},
["Forçar Lançamento: Acabe com ele"] = {
59235,
},
["Nuvem Empesteada"] = {
59236,
59238,
287214,
287215,
},
["Rato Gigante de Esgoto"] = {
59250,
},
["Barril Empesteado"] = {
59284,
247425,
247426,
251816,
255844,
262206,
284897,
284898,
286732,
286733,
286736,
286741,
287720,
287721,
287724,
287733,
288521,
288523,
315070,
315072,
315073,
315074,
},
["Escudo Infraverde"] = {
59288,
},
["Escudo da Aeronau Recentemente Atingido"] = {
59290,
},
["Congelar Anim Soldado Falso"] = {
59292,
},
["Queda Rápida"] = {
59293,
},
["Script de Queda Rápida"] = {
59294,
},
["Ejetar!"] = {
59299,
74153,
75572,
102212,
102551,
280602,
387989,
471468,
1304110,
},
["Evocar Serpe Gélida"] = {
59303,
},
["Teleport Violet Citadel Spire Up - Northrend"] = {
59314,
},
["Teleport Violet Citadel Spire Down - Northrend"] = {
59316,
},
["Teleportar"] = {
59317,
172323,
237355,
241307,
241472,
246030,
246472,
247130,
247131,
247147,
248045,
248046,
248989,
249103,
249104,
249116,
250721,
251970,
252067,
282334,
284224,
289222,
289240,
289242,
289243,
289321,
289325,
290336,
290359,
290858,
291771,
294742,
1226652,
1226657,
1258106,
1261436,
1261440,
1261449,
1261664,
1265470,
1269967,
1272128,
1272372,
1275636,
1275648,
1277159,
1277564,
1277635,
1277687,
1279110,
1279447,
1281988,
},
["Agarrar Soldado Falso"] = {
59318,
},
["Cavalgar Serpe Gélida"] = {
59319,
},
["Teleporte do Esgoto 01"] = {
59324,
},
["Forcecast Summon Assault Grypgon"] = {
59325,
},
["Crédito por Matar Soldado Falso"] = {
59329,
},
["Explodir Serpe Gélida"] = {
59335,
},
["Sincronizar Navio com Assentos"] = {
59341,
},
["Danificar Aeronau"] = {
59342,
},
["Vexame"] = {
59345,
},
["Script de Fim de Controle de Vulto"] = {
59361,
},
["Script de Fim de Controle de Geist"] = {
59373,
},
["Destruição de Mana"] = {
59374,
},
["Ping Explosion Bunny"] = {
59375,
},
["Estilhaço de Ossos"] = {
59378,
228833,
303678,
},
["Distorção Planar"] = {
59379,
59380,
},
["Explosão na Caverna"] = {
59383,
77417,
},
["Certificado de Propriedade"] = {
59385,
59387,
},
["Como coletar tecidos"] = {
59390,
59423,
},
["Fogo Supressivo"] = {
59391,
61103,
160681,
160683,
160684,
160685,
161220,
},
["Batida de Coração do Guardião Gelonato"] = {
59393,
},
["Gancho da Abominação"] = {
59395,
224806,
289570,
},
["Coroa de Gelo - Mundéu"] = {
59396,
},
["Forçar Lançamento de Mundéu"] = {
59398,
},
["Teleporte do Esgoto 02"] = {
59399,
},
["Teleporte do Esgoto 03"] = {
59400,
},
["Teleporte do Esgoto 04"] = {
59401,
},
["Teleporte do Esgoto"] = {
59402,
},
["Chave-mestra de Titânio"] = {
59403,
59406,
},
["Chave-mestra de Cobalto"] = {
59404,
59405,
},
["Sombras na Escuridão"] = {
59407,
59408,
},
["Controle de Danos"] = {
59411,
205932,
},
["Marcador de Fase do Voo de Brann"] = {
59412,
},
["Aura da Onda de Choque Pulsante"] = {
59414,
},
["Chamado do Raptor"] = {
59416,
98280,
98281,
},
["Poder de Varimatras"] = {
59424,
},
["Cinto Brilhante de Saronita"] = {
59436,
},
["Braçadeiras Brilhantes de Saronita"] = {
59438,
},
["Portal para Cidade Baixa"] = {
59439,
59448,
60940,
60941,
},
["Brafoneiras Brilhantes de Saronita"] = {
59440,
},
["Elmo Brilhante de Saronita"] = {
59441,
},
["Lâmina Enfeitiçada de Saronita"] = {
59442,
},
["Munição de Bomba"] = {
59443,
},
["Putriss C_C_O"] = {
59447,
},
["Potencialização Empesteada"] = {
59449,
},
["Aura de Tesla de Putriss"] = {
59456,
59457,
},
["Munição de Torreta"] = {
59458,
},
["Arremessar Barril Empesteado"] = {
59460,
},
["Encharcado em Mojo"] = {
59461,
},
["Abominação Desperta"] = {
59462,
},
["Quebrar Vínculos"] = {
59463,
},
["Raiva da Linhagem"] = {
59465,
},
["Tomo da Aurora"] = {
59475,
},
["Livro de Sobrevivência"] = {
59478,
},
["Tarô Estranho"] = {
59480,
},
["Alerta da Aura Necrótica"] = {
59481,
},
["Tomo dos Reis"] = {
59484,
},
["Guia Real de Rotas de Fuga"] = {
59486,
},
["Tarô Arcano"] = {
59487,
},
["Guia do Engolidor de Fogo"] = {
59489,
},
["Livro de Estrelas"] = {
59490,
},
["Tarô Sombrio"] = {
59491,
},
["Tomo Tempestuoso"] = {
59493,
},
["Manual das Nuvens"] = {
59494,
},
["Tomo do Fogo do Inferno"] = {
59495,
},
["Livro de Truques Espertos"] = {
59496,
},
["Tomo Encapado com Ferro"] = {
59497,
},
["Faces da Perdição"] = {
59498,
},
["Carta de Negraluna"] = {
59502,
},
["Carta de Negraluna Maior"] = {
59503,
},
["Carta de Negraluna do Norte"] = {
59504,
},
["Vanguarda Heroica"] = {
59506,
60966,
},
["Guincho dos Altaneiros"] = {
59514,
70512,
101412,
},
["Borrifo"] = {
59516,
78542,
96124,
107030,
114066,
116004,
133825,
141357,
160802,
171394,
175310,
180070,
180136,
180137,
180138,
180215,
180216,
180217,
181091,
181092,
181093,
181202,
181203,
181204,
185692,
185693,
185694,
185695,
190021,
190022,
207667,
216118,
222475,
241393,
241394,
247834,
247838,
247839,
265326,
277407,
277448,
284215,
299792,
326672,
378979,
391230,
397886,
417843,
441256,
441259,
453100,
},
["Ignorar Efeitos de Absorção das Escolas de Sombra/Natureza"] = {
59531,
},
["Abandonar Passageiros quando Polimorfo"] = {
59532,
},
["Filtro de Tela de Naz'anak"] = {
59533,
},
["Efeito da Vanguarda Heroica"] = {
59534,
60967,
},
["Transport Ship UD FX"] = {
59546,
},
["Visual do Redemoinho"] = {
59551,
},
["Evocar Aeronau"] = {
59552,
59780,
},
["Solicitar Aeronau"] = {
59554,
59781,
},
["Cancelar Imunidade a Tontear"] = {
59556,
},
["Cura Periódica do Cataplasma Terreno"] = {
59557,
},
["Evocar Aeronau, Recarga"] = {
59558,
},
["Cosmético – Bolhas de Respiração"] = {
59562,
},
["Aguardando Bombardeiro"] = {
59563,
59779,
},
["Evocar Abominação Reanimada"] = {
59565,
},
["Draco Lazúli"] = {
59567,
},
["Draco Azul"] = {
59568,
},
["Draco Bronze"] = {
59569,
246836,
},
["Draco Vermelho"] = {
59570,
},
["Draco do Crepúsculo"] = {
59571,
},
["Urso Polar Preto"] = {
59572,
},
["Urso Polar Marrom"] = {
59573,
},
["Cinto de Gelo Selvagem"] = {
59582,
},
["Braçadeiras de Gelo Selvagem"] = {
59583,
},
["Omoplatas de Gelo Selvagem"] = {
59584,
},
["Botas de Gelo Selvagem"] = {
59585,
},
["Luvas de Gelo Selvagem"] = {
59586,
},
["Veste de Gelo Selvagem"] = {
59587,
},
["Perneiras de Gelo Selvagem"] = {
59588,
},
["Capucho de Gelo Selvagem"] = {
59589,
},
["Designar Crédito pela Morte de Carniçal ao Mestre"] = {
59590,
},
["Entrar no Saltotron de Chave-de-fenda"] = {
59592,
},
["Saltotron de Chave-de-fenda"] = {
59593,
},
["Bombardeiro da Coroa de Gelo – Bindsight, Abrindo"] = {
59595,
},
["Foguete Antiaéreo"] = {
59622,
59624,
60287,
61496,
62359,
62363,
64979,
88669,
92443,
459838,
},
["Míssil Antiaéreo com Gatilho"] = {
59623,
62362,
},
["Magia Negra"] = {
59625,
59626,
59630,
334773,
},
["Fúria das Marés"] = {
59629,
59631,
},
["Elixir dos Esgotos"] = {
59640,
59645,
59831,
59843,
},
["O Rei da Montanha: Estado do Estandarte de Batalha da Horda"] = {
59642,
},
["Fincar Estandarte de Batalha da Horda"] = {
59643,
},
["Criar Fluido Espinal Pustulento"] = {
59648,
},
["Bombardeiro da Coroa de Gelo – Bunny do Domo de Camuflagem"] = {
59649,
},
["Draco Preto"] = {
59650,
},
["Visão Infraverde"] = {
59651,
61352,
},
["Dentro do Domo de Ocultação"] = {
59652,
},
["Entrar no Saltotron de Tonico Pipoco"] = {
59654,
},
["Neutralizar Praga"] = {
59655,
},
["Saltotron de Tonico Pipoco"] = {
59656,
},
["Bravura Argêntea"] = {
59657,
},
["Heroísmo Argênteo"] = {
59658,
},
["Dose Neutralizadora Aplicada"] = {
59659,
},
["Dentro do Domo de Ocultação, Individual"] = {
59660,
},
["Raio Roxo da Coroa de Gelo"] = {
59661,
326893,
},
["Potencialização de Criomortis"] = {
59663,
},
["Fora de Ymarheim!"] = {
59664,
},
["Aparecimento do Vórtice"] = {
59670,
},
["Resíduo do Nexus"] = {
59675,
},
["Resíduo da Escuridão"] = {
59676,
},
["Alliance Ground Troop Kill Credit"] = {
59677,
},
["Bomba Relógio Armada"] = {
59686,
60227,
79726,
79727,
141600,
141601,
141602,
141604,
},
["Spawn See Inviso Bunny"] = {
59693,
},
["Raiva Profana"] = {
59694,
69053,
},
["Cloak Dome NPCs Become Visible"] = {
59704,
},
["Cloak Dome Inviso Bunny Logic"] = {
59714,
},
["Armadilha de Entrar no Domo de Camuflagem"] = {
59718,
},
["Tristeza da Despedida"] = {
59723,
},
["Demolidor Reformado"] = {
59724,
},
["Crédito de Recuperar Dados"] = {
59728,
},
["Ovo Corrompido"] = {
59729,
326910,
},
["Abalroar"] = {
59730,
60206,
61757,
73740,
213805,
},
["+13 Pesca"] = {
59731,
},
["Velocidade Dupla"] = {
59737,
},
["Cloak Dome NPCs Become Visible Effect"] = {
59749,
},
["Aguilhão Terrestre"] = {
59750,
75339,
76603,
77975,
80117,
81361,
89398,
90302,
90625,
94974,
95729,
142481,
160165,
160166,
167055,
167056,
213509,
248360,
248361,
257192,
257193,
257195,
261673,
270431,
275184,
275188,
275194,
275242,
275822,
275823,
302277,
302278,
302281,
364023,
375411,
393458,
394978,
394980,
394981,
394986,
457336,
1261264,
1284020,
},
["Evocar Dragonete do Flagelo"] = {
59751,
},
["Desejo de Sobreviver"] = {
59752,
188683,
295164,
295309,
295339,
295343,
295349,
295353,
299989,
299991,
312920,
312922,
},
["Transfusão Rúnica"] = {
59754,
194679,
208339,
},
["Fúria dos Feralma"] = {
59755,
59818,
59821,
},
["Canto de Sylvana"] = {
59756,
85874,
},
["Estatueta - Caranguejo Monarca"] = {
59757,
},
["Estatueta – Caranguejo Monarca"] = {
59759,
},
["Teleporte – Cemitério da Fortaleza."] = {
59760,
},
["Teleporte – Ringue Enterrado"] = {
59762,
},
["Teleporte – Templo Partido"] = {
59763,
},
["Horde Ground Troop Kill Credit"] = {
59764,
},
["Teleporte – Local de Pouso da Horda"] = {
59765,
},
["Teleporte – Cemitério da Fábrica do Parque Oeste"] = {
59766,
},
["Teleporte – Cemitério da Fábrica Fagulheste"] = {
59767,
},
["Teleporte: Local de Pouso da Aliança"] = {
59769,
},
["Inscrição de Triunfo"] = {
59771,
},
["Inscrição de Dominância"] = {
59773,
},
["Supremacia do Oráculo"] = {
59776,
},
["Arcano do Triunfo"] = {
59777,
},
["Arcano de Dominância"] = {
59778,
59784,
},
["Evocar Efeito de Pedra"] = {
59782,
},
["Furapeito"] = {
59783,
59790,
59792,
84182,
},
["Mamute de Guerra Preto"] = {
59785,
59788,
},
["Abluções do Oráculo"] = {
59787,
59789,
},
["Mamute Lanoso"] = {
59791,
59793,
},
["Mamute do Gelo"] = {
59797,
59799,
},
["Grande Mamute do Gelo"] = {
59802,
59804,
61469,
61470,
},
["Abluções"] = {
59812,
59813,
96370,
},
["Ablução"] = {
59814,
59815,
},
["Golpe Vital Removido"] = {
59816,
},
["Drenado"] = {
59820,
89350,
146639,
225247,
246046,
247785,
248941,
253552,
291530,
293028,
294980,
302333,
319735,
321355,
323878,
324004,
325448,
329307,
338215,
352911,
360931,
429843,
1237046,
1238013,
1244463,
1268827,
1269141,
},
["Lâmina Cruel"] = {
59830,
182395,
258978,
},
["Enganchado"] = {
59832,
236145,
269032,
},
["Caminho do Ciclone"] = {
59838,
59892,
},
["Bunny do Domo de Camuflagem Visual"] = {
59862,
},
["Pontos de Honra +25"] = {
59869,
},
["Summon PC Bunny"] = {
59871,
},
["Bônus de Temporizador de Eventos"] = {
59872,
},
["Bônus de Temporizador Fluido"] = {
59873,
},
["Evento de Caldeirão Falhou"] = {
59874,
},
["Evento de Caldeirão Completo"] = {
59875,
},
["Player Summon Bunny"] = {
59877,
},
["Carga de Supressão"] = {
59880,
},
["Jogar Lança"] = {
59894,
137673,
243554,
268378,
268794,
268795,
},
["Clamor do Ar"] = {
59898,
89630,
},
["Efeito de Portal: Cavernas do Tempo"] = {
59901,
282905,
},
["Mão Veloz da Justiça"] = {
59906,
59913,
},
["Visual do Marcador da Lâmina de Ébano"] = {
59908,
},
["Evocar Lacaios"] = {
59910,
87366,
87367,
165583,
165584,
165585,
165587,
165589,
165591,
356106,
1277644,
1277691,
1277692,
1277754,
1277756,
1277770,
},
["Olho Penetrante da Fera"] = {
59914,
59915,
},
["Evocar Transporte da Horda"] = {
59918,
},
["Marcador da Lâmina de Ébano Periódico"] = {
59919,
},
["Evocar Barricada A"] = {
59922,
},
["Evocar Barricada B"] = {
59923,
},
["Evocar Barricada C"] = {
59924,
},
["Construir Barricada"] = {
59925,
372742,
},
["Couro Boreano"] = {
59926,
64661,
},
["Inscrição da Tempestade"] = {
59927,
},
["Inscrição do Rochedo"] = {
59928,
},
["Inscrição do Machado"] = {
59929,
},
["Inscrição do Pináculo"] = {
59932,
},
["Inscrição Maior do Machado"] = {
59934,
},
["Evocar Troll Fétido"] = {
59935,
59938,
59939,
59940,
59943,
},
["Inscrição Maior do Rochedo"] = {
59936,
},
["Inscrição Maior da Tempestade"] = {
59937,
},
["Inscrição Maior do Pináculo"] = {
59941,
},
["Portador do Estandarte do Flagelo"] = {
59942,
},
["Arcano da Alma Gélida"] = {
59944,
},
["Arcano de Proteção Tóxica"] = {
59945,
},
["Arcano da Sombra Fugitiva"] = {
59946,
},
["Arcano da Lua Eclipsada"] = {
59947,
},
["Arcano da Alma das Chamas"] = {
59948,
},
["Verificar Cores dos Dracos"] = {
59949,
},
["Truque Mental: Correntes - Mão Esquerda"] = {
59951,
},
["Truque Mental: Correntes - Mão Direita"] = {
59952,
},
["Baralho de Magos"] = {
59953,
59956,
59957,
59958,
59959,
92243,
},
["Arcano do Tormento"] = {
59954,
},
["Arcano do Impávido Protetor"] = {
59955,
},
["Arcano de Recomposição Beatífica"] = {
59960,
},
["Protodraco Vermelho"] = {
59961,
},
["Baralho de Demônios"] = {
59962,
59964,
59966,
59967,
59968,
92244,
},
["Arcano de Mistérios Flamejantes"] = {
59970,
},
["Protodraco Negro"] = {
59976,
},
["Horde Air Dropoff Kill Credit"] = {
59977,
},
["As Escolas de Magia Arcana - Maestria"] = {
59983,
},
["Protodraco Azul"] = {
59996,
},
["Protodraco Perdido no Tempo"] = {
60002,
},
["Protodraco Pestilento"] = {
60021,
},
["Eliminar Puntura"] = {
60022,
},
["Aura do Estandarte do Flagelo"] = {
60023,
},
["Protodraco Violeta"] = {
60024,
},
["Draco Albino"] = {
60025,
},
["Teleporte – Dalaran até Invérnia"] = {
60035,
},
["Runa da Distorção"] = {
60036,
},
["Designar Crédito pela Morte de Esqueleto ao Mestre"] = {
60039,
},
["Designar Crédito pela Morte de Geist ao Mestre"] = {
60041,
},
["Cosmético – Aura de Vitória em Invérnia"] = {
60044,
},
["Medalha de Bravura da Primeira Guerra"] = {
60054,
194625,
},
["Evocar Carniçal Encharcado de Peste"] = {
60055,
},
["Evocar Carniçal Descontrolado"] = {
60056,
},
["Evocar Peste-viva"] = {
60058,
},
["Borrifo Verde Enorme"] = {
60059,
},
["Fluxo de Tempo"] = {
60061,
221261,
234786,
299146,
299147,
299458,
305818,
305820,
310068,
310069,
336636,
382268,
395024,
395025,
395062,
395064,
395065,
395066,
395068,
395069,
395311,
408950,
413580,
414086,
414090,
414096,
415851,
417477,
417478,
417479,
},
["A Hora é Agora!"] = {
60063,
60064,
101291,
101292,
127923,
127924,
194626,
194627,
},
["Estandarte, Horda"] = {
60070,
},
["Choque Temporal"] = {
60076,
377840,
},
["Vida Compartilhada do Veículo-torreta"] = {
60078,
},
["Atirar com MSG-3"] = {
60079,
},
["Cosmético – Explosão (Alvo)"] = {
60080,
},
["Campo de Atenuação do Flagelo"] = {
60082,
},
["O Véu das Sombras"] = {
60084,
},
["Gatilho de Lança"] = {
60088,
},
["Impacto Demoníaco"] = {
60094,
168986,
168987,
175891,
175892,
183199,
},
["Ativar Impacto Demoníaco"] = {
60095,
},
["Evocar Grifo de Aluguel"] = {
60099,
},
["Atirar com Pistola de Dardos"] = {
60100,
},
["Explosão da Sala"] = {
60101,
},
["Açoite de Lava"] = {
60103,
65974,
78146,
105792,
146475,
147093,
209914,
218170,
295574,
404426,
407055,
420285,
1249149,
},
["Garra das Trevas"] = {
60104,
60105,
151313,
},
["Temperos Velhos"] = {
60106,
},
["Grifo Emprestado"] = {
60107,
64681,
64749,
},
["Crédito pela Morte Sul"] = {
60111,
},
["Crédito pela Morte Central"] = {
60112,
},
["Urso Marrom Encouraçado"] = {
60114,
60116,
},
["Crédito pela Morte Norte"] = {
60115,
},
["Crédito pela Morte Nordeste"] = {
60117,
},
["Urso de Guerra Preto"] = {
60118,
60119,
},
["Evocar Mantícora de Aluguel"] = {
60120,
},
["Maldição Antiga"] = {
60121,
314337,
314390,
315025,
315083,
316334,
316349,
316358,
316362,
},
["Tempero Bebê"] = {
60122,
},
["Enviar Ódio"] = {
60124,
},
["Enviar Aura de Ódio"] = {
60125,
},
["Criar Rédeas de Grifo Emprestado"] = {
60126,
},
["Forçar Lançamento de Rédeas de Grifo Emprestado"] = {
60127,
},
["Criar Rédeas de Mantícora Emprestada"] = {
60128,
},
["Forçar Lançamento de Rédeas de Mantícora Emprestada"] = {
60129,
},
["Crítico de Golpe da Peste Aumentado"] = {
60130,
},
["Aumento de Poder de Oblit/Golpe Rúnico do Flagelo"] = {
60132,
},
["Duração de Congelado Aumentada"] = {
60133,
},
["Aumento de Crítico de Flagelo/Oblit"] = {
60134,
},
["Custo de Brotar da Vida Reduzido"] = {
60135,
},
["Grande Mamute da Caravana"] = {
60136,
60140,
},
["Bônus de Cura do Toque de Cura"] = {
60137,
},
["Dano de Nuvem de Insetos"] = {
60138,
},
["Crítico de Fogo Estelar/Ira"] = {
60139,
},
["Duração de Rasgar/Dano de Lacerar"] = {
60141,
},
["Duração de Pele de Árvore Aumentada"] = {
60142,
},
["Item - Naxxramas T7 Hunter 2P Set Bonus"] = {
60143,
},
["Velocidade de Ataque da Víbora"] = {
60144,
},
["Berloque Gema de Mana"] = {
60145,
},
["Porcentagem de Dano de Acerto Crítico"] = {
60146,
},
["Chance de Crítico de Choque Sagrado"] = {
60147,
},
["Redução do Custo de Luz Sagrada"] = {
60148,
},
["Aceleração de Martelo da Retidão"] = {
60149,
},
["Duração de Proteção Divina"] = {
60150,
},
["Estandarte, Lateral, Horda"] = {
60151,
},
["Dano de Tempestade Divina"] = {
60152,
},
["Recarga de Julgamento Reduzida"] = {
60153,
},
["Prece da Recomposição Rebatedora"] = {
60154,
},
["Custo de Cura Reduzido"] = {
60155,
},
["Custo de Impacto Mental Reduzido"] = {
60156,
},
["Crítico de Palavra Sombria Morte"] = {
60157,
},
["Estandarte, Aliança"] = {
60161,
},
["Aumentar Dano de Ruptura"] = {
60162,
},
["Custo de Ataques em Combo Reduzido"] = {
60163,
},
["Crítico de Raio com Retorno de Mana"] = {
60164,
},
["Bônus de Dano Crítico de Estouro de Lava"] = {
60165,
},
["Aceleração de Escudo de Água"] = {
60166,
},
["Aceleração de Cura Encadeada de Vínculo Espiritual"] = {
60167,
},
["Aceleração de Escudo de Raios"] = {
60168,
},
["Aceleração de Rajada"] = {
60169,
},
["Corrupção Aciona Crit"] = {
60170,
},
["Bônus de Espírito de Conversão de Vida"] = {
60172,
},
["Dano de Escudada Maior"] = {
60173,
},
["Golpe Mortal e Sede de Sangue com dano aumentado"] = {
60174,
},
["Duração de Muralha de Escudos"] = {
60175,
},
["Custo de Sangrar Reduzido"] = {
60176,
},
["Fome de Sangue"] = {
60177,
320717,
},
["Teleportar Atacantes"] = {
60178,
},
["Resoluto"] = {
60180,
234793,
431868,
},
["Fúria Elemental"] = {
60188,
172869,
343190,
1249539,
},
["Estandarte, Lateral, Aliança"] = {
60189,
},
["Ver Invisibilidade"] = {
60194,
60197,
},
["Glifo de Morte-viva Rúnica"] = {
60201,
},
["Ally Air Dropoff Kill Credit"] = {
60208,
},
["Duração de Silêncio Reduzida"] = {
60209,
},
["Garra do Flagelo"] = {
60212,
60231,
},
["Evocar Transporte da Aliança"] = {
60213,
},
["Selo do Panteão"] = {
60214,
},
["Talismã de Lavanthor"] = {
60215,
},
["Essência de Teia Diáfana"] = {
60218,
60221,
},
["Portal: <Qualquer>"] = {
60223,
},
["Abrindo Portais da Legião"] = {
60224,
60298,
},
["Toy - Race Car Speed Aura"] = {
60225,
60228,
60230,
60232,
60237,
60238,
},
["Grandiosidade"] = {
60235,
68130,
},
["Golpe da Gárgula-emboscadora"] = {
60239,
},
["Carta de Negraluna: Ilusão"] = {
60242,
},
["Desaparecimento de Papagaio de Sangue"] = {
60243,
},
["Aura de Desaparecimento de Papagaio de Sangue"] = {
60244,
},
["Baralho de Prismas"] = {
60245,
},
["Baralho de Nobres"] = {
60255,
},
["Coletar Amostras"] = {
60256,
187598,
187663,
302005,
},
["Runa de Repulsão"] = {
60258,
},
["Baralho de Caos"] = {
60265,
},
["Baralho de Morte-viva"] = {
60276,
},
["Portal Mundial da Legião"] = {
60284,
},
["Desmoronamento do Portal"] = {
60285,
1226741,
1226742,
1226744,
1226786,
1226838,
1226861,
1226863,
1226866,
1226870,
},
["Código do Defensor"] = {
60286,
},
["Tiro de Francoatirador"] = {
60288,
65951,
88570,
103621,
103866,
104024,
104384,
104682,
178634,
178640,
},
["Aura de Varimathras"] = {
60289,
},
["Sussurro de Volazj: Agro"] = {
60291,
},
["Sussurro de Volazj: Insanidade"] = {
60292,
},
["Sussurro de Volazj: Matar 01"] = {
60293,
},
["Sussurro de Volazj: Matar 02"] = {
60294,
},
["Sussurro de Volazj: Matar 03"] = {
60295,
},
["Sussurro de Volazj: Morte 01"] = {
60296,
},
["Sussurro de Volazj: Morte 02"] = {
60297,
},
["Fragmento de Incisivo"] = {
60299,
},
["Pedra-ume de Meteorito"] = {
60301,
60302,
},
["Cópia de Canalização Verde"] = {
60303,
},
["Combinar Essência"] = {
60304,
381273,
},
["Coração de Dragão"] = {
60305,
},
["Vestígio de Haldor"] = {
60306,
60307,
},
["Canalizar Almas"] = {
60309,
},
["Arremessar Massa Trêmula"] = {
60310,
},
["Discernimento Sombrio"] = {
60311,
},
["Fúria das Cinco Revoadas"] = {
60313,
60314,
},
["Canalização de Imagem não Heroica de Nortúndria"] = {
60315,
},
["Canalização de Imagem Heroica de Nortúndria"] = {
60316,
},
["Sinete de Edward, o Excêntrico"] = {
60317,
},
["Percepção de Eduardo"] = {
60318,
},
["Marca de Norgannon"] = {
60319,
256827,
},
["Pergaminho de Revocação II"] = {
60336,
},
["Pergaminho de Revocação III"] = {
60337,
},
["Escudo da Aeronau Recentemente Atingido, pequeno"] = {
60339,
},
["Defesa Potente"] = {
60343,
},
["Pensamentos Potentes"] = {
60347,
},
["Transmutar: Titânio"] = {
60350,
},
["Mirror Image Forcecast"] = {
60351,
},
["Ações do Piloto"] = {
60353,
},
["Elixir de Precisão"] = {
60354,
},
["Elixir de Golpes Mortais"] = {
60355,
},
["Elixir de Defesa Potente"] = {
60356,
},
["Elixir Potente de Intelecto"] = {
60357,
},
["Elixir de Perfuração de Armadura"] = {
60365,
},
["Elixir de Velocidade da Luz"] = {
60366,
},
["Elixir de Pensamentos Potentes"] = {
60367,
},
["Pedra Mercurial do Alquimista"] = {
60396,
},
["Pedra Indestrutível do Alquimista"] = {
60403,
},
["Pedra Poderosa do Alquimista"] = {
60405,
},
["Corrupção do Tempo"] = {
60422,
60451,
},
["Motoca do Mecangenheiro"] = {
60424,
60867,
61666,
61667,
114330,
},
["Ghost State"] = {
60426,
},
["Visual de Teleporte (Legião)"] = {
60427,
},
["Ácido Volátil"] = {
60428,
325413,
325415,
325418,
426688,
447471,
},
["Ritual of Souls"] = {
60429,
},
["Badalada Sinistra"] = {
60436,
60437,
},
["Blue Flame Patch"] = {
60438,
},
["Sombra de Repugnaz"] = {
60439,
},
["Insígnia do Bandido"] = {
60442,
60443,
},
["Perdido!"] = {
60444,
},
["Jogar Moeda"] = {
60450,
81273,
84309,
84766,
145552,
177475,
214726,
238566,
255523,
255639,
255640,
280148,
},
["Tirion Arrebenta Coração"] = {
60456,
},
["Tente a Sorte!"] = {
60458,
60476,
},
["Ascensão"] = {
60461,
115396,
161862,
205287,
205299,
205321,
232330,
321218,
321262,
334012,
341851,
361044,
361065,
385541,
385547,
389496,
451387,
451389,
455394,
455482,
457801,
457878,
457880,
458502,
458525,
459687,
463059,
1239336,
},
["Ver Bisbilhoteiros Camuflados da Aliança"] = {
60462,
},
["Ver Bisbilhoteiros Camuflados da Horda"] = {
60463,
},
["Bisbilhoteiros Camuflados da Aliança"] = {
60464,
},
["Visual de Bisbilhoteiros Camuflados"] = {
60469,
},
["Tomo de Fenômenos Arcanos"] = {
60471,
},
["Brasa de Forja"] = {
60473,
60479,
},
["Portal de Saída"] = {
60474,
339945,
422532,
422533,
},
["Marca do Prisioneiro de Guerra"] = {
60480,
},
["Bisbilhoteiros Camuflados da Horda"] = {
60481,
},
["Pêndulo das Correntes Telúricas"] = {
60482,
60483,
},
["Explosão Cardíaca"] = {
60484,
},
["Gravura da Alma Dragônica"] = {
60485,
60486,
},
["Extrato de Poder Necromântico"] = {
60487,
60488,
},
["Pintura da Horda"] = {
60489,
},
["Abraço da Aranha"] = {
60490,
60492,
},
["Pintura da Aliança"] = {
60491,
},
["Praga Agonizante"] = {
60493,
60494,
},
["Rolar Cabeça de Putriss"] = {
60496,
61219,
},
["Cabeça de Putriss Decepada"] = {
60497,
60498,
},
["Agony of the Fallen Cultist"] = {
60504,
},
["Fúria do Sectário Caído"] = {
60505,
},
["Blood of the Fallen Cultist"] = {
60506,
},
["Força de Wrynn"] = {
60509,
60964,
73762,
73824,
73825,
73826,
73827,
73828,
},
["Salva-alma"] = {
60510,
},
["Teleporte em Massa Maior"] = {
60516,
61225,
61239,
82104,
87999,
243495,
243496,
},
["Talismã da Divindade Troll"] = {
60517,
},
["Tocado por um Troll"] = {
60518,
},
["Centelha de Vida"] = {
60519,
60520,
64210,
142676,
142694,
142695,
144876,
396306,
},
["Talismã Alado"] = {
60521,
},
["Alexstrasza – Sussurro"] = {
60522,
},
["Impacto da Bomba"] = {
60523,
160733,
},
["Estatueta do Dragão Majestoso"] = {
60524,
60525,
},
["Cristais de Gelo Vivos"] = {
60526,
},
["Fluxo de Essências"] = {
60527,
},
["Bastão de Sifão"] = {
60528,
},
["Talismã da Premeditação"] = {
60529,
60530,
},
["Criar Matéria Negra"] = {
60531,
},
["Efeitos da Explosão Cardíaca"] = {
60532,
},
["Agarrar"] = {
60533,
62707,
62708,
62711,
62712,
63535,
64552,
122415,
151098,
151100,
153731,
153733,
153736,
153739,
181356,
185638,
185650,
188079,
188080,
217970,
234703,
234704,
242675,
242676,
246598,
251346,
258124,
258125,
259037,
268781,
316448,
338755,
338757,
342440,
342441,
342442,
342443,
346808,
367465,
374588,
387987,
387988,
387992,
436968,
446073,
446075,
468963,
468964,
1270563,
1270824,
1281793,
1296150,
},
["Fúria do Lich Rei"] = {
60536,
},
["Alma dos Mortos"] = {
60537,
60538,
},
["Verificação de Conquista de Sapphiron"] = {
60539,
},
["Guantes Encadeados"] = {
60540,
},
["Morte Instantânea do Zelote Escolhido"] = {
60541,
},
["Revanche de Koltirus"] = {
60545,
},
["Feixe de Evocação de Mensageiro Sombrio"] = {
60561,
},
["Evocar Mensageiro Sombrio"] = {
60563,
},
["Forçar Lançamento de Pedra de Evocação"] = {
60578,
},
["Summon Bunny"] = {
60579,
158465,
159082,
247290,
295023,
344206,
},
["Encantado"] = {
60580,
185354,
292111,
292115,
292116,
1292195,
},
["Efeito de Portal: Fuga da Abóbada das Sombras"] = {
60585,
},
["Estocada de Lança Vingativa"] = {
60586,
},
["Golpe Fatal"] = {
60587,
60881,
127243,
127245,
127246,
138334,
142990,
177698,
185838,
194142,
207753,
285193,
332630,
1233013,
1252994,
1259197,
1265090,
},
["Praga Corruptora"] = {
60588,
},
["Marcador de Recentemente Empalado"] = {
60592,
},
["Eliminação de Marcador de Recentemente Empalado"] = {
60594,
},
["Batalha em Valhalas: Efeito de Salto de Thane Banahogg"] = {
60595,
},
["Gatilho de Pontos de Vida Baixos"] = {
60596,
},
["FALHA na Conquista de Brann!"] = {
60598,
},
["Braçadeiras de Escamagelo"] = {
60599,
},
["Elmo de Escamagelo"] = {
60600,
},
["Perneiras de Escamagelo Escuras"] = {
60601,
},
["Arthas 1"] = {
60602,
},
["Ejetar Passageiro 1"] = {
60603,
64629,
77946,
80743,
105372,
125681,
130861,
259104,
452050,
1218980,
},
["Peitoral de Escamagelo Escuro"] = {
60604,
},
["Pisa-dragão"] = {
60605,
},
["Munhequeiras Gelonatas"] = {
60607,
},
["Elmo Gelonato"] = {
60608,
},
["Perneiras Gelonatas Escuras"] = {
60611,
},
["Dalaran - Arena dos Esgotos de Dalaran - Aura de Morte da Equipe Verde"] = {
60612,
},
["Couraça Gelonata Escura"] = {
60613,
},
["Pesquisa em Alquimia de Nortúndria"] = {
60893,
},
["Dalaran - Arena dos Esgotos de Dalaran - Aura de Morte da Equipe Dourada"] = {
60614,
},
["Esmaga-bicho"] = {
60620,
},
["Maior de Potência"] = {
60621,
},
["Braçadeiras Nerubianas"] = {
60622,
},
["Elmo Nerubiano"] = {
60624,
},
["Dalaran - Arena dos Esgotos de Dalaran - Auras de Morte no Máximo"] = {
60625,
},
["Golpe Necrótico"] = {
60626,
70659,
71951,
73975,
115803,
223829,
233408,
246248,
352848,
},
["Perneiras Nerubianas Escuras"] = {
60627,
},
["Peito d'Armas Nerubiano Escuro"] = {
60629,
},
["Trilhagelo em Escamas"] = {
60630,
},
["Manto dos Ventos Rigorosos"] = {
60631,
},
["Manto do Atacante de Gelo"] = {
60637,
},
["Revanche Crepuscular"] = {
60639,
},
["Capa de Couro Nerubiano Durável"] = {
60640,
},
["Pacote de Bolsos Infinitos"] = {
60643,
},
["Peitoral do Golpe Cortante"] = {
60649,
},
["Selo de Titânio de Dalaran"] = {
60650,
},
["Espaldares Virulentos"] = {
60651,
},
["Braçadeiras Mata-águia"] = {
60652,
},
["Cancelar Aura de Guiar Veículo"] = {
60654,
},
["Capuz do Choque Noturno"] = {
60655,
},
["Cinturão do Choque Noturno"] = {
60658,
},
["Perneiras dos Golpes Viscerais"] = {
60660,
},
["Manoplas Laminumbra"] = {
60665,
},
["Pisantes de Jormescama"] = {
60666,
},
["Esmagador"] = {
60668,
188235,
192373,
229024,
235935,
445861,
},
["Peitoral de Escamas Selvagens"] = {
60669,
},
["Espaldares de Chifrepuro"] = {
60671,
},
["Aeronau da Coroa de Gelo. Escudo da Aeronau, em si mesmo"] = {
60674,
},
["Mordida Pestilenta"] = {
60678,
90789,
182888,
197358,
236810,
319370,
},
["Criar Tese"] = {
60679,
60680,
60681,
},
["Estouro Pútrido"] = {
60684,
334058,
347047,
376966,
376967,
376968,
383163,
383164,
383165,
472355,
1245593,
},
["Massacre"] = {
60691,
82848,
206315,
253384,
281001,
320013,
320455,
320456,
323785,
330049,
330068,
330077,
330089,
330116,
330137,
330138,
330263,
333111,
336163,
336164,
339326,
350960,
387506,
394087,
1258602,
},
["Poderoso de Atributos"] = {
60692,
60694,
},
["Máscara do Eviscerador"] = {
60697,
},
["Ombreiras do Eviscerador"] = {
60702,
},
["Couraça do Eviscerador"] = {
60703,
},
["Braceletes do Eviscerador"] = {
60704,
},
["Manoplas do Eviscerador"] = {
60705,
},
["Cinta do Eviscerador"] = {
60706,
},
["Superior de Potência"] = {
60707,
},
["Desvanecer Armadura"] = {
60708,
},
["O mistério infinito do infinito: Sussurro do Você do Passado para o Controlador"] = {
60709,
},
["Guarda-pernas do Eviscerador"] = {
60711,
},
["Botinas do Eviscerador"] = {
60712,
},
["Visual: Agarrar"] = {
60713,
},
["Potente de Poder Mágico"] = {
60714,
},
["Cimeira Debruada"] = {
60715,
},
["Espaldares Debruados"] = {
60716,
},
["Couraça Debruada"] = {
60718,
},
["Braçadeiras Debruadas"] = {
60720,
},
["Mitenes Debruadas"] = {
60721,
},
["Cinto Debruado"] = {
60723,
},
["Perneiras Debruadas"] = {
60725,
},
["Botas Debruadas"] = {
60727,
},
["Elmo Velosseta"] = {
60728,
},
["Guarda-ombros Velosseta"] = {
60729,
},
["Cota Velosseta"] = {
60730,
},
["Braçadeiras Velosseta"] = {
60731,
},
["Manoplas Velosseta"] = {
60732,
},
["Cinto Velosseta"] = {
60734,
},
["Perneiras Velosseta"] = {
60735,
},
["Botas Velosseta"] = {
60737,
},
["Coroa de Borrascouro"] = {
60743,
},
["Omoplatas de Borrascouro"] = {
60746,
},
["Cota de Borrascouro"] = {
60747,
},
["Munhequeiras de Borrascouro"] = {
60748,
},
["Guantes de Borrascouro"] = {
60749,
},
["Cinto de Borrascouro"] = {
60750,
},
["Guarda-pernas de Borrascouro"] = {
60751,
},
["Pisoteadores de Borrascouro"] = {
60752,
},
["Enviar Ódio à Unidade"] = {
60753,
},
["Guarda-pernas Grandestrago"] = {
60754,
},
["Braçadeiras Grandestrago"] = {
60755,
},
["Peitoral do Elemental Vingativo"] = {
60756,
},
["Botinas do Elemental Vingativo"] = {
60757,
},
["Espaldares Tecidos pelos Trolls"] = {
60758,
},
["Cinturão Tecido pelos Trolls"] = {
60759,
},
["Guarda-pernas da Terra Fecunda"] = {
60760,
},
["Botas da Terra Fecunda"] = {
60761,
},
["Superior de Poder Mágico"] = {
60767,
},
["Salto para o Sul"] = {
60783,
},
["Nave de Resgate – Recolher Piloto Morto"] = {
60784,
60817,
},
["Embarcar na Nave de Resgate"] = {
60785,
},
["O mistério infinito do infinito: Forçar Lançamento para Jogador de Evocar Você do Passado"] = {
60790,
},
["O mistério infinito do infinito: Evocar Você do Passado"] = {
60791,
},
["Salto para Trás"] = {
60793,
66733,
},
["Cloaked Peeps Visual Aura"] = {
60796,
},
["Velocidade Símia"] = {
60798,
},
["Evocar Nave de Resgate, Aliança"] = {
60801,
},
["Esmagamento de Mandíbulas"] = {
60802,
90908,
},
["Ejetar da Nave, Aliança"] = {
60805,
},
["O mistério infinito do infinito: Sussurro do Você do Passado para o Controlador – Nozdormu"] = {
60807,
},
["Embarcado na Nave de Resgate"] = {
60809,
},
["Visual: Estocada Poderosa com Lança"] = {
60810,
},
["O mistério infinito do infinito: Sussurro do Você do Passado para o Controlador – Adeus"] = {
60811,
},
["O mistério infinito do infinito: Temporizador de Desaparecimento do Você do Passado"] = {
60812,
},
["WGA Phase"] = {
60815,
},
["Ejetar Jogador da Nave"] = {
60816,
},
["Criar Restos Mortais de Alumeth"] = {
60820,
60822,
60823,
60824,
},
["Vinculado"] = {
60830,
312113,
317763,
327797,
337466,
337601,
1289798,
1289802,
1295456,
1309987,
1309995,
1312663,
1313196,
1313204,
},
["Restos Mortais de Alumeth"] = {
60831,
},
["Gorila de Brinquedo"] = {
60832,
},
["Colisão de Sombras"] = {
60833,
60835,
60848,
60849,
62659,
62660,
63277,
63721,
63722,
65269,
75902,
75903,
79056,
79117,
79118,
82755,
82756,
122744,
122753,
128203,
128205,
129132,
134251,
134260,
138862,
138863,
139312,
139351,
139353,
158819,
158821,
179524,
179525,
179527,
183164,
183165,
185046,
185047,
185048,
185059,
190817,
190819,
197783,
199915,
199916,
199917,
199918,
201120,
201121,
201920,
224177,
227383,
227384,
233217,
236445,
236790,
236792,
236806,
236807,
240015,
240017,
242633,
242635,
242636,
244974,
260306,
260308,
260310,
260311,
260313,
262903,
262904,
263108,
263109,
263110,
275410,
277233,
277235,
277540,
277545,
277584,
277585,
277586,
284411,
284412,
288894,
288896,
288897,
288898,
293776,
293777,
294220,
294221,
294224,
296972,
296974,
296975,
308466,
308467,
310124,
312682,
312683,
312684,
312687,
312688,
314754,
314755,
314759,
329606,
361441,
361987,
425364,
1240715,
1240716,
1240719,
1240728,
1240729,
1240731,
1256530,
1256533,
1259126,
},
["Ping Alumeth Summon Bunny"] = {
60834,
},
["Reset Alumeth Bunny"] = {
60836,
},
["Carrinho de Cobre Confiável"] = {
60838,
},
["O mistério do infinito: Ampulheta da Eternidade Morre"] = {
60839,
},
["O mistério do infinito: Ampulheta da Eternidade Morre – Missão Falha"] = {
60840,
},
["Expor Armadura"] = {
60842,
158686,
1214733,
},
["Evocar Nave de Resgate, Horda"] = {
60843,
},
["Ejetar da Nave, Horda"] = {
60844,
},
["Ampola Corrosiva"] = {
60846,
313108,
},
["Sequência de Explosão da Aeronau"] = {
60852,
},
["Aeronau Explode"] = {
60853,
},
["Aeronau Explode, GRANDE"] = {
60855,
},
["Lança-foguetes Estacionário Explosivo-TF"] = {
60856,
},
["Visual de Drenar Alma"] = {
60857,
},
["Aeronau Explode, ENORME"] = {
60860,
},
["Aeronau Explode com bola de fogo"] = {
60861,
},
["Visual de Estado de Voo"] = {
60865,
},
["Esmagamento Poderoso"] = {
60868,
212337,
},
["Golpe Contundente"] = {
60870,
76716,
},
["Rosarães 4000"] = {
60874,
},
["Aguilhão Serrilhado"] = {
60876,
},
["Detecção de invis WGA"] = {
60877,
},
["WGA Invis"] = {
60878,
},
["Cosmético Lançamento de Encanto"] = {
60888,
},
["Disparo Flamejante"] = {
60890,
142449,
150278,
150279,
151630,
176796,
257144,
468128,
472750,
},
["Esmagar com Escudo"] = {
60897,
60899,
},
["Efeito de Portal: Saída de Naz'anak"] = {
60905,
},
["[DND] Dalaran - Shop Keeper Greeting"] = {
60909,
60912,
60913,
60917,
61354,
},
["Surtida Finalizada"] = {
60918,
},
["Chuva de Rochas"] = {
60919,
60923,
82738,
},
["Player Finished Sortie (DND)"] = {
60920,
},
["Generic Quest Invisibility 3"] = {
60921,
},
["Generic Quest Invisibility Detection 3"] = {
60922,
},
["Alerta Prévio da Aura Necrótica"] = {
60929,
},
["Abrasar"] = {
60935,
219589,
219594,
238150,
},
["Queimar Estandarte"] = {
60938,
133805,
255736,
},
["Aeronau da Coroa de Gelo – H – Ataque – 02b Explosão de Canhão, Escudo"] = {
60942,
},
["Portal de Invis WGA"] = {
60943,
},
["Aura de Disparo de Francoatirador"] = {
60948,
},
["Cosmético Lançamento de Fogo"] = {
60958,
},
["Sai fora!!"] = {
60959,
},
["Crédito da Missão – Infantaria de Bombardeio"] = {
60961,
},
["Subir no Canhão da Torre"] = {
60962,
},
["Ver Missão Brann Barbabronze (TDI)"] = {
60963,
},
["Crédito da Missão para Jogador – Infantaria de Bombardeio"] = {
60965,
},
["Subir em Veículo de Invérnia"] = {
60968,
},
["Tapete Voador"] = {
60969,
61451,
},
["Tapete Voador Magnífico"] = {
60971,
61309,
},
["Crédito da Missão – Capitão do Bombardeio"] = {
60972,
},
["Crédito da Missão para Jogador – Capitão do Bombardeio"] = {
60973,
},
["Nuvem Agourenta"] = {
60977,
60978,
60984,
},
["Crédito da Missão – Gárgula Bombardeiro"] = {
60979,
},
["Crédito da Missão – Bombardeio Serpe Gélida"] = {
60980,
},
["Crédito da Missão para Jogador – Gárgula Bombardeiro"] = {
60981,
},
["Crédito da Missão para Jogador – Bombardeio Serpe Gélida"] = {
60982,
},
["Sinalizador Brilhante"] = {
60983,
},
["Medalhão do Heroísmo"] = {
60986,
},
["Evocar Nuvem Agourenta"] = {
60987,
},
["Cintel Glacial"] = {
60990,
},
["Veste Glacial"] = {
60993,
},
["Sapatilhas Glaciais"] = {
60994,
},
["Colete Polar"] = {
60996,
},
["Corda Polar"] = {
60997,
},
["Botas Polares"] = {
60998,
},
["Couraça de Escama Gelada"] = {
60999,
},
["Cinto de Escama Gelada"] = {
61000,
},
["Player Summon Bunny 01"] = {
61001,
},
["Botas de Escama Gelada"] = {
61002,
},
["Chave da Íris Focalizadora"] = {
61003,
},
["Chave Heroica da Íris Focalizadora"] = {
61004,
},
["Summon PC Bunny 01"] = {
61007,
},
["Couraça da perdição gélida"] = {
61008,
},
["Cinturão da Perdição Gélida"] = {
61009,
},
["Botinas da Perdição Gélida"] = {
61010,
413510,
},
["Aura de Inteligência Aprimorada"] = {
61011,
},
["Íris Aberta"] = {
61012,
},
["Energizar Lâmina Rúnica"] = {
61015,
336894,
},
["Lâmina Rúnica Energizada"] = {
61016,
},
["Player Summon Bunny 02"] = {
61018,
},
["Carrinho de Cobre Ligeirinho"] = {
61021,
},
["Carrinho de Cobre Pesado"] = {
61022,
},
["Visual de Dádiva de Alexstrasza"] = {
61023,
},
["Summon PC Bunny 02"] = {
61026,
},
["Aeronau da Coroa de Gelo – H – Ataque – Derrubar Bala de Canhão"] = {
61027,
},
["Raio de Dádiva de Alexstrasza"] = {
61028,
},
["Tremer Câmera - Tremor (Curto)"] = {
61029,
},
["Trenzinho de Brinquedo"] = {
61031,
61551,
},
["Peça de Queijo Azedo de Dalaran Curado"] = {
61033,
},
["Criar Queijo Azedo de Dalaran"] = {
61034,
},
["Peça de Queijo Furado de Dalaran"] = {
61035,
},
["Criar Queijo Furado de Dalaran"] = {
61036,
},
["Pão de Dalaran Fresco"] = {
61038,
},
["Criar Fatia de Pão de Dalaran Fresco"] = {
61039,
},
["Dedos dos Malditos"] = {
61040,
},
["Punho Brutal"] = {
61041,
338651,
},
["Esmagamento Mortal"] = {
61042,
},
["A Ascensão de Sindragosa"] = {
61043,
},
["Garrafa de Tinto de Dalaran"] = {
61045,
},
["Criar Taça de Tinto de Dalaran"] = {
61046,
},
["Garrafa de Branco de Dalaran"] = {
61047,
},
["Criar Taça de Branco de Dalaran"] = {
61048,
},
["Garrafa de Tinto de Dalaran Envelhecido"] = {
61050,
},
["Criar Taça de Tinto de Dalaran Envelhecido"] = {
61051,
},
["Barril de Branco de Dalaran"] = {
61052,
},
["Barril de Tinto de Dalaran"] = {
61053,
},
["Aura de Área do Olho da Eternidade"] = {
61054,
},
["Evocar Aranhas Descarnadas"] = {
61055,
61056,
},
["Barril de Tinto de Dalaran Envelhecido"] = {
61057,
},
["Garrafa de Tinto de Dalaran Maduro"] = {
61063,
},
["Criar Taça de Tinto de Dalaran Maduro"] = {
61064,
},
["Barril de Tinto de Dalaran Maduro"] = {
61067,
},
["Pontapé Pútrido"] = {
61080,
},
["Espíritos dos Malditos"] = {
61082,
126420,
},
["Lançamento Forçado de Arthas 1"] = {
61083,
},
["Evocar Lâmina Rúnica Dançante"] = {
61086,
},
["Horda Zumbi"] = {
61088,
61089,
61098,
61099,
},
["Lutar contra o Fogo"] = {
61093,
},
["Impacto de Peste"] = {
61095,
73079,
78367,
194425,
},
["Encarnação"] = {
61097,
61108,
117679,
},
["Mortes Confirmadas"] = {
61100,
},
["Coração Trespassado"] = {
61101,
},
["Mecanochute"] = {
61110,
65071,
133169,
},
["Boneco de Coração Trespassado"] = {
61113,
},
["Desaparecimento de Arthas"] = {
61114,
},
["Barrigada"] = {
61115,
125384,
130677,
131089,
146450,
146458,
245852,
245855,
256500,
256502,
},
["Inscrição do Machado do Mestre"] = {
61117,
},
["Inscrição do Rochedo do Mestre"] = {
61118,
},
["Inscrição do Pináculo do Mestre"] = {
61119,
},
["Inscrição da Tempestade do Mestre"] = {
61120,
},
["Desaparecimento de Brann"] = {
61121,
},
["Ingerir"] = {
61123,
61124,
},
["Escarrada Empesteada"] = {
61125,
},
["Explosão Empesteada"] = {
61126,
},
["Mortes Reportadas"] = {
61127,
},
["Capuz de Sectário"] = {
61131,
},
["Pontapé"] = {
61133,
222476,
223396,
427667,
427669,
427671,
466665,
1214096,
1214120,
1214122,
1218370,
1224287,
1224289,
1235283,
1248683,
1294785,
1294795,
1294796,
1294878,
1302101,
1302102,
},
["Retalhamento Enlouquecido"] = {
61143,
},
["Banho Incandescente"] = {
61145,
61147,
61149,
61150,
61153,
},
["Evocar Aeronau, Grande"] = {
61151,
61152,
},
["Criar Marca de Honra da Baía dos Ancestrais (Perdedor)"] = {
61159,
},
["Criar Marca de Honra da Baía dos Ancestrais (Vencedor)"] = {
61160,
},
["Golpe Devorador"] = {
61162,
},
["Aura Prep de Presagelo"] = {
61169,
},
["Extinguir Fogo"] = {
61172,
78369,
115882,
119443,
},
["Tentativa de Extinguir Fogo"] = {
61173,
},
["Deslizar"] = {
61174,
191556,
191557,
214548,
214549,
214550,
229142,
229144,
229148,
230040,
230041,
230042,
230043,
265780,
283275,
301611,
301612,
360868,
},
["Bombardeiro Abatido"] = {
61176,
},
["Periódico de Proto-Aterrissagem Z"] = {
61179,
},
["Iniciar Aproximação Z"] = {
61180,
},
["Sobrecarga Empesteada"] = {
61181,
},
["Estouro de Velocidade – Permanente"] = {
61183,
},
["Mordida Gélida"] = {
61185,
61186,
63118,
63563,
152038,
152041,
152042,
275037,
372514,
404161,
1248825,
1263716,
1265400,
1265402,
},
["Atordoamento (Permanente)"] = {
61204,
74653,
},
["Cooldown: Creature Special 1 (7s)"] = {
61207,
},
["Bigorna de Fjorn – Invisibilidade de Missão 3"] = {
61208,
},
["Bigorna de Fjorn - ver Invisibilidade de Missão 3"] = {
61209,
},
["Agro de Disco de Alinhamento"] = {
61210,
},
["Guincho de Gelo"] = {
61211,
61881,
},
["Completar Missão Diária da Baía dos Ancestrais"] = {
61213,
},
["Lançamentos de Snorri – Ver Invisibilidade de Missão 3"] = {
61218,
},
["Ver Atraso de Invis de Snorri"] = {
61226,
},
["Grifo Nevado Encouraçado"] = {
61229,
},
["Mantícora Azul Encouraçada"] = {
61230,
},
["Visual do Portal Aberto"] = {
61236,
},
["Evocar Garraérea do Repouso das Serpes"] = {
61240,
},
["Periódico do Passeio no Garraérea do Repouso das Serpes"] = {
61244,
},
["Passeio no Garraérea do Repouso das Serpes"] = {
61245,
},
["Poção de Cura Intravenosa"] = {
61247,
61263,
},
["Poder de Tenebron"] = {
61248,
},
["Recarga de Estrangular Reduzida"] = {
61250,
},
["Poder de Vesperon"] = {
61251,
},
["Dano de Mutilar"] = {
61252,
},
["Dentro de um Bombardeiro"] = {
61253,
},
["Vontade de Sartharion"] = {
61254,
},
["Redução de Recarga da Armadilha"] = {
61255,
},
["Regeneração de Concentração Aumentada"] = {
61256,
},
["Poder Rúnico De Volta em Enraizar/Lerdeza"] = {
61257,
},
["Retorno Rúnico"] = {
61258,
},
["zzOLDQuest Credit to Player - War Machine"] = {
61259,
},
["Regeneração de Vida Intravenosa"] = {
61267,
},
["Sequência de Explosão da Máquina de Guerra"] = {
61270,
},
["Arcano do Gladiador Selvagem"] = {
61271,
},
["Nêmesis do Grão-lorde"] = {
61280,
},
["Ordens de Voo"] = {
61281,
},
["Missão Cumprida"] = {
61282,
65561,
65670,
67149,
67597,
96795,
96846,
115952,
185907,
186143,
186169,
187300,
187316,
187317,
188386,
188490,
188753,
191660,
191692,
191693,
191694,
192238,
192689,
192692,
192693,
192697,
192698,
192700,
192704,
192707,
192712,
193689,
197896,
198172,
200877,
200968,
201168,
201170,
201281,
202733,
203855,
204549,
204553,
221245,
221253,
221255,
221262,
221265,
232623,
295484,
302646,
320815,
321033,
342884,
344543,
344972,
345266,
347486,
347487,
348033,
348034,
348035,
348036,
348037,
348038,
},
["Desmontar/cancelar alteração de forma mundial genérico"] = {
61286,
105381,
},
["Scriptlançamento Evocar-Draco"] = {
61287,
},
["Vassoura Emprestada"] = {
61289,
},
["[DND] Has a Borrowed Broom"] = {
61292,
},
["Protodraco Verde"] = {
61294,
},
["[DND] Dalaran Intellect"] = {
61296,
},
["Manto de PNJ"] = {
61297,
68604,
},
["Detectar"] = {
61298,
68608,
},
["Recarga Global"] = {
61304,
337502,
},
["Menção Honrosa do Kirin Tor"] = {
61306,
},
["Menção Honrosa do Repouso das Serpes"] = {
61308,
},
["Menção Honrosa da Cruzada Argêntea"] = {
61311,
},
["Menção Honrosa da Lâmina de Ébano"] = {
61312,
420223,
},
["Carregador do Foguete de Emergência"] = {
61313,
},
["Quest Credit 8346"] = {
61314,
},
["Golpe de Estouro de Lava Aumentado"] = {
61318,
},
["Scriptlançamento Jokkum"] = {
61319,
},
["Generic Quest Invisibility Detection 1 ON TARGET"] = {
61320,
},
["Item - Cura Aumentada do Choque Sagrado"] = {
61322,
},
["Escudo de Dano Íntegro"] = {
61323,
},
["Estouro de Lava Aumentado"] = {
61325,
},
["Remoção de Fase Brann Forçar Lançamento"] = {
61327,
},
["Vigor em Combate"] = {
61329,
},
["Brilho de Elmo Gigante"] = {
61333,
},
["Brilho de Elmo Extra Grande"] = {
61334,
},
["Visual de Desencantar"] = {
61335,
88962,
},
["Bebida dos Feralma"] = {
61340,
},
["Inside Cloak Dome 2 (DND)"] = {
61342,
},
["Dominado"] = {
61344,
144843,
144863,
165225,
165230,
248597,
269043,
269626,
272575,
273024,
278985,
280840,
338300,
360371,
360659,
361333,
364481,
364577,
364912,
470350,
470814,
},
["Fase de Mundo Forçar Lançamento 2"] = {
61347,
},
["Bicantinho"] = {
61348,
},
["Bicantinho Branco"] = {
61349,
},
["Protinho"] = {
61350,
},
["Najinha"] = {
61351,
},
["Às Vezes Cura Seus Críticos"] = {
61356,
},
["Pengu"] = {
61357,
},
["Infra-green Vision, Visual Only (DND)"] = {
61358,
},
["Teleporte de Raios"] = {
61361,
},
["Criar Lasca de Gelo Eterno"] = {
61363,
},
["[DND] Smoke Trail"] = {
61364,
},
["Infra-green Turbine (DND)"] = {
61366,
},
["Esperando Aeronau, Visual"] = {
61372,
},
["Bomber Granted (DND)"] = {
61373,
},
["Waiting for Airship, Horde, Self (DND)"] = {
61377,
},
["[DND] Dalaran - Book_Dwarf_01 Visual"] = {
61378,
},
["Golpe Carregado"] = {
61380,
209495,
224570,
297254,
297256,
297430,
400777,
405825,
408403,
},
["Estado de Míssil de Gelo"] = {
61392,
},
["Ver Base de Lança de Hodir"] = {
61395,
},
["[DND] Dalaran - Book Return"] = {
61397,
},
["Wear Winter Veil Hat, Green (DND)"] = {
61398,
},
["Wear Winter Veil Hat, Red (DND)"] = {
61399,
},
["Wear Winter Veil Hat, Red, Self (DND)"] = {
61400,
},
["Wear Winter Veil Hat, Green, Self (DND)"] = {
61401,
},
["[DND] Dalaran - Book_Human_01 Visual"] = {
61403,
},
["[DND] Dalaran - Book_Human_03 Visual"] = {
61404,
},
["[DND] Dalaran - Book_Human_04 Visual"] = {
61405,
},
["[DND] Dalaran - Book_Troll_02 Visual"] = {
61406,
},
["Bind"] = {
61410,
1235008,
},
["Teach Ability"] = {
61414,
},
["Cascata de Pétalas de Ébano"] = {
61415,
},
["Matar Vigias"] = {
61416,
},
["Efeito de Portal: Salão Púrpura"] = {
61419,
134619,
},
["Efeito de Portal: Cidadela Violeta"] = {
61420,
},
["Fundição"] = {
61422,
88424,
312692,
332413,
450297,
450308,
450318,
1253079,
},
["Cavalgar Mamute"] = {
61423,
},
["Mamute Túndrico do Viajante"] = {
61424,
61425,
61447,
},
["Espírito Infinito"] = {
61426,
},
["Velocidade Infinita"] = {
61427,
247108,
247110,
},
["Poder Infinito"] = {
61428,
139189,
342370,
1232454,
1250552,
1250717,
1250750,
1250751,
1250753,
1250757,
1250760,
1252790,
1257586,
},
["[DND] Dalaran - Pet Despawn"] = {
61430,
},
["[DND] Dalaran - No Pets Aura"] = {
61431,
},
["[DND] Dalaran - Pet Despawn Delay Aura"] = {
61432,
},
["Batida do Coração de Nabunda"] = {
61438,
},
["Pedir para Hakmud descer"] = {
61440,
},
["Pedir para Gnimo descer"] = {
61441,
},
["Pedir para Drix descer"] = {
61449,
},
["Pedir para Mojodishu descer"] = {
61450,
},
["Morte do Zumbi"] = {
61454,
},
["Somente Visual de Teleporte Maligno"] = {
61456,
100927,
},
["Familiar do Kirin Tor"] = {
61457,
61472,
61478,
61479,
61486,
},
["Saurfang Slow Down (DND)"] = {
61458,
},
["Grande Mamute de Guerra Preto"] = {
61465,
61466,
61467,
},
["Mira Refratora Milimetricamente Medida"] = {
61468,
61471,
},
["ZP - Effects - Dispel Mechanics (DND)"] = {
61473,
},
["Resistência ao Gelo Aumentada 20"] = {
61477,
},
["Boneco de Tatiana"] = {
61484,
},
["Crédito de Evento do Gambito de Tirion"] = {
61487,
},
["Cópia de Acessar Console de Controle"] = {
61488,
},
["Sangue Empesteado Desaparecimento de Drakuru"] = {
61492,
},
["[DND] First Aid"] = {
61493,
94355,
},
["I'm a Turret (DND)"] = {
61497,
},
["I'm a Shield (DND)"] = {
61498,
},
["I'm a Launcher (DND)"] = {
61499,
},
["Turbo Vehicle (DND)"] = {
61511,
},
["Jettison Passenger (DND)"] = {
61523,
},
["Teleportar o Espreitador"] = {
61524,
61537,
},
["Evocar PET Bino"] = {
61544,
},
["Forçar Lançamento para Evocar PET Bino"] = {
61545,
},
["Golpe da Naja"] = {
61550,
},
["Golpe Violento"] = {
61552,
130466,
229608,
251897,
293580,
330417,
341349,
346346,
},
["Esmagamento com Asa"] = {
61554,
},
["Emaranhador Cristalino"] = {
61555,
},
["Evocar Emaranhador Cristalino"] = {
61564,
},
["Espíritos dos Perdidos"] = {
61571,
},
["Estandarte da Aliança"] = {
61573,
77935,
87214,
133808,
134107,
178686,
178691,
178692,
178693,
1246074,
},
["Estandarte da Horda"] = {
61574,
70535,
77951,
79064,
81679,
82259,
86591,
87093,
133801,
134106,
135871,
178685,
178687,
178688,
178689,
193926,
270445,
1246072,
},
["Furiamalho"] = {
61575,
61576,
},
["Atroadonte"] = {
61580,
},
["Efeito Visual Marcador de Raio"] = {
61585,
61586,
},
["Peste-viva"] = {
61587,
},
["Arpão Fulgurante"] = {
61588,
},
["Peste Pútrida"] = {
61589,
},
["Alma Demoníaca"] = {
61595,
163073,
208195,
347765,
449614,
449801,
449811,
450510,
1238675,
1238676,
1239715,
},
["[DND] Throw Axe"] = {
61602,
},
["Bombardeiro do Rique"] = {
61604,
61605,
},
["Marca de Sangue"] = {
61606,
61607,
206940,
206945,
224044,
224057,
253553,
305822,
1284503,
1284505,
1284506,
},
["Eliminar Tormento do Crepúsculo"] = {
61608,
},
["Víbora Feroz"] = {
61609,
},
["Amigos do outro lado"] = {
61611,
},
["Evoque Seu Cadáver"] = {
61612,
},
["Ressurreição de Gan'jo"] = {
61613,
},
["Evocar Tábata"] = {
61615,
},
["Evocar Mordetrás"] = {
61616,
},
["Brilho Cálido"] = {
61617,
},
["Tentáculos"] = {
61618,
61619,
1278771,
},
["Coração Sangrento"] = {
61620,
},
["Arthas 2"] = {
61622,
},
["Arthas 3"] = {
61625,
},
["Lançamento Forçado de Arthas 2"] = {
61626,
},
["Lançamento Forçado de Arthas 3"] = {
61627,
},
["Sincronizar Navio com Torreta"] = {
61629,
},
["Poder Mágico Aumentado 26"] = {
61633,
},
["Teleportar para Entrada da Área"] = {
61637,
},
["Velocidade de Veículo Emprestado"] = {
61646,
},
["[DND] Shoot Bow"] = {
61647,
},
["Aspecto do Camaleão"] = {
61648,
210757,
},
["[DND] Dalaran Well Teleport Aura"] = {
61652,
},
["Desaparecimento de Fissura"] = {
61665,
},
["Glória do Cruzado"] = {
61671,
},
["Verificação Z"] = {
61678,
},
["Vigor Grande"] = {
61688,
},
["Olhar Enfurecedor"] = {
61695,
},
["Roubar Ovo de Jardinova"] = {
61699,
},
["+150 Pontos de Honra"] = {
61700,
},
["Passo Sorrateiro"] = {
61704,
387520,
},
["Evocar Ponto de Coelhinho de Jardinova"] = {
61706,
},
["Batida do Coração de Malmortis"] = {
61707,
},
["Evocar Coelhinho de Jardinova"] = {
61708,
},
["Aura de Evocar Coelhinho de Jardinova"] = {
61709,
},
["Visual de Evocar Coelhinho de Jardinova"] = {
61710,
},
["Evocar Controlador de Coelhinho de Jardinova"] = {
61712,
},
["Cintilação de Evocar Coelhinho de Jardinova"] = {
61713,
},
["Fantasia de Coelho"] = {
61716,
},
["Galho em Flor"] = {
61717,
},
["Botar Ovo de Jardinova"] = {
61718,
},
["Aura de Jardinova de Botar Ovo de Jardinova"] = {
61719,
},
["Meditação Recente"] = {
61720,
},
["Estado de Portal Natural"] = {
61722,
},
["Coelho da Primavera Periódico"] = {
61723,
},
["Salto de Coelho da Primavera"] = {
61724,
},
["Coelho da Primavera"] = {
61725,
},
["Passeio do Coelho da Primavera"] = {
61726,
},
["Evocar Coelhinho"] = {
61727,
153766,
},
["Coelho da Primavera Apaixonado"] = {
61728,
},
["Efeito Secundário de Ameaça"] = {
61732,
61733,
94466,
94467,
},
["Coelhinho de Jardinova"] = {
61734,
227113,
},
["Desiludido"] = {
61735,
},
["Evocar Flores do Coelhinho"] = {
61736,
},
["Crédito da Morte de Illidan"] = {
61748,
},
["Mestre do Crédito da Morte de Illidan"] = {
61752,
},
["Pular e Pegar Loc do Mestre"] = {
61753,
},
["Criar Estilhaço Onírico"] = {
61755,
},
["Atrair Peru"] = {
61767,
},
["Peru Começa a Queimar"] = {
61768,
},
["Peru Queima"] = {
61769,
},
["Evocar Boneco do Peru Gorducho"] = {
61771,
},
["Evocar Aura do Boneco do Peru Gorducho"] = {
61772,
},
["Peru Gorducho"] = {
61773,
},
["Alcance Julgamento Aumentado"] = {
61776,
},
["Garras Ceifadoras"] = {
61778,
},
["Vingança para os Vargul: Crédito pela Morte de Desafio Lançado"] = {
61779,
},
["Penas de Peru"] = {
61781,
},
["Banquete de Peru"] = {
61784,
},
["Banquete de Mirtilo"] = {
61785,
},
["Banquete de Batatas Doces"] = {
61786,
},
["Banquete de Torta"] = {
61787,
},
["Banquete de Farofa"] = {
61788,
},
["Passe uma Porção"] = {
61789,
},
["Teleporte de Skadi"] = {
61790,
},
["Travessa de Mirtilo"] = {
61793,
},
["Travessa de Torta"] = {
61794,
},
["Travessa de Farofa"] = {
61795,
},
["Travessa de Perus"] = {
61796,
},
["Travessa de Batata Doce"] = {
61797,
},
["Pode comer – Mirtilo"] = {
61798,
},
["Pode comer - Torta"] = {
61799,
},
["Pode comer - Farofa"] = {
61800,
},
["Pode comer - Peru"] = {
61801,
},
["Pode comer – Batatas Doces"] = {
61802,
},
["PBTable onSpawn"] = {
61803,
},
["Porção de Mirtilos"] = {
61804,
61833,
},
["Porção de Torta"] = {
61805,
61838,
},
["Porção de Farofa"] = {
61806,
61836,
},
["Porção de Peru"] = {
61807,
61835,
},
["Porção de Batata Doce"] = {
61808,
61837,
},
["Corrida do Ovo!"] = {
61810,
},
["Arrepiante"] = {
61811,
},
["Atraso de Aura de Cochilo"] = {
61812,
},
["Recheado com Peru"] = {
61813,
},
["Cochilando"] = {
61814,
},
["Coelho!"] = {
61815,
},
["Mea Culpa"] = {
61817,
},
["Manabonkado!"] = {
61819,
61834,
},
["Ovo Colorido Brilhante"] = {
61820,
1216789,
},
["No prato – Mirtilos, Visual de Arremessar"] = {
61821,
},
["No prato – Peru, Visual de Arremessar"] = {
61822,
},
["No prato – Farofa, Visual de Arremessar"] = {
61823,
},
["No prato – Batatas Doces, Visual de Arremessar"] = {
61824,
},
["No prato – Torta, Visual de Arremessar"] = {
61825,
},
["No prato – Visual de Comer"] = {
61826,
},
["Vasculhe os cadáveres: Criar Capa de Pertences Pessoais do Caça-magos"] = {
61832,
},
["Porções de Mirtilo"] = {
61841,
},
["Porções de Peru"] = {
61842,
},
["Porções de Farofa"] = {
61843,
},
["Porções de Batata Doce"] = {
61844,
},
["Porções de Torta"] = {
61845,
},
["O Espírito da Partilha"] = {
61849,
},
["Ajudante Senta"] = {
61853,
61854,
},
["Urso Bebê da Blizzard"] = {
61855,
},
["Coleira do Ajudante de Fita Vermelha"] = {
61856,
},
["Coleira do Apolo"] = {
61857,
},
["Arena 1 Resil"] = {
61860,
61861,
},
["Atirar com Rifle de Ar"] = {
61862,
61866,
61880,
65577,
67532,
67533,
},
["Verificação de Conquista"] = {
61863,
72706,
72830,
72888,
94756,
99763,
101091,
124356,
124979,
125625,
125724,
134232,
139051,
139264,
148305,
178604,
356231,
389036,
392312,
451880,
1233487,
1276226,
1280939,
},
["Bola Flamejante"] = {
61864,
61865,
62697,
63964,
63971,
66878,
},
["[PH] Squirt Gun"] = {
61868,
},
["Ensopado"] = {
61870,
107801,
228013,
228209,
231770,
241511,
1282404,
1307352,
},
["Salvem a árvore!: Evocar Sombra de Shadumbra"] = {
61872,
},
["Casinho de Primavera"] = {
61875,
},
["Tentáculos Elétricos"] = {
61883,
61884,
61886,
61887,
63485,
63486,
76366,
76855,
},
["Resíduo Crepuscular"] = {
61885,
},
["Poder Subjugador"] = {
61888,
64637,
90551,
189540,
189541,
201464,
211836,
211848,
211851,
211856,
211857,
211858,
211859,
211860,
211865,
211866,
211868,
211869,
211934,
245404,
266180,
271705,
271711,
314826,
353242,
389011,
425017,
425018,
425022,
462813,
1228502,
1228506,
1228510,
1270330,
},
["Derretimento"] = {
61889,
68392,
98646,
98649,
136479,
352589,
},
["Alta Voltagem"] = {
61890,
61892,
63498,
63525,
63526,
260890,
338131,
378257,
378258,
461248,
461524,
461525,
1220977,
1220979,
1220985,
},
["Partículas Espirituais (verde – Base)"] = {
61894,
},
["Marisco de Casca Mole"] = {
61898,
},
["Forçar Reação 1"] = {
61899,
88235,
},
["Soco da Fusão"] = {
61903,
63493,
},
["Agro Aleatório Periódico (5 s)"] = {
61906,
},
["Efeito de Agro Aleatório"] = {
61907,
},
["Agro Aleatório Periódico (10 s)"] = {
61910,
},
["No prato – Mirtilos, Visual de Arremessar, Saltar"] = {
61925,
},
["No prato – Torta, Visual de Arremessar, Saltar"] = {
61926,
},
["No prato – Farofa, Visual de Arremessar, Saltar"] = {
61927,
},
["No prato – Peru, Visual de Arremessar, Saltar"] = {
61928,
},
["No prato – Batatas Doces, Visual de Arremessar, Saltar"] = {
61929,
},
["Visão de Peru"] = {
61931,
},
["Visual de antes da Luta do Canal de Raios"] = {
61942,
},
["Evocação do Congelamento Instantâneo"] = {
61970,
61989,
},
["Fingir de Morto Permanente (Afogado + Atordoado)"] = {
61971,
},
["Usar Cornucópia"] = {
61972,
},
["Runa de Poder"] = {
61973,
61974,
61975,
63513,
64320,
116011,
116014,
162112,
162113,
163299,
163301,
178775,
178776,
183158,
230249,
342130,
342172,
},
["Verificação de Estar Morto"] = {
61976,
},
["Vestido Elegante"] = {
61980,
403604,
},
["Asteroide"] = {
61984,
61985,
},
["Corcinho"] = {
61991,
},
["Corrupção e Imolação Aprimoradas (Atualizado)"] = {
61992,
},
["Lampejo Aprimorado"] = {
61995,
1244340,
},
["Falcodrago Azul"] = {
61996,
},
["Falcodrago Vermelho"] = {
61997,
},
["Reviver Aliado"] = {
61999,
461621,
},
["Periódico do Fedegoso"] = {
62000,
},
["Fedegoso Passivo"] = {
62001,
},
["Fedegoso Apaixonado"] = {
62002,
},
["Visual de surgimento de Buraco Negro"] = {
62003,
},
["Coração Partido do Fedegoso"] = {
62004,
},
["Chamador de Perus"] = {
62012,
},
["Cosmético – Coração Partido"] = {
62013,
},
["Contador de Perus"] = {
62014,
},
["[PH] Kill Counter Visual"] = {
62015,
},
["Carregar Orbe"] = {
62016,
},
["Runa de Evocação"] = {
62019,
62020,
62273,
215189,
236460,
236461,
236468,
236469,
236705,
236773,
},
["[PH] Kill Counter Visual Max"] = {
62021,
},
["Respirar Fundo"] = {
62022,
290289,
339793,
339794,
},
["Estalar Dedos"] = {
62023,
},
["Alongar"] = {
62024,
},
["Teste de Força 4"] = {
62025,
},
["Teste de Aumento de Força"] = {
62026,
},
["Teste de Canal de Força"] = {
62027,
},
["Pré-requisito Final para Teste de Força"] = {
62028,
},
["Pulmões Cheios!"] = {
62029,
},
["Sopro Petrificante"] = {
62030,
63980,
80942,
164913,
164914,
164949,
164950,
173175,
173176,
176470,
176473,
192269,
192270,
216065,
325030,
325031,
452926,
},
["Dedos Estalados!"] = {
62031,
},
["Alongado"] = {
62032,
},
["Frio Penetrante"] = {
62038,
62039,
62188,
66013,
136917,
136991,
136992,
137579,
137580,
166057,
334678,
356666,
356667,
356668,
377056,
378919,
413330,
413331,
},
["Bonequinha de Trapos Verde"] = {
62040,
},
["Feriado – Conquista de Jardinova de Evocar Ovo de Jardinova"] = {
62041,
},
["Solstício – Ahune – MORRE, Conquista"] = {
62043,
},
["Torta de Abóbora"] = {
62044,
66036,
},
["Peru Assado Lentamente"] = {
62045,
66037,
},
["Criar Peru Inteiro"] = {
62047,
},
["Falcolapso Illidari"] = {
62048,
},
["Chutney de Mirtilo"] = {
62049,
66035,
},
["Farofa de Pão de Especiarias"] = {
62050,
66038,
},
["Batata Doce Caramelizada"] = {
62051,
66034,
},
["Elemental do Raio Passivo"] = {
62052,
63492,
},
["Pele Quebradiça"] = {
62055,
},
["Garra de Pedra"] = {
62056,
62166,
63981,
63985,
64290,
64292,
84593,
},
["Choque Rúnico"] = {
62057,
62058,
62465,
},
["Holiday Mount Aura"] = {
62059,
},
["Montaria de Festa"] = {
62061,
},
["Montaria da CervaFest"] = {
62062,
},
["Controle da Torre"] = {
62064,
},
["Evocar Mula Fiel"] = {
62067,
},
["Que façam guano nas calças!: Lançar Feitiço 1 no Alvo do Mestre"] = {
62068,
},
["Resultado do Teste de Força Anim"] = {
62072,
},
["Fogos de Artifício de Teste de Força, Pequeno"] = {
62074,
},
["Fogos de Artifício de Teste de Força, Médio"] = {
62075,
},
["Mula de Carga"] = {
62076,
255379,
371978,
},
["Fogos de Artifício de Teste de Força, Grande"] = {
62077,
},
["Braçadeiras de Ciclone Frenético"] = {
62081,
},
["Bunny Firework Aura, large"] = {
62082,
},
["Bunny Firework Aura, medium"] = {
62083,
},
["Bunny Firework Aura, small"] = {
62084,
},
["Teste de Força"] = {
62085,
},
["Teste de Força, Canal de Fogos de artifício, Grande"] = {
62086,
},
["Logro do Infiltrador"] = {
62088,
},
["Sapatos Brilhantes"] = {
62089,
},
["Criar Fardo de Ervas Abençoadas"] = {
62090,
},
["Ramalhete Abençoado"] = {
62092,
},
["A travessia dos espíritos: Espírito 1 de Trovejius Tecevento"] = {
62094,
},
["Borrifo do Oráculo"] = {
62103,
},
["Zarabatana de To'kini"] = {
62105,
},
["Caudas para cima!: Evocar Leopardo Glacial Fêmea"] = {
62108,
},
["Caudas para cima!: Aura"] = {
62109,
},
["Caudas para cima!: Mestre de Gênero"] = {
62110,
},
["Doce Surpresa"] = {
62112,
},
["Forçar Amostra de Carcaça de Urso em Decomposição"] = {
62113,
},
["Fluxo de Conhecimento"] = {
62114,
},
["Força dos Titãs"] = {
62115,
},
["Caudas para cima!: Evocar Ursa Pata de Gelo"] = {
62116,
},
["Caudas para cima!: Forçar Evocação de Leopardo"] = {
62117,
},
["Caudas para cima!: Forçar Evocação de Urso"] = {
62118,
},
["Ato de Bravura"] = {
62124,
210487,
221710,
247956,
420095,
},
["Soprar Trompa da Fúria Elemental"] = {
62125,
},
["Force Cast Horn of Elemental Fury"] = {
62128,
},
["Cinturão Estelar"] = {
62134,
},
["Teleporte para Dentro do Castelo Violeta"] = {
62138,
62139,
},
["Animal Cativo: Forçar Lançamento da Jaula"] = {
62141,
},
["Destrancando Jaula de Animal"] = {
62143,
},
["Captive Animal: Dummy from Player"] = {
62144,
},
["A travessia dos espíritos: Espírito 2 de Trovejius Tecevento"] = {
62145,
},
["Bravura Inabalável"] = {
62146,
},
["Defesa de Toque Gélido Aumentada"] = {
62147,
},
["A travessia dos espíritos: Espírito 3 de Trovejius Tecevento"] = {
62149,
},
["A travessia dos espíritos: Espírito da Sentinela Elissa Brisastral 1"] = {
62150,
},
["A travessia dos espíritos: Espírito da Sentinela Elissa Brisastral 2"] = {
62151,
},
["A travessia dos espíritos: Espírito da Sentinela Elissa Brisastral 3"] = {
62152,
},
["A travessia dos espíritos: Espírito de Taldan 1"] = {
62153,
},
["Aumento de Velocidade"] = {
62471,
78969,
},
["A travessia dos espíritos: Espírito de Taldan 2"] = {
62154,
},
["A travessia dos espíritos: Espírito de Taldan 3"] = {
62155,
},
["A travessia dos espíritos: Espírito de Caylais Plumaluna 1"] = {
62156,
},
["Gárgula Litopele"] = {
62157,
333118,
},
["Runa da Gárgula Litopele"] = {
62158,
},
["A travessia dos espíritos: Espírito de Caylais Plumaluna 2"] = {
62159,
},
["A travessia dos espíritos: Espírito de Caylais Plumaluna 3"] = {
62160,
},
["Martelos são para quebrar: Aura do Vilão"] = {
62164,
},
["Validar Táxi para Perfídia"] = {
62167,
},
["Estado de Portal de Nova Instância Roxa"] = {
62170,
},
["[DND] Darkmoon Cannon Target Area Aura A"] = {
62171,
},
["Recém-disparado por Canhão!"] = {
62172,
},
["Na mosca!"] = {
62173,
},
["[DND] Darkmoon Cannon Target Area Aura B"] = {
62174,
},
["Ótimo Disparo!"] = {
62175,
},
["Botas Rasgavento"] = {
62176,
},
["Perneiras Rasgavento"] = {
62177,
},
["Darkmoon Cannon Target Area Aura C"] = {
62178,
},
["Disparo Ruim!"] = {
62179,
},
["[DND] Landing Result!"] = {
62180,
},
["Smoking de Primavera"] = {
62181,
},
["Ativar Orbe de Raios Periódico"] = {
62184,
},
["Gatilho de Buraco Negro"] = {
62185,
},
["Orbe de Raios Carregado"] = {
62186,
},
["Aterrissagem!"] = {
62187,
},
["Evocar Buraco Negro"] = {
62189,
},
["Evoque o trovão: Aura de Passageiro Espírito"] = {
62191,
},
["Cosmético – Visual de Estado de Trilha de Corrente"] = {
62192,
101511,
105561,
110643,
120522,
},
["Evoque o trovão: Canal de Espírito"] = {
62193,
},
["Evoque o trovão: Explosão de Espírito"] = {
62194,
},
["Call Down the Thunder: Vortex Bunny Whirlwind"] = {
62197,
},
["Blindagem de Titânio"] = {
62201,
62202,
},
["Raio de Sol Instável"] = {
62207,
62211,
62216,
62221,
62243,
62449,
62450,
62866,
62868,
62921,
64088,
},
["Fotossíntese"] = {
62209,
274902,
278185,
278186,
278188,
},
["Espelhar Nome"] = {
62214,
143241,
143242,
283706,
378145,
389246,
},
["Surtos de Mana"] = {
62215,
},
["Eliminar Arco Voltaico"] = {
62222,
},
["Bunny Firework Aura, controller"] = {
62223,
},
["Cadeia de Vórtices"] = {
62232,
},
["Explosão Elétrica Instável"] = {
62238,
},
["Fluxo Folhalume"] = {
62239,
62251,
62252,
62262,
},
["Clarão Solar"] = {
62240,
62920,
64087,
165287,
165288,
222419,
1253367,
1254329,
1254330,
1254332,
1281876,
},
["Campo Paralisador"] = {
62241,
63540,
},
["Prisma Gelado"] = {
62242,
},
["Bala de canhão!"] = {
62244,
},
["Recarga do Fluxo Folhalume"] = {
62255,
},
["Espada Titã"] = {
62257,
},
["Cooldown: Creature Special 1 (2s)"] = {
62258,
},
["Recarga do Fluxo Folhalume 2"] = {
62260,
},
["[DND] Tonk Target Tracker"] = {
62264,
},
["Rastreador de Alvo de Tonk"] = {
62265,
},
["Gatilho 003 Ajudantes"] = {
62266,
},
["Runa da Morte"] = {
62269,
63490,
211040,
},
["Amplificadores de Cura Inquebráveis"] = {
62271,
},
["Centelha de Raelorasz"] = {
62272,
},
["Raízes de Ferro"] = {
62275,
62282,
62283,
62284,
62438,
62439,
62861,
62862,
62929,
62930,
63598,
64229,
},
["Bainha de Relâmpagos"] = {
62276,
},
["Carregador do Orbe de Raios"] = {
62278,
},
["Participante Alvo de Tonk"] = {
62280,
},
["Autodestruição de Alvo"] = {
62281,
},
["Enxame de Espinhos"] = {
62285,
62931,
63239,
63552,
64060,
64071,
64072,
64073,
},
["Piche"] = {
62286,
62287,
111731,
111732,
111733,
111734,
111735,
115613,
377695,
377703,
},
["Piche Passivo"] = {
62288,
},
["Evoque o trovão: Efeito de Canal de Espírito"] = {
62291,
},
["Pancada Cósmica"] = {
62293,
62295,
62301,
62304,
62311,
64596,
64597,
64598,
252630,
252634,
366689,
},
["Holofote (Vermelho)"] = {
62296,
},
["Fúria de Hodir"] = {
62297,
62533,
},
["Ataque Simulado"] = {
62298,
},
["Estado Visual da Pancada Cósmica"] = {
62300,
},
["Dirigir Veículo (Proporcional ao Equipamento)"] = {
62309,
62455,
65030,
65031,
},
["Evoque o trovão: Feixe de Vórtice"] = {
62313,
},
["Cosmético – Abolir Magia (somente visual)"] = {
62314,
},
["Disparo Farpado"] = {
62318,
217200,
246152,
284228,
284253,
284254,
284255,
284257,
284258,
325234,
420474,
1282660,
1302769,
},
["Aura de Rapidez"] = {
62320,
221741,
221744,
},
["Golpe Rúnico"] = {
62322,
210764,
274773,
316239,
},
["Atirar Arpão"] = {
62323,
355179,
355282,
355283,
472490,
},
["Relâmpago Rúnico"] = {
62327,
62445,
199770,
199823,
},
["Recomposição Rúnica"] = {
62328,
62446,
},
["Esmagamento com Escudo"] = {
62332,
62420,
151010,
155575,
158658,
203360,
204041,
204311,
204312,
204313,
204319,
241774,
345109,
345188,
345189,
1217857,
},
["Aura de Atirar Arpão"] = {
62336,
},
["Casca Petrificada"] = {
62337,
62379,
62933,
164713,
},
["Barreira Rúnica"] = {
62338,
280010,
280132,
287976,
287978,
},
["Passageiro Carregado"] = {
62340,
},
["Lança Sônica"] = {
62342,
80555,
},
["Punhos de Pedra"] = {
62344,
162348,
162349,
394157,
394158,
394159,
456438,
},
["Ímpeto de Vapor"] = {
62346,
62355,
64871,
64872,
67797,
67798,
160194,
160195,
183923,
248783,
},
["Alvo de Buraco Negro Visual"] = {
62348,
},
["Worg Tartare"] = {
62350,
},
["Ossos Quebrados"] = {
62354,
62356,
149537,
157354,
},
["Derretido"] = {
62373,
62530,
62531,
252713,
288527,
},
["Perseguido"] = {
62374,
303524,
303526,
1293477,
1305858,
1305863,
1306257,
1306258,
1306274,
1306275,
},
["Fios do Títere 1"] = {
62377,
},
["Fios do Títere 2"] = {
62378,
},
["Quebradiço"] = {
62382,
119858,
187714,
187716,
187793,
192517,
201523,
214964,
236422,
270063,
374504,
374557,
386744,
386746,
386749,
386752,
396379,
396380,
436578,
436580,
436581,
436582,
462734,
1244248,
1249705,
},
["Inscrição Maior do Gladiador"] = {
62384,
},
["Essência do Folhaluminoso"] = {
62385,
62968,
65585,
65761,
},
["Essência do Litocasca"] = {
62386,
65590,
},
["Essência do Ramoférreo"] = {
62387,
62713,
65586,
},
["Alcance do Teleporte"] = {
62388,
},
["Evocar Orbe de Raios"] = {
62391,
267356,
},
["Destruição Elétrica"] = {
62392,
62393,
},
["Ventanias Flamejantes"] = {
62396,
63847,
460903,
460904,
460916,
},
["Aura de Rapidez Visual"] = {
62398,
},
["Circuito Sobrecarregado"] = {
62399,
},
["Salva de Mísseis"] = {
62400,
62401,
77477,
224018,
276997,
276998,
276999,
277000,
284175,
303156,
1253007,
1253008,
1253009,
1253010,
},
["Chama Calcinante"] = {
62402,
76246,
76247,
77840,
77966,
77974,
77982,
78384,
78385,
262405,
378438,
455875,
},
["Isca Explosiva 2.0"] = {
62405,
},
["Óleo Etéreo"] = {
62408,
62409,
},
["Elixir para Andar sobre as Águas"] = {
62410,
},
["Ventilar as Chamas"] = {
62412,
102522,
178456,
383845,
383846,
426950,
429617,
444318,
},
["Limpar Velas de Ignição"] = {
62416,
},
["Ajustar as Marchas"] = {
62419,
},
["Limpar Velas de Ignição!"] = {
62422,
},
["Ventilar as Chamas!"] = {
62423,
},
["Alterar as Marchas!"] = {
62424,
},
["Transferir Pressão para os Sistemas de Armas"] = {
62425,
},
["Transferir Pressão para as Rodas"] = {
62426,
},
["Carregado na Catapulta"] = {
62427,
},
["Carregar-se na Catapulta"] = {
62428,
64414,
},
["Absorver Fogo"] = {
62430,
76068,
81196,
},
["Ligar o Motor"] = {
62432,
62472,
},
["Manual de Engenharia do Demolidor"] = {
62433,
},
["Sair do Modo de Ajuda"] = {
62434,
},
["Eficiência do Motor"] = {
62435,
},
["Raízes de Ferro Fortalecidas"] = {
62440,
63601,
},
["Armadura de Perna Terrena"] = {
62447,
62448,
},
["Criar Correia do Gelito"] = {
62456,
},
["Estilhaços de Gelo"] = {
62457,
65370,
69425,
92203,
93527,
93532,
93535,
93542,
93543,
198544,
336591,
336593,
336600,
336603,
336879,
336880,
336881,
},
["Bônus de Poder Rúnico"] = {
62458,
},
["Poder Rúnico de Correntes de Gelo"] = {
62459,
},
["Monte de Neve"] = {
62463,
276092,
389794,
389823,
389831,
390171,
398721,
398722,
398734,
398735,
398736,
398737,
398738,
398739,
433364,
433365,
433373,
433374,
433375,
433376,
433377,
433378,
1234314,
1235841,
1237804,
1266178,
1266193,
},
["Área Segura"] = {
62464,
65705,
88350,
295569,
353117,
370481,
370482,
},
["Poder Drenado"] = {
62467,
},
["Trovão Ensurdecedor"] = {
62470,
},
["Recarregar Munição"] = {
62473,
133496,
},
["Desligamento dos Sistemas"] = {
62475,
},
["Pancadas Gélidas"] = {
62478,
62867,
63511,
63512,
64544,
64545,
},
["Coletar Engradado"] = {
62479,
62482,
67387,
183458,
},
["Granadas"] = {
62480,
62481,
},
["Canal da Essência do Litocasca"] = {
62483,
65589,
},
["Canal da Essência do Ramoférreo"] = {
62484,
65588,
},
["Canal da Essência do Folhaluminoso"] = {
62485,
65587,
},
["Lançar Granada"] = {
62486,
62487,
108298,
114152,
131414,
131415,
156294,
156655,
174530,
181987,
197699,
197706,
255011,
255248,
},
["Ativar Constructo"] = {
62488,
63850,
},
["Pirita Azul"] = {
62489,
68605,
},
["Lançar Barril de Pirita"] = {
62490,
},
["Broto de Teldrassil"] = {
62491,
62498,
62499,
62504,
},
["Granada de Choque"] = {
62492,
62645,
244722,
244729,
244737,
},
["Pirita Líquida"] = {
62494,
62496,
},
["Coletável"] = {
62495,
},
["Missão Chama Final Cumprida"] = {
62497,
},
["sdfds"] = {
62500,
},
["Estilhaçar Cofre"] = {
62501,
62502,
65272,
},
["Montar Arpão"] = {
62503,
},
["Disparo de Arpão"] = {
62505,
62509,
63524,
63657,
63658,
63659,
},
["Garrafa de Fogo Indômito"] = {
62506,
},
["Toque de Dominação"] = {
62507,
62565,
},
["Ursinho de Dun Morogh"] = {
62508,
},
["Morceguinho de Tirisfal"] = {
62510,
62545,
62547,
},
["Do pó vieste, ao pó voltarás: Incêndio de Cadáver de bathran"] = {
62511,
},
["Forçar Cabelo de Espreitaluna"] = {
62512,
},
["Escorpião de Durotar"] = {
62513,
62679,
},
["Relojobô de Alarme"] = {
62514,
},
["Force Moonstalker Hair Dummy"] = {
62515,
},
["Cordeiro de Elwynn"] = {
62516,
62703,
62704,
},
["Presença de Eluna"] = {
62517,
},
["Simulação da Presença de Eluna"] = {
62518,
},
["Harmonia com a Natureza"] = {
62519,
210590,
},
["Redução de 25 doses de Harmonia com a Natureza"] = {
62521,
},
["Redução de 2 doses de Harmonia com a Natureza"] = {
62524,
},
["Redução de 10 doses de Harmonia com a Natureza"] = {
62525,
},
["Toque de Eonar"] = {
62528,
62892,
},
["Garra do Conservador"] = {
62532,
},
["Boneco de Disparo de Arpão"] = {
62534,
},
["Beijo de Sapo"] = {
62536,
},
["Amor de Sapo"] = {
62537,
},
["Esporo Saudável Visual"] = {
62538,
},
["Ejetar Passageiro 2"] = {
62539,
64630,
90124,
},
["Guiar Veículo (Corda)"] = {
62540,
},
["Feromônios Potentes"] = {
62541,
64321,
},
["Moalita de Mulgore"] = {
62542,
62585,
62586,
},
["Transformação da Donzela do Lago Freixo"] = {
62550,
445881,
},
["Evocar Espada Fraxínea"] = {
62554,
},
["Beiratisco"] = {
62561,
62587,
62588,
},
["Açoitadeirazinha do Vale Ammen"] = {
62562,
},
["Vassoura Encantada"] = {
62564,
62570,
62571,
384789,
1215346,
1218618,
1230097,
},
["[DND] Scourge Minion Effect"] = {
62567,
},
["Evocação da Dádiva da Mãe da Vida"] = {
62568,
62869,
},
["Dádiva da Mãe da Vida"] = {
62572,
64185,
256338,
256351,
257619,
261239,
467892,
},
["Lança Bloqueada"] = {
62573,
},
["Protetor Labial Xô-verruga"] = {
62574,
445525,
},
["Quebra-escudo"] = {
62575,
62626,
64342,
64590,
64595,
64686,
65147,
66480,
68504,
},
["Dádiva da Mãe da Vida Visual"] = {
62579,
},
["Verrugas!"] = {
62581,
},
["Evocar Esporo Saudável - NO"] = {
62582,
},
["Cura da Mãe da Vida"] = {
62584,
},
["Fúria da Natureza"] = {
62589,
62590,
63570,
63571,
65455,
114997,
154058,
168040,
169574,
169575,
176264,
179119,
179120,
207674,
215099,
219275,
248083,
248521,
248522,
354161,
354163,
364931,
370695,
370701,
370704,
372381,
381655,
420334,
423719,
423862,
423863,
470478,
474150,
1214234,
1258976,
},
["Criatura - Evocar Esporo Saudável (NE)"] = {
62591,
},
["Criatura - Evocar Esporo Saudável (SE)"] = {
62592,
},
["Criatura - Evocar Esporo Saudável (SO)"] = {
62593,
},
["Galhardete do Campeão de Ventobravo"] = {
62594,
62727,
62728,
},
["Galhardete do Aspirante de Ventobravo"] = {
62595,
},
["Galhardete do Valente de Ventobravo"] = {
62596,
},
["Lança Dríade"] = {
62599,
},
["Atingido por Lança!"] = {
62607,
387155,
},
["Escudeiro Argênteo"] = {
62609,
258663,
},
["Picada do Escorpião de Durotar"] = {
62610,
},
["Evocar Hipogrifo com Script"] = {
62616,
},
["Forçar Lançamento Evocar Hipogrifo com Script"] = {
62617,
},
["Palavra de Poder: Barreira"] = {
62618,
81782,
115725,
146810,
204756,
204760,
},
["Feromônios"] = {
62619,
122835,
123092,
123100,
123109,
123118,
123808,
128573,
129815,
129817,
130662,
357145,
357149,
},
["Pedestal TAR – Treinamento, Cavaleiro da Morte"] = {
62621,
},
["Pedestal TAR – Forja Rúnica"] = {
62622,
},
["Raio Solar"] = {
62623,
62872,
64201,
78675,
78808,
81261,
97547,
122780,
122782,
122789,
129888,
129889,
129891,
165282,
165283,
165286,
177454,
295521,
295532,
295533,
300660,
300678,
300682,
311930,
313030,
420231,
420235,
421399,
421934,
421935,
421936,
422955,
422957,
1244290,
1254669,
1261573,
1264225,
1264226,
1264227,
},
["Incendiar Suprimentos Lança Partida"] = {
62624,
},
["PNJ Bônus de Acerto"] = {
62627,
},
["Medo em Si Mesmo"] = {
62628,
68326,
},
["Apresentar Oferenda"] = {
62629,
},
["PNJ - Gatilho de Término do Temporizador de Luta"] = {
62638,
},
["Visual da Açoitadeira Tormentosa"] = {
62639,
},
["Visual da Açoitadeira Tormentosa 2"] = {
62640,
},
["Curvatura para Cima de Visual de Raio Aleatório v2.0"] = {
62641,
},
["Efeito de Curvatura para Cima de Visual de Raio Aleatório"] = {
62642,
},
["Agrilhoar"] = {
62646,
88797,
158208,
158210,
158212,
158213,
248627,
248690,
374638,
374655,
388523,
389080,
},
["Guardião Ativo"] = {
62647,
},
["Açoite de Raio"] = {
62648,
62939,
78460,
87762,
87765,
88963,
131788,
139771,
},
["Fortitude de Gelo"] = {
62650,
},
["Carga de Evasiva"] = {
62656,
},
["Tournament - Quest - Charge Dummy Hit"] = {
62658,
},
["Torrente de Escuridão"] = {
62662,
65768,
175763,
184098,
},
["Casca Endurecida"] = {
62663,
62664,
64190,
64191,
92166,
128406,
129787,
144203,
210282,
240315,
256069,
265169,
330500,
337656,
1232738,
},
["Vulnerável!"] = {
62665,
62891,
},
["Aliança: Ver Invisibilidade de Batedor Thaelrid"] = {
62667,
},
["Batedor Thaelrid: Missão de Invisibilidade Específica de Zona 1"] = {
62668,
},
["Resiliência da Natureza"] = {
62670,
},
["Velocidade de Invenção"] = {
62671,
},
["Tournament - Quest - Block Dummy Hit"] = {
62672,
},
["Tournament - Quest - Special Attack Dummy Hit"] = {
62673,
},
["Mecanopiu"] = {
62674,
62675,
62676,
},
["[DND] Scourge Lt. Aura"] = {
62677,
},
["Evocar Aliados de Natureza"] = {
62678,
62873,
},
["Jatos Flamejantes"] = {
62680,
62681,
63472,
175575,
175576,
175577,
175579,
177554,
278115,
308939,
},
["Detonação de Carga de Profundidade"] = {
62682,
},
["Crédito de Morte de Murloc"] = {
62683,
},
["Pulso de Contagem Regressiva de Carga de Profundidade"] = {
62684,
},
["Evocar Onda - 1 Monstro"] = {
62685,
},
["Evocar Onda - 3 Monstros"] = {
62686,
},
["Efeito de Evocar Onda - 10 Monstros"] = {
62687,
},
["Evocar Onda - 10 Monstros"] = {
62688,
},
["Pulso de Agro Murloc"] = {
62689,
},
["Tiro de Arco de Defensor de Mor'shan"] = {
62691,
},
["Aura de Desespero"] = {
62692,
64848,
365235,
365636,
},
["Forçar Lançamento Vínculo de Visão"] = {
62694,
},
["Vincular Visão a Carga de Profundidade"] = {
62695,
},
["Estado de Disparar Arpão"] = {
62696,
},
["[DND] Mount force Master to End Duel"] = {
62698,
},
["Lobo da Floresta de Elwynn"] = {
62701,
},
["Conserto Automático"] = {
62705,
354668,
},
["Contra-ataque!"] = {
62709,
},
["Aura de Estocada de Partir o Homem Forte"] = {
62710,
},
["Visual de evocação vermelha"] = {
62715,
},
["Cadinho de Fundição"] = {
62717,
63477,
65720,
65722,
65723,
},
["Estado de Banimento Branco Largo"] = {
62718,
},
["Estado de Banimento Verde Largo"] = {
62720,
},
["Tournament - Mounted Melee - GOSSIP - Initiate Combat"] = {
62722,
},
["Vitória Corpo-a-corpo Montada"] = {
62724,
62770,
62771,
62996,
63049,
63516,
63596,
},
["Tournament - Mounted Melee - MOUNT IS DEAD - End Combat"] = {
62726,
},
["Evocar Carga de Profundidade"] = {
62730,
},
["Endurecido"] = {
62733,
67727,
67741,
82839,
169302,
169570,
179785,
192188,
353998,
354001,
354003,
363213,
363214,
1299650,
},
["Estandarte de Ventobravo"] = {
62736,
},
["Estandarte de Altaforja"] = {
62737,
},
["Estandarte de Sen'jin"] = {
62738,
},
["Estandarte de Darnassus"] = {
62739,
},
["Estandarte da Exodar"] = {
62740,
},
["Estandarte de Gnomeregan"] = {
62741,
},
["Estandarte de Orgrimmar"] = {
62742,
},
["Estandarte da Cidade Baixa"] = {
62743,
},
["Estandarte de Luaprata"] = {
62744,
},
["Estandarte do Penhasco do Trovão"] = {
62745,
},
["Brutinho Argênteo"] = {
62746,
258683,
258685,
},
["Muralha de Fogo Cervo"] = {
62756,
},
["Modificador de custo de Concentração em ataque básico"] = {
62762,
},
["Quebrar Maldição de Gelo"] = {
62767,
},
["Criar Tabardo dos Céus Estivais"] = {
62768,
},
["Criar Tabardo das Chamas Estivais"] = {
62769,
},
["Evocar Espírito de Gorat"] = {
62772,
},
["Evocar Corcel do Torneio"] = {
62774,
},
["Descontrole Timpânico"] = {
62775,
62776,
},
["Arremessar Zagaia"] = {
62778,
77663,
311792,
317875,
317876,
319411,
319924,
322143,
324309,
342500,
351082,
351185,
364955,
},
["Evocar Carneiro do Torneio"] = {
62779,
},
["Evocar Mecanostruz do Torneio"] = {
62780,
},
["Evocar Elekk do Torneio"] = {
62781,
},
["Evocar Sabre-da-noite do Torneio"] = {
62782,
},
["Evocar Lobo do Torneio"] = {
62783,
},
["Evocar Raptor do Torneio"] = {
62784,
},
["Evocar Kodo do Torneio"] = {
62785,
},
["Evocar Falcostruz do Torneio"] = {
62786,
},
["Evocar Cavalo de Guerra do Torneio"] = {
62787,
},
["Forçar Tufo de Crina de Corça Mosqueada"] = {
62788,
},
["Sobrecarga do Coração"] = {
62789,
},
["Orbe de Energia"] = {
62790,
62826,
132809,
474308,
474396,
1244531,
},
["Tiro com Arco de Gorat"] = {
62792,
},
["Arpoado"] = {
62794,
153701,
259821,
259823,
295171,
},
["Desequilibrado"] = {
62798,
62799,
301163,
301164,
318071,
},
["Eliminar Missões de Espírito"] = {
62802,
},
["Missão de Vinculação Ritual Cumprida"] = {
62803,
},
["Comandante do Esquadrão de Sentinelas"] = {
62805,
},
["Puxar"] = {
62806,
193997,
193998,
345892,
351320,
351328,
351330,
395744,
395745,
430193,
430197,
441481,
1287372,
1287373,
1287377,
1287378,
1287389,
1287390,
1287549,
1287550,
1289550,
1289552,
1289562,
1289563,
1309239,
1309240,
},
["Luz Estelar"] = {
62807,
87854,
411017,
411018,
411019,
1238333,
},
["Área em Chamas do Impacto do tiro de Arco"] = {
62811,
},
["Formação de Val'anyr, o Martelo dos Reis Antigos"] = {
62812,
},
["Dar Linha"] = {
62813,
},
["Evocar Elendilad"] = {
62814,
},
["Script de Evocação de Elendilad"] = {
62815,
},
["IA Lançar Evocar Elendilad"] = {
62816,
},
["Manto de Cenarius"] = {
62817,
},
["Fogo Tórrido"] = {
62819,
62821,
},
["Destrancando Jaula do Torturador"] = {
62820,
},
["Conjurar Fogo Tórrido"] = {
62823,
},
["Iniciar Escolta: Forçar Lançamento da Jaula da Lança Partida"] = {
62824,
},
["Start Escort: Dummy from Player"] = {
62825,
},
["Recarregar Robô"] = {
62828,
62831,
62835,
},
["Um pelotão para chamar de seu: Evocar Sentinelas"] = {
62830,
},
["Reparo Fragmentado"] = {
62832,
},
["Brigando com o Peixe"] = {
62833,
},
["Cabum!"] = {
62834,
189724,
260419,
342729,
342764,
384377,
407701,
407715,
407838,
407839,
419629,
419630,
419631,
419632,
431263,
},
["Imbuído em Fundição"] = {
62836,
63536,
},
["Em respeito aos mortos: Criar Capa de Martelo Sagrado de Firo"] = {
62837,
},
["Em respeito aos mortos: Criar Martelo Sagrado de Firo"] = {
62838,
},
["Em respeito aos mortos: Criar Capa do Livro Devocionário do Purificador"] = {
62839,
},
["Carga de Contra-ataque"] = {
62846,
64454,
},
["Aparência de PNJ - Valente 02"] = {
62847,
},
["Visual de Reviver da Açoitadeira"] = {
62848,
},
["Visual de Reviver da Água da Açoitadeira"] = {
62849,
},
["Imbuir Sangue"] = {
62850,
263021,
},
["Visual de Reviver Açoitadeira Tormentosa"] = {
62851,
},
["Aparência de PNJ - Campeão 01"] = {
62852,
},
["Lança Equipada"] = {
62853,
},
["Machado de Lenhador"] = {
62854,
},
["Cortar lenha"] = {
62855,
63995,
259520,
259521,
272102,
272103,
},
["Tigre de Balanço"] = {
62857,
107926,
135007,
135008,
135009,
},
["Feitiço de Teste de Dinah"] = {
62858,
},
["Evocar Sabre-da-noite Possuído"] = {
62860,
64405,
64406,
64407,
65150,
65151,
66158,
},
["Em respeito aos mortos: Aura de Aviso Simulada"] = {
62864,
},
["Míssil Gatilho da Dádiva da Mãe da Vida"] = {
62870,
},
["Duelo Montado"] = {
62875,
},
["Agro Inicial do Congelamento Instantâneo de Hodir"] = {
62878,
62879,
},
["Raio de Ligação"] = {
62881,
},
["MARTELO!"] = {
62882,
62886,
62913,
},
["REVÉS!"] = {
62883,
62887,
},
["APARAR!"] = {
62884,
},
["Montar Brucutu"] = {
62885,
62896,
},
["CONTRA-ATAQUE!"] = {
62888,
62889,
},
["Crédito pela Morte de Montar Brucutu"] = {
62890,
},
["Raio Celestial Azul"] = {
62893,
63769,
},
["Raio Celestial Vermelho"] = {
62894,
63772,
},
["Raio Celestial Verde"] = {
62895,
63771,
64117,
},
["Raio Celestial Elétrico"] = {
62897,
63773,
},
["Estado de Alvo de Raio"] = {
62898,
62914,
114581,
127658,
},
["Inferno de Mimiron"] = {
62909,
62910,
},
["Evocar Anão Navalhada"] = {
62916,
},
["Cosmético – Visual de Raízes Enredantes"] = {
62923,
},
["Evocar Anão de Ferro Guardião"] = {
62926,
},
["Diamante Preto Prismático"] = {
62941,
},
["Fortificação Rúnica"] = {
62942,
},
["Rebenta-trem de Corda"] = {
62943,
62949,
},
["Freya Evocar Cofre"] = {
62950,
62952,
62953,
62954,
62955,
62956,
62957,
62958,
},
["Aura de Evocação do Brucutu"] = {
62966,
},
["Glifo de Surto Estelar"] = {
62971,
},
["EM GUARDA!"] = {
62972,
},
["Ataque com Espada de Espuma"] = {
62973,
},
["Buzina Sônica"] = {
62974,
184244,
377697,
},
["Pilar Elétrico"] = {
62976,
63238,
140118,
},
["Evocar Guardião"] = {
62978,
62979,
63031,
75937,
87127,
144973,
301974,
301976,
302619,
302640,
307988,
307989,
307990,
307992,
307994,
307996,
307998,
317522,
318879,
1287927,
1287940,
},
["Missão Proteger Caravana Cumprida"] = {
62980,
},
["Concocção não Banhada"] = {
62981,
},
["Olhar Mortal"] = {
62983,
},
["Cavalete para Espada de Espuma"] = {
62985,
},
["Corrente da Mão Esquerda Cosmética"] = {
62988,
},
["Tournament - Mounted Melee - DISMOUNT sanctuary - End Combat"] = {
62989,
},
["Cortar Árvore"] = {
62990,
64605,
210574,
210586,
},
["Paulada!"] = {
62991,
426883,
432135,
456823,
1233209,
},
["Corrente da Mão Direita Cosmética"] = {
62992,
},
["Imbuir"] = {
62993,
241007,
314151,
315696,
319481,
320467,
323924,
344528,
387618,
387619,
454691,
1264047,
},
["Derrota com Espada de Espuma"] = {
62994,
},
["Vitória Corpo a Corpo Montada"] = {
62995,
},
["Impacto de Plasma"] = {
62997,
64529,
64542,
},
["Atordoamento do Flagelo"] = {
62999,
},
["Pisotear Flagelo"] = {
63000,
63001,
},
["[DND] NPC Slow"] = {
63004,
},
["Desafiante"] = {
63005,
241963,
241965,
445538,
},
["Feromônios de Agregação"] = {
63006,
},
["Feromônios Guardiões"] = {
63007,
},
["Peão Simulado 00"] = {
63011,
},
["Feromônio Liberador"] = {
63012,
},
["Deslocar Raízes"] = {
63013,
63017,
63019,
63044,
},
["Destino: Astranaar: Personagem Forçar Lançamento de Fofoca"] = {
63020,
},
["Montando o Sabre-da-noite em direção a Astranaar"] = {
63021,
},
["Destino: Astranaar: Evocar Sabre-da-noite de Avana"] = {
63022,
},
["Bomba de Gravidade"] = {
63024,
63025,
64233,
64234,
209869,
209870,
209871,
227738,
227739,
227741,
235061,
1224429,
},
["Evocar PNJ Aspirante do Torneio"] = {
63026,
},
["Forçar Lançamento"] = {
63028,
63127,
63171,
63172,
63174,
63175,
153281,
153289,
153685,
153765,
154069,
154338,
154342,
154387,
154408,
154684,
154984,
155011,
155013,
155391,
155543,
155549,
155563,
155619,
155889,
156549,
156788,
157918,
159184,
164660,
164663,
164682,
164972,
164994,
167560,
169325,
216169,
216175,
262030,
366296,
},
["Ferver Ominosamente"] = {
63030,
267309,
},
["Jogador em Montaria de Torneio"] = {
63034,
},
["Remover Aura Montada"] = {
63035,
},
["Ataque de Foguete"] = {
63036,
63041,
63681,
64064,
64402,
65034,
},
["Garra Letal"] = {
63037,
},
["Mirar Lançamento de Evocar Madeira"] = {
63040,
},
["Evocar Madeira"] = {
63043,
260638,
260640,
260642,
270701,
270702,
270703,
279145,
287383,
287384,
},
["Morteiro de Arpões"] = {
63045,
},
["Efeito do Morteiro de Arpões"] = {
63046,
},
["Açoite do Guardião"] = {
63047,
63550,
},
["Cosmético – Faíscas do Saque"] = {
63048,
92376,
111640,
159992,
},
["Sanidade"] = {
63050,
63786,
287740,
307831,
308997,
316295,
317324,
318335,
318336,
},
["Furtividade do Espreitador do Vale Gris"] = {
63051,
},
["Evocar Espreitador do Vale Gris"] = {
63052,
},
["Quest Credit - Trigger - Aspirant"] = {
63053,
},
["Aparecimento de Lorien"] = {
63054,
},
["Polinizar"] = {
63059,
},
["Quest Credit - Trigger - 01"] = {
63060,
63597,
},
["Quest Credit - Trigger - 02"] = {
63061,
},
["Quest Credit - Trigger - 03"] = {
63062,
},
["Quest Credit - Trigger - 04"] = {
63063,
},
["Quest Credit - Trigger - 05"] = {
63064,
},
["Investigar Túmulo"] = {
63070,
},
["Serpent Artifact Credit"] = {
63071,
},
["Crédito de Artefato Sandália"] = {
63073,
},
["Liberty Artifact Credit"] = {
63074,
},
["Crédito de Artefato Tabuleta"] = {
63075,
},
["Evocar Vapores de Saronita"] = {
63081,
},
["Vincular Vida"] = {
63082,
63559,
},
["Sabre-da-noite de Avana: Abandonar Veículo"] = {
63083,
},
["Visual da Nuvem Agourenta"] = {
63084,
},
["Vínculo da Vida Partido"] = {
63085,
},
["Flechadas no Peito"] = {
63088,
},
["Nuvem de Saronita Visual"] = {
63096,
},
["Sabre-da-noite de Luara: Abandonar Veículo"] = {
63098,
},
["Destino: Astranaar: Evocar Sabre-da-noite de Luara"] = {
63099,
},
["Montando o Sabre-da-noite em direção ao Entreposto de Maestra"] = {
63100,
},
["Sentinela Luara: Personagem Forçar Lançamento de Fofoca"] = {
63101,
},
["Validar Jogador"] = {
63103,
63104,
63105,
},
["Exército dos Mortos (Aparecimento)"] = {
63107,
},
["Gorka Simulado 00"] = {
63110,
},
["Lança Gélida"] = {
63111,
63562,
298574,
299222,
299235,
299414,
356414,
},
["Evocar Anões de Ferro"] = {
63114,
63115,
63116,
63968,
63969,
63970,
},
["Bloqueio!"] = {
63119,
64192,
},
["Insano"] = {
63120,
64464,
},
["Eliminar Insano"] = {
63122,
},
["Incapacitar Maloric"] = {
63124,
},
["Revistar Maloric"] = {
63125,
63126,
},
["Escudo Nível 1"] = {
63130,
},
["Escudo Nível 2"] = {
63131,
},
["Escudo Nível 3"] = {
63132,
},
["Eliminar Cargas"] = {
63133,
},
["Bênção de Sara"] = {
63134,
63745,
},
["Evocar Anão de Ferro Vigia"] = {
63135,
},
["Abraço do Inverno"] = {
63136,
63564,
},
["Summon Valiant Test"] = {
63137,
63173,
},
["Fervor de Sara"] = {
63138,
63747,
},
["Evocar Campeão de Teste"] = {
63144,
63176,
},
["Evocar Ânimus de Saronita"] = {
63145,
},
["Incapacitar Maloric (Jogador)"] = {
63146,
},
["Raiva de Sara"] = {
63147,
63744,
},
["Terra Violenta"] = {
63149,
63547,
172347,
},
["Ajuda nunca é demais: Abandonar Veículo"] = {
63153,
},
["Rachadura no Solo"] = {
63154,
63157,
63548,
},
["Evocar Gorka"] = {
63155,
},
["Gatilho da Rachadura no Solo"] = {
63159,
},
["Ajuda nunca é demais: Evocar Elekk de Palannaar"] = {
63160,
},
["Ajuda nunca é demais: Personagem Forçar Lançamento de Fofoca"] = {
63161,
},
["Evocar Brucutu II"] = {
63162,
},
["Usar Bridão Encantado"] = {
63163,
},
["Montando o Elekk em direção a Cantilenda"] = {
63164,
},
["Proficiência em Alfaiataria"] = {
63166,
},
["IA Lança Evocar Brucutu Gorka"] = {
63168,
},
["Petrificar Juntas"] = {
63169,
63549,
},
["Mirar Lançamento de Evocar Gorka"] = {
63170,
},
["Quimera de Estimação"] = {
63177,
},
["Cão-magma de Estimação"] = {
63178,
},
["Demossauro de Estimação"] = {
63179,
},
["Rinoceronte de Estimação"] = {
63180,
},
["Teleporte Desligado de Ulduar"] = {
63181,
63265,
},
["Lâmina Enfeitiçada de Aço Titânico"] = {
63182,
},
["Silitídeo de Estimação"] = {
63183,
},
["Fera Espiritual de Estimação"] = {
63184,
},
["Verme de Estimação"] = {
63185,
},
["Cinto dos Titãs"] = {
63187,
},
["Botas de Placa do Senhor da Batalha"] = {
63188,
},
["Cinturão de Placa da Integridade"] = {
63189,
},
["Botinas do Destino"] = {
63190,
},
["Cinturão de Placa Indestrutível"] = {
63191,
},
["Causamortis Farpadas"] = {
63192,
},
["Pedestal TAR – Léxico de Poder"] = {
63193,
63478,
},
["Cinto dos Dragões"] = {
63194,
},
["Botas de Escama Viva"] = {
63195,
},
["Cinto Azul do Caos"] = {
63196,
},
["Botas Aterradas"] = {
63197,
},
["Cinto Aquecido pela Morte"] = {
63198,
},
["Pisantes do Silêncio"] = {
63199,
},
["Cinto da Vida Ártica"] = {
63200,
},
["Botas da Resistência Invernal"] = {
63201,
},
["Montar Brucutu II"] = {
63202,
},
["Faixa do Poder Ancestral"] = {
63203,
},
["Sapatilhas do Lançafeitiços"] = {
63204,
},
["Cordão do Alvorecer Branco"] = {
63205,
},
["Sapatilhas do Salvador"] = {
63206,
},
["Forçar Mestre Montar Brucutu 02"] = {
63207,
},
["Gorka Montar"] = {
63208,
},
["Gorka Montar Brucutu"] = {
63209,
},
["Redução de Dano do Flagelo"] = {
63214,
},
["Evocar Corcel de Campanha"] = {
63215,
},
["Montando Montaria de Campanha"] = {
63216,
},
["Corcel de Ventobravo"] = {
63232,
},
["Necrocução"] = {
63233,
},
["Evocar Corcel Fiel de Ventobravo"] = {
63234,
},
["Espinhos de Radiferro"] = {
63240,
63553,
},
["Tsunami Vivo"] = {
63247,
63568,
},
["Fúria do Justador"] = {
63250,
},
["Glória do Justador"] = {
63251,
},
["Explosão do Ponto de Pesca"] = {
63255,
},
["Pesca Explosiva"] = {
63257,
63496,
63497,
},
["Eliminar Desafiante"] = {
63258,
},
["PNJ Eliminar Desafiante"] = {
63260,
},
["PNJ - Temporizador de Luta"] = {
63261,
},
["Tiro com Arco da Gorka"] = {
63262,
},
["Gorka Periódica"] = {
63263,
},
["Glifo de Disfarce"] = {
63268,
64260,
},
["Barragem de Laser P3Wx2"] = {
63274,
63293,
63297,
63300,
64042,
66490,
},
["Marca do Sem-rosto"] = {
63276,
63278,
440588,
},
["Tiro Periódico com Arco do Atacante"] = {
63281,
},
["Tiro com Arco do Atacante"] = {
63282,
},
["Poço da Sanidade"] = {
63288,
64169,
64170,
},
["Boneco de Freya Amarelo"] = {
63292,
},
["Boneco de Freya Azul"] = {
63294,
},
["Boneco de Freya Verde"] = {
63295,
},
["Regenerar Energia"] = {
63299,
},
["Fisgar"] = {
63301,
140542,
454445,
},
["Represália Severa"] = {
63305,
64039,
},
["Salva da Gorka"] = {
63306,
},
["Mochila a Jato"] = {
63307,
63341,
146572,
177614,
177615,
361245,
383331,
},
["Glifo de Banimento Rubro"] = {
63312,
64250,
},
["Sujus, o Gladiador"] = {
63318,
75936,
},
["Formação de Ânimus de Saronita Visual"] = {
63319,
},
["Vapores de Saronita"] = {
63322,
63323,
63337,
63338,
},
["Soldar"] = {
63339,
63340,
},
["Gatilho de Evocar Raio Ocular Focalizado"] = {
63342,
},
["Evocar Raio Ocular Focalizado"] = {
63343,
},
["Raio Ocular Focalizado"] = {
63346,
63368,
63976,
},
["Raio Ocular Focalizado Periódico"] = {
63347,
63977,
},
["Raio Ocular Focalizado Visual Gatilho (Kologarn)"] = {
63348,
},
["Raio Ocular Focalizado Visual"] = {
63352,
},
["Justiça"] = {
63353,
181624,
181708,
181710,
181711,
},
["Pancada Aérea"] = {
63356,
64003,
79580,
88482,
90063,
147095,
148240,
155299,
155300,
155301,
158631,
173190,
175765,
266998,
304202,
337714,
369751,
376472,
1248475,
},
["Explosão Empoeirada"] = {
63360,
84509,
85543,
88622,
108851,
115996,
152376,
155278,
184193,
277357,
},
["Scourge Boss 01 Victory"] = {
63361,
},
["Scourge Boss 02 Victory"] = {
63362,
},
["Scourge Boss 03 Victory"] = {
63363,
},
["Barreira de Saronita"] = {
63364,
},
["Scourge Boss 01 Victory - Drop Object"] = {
63365,
},
["Scourge Boss 02 Victory - Drop Object"] = {
63366,
},
["Scourge Boss 03 Victory - Drop Object"] = {
63367,
},
["Raio Ocular Focalizado Periódico Visual"] = {
63369,
},
["Criar Espada de Espuma"] = {
63380,
63384,
},
["Cinzel Goblínico"] = {
63381,
},
["Estouro Rápido"] = {
63382,
63387,
64019,
64531,
64532,
64840,
64841,
},
["Disparo do Atacante"] = {
63383,
},
["Explodir Bloco de Pedra"] = {
63385,
},
["Evocar Pequeno Bloco de Pedra"] = {
63386,
},
["Dano Físico Aumentado"] = {
63391,
},
["Jogar Pedaços de Pedra"] = {
63392,
},
["Crédito pela Morte de Gorka"] = {
63393,
},
["Galhardete do Aspirante de Gnomeregan"] = {
63394,
},
["Galhardete do Valente de Gnomeregan"] = {
63395,
},
["Galhardete do Campeão de Gnomeregan"] = {
63396,
63442,
63452,
},
["Galhardete do Aspirante de Sen'jin"] = {
63397,
},
["Galhardete do Valente de Sen'jin"] = {
63398,
},
["Galhardete do Campeão de Sen'jin"] = {
63399,
63446,
63448,
},
["Galhardete do Aspirante de Luaprata"] = {
63401,
66358,
},
["Galhardete do Valente de Luaprata"] = {
63402,
},
["Galhardete do Campeão de Luaprata"] = {
63403,
63438,
63455,
},
["Galhardete do Aspirante de Darnassus"] = {
63404,
},
["Galhardete do Valente de Darnassus"] = {
63405,
},
["Galhardete do Campeão de Darnassus"] = {
63406,
63443,
63449,
},
["Cosmético – Morte e Decomposição (visual somente do cavaleiro da morte)"] = {
63407,
},
["Girando"] = {
63414,
162393,
},
["Veículo Danificado"] = {
63415,
},
["Escuridão Profunda"] = {
63420,
443760,
446743,
446753,
446836,
},
["Galhardete do Aspirante da Exodar"] = {
63421,
},
["Galhardete do Valente de Exodar"] = {
63422,
},
["Galhardete do Campeão da Exodar"] = {
63423,
63439,
63450,
},
["Gorka Enviar Ping para Atacantes"] = {
63424,
},
["Galhardete do Aspirante de Altaforja"] = {
63425,
},
["Galhardete do Valente de Altaforja"] = {
63426,
},
["Galhardete do Campeão de Altaforja"] = {
63427,
63440,
63453,
},
["Galhardete do Aspirante da Cidade Baixa"] = {
63428,
},
["Galhardete do Valente da Cidade Baixa"] = {
63429,
},
["Galhardete do Campeão da Cidade Baixa"] = {
63430,
63441,
63451,
},
["Galhardete do Aspirante de Orgrimmar"] = {
63431,
},
["Galhardete do Valente de Orgrimmar"] = {
63432,
},
["Galhardete do Campeão de Orgrimmar"] = {
63433,
63444,
63454,
},
["Galhardete do Aspirante de Penhasco do Trovão"] = {
63434,
},
["Galhardete do Valente do Penhasco do Trovão"] = {
63435,
},
["Galhardete do Campeão de Penhasco do Trovão"] = {
63436,
63445,
},
["Galhardete do Campeão do Penhasco do Trovão"] = {
63456,
},
["Toque de Pengoro"] = {
63459,
},
["Rastreador do Combatente"] = {
63462,
},
["Bandeira de Elegibilidade do Torneio da Aliança"] = {
63463,
},
["Bandeira de Elegibilidade do Torneio da Horda"] = {
63464,
},
["Liberação de Elegibilidade do Torneio da Aliança"] = {
63465,
},
["Liberação de Elegibilidade do Torneio da Horda"] = {
63466,
},
["Aparição da Poça de Sangue"] = {
63471,
303492,
},
["Galhardete do Valente da Cruzada Argêntea"] = {
63500,
},
["Galhardete do Campeão da Cruzada Argêntea"] = {
63501,
},
["Arremessar Pedregulho, Baixo"] = {
63508,
},
["Tiro com Arco de Machadada"] = {
63509,
},
["Quest Credit - Trigger - Valiant"] = {
63515,
},
["Retalhador do Brado Guerreiro"] = {
63517,
},
["Colocar Estandarte de Campeão da Aliança"] = {
63518,
},
["Colocar Estandarte de Campeão da Horda"] = {
63519,
},
["Lâmina Retalhadora dos Brado Guerreiro"] = {
63520,
},
["Tiro com Arco do Protetor de Machadada"] = {
63522,
},
["Tiro do Atirador de Vale Gris"] = {
63523,
},
["Evocar Esfera Carregada"] = {
63527,
},
["Supercarregado"] = {
63528,
293896,
299168,
438605,
470344,
},
["Onda Tempestuosa"] = {
63533,
},
["Esfera Carregada"] = {
63537,
},
["O retalhador é nosso!: Retalhador Retorna Crédito pela Morte"] = {
63555,
},
["Fogo Vil Cosmético"] = {
63558,
},
["Transformação Negra"] = {
63560,
70895,
70900,
180805,
325554,
344955,
1233448,
1235391,
1306626,
1306636,
1306637,
},
["Sifonar Fogo Vil"] = {
63565,
},
["Pancada Aérea com um Braço"] = {
63573,
64006,
},
["Proteção Anímica"] = {
63574,
78500,
78501,
},
["Trilha de Fumaça"] = {
63575,
},
["Efeito de Agro da Fenda Caótica"] = {
63576,
},
["Efeito Secundário de Agro da Fenda Caótica"] = {
63577,
},
["Galho do Nodoso"] = {
63578,
},
["Galho do Nodoso Simulado"] = {
63579,
},
["Desolação"] = {
63583,
66800,
66801,
66802,
66803,
258483,
258558,
310323,
310324,
310325,
315906,
327982,
327992,
362427,
365033,
365034,
365035,
369932,
1270946,
1270947,
1270948,
1270949,
1270951,
1270952,
1270953,
1270954,
},
["Alegria do Tigre de Balanço"] = {
63599,
},
["O retalhador é nosso!: Pedido de Ajuda dos Explosivos da Horda"] = {
63600,
},
["Acerta Ele com Uma Chave de Boca!"] = {
63603,
},
["Camiseta Roxa Épica de Linhão"] = {
63604,
},
["Galhardete do Aspirante da Cruzada Argêntea"] = {
63606,
},
["Galhardete do Aspirante da Lâmina de Ébano"] = {
63607,
},
["Galhardete do Valente da Lâmina de Ébano"] = {
63608,
},
["Galhardete do Campeão da Lâmina de Ébano"] = {
63609,
},
["Marca de Raio"] = {
63610,
63612,
63673,
63674,
},
["Devastar Armadura"] = {
63615,
63616,
162930,
176721,
185197,
},
["Rastejar Sombrio"] = {
63619,
63620,
},
["Aprender Segunda Especialização de Talentos"] = {
63624,
},
["Morte Instantânea do Braço de Kologarn"] = {
63628,
},
["Dano do Braço Morto em Kologarn"] = {
63629,
63979,
},
["Torrente Vingativa"] = {
63630,
},
["Evocar Cascalho"] = {
63633,
63634,
68190,
80608,
80665,
92939,
},
["Raptor Lançanegra"] = {
63635,
},
["Carneiro de Altaforja"] = {
63636,
},
["Sabre-da-noite Darnassiano"] = {
63637,
},
["Mecanostruz de Gnomeregan"] = {
63638,
},
["Elekk da Exodar"] = {
63639,
},
["Lobo de Orgrimmar"] = {
63640,
},
["Kodo do Penhasco do Trovão"] = {
63641,
},
["Falcostruz de Luaprata"] = {
63642,
},
["Cavalo de Guerra dos Renegados"] = {
63643,
},
["Ativando Espec Secundária"] = {
63644,
},
["Ativando Espec Primária"] = {
63645,
},
["Voltar a Uma Especialização de Talento"] = {
63651,
},
["Explosão Arcana Visual (Maciço)"] = {
63660,
},
["Evocar Corcel do Torneio Argênteo"] = {
63663,
},
["Evocar Corcel da Morte do Torneio"] = {
63664,
},
["Cartucho de Napalm"] = {
63666,
63667,
64539,
65026,
},
["Raio Ocular Focalizado Visual 2"] = {
63676,
},
["Visual de Terraviva"] = {
63678,
},
["Comutadores de Ensinar Aprender Especialização em Talentos"] = {
63680,
},
["Combinando Espíritos Imaculados"] = {
63682,
},
["O Coração da Floresta: Ver Invisibilidade - Aliança"] = {
63683,
},
["O Coração da Floresta: Ver Invisibilidade - Horda"] = {
63684,
},
["Cosmético – Estado de Semente da Corrupção"] = {
63686,
},
["Cosmético – Estado de Pestilência"] = {
63687,
},
["O Coração da Floresta: Invisibilidade - Aliança"] = {
63688,
},
["Bola de Plasma"] = {
63689,
64535,
65647,
65648,
},
["Bola de Malabarismo de PNJ"] = {
63692,
},
["Bola de Malabarismo de PNJ (Pegar)"] = {
63693,
},
["Bola de Malabarismo de PNJ (Fazendo Malabarismo)"] = {
63694,
},
["Bola de Malabarismo de PNJ (Sem Pegar)"] = {
63695,
},
["Bola de Malabarismo de PNJ II"] = {
63696,
},
["Juntando o Coração da Floresta"] = {
63697,
},
["Purificando o Coração da Floresta"] = {
63698,
},
["Concede Habilidades de Mecânico"] = {
63699,
},
["Evocar Raio Ocular Focalizado 2"] = {
63701,
},
["Raio Ocular Focalizado Visual Olho Direito"] = {
63702,
},
["Onda de Caos"] = {
63703,
63705,
157001,
157002,
177288,
177289,
217954,
217958,
218118,
248650,
248663,
248665,
260474,
446086,
},
["Disfarce de Diabrete"] = {
63704,
},
["Aprender Ativar Especialização de Talentos Principal"] = {
63706,
},
["Aprender Ativar Especialização de Talentos Secundária"] = {
63707,
},
["Evocar Fera do Caos"] = {
63708,
},
["Agro ao Criador"] = {
63709,
92902,
},
["Barreira do Caos"] = {
63710,
76959,
170163,
245254,
263848,
286943,
448329,
473405,
1224644,
1225381,
1235807,
1236563,
1265996,
1286012,
1296423,
},
["Fetiche de Sen'jin"] = {
63712,
},
["Grito de Pedra"] = {
63716,
63720,
64004,
64005,
},
["Arremessar Pedregulho, Fase 2"] = {
63719,
},
["Autopacificação"] = {
63726,
109148,
},
["Precisão Inferior"] = {
63729,
},
["Elixir de Precisão Menor"] = {
63732,
},
["Serendipidade"] = {
63733,
},
["Clâmide de Sedaracna"] = {
63742,
},
["Amuleto da Visão Verdadeira"] = {
63743,
},
["Inferior de Precisão"] = {
63746,
},
["Lanterna"] = {
63748,
209519,
227966,
227977,
250744,
322726,
},
["Lanterna de Alta Potência"] = {
63750,
},
["Bonito"] = {
63751,
182311,
},
["Efeito de Tela de Sanidade Baixa"] = {
63752,
},
["Proteção contra Dominar Mente"] = {
63759,
},
["Busca de Alvo A"] = {
63761,
},
["Busca de Alvo B"] = {
63762,
},
["Busca de Alvo C"] = {
63763,
},
["Busca de Alvo D"] = {
63764,
},
["Varredura com o Braço"] = {
63766,
63983,
},
["Bombômato"] = {
63767,
63801,
63811,
},
["Nova Auberdine: Ver Invis de Missão 1"] = {
63776,
},
["Nova Auberdine: Ver Invis de Missão 2"] = {
63777,
},
["Beira das Névoas: Ver Invis de Missão 1"] = {
63780,
},
["Antro de Fontescarpa: Ver Invis de Missão 1"] = {
63781,
},
["Invis de Bunny do Coração da Floresta"] = {
63787,
},
["Visual da Onda de Choque"] = {
63788,
},
["Evocar Falcostruz do Torneio (Aspirante)"] = {
63791,
},
["Evocar Corcel do Torneio (Aspirante)"] = {
63792,
},
["Cabeça de Mimiron"] = {
63796,
},
["Jogar Sangue"] = {
63797,
},
["Evocar Vraikal de Ferro"] = {
63798,
},
["Partículas Espirituais (Verde) – 20 Segundos"] = {
63799,
},
["Vínculo Cerebral"] = {
63802,
63803,
63804,
},
["Crédito pela Morte do Coração da Floresta"] = {
63810,
},
["Espectador – Forçar a Falar"] = {
63812,
63813,
},
["Galhardete de Mão da Cruzada Argêntea"] = {
63814,
},
["Evocar Robô Cata-sucata"] = {
63819,
64398,
64426,
64427,
},
["Gatilho de Evocar Robô Cata-sucata"] = {
63820,
64425,
},
["Chuva de Cascalho"] = {
63821,
64001,
332551,
332552,
332572,
332660,
332679,
341103,
341190,
341192,
341193,
347766,
347767,
347768,
1283351,
1283353,
1283355,
1283357,
1283360,
},
["Nova Auberdine: Ver Invis de Missão 3"] = {
63822,
},
["Convite para o Torneio Argênteo"] = {
63823,
},
["Convite para o Torneio Argênteo (Efeito)"] = {
63824,
},
["Estocada Destruidora"] = {
63825,
},
["Colocar Armadilha para Murloc Babadentes"] = {
63828,
},
["Jogar Pó Sinalizador"] = {
63829,
},
["Doença Mental"] = {
63830,
63881,
},
["Menção Honrosa de Darnassus"] = {
63832,
},
["Menção Honrosa da Exodar"] = {
63833,
},
["Menção Honrosa de Gnomeregan"] = {
63834,
},
["Menção Honrosa de Altaforja"] = {
63835,
},
["Menção Honrosa de Ventobravo"] = {
63836,
},
["Menção Honrosa de Orgrimmar"] = {
63837,
},
["Menção Honrosa de Sen'Jin"] = {
63838,
},
["Menção Honrosa de Luaprata"] = {
63839,
},
["Menção Honrosa do Penhasco do Trovão"] = {
63840,
},
["Menção Honrosa da Cidade Baixa"] = {
63841,
},
["Evocar Espirro Torpe"] = {
63842,
},
["Script Cast Summon Vile Spray"] = {
63843,
},
["Hipogrifo Argênteo"] = {
63844,
},
["Criar Lança"] = {
63845,
63914,
63915,
63916,
63917,
63918,
63919,
63920,
63921,
63922,
63923,
63931,
64682,
},
["Braço da Lei"] = {
63846,
},
["Explodir Coração"] = {
63849,
},
["Coração Guiar Veículo Feitiço"] = {
63852,
},
["Correntes da Lei"] = {
63861,
},
["Visual de Aviso do Raio Mortal"] = {
63882,
},
["Raio Mortal Periódico"] = {
63883,
},
["Visual de Dano do Raio Mortal"] = {
63886,
},
["Visual de Origem do Raio Mortal"] = {
63893,
},
["Transformação da Fase 3"] = {
63895,
},
["Disfarce"] = {
63899,
121308,
165703,
165708,
202080,
349098,
373785,
397488,
406607,
413258,
1218508,
1256125,
1266604,
},
["Descanso da Aura Esmagadora"] = {
63909,
},
["Aura Esmagadora"] = {
63910,
395944,
},
["Bolsa Esmeralda"] = {
63924,
},
["Brazier Bunny Flare"] = {
63936,
},
["Corrupção da Costa Negra"] = {
63939,
63940,
},
["Evocar Krokk"] = {
63942,
},
["Banimento Rubro"] = {
63943,
},
["Forçar Lançamento de Evocar Krokk"] = {
63946,
},
["Cura da Dádiva da Mãe da Vida"] = {
63947,
},
["Protodraco Férreo"] = {
63956,
},
["Garra de Pedra Entrar Feitiço Visual"] = {
63962,
},
["Protodraco Enferrujado"] = {
63963,
},
["Aparência de PNJ - Campeão 02"] = {
63965,
},
["Aparência de PNJ - Valente 03"] = {
63966,
},
["Resiliência Aumentada 50"] = {
63972,
},
["Vigor Aumentado 75"] = {
63973,
},
["Nova de Pedra"] = {
63978,
},
["Ódio para Zero"] = {
63984,
96735,
},
["Sala de Ilusões"] = {
63988,
},
["Teleportar para Ilusão de Ventobravo"] = {
63989,
},
["Teleportar para Sala Principal"] = {
63992,
},
["Cancelar Aura da Sala de Ilusões"] = {
63993,
},
["Disparo de Arqueiro, Fase 2"] = {
63994,
},
["Surto Lunar"] = {
63996,
},
["Teleportar para Câmara das Ilusões"] = {
63997,
},
["Teleportar para Ilusão da Coroa de Gelo"] = {
63998,
},
["Missão Fase 1"] = {
64000,
},
["Interromper os rituais: Ver Invisibilidade - Aliança"] = {
64007,
},
["Dever Demoníaco: Ver Invisibilidade – Horda"] = {
64008,
},
["Interromper os rituais: Invisibilidade - Aliança"] = {
64009,
},
["Indefinível"] = {
64010,
64013,
},
["Dever Demoníaco: Invisibilidade – Horda"] = {
64011,
},
["Tentáculo Revelado"] = {
64012,
},
["Teleporte para o Acampamento da Expedição"] = {
64014,
},
["Área de Caos Tentacular"] = {
64017,
64384,
},
["Teleporte para a Reserva"] = {
64024,
},
["Teleporte para os Salões da Invenção"] = {
64025,
},
["Teleporte para os Salões do Inverno"] = {
64026,
},
["Teleporte da Espiral da Loucura"] = {
64027,
},
["Teleporte para a Forja Colossal"] = {
64028,
},
["Teleporte para a Passarela Devastada"] = {
64029,
},
["Teleporte para Antecâmara"] = {
64030,
186903,
},
["Teleporte para o Ferro Velho"] = {
64031,
},
["Teleporte para os Campos de Formação"] = {
64032,
},
["Evocar Espírito Irritado do Carvalho"] = {
64040,
},
["Repulsão do Surto Lunar"] = {
64043,
},
["Escudo Mental"] = {
64045,
},
["Lua Nova"] = {
64046,
64047,
64048,
64049,
64052,
202767,
214842,
274281,
373253,
419393,
},
["Criar Evocador do Bloco de Pedra"] = {
64050,
},
["Rituais da Lua Nova"] = {
64051,
},
["Tomo do Crepúsculo"] = {
64053,
},
["Marisquete Magnifique"] = {
64054,
64081,
},
["Summon Stone Thrower Bunny"] = {
64055,
},
["Induzir Loucura"] = {
64059,
},
["PNJ Liberar Combatente"] = {
64065,
},
["Igualar Vida"] = {
64066,
64069,
},
["Costa Negra - DGK - Doença Verde Visual"] = {
64070,
},
["Jogar Minério Amaldiçoado"] = {
64074,
},
["Summon Felfire Projectile Bunny"] = {
64075,
},
["[DND] Defend Aura (04 seconds)"] = {
64076,
},
["Refrescar Montaria"] = {
64077,
66483,
},
["Cosmético – Área em Chamas Vis 0.25"] = {
64078,
},
["Disparo de Fogo Vil"] = {
64080,
},
["Estado de Expressão: Pronto para Justa"] = {
64082,
},
["Enviar Ping para Demolidor"] = {
64083,
},
["Impacto do Míssil Vil"] = {
64084,
},
["Cosmético – Área em Chamas Vis 2.0"] = {
64086,
},
["Pulso de Fogo Vil"] = {
64089,
},
["Ensinar Caminho do Táxi do Coração do Rio"] = {
64090,
},
["Imolação Vil - Elfos em Fase"] = {
64091,
},
["Suicídio do Elfo em Fase"] = {
64092,
},
["Visual de Retorno da Mão Principal"] = {
64097,
},
["Imolação Vil - Ancestrais em Fase"] = {
64099,
},
["Quest Credit - Trigger - Dummy - 01"] = {
64104,
},
["Designar Crédito pelo Ancestral ao Mestre"] = {
64105,
},
["Crédito pela Morte do Ancestral"] = {
64106,
},
["Quest Credit - Trigger - Dummy - 02"] = {
64107,
},
["Efeito de Chamas do Fogo Vil"] = {
64108,
},
["Fogo Vil Periódico"] = {
64109,
},
["Imolação Vil Simulada - Ancestrais em Fase"] = {
64110,
},
["Efeito de Chamas do Fogo Vil, Enorme"] = {
64111,
},
["Crédito de Jeran Madeiro"] = {
64113,
},
["Crédito de Rugan Açobucho"] = {
64114,
},
["Crédito de Valis Buscavento"] = {
64115,
},
["Forçar Pele de Ursocardo"] = {
64116,
},
["Cancelar Disfarce de Diabrete"] = {
64118,
},
["Torso Incapacitado"] = {
64120,
},
["Penetração de Feitiço Aumentada 55"] = {
64121,
},
["Explosão do Buraco Negro"] = {
64122,
65108,
},
["Penetração de Feitiço Aumentada 59"] = {
64124,
},
["Apertão"] = {
64125,
64126,
76026,
76038,
220601,
258058,
},
["Corpo e Alma"] = {
64129,
65081,
224098,
441470,
},
["Penetração de Feitiço Aumentada 31"] = {
64130,
},
["Tentáculo Constritor"] = {
64132,
64133,
},
["Estado do Buraco Negro"] = {
64135,
},
["Tentáculo Esmagador"] = {
64139,
},
["Upper Deck - Criar Espada de Espuma"] = {
64142,
},
["Tentáculo Corruptor"] = {
64143,
456752,
},
["Diminuir Poder"] = {
64145,
64148,
},
["Veneno Drenante"] = {
64152,
},
["Apatia"] = {
64156,
390668,
390669,
},
["Maldição da Ruína"] = {
64157,
69969,
70144,
75017,
169030,
223337,
223358,
229716,
265412,
283552,
283554,
1217973,
1258414,
1294782,
1294789,
},
["Guardião Imortal"] = {
64158,
},
["Potencializado"] = {
64161,
65294,
68255,
68266,
73574,
73772,
78776,
78973,
157421,
239398,
239399,
244945,
245237,
249095,
250049,
263591,
263720,
272617,
276968,
306287,
314165,
316882,
319809,
325091,
339345,
346709,
354757,
367965,
367966,
368074,
377024,
404530,
404983,
407429,
407543,
411520,
463210,
1228303,
1301201,
},
["Enfraquecido"] = {
64162,
75573,
117847,
175004,
196651,
253400,
311732,
327925,
332177,
338070,
347167,
376834,
413470,
1278768,
1283065,
1283069,
1283070,
},
["Olhar Lunático"] = {
64163,
64164,
64167,
64168,
},
["Animação de Morte"] = {
64165,
98190,
},
["Extinguir Toda a Vida"] = {
64166,
},
["Tempestade Titânica"] = {
64171,
64172,
},
["Ilusão Estilhaçada"] = {
64173,
65238,
},
["Olhar Protetor de Hodir"] = {
64174,
},
["Desaparecimento dos Dracos"] = {
64183,
},
["Nas Entranhas do Deus Antigo"] = {
64184,
},
["Escudo Tonante"] = {
64187,
386223,
386224,
386225,
386226,
},
["Meia Cura"] = {
64188,
},
["Destruir a Bancada 1"] = {
64194,
},
["Destruir a Bancada 2"] = {
64196,
},
["Arrebentar a Bancada"] = {
64197,
},
["Transe do Guardião do Bosque"] = {
64198,
},
["Marisco Gigante de Aguanegra"] = {
64202,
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
64217,
75007,
75198,
79482,
111007,
116989,
117204,
117220,
117228,
117877,
117878,
130636,
136295,
136322,
136694,
139397,
140025,
150707,
167817,
168088,
206057,
211970,
231249,
239661,
288251,
308762,
353464,
405827,
414197,
453267,
453285,
453289,
453302,
453303,
1216544,
1223114,
1223165,
1243947,
},
["Impacto Sobrecarregado"] = {
64219,
},
["[DND] Defend Aura (08 seconds)"] = {
64220,
},
["[DND] Defend Aura (06 seconds)"] = {
64221,
},
["[DND] Defend Aura (07 seconds)"] = {
64222,
},
["[DND] Defend Aura (10 seconds)"] = {
64223,
},
["Absorver Garra de Pedra"] = {
64224,
64225,
},
["Estaticamente Carregado"] = {
64227,
64236,
},
["Prep de Kadrak para Machadada"] = {
64231,
},
["Evocar Brucutu III"] = {
64239,
},
["Evocar Kadrak"] = {
64240,
},
["Fase 2 da Missão"] = {
64241,
64504,
},
["Remover Visão Espiritual"] = {
64242,
},
["Temporizador de Fofoca do Kadrak"] = {
64243,
},
["Mata Murcha: Ver Invis de Missão 1"] = {
64245,
},
["Forçar Mestre Montar Brucutu 03"] = {
64264,
},
["Montar Brucutu III"] = {
64265,
},
["Canal do Holograma de Freya"] = {
64269,
},
["Montaria de Kadrak"] = {
64272,
},
["Kadrak Monta Brucutu"] = {
64293,
},
["Chamar Arvoroso Murcho"] = {
64306,
},
["Livro da Proficiência em Glifos"] = {
64323,
},
["Canal do Holograma de Sif"] = {
64324,
},
["Tiro com Arco Especial do Brucutu"] = {
64325,
},
["Tiro com Arco do Brucutu"] = {
64326,
},
["Cadeia de Raios do Brucutu"] = {
64327,
},
["Somente o Visual da Marca do Caçador"] = {
64328,
},
["Bênção do Ursocardo"] = {
64329,
},
["Urso de Estimação"] = {
64330,
},
["Caranguejo de Estimação"] = {
64331,
},
["Crocolisco de Estimação"] = {
64332,
},
["Gorila de Estimação"] = {
64333,
},
["Mariposa de Estimação"] = {
64334,
},
["Hiena de Estimação"] = {
64335,
},
["Quirósporo de Estimação"] = {
64336,
},
["Moa de Estimação"] = {
64337,
},
["Vespa de Estimação"] = {
64338,
},
["Tartaruga de Estimação"] = {
64339,
},
["Bênção do Espreitaluna"] = {
64340,
},
["Bênção do Cervo"] = {
64341,
192074,
},
["Esforços Combinados"] = {
64347,
},
["Pulso de Mão"] = {
64348,
64352,
64536,
64537,
},
["Robô Construtor XS-001"] = {
64351,
},
["Gelatina Preta"] = {
64358,
},
["Vinculação Ritual"] = {
64359,
},
["Visual de Ferimento Cerebral"] = {
64361,
},
["Nuvem da Vinculação Ritual"] = {
64362,
},
["Peixe-espectro Fantasma"] = {
64366,
},
["Raio de Evento de Algalon"] = {
64367,
1290191,
1290309,
1290401,
},
["Força da Matilha"] = {
64369,
64381,
171114,
178149,
178150,
199184,
199186,
200922,
260057,
341222,
341223,
359768,
365338,
},
["Armistício"] = {
64373,
},
["Ataque Selvagem"] = {
64374,
64666,
},
["Dilacerar Carne"] = {
64375,
64667,
128533,
128538,
138410,
138411,
175167,
296060,
},
["Lançamento de Barril"] = {
64376,
64377,
106847,
106848,
116886,
116887,
118275,
279954,
333354,
333356,
471139,
471141,
},
["Arremesso Estilhaçante"] = {
64380,
64382,
65940,
65941,
79883,
84817,
274860,
274861,
274862,
274890,
372399,
394352,
},
["Impacto da Sentinela"] = {
64389,
64392,
64678,
64679,
},
["Desaparecimento do Buraco Negro"] = {
64391,
},
["Visual do Sono de Mimiron"] = {
64393,
64394,
},
["Golpe Quântico"] = {
64395,
64592,
},
["Enxame do Guardião"] = {
64396,
},
["Minhoca Luminosa"] = {
64401,
},
["Forçar Lançamento Evocar Sabre-da-noite"] = {
64403,
64408,
64409,
64410,
65152,
65153,
66159,
},
["Cooldown: Creature Special 2 (20s)"] = {
64404,
136951,
},
["Bênção dos Reis Antigos"] = {
64411,
186515,
},
["Soco Fásico"] = {
64412,
64417,
},
["Proteção dos Reis Antigos"] = {
64413,
181075,
},
["Val'anyr, o Martelo dos Reis Antigos – Efeito de equipar"] = {
64415,
},
["Soco Fásico Alfa"] = {
64421,
64428,
64434,
64435,
},
["Guincho Sônico"] = {
64422,
64688,
136751,
151964,
152750,
258347,
266106,
344348,
},
["Bola Flamejante - Especial"] = {
64433,
},
["Núcleo Magnético"] = {
64436,
64444,
},
["Aura de Flecha Flamejante"] = {
64437,
},
["Efeito do Núcleo Magnético"] = {
64438,
},
["Proteção contra Lâminas"] = {
64440,
64442,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
