local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "ptBR" then return end

local spells = {
["Grito Medonho"] = {
242724,
303543,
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
242757,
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
["Colisão Claudicante"] = {
242760,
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
["Kul Tiras Zone Choice"] = {
242771,
},
["Raízes Torpes"] = {
242772,
242779,
242792,
333214,
333217,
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
["Barragem Santificada"] = {
242785,
242786,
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
["Eco de Ohn'ara"] = {
242798,
},
["Caçadores Filhos da Noite"] = {
242802,
242803,
242804,
},
["Ilusão: Tirania Demoníaca"] = {
242806,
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
["Vesículas Repletas de Vileza"] = {
242830,
},
["Caminhada do Corvo"] = {
242843,
242844,
},
["Mod Scale 175%"] = {
242845,
},
["Potencializado Pelo Caos"] = {
242846,
306733,
424259,
1257582,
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
["Chifrancião Altamontês"] = {
242874,
},
["Corcel Onírico Selvagem"] = {
242875,
},
["Expulsão Sangrenta"] = {
242877,
1302013,
1302048,
1302695,
},
["Hipogrifo Volanuvem"] = {
242881,
},
["Asatempéria Valarjar"] = {
242882,
},
["AI Test - Ability Test"] = {
242888,
},
["Raposa de Guerra Cruel"] = {
242896,
242897,
},
["Salva de Estouro Sombrio"] = {
242901,
},
["Kil'jaden Intro Conversation"] = {
242902,
},
["Fúria Propagadora"] = {
242903,
242905,
},
["Infernal Cosmetics"] = {
242907,
},
["Baquetas"] = {
242908,
},
["Esporos Transviados"] = {
242916,
},
["Feixe Calcinante"] = {
242918,
242920,
1294422,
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
294043,
294047,
306920,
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
["Corrupção Potencializada"] = {
242954,
318970,
},
["Drenar Alma Maior"] = {
242956,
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
242982,
243869,
243886,
243889,
},
["Disco Mágico"] = {
242975,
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
["Totem de Rajada de Vento"] = {
243002,
243003,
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
["Vermental do Enigmista"] = {
243025,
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
["Casca Endurecida por Sal"] = {
243055,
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
["Evocation"] = {
243070,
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
["Raio Sísmico"] = {
243073,
},
["Criar Relíquia"] = {
243074,
253033,
254785,
254786,
254787,
254788,
254789,
254790,
254791,
254792,
254793,
254794,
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
["Morcevil Órfão"] = {
243136,
},
["Portal Trigger 02 (Red)"] = {
243137,
},
["Pé de Valsa"] = {
243138,
246050,
},
["Aparência de Guardiã"] = {
243139,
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
["Sombras Divisoras"] = {
243173,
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
["Get Wyrmtongue's Cache Key DNT"] = {
243198,
},
["Odyn"] = {
243199,
},
["Dragão da Tempestade do Gladiador Demoníaco"] = {
243201,
},
["Proteção da Queda da Legião"] = {
243202,
},
["Shadow Dome State"] = {
243207,
},
["Pedra-da-lua Crescente"] = {
243208,
},
["Vassourão Furtado"] = {
243209,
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
["Escarne de Helya"] = {
243223,
},
["Promoção em Campo - Jogador Abateu Inimigo"] = {
243225,
},
["Promoção em Campo"] = {
243226,
439403,
},
["Elixir do Maior Demonicídio"] = {
243227,
},
["Glória de Odyn"] = {
243228,
},
["Soldado"] = {
243229,
},
["Oficial"] = {
243230,
},
["Meteorito Vil"] = {
243232,
},
["Saliva Vilinfusa"] = {
243238,
},
["Kill Credit - Activate Drop Pod"] = {
243239,
},
["Estandarte da Queda da Legião"] = {
243240,
},
["Saga Romance Apimentado"] = {
243244,
},
["Estilhaço Dimensional Estranho"] = {
243246,
},
["Tapa-olho Estiloso"] = {
243247,
},
["Evocar Barril de Tapa-olhos"] = {
243248,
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
243265,
320929,
},
["Luz de Velen"] = {
243267,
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
243293,
243294,
243295,
243296,
243297,
},
["Açoite da Dominação"] = {
243298,
},
["Summon Intro Dread Raven"] = {
243303,
},
["13º Aniversário do WoW"] = {
243305,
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
["Fantasia de Trogg"] = {
243317,
},
["Bony Xuk Backup DNT"] = {
243318,
},
["Fantasia de Javatusco"] = {
243319,
},
["Fantasia de Yeti Mecânico Pacato"] = {
243321,
},
["Amolar Arma"] = {
243322,
322749,
322762,
333484,
369521,
},
["Urso de Batalha Marrom"] = {
243323,
},
["Atirar Ficha"] = {
243325,
},
["Agrupamento de Guerra"] = {
243327,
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
243340,
},
["Portal: Comando Avançado"] = {
243338,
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
["Arsenal: Armamentos da Lâmina de Ébano"] = {
243366,
},
["Arsenal: Armamentos do Punho de Prata"] = {
243367,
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
["Test Spell 1"] = {
243394,
},
["Lerdeza das Sombras"] = {
243395,
243396,
},
["Evocar Aglomerado de Estiléteres"] = {
243403,
},
["Evocar Reflexão Sombria: Desesperada"] = {
243404,
},
["Açoitadeira Provedora"] = {
243406,
},
["Evocar Reflexão Sombria: Maligna"] = {
243407,
},
["Evocar Reflexão Sombria: Ululante"] = {
243408,
},
["Summon Direhorn Hatchling"] = {
243426,
},
["Sem Chamas"] = {
243429,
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
["Água Límpida"] = {
243440,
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
["Infecção Pútrida"] = {
243451,
243452,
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
243464,
243465,
},
["Direhorn Training - Summon Vehicle"] = {
243475,
},
["Infusão Caótica"] = {
243476,
243483,
330408,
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
["Caos Inescapável"] = {
243511,
},
["Mirestela Luminoso"] = {
243512,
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
["Sombra Rodopiante"] = {
243529,
},
["Olhe Dentro do Caos"] = {
243535,
},
["Erupção Duradoura"] = {
243536,
},
["Aprender Tanque de Guerra Qiraji Preto"] = {
243538,
},
["Orbe em Erupção"] = {
243542,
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
["Evocar Diabrete Fumegante"] = {
243547,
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
243599,
263527,
263617,
300669,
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
["Esperança Duradoura"] = {
243621,
},
["Malignidade Duradoura"] = {
243622,
},
["Resíduo Maligno"] = {
243623,
},
["Ululado Duradouro"] = {
243624,
},
["Agarrão Ululante"] = {
243625,
243626,
},
["Seixo"] = {
243631,
},
["Runa Mogu"] = {
243632,
248005,
248006,
248007,
248008,
248009,
248010,
248126,
},
["Mogu Rune Visual"] = {
243633,
250621,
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
244114,
244982,
453280,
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
243647,
254929,
255124,
263557,
441949,
},
["Ur'zul Agrilhoado"] = {
243651,
},
["Diabo Torpe"] = {
243652,
},
["Abater a Alma"] = {
243653,
},
["Medo à Espreita"] = {
243654,
243670,
},
["De Olho em Você Feito uma Coruja"] = {
243655,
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
["Hit Stalactite"] = {
243674,
243692,
},
["VPP Glide Mount Test"] = {
243676,
},
["Anjos"] = {
243677,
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
["Compreender Lunisquês"] = {
243697,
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
252360,
343504,
343509,
343521,
345832,
},
["Arsenal: Glaives de Guerra de Azzinoth"] = {
243721,
},
["Ceganeve"] = {
243724,
396514,
},
["Reflexão em Massa"] = {
243739,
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
["Cataveia Saltador"] = {
243795,
},
["Bomba de Vulcão Vil"] = {
243796,
},
["Molten Fel Volcano Blast"] = {
243797,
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
338853,
347528,
353787,
353832,
353833,
353834,
},
["Alimentando..."] = {
243833,
244020,
274235,
},
["Laser Field - L to R"] = {
243834,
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
["Laser Field"] = {
243842,
},
["Cintilação da Alma"] = {
243844,
243845,
},
["Direhorn Training - Teleport Upon Vehicle Abandon"] = {
243848,
245697,
},
["Spawn Bunny"] = {
243850,
},
["Laser Field - Targeted"] = {
243851,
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
["Larva de Carrapatroz"] = {
243902,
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
307198,
356884,
},
["Teleporte para o Repouso das Serpes"] = {
243918,
247195,
247992,
},
["Pterrordax"] = {
243919,
246244,
262818,
264306,
264307,
264731,
270258,
305241,
305242,
305243,
1266370,
},
["Maldição da Alma Vinculada"] = {
243924,
},
["Aceleração do Pônei Inflável"] = {
243933,
},
["Borrifo da Pilhagem"] = {
243940,
244011,
},
["Corrupção Insidiosa"] = {
243941,
},
["Sanidade Extraída"] = {
243942,
},
["Escornante"] = {
243944,
},
["Tomo da Sanidade Deslindante"] = {
243952,
250998,
},
["Grandioso Pirata"] = {
243955,
},
["Control Aura"] = {
243957,
243975,
},
["Distance Check"] = {
243959,
},
["Desestabilizando"] = {
243962,
},
["Sussurro nas Trevas"] = {
243963,
244326,
},
["Tormento de Chamas"] = {
243967,
243968,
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
["Tormento de Sombras"] = {
243973,
243974,
},
["Tormento de Gelo"] = {
243976,
243977,
},
["Tormento de Vileza"] = {
243979,
243980,
},
["Mundo em Colapso"] = {
243983,
243984,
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
["Medalhão de Ardenfúria"] = {
243988,
243991,
243992,
},
["Decapitado"] = {
243993,
},
["Demolidor Empíreo"] = {
243994,
243996,
},
["Calmed State"] = {
243995,
},
["Calming Wave Override"] = {
243997,
},
["Test - BJI"] = {
243998,
},
["Barragem Tempestavil"] = {
244000,
244001,
244004,
},
["Marcando..."] = {
244009,
},
["Evocar Novaes"] = {
244010,
283398,
},
["Piche Flamejante"] = {
244012,
255247,
255258,
255294,
255783,
255784,
255788,
396975,
},
["Bastões de Dança Verdes"] = {
244014,
246229,
},
["Bastões de Dança Roxos"] = {
244015,
246218,
246228,
},
["Portal: Zoroth"] = {
244017,
244073,
244075,
244111,
244112,
244319,
244320,
244393,
244488,
248538,
254507,
254508,
257939,
},
["Pedra-guia do Profeta"] = {
244018,
},
["Escuridão Irruptiva"] = {
244021,
314777,
314792,
314796,
},
["Summon Void Lord Pet"] = {
244022,
},
["Bombardeio da Nave de Comando"] = {
244030,
244031,
},
["Dilaceração de Chamas"] = {
244033,
244208,
245463,
254654,
256216,
},
["Presa Negra Esmeralda"] = {
244034,
244035,
},
["Professor de Soneca"] = {
244036,
},
["[DNT] General Trigger 16"] = {
244039,
},
["Presa Marcada"] = {
244042,
244068,
244522,
257156,
322563,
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
["Dádiva do Destruidor"] = {
244049,
244050,
},
["Criar Equipamento"] = {
244052,
285433,
},
["Tocado na Alma"] = {
244053,
251444,
},
["Sifonar Corrupção"] = {
244056,
244578,
},
["Incendiar Corrupção"] = {
244057,
244471,
},
["Olhar Desolado"] = {
244064,
244441,
244442,
244768,
},
["Insânia do Traidor"] = {
244066,
244067,
},
["Peso das Trevas"] = {
244069,
244071,
244679,
254429,
254444,
340691,
340692,
},
["Caçador Sombrio"] = {
244070,
252105,
},
["Toque de Lava"] = {
244072,
244084,
244086,
244092,
244095,
244099,
244100,
249119,
249227,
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
278233,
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
["Abraço Necrótico"] = {
244093,
244094,
244097,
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
244131,
244159,
},
["Direhorn Training - Reset Course"] = {
244117,
},
["Recordação de Tyrande"] = {
244120,
244134,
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
244725,
244730,
244734,
246083,
246084,
248539,
254510,
254511,
257941,
},
["Detonação Consumidora"] = {
244130,
251366,
258013,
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
246155,
246159,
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
["Aprender Feitiço"] = {
244156,
244207,
246039,
435312,
},
["Sinalizador Derretido"] = {
244160,
244162,
244163,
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
["Ataque Psíquico"] = {
244172,
314077,
},
["Dummy de Prox de Alvo"] = {
244173,
244181,
},
["Reforço Aéreo"] = {
244174,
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
["Alimentar Lunisquito"] = {
244188,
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
["Sopa Murloc"] = {
244199,
},
["Necrópole - Evocar Bwu'ja"] = {
244201,
},
["Botão de Lírio Calmante"] = {
244203,
251122,
},
["Indumentária: Armadura de Medoplaca do Gladiador Bravio de Elite"] = {
244210,
244211,
},
["Indumentária: Armadura de Medoplaca do Combatente Bravio"] = {
244212,
244213,
},
["Indumentária: Armadura de Medoplaca do Gladiador Bravio"] = {
244214,
244215,
},
["Indumentária: Armadura de Pelevil do Gladiador Bravio de Elite"] = {
244216,
244217,
},
["Indumentária: Armadura de Pelevil do Combatente Bravio"] = {
244218,
244219,
},
["Indumentária: Armadura de Pelevil do Gladiador Bravio"] = {
244220,
244221,
},
["Indumentária: Armadura de Couro de Dragão do Gladiador Bravio de Elite"] = {
244222,
244223,
},
["Indumentária: Armadura de Couro de Dragão do Combatente Bravio"] = {
244224,
244225,
},
["Indumentária: Armadura de Couro de Dragão do Gladiador Bravio"] = {
244226,
244227,
},
["Indumentária: Armadura Encadeada do Gladiador Bravio de Elite"] = {
244228,
244229,
},
["Indumentária: Armadura Encadeada do Combatente Bravio"] = {
244230,
244231,
},
["Indumentária: Armadura Encadeada do Gladiador Bravio"] = {
244232,
244233,
},
["Indumentária: Armadura de Seda do Gladiador Bravio de Elite"] = {
244234,
244235,
},
["Indumentária: Armadura de Seda do Combatente Bravio"] = {
244236,
244237,
},
["Indumentária: Armadura de Seda do Gladiador Bravio"] = {
244238,
244239,
},
["Indumentária: Armadura de Pele de Ferro do Gladiador Bravio de Elite"] = {
244240,
244241,
},
["Indumentária: Armadura de Pele de Ferro do Combatente Bravio"] = {
244242,
244243,
},
["Indumentária: Armadura de Pele de Ferro do Gladiador Bravio"] = {
244244,
244245,
},
["Indumentária: Armadura em Escamas do Gladiador Bravio de Elite"] = {
244246,
244247,
},
["Indumentária: Armadura em Escamas do Combatente Bravio"] = {
244248,
244249,
},
["Indumentária: Armadura em Escamas do Gladiador Bravio"] = {
244250,
244251,
},
["Indumentária: Armadura de Cetim do Gladiador Bravio de Elite"] = {
244252,
244253,
},
["Indumentária: Armadura de Cetim do Combatente Bravio"] = {
244254,
244255,
},
["Indumentária: Armadura de Cetim do Gladiador Bravio"] = {
244256,
244257,
},
["Indumentária: Armadura de Couro do Combatente Bravio"] = {
244258,
244259,
},
["Indumentária: Armadura de Couro do Gladiador Bravio de Elite"] = {
244260,
244261,
},
["Indumentária: Armadura de Couro do Gladiador Bravio"] = {
244262,
244263,
},
["Indumentária: Armadura de Cota Anilhada do Gladiador Bravio de Elite"] = {
244264,
244265,
},
["Indumentária: Armadura de Cota Anilhada do Combatente Bravio"] = {
244266,
244267,
},
["Indumentária: Armadura de Cota Anilhada do Gladiador Bravio"] = {
244268,
244269,
},
["Indumentária: Armadura de Tramavil do Gladiador Bravio de Elite"] = {
244270,
244271,
},
["Indumentária: Armadura de Tramavil do Combatente Bravio"] = {
244272,
244273,
},
["Indumentária: Armadura de Tramavil do Gladiador Bravio"] = {
244274,
244275,
},
["Indumentária: Armadura de Placa do Combatente Bravio"] = {
244276,
244279,
},
["Indumentária: Armadura de Placa do Gladiador Bravio de Elite"] = {
244277,
244278,
},
["Indumentária: Armadura de Placa do Gladiador Bravio"] = {
244280,
244281,
},
["Clearing Scene"] = {
244285,
},
["Quebrador de Inimigos"] = {
244291,
245458,
254655,
256224,
258686,
},
["Velen Escort 2"] = {
244295,
},
["Conceder Recursos da Ordem (4000)"] = {
244301,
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
["Portal Potencializado: Zoroth"] = {
244316,
244318,
244487,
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
["Reverberação de Chamas"] = {
244328,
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
296983,
356487,
},
["Canhão de Bolso"] = {
244345,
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
["Bênção de Karabor"] = {
244381,
244386,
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
244388,
253306,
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
244400,
246360,
246368,
246369,
246373,
396865,
396866,
396868,
397100,
454867,
454868,
455108,
},
["Dizimação"] = {
244399,
244410,
244448,
244449,
245338,
245768,
245770,
245771,
245772,
245790,
246686,
246687,
246689,
246690,
246691,
252793,
252795,
252796,
252797,
252798,
254946,
254948,
315769,
387176,
387180,
454873,
456985,
457555,
},
["_JKL - Copy in place example"] = {
244409,
},
["Final do Circuito de Treino"] = {
244413,
},
["Direhorn Training - Course Complete"] = {
244417,
},
["Mudança Umbrática"] = {
244433,
247576,
274665,
},
["Tricorne"] = {
244440,
},
["Arco de Chamas"] = {
244443,
244714,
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
["Ceifador Mascote 50"] = {
244466,
},
["Dispensado"] = {
244474,
},
["Determinação da Alma"] = {
244475,
244619,
244633,
244634,
244637,
},
["Null Touch (DEPRECATED)"] = {
244478,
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
244493,
244495,
244496,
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
245060,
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
["Q: 47248 Chipped Urn"] = {
244566,
},
["Q: 47248 Weathered"] = {
244567,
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
244583,
248819,
392253,
},
["Lodo do Caos"] = {
244588,
1251533,
1251534,
},
["Caminho Desolado"] = {
244589,
244767,
244825,
244831,
244833,
},
["Vileza Quente Feito Lava"] = {
244590,
},
["Credit - Escape into Gol Inath"] = {
244592,
},
["Alma Canalizada"] = {
244595,
244600,
244615,
},
["Expulsão Sombria"] = {
244599,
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
244612,
244613,
244661,
244664,
245153,
245211,
245277,
},
["Erguer Escudo"] = {
244617,
},
["Liberar Energia do Caos"] = {
244618,
},
["Segurar Arma de Haste Para Cima"] = {
244622,
},
["Potencialização da Alma"] = {
244629,
338924,
338928,
347054,
347055,
347058,
353744,
353745,
356854,
356855,
},
["Dor Calcinante"] = {
244631,
},
["Aplicar Bálsamo"] = {
244636,
},
["Predição"] = {
244642,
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
["Braseiro de Azzinoth"] = {
244665,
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
244677,
244687,
244689,
244692,
244706,
245485,
245486,
246192,
246194,
},
["Enxame de Meteoros"] = {
244678,
244680,
244686,
245767,
245769,
245919,
245920,
414433,
414436,
414437,
},
["Clarão Ardente"] = {
244681,
245021,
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
244693,
244718,
244736,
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
["Pterrorasa Espectral"] = {
244712,
},
["Q: 47250 Accepted"] = {
244715,
244723,
},
["Portal Potencializado: Rancora"] = {
244717,
246081,
246082,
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
1269408,
1270212,
1272074,
1286735,
1286736,
1286737,
},
["Tormento de Khaz'goroth"] = {
244733,
250333,
259066,
},
["TBC Timewalking RAID Marker"] = {
244735,
},
["Luz Perfurante"] = {
244738,
244739,
254302,
254303,
254312,
278236,
278237,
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
244751,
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
1263537,
1263538,
1263539,
1268722,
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
["Glaive Faminta"] = {
244785,
257938,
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
["Vontade Ardente de Taeshalach"] = {
244792,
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
["Campo Dimensional"] = {
244821,
244824,
},
["Borrasca Etérea"] = {
244834,
},
["Caos Pulsante"] = {
244841,
244842,
244843,
428428,
469963,
469964,
472681,
1262521,
1262522,
},
["Estocar"] = {
244845,
261866,
277296,
277901,
370559,
},
["Tocha Fulgurante"] = {
244846,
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
244853,
244864,
329748,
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
254022,
},
["Visões da Escuridão"] = {
244895,
},
["Ritual Renegado"] = {
244896,
252462,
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
["Catalyzing Presence"] = {
244901,
244903,
},
["Emissor de Escudo Vil"] = {
244902,
255140,
},
["Ativar Escudo Vil"] = {
244907,
},
["Sorver Essência"] = {
244915,
244918,
246805,
},
["Açoitamento do Caos"] = {
244916,
248733,
255284,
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
244926,
244942,
244946,
244948,
244949,
244952,
},
["Distorção do Caos"] = {
244934,
244940,
1242840,
1282348,
},
["Summon Empowered Tentacles"] = {
244943,
245037,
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
244954,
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
1282247,
1282248,
1282250,
},
["Consumição Sombria"] = {
244966,
},
["Evocar Núcleo Caótico"] = {
244967,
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
245012,
},
["Alma do Umbralâmina"] = {
245011,
247509,
},
["Equilíbrio do Mestre Cervejeiro"] = {
245013,
},
["Erupção Latente"] = {
245014,
245018,
},
["Escolha do Loa de Nazmir"] = {
245019,
},
["Evocação Sombria"] = {
245020,
348629,
352530,
354162,
355124,
355125,
355449,
},
["Remanescente em Chamas"] = {
245022,
245023,
},
["Fogo Definhante"] = {
245027,
245033,
245085,
245103,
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
245057,
},
["Blood Dissolve In"] = {
245044,
},
["Impacto Negro Potencializado"] = {
245045,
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
245064,
277274,
277275,
317545,
317546,
341865,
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
["Melancolia Voraz"] = {
245075,
},
["Cicatriz das Sombras"] = {
245077,
245100,
245149,
245151,
},
["Portal: Templo Negro"] = {
245079,
245111,
245173,
245411,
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
["Onda Demoníaca"] = {
245095,
},
["Liberando Espírito"] = {
245096,
254041,
},
["Fã Número Um"] = {
245102,
},
["Sombras Nauseantes"] = {
245104,
245118,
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
245108,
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
["Ruptura Torpe"] = {
245115,
},
["Receiving Message"] = {
245120,
},
["Estouro Entrópico"] = {
245121,
246638,
253290,
371823,
371826,
1269378,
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
["Barragem Arenosa"] = {
245141,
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
["Luz do Brilho Eterno"] = {
245157,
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
245163,
245240,
},
["Fragmento do Desespero"] = {
245164,
245165,
245177,
1261647,
},
["Set Vignette Record Override Points DNT"] = {
245171,
},
["Evocar Módulo Disruptor"] = {
245174,
255147,
},
["Void Tear Open"] = {
245176,
},
["Desespero Eruptivo"] = {
245178,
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
251219,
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
["Q: 47248 Battered"] = {
245214,
},
["Crash Targeting Aura (No Players)"] = {
245216,
},
["Q: 47248 Broken Urn"] = {
245217,
},
["Q: 47248 Dusty Urn"] = {
245220,
},
["Cannon Shield State"] = {
245222,
},
["Q: 47248 Waterlogged"] = {
245223,
},
["Assumindo o comando"] = {
245227,
245229,
},
["Soulbound - Mambu"] = {
245232,
},
["Soulbound - Gee'dae"] = {
245233,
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
245242,
245244,
249057,
249058,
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
267008,
306881,
307632,
309466,
309771,
329569,
1228052,
},
["Crona RP: Todos os Diálogos Concluídos"] = {
245283,
},
["Picareta de Mineração"] = {
245284,
},
["Aniquilação Potencializada"] = {
245287,
245288,
245354,
},
["Dizimação Potencializada"] = {
245294,
},
["Ferver Sombras"] = {
245295,
255223,
},
["Event - Guards Attack"] = {
245297,
},
["Tormenta Calcinante"] = {
245301,
246014,
254653,
256225,
},
["Create Arena Trigger"] = {
245306,
265940,
},
["Tempestade de Trevas"] = {
245307,
245337,
245350,
245444,
252861,
252919,
253020,
254018,
254574,
255232,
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
["Q: 47248 Ancient Urn"] = {
245313,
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
245332,
1223426,
},
["Escudo de Orbe Vil"] = {
245334,
},
["Bombardeio Sagrado"] = {
245335,
245336,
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
["Pulso Titânico"] = {
245348,
245349,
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
329623,
336182,
},
["Poço do Caos"] = {
245361,
245365,
245373,
306643,
1235206,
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
246096,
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
["Feixe de Mojo"] = {
245375,
},
["Feixe de Barreira de Mojo"] = {
245378,
},
["Gatilho de Barco por Perto"] = {
245380,
},
["Mira Certeira de Filinto"] = {
245381,
245619,
},
["Lâmina Tóxica"] = {
245388,
245389,
257281,
257282,
},
["Lamento de Naaru"] = {
245393,
245396,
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
["Sinal de Navio"] = {
245437,
},
["Prayer of Healing (Sarah's Precast Missile Test)"] = {
245438,
245448,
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
["Prayer of Mending"] = {
245451,
245452,
245453,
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
["Sombras Uivantes"] = {
245504,
249212,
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
245517,
245519,
1229084,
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
["Bruma Entrópica"] = {
245522,
254613,
1232287,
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
["Forjar Cristal de Alma"] = {
245537,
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
["Teleporte: Retorno a Karazhan"] = {
245588,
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
245601,
249350,
254621,
448912,
1221207,
1236186,
1237745,
1242824,
1246881,
1262510,
1263264,
1271094,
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
245616,
245645,
},
["Ilha Concluída"] = {
245618,
},
["Aprisionamento do Sangue"] = {
245620,
},
["Descida da Aranha do Teto"] = {
245624,
},
["Sabre Rodopiante"] = {
245627,
245629,
245630,
245634,
246486,
},
["Chamas Incontidas"] = {
245631,
245632,
246060,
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
["Caster Revamp - Cast Sweep"] = {
245646,
},
["Raiva do Caos"] = {
245647,
245648,
245649,
245650,
245651,
},
["Cobras Envasadas"] = {
245654,
},
["Caos Propagante"] = {
245655,
245656,
426283,
430805,
},
["Placing Tablet"] = {
245666,
245667,
245668,
245669,
245670,
},
["Chamas de Khaz'goroth"] = {
245671,
245674,
245937,
},
["Caster Revamp - Cast Curse"] = {
245675,
},
["Caster Revamp - Cast Strong"] = {
245676,
},
["Caster Revamp - Cast Strong Up"] = {
245679,
},
["Indumentária: Paramentos Gravados com Mana"] = {
245680,
},
["Caster Revamp - Cast Strong Out"] = {
245681,
},
["Caster Revamp - Cast Twist Up"] = {
245682,
},
["Indumentária: Induto do Predador de Obsidiana"] = {
245683,
},
["Indumentária: Armadura de Der'izu"] = {
245684,
},
["Indumentária: Loriga do Íntegro"] = {
245685,
},
["Que fashion!"] = {
245686,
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
245706,
246660,
246671,
254578,
254579,
254581,
258162,
414935,
},
["Direhorn Training - Vehicle Abandon"] = {
245711,
},
["Luz Bifurcada"] = {
245712,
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
["Ferida Sombria"] = {
245722,
254582,
456719,
},
["Persegue-céus de Ventobravo"] = {
245723,
},
["Interceptador de Orgrimmar"] = {
245725,
},
["Dump Auras"] = {
245726,
252910,
},
["Emergência de Moda"] = {
245730,
},
["Camera: Test - IGC"] = {
245732,
},
["Direhorn Training - Clear Quest"] = {
245733,
},
["Murchamento Sombrio"] = {
245735,
249080,
},
["Dilaceração do Caos"] = {
245736,
254583,
260199,
274242,
277525,
309894,
309997,
317021,
},
["Estiloso!"] = {
245743,
},
["Inkrot Transmog Test Spell"] = {
245755,
},
["Lanches de Nomi"] = {
245760,
},
["Nomi Snacks Visual"] = {
245761,
},
["Essência da Mãe da Vida"] = {
245764,
253875,
},
["Colisão do Caos"] = {
245766,
245773,
},
["Interrupção Sombria"] = {
245774,
245775,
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
245780,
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
245789,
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
245797,
},
["Resíduo Negro"] = {
245799,
},
["Escuridão Devastadora"] = {
245800,
245801,
245802,
245803,
245806,
348648,
348649,
348650,
1246584,
1246730,
},
["Pergaminho dos Arautos do Caos"] = {
245805,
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
["Pesadelo Interminável"] = {
245822,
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
["Caster Revamp - Warlock Ready"] = {
245841,
},
["Caster Revamp - Mage Ready"] = {
245843,
},
["Contador de Tiques"] = {
245845,
},
["Cancel Ticker Timer"] = {
245847,
},
["Caster Revamp - Druid Ready"] = {
245848,
},
["Caster Revamp - Shaman Ready"] = {
245849,
},
["Launch Emerald Dragonshrine Quest"] = {
245850,
},
["Caster Revamp - Priest1 Ready"] = {
245853,
},
["Caster Revamp - Priest2 Ready"] = {
245854,
},
["Apanhador de Pesadelos"] = {
245863,
245865,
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
["Exsudar Veneno"] = {
245883,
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
245906,
245908,
245909,
245910,
245921,
246366,
},
["Restos Incandescentes"] = {
245905,
245916,
},
["Lavrado em Chamas"] = {
245911,
},
["Isolado"] = {
245914,
},
["Salto no Ponto"] = {
245925,
245929,
245974,
245976,
},
["Ataque Grandioso"] = {
245932,
245936,
245986,
247155,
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
["Summon Empowered Ember"] = {
245955,
245956,
245957,
},
["Empowered Ember Cosmetics"] = {
245958,
},
["Teleport Disconnected Highmountain Scenario Player"] = {
245959,
},
["Erupção Fulgurante Potencializada"] = {
245960,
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
351205,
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
245985,
260237,
325476,
335141,
335142,
1282588,
},
["Rutilando Vigorosamente"] = {
245988,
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
["Verdade Inegável"] = {
246025,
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
["Adormecer"] = {
246043,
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
273396,
},
["Bênção de Sargeras"] = {
246057,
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
["Implosão Catastrófica"] = {
246075,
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
["Aplicando Bálsamo"] = {
246085,
376906,
},
["Power Word: Radiance (Sarah's Precast Missile Test)"] = {
246097,
},
["Âncora de Vilardósia"] = {
246098,
247700,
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
1277711,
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
258107,
259281,
259291,
262158,
274758,
278334,
278368,
282428,
284219,
287342,
287357,
290128,
291440,
292494,
294230,
296396,
296400,
296401,
299572,
340874,
362492,
365352,
420646,
443980,
1214828,
1228091,
1263292,
1263347,
1279194,
1292567,
1292568,
1319528,
1319529,
},
["Palma da Anulação"] = {
246133,
246134,
246135,
246136,
259980,
259982,
259984,
1268916,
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
["Portal Potencializado: Nathreza"] = {
246154,
246157,
},
["Estouro Fragmentado"] = {
246156,
},
["Enxame de Morcevil"] = {
246160,
},
["Olhar da Destruição"] = {
246161,
246162,
246171,
},
["Ataque Relâmpago de Meridiano"] = {
246169,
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
1216194,
1217752,
1217756,
},
["Visões do Presa de Ouro"] = {
246186,
263442,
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
["Notas Mortais Ressoantes"] = {
246193,
},
["Ping Artillery - AP"] = {
246200,
},
["Cápsula Potencializada com Azerita"] = {
246203,
},
["Teia Acídica"] = {
246208,
249211,
},
["Chama Castigadora"] = {
246209,
},
["Maldição da Pegada da Morte"] = {
246210,
},
["Guincho do Nascitumba"] = {
246211,
},
["Bolsa do Brigão - Clanque"] = {
246212,
},
["Barragem Sagrada"] = {
246213,
246214,
246219,
246254,
},
["Eco de Apresentação"] = {
246215,
246216,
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
["Fantasia Soberba de Xavius"] = {
246237,
},
["Naxxy Cosmetic"] = {
246238,
246239,
},
["Fantasia de Rabo de Cavalo"] = {
246241,
},
["Fantasia de Cabeça de Cavalo"] = {
246242,
},
["Convocar a Tempestade"] = {
246243,
381305,
},
["Infernal Tower 2"] = {
246252,
},
["Peixe Resplendescama"] = {
246253,
},
["Lucromatizador"] = {
246255,
248446,
259503,
259504,
301935,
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
["Terror de Urok"] = {
246275,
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
["Mostrar Grogue"] = {
246282,
},
["Canhões de Zeb'ahari"] = {
246285,
},
["Hearthestação"] = {
246289,
246351,
},
["Automati-Deck"] = {
246290,
},
["Caos Entrópico"] = {
246291,
246295,
246299,
246306,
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
["Ferimento Sinistro"] = {
246312,
},
["Artilharia da Paráxis"] = {
246313,
246315,
248836,
252510,
},
["Essência de Veneno"] = {
246316,
},
["Lâmina da Negação"] = {
246317,
252695,
},
["Soul Drain REMOVED"] = {
246320,
},
["Jinxed REMOVED"] = {
246322,
},
["AI Cast - Opening"] = {
246323,
},
["Força Entrópica"] = {
246324,
246326,
},
["Maldição do Encolhimento"] = {
246325,
},
["Bastões de Dança Eternos"] = {
246327,
},
["Surto de Brumas"] = {
246328,
},
["Pés Velozes"] = {
246330,
382260,
450503,
},
["Erupção Etérea"] = {
246340,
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
["Arcane Shot"] = {
246362,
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
["Página do Diário de Rakera"] = {
246378,
},
["Romper Teia"] = {
246388,
328317,
},
["Conjunto de Armas de Brinquedo"] = {
246407,
246413,
},
["Sono Descarnado"] = {
246409,
},
["Pergaminho dos Eredun"] = {
246415,
},
["Vínculo com o Coração Vil"] = {
246421,
248011,
248019,
248022,
248023,
255222,
},
["O Presente Perfeito"] = {
246422,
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
["Jogar Baqueta"] = {
246438,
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
274108,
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
["Evocar Reflexão Sinistra"] = {
246461,
},
["Comandar Reflexões Sinistras"] = {
246463,
},
["Torrente Sinistra"] = {
246464,
406342,
406343,
406344,
},
["Reflexões Sinistras"] = {
246466,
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
246476,
246478,
246483,
252698,
253206,
253207,
1232918,
1269137,
1269138,
1269139,
},
["Dump Auras - Current Complete"] = {
246477,
},
["Música"] = {
246479,
246750,
246767,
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
["Flame State"] = {
246496,
},
["Inicializando"] = {
246504,
},
["Geração do Aniquilador"] = {
246511,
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
246551,
246553,
},
["Cápsula de Absorção de Raios"] = {
246554,
},
["Nocaute"] = {
246555,
282514,
471653,
},
["Explosivos Militares"] = {
246556,
246557,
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
["Reconstituir"] = {
246589,
},
["Lâminas-caóticas"] = {
246590,
},
["Elementos Concentrados"] = {
246594,
},
["Impacto Apocalíptico"] = {
246599,
246629,
246634,
250533,
251911,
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
246641,
246653,
254618,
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
411512,
474730,
},
["Aura de Temporizador do Cenário de Crona"] = {
246650,
},
["Vileza Explosiva"] = {
246655,
246663,
246676,
249968,
249969,
249970,
250910,
},
["Explosão Titânica"] = {
246656,
},
["Impacto da Aniquilação"] = {
246666,
303206,
},
["Garras do Caos"] = {
246669,
246672,
246673,
246684,
403358,
403360,
403364,
403369,
408448,
411236,
411240,
411241,
411242,
456453,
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
["Caster Revamp - Cast Race"] = {
246696,
},
["Marca da Negação"] = {
246697,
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
["Goró Pesado"] = {
246710,
},
["Aprimorar"] = {
246711,
247249,
247251,
293779,
293780,
296653,
345966,
345970,
345971,
356612,
361234,
361235,
370354,
385392,
385394,
385395,
385396,
387544,
397769,
397770,
397771,
404501,
404504,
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
246716,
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
["Granadas de Foguete"] = {
246722,
246723,
},
["Barulhos Estranhos"] = {
246725,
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
246779,
248214,
},
["Essência Estabilizada"] = {
246747,
},
["Criticamente na Vibe"] = {
246749,
},
["Angústia Penetrante"] = {
246751,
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
["Orbe da Deflexão"] = {
246775,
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
246840,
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
["Atirar Esfera"] = {
246809,
363403,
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
["Reputação com Crona"] = {
246819,
246827,
246828,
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
["Presas da Revoada Bronze"] = {
246830,
},
["Pelego da Revoada Bronze"] = {
246831,
},
["Asas da Revoada Bronze"] = {
246832,
},
["Distintivo da Revoada Bronze"] = {
246835,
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
["Destruição Atratora"] = {
246848,
247159,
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
["Erguendo..."] = {
246868,
246877,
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
419289,
419292,
419370,
},
["Trigger Nearby Rounds"] = {
246894,
260105,
},
["Projéteis de Devastador Voláteis"] = {
246895,
},
["Ativar Holofotes"] = {
246899,
},
["Irrupção Negra"] = {
246900,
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
341767,
341770,
1283470,
1283474,
1309980,
},
["Vinculação: Zoroth"] = {
246911,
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
["Vínculo Rompido"] = {
246916,
246927,
246930,
},
["Dizimação Descontrolada"] = {
246919,
246920,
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
["Vinculação: Rancora"] = {
246925,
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
247008,
},
["Devorar Urok"] = {
246967,
},
["Glifo de Estilhaços Flutuantes"] = {
246972,
246984,
},
["Glifo de Estilhaços Abrasantes"] = {
246975,
246982,
},
["Warn the Tribes Kill Credit"] = {
246977,
},
["Port In do Dragão do Tempo"] = {
246980,
},
["Estilhaços Abrasantes"] = {
246981,
},
["Estilhaços Flutuantes"] = {
246983,
},
["Feridas Vis"] = {
246989,
},
["Larry Test Shake"] = {
246991,
},
["Impacto Enorme"] = {
246994,
},
["Mestre dos Carniçais"] = {
246995,
},
["Glifo de Estilhaços Vilificados"] = {
246997,
246999,
},
["Estilhaços Vilificados"] = {
246998,
},
["Summon TEST"] = {
247000,
},
["Explodindo"] = {
247002,
247003,
266471,
},
["Tempo Roubado"] = {
247004,
247006,
247007,
},
["A Corrida Deve Continuar!"] = {
247005,
},
["Caster Revamp - Cast Shaman"] = {
247011,
},
["Caster Revamp - Cast Mage"] = {
247013,
},
["Caster Revamp - Cast Druid"] = {
247015,
},
["Caster Revamp - Cast Priest"] = {
247016,
},
["Caixa de Lembrança"] = {
247020,
247021,
247022,
247023,
247024,
247025,
},
["Caster Revamp - Cast Priest Forward"] = {
247029,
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
["Caster Revamp - Cast Warlock"] = {
247037,
},
["Frenesi Enlouquecido"] = {
247038,
},
["Familiar do Gelo"] = {
247042,
257933,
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
247060,
287476,
288658,
291577,
292445,
302865,
302870,
316387,
316390,
316391,
316392,
316393,
322097,
329044,
331656,
331657,
332171,
336558,
337509,
345400,
352846,
357366,
362293,
407192,
1302385,
},
["Sinalizador Sulfúreo"] = {
247063,
},
["Explodindo!"] = {
247068,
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
["Dilaceração de Chamas Potencializada"] = {
247079,
255058,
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
["Catalisado"] = {
247091,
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
["Lança da Morte"] = {
247119,
},
["Marmota Furtiva"] = {
247123,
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
["Machadinha Negra"] = {
247138,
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
["Obter Chave"] = {
247151,
},
["Obter Sinalizador"] = {
247152,
},
["Obter Pedra-da-lua"] = {
247153,
},
["Obter Documentos"] = {
247154,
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
["Máscara do Cabeça Praguenta de Queixo Caído"] = {
247219,
},
["Máscara do Cabeça Praguenta com Moicano"] = {
247220,
},
["Máscara do Cabeça Praguenta à la Romero"] = {
247221,
},
["Máscara do Cabeça Praguenta com Colmeia Elétrica"] = {
247222,
},
["Máscara do Cabeça Praguenta com Ricto Sinistro"] = {
247223,
},
["Máscara do Cabeça Praguenta com Feridas Terríveis"] = {
247224,
},
["Máscara de Diabrina Estígia"] = {
247225,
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
["Kate's test spell"] = {
247248,
},
["Ponto de Pressão"] = {
247255,
278577,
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
382212,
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
["Fracos Voláteis"] = {
247307,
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
["Evocar Ur'zul"] = {
247329,
247374,
252303,
252458,
268001,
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
247388,
247397,
247668,
247681,
248223,
250002,
},
["Selar Porta de Estase"] = {
247377,
},
["Explosão Estática"] = {
247378,
},
["Suspiro Sonolento"] = {
247379,
247382,
247389,
},
["Infecção de Carrapatroz"] = {
247383,
},
["Send Event: Meet Velen Complete"] = {
247385,
},
["Granada Pulsante Potencializada"] = {
247390,
247398,
247400,
248068,
248154,
248155,
248156,
250006,
250007,
250009,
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
["Eletrocutar!"] = {
247424,
},
["Cidadela"] = {
247434,
},
["Barco do Randall"] = {
247435,
},
["Náusea"] = {
247441,
},
["Cria Grotesca"] = {
247443,
247447,
247497,
247498,
247499,
},
["Espiral Ativa"] = {
247446,
},
["Dirigível de Negraluna"] = {
247448,
},
["Gás da Praga"] = {
247450,
247569,
249013,
282199,
282242,
282614,
},
["Macaco Minerador"] = {
247452,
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
["Ratoupeira"] = {
247474,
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
247495,
247577,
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
247502,
261418,
267183,
},
["Alma do Arquidruida"] = {
247503,
247505,
247506,
247507,
247508,
},
["Preparar Morteiro"] = {
247514,
265884,
},
["Arrasa-corações"] = {
247517,
},
["Alma do Senhor da Morte"] = {
247518,
247523,
247524,
247525,
},
["Estabelecer Vínculos"] = {
247519,
},
["Alma do Matador"] = {
247520,
247521,
247786,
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
["Alma do Mestre da Caça"] = {
247529,
247530,
247531,
247533,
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
["Feitiço Pérfido"] = {
247549,
247551,
},
["Bomba de Sonolência"] = {
247552,
254244,
255029,
257196,
},
["Alma do Arquimago"] = {
247553,
247554,
247555,
247556,
},
["Alma do Grão-mestre"] = {
247558,
247559,
247560,
247561,
},
["Gás da Sonolência"] = {
247565,
},
["Alma do Grão-lorde"] = {
247566,
247578,
247579,
247580,
},
["Ativando Totens"] = {
247581,
247789,
247790,
},
["Hub Tour Conversation 01"] = {
247583,
},
["Sementes do Caos"] = {
247585,
247586,
247588,
247589,
247592,
},
["Holy Word: Chastise"] = {
247587,
},
["Alma do Sumo Sacerdote"] = {
247591,
247593,
247594,
247595,
},
["Alma do Clarividente"] = {
247598,
247600,
247601,
247602,
},
["Alma do Senhor do Éter"] = {
247603,
247605,
247607,
247608,
},
["Procurar por Mineradores"] = {
247606,
},
["Alma do Senhor da Batalha"] = {
247610,
247611,
247612,
247618,
},
["Runa Vantus: Antorus, o Trono Ardente"] = {
247614,
247615,
247616,
247617,
},
["Elixir de Sangue Leve"] = {
247619,
247620,
247622,
247625,
252258,
},
["Debug Wave Portal Teleport"] = {
247626,
},
["Indumentária: Ornato do Áugure Temporal"] = {
247627,
},
["Indumentária: Vestimentas Marcadas pela Fissura"] = {
247628,
},
["Indumentária: Malha da Sentinela das Eras"] = {
247629,
},
["Indumentária: Placas do Guardião do Tempo"] = {
247630,
},
["Campo da Morte"] = {
247632,
247635,
},
["Eredar Spirit Death State (Large)"] = {
247636,
},
["Ferry Dock Objective Complete"] = {
247639,
},
["Disfarce de Grimpagris"] = {
247642,
247648,
266248,
266466,
},
["Fissura Volátil"] = {
247643,
1238206,
1238210,
1238228,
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
355480,
355487,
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
["Aura do Ajuste de Contas"] = {
247675,
},
["Uivo Mortal"] = {
247678,
},
["Troll Sangrento Comendo Osso"] = {
247682,
},
["Lágrimas dos Naaru"] = {
247686,
247688,
247690,
247691,
},
["Continuidade de Lembrança"] = {
247692,
247693,
},
["Pedra do Alquimista Astral"] = {
247694,
247695,
247696,
247697,
},
["Transmutar: Sarguerita Primeva"] = {
247701,
},
["Grilhões da Fé"] = {
247702,
247730,
},
["Impactos Carregados"] = {
247704,
247707,
247711,
247716,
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
247710,
247713,
247714,
248870,
},
["Crystal State"] = {
247715,
},
["Sapatilhas de Redução Gravitacional"] = {
247717,
247732,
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
["Gerador de Buraco de Minhoca: Argus"] = {
247744,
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
["Coroa Cósmica Empirítica"] = {
247751,
247754,
247755,
},
["Flight Master Objective Complete"] = {
247752,
},
["Hub Tour Conversation Flight Master"] = {
247753,
},
["Coroa Profunda Empirítica"] = {
247756,
247757,
247758,
},
["Corrida por Gnomeregan"] = {
247759,
247768,
},
["Prospecção em Massa de Empirita"] = {
247761,
},
["Coroa Elemental Empirítica"] = {
247762,
247763,
247764,
},
["Coroa Titânica Empirítica"] = {
247765,
247766,
247767,
},
["Cronocarismático"] = {
247769,
247770,
},
["Quemirina Escura Mortal"] = {
247771,
},
["Luxosfena Veloz"] = {
247772,
},
["Arguilita Primorosa"] = {
247773,
},
["Labradorita Versátil"] = {
247774,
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
["Guarda-ombros Bestiais"] = {
247800,
247801,
247802,
},
["Espaldares Bestiais"] = {
247803,
247804,
247805,
},
["Frog Talk 2"] = {
247806,
},
["Calções de Teceluma"] = {
247807,
247808,
247809,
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
["Trituração em Massa de Glória-astral"] = {
247861,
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
["Juntar Receita de Culinária"] = {
247875,
},
["Armadilha para Caranguejo"] = {
247876,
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
["Impacto Fumegante"] = {
247901,
247908,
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
["Cadência Umbrática"] = {
247930,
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
["Choque de Tristeza"] = {
247948,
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
247962,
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
["Gargantilha Recoberta por Mana"] = {
248012,
},
["Corrente de Mana Ostentativa"] = {
248013,
},
["Corrente de Contas Manaforjada"] = {
248014,
},
["Manatrança Elegante"] = {
248015,
},
["Medalhão de Memórias Mágicas"] = {
248016,
},
["Cronômetro Sutil"] = {
248017,
},
["Cartão Managráfico"] = {
248018,
},
["Chromie Leash/Teleporter"] = {
248024,
},
["Evocar Protodragonete Bronze"] = {
248025,
},
["Aptidão com Esfera Verdejante"] = {
248026,
},
["Coração Abrasador"] = {
248029,
},
["Canção do Camaleão"] = {
248034,
},
["Passagem Para Lugar Nenhum"] = {
248035,
},
["Fogo nas Profundezas"] = {
248036,
},
["Auréola Interna"] = {
248037,
},
["Tortaka Spirit Aura"] = {
248038,
},
["Último Suspiro do Malte do Trovão"] = {
248044,
},
["Protocolo de Expurgação"] = {
248048,
248061,
258020,
258021,
259493,
350534,
352538,
354742,
456948,
456952,
456956,
456986,
},
["Divisão de Essência"] = {
248049,
248232,
266067,
266068,
266069,
266080,
},
["War-Adept Essence Visual"] = {
248052,
},
["Casca Ígnea"] = {
248053,
},
["Bênção de Pa'kul"] = {
248054,
259241,
260072,
},
["Avanço Sombrio"] = {
248055,
248057,
248059,
248060,
254598,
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
["Corrupção do Esfolador de Almas"] = {
248066,
},
["Grande Golpe"] = {
248067,
248071,
254601,
},
["Impacto de Estilhaço Potencializado"] = {
248070,
248076,
248077,
248079,
248080,
248094,
248309,
},
["Chaos Theory"] = {
248072,
},
["Abraço do Oblívio"] = {
248074,
},
["Desativar Nascente do Coração"] = {
248078,
},
["Adorno de Beemote"] = {
248081,
},
["Ofidioglossia"] = {
248084,
248085,
},
["Bênção de Gonk"] = {
248086,
},
["Celeridade dos Correventos"] = {
248087,
248088,
281297,
},
["Manto do Predador Oculto"] = {
248089,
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
["Arcane Barrage Procs Arcane Orb"] = {
248098,
},
["Núcleo Infernal Contido"] = {
248099,
248146,
},
["Fragmentos Estilhaçados de Sindragosa"] = {
248100,
248176,
},
["Soprar do Vento"] = {
248101,
281452,
},
["Pilares da Luz Interna"] = {
248102,
281291,
},
["Expurgo do Inquisidor Escarlate"] = {
248103,
248289,
},
["Bravura da Horda"] = {
248104,
},
["A Coroa Vazia"] = {
248106,
248201,
281492,
},
["Maldição da Inquietude"] = {
248107,
281493,
},
["Send Event Delay"] = {
248108,
},
["O Primeiro dos Mortos"] = {
248110,
248210,
},
["Tempestários do Ascendente"] = {
248111,
},
["O Ceifador Mestre"] = {
248113,
},
["Espelho Sangrento de Ararat"] = {
248117,
},
["O Olho da Grande Tempestade"] = {
248118,
},
["Gritadores da Morte"] = {
248119,
},
["Berserkers Valarjares"] = {
248120,
},
["Ritual de Dissipação"] = {
248123,
248125,
},
["Sacrificar Loa"] = {
248124,
},
["Protegido com Runas"] = {
248127,
},
["Resto Escurecido"] = {
248128,
248129,
248130,
1262060,
1262097,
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
248133,
331689,
356204,
356205,
356206,
356207,
},
["Grilhões de Rezan"] = {
248134,
248135,
},
["Evocar Espreitadores do Abismo"] = {
248136,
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
["Núcleo em Erupção"] = {
248147,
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
["Luz da Lua Radiante"] = {
248163,
394121,
},
["Soltar Rezan"] = {
248164,
272998,
},
["Cone da Morte"] = {
248165,
248166,
256457,
333733,
333735,
333736,
342053,
342054,
342583,
342584,
342641,
364643,
364644,
371169,
},
["Névoa Mortal"] = {
248167,
248290,
266981,
266982,
},
["Força de Magma"] = {
248168,
248169,
470647,
470648,
},
["Garra Fumegante"] = {
248170,
248171,
},
["Açougueiro Dracopresa"] = {
248172,
248173,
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
["Esfolamento Sombrio"] = {
248184,
254577,
},
["Activate Vindicaar Target"] = {
248188,
},
["Conversation with Rezan and Rastakhan"] = {
248189,
},
["Ilhas"] = {
248191,
259547,
273902,
286094,
286491,
298511,
},
["Credit - fetish interact"] = {
248192,
},
["Pergaminho do Inferno"] = {
248193,
253210,
},
["Mochilas Voadoras"] = {
248194,
248995,
},
["Aura de Corte de Distância de Kil'jaeden"] = {
248197,
},
["Matapedra"] = {
248198,
},
["Gumedonho"] = {
248199,
},
["Grande Anel Arcano"] = {
248200,
470627,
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
417260,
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
["Armas do Mestre de Matilha"] = {
248218,
470629,
},
["Âmago do Caos"] = {
248219,
248296,
},
["Trilha-guia Tortollana"] = {
248220,
},
["Reação Sombria"] = {
248221,
270374,
},
["Plataforma de Salto"] = {
248222,
361924,
361925,
361937,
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
["Costura Negra"] = {
248239,
248249,
254606,
},
["Evocar Draco Bronze Atemporal"] = {
248240,
},
["Bruma do Charco"] = {
248243,
},
["Escolher Julgamento da Luz"] = {
248244,
},
["Escolher Conexão ao Coração Vil"] = {
248245,
},
["Ganhou Ponto"] = {
248246,
},
["Perdeu Ponto"] = {
248247,
},
["Esporos Catalíticos"] = {
248248,
},
["Pouso Infernal"] = {
248250,
255472,
},
["Foguetes Infernais"] = {
248252,
248255,
},
["Soprafogo"] = {
248256,
},
["Punho de Sangue"] = {
248257,
470637,
},
["General Trigger 22 to Self"] = {
248258,
},
["Estoque do Taberneiro"] = {
248260,
470631,
},
["Aniquilador Forjacrânio"] = {
248262,
},
["Keris de Zul'Serak"] = {
248264,
},
["A Mão Cruel de Tico"] = {
248265,
},
["Punho dos Malditos"] = {
248266,
},
["Ceifa-almas"] = {
248267,
},
["Lâmina do Ignóbil"] = {
248269,
},
["Águas do Afogamento"] = {
248270,
278817,
},
["Evocar Mecatraje Forjado a Luz"] = {
248272,
248273,
250436,
255492,
},
["Martelo de Fogo do Galgann"] = {
248274,
},
["Cospeçonha"] = {
248276,
265238,
},
["Estoque Gancho Mau"] = {
248277,
},
["Impacto do Julgamento"] = {
248291,
248292,
249981,
249993,
250433,
250889,
},
["A Dama de Alabastro"] = {
248295,
335928,
},
["Cosmetic Acid Spit"] = {
248299,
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
1302953,
},
["Orbe da Praga Anímica"] = {
248317,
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
["Talismã do Profeta"] = {
248345,
252295,
},
["Marca do Segundo"] = {
248362,
},
["PPLP Active"] = {
248363,
},
["Rastro Vil"] = {
248365,
248795,
248796,
250151,
250170,
},
["Ferro"] = {
248366,
259942,
260801,
261664,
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
["Orbe da Praga"] = {
248376,
},
["Receita: Elixir de Sangue Leve"] = {
248381,
},
["Definir Nível de item"] = {
248384,
248385,
248386,
248387,
254483,
},
["Praga Anímica"] = {
248396,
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
["Fel Heart Bond Frayed"] = {
248419,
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
248424,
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
["Imagens da Ruína"] = {
248442,
248444,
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
308211,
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
["Pergaminho de Ilusão"] = {
248495,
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
248519,
},
["Talgath Appears"] = {
248520,
},
["Shadowy Illusion Visual"] = {
248524,
},
["Forma de Gral"] = {
248527,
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
["_JKL - AI Behavior Tree Test"] = {
248536,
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
["Bônus 2.0 - Imune a Dano - Visual de Lançamento"] = {
248570,
},
["Impacto Terrível"] = {
248572,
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
248596,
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
["Gêiser de Azerita"] = {
248668,
291100,
291102,
},
["Tormento Desenfreado"] = {
248669,
248671,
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
248695,
289971,
289974,
289975,
1240083,
1249457,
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
248725,
248732,
248740,
248835,
},
["_JKL - Behavior Tree - Cancel Marker Aura - X"] = {
248726,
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
["Crepúsculo Eterno"] = {
248736,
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
["Ocultação da Vindicaar"] = {
248778,
248820,
},
["Mortalha dos Ecos Arcanos"] = {
248779,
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
248861,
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
248803,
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
["Prototype Gravitational Reduction Slippers - Cover"] = {
248872,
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
["Crítico de Polimorfia"] = {
248888,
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
248921,
},
["A Harsh Mistress - Text Aura 01"] = {
248907,
},
["A Harsh Mistress - Text Aura 02"] = {
248908,
},
["Óleo de Bronzeamento de Enstraa"] = {
248914,
},
["Destroy Mats - Abandon - Empyrial Breastplate"] = {
248916,
},
["Tocado pela Tempestade"] = {
248918,
257773,
371581,
388935,
389544,
389592,
389608,
},
["Bênção do Clamacéus"] = {
248922,
257730,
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
["Conceder Conexão ao Coração Vil"] = {
248953,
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
["Argus Troop - Recruit Felbroken"] = {
248970,
},
["Abandon Scenario - Throne of the Four Winds"] = {
248971,
},
["Argus Troop - Recruit Voidbroken"] = {
248972,
},
["Abandon Scenario - Trial of Rage"] = {
248973,
},
["Argus Troop - Recruit Army of the Light"] = {
248974,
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
["Escolher Chamado da Luz"] = {
248996,
},
["Conceder Chamado da Luz"] = {
248997,
},
["Animation Test - Troll Wheelbarrow"] = {
248998,
},
["Escolher Dispositivo Ocultador Vindicaar"] = {
248999,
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
["Feedback - Foul Steps"] = {
249014,
},
["Feedback - Burning Embers"] = {
249015,
},
["Feedback - Targeted"] = {
249016,
},
["Feedback - Arcane Singularity"] = {
249017,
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
["Entrada Instável"] = {
249082,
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
["Reconstituição Sombria"] = {
249113,
265089,
307569,
},
["Dissipação Fraca"] = {
249115,
},
["Boss Fel Reaver Defeated"] = {
249117,
},
["Drain Sapped Voidlord Cosmetic"] = {
249120,
},
["Ruína Final"] = {
249121,
357551,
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
["Testing 01"] = {
249166,
},
["Troll Forest Cafe: Area Trigger Rain F/X"] = {
249199,
},
["Boss Eonar Approach"] = {
249247,
},
["Fissura Ardente"] = {
249252,
249253,
249254,
},
["Fissura Vil"] = {
249262,
249265,
249266,
},
["Fissura Negra"] = {
249267,
249269,
249270,
254099,
254100,
254101,
},
["Agarrão"] = {
249274,
249721,
249812,
249813,
261509,
261512,
281472,
335962,
345955,
400672,
403009,
1295604,
1295605,
1295607,
},
["Summon Demon Combatant"] = {
249280,
},
["Obliteração Consumidora"] = {
249293,
},
["Void Sludge Screen Effect"] = {
249294,
},
["Transformar Eonar"] = {
249296,
},
["Chamas da Recriação"] = {
249297,
249303,
249418,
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
249455,
428522,
433885,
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
["Porta da Armaria Aberta"] = {
249444,
},
["Destranca a Armaria do Triunvirato"] = {
249446,
},
["Partida da Vindicaar"] = {
249454,
},
["Chegada da Vindicaar"] = {
249456,
},
["Impacto da Desgraça"] = {
249458,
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
["Shadow State"] = {
249500,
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
["Demolição Diabólica"] = {
249539,
249541,
},
["Corrida Impactante"] = {
249543,
249544,
249547,
249549,
},
["Sair do Navio"] = {
249568,
},
["Canhões de Bombordo, Disparar!"] = {
249592,
},
["Canhões a Estibordo, Disparar!"] = {
249594,
},
["Fel State"] = {
249595,
},
["Vento Favorável"] = {
249597,
270001,
308200,
374149,
374154,
375556,
378105,
391958,
393597,
},
["Essência em Erupção"] = {
249629,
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
["Poço Sagrado"] = {
249676,
249677,
250707,
},
["Dizimação Reveberante"] = {
249680,
249686,
249724,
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
["Escudo de Luz Potencializado"] = {
249715,
},
["Vinculação da Dor"] = {
249755,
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
["Visão do Titã"] = {
249863,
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
249870,
249889,
},
["Garras Calcinantes"] = {
249875,
249876,
404939,
404942,
},
["Onda Virulenta"] = {
249877,
249878,
249879,
249880,
249881,
249882,
},
["Foco de Micronax"] = {
249888,
},
["Retribuição Sagrada"] = {
249896,
249897,
249901,
249902,
249903,
250366,
250702,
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
["Contorce Alma"] = {
249943,
},
["Dissolução de Saída"] = {
249944,
262165,
},
["Start the Shadowguard Assault Conversation"] = {
249945,
},
["Emanação Sombria"] = {
249946,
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
432472,
432502,
432616,
432757,
441590,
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
249990,
1314933,
},
["Foguete Propelido a Foguete"] = {
249991,
},
["Tornado de Água"] = {
249992,
257864,
387732,
389745,
},
["Ejeção Sombria"] = {
249994,
1242993,
},
["Velocidade Absurda"] = {
249998,
},
["Leeching Power Step 02 Convo"] = {
249999,
},
["Mutassombra"] = {
250000,
},
["Alleria Describes L'ura Conversation"] = {
250011,
},
["Ecos de Shadra"] = {
250013,
250020,
250022,
250028,
250050,
256036,
256116,
257066,
257074,
257291,
258611,
258612,
263069,
263092,
263093,
263094,
263096,
263100,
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
["Encantamento de Contra-Feitiço"] = {
250023,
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
["Arsenal: Armas Forjadas a Luz"] = {
250032,
},
["VT"] = {
250035,
},
["Restos Sombrios"] = {
250036,
263098,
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
423992,
469375,
469377,
469378,
469384,
469592,
470047,
470049,
470158,
},
["Fura-bloqueio"] = {
250091,
},
["Livro dos Mortos"] = {
250092,
},
["Maquinações de Aman'Thul"] = {
250095,
250097,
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
250127,
259947,
},
["Dissipar Toque de Krag'wa"] = {
250134,
},
["Vulnerable"] = {
250137,
},
["Passos Imundos"] = {
250139,
250140,
314361,
314363,
314364,
},
["Granada de Azerita"] = {
250141,
250142,
258672,
258673,
274680,
274686,
282553,
282894,
383675,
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
250176,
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
250183,
250186,
253000,
},
["Max Energy"] = {
250189,
},
["Totem de Reanimação"] = {
250190,
252720,
252726,
252728,
253626,
},
["Vodu do Mal"] = {
250192,
255960,
255967,
255968,
255970,
255971,
255972,
272618,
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
250228,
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
250248,
250249,
252459,
272109,
272110,
272115,
274113,
279887,
279896,
280935,
},
["Bagata Júnior: Saurídeo"] = {
250238,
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
["Eletrificação Potencializada"] = {
250256,
250257,
},
["Salto Tóxico"] = {
250258,
250259,
250708,
395961,
395963,
395964,
},
["Transformação de Dragão para Humanoide"] = {
250260,
},
["Larga Isso!"] = {
250261,
267134,
},
["Sangue Jorrante"] = {
250262,
250263,
},
["Pergaminhos Roubados"] = {
250265,
},
["Generic Energize 50 Energy"] = {
250274,
},
["Ovo de Tartaruga"] = {
250276,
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
["Dardo com Ponta Envenenada"] = {
250280,
267934,
},
["Pergaminho de Ilusão: Pivete"] = {
250284,
250337,
},
["Terror Causado Por Veneno"] = {
250285,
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
260614,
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
["Borrifo de Setas d'Água"] = {
250359,
},
["Onda Curativa em Massa"] = {
250360,
},
["Habitante da Caverna"] = {
250364,
},
["Fedor Tóxico"] = {
250368,
259572,
301826,
301850,
},
["Náusea Incessante"] = {
250372,
259574,
},
["Coração de Luz"] = {
250383,
},
["Carapaça Refrativa"] = {
250386,
252207,
252208,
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
["7.3 Follower Equipment - Argus - Felbroken - More Than 16"] = {
250401,
},
["7.3 Follower Equipment - Argus - Felbroken - All Missions"] = {
250402,
},
["7.3 Follower Equipment - Argus - Felbroken - Hazards"] = {
250403,
},
["Evacuando"] = {
250404,
319079,
319295,
319760,
1239742,
},
["7.3 Follower Equipment - Argus - Voidscarred - Less Than 16"] = {
250405,
},
["7.3 Follower Equipment - Argus - Voidscarred - Mission Duration"] = {
250406,
},
["7.3 Follower Equipment - Argus - Voidscarred - Spells"] = {
250407,
},
["7.3 Follower Equipment - Argus - Lightforged - Less Than 16"] = {
250408,
},
["7.3 Follower Equipment - Argus - Lightforged - More Than 16"] = {
250409,
},
["7.3 Follower Equipment - Argus - Lightforged - All Missions"] = {
250410,
},
["7.3 Follower Equipment - Argus - Lightforged - Mission Duration"] = {
250413,
},
["7.3 Follower Equipment - Argus - Lightforged - Minions"] = {
250414,
},
["7.3 Follower Equipment - Argus - Legendary - Success/Duration"] = {
250415,
},
["7.3 Follower Equipment - Argus - Legendary - Less Than 16/Minion"] = {
250416,
},
["7.3 Follower Equipment - Argus - Legendary - Less Than 16/Spell"] = {
250417,
},
["7.3 Follower Equipment - Argus - Legendary - More Than 16/Minion"] = {
250418,
},
["7.3 Follower Equipment - Argus - Legendary - More Than 16/Hazard"] = {
250419,
},
["7.3 Follower Equipment - Argus - Legendary - All Missions/Spell"] = {
250420,
},
["7.3 Follower Equipment - Argus - Legendary - All Missions/Hazard"] = {
250421,
},
["Blizzard"] = {
250423,
250424,
},
["Carne Crua"] = {
250426,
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
["Salto do Cruzado"] = {
250434,
251484,
251485,
251691,
},
["Mecatraje Forjado a Luz Ativado"] = {
250437,
},
["Consumir Alimento"] = {
250438,
250439,
250493,
},
["Frozen Orb"] = {
250440,
250441,
},
["Rompe-terra"] = {
250453,
375685,
397639,
397641,
397643,
408995,
408996,
418119,
433216,
435018,
435020,
435021,
435022,
435023,
435024,
435025,
},
["Ladrilho de Nuvem"] = {
250459,
250460,
330751,
464063,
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
250478,
250479,
},
["Armadilhas Mogus"] = {
250480,
},
["Aumento de Cura e Dano da Ilha"] = {
250483,
},
["Pegar Transmissor e Ativar Julgamento da Luz"] = {
250492,
251548,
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
["Invocação Negra"] = {
250510,
250511,
412348,
412349,
412356,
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
["Visual de Fluxo Caótico"] = {
250522,
},
["Raio Amarelo"] = {
250525,
},
["Raio Laranja"] = {
250526,
},
["Essência de Espírito"] = {
250529,
250530,
1233447,
1233478,
1284646,
1293072,
1293091,
},
["Evocar Forjado a Luz"] = {
250531,
},
["Escudo de Lich"] = {
250532,
419539,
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
["Setas Telúricas"] = {
250593,
},
["Cosmetic - Emote Eat (Blood)"] = {
250594,
},
["Incenso de Batalha"] = {
250595,
250596,
250597,
250599,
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
346878,
346879,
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
250647,
251088,
},
["Toque do Cosmos"] = {
250648,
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
250669,
275243,
1226091,
1226093,
1226095,
1226112,
1226115,
1226117,
1236578,
1239727,
1239728,
1239729,
1297432,
1297433,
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
["Poder Coalescido"] = {
250692,
250740,
250753,
250756,
250759,
250761,
},
["Acúmulo Arcano"] = {
250693,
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
250716,
250717,
255731,
255732,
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
["Gravando Geografia"] = {
250734,
},
["Crorg Ensanguentado"] = {
250735,
},
["Passar Pomada de Lírio-fúnebre"] = {
250736,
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
["Shadow Pounce Achievement Effect"] = {
250747,
},
["Olhar Cósmico"] = {
250752,
250755,
250757,
250758,
250763,
250824,
250900,
250912,
},
["Lodo Liberado"] = {
250764,
},
["Caos Sorvedouro"] = {
250765,
250896,
251498,
1262506,
1262507,
},
["Poça de Caos Puro"] = {
250766,
},
["Sorvedouro do Caos"] = {
250767,
451311,
451963,
451964,
},
["Sussurros de L'ura"] = {
250768,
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
250773,
},
["Carregando Canhão"] = {
250774,
252504,
252505,
},
["Sangramento Renegado de Patrício Chagas"] = {
250778,
},
["Usar Transmissor Matricial"] = {
250779,
},
["Consertando Chagas"] = {
250780,
254820,
},
["Palavra de L'ura"] = {
250781,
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
250800,
250805,
250807,
250808,
250818,
252790,
},
["Chefe do Conciliábulo Derrotado"] = {
250806,
},
["Visual de Orbe do Caos"] = {
250809,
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
250820,
280385,
},
["Chama Purificadora"] = {
250823,
250825,
251509,
251510,
251699,
251700,
254651,
254652,
267795,
267802,
267803,
267887,
268173,
268176,
268277,
268392,
268393,
268789,
269921,
269922,
270292,
274192,
286466,
286467,
387317,
393434,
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
250834,
250846,
250848,
277597,
277652,
277654,
277655,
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
251020,
254999,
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
["Colisão Fogovil"] = {
250869,
290545,
},
["Poção de Cura Costeira"] = {
250870,
252382,
252383,
252384,
},
["Poção de Mana Costeira"] = {
250871,
252385,
252386,
252387,
},
["Poção de Rejuvenescimento Costeira"] = {
250872,
252388,
252389,
252390,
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
250878,
252394,
252395,
252396,
},
["Fortificação de Eterluz"] = {
250879,
},
["Bombardeio de Choquevil"] = {
250880,
250885,
250887,
250888,
290546,
290547,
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
250908,
250966,
251035,
},
["Paixonite"] = {
250911,
},
["Bombardeio de Devastador"] = {
250915,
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
["Bursting Dreadflame"] = {
250918,
250919,
},
["Imunidade a Lodo Vil"] = {
250924,
},
["Colisão da Cisão"] = {
250925,
251276,
385762,
386259,
386462,
386665,
386666,
387635,
},
["Chão Fendido"] = {
250926,
},
["Ambiente"] = {
250928,
250930,
},
["Vileza Rodopiante"] = {
250929,
},
["Mácula do Deus do Sangue"] = {
250932,
},
["Grande Imolação"] = {
250933,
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
250950,
269813,
269836,
269838,
269842,
269843,
},
["Lâminas Ceifadoras"] = {
250951,
250953,
},
["Essência Duradoura"] = {
250954,
},
["Poção do Ocultamento"] = {
250956,
250960,
252400,
252401,
252402,
},
["Esmagamento Medonho"] = {
250961,
250962,
},
["Ímpeto Subjugante"] = {
250963,
250964,
254431,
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
["Mordida Virulenta"] = {
251026,
},
["Frasco de Filinto"] = {
251027,
},
["Sombras em Erupção"] = {
251033,
257238,
257240,
257484,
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
251048,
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
["Polimorfia: Talbuque"] = {
251073,
},
["Fúria da Professora Emérita"] = {
251075,
251103,
251111,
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
["Rachadura em Erupção"] = {
251100,
},
["Marcas de Gato do Caminho Roxo"] = {
251101,
},
["Manto dos Antoranos"] = {
251104,
},
["Torso dos Antoranos"] = {
251105,
},
["Beat Da Drums - Ritual"] = {
251106,
},
["Omoplatas dos Antoranos"] = {
251107,
},
["Elmo dos Antoranos"] = {
251108,
},
["Perneiras dos Antoranos"] = {
251109,
},
["Luvas dos Antoranos"] = {
251110,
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
["Dilaceração Arcanética"] = {
251125,
},
["Esfera Glacial"] = {
251128,
251130,
},
["Escudo Íntegro"] = {
251133,
251134,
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
251143,
252397,
252398,
252399,
},
["Vuush!"] = {
251148,
251149,
275326,
275327,
275328,
275329,
275330,
},
["Lâmina do Alto-exarca"] = {
251150,
268742,
268753,
343088,
},
["Consecration"] = {
251151,
251152,
},
["Talo de Esporo"] = {
251153,
},
["Onda Vil"] = {
251155,
251156,
},
["Colisão Punitiva"] = {
251159,
},
["Cruz Vil"] = {
251160,
422396,
432774,
},
["Leque Vil"] = {
251161,
},
["Misturas Instáveis"] = {
251163,
251164,
},
["Passar Por Cima"] = {
251167,
267009,
338480,
},
["Vileza Crepitante"] = {
251170,
251172,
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
["Tubarão Fantasma"] = {
251191,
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
251211,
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
251231,
252334,
252335,
252336,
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
["Banquete dos Peixes"] = {
251254,
251258,
},
["Assustar Pterrordax"] = {
251262,
251263,
},
["Chamado de Alimentação da Alpaca"] = {
251267,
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
251281,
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
["Arco do Abutre de Confiança de Sezahjin"] = {
251288,
},
["Pegar Cobre"] = {
251289,
251297,
},
["Evocar Corbyn"] = {
251291,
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
["Esmeralda Telúmina"] = {
251315,
},
["Poção do Sangue Irruptivo"] = {
251316,
252341,
252342,
252343,
265514,
},
["Feixe Imperioso"] = {
251317,
251318,
251319,
},
["Forma da Grande Águia"] = {
251320,
},
["Vazamento Cáustico"] = {
251324,
251325,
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
251339,
},
["Uivo de Outro Mundo"] = {
251341,
300858,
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
["Revés Torpe"] = {
251358,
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
253085,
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
["Esporos Negros"] = {
251378,
251379,
251380,
252072,
252073,
252134,
},
["Golpe Quádruplo"] = {
251386,
251399,
},
["Feixe do Infortúnio"] = {
251388,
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
["Agony"] = {
251404,
},
["Carregar Pacote"] = {
251405,
},
["Corruption"] = {
251406,
},
["Kill Credit: Peon"] = {
251415,
},
["Evocar Peão"] = {
251420,
},
["Shadow Bite"] = {
251423,
},
["Legion Ship Invasion Spawn"] = {
251446,
},
["Gorja Corruptora"] = {
251447,
254760,
},
["Indumentária: Armadura do Triunvirato Lustrada"] = {
251449,
},
["Indumentária: Paramentos do Triunvirato Trançados de Luz"] = {
251451,
},
["Escória do Fosso"] = {
251452,
251455,
251456,
251457,
},
["Indumentária: Malha de Anéis do Triunvirato Excelente"] = {
251453,
},
["Indumentária: Loriga do Triunvirato Venerada"] = {
251454,
},
["Abraço Abissal"] = {
251458,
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
["Infusão Infernal"] = {
251466,
},
["Druid Transform Visual"] = {
251471,
},
["Complete Scenario / Teleport To Deliverance Point"] = {
251472,
},
["Cutilada Ardente"] = {
251473,
1264093,
},
["Restriction Aura [DNT]"] = {
251474,
282270,
},
["Vindicaar Destroys Door"] = {
251475,
},
["Imbuir em Luz"] = {
251479,
},
["Anteparo Protetor"] = {
251501,
},
["Unstable Affliction"] = {
251502,
},
["Absorvendo Força Vital"] = {
251503,
268180,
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
251522,
},
["Spell Lock"] = {
251523,
251922,
},
["Healthstone"] = {
251527,
},
["Drain Soul"] = {
251528,
},
["Explosão Reversa Arcanética"] = {
251529,
},
["Send Event - Vindicaar Destroys Door"] = {
251530,
},
["Punho Divino"] = {
251532,
269919,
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
["Gancho de Escalada de Sur'jan"] = {
251559,
},
["Current Complete Conversation"] = {
251560,
},
["Summon Ice"] = {
251562,
},
["Frio Debilitante"] = {
251563,
251564,
397644,
397700,
397729,
397730,
397761,
},
["Equipe Roxa"] = {
251567,
251578,
},
["Aura de Dissipação"] = {
251568,
},
["Bomba Anímica"] = {
251570,
260227,
},
["Detonação de Bomba Anímica"] = {
251571,
},
["Detonação de Estouro Anímico"] = {
251572,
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
["Queimar Totem"] = {
251584,
},
["Estouro de Sombra"] = {
251585,
260483,
},
["Imbuir em Sombra"] = {
251587,
},
["Barragem Divina"] = {
251590,
251591,
251593,
},
["Seta Sobrenatural"] = {
251601,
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
337960,
1267028,
1267032,
1267044,
1277365,
},
["Urok's Area Trigger"] = {
251629,
},
["Rito da Vinculação"] = {
251630,
},
["Módulo Divino"] = {
251631,
},
["Poder Calcinante"] = {
251636,
251914,
254457,
},
["Cutucar Urok"] = {
251639,
},
["Poção de Cura Astral"] = {
251645,
251646,
251651,
251658,
},
["Deixar Homem de Vime"] = {
251647,
251648,
},
["Totem de Loti"] = {
251650,
251652,
251685,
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
["Runa Corruptora"] = {
251656,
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
251977,
},
["Fúria do Grande Exército"] = {
251673,
251926,
},
["Ira da Anciã"] = {
251683,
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
251690,
},
["Barril de Pólvora de Azerita"] = {
251693,
251694,
251695,
280820,
280821,
280833,
},
["Seta da Ira"] = {
251703,
},
["Alvoroço Vil"] = {
251706,
},
["Training Course - Ping Finale Handler - Bait Event"] = {
251710,
},
["Expulsão de Piche"] = {
251714,
251715,
251716,
},
["Ajudante de Pa'kul"] = {
251717,
},
["Golpe Imundo"] = {
251718,
},
["Reiniciar Feitiço"] = {
251720,
},
["Escolha: Elfo Caótico"] = {
251724,
},
["Escolha: Draenei Forjado a Luz"] = {
251725,
},
["Dádiva Ancestral"] = {
251728,
290254,
290641,
},
["Bênção Ancestral"] = {
251729,
},
["Orbes Vis"] = {
251731,
251732,
251733,
251734,
},
["Onda de Destruição"] = {
251736,
},
["Ventos do Tormento"] = {
251739,
251740,
},
["Escuridão Opressora"] = {
251743,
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
1226947,
1248709,
1270255,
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
251773,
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
252921,
253022,
},
["Disfarce de Troll Sangrento"] = {
251811,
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
["Canhão de Luz"] = {
251827,
251828,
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
251836,
252348,
252349,
252350,
},
["Frasco das Profundezas Infinitas"] = {
251837,
252351,
252352,
252353,
},
["Frasco do Horizonte Vasto"] = {
251838,
252354,
252355,
252356,
},
["Frasco da Correnteza"] = {
251839,
252357,
252358,
252359,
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
251890,
251891,
252575,
},
["Quitina Vil"] = {
251892,
251893,
},
["Passos Ardentes"] = {
251896,
251900,
251918,
474231,
474234,
474235,
},
["Totem do Clarividente"] = {
251899,
},
["Lava Derretida"] = {
251901,
252735,
},
["Jogar Boleadeira"] = {
251902,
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
1227338,
1227707,
},
["Runa Calcinante"] = {
251915,
},
["Runas Calcinantes"] = {
251919,
},
["Morteiros Ígneos"] = {
251924,
251931,
251933,
},
["Portais Instáveis"] = {
251925,
},
["Ventos de Kareth"] = {
251927,
251928,
251938,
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
["Armadura Congelada"] = {
251941,
},
["Baluarte de Chamas"] = {
251946,
255587,
},
["Forjado com Martelo"] = {
251949,
251952,
},
["Mordida Torpe"] = {
251953,
1282244,
},
["Voz de Pa'kul"] = {
251954,
251956,
251978,
},
["Olho dos Canazes"] = {
251963,
255768,
255769,
},
["Damage to Self (90%)"] = {
251965,
},
["Peste Medonha"] = {
251966,
252063,
1240996,
1242564,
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
["Carregando Bala de Canhão de Azerita"] = {
251982,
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
["Explosão de Fragmento Vil"] = {
251995,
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
["Rachadura Estrondosa"] = {
252008,
252009,
},
["Emanações Vis"] = {
252010,
252011,
},
["Felflame Aura"] = {
252013,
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
["Feixe Vil Duplo"] = {
252023,
},
["Trocar Canazes"] = {
252025,
252074,
252075,
255770,
255771,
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
252050,
252052,
},
["Estouro Debilitante"] = {
252057,
},
["Fragmento de Alma Arruinada"] = {
252060,
},
["Essência Quebrada"] = {
252061,
252062,
},
["Fogo Purificador"] = {
252066,
1312161,
1312290,
},
["7.3 Rifts - Blood - Blood Vial Stalker"] = {
252068,
},
["Cosmetic - Interactable"] = {
252082,
},
["Vinhas Sagradas"] = {
252083,
252084,
252085,
252086,
252093,
},
["Criar Quinteto"] = {
252089,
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
["Estilhaça-caos"] = {
252106,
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
252119,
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
["Sobrecarga de Choque Terreno"] = {
252143,
381725,
},
["Evocar Familiar Manatado"] = {
252145,
},
["Sobrecarregar Familiar"] = {
252146,
252147,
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
["Esporos Consumidos"] = {
252173,
},
["Vinha Energizada"] = {
252176,
252183,
},
["Talo de Esporo Corrompido"] = {
252177,
},
["Proteção Arcanética"] = {
252178,
},
["Golpe Sobrenatural"] = {
252181,
},
["Grade de Defesa Cristalina"] = {
252184,
252186,
252187,
252188,
},
["Clarão Arcanético"] = {
252189,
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
["Proteção Maior do Mago"] = {
252198,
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
["Barragem Mística"] = {
252204,
252205,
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
252230,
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
368021,
},
["Escolher Matriz"] = {
252243,
},
["Brasonado"] = {
252244,
},
["Matriz Ofensiva"] = {
252245,
252247,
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
["Espeto Estremecedor"] = {
252261,
375033,
378040,
381610,
},
["Estremecendo Chão"] = {
252262,
257624,
257625,
},
["Orbe de Neve"] = {
252267,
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
252277,
381543,
},
["Celeridade do Vizir"] = {
252278,
},
["Grande Nova"] = {
252279,
},
["Alma Volátil"] = {
252280,
},
["Familiares Libertados"] = {
252281,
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
["Subir no Canhão Grimpagris"] = {
252288,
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
["Criar Disfarce de Troll Sangrento"] = {
252296,
},
["Ashvane Co. Supplies Destroyed"] = {
252298,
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
252313,
334923,
},
["Brecha de Energia"] = {
252315,
252316,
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
["Estocada Vil"] = {
252330,
},
["Poção do Reabastecimento"] = {
252337,
252339,
252340,
252753,
},
["Poção da Morte Crescente"] = {
252344,
252345,
252346,
269853,
271292,
},
["Uivo do Caos"] = {
252347,
252775,
1217171,
1244917,
1245058,
1245059,
1245070,
1245301,
1245302,
1285374,
1285375,
},
["Tintura do Combate Renovado Infinita"] = {
252361,
252362,
252363,
},
["Inoculação"] = {
252364,
433290,
},
["Pedra do Alquimista da Sirena"] = {
252368,
252369,
252370,
},
["Tintura de Poder Fracionado Infinita"] = {
252376,
252377,
252378,
},
["Pedra do Alquimista Jorrante"] = {
252379,
252380,
252381,
},
["Destilado de Engano do Demitri"] = {
252391,
252392,
252393,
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
["Golpe da Palma Negra"] = {
252414,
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
252451,
252453,
406431,
406806,
423663,
},
["Golpe do Zelote"] = {
252454,
473816,
473817,
473821,
473825,
1214911,
},
["Punho Vil"] = {
252460,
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
["Impacto do Resplendor"] = {
252468,
252469,
},
["Convocar Casamata"] = {
252471,
},
["Força Negra"] = {
252473,
299051,
299055,
299056,
299061,
330890,
},
["Moagem Umbrática"] = {
252474,
},
["Seta Medonha"] = {
252476,
266460,
288966,
288970,
289972,
289973,
461843,
461844,
1307184,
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
["Paradoxo Temporal"] = {
252487,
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
["Trabalhando com Ferraria"] = {
252506,
252507,
},
["Paráxis"] = {
252508,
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
252519,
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
["Feitiço Cosmético de Vida"] = {
252523,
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
["Interceptação Sombria"] = {
252534,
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
252556,
1259772,
1259777,
1259779,
1264309,
},
["Patada com Garras"] = {
252540,
},
["Enchendo Cantil"] = {
252541,
276940,
},
["Soprador de Folhas"] = {
252542,
},
["Luz de Absolarn"] = {
252543,
252545,
252546,
252547,
},
["Tethered Goods Visual (Crate)"] = {
252548,
},
["Chamas de Ruvaraad"] = {
252549,
252550,
252551,
252552,
256415,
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
["Vínculo de Thun'ka"] = {
252567,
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
["Rajada Destrutiva"] = {
252577,
391115,
},
["Ondulações"] = {
252580,
},
["Evocar Elemental Explosivo"] = {
252581,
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
["Sinalizador Cósmico"] = {
252616,
},
["Potencialização de Sangue"] = {
252618,
253682,
261517,
271577,
271578,
},
["Energia Inquieta"] = {
252625,
1214947,
1215040,
},
["Derrubar Totem"] = {
252627,
},
["Teleporte: Sede do Triunvirato"] = {
252631,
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
390156,
1223742,
},
["Evocar Raio de Deus"] = {
252655,
},
["Potencializar Adorador"] = {
252658,
},
["Lapso Sobrenatural"] = {
252659,
},
["Lâminas Empeçonhadas"] = {
252661,
252666,
},
["Fúria de Argus"] = {
252663,
},
["Credit - Offering Given"] = {
252667,
},
["Fúria do Eredar"] = {
252668,
252669,
},
["Offering - Entrails"] = {
252671,
},
["Iris Ardente"] = {
252672,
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
["Piche Combustível"] = {
252690,
252691,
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
["Gás do Pântano Nóxio"] = {
252697,
281034,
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
["Raio Cósmico"] = {
252707,
252729,
},
["Borrifo do Caos"] = {
252708,
303563,
},
["Conduíte do Caos"] = {
252714,
252716,
299180,
299181,
299215,
299216,
299217,
299226,
299265,
299266,
},
["Queimar Monte Esquelético"] = {
252718,
},
["Sentir Sinais Vitais"] = {
252719,
},
["Estouro de Melancolia"] = {
252722,
326837,
},
["6FX Bonfire"] = {
252723,
},
["Carrinho de Mão Cheio de Mojo"] = {
252724,
},
["Égide da Luz"] = {
252725,
},
["Égide Fulgurante"] = {
252727,
374812,
374839,
374842,
374846,
375046,
377165,
377170,
377172,
377174,
377175,
377176,
377185,
377186,
392626,
392666,
},
["Gestos Sombrios"] = {
252732,
257945,
},
["Guarda de Honra Adormecida"] = {
252737,
},
["Talho Umbrático"] = {
252738,
298104,
298105,
418294,
418295,
418296,
427022,
427025,
427100,
427102,
1226945,
1315573,
},
["Escuridão Afiada"] = {
252748,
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
["Totem de Sumber"] = {
252754,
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
["Mordisco Sombrio"] = {
252772,
},
["Domador de Fogo"] = {
252778,
},
["Colapso Sombrio"] = {
252779,
306876,
361463,
},
["Bagata Instável"] = {
252781,
252845,
279118,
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
433080,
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
["Luz Desoladora"] = {
252799,
252801,
},
["Jo'chunga Concluído"] = {
252800,
},
["Seguir Jo'chunga"] = {
252802,
},
["Enfraquecer Vodu"] = {
252804,
252829,
},
["Embalo da Luz"] = {
252827,
252828,
},
["Recuperar Elemental"] = {
252831,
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
["Halo da Luz"] = {
252844,
252850,
252854,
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
454558,
454559,
454560,
454782,
463108,
},
["Marca do Cônsul"] = {
252858,
},
["Marca do Erudito"] = {
252863,
},
["Renovação das Águas"] = {
252868,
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
["Punho do Vindicante"] = {
252885,
},
["Escuridão Caótica"] = {
252888,
252896,
252897,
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
["Impacto Peçonhento"] = {
252923,
1288662,
},
["Chamando"] = {
252924,
337100,
435227,
},
["Chamas de Antorus"] = {
252926,
},
["Infusão Alquímica"] = {
252927,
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
["Agonia Tormentosa"] = {
252938,
256807,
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
["Andarilho das Ruínas Ametista"] = {
253004,
},
["Andarilho das Ruínas Berílio"] = {
253005,
},
["Andarilho das Ruínas Burel"] = {
253006,
},
["Andarilho das Ruínas Cerúleo"] = {
253007,
},
["Andarilho das Ruínas Umbero"] = {
253008,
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
253015,
253023,
315168,
315309,
},
["Inevitabilidade Iminente"] = {
253026,
},
["Talho Sanguinário"] = {
253028,
},
["Profanar Santuário"] = {
253029,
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
["Corredor Caótico Enlouquecido"] = {
253058,
},
["Battle Suit Firing at Fel Reaver Cosmetic"] = {
253060,
253062,
253066,
},
["Impacto das Estrelas"] = {
253061,
},
["AI Cast - Communing"] = {
253063,
253766,
},
["Arco do Abutre"] = {
253064,
},
["Profecia da Calamidade"] = {
253068,
},
["Protegido na Luz"] = {
253070,
253073,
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
["Canisvil das Trevas Antorano"] = {
253087,
},
["Canisvil das Chamas Antorano"] = {
253088,
},
["Colisão Demoníaca"] = {
253089,
},
["Golpe com Glaive"] = {
253094,
253095,
},
["Reacendido"] = {
253101,
},
["Retorno a Dazar'alor"] = {
253104,
},
["Arraia de Mana Vibrante"] = {
253106,
},
["Arraia de Mana Bruxuleante"] = {
253107,
},
["Arraia de Mana Brilhovil"] = {
253108,
},
["Arraia de Mana Esplendorosa"] = {
253109,
},
["Placas de Casco Reforçadas com Monelita"] = {
253110,
267557,
267558,
286015,
286016,
},
["Estribos Reforçados com Monelita"] = {
253112,
267559,
267560,
286017,
286018,
},
["Escudo Reforçado com Monelita"] = {
253113,
},
["Escudo de Tempestaço"] = {
253116,
253117,
253118,
},
["Cinturão Reforçado"] = {
253119,
332618,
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
253144,
253149,
256786,
},
["Martelo de Ferreiro Khaz'goriano"] = {
253145,
},
["Regulador Atitudinal de Precisão"] = {
253150,
253151,
253152,
},
["Adaga de Tempestaço"] = {
253156,
253157,
253158,
},
["Lança de Tempestaço"] = {
253159,
253160,
253161,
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
["Guarda-pernas de Tempestaço Imbuídos"] = {
253187,
},
["Guarda-pernas de Tempestaço Brasonados"] = {
253188,
},
["Pacto Shivana"] = {
253189,
253203,
},
["Cinturão de Tempestaço"] = {
253190,
},
["Cinturão de Tempestaço Imbuído"] = {
253191,
},
["Cinturão de Tempestaço Brasonado"] = {
253192,
},
["Fechar Portais"] = {
253198,
253199,
},
["Telebomba Gnômica"] = {
253200,
},
["Martelo Khaz'goriano - Consertar"] = {
253201,
},
["Irritar Garraérea"] = {
253204,
},
["Khaz'gorian Hammer - Aura (DNT)"] = {
253205,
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
444089,
445495,
},
["Aterrissagem do Traje de Batalha"] = {
253214,
253832,
},
["Flamestouro"] = {
253217,
},
["Potencializar Efígie"] = {
253223,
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
["Protótipo de Dizimador Pessoal"] = {
253242,
253243,
255629,
},
["Estripando"] = {
253245,
},
["Evocar Joma"] = {
253247,
},
["Bombardeio da Legião"] = {
253248,
255712,
255713,
255724,
256119,
256120,
256135,
256325,
256327,
257364,
257376,
},
["Recolhendo"] = {
253249,
253270,
259055,
272612,
},
["Aplicar Núcleo Matricial - Feitiço de Cobertura"] = {
253250,
},
["Remove Matrix Core Cover Spell"] = {
253252,
},
["Impacto Ártico"] = {
253257,
420171,
},
["Vitalidade Reverberante"] = {
253258,
},
["Ciclo da Legião"] = {
253259,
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
["Ciclo de Retorno"] = {
253268,
253269,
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
["Pedra-chave de Tarratus"] = {
253282,
255924,
256046,
256092,
},
["Dar Peixes"] = {
253283,
},
["Agonia Recorrente"] = {
253284,
255980,
255981,
},
["Cronômetro do Grande Pai"] = {
253285,
253287,
253288,
255932,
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
["Corrupção de Shatug"] = {
253304,
253307,
},
["Chamas de F'harg"] = {
253305,
253308,
},
["Minas de Fogo"] = {
253310,
253320,
253321,
253322,
256025,
},
["Harpoon Jab Visual"] = {
253319,
},
["Eco de Gorshalak"] = {
253326,
253327,
255672,
256647,
},
["Legado de Gorshalak"] = {
253329,
255673,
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
["Espirais da Devastação"] = {
253367,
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
["Construir Barragem de Rubrapedra"] = {
253373,
},
["Teleporte: Canisvis de Sargeras"] = {
253374,
},
["Equipamentos dos Forjados a Luz"] = {
253375,
},
["Missões dos Forjado a Luz"] = {
253376,
},
["Teleporte: Conselho de Guerra"] = {
253377,
},
["Teleporte: Guarda-portal Hasabel"] = {
253378,
},
["Teleporte: Eonar"] = {
253379,
},
["Teleporte: Imonar, o Caçador de Almas"] = {
253380,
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
["Cascata de Morte"] = {
253401,
253402,
253403,
253404,
},
["Drenar Essência Titânica"] = {
253405,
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
["Teleporte: Kin'garoth"] = {
253421,
},
["Teleporte: Conciliábulo de Shivarra"] = {
253422,
},
["Teleporte: Varimatras"] = {
253423,
},
["Teleporte: Aggramar"] = {
253424,
},
["Teleporte: Argus, o Descriador"] = {
253425,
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
["Pulso Fulminante"] = {
253429,
253520,
253538,
},
["Corrupção em Massa"] = {
253431,
},
["Sonhador"] = {
253432,
},
["Preces Atendidas"] = {
253437,
391387,
394289,
},
["Cosmetic Life Beam"] = {
253438,
},
["Criar Gerador de Portais do Andarilho do Éter"] = {
253439,
},
["Sombras Expeditas"] = {
253440,
},
["Esperança Perpétua"] = {
253443,
},
["Bruma Tranquila"] = {
253448,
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
["Ímpeto do Assassino"] = {
253502,
},
["_JKL - Mirror Player Visual Test"] = {
253503,
},
["Potencialização do Bando de Guerra"] = {
253507,
},
["Palavra da Recomposição"] = {
253512,
253517,
278645,
},
["Mordida Sêxtupla"] = {
253516,
},
["Heroic Leap"] = {
253519,
253521,
},
["Chamar Vida"] = {
253522,
},
["Teleporte: Antorus, o Trono Ardente"] = {
253524,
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
253543,
253559,
253560,
253561,
},
["Horse Show Master Aura"] = {
253540,
},
["Dragonas de Bwonsamdi"] = {
253544,
253548,
},
["Ruína Potencializada"] = {
253545,
253554,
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
253563,
253568,
253571,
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
["Partícula de Poder Titânico"] = {
253569,
253580,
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
["Seta de Chi"] = {
253581,
},
["Copy Cosmetic Life Beam"] = {
253585,
},
["Oferenda de Jorak"] = {
253587,
},
["Estouro Fulminante"] = {
253588,
303885,
303886,
},
["Geração de Holograma"] = {
253589,
},
["Morte Congelante"] = {
253590,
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
["Asamágis Violeta"] = {
253639,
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
["Dedos Assombrosos"] = {
253656,
},
["Sensação Assustadora"] = {
253657,
},
["Lightly Roasted Cleanup"] = {
253658,
},
["Iniciar Apresentação"] = {
253659,
},
["Triscadente Bilioso"] = {
253660,
},
["Babagorja Carmesim"] = {
253661,
},
["Arrotácido"] = {
253662,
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
396414,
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
253707,
253727,
},
["Amarras de Tortura"] = {
253708,
},
["Urtiga-do-lago"] = {
253711,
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
256537,
},
["Tarde Demais"] = {
253733,
},
["General Trigger 55"] = {
253734,
},
["Deslize Dimensional"] = {
253736,
253737,
253739,
254063,
},
["Descuido"] = {
253738,
253877,
253879,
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
["Sensação de Pavor"] = {
253752,
253753,
253757,
253759,
258018,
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
["Disfarce de Língua de Serpe Colecionador"] = {
253784,
},
["Vomitozinho"] = {
253788,
},
["Causando Caos"] = {
253789,
},
["Experimento Descartado"] = {
253790,
},
["Fingir de Morto Permanente (Terreno, Não Rastreável, Imune)"] = {
253798,
},
["Gorjárdua"] = {
253799,
},
["Caçador do Caos"] = {
253802,
1215372,
},
["Fluxo do Sangue"] = {
253803,
},
["Austéria Crepuscular"] = {
253805,
},
["Abraço do Caos"] = {
253807,
253808,
282738,
283012,
283053,
283156,
283665,
284733,
284734,
286769,
286770,
295174,
312933,
435041,
445902,
449625,
1253234,
1253238,
},
["Córrego Aprisionado"] = {
253809,
},
["Lacaio Sem-rosto"] = {
253813,
},
["Príncipe Zéfiro"] = {
253816,
},
["Borrasco"] = {
253818,
},
["Deslocamento Umbrático"] = {
253819,
253825,
253826,
1290152,
},
["Eletrochoque Calcinante"] = {
253827,
269889,
269891,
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
["7.3 Follower Equipment - Argus - Felbroken - Less Than 16"] = {
253837,
},
["7.3 Follower Equipment - Argus - Felbroken - Minions"] = {
253838,
},
["7.3 Follower Equipment - Argus - Felbroken - Mission Duration"] = {
253839,
},
["7.3 Follower Equipment - Argus - Felbroken - Spell"] = {
253840,
},
["7.3 Follower Equipment - Argus - Lightforged - Hazards"] = {
253841,
},
["7.3 Follower Equipment - Argus - Lightforged - Spells"] = {
253842,
},
["7.3 Follower Equipment - Argus - Voidscarred - All Missions"] = {
253843,
},
["7.3 Follower Equipment - Argus - Voidscarred - Hazards"] = {
253844,
},
["7.3 Follower Equipment - Argus - Voidscarred - Minions"] = {
253845,
},
["7.3 Follower Equipment - Argus - Voidscarred - More Than 16"] = {
253846,
},
["Fim do Crepúsculo"] = {
253849,
253850,
},
["Trompa de Guerra da Montanha"] = {
253855,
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
["Consertar Gerador de Portal"] = {
253871,
},
["Toque de G'huun"] = {
253876,
262972,
},
["Escolher Rompe-água"] = {
253878,
},
["Sopro Definhante"] = {
253880,
},
["Espírito de Khaz'goroth"] = {
253881,
},
["Dissolve In/Out Test"] = {
253883,
},
["Dádiva dos Céus"] = {
253884,
257313,
258646,
},
["Barragem Debilitante"] = {
253888,
253890,
253891,
},
["Dádiva do Mar"] = {
253889,
257306,
258647,
1222913,
1227082,
},
["Rompe-água Morre"] = {
253892,
},
["Máscara de Ranishu Roubada"] = {
253893,
},
["Insígnia da Casta Argussiana"] = {
253894,
253895,
1249746,
},
["Insígnia do Exército da Luz"] = {
253896,
253897,
1249734,
},
["Colmilhuda Morre"] = {
253899,
},
["Força do Mar"] = {
253901,
},
["Força dos Céus"] = {
253903,
},
["Rebellious Drudge Aura"] = {
253904,
},
["Trigger Drudge"] = {
253905,
254077,
},
["Salva Desvanescente"] = {
253907,
},
["Teleporte para a Nave de Vishax"] = {
253910,
},
["Teleporte de saída da Nave de Vishax"] = {
253911,
},
["Canígneo"] = {
253916,
},
["Recluso Teia de Cinzas"] = {
253918,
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
["Rebentador"] = {
253924,
},
["Fogarra Infernal"] = {
253925,
},
["Açoitamentes Sem-rosto"] = {
253926,
},
["Tentáculo Instável"] = {
253928,
},
["Amálgama da Destruição"] = {
253929,
},
["Clarão do Caos"] = {
253930,
310390,
310393,
310396,
310404,
310406,
1223666,
1223667,
1223671,
1223715,
},
["Retorno à Escuridão"] = {
253933,
253934,
},
["Sinal Krokul Argussiano"] = {
253938,
},
["Saliva Sombria"] = {
253939,
253940,
253942,
253948,
},
["Revelar"] = {
253947,
254382,
263655,
312732,
333677,
362962,
365803,
373128,
373786,
373980,
376656,
376663,
394292,
412237,
418492,
425627,
1255211,
},
["Espírito de Aman'Thul"] = {
253949,
},
["Espírito de Norgannon"] = {
253950,
},
["Espírito de Golganneth"] = {
253951,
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
["Salto Espectral"] = {
253966,
253967,
253968,
},
["Ritual de Vime"] = {
253970,
},
["Uivo de Terror"] = {
253971,
},
["Emissor de Portal Instável"] = {
253977,
253992,
},
["Catalyzed - Speed Test"] = {
253980,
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
253998,
254010,
},
["Alertar Jogadores de Erupção Etérea"] = {
253999,
},
["Punhalada Envenenada"] = {
254011,
},
["Teleporte de Ajudante dos Esgotos de Dalaran"] = {
254013,
},
["Cancelar Projétil"] = {
254019,
},
["Mortalha Escurecida"] = {
254020,
254021,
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
254032,
254034,
254035,
254036,
254038,
},
["Criar Osso de Diabrete"] = {
254033,
},
["Criar Efígie de Ossos"] = {
254037,
},
["Pergaminho da Investida Sagrada"] = {
254039,
254040,
},
["Guinchado Estilhaçante"] = {
254044,
411309,
},
["Crack Shot!"] = {
254048,
},
["Esculpir Barco de Brinquedo Vraikal"] = {
254050,
},
["Disrupção de Raio Sagrado"] = {
254051,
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
["Esmagador Vil Glorioso"] = {
254069,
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
403772,
403774,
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
["Frasco de Mojo Envenenado"] = {
254104,
},
["Criar Banquete Nojento"] = {
254105,
},
["Caixa de Entidades Maculadas pelo Caos"] = {
254107,
254110,
254112,
254113,
254114,
254115,
254116,
254117,
254118,
},
["Servir Banquete Nojento"] = {
254108,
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
["Nuvem da Confusão"] = {
254122,
254125,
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
["Extrair Intruso"] = {
254130,
254131,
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
["Mortalha dos Ecos Arcanos Potencializada"] = {
254161,
},
["Lifebinder Construct Visual"] = {
254167,
},
["Pisada Sísmica"] = {
254168,
333827,
403788,
1257514,
1257517,
1257518,
1257563,
1260174,
1260175,
},
["Evocar Lucília"] = {
254171,
},
["Agente do Onividente"] = {
254174,
},
["Açoite da Punição"] = {
254176,
254178,
},
["Pergaminho de Combustão"] = {
254180,
254184,
254726,
267321,
270019,
279534,
},
["Pele Calcinada"] = {
254181,
254183,
},
["Pergaminho do Expurgo"] = {
254185,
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
["Observador Cruzado"] = {
254196,
},
["Marsuul Órfão"] = {
254197,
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
["Bênção dos Íntegros"] = {
254210,
},
["Mastigada Ignóbil"] = {
254211,
},
["Salto Gosmento"] = {
254213,
254215,
254216,
},
["Fora de Vista"] = {
254214,
362956,
},
["Poça Gosmenta"] = {
254218,
},
["Contramedidas Defensivas"] = {
254219,
254221,
},
["Fel Dissolve Out"] = {
254220,
257307,
},
["Suspensão da Execução Retirada"] = {
254223,
},
["Cria da Luz"] = {
254224,
254226,
398342,
},
["Glifo da Cria da Luz"] = {
254225,
254227,
},
["Filho do Caos"] = {
254230,
254232,
254234,
398364,
1244618,
1244619,
},
["Glifo do Filho do Caos"] = {
254231,
254233,
},
["Glifo da Absolvição Sombria"] = {
254236,
254238,
},
["Absolvição Sombria"] = {
254237,
},
["Fogueira de Acampamento Cristalina"] = {
254240,
},
["Garra Ardente"] = {
254243,
254700,
},
["Determinado"] = {
254250,
288021,
},
["Evocar Torga"] = {
254254,
},
["Marsuul Garravil"] = {
254255,
},
["Esmagador Vil Abençoado"] = {
254258,
},
["Esmagador Vil Vingativo"] = {
254259,
},
["Andarilho das Ruínas Execrasco"] = {
254260,
},
["Frenesi Medonho"] = {
254263,
},
["Entropia Vil"] = {
254265,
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
["Vulto Debilitante"] = {
254286,
},
["Descenso Fogovil"] = {
254292,
},
["Corta-céu Dócil"] = {
254295,
},
["Corta-céu Vilafetado"] = {
254296,
},
["Manifestação Agarradora"] = {
254297,
},
["Larva de Bile Fossadora"] = {
254298,
},
["Board Vehicle - Trip 003"] = {
254300,
},
["Check if part 6 quests have been accepted"] = {
254305,
},
["Esmagadura Vil"] = {
254306,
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
["Machadinha Vil"] = {
254323,
},
["Check if part 7 quests have been accepted"] = {
254324,
},
["Barreira da Morte"] = {
254326,
},
["Defesas do Perímetro"] = {
254327,
254331,
254494,
},
["Totem Santificador Colocado"] = {
254330,
},
["Pureza da Luz"] = {
254332,
},
["Tower Fire Visual"] = {
254336,
},
["Manter Posições"] = {
254339,
298193,
298197,
298204,
298351,
298352,
299274,
299277,
},
["Saltar em Hir'eek"] = {
254343,
},
["Pedra da Alma do Demônio"] = {
254344,
},
["Expurgo Sagrado"] = {
254345,
254349,
},
["Tomo da Manipulação Nathrezim"] = {
254346,
},
["Play Scene: Vindicaar Shoots Wall"] = {
254355,
},
["Ju'ngo Area Trigger"] = {
254357,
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
["Gema de Controle de Radinax Quebrada"] = {
254365,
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
314987,
390777,
},
["Pilotando Radinax"] = {
254372,
},
["Pináculo da Malevolência"] = {
254376,
},
["Impacto de Laser"] = {
254377,
254378,
267896,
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
254394,
474104,
474107,
474123,
474519,
1214628,
1214631,
},
["Lírio-fúnebre"] = {
254395,
},
["Pergaminho do Eterno Retorno"] = {
254396,
268031,
},
["Microartilharia de Estouro Vil"] = {
254397,
},
["Tornar-se Torga"] = {
254401,
},
["Esfera Devoradora"] = {
254403,
},
["Eterno Retorno"] = {
254404,
},
["Cubo da Descoberta"] = {
254405,
254406,
},
["Major Corrupting Circle Credit"] = {
254407,
},
["Tornar-se Torga Bebê"] = {
254408,
},
["Amuleto de Treinamento Man'ari"] = {
254409,
},
["Wind Shear"] = {
254410,
},
["Purge"] = {
254411,
},
["Hex"] = {
254412,
},
["Healing Tide Totem"] = {
254413,
},
["Earthbind Totem"] = {
254415,
},
["Grounding Totem"] = {
254416,
},
["Earth Shield"] = {
254417,
254425,
},
["Healing Surge"] = {
254418,
},
["Riptide"] = {
254419,
},
["Purify Spirit"] = {
254420,
},
["Healing Wave"] = {
254421,
},
["Healing Stream Totem"] = {
254422,
255017,
},
["Chain Heal"] = {
254423,
},
["Lava Burst"] = {
254424,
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
["Labareda Voraz"] = {
254451,
254452,
254455,
254458,
254459,
254460,
254461,
},
["Apito de Voo Aprimorado"] = {
254462,
},
["Poça Conspurcada"] = {
254463,
},
["Bridão do Corcel Valoroso"] = {
254465,
254466,
},
["Bridão do Corcel Vingativo"] = {
254467,
254468,
},
["Bridão do Corcel Vigilante"] = {
254469,
254470,
},
["Bridão do Corcel Dourado"] = {
254475,
254476,
},
["Vileza Pustulante"] = {
254477,
254478,
},
["Runa de Poder Vermelha"] = {
254481,
},
["Butim Roubado"] = {
254484,
},
["Runa de Poder Azul"] = {
254485,
},
["Runa de Poder Amarela"] = {
254486,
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
["Arremessar Luminosfera"] = {
254503,
},
["Devolver Luminosfera"] = {
254504,
},
["Voltar a Zo'bal"] = {
254505,
},
["Gerador de Barreira"] = {
254513,
},
["Canhão Enânico"] = {
254516,
},
["Flamearc (Engine Test)"] = {
254517,
},
["Areia Luzente"] = {
254519,
},
["Visão do Onividente"] = {
254533,
254541,
},
["Bandagem Abençoada Maior"] = {
254534,
254535,
},
["Território Hostil"] = {
254536,
},
["Espada Leve Estilhaçada"] = {
254537,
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
["Rubrossol"] = {
254544,
},
["Talbuque Turbo"] = {
254545,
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
254584,
254591,
},
["+6 Pesca"] = {
254605,
},
["Linha de Pesca Ancestral"] = {
254607,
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
["Portal para o Lócus do Observador"] = {
254667,
},
["Conversa: Última Vez, em Eredath"] = {
254668,
},
["Olho de Demônio Chapinhado"] = {
254670,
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
["Liberar Manifestação"] = {
254694,
},
["Labareda Inextinguível"] = {
254695,
},
["Summon Subdued Exile"] = {
254704,
},
["Kill Summoned Combatant"] = {
254705,
254709,
},
["Dádiva do Portaluz"] = {
254706,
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
254719,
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
1311848,
1311849,
},
["Carga Defeituosa"] = {
254725,
},
["Açoitamento Sombrio"] = {
254727,
254728,
254732,
254733,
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
254738,
},
["Cosmetic - Yellow Crystal Cosmetic Aura"] = {
254737,
},
["Carne de Talbuque Fresca"] = {
254742,
},
["Abrir Rochas"] = {
254743,
},
["Liberação do Caos"] = {
254744,
1278148,
},
["Diabrete Rebelde"] = {
254749,
},
["Interceptador S.F.E."] = {
254752,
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
["Orbe de Comunicação da Legião"] = {
254756,
},
["Uuna"] = {
254763,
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
["Picareta de Mineração Krokul"] = {
254767,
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
["Curupaco"] = {
254811,
},
["Plumarinha Real"] = {
254812,
},
["Libertar T'Paartos"] = {
254814,
254817,
254819,
255084,
255085,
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
["Canja de Tartaruga Fumegante"] = {
254825,
},
["Ensopado de Pontanegra"] = {
254826,
},
["Sopa de Belisqueiro com Tofu"] = {
254827,
},
["Rolinhos Primavera Fumegantes"] = {
254828,
},
["Bife Crepitante"] = {
254833,
},
["Caranguejo ao Vapor"] = {
254834,
},
["Salmão Selado no Jade"] = {
254835,
},
["Costelas no Tempero Seco"] = {
254837,
},
["Melão Costeiro"] = {
254839,
},
["Peixe-lima Grelhado"] = {
254840,
},
["Arroz Acebolado"] = {
254841,
},
["Risoto Costeiro"] = {
254842,
},
["Bolinhos à Pandaren"] = {
254844,
},
["Ave Selvagem Assada"] = {
254845,
},
["Muçum Assado"] = {
254846,
},
["Peixebúrguer"] = {
254849,
},
["Milho do Coração da Terra"] = {
254851,
},
["Macarrão do \"Dragão de Jade\""] = {
254852,
},
["Balde de Mariscos"] = {
254853,
},
["Espetinho de Lula"] = {
254856,
},
["Kebab de Gororoba"] = {
254857,
},
["Barata no Palito"] = {
254859,
},
["Gominho de Milípede"] = {
254861,
},
["Frutos do Mar Assados"] = {
254862,
},
["Amostras da Cozinha Sethrak"] = {
254863,
},
["Kebab de Metro Sethrak"] = {
254865,
},
["Cheddar Maturado"] = {
254867,
},
["Fjarnsmelos Picados"] = {
254868,
},
["Tábua de Bifes de Touro"] = {
254870,
},
["Vontade Trovejante"] = {
254871,
},
["Recruta da Maré-férrea"] = {
254873,
},
["Segurando Caneca Vazia"] = {
254878,
267324,
},
["Caneca de Grogue Cáustico"] = {
254879,
},
["Sobremesa Predileta do Capitão"] = {
254881,
},
["Frios Defumados"] = {
254882,
},
["Combinação Delicada"] = {
254883,
},
["Salada Verde"] = {
254884,
},
["Mix de Amêndoas Tropicais"] = {
254885,
},
["Peixe Fresco"] = {
254886,
384842,
384847,
384848,
385492,
},
["Peixe-sabre-pintado Duplo"] = {
254887,
},
["Perca-olhar-molhado"] = {
254888,
},
["Globo Ocular Mordido"] = {
254889,
},
["Tartar de Casco-vermelho"] = {
254890,
},
["Balde de Isca"] = {
254891,
},
["Bandeja de Queijo e Frutas"] = {
254892,
},
["Restos de Pernil de Hipogrifo"] = {
254893,
},
["Prato de Galinha e Maçã"] = {
254894,
},
["Machadinha ao Molho Madeira"] = {
254896,
},
["Costelas de Mushan"] = {
254897,
},
["Lanche de Beira-mar"] = {
254898,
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
254920,
254924,
254928,
266120,
266121,
266122,
298771,
298772,
330676,
330677,
340288,
340289,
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
["Arbusto de Baga-musguenta"] = {
254936,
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
254958,
254973,
},
["Borrifo de Moeda"] = {
254960,
267138,
},
["Dardo Tóxico"] = {
254962,
256480,
453887,
},
["Impacto do Rufo"] = {
254970,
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
259325,
471323,
471333,
471337,
},
["Máquina Voadora Portátil"] = {
254977,
},
["Disparo de Raio"] = {
254978,
256007,
260740,
283377,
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
["Grounding Totem Effect"] = {
255016,
},
["Healing Stream"] = {
255018,
},
["Healing Tide"] = {
255021,
},
["Queimando Efígie"] = {
255030,
255031,
255033,
255036,
},
["Herborismo de Kul Tiraz"] = {
255035,
265833,
},
["Mineração de Kul Tiraz"] = {
255040,
265852,
},
["Hologramificar (Azul, 70% Alfa, Sem Entrada)"] = {
255042,
},
["Flame Shock"] = {
255043,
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
["Tormenta Calcinante Potencializada"] = {
255061,
255062,
255063,
},
["Esfolamento de Kul Tiraz"] = {
255065,
265870,
},
["Sondagem de Kul Tiraz"] = {
255066,
},
["Regresso Veloz"] = {
255067,
255068,
267495,
},
["Criação Ágil"] = {
255069,
},
["Criação de Kul Tiraz"] = {
255070,
},
["Selo de Acerto Crítico"] = {
255071,
255086,
255094,
},
["Selo de Aceleração"] = {
255072,
255087,
255095,
},
["Selo de Maestria"] = {
255073,
255088,
255096,
},
["Selo de Versatilidade"] = {
255074,
255089,
255097,
},
["Pacto de Acerto Crítico"] = {
255075,
255090,
255098,
},
["Pacto de Aceleração"] = {
255076,
255091,
255099,
},
["Pacto de Maestria"] = {
255077,
255092,
255100,
},
["Pacto de Versatilidade"] = {
255078,
255093,
255101,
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
255103,
255104,
255105,
255148,
267537,
},
["9.0 Blacksmithing - Modified Crafting Reagent 03"] = {
255106,
},
["9.0 Blacksmithing - Modified Crafting Reagent 04"] = {
255107,
},
["Drenagem"] = {
255110,
255111,
255112,
294129,
294162,
321107,
322695,
336180,
336181,
336192,
336193,
337276,
337371,
352909,
360930,
365614,
},
["Resistência do Andarilho"] = {
255114,
},
["Concedendo Poder"] = {
255121,
255125,
},
["Laranja"] = {
255126,
466242,
},
["Torrente dos Elementos"] = {
255129,
255130,
255131,
255150,
267685,
},
["AI Cast - Zem'lan Bone Pile"] = {
255133,
},
["Maldição do Gigantismo"] = {
255135,
},
["Soul Feast REMOVED"] = {
255136,
},
["Velocidade Anímica REMOVIDA"] = {
255138,
},
["Recruta dos Malditos"] = {
255139,
},
["Ataque da Força Tempestuosa"] = {
255141,
255142,
255143,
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
401898,
404743,
404744,
406597,
406601,
},
["Forja da Luz"] = {
255191,
255650,
259930,
416876,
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
255220,
474341,
474343,
1295229,
},
["Dádiva da Rainha"] = {
255227,
278082,
302268,
302269,
302271,
374546,
},
["Polimorfado"] = {
255228,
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
255251,
255252,
255392,
255393,
255394,
},
["Feitiço de Morcego"] = {
255253,
255269,
255297,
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
255274,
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
1224458,
1228085,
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
["Guardian Spirit"] = {
255312,
},
["Vetor da Peste Acelerado"] = {
255318,
255319,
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
["Holy Word: Sanctify"] = {
255352,
},
["Holy Word: Serenity"] = {
255354,
},
["Spellsteal"] = {
255361,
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
255371,
282521,
429172,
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
255388,
255389,
},
["Vetor da Peste Termoacelerado"] = {
255395,
255396,
255397,
},
["Granada Abotocadora Orgânica"] = {
255407,
255408,
255409,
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
330725,
},
["Vulnerabilidade ao Arcano"] = {
255433,
283494,
302999,
303673,
323692,
326127,
340533,
362837,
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
257320,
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
255459,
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
263794,
263808,
263809,
1266133,
},
["Gerando Cria Sangrenta"] = {
255471,
},
["Coleção de Mascotes Interdimensionais"] = {
255473,
256080,
256082,
256084,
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
255491,
256073,
256074,
256075,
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
["Salva de Água"] = {
255499,
429766,
429768,
},
["Interação de Zumbi"] = {
255501,
},
["Larry VFX Test"] = {
255507,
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
["Administrar Tônico"] = {
255525,
},
["Golem Bom"] = {
255527,
},
["Vínculo Causticante"] = {
255528,
255530,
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
255554,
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
300550,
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
351562,
351570,
351571,
362173,
362174,
374045,
374765,
470259,
470261,
470262,
1230581,
1230592,
1295152,
},
["Ouro Derretido"] = {
255582,
255583,
255584,
255591,
265914,
265915,
287074,
377017,
377018,
473694,
473704,
1218157,
1218158,
1310759,
},
["Apito de Caveira Rastari"] = {
255588,
256090,
263018,
263597,
263598,
},
["Aparecimento de Monóculo"] = {
255590,
},
["Céu e Mar"] = {
255594,
},
["Barricada Destruída"] = {
255598,
315432,
},
["Mordida Putrefata"] = {
255599,
},
["Boss Emote Passed Points 0 @ Target"] = {
255600,
},
["Agarrando"] = {
255608,
},
["Golpe Isolado"] = {
255609,
},
["Mordida de Mangusto"] = {
255616,
259387,
265888,
265893,
282222,
},
["Torrente de Raios"] = {
255618,
444034,
444044,
444057,
444123,
444250,
464868,
1214315,
1214322,
1214323,
1238691,
1306359,
1306366,
1307488,
},
["Caldeirão de Ouro Maculado de Sangue"] = {
255619,
255842,
},
["Irrupção Purulenta"] = {
255620,
255626,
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
["Trovão Condensado"] = {
255631,
},
["Usar Pomada"] = {
255633,
},
["Ira de Golganneth"] = {
255646,
255648,
255683,
255684,
256674,
},
["Providência Sagrada"] = {
255651,
},
["Desforra da Luz"] = {
255652,
256896,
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
256374,
259756,
259760,
470224,
1270087,
},
["Serenidade Sobrenatural"] = {
255670,
},
["Desestimulando"] = {
255671,
},
["Arma de Chamas"] = {
255676,
271740,
278157,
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
["Garanhão Trança do Mar"] = {
255695,
},
["Ravassauro Dourado"] = {
255696,
},
["Expelir Vermes"] = {
255697,
},
["Explosão do Corredor de Areia"] = {
255698,
},
["Dormente"] = {
255700,
319129,
325910,
353120,
384085,
428042,
446123,
468790,
},
["Capengo"] = {
255702,
},
["Summon Sandcharger"] = {
255703,
},
["7.3.5 Nightborne - Void Creep Trail (RKS)"] = {
255704,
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
["Reflexão Ardente"] = {
255737,
255738,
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
["Garra Venenosa"] = {
255745,
255750,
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
["Varredura Fulgurante"] = {
255755,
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
["Tornado Destrutivo"] = {
255763,
255764,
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
["Renovação da Fênix"] = {
255797,
255798,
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
["0"] = {
255818,
},
["Raiva do Fanático"] = {
255824,
},
["Elemental Vision"] = {
255825,
},
["Diário de Rakera"] = {
255829,
},
["Armadura Etérea"] = {
255840,
},
["Baluarte do Sol"] = {
255841,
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
255876,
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
["Banir o Caos"] = {
255879,
},
["Koloa Cage Accept"] = {
255885,
},
["Pena de Fênix"] = {
255891,
},
["Cronista 1"] = {
255892,
},
["Garras Peçonhentas "] = {
255894,
255895,
},
["Remover Cronista 1"] = {
255896,
},
["Agrilhoando"] = {
255898,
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
["Usar Antídoto"] = {
255911,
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
["Vodu Ritual"] = {
255934,
255943,
258727,
},
["Poder Cósmico"] = {
255935,
364821,
431125,
1240158,
},
["Encantamento de Projetor de Horror Holográfico - Cinto"] = {
255936,
269205,
},
["Encantamento de Amplificador de Espaço Pessoal - Cinto"] = {
255940,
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
258773,
268718,
},
["Amplificador de Espaço Pessoal"] = {
255974,
},
["Roubar Berloque"] = {
255977,
337356,
},
["Olhar Doentio"] = {
255978,
265346,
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
["Transformação em Troll Sangrento"] = {
256002,
256004,
256024,
276772,
},
["Veneno de Caçador de Sangue"] = {
256003,
},
["Cristal de Illidan"] = {
256006,
256012,
256015,
},
["Motivador de Montaria por Eletrochoque"] = {
256008,
256070,
256071,
256072,
},
["Orbe de Cinzachama"] = {
256009,
256019,
256022,
},
["Anim Replacement: 1H to 1H Pierce"] = {
256013,
},
["Cobertura Torpe"] = {
256016,
257274,
278994,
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
["Futebomba de Azerita"] = {
256054,
},
["Spawn Parrot"] = {
256056,
},
["Ignição Cruzada"] = {
256057,
256078,
256079,
256083,
265161,
},
["Drenagem Vampírica"] = {
256058,
330387,
},
["Cerveja Revitalizante"] = {
256060,
256064,
263274,
263292,
263296,
263297,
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
256106,
256107,
},
["Disparo Ponta de Lança"] = {
256108,
},
["PH Goblin Hovercraft (Blue)"] = {
256121,
},
["Xirofômpila TCM"] = {
256123,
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
["Motor Supercarregado"] = {
256132,
},
["Poção da Celeridade Espectral"] = {
256133,
307501,
},
["Poção da Pureza d'Alma"] = {
256134,
307199,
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
286351,
},
["Dissipar Disfarce"] = {
256150,
256152,
256168,
309749,
339783,
},
["Reposicionador de Vestuário Portátil"] = {
256153,
256154,
256155,
256156,
},
["Drekal Confronted"] = {
256157,
},
["Carry Barrel (Zandalari) With Kneeling"] = {
256160,
},
["Azerita Fulgurante"] = {
256163,
256493,
270882,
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
["Breja do Defunto"] = {
256190,
},
["Leite de Cabra"] = {
256192,
},
["Leite de Cabra em Caneca de Caveira"] = {
256195,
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
256211,
256474,
263116,
472895,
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
256213,
256214,
269493,
269496,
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
256230,
256232,
256233,
256234,
},
["Tomo da Mente Quieta"] = {
256231,
256235,
256236,
256237,
},
["Carta de Negraluna da Guerra"] = {
256245,
256246,
278527,
},
["Receptáculo Inscrito do Misticismo"] = {
256247,
256248,
256249,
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
256257,
},
["Cajado da Intuição de Diamante Escarlate"] = {
256258,
256259,
256260,
},
["Visão Mandingada"] = {
256274,
},
["Contrato: Almirantado Proudmore"] = {
256275,
256276,
256277,
256434,
},
["Contrato: Ordem das Brasas"] = {
256278,
256279,
256280,
256451,
},
["Contrato: Rastro da Tempestade"] = {
256281,
256282,
256283,
256452,
},
["Contrato: Império Zandalari"] = {
256284,
256285,
256286,
256453,
},
["Contrato: Expedição de Talanji"] = {
256287,
256288,
256289,
256455,
},
["Contrato: Voldunai"] = {
256290,
256291,
256293,
256456,
},
["Contrato: Peregrinos Tortollanos"] = {
256294,
256295,
256296,
},
["Contrato: Campeões de Azeroth"] = {
256297,
256298,
256299,
256460,
},
["Pena Sanguínea de Lana'thel"] = {
256301,
},
["Runa Vantus: Uldir"] = {
256302,
256303,
256304,
256305,
},
["Trituração em Massa de Erva-ancorina"] = {
256308,
},
["Corte de Vida"] = {
256309,
},
["Pergaminho de Emborcamento"] = {
256310,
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
["Tosquia"] = {
256323,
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
256477,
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
["Casco Amaldiçoado"] = {
256387,
288502,
},
["Sequência de Iniciação"] = {
256388,
256397,
258029,
},
["Conversa: As Chaves dos Guardiões"] = {
256392,
},
["Pulso de Recriação"] = {
256393,
256396,
},
["Dissolução Arcana de Saída"] = {
256395,
256543,
},
["Raízes da Vida"] = {
256398,
},
["Raízes Definhantes"] = {
256399,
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
["Superstição Medonha"] = {
256407,
},
["Troca de Essência"] = {
256408,
},
["Tirar Amostra de Sangue"] = {
256411,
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
["Peçonha de Saurolisco"] = {
256421,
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
["Disparo Enlaçador"] = {
256450,
256465,
262101,
},
["Armadura de Aço"] = {
256454,
264740,
},
["Contrato: Sequazes Tortollanos"] = {
256459,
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
["Ride Vehicle (Rope)"] = {
256491,
},
["Carregando Munições"] = {
256496,
285497,
348494,
1241255,
},
["Terror de Sangue"] = {
256497,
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
256515,
},
["Aro de Olho-de-coruja"] = {
256511,
256516,
256517,
},
["Aro de Ametista da Maré"] = {
256512,
256518,
256519,
},
["Aro de Quartzo Real"] = {
256513,
256520,
256521,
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
314610,
1287477,
},
["Tubarão Agitado"] = {
256550,
256551,
256552,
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
["Sobrecarga de Choque Gélido"] = {
256561,
},
["Hir'eek Come Sacrifício"] = {
256562,
},
["Vômito Fétido"] = {
256563,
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
["_JKL - Favorites Auto Add Test"] = {
256602,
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
257446,
257483,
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
261688,
261794,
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
["Corrupção de Loa"] = {
256652,
},
["Não Vê Jomubu"] = {
256654,
},
["Cancel Don't See Jomubu"] = {
256655,
},
["Totem Apanhador de Almas"] = {
256659,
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
["Foco do Quebra-joias"] = {
256703,
},
["Cancel Spirit Journey"] = {
256704,
},
["Aço Cantante"] = {
256709,
},
["Arsenal Ardente"] = {
256710,
265688,
},
["Go"] = {
256712,
},
["Move"] = {
256713,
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
["Cutucando"] = {
256738,
},
["Barda de Couro Grosseiro"] = {
256739,
256790,
286019,
286021,
},
["Tambores da Voragem"] = {
256740,
256791,
},
["Cristal de Concentração"] = {
256741,
256743,
256744,
256746,
256747,
461257,
},
["Traje de Mergulho de Brilhescama"] = {
256742,
256792,
},
["Capacete de Mergulho de Brilhescama"] = {
256745,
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
["Botas da Tempestade Imbuídas"] = {
256766,
},
["Botas da Tempestade Brasonadas"] = {
256767,
},
["Perneiras da Tempestade Endurecidas"] = {
256768,
},
["Perneiras da Tempestade Imbuídas"] = {
256769,
},
["Perneiras da Tempestade Brasonadas"] = {
256770,
},
["Botas de Brumescama"] = {
256771,
},
["Botas de Brumescama Imbuídas"] = {
256772,
},
["Botas de Brumescama Brasonadas"] = {
256773,
},
["Perneiras de Brumescama"] = {
256774,
},
["Perneiras de Brumescama Imbuídas"] = {
256775,
},
["Perneiras de Brumescama Brasonadas"] = {
256776,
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
256781,
},
["Soqueira da Tempestade Endurecida"] = {
256782,
256783,
256784,
},
["Montar em Constructo"] = {
256785,
272690,
},
["Arco Recurvo da Baía"] = {
256787,
256788,
256789,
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
256814,
257233,
},
["Marca de Aggramar"] = {
256815,
},
["Baluarte Celestial"] = {
256816,
},
["Marca de Aman'Thul"] = {
256817,
},
["Vestígio do Esclarecimento"] = {
256818,
},
["Marca de Golganneth"] = {
256819,
256821,
},
["Tempestade Devastadora"] = {
256820,
257286,
},
["Marca de Eonar"] = {
256822,
256824,
},
["Flor de Esmeralda"] = {
256823,
257442,
257503,
355913,
355916,
365261,
367979,
373766,
},
["Marca de Khaz'goroth"] = {
256825,
},
["Chamas do Criador do Mundo"] = {
256826,
257244,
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
["Ira Trovejante de Golganneth"] = {
256833,
257430,
257671,
},
["Abraço Verdejante de Eonar"] = {
256834,
257470,
257471,
257472,
257473,
257474,
257475,
},
["Modelagem de Khaz'goroth"] = {
256835,
},
["Comando de Norgannon"] = {
256836,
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
256849,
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
["Seta Ruinosa"] = {
256865,
256952,
260696,
260700,
265877,
273150,
277394,
280206,
339120,
386096,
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
["Salva Ruinosa"] = {
256871,
265876,
},
["Maldição da Alma"] = {
256874,
},
["Estilhaço de Osso"] = {
256880,
266035,
},
["Refugiado Acovardado"] = {
256883,
},
["Pergaminho dos Desaparecidos"] = {
256886,
},
["Banqueteando"] = {
256888,
273717,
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
459920,
461409,
1253137,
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
["Alimentar Crolusco"] = {
256943,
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
["Toque Putrescente"] = {
256951,
265881,
318312,
339046,
},
["Cinzachama"] = {
256953,
257016,
},
["Cinderflame"] = {
256955,
},
["Bad Voodoo - Dummy"] = {
256956,
},
["Carapaça à Prova 'Água"] = {
256957,
257069,
},
["Decomposição Pútrida"] = {
256959,
256960,
258722,
258724,
258725,
258726,
368700,
392758,
392760,
},
["Barragem Espinhosa"] = {
256962,
256964,
256965,
265760,
265761,
},
["Pergaminho de Refrigeração"] = {
256966,
},
["Pergaminho da Celeridade"] = {
256968,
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
256993,
256994,
258352,
258381,
},
["Alma Chorosa"] = {
257010,
265878,
},
["Cosmetic Dead Hanging"] = {
257012,
},
["Espeto Estilhaçado"] = {
257015,
257017,
257020,
265757,
265758,
265759,
},
["Cosmetic Dead Hanging While Kneeling"] = {
257018,
},
["Cosmetic Dead Drowned (Drowned Frozen) (DNT)"] = {
257022,
},
["Marca Pavorosa"] = {
257024,
257026,
265879,
265880,
},
["Inicialização Insular"] = {
257025,
},
["Fazfagulha"] = {
257028,
257033,
258634,
259273,
271839,
271840,
},
["Cosmetic Dead While Chanting"] = {
257029,
},
["Pavor Duradouro"] = {
257030,
265882,
1251813,
},
["Abrir Estômago"] = {
257035,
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
257046,
257047,
257051,
257060,
257061,
},
["Larry Bug Test"] = {
257057,
},
["Chão Putrescente"] = {
257065,
},
["Diga Adeus!"] = {
257067,
},
["Armamento"] = {
257068,
262327,
263052,
263053,
},
["Dominar os Fracos"] = {
257070,
257072,
},
["Dagger Foot Cosmetic"] = {
257071,
},
["Evocar Golias Farpado"] = {
257085,
},
["Fedor Torpe"] = {
257090,
257094,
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
257116,
},
["Sete da Sorte"] = {
257117,
},
["Luvas do Mar Profundo Bordadas"] = {
257118,
},
["Luvas do Mar Profundo Imbuídas"] = {
257120,
},
["Luvas do Mar Profundo Brasonadas"] = {
257121,
},
["Calções do Mar Profundo Bordados"] = {
257122,
},
["Calções do Mar Profundo Imbuídos"] = {
257123,
},
["Calções do Mar Profundo Brasonados"] = {
257124,
},
["Bolsa do Mar Profundo"] = {
257125,
257126,
257127,
},
["Bolsa do Mar Profundo Bordada"] = {
257128,
257129,
257130,
},
["Bandeira de Batalha: Espírito da Liberdade"] = {
257131,
257132,
257133,
274827,
},
["Bandeira de Batalha: Defesa em Falange"] = {
257134,
257135,
257136,
274836,
},
["Bandeira de Batalha: Rapidez do Agrupamento"] = {
257137,
257138,
257139,
},
["REUSE ME (DNT)"] = {
257140,
282541,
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
["Talho Amaldiçoado"] = {
257168,
},
["Tormenta Selvagem"] = {
257170,
275775,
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
257199,
257201,
257202,
257211,
},
["Fantasia de Cavalo Imundo"] = {
257204,
257205,
},
["Cremação Sagrada"] = {
257206,
},
["Summon Golly"] = {
257207,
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
257230,
},
["Chamas em Erupção"] = {
257236,
257239,
257485,
381476,
},
["Bola de Fogo de Norgannon"] = {
257241,
},
["Seta de Gelo de Norgannon"] = {
257242,
},
["Míssil Arcano de Norgannon"] = {
257243,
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
257267,
257268,
257269,
257278,
257293,
257454,
413139,
413140,
413143,
413145,
413146,
413147,
413149,
},
["Alvejado"] = {
257277,
309312,
},
["Hunter Focus -40%"] = {
257280,
},
["Sussurros Misteriosos"] = {
257290,
},
["Alimentar Arara"] = {
257294,
},
["Raiva Torturada"] = {
257296,
},
["Controlar Espinhos"] = {
257297,
272285,
},
["Brasa de Raiva"] = {
257298,
257299,
257300,
},
["Estilhaço Flamejante"] = {
257308,
},
["Aimed Sjot"] = {
257311,
257312,
},
["Bomba de Pólvora Negra"] = {
257314,
257315,
},
["Atrás Dele, Marujo!"] = {
257316,
},
["Garras de Zardrax"] = {
257319,
},
["Os Dazar'ai Cumprida"] = {
257323,
},
["Colisão Escornante"] = {
257326,
},
["Essência Despertada"] = {
257327,
},
["Guard'almas"] = {
257328,
274458,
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
257333,
257337,
267551,
275102,
1217294,
1217295,
1217296,
},
["Cervo Comendo"] = {
257341,
},
["Ataque Inabalável"] = {
257345,
},
["Estouro Espinhoso"] = {
257351,
},
["Podridão da Alma"] = {
257359,
},
["nenhum"] = {
257368,
},
["Salva de Podridão da Alma"] = {
257385,
},
["Fechado"] = {
257386,
},
["Estado de Segurar Arco"] = {
257389,
},
["Chão Podre"] = {
257390,
257393,
277649,
277650,
},
["Esmagamento Pontiagudo"] = {
257396,
},
["Bálsamo Curativo"] = {
257397,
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
278568,
1239350,
1239859,
},
["Garras dos Condenados"] = {
257438,
323827,
},
["Sethrak - Guarding"] = {
257441,
},
["Revanche de Ateena"] = {
257443,
257445,
},
["Abraço Verdejante"] = {
257444,
360995,
361195,
370115,
373514,
396557,
409895,
1242513,
1242514,
},
["Revanche de Jocasta"] = {
257447,
257449,
},
["No Gancho"] = {
257452,
257459,
321768,
},
["Totem Fraturante"] = {
257455,
257480,
257481,
258475,
268204,
268206,
},
["Pterrordax Solto"] = {
257456,
},
["Jogar Espinhas de Peixe"] = {
257457,
},
["Dados Viciados: Caravela"] = {
257458,
},
["Destroços Ígneos"] = {
257460,
347935,
},
["Golpe Rápido"] = {
257462,
316995,
429373,
429374,
436463,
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
257468,
257489,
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
257490,
257492,
257493,
},
["Rastro Corta-água"] = {
257491,
257494,
},
["Barreira de Bolha"] = {
257496,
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
257519,
},
["Coelho Comendo"] = {
257529,
},
["Punição Divina de Norgannon"] = {
257532,
},
["Ira de Norgannon"] = {
257533,
},
["Seta Sombria de Norgannon"] = {
257534,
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
358635,
},
["Client Scene Start"] = {
257550,
264346,
},
["Client Scene Aura Cancel"] = {
257551,
},
["Golpe Terrano"] = {
257552,
352671,
404482,
420125,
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
["Chamar Furitérreo"] = {
257593,
},
["Gerar Furitérreo"] = {
257595,
},
["Infusão de Azerita"] = {
257596,
257597,
271698,
275806,
275807,
275808,
275812,
275813,
275814,
275817,
275818,
275819,
276102,
276104,
276105,
},
["Pterrordax Resgatado"] = {
257599,
},
["Papagaio Peculiar de Percúlia"] = {
257603,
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
468573,
},
["Expulsão Assombrosa"] = {
257610,
257611,
257613,
257614,
257643,
},
["Tiros de Mestre"] = {
257621,
257622,
1220290,
1220309,
1220353,
1220370,
1220375,
1222788,
1225925,
1225935,
1226288,
},
["Witch Doctor Spoken"] = {
257623,
},
["Colisão Terrana"] = {
257629,
},
["Exaustão de Poeira"] = {
257640,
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
377384,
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
["Larry Test Heal"] = {
257672,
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
["Labareda Tiki"] = {
257689,
257692,
258421,
279247,
279249,
},
["IconA"] = {
257695,
},
["IconB"] = {
257696,
},
["IconC"] = {
257697,
},
["Largou Caneca de Grogue Cáustico"] = {
257698,
},
["Teleporte para Atal'Dazar"] = {
257700,
275277,
293667,
},
["Teleporte para Angra do Facão"] = {
257701,
},
["Páginas da Tese sobre Presas de Javali"] = {
257706,
},
["Coberto de Visgo!"] = {
257707,
433068,
433647,
453243,
453254,
453426,
},
["Grogue Cáustico Esparramado"] = {
257708,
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
["Reserva Exclusiva de Raul"] = {
257734,
},
["Rajada Trovejante"] = {
257736,
257737,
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
257745,
257746,
261222,
261233,
},
["Câmera S.E.L.F.I.E. Emprestada"] = {
257750,
262333,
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
257775,
},
["Estocada Debilitante"] = {
257777,
},
["Golpe da Aparição"] = {
257778,
257781,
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
["Medo Uivante"] = {
257791,
422959,
449455,
},
["Disabled Portal Visual"] = {
257792,
},
["Passeio de Barcaça, Evocar Troll"] = {
257794,
},
["Entoando"] = {
257795,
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
["Gorja Venenosa"] = {
257804,
257805,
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
["Brado Motivador"] = {
257827,
273633,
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
262055,
266050,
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
["Estocada Valente"] = {
257878,
},
["Poça de Salmoura"] = {
257886,
279959,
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
257902,
257904,
257905,
257906,
},
["Lâmina Oleada"] = {
257908,
1214712,
},
["Raiva Incontida"] = {
257911,
284883,
297925,
297929,
297931,
297936,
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
["Tocha Vil"] = {
257920,
257921,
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
["Correntes de Sargeras"] = {
257961,
},
["Sentença de Sargeras"] = {
257966,
257987,
258088,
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
["Teleporte para Portal da Nascente do Sol"] = {
257999,
},
["Amarras Quebradas"] = {
258000,
},
["Procurar Poças"] = {
258002,
},
["Poça Sanguínea"] = {
258003,
258004,
294667,
294669,
1301052,
},
["Fury Subsides"] = {
258006,
},
["Áudio de Elevador"] = {
258008,
},
["Divisando as Profundezas"] = {
258009,
258010,
258011,
},
["Passeio de Barcaça, Evocar Troll Esquelético"] = {
258019,
},
["Esmagador Vil Forjado a Luz"] = {
258022,
},
["Colmeia de Biliasa se Quebra"] = {
258023,
},
["Punição Coletiva"] = {
258026,
258027,
258782,
258783,
},
["Doug Test - Undesaturate Aura"] = {
258028,
},
["Área do Apocalipse"] = {
258030,
258034,
258035,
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
["Pulso do Apocalipse"] = {
258037,
258038,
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
["Embelezado"] = {
258053,
},
["Redemoinho de Água Salgada"] = {
258054,
},
["Ping Eel Aggro"] = {
258056,
},
["Kill Credit: Zul"] = {
258057,
},
["Casco do Trovão de Alta Montanha"] = {
258060,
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
["Fúria de Talanji"] = {
258066,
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
1305233,
1305234,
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
["Sopro de Vol'jamba"] = {
258094,
},
["Olhos de Vol'jamba"] = {
258097,
258799,
},
["Argus Mythic Transform"] = {
258104,
},
["Olho de Vol'jamba"] = {
258105,
258106,
258109,
},
["Módulo Vazio"] = {
258122,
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
["Seta de Água Marinha"] = {
258142,
},
["Phase Prereq - Helena's House"] = {
258145,
},
["Mordida Infesta"] = {
258147,
},
["Impacto de Sal"] = {
258150,
271046,
},
["Domo Aquoso"] = {
258153,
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
["Areias Tremulantes"] = {
258169,
258170,
258171,
258173,
258174,
},
["Explosão de Partículas"] = {
258175,
258196,
258211,
},
["Blood Troll Missile (DNT)"] = {
258176,
},
["Grit Nova"] = {
258178,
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
260427,
},
["Chapéu dos Maré-férrea"] = {
258192,
},
["Generic - Demon Creator Full Heal"] = {
258193,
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
["Mina Terrestre"] = {
258210,
305083,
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
258305,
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
258235,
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
258242,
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
258257,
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
["Repelente Viscoso de Espinhos"] = {
258278,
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
264807,
268043,
288122,
288123,
288287,
289210,
289938,
320090,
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
361456,
363281,
374266,
375409,
376602,
377275,
377424,
377529,
381898,
382011,
386217,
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
399737,
403837,
406114,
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
1227765,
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
1238464,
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
1243907,
1243954,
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
["Bola de Neve Gélida"] = {
258342,
},
["Gorilla Sleep On Spawn"] = {
258343,
},
["Event - Witch Trial Started"] = {
258345,
},
["Teleporte para Local da Cena Final"] = {
258348,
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
["Cosmetic Blood Horror"] = {
258367,
258368,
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
["_JKL - Live Update Test 01"] = {
258385,
},
["Defesas Resilientes"] = {
258387,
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
261713,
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
323064,
323067,
323068,
323108,
323111,
323118,
323156,
323485,
},
["Wicker Man Aura"] = {
258402,
},
["_JKL - SQL - Difficulty"] = {
258407,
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
["Chave de Primordium"] = {
258417,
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
["Membro Decepado"] = {
258465,
258466,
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
1219112,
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
["Explosão Necrótica"] = {
258543,
315907,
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
["Tremor Ressonante"] = {
258622,
258628,
471894,
1213143,
},
["Prisoner Intro Conversation"] = {
258623,
},
["Prisoner Outro Conversation"] = {
258624,
},
["Tremor Secundário Ressoante"] = {
258627,
},
["Dança Glacial"] = {
258636,
258637,
},
["Aguamaré Imbuída"] = {
258638,
},
["Armadilha de Esgoto"] = {
258639,
},
["Quest Credit - Not All That Glitters - First Objective"] = {
258641,
},
["Sobrecarga de Realimentação"] = {
258643,
},
["Supercura"] = {
258644,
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
["Fire Channel Test"] = {
258659,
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
259249,
259534,
372720,
372752,
372867,
372889,
},
["Cosmetic Blue Gem - Aura"] = {
258682,
},
["Jeremy's Test Spell"] = {
258688,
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
["Gelo Envigorante"] = {
258697,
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
258709,
277072,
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
["Backup Credit - Save  Edwin, Again"] = {
258710,
},
["Fluxo Espiritual"] = {
258712,
},
["Seta Aquosa"] = {
258713,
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
["Poça Grotesca"] = {
258723,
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
258737,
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
258778,
258779,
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
["Bloco de Gelo Regenerativo"] = {
258794,
},
["Vaga-Luzente"] = {
258796,
258797,
},
["Desenho: Foco do Quebra-joias"] = {
258800,
},
["Impacto Ectópico"] = {
258802,
},
["Filtro Argus"] = {
258803,
258811,
258817,
},
["Nevoeiro Vodu"] = {
258806,
},
["Caldeirão Borbulhante"] = {
258807,
1282916,
1282918,
1282935,
1285454,
1285455,
1288464,
1288466,
1291787,
1291788,
1291790,
1291814,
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
328880,
329613,
},
["Alma Dilacerada"] = {
258836,
258837,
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
["Caldeirão Arruinado"] = {
258844,
},
["Manassabre Filho da Noite"] = {
258845,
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
258883,
},
["Lamentando"] = {
258882,
},
["Presa de Gahz'rilla"] = {
258885,
},
["Ciclo de ódio"] = {
258887,
},
["Dentada de Serra'kis"] = {
258896,
},
["Projétil Perfurante"] = {
258901,
},
["Plataforma Amp de FOR-Ç"] = {
258902,
258910,
},
["Ovinho"] = {
258904,
},
["Ops."] = {
258909,
},
["Chamas Internas"] = {
258935,
258938,
329422,
329423,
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
258942,
258943,
},
["Kill Credit: Entranced Soldiers rescued"] = {
258944,
},
["Serrote"] = {
258946,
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
["Talwar Aguanegra"] = {
258954,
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
["Cutelo do Glutão"] = {
258969,
},
["Catalisador de Azerita"] = {
258971,
258973,
258983,
259022,
259023,
259327,
259533,
259787,
270028,
270037,
270042,
270065,
270067,
},
["Víbora Pungente"] = {
258972,
},
["JKL - Teste de Projétil"] = {
258975,
},
["Laminador Diabólico"] = {
258976,
},
["Bomba Fedida"] = {
258979,
258986,
401214,
432156,
},
["Lâmina Vil Maldissangue"] = {
258981,
},
["Missão em Serviço Especial"] = {
258982,
258997,
259025,
259058,
259067,
259077,
259078,
259079,
259080,
259081,
},
["Manoplas-navalha"] = {
258984,
},
["Machado Dente de Crocodilo"] = {
258989,
},
["Garra de Celebras"] = {
259003,
},
["Cetro da Princesa Theradras"] = {
259004,
},
["Lâmina da Escuridão Eterna"] = {
259005,
},
["Adaga Fria-ira"] = {
259007,
},
["Açoite do Sátiro"] = {
259008,
},
["Golpe da Hidra"] = {
259009,
1289223,
1289224,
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
["Colocar Totem Vodu de Jangalar"] = {
259041,
},
["Ensinar Nodo de Transporte: K3, Picos Tempestuosos"] = {
259042,
},
["Salva de Brasas"] = {
259043,
},
["Ônus Esquecido"] = {
259044,
259575,
270149,
270297,
270298,
270299,
277747,
278062,
279222,
279223,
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
315240,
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
275677,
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
["Esquiva Sagaz"] = {
259099,
259102,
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
["Chama de Tiki"] = {
259127,
259130,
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
["Encolhendo..."] = {
259144,
},
["Chamado do Abismo"] = {
259148,
264595,
264940,
267299,
267304,
267306,
446079,
446080,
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
["Projétil Assassino"] = {
259162,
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
["Absorvendo Mojo de Fogo"] = {
259194,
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
["Andarilho Caótico da Estrela Maldita"] = {
259202,
1272855,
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
["Garanhão do Almirantado"] = {
259213,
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
["Barreira Vodu"] = {
259233,
},
["Fetiche de Jin'Tiki"] = {
259234,
},
["Prisão Rúnica de Pedra"] = {
259236,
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
["Patada Gélida"] = {
259264,
},
["Blood Absorb (DNT)"] = {
259265,
},
["Blood Infuse (DNT)"] = {
259266,
},
["Acende o candieiro!"] = {
259267,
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
["Mordida Repugnante"] = {
259296,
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
["Montar em Canhão da Colina da Vigília"] = {
259311,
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
259329,
259352,
},
["Área de Areia"] = {
259330,
413329,
413332,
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
259357,
259360,
},
["Sanguine Feather Quill of Lana'thel - Inventory Buff"] = {
259358,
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
["Teleporte: Fissura de Telogrus"] = {
259377,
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
["Garras Subjugadas de Yogg-Saron"] = {
259384,
282121,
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
["Shu-zen, a Sentinela Divina"] = {
259395,
},
["Credit - Cellar Explored"] = {
259401,
},
["Fissura Espacial - OCULTADOR"] = {
259407,
},
["Banquete de Cozinha de Navio"] = {
259409,
259418,
259419,
259420,
},
["Banquete Abundante do Capitão"] = {
259410,
259421,
259422,
259423,
},
["Kul Tiramisu"] = {
259411,
259412,
259413,
},
["Pernil Assado com Mel"] = {
259414,
259415,
259416,
},
["Tortas de Fruta-corvo"] = {
259424,
259425,
259426,
},
["Peixe com Batatas do Pântano"] = {
259427,
259428,
259429,
},
["Bagre Grelhado"] = {
259430,
259431,
259432,
},
["Lombinho Condimentado"] = {
259433,
259434,
259435,
},
["Pão de Loa"] = {
259436,
259437,
259438,
},
["Torta do Marinheiro"] = {
259439,
259440,
259441,
},
["Sarapatroll"] = {
259442,
259443,
259444,
},
["Cioba Condimentada"] = {
259445,
259446,
259447,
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
["Reagente Calcinante"] = {
259474,
280497,
},
["Cris da Maré"] = {
259476,
265333,
265336,
265749,
},
["Sinalizador Abissal"] = {
259477,
264859,
264864,
264868,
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
259496,
263182,
265157,
265163,
269747,
282214,
282216,
282217,
282218,
390382,
1253171,
},
["Liberação de Essência"] = {
259497,
},
["Presentear Paramentos"] = {
259502,
259515,
274958,
},
["INSPEÇÃO DE SEGURANÇA"] = {
259506,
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
["Garras Torpes"] = {
259519,
472327,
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
["Fazendo oferenda..."] = {
259546,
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
["Teleporte: Terra Fantasma"] = {
259553,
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
["Teleport to outside of Temple (DNT)"] = {
259563,
},
["Client Scene Start (DNT)"] = {
259564,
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
["Excremento Parabólico"] = {
259582,
},
["Configuração de Cerco"] = {
259585,
},
["Fogo Indômito Calcinante"] = {
259587,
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
303944,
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
["Apocalipse Sangrento"] = {
259610,
},
["Proteção de Hezrel"] = {
259611,
},
["Édito do Sacrifício"] = {
259612,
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
259619,
264290,
264301,
270875,
270876,
274125,
},
["Warn about Bloody Apocalypse (DNT)"] = {
259617,
},
["Rasgo Repulsivo"] = {
259618,
},
["Podridão Irrestrita"] = {
259621,
259727,
259830,
259845,
273055,
273056,
277732,
280567,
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
259656,
},
["Pulos Porretas Pé-de-pena"] = {
259658,
},
["Falloff (Target)"] = {
259659,
},
["Falloff (Target) Effect"] = {
259660,
},
["Meteor (Aura)"] = {
259661,
259662,
},
["Evocar Guardião - Avatar do Sacrifício"] = {
259663,
},
["Avatar do Sacrifício"] = {
259664,
},
["Contrato de Sangue: Sacrifício"] = {
259665,
259666,
},
["Summon Talanji to ride Hezrel (DNT)"] = {
259667,
},
["Spore Pod Detonation"] = {
259668,
},
["Desacelerado pela Neve"] = {
259669,
},
["Soak (Dest)"] = {
259670,
259671,
259672,
259673,
},
["Soak (Dest) Fail"] = {
259674,
},
["Soak (Dest) Effect"] = {
259675,
},
["Soak (Dest) Missile"] = {
259676,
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
["Start Personal Phase (DNT)"] = {
259685,
},
["Carry Crate (Horde) With Kneeling"] = {
259686,
},
["Perseguição de Yeti"] = {
259687,
},
["Louco de Mel"] = {
259688,
261620,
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
356403,
},
["Teleport to Pengling Sledding Start"] = {
259699,
},
["Area Denial"] = {
259700,
259701,
259702,
259704,
},
["Brutossauro da Caravana"] = {
259705,
},
["Dog Ping"] = {
259713,
},
["Esporos em Decomposição"] = {
259714,
273226,
324883,
},
["Calafrio de Gral"] = {
259722,
},
["Destruir Círculo da Vinculação"] = {
259726,
263864,
},
["Colheita Supurante"] = {
259732,
259888,
},
["Erguer Berserker"] = {
259733,
},
["Salto de Solavanco"] = {
259734,
259736,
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
["Pulante do Charco Verde"] = {
259740,
},
["Coletora Melombo"] = {
259741,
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
["Legado de Lei Shen"] = {
259750,
259753,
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
361398,
361402,
361407,
361413,
1229246,
1229247,
},
["Seta Estalante"] = {
259774,
},
["Detonação Instável"] = {
259776,
259780,
},
["Golpe Divino"] = {
259777,
259778,
259782,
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
259806,
259807,
259814,
259949,
259950,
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
259850,
259858,
265969,
265976,
265978,
265980,
265981,
265982,
265983,
265984,
265985,
317272,
317275,
},
["Queimadura Química"] = {
259852,
259853,
259856,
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
["Summon Lyco"] = {
259860,
},
["Vagem de Esporos atingida por Habilidade do Chefe"] = {
259862,
},
["Frango Cru"] = {
259863,
259866,
259871,
259881,
259882,
},
["Confiança Perdida"] = {
259869,
322818,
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
259896,
259897,
273270,
},
["Gás Nóxio"] = {
259898,
304769,
450128,
450131,
450133,
},
["Summon Sweeper"] = {
259901,
},
["Trigger Remove Hearthbloom"] = {
259902,
},
["Spray de Molho"] = {
259903,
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
259929,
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
["Evocar Calisto"] = {
259937,
},
["Bota de Aço"] = {
259939,
},
["Impacto Propulsor"] = {
259940,
260103,
260154,
260669,
270075,
270099,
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
["Saciedade Total"] = {
259953,
},
["Carry Bottle (Monkey) With Work - Zandalari Female"] = {
259954,
},
["Carry Bottle (Skull) With Work - Zandalari Female"] = {
259955,
},
["GRANDE Detonação de Vagem de Esporo"] = {
259958,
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
["Nada de Trapaça!"] = {
259977,
},
["Torrente Flamejante"] = {
259978,
259981,
259985,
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
["Ataque Perspicaz"] = {
259990,
},
["Setas Estáticas"] = {
259993,
260015,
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
["Estontear"] = {
260009,
},
["Cosmetic - SitHigh and Drink Breakable (Zandalari Bottle)"] = {
260010,
265886,
},
["Relatório de Inteligência da AVIN"] = {
260012,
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
["Teia Ardente"] = {
260043,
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
260056,
},
["Gume Vil"] = {
260059,
260063,
260092,
},
["Dedetizador de Carrapatrozes"] = {
260060,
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
["Sabedoria dos Céus"] = {
260070,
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
["Seta Escaldante"] = {
260089,
304821,
449824,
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
260106,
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
["Apodrecimento Cerebral"] = {
260145,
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
["Lobuno"] = {
260172,
},
["Corcel Enfumado"] = {
260173,
},
["Mula de Carga Aterrorizada"] = {
260174,
},
["Crina d'Ouro"] = {
260175,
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
["Fortalecimento Jambani"] = {
260188,
263558,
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
["Mordida do Caos"] = {
260196,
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
["Olhar Vodu"] = {
260205,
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
260215,
424961,
424966,
1270371,
1287810,
1287812,
},
["Summon Brug"] = {
260219,
},
["Tática de Guerrilha"] = {
260221,
264332,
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
260241,
282907,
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
["Cosmética Arcana"] = {
260259,
},
["Início da Vinheta da Fera de Vime"] = {
260260,
260296,
},
["Meneio Desordenado"] = {
260265,
},
["M.O.J.O. Mania"] = {
260277,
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
381653,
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
390232,
},
["Cerzidura de Alma"] = {
260300,
260301,
260302,
},
["Mestre Atirador Perito"] = {
260309,
269576,
},
["Spell Training Test"] = {
260314,
},
["Canhão Alfa"] = {
260318,
260323,
1214799,
1214819,
1216794,
1216795,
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
["Combustão da Munição"] = {
260335,
260336,
260338,
260339,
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
260354,
260359,
260374,
260378,
},
["Marca da Rainha Banshee"] = {
260356,
},
["Efeito de Impacto do Míssil"] = {
260357,
},
["Book of Binding Lightning Visual"] = {
260361,
},
["Campo de Aprisionamento"] = {
260363,
260370,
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
260371,
260506,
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
275507,
275511,
280769,
},
["Aggro Outrigger"] = {
260383,
},
["Silas' Sphere of Transmutation (DNT)"] = {
260385,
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
["Esfera de Transmutação de Silas"] = {
260403,
},
["Tiros em Sequência"] = {
260404,
},
["Fim do Discurso"] = {
260408,
263478,
},
["Lote Avinagrado"] = {
260410,
260428,
},
["Sapador Goblin"] = {
260413,
},
["Diz aos Ouvintes para se Dispersarem"] = {
260417,
},
["Destruir Larva"] = {
260418,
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
279806,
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
["Toque de Uul"] = {
260463,
},
["Escuridão Eruptiva"] = {
260464,
260465,
260468,
260479,
260481,
260504,
272021,
273363,
334051,
419685,
1214634,
1214638,
1214645,
1293962,
1293970,
1293972,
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
["Evocar Totem de Invulnerabilidade"] = {
260482,
},
["Evocar Proteção contra Saurídeos"] = {
260485,
},
["Evocar Chama Eterna"] = {
260486,
},
["Evocar Fogos-fátuos Sussurrantes"] = {
260487,
},
["AI Cast - Collecting"] = {
260489,
},
["Não é Azerita!"] = {
260490,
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
260513,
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
["Descarga Chocante"] = {
260527,
264012,
264013,
266778,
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
["Toque de Gyneth"] = {
260539,
260546,
},
["Lightning Rod Controller"] = {
260540,
},
["Queimada"] = {
260541,
260547,
321832,
321833,
321834,
321836,
336752,
336755,
336759,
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
["Barreira de Tempestade"] = {
260549,
},
["Pisada Sombria"] = {
260550,
419624,
474206,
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
260554,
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
["Evocar Máscaras de Vodu"] = {
260577,
260579,
260580,
260581,
},
["Battle of Bloodfire Ravine - Start Event"] = {
260584,
},
["Controle de Pragas"] = {
260586,
},
["Bolha de Sangue"] = {
260587,
260588,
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
["Amuleto de Efígie Zandalari"] = {
260593,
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
260608,
260609,
},
["Extrato Entorpecedor"] = {
260616,
260617,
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
["Solvente de Almas"] = {
260672,
260673,
260674,
260675,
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
260684,
315807,
},
["Mácula de G'huun"] = {
260685,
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
410174,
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
370639,
},
["Marca Rúnica Instável"] = {
260702,
260703,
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
["Modificador de Escala 130%"] = {
260742,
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
["Ritual Atroz"] = {
260773,
},
["Despawn Globe"] = {
260774,
},
["Marca do Espírito"] = {
260775,
},
["Esconder Arbusto"] = {
260776,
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
["Enxame de Abelhas"] = {
260787,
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
1253750,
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
370843,
370844,
1232411,
1232412,
1244514,
1250185,
},
["Atualizar Fase"] = {
260807,
},
["Falloff (Aura)"] = {
260808,
260810,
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
["Esguichando - Feitiço de Cobertura"] = {
260851,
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
375967,
375969,
375970,
1224911,
1273314,
1285174,
},
["A Batalha pela Ravina Rubrofogo - Suavizador de Transição"] = {
260864,
},
["Teleporte: Ilha do Véu do Destino 1"] = {
260866,
260867,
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
["Raiva Vulcânica"] = {
260876,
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
393592,
393595,
393596,
393598,
},
["Elemencarta"] = {
260887,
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
261497,
261498,
275062,
275063,
275068,
275103,
1293839,
},
["Inspecionar Chão Caótico"] = {
260898,
},
["Manipulação da Alma"] = {
260900,
260907,
260923,
260926,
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
273452,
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
["Medo Dilacerante"] = {
260982,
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
["Meleca Fedida"] = {
261003,
343827,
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
261021,
294332,
294333,
295005,
469638,
},
["Zan'ya Ataca!"] = {
261024,
},
["Vela Brilhantemente Chamejante"] = {
261025,
261189,
},
["Encarnação da Dor"] = {
261026,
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
261036,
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
261083,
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
["Parada de Pragas"] = {
261095,
261099,
},
["Evocar Praga"] = {
261096,
261098,
},
["Credit - Chest Looted"] = {
261097,
261229,
267259,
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
["Tacar Vela"] = {
261179,
456746,
461836,
},
["Jogar Terra"] = {
261193,
275377,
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
["Golpes Cintilantes"] = {
261216,
261218,
},
["Vômito Nóxio"] = {
261217,
},
["Evisceração Requintada"] = {
261219,
},
["Avante G.O.P.E.!"] = {
261223,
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
383655,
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
["Carcada Científica"] = {
261313,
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
["Brinquedo de Gato Perdido"] = {
261361,
261362,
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
["Orbe Agourento"] = {
261370,
},
["Pulso de Análise"] = {
261378,
},
["A Mente Coletiva"] = {
261395,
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
["Fiery Blaze"] = {
261406,
},
["Abraço"] = {
261407,
},
["Bolsa de Pedras de Transmutação"] = {
261416,
261594,
},
["Atualizar Fase da Garganta do Gorila"] = {
261419,
},
["Oferecendo Refeição"] = {
261420,
},
["Poção de Rejuvenescimento Espiritual"] = {
261423,
307194,
354568,
354706,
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
["Basilisco de Guerra Cruel"] = {
261433,
261434,
},
["Love Voodoo Cover Spell"] = {
261436,
},
["Barão Mecanoide 2.0"] = {
261437,
274621,
},
["Ataque Enfraquecedor"] = {
261438,
},
["Patógeno Virulento"] = {
261439,
261440,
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
261445,
268281,
356313,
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
261479,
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
["Andar em Vagonete da Mina"] = {
261487,
},
["General Trigger 6 to Self"] = {
261490,
},
["Bênção da Devoção"] = {
261492,
},
["Q: 50138 Ping Talanji - 3"] = {
261500,
},
["Interact - Doodad & Creature Test - Quest Complete Spell"] = {
261501,
},
["Interact - Doodad & Creature Test - Quest Complete Display Spell 01"] = {
261502,
},
["Q: 50138 Ping Talanji - 2"] = {
261503,
},
["Interact - Doodad & Creature Test - Quest Complete Display Spell 02"] = {
261504,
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
["Golpe Arrebenta!"] = {
261526,
},
["Robô Curador"] = {
261531,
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
335123,
},
["Ativação de Coleta de Visgo"] = {
261546,
},
["Silêncio Mental"] = {
261547,
},
["Uivo Aterrador"] = {
261552,
261560,
261718,
449693,
},
["Coletando Espuma"] = {
261554,
261555,
},
["Gravitobomba 3000"] = {
261556,
261561,
261562,
261623,
261788,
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
261597,
261600,
278224,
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
["Seloz"] = {
261602,
},
["Fogo da Casinha"] = {
261603,
},
["Consumindo Espíritos"] = {
261605,
261630,
261632,
},
["Fuga da Jaula"] = {
261606,
},
["Training Dummy - Ogre Male Mask"] = {
261607,
},
["Cápsula Explosiva"] = {
261608,
261609,
261611,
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
["Garras do Crepúsculo"] = {
261629,
},
["Feixe Cortante"] = {
261631,
261789,
},
["Tiro Perscrutador"] = {
261634,
261640,
261649,
},
["Poção Escudopétreo"] = {
261635,
},
["Alimentar Pterrordax"] = {
261639,
261647,
},
["Aracnobomba 2.0"] = {
261648,
261790,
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
261665,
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
261669,
261670,
261672,
261674,
261675,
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
443500,
456254,
456256,
468626,
},
["Voragem Estígia"] = {
261679,
261680,
261681,
},
["Lançar Granada de Fumaça"] = {
261695,
},
["Airship Cannon Blast Cosmetic Effect"] = {
261696,
},
["Pulso de Raio Cascateante"] = {
261697,
261793,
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
261701,
261770,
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
432150,
},
["Areia Lanhante"] = {
261735,
272655,
274207,
278711,
387217,
1299241,
1310302,
},
["Exit Fusion Core"] = {
261738,
261775,
},
["Carga de Xplôdio"] = {
261739,
261741,
261743,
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
["Raio Lêisio"] = {
261752,
},
["Poor Defenseless Person"] = {
261754,
261757,
},
["Tanquezinho Silitídeo"] = {
261755,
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
["Presa Tóxica"] = {
261798,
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
261840,
359203,
365572,
385263,
385264,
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
["Sopro Fúngico"] = {
261864,
415253,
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
354277,
354284,
377852,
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
["Enfurecido por vodu..."] = {
261926,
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
["Pista de Dança da Provação do Estilo"] = {
261935,
},
["Holofote da Provação do Estilo"] = {
261938,
},
["Chamas da Provação do Estilo"] = {
261939,
},
["Ponto de Investida com Salto"] = {
261940,
272747,
},
["Carne Podre"] = {
261942,
261945,
316281,
316283,
384953,
384961,
384974,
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
261959,
},
["Veneno de Crorg"] = {
261951,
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
261981,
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
["Isca na Água"] = {
262003,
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
["Protodraco de Gladiador Medonho"] = {
262022,
},
["Protodraco do Gladiador Sinistro"] = {
262023,
},
["Protodraco do Gladiador Notório"] = {
262024,
},
["Protodraco de Gladiador Pálido"] = {
262025,
},
["Protodraco de Gladiador Verde"] = {
262026,
},
["Protodraco do Gladiador Corrompido"] = {
262027,
},
["Protodraco de Gladiador Dourado"] = {
262028,
},
["Out of Bounds - 02 - Summon Visual: You Were Warned"] = {
262033,
},
["Abstinência de Jakamita"] = {
262036,
},
["Credit - Gun Looted"] = {
262037,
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
271440,
277290,
398632,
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
["Reconstrução Corpórea"] = {
262082,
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
262184,
},
["Missão Mel-lior Procurar Direito Cumprida"] = {
262118,
},
["Pó da Ilusão Forte"] = {
262119,
},
["Pó da Ilusão Fraco"] = {
262120,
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
["Mordida de Lobo Espectral"] = {
262168,
277059,
},
["Terror Sangrento"] = {
262171,
},
["No Mana Regen"] = {
262173,
},
["Servidor Quebra"] = {
262175,
},
["Dentro da Tempestade"] = {
262177,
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
["Pergaminho da Cura"] = {
262194,
},
["Botas da Velocidade"] = {
262195,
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
262250,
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
["Soro Transfigurador"] = {
262259,
263066,
466901,
},
["Elemental de Mel"] = {
262261,
},
["Sangue Volátil"] = {
262263,
273652,
274413,
1225044,
1225046,
1226528,
},
["Cosmetic - Cowering with Seagull on Head"] = {
262264,
262267,
},
["Composto Cáustico"] = {
262266,
262268,
262270,
1214735,
1214736,
1214737,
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
262278,
264840,
},
["Morteiro de Stromgarde"] = {
262279,
262884,
275761,
},
["Carga de Concussão"] = {
262282,
262284,
262287,
281621,
463785,
463786,
463790,
463796,
},
["Pisada de Onda de Choque"] = {
262288,
},
["Regurgitação Pútrida"] = {
262291,
262292,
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
262312,
293678,
},
["Miasma Fétido"] = {
262313,
274408,
274409,
},
["Paroxismo Pútrido"] = {
262314,
274417,
},
["Lâminas Imundas"] = {
262316,
262326,
277223,
277224,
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
["Tempestário nas Horas Vagas"] = {
262324,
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
["Tempestífero"] = {
262330,
},
["Elmo de Baine"] = {
262331,
},
["Invadir"] = {
262334,
},
["Espreitassangue"] = {
262336,
262343,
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
262347,
300494,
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
262376,
265117,
},
["Buscar e Destruir"] = {
262377,
262391,
279825,
311530,
311531,
311533,
311534,
311535,
311570,
463733,
463734,
463738,
471434,
471437,
1215356,
1215357,
1217689,
1219526,
1219528,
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
["Repulsão de Azerita"] = {
262385,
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
["Olhar do Rompimento"] = {
262407,
262408,
},
["Trombada Bruta - Pequeno Acréscimo"] = {
262415,
},
["Trombador Terrano"] = {
262420,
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
262430,
262435,
262436,
},
["Indumentária: Indumentária da Devastação Mental"] = {
262431,
},
["Indumentária: Armadura de Malevolência Túndrica"] = {
262432,
},
["Indumentária: Induto da Sentinela Carmesim"] = {
262433,
},
["Indumentária: Placas da Espinha de Ouro"] = {
262434,
},
["JKL - Overwrite test"] = {
262437,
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
["Som de Aeronave ao Largar Suprimentos Aéreos"] = {
262457,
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
["LANÇA-CHAMAS!"] = {
262463,
262471,
},
["Bomba de Fragmentação Explomática"] = {
262464,
262469,
262470,
},
["Mata-insetos"] = {
262465,
269305,
},
["Casamata Portátil de Cavalente"] = {
262467,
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
262549,
},
["Cosmetic - Stink Bomb 30 sec (RMV)"] = {
262495,
},
["Armadura Sagrada de Sur'jan"] = {
262496,
},
["Adaga Ritual de Sur'jan"] = {
262498,
262519,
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
["Ejetar Explosivo"] = {
262524,
296959,
296973,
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
["_JKL - Revert Test"] = {
262533,
},
["Bomba de Buraco Negro"] = {
262534,
262535,
262536,
262601,
},
["Evocar Falcão"] = {
262550,
313620,
},
["Forma de Anquilodonte"] = {
262551,
},
["Forma de Sabretusco"] = {
262552,
287362,
},
["Evocar Rastakhan"] = {
262555,
274243,
279795,
279796,
279808,
},
["Expurgar Corrupção"] = {
262558,
269373,
269406,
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
["Spirit Heal Channel - Seething Shore"] = {
262582,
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
["Feixe de Zefírio"] = {
262607,
262616,
},
["Extinguindo..."] = {
262609,
},
["Rede com Pandulho"] = {
262610,
276096,
358642,
},
["Bomba de Óleo"] = {
262611,
262615,
},
["Escudo do Cruzado"] = {
262617,
},
["Estouro Zéfiro"] = {
262619,
262621,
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
["Ampola Ácida"] = {
262625,
284273,
},
["Evocar \"Gêmeo\""] = {
262633,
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
["Forma de Pterrordax"] = {
262657,
265524,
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
262677,
262678,
278540,
},
["Tormento Psíquico"] = {
262682,
262685,
262693,
},
["Golpe Imprudente"] = {
262684,
},
["Robomba 9000"] = {
262688,
262702,
},
["Grand Finale"] = {
262695,
262853,
472293,
472294,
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
262719,
277468,
277523,
},
["Enviar Ping a Duelista"] = {
262720,
},
["Anvil Captured - Cosmetic Aura"] = {
262721,
},
["Corrente Estática de Zefírio"] = {
262722,
262725,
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
["Escravizar Escravos de Guerra de Troll Sangrento"] = {
262776,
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
["Sorver Glóbulo"] = {
262804,
262811,
262908,
262937,
262940,
268884,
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
["Evocar Livrórtice"] = {
262855,
},
["Ordenar Movimento de Redemoinho"] = {
262857,
262873,
262874,
267072,
},
["Alliance Wins Point FX"] = {
262858,
311051,
},
["Horde Wins Point FX"] = {
262859,
311040,
},
["Punição Aprimorada"] = {
262861,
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
275232,
275733,
275735,
275749,
},
["Pelego Demoníaco"] = {
262885,
},
["Fechar Acordo"] = {
262887,
262909,
275235,
},
["Arremesso de Cálamo"] = {
262890,
},
["Anvil Chosen - Quest Complete"] = {
262891,
},
["Anvil Chosen - Clear Quest"] = {
262893,
},
["Arremesso de Papel"] = {
262894,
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
["No Movement Spell Aura"] = {
262923,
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
["Escamas Regenerativas"] = {
262929,
},
["Jani Cache 05 - Wrap Up 01"] = {
262936,
},
["Ataque Tóxico"] = {
262938,
262939,
},
["Escória Tóxica"] = {
262941,
262942,
},
["No Arc Blade Spell Aura"] = {
262943,
},
["Chamar a Maré"] = {
262945,
262953,
262957,
262959,
},
["Sintetizar Lendário"] = {
262946,
},
["Injeção de Azerita"] = {
262947,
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
["Último Suspiro de Shadra"] = {
262951,
262952,
},
["Beijo de Biliasa"] = {
262960,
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
341867,
418711,
1250040,
1270556,
},
["Barreira de Sangue"] = {
262980,
269185,
269281,
322759,
322766,
322773,
323482,
329840,
329849,
329852,
373724,
},
["Jani Cache 03 - Wrap Up 01"] = {
262982,
266199,
},
["Conjurar Raio"] = {
262983,
309717,
309727,
},
["Evocar Enciclopédia Antagonística"] = {
262985,
},
["Evocar Grimório Vivo"] = {
262986,
},
["Cosmetic - Grilling"] = {
262988,
},
["Dinamite Imbuída em Azerita"] = {
262990,
263796,
},
["Tocha Ardente"] = {
262991,
262992,
268808,
280141,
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
["Olhar da Ruína"] = {
263027,
312118,
},
["Sarah Buff Test"] = {
263028,
},
["Evocar Varredor"] = {
263033,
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
["Totem da Ira Explosiva"] = {
263067,
263083,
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
277498,
},
["Cosmetic Spirit Channel"] = {
263078,
263079,
263081,
263121,
},
["Toxina de Açoitadeira"] = {
263080,
389033,
425528,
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
["Evocar Armadilha de Runa Enfeitiçada"] = {
263087,
},
["Manipulador Titânico"] = {
263088,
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
["Maçarico"] = {
263103,
263105,
466906,
466907,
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
263127,
265451,
265452,
265454,
265530,
265558,
265559,
265560,
267350,
268916,
271030,
271032,
271035,
274730,
275084,
275925,
297822,
297872,
297875,
297880,
306765,
306766,
306767,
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
["Totem de Espeto Rochoso"] = {
263173,
263174,
},
["Abandonar Maluco Caçador"] = {
263175,
},
["Espeto Rochoso"] = {
263180,
263185,
263189,
},
["Flanker's Advantage [NYI]"] = {
263186,
},
["Enter Briarback Kraul Credit"] = {
263192,
},
["Ímpeto de Mineração"] = {
263199,
263211,
},
["Lança de Pedra"] = {
263202,
271579,
1215934,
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
["Dardo Entorpecente"] = {
263206,
277356,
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
["Barreira Tectônica"] = {
263215,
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
["Lâmina Voltaica"] = {
263234,
},
["Pergaminho da Flutuação"] = {
263241,
},
["Forçar Lembrança"] = {
263251,
},
["Início do Cenário A Extração de Ventobravo"] = {
263252,
342623,
},
["Cuspe Xistoso"] = {
263262,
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
["Poder do Sangue"] = {
263284,
},
["Estouro da Fênix"] = {
263285,
264404,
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
["Balbucio Entorpecente"] = {
263307,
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
["Massa Ondulante"] = {
263320,
263321,
263326,
271953,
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
["Falcoaria"] = {
263343,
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
263367,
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
263372,
263418,
263420,
263426,
263433,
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
["Cajado Ígneo"] = {
263401,
267517,
},
["Credit - Cannon Fired"] = {
263402,
},
["Impacto de Cajado Ígneo"] = {
263403,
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
["Arremessar Matriz de Poder"] = {
263416,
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
263436,
273214,
},
["Cosmetic - Eat Sethrak Kebab (Worm)"] = {
263438,
},
["Núcleo Elétrico"] = {
263445,
263448,
},
["Cosmetic - WAHang01 Breakable - With Dead"] = {
263460,
},
["Chain Beam + Shackles"] = {
263464,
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
263503,
263504,
267761,
269439,
273251,
281444,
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
1238924,
1238928,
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
310588,
364591,
},
["Coletar Tinta"] = {
263538,
263543,
},
["Direhorn Training Course Bystanders"] = {
263547,
},
["Coletar Biqueira de Tinta"] = {
263548,
},
["Evocar Mascote Máscara de Sangue"] = {
263549,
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
["Comida Podre"] = {
263592,
268287,
356482,
359222,
},
["Revés Amaldiçoado"] = {
263596,
},
["Medidas Desesperadas"] = {
263601,
300088,
458718,
},
["Bagata Opressora"] = {
263604,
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
263619,
267376,
},
["Cinzas de Theramore"] = {
263623,
},
["Máscara da Morte"] = {
263624,
447169,
448792,
449838,
464257,
},
["Atualiza Mudança de Fase e Aura de Área"] = {
263631,
},
["Avatar do Deserto"] = {
263633,
263851,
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
["Maldição de Bruxa: Samalandra"] = {
263652,
},
["Sangue Turbulento"] = {
263657,
263659,
263667,
263669,
263688,
265385,
277155,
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
304126,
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
["Escornante Zandalari"] = {
263707,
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
["Gerar Lixo"] = {
263753,
},
["Evocar Mestre Azinhal"] = {
263760,
},
["Dardo de Inoculação"] = {
263762,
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
288641,
288642,
288644,
288653,
288654,
310392,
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
372963,
387620,
1235836,
1235840,
1239315,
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
1225842,
1301391,
},
["Explosão Inchada"] = {
263824,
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
306005,
306070,
314803,
314907,
315198,
316651,
},
["Eriçar"] = {
263869,
},
["Vontade da Rainha"] = {
263872,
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
["Curando Infecção"] = {
263895,
},
["Marmota"] = {
263897,
},
["Cancel Holding Down (DNT)"] = {
263898,
},
["Arranhão Serrilhado"] = {
263899,
},
["Rapidez da Serpente"] = {
263904,
},
["Cutilada Marcante"] = {
263905,
},
["O Terror do Urzal"] = {
263906,
},
["Cosmetic - ChannelCastDirected Breakable"] = {
263907,
},
["Lâmina com Pó de Azerita"] = {
263909,
263919,
},
["Kill Credit - Writings"] = {
263913,
},
["Blight Visual 1"] = {
263918,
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
263929,
263930,
263931,
263932,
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
["Evocar Lenhador Enredado"] = {
263955,
},
["Energias Instáveis"] = {
263956,
},
["Hadotoxina"] = {
263957,
},
["Nó de Cobras"] = {
263958,
263964,
1290029,
1290030,
1290031,
},
["Salva Anímica"] = {
263959,
335783,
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
275765,
295050,
296706,
298725,
298732,
302866,
},
["Coalescência"] = {
263980,
334970,
334984,
450529,
452058,
452168,
469101,
1257987,
1277686,
1292919,
1292922,
},
["Onda de Peçonha"] = {
263982,
263983,
263985,
263986,
263988,
1287330,
1298376,
1298377,
1298378,
1298379,
1298386,
1298388,
1300451,
1300452,
1300453,
1300457,
1300458,
1300459,
1309406,
1309412,
1315241,
},
["Redemoinho Elemental"] = {
263984,
268953,
268954,
268955,
268956,
270667,
},
["Ouça Meu Chamado"] = {
263987,
271681,
271685,
271686,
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
417944,
417952,
417954,
418020,
418021,
418022,
427812,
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
["François"] = {
264001,
},
["Cosmetic - UseStanding (Sethrak Crystal) Breakable"] = {
264005,
},
["Dádiva Sinistra"] = {
264006,
},
["Caminhada Anímica"] = {
264007,
},
["Início do Cenário Final dos Zandalari"] = {
264009,
},
["Skeleton Freeze State"] = {
264011,
},
["Cachoeira"] = {
264014,
375250,
375274,
375275,
403529,
456274,
456277,
456280,
458452,
},
["Torrente Torrencial"] = {
264015,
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
["Bolsão das Marés"] = {
264025,
268280,
},
["Manter Evocação: O'no"] = {
264030,
},
["Robô Socorrista"] = {
264031,
},
["Enxame Rastejante"] = {
264032,
264033,
264039,
279732,
},
["Montar em Winston"] = {
264036,
},
["Lançamento Reverso de Montar em Winston"] = {
264037,
},
["Espinhos Desenraizados"] = {
264040,
},
["Desvencilhamento do Engodo Sombrio"] = {
264045,
},
["Estabilizar Elemental de Magma"] = {
264046,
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
["Poderoso Brutossauro da Caravana"] = {
264058,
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
["Açoite Pavoroso"] = {
264078,
},
["Cosmético - Estado de Espinho"] = {
264079,
},
["Pergaminho Misterioso"] = {
264081,
265708,
},
["Talho de Chifre"] = {
264084,
},
["Tocar o Rebu"] = {
264090,
264275,
},
["Óculos de Corgi Superajustados"] = {
264091,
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
369025,
395557,
395558,
},
["Speed + Transform"] = {
264100,
},
["Investida Súbita"] = {
264101,
264102,
264155,
274260,
274261,
313169,
313170,
318068,
462234,
462235,
462236,
462237,
},
["Fetiche Potencializado com Fogo"] = {
264107,
264120,
264142,
},
["Lâmina Tenebrosa"] = {
264110,
264111,
},
["Chamas dos Antepassados"] = {
264113,
},
["Evocar Diabo Vil"] = {
264119,
474408,
1251778,
1251781,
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
["Pergaminho do Registro"] = {
264149,
},
["_JKL - Scaling Damage Test"] = {
264154,
},
["Bafo Pútrido"] = {
264159,
1215738,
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
1310323,
1310742,
1314074,
1315876,
},
["Núcleo Demoníaco"] = {
264173,
267102,
270171,
270176,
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
["Águas Corrosivas"] = {
264187,
},
["Bênção de Kimbul"] = {
264189,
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
264198,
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
264217,
264218,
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
["Detonação Visguenta"] = {
264257,
},
["Poção da Perspicácia de Combate"] = {
264276,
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
["Posicionando Distração"] = {
264310,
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
["Contrapeso"] = {
264351,
264352,
264353,
286027,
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
264364,
407314,
407315,
456311,
1278780,
1291113,
},
["Brasa Ardente"] = {
264365,
346135,
347798,
374855,
377469,
377473,
377477,
377519,
377531,
456312,
},
["Wisp Credit"] = {
264366,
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
["Fragmentar Alma"] = {
264378,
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
264394,
264398,
264399,
264403,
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
363729,
},
["Envelhecido em Barril"] = {
264401,
264465,
308346,
},
["Dardo Envenenado"] = {
264402,
265651,
273119,
327539,
330037,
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
264476,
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
["Feitiço de Ataque"] = {
264429,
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
264477,
264522,
264526,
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
264511,
264512,
},
["[NOT USED] Ping Sethrin + Thrakne Guardians"] = {
264518,
},
["Serpente Decepante"] = {
264520,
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
264531,
},
["Tentáculos Rastejantes"] = {
264528,
264530,
264552,
268165,
268166,
268168,
329707,
329709,
329710,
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
264551,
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
264560,
264703,
264714,
264773,
266920,
268194,
268196,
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
["Explosão do Clarão de Fogo"] = {
264598,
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
["Glóbulo Definhante"] = {
264655,
},
["Marés Esmagadoras"] = {
264657,
264658,
1287508,
1287513,
1287520,
1287522,
1287552,
},
["Navios Entram na Masmorra"] = {
264659,
},
["Bandagens Pútridas"] = {
264660,
264661,
},
["Sede do Predador"] = {
264663,
284301,
1213511,
1215617,
1220714,
},
["Evocar Pique"] = {
264664,
264784,
283298,
},
["Coração do Bosque"] = {
264665,
264666,
},
["Círculo da Vida"] = {
264668,
387228,
},
["Mandíbulas Fétidas"] = {
264669,
264670,
},
["Don't Fixate Me Aura"] = {
264671,
},
["Arcanismo Ancestral"] = {
264672,
264673,
304048,
},
["Início de Cena do Cliente: Queda de Korthek"] = {
264674,
},
["Perscrutador do Fogo"] = {
264675,
264676,
},
["Justiça Desenfreada"] = {
264677,
264685,
264687,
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
264694,
264697,
264698,
264712,
268231,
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
264711,
264713,
},
["Armor Visual - Grunt - Rank 1"] = {
264720,
},
["Consumir Tudo"] = {
264730,
264734,
274105,
274106,
},
["Glaive Carregada"] = {
264736,
264745,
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
["Unguento Curativo do A.F.M.O.D."] = {
264754,
},
["Cortada"] = {
264755,
},
["Event - Inquisitors Charge"] = {
264758,
},
["Pergaminho de Guerra do Intelecto"] = {
264760,
264766,
},
["Pergaminho de Guerra do Brado de Batalha"] = {
264761,
264767,
},
["Passo Faiscante"] = {
264763,
264765,
267287,
},
["Pergaminho de Guerra da Fortitude"] = {
264764,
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
["Indumentária: Placas do Defensor Sha'tari"] = {
264826,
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
["Indumentária: Equipamento de Batalha dos Lobo do Gelo"] = {
264835,
},
["Talismã Vinculador"] = {
264836,
264860,
},
["Indumentária: Ornatos Cerimoniais de Karabor"] = {
264837,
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
["Cleanup Enraging Vapors"] = {
264873,
},
["Crow's Nest Scope (DND)"] = {
264876,
},
["Mira do Ninho do Corvo"] = {
264877,
264878,
264960,
264961,
264962,
},
["Construção de Horror Ósseo"] = {
264879,
},
["Morte Estática"] = {
264881,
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
["Ímã Coletor de Moedas"] = {
264894,
},
["Horror Ósseo"] = {
264895,
},
["Feição Horripilante"] = {
264896,
1255584,
},
["Muito Irritado"] = {
264897,
},
["Jump To Dest"] = {
264901,
},
["Águas Irrompentes"] = {
264903,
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
264914,
264915,
},
["Relâmpago Espiralado"] = {
264917,
},
["Socando"] = {
264918,
},
["Resgatado"] = {
264920,
},
["Mojo da Visão de Talanji"] = {
264922,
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
264954,
265061,
266470,
267019,
},
["Mira de Monelita da Diligência"] = {
264957,
264959,
264964,
264966,
264967,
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
287465,
287466,
287581,
},
["Machado de Guerra Abrasador"] = {
265000,
},
["Impacto dos Mares"] = {
265001,
},
["Consumir Serviçal"] = {
265002,
},
["Cajado da Floresta do Crepúsculo"] = {
265003,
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
["Arqué"] = {
265025,
},
["Armor Visual - Axe Thrower - Rank 1"] = {
265026,
},
["Fitolâmina"] = {
265027,
},
["Summon Taxi"] = {
265029,
},
["Armor Visual - Tauren Warrior - Rank 1"] = {
265033,
},
["Laminegra Rúnica"] = {
265034,
},
["Preparando Poção"] = {
265035,
265063,
},
["Garra do Sombramante"] = {
265036,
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
["Orbes Pustulentos"] = {
265045,
265047,
265049,
},
["Deslize Marítimo"] = {
265051,
},
["Designação de Líder de Bot"] = {
265053,
},
["Segurar Flores"] = {
265055,
},
["Crescente Sangrento"] = {
265057,
},
["Preparar Poção"] = {
265060,
265064,
},
["Talismã da Servidão"] = {
265062,
},
["Garratroz"] = {
265066,
},
["Ameaça Negra"] = {
265071,
},
["O Candiru"] = {
265072,
},
["Estripador Silitídeo"] = {
265073,
},
["Sussurros de Baixo"] = {
265077,
},
["Ferramenta de Desarme da Shoni"] = {
265078,
},
["Martelo da Tempestade do Cavalga-grifo"] = {
265079,
},
["Espada da Maestria de Linken"] = {
265082,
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
265115,
265120,
265121,
265122,
},
["Frost-Laced Ammunition (DND)"] = {
265094,
},
["Munição Revestida de Gelo"] = {
265095,
265096,
265100,
265101,
265102,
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
265112,
},
["Horde 02 Currency Turn-in Everything"] = {
265113,
},
["World PvP Currency"] = {
265114,
},
["Deslocador Temporal Instável"] = {
265116,
283914,
283915,
283916,
348479,
},
["RP Trigger"] = {
265118,
},
["Lâmina com Ponta Envenenada"] = {
265119,
1239237,
},
["Pillar FX"] = {
265123,
},
["Coin Missile 3"] = {
265125,
},
["Infecção Duradoura"] = {
265127,
281080,
},
["Vetor Ômega"] = {
265129,
265130,
265140,
265143,
267158,
267160,
267161,
267162,
267163,
267164,
267165,
267166,
267167,
267168,
267261,
276439,
277764,
277767,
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
["Modo de Investigação do Uolly"] = {
265141,
},
["Cosmetic - Mine Armed"] = {
265142,
},
["Impacto Invernal"] = {
265146,
396447,
},
["Espirais Constringentes"] = {
265150,
},
["A Desalmada"] = {
265152,
},
["Francesco Test - Aura"] = {
265156,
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
278467,
},
["Flechespeto"] = {
265174,
},
["Martelo Friosso"] = {
265176,
},
["Agonia Evolutiva"] = {
265178,
},
["Evocar Tirano Demoníaco"] = {
265187,
},
["Summon Shredder Reset Cooldown"] = {
265188,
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
["Usar Medicamento"] = {
265199,
},
["Dummy Aura: Large Fire"] = {
265200,
},
["Dummy Aura: Smoke Cloud"] = {
265201,
},
["Palavra Sagrada: Salvação"] = {
265202,
},
["Crédito de Abate da Muralha de Rocha"] = {
265203,
},
["Explosivos de Moxi"] = {
265204,
},
["Imunossupressão"] = {
265206,
},
["Stormwind Burning"] = {
265207,
},
["Gestar"] = {
265208,
265209,
265212,
265215,
266077,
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
265217,
277765,
321786,
321813,
321814,
321815,
436799,
436800,
440899,
440900,
450518,
452395,
453608,
453609,
},
["Evocar Alarmobô"] = {
265218,
265411,
},
["Poção Me Pega Aqui"] = {
265219,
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
["Martelo de Guerra de Platina Cintilante"] = {
265230,
},
["Rancatripa"] = {
265233,
},
["Espada de Hameya"] = {
265234,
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
["Quel'Serrar"] = {
265255,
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
["Espada do Velocista"] = {
265266,
},
["Visgo do Esgoto"] = {
265271,
},
["Impacto de Fogo Demoníaco"] = {
265279,
},
["Gêiser de Sangue"] = {
265281,
265370,
265928,
277438,
},
["Lâmina da Infinitude"] = {
265285,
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
["Vis'kag, o Sangrador Chamuscado"] = {
265310,
},
["Berserker"] = {
265311,
},
["Chapéu de Pirata Medonho"] = {
265313,
},
["Quel'Serrar Rebrilhante"] = {
265317,
},
["Quel'Serrar Lustrada"] = {
265327,
},
["Wrath of Azshara Object"] = {
265329,
},
["Lendo Ordens de Dispensa"] = {
265330,
},
["Vis'kag, o Dessangrador Temperado"] = {
265331,
},
["Focinhada"] = {
265337,
},
["Enxame de Diabretes"] = {
265339,
434474,
434476,
434479,
},
["Enterro Maculado"] = {
265342,
},
["Praga de Sapo"] = {
265352,
265354,
},
["Evocar K'thir"] = {
265355,
},
["Purificar Mácula da Terra Podre"] = {
265356,
},
["Trapaça Turbulenta"] = {
265358,
265360,
265361,
265363,
265369,
265402,
265437,
281473,
},
["Lambida Pestilenta"] = {
265364,
},
["Talho da Ruína"] = {
265365,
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
["8.0 Drustvar - Corlain - Summon Winston (Vehicle) - Blow Whistle - Audio"] = {
265380,
},
["Marching Death Trigger"] = {
265381,
},
["Prece do Loa: Regeneração"] = {
265382,
265647,
},
["Ventos do Inverno"] = {
265383,
355724,
355733,
355735,
357348,
359387,
359423,
359424,
359425,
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
265409,
265413,
292823,
292824,
},
["Rasgarruína de Mão Negra"] = {
265414,
292975,
},
["Serra Maldita do Mão Negra"] = {
265416,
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
292991,
},
["Salgueiro Gotejante"] = {
265420,
265421,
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
["Maldição Definhante"] = {
265433,
265468,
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
["Tintura de Poder Fracionado"] = {
265440,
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
["Encantador de Serpentes"] = {
265447,
},
["Permanent Feign Death On Spawn"] = {
265448,
},
["Clonar Criança"] = {
265453,
},
["Credit - Ring Looted"] = {
265457,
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
["Encantado com Raios"] = {
265475,
265480,
},
["Tintura Infinita do Combate Renovado"] = {
265476,
265477,
},
["Grande Repulsão"] = {
265481,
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
["Vapores de Raiva Cáusticos"] = {
265508,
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
265521,
},
["Forma de Raptor"] = {
265522,
271899,
283966,
285889,
},
["Evocar Totem de Dreno Espiritual"] = {
265523,
},
["Forma de Escornante"] = {
265527,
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
["Agouro Sombrio"] = {
265568,
265625,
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
["Salva de Bolhas"] = {
265582,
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
["Pintador de Alvo"] = {
265593,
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
["Rasante Serrilhado"] = {
265618,
},
["Fosso de Afogamento"] = {
265621,
265634,
265681,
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
["Mastigação Doentia"] = {
265642,
},
["Interação de Baú de Maokka"] = {
265643,
},
["Crédito de Abate: Peça ajuda a Pa'kul"] = {
265645,
},
["Vontade do Corruptor"] = {
265646,
},
["Frase Codificada"] = {
265652,
265756,
},
["Drenar Alvo"] = {
265653,
},
["Arfada de Negação"] = {
265654,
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
["Pacto do Corruptor"] = {
265662,
},
["Lá vem o faxineiro!"] = {
265671,
},
["Orb of Corruption Area Trigger"] = {
265672,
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
265680,
265682,
325836,
326574,
326629,
327100,
},
["Flag Quest and Add Rep"] = {
265692,
},
["Energia de Azerita"] = {
265701,
265702,
265703,
267276,
298757,
298758,
298759,
298761,
299677,
299678,
299679,
299680,
300061,
300062,
300063,
300064,
302923,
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
265734,
265744,
},
["Mod Scale 115%"] = {
265731,
},
["Montaria de Vorrik"] = {
265732,
},
["Pulso de Corrupção"] = {
265736,
265738,
265740,
429028,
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
265752,
267172,
279516,
279517,
280324,
280325,
282153,
282182,
283004,
287851,
287890,
288166,
288289,
288327,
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
265773,
290421,
1306736,
1312104,
},
["Aparência de Drenagem de Golias"] = {
265777,
265778,
265779,
},
["Rajada Serpentina"] = {
265781,
1296536,
1311987,
1311988,
},
["Presença de Azerita"] = {
265782,
288187,
},
["Destrancar Jaula Improvisada"] = {
265784,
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
267458,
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
267482,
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
267486,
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
["Golpe com Tocha"] = {
265889,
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
["Liberar Carga"] = {
265911,
1293475,
},
["Acumular Carga"] = {
265912,
1293464,
1310739,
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
["Criar Xirofômpila TCM"] = {
265935,
},
["Oferecer Peixe"] = {
265936,
},
["Chassi Reforçado com Monelita"] = {
265937,
},
["9.0 Blacksmithing - Crafted Reagent 05"] = {
265938,
},
["9.0 Blacksmithing - Crafted Reagent 06"] = {
265939,
},
["Calafrio Debilitante"] = {
265942,
},
["Credit - Flowers Placed"] = {
265944,
},
["Bandagens Ritualísticas"] = {
265946,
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
265954,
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
265974,
265975,
1290531,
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
1290367,
1290370,
1290378,
1290405,
1290442,
1291597,
1291598,
1291618,
1309413,
1309426,
1309488,
1309491,
},
["Galvanizar"] = {
265987,
1284525,
1284526,
1284527,
1284528,
1284529,
1284530,
1284532,
1284533,
1287199,
1287201,
1290862,
},
["Núcleo de Energia"] = {
265989,
313104,
313106,
313107,
},
["Esplendor"] = {
265991,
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
["Trovão Roubado"] = {
266000,
},
["Carregando..."] = {
266002,
},
["Espirrar Podridão"] = {
266004,
266006,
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
["Toque do Vodu"] = {
266018,
280926,
},
["Centelha Caótica"] = {
266022,
325427,
326386,
},
["Explosão de Visgo"] = {
266023,
321195,
321209,
321210,
},
["Cheiro Repugnante"] = {
266033,
},
["Hanging Corpse Visual"] = {
266038,
},
["Erupção de Esgoto"] = {
266039,
266043,
266044,
},
["Uivo Motivacional"] = {
266047,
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
["Espreitador das Tumbas"] = {
266058,
},
["Charged Bolt Protection Aura"] = {
266060,
},
["Repulsão Leve"] = {
266061,
352831,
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
["Evocar Sucata"] = {
266078,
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
["Sussurros Distrativos"] = {
266127,
},
["Regurgitar Sombras"] = {
266130,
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
["Rompendo os Grilhões"] = {
266160,
266300,
272393,
272396,
272398,
272399,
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
266181,
266184,
272829,
},
["Projéteis de Fogo Cruzado"] = {
266182,
266186,
284269,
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
1297311,
1300768,
1301203,
1301560,
},
["Frenesi Perverso"] = {
266209,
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
["Raio Enegrecido"] = {
266225,
270464,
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
["Raptor Excêntrico e Zumbificado"] = {
266229,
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
["Sinalizador Esquecido"] = {
266249,
},
["Energização Periódica"] = {
266255,
415092,
1233969,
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
411002,
411003,
1216044,
},
["Negative Area Trigger Visual"] = {
266262,
},
["Drust King Portal Visual"] = {
266263,
},
["Amplexo Perverso"] = {
266265,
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
["Lança-chamas Patenteado de Borraquilha"] = {
266310,
266313,
},
["Alma Esgotada"] = {
266316,
},
["Campo Voltaico"] = {
266318,
},
["Restringir"] = {
266319,
334533,
},
["Tocado pela Morte"] = {
266453,
282415,
},
["Arremessando Chamas"] = {
266455,
},
["Acquire Alchemist Phase Exclusion Aura"] = {
266456,
},
["Golpe Tocado pela Morte"] = {
266457,
},
["Acquire Alchemist Phase Exclusion Aura Cancel"] = {
266458,
},
["Absorção de Azerita"] = {
266461,
267655,
267656,
268340,
270330,
278126,
284976,
284977,
284978,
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
266475,
266478,
266482,
266485,
266489,
266724,
268202,
268203,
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
["Infusão: Intelecto"] = {
266488,
},
["Infusão: Fortitude"] = {
266490,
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
293300,
293366,
},
["Ashton spoken to Credit"] = {
266492,
},
["Pisadão"] = {
266495,
},
["Infusão: Sabedoria"] = {
266496,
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
["Consumir Carga"] = {
266512,
},
["Controlador Para-raios"] = {
266513,
},
["Ataque Coordenado"] = {
266779,
360952,
360969,
361735,
361736,
361738,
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
266921,
341451,
},
["Montaria Adolescente"] = {
266922,
},
["Galvanizado"] = {
266923,
},
["Albatroz Asa-salgada"] = {
266925,
},
["Sobrecarga de Eletrochoque"] = {
266927,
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
266936,
279955,
279956,
279958,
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
["Eletricidade Roubada"] = {
266945,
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
["Ampola de Cheiro"] = {
266966,
267232,
},
["Imbuído na Tempestade"] = {
266980,
},
["Evocar Escorno"] = {
266983,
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
266987,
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
["Power Bar Test"] = {
267021,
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
["Sussurros do Poder"] = {
267034,
267037,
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
267054,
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
["Evocar Filho do Caos"] = {
267065,
},
["Abrir Fenda Instável"] = {
267067,
},
["Heart of Azeroth Scene (DNT)"] = {
267070,
268798,
},
["Praga de G'huun"] = {
267080,
267103,
274723,
274725,
},
["Baralho de Marés"] = {
267081,
276135,
},
["Ir para Arena"] = {
267082,
},
["Baralho de Rajadas"] = {
267083,
276123,
},
["Minigame Failure Visual"] = {
267084,
},
["Baralho de Profundezas"] = {
267085,
276176,
},
["Baralho de Bloqueios"] = {
267087,
276202,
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
["Gorja Perversa"] = {
267170,
270569,
},
["Força Demoníaca"] = {
267171,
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
["Elementalzinho No Pote"] = {
267177,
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
["Barril Vermelho de Explosivos"] = {
267193,
272708,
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
267213,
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
267223,
267224,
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
["Muro de Terra"] = {
267256,
},
["Segurar Espólios"] = {
267263,
},
["Largar Espólios"] = {
267265,
},
["Kua'fon"] = {
267270,
301841,
},
["Sussurro de Jani"] = {
267272,
},
["Lobo Atroz Mag'har"] = {
267274,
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
["Erupção Abissal"] = {
267310,
267311,
},
["Poder do Caos"] = {
267312,
413106,
1241715,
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
["Dado Viciado - Maestria"] = {
267325,
267326,
},
["Dado Viciado - Aceleração"] = {
267327,
267329,
},
["Dado Viciado - Acerto Crítico"] = {
267330,
267331,
},
["Dados da Sorte do Arlão"] = {
267337,
274835,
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
["Ira de Vorrik"] = {
267349,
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
267360,
267425,
267442,
267444,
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
267375,
267379,
267399,
438980,
438997,
439003,
439005,
},
["Pedra de Regresso de Zuldazar"] = {
267381,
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
["Glândula de Veneno Nóxio"] = {
267402,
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
["Pilotar Mecanoide"] = {
267443,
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
["Crolusco de Batalha"] = {
267456,
272731,
},
["Waycrest Manor - Alliance Intro RP Part 01"] = {
267460,
},
["Luz do Protetor"] = {
267461,
},
["Erupção Putrescente"] = {
267462,
},
["Morte por Eletrocução"] = {
267463,
},
["Waycrest Manor - Alliance Intro RP Part 02"] = {
267469,
},
["Fagulhas Soltas"] = {
267473,
267483,
267484,
267493,
268598,
271297,
273233,
273234,
273235,
273240,
274564,
274568,
281428,
1225638,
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
["Sondagem de Zandalar"] = {
267490,
},
["Berserker Assist Teleport"] = {
267491,
},
["Impacto de Hidromel"] = {
267492,
267507,
},
["Direcionando"] = {
267497,
324798,
324800,
},
["Criação de Zandalar"] = {
267498,
},
["Cancel Elemental Aura"] = {
267502,
},
["Dar Arma"] = {
267503,
267577,
267594,
326069,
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
["Bênção da natureza"] = {
267530,
},
["Redemoinho de Lâminas"] = {
267531,
267533,
272374,
272377,
272397,
},
["Garras de Mel"] = {
267532,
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
["Enxame de Maribondos"] = {
267550,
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
["Disc Boss Phase One Token Dummy"] = {
267596,
},
["Waycrest Manor - Waycrests Defeated (Alliance)"] = {
267597,
},
["Disc Boss Default Token Dummy"] = {
267599,
},
["Disc Boss Phase Mythic  Token Dummy"] = {
267600,
},
["Sucesso de Conquista"] = {
267613,
270325,
333096,
1276229,
},
["Galho do Fortalecimento"] = {
267614,
},
["Visco Expulsivo"] = {
267616,
},
["Drenar Fluidos"] = {
267618,
334748,
334749,
338690,
},
["Teleporte: Silithus"] = {
267619,
269799,
453374,
},
["Vingança Divina"] = {
267620,
267621,
267975,
},
["AI Cast - Destroy Suppression Gate"] = {
267623,
},
["Destruir Portão de Supressão"] = {
267624,
},
["Surging Darkness Energy Bar"] = {
267625,
267629,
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
["Carapaça Salmourada"] = {
267634,
},
["Introdução de Nazmir Concluída"] = {
267635,
},
["Ritual da Tempestade"] = {
267636,
267640,
267644,
271037,
},
["Portal das Sombras - Visual"] = {
267638,
},
["Queimar Corrupção"] = {
267639,
1311956,
},
["Evocar Fissura Sombria"] = {
267641,
},
["Projéteis de Órgão"] = {
267643,
267646,
},
["Estilhaço Sombrio"] = {
267645,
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
["Morte de Fungimante"] = {
267654,
},
["Contágio Imundo"] = {
267657,
267659,
267660,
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
["Portal: Zuldazar"] = {
267663,
268778,
271204,
299895,
},
["Velocidade Vital"] = {
267665,
},
["Investida de Scarpa"] = {
267668,
267670,
},
["Transformar Projétil Cosmético"] = {
267669,
},
["Ventos da Guerra"] = {
267671,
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
267683,
270673,
270674,
283311,
},
["Fim da Conversa de Perseguição"] = {
267689,
},
["Escombros Gigantes"] = {
267690,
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
["Olhar de G'huun"] = {
267700,
275160,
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
273677,
},
["Alerta de Proteção Contra Longo Alcance"] = {
267760,
},
["Machado Medonho"] = {
267762,
},
["Descarga Ignóbil"] = {
267763,
},
["Ensinar Nodo de Transporte: Balsa - Estação Leste"] = {
267765,
},
["Cosmético Básico de Caos Salobre"] = {
267766,
},
["Ritual de Mumificação"] = {
267770,
267834,
},
["Reservas de Ferro"] = {
267773,
282551,
},
["Adicionar Temporizador de Nova Sombria"] = {
267776,
267777,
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
["Golpe Descontaminante"] = {
267787,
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
["Disparo Ígneo"] = {
267796,
},
["Alerta de Autodestruição"] = {
267804,
},
["Bot AI Regroup Advert"] = {
267808,
},
["Cosmetic Dark Etching"] = {
267811,
267812,
},
["Hospedeiro de Sangue"] = {
267813,
268099,
268103,
},
["Ocupante da 1ª Sala"] = {
267814,
},
["Propósito Sombrio"] = {
267815,
267816,
268074,
269507,
},
["Ocupante da 2ª Sala"] = {
267817,
},
["Impacto Cortante"] = {
267818,
},
["Ocupante da 3ª Sala"] = {
267819,
},
["Canção de Nahjeen"] = {
267822,
},
["Ferida Azerítica"] = {
267823,
285629,
},
["Escoriar Alma"] = {
267824,
},
["Cosmetic - WAHang01 (With Shackles) Breakable"] = {
267827,
},
["Garrafa de Zauljin"] = {
267828,
},
["Bênção da Tormenta"] = {
267830,
},
["Definir Mapa da Pedra-chave: Bosque Corenegro"] = {
267835,
1237297,
},
["Repulsão da Caverna"] = {
267837,
},
["Marcar Como Mau"] = {
267843,
},
["Definir Mapa da Pedra-chave: Castelo Corvo Negro"] = {
267846,
},
["Definir Mapa da Pedra-chave: Catedral da Noite Eterna"] = {
267847,
},
["Definir Mapa da Pedra-chave: Pátio das Estrelas"] = {
267848,
},
["Definir Mapa da Pedra-chave: Olho de Azshara"] = {
267849,
},
["Definir Mapa da Pedra-chave: Salões da Bravura"] = {
267850,
},
["Definir Mapa da Pedra-chave: Gorja das Almas"] = {
267851,
},
["Definir Mapa da Pedra-chave: Karazhan Inferior"] = {
267852,
},
["Definir Mapa da Pedra-chave: Karazhan Superior"] = {
267853,
},
["Definir Mapa da Pedra-chave: Sede do Triunvirato"] = {
267854,
},
["Definir Mapa da Pedra-chave: O Arcâneo"] = {
267855,
},
["Definir Mapa da Pedra-chave: Câmara das Guardiãs"] = {
267856,
},
["Definir Nível da Pedra-chave: 15"] = {
267857,
},
["Definir Nível da Pedra-chave: 16"] = {
267858,
},
["Definir Nível da Pedra-chave: 17"] = {
267860,
},
["Definir Nível da Pedra-chave: 18"] = {
267861,
},
["Definir Nível da Pedra-chave: 19"] = {
267862,
},
["Definir Nível da Pedra-chave: 20"] = {
267863,
},
["Definir Nível da Pedra-chave: 21"] = {
267864,
},
["Definir Nível da Pedra-chave: 22"] = {
267865,
},
["Definir Nível da Pedra-chave: 23"] = {
267866,
},
["Definir Nível da Pedra-chave: 24"] = {
267867,
},
["Definir Nível da Pedra-chave: 25"] = {
267868,
},
["Definir Nível da Pedra-chave: 26"] = {
267869,
},
["Definir Nível da Pedra-chave: 27"] = {
267870,
},
["Definir Nível da Pedra-chave: 28"] = {
267871,
},
["Definir Nível da Pedra-chave: 29"] = {
267872,
},
["Definir Nível da Pedra-chave: 30"] = {
267873,
},
["Capacete Resgatado"] = {
267876,
},
["Portal: Boralus"] = {
267877,
268969,
281400,
288621,
299651,
},
["Atador de Feridas"] = {
267880,
269085,
270677,
},
["Recomposição Concentrada"] = {
267882,
272258,
272260,
372354,
372355,
},
["Salvador"] = {
267883,
269108,
270679,
441149,
441150,
441151,
},
["Calafrio Revigorante"] = {
267884,
272275,
272276,
272428,
272436,
},
["Recuperação Efêmera"] = {
267886,
272570,
272572,
289362,
},
["Proteção de Rapidez"] = {
267888,
267890,
267891,
267902,
},
["Presságios Abençoados"] = {
267889,
271818,
271843,
280052,
},
["Crescimento Sinergético"] = {
267892,
272089,
272090,
272091,
272092,
272093,
272094,
272095,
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
267904,
267905,
267952,
268186,
272001,
272002,
},
["Zombie Appear (DNT)"] = {
267906,
267908,
267909,
267910,
},
["Coração de Azeroth"] = {
267913,
268338,
271170,
271184,
271378,
275824,
275825,
275828,
277253,
277282,
277286,
277287,
277293,
277336,
277384,
277412,
277413,
277419,
277442,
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
301991,
302869,
302908,
305260,
305270,
311981,
471443,
1264161,
1264163,
},
["Sifonar Tintáculo"] = {
267917,
267918,
},
["Guardião Eterno"] = {
267922,
267923,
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
["Proteções Defensivas"] = {
267931,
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
["Aura Protetora"] = {
267981,
},
["Olhar Protetor"] = {
267982,
},
["Evocar Príncipe Malquezaar"] = {
267986,
},
["Evocar Sátiro Illidari"] = {
267987,
},
["Evocar Cão Infernal Cruel"] = {
267988,
},
["Evocar Olhos de Gul'dan"] = {
267989,
},
["Evocar Terror do Caos"] = {
267991,
},
["Evocar Bile de Flagelo"] = {
267992,
},
["Evocar Cão das Trevas"] = {
267996,
},
["Dissolução do Portal Etéreo"] = {
268002,
272443,
281311,
},
["Encanto de Serpente"] = {
268008,
},
["Reservas de Ferro - Pode Coletar"] = {
268026,
},
["Correnteza da Recomposição"] = {
268030,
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
["Vagens de Esporos Duradouras"] = {
268035,
268062,
268068,
278708,
},
["Acrescentar Afixo de Pedra-chave: Tirânica"] = {
268036,
},
["Acrescentar Afixo de Pedra-chave: Fortificada"] = {
268037,
},
["Acrescentar Afixo de Pedra-chave: Apinhada"] = {
268038,
},
["Acrescentar Afixo de Pedra-chave: Vulcânica"] = {
268039,
},
["Acrescentar Afixo de Pedra-chave: Arisca"] = {
268040,
},
["Acrescentar Afixo de Pedra-chave: Enraivecedora"] = {
268041,
},
["Acrescentar Afixo de Pedra-chave: Necrótica"] = {
268042,
},
["Almas Ardentes"] = {
268045,
268047,
},
["Acrescentar Afixo de Pedra-chave: Encorajadora"] = {
268049,
},
["Âncora da Vinculação"] = {
268050,
268059,
},
["Acrescentar Afixo de Pedra-chave: Atroz"] = {
268051,
},
["Acrescentar Afixo de Pedra-chave: Sanguínea"] = {
268052,
},
["Acrescentar Afixo de Pedra-chave: Estremecedora"] = {
268053,
},
["Acrescentar Afixo de Pedra-chave: Explosiva"] = {
268055,
},
["Acrescentar Afixo de Pedra-chave: Estilhaçante"] = {
268056,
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
["Manutenção do Espírito de Torga"] = {
268069,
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
268095,
269051,
269057,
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
["X-PL0540"] = {
268128,
268282,
},
["Jaka'Cola Refrescante"] = {
268129,
268130,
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
["Tentáculos da Corrupção"] = {
268174,
},
["Aniquilador do Caos"] = {
268175,
},
["Carry Statue (Mogu Golden)"] = {
268179,
},
["Proteção de Rapidez Menor"] = {
268183,
268184,
},
["Espumante Gelado"] = {
268185,
280604,
1214776,
},
["Craca Salmoura"] = {
268191,
},
["Ritual do Vento"] = {
268195,
274440,
297981,
298006,
},
["Cascata de Salmoura"] = {
268197,
},
["Corrupção Viscosa"] = {
268198,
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
268209,
268369,
268370,
268371,
},
["Proteção de Reforço Menor"] = {
268211,
268212,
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
["Choque Eletrizante"] = {
268233,
},
["Explosão de Bile"] = {
268234,
},
["Morcego Mensageiro de Nazmani"] = {
268235,
268410,
},
["Tempestade Quebra-barco"] = {
268236,
268239,
268242,
},
["Imediato Jamboya"] = {
268241,
},
["Feixe Defensivo de Uldir"] = {
268245,
268253,
269827,
274921,
275228,
275432,
275441,
275445,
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
406687,
406691,
407035,
411605,
411606,
1280946,
1280949,
},
["Evocar Cria de G'huun"] = {
268262,
268266,
268268,
271813,
},
["Ferida Azerítica Grande"] = {
268267,
},
["Corda Arruinadora"] = {
268271,
268278,
},
["Wracking Bolt Ping"] = {
268272,
},
["Esmagamento Profundo"] = {
268273,
268276,
268279,
},
["Jogar Comida Podre"] = {
268274,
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
268308,
},
["Escuridão Interminável"] = {
268309,
},
["Bênção do Chamatormenta"] = {
268311,
268314,
281651,
},
["Disfarce Cambiante"] = {
268312,
274305,
},
["Devoração de Raptor"] = {
268313,
},
["Estouro de Mel"] = {
268316,
},
["Rasgar Mente"] = {
268317,
},
["Toque dos Afogados"] = {
268322,
312537,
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
["Estase Cristalino"] = {
268343,
},
["Supressão de Azerita"] = {
268345,
},
["Retirada às Pressas"] = {
268346,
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
["Carga de Mineração"] = {
268361,
268362,
268363,
268364,
268365,
280454,
418807,
418808,
},
["Voando?"] = {
268372,
},
["Voar é Difícil"] = {
268374,
},
["Detectar Pensamentos"] = {
268375,
},
["Dark Young Summon Cosmetics"] = {
268381,
},
["Tentacle  Summon Cosmetics"] = {
268382,
},
["Ping Dread Captain"] = {
268383,
},
["Abandon Quest: Out Like Flynn"] = {
268384,
},
["Resquícios Contagiosos"] = {
268385,
268387,
},
["Ativar Extrator"] = {
268389,
285835,
285853,
},
["Cleanup Water Bucket"] = {
268390,
},
["Ataque Mental"] = {
268391,
296537,
},
["Pesca na Areia"] = {
268395,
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
["Coração de Elemental Ressonante"] = {
268441,
},
["Range Check Prevention"] = {
268442,
},
["Salva Medonha"] = {
268443,
268927,
268928,
268933,
268940,
268944,
273557,
273558,
273560,
273561,
273660,
273661,
273662,
273663,
279568,
281393,
324417,
339162,
},
["Protocolo de Reparos Emergenciais"] = {
268444,
1214708,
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
268486,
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
["Poção Volátil"] = {
268494,
284059,
},
["Picareta"] = {
268499,
277865,
},
["Peçonha da Víbora"] = {
268501,
268552,
},
["Semente-tempesta do Ancião"] = {
268503,
273936,
},
["Hora do Chá!"] = {
268504,
},
["Sininhos da Ventania"] = {
268506,
268518,
},
["Barganha por Poder"] = {
268507,
268519,
},
["Relíquia dos Criadores"] = {
268508,
268520,
},
["Mergulho na Lama"] = {
268509,
268526,
},
["Melodia da Sereia"] = {
268512,
268528,
},
["Funcionário Público"] = {
268514,
},
["Esporo Medonho"] = {
268516,
268524,
},
["Intimidador Troll"] = {
268521,
},
["Alguim do Primevista"] = {
268522,
325687,
},
["Barreira de Som"] = {
268531,
268532,
314323,
314332,
314384,
},
["Necessidades Supridas"] = {
268533,
268534,
},
["Melhor do Show"] = {
268535,
268536,
},
["Raio Engarrafado"] = {
268544,
},
["Exposição"] = {
268546,
268547,
347142,
},
["Orgulho do Grifo"] = {
268550,
},
["Cilindro de Óleo Vivo"] = {
268553,
268554,
},
["Pote de Mel Luminoso"] = {
268557,
268558,
},
["Contas de Oração de Rikal"] = {
268566,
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
268595,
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
434028,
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
268603,
},
["Catalisador Goblínico"] = {
268607,
},
["PH Crit Buff - Nazmir"] = {
268608,
},
["Manipulador de Potência"] = {
268609,
268610,
},
["Veneno Presabílica"] = {
268611,
},
["Maldição do Bicho-do-sono"] = {
268612,
},
["Onda de Vodu"] = {
268616,
268617,
},
["Ferido Gravemente"] = {
268618,
},
["Frenesi de Dimetrodonte"] = {
268619,
268620,
},
["PH Verse Buff - Zuldazar"] = {
268621,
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
268662,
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
417648,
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
["Tremor Furioso"] = {
268702,
268704,
},
["Trigger Dive Bomb"] = {
268711,
},
["Bolsa de Bombas"] = {
268712,
268713,
271171,
},
["Andar no Barco de Jamboya"] = {
268716,
268881,
},
["NOT USED"] = {
268719,
272714,
276704,
276706,
306207,
319936,
319939,
323410,
325023,
327888,
327890,
327892,
327894,
330020,
330061,
330074,
332167,
333908,
339972,
340112,
340116,
423037,
438768,
460616,
},
["Barco de Jamboya"] = {
268720,
},
["Seat 1 Jamboya's Boat"] = {
268726,
268729,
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
["Morto à Vista"] = {
268756,
268758,
268769,
},
["Conversation: Enter Harbormaster's Office"] = {
268759,
},
["_JKL - Spawn Spell Test"] = {
268760,
},
["Torrente Rodopiante"] = {
268768,
268779,
},
["Saltar do Navio"] = {
268770,
},
["Luneta da Terrível Capitã"] = {
268771,
},
["Despawn Victoria & Taelia"] = {
268773,
},
["Munição Instável"] = {
268774,
268963,
268976,
268986,
268995,
269015,
},
["Armadura de Batalha Amani"] = {
268776,
},
["Portal: Salão da Comunhão"] = {
268780,
},
["Retirando"] = {
268782,
},
["Ejetar Capitão do Navio"] = {
268784,
},
["Transmutar: Inimigo em Gosma"] = {
268791,
268797,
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
268810,
408788,
409876,
},
["Drustvar Dungeon WQ Controller"] = {
268814,
},
["Sangue Rico em Azerita"] = {
268815,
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
["Sangue dos Meus Inimigos"] = {
268828,
268836,
},
["Waycrest Manor - WQ Conversation 01 (Horde)"] = {
268829,
},
["Coletando Leite"] = {
268830,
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
268852,
268854,
268855,
268856,
268878,
268879,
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
268873,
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
["Canhão de Força"] = {
268865,
268872,
},
["Waycrest Manor - WQ Conversation 02 Outro (Alliance)"] = {
268866,
},
["Interruptor"] = {
268867,
299945,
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
["Mente Estimulada"] = {
268880,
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
268894,
268895,
268897,
},
["Pacote de Marie Coletado"] = {
268889,
},
["Navegação Primorosa"] = {
268898,
268899,
268900,
268901,
268902,
268903,
},
["Navegação Mortal"] = {
268904,
268905,
268906,
268907,
268908,
268909,
},
["Navegação Impávida"] = {
268910,
268911,
268912,
268913,
268914,
268915,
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
390826,
392087,
392088,
435454,
435455,
435461,
435510,
435511,
435512,
435729,
435731,
435733,
435757,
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
["_BUG - Revert Across Schemas With Clobber"] = {
268964,
},
["Rede de Linho Borrifado pela Maré"] = {
268965,
268982,
},
["Rede do Mar Profundo Enganchada"] = {
268966,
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
268980,
269060,
269084,
},
["Sequência de Canhão"] = {
268981,
286326,
286387,
},
["Poção de Carnificação"] = {
268985,
},
["Entrada do Acampamento Ventadoiro"] = {
268992,
},
["Esqueletos Juntam-se ao Vulpera"] = {
268997,
},
["Alma Avivada"] = {
268998,
},
["Galho de Fogaréu"] = {
268999,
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
["Produção de Multidão Elétrica"] = {
269009,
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
269021,
269094,
269095,
269097,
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
269053,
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
269062,
269064,
},
["Pergaminho de Desbloqueio"] = {
269063,
269065,
280493,
},
["Múmia Coberta de Ouro"] = {
269066,
},
["Bomba de Mojo de Bum-samdi"] = {
269068,
269069,
},
["Múmia Espiritual"] = {
269071,
269075,
},
["Ira de Viq'Goth"] = {
269073,
277527,
277528,
277529,
277534,
277535,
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
["Caos Explosivo"] = {
269104,
314612,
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
["Escudo de Plasma Miniaturizado"] = {
269120,
},
["Cosmetic Beguiled"] = {
269121,
},
["Encantamento de Escudo de Plasma Miniaturizado - Cinto"] = {
269123,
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
269131,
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
269322,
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
269486,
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
["Musgo-estrela Fumegante"] = {
269229,
271196,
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
["Imbuir em Raios"] = {
269234,
269237,
},
["Remando (Direita)"] = {
269236,
269240,
},
["Render-se ao Caos"] = {
269242,
1261423,
1261442,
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
["Discípulo de Vol'zith"] = {
269289,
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
269313,
269314,
269315,
},
["Cavalo"] = {
269316,
},
["Evocar Lobo de Montaria"] = {
269317,
},
["Coberto de Óleo"] = {
269319,
292860,
294025,
346523,
467848,
},
["Voar ao Altar da Podridão"] = {
269323,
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
["Cusparada Solvente"] = {
269340,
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
["Morte por Sopro Ácido"] = {
269359,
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
["Rugido Mortal"] = {
269369,
334708,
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
["Coberto de Chamas"] = {
269397,
390914,
},
["Carregando Banquete"] = {
269398,
},
["Portal Bocejante"] = {
269399,
269419,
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
["Expurgar Corrompido"] = {
269418,
},
["Manoplas de Placa do Combatente Honorável"] = {
269421,
269422,
269423,
},
["Botas de Placa do Combatente Honorável"] = {
269424,
269425,
269426,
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
269440,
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
269446,
269447,
},
["Tranco de Grifo"] = {
269445,
},
["Cinta de Placa do Combatente Honorável"] = {
269448,
269449,
269450,
},
["Guarda-braços de Placa do Combatente Honorável"] = {
269451,
269452,
269453,
},
["Coletar Matriz de Poder"] = {
269455,
},
["Escudo do Combatente Honorável"] = {
269458,
269459,
269460,
},
["Alfanje do Combatente Honorável"] = {
269464,
269465,
269466,
},
["Quebra-deque do Combatente Honorável"] = {
269470,
269471,
269472,
},
["Estoque do Combatente Honorável"] = {
269476,
269477,
269478,
},
["Arma de Haste do Combatente Honorável"] = {
269479,
269480,
269481,
},
["Apanhador de Asinheira"] = {
269482,
277376,
277396,
277402,
277433,
278562,
},
["Lar"] = {
269483,
},
["Polimorfia: Planta"] = {
269485,
271013,
},
["Impulso Bruto"] = {
269491,
},
["Canhão Destruído"] = {
269494,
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
269517,
269518,
},
["Manoplas de Couro do Combatente Honorável"] = {
269519,
269520,
269521,
},
["Perneiras de Couro do Combatente Honorável"] = {
269522,
269523,
269524,
},
["Cinta de Couro do Combatente Honorável"] = {
269525,
269526,
269527,
},
["Guarda-braços de Couro do Combatente Honorável"] = {
269528,
269529,
269530,
},
["Botinas de Malha do Combatente Honorável"] = {
269531,
269532,
269533,
},
["Manoplas de Malha do Combatente Honorável"] = {
269534,
269535,
269536,
},
["Perneiras de Malha do Combatente Honorável"] = {
269537,
269538,
269539,
},
["Cinta de Malha do Combatente Honorável"] = {
269540,
269541,
269542,
},
["Guarda-braços de Malha do Combatente Honorável"] = {
269543,
269544,
269545,
},
["Arco do Combatente Honorável"] = {
269552,
269553,
269554,
},
["Tormento da Tormenta"] = {
269555,
},
["Agradecimento"] = {
269557,
},
["Magilinha Penosa"] = {
269558,
279184,
},
["Magilinha Discreta"] = {
269559,
279183,
},
["Explosão de Mina Terrestre"] = {
269560,
278944,
306209,
313667,
390578,
},
["Braceletes da Sina"] = {
269561,
270649,
270650,
},
["Teleporte para Gorak Tul"] = {
269562,
},
["Porcentagens de Vida de Dazar"] = {
269563,
},
["Triciclo de Guerra"] = {
269564,
269868,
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
269590,
269594,
270647,
},
["Manto de Cetim do Combatente Honorável"] = {
269596,
269597,
269598,
},
["Botas de Cetim do Combatente Honorável"] = {
269599,
269600,
269601,
},
["Meias-luvas de Cetim do Combatente Honorável"] = {
269602,
269603,
269604,
},
["Calças de Cetim do Combatente Honorável"] = {
269605,
269606,
269607,
},
["Cinto de Cetim do Combatente Honorável"] = {
269608,
269609,
269610,
},
["Braçadeiras de Cetim do Combatente Honorável"] = {
269611,
269612,
269613,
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
269621,
269622,
270639,
},
["Impacto de Azerita"] = {
269630,
269631,
272032,
272033,
272343,
272735,
272736,
274734,
281441,
281442,
281451,
281458,
281459,
282694,
283211,
283362,
283363,
283367,
283384,
283405,
298207,
},
["Evocar Irmão Pique"] = {
269633,
272446,
},
["Polimorfia Pervertida"] = {
269643,
269645,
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
269677,
270539,
348145,
353375,
353417,
353418,
353419,
353504,
353510,
353519,
443921,
444045,
451378,
1233984,
1233986,
},
["Azerite - Poor Loot"] = {
269685,
},
["Player Force Cast - Azerite Poor Loot"] = {
269687,
270333,
},
["Servo Mental"] = {
269691,
273401,
},
["Elo Fatal"] = {
269692,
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
269705,
281046,
281047,
},
["Tempestade de Pedras"] = {
269706,
269711,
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
269716,
269719,
},
["PH Crit Buff - Zuldazar 2"] = {
269717,
269718,
},
["Abotocador do Combatente Honorável"] = {
269724,
269725,
269726,
},
["Destruidor de Tempestaço do Combatente Honorável"] = {
269727,
269728,
269729,
},
["Teleporte para Drustvar"] = {
269730,
},
["Cajado Intuitivo do Combatente Honorável"] = {
269734,
269735,
269736,
},
["Predador Alfa"] = {
269737,
},
["Event - Spawn Villagers"] = {
269738,
},
["Receptáculo Cinzelado do Combatente Honorável"] = {
269740,
269741,
269742,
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
269768,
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
["Injeção Infestante"] = {
269780,
},
["Energia de Jakamita"] = {
269783,
},
["Onda de Sangue"] = {
269796,
274040,
274050,
274206,
345397,
384361,
384362,
462268,
1225117,
1225146,
1225156,
1226527,
1254826,
},
["Olhar Perfurador de Almas"] = {
269797,
269798,
278665,
278795,
},
["Estímulo Pestilento"] = {
269800,
},
["Maçarico Bico de Areia Oleoso"] = {
269801,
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
446405,
446406,
454199,
1258406,
},
["Sair da Fila de Lordaeron"] = {
269807,
},
["Portal: Cerco de Lordaeron"] = {
269811,
},
["Wicker Army Client Scene Aura"] = {
269812,
},
["Cancel Grip Checker"] = {
269814,
},
["Bolha de Tartaruga"] = {
269815,
270826,
},
["Azerite Empowerment - Finish"] = {
269818,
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
["Poção Impactante"] = {
269825,
},
["Conversation: Nisha's Bargain"] = {
269826,
},
["Teleporte: Thalyssra"] = {
269829,
276290,
},
["Lodo Tóxico"] = {
269831,
458835,
},
["Esqueleto da Explosão de Sombras"] = {
269832,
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
303187,
303189,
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
["Modify Keystone: Time Trial 3"] = {
269873,
},
["Modify Keystone: Time Trial 2"] = {
269874,
},
["Modify Keystone: Time Trial 1"] = {
269875,
},
["Definir Mapa da Pedra-chave: Covil de Neltharion"] = {
269876,
},
["Azerite Empowerment - Finish, Cosmetic Only"] = {
269877,
},
["Esporos Frígidos"] = {
269878,
269881,
269892,
},
["Golpe Subjugante"] = {
269882,
274511,
},
["Poder Liberto de Zem'lan"] = {
269883,
269884,
},
["Agressividade Residual"] = {
269885,
269886,
},
["Tempo de Ebulição"] = {
269887,
269888,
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
["Feixe de Polimorfia"] = {
269903,
},
["Uno com o Mar"] = {
269904,
271584,
},
["Zul Trash Event State"] = {
269905,
},
["Florescer Fúngico"] = {
269906,
287543,
287545,
287546,
287549,
317501,
317502,
320156,
320164,
320254,
339935,
415250,
415251,
415297,
415368,
415369,
1221637,
1222473,
1271870,
},
["Cogumelo em Decomposição"] = {
269909,
269913,
269915,
},
["Pisantes Congelados"] = {
269910,
269912,
},
["Beber Leite Morno"] = {
269920,
270466,
},
["Deslocamento Vertical"] = {
269925,
276722,
},
["Defesa Vigilante"] = {
269928,
1257546,
},
["Desordem da MADRE"] = {
269929,
280982,
},
["Evocar Elemental de Chamatroz"] = {
269930,
},
["Talho de Rajada"] = {
269931,
269932,
1296541,
},
["Brennadam Square Phasing"] = {
269933,
},
["Vínculo da Sombra"] = {
269935,
273432,
},
["Chamatroz"] = {
269939,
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
["Disfarce do Horror"] = {
269957,
273433,
},
["Hut A Credit"] = {
269959,
},
["Hut B Credit"] = {
269961,
},
["Hut C Credit"] = {
269962,
},
["Hut D Credit"] = {
269963,
},
["Hut E Credit"] = {
269964,
},
["Poço do Desespero"] = {
269965,
273434,
276031,
},
["Montar Telescópio"] = {
269971,
},
["Salva de Bagata"] = {
269972,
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
["Caule de Talo-marinho"] = {
270011,
},
["Barragem Defensiva"] = {
270012,
282755,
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
270015,
270018,
},
["Inibidores Soltos"] = {
270016,
},
["Golpe Impingidor"] = {
270017,
},
["Bomba de Farinha"] = {
270020,
},
["Pulso Psiônico"] = {
270024,
426905,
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
345063,
345937,
346840,
347165,
347166,
347211,
347212,
347260,
347263,
347599,
385988,
},
["AI Cast - Give Shield"] = {
270055,
},
["Aprimoramento Escoriado"] = {
270058,
317065,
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
["Esporo Putrefato"] = {
270108,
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
["Impacto Plúmbico"] = {
270125,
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
["Crescimento Medonho"] = {
270148,
},
["Door FX"] = {
270154,
},
["Coração Definhante"] = {
270157,
272468,
},
["Pilar de Alma"] = {
270158,
270159,
},
["Soltar Ratos"] = {
270163,
},
["The Siren's Call: Teleport 1"] = {
270164,
},
["Evocar Garoupa Voraz"] = {
270172,
},
["Impacto Umbrático"] = {
270173,
316578,
334917,
334918,
334921,
340519,
340524,
340526,
340527,
340750,
},
["O Chamado da Sirena: Reproduzir Cena"] = {
270175,
280060,
},
["Teleporte de Chegada de Magni"] = {
270180,
},
["Ignitor de Fogo"] = {
270188,
},
["Cem Golpes"] = {
270190,
270191,
},
["Portal Effect: Silithus"] = {
270192,
278490,
},
["Portal: Silithus"] = {
270193,
305296,
},
["Erupção de Borrasca"] = {
270194,
},
["Totem de Bolhas"] = {
270195,
270366,
297723,
297742,
297902,
},
["Braceletes Elementais"] = {
270196,
297713,
},
["Minipropulsor GG-118"] = {
270198,
296420,
296426,
},
["Força Eólica"] = {
270203,
},
["Miniaturizador"] = {
270209,
428792,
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
270229,
319356,
375603,
1235621,
},
["Comunicação de Magni"] = {
270230,
},
["Proteção Sórdida"] = {
270235,
270236,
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
270289,
},
["Solo Empesteado"] = {
270286,
270287,
},
["Efeitos de Chão da Bruxa"] = {
270291,
},
["Golpe Purificador"] = {
270293,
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
["Projétil de Azerita"] = {
270313,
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
270323,
270327,
270329,
270332,
271015,
},
["Devorador de Cobras"] = {
270324,
1287653,
1287677,
1287680,
1287681,
},
["Lingering Azerite Credit"] = {
270328,
},
["Hemorragia Interna"] = {
270343,
381627,
381628,
459444,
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
["Choque de Mordida-de-akunda"] = {
270357,
},
["Ataque Distanciador"] = {
270358,
270359,
},
["Mover Perfuratriz"] = {
270364,
},
["Força Calcinante"] = {
270367,
},
["Pizza de Abacaxi"] = {
270372,
},
["Moedor Goblínico"] = {
270375,
270376,
},
["Golpe Divisor"] = {
270378,
307577,
316859,
372158,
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
270387,
270390,
297224,
297227,
297259,
},
["Summon Ai'twen, Reset"] = {
270391,
},
["Play RTC: SSC"] = {
270393,
},
["Cardopomo"] = {
270394,
270395,
},
["Prisoner Wagon Visual"] = {
270396,
},
["Águas Espirituais"] = {
270397,
270398,
297862,
297873,
297903,
},
["Raízes Libertas"] = {
270399,
297595,
},
["Ampola de Âmbar"] = {
270402,
270403,
},
["Folhas Laminadas"] = {
270404,
},
["Espelho Negro"] = {
270413,
291394,
291400,
},
["Espelho Arcano"] = {
270417,
},
["Granada de Fogo"] = {
270418,
270423,
},
["Atirar Pedra"] = {
270419,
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
270429,
297169,
},
["Mistura Explosiva"] = {
270439,
271844,
},
["Winter's Kiss - Quest Kill Credit"] = {
270441,
},
["Mistura Nutritiva"] = {
270442,
277288,
},
["Mordida Corruptora"] = {
270443,
270454,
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
["Descarga de Plasma"] = {
270449,
271222,
271224,
271225,
278887,
278888,
278889,
},
["Cutilada Medonha"] = {
270451,
278935,
},
["Canalização de Bruxa Velha Omni"] = {
270452,
},
["Estocada Dilacerante"] = {
270458,
},
["Erupção de Pedra"] = {
270460,
273772,
273773,
273774,
369368,
377394,
387045,
},
["Força Sísmica"] = {
270461,
375011,
375015,
378053,
378058,
},
["Presas da Geada"] = {
270465,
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
270476,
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
1215038,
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
["Peixe Morto"] = {
270491,
},
["Beijo-do-inverno - Trocar"] = {
270512,
},
["Efusão de Azerita"] = {
270513,
302799,
302800,
},
["Revolta Sísmica"] = {
270514,
334338,
334498,
334500,
337595,
342569,
460364,
},
["Barragem de Azerita"] = {
270515,
271707,
271933,
271934,
456896,
456897,
456977,
457044,
},
["Início de Missão"] = {
270517,
277228,
277455,
277684,
277998,
278264,
278481,
278945,
279019,
279026,
279179,
279248,
279267,
279477,
279521,
280217,
286356,
286414,
286670,
286757,
287033,
287115,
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
["Fenoceronte de Guerra Cruel"] = {
270560,
},
["Evocar Carneiro da Forja Sombria"] = {
270562,
},
["Emersão de Tentáculo"] = {
270563,
308349,
316347,
316348,
},
["Evocar Carneiro de Albaforja"] = {
270564,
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
["Congelamento do Beijo-do-inverno"] = {
270577,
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
280710,
280712,
280713,
},
["Plantar Broto de Mordida-de-akunda"] = {
270585,
},
["Tempo Restante para Defender"] = {
270587,
},
["Lamento Caótico"] = {
270589,
},
["Racha-casco"] = {
270590,
},
["Descarga Pestilenta"] = {
270593,
444414,
},
["Folhas Espinhentas"] = {
270594,
},
["Presas Escurecidas"] = {
270597,
305469,
},
["Gorja Tóxica"] = {
270598,
270600,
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
["Ceifa da Morte"] = {
270609,
},
["Toki Talk Intro"] = {
270612,
},
["Rastro da Tempestade"] = {
270616,
289354,
},
["Impacto Psiônico"] = {
270620,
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
270644,
270645,
270646,
},
["Equipamento Metade dos Equipamentos de Ai'twen"] = {
270664,
},
["Surra Arcana"] = {
270669,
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
["Aparecimento de Espírito Trólico Amigável"] = {
270691,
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
270704,
270718,
},
["Onda Congelada"] = {
270705,
288504,
},
["Clear Auras"] = {
270706,
271954,
},
["Exército de Almas Vinculadas"] = {
270707,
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
["Orbe Sombrio"] = {
270720,
302512,
302517,
302521,
302524,
302592,
302594,
429937,
1222895,
1222896,
1238920,
},
["Teleporte para Xibala"] = {
270721,
275287,
280214,
},
["Ping Buzzards"] = {
270724,
},
["Bens do Acampamento"] = {
270727,
},
["Orbe da Negação"] = {
270756,
},
["Gema Anímica da Tece-teias"] = {
270809,
270810,
270812,
270827,
270867,
},
["Hidroerupção"] = {
270814,
},
["Força da Onda"] = {
270815,
},
["Corte de Rajada"] = {
270816,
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
["Esporão Venenoso"] = {
270831,
},
["Explosão de Bolhas de Tartaruga"] = {
270832,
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
["Lança Gotejante de Peçonha"] = {
270865,
},
["Pinceiro Adornado"] = {
270866,
},
["Veneno Duradouro"] = {
270868,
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
["Mordida-de-akunda Carregada"] = {
270885,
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
["Recomposição Profana"] = {
270901,
},
["Náutilo de Hadal"] = {
270908,
270910,
270921,
},
["Concha Salobra"] = {
270933,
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
270949,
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
414937,
},
["Impacto de Vinhas"] = {
270970,
},
["Arremesso de Tridente"] = {
270972,
},
["Gargalhada Maníaca"] = {
270975,
},
["Descarga Podre"] = {
270977,
270978,
},
["Chamas de Falcodrago"] = {
270980,
270981,
},
["Fera de Guerra Kodo"] = {
270983,
270984,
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
["Machado Envenenado"] = {
271001,
},
["Bomba-robô de Fragmentação"] = {
271002,
271011,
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
271012,
271018,
279403,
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
["Totem de Cura"] = {
271026,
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
["Mina Marítima Ativada"] = {
271041,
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
["Presas da Essência Interligada"] = {
271054,
271058,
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
271072,
},
["Ferida Salgada"] = {
271077,
},
["Escapamento de Chamas"] = {
271078,
271120,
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
["Decreto de Trovamare"] = {
271083,
},
["Cosmetic - Human Male Kul Tiran Spyglass"] = {
271087,
},
["Fonte Purificadora"] = {
271094,
},
["Evocar Inimigos Míticos"] = {
271099,
},
["Olho Brilhante de Rezan"] = {
271102,
271103,
},
["Olho do Açougueiro"] = {
271104,
271105,
},
["Esplendor Dourado"] = {
271107,
},
["Furando"] = {
271108,
271114,
271186,
272378,
},
["Estopim do Mago de Ignição"] = {
271115,
271117,
},
["Soltar Pedregulho"] = {
271138,
1306071,
1311720,
1311721,
},
["Maldição dos Drustos"] = {
271144,
},
["Escoltando Casca Grossa"] = {
271157,
},
["Pulso Estilhaçador"] = {
271163,
286388,
},
["Borrifada Corruptora"] = {
271172,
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
["Fura-bloqueio Kultireno"] = {
271190,
271191,
271194,
271197,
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
["Portal: Kul Tiraz"] = {
271210,
282609,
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
["Bagata de Mestre"] = {
271249,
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
271276,
277769,
391793,
400077,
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
["Meneio Amaldiçoado"] = {
271283,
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
271296,
271519,
271636,
271714,
271811,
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
271366,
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
["Grande Botão Vermelho de Frustrus"] = {
271374,
271376,
286603,
358833,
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
271392,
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
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
