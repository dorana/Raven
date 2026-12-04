local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "ptBR" then return end

local spells = {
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
351867,
351872,
},
["Rejuvenescer Orgulhoso"] = {
325255,
},
["Impacto Enlerdante"] = {
325256,
},
["Mestre da Morte"] = {
325258,
325274,
325279,
325281,
325288,
334913,
345676,
408375,
},
["Luxúria Ardente"] = {
325263,
325265,
},
["Aproveite o Momento"] = {
325264,
394745,
},
["Mete Bala!"] = {
325266,
},
["Ira Devota"] = {
325272,
},
["250 Estígias"] = {
325275,
},
["Poder Sedentário"] = {
325276,
},
["Celeridade Preguiçosa"] = {
325282,
},
["Impacto Ascendido"] = {
325283,
325315,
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
325289,
325299,
327059,
327070,
327072,
335942,
386696,
386698,
386699,
386704,
386705,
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
346007,
367709,
369625,
},
["Disparo Amarrador"] = {
325312,
325336,
325362,
325369,
325425,
327806,
345045,
},
["Ativar Runa de Elite"] = {
325313,
325317,
},
["Movimento Acelerado"] = {
325316,
},
["3 Almas Libertadas"] = {
325318,
},
["Pecado da Inveja"] = {
325320,
},
["Miasma Invejoso"] = {
325322,
},
["[DNT] Scene - Kyrian Ambush"] = {
325323,
},
["Erupção Ascendida"] = {
325326,
347625,
},
["Cura Cobiçosa"] = {
325327,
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
325351,
325357,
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
325423,
325604,
331241,
335027,
335063,
335064,
352195,
353406,
},
["[DNT] Placeholder RTC - Week 7"] = {
325358,
},
["Rito de Supremacia"] = {
325360,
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
["[DNT] Test Sound Anima Bastion Forsworn Bolt"] = {
325373,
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
325914,
325915,
326256,
331911,
331968,
331969,
331970,
339529,
341621,
},
["Desejos Distorcidos"] = {
325382,
339528,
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
["Mudança de Opinião"] = {
325384,
340452,
340569,
},
["Fardo da Raiva"] = {
325385,
},
["Kill Credit - Construct Parts"] = {
325387,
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
["Disparo Amarrador Acumulando Devagar"] = {
325397,
},
["Open Door + Reset All [DNT]"] = {
325398,
},
["Centelha de Hiperluz"] = {
325399,
350796,
355922,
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
352725,
},
["[DNT] Bootus Conversation"] = {
325414,
},
["Shadowlands Soul - Anim Replacements [DNT]"] = {
325416,
},
["Ataque Drenador"] = {
325419,
},
["Caos de Ânima"] = {
325420,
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
["Baluarte do Guarda Pétrea"] = {
325474,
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
["Caldeirão das Almas"] = {
325487,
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
325498,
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
464876,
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
["Visões Deturpadas"] = {
325538,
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
325544,
327133,
},
["Baluarte de Sedanera"] = {
325545,
},
["[DNT] Event: Calcis Ambush 03"] = {
325546,
},
["Lâminas Venenosas"] = {
325550,
325551,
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
325564,
325565,
325568,
325569,
325570,
325572,
326744,
},
["Interact  (Summon Saddle Ready Tauralus)"] = {
325573,
},
["Bênção da Rainha Invernal"] = {
325582,
326599,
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
["Fúria de Bwonsamdi"] = {
325587,
327891,
330101,
334663,
},
["Evocar: Ameaças de Dragador"] = {
325588,
345906,
345954,
},
["Impacto Soberbo"] = {
325590,
},
["Zagaias Fiéis"] = {
325591,
327132,
},
["Fragmentos de Sombra"] = {
325593,
325596,
325611,
327125,
335307,
},
["Queima de Ânima"] = {
325595,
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
325624,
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
325647,
325691,
1234261,
1234263,
1234264,
1234265,
1234269,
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
325651,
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
["Coletar Pecados"] = {
325700,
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
["Ânima Duradoura"] = {
325713,
325718,
332669,
339553,
339554,
342281,
},
["Maldade Irrestrita"] = {
325717,
325750,
325754,
},
["Adicionar Ponto de Combo"] = {
325720,
},
["Acalmar Pé-de-seda"] = {
325722,
326008,
},
["Artífice Cósmico"] = {
325725,
},
["Confluência Anímica"] = {
325726,
337263,
},
["Enxame Adaptável"] = {
325727,
325733,
325748,
335935,
391888,
391889,
391891,
440342,
446701,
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
325768,
325769,
325774,
325917,
326257,
329620,
331975,
331976,
331977,
331980,
339075,
339555,
339556,
339557,
342280,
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
["Insígnia do Exército da Escuridão"] = {
325776,
},
["Teleporte: Salões da Expiação"] = {
325777,
348534,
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
["Fazer Oferenda"] = {
325786,
},
["Triunfo"] = {
325787,
326068,
353577,
364934,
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
["Cosmos Incontido"] = {
325807,
},
["Nuvem Tóxica"] = {
325811,
455885,
455891,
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
["Seta Dissolvente"] = {
325844,
},
["Semente de Revendreth"] = {
325845,
},
["Pecados Compostos"] = {
325846,
},
["Peso do Pecado"] = {
325851,
},
["Ping de Marcador de Lista"] = {
325853,
},
["Tornado de Ossos"] = {
325854,
},
["Orbe Cáustico"] = {
325855,
325858,
325921,
325927,
325960,
},
["Race Check for Critter (DNT)"] = {
325857,
325945,
},
["Ânima Replicada"] = {
325859,
},
["Enviar Evento de Fofoca"] = {
325864,
326300,
336505,
},
["Consumir Pecado"] = {
325866,
326838,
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
325879,
},
["Puxar Corrente de Cela"] = {
325874,
329129,
},
["Marca da Obliteração"] = {
325876,
},
["Drenar Cadáver"] = {
325880,
},
["Gritos Angustiados"] = {
325881,
325885,
326038,
326042,
},
["Thânikos Sai Voando"] = {
325884,
},
["Tremor Secundário Ancestral"] = {
325886,
326062,
326076,
326083,
337446,
343607,
343626,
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
["Cognição Compartilhada"] = {
325908,
325936,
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
325922,
325923,
326258,
331588,
331589,
331590,
332664,
332665,
332674,
332675,
332676,
342321,
},
["Pecados do Passado"] = {
325924,
325925,
326036,
326040,
326259,
332494,
332495,
332496,
339609,
339610,
342308,
},
["Evocar Veículo de Colosso"] = {
325930,
},
["Insolência Indébita"] = {
325932,
331935,
},
["Contagem regressiva para Vergônteos"] = {
325944,
325951,
},
["Arremessar Visgo"] = {
325946,
325947,
339201,
339202,
339203,
339208,
339725,
341239,
342742,
342768,
},
["Teleporte para Arena"] = {
325949,
325950,
334133,
334134,
351893,
357627,
},
["Picked Up Orb Cosmetics"] = {
325954,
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
["Peçonhídeos"] = {
325975,
325977,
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
325994,
326437,
336415,
339207,
411117,
},
["Ânima Recebida"] = {
325995,
},
["Marcha dos Penitentes"] = {
325999,
328117,
328122,
328222,
328264,
328274,
328276,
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
["Poça de Decomposição"] = {
326016,
326308,
337182,
},
["Ácido Decompositor"] = {
326017,
326309,
},
["Repleto de Ácido"] = {
326018,
},
["Healing Aura [DNT]"] = {
326023,
},
["Frasco Curativo"] = {
326024,
1246659,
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
357232,
357234,
357236,
},
["Alimentação Incansável"] = {
326032,
326047,
326050,
},
["Summon Herbert + Throg (DNT)"] = {
326033,
326034,
326035,
},
["[DNT] Revendreth Hologram"] = {
326037,
},
["Flagelo"] = {
326041,
355853,
},
["Summon Bo (DNT)"] = {
326045,
326070,
326072,
},
["Estimular Resistência"] = {
326046,
},
["[DNT] Convo: Boss RP"] = {
326051,
},
["Destilar Essência"] = {
326052,
},
["Onda Primordial"] = {
326059,
327161,
327162,
327163,
327164,
335941,
375982,
375984,
375985,
375986,
398809,
428332,
440347,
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
["Pedra de Regresso de Ardena"] = {
326064,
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
335173,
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
326086,
},
["Ataque Pungente"] = {
326090,
},
["Estandarte de Muitos Olhos"] = {
326091,
},
["Teia de Ânima"] = {
326094,
326138,
326139,
326538,
339612,
339613,
339614,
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
1296482,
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
330612,
331575,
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
["Cancel Curse [DNT]"] = {
326116,
},
["Dentro dos Limites"] = {
326118,
332961,
},
["Baine Cosmetic"] = {
326121,
},
["Lembranças Estilhaçadas"] = {
326123,
326124,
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
["Lembrança Transpassante"] = {
326146,
329437,
362154,
},
["Open Object [DNT]"] = {
326147,
},
["Close Object [DNT]"] = {
326149,
},
["Estilhaçar Realidade"] = {
326171,
326221,
327147,
334192,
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
326227,
326261,
326262,
326264,
329436,
329439,
329440,
},
["Sabedoria Natural"] = {
326228,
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
["Iniciar Missão 4"] = {
326250,
},
["Conversation - Workshop Event A"] = {
326255,
},
["Dominando"] = {
326260,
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
326315,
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
326384,
},
["Cosmetic Channeling on Kael'thas"] = {
326385,
},
["[DNT] Dominating"] = {
326388,
},
["Incinerador Coração Demoníaco"] = {
326390,
},
["Chaotic Spark Proc Aura"] = {
326391,
},
["Salva de Zagaias Fiéis"] = {
326392,
326393,
},
["Cobertura de Centelha Caótica"] = {
326395,
},
["16º Aniversário do WoW"] = {
326396,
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
326411,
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
326430,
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
326440,
326441,
},
["[DNT] Athanos Periodic Heal"] = {
326439,
},
["Ping Stoneborn [DNT]"] = {
326442,
},
["Cancel Followers [DNT]"] = {
326443,
},
["Removendo Cuidadosamente"] = {
326445,
},
["Potencializar Vínculo"] = {
326446,
326462,
326647,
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
["Resquícios Ardentes"] = {
326456,
},
["Arremessar Guirlanda"] = {
326457,
326458,
},
["Singularidade Escurecida"] = {
326461,
326465,
326472,
326473,
},
["Impacto Entocador"] = {
326463,
326530,
},
["Espeto Entocador"] = {
326464,
326575,
},
["Tormento: Calor da Forja da Alma"] = {
326469,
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
1239296,
1239298,
1239299,
1239301,
1239477,
1246448,
1248018,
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
["Teleporte de Oribos"] = {
326498,
326524,
329260,
329263,
329264,
339944,
347650,
347652,
347657,
347661,
},
["Chave Usada"] = {
326499,
326500,
326501,
329245,
329247,
329253,
},
["Espaldares Serrilhados"] = {
326504,
326939,
},
["[DNT] Generic - Kyrian Nova"] = {
326505,
},
["Steward Spawn VFX [DNT]"] = {
326506,
},
["Moldacarne Astuto"] = {
326507,
326866,
},
["Arsenal de Heirmir: Pingente Voraz"] = {
326509,
326946,
},
["Arsenal de Heirmir: Pisoteadores Nefastos"] = {
326511,
327158,
327159,
},
["Esporas Forjadas em Runas"] = {
326512,
327852,
},
["Algibeira do Osseiro"] = {
326513,
},
["Devaneios Nascidos na Forja"] = {
326514,
327140,
327654,
327676,
327677,
328225,
347831,
348272,
348303,
348304,
},
["[DNT] Anima Hands"] = {
326515,
},
["Chamar Cordi"] = {
326517,
326525,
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
["Tom Reconfortante"] = {
326552,
326555,
},
["Evocar Cuidador de Ovos Xapra'la"] = {
326554,
},
["Babador do Manáfago"] = {
326559,
},
["Ruína Ardente"] = {
326563,
326580,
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
["Arsenal de Heirmir: Pedra Preciosa Medular"] = {
326572,
347690,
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
326583,
326584,
326586,
341473,
341474,
341475,
},
["[DNT] Fix Beacon"] = {
326585,
},
["Geada Violenta"] = {
326588,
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
["[DNT] Credit: Mawforged Lock Opened"] = {
326604,
},
["[DNT] Activating Beacon"] = {
326605,
},
["Virar Pedra"] = {
326607,
326617,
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
["Roubar Lembranças"] = {
326619,
326633,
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
["Veias Rochosas"] = {
326632,
326636,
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
["Canção de Ninar de Indri"] = {
326656,
326662,
},
["Estouro Piedoso"] = {
326657,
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
["Nerf The Drust [DNT]"] = {
326704,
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
326707,
326797,
326798,
327040,
337785,
},
["Suporte de Orbe"] = {
326711,
},
["Barragem Invejosa"] = {
326721,
326722,
326723,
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
["Simpatia do Ritualista"] = {
326735,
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
["Lâmina Rúnica de Kein"] = {
326741,
},
["Bolsa de Rastejantes Sinistros"] = {
326750,
326751,
326752,
326753,
326754,
326755,
326762,
},
["Gosma Sinistra"] = {
326763,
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
["Door of Shadows Cosmetic Dissolve In (Infinite Wave Creature)"] = {
326768,
},
["Observador de Pedra"] = {
326771,
1235808,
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
["Eco do Pecado"] = {
326807,
326810,
},
["[DNT] Negative Ping"] = {
326811,
387750,
},
["Cosmetic Illusion Behavior"] = {
326812,
},
["Armamentos Kyrianos"] = {
326813,
},
["Armamentos Maldraxxi"] = {
326814,
},
["Armamentos Feérios"] = {
326815,
},
["Armamentos Venthyr"] = {
326816,
},
["Tramarbórea Feéria Intricada"] = {
326818,
},
["Defensor Kyriano Venerável"] = {
326819,
},
["Lâmina Óssea Maldraxxi Célebre"] = {
326820,
},
["Relíquia Venthyr Antiga"] = {
326821,
},
["Presença Insuportável"] = {
326825,
326826,
448843,
},
["Amarras Medonhas"] = {
326827,
326831,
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
["Maldição de Supressão"] = {
326836,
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
["Dispersar Pecado"] = {
326846,
326847,
},
["Ninhada Iminente"] = {
326848,
},
["Pecado Disperso"] = {
326849,
},
["Preço em Sangue"] = {
326851,
326857,
326858,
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
326863,
},
["Teleport - Sinfall"] = {
326854,
},
["Runa da Proteção Mágica"] = {
326855,
326864,
326867,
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
326860,
327001,
327004,
327005,
327006,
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
["Feitiçaria Ígnea"] = {
326952,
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
434711,
435802,
439851,
442664,
443404,
455804,
455857,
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
338388,
338389,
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
327002,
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
["Potencialização Afim"] = {
327022,
327139,
338411,
338525,
344991,
},
["Ímpeto Biqueiro"] = {
327023,
327024,
},
["Bamboleio"] = {
327029,
},
["Motivação Improvisada"] = {
327030,
},
["Credit - Participated in Atonement Ritual [DNT]"] = {
327031,
},
["Proteção Afim"] = {
327037,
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
["Carregamento de Pedra Preciosa Medular"] = {
327066,
},
["Aperfeiçoamento de Pedra Preciosa Medular"] = {
327069,
},
["Concentração Afim"] = {
327071,
327148,
327149,
},
["Pedra Preciosa Descarregada"] = {
327073,
},
["Runecarver Backstory Converstation (DNT)"] = {
327074,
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
345681,
345689,
346107,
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
329065,
329066,
},
["Reforço Abominável"] = {
327091,
331389,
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
327104,
327195,
327257,
327264,
327276,
329481,
329578,
329604,
331840,
337436,
345727,
347480,
440169,
440196,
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
327114,
327120,
328087,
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
["Pisoteadores Nefastos Satisfeitos"] = {
327160,
},
["Start Private Conversation"] = {
327165,
},
["Apanhando Sonhos"] = {
327166,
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
327203,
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
["Comando: Assolar"] = {
327227,
},
["Arrotar Peste"] = {
327233,
327234,
327235,
327236,
327237,
327238,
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
327246,
327247,
327248,
327249,
327251,
327252,
327253,
339806,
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
["Marca de Penitência"] = {
327255,
},
["Arremessar Gormíneo"] = {
327259,
339634,
346010,
},
["Impacto de Gormíneo"] = {
327260,
339635,
},
["Ride Gryphon Confirm (DNT)"] = {
327261,
},
["Impacto de Ânima Carregada"] = {
327262,
},
["Armadilha de Ânima"] = {
327271,
327287,
327295,
327322,
327621,
327622,
},
["Redirecionamento Elemental"] = {
327273,
327277,
327282,
},
["Frente Fria"] = {
327284,
327327,
327330,
382110,
382113,
382114,
413275,
413292,
436573,
436574,
436575,
436577,
451989,
1316445,
1316446,
1316447,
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
["RSVP: Cabeça-de-pedra"] = {
327299,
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
["RSVP: VIP 17"] = {
327303,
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
["RSVP: VIP 18"] = {
327308,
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
["RSVP: VIP 19"] = {
327313,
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
["RSVP: VIP 20"] = {
327318,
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
["Arma Imbuída"] = {
327331,
327653,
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
385511,
386116,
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
327360,
333524,
},
["[DNT] Splints"] = {
327362,
},
["Tocha da Humildade"] = {
327363,
},
["Comando Disciplinar"] = {
327365,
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
["Trinary Efflux"] = {
327372,
},
["Star Shower"] = {
327374,
},
["Chase the Sun"] = {
327376,
},
["Dark Star"] = {
327377,
},
["Steel Leaves"] = {
327378,
},
["Ethereal Shape"] = {
327379,
},
["Personal Growth"] = {
327380,
},
["Master of Shapes"] = {
327381,
},
["Continuing Stampede"] = {
327382,
},
["Controlled Affinity"] = {
327383,
},
["High Winds"] = {
327384,
},
["Ventos Pestilentos"] = {
327391,
327392,
327394,
327395,
327398,
327431,
327543,
329964,
329966,
},
["Agonia Compartilhada"] = {
327399,
327400,
327401,
327402,
328763,
1259825,
1272038,
1273338,
},
["Garra-do-massacre Gigante"] = {
327405,
},
["Infusão de Mojo"] = {
327406,
335032,
},
["Aranha de Guerra Cruel"] = {
327407,
327408,
},
["Signo Vinculador"] = {
327409,
},
["Sphere of Displacement Cosmetics"] = {
327410,
},
["Andarilho Dimensional"] = {
327412,
},
["Punho Rebelde"] = {
327413,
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
["Domínio Estilhaçado"] = {
327426,
327427,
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
["Ânima Turbulenta"] = {
327462,
327464,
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
327489,
327495,
},
["Slimed Cosmetic"] = {
327490,
327494,
328964,
},
["Fragmentos Glaciais"] = {
327492,
327498,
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
["Noite Adentro"] = {
327507,
327530,
327533,
},
["Grilhões Emplumados"] = {
327513,
},
["Seguindo o Cheiro"] = {
327514,
},
["Aguilhoador do Charco"] = {
327515,
},
["[DNT] Cauldron Escort"] = {
327522,
328597,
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
327562,
327563,
},
["Avivamento Aetéreo"] = {
327541,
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
327556,
327557,
},
["Lunamora na Atividade"] = {
327558,
},
["Cancelar Lunamora na Atividade"] = {
327559,
},
["Lunamora Seguida"] = {
327560,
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
327580,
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
327619,
327721,
327722,
327723,
327724,
327725,
327726,
327727,
327728,
342848,
342852,
342853,
345431,
345432,
345436,
345439,
345442,
345443,
345444,
346800,
346824,
346833,
346836,
},
["Sibilante"] = {
327618,
},
["Kill Credit: Start Scenario [DNT]"] = {
327620,
},
["Esmagalmas"] = {
327646,
},
["Tribulação Interna"] = {
327647,
327648,
},
["Alma Esmagada"] = {
327649,
},
["Arremessar Barril de Peste"] = {
327650,
327739,
340441,
340453,
},
["Boas-vindas a Ardena"] = {
327652,
},
["Guardiões Feérios"] = {
327661,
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
327693,
328033,
},
["Fada Guardiã"] = {
327694,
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
472942,
473835,
473879,
473888,
473894,
473905,
1216510,
1226878,
1226985,
1227188,
1227774,
1231789,
1238157,
1239381,
1239463,
1239473,
1239474,
1240096,
1241605,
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
1286152,
1286195,
1286220,
1286227,
1286374,
1286392,
1286409,
1286546,
1286587,
1286660,
1287007,
1287037,
1292409,
1292410,
1292411,
},
["Fada Irascível"] = {
327703,
342132,
},
["Fada Benevolente"] = {
327710,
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
327754,
327755,
336575,
336579,
},
["Armamentos de Quebrafé"] = {
327758,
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
["Decreto: Simpatia da Baronesa Vashj"] = {
327766,
},
["Decreto: Estima da Baronesa Vashj"] = {
327767,
},
["Canção do Fim"] = {
327768,
},
["Decreto: Dom da Baronesa Vashj"] = {
327769,
},
["Lágrima"] = {
327770,
},
["Sinos Dissonantes"] = {
327775,
327794,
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
["Hino de Destruição"] = {
327780,
},
["UI: Very Happy [DNT]"] = {
327781,
},
["Determinação Imperturbável"] = {
327782,
327783,
327785,
329570,
},
["[DNT] Carry Maldraxxus Crate"] = {
327784,
},
["Guarda Implacável"] = {
327787,
327788,
327828,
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
327793,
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
["Arvorosinho"] = {
327824,
},
["Decomposição de Pimenta da Morte"] = {
327825,
327829,
},
["Ramo Rejuvenescedor"] = {
327831,
343656,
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
327885,
1236962,
1236964,
1236965,
1236973,
},
["Crystal of Phantasms Cosmetics"] = {
327886,
},
["Cristal de Fantasmas"] = {
327887,
328133,
328171,
},
["Fervor de Bwonsamdi"] = {
327893,
331547,
},
["Esmagamento de Saronita"] = {
327897,
},
["Registro Concluído"] = {
327898,
},
["Espíritos Fugazes"] = {
327899,
340756,
340758,
},
["Pose Dramática"] = {
327900,
},
["Evocar Espírito Fugaz"] = {
327901,
},
["Fixate Cosmetics and Whisper"] = {
327903,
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
["Enredando Mefiles"] = {
327923,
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
["Bênção Purificada da Graça"] = {
327974,
},
["Bênção Purificada do Poder"] = {
327975,
},
["Bênção Purificada da Fortitude"] = {
327976,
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
["Pele de Árvore Aprimorada"] = {
327993,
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
["Arremessar Esporos"] = {
328002,
342897,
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
["Fungo Aprisionador"] = {
328012,
329917,
340635,
340636,
340637,
340639,
},
["Fungo Estagnante"] = {
328013,
},
["Chocagem do Brejo"] = {
328017,
},
["Carga de Piolho-de-sangue"] = {
328018,
},
["Escavação Pestilenta"] = {
328019,
329001,
329240,
},
["Base do Furapeste"] = {
328020,
},
["Fogo Lunar Aprimorado"] = {
328023,
},
["Crescimento Silvestre Aprimorado"] = {
328025,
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
328043,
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
["[DNT] Teleport to Safe Loc"] = {
328052,
337273,
337279,
465544,
465691,
465797,
},
["Território Abrasador"] = {
328054,
328055,
328056,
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
["Oribos Intro - Teleport to Arbiter's Room"] = {
328075,
},
["Oribos Intro - Teleport From Arbiter's Room"] = {
328076,
},
["Queda dos (In)dignos"] = {
328079,
328086,
328089,
328090,
328091,
328103,
},
["Disparo Obliterador"] = {
328080,
},
["Explosão de Morte da Alma"] = {
328092,
328822,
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
["Lâmina Rúnica Concluída"] = {
328115,
},
["Lançamento Reverso de Montaria Assento 8"] = {
328121,
},
["Bênção do Verão"] = {
328123,
328620,
337438,
388007,
388009,
448227,
},
["Pedra Imorredoura"] = {
328124,
},
["Transformação Volátil"] = {
328125,
},
["Avivar as Chamas"] = {
328127,
328606,
329554,
329621,
329622,
329625,
329626,
329627,
329633,
330846,
330874,
330910,
333483,
335934,
336862,
342357,
350570,
350631,
350644,
391429,
391430,
},
["Devolver Cristal de Fantasmas"] = {
328134,
},
["Influência Impressionante"] = {
328136,
},
["Visão Cega"] = {
328141,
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
328176,
328177,
330422,
330423,
340480,
340481,
340492,
340633,
340634,
461446,
461447,
},
["Frio Frígido"] = {
328179,
328181,
},
["Infecção Dominante"] = {
328180,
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
["Chifre Consagrado de Deimorcego"] = {
328192,
},
["Cancelar Xufa"] = {
328199,
},
["Martelo do Subjugador"] = {
328204,
335939,
375884,
},
["[DNT] Ping Xandria to Fly Up in Separation Chamber"] = {
328208,
},
["[DNT] Begin Sin'dane Convo"] = {
328209,
},
["Gelo Estilhâmina"] = {
328211,
328212,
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
328231,
328757,
328837,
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
["Trigger Portal Cosmetics A"] = {
328237,
},
["Ferramentas de Dragador"] = {
328241,
},
["[PH] Potency Conduit - Class - Spec - Potency Trait 1"] = {
328242,
},
["Rubi Estilhaçante"] = {
328254,
335540,
},
["Esquecer o Passado"] = {
328257,
328868,
328900,
},
["Sempre em Frente"] = {
328258,
328925,
328926,
},
["[DNT] Set World State: Tier 1"] = {
328259,
},
["Mantra da Concentração"] = {
328261,
328738,
},
["Vestimenta Purificada"] = {
328263,
},
["Vínculo de Amizade"] = {
328265,
458791,
},
["Meditação em Combate"] = {
328266,
328908,
328913,
328917,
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
["Marca Selvagem"] = {
328275,
},
["Bênção das Estações"] = {
328278,
329720,
329722,
388014,
388015,
388017,
395355,
440338,
},
["Bênção do Inverno"] = {
328281,
328506,
388011,
388012,
417489,
432602,
},
["Bênção da Primavera"] = {
328282,
388013,
},
["Esquiva Ligeira"] = {
328286,
},
["Abençoar Arma"] = {
328288,
328292,
328293,
},
["Arma Abençoada"] = {
328289,
328290,
},
["Abominação Kyriana"] = {
328294,
},
["Recomposição Superior"] = {
328295,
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
["Restauração Sagrada"] = {
328301,
},
["Sepse"] = {
328305,
328306,
337440,
347037,
385408,
394026,
440332,
1269128,
},
["Evocar Buraco de Minhoca A"] = {
328308,
},
["Wormhole A Area Trigger"] = {
328309,
},
["Wormhole B Area Trigger"] = {
328310,
},
["[DNT] Summon Gormling"] = {
328311,
},
["Evocar Buraco de Minhoca B"] = {
328312,
},
["Teleporte do Buraco de Minhoca A para B"] = {
328313,
},
["Teleporte do Buraco de Minhoca B para A"] = {
328315,
},
["Pancada Furiosa"] = {
328318,
456278,
},
["Núcleo de Golias Sobrecarregado"] = {
328321,
},
["Seta Maligna"] = {
328322,
},
["Torrente da Alma"] = {
328323,
328377,
328378,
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
["Ânima Revigorante"] = {
328328,
},
["Esfregando Parede (c/ Escova e Bolhas)"] = {
328329,
},
["Segredos Sombrios"] = {
328332,
328336,
329396,
},
["Teleporte de Vulto para Arena"] = {
328333,
},
["Entrada Calcinante"] = {
328337,
345775,
},
["Chamar Peçonhento"] = {
328338,
328651,
},
["Peçonhento"] = {
328339,
},
["Peçonhentos"] = {
328342,
328343,
},
["Círculo Ritual"] = {
328346,
344211,
346453,
401445,
428052,
1259801,
},
["Coro do Sádico"] = {
328348,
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
["Evocação Concluída"] = {
328355,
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
328363,
},
["Evocar Horror"] = {
328368,
},
["[DNT] Flag Quest: Jaina's Staff"] = {
328372,
},
["Peçonha Perfurante"] = {
328380,
328394,
328395,
334900,
},
["Munição Coagulada"] = {
328383,
},
["Evocação Mais Intensa"] = {
328389,
},
["Ânima Descarregada"] = {
328398,
328399,
328404,
328406,
},
["Furtivinhos"] = {
328400,
328401,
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
["Fardo Pesaroso"] = {
328413,
},
["Teleporte do Buraco de Minhoca A para B Cobertura"] = {
328422,
},
["Teleporte do Buraco de Minhoca B para A Cobertura"] = {
328423,
},
["Ânima Pecaminosa"] = {
328424,
328494,
},
["Forjando Lâmina Rúnica"] = {
328427,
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
["Rasgo Dimensional"] = {
328437,
328448,
328468,
328545,
342310,
362612,
362613,
362614,
362615,
362721,
364670,
1234907,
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
328458,
334811,
336420,
351733,
},
["Opressão"] = {
328453,
328454,
362617,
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
["Palavra Sagrada Maior: Santuário"] = {
328492,
328493,
},
["[DNT] Ping: Baine Recovers"] = {
328502,
},
["Lembranças Roubadas"] = {
328504,
},
["Banquete de Ânima"] = {
328505,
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
332645,
347460,
},
["Conversa Brilhante"] = {
328522,
},
["Oferecer Pedra de Pecado"] = {
328524,
},
["Ascensão Divina"] = {
328530,
329541,
329543,
387560,
},
["Balote Nefasto"] = {
328543,
328558,
341864,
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
328573,
328574,
329509,
329515,
329518,
345215,
394775,
394785,
},
["Shandris Ping (DNT)"] = {
328577,
},
["Restos Fumegantes"] = {
328578,
328579,
328600,
328658,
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
["Sorvedouro do Charco Derradeiro"] = {
328603,
},
["Aprender Evocar Comissário"] = {
328604,
},
["Conflito Irrefreável"] = {
328605,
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
["Bênção do Outono"] = {
328622,
388010,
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
["[DNT] Kill Credit: Teleport to Second Floor"] = {
328638,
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
329470,
341254,
},
["Visgo Esguichante"] = {
328660,
328661,
472679,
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
["Escriba"] = {
328707,
328709,
},
["Lampejo Estilhaçador"] = {
328711,
328714,
328715,
328727,
328750,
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
363736,
364438,
},
["Lótus Negra"] = {
328726,
328728,
328729,
328740,
},
["Medalhão de Estrada"] = {
328730,
},
["Brasas da Fênix"] = {
328731,
},
["Ritual Aéreo"] = {
328734,
},
["Fragmento do Resplendor"] = {
328735,
328737,
328753,
328754,
},
["Evocar Fênix"] = {
328739,
361535,
361536,
370787,
1249779,
},
["Baralho de Negraluna: Indomável"] = {
328741,
},
["Bebericando Devagar"] = {
328743,
},
["Reproduzir RTC: Vínculo de Almas com Nadjia"] = {
328744,
},
["AI Cast: Drink Tea [JDA]"] = {
328746,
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
["Semblante Repulsivo"] = {
328756,
},
["Nível de Energia da Semente Anímica"] = {
328765,
},
["Absorção de Ânima"] = {
328766,
328793,
339276,
},
["Instintos de Sobrevivência Aprimorados"] = {
328767,
},
["Credit: Speak with Moonberry"] = {
328771,
},
["Emboscada Devoradora"] = {
328773,
},
["Amplificar Maldição"] = {
328774,
},
["Segurar Corda"] = {
328775,
},
["Canção da Teceteia"] = {
328777,
328778,
328779,
328780,
328781,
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
["[DNT] Nightmare Mist"] = {
328855,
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
["Salva de Raios Negros"] = {
328869,
329401,
339911,
341390,
342160,
},
["Pecados Ardilosos"] = {
328873,
328875,
328879,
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
328971,
},
["Dormant -> Wake [DNT]"] = {
328883,
},
["Castigo Maior"] = {
328885,
328889,
328890,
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
["Perspectiva Dourada"] = {
328891,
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
["Ambição Florescente"] = {
328902,
},
["Destruir Maldracita"] = {
328905,
},
["Brilho Invejável"] = {
328906,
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
328923,
328928,
328930,
328933,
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
["Evocar Flor de Vergônteo 02"] = {
328939,
},
["Summon Spriggan [DNT]"] = {
328942,
342036,
},
["TEMP MAW RUN"] = {
328943,
},
["Colisão de Ânima"] = {
328946,
328947,
},
["Zona de Decomposição"] = {
328948,
328958,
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
["Devolver Martelete do Quebramundo"] = {
328972,
329775,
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
["Ritual da Agonia"] = {
328985,
},
["Evocar Cão Medonho"] = {
328988,
},
["Trigger Portal Cosmetics B"] = {
328989,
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
["Cancelar Reunir Sombras"] = {
328999,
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
["Pecados Orgulhosos"] = {
329012,
},
["Cobiça Orgulhosa de Vida"] = {
329014,
},
["Cobiça Orgulhosa de Mana"] = {
329015,
},
["Extraindo Lembrança"] = {
329017,
329019,
329021,
334021,
336568,
336571,
336678,
336679,
337132,
337138,
337365,
337366,
337487,
337489,
339387,
339388,
339568,
339569,
339817,
339821,
340372,
340373,
340386,
340387,
},
["Teias de Aranha Extragrudentas"] = {
329023,
},
["Rastreador de Missão - Almôndega"] = {
329025,
},
["[DNT] Maw Dissolve"] = {
329026,
352986,
},
["Resistência ao Sagrado Limitada"] = {
329028,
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
443364,
443511,
450042,
450532,
1229474,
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
["Pena Luxuosa"] = {
329049,
},
["Credit/summon maintains: Speak with Moonberry"] = {
329054,
},
["Shadow Mending <NYI>"] = {
329056,
},
["Pata do Coelho Sombrio"] = {
329058,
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
["Cancel Distance Check Aura"] = {
329070,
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
329074,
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
["Semente de Extinção"] = {
329090,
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
["Teleporte Especular"] = {
329097,
329203,
329306,
329346,
329456,
336062,
338073,
338074,
},
["Corretor Pegar Orbe Registro de Veículo do Jogador"] = {
329101,
},
["Trombeta de Batalha"] = {
329102,
},
["Extinção"] = {
329107,
1238764,
1238765,
1238766,
1238773,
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
["Aguilhão Sorvedouro"] = {
329127,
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
329131,
335721,
339768,
344489,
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
["Orbe Recolhido Lerdeza"] = {
329137,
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
329166,
},
["Acelerador Hidrodinâmico"] = {
329169,
},
["Eu avisei..."] = {
329174,
},
["Enfrente as Consequências!"] = {
329175,
},
["Enfrentar as Consequências"] = {
329176,
},
["Aranhinhas!"] = {
329177,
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
329205,
329206,
329221,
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
329281,
},
["Raiz da Extinção"] = {
329243,
329769,
329770,
329773,
329832,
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
335253,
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
429209,
429210,
429212,
429213,
429218,
434535,
435540,
435541,
440700,
440897,
441905,
470570,
470704,
470773,
1239341,
1247300,
1247369,
1249264,
1250237,
1262046,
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
["Detonação Fantasmática"] = {
329274,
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
329289,
344873,
344893,
344894,
344895,
344896,
344897,
344912,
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
1253269,
},
["Boneco - Somente Pacífico"] = {
329294,
},
["Miasma Glutônico"] = {
329295,
329298,
329314,
330287,
330537,
330578,
330590,
332137,
332142,
332900,
339889,
1221190,
1221191,
},
["Ira Pavorosa"] = {
329296,
},
["Eco do Pandemônio"] = {
329300,
},
["Salva de Ânima"] = {
329301,
329304,
},
["Vorpal Blades Sword Cosmetic"] = {
329302,
},
["Cobertura da Lâmina Vorpal"] = {
329303,
},
["Feixe Necrótico"] = {
329308,
1318847,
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
335266,
347829,
382949,
382950,
},
["Harpa Harmoniosa"] = {
329348,
329354,
329472,
},
["Falange Indomável"] = {
329352,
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
329394,
},
["Aprisionar Essência"] = {
329397,
},
["Pandemônio"] = {
329398,
387509,
},
["Credit: Speak with Upset Sylvar"] = {
329399,
},
["Credit: Examine Elder"] = {
329400,
},
["Emissão Umbrática"] = {
329402,
},
["Chuva Negra"] = {
329404,
329407,
329409,
329410,
339905,
339906,
339907,
339908,
341353,
341460,
341478,
341479,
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
329415,
336166,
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
329457,
},
["Baralho de Negraluna: Voracidade"] = {
329446,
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
["Jogo de Chá de Theotar"] = {
329473,
},
["Bandeja de Chá de Theotar na Mão"] = {
329474,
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
["Elo de Pau-dormido"] = {
329490,
329491,
329492,
},
["Espasmos Catastróficos"] = {
329494,
329496,
},
["Barreira de Vida"] = {
329510,
},
["Terra Definhada"] = {
329534,
},
["Broto de Putrissarça"] = {
329536,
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
["Reservatório Rachado"] = {
329539,
},
["Transbordamento de Essência"] = {
329561,
},
["Enganei você!"] = {
329562,
},
["Evocar Fonte de Essência"] = {
329565,
},
["Xícara de Brindar de Theotar"] = {
329568,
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
350122,
},
["Brinde com Convidado"] = {
329581,
},
["Atirar Fragmento"] = {
329582,
384279,
},
["Criar Pretzel de Cerveja da CervaFest"] = {
329583,
},
["Porção de Pretzels da CervaFest"] = {
329585,
},
["Kill credit and send swap event 1"] = {
329587,
},
["Fragmentos da Obscuridade"] = {
329588,
},
["Dissonância Planar"] = {
329589,
},
["Núcleo Elemental"] = {
329590,
329591,
329592,
},
["Pretzel de Cerveja da CervaFest"] = {
329593,
},
["Enviar Troca de Evento 2"] = {
329594,
},
["Vitória-régia Sorvedora"] = {
329595,
329596,
330512,
},
["Carga Detonada"] = {
329600,
},
["Remexido"] = {
329610,
},
["Canalização de Fungoriano"] = {
329611,
329818,
},
["Aggro Conversation"] = {
329614,
},
["Leave Combat Conversation"] = {
329616,
},
["Volatilidade Incontida"] = {
329618,
339552,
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
["Combinar Grânulos"] = {
329634,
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
["[DNT] Kill Credit: Throwin Skull"] = {
329660,
},
["Mordida Laivada de Ânima"] = {
329672,
},
["Guincho do Além"] = {
329679,
},
["Ping - Soldier Talk"] = {
329683,
},
["Semblante Ululante"] = {
329689,
},
["Hastaguerra de Draka"] = {
329690,
350532,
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
330744,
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
["Crystal of Phantasms Cosmetic Missile"] = {
329695,
},
["Iniciar o Coral"] = {
329697,
},
["Revés Ponderoso"] = {
329698,
},
["[DNT] Ritual Gone Wrong Inclusion"] = {
329700,
},
["Orbe Medonho"] = {
329703,
329704,
329705,
},
["Coral Carmesim"] = {
329711,
329785,
329807,
329810,
344803,
344806,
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
329719,
329725,
329742,
329758,
365585,
432601,
},
["Moonberry's News (DNT)"] = {
329721,
},
["Ânima Redirecionada"] = {
329724,
342802,
342814,
},
["Sangue Geado"] = {
329726,
329728,
},
["Forma Pétrea"] = {
329727,
},
["Águas Inalcançáveis"] = {
329732,
329767,
},
["Líquido Cáustico"] = {
329737,
329756,
},
["Enfraquecida"] = {
329759,
},
["Perturbar Fenda"] = {
329763,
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
336735,
336736,
336737,
},
["Frasco Ascendente"] = {
329776,
330752,
},
["Frasco da Paciência"] = {
329777,
330749,
},
["Coragem Pontual"] = {
329778,
330511,
335171,
335172,
},
["Galardões Ressonantes"] = {
329781,
330859,
},
["Fenda de Devorador"] = {
329782,
363122,
},
["Ritos Purificantes"] = {
329784,
330921,
330927,
},
["Estrada das Provações"] = {
329786,
330896,
},
["Chicote do Vidente da Morte"] = {
329789,
347646,
},
["Teleporte Histérico"] = {
329790,
329871,
},
["Golpes Valentes"] = {
329791,
330942,
330943,
330944,
330945,
331449,
347664,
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
336739,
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
["Trigger Portal Cosmetics C"] = {
329828,
},
["Standing Portal Visual C"] = {
329829,
},
["Grounded Portal Visual C"] = {
329830,
},
["Sementes de Extinção"] = {
329834,
340787,
340788,
},
["Fenda Obliteradora"] = {
329835,
332375,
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
329872,
329878,
331523,
331532,
331537,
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
449362,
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
1300430,
1300447,
1302724,
1302725,
},
["Brglhoso"] = {
329900,
},
["Porta para Oribos"] = {
329911,
},
["Fungo Inerte"] = {
329918,
},
["Grow Cosmetic"] = {
329928,
329931,
330424,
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
370341,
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
["Vidência Profunda"] = {
329991,
329992,
},
["Lâminas Vorpais Chefe Periódico"] = {
329993,
},
["Checagem de Inimigos Vivos"] = {
329995,
},
["+20 de Engenharia de Shadowlands"] = {
329998,
},
["Ride Droman (DNT)"] = {
329999,
347085,
},
["Serviçal Dragador"] = {
330002,
330107,
330139,
330294,
},
["Astúcia Histérica"] = {
330003,
},
["Esfera de Sombras"] = {
330004,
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
["Lamento Gorgoano"] = {
330029,
330030,
341261,
347168,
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
["Peste Concentrada"] = {
330065,
330069,
330085,
330133,
},
["Ocarina da Chamabruma"] = {
330067,
332299,
332300,
332301,
332304,
332305,
332306,
332307,
},
["[DNT] Hold Runeblade"] = {
330070,
},
["Flechas com Ponta Empesteada"] = {
330071,
330079,
330082,
330095,
331253,
},
["Rastreador de Armas"] = {
330075,
},
["Metamorfo Liberto"] = {
330080,
330131,
330729,
330730,
330733,
330734,
330747,
330748,
330761,
330762,
330764,
330765,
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
["Fonte de Pestilência"] = {
330100,
330135,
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
["Olho Esquerdo"] = {
330127,
},
["Olho Direito"] = {
330128,
},
["Bolo de Arroz Lunar"] = {
330129,
},
["Ária do Chamabruma"] = {
330132,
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
330374,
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
330289,
},
["Desaparecimento de Unidades Evocadas"] = {
330288,
},
["Força Inquebrável"] = {
330292,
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
330323,
330363,
330364,
330366,
330367,
330368,
330372,
330373,
330376,
330380,
347940,
347941,
348098,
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
["Consumição Vampírica"] = {
330390,
338358,
},
["Aura Sinistra"] = {
330395,
330396,
},
["Cinzas Cegantes"] = {
330402,
},
["Drenagem de Essência"] = {
330407,
334755,
462263,
462264,
462266,
},
["Impacto Selvagem"] = {
330409,
},
["[DNT] Ping - Abom"] = {
330413,
},
["Coleira Ripa-carne"] = {
330414,
},
["Crescimento do Cogumelo da Ruína"] = {
330425,
},
["Teste de Voo"] = {
330431,
},
["Aprisionar Alma"] = {
330436,
352838,
358227,
},
["Corte Sombrio"] = {
330437,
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
330450,
},
["Garra Descomunal"] = {
330455,
},
["Rachadura no Chão Física"] = {
330459,
},
["Drust Magic Leak (DNT)"] = {
330460,
330465,
},
["Aura do Portão"] = {
330463,
},
["[DNT] Thales - Ping END"] = {
330464,
},
["Espinhos Retorcidos"] = {
330475,
},
["\"Repulsão\" da Investida com Salto"] = {
330476,
},
["Meleca"] = {
330479,
},
["Míssil do Devorador com Morte Instantânea"] = {
330486,
330488,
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
["Cuspe do Devorador"] = {
330510,
},
["Resgatar Alma"] = {
330515,
330517,
331581,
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
330530,
342762,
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
["Acionar Equalizador de Ânima"] = {
330548,
},
["[DNT] Stun Thrall"] = {
330549,
},
["9.0 Carregar Maldraxxus Escudo Kyriano"] = {
330550,
},
["Mojo do Tecelão de Encantos"] = {
330551,
330556,
330558,
330560,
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
330568,
330582,
330587,
},
["Fenda da Seta da Morte"] = {
330569,
330571,
330574,
347854,
347855,
},
["[DNT] Channel on Baine"] = {
330570,
},
["Kill Credit - Gurney"] = {
330572,
},
["Recompensa da Floresta"] = {
330573,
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
330584,
},
["Bloodbound [UNUSED]"] = {
330581,
},
["Holding Animacone, 1 (DNT)"] = {
330583,
330591,
},
["Ping - Kua and Kou"] = {
330585,
},
["GGO - Test Spell - Aura"] = {
330588,
},
["Clamor Aleatório do Rio das Almas"] = {
330589,
},
["Holding Animacone, 2 (DNT)"] = {
330594,
},
["Máscara do Deus da Morte"] = {
330596,
},
["Peçonha Temível"] = {
330604,
330969,
440372,
452119,
},
["P3G4-4LM4!"] = {
330607,
},
["Flagelo Ebâneo"] = {
330611,
},
["Mão da Destruição"] = {
330613,
330622,
330625,
330627,
330649,
333932,
337854,
337855,
337857,
361786,
361787,
361788,
361789,
361791,
},
["Holding Animacone, 3 (DNT)"] = {
330617,
},
["Sem Maca"] = {
330620,
},
["Trapped (DNT)"] = {
330623,
},
["Presas Ardentes"] = {
330624,
404400,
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
["Oribisca"] = {
330634,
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
["Sucos Enjoativos"] = {
330646,
},
["Convocação da Mágoa"] = {
330648,
330650,
330686,
330861,
330862,
330863,
330864,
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
330656,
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
["Detonação de Ovelha"] = {
330675,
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
["Cosmetic Venthyr Missile"] = {
330692,
},
["Praga em Decomposição"] = {
330700,
},
["Medo Crescente"] = {
330701,
330704,
330727,
},
["Podridão Decadente"] = {
330703,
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
["Test Swim Animation"] = {
330738,
},
["Runecarver Starting State (DNT)"] = {
330750,
},
["Regal Mistdancer Cosmetic Hands + Growth"] = {
330754,
},
["Substituições de Animação"] = {
330756,
},
["Drust Magic Dissipate (DNT)"] = {
330758,
330760,
},
["Summon Niya  (DNT)"] = {
330769,
},
["Imortalidade"] = {
330770,
},
["Summon Niya (DNT)"] = {
330771,
331841,
},
["Filactério do Lich"] = {
330772,
330782,
330952,
},
["Confusão Interior"] = {
330776,
330777,
330778,
330779,
330799,
330879,
348411,
},
["Carcaça Gosmenta"] = {
330785,
330786,
340702,
341022,
},
["Golpes Aéreos"] = {
330793,
330795,
330808,
330811,
330813,
},
["Indumentária: Armadura de Tecido do Aspirante Medonho"] = {
330794,
330798,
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
["Indumentária: Armadura de Couro do Aspirante Medonho"] = {
330801,
330802,
},
["Indumentária: Armadura de Malha do Aspirante Medonho"] = {
330803,
330805,
},
["Indumentária: Armadura de Placa do Aspirante Medonho"] = {
330806,
330807,
},
["Kill Credit: Broken Mirror Restored"] = {
330809,
},
["Passo Fantasmal"] = {
330814,
330816,
330817,
330895,
},
["Teleporte: Câmara Esquecida"] = {
330818,
},
["Teleporte: Hospício Amortalhado"] = {
330819,
},
["Equalizador de Ânima - Evocar Inimigos"] = {
330820,
330834,
},
["Feixe Ocular"] = {
330822,
330843,
},
["Indumentária: Armadura de Placa do Aspirante Sinistro"] = {
330823,
330824,
},
["Indumentária: Armadura de Malha do Aspirante Sinistro"] = {
330825,
330826,
},
["Indumentária: Armadura de Couro do Aspirante Sinistro"] = {
330827,
330828,
},
["Indumentária: Armadura de Tecido do Aspirante Sinistro"] = {
330829,
330830,
},
["Evocar Skoldus"] = {
330832,
},
["Graça Kyriana"] = {
330833,
},
["Indumentária: Armadura de Placa do Aspirante Notório"] = {
330835,
330836,
},
["Indumentária: Armadura de Malha do Aspirante Notório"] = {
330837,
330838,
},
["Indumentária: Armadura de Couro do Aspirante Notório"] = {
330839,
330840,
},
["Indumentária: Armadura de Tecido do Aspirante Notório"] = {
330841,
330842,
},
["Evocar Entrada"] = {
330844,
},
["Aguardar"] = {
330845,
},
["Conduítes Sobrecarregados"] = {
330847,
330849,
},
["Passos Errados"] = {
330848,
347218,
347219,
},
["Congelamento Insidioso"] = {
330855,
330858,
330860,
330888,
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
["Salva de Setas Necróticas"] = {
330868,
},
["Gelo Espiritual"] = {
330875,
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
330906,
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
330919,
333790,
342869,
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
["Ativar Porta-almas"] = {
330929,
},
["Indumentária: Armadura de Placa do Gladiador Corrompido"] = {
330932,
},
["Indumentária: Armadura de Malha do Gladiador Corrompido"] = {
330933,
},
["Indumentária: Armadura de Couro do Gladiador Corrompido"] = {
330934,
},
["Indumentária: Armadura de Tecido do Gladiador Corrompido"] = {
330935,
},
["Fissura Gélida"] = {
330953,
330954,
330956,
341854,
},
["Estilhaço de Congelar Alma"] = {
330958,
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
["Propágulo de Semente Selvagem"] = {
330984,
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
["F4L-1NCE"] = {
330997,
331007,
},
["Retornar ao Andar"] = {
331004,
},
["Grude Nojentinho"] = {
331008,
331123,
331125,
},
["Tempestade Variólica"] = {
331011,
},
["Counterspell (DNT)"] = {
331013,
331059,
332136,
332143,
},
["Pústula Borbulhante"] = {
331016,
335966,
},
["Manifestação do Pavor"] = {
331017,
331018,
331019,
340759,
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
["Lançar Gosma"] = {
331067,
331068,
331069,
331245,
331246,
331248,
331270,
331271,
331274,
331292,
331293,
331305,
331481,
340313,
340314,
340315,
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
["Test Swim Animation 02"] = {
331109,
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
["GGO - Test Spell - Vertical Impact"] = {
331124,
},
["Supergrude Nojentinho"] = {
331126,
331127,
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
["Bomba de Raiz"] = {
331150,
331257,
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
339391,
339392,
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
331269,
336745,
336746,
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
1217303,
},
["Dor Compartilhada"] = {
331217,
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
472833,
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
331250,
331326,
469575,
},
["Conexão Profunda"] = {
331249,
331251,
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
["Rastreador de Demônio de Pedra"] = {
331263,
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
["Oribos Teleport to Bastion TEMP"] = {
331323,
},
["Oribos - Portal Between Floors - Bastion - TEMP"] = {
331324,
},
["Oribos Teleport to Revendreth TEMP"] = {
331328,
},
["Oribos - Portal Between Floors - Revendreth - TEMP"] = {
331329,
},
["Oribos Teleport to Ardenweald TEMP"] = {
331330,
333645,
},
["Oribos - Portal Between Floors - Ardenweald - TEMP"] = {
331331,
},
["Cuspe da Morte"] = {
331332,
331333,
331336,
},
["Oribos Teleport to Maldraxxus TEMP"] = {
331334,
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
["Gerar Alma Aprisionada"] = {
331342,
},
["Almas Abundantes"] = {
331345,
},
["Frenesi Irrefreável"] = {
331347,
},
["Gerar Alma Sepultada"] = {
331348,
},
["Reserva do Embaixador"] = {
331354,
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
["Salva de Setas Espectrais"] = {
331377,
},
["Kyrestia, a Primogênita"] = {
331378,
},
["Lubrificar"] = {
331379,
},
["Nível de Limpeza"] = {
331380,
336477,
},
["Escorregou"] = {
331381,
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
["Capacitor Volátil"] = {
331396,
331398,
},
["Manto Evasivo"] = {
331401,
},
["Tutuzinho"] = {
331403,
331427,
331437,
331438,
},
["Disfarce de Constructo"] = {
331404,
331630,
},
["[DNT] Ping Aspirant"] = {
331405,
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
["GGO - Test Breath - Channel"] = {
331410,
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
["Coletar Estígia Derretida"] = {
331434,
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
["Gerar Grânulo da Morte"] = {
331451,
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
["Gerar Estígia Derretida"] = {
331459,
331468,
331867,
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
331484,
331485,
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
337539,
},
["Investida Valorosa"] = {
331494,
331495,
331496,
331498,
},
["Signo da Clareza"] = {
331499,
331500,
331501,
331551,
331553,
},
["Devos"] = {
331505,
},
["Remover Berço Espiritual"] = {
331509,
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
["Aprimorar Porta-almas"] = {
331516,
331571,
},
["O Chamado dos Cavaleiros"] = {
331519,
},
["[DNT] Event: Sylvanas/Jailer"] = {
331522,
},
["Indenização"] = {
331527,
345811,
},
["Dose Corrosiva"] = {
331528,
331535,
331536,
},
["Chute Merecido"] = {
331529,
},
["Lâmina Venenosa"] = {
331530,
},
["Como um Sapo"] = {
331533,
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
["EXPLODIR!"] = {
331543,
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
["Agente do Caos"] = {
331576,
331866,
338836,
},
["Mestres do Passinho"] = {
331577,
331868,
346035,
},
["Amizades subterrâneas"] = {
331579,
},
["Preparo Minucioso"] = {
331580,
},
["Apuros Familiares"] = {
331582,
},
["Duelista Inabalável"] = {
331584,
382904,
384305,
},
["Concentrar Ânima"] = {
331585,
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
339525,
339527,
343749,
343750,
343751,
344366,
},
["Caçador de Emoções"] = {
331586,
331939,
377964,
456087,
},
["[DNT] Event: Souls"] = {
331587,
},
["Calcinar Almas"] = {
331592,
331604,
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
331609,
332328,
333882,
333940,
},
["Aditivo Carregado"] = {
331610,
332336,
},
["Ferrolho de Aço d'Alma"] = {
331611,
332505,
332506,
332507,
332542,
},
["Núcleo de Globo Flutuante Faiscante"] = {
331612,
332423,
},
["Método de Acerto"] = {
331620,
331622,
383696,
},
["Feitiço da Corrente Arrebentada"] = {
331628,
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
331638,
331639,
334741,
334742,
334743,
334824,
347425,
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
331664,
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
["Destruir Núcleo Forjado em Almas"] = {
331674,
331732,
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
["Blocker Aura: Spell 1 [DNT]"] = {
331693,
},
["Blocker Aura: Spell 2 [DNT]"] = {
331694,
},
["Blocker Aura: Spell 3 [DNT]"] = {
331696,
},
["[DNT] Summon Draven Lift"] = {
331700,
},
["Carta Escarlate"] = {
331702,
331704,
331705,
331706,
331708,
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
["Tiro Interruptivo"] = {
331717,
331719,
},
["Inevitável (Reiniciar Provocar)"] = {
331722,
},
["Plumagem Resiliente"] = {
331725,
337697,
338019,
},
["Materiais Regenerantes"] = {
331726,
332744,
332766,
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
["Teach Legendary Powers (DNT)"] = {
331736,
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
["Teste de Fé"] = {
331754,
331843,
342932,
342945,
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
347064,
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
331781,
},
["Montar Esfolasa"] = {
331780,
},
["Convocação da Perda"] = {
331782,
331783,
331784,
331785,
331786,
331787,
331788,
331789,
331790,
331791,
345001,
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
331800,
331801,
331803,
331804,
331805,
331806,
331807,
331808,
331809,
331810,
345000,
},
["Rajada Luminosa"] = {
331812,
},
["Massacre Divino"] = {
331813,
331814,
331815,
331817,
},
["Que Venha o Príncipe"] = {
331816,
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
["Estouro Radiante"] = {
331845,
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
["Conflagração Craniana"] = {
331865,
},
["Insígnia de Feério Noturno"] = {
331869,
},
["Toque da Peste"] = {
331871,
331874,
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
["Amplidão Horrenda"] = {
331895,
331925,
},
["Tacar Lodo"] = {
331906,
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
1239087,
1239088,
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
331959,
334974,
390283,
1242078,
1282554,
},
["Adversário"] = {
331934,
},
["Amálgama de Pecado"] = {
331936,
331938,
331940,
331941,
331943,
331944,
331945,
331946,
331947,
331948,
331949,
331950,
331951,
331952,
331953,
331954,
331955,
331956,
331957,
331958,
332085,
332086,
332087,
332088,
332089,
332090,
332091,
332092,
332093,
332094,
332095,
332096,
332097,
332098,
332099,
332100,
332101,
332102,
332103,
332104,
332105,
332106,
332107,
332108,
332109,
332110,
332111,
332112,
332113,
332114,
332115,
332116,
332117,
332118,
332119,
332120,
332122,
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
["DNT WIP"] = {
331973,
},
["Poção de Cura de Alma Elevada"] = {
331974,
},
["Poção de Mana de Alma Elevada"] = {
331978,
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
["Reflection of Guilt Cosmetic Missile"] = {
331985,
},
["Correntes da Supressão"] = {
331986,
339274,
339288,
339289,
339305,
339306,
339307,
366287,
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
336231,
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
332002,
333527,
},
["Theater of Pain Wing Boss Defeated Conversation 02"] = {
332003,
},
["[DNT] Validated Accept Conversation"] = {
332005,
},
["Réquiem do Chamabruma"] = {
332077,
},
["Marcha do Chamabruma"] = {
332078,
},
["Balada do Chamabruma"] = {
332079,
},
["Theater of Pain Wing Boss Defeated Conversation 03"] = {
332080,
},
["Bile Dissolvente"] = {
332082,
},
["Ciclo de Autolimpeza"] = {
332084,
},
["Bloqueio Sagrado"] = {
332121,
},
["Horrorscape - TESTING"] = {
332131,
332132,
},
["Pedra de Pecado Esfacelada"] = {
332134,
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
348768,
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
332289,
332293,
332399,
332442,
},
["Devoração em Massa"] = {
332181,
332273,
332292,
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
["Equipamento do Rincão do Exílio"] = {
332194,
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
335177,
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
332207,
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
["Corrente de Gargono Enferrujada"] = {
332211,
},
["Emissor Oculto"] = {
332212,
},
["Creme Facial Luzente"] = {
332214,
},
["Ring Credit"] = {
332215,
345618,
},
["Estridor-do-vale Ciscador"] = {
332218,
},
["Cancelar: Tudo"] = {
332221,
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
["Óleo Essencial"] = {
332232,
332234,
},
["Guiiinch!"] = {
332235,
},
["Agarrão Lodoso"] = {
332236,
},
["Evocar Silvar"] = {
332240,
335579,
},
["Runicervo Folhumbra"] = {
332243,
},
["Runicervo do Arauto do Despertar"] = {
332244,
},
["Runicervo Filho do Inverno"] = {
332245,
},
["Runicervo Folhumbra Encantado"] = {
332246,
},
["Runicervo do Arauto do Despertar Encantado"] = {
332247,
},
["Runicervo Filho do Inverno Encantado"] = {
332248,
},
["Corredor Brumescente"] = {
332252,
},
["Mariposa-de-ardena Esvoaça-ocaso"] = {
332256,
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
["Possession (DNT)"] = {
332285,
},
["Fallen Tree - Heart - Personal Phase"] = {
332287,
},
["[DNT] Maw Effect"] = {
332290,
},
["Essência Devorada"] = {
332291,
1262534,
},
["Fome Crescente"] = {
332295,
367110,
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
332308,
342503,
},
["Bênção do Cavaleiro do Sol"] = {
332309,
},
["Proximidade Escaldante"] = {
332311,
341599,
341600,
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
["Recolher Grânulo da Morte"] = {
332315,
},
["Ceifador de Ossos"] = {
332316,
},
["Pisada Destrutiva"] = {
332318,
332358,
332845,
347761,
},
["Colheita dos Ossos"] = {
332320,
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
421752,
425145,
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
["Sopro do Draco Ancestral"] = {
332365,
332366,
332531,
332773,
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
["Extrair Mojo"] = {
332371,
},
["Detectar Ânima"] = {
332377,
332383,
332392,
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
["Comedor de Almas do Gladiador Pecaminoso"] = {
332400,
},
["Vestígio de Esperança"] = {
332401,
},
["[DNT] Teleport Maw"] = {
332405,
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
["Detonação de Ânima Volátil"] = {
332412,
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
["Sela Quente"] = {
332428,
},
["Aniquilação Concentrada"] = {
332430,
348757,
},
["Asas de Lunamora"] = {
332434,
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
["Tauralus Belicoso"] = {
332455,
},
["Tauralus Praga Pútrida"] = {
332456,
},
["Tauralus Casco Ósseo"] = {
332457,
},
["Enraivecedora"] = {
332459,
332472,
354077,
354083,
354085,
354086,
},
["Tauralus Escolhido"] = {
332460,
},
["Eco de Dresaelus"] = {
332461,
348957,
},
["Tauralus Belicoso Couraçado"] = {
332462,
},
["Tauralus Praga Pútrida Couraçado"] = {
332464,
},
["Tauralus Casco Ósseo Couraçado"] = {
332466,
},
["Tauralus Escolhido Couraçado"] = {
332467,
},
["Talhos Amplos"] = {
332473,
332499,
332503,
332752,
332768,
332771,
},
["Energia Pestilenta"] = {
332474,
},
["Teleporte de Oribos para Orgrimmar"] = {
332475,
1282337,
},
["Pingar Theotar"] = {
332476,
},
["Presa de Sangue Pustulante"] = {
332478,
},
["Espinogorja"] = {
332480,
},
["Quicada na Nuvem"] = {
332481,
338298,
},
["Javacrânio de Cutilóssea"] = {
332482,
},
["Presa de Sangue Lúrido"] = {
332484,
},
["Horn Fall (DNT)"] = {
332485,
332488,
},
["Oribos - Teleporte para Ventobravo"] = {
332487,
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
["Calibrando..."] = {
332509,
},
["[DNT] Soothe Spell Override"] = {
332511,
},
["Chamado à Ação de Bron"] = {
332514,
333950,
333961,
334048,
358136,
359384,
},
["[DNT] Success State Aura"] = {
332515,
},
["Armadura de Ânima de Centurião"] = {
332516,
},
["Prado da Morte"] = {
332517,
332523,
335180,
348761,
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
["Canhão de Ânima"] = {
332525,
356100,
},
["Raio Vitalizante"] = {
332526,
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
["Bile Necromântica"] = {
332548,
},
["Mecânica JxJ - Expressão do Chefe"] = {
332549,
},
["Toque na Alma"] = {
332550,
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
["Infligir Agonia"] = {
332560,
},
["Espelhar Teleporte"] = {
332561,
},
["Pedras de Pecado"] = {
332563,
},
["Patrol [DNT]"] = {
332564,
},
["Patrol: Proc [DNT]"] = {
332565,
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
332577,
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
["Escarne"] = {
332585,
},
["Credit: Talk to Te'zan [DNT]"] = {
332586,
},
["Ritual Estígio"] = {
332591,
353760,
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
332609,
},
["Credit Trigger Visual"] = {
332604,
},
["Percepção Penetrante"] = {
332610,
},
["Nuvem Alérgena"] = {
332613,
},
["Surto de Pestilência"] = {
332614,
332615,
332616,
332617,
348159,
},
["Dor Estilhaçante"] = {
332619,
332620,
332621,
332626,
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
332642,
418336,
425311,
},
["Tentação em Massa"] = {
332643,
337587,
},
["Glide Home Trigger Visual"] = {
332644,
},
["Sopro Empesteado"] = {
332646,
},
["Feitiçarias de Fogofrio"] = {
332651,
},
["Feitiçaria de Gelo"] = {
332652,
332653,
},
["Feitiçaria de Fogo"] = {
332654,
332655,
},
["Cuspe de Quimera"] = {
332657,
332658,
332659,
338933,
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
359868,
359869,
364138,
383070,
383073,
404496,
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
332720,
332727,
332729,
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
["Sujeira Debilitante"] = {
332731,
},
["Evocando Demônios"] = {
332732,
},
["Avivar Vingança"] = {
332733,
332738,
332741,
332765,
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
["Táticas Superiores"] = {
332753,
332922,
332926,
},
["Corpo Inquebrável"] = {
332755,
},
["Líder da Expedição"] = {
332756,
332862,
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
["Teleport: Waiter Vehicle [DNT]"] = {
332767,
},
["Harmonia Arcana"] = {
332769,
332777,
384455,
1244328,
},
["Limpeza Poderosa"] = {
332770,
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
332794,
332795,
332796,
332797,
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
333107,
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
["Aura de Ambiente de Margrave"] = {
332823,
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
351340,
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
["Tomada de Pensamento"] = {
332877,
},
["Algibeira de Pó d'Alma"] = {
332880,
},
["Stage 2 [DNT]"] = {
332881,
},
["Terrorasa Hórrido"] = {
332882,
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
["Fúria do Ceifador"] = {
332888,
332890,
332891,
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
["Estridor da Muralha"] = {
332903,
},
["Terrorasa do Ceifador"] = {
332904,
},
["Voador do Charco Derradeiro"] = {
332905,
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
["Gargono da Inquisição"] = {
332923,
},
["Atiçador Tinto de Sangue"] = {
332924,
},
["Gargono de Pecádia"] = {
332927,
},
["Sifonar Tempestade"] = {
332928,
332929,
332934,
384187,
384265,
384267,
},
["Gargono da Cripta"] = {
332932,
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
["Gargono de Batalha do Desejo"] = {
332949,
},
["Fire Proc (DNT)"] = {
332950,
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
["Marca Vulgar"] = {
333002,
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
409651,
},
["Runa do Guardião da Lâmina"] = {
333011,
333192,
333240,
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
["Gargono de Batalha Tumular"] = {
333021,
},
["Encarceramento de Jaina"] = {
333022,
},
["Gargona de Batalha Silêssa"] = {
333023,
},
["Ídolo das Almas Perdidas"] = {
333024,
},
["Devorador Leal"] = {
333027,
},
["Mitenes Amaldiçoadas"] = {
333029,
333037,
},
["Sortilégio Febril"] = {
333030,
333049,
383810,
383811,
},
["Esporos Curativos"] = {
333032,
1246010,
1256523,
},
["Olho de Vidro da Perfeição"] = {
333038,
},
["Grilhões Inquebráveis"] = {
333041,
},
["Explosão Perpétua Contida"] = {
333042,
356259,
364938,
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
333091,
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
["Movimentos Coordenados"] = {
333104,
},
["Holding Ooze [DNT]"] = {
333106,
},
["Formality: -5 [DNT]"] = {
333112,
},
["Do Ocaso à Aurora"] = {
333121,
337746,
385125,
409436,
409439,
409441,
},
["Bênção do Anoitecer"] = {
333123,
337757,
385126,
443482,
458879,
470592,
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
["Cosmetic - Slime Party Hat and Cake"] = {
333140,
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
["Cosmetic - Necromancer Party Hat"] = {
333151,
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
333199,
333216,
1306112,
1306114,
1306115,
1306117,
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
333204,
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
337260,
},
["Purificar Impurezas"] = {
333224,
},
["Raiva Imorredoura"] = {
333227,
355297,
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
["Morte Calcinante"] = {
333231,
333292,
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
["Ride Random Dancer Vehicle [DNT]"] = {
333245,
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
335623,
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
333297,
},
["Bone Spear Cosmetic"] = {
333295,
},
["Maldição da Desolação"] = {
333299,
333300,
333301,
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
["Activate Stage Element [DNT]"] = {
333310,
},
["Ampola de Substância Volátil"] = {
333311,
333379,
},
["Bênção do Rei Sol"] = {
333313,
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
356218,
358945,
364735,
},
["Manopla Manchada de Sangue"] = {
333355,
},
["Conduíte Elemental"] = {
333357,
356250,
364734,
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
333367,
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
["Teleport: Iven Vehicle [DNT]"] = {
333409,
},
["Ensaio de Dança"] = {
333410,
},
["Reverse Cast: Iven Ride [DNT]"] = {
333411,
},
["Estouro Arrogante"] = {
333427,
},
["Cobrar Preço"] = {
333435,
333436,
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
["Cuspir Doença"] = {
333479,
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
["Icor Necrótico"] = {
333492,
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
340080,
382523,
},
["Geodos de Ônix Inquietos"] = {
333512,
},
["Gerador I"] = {
333513,
333514,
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
["Bump Random Dancer [DNT]"] = {
333539,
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
["Tentáculos do Pesadelo"] = {
333561,
333608,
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
["Ritual do Osso"] = {
333604,
333613,
},
["[DNT] Teleport: Acherus"] = {
333607,
},
["[DNT] Summon Death Gate"] = {
333609,
},
["[DNT] Ping Rift"] = {
333611,
334379,
},
["[DNT] Shadow Teleport Effect"] = {
333617,
},
["Evocação de Osseína"] = {
333618,
337986,
},
["Destilação de Pecado"] = {
333620,
333621,
},
["Disfarce de Possuído"] = {
333625,
339295,
},
["Dilaceração Óssea"] = {
333630,
},
["Ecos Torturados"] = {
333631,
333632,
333633,
333634,
333637,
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
["Water Sphere (Large) [DNT]"] = {
333655,
},
["TEST - Optional Reagent Messaging (DNT)"] = {
333656,
333658,
333659,
333660,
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
["Bolha Fraquinha"] = {
333692,
403077,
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
["Ferida Debilitante"] = {
333703,
333709,
},
["Interact (Summon Gorm) [DNT]"] = {
333704,
},
["Teleport: Gorm Vehicle [DNT]"] = {
333705,
},
["Reverse Cast Ride: Gorm [DNT]"] = {
333707,
},
["Mordida Decrépita"] = {
333711,
},
["Despawn Upset House Briarbane [DNT]"] = {
333715,
},
["Impacto Perverso"] = {
333716,
},
["Baralho de Negraluna: Repouso"] = {
333721,
},
["Ânimo Renovado"] = {
333723,
},
["Ride Balthazar (DNT)"] = {
333727,
},
["Golpe Ósseo"] = {
333728,
},
["Guarda Trólico"] = {
333729,
},
["Teleporte para Tirna Vaal"] = {
333730,
},
["Repouso Gentil"] = {
333732,
},
["Teia de Repouso"] = {
333734,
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
["Burrowing [DNT]"] = {
333752,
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
333764,
345373,
},
["Cargas Distrativas"] = {
333765,
333766,
333767,
348267,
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
["Aranita Corada"] = {
333794,
},
["Iradinho"] = {
333795,
},
["Cria da Luz Vinculada"] = {
333796,
346419,
},
["Tomo Animado"] = {
333797,
},
["Recarga de Tensão Ardente/Injeção de Visgo"] = {
333798,
},
["Charcal Primordial"] = {
333799,
},
["Alma Fardada"] = {
333800,
},
["Emoção Pura"] = {
333802,
},
["Diabo de Pedra Aprisionado"] = {
333803,
},
["Mensageiro da Corte"] = {
333804,
},
["Tira de cima!"] = {
333810,
},
["Pólen Medonho"] = {
333811,
343889,
},
["Pedreco"] = {
333819,
},
["Tomo Antigo"] = {
333821,
},
["Cavalgando Baltazar"] = {
333824,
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
["Colheita Farta"] = {
333842,
333844,
},
["Pancada Desequilibrante"] = {
333845,
},
["Tinta Vermelha"] = {
333846,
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
333860,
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
["Terrorasinha Carmesim"] = {
333865,
},
["Acesso Remoto da Rede de Teleportação"] = {
333866,
},
["Rede de Teleportação - Feitiço de Rastreamento"] = {
333867,
},
["Terrorasinha Violeta"] = {
333868,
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
["Baralho de Negraluna: Putrescência"] = {
333885,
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
["Ferrete"] = {
333911,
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
455640,
455643,
455653,
455654,
455966,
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
["Mordida Elemental"] = {
333931,
},
["Flopping [DNT]"] = {
333933,
},
["Martelo da Gênese"] = {
333935,
333943,
347685,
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
["Carregando Garoupa"] = {
333952,
},
["Ping Self - In Water [DNT]"] = {
333954,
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
["Teleport: Cleaner Vehicle [DNT]"] = {
333971,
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
["Soul Absorb (DNT)"] = {
333982,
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
["Carregando Gormíneo"] = {
333992,
},
["UI: Carrying Gormling [DNT]"] = {
333993,
},
["Cancel: UI: Carrying Gormling [DNT]"] = {
333994,
},
["Ping Self - In Crate [DNT]"] = {
333995,
},
["Livro-caixa Incriminador"] = {
333996,
},
["Cabeçada Esmagadora"] = {
333997,
445581,
},
["Tunneling [DNT]"] = {
333998,
},
["Dusty Burrows - Matriarch's Den - Phase Enter"] = {
334000,
},
["Atualizar Marcador"] = {
334001,
},
["Barreira do Templo da Lealdade"] = {
334003,
},
["Salto Reverberante"] = {
334004,
334009,
334093,
334094,
334106,
334110,
334129,
337644,
339164,
339165,
342566,
344310,
},
["Pedra de Pecado Perpétua"] = {
334005,
},
["Estandarte de Guerra do Gladiador"] = {
334006,
334007,
340404,
},
["Z'rali Riding Player Mod Scale Aura"] = {
334011,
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
334040,
},
["Visibilidade de Portal"] = {
334031,
334032,
334258,
334259,
334260,
},
["Ataque Incandescente"] = {
334033,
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
["Evocar Agonia Coalescida"] = {
334041,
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
334064,
334191,
334228,
334266,
336408,
336413,
336467,
338614,
338619,
338621,
339257,
1226110,
1226111,
1226165,
},
["Soulkeeper Enter (DNT)"] = {
334074,
334075,
},
["Núcleo Sombrio"] = {
334076,
340749,
},
["[DNT] Equip Herald's Footpads"] = {
334078,
},
["Uma Canção Negra"] = {
334080,
334081,
335814,
335822,
},
["Release (DNT)"] = {
334086,
},
["Toxina Irruptiva"] = {
334089,
334090,
},
["Nevoeiro Cáustico"] = {
334091,
334092,
},
["Carry Revendreth Barrel [DNT]"] = {
334102,
},
["[DNT] Ping Hand of Courage"] = {
334104,
},
["Poder JxJ do 9.0"] = {
334108,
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
["Erupção Ecoante"] = {
334130,
},
["Runa Vantus: Sir Denathrius"] = {
334131,
334136,
},
["Runa Vantus: Guarda-caça Altimor"] = {
334132,
334137,
},
["Pernalta Tranquila"] = {
334138,
},
["Garça Perolasa"] = {
334139,
},
["[DNT] Malfunction"] = {
334140,
},
["Animácaro Devorador"] = {
334141,
},
["Saqueador Gorm"] = {
334142,
},
["Agulheiro Gorm"] = {
334143,
},
["Gorm Ferraiz"] = {
334144,
},
["Gluber na Forma de G'huun"] = {
334146,
},
["Entocador Faminto"] = {
334149,
},
["Brisa Fofa"] = {
334150,
},
["Potro Onírico Estrelado"] = {
334151,
},
["Lumídia Felpuda"] = {
334153,
},
["Esporagita Empoeirada"] = {
334154,
},
["Brilhasa Âmbar"] = {
334155,
},
["Flufa"] = {
334156,
},
["Filhote de Penuvem"] = {
334157,
},
["Guinchador-do-vale Jovial"] = {
334158,
},
["Pedrisco"] = {
334159,
},
["Esquivínio"] = {
334160,
},
["Fendas da Seta da Morte"] = {
334162,
334163,
334167,
336911,
336922,
336924,
342931,
342933,
342934,
},
["Suco Turbulento"] = {
334170,
334171,
334172,
},
["[DNT] Credit: Waystone Open"] = {
334173,
},
["Criar Apanhador de Sonhos Feério"] = {
334176,
},
["Exício da Morte"] = {
334177,
},
["Create Trigger"] = {
334178,
395866,
},
["Ondas de Escuridão"] = {
334187,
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
["Peste em Jarra"] = {
334200,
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
["Extrair Agonia"] = {
334263,
},
["Icor Cristalizado"] = {
334271,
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
470150,
470151,
470180,
470181,
470191,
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
1266186,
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
["Icor Entorpecente"] = {
334284,
334285,
},
["Controle do Espelho"] = {
334286,
},
["Antagonizar"] = {
334287,
343298,
343299,
},
["Dádiva de Paciência"] = {
334289,
},
["Dádiva de Conhecimento"] = {
334291,
},
["Luz Claudicante"] = {
334292,
},
["Sifonando Alma"] = {
334295,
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
["Polimorfia Imperfeita"] = {
334307,
},
["Tempestades em Cadeia"] = {
334308,
},
["Dádiva do Julgamento"] = {
334310,
},
["Suplício Nefasto"] = {
334311,
334339,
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
334322,
338470,
348170,
445594,
445597,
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
["Hurrumpf!"] = {
334340,
},
["Confiante"] = {
334341,
},
["Proeza Marcial Limitada"] = {
334343,
},
["Inspiração do Campo de Batalha"] = {
334344,
},
["Proeza Marcial Vasta"] = {
334345,
},
["Bravura no Campo de Batalha"] = {
334346,
},
["[DNT] Blood Splat (Purple)"] = {
334347,
},
["Bicar Semente"] = {
334348,
334350,
},
["Lendo Diário"] = {
334349,
336076,
336077,
336078,
336079,
336080,
336082,
336083,
336084,
336085,
336086,
336087,
336088,
},
["Berço da Semente Selvagem"] = {
334352,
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
["Arrasador de Clareira Espinogórjeo"] = {
334364,
},
["Muriácida Pálida"] = {
334365,
},
["Predador Pelo-rútilo Selvagem"] = {
334366,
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
334378,
},
["Libertar Espécime"] = {
334381,
},
["Falince da Lealdade"] = {
334382,
},
["[DNT] Kill Credit: Rift"] = {
334385,
},
["Falince da Humildade"] = {
334386,
},
["Habilidade do Pacto de Maldraxxus"] = {
334390,
},
["Falince da Coragem"] = {
334391,
},
["Trago do Crepúsculo Minguante"] = {
334393,
334400,
},
["Estilhaços de Empalação"] = {
334394,
334489,
435144,
},
["Combinar Ferramentas"] = {
334397,
},
["Falince da Pureza"] = {
334398,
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
["Falince da Pureza Eterna"] = {
334403,
},
["Tiro Disperso"] = {
334404,
335230,
},
["Falince da Coragem Eterna"] = {
334406,
},
["Postura Nobre"] = {
334407,
},
["Falince da Lealdade Eterna"] = {
334408,
},
["Falince da Humildade Eterna"] = {
334409,
},
["[DNT] Wrong Incense Order"] = {
334410,
},
["Semente de Pau-ferro Preservada"] = {
334412,
},
["Vela de Cuca Vermelha"] = {
334413,
},
["Impacto Congelado"] = {
334418,
334419,
},
["[DNT] Adrestes Summoned"] = {
334424,
},
["[DNT] Medium Fire Effect"] = {
334425,
},
["Barreira do Guardião"] = {
334428,
},
["Ilusão Feéria"] = {
334430,
},
["Barreira da Sentinela"] = {
334431,
},
["Estilha d'Alma"] = {
334432,
},
["Larião Brisaprata"] = {
334433,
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
["Poção da Força Incomum"] = {
334436,
},
["Pedra da Alma \"Emprestada\""] = {
334438,
},
["\"Pedra da Alma Emprestada\""] = {
334439,
},
["Resíduo de Ânima"] = {
334443,
},
["Atração Acarina"] = {
334444,
},
["Unguento do Charco Derradeiro"] = {
334448,
},
["Guincho Livre"] = {
334452,
},
["Reparos em Campo"] = {
334453,
},
["Espelhos Misteriosos"] = {
334454,
},
["Brasas Portáteis"] = {
334458,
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
["Mortívago da Restauração"] = {
334482,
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
334493,
334496,
339777,
},
["Explosão da Gorja"] = {
334497,
},
["Chapéu de Festa Rosa"] = {
334499,
355383,
},
["Poder de Bryndaor"] = {
334501,
334502,
},
["Vínculo do Guarda-caça"] = {
334504,
334671,
334685,
335118,
344384,
344388,
344394,
344400,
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
["Glutônico"] = {
334511,
},
["Órgão Devorador Gosmento"] = {
334512,
345687,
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
334525,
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
334536,
334669,
334679,
},
["Máscara de Festividade Feéria"] = {
334537,
},
["Enfraquecer Magia"] = {
334538,
},
["Investida Vorkai"] = {
334539,
334699,
334700,
334702,
334715,
},
["Técnicas de Trapaça"] = {
334540,
},
["Maldição da Petrificação"] = {
334541,
1231867,
},
["_JKL - Favorite Auto Test"] = {
334543,
},
["Caixote Sobressalente"] = {
334545,
},
["Coroa do Íntegro"] = {
334548,
},
["Coração do Brasão: Missão Cumprida"] = {
334557,
},
["Credit - Rury Agrees [DNT]"] = {
334560,
},
["Tiro Medonho"] = {
334567,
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
334575,
407590,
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
334580,
350914,
},
["Benesse de Koltirus"] = {
334583,
334584,
},
["Tirano Vinculado"] = {
334585,
},
["Armadilha de Ta'saran"] = {
334587,
334588,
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
334625,
334626,
343481,
1236343,
},
["Baú Esquivo das Fadas"] = {
334627,
},
["Conduítes Estilhaçados"] = {
334630,
334718,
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
["Nuvem de Cinzas"] = {
334645,
334647,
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
["Cinzas Ofuscantes"] = {
334667,
},
["Trigger: Cancel [DNT]"] = {
334668,
},
["Lançar Armadilha de Espreita-almas"] = {
334670,
347412,
},
["Alma Enleada"] = {
334672,
},
["Crônicas Ciclônicas"] = {
334677,
334680,
},
["Back to Lily Pad (DNT)"] = {
334682,
},
["Captura"] = {
334690,
334940,
334950,
335011,
336121,
336122,
336187,
345178,
357094,
444432,
444436,
451516,
451517,
451519,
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
334724,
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
["Impacto Desesperador"] = {
334733,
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
["Vultos de Bargast"] = {
334757,
334758,
334759,
334785,
335301,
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
334765,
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
334768,
386859,
400657,
},
["Hemorragia Cardíaca"] = {
334771,
},
["Coesão da Ala"] = {
334776,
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
["Penuvem Dourado"] = {
334789,
},
["Barreira da Morte-viva"] = {
334791,
},
["Comandar Bargast"] = {
334792,
335126,
},
["Evocar Terogarra Prateado"] = {
334793,
},
["Energia Sanguínea"] = {
334795,
1284727,
},
["Zibelina"] = {
334796,
},
["Serpentinha Ofuscama"] = {
334798,
},
["Blood Beam (DNT)"] = {
334799,
},
["Presença Inspiralada"] = {
334802,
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
["Bola de Fogo de Rato-da-gorja"] = {
334823,
},
["Ping Niya"] = {
334830,
},
["Bênção de Niya"] = {
334832,
},
["Fibra Enriquecida"] = {
334833,
},
["Fetiche Imbuído"] = {
334835,
},
["Trôpego Reanimado"] = {
334836,
},
["Evoca um Horror Claudicante Reanimado"] = {
334837,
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
["Evocação Necrótica"] = {
334844,
334846,
},
["Pés Gélidos"] = {
334845,
334849,
334866,
396713,
407581,
407582,
407648,
417568,
},
["Cancel High and Dry (DNT)"] = {
334847,
},
["Treinamento de Gargono"] = {
334850,
},
["Necroimpacto"] = {
334851,
},
["Uivo Petrificante"] = {
334852,
334889,
334919,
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
334863,
334864,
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
334882,
347411,
1215415,
1216729,
},
["Investida Vitoriosa"] = {
334879,
},
["Cloned Slime Perimeter (DNT)"] = {
334880,
},
["Convocação de Guerra"] = {
334885,
},
["Reflexão Desesperadora"] = {
334886,
},
["Desespero Duradouro"] = {
334887,
},
["Monstruosidade Frenética"] = {
334888,
334895,
334896,
},
["Estelifólia Lazúli"] = {
334891,
},
["Estilhaços de Pedra"] = {
334893,
385657,
397217,
},
["Fungonírio Sarapintado"] = {
334894,
},
["Tormento da Alma"] = {
334897,
343129,
343130,
1216298,
1253700,
1253703,
},
["Certeza da Morte"] = {
334898,
},
["Bola de Visgo"] = {
334902,
334903,
},
["Ataque de Xândria"] = {
334904,
334905,
},
["[DNT] Gateway Shard Active Visual"] = {
334906,
},
["Atmosfera Opressiva"] = {
334909,
334952,
334955,
},
["Gerar Estado Morto (Sem Anim)"] = {
334911,
},
["Arma de Haste"] = {
334922,
},
["Ranho Horrendo"] = {
334926,
334928,
},
["[DNT] Ping: Bridge Reached"] = {
334931,
},
["Ira Transbordante"] = {
334935,
334937,
337995,
},
["Ping Healer"] = {
334946,
},
["Cria Colossal"] = {
334947,
},
["Deslocamento Espacial"] = {
334951,
1216559,
},
["Evocar Sentinela Ryleth"] = {
334954,
},
["Cosmetic - Drust Soul Shade"] = {
334958,
},
["Ressonância Harmônica"] = {
334959,
},
["Chamas da Coragem"] = {
334962,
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
["Evocar Libélume Azul"] = {
334982,
},
["Evocar Serpe Aetérea Azul"] = {
334985,
},
["Libélume Prestativa"] = {
334987,
},
["Aniquilação da Peste"] = {
334988,
342751,
},
["Evocar Libélume Rosa"] = {
334989,
},
["Evocar Tartalisca-dragão Oliva"] = {
334991,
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
334999,
335000,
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
["Espetáculo Arrogante"] = {
335020,
},
["Ânima Volátil"] = {
335021,
341215,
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
["Iniciar Conversa de Escolha do Pacto"] = {
335029,
},
["Orgulho Tóxico"] = {
335030,
335031,
},
["[DNT] Event - Waystone Charged"] = {
335037,
},
["Caçador de Pecados"] = {
335038,
335114,
335115,
335116,
335304,
},
["Impacto do Pedaço de Madeira"] = {
335039,
},
["Carne Ártica"] = {
335040,
},
["Maldracita Carregada"] = {
335041,
},
["Comandar Esqueletos"] = {
335042,
335089,
350240,
},
["Baluarte do Golias"] = {
335047,
338639,
},
["Evocar Tartalisca Conchaprata"] = {
335050,
},
["Essência do Fogo da Morte"] = {
335051,
},
["Aflições Desenfreadas"] = {
335052,
},
["Filhote Pata-d'ouro"] = {
335053,
},
["Brasa Levemente Faiscante"] = {
335054,
335057,
},
["OdC: Pontos definidos (0)"] = {
335058,
},
["Evocar Vulpin Laranja"] = {
335060,
},
["Evocar Vulpin Vermelho"] = {
335062,
},
["Ânima Cristalizante"] = {
335068,
335074,
},
["Marcador de Energia Negativa"] = {
335069,
345693,
},
["Poder Subjugador!"] = {
335072,
},
["Marreta Cristalina de Forja"] = {
335073,
},
["Randomize Name: Violence (Expelled) [DNT]"] = {
335075,
},
["Pernalta Dourado"] = {
335076,
},
["Randomize Name: Gluttony (Expelled) [DNT]"] = {
335078,
},
["Revestimento de Maldracita"] = {
335079,
},
["Evocar Garça Prateada"] = {
335080,
},
["Maldracita em Recarga"] = {
335081,
},
["Pernalta Devorado"] = {
335083,
},
["Correntes do Carcereiro"] = {
335084,
335086,
338906,
},
["Índigo"] = {
335085,
},
["Potro Celestial Voluntarioso"] = {
335087,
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
["Abrasante"] = {
335099,
},
["Engolidor Impressionável"] = {
335102,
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
335119,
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
335129,
},
["Salto do Visgo"] = {
335128,
},
["Acumulador de Material Aquoso"] = {
335130,
335708,
},
["Criar Mochila"] = {
335131,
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
["Recomposição Óssea"] = {
335143,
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
["Correntes à Direita de Kael'thas"] = {
335185,
},
["Correntes à Esquerda de Kael'thas"] = {
335186,
},
["Batida Glutônica"] = {
335187,
335193,
1216009,
1216013,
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
["Moldacarne Aprimorado"] = {
335199,
},
["[DNT] Summon Kleia and Uther"] = {
335207,
335213,
},
["Covered in Muck [DNT]"] = {
335212,
},
["Saltador"] = {
335214,
1305392,
},
["Gancho de Locomoção"] = {
335216,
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
335229,
385840,
},
["Jaganata Cinzento"] = {
335232,
335234,
392536,
392537,
},
["Esmagamento Devorador"] = {
335233,
339891,
1216012,
1221152,
1221170,
1221174,
},
["Conjunto de Espelhos Móveis"] = {
335238,
335265,
},
["A Muralha"] = {
335239,
},
["Sede de Ânima"] = {
335240,
335432,
335434,
},
["Urna Cinzenta"] = {
335241,
335446,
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
["Lembranças Constringentes"] = {
335251,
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
["Seta Perjura"] = {
335268,
},
["Senhor da Batalha"] = {
335274,
346369,
346370,
386630,
386631,
386632,
},
["Coletor de Dízimo"] = {
335276,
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
["Energia dos Vultos de Bargast"] = {
335302,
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
335322,
335324,
335375,
335377,
335396,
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
400951,
1256912,
},
["OdC: Adicionar pontos (1000)"] = {
335333,
},
["Quebrafé"] = {
335344,
357727,
361815,
361816,
361817,
361818,
364237,
},
["Erupção Voraz"] = {
335351,
335445,
335447,
1236586,
1236638,
1239791,
1239794,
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
1231497,
1240377,
1285031,
},
["Ânima Devorada"] = {
335370,
342694,
350010,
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
["Batida Necrótica"] = {
335399,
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
["Lira Eônica"] = {
335437,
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
335449,
},
["Rastejante Cinzento"] = {
335450,
},
["Oportunista"] = {
335451,
335452,
427054,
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
["Golpe Persistente"] = {
335458,
},
["Corrente Restritiva"] = {
335465,
335476,
},
["[DNT] Anima Crystal Shard Complete 01"] = {
335466,
},
["Alma Fatigada"] = {
335474,
335737,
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
["Cara de Morcego"] = {
335484,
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
335495,
335518,
335519,
335521,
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
["Ânima Restante"] = {
335552,
},
["Missão Rastreador de Kaletar"] = {
335554,
},
["Cadência de Fujieda"] = {
335555,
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
356264,
364741,
},
["Causa Mortis"] = {
335567,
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
["Estrela Guia do Ascendente"] = {
335576,
},
["Vigília do Sábio"] = {
335577,
335704,
335839,
335842,
347580,
347581,
},
["Véspera da Clareza"] = {
335578,
335812,
347628,
356503,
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
346446,
348969,
348974,
353591,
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
338127,
1239928,
1239929,
},
["Determinação do Berserker"] = {
335594,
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
338075,
},
["Criação: Patuá da Persistência"] = {
335605,
},
["Marcado para Coleta"] = {
335606,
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
["Ânima coletada"] = {
335610,
},
["Cápsula de Puro Luar"] = {
335611,
335614,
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
338130,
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
["Patuá de Bônus 5"] = {
335624,
},
["[DNT] Anima Crystal Shard Complete 27"] = {
335625,
},
["Patuá do Foco"] = {
335626,
335845,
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
["Pergaminho de Teleporte: Teatro da Dor"] = {
335671,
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
["Outra Metade"] = {
335691,
},
["Lançar-reverso outra metade (CRIADOR DEMÔNIO)"] = {
335692,
},
["Descansado"] = {
335693,
},
["Explosão de Dor"] = {
335694,
},
["Criação: Kit do Ferreiro Kyriano"] = {
335696,
},
["Carregamento Protegido"] = {
335697,
335815,
335819,
},
["Braço de Oonar"] = {
335698,
},
["Signo das Memórias Assombrosas"] = {
335700,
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
["O Comando do Carcereiro"] = {
335710,
},
["Desespero profundo"] = {
335713,
},
["Convergência Harmônica"] = {
335714,
},
["Seguidor: Citéquio"] = {
335715,
},
["Represália"] = {
335718,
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
["Tuscosso Corpulento"] = {
335753,
},
["Rolo de Fio"] = {
335754,
335757,
},
["Tuscosso Pernicioso"] = {
335755,
},
["Reverberação Sísmica"] = {
335758,
335759,
335760,
382956,
424889,
},
["Teceteia Luminosa"] = {
335762,
},
["Tocando uma Canção"] = {
335763,
},
["Filossinho"] = {
335764,
},
["Cospeçonha Ligeiro"] = {
335765,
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
350028,
350030,
350033,
350035,
353986,
353987,
353991,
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
346694,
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
["Busca por Dárion"] = {
335785,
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
335806,
335809,
335816,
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
["Toada Límpida"] = {
335820,
335821,
335826,
},
["Anima Ring [DNT]"] = {
335823,
},
["Enfeitiçar Fera"] = {
335825,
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
383269,
383313,
1242218,
1263602,
},
["Findolória"] = {
335840,
335851,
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
335852,
335854,
},
["Teleporte do Corretor"] = {
335855,
},
["Ride dragon [DNT]"] = {
335860,
},
["Óleo da Força Etérea"] = {
335861,
},
["Destruir Pedra de Pecado"] = {
335862,
},
["Bomba de Larvas"] = {
335865,
335866,
335867,
335869,
335877,
336417,
344005,
},
["Pedrada de Pecado"] = {
335868,
},
["Quest Complete: Ancient Sinstone [DNT]"] = {
335871,
},
["Elegia Crepuscular"] = {
335875,
},
["Esporear Roca"] = {
335876,
},
["Infestação Perdurável"] = {
335881,
335882,
340648,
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
335886,
382020,
},
["Pós-extensão Sombria"] = {
335887,
},
["Núcleo Marítimo Primevo"] = {
335889,
382045,
},
["Voar para Fora da Extensão Sombria"] = {
335890,
},
["Totem das Marés do Andarilho Espiritual"] = {
335891,
335892,
404522,
404523,
},
["Concentração Natural de Jonat"] = {
335893,
335894,
347815,
},
["Atuadores de Lava Primevos"] = {
335895,
335896,
},
["Ossos de Lobo do Mandingueiro"] = {
335897,
},
["Engolidor de Mensageiros"] = {
335898,
},
["Legado da Bruxa Glacial"] = {
335899,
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
335956,
},
["Membros Congelados"] = {
335946,
},
["[DNT] Heraclor Kills a Unit"] = {
335950,
},
["Borbotão Devorador"] = {
335954,
335968,
},
["Memória"] = {
335957,
335967,
336285,
442980,
443034,
443060,
457305,
457321,
457876,
1304189,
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
["Melvino Arredio"] = {
335969,
},
["Cancel Stand Here [DNT]"] = {
335971,
},
["Larva de Piolho-da-peste"] = {
335972,
},
["Evocar Colisão de Barricada"] = {
335973,
},
["Larva de Piolho-de-defunto"] = {
335974,
},
["Farol da Coragem"] = {
335975,
},
["Larva Devoradora"] = {
335977,
},
["Espinha Retorcida"] = {
335979,
},
["Coluna Vertebral"] = {
335980,
338057,
},
["Febre da Peste"] = {
335982,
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
["Cogumente Enevoado"] = {
335996,
},
["Ira Abrasadora"] = {
335997,
336000,
336004,
336007,
336008,
},
["Remove final Barrier - Event [DNT]"] = {
336001,
},
["Ira da Rainha"] = {
336003,
336006,
},
["O Penitente"] = {
336009,
336011,
},
["Remove: 1 Extra Invitation [DNT]"] = {
336013,
},
["Limpar Batalha"] = {
336017,
},
["Micromante"] = {
336020,
},
["Óleo Invertebrado"] = {
336021,
},
["Antena de Lodo"] = {
336022,
},
["Chefe 01 RP Investir contra o Dest"] = {
336023,
},
["Unha do Pé"] = {
336024,
},
["Chefe 01 RP Derrubar"] = {
336025,
},
["Cogufiltro Pregueado"] = {
336026,
},
["Desnortelo Fibroso"] = {
336027,
},
["Empachumelo Pesado"] = {
336028,
},
["Ma'nolama"] = {
336030,
338058,
},
["Zumbidor Asquerasa"] = {
336031,
},
["Vômito Incontrolável"] = {
336033,
},
["Rastreador de Missão de Ispirião"] = {
336035,
},
["Rasga-medula"] = {
336036,
},
["Barreira do Oblívio"] = {
336037,
},
["Esfolasa Implume"] = {
336038,
},
["Esfolasa Repulsivo"] = {
336039,
1263383,
},
["Inchaço do Empachumelo"] = {
336040,
},
["Rocarne Serrosso"] = {
336041,
338052,
},
["Roca-da-morte Gigante"] = {
336042,
},
["Vertigem do Cogumente"] = {
336043,
},
["Enjoo do Desnortelo"] = {
336044,
},
["Roca-da-peste Predadora"] = {
336045,
},
["[DNT] Create Items"] = {
336049,
},
["Aura: Do Things After Exit Scenario [DNT]"] = {
336050,
},
["Jorro Virulento"] = {
336051,
336052,
336056,
},
["Destruir Barricada"] = {
336053,
336634,
},
["Espreitador da Floresta"] = {
336054,
},
["Habilidades de Sobrevivência"] = {
336055,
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
336063,
336065,
378268,
378269,
},
["Galganoite Inabalável"] = {
336064,
},
["Clareza da Mente"] = {
336067,
},
["Nuvem Refletora"] = {
336069,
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
336113,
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
["Casulo de Ânima Instável"] = {
336108,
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
359902,
359904,
359905,
},
["Potencialização Ritual"] = {
336117,
336119,
1289191,
1289234,
1307171,
},
["Carregar Bolsa de Gorm"] = {
336118,
},
["Gormônios"] = {
336123,
},
["Adição"] = {
336124,
464659,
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
["Prisma da Chama Sombria"] = {
336142,
336143,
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
["Viagem Veloz"] = {
336159,
},
["Serviço Expresso"] = {
336160,
},
["Bruma Profunda"] = {
336177,
},
["Veste do Colaborador"] = {
336178,
},
["Joyful Aura (DNT)"] = {
336179,
},
["Explosão de Desespero"] = {
336183,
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
["Erupção Basáltica"] = {
336206,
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
336219,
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
["Desespero Ecoante"] = {
336228,
},
["Tiro do Duelista"] = {
336234,
},
["Mexericos"] = {
336238,
336391,
336457,
},
["Sombra Reconfortante"] = {
336239,
336808,
336885,
},
["Paladar Refinado"] = {
336243,
},
["Sinal de Agradecimento"] = {
336245,
337470,
337471,
},
["Pisão Viscoso"] = {
336246,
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
["Cuspida Grudenta"] = {
336252,
},
["Arremesso de Gosma"] = {
336253,
468725,
},
["Secreção de Muco"] = {
336255,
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
336266,
336267,
336269,
373474,
373475,
},
["Raiva Transbordante"] = {
336270,
},
["Evocar Orbe de Teleporte"] = {
336275,
},
["Ira Explosiva"] = {
336277,
336279,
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
["Aranita Sangrinante"] = {
336311,
},
["Aparato Harmonioso"] = {
336314,
},
["Aranitas Bebês"] = {
336320,
},
["Teleport From Finale Scenario [DNT]"] = {
336324,
},
["Chaleira da Sorte do Truco"] = {
336325,
},
["Depositar Ânima"] = {
336327,
336456,
336767,
345706,
347555,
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
["Sifão de Almas"] = {
336347,
336348,
418617,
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
["Estimulante Instável"] = {
336369,
},
["Sombras Cauterizantes"] = {
336370,
336373,
459990,
459992,
},
["Resistência Crítica"] = {
336371,
336372,
},
["Visgo Ardente"] = {
336374,
395948,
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
["Estígia Instável"] = {
336383,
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
["Prever Morte"] = {
336409,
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
["Faísca da Morte"] = {
336412,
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
["Cristalização em Massa"] = {
336448,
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
["Frio Inexorável"] = {
336460,
},
["Met Marasmius (DNT)"] = {
336462,
},
["Impacto de Óleo do Núcleo Sombrio"] = {
336463,
},
["Credit - Met Marasmius [DNT]"] = {
336464,
},
["Escudo de Luz Pulsante"] = {
336465,
336850,
},
["Convocação de Aperto Congelado"] = {
336468,
},
["Câmara dos Céus"] = {
336470,
},
["Núcleo Arrefecedor"] = {
336472,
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
450814,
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
["Reflexão Cristalina"] = {
336507,
336509,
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
336514,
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
["Benefício: Espelho da Vaidade"] = {
336527,
},
["Benefício: Bonecos de Treinamento"] = {
336528,
},
["Benefício: Benefício 18"] = {
336529,
},
["Benefício: Benefício 19"] = {
336530,
},
["Benefício: Gadiço"] = {
336531,
},
["Benefício: Benefício 21"] = {
336532,
},
["Visões de Sir Denathrius"] = {
336533,
},
["Benefício: Chapéu Festivo do Arauto da Festa"] = {
336534,
},
["Benefício: Benefício 24"] = {
336535,
},
["Benefício: Benefício 25"] = {
336536,
},
["Benefício: Benefício 26"] = {
336537,
},
["Benefício: Benefício 27"] = {
336538,
},
["Benefício: Benefício 28"] = {
336539,
},
["Benefício: Benefício 29"] = {
336540,
},
["Benefício: Benefício 30"] = {
336541,
},
["Aperto da Profundeza"] = {
336543,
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
336560,
336599,
336631,
337492,
337494,
337495,
358116,
358117,
358118,
},
["Ânima Abrasadora"] = {
336563,
},
["Martelo da Purificação"] = {
336566,
},
["Uivo Discordante"] = {
336567,
},
["Mordida de Gelo"] = {
336569,
},
["Ira Íntegra"] = {
336578,
},
["Estilha do Bosque Murcho"] = {
336586,
336587,
},
["Fronde do Arauto do Despertar"] = {
336588,
},
["Vigília da Guarda da Rainha"] = {
336592,
336595,
336791,
},
["Bug - Track target in channel issue"] = {
336594,
},
["Ofensiva Coordenada"] = {
336598,
336602,
},
["Gritos Rompantes"] = {
336601,
},
["Desbloquear Conduíte"] = {
336604,
},
["Disparo Medonho"] = {
336605,
},
["Raiz de Peneira-d'alma"] = {
336606,
336608,
336609,
336610,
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
["Tubulação Visgosa"] = {
336626,
347552,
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
336837,
337493,
337497,
358085,
358086,
358091,
358093,
358105,
440311,
440313,
440314,
440315,
440316,
440317,
454783,
},
["Sextante Calibrado"] = {
336643,
},
["Ride Runestag (DNT)"] = {
336644,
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
["Chaleira Formal"] = {
336676,
336689,
},
["Chá Formal de Estefano"] = {
336681,
},
["Choose Teapot [DNT]"] = {
336686,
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
["Lixo Pútrido"] = {
336710,
336712,
336713,
336715,
341242,
},
["Recipiente de Ânima Perigoso"] = {
336711,
},
["Poção de Fortificação"] = {
336714,
},
["Osteoplacas Fulgurantes"] = {
336716,
},
["Livro de Rituais"] = {
336717,
336718,
336719,
},
["Ritual da Fraqueza"] = {
336720,
},
["Ritual da Decomposição"] = {
336721,
436844,
},
["Ritual do Destino"] = {
336722,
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
336729,
},
["Equilíbrio Elemental"] = {
336730,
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
["Óbito Ígneo do Rompe-céus"] = {
336734,
},
["Elementos Profundamente Enraizados"] = {
336738,
378270,
},
["Lembrete Ancestral"] = {
336741,
},
["Instrumentos de Caça do Rosarães"] = {
336743,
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
["Carapaça Desestabilizada"] = {
336758,
337258,
},
["Cajado de Sarça"] = {
336760,
},
["Toque da Angústia"] = {
336763,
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
["Chave do Morta-voz"] = {
336784,
},
["Cancel Slaughter Ping"] = {
336785,
},
["Placement Visual"] = {
336786,
},
["Lançamento de Coçador de Cadáver ao Jogador"] = {
336790,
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
["Fenda Infestada"] = {
336801,
},
["Scenario Completed [DNT]"] = {
336802,
},
["Ejeção Instável"] = {
336804,
1236932,
1236933,
1237072,
1237074,
1243618,
},
["Garras Escarpadas"] = {
336810,
},
["Batida Devoradora"] = {
336811,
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
336819,
378743,
},
["Cascata Infernal"] = {
336821,
336832,
},
["Picada de Naja do Ardilante"] = {
336822,
336826,
},
["Esmagamento Debilitante"] = {
336834,
1236957,
},
["[DNT] Generic - Flying Kyrian Channel Omni Special"] = {
336836,
},
["Fome Mortal"] = {
336838,
},
["Ysera Bombing Run (DNT)"] = {
336840,
},
["Chama da Batalha"] = {
336841,
346746,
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
336844,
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
336849,
336851,
389449,
389450,
},
["Chama Mestre"] = {
336852,
},
["Ingredientes Fortificantes"] = {
336853,
336874,
},
["Colapso Devorador"] = {
336854,
337496,
345636,
},
["Ping Tender"] = {
336855,
},
["Armamento Vil"] = {
336857,
336859,
},
["Espião Possuído"] = {
336860,
},
["Núcleo de Abominação Pulsante"] = {
336864,
336865,
336871,
},
["Concentração de Brasa"] = {
336866,
},
["Tiros Sobretensos"] = {
336867,
336869,
391559,
391561,
},
["Ardil do Espreitador de Serpentes"] = {
336870,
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
336878,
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
336889,
383782,
383783,
},
["Sortilégio do Quebra-vontades"] = {
336888,
},
["Acrobacia Estonteante"] = {
336890,
336891,
},
["Caos Aterrorizante"] = {
336893,
},
["Gêmeos da Sacerdotisa do Sol"] = {
336897,
373466,
},
["Marca do Franco-atirador"] = {
336898,
},
["Golpes Desconcertantes do Caçador de Rylaks"] = {
336901,
},
["Injetores de Veneno Latente"] = {
336902,
336903,
336904,
},
["Quélara, a Muralha Laminada"] = {
336905,
336906,
},
["Fragmentos de Osso do Açougueiro"] = {
336907,
336908,
347827,
},
["O Arauto da Festa"] = {
336909,
},
["Estrutura: Poça de Dragadores"] = {
336912,
},
["Estrutura: Sala da Vigília"] = {
336913,
347294,
},
["Equipe: Decoradores Dragadores"] = {
336914,
},
["Equipe: Grupo de Apoio"] = {
336916,
},
["Equipe: Embaixador"] = {
336918,
336937,
339146,
339147,
},
["Equipe: Garçons"] = {
336925,
},
["Equipe: Leão de Chácara"] = {
336932,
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
336955,
336956,
337156,
337188,
337196,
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
["Cuspe de Brasa"] = {
336964,
},
["Dervixe de Ânima"] = {
336966,
336968,
337009,
337013,
337269,
341643,
345655,
345656,
345658,
345659,
345660,
345661,
},
["Das Cinzas"] = {
336967,
336969,
342344,
369897,
369898,
369901,
377927,
377928,
377929,
377930,
377931,
377932,
410740,
410743,
1249722,
1249723,
1249724,
},
["Armadilha Vinculadora"] = {
336971,
336975,
336991,
},
["Gritos Sobrenaturais"] = {
336972,
346652,
},
["Chãos Gélidos"] = {
336973,
},
["Loucura Guinchadora"] = {
336974,
},
["Benefício: Recepcionista"] = {
336980,
},
["Benefício: Aperitivo"] = {
336981,
},
["Benefício: Degustação de Ânima"] = {
336982,
},
["Benefício: Cadeiras Confortáveis"] = {
336983,
},
["Provocar Dor"] = {
336984,
},
["Soul Warden Spell Visual"] = {
336985,
337016,
337017,
337018,
},
["Aprimoramento: Lista de Convidados"] = {
336986,
336987,
336988,
},
["Ânima Exposta"] = {
336990,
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
["Semente de Ânima"] = {
337015,
337024,
337175,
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
["Coração do Pecado"] = {
337031,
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
337036,
337115,
337118,
341649,
344443,
344447,
},
["Ganhando Conhecimento"] = {
337039,
},
["[DNT] Generic - Kyrian Beam Channel on Stalkers"] = {
337040,
},
["Conhecimento do Ritualista"] = {
337041,
},
["Transformação Espinhosa"] = {
337042,
},
["Relíquia de Sinergia Demoníaca"] = {
337057,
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
["Salva de Setas de Cinzas"] = {
337063,
},
["Voz Esquecida"] = {
337064,
},
["Excisão"] = {
337071,
1307498,
},
["Salva do Vulto-da-morte"] = {
337072,
},
["Simpatia de Mikâniko"] = {
337076,
},
["Estima de Mikâniko"] = {
337077,
},
["Transferência Veloz"] = {
337078,
337079,
},
["Bênção de Mikâniko"] = {
337080,
},
["Credit - Convinced Nadjia[DNT]"] = {
337081,
},
["Ressonância Envolvente"] = {
337082,
},
["Cosmetic FX"] = {
337083,
337094,
},
["Técnica Acrobática"] = {
337084,
},
["Decreto: Bênção de Mikâniko"] = {
337086,
},
["Malícia Sifonada"] = {
337087,
337090,
},
["Decreto: Estima de Mikâniko"] = {
337088,
},
["Decreto: Simpatia de Mikâniko"] = {
337089,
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
["Urzedo Espinhoso"] = {
337098,
},
["Renovação do Sol Nascente"] = {
337099,
337101,
},
["Réquiem Subjugante"] = {
337102,
337109,
337112,
337121,
},
["Decreto: Bênção de Lunamora"] = {
337103,
},
["Decreto: Estima de Lunamora"] = {
337104,
},
["Decreto: Simpatia de Lunamora"] = {
337105,
},
["Agonia Perpétua de Azj'Aqir"] = {
337106,
},
["Salva de Setas Medonhas"] = {
337110,
},
["Tempestade de Ânima"] = {
337116,
337117,
362132,
362135,
364868,
365180,
365181,
365191,
366232,
366233,
366234,
},
["Cerveja Escaldante"] = {
337119,
383698,
},
["Ira Maléfica"] = {
337122,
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
337129,
342978,
343512,
343515,
},
["Vultos-da-morte"] = {
337131,
},
["Provação: Équitra"] = {
337133,
},
["Efervescência Celestial"] = {
337134,
},
["Potencial Implosivo"] = {
337135,
337139,
},
["Energia Redirecionada"] = {
337136,
337137,
382270,
382272,
},
["Chamado Medonho do Inquisidor Sombrio"] = {
337141,
337142,
342997,
},
["Amuleto de Eurídea"] = {
337143,
337150,
},
["Simpatia da Condessa"] = {
337145,
},
["Forças do Pesadelo Chifrudo"] = {
337146,
},
["Estima da Condessa"] = {
337147,
},
["Bênção da Condessa"] = {
337148,
},
["Decreto: Bênção da Condessa"] = {
337151,
},
["Decreto: Estima da Condessa"] = {
337152,
},
["Decreto: Simpatia da Condessa"] = {
337153,
},
["Concentração Inquietante"] = {
337154,
337155,
384042,
384043,
},
["Canção Pesarosa"] = {
337157,
},
["Volcano Cosmetic"] = {
337158,
},
["Núcleo Ardente da Tormentaranha"] = {
337159,
337161,
},
["Profundezas da Insanidade"] = {
337162,
383922,
},
["Evocar Mesa do Suturador"] = {
337165,
},
["Cinzas dos Azj'Aqir"] = {
337166,
},
["Loucura dos Azj'Aqir"] = {
337169,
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
["Mágoa Interminável"] = {
337189,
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
["Lenda da Garça"] = {
337201,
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
337225,
337267,
337268,
388038,
388040,
388044,
},
["Agonia Revolvente"] = {
337227,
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
["Arrancar Vitalidade"] = {
337238,
},
["Soulshaped Audience [dnt]"] = {
337239,
},
["Astúcia do Arquimago"] = {
337240,
337244,
},
["Chi Nutrimental"] = {
337241,
337242,
387765,
387766,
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
343764,
},
["Dominação Parasitária"] = {
337253,
337255,
},
["Estátua da Legião de Pedra (Masculino)"] = {
337256,
},
["Tormenta do Arauto da Luz"] = {
337257,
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
["Brasas do Traje Diabólico"] = {
337272,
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
337288,
383707,
},
["Summon Covenant Ability Bunny"] = {
337289,
},
["Despejo Poderoso"] = {
337290,
337994,
},
["Capacitor do Último Imperador"] = {
337292,
392989,
1248213,
},
["Lúpulo de Tutano"] = {
337295,
392987,
},
["Toque Fatal"] = {
337296,
394123,
450832,
},
["Deleite do Invocador"] = {
337298,
338321,
388661,
388663,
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
337307,
337308,
337309,
337311,
337312,
337316,
337318,
337321,
},
["Credit - Sootible Hat [DNT]"] = {
337314,
},
["Estouro Proteico de Gorm"] = {
337317,
},
["Travessa de Quiche de Gorm"] = {
337319,
},
["Summon Covenant Ability Aura"] = {
337320,
},
["Tática Primorosa"] = {
337322,
337323,
337324,
},
["Runecarver Break Free (DNT)"] = {
337325,
},
["Fluorescência"] = {
337327,
},
["Visgo Irradiado"] = {
337328,
},
["Visgo Hiper-reativo"] = {
337329,
343566,
343567,
343572,
343576,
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
337334,
337340,
344021,
358759,
},
["Exaustão de Beira-céu"] = {
337341,
},
["Explosão de Chi"] = {
337342,
393056,
},
["Concentração Anuviada"] = {
337343,
337476,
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
337362,
337364,
337369,
337480,
339350,
339352,
339354,
339355,
342665,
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
337397,
344781,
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
["Bafo Derradeiro"] = {
337414,
},
["Queda de Gelo"] = {
337415,
337416,
337417,
337418,
},
["Raiva Sombrafarpa"] = {
337419,
},
["Guia Recrutado"] = {
337421,
},
["Golpe Sombrafarpa"] = {
337422,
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
337473,
337992,
337993,
387991,
387994,
387995,
},
["Erupção de Granito"] = {
337474,
428703,
428706,
428709,
},
["X'anshi, a Volta do Arcebispo Benedictus"] = {
337477,
},
["Brotos Farpantes"] = {
337478,
337479,
339349,
},
["Equipamentos de Batalha de Xuen"] = {
337481,
392993,
},
["Ignição de Jade"] = {
337483,
392979,
},
["Réquiem Orfeano"] = {
337485,
337486,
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
337504,
390152,
},
["Taste Test"] = {
337505,
},
["Toast: Crasher 1 (Bar Fill) [DNT]"] = {
337507,
},
["Reservânima Explosivo"] = {
337508,
},
["Espetada Sanguínea"] = {
337510,
},
["Clarão de Brasaluz"] = {
337511,
},
["Lanterna de Luz Ardente"] = {
337512,
},
["Tempestade de Pergaminho"] = {
337513,
337530,
337531,
},
["Complete: Event (Normal) [DNT]"] = {
337514,
},
["Complete: Event (Elite) [DNT]"] = {
337515,
},
["Semprelume"] = {
337516,
},
["Lanterna de Fogo Perene"] = {
337517,
435473,
},
["Ideia Inesperada"] = {
337518,
},
["Toast: Crasher 1 (Boss) [DNT]"] = {
337519,
},
["Grito do Vigia"] = {
337520,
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
337532,
345871,
},
["Holding Mug [DNT]"] = {
337533,
345982,
},
["Bênção do Clarão Sombrio"] = {
337534,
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
337545,
337546,
389705,
393009,
},
["Teoria do Caos"] = {
337551,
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
["Poder de Shaohao"] = {
337570,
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
["O Paragão Louco"] = {
337594,
},
["Uivo Pesadelar"] = {
337598,
337635,
337640,
339367,
},
["Devoção de Uther"] = {
337600,
},
["[DNT] Channel Necromancy Omni"] = {
337602,
342326,
},
["Bomba de Ansídio"] = {
337604,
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
["Consequências Inevitáveis"] = {
337612,
337816,
1234963,
},
["Uivador Errático"] = {
337613,
348027,
356914,
},
["Uivo Errático"] = {
337614,
348029,
356915,
},
["Copie-me"] = {
337615,
},
["Filactério da Dor"] = {
337618,
},
["Escudo Kyriano Polido"] = {
337619,
},
["Forma Instável"] = {
337620,
337622,
347980,
347981,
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
337638,
345046,
383314,
403081,
416869,
},
["Sorte do Finnan"] = {
337639,
},
["Weaken [DNT]"] = {
337642,
},
["Equilíbrio Instável"] = {
337643,
344502,
},
["Farinha de Osso Quebradiço"] = {
337645,
337646,
},
["Melancolia Sobrepujante"] = {
337648,
},
["Seta Necrótica Maior"] = {
337649,
342867,
},
["Palavra do Sofrimento"] = {
337650,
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
["Tempestade Óssea!"] = {
337659,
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
["Destruição Terminal"] = {
337664,
},
["Exposto ao Perigo"] = {
337666,
344742,
},
["Summon: Gargoyle [DNT]"] = {
337669,
},
["Execução Inescapável"] = {
337677,
},
["Movimentos Graciosos"] = {
337678,
343988,
390620,
},
["Julgamento do Magistrado"] = {
337681,
337682,
},
["Núcleo Vil Errático"] = {
337685,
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
["Subjugar Presa"] = {
337690,
337691,
},
["Contrato de Mordomo"] = {
337694,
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
337716,
373452,
373453,
},
["Presa Furacórdia"] = {
337719,
337720,
337721,
348048,
348049,
348050,
},
["Cosmetic - UseStanding Breakable (Revendreth Anima, 3 sec Duration)"] = {
337722,
},
["Cosmetic - Settle Cast"] = {
337725,
},
["Expulsão Carregada"] = {
337726,
359313,
},
["Amuleto de Laceração de Kerim"] = {
337728,
},
["Laceração de Kerim"] = {
337729,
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
337734,
337735,
337758,
337769,
337776,
337975,
341868,
341869,
341870,
341901,
342142,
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
["Irapétrea"] = {
337738,
},
["Combo do Quebrador de Pedras"] = {
337739,
339645,
},
["Dilúvio Torpe"] = {
337742,
337743,
337744,
1286461,
1286464,
1290893,
},
["Enxofre Abrasador"] = {
337745,
337753,
337755,
337756,
337760,
337761,
345154,
},
["Inspiração da Luz"] = {
337748,
337749,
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
337766,
337794,
338384,
},
["Estouro de Estilhaço de Luz"] = {
337768,
},
["Anima Diverter Visual State"] = {
337771,
337772,
337773,
337774,
},
["Inflorescência da Nascente do Sol"] = {
337777,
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
337787,
372991,
372994,
},
["[DNT] Energy Level Tracking"] = {
337788,
},
["Vulto Liberto"] = {
337789,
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
337812,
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
337820,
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
["Signo Gravado do Vingador Sagrado"] = {
337831,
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
["Definir Mapa da Pedra-chave: Chaga Necrótica"] = {
337836,
},
["Segurar Firme"] = {
337837,
356151,
},
["O Sacrário do Protetor Ardente"] = {
337838,
},
["Definir Mapa da Pedra-chave: Empéstia"] = {
337839,
},
["Definir Mapa da Pedra-chave: Brumas de Tirna Scithe"] = {
337840,
},
["Definir Mapa da Pedra-chave: Salões da Expiação"] = {
337841,
},
["Definir Mapa da Pedra-chave: Torres da Ascensão"] = {
337843,
},
["Definir Mapa da Pedra-chave: Teatro da Dor"] = {
337844,
},
["Definir Mapa da Pedra-chave: O Outro Lado"] = {
337845,
},
["Definir Mapa da Pedra-chave: Profundezas Sanguinárias"] = {
337846,
},
["Baluarte da Fúria Íntegra"] = {
337847,
337848,
386652,
386653,
},
["Reino dos Reis Infinitos"] = {
337850,
},
["Reino dos Reis Antigos"] = {
337852,
},
["Manto das Chamas"] = {
337859,
338600,
343026,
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
["Piroclasma Liberto"] = {
337865,
343025,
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
["Concentração Entrópica"] = {
337874,
337876,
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
372997,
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
346489,
346492,
},
["Cicatriz Caótica"] = {
337900,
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
337918,
337919,
337920,
337922,
},
["Lacração"] = {
337921,
338056,
},
["Glândula Ácida Potente"] = {
337927,
337928,
348025,
348026,
355602,
355603,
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
337948,
372309,
372313,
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
337956,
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
346639,
},
["Ossos Endurecidos"] = {
337972,
337973,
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
["Acrescência Vital"] = {
337981,
337984,
},
["Credit - Placing Emeni's Remains [DNT]"] = {
337983,
},
["Ritual da Carne"] = {
337987,
},
["Gelo Eterno"] = {
337988,
337989,
376938,
376974,
},
["Malha Aérea"] = {
337990,
},
["First Real Scenario Done [DNT]"] = {
337991,
},
["Raiva Explosiva"] = {
337996,
337997,
413584,
},
["Cancel Flower Conversation [DNT]"] = {
337999,
},
["Furtividade de Xennir"] = {
338006,
},
["Surto Derretido"] = {
338008,
338010,
338020,
},
["Raio Absorvente"] = {
338016,
},
["Derrapada Faiscante"] = {
338017,
338112,
338114,
},
["Proteção Solitária"] = {
338018,
},
["Evocar Bron"] = {
338021,
338132,
},
["Pó de Mariposa Irritante"] = {
338023,
338024,
338027,
},
["Capa Alada Cintilante"] = {
338029,
},
["Flecha de Fumaça"] = {
338031,
338032,
},
["Patas Trovejantes"] = {
338033,
338036,
378075,
378076,
},
["[DNT] Kalisthene Cleanup"] = {
338034,
},
["Meditação Solitária"] = {
338035,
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
["Espírito Solitário"] = {
338041,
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
["Incineração Pustulante"] = {
338049,
},
["Comando do Guardião"] = {
338051,
338053,
},
["Bagata Incapacitante"] = {
338054,
338055,
},
["Saco de Doces do Biguilim"] = {
338059,
},
["[DNT] Cleanup Debuffs"] = {
338061,
},
["Estatueta de Litocarne"] = {
338062,
338065,
338066,
347982,
347983,
347984,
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
338076,
},
["Dúvida Concentrada"] = {
338080,
},
["[DNT] Initial Blistering Pool"] = {
338082,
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
["Serviçal da Praga"] = {
338109,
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
338138,
338140,
338141,
347687,
347688,
386954,
386956,
386959,
386963,
386965,
},
["Potencialização Solitária"] = {
338142,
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
338159,
338163,
338165,
338166,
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
["On Spawn, Ardenweald Soul Shader [DNT]"] = {
338310,
},
["Agarro Interminável"] = {
338311,
338312,
},
["Alma Ursina"] = {
338313,
},
["Percepções Estilhaçadas"] = {
338315,
391112,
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
376732,
390288,
},
["Aparições Assombradoras"] = {
338319,
373200,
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
338333,
373202,
373204,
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
338340,
378094,
},
["Eco Dissonantes"] = {
338342,
343144,
},
["Precipitação Pesada"] = {
338343,
338344,
},
["Oração Sagrada"] = {
338345,
372345,
},
["Concentração da Natureza"] = {
338346,
382019,
},
["Nutrido"] = {
338349,
},
["Banho de Entranhas"] = {
338353,
442530,
442603,
442604,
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
339222,
339225,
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
["Força do Sangue"] = {
338385,
},
["Serviço de Comissário: Depósito de Reagente"] = {
338386,
},
["Pedra Endurecida"] = {
338391,
},
["Reduto do Pecado"] = {
338394,
338396,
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
["Fechar Feridas"] = {
338404,
},
["Purificar Pecados"] = {
338405,
},
["Ventos Glaciais"] = {
338407,
338408,
338412,
338416,
338418,
338420,
338421,
345147,
355055,
355056,
355058,
355059,
355061,
},
["+1 Ferraria de Shadowlands"] = {
338413,
},
["Espelho da Vaidade"] = {
338414,
338443,
338497,
338585,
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
["Cofre de Sussurros Espectrais"] = {
338446,
},
["Acepipe da Alma"] = {
338447,
358523,
},
["Obliterador de Insetos"] = {
338448,
},
["Braços Esqueléticos Alongados"] = {
338449,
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
338477,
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
338501,
376905,
376907,
},
["Labareda Engarrafada de Fagulhante"] = {
338502,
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
338506,
338507,
474750,
474754,
474760,
1301638,
},
["Correntes Espectrais"] = {
338509,
338514,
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
338524,
},
["Chaga Debilitante"] = {
338516,
338523,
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
["Ilusão: Ira Pecaminosa"] = {
338542,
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
["Ilusão: Lâmina Pecaminosa"] = {
338554,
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
338582,
},
["Estátua Cinzelada"] = {
338592,
338594,
338595,
338613,
338713,
341811,
},
["Tiro Estilhaçante"] = {
338593,
340641,
},
["Revolta da Morte"] = {
338596,
391757,
401304,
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
338608,
338643,
},
["Trespassar Alma"] = {
338609,
348024,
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
338616,
338620,
338623,
353747,
353748,
353749,
},
["Guarda da Nobreza"] = {
338618,
},
["Determinação Sombria"] = {
338625,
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
["Forma de Enxame"] = {
338631,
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
["Evocar Canaz-sombra Contido"] = {
338650,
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
338657,
391969,
400320,
469012,
},
["Tragada da Concentração Profunda"] = {
338658,
},
["Canaz-sombra Roubado"] = {
338659,
},
["Increase Messy [DNT]"] = {
338660,
},
["Visão Clara de Oneth"] = {
338661,
339797,
},
["Cosmetic Steward Sunglasses"] = {
338663,
},
["Proliferação"] = {
338664,
},
["Cognição Distorcida"] = {
338666,
346468,
},
["Canaz-sombra Ocioso"] = {
338667,
},
["Pulsar Arcânico Primordial"] = {
338668,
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
["Carta Extraordinária, Primeiro-promoter"] = {
338674,
},
["Materiais de Trabalho Saqueados"] = {
338675,
},
["Absorção de Alma"] = {
338676,
},
["Hino Nathriano: Pecarde"] = {
338677,
338683,
341728,
341730,
},
["Tinta Viscosa"] = {
338682,
},
["Hino Nathriano: Perenumbra"] = {
338684,
338685,
341648,
341651,
},
["Hino Nathriano: Crespuculário"] = {
338686,
338687,
341637,
341638,
},
["Hino Nathriano: Veutrista"] = {
338688,
338689,
341714,
341715,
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
["Sementino Exuberante"] = {
338705,
347934,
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
426313,
},
["Jakamente!"] = {
338715,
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
338731,
},
["Ânima Instável"] = {
338730,
338739,
338783,
1236512,
1236513,
1236514,
1236515,
},
["Coração da Batida Eterna"] = {
338733,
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
338736,
348800,
348801,
348802,
348803,
},
["[DNT] Reality"] = {
338737,
339197,
},
["Promoção da Banda Local"] = {
338740,
},
["Chamado Divino"] = {
338741,
338748,
},
["Talho do Ceifador"] = {
338742,
},
["Sacrifício de Vitalidade"] = {
338743,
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
338751,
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
["Manto d'Alma do Assassino"] = {
338784,
},
["[DNT] Forge Stack Counter"] = {
338785,
},
["[DNT] Forge Cone"] = {
338786,
},
["Palavras Protetoras"] = {
338787,
338788,
358829,
},
["Exaustão da Forja"] = {
338789,
338790,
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
338804,
389846,
389847,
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
338829,
392410,
},
["Lição do Titã Sombrio"] = {
338831,
},
["Visão do Crescimento Interminável"] = {
338832,
},
["Consumição Voraz"] = {
338835,
349637,
445019,
445132,
},
["Regurgitação Instável"] = {
338840,
338844,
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
339239,
339240,
339241,
339252,
},
["Senhor dos Caídos"] = {
338850,
},
["Crânio Estridente"] = {
338851,
339121,
},
["Arraigar"] = {
338852,
338916,
440118,
455496,
},
["Ventos Mortiços"] = {
338854,
339039,
339040,
},
["Sementes do Pesar"] = {
338855,
},
["Réquiem do Santuário Caído"] = {
338856,
339023,
},
["Gosma Corrente"] = {
338860,
338861,
},
["Inveja Ceifada"] = {
338862,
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
369465,
369466,
426407,
426408,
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
1215674,
1216332,
1216333,
1216441,
1218516,
},
["Sujeira Concentrada"] = {
338901,
338902,
338905,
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
["Declamação"] = {
338915,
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
["Secreção Grudenta"] = {
338921,
442627,
442628,
},
["Fecho Guardalma"] = {
338922,
353743,
},
["Seta do Terror"] = {
338923,
},
["Martelo da Retaliação"] = {
338925,
338931,
338932,
390523,
405397,
},
["Sombras Ululantes"] = {
338926,
},
["Energias Curativas"] = {
338927,
},
["Pétalas Cortantes"] = {
338935,
1242912,
},
["Cortador de Folhas"] = {
338940,
338941,
},
["[DNT] Scene - Kyrian Abduction"] = {
338942,
},
["Proteção Oculta"] = {
338945,
},
["Marca da Acusadora"] = {
338947,
},
["Capa do Subterfúgio de V'lara"] = {
338948,
338949,
347985,
347986,
},
["Marca da Penitência"] = {
338950,
345709,
345710,
},
["Dissipar Proteção"] = {
338954,
},
["Injeção Ácida"] = {
338955,
},
["Evocar Xândria"] = {
338961,
},
["Ataque Farpado"] = {
338962,
338967,
370742,
441294,
},
["Confissão Sombria"] = {
338964,
338999,
339005,
},
["Corpo Efêmero"] = {
339006,
},
["Estridor Atordoante"] = {
339007,
},
["Corpo Ressonante"] = {
339010,
},
["Grande Ruptura"] = {
339012,
341784,
},
["Emanações Medonhas"] = {
339015,
},
["Impacto Régio"] = {
339016,
344933,
},
["Marca Debilitada"] = {
339018,
},
["Bênção Selvagem"] = {
339019,
},
["Mordida de Dragão"] = {
339021,
},
["Efígie Efêmera"] = {
339024,
347961,
},
["Efígie Ressonante"] = {
339026,
347960,
},
["Mordida Revitalizante"] = {
339028,
339031,
},
["Alma Pesada"] = {
339032,
},
["Alma Desoprimida"] = {
339034,
},
["Pesar Almas"] = {
339035,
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
["Criar Chamado do Domínio"] = {
339047,
},
["Promessa Demoníaca"] = {
339048,
339051,
},
["[DNT] Flagquest: Death Gate"] = {
339050,
},
["Fúria de Ursoc Lembrada"] = {
339056,
345048,
},
["Terceiro Olho do Carcereiro"] = {
339058,
},
["Soltura Potencializada"] = {
339059,
339061,
},
["Amplexo Infuso em Fibra"] = {
339060,
},
["Legado do Adormecido"] = {
339062,
},
["Determinação da Ordem Natural"] = {
339063,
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
["Erupção de Ânima"] = {
339080,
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
339103,
339106,
339107,
},
["Runecarver Unlock - Teleport Player (DNT)"] = {
339104,
},
["RP Cena 01 Convo"] = {
339108,
},
["Édito Nobre Recoberto"] = {
339111,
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
1264027,
1264043,
1264051,
1264085,
1264088,
1264090,
1264099,
1264113,
1264162,
1264220,
1264241,
1264246,
1264252,
},
["Concentração Pura"] = {
339124,
},
["Remove Disguise"] = {
339125,
},
["Mandato Imperial"] = {
339126,
},
["Imune a Bônus de Atributo"] = {
339127,
},
["Celeridade Vil"] = {
339130,
},
["Anseio do Predador-alfa"] = {
339139,
339140,
391881,
391882,
},
["Olho da Simetria Temível"] = {
339141,
339142,
339143,
},
["Badulaque Olho-de-gato"] = {
339144,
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
339167,
1229293,
},
["Fonte Imunda"] = {
339168,
},
["Miasma Tóxico"] = {
339169,
339173,
},
["Evocar Kyriano"] = {
339171,
358877,
},
["Teleporte de Fim do Mundo"] = {
339177,
},
["Jorro Tóxico"] = {
339179,
339180,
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
["Ondas Revoltas"] = {
339186,
339187,
382040,
382041,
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
["Frasco da Resistência Torpe"] = {
339227,
},
["Dançando com o Destino"] = {
339228,
389978,
},
["Ferida Exposta"] = {
339229,
410147,
},
["Glaive Serrilhada"] = {
339230,
390154,
390155,
},
["Inferno Crescente"] = {
339231,
390158,
},
["Abominação - Visual - Objeto - Pacote de Engenheiro"] = {
339233,
},
["Luz da Expiação"] = {
339234,
339235,
},
["Abominação - Visual - Objeto - Pacote de Asas"] = {
339236,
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
339284,
},
["Fama do Veterano"] = {
339265,
339267,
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
339298,
386613,
386614,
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
["[DNT] Combine Scrolls"] = {
339296,
},
["[DNT] Summon Alderyn"] = {
339299,
339300,
},
["Espinheiras do Frio Perene"] = {
339301,
339303,
339309,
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
["Liberdade Ecoante"] = {
339321,
394454,
},
["Proteção Ecoante"] = {
339324,
387804,
},
["Acendimento do Braseiro"] = {
339327,
},
["[DNT] Kill Credit: Restore Instructor"] = {
339328,
},
["Restaurar"] = {
339329,
353590,
},
["Sagacidade de Norgannon"] = {
339340,
339443,
339445,
},
["Cair da Noite"] = {
339342,
},
["Murmúrios na Escuridão"] = {
339343,
},
["Julgamento da Juíza"] = {
339344,
339560,
339567,
339675,
},
["Proclamação de Sephuz"] = {
339348,
339463,
345675,
},
["Atrator de Fantom Estável"] = {
339351,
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
339376,
383350,
383351,
403695,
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
339400,
385539,
385540,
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
339412,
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
342225,
342343,
342567,
343959,
344099,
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
339958,
339969,
339980,
345218,
345219,
445428,
},
["Orbe Faminto"] = {
339427,
339490,
339493,
},
["Desatar Cadáver"] = {
339428,
},
["Detonação da Carapaça Pétrea"] = {
339430,
339437,
340038,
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
339451,
339456,
},
["Tesouro da Pena"] = {
339452,
},
["Impacto do Devoto das Sombras"] = {
339453,
339454,
339789,
339790,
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
["Mortalha Luzente"] = {
339516,
},
["Pó Luzente"] = {
339517,
346438,
},
["Comando Virtuoso"] = {
339518,
339664,
339669,
383304,
383305,
383307,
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
339532,
339534,
339579,
},
["NPE - Horda - Aura de General"] = {
339533,
},
["Teleporte para Local Seguro"] = {
339535,
},
["Chamado do Domínio"] = {
339536,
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
["Eco de Batalha"] = {
339550,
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
339573,
339575,
339759,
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
["Transmutar Ânima"] = {
339581,
339648,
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
["Forçar Abertura"] = {
339586,
},
["Focinheira de Demônio"] = {
339587,
339589,
388111,
394933,
1266329,
1266616,
},
["Corredora Profana Brancurinha"] = {
339588,
},
["Terrorasinha Litopele"] = {
339590,
},
["Aranita Ponta-escarlate"] = {
339591,
},
["Pena Perdida"] = {
339593,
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
["Morte da Esperança"] = {
339619,
},
["Explosion [DNT]"] = {
339624,
339628,
},
["Gate Aura"] = {
339627,
},
["Salto Sorvente"] = {
339629,
339649,
},
["Summon Sentry Blair"] = {
339630,
},
["Bufo Arbóreo"] = {
339632,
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
339660,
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
["Sombras Mordazes"] = {
339663,
},
["Imbuir Rubis"] = {
339665,
339702,
},
["O Conde"] = {
339668,
339705,
},
["Guinchador de Pecádia"] = {
339670,
353587,
},
["Deimomô"] = {
339671,
},
["Pedrisquim"] = {
339674,
},
["Larva de Piolho-de-sangue"] = {
339677,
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
339695,
339703,
},
["Luz Cintilante"] = {
339698,
339699,
339700,
},
["Apetite Feroz"] = {
339704,
},
["Investida Fantasmagórica"] = {
339706,
339751,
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
["Lanterna de Estrela"] = {
339723,
},
["Meteoro Pulverizante"] = {
339728,
342544,
},
["Cleaning Complete: Entertainment [DNT]"] = {
339732,
},
["Apples for Blanchy (DNT)"] = {
339734,
},
["Recomposição da Sonhadora"] = {
339735,
339738,
},
["Totalmente Desperto"] = {
339736,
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
339784,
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
["Percepção de Oneth"] = {
339800,
},
["Fúria Traída"] = {
339801,
339815,
339822,
339834,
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
["Solo Perjuro"] = {
339846,
339847,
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
["Tormento do Inquisidor"] = {
339900,
},
["Teleportador VFX"] = {
339902,
340888,
},
["Arrepender-se"] = {
339903,
},
["Margrave Sin'dane"] = {
339909,
},
["On Spawn, Revendreth Soul Shader [DNT]"] = {
339915,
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
391980,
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
["Respingo Borbulhante"] = {
339930,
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
339942,
339943,
339946,
394048,
394049,
394050,
},
["Mordida de Falince"] = {
339947,
},
["Perturbar da paz"] = {
339948,
},
["Ata-sonhos Envelhecido"] = {
339949,
340049,
},
["Petisco de Larião"] = {
339950,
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
["Corcel Górjuro"] = {
339956,
},
["Mão de Hrestimorak"] = {
339957,
},
["Rugido Dominante"] = {
339960,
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
405933,
405934,
1246230,
},
["Corrente Mortal"] = {
339973,
},
["Doidomelo"] = {
339976,
},
["Arremetida Animática"] = {
339977,
340139,
340141,
},
["Catedrático"] = {
339979,
340020,
},
["Folhadora"] = {
339981,
},
["Arvre"] = {
339982,
},
["Caulinho"] = {
339983,
},
["Dedicação Desmedida"] = {
339987,
339990,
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
["Saltador Runaluz"] = {
339997,
},
["Saltador Brumoso"] = {
339998,
},
["Acumulador de Lumínea"] = {
339999,
},
["Choose Maldraxxus (DNT)"] = {
340001,
},
["Hebi"] = {
340002,
},
["Redenção de Balmedar Convo"] = {
340003,
},
["Choose Ardenweald  (DNT)"] = {
340005,
},
["Choque Vingativo"] = {
340006,
340007,
},
["Choose Revendreth (DNT)"] = {
340008,
},
["Baluarte de Ânima"] = {
340011,
340015,
},
["Punir os Culpados"] = {
340012,
},
["Shadowlands Alt Check (DNT)"] = {
340017,
340497,
344434,
},
["Devorar Pecados"] = {
340019,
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
["Lamento Ululante"] = {
340026,
347751,
},
["Escrutínio Aumentado"] = {
340028,
},
["Decreto Real"] = {
340030,
340147,
},
["Fixação Cega"] = {
340032,
},
["Precisão Poderosa"] = {
340033,
},
["Brafoneiras do Império"] = {
340035,
},
["Carapaça de Pedra Volátil"] = {
340037,
},
["Aerial Offensive Disable Target Aura"] = {
340039,
},
["Marca Infernal"] = {
340041,
340045,
340048,
387475,
387476,
387478,
},
["Cifra de Ofuscação"] = {
340046,
340050,
},
["Stylish Parasol - WIP"] = {
340052,
},
["Elo Frenético"] = {
340053,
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
["Vislumbre Fugaz de Lycara"] = {
340059,
340060,
},
["Poça Chocadeira"] = {
340063,
},
["Verificação de Critérios"] = {
340064,
},
["Piiiiii!"] = {
340067,
409378,
},
["Mortívago Pecaminoso"] = {
340068,
},
["Arrotar Órgãos"] = {
340071,
340072,
340073,
},
["Marca do Mestre Assassino"] = {
340076,
},
["Pluma Robusta de Dragão"] = {
340077,
},
["Lâmina Tóxica Minúscula"] = {
340078,
343474,
381800,
},
["Essência de Dentessangue"] = {
340079,
},
["Biltre Ousado"] = {
340081,
340426,
381797,
},
["Insígnia de Zoldyck"] = {
340083,
},
["Jeitinho de Trilhapó"] = {
340084,
},
["Vimes do Peleverde"] = {
340085,
340573,
386823,
394131,
},
["Patuá da Perspicácia"] = {
340086,
340580,
},
["Bacamarte Escondido"] = {
340088,
340587,
},
["Fragmento da Alma de Akaari"] = {
340090,
341111,
},
["O Apodrecido"] = {
340091,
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
["Conduítes de Purificação"] = {
340095,
340098,
},
["Dead End 1 [DNT]"] = {
340099,
},
["Coletar Estreleta"] = {
340101,
},
["Vínculo de Ânima"] = {
340103,
340106,
},
["Prova: Corinto Covarde"] = {
340105,
},
["Prova: Pesadelo Cascafarpa"] = {
340108,
},
["O Necronomi-nham"] = {
340110,
340118,
340161,
340183,
340184,
341640,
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
["[DNT] Credit: Domination Blade"] = {
340131,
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
["Kit de Reparos de Cinto"] = {
340145,
344041,
},
["Ataques Carregados"] = {
340146,
340148,
387861,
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
["Estilhaços de Estígia"] = {
340152,
},
["Asas Kyrianas Regurgitadas"] = {
340153,
340155,
340156,
},
["Lança Celestina"] = {
340154,
340157,
},
["Vigormelo Gostoso"] = {
340158,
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
340160,
340163,
340469,
},
["Atribumelo Apetitoso"] = {
340162,
},
["Coletar Ensinamentos"] = {
340164,
340181,
340187,
340195,
},
["Erupção de Cristal"] = {
340165,
},
["Flutuação Fúngica"] = {
340167,
340173,
340178,
340179,
},
["Atropelado!"] = {
340168,
},
["[DNT] Lich Visual"] = {
340175,
},
["Explosão de Bomba Rúnica"] = {
340176,
},
["Olhos do Lich"] = {
340177,
},
["Ampola da Escuridão Descontrolada"] = {
340180,
340182,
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
["Ferida Exânime"] = {
340190,
},
["Resplendor Rejuvenescedor"] = {
340191,
340471,
},
["Poder Íntegro"] = {
340192,
340193,
},
["Ingredientes Especiais"] = {
340196,
340198,
340199,
},
["Chacoalho da Gorja"] = {
340197,
340201,
341617,
},
["Pedra de Regresso dos Necrolordes"] = {
340200,
346060,
},
["Maldição do Pacto de Renagal"] = {
340202,
},
["Discernimento Consagrado"] = {
340203,
340212,
340214,
},
["[DNT] Broker Caravan"] = {
340205,
},
["Maldição do Legado de Teramanik"] = {
340206,
},
["Clarão de Ânima"] = {
340207,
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
["Alma Serena"] = {
340222,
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
340238,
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
["Panela da Poça de Lodo"] = {
340241,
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
["Recitação Rápida"] = {
340276,
},
["Cifra de Atenuação"] = {
340284,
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
["Gosma Pulsante"] = {
340293,
340294,
340295,
},
["Beam Rune to Boss [DNT]"] = {
340296,
},
["Barreira Rúnica de Ancoragem"] = {
340297,
},
["Cancel anchoring rune barrier [dnt]"] = {
340298,
},
["Açoite com Língua"] = {
340300,
},
["Pancada de Visgo"] = {
340301,
},
["Do Not Give Butler Credit [DNT]"] = {
340302,
},
["Give Butler Credit [DNT]"] = {
340303,
},
["Secreções Venenosas"] = {
340304,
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
340330,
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
["Avareza Dourada"] = {
340331,
340422,
340423,
},
["Frenesi Rutilante"] = {
340333,
},
["Bastion Manners - Visuals [DNT]"] = {
340338,
},
["Chamar Felipe Ferro"] = {
340340,
},
["Gosma de Bolhardida"] = {
340341,
340342,
340343,
340345,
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
454949,
454950,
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
["Escolhido dos Necrolordes"] = {
340378,
},
["Comando dos Necrolordes"] = {
340379,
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
340391,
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
340407,
342466,
342489,
342494,
342495,
342595,
348097,
},
["[DNT] Ping Lunarwind"] = {
340408,
},
["Resíduo Corrompido"] = {
340409,
340410,
340411,
340412,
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
["Dom de Pecádia"] = {
340433,
},
["Frasco da Escuridão Descontrolada"] = {
340435,
340438,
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
340465,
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
["Ânima Altamente Concentrada"] = {
340477,
342322,
},
["Tempestade Fúngica Explosiva"] = {
340482,
},
["Tranquilizando"] = {
340484,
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
["Barragem Aguilhoadora"] = {
340493,
340494,
},
["Braseiro Flamejante - Conquista Atingida"] = {
340495,
},
["Impacto Incandescente - Conquista Atingida"] = {
340496,
},
["Braseiro Fumegante - Conquista Atingida"] = {
340499,
},
["Batida Aterrorizante"] = {
340500,
427001,
427002,
427007,
451115,
451116,
451117,
},
["Braseiro Fulgurante - Conquista Atingida"] = {
340501,
},
["Espírito Pacificado"] = {
340502,
},
["Chifre-de-foice Umbrático"] = {
340503,
},
["Zerekriss"] = {
340505,
},
["Mascote da Senhora"] = {
340506,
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
340547,
340548,
},
["Vigor Ursino"] = {
340540,
340541,
377842,
393903,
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
340555,
340556,
377847,
382912,
396425,
},
["Bastão do Atormentador"] = {
340554,
340650,
},
["Coletar Pinha-de-ânima"] = {
340557,
},
["Transição de Fase de Xy'mox"] = {
340558,
},
["Poeira Revolvida"] = {
340561,
442412,
},
["Pedra-sangrenta Diabólica"] = {
340562,
340563,
},
["Pancada Gieger"] = {
340567,
},
["Fúria de Borgulla"] = {
340568,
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
["Pólen Contaminado"] = {
340578,
340579,
},
["Impacto Atormentador"] = {
340581,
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
340586,
345024,
345025,
346990,
},
["Olho Enfeitiçante"] = {
340590,
},
["Tom Purificante"] = {
340592,
},
["Batida Desconcertante"] = {
340593,
},
["[DNT] Launch Quests: Jailbreak"] = {
340595,
340598,
},
["Dançando nas Sombras"] = {
340597,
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
340613,
},
["Expelir Gás"] = {
340611,
340625,
},
["Formação 1 Correta"] = {
340615,
},
["Surto de Clareza"] = {
340616,
392220,
1272262,
},
["Devorar Alma Inferior"] = {
340617,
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
433896,
439632,
},
["Infecto"] = {
340630,
},
["Formação 2 Correta"] = {
340632,
},
["Poça Fétida"] = {
340638,
},
["Fétido"] = {
340640,
340645,
340654,
},
["Mangual Selvagem de Tollar"] = {
340643,
340644,
340651,
340653,
},
["[DNT] Teleport: KT's Cell"] = {
340652,
},
["Carregando Lata de Ânima"] = {
340656,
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
["Barganha Mortal"] = {
340662,
340670,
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
340673,
},
["Frasco de Fortificação Oculto de Tollar"] = {
340676,
340677,
},
["Gratidão do Comissário"] = {
340680,
},
["Externalizar Raiva"] = {
340681,
340689,
340695,
340704,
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
340688,
},
["Ar Gelado"] = {
340690,
},
["Raiva Externalizada"] = {
340693,
},
["Emboscada Súbita"] = {
340694,
340698,
384667,
1244483,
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
["Carbinho"] = {
340710,
},
["Kill Credit - Broker Corpse"] = {
340711,
},
["Sublevação Perversa"] = {
340712,
342496,
342525,
},
["Me Dá uma Mãozinha"] = {
340714,
},
["Formação 3 Correta"] = {
340715,
},
["Carpal"] = {
340717,
},
["Intensidade Umbrática"] = {
340719,
383195,
},
["Inspiração Estelar"] = {
340720,
383194,
},
["Cascuda-da-morte da Torre"] = {
340721,
},
["Cascuda-da-morte Sibilante"] = {
340722,
},
["Toquinho"] = {
340723,
367732,
},
["Erupção Fantástica"] = {
340724,
},
["Membro Estufado"] = {
340725,
},
["Frenesi da Baronesa"] = {
340727,
},
["Aperto Fatal"] = {
340728,
1256204,
1256210,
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
["Imagens Dúbias"] = {
340737,
340738,
},
["Toxina Sombria"] = {
340739,
342904,
},
["Chromie Time Kick (DNT)"] = {
340741,
},
["Areias do Desespero"] = {
340742,
340744,
},
["Jimi"] = {
340743,
},
["Chave Estranhamente Intangível"] = {
340745,
340747,
347967,
},
["Toxina Traiçoeira"] = {
340746,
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
340766,
447174,
463597,
1245824,
1250402,
1250403,
},
["Pergaminho de Teleportação de Crona"] = {
340767,
341154,
341159,
341251,
341259,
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
["Salva de Chama Medonha"] = {
340799,
342561,
},
["Estrondo Gélido"] = {
340800,
},
["Entalhes Enrodilhados"] = {
340801,
340804,
340830,
347972,
347973,
347974,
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
["Rugido Vigoroso"] = {
340816,
},
["Agachado na Escuridão"] = {
340823,
},
["Chamusco de Alma"] = {
340824,
340842,
},
["Tomo Simples da Vinculação Óssea"] = {
340825,
},
["Como Treinar sua Serpente"] = {
340826,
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
["Chamar Guilhotina"] = {
340839,
},
["Portal do Ápice da Dominação"] = {
340840,
},
["Chamar Naxx"] = {
340841,
},
["Revestimento Abrasivo"] = {
340844,
340846,
},
["Arpéu Estígio"] = {
340845,
340853,
340868,
},
["Ceifador de Sombras"] = {
340850,
340855,
340856,
340861,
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
340885,
},
["Amarras Macabras"] = {
340869,
340871,
},
["Explodindo de Orgulho"] = {
340873,
342332,
},
["Pulso Medonho"] = {
340875,
1258798,
1258802,
},
["Chamado Ecoante"] = {
340876,
},
["[DNT] Test Sound Anima Ardenweald"] = {
340878,
},
["Tapa Gasoso"] = {
340879,
},
["Ilusão: Simpatia da Caça"] = {
340881,
},
["Chamar Bolsa de Gás"] = {
340882,
},
["Evocar os Caídos"] = {
340883,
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
341079,
342504,
342507,
342508,
},
["Force Door (DNT)"] = {
341077,
},
["Rato-da-gorja Incendiário"] = {
341081,
341082,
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
["Estabilizador de Fluxo Anímico"] = {
341097,
341284,
},
["Libertação da Morte"] = {
341098,
341100,
},
["Mãos Afiadas"] = {
341099,
},
["Pedregulho Fraturado"] = {
341102,
341483,
},
["Salva de Seta da Morte"] = {
341104,
},
["Eclipse Total"] = {
341106,
1240206,
1255743,
1260261,
1260599,
1260778,
1261871,
1270125,
1285562,
1285563,
},
["Investida Astral"] = {
341107,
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
["Chuva Cósmica"] = {
341116,
341120,
341122,
341126,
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
341135,
341186,
341253,
},
["Tentáculos Sombrios Convulsivos"] = {
341137,
341138,
341140,
},
["Ping Mushroom"] = {
341139,
341156,
341157,
},
["Compost Aura"] = {
341141,
},
["Impacto Torturante"] = {
341143,
352248,
},
["Potencialização Apurada"] = {
341145,
},
["Salva de Setas do Pecado"] = {
341146,
},
["Absorver Ânima"] = {
341147,
},
["Evocar Ânima Livre"] = {
341148,
341149,
341216,
341221,
341287,
341288,
},
["Emersão de Gorm"] = {
341152,
},
["Magma Estígio"] = {
341155,
341173,
343146,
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
["Grimório Descartado"] = {
341169,
},
["[DNT] Acolyte Disguise: Base"] = {
341171,
},
["Coletar Amostra de Esporo"] = {
341172,
},
["Disfarce de Acólito"] = {
341175,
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
341177,
469968,
1245952,
},
["Chamada de Habilidade: Chuva Infecciosa"] = {
341180,
},
["Chamar o Professor"] = {
341181,
},
["Comeu Cogumelo"] = {
341182,
},
["Limiar da Morte"] = {
341184,
},
["Resquícios Anímicos"] = {
341191,
},
["Sala de Monstros do Chefe 04 Limpa"] = {
341195,
341201,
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
341220,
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
["Nidore Ocularis"] = {
341228,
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
["Forma do Caos Aprimorada"] = {
341240,
},
["Kael'thas Dummy Data"] = {
341241,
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
341267,
341290,
},
["Clear Chromie Time + Scroll (DNT)"] = {
341270,
},
["Fraturas Súbitas"] = {
341272,
},
["Escuridão Desatante"] = {
341273,
341282,
341291,
},
["Ilusão: Espírito Imorredouro"] = {
341276,
},
["Retorno à Vida"] = {
341279,
},
["Renascido"] = {
341280,
341448,
},
["[DNT] Otherside Broker Boss Achievement Visuals"] = {
341281,
},
["Cosmetic - Chef's Hat visual for Dredgers"] = {
341283,
},
["Cifra de Oublion"] = {
341286,
},
["Rastejante da Gorja"] = {
341289,
},
["Bocanha Cinzenta"] = {
341292,
},
["Rato-da-gorja Enfurecido"] = {
341293,
},
["Espreitador da Gorja"] = {
341295,
},
["Fulgor de Inteligência"] = {
341296,
},
["Tocaieiro da Thanator"] = {
341298,
},
["Rede Magistral do Emboscador"] = {
341300,
341304,
341351,
341352,
341520,
341521,
341522,
},
["Mordiscante Lavanda"] = {
341301,
},
["Propósito de Remornia"] = {
341302,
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
341323,
341346,
},
["Escuridão Incontrolável"] = {
341324,
341375,
343174,
},
["Destruição Controlada"] = {
341325,
383669,
453268,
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
["Contagem de Ânima"] = {
341343,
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
341358,
341456,
},
["Caçador de Almas"] = {
341359,
341455,
341486,
341487,
},
["Rio de Tormento"] = {
341360,
341454,
341526,
341528,
},
["Chama Congelada"] = {
341362,
341452,
341511,
341512,
341513,
341514,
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
["Carapaça Reflexiva"] = {
341369,
},
["Escuridão Crescente"] = {
341370,
},
["Escuridão Desvanecente"] = {
341373,
},
["Danação"] = {
341374,
355456,
355458,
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
341426,
341731,
341732,
341733,
},
["Redirecionamento Esférico"] = {
341393,
341395,
341396,
341397,
},
["Atualizar Auras/Fases do Jogador Após 5 s"] = {
341394,
},
["Julgar Penitência"] = {
341402,
341411,
},
["Erguer com Cuidado"] = {
341403,
},
["Explosão Orbital"] = {
341404,
341405,
341406,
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
["Aliado Vulgar"] = {
341416,
341422,
},
["Seguidor: Pestento"] = {
341417,
},
["Seguidor: Rathan"] = {
341418,
},
["Lâmina do Feiticeiro"] = {
341420,
},
["Almas Geminadas"] = {
341423,
},
["Dragonas do Ritualista"] = {
341424,
},
["Alugando"] = {
341425,
},
["Aprendizagem"] = {
341427,
354484,
412282,
469627,
},
["Pigmento de Ametistina"] = {
341428,
},
["Ativar Forja de Vínculos"] = {
341431,
},
["Fogo Fulgurante"] = {
341433,
341578,
341579,
341589,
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
343306,
343384,
344234,
344235,
346301,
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
["Cascuda-da-morte Imorredoura"] = {
341493,
},
["Rato-da-gorja Deteriorado"] = {
341494,
},
["Garrafiada"] = {
341495,
},
["Indumentária: Autoridade de Maldraxxus Suturada"] = {
341496,
},
["Inquiridor Letal"] = {
341497,
},
["Confeccionar Indumentária: Autoridade de Maldraxxus Suturada"] = {
341498,
},
["Indumentária: Diligência de Maldraxxus Suturada"] = {
341499,
},
["Confeccionar Indumentária: Diligência de Maldraxxus Suturada"] = {
341500,
},
["Indumentária: Perspicácia de Maldraxxus Suturada"] = {
341501,
},
["Confeccionar Indumentária: Perspicácia de Maldraxxus Suturada"] = {
341502,
},
["Indumentária: Racionalidade de Maldraxxus Suturada"] = {
341503,
},
["Confeccionar Indumentária: Racionalidade de Maldraxxus Suturada"] = {
341504,
},
["Enfim Juntas"] = {
341505,
341506,
341507,
341508,
},
["Arrupio"] = {
341515,
},
["Gelequito"] = {
341516,
},
["Gormíneo Espinogórjeo"] = {
341519,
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
341544,
341547,
341548,
342497,
342498,
342499,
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
["Âmago das Almas Uivante"] = {
341576,
},
["Explosão Ululante"] = {
341580,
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
["Grito de Dor"] = {
341596,
397892,
},
["Ilusão: Determinação Inquebrantável"] = {
341598,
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
341602,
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
["O Guarda-sol da Condessa"] = {
341624,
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
["Gosma Iridescente"] = {
341635,
},
["Corredor Profano da Corte"] = {
341639,
},
["Página 76 do Necronomi-nham"] = {
341641,
},
["[DNT] Reset Buffs"] = {
341642,
},
["[DNT] Summon Carcaeus"] = {
341644,
341647,
},
["Carne Ambulante de Emeni"] = {
341650,
},
["Vem Brincar de Buscar!"] = {
341657,
341702,
},
["Um Entre Muitos"] = {
341658,
341700,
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
["Imbuir Semente de Catalisador"] = {
341670,
},
["Ataque da Couraça"] = {
341672,
},
["Filactério Miniaturizado"] = {
341673,
341674,
},
["Batida Estígia"] = {
341675,
},
["Guarda-sol Preto Estiloso"] = {
341678,
},
["Guarda-sol Roxo Puído"] = {
341682,
},
["Evocar Lanterna"] = {
341686,
341687,
},
["Cabeça de Arremesso"] = {
341698,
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
341724,
341725,
377076,
377077,
},
["Apaziguar Alma"] = {
341726,
350067,
},
["Restaurar Pedra"] = {
341735,
},
["Reset Tracking Quests"] = {
341736,
},
["Fratura Aural"] = {
341737,
341738,
},
["Orbe Improvavelmente Movente"] = {
341745,
},
["Enraizado pela Ânima"] = {
341746,
},
["Sofrimento Sobrepujante"] = {
341747,
},
["[DNT] Driver Immunities"] = {
341748,
},
["Atração Violenta"] = {
341751,
341752,
341759,
},
["Apanhador de Almas Pendente"] = {
341753,
341754,
341756,
},
["Meleca dos pés à cabeça!"] = {
341757,
},
["[DNT] Cancel Ritual"] = {
341758,
},
["Sustança Transicional"] = {
341762,
341763,
},
["Orbe Volátil"] = {
341764,
341768,
},
["Cão das Trevas Cosido em Guerra"] = {
341766,
},
["Espinho da Tumba"] = {
341771,
},
["Mensagem Ancestral"] = {
341773,
},
["Asalta Crina Negra"] = {
341776,
},
["Urdidura Incorpórea"] = {
341780,
341783,
},
["Perfurapeste"] = {
341785,
341786,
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
341799,
},
["Poça Estígia"] = {
341803,
341809,
341812,
346818,
},
["Contemplação Comedida"] = {
341804,
341824,
343290,
},
["Ídolo Deturpado"] = {
341805,
},
["Ampulheta Retorcida"] = {
341813,
341814,
},
["Égide das Almas Perdidas"] = {
341817,
341818,
},
["Abrir Jaula de Almas"] = {
341819,
},
["Geist Pútrido"] = {
341825,
},
["Seta Estígia"] = {
341828,
},
["Chamado Estígio"] = {
341830,
341831,
341832,
341846,
341847,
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
["Ilusão: Alma Transcendental"] = {
341842,
},
["Colher Sementes"] = {
341845,
},
["Ilusão: Alma Selvagem"] = {
341849,
},
["Sopro Sombrigélido"] = {
341856,
341858,
},
["Coleio Gélido"] = {
341871,
341872,
},
["Conversa Enfurecedora"] = {
341888,
},
["Gelo Instável"] = {
341897,
341904,
341905,
341906,
394819,
394820,
394821,
394823,
426919,
},
["Fervor Profano"] = {
341902,
341910,
},
["Tinta de Cinzas"] = {
341908,
},
["Corante Mucoso"] = {
341909,
},
["Serra-de-osso Serrilhada"] = {
341911,
},
["Máscara do Médico da Peste"] = {
341912,
},
["Esporosão"] = {
341915,
341916,
341950,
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
341953,
},
["As Mãos Espectrais de Arcadne"] = {
341954,
341955,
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
["Descarga Fulminante"] = {
341969,
},
["Bulbo do Cortesão da Noite"] = {
341971,
},
["Sortilégio da Explosão das Almas"] = {
341973,
341976,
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
["(DNT) Kindred Spirits"] = {
341982,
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
343068,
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
342024,
},
["[DNT] Perfect Kick"] = {
342009,
},
["Torrente de Adagas"] = {
342010,
342014,
342020,
342140,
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
342171,
348444,
},
["Máscara Ritualística de Arcadne"] = {
342023,
342025,
},
["Órgão Rançoso"] = {
342028,
342031,
},
["Olhoneta"] = {
342032,
342035,
},
["Dia de Maldade de Emeni"] = {
342033,
342087,
},
["Estocada Tormentosa"] = {
342038,
},
["Restauração de Lembrança"] = {
342040,
367716,
},
["Necropolis Overview Cutscene (DNT)"] = {
342041,
},
["Lâmina Funesta"] = {
342045,
342046,
342047,
342136,
342138,
},
["Bem Treinado"] = {
342051,
},
["Nevoeiro Mortal"] = {
342052,
342582,
371202,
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
342105,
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
["Pedra de Pecado Venthyr"] = {
342122,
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
342150,
},
["Free Transmog [DNT]"] = {
342151,
},
["Liderança pelo Exemplo"] = {
342156,
342181,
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
["Corporificação do Constructo"] = {
342174,
342179,
342183,
},
["Impacto Malcheiroso"] = {
342182,
342184,
342185,
342186,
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
342216,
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
342231,
342232,
464515,
1228220,
1293543,
},
["Desafiando para um Duelo"] = {
342236,
},
["Teste dos Recrutas"] = {
342237,
},
["Alterar Tempo"] = {
342245,
342246,
342247,
347402,
348245,
348432,
348490,
361147,
371159,
397315,
397316,
397317,
397318,
397319,
397320,
397321,
397322,
397323,
455346,
1231066,
},
["Mestre do Tempo"] = {
342249,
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
["Correr sem Cansar"] = {
342270,
342309,
},
["Orgulho do Rei Sol"] = {
342272,
342273,
},
["Gratidão dos Libertos"] = {
342276,
},
["Jogar Néctar"] = {
342279,
},
["Ânima Replicante"] = {
342282,
},
["Ganância do Rei Sol"] = {
342283,
342307,
},
["Controle Necrótico"] = {
342284,
342301,
},
["Extrair Estígia"] = {
342285,
347666,
347667,
347669,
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
["Pulso Ígneo"] = {
342294,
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
342314,
342315,
342316,
},
["Salto Taquiônico"] = {
342317,
348275,
348279,
361034,
363125,
366941,
},
["Luxúria do Rei Sol"] = {
342318,
},
["Luxúria"] = {
342319,
},
["Ânima Levemente Concentrada"] = {
342320,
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
["Crinasa Ascendido"] = {
342335,
},
["Forrageio de Fungos"] = {
342337,
},
["Armadilha de Buraco de Minhoca"] = {
342338,
342339,
342340,
},
["Enjoo de Buraco de Minhoca"] = {
342341,
},
["Peçonhídeo"] = {
342350,
},
["Canção da Quelícera"] = {
342351,
342352,
342353,
},
["Subir aos Céus"] = {
342361,
342369,
372610,
376744,
377920,
386451,
396737,
441514,
1227916,
},
["Aumento da Velocidade de Movimento do Espírito Fugaz"] = {
342363,
342364,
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
342373,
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
["Borrifo de Visgo"] = {
342386,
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
["Fada Divina"] = {
342402,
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
342415,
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
["Abomination - Visual - Prop - Operational Instructions"] = {
342422,
},
["Armadura do Dançarino da Lâmina"] = {
342423,
342426,
},
["Golfada de Vento Carregado de Ânima"] = {
342427,
342428,
},
["Sobrescrever Animação"] = {
342429,
360249,
360250,
376629,
},
["Abomination - Visual - Prop - Flower Crown"] = {
342431,
},
["Partícula de Sol Duradoura"] = {
342432,
342433,
342434,
},
["Abraço do Sol"] = {
342435,
344412,
},
["Summon Soot (DNT)"] = {
342436,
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
342859,
342861,
345420,
347342,
347347,
347350,
347355,
347364,
347434,
347488,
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
342470,
342471,
},
["Kael'thas RP Teleportar para Longe"] = {
342473,
342475,
},
["[DNT] Carrying Crystal"] = {
342476,
},
["[DNT] Ping Steward Bard"] = {
342477,
342482,
},
["Atenuador Estígio"] = {
342478,
},
["Abomination - Visual - Prop - Red Eye Lens"] = {
342479,
},
["Bolsa de Seis Léguas"] = {
342483,
},
["Atenuamento Estígio"] = {
342484,
342485,
},
["Mestre da Travessa Caldinho"] = {
342487,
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
["Jugo Psíquico"] = {
342519,
},
["Refeição Empírea"] = {
342520,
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
["Random Thing Happens (DNT)"] = {
342548,
},
["Empanturrado de Ratos-da-gorja"] = {
342549,
342556,
},
["[DNT] Corpse Pile Backup"] = {
342550,
},
["Cancel Shift Phase only [DNT]"] = {
342551,
},
["Dedos Calcinados"] = {
342552,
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
342573,
344307,
344308,
},
["Torrão da Terra"] = {
342574,
342576,
342577,
342578,
342588,
},
["Echo Bullrider Cosmetic Missile"] = {
342575,
},
["Cobertura da Investida com Chifres"] = {
342591,
},
["Conjurar Runa Penumbral"] = {
342592,
},
["Runa Penumbral"] = {
342593,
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
342627,
},
["Florescência Drusta"] = {
342625,
342628,
342646,
342649,
},
["Gormíneo Atroz"] = {
342631,
342633,
},
["Sutura Malévola"] = {
342632,
342662,
},
["Catalisador Cambiante"] = {
342634,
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
["Mariposa-de-ardena Âmbar"] = {
342666,
},
["Farfalheta Vibrante"] = {
342667,
},
["Caçador Asa do Deserto"] = {
342668,
365050,
},
["Cervídeo Régio Pálido"] = {
342671,
365040,
},
["PH Progenitor Spider"] = {
342677,
},
["Esvoaçante Vespoide"] = {
342678,
365046,
},
["Plantando Bomba"] = {
342679,
},
["Aurelídeo Estrelafunda"] = {
342680,
},
["Erupção de Folha de Lâmina"] = {
342681,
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
["[DNT] Maw Gauntlet Clean Up"] = {
342692,
},
["Ratinho-da-gorja"] = {
342693,
},
["Ratazana-da-gorja"] = {
342695,
},
["[DNT] Drop Shard"] = {
342696,
},
["Ânima Volátil Devorada"] = {
342697,
},
["Infecção de Ânima Volátil"] = {
342698,
},
["Acrescentar Afixo de Pedra-chave: Orgulhosa"] = {
342699,
},
["Devorar Ânima Volátil"] = {
342700,
},
["Tormenta Infecta"] = {
342701,
342703,
342704,
342705,
342706,
},
["Carne Volátil"] = {
342710,
342717,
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
["Coerção Estígia"] = {
342725,
},
["Evocar Ginete do Pesar"] = {
342726,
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
["Fardo Lamurioso"] = {
342752,
},
["Nevoeiro Perdurável"] = {
342757,
342758,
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
["Sementes de Erradicação"] = {
342770,
342776,
342777,
},
["Mortalha de Xennir"] = {
342773,
},
["Poder dos Perjuros"] = {
342778,
342784,
342790,
},
["Sonhos Cristalizados"] = {
342779,
342783,
},
["Tributo do Margrave Krexus"] = {
342785,
342786,
},
["Arremessar Cadáver"] = {
342787,
},
["Semente Selvagem Contrabandeada"] = {
342789,
},
["Minis das Terras Sombrias: Grão-mestre Vole"] = {
342791,
},
["Base de Exibição de Terras Sombrias Mini: Grão-mestre Vole"] = {
342792,
},
["Xale Murmurante"] = {
342793,
342796,
},
["[DNT] Returned"] = {
342798,
343569,
343577,
},
["Chave Nodosa"] = {
342799,
342801,
},
["Melhor Amigo do Constructo"] = {
342803,
342811,
342825,
},
["Matriz de Possibilidades"] = {
342815,
},
["Tormenta de Glaive"] = {
342817,
342857,
1244557,
},
["Máscara do Definhamento"] = {
342818,
342819,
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
["Ritmo de Revendreth"] = {
342847,
},
["Chapéu do Mágico"] = {
342851,
},
["Liberar Poder"] = {
342854,
},
["Guinchado Ecoante"] = {
342862,
342863,
342864,
342865,
342866,
},
["Escudo de Estase"] = {
342874,
},
["Tornado do Saber"] = {
342878,
342880,
},
["Pretor Recuperado Evocado - Abandonar Veículo"] = {
342879,
},
["Poção de Passagem Desimpedida"] = {
342887,
},
["Passagem Desimpedida"] = {
342890,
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
["Lambida Venenosa"] = {
342896,
388747,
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
342907,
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
["Talho Gélido"] = {
342922,
},
["Lâmina Purulenta"] = {
342925,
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
342983,
342993,
342996,
},
["Resposta Errada"] = {
342982,
345057,
1287951,
},
["Efígie da Borrasca Pétrea"] = {
342985,
},
["Reprimenda do Vigilante"] = {
342987,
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
["Arcanismo Liberado"] = {
343041,
},
["Flag Quest - Great Luckydo Found"] = {
343042,
},
["Bênção da Natureza"] = {
343043,
343047,
343048,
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
["Carapaça Mágica"] = {
343046,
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
["Brocadáver"] = {
343053,
},
["Feixe de Brocadáver"] = {
343054,
},
["Ataque Entalhador"] = {
343055,
},
["Canhão de Purificação"] = {
343056,
354667,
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
343071,
343079,
},
["Seta de Vida"] = {
343069,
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
343080,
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
343091,
343092,
343093,
343094,
},
["Fôlego Estígio"] = {
343098,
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
372648,
},
["Marca do Artesão III"] = {
343102,
343186,
343192,
343201,
343677,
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
["Impacto de Tocha"] = {
343112,
},
["Redenção ao Redentor"] = {
343114,
343116,
345633,
},
["Selo do Cruzado"] = {
343115,
385723,
385728,
416770,
416771,
},
["Julgamento de Retidão"] = {
343117,
},
["Réquiem Pesaroso"] = {
343119,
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
["Retornar à Superfície"] = {
343133,
},
["Machado Negro"] = {
343138,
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
343172,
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
["Nova Congelante Aprimorada"] = {
343183,
},
["Força do Fogo"] = {
343191,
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
["Chamado do Rei Sol"] = {
343222,
},
["Transfusão Estígia"] = {
343224,
343613,
},
["Totem de Elemental do Fogo"] = {
343226,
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
["Restos Estígios"] = {
343236,
343623,
},
["Chagas Venenosas Ferventes"] = {
343237,
},
["Inflamação Explosiva"] = {
343239,
},
["Berserk: Assolar"] = {
343240,
},
["Remédio da Natureza"] = {
343242,
384784,
},
["Projeção Auxiliar"] = {
343243,
},
["Munição Disruptiva"] = {
343244,
459976,
},
["Injetores Venenosos de Reserva"] = {
343245,
},
["Fugir da Realidade"] = {
343249,
343250,
343539,
343543,
394110,
394112,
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
["Abomination - Visual - Prop - Faction Flag"] = {
343260,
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
["Espólios do Pecado"] = {
343270,
},
["Abomination - Visual - Prop - Six-League pack"] = {
343275,
},
["Abominação - Visual - Objeto - Mochila de Peste"] = {
343277,
},
["Abomination - Visual - Prop - Hitchhiker"] = {
343278,
},
["Abomination - Visual - Prop - Sticky Cat"] = {
343279,
},
["Abomination - Visual - Prop - Butterflies"] = {
343280,
},
["Abomination - Visual - Prop - Armor Plating"] = {
343281,
},
["Abomination - Visual - Prop - Intellectuals Monocle"] = {
343282,
},
["Abomination - Visual - Prop - Spare Weapons"] = {
343283,
},
["Abominação - Visual - Objeto - Chapéu do Mágico"] = {
343284,
},
["Abomination - Visual - Prop - Halo of Purity"] = {
343285,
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
["Asas de Granito"] = {
343302,
},
["Ditando Carta"] = {
343305,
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
343316,
343317,
343318,
},
["Maldição de Caraman"] = {
343320,
343321,
},
["Maldição de Moldovaak"] = {
343322,
343323,
343324,
},
["Maldição de Sindrel"] = {
343325,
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
["[DNT] - Flavor 10"] = {
343337,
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
["Mim com Fome!"] = {
343356,
},
["Impulso Gasoso"] = {
343357,
343358,
},
["Emanações Gasosas"] = {
343359,
},
["Golpes Pútridos"] = {
343360,
343362,
},
["Set Lia Tracking Quest"] = {
343361,
},
["Preparar Lia"] = {
343363,
},
["Horrores Vorazes"] = {
343365,
343367,
343368,
344761,
344762,
344764,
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
["Cronômetro Precisamente Calibrado"] = {
343378,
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
343383,
},
["Jaula de Ânima Transbordante"] = {
343385,
343387,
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
["Rasgar Ânima"] = {
343393,
343397,
},
["Coração de Gárgula"] = {
343399,
343401,
},
["Trama Pétrea"] = {
343400,
},
["Jogo de Chá de Pecavyr"] = {
343403,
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
["Liberar o Tempestade Óssea"] = {
343411,
},
["Cortes Contritos"] = {
343412,
343413,
343414,
343437,
343438,
},
["Sentindo-se Acelerado!"] = {
343440,
},
["Semente Levemente Chamejante"] = {
343441,
},
["Xale de Prisma Drapejado"] = {
343442,
343444,
},
["Sentindo-se Invulnerável!"] = {
343443,
},
["Sentindo-se Veloz!"] = {
343445,
},
["Mistura de Mercúrio"] = {
343446,
},
["Sentindo-se Envigorado!"] = {
343447,
},
["Sentindo-se GRANDE!"] = {
343448,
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
["[DNT] Send Trigger to Cudgelface"] = {
343482,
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
["Amarras Incorpóreas"] = {
343501,
},
["[DNT] Area Trigger Stun"] = {
343507,
},
["Shadowlands - Sound Squisher"] = {
343510,
},
["Tempestuosa"] = {
343516,
343517,
343520,
343522,
343533,
343732,
343733,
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
["Activate Mirror (DNT)"] = {
343547,
},
["Áquilon Calejado"] = {
343550,
},
["Malevolência Devoradora de Tudo"] = {
343553,
},
["Água Benta Engarrafada com Cuidado"] = {
343562,
},
["Os Confessos"] = {
343563,
},
["Coletando Água Límpida"] = {
343579,
},
["Ressonância Restauradora"] = {
343580,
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
343605,
1302487,
1302489,
},
["[DNT] Showing Lich Assault"] = {
343608,
},
["Ativar Runa"] = {
343609,
},
["Runa Cruel"] = {
343611,
343612,
343615,
},
["[DNT] Pelagos Spawn Aura"] = {
343614,
},
["[DNT] Event: \"On Blackened Wings\" Started"] = {
343624,
},
["Lamento Estígio"] = {
343625,
343633,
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
["Arnês do Perscrutador da Gorja"] = {
343632,
},
["Coleta de Tecidos das Terras Sombrias"] = {
343634,
},
["Repreensão Cruel"] = {
343636,
},
["Valis Evoca Projétil"] = {
343637,
},
["Chegada Cruel"] = {
343638,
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
343666,
344444,
},
["Frenesi do Conquistador"] = {
343672,
},
["Maestria: Tecelagem Sombria"] = {
343690,
},
["[DNT] Pelagos Ascendant Spell VFX"] = {
343699,
},
["Acrescentar Afixo de Pedra-chave: Tempestuosa"] = {
343700,
},
["Acrescentar Afixo de Pedra-chave: Detestável"] = {
343701,
},
["Acrescenta um afixo à Pedra-chave: Inspiradora"] = {
343702,
},
["Reset Phase"] = {
343703,
355905,
},
["Ping Heron Delivery (DNT)"] = {
343704,
},
["Lamento do Arauto"] = {
343705,
},
["Luto Devastador"] = {
343706,
343709,
343710,
},
["Harmonizando Almas"] = {
343707,
},
["Carry Ingredients (DNT)"] = {
343715,
},
["Seta Miserável"] = {
343716,
},
["[DNT] Kill Credit: Words have Power"] = {
343717,
},
["Emissário do Humildade"] = {
343720,
},
["Ajuste de Contas Final"] = {
343721,
343723,
},
["Lições Aprendidas"] = {
343728,
},
["Reflexão Interior"] = {
343729,
},
["Sopro Reconfortante"] = {
343737,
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
["Convite: Xufa"] = {
343780,
},
["Convite: Grão-mestre Vole"] = {
343781,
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
343796,
},
["Theater of Pain - Portal Switch Cosmetics"] = {
343798,
},
["Lich Boss Shortcut [DNT]"] = {
343799,
},
["Patuá do Inverno Eterno"] = {
343817,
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
["Aperto Dominador"] = {
343830,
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
343960,
344354,
344355,
344356,
},
["[DNT] Bookkeeper Mnemis Spawn"] = {
343961,
},
["Vínculo Val'kyr"] = {
343963,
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
344063,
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
344117,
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
344130,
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
["Sorte-sim Falsificada"] = {
344177,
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
["Espirro de Glóbulo"] = {
344203,
},
["Mariposa Recompositora"] = {
344205,
},
["Infusão Devoradora"] = {
344221,
344225,
344227,
344229,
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
["Cão de Guerra Feito Para a Batalha"] = {
344228,
},
["Safra Sanguínea"] = {
344231,
344232,
},
["Espelho Manatado"] = {
344243,
344244,
344245,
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
345558,
},
["Poção da Velocidade do Mentor Espiritual"] = {
344314,
344316,
},
["Represália do Infortúnio"] = {
344317,
344318,
},
["[DNT] Cancel Ride Aura"] = {
344321,
},
["[DNT] Animacones Collected"] = {
344326,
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
344335,
344336,
},
["Camaleão Veloz"] = {
344337,
},
["Glifo do Camaleão Aquático"] = {
344338,
344340,
},
["Camaleão Aquático"] = {
344339,
},
["Glifo do Camaleão Aéreo"] = {
344341,
344342,
},
["Camaleão Aéreo"] = {
344343,
},
["Sentinela Teimosa"] = {
344345,
347673,
},
["Penas Oleosas"] = {
344350,
},
["Pulso Espiritual"] = {
344351,
},
["Poeira da Serenidade"] = {
344353,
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
1269579,
1269584,
1269592,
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
["Tormento Gorgoano"] = {
344431,
358325,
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
344462,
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
344500,
344682,
344685,
344710,
344718,
344719,
},
["Conversa de Liberar Margore"] = {
344499,
},
["Coração Sobressalente"] = {
344508,
},
["Cérebro Sobressalente"] = {
344509,
},
["Olho Sobressalente"] = {
344511,
},
["Pé Sobressalente"] = {
344512,
},
["Barriga Sobressalente"] = {
344513,
},
["Trilha do Cliente"] = {
344517,
},
["Indumentária: Casca de Guerra do Filho do Inverno"] = {
344518,
},
["Indumentária: Socapa do Filho do Inverno"] = {
344519,
},
["Indumentária: Indumentária do Filho do Inverno"] = {
344520,
},
["Indumentária: Paramentos do Filho do Inverno"] = {
344521,
},
["Indumentária: Casca de Guerra do Conservador"] = {
344522,
},
["Indumentária: Socapa do Conservador"] = {
344523,
},
["Indumentária: Indumentária do Conservador"] = {
344524,
},
["Indumentária: Paramentos do Conservador"] = {
344525,
},
["Arsenal: Armas do Filho do Inverno"] = {
344526,
},
["Édito dos Eternos"] = {
344530,
344532,
344536,
344537,
},
["Poliedro Polimórfico"] = {
344531,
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
["Necroarraia Bulbosa"] = {
344574,
},
["Necroarraia Pestilenta"] = {
344575,
},
["Necroarraia Infestada"] = {
344576,
},
["Canaz-sombra Cingido"] = {
344577,
},
["Rastejante do Corredor"] = {
344578,
},
["Reflexão Profunda"] = {
344580,
},
["Estilhaços de Lembrança Esmaecida"] = {
344581,
344582,
344583,
},
["Teleporte: Oribos"] = {
344587,
},
["Ensinamentos Esfarrapados"] = {
344588,
},
["Out of Bounds! (Periodic - Warning)"] = {
344602,
344631,
344649,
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
["Carrinho de Mão de Corrida"] = {
344646,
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
["Fenda de Chama Sombria"] = {
344658,
344748,
},
["Engolidor Voraz"] = {
344659,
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
["Arma com Runa"] = {
345233,
345234,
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
["Legionário de Pedra"] = {
344686,
},
["Bagata Pestilenta"] = {
344713,
},
["Arrepio Fúnebre"] = {
344715,
},
["Proteções da Serpente"] = {
344720,
},
["Aniquilação Ecoante"] = {
344721,
},
["Recipiente de Fogo Mórbido"] = {
344732,
349857,
},
["Proteção à Pestilência"] = {
344741,
},
["Ações em Azeroth: Aura Guardiã de Missão Cumprida de Alonso"] = {
344749,
},
["Dragonete Etéreo Tocado pela Lua"] = {
344755,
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
["Juíza da Vulgaridade"] = {
344785,
},
["Penitência por Vulgaridade"] = {
344786,
344787,
344788,
344789,
344790,
},
["Aquisição de Pedra de Pecado"] = {
344791,
},
["Cálamo do Arquivista"] = {
344792,
},
["Terceirização de Pedra de Pecado"] = {
344793,
},
["Elmo dos Dominados"] = {
344795,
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
["Astúcia Angelical"] = {
344802,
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
344848,
},
["Ruptura de Alma"] = {
344849,
437161,
439143,
440772,
},
["Previsão de Tristeza à Deriva"] = {
344853,
344855,
},
["Desaparecimento do Chamado das Evocações"] = {
344877,
},
["Coração Partido de Al'ar"] = {
344900,
344907,
344909,
344910,
},
["Soulkeeper Attach (DNT)"] = {
344903,
344905,
344906,
},
["Tufo de Plumagem Fumegante"] = {
344915,
344916,
344917,
},
["[DNT] Exit Scenario"] = {
344920,
},
["Estripa"] = {
344923,
},
["Dor Concentrada"] = {
344925,
344926,
344927,
344928,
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
["Esperança Perdida"] = {
344971,
344973,
344975,
},
["Chuva de Sofrimento"] = {
344986,
344987,
344988,
},
["Calcificar"] = {
345002,
},
["9.0 Maldraxxus - Arena Saftey Trigger - Cancel all Containment Auras (MDE)"] = {
345006,
},
["Inquisição Mortal"] = {
345011,
},
["Substituição de Contêineres"] = {
345013,
},
["Predador Sorrateiro"] = {
345019,
345020,
345113,
},
["RP de Atormentar Alma"] = {
345022,
},
["Anel de Proteção"] = {
345023,
345026,
345027,
345028,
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
345053,
345055,
436654,
},
["[DNT] Blinded by the Light - Cutscene Complete"] = {
345058,
},
["Modo Difícil"] = {
345065,
},
["Comandar Auxiliares"] = {
345066,
},
["Alimento Anímico"] = {
345068,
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
["Campo de Ânima Estoico"] = {
345076,
345084,
},
["Campo de Ânima do Mestre"] = {
345077,
345083,
},
["Campo de Ânima do Fomentador da Guerra"] = {
345078,
345082,
},
["Campo de Ânima Revigorante"] = {
345079,
345081,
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
["Arsenal: Armas dos Mestres-das-suturas"] = {
345098,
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
426328,
},
["Convocação da Caçada"] = {
345110,
},
["Cravespinhos"] = {
345111,
345207,
},
["Pó de Piscadinha"] = {
345112,
345168,
345169,
},
["Induto do Exílio Inescrutável"] = {
345124,
345125,
},
["Spell Reflect Test"] = {
345127,
},
["Reanimador Espectrofásico Descartável"] = {
345130,
345179,
348477,
},
["Obrigação da Nobreza"] = {
345138,
345213,
345252,
345254,
345258,
345259,
345260,
345350,
345555,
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
345151,
},
["Ecos do Sofrimento"] = {
345145,
345146,
345148,
345149,
345150,
345152,
345153,
},
["Bênção da Gratidão"] = {
345155,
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
345256,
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
["Garras do Breu"] = {
345293,
},
["Travessia para a Adega da Raiz"] = {
345294,
},
["Travessia para a Gruta Distante"] = {
345295,
},
["Travessia para os Poços Longínquos"] = {
345296,
},
["Travessia para a Consolação de Arkélios"] = {
345297,
},
["Travessia para o Retiro Esquecido"] = {
345298,
},
["Travessia para os Subterrâneos de Ardena"] = {
345299,
345300,
345301,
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
345319,
345320,
345500,
},
["Corte no Pescoço"] = {
345321,
},
["Ping Instructor"] = {
345322,
},
["Dom do Campeão"] = {
345323,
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
345328,
345329,
345331,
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
["Quietude da Morte"] = {
345340,
},
["Ímpeto Natural"] = {
345341,
345342,
345343,
},
["Ânima Debilitante"] = {
345344,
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
["Tormento Ruidoso"] = {
345353,
},
["[DNT] Magister Soul Channel"] = {
345355,
},
["Cancelar Cargas"] = {
345356,
},
["Corrente Odiosa"] = {
345357,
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
["Ilusão: Espírito Devoto"] = {
345392,
},
["Pedra de Regresso Kyriana"] = {
345393,
},
["[DNT] Z'rali Rescue Credit"] = {
345394,
},
["Guardião de Portal Cosmético"] = {
345395,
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
["Ostracismo"] = {
345421,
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
["Fermata da Fada Guardiã"] = {
345451,
},
["Fermata da Fada Irascível"] = {
345452,
345456,
},
["Fermata da Fada Benevolente"] = {
345453,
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
["Frasco de Putrefação"] = {
345464,
345465,
},
["Gosma Dissolvente"] = {
345466,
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
345474,
345484,
345485,
345502,
345537,
345538,
},
["[DNT] Sire Denathrius Slain"] = {
345481,
},
["Realidade Ilimitada"] = {
345482,
},
["Avançar O preço da informação"] = {
345486,
},
["Aparato do Realinhamento Espacial"] = {
345487,
},
["Gosma Infinitamente Divisível"] = {
345489,
345490,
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
["Nova de Fogo Maior"] = {
345523,
},
["Confusão do Teurgo Louco"] = {
345524,
},
["[DNT] Ping-Vole"] = {
345529,
},
["Bateria Anímica Sobrecarregada"] = {
345530,
},
["Emissor de Campo de Ânima"] = {
345531,
345533,
345534,
},
["Chamas Necróticas"] = {
345532,
},
["Surto Empíreo"] = {
345541,
345544,
},
["Toxina de Esfolasa"] = {
345545,
345546,
345547,
},
["Gancho de Carne Sobressalente"] = {
345548,
},
["Filactério Carregado"] = {
345549,
},
["Restauração do Filactério"] = {
345550,
},
["Filactério Revolvente"] = {
345551,
},
["Escudo Estígio"] = {
345554,
407787,
407816,
413760,
},
["Algibeira dos Lacaios Espúrios"] = {
345567,
},
["Lacaio Espúrio"] = {
345568,
345640,
346032,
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
["Tempestade Estígia"] = {
345613,
345616,
},
["Bênção da Serenidade"] = {
345615,
345620,
345634,
},
["Cabeça Obtida"] = {
345619,
},
["Reproduzir Introdução da Juíza"] = {
345622,
},
["Estouro da Morte"] = {
345623,
345624,
345625,
},
["Remorso"] = {
345632,
},
["Abomistouro"] = {
345638,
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
345667,
345668,
},
["Estalar de Dedos"] = {
345669,
},
["[DNT] Snapped"] = {
345670,
},
["Infusão de Carne"] = {
345672,
345673,
},
["[DNT] A Mourneblade Born"] = {
345682,
},
["Vantagem do Vencedor"] = {
345686,
345688,
345691,
},
["Exemplo - Específico para Montaria"] = {
345692,
},
["Rapidez Feéria"] = {
345694,
345696,
},
["Ampola de Essência Espectral"] = {
345695,
},
["Vísceras do Ódio Coalescido"] = {
345697,
},
["Favorecimento Realizado"] = {
345702,
},
["Requisições Cumpridas"] = {
345703,
},
["Erupção Espectral"] = {
345704,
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
["Visual Effect [DNT]"] = {
345731,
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
["Foice Espectral"] = {
345739,
},
["Comissário Penadinho"] = {
345740,
},
["Penadinho Perdido"] = {
345741,
},
["Larião Atacante"] = {
345742,
},
["Lariãozinho"] = {
345744,
},
["Lareira Sempre Acesa"] = {
345745,
},
["[DNT] Gurney Visual"] = {
345752,
},
["Providenciar Maca"] = {
345753,
},
["Armadura Corporal de Corretor"] = {
345756,
347993,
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
345990,
348006,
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
409349,
412817,
},
["Guardião dos Feérios"] = {
345769,
345771,
},
["Apreensão de Contrabando"] = {
345770,
345996,
345997,
346006,
346096,
},
["Cura Feéria"] = {
345772,
},
["Bênção Feéria"] = {
345773,
},
["Olhando"] = {
345780,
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
["Indumentária: Armadura de Tecido do Gladiador Medonho"] = {
345794,
345796,
},
["Indumentária: Armadura de Couro do Gladiador Medonho"] = {
345797,
345798,
},
["[DNT] Summon Soothing Vesper"] = {
345799,
},
["Indumentária: Armadura de Malha do Gladiador Medonho"] = {
345800,
345831,
},
["Rubi Sangralma"] = {
345801,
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
["Códice Sinistro"] = {
345828,
345858,
345859,
345877,
},
["Predestinação"] = {
345829,
},
["Indumentária: Armadura de Placa do Gladiador Medonho"] = {
345833,
345835,
},
["[DNT] Harvester of Wrath - Phase"] = {
345834,
},
["Indumentária: Armadura de Placa do Gladiador Sinistro"] = {
345836,
345838,
},
["Convocar Comissário"] = {
345837,
},
["Enchanted Instrument [DNT]"] = {
345839,
345855,
345860,
},
["Indumentária: Armadura de Malha do Gladiador Sinistro"] = {
345840,
345841,
},
["Indumentária: Armadura de Couro do Gladiador Sinistro"] = {
345842,
345843,
},
["Indumentária: Armadura de Tecido do Gladiador Sinistro"] = {
345844,
345845,
},
["Indumentária: Armadura de Placa do Gladiador Notório"] = {
345846,
345847,
},
["Indumentária: Armadura de Malha do Gladiador Notório"] = {
345849,
345850,
},
["Indumentária: Armadura de Couro do Gladiador Notório"] = {
345851,
345852,
},
["Indumentária: Armadura de Tecido do Gladiador Notório"] = {
345853,
345854,
},
["Evocar Demônio Formal"] = {
345856,
},
["Mordomo Demônio Formal"] = {
345857,
},
["Meditação de Combate"] = {
345861,
},
["Frenesi Focado"] = {
345862,
1244544,
},
["Marca da Pureza"] = {
345863,
},
["Medidas de Segurança"] = {
345869,
345870,
363164,
363165,
},
["[DNT] Spawn Note Periodic Controller"] = {
345873,
},
["Onda da Morte"] = {
345876,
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
345897,
345907,
345908,
},
["Suprimentos de Laboratório do Carlinhos"] = {
345899,
},
["[DNT] Jaina Beam"] = {
345903,
},
["[DNT] Jailer Beam"] = {
345909,
},
["Véspera da Convocação"] = {
345912,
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
["Ampola de Visgo Regenerativo"] = {
345939,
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
["Arsenal: Baú de Armas da Dúvida"] = {
345956,
},
["Arsenal: Baú de Armas da Sabedoria"] = {
345958,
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
["Arsenal: Armas do Aspirante Reverente"] = {
345972,
},
["legal"] = {
345974,
},
["Extração de Essência"] = {
345980,
},
["Extrator de Essência"] = {
345981,
},
["Summon Baby Slime"] = {
345983,
},
["Prontidão para o Combate"] = {
345984,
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
346204,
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
["Desequilíbrio"] = {
346038,
},
["Ônus do Filactério"] = {
346040,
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
354538,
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
["[DNT] Place Egg"] = {
346120,
},
["Toque das Chamas"] = {
346121,
346216,
357392,
370176,
},
["Indumentária: Vestimenta do Dissonante"] = {
346126,
},
["Indumentária: Induto do Dissonante"] = {
346128,
},
["Indumentária: Malha de Anéis do Dissonante"] = {
346129,
},
["Indumentária: Plastrão do Dissonante"] = {
346131,
},
["Caçador Dimensional Viridiano"] = {
346136,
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
["Portal Portátil do Atendente: Bastião"] = {
346167,
},
["Portal Portátil do Atendente: Oribos"] = {
346168,
},
["Portal Portátil do Atendente: Ardena"] = {
346170,
},
["Portal Portátil do Atendente: Maldraxxus"] = {
346171,
},
["Portal Portátil do Atendente: Revendreth"] = {
346173,
},
["Festive Synod"] = {
346175,
},
["Abduzido"] = {
346176,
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
["\"Ascendido Lindinho\""] = {
346181,
},
["\"Fada Alada\""] = {
346182,
},
["[DNT] PoA Boss Tracker"] = {
346183,
346190,
},
["Personal Phase (DNT)"] = {
346185,
352741,
},
["Disparo da Alma"] = {
346186,
346189,
},
["Target (DNT)"] = {
346187,
},
["Luci"] = {
346192,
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
346208,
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
["Coleira de Mascote Górjura"] = {
346226,
},
["Estígia Fumegante"] = {
346227,
346228,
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
346371,
},
["Portal Area Trigger Visual"] = {
346234,
},
["Area Trigger Movement Controller"] = {
346235,
},
["Trapaceiro Vergônteo"] = {
346236,
},
["Broker Teleport In (DNT)"] = {
346238,
},
["Tonteamento Incalculável"] = {
346239,
346376,
},
["Recomposição de Ânima"] = {
346240,
346241,
},
["Despedaçar Determinação"] = {
346243,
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
["Vergônteo Folhinvernal"] = {
346260,
},
["[DNT] Immunity Aura"] = {
346261,
346262,
347181,
},
["Natureza Mais Sombria"] = {
346263,
346264,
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
347299,
},
["Orbe de Contenção"] = {
346276,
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
346289,
346291,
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
346303,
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
["Chamusco de Lanterna"] = {
346318,
},
["Toque de Maldraxxus"] = {
346321,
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
346329,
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
360998,
360999,
361000,
361001,
},
["Ferocidade Desvinculada"] = {
346340,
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
["Marés da Peste"] = {
346348,
},
["Bola de Rato"] = {
346349,
346350,
346351,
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
["Teste de Linha Cônica"] = {
346388,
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
["Crédito de Abate - Válvula Flamejante"] = {
346400,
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
352542,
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
["Especial de Montaria Mascote"] = {
346408,
},
["Redemoinho de Mascote"] = {
346409,
},
["Torrente Selvagem"] = {
346410,
346411,
346413,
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
["Visão Titânica"] = {
346427,
1226323,
1226328,
1226338,
},
["Alerta de Vultos-da-morte"] = {
346430,
},
["Lâminas de Abate"] = {
346431,
346433,
346439,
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
["Foco do Ritual"] = {
346447,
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
["Consertar Espelho"] = {
346455,
},
["Active Mirror [DNT]"] = {
346456,
},
["Queima!"] = {
346458,
},
["Ira Glacial"] = {
346459,
346469,
346525,
352999,
353808,
362566,
},
["Alma Vingativa"] = {
346460,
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
["Impacto Fásico"] = {
346480,
},
["Estouro Doloroso"] = {
346483,
},
["Chamado dos Atormentados"] = {
346484,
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
["Atrair: Integrantes do Grupo"] = {
346497,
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
["Runa do Oblívio Estígia"] = {
346539,
},
["Oblívio Estígio"] = {
346541,
},
["Corrente de Âncora"] = {
346547,
},
["Ira de Sin'dane"] = {
346549,
},
["AICast: Start Escort [DNT]"] = {
346550,
},
["Planador de Tazavesh"] = {
346554,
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
["Toxina do Flagelo de Almas"] = {
346604,
},
["Segurando Livro"] = {
346606,
385229,
},
["Irradiar Dor"] = {
346607,
346610,
346611,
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
["Traquinagem Mágica"] = {
346649,
452533,
1236603,
},
["[DNT] Fox Ping"] = {
346650,
},
["Erupção Orgulhosa"] = {
346655,
346656,
346657,
346658,
346660,
346661,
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
346685,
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
["Explosão Estígia"] = {
346688,
},
["Riposta do Duelista"] = {
346690,
},
["Evocar Atendente Obediente"] = {
346692,
346695,
346696,
346698,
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
["PH Wolf Serpent"] = {
346718,
},
["Serenata"] = {
346719,
365072,
},
["Local de Oração"] = {
346720,
},
["Enviar Ping a Alexandros"] = {
346721,
},
["Infecção Estígia"] = {
346722,
1294993,
1294994,
1295022,
1295080,
1298817,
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
397078,
},
["Repaired: Bell 01 [DNT]"] = {
346749,
},
["Baba de Vulto"] = {
346751,
346752,
346753,
346754,
346755,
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
366827,
},
["Abdutor Estígio"] = {
346767,
346769,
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
["Posicionar Correntes do Céu"] = {
346772,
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
["Campo Descontaminante"] = {
346828,
},
["Marca na Alma"] = {
346835,
348177,
348178,
},
["[DNT] Achievement Tracking"] = {
346837,
346838,
346839,
346865,
},
["Talismã do Desafio Designado"] = {
346841,
346849,
346850,
346864,
},
["Resíduo Alquímico"] = {
346844,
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
["Marca do Carcereiro"] = {
346871,
346875,
348168,
348169,
348187,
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
["Talismã Estabilizador da Alma"] = {
346917,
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
["Manifestar Dor"] = {
346944,
346945,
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
346959,
346960,
346964,
347036,
348359,
348360,
359415,
},
["Estilhaço de Nascente"] = {
346958,
346982,
},
["Campo Expurgante"] = {
346961,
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
["Sobreposição de Ativação de Moldacarne"] = {
346968,
346970,
},
["[DNT] Summon Vault Defender"] = {
346971,
},
["Mortalha de Alma"] = {
346972,
},
["Alma Nascente"] = {
346977,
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
347015,
1234686,
},
["Armadura Esmagada"] = {
346986,
374642,
},
["[DNT] Glimmerflies"] = {
346988,
},
["Corpo de Visgo Reativo"] = {
346989,
},
["RP de Recipiente de Tormento"] = {
346993,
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
347014,
347028,
},
["Dummy Magic Nuke"] = {
347018,
},
["Signo da Ocultação"] = {
347020,
},
["Costura Bem Apertada"] = {
347024,
347050,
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
["[DNT] Hide North Widget"] = {
347038,
},
["[DNT] Hide South Widget"] = {
347039,
},
["[DNT] Mysteries of Death - Complete"] = {
347040,
},
["Infusão Estígia"] = {
347042,
},
["Giro de Corrente de Cartas"] = {
347043,
},
["Corrupção Estígia"] = {
347044,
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
["Essência de Fendívago Aprisionada"] = {
347080,
},
["Palavra de Revocação"] = {
347086,
350687,
352763,
352764,
355318,
357919,
358713,
},
["Ataque Cristalino"] = {
347090,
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
["Bolsos Extradimensionais"] = {
347107,
},
["Bracelete da Primazia"] = {
347108,
},
["Lupa do Encanto Excepcional"] = {
347109,
},
["Insígnia de Ranque: Aquisicionista"] = {
347110,
},
["Receptáculo dos Espíritos Desafortunados"] = {
347111,
},
["Catalisador do Apocalipse"] = {
347112,
347133,
347144,
},
["Prisma Ritualístico da Fortuna"] = {
347113,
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
["Garras Enegrecidas"] = {
347130,
347131,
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
["Onda de Trepidação"] = {
347143,
347145,
347146,
},
["Conduíte de Padecimento"] = {
347147,
347186,
},
["Técnica Tripla"] = {
347150,
347152,
348706,
348707,
352343,
1245751,
1245752,
1245756,
},
["Golpe de Gancho"] = {
347151,
348058,
353595,
353596,
},
["Repugnância Concentrada"] = {
347154,
},
["Rajada Tempestuosa"] = {
347156,
347157,
396036,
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
347401,
347521,
},
["Abominação - Mãe Teixeira"] = {
347169,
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
347175,
347176,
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
["Sacrifício do Ancião"] = {
347193,
},
["Visuals [DNT]"] = {
347194,
353850,
353893,
353913,
354418,
},
["Proteção do Ancião"] = {
347195,
},
["Evocar Stânikos"] = {
347196,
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
["Punho Remendado"] = {
347209,
},
["Alimentado pela Violência"] = {
347213,
347214,
383103,
383104,
},
["Barreira Fanática"] = {
347223,
},
["Passo Flanqueante"] = {
347225,
351225,
},
["test - ljs"] = {
347229,
},
["Rato-da-gorja da Velocidade Incomum"] = {
347231,
},
["Miasma Tocado pela Gorja"] = {
347232,
348065,
},
["Imbuidor Fantasmático"] = {
347233,
347234,
347235,
347236,
347237,
347238,
347239,
347240,
},
["Corrente Levitante Animada"] = {
347241,
},
["Dilaceração Ensombrecida"] = {
347242,
},
["Grito Depressivo"] = {
347243,
},
["Talho Abissal"] = {
347244,
},
["Caos Estígio"] = {
347245,
347246,
347247,
},
["Senhor dos Moscadáveres"] = {
347250,
},
["Talhasa Pairante"] = {
347251,
},
["Activate Object - Open"] = {
347252,
},
["Activate Object - Close"] = {
347253,
},
["Coaxeiro de Guerra Cruel"] = {
347255,
347256,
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
["Uivo do Predador"] = {
347283,
},
["Pavor Irredutível"] = {
347286,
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
347292,
347454,
347512,
347518,
352997,
355386,
355387,
357621,
362568,
},
["Phylactery Death Cosmetic"] = {
347293,
347505,
},
["Feitiço de Gerar Progenitor"] = {
347304,
},
["Drenagem de Energia do Guardião Progenitor"] = {
347305,
},
["Fogo de Fusão"] = {
347314,
},
["Refração de Energia: Ofensiva"] = {
347321,
},
["Energy Core Cosmetics A"] = {
347328,
},
["Feixe de Amplificação: Ofensiva"] = {
347330,
347331,
},
["Pulso de Disrupção"] = {
347337,
387862,
},
["Realidade Desintegrada"] = {
347361,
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
348329,
348331,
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
["Mão Esquelética com Dedos Pegajosos"] = {
347378,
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
347407,
347408,
347410,
347773,
},
["Buscar Memórias Perdidas"] = {
347413,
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
["Arsenal: Armas do Gladiador Medonho"] = {
347437,
347438,
},
["Arsenal: Armas do Aspirante Medonho"] = {
347439,
347440,
},
["Arsenal: Armas do Aspirante Sinistro"] = {
347441,
347442,
},
["Arsenal: Armas do Gladiador Sinistro"] = {
347443,
347444,
},
["Arsenal: Armas do Aspirante Notório"] = {
347445,
347446,
},
["Arsenal: Armas do Gladiador Notório"] = {
347447,
347448,
},
["Arsenal: Armas do Aspirante Corrompido"] = {
347449,
347450,
},
["Arsenal: Armas do Gladiador Corrompido"] = {
347451,
347452,
},
["[DNT] Summon Blocker"] = {
347453,
},
["Filé com Muito Limão e Ervas"] = {
347455,
347457,
},
["Deidade Genérica"] = {
347456,
},
["Olho do Carcereiro: Sem Grau 5"] = {
347459,
},
["Shuri"] = {
347481,
347485,
347610,
352241,
354447,
1245579,
1245580,
1245583,
},
["Vesparaz"] = {
347491,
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
347509,
347510,
347511,
},
["Salva de Precisão"] = {
347516,
347517,
348551,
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
["Espancador Domado"] = {
347536,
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
["Neutralizador de Sentinela"] = {
347596,
},
["Jogado da Carruagem"] = {
347598,
358841,
},
["Rastreamento de Rubi Imbuído"] = {
347600,
347601,
},
["Marca da Banshee"] = {
347607,
467902,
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
352311,
352312,
352845,
353660,
353687,
354968,
354970,
355073,
355148,
355347,
355348,
355369,
355488,
355490,
355491,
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
358703,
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
347633,
},
["Estrela de Energia"] = {
347635,
347636,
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
["Privilégio de Denathrius"] = {
347649,
},
["Oribos - Portal Between Floors - UP - West"] = {
347651,
},
["Anima Charge"] = {
347658,
},
["Oribos - Portal Between Floors - UP - East"] = {
347659,
},
["Adaga Sombria"] = {
347670,
348089,
353935,
467741,
467745,
},
["Névoa Voraz"] = {
347671,
347679,
347683,
347712,
347715,
347733,
347737,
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
["Soltar Animais"] = {
347739,
},
["Music (DNT)"] = {
347753,
347890,
347892,
},
["Relíquia dos Primogênitos"] = {
347760,
},
["[DNT] Hit Stalkers"] = {
347770,
},
["Entrega Expressa"] = {
347771,
474765,
474766,
556607,
},
["Área Expressa"] = {
347772,
},
["Filtro de Spam"] = {
347775,
},
["Mão do Carcereiro"] = {
347795,
353618,
},
["Flecha Farpada"] = {
347807,
351000,
},
["Couraça-de-cristal-de-berilo"] = {
347810,
},
["Abrasacéu Safira"] = {
347812,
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
["Aprimoramento Velado"] = {
347901,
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
347928,
353513,
353514,
353515,
466990,
466991,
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
["Proteção do Guardião"] = {
347958,
},
["Armadura Corporal Giratória"] = {
347964,
347992,
353422,
365745,
},
["Lâmina do Tira-vida"] = {
347976,
347977,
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
348001,
348002,
},
["Deter"] = {
348003,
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
348054,
348070,
348737,
348981,
351141,
355747,
358271,
},
["Aura da Voz"] = {
348057,
},
["Rebimboca Retorcida"] = {
348059,
},
["Rebimbocamento Positivo"] = {
348060,
348061,
},
["Mãos Místicas Desencarnadas"] = {
348063,
348068,
348073,
356919,
},
["Conferir Brinquedos e Mascotes"] = {
348066,
},
["Fratura da Alma"] = {
348071,
348072,
348076,
358611,
358613,
358616,
362565,
},
["Lança Ofensiva"] = {
348074,
},
["Network Maintenance [DNT]"] = {
348079,
},
["Amplificação: Matriz de Defesa"] = {
348082,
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
348092,
348093,
351840,
351841,
352842,
354575,
354576,
354577,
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
350066,
},
["Conviva Gentil"] = {
348119,
},
["Reiniciar Missões de Rastreamento"] = {
348122,
},
["Reacoplar"] = {
348124,
348372,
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
["Armadura Corporal"] = {
348130,
348282,
353220,
},
["Hinário do Caminho"] = {
348135,
348140,
348141,
},
["Lira do Propósito Sagrado"] = {
348136,
348137,
},
["Sino Divino do Instrutor"] = {
348138,
348139,
367896,
},
["[DNT] Leap Of Faith Cooldown Reset"] = {
348142,
},
["Cena de Jeremy com Texto"] = {
348144,
},
["Forma de Banshee"] = {
348146,
350564,
352690,
353224,
359361,
},
["[DNT] Launch 8.3 Breadcrumb Quest"] = {
348158,
},
["Surto Coagulado"] = {
348160,
},
["Anciente Andarilho"] = {
348162,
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
["Bravura Adormecida"] = {
348236,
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
348524,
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
["[DNT] Send Wave 01"] = {
348297,
},
["[DNT] Send Wave 02"] = {
348298,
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
1214457,
},
["Sobrescrever Chuva"] = {
348332,
},
["Campo de Refração"] = {
348334,
348339,
348340,
348353,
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
["Mirror Teleport"] = {
348362,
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
["Feitiço de Gerar Núcleo de Energia"] = {
348378,
},
["Feixe de Amplificação: Defesa"] = {
348379,
348380,
},
["Mísseis da Matriz de Defesa"] = {
348381,
348382,
348383,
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
348428,
445207,
},
["Cópia"] = {
348429,
348430,
362419,
362420,
},
["Remover Estilhaço de Alma"] = {
348431,
349021,
},
["[DNT] Orange Rune Pick Up"] = {
348435,
},
["Código de controle: Helvete"] = {
348437,
},
["[DNT] Security Panel Trigger"] = {
348438,
},
["Código de controle: Lys"] = {
348447,
},
["Código de controle: Skog"] = {
348449,
},
["Código de controle: Fryse"] = {
348450,
},
["Código de controle: Morke"] = {
348451,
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
["Erupção de Agrilhochamas"] = {
348463,
356870,
},
["Manto Duradouro de Ve'nari"] = {
348464,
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
348474,
350144,
350145,
350151,
},
["Ruína Espetosa"] = {
348475,
},
["Defeito de Reanimação Espectrofásica"] = {
348478,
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
["Selo da Vingança"] = {
348506,
348507,
},
["Martelo Reverberante"] = {
348508,
348513,
348520,
356317,
359035,
},
["[DNT] Green Verification Aura"] = {
348509,
},
["[DNT] Yellow Verification Aura"] = {
348510,
},
["Sanguessuga Empanturrada de Sangue"] = {
348511,
348512,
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
["Teleporte: Chaga Necrótica"] = {
348529,
},
["Teleporte: Empéstia"] = {
348531,
},
["Teleporte: Brumas de Tirna Scithe"] = {
348533,
},
["Torres da Ascensão"] = {
348535,
},
["Teleporte: Teatro da Dor"] = {
348536,
},
["Teleporte: O Outro Lado"] = {
348537,
},
["Teleporte: Profundezas Sanguinárias"] = {
348538,
},
["Elixir da Vida Reposta"] = {
348541,
348542,
348543,
},
["[DNT] Titan Console Display"] = {
348544,
},
["Orbe da Restauração"] = {
348545,
348546,
348548,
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
["Bolsinha de Grômulo"] = {
348560,
},
["Lourival"] = {
348561,
},
["[DNT] Note Stacks"] = {
348563,
},
["Jogar Bebida"] = {
348566,
},
["Jazz"] = {
348567,
350319,
},
["Interlúdio Infinito"] = {
348568,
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
348603,
348743,
},
["Poça Relampejante"] = {
348606,
348608,
},
["Coluna de Raio"] = {
348609,
348610,
},
["Impacto das Terras Agrestes"] = {
348611,
348612,
348613,
},
["Martelorangue"] = {
348614,
348615,
348616,
348657,
348658,
348659,
},
["[DNT] Bron Driver Record Aura"] = {
348624,
},
["Telelampejo"] = {
348625,
},
["Tiro Desconsagrante"] = {
348626,
348627,
350652,
356377,
356378,
356379,
387429,
387440,
},
["Rabdomancia Estígia"] = {
348628,
},
["Visual (DNT)"] = {
348630,
},
["Sifão de Estígia"] = {
348633,
348713,
348714,
},
["GGO - Test Spell - Shield"] = {
348637,
},
["Retorno dos Malditos"] = {
348638,
},
["Broker Curator Teleport Impact [DNT]"] = {
348641,
},
["Dark Evocation Cosmetic"] = {
348651,
357954,
},
["Coleta de Estilhaço de Alma"] = {
348652,
348653,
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
["Soul Ignition (Test)"] = {
348718,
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
["Gorm de Guerra Cruel"] = {
348769,
348770,
},
["Estilhaço Glacial"] = {
348774,
348777,
},
["Cosmetic Spawn Spell"] = {
348781,
},
["Avaliação de Ameaça"] = {
348784,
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
348867,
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
["Dest Selector [DNT]"] = {
348888,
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
["Construction Finished [DNT]"] = {
348906,
},
["Semente Selvagem Etérea"] = {
348908,
348909,
},
["Semente Selvagem Frígida"] = {
348910,
348911,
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
["Looted Antonement Crypt Key [DNT]"] = {
348982,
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
358681,
},
["Confirmation Check [DNT]"] = {
348992,
349002,
349003,
349005,
349006,
349007,
349008,
349009,
349010,
349011,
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
349028,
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
349050,
349053,
349139,
349150,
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
["Resplendor Propagante"] = {
349101,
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
["Cancel Entourage [ DNT]"] = {
349253,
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
349300,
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
["Aprimorador de Travessia dos Corretores"] = {
349397,
},
["Transformação da Corrupção"] = {
349405,
},
["Correntes da Dominação"] = {
349419,
349451,
349458,
352317,
352318,
352319,
356650,
356769,
367931,
368643,
369045,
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
349498,
349628,
349629,
350013,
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
349663,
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
["Construction Started [DNT]"] = {
349743,
},
["Foundation Spawned  [DNT]"] = {
349745,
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
["GGO - Test - Line Attack"] = {
349795,
},
["Consumição Total"] = {
349797,
349798,
349800,
349801,
349803,
349808,
},
["[DNT] Spawn Dissolve + Bats"] = {
349809,
},
["_JKL - test"] = {
349810,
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
["Espreitador-de-guerra Cruel"] = {
349823,
349824,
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
350417,
350430,
350432,
350434,
},
["Ascensão do Passo Puro"] = {
349853,
},
["DNT - Test Spell for Descriptions"] = {
349856,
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
["Impacto Totalmente Carregado"] = {
349874,
350288,
350289,
350425,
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
["Test Sound - Broker Music Short Activate [DNT]"] = {
349915,
},
["Pedra Rúnica Desgastada"] = {
349916,
349917,
351074,
},
["Evocar Assassinos"] = {
349922,
351124,
351125,
351126,
351127,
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
349933,
349934,
349940,
349942,
},
["Brúfalo Nobre"] = {
349935,
},
["Play IGC: Bastion"] = {
349936,
349937,
349946,
},
["Zigue-zigue Âmbar"] = {
349943,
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
["Disparo da Zerekriss"] = {
349975,
349990,
350014,
350130,
357186,
},
["Arrasto de Correntes"] = {
349978,
349979,
355180,
356009,
356010,
356073,
358609,
358760,
410299,
},
["Inserir Página"] = {
349982,
349983,
349984,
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
["Alma Desafiadora"] = {
350011,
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
350034,
353069,
354002,
354004,
421873,
1221010,
},
["Olhar Esmagador de Artura"] = {
350036,
350038,
350039,
350040,
355670,
356075,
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
["Ânima Corrosiva"] = {
350045,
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
["Garras da Malícia"] = {
350076,
350077,
350080,
350082,
350694,
353332,
355123,
357810,
357811,
},
["Golpe Descendente de Aradne"] = {
350078,
350081,
350083,
350084,
350085,
350087,
350093,
350098,
350099,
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
350100,
350110,
350691,
},
["Correntes da Danação"] = {
350101,
350102,
},
["Terminal"] = {
350103,
350563,
},
["Réquiem Pesaroso de Brynja"] = {
350104,
350107,
350109,
350111,
351139,
351142,
},
["Agente de"] = {
350105,
},
["Lócus do Pesar"] = {
350112,
350152,
},
["[NYI] Hot Streak"] = {
350113,
350115,
},
["Dissolução de Entrada Necro"] = {
350114,
1296477,
1312046,
},
["Matador de Ratos-da-gorja"] = {
350116,
350590,
},
["Alma de Arconte"] = {
350117,
350119,
},
["Precognição"] = {
350124,
350135,
377360,
377362,
},
["Cosmetic - Slime Helmet"] = {
350125,
},
["Fantomtástico"] = {
350127,
},
["Poder Fantomtástico"] = {
350128,
},
["Técnica Sombria"] = {
350129,
350131,
350133,
},
["Estandarte Fincado"] = {
350139,
1277188,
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
1279165,
1279281,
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
350167,
350169,
350207,
350355,
350421,
353043,
353425,
353426,
353427,
355509,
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
350184,
350185,
},
["Devolver Fantom"] = {
350182,
350266,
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
["Magmacasco"] = {
350219,
},
["Lesma de Magma Líquido"] = {
350220,
},
["Phase 2 Trigger"] = {
350221,
350222,
},
["Impiedade"] = {
350223,
358588,
358589,
358592,
358596,
358602,
358805,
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
["Poção de Putrefação"] = {
350233,
350237,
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
350262,
350263,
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
350269,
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
["Phylactery Exclusion Target"] = {
350272,
},
["Glacial Spike Near Death Cosmetic"] = {
350273,
},
["Evocar Canaz-sombra Feral"] = {
350274,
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
["Impacto na Alma"] = {
350283,
},
["[DNT] Attendant Hand Orb"] = {
350285,
},
["Canção da Dissolução"] = {
350286,
350287,
},
["Salto Necrótico"] = {
350310,
},
["[DNT] Rampart Loc 4"] = {
350340,
},
["Massa Disforme"] = {
350342,
350343,
357154,
},
["Cancel Vehicle Aura"] = {
350344,
355233,
355235,
},
["Asas da Raiva"] = {
350365,
350374,
352756,
352757,
},
["[DNT] Rampart Loc 5"] = {
350376,
},
["Refrão Reverberante"] = {
350385,
350462,
352752,
352753,
},
["Procissão da Tristeza"] = {
350388,
350390,
},
["Estouro de Fragmentação"] = {
350389,
350391,
350492,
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
350797,
350798,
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
350428,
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
["Amplificação Ofensiva"] = {
350444,
350445,
},
["Cancelar 350445"] = {
350446,
},
["Refração de Energia: Defesa"] = {
350450,
350513,
},
["Diplomacia Ovoxcepcional"] = {
350451,
},
["Lente Perfurante"] = {
350453,
350803,
358526,
},
["De Ovo Virado"] = {
350454,
},
["Sobrecarga Instável"] = {
350457,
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
["Lealdade de Skyja"] = {
350472,
356066,
356067,
356068,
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
["Ligação de Essência"] = {
350482,
350483,
350486,
},
["[DNT] Ride Drum Vehicle"] = {
350484,
},
["Reivindicar Pontuação"] = {
350487,
},
["Malevolência Persistente"] = {
350489,
350490,
},
["Objetivo Concluído"] = {
350493,
},
["Neutralização de Ameaça"] = {
350496,
350498,
350502,
356090,
356092,
356098,
356101,
356103,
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
350520,
410511,
410515,
410517,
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
["[DNT] Kill Credit - Enter Altar of Domination"] = {
350528,
},
["Retorno ao Front"] = {
350535,
},
["Fragmentos do Destino"] = {
350541,
350542,
350550,
352744,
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
["Fragmento do Destino"] = {
350553,
350555,
353160,
353162,
353179,
353182,
353507,
},
["Chamado da Eternidade"] = {
350554,
350568,
350810,
350819,
350832,
351213,
353041,
353430,
356065,
357116,
357732,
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
350578,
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
["Detectar Enganação"] = {
350591,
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
350606,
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
["[DNT] Ceremony Trigger"] = {
350619,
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
["Chase with Danica (DNT)"] = {
350626,
350755,
},
["Theotar - Holidays [DNT]"] = {
350628,
},
["Nova da Agonia"] = {
350629,
},
["Sentimento Saltitante"] = {
350630,
},
["Aura da Nova da Agonia"] = {
350632,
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
350647,
350648,
350736,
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
350672,
354439,
354440,
354441,
354475,
354535,
354632,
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
["Correntes Potencializadas"] = {
350702,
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
["Corrupção Acediosa"] = {
350713,
351835,
},
["Enviado Diplomático"] = {
350714,
},
["Montar Viscoso"] = {
350715,
350716,
350718,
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
["Voar para a Fortaleza Celeste"] = {
350751,
},
["Attendant Wounded Visual (DNT)"] = {
350757,
350955,
350956,
351154,
},
["Olhar Aniquilador"] = {
350763,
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
350801,
358843,
},
["Energia em Colapso"] = {
350804,
},
["Última Hora"] = {
350805,
350811,
350838,
350841,
350843,
1253805,
},
["Bola Espinhosa"] = {
350806,
350872,
},
["Sofrimento do Carcereiro"] = {
350808,
350809,
352559,
355756,
},
["Sofrimento Disseminado"] = {
350816,
351827,
355753,
355754,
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
["Eco da Eternidade"] = {
350826,
},
["Vínculo Mortal"] = {
350828,
351143,
351155,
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
350847,
355914,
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
["Rio das Almas"] = {
350851,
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
350858,
350860,
350875,
350885,
351080,
351493,
356499,
},
["Incursão Veloz"] = {
350855,
},
["Mortalha da Banshee"] = {
350857,
},
["9.1 Maw Assault - Maldraxxus - Clean up Champion Quests (MDE)"] = {
350861,
},
["Poder Amaldiçoado"] = {
350865,
},
["Matador de Desafios"] = {
350871,
350873,
},
["Teleporte para Exoramas"] = {
350874,
},
["Teleporte para Superfície"] = {
350876,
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
["Olho da Entalhadora"] = {
350899,
351414,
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
350910,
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
350921,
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
["Peitoral dos Ossos Despertos"] = {
350935,
351433,
},
["Equipamento Mnemônico"] = {
350936,
351687,
351697,
351698,
351699,
351700,
351703,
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
351044,
},
["Som de Dor"] = {
351045,
},
["Ataque Indireto"] = {
351047,
352796,
},
["[DNT] Kill Credit: Incense"] = {
351048,
351784,
},
["[DNT] Kill Credit: Anima"] = {
351049,
},
["Óbito do Visgo"] = {
351053,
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
["Concussão da Ventilação"] = {
351070,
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
["Ligação com Relíquia"] = {
351088,
},
["Brejal Abandonado"] = {
351089,
351913,
351914,
351915,
351917,
},
["Sutura Resiliente"] = {
351093,
351921,
351922,
},
["Fragmentação de Energia"] = {
351095,
351096,
351098,
351099,
351101,
},
["Cancelar Evocação: Kleia"] = {
351097,
},
["Phase Transition"] = {
351102,
351104,
385989,
},
["Ataque Relâmpago de Shurikens"] = {
351119,
351120,
351121,
351122,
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
405723,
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
["Códice de Vigor Renovado"] = {
351138,
},
["Padrão de Espetos 05: Colunas em Direções Aleatórias"] = {
351144,
},
["Melhores Juntos"] = {
351146,
352498,
352527,
358879,
472357,
},
["Caminho dos Devotos"] = {
351147,
352874,
352875,
352876,
},
["Determinação Recuperada"] = {
351149,
352916,
352917,
352918,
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
351170,
351188,
351936,
356062,
356552,
356553,
358878,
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
351211,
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
["Kill Credit - True Heart Spear"] = {
351217,
},
["Odyn Informed Conversation [DNT]"] = {
351224,
},
["Alma Entregue"] = {
351229,
351230,
351231,
351232,
352066,
},
["Forma Paisana"] = {
351239,
367996,
368437,
372014,
376785,
376787,
379034,
382916,
1253994,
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
["[DNT] Kah-Than Delay"] = {
351259,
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
["Rearm Aura Check"] = {
351289,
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
351298,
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
["Vigor Amaldiçoado"] = {
351307,
},
["Primeira Técnica"] = {
351308,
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
["[DNT] Kill Credit: Offering"] = {
351312,
},
["[DNT] Kill Credit: Anima Collector"] = {
351313,
},
["[DNT] Set Music to Zero"] = {
351315,
},
["Orbe Decrépito"] = {
351317,
351327,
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
["Evocar Orbes Decrépitos"] = {
351353,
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
["Chama Renascida"] = {
351385,
},
["Marca das Forjas da Alma"] = {
351390,
},
["Ping - Everlasting Flame"] = {
351395,
},
["Marca de Mort'regar"] = {
351396,
},
["Marca dos Recônditos Superiores"] = {
351397,
},
["Cajado Despedaçado"] = {
351398,
},
["Ressentimento"] = {
351399,
355294,
},
["[DNT] Chain Pile Visual"] = {
351400,
},
["Prototranca Mezônica"] = {
351405,
366042,
366106,
},
["Dorso-do-trovão Alfa Concedido"] = {
351408,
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
["Foco Letárgico"] = {
351452,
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
351467,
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
["Bênção da Alma Veloz"] = {
351486,
},
["Esperança Eterna"] = {
351489,
},
["17º Aniversário do WoW"] = {
351490,
},
["Rajada do Centurião"] = {
351494,
351508,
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
["Carga Sobrenatural"] = {
351527,
351531,
351561,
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
["Blessing of the Vengeful Soul [DEPRECATED]"] = {
351549,
},
["Golpes Decrescentes"] = {
351550,
},
["Tiro Longo de Ânima"] = {
351553,
351622,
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
352729,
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
["Bombardeio de Ânima"] = {
351609,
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
["[DNT] Interact Anima Fissure - Effects"] = {
351619,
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
["[DNT] Use Item"] = {
351627,
351882,
351883,
351884,
351885,
351886,
351887,
351888,
351889,
},
["Leap to Battle (DNT)"] = {
351628,
},
["Dano Gelado OU Dano contra Alvos Congelados"] = {
351635,
},
["Vermeloque de Ametista Impecável"] = {
351636,
},
["[DNT] Generic Arbiter Vision Shader"] = {
351638,
},
["Largar Mercadorias"] = {
351645,
},
["Nova de Hiperluz"] = {
351646,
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
["Algibeira Volátil"] = {
351679,
351682,
367901,
367902,
},
["Invocar Destino"] = {
351680,
351685,
353044,
},
["Cicatrizes do Destino"] = {
351690,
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
["Heal Self Max (DNT)"] = {
351705,
430004,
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
353334,
},
["A Vida é um Aperitivo"] = {
351748,
353365,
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
359040,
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
387759,
},
["[DNT] Client A - Zovaal's Cauldron"] = {
351756,
351757,
},
["Maré Profunda"] = {
351759,
},
["Concha Congelada"] = {
351762,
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
["Nova Agonizante"] = {
351779,
351787,
351794,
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
["[DNT] Kill Credit: Journal"] = {
351783,
},
["[DNT] Kill Credit: Search Complete"] = {
351785,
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
["Ratamites de Cauda Longa"] = {
351847,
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
["Explosão de Ratamite"] = {
351852,
351859,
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
["Onda Assombrosa"] = {
351869,
351870,
352271,
354070,
359134,
},
["Golpes Sorvedouros"] = {
351871,
382258,
},
["Destruição Vingativa"] = {
351875,
352292,
352293,
},
["Lança de Korayn"] = {
351878,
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
["Surto Temporal"] = {
351896,
403540,
405926,
405941,
405943,
406243,
406284,
406367,
406393,
406396,
406492,
406498,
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
["Técnica Secreta de So'leah"] = {
351926,
351927,
351952,
351953,
368509,
368510,
368512,
368513,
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
["Teleport to Tremaculum Wall [DNT]"] = {
351934,
352298,
352544,
},
["Truco ao Resgate!"] = {
351935,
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
351961,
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
351966,
351971,
351973,
351974,
353400,
453331,
453332,
453333,
453335,
},
["Invocar Rosatroz"] = {
351967,
},
["Realinhar Destino"] = {
351969,
353428,
357739,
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
["Credenciais Falsas"] = {
351986,
351987,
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
352016,
352037,
352074,
354165,
354166,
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
394698,
1296213,
1296229,
1296230,
1296385,
1296387,
1296392,
1296436,
},
["Bolas Espinhosas"] = {
352052,
358989,
359400,
359495,
},
["Active Energy Core A Player Trigger"] = {
352053,
},
["Protocolo de Vigilância"] = {
352054,
354245,
355165,
},
["Pouso de Xândria"] = {
352056,
},
["Push Cash"] = {
352058,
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
352991,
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
["Credenciais Aceitáveis"] = {
352081,
352091,
},
["Pústulas Estremecentes"] = {
352086,
},
["Exit Arena (DNT)"] = {
352087,
},
["Enter Arena (DNT)"] = {
352089,
},
["Marcha dos Renegados"] = {
352090,
352092,
352094,
352096,
352899,
352900,
352901,
359354,
},
["Corrida Rápida Kyriana"] = {
352093,
352111,
},
["Potencialização da Thanator"] = {
352101,
},
["Rastro Viscoso"] = {
352108,
352427,
},
["Manobras Ondulantes"] = {
352109,
352561,
352562,
},
["Gosmícula do Carlinhos"] = {
352110,
352500,
358127,
},
["Retomada em Massa"] = {
352112,
},
["Livre de Tormento"] = {
352113,
352114,
},
["Disfarce Frágil"] = {
352115,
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
1280854,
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
352141,
352142,
352143,
352144,
352147,
355935,
357330,
358023,
358026,
},
["Saída de Ar"] = {
352157,
352982,
},
["Peguei!"] = {
352160,
},
["Voo nas Terras Sombrias"] = {
352177,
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
["Espectrômetro Brilhalma"] = {
352186,
352938,
352939,
352940,
358379,
},
["Adaptação Reativa"] = {
352187,
352789,
352790,
352791,
352792,
},
["Acelerador de Ânima Efusivo"] = {
352188,
353248,
353349,
360277,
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
352216,
352220,
352238,
352257,
352258,
352269,
355155,
},
["Gritos dos Atormentados"] = {
352215,
358327,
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
["Pisada Torturada"] = {
352223,
358328,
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
352228,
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
["Soulbind Trait [DNT]"] = {
352247,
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
352259,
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
["Cura de Primeira Classe"] = {
352270,
352273,
},
["Entrega de Primeira Classe"] = {
352274,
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
["Chamado de Xufa"] = {
352289,
},
["Degustação"] = {
352295,
},
["Interact (Summon Temel) [DNT]"] = {
352297,
},
["Missão de Temel"] = {
352299,
},
["Veneno de Sangue de Gorm"] = {
352302,
},
["[DNT] Inside Boss Death Plane"] = {
352305,
362387,
366747,
},
["Mão de Bahmethra"] = {
352309,
},
["Elos de Bahmeht"] = {
352310,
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
352331,
355707,
355709,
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
["Seta dos Valorosos"] = {
352347,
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
["Ira Imorredoura"] = {
352355,
354848,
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
["Pele Rochosa Regenerativa"] = {
352365,
352802,
},
["Passos Ligeiros"] = {
352366,
354050,
354051,
354052,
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
["Falha Fatal"] = {
352373,
354053,
354054,
},
["Unstable Energy Trigger A"] = {
352376,
},
["Presença de Mort'regar"] = {
352377,
},
["Resquício: Poder dos Recônditos Superiores"] = {
352382,
352384,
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
["Energizando Elo"] = {
352385,
},
["Energia Radiante"] = {
352386,
352394,
},
["Resquício: Ecos de Mort'regar"] = {
352387,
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
["Impactos de Fissura"] = {
352390,
352393,
355331,
},
["Reunir Agentes-vigias"] = {
352391,
},
["Resquício: Calor da Forja da Alma"] = {
352392,
352397,
352398,
353676,
353678,
353679,
353680,
353681,
358892,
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
["Preservação Pecaminosa"] = {
352405,
352882,
},
["Tática de Intimidação"] = {
352415,
353210,
353211,
},
["Investida com Salto de Aldalil"] = {
352416,
},
["Presença no Campo de Batalha"] = {
352417,
352858,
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
352426,
393984,
},
["Kill Credit: Poison Enemy [DNT]"] = {
352428,
},
["Elemencarta Minúscula em Envelope"] = {
352429,
352436,
352452,
352540,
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
["Cortapernas da Caçada Selvagem"] = {
352441,
},
["Coroa de Flores de Dragador"] = {
352442,
},
["Cobertura Viscosa"] = {
352448,
352451,
1300169,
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
["Reagrupamento de Sobreviventes"] = {
352502,
352857,
352861,
},
["Corações Ligados"] = {
352503,
352871,
352881,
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
["Ira de Carlinhos"] = {
352520,
352528,
352533,
352534,
},
["[DNT] Cosmetic Venthyr Faked Attack"] = {
352529,
},
["Kevin's Wrath Absorb"] = {
352532,
},
["Ajuda de Carlinhos"] = {
352536,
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
["Crescidinho"] = {
352543,
352712,
352713,
352714,
352715,
352716,
352717,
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
["Cajado de Niya"] = {
352583,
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
["Siphon Fury (DNT)"] = {
352626,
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
352649,
443993,
444001,
444131,
},
["Furacórdio do Patrulheiro"] = {
352650,
352651,
352652,
352663,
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
["Formação da Sentinela"] = {
352660,
355150,
},
["Attack Sentry Creature Visuals"] = {
352661,
},
["Cena re Revelação de Vashj Concluída"] = {
352662,
},
["Disparo da Sentinela"] = {
352664,
352665,
365305,
365307,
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
["Carregar a Lâmina Rúnica"] = {
352696,
},
["Boss Spawn Conversation [DNT]"] = {
352701,
},
["Intervenção Incidental"] = {
352703,
352754,
},
["Redirecionamento Incidental"] = {
352705,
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
["Cão das Trevas Imorredouro"] = {
352742,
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
352767,
354557,
358540,
},
["Mãos Extras"] = {
352760,
352761,
1255591,
},
["Brasa Explosiva"] = {
352768,
1242010,
1246574,
},
["Vingador"] = {
352771,
352783,
362629,
363183,
},
["[DNT] Summon Wild Hunt Guardian"] = {
352775,
352777,
352784,
352785,
},
["[DNT] Base Titanic Gaze Vis"] = {
352776,
},
["Sonhos Despertos"] = {
352779,
353477,
358122,
},
["Sonhos Astutos"] = {
352782,
353472,
},
["Explorador de Sonhos"] = {
352786,
353353,
353354,
},
["Pedra de Fenda Desequilibrada"] = {
352788,
352795,
352915,
353628,
354799,
},
["Mangual de Brasas"] = {
352793,
},
["Confortado"] = {
352794,
361217,
456858,
},
["Maw Blast (DNT)"] = {
352797,
352801,
},
["Sair da Fenda"] = {
352798,
355691,
},
["Coletado"] = {
352799,
},
["Emboscada Vorkai"] = {
352800,
353077,
353138,
353733,
353773,
},
["Quest Launch - Focusing the Eye [DNT]"] = {
352804,
},
["Estratagema da Caçada Selvagem"] = {
352805,
353254,
353286,
353793,
},
["Exaltação da Caça"] = {
352806,
353203,
},
["Foco de Ânima"] = {
352807,
},
["Acabou o Tempo"] = {
352808,
},
["Vínculos da Irmandade"] = {
352810,
},
["Spectral Attendant [DNT]"] = {
352815,
},
["[DNT] Grant Keystone"] = {
352816,
},
["Truque da Lunamora: Encolher"] = {
352817,
},
["Truque da Lunamora: Crescer"] = {
352818,
},
["Scholar Illusion [DNT]"] = {
352821,
353061,
},
["Teleporte de Tal-Galan"] = {
352822,
},
["Scholar Casting FX [DNT]"] = {
352825,
352851,
},
["Orbe do Escrutínio"] = {
352827,
},
["[DNT] Guard Stand"] = {
352828,
},
["Prisão do Véu"] = {
352829,
},
["Carregando Botão"] = {
352832,
},
["Bolvar Discussion (DNT)"] = {
352835,
},
["Pegando Gentilmente"] = {
352839,
},
["Amadurecendo Vulto"] = {
352841,
},
["Aprisionar Almas"] = {
352847,
352850,
},
["Impacto Afogador"] = {
352849,
},
["Moriaz, a Vermelha"] = {
352853,
},
["Cosmetic - Helya Casting"] = {
352855,
},
["Cosmetic - Primus Casting"] = {
352856,
},
["Juntos Novamente"] = {
352859,
},
["Botão"] = {
352860,
},
["Recompensa do Rival Desacorrentado"] = {
352862,
355026,
355033,
355036,
355040,
},
["Recompensa do Combatente Desacorrentado"] = {
352863,
355028,
355034,
355037,
355042,
},
["Recompensa do Desafiante Desacorrentado"] = {
352866,
355025,
355031,
355035,
355038,
},
["Tesouro do Gladiador Desacorrentado"] = {
352867,
},
["Recompensa do Duelista Desacorrentado"] = {
352869,
},
["Equipamento da Gosmícula"] = {
352870,
},
["[DNT] Summon Uther"] = {
352873,
},
["Runecarver Returns (DNT)"] = {
352877,
},
["Dócil"] = {
352880,
},
["Teach Taxi Node (DNT)"] = {
352889,
},
["Keeper's Respite Meeting (DNT)"] = {
352890,
},
["1º Andar"] = {
352894,
},
["2º Andar"] = {
352895,
},
["3º Andar"] = {
352896,
},
["4º Andar"] = {
352897,
},
["5º Andar"] = {
352898,
},
["Canhão de Impacto"] = {
352903,
352906,
352907,
363483,
},
["I Can Drain This Devourer [DNT]"] = {
352904,
},
["9.1 Soul River - FX - Chicken - Terragrue - Aura - EZ"] = {
352913,
},
["[DNT] Maw Blast Instakill"] = {
352920,
},
["[DNT] Maw Fire Instakill"] = {
352922,
},
["Passochifre Pelecéu"] = {
352926,
},
["Coletar Magma"] = {
352934,
352935,
352945,
},
["Impávido"] = {
352937,
352941,
352942,
352943,
352944,
355332,
431870,
},
["Autorreposição"] = {
352946,
352947,
352948,
},
["Reflexos Bons"] = {
352949,
354590,
},
["Armadilha de Arame Farpado"] = {
352953,
},
["Harmonizado com Ânima"] = {
352959,
352960,
},
["Matador de Elite"] = {
352961,
352963,
352964,
},
["Mexer com o Destino"] = {
352966,
352967,
352968,
356164,
},
["Saqueador de Ânima"] = {
352972,
355374,
355375,
355626,
},
["Herói dos Pontos"] = {
352973,
},
["Nova Potencializada"] = {
352975,
358000,
},
["Chapter 3 Notes (DNT)"] = {
352983,
},
["Potencializado pelos Elementos"] = {
352985,
},
["Eye of the Jailer Personal Phase (DNT)"] = {
352992,
},
["Sombra de Lunamora"] = {
352995,
353055,
353056,
},
["Maw Wall [DNT]"] = {
352996,
},
["Play RTC: TEMP Helya Conversation (DNT)"] = {
353008,
},
["Play RTC: TEMP Helya Message (DNT)"] = {
353009,
},
["Play RTC: TEMP Helya (DNT)"] = {
353010,
},
["Credit - Ilskahorn Used  [DNT]"] = {
353011,
},
["Blow Ilskahorn [DNT]"] = {
353013,
},
["Mecanismo Vigoroso"] = {
353016,
353017,
},
["Periodic Push - Overhearing Here (DNT)"] = {
353018,
},
["Periodic Push - Birds of a Feather (DNT)"] = {
353019,
},
["Ping Maldraxxi Troop 1 (DNT)"] = {
353020,
},
["Ping Maldraxxi Troop 2 (DNT)"] = {
353021,
},
["Maldraxxi Troop Chatter [DNT]"] = {
353022,
},
["Wrath of Odyn Creation (DNT)"] = {
353024,
},
["Wrath of Odyn Creation Visuals (DNT)"] = {
353025,
},
["[DNT] Revendreth Anima"] = {
353026,
353027,
},
["Courier from Oribos to Skyhold (DNT)"] = {
353028,
},
["Periodic Push - Focusing the Eye (DNT)"] = {
353029,
},
["Summon Hostile"] = {
353031,
},
["Evocar Erudito Roh-Suir"] = {
353034,
},
["Comedor de Almas do Gladiador Desacorrentado"] = {
353036,
},
["Chuva Estelar Cósmica"] = {
353038,
353062,
360890,
360892,
360893,
360894,
360896,
},
["Torment Missile Garrosh"] = {
353046,
},
["Torment Missile B"] = {
353047,
},
["Torment Missile C"] = {
353048,
},
["Torment Missile D"] = {
353049,
},
["Start RTC: Allies Captured [DNT]"] = {
353050,
},
["End RTC: Allies Captured [DNT]"] = {
353051,
},
["Memorial Interact"] = {
353052,
},
["Memorial Interact 2"] = {
353053,
},
["Maintain Summon: Scholar Roh-Suir"] = {
353057,
},
["Claustrofóbico"] = {
353059,
353060,
363708,
},
["Claustrofobia"] = {
353066,
1301310,
1301565,
1301929,
1301931,
1301932,
1301933,
},
["Armadilha Farpada"] = {
353067,
353068,
},
["Oprimir os Apavorados"] = {
353070,
},
["Cosmic Starfall"] = {
353074,
},
["Quest Tracker Ve'lor"] = {
353078,
},
["Apertar Botão"] = {
353088,
},
["Armado - Ganho de Poder"] = {
353089,
},
["Botão Pronto"] = {
353095,
353558,
},
["Alavanca Pronta"] = {
353096,
353559,
},
["Paulada Pronta"] = {
353097,
353560,
},
["Golpe Entorpecente"] = {
353100,
413538,
416809,
},
["Devotion Aura"] = {
353101,
},
["Maletada"] = {
353104,
},
["Olhar Vigilante"] = {
353108,
353270,
353441,
1254622,
},
["Credit - Eye of the Jailer Defeated  [DNT]"] = {
353112,
},
["Ride with Danica to Korthia (DNT)"] = {
353113,
},
["Preservar a Natureza"] = {
353114,
362486,
},
["Maré Viva"] = {
353115,
},
["Congelada"] = {
353116,
},
["Fórmula Fortalecedora"] = {
353118,
},
["Tanatofobia"] = {
353119,
353121,
355712,
355714,
},
["O Pior dos Destinos"] = {
353122,
353123,
},
["Execution Order"] = {
353125,
},
["[DNT] Debug all Spikes up"] = {
353126,
355112,
},
["[DNT] Debug all Spikes down"] = {
353127,
},
["Arcanosfera"] = {
353128,
353129,
353132,
361382,
361383,
361384,
397622,
397623,
397624,
397689,
397690,
397693,
397694,
397697,
397698,
},
["Impacto de Contenção"] = {
353133,
},
["Resgatar Prisioneiro"] = {
353135,
},
["Restraining Blast"] = {
353136,
},
["Summon Defiance Acolyte"] = {
353137,
},
["Ataque Desesperado"] = {
353139,
},
["[DNT] Final Battle"] = {
353140,
},
["Summon: Bonesmith Heirmir [DNT]"] = {
353142,
},
["Ladrão"] = {
353145,
353146,
353164,
353165,
353168,
353169,
353170,
353208,
355430,
355431,
},
["Maintain: Bonesmith Heirmir [DNT]"] = {
353148,
},
["Realinhamento: Horário"] = {
353149,
358123,
},
["Realinhamento: Anti-horário"] = {
353150,
},
["[DNT] Vehicle Record"] = {
353152,
},
["Summon: Lord Herne [DNT]"] = {
353153,
},
["Maintain: Lord Herne [DNT]"] = {
353154,
},
["Summon: Margrave Sin'dane [DNT]"] = {
353156,
},
["Maintain: Margrave Sin'dane [DNT]"] = {
353157,
},
["Summon: Thiernax [DNT]"] = {
353158,
},
["Maintain: Thiernax [DNT]"] = {
353159,
},
["[DNT] Summon Rune - Orange"] = {
353161,
},
["[DNT] Summon Plaguey"] = {
353163,
353166,
},
["Conjurante"] = {
353167,
462075,
},
["Caçando com Huln"] = {
353171,
353172,
},
["Reached Boss Area [DNT]"] = {
353173,
359129,
},
["Nevoeiro Estígio"] = {
353174,
353175,
353183,
355595,
356653,
},
["Boss Killed [DNT]"] = {
353177,
},
["Remove All Guardians [DNT]"] = {
353180,
},
["Tecelão da Paz"] = {
353181,
353331,
},
["Archivist Ritual Position [DNT]"] = {
353185,
},
["Comandar Pestento"] = {
353186,
},
["Mascote Pestento"] = {
353187,
},
["Sintonizar Cajado Excelso"] = {
353188,
},
["Infectar"] = {
353189,
360590,
},
["Ritual Participation [DNT]"] = {
353190,
374745,
391223,
},
["Esperança que Brota Eterna"] = {
353192,
},
["Destino Extemporâneo"] = {
353193,
353194,
353195,
},
["Grilhão do Fomentador da Guerra Superior Direito"] = {
353199,
},
["Cosmetic Chain Trigger"] = {
353200,
353437,
353438,
353439,
},
["Ilusão Distrativa"] = {
353201,
},
["Abominito"] = {
353204,
353206,
},
["Empowering the Lodestaff, NPC [DNT]"] = {
353205,
},
["Empowering the Lodestaff, NPC - Large [DNT]"] = {
353207,
},
["Empowering the Lodestaff Cancel"] = {
353212,
},
["Broker Carry Box Aura"] = {
353213,
},
["O Verdadeiro Caminhante da Gorja"] = {
353214,
},
["[DNT] Summon Rune - Yellow"] = {
353216,
},
["[DNT] Summon Rune - Blue"] = {
353217,
},
["[DNT] Summon Rune - Purple"] = {
353218,
},
["Relocate"] = {
353219,
},
["Batida da Batera"] = {
353221,
},
["[DNT] Kill Credit: Infected"] = {
353222,
},
["Bombardeio de Fada"] = {
353228,
},
["Serpe Aetérea Imbuída"] = {
353230,
},
["Cosmetic - Sit (WASit02) - RZN"] = {
353235,
},
["Read Book Credit [DNT]"] = {
353239,
353240,
353241,
353246,
},
["[DNT] Korthia - Sound Squisher"] = {
353249,
},
["[DNT] Weakened"] = {
353250,
},
["[DNT] Already Infected"] = {
353251,
},
["Bigorna Potente de Dália"] = {
353253,
355854,
},
["Controlando Áquilon"] = {
353257,
},
["Rally the Troops (DNT)"] = {
353258,
},
["[DNT] Teleport: Broker Camp"] = {
353261,
},
["Campo de Comunicação Permitida"] = {
353262,
353340,
},
["Planador do Mestre do Cartel"] = {
353263,
},
["Planador de Fiduciário do Xy"] = {
353264,
},
["Planador de Vândalo"] = {
353265,
},
["Chá do Duque Enlouquecido"] = {
353266,
354016,
354017,
354018,
},
["Armadilha de Livro!"] = {
353267,
353268,
353320,
353471,
},
["Comunicação Permitida"] = {
353269,
},
["Blocker Aura: No Watchers [DNT]"] = {
353271,
},
["Provação de Tal-Galan"] = {
353274,
353275,
353282,
},
["Purging Protocol Pulse Visual"] = {
353276,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
