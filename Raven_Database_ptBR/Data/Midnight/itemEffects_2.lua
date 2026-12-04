local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["Extrair Essência Perdida no Tempo"] = {
413920,
},
["Valentia"] = {
413922,
},
["Profanar com Tecido Amaldiçoado"] = {
414097,
},
["Profanar com Couro Combalido"] = {
414098,
},
["Profanar com Escamas Flageladas"] = {
414099,
},
["Profanar com Metal da Morte-viva"] = {
414100,
},
["Casquete do Pensamento Embelezado"] = {
414103,
},
["Purificar Capacete"] = {
414105,
},
["Purificar Omoplatas"] = {
414106,
},
["Purificar Peitoral"] = {
414107,
},
["Purificar Braçadeiras"] = {
414108,
},
["Purificar Manoplas"] = {
414109,
},
["Purificar Cinto"] = {
414110,
},
["Purificar Perneiras"] = {
414111,
},
["Purificar Botas"] = {
414112,
},
["Pegadores de Raiz Sombria"] = {
414250,
},
["Lobo de Guerra Branco"] = {
414316,
},
["Grifo Preto Voraz"] = {
414323,
},
["Albatroz Dedo-de-ouro"] = {
414324,
418938,
},
["Dragão Tempestavil"] = {
414326,
418941,
},
["Cão Sulfuroso"] = {
414327,
},
["Jaganata Aperfeiçoado"] = {
414328,
418890,
},
["Subjugador do Flagelo"] = {
414334,
},
["Ídolo de Ohn'ahra"] = {
414338,
},
["Rusziona"] = {
414377,
},
["Pedra Volante da Tempestade Ecoante"] = {
414380,
},
["Belastrasza"] = {
414428,
},
["Bombazul"] = {
414533,
},
["Metronógrafo de Melly"] = {
414551,
},
["Tecido Amaldiçoado"] = {
414564,
},
["Couro Combalido"] = {
414565,
},
["Escamas Flageladas"] = {
414566,
},
["Metal da Morte-viva"] = {
414567,
},
["Esticadores de Canela"] = {
414590,
},
["Fragmento Paracausal de Sulfuras"] = {
414856,
418894,
},
["Fragmento Paracausal de Val'anyr"] = {
414872,
418892,
},
["Fragmento Paracausal do Martelo da Perdição"] = {
414928,
418898,
},
["Princesa Vorquinstrasza"] = {
414934,
},
["Golpes Bélicos"] = {
414936,
},
["Adorno Ilusório: Sonhos"] = {
414946,
},
["Zhusadormu"] = {
414962,
},
["Fragmento Paracausal de Azzinoth"] = {
414968,
418899,
},
["Zalethgos"] = {
414973,
},
["Brasão Onírico do Dragonetinho Encantado"] = {
414985,
},
["Enxameador Real"] = {
414986,
},
["Brasão Onírico da Serpe Encantada"] = {
414988,
},
["Brasão Onírico do Aspecto Encantado"] = {
414989,
},
["Posidriss"] = {
414991,
},
["Fragmento Paracausal da Gélido Lamento"] = {
415006,
418897,
},
["Morte Encarnada"] = {
415130,
},
["Óculos Escuros Dourados Periódicos"] = {
415163,
},
["Metronógrafo de Melly++"] = {
415175,
},
["Ritual do Sortílego"] = {
415213,
},
["Fragmento Paracausal de Pinatrom, Lâmina Embebida do Caça-marés"] = {
415284,
418893,
},
["Vestimenta do Reparador de Fenda"] = {
415497,
},
["Poção de Cura do Andassonho"] = {
415569,
415628,
},
["Destino Encapsulado"] = {
421662,
},
["Destino Encapsulado Maior"] = {
415613,
},
["Como Foi Prenunciado"] = {
415646,
},
["Poção dos Sonhos Desfeitos"] = {
423414,
},
["Armadura Cerimonial de Valhalas"] = {
415811,
},
["Cota da Disciplina"] = {
415814,
},
["Vestes do Vivificador"] = {
415823,
},
["Farpela Decorosa"] = {
415824,
},
["Relaxado"] = {
415842,
},
["Dádiva do Lobo de Guerra Branco"] = {
415887,
},
["Chá de Botão-da-paz Sonolento"] = {
416001,
},
["Devoção Onírica"] = {
416047,
},
["Dádiva do Grifo Preto Voraz"] = {
416104,
},
["Marcando Alvo"] = {
416112,
},
["Travessa de Festa Portátil"] = {
416145,
416149,
},
["Pedra da Alma do Lorde Nihilus"] = {
416229,
},
["Grimório do Diabrete Vil do Fogo do Inferno"] = {
416330,
},
["Grimório do Diabrete Vil Tocado pelo Caos"] = {
416336,
},
["Grimório do Diabrete Vil Trapaceiro"] = {
416339,
},
["Grimório do Diabrete Bestial"] = {
416344,
},
["Grimório do Diabrete do Fogo Negro"] = {
416352,
},
["Grimório do Diabrete do Gelo Vil"] = {
416360,
},
["Grimório do Diabrete do Fogo Mórbido"] = {
416364,
},
["Grimório do Diabrete Preso ao Éter"] = {
416366,
},
["Grimório do Diabrete Brasavil"] = {
416368,
},
["Somnicerne Ardente"] = {
416560,
},
["Somnicerne Cinzento"] = {
416561,
},
["Somnicerne Fulgurante"] = {
416562,
},
["Somnicerne Assolado"] = {
416563,
},
["Somnicerne Seivoso"] = {
416565,
},
["Espadim Intrépido"] = {
416682,
},
["Espadim Valente"] = {
416683,
},
["Nexus de Arruinamago"] = {
416684,
},
["Lança-fogo Defumado"] = {
416685,
},
["Vigilante da Tempestade"] = {
416686,
},
["Guardião Sagrado"] = {
416687,
},
["Fatiador de Icor"] = {
416688,
},
["Porrete Rochacrânio"] = {
416689,
},
["Guia do Errante"] = {
416690,
},
["Purificador Remodelado"] = {
416691,
},
["Chapéu de Couro Santificado"] = {
416692,
},
["Posicionar Tocha da Colheita"] = {
416791,
},
["Harmonização do Sonho"] = {
416877,
426871,
426931,
426932,
426933,
},
["Fyr'alath, o Demolidor de Sonhos"] = {
417000,
420248,
},
["Petrescama Profética"] = {
417050,
417356,
},
["Fúria de Fyr'alath"] = {
417131,
},
["Fenoceronte Ancestral"] = {
417245,
},
["Ampulheta Acelerante"] = {
417449,
},
["Astutinha"] = {
417464,
},
["Semente do Sonho Gigante"] = {
425848,
},
["Ritual do Caçador Vil Gorjakaus"] = {
417510,
},
["Grimório do Caçador Vil Zorothiano"] = {
417529,
},
["Gambito do Ladrão do Tempo"] = {
417534,
417545,
},
["Grimório do Caçador Vil Antorano"] = {
417546,
},
["Grimório da Vilgorja Voraz"] = {
417547,
},
["Estandarte Fumegante dos Aspectos"] = {
417591,
},
["Ampulheta"] = {
417592,
},
["Bacinete Quântico"] = {
417639,
},
["Semente do Sonho Pequena"] = {
425872,
},
["Semente do Sonho Roliça"] = {
425871,
},
["Juntando as Peças"] = {
417775,
},
["Cavalgaventos Algariano"] = {
417888,
},
["Tyrita Ecoante"] = {
417939,
417959,
},
["Omoplatas Quânticas"] = {
417963,
},
["Luvas Quânticas"] = {
417964,
},
["Peito d'Armas Quântico"] = {
417965,
},
["Perneiras Quânticas"] = {
417966,
},
["Espada Quântica"] = {
1286293,
},
["Maça Quântica"] = {
1286292,
},
["Machado Quântico"] = {
1286291,
},
["Montante Quântico"] = {
1286290,
},
["Machadão Quântico"] = {
1286289,
},
["Martelão Quântico"] = {
1286288,
},
["Cajado Quântico"] = {
1286287,
},
["Arma de Haste Quântica"] = {
1286277,
},
["Arco Quântico"] = {
1286286,
},
["Besta Quântica"] = {
1286285,
},
["Arma de Fogo Quântica"] = {
1286284,
},
["Faca Quântica"] = {
1286283,
},
["Soqueira Quântica"] = {
1286282,
},
["Glaives de Guerra Quânticas"] = {
417988,
1286281,
},
["Varinha Quântica"] = {
1286280,
},
["Foco Quântico"] = {
1286279,
},
["Escudo Quântico"] = {
1286278,
},
["Filhote de Silvorno"] = {
418029,
},
["Guel'dan"] = {
418036,
},
["Espio"] = {
418038,
},
["Desgritos"] = {
418039,
},
["Robobate 9000"] = {
418041,
},
["Dragonete de Guerra Obsidiano"] = {
418045,
},
["N'Rubi"] = {
418050,
},
["Espelho dos Amanhãs Fraturados"] = {
418527,
},
["Alpati"] = {
418078,
},
["Tobias"] = {
418079,
},
["Bala de Canhão Kultirena"] = {
418088,
},
["Placa do Vingador da Luz"] = {
418179,
},
["Armamentos do Vingador da Luz"] = {
418181,
},
["Segredos do Culto Inominado"] = {
418182,
},
["Lâminas de Ônix Sanguíneo"] = {
418183,
},
["Serpe Arbórea Auspiciosa"] = {
418286,
},
["Bambambã"] = {
418357,
},
["Conduíte Verdejante"] = {
418410,
418579,
},
["Fazer Tabuleta"] = {
418446,
},
["Marreta de Corda"] = {
418448,
},
["Traição Pontiaguda"] = {
418454,
},
["Teleporte para a Vindicaar"] = {
418549,
},
["19º Aniversário do WoW"] = {
418563,
},
["Rédeas Quânticas"] = {
418593,
},
["Usando Óculos de Sol do Pedgi"] = {
418826,
},
["Morrião do Fomentador da Guerra"] = {
418848,
},
["Veste do Fomentador da Guerra"] = {
418849,
},
["Estripador do Fomentador da Guerra"] = {
418850,
},
["Coxotes do Fomentador da Guerra"] = {
418859,
},
["Guarda-pernas do Fomentador da Guerra"] = {
418860,
},
["Perneiras do Fomentador de Guerra"] = {
418861,
},
["Barrete do Fomentador da Guerra"] = {
418866,
},
["Grande Elmo do Fomentador da Guerra"] = {
418867,
},
["Malha de Anéis do Fomentador da Guerra"] = {
418871,
},
["Casquete do Fomentador da Guerra"] = {
418872,
},
["Peitoral do Fomentador da Guerra"] = {
418874,
},
["Pacificador de Valhalas"] = {
418876,
},
["Furapeito de Valhalas"] = {
418877,
},
["Tabardo Utópico"] = {
418878,
},
["Lápide Erguida"] = {
418879,
},
["Braço do Horror Desconhecido"] = {
418880,
},
["Ampulheta Titânica"] = {
418881,
},
["Espadim do Vigia Titânico"] = {
418882,
},
["Coleira do Cão Sulfuroso"] = {
418883,
},
["Escudo do Subjugante"] = {
418884,
},
["Sistema de Trava com Ligas de Aço"] = {
418885,
},
["Parasita Serrilhado"] = {
418886,
},
["Rédeas do Subjugador do Flagelo"] = {
418887,
},
["Rédeas do Grifo Preto Voraz"] = {
418888,
},
["Brafoneiras do Senhor do Fogo"] = {
418891,
421695,
421697,
421698,
421699,
421706,
421707,
421708,
421710,
421711,
421712,
421714,
421715,
421716,
421717,
421718,
421719,
421720,
421721,
421722,
421723,
421724,
421725,
421726,
421728,
421729,
421731,
421732,
421733,
421734,
421736,
421737,
421738,
421739,
},
["Fragmento Paracausal da Shalamayne"] = {
418895,
},
["Canhão Portátil Sobrecarregado"] = {
418900,
},
["Balista Nortenha"] = {
418903,
},
["Fatiador do Chauvinista"] = {
418906,
},
["Veste do Chauvinista"] = {
418907,
},
["Coxotes do Chauvinista"] = {
418916,
},
["Guarda-pernas do Chauvinista"] = {
418917,
},
["Perneiras do Chauvinista"] = {
418918,
},
["Capuz do Chauvinista"] = {
418922,
},
["Barrete do Chauvinista"] = {
418923,
},
["Grande Elmo do Chauvinista"] = {
418924,
},
["Corselete do Chauvinista"] = {
418925,
},
["Casquete do Chauvinista"] = {
418929,
},
["Peitoral do Chauvinista"] = {
418930,
},
["Trompa do Lobo de Guerra Branco"] = {
418934,
},
["Martelete Herético"] = {
418935,
},
["Corta-corações"] = {
418936,
},
["Mão da Ordem"] = {
418937,
},
["Divisor Vilinfesto"] = {
418942,
},
["Arma de Haste Vilinfusa"] = {
418943,
},
["Indumentária: Armadura Cerimonial de Valhalas"] = {
418944,
},
["Indumentária: Vestes do Vivificador"] = {
418945,
},
["Indumentária: Cota da Disciplina"] = {
418946,
},
["Indumentária: Farpela Decorosa"] = {
418947,
},
["Regulador de Projeção de Energia"] = {
418948,
},
["Faca de Força Energética"] = {
418949,
},
["Esmaga-ossos Demoníaco"] = {
418951,
},
["Ferramenta de Aposentar Defeitos"] = {
421659,
},
["Lâmina Amaldiçoada do Flagelo"] = {
418953,
},
["Garras Devoradoras"] = {
418954,
},
["Grão-malho Marcado"] = {
418956,
},
["Machadão Zefirosso"] = {
418957,
},
["Grande Arco Pestilento"] = {
418958,
},
["Galhardete do Corredor de Bronze"] = {
419002,
},
["Amuleto Adornado do Combatente Verdejante"] = {
419004,
},
["Sinete Adornado do Combatente Verdejante"] = {
419005,
},
["Máscara Resiliente do Combatente Verdejante"] = {
419006,
},
["Peito d'Armas Resiliente do Combatente Verdejante"] = {
419007,
},
["Calçotes Resilientes do Combatente Verdejante"] = {
419008,
},
["Ombreiras Resilientes do Combatente Verdejante"] = {
419009,
},
["Luvas Resilientes do Combatente Verdejante"] = {
419010,
},
["Botas Resilientes do Combatente Verdejante"] = {
419011,
},
["Munhecas Resilientes do Combatente Verdejante"] = {
419012,
},
["Cinto Resiliente do Combatente Verdejante"] = {
419013,
},
["Capucho Adamantino do Combatente Verdejante"] = {
419014,
},
["Malha de Anéis Adamantina do Combatente Verdejante"] = {
419015,
},
["Perneiras Adamantinas do Combatente Verdejante"] = {
419016,
},
["Palas Adamantinas do Combatente Verdejante"] = {
419017,
},
["Manoplas Adamantinas do Combatente Verdejante"] = {
419018,
},
["Botinas Adamantinas do Combatente Verdejante"] = {
419019,
},
["Manilhas Adamantinas do Combatente Verdejante"] = {
419020,
},
["Cinturão Adamantino do Combatente Verdejante"] = {
419021,
},
["Manto de Selvatrama do Combatente Verdejante"] = {
419022,
},
["Túnica de Selvatrama do Combatente Verdejante"] = {
419023,
},
["Botinas de Selvatrama do Combatente Verdejante"] = {
419024,
},
["Luvas de Selvatrama do Combatente Verdejante"] = {
419025,
},
["Capuz de Selvatrama do Combatente Verdejante"] = {
419026,
},
["Perneiras de Selvatrama do Combatente Verdejante"] = {
419027,
},
["Ombreiras de Selvatrama do Combatente Verdejante"] = {
419028,
},
["Faixa de Selvatrama do Combatente Verdejante"] = {
419029,
},
["Embraces de Selvatrama do Combatente Verdejante"] = {
419030,
},
["Guarda-braços de Dracônio do Combatente Verdejante"] = {
419031,
},
["Peitoral de Dracônio do Combatente Verdejante"] = {
419032,
},
["Manoplas de Dracônio do Combatente Verdejante"] = {
419033,
},
["Grevas de Dracônio do Combatente Verdejante"] = {
419034,
},
["Elmo de Dracônio do Combatente Verdejante"] = {
419035,
},
["Brafoneiras de Dracônio do Combatente Verdejante"] = {
419036,
},
["Escarpes de Dracônio do Combatente Verdejante"] = {
419037,
},
["Cinta de Dracônio do Combatente Verdejante"] = {
419038,
},
["Medalhão do Combatente Verdejante"] = {
419039,
},
["Insígnia de Diligência do Combatente Verdejante"] = {
419040,
},
["Emblema do Combatente Verdejante"] = {
419041,
},
["Óculos de Tecido do Combatente Verdejante"] = {
419042,
},
["Óculos de Couro do Combatente Verdejante"] = {
419043,
},
["Óculos de Malha do Combatente Verdejante"] = {
419044,
},
["Óculos de Placa do Combatente Verdejante"] = {
419045,
},
["Portador da Chama"] = {
419127,
},
["Criar Centelha dos Sonhos"] = {
419168,
},
["Sedas do Culto Inominado"] = {
419178,
},
["Uniforme de Ônix Sanguíneo"] = {
419220,
},
["Arcana do Alto Erudito"] = {
419249,
},
["Rasgo do Chefe Guerreiro"] = {
419261,
},
["Luz do Leão"] = {
419267,
},
["Cronostase"] = {
419271,
},
["Uivo Sangrento, o Poder do Chefe Guerreiro"] = {
419341,
},
["Possante Fantasmagórica da Eva"] = {
419345,
},
["Patuá do Zela-sonhos"] = {
419368,
420740,
},
["Domínio Infinito"] = {
419421,
},
["Fyrn"] = {
419467,
},
["Emaranhado Purificador"] = {
419528,
},
["Consume Infinitea [DNT]"] = {
419543,
},
["Metronógrafo de Melly+++"] = {
419549,
},
["Gnorme Grrloc"] = {
419567,
},
["Elo Impávido"] = {
419734,
},
["Selo de Teurgo"] = {
419739,
},
["Asinha Gélida"] = {
419773,
},
["[DNT] Slime Glob Looted Event"] = {
419776,
},
["[DNT] On Looted Send Event"] = {
419813,
419816,
},
["Indumentária: Paramentos do Acólito Infinito"] = {
419820,
},
["Fogueira Avivada"] = {
419822,
},
["Fragrâncias dos Esporos"] = {
420046,
},
["Medalha de Dominação"] = {
471864,
},
["Botão Cintilante"] = {
420085,
},
["Gelamundo Lazúli"] = {
420097,
},
["Regando Planta"] = {
469643,
},
["[DNT] Secrets - Toast - Found Clue"] = {
420213,
},
["[DNT] Secret Complete"] = {
420215,
},
["Espelho da Humildade"] = {
420343,
},
["Vestimenta de Renascimento de Ashamane"] = {
420359,
},
["Bênçãos de Renascimento de Ashamane"] = {
420361,
},
["Exoesqueleto de Saronita Coberto de Teias"] = {
420362,
},
["Armamento de Saronita Coberto de Teias"] = {
420365,
},
["Chamas do Blasfemador de Nathreza"] = {
420366,
},
["Glaives do Blasfemador de Nathreza"] = {
420367,
},
["Socapa de Vigilante Possuído"] = {
420368,
},
["Arsenal de Vigilante Possuído"] = {
420369,
},
["Joias do Chamado Sedutor"] = {
420370,
},
["Instrumentos do Chamado Sedutor"] = {
420371,
},
["Troféus do Campeão Selvagem"] = {
420372,
},
["Agressão do Campeão Selvagem"] = {
420373,
},
["Pedra de Regresso Terrana das Profundezas"] = {
420418,
},
["Paramentos do Magíster Belicoso"] = {
420520,
},
["Encantamento do Magíster Belicoso"] = {
420521,
},
["Totem Druídico"] = {
420578,
},
["Escamas do Acumulador de Prata"] = {
420596,
},
["Tesouro do Acumulador de Prata"] = {
420597,
},
["Camuflagem do Guerreiro Passochifre"] = {
420598,
},
["Preferência do Guerreiro Passochifre"] = {
420599,
},
["Iminência do Executor de Krag'wa"] = {
420600,
},
["Ferramentas do Executor de Krag'wa"] = {
420601,
},
["Usar Notas de Austregésilo"] = {
420649,
},
["[DNT]  Prologue Skip Prompt"] = {
420655,
},
["Borrasquita"] = {
420759,
},
["Enchendo o Balde"] = {
421030,
},
["Lâminas Kaldorei do Tradicionalista"] = {
421070,
},
["Evocar Disco Titânico"] = {
421085,
},
["Pedra de Regresso de Medivh"] = {
421147,
},
["Elaboração do Plano"] = {
421225,
},
["Chave Titânica de Tyr"] = {
421255,
},
["[DNT] 10.2.0 Mount Unlock - Q2 - Ash's Book Read"] = {
421426,
},
["Maggzinho"] = {
421516,
},
["Chapéu Cervahaha"] = {
421645,
},
["Indumentária: Adorno do Protetor Kaldorei"] = {
421666,
},
["Grifo da Tempestade da Caixa de Areia"] = {
421692,
},
["Arsenal: Caixa de Armas Cósmica"] = {
421823,
},
["Regador Encantado"] = {
421843,
},
["Cristal de Concentração Titânico"] = {
421889,
},
["Chave de Bloqueio Titânico"] = {
421891,
},
["Cubo de Energia Titânica"] = {
421892,
},
["Capacitor Titânico Grande"] = {
421894,
},
["Dádiva da Vingança Ursina"] = {
421990,
},
["Botando Chapéu Sorrateiramente"] = {
422008,
},
["Iniciador de Teleportal"] = {
422059,
},
["Sorbet de Aguardente sem Açúcar"] = {
422075,
},
["Muda Fumegante"] = {
422081,
422083,
},
["Belor'relos, a Invocadora do Sol"] = {
422141,
},
["Voragem Solar"] = {
422146,
},
["Pedra de Regresso da Chama"] = {
422284,
},
["Cartucheira de Lâminas Curvas"] = {
422297,
},
["Inserir Lâmina"] = {
422303,
},
["Orientação de Erden"] = {
422326,
},
["Orientação de Lydiara"] = {
422327,
},
["Orientação de Shalasar"] = {
422328,
},
["Indumentária: Traje do Campeão Renegado"] = {
422437,
},
["Galho do Anciente Atormentado"] = {
422440,
},
["Raízes do Anciente Atormentado"] = {
422441,
},
["Marca do Sinete Cataclísmico"] = {
422479,
},
["Armadurado Verdejante"] = {
422486,
},
["Indumentária: Holóculos Cromaticamente Calibrados"] = {
422554,
},
["Indumentária: Óculos Escuros Matadores Bio-ópticos Cromaticamente Calibrados"] = {
422556,
},
["Indumentária: Armadura Retinal Cromaticamente Calibrada"] = {
422557,
},
["Indumentária: Canhões Cranianos Cromaticamente Calibrados"] = {
422579,
},
["Indumentária: Supralupas Ectoplásmicas Cromaticamente Calibradas"] = {
422580,
},
["Coração Potente Maculado"] = {
422652,
},
["Indumentária: Traje do Cavalgaventos"] = {
422666,
},
["Indumentária: Traje do Cavalgaventos Trovejante"] = {
422722,
},
["Combinar Restos de Elemental"] = {
422739,
},
["Druid Feral 10.2 Class Set 2pc"] = {
422747,
},
["Druid Feral 10.2 Class Set 4pc"] = {
422748,
},
["Raiva da Chama Sombria"] = {
422750,
},
["Cogumelo Saudável"] = {
422840,
},
["Cogumelo da Maestria"] = {
422842,
},
["Cogumelo Célere"] = {
422843,
},
["Death Knight Blood 10.2 Class Set 2pc"] = {
422850,
},
["Death Knight Blood 10.2 Class Set 4pc"] = {
422851,
},
["Death Knight Frost 10.2 Class Set 2pc"] = {
422852,
},
["Death Knight Frost 10.2 Class Set 4pc"] = {
422853,
},
["Death Knight Unholy 10.2 Class Set 2pc"] = {
422854,
},
["Death Knight Unholy 10.2 Class Set 4pc"] = {
422855,
},
["Demon Hunter Havoc 10.2 Class Set 2pc"] = {
422857,
},
["Distintivo de Amizade Esmeralda de Pip"] = {
422858,
},
["Demon Hunter Havoc 10.2 Class Set 4pc"] = {
422859,
},
["Demon Hunter Vengeance 10.2 Class Set 2pc"] = {
422860,
},
["Demon Hunter Vengeance 10.2 Class Set 4pc"] = {
422861,
},
["Druid Balance 10.2 Class Set 2pc"] = {
422862,
},
["Druid Balance 10.2 Class Set 4pc"] = {
422863,
},
["Druid Guardian 10.2 Class Set 2pc"] = {
422864,
},
["Druid Guardian 10.2 Class Set 4pc"] = {
422865,
},
["Druid Restoration 10.2 Class Set 2pc"] = {
422866,
},
["Druid Restoration 10.2 Class Set 4pc"] = {
422867,
},
["Evoker Augmentation 10.2 Class Set 2pc"] = {
422868,
},
["Evoker Augmentation 10.2 Class Set 4pc"] = {
422869,
},
["Conjurante, Devastação, 10.2, Conjunto de Classe, 2 pç"] = {
422870,
},
["Conjurante, Devastação, 10.2, Conjunto de Classe, 4 pç"] = {
422871,
},
["Evoker Preservation 10.2 Class Set 2pc"] = {
422872,
},
["Evoker Preservation 10.2 Class Set 4pc"] = {
422873,
},
["Hunter Beast Mastery 10.2 Class Set 2pc"] = {
422874,
},
["Hunter Beast Mastery 10.2 Class Set 4pc"] = {
422875,
},
["Hunter Survival 10.2 Class Set 2pc"] = {
422878,
},
["Hunter Survival 10.2 Class Set 4pc"] = {
422879,
},
["Mage Arcane 10.2 Class Set 2pc"] = {
422880,
},
["Mage Arcane 10.2 Class Set 4pc"] = {
422881,
},
["Mage Fire 10.2 Class Set 2pc"] = {
422882,
},
["Mage Fire 10.2 Class Set 4pc"] = {
422883,
},
["Mage Frost 10.2 Class Set 2pc"] = {
422884,
},
["Mage Frost 10.2 Class Set 4pc"] = {
422885,
},
["Monk Brewmaster 10.2 Class Set 2pc"] = {
422886,
},
["Monk Brewmaster 10.2 Class Set 4pc"] = {
422887,
},
["Monk Mistweaver 10.2 Class Set 2pc"] = {
422889,
},
["Monk Mistweaver 10.2 Class Set 4pc"] = {
422890,
},
["Monk Windwalker 10.2 Class Set 2pc"] = {
422891,
},
["Monk Windwalker 10.2 Class Set 4pc"] = {
422892,
},
["Paladin Holy 10.2 Class Set 2pc"] = {
422893,
},
["Paladin Holy 10.2 Class Set 4pc"] = {
422894,
},
["Paladin Protection 10.2 Class Set 2pc"] = {
422895,
},
["Paladin Protection 10.2 Class Set 4pc"] = {
422896,
},
["Priest Discipline 10.2 Class Set 2pc"] = {
422899,
},
["Priest Discipline 10.2 Class Set 4pc"] = {
422900,
},
["Priest Holy 10.2 Class Set 2pc"] = {
422901,
},
["Priest Holy 10.2 Class Set 4pc"] = {
422902,
},
["Priest Shadow 10.2 Class Set 2pc"] = {
422903,
},
["Priest Shadow 10.2 Class Set 4pc"] = {
422904,
},
["Rogue Assassination 10.2 Class Set 2pc"] = {
422905,
},
["Rogue Assassination 10.2 Class Set 4pc"] = {
422906,
},
["Rogue Outlaw 10.2 Class Set 2pc"] = {
422907,
},
["Rogue Outlaw 10.2 Class Set 4pc"] = {
422908,
},
["Rogue Subtlety 10.2 Class Set 4pc"] = {
422909,
},
["Rogue Subtlety 10.2 Class Set 2pc"] = {
422910,
},
["Shaman Elemental 10.2 Class Set 2pc"] = {
422911,
},
["Shaman Elemental 10.2 Class Set 4pc"] = {
422912,
},
["Shaman Enhancement 10.2 Class Set 2pc"] = {
422913,
},
["Shaman Enhancement 10.2 Class Set 4pc"] = {
422914,
},
["Shaman Restoration 10.2 Class Set 2pc"] = {
422915,
},
["Shaman Restoration 10.2 Class Set 4pc"] = {
422916,
},
["Warlock Affliction 10.2 Class Set 2pc"] = {
422917,
},
["Warlock Affliction 10.2 Class Set 4pc"] = {
422918,
},
["Warlock Demonology 10.2 Class Set 2pc"] = {
422919,
},
["Warlock Demonology 10.2 Class Set 4pc"] = {
422920,
},
["Warlock Destruction 10.2 Class Set 2pc"] = {
422921,
},
["Warlock Destruction 10.2 Class Set 4pc"] = {
422922,
},
["Warrior Arms 10.2 Class Set 2pc"] = {
422923,
},
["Warrior Arms 10.2 Class Set 4pc"] = {
422924,
},
["Warrior Fury 10.2 Class Set 2pc"] = {
422925,
},
["Warrior Fury 10.2 Class Set 4pc"] = {
422926,
},
["Warrior Protection 10.2 Class Set 2pc"] = {
422927,
},
["Warrior Protection 10.2 Class Set 4pc"] = {
422928,
},
["Fuso do Desenrolar de Nymue"] = {
422953,
422956,
},
["Frozenheart's Wrath - 1 [DNT]"] = {
422973,
},
["Cinzas da Brasalma"] = {
423021,
},
["Indumentária: Indumentária de Amirdrassil"] = {
423067,
},
["Cristal Cintilante"] = {
423074,
},
["Augúrio da Chama Primeva"] = {
423124,
},
["Cristal de Dispersão Saqueado"] = {
423404,
},
["Orbe Restaurado"] = {
423408,
},
["Flor de Amirdrassil"] = {
423418,
},
["Sussurros do Sonhar Fracos"] = {
423532,
},
["Sussurros do Sonhar Tangíveis"] = {
423537,
},
["Poção de Andar sobre a Água Instável"] = {
423637,
},
["Pepe Festivo"] = {
423674,
},
["Surto Onírico Semilembrado"] = {
423721,
},
["Apanhador de Surto"] = {
423764,
},
["Conhecimento de Percursos Temporais"] = {
423860,
471543,
1229052,
1258529,
},
["Defensores do Surto Fraterno"] = {
423865,
},
["Cervonírico Florescente"] = {
423871,
},
["Cervonírico Tocado pelo Sol"] = {
423873,
},
["Evocar Guardião da Primavera"] = {
423875,
},
["Evocar Resistência do Inverno"] = {
423876,
},
["Cervonírico Reacendido"] = {
423877,
},
["Marca de Q'onzu"] = {
423878,
},
["Guardião da Primavera"] = {
423880,
},
["Cervonírico Lunar"] = {
423891,
},
["Resistência do Inverno"] = {
423902,
},
["Florações Oníricas Dançantes"] = {
423905,
},
["Rocha Favorita de Moragh"] = {
423920,
},
["Pena Verdejante de Ori"] = {
423921,
},
["Presa do Noctigarra Enfurecido"] = {
423925,
},
["Runa de Jubumbra"] = {
423926,
},
["Pitada de Magia Onírica"] = {
423927,
},
["Compartilhar Folha-de-sonho Despedaçada"] = {
423947,
},
["Agrilhoamento Sombrio"] = {
423972,
},
["Senhor do Fogo Rúnico"] = {
424009,
},
["Estandarte Comemorativo Gélido"] = {
424022,
},
["Punho de Lumesporos Simbióticos"] = {
424024,
429135,
},
["Semente do Sonho Atemporal"] = {
424029,
},
["Cordão de Iguarias"] = {
424051,
},
["Mortalha da Coruja do Sono"] = {
424056,
},
["Cris Ígneo de Fystia"] = {
424073,
},
["Saltos de Jato de Mimiron"] = {
424082,
},
["Fusão de Jato de Salto"] = {
424084,
},
["Indumentária: Fardos Temporais"] = {
424097,
},
["Raiz de Fogo"] = {
424105,
},
["Lança da Natureza"] = {
424213,
},
["Aplicar Suco de Fruta"] = {
424219,
},
["Definir Mapa da Pedra-chave: Trono das Marés"] = {
424249,
},
["Casaco Quentinho de Henri"] = {
424297,
},
["Urdidura do Destino"] = {
443568,
1240695,
},
["Ordem Desvinculada"] = {
424385,
},
["Garra de Clamaspinho"] = {
424406,
425177,
},
["Sabre-do-sonho do Crepúsculo Sombrio"] = {
424474,
},
["Sabre-do-sonho da Noite Invernal"] = {
424476,
},
["Sabre-do-sonho do Sol Noturno"] = {
424479,
},
["Sabre-do-sonho do Florescer Matinal"] = {
424482,
},
["Anu'relos, Guia das Chamas"] = {
424484,
},
["Paladin Retribution 10.2 Class Set 2pc"] = {
424513,
},
["Fera Lunar Cruel"] = {
424534,
424535,
},
["Draco do Gladiador Dracônico"] = {
424539,
},
["Traje Formal do Capitão Celeste"] = {
424542,
},
["Traje de Baile do Capitão Celeste"] = {
424544,
},
["Paladin Retribution 10.2 Class Set 4pc"] = {
424572,
},
["Bakar Espinhento de Pelo Marrom"] = {
424601,
},
["Taivan"] = {
424607,
},
["[PH] White-Furred Bakar"] = {
424608,
},
["[PH] Yellow-Furred Spiky Bakar"] = {
424610,
},
["[PH] YellowBlack-Furred Bakar"] = {
424611,
},
["Prisão das Amarras Aprisionantes"] = {
424845,
},
["Devorador de Sonhos"] = {
424846,
},
["Folha-de-sonho Restaurada"] = {
425023,
},
["Pena de Fada de Q'onzu"] = {
425126,
},
["Devolver Elemento Resolvido"] = {
425135,
},
["Estabilidade Desperta"] = {
425248,
},
["Contrato: Guardiões do Sonho"] = {
425263,
425305,
425306,
425308,
},
["Fascinadraco Florescente"] = {
425338,
},
["Bombomba!"] = {
425347,
},
["Controle Remoto do B.I.D.U."] = {
425399,
428367,
430206,
430227,
},
["Dracoleante do Gladiador Verdejante"] = {
425416,
},
["Sargento Quacz"] = {
425454,
},
["Semente em Rápido Crescimento"] = {
425503,
},
["Presença Protetora"] = {
425579,
},
["Insígnia dos Guardiões do Sonho"] = {
425586,
425587,
425588,
425590,
429240,
},
["[DNT] First Clue Found"] = {
425635,
},
["[DNT] Second Clue Found"] = {
425636,
},
["[DNT] Third Clue Found"] = {
425637,
},
["Lançar Bombombas!"] = {
425641,
},
["Berço da Natureza"] = {
425693,
},
["Garrafa de Luz"] = {
425813,
},
["Essência Incandescente"] = {
425838,
426327,
},
["[DND] Summon Magical Monument"] = {
425839,
},
["Sopro do Sonho"] = {
425847,
},
["Runa Vantus: Amirdrassil, a Esperança Onírica"] = {
425914,
425915,
425916,
425954,
},
["Dracoleante Sinuoso: Queixo Peludo"] = {
425958,
},
["Draco Asa Etérea da Gruta: Mandíbula Espinhenta"] = {
425959,
},
["Draco Asa Etérea da Gruta: Tentáculos no Queixo"] = {
425961,
},
["Galhardete da Lenda Verdejante"] = {
425994,
},
["Potencialização da Efemeridade Ecoada"] = {
425996,
},
["Devaneio"] = {
426037,
},
["Azulu"] = {
426060,
},
["Marca da Coruja do Sono Dormente"] = {
426075,
},
["[DNT] Ping Ducks"] = {
426120,
436279,
},
["Definir Mapa da Pedra-chave: Despertar do Infinito: Ruína de Galakrond"] = {
426122,
},
["Definir Mapa da Pedra-chave: Despertar do Infinito: Ascensão de Murozond"] = {
426123,
},
["Escaravelho do Sonho"] = {
426137,
},
["Casconeiro"] = {
426148,
},
["Hera"] = {
426156,
},
["Memori"] = {
426168,
},
["Criar Cordão de Penas de Coruja do Sono"] = {
426169,
},
["Criar Marca da Coruja do Sono Dormente"] = {
426172,
},
["Pestana"] = {
426187,
},
["Chameguim"] = {
426193,
},
["Chi-Ji, a Garça Vermelha"] = {
437072,
437108,
},
["Ilusões de Grandeza de Abrasante"] = {
426288,
},
["Kal'andu"] = {
426319,
},
["Elmo do Sonho Florescente"] = {
426332,
426386,
},
["Marca de Jubumbra"] = {
426335,
},
["Pontisco"] = {
426343,
},
["Marca do Sabre-do-sonho Olho-afiado"] = {
426354,
},
["Cisquim"] = {
426355,
},
["Cochilete"] = {
426357,
},
["Tocha da Caverna de Ático"] = {
443037,
},
["Meias Festivas"] = {
426377,
},
["Marca do Sabre-do-sonho Sempre-verde"] = {
426426,
},
["Vínculo Verdejante"] = {
426434,
426552,
},
["Marca do Somnigarra Zibelino"] = {
426439,
},
["[DNT] Conversation Trigger"] = {
426440,
428754,
428755,
428756,
1227057,
},
["Marca da Matriarca Somnigarra"] = {
426455,
},
["Marca do Somnigarra Vicejante"] = {
426457,
},
["Escama do Peixe-de-bigode Prismático"] = {
426459,
},
["Marca do Fuscocerdo Verdejante"] = {
426460,
},
["Amostra de Pelo de Fuscocerdo Polenfuso"] = {
426462,
},
["Marca do Noitarra Argiloso"] = {
426465,
},
["Marca do Noitarra Nevado"] = {
426473,
},
["Marca do Cervonírico Luxuriante"] = {
426475,
},
["Marca do Cervonírico Áureo"] = {
426476,
427956,
},
["Marca do Cervonírico Fumegante"] = {
426477,
},
["Pena da Coruja do Sono Fulgurante"] = {
426478,
},
["Marca do Runurso Hibernante"] = {
426483,
},
["Garra Abençoada pela Lua"] = {
426485,
},
["Fuças"] = {
426539,
},
["Elmer"] = {
426540,
},
["Abeto"] = {
426544,
},
["Junípero"] = {
426545,
},
["Hologema Reserva"] = {
426620,
},
["[DNT] Flower Kill Credit"] = {
426646,
},
["Poste de Coruja"] = {
426679,
},
["Emblema do Guardião do Sonho"] = {
426729,
427475,
428818,
428836,
428839,
428890,
428980,
},
["Câmera Emprestada"] = {
426767,
},
["Ídolo de Serpente Enroscada"] = {
426827,
},
["Algibeira Rebrilhante de Brasões Oníricos do Draco"] = {
426882,
},
["Carteira Cintilante de Brasões Oníricos da Serpe"] = {
426937,
},
["Buquê Verde de Brasões Oníricos do Aspecto"] = {
426939,
},
["Somnigarra da Maré Viva"] = {
426955,
},
["Algibeira de Brasões Oníricos do Draco"] = {
426966,
},
["Somnigarra Ocre"] = {
427041,
},
["Somnigarra Fofaneve"] = {
427043,
},
["Totem do Vento de Ruska"] = {
427046,
},
["Ankh da Reencarnação"] = {
427064,
443858,
},
["Abraço de Fyr'alath"] = {
427075,
},
["Ronc"] = {
427104,
},
["Ata-sonhos, Tear do Grande Ciclo"] = {
427110,
},
["Teia de Sonhos"] = {
427113,
},
["Xena, o Peixe-de-bigode Fantástico"] = {
427125,
},
["Indumentária: Vestuário Exterior Elegante do Dragão Verde"] = {
427129,
},
["Essência de Peixe-lua"] = {
427130,
},
["Essência de Peixe-sol"] = {
427134,
},
["Canalizar Luz"] = {
1252131,
},
["Pedra do Alquimista Algari"] = {
427185,
432421,
},
["Delíria"] = {
427222,
},
["Garrant"] = {
427224,
},
["Cervostar"] = {
427226,
},
["Totem da Terra de Ruska"] = {
427228,
},
["Rasga-sonhos Cruel"] = {
427265,
},
["Gargantilha Ouroboreal"] = {
427267,
},
["Cama de Folhas Improvisada"] = {
427288,
},
["Mitzy"] = {
427289,
},
["Indumentária: Ornamentos do Zelote Escarlate"] = {
427383,
},
["Bolsa de Brasões Oníricos do Dragonetinho Nascente"] = {
427431,
},
["Unguento Refrescante Adaptativo"] = {
427434,
},
["Pelo-rútilo Carmesim"] = {
427435,
},
["Carteira de Brasões Oníricos da Serpe"] = {
427476,
},
["Acepipe"] = {
428639,
428654,
428657,
},
["Mamito"] = {
427546,
},
["Imaginasa"] = {
427549,
},
["Totem do Fogo de Ruska"] = {
427611,
428525,
},
["Alara'shinu"] = {
427676,
},
["Wrathionzinho"] = {
427682,
},
["Salatranse"] = {
427724,
},
["Lembrança Roubada"] = {
427731,
},
["Arraia de Mana Furacórdio"] = {
427777,
},
["Olhos Só para Você"] = {
427779,
},
["Evoca um Modulador de Simulação de Encontro"] = {
427782,
},
["Combinar as Ampolas"] = {
427813,
},
["Luar Coalescido"] = {
427844,
},
["Elmo Roubado"] = {
427849,
},
["Criadores de Traquinagem de Lunamora"] = {
427939,
},
["Patuá de Kevo ya Siti"] = {
427968,
},
["Sinalizador Sentinela"] = {
427993,
},
["Escaravelho de Cobre Adornado"] = {
428005,
},
["Incógnitro, o Ciclovil Indecifrável"] = {
428013,
},
["Fio de Poder"] = {
428022,
443201,
443211,
443221,
452596,
452604,
452612,
452620,
},
["Marca do Somnigarra Boreal"] = {
428045,
},
["Marca do Somnigarra Auroral"] = {
428050,
},
["Escaravelho Régio Dourado"] = {
428060,
},
["Escaravelho de Safira Adornado"] = {
428062,
},
["Escaravelho de Jade Adornado"] = {
428065,
},
["Motobrasa Forjada em Ódio"] = {
428067,
},
["Mortecicleta do Fogo do Caos"] = {
428068,
},
["Indumentária: Fardo da Justiça Implacável"] = {
428081,
},
["Indumentária: Kit do Rastreador Errante"] = {
428119,
},
["[DNT] Bomb Credit"] = {
428127,
},
["Tempestade Omni"] = {
428181,
},
["Indumentária: Armadura de Placa do Quebra-draco"] = {
428218,
},
["Indumentária: Armadura de Placa do Guardescama"] = {
428222,
},
["Indumentária: Armadura de Malha do Quebra-draco"] = {
428234,
},
["Indumentária: Armadura de Malha do Guardescama"] = {
428236,
},
["Indumentária: Armadura de Couro do Quebra-draco"] = {
428240,
},
["Indumentária: Armadura de Couro do Guardescama"] = {
428246,
},
["Indumentária: Armadura de Tecido do Quebra-draco"] = {
428247,
},
["Indumentária: Armadura de Tecido do Guardescama"] = {
428248,
},
["[DNT] Big Relax Kill Credit"] = {
428251,
},
["Arsenal: Martelo Cravado do Quebra-draco"] = {
428262,
},
["Arsenal: Clavada do Quebra-draco"] = {
428260,
},
["Arsenal: Faca do Quebra-draco"] = {
428264,
},
["Arsenal: Glaive de Guerra do Quebra-draco"] = {
428265,
},
["Arsenal: Machado do Quebra-draco"] = {
428270,
},
["Arsenal: Escudo do Quebra-draco"] = {
428272,
},
["Arsenal: Arma de Haste do Quebra-draco"] = {
428274,
},
["Arsenal: Montante do Quebra-draco"] = {
428275,
},
["Arsenal: Báculo do Quebra-draco"] = {
428277,
},
["Arsenal: Mão secundária do Quebra-draco"] = {
428286,
},
["Arsenal: Varinha do Quebra-draco"] = {
428287,
},
["Arsenal: Pistola do Quebra-draco"] = {
428289,
},
["Arsenal: Pistola do Guardescama"] = {
428301,
},
["Arsenal: Varinha do Guardescama"] = {
428302,
},
["Arsenal: Mão Secundária do Guardescama"] = {
428305,
},
["Arsenal: Báculo do Guardescama"] = {
428306,
},
["Arsenal: Montante do Guardescama"] = {
428308,
},
["Arsenal: Arma de Haste do Guardescama"] = {
428311,
},
["Arsenal: Escudo do Guardescama"] = {
428313,
},
["Arsenal: Machado do Guardescama"] = {
428315,
},
["Arsenal: Glaive de Guerra do Guardescama"] = {
428318,
},
["Arsenal: Adaga do Guardescama"] = {
428319,
},
["Arsenal: Maça do Guardescama"] = {
428321,
},
["Arsenal: Clava do Guardescama"] = {
428322,
},
["Arsenal: Espada Curta do Guardescama"] = {
428323,
},
["Vela Roubada"] = {
428379,
453791,
},
["Bandagem do Trilha-tempo"] = {
428448,
},
["Arsenal: Martelos da Tempestade do Cavalgaventos"] = {
428460,
},
["Rosa do Romance"] = {
428495,
},
["Pena da Lua Vermelha de Fumaça"] = {
428622,
},
["Revelação de Agouros"] = {
428667,
},
["Arsenal: Lâminas do Templo Sussurrante"] = {
428681,
},
["Jogar Fruta-do-sono"] = {
428702,
},
["Indumentária: Herança dos Draeneis"] = {
428734,
},
["Cinzal do Companheirismo"] = {
428736,
},
["Contas de Oração Divinas"] = {
428768,
},
["Couraça do Escaravelho"] = {
428788,
},
["Giganterizador"] = {
428791,
},
["Pingente do Tempo"] = {
428803,
},
["Rosa da Amizade"] = {
428817,
},
["Rosa da Pureza"] = {
428826,
},
["Rosa da Alegria"] = {
428827,
},
["Aterramento"] = {
428854,
443957,
},
["Rosa da Independência"] = {
428830,
},
["Rosa dos Sonhos Realizados"] = {
428831,
},
["Rosa da Tragédia"] = {
428832,
},
["Desenredamento"] = {
428913,
428974,
428977,
428979,
},
["Decifrante"] = {
429005,
429027,
430348,
430506,
437075,
},
["Brilhantismo"] = {
429007,
444109,
},
["Runa de Grilhão de Sombra"] = {
429136,
},
["Velino Sapiente Concentrado"] = {
429137,
},
["Glifo do Camaleão Lunar"] = {
429149,
},
["Camaleão Lunar"] = {
429141,
},
["[DNT] Normal Loot"] = {
429702,
},
["Florescer do Andassol"] = {
429214,
436465,
},
["Esporos Céleres"] = {
429225,
},
["Escudo do Mestre-faz-tudo"] = {
429230,
436466,
},
["Sangue Coagulado de Genessauro"] = {
429244,
},
["Radiestesia de Aquos"] = {
429257,
},
["Defesa de Xeri'tac"] = {
429267,
},
["Lâmina do Arcanista"] = {
429270,
436459,
},
["Proteção Antiga"] = {
429271,
},
["Estandarte Onírico dos Aspectos"] = {
429364,
},
["Fogo da Vitória"] = {
429410,
436467,
},
["Tile"] = {
429423,
},
["Indumentária: Herança dos Lançanegra"] = {
429468,
},
["Gancho de Abóbora"] = {
429561,
},
["Sapatos Saqueados"] = {
429656,
},
["Criar Centelha do Despertar"] = {
429921,
},
["Amuleto Adornado do Combatente Dracônico"] = {
430055,
},
["Sinete Adornado do Combatente Dracônico"] = {
430056,
},
["Máscara Resiliente do Combatente Dracônico"] = {
430057,
},
["Peito d'Armas Resiliente do Combatente Dracônico"] = {
430058,
},
["Calçotes Resilientes do Combatente Dracônico"] = {
430059,
},
["Ombreiras Resilientes do Combatente Dracônico"] = {
430060,
},
["Luvas Resilientes do Combatente Dracônico"] = {
430061,
},
["Botas Resilientes do Combatente Dracônico"] = {
430062,
},
["Munhecas Resilientes do Combatente Dracônico"] = {
430063,
},
["Cinto Resiliente do Combatente Dracônico"] = {
430064,
},
["Capucho Adamantino do Combatente Dracônico"] = {
430065,
},
["Malha de Anéis Adamantina do Combatente Dracônico"] = {
430066,
},
["Perneiras Adamantinas do Combatente Dracônico"] = {
430067,
},
["Palas Adamantinas do Combatente Dracônico"] = {
430068,
},
["Manoplas Adamantinas do Combatente Dracônico"] = {
430069,
},
["Botinas Adamantinas do Combatente Dracônico"] = {
430070,
},
["Manilhas Adamantinas do Combatente Dracônico"] = {
430071,
},
["Cinturão Adamantino do Combatente Dracônico"] = {
430072,
},
["Manto de Selvatrama do Combatente Dracônico"] = {
430073,
},
["Túnica de Selvatrama do Combatente Dracônico"] = {
430074,
},
["Botinas de Selvatrama do Combatente Dracônico"] = {
430075,
},
["Luvas de Selvatrama do Combatente Dracônico"] = {
430076,
},
["Capuz de Selvatrama do Combatente Dracônico"] = {
430077,
},
["Perneiras de Selvatrama do Combatente Dracônico"] = {
430078,
},
["Ombreiras de Selvatrama do Combatente Dracônico"] = {
430079,
},
["Faixa de Selvatrama do Combatente Dracônico"] = {
430080,
},
["Embraces de Selvatrama do Combatente Dracônico"] = {
430081,
},
["Guarda-braços de Dracônio do Combatente Dracônico"] = {
430082,
},
["Peitoral de Dracônio do Combatente Dracônico"] = {
430083,
},
["Manoplas de Dracônio do Combatente Dracônico"] = {
430084,
},
["Grevas de Dracônio do Combatente Dracônico"] = {
430085,
},
["Elmo de Dracônio do Combatente Dracônico"] = {
430086,
},
["Brafoneiras de Dracônio do Combatente Dracônico"] = {
430087,
},
["Escarpes de Dracônio do Combatente Dracônico"] = {
430088,
},
["Cinta de Dracônio do Combatente Dracônico"] = {
430089,
},
["Medalhão do Combatente Dracônico"] = {
430090,
},
["Insígnia de Diligência do Combatente Dracônico"] = {
430091,
},
["Emblema do Combatente Dracônico"] = {
430092,
},
["Óculos de Tecido do Combatente Dracônico"] = {
430093,
},
["Óculos de Couro do Combatente Dracônico"] = {
430094,
},
["Óculos de Malha do Combatente Dracônico"] = {
430095,
},
["Óculos de Placa do Combatente Dracônico"] = {
430096,
},
["Ramo de Cascasseca"] = {
430142,
},
["Criar Sedimento Elemental"] = {
430164,
},
["Kit Saqueado"] = {
430190,
},
["Predadora Guilneana"] = {
430225,
},
["Lembranças de Guilnéas"] = {
430265,
},
["Escolha de Imersão"] = {
430308,
},
["Instruções de Reparo"] = {
430351,
},
["Barco do Amor Requintado"] = {
430488,
},
["Galhardete da Lenda Dracônica"] = {
430508,
},
["Mostrar a Luz"] = {
430551,
},
["Poção de Cura Algari"] = {
431416,
},
["Poção de Mana Algari"] = {
431418,
},
["Alegria do Explorador de Cavernas"] = {
431419,
},
["Soro da Alma Adormecida"] = {
431422,
},
["Grogue das Revelações Chocantes"] = {
431432,
},
["Ampola Grotesca"] = {
460074,
},
["Poção da Concentração Inabalável"] = {
431914,
},
["Poção da Linha de Frente"] = {
431925,
},
["Poção Temperada"] = {
431932,
},
["Poção do Guepardo Renascido"] = {
431941,
},
["Frasco da Agressão Temperada"] = {
431971,
},
["Frasco da Rapidez Temperada"] = {
431972,
},
["Frasco da Versatilidade Temperada"] = {
431973,
},
["Frasco da Maestria Temperada"] = {
431974,
},
["Frasco do Caos Alquímico"] = {
432021,
},
["Frasco Cruel dos Espíritos Clássicos"] = {
430607,
432403,
},
["Frasco Cruel da Honra"] = {
430608,
432430,
},
["Frasco Cruel da Bola de Demolição"] = {
430611,
432452,
},
["Frasco das Graças Salvadoras"] = {
432473,
},
["Tubo de Engenhosidade Concentrada"] = {
432306,
},
["Tubo de Visão Verdadeira"] = {
432265,
},
["Tubo de Ambidestria Elevada"] = {
432304,
},
["Tubo das Estações Fartas"] = {
432286,
},
["Trompa do Chamado Abissal"] = {
430760,
},
["Tirolongo de Aubril"] = {
460610,
},
["Engenhoca de Exgi"] = {
430801,
},
["Evocar Mesa de Jogo"] = {
430884,
},
["Jogar Pupila de Vidro"] = {
430921,
},
["Plantio"] = {
430927,
},
["Create Item and Kill Credit [DNT]"] = {
431009,
},
["Limpador de Teto"] = {
431013,
},
["Jogar Card Livre"] = {
431019,
},
["Lançar Estouro Reluzente Rosa"] = {
431058,
},
["[DNT] Starter Pirate Gear - Health Poition"] = {
431140,
},
["[DNT] Kill Credit - Orders"] = {
431153,
},
["Caçador, Precisão, Conjunto de Classe, 10.2, 2 pç"] = {
431168,
},
["Caçador, Precisão, Conjunto de Classe, 10.2, 4 pç"] = {
431172,
},
["Comenda Dracônica"] = {
431284,
},
["Indumentária: Paramentos Sombrios do Senhor do Medo"] = {
431325,
},
["Indumentária: Paramentos Venenosos do Senhor do Medo"] = {
431326,
},
["Indumentária: Traje da Bruxa do Amor"] = {
431329,
},
["Indumentária: Traje da Bruxa do Firmamento"] = {
431330,
},
["Indumentária: Traje da Bruxa do Crepúsculo"] = {
431331,
},
["Raposa Amiga"] = {
431357,
},
["Raposa Celeste Planadora"] = {
431359,
},
["Predador do Céu Crepuscular"] = {
431360,
},
["Cuidado Onde Pisa"] = {
431424,
},
["Coleira de Lince"] = {
431465,
},
["Esfera de Mana"] = {
431501,
432730,
432737,
432744,
},
["Jarra Saqueada"] = {
431553,
},
["Possibilidades Infinitas"] = {
431709,
},
["Explosivos Roubados"] = {
437759,
},
["Manto de Potencial Infinito"] = {
431760,
},
["Carteira de Brasões Despertos da Serpe"] = {
431789,
},
["Aplicação de Bálsamo"] = {
1226636,
},
["Cesta Tediosa de Brasões Despertos do Aspecto"] = {
431857,
},
["Algibeira Agitada de Brasões Despertos do Draco"] = {
431859,
},
["Carteira Animada de Brasões Despertos da Serpe"] = {
431867,
},
["[DNT] Item Purchase Check"] = {
431869,
},
["[DNT] Starter Pirate Gear - Consumable"] = {
431882,
},
["Barril Rolante"] = {
431883,
},
["Guarda-sol de Seda Delicado"] = {
431949,
},
["Rosa dos Ventos"] = {
431992,
},
["Guarda-sol de Jade Delicado"] = {
431994,
},
["Guarda-sol Carmesim Delicado"] = {
431998,
},
["Guarda-sol de Ébano Delicado"] = {
432001,
},
["Arsenal: Lâminas Caelonato de Quel'Serrar"] = {
432347,
},
["Pular para a Última Etapa do Cenário"] = {
432350,
},
["Terror Incendiário"] = {
432438,
433360,
},
["Tapete Voador Nobre"] = {
432455,
},
["Combinando Metades da Chave"] = {
432471,
},
["Sarge"] = {
432486,
},
["Machado Calcinante"] = {
432490,
432752,
432754,
432756,
},
["Disfarce de Pato"] = {
432494,
436280,
},
["Frasco Cruel da Fúria Manifesta"] = {
432497,
},
["Estrepes Explosivos"] = {
432541,
432759,
432762,
432764,
},
["Sumir nas Sombras"] = {
432547,
432765,
432766,
432767,
},
["Pavão do Firmamento Majestoso"] = {
432558,
},
["Pavão do Raio Solar"] = {
432562,
},
["Pavão do Crepúsculo Estrelado"] = {
432564,
},
["Forma Feérica"] = {
432594,
432768,
432769,
432770,
},
["Passochifre Escamargila"] = {
432610,
},
["Nascente Congelada"] = {
432775,
},
["Nelle"] = {
432844,
},
["Preparar Caldeirão de Frascos Algari"] = {
432877,
432878,
432879,
},
["Besourinha"] = {
432888,
},
["Grimório do Observador Ancestral"] = {
432954,
},
["Algo Errado"] = {
433648,
},
["Grimório do Tirano Torpe"] = {
433076,
},
["Grimório do Tirano da Fúria Sanguinária"] = {
433077,
},
["Grimório do Tirano da Crueza Vil"] = {
433081,
},
["Grimório do Tirano Andarilho do Éter"] = {
433083,
},
["Patinho Adorável"] = {
433085,
},
["Besouriz"] = {
433098,
},
["Caiu na Rede, é Peixe"] = {
433650,
},
["Minério Saqueado"] = {
433179,
},
["Card de Hearthstone: Cruzada Escarlate"] = {
433197,
},
["Card de Hearthstone: Palavra Sombria: Ruína"] = {
433202,
},
["Tartaruga de Batalha Azul Selvagem"] = {
433281,
},
["Preparar Caldeirão de Poções Algari"] = {
433292,
433293,
433294,
},
["Card de Hearthstone: Yeti Ventogelante"] = {
433298,
},
["Card de Hearthstone: Gato de Rua"] = {
433299,
},
["Card de Hearthstone: Mantenedora do Bosque"] = {
433300,
},
["Card de Hearthstone: Abominação"] = {
433302,
},
["Card de Hearthstone: Golem Arcano"] = {
433303,
},
["Card de Hearthstone: Anciente da Tradição"] = {
433304,
},
["Card de Hearthstone: Hogger"] = {
433305,
},
["Card de Hearthstone: Barão Geddon"] = {
433306,
},
["Card de Hearthstone: Bênção dos Reis"] = {
433307,
},
["Card de Hearthstone: Mísseis Arcanos"] = {
433309,
},
["Card de Hearthstone: Explosão Arcana"] = {
433310,
},
["Card de Hearthstone: Tiro Arcano"] = {
433311,
},
["Card de Hearthstone: Ignimpacto"] = {
433312,
},
["Card de Hearthstone: Nevasca"] = {
433313,
},
["Pedra de Regresso Card: Retidão"] = {
433314,
},
["Card de Hearthstone: Preparação"] = {
433315,
},
["Card de Hearthstone: Demossauro Carregado"] = {
433316,
},
["Card de Hearthstone: Dance, Inseto"] = {
433317,
},
["Indumentária: Coleção de Cor de Lavanda do Folião da Primavera"] = {
433352,
},
["Grimório do Observador Maldito"] = {
433451,
},
["Grimório do Observador Zeloso"] = {
433452,
},
["Grimório do Observador Empanturrado de Mana"] = {
433456,
},
["Grimório do Observador Atroz"] = {
433467,
},
["Grimório do Observador Pestilento"] = {
433468,
},
["Grimório do Observador Sussurrante"] = {
433469,
},
["Decor Item Test"] = {
433476,
},
["Tocha Saqueada"] = {
433500,
436338,
440810,
},
["Grimório do Clarão Sombrio Zorothiano"] = {
433532,
},
["Grimório do Clarão Sombrio Eredathiano"] = {
433533,
},
["Grimório do Clarão Sombrio Abissal"] = {
433534,
},
["Grimório do Clarão Sombrio Molda-Fendas"] = {
433535,
},
["Card de Hearthstone: Caerne Casco Sangrento"] = {
433543,
},
["Cristalização"] = {
453250,
},
["Borrifado!"] = {
433651,
},
["Fio de Acerto Crítico"] = {
433609,
443197,
443207,
443216,
452599,
452607,
452615,
463469,
},
["Fio de Aceleração"] = {
433610,
443195,
443205,
443214,
452593,
452601,
452609,
452617,
},
["Fio de Sorver"] = {
433611,
443194,
443204,
443213,
452594,
452602,
452610,
452618,
},
["Fio de Maestria"] = {
433612,
443193,
443202,
443212,
452595,
452603,
452611,
452619,
},
["Fio de Velocidade"] = {
433613,
443200,
443210,
443220,
452623,
452624,
452625,
452626,
},
["Fio de Vigor"] = {
433614,
443199,
443209,
443218,
452597,
452605,
452613,
452621,
},
["Fio de Versatilidade"] = {
433615,
443198,
443208,
443217,
452598,
452606,
452614,
452622,
},
["Indumentária: Traje de Cor de Lavanda do Folião da Primavera"] = {
433644,
},
["Tesouro Saqueado"] = {
433659,
436108,
436238,
436250,
},
["Totem da Água de Ruska"] = {
433676,
},
["Lançador de Gravidade Gnômico"] = {
433793,
},
["Algibeira de Brasões Despertos do Draco"] = {
433790,
},
["Raísso"] = {
433791,
},
["Bolsa de Brasões Despertos do Dragonetinho"] = {
433800,
},
["Hap'he"] = {
433802,
},
["TEMP [DNT]"] = {
1217174,
},
["Indumentária: Kit da General Patrulheira Sombria"] = {
433822,
},
["[DNT] Get Thread"] = {
433916,
},
["Cálice do Dragão Pequetito"] = {
433944,
},
["Aplicar Cataplasma"] = {
433951,
434045,
},
["Chapéu de Explorador Pequetito"] = {
433972,
},
["Aquecedor de Ouvido Pequetito"] = {
433975,
},
["Card de Hearthstone: Mão da Proteção"] = {
434088,
},
["Tempo Engarrafado"] = {
434134,
},
["Lanches de Papagaio"] = {
434146,
},
["Ordens de Serviço"] = {
434156,
},
["Bala de Draconídeo Antiga"] = {
434173,
},
["Boneco de Neve Estranho"] = {
434228,
},
["Armadurado Infinito"] = {
434462,
},
["Somnigarra Cruel"] = {
434470,
434477,
},
["Âmbar Sólido"] = {
434536,
},
["Armadilhas de Aço"] = {
434598,
434679,
434681,
434684,
},
["Bomba Incendiária Antifúngica"] = {
434736,
},
["TBD Earthen DPS Trinket effect"] = {
434764,
},
["Pulito"] = {
434792,
},
["Bomba Estelar"] = {
434880,
435030,
435032,
435034,
},
["Item de Teste A"] = {
434886,
434891,
},
["Item de Teste B"] = {
434887,
434893,
},
["Chapéu Dedetizador"] = {
434916,
},
["[DNT] Hold"] = {
474099,
},
["Ampola de Óleo Essencial"] = {
435035,
435055,
},
["Discus Dourado"] = {
435044,
},
["Queima-bruma Mogu"] = {
435082,
},
["Surfista Celeste"] = {
435084,
},
["Corcel da Ventania Arrojado"] = {
435103,
},
["Corcel da Ventania Silvestre"] = {
435107,
},
["Corcel da Ventania Chuvassol"] = {
435108,
},
["Surfa-ventos Emplumado"] = {
435109,
},
["Quílen Guardião"] = {
435115,
},
["Quílen Marmóreo"] = {
435118,
},
["Garça Áurea de Montaria"] = {
435123,
},
["Garça Luxuosa de Montaria"] = {
435124,
},
["Garça Tropical de Montaria"] = {
435125,
},
["Garça Prateada de Montaria"] = {
435126,
},
["Garça Rosa de Montaria"] = {
435127,
},
["Garça Clara de Montaria"] = {
435128,
},
["Bode de Montaria Nevado"] = {
435131,
},
["Bode de Montaria Capuzinho Vermelho"] = {
435133,
},
["Gritacéu Sangrento"] = {
435145,
},
["Pterrorasa Noturno"] = {
435146,
},
["Pterrordax Jade"] = {
435147,
},
["Jaganata de Cobalto"] = {
435149,
},
["Jaganata de Ferrovil"] = {
435150,
},
["Tigre de Montaria Shado-pan Roxo"] = {
435153,
},
["Mushan Andarrio"] = {
435160,
},
["Fera Mushan Alvapele"] = {
435161,
},
["Luz Cristalizada"] = {
435228,
},
["Blasfemita Perceptiva"] = {
435230,
},
["Lançar Freyabrisa"] = {
435273,
435773,
},
["Flecha da Geada"] = {
435276,
435288,
435290,
435295,
},
["Indumentária: Fardo da Justiça Implacável Rebrilhante"] = {
435299,
},
["Indumentária: Fardo da Justiça Implacável do Brilho Lunar"] = {
435300,
},
["Blasfemita Culminante"] = {
435318,
},
["Blasfemita Esquiva"] = {
435319,
},
["Pedra-sangrenta Perpétua"] = {
435320,
},
["Pedra-sangrenta Cognitiva"] = {
435321,
},
["Pedra-sangrenta Determinada"] = {
435322,
},
["Areia de Caverna Peneirada"] = {
435329,
},
["Cristal de Energia Agourento"] = {
435330,
},
["Lentes Focalizadoras Elementais"] = {
435331,
461177,
},
["Pedra Nula Prismática"] = {
435332,
435992,
},
["Luz Estelar Capturada"] = {
435333,
460521,
},
["Engaste do Joalheiro Magnífico"] = {
435334,
438737,
},
["Plantar Semente de Khaz Algar"] = {
435343,
},
["Lupas Extravagantes"] = {
435372,
},
["Cristal do Encantador"] = {
435374,
},
["Inspetor de Fonte do Forjador"] = {
435376,
},
["Supralupas do Romancista"] = {
435378,
},
["Vínculo da Vinculação"] = {
435382,
},
["Medalhão de Pedra Preciosa Fraturada"] = {
435383,
},
["Sinete do Competidor Algari"] = {
435386,
},
["Amuleto do Competidor Algari"] = {
435387,
},
["Pedra Memorial"] = {
435389,
435792,
},
["Íris do Embelezamento"] = {
435391,
435608,
},
["Blasfêmia Cúbica"] = {
435392,
},
["Armadilha Abissal"] = {
435475,
440771,
},
["Flauta de Camaradinha Fúngico"] = {
435479,
},
["Tecelão de Corrente Sedosa"] = {
435482,
},
["Soro do Prazer Irrestrito"] = {
438592,
},
["Concocção: Beijo da Morte"] = {
435493,
},
["Faca Ritualística de Vínculo Sombrio"] = {
435502,
},
["Ensemble: 5.0 - CLOTH_DUNGEONCLOTH_C_06 - Original"] = {
435574,
},
["Ensemble: 5.0 - CLOTH_DUNGEONCLOTH_C_06 - Purple"] = {
435575,
},
["Ensemble: 5.0 - CLOTH_DUNGEONCLOTH_C_06 - Red"] = {
435576,
},
["Ensemble: 5.0 - CLOTH_PANDA_B_01 - Blue"] = {
435577,
},
["Ensemble: 5.0 - CLOTH_PANDA_B_01 - Green"] = {
435578,
},
["Ensemble: 5.0 - CLOTH_PANDA_B_01 - Red"] = {
435580,
},
["Ensemble: 5.0 - CLOTH_PANDA_B_02 - Blue"] = {
435581,
},
["Ensemble: 5.0 - CLOTH_PANDA_B_02 - Original"] = {
435582,
},
["Ensemble: 5.0 - CLOTH_PANDA_B_02 - White"] = {
435587,
},
["Ensemble: 5.0 - CLOTH_RAIDMAGE_L_01 - Green"] = {
435589,
},
["Ensemble: 5.0 - CLOTH_RAIDMAGE_L_01 - Purple"] = {
435590,
},
["Ensemble: 5.0 - CLOTH_RAIDMAGE_L_01 - Red"] = {
435591,
},
["Ensemble: 5.0 - CLOTH_RAIDMAGE_M_01 - Blue"] = {
435592,
},
["Ensemble: 5.0 - CLOTH_RAIDMAGE_M_01 - Green"] = {
435593,
},
["Ensemble: 5.0 - CLOTH_RAIDMAGE_M_01 - Red"] = {
435594,
},
["Ensemble: 5.0 - CLOTH_RAIDMAGE_N_01 - Blue"] = {
435595,
},
["Ensemble: 5.0 - CLOTH_RAIDMAGE_N_01 - Original"] = {
435596,
},
["Ensemble: 5.0 - CLOTH_RAIDMAGE_N_01 - Purple"] = {
435597,
},
["Ensemble: 5.0 - CLOTH_RAIDPRIEST_L_01 - Green"] = {
435598,
},
["Ensemble: 5.0 - CLOTH_RAIDPRIEST_L_01 - Red"] = {
435599,
},
["Ensemble: 5.0 - CLOTH_RAIDPRIEST_L_01 - Tan"] = {
435600,
},
["Ensemble: 5.0 - CLOTH_RAIDPRIEST_M_01 - Blue"] = {
435601,
},
["Ensemble: 5.0 - CLOTH_RAIDPRIEST_M_01 - Dark"] = {
435602,
},
["Ensemble: 5.0 - CLOTH_RAIDPRIEST_M_01 - Original"] = {
435603,
},
["Ensemble: 5.0 - CLOTH_RAIDPRIEST_N_01 - Discipline"] = {
435604,
},
["Ensemble: 5.0 - CLOTH_RAIDPRIEST_N_01 - Shadow"] = {
435605,
},
["Ensemble: 5.0 - CLOTH_RAIDPRIEST_N_01 - Holy"] = {
435606,
},
["Ensemble: 5.0 - CLOTH_RAIDWARLOCK_L_01 - Green"] = {
435612,
},
["Ensemble: 5.0 - CLOTH_RAIDWARLOCK_L_01 - Purple"] = {
435613,
},
["Ensemble: 5.0 - CLOTH_RAIDWARLOCK_L_01 - Red"] = {
435614,
},
["Ensemble: 5.0 - CLOTH_RAIDWARLOCK_M_01 - Brown"] = {
435616,
},
["Ensemble: 5.0 - CLOTH_RAIDWARLOCK_M_01 - Purple"] = {
435617,
},
["Ensemble: 5.0 - CLOTH_RAIDWARLOCK_M_01 - Grey"] = {
435618,
},
["Ensemble: 5.0 - CLOTH_RAIDWARLOCK_N_01 - Gold"] = {
435619,
},
["Ensemble: 5.0 - CLOTH_RAIDWARLOCK_N_01 - Red"] = {
435621,
},
["Ensemble: 5.0 - CLOTH_RAIDWARLOCK_N_01 - Blue"] = {
435623,
},
["Ensemble: 5.0 - CLOTH_REPUTATION_C_01 - Black"] = {
435624,
},
["Ensemble: 5.0 - CLOTH_REPUTATION_C_01 - Blue"] = {
435625,
},
["Ensemble: 5.0 - CLOTH_REPUTATION_C_01 - Yellow"] = {
435626,
},
["Ensemble: 5.0 - CLOTH_SHADOWPAN_A_01 - Dark"] = {
435627,
},
["Ensemble: 5.0 - CLOTH_SHADOWPAN_A_01 - Original"] = {
435628,
},
["Ensemble: 5.0 - LEATHER_DUNGEONLEATHER_C_06 - Black"] = {
435629,
},
["Ensemble: 5.0 - LEATHER_DUNGEONLEATHER_C_06 - Original"] = {
435630,
},
["Ensemble: 5.0 - LEATHER_DUNGEONLEATHER_C_06 - Red"] = {
435631,
},
["Ensemble: 5.0 - LEATHER_DUNGEONLEATHER_C_06 - Yellow"] = {
435632,
},
["Ensemble: 5.0 - LEATHER_PANDA_B_01 - Dark"] = {
435634,
},
["Ensemble: 5.0 - LEATHER_PANDA_B_01 - Light"] = {
435635,
},
["Ensemble: 5.0 - LEATHER_PANDA_B_01 - Original"] = {
435636,
},
["Ensemble: 5.0 - LEATHER_PANDA_B_01 - Red"] = {
435637,
},
["Ensemble: 5.0 - LEATHER_PANDA_B_02 - Black"] = {
435641,
},
["Ensemble: 5.0 - LEATHER_PANDA_B_02 - Brown"] = {
435642,
},
["Ensemble: 5.0 - LEATHER_PANDA_B_02 - Crimson"] = {
435643,
},
["Ensemble: 5.0 - LEATHER_PANDA_B_02 - Indigo"] = {
435644,
},
["Ensemble: 5.0 - LEATHER_PANPROG_B_01 - Blue (No Head / Shoulder)"] = {
435645,
},
["Ensemble: 5.0 - LEATHER_PANPROG_B_01 - Red (No Head / Shoulder)"] = {
435646,
},
["Ensemble: 5.0 - LEATHER_PANPROG_B_01 - White (No Head / Shoulder)"] = {
435647,
},
["Ensemble: 5.0 - LEATHER_REPUTATION_C_01 - Blue"] = {
435648,
},
["Ensemble: 5.0 - LEATHER_REPUTATION_C_01 - Brown"] = {
435650,
},
["Ensemble: 5.0 - LEATHER_REPUTATION_C_01 - Red"] = {
435652,
},
["Ensemble: 5.0 - LEATHER_RAIDDRUID_L_01 - Aqua"] = {
435653,
},
["Ensemble: 5.0 - LEATHER_RAIDDRUID_L_01 - Yellow"] = {
435654,
},
["Ensemble: 5.0 - LEATHER_RAIDDRUID_L_01 - Red"] = {
435656,
},
["Ensemble: 5.0 - LEATHER_RAIDDRUID_M_01 - Green"] = {
435658,
},
["Ensemble: 5.0 - LEATHER_RAIDDRUID_M_01 - Red"] = {
435659,
},
["Ensemble: 5.0 - LEATHER_RAIDDRUID_M_01 - Blue"] = {
435660,
},
["Ensemble: 5.0 - LEATHER_RAIDDRUID_N_01 - Dark"] = {
435662,
},
["Ensemble: 5.0 - LEATHER_RAIDDRUID_N_01 - Original"] = {
435663,
},
["Ensemble: 5.0 - LEATHER_RAIDDRUID_N_01 - Light"] = {
435664,
},
["Ensemble: 5.0 - LEATHER_RAIDMONK_L_01 - White"] = {
435665,
},
["Ensemble: 5.0 - LEATHER_RAIDMONK_L_01 - Brown"] = {
435666,
},
["Ensemble: 5.0 - LEATHER_RAIDMONK_L_01 - Black"] = {
435667,
},
["Ensemble: 5.0 - LEATHER_RAIDMONK_M_01 - Yellow"] = {
435668,
},
["Ensemble: 5.0 - LEATHER_RAIDMONK_M_01 - Black"] = {
435669,
},
["Ensemble: 5.0 - LEATHER_RAIDMONK_M_01 - Red"] = {
435670,
},
["Ensemble: 5.0 - LEATHER_RAIDMONK_N_01 - Blue"] = {
435671,
},
["Ensemble: 5.0 - LEATHER_RAIDMONK_N_01 - Original"] = {
435672,
},
["Ensemble: 5.0 - LEATHER_RAIDMONK_N_01 - Red"] = {
435673,
},
["Ensemble: 5.0 - LEATHER_RAIDROGUE_L_01 - Blue"] = {
435674,
},
["Ensemble: 5.0 - LEATHER_RAIDROGUE_L_01 - Black"] = {
435675,
},
["Ensemble: 5.0 - LEATHER_RAIDROGUE_L_01 - White"] = {
435676,
},
["Ensemble: 5.0 - LEATHER_RAIDROGUE_M_01 - Original"] = {
435677,
},
["Ensemble: 5.0 - LEATHER_RAIDROGUE_M_01 - Shadow"] = {
435678,
},
["Ensemble: 5.0 - LEATHER_RAIDROGUE_M_01 - White"] = {
435679,
},
["Ensemble: 5.0 - LEATHER_RAIDROGUE_N_01 - Green"] = {
435680,
},
["Ensemble: 5.0 - LEATHER_RAIDROGUE_N_01 - Blue"] = {
435681,
},
["Ensemble: 5.0 - LEATHER_RAIDROGUE_N_01 - Red"] = {
435682,
},
["Ensemble: 5.0 - MAIL_DUNGEONMAIL_C_06 - Black"] = {
435683,
},
["Ensemble: 5.0 - MAIL_DUNGEONMAIL_C_06 - Gold"] = {
435684,
},
["Ensemble: 5.0 - MAIL_DUNGEONMAIL_C_06 - Jade"] = {
435685,
},
["Ensemble: 5.0 - MAIL_KORKRONSHAMAN_D_01 - Cool"] = {
435686,
},
["Ensemble: 5.0 - MAIL_KORKRONSHAMAN_D_01 - Warm"] = {
435687,
},
["Ensemble: 5.0 - MAIL_KORKRONSHAMAN_D_01 - Yellow"] = {
435688,
},
["Ensemble: 5.0 - MAIL_PANDA_B_01 - Black"] = {
435689,
},
["Ensemble: 5.0 - MAIL_PANDA_B_01 - Gold"] = {
435690,
},
["Ensemble: 5.0 - MAIL_PANDA_B_01 - Green"] = {
435691,
},
["Ensemble: 5.0 - MAIL_PANDA_B_01 - White"] = {
435692,
},
["Ensemble: 5.0 - MAIL_PANDA_B_02 - Blue"] = {
435693,
},
["Ensemble: 5.0 - MAIL_PANDA_B_02 - Purple"] = {
435694,
},
["Ensemble: 5.0 - MAIL_PANDA_B_02 - Red"] = {
435695,
},
["Ensemble: 5.0 - MAIL_PANPROG_B_01 - Green (No Head / Shoulder)"] = {
435696,
},
["Ensemble: 5.0 - MAIL_PANPROG_B_01 - Red (No Head / Shoulder)"] = {
435697,
},
["Ensemble: 5.0 - MAIL_PANPROG_B_01 - Yellow (No Head / Shoulder)"] = {
435698,
},
["Ensemble: 5.0 - MAIL_REPUTATION_C_01 - Blue"] = {
435699,
},
["Ensemble: 5.0 - MAIL_REPUTATION_C_01 - Brown"] = {
435700,
},
["Ensemble: 5.0 - MAIL_REPUTATION_C_01 - Red"] = {
435701,
},
["Ensemble: 5.0 - MAIL_REPUTATION_C_01 - Yellow"] = {
435702,
},
["Ensemble: 5.0 - MAIL_RAIDHUNTER_L_01 - Original"] = {
435703,
},
["Ensemble: 5.0 - MAIL_RAIDHUNTER_L_01 - Black"] = {
435704,
},
["Ensemble: 5.0 - MAIL_RAIDHUNTER_L_01 - Red"] = {
435705,
},
["Ensemble: 5.0 - MAIL_RAIDHUNTER_M_01 - Red"] = {
435706,
},
["Ensemble: 5.0 - MAIL_RAIDHUNTER_M_01 - Green"] = {
435707,
},
["Ensemble: 5.0 - MAIL_RAIDHUNTER_M_01 - Blue"] = {
435708,
},
["Ensemble: 5.0 - MAIL_RAIDHUNTER_N_01 - Grey"] = {
435709,
},
["Ensemble: 5.0 - MAIL_RAIDHUNTER_N_01 - Black"] = {
435710,
},
["Ensemble: 5.0 - MAIL_RAIDHUNTER_N_01 - Red"] = {
435711,
},
["Ensemble: 5.0 - MAIL_RAIDSHAMAN_L_01 - Green"] = {
435712,
},
["Ensemble: 5.0 - MAIL_RAIDSHAMAN_L_01 - Black"] = {
435713,
},
["Ensemble: 5.0 - MAIL_RAIDSHAMAN_L_01 - Red"] = {
435714,
},
["Ensemble: 5.0 - MAIL_RAIDSHAMAN_M_01 - Red"] = {
435715,
},
["Ensemble: 5.0 - MAIL_RAIDSHAMAN_M_01 - Black"] = {
435717,
},
["Ensemble: 5.0 - MAIL_RAIDSHAMAN_M_01 - Bronze"] = {
435719,
},
["Ensemble: 5.0 - MAIL_RAIDSHAMAN_N_01 - Green"] = {
435720,
},
["Ensemble: 5.0 - MAIL_RAIDSHAMAN_N_01 - Blue"] = {
435721,
},
["Ensemble: 5.0 - MAIL_RAIDSHAMAN_N_01 - Orange"] = {
435722,
},
["Ensemble: 5.0 - PLATE_DUNGEONPLATE_C_07 - Dark"] = {
435723,
},
["Ensemble: 5.0 - PLATE_DUNGEONPLATE_C_07 - Light"] = {
435724,
},
["Ensemble: 5.0 - PLATE_DUNGEONPLATE_C_07 - Original"] = {
435725,
},
["Ensemble: 5.0 - PLATE_PANDA_B_01 - Blue"] = {
435726,
},
["Ensemble: 5.0 - PLATE_PANDA_B_01 - Gold"] = {
435727,
},
["Ensemble: 5.0 - PLATE_PANDA_B_01 - Silver"] = {
435728,
},
["Ensemble: 5.0 - PLATE_PANDA_B_02 - Green"] = {
435730,
},
["Ensemble: 5.0 - PLATE_PANDA_B_02 - Purple"] = {
435732,
},
["Ensemble: 5.0 - PLATE_PANDA_B_02 - Red"] = {
435734,
},
["Ensemble: 5.0 - PLATE_PANDA_B_02 - Yellow"] = {
435735,
},
["Ensemble: 5.0 - PLATE_REPUTATION_C_01 - Black"] = {
435736,
},
["Ensemble: 5.0 - PLATE_REPUTATION_C_01 - Blue"] = {
435739,
},
["Ensemble: 5.0 - PLATE_REPUTATION_C_01 - Green"] = {
435740,
},
["Ensemble: 5.0 - PLATE_REPUTATION_C_01 - Red"] = {
435741,
},
["Ensemble: 5.0 - ROBE_PANDA_A_02 - Brown"] = {
435743,
},
["Ensemble: 5.0 - ROBE_PANDA_A_02 - Green"] = {
435744,
},
["Ensemble: 5.0 - ROBE_PANDA_A_02 - Red"] = {
435745,
},
["Ensemble: 5.0 - ROBE_PANDA_A_02 - Yellow"] = {
435746,
},
["Ensemble: 5.0 - ROBE_PANPROG_B_01 - Blue"] = {
435747,
},
["Ensemble: 5.0 - ROBE_PANPROG_B_01 - Green"] = {
435748,
},
["Ensemble: 5.0 - ROBE_PANPROG_B_01 - White"] = {
435749,
},
["Ensemble: 5.0 - PLATE_RAIDDEATHKNIGHT_L_01 - Blue"] = {
435750,
},
["Ensemble: 5.0 - PLATE_RAIDDEATHKNIGHT_L_01 - Original"] = {
435751,
},
["Ensemble: 5.0 - PLATE_RAIDDEATHKNIGHT_L_01 - Red"] = {
435752,
},
["Ensemble: 5.0 - PLATE_RAIDDEATHKNIGHT_M_01 - Green"] = {
435753,
},
["Ensemble: 5.0 - PLATE_RAIDDEATHKNIGHT_M_01 - Red"] = {
435754,
},
["Ensemble: 5.0 - PLATE_RAIDDEATHKNIGHT_M_01 - Blue"] = {
435755,
},
["Ensemble: 5.0 - PLATE_RAIDDEATHKNIGHT_N_01 - Green"] = {
435756,
},
["Ensemble: 5.0 - PLATE_RAIDDEATHKNIGHT_N_01 - Blue"] = {
435759,
},
["Ensemble: 5.0 - PLATE_RAIDDEATHKNIGHT_N_01 - Red"] = {
435760,
},
["Ensemble: 5.0 - PLATE_RAIDPALADIN_L_01 - Red"] = {
435766,
},
["Ensemble: 5.0 - PLATE_RAIDPALADIN_L_01 - Black"] = {
435767,
},
["Ensemble: 5.0 - PLATE_RAIDPALADIN_L_01 - White"] = {
435768,
},
["Ensemble: 5.0 - PLATE_RAIDPALADIN_M_01 - White"] = {
435769,
},
["Ensemble: 5.0 - PLATE_RAIDPALADIN_M_01 - Gold"] = {
435770,
},
["Ensemble: 5.0 - PLATE_RAIDPALADIN_M_01 - Silver"] = {
435771,
},
["Ensemble: 5.0 - PLATE_RAIDPALADIN_N_01 - Blue"] = {
435772,
},
["Ensemble: 5.0 - PLATE_RAIDPALADIN_N_01 - Original"] = {
435774,
},
["Ensemble: 5.0 - PLATE_RAIDPALADIN_N_01 - Dark"] = {
435775,
},
["Ensemble: 5.0 - PLATE_RAIDWARRIOR_L_01 - Gold"] = {
435776,
},
["Ensemble: 5.0 - PLATE_RAIDWARRIOR_L_01 - Black"] = {
435777,
},
["Ensemble: 5.0 - PLATE_RAIDWARRIOR_L_01 - Red"] = {
435778,
},
["Ensemble: 5.0 - PLATE_RAIDWARRIOR_L_01 - Silver"] = {
435779,
},
["Ensemble: 5.0 - PLATE_RAIDWARRIOR_M_01 - Gold"] = {
435780,
},
["Ensemble: 5.0 - PLATE_RAIDWARRIOR_M_01 - Silver"] = {
435781,
},
["Ensemble: 5.0 - PLATE_RAIDWARRIOR_M_01 - Dark"] = {
435782,
},
["Ensemble: 5.0 - PLATE_RAIDWARRIOR_N_01 - Purple"] = {
435783,
},
["Ensemble: 5.0 - PLATE_RAIDWARRIOR_N_01 - Red"] = {
435784,
},
["Ensemble: 5.0 - PLATE_RAIDWARRIOR_N_01 - Brown"] = {
435785,
},
["Vela com Aroma de Café"] = {
435882,
},
["[DNT] Purchase Buckle"] = {
436007,
},
["Correntes do Caçador"] = {
436031,
436211,
436229,
436240,
},
["Vincular Vínculo da Vinculação"] = {
436085,
},
["Dádiva da Vinculação"] = {
436132,
},
["Picareta Quebra-solo"] = {
436133,
},
["Ampola de Feromônio Agressivo"] = {
436176,
},
["Pancavala Tóxica"] = {
436254,
436308,
436310,
436312,
},
["Combinar Gemas"] = {
436535,
436544,
436546,
436547,
436548,
436549,
436550,
436551,
436552,
436553,
436554,
436555,
436556,
436557,
436558,
436559,
436560,
436561,
445307,
445308,
445309,
445310,
445313,
445315,
},
["Memória da Vingança"] = {
436583,
436585,
},
["Foguetes de Cola Goblínicos"] = {
436603,
},
["A Emboscada"] = {
436626,
},
["Item de Teste C"] = {
436651,
},
["Isca de Aranita"] = {
436717,
},
["Pedras Preciosas Fraturadas"] = {
436869,
},
["Play Convo [DNT]"] = {
468254,
},
["Tempestade de Vida"] = {
437014,
437016,
},
["[DNT] Portal to the Windward Isle"] = {
437035,
},
["Garoupa Sombracega"] = {
437097,
},
["Canhoneio do Barrileiro"] = {
437110,
},
["Louro Rogério"] = {
437162,
},
["Golpe das Galinhas"] = {
437263,
},
["Baú Alterado"] = {
437334,
},
["Metamorfosear Elementos"] = {
437495,
438489,
},
["Glamurok"] = {
437601,
},
["Sinal de Fumaça de Pouso Santo"] = {
437628,
},
["Disfarçador de Pato"] = {
437726,
},
["Baú de Batalha"] = {
437770,
},
["Desbloquear Disfarce de Pato Preto"] = {
437903,
},
["Desbloquear Disfarce de Pato Marrom"] = {
437910,
},
["Desbloquear Disfarce de Adem"] = {
437911,
},
["Desbloquear Disfarce de Pato Rosa"] = {
437967,
},
["Desbloquear Disfarce de Pato Branco"] = {
437970,
},
["Desbloquear Disfarce de Pato Amarelo"] = {
437974,
},
["Um Pequeno Tricorne Emplumado"] = {
438055,
},
["Granada de Odor"] = {
438274,
},
["Cerveja de Vida"] = {
438407,
},
["Placa de Aviso Capenga"] = {
438546,
},
["Guante do Trilha-tempo"] = {
438570,
},
["Hologema Draenoriana"] = {
438606,
},
["Corveta à Prova de Tempestade"] = {
438619,
},
["Indumentária: Armadura Rota do Gladiador"] = {
438746,
},
["Indumentária: Armadura Surrada do Gladiador"] = {
438747,
},
["Trompa da Declaração"] = {
438753,
},
["Espetadinha"] = {
438775,
},
["[DNT] Push Socket Gem Tutorial"] = {
438882,
},
["[DNT] Socket Gem Tutorial Credit"] = {
438884,
},
["Perneiras de Tecido do Competidor Algari"] = {
438889,
},
["Ombreiras de Tecido do Competidor Algari"] = {
438890,
},
["Botinas de Tecido do Competidor Algari"] = {
438891,
},
["Embraces de Tecido do Competidor Algari"] = {
438892,
},
["Capuz de Tecido do Competidor Algari"] = {
438893,
},
["Luvas de Tecido do Competidor Algari"] = {
438894,
},
["Túnica de Tecido do Competidor Algari"] = {
438895,
},
["Faixa de Tecido do Competidor Algari"] = {
438896,
},
["Manto de Tecido do Competidor Algari"] = {
438897,
},
["Botas de Couro do Competidor Algari"] = {
438898,
},
["Peito d'Armas de Couro do Competidor Algari"] = {
438899,
},
["Máscara de Couro do Competidor Algari"] = {
438900,
},
["Ombreiras de Couro do Competidor Algari"] = {
438901,
},
["Cinto de Couro do Competidor Algari"] = {
438902,
},
["Calçotes de Couro do Competidor Algari"] = {
438903,
},
["Luvas de Couro do Competidor Algari"] = {
438904,
},
["Munhecas de Couro do Competidor Algari"] = {
438905,
},
["Botinas Encadeadas do Competidor Algari"] = {
438906,
},
["Malha de Anéis do Competidor Algari"] = {
438907,
},
["Capucho Encadeado do Competidor Algari"] = {
438908,
},
["Palas Encadeadas do Competidor Algari"] = {
438909,
},
["Cinturão Encadeado do Competidor Algari"] = {
438910,
},
["Perneiras Encadeadas do Competidor Algari"] = {
438911,
},
["Manoplas Encadeadas do Competidor Algari"] = {
438912,
},
["Manilhas Encadeadas do Competidor Algari"] = {
438913,
},
["Peitoral de Placa do Competidor Algari"] = {
438914,
},
["Escarpes de Placa do Competidor Algari"] = {
438915,
},
["Manoplas de Placa do Competidor Algari"] = {
438916,
},
["Elmo de Placa do Competidor Algari"] = {
438917,
},
["Grevas de Placa do Competidor Algari"] = {
438918,
},
["Brafoneiras de Placa do Competidor Algari"] = {
438919,
},
["Cinta de Placa do Competidor Algari"] = {
438920,
},
["Guarda-braços de Placa do Competidor Algari"] = {
438921,
},
["Óculos de Tecido do Competidor Algari"] = {
438922,
},
["Óculos de Couro do Competidor Algari"] = {
438923,
},
["Óculos de Malha do Competidor Algari"] = {
438924,
},
["Óculos de Placa do Competidor Algari"] = {
438925,
},
["Braçadeiras de Tecido do Competidor Algari"] = {
438926,
},
["Braçadeiras de Couro do Competidor Algari"] = {
438927,
},
["Braçadeiras de Malha do Competidor Algari"] = {
438928,
},
["Braçadeiras de Placa do Competidor Algari"] = {
438929,
},
["[DNT] Push Scrapping Tutorial"] = {
438978,
},
["Kill Credit: Improved Poultice Acquired [DNT]"] = {
439011,
},
["Asa Pétrea do Despertar"] = {
439058,
},
["Asa Rubi do Despertar"] = {
439060,
},
["Reunir as Forças"] = {
439137,
},
["Silvestrito Viajante"] = {
439138,
},
["Ampulheta Fugidia"] = {
439228,
},
["Pedra Brônzea Vivificada"] = {
439229,
},
["Cronógrafo Desacelerando"] = {
439230,
},
["Hiperesfera Efêmera"] = {
439231,
},
["Fio do Tempo Sincrônico"] = {
439232,
},
["Coragem Inabalável"] = {
439413,
},
["Resíduo Devorador"] = {
450905,
},
["Resíduo Voraz"] = {
450903,
},
["Resíduo Faminto"] = {
450904,
},
["Lançador de Sinalizador Sentinela"] = {
439572,
},
["Indumentária: Trapos do Bucaneiro Destemido"] = {
439634,
},
["Vela de Sangue Negro"] = {
439819,
},
["Abobrinha Saqueada A"] = {
439833,
441446,
},
["Abobrinha Saqueada B"] = {
439839,
},
["Abobrinha Saqueada C"] = {
439844,
},
["Bota Velha Saqueada"] = {
439855,
},
["Evocar Cavuqueiro de Duas Cabeças"] = {
439898,
},
["Evocar Braça"] = {
439994,
},
["Engenho Fantástico"] = {
440003,
},
["Escova de Cabelo Empoeirada"] = {
440009,
},
["Algibeira Grande de Brasões Oníricos do Draco"] = {
440088,
},
["Bolsa Grande de Brasões Despertos do Dragonetinho"] = {
440103,
},
["Uma Bota Velha"] = {
440230,
},
["Carrinho de Mão"] = {
440244,
},
["Vassoura"] = {
440245,
},
["Pergaminho Perene do Intelecto"] = {
440354,
},
["Pergaminho Perene da Fortitude"] = {
440355,
},
["Pergaminho Perene das Selvas"] = {
440361,
},
["Pergaminho Perene do Brado de Batalha"] = {
440364,
},
["Comedor de Almas de Zovaal"] = {
440444,
},
["Escama do Despertar"] = {
440537,
440572,
},
["Concluir Missão de Rastreamento"] = {
440654,
},
["Combinar Pedra Nula"] = {
440698,
},
["Bandagens Coletadas"] = {
440729,
},
["Fio de Experiência"] = {
440831,
443196,
443206,
443215,
452592,
452600,
452608,
452616,
},
["Bondade de Chi-Ji"] = {
440839,
},
["Pergaminho Perene do Caos"] = {
440851,
},
["Pergaminho Perene do Poder Místico"] = {
440852,
},
["Prece do Desespero Expurgado"] = {
440853,
},
["Prece da Dúvida Expurgada"] = {
440854,
},
["Prece do Medo Expurgado"] = {
440855,
},
["Ponha-me na Água"] = {
440905,
},
["Indumentária: Placa do Vingador Sagrado"] = {
440944,
},
["Indumentária: Sedas da Seita Abissal"] = {
440946,
},
["Indumentária: Uniforme de Ônix Ígneo"] = {
440947,
},
["Indumentária: Vestimenta de Renascimento de Ela'lothen"] = {
440948,
},
["Indumentária: Chamas do Blasfemo Aldrachi"] = {
440949,
},
["Indumentária: Socapa do Vigia Shado-Pan"] = {
440950,
},
["Indumentária: Joias do Chamado da Tentação"] = {
440952,
},
["Indumentária: Troféus do Campeão Fanático"] = {
440953,
},
["Indumentária: Exoesqueleto Forjado em Almas Enteiado"] = {
440954,
},
["Indumentária: Paramentos do Magíster Sin'dorei"] = {
440955,
},
["Indumentária: Escamas do Acumulador de Ouro"] = {
440956,
},
["Indumentária: Camuflagem do Caçador Berramedo"] = {
440957,
},
["Indumentária: Iminência do Discípulo de Krag'wa"] = {
440958,
},
["Arsenal: Armamentos do Vingador Sagrado"] = {
440959,
},
["Arsenal: Segredos da Seita Abissal"] = {
440961,
},
["Arsenal: Lâminas de Ônix Ígneo"] = {
440962,
},
["Arsenal: Bênçãos de Renascimento"] = {
440963,
},
["Arsenal: Glaives do Blasfemo Aldrachi"] = {
440964,
},
["Arsenal: Arsenal do Vigia Shado-Pan"] = {
440965,
},
["Arsenal: Instrumentos do Chamado da Tentação"] = {
440966,
},
["Arsenal: Agressão do Campeão Fanático"] = {
440967,
},
["Arsenal: Armamento Forjado em Almas Enteiado"] = {
440968,
},
["Arsenal: Encantamento do Magíster Sin'dorei"] = {
440969,
},
["Arsenal: Tesouro do Acumulador de Ouro"] = {
440970,
},
["Arsenal: Preferência do Caçador Berramedo"] = {
440971,
},
["Arsenal: Ferramentas do Discípulo de Krag'wa"] = {
440973,
},
["Vela Derretida"] = {
445484,
456363,
},
["Ataque: Flecha da Geada"] = {
440983,
},
["Feromônios Nerubianos"] = {
441023,
},
["Garrafa Saqueada"] = {
441031,
},
["Tambores Perenes"] = {
441076,
},
["Ampola do Trilha-tempo"] = {
441079,
},
["Grogue de Poder do Trilha-tempo"] = {
441108,
},
["Grogue de Vida do Trilha-tempo"] = {
441109,
},
["Gostosura de Draco"] = {
441117,
1225965,
},
["Abelhas?"] = {
441148,
},
["Vale de Nostwin"] = {
441154,
1225967,
},
["Pergaminho de Evocação"] = {
441169,
},
["Frenesi da Retidão"] = {
441198,
441199,
},
["Mártir Sagrado"] = {
441209,
441210,
},
["Kit de Reparos"] = {
441251,
},
["Gravar Picareta"] = {
441296,
},
["Grifo Dourado Lembrado"] = {
441324,
},
["Mantícora Lembrada"] = {
441325,
},
["Ovo Delicioso"] = {
441330,
},
["Propaganda da Ordem da Noite"] = {
441366,
},
["Modo Aracnofobia"] = {
441437,
},
["Mexilhão Gostoso"] = {
441443,
},
["Saco de Temperos"] = {
441444,
},
["Empunhadura Abençoada para Arma"] = {
443743,
},
["Elo de Armadura Estrebuchante"] = {
443902,
},
["Puxão da Teia"] = {
450901,
},
["Controlador de Remy"] = {
441563,
},
["Pata Molhada Lembrado"] = {
441643,
},
["Granada de Feromônios"] = {
441663,
},
["Armadilha de Rã das Águas Paradas"] = {
441756,
},
["Pterrordax Âmbar"] = {
441794,
},
["Cadeira de Praia Colorida"] = {
441839,
},
["Moldando"] = {
444278,
},
["Olho do Despertar"] = {
441871,
},
["Pote de Bichos-centelha"] = {
442106,
},
["Ataque: Rompe-terra"] = {
441970,
},
["Ataque: Redemoinho Ígneo"] = {
441971,
},
["Ataque: Escudo Sagrado"] = {
441972,
},
["Ataque: Esfera de Mana"] = {
441973,
},
["Ataque: Machado Calcinante"] = {
441974,
},
["Ataque: Ventos Cortantes"] = {
441975,
},
["Ataque: Bomba Estelar"] = {
441976,
},
["Ataque: Pancavala Tóxica"] = {
441978,
},
["Utilitário: Estrepes Explosivos"] = {
441979,
},
["Utilitário: Sumir nas Sombras"] = {
441980,
},
["Utilitário: Forma Feérica"] = {
441982,
},
["Utilitário: Correntes do Caçador"] = {
441983,
},
["Utilitário: Salto Estremecedor"] = {
441984,
},
["Utilitário: Rechace"] = {
441985,
},
["Utilitário: Monte de Neve"] = {
441986,
},
["Utilitário: Armadilhas de Aço"] = {
441995,
},
["Utilitário: Tempestade de Vento Localizada"] = {
441996,
},
["Item: Tempo Engarrafado"] = {
442057,
},
["Item: Barril Rolante"] = {
442070,
},
["Item: Golpe das Galinhas"] = {
442071,
},
["Item: Lançador de Gravidade Gnômico"] = {
442072,
},
["Item: Foguetes de Cola Goblínicos"] = {
442073,
},
["Item: Canhoneio do Barrileiro"] = {
442074,
},
["Item: Mecanotoca"] = {
442075,
},
["Item: Lanches de Papagaio"] = {
442076,
},
["Item: Baú Alterado"] = {
442080,
},
["Item: Bomba de Fumaça"] = {
442081,
},
["Item: Corveta à Prova de Tempestade"] = {
442082,
},
["Item: Boneco de Neve Estranho"] = {
442083,
},
["Item: A Emboscada"] = {
442085,
},
["Estilhaço Saqueado"] = {
442093,
},
["Estilhaço Chamejante"] = {
442136,
},
["Extração Elemental"] = {
442171,
},
["Seringa do Conspurcador"] = {
442205,
},
["Teia Reativa"] = {
442208,
},
["Estandarte Dracônico dos Aspectos"] = {
442240,
},
["Constructo Lembrado"] = {
442327,
},
["Criação Lembrada"] = {
442337,
},
["Mecatraje da Abóboda de Pedra"] = {
442358,
},
["Baluarte de Raios"] = {
442371,
442404,
442407,
442411,
},
["Tomo do Despertar Dracônico"] = {
442401,
},
["Utilitário: Baluarte de Raios"] = {
442413,
},
["Pavio do Fogo Indômito"] = {
442429,
},
["Arconte da Tempestade"] = {
442445,
442816,
442819,
442840,
442862,
},
["Caixa de Chutáveis"] = {
442444,
},
["Arrombando"] = {
442490,
},
["Isca de Peixe Arco-íris Especular"] = {
451523,
},
["Isca de Robalo Fluvial Calmo"] = {
451525,
},
["Isca de Lúcio Dornês"] = {
451526,
},
["Isca de Peixe-martelo de Arathor"] = {
451527,
},
["Isca de Papa-tu Estrondoso"] = {
451528,
},
["Isca Olfativa de Fera"] = {
442807,
},
["Isca de Fera Suprema"] = {
460482,
},
["Espírito de Fogo Vingativo"] = {
442701,
},
["Indumentária: Conhecimento do Educador Cardeal"] = {
442753,
},
["Indumentária: Conhecimento do Educador Lilás"] = {
442754,
},
["Indumentária: Conhecimento do Educador Folhoso"] = {
442755,
},
["Indumentária: Conhecimento do Educador Cobalto"] = {
442756,
},
["Indumentária: Conhecimento do Educador Trevoso"] = {
442757,
},
["Indumentária: Traje Cotidiano Areia"] = {
442758,
},
["Indumentária: Traje Cotidiano Castanho"] = {
442759,
},
["Indumentária: Traje Cotidiano Terroso"] = {
442760,
},
["Indumentária: Traje Cotidiano Tijolo"] = {
442761,
},
["Indumentária: Traje Cotidiano Cáqui"] = {
442762,
},
["Indumentária: Elegância do Cliente Rubro"] = {
442763,
},
["Indumentária: Elegância do Cliente Régio"] = {
442764,
},
["Indumentária: Elegância do Cliente Verdejante"] = {
442765,
},
["Indumentária: Elegância do Cliente Celeste"] = {
442766,
},
["Indumentária: Elegância do Cliente Cortesão"] = {
442767,
},
["Indumentária: Berloques do Mascate Versátil"] = {
442768,
},
["Indumentária: Berloques do Mascate Arcano"] = {
442769,
},
["Indumentária: Berloques do Mascate Curioso"] = {
442770,
},
["Indumentária: Berloques do Mascate Peculiar"] = {
442771,
},
["Indumentária: Berloques do Mascate Oculto"] = {
442772,
},
["Indumentária: Uniforme do Labutador Cáqui"] = {
442773,
},
["Indumentária: Uniforme do Labutador Ocre"] = {
442774,
},
["Indumentária: Uniforme do Labutador Grená"] = {
442775,
},
["Indumentária: Uniforme do Labutador Bege"] = {
442776,
},
["Indumentária: Uniforme do Labutador Azul-marinho"] = {
442777,
},
["Indumentária: Talento do Artífice Formado"] = {
442778,
},
["Indumentária: Talento do Artífice Tecido"] = {
442779,
},
["Indumentária: Talento do Artífice Fundido"] = {
442780,
},
["Indumentária: Talento do Artífice Manchado"] = {
442781,
},
["Indumentária: Talento de Artífice Fuliginoso"] = {
442782,
},
["Indumentária: Orientação do Cartógrafo Açafrão"] = {
442783,
},
["Indumentária: Orientação do Cartógrafo Oceânico"] = {
442784,
},
["Indumentária: Orientação do Cartógrafo Carmesim"] = {
442785,
},
["Indumentária: Orientação do Cartógrafo Abismal"] = {
442786,
},
["Indumentária: Orientação do Cartógrafo Musguento"] = {
442787,
},
["Emblema Terrano Estimado"] = {
442792,
},
["Ataque: Arconte da Tempestade"] = {
442809,
},
["Plantar Semente de Khaz Algar Cristalina"] = {
442854,
},
["Plantar Semente de Khaz Algar Irradiada"] = {
442888,
},
["Plantar Semente de Khaz Algar Esporoinfusa"] = {
442889,
},
["Definir Mapa da Pedra-chave: Priorado da Chama Sagrada"] = {
442933,
},
["Definir Mapa da Pedra-chave: O Viveiro"] = {
442934,
},
["Definir Mapa da Pedra-chave: Abóboda de Pedra"] = {
442935,
},
["Definir Mapa da Pedra-chave: Cidade das Tramas"] = {
442936,
},
["Definir Mapa da Pedra-chave: Ara-Kara, a Cidade dos Ecos"] = {
442938,
},
["Definir Mapa da Pedra-chave: Fenda Chamanegra"] = {
442939,
},
["Definir Mapa da Pedra-chave: Alvorada"] = {
442940,
},
["Definir Mapa da Pedra-chave: Hidromelaria Cinzagris"] = {
442941,
},
["Tocha de Patrulha"] = {
442962,
},
["Húmus Mágico"] = {
443019,
1223396,
},
["Húmus Imbuído"] = {
443023,
1223395,
},
["Húmus Potencializado"] = {
443024,
1223394,
},
["[DNT] Set Thread Count to Expected"] = {
443104,
},
["Glutonaria Abissal"] = {
443124,
},
["Mandato da Rainha Louca"] = {
443128,
},
["Desbloquear Ajudante Pútrido"] = {
443153,
},
["Desbloquear Yeti Global"] = {
443161,
},
["Desbloquear Bonequinho de Neve"] = {
443164,
},
["Desbloquear Greench Bebê"] = {
443165,
},
["Unguento Gelatinoso"] = {
443241,
},
["Elixir Turbulento"] = {
443242,
},
["Filtro Malodoroso"] = {
443243,
},
["Pluma de Corventa Carregada"] = {
460469,
},
["Signo de Concordância Algari"] = {
443378,
},
["Núcleo Skardyn Entrópico"] = {
443380,
},
["Caneco de Cinzagris"] = {
446648,
},
["Agulha Tecida pelo Destino"] = {
443384,
},
["Zumbizão de Mel Voraz"] = {
448904,
},
["Lócus de Poder"] = {
443417,
443426,
},
["Fermentalizador Sinergético"] = {
443393,
},
["Estilhaço de Skarmorak"] = {
443407,
443409,
},
["Lança-engrenangue"] = {
443411,
},
["Sinfonia de Canta-sucata"] = {
443414,
},
["Acreção do Grão-mensageiro"] = {
443415,
462035,
},
["Prece da Ira Expurgada"] = {
443455,
},
["Prece do Orgulho Expurgado"] = {
443456,
},
["Prece do Ódio Expurgado"] = {
443457,
},
["Prece da Violência Expurgada"] = {
443483,
},
["Definir Mapa da Pedra-chave: Grim Batol"] = {
443501,
},
["Fluxoflama 7000"] = {
443513,
},
["Apito do Condutor de Vela"] = {
443525,
},
["Cera Brasikon Entalhada"] = {
443527,
},
["Buril do Rei da Vela"] = {
443529,
462044,
},
["Resquício da Escuridão"] = {
443530,
},
["Luz Encorajadora"] = {
443531,
},
["Devoção do Tomo da Luz"] = {
443533,
443535,
},
["Lascaluz Estilhaçante"] = {
443536,
},
["Pedra-pacto do Caos"] = {
443537,
},
["Cristal Potencializador of Anub'ikkaj"] = {
443538,
},
["Dobre de Mereldar"] = {
450561,
450641,
},
["Bolsa de Ninhada Ara-Kara"] = {
443541,
},
["Módulo de Agressão Refrator"] = {
443544,
},
["Glândula de Enxame Incessante"] = {
443545,
},
["Oração Opressora"] = {
443552,
},
["Instrumentos Presas Gêmeas"] = {
443556,
450044,
},
["Coáglama Viscoso"] = {
443557,
},
["Membrana Coagulada"] = {
443558,
},
["Concoctório Cirral"] = {
443559,
},
["Lanterna Pétrea"] = {
443570,
453265,
},
["Destino Urdido"] = {
1244029,
},
["Mensageira Encantadora"] = {
443660,
},
["Vela Sagrada"] = {
443688,
},
["Vitória Tóxica"] = {
443689,
},
["Rastreador de Fera do Nevoeiro"] = {
443721,
},
["Brasa Unificante"] = {
443735,
},
["Centelha de Beledar"] = {
443736,
},
["Chama Ritual"] = {
443737,
},
["Surto Adrenal"] = {
443762,
},
["Teceventos"] = {
443770,
443787,
},
["Nutrição de Freya"] = {
443814,
},
["Munhecas de Pena de Corvo"] = {
443949,
},
["Grifas de Golpeforte Turbulento"] = {
443950,
},
["Fivela da Abelha Atarefada"] = {
443958,
},
["Voadores com Cerdas Reforçadas"] = {
443960,
},
["Brigada Sagrada"] = {
450964,
},
["[DNT] Deviate Fish Buff Randomizer"] = {
444025,
},
["Administração de Soro Antiparalisante"] = {
451574,
},
["Contrato do Anjo do Caos"] = {
444067,
},
["Avambraços da Escuridão Profunda"] = {
444068,
},
["Fecho do Surto Adrenal"] = {
444070,
},
["Galochas da Chama Unificante"] = {
444071,
},
["Guantes do Tocheiro Santificado"] = {
444073,
},
["Kit de Armadura Tempestuosa"] = {
444102,
},
["Kit de Armadura do Defensor"] = {
444103,
},
["Chapéu do Alquimista Nerubiano"] = {
444106,
},
["Avental do Mestre Forjador Terrano"] = {
444108,
},
["Manoplas do Mestre Sucateiro Carregadas"] = {
444111,
},
["Mochila de Herborista Vinculado à Pedra"] = {
444113,
},
["Mantel do Joalheiro Terrano"] = {
444115,
},
["Guarda-pó do Coureiro Arathi"] = {
444117,
},
["Mochila do Rastreador Abismal"] = {
444119,
},
["Chapéu do Rastreador Abismal"] = {
444121,
},
["Tambores Trovejantes"] = {
444257,
},
["Espírito Incansável"] = {
444136,
444137,
},
["Lâmina de Distorção do Anjo do Caos"] = {
444135,
},
["Runa Vantus: Palácio Nerub-ar"] = {
458642,
458674,
458694,
},
["Bastão de Mistura do Alquimista Paciente"] = {
444207,
},
["Rolo de Macarrão Inscrito"] = {
444209,
},
["Contrato: Assembleia do Fosso"] = {
444217,
454934,
454935,
454936,
},
["Contrato: Arathi de Pouso Santo"] = {
444218,
454937,
454938,
454939,
},
["Contrato: Os Fios Cortados"] = {
444219,
454940,
454941,
454942,
},
["Contrato: Conselho de Dornogal"] = {
444220,
454931,
454932,
454933,
},
["Missiva Algari da Engenhosidade"] = {
444229,
},
["Missiva Algari da Desenvoltura"] = {
444230,
},
["Missiva Algari da Multicriação"] = {
444231,
},
["Missiva Algari da Velocidade de Criação"] = {
444232,
},
["Missiva Algari da Finesse"] = {
444233,
},
["Missiva Algari da Percepção"] = {
444234,
},
["Missiva Algari da Destreza"] = {
444235,
},
["Quelícera do Beemote Repugnante"] = {
444258,
},
["Veneno Digestivo"] = {
444264,
},
["Bússola da Família Barbabronze"] = {
444265,
444266,
},
["Coágulo Crescente"] = {
444271,
444282,
},
["Arma de Fogo de Luminar"] = {
444274,
},
["Seringa Pavorosa"] = {
444276,
452839,
},
["Autoridade do Senhor do Enxame"] = {
444292,
},
["Medalhão do Competidor Algari"] = {
444336,
},
["Insígnia de Diligência do Competidor Algari"] = {
444337,
},
["Emblema do Competidor Algari"] = {
444338,
},
["Órgão Corrosivo do Celesterror"] = {
444488,
},
["Marcado pelo Ácido"] = {
444489,
},
["Zangão Aspirador de Mel"] = {
444491,
},
["Proteção da Salvação"] = {
444621,
445055,
},
["Combinar Oferendas"] = {
444691,
},
["Invocar a Morte"] = {
444700,
},
["Cera Borbulhante"] = {
444755,
},
["Miráster Sibilante"] = {
456158,
},
["Peixe-martelo de Arathor"] = {
456584,
},
["Redundant Update Zone Auras, Phase Shift, and Interactions"] = {
444913,
},
["Precipício da Loucura"] = {
444977,
444982,
},
["Teia da Mestre Espiã"] = {
444958,
444959,
},
["Ovo Mercurial de Ovi'nax"] = {
445066,
},
["Sushi Especial"] = {
457302,
},
["Fartura de Beledar"] = {
445108,
},
["Despedida da Imperatriz"] = {
445109,
},
["Bandeja do Bufão"] = {
445110,
},
["Provisões de Viajante"] = {
445111,
},
["Banquete do Dia Divino"] = {
445112,
457283,
},
["Banquete do Baile de Máscaras da Meia-noite"] = {
445113,
457285,
},
["Sopa de Entulho"] = {
445115,
455960,
},
["Peixe com Batatas"] = {
457301,
},
["Carga de Demolição Arathi"] = {
445165,
},
["Arsenal Infinito de Sikran"] = {
445203,
447970,
},
["Barragem de Pinha Vil"] = {
445245,
},
["Fúria do Cavalgaventos"] = {
445317,
},
["Óleo da Graça de Beledar"] = {
451925,
451926,
451927,
},
["Aceleração Radiante"] = {
445320,
},
["Força do Jurado"] = {
445321,
},
["Intelecto do Conselho"] = {
445322,
},
["Bastão Rúnico de Pedra Nula"] = {
445323,
462040,
},
["Cântico do Sorvo Encouraçado"] = {
445325,
},
["Adorno Ilusório: Cristal"] = {
445327,
},
["Finesse Algari"] = {
445328,
},
["Cântico da Velocidade Encouraçada"] = {
445330,
},
["Autoridade do Ar"] = {
445331,
},
["Resplendor Cristalino"] = {
445333,
},
["Cântico da Evasão Encouraçada"] = {
445334,
},
["Marcha da Cavalaria"] = {
445335,
},
["Autoridade das Tempestades"] = {
445336,
},
["Adorno Ilusório: Sombra"] = {
445337,
},
["Óleo de Mana Algari"] = {
451869,
451873,
451874,
},
["Autoridade do Poder Radiante"] = {
445339,
},
["Versatilidade Luzente"] = {
445340,
},
["Autoridade das Profundezas"] = {
445341,
},
["Sussurro da Evasão Sedosa"] = {
445344,
},
["Óleo de Toxinas Profundas"] = {
445346,
451882,
451901,
451902,
},
["Brasão da Emissária Rúnico Encantado"] = {
445347,
},
["Sussurro do Sorvo Sedoso"] = {
445348,
},
["Versatilidade Radiante"] = {
445349,
},
["Tenacidade do Jurado"] = {
445351,
},
["Agilidade do Cavalgaventos"] = {
445353,
},
["Brasão da Emissária Dourado Encantado"] = {
445354,
},
["Acerto Crítico Luzente"] = {
445358,
},
["Maestria Amaldiçoada"] = {
445359,
},
["Adorno Ilusório: Runas"] = {
445360,
},
["Destreza Algari"] = {
445364,
},
["Marcha do Batedor"] = {
445368,
},
["Sussurro da Velocidade Sedosa"] = {
445373,
},
["Sussurro do Sorvo Encouraçado"] = {
445374,
},
["Maestria Radiante"] = {
445375,
},
["Sussurro da Velocidade Encouraçada"] = {
445376,
},
["Engenhosidade Algari"] = {
445378,
},
["Astúcia do Conselho"] = {
445379,
},
["Percepção Algari"] = {
445380,
},
["Maestria Luzente"] = {
445381,
},
["Encanto Espirituoso - Terrano"] = {
445382,
},
["Versatilidade Amaldiçoada"] = {
445383,
},
["Aceleração Luzente"] = {
445384,
455488,
},
["Talento Pétreo"] = {
445385,
},
["Cântico da Graça Alada"] = {
445386,
},
["Acerto Crítico Radiante"] = {
445387,
},
["Aceleração Amaldiçoada"] = {
445388,
},
["Cântico do Entocamento Rápido"] = {
445389,
},
["Sussurro da Evasão Encouraçada"] = {
445392,
},
["Cântico das Presas Sorvedouras"] = {
445393,
},
["Acerto Crítico Amaldiçoado"] = {
445394,
},
["Marcha do Defensor"] = {
445396,
},
["Desenvoltura Algari"] = {
445398,
},
["Brasão da Emissária Desgastado Encantado"] = {
445399,
},
["Adorno Ilusório: Resplendor"] = {
445401,
},
["Autoridade da Determinação Ígnea"] = {
445403,
},
["Néctar Gris"] = {
445479,
456574,
},
["Pisa Fundo"] = {
445480,
456575,
},
["Shake de Avalanche"] = {
445482,
456413,
},
["Doce Grudento"] = {
445483,
456577,
},
["Paterinha"] = {
445488,
},
["Saltalimo"] = {
445493,
},
["Barril de Demolição Arathi"] = {
445516,
},
["Ajuste de Defesa"] = {
445549,
},
["Incubação Suspensa"] = {
445560,
},
["Forja-encantos Aberrante"] = {
445593,
445619,
},
["Tibério"] = {
445823,
},
["Feijão"] = {
445824,
},
["Baunilha"] = {
445826,
},
["Argos"] = {
445828,
},
["Mostruário de Disparágua X-tremo"] = {
445938,
},
["Tocha Tremeluzente"] = {
445981,
},
["Arsenal: Martelos da Tempestade Escuros do Cavalgaventos"] = {
445983,
},
["Arsenal: Martelos da Tempestade Brônzeos do Cavalgaventos"] = {
445990,
},
["Bônus de Experiência"] = {
445991,
445993,
452720,
452721,
452722,
452723,
452724,
452725,
463056,
1228143,
},
["Arsenal: Martelos da Tempestade Prateados do Cavalgaventos"] = {
445992,
},
["Moscaluz Consagrada"] = {
446004,
},
["Ilusão: Corrupção do Sha"] = {
446009,
1251395,
},
["Fênix Majestosa"] = {
446017,
},
["Serpente do Imperador Astral"] = {
446022,
},
["Algibeira Triunfante de Brasões da Emissária Entalhados"] = {
446023,
},
["Bop"] = {
446024,
},
["Oop'lajax"] = {
446027,
},
["Pulante do Pântano Sombrio"] = {
446031,
},
["Segurar Martelo da Tempestade"] = {
446033,
},
["Pacote Comemorativo de Brasões da Emissária Rúnicos"] = {
446038,
},
["Aglomerado Glorioso de Brasões da Emissária Dourados"] = {
446045,
},
["Gira-gira"] = {
446046,
},
["Anub'nitin"] = {
446047,
},
["Teinha"] = {
446048,
},
["Mordicoça"] = {
446049,
},
["Dirigível do Imersor"] = {
446052,
},
["Transmutagênico Estrebuchante"] = {
446059,
},
["Carrapato Frenético"] = {
446119,
},
["Macacão de Murloc Pinafofo Verde"] = {
446137,
},
["Macacão de Murloc Pinafofo Roxo"] = {
446151,
},
["Transmissor Traiçoeiro"] = {
446209,
},
["Algibeira de Brasões da Emissária Entalhados"] = {
446346,
},
["Retalhador de Ondas de Kezan Irado"] = {
446352,
},
["Felpudo"] = {
446435,
},
["Pulapula"] = {
446438,
},
["Franja"] = {
446440,
},
["Grutalinho Gargarrubra"] = {
446452,
},
["Trupica"] = {
446463,
},
["Zigueleta"] = {
446464,
},
["Pequeno Mascaosso"] = {
446493,
},
["Esporito Violeta"] = {
446498,
},
["Esporito Esmeralda"] = {
446501,
},
["Peçonhasa"] = {
446512,
},
["Cedutax"] = {
446513,
},
["Bebosso do Ninho Colunar"] = {
446514,
},
["Moscaluz Vibrante"] = {
446585,
},
["Bolsa de Brasões da Emissária Desgastados"] = {
446686,
},
["Pacote de Brasões da Emissária Rúnicos"] = {
446691,
},
["Ceravio"] = {
446734,
},
["Lesmalume"] = {
446750,
},
["Lesma do Fundo"] = {
446755,
},
["Troglorrã"] = {
446768,
},
["Laringe do Orador Opressivo"] = {
446787,
},
["Pulante de Listra Viva"] = {
446791,
},
["Rosinha Musguinha"] = {
446798,
},
["Barrinho"] = {
446801,
},
["Tramíneo de Rak-Ush"] = {
446820,
},
["Relíquia Amorfa"] = {
472120,
},
["Braçadeiras do Alvorecer Quente"] = {
457629,
},
["Braçadeiras do Entardecer Frio"] = {
455524,
},
["Chapéu de Jardinagem de Artífice"] = {
446970,
},
["Chapéu do Pescador Artífice"] = {
446971,
},
["Chapéu do Encantador Artífice"] = {
446972,
},
["Veste do Alquimista Artífice"] = {
446973,
},
["Chapéu de Mestre-cuca de Artífice"] = {
446974,
},
["Carteira de Espagiria"] = {
446982,
},
["Algibeira de Ignição"] = {
446983,
455663,
},
["Bolsa de Trabalho do Moldacouro"] = {
446984,
455979,
},
["Mensageiro Magicamente \"Infinito\""] = {
446985,
456873,
},
["Caixa de Ferramentas do Prodígio"] = {
446986,
},
["Bolsa de Negraluna"] = {
446987,
455664,
},
["Algibeira de Sementes do Jardineiro"] = {
446988,
456164,
},
["Trouxa do Escavador"] = {
446989,
},
["Bolsa do Joalheiro"] = {
446990,
},
["Forro de Fio Alvorecente"] = {
446991,
457665,
},
["Forro de Fio Crepuscular"] = {
446992,
457677,
},
["Magilinha de Trama da Tecelã"] = {
457624,
457625,
457626,
},
["Magilinha do Por do Sol"] = {
457621,
457622,
457623,
},
["Magilinha do Amanhecer"] = {
457618,
457619,
457620,
},
["Bandagem de Trama da Tecelã"] = {
462166,
},
["Tumorito Noturno"] = {
447009,
},
["Broto Pestilento"] = {
447012,
},
["Clóvis"] = {
447016,
},
["Indumentária: Traje de Praia Tropical Preto"] = {
447027,
},
["Indumentária: Tropical Azul"] = {
447028,
},
["Indumentária: Tropical Rosada"] = {
447029,
},
["Indumentária: Traje de Praia Tropical Ensolarado"] = {
447030,
},
["Cinzabelha Fumegante"] = {
447057,
},
["NOT USED ANYMORE"] = {
447092,
},
["[PH] Firebee Mount (Grey Skin, Silver Saddle)"] = {
447149,
},
["Abelha-do-Hidromel Planadora"] = {
447151,
},
["[PH] Firebee Mount (White Skin, White Saddle)"] = {
447156,
},
["Cinzabelha Furiosa"] = {
447160,
},
["[PH] Firefly2 Mount (Yellow)"] = {
447161,
},
["Luminácaro Ancião"] = {
447173,
},
["Luminácaro Ciano"] = {
447176,
},
["[PH] Firefly2 Mount (Purple)"] = {
447181,
},
["Enxamito Água-marinha"] = {
447185,
},
["Enxamito Aninhado"] = {
447189,
},
["Enxamito Obscuro"] = {
447190,
},
["Enxamito Predacéu"] = {
447195,
},
["Alunira"] = {
447213,
},
["[PH] Gryphon_Air_Mount (White Skin, Gold Saddle)"] = {
447214,
},
["Poção de Bomba de Velocidade"] = {
453040,
},
["Poção de Bomba da Recuperação"] = {
453162,
},
["Poção de Bomba do Poder"] = {
453205,
},
["Dispositivo de Redirecionamento de Culpa"] = {
454450,
},
["Caixa de Fusíveis Complicada"] = {
454455,
},
["Saquinho de Granadas de Bolso"] = {
453503,
},
["Farol de Redistribuição de Energia"] = {
455147,
},
["Botão Vermelho Irresistível"] = {
453949,
},
["Pilar de Pausa"] = {
452993,
},
["Robô de Reparos Algari 11O"] = {
453942,
},
["Cápsula de Fuga com Defeito"] = {
452311,
},
["Câmera Sem Filme"] = {
455023,
},
["Espanca-gente 2-30"] = {
448186,
},
["Esfolador-celeste Cruel"] = {
447405,
449325,
},
["Retalhador de Ondas Goblínico Perolado"] = {
447413,
},
["[DNT] Kill Credit - Pheromones"] = {
447430,
},
["[DNT] Kill Credit - Broken Flask"] = {
447432,
},
["Trilha de Flores de Cerejeira"] = {
447446,
},
["[PH] MoleMount (Pink Skin, Blue Saddle, Teeth Rodent, Nose Large Pointed)"] = {
447466,
},
["Indumentária: Traje de Banho Tropical Preto"] = {
447468,
},
["Harmonização com as Profundezas"] = {
447479,
447904,
448241,
448242,
},
["Sincronizar Gema de Engrenagem"] = {
447558,
},
["Sincronizar Metagema"] = {
447559,
},
["Sincronizar Gema de Gambiarra"] = {
447560,
},
["Baluarte do Boi Negro"] = {
447592,
447594,
},
["Ovo em Pó Fino"] = {
447869,
},
["Espetinho de Tudo"] = {
447870,
},
["Trago Proteico"] = {
447871,
},
["Mistura Esponjosa"] = {
447872,
},
["Biscoitos de Amiguinho"] = {
447874,
},
["Especialidade de Azj-Kahet"] = {
447875,
456578,
},
["Delícia de Peixe-carniçal"] = {
447876,
},
["Bolsa do Caça-pelego"] = {
447888,
456864,
},
["Magriço"] = {
447900,
},
["Dom Matreiro Mrrgglton Júnior"] = {
447902,
},
["Batalito de Argila"] = {
447933,
},
["Agnolito de Arenito"] = {
447934,
},
["[PH] CaveBorerWormMount (Blue Skin, Purple Saddle)"] = {
447938,
},
["[PH] CaveBorerWormMount (Forest Skin, Blue Saddle)"] = {
447956,
},
["Rastaqueixo Feroz"] = {
447957,
},
["[PH] CaveBorerWormMount (Nocturne Skin, Red Saddle)"] = {
447958,
},
["Experiência do Jogador"] = {
448095,
1261502,
},
["Indumentária: Traje de Banho da Alvorada Tropical"] = {
448120,
},
["Indumentária: Traje de Banho Tropical Rosado"] = {
448121,
},
["Indumentária: Traje de Banho Tropical Ensolarado"] = {
448123,
},
["Gerar Buraco de Minhoca"] = {
448126,
1247149,
},
["Unidade de Defesa Mecânica 1-11"] = {
448188,
},
["[PH] Firebee Mount (Blue Variant)"] = {
448265,
},
["Arsenal: Armamentos de Fogovil Fulgurante"] = {
448277,
},
["Reordenar Anotações"] = {
448280,
448282,
},
["Marrlok"] = {
448355,
},
["Algibeira de Sementes Nascidas da Tempestade"] = {
448389,
},
["Experiência de Companheiro"] = {
448393,
461172,
461173,
461174,
464873,
1217109,
1217110,
1217111,
1217548,
1228437,
1239894,
1258623,
1258625,
1258626,
1258805,
1258939,
1258942,
1261503,
1277957,
},
["Rastejante da Viúva"] = {
448680,
},
["[PH] SpiderUndergroundMount (Green)"] = {
448682,
},
["Rastejante Tradicional"] = {
448685,
},
["Rastejante da Corte Real"] = {
448689,
},
["Limpar Sujeira"] = {
448727,
},
["Indumentária: Traje do Mergulhador Azul"] = {
448781,
},
["Indumentária: Traje do Mergulhador das Profundezas Abissais"] = {
448782,
},
["Indumentária: Traje do Mergulhador Verde"] = {
448784,
},
["Indumentária: Traje do Mergulhador Cobre"] = {
448785,
},
["Antigo Peixe Divino Azul de Montaria"] = {
448845,
},
["O Observador das Ondas"] = {
448849,
},
["Kah, Lenda das Profundezas"] = {
448850,
},
["Beemote Corrompido Telúmino"] = {
448851,
},
["Visgo Salino Atomizado"] = {
448856,
},
["Sombra da Dúvida"] = {
448934,
},
["Chapéu de Estimação"] = {
448938,
},
["Sombra Agrilhoada"] = {
448939,
},
["Cria de Beledar"] = {
448941,
},
["Lince Imperial Rubro"] = {
448978,
},
["Lince Imperial Inabalável"] = {
448979,
},
["[PH] ArathiLynxMount (Gold Fur, Yellow Armor)"] = {
448980,
},
["[PH] ArathiLynxMount (White Fur, Purple Armor)"] = {
448981,
},
["[PH] ArathiLynxMount (Black Fur, Black Armor)"] = {
448984,
},
["Coletar Magia"] = {
448991,
},
["Reparos Urgentes"] = {
449036,
},
["Trishi"] = {
449046,
},
["Arsenal: Lâminas Oceanatas de Quel'Serrar"] = {
449103,
},
["Arsenal: Lâminas Flamanatas de Quel'Serrar"] = {
449104,
},
["Sabre-de-guerra Kor'kron"] = {
449126,
},
["Sabre-de-guerra da Rocha Negra"] = {
449132,
},
["Lobo de Guerra Sentinela"] = {
449140,
},
["Defensor do Santuário de Goldrinn"] = {
449141,
},
["Lobo de Guerra Kaldorei"] = {
449142,
},
["Interpretando"] = {
449158,
449333,
453522,
453523,
453524,
453525,
453526,
453528,
453529,
453530,
453531,
453532,
453533,
453535,
453536,
453537,
453538,
453540,
453541,
453542,
453544,
453545,
453546,
453547,
453548,
453549,
455132,
466964,
466966,
466968,
466970,
466972,
473377,
1224273,
1224274,
1224275,
1224276,
1224277,
1224279,
1226426,
1226429,
},
["Graça da Máquina"] = {
449163,
},
["Definir Nível da Pedra-chave: 2"] = {
449168,
1289311,
},
["Definir Nível da Pedra-chave: 6"] = {
449171,
},
["Worgli, o Apreensivo"] = {
449173,
},
["Definir Nível da Pedra-chave: 4"] = {
449174,
},
["Definir Nível da Pedra-chave: 5"] = {
449175,
},
["Definir Nível da Pedra-chave: 7"] = {
449176,
},
["Definir Nível da Pedra-chave: 8"] = {
449177,
},
["Forja Interna"] = {
449178,
},
["Definir Nível da Pedra-chave: 9"] = {
449179,
},
["Definir Nível da Pedra-chave: 3"] = {
449180,
},
["Trompete de Recruta"] = {
449257,
},
["Velha Toupeira Rufo"] = {
449258,
},
["[PH] MoleMount (Gray Skin, Purple Saddle, Teeth Tusks, Nose Base)"] = {
449260,
},
["[PH] MoleMountBasic (Yellow Skin, Blue Saddle, Teeth Rodent, Nose Large Pointed)"] = {
449265,
},
["Rinolama Carmesim"] = {
449269,
},
["[PH] MoleMountBasic (Blue Skin, Purple Saddle, Teeth Tusks, Nose Base)"] = {
449271,
},
["Urru"] = {
449280,
},
["[PH] MoleMountBasic (Green Skin, Black Saddle, Teeth Tusks, Nose Star)"] = {
449283,
},
["Signo de Nortúndria Desgastado"] = {
449284,
},
["Mannyzinho"] = {
449286,
},
["Édito do Vigor"] = {
449340,
},
["Édito da Diligência"] = {
449341,
},
["Édito da Regeneração"] = {
449342,
},
["Édito da Raiva"] = {
449343,
},
["Colocando Peitoral e Caixa Ignitora"] = {
449354,
},
["Entocador Rosado"] = {
449369,
},
["Trompa de Guerra de Recruta"] = {
449406,
},
["Patuá da Fera Subterrânea"] = {
449410,
},
["Agnolito de Ardósia"] = {
449415,
},
["Agnolito Pelumbro"] = {
449416,
},
["Agnolito de Xisto"] = {
449418,
},
["[PH] Proto Ram Earthen (White Skin, Grand Horns, White Saddle)"] = {
449419,
},
["[PH] Proto Ram Earthen (Sand Skin, Grand Horns, Dark Saddle)"] = {
449421,
},
["[PH] Silver Armored Fel Bat Gladiator Mount"] = {
449465,
},
["Morcevil do Gladiador Forjado"] = {
449466,
},
["Nariguim"] = {
449475,
},
["Touperito"] = {
449477,
},
["Aglomerado do Místico Fungoriano"] = {
449504,
},
["Ferrão Fervente de Cinzalenha"] = {
449511,
},
["Pica-fogo Brasamel"] = {
449513,
},
["Gancho Sangrento do Caçador das Profundezas"] = {
449541,
},
["Bezerro Almiscarado"] = {
449550,
},
["Dardo Envenenado Nerubiano"] = {
449563,
},
["Indumentária: Cabideiro do Aspirante Desenterrado"] = {
449577,
},
["Indumentária: Cabideiro do Gladiador Desenterrado"] = {
449588,
},
["Combinar Memórias"] = {
449621,
449623,
449628,
},
["Serpentinha do Imperador Astral"] = {
449626,
},
["Memórias Infusas"] = {
449639,
},
["Evocação da Caixa de Ferramentas"] = {
449718,
},
["Durapaça Olho-de-rubi"] = {
449807,
},
["Belicasco de Rak-Ush"] = {
449808,
},
["Carregando Mercadorias Arathi"] = {
449867,
},
["Instruções Crípticas"] = {
449946,
},
["Sincronizar Gema Prismática"] = {
450099,
},
["Bagateira Carregada"] = {
450235,
},
["Acha Rúnica Carregada"] = {
450236,
},
["Quebra-fuça Carregado"] = {
450237,
},
["Espadão Carregado"] = {
450238,
},
["Alabarda Carregada"] = {
450239,
},
["Esmagador Carregado"] = {
450240,
},
["Invocador Carregado"] = {
450241,
},
["Fatiador Carregado"] = {
450242,
},
["Passos Santificados"] = {
450245,
455211,
},
["Baluarte de Beledar"] = {
450246,
},
["Estilete Sifonante"] = {
450250,
453573,
},
["Gadanha do Artífice"] = {
450275,
},
["Picareta do Artífice"] = {
450276,
},
["Faca de Esfolamento do Artífice"] = {
450277,
},
["Conjunto de Agulhas do Artífice"] = {
450278,
},
["Faca do Coureiro Artífice"] = {
450279,
},
["Jogo de Ferramentas do Coureiro Artífice"] = {
450280,
},
["Martelo de Consertos Forjado no Âmago"] = {
455531,
},
["Chave-mestra Forjada no Âmago"] = {
450292,
455532,
},
["Torceverme Sussurrante"] = {
450402,
},
["Arsenal: Clava da Flor do Inferno"] = {
450472,
},
["Arsenal: Martelo da Flor do Inferno"] = {
450474,
},
["Arsenal: Faca da Flor do Inferno"] = {
450475,
},
["Arsenal: Varinha da Flor do Inferno"] = {
450476,
},
["Arsenal: Arma de Haste da Flor do Inferno"] = {
450477,
},
["Arsenal: Escudo da Flor do Inferno"] = {
450478,
},
["Arsenal: Cajado da Flor do Inferno"] = {
450479,
},
["Arsenal: Arco da Flor do Inferno"] = {
450481,
},
["Arsenal: Glaive de Guerra da Flor do Inferno"] = {
450482,
},
["Arsenal: Espada da Flor do Inferno"] = {
450484,
},
["Arsenal: Montante da Flor do Inferno"] = {
450485,
},
["Arsenal: Machado da Flor do Inferno"] = {
450486,
},
["Arsenal: Galho da Flor do Inferno"] = {
450487,
},
["Biscoito do Sobrevivencialista"] = {
450770,
},
["Água Purificada do Sobrevivencialista"] = {
450774,
},
["Poção de Cura do Sobrevivencialista"] = {
450794,
},
["Poção de Mana do Sobrevivencialista"] = {
450802,
},
["Drenar Véu da Tempestade"] = {
450843,
},
["Sinete do Priorado"] = {
450877,
},
["Agarrão de Algas"] = {
450906,
},
["Tornado de Areia"] = {
450907,
},
["Lasca de Luz Estilhaçante"] = {
450916,
},
["Definir Perícia de Todas as Profissões como 100"] = {
450951,
1260024,
},
["Especial do Troço"] = {
450959,
},
["Vela Cospe-faísca"] = {
450974,
},
["Bicho-folha Marrom"] = {
451193,
},
["Holy Fire Flashbang - 1 [DNT]"] = {
451269,
},
["Cindecéus Sureki"] = {
451486,
},
["Cindecéus Adestrado"] = {
451487,
},
["[PH] NerubianWarbeastMount (Orange)"] = {
451488,
},
["Siesbarg"] = {
451489,
},
["Cindecéus Ascendente"] = {
451491,
},
["Disfarce de Ajudante"] = {
451708,
},
["Distintivo de Voo do Cavalgaventos"] = {
451742,
451750,
},
["Aplicar Kit de Armadura Tempestuosa"] = {
451821,
451824,
451825,
},
["Aplicar Kit de Armadura do Defensor"] = {
451826,
451827,
451828,
},
["Aplicar Kit de Armadura de Camada Dupla"] = {
451829,
451830,
451831,
},
["Chave de Cofre Restaurada"] = {
451838,
1254739,
1269905,
1269906,
},
["Condução do Caranguejo"] = {
451876,
},
["Diário de Pesca - Aprender - Entrada"] = {
451969,
},
["Trago Forte do Kreeg"] = {
451981,
},
["Assolador de Treino"] = {
451985,
},
["Marcador de Caminhada Temporal de Classic"] = {
454925,
},
["Memória de Mim"] = {
452114,
},
["Lápide Nerubiana"] = {
452143,
},
["Leite de Mel de Fogo Imbuído"] = {
452172,
},
["Saco de Fungos Furiosos"] = {
452191,
},
["Tundo"] = {
452223,
},
["Machado do Defensor da Tempestade"] = {
452381,
},
["Combinar Fragmentos Combustíveis"] = {
452385,
},
["Anotações de Estudo"] = {
452422,
},
["Flor Rubi"] = {
452480,
},
["Lírio Lazúli"] = {
452481,
},
["Flor Viridiana"] = {
452482,
},
["Íris de Obsidiana"] = {
452483,
},
["Margarida Tocada Pelo Tempo"] = {
452484,
},
["Carretel de Fio Eterno"] = {
457985,
},
["Hipogrifo Esfiapluma"] = {
452643,
},
["Urso de Caça Amani"] = {
452645,
},
["Evocar Projetor de Possibilidades Profissionais Portátil"] = {
452647,
},
["Patusco"] = {
452711,
},
["Suporte do Andaferro"] = {
452735,
},
["Injetor de Vida Mira-coração"] = {
452767,
452871,
},
["[PH] NerubianBeetleLargeMount (Blue)"] = {
452768,
},
["[PH] NerubianBeetleLargeMount (Green)"] = {
452777,
},
["Goliathos de Marfim"] = {
452779,
},
["[PH] NerubianBeetleLargeMount (Purple)"] = {
452780,
},
["Eco do Quebra-medo"] = {
452867,
452872,
},
["Câmera S.E.L.F.I.E. Turbinada"] = {
452869,
},
["Perfuratriz de Entrega Terrana"] = {
452870,
452929,
},
["Pedra de Vida Demoníaca"] = {
452930,
},
["Suporte do Engrenador"] = {
452992,
},
["Tartaruga do Esgoto de Dalaran"] = {
453076,
},
["Harmonização de Beledar"] = {
453156,
},
["Tocha do Espeleologista"] = {
453163,
},
["Cetro da Brisa Boa"] = {
453193,
},
["Comenda da Irmandade do Tório"] = {
453215,
},
["Comenda da Tribo Zandalar"] = {
453217,
},
["Comenda dos Profanadores"] = {
453218,
},
["Comenda da Liga de Arathor"] = {
453219,
},
["Comenda da Aurora Argêntea"] = {
453220,
},
["Comenda do Domínio dos Presamatos"] = {
453221,
},
["Comenda dos Treinadores de Sabres-do-inverno"] = {
453223,
},
["Comenda dos Treinadores de Ravassauros"] = {
453225,
},
["Comenda do Clã Lobo do Gelo"] = {
453226,
},
["Comenda da Guarda de Lançatroz"] = {
453227,
},
["Comenda dos Senhores das Águas Hidraxianos"] = {
453228,
},
["Comenda dos Pioneiros do Brado Guerreiro"] = {
453229,
},
["Comenda das Sentinelas da Asa de Prata"] = {
453230,
},
["Comenda da Prole de Nozdormu"] = {
453231,
},
["Tartaruga de Batalha de Ébano Selvagem"] = {
453255,
},
["Concluir Recargas de Alquimia"] = {
453274,
},
["Pedaço de Safira Imenso"] = {
453304,
},
["Prisma de Pentaouro do Professor"] = {
453313,
},
["Cogumelos de Açúcar"] = {
453324,
},
["Holograma de Docinho"] = {
453419,
},
["Encharcamento de Lava"] = {
453435,
},
["Fusíveis de Segurança Recalibrados"] = {
453488,
},
["Bênção de Beledar"] = {
466607,
},
["Vela de Mascote"] = {
453621,
},
["Monge, Mestre Cervejeiro, 11.0, Conjunto de Classe, 2 pç"] = {
453623,
},
["Monge, Mestre Cervejeiro, 11.0, Conjunto de Classe, 4 pç"] = {
453624,
},
["Monge, Andarilho do Vento 11.0, Conjunto de Classe, 4 pç"] = {
453625,
},
["Monge, Andarilho do Vento, 11.0, Conjunto de Classe, 2 pç"] = {
453626,
},
["Monge, Tecelão da Névoa, 11.0, Conjunto de Classe, 4 pç"] = {
453627,
},
["Monge, Tecelão da Névoa, 11.0, Conjunto de Classe, 2 pç"] = {
453628,
},
["Cavaleiro da Morte, Sangue, 11.0, Conjunto de Classe, 2 pç"] = {
453629,
},
["Cavaleiro da Morte, Sangue, 11.0, Conjunto de Classe, 4 pç"] = {
453630,
},
["Cavaleiro da Morte, Gelo, 11.0, Conjunto de Classe, 4 pç"] = {
453631,
},
["Cavaleiro da Morte, Profano, 11.0, Conjunto de Classe, 4 pç"] = {
453632,
},
["Cavaleiro da Morte, Profano, 11.0, Conjunto de Classe, 2 pç"] = {
453633,
},
["Cavaleiro da Morte, Gelo, 11.0, Conjunto de Classe, 2 pç"] = {
453634,
},
["Guerreiro Armas 11.0, Conjunto de Classe, 2 pç"] = {
453636,
},
["Guerreiro (Armas) 11.0, Conjunto de Classe, 4 pç"] = {
453637,
},
["Guerreiro, Fúria 11.0, Conjunto de Classe, 4 pç"] = {
453638,
},
["Guerreiro Fúria 11.0, Conjunto de Classe, 2 pç"] = {
453639,
},
["Guerreiro Proteção 11.0, Conjunto de Classe, 2 pç"] = {
453640,
},
["Guerreiro Proteção 11.0, Conjunto de Classe, 4 pç"] = {
453641,
},
["Bruxo, Suplício, 11.0, Conjunto de Classe, 4 pç"] = {
453642,
},
["Bruxo, Suplício, 11.0, Conjunto de Classe, 2 pç"] = {
453643,
},
["Bruxo, Demonologia, 11.0, Conjunto de Classe, 2 pç"] = {
453644,
},
["Bruxo, Demonologia, 11.0, Conjunto de Classe, 4 pç"] = {
453645,
},
["Bruxo, Destruição, 11.0, Conjunto de Classe, 4 pç"] = {
453646,
},
["Bruxo, Destruição, 11.0, Conjunto de Classe, 2 pç"] = {
453647,
},
["Caçador, Precisão, 11.0, Conjunto de Classe, 2 pç"] = {
453648,
},
["Caçador, Precisão, 11.0, Conjunto de Classe, 4 pç"] = {
453650,
},
["Caçador, Domínio das Feras, 11.0, Conjunto de Classe, 4 pç"] = {
453651,
},
["Caçador, Sobrevivência, 11.0, Conjunto de Classe, 2 pç"] = {
453652,
},
["Caçador, Sobrevivência, 11.0, Conjunto de Classe, 4 pç"] = {
453653,
},
["Caçador, Domínio das Feras, 11.0, Conjunto de Classe, 2 pç"] = {
453654,
},
["Paladino Retribuição 11.0, Conjunto de Classe, 2 pç"] = {
453655,
},
["Paladino Retribuição 11.0, Conjunto de Classe, 4 pç"] = {
453656,
},
["Paladino Proteção 11.0, Conjunto de Classe, 2 pç"] = {
453657,
},
["Paladino Sagrado 11.0, Conjunto de Classe, 2 pç"] = {
453658,
},
["Paladino, Sagrado, 11.0, Conjunto de Classe, 4 pç"] = {
453659,
},
["Paladino, Proteção, 11.0, Conjunto de Classe, 4 pç"] = {
453662,
},
["Druida, Guardião, 11.0, Conjunto de Classe, 4 pç"] = {
453664,
},
["Druida, Guardião, 11.0, Conjunto de Classe, 2 pç"] = {
453665,
},
["Druida, Equilíbrio, 11.0, Conjunto de Classe, 2 pç"] = {
453666,
},
["Druida, Equilíbrio, 11.0, Conjunto de Classe, 4 pç"] = {
453667,
},
["Druida, Restauração, 11.0, Conjunto de Classe, 4 pç"] = {
453668,
},
["Druida, Restauração, 11.0, Conjunto de Classe, 2 pç"] = {
453669,
},
["Druida, Feral, 11.0, Conjunto de Classe, 2 pç"] = {
453670,
},
["Conjurante de Aprimoramento 11.0 Conjunto de Classe de 4 Peças"] = {
453671,
},
["Conjurante de Aprimoramento 11.0 Conjunto de Classe de 2 Peças"] = {
453672,
},
["Conjurante, Preservação, 11.0, Conjunto de Classe, 2 pç"] = {
453673,
},
["Conjurante, Preservação, 11.0, Conjunto de Classe, 4 pç"] = {
453674,
},
["Conjurante, Devastação, 11.0, Conjunto de Classe, 4 pç"] = {
453675,
},
["Conjurante, Devastação, 11.0, Conjunto de Classe, 2 pç"] = {
453676,
},
["Sacerdote, Sagrado, 11.0, Conjunto de Classe, 2 pç"] = {
453677,
},
["Sacerdote, Sagrado, 11.0, Conjunto de Classe, 4 pç"] = {
453678,
},
["Sacerdote, Disciplina, 11.0, Conjunto de Classe, 4 pç"] = {
453679,
},
["Sacerdote, Disciplina, 11.0, Conjunto de Classe, 2 pç"] = {
453680,
},
["Sacerdote, Sombra, 11.0, Conjunto de Classe, 2 pç"] = {
453681,
},
["Sacerdote, Sombra, 11.0, Conjunto de Classe, 4 pç"] = {
453682,
},
["Xamã, Elemental, 11.0, Conjunto de Classe, 2 pç"] = {
453684,
},
["Xamã, Elemental, 11.0, Conjunto de Classe, 4 pç"] = {
453685,
},
["Xamã, Restauração, 11.0, Conjunto de Classe, 2 pç"] = {
453705,
},
["Xamã, Restauração, 11.0, Conjunto de Classe, 4 pç"] = {
453706,
},
["Caçador de Demônios, Vingança, 11.0, Conjunto de Classe, 2 pç"] = {
453707,
},
["Xamã, Aperfeiçoamento, 11.0, Conjunto de Classe, 4 pç"] = {
453708,
},
["Caçador de Demônios, 11.0, Vingança, Conjunto de Classe, 4 pç"] = {
453710,
},
["Ladino, Assassinato, 11.0, Conjunto de Classe, 2 pç"] = {
453713,
},
["Ladino, Assassinato, 11.0, Conjunto de Classe, 4 pç"] = {
453714,
},
["Ladino, Fora da Lei, 11.0, Conjunto de Classe, 2 pç"] = {
453715,
},
["Ladino, Subterfúgio, 11.0, Conjunto de Classe, 2 pç"] = {
453716,
},
["Ladino, Subterfúgio, 11.0, Conjunto de Classe, 4 pç"] = {
453717,
},
["Ladino, Fora da Lei, 11.0, Conjunto de Classe, 4 pç"] = {
453718,
},
["Mago, Gelo, 11.0, Conjunto de Classe, 2 pç"] = {
453719,
},
["Mago, Gelo, 11.0, Conjunto de Classe, 4 pç"] = {
453720,
},
["Mago, Fogo, 11.0, Conjunto de Classe, 4 pç"] = {
453721,
},
["Mago, Fogo, 11.0, Conjunto de Classe, 2 pç"] = {
453722,
},
["Mago, Arcano, 11.0, Conjunto de Classe, 2 pç"] = {
453723,
},
["Mago, Arcano, 11.0, Conjunto de Classe, 4 pç"] = {
453724,
},
["Ignição de Fogo Perene"] = {
453734,
},
["Cão Fiel"] = {
453741,
},
["Kit de Vela Ligeira de Paviligeiro"] = {
453759,
},
["Componente do Caos Oculto"] = {
453813,
},
["Geleca"] = {
453913,
},
["Baú de Ornatos do Soberano"] = {
453922,
},
["Cuprum"] = {
453923,
},
["Traje do Rei Esqueleto"] = {
453930,
},
["Traje do Lorde Dourado"] = {
453961,
},
["Traje de Aristocrata Sanguíneo"] = {
453966,
},
["Administração de Poção"] = {
453985,
},
["Refeição Substancial"] = {
1233738,
1233739,
1233740,
1233741,
1233742,
1233743,
1233744,
1233745,
1233746,
1233747,
1233748,
1233749,
1233750,
1233751,
1233752,
1233753,
1233754,
1233755,
1233756,
1233757,
1233758,
1233759,
1233760,
1233761,
1233762,
1233763,
1233764,
1233765,
1233766,
1233767,
1233768,
},
["Tubulação do Encanador Terrano"] = {
454291,
},
["Apito de Grande Felino"] = {
454320,
},
["Encanto da Chama"] = {
454349,
},
["Concluir Recargas de Engenharia"] = {
454387,
},
["Picareta Amaldiçoada"] = {
454396,
461368,
},
["Criar para Mão"] = {
469459,
},
["Criar para Cabeça"] = {
469458,
},
["Criar para Pernas"] = {
469457,
},
["Criar para Ombros"] = {
469456,
},
["Criar para Cintura"] = {
469455,
},
["Criar para Pulsos"] = {
469454,
},
["Demon Hunter Havoc 11.0 Class Set 2pc"] = {
454616,
},
["Demon Hunter Havoc 11.0 Class Set 4pc"] = {
454626,
},
["Pelino Tocado pelos Astros"] = {
454682,
},
["Saco de Ouro Tilintante"] = {
454738,
1282128,
},
["Elevação Mental"] = {
454798,
},
["Portador da Chama Tremeluzente"] = {
454799,
},
["Bolsa de Engenharia"] = {
454801,
},
["Bolsa de Alquimia"] = {
454802,
},
["Bolsa de Joalheria"] = {
454803,
},
["Bolsa de Mineração"] = {
454804,
},
["Shaman Enhancement 11.0 Class Set 2pc"] = {
454838,
},
["Druid Feral 11.0 Class Set 4pc"] = {
454839,
},
["Can See Smuggler Treasure [DNT]"] = {
454854,
},
["[DNT] Kill Credit 02"] = {
454892,
},
["[DNT] Kill Credit 01"] = {
454893,
},
["[DNT] Kill Credit 03"] = {
454894,
},
["Roda de Fiar da Vandateia"] = {
454947,
},
["Picareta do Competidor Algari"] = {
454997,
},
["Adaga do Competidor Algari"] = {
454998,
},
["Cetro do Competidor Algari"] = {
454999,
},
["Escudo do Competidor Algari"] = {
455000,
},
["Machado do Competidor Algari"] = {
455001,
},
["Espeto do Competidor Algari"] = {
455002,
},
["Montante do Competidor Algari"] = {
455003,
},
["Espada do Competidor Algari"] = {
455004,
},
["Rifle do Competidor Algari"] = {
455005,
},
["Lâmpada do Competidor Algari"] = {
455006,
},
["Pilar do Competidor Algari"] = {
455007,
},
["Cajado do Competidor Algari"] = {
455008,
},
["Começar Trabalho"] = {
460922,
1224372,
},
["Sorvedor Mental"] = {
455184,
},
["Aglomerar"] = {
455256,
},
["Dádiva da Chama Pura"] = {
455272,
},
["Constructo Antigo"] = {
455291,
},
["Simbiose"] = {
455392,
463232,
463610,
},
["Vela Minguante do Espeleologista"] = {
455419,
},
["Músculo Eviscerado com Requinte"] = {
455424,
},
["Isca de Kobyss Ilusiva"] = {
455426,
},
["Insígnia de Arathor Rutilante"] = {
455432,
},
["Confidente de Vela"] = {
455435,
},
["Núcleo de Supertraje Instável"] = {
455436,
},
["Marca da Luz Drenante"] = {
455446,
},
["Passo do Pavio da Pegadinha do Paviligeiro"] = {
455451,
},
["Emblema do Criassombras Kaheti"] = {
455452,
455467,
},
["Vela Atroz Fétida"] = {
455472,
},
["Presa Removível"] = {
455484,
},
["Coleção de Livros Arathi"] = {
455494,
},
["Incensário Brilhodouro"] = {
455500,
},
["A Algibeira Rompida"] = {
455548,
},
["Chapéu Brilhabrilha"] = {
455632,
},
["Prof Gear Skill Bonus (DNT)"] = {
455688,
455689,
455690,
455691,
455692,
455693,
455694,
455695,
455696,
455697,
455698,
455699,
455700,
455701,
455702,
455703,
455706,
455707,
455708,
455709,
455710,
455711,
455712,
455713,
455714,
455715,
455716,
455718,
455719,
455720,
455721,
455722,
455723,
455724,
455725,
455726,
455727,
455728,
455729,
455730,
455731,
455732,
455733,
455734,
455735,
455736,
455737,
455738,
455739,
455740,
455741,
455742,
455743,
455744,
455745,
455746,
455747,
455748,
455749,
455750,
455751,
455752,
455753,
455754,
455756,
455757,
455759,
455760,
455762,
455763,
455764,
455766,
455767,
455768,
455769,
455770,
455771,
455772,
455773,
455775,
455776,
455778,
455779,
455780,
455781,
455782,
455783,
455784,
455785,
455786,
455787,
455789,
455791,
1234137,
1234138,
1234139,
1234140,
1234141,
1234142,
1234143,
1234144,
1234145,
1234146,
1234147,
1234148,
1234149,
1234150,
1234151,
1234152,
1234153,
1234154,
1234155,
1234156,
1234157,
1234158,
1234159,
1234160,
1234161,
1234162,
1234163,
1234164,
1234165,
1234166,
1234167,
1234168,
1234169,
1234170,
1234171,
1234172,
1234173,
1234174,
1234175,
1234176,
1234177,
1234178,
1234179,
1234180,
1234181,
1234182,
1234183,
1234184,
1234185,
1234186,
1234187,
1234188,
1237933,
1237934,
1237935,
},
["Dragonas da Luz"] = {
455818,
},
["Impedimento do Ceifador"] = {
455819,
},
["Linha de Tecelã Algari"] = {
455829,
},
["Tempestário Voltaico"] = {
455887,
},
["Carta de Negraluna Encrostada"] = {
456068,
},
["Nível de Pesca"] = {
456078,
1258847,
1258989,
1269417,
1290196,
},
["Tradução Polimórfica: Nerubiana"] = {
456122,
},
["Fio Buscador Algari"] = {
456126,
},
["Fio Pescador Algari"] = {
456127,
},
["Isquinha Habilidosa"] = {
456156,
1303623,
},
["Isca Sangrenta"] = {
456157,
458864,
},
["Maldição do Peixe-carniçal"] = {
456216,
},
["Jogar Peixe-carniçal"] = {
456408,
},
["Ampola Torpe de Bile Kaheti"] = {
456431,
},
["Ovo Marcado com Ácido"] = {
456501,
},
["Ovo Deformado"] = {
456502,
},
["Ovo Tremelicante"] = {
456503,
},
["Ovo Torpe"] = {
456504,
},
["Deleite de Píleo"] = {
456572,
},
["Golada Proteica"] = {
456576,
},
["Isquinha Perceptiva"] = {
456586,
1303624,
},
["Isca Real"] = {
456587,
},
["Tesouro de Cascudo"] = {
456592,
},
["Sussurros das Profundezas"] = {
458863,
},
["Bênção de Barbadouro"] = {
456596,
},
["Visão Etérea"] = {
456739,
},
["Borrifo!"] = {
1215906,
},
["Galhardete da Lenda Forjada"] = {
456798,
},
["Bandeira da Vitória Forjada"] = {
457156,
},
["Mordiscantes Picantes Substanciais"] = {
457401,
},
["Filé Caramelizado com Gengibre Substancial"] = {
457402,
},
["Velho Lobo do Mar Substancial"] = {
457403,
},
["Bolinho de Barbatana Substancial"] = {
457404,
},
["Sopa Adocicada Picante Substancial"] = {
457405,
},
["Peixe com Fritas Substancial"] = {
457406,
},
["Frutos do Mar Assados com Sal Substanciais"] = {
457407,
},
["Lombos Marinados Substanciais"] = {
457408,
},
["Assado de Mel Escaldante Substancial"] = {
457409,
},
["Pimentões da Caverna Recheados Substanciais"] = {
457410,
},
["Delícia do Pescador Substancial"] = {
457411,
},
["Costelas Pegajosas Substanciais"] = {
457412,
},
["Carne com Batata Substancial"] = {
457413,
},
["Almôndegas Agridoces Substanciais"] = {
457414,
},
["Carne-seca Crepuscular Tenra Substancial"] = {
457415,
},
["Peixe com Batatas Substancial"] = {
457416,
},
["Risoto de Micoflorescência Substancial"] = {
457417,
},
["Refeição Grau 1 Substancial"] = {
457418,
},
["Refeição Grau 2 Substancial"] = {
457419,
},
["Indumentária: Ornato Radiante do Senhor da Pilhagem"] = {
457435,
},
["Refeição Grau 4.2 Substancial"] = {
457482,
},
["Caravaneiro de Serra Gris"] = {
457485,
},
["Sopa de Entulho Substancial"] = {
457487,
},
["Asas do Lamento Estilhaçado"] = {
457489,
},
["Jarro de Picles"] = {
457509,
},
["Palitinhos de Peixe Ardentes Substanciais"] = {
457528,
},
["Revelação Arcaica"] = {
457577,
},
["[DNT] Check Remove Extra Tunic"] = {
457632,
},
["Crocolisco Dourado do Senhor da Pilhagem"] = {
457650,
},
["Crocolisco Radiante do Barrileiro"] = {
457654,
},
["Crocolisco da Meia-noite do Senhor da Pilhagem"] = {
457656,
},
["Crocolisco Desgastado do Senhor da Pilhagem"] = {
457659,
},
["Insígnia de Zelote Sureki"] = {
457683,
},
["Claudius"] = {
457689,
},
["[DNT] Debug Profession Stats"] = {
457732,
},
["Ampola de Lampejo Caseira"] = {
457733,
},
["Bolsa Irrequieta do Enxame"] = {
457737,
},
["Bomba de Fusão Elemental"] = {
457757,
},
["Suprimentos de Batalha Portáteis"] = {
457800,
},
["Selo do Pacto Envenenado"] = {
457815,
457918,
},
["Pináculo Laçaventos Portátil"] = {
457916,
},
["Estação de Recuperação Portátil"] = {
457926,
},
["Carretel de Fio Eterno Menor"] = {
457983,
},
["Carretel de Fio Eterno Inferior"] = {
457984,
},
["Carretel de Fio Eterno Maior"] = {
457986,
},
["Elixir Nublacuca Semi-Deluxe"] = {
458049,
},
["Feromônios do Quadrado Sedoso"] = {
458132,
},
["Ferofuga"] = {
458140,
},
["Influência do Vizir"] = {
458146,
},
["Cataplasma de Polimorfia"] = {
458155,
},
["Disfarce da Fiandeira"] = {
458164,
},
["Removedor de Teias de Dahn Peçonhento"] = {
458171,
},
["Percepção do General"] = {
458174,
},
["Conhecimento de General"] = {
458175,
},
["Feromônio da Rainha"] = {
458178,
},
["Mapa de Boatos: Espionagem"] = {
458179,
},
["Coleira de Teia"] = {
458182,
},
["Mapa do Tesouro: Estoque de Fofocandeiro"] = {
458186,
},
["Mapa de Boatos: Recompensas"] = {
458187,
},
["Mapa do Tesouro: Memorial Abandonado"] = {
458188,
},
["Mapa de Boatos: Disrupção"] = {
458189,
},
["Mapa do Tesouro: Escavação Kaheti"] = {
458190,
},
["Traje de Meca de Diamante"] = {
458335,
},
["Retalhar!"] = {
458424,
},
["Looted Treasure (DNT)"] = {
458427,
472947,
472971,
472972,
1231246,
1232211,
1235217,
},
["Reencadernando"] = {
458507,
},
["Pedra Catalisadora Nerubiana Luminosa"] = {
458517,
},
["Bolsa de Reagentes do Imersor"] = {
458612,
},
["Bolsa de Cristais de Ressonância do Imersor"] = {
458613,
},
["Bolsa de Ouro do Imersor"] = {
458614,
},
["Embaralhador Sônico"] = {
458645,
},
["Disfarce da Empreendimentos S.A."] = {
458737,
},
["Fazer Nublacuca Deluxe"] = {
458811,
},
["Elixir Nublacuca Infinito"] = {
458812,
},
["Marca do Torneio"] = {
458859,
},
["Mochila Voadora na Caixa"] = {
458865,
},
["Ferramenta Aprimorada Garraférrea"] = {
458929,
458930,
458931,
},
["Arma Afiada Garraférrea"] = {
458932,
458933,
458934,
},
["Arma Balanceada Garraférrea"] = {
458935,
458936,
458937,
},
["Indumentária: Golem Colheiteiro Roto"] = {
458981,
},
["Indumentária: Golem Colheiteiro Remendado"] = {
459021,
},
["Indumentária: Golem Colheiteiro Encardido"] = {
459081,
},
["Indumentária: Golem Colheiteiro Surrado"] = {
459082,
},
["Acrescentar Afixo de Pedra-chave: Concentrada"] = {
459174,
},
["Acrescentar Afixo de Pedra-chave: Espinhosa"] = {
459175,
},
["Acrescentar Afixo de Pedra-chave: Imprudente"] = {
459176,
},
["Acrescentar Afixo de Pedra-chave: Harmonizada"] = {
459177,
},
["Tecegemas Nerubiano"] = {
459187,
},
["Mão de Reshkigaal"] = {
459193,
},
["Revestimento de Cera Reforçada"] = {
459206,
},
["Hologema Parcialmente Carregada"] = {
459211,
},
["Pergaminho de Impulso"] = {
459222,
},
["Mortalha do Infiltrador"] = {
459531,
},
["Gancho Automático de Borraquilha"] = {
459577,
},
["Cinzas de Al'Ar Douradas"] = {
459784,
},
["Adicionar Página"] = {
459857,
},
["Pé-na-Tábua G-99"] = {
460013,
},
["Galhardete da Lenda Desvinculada"] = {
460082,
},
["Galhardete do Estrategista Desvinculado"] = {
460083,
},
["Pela Horda"] = {
1277849,
},
["Presas de Mannoroth"] = {
460105,
},
["[DNT] Debt Marker Collected"] = {
460121,
},
["Cerita de Luz"] = {
460239,
},
["Looted Priceless Pumpkin (DNT)"] = {
460309,
},
["Examinar Protótipo"] = {
460969,
},
["Distorção Temporal Potencializada"] = {
461202,
},
["Indumentária: Traje da Nêmesis Eterno"] = {
461365,
},
["Indumentária: Armadura do Julgamento Eterna"] = {
461366,
},
["Indumentária: Armadura Dentessangue Eterna"] = {
461367,
},
["Indumentária: Equipamento de Batalha da Ira Eterno"] = {
461369,
},
["Indumentária: Equipamento de Batalha do Acólito Celestial Eterno"] = {
461370,
},
["Indumentária: Armadura Eterna do Guardião da Terra"] = {
461371,
},
["Indumentária: Armadura Eterna do Espreita-dragão"] = {
461372,
},
["Indumentária: Armadura das Dez Tempestades Eterna"] = {
461374,
},
["Indumentária: Vestimenta da Transcendência Eterna"] = {
461375,
},
["Indumentária: Paramentos do Vento Etéreo Eternos"] = {
461376,
},
["Indumentária: Armadura Tempesfúria Eterna"] = {
461377,
},
["Indumentária: Armadura Eterna do Espreitador Etéreo"] = {
461378,
},
["Indumentária: Armadura Eterna do Cavalgante Pálido"] = {
461379,
},
["Panfleto Anti-Gallywix"] = {
461431,
},
["Objeto Comprado"] = {
461462,
},
["Prece de Nola"] = {
461481,
},
["Encolhido!"] = {
461800,
},
["Dar Nublacuca Deluxe"] = {
461823,
},
["Rocha Alegre"] = {
462052,
},
["Vela Brilhassol"] = {
462056,
},
["Vela Queima-inseto"] = {
462120,
},
["Mapa de Patrulha das Ilhas do Dragão"] = {
462136,
},
["Isca de Lampirídeos"] = {
462145,
},
["Usar Pedra de Vida"] = {
462156,
},
["Semblante Terrível"] = {
462158,
},
["Pedra Lodosa"] = {
462169,
},
["Melhor Amigo"] = {
462172,
},
["Sushi Especial Substancial"] = {
462211,
},
["Banquete Substancial do Dia Divino"] = {
462212,
},
["Banquete Substancial do Baile de Máscaras da Meia-noite"] = {
462213,
},
["Aro de Circe"] = {
462342,
1215495,
},
["Magma Vivo"] = {
469762,
},
["Poção de Compreensão de Ratos"] = {
462407,
},
["Baú de Suprimentos do Rato de Porão"] = {
462442,
},
["Citrino da Rainha de Guerra Urrante"] = {
462526,
},
["Citrino do Leviatã do Leito Marinho"] = {
462527,
},
["Citrino do Capitão Lendário"] = {
462528,
},
["Citrino Consagrado do Navegante"] = {
462530,
},
["Citrino Bárdico do Salgadão"] = {
462531,
},
["Citrino do Urdidor da Tempestade"] = {
462532,
},
["Citrino Rúnico do Cantavento"] = {
462534,
},
["Citrino Rúnico do Habitante das Profundezas"] = {
462535,
},
["Citrino Rúnico do Traztormenta"] = {
462536,
},
["Citrino do Feitor do Mar do Fundo"] = {
462538,
},
["Citrino do Marinheiro da Borrasca"] = {
462539,
},
["Citrino Estalante do Senhor do Trovão"] = {
462540,
},
["Óculos Aracnofílicos"] = {
462576,
},
["[DNT] Generic Dummy: Show Quest Item in Quest Frame"] = {
462610,
471084,
},
["Contatando o Paviozinho"] = {
462683,
},
["Pedra e Rocha"] = {
462924,
},
["Julgamento da Luz Ardente"] = {
462768,
},
["Aracnoforma"] = {
462934,
},
["Gizmo, o Puro"] = {
462942,
},
["Grrloc Gigante"] = {
463025,
},
["Parrlok"] = {
463079,
},
["Tormenta Chama Fria"] = {
463133,
},
["Gummi"] = {
463148,
},
["Sepultando"] = {
463196,
},
["Agitobô 9000"] = {
463242,
},
["Relaxobô 9000"] = {
463251,
},
["Vitalidade Dúbia"] = {
463329,
},
["Fio Cortado da Mestre Espiã"] = {
463493,
},
["Fio Cortado do Senhor da Cripta"] = {
463497,
},
["Fio Cortado do Executor"] = {
463498,
},
["Revivificador de Rocha"] = {
1216891,
},
["Pedra de Regresso dos Fios Notórios"] = {
463481,
},
["Mesa de Profissão do Covil da Fiandeira"] = {
463510,
},
["Mapa de Rumor"] = {
463513,
},
["Pacote do Mapa de Rumor"] = {
463514,
},
["Mapa do Tesouro do Pacto"] = {
463516,
},
["Pacote de Mapa do Tesouro"] = {
463517,
},
["<DNT> Flag Tracking Quest"] = {
463559,
},
["[DNT] Flag"] = {
1269781,
1282290,
},
["Óculos de Visão de Estrelas"] = {
463749,
},
["[DNT][DNT] Rep with Meerah"] = {
464067,
464070,
464071,
},
["Relíquia de Conexões de Cristal"] = {
464106,
},
["Posicionar Sentinela"] = {
464277,
},
["Arsenal: Brasões do Reino"] = {
464296,
},
["Urso de Saudações Harmoniosas"] = {
464443,
},
["Incenso Espiritual"] = {
464634,
},
["[DNT][DNT] Destroy Small Bag and Make Beans"] = {
464764,
},
["[DNT][DNT] Destroy Medium Bag and Make Beans"] = {
464766,
},
["[DNT][DNT] Destroy Large Bag and Make Beans"] = {
464767,
},
["Fortalecer Aro de Circe"] = {
464797,
},
["Brrrgl"] = {
464798,
},
["Guelr'el"] = {
464808,
},
["Gallygrana Polida"] = {
464833,
},
["Gallygrana Enferrujada"] = {
464834,
},
["Gallygrana Dourada"] = {
464835,
},
["Gallygrana Engraxada"] = {
464836,
},
["Gallygrana Ensanguentada"] = {
464837,
},
["DNT Fishing Lure Dummy"] = {
464862,
},
["Ampliador Neural"] = {
464886,
},
["Câmera de Documentador"] = {
465005,
468060,
474056,
1221223,
},
["Barganha de Xal'atath: Devorar"] = {
465051,
},
["Atirar Artefato Encolhedor"] = {
470320,
1221355,
},
["Brutossauro Dourado do Comerciante"] = {
465235,
},
["Aspirador de Ânima"] = {
465340,
1221228,
},
["Jogar Fora"] = {
465406,
},
["Arsenal: Brasões Dourados do Reino"] = {
465518,
},
["Título da Celebração Bronze: Trilheiro da Serra Gris"] = {
465629,
},
["Título da Celebração Bronze: Sobrevivente das Terras Pestilentas"] = {
465630,
},
["Biju da Blizzard"] = {
465642,
},
["Balões de Aniversário"] = {
465643,
},
["Balão Azul-claro"] = {
465644,
},
["Balão Azul-escuro"] = {
465645,
},
["Balão Dourado"] = {
465646,
},
["Instrumento de Captura"] = {
465697,
},
["Anel de Teste"] = {
465714,
},
["Fantasia de \"Dogue-saron\""] = {
465854,
},
["Chama do Artista Arathi"] = {
465887,
},
["Rosnadora Couraçada Carmesim"] = {
465999,
},
["Nhocpactador de Sombrafuso"] = {
466000,
},
["Esmaga-ossos de Aguanegra"] = {
466001,
},
["Rosnadora Couraçada Violeta"] = {
466002,
},
["Flarendo, o Furioso"] = {
466011,
},
["Falha do Tambor Trovejante"] = {
466012,
},
["Foguete de Entrega Ocre"] = {
466013,
},
["Fornecedor de Bondebico"] = {
466014,
},
["Especial do Fineza"] = {
466016,
},
["Investigador de Inovação"] = {
466017,
},
["Demolidor de Sombrafuso"] = {
466018,
},
["Retalhador de Aguanegra Deluxe V2"] = {
466019,
},
["Goblin da S.U.C.A.T.A. Personalizado"] = {
466020,
},
["Retalhador Goblínico Violeta"] = {
466021,
},
["Gerente da Empreendimentos S.A."] = {
466022,
},
["Defensor de Ativos"] = {
466023,
},
["Bombardeiro de Borraquilha"] = {
466024,
},
["Manipulador de Margem"] = {
466025,
},
["Máquina Voadora do Gazilionário Goblin Recondicionada"] = {
466026,
},
["Vigilante de Sombrafuso"] = {
466027,
},
["Máquina Voadora Verde Matadora"] = {
466028,
},
["Aerogoblin do Imersor"] = {
466133,
},
["Morcevil do Gladiador Precioso"] = {
466144,
},
["Enguia Elétrica Cruel"] = {
466145,
466146,
},
["Vudazul"] = {
466179,
},
["Ruininho"] = {
466575,
},
["Kazinho"] = {
466576,
},
["Apito dos Boxes da Vexie"] = {
466646,
},
["Robô de Boxes Geringo"] = {
466652,
},
["Campo de Sucata 9001"] = {
466671,
},
["Castelo de Cartas"] = {
466680,
466681,
},
["Traje-bomba Cromobustível"] = {
466693,
466810,
},
["Carregar Eco"] = {
466700,
},
["Indumentária: Almofre da Meia-noite do Predador"] = {
466766,
},
["Indumentária: Almofre Lazúli do Predador"] = {
466775,
},
["Indumentária: Almofre Sépia do Predador"] = {
466776,
},
["Indumentária: Almofre Gramado do Predador"] = {
466777,
},
["Indumentária: Almofre Nublado do Predador"] = {
466778,
},
["Indumentária: Almofre Profundo do Predador"] = {
466779,
},
["Indumentária: Almofre Camuflado do Predador"] = {
466781,
},
["Indumentária: Almofre Atijolado do Predador"] = {
466782,
},
["Indumentária: Almofre Vivaz do Predador"] = {
466783,
},
["Indumentária: Almofre Desvanecido do Predador"] = {
466784,
},
["Indumentária: Almofre Gélido do Predador"] = {
466785,
},
["Indumentária: Almofre Rosa do Predador"] = {
466786,
},
["Indumentária: Almofre Cenoura do Predador"] = {
466787,
},
["Indumentária: Almofre Róseo do Predador"] = {
466789,
},
["Indumentária: Almofre Ameixa do Predador"] = {
466790,
},
["Indumentária: Almofre Carmesim do Predador"] = {
466791,
},
["Indumentária: Almofre Violeta do Predador"] = {
466792,
},
["Indumentária: Almofre Aquático do Predador"] = {
466793,
},
["Indumentária: Almofre Nevado do Predador"] = {
466796,
},
["Indumentária: Almofre Ensolarado do Predador"] = {
466797,
},
["Grifo Forjado no Caos"] = {
466811,
},
["Hipogrifo Forjado no Caos"] = {
466812,
},
["Terrorasa Forjado no Caos"] = {
466838,
},
["Mantícora Forjada no Caos"] = {
466845,
},
["Acrescentar Afixo de Pedra-chave: Barganha de Xal'atath: Ascendente"] = {
466873,
},
["Acrescentar Afixo de Pedra-chave: Barganha de Xal'atath: Distorcido pelo Caos"] = {
466874,
},
["Acrescentar Afixo de Pedra-chave: Barganha de Xal'atath: Oblívio"] = {
466875,
},
["Acrescentar Afixo de Pedra-chave: Barganha de Xal'atath: Devorar"] = {
466876,
},
["Acrescentar Afixo de Pedra-chave: Astúcia de Xal'atath"] = {
466877,
},
["Acrescentar Afixo de Pedra-chave: Perigo do Desafiante"] = {
466879,
},
["Teleportador de Emergência"] = {
466946,
},
["Launch Quest [DNT] NOT USED"] = {
466996,
},
["Radar S4qu3"] = {
468187,
},
["Mecanismo de Foguete a Biocombustível"] = {
1214882,
},
["Título da Celebração Bronze: Entusiasta do Classic"] = {
467151,
},
["Título da Celebração Bronze: Entusiasta de Terralém"] = {
467152,
},
["Título da Celebração Bronze: Entusiasta de Nortúndria"] = {
467153,
},
["Título da Celebração Bronze: Entusiasta do Cataclismo"] = {
467154,
},
["Título da Celebração Bronze: Entusiasta de Pandária"] = {
467155,
},
["Título da Celebração Bronze: Entusiasta de Draenor"] = {
467156,
},
["Título da Celebração Bronze: Entusiasta das Ilhas Partidas"] = {
467157,
},
["Título da Celebração Bronze: Entusiasta de Zandalar"] = {
467158,
},
["Título da Celebração Bronze: Entusiasta de Kul Tiraz"] = {
467159,
},
["Título da Celebração Bronze: Entusiasta das Terras Sombrias"] = {
467160,
},
["Título da Celebração Bronze: Entusiasta das Ilhas do Dragão"] = {
467161,
},
["Dr. Levante"] = {
467250,
},
["Vitória Explosiva"] = {
467285,
},
["Mochila a Jato Experimental"] = {
469820,
},
["Use a Invenção!"] = {
467300,
},
["Rastrear o Sinal"] = {
467406,
},
["Evocar Imersobô 7001"] = {
467470,
},
["Dr. Mirabela"] = {
467469,
467485,
},
["Dobrar a Aposta"] = {
467635,
},
["Indumentária: Armadura de Tecido do Aspirante Carmesim"] = {
467668,
},
["Indumentária: Armadura de Couro do Aspirante Carmesim"] = {
467669,
},
["Indumentária: Armadura de Malha do Aspirante Carmesim"] = {
467670,
},
["Indumentária: Armadura de Placa do Aspirante Carmesim"] = {
467671,
},
["Indumentária: Armadura de Cavaleiro da Morte do Gladiador Carmesim"] = {
467672,
},
["Indumentária: Armadura de Caçador de Demônios do Gladiador Carmesim"] = {
467673,
},
["Indumentária: Armadura de Druida do Gladiador Carmesim"] = {
467674,
},
["Indumentária: Armadura de Conjurante do Gladiador Carmesim"] = {
467675,
},
["Indumentária: Armadura de Caçador do Gladiador Carmesim"] = {
467676,
},
["Indumentária: Armadura de Mago do Gladiador Carmesim"] = {
467677,
},
["Indumentária: Armadura de Monge do Gladiador Carmesim"] = {
467678,
},
["Indumentária: Armadura de Paladino do Gladiador Carmesim"] = {
467679,
},
["Indumentária: Armadura de Sacerdote do Gladiador Carmesim"] = {
467680,
},
["Indumentária: Armadura de Ladino do Gladiador Carmesim"] = {
467681,
},
["Indumentária: Armadura de Xamã do Gladiador Carmesim"] = {
467682,
},
["Indumentária: Armadura de Bruxo do Gladiador Carmesim"] = {
467683,
},
["Indumentária: Armadura de Guerreiro do Gladiador Carmesim"] = {
467684,
},
["Indumentária de Elite: Armadura de Cavaleiro da Morte do Gladiador Carmesim"] = {
467685,
},
["Indumentária de Elite: Armadura de Caçador de Demônios do Gladiador Carmesim"] = {
467686,
},
["Indumentária de Elite: Armadura de Druida do Gladiador Carmesim"] = {
467687,
},
["Indumentária de Elite: Armadura de Conjurante do Gladiador Carmesim"] = {
467688,
},
["Indumentária de Elite: Armadura de Caçador do Gladiador Carmesim"] = {
467689,
},
["Indumentária de Elite: Armadura de Mago do Gladiador Carmesim"] = {
467690,
},
["Indumentária de Elite: Armadura de Monge do Gladiador Carmesim"] = {
467691,
},
["Indumentária de Elite: Armadura de Paladino do Gladiador Carmesim"] = {
467692,
},
["Indumentária de Elite: Armadura de Sacerdote do Gladiador Carmesim"] = {
467693,
},
["Indumentária de Elite: Armadura de Ladino do Gladiador Carmesim"] = {
467694,
},
["Indumentária de Elite: Armadura de Xamã do Gladiador Carmesim"] = {
467695,
},
["Indumentária de Elite: Armadura de Bruxo do Gladiador Carmesim"] = {
467696,
},
["Indumentária de Elite: Armadura de Guerreiro do Gladiador Carmesim"] = {
467697,
},
["Arsenal: Armas do Aspirante Carmesim"] = {
467698,
},
["Arsenal: Armas do Gladiador Carmesim"] = {
467699,
},
["Arsenal de Elite: Armas do Gladiador Carmesim"] = {
467700,
},
["Lanterna do Vraikal Desgarrado"] = {
467767,
},
["Soqueira Incandescente do Capo"] = {
467774,
},
["Definir Mapa da Pedra-chave: Operação: Comporta"] = {
467808,
},
["Indumentária: Armadura de Tecido do Aspirante Obsidiano"] = {
467943,
},
["Indumentária: Armadura de Couro do Aspirante Obsidiano"] = {
467944,
},
["Indumentária: Armadura de Malha do Aspirante Obsidiano"] = {
467945,
},
["Indumentária: Armadura de Placa do Aspirante Obsidiano"] = {
467946,
},
["Indumentária: Armadura de Cavaleiro da Morte do Gladiador Obsidiano"] = {
467947,
},
["Indumentária: Armadura de Caçador de Demônios do Gladiador Obsidiano"] = {
467948,
},
["Indumentária: Armadura de Druida do Gladiador Obsidiano"] = {
467949,
},
["Indumentária: Armadura de Conjurante do Gladiador Obsidiano"] = {
467950,
},
["Indumentária: Armadura de Caçador do Gladiador Obsidiano"] = {
467951,
},
["Indumentária: Armadura de Mago do Gladiador Obsidiano"] = {
467952,
},
["Indumentária: Armadura de Monge do Gladiador Obsidiano"] = {
467953,
},
["Indumentária: Armadura de Paladino do Gladiador Obsidiano"] = {
467954,
},
["Indumentária: Armadura de Sacerdote do Gladiador Obsidiano"] = {
467955,
},
["Indumentária: Armadura de Ladino do Gladiador Obsidiano"] = {
467956,
},
["Indumentária: Armadura de Xamã do Gladiador Obsidiano"] = {
467957,
},
["Indumentária: Armadura de Bruxo do Gladiador Obsidiano"] = {
467958,
},
["Indumentária: Armadura de Guerreiro do Gladiador Obsidiano"] = {
467959,
},
["Indumentária de Elite: Armadura de Cavaleiro da Morte do Gladiador Obsidiano"] = {
467960,
},
["Indumentária de Elite: Armadura de Caçador de Demônios do Gladiador Obsidiano"] = {
467961,
},
["Indumentária de Elite: Armadura de Druida do Gladiador Obsidiano"] = {
467962,
},
["Indumentária de Elite: Armadura de Conjurante do Gladiador Obsidiano"] = {
467963,
},
["Indumentária de Elite: Armadura de Caçador do Gladiador Obsidiano"] = {
467964,
},
["Indumentária de Elite: Armadura de Mago do Gladiador Obsidiano"] = {
467965,
},
["Indumentária de Elite: Armadura de Monge do Gladiador Obsidiano"] = {
467966,
},
["Indumentária de Elite: Armadura de Paladino do Gladiador Obsidiano"] = {
467967,
},
["Indumentária de Elite: Armadura de Sacerdote do Gladiador Obsidiano"] = {
467968,
},
["Indumentária de Elite: Armadura de Ladino do Gladiador Obsidiano"] = {
467969,
},
["Indumentária de Elite: Armadura de Xamã do Gladiador Obsidiano"] = {
467970,
},
["Indumentária de Elite: Armadura de Bruxo do Gladiador Obsidiano"] = {
467971,
},
["Indumentária de Elite: Armadura de Guerreiro do Gladiador Obsidiano"] = {
467972,
},
["Arsenal: Armas do Gladiador Obsidiano"] = {
467973,
467974,
},
["Disfarce de Gângster da Inframina"] = {
467987,
},
["Arsenal de Elite: Armas do Gladiador Obsidiano"] = {
468006,
},
["Míssil Amarrado nas Costas"] = {
468016,
},
["Runa Tempestuosa do Lança-runa"] = {
468033,
},
["Orbe do Singramares Ondanegra"] = {
468034,
},
["Caveira de Pirata Amaldiçoado"] = {
468035,
},
["Algibeira Triunfante de Brasões da Inframina Entalhados"] = {
468040,
},
["Pacote Comemorativo de Brasões da Inframina Rúnicos"] = {
468045,
},
["Arpéu Goblínico"] = {
468063,
},
["Mecaímã da Lixomestra"] = {
468068,
},
["Indumentária: Armadura de Tecido do Aspirante Verdejante"] = {
468085,
},
["Indumentária: Armadura de Couro do Aspirante Verdejante"] = {
468086,
},
["Indumentária: Armadura de Malha do Aspirante Verdejante"] = {
468087,
},
["Indumentária: Armadura de Placa do Aspirante Verdejante"] = {
468088,
},
["Indumentária: Armadura de Cavaleiro da Morte do Gladiador Verdejante"] = {
468089,
},
["Indumentária: Armadura de Caçador de Demônios do Gladiador Verdejante"] = {
468090,
},
["Indumentária: Armadura de Druida do Gladiador Verdejante"] = {
468091,
},
["Indumentária: Armadura de Conjurante do Gladiador Verdejante"] = {
468092,
},
["Indumentária: Armadura de Caçador do Gladiador Verdejante"] = {
468093,
},
["Indumentária: Armadura de Mago do Gladiador Verdejante"] = {
468094,
},
["Indumentária: Armadura de Monge do Gladiador Verdejante"] = {
468095,
},
["Indumentária: Armadura de Paladino do Gladiador Verdejante"] = {
468096,
},
["Indumentária: Armadura de Sacerdote do Gladiador Verdejante"] = {
468097,
},
["Indumentária: Armadura de Ladino do Gladiador Verdejante"] = {
468098,
},
["Indumentária: Armadura de Xamã do Gladiador Verdejante"] = {
468099,
},
["Indumentária: Armadura de Bruxo do Gladiador Verdejante"] = {
468100,
},
["Indumentária: Armadura de Guerreiro do Gladiador Verdejante"] = {
468101,
},
["Indumentária de Elite: Armadura de Cavaleiro da Morte do Gladiador Verdejante"] = {
468102,
},
["Indumentária de Elite: Armadura de Caçador de Demônios do Gladiador Verdejante"] = {
468103,
},
["Indumentária de Elite: Armadura de Druida do Gladiador Verdejante"] = {
468104,
},
["Indumentária de Elite: Armadura de Conjurante do Gladiador Verdejante"] = {
468105,
},
["Indumentária de Elite: Armadura de Caçador do Gladiador Verdejante"] = {
468106,
},
["Indumentária de Elite: Armadura de Mago do Gladiador Verdejante"] = {
468107,
},
["Indumentária de Elite: Armadura de Monge do Gladiador Verdejante"] = {
468108,
},
["Indumentária de Elite: Armadura de Paladino do Gladiador Verdejante"] = {
468109,
},
["Indumentária de Elite: Armadura de Sacerdote do Gladiador Verdejante"] = {
468110,
},
["Indumentária de Elite: Armadura de Ladino do Gladiador Verdejante"] = {
468111,
},
["Indumentária de Elite: Armadura de Xamã do Gladiador Verdejante"] = {
468112,
},
["Indumentária de Elite: Armadura de Bruxo do Gladiador Verdejante"] = {
468113,
},
["Indumentária de Elite: Armadura de Guerreiro do Gladiador Verdejante"] = {
468114,
},
["Arsenal: Armas do Gladiador Verdejante"] = {
468115,
468116,
},
["Arsenal de Elite: Armas do Gladiador Verdejante"] = {
468117,
},
["Bolsa de Brasões da Inframina Desgastados"] = {
468148,
},
["Algibeira de Brasões da Inframina Entalhados"] = {
468151,
},
["Pacote de Brasões da Inframina Rúnicos"] = {
468153,
},
["Aglomerado Glorioso de Brasões da Inframina Dourados"] = {
468158,
},
["[DNT] Summon Voidfire"] = {
468178,
},
["Reven"] = {
468186,
},
["Cobra Celeste Lenhosa"] = {
468205,
},
["Cobrinha Celeste Lenhosa"] = {
468228,
},
["Cadeira de Praia Confortável"] = {
468291,
},
["Sifoneira de Karazhan"] = {
468338,
},
["Tapete de Feititrama Encantado"] = {
468353,
},
["Ignição Astral"] = {
468717,
},
["Abrir Baú de Achados e Perdidos"] = {
468732,
},
["Trompa da Ruína do Martelo"] = {
468739,
},
["Virar Sombra"] = {
468827,
},
["Bola Mágica"] = {
473040,
},
["Título da Celebração Bronze: Prospector do Núcleo Derretido"] = {
469046,
},
["Título da Celebração Bronze: Graduado de Karazhan"] = {
469048,
},
["Proteção Luminosa"] = {
469098,
},
["Arremesso da Amostra"] = {
469242,
},
["Cartas"] = {
469256,
},
["Estandarte dos Algari Temperado"] = {
469612,
},
["Estandarte dos Algari Precioso"] = {
469613,
},
["Estandarte dos Algari Desatado"] = {
469614,
},
["Estandarte dos Algari [Série]"] = {
469615,
},
["Estandarte Prestigioso do Campeão Forjado"] = {
469616,
},
["Estandarte Prestigioso do Campeão Precioso"] = {
469617,
},
["Estandarte Prestigioso do Campeão Astral"] = {
469618,
},
["Estandarte Prestigioso do Campeão [Série]"] = {
469619,
},
["Indumentária: Paramentos do Mesmerizador de Gelarra"] = {
469657,
},
["Loriga do Berserker de Jotunheim"] = {
469658,
},
["Loriga da Mortífera Ymarjar"] = {
469659,
},
["Indumentária: Kit do Batedor Brunnhildar"] = {
469660,
},
["Indumentária: Ornamentos do Espreitador Drakkari"] = {
469661,
},
["Indumentária: Vestimenta do Bruxo da Lua Negra"] = {
469663,
},
["Indumentária: Indumentária do Sacerdote Auchenai"] = {
469664,
},
["Indumentária: Indumentária do Anacoreta de Telhamat"] = {
469665,
},
["Indumentária: Equipamento de Batalha do Místico Punho de Pedra"] = {
469666,
},
["Indumentária: Equipamento de Batalha do Reparador Cenariano"] = {
469667,
},
["Coração de Pétror"] = {
469768,
},
["Pela Aliança"] = {
1267100,
},
["Olho de Kezan"] = {
469888,
},
["Caixa de Câmbio de Golem"] = {
469915,
},
["Runa do Chamado de Droga-rel"] = {
469922,
},
["Inimigo de Ferro Derretido"] = {
469933,
},
["Báculo-guia da Sabedoria"] = {
469936,
},
["<DNT> Tier 2 Set"] = {
469958,
},
["Grande Botão Vermelho de Torq"] = {
470042,
470286,
},
["D.A.E."] = {
470055,
},
["Deixar a Tempestade"] = {
470530,
},
["Adaga Calcinante"] = {
470634,
},
["Nublacuca Supremo Deluxe"] = {
470675,
},
["11.0 Renown - Delves - Purchasable Rare Delve Key - Discount 1"] = {
470757,
},
["11.0 Renown - Delves - Purchasable Rare Delve Key - Discount 3"] = {
470758,
},
["11.0 Renown - Delves - Purchasable Rare Delve Key - Discount 2"] = {
470759,
},
["11.0 Renown - Delves - Purchasable Rare Delve Key - 1"] = {
470763,
},
["11.0 Renown - Delves - Purchasable Rare Delve Key - 3"] = {
470764,
},
["11.0 Renown - Delves - Purchasable Rare Delve Key - 2"] = {
470765,
},
["[DNT] Loot Real Eel"] = {
470799,
470802,
},
["Razeshi B."] = {
470914,
},
["Glifo de Familiar Arcano"] = {
470970,
},
["Estabilizador do Biodomo"] = {
470993,
},
["Luz-piloto do Flarendo"] = {
471057,
471142,
},
["Controle Remoto de Trincatraca"] = {
471058,
471059,
},
["Vale Cada Níquel"] = {
471063,
},
["Ascendência Tradicional"] = {
471066,
},
["Gruncho"] = {
471121,
},
["Contrato: Cartéis da Inframina"] = {
471128,
471130,
471131,
471132,
},
["Mega Ímã da Lixomestra"] = {
471211,
471212,
},
["Garrafada do Gallagio"] = {
471213,
471214,
},
["Contaminação Torpe"] = {
471316,
},
["Pacote Preparado do Piloto de Teste"] = {
471383,
},
["Estalachispa"] = {
471479,
},
["Ascendência Energética"] = {
471528,
},
["Abelhudo Oportuno"] = {
471538,
},
["Pote da Marra do Mag"] = {
471548,
},
["Thrayir, os Olhos da Sirena"] = {
471562,
},
["Rádio de Reverb"] = {
471567,
},
["Disfarce de Corretor"] = {
471610,
},
["Combo de Ataques"] = {
471633,
},
["Salva Celestial"] = {
471717,
472390,
472403,
472406,
},
["Ofensivo: Salva Celestial"] = {
471665,
},
["Garragancho"] = {
471696,
},
["Presente Portentoso"] = {
471751,
},
["Indumentária: Armadura de Tecido do Aspirante Forjado"] = {
471764,
},
["Indumentária: Armadura de Couro do Aspirante Forjado"] = {
471765,
},
["Indumentária: Armadura de Malha do Aspirante Forjado"] = {
471766,
},
["Indumentária: Armadura de Placa do Aspirante Forjado"] = {
471767,
},
["Indumentária: Armadura de Cavaleiro da Morte do Gladiador Forjado"] = {
471768,
},
["Indumentária: Armadura de Caçador de Demônios do Gladiador Forjado"] = {
471769,
},
["Indumentária: Armadura de Druida do Gladiador Forjado"] = {
471770,
},
["Indumentária: Armadura de Conjurante do Gladiador Forjado"] = {
471771,
},
["Indumentária: Armadura de Caçador do Gladiador Forjado"] = {
471772,
},
["Indumentária: Armadura de Mago do Gladiador Forjado"] = {
471773,
},
["Indumentária: Armadura de Monge do Gladiador Forjado"] = {
471774,
},
["Indumentária: Armadura de Paladino do Gladiador Forjado"] = {
471775,
},
["Indumentária: Armadura de Sacerdote do Gladiador Forjado"] = {
471776,
},
["Indumentária: Armadura de Ladino do Gladiador Forjado"] = {
471777,
},
["Indumentária: Armadura de Xamã do Gladiador Forjado"] = {
471778,
},
["Indumentária: Armadura de Bruxo do Gladiador Forjado"] = {
471779,
},
["Indumentária: Armadura de Guerreiro do Gladiador Forjado"] = {
471780,
},
["Indumentária: Armadura de Cavaleiro da Morte do Gladiador Forjado de Elite"] = {
471781,
},
["Indumentária: Armadura de Caçador de Demônios do Gladiador Forjado de Elite"] = {
471782,
},
["Indumentária: Armadura de Druida do Gladiador Forjado de Elite"] = {
471783,
},
["Indumentária: Armadura de Conjurante do Gladiador Forjado de Elite"] = {
471784,
},
["Indumentária: Armadura de Caçador do Gladiador Forjado de Elite"] = {
471785,
},
["Indumentária: Armadura de Mago do Gladiador Forjado de Elite"] = {
471786,
},
["Indumentária: Armadura de Monge do Gladiador Forjado de Elite"] = {
471787,
},
["Indumentária: Armadura de Paladino do Gladiador Forjado de Elite"] = {
471788,
},
["Indumentária: Armadura de Sacerdote do Gladiador Forjado de Elite"] = {
471789,
},
["Indumentária: Armadura de Ladino do Gladiador Forjado de Elite"] = {
471790,
},
["Indumentária: Armadura de Xamã do Gladiador Forjado de Elite"] = {
471791,
},
["Indumentária: Armadura de Bruxo do Gladiador Forjado de Elite"] = {
471792,
},
["Indumentária: Armadura de Guerreiro do Gladiador Forjado de Elite"] = {
471793,
},
["Indumentária: Armadura de Tecido do Aspirante Precioso"] = {
471794,
},
["Indumentária: Armadura de Couro do Aspirante Precioso"] = {
471795,
},
["Indumentária: Armadura de Malha do Aspirante Precioso"] = {
471796,
},
["Parolo"] = {
471798,
},
["Indumentária: Armadura de Placa do Aspirante Precioso"] = {
471812,
},
["Indumentária: Armadura de Cavaleiro da Morte do Gladiador Precioso"] = {
471813,
},
["Indumentária: Armadura de Caçador de Demônios do Gladiador Precioso"] = {
471814,
},
["Indumentária: Armadura de Druida do Gladiador Precioso"] = {
471815,
},
["Indumentária: Armadura de Conjurante do Gladiador Precioso"] = {
471816,
},
["Indumentária: Armadura de Caçador do Gladiador Precioso"] = {
471817,
},
["Indumentária: Armadura de Mago do Gladiador Precioso"] = {
471818,
},
["Indumentária: Armadura de Monge do Gladiador Precioso"] = {
471819,
},
["Indumentária: Armadura de Paladino do Gladiador Precioso"] = {
471820,
},
["Indumentária: Armadura de Sacerdote do Gladiador Precioso"] = {
471821,
},
["Indumentária: Armadura de Ladino do Gladiador Precioso"] = {
471822,
},
["Indumentária: Armadura de Xamã do Gladiador Precioso"] = {
471823,
},
["Indumentária: Armadura de Bruxo do Gladiador Precioso"] = {
471824,
},
["Indumentária: Armadura de Guerreiro do Gladiador Precioso"] = {
471825,
},
["Indumentária: Armadura de Cavaleiro da Morte do Gladiador Precioso de Elite"] = {
471826,
},
["Indumentária: Armadura de Caçador de Demônios do Gladiador Precioso de Elite"] = {
471827,
},
["Indumentária: Armadura de Druida do Gladiador Precioso de Elite"] = {
471828,
},
["Indumentária: Armadura de Conjurante do Gladiador Precioso de Elite"] = {
471829,
},
["Indumentária: Armadura de Caçador do Gladiador Precioso de Elite"] = {
471830,
},
["Indumentária: Armadura de Mago do Gladiador Precioso de Elite"] = {
471831,
},
["Indumentária: Armadura de Monge do Gladiador Precioso de Elite"] = {
471832,
},
["Indumentária: Armadura de Paladino do Gladiador Precioso de Elite"] = {
471833,
},
["Indumentária: Armadura de Sacerdote do Gladiador Precioso de Elite"] = {
471834,
},
["Indumentária: Armadura de Ladino do Gladiador Precioso de Elite"] = {
471835,
},
["Indumentária: Armadura de Xamã do Gladiador Precioso de Elite"] = {
471836,
},
["Indumentária: Armadura de Bruxo do Gladiador Precioso de Elite"] = {
471837,
},
["Indumentária: Armadura de Guerreiro do Gladiador Precioso de Elite"] = {
471838,
},
["Rato de Laboratório"] = {
471895,
},
["Cascrec"] = {
471899,
},
["Quatro-olhos"] = {
471900,
},
["Kaska"] = {
471901,
},
["Encarregada"] = {
471902,
},
["Risadinha"] = {
471903,
},
["Vira-lata"] = {
471907,
},
["Punho a Jato"] = {
471918,
},
["Barriqueiro de Aguanegra"] = {
471920,
},
["Prata da Casa da Empreendimentos"] = {
471921,
},
["Sr. IMERSOR"] = {
471922,
},
["Sapador de Uso Pessoal"] = {
471923,
},
["Funcionário Exemplar de Bondebico"] = {
471924,
},
["Cata-lixo de Borraquilha"] = {
471925,
},
["Flarendo Diminuto"] = {
471933,
},
["Megameca-gorila"] = {
471935,
},
["Mecassauro Carmesim"] = {
471939,
},
["Professor Murro"] = {
471940,
},
["Mecasquilo"] = {
471941,
},
["Mecassauro Quebraondas"] = {
471942,
},
["Mecassauro Viridiano"] = {
471944,
},
["Torq Minúsculo"] = {
471945,
},
["Pintinho de Ferro"] = {
471946,
},
["Indumentária: Armadura de Tecido do Aspirante Astral"] = {
471959,
},
["Indumentária: Armadura de Couro do Aspirante Astral"] = {
471960,
},
["Indumentária: Armadura de Malha do Aspirante Astral"] = {
471961,
},
["Indumentária: Armadura de Placa do Aspirante Astral"] = {
471962,
},
["Indumentária: Armadura de Cavaleiro da Morte do Gladiador Astral"] = {
471963,
},
["Indumentária: Armadura de Caçador de Demônios do Gladiador Astral"] = {
471964,
},
["Indumentária: Armadura de Druida do Gladiador Astral"] = {
471965,
},
["Indumentária: Armadura de Conjurante do Gladiador Astral"] = {
471966,
},
["Indumentária: Armadura de Caçador do Gladiador Astral"] = {
471967,
},
["Indumentária: Armadura de Mago do Gladiador Astral"] = {
471968,
},
["Indumentária: Armadura de Monge do Gladiador Astral"] = {
471969,
},
["Indumentária: Armadura de Paladino do Gladiador Astral"] = {
471970,
},
["Indumentária: Armadura de Sacerdote do Gladiador Astral"] = {
471971,
},
["Indumentária: Armadura de Ladino do Gladiador Astral"] = {
471972,
},
["Indumentária: Armadura de Xamã do Gladiador Astral"] = {
471973,
},
["Indumentária: Armadura de Bruxo do Gladiador Astral"] = {
471974,
},
["Indumentária: Armadura de Guerreiro do Gladiador Astral"] = {
471975,
},
["Indumentária: Armadura de Cavaleiro da Morte do Gladiador Astral de Elite"] = {
471976,
},
["Indumentária: Armadura de Caçador de Demônios do Gladiador Astral de Elite"] = {
471977,
},
["Indumentária: Armadura de Druida do Gladiador Astral de Elite"] = {
471978,
},
["Indumentária: Armadura de Conjurante do Gladiador Astral de Elite"] = {
471979,
},
["Indumentária: Armadura de Caçador do Gladiador Astral de Elite"] = {
471980,
},
["Indumentária: Armadura de Mago do Gladiador Astral de Elite"] = {
471981,
},
["Indumentária: Armadura de Monge do Gladiador Astral de Elite"] = {
471982,
},
["Indumentária: Armadura de Paladino do Gladiador Astral de Elite"] = {
471983,
},
["Indumentária: Armadura de Sacerdote do Gladiador Astral de Elite"] = {
471984,
},
["Indumentária: Armadura de Ladino do Gladiador Astral de Elite"] = {
471985,
},
["Indumentária: Armadura de Xamã do Gladiador Astral de Elite"] = {
471986,
},
["Indumentária: Armadura de Bruxo do Gladiador Astral de Elite"] = {
471987,
},
["Indumentária: Armadura de Guerreiro do Gladiador Astral de Elite"] = {
471988,
},
["Arsenal: Armas do Aspirante Forjado"] = {
472010,
},
["Arsenal: Armas do Gladiador Forjado"] = {
472011,
},
["Arsenal: Armas do Gladiador Forjado de Elite"] = {
472012,
},
["Arsenal: Armas do Aspirante Precioso"] = {
472013,
},
["Arsenal: Armas do Gladiador Precioso"] = {
472014,
},
["Arsenal: Armas do Gladiador Precioso de Elite"] = {
472015,
},
["Reserva da Inframina"] = {
472017,
},
["Arsenal: Armas do Aspirante Astral"] = {
472021,
},
["Arsenal: Armas do Gladiador Astral"] = {
472022,
},
["Arsenal: Armas do Gladiador Astral de Elite"] = {
472023,
},
["Sangue-Sai"] = {
1219478,
},
["Turbodreno 5000"] = {
472125,
},
["Morcevil do Gladiador Astral"] = {
472157,
},
["Manchinhas"] = {
472194,
},
["Módulo de Realocamento"] = {
1217281,
},
["Lançador Lunar"] = {
472253,
},
["add decor item test"] = {
472255,
},
["Rosa Viva"] = {
472439,
},
["Indumentária: Omoplatas Realmente Comoventes"] = {
472477,
},
["Vassoura da Bruxa do Amor"] = {
472479,
},
["Varredora de Luaprata"] = {
472487,
},
["Vassoura da Bruxa do Crepúsculo"] = {
472488,
},
["Vassoura da Bruxa do Firmamento"] = {
472489,
},
["Contratando"] = {
472491,
472612,
472613,
472614,
},
["Indumentária: Omoplatas Comoventes da Bruxa do Firmamento"] = {
472509,
},
["Indumentária: Omoplatas Comoventes da Bruxa do Crepúsculo"] = {
472514,
},
["Runa Vantus: Inframina"] = {
472516,
1222234,
1222239,
},
["Runa Vantus: Libertação da Inframina"] = {
472951,
},
["Marmaduque"] = {
472536,
},
["Bombinha"] = {
472725,
},
["Inspeção S3GU-R4NZ"] = {
472737,
},
["Canção do Quebrador"] = {
472752,
},
["Picar em Nacos"] = {
472756,
},
["Recipiente de Lodo Altamente Lucrativo"] = {
472770,
},
["Caixote de Lodo Mais ou Menos Lucrativo"] = {
472772,
},
["Caixa de Lodo Ligeiramente Lucrativo"] = {
472773,
},
["Utilitário: Rasgo do Caos"] = {
472869,
},
["Luva G.R.A.V."] = {
472908,
},
["Queeeeima!"] = {
472989,
},
["Indumentária: Vestimenta Brilhante dos Céus"] = {
473025,
},
["Indumentária: Vestimenta Radiante dos Céus"] = {
473026,
},
["Dissolvedor de Defuntos"] = {
473069,
},
["[DNT] Blocker"] = {
1247021,
},
["Canaz Rochoso Mica"] = {
473127,
},
["Retalhador de Ondas Vintage do Facin"] = {
473137,
},
["Pedra Engarrafada"] = {
473163,
},
["Retalhador de Ondas Goblínico de Bronze"] = {
473188,
},
["Andarilho Liu"] = {
473300,
},
["Difusor de Feromônios"] = {
473353,
474034,
},
["Reconfigurando para Lançamento de Feitiços"] = {
473400,
},
["Reconfigurando para Combate Corpo a Corpo"] = {
473401,
},
["G.O.L.E.M. Jr."] = {
473407,
},
["Velossuco"] = {
473434,
},
["Fedor de Putriguelra"] = {
473468,
},
["Pilha de Lixo de Jani"] = {
473472,
},
["Nulabomba"] = {
473548,
},
["Pelo-eriçado Miksi"] = {
473739,
},
["Pata-macia Miksi"] = {
473741,
},
["Pata-andante Miksi"] = {
473743,
},
["Tufo-de-chá Miksi"] = {
473744,
},
["Rouba-infusão Miksi"] = {
473745,
},
["Traje Movido a Corda Cobalto"] = {
473777,
},
["Traje Movido a Corda Dourado"] = {
473778,
},
["Traje Movido a Corda Verde"] = {
473779,
},
["Traje Movido a Corda Violeta"] = {
473780,
},
["Aura do Fanatismo"] = {
473810,
473813,
473819,
473823,
473828,
},
["Ofensivo: Aura do Fanatismo"] = {
473811,
},
["Tartaruga de Batalha de Alabastro Selvagem"] = {
473861,
},
["Coleção de Engenhocas de Corda Verdes"] = {
473926,
},
["Doguinho de Corda"] = {
473942,
},
["Auau de Corda"] = {
473945,
},
["\"Patinho Amigo\""] = {
473953,
},
["Jaka'Cola X-Trema"] = {
473977,
},
["Latão de Jaka'Cola X-Trema"] = {
473978,
},
["Pacotão de Jaka'Cola"] = {
473980,
},
["Dracolisco Prismático"] = {
474086,
},
["Baú de Suprimentos de Pouso Santo"] = {
474100,
},
["Petisco de Dracolisco Verde-água"] = {
474103,
},
["Petisco de Dracolisco Enlameado"] = {
474106,
},
["Petisco de Dracolisco Tintoso"] = {
474108,
},
["Petisco de Dracolisco Cozido com Jaka'Cola"] = {
474109,
},
["Petisco de Dracolisco Imbuído em Tempestade"] = {
474110,
},
["Petisco de Dracolisco Real"] = {
474111,
},
["Petisco de Dracolisco Carmesim"] = {
474112,
},
["Petisco de Dracolisco Amarelado"] = {
474113,
},
["Chamar Pena Lufada"] = {
474121,
474650,
474651,
474652,
},
["Disfarce do Imersor"] = {
474420,
},
["Vestuário do Festival da Lua"] = {
474638,
},
["Vestuário do Festival da Lua - Rosa"] = {
474639,
},
["Vestuário do Festival da Lua - Roxo"] = {
474640,
},
["Vestuário do Festival da Lua - Verde-água"] = {
474641,
},
["Utilitário: Evocar Pena Lufada"] = {
474653,
},
["Desbloquear Rabugentino"] = {
474688,
},
["Dr. Latanova"] = {
1213303,
1213431,
},
["Códice do Arquivista"] = {
1213428,
},
["Lente do Salão de Espelhos"] = {
1213432,
1214603,
},
["Granada Visgoblínica"] = {
1213437,
1214609,
},
["Glifo do Tiro de Pistola do Crepúsculo"] = {
1213512,
1213581,
},
["Glifo do Tiro de Pistola Dourada"] = {
1213514,
1213582,
},
["Glifo do Tiro de Pistola do Almirante"] = {
1213515,
1213583,
},
["Glifo do Tiro de Pistola Grimpagris"] = {
1213517,
1213561,
},
["Dispensador Automático de Futebomba"] = {
1234022,
},
["Glifo do Tiro de Pistola Vela Sangrenta"] = {
1213584,
},
["Interpretação Sagrada"] = {
1213974,
},
["Careca 22H"] = {
1213620,
},
["Kit do Imersor Iniciante"] = {
1213630,
1246296,
1269869,
1298425,
},
["Bolsa de Surpresa Cosmética do Imersor"] = {
1213632,
1246295,
1269871,
1316982,
},
["Flamingo de Jardim Decorativo"] = {
1213663,
},
["Add Decor 404 To Storage"] = {
1213697,
},
["Unidade de Reciclagem de Núcleo"] = {
1213757,
1213760,
1214704,
},
["Rugistalo"] = {
1213821,
},
["Mordejante"] = {
1213831,
},
["Indumentária: Panóplia de Ceratrama Não Acendida"] = {
1213839,
},
["Indumentária: Casco Micônico"] = {
1213840,
},
["Indumentária: Correntes do Mar Estígio"] = {
1213842,
},
["Indumentária: Égide das Estrelas Ocultas"] = {
1213843,
},
["Arsenal: Armamento de Pouso Santo"] = {
1213858,
},
["Domador Tufo-de-chá"] = {
1213903,
},
["Pata-andante Pança-cheia"] = {
1213933,
},
["Hino das Chamas"] = {
1213975,
},
["Carregando Bomba de Teia"] = {
1214026,
},
["Pilhagem Marcada pela Tempestade"] = {
1214033,
},
["Combinar Poderes do Megameca"] = {
1214131,
},
["Diamante Jastor"] = {
1214161,
1214822,
},
["Mercadorias Roubadas"] = {
1214202,
1214231,
},
["Livro do Sacradita"] = {
1214287,
},
["[DNT] Game Points"] = {
1214354,
},
["Indumentária: Vestimenta do Escriba de Runas"] = {
1214435,
},
["Indumentária: Roupa do Batedor Sangrento"] = {
1214436,
},
["Indumentária: Paramentos do Esfolador de Hidras"] = {
1214437,
},
["Indumentária: Armadura Quebra-marés"] = {
1214438,
},
["Indumentária: Vestuário do Luminar Aventureiro"] = {
1214439,
},
["Indumentária: Vestuário do Viajante Sagrado"] = {
1214441,
},
["Indumentária: Roupas Confortáveis da Praia Paradisíaca"] = {
1214443,
},
["Indumentária: Roupas Banhadas pelo Sol"] = {
1214444,
},
["Indumentária: Roupa do Bordoeiro Enferrujado"] = {
1214445,
},
["Indumentária: Roupas Confortáveis do Cruzeiro pelos Mares do Sul"] = {
1214446,
},
["Indumentária: Farpela do Equipamento de Resgate"] = {
1214447,
},
["Indumentária: Uniforme do Embaixador Desperto"] = {
1214450,
},
["Indumentária: Induto do Marujo de Porão"] = {
1214488,
},
["Indumentária: Induto do Marinheiro Furtado"] = {
1214489,
},
["Indumentária: Induto Manchado de Sal"] = {
1214490,
},
["Escrivaninha-na-caixa"] = {
1214519,
},
["Mirtilo Máximo de Luxo"] = {
1214551,
1248417,
},
["Ostra O-strondosa Ômega"] = {
1214555,
1248415,
},
["L-apocalipse de Laranja Absoluto"] = {
1214556,
1248410,
},
["Mania de Mangoro Suprema"] = {
1214574,
1248416,
},
["Jaka'Clássica Sabor Original"] = {
1214575,
1248409,
},
["Chave Rúnica Turbulenta"] = {
1214587,
},
["Chave Rúnica Ciclônica"] = {
1214588,
},
["Chave Rúnica Torrencial"] = {
1214589,
},
["Chave Rúnica Rodopiante"] = {
1214592,
},
["Chave Rúnica Trovejante"] = {
1214593,
},
["Amplificador de Mecanúcleo"] = {
1214787,
},
["Devastacéu do Ocaso"] = {
1214920,
},
["Explodemaster3000"] = {
1214939,
1214941,
},
["Ripa-carne Ur'zul"] = {
1214940,
},
["Cria de Sinestra"] = {
1214946,
},
["Quílen de Crina Cúprea"] = {
1214974,
},
["Mago, Fogo, 11.1, Conjunto de Classe, 2 pç"] = {
1215132,
},
["Mago, Gelo, 11.1, Conjunto de Classe, 2 pç"] = {
1215133,
},
["Mago, Arcano, 11.1, Conjunto de Classe, 2 pç"] = {
1215136,
},
["Taco Precioso do Papai"] = {
1215238,
},
["Indumentária: Vestimenta do Bosque Perverso"] = {
1215252,
},
["Indumentária: Loriga do Zelote do Crepúsculo"] = {
1215261,
},
["Indumentária: Socapa do Caçador do Crepúsculo"] = {
1215262,
},
["Indumentária: Paramentos do Acólito do Crepúsculo"] = {
1215263,
},
["Indumentária: Vestimenta do Sacerdote de Karabor"] = {
1215307,
},
["Indumentária: Paramentos do Artífice de Shattrath"] = {
1215310,
},
["Indumentária: Equipamento de Caça do Penhasqueiro de Gorgrond"] = {
1215311,
},
["Indumentária: Placa de Guarda do Anacoreta da Lua Negra"] = {
1215314,
},
["Mecamiga Maya"] = {
1215317,
},
["Sacerdote, Sagrado, 11.1, Conjunto de Classe, 2 pç"] = {
1215319,
},
["Indumentária: Socapa do Espreitador da Invasão"] = {
1215340,
},
["Indumentária: Equipamento do Reparador de Batalha da Costa Partida"] = {
1215342,
},
["Indumentária: Kit do Caçador de Dracos"] = {
1215343,
},
["Indumentária: Equipamento de Batalha do Guerreiro Drekirjar"] = {
1215344,
},
["Regoblinador Atômico"] = {
1215362,
},
["Aquela Geladinha"] = {
1215364,
},
["Entusiasta da Jaka'Cola"] = {
1215373,
},
["Reserva Especial Tocada pelo Sol"] = {
1219518,
},
["Chassis do Arquivista"] = {
1215422,
},
["Caixote de Suprimentos Desperto"] = {
1215461,
},
["Estilhaço da Câmara Cintilante"] = {
1215470,
},
["Sacerdote, Disciplina, 11.1, Conjunto de Classe, 2 pç"] = {
1215500,
},
["Druida, Restauração, 11.1, Conjunto de Classe, 2 pç"] = {
1215502,
},
["Paladino Sagrado 11.1, Conjunto de Classe, 2 pç"] = {
1215533,
},
["Xamã, Restauração, 11.1, Conjunto de Classe, 2 pç"] = {
1215538,
},
["Monge, Tecelão da Névoa, 11.1, Conjunto de Classe, 2 pç"] = {
1215543,
},
["Conjurante, Preservação, 11.1, Conjunto de Classe, 2 pç"] = {
1215549,
},
["Fogos de Artifício na Iminência de Explodir"] = {
1215564,
},
["Cortar o Fio!"] = {
1215566,
},
["Monge, Tecelão da Névoa, 11.1, Conjunto de Classe, 4 pç"] = {
1215609,
},
["Conjurante, Preservação, 11.1, Conjunto de Classe, 4 pç"] = {
1215610,
},
["Xamã, Restauração, 11.1, Conjunto de Classe, 4 pç"] = {
1215611,
},
["Paladino, Sagrado, 11.1, Conjunto de Classe, 4 pç"] = {
1215613,
},
["Druida, Restauração, 11.1, Conjunto de Classe, 4 pç"] = {
1215619,
},
["Sacerdote, Disciplina, 11.1, Conjunto de Classe, 4 pç"] = {
1215621,
},
["Sacerdote, Sagrado, 11.1, Conjunto de Classe, 4 pç"] = {
1215623,
},
["Mago, Arcano, 11.1, Conjunto de Classe, 4 pç"] = {
1215624,
},
["Mago, Gelo, 11.1, Conjunto de Classe, 4 pç"] = {
1215629,
},
["Mago, Fogo, 11.1, Conjunto de Classe, 4 pç"] = {
1215632,
},
["Caçador, Precisão, 11.1, Conjunto de Classe, 2 pç"] = {
1215633,
},
["Caçador, Domínio das Feras, 11.1, Conjunto de Classe, 2 pç"] = {
1215634,
},
["Caçador, Domínio das Feras, 11.1, Conjunto de Classe, 4 pç"] = {
1215644,
},
["Caçador, Precisão, 11.1, Conjunto de Classe, 4 pç"] = {
1215645,
},
["Xamã, Elemental, 11.1, Conjunto de Classe, 2 pç"] = {
1215675,
},
["Xamã, Elemental, 11.1, Conjunto de Classe, 4 pç"] = {
1215676,
},
["Bruxo, Suplício, 11.1, Conjunto de Classe, 2 pç"] = {
1215678,
},
["Bruxo, Demonologia, 11.1, Conjunto de Classe, 2 pç"] = {
1215679,
},
["Bruxo, Destruição, 11.1, Conjunto de Classe, 2 pç"] = {
1215680,
},
["Bruxo, Destruição, 11.1, Conjunto de Classe, 4 pç"] = {
1215681,
},
["Bruxo, Demonologia, 11.1, Conjunto de Classe, 4 pç"] = {
1215682,
},
["Bruxo, Suplício, 11.1, Conjunto de Classe, 4 pç"] = {
1215683,
},
["Conjurante, Devastação, 11.1, Conjunto de Classe, 2 pç"] = {
1215687,
},
["Conjurante de Aprimoramento 11.1 Conjunto de Classe de 2 Peças"] = {
1215689,
},
["Conjurante de Aprimoramento 11.1 Conjunto de Classe de 4 Peças"] = {
1215691,
},
["Conjurante, Devastação, 11.1, Conjunto de Classe, 4 pç"] = {
1215692,
},
["Druida, Equilíbrio, 11.1, Conjunto de Classe, 2 pç"] = {
1215695,
},
["Druida, Equilíbrio, 11.1, Conjunto de Classe, 4 pç"] = {
1215698,
},
["Sacerdote, Sombra, 11.1, Conjunto de Classe, 2 pç"] = {
1215702,
},
["Sacerdote, Sombra, 11.1, Conjunto de Classe, 4 pç"] = {
1215703,
},
["Paladino Retribuição 11.1, Conjunto de Classe, 2 pç"] = {
1215707,
},
["Paladino Retribuição 11.1, Conjunto de Classe, 4 pç"] = {
1215709,
},
["Xamã, Aperfeiçoamento, 11.1, Conjunto de Classe, 2 pç"] = {
1215710,
},
["Xamã, Aperfeiçoamento, 11.1, Conjunto de Classe, 4 pç"] = {
1215712,
},
["Guerreiro Armas 11.1, Conjunto de Classe, 2 pç"] = {
1215713,
},
["Guerreiro Fúria 11.1, Conjunto de Classe, 2 pç"] = {
1215714,
},
["Guerreiro, Fúria 11.1, Conjunto de Classe, 4 pç"] = {
1215715,
},
["Guerreiro (Armas) 11.1, Conjunto de Classe, 4 pç"] = {
1215716,
},
["Monge, Andarilho do Vento, 11.1, Conjunto de Classe, 2 pç"] = {
1215717,
},
["Monge, Andarilho do Vento 11.1, Conjunto de Classe, 4 pç"] = {
1215718,
},
["Ladino, Assassinato, 11.1, Conjunto de Classe, 2 pç"] = {
1215719,
},
["Ladino, Fora da Lei, 11.1, Conjunto de Classe, 2 pç"] = {
1215720,
},
["Ladino, Subterfúgio, 11.1, Conjunto de Classe, 2 pç"] = {
1215721,
},
["Ladino, Subterfúgio, 11.1, Conjunto de Classe, 4 pç"] = {
1215722,
},
["Ladino, Assassinato, 11.1, Conjunto de Classe, 4 pç"] = {
1215724,
},
["Ladino, Fora da Lei, 11.1, Conjunto de Classe, 4 pç"] = {
1215725,
},
["Cavaleiro da Morte, Profano, 11.1, Conjunto de Classe, 2 pç"] = {
1215726,
},
["Cavaleiro da Morte, Gelo, 11.1, Conjunto de Classe, 2 pç"] = {
1215727,
},
["Cavaleiro da Morte, Profano, 11.1, Conjunto de Classe, 4 pç"] = {
1215728,
},
["Cavaleiro da Morte, Gelo, 11.1, Conjunto de Classe, 4 pç"] = {
1215729,
},
["Caçador, Sobrevivência, 11.1, Conjunto de Classe, 2 pç"] = {
1215730,
},
["Caçador de Demônios, 11.1, Devastação, Conjunto de Classe, 2 pç"] = {
1215731,
},
["Sacrifício Necessário"] = {
1215732,
},
["Druida, Feral, 11.1, Conjunto de Classe, 2 pç"] = {
1215734,
},
["Druida, Feral 11,1, Conjunto de Classe, 4 pç"] = {
1215735,
},
["Druida, Guardião, 11.1, Conjunto de Classe, 2 pç"] = {
1215986,
},
["Paladino Proteção 11.1, Conjunto de Classe, 2 pç"] = {
1215987,
},
["Druida, Guardião, 11.1, Conjunto de Classe, 4 pç"] = {
1215988,
},
["Paladino, Proteção, 11.1, Conjunto de Classe, 4 pç"] = {
1215989,
},
["Caçador de Demônios, Vingança, 11.1, Conjunto de Classe, 2 pç"] = {
1215990,
},
["Caçador de Demônios, 11.1, Vingança, Conjunto de Classe, 4 pç"] = {
1215991,
},
["Cavaleiro da Morte, Sangue, 11.1, Conjunto de Classe, 2 pç"] = {
1215992,
},
["Cavaleiro da Morte, Sangue, 11.1, Conjunto de Classe, 4 pç"] = {
1215993,
},
["Guerreiro Proteção 11.1, Conjunto de Classe, 2 pç"] = {
1215994,
},
["Guerreiro Proteção 11.1, Conjunto de Classe, 4 pç"] = {
1215995,
},
["Monge, Mestre Cervejeiro, 11.1, Conjunto de Classe, 2 pç"] = {
1215996,
},
["Monge, Mestre Cervejeiro, 11.1, Conjunto de Classe, 4 pç"] = {
1215997,
},
["Caçador, Sobrevivência, 11.1, Conjunto de Classe, 4 pç"] = {
1216064,
},
["Ornamentos da Borboleta Perolada"] = {
1216097,
},
["Chapéu de Fogos de Artifício"] = {
1216099,
},
["Lâmpada Especialmente Brilhante"] = {
1216112,
},
["Ornamentos da Borboleta da Primavera"] = {
1216148,
},
["Ornamentos da Monarca de Sangue"] = {
1216150,
},
["Ornamentos da Borboleta da Meia-noite"] = {
1216152,
},
["Potável Impotente"] = {
1216158,
},
["Colocar Detonador Explodido"] = {
1216162,
},
["Dados Duráveis"] = {
1216185,
},
["Eco de N'Zoth"] = {
1216207,
1216213,
1216214,
},
["Artefatos Saqueados"] = {
1216235,
},
["Flutuamingo Distrativo"] = {
1216285,
},
["Livro Tímido"] = {
1216398,
},
["Serpente das Nuvens Deformada pelo Sha"] = {
1216422,
},
["Tigre de Montaria Deformado pelo Sha"] = {
1216430,
},
["Conjunto de Chá Deformado pelo Sha"] = {
1216435,
},
["Aplicar Kit de Armadura Carregado"] = {
1216517,
1216518,
1216519,
},
["Kit de Armadura Carregado"] = {
1216520,
},
["Falcão de Fogo Real Fulgurante"] = {
1216542,
},
["Folia"] = {
1216564,
},
["Toxina Dente-de-rato"] = {
1216603,
1216605,
},
["Bebida Vermelha Duvidosa"] = {
1216625,
},
["Armar Acampamento"] = {
1216648,
1217505,
1278769,
},
["Voltagem Abissal"] = {
1216712,
1216773,
},
["Surpresa da Caixa de Saques do Landro"] = {
1216746,
},
["Relógio Descartável"] = {
1216749,
},
["Relojão Descartável"] = {
1216761,
},
["Pintura Nova"] = {
1216778,
1216779,
1216780,
1216782,
},
["Dardo Marcador"] = {
1216851,
},
["Resíduo de Óleo Agourento"] = {
1216916,
},
["Add Decor 496 To Storage"] = {
1216931,
},
["Energia Etérea"] = {
1217091,
},
["Galhardete da Lenda Preciosa"] = {
1217166,
},
["Add Decor 495 To Storage"] = {
1217177,
},
["Add Decor 497 To Storage"] = {
1217178,
},
["Coletar Cadeira de Madeira Robusta"] = {
1217181,
},
["Lista da C.H.A.T.A."] = {
1217214,
1219241,
},
["11.1 Renown - Delves - Purchaseable Rare Delve Key - 2"] = {
1217225,
},
["11.1 Renown - Delves - Purchaseable Rare Delve Key - 1"] = {
1217226,
},
["Tanquetalhador Carmesim"] = {
1217235,
},
["Égua Perdida da Feira Enlouquecida"] = {
1217340,
},
["Corcel Vivaz de Negraluna"] = {
1217341,
},
["Corcel Violeta de Negraluna"] = {
1217342,
},
["Corcel Nevado de Negraluna"] = {
1217343,
},
["Linha Direta de Capangas do Guila"] = {
1217356,
1217829,
},
["Vestuário Enlameado do Aldeão da Floresta"] = {
1217517,
},
["Vestuário de Borboleta do Aldeão da Floresta"] = {
1217591,
},
["Vestuário Florescente do Aldeão da Floresta"] = {
1217592,
},
["Vestuário Enraizado do Aldeão da Floresta"] = {
1217593,
},
["Add Decor 378 To Storage"] = {
1217678,
},
["O Gezão"] = {
1217760,
},
["Suplemento de GASOSA-Goblínica Experimental"] = {
1217891,
},
["Coletar Tapete de Lã Circular"] = {
1217904,
},
["Add Decor 520 To Storage"] = {
1217909,
},
["Pistola Escondida"] = {
1217961,
},
["Corredor Brumescente Livre"] = {
1217965,
},
["Borboleta Perolada"] = {
1217994,
},
["Borboleta de Rubi"] = {
1218012,
},
["Borboleta da Primavera"] = {
1218013,
},
["Portador da Corte Noturna"] = {
1218014,
},
["Cofre do Grumete"] = {
1218030,
},
["Lesma Esmeralda"] = {
1218069,
},
["Indumentária: Conjunto de Máscara Burlesca"] = {
1218079,
},
["Acrescentar Afixo de Pedra-chave: Barganha de Xal'atath: Pulsar"] = {
1218110,
},
["Estandarte do Cartel Bondebico"] = {
1218160,
},
["Estandarte do Cartel Aguanegra"] = {
1218161,
},
["Estandarte da Empreendimentos S.A."] = {
1218162,
},
["Add Decor 373 To Storage"] = {
1218165,
},
["Add Decor 374 To Storage"] = {
1218166,
},
["Coletar Lustre de Ferro Forjado para Três Velas"] = {
1218167,
},
["Add Decor 379 To Storage"] = {
1218168,
},
["Coletar Luminária de Piso de Ferro Forjado"] = {
1218169,
},
["Add Decor 388 To Storage"] = {
1218170,
},
["Add Decor 389 To Storage"] = {
1218171,
},
["Add Decor 390 To Storage"] = {
1218172,
},
["Grifo Marcado pelo Caos"] = {
1218229,
},
["Acionar Sucateiro Mecânico"] = {
1218259,
},
["Infestação Mental"] = {
1218293,
},
["Nublacuca Seleção CIMA"] = {
1218297,
},
["Nublacuca Seleção BAIXO"] = {
1218300,
},
["Protótipo de Autoanunciante"] = {
1218301,
},
["Garanhão Forjado no Caos"] = {
1218305,
},
["Matriarca da Alcateia Marcada pelo Caos"] = {
1218306,
},
["Mantícora Marcada pelo Caos"] = {
1218307,
},
["Modelo de Teste de Eletroperfuração"] = {
1218310,
},
["Pré-mix do Nublacuca Seleção"] = {
1218311,
},
["Verme Sombrio Ny'alothano"] = {
1218314,
},
["Corrupção dos Aspectos"] = {
1218316,
},
["Pantera de Cristal do Caos"] = {
1218317,
1226650,
},
["Indumentária: Manto de Potencial Infinito"] = {
1218357,
},
["Olho do Caos"] = {
1218378,
},
["Papagaio Marcado pelo Caos"] = {
1218379,
},
["Escorpídeo Marcado pelo Caos"] = {
1218381,
},
["Filhote de Moa Marcado pelo Caos"] = {
1218383,
},
["Add Decor 521 To Storage"] = {
1218384,
},
["[DNT] Diluted Potion of Celerity [Do Not Use]"] = {
1218387,
},
["Celeridade Misteriosa"] = {
1218388,
},
["[DNT] Concentrated Potion of Celerity [Do Not Use]"] = {
1218389,
},
["Marcado como Presa"] = {
1218405,
},
["Laminosserra de Arremesso"] = {
1218412,
},
["Ensopado de Marisco Inframina Autêntico"] = {
1218414,
},
["Barcaça de Pesca Pessoal"] = {
1218420,
},
["Barraca Portátil"] = {
1218435,
},
["Sorriso de Ferro do Gob Mecânico"] = {
1218442,
},
["[DNT] Diluted Potion of Swiftstrike [Do Not Use]"] = {
1218453,
},
["Golpepresto Misterioso"] = {
1218454,
},
["[DNT] Concentrated Potion of Swiftstrike [Do Not Use]"] = {
1218456,
},
["[DNT] Diluted Potion of Tenacity [Do Not Use]"] = {
1218496,
},
["Tenacidade Misteriosa"] = {
1218497,
},
["[DNT] Concentrated Potion of Tenacity [Do Not Use]"] = {
1218498,
},
["[DNT] Diluted Potion of Revivification [Do Not Use]"] = {
1218501,
},
["[DNT] Concentrated Potion of Revivification [Do Not Use]"] = {
1218503,
},
["Marisco da Inframina"] = {
1218567,
},
["Pedras-sangrentas"] = {
1218698,
},
["Nunca Pare de Explodir"] = {
1218712,
},
["Marca-passo Improvisado de Cequatrum"] = {
1218714,
},
["Escotilhas de Chamas de K.U.-J.O."] = {
1218716,
1219410,
},
["Indumentária: Paramentos dos Mortos Escolhidos"] = {
1218718,
1218719,
1218720,
1218721,
},
["Indumentária: Paramentos do Conhecimento Incandescente"] = {
1218739,
1218740,
1218741,
1218742,
},
["Indumentária: Vestimenta do Purificador"] = {
1218743,
1218744,
1218745,
1218746,
},
["Indumentária: Legado de Azj'Aqir"] = {
1218747,
1218748,
1218749,
1218750,
},
["Indumentária: Vestimenta da Vidência"] = {
1218751,
1218752,
1218753,
1218754,
},
["Indumentária: Induto do Guardião Astral"] = {
1218755,
1218756,
1218757,
1218758,
},
["Indumentária: Vestimenta da Dissonância Envolvida"] = {
1218759,
1218760,
1218761,
1218762,
},
["Indumentária: Equipamento de Batalha da Lâmina da Ruína"] = {
1218763,
1218764,
1218765,
1218766,
},
["Indumentária: Equipamento de Batalha Garra da Águia"] = {
1218767,
1218768,
1218769,
1218770,
},
["Indumentária: Paramentos dos Elementos Agrilhoados"] = {
1218771,
1218772,
1218773,
1218774,
1218775,
},
["Indumentária: Loriga da Serpe Sinistra"] = {
1218776,
1218777,
1218778,
1218779,
},
["Indumentária: Loriga do Grão-lorde"] = {
1218780,
1218781,
1218782,
1218783,
},
["Indumentária: Plastrão do Aspecto de Obsidiana"] = {
1218784,
1218785,
1218786,
1218787,
},
["Indumentária: Paramentos de Intempérie Arcana"] = {
1218788,
1218789,
1218790,
1218791,
},
["Indumentária: Vestimenta da Absolvição Cega"] = {
1218792,
1218793,
1218794,
1218795,
},
["Indumentária: Indumentária Diabólica"] = {
1218796,
1218797,
1218798,
1218799,
},
["Indumentária: Armadura do Matador de Demônio"] = {
1218800,
1218801,
1218802,
1218803,
},
["Indumentária: Traje do Coração da Tempestade"] = {
1218804,
1218805,
1218806,
1218807,
},
["Indumentária: Equipamento de Batalha de Xuen"] = {
1218808,
1218809,
1218810,
1218811,
},
["Indumentária: Armadura do Matador das Presas"] = {
1218812,
1218813,
1218814,
1218815,
},
["Indumentária: Armadura do Espreitador Selvagem"] = {
1218816,
1218817,
1218818,
1218819,
},
["Indumentária: Paramentos do Rompe-céus"] = {
1218820,
1218821,
1218822,
1218823,
},
["Indumentária: Armamentos do Guardião do Túmulo"] = {
1218824,
1218825,
1218826,
1218827,
},
["Indumentária: Armadura Radiante do Arauto da Luz"] = {
1218828,
1218829,
1218830,
1218831,
},
["Indumentária: Armadura da Ofensiva Titânica"] = {
1218832,
1218833,
1218834,
1218835,
},
["Indumentária: Paramentos Rúnicos"] = {
1218836,
1218837,
1218838,
1218839,
},
["Indumentária: Indumentária do Serafim Dourado"] = {
1218840,
1218841,
1218842,
1218843,
},
["Indumentária: Paramentos do Inquisidor Sombrio"] = {
1218844,
1218845,
1218846,
1218847,
},
["Indumentária: Vestimenta Ceifavil"] = {
1218848,
1218849,
1218850,
1218851,
},
["Indumentária: Equipamento de Batalha Mantursino"] = {
1218852,
1218853,
1218854,
1218855,
},
["Indumentária: Equipamento de Batalha de Chi-Ji"] = {
1218856,
1218857,
1218858,
1218859,
},
["Indumentária: Paramentos do Biltre Ousado"] = {
1218860,
1218861,
1218862,
1218863,
},
["Indumentária: Disfarce do Espreitador de Serpentes"] = {
1218864,
1218865,
1218866,
1218867,
},
["Indumentária: Induto de Espíritos Venerados"] = {
1218868,
1218869,
1218870,
1218871,
},
["Indumentária: Armadura Trilhamedo"] = {
1218872,
1218873,
1218874,
1218875,
},
["Indumentária: Loriga da Vanguarda da Luz"] = {
1218876,
1218877,
1218878,
1218879,
},
["Indumentária: Equipamento de Batalha de Jaganata"] = {
1218880,
1218881,
1218882,
1218883,
},
["Indumentária: Vestimenta de Tramatorpe"] = {
1218884,
},
["Indumentária: Equipamento de Batalha Demonéter"] = {
1218885,
},
["Indumentária: Malha de Escamas Ered'ruin"] = {
1218886,
},
["Indumentária: Armadura de Placa de Zorothiano"] = {
1218887,
},
["Indumentária: Vestimenta dos Chamuscados de Mana"] = {
1218888,
},
["Indumentária: Terrotrama da Bruxa do Mar"] = {
1218889,
},
["Indumentária: Vestes de Lunapoente"] = {
1218890,
},
["Indumentária: Equipamento de Batalha do Espreitador de Pelego Medonho"] = {
1218891,
},
["Indumentária: Casaco Sombrecouro"] = {
1218892,
},
["Indumentária: Esquelecouro do Vale Âmbar"] = {
1218893,
},
["Indumentária: Correntes do Enlace do Pesadelo"] = {
1218894,
},
["Indumentária: Correntes de Helheim"] = {
1218895,
},
["Indumentária: Braceletes do Vigia Sombrio"] = {
1218896,
},
["Indumentária: Blindagem de Prata de Suramar"] = {
1218897,
},
["Indumentária: Metal do Mergulhador de Jandvik"] = {
1218898,
},
["Indumentária: Armadura Placassolar do Defensor do Meridiano"] = {
1218899,
},
["Indumentária: Vestimenta das Almas Emprestadas"] = {
1218900,
},
["Indumentária: Vestimenta do Juramento Sanguíneo"] = {
1218901,
},
["Indumentária: Indumentária da Noite Perene"] = {
1218902,
},
["Indumentária: Braceletes da Carne Voraz"] = {
1218903,
},
["Indumentária: Pelegos Sedentos"] = {
1218904,
},
["Indumentária: Socapa Espreitanoite"] = {
1218905,
},
["Indumentária: Armadura dos Escolhidos do Senhor dos Céus"] = {
1218906,
},
["Indumentária: Malha Metacorvínea"] = {
1218907,
},
["Indumentária: Malha de Escamas da Noite Devoradora"] = {
1218908,
},
["Indumentária: Placa Valorosa Forjada na Honra"] = {
1218909,
},
["Indumentária: Loriga Forjada em Sangue"] = {
1218910,
},
["Indumentária: Placavil Forjada na Noite"] = {
1218911,
},
["Indumentária: Vestes Onirigrafadas Verdejantes"] = {
1218912,
},
["Indumentária: Vestes Onirigrafadas Fulgurantes"] = {
1218913,
},
["Indumentária: Vestimenta Velassonhos"] = {
1218914,
},
["Indumentária: Vestimenta Visassonhos"] = {
1218915,
},
["Indumentária: Vestes Runoturnas"] = {
1218916,
},
["Indumentária: Vestes Runoterrestres"] = {
1218917,
},
["Indumentária: Vestes Runoaéreas"] = {
1218918,
},
["Indumentária: Guarda-chagas Dourada do Matador"] = {
1218919,
},
["Indumentária: Guarda-chagas Prateada do Matador"] = {
1218920,
},
["Indumentária: Equipamento de Batalha Ensanguevil"] = {
1218921,
},
["Indumentária: Induto de Batalha do Saqueador dos Mares"] = {
1218922,
},
["Indumentária: Induto de Batalha do Saqueador da Clareira"] = {
1218923,
},
["Indumentária: Brigandina Celonata"] = {
1218926,
},
["Indumentária: Brigandina Oceanata"] = {
1218928,
},
["Indumentária: Escamas de Batalha de Jarl"] = {
1218929,
},
["Indumentária: Kit do Caçador de Dracos Esmeralda"] = {
1218930,
},
["Indumentária: Kit do Caçador de Dracos Rubi"] = {
1218931,
},
["Indumentária: Escamas da Marcavil"] = {
1218932,
},
["Indumentária: Malharruna Helionata"] = {
1218933,
},
["Indumentária: Escama de Dragão Topoalto"] = {
1218934,
},
["Indumentária: Escama de Dragão Onirobosque"] = {
1218935,
},
["Indumentária: Escama de Dragão Rompe-terra"] = {
1218936,
},
["Indumentária: Escama de Dragão Ignivorme"] = {
1218937,
},
["Indumentária: Corniguerra de Jarl"] = {
1218939,
},
["Indumentária: Arreio de Guerra do Campeão da Tormenta"] = {
1218940,
},
["Indumentária: Arreio de Guerra de Val'kyr"] = {
1218941,
},
["Indumentária: Placa de Guarda Esmeralda do Defensor dos Sonhos"] = {
1218942,
},
["Indumentária: Placa Alada do Campeão de Valhalas"] = {
1218943,
},
["Indumentária: Armadura Mata-demônio Argussiano"] = {
1218944,
},
["Indumentária: Pelegos Estígios"] = {
1218945,
},
["Indumentária: Vestimenta do Sacrifício Eredathiano"] = {
1218946,
},
["Indumentária: Loriga Dourada da Guarda Antorana"] = {
1218947,
},
["Indumentária: Tradição dos Forjados a Luz - Ouro Sagrado"] = {
1218949,
},
["Indumentária: Tradição dos Forjados a Luz - Hologemado"] = {
1218950,
},
["Indumentária: Tradição dos Forjados a Luz - Vingança Carmesim"] = {
1218951,
},
["Indumentária: Tradição dos Shal’dorei - Vermelho-vinhedo"] = {
1218952,
},
["Indumentária: Paramentos de Voz-das-runas de Hrydshal"] = {
1218953,
},
["Indumentária: Indumentária do Vale do Crescente"] = {
1218954,
},
["Indumentária: Vestes Reais Vinho-escuras"] = {
1218955,
},
["Indumentária: Paramentos do Erudito do Meridiano"] = {
1218956,
},
["Indumentária: Pelegos de Alta Montanha"] = {
1218957,
},
["Indumentária: Couros Haustvelt"] = {
1218958,
},
["Indumentária: Vestimenta de Sabrecouro"] = {
1218959,
},
["Indumentária: Kit do Predador de Llothien"] = {
1218960,
},
["Indumentária: Equipamento de Batalha Sinispinho"] = {
1218961,
},
["Indumentária: Escamas do Eco da Eternidade"] = {
1218962,
},
["Indumentária: Armadura Laminar do Filho da Tempestade"] = {
1218963,
},
["Indumentária: Escamas Ribeiras de Alta Montanha"] = {
1218964,
},
["Indumentária: Proteção de Osso do Pico do Trovão"] = {
1218965,
},
["Indumentária: Ornamento do Graduado de Nar’thalas"] = {
1218966,
},
["Indumentária: Loriga de Kal’delar"] = {
1218967,
},
["Indumentária: Paramentos Fúnebres Vraikalen"] = {
1218968,
},
["Indumentária: Armadura de Tecido do Entoador da Ruína"] = {
1218969,
},
["Indumentária: Armadura de Couro do Guardião de Arinor"] = {
1218970,
},
["Indumentária: Armadura de Malha do Discípulo de Oronaar"] = {
1218971,
},
["Indumentária: Armadura de Placa da Guarda Pretoriana"] = {
1218972,
},
["Indumentária: Paramentos do Sacerdócio Destroçado"] = {
1218973,
},
["Indumentária: Couros Pestiluna"] = {
1218974,
},
["Indumentária: Equipamento de Batalha do Quebra-templo"] = {
1218975,
},
["Indumentária: Plastrão Quebra-lua"] = {
1218976,
},
["Indumentária: Sedas Estígias"] = {
1218977,
},
["Indumentária: Loriga Garothi"] = {
1218978,
},
["Lamacento"] = {
1219102,
},
["Cuca-zap de Gigazap"] = {
1219103,
},
["Curacóptero dos Sombrafuso"] = {
1220488,
1220605,
},
["Flagelo dos Aspectos"] = {
1219265,
},
["Último Recurso de Lixomante"] = {
1219294,
1219296,
},
["Coletar Lareira de Pedra Ornada"] = {
1219380,
},
["Add Decor 81 To Storage"] = {
1219381,
},
["Add Decor 386 To Storage"] = {
1219437,
},
["Farrapão Patafofa"] = {
1219626,
},
["Ponche \"à Prova de fogo\""] = {
1219656,
},
["Refrigerante \"à Prova de Choque\""] = {
1219665,
},
["Bode de Montaria Negro Mosqueado"] = {
1219705,
},
["Coletar Parede Interna Estreita de Orgrimmar"] = {
1220524,
},
["Coletar Passagem Interna de Orgrimmar"] = {
1220525,
},
["Coletar Parede Interna de Orgrimmar"] = {
1220526,
},
["Coletar Pilar Interno Arredondado de Orgrimmar"] = {
1220575,
},
["Coletar Pilar Interno Quadrado de Orgrimmar"] = {
1220576,
},
["Coletar Pilar Interno de Ventobravo"] = {
1220599,
},
["Coletar Parede Interna Estreita de Ventobravo"] = {
1220600,
},
["Coletar Parede Interna de Ventobravo"] = {
1220601,
},
["Coletar Passagem Interna de Ventobravo"] = {
1220603,
},
["Up na Lata"] = {
1220620,
},
["Garrafa de Invisibilidade"] = {
1220621,
},
["Ampola da Cura"] = {
1220625,
},
["11.1.5 Repeatable Event - Dastardly Duos - Potion - Goblet"] = {
1220629,
},
["Escaneamento de Identidade"] = {
1220638,
},
["Add Decor 533 To Storage"] = {
1220719,
},
["Add Decor 534 To Storage"] = {
1220721,
},
["Add Decor 535 To Storage"] = {
1220724,
},
["Add Decor 536 To Storage"] = {
1220725,
},
["Pedra de Regresso Explosiva"] = {
1220729,
},
["Revivificação Misteriosa"] = {
1220736,
},
["Lembrancinha de Torq"] = {
1220759,
},
["Lembrança de Flarendo"] = {
1220768,
},
["Taxa do Localizador"] = {
1220833,
1220837,
1220838,
1220839,
},
["Guaiabum"] = {
1220834,
},
["Redirecionador de Tubulação do Gallagio"] = {
1220840,
},
["Conflagração Misteriosa"] = {
1220872,
},
["Suprachoque Misterioso"] = {
1220895,
},
["Add Decor 562 To Storage"] = {
1220986,
},
["Pedrabomba de Figurão do Gallagio"] = {
1220989,
},
["Atagelo Misterioso"] = {
1220992,
},
["Sismofarpas Misteriosas"] = {
1221007,
},
["Add Decor 64 To Storage"] = {
1221019,
},
["Add Decor 61 To Storage"] = {
1221020,
},
["Add Decor 63 To Storage"] = {
1221021,
},
["Add Decor 65 To Storage"] = {
1221022,
},
["Verniz do Conquistador Precioso"] = {
1221088,
},
["Esmalte do Conquistador Precioso"] = {
1221091,
},
["K'arroc Resplandecente"] = {
1221132,
},
["Lama Ritual Ressonante"] = {
1221145,
},
["Protótipo do A.S.M.R."] = {
1221155,
},
["Surto de Sabedoria Misteriosa"] = {
1221184,
},
["Equipamento de Segurança de Zo'kita"] = {
1221202,
},
["Comenda dos Fios Cortados"] = {
1221237,
1238127,
1259728,
},
["Indumentária: Mais Esperto da Cidade"] = {
1221358,
},
["Caixote de Suprimentos da Inframina"] = {
1221382,
},
["Sentindo a Sorte"] = {
1221429,
1243749,
},
["Indumentária: Mais Estiloso da Cidade"] = {
1221443,
},
["Indumentária: Mais Habilidoso da Cidade"] = {
1221444,
},
["Indumentária: Mais Durão da Cidade"] = {
1221445,
},
["Lança Altaluz"] = {
1221696,
1221748,
},
["Tanquetalhador Empreendedor"] = {
1221694,
},
["Vestuário do Guaxinim do Bosque"] = {
1222040,
},
["Vestuário do Bosque do Lobo Cinzento"] = {
1222041,
},
["Vestuário da Raposa Ligeira"] = {
1222043,
},
["Vestuário da Raposa de Guilnéas"] = {
1222045,
},
["Foguete Planador Remodelado"] = {
1222357,
},
["NOVA Batata Quente Goblínica"] = {
1222637,
},
["Postura de Combate Desarmado"] = {
1222727,
},
["Postura de Combate Armado"] = {
1222733,
},
["Postura de Combate Mágico"] = {
1222740,
},
["Postura de Combate de Agarrões"] = {
1222744,
},
["Placar"] = {
1222751,
},
["Remover Ponto"] = {
1222754,
},
["Adicionar Ponto"] = {
1222757,
},
["Cachorro-quente Descartável"] = {
1222833,
},
["Grelha Descartável"] = {
1222834,
},
["Hambúrguer Descartável"] = {
1222835,
},
["Caixote da Inframina"] = {
1222837,
},
["Caneca de Abacaxitini Colecionável"] = {
1222839,
},
["Quentinha pela Metade"] = {
1222840,
},
["Flutuador de Foguete - Edição Limitada"] = {
1222880,
},
["Flutuador de Cálice de Bebida Artesanal"] = {
1222884,
},
["Flutuador de Beef Wellington de Origem Orgânica"] = {
1222888,
},
["Sonhos de Freya"] = {
1222954,
},
["Foguezuns de Mimiron"] = {
1222955,
},
["Pascal, o Cãozinho Maravilha"] = {
1222968,
},
["Visualizador Ótico Harmonizado a Bichos"] = {
1222969,
},
["Indumentária: Coleção de Malte do Trovão"] = {
1223019,
},
["Cartão de Recompensas de Fidelidade do Gallagio"] = {
1223041,
},
["Terror do Deserto"] = {
1223187,
},
["Terror da Noite"] = {
1223191,
},
["Plantar Semente de Midnight"] = {
1223244,
},
["Arma de Oferenda"] = {
1223258,
},
["Tratado da Sabedoria do Conselho"] = {
1223471,
},
["Desposicionador de Franco-atirador \"Inofensivo\" XG"] = {
1223510,
},
["Pedravil"] = {
1223534,
},
["Contaminante de Vitrocaos"] = {
1223542,
},
["Agente de Atamento"] = {
1223543,
},
["Béquer Agourento"] = {
1223544,
},
["Oferenda Sedosa"] = {
1223545,
},
["Estigma Anelante"] = {
1223546,
},
["Pintura Extraordinária"] = {
1223555,
},
["Adaga Para-coração"] = {
1223563,
},
["Ovo de Moreia Vil"] = {
1223569,
},
["Dente de Skrog"] = {
1223600,
},
["Evocações da Luz"] = {
1227749,
},
["Chamado"] = {
1223627,
},
["Tomo Santificado do Abade"] = {
1223886,
},
["Tomo Santificado do Zelote"] = {
1223899,
},
["Tomo Santificado do Cruzado"] = {
1223902,
},
["Tomo Santificado do Clérigo"] = {
1223904,
},
["Devoto"] = {
1223952,
},
["Molhando Cobra Ressecada"] = {
1223969,
},
["Indumentária: Placas do Aniquilixeiro"] = {
1224030,
},
["Indumentária: Armamento do Explonauta"] = {
1224035,
},
["Indumentária: Equipamento de Cobertura Nítrica"] = {
1224038,
},
["Indumentária: Arnês do Injetor Nóxio"] = {
1224040,
},
["Arsenal: Armamento da Inframina"] = {
1224041,
},
["Manaplano do Imersor"] = {
1224048,
},
["Glifo da Estrige"] = {
1234336,
1234338,
},
["Indumentária: Coleção Deformada pelo Sha de Malte do Trovão"] = {
1224080,
},
["Pedra-ume Refulgente"] = {
1224328,
1224331,
},
["Contrapeso Refulgente"] = {
1224332,
1224333,
},
["Lamipedra Refulgente"] = {
1224334,
1224335,
},
["Martelo de Reparo Refulgente"] = {
1224338,
},
["Acalmando Cobras Agitadas"] = {
1224356,
},
["Talho da Pragalâmina"] = {
1224456,
},
["Sismo Sombrio"] = {
1224457,
},
["Égide do Andarilho das Sombras"] = {
1224459,
},
["Um dos Devotos"] = {
1234212,
},
["Tic-tac, o Cronococker Spaniel"] = {
1224569,
},
["Plantar Semente Resiliente Chamejante"] = {
1224738,
},
["Plantar Semente Resiliente Primeva"] = {
1224758,
},
["Plantar Semente Resiliente Selvagem"] = {
1224759,
},
["Colar do Devoto"] = {
1224775,
},
["Bênção de Faol"] = {
1224826,
},
["Fragmento Tocado pelo Caos"] = {
1224856,
1224917,
},
["Signo do Violador de Almas"] = {
1224870,
},
["Receptáculo do Ministro de Arathor"] = {
1224902,
},
["Runa Inferior da Devastação do Crepúsculo"] = {
1225074,
},
["Fragmento Maléfico"] = {
1225126,
},
["Fragmento sobre Evocações Sombrias"] = {
1225232,
},
["Excerto sobre Rituais Sacrificiais"] = {
1225233,
},
["Excerto sobre Morte Profética"] = {
1225234,
},
["Equipamento de Batalha da Chama Fria"] = {
1225236,
},
["Vestuário Esmeralda Lavanato"] = {
1225238,
},
["Loriga Lavanata"] = {
1225239,
},
["Vestuário Citrino Lavanato"] = {
1225242,
},
["Sábio da Distorção"] = {
1235207,
},
["Fishing Journal - Looted - Learn - Entry"] = {
1225292,
},
["Abrir Contrato de Vizinhança"] = {
1225512,
},
["11.2 Renown - Delves - Purchasable Rare Delve Key - 1"] = {
1225596,
},
["Energia de Floraluz"] = {
1225830,
},
["Add Decor 669 To Storage"] = {
1225837,
},
["Add Decor 670 To Storage"] = {
1225838,
},
["Add Decor 671 To Storage"] = {
1225839,
},
["Add Decor 672 To Storage"] = {
1225840,
},
["Poção de Invulnerabilidade"] = {
1225843,
},
["Runa Maior do Caos Ecoante"] = {
1225873,
},
["Isca de Canto Eterno Majestosa"] = {
1226226,
},
["Isca de Zul'Aman Majestosa"] = {
1226227,
},
["Isca de Harandar Majestosa"] = {
1226228,
},
["Isca de Tempestade do Caos Majestosa"] = {
1226229,
},
["Isca de Fera Grandiosa"] = {
1226230,
},
["Relógio Arcano"] = {
1226081,
},
["Cronocorsário"] = {
1226144,
},
["Isca de Loa da Sorte"] = {
1226157,
1237964,
},
["Proteção de Pescador Amani"] = {
1226159,
1237919,
},
["Isca de Caçador de Sangue"] = {
1235486,
1237974,
},
["Isca de Polvo Agourento"] = {
1226161,
1237965,
},
["Mix Quel'dorei"] = {
1259657,
},
["Banquete Desabrochante"] = {
1259656,
},
["Comemoração de Harandar"] = {
1259658,
},
["Chá de Folhargêntea"] = {
1226194,
},
["Battle for Azeroth Timewalking Marker"] = {
1226276,
},
["Devorador Filhote"] = {
1226298,
},
["Trrrceirgl"] = {
1226305,
},
["Comenda da Ordem das Brasas"] = {
1226352,
},
["Comenda do Almirantado Proudmore"] = {
1226353,
},
["Comenda do Rastro da Tempestade"] = {
1226356,
},
["Comenda da 7ª Legião"] = {
1226361,
},
["Comenda dos Ankoanos Lamionda"] = {
1226379,
},
["Comenda da Expedição de Talanji"] = {
1226390,
},
["Comenda dos Voldunai"] = {
1226391,
},
["Comenda da Brigada da Honra"] = {
1226392,
},
["Comenda do Império Zandalari"] = {
1226399,
},
["Comenda dos Libertos"] = {
1226400,
},
["Comenda dos Campeões de Azeroth"] = {
1226403,
},
["Comenda dos Peregrinos Tortollanos"] = {
1226405,
},
["Comenda da Resistência Ferrúgia"] = {
1226410,
},
["Aida, a Pitchula"] = {
1226412,
},
["Comenda do Acordo de Uldum"] = {
1226419,
},
["Lince Imperial Radiante"] = {
1226421,
},
["Coletar Caixote de Armazenamento Abençoado pela Lua"] = {
1226470,
},
["Add Decor 674 To Storage"] = {
1226471,
},
["Coletar Divisória Cenariana"] = {
1226472,
},
["Coletar Cama de Val'sharah de Luxo"] = {
1226473,
},
["Coletar Tapete Cenariano Retangular"] = {
1226474,
},
["[DNT] [AUTOGEN] Collect Cenarion Round Rug - do not use - new asset"] = {
1226475,
},
["Coletar Mesa Kaldorei"] = {
1226476,
},
["Ouriço da Colheita Primaveril"] = {
1226511,
},
["Andarilho do Bosque Encantado"] = {
1226531,
},
["Ouriço da Colheita Invernal"] = {
1226532,
},
["Ouriço da Colheita Outonal"] = {
1226533,
},
["Sobreposição Arcana"] = {
1226724,
},
["Magmera Chama Fria"] = {
1226740,
},
["Uíxi"] = {
1226743,
},
["Tomo Santificado"] = {
1226749,
},
["Grande Corvo do Profeta"] = {
1226760,
},
["Quebrar Farpa de Lumineira"] = {
1226825,
},
["Magmera Vilnata"] = {
1226851,
},
["Magmera Derretida"] = {
1226855,
},
["Magmera Lavanata"] = {
1226856,
},
["Add Decor 714 To Storage"] = {
1226892,
},
["Add Decor 715 To Storage"] = {
1226893,
},
["Add Decor 716 To Storage"] = {
1226894,
},
["Add Decor 717 To Storage"] = {
1226895,
},
["Add Decor 718 To Storage"] = {
1226896,
},
["Add Decor 719 To Storage"] = {
1226897,
},
["Coletar Telescópio de Relicário"] = {
1226898,
},
["Mansel"] = {
1226942,
},
["Grande Corvo do Arquimago"] = {
1226983,
},
["Estandarte da Discórdia"] = {
1227030,
},
["Pódio do Vencedor"] = {
1227063,
},
["Vraumôndega Bolanhesa"] = {
1227066,
},
["Tortirana"] = {
1227076,
},
["Add Decor 721 To Storage"] = {
1227129,
},
["Add Decor 722 To Storage"] = {
1227130,
},
["Add Decor 723 To Storage"] = {
1227131,
},
["Add Decor 724 To Storage"] = {
1227132,
},
["Add Decor 725 To Storage"] = {
1227133,
},
["Isca Caótica"] = {
1227158,
},
["Coletar Lustre de Ferro Forjado"] = {
1227187,
},
["Arauto de Sa'bak"] = {
1227192,
},
["Runa Maior das Estrelas Infinitas"] = {
1227206,
},
["Abençoado de Sa'bak"] = {
1227251,
},
["Runa Maior de Ferida Torrente"] = {
1227288,
},
["Runa Maior do Apêndice Retorcido"] = {
1227294,
},
["Runa Maior do Ritual do Caos"] = {
1227311,
},
["Cria do Caos"] = {
1250138,
},
["Estandarte do Resplendor da Chama"] = {
1227383,
},
["Evocar Órfão de Khaz Algar"] = {
1227498,
},
["Tentáculo Questionável"] = {
1227612,
},
["Dissipador de Sombra"] = {
1227652,
},
["Add Decor 744 To Storage"] = {
1227716,
},
["Reforjar Máscara da Nêmesis"] = {
1227781,
},
["Coletar Caneca de Madeira"] = {
1227826,
},
["Coletar Travessa de Minas e Queijo de Dornic"] = {
1227834,
},
["Coletar Tomo do Niilismo Crepuscular Aberto"] = {
1227842,
},
["Coletar Tomo do Niilismo Crepuscular"] = {
1227844,
},
["Coletar Namoradeira Incontinental Bem-Iluminada"] = {
1227997,
},
["Coletar Sofá do Incontinental Bem Iluminado"] = {
1227998,
},
["Trompa de Guerra Rúnica"] = {
1228128,
},
["Sino Antigo do Badalar Incessante"] = {
1228183,
},
["Sino Amaldiçoado do Badalar Infinito"] = {
1228200,
},
["Indumentária: Vestuário do Arauto d'Espírito"] = {
1228299,
},
["Indumentária: Vestuário do Arauto d'Alma"] = {
1228320,
},
["Indumentária: Vestuário da Runa d'Espírito"] = {
1228323,
},
["Indumentária: Vestuário da Runa d'Alma"] = {
1228326,
},
["Arsenal: Coleção Tocada no Espírito"] = {
1228332,
},
["Arsenal: Coleção Tocada na Alma"] = {
1228334,
},
["Fibra Energizante Pura"] = {
1228338,
},
["Fibra Precisa Pura"] = {
1228342,
},
["Fibra Ágil Pura"] = {
1228343,
},
["Fibra Cronomântica Pura"] = {
1228344,
},
["Lince Marcado pelo Caos"] = {
1228865,
},
["Forro de Seda de Fogo Solar"] = {
1228960,
1241711,
},
["Forro de Arcanotrama"] = {
1228961,
1283697,
},
["Macacão de Alquimia do Artífice Elegante"] = {
1228962,
},
["Chapéu de Culinária do Artífice Elegante"] = {
1228963,
},
["Chapéu de Encantamento do Artífice Elegante"] = {
1228964,
},
["Chapéu de Pescaria do Artífice Elegante"] = {
1228965,
},
["Chapéu de Herborismo do Artífice Elegante"] = {
1228966,
},
["Veste de Alfaiataria do Artífice Elegante"] = {
1228967,
},
["Magilinha de Seda de Fogo Solar"] = {
1228974,
1229437,
1229442,
},
["Magilinha de Arcanotrama"] = {
1228975,
1229453,
1229454,
},
["Magilinha de Linho Brilhante"] = {
1229456,
1229457,
},
["Faixa de Fogo Solar"] = {
1228987,
1241503,
},
["Cordão de Arcanotrama"] = {
1228988,
1241529,
},
["Embraces de Tecido do Competidor Talassiano"] = {
1228989,
},
["Manto de Tecido do Competidor Talassiano"] = {
1228990,
},
["Luvas de Tecido do Competidor Talassiano"] = {
1228991,
},
["Capuz de Tecido do Competidor Talassiano"] = {
1228992,
},
["Perneiras de Tecido do Competidor Talassiano"] = {
1228993,
},
["Faixa de Tecido do Competidor Talassiano"] = {
1228994,
},
["Ombreiras de Tecido do Competidor Talassiano"] = {
1228995,
},
["Botinas de Tecido do Competidor Talassiano"] = {
1228996,
},
["Túnica de Tecido do Competidor Talassiano"] = {
1228997,
},
["Cortinas de Luaprata"] = {
1229000,
},
["Tapete de Telogrus Luxuriante"] = {
1229001,
},
["Almofada de Luaprata Luxuosa"] = {
1229002,
},
["Cama de Luaprata Macia"] = {
1229003,
},
["Coletar Tapete Arredondado Renegado"] = {
1229067,
},
["Morcevil Guarda-sangue"] = {
1229264,
},
["Morcevil Caça-sangue"] = {
1229276,
},
["Morcevil Reanimado"] = {
1229278,
},
["Morcevil Praga-gris"] = {
1229283,
},
["Morcevil Esquecido"] = {
1229286,
},
["Morcevil Repulsivo"] = {
1229288,
},
["Lince Portador"] = {
1229295,
},
["Bocadinho"] = {
1229381,
},
["Petisco"] = {
1229382,
},
["Espada do Competidor Talassiano"] = {
1229630,
},
["Montante do Competidor Talassiano"] = {
1229631,
},
["Espeto do Competidor Talassiano"] = {
1229632,
},
["Talhadeira do Competidor Talassiano"] = {
1229633,
},
["Baluarte do Competidor Talassiano"] = {
1229634,
},
["Máxima do Competidor Talassiano"] = {
1229635,
},
["Faca do Competidor Talassiano"] = {
1229636,
},
["Picareta do Competidor Talassiano"] = {
1229637,
},
["Guarda-braços de Placa do Competidor Talassiano"] = {
1229638,
},
["Cinta de Placa do Competidor Talassiano"] = {
1229639,
},
["Brafoneiras de Placa do Competidor Talassiano"] = {
1229640,
},
["Elmo de Placa do Competidor Talassiano"] = {
1229641,
},
["Manoplas de Placa do Competidor Talassiano"] = {
1229642,
},
["Escarpes de Placa do Competidor Talassiano"] = {
1229643,
},
["Grevas de Placa do Competidor Talassiano"] = {
1229644,
},
["Peitoral de Placa do Competidor Talassiano"] = {
1229645,
},
["Despedida do Magíster"] = {
1229647,
},
["Lâmina de Guerra do Cavaleiro Sangrento"] = {
1229648,
},
["Garra de Floraforja"] = {
1229649,
},
["Faca Ritualística do Magíster"] = {
1229650,
},
["Espada de Mana do Magíster"] = {
1229651,
},
["Misericórdia do Cavaleiro Sangrento"] = {
1229652,
},
["Ímpeto do Cavaleiro Sangrento"] = {
1229653,
},
["Cutelo do Magíster"] = {
1229654,
},
["Machadão de Floraforja"] = {
1229655,
},
["Roda Fogo do Caos"] = {
1229679,
},
["Selim de Mortecicleta de Couro de Javali"] = {
1229680,
},
["Guidão Foice-Crânio"] = {
1229682,
},
["Cristal de Caos Pulsante"] = {
1229690,
},
["Motor Quatro em Linha Forjado no Caos"] = {
1229691,
},
["Sistema de Escapamento de Mortecicleta"] = {
1229702,
},
["Óculos de Tecido do Competidor Talassiano"] = {
1229908,
},
["Optometria de Couro do Competidor Talassiano"] = {
1229909,
},
["Visor de Malha do Competidor Talassiano"] = {
1229910,
},
["Guarda de Placa do Competidor Talassiano"] = {
1229911,
},
["Manilhas de Tecido do Competidor Talassiano"] = {
1229912,
},
["Embraces de Couro do Competidor Talassiano"] = {
1229913,
},
["Elos de Malha do Competidor Talassiano"] = {
1229914,
},
["Braceletes de Placa do Competidor Talassiano"] = {
1229915,
},
["Chaveiro da Sorte"] = {
1246298,
1246299,
},
["Detonadores de Tornozelo Cinéticos"] = {
1246302,
1246308,
},
["P51U, Filhotinho Sossegado"] = {
1259648,
},
["B1P, Calcinador de Almas"] = {
1246309,
},
["Vínculo Anímico de Emergência"] = {
1259644,
1259646,
},
["Missiva Talassiana da Destreza"] = {
1230043,
},
["Missiva Talassiana da Percepção"] = {
1230044,
},
["Missiva Talassiana da Finesse"] = {
1230045,
},
["Missiva Talassiana da Velocidade de Criação"] = {
1230046,
},
["Missiva Talassiana da Multicriação"] = {
1230047,
},
["Missiva Talassiana da Desenvoltura"] = {
1230048,
},
["Missiva Talassiana da Engenhosidade"] = {
1230049,
},
["Runa Vantus: Resplandecente"] = {
1276340,
1276471,
},
["Contrato: A Corte de Luaprata"] = {
1230051,
1241690,
1241691,
},
["Contrato: A Tribo Amani"] = {
1230052,
1241981,
1241984,
},
["Contrato: Os Hara'ti"] = {
1230053,
1241982,
1241985,
},
["Contrato: A Singularidade"] = {
1230054,
1241983,
1241986,
},
["Lâmpada do Competidor Talassiano"] = {
1230064,
},
["Cajado do Competidor Talassiano"] = {
1230065,
},
["Pilar do Competidor Talassiano"] = {
1230066,
},
["Emblema do Competidor Talassiano"] = {
1230067,
},
["Insígnia de Diligência do Competidor Talassiano"] = {
1230068,
},
["Medalhão do Competidor Talassiano"] = {
1230069,
},
["Obter Medida: Maioral da Briga"] = {
1230131,
},
["Obter Medida: Mais Longa Série de Sobrevivência"] = {
1230133,
},
["Obter Medida: Tempo Mais Longo sob Holofotes"] = {
1230134,
},
["Obter Medida: Máximo de Metros Percorridos"] = {
1230135,
},
["Obter Medida: Bom de Briga"] = {
1230136,
},
["Obter Medida: Duração de Série de Sobrevivência Atual"] = {
1230138,
},
["Obter Medida: Tempo nos Holofotes"] = {
1230139,
},
["Obter Medida: Metros Percorridos na Última Partida"] = {
1230140,
},
["Grilhões da Alma do Observador"] = {
1230281,
1230285,
1231065,
},
["Diamante do Canto Eterno Poderoso"] = {
1230470,
},
["Diamante do Canto Eterno Telúrico"] = {
1230471,
},
["Diamante do Canto Eterno Estoico"] = {
1230472,
},
["Diamante do Canto Eterno Indecifrável"] = {
1230473,
},
["Íris Focalizadora Prismática"] = {
1230477,
1251906,
},
["Bandoleira de Gemas Estabilizadora"] = {
1230478,
1251905,
},
["Elo do Adorador dos Loas"] = {
1230479,
1251904,
},
["Sinete das Bênçãos Azerothianas"] = {
1230487,
1251902,
},
["Torque de Fênix Talassiana"] = {
1230488,
1251815,
},
["Cristal do Encantador Sin'dorei"] = {
1230495,
},
["Lupas do Joalheiro Sin'dorei"] = {
1230496,
},
["Lupa para Destros Aprimorada"] = {
1230497,
},
["Óculos do Escriba Sin'dorei"] = {
1230498,
},
["Cálice do Monologuista"] = {
1235258,
},
["Heliotropo Determinado"] = {
1230500,
},
["Heliotropo Cognitivo"] = {
1230501,
},
["Heliotropo Perpétuo"] = {
1230502,
},
["Sinete do Competidor Talassiano"] = {
1230503,
},
["Amuleto do Competidor Talassiano"] = {
1230504,
},
["Miúdo"] = {
1230550,
},
["Pacote de Brasões Etéreos Rúnicos"] = {
1230660,
},
["Algibeira de Brasões Etéreos Entalhados"] = {
1230662,
},
["Bolsa de Brasões Etéreos Desgastados"] = {
1230663,
},
["Aglomerado Glorioso de Brasões Etéreos Dourados"] = {
1230665,
},
["Pacote Comemorativo de Brasões Etéreos Rúnicos"] = {
1230667,
},
["Algibeira Triunfante de Brasões Etéreos Entalhados"] = {
1230668,
},
["Add [DNT] Test Standing Lamp to storage"] = {
1230677,
},
["Add [DNT] Test Folk Plain Door to storage"] = {
1230678,
},
["Add [DNT] Test Rugged Fireplace to storage"] = {
1230679,
},
["Add [DNT] Test Folk Small Chandelier to storage"] = {
1230680,
},
["Add [DNT] Test Folk Large Chandelier to storage"] = {
1230681,
},
["Pés Ligeiros da Travessa do Assassino"] = {
1230766,
1237362,
},
["Paliçada do Cavaleiro Comandante"] = {
1230767,
1237608,
},
["Anzol da Travessa do Assassino"] = {
1230768,
1250529,
},
["Martelo do Ferreiro Forjado em Sol"] = {
1230769,
},
["Preservação da Luz"] = {
1235568,
},
["Poção da Imprudência"] = {
1230859,
1236994,
},
["Grogue da Impulsividade Desenfreada"] = {
1236998,
},
["Poção dos Sonhos Devorados"] = {
1239479,
},
["Poção do Fanatismo"] = {
1238443,
},
["Extrato Amani"] = {
1230864,
1263074,
},
["Poção de Mana Fundida com Luz"] = {
1236648,
},
["Poção de Vida de Luaprata"] = {
1234768,
},
["Potencial da Luz"] = {
1236616,
},
["Frasco de Finesse Haranir"] = {
1236767,
},
["Tubo de Engenhosidade Haranir"] = {
1239755,
},
["Frasco da Percepção Haranir"] = {
1230873,
1236763,
},
["Frasco da Resistência Talassiana"] = {
1235057,
},
["Frasco dos Magísteres"] = {
1235108,
},
["Frasco dos Cavaleiros Sangrentos"] = {
1235110,
},
["Frasco do Sol Partido"] = {
1235111,
},
["Frasco Cruel da Honra Talassiana"] = {
1230883,
1239355,
},
["Pedra do Alquimista do Magíster"] = {
1280591,
},
["Coletar Barril de Elodor"] = {
1230952,
},
["Coletar Caixote Argussiano"] = {
1230953,
},
["Coletar Tapete Retangular de Lordaeron"] = {
1230972,
},
["Coletar Braseiro Espinhoso Renegado"] = {
1230976,
},
["Coletar Braseiro Espinhoso Renegado Grande"] = {
1230977,
},
["Oferecer Brinquedo Artesanal"] = {
1231045,
},
["Isca de Devorastro Enrolado"] = {
1231090,
},
["Bateria K'areshi Esgotada"] = {
1231099,
1231107,
},
["Patalépida"] = {
1231110,
},
["Mortalha de Mana Encobertante"] = {
1231217,
},
["Proteção de Mana Encobertante"] = {
1231220,
},
["Câmera S.E.L.F.I.E. Apropriada"] = {
1231357,
},
["Coletar Cadeira Acolchoada Elegante"] = {
1231527,
},
["Coletar Banqueta Acolchoada Elegante"] = {
1231528,
},
["Coletar Cômoda de Madeira Elegante"] = {
1231531,
},
["Coletar Mesa de Canto Pequena Elegante"] = {
1231532,
},
["Coletar Cavalete de Armas Ornado"] = {
1231533,
},
["Coletar Barril Élfico Elegante"] = {
1231534,
},
["Coletar Caixote de Madeira Élfico Aberto"] = {
1231536,
},
["[DNT] [AUTOGEN] Collect Open Elegant Elven Barrel - DO NOT USE - duplicate"] = {
1231537,
},
["Miniatura de Jardim Arenoso de Reshii"] = {
1231665,
},
["Indumentária: Ataduras do Voz-das-runas"] = {
1231729,
},
["Indumentária: Manteletes Tempestinatos"] = {
1231730,
},
["Indumentária: Capas de Caçador da Legião"] = {
1231731,
},
["Indumentária: Mantos do Combatente Perdido"] = {
1231732,
},
["Indumentária: Mantos do Gladiador Perdido"] = {
1231733,
},
["Indumentária: Mortalhas de Azj'Aqir"] = {
1231734,
},
["Indumentária: Clâmides de Pelame Druídico"] = {
1231735,
},
["Indumentária: Mortalhas das Serpes Mortais Perdidas"] = {
1231736,
},
["Indumentária: Mantos do Guerreiro Vil"] = {
1231737,
},
["Indumentária: Mantos do Gladiador de Pele de Ferro"] = {
1231738,
},
["Indumentária: Mantos do Saber Sedoso"] = {
1231739,
},
["Indumentária: Capas Sedosas da Melhor Qualidade de Dalaran"] = {
1231740,
},
["Indumentária: Clâmides da Noite Devoradora"] = {
1231741,
},
["Indumentária: Clâmides de Ornato Eredar"] = {
1231742,
},
["Indumentária: Mantos do Mata-demônio Argussiano"] = {
1231743,
},
["Indumentária: Mantos da Guarda Antorana"] = {
1231744,
},
["Indumentária: Capas de Batalha Eredar"] = {
1231745,
},
["Indumentária: Mantos das Montanhas Verdes"] = {
1231746,
},
["Pedra-chave Fragmentada"] = {
1231856,
},
["Coletar Tapete de Salão de Ventobravo"] = {
1231895,
},
["Arsenal: Conjunto de Armas da Guarda de Ventobravo para Crianças"] = {
1231936,
},
["Arsenal: Conjunto de Armas da Guarda de Orgrimmar para Crianças"] = {
1231938,
},
["Xy'buchi Desprendido"] = {
1231999,
},
["Fita Preferida de Soposo"] = {
1232024,
},
["Vestuário Preparado para Borrasca"] = {
1232072,
},
["Vestuário de Bruma Cingido"] = {
1232075,
},
["Vestuário de Dia de Chuva"] = {
1232081,
},
["Vestuário Impermeável"] = {
1232085,
},
["Espaldares do Primeiro Sátiro"] = {
1232194,
},
["Umbracom Importações"] = {
1232229,
},
["Retaliação Temporal"] = {
1234418,
1234419,
1234420,
1234421,
},
["Indumentária: Conjunto de Moletom da Meia-noite"] = {
1232362,
},
["Indumentária: Conjunto de Moletom Lazúli"] = {
1232368,
},
["Indumentária: Conjunto de Moletom Sépia"] = {
1232370,
},
["Indumentária: Conjunto de Moletom Gramado"] = {
1232371,
},
["Indumentária: Conjunto de Moletom Neblinoso"] = {
1232372,
},
["Indumentária: Conjunto de Moletom Profundo"] = {
1232373,
},
["Indumentária: Conjunto de Moletom Camuflado"] = {
1232374,
},
["Indumentária: Conjunto de Moletom Atijolado"] = {
1232375,
},
["Indumentária: Conjunto de Moletom Vivaz"] = {
1232439,
},
["Indumentária: Conjunto de Moletom Desbotado"] = {
1232440,
},
["Indumentária: Conjunto de Moletom Cenoura"] = {
1232441,
},
["Indumentária: Conjunto de Moletom Rosado"] = {
1232443,
},
["Indumentária: Conjunto de Moletom Ameixa"] = {
1232444,
},
["Indumentária: Conjunto de Moletom Carmesim"] = {
1232445,
},
["Indumentária: Conjunto de Moletom Violeta"] = {
1232446,
},
["Indumentária: Conjunto de Moletom Aquático"] = {
1232447,
},
["Indumentária: Conjunto de Moletom Nevado"] = {
1232448,
},
["Indumentária: Conjunto de Moletom Ensolarado"] = {
1232449,
},
["Lembrança das Eras"] = {
1232494,
1232497,
1232499,
1232502,
1232504,
1233308,
1233309,
1233310,
1233311,
1233312,
1233313,
1233314,
1233315,
1233316,
1233317,
1233318,
1233322,
1233323,
1233324,
1233325,
1233326,
1233327,
1233328,
1233329,
1233330,
1233331,
1233332,
1233333,
1233334,
1233335,
1233336,
1233337,
},
["Preparando Balão de Ar Quente do Festival"] = {
1232535,
},
["Esquife do Mar Lazúli"] = {
1232666,
},
["Seda Viva de Fian'dhar"] = {
1232719,
1232721,
},
["Comando do Rei do Nexus"] = {
1232776,
},
["Forja Ritual de Araz"] = {
1232797,
1232802,
},
["[DNT] Loot Bronze Simulacrum"] = {
1232939,
},
["Purificação do Bando de Guerra"] = {
1232960,
1232961,
},
["Carga de Porcas e Parafusos"] = {
1233115,
},
["Iluminante Entrópico"] = {
1233132,
},
["Recipiente de Raiz-presa"] = {
1233133,
},
["Incensório Fumassol"] = {
1233135,
},
["Pedra de Fenda"] = {
1233136,
},
["Agentes de Preservação Haranir"] = {
1233137,
},
["Fonte do Pináculo de Luaprata"] = {
1233138,
},
["Galhardete da Lenda Astral"] = {
1233142,
},
["Runa Maior da Devastação do Crepúsculo"] = {
1233223,
},
["Dispositivo de Informações Seguras Confiável"] = {
1233262,
1233515,
1236137,
1236138,
},
["Runa Inferior do Caos Ecoante"] = {
1233355,
},
["Runa Inferior das Estrelas Infinitas"] = {
1233375,
},
["Núcleo Arcano Erradicante"] = {
1233384,
},
["Runa Inferior da Ferida Torrente"] = {
1233385,
},
["Runa Inferior do Apêndice Retorcido"] = {
1233392,
},
["Runa Inferior do Ritual do Caos"] = {
1233394,
},
["K'arroc Umbrático"] = {
1233511,
},
["Celerasa K'arroc"] = {
1233516,
},
["K'arroc Lavanda"] = {
1233518,
},
["Criar Equipamentos Essenciais"] = {
1233528,
},
["O Congelador de Ossos"] = {
1233542,
},
["Rastejante do Caos Rubi"] = {
1233546,
},
["Rastejante do Caos Acidífero"] = {
1233547,
},
["Prisméter Inexorável"] = {
1233553,
1233556,
},
["Azulino"] = {
1233559,
},
["Costadura Curioso"] = {
1233561,
},
["Arco Etéreo Fásico"] = {
1235082,
},
["[DNT] Equip Artifact"] = {
1233913,
},
["[DNT] Remix Artifact Weapon"] = {
1233922,
},
["Cascata Carmesim de Lana'thel"] = {
1233925,
},
["Coletar Tapete de Pele de Urso de Loch Modan"] = {
1234094,
},
["Coletar Banco de Madeira Resistente"] = {
1234097,
},
["Desmascarar Ilusão"] = {
1248257,
},
["[DNT] Artifact Weapon"] = {
1263415,
},
["Fortitude Altamontesa"] = {
1234286,
1234433,
1234434,
1234435,
},
["Falcodrago Asa do Caos"] = {
1234303,
},
["Falcodrago Asa da Luz"] = {
1234305,
},
["Eu Sou Minhas Cicatrizes!"] = {
1234358,
1234359,
1234360,
1234361,
},
["Toque da Malícia"] = {
1234363,
1234364,
1234365,
1234366,
},
["Mrrmgmrl Grmmlmglrg"] = {
1234411,
},
["Magias Voláteis"] = {
1234413,
1234414,
1234415,
1234416,
},
["Almas Crocitantes"] = {
1234428,
1234429,
1234430,
1234431,
},
["Portal Etéreo Atado com Mana"] = {
1234526,
},
["Comestrela Desatado"] = {
1234573,
},
["Asa da Esperança"] = {
1234588,
},
["Pena da Ruína"] = {
1234591,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_Bench01.m2 - DUPLICATE do not use"] = {
1234604,
},
["Coletar Cavalete de Armas de Chão Ornado"] = {
1234621,
},
["Coletar Cadeira Haranir Robusta"] = {
1234623,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Furniture_Chair01_SitMedium.m2"] = {
1234624,
},
["Coletar Tapete de Dazar'alor Vermelho"] = {
1234634,
},
["[DNT] [AUTOGEN] Add Decor 1171 To Storage"] = {
1234637,
},
["Coletar Lanterna de Canto Eterno com Gemas"] = {
1234639,
},
["Coletar Tapete de Dazar'alor Azul"] = {
1234646,
},
["Coletar Cavalete de Armas Zandalari"] = {
1234663,
},
["Pilar de Defesa Etérea"] = {
1238119,
},
["Fragmentos de Cristal de Reshii"] = {
1234687,
},
["Esforços dos Ren'dorei"] = {
1234710,
},
["Antena Astral"] = {
1234714,
},
["Rastejante do Caos Cruel"] = {
1234820,
1234821,
},
["Ixthal, o Observínio"] = {
1234822,
},
["Corcel Gélido da Banshee"] = {
1234859,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Structure_Fountain01.m2 - DUPLICATE do not use"] = {
1234882,
},
["Aprimoramento Etéreo"] = {
1234969,
},
["Grrloc Grandioso"] = {
1234971,
},
["Núcleo Caótico Diamantino"] = {
1234996,
},
["Estilhaços do Caos"] = {
1235136,
},
["1237974"] = {
1235169,
},
["Coletar Tapete Élfico Circular"] = {
1235196,
},
["Coletar Tapete Élfico Retangular"] = {
1235197,
},
["Abraço da Atalmas"] = {
1235218,
1235425,
},
["Filamento de Anomalia"] = {
1235221,
1235485,
},
["Marca da Cólera Incessante"] = {
1235225,
},
["Surpresa do Kit do Aventureiro de Khaz Algar"] = {
1235243,
},
["Indumentária: Vestuário Profético do Grande Mestre"] = {
1235265,
},
["Gritos de um Céu Esquecido"] = {
1235272,
},
["Indumentária: Vestuário Profundo do Grande Mestre"] = {
1235277,
},
["Indumentária: Vestuário Régio do Grande Mestre"] = {
1235280,
},
["Indumentária: Vestuário Fúmeo do Grande Mestre"] = {
1235282,
},
["Coletar Roda d'Água Tauren"] = {
1235288,
},
["Floração de Aquário"] = {
1235333,
},
["Signo da Caçada Cósmica"] = {
1235360,
},
["Açoite Místico de Naazindhri"] = {
1235387,
},
["Jubilante Boneco de Neve"] = {
1235401,
},
["Graça de Reshii"] = {
1235409,
1254904,
1254905,
1254906,
},
["Coletar Mesa da Inframina Retangular"] = {
1235431,
},
["Coletar Mesa de Chefe de Cartel Chiquetosa"] = {
1235440,
},
["Coletar Tapete Listra-de-zevra"] = {
1235446,
},
["Coletar Baú de Madeira Reforçado"] = {
1235453,
},
["Coletar Tapete Áspero Tauren"] = {
1235454,
},
["Coletar Tapete do Platô dos Anciãos"] = {
1235455,
},
["Coletar Cortinas de Luaprata Amarradas à Esquerda"] = {
1235456,
},
["Coletar Cortinas de Luaprata Amarradas à Direita"] = {
1235457,
},
["Isca da Floração"] = {
1235484,
},
["Núcleo que Tudo Devora"] = {
1235500,
},
["Águia de Alta Montanha Nevada"] = {
1235513,
},
["Coletar Moinho Tauren"] = {
1235521,
},
["Projetor Pérfido"] = {
1235557,
1244636,
},
["Indumentária: Coleção Emplumada do Arquimago"] = {
1235693,
},
["Indumentária: Coleção Emplumada do Profeta"] = {
1235696,
},
["Coletar Divã Acolchoado Elegante"] = {
1235725,
},
["Tabuleiro Profético do Grande Mestre"] = {
1235756,
},
["Tabuleiro Profundo do Grande Mestre"] = {
1235763,
},
["Pilar Etéreo"] = {
1235780,
},
["Enxertado com Sombra"] = {
1250729,
},
["Tabuleiro Régio do Grande Mestre"] = {
1235803,
},
["Tabuleiro Fúmeo do Grande Mestre"] = {
1235806,
},
["Corcel Grotesco da Renegada"] = {
1235817,
},
["Corcel da Banshee Ululante"] = {
1235819,
},
["Ginete Amaldiçoado pela Fé"] = {
1235820,
},
["[DNT] - Destroy Item & remove auras - Pretzel Bag"] = {
1235863,
1240503,
},
["Mage Spellslinger 11.2 Class Set 2pc"] = {
1235959,
},
["Mage Sunfury 11.2 Class Set 2pc"] = {
1235962,
},
["Mage Frostfire 11.2 Class Set 2pc"] = {
1235963,
},
["Mage Spellslinger 11.2 Class Set 4pc"] = {
1235964,
},
["Mage Sunfury 11.2 Class Set 4pc"] = {
1235965,
},
["Mage Frostfire 11.2 Class Set 4pc"] = {
1235966,
},
["Contrato: Truste K'areshi"] = {
1235985,
1235987,
1235988,
1236170,
},
["Encantamento da Marca de Nalorakk - Torso"] = {
1236054,
},
["Encantamento de Bagata Sorvedora - Elmo"] = {
1236055,
},
["Encantamento de Bagata Sorvedora Potencializada - Elmo"] = {
1236056,
},
["Encantamento de Destreza do Lince - Botas"] = {
1236057,
},
["Encantamento de Maestria Amani - Anel"] = {
1236058,
},
["Encantamento de Olhos da Águia - Anel"] = {
1236059,
},
["Encantamento de Maestria de Zul'jin - Anel"] = {
1236060,
},
["Encantamento do Voo da Águia - Ombros"] = {
1236061,
},
["Encantamento da Rapidez de Akil'zon - Ombros"] = {
1236062,
},
["Encantamento de Percepção Amani - Ferramenta"] = {
1236063,
},
["Encantamento de Desenvoltura Amani - Ferramenta"] = {
1236064,
},
["Encantamento de Força de Halazzi - Arma"] = {
1236065,
},
["Encantamento de Precisão de Jan'alai - Arma"] = {
1236066,
},
["Encantamento de Raiva Incontrolada - Arma"] = {
1236067,
},
["Encantamento da Marca do Guardirraiz - Torso"] = {
1236068,
},
["Encantamento da Marca da Alma do Mundo - Torso"] = {
1236069,
},
["Encantamento da Bênção da Velocidade - Elmo"] = {
1236070,
},
["Encantamento da Bênção da Velocidade Potencializada - Elmo"] = {
1236071,
},
["Encantamento das Raízes de Shaladrassil - Botas"] = {
1236072,
},
["Encantamento da Cólera da Natureza - Anel"] = {
1236073,
},
["Encantamento da Fúria da Natureza - Anel"] = {
1236074,
},
["Encantamento da Graça da Natureza - Ombros"] = {
1236075,
},
["Encantamento da Graça de Amirdrassil - Ombros"] = {
1236076,
},
["Encantamento de Finesse Haranir - Ferramenta"] = {
1236077,
},
["Encantamento de Multicriação Haranir - Ferramenta"] = {
1236078,
},
["Encantamento de Berço da Alma do Mundo - Arma"] = {
1236079,
},
["Encantamento de Égide da Alma do Mundo - Arma"] = {
1236080,
},
["Encantamento de Tenacidade da Alma do Mundo - Arma"] = {
1236081,
},
["Encantamento da Marca do Magíster - Torso"] = {
1236082,
},
["Encantamento da Runa da Evasão - Elmo"] = {
1236083,
},
["Encantamento da Runa da Evasão Potencializada - Elmo"] = {
1236084,
},
["Encantamento da Caça do Andarilho - Botas"] = {
1236085,
},
["Encantamento da Aceleração Talassiana - Anel"] = {
1236086,
},
["Encantamento da Versatilidade Talassiana - Anel"] = {
1236087,
},
["Encantamento da Diligência de Luaprata - Anel"] = {
1236088,
},
["Encantamento da Tenacidade de Luaprata - Anel"] = {
1236089,
},
["Encantamento da Recuperação Talassiana - Ombros"] = {
1236090,
},
["Encantamento da Recomposição de Luaprata - Ombros"] = {
1236091,
},
["Encantamento de Destreza Sin'dorei - Ferramenta"] = {
1236092,
},
["Encantamento da Engenhosidade Ren'dorei - Ferramenta"] = {
1236093,
},
["Encantamento das Chamas dos Sin'dorei - Arma"] = {
1236094,
},
["Encantamento da Acuidade dos Ren'dorei - Arma"] = {
1236095,
},
["Encantamento da Maestria Arcana - Arma"] = {
1236097,
},
["Adorno Ilusório - Luz Florescente"] = {
1236098,
1291455,
1291459,
},
["Adorno Ilusório - Abraço da Natureza"] = {
1236099,
1291464,
1291466,
},
["Adorno Ilusório - Maculado pelo Caos"] = {
1236100,
1291460,
1291465,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Storage_Rowboat01.m2"] = {
1236248,
},
["Coletar Mesa Elegante Retangular"] = {
1236249,
},
["Death Knight Deathbringer 11.2 Class Set 2pc"] = {
1236253,
},
["Death Knight Deathbringer 11.2 Class Set 4pc"] = {
1236254,
},
["Death Knight San'layn 11.2 Class Set 2pc"] = {
1236259,
},
["Death Knight San'layn 11.2 Class Set 4pc"] = {
1236260,
},
["Serpente Sapiente de Shaohao"] = {
1236262,
},
["Indumentária: Vestuário do Contrabandista Grimpagris"] = {
1236309,
},
["Ver Próxima Aventura"] = {
1258142,
},
["Druid Druid of the Claw 11.2 Class Set 4pc"] = {
1236330,
},
["Druid Druid of the Claw 11.2 Class Set 2pc"] = {
1236331,
},
["Druid Elune's Chosen 11.2 Class Set 2pc"] = {
1236332,
},
["Druid Elune's Chosen 11.2 Class Set 4pc"] = {
1236333,
},
["Druid Keeper of the Grove 11.2 Class Set 2pc"] = {
1236334,
},
["Druid Keeper of the Grove 11.2 Class Set 4pc"] = {
1236336,
},
["Druid Wildstalker 11.2 Class Set 2pc"] = {
1236337,
},
["Druid Wildstalker 11.2 Class Set 4pc"] = {
1236338,
},
["Death Knight Rider of the Apocalypse 11.2 Class Set 2pc"] = {
1236355,
},
["Death Knight Rider of the Apocalypse 11.2 Class Set 4pc"] = {
1236356,
},
["Demon Hunter Aldrachi Reaver 11.2 Class Set 2pc"] = {
1236358,
},
["Demon Hunter Aldrachi Reaver 11.2 Class Set 4pc"] = {
1236360,
},
["Demon Hunter Fel-Scarred 11.2 Class Set 2pc"] = {
1236361,
},
["Demon Hunter Fel-Scarred 11.2 Class Set 4pc"] = {
1236362,
},
["Evoker Flameshaper 11.2 Class Set 2pc"] = {
1236364,
},
["Evoker Flameshaper 11.2 Class Set 4pc"] = {
1236365,
},
["Evoker Scalecommander 11.2 Class Set 2pc"] = {
1236366,
},
["Evoker Scalecommander 11.2 Class Set 4pc"] = {
1236367,
},
["Evoker Chronowarden 11.2 Class Set 2pc"] = {
1236368,
},
["Evoker Chronowarden 11.2 Class Set 4pc"] = {
1236369,
},
["Hunter Dark Ranger 11.2 Class Set 2pc"] = {
1236370,
},
["Hunter Dark Ranger 11.2 Class Set 4pc"] = {
1236371,
},
["Hunter Pack Leader 11.2 Class Set 2pc"] = {
1236372,
},
["Hunter Pack Leader 11.2 Class Set 4pc"] = {
1236373,
},
["Hunter Sentinel 11.2 Class Set 2pc"] = {
1236374,
},
["Hunter Sentinel 11.2 Class Set 4pc"] = {
1236375,
},
["Monk Master of Harmony 11.2 Class Set 2pc"] = {
1236377,
},
["Monk Master of Harmony 11.2 Class Set 4pc"] = {
1236378,
},
["Monk Shado-Pan 11.2 Class Set 2pc"] = {
1236379,
},
["Monk Shado-Pan 11.2 Class Set 4pc"] = {
1236380,
},
["Monk Conduit of the Celestials 11.2 Class Set 2pc"] = {
1236381,
},
["Monk Conduit of the Celestials 11.2 Class Set 4pc"] = {
1236382,
},
["Paladin Herald of the Sun 11.2 Class Set 2pc"] = {
1236383,
},
["Paladin Herald of the Sun 11.2 Class Set 4pc"] = {
1236384,
},
["Paladin Lightsmith 11.2 Class Set 2pc"] = {
1236389,
},
["Paladin Lightsmith 11.2 Class Set 4pc"] = {
1236390,
},
["Paladin Templar 11.2 Class Set 2pc"] = {
1236391,
},
["Paladin Templar 11.2 Class Set 4pc"] = {
1236392,
},
["Priest Oracle 11.2 Class Set 2pc"] = {
1236394,
},
["Priest Oracle 11.2 Class Set 4pc"] = {
1236395,
},
["Priest Voidweaver 11.2 Class Set 2pc"] = {
1236396,
},
["Priest Voidweaver 11.2 Class Set 4pc"] = {
1236397,
},
["Priest Archon 11.2 Class Set 2pc"] = {
1236398,
},
["Priest Archon 11.2 Class Set 4pc"] = {
1236399,
},
["Rogue Deathstalker 11.2 Class Set 2pc"] = {
1236400,
},
["Rogue Deathstalker 11.2 Class Set 4pc"] = {
1236401,
},
["Rogue Fatebound 11.2 Class Set 2pc"] = {
1236402,
},
["Rogue Fatebound 11.2 Class Set 4pc"] = {
1236403,
},
["Rogue Trickster 11.2 Class Set 2pc"] = {
1236404,
},
["Rogue Trickster 11.2 Class Set 4pc"] = {
1236405,
},
["Shaman Farseer 11.2 Class Set 2pc"] = {
1236406,
},
["Shaman Farseer 11.2 Class Set 4pc"] = {
1236407,
},
["Shaman Stormbringer 11.2 Class Set 2pc"] = {
1236408,
},
["Shaman Stormbringer 11.2 Class Set 4pc"] = {
1236409,
},
["Shaman Totemic 11.2 Class Set 2pc"] = {
1236410,
},
["Shaman Totemic 11.2 Class Set 4pc"] = {
1236411,
},
["Warlock Hellcaller 11.2 Class Set 2pc"] = {
1236413,
},
["Warlock Hellcaller 11.2 Class Set 4pc"] = {
1236414,
},
["Warlock Soul Harvester 11.2 Class Set 2pc"] = {
1236415,
},
["Warlock Soul Harvester 11.2 Class Set 4pc"] = {
1236416,
},
["Warlock Diabolist 11.2 Class Set 2pc"] = {
1236417,
},
["Warlock Diabolist 11.2 Class Set 4pc"] = {
1236418,
},
["Warrior Colossus 11.2 Class Set 2pc"] = {
1236419,
},
["Warrior Colossus 11.2 Class Set 4pc"] = {
1236420,
},
["Warrior Mountain Thane 11.2 Class Set 2pc"] = {
1236421,
},
["Warrior Mountain Thane 11.2 Class Set 4pc"] = {
1236422,
},
["Warrior Slayer 11.2 Class Set 2pc"] = {
1236423,
},
["Warrior Slayer 11.2 Class Set 4pc"] = {
1236424,
},
["Encanto Espirituoso - Haranir"] = {
1236464,
},
["Bastão de Tório Ofuscante Rúnico"] = {
1236488,
},
["Óleo de Fênix Talassiano"] = {
1237006,
1237008,
},
["Óleo da Aurora"] = {
1237001,
1237002,
},
["Gume Encantado do Contrabandista"] = {
1236493,
1237003,
1237004,
},
["Coletar Mesa de Amendoeira Elegante"] = {
1236505,
},
["Envolto em Caos"] = {
1236551,
},
["Poção de Rejuvenescimento Básica"] = {
1236590,
},
["Minirradar S4qu3"] = {
1236623,
},
["Relíquia da Libertação"] = {
1236645,
},
["Indumentária: Vestuário do Contrabandista da Vela Sangrenta"] = {
1236651,
},
["Indumentária: Coleção Gélida da Banshee"] = {
1236660,
},
["Indumentária: Coleção Grotesca da Renegada"] = {
1236661,
},
["Indumentária: Coleção da Banshee Ululante"] = {
1236662,
},
["Indumentária: Vestimenta Amaldiçoada pela Fé"] = {
1236663,
},
["Indumentária: Vestuário do Pescador de Água Parada"] = {
1236676,
},
["Núcleo Potencializado"] = {
1272071,
},
["Indumentária: Induto de Navegação da Frota Dourada"] = {
1236826,
},
["Cartão de Memória do Dispositivo de Informações Seguras Confiável"] = {
1236836,
},
["Coletar Cerca Órquica"] = {
1236854,
},
["Coletar Mesa do Arquiteto da Muralha de Gelo"] = {
1236855,
},
["Coletar Mesa de Planejamento do Senhor da Guerra Órquico"] = {
1236856,
},
["Coletar Bancada de Trabalho do Brado Guerreiro"] = {
1236857,
},
["Coletar Barril Listrado Órquico"] = {
1236858,
},
["Coletar Barril de Vinho"] = {
1236859,
},
["Coletar Caixote de Transporte de Madeira"] = {
1236860,
},
["Coletar Brinquedos de Ginete do Filhote"] = {
1236861,
},
["Coletar Banquinho de Lenhador Órquico"] = {
1236862,
},
["Coletar Banquinho Listrado do Lobo do Gelo"] = {
1236863,
},
["Coletar Leito Órquico"] = {
1236864,
},
["Coletar Balde de Trabalho do Peão"] = {
1236865,
},
["Coletar Grelha do Cozinheiro de Zuldazar"] = {
1236866,
},
["Coletar Prateleira de Parede Zandalari"] = {
1236867,
},
["Indumentária: Estilo do Mercador do Zocalo"] = {
1236868,
},
["Runa Vantus: Manaforja Ômega"] = {
1236886,
1236887,
1236888,
1236908,
},
["Filhote de Falcostruz"] = {
1236986,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_Workbench01.m2"] = {
1237018,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_GrindingWheel01.m2"] = {
1237019,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_GrindingWheel02.m2"] = {
1237020,
},
["Coletar Receptáculo do Ossuário Uivante"] = {
1237022,
},
["Coletar Urna Assombrada Mística de Trambik"] = {
1237023,
},
["Coletar Urna Amani Esquecida"] = {
1237024,
},
["Coletar Urna Ritualística Amani Quebrada"] = {
1237025,
},
["Coletar Urna Trólica Purificada"] = {
1237028,
},
["Coletar Urna Funerária Amani Rachada"] = {
1237029,
},
["Coletar Urna Ritualística Amani Arruinada"] = {
1237030,
},
["Coletar Urna Ritualística Amani Estilhaçada"] = {
1237031,
},
["Definir Mapa da Pedra-chave: Ecodomo Al'dani"] = {
1237145,
},
["Acrescentar Afixo de Pedra-chave: Areias do Tempo"] = {
1237331,
},
["Raposinha K'areshi - Alaranjada"] = {
1237372,
},
["Caudespinho Viridiano"] = {
1237377,
},
["Caudespinho Bom de Briga"] = {
1237379,
},
["Defletores do Andarilho das Fileiras"] = {
1237486,
},
["Segurança do Andarilho das Fileiras"] = {
1237487,
},
["Guantes Velozes do Andarilho das Fileiras"] = {
1237488,
},
["Faixa de Bagatame"] = {
1237489,
},
["Botas de Couro do Competidor Talassiano"] = {
1237490,
},
["Peito d'Armas de Couro do Competidor Talassiano"] = {
1237491,
},
["Luvas de Couro do Competidor Talassiano"] = {
1237492,
},
["Máscara de Couro do Competidor Talassiano"] = {
1237493,
},
["Calçotes de Couro do Competidor Talassiano"] = {
1237494,
},
["Ombreiras de Couro do Competidor Talassiano"] = {
1237495,
},
["Cinto de Couro do Competidor Talassiano"] = {
1237496,
},
["Munhequeiras de Couro do Competidor Talassiano"] = {
1237497,
},
["Ataduras de Raiz da Árvore do Mundo"] = {
1237498,
},
["Guantes da General-patrulheira"] = {
1237515,
},
["Embraces Lançadores de Machado"] = {
1237516,
},
["Guarda-tronco do Conservador de Mundos"] = {
1237517,
},
["Sapatiraiz do Conservador de Mundos"] = {
1237518,
},
["Arvofecho do Conservador de Mundos"] = {
1237519,
},
["Túnica Encadeada do Competidor Talassiano"] = {
1237520,
},
["Pisoteadores Encadeados do Competidor Talassiano"] = {
1237521,
},
["Guantes Encadeados do Competidor Talassiano"] = {
1237522,
},
["Capucho Encadeado do Competidor Talassiano"] = {
1237523,
},
["Perneiras Encadeadas do Competidor Talassiano"] = {
1237524,
},
["Palas Encadeadas do Competidor Talassiano"] = {
1237525,
},
["Cinturão Encadeado do Competidor Talassiano"] = {
1237526,
},
["Manilhas Encadeadas do Competidor Talassiano"] = {
1237527,
},
["Colete em Escamas do Batedor"] = {
1237528,
},
["Kit de Armadura do Caçador da Floresta"] = {
1237544,
},
["Tambores Tocados pelo Caos"] = {
1243972,
},
["Chapéu do Alquimista Sin'dorei"] = {
1237549,
},
["Chapéu de Mistura do Alquimista Talassiano"] = {
1237550,
},
["Murça do Mestre Forjador Sin'dorei"] = {
1237552,
},
["Paramentos do Dobraferro Talassiano"] = {
1237553,
},
["Luvas do Engenheiro Sin'dorei"] = {
1237555,
},
["Manoplas do Mestre Sucateiro Talassiano"] = {
1237556,
},
["Mochila do Herborista Sin'dorei"] = {
1237558,
},
["Berço do Herbacista Talassiano"] = {
1237559,
},
["Murça do Joalheiro Sin'dorei"] = {
1237561,
},
["Grande Murça do Moldagemas Talassiano"] = {
1237562,
},
["Guarda-pó do Moldapeles Sin'dorei"] = {
1237564,
},
["Paramentos do Moldacouro Talassiano"] = {
1237565,
},
["Mochila do Caçador Sin'dorei"] = {
1237567,
},
["Bolsa de Trabalho do Caçador Silvestre Talassiano"] = {
1237568,
},
["Barrete do Caçador de Canto Eterno"] = {
1237570,
},
["Chapéu de Caminhada do Caçador Silvestre Talassiano"] = {
1237571,
},
["Patuá de Pango Abençoado"] = {
1237577,
1259060,
},
["Vínculo de Esporos Primevos"] = {
1237578,
1244276,
},
["Elo Devorador"] = {
1244238,
},
["Vitória Etérea"] = {
1237584,
},
["Sabre-da-noite Enluarado"] = {
1237631,
},
["Coletar Suporte de Parede Robusto"] = {
1237678,
},
["Coletar Lareira Robusta"] = {
1237679,
},
["Coletar Banquinho Rústico"] = {
1237680,
},
["Coletar Lustre de Corrente de Ferro"] = {
1237681,
},
["Coletar Porta Reforçada com Ferro"] = {
1237682,
},
["Coletar Gazebo com Presas"] = {
1237683,
},
["Coletar Lareira dos Filhos da Noite"] = {
1237684,
},
["Collect [DNT] Small String of Schmancy Goblin Lights - DO NOT USE - duplicate"] = {
1237692,
},
["Coletar Relógio de Sol de Luaprata"] = {
1237693,
},
["Crinabruta de Marfim"] = {
1237703,
},
["Elo da Alma Estilhaçada"] = {
1237777,
},
["Coletar Mesa de Desenho do Escriba Órquico"] = {
1237782,
},
["Coletar Almofada de Assento de Suramar Roxa Pequena"] = {
1237783,
},
["Coletar Tapete Circular Guilneano"] = {
1237784,
},
["Coletar Almofada do Pintor de Luaprata"] = {
1237785,
},
["Coletar Almofada de Assento de Luaprata Pequena"] = {
1237786,
},
["Coletar Almofada de Assento de Luaprata Triangular"] = {
1237788,
},
["Coletar Almofada de Assento de Luaprata Circular"] = {
1237789,
},
["Coletar Travesseiro Rolinho de Luaprata"] = {
1237790,
},
["Coletar Cortinas de Couro Presas à Esquerda"] = {
1237791,
},
["Coletar Cortinas de Couro Fechadas"] = {
1237792,
},
["Coletar Bandô de Couro"] = {
1237793,
},
["Coletar Cortinas Artesanais Presas com Laços"] = {
1237794,
},
["Coletar Cortinas Artesanais Fechadas"] = {
1237795,
},
["Coletar Bandô Artesanal Durável"] = {
1237796,
},
["Coletar Banco de Madeira Sereno"] = {
1237797,
},
["Coletar Fonte Imbuída na Luz"] = {
1237798,
},
["Coletar Cordão de Luzes Goblínicas Chiquetosas Minúsculo"] = {
1237799,
},
["Coletar Cordão de Luzes Goblínicas Chiquetosas Curto"] = {
1237800,
},
["Coletar Cordão de Luzes Goblínicas Chiquetosas Caído"] = {
1237801,
},
["Coletar Cordão de Luzes Goblínicas Chiquetosas Longuíssimo"] = {
1237802,
},
["Coletar Cordão de Luzes Goblínicas Chiquetosas Longo"] = {
1237803,
},
["Coletar Almofada de Assento de Suramar Verde-água"] = {
1237809,
},
["Coletar Almofada de Assento de Suramar Roxa"] = {
1237810,
},
["Coletar Almofada de Assento de Suramar Vermelha Pequena"] = {
1237811,
},
["Coletar Carroça de Mascate de Mecassur"] = {
1237895,
},
["Coletar Travesseiro de Sacerdote de Sethraliss"] = {
1237896,
},
["Coletar Travesseiro de Pescoço Sethrak"] = {
1237897,
},
["Coletar Mesa Élfica Circular"] = {
1237898,
},
["Coletar Drapeado de Parede Elegante"] = {
1237899,
},
["Coletar Janela Floral Élfica"] = {
1237900,
},
["Coletar Mesa de Lumineira Majestosa"] = {
1237901,
},
["Brann-morfador Etéreo"] = {
1237944,
},
["Indumentária: Paramentos Ventibrasa"] = {
1237957,
},
["Indumentária: Armadura do Espreita-tempo"] = {
1237958,
},
["Indumentária: Armadura da Mãe da Vida"] = {
1237959,
},
["Indumentária: Armadura de Guenelmo"] = {
1237960,
},
["Indumentária: Armadura do Tormento"] = {
1237961,
},
["Indumentária: Armadura da Forja Sinistra"] = {
1237962,
},
["Indumentária: Equipamento de Batalha Cortante do Carrasco"] = {
1237966,
},
["Indumentária: Fatiota do Fogo do Inferno"] = {
1237967,
},
["Indumentária: Armadura Fogaçoite"] = {
1237968,
},
["Indumentária: Armadura do Matador Sombrio"] = {
1237969,
},
["Indumentária: Vestimenta do Resplendor Calcinante"] = {
1237970,
},
["Indumentária: Armadura do Vindicante Sanguinário"] = {
1237972,
},
["Indumentária: Equipamento de Batalha Tocado pela Morte"] = {
1237973,
},
["[DNT] [AUTOGEN] Collect 12PH_NightElf_INE01_Partition_Pillar.wmo - DO NOT USE - duplicate"] = {
1237995,
},
["[DNT] [AUTOGEN] Collect 12PH_NightElf_INE01_Partition_W_S.wmo - DO NOT USE - duplicate"] = {
1237996,
},
["[DNT] [AUTOGEN] Collect 12PH_NightElf_INE01_Partition_W_L.wmo - DO NOT USE - duplicate"] = {
1237997,
},
["[DNT] [AUTOGEN] Collect 12PH_NightElf_INE01_Partition_W_L_Arch.wmo - DO NOT USE - duplicate"] = {
1237998,
},
["Collect [DNT] Silvermoon Round Interior Pillar - DO NOT USE - duplicate"] = {
1238004,
},
["Collect [DNT] Silvermoon Interior Wall - DO NOT USE - duplicate"] = {
1238007,
},
["Collect [DNT] Silvermoon Interior Narrow Wall - DO NOT USE - duplicate"] = {
1238008,
},
["Poção de Cura Envigorante"] = {
1238009,
1238010,
},
["Calcinação da Magilâmina"] = {
1238016,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_Workbench02.m2"] = {
1238059,
},
["Coletar Cabeça da Prolemadre"] = {
1238162,
},
["Evento Coleta/Saque"] = {
1238174,
1238179,
1238184,
1238192,
1238195,
1238196,
1238199,
1238248,
},
["Eco de Xal'atath, a Lâmina do Império Negro"] = {
1238260,
},
["Horrorinho Medonho"] = {
1238270,
},
["Vigia Imparcial"] = {
1238271,
},
["Terror Penumbral"] = {
1238272,
},
["Rhay'Dahr"] = {
1238273,
},
["Observador, Bebê (Azul) - sem ícone"] = {
1238274,
},
["Olheiro Gaz'kreth Jr."] = {
1238275,
},
["Ácaro-sifão Xanto"] = {
1238282,
},
["Jaiminho"] = {
1238283,
},
["Ácaro-sifão Ciano"] = {
1238284,
},
["Conta-palmos Vitriólico"] = {
1238328,
},
["Verme, Cósmico - Bicho (Vermelho)"] = {
1238329,
},
["Palek'ti, a Boca do Nada"] = {
1238330,
},
["Conta-palmos Cintilante"] = {
1238331,
},
["Raiazinha Cósmica Graciosa"] = {
1238332,
},
["Sao'rhon"] = {
1238334,
},
["Raiazinha Cósmica Inquisitiva"] = {
1238335,
},
["Ladrão do Crepúsculo"] = {
1238336,
},
["Sr. Pernas-longas"] = {
1238337,
},
["Heka'Tarnos, Precursor do Conflito"] = {
1238338,
},
["Coletar Estante de Livros de Val'sharah"] = {
1238339,
},
["Coletar Estante de Livros de Val'sharah Pequena"] = {
1238340,
},
["Insetucho Cobre"] = {
1238341,
},
["Coletar Mesa de Chef Kaldorei"] = {
1238342,
},
["Coletar Tina de Banho Kaldorei"] = {
1238343,
},
["Coletar Bebidas do Zocalo"] = {
1238345,
},
["Insetucho Cerúleo"] = {
1238346,
},
["Coletar Almofada Costurada Circular"] = {
1238347,
},
["Coletar Travesseiro Rolinho Costurado"] = {
1238348,
},
["Coletar Janela de Madeira Cravejada com Ferro"] = {
1238349,
},
["Coletar Almofada de Assento Charmosa"] = {
1238350,
},
["Coletar Almofada de Assento Charmosa Quadriculada"] = {
1238351,
},
["Coletar Fornalha do Totem do Trovão"] = {
1238352,
},
["Coletar Lareira do Salgadão"] = {
1238353,
},
["Coletar Pergaminho Enrolado"] = {
1238355,
},
["Coletar Quadro \"Formas nas Nuvens\""] = {
1238364,
},
["Coletar Quadro \"Casa das Cascatas\""] = {
1238371,
},
["Coletar Estante de Livros de Luaprata Pequena"] = {
1238372,
},
["Coletar Caixa de Mostruário Sin'dorei"] = {
1238374,
1285933,
},
["Coletar Estante de Livros da Biblioteca de Luaprata"] = {
1238375,
},
["Coletar Candelabro Sanguinélfico"] = {
1238377,
},
["Coletar Cadeira de Madeira de Luaprata"] = {
1238378,
},
["Coletar Caixote de Armazenamento de Relicário"] = {
1238379,
},
["Coletar Tapete Sin'dorei Retangular"] = {
1238380,
},
["Coletar Tapete Sin'dorei Comprido"] = {
1238381,
},
["Coletar Tapete Sin'dorei Circular"] = {
1238382,
},
["Coletar Mesa de Luaprata Circular"] = {
1238385,
},
["Coletar Mesa de Luaprata Comprida"] = {
1238388,
},
["Coletar Réplica da Máquina Toupeira dos Ferro Negro"] = {
1238389,
},
["Coletar Árvore de Véu de Inverno"] = {
1238390,
},
["Coletar Coleção de Escrituras de Arathi"] = {
1238391,
},
["Coletar Cálice Ornamentado da Guarda do Conselho"] = {
1238393,
},
["Coletar Literatura de Dornogal"] = {
1238394,
},
["Coletar Literatura de Taelloch"] = {
1238395,
},
["Coletar Literatura de Gundargaz"] = {
1238396,
},
["Coletar Sinoflores Violeta Selvagens"] = {
1238397,
},
["Coletar Sinoflores Violeta Elevadas"] = {
1238398,
},
["Coletar Sinoflores Violeta Arqueadas"] = {
1238399,
},
["Coletar Pé de Alface Algari"] = {
1238400,
},
["Coletar Roleta da S.O.R.T.E. do Gallagio"] = {
1238401,
},
["Coletar Foguete sem Propulsão"] = {
1238402,
},
["[DNT] [AUTOGEN] Collect Relaxing Goblin Beach Chair with Cup Gripper - DO NOT USE - new asset"] = {
1238403,
},
["Coletar Pufe da Inframina"] = {
1238404,
},
["Coletar Cama de Quatro Colunas Confortável"] = {
1238405,
},
["Coletar Estante de Livros da Inframina"] = {
1238406,
},
["Coletar Flamingo de Jardim \"Elegante\""] = {
1238407,
},
["Coletar Banheira com Retalhos Enferrujada"] = {
1238408,
},
["Coletar Sombrinha Goblínica Reforçada"] = {
1238409,
},
["Coletar Prateleira de Parede da Inframina"] = {
1238410,
},
["Coletar Banco Rebitado Enferrujado"] = {
1238411,
},
["Coletar Cadeira da Inframina de Molas"] = {
1238412,
},
["Coletar Mesa da Inframina Redonda"] = {
1238413,
},
["Coletar Barril de Incineração"] = {
1238414,
},
["Colocar Cordão de Luzes Goblínicas Chiquetosas no armazenamento"] = {
1238415,
},
["Collect [DNT] Spring-Powered Pointer - DO NOT USE - new asset coming"] = {
1238416,
},
["Coletar Cerca da Inframina"] = {
1238417,
},
["Coletar Poste de Cerca da Inframina"] = {
1238418,
},
["Coletar Poste de Luz da Inframina Muito Confiável"] = {
1238419,
},
["Coletar Barril de Armazenamento com Placa de Ferrugem"] = {
1238420,
},
["Coletar Caixote de Armazenamento com Placa de Ferrugem"] = {
1238422,
},
["Coletar Baú de Estoque de Roda Retalhadora"] = {
1238423,
},
["Coletar Fonte com Propulsão por Foguete"] = {
1238424,
},
["Coletar Barraca do Mercado da Inframina"] = {
1238425,
},
["Coletar Sortimento do Predador Kaheti"] = {
1238426,
},
["Coletar Hera de Canto Sinistra"] = {
1238427,
},
["Coletar Arbusto de Madeira de Buxo Pequeno"] = {
1238428,
},
["Coletar Feixe de Papoulas Pequeno"] = {
1238429,
},
["Coletar Candelabro Sanguinélfico Encantado"] = {
1238430,
},
["Coletar Quadro \"Fronteira de Val'sharah\""] = {
1238431,
},
["Coletar Tomo da Intriga de Luaprata"] = {
1238432,
},
["Coletar Caixa de Madeira de Umbraforja"] = {
1238433,
},
["Coletar Cesta de Vime"] = {
1238434,
},
["Coletar Cesta de Vime Vazia"] = {
1238435,
},
["Coletar Cama de Madeira Robusta"] = {
1238437,
},
["[DNT] [AUTOGEN] Collect Schmancy Goblin String Lights - DO NOT USE"] = {
1238470,
},
["[DNT] [AUTOGEN] Collect Chair for Testing Decor Limits - do not use"] = {
1238471,
},
["[DNT] [AUTOGEN] Collect Chair - do not use"] = {
1238472,
},
["Coletar Caixão de Madeira Robusto"] = {
1238473,
},
["Coletar Caixão de Madeira Aberto"] = {
1238475,
},
["Coletar Tampa de Caixão de Madeira"] = {
1238476,
},
["Coletar Porta Interna de Madeira Resistente"] = {
1238477,
},
["Coletar Janela de Vila d'Ouro"] = {
1238478,
},
["Coletar Poleiro de Grifos"] = {
1238479,
},
["Coletar Travessa de Frutas Pequena"] = {
1238480,
},
["Coletar Fonte Esculpida em Pedra Grande"] = {
1238481,
},
["Coletar Fonte Esculpida em Pedra Pequena"] = {
1238482,
},
["Collect [DNT] Stormwind Interior Pillar - DO NOT USE"] = {
1238483,
},
["Collect [DNT] Stormwind Interior Wall - DO NOT USE"] = {
1238484,
},
["Collect [DNT] Stormwind Interior Doorway - DO NOT USE"] = {
1238485,
},
["Collect [DNT] Stormwind Interior Narrow Wall - DO NOT USE"] = {
1238486,
},
["Coletar Estande do Mercado de Ventobravo Vazio"] = {
1238487,
},
["Coletar Estande do Vendedor de Feijão de Ventobravo"] = {
1238489,
},
["Coletar Estande de Quitanda de Ventobravo"] = {
1238490,
},
["Coletar Estande do Mercador de Especiarias de Ventobravo"] = {
1238491,
},
["Coletar Presente de Guilnéas"] = {
1238492,
},
["Coletar Parede-estante Secreta"] = {
1238493,
},
["Coletar Árvore de Louro Encantadora"] = {
1238494,
},
["Coletar Mesa de Madeira Coberta"] = {
1238496,
},
["Collect [DNT] Sturdy Wooden Table - DO NOT USE"] = {
1238497,
},
["Coletar Mesa de Madeira Robusta"] = {
1238498,
},
["Coletar Estante de Livros de Madeira Robusta"] = {
1238500,
},
["Coletar Estante de Livros de Madeira Robusta Alta"] = {
1238501,
},
["Coletar Barraca Robusta ao Ar Livre"] = {
1238503,
},
["Coletar Barraca de Abrigo Robusta"] = {
1238504,
},
["Coletar Carroça Fechada Robusta"] = {
1238505,
},
["Coletar Carroça Aberta Robusta"] = {
1238506,
},
["Coletar Carroça Coberta Robusta"] = {
1238507,
},
["Coletar Quadro \"Cânion da Alvorada\""] = {
1238508,
},
["Coletar Prateleira de Madeira Robusta"] = {
1238509,
},
["Coletar Poço Perfeito"] = {
1238510,
},
["Coletar Carrinho de Mão de Madeira Robusto"] = {
1238511,
},
["Collect [DNT] Sturdy Wooden Interior Pillar - DO NOT USE"] = {
1238512,
},
["[DNT] [AUTOGEN] Collect Plain Interior Wall - DO NOT USE"] = {
1238513,
},
["Collect {DNT] Plain Interior Doorway - DO NOT USE"] = {
1238514,
},
["[DNT] [AUTOGEN] Collect Plain Interior Narrow Wall - DO NOT USE"] = {
1238515,
},
["Coletar Pilar Interno de Madeira Resistente"] = {
1238516,
},
["Coletar Parede Interna Lisa"] = {
1238517,
},
["Coletar Passagem Interna Lisa"] = {
1238519,
},
["Coletar Parede Interna Estreita Lisa"] = {
1238520,
},
["Coletar Cômoda de Suramar"] = {
1238521,
},
["Coletar Mesa do Sin'dorei Estudioso"] = {
1238522,
},
["Coletar Lareira com Presas"] = {
1238523,
},
["[DNT] [AUTOGEN] Collect Orgrimmar Interior Wall - DO NOT USE"] = {
1238524,
},
["Coletar Teia de Aranha de Teto"] = {
1238525,
},
["Coletar Teia de Aranha em Forma de Barraca"] = {
1238526,
},
["Coletar Teia de Aranha Pendente Pequena"] = {
1238527,
},
["Coletar Teia de Aranha Pendente Grande"] = {
1238528,
},
["Coletar Teia de Aranha em Pilar"] = {
1238529,
},
["Coletar Tambor de Alta Montanha Grande"] = {
1238530,
},
["Coletar Cerca de Couro Tauren"] = {
1238531,
},
["Coletar Poste de Cerca Tauren"] = {
1238532,
},
["Coletar Panela de Sopa Tauren"] = {
1238533,
},
["Coletar Milho Caiado Seco"] = {
1238534,
},
["Coletar Estante de Livros Abandonada"] = {
1238535,
},
["Coletar Lanterna do Navio Sombrio"] = {
1238539,
},
["Coletar Tambor Ritual Zandalari"] = {
1238542,
},
["Coletar Arandela Zandalari"] = {
1238543,
},
["Coletar Luminária de Crânio em Chamas Zandalari"] = {
1238544,
},
["Coletar Cerca de Zuldazar"] = {
1238545,
},
["Coletar Poste de Cerca de Zuldazar"] = {
1238546,
},
["Coletar Akunda, o Tapeceiro"] = {
1238547,
},
["Coletar Tapeçaria Zanchuli"] = {
1238548,
},
["[DNT] [AUTOGEN] Collect Partition Doorway (WMO) - DO NOT USE"] = {
1238549,
},
["[DNT] [AUTOGEN] Collect Partition Pillar (WMO) - DO NOT USE"] = {
1238550,
},
["Coletar Cama de Karabor"] = {
1238551,
},
["Coletar Estante de Livros Draenoriana"] = {
1238552,
},
["Coletar Topiaria Draenoriana Esférica"] = {
1238553,
},
["Coletar Baú de Estoque Draenoriano"] = {
1238556,
},
["Coletar Luminária de Draenetista Pendente"] = {
1238557,
},
["Coletar Braseiro Ferro Negro"] = {
1238558,
},
["Coletar Barraca de Expedição Ferro Negro"] = {
1238559,
},
["Coletar Travessa de Humano Faminto"] = {
1238560,
},
["Coletar Tormenta de Livros do Tirisgarde"] = {
1238561,
},
["Coletar Banco de Madeira Órquico"] = {
1238562,
},
["Coletar Panela Draenoriana"] = {
1238563,
},
["Coletar Beliche da Rocha Negra"] = {
1238564,
},
["Coletar Caixa-forte de Rocha Negra"] = {
1238565,
},
["Coletar Arandela de Orgrimmar"] = {
1238566,
},
["Coletar Emblema de Batalha da Horda"] = {
1238567,
},
["Coletar Cavalete de Armas da Rocha Negra"] = {
1238568,
},
["Coletar Armamento Orquiforjado"] = {
1238569,
},
["Coletar Estante de Livros do Lobo do Gelo"] = {
1238570,
},
["Coletar Braseiro com Sinal de Durotar"] = {
1238571,
},
["Coletar Braseiro Pendente de Durotar"] = {
1238573,
},
["Coletar Poste de Cerca Órquico"] = {
1238574,
},
["Coletar Escabelo do Brado Guerreiro"] = {
1238575,
},
["Coletar Mesa Redonda do Lobo do Gelo"] = {
1238576,
},
["Coletar Fogão Comunal Órquico"] = {
1238577,
},
["Coletar Alvo de Machadardo do Lobo do Gelo"] = {
1238578,
},
["Coletar Quadro \"Arquimago Caído\""] = {
1238579,
},
["Coletar Quadro \"O Estudo Final\""] = {
1238580,
},
["Coletar Quadro \"Noite na Mansão Adornada\""] = {
1238582,
},
["Coletar Cadeira de Encosto Alto Élfica Antiga"] = {
1238585,
},
["Coletar Totem de Alta Montanha"] = {
1238586,
},
["Coletar Braseiro do Totem do Trovão"] = {
1238587,
},
["Coletar Canoa da Ferradura"] = {
1238589,
},
["Coletar Cesta Fluvial Caiada"] = {
1238590,
},
["Coletar Tambor de Alta Montanha Pequeno"] = {
1238591,
},
["Collect [DNT] Tauren Hanging Brazier - DO NOT USE - new asset"] = {
1238592,
},
["Coletar Braseiro do Bravio"] = {
1238593,
},
["Coletar Rede da Curva do Rio"] = {
1238594,
},
["Coletar Jarra da Curva do Rio"] = {
1238595,
},
["Coletar Baú de Estoque Tauren"] = {
1238596,
},
["Coletar Baú de Estoque de Chifre Celeste"] = {
1238597,
},
["Coletar Moinho Vertical Tauren"] = {
1238598,
},
["Coletar Estandarte da Rainha Banshee"] = {
1238599,
},
["Coletar Barril Listrado de Lordaeron"] = {
1238600,
},
["Coletar Cilindro Empesteado Inerte"] = {
1238601,
},
["Coletar Cadeira de Madeira de Tirisfal"] = {
1238602,
},
["Coletar Cadeira Espinhosa Renegada"] = {
1238603,
},
["Coletar Caixote Listrado de Lordaeron"] = {
1238604,
},
["Coletar Caixote Listrado de Lordaeron Aberto"] = {
1238605,
},
["Coletar Lanterna de Lordaeron"] = {
1238606,
},
["Coletar Lanterna Pendente de Lordaeron"] = {
1238608,
},
["Coletar Lanterna Pragaflama"] = {
1238609,
},
["Coletar Lanterna Pragaflama Pendente"] = {
1238610,
},
["Coletar Mesa Cravejada Renegada"] = {
1238612,
},
["Coletar Mesa de Planejamento Bélico Renegada"] = {
1238613,
},
["Coletar Mesa Longa Renegada"] = {
1238614,
},
["Coletar Barraca de Guerra Renegada Grande"] = {
1238615,
},
["Coletar Barraca de Guerra Renegada Pequena"] = {
1238616,
},
["Coletar Arandela de Lordaeron"] = {
1238618,
},
["Coletar Arandela Pragaflama"] = {
1238619,
},
["Coletar Tocha de Lordaeron"] = {
1238620,
},
["Coletar Tocha Pragaflama"] = {
1238621,
},
["Coletar Baú Espinhoso da Cidade Baixa"] = {
1238622,
},
["Coletar Cavalete de Armas Espinhoso de Lordaeron"] = {
1238624,
},
["Coletar Travessa de Lagosta ao Estilo de Boralus"] = {
1238625,
},
["Coletar Cama Zandalari de Ouro"] = {
1238627,
},
["Coletar Banco de Troll Cansado"] = {
1238628,
},
["Coletar Estante de Livros de Gonk"] = {
1238629,
},
["Coletar Riquixá Zandalari"] = {
1238631,
},
["Coletar Banquinho de Zuldazar"] = {
1238632,
},
["Coletar Forja de Dazar'alor"] = {
1238633,
},
["Coletar Gongo Dourado de Bwonsamdi"] = {
1238634,
},
["Collect [DNT] Zuldazar Cook's Griddle - DO NOT USE"] = {
1238635,
1250577,
},
["Coletar Ídolo de Rezan, Loa dos Reis"] = {
1238637,
},
["Coletar Ídolo de Pa'kul, Mestre dos Ventos"] = {
1238639,
},
["Coletar Tenda do Mercado de Dazar'alor"] = {
1238641,
},
["Coletar Máscara Pequena do Bwonsamdi, Loa das Tumbas"] = {
1238643,
},
["Coletar Altar de Loa Dourado"] = {
1238645,
},
["Collect [DNT] Zandalari Wall Shelf - DO NOT USE"] = {
1238646,
},
["Coletar Mesa Zandalari Dourada"] = {
1238647,
},
["Coletar Barraca de Dazar'alor Vermelha"] = {
1238649,
},
["Coletar Tomo Venthyr dos Pecados Imperdoáveis"] = {
1238650,
},
["Coletar Caixão de Montalvo"] = {
1238651,
},
["Coletar Tampa do Caixão de Montalvo"] = {
1238652,
},
["Coletar Cerca de Lordaeron"] = {
1238653,
},
["Coletar Poste de Cerca de Lordaeron"] = {
1238654,
},
["[DNT] [AUTOGEN] Collect Green Book of Runes - DO NOT USE"] = {
1238655,
},
["Coletar Cadeira de Madeira Cravejada"] = {
1238657,
},
["Coletar Mesa de Cozinha Pandarênica"] = {
1238658,
},
["Coletar Parede de Pedra Pandarênica"] = {
1238659,
},
["Coletar Banquinho de Berço Pandarênico"] = {
1238661,
},
["Coletar Mesa Pandarênica Quadrada"] = {
1238662,
},
["Coletar Mesa de Madeira Pandarênica"] = {
1238663,
},
["Coletar Cama de Madeira Guilneana"] = {
1238664,
},
["Coletar Banco Guilneano"] = {
1238665,
},
["Coletar Caldeirão Guilneano"] = {
1238666,
},
["Coletar Galinheiro de Worgen"] = {
1238667,
},
["[DNT] [AUTOGEN] Collect Gilnean Problem Solver - Do Not Use - Updated Asset Available"] = {
1238668,
},
["Coletar Barrilete de Celebração Guilneano"] = {
1238669,
},
["Coletar Luminária Zandalari de Pedra"] = {
1238670,
},
["Coletar Máscara Grandiosa do Bwonsamdi, Loa das Tumbas"] = {
1238671,
},
["Basilisco de Escória"] = {
1238729,
},
["Coletar Cadeira de Orgrimmar"] = {
1238730,
},
["Coletar Braseiro Rústico"] = {
1238731,
},
["Coletar Braseiro Elevado da Muralha de Gelo"] = {
1238752,
},
["Coletar Carretinho Haranir Robusto"] = {
1238753,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Storage_Handcart02.m2"] = {
1238754,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Special_GreatVault02.m2"] = {
1238755,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Storage_RowBoat_Oar01.m2"] = {
1238756,
},
["Coletar Penteadeira Encantada Elegante"] = {
1238757,
},
["Coletor de Destroços"] = {
1238913,
},
["Botão Vermelho Pequeno"] = {
1238914,
},
["Amiguinho de Neve"] = {
1238915,
},
["Coletar Mesa de Cabeceira de Orgrimmar"] = {
1238933,
},
["Coletar Baú de Madeira Durável"] = {
1238935,
},
["Coletar Sofá Charmoso Largo"] = {
1238936,
},
["Coletar Armário Reforçado com Ferro"] = {
1238937,
},
["Coletar Lareira da Tenda Tirocerto"] = {
1238938,
},
["Coletar Pedra-da-lua dos Tece-sonhos Rúnica"] = {
1238948,
},
["Coletar Mesa de Madeira do Trabalhador"] = {
1238949,
},
["[DNT] [AUTOGEN] Collect Cornerstone 02 - DO NOT USE"] = {
1238950,
},
["Coletar Cama com Presas de Orgrimmar"] = {
1239012,
},
["Coletar Espelho de Chão Reforçado com Ferro"] = {
1239013,
},
["Coletar Janela de Suramar Sombreada"] = {
1239014,
},
["Coletar Janela de Suramar Sofisticada"] = {
1239015,
},
["Coletar Janela Ocre Octogonal"] = {
1239016,
},
["Coletar Janela Ocre de Hidromelaria"] = {
1239017,
},
["Coletar Janela Ocre Ornada"] = {
1239018,
},
["[DNT] [AUTOGEN] Collect Cornerstone 01 - DO NOT USE"] = {
1239019,
},
["Aprender Brinquedo: Eco de Xal'atath, a Lâmina do Império Negro"] = {
1239072,
},
["Translocador da Guarda Sombria"] = {
1239107,
},
["Rebentador da Luz Caótica"] = {
1239138,
},
["Dino"] = {
1239142,
},
["Coletar Parede Interna de Bel'ameth"] = {
1239159,
},
["Coletar Pilar Interno Arredondado de Bel'ameth"] = {
1239160,
},
["Coletar Passagem Interna de Bel'ameth"] = {
1239161,
},
["Coletar Parede Interna Estreita de Bel'ameth"] = {
1239162,
},
["Bola de Neve Rolando"] = {
1239176,
},
["Coletar Pilar Interno Arredondado de Luaprata"] = {
1239185,
},
["Coletar Parede Interna Estreita de Luaprata"] = {
1239192,
},
["Coletar Parede Interna de Luaprata"] = {
1239193,
},
["Lançar Elixir"] = {
1239306,
},
["Coletar Forja da Muralha de Gelo"] = {
1239337,
},
["Coletar Braseiro com Sinal Ancestral"] = {
1239338,
},
["Coletar Resolve-tudo Guilneano"] = {
1239339,
},
["Coletar Treliça do Nobre Guilneano"] = {
1239340,
},
["Coletar Treliça de Rosa Arqueada"] = {
1239342,
},
["Coletar Parede de Pedra Guilneana"] = {
1239343,
},
["Coletar Lanterna de Fumaça de Bradensbrook"] = {
1239402,
},
["Coletar Poço Espinhoso de Bradensbrook"] = {
1239404,
},
["Coletar Tronco Guilneano"] = {
1239430,
},
["Coletar Barraca de Expedição Mecassur"] = {
1239431,
},
["Collect [DNT] Smoke Sconce - DO NOT USE - new asset"] = {
1239432,
},
["Coletar Troninho do Lobinho"] = {
1239433,
},
["Coletar Mesa de Madeira Guilneana"] = {
1239434,
},
["Coletar Prateleira de Parede Guilneana"] = {
1239435,
},
["Coletar Cadeira de Balanço Guilneana"] = {
1239436,
},
["Coletar Cerca de Madeira Decrépita"] = {
1239437,
},
["Coletar Banco de Bel'ameth"] = {
1239438,
},
["[DNT] [AUTOGEN] Collect Ornamental Kaldorei Glaive - DO NOT USE - new asset coming"] = {
1239439,
},
["Coletar Braseiro de Templo Élfico"] = {
1239440,
},
["Semblante Real"] = {
1239480,
},
["Coletar Passagem Interna de Luaprata"] = {
1239527,
},
["Coletar Lâmpada Lunar Filigranada"] = {
1239613,
},
["Coletar Gazebo de Madeira"] = {
1239614,
},
["Coletar Fonte Esculpida em Pedra"] = {
1239615,
},
["Coletar Seixo de Elwynn Arredondado"] = {
1239616,
},
["Coletar Seixo de Elwynn"] = {
1239617,
},
["Coletar Par de Seixos de Elwynn"] = {
1239618,
},
["Coletar Aglomerado de Seixos de Elwynn"] = {
1239619,
},
["Coletar Mesa de Bar de Madeira Entalhada"] = {
1239623,
},
["Coletar Escrivaninha do Burocrata de Orgrimmar"] = {
1239679,
},
["Coletar Lareira do Sábio das Marés"] = {
1239680,
},
["Cristal da Memória K'areshi"] = {
1239717,
},
["Coletar Cama de Penas de Shala'nir"] = {
1239813,
},
["Coletar Cerca de Pedra Kaldorei"] = {
1239814,
},
["Coletar Poste de Cerca de Pedra Kaldorei"] = {
1239815,
},
["Coletar Assento Acolchoado Kaldorei"] = {
1239816,
},
["Coletar Mesa Redonda Élfica"] = {
1239817,
},
["Coletar Prateleira de Parede Kaldorei"] = {
1239818,
},
["Coletar Coleção de Tesouros Kaldorei"] = {
1239819,
},
["Coletar Barril de Bel'ameth"] = {
1239820,
},
["Coletar Poste de Luz do Crescente"] = {
1239827,
},
["11.2 Delves - Ethereals01 - V04 - Energy: Destroy Item + Event (Hufton)"] = {
1239876,
},
["Patuá da Proficiência"] = {
1239931,
},
["Patuá da Selvageria"] = {
1239933,
},
["Patuá da Adaptabilidade"] = {
1239936,
},
["Patuá Grande do Morcego"] = {
1239938,
},
["Patuá Grande do Mangusto"] = {
1239941,
},
["Viljavardo Mortusco Desencouraçado"] = {
1240003,
},
["Preparar Caldeirão de Frascos da Meia-noite"] = {
1240019,
1240195,
},
["Potencial Infinito"] = {
1250078,
1250110,
},
["Coletar Treliça Arathi Abundante"] = {
1240035,
},
["Coletar Fonte Corrompida pelo Caos"] = {
1240036,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Special_TeleportPad01.m2"] = {
1240037,
},
["Coletar Concentração do Sacrário de Luaprata"] = {
1240038,
},
["Santuário Abençoado pelo Mar"] = {
1240082,
},
["Balão do Cervejeiro"] = {
1240088,
},
["Comenda dos Rajani"] = {
1240103,
},
["Pedra de Regresso Expresso do Chefe do C.O.R.R.E.I.O."] = {
1240219,
},
["Preparar Caldeirão de Poções da Meia-noite"] = {
1240225,
1240267,
},
["Coletar Janela do Enclave dos Sábios"] = {
1240268,
},
["Coletar Lanterna Lazúli Flutuante"] = {
1240269,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging01.m2"] = {
1240270,
1262128,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging02.m2"] = {
1240271,
1262129,
},
["[DNT] [AUTOGEN] Collect 12BE_BloodElf_Lighting_LanternFloating01_Off.m2 - DO NOT USE - no off lights"] = {
1240272,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Navigation_RootPortal01.m2"] = {
1240274,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_Chandelier02.m2"] = {
1240275,
},
["Coletar Vela Sin'dorei Purificada"] = {
1240276,
},
["Coletar Candelabro de Luaprata Ornado"] = {
1240277,
},
["Coletar Lanterna Flutuante Purificada"] = {
1240278,
},
["Coletar Almofada de Assento de Suramar Laranja"] = {
1240354,
},
["Coletar Almofada de Assento de Suramar Vermelha"] = {
1240355,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging03.m2"] = {
1240384,
1262130,
},
["[DNT] [AUTOGEN] Collect 12BE_BloodElf_Lighting_LanternHanging01_Off.m2 - DO NOT USE - no off lights"] = {
1240385,
},
["[DNT] [AUTOGEN] Collect 12BE_BloodElf_Lighting_LanternHanging02_Off.m2 - DO NOT USE - no off lights"] = {
1240386,
},
["[DNT] [AUTOGEN] Collect 12BE_BloodElf_Lighting_LanternHanging03_Off.m2 - DO NOT USE - no off lights"] = {
1240387,
},
["Pináculo Abençoado pelo Raio"] = {
1240408,
},
["Collect [DNT] Silvermoon Small Platform - WMO - DO NOT USE"] = {
1240417,
},
["Collect [DNT] Silvermoon Large Platform - WMO - DO NOT USE"] = {
1240438,
},
["Collect [DNT] Silvermoon Round Platform - WMO - DO NOT USE"] = {
1240439,
},
["Collect [DNT] Silvermoon Beam Platform - WMO - DO NOT USE"] = {
1240442,
},
["Collect [DNT] Silvermoon Angled Platform - WMO - DO NOT USE"] = {
1240443,
},
["[DNT] [AUTOGEN] Collect Bel'ameth Beam Platform - WMO - DO NOT USE"] = {
1240444,
},
["[DNT] [AUTOGEN] Collect Bel'ameth Round Platform - WMO - DO NOT USE"] = {
1240445,
},
["[DNT] [AUTOGEN] Collect Bel'ameth Large Platform - WMO - DO NOT USE"] = {
1240446,
},
["[DNT] [AUTOGEN] Collect Bel'ameth Small Platform - WMO - DO NOT USE"] = {
1240448,
},
["[DNT] [AUTOGEN] Collect Bel'ameth Angled Platform - WMO - DO NOT USE"] = {
1240449,
},
["[DNT] [AUTOGEN] Collect Orgrimmar Beam Platform - WMO - DO NOT USE"] = {
1240450,
},
["[DNT] [AUTOGEN] Collect Orgrimmar Round Platform - WMO - DO NOT USE"] = {
1240451,
},
["[DNT] [AUTOGEN] Collect Orgrimmar Large Platform - WMO - DO NOT USE"] = {
1240452,
},
["[DNT] [AUTOGEN] Collect Orgrimmar Small Platform - WMO - DO NOT USE"] = {
1240453,
},
["[DNT] [AUTOGEN] Collect Orgrimmar Angled Platform - WMO - DO NOT USE"] = {
1240454,
},
["Collect [DNT] Stormwind Beam Platform - WMO - DO NOT USE"] = {
1240455,
},
["Collect [DNT] Stormwind Round Platform - WMO - DO NOT USE"] = {
1240456,
},
["Collect [DNT] Stormwind Large Platform - WMO - DO NOT USE"] = {
1240457,
},
["Collect [DNT] Stormwind Small Platform - WMO - DO NOT USE"] = {
1240458,
},
["Collect [DNT] Stormwind Angled Platform - WMO - DO NOT USE"] = {
1240459,
},
["Coletar Cadeira de Orgrimmar de Encosto Alto"] = {
1240463,
},
["Coletar Suporte de Madeira Reforçado com Ferro"] = {
1240464,
},
["Coletar Tapete de Couro Costurado"] = {
1240465,
},
["11.2 Delves - Ethereals01 - V04 - Waygate Piece: Destroy Item (Hufton)"] = {
1240570,
},
["Coletar Cordão de Luzes Goblínicas Chiquetosas"] = {
1240580,
},
["Crolusco Perolado"] = {
1240632,
},
["Agulha-arcana do Costureiro de Mana"] = {
1240700,
},
["Coletar Mesa de Madeira de Bel'ameth"] = {
1240743,
},
["[DNT] [AUTOGEN] Collect Amirdrassil Stool - DO NOT USE - new asset"] = {
1240744,
},
["Coletar Tenda de Artesão de Bel'ameth"] = {
1240746,
},
["Coletar Tenda de Bel'ameth Pequena"] = {
1240787,
},
["Coletar Banquinho de Madeira Pequeno"] = {
1240788,
},
["Coletar Mesa de Madeira Coberta Grande"] = {
1240789,
},
["Coletar Mesa de Cabeceira de Madeira Pequena"] = {
1240790,
},
["Coletar Caixote de Madeira Entalhado"] = {
1240791,
},
["Coletar Cavalete de Armas Robusto"] = {
1240792,
},
["Coletar Castiçal de Quarto de Madeira"] = {
1240793,
},
["Coletar Mesa de Madeira Robusta Grande"] = {
1240794,
},
["Coletar Tomo Enânico Adornado"] = {
1240795,
},
["Coletar Caixote de Madeira Entalhado Aberto"] = {
1240796,
},
["Coletar Arandela Lunar Filigranada"] = {
1240797,
},
["Coletar Arandela de Umbraforja"] = {
1240798,
},
["[DNT] [AUTOGEN] Collect Ornate Ironforge Bench - DO NOT USE - new asset coming"] = {
1240888,
},
["[DNT] [AUTOGEN] Collect Pyrewood Glass Bottle - DO NOT USE - duplicate"] = {
1240889,
},
["Engolidor Deslocado"] = {
1241070,
},
["Última Refeição de Sthaarbs"] = {
1241076,
},
["Coletar Poste de Luz Germinante"] = {
1241181,
},
["Coletar Banco de Orgrimmar Baixo"] = {
1241183,
},
["Coletar Caixote Reforçado com Ferro"] = {
1241184,
},
["Coletar Mesa de Madeira das Intempéries"] = {
1241185,
},
["Coletar Banco de Madeira com Faixas de Couro"] = {
1241186,
},
["Coletar Cordão de Luzes de Boralus"] = {
1241202,
},
["Coletar Banco Coberto de Peles Aconchegante"] = {
1241203,
},
["Coletar Estante de Livros de Orgrimmar Grande"] = {
1241204,
},
["Coletar Tapete de Couro Pequeno"] = {
1241205,
},
["Collect [DNT] Spiky Banded Barrel - DO NOT USE - duplicate"] = {
1241206,
},
["Carruagem SC91"] = {
1241263,
},
["Casulo de Energia Poderoso"] = {
1241314,
},
["Coletar Barril Listrado Espinhento"] = {
1241323,
},
["Coletar Plataforma de Vigas de Ventobravo"] = {
1241365,
},
["Coletar Plataforma Arredondada de Ventobravo"] = {
1241383,
},
["Coletar Plataforma Grande de Ventobravo"] = {
1241384,
},
["Coletar Plataforma Pequena de Ventobravo"] = {
1241385,
},
["Coletar Plataforma Angulosa de Ventobravo"] = {
1241386,
},
["Coletar Plataforma de Vigas de Luaprata"] = {
1241387,
},
["Coletar Plataforma Grande de Luaprata"] = {
1241388,
},
["Coletar Plataforma Pequena de Luaprata"] = {
1241389,
},
["Coletar Plataforma Angulosa de Luaprata"] = {
1241390,
},
["Coletar Plataforma Arredondada de Luaprata"] = {
1241391,
},
["Coletar Plataforma de Vigas de Bel'ameth"] = {
1241392,
},
["Coletar Plataforma Grande de Bel'ameth"] = {
1241393,
},
["Coletar Plataforma Pequena de Bel'ameth"] = {
1241394,
},
["Coletar Plataforma Angulosa de Bel'ameth"] = {
1241395,
},
["Coletar Plataforma Arredondada de Bel'ameth"] = {
1241396,
},
["Coletar Plataforma de Vigas de Orgrimmar"] = {
1241397,
},
["Coletar Plataforma Arredondada de Orgrimmar"] = {
1241398,
},
["Coletar Plataforma Grande de Orgrimmar"] = {
1241399,
},
["Coletar Plataforma Pequena de Orgrimmar"] = {
1241400,
},
["Coletar Plataforma Angulosa de Orgrimmar"] = {
1241401,
},
["Corcel de Inárius"] = {
1241429,
},
["Treinamento Estratégico da Lâmina Crepuscular"] = {
1249102,
},
["Pergaminho de Resistência"] = {
1249543,
},
["Indumentária: Moda Carmesim de Lana’thel"] = {
1241657,
},
["Fuça Vil Radirrugem"] = {
1241750,
},
["Fuça Vil Presa-de-pó"] = {
1241756,
},
["Fuça Vil Mofado"] = {
1241760,
},
["Fuça Vil Chifrepodre"] = {
1241763,
},
["Dali"] = {
1241794,
},
["Ídolo de Pedra Amaldiçoado"] = {
1241801,
1242326,
},
["12.0 Delves - DevouringHost01 - All - Destroy Items (Hufton)"] = {
1241815,
},
["Carregando uma Arma de Haste"] = {
1243148,
},
["Carregando uma Seta de Balista"] = {
1241928,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_Gourd01.m2"] = {
1242052,
},
["Coletar Cabaça de Harandar Oca"] = {
1242053,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_HangingGourds02.m2"] = {
1242054,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_HangingGourds03.m2"] = {
1242055,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_BottleGourd01.m2"] = {
1242056,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_BottleGourd02.m2"] = {
1242057,
},
["Coletar Cabaça de Água de Fonte Tampada"] = {
1242058,
},
["Coletar Suporte de Ervas Haranir"] = {
1242059,
},
["Coletar Roda de Moagem de Umbraforja"] = {
1242063,
},
["Coletar Serra de Bancada Ferro Negro"] = {
1242064,
},
["Coletar Estante de Livros de Altaforja"] = {
1242065,
},
["Coletar Estante de Livros de Altaforja Pequena"] = {
1242066,
},
["Coletar Poste de Luz da Rocha Negra"] = {
1242067,
},
["Coletar Rotunda Imbuída na Luz"] = {
1242068,
},
["Coletar Tigela de Corante Haranir Rubicunda"] = {
1242079,
},
["Coletar Tigela de Corante Haranir Encharcada"] = {
1242080,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_PaintBowl03.m2"] = {
1242081,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_PaintBowl04.m2"] = {
1242082,
},
["Coletar Estante de Livros de Kharanos"] = {
1242104,
},
["Coletar Assento de Altaforja Roubado"] = {
1242105,
},
["Coletar Lanterna Pendente de Thelsamar"] = {
1242106,
},
["Coletar Mesa de Altaforja de Madeira"] = {
1242107,
},
["Coletar Mesa dos Lançatroz Quadrada"] = {
1242108,
},
["Coletar Mesa Enânica Circular"] = {
1242109,
},
["Coletar Mesa de Altaforja Ornada"] = {
1242110,
},
["Coletar Poço Martelo Feroz Dilapidado"] = {
1242111,
},
["Coletar Fonte Martelo Feroz Abundante"] = {
1242112,
},
["Coletar Lustre Ferro Negro"] = {
1242117,
},
["Carregando Primeiros Socorros"] = {
1242168,
},
["Coletar Cortina Elegante Presa à Direita"] = {
1242176,
},
["Rouba-infusão Pelumbra"] = {
1242265,
},
["Asa do Caos Régio"] = {
1242272,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_Mortar01.m2"] = {
1242296,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_PigmentGourd01.m2"] = {
1242297,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_PigmentGourd02.m2"] = {
1242298,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_Bowl01.m2"] = {
1242299,
},
["Coletar Cristal Carregado de Aéter Grandioso"] = {
1242300,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Ritual_Crystal02_Floating.m2"] = {
1242301,
},
["Coletar Cristal Carregado de Aéter Ambiente"] = {
1242302,
},
["Disfarce de Sectário do Crepúsculo"] = {
1242307,
},
["Coletar C.A.I.X.A. Gnômica"] = {
1242327,
},
["Coletar Guardião de Gnomeregan Automatizado"] = {
1242328,
},
["Coletar Pega-gnomos Industrial Aposentado"] = {
1242329,
},
["Coletar Poste de Luz Gnômico Mecânico"] = {
1242330,
},
["Coletar Maquinário de Reivindicação Redundante"] = {
1242331,
},
["Coletar Refletor Pendente de Gnomecan"] = {
1242332,
},
["Coletar Distribuidor de Alimentos de Gnomecan"] = {
1242333,
},
["Coletar Megabobina de Tesla Gnômica"] = {
1242334,
},
["Coletar Bobina de Tesla Gnômica"] = {
1242335,
},
["Coletar Lustre de Altaforja"] = {
1242336,
},
["Coletar Emblema de Altaforja de Aço"] = {
1242337,
},
["Coletar Poste de Cerca de Altaforja"] = {
1242338,
},
["Coletar Cerca de Altaforja"] = {
1242339,
},
["Aprimoramento Empanturrado de Almas"] = {
1242347,
},
["Coletar Luz de Alerta Emergencial Pequena"] = {
1242361,
},
["Coletar Luz de Alerta Emergencial"] = {
1242362,
},
["Coletar Luz Ocular de Gnomecan"] = {
1242363,
},
["Coletar Sol Artificial em Miniatura de Gnomecan"] = {
1242364,
},
["Coletar Lança-chamas de Segurança Gnômico"] = {
1242365,
},
["Coletar Sofá Charmoso"] = {
1242366,
},
["Coletar Engrenagem P.R.E.D.I.A.L. Grande"] = {
1242367,
},
["Lupas de Precisão Olho de Mago"] = {
1242461,
},
["Lentes Cristalinas do Escriba Talassiano"] = {
1242462,
},
["Analisadores de Texto Impecáveis"] = {
1242463,
},
["Prisma Rúnico Talassiano Harmonizado"] = {
1242464,
},
["Pedra de Regresso Cósmica"] = {
1242509,
},
["Coletar Estante de Livros de Orgrimmar Pequena"] = {
1242811,
},
["Coletar Treliça de Madeira Robusta"] = {
1242813,
},
["Cinzas de Belo'ren"] = {
1242904,
},
["Traje de Meca Forjado em Luz"] = {
1243003,
},
["Coletar Poste de Cerca Gnômico"] = {
1243031,
},
["Coletar Cerca Gnômica"] = {
1243032,
},
["Coletar Caixote de Moto-contínuo"] = {
1243033,
},
["Coletar Barril de Conduto Rosqueado"] = {
1243034,
},
["Coletar Barril de Conduto Autovedante"] = {
1243035,
},
["Coletar Caixote Mecânico Pequeno"] = {
1243036,
},
["Coletar Cadeira com Parafusos"] = {
1243037,
},
["Coletar Engrenagem P.R.E.D.I.A.L. Pequena"] = {
1243038,
},
["Coletar Pilha de Engrenagens Gnômicas"] = {
1243039,
},
["Coletar Recalibrador Atômico Desativado "] = {
1243040,
},
["Coletar Mecabaú de Mecarmazenamento"] = {
1243041,
},
["Coletar Suporte de Armaria de Gnomecan"] = {
1243042,
},
["Coletar Mesa Ritualística Durável"] = {
1243043,
},
["Coletar Mesa Revestida de Couro Longa"] = {
1243044,
},
["Coletar Cômoda Aberta de Orgrimmar"] = {
1243045,
},
["Coletar Espelho de Chão de Vento Cortante"] = {
1243046,
},
["Coletar Fonte de Vento Cortante"] = {
1243047,
},
["Coletar Mesa de Piquenique do Madeireiro"] = {
1243048,
},
["Coletar Mesa Durável Longa"] = {
1243049,
},
["Coletar Mesa de Bar de Vento Cortante"] = {
1243050,
},
["Coletar Barril Listrado Espinhento Aberto"] = {
1243051,
},
["Coletar Caixote Reforçado com Ferro Aberto"] = {
1243052,
},
["Garra da Distorção Incorpórea"] = {
1243118,
},
["Zo'ya"] = {
1243337,
},
["Mergulhador Fora de Fase"] = {
1243343,
},
["Coletar Estandarte do Distrito dos Anões"] = {
1243353,
},
["Coletar Saco de Acampamento dos Grômulos"] = {
1243354,
},
["Coletar Seguravela com Presas"] = {
1243355,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Storage_Basket01.m2"] = {
1243357,
1262125,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Storage_HangingBasket01.m2"] = {
1243358,
1262126,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Furniture_Stool01.m2"] = {
1243359,
},
["Coletar Cortina de Parede Élfica Grandiosa"] = {
1243360,
},
["Coletar Decantador de Vinho da Travessa do Assassino"] = {
1243361,
},
["Coletar Vinhossol Talassiano Autosservente"] = {
1243362,
},
["Ataque da Lança Dimensional"] = {
1243411,
},
["Coletar Cama a Vapor Gnômica"] = {
1243422,
},
["Coletar Mesa com Engrenagens Gnômica"] = {
1243423,
},
["Coletar Mesa com Engrenagens Duplas"] = {
1243424,
},
["Coletar Prato de Macarrão com Caramelo e Menta"] = {
1243425,
},
["Coletar Xícara de Chá Dracthyr Elegante"] = {
1243426,
},
["Coletar Pote de Mel Gris Decorativo"] = {
1243427,
},
["Coletar Pão de Mina Fatiado de Dornic"] = {
1243428,
},
["Coletar Tijolo Queijoso da Hospitalidade Terrana"] = {
1243429,
},
["[DNT] [AUTOGEN] Collect 12BE_BloodElf_Food_CheeseBoard01.m2 - DO NOT USE - duplicate"] = {
1243430,
},
["Coletar Travesseiro Rolinho Elegante"] = {
1243431,
},
["Malevolince do Crepúsculo"] = {
1243582,
},
["Feitor Forjado no Caos"] = {
1243589,
},
["Malevolince Feroz"] = {
1243593,
},
["Malevolince Espreitarraiz"] = {
1243597,
},
["Malevolince Marfim"] = {
1243598,
},
["Coletar Saco de Dormir dos Grômulos"] = {
1243650,
},
["Coletar Cadeira de Madeira Robusta Alta"] = {
1243651,
},
["Algibeira Triunfantes de Brasões Aurorais do Campeão"] = {
1243680,
},
["Pacote Comemorativo de Brasões Aurorais do Herói"] = {
1243682,
},
["Aglomerado Glorioso de Brasões Aurorais Míticos"] = {
1243683,
},
["Bolsa de Brasões Aurorais do Veterano"] = {
1243685,
},
["Algibeira de Brasões Aurorais do Campeão"] = {
1243686,
},
["Pacote de Brasões Aurorais do Herói"] = {
1243687,
},
["Poção da Arcanista"] = {
1266554,
1329662,
},
["[DNT] [AUTOGEN] Collect 12BE_BloodElf_Lighting_LanternHanging01_Off_blue.m2 - DO NOT USE - no off li"] = {
1243756,
},
["[DNT] [AUTOGEN] Collect 12BE_BloodElf_Lighting_LanternHanging02_Off_blue.m2 - DO NOT USE - no off li"] = {
1243757,
},
["[DNT] [AUTOGEN] Collect 12BE_BloodElf_Lighting_LanternHanging03_Off_blue.m2 - DO NOT USE - no off li"] = {
1243758,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging03_blue.m2"] = {
1243759,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging02_blue.m2"] = {
1243760,
},
["Coletar Braseiro de Mana Pendente"] = {
1243761,
},
["Small Test Memento"] = {
1243778,
},
["Parápode Azhiccarano"] = {
1243818,
},
["Chamado da General-patrulheira"] = {
1243876,
},
["Tramandinga Necrótica"] = {
1243883,
},
["Poder Azerothiano"] = {
1243903,
},
["Large Test Memento"] = {
1243906,
},
["Coletar Canteiro de Cogumelos-zíngaros"] = {
1243930,
},
["Coletar Banco de Madeira Arqueado"] = {
1243932,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Decor_Spool01.m2"] = {
1243934,
},
["Molhando a Pena"] = {
1243971,
},
["Aplicar Kit de Armadura do Caçador da Floresta"] = {
1243975,
1243976,
},
["Aplicar Kit de Armadura do Batedor Talassiano"] = {
1243977,
1243978,
},
["Aplicar Kit de Armadura do Cavaleiro Sangrento"] = {
1243979,
1243980,
},
["Contemple!"] = {
1269949,
},
["Pena do Escritor Inspirado"] = {
1243994,
},
["Materiais da Travessa do Assassino"] = {
1259297,
},
["Ceifador Corrompido da Guarda Sombria"] = {
1244007,
1246544,
},
["Portão Etéreo Caótico"] = {
1244008,
1246837,
},
["Caixote de Suprimentos K'areshi"] = {
1244013,
},
["Caixote de Suprimentos dos Corretores"] = {
1244065,
},
["Console de Lócus"] = {
1244076,
},
["Barraca Etérea"] = {
1244085,
},
["Óculos K'areshi Superajustados"] = {
1244099,
},
["Coletar Prensa de Kafa"] = {
1244104,
},
["Caminho Oculto do Espreitador Fásico"] = {
1244113,
},
["Coletar Tomo da Astúcia de Umbraforja"] = {
1244117,
},
["Coletar Tomo da Sabedoria Pandarênica"] = {
1244118,
},
["Coletar Tomo da Fé Draeneica"] = {
1244119,
},
["Coletar Anotações de Trabalho do Escriba"] = {
1244120,
},
["Coletar Quadro \"Despensa Acolhedora\""] = {
1244121,
},
["Coletar Quadro \"Fruto da Arcan'dor\""] = {
1244122,
},
["Coletar Quadro \"Levantem os Olhos\""] = {
1244123,
},
["Coletar Quadro \"Conjuração Saudável\""] = {
1244124,
},
["Coletar Quadro \"Os Lírios-d'Água\""] = {
1244125,
},
["Coletar Quadro \"Passos Interrompidos\""] = {
1244126,
},
["Coletar Quadro \"Pelo Portal\""] = {
1244127,
},
["Coletar Quadro \"Sóis Sorridentes\""] = {
1244128,
},
["Coletar Quadro \"Perspectiva dos Shu'halo\""] = {
1244129,
},
["Coletar Quadro \"Agouro do Sábio das Marés\""] = {
1244130,
},
["Coletar Quadro \"O Destino de Toda a Vida\""] = {
1244131,
},
["Coletar Tomo da Resiliência dos Renegados"] = {
1244132,
},
["Coletar Quadro \"Chá e Pecado\""] = {
1244133,
},
["Coletar Quadro \"Vingador da Luz\""] = {
1244134,
},
["Coletar Tomo da Dedicação Dragônica Aberto"] = {
1244135,
},
["Coletar Tomo do Dragão Perdido"] = {
1244136,
},
["Coletar Tomo de Revelações do Relicário"] = {
1244137,
},
["Coletar Registros do Escriba Kaheti"] = {
1244138,
},
["Coletar Tomo de Diretivas Telúricas"] = {
1244139,
},
["Coletar Banco Coberto de Peles Largo"] = {
1244140,
},
["Coletar Espelho de Parede de Vento Cortante"] = {
1244141,
},
["Coletar Gamela de Água do Fazendeiro"] = {
1244142,
},
["Coletar Cocho Robusto com Feno"] = {
1244143,
},
["Coletar Banco de Pedra Entalhado"] = {
1244144,
},
["[DNT] [AUTOGEN] Collect Plush Cushioned Chair - DO NOT USE - new asset coming"] = {
1244145,
},
["Coletar Braseiro Robusto"] = {
1244146,
},
["Coletar Poste de Iluminação do Marco do Fundador"] = {
1244147,
},
["Coletar Poste de Luz do Marco do Fundador"] = {
1244148,
},
["Coletar Cocho Robusto"] = {
1244149,
},
["Collect [DNT] Unlit Tusked Sconce - DO NOT USE"] = {
1244150,
},
["Coletar Arandela Pendente com Presas"] = {
1244151,
},
["Coletar Barril Listrado com Chifres"] = {
1244152,
},
["Coletar Barril Listrado com Chifres Aberto"] = {
1244153,
},
["Coletar Banco de Orgrimmar Longo"] = {
1244154,
},
["Coletar Caixote Listrado Rústico"] = {
1244155,
},
["Coletar Caixote Listrado Rústico Aberto"] = {
1244156,
},
["Sincronizando Poder Infinito"] = {
1244172,
},
["Máscara do Mergulhador Fásico"] = {
1244178,
},
["Indumentária: Traje de Banho Atador do Caos"] = {
1244197,
},
["Centelha de Luz Estelar Fraturada"] = {
1244210,
},
["Elekk Crivado de Trovões"] = {
1244247,
},
["Elekk Calcinado em Cinzas"] = {
1244259,
},
["Elekk Arrasado pelo Caos"] = {
1244260,
},
["Elekk Forjado da Legião"] = {
1244261,
},
["Evocar Monumento de Jade"] = {
1244268,
},
["Arsenal: Armamento Etéreo"] = {
1244280,
},
["Coletar Mesa de Madeira Coberta Pequena"] = {
1244372,
},
["Coletar Mesa de Madeira Robusta Pequena"] = {
1244373,
},
["Lembrança das Eras Ressoante"] = {
1244387,
},
["Lembrança das Eras Aperfeiçoada"] = {
1244388,
},
["Luneta do Caçador de Essência"] = {
1244402,
},
["Aetercélula Manaforjada"] = {
1244405,
},
["Gaze Etérea Simbiótica"] = {
1244406,
},
["Devorador de Essência Incorpóreo"] = {
1244410,
1247205,
},
["Mana Fátuo Pervertido"] = {
1244417,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Crafting_Tool01.m2"] = {
1244422,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Decor_Spoon01.m2"] = {
1244423,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Defense_Barricade01.m2"] = {
1244424,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Defense_Barricade01_Destroyed.m2"] = {
1244425,
},
["Coletar Jardineira Fúngica Feita com Maestria"] = {
1244426,
},
["Coletar Jarra Fúngica Lacrada"] = {
1244427,
},
["Coletar Jarra Fúngica Aberta"] = {
1244428,
},
["Coletar Almofada de Assento Elegante"] = {
1244429,
},
["Indumentária: Vestuário Lazúli do Cavalgavil"] = {
1244438,
},
["Indumentária: Moda do Vilciclista Fanático"] = {
1244440,
},
["Indumentária: Vestuário do Fogo do Inferno do Aníquilus"] = {
1244442,
},
["Indumentária: Vestuário Arcano do Aníquilus"] = {
1244445,
},
["Coletar Pilha de Bolinhos de Mushan"] = {
1244573,
},
["Coletar Cadeira de Orgrimmar Pequena"] = {
1244574,
},
["Coletar Travessa de Kebab de Draco"] = {
1244575,
},
["Coletar Travessa de Fera-do-rio Assada"] = {
1244576,
},
["Coletar Travessa de Florafruta de Valdrakken"] = {
1244577,
},
["Coletar Travessa de Costelas de Brúfalo"] = {
1244579,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Crafting_Tool02.m2"] = {
1244580,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Decor_KnickKnacks01.m2"] = {
1244581,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Decor_KnickKnacks02.m2"] = {
1244582,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Decor_Bowl01.m2"] = {
1244583,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Decor_Bowl02.m2"] = {
1244584,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Defense_Spear01.m2"] = {
1244585,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Defense_Shield01.m2"] = {
1244586,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Defense_BlowGun01.m2"] = {
1244587,
},
["Coletar Vaso de Harandar Rústico"] = {
1244588,
},
["Coletar Podrumelo Luminoso"] = {
1244589,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_Brazier01_Unlit.m2"] = {
1244590,
},
["Esporos Promissores"] = {
1244614,
},
["Coletar Porta Entalhada Elegante"] = {
1244954,
},
["Coletar Treliça de Vinha-do-bosque Élfica"] = {
1244955,
},
["Coletar Braseiro com Sinal Pandarênico"] = {
1245016,
},
["Coletar Atril do Erudito Pandarênico"] = {
1245017,
},
["Coletar Estante de Livros do Erudito Pandarênico"] = {
1245019,
},
["Coletar Incensório do Tempo de Jade"] = {
1245020,
},
["Coletar Portal Apexis"] = {
1245021,
},
["Coletar Pedestal de Dalaran"] = {
1245023,
},
["Coletar Braseiro Titânico da M.A.D.R.E."] = {
1245024,
},
["Coletar Olho Capturado de N'Zoth"] = {
1245026,
},
["Coletar Estante de Livros do Andarilho das Lendas"] = {
1245027,
},
["Coletar Despensa Pandarênica"] = {
1245028,
},
["Ódio Fraturador de Mentes"] = {
1245148,
1246378,
},
["Corcel Gélido do Cavaleiro Sem Cabeça"] = {
1245197,
},
["Corcel Macabro do Cavaleiro Sem Cabeça"] = {
1245198,
},
["Corcel Flamejante do Cavaleiro Sem Cabeça"] = {
1245202,
},
["Corcel Santificado do Cavaleiro Sem Cabeça"] = {
1245205,
},
["Coletar Portão de Ferro dos Presa do Dragão"] = {
1245211,
},
["Coletar Poste de Pedra Pandarênico"] = {
1245212,
},
["Coletar Poste de Luz de Pedra Pandarênico"] = {
1245213,
},
["Coletar Pipa da Garça Vermelha"] = {
1245214,
},
["Coletar Lanternas de Papel Pendentes"] = {
1245215,
},
["Coletar Lanterna Pendente da Sorte"] = {
1245216,
},
["Coletar Panela de Meia Colina"] = {
1245217,
},
["Coletar Poço de Pata'don"] = {
1245218,
},
["Coletar Banco do Viajante Sortudo"] = {
1245220,
},
["Coletar Fonte Dragônica do Templo de Jade"] = {
1245221,
},
["Coletar Barrilete de Cerveja Malte do Trovão"] = {
1245222,
},
["Coletar Tapete Geométrico Pandarênico"] = {
1245223,
},
["[DNT] [AUTOGEN] Collect Kun-Lai Lacquered Rickshaw - do not use - new asset"] = {
1245224,
},
["Coletar Pedestal de Kotmogu"] = {
1245225,
},
["Coletar Orbe do Poder de Kotmogu"] = {
1245226,
},
["Coletar Carrinho de Bolinhos Perene"] = {
1245227,
},
["[DNT] [AUTOGEN] Collect Hanging Paper Lanterns - do not use - duplicate"] = {
1245228,
},
["Coletar Bandeira de Duelo da Aliança"] = {
1245229,
},
["Coletar Bandeira de Duelo da Horda"] = {
1245230,
},
["Coletar Bandeira das Sentinelas da Asa de Prata"] = {
1245231,
},
["Coletar Bandeira dos Pioneiros do Brado Guerreiro"] = {
1245232,
},
["[DNT] [AUTOGEN] Collect Kyrian Spirit Healer - DO NOT USE - NPC tech not ready yet"] = {
1245233,
},
["Coletar Vagonete da Mina Rastaterra"] = {
1245234,
},
["Coletar Cristal de Cargafunda"] = {
1245235,
},
["Coletar Canhão de Distorção K'areshi Desativado"] = {
1245236,
},
["Coletar Lareira Pandarênica"] = {
1245237,
},
["Coletar Bandeira de Duelo do Desafiante"] = {
1245253,
},
["Coletar Estandarte de Campo de Batalha da Aliança"] = {
1245254,
},
["Coletar Estandarte da Aliança Fortificado"] = {
1245255,
},
["Coletar Estandarte de Campo de Batalha da Horda"] = {
1245256,
},
["Coletar Estandarte da Horda Fortificado"] = {
1245257,
},
["Coletar Estandarte de Campo de Batalha Incontestado"] = {
1245258,
},
["Coletar Bandeira de Campo de Batalha de Eternévoa"] = {
1245259,
},
["Coletar Potencialização de Berserker"] = {
1245260,
},
["Coletar Cristal Enigmático Roxo"] = {
1245261,
},
["Coletar Potencialização de Curandeiro"] = {
1245262,
},
["Coletar Potencialização de Corredor"] = {
1245263,
},
["Coletar Cama do Sábio Pandarênico"] = {
1245264,
},
["Coletar Potencialização de Guardião"] = {
1245265,
},
["Coletar Potencialização Entrópica"] = {
1245266,
},
["Coletar Potencialização Misteriosa"] = {
1245267,
},
["Coletar Poste de Luz do Pântano Zíngaro"] = {
1245268,
},
["Coletar Pequeno Canteiro de Cogumelos-zíngaros"] = {
1245269,
},
["Coletar Prateleira-zíngara Resistente"] = {
1245270,
},
["Coletar Árvore do Pântano Zíngaro Alaranjada"] = {
1245272,
},
["Coletar Tigela de Cogumelo-zíngaro Luminosa"] = {
1245273,
},
["Coletar Xícara de Cogumelo-zíngaro Luminosa"] = {
1245274,
},
["Coletar Árvore do Pântano Zíngaro Azulada"] = {
1245275,
},
["Coletar Árvore do Pântano Zíngaro Esverdeada"] = {
1245276,
},
["Coletar Árvore do Pântano Zíngaro Arroxeada"] = {
1245277,
},
["Coletar Árvore do Pântano Zíngaro Seca"] = {
1245278,
},
["Coletar Árvore do Pântano Zíngaro Seca Luminosa"] = {
1245279,
},
["Coletar Cogumelo-zíngaro Pulsante"] = {
1245281,
},
["[DNT] [AUTOGEN] Collect Orange Spore Light - endeavor canceled (inside only)"] = {
1245282,
},
["[DNT] [AUTOGEN] Collect Spore Light - endeavor canceled (inside only)"] = {
1245283,
},
["Coletar Estandarte Marcado pelo Caos Galáctico"] = {
1245285,
},
["Grifo de Northeron Adornado"] = {
1245357,
},
["Grifo do Ninho da Águia do Sumo Xamã"] = {
1245358,
},
["Grifo do Planalto Candente"] = {
1245359,
},
["Guia Celeste Brasalado"] = {
1245361,
},
["Pé-de-brisa Turrão"] = {
1245370,
},
["Pedra do Caos K'areshi"] = {
1245440,
},
["Voador do Caos Escarlate"] = {
1245517,
},
["Memória Cristalizada"] = {
1251835,
1251838,
1251839,
1251841,
1251842,
1251843,
1251844,
1251846,
1251848,
1251850,
},
["Coletar Barraca do Mercador Filho da Noite"] = {
1245601,
},
["Coletar Leito de Luxo de Suramar"] = {
1245603,
},
["Auroque Astral"] = {
1245604,
},
["Coletar Biblioteca de Suramar"] = {
1245605,
},
["Coletar Banco dos Filhos da Noite"] = {
1245606,
},
["Coletar Balcão de Vinho Arcano"] = {
1245607,
},
["Corantes do Vento"] = {
1245621,
},
["Coletar Caixote Laqueado Pandarênico"] = {
1245655,
},
["Coletar Barraca do Pico da Serenidade"] = {
1245656,
},
["Coletar Sino Cerimonial de Shaohao"] = {
1245657,
},
["Esporos-bomba"] = {
1245662,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Decor_Pillow01_Destroyed.m2"] = {
1245802,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_BeanBag01_Destroyed.m2"] = {
1245803,
},
["Indumentária: Coleção Gélida do Cavaleiro"] = {
1245880,
},
["Coletar Lanterna dos Filhos da Noite"] = {
1245894,
},
["Coletar Poste de Cerca de Suramar"] = {
1245895,
},
["Coletar Arandela de Suramar"] = {
1245896,
},
["Coletar Assento Shal'dorei"] = {
1245897,
},
["Coletar Tapete Shal'dorei Tradicional Grande"] = {
1245898,
},
["Coletar Mesa de Suramar Ornada"] = {
1245899,
},
["Coletar Mesa de Suramar Ornada Coberta"] = {
1245900,
},
["Coletar Mesa de Suramar Quadrada"] = {
1245901,
},
["Coletar Mesa de Suramar Quadrada Coberta"] = {
1245902,
},
["Coletar Mesa de Suramar Coberta Pequena"] = {
1245903,
},
["Coletar Mesa de Joalheiro dos Filhos da Noite"] = {
1245904,
},
["Coletar Tapete Shal'dorei Tradicional"] = {
1245905,
},
["Coletar Tapete Shal'dorei Circular"] = {
1245906,
},
["Coletar Prateleira de Parede dos Filhos da Noite"] = {
1245907,
},
["Coletar Cerca de Suramar"] = {
1245908,
},
["Coletar Célula de Contenção de Suramar"] = {
1245909,
},
["Coletar Poste de Iluminação de Suramar"] = {
1245910,
},
["Coletar Caixote de Armazenamento de Suramar"] = {
1245912,
},
["Travessa de Minas e Queijo de Dornic"] = {
1245993,
},
["Indumentária: Coleção Macabra do Cavaleiro"] = {
1246036,
},
["Indumentária: Coleção Flamejante do Cavaleiro"] = {
1246039,
},
["Indumentária: Coleção Santificada do Cavaleiro"] = {
1246041,
},
["Coletar Janela de Suramar"] = {
1246069,
},
["Coletar Barraca Externa Shal'dorei"] = {
1246070,
},
["Coletar Cabeça de Dragão Esquelético do Tirocerto"] = {
1246075,
},
["Bravura Fumegante"] = {
1246166,
},
["Coletar Boneco-alvo de Pandaren"] = {
1246181,
},
["Coletar Caneco da CervaFest Tradicional"] = {
1246265,
},
["Coletar Boneco-alvo de Venthyr"] = {
1246266,
},
["Coletar Mesa de Pedra Dracônica"] = {
1246267,
},
["Coletar Mesa de Pedra Pentagonal"] = {
1246268,
},
["Coletar Arandela de Valdrakken"] = {
1246269,
},
["Coletar Barril Listrado de Valdrakken"] = {
1246270,
},
["Coletar Caixote de Armazenamento de Valdrakken"] = {
1246271,
},
["Coletar Caixote de Armazenamento de Valdrakken Comprido"] = {
1246272,
},
["Coletar Cerca de Valdrakken"] = {
1246273,
},
["Coletar Poste de Cerca de Valdrakken"] = {
1246274,
},
["Coletar Vaso de Valdrakken Verdejante"] = {
1246275,
},
["Coletar Fonte de Jardim de Valdrakken"] = {
1246276,
},
["Coletar Telescópio de Thaldraszus"] = {
1246277,
},
["Coletar Cama-ninho Dracônica"] = {
1246278,
},
["Collect [DNT] Valdrakken Bookcase - DO NOT USE - newer asset in place"] = {
1246279,
},
["Coletar Lustre de Valdrakken"] = {
1246280,
},
["Coletar Tomos do Dracthyr Estudioso"] = {
1246281,
},
["Coletar Literatura da Revoada Dragônica Azul"] = {
1246282,
},
["Coletar Literatura da Revoada Dragônica Verde"] = {
1246283,
},
["Coletar Literatura da Revoada Dragônica Vermelha"] = {
1246284,
},
["Coletar Tapete Dracônico Circular"] = {
1246285,
},
["Coletar Bandido de Um Braço Não Fatal"] = {
1246286,
},
["[DNT] [AUTOGEN] Collect DuelingFlag_HousingProp.m2 - DO NOT USE - tester asset"] = {
1246287,
},
["Coletar O Grande Tesouro"] = {
1246288,
},
["Coletar Portal para a Danação"] = {
1246289,
},
["M3DI de Bolso"] = {
1246312,
},
["Evocar Médi"] = {
1246335,
},
["Arsenal: Armamentos do Martelo do Crepúsculo Desgastados"] = {
1246619,
},
["Poção da Concentração"] = {
1246673,
},
["Poção do Sábio"] = {
1246679,
},
["Poção da Energia"] = {
1319562,
},
["Medir Corrupção"] = {
1246762,
},
["Coletar Mesa de Armazenamento de Vento Cortante"] = {
1246777,
},
["Voador do Caos Lazúli"] = {
1246781,
},
["Fatiota do Galgaluz"] = {
1246785,
},
["Lira Sin'dorei Adornada com Joias"] = {
1246891,
},
["Estátua Altaneira Resplandecente"] = {
1246892,
},
["Réplica de Mural Haranir"] = {
1246893,
},
["Ampulheta Sin'dorei Rutilante"] = {
1246894,
},
["Picareta Sin'dorei Animada"] = {
1246902,
},
["Repositório de Postagens Ren'dorei"] = {
1246903,
},
["Martelo Sin'dorei Animado"] = {
1246906,
},
["Tomo Enfeitiçado das Magias Talassianas"] = {
1246907,
},
["Fogueira de Acampamento Fogorraiz"] = {
1246908,
},
["Vinhossol Talassiano Autosservente"] = {
1246909,
},
["Travesseiro de Luaprata Chique"] = {
1246919,
},
["Indumentária: Coleção Cerimonial dos Barbabronze"] = {
1246924,
},
["Indumentária: Coleção Cerimonial do Mensageiro"] = {
1246928,
},
["Alforge do Andacaos"] = {
1246929,
},
["Cama com Dossel Haranir"] = {
1246939,
},
["Mesa Haranir Simples"] = {
1246940,
},
["Tapete Haranir Costurado"] = {
1246941,
},
["Cadeira Haranir Robusta"] = {
1246942,
},
["Travesseiro de Couro Haranir Macio"] = {
1246943,
},
["Indumentária: Coleção Cerimonial dos Martelo Feroz"] = {
1246946,
},
["Indumentária: Coleção Cerimonial dos Ferro Negro"] = {
1246951,
},
["Essência Umbrática"] = {
1246966,
},
["Coletar Maleta de Ventobravo"] = {
1246969,
},
["Coletar Mesa de Madeira de Ventobravo Grande"] = {
1246970,
},
["Coletar Banco de Madeira de Ventobravo"] = {
1246971,
},
["Coletar Banquinho de Madeira de Ventobravo"] = {
1246972,
},
["Coletar Mesa de Madeira de Ventobravo"] = {
1246973,
},
["Coletar Pedregulho Arredondado"] = {
1246974,
},
["Coletar Pedregulho Achatado"] = {
1246975,
},
["Coletar Pedregulho da Colina"] = {
1246976,
},
["Coletar Placa do Marco do Fundador"] = {
1247068,
},
["Coletar Glaive Kaldorei Ornamental"] = {
1247069,
},
["Coletar Refinaria de Kafa dos Grômulos"] = {
1247070,
1262463,
},
["Coletar Tenda dos Grômulos"] = {
1247071,
},
["Coletar Pilha de Canecas de Kafa"] = {
1247072,
},
["Coletar Creme de Kafa"] = {
1247073,
1262469,
},
["Coletar Quadro de Avisos do Saguão da Destreza"] = {
1247074,
1262470,
},
["Coletar Mesa de Kafa de Dalaran"] = {
1247075,
1262474,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Structure_Statue02.m2"] = {
1247076,
},
["Pilar de Estase"] = {
1247083,
},
["Amortalhado em Sombras"] = {
1247091,
},
["Dádiva do Tecnomante"] = {
1247093,
},
["Saciar"] = {
1247244,
},
["Tambor dos Vínculos Renovados"] = {
1247311,
},
["Coletar Suporte de Barris de Ventobravo"] = {
1247323,
},
["Coletar Cesta Trançada de Cerro Oeste"] = {
1247324,
},
["Coletar Gazebo de Ventobravo"] = {
1247325,
},
["Coletar Treliça e Bacia de Ventobravo"] = {
1247326,
},
["Coletar Treliça Arqueada de Ventobravo"] = {
1247327,
},
["Coletar Banheiro de Madeira"] = {
1247328,
},
["Coletar Prateleira de Escriba Kaldorei"] = {
1247329,
},
["Coletar Fogueira para Cozinhar"] = {
1247331,
},
["Coletar Palma Suculenta de Vento Cortante"] = {
1247332,
},
["Coletar Cacto Lutador de Vento Cortante"] = {
1247333,
},
["Coletar Bredo de Vento Cortante"] = {
1247334,
},
["Coletar Palmeira de Vento Cortante"] = {
1247335,
},
["Coletar Arbusto de Mirtilos de Nagrand"] = {
1247336,
},
["Coletar Arbusto de Hosta dos Sertões"] = {
1247337,
},
["Coletar Árvore de Lancígnea de Azshara"] = {
1247338,
},
["Coletar Gramado de Vento Cortante Robusto"] = {
1247339,
},
["Coletar Cacto de Durotar em Flor"] = {
1247340,
},
["Coletar Árvore de Acácia de Vento Cortante"] = {
1247341,
},
["Coletar Brancarbusto de Elwynn"] = {
1247342,
},
["Coletar Jujubeira de Vento Cortante"] = {
1247343,
},
["Coletar Flores Ásteres do Poente"] = {
1247344,
},
["Coletar Pincel Cor-de-rosa de Vento Cortante"] = {
1247345,
},
["Coletar Penumbrosa"] = {
1247346,
},
["Coletar Arbusto de Baga do Crepúsculo"] = {
1247347,
},
["Coletar Sombrearbusto da Floresta do Crepúsculo"] = {
1247348,
},
["Coletar Hera Trepadeira em Treliça"] = {
1247349,
},
["Coletar Arbusto de Plátano da Floresta do Crepúsculo"] = {
1247350,
},
["Coletar Flor Espiritual"] = {
1247351,
},
["Coletar Rosa Guilneana Cor-de-rosa"] = {
1247352,
},
["Coletar Arbusto do Alvorecer de Luaprata"] = {
1247353,
},
["Coletar Gramado Florescente do Marco do Fundador"] = {
1247354,
},
["Coletar Pilha de Folhas de Outono"] = {
1247355,
},
["Coletar Castanheira Jovem"] = {
1247356,
},
["Coletar Arbusto-ígneo de Vento Cortante"] = {
1247357,
},
["Coletar Pedra Memorial Dracônica"] = {
1247358,
},
["Coletar Grande Espelho do Dragão"] = {
1247359,
},
["Coletar Banquinho de Pedra de Valdrakken"] = {
1247360,
},
["Coletar Trono Dourado de Valdrakken"] = {
1247361,
},
["Coletar Jogo de Chá de Dracthyr Elegante"] = {
1247362,
},
["Coletar Baú de Tesouro do Dragão"] = {
1247363,
},
["Coletar Tenda do Mercado de Valdrakken"] = {
1247364,
},
["Coletar Caixote de Madeira Élfico"] = {
1247365,
},
["Coletar Bancada de Trabalho de Ventobravo"] = {
1247389,
},
["Coletar Mesa do Escriba de Vila Norte"] = {
1247390,
},
["Coletar Tenda do Joalheiro"] = {
1247391,
},
["Casinha do Cachorro de Madeira"] = {
1247392,
},
["Coletar Cama de Soldado da Aliança"] = {
1247393,
},
["Coletar Carroça de Mascate de Ventobravo"] = {
1247394,
},
["Bravura Calcinante"] = {
1247422,
},
["Acerto Crítico Renovado"] = {
1247568,
},
["Aceleração Renovada"] = {
1247569,
},
["Maestria Renovada"] = {
1247570,
},
["Versatilidade Renovada"] = {
1247571,
},
["[DNT] Freedom"] = {
1247603,
},
["Presente de Shadra"] = {
1247624,
},
["Estrela num Pote"] = {
1247681,
},
["Coletar Cadeira de Praia com Porta-copo Goblínica Relaxante"] = {
1247660,
},
["Coletar Banquinho de Amirdrassil"] = {
1247661,
},
["Bombardeiro da CervaFest"] = {
1247662,
},
["Coletar Prateleira Élfica Adorável"] = {
1247666,
},
["Armadilha de Lampejo Artesanal"] = {
1247687,
},
["Indumentária: Placas do Capitão Marcado pelo Caos"] = {
1247748,
},
["Indumentária: Equipamento de Batalha do Golpeador Marcado pelo Caos"] = {
1247749,
},
["Indumentária: Vestuário da Lâmina Marcada pelo Caos"] = {
1247750,
},
["Indumentária: Envoltório do Vidente Marcado pelo Caos"] = {
1247751,
},
["Indumentária: Trouxa de Mantos Etéreos"] = {
1247772,
},
["Indumentária: Estoque de Faixas K'areshi"] = {
1247776,
},
["Indumentária: Baú de Faixas Etéreas"] = {
1247779,
},
["Coletar Cerca de Elwynn"] = {
1247780,
},
["Coletar Poste de Cerca de Elwynn"] = {
1247781,
},
["Coletar Barraquinha de Comida de Vila d'Ouro"] = {
1247782,
},
["Coletar Seguravela do Andarilho Urbano"] = {
1247783,
},
["Coletar Barril de Vila Norte"] = {
1247784,
},
["Coletar Caixote de Armazenamento de Madeira"] = {
1247785,
},
["Coletar Mesa de Desenho do Arquiteto"] = {
1247786,
},
["Coletar Cavalete de Armas de Ventobravo"] = {
1247787,
},
["Coletar Gramado de Elwynn"] = {
1247788,
},
["Coletar Trecho de Grama de Elwynn"] = {
1247789,
},
["[DNT] [AUTOGEN] Collect Rugged Brazier - DO NOT USE - neighborhood use only"] = {
1247790,
},
["Collect [DNT] Standing Rugged Brazier - DO NOT USE - neighborhood use only"] = {
1247791,
},
["[DNT] [AUTOGEN] Collect Rugged Fire Pit - DO NOT USE - neighborhood use only"] = {
1247792,
},
["Coletar Cabeça de Cavacorne Montada de Rosarães"] = {
1247793,
},
["Coletar Cabeça de Alce Montada de Rosarães"] = {
1247794,
},
["Coletar Rotunda Corrompida pelo Caos"] = {
1247795,
},
["Coletar Cadeira de Madeira Bruta"] = {
1247796,
},
["Coletar Gramado Pequeno de Elwynn"] = {
1247797,
},
["Coletar Baú do Tesouro da Serpente das Nuvens Dourada"] = {
1248037,
},
["Coletar Cavalete de Armas das Cinco Auroras"] = {
1248039,
},
["Coletar Altar das Cinco Auroras do Peixe Fumegante"] = {
1248040,
},
["Coletar Carrinho de Ensopado Pata de Ferro"] = {
1248041,
},
["Coletar Lanterna de Ferro Encoberta"] = {
1248042,
},
["Coletar Lampião de Ventobravo"] = {
1248043,
},
["Coletar Réplica do Altar de Sangrevil"] = {
1248044,
},
["[DNT] [AUTOGEN] Collect Dreadscar Battle Planning Map - do not use - new asset"] = {
1248045,
},
["Coletar Mesa de Planejamento das Cinco Auroras"] = {
1248046,
},
["Coletar Estandarte da Colheita Negra"] = {
1248047,
},
["Ornato do Corsário Véu-de-sal"] = {
1248104,
},
["Sementino Distorcido pelo Éter"] = {
1248307,
},
["Extrair Fibra"] = {
1248106,
},
["Coletar Gongo do Monastério"] = {
1248166,
},
["Coletar Estante de Livros Chagamedo"] = {
1248167,
},
["Coletar Estrado Chagamedo"] = {
1248168,
},
["Coletar Máscara Tiki Furiosa"] = {
1248176,
},
["Coletar Máscara de Vodu Misteriosa"] = {
1248177,
},
["Coletar Máscara Amani Tocada no Espírito"] = {
1248178,
},
["Coletar Mesa do Caos Cósmico"] = {
1248179,
},
["Coletar Estátua Altaneira Resplandecente"] = {
1248180,
},
["Indumentária: Clâmides Aladas da Sentinela Oca"] = {
1248215,
},
["Indumentária: Capavis Ferozes do Canisvil das Chamas"] = {
1248220,
},
["Indumentária: Plumas da Mãe Águia"] = {
1248221,
},
["Indumentária: Mantos Rúnicos Imaculados do Tecencantos"] = {
1248223,
},
["Indumentária: Mortalhas do Arauto da Meia-noite"] = {
1248224,
},
["Indumentária: Brilho Efêmero do Áugure"] = {
1248225,
},
["Indumentária: Brisa das Tempestades Desabadas"] = {
1248226,
},
["Indumentária: Mantos Dourados do Batalhão Luzidio"] = {
1248228,
},
["Indumentária: Memórias de uma Estrela Agonizante"] = {
1248230,
},
["Indumentária: Capas do Eclipse Súbito"] = {
1248231,
},
["Indumentária: Xales da Fúria Canalizada"] = {
1248232,
},
["Indumentária: Loucura Onividente do Inquisidor"] = {
1248233,
},
["Indumentária: Capas da Arma Viva"] = {
1248234,
},
["Fatiota do Andacaos"] = {
1248235,
},
["Coletar Braseiro Pendente Tauren"] = {
1248238,
},
["Chifre-crista Kalu'ak"] = {
1248309,
},
["Indumentária: Vestidura do Vidente Desprendido"] = {
1248310,
},
["Indumentária: Induto da Lâmina Desprendida"] = {
1248311,
},
["Indumentária: Equipamento do Golpeador Desprendido"] = {
1248312,
},
["Indumentária: Placas Completas do Capitão Desprendido"] = {
1248313,
},
["Coletar Planetário da Colheita Negra"] = {
1248330,
},
["Coletar Arandela Esfumaçada"] = {
1248448,
},
["Pergaminho do Templo de Zin-Malor"] = {
1248495,
},
["Sinalizar para Astre"] = {
1248496,
},
["Bolsa sem Fundo de Entropia"] = {
1248507,
},
["Título da Celebração Bronze: Entusiasta de Khaz Algar"] = {
1248520,
},
["Barril Ren'dorei Resistente"] = {
1248619,
},
["Banco de Bronze Sereno"] = {
1248620,
},
["Tomo Tocado pelo Caos Flutuante"] = {
1248621,
},
["Prateleira Sin'dorei Caseira"] = {
1248622,
},
["Pena do Compositor Animado"] = {
1248623,
},
["Pergaminho Sin'dorei Aberto"] = {
1248624,
},
["Livro do Canto Eterno Dourado"] = {
1248625,
},
["Pena de Fênix Sin'dorei"] = {
1248626,
},
["Prateleiras de Parede Caseiras"] = {
1248627,
},
["Pergaminho Suspenso Selvagem"] = {
1248628,
},
["Placa de Harandar"] = {
1248630,
},
["Estante de Livros Imponente Magnífica"] = {
1248631,
},
["Montar Cocar"] = {
1248651,
},
["Equipamento Fantasma"] = {
1263310,
},
["Pilha de Cronoquestões"] = {
1248769,
},
["Indumentária: Vestuário do Sectário do Crepúsculo Bem Gasto"] = {
1248993,
},
["Varinha de Proporções Diminutas"] = {
1248999,
},
["Coletar Réplica da Forja Maldita dos Nathrezim"] = {
1249083,
},
["Coletar Réplica da Forja de Odyn"] = {
1249084,
},
["Coletar Aparador de Glaive Illidari"] = {
1249085,
},
["Coletar Braseiro da Fortaleza Celeste"] = {
1249086,
},
["Coletar Mesa de Guerra da Fortaleza Celeste"] = {
1249087,
},
["Coletar Estandarte Illidari"] = {
1249088,
},
["Coletar Sentinela Caveira Illidari"] = {
1249089,
},
["Coletar Estandarte Valarjar"] = {
1249090,
},
["Coletar Barrilete de Celebração Valarjar"] = {
1249091,
},
["Coletar Muralha de Escudos Valarjar"] = {
1249092,
},
["[DNT] Turn Snapdragons"] = {
1249137,
},
["Pergaminho do Poder"] = {
1249178,
},
["Coletar Mapa de Patrulha do Martelo Vil"] = {
1249218,
},
["Coletar Incensório do Preservador"] = {
1249225,
},
["Coletar Cavalete de Armas Dracthyr"] = {
1249226,
},
["Coletar Tapete Elegante de Conjurante"] = {
1249227,
},
["Coletar Estandarte Opalino do Aumentador"] = {
1249228,
},
["Coletar Mesa do Artesão Dracônico"] = {
1249229,
},
["Coletar Poleiro da Mantícora"] = {
1249231,
},
["Coletar Cavalete de Lanças da Fortaleza Celeste"] = {
1249232,
},
["Coletar Espelho de Chão Élfico"] = {
1249242,
},
["Coletar Estátua de Sin'dorei Reverente"] = {
1249243,
},
["Dundun"] = {
1249256,
1298951,
},
["Coletar Réplica do Tomo dos Segredos Vis"] = {
1249367,
},
["Fulgor Solar"] = {
1249369,
},
["Acordo: Cartel Zo"] = {
1249462,
1249463,
},
["Acordo: Cartel Ba"] = {
1249465,
1249466,
},
["Acordo: Cartel Om"] = {
1249467,
1249468,
},
["Encanto Espirituoso - Etéreo"] = {
1249469,
},
["Transmorfador do Cartel"] = {
1249473,
},
["Pergaminho dos Elementos"] = {
1249538,
},
["Pergaminho da Fluidez"] = {
1249541,
},
["Indumentária: Coleção de Inverno do Nobre"] = {
1249608,
},
["Indumentária: Coleção de Inverno do Marinheiro"] = {
1249611,
},
["Indumentária: Coleção de Inverno de Drustvar"] = {
1249614,
},
["Indumentária: Coleção do Inverno Tocado pelo Caos"] = {
1249622,
},
["Coletar Saco de Suprimentos Amani"] = {
1249653,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Crafting_Tool03.m2"] = {
1249654,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Storage_Barrel01.m2"] = {
1249655,
},
["Coletar Barril Fungoriano"] = {
1249656,
},
["Coletar Placa de Rua do Marco do Fundador"] = {
1249842,
},
["Coletar Placa de Orientação do Marco do Fundador"] = {
1249843,
},
["Coletar Braseiro do Devastador"] = {
1249844,
},
["Vackpack [DNT]"] = {
1249861,
},
["Indumentária: Vestuário Florestal do Aldeão"] = {
1250083,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_Lantern01.m2"] = {
1250086,
},
["Coletar Boas-vindas Douradas Sin'dorei"] = {
1250092,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_Lantern01_Unlit.m2"] = {
1250093,
},
["Indumentária: Vestuário Litorâneo do Aldeão"] = {
1250109,
},
["Indumentária: Vestuário Rural do Aldeão"] = {
1250112,
},
["Indumentária: Vestuário Urbano do Aldeão"] = {
1250113,
},
["Coletar Banqueta de Madeira Pequena"] = {
1250219,
},
["Coletar Cavalete de Armas com Presas"] = {
1250220,
},
["Coletar Banheira de Orgrimmar Vazia"] = {
1250221,
},
["Coletar Letreiro de Pedra Rúnico"] = {
1250222,
},
["11.2 Delves - Fungarians01 - V04 - Pickup and Carry Object: Send Event (Hufton)"] = {
1250281,
},
["Chifre-crista Jubartestado"] = {
1250285,
},
["Chifre-crista Andabanquisa"] = {
1250287,
},
["Chifre-crista Pisarrochedo"] = {
1250288,
},
["Coletar Cavalete de Armas da Tenda Tirocerto"] = {
1250326,
},
["Coletar Réplica do Tomo dos Antigos"] = {
1250327,
},
["Coletar Mapa de Planejamento da Lâmina de Ébano"] = {
1250328,
},
["Coletar Tomo da Lâmina de Ébano"] = {
1250329,
},
["Coletar Mesa de Trabalho de Áquerus"] = {
1250330,
},
["Coletar Cavalete de Armas da Lâmina de Ébano"] = {
1250332,
},
["Coletar Quadro \"Eterno Encanto do Outono\""] = {
1250343,
},
["Coletar Quadro \"Coração de Quel'thalas\""] = {
1250344,
},
["Coletar Quadro \"Cidadela do Caos Infinito\""] = {
1250345,
},
["Coletar Quadro \"Baluarte da Floresta\""] = {
1250346,
},
["Coletar Quadro \"O Submundo Verdejante\""] = {
1250347,
},
["Coletar Réplica da Forja das Almas de Áquerus"] = {
1250348,
},
["Coletar Estandarte da Lâmina de Ébano"] = {
1250349,
1256817,
},
["Coletar Réplica do Altar da Caça Eterna"] = {
1250352,
},
["Coletar Galeria de Arqueiro do Caminho Oculto"] = {
1250353,
},
["Coletar Réplica dos Contos da Caça"] = {
1250354,
},
["Coletar Estandarte do Caminho Oculto"] = {
1250355,
},
["Rastejolhinha"] = {
1250360,
},
["Rastejante-da-seda"] = {
1250361,
},
["Sapo Umbroso"] = {
1250362,
},
["Pangolinho"] = {
1250363,
},
["Falcodrago Filhote Verde"] = {
1250365,
},
["Quirósporo Lazúli"] = {
1250366,
},
["Sanguessuga do Pântano Roxa"] = {
1250367,
1267222,
},
["Sanguessuga do Pântano Verde"] = {
1250368,
},
["Lagarto-mordedor Filhote Preto"] = {
1250369,
},
["Tubergirino Castanho"] = {
1250371,
},
["Rastejante do Bosque Castanho"] = {
1250373,
},
["Cria de Akil"] = {
1250374,
},
["Coletar Vela do Tirisgarde"] = {
1250389,
},
["Coletar Mapa de Guerra do Tirisgarde"] = {
1250390,
},
["Coletar Braseiro do Tirisgarde"] = {
1250391,
},
["Coletar Estandarte Tece-sonhos"] = {
1250392,
},
["Coletar Corte da Semente das Eras"] = {
1250393,
},
["Ur’zul Bilevolto"] = {
1250481,
},
["Ur'zul Assombrado"] = {
1250482,
},
["Onda de Calor de Brasalado"] = {
1250508,
},
["Núcleo Altaluz"] = {
1250527,
},
["Frasco do Cargueiro"] = {
1250533,
},
["Eco da Maldição Eterna"] = {
1250541,
},
["Signo do Furamentes"] = {
1250546,
},
["Mandato de Execução do Caos"] = {
1250557,
},
["Gancho Torto de Agaturro"] = {
1254193,
1255379,
},
["Estandarte de Guerra de Kroluk"] = {
1250563,
},
["Último Rugido de Xathuux"] = {
1250564,
},
["Raiva de Nalorakk"] = {
1250567,
},
["Coletar Réplica do Altar dos Reis Antigos"] = {
1250570,
},
["Coletar Estandarte do Punho de Prata"] = {
1250571,
},
["Coletar Passadeira do Sacrário da Luz"] = {
1250572,
},
["Coletar Réplica do Incunábulo dos Reis Antigos"] = {
1250573,
},
["Coletar Candelabro do Sacrário da Luz"] = {
1250574,
},
["Coletar Tributo aos Caídos do Punho de Prata"] = {
1250575,
},
["Coletar Cavalete de Armas do Punho de Prata"] = {
1250576,
},
["Costadura em Perda Fásica"] = {
1250578,
},
["Coletar Estandarte do Tirisgarde"] = {
1250579,
},
["Semente da Natureza Voraz"] = {
1250580,
1259351,
},
["Replicador de Geleia"] = {
1250584,
},
["Chama Vinculante"] = {
1250587,
1283373,
},
["Reservatório de Permafrio"] = {
1250588,
},
["Peste Rastejante"] = {
1250589,
},
["Remédio Micólico"] = {
1250591,
},
["Coletar Lápide do Marco do Fundador"] = {
1250592,
},
["Coletar Lápide do Marco do Fundador Pequena"] = {
1250593,
},
["Coletar Lápide do Marco do Fundador Alta"] = {
1250594,
},
["Coletar Lápide do Marco do Fundador Grande"] = {
1250595,
},
["Sussurro da Aparição-crepuscular"] = {
1250596,
},
["Coração do Vento"] = {
1250599,
},
["Olho do Caos Sufocante"] = {
1250601,
},
["Receptáculo das Almas"] = {
1250602,
},
["Broto de Raizaurora"] = {
1250604,
},
["Coletar Fonte de Caos do Conclave de Eterluz"] = {
1250677,
},
["Coletar Pedestal do Conclave"] = {
1250678,
},
["Coletar Fonte de Luz de Eterluz"] = {
1250679,
},
["Coletar Altar do Guardião Conjurado"] = {
1250680,
},
["Coletar Tomo do Corrupto"] = {
1250681,
},
["Reserva de Vinho Arcano da Lady Marilin"] = {
1257884,
},
["Enxertado com Luz"] = {
1250731,
},
["Draco de Thorignir"] = {
1250740,
},
["Abraço da Noite"] = {
1250761,
},
["Coletar Trono do Lorde Vraikal"] = {
1250856,
},
["Coletar Holocomunicador da Legião"] = {
1250858,
},
["Coletar Corrente de Açovil Pendente"] = {
1250859,
},
["Coletar Tocha Vil da Legião"] = {
1250860,
},
["Coletar Poço de Corrupção"] = {
1250861,
},
["Coletar Braseiro Vil da Legião"] = {
1250862,
},
["Acrescentar Afixo de Pedra-chave: Crepúsculo do Infinito"] = {
1250864,
},
["Acrescentar Afixo de Pedra-chave: Manifestação dos Percursos Temporais"] = {
1250865,
},
["Acrescentar Afixo de Pedra-chave: Reflexões Crepusculares"] = {
1250866,
},
["Pedra de Regresso do Trilha-tempo"] = {
1250878,
},
["Basilisco de Pedra de Meridiano"] = {
1250879,
},
["Basilisco Vilardósia"] = {
1250880,
},
["Basilisco de Água-marinha"] = {
1250881,
},
["Espreitador do Medo Illidari"] = {
1250882,
},
["Espreitamangra Illidari"] = {
1250884,
},
["Chifrancião do Planalto"] = {
1250886,
},
["Indumentária: Guarda-ombros do Vidente Filho do Deserto"] = {
1250890,
},
["Indumentária: Capas Ancestrais das Reshii"] = {
1250891,
},
["Lançar Voador"] = {
1250893,
},
["Coletar Corrente de Açovil Vertical"] = {
1251031,
},
["Colocar Garfo Proibido no Armazenamento"] = {
1251048,
},
["Coletar Cavalete de Tortura da Legião"] = {
1251177,
},
["Coletar Tocha Vil do Lorde Eredar"] = {
1251178,
},
["Coletar Tapeçaria de Couro com Presas"] = {
1251179,
},
["Coletar Pele de Estandarte de Vento Cortante"] = {
1251180,
},
["Coletar Altar das Chamas Corrompidas"] = {
1251181,
},
["Coletar Bigorna de Metalforja Dracônica"] = {
1251182,
},
["Coletar Réplica de Martelo de Agarrardormu"] = {
1251184,
},
["Colocar Regador de Dedo Verde no Armazenamento"] = {
1251185,
},
["Colocar Atril do Leiloeiro Dracônico no Armazenamento"] = {
1251186,
},
["Colocar Galhardete Guardador Obsidiano no Armazenamento"] = {
1251187,
},
["Coletar Galhardete de Garra Sombria"] = {
1251188,
},
["Colocar Perna de Carneiro Assado no Armazenamento"] = {
1251189,
},
["Colocar Carrinho de Comerciante Dracônico no Armazenamento"] = {
1251190,
},
["Coletar Balança de Medidas do Artesão"] = {
1251191,
},
["Colocar Cristal de Ensinamentos de Creche de Guerra no Armazenamento"] = {
1251192,
},
["Coletar Antigo Dispositivo Weyrn"] = {
1251193,
},
["Águia de Alta Montanha Coparbórea"] = {
1251255,
},
["Manassabre Jubalgida"] = {
1251257,
},
["Acrescentar Afixo de Pedra-chave: Tiranicamente Fortificado"] = {
1251259,
},
["Manassabre da Nascente da Noite"] = {
1251264,
},
["Manassabre Bagarcana"] = {
1251265,
},
["Arraia de Mana Marcada por Vileza"] = {
1251279,
},
["Arraia de Mana do Dente Sangrento"] = {
1251281,
},
["Arraia de Mana Albina"] = {
1251283,
},
["Arraia de Mana Luminosa"] = {
1251284,
},
["Ginete Crepuscular"] = {
1251295,
},
["Corressol Dourado"] = {
1251297,
},
["Ginete Turquesa"] = {
1251298,
},
["Pesadelo Lamurescura"] = {
1251300,
},
["Corcel Ósseo do Triunfo"] = {
1251305,
},
["Corcel Ósseo do Derramamento de Sangue"] = {
1251307,
},
["Corcel Ósseo da Praga"] = {
1251309,
},
["Corcel Ósseo do Oblívio"] = {
1251311,
},
["Coletar Divisória de Luaprata"] = {
1251353,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Decor_Screen02.m2"] = {
1251354,
},
["Coletar Biombo de Lumineira Carmesim"] = {
1251355,
},
["Talbuque de Zibelina de Chifre Longo"] = {
1251396,
},
["Andarilho das Ruínas de Granada"] = {
1251397,
},
["Talbuque de Execrasco de Chifre Longo"] = {
1251398,
},
["Talbuque Argussiano de Chifre Longo"] = {
1251399,
},
["Talbuque de Berilo de Chifre Longo"] = {
1251400,
},
["Penassol Amani"] = {
1251433,
},
["Coletar Armário do Boticário Destronado"] = {
1251442,
},
["Coletar Suprimentos do Boticário Destronado"] = {
1251443,
},
["Coletar Estandarte dos Destronados"] = {
1251444,
},
["Coletar Mesa de Planejamento dos Destronados"] = {
1251445,
},
["Coletar Réplica do Crisol dos Destronados"] = {
1251446,
},
["Coletar Cópia Roubada do Livro de Registros Sanguíneo"] = {
1251447,
},
["Coletar Estandarte do Conclave de Eterluz"] = {
1251449,
},
["Coletar Réplica do Altar da Luz e Sombra"] = {
1251450,
},
["Coletar Réplica de Palavra do Conclave"] = {
1251451,
},
["Coletar Pergaminho do Conclave"] = {
1251452,
},
["Coletar Treliça do Jardim Verdejante"] = {
1251453,
},
["Coletar Ovo Cogumélico Colorido"] = {
1251454,
},
["Coletar Ovo Pontilhado Colorido"] = {
1251455,
},
["Coletar Ovo Listrado Colorido"] = {
1251456,
},
["Coletar Luz de Teto de Flor da Primavera"] = {
1251457,
},
["Coletar Prateleira de Flor da Primavera"] = {
1251458,
},
["Energia do Sol"] = {
1251504,
},
["Naloki"] = {
1251593,
},
["Coletar Coluna de Cristal Carmesim"] = {
1251604,
},
["Coletar Núcleo de Cristal Carmesim"] = {
1251605,
},
["Coletar Fragmento de Cristal Carmesim"] = {
1251606,
},
["Arauto do Vento Amani"] = {
1251630,
},
["Indumentária: Coleção Florestal do Aldeão"] = {
1251631,
},
["Indumentária: Coleção Litorânea do Aldeão"] = {
1251633,
},
["Indumentária: Coleção Rural do Aldeão"] = {
1251635,
},
["Indumentária: Coleção Urbana do Aldeão"] = {
1251636,
},
["Coletar Forja do Artesão Dracônico"] = {
1251637,
},
["Coletar Mesa de Bar de Vento Cortante Pequena"] = {
1251638,
},
["Coletar Altar Elemental da Voragem"] = {
1251639,
},
["Coletar Réplica de Palavras de Vento e Terra"] = {
1251640,
},
["Coletar Pedestal da Sabedoria da Voragem"] = {
1251641,
},
["Coletar Peles do Clarividente"] = {
1251642,
},
["Coletar Estandarte da Voragem"] = {
1251643,
},
["Drenar Seda"] = {
1251647,
},
["Coletar Arandela Pendente com Chifres"] = {
1251656,
},
["Grugulejeiro do Planalto"] = {
1251680,
},
["Peru Excêntrico"] = {
1251685,
},
["Peru-guerreiro Berinjela"] = {
1251689,
},
["Peru Precioso"] = {
1251690,
},
["Planamato Nevindouro"] = {
1251697,
},
["Moreia de Mana Roxa"] = {
1251746,
},
["Planamato Brasiflóreo"] = {
1251762,
},
["Planamato Umbrarbóreo"] = {
1251764,
},
["Planamato Ramaflor"] = {
1251765,
},
["Moreia de Mana Azul"] = {
1251770,
},
["Moreia de Mana Colérica"] = {
1251771,
},
["Moreia de Mana do Caos"] = {
1251782,
},
["Guião da Companhia da Luz"] = {
1251817,
},
["Coração da Fome Antiga"] = {
1251822,
},
["Corrente de Akil'zon"] = {
1251827,
},
["Coletar Restos de Madeira Pintada"] = {
1251879,
},
["Coletar Amontoado de Restos de Madeira Pintada"] = {
1251880,
},
["Coletar Arco Cenariano"] = {
1251881,
},
["Coletar Mapa de Patrulha da Harmonia Telúrica"] = {
1251882,
},
["Coletar Sininhos da Voragem"] = {
1251884,
},
["Indumentária: Armadura de Tecido do Fomentador da Guerra Forjado"] = {
1251895,
},
["Indumentária: Armadura de Couro do Fomentador da Guerra Forjado"] = {
1251896,
},
["Indumentária: Armadura de Malha do Fomentador da Guerra Forjado"] = {
1251897,
},
["Indumentária: Armadura de Placa do Fomentador da Guerra Forjado"] = {
1251898,
},
["Arsenal: Armas do Fomentador da Guerra Forjado"] = {
1251899,
},
["Coletar Mochila do Viajante de Bel'ameth"] = {
1251901,
},
["Barreira de Pedra do Caos"] = {
1251903,
},
["Emerrrgl"] = {
1251934,
},
["Fazer um Brinde"] = {
1251943,
},
["Matriz de Proteção de Pedra do Caos"] = {
1251983,
},
["Indumentária: Armadura de Tecido do Fomentador da Guerra Precioso"] = {
1252052,
},
["Indumentária: Armadura de Couro do Fomentador da Guerra Precioso"] = {
1252055,
},
["Indumentária: Armadura de Malha do Fomentador da Guerra Precioso"] = {
1252056,
},
["Indumentária: Armadura de Placa do Fomentador da Guerra Precioso"] = {
1252057,
},
["Arsenal: Armas do Fomentador da Guerra Precioso"] = {
1252059,
},
["Indumentária: Armadura de Tecido do Fomentador da Guerra Astral"] = {
1252066,
},
["Indumentária: Armadura de Couro do Fomentador da Guerra Astral"] = {
1252068,
},
["Indumentária: Armadura de Malha do Fomentador da Guerra Astral"] = {
1252069,
},
["Indumentária: Armadura de Placa do Fomentador da Guerra Astral"] = {
1252070,
},
["Arsenal: Armas do Fomentador da Guerra Astral"] = {
1252071,
},
["Indumentária: Equipamento de Batalha Marencharcado"] = {
1252090,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Structure_Statue01_Mirrored.m2"] = {
1252150,
},
["Mascote Mágica Clique-claque"] = {
1252228,
},
["Coletar Choupana a Céu Aberto da Lua Negra"] = {
1252380,
},
["Coletar Poste de Cerca Draenoriano"] = {
1252381,
},
["Coletar Almofadão Draenoriano"] = {
1252382,
},
["Coletar Vagão de Madeira Pandarênica"] = {
1252384,
1262462,
},
["Coletar Caneca de Kafa do Comandante"] = {
1252385,
1262467,
},
["Coletar Caneca de Kafa de Cerâmica"] = {
1252386,
},
["Coletar Moedor de Kafa de Dalaran"] = {
1252387,
1262471,
},
["Coletar Barraca Ornada Embaari"] = {
1252395,
},
["Coletar Mesa de Madeira Draenoriana"] = {
1252396,
},
["Coletar Mesa Draenoriana Quadrada"] = {
1252397,
},
["Coletar Estufa da Lua Negra"] = {
1252398,
},
["Coletar Prateleira de Parede de Madeira Draenoriana"] = {
1252399,
},
["Coletar Cavalete de Armadura de Elodor"] = {
1252400,
},
["Coletar Telescópio de Miráster Draenoriano"] = {
1252401,
},
["Coletar Lanterna de Draenetista"] = {
1252402,
},
["Coletar Mosaico \"Esperança Nascente\""] = {
1252403,
},
["Coletar Fonte de Karabor Pequena"] = {
1252441,
},
["Coletar Barril Abençoado pela Lua"] = {
1252442,
},
["Coletar Cuba Draenoriana"] = {
1252443,
},
["Chama Dracônica Lazúli"] = {
1252638,
},
["Coletar Espreguiçadeira de Telredor"] = {
1252639,
},
["Coletar Grelha de Cozinha de Vento Cortante"] = {
1252640,
},
["Coletar Tapete Circular Argussiano"] = {
1252647,
},
["Coletar Treliça de Fazenda Draeneica"] = {
1252648,
},
["Coletar Cerca Draenoriana"] = {
1252649,
},
["Coletar Emblema da Bênção dos Naaru"] = {
1252651,
},
["Coletar Arandela de Draenetista"] = {
1252652,
},
["Coletar Lanterna de Draenetista Grande"] = {
1252653,
},
["Tomo do Treino de Combate"] = {
1252671,
1253373,
},
["Emissor Cósmico Ilegal"] = {
1252831,
},
["Aspirador Biológico"] = {
1252797,
},
["Pacote de Prêmios Prolíficos"] = {
1252822,
},
["Coletar Mapa de Comando de Eterluz"] = {
1252835,
},
["Coletar Suporte de Armas com Presas"] = {
1252836,
},
["Coletar Treliça de Orgrimmar Serrilhada"] = {
1252839,
},
["Coletar Banco Coberto de Peles"] = {
1252840,
},
["Aprender Mascotes Argênteos"] = {
1252847,
},
["Coletar Forja Draenoriana"] = {
1252870,
},
["Coletar Poste de Luz de Draenetista"] = {
1252915,
},
["Coletar Fonte de Karabor Grande"] = {
1252916,
},
["Coletar Cordão de Luzes de Draenetista"] = {
1252917,
},
["Caixote de Relíquias Vazio"] = {
1253042,
},
["Procurar Caixote"] = {
1253043,
},
["Coletar Olhar de Lunala da Sentinela"] = {
1253095,
},
["Coletar Fonte Vil"] = {
1253096,
},
["Pata de Florráptor Fenecido"] = {
1253110,
},
["Ídolo Perdido dos Hash'ey"] = {
1253111,
},
["Huacrapuco Silvestre"] = {
1253112,
},
["Incunábulo do Anjo do Caos"] = {
1253113,
},
["Fissura do Caos Destruidor Perene"] = {
1253114,
},
["Urna do Caos Selada"] = {
1253115,
},
["Dádiva da Luz"] = {
1253116,
},
["Cálice Consagrado"] = {
1253117,
1259988,
},
["Cálice Profanado"] = {
1253118,
},
["Ordem do Retribuidor Sagrado"] = {
1253119,
},
["Lembrancinha do Cruzado Glorioso"] = {
1253120,
},
["Dispositivo de Liberação de Esporos"] = {
1253121,
},
["Gris-gris da Confiança"] = {
1253122,
},
["Ginete Castanho"] = {
1253129,
},
["Ginete Sulfúreo"] = {
1253130,
},
["Dispositivo Explosivo Instável"] = {
1253133,
},
["Coletar Decoração de Teste"] = {
1253273,
},
["Tinto Elrendar de Areyn"] = {
1257863,
},
["Rosé Gargalhante de Sheri"] = {
1257892,
},
["Infusão Arcana de Limien"] = {
1257887,
},
["Imitação de Hadggar de Kryenna"] = {
1258410,
},
["Chope de Almismelão de Landraelanis"] = {
1257885,
},
["Visão de Nubiambular da Garça"] = {
1256593,
},
["Essência de Borboleta de Nara"] = {
1257889,
},
["Merlot Dançante de Ocaso"] = {
1257888,
},
["Blanc Velolucente de Vehn"] = {
1257893,
},
["Sabre Abissal"] = {
1253357,
},
["Dualidade do Tormento"] = {
1253358,
},
["Florete Resplandecente"] = {
1253359,
},
["Medalhão Instável de Mana"] = {
1253360,
},
["Episódio Sanguíneo de Quarelestra"] = {
1257891,
},
["Segurando um Sapérculo"] = {
1253466,
},
["Coletar Travessa de Banquete do Canto Eterno"] = {
1253494,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Food_LargePlatter02.m2"] = {
1253495,
},
["Coletar Travessa de Sobremesa do Canto Eterno"] = {
1253496,
},
["Coletar Uvas de Aurinévoa"] = {
1253498,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Food_Meat01.m2"] = {
1253499,
},
["Coletar Torta de Frutinhas Suntuosa"] = {
1253500,
},
["[DNT] [AUTOGEN] Collect Elegant Silvermoon Dessert Tray - DO NOT USE - duplicate"] = {
1253501,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Food_Cheese01.m2"] = {
1253502,
},
["Sinete Abençoado"] = {
1253547,
},
["Raiz do Mundo da Luz Cingidora"] = {
1253549,
},
["Varapau Nulificado"] = {
1253550,
1253551,
},
["Coletar Estandarte Fungoriano"] = {
1253684,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Decor_Banner02.m2"] = {
1253685,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Storage_Barrel_Fel_01.m2"] = {
1253687,
},
["Coletar Prateleira de Parede Coberta de Peles"] = {
1253706,
},
["Coletar Candelabro com Presas"] = {
1253713,
},
["Coletar Arandela com Presas"] = {
1253714,
},
["Coletar Tapete de Pele de Lobo"] = {
1253715,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Furniture_Table01.m2"] = {
1253716,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_HangingLight01.m2"] = {
1253717,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_HangingLight02.m2"] = {
1253718,
},
["Coletar Saco Fungoriano"] = {
1253719,
},
["Coletar Lustre Élfico Elegante"] = {
1253720,
},
["Coletar Candelabro de Luaprata Dourado"] = {
1253721,
},
["Coletar Espreguiçadeira Alada Sin'dorei"] = {
1253829,
},
["Coletar Cachepot de Madeira Individual"] = {
1253894,
},
["Coletar Cachepot de Madeira em Fileira"] = {
1253895,
},
["Coletar Cerca do Marco do Fundador"] = {
1253896,
},
["Coletar Cerca Longa do Marco do Fundador"] = {
1253897,
},
["Coletar Carrinho de Mão de Vento Cortante"] = {
1253898,
},
["Coletar Banco Ornado de Altaforja"] = {
1253922,
},
["Petalasa Brilhante"] = {
1253924,
},
["Petalasa Vibrante"] = {
1253927,
},
["Planasporo Cerúleo"] = {
1253929,
},
["Planasporo Rubicundo"] = {
1253938,
},
["Coletar Barril de Boralus"] = {
1254099,
},
["Coletar Estante de Livros do Sábio das Marés"] = {
1254100,
},
["Coletar Escrivaninha de Madeira Coberta"] = {
1254101,
},
["Coletar Escrivaninha de Madeira Robusta"] = {
1254102,
},
["Coletar Saco Aberto de Kafa Torrado"] = {
1254104,
1262468,
},
["Coletar Saco Lacrado de Kafa Torrado"] = {
1254105,
},
["Coletar Máquina de Espresso de Dalaran"] = {
1254106,
},
["Coletar Jarro Trólico Purificado"] = {
1254107,
},
["Coletar Caneco de Chifre Amani"] = {
1254108,
},
["Coletar Copo de Chifre Amani"] = {
1254109,
},
["Coletar Pérgola Fúngica"] = {
1254110,
},
["Bocanhinhas"] = {
1254162,
},
["Saul Escorregadio"] = {
1254201,
},
["Peixeira May"] = {
1254207,
},
["Keith Palipeixe"] = {
1254208,
},
["Iva Festiva"] = {
1254212,
},
["Paco Empacotado"] = {
1254213,
},
["Cristal Vilcórdio Instável"] = {
1254339,
1266821,
},
["Sapérculo Bagateado"] = {
1254376,
},
["Mascote de Filhote Guardião"] = {
1254381,
},
["Orbe de Reabastecimento"] = {
1254752,
},
["Coletar Cadeira Estofada do Almirantado"] = {
1254602,
},
["Coletar Cerca de Boralus"] = {
1254603,
},
["Coletar Poste de Cerca de Boralus"] = {
1254604,
},
["Coletar Caixote de Transporte de Proudmore"] = {
1254605,
},
["Colocar Mesa Casa & Casco Pequena no Armazenamento"] = {
1254606,
},
["Colocar Mesa Casa & Casco Grande no Armazenamento"] = {
1254607,
},
["Coletar Lustre do Almirante"] = {
1254608,
},
["Colocar Cômoda Casa & Casco no Armazenamento"] = {
1254609,
},
["Coletar Estante de Livros Proavela"] = {
1254610,
},
["Coletar Aviário de Brennadam"] = {
1254611,
},
["Coletar Lanterna de Cobre do Almirantado"] = {
1254612,
},
["Coletar Moedor de Brennadam"] = {
1254613,
},
["Coletar Bomba d'Água de Trovamare"] = {
1254614,
},
["Coletar Fogão de Trovamare"] = {
1254615,
},
["Coletar Emblema de Tiragarde"] = {
1254616,
},
["Coletar Estante de Livros de Boralus"] = {
1254617,
},
["Coletar Estante de Livros Dupla do Sábio das Marés"] = {
1254618,
},
["Coletar Cama do Almirante"] = {
1254619,
},
["Colocar Cadeira Casa & Casco no Armazenamento"] = {
1254620,
},
["Coletar Lustre Pendente Baixo do Almirante"] = {
1254621,
},
["Coletar Tenda do Mercado de Boralus Verde"] = {
1254623,
},
["Bênção Radiante"] = {
1254624,
},
["Coletar Tocha Emoldurada do Marco do Fundador"] = {
1254625,
},
["Coletar Cerca Velha Longa do Marco do Fundador"] = {
1254626,
},
["Coletar Cerca Velha do Marco do Fundador"] = {
1254627,
},
["Coletar Poste de Cerca do Marco do Fundador"] = {
1254628,
},
["Coletar Poste de Cerca Velho do Marco do Fundador"] = {
1254629,
},
["Coletar Roda d'Água do Marco do Fundador"] = {
1254630,
},
["Coletar Cerca Quebrada do Marco do Fundador"] = {
1254632,
},
["Coletar Cerca Velha e Quebrada do Marco do Fundador"] = {
1254633,
},
["Coletar Cadeira Estofada Macia"] = {
1254636,
},
["Ignição do Imo Solar"] = {
1254638,
1257989,
},
["Coletar Bacia Fúngica do Jardim Verdejante"] = {
1254639,
},
["Prisma Flamissolar"] = {
1254640,
},
["Glóbulo Putrefato"] = {
1254641,
1257925,
},
["[DNT] Kill Credit - Item Purchased"] = {
1254734,
},
["Estilhaço de Chave de Cofre"] = {
1254774,
},
["Confidente Lumináureo"] = {
1254822,
},
["Coletar Poço de Trovamare de Cobre"] = {
1254844,
},
["Coletar Baú do Tesouro de Tiragarde"] = {
1254846,
},
["Coletar Cortina Verde de Proudmore"] = {
1254847,
},
["Coletar Arandela do Sábio das Marés de Cobre"] = {
1254848,
},
["Suprimento-surpresa de Expedição Científica K'areshi"] = {
1254850,
},
["Coletar Cortinas de Couro Presas à Direita"] = {
1254852,
},
["Definir Mapa da Pedra-chave: Pico dos Correventos"] = {
1254855,
},
["Coletar Porta da Frente do Marco do Fundador"] = {
1254859,
},
["Coletar Quadro \"O Alto-exarca\""] = {
1254913,
},
["Coletar Quadro \"A Patrulheira do Caos\""] = {
1254914,
},
["Coletar Quadro \"A Emissária\""] = {
1254915,
},
["Coletar Quadro \"O Redentor\""] = {
1254916,
},
["Protótipo Mecânico Pantera MK-0"] = {
1255159,
},
["Protótipo Metálico Pantera MK-0"] = {
1255179,
},
["Coletar Baú de Estoque Demoníaco"] = {
1255212,
},
["Coletar Sino Náutico de Boralus"] = {
1255213,
},
["Coletar Tapete Emoldurado de Dornogal"] = {
1255214,
},
["Coletar Bancada Pedralume"] = {
1255215,
},
["Coletar Espreguiçadeira das Fontes Pedregosas"] = {
1255216,
},
["Coletar Banheira das Fontes Pedregosas"] = {
1255217,
},
["Draco Etéreo da Centelha Estelar"] = {
1255246,
},
["Definir Mapa da Pedra-chave: Cavernas de Maisara"] = {
1255252,
},
["Subjugador Prolevil Vilescarnecido"] = {
1255264,
},
["Essência Vinculada a Aln"] = {
1255277,
},
["Emaranhado de Vinhas Vibrantes"] = {
1255278,
},
["Definir Mapa da Pedra-chave: Fosso de Saron"] = {
1255365,
},
["Definir Mapa da Pedra-chave: Ponto de Nexus Xenas"] = {
1255396,
},
["Socão Curativo do Brigão"] = {
1255411,
},
["Definir Mapa da Pedra-chave: Terraço dos Magísteres"] = {
1255430,
},
["Guinchador Vilescarnecido do Assassino"] = {
1255431,
},
["Tônico de Luta da Força do Brigão"] = {
1255432,
},
["Tônico de Luta da Agilidade do Brigão"] = {
1255439,
},
["Tônico de Luta do Intelecto do Brigão"] = {
1255440,
},
["Coletar Tocha Vertical de Marco do Fundador"] = {
1255442,
},
["Coletar Vaso com Faixas de Vento Cortante"] = {
1255443,
},
["Coletar Trono Entalhado dos Terranos"] = {
1255445,
},
["Coletar Banco de Freyalenha"] = {
1255446,
},
["Coletar Estante de Livros de Dornogal"] = {
1255447,
},
["Coletar Plataforma de Descanso de Campo Aberto"] = {
1255448,
},
["Forma de Escarneasa do Druida Vil"] = {
1255451,
},
["Falcolobo Vilescarnecido"] = {
1255456,
},
["Disco Vilescarnecido do Arquimago"] = {
1255463,
},
["Mascote do Grão-mestre Vilescarnecido"] = {
1255467,
},
["Corcel Vilescarnecido do Grão-lorde"] = {
1255471,
},
["Perscrutador Vilescarnecido do Sumo Sacerdote"] = {
1255475,
},
["Agouro Vilescarnecido do Umbralâmina"] = {
1255477,
},
["Tormenta Vilescarnecida do Clarividente"] = {
1255478,
},
["Corcel Medonho do Senhor do Éter Vilescarnecido"] = {
1255480,
},
["Serpe de Guerra Vilescarnecida"] = {
1255482,
},
["Coletar Lanterna de Quedala"] = {
1255490,
},
["Coletar Assento de Freyalenha"] = {
1255491,
},
["Coletar Mesa de Freyalenha"] = {
1255492,
},
["Coletar Braseiro de Dornogal"] = {
1255493,
},
["Coletar Lanterna Pendente de Dornogal"] = {
1255494,
},
["Coletar Arandela Pendente de Dornogal"] = {
1255495,
},
["Coletar Poste de Luz da Sentinela do Duto Central"] = {
1255496,
},
["Coletar Prateleira de Parede de Corrente Terrana"] = {
1255714,
},
["Coletar Barraca de Armazenamento de Quedala"] = {
1255715,
},
["Coletar Cerca Algari"] = {
1255716,
},
["Coletar Poste de Cerca Algari"] = {
1255717,
},
["Coletar Fonte de Freyalenha"] = {
1255718,
},
["Coletar Caixas de Mercado da Bailia da Forjaria"] = {
1255719,
},
["Coletar Caixote de Armazenamento Terrano"] = {
1255720,
},
["Coletar Baú de Estoque de Hidromelaria"] = {
1255721,
},
["Coletar Alvo do Competidor Terrano"] = {
1255722,
},
["Coletar Réplica da Cápsula de Estase da Máquina do Despertar"] = {
1255723,
},
["Coletar Barrilete Grandioso de Gundargaz"] = {
1255724,
},
["Colocar Barril de Armazenamento de Hidromelaria no Armazenamento"] = {
1255725,
},
["Coletar Rosas Guilneanas Secas"] = {
1255726,
},
["Coletar Trepadeira de Hyjal"] = {
1255727,
1262464,
},
["Coletar Pergaminho Ritualístico Zandalari Ancestral"] = {
1255728,
1262465,
},
["Coletar Fragmento do Pilar"] = {
1255729,
1262472,
},
["Coletar Lâmpada Lunar Filigranada Inativa"] = {
1255730,
},
["Coletar Âncora Decorativa de Proudmore"] = {
1255731,
1262476,
},
["Coletar Cama com Dossel Élfica Elegante"] = {
1255732,
},
["Coletar Baú Élfico com Gemas"] = {
1255733,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_HangingLight01_Unlit.m2"] = {
1255734,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_HangingLight02_Unlit.m2"] = {
1255735,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Special_TargetDummy01.m2"] = {
1255736,
},
["Foice Vilescarnecida do Descriador"] = {
1255777,
},
["Chave da Arcantina"] = {
1255801,
1258081,
},
["Pedra Solar Radiante"] = {
1255804,
},
["Lâminas Corrompidas do Rei Derrotado"] = {
1255831,
},
["Coletar Tenda do Relicário"] = {
1255873,
},
["[DNT] [AUTOGEN] Collect Horde Warlord's Throne - DO NOT USE - new asset here"] = {
1255874,
},
["Coletar Trono do Senhor da Guerra da Horda"] = {
1255876,
},
["Coletar Porta da Frente de Bel'ameth"] = {
1255877,
},
["Coletar Aquário do Celebrante Lunar"] = {
1255878,
},
["Coletar Fogueira de Acampamento do Vale de Tirisfal"] = {
1255900,
},
["Coletar Vela Pragaflama"] = {
1255901,
},
["Coletar Réplica do Módulo Perfurador do Ermo Ribombante"] = {
1255902,
},
["Coletar Candelabro de Gundargaz"] = {
1255903,
},
["Coletar Berço do Celebrante Lunar"] = {
1255904,
},
["Coletar Travesseiro Rolinho Largo do Celebrante Lunar"] = {
1255905,
},
["Coletar Travesseiro Rolinho do Celebrante Lunar"] = {
1255906,
},
["Coletar Divisória do Celebrante Lunar"] = {
1255907,
},
["Foice do Descriador"] = {
1255968,
1255977,
},
["Coletar Penteadeira Ornada do Celebrante Lunar"] = {
1255991,
},
["Coletar Pó Compacto do Celebrante Lunar"] = {
1255992,
},
["Coletar Recipiente de Bambu do Celebrante Lunar"] = {
1255993,
},
["Coletar Bandeja de Chá do Celebrante Lunar"] = {
1255994,
},
["Coletar Xícara de Chá do Celebrante Lunar"] = {
1255995,
},
["Coletar Chaleira do Celebrante Lunar"] = {
1255996,
},
["Coletar Conjunto de Chá do Celebrante Lunar"] = {
1255997,
},
["Coletar Vaso com Galho de Bordo do Celebrante Lunar"] = {
1255998,
},
["Furtividade do Falcão Máxima ao Mirar 90"] = {
1256057,
1269952,
},
["Indumentária: Paramentos Vilescarnecidos do Comandante Sargerei"] = {
1256063,
},
["Indumentária: Paramentos Luminíferos do Comandante Sargerei"] = {
1256064,
},
["Indumentária: Paramentos Forjados no Inferno do Comandante Sargerei"] = {
1256065,
},
["Indumentária: Paramentos Marcados pelo Caos do Comandante Sargerei"] = {
1256066,
},
["Ilusão: Antivil"] = {
1256110,
},
["Indumentária: Munições do Caçador Mareskárnio"] = {
1256149,
},
["Indumentária: Aljavas Correventos"] = {
1256152,
},
["Arsenal: Armas do Cavaleiro Forjavil"] = {
1256156,
},
["Indumentária: Dragonas da Nascente da Noite"] = {
1256159,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_RopeHanging03_NonAnimated.m2"] = {
1256285,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_RopeHanging06_NonAnimated.m2"] = {
1256286,
1262493,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_StringlightsHanging03_NonAnimated.m2"] = {
1256287,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_Spear01.m2"] = {
1256289,
},
["Coletar Machado Rústico Purificado"] = {
1256290,
},
["Coletar Mesa de Pedrafunda Reverenciada"] = {
1256291,
},
["[DNT] [AUTOGEN] Collect 12PM_Primitive_Furniture_Bed01.m2"] = {
1256292,
},
["Pixiu Auspicioso"] = {
1256380,
},
["O Ovo Eterno"] = {
1256391,
},
["Add NYI 12PH_Opulent_INE01_Partition_Pillar.wmo to storage"] = {
1256398,
},
["Add NYI 12PH_Opulent_INE01_Partition_W_L.wmo to storage"] = {
1256399,
},
["Add NYI 12PH_Opulent_INE01_Partition_W_S.wmo to storage"] = {
1256400,
},
["Add NYI 12PH_Opulent_INE01_Partition_W_L_Arch.wmo to storage"] = {
1256401,
},
["[DNT] [AUTOGEN] Collect 12PH_Opulent_INE01_Partition_Pillar.wmo - DO NOT USE - unfinished"] = {
1256411,
},
["[DNT] [AUTOGEN] Collect 12PH_Opulent_INE01_Partition_W_L.wmo - DO NOT USE - unfinished"] = {
1256412,
},
["[DNT] [AUTOGEN] Collect 12PH_Opulent_INE01_Partition_W_S.wmo - DO NOT USE - unfinished"] = {
1256414,
},
["[DNT] [AUTOGEN] Collect 12PH_Opulent_INE01_Partition_W_L_Arch.wmo - DO NOT USE - unfinished"] = {
1256416,
},
["[DNT] [AUTOGEN] Collect 12PH_Opulent_IBE01_Partition_W_L.wmo - DO NOT USE - duplicate"] = {
1256418,
},
["[DNT] [AUTOGEN] Collect 12PH_Opulent_IBE01_Partition_W_S.wmo - DO NOT USE - duplicate"] = {
1256420,
},
["Coletar Banco Coberto Elegante"] = {
1256430,
},
["Coletar Banco Entalhado Elegante"] = {
1256432,
},
["Coletar Estante de Livros Élfica Grandiosa"] = {
1256434,
},
["Coletar Réplica da Esperança do Céu"] = {
1256436,
},
["[DNT] [AUTOGEN] Collect 11WE_WildElves_Decor_HangingBanner03.m2"] = {
1256438,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Crafting_Forge01.m2 - DUPLICATE do not use"] = {
1256440,
},
["Coletar Cortinas de Luaprata Amarradas"] = {
1256442,
},
["Coletar Fonte Radivéu"] = {
1256444,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Navigation_FenceCapper01.m2 - DUPLICATE do not use"] = {
1256447,
},
["Coletar Tampa de Sarcófago Amani Desenterrado"] = {
1256448,
},
["Coletar Prateleira de Parede Haranir Envolta em Couro"] = {
1256450,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_Jug01.m2"] = {
1256452,
},
["Collect [DNT] [AUTOGEN] 12RU_Rutaani_Decor_Fountain01_LightBloom.m2"] = {
1256454,
},
["Collect [DNT] [AUTOGEN] 12RU_Rutaani_Storage_SporePod01_LightBloom.m2"] = {
1256456,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone01.m2"] = {
1256459,
},
["Coletar Guarda-esporo Rutaani"] = {
1256461,
},
["Coletar Sarcófago Amaldiçoado por Ritual"] = {
1256463,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_WallShelf01.m2"] = {
1256465,
},
["Coletar Base de Sarcófago Amani Desenterrado"] = {
1256467,
},
["Collect [DNT] [AUTOGEN] 12RU_Rutaani_Storage_SporeContainer01_Lightbloom.m2"] = {
1256469,
},
["Collect [DNT] [AUTOGEN] 12RU_Rutaani_Storage_SporeContainer01.m2"] = {
1256471,
},
["Coletar Cadeira Acolchoada Elegante Pequena"] = {
1256473,
},
["Coletar Lápide Sin'dorei Primorosa"] = {
1256475,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone05.m2"] = {
1256477,
},
["Coletar Pedra de Honra Sin'dorei"] = {
1256479,
},
["Coletar Pedra de Honra de Diamante"] = {
1256482,
},
["Coletar Mesa Élfica Elegante"] = {
1256484,
},
["Coletar Estante de Livros Élfica Entalhada"] = {
1256487,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Furniture_Table01.m2"] = {
1256488,
},
["Coletar Banco Élfico Grandioso"] = {
1256489,
},
["Collect Sunsmoke Censer DEPRECATED DONT USE"] = {
1256490,
},
["Coletar Cadeira Solfúria Bordada"] = {
1256491,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_FancyChair01.m2 - DUPLICATE do not use"] = {
1256492,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Storage_Barrel01.m2 - DUPLICATE do not use"] = {
1256493,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Storage_Barrel01_Open.m2"] = {
1256494,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Navigation_Fence01.m2 - DUPLICATE do not use"] = {
1256495,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_Chandelier01.m2 - DUPLICATE do not use"] = {
1256496,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_Bed01.m2 - DUPLICATE do not use"] = {
1256497,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging04.m2 - DUPLICATE do not use"] = {
1256498,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone06.m2"] = {
1256499,
},
["Coletar Recipiente de Raiz-presa"] = {
1256500,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Navigation_Signpost01.m2"] = {
1256501,
},
["Coletar Placa de Harandar"] = {
1256502,
},
["Tanque Usado do Mergulhador das Profundezas"] = {
1256521,
},
["Shadowlands Timewalking Marker"] = {
1256534,
},
["Coletar Baú Talassiano"] = {
1256587,
},
["Coletar Narguilé de Astalor"] = {
1256588,
},
["Coletar Garrafa-mostruário de Tinto Quel'Lithiano de 590"] = {
1256589,
},
["Coletar Dispositivo de Transcrição da Academia Talassiana"] = {
1256590,
},
["Coletar Mostruário de Vinhos Sin'dorei"] = {
1256591,
},
["Coletar Guarda-roupa de Vila d'Ouro"] = {
1256595,
},
["Coletar Tenda Ventilada Iskaarana"] = {
1256596,
},
["Coletar Bigorna do Ferreiro Iskaarano"] = {
1256597,
},
["Coletar Panela Iskaarana"] = {
1256598,
},
["Coletar Peixe-lanterna Pendente Iskaarano"] = {
1256599,
},
["Coletar Lanterna Pendente Iskaarana"] = {
1256600,
},
["Coletar Lanterna Fixa Iskaarana"] = {
1256601,
},
["Coletar Incensório de Meditação Morsano"] = {
1256602,
},
["Coletar Cesta do Catador de Caranguejo Morsano"] = {
1256603,
},
["Coletar Mesa de Trabalho Iskaarana Adornada com Pelos"] = {
1256604,
},
["Coletar Bolsa de Carteiro Morsana"] = {
1256605,
},
["Coletar Chaleira Iskaarana com Nervuras"] = {
1256606,
},
["Coletar Tábua de Defumados Iskaarana"] = {
1256607,
},
["Coletar Panela de Sopa Lendária do Grande Kinook"] = {
1256608,
},
["Coletar Arco de Iskaara"] = {
1256609,
},
["Coletar Lança Órquica Marcada"] = {
1256610,
},
["Coletar Tapete de Pelego de Fenoceronte"] = {
1256611,
},
["Coletar História Marcada dos Chefes Guerreiros"] = {
1256612,
},
["Coletar Tapeçaria Vulperina Arenosa"] = {
1256613,
},
["Coletar Arandela de Borboleta do Jardim Verdejante"] = {
1256614,
},
["Coletar Guirlanda de Flor da Primavera"] = {
1256615,
},
["Arsenal: Espadas Mo'arg"] = {
1256620,
},
["Arsenal: Foices de Osso"] = {
1256623,
},
["Arsenal: Maças Imortais"] = {
1256624,
},
["Arsenal: Maças com Chifres Mo'arg"] = {
1256625,
},
["Arsenal: Gemas do Draenei Forjado a Luz"] = {
1256626,
},
["Caçador Dimensional Cobáltico"] = {
1256677,
},
["Rocha Eterna"] = {
1256686,
},
["Vestígio Gosmento da Divindade Insonhada"] = {
1256790,
},
["Indumentária: Armadura de Batalha do Corruptor de Mundos"] = {
1256805,
},
["Coletar Armário Baixo de Madeira"] = {
1256806,
},
["Coletar Fogão a Carvão"] = {
1256807,
},
["Coletar Tina de Banho de Madeira Robusta"] = {
1256808,
},
["Coletar Banheira de Madeira Resistente"] = {
1256809,
},
["Indumentária: Armadura de Batalha do Tirovil Zeloso"] = {
1256810,
},
["Coletar Tenda de Mostruário Artesanal"] = {
1256818,
},
["Coletar Taça de Cristal Canto Eterno"] = {
1256819,
},
["Coletar Tinto Quel'Lithiano de 590"] = {
1256820,
},
["Coletar Quadro \"Luaprata no Verão\""] = {
1256821,
},
["Coletar Quadro \"O Último Dia do Semestre\""] = {
1256822,
},
["Coletar Quadro \"Ponte sobre Águas Calmas\""] = {
1256823,
},
["Coletar Quadro \"Retrato de Família\""] = {
1256824,
},
["Coletar Quadro sem Moldura \"Um Lanche e um Livro\""] = {
1256825,
},
["Coletar Quadro \"Canto Eterno Desabrochando\""] = {
1256826,
},
["Coletar Quadro \"A Força da Natureza\""] = {
1256827,
},
["Coletar Quadro sem Moldura \"Protetores dos Rios\""] = {
1256828,
},
["Coletar Quadro sem Moldura \"Isolamento\""] = {
1256829,
},
["Coletar Quadro sem Moldura \"Os Protetores Caídos\""] = {
1256830,
},
["Coletar Quadro sem Moldura \"Canto Eterno Outonal\""] = {
1256831,
},
["Coletar Quadro sem Moldura \"Reivindicação\""] = {
1256832,
},
["Coletar Quadro \"Um Lanche e um Livro\""] = {
1256833,
},
["Coletar Quadro \"Canto Eterno Outonal\""] = {
1256834,
},
["Coletar Quadro \"Isolamento\""] = {
1256835,
},
["Coletar Quadro \"Reivindicação\""] = {
1256836,
},
["Coletar Quadro \"A Luz Floresce\""] = {
1256837,
},
["Coletar Quadro \"Os Protetores Caídos\""] = {
1256838,
},
["Coletar Quadro \"Protetores dos Rios\""] = {
1256839,
},
["Tanque Testado nas Profundezas"] = {
1256868,
},
["Tanque de Respiração de Nalorakk"] = {
1256869,
},
["Juntas Reforçadas"] = {
1256871,
},
["Graxa das Profundezas"] = {
1256872,
},
["Barbatanas da Fossa de Pahk"] = {
1256873,
},
["Olhar do Vidente-de-Aln"] = {
1256896,
},
["Carniça Calamitosa"] = {
1257058,
},
["Dragonetinho de Fragmentos Estelares"] = {
1257069,
},
["Coletar Estandarte Vulperino Arenoso"] = {
1257070,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Crafting_WeaponRack01.m2"] = {
1257071,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Crafting_WeaponRack01_Empty.m2"] = {
1257072,
},
["Coletar Martelo Rústico Purificado"] = {
1257073,
},
["Coletar Tela Nova"] = {
1257074,
},
["Coletar Quadro sem Moldura \"A Luz Floresce\""] = {
1257075,
},
["Coletar Caixote de Madeira Robusto Aberto"] = {
1257077,
},
["Carniça Convalescente"] = {
1257081,
},
["Insígnia das Ilhas Partidas"] = {
1257179,
},
["Canvas Vendor Unlock [DNT]"] = {
1257276,
},
["Coletar Cavalete do Artesão Sin'dorei"] = {
1257513,
},
["Desafios de Lembrança das Eras"] = {
1257555,
1282312,
},
["Verniz Astral do Conquistador"] = {
1257668,
},
["Esmalte Astral do Conquistador"] = {
1257669,
},
["Coletar Cama com Presas de Orgrimmar Pequena"] = {
1257688,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Furniture_Table02.m2"] = {
1257689,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Structure_Cage01.m2"] = {
1257690,
},
["Coletar Porta de Raízes Entrelaçadas"] = {
1257691,
},
["KC: Eagle Feather Collected (DNT)"] = {
1257719,
},
["Réplica de Exodar"] = {
1257742,
},
["Parada de Luaprata"] = {
1259659,
},
["Coletar Martelo do Ferreiro de Vento Cortante"] = {
1257929,
},
["Coletar Picareta do Minerador de Vento Cortante"] = {
1257930,
},
["Coletar Serrote do Marceneiro de Vento Cortante"] = {
1257931,
},
["Coletar Cinzel do Artesão de Vento Cortante"] = {
1257932,
},
["Coletar Pá do Peão de Vento Cortante"] = {
1257933,
},
["Coletar Válvula de Vapor Triplamente Testada"] = {
1257951,
},
["Coletar Diagramas de Ciência Maluca"] = {
1257952,
},
["Coletar Fiação Elétrica de Segurança"] = {
1257953,
},
["Coletar Painel de Controle de Gnomecan"] = {
1257954,
},
["Coletar Alavanca Grudenta"] = {
1257955,
},
["Coletar Alavanca Turbo Pro de Ação Dupla"] = {
1257956,
},
["Coletar Medidor Mecânico"] = {
1257957,
},
["Coletar Medidor Mecânico Duplo"] = {
1257958,
},
["Coletar Pistões Vivazes"] = {
1257959,
},
["Coletar Correia de Transmissão Resistente"] = {
1257960,
},
["Coletar Lanterna Brilhazul"] = {
1257961,
},
["Coletar Dispositivo Mecânico Z-205"] = {
1257962,
},
["Coletar Engrenagem Mecânica Besuntada"] = {
1257963,
},
["Coletar Conexão Elétrica Improvisada"] = {
1257964,
},
["[DNT] [AUTOGEN] Collect Gnomeregan Recyli-Kiln - DO NOT USE - duplicate"] = {
1257965,
},
["Coletar Estação de Recarga em Miniatura"] = {
1257966,
},
["Coletar Dispositivo Galvânico de Armazenamento e Manutenção"] = {
1257967,
},
["Coletar Cadeira Pendente de Flor da Primavera"] = {
1257968,
},
["[DNT] [AUTOGEN] Collect Sandy Vulpera Banner - do not use - duplicate"] = {
1258211,
},
["Coletar Mesa Quadrada de Vento Cortante Pequena"] = {
1258212,
},
["Coletar Crânio Premiado do Campeão Ogro"] = {
1258213,
},
["[DNT] Count Loot"] = {
1258271,
},
["Litania de Ira Cegada pela Luz"] = {
1258275,
},
["Foco de Ira Cegada pela Luz"] = {
1258283,
},
["Coletar Machado do Lenhador de Vento Cortante"] = {
1258421,
},
["Permeador do Caos Volátil"] = {
1258535,
},
["Casco do Trovão Celestial"] = {
1258573,
},
["Celestial Tempestáureo"] = {
1258574,
},
["Tempestade em Preparação"] = {
1258768,
1258769,
1258770,
1258771,
},
["Indumentária: Equipamento de Batalha da Alta-guarda do Triunvirato"] = {
1258612,
},
["Indumentária: Roupas do Conservatório Esquecido"] = {
1258614,
},
["Indumentária: Paramentos do Miraluz de Eredath"] = {
1258617,
},
["Comenda da Corte dos Ceifadores"] = {
1258627,
},
["Comenda da Caçada Selvagem"] = {
1258629,
},
["Comenda do Exército Imorredouro"] = {
1258631,
},
["Comenda dos Ascendidos"] = {
1258633,
},
["Comenda de Ve'nari"] = {
1258634,
},
["Comenda dos Confessos"] = {
1258635,
},
["Comenda da Corte da Noite"] = {
1258636,
},
["Comenda da Corte das Brasas"] = {
1258637,
},
["Comenda dos Mestres-das-suturas"] = {
1258642,
},
["Coletar Divisória Mecânica Ineficiente"] = {
1258643,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_RopeHanging02_NonAnimated.m2"] = {
1258644,
1262492,
},
["Comenda de Marasmius"] = {
1258645,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_BBQRoaster01.m2"] = {
1258646,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_Plate01.m2"] = {
1258647,
},
["Comenda do Avanço da Morte"] = {
1258648,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Crafting_Canvas09.m2"] = {
1258650,
},
["Coletar Quadro \"Lanterna de Canto Eterno"] = {
1258651,
},
["Comenda do Códice do Arquivista"] = {
1258652,
},
["Comenda dos Iluminados"] = {
1258653,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_Chandelier01_Void.m2"] = {
1258654,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging04_Void.m2"] = {
1258655,
},
["Luz do Crescendo Cósmico"] = {
1258672,
},
["Chá de Brumaflora com Frutassol"] = {
1258850,
},
["Assistente de C.O.R.R.E.I.O."] = {
1258852,
},
["Coletar Janela de Raízes Entrelaçadas"] = {
1258864,
},
["Collect [DNT] [AUTOGEN] 12XP_Generic_Furniture_Canvas01.m2"] = {
1258871,
},
["Collect [DNT] [AUTOGEN] 12XP_Generic_Furniture_Canvas04.m2"] = {
1258875,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Special_EnergyFocus01.m2"] = {
1258896,
},
["Coletar Gazebo de Vento Cortante Grande"] = {
1258902,
},
["Taeshalach"] = {
1258970,
},
["Bicorrusto"] = {
1258975,
},
["Arsenal: Lanças de Odyn"] = {
1258983,
},
["Faixas da Loucura Cósmica"] = {
1259103,
1259153,
},
["Coletar Lâmpada Suspensa do Mecânico da Inframina"] = {
1259136,
},
["Coletar Arandela do Beco da Inframina"] = {
1259137,
},
["Coletar Barril de Luaprata"] = {
1259138,
},
["Coletar Macieira de Elwynn"] = {
1259139,
},
["Coletar Macieira do Marco do Fundador"] = {
1259161,
},
["Coletar Seta Extensível"] = {
1259162,
},
["Coletar Fonte Ancestral de Zul'Aman"] = {
1259163,
},
["Coletar Poço Amani"] = {
1259164,
},
["Coletar Luminária de Mesa Elegante"] = {
1259165,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_Bowl01.m2"] = {
1259166,
},
["Coletar Aro Trólico Purificado"] = {
1259167,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack05.m2"] = {
1259168,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Candle02.m2"] = {
1259169,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Candle03.m2"] = {
1259170,
},
["Coletar Torre de Tesla Gnômica"] = {
1259251,
},
["Coletar Algibeira de Fecho-lunar"] = {
1259252,
},
["Colocar Luminária de Mesa do Incontinental no Armazenamento"] = {
1259253,
},
["Encarada Final de Vaelgor"] = {
1259293,
},
["Coletar Lustre de Ferro de Vento Cortante"] = {
1259312,
},
["Fita do Andarilho Imaterial"] = {
1259314,
},
["Coletar Lustre de Ferro de Vento Cortante Pendente Baixo"] = {
1259315,
},
["Coletar Treliça de Orgrimmar Serrilhada Pequena"] = {
1259316,
},
["Coletar Canoa da Costa dos Ventos Cortantes"] = {
1259320,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_Banner01.m2"] = {
1259321,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Urn01.m2"] = {
1259322,
},
["Coletar Urna Antiga Purificada"] = {
1259323,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_Banner02.m2"] = {
1259324,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Furniture_Table02.m2"] = {
1259325,
},
["Indumentária: Paramentos da Coluna de Fogo"] = {
1259428,
},
["Indumentária: Asas de Dardejante"] = {
1259430,
},
["Indumentária: Observador Celestial"] = {
1259468,
},
["Armadilha Rearmada"] = {
1259472,
1259706,
},
["Coleção: Asas do Despertar"] = {
1259474,
},
["Coleção: Conchinha do Murloquinho"] = {
1259484,
},
["Sombra do Réquiem Empíreo"] = {
1259518,
},
["Coletar Luvas do Brigão Campeão"] = {
1259617,
},
["Frenesi da Flora"] = {
1259660,
},
["Cavalo de Balanço"] = {
1259687,
},
["Coletar Cadeira com Gemas de Luaprata"] = {
1259841,
},
["Coletar Banco de Luaprata"] = {
1259843,
},
["Coletar Poste de Cerca de Luaprata"] = {
1259844,
},
["Coletar Leito de Sin'dorei"] = {
1259847,
},
["Coletar Porta da Frente da Costa dos Ventos Cortantes"] = {
1259849,
},
["[DNT] [AUTOGEN] Collect Legion's Fel Brazier - DO NOT USE - new asset in place"] = {
1259919,
},
["Gato da Sorte Acenando"] = {
1259999,
},
["Poliedro de Pentaouro do Professor"] = {
1260050,
},
["Coletar Arandela Dracônica"] = {
1260067,
},
["Coletar Forno de Valdrakken"] = {
1260068,
},
["Coletar Cuba do Escriba Dracônico"] = {
1260069,
},
["Coletar Grimório das Cinco Revoadas"] = {
1260070,
},
["Coletar Cerca de Luaprata"] = {
1260071,
},
["Coletar Porta da Frente de Luaprata"] = {
1260072,
},
["Coletar Caixote de Armazenamento com Placa de Ferrugem Aberto"] = {
1260218,
},
["Coletar Sobras de Quentinha da Inframina"] = {
1260219,
},
["Coletar Presa Vertical de Vento Cortante"] = {
1260220,
},
["Coletar Leito de Pedra de Kharanos"] = {
1260221,
},
["Coletar Poste de Luz de Umbraforja"] = {
1260222,
},
["Coletar Guarda-roupa Enânico Ornado"] = {
1260241,
},
["Ídolo de Rã-ponta-de-flecha Fétido"] = {
1260244,
},
["Pó de Embelezamento Infalível de Trambik"] = {
1260254,
},
["Insígnia Iridescente da Capitã-patrulheira"] = {
1260265,
},
["Tiro de Mestre Platilacerante"] = {
1260266,
},
["Coletar Goulash Qalashi"] = {
1260274,
},
["Coletar Incensório Fumassol"] = {
1260275,
},
["Coletar Cadeira de Varanda de Vento Cortante"] = {
1260276,
},
["Coletar Pingente Trólico Purificado"] = {
1260280,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_RopeKnot01.m2"] = {
1260281,
},
["Rastejante de Bosque Imaculado"] = {
1260354,
},
["Eco de Aln'sharan"] = {
1260356,
},
["Coletar Cadeira de Pedra de Umbraforja"] = {
1260360,
},
["[DNT] [AUTOGEN] Collect Kharanos Stone Bed - DO NOT USE - new asset present"] = {
1260361,
},
["Coletar Braseiro com Sinal de Pousala"] = {
1260363,
},
["Coletar Lâmpada Suspensa de Valdrakken"] = {
1260364,
},
["Coletar Poste de Luz de Valdrakken"] = {
1260365,
},
["Coletar Caldeirão Suspenso de Valdrakken"] = {
1260366,
},
["Nulivisão"] = {
1260459,
},
["Semente Verdejante de Rutaani"] = {
1260483,
},
["Pluma Resplandecente"] = {
1260592,
1265806,
},
["Escamedo Espirrada de Penumbra"] = {
1260627,
1260633,
},
["Coletar Forja de Ventobravo"] = {
1260651,
},
["Coletar Arquivo do Tirisgarde Conjurado"] = {
1260652,
},
["Coletar Barraca dos Illidari"] = {
1260653,
},
["Coletar Réplica do Martelo de Khaz'goroth"] = {
1260654,
},
["Vela da Legião Grande "] = {
1260655,
},
["Coletar Vela da Legião Pequena"] = {
1260656,
},
["Coletar Réplica d'A Crônica das Eras"] = {
1260657,
},
["Coletar Cortador a Água de Arcan'dor"] = {
1260659,
},
["Coletar Fonte da Torre da Noite"] = {
1260660,
},
["Coletar Fonte de Jardim da Magistra"] = {
1260661,
},
["Coletar Boneco de Treinamento de Luaprata"] = {
1260663,
},
["Coletar Amuleto Trólico Purificado"] = {
1260664,
},
["Coletar Cubo Horádrico de Santuário"] = {
1260747,
},
["Arco do Competidor Talassiano"] = {
1260760,
},
["Bibelô do Comissário"] = {
1260784,
},
["Marca do Dragador Ignóbil"] = {
1260864,
},
["Coletar Poste de Luz de Fumaça"] = {
1260891,
},
["Coletar Caixote Listrado Guilneano"] = {
1260897,
},
["Coletar Mesa Guilneana Pequena"] = {
1260901,
},
["Coletar Réplica do Tomo dos Implementos Pestilentos"] = {
1260903,
},
["Coletar Rolo do Joalheiro Tauren"] = {
1260911,
},
["Collect [DNT] Tauren Soup Pot - do not use - new asset"] = {
1260912,
},
["Coletar Lustre de Guerra Zandalari"] = {
1260915,
},
["Coletar Tapeçaria de Valdrakken Pentagonal"] = {
1260926,
},
["Coletar Cavalete de Ferramentas de Artesão Amani"] = {
1260927,
},
["Coletar Caldeirão de Cardiocaldo do Hash'ey"] = {
1260928,
},
["Coletar Espeto do Lanceiro Amani"] = {
1260929,
},
["Coletar Caldeirão Amani Vazio"] = {
1260930,
},
["Coletar Ídolo Entalhado de Nalorakk, Loa da Guerra"] = {
1260931,
},
["Coletar Estandarte da Tribo Amani"] = {
1260932,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Incense01.m2"] = {
1260933,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Structure_SmallTent01.m2"] = {
1260934,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Structure_Awning02.m2"] = {
1260935,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Structure_SmallTent02.m2"] = {
1260936,
},
["Coletar Ídolo Entalhado de Jan'alai, Loa do Fogo"] = {
1260978,
},
["Coletar Caldeirão Amani Fervente"] = {
1260979,
},
["Barril de Vinho"] = {
1260985,
},
["Forja da Muralha de Gelo"] = {
1260987,
},
["Cavalete de Armas da Rocha Negra"] = {
1260988,
},
["Braseiro com Sinal Ancestral"] = {
1260990,
},
["Cordão de Luzes de Draenetista"] = {
1261008,
},
["Telescópio de Miráster Draenoriano"] = {
1261025,
},
["Mesa do Arquiteto da Muralha de Gelo"] = {
1261027,
},
["Braseiro Elevado da Muralha de Gelo"] = {
1261032,
},
["Caixote de Transporte de Madeira"] = {
1261045,
},
["Barril Listrado Órquico"] = {
1261066,
},
["Cuba Draenoriana"] = {
1261071,
},
["Arandela de Draenetista"] = {
1261075,
},
["Beliche da Rocha Negra"] = {
1261081,
},
["Coletar Estandarte de Bronze dos Exilados"] = {
1261084,
},
["Coletar Bigorna do Ferreiro Draeneico"] = {
1261085,
},
["Holoestrado Draeneico"] = {
1261086,
},
["Holotrilha Draeneica"] = {
1261087,
},
["Coletar Forja de Cristal Draeneico"] = {
1261088,
},
["Coletar Bigorna Rúnica de Dalaran"] = {
1261089,
},
["Coletar Poção Preta Tampada"] = {
1261090,
},
["Coletar Forcado Guilneano"] = {
1261091,
},
["Coletar Retorta do Alquimista Pandarênico"] = {
1261092,
},
["Coletar Caldeirão Sangrevil Órquico"] = {
1261093,
},
["Coletar Fonte de Vidência Estrelada"] = {
1261094,
},
["Coletar Lampião de Garrafa de Boralus"] = {
1261096,
},
["Coletar Carregamento de Garrafas Zandalari"] = {
1261097,
},
["Coletar Poça de Meditação do Aspirante"] = {
1261098,
},
["Coletar Cálice Venthyr Adornado"] = {
1261099,
},
["Coletar Pinha-de-ânima Protegida por Véu"] = {
1261100,
},
["Coletar Velas de Malignissebo"] = {
1261101,
},
["Coletar Garrafa do Elixir do Dragão"] = {
1261102,
},
["Coletar Tapeçaria das Cinco Revoadas"] = {
1261103,
},
["Leito Órquico"] = {
1261122,
},
["Trovarraia Aprimorada"] = {
1261155,
},
["Coletar Console Estelar dos Aldor"] = {
1261194,
},
["Coletar Olho da Marca dos Magos"] = {
1261195,
},
["Coletar Recipiente de Fogo do Crepúsculo"] = {
1261196,
},
["Coletar Luminária de Mesa Pandarênica"] = {
1261197,
},
["Coletar Braseiro Mogu Intenso"] = {
1261198,
},
["Coletar Garrafa de Ânima de Venthyr"] = {
1261199,
},
["Coletar Poço Coberto de Vento Cortante"] = {
1261200,
},
["Coletar Mesa de Trabalho do Boticário"] = {
1261201,
},
["Coletar Portal Postal Seloz"] = {
1261204,
},
["Coletar Retorta do Alquimista Nerubiano"] = {
1261205,
},
["Tapete Circular Argussiano"] = {
1261231,
},
["Cama de Karabor"] = {
1261232,
},
["Falcodrago Flamejante"] = {
1261291,
},
["Falcodrago de Peridoto"] = {
1261293,
},
["Falcodrago Umbrático"] = {
1261296,
},
["Falcodrago Carmesim"] = {
1261298,
},
["Falcodrago de Cobalto"] = {
1261302,
},
["Garraguda Amani"] = {
1261316,
},
["Falcostruz de Luaprata Carmesim"] = {
1261322,
},
["Falcostruz Cerúleo"] = {
1261323,
},
["Consternador Brutocaso"] = {
1261332,
},
["Defensor de Tempestrião Contido"] = {
1261334,
},
["Arrogância do Rapinante"] = {
1261336,
},
["Ira do Rapinante"] = {
1261337,
},
["Pesadelo do Rapinante"] = {
1261338,
},
["Entocador Amani Abençoado"] = {
1261348,
},
["Manis Gigantesca"] = {
1261349,
},
["Pango de Cascasseca"] = {
1261351,
},
["Urso Abençoado Amani"] = {
1261357,
},
["Urso de Guerra Ancestral"] = {
1261360,
},
["Mãe Ursa de Guerra Cascasseca"] = {
1261362,
},
["Urso de Bagata Amani"] = {
1261369,
},
["Corcel Escarlate Abdicado"] = {
1261391,
},
["[DNT] Fish Pickup"] = {
1261428,
},
["Coletar Ícone de Cristal Naaru"] = {
1261465,
},
["Coletar Conto do Penúltimo Lich Rei"] = {
1261467,
},
["Coletar Braseiro de Eluna Grande"] = {
1261468,
},
["Coletar Coração Sombrio de Galakrond Drenado"] = {
1261469,
},
["Coletar Pergaminho da Queda de K'aresh"] = {
1261470,
},
["Coletar Tomo do Sobrevivente"] = {
1261473,
},
["Coletar Par de Paralelepípedos de Ardósia"] = {
1261477,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Structure_Awning01.m2"] = {
1261486,
},
["Coletar Foco de Energia de Luaprata"] = {
1261488,
},
["Sapatilha de Tecido do Competidor Talassiano"] = {
1261490,
},
["Sandálias de Couro do Competidor Talassiano"] = {
1261491,
},
["Amarras de Malha do Competidor Talassiano"] = {
1261492,
},
["Pisadores de Placa do Competidor Talassiano"] = {
1261493,
},
["Coletar Paralelepípedo de Ardósia"] = {
1261506,
},
["Coletar Janela de Madeira Reforçada com Ferro"] = {
1261507,
},
["Coletar Caminho de Paralelepípedos de Ardósia"] = {
1261508,
},
["Coletar Trio de Paralelepípedos de Ardósia"] = {
1261510,
},
["Coletar Conjunto de Alpondras de Suramar"] = {
1261511,
1261768,
},
["Coletar Tocha de Guerra Zandalari"] = {
1261513,
},
["Coletar Cantinho da Comida da Tenda Tirocerto"] = {
1261514,
},
["Coletar Réplica de Saga dos Valarjares"] = {
1261515,
},
["Coletar Moldura do Contador de Histórias Tauren"] = {
1261516,
},
["Coletar Quadro \"Retrato do Artista Quando Jovem Goblin\""] = {
1261517,
},
["Coletar Braseiro de Guerra Zandalari"] = {
1261518,
},
["Coletar Moldura do Curtumeiro de Alta Montanha"] = {
1261523,
},
["Coletar Estandarte de Chifre Celeste"] = {
1261524,
},
["Coletar Tapeçaria \"Unidade dos Espinhos\""] = {
1261527,
},
["Coletar Lâmpada de Lava da Voragem"] = {
1261528,
},
["Coletar Garrafa de Vidro de Lenhardente"] = {
1261529,
},
["Coletar Cavalete de Peixe da Baía de Baradin"] = {
1261533,
},
["Coletar Lâmpada de Fumaça"] = {
1261537,
},
["Coletar Lâmpada de Fumaça de Chão"] = {
1261538,
},
["Coletar Barril Guilneano Tampado"] = {
1261539,
},
["Coletar Arandela Sin'dorei Ornada"] = {
1261542,
},
["Coletar Forja do Artesão Sin'dorei"] = {
1261544,
},
["Coletar Fonte do Pináculo de Luaprata"] = {
1261545,
},
["Coletar Lustre Adornado com Joias de Luaprata"] = {
1261547,
},
["Coletar Cadeira Solfúria Dourada"] = {
1261548,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Sack02.m2"] = {
1261550,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Structure_SmallTent03.m2"] = {
1261551,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Sack01.m2"] = {
1261552,
},
["Collect [DNT] [AUTOGEN] 12XP_Generic_Furniture_Canvas03.m2"] = {
1261557,
},
["Collect [DNT] [AUTOGEN] 12XP_Generic_Furniture_Canvas02.m2"] = {
1261561,
},
["Águia Plumavil Bagateada"] = {
1261576,
},
["Garrasga Voraz"] = {
1261579,
},
["Garrasga Insaciável"] = {
1261583,
},
["Garrasga Espreitador"] = {
1261584,
},
["Garrasga Frenético"] = {
1261585,
},
["Lagarto-mordedor Cruel"] = {
1261629,
1261648,
},
["Silvestrito Bronze"] = {
1261668,
},
["Áquilon de Bronze"] = {
1261671,
},
["Carbonita"] = {
1261676,
},
["Moscadáver de Bronze"] = {
1261677,
},
["Tumulasa de Bronze"] = {
1261681,
},
["[DNT] Infinite Knowledge"] = {
1270148,
},
["Cinzalita"] = {
1261687,
},
["Indumentária: Conquistador Calcinado"] = {
1261729,
},
["Coletar Anúncio \"A Coisa Que Você Sempre Precisou\""] = {
1261767,
},
["Núcleo Nulo Desvelado"] = {
1261831,
},
["Núcleo Nulo Corrompido"] = {
1261832,
},
["Núcleo Nulo Fanático"] = {
1261837,
},
["Núcleo Nulo Voraz"] = {
1261838,
},
["Fenda Florescente"] = {
1261839,
},
["Coletar Moinho Guilneano Pequeno"] = {
1261850,
},
["Coletar Espreguiçadeira Acolchoada Elegante"] = {
1261851,
},
["Coletar Barril Élfico Elegante Aberto"] = {
1261852,
},
["Coletar Mesa Curva Elegante"] = {
1261853,
},
["Coletar Espantotem da Tribo Nevada"] = {
1261857,
},
["Coletar Poção Verde Guilneana"] = {
1261858,
},
["Coletar Caixa Postal Guilneana"] = {
1261859,
},
["Coletar Mapa Guilneano"] = {
1261860,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_Cauldron01.m2"] = {
1261861,
},
["Olho de Águia do Andarilho"] = {
1262341,
1262344,
},
["Olho de Lince do Contrabandista"] = {
1262297,
1262300,
},
["Tiros-zoom Envenenados"] = {
1262057,
1262110,
},
["Tiros-cabum Pesados"] = {
1262121,
1262123,
},
["B0P, Seletor de Cabuns"] = {
1261968,
},
["Coletar Pipa de Flecha Chifre Celeste"] = {
1261949,
},
["Coletar Pipa de Flecha Pendente"] = {
1261950,
},
["Coletar Pipa de Águia Chifre Celeste"] = {
1261951,
},
["Coletar Estandarte dos Totem de Sangue"] = {
1261952,
},
["Coletar Tapete da Aldeia Narache"] = {
1261953,
},
["M4LL1A, Anomalia Atômica"] = {
1261971,
},
["Pedra de Regresso Tocada pela Luz"] = {
1261979,
},
["Caldeirão Sangrevil Órquico"] = {
1262011,
},
["Encher o Bornal com Areia"] = {
1262119,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging01_Off.m2"] = {
1262131,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging02_Off.m2"] = {
1262132,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_ChaiseLounge01.m2"] = {
1262133,
},
["Coletar Mosaico do Crepúsculo Escamado"] = {
1262136,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Urn04.m2"] = {
1262137,
},
["[DNT] Summon Dog"] = {
1262413,
},
["Fagulha do Resplendor"] = {
1270579,
},
["Collect [DNT] [AUTOGEN] ZANGARLAMPPOST01.M2"] = {
1262445,
},
["Collect [DNT] [AUTOGEN] ZANGARMUSHROOM05.M2"] = {
1262446,
},
["Collect [DNT] [AUTOGEN] ZANGARMUSHROOMSHELF01.M2"] = {
1262447,
},
["Collect [DNT] [AUTOGEN] ZANGARMUSHROOMTREE06.M2"] = {
1262448,
},
["Collect [DNT] [AUTOGEN] ZANGARMUSHROOMWATER02.M2"] = {
1262449,
},
["Collect [DNT] [AUTOGEN] ZANGARMUSHROOMWATER03.M2"] = {
1262450,
},
["Collect [DNT] [AUTOGEN] ZANGARTREEBLUE03.M2"] = {
1262451,
},
["Collect [DNT] [AUTOGEN] ZANGARTREEGREEN03.M2"] = {
1262452,
},
["Collect [DNT] [AUTOGEN] ZANGARTREEPURPLE03.M2"] = {
1262453,
},
["Collect [DNT] [AUTOGEN] ZANGARTREEWITHERED01.M2"] = {
1262454,
},
["Collect [DNT] [AUTOGEN] ZANGARTREEWITHERED02.M2"] = {
1262455,
},
["Collect [DNT] [AUTOGEN] EBONBLADE_BANNER01.M2"] = {
1262457,
},
["Collect [DNT] [AUTOGEN] G_SporeMushroom.m2"] = {
1262458,
},
["Collect [DNT] [AUTOGEN] SPORELIGHT01.M2"] = {
1262459,
},
["Collect [DNT] [AUTOGEN] SPORELIGHTYELLOW01.M2"] = {
1262460,
},
["Collect [DNT] [AUTOGEN] 8DU_Mechagon_ControlConsole01.m2"] = {
1262477,
},
["Collect [DNT] [AUTOGEN] 8DU_Mechagon_MachinePart05.m2"] = {
1262478,
},
["Collect [DNT] [AUTOGEN] 8DU_Mechagon_MachinePart07.m2"] = {
1262479,
},
["Collect [DNT] [AUTOGEN] 8DU_MECHAGON_LANTERN.m2"] = {
1262480,
},
["Collect [DNT] [AUTOGEN] 8DU_Mechagon_LargeMachine01_BLANK.m2"] = {
1262481,
},
["Coletar Reciclo-Kiln de Gnomeregan"] = {
1262482,
},
["Collect [DNT] [AUTOGEN] 8DU_Mechagon_ChargingStation02.m2"] = {
1262483,
},
["Collect [DNT] [AUTOGEN] 8DU_Mechagon_JunkyardDoor01.m2"] = {
1262484,
},
["Coletar Regador de Dedo Verde"] = {
1262485,
},
["Coletar Garfo Proibido"] = {
1262486,
},
["Coletar Atril do Leiloeiro Dracônico"] = {
1262487,
},
["Coletar Galhardete Guardador Obsidiano"] = {
1262488,
},
["Coletar Perna de Carneiro Assada"] = {
1262489,
},
["Coletar Carrinho de Comerciante Dracônico"] = {
1262490,
},
["Coletar Cristal de Ensinamentos de Creche de Guerra"] = {
1262491,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging03_Off.m2"] = {
1262495,
},
["Indumentária: Induto da Meia-noite de Feiticeiro"] = {
1262572,
},
["Indumentária: Induto Lazúli de Feiticeiro"] = {
1262576,
},
["Indumentária: Induto Sépia de Feiticeiro"] = {
1262584,
},
["Indumentária: Induto Relvado de Feiticeiro"] = {
1262585,
},
["Indumentária: Induto Neblinoso de Feiticeiro"] = {
1262591,
},
["Indumentária: Induto Profundo de Feiticeiro"] = {
1262592,
},
["Indumentária: Induto Camuflado de Feiticeiro"] = {
1262613,
},
["Indumentária: Induto Avermelhado de Feiticeiro"] = {
1262615,
},
["Indumentária: Induto Alegre de Feiticeiro"] = {
1262639,
},
["Indumentária: Induto Desvanecido de Feiticeiro"] = {
1262640,
},
["Indumentária: Induto Fulgurante de Feiticeiro"] = {
1262641,
},
["Indumentária: Induto Rosinha de Feiticeiro"] = {
1262642,
},
["Indumentária: Traje Ameixa de Feiticeiro"] = {
1262644,
},
["Indumentária: Induto de Bailarraiz Hara'ti"] = {
1262677,
},
["Indumentária: Traje de Guardirraiz Hara'ti"] = {
1262685,
},
["Indumentária: Roupa de Batedor Hara'ti"] = {
1262689,
},
["Indumentária: Armadura de Guardião Hara'ti"] = {
1262693,
},
["Indumentária: Traje Carmesim de Feiticeiro"] = {
1262725,
},
["Indumentária: Traje Violeta de Feiticeiro"] = {
1262728,
},
["Indumentária: Traje Aquático de Feiticeiro"] = {
1262729,
},
["Indumentária: Traje Nevado de Feiticeiro"] = {
1262730,
},
["Indumentária: Traje Ensolarado de Feiticeiro"] = {
1262732,
},
["Filhote Esmeralda"] = {
1262832,
},
["Pináculo Espiral Dourado"] = {
1262837,
},
["Sanguidraco do Gladiador Galáctico"] = {
1262840,
},
["Pilar Espiral do Trovão Lazúli"] = {
1262850,
},
["Poção de Cura Potente"] = {
1262857,
},
["Coletar Poste de Armação de Nazjatar"] = {
1262867,
},
["Coletar Anêmonas Espirituais"] = {
1262868,
},
["Coletar Bandeja de Sobremesas Elegante de Luaprata"] = {
1262869,
},
["Coletar Travessa de Festa do Canto Eterno"] = {
1262870,
},
["Coletar Estante de Livros Vazia do Andarilho das Lendas"] = {
1262871,
},
["Coletar Banheira de Orgrimmar"] = {
1262872,
},
["Essência de Carniça"] = {
1262873,
},
["Trincatraca V11"] = {
1262886,
},
["Faca do Coureiro Forjada em Sol"] = {
1262899,
},
["Faca de Esfolamento Forjada em Sol"] = {
1262905,
},
["Indumentária: Paramentos Corrompidos do Cruzado"] = {
1262915,
},
["Picareta Forjada em Sol"] = {
1262919,
},
["Do, Filho de Filo"] = {
1262925,
},
["Coletar Estandarte Mag'har de Terralém"] = {
1262944,
},
["Coletar Espantalho-chamariz para Arakkoas"] = {
1262945,
},
["Coletar Totem do Rei-gadanho"] = {
1262946,
},
["Coletar Pedestal de Projetor Holográfico Draeneico"] = {
1262947,
},
["Coletar Criocápsula da Bastilha da Tormenta"] = {
1262948,
},
["Coletar Tear da Fiandeira Draeneico"] = {
1262949,
},
["Coletar Transmissor Draeneico"] = {
1262950,
},
["Coletar Placa de Cristal"] = {
1262951,
},
["Coletar Mesa Redonda Draeneica Dourada"] = {
1262952,
},
["Coletar Estante de Livros dos Aldor"] = {
1262953,
},
["Coletar Arandela de Shattrath"] = {
1262954,
},
["Coletar Poste de Luz de Shattrath"] = {
1262955,
},
["Coletar Drapeado Grandioso dos Exilados"] = {
1262956,
},
["Coletar Banco de Dalaran Prateado"] = {
1262957,
},
["Coletar Poste de Dalaran"] = {
1262958,
},
["Coletar Bolsa de Carteiro dos Guaxinantes"] = {
1262960,
},
["Coletar Estandarte de Dalaran Dourado"] = {
1262963,
},
["Coletar Estante de Livros do Erudito de Dalaran"] = {
1262964,
},
["Coletar Lustre Solar do Kirin Tor"] = {
1262965,
},
["Coletar Caixote do Kirin Tor"] = {
1262966,
},
["Coletar Placa de Rua de Dalaran"] = {
1262968,
},
["Coletar Mesa de Vidro do Kirin Tor"] = {
1262969,
},
["Coletar Orbe de Sangue dos San'layn"] = {
1262970,
},
["Coletar Recipiente de Peste da Coroa de Gelo"] = {
1262971,
},
["Coletar Kit do Alquimista Pandarênico"] = {
1262976,
},
["Coletar Banco Halaa"] = {
1262977,
},
["Coletar Broca de Raios Mogu Reconstruída"] = {
1262979,
},
["Coletar Barril de Madeira Flutuante"] = {
1262991,
},
["Coletar Cabana de Madeira Flutuante do Murloc"] = {
1262992,
},
["Coletar Pilha de Sucata de Madeira Flutuante"] = {
1262993,
},
["Coletar Padrão Conquiescama"] = {
1262994,
},
["Coletar Sinos de Vento do Murloc"] = {
1262995,
},
["Coletar Estantes de Exibição de Dalaran"] = {
1263006,
},
["Coletar Pilar Detector de Falhas Falho"] = {
1263007,
},
["Coletar Martelo Automático de Dalaran"] = {
1263008,
},
["Coletar Sortimento do Joalheiro de Suramar"] = {
1263009,
},
["Coletar Bolsa de Escamas de Naga"] = {
1263010,
},
["Coletar Prêmio Eterno de Azshara"] = {
1263011,
},
["Coletar Braseiro Azsharano"] = {
1263012,
},
["Coletar Cadeira da Alma Aspirante"] = {
1263013,
},
["Coletar Poste de Luz de Ardena"] = {
1263014,
},
["Coletar Caixote Maldraxxi"] = {
1263015,
},
["Coletar Tomo de Rituais Maldraxxi"] = {
1263016,
},
["Coletar Barril de Ânima Kyriano"] = {
1263017,
},
["Coletar Santuário dos Feérios Noturnos Oco"] = {
1263018,
},
["Coletar Mesa Ritualística do Corretor"] = {
1263019,
},
["Coletar Cestas Pendentes de Ardena"] = {
1263020,
},
["Coletar Caixote de Armazenamento de Revendreth Grande"] = {
1263021,
},
["Coletar Tapete de Couro Costurado de Margrave"] = {
1263022,
},
["Coletar Estante de Livros do Cartel Ta"] = {
1263025,
},
["Coletar Caixote de Captura do Cartel Xy"] = {
1263029,
},
["Indumentária: Paramentos do Crepúsculo do Cruzado"] = {
1263030,
},
["Coletar Fonte do Baluarte de Tyr Titânica"] = {
1263035,
},
["Coletar Cadeira do Escavador Kobold"] = {
1263037,
},
["Coletar Trio de Vela Kobold"] = {
1263038,
},
["Coletar Carroça Kobold"] = {
1263039,
},
["Coletar Toldo de Madeira Adornado com Velas"] = {
1263040,
},
["Coletar Cavalete de Velas do Mestre da Cera"] = {
1263042,
},
["Indumentária: Paramentos Vingativos do Cruzado"] = {
1263043,
},
["Coletar Totem do Penhasco do Trovão"] = {
1263085,
},
["Coletar Ídolo Entalhado de Halazzi, Loa da Caçada"] = {
1263088,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy04.m2"] = {
1263103,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy05.m2"] = {
1263105,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_Banner03.m2"] = {
1263106,
},
["Coletar Estátua Gnômica do Jardim Verdejante"] = {
1263112,
},
["Coletar Estandarte do Horizonte do Kirin Tor"] = {
1263122,
},
["Coletar Jaula de Açovil Pendente"] = {
1263123,
},
["Coletar Cavalete do Pescador de Vento Cortante Esparso"] = {
1263124,
},
["Coletar Varal Guilneano"] = {
1263125,
},
["Coletar Rede de Pesca Pandarênica"] = {
1263126,
},
["Coletar Elekk de Pelúcia Estimado"] = {
1263127,
},
["Coletar Pipa de Águia Chifre Celeste Voadora"] = {
1263128,
},
["Coletar Plataforma Dimensional K'areshi"] = {
1263132,
},
["Coletar Cavalete do Pescador de Vento Cortante"] = {
1263133,
},
["Indumentária: Paramentos Piedosos do Cruzado"] = {
1263140,
},
["Coletar Braseiro Naakroano"] = {
1263150,
},
["Coletar Pilar de Coleção da Guarda Sombria"] = {
1263151,
},
["Coletar Portal do Protetorado K'areshi"] = {
1263152,
},
["Coletar Sifão de Energia da Guarda Sombria"] = {
1263153,
},
["Indumentária: Wendigo Lanoso"] = {
1263286,
},
["Elekk de Pelúcia Estimado"] = {
1263360,
},
["Predador Pelo-rútilo Pata do Céu"] = {
1263369,
},
["Esfolasa Cria das Trevas"] = {
1263384,
},
["Lupino Carmesim"] = {
1263387,
},
["Coletar Patuá de Ossos Enlaçados Simples"] = {
1263452,
},
["Coletar Amuleto Tribal do Vento"] = {
1263453,
},
["Coletar Amuleto do Sonhador Amani"] = {
1263454,
},
["Coletar Amuleto de Corda Fina"] = {
1263455,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack01.m2"] = {
1263456,
},
["Coletar Anel Trólico Purificado"] = {
1263457,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope01.m2"] = {
1263458,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope02.m2"] = {
1263459,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope03.m2"] = {
1263460,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope04.m2"] = {
1263461,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope05.m2"] = {
1263462,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope06.m2"] = {
1263463,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope07.m2"] = {
1263464,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope08.m2"] = {
1263465,
},
["Coletar Pinhão Amani Ardente"] = {
1263466,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope02_NoAnim.m2"] = {
1263467,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope03_NoAnim.m2"] = {
1263468,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope04_NoAnim.m2"] = {
1263469,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope05_NoAnim.m2"] = {
1263470,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope08_NoAnim.m2"] = {
1263471,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope09_NoAnim.m2"] = {
1263472,
},
["Coletar Raptor de Pelúcia Estimado"] = {
1263485,
},
["Coletar Estandarte do Diplomata Zangareia"] = {
1263486,
},
["Coletar Totem do Sábio das Marés"] = {
1263487,
},
["Coletar Bastão do Encantador Drusto"] = {
1263488,
},
["Coletar Almofada Enrolada do Aspirante Kyriano"] = {
1263489,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope09.m2"] = {
1263493,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope07_NoAnim.m2"] = {
1263495,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope10_Long_NoAnim.m2"] = {
1263496,
},
["Coletar Barril de Madeira Reforçado"] = {
1263497,
},
["Coletar Barril de Madeira Reforçado Vazio"] = {
1263498,
},
["Coletar Cadeira Fúngica do Jardim Verdejante"] = {
1263499,
},
["Coletar Janela de Flor da Primavera"] = {
1263500,
},
["Coletar Gazebo de Flor da Primavera"] = {
1263501,
},
["Coletar Cama de Madeira Refinada"] = {
1263502,
},
["Falcostruz Espectral"] = {
1263635,
},
["Semente da Esperança Resplandecente"] = {
1263644,
1285918,
},
["Indumentária: Herança da Ilha Errante"] = {
1263665,
1263719,
},
["Coletar Macieira Outonal de Elwynn"] = {
1263736,
},
["Coletar Macieira Outonal do Marco do Fundador"] = {
1263737,
},
["Vassoura de Luaprata"] = {
1263739,
},
["Coletar Pagaia do Rio Vento Cortante"] = {
1263792,
},
["Coletar Tapete Costurado Adornado com Presas"] = {
1263793,
},
["Coletar Tapete Costurado Pequeno"] = {
1263794,
},
["Coletar Segmento de Cano Etéreo"] = {
1263795,
},
["Coletar Segmento de Cano Etéreo Anguloso"] = {
1263796,
},
["Coletar Segmento de Cano Etéreo Longo"] = {
1263797,
},
["Coletar Segmento de Cano Etéreo de Canto"] = {
1263798,
},
["Coletar Banheira de Madeira Vazia"] = {
1263799,
},
["Indumentária: Magitrama Cinza-carvão Elaborada"] = {
1263852,
},
["Indumentária: Magitrama Lavanda Elaborada"] = {
1263854,
},
["Indumentária: Magitrama Rubi Elaborada"] = {
1263856,
},
["Indumentária: Magitrama Dourada Elaborada"] = {
1263857,
},
["Dardejante Lunar"] = {
1263911,
},
["Rastejante Gélido"] = {
1263916,
},
["Coletar Pendente Glorioso de Rukhmar"] = {
1263925,
},
["Coletar Escritos de Reshad, o Pária"] = {
1263926,
},
["Coletar Pergaminho do Seguidor"] = {
1263927,
},
["Coletar Ferramentas de Alquimia Arakkoanas"] = {
1263928,
},
["Coletar Mesa Circular de Beira-céu"] = {
1263929,
},
["Coletar Prateleira da Biblioteca Arakkoana Alta"] = {
1263930,
},
["Coletar Prateleira do Alquimista Arakkoana Alta"] = {
1263931,
},
["Coletar Prateleira Arakkoana Alta"] = {
1263932,
},
["Coletar Estátua \"Glória da Ascensão de Rukhmar\""] = {
1263933,
},
["Coletar Olho Incorrupto de Terokk"] = {
1263936,
},
["Fervor do Caos Portátil"] = {
1263966,
},
["Colocar Janela Casa & Casco no Armazenamento"] = {
1263973,
},
["Coletar Segmento de Cano Etéreo de Canto Exposto"] = {
1263974,
},
["Coletar Segmento de Cano Etéreo Longo Exposto"] = {
1263975,
},
["Indumentária: Traje de Prata da Guarda do Sul"] = {
1264004,
},
["Indumentária: Traje de Ouro da Guarda do Sul"] = {
1264009,
},
["Indumentária: Traje de Cobre da Guarda do Sul"] = {
1264011,
},
["Indumentária: Traje de Ferro da Guarda do Sul"] = {
1264013,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Urn03.m2"] = {
1264019,
},
["Coletar Banco de Madeira Acolchoado"] = {
1264021,
},
["Coletar Caixote de Madeira Robusto"] = {
1264022,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Incense02.m2"] = {
1264023,
},
["Cauterizar Toxinas"] = {
1264030,
},
["Coletar Segmento de Cano Etéreo de Junção Exposto"] = {
1264045,
},
["Coletar Segmento de Cano Etéreo de Canto Reforçado"] = {
1264046,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Furniture_Shelf01.m2"] = {
1264049,
},
["Fonte Dourada"] = {
1264100,
},
["Comenda da Expedição Escama de Dragão"] = {
1264120,
},
["Comenda dos Centauros Maruuk"] = {
1264121,
},
["Comenda dos Morsanos de Iskaara"] = {
1264122,
},
["Comenda do Acordo de Valdrakken"] = {
1264123,
},
["Comenda dos Farins de Argília"] = {
1264125,
},
["Comenda dos Guardiões do Sonho"] = {
1264127,
},
["Cria de Vyranoth"] = {
1264184,
},
["Coletar Segmento de Cano Etéreo Anguloso Exposto"] = {
1264195,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Brazier01.m2"] = {
1264197,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope01_NoAnim.m2"] = {
1264198,
},
["Coletar Fonte Fúngica do Jardim Verdejante"] = {
1264199,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Brazier01_Unlit.m2"] = {
1264200,
},
["Percival"] = {
1264236,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_StoneAltar01.m2"] = {
1264245,
},
["Paraquedas do Saltador de Cogumelos"] = {
1264273,
},
["Indumentária: Paramentos Elegantes do Cavaleiro Sangrento"] = {
1264348,
},
["Indumentária: Paramentos Elegantes do Refúgio"] = {
1264350,
},
["Coletar Pote de Água de Marauvilhoso"] = {
1264368,
},
["Coletar Cama e Cobertor de Marauvilhoso"] = {
1264369,
},
["Coletar Cama de Marauvilhoso"] = {
1264370,
},
["Coletar Tapete de Pele de Lobo do Ódio"] = {
1264380,
},
["Coletar Baú do Mal Supremo"] = {
1264381,
},
["Coletar Conjunto de Xadrez de Santuário"] = {
1264382,
},
["Coletar Tabuleiro de Xadrez de Santuário"] = {
1264383,
},
["Coletar Bispo de Xadrez Preto de Santuário"] = {
1264384,
},
["Coletar Torre de Xadrez Preta de Santuário"] = {
1264385,
},
["Coletar Rainha de Xadrez Preta de Santuário"] = {
1264386,
},
["Coletar Peão de Xadrez Preto de Santuário"] = {
1264387,
},
["Coletar Cavalo de Xadrez Preto de Santuário"] = {
1264388,
},
["Coletar Rei de Xadrez Preto de Santuário"] = {
1264389,
},
["Coletar Bispo de Xadrez Branco de Santuário"] = {
1264390,
},
["Coletar Torre de Xadrez Branca de Santuário"] = {
1264391,
},
["Coletar Rainha de Xadrez Branca de Santuário"] = {
1264392,
},
["Coletar Peão de Xadrez Branco de Santuário"] = {
1264393,
},
["Coletar Cavalo de Xadrez Branco de Santuário"] = {
1264394,
},
["Coletar Rei de Xadrez Branco de Santuário"] = {
1264395,
},
["Coletar Saco de Pancadas da Guilda dos Brigões"] = {
1264396,
},
["Arsenal: Armas dos Hara'ti"] = {
1264403,
},
["Indumentária: Paramentos Elegantes do Magíster"] = {
1264409,
},
["Indumentária: Paramentos Elegantes Furtados"] = {
1264412,
},
["Indumentária: Paramentos Elegantes do Andarilho"] = {
1264414,
},
["Indumentária: Ornamentos do Dignitário Andarilho"] = {
1264420,
},
["Indumentária: Ornamentos do Dignitário Magíster"] = {
1264421,
},
["Indumentária: Ornamentos do Dignitário Cavaleiro Sangrento"] = {
1264422,
},
["Indumentária: Ornamentos do Dignitário do Refúgio"] = {
1264423,
},
["Indumentária: Ornamentos do Dignitário Furtados"] = {
1264424,
},
["Indumentária: Vestuário da Socialite Furtado"] = {
1264428,
},
["Indumentária: Vestuário da Socialite Cavaleira Sangrenta"] = {
1264430,
},
["Indumentária: Vestuário da Socialite Magistra"] = {
1264432,
},
["Indumentária: Vestuário da Socialite Andarilha"] = {
1264433,
},
["Indumentária: Vestuário da Socialite do Refúgio"] = {
1264435,
},
["Poção de Ação Desimpedida Maculada pelo Caos"] = {
1264446,
},
["Coletar Estrutura de Casa de Cachorro Marauvilhosa"] = {
1264448,
},
["Coletar Telhado Elwynn de Casa de Cachorro Marauvilhosa"] = {
1264449,
},
["Finalizador de Foto"] = {
1264476,
},
["Câmara Escurinha de Cabeça"] = {
1264523,
},
["Capacete Antipedregulho"] = {
1264524,
},
["Carrega-pedras Reforçado"] = {
1264525,
},
["Tesourinhas Sin'dorei com Autoafiação"] = {
1264526,
},
["Vara com Molinete Sin'dorei"] = {
1264527,
},
["Supertorquês Gigagema"] = {
1264528,
},
["Multiferramenta de Sucateiro Turbo v9"] = {
1264529,
},
["Escadaria"] = {
1264534,
},
["Bastão de Mistura do Alquimista Dourado"] = {
1264550,
},
["Rolo de Macarrão Sin'dorei Dourado"] = {
1264551,
},
["Pena Sin'dorei Dourada"] = {
1264552,
},
["Colocar Cristal Carregado de Aéter Ambiente no Armazenamento"] = {
1264573,
},
["Falcodrago Mirim"] = {
1264611,
},
["Bruno Brigão"] = {
1264621,
},
["Bronco Balístico"] = {
1264643,
},
["Caixa de Ferramentas do Ferreiro Forjada em Sol"] = {
1264644,
},
["Jogo de Ferramentas do Coureiro Forjado em Sol"] = {
1264645,
},
["Conjunto de Agulhas Forjado em Sol"] = {
1264646,
},
["Foice Forjada em Sol"] = {
1264651,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack02.m2"] = {
1264683,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_Rug02.m2"] = {
1264684,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack09.m2"] = {
1264685,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack10.m2"] = {
1264686,
},
["Poção de Evanescimento do Caos"] = {
1264689,
},
["Petiscoso"] = {
1264733,
},
["Death Knight Blood 12.0 Class Set 2pc"] = {
1264799,
},
["Death Knight Blood 12.0 Class Set 4pc"] = {
1264800,
},
["Death Knight Frost 12.0 Class Set 2pc"] = {
1264801,
},
["Death Knight Frost 12.0 Class Set 4pc"] = {
1264802,
},
["Death Knight Unholy 12.0 Class Set 2pc"] = {
1264803,
},
["Death Knight Unholy 12.0 Class Set 4pc"] = {
1264804,
},
["Demon Hunter Havoc 12.0 Class Set 4pc"] = {
1264807,
},
["Demon Hunter Vengeance 12.0 Class Set 2pc"] = {
1264808,
},
["Demon Hunter Vengeance 12.0 Class Set 4pc"] = {
1264809,
},
["Druid Balance 12.0 Class Set 2pc"] = {
1264810,
},
["Druid Balance 12.0 Class Set 4pc"] = {
1264811,
},
["Druid Feral 12.0 Class Set 2pc"] = {
1264812,
},
["Druid Feral 12.0 Class Set 4pc"] = {
1264813,
},
["Druid Guardian 12.0 Class Set 2pc"] = {
1264815,
},
["Druid Guardian 12.0 Class Set 4pc"] = {
1264816,
},
["Druid Restoration 12.0 Class Set 2pc"] = {
1264817,
},
["Druid Restoration 12.0 Class Set 4pc"] = {
1264818,
},
["Evoker Augmentation 12.0 Class Set 2pc"] = {
1264819,
},
["Evoker Augmentation 12.0 Class Set 4pc"] = {
1264820,
},
["Evoker Devastation 12.0 Class Set 2pc"] = {
1264821,
},
["Evoker Devastation 12.0 Class Set 4pc"] = {
1264822,
},
["Evoker Preservation 12.0 Class Set 2pc"] = {
1264823,
},
["Evoker Preservation 12.0 Class Set 4pc"] = {
1264824,
},
["Hunter Beast Mastery 12.0 Class Set 2pc"] = {
1264825,
},
["Hunter Beast Mastery 12.0 Class Set 4pc"] = {
1264826,
},
["Hunter Marksmanship 12.0 Class Set 2pc"] = {
1264828,
},
["Hunter Marksmanship 12.0 Class Set 4pc"] = {
1264829,
},
["Hunter Beast Survival 12.0 Class Set 2pc"] = {
1264830,
},
["Hunter Beast Survival 12.0 Class Set 4pc"] = {
1264831,
},
["Mage Arcane 12.0 Class Set 2pc"] = {
1264832,
},
["Mage Arcane 12.0 Class Set 4pc"] = {
1264833,
},
["Mage Fire 12.0 Class Set 2pc"] = {
1264834,
},
["Mage Fire 12.0 Class Set 4pc"] = {
1264835,
},
["Mage Frost 12.0 Class Set 2pc"] = {
1264836,
},
["Mage Frost 12.0 Class Set 4pc"] = {
1264837,
},
["Monk Brewmaster 12.0 Class Set 2pc"] = {
1264838,
},
["Monk Brewmaster 12.0 Class Set 4pc"] = {
1264839,
},
["Monk Mistweaver 12.0 Class Set 2pc"] = {
1264840,
},
["Monk Mistweaver 12.0 Class Set 4pc"] = {
1264841,
},
["Monk Windwalker12.0 Class Set 2pc"] = {
1264842,
},
["Monk Windwalker12.0 Class Set 4pc"] = {
1264843,
},
["Paladin Holy 12.0 Class Set 2pc"] = {
1264844,
},
["Paladin Holy 12.0 Class Set 4pc"] = {
1264845,
},
["Paladin Protection 12.0 Class Set 2pc"] = {
1264846,
},
["Paladin Protection 12.0 Class Set 4pc"] = {
1264847,
},
["Paladin Retribution 12.0 Class Set 2pc"] = {
1264848,
},
["Paladin Retribution 12.0 Class Set 4pc"] = {
1264849,
},
["Priest Discipline 12.0 Class Set 2pc"] = {
1264850,
},
["Priest Discipline 12.0 Class Set 4pc"] = {
1264851,
},
["Priest Holy 12.0 Class Set 2pc"] = {
1264852,
},
["Priest Holy 12.0 Class Set 4pc"] = {
1264853,
},
["Priest Shadow 12.0 Class Set 2pc"] = {
1264854,
},
["Priest Shadow 12.0 Class Set 4pc"] = {
1264855,
},
["Rogue Assassination 12.0 Class Set 2pc"] = {
1264856,
},
["Rogue Assassination 12.0 Class Set 4pc"] = {
1264857,
},
["Rogue Outlaw 12.0 Class Set 2pc"] = {
1264858,
},
["Rogue Outlaw 12.0 Class Set 4pc"] = {
1264859,
},
["Rogue Subtlety 12.0 Class Set 2pc"] = {
1264860,
},
["Rogue Subtlety 12.0 Class Set 4pc"] = {
1264861,
},
["Shaman Elemental 12.0 Class Set 2pc"] = {
1264862,
},
["Shaman Elemental 12.0 Class Set 4pc"] = {
1264863,
},
["Shaman Enhancement 12.0 Class Set 2pc"] = {
1264864,
},
["Shaman Enhancement 12.0 Class Set 4pc"] = {
1264865,
},
["Shaman Restoration 12.0 Class Set 2pc"] = {
1264866,
},
["Shaman Restoration 12.0 Class Set 4pc"] = {
1264867,
},
["Coletar Saco Marrom de Papel"] = {
1264868,
},
["Warlock Affliction 12.0 Class Set 2pc"] = {
1264869,
},
["Warlock Affliction 12.0 Class Set 4pc"] = {
1264870,
},
["Warlock Demonology 12.0 Class Set 2pc"] = {
1264871,
},
["Warlock Demonology 12.0 Class Set 4pc"] = {
1264872,
},
["Warlock Destruction 12.0 Class Set 2pc"] = {
1264873,
},
["Warlock Destruction 12.0 Class Set 4pc"] = {
1264874,
},
["Warrior Arms 12.0 Class Set 2pc"] = {
1264875,
},
["Warrior Arms 12.0 Class Set 4pc"] = {
1264876,
},
["Warrior Fury 12.0 Class Set 2pc"] = {
1264877,
},
["Warrior Fury 12.0 Class Set 4pc"] = {
1264878,
},
["Warrior Protection 12.0 Class Set 2pc"] = {
1264879,
},
["Warrior Protection 12.0 Class Set 4pc"] = {
1264880,
},
["Demon Hunter Devourer 12.0 Class Set 2pc"] = {
1264881,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy02.m2"] = {
1264956,
},
["Predador Pelo-rútilo Pata de Neve"] = {
1264988,
},
["Coletar Couros de Vento Cortante Enrolados"] = {
1265031,
},
["Coletar Cordas de Vento Cortante Pendentes Baixas"] = {
1265032,
},
["Coletar Cordas de Vento Cortante Pendentes Nodosas"] = {
1265033,
},
["Coletar Cordas de Vento Cortante Pendentes com Presas"] = {
1265034,
},
["Coletar Cordas de Vento Cortante Pendentes Simples"] = {
1265035,
},
["Coletar Cordas de Vento Cortante Pendentes Adornadas"] = {
1265036,
},
["Coletar Cordas de Vento Cortante Pendentes Levemente Adornadas"] = {
1265037,
},
["Ramo de Essência Viçoso"] = {
1265127,
},
["Chifre Cinzento do Guardião Caído"] = {
1265309,
},
["Escudo da Árvore Guardiã"] = {
1265336,
1282103,
},
["Bagateando"] = {
1265382,
},
["Rapinante Pequenino"] = {
1265397,
},
["Arremessar Fragmento de Pedra do Juramento"] = {
1265476,
},
["Conselho Engenhoso"] = {
1265528,
},
["Coletar Semblante de Akil'zon, Loa da Vitória"] = {
1265622,
},
["Falcostruz Luzidio"] = {
1265784,
},
["Falcostruz Esmeralda"] = {
1265785,
},
["Chave-mestra Talassiana"] = {
1265786,
1265906,
},
["Pluma Umbrática"] = {
1265805,
1265809,
},
["Lembrança Distorcida"] = {
1265969,
},
["Totem Vodu Revitalizante"] = {
1265990,
},
["Posicionar Núcleo de Moreia Vil"] = {
1266040,
},
["Estrela, o Dragão da Sorte"] = {
1266115,
},
["Gummi, a Morelita Brilhante"] = {
1266148,
},
["Coletar Estante de Livros de Valdrakken"] = {
1266209,
},
["Sanguidraco do Gladiador Peçonhento"] = {
1266211,
},
["Cajado de Mago Falsificado"] = {
1266234,
},
["Tartaruga de Batalha Carmesim Selvagem"] = {
1266248,
},
["Glaive do Paraíso"] = {
1266257,
},
["Guinchando"] = {
1266305,
},
["Mostrando"] = {
1266346,
},
["Coletar Pilha de Feno do Fazendeiro de Vento Cortante Grande"] = {
1266426,
},
["Coletar Pilha de Feno do Fazendeiro de Vento Cortante"] = {
1266427,
},
["Coletar Pilha de Feno do Fazendeiro de Vento Cortante Pequena"] = {
1266428,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy07.m2"] = {
1266439,
},
["Coletar Semblante de Nalorakk, Loa da Guerra"] = {
1266440,
},
["Coletar Semblante de Halazzi, Loa da Caçada"] = {
1266441,
},
["Coletar Semblante de Jan'alai, Loa do Fogo"] = {
1266442,
},
["Collect [DNT] [AUTOGEN] 12PH_Leg_6HU_BLACKSMITH_FORGE03.m2 - DUPLICATE do not use"] = {
1266443,
},
["Olho da Meia-noite"] = {
1266505,
},
["Dádiva da Visão Incomum"] = {
1266536,
},
["Travessa de Humano Faminto"] = {
1266560,
},
["Talhasa Natinimbus"] = {
1266579,
},
["Coletar Braseiro de Eluna"] = {
1266581,
},
["Coletar Jaula do Coletor do Cartel"] = {
1266582,
},
["Coletar Prateleiras de Garçom Arathi"] = {
1266583,
},
["Coletar Réplica de Incunábulo dos Mortos"] = {
1266585,
},
["Linda, a Sortuda"] = {
1266590,
},
["Consternador Sanguíneo"] = {
1266700,
},
["Trovarraia Distorcida pelo Caos"] = {
1266702,
},
["Trovarraia Criada em Laboratório"] = {
1266703,
},
["Coletar Pilha de Tesouro Kobold"] = {
1266725,
},
["Coletar Tabuleta Rúnica Maldraxxi"] = {
1266726,
},
["Coletar Pilha de Lixo Goblecânica"] = {
1266727,
},
["Coletar Pincel de Vento Cortante Vermelho"] = {
1266728,
},
["Coletar Gramado de Vento Cortante Seco"] = {
1266729,
},
["Botânico Assistente Folhoso"] = {
1266770,
},
["Coletar Capacho da Aliança"] = {
1266832,
},
["Coletar Capacho da Horda"] = {
1266833,
},
["Quirósporo Perturbado"] = {
1266834,
},
["Coletar Barraca do Mercado dos Destronados"] = {
1266882,
},
["Coletar Réplica do Portal Negro em Miniatura"] = {
1266894,
},
["Bênção das Possibilidades"] = {
1266962,
},
["Dádiva da Potência"] = {
1266974,
1279746,
},
["Vestígio de Chama Sombria"] = {
1266976,
},
["Dádiva da Temperança"] = {
1266977,
1279741,
},
["Consternador Tenebroso"] = {
1266980,
},
["Pseudoconcha Arbórea"] = {
1266993,
},
["Pseudoconcha Nácar"] = {
1266997,
},
["Pseudoconcha Lavanda"] = {
1267002,
},
["Pseudoconcha Realçada"] = {
1267004,
},
["Indumentária: Equipamento de Batalha do Guarda da Terra"] = {
1267011,
},
["Bênção da Vitalidade"] = {
1267036,
},
["Bênção da Fortitude"] = {
1267038,
},
["Arsenal: Chave de Pilhagem Perdida"] = {
1267040,
},
["Bênção Carmesim"] = {
1272710,
},
["Arsenal: Chave de Pilhagem Encontrada"] = {
1267043,
},
["Surto do Zelote"] = {
1267047,
},
["Fidoficus"] = {
1267050,
},
["Bênção da Sentinela"] = {
1272713,
},
["Indumentária: Druida da Chama Sombria"] = {
1267056,
},
["Dracolisquinho Borbulhante"] = {
1267090,
},
["Sopro de Jan'alai"] = {
1288219,
1308728,
},
["Esporomilia"] = {
1267219,
},
["Coletar Lustre de Cristal Draeneico"] = {
1267636,
},
["Coletar Tapete Cósmico Ornado"] = {
1268653,
},
["Coletar Tapete de Telogrus Luxuriante"] = {
1268654,
},
["Collect [DNT] [AUTOGEN] 12VE_VoidElf_Decor_Rugs03.m2"] = {
1268655,
},
["Coletar Pedra de Fenda"] = {
1268656,
},
["Coletar Iluminante Entrópico"] = {
1268657,
},
["Coletar Agentes de Preservação Haranir"] = {
1268658,
},
["Bênção Velada"] = {
1272711,
},
["Domanus Assustador"] = {
1268687,
},
["Mordidela"] = {
1268690,
},
["Kreepah'zoyd"] = {
1268693,
},
["Blitzcreek"] = {
1268696,
},
["Ziorg'pharon"] = {
1268698,
},
["Coelhinho Bagateado"] = {
1268704,
},
["Estrela Perdida"] = {
1268718,
},
["Macacão de Kobold Luz de Vela Rosa"] = {
1268750,
},
["Macacão de Kobold Luz de Vela Azul"] = {
1268755,
},
["Macacão de Kobold Luz de Vela Marrom"] = {
1268756,
},
["Macacão de Kobold Luz de Vela Castanho"] = {
1268764,
},
["Cogumelo Elástico"] = {
1268773,
},
["Retalhador de Ondas Goblínico Fantástico"] = {
1268809,
},
["Indumentária: Ornato do Erudito Dracônico Imaculado"] = {
1268831,
},
["Indumentária: Induto Sonhador do Inverno"] = {
1268835,
},
["Coletar Tapete de Pele Sin'dorei em Alto Relevo"] = {
1268842,
},
["Coletar Vassoura Enfeitiçada"] = {
1268843,
},
["Coletar Bigorna de Luaprata Dourada"] = {
1268844,
},
["Coletar Martelo de Criação Magistral"] = {
1268845,
},
["Coletar Armila Lumelar"] = {
1280666,
},
["Coletar Ampulheta Sin'dorei Rutilante"] = {
1268847,
},
["Coletar Fonte de Água Rebrilhante"] = {
1268848,
},
["Coletar Cabide de Luaprata Ornamental"] = {
1268849,
},
["Coletar Cabide de Luaprata Dourado"] = {
1268850,
},
["Coletar Picareta Sin'dorei Animada"] = {
1268851,
},
["Coletar Martelo Sin'dorei Animado"] = {
1268852,
},
["Coletar Bigorna Ren'dorei"] = {
1268853,
},
["Coletar Armilaria Ren'dorei Tenebrosa"] = {
1268855,
},
["Coletar Tinteiro do Caos Sombrio"] = {
1268856,
},
["Coletar Nascente das Cinzas do Caos Cósmico"] = {
1268857,
},
["Coletar Tomo Tocado pelo Caos Flutuante"] = {
1268858,
},
["Coletar Miráster dos Ren'dorei"] = {
1268859,
},
["Coletar Mesa Caotiélfica"] = {
1268860,
},
["Coletar Mesa Redonda Caotiélfica"] = {
1268861,
},
["Coletar Repositório de Postagens Ren'dorei"] = {
1268862,
},
["Coletar Harpa Brilhante de Águia Fênix"] = {
1268863,
},
["Coletar Tomo Enfeitiçado das Magias Talassianas"] = {
1268864,
},
["Coletar Lira Sin'dorei Adornada com Joias"] = {
1268865,
},
["Coletar Chaleira Cósmica"] = {
1268866,
},
["Coletar Cálice Cósmico"] = {
1268867,
},
["Indumentária: Brafoneiras de Navalhada"] = {
1268883,
},
["Golem Arcano do Imersor"] = {
1268919,
},
["Defensor Arcano de Luaprata"] = {
1268924,
},
["Guardião Arcano Élfico"] = {
1268926,
},
["Constructo Arcanocaótico"] = {
1268949,
},
["Indumentária: Guarda-ombros de Pedra de Dragão"] = {
1268990,
},
["Bolsa sem Fundo de Correntes de Sonicaos"] = {
1269001,
},
["Coletar Mesa Haranir Simples"] = {
1269008,
},
["Coletar Fogueira de Acampamento Fogorraiz"] = {
1269009,
},
["Coletar Almofada de Luaprata Luxuosa"] = {
1269010,
},
["Coletar Cama de Luaprata Macia"] = {
1269011,
},
["Coletar Travesseiro de Luaprata Chique"] = {
1269012,
},
["Coletar Prateleira Sin'dorei Caseira"] = {
1269013,
},
["Coletar Prateleiras de Parede Caseiras"] = {
1269014,
},
["Coletar Livro do Canto Eterno Dourado"] = {
1269015,
},
["Coletar Pergaminho Sin'dorei Aberto"] = {
1269016,
},
["Coletar Cortinas de Luaprata"] = {
1269018,
},
["Coletar Tapete Haranir Costurado"] = {
1269019,
},
["Coletar Pergaminho Suspenso Selvagem"] = {
1269020,
},
["Coletar Orbe de Dobra Ren'dorei"] = {
1269021,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_Rug01.m2"] = {
1269022,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_CampFire01.m2"] = {
1269023,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_CampFire_Unlit01.m2"] = {
1269024,
},
["Coletar Forja de Energia Fumegante"] = {
1269025,
},
["Coletar Trono Caotiélfico"] = {
1269026,
},
["Coletar Banco Caotiélfico"] = {
1269027,
},
["Coletar Lanterna Flutuante Caotiélfica"] = {
1269028,
},
["Coletar Pedestal Ritual Rodopiante"] = {
1269029,
},
["Coletar Alforge do Andacaos"] = {
1269030,
},
["Coletar Barril Ren'dorei Resistente"] = {
1269031,
},
["Coletar Réplica de Mural Haranir"] = {
1269032,
},
["Coletar Pedra Rúnica de Harandar"] = {
1269033,
},
["Coletar Pena de Fênix Sin'dorei"] = {
1269034,
},
["Coletar Pena do Compositor Animado"] = {
1269035,
},
["Coletar Estrutura de Criação Ren'dorei"] = {
1269036,
},
["Coletar Projetor de Caos Ren'dorei"] = {
1269037,
},
["Coletar Réplica de Forja da Montanha Rugente"] = {
1269043,
},
["Kit \"Patrulheiro Arcano\""] = {
1269046,
},
["Recolher Cômodo RoomName"] = {
1269117,
},
["Recolher Estilo de Parede HouseTheme"] = {
1269124,
},
["Recolher Material de Parede RoomComponentTexture"] = {
1269149,
},
["Gastropavor"] = {
1269181,
},
["Coletar Lâmpada Flutuante Kyriana"] = {
1269200,
},
["Coletar Guia Completo de Envoltórios K'areshi Vol. 11"] = {
1269201,
},
["Coletar Projetor de Holocristal K'areshi"] = {
1269202,
},
["Coletar Incensório K'areshi"] = {
1269203,
},
["Coletar Balança do Juramento"] = {
1269204,
},
["Recolher ExteriorComponent"] = {
1269237,
},
["Estala-vinha Cruel"] = {
1269273,
},
["Estala-vinha Feroz"] = {
1269277,
},
["Estala-vinha Sangrenta"] = {
1269279,
},
["Estala-vinha Selvagem"] = {
1269280,
},
["Kit \"Salto Dissipador\""] = {
1269320,
},
["Kit \"Ligeiro"] = {
1269321,
},
["Kit \"Campo de Nulificação\""] = {
1269324,
},
["Kit \"Travessia da Fenda\""] = {
1269326,
},
["Kit \"Sentinela Movida a Corda\""] = {
1269328,
},
["Kit \"Furtividade\""] = {
1269331,
},
["Mandrágora Rabugenta"] = {
1269346,
},
["Mandrágora Parruda"] = {
1269350,
},
["Mandrágora Sonolenta"] = {
1269356,
},
["Mandrágora Guinchante"] = {
1269358,
},
["Gortham"] = {
1269361,
},
["Interrogatório Necromântico"] = {
1269407,
},
["Coletar Lâmpada de Telogrus Pequena"] = {
1269419,
},
["Coletar Banco de Bronze Sereno"] = {
1269420,
},
["Treliça Desenvolta"] = {
1269426,
},
["Coletor de Multicriação"] = {
1269427,
},
["Identidade Engenhosa"] = {
1269429,
},
["Livro de Registros do Artífice"] = {
1269450,
},
["Trabalho Artesanal Auxiliar do Mentor"] = {
1269451,
},
["Estrela de Ouro do Consórcio do Artífice"] = {
1269452,
},
["Linha Luminosa Trançada"] = {
1269453,
},
["Linha Luminosa Fraca"] = {
1269454,
},
["Linha Luminosa do Pescador"] = {
1269455,
},
["Linha Reluzente Trançada"] = {
1269458,
},
["Linha Reluzente Fraca"] = {
1269459,
},
["Linha Reluzente do Pescador"] = {
1269460,
},
["Grande Linha de Pesca de Midnight"] = {
1269472,
1269474,
},
["Água Azul, Céu Azul"] = {
1269487,
},
["Cerca Órquica"] = {
1269500,
},
["Poste de Cerca Órquico"] = {
1269501,
},
["Estrelopodezinho"] = {
1269535,
},
["Aperfeiçoamento \"Metamorfo Maior\""] = {
1269541,
},
["Aperfeiçoamento \"Fazer Chamariz"] = {
1269542,
},
["Aperfeiçoamento \"Pulso Excentro-Mágico"] = {
1269543,
},
["Hipovelocidade X6000"] = {
1269556,
},
["Coletar Lumibrilho do Consórcio"] = {
1269559,
},
["Collect [DNT] [AUTOGEN] 12TR_Amani_Cooking_Skewer01.m2"] = {
1269564,
},
["Collect [DNT] [AUTOGEN] 12TR_Amani_Cooking_Skewer02.m2"] = {
1269566,
},
["Collect [DNT] [AUTOGEN] 12TR_Amani_Ritual_LoaShrine_Lynx01.m2"] = {
1269567,
},
["Collect [DNT] [AUTOGEN] 12TR_Amani_Ritual_LoaShrine_Eagle01.m2"] = {
1269569,
},
["Coletar Bigorna de Harandar"] = {
1269570,
},
["Coletar Narguilé Tazaveshi"] = {
1269571,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy01.m2"] = {
1269576,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy03.m2"] = {
1269578,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy06.m2"] = {
1269595,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy08.m2"] = {
1269598,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy10.m2"] = {
1269599,
},
["Coletar Estandarte Esfarrapado da Vanguarda"] = {
1269607,
},
["Escultura"] = {
1269612,
1269618,
1269620,
1269621,
1269622,
1306484,
1306485,
},
["Coletar Cadeira de Madeira Entalhada"] = {
1269615,
},
["Roofus"] = {
1269627,
},
["Coletar Galhardete Haranir"] = {
1269681,
},
["Coletar Proteção dos Shul'ka"] = {
1269683,
},
["Coletar Gramado da Grota do Bosque Nevoento"] = {
1269684,
},
["Coletar Trecho de Grama da Grota do Bosque Nevoento"] = {
1269685,
},
["Coletar Gramado do Marco do Fundador"] = {
1269686,
},
["Coletar Trecho de Grama do Marco do Fundador"] = {
1269687,
},
["Coletar Prensa de Vinho Robusta"] = {
1269689,
},
["Coletar Barricada do Brigão"] = {
1269690,
},
["Coletar Braseiro Místico do Umbromestre"] = {
1269691,
},
["Coletar Espiral de Corda Retorcida"] = {
1269693,
},
["Coletar Rede de Pesca de Vento Cortante"] = {
1269694,
},
["Collect [DNT] [AUTOGEN] 12PH_Leg_12BE_BloodElf_Structure_Statue02.M2 - DUPLICATE do not use"] = {
1269695,
},
["Coletar Estante de Livros Imponente Magnífica"] = {
1269696,
},
["Collect [DNT] [AUTOGEN] 12PH_Leg_12BE_BloodElf_Decor_DraperySet01_Small.M2"] = {
1269697,
},
["Coletar Flor d'Alvorada Pendente"] = {
1269698,
},
["Coletar Réplica de Proteção de Wey'nan"] = {
1269699,
},
["Coletar Cama Reclinada Haranir"] = {
1269700,
},
["Coletar Lâmpada Florescente de Harandar"] = {
1269701,
},
["[DNT] [AUTOGEN] Collect 11WE_WildElves_Lighting_Campfire01_off.m2 - DO NOT USE - no off lights"] = {
1269702,
},
["Coletar Réplica da Raiz do Mundo"] = {
1269703,
},
["Coletar Poste de Luz de Raiz"] = {
1269704,
},
["Coletar Barril de Energia do Consórcio"] = {
1269705,
},
["Coletar Barril de Energia do Consórcio Vazio"] = {
1269706,
},
["Coletar Coletor de Energia do Consórcio"] = {
1269708,
},
["Coletar Caixote de Energia do Consórcio"] = {
1269709,
},
["Coletar Caixote de Energia do Consórcio Vazio"] = {
1269710,
},
["Coletar Estandarte de Energia do Consórcio"] = {
1269711,
},
["Coletar Poste de Luz Ren'dorei"] = {
1269712,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_Cup02.m2"] = {
1269713,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_Cup03.m2"] = {
1269714,
},
["Coletar Leão de Pelúcia Estimado"] = {
1269715,
},
["Coletar Lobo de Pelúcia Estimado"] = {
1269716,
},
["Luma"] = {
1269889,
},
["Tábua Apodrecida"] = {
1269898,
},
["Coletar Arandela de Claravina de Harandar"] = {
1269938,
},
["Coletar Poste de Luz de Claravina de Harandar"] = {
1269943,
},
["Coletar Lanterna de Claravina de Harandar"] = {
1269944,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_11WE_WildElves_Special_Mural05.M2"] = {
1269948,
},
["Coletar Cavalete de Armas de Luaprata"] = {
1269951,
},
["Coletar Passadeira de Luaprata Carmesim"] = {
1269953,
},
["Coletar Tapete de Canto Eterno Ameixa"] = {
1269956,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Decor_PlanterFloating01.m2"] = {
1269959,
},
["Coletar Tigela de Canto Eterno Dourada"] = {
1269963,
},
["Coletar Almofada Confortável do Andarilho"] = {
1269964,
},
["Pincel do Criador de Mitos"] = {
1269965,
},
["Coletar Guarda-roupa de Lumineira Dourado"] = {
1269968,
},
["Coletar Drapeado Azul-celeste e Dourado"] = {
1269974,
},
["Coletar Canteiro Flutuante Delicado"] = {
1269989,
},
["Coletar Espelho de Vidro Ensolarado"] = {
1270008,
},
["Indumentária: Armadura de Tecido do Aspirante Galáctico"] = {
1270075,
},
["Indumentária: Armadura de Couro do Aspirante Galáctico"] = {
1270090,
},
["Indumentária: Armadura de Malha do Aspirante Galáctico"] = {
1270091,
},
["Indumentária: Armadura de Placa do Aspirante Galáctico"] = {
1270092,
},
["Arsenal: Armas do Aspirante Galáctico"] = {
1270100,
},
["Indumentária: Armadura de Tecido do Fomentador da Guerra Galáctico"] = {
1270109,
},
["Indumentária: Armadura de Couro do Fomentador da Guerra Galáctico"] = {
1270110,
},
["Indumentária: Armadura de Malha do Fomentador da Guerra Galáctico"] = {
1270111,
},
["Indumentária: Armadura de Placa do Fomentador da Guerra Galáctico"] = {
1270112,
},
["Arsenal: Armas do Fomentador da Guerra Galáctico"] = {
1270113,
},
["Coletar Mesa de Lumineira Grandiosa"] = {
1270129,
},
["Coletar Mesa de Lumineira Ornada"] = {
1270130,
},
["Coletar Estante de Livros do Magíster"] = {
1270131,
},
["Coletar Prateleiras de Badulaque de Luaprata"] = {
1270132,
},
["Coletar Prateleira de Pináculo Flutuante"] = {
1270133,
},
["Coletar Biblioteca Giratória Sin'dorei"] = {
1270134,
},
["Coletar Arquivo Giratório de Luaprata"] = {
1270135,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Gourd02.m2"] = {
1270136,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Structure_LargeTent01.m2"] = {
1270137,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Gourd03.m2"] = {
1270138,
},
["Coletar Mesa Longa Ilícita"] = {
1270139,
},
["Coletar Grrgol Fofinho Bege"] = {
1270140,
},
["Coletar Caixote Caotiélfico Robusto"] = {
1270141,
},
["Coletar Grrgol Fofinho Espuma Marinha"] = {
1270142,
},
["Coletar Grrgol Fofinho Açafrão"] = {
1270143,
},
["Coletar Grrgol Fofinho Sálvia"] = {
1270144,
},
["Fonte Enigmática"] = {
1270149,
},
["Manacélula Volátil Recauchutada"] = {
1270337,
},
["Coletar Árvore de Flor da Primavera"] = {
1270358,
},
["Coletar Lago com Árvore de Flor da Primavera"] = {
1270359,
},
["Coletar Grrgol Fofinho Lavanda"] = {
1270360,
},
["Coletar Grrgol Fofinho Rosa"] = {
1270361,
},
["Coletar Grrgol Fofinho Dourado"] = {
1270362,
},
["Coletar Grrgol Fofinho Verde-limão"] = {
1270363,
},
["Coletar Grrgol Fofinho Laranja"] = {
1270364,
},
["Coletar Grrgol Fofinho Cerúleo"] = {
1270365,
},
["Coletar Grrgol Fofinho Azul-aliança"] = {
1270366,
},
["Coletar Grrgol Fofinho Vermelho-horda"] = {
1270367,
},
["Coletar Grrgol Fofinho Roxo"] = {
1270368,
},
["Coletar Grrgol Fofinho Verde"] = {
1270369,
},
["Coletar Grrgol Fofinho Vermelho"] = {
1270370,
},
["Coletar Grrgol Fofinho Azul"] = {
1270372,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack11.M2"] = {
1270373,
},
["Coletar Caldeirão Haranir Borbulhante"] = {
1270377,
},
["Coletar Caixote de Armazenamento Amani"] = {
1270378,
},
["Coletar Caixote de Vime Amani"] = {
1270380,
},
["Coletar Cesta Amani Simples"] = {
1270381,
},
["Collect [DNT] [AUTOGEN] 12TR_Amani_Storage_Basket02.m2"] = {
1270382,
},
["Coletar Cesta Amani Amarrada com Corda"] = {
1270383,
},
["Coletar Cesta de Oferenda Amani Rasgada"] = {
1270384,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Cooking_Ladle01.m2"] = {
1270385,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Structure_Statue03.M2"] = {
1270386,
},
["Coletar Garrafa Arrolhada de Mistério Líquido"] = {
1270445,
},
["Traje de Murloc Sobressalente"] = {
1270517,
},
["Colcha Voadora Confortável Fofinha"] = {
1270520,
},
["Colcha Voadora Confortável Zangadinha"] = {
1270521,
},
["Colcha Voadora de Bel'ameth Confortável"] = {
1270522,
},
["Colcha Voadora de Luaprata Confortável"] = {
1270523,
},
["Willie"] = {
1270553,
},
["Abraço dos Naaru"] = {
1270583,
},
["Collect [DNT] [AUTOGEN] 12TR_Amani_Storage_Basket06.m2"] = {
1270624,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_Weaponrack01.m2"] = {
1270625,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_WeaponrackEmpty01.m2"] = {
1270626,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Structure_Statue04.M2"] = {
1270627,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Structure_LargeTent02.m2"] = {
1270628,
},
["Coletar Baú Caotiélfico Robusto"] = {
1270629,
},
["Desviador de Transbordamento"] = {
1270634,
},
["Indumentária: Induto do Alastrante"] = {
1270653,
},
["Indumentária: Estilo do Ossífero"] = {
1270664,
},
["Indumentária: Roupa de Arqueomusgo"] = {
1270669,
},
["Indumentária: Armadura de Espinhos Indômita"] = {
1270670,
},
["Arsenal: Armamento da Raizilândia"] = {
1270671,
},
["Cloroceronte Vivaz"] = {
1270673,
},
["Cloroceronte Vívido"] = {
1270675,
},
["Coletar Telha do Telhador de Vento Cortante"] = {
1270683,
},
["Coletar Pilha de Telhas do Telhador de Vento Cortante"] = {
1270684,
},
["Coletar Monte de Feno Minúsculo"] = {
1270685,
},
["Coletar Guindaste de Construção de Vento Cortante"] = {
1270686,
},
["Coletar Bigorna Amani"] = {
1270720,
},
["Coletar Bancada do Mestre Forjador Amani"] = {
1270721,
1306490,
},
["Abrindo Tesouro do Viveiro"] = {
1270733,
},
["Coleira Sagrada"] = {
1270734,
},
["Coletar Forja Amani"] = {
1270747,
},
["Coletar Caveira de Ritual Amani Incrustada de Esmeraldas"] = {
1270748,
},
["Coletar Crânio de Bagata Redimensionadora de Trambik"] = {
1270749,
},
["Coletar Espelho Artesanal Purificado"] = {
1270751,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_WallLamp01.m2"] = {
1270752,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Table_Bar_Small01.m2"] = {
1270753,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Gazebo02.M2"] = {
1270754,
},
["Coletar Tapete da Mascote Querida"] = {
1270755,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Sconce01.M2"] = {
1270756,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Window_Interior01.M2"] = {
1270757,
},
["Coletar Treliça de Madeira Robusta Pequena"] = {
1270758,
},
["Amarra-joias Radiante"] = {
1270804,
},
["Pedra de Regresso do Rapinante"] = {
1270814,
},
["Coletar Cômodo Circular Diurno"] = {
1290139,
},
["Emissor de Emoções V7"] = {
1270879,
},
["Pacotão de Brasões Aurorais do Aventureiro"] = {
1270905,
},
["Algibeira Venerável de Brasões Aurorais do Veterano"] = {
1270910,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_Rug03.m2"] = {
1270925,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_Rug04.m2"] = {
1270926,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Bonfire01.m2"] = {
1270927,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Candle01.m2"] = {
1270928,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Torch01.m2"] = {
1270929,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_Rock01.m2"] = {
1270930,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_Rock02.m2"] = {
1270931,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_Rock03.m2"] = {
1270932,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_Rug05.m2"] = {
1270933,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Bonfire02.m2"] = {
1270934,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Torch02.m2"] = {
1270935,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Torch03.m2"] = {
1270936,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Bonfire01_Unlit.M2"] = {
1270937,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Bonfire02_Unlit.M2"] = {
1270938,
},
["Coletar Baú Fúngico"] = {
1271024,
},
["Coletar Cofre Abundante do Imersor"] = {
1271025,
},
["Coletar Tabernáculo do Crepúsculo"] = {
1271026,
},
["Coletar Placa de Loja de Alquimia de Midnight"] = {
1271028,
},
["Coletar Placa de Loja de Ferraria de Midnight"] = {
1271029,
},
["Coletar Placa de Loja de Culinária de Midnight"] = {
1271030,
},
["Coletar Placa de Loja de Encantamento de Midnight"] = {
1271031,
},
["Coletar Placa de Loja de Engenharia de Midnight"] = {
1271032,
},
["Coletar Placa de Loja de Pescaria de Midnight"] = {
1271033,
},
["Coletar Placa de Loja de Herborismo de Midnight"] = {
1271034,
},
["Coletar Placa de Loja de Escrivania de Midnight"] = {
1271035,
},
["Coletar Placa de Loja de Joalheria de Midnight"] = {
1271036,
},
["Coletar Placa de Loja de Couraria de Midnight"] = {
1271037,
},
["Coletar Espólios do Guarda-núcleo"] = {
1271038,
},
["Coletar Relicário Enraizado"] = {
1271039,
},
["Corrente de Sonicaos Eterna"] = {
1271211,
},
["Coletar Tapete Cenariano Arredondado"] = {
1271214,
},
["Indumentária: Armadura de Cavaleiro da Morte do Gladiador Galáctico"] = {
1271215,
},
["Indumentária: Armadura de Caçador de Demônios do Gladiador Galáctico"] = {
1271216,
},
["Indumentária: Armadura de Druida do Gladiador Galáctico"] = {
1271217,
},
["Indumentária: Armadura de Conjurante do Gladiador Galáctico"] = {
1271218,
},
["Indumentária: Armadura de Caçador do Gladiador Galáctico"] = {
1271220,
},
["Coletar Capacho de Pedra Domiciliar"] = {
1271224,
},
["Indumentária: Armadura de Mago do Gladiador Galáctico"] = {
1271227,
},
["Indumentária: Armadura de Monge do Gladiador Galáctico"] = {
1271230,
},
["Indumentária: Armadura de Paladino do Gladiador Galáctico"] = {
1271232,
},
["Indumentária: Armadura de Sacerdote do Gladiador Galáctico"] = {
1271235,
},
["Indumentária: Armadura de Ladino do Gladiador Galáctico"] = {
1271239,
},
["Indumentária: Armadura de Xamã do Gladiador Galáctico"] = {
1271241,
},
["Indumentária: Armadura de Bruxo do Gladiador Galáctico"] = {
1271243,
},
["Indumentária: Armadura de Guerreiro do Gladiador Galáctico"] = {
1271244,
},
["Arsenal: Armas do Gladiador Galáctico"] = {
1271245,
},
["Indumentária: Armadura de Cavaleiro da Morte do Gladiador Galáctico de Elite"] = {
1271246,
},
["Indumentária: Armadura de Caçador de Demônios do Gladiador Galáctico de Elite"] = {
1271247,
},
["Indumentária: Armadura de Druida do Gladiador Galáctico de Elite"] = {
1271248,
},
["Indumentária: Armadura de Conjurante do Gladiador Galáctico de Elite"] = {
1271249,
},
["Indumentária: Armadura de Caçador do Gladiador Galáctico de Elite"] = {
1271250,
},
["Indumentária: Armadura de Mago do Gladiador Galáctico de Elite"] = {
1271251,
},
["Indumentária: Armadura de Monge do Gladiador Galáctico de Elite"] = {
1271252,
},
["Indumentária: Armadura de Paladino do Gladiador Galáctico de Elite"] = {
1271253,
},
["Indumentária: Armadura de Sacerdote do Gladiador Galáctico de Elite"] = {
1271254,
},
["Indumentária: Armadura de Ladino do Gladiador Galáctico de Elite"] = {
1271255,
},
["Indumentária: Armadura de Xamã do Gladiador Galáctico de Elite"] = {
1271256,
},
["Indumentária: Armadura de Bruxo do Gladiador Galáctico de Elite"] = {
1271257,
},
["Indumentária: Armadura de Guerreiro do Gladiador Galáctico de Elite"] = {
1271258,
},
["Arsenal: Armas do Gladiador Galáctico de Elite"] = {
1271259,
},
["Coletar Cofre Kaldorei Ancestral"] = {
1271268,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Cooking_Food01.m2"] = {
1271269,
},
["Coletar Placa de Loja de Mineração de Midnight"] = {
1271270,
},
["Coletar Placa de Loja de Esfolamento de Midnight"] = {
1271271,
},
["Coletar Placa de Loja de Alfaiataria de Midnight"] = {
1271272,
},
["Coletar Caixa-forte Amani"] = {
1271273,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Cooking_Food02.m2"] = {
1271274,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Cooking_Food03.m2"] = {
1271275,
},
["Coletar Tábua de Defumados de Harandar"] = {
1271276,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_WoodenSpike01.m2"] = {
1271278,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_WoodenSpike02.m2"] = {
1271279,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Gourd04.m2"] = {
1271281,
},
["Heranças de Atal'Aman"] = {
1271291,
},
["Coletar Ovo de Fênix Abençoado"] = {
1271354,
},
["Sinalizador Abundante"] = {
1271425,
},
["Coletar Mapa de Planejamento de Batalha dos Chagamedo"] = {
1271486,
},
["Coletar Travesseiro Haranir Firme"] = {
1271488,
},
["Coletar Travesseiro de Couro Haranir Macio"] = {
1271489,
},
["Coletar Cobertor Haranir Quente"] = {
1271490,
},
["Coletar Cogufenda Iridescente Fantasmagórico"] = {
1271491,
},
["Collect [DNT] [AUTOGEN] 12ESW_Main_Topiary_CubeYellow_B02.m2"] = {
1271492,
},
["Coletar Jarro de Armazenamento Sin'dorei"] = {
1271493,
},
["Coletar Banquinho de Xilogravura"] = {
1271494,
},
["Collect [DNT] [AUTOGEN] 12TR_Amani_Crafting_ToolRack01.m2"] = {
1271495,
},
["Coletar Espeto de Cozinha do Mergulhador das Profundezas"] = {
1271496,
},
["Coletar Rede da Floresta de Zul'Aman"] = {
1271497,
},
["Coletar Barricada Marcada pelo Caos Galáctica"] = {
1271498,
},
["Coletar Prateleira de Zul'Aman de Três Andares"] = {
1271499,
},
["Coletar Moldura de Troféu Amani"] = {
1271500,
},
["Coletar Troféu de Caça Amani de Parede"] = {
1271501,
},
["Coletar Apoio de Armamento de Zul'Aman"] = {
1271502,
},
["Coletar Forja Florescente"] = {
1271503,
},
["Coletar Chamado de On'ohia"] = {
1271504,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Defense_Bow01.m2"] = {
1271505,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Defense_Quiver01.m2"] = {
1271506,
},
["Coletar Flecha Sibilante Haranir"] = {
1271507,
},
["Collect [DNT] [AUTOGEN] 12ESW_main_tree_cypressRed_a02.m2"] = {
1271508,
},
["Coletar Poste de Vigília Dourado"] = {
1271509,
},
["Coletar Lanterna de Chamas Santificadas"] = {
1271510,
},
["Coletar Monte de Musgo de Floraluz"] = {
1271512,
},
["Coletar Comedouro de Pássaros Rutaani"] = {
1271515,
},
["Coletar Fonte de Pássaros Rutaani"] = {
1271516,
},
["Coletar Poleiro de Pássaros Rutaani"] = {
1271517,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Ritual_Tome_Bloodknight01_Open.m2"] = {
1271518,
},
["Coletar Totem Ritualístico Amani"] = {
1271519,
},
["Falcão-agulha Vil"] = {
1271549,
},
["Coletar Telhado Durotar de Casa de Cachorro Marauvilhosa"] = {
1271555,
},
["Coletar Telhado Canto Eterno de Casa de Cachorro Marauvilhosa"] = {
1271556,
},
["Coletar Telhado Umbravale de Casa de Cachorro Marauvilhosa"] = {
1271558,
},
["Coletar Baú de Gelo Portátil Resistente"] = {
1271559,
},
["Coletar Garrafa Arrolhada Alta de Mistério Líquido"] = {
1271560,
},
["Coletar Garrafa Arrolhada Baixa de Mistério Líquido"] = {
1271561,
},
["Coletar Presente de Guilnéas Preservado"] = {
1271562,
},
["Coletar Gaiola de Azulão Dourada"] = {
1271563,
},
["Coletar Tabela e Aro de Basquete"] = {
1271564,
},
["Chapéu-rubro Lunático"] = {
1271680,
},
["Moreia de Mana Desvinculada"] = {
1271698,
},
["Coletar Mesa de Jantar Amani"] = {
1271716,
},
["Coletar Braseiro Pendente Amani"] = {
1271717,
},
["Coletar Tocha de Viajor Amani"] = {
1271718,
},
["Coletar Altar Ritualístico Amani"] = {
1271719,
},
["Coletar Incensório Amani"] = {
1271720,
},
["Coletar Tambor de Guerra Amani"] = {
1271721,
},
["Coletar Semblante de Pedra Amani Colossal"] = {
1271722,
},
["Coletar Braseiro da Luz Caótica"] = {
1271723,
},
["Coletar Boneco de Treinamento do Caos Cósmico"] = {
1271724,
},
["Coletar Painel de Controle Domanaar"] = {
1271726,
},
["Coletar Cristal de Evocação do Caos Cósmico"] = {
1271727,
},
["Coletar Barril Cósmico"] = {
1271728,
},
["Coletar Caixote do Caos Cósmico"] = {
1271730,
},
["Coletar Baú do Caos Cósmico"] = {
1271731,
},
["Coletar Orbe Gravitacional do Caos Cósmico"] = {
1271732,
},
["Coletar Orbe do Caos Cósmico"] = {
1271733,
},
["Coletar Orbe do Comandante Galáctico"] = {
1271734,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack12.M2"] = {
1271735,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_Plate01.m2"] = {
1271736,
},
["Coletar Riquixá Laqueado do Kun-Lai"] = {
1271782,
},
["Coletar Ídolo Entalhado de Akil'zon, Loa da Vitória"] = {
1271784,
},
["Coletar Estandarte Cósmico Ornado"] = {
1271785,
},
["Coletar Banheira Élfica Elegante"] = {
1271786,
},
["Coletar Banheira Élfica Elegante Vazia"] = {
1271787,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Sofa_Medium01.m2"] = {
1271791,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_TableLight02.M2"] = {
1271792,
},
["Coletar Divisória Pandarênica Dourada"] = {
1271810,
},
["Razeshi C."] = {
1271843,
},
["Laresporo do Micomante"] = {
1299014,
},
["Coletar Visor Zapmaster 3000"] = {
1271900,
},
["Toque Santificado"] = {
1271918,
},
["Coletar Capacho Naturalmente Elegante"] = {
1271935,
},
["Coletar Vaso e Flores Adornados com Simplicidade"] = {
1271936,
},
["Vitória Dominante"] = {
1271973,
},
["Evocar Comerciante de Imersão"] = {
1271978,
},
["Voldy"] = {
1271988,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_Worgen_Bench_02.M2"] = {
1272039,
},
["Coletar Caixa de Correio do Totem do Trovão"] = {
1272040,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7NE_Nightelf_Chair03.M2"] = {
1272041,
},
["Coletar Tapeçaria Amani Cerúlea"] = {
1272042,
},
["Coletar Tapeçaria Amani Verde-vinha"] = {
1272043,
},
["Coletar Tapeçaria Amani Couro-do-solo"] = {
1272044,
},
["Coletar Tocha Caotiélfica"] = {
1272045,
},
["Coletar Fogueira de Acampamento do Caos Cósmico"] = {
1272046,
},
["Coletar Tapeçaria Amani Azul"] = {
1272047,
},
["Coletar Tapeçaria Amani Verde"] = {
1272048,
},
["Coletar Tapeçaria Amani Marrom"] = {
1272049,
},
["Collect [DNT] [AUTOGEN] 12VDL_Arid_Tendril_Top_B01.m2"] = {
1272050,
},
["Collect [DNT] [AUTOGEN] 12VDL_Main_Plant_JellyPod_B02.m2"] = {
1272051,
},
["Collect [DNT] [AUTOGEN] 12VDL_Arid_Plant_GlowShrub_A03.m2"] = {
1272052,
},
["Collect [DNT] [AUTOGEN] 12VDL_Arid_Plant_VoidFingers_B01.m2"] = {
1272053,
},
["Coletar Cela de Detenção Vinculada ao Caos"] = {
1272054,
},
["Coletar Gorja do Caos Entrópico"] = {
1272055,
},
["Coletar Caixote de Armazenamento Domanaar Aberto"] = {
1272056,
},
["Coletar Caixote de Armazenamento Domanaar Reforçado"] = {
1272057,
},
["Collect [DNT] [AUTOGEN] 12XP_Generic_BearTotem_Ice01.m2"] = {
1272058,
},
["Collect [DNT] [AUTOGEN] 12XP_Generic_ElementalFloatingRocks01.m2"] = {
1272059,
},
["Coletar Cristal de Tormento do Imperador"] = {
1272060,
},
["Coletar Ovo de Trígora Voltaica"] = {
1272061,
},
["Coletar Engenho Ritual da Hoste Devoradora"] = {
1272063,
},
["Coletar Barricada Caotiélfica Robusta"] = {
1272087,
},
["Coletar Barril Caotiélfico"] = {
1272088,
},
["Collect [DNT] [AUTOGEN] 12VE_VoidElf_Special_SingularityAnchor01_Base01.m2"] = {
1272089,
},
["Collect [DNT] [AUTOGEN] 12VE_VoidElf_Special_SingularityAnchor01_Bomb01.m2"] = {
1272090,
},
["Crisol das Energias Erráticas"] = {
1272091,
},
["Dádiva da Velocidade"] = {
1272148,
1279743,
1279747,
},
["Bolsa de Silte de Luz Caótica do Imersor"] = {
1272164,
},
["Filhote Brasalado"] = {
1272165,
},
["Coletar Banco de Ardósia Amani"] = {
1272177,
},
["Bandeira da Vitória Galáctica"] = {
1272178,
},
["Coletar Cavalete de Armas Caotiélfico"] = {
1272186,
},
["Coletar Baú Caotiélfico Robusto Aberto"] = {
1272187,
},
["Collect [DNT] [AUTOGEN] 12VE_VoidElf_Storage_Crate04.m2"] = {
1272190,
},
["Coletar Algibeira do Viajante Cósmico"] = {
1272191,
},
["Coletar Tenda Pináculo Ren'dorei"] = {
1272192,
},
["Collect [DNT] [AUTOGEN] 12VE_VoidElf_Structure_Tent02.m2"] = {
1272193,
},
["Segurando Foguetinho"] = {
1280563,
},
["Sangrangustiar"] = {
1272270,
},
["Bênção da Potência"] = {
1272321,
},
["Ritual Cósmico"] = {
1272307,
},
["Bênção do Zelo"] = {
1272350,
},
["Coletar Portão dos Esgotos de Dalaran"] = {
1272373,
},
["Coletar Tapete de Escaravelho Enrolado"] = {
1272374,
},
["Coletar Estandarte com Anéis do Aspirante"] = {
1272375,
},
["Coletar Prateleira de Parede de Valdrakken"] = {
1272377,
},
["Coletar Grrgol Fofinho Verde-mar"] = {
1272391,
},
["Coletar Grrgol Fofinho Castanho"] = {
1272392,
},
["Coletar Grrgol Fofinho Linhaça"] = {
1272393,
},
["Coletar Grrgol Fofinho Sanguíneo"] = {
1272394,
},
["Coletar Grrgol Fofinho Chiclete"] = {
1272396,
},
["Coletar Grrgol Fofinho Violeta"] = {
1272397,
},
["Coletar Grrgol Fofinho Verde-oliva"] = {
1272398,
},
["Coletar Grrgol Fofinho Ameixa"] = {
1272399,
},
["Coletar Grrgol Fofinho Tangerina"] = {
1272400,
},
["Coletar Grrgol Fofinho Safira"] = {
1272401,
},
["Coletar Grrgol Fofinho Trevo"] = {
1272402,
},
["Coletar Grrgol Fofinho Pêssego"] = {
1272403,
},
["Coletar Janela do Jardim Verdejante"] = {
1272404,
},
["Couraça de Ultradon"] = {
1272460,
},
["Sinalização de Pacote Interdimensional"] = {
1272463,
},
["Sino Cósmico"] = {
1272482,
},
["Coletar Ampola Sin'dorei Esmaltada"] = {
1272499,
},
["Coletar Tocha do Concílio das Sombras"] = {
1272500,
},
["Coletar Engrenagem Multifunção Redimensionável"] = {
1272501,
},
["Coletar Geringonça de Defesa Domiciliar"] = {
1272502,
},
["Coletar Sacola de Estrangulalga"] = {
1272504,
},
["Coletar Arandela Solar de Dalaran"] = {
1272505,
},
["Coletar Parede de Trens Alegre de Fazquebrinca"] = {
1272506,
},
["Coletar Sela Sobressalente Guilneana"] = {
1272507,
},
["Coletar Estandarte Coração da Floresta"] = {
1272509,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_PA_innBench_01.M2"] = {
1272510,
},
["Coletar Berço Ígneo de Zul'Aman"] = {
1272511,
},
["Coletar Braseiro de Tumba Bagateado"] = {
1272512,
},
["Coletar Bagata de Proteção Amani"] = {
1272513,
},
["Coletar Canoa de Pesca Amani"] = {
1272514,
},
["Coletar Remo Amani Desgastado"] = {
1272515,
},
["Coletar Saco de Dormir Caotiélfico"] = {
1272516,
},
["Coletar Mostruário de Badulaques Auspicioso"] = {
1272517,
},
["Coletar Escrivaninha do Mestre Escriba Auspiciosa"] = {
1272518,
},
["Coletar Árvore da Fortuna Auspiciosa"] = {
1272519,
},
["Coletar Lanterna de Carpa Dourada Auspiciosa"] = {
1272520,
},
["Coletar Leão Imperial Auspicioso"] = {
1272521,
},
["Brannovisão 3000"] = {
1272576,
},
["Agitador de Angústia de Astalor"] = {
1272690,
1272693,
},
["Provações do Caçador de Florafauna"] = {
1272785,
},
["Coletar Mistura do Alquimista Arakkoano"] = {
1272805,
},
["Coletar Garrafa do Alquimista Arakkoano"] = {
1272806,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7NE_Druid_StoneRune01.M2"] = {
1272808,
},
["Medusa"] = {
1272858,
},
["Coletar Mesa Subterrânea Decorada"] = {
1272869,
},
["Coletar Barraca de Trocas de Argília"] = {
1272870,
},
["Coletar Tigela de Argília de Cerâmica"] = {
1272871,
},
["Coletar Velas Zaralek"] = {
1272872,
},
["Coletar Arco de Argília"] = {
1272873,
},
["Coletar Jarra Farim Pegajosa"] = {
1272874,
},
["Coletar Carrinho de Caracol Zaralek"] = {
1272875,
},
["Coletar Incenso de Cheiro Forte"] = {
1272876,
},
["Coletar Mesa Subterrânea Pouco Decorada"] = {
1272877,
},
["Coletar Panela Circular de Argília"] = {
1272878,
},
["Coletar Balde de Kilnmestre"] = {
1272879,
},
["Flor-do-meridiano Telúrica"] = {
1272939,
},
["Coletar Jogo de Tabuleiro \"Hol'da\""] = {
1273056,
},
["Medalhão de Lince da Sorte"] = {
1273106,
},
["Indumentária: Vestimenta Carmesim do Cortesão"] = {
1273109,
},
["Kai"] = {
1273131,
},
["Coletar Portal de Deslocamento Desativado do Consórcio"] = {
1273136,
},
["Coletar Grude Farim Substancial"] = {
1273137,
},
["Coletar Pedestal com Braseiro de Zul'Aman"] = {
1273138,
},
["Collect [DNT] [AUTOGEN] 12DU_MaisaraHills_Ritual_EncounterAltar01.M2"] = {
1273139,
},
["Partícula de Sol Rebrilhante"] = {
1273357,
},
["Pedra de Regresso do Guarda-núcleo"] = {
1273401,
},
["Coletar Estátua do Orgulho dos Andarilhos"] = {
1274824,
},
["Coletar Holojunção Draenei"] = {
1275561,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_WaterWell01.M2"] = {
1275562,
},
["[DNT] Generic - Update Interaction"] = {
1275652,
},
["Arsenal: Lâmina Crepuscular"] = {
1275718,
},
["Coletar Toldo Amani Fortificado"] = {
1275754,
},
["Coletar Grrgol Fofinho Tomate"] = {
1275763,
},
["Coletar Grrgol Fofinho Limão"] = {
1275764,
},
["Coletar Grrgol Fofinho Algodão-doce"] = {
1275765,
},
["Coletar Grrgol Fofinho Menta"] = {
1275766,
},
["Coletar Grrgol Fofinho Magenta"] = {
1275767,
},
["Coletar Grrgol Fofinho Poente"] = {
1275768,
},
["Coletar Grrgol Fofinho Malva"] = {
1275769,
},
["Coletar Grrgol Fofinho Pérola"] = {
1275771,
},
["Coletar Grrgol Fofinho Carvão"] = {
1275773,
},
["Coletar Grrgol Fofinho Ônix"] = {
1275774,
},
["Coletar Grrgol Fofinho Brilhante"] = {
1275775,
},
["Coletar Grrgol Fofinho Junípero"] = {
1275776,
},
["Indumentária: Vestimenta Viridiana do Cortesão"] = {
1275879,
},
["Indumentária: Vestimenta Lazúli do Cortesão"] = {
1275881,
},
["Indumentária: Vestimenta Umbrática do Cortesão"] = {
1275882,
},
["Indumentária: Vestimenta Luzente do Cortesão"] = {
1275883,
},
["Indumentária: Farpela Carmesim do Áugure"] = {
1275884,
},
["Indumentária: Farpela Viridiana do Áugure"] = {
1275892,
},
["Indumentária: Farpela Lazúli do Áugure"] = {
1275893,
},
["Indumentária: Farpela Umbrática do Áugure"] = {
1275894,
},
["Indumentária: Farpela Luzente do Áugure"] = {
1275896,
},
["Bigorna de Luaprata Dourada"] = {
1276108,
},
["Cabide de Luaprata Ornamental"] = {
1276109,
},
["Cabide de Luaprata Dourado"] = {
1276110,
},
["Bigorna Ren'dorei"] = {
1276111,
},
["Martelo de Criação Magistral"] = {
1276112,
},
["Coletar Solo de Argília"] = {
1276120,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Decor_DraperySet05.m2"] = {
1276124,
},
["Coletar Grrgol Fofinho Manjericão"] = {
1276128,
},
["Coletar Grrgol Fofinho Caótico"] = {
1276129,
},
["Coletar Grrgol Fofinho Vil"] = {
1276130,
},
["Coletar Grrgol Fofinho Espectral"] = {
1276131,
},
["Coletar Grrgol Fofinho Esmeralda"] = {
1276132,
},
["Coletar Grrgol Fofinho Metálico"] = {
1276133,
},
["Coletar Grrgol Fofinho Verdejante"] = {
1276134,
},
["Coletar Grrgol Fofinho Cobalto"] = {
1276135,
},
["Coletar Grrgol Fofinho Verde-água"] = {
1276136,
},
["Coletar Grrgol Fofinho Ocre"] = {
1276137,
},
["Coletar Alpondra de Flor da Primavera"] = {
1276140,
},
["Coletar Divisória de Flor da Primavera"] = {
1276141,
},
["Coletar Dupla de Alpondras de Flor da Primavera"] = {
1276142,
},
["Coletar Trio de Alpondras de Flor da Primavera"] = {
1276143,
},
["Coletar Coleção de Alpondra de Flor da Primavera"] = {
1276144,
},
["Combinar as Peças"] = {
1276160,
},
["Princesa do Sangue Derramado"] = {
1276430,
},
["Coletar Estátua da Glória dos Andarilhos"] = {
1276489,
},
["Coletar Mesa de Armazenamento Elegante"] = {
1276634,
},
["Coletar Tina de Banho Élfica Elegante"] = {
1276636,
},
["Anu'shalla, Guia das Sombras"] = {
1276650,
},
["Fibra de Agonia Viva"] = {
1276678,
},
["Coletar Efígie de Magíster do Rapinante"] = {
1276749,
},
["Coletar Efígie de Faz-tudo do Rapinante"] = {
1276751,
},
["Coletar Efígie Etérea do Rapinante"] = {
1276753,
},
["Coletar Efígie de Rachador do Rapinante"] = {
1276754,
},
["Coletar Efígie de Amani do Rapinante"] = {
1276755,
},
["Coletar Efígie de Rutaani do Rapinante"] = {
1276756,
},
["Coletar Efígie de Vindicante do Rapinante"] = {
1276757,
},
["Coletar Efígie de Cônsul do Rapinante"] = {
1276758,
},
["Coletar Efígie de Executor do Rapinante"] = {
1276760,
},
["Coletar Efígie de Cavaleiro Errante do Rapinante"] = {
1276761,
},
["Coletar Efígie Perversa do Rapinante"] = {
1276763,
},
["Coletar Efígie de Voz-dos-espinhos do Rapinante"] = {
1276765,
},
["Coletar Efígie de Crepúsculo do Rapinante"] = {
1276766,
},
["Coletar Busto de Magíster do Rapinante"] = {
1276768,
},
["Coletar Busto de Faz-tudo do Rapinante"] = {
1276769,
},
["Coletar Busto Etéreo do Rapinante"] = {
1276772,
},
["Coletar Busto de Rachador do Rapinante"] = {
1276773,
},
["Coletar Busto de Amani do Rapinante"] = {
1276774,
},
["Coletar Busto de Rutaani do Rapinante"] = {
1276775,
},
["Coletar Busto de Vindicante do Rapinante"] = {
1276776,
},
["Coletar Busto de Cônsul do Rapinante"] = {
1276777,
},
["Coletar Busto de Executor do Rapinante"] = {
1276778,
},
["Coletar Busto de Cavaleiro Errante do Rapinante"] = {
1276779,
},
["Coletar Busto Perverso do Rapinante"] = {
1276780,
},
["Coletar Busto de Voz-dos-espinhos do Rapinante"] = {
1276783,
},
["Coletar Busto de Crepúsculo do Rapinante"] = {
1276785,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Crafting_Tongs01.m2"] = {
1276786,
},
["Rede de Baixio"] = {
1277090,
},
["Rede com Fios Triplos"] = {
1277091,
},
["Abrir o Tesouro"] = {
1277169,
},
["Coletar Cama com Dossel Haranir"] = {
1277171,
},
["Coletar Cerca de Vinhas Fungoriana"] = {
1277172,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Navigation_Fence02.m2"] = {
1277173,
},
["Coletar Pedestal do Rapinante"] = {
1277174,
},
["Coletar Pedestal do Rapinante Ornado"] = {
1277175,
},
["Coletar Efígie Ren'dorei do Rapinante"] = {
1277176,
},
["Coletar Efígie de Andarilho do Rapinante"] = {
1277177,
},
["Coletar Busto de Ren'dorei do Rapinante"] = {
1277178,
},
["Coletar Busto de Andarilho do Rapinante"] = {
1277179,
},
["Coleção de Xadrez de Santuário"] = {
1277191,
},
["Relocalizatron Instável de Gnomecan"] = {
1277282,
},
["Combinar Páginas de Sonetos"] = {
1277307,
},
["Coletar Lustre Taça de Vento Cortante com Suporte Elevado"] = {
1277392,
},
["Coletar Lustre Taça de Vento Cortante"] = {
1277393,
},
["Coletar Lustre Taça de Vento Cortante Pendente Baixo"] = {
1277394,
},
["Restaurando Páginas"] = {
1277423,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Furniture_Table01.m2"] = {
1277437,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Furniture_Table03.m2"] = {
1277439,
},
["Coletar Troféu Reluzente do Subjugador da Marcha em Quel'Danas"] = {
1277440,
},
["Coletar Troféu Reluzente do Subjugador da Fenda Onírica"] = {
1277441,
},
["Coletar Troféu Reluzente do Subjugador da Torre do Caos"] = {
1277442,
},
["Coletar Espreguiçadeira Estofada Elegante"] = {
1277650,
},
["[DNT] Looted Boar - Transform CDI"] = {
1277668,
},
["Coletar Conjunto de Chá de Flor da Primavera"] = {
1277669,
},
["Coletar Mesa de Flor da Primavera"] = {
1277670,
},
["Coletar Mesa Fúngica do Jardim Verdejante"] = {
1277671,
},
["Coletar Cadeira de Madeira Auspiciosa"] = {
1277672,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Barrel02.M2"] = {
1277673,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Barrel02_Open.M2"] = {
1277674,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Bench_Long01.M2"] = {
1277675,
},
["Canalizador do Éter"] = {
1277679,
},
["Com Certeza Não É Rocha"] = {
1277697,
},
["Chutando Lata"] = {
1277701,
},
["Pedra Ambígua"] = {
1277702,
},
["Tesouro de Outrem"] = {
1277705,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_LampPost01.m2"] = {
1277750,
},
["[DNT] [AUTOGEN] Collect - Anim doesn't play - Self-Pouring 590 Quel'Lithien Red"] = {
1277751,
},
["Coletar Gazebo de Luaprata Dourado"] = {
1277766,
},
["Coletar Sebe do Jardim Verdejante"] = {
1277810,
},
["Coletar Cachepot do Jardim Verdejante"] = {
1277811,
},
["Coletar Piquenique Fúngico do Jardim Verdejante"] = {
1277812,
},
["Coletar Lanterna de Flor da Primavera"] = {
1277813,
},
["Coletar Jardim da Tranquilidade de Flor da Primavera "] = {
1277814,
},
["Coletar Lagoa de Flor da Primavera"] = {
1277815,
},
["Coletar Dossel Enrosca-almas"] = {
1277817,
},
["Coletar Dossel de Couro de Cobra Plano"] = {
1277818,
1306508,
},
["Indumentária: Armadura Refinada do Rapinante"] = {
1277891,
},
["Indumentária: Armadura Elegante do Rapinante"] = {
1277892,
},
["Indumentária: Armadura Rústica do Rapinante"] = {
1277893,
},
["Indumentária: Armadura Polida do Rapinante"] = {
1277894,
},
["Coletar Lanterna de Taberna Pendente Curta"] = {
1277985,
},
["Coletar Conjunto de Jardim Grande dos Baixios da Presa Salina"] = {
1277986,
},
["Coletar Conjunto de Jardim Grande de Cacto de Vento Cortante"] = {
1277987,
},
["Coletar Conjunto de Jardim Grande de Floração de Vento Cortante"] = {
1277988,
},
["Coletar Conjunto de Jardim Grande de Abundância de Runa Totem"] = {
1277989,
},
["Coletar Conjunto de Jardim Grande do Planalto de Espiniescarpa"] = {
1277990,
},
["Coletar Conjunto de Jardim Grande dos Atoleiros Externos"] = {
1277991,
},
["Coletar Conjunto de Jardim Grande do Marco do Fundador"] = {
1277994,
},
["Coletar Conjunto de Jardim Grande da Grota do Bosque Nevoento"] = {
1277995,
},
["Coletar Conjunto de Jardim Grande dos Carvalhos Dourados"] = {
1277996,
},
["Coletar Conjunto de Jardim Grande da Serra Petrivéu"] = {
1277997,
},
["Coletar Caminho de Paralelepípedos de Granito - Canto"] = {
1277998,
},
["Coletar Caminho de Paralelepípedos de Granito - Arco"] = {
1277999,
},
["Coletar Lanterna de Taberna Pendente"] = {
1278013,
},
["Coletar Lanterna de Taberna Pendente Longa"] = {
1278014,
},
["Coletar Altar dos Shul'ka"] = {
1278045,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Crate02_Open.M2"] = {
1278050,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Rug03.M2"] = {
1278051,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_Zandalari_Mask_01.M2"] = {
1278082,
},
["Método de Viagem para a Abundância de Dundun"] = {
1278093,
},
["Arremessar Lanches Espectrais"] = {
1278220,
},
["Coletar Caminho Longo de Paralelepípedos de Granito"] = {
1278237,
},
["Coletar Caminho de Paralelepípedos de Granito"] = {
1278238,
},
["Coletar Troféu Rebrilhante do Subjugador da Marcha em Quel'Danas"] = {
1278755,
},
["Coletar Troféu Rebrilhante do Subjugador da Fenda Onírica"] = {
1278756,
},
["Coletar Troféu Rebrilhante do Subjugador da Torre do Caos"] = {
1278757,
},
["Indumentária: Vestimenta do Mergulhador das Profundezas"] = {
1278883,
},
["Indumentária: Traje Abundante"] = {
1278884,
},
["[PH] Hara'ti Set - Yellow"] = {
1278887,
},
["[PH] Hara'ti Set - Blue"] = {
1278888,
},
["Parada de Luaprata Substancial"] = {
1278895,
},
["Banquete Desabrochante Substancial"] = {
1278909,
},
["Mix de Quel'dorei Substancial"] = {
1278915,
},
["Comemoração de Harandar Substancial"] = {
1278929,
},
["[DNT] [AUTOGEN] Collect DR_DRAENEI_HOLORUNES02.M2 - Do not use - duplicate"] = {
1278996,
},
["Coletar Olho de Áquerus"] = {
1278997,
},
["Coletar Cavalete de Votiva do Crisol"] = {
1278998,
},
["Coletar Boneco de Treinamento Amani"] = {
1278999,
},
["Macacão de Alquimia Talassiano"] = {
1279123,
},
["Chapéu do Mestre-cuca Talassiano"] = {
1279124,
},
["Gorro do Encantador Talassiano"] = {
1279125,
},
["Capucho do Herborista Talassiano"] = {
1279128,
},
["Fios do Alfaiate Talassiano"] = {
1279129,
},
["[DNT] Hookshot"] = {
1279217,
},
["Coletar Fogão Élfico Ornado"] = {
1279319,
},
["Sentinela Forjada em Pedra"] = {
1279352,
},
["Coletar Lustre de Chamazul Amani"] = {
1279374,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Ritual_Tome02_Open.m2"] = {
1279375,
},
["Coletar Mesa Cósmica Ornada"] = {
1279376,
},
["Coletar Grelha de Fogueira de Acampamento de Vento Cortante"] = {
1279377,
},
["Coletar Fardo de Feno do Marco do Fundador"] = {
1279378,
},
["Coletar Lanterna à Luz de Vela de Ferro"] = {
1279396,
},
["Alimentar o Caos"] = {
1279511,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7NB_Nightborn_Fountain03.M2"] = {
1279660,
},
["Coletar Poço Élfico Elegante"] = {
1279661,
},
["Coletar Estábulo do Jardim Verdejante"] = {
1279662,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Candelabra01.m2"] = {
1279663,
},
["Coletar Vela Artesanal Purificada"] = {
1279664,
},
["[DNT] [AUTOGEN] Collect 12PH_Opulent_Chair_Dining_Small01.M2"] = {
1279665,
},
["Coletar Totem Territorial Amani"] = {
1279670,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Crafting_Anvil01.m2"] = {
1279671,
},
["Coletar Saco de Dormir Caotiélfico Aberto"] = {
1279672,
},
["Collect [DNT] [AUTOGEN] 12AL_ArmyofLight_Defense_WeaponRack01.m2"] = {
1279673,
},
["Coletar Cerca Dourada do Batedor Fulgurante"] = {
1279674,
},
["Hidratando"] = {
1280336,
},
["Dádiva das Possibilidades"] = {
1279742,
},
["Dádiva da Fortitude"] = {
1279744,
},
["Dádiva da Vitalidade"] = {
1279745,
1279748,
},
["KC: Scroll Collected (DNT)"] = {
1279808,
},
["Collect [DNT] [AUTOGEN] 12AL_ArmyofLight_Defense_Spear01.m2"] = {
1279815,
},
["Collect [DNT] [AUTOGEN] 12PH_Leg_6HU_Barracks_WoodBenchSmall.M2"] = {
1279816,
},
["Cataplasma Desintoxicante"] = {
1279975,
},
["Cola de Chave de Cofre"] = {
1280020,
},
["Pergaminho Trólico da Cambalhota Arco-íris"] = {
1280169,
},
["Coletar Espelho Élfico Purificado"] = {
1280260,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Bed_Small01.M2"] = {
1280261,
},
["Coletar Estandarte das Cinco Auroras"] = {
1280311,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7NB_Nightborn_Bookshelf01_filled.M2"] = {
1280312,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Chandelier02.m2"] = {
1280313,
},
["Coletar Monólito Ritualístico de Ula'tek"] = {
1280314,
},
["Coletar Foco da Erudita Peçonhenta"] = {
1280315,
},
["Test Item [DNT] - Apply Poison - DISPEL TYPE"] = {
1280385,
},
["Test Item [DNT] - If X is poisoned"] = {
1280395,
},
["Test Item [DNT] - While X is poisoned"] = {
1280398,
},
["Test Item [DNT] - When X is poisoned - DISPEL TYPE and Label Script"] = {
1280402,
},
["Test Item [DNT] - Apply Poison - Label"] = {
1280403,
},
["Test Item [DNT] - Dispelling a poison from X - DISPEL TYPE"] = {
1280416,
},
["Test Item [DNT] - Dispelling a poison from X - Label"] = {
1280417,
},
["Test Item [DNT] - When X has poison dispelled"] = {
1280421,
},
["Projetor Gnomático"] = {
1280448,
},
["Aprender Achar Lenha"] = {
1280456,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7NB_Nightborn_Fountain02.M2"] = {
1280493,
},
["Coletar Vela Kaldorei Purificada"] = {
1280494,
},
["Caneca de Taberna"] = {
1280595,
},
["Copo Simples"] = {
1280627,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7SR_SteppingStone_B01.M2 - duplicate do not use"] = {
1280650,
},
["Verniz do Conquistador Galáctico"] = {
1280759,
},
["Esmalte do Conquistador Galáctico"] = {
1280764,
},
["Coletar Fios de Feno Soltos"] = {
1280848,
},
["Cálice Sofisticado"] = {
1280849,
},
["Caneco Pesado"] = {
1280850,
},
["Bandeja de Bambu"] = {
1280851,
},
["Queijo Decorativo"] = {
1280855,
},
["Tomo do Historiador"] = {
1280865,
},
["Coletar Troféu Argênteo do Subjugador da Fenda Onírica"] = {
1280916,
},
["Coletar Troféu Argênteo do Subjugador da Marcha em Quel'Danas"] = {
1280917,
},
["Dádiva de Vigor"] = {
1280923,
1280924,
1280925,
},
["Manual de Treinamento de Cavaleiro Sangrento"] = {
1280929,
},
["Incunábulo do Escudeiro do Punho de Prata"] = {
1280930,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12BE_BloodElf_Navigation_SecretDoor03.M2"] = {
1280942,
},
["Caneca Imperial"] = {
1280950,
},
["Copo Rústico"] = {
1281013,
},
["Filhote de Asassol"] = {
1281048,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Folk_Path_SteppingStones01.M2"] = {
1281076,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Folk_Path_SteppingStones02.M2"] = {
1281077,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Folk_Path_SteppingStones03.M2"] = {
1281079,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Folk_Path_SteppingStones04.M2"] = {
1281080,
},
["Caneco de Bebida"] = {
1281320,
},
["Coletar Fios de Feno Espalhados"] = {
1281321,
},
["Coletar Fios de Feno Soprados pelo Vento"] = {
1281322,
},
["Coletar Fios de Feno Pisoteados"] = {
1281323,
},
["Coletar Lanterna do Marco do Fundador Montada"] = {
1281324,
},
["Coletar Lanterna de Taberna Montada"] = {
1281325,
},
["Receptáculo Enferrujado"] = {
1281328,
},
["Adorno Ilusório Conjurado - Luz Florescente"] = {
1281332,
},
["Adorno Ilusório Conjurado - Abraço da Natureza"] = {
1281333,
},
["Adorno Ilusório Conjurado - Maculado pelo Caos"] = {
1281334,
},
["Códice Infindo da Luz Florescente"] = {
1281342,
},
["Códice Infindo da Graça da Natureza"] = {
1281348,
},
["Códice Infindo do Maculado pelo Caos"] = {
1281349,
},
["Coletar Códice Infindo da Luz Florescente"] = {
1281355,
},
["Coletar Códice Infindo da Graça da Natureza"] = {
1281356,
},
["Coletar Códice Infindo do Maculado pelo Caos"] = {
1281357,
},
["Coletar Troféu Argênteo do Subjugador da Torre do Caos"] = {
1281392,
},
["Taça de Bebericar"] = {
1281452,
},
["Amarras da Luz Caótica"] = {
1281581,
},
["Tábua de Queijos"] = {
1281667,
},
["Sinalizador Aceso"] = {
1281673,
1281674,
},
["Cinzal de Jan'alai"] = {
1281691,
},
["O Sopro de Jan'alai"] = {
1281693,
},
["Rosquinha que Passou do Ponto"] = {
1281702,
},
["Banco Animado"] = {
1282018,
},
["Coleira de Tretínio"] = {
1282029,
},
["12.1 Delves - Mixed01 - V04 - Ingredients: Large"] = {
1282081,
},
["Corcel Férreo Guilneano"] = {
1282268,
},
["Corcel do Viajante de Lenhâmbar"] = {
1282274,
},
["Corcel Rebelde de Lenhardente"] = {
1282275,
},
["Corcel do Legalista de Guilnéas"] = {
1282276,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Opulent_Sofa_Medium01.M2"] = {
1282418,
},
["Indumentária: Traje Urbano de Legalista de Guilnéas"] = {
1282420,
},
["Indumentária: Traje Urbano de Legalista de Pedra Incandescente"] = {
1282421,
},
["Indumentária: Traje Urbano de Rebelde de Lenhardente"] = {
1282424,
},
["Indumentária: Vestuário do Viajante de Lenhâmbar"] = {
1282426,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Trellis02.M2"] = {
1282432,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Opulent_WallRack02.M2"] = {
1282433,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass - Summon"] = {
1282444,
},
["Coletar Luminária ao Estilo Talian Sin'dorei"] = {
1282449,
},
["Arbuíno de Dorso Floral"] = {
1282450,
},
["Arbuíno de Dorso Âmbar"] = {
1282453,
},
["Quebra-coco Evinúcleo"] = {
1282455,
},
["P.O.U. x3"] = {
1282456,
},
["Rifle do Competidor Talassiano"] = {
1282457,
},
["Abelha Quebradora"] = {
1282471,
},
["Pedra de Lastro"] = {
1282581,
},
["12.1 Delves - Mixed01 - V04 - Ingredients: Small"] = {
1282661,
},
["[DNT] Sanctum's Decree"] = {
1282741,
},
["Coletar Tapete do Jardim Verdejante"] = {
1282788,
},
["Pergaminho da Reflexão"] = {
1282789,
},
["Akiki"] = {
1282832,
},
["Proteção de Pó-de-aln Fugaz"] = {
1282888,
},
["Falcostruz Corrompido pelo Caos"] = {
1282936,
},
["Arremessar Glândula de Chocatripa"] = {
1282990,
},
["Indumentária: Guarda Andarilho do Sol Azul"] = {
1283002,
},
["Seta de Bagata"] = {
1283079,
},
["Zan"] = {
1283105,
},
["Estilhaço de Luz Fragmentado"] = {
1283377,
},
["Relíquia Sepulcral Enigmática"] = {
1283380,
},
["Indumentária: Induto de Batalha Pintado do Galganoite"] = {
1283382,
},
["Pisantes Arco-íris"] = {
1283386,
},
["Blindagem Pango"] = {
1283490,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12SN_Snakeoid_Decor_Tendril07.m2"] = {
1283492,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12SN_Snakeoid_Decor_Tendril08.m2"] = {
1283493,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Opulent_Table_Bar_Small01.M2"] = {
1283494,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Opulent_Sconce01.M2"] = {
1283495,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 8HU_KULTIRAS_ROPELIGHTS02.M2"] = {
1283497,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 8HU_KULTIRAS_ROPELIGHTS03.M2"] = {
1283498,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 8HU_KULTIRAS_ROPELIGHTS04.M2"] = {
1283499,
},
["Collect [DNT] [AUTOGEN] 12PH_LEG_undead_alchemy_table.M2"] = {
1283500,
},
["Coletar Poltrona Alongada das Fontes Pedregosas"] = {
1283501,
},
["Bálsamo de Florráptor"] = {
1283502,
},
["Collect [DNT] [AUTOGEN] 12PH_Shop_Spring_CherryBlossom_HangingLight01.m2"] = {
1283504,
},
["Indumentária: Induto de Batalha Pintado do Invoca-sol"] = {
1283515,
},
["Indumentária: Induto de Batalha Pintado do Caça-manhã"] = {
1283673,
},
["Pergaminho da Busca"] = {
1283790,
},
["Buscatrevas Zothalado"] = {
1283837,
},
["Buscafundo Zothalado"] = {
1283838,
},
["[PH] Giant Eagle Sunwalker Mount Blue"] = {
1283906,
},
["Roca do Sol Pintada de Ocaso"] = {
1283908,
},
["Roca do Sol Pintada de Chamas"] = {
1283910,
},
["[PH] Giant Eagle Sunwalker Mount White"] = {
1283911,
},
["Indumentária: Totem do Andarilho do Sol Azul"] = {
1283969,
},
["Indumentária: Totem do Andarilho do Sol Escuro"] = {
1283980,
},
["Indumentária: Totem do Andarilho do Sol Dourado"] = {
1283985,
},
["Indumentária: Totem do Andarilho do Sol Branco"] = {
1283986,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Gazebo02.M2"] = {
1284111,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Path_SteppingStones01.M2"] = {
1284112,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Path_SteppingStones02.M2"] = {
1284113,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Path_SteppingStones03.M2"] = {
1284114,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Path_SteppingStones04.M2"] = {
1284115,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Opulent_WallLamp01.M2"] = {
1284116,
},
["Coletar Lâmpada de Néon Élfica Purificada"] = {
1284117,
},
["Mácula de Caos"] = {
1284260,
},
["[DNT] Grant Field Accolade - Currency"] = {
1284514,
},
["Arsenal: Armas do Quebra-draco"] = {
1284566,
},
["Arsenal: Armas da Flor do Inferno"] = {
1284569,
},
["[DNT] Preyseeker's Prize"] = {
1284573,
},
["Cataclismo Cinzento Dourado"] = {
1284640,
},
["Lobo de Montaria Deformado pelo Sha"] = {
1284679,
},
["Micélio do Esporolorde"] = {
1284696,
},
["Planasporo Luminoso"] = {
1284973,
},
["Combinar Lanchesporo Delicioso"] = {
1284976,
},
["Caramujo Espinhento"] = {
1284999,
},
["Coletar Pináculo Ritual Devorador"] = {
1285071,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_SucculentShrub_A01.m2"] = {
1285072,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_SucculentShrub_B02.m2"] = {
1285073,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_SucculentShrub_B01.m2"] = {
1285074,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusSaguaro_B01.m2"] = {
1285075,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusSaguaro_B02.m2"] = {
1285076,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusSaguaro_B03.m2"] = {
1285077,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusSaguaro_C02.m2"] = {
1285078,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusSaguaro_D01.m2"] = {
1285079,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusSaguaro_D02.m2"] = {
1285080,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_Grass_A01.m2"] = {
1285081,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_Grass_B01.m2"] = {
1285082,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_Grass_B02.m2"] = {
1285083,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusSpiked_C01.m2"] = {
1285084,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusSpiked_D01.m2"] = {
1285085,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_SucculentShrub_B03.m2"] = {
1285086,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_Coconut_A01.m2"] = {
1285087,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_Coconut_A02.m2"] = {
1285088,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DesertBrush_A01.m2"] = {
1285089,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DesertBrush_B02.m2"] = {
1285090,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DesertBrush_C01.m2"] = {
1285091,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernDesert_A01.m2"] = {
1285092,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernDesert_A02.m2"] = {
1285093,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernDesert_A03.m2"] = {
1285094,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernDesert_B01.m2"] = {
1285095,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernDesert_B02.m2"] = {
1285096,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DuneGrass_A01.m2"] = {
1285097,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DuneGrass_A02.m2"] = {
1285098,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DuneGrassDry_A01.m2"] = {
1285099,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DuneGrassDry_A02.m2"] = {
1285100,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_GrassLush_A01.m2"] = {
1285101,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_GrassLush_B01.m2"] = {
1285102,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_GrassLush_B02.m2"] = {
1285103,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernLush_A01.m2"] = {
1285104,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernLush_A02.m2"] = {
1285105,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernLush_A03.m2"] = {
1285106,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernLush_B01.m2"] = {
1285107,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernLush_B02.m2"] = {
1285108,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusPricklyPear_B01.m2"] = {
1285109,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusPricklyPear_D02.m2"] = {
1285110,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_ShrubWild_A01.m2"] = {
1285111,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_ShrubWild_A02.m2"] = {
1285112,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FlowerAster_A01.m2"] = {
1285113,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FlowerAster_A03.m2"] = {
1285114,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DesertBrushLush_A01.m2"] = {
1285115,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DesertBrushLush_B02.m2"] = {
1285116,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DesertBrushLush_C01.m2"] = {
1285117,
},
["Coletar Cavalete de Armas \"Proibido Armas\" do Garçom Bob"] = {
1285118,
},
["Aro Florescente do Chama-esporos"] = {
1285138,
},
["Cardiesporo do Necrocharco"] = {
1285139,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_AloeBush_A01.m2"] = {
1285217,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_AloeBush_A02.m2"] = {
1285218,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_AloeBush_B01.m2"] = {
1285219,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_AloeBushBlue_A01.m2"] = {
1285220,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_AloeBushBlue_A02.m2"] = {
1285221,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_AloeBushBlue_B01.m2"] = {
1285222,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BallCactus_A01.m2"] = {
1285223,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BallCactus_A02.m2"] = {
1285224,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BallCactus_B01.m2"] = {
1285225,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Tree_Pine_B01.m2"] = {
1285226,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_SucculentPalm_B02.m2"] = {
1285227,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_SucculentPalm_B03.m2"] = {
1285228,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_SucculentPalm_B04.m2"] = {
1285229,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_SucculentPalm_B05.m2"] = {
1285230,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BushWild_A01.m2"] = {
1285231,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BushWild_A02.m2"] = {
1285232,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BushWild_B01.m2"] = {
1285233,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_Tumbleweed_A02.m2"] = {
1285234,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_Tumbleweed_B01.m2"] = {
1285235,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_Palm_A01.m2"] = {
1285236,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_Palm_B01.m2"] = {
1285237,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_Palm_B02.m2"] = {
1285238,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_Palm_B03.m2"] = {
1285239,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_PalmStump_A01.m2"] = {
1285240,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_PalmStump_A02.m2"] = {
1285241,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_PalmLog_A01.m2"] = {
1285242,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_PalmLog_A02.m2"] = {
1285243,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_Baobab_B01.m2"] = {
1285244,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_Baobab_C01.m2"] = {
1285245,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_Baobab_C02.m2"] = {
1285246,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_BaobabYellow_B01.m2"] = {
1285247,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_BaobabYellow_C01.m2"] = {
1285248,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_BaobabYellow_C02.m2"] = {
1285249,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Tree_PineRed_A01.m2"] = {
1285250,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BushSpriggy_A01.m2"] = {
1285251,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BushSpriggy_C01.m2"] = {
1285252,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BushSpriggy_C02.m2"] = {
1285253,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BushSpriggy_D01.m2"] = {
1285254,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Tree_PineStump_A02.m2"] = {
1285255,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_Blueberry_A01.m2"] = {
1285256,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_Blueberry_B01.m2"] = {
1285257,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_BushBirch_A01.m2"] = {
1285258,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_BushBirch_B01.m2"] = {
1285259,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_BushLeafy_B01.m2"] = {
1285260,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_BushWillow_A01.m2"] = {
1285261,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_BushWillow_A02.m2"] = {
1285262,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_BushWillow_B01.m2"] = {
1285263,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_ClubMoss_B01.m2"] = {
1285264,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_ClubMoss_B02.m2"] = {
1285265,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_Shrub_B01.m2"] = {
1285266,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_ShrubIvy_C01.m2"] = {
1285267,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_Shrub_C01.m2"] = {
1285268,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_ShrubIvy_B01.m2"] = {
1285269,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_ShrubIvy_B02.m2"] = {
1285270,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_ShrubIvy_C02.m2"] = {
1285271,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Tree_Ash_B01.m2"] = {
1285272,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Tree_PineLog_B01.m2"] = {
1285273,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Tree_PineStump_A01.m2"] = {
1285274,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Tree_Ash_B02.m2"] = {
1285275,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Rock_ClusterSmall_B01.m2"] = {
1285276,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Rock_ClusterSmall_B02.m2"] = {
1285277,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Rock_Medium_B01.m2"] = {
1285278,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Rock_Medium_B02.m2"] = {
1285279,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Rock_Medium_B03.m2"] = {
1285280,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Rock_B01.m2"] = {
1285281,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Rock_C01.m2"] = {
1285282,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Rock_C02.m2"] = {
1285283,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Rock_D01.m2"] = {
1285284,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BushWildDry_A01.m2"] = {
1285285,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BushWildDry_A02.m2"] = {
1285286,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BushWildDry_B01.m2"] = {
1285287,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_Acacia_B01.m2"] = {
1285288,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_Acacia_B02.m2"] = {
1285289,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_Acacia_B03.m2"] = {
1285290,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_Acacia_B04.m2"] = {
1285291,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_SucculentSmall_C01.m2"] = {
1285292,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_SucculentSmall_C02.m2"] = {
1285293,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_SucculentSmall_C03.m2"] = {
1285294,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Rock_C03.m2"] = {
1285295,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Bloom_Plant_FlowerBush_B02.m2"] = {
1285296,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Bloom_Plant_FlowerBush_B03.m2"] = {
1285297,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Bloom_Plant_BallCactus_B01.m2"] = {
1285298,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Bloom_Plant_BallCactus_B02.m2"] = {
1285299,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Bloom_Plant_BallCactus_C01.m2"] = {
1285300,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Bloom_Plant_Flower_B01.m2"] = {
1285301,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Rock_Medium_B04.m2"] = {
1285302,
},
["Véu do Domanaar"] = {
1294419,
},
["Coletar Broto de Palmeira de Zuldazar"] = {
1285511,
},
["Coletar Palmeira de Zuldazar Adulta"] = {
1285512,
},
["Coletar Palmeira de Zuldazar em Crescimento"] = {
1285513,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Tree_PalmLarge_A01.m2"] = {
1285514,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_FlowerBush_B01.m2"] = {
1285515,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_FlowerBush_B02.m2"] = {
1285516,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_FlowerAccent_C01.m2"] = {
1285517,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_FlowerAccent_D01.m2"] = {
1285518,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_FlowerAccent_D02.m2"] = {
1285519,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_FlowerAccent_D03.m2"] = {
1285520,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Grass_B01.m2"] = {
1285521,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Grass_B02.m2"] = {
1285522,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Grass_B03.m2"] = {
1285523,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Grass_C01.m2"] = {
1285524,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Bush_A01.m2"] = {
1285525,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Bush_C01.m2"] = {
1285526,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Bush_D01.m2"] = {
1285527,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Fern_B01.m2"] = {
1285528,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Fern_B02.m2"] = {
1285529,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Fern_B03.m2"] = {
1285530,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Fern_A01.m2"] = {
1285531,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Fern_A02.m2"] = {
1285532,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_MossClump_A01.m2"] = {
1285533,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_MossClump_A02.m2"] = {
1285534,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_MossClump_A03.m2"] = {
1285535,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_MossClump_A04.m2"] = {
1285536,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_MossClump_A05.m2"] = {
1285537,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Vines_A01.m2"] = {
1285538,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Vines_A02.m2"] = {
1285539,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Vines_A03.m2"] = {
1285540,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_WaterGrass_B01.m2"] = {
1285541,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_WaterGrass_B02.m2"] = {
1285542,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_WaterGrass_C01.m2"] = {
1285543,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_WaterClover_B01.m2"] = {
1285544,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_WaterClover_B02.m2"] = {
1285545,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_WaterClover_C01.m2"] = {
1285546,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_BushLeafy_A01.m2"] = {
1285547,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_BushLeafy_B01.m2"] = {
1285548,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_BushLeafy_B02.m2"] = {
1285549,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_BushLeafy_B03.m2"] = {
1285550,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_BushLeafy_B04.m2"] = {
1285551,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_IvyBush_A01.m2"] = {
1285552,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_IvyBush_B01.m2"] = {
1285553,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_IvyBush_B02.m2"] = {
1285554,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_IvyBush_C01.m2"] = {
1285555,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_IvyBush_C02.m2"] = {
1285556,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_IvyBush_D01.m2"] = {
1285557,
},
["Coletar Cesta de Piquenique Auspiciosa"] = {
1285734,
},
["Coletar Marmita Auspiciosa"] = {
1285735,
},
["Câmera Pinomática"] = {
1285766,
},
["Coletar Panela Tampada Sin'dorei"] = {
1285829,
},
["Coletar Panela Aberta Sin'dorei"] = {
1285830,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] ULDUM_CROPS_SUGARCANE01.M2"] = {
1285855,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] ULDUM_CROPS_SUGARCANE06.M2"] = {
1285856,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] ULDUM_CROPS_SUGARCANEROW03.M2"] = {
1285857,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] ULDUM_CROPS_SUGARCANEROW04.M2"] = {
1285858,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] PA_CROP_BIGBANANA.M2"] = {
1285859,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 8RIV_FarmCabbage_Single_01.m2"] = {
1285860,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 8RIV_FarmCabbage_Single_02.m2"] = {
1285861,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10DG_Dragon_Fruit02.m2"] = {
1285862,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 11ETI_Main_Plant_Lettuce_B01.m2"] = {
1285863,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 11ETI_Main_Plant_Lettuce_C01.m2"] = {
1285864,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 11ETI_Main_Plant_Lettuce_C02.m2"] = {
1285865,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Banana_Bunch01.m2"] = {
1285866,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Tree_PalmLarge_B01.m2"] = {
1285867,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Tree_PalmLarge_B02.m2"] = {
1285868,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Oasis_Plant_AccentFern_A01.m2"] = {
1285869,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Oasis_Plant_AccentFern_B01.m2"] = {
1285870,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Oasis_Plant_AccentFern_B02.m2"] = {
1285871,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Tree_Banana_A01.m2"] = {
1285872,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Tree_Banana_A02.m2"] = {
1285873,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Tree_Banana_A03.m2"] = {
1285874,
},
["Coletar Tampa de Panela Sin'dorei"] = {
1285875,
},
["Coletar Espeto Chama-serpentes"] = {
1285876,
},
["Coruja Deformada pelo Sha"] = {
1285897,
},
["Surpresa da Caixa de Saques Dourada do Landro"] = {
1286271,
},
["Coletar Bolsa Presapus Costurada"] = {
1286526,
},
["Coletar Saco Escamoderme com Presas"] = {
1286527,
},
["Indumentária: Traje Skamanegra de Azshara"] = {
1286531,
},
["Indumentária: Traje Escamafunda de Azshara"] = {
1286532,
},
["Pacotão de Brasões Brumosos do Aventureiro"] = {
1286592,
},
["Algibeira de Brasões Brumosos do Campeão"] = {
1286602,
},
["Pacote de Brasões Brumosos do Herói"] = {
1286604,
},
["Bolsa de Brasões Brumosos do Veterano"] = {
1286605,
},
["Águia Bagateira Corrompida pelo Caos"] = {
1286606,
},
["Aguiazinha Marcada pelo Caos"] = {
1286610,
},
["Algibeira Triunfante de Brasões Brumosos do Campeão"] = {
1286611,
},
["Pacote Comemorativo de Brasões Brumosos do Herói"] = {
1286612,
},
["Aglomerado Glorioso de Brasões Brumosos Míticos"] = {
1286613,
},
["Algibeira Venerável de Brasões Brumosos do Veterano"] = {
1286614,
},
["Gorducho"] = {
1286634,
},
["Manícolo Sobrecarregado"] = {
1287339,
},
["Dracolisco Tocado pelo Caos"] = {
1287357,
},
["Lince Corrompido pelo Caos"] = {
1287359,
},
["Dracolisco Banhado no Caos"] = {
1287374,
},
["Filhote Tocado pelo Caos"] = {
1287376,
},
["Filhote de Lince Tocado pelo Caos"] = {
1287380,
},
["Gancho de Luz"] = {
1287466,
},
["Kruulzinho"] = {
1287493,
},
["Furiostraza"] = {
1287534,
},
["Parasita Envenenado"] = {
1287537,
},
["Indumentária: Vestuário Ornado do Sir"] = {
1287542,
},
["Vara Nodosa do Pântano"] = {
1287583,
},
["Contorcíneo Cáustico"] = {
1287592,
},
["Rastejante Ictérico"] = {
1287593,
},
["Kapara Pelumbral"] = {
1287594,
},
["Morde-cobra Esbelto"] = {
1287598,
},
["Rã-coaxo Firme"] = {
1287599,
},
["Cria Amaldiçoada"] = {
1287600,
},
["Dracolisquinho Outonal"] = {
1287603,
},
["Filhote de Falcodrago Resgatado"] = {
1287849,
},
["Cria de Quebra-mentes Imbuída em Caos"] = {
1287856,
},
["Banir o Crepúsculo"] = {
1287974,
},
["Desencriptando Espírito"] = {
1288068,
},
["Forro de Couro de Cobra"] = {
1288335,
1296550,
},
["Capivara Contorcida"] = {
1288378,
},
["Capi"] = {
1288380,
},
["Filhote de Lince Curioso"] = {
1288381,
},
["Indumentária: Tecepétala Ensolarada"] = {
1288433,
},
["Indumentária: Tecepétala Escarlate"] = {
1288438,
},
["Indumentária: Tecepétala Corada"] = {
1288441,
},
["Indumentária: Tecepétala Lazúli"] = {
1288444,
},
["Artefato Roubado"] = {
1288723,
},
["Coletar Obelisco Sombrio"] = {
1288725,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Opulent_Window_Interior02.M2"] = {
1288726,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Opulent_Chandelier02.M2"] = {
1288727,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_BloodElf_Decor_Chair_Porchswing01.M2"] = {
1288728,
},
["Coletar Balanço de Jardim Sin'dorei"] = {
1288729,
},
["Coletar Colar de Venenita"] = {
1288742,
},
["Coletar Talismã Emplumado de Ula'tek"] = {
1288743,
},
["Coletar Relicário Serpentino Aberto"] = {
1288745,
},
["Engodo de Nadisco"] = {
1288763,
},
["Isca de Barbagre"] = {
1288766,
},
["Carne de Lamatriscapé"] = {
1288768,
},
["Luneta Pressurizada"] = {
1288771,
},
["Brasalyn"] = {
1288774,
},
["Coletar Obelisco do Crepúsculo"] = {
1288843,
},
["Combinar Lascas de Caos Galácticas"] = {
1288884,
},
["Matriz do Caos Galáctica"] = {
1288889,
},
["Coletar Ninhada de Ula'tek"] = {
1288966,
},
["Montar Chave"] = {
1289036,
},
["[DNT] Major Attack Completed Aura"] = {
1289083,
},
["Indumentária: Mantenedor da Lei Íntegro"] = {
1289099,
},
["Indumentária: Fora da Lei da Sanguarda"] = {
1289100,
},
["Indumentária: Fora da Lei da Vigia Crepuscular"] = {
1289101,
},
["Indumentária: Mantenedor da Lei dos Ermos"] = {
1289104,
},
["Indumentária: Fora da Lei da Meia-noite"] = {
1289108,
},
["Coletar Ovo de Ula'tek"] = {
1289113,
},
["Coletar Ninhada Destruída de Ula'tek"] = {
1289118,
},
["Dádiva de Ula'tek"] = {
1291581,
},
["Acrescentar Afixo de Pedra-chave: Orientação de Lindormi"] = {
1289155,
},
["Recompensa do Guardião da Luz"] = {
1289221,
},
["Vestígio de Hakkar"] = {
1289281,
},
["Relíquia de Dambala"] = {
1289283,
},
["Efígie de Hethiss"] = {
1289284,
},
["Ídolo de Sseratus"] = {
1289285,
},
["Ícone de Mot'amra"] = {
1289287,
},
["Guinchador Sinistro do Sir"] = {
1289296,
},
["Título: Voluntário"] = {
1289351,
},
["Título: Cidadão Solidário"] = {
1289357,
},
["Coletar Estrutura de Moradia: Base da Casa na Árvore do Jardim Verdejante"] = {
1289358,
},
["Coletar Estrutura de Moradia: Porta da Casa na Árvore do Jardim Verdejante"] = {
1291538,
},
["Coletar Estrutura de Moradia: Telhado da Casa na Árvore do Jardim Verdejante"] = {
1291539,
},
["Título: A Espinha Dorsal do Reino"] = {
1289362,
},
["Título: O Filantropo"] = {
1289363,
},
["Título: O Eterno"] = {
1289364,
},
["Título: Ápice do Mundo"] = {
1289365,
},
["Título: Top 10 Jovens de Azeroth"] = {
1289367,
},
["Título: Modelo da Era"] = {
1289370,
},
["Título: Grande Irmão"] = {
1289371,
},
["Renome com Sítio Ritualístico"] = {
1289514,
1292799,
1292800,
},
["Honrarias de Campo"] = {
1289516,
1298536,
1298537,
},
["Espólios Rituais"] = {
1289518,
1289829,
1289830,
1289831,
1289832,
1289833,
},
["Coletar Tentáculo Peçonhento"] = {
1289634,
},
["Coletar Barricada Cicatroz Gosmenta"] = {
1289635,
},
["Jardim"] = {
1289667,
},
["Poção de Vida de Luaprata Concentrada"] = {
1289744,
1295247,
},
["Esplendor Líquido"] = {
1289745,
1295132,
},
["Pancresto Tentador"] = {
1289746,
1295015,
},
["Definir Mapa da Pedra-chave: Altar das Presas"] = {
1289791,
},
["Definir Mapa da Pedra-chave: Travessa do Assassino"] = {
1289792,
},
["Definir Mapa da Pedra-chave: Arena da Chaga do Caos"] = {
1289793,
},
["Definir Mapa da Pedra-chave: Covil de Nalorakk"] = {
1289794,
},
["Definir Mapa da Pedra-chave: O Vale Ofuscante"] = {
1289795,
},
["Coletar Tomo dos Reis"] = {
1289826,
},
["Lamento de Velen"] = {
1290000,
},
["Guizo"] = {
1290269,
},
["Coletar Panela Tauren Purificada"] = {
1290284,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 7TR_Tauren_Pot02.m2"] = {
1290285,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 8HU_KULTIRAS_HONEYPOT01.m2"] = {
1290286,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 8HU_KULTIRAS_HONEYPOT02.m2"] = {
1290287,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 9MW_IronMaiden_Torch01.m2"] = {
1290288,
},
["Coletar Tocha de Ferro do Vigia"] = {
1290289,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10MP_MolePeople_Storage_Pottery01.m2"] = {
1290290,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10MP_MolePeople_Storage_Pottery_Desaturated02.m2"] = {
1290291,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10MP_MolePeople_Storage_Pottery_Desaturated03.m2"] = {
1290292,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 11EA_Earthen_Cooking_Country_CookingPot02.m2"] = {
1290293,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 11EA_Earthen_Cooking_Country_CookingPot02_Closed.m2"] = {
1290294,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 11EA_Earthen_Cooking_Country_CookingPot03_Closed.m2"] = {
1290295,
},
["Collect [DNT] [AUTOGEN] 11EA_Earthen_Cooking_Country_HoneyPot01.m2"] = {
1290296,
},
["Coletar Panela Terrana Purificada"] = {
1290297,
},
["Coletar Casa na Árvore do Jardim Verdejante"] = {
1290352,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 6OR_Garrison_Torch01.m2"] = {
1290426,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 7NE_Blackrook_Torch01.m2"] = {
1290427,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 7NE_Blackrook_Torch02.m2"] = {
1290428,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 7NE_Blackrook_Torch03.m2"] = {
1290429,
},
["Runa Vantus: Marés"] = {
1290561,
1303164,
1303166,
},
["Colchonete de Cochilo"] = {
1290644,
},
["Indumentária: Vestuário do Dragão Azul de Varian"] = {
1290952,
},
["Estandarte Ilustre do Campeão Umbrático"] = {
1290957,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMounted_Dragon01.m2"] = {
1290992,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_BoarRug01.m2"] = {
1290993,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMounted_Doe01.m2"] = {
1290994,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMounted_Doe02.m2"] = {
1290995,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMounted_Dragon02.m2"] = {
1290996,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMounted_Elekk02.m2"] = {
1290997,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMounted_Lion02.m2"] = {
1290998,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMounted_ShovelTusk02.m2"] = {
1290999,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMounted_Tigger02.m2"] = {
1291000,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMounted_Elk02.m2"] = {
1291001,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMountFrame01.m2"] = {
1291002,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMountFrame02.m2"] = {
1291003,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMounted_Tiger01.m2"] = {
1291004,
},
["Coletar Cuba Verdejante Auspiciosa"] = {
1291006,
},
["Coletar Leão de Pedra Auspicioso"] = {
1291007,
},
["Coletar Orquestrião da Expiação Ecoante"] = {
1291008,
},
["Coletar Trono das Almas Subjugadas"] = {
1291009,
},
["Coletar Jarra de Vaga-lumes Costeira"] = {
1291010,
},
["Coletar Tapete de Lã Quadrado"] = {
1291011,
},
["Coletar Pedra Ritualística de Ula'tek"] = {
1291012,
},
["Coletar Pira Peçonhenta"] = {
1291013,
},
["Coletar Cordas Peçonhatadas"] = {
1291014,
},
["Arnês do Lince de Corda"] = {
1291046,
},
["Coletar Pilha de Madeira Pequena"] = {
1291114,
},
["Coletar Caixa de Ferramentas de Madeira Vazia"] = {
1291115,
},
["Coletar Tigela de Frutarcana de Suramar"] = {
1291116,
},
["Coletar Opala de Dornogal Decorativa Pequena"] = {
1291117,
},
["Coletar Opala de Dornogal Decorativa"] = {
1291118,
},
["Coletar Opala de Dornogal Decorativa Grande"] = {
1291119,
},
["Panda da Primavera"] = {
1291315,
},
["Maripante Bruxuleio Solar"] = {
1291367,
},
["Coletar Casa na Árvore de Flor da Primavera"] = {
1291534,
},
["Coletar Estrutura de Moradia: Base da Casa na Árvore de Flor da Primavera"] = {
1291535,
},
["Coletar Estrutura de Moradia: Porta da Casa na Árvore de Flor da Primavera"] = {
1291536,
},
["Coletar Estrutura de Moradia: Telhado da Casa na Árvore de Flor da Primavera"] = {
1291537,
},
["Alma Corrosiva"] = {
1302170,
1302172,
1302174,
1302175,
1302176,
1302177,
1302178,
1302180,
1302181,
1302182,
1302183,
1302184,
},
["Gorja Ofídica"] = {
1291580,
},
["Alteração Corrosiva"] = {
1291585,
},
["Filhote de Hipogrifo Deformado pelo Sha"] = {
1291667,
},
["Liga Odiosa"] = {
1291682,
},
["Pedra Ritual do Caçador"] = {
1291683,
1297382,
},
["Olho de Cobra Enrolado"] = {
1291687,
1297384,
},
["Amolita Polida"] = {
1291690,
1296982,
},
["Presa Adornada"] = {
1291691,
1296870,
},
["Encantamento de Rito dos Hash'ey - Arma"] = {
1291694,
},
["Olho Corrosivo"] = {
1291701,
},
["Escama Corrosiva"] = {
1291702,
},
["Asa Corrosiva"] = {
1291705,
},
["Agarrão Viperino"] = {
1291723,
},
["Nuvem Mefítica"] = {
1291724,
},
["Olhar Gorgoneico"] = {
1291725,
},
["Coletar Mesa Flutuante Caotiélfica"] = {
1291783,
},
["Coletar Pedaço de Pergaminho Rúnico"] = {
1291799,
},
["Coletar Tinteiro do Caos"] = {
1291804,
},
["Coletar Vela Fogo do Caos"] = {
1291871,
},
["Coletar Mesa do Escriba Caotiélfico"] = {
1291875,
},
["Receptáculo Ritual Enrosca-almas"] = {
1291885,
1291894,
},
["Coração Corrosivo"] = {
1292056,
},
["Núcleo Fumegante do Guardião"] = {
1292065,
},
["Ampola de Limonada Intrépida"] = {
1292077,
},
["Coletar Coleção de Velas Kobold"] = {
1292079,
},
["Coletar Cristal da Exodar Grande"] = {
1292080,
},
["Coletar Lanterna da Cervejaria Malte do Trovão"] = {
1292081,
},
["Foguete de Fogos de Artifício X-TREMO de Aguanegra"] = {
1292102,
},
["Cauda Corrosiva"] = {
1292114,
},
["Plumagem Lítica"] = {
1292159,
},
["Pústula Corrosiva"] = {
1292230,
},
["Ciclo Ourobórico"] = {
1292247,
},
["Coletar Orbe de Ânima Condensado"] = {
1292255,
},
["Bolsa sem Fundo de Gebbo"] = {
1292291,
},
["Green Rocket Mount [PH]"] = {
1292342,
},
["Foguete de Fogos de Artifício X-TREMO de Borraquilha"] = {
1292344,
},
["Pink Rocket Mount [PH]"] = {
1292345,
},
["Maripante Mancha Solar"] = {
1292356,
},
["Indumentária: Munições do Atirador"] = {
1292477,
},
["[DNT] Template - Studying"] = {
1292586,
},
["Espírito de Tok'jara"] = {
1292668,
},
["Carapaça Antipeçonha"] = {
1292846,
},
["Evocar Espiritasa"] = {
1292852,
},
["Chuva Sssacrificial de Ula'tek"] = {
1293322,
},
["Pacote Vinculado ao Bando de Brasões Aurorais do Herói"] = {
1293136,
},
["Pacote Vinculado ao Bando de Brasões Aurorais do Campeão"] = {
1293139,
1309602,
},
["Pacote Vinculado ao Bando de Brasões Aurorais do Veterano"] = {
1293143,
},
["Mrrgl'atath"] = {
1293301,
},
["Nó de Serpentes Contorcidas"] = {
1293304,
},
["Pedra-presa Retorcida"] = {
1293311,
1295491,
},
["Peçonha Potencializadora"] = {
1293316,
},
["Estandarte de Guerra Amani Esfarrapado"] = {
1293326,
1295725,
},
["Xal'lebrath"] = {
1293456,
},
["Ka'bubb"] = {
1293499,
},
["[DNT] Fused Vitality"] = {
1293502,
},
["[DNT] Spawn Event"] = {
1293570,
},
["Água Purificante de Shaja"] = {
1293937,
},
["Caixa de Saques do Sha"] = {
1294060,
},
["Proteção de Peçonha"] = {
1294093,
},
["Dragonetinho do Nexus"] = {
1294114,
},
["Aracnito Tremespinha"] = {
1294115,
},
["Protodragonete Esmeralda"] = {
1294125,
},
["Esquilo Infectado"] = {
1294126,
},
["Coelho"] = {
1294130,
},
["Molusco Rapana"] = {
1294131,
},
["Rato Pelofrio"] = {
1294132,
},
["Pequeno Ciclone"] = {
1294133,
},
["Olho Arcano"] = {
1294137,
},
["Caranguejo Imperador"] = {
1294141,
},
["Nanico do Kun-Lai"] = {
1294162,
},
["Elixir de Sobriedade"] = {
1294170,
},
["Centelha de Marés"] = {
1294209,
},
["Grânulo de Inquirição do Omnium"] = {
1294322,
},
["Enxerto Medular Quiral"] = {
1294323,
},
["Óculus do Perscrutador de Pulsos"] = {
1294326,
},
["Apito de Osso Ofídico"] = {
1296883,
1306743,
},
["Veneno Dilacerador de Espírito"] = {
1297051,
1297145,
},
["Efígie do Fiel de Ula'tek"] = {
1294329,
},
["Transfusão Tóxica"] = {
1294333,
},
["Coletar Santuário de Akil'zon, Loa da Vitória"] = {
1294349,
},
["Coletar Pedestal Decorativo Amani"] = {
1294364,
},
["Coletar Marcador de Estrada Amani"] = {
1294367,
},
["Coletar Tapete Tecido dos Trolls da Floresta"] = {
1294369,
},
["Coletar Tabuleta de Romance Apimentado"] = {
1294371,
},
["Coletar Estaca de Construção Amani"] = {
1294373,
},
["Coletar Cerca de Troll da Floresta"] = {
1294375,
},
["Coletar Poste de Cerca de Troll da Floresta"] = {
1294378,
},
["Coletar Cumbuca de Ponche do Mandingueiro"] = {
1294388,
},
["Coletar Santuário de Nalorakk, Loa da Guerra"] = {
1294396,
},
["Coletar Santuário de Jan'alai, Loa do Fogo"] = {
1294400,
},
["Coletar Santuário de Halazzi, Loa da Caçada"] = {
1294403,
},
["Corta-estrelas do Vidente do Caos"] = {
1294648,
},
["nulitraje de Forjetérea"] = {
1294663,
},
["Coletar Cômodo Sala de Exposição de Luaprata"] = {
1294698,
},
["Coletar Cômodo Escritório Pequeno de Luaprata"] = {
1294699,
},
["Coletar Cômodo Armaria de Luaprata"] = {
1294700,
},
["Coletar Cômodo Escritório Espaçoso de Luaprata"] = {
1294701,
},
["Coletar Cômodo Grande Salão de Ventobravo"] = {
1294702,
},
["Coletar Cômodo Sala de Exposição de Ventobravo"] = {
1294704,
},
["Coletar Cômodo Armaria de Ventobravo"] = {
1294705,
},
["Coletar Cômodo Sala de Reuniões de Bel'ameth"] = {
1294706,
},
["Coletar Cômodo Teatro de Bel'ameth"] = {
1294707,
},
["Coletar Cômodo Sala do Templo de Bel'ameth"] = {
1294708,
},
["Coletar Cômodo Quarto Aninhado de Bel'ameth"] = {
1294709,
},
["Coletar Cômodo Sala do Conselho de Orgrimmar"] = {
1294712,
},
["Coletar Cômodo Teatro de Orgrimmar"] = {
1294713,
},
["Coletar Cômodo Câmara do Fosso de Pedra de Orgrimmar"] = {
1294715,
},
["Coletar Cômodo Sala de Exposição de Orgrimmar"] = {
1294717,
},
["Vento Obstinado do Rei"] = {
1294744,
1295275,
},
["Maldição da Ferida"] = {
1294746,
1294747,
},
["Urubu dos Ermos"] = {
1294767,
},
["[DNT] TEST - Quest Reward Treasure"] = {
1294879,
},
["Erradicador de Infestação de Ruma"] = {
1294901,
},
["Rocha Marinha do Clamaondas"] = {
1295058,
},
["Coletar Orbe Precioso de Azeroth"] = {
1295137,
},
["Coletar Orgulho da Horda Emoldurado"] = {
1295142,
},
["Coletar Orgulho da Aliança Emoldurado"] = {
1295145,
},
["Ampola Torpe de Peçonha Volátil"] = {
1295179,
},
["Coletar Cadeira do Saguão Costeira"] = {
1295210,
},
["Presa de Malignidade Umbrática"] = {
1295219,
},
["Bandagem Etérea"] = {
1295239,
},
["Vapor Injetado com Gelo"] = {
1295333,
},
["Vapor do Famélico do Caos"] = {
1295336,
},
["Vapor de Esporos Fúngicos"] = {
1295335,
},
["Vapor Decepador de Amarras"] = {
1295332,
},
["Coletar Árvore Frondosa Tiki Costeira"] = {
1295280,
},
["Coletar Cuba de Cascata Costeira"] = {
1295282,
},
["Coletar Vigia das Profundezas do Mar"] = {
1295284,
},
["Projetor de Barreira de Mana"] = {
1295337,
},
["Amplificador de Onda de Choque"] = {
1295338,
},
["Concha Protetora do Imediato"] = {
1295323,
1295328,
},
["Enxame de Engolidor Torrencial"] = {
1295423,
},
["Estrela-do-mar Dourada"] = {
1295425,
},
["Transmissão de Engrenagem V12"] = {
1295443,
},
["Sangrevil Resiliente"] = {
1295445,
},
["Aguilhão de Kláxido Gelado"] = {
1295447,
},
["Cobertura Lodosa"] = {
1295513,
},
["Coletar Churrasqueira a Carvão Costeira"] = {
1295514,
},
["Coletar Estande de Mercado Tiki Costeiro"] = {
1295516,
},
["Coletar Cadeira Estofada Costeira"] = {
1295518,
},
["Coletar Lanterna Pendente Costeira"] = {
1295520,
},
["Coletar Sombrinha de Palha Costeira"] = {
1295522,
},
["Coletar Prancha de Surfe Pintada Costeira"] = {
1295524,
},
["Coletar Totem Tiki Murloc Costeiro"] = {
1295526,
},
["Cornucópia Amani"] = {
1295534,
1296432,
},
["Rancor Sanguíneo de Vashnik"] = {
1295553,
},
["Ferocidade de Sszorak"] = {
1295617,
1307356,
},
["Pérola do Júbilo"] = {
1295623,
},
["Ídolo do Nexus Uivante"] = {
1295643,
},
["Santola Aqir"] = {
1295644,
},
["Aniquilasa Aqir"] = {
1295663,
},
["Antídoto Sobrenatural"] = {
1295775,
},
["Coleta dos Loas"] = {
1295776,
1296433,
},
["Banquete de Conhecimento"] = {
1295777,
1296434,
},
["Costeletas Temperadas com Peçonha"] = {
1295783,
},
["Glândula Transbordante de Vexhul"] = {
1295832,
1295833,
},
["Coletar Gazebo Tiki Costeiro"] = {
1295867,
},
["Coletar Fogueira Costeira"] = {
1295878,
},
["Ídolo da Perdição do Grão-bagateiro"] = {
1295884,
},
["Perdição do Grão-bagateiro"] = {
1295885,
},
["Proteção Múltipla de Tokka"] = {
1295922,
1305149,
},
["Elemental da Peçonha"] = {
1295938,
},
["Maldição dos Aqir"] = {
1296034,
},
["Ilusão: Espiral Peçonhenta"] = {
1296158,
},
["Livro de Histórias do Agrilhoamento Sombrio"] = {
1296315,
},
["12.0.7 Showdowns - Naigtal - Mushroom - Unlock - Kill Credit - Naigtal Spore"] = {
1296397,
},
["Prato de Baiacu"] = {
1296418,
},
["Espetinhos Agridoces"] = {
1296419,
},
["Arremedo de Salpico de Peçonha"] = {
1296429,
},
["Bancada do Mestre Forjador Amani"] = {
1296495,
},
["Lança Decorativa do Mestre Forjador Amani"] = {
1296496,
},
["Cavalete do Mestre Forjador Amani"] = {
1296497,
},
["Máscara de Bagata Aguçada"] = {
1296498,
},
["Máscara Tiki Furiosa"] = {
1296499,
},
["Peixe da Fonte de Caos Encantado"] = {
1296500,
},
["Arpão Amani Enrolado"] = {
1296501,
},
["Navio numa Garrafa de Proudmore"] = {
1296502,
},
["Lâmpada de Campo de Aeterlúmen"] = {
1296503,
},
["Berloque Felino Feroz"] = {
1296504,
},
["Mural \"Olhar Amaldiçoado de Ula'tek\""] = {
1296505,
},
["Tabuleta Amani Cinzelada"] = {
1296506,
},
["Dossel de Couro de Cobra Plano"] = {
1296509,
},
["Cavalete de Couro de Cobra Esticado"] = {
1296510,
},
["Moby Empalhado"] = {
1296511,
},
["Saco de Dormir da Lâmina Crepuscular"] = {
1296512,
},
["Saco de Tiracolo Tortollano"] = {
1296514,
},
["Coletar Musicatrônico 6000"] = {
1296531,
},
["Warlock Affliction 12.1 Class Set 2pc"] = {
1296568,
},
["Warlock Affliction 12.1 Class Set 4pc"] = {
1296569,
},
["Warlock Destruction 12.1 Class Set 2pc"] = {
1296571,
},
["Warlock Destruction 12.1 Class Set 4pc"] = {
1296572,
},
["Warlock Demonology 12.1 Class Set 2pc"] = {
1296573,
},
["Warlock Demonology 12.1 Class Set 4pc"] = {
1296574,
},
["Priest Holy 12.1 Class Set 2pc"] = {
1296575,
},
["Priest Holy 12.1 Class Set 4pc"] = {
1296576,
},
["Priest Discipline 12.1 Class Set 2pc"] = {
1296577,
},
["Priest Discipline 12.1 Class Set 4pc"] = {
1296578,
},
["Priest Shadow 12.1 Class Set 2pc"] = {
1296579,
},
["Priest Shadow 12.1 Class Set 4pc"] = {
1296580,
},
["Mage Arcane 12.1 Class Set 2pc"] = {
1296581,
},
["Mage Arcane 12.1 Class Set 4pc"] = {
1296582,
},
["Mage Fire 12.1 Class Set 2pc"] = {
1296583,
},
["Mage Fire 12.1 Class Set 4pc"] = {
1296584,
},
["Mage Frost 12.1 Class Set 2pc"] = {
1296585,
},
["Mage Frost 12.1 Class Set 4pc"] = {
1296586,
},
["Rogue Outlaw 12.1 Class Set 2pc"] = {
1296588,
},
["Rogue Outlaw 12.1 Class Set 4pc"] = {
1296589,
},
["Rogue Assassination 12.1 Class Set 2pc"] = {
1296590,
},
["Rogue Assassination 12.1 Class Set 4pc"] = {
1296591,
},
["Rogue Subtlety 12.1 Class Set 2pc"] = {
1296592,
},
["Rogue Subtlety 12.1 Class Set 4pc"] = {
1296593,
},
["Druid Balance 12.1 Class Set 2pc"] = {
1296603,
},
["Druid Balance 12.1 Class Set 4pc"] = {
1296604,
},
["Druid Feral 12.1 Class Set 2pc"] = {
1296605,
},
["Druid Feral 12.1 Class Set 4pc"] = {
1296606,
},
["Druid Guardian 12.1 Class Set 2pc"] = {
1296607,
},
["Druid Guardian 12.1 Class Set 4pc"] = {
1296608,
},
["Druid Restoration 12.1 Class Set 2pc"] = {
1296609,
},
["Druid Restoration 12.1 Class Set 4pc"] = {
1296610,
},
["Demon Hunter Havoc 12.1 Class Set 2pc"] = {
1296611,
},
["Demon Hunter Havoc 12.1 Class Set 4pc"] = {
1296612,
},
["Demon Hunter Vengeance 12.1 Class Set 2pc"] = {
1296613,
},
["Demon Hunter Vengeance 12.1 Class Set 4pc"] = {
1296614,
},
["Demon Hunter Devourer 12.1 Class Set 2pc"] = {
1296615,
},
["Demon Hunter Devourer 12.1 Class Set 4pc"] = {
1296616,
},
["Monk Brewmaster 12.1 Class Set 2pc"] = {
1296617,
},
["Monk Brewmaster 12.1 Class Set 4pc"] = {
1296618,
},
["Monk Mistweaver 12.1 Class Set 2pc"] = {
1296619,
},
["Monk Mistweaver 12.1 Class Set 4pc"] = {
1296620,
},
["Monk Windwalker 12.1 Class Set 2pc"] = {
1296621,
},
["Ritmo Ininterrupto"] = {
1296624,
},
["Shaman Elemental 12.1 Class Set 2pc"] = {
1296625,
},
["Shaman Elemental 12.1 Class Set 4pc"] = {
1296626,
},
["Shaman Enhancement 12.1 Class Set 2pc"] = {
1296627,
},
["Shaman Enhancement 12.1 Class Set 4pc"] = {
1296628,
},
["Shaman Restoration 12.1 Class Set 2pc"] = {
1296629,
},
["Shaman Restoration 12.1 Class Set 4pc"] = {
1296630,
},
["Hunter Beast Mastery 12.1 Class Set 2pc"] = {
1296631,
},
["Hunter Beast Mastery 12.1 Class Set 4pc"] = {
1296632,
},
["Hunter Marksmanship 12.1 Class Set 2pc"] = {
1296633,
},
["Hunter Marksmanship 12.1 Class Set 4pc"] = {
1296634,
},
["Caçador, Sobrevivência, 12.1, Conjunto de Classe, 4 pç"] = {
1296635,
},
["Evoker Augmentation 12.1 Class Set 2pc"] = {
1296637,
},
["Evoker Augmentation 12.1 Class Set 4pc"] = {
1296638,
},
["Evoker Devastation 12.1 Class Set 2pc"] = {
1296639,
},
["Evoker Devastation 12.1 Class Set 4pc"] = {
1296640,
},
["Evoker Preservation 12.1 Class Set 2pc"] = {
1296641,
},
["Evoker Preservation 12.1 Class Set 4pc"] = {
1296642,
},
["Warrior Arms 12.1 Class Set 2pc"] = {
1296643,
},
["Warrior Arms 12.1 Class Set 4pc"] = {
1296644,
},
["Warrior Fury 12.1 Class Set 2pc"] = {
1296645,
},
["Warrior Fury 12.1 Class Set 4pc"] = {
1296646,
},
["Warrior Protection 12.1 Class Set 2pc"] = {
1296647,
},
["Warrior Protection 12.1 Class Set 4pc"] = {
1296648,
},
["Death Knight Blood 12.1 Class Set 2pc"] = {
1296650,
},
["Death Knight Blood 12.1 Class Set 4pc"] = {
1296651,
},
["Death Knight Frost 12.1 Class Set 2pc"] = {
1296652,
},
["Death Knight Frost 12.1 Class Set 4pc"] = {
1296653,
},
["Death Knight Unholy 12.1 Class Set 2pc"] = {
1296654,
},
["Death Knight Unholy 12.1 Class Set 4pc"] = {
1296655,
},
["Paladin Holy 12.1 Class Set 2pc"] = {
1296656,
},
["Paladin Holy 12.1 Class Set 4pc"] = {
1296657,
},
["Paladin Protection 12.1 Class Set 2pc"] = {
1296658,
},
["Paladin Protection 12.1 Class Set 4pc"] = {
1296659,
},
["Paladin Retribution 12.1 Class Set 2pc"] = {
1296660,
},
["Paladin Retribution 12.1 Class Set 4pc"] = {
1296661,
},
["Javali de Floraluz Cruel"] = {
1296670,
1296672,
},
["Cavalgante da Bruxavil Outonal"] = {
1296724,
},
["Mortívago Cerúleo"] = {
1296731,
},
["Navalha de Lumineira Afiada"] = {
1296732,
},
["Traje de Meca de Ametista"] = {
1296734,
},
["Tanquetalhador Primeira-linha"] = {
1296756,
},
["Tanquetalhador Verde-lucro"] = {
1296758,
},
["Tanquetalhador Alto-rendimento"] = {
1296759,
},
["Tanquetalhador Especulativo"] = {
1296760,
},
["Canalizador de Lumineira Polido"] = {
1296874,
},
["Cavalgante da Bruxavil Musgosa"] = {
1296985,
},
["Cavalgante da Bruxavil do Brilho Lunar"] = {
1296986,
},
["Cavalgante da Bruxavil Escarlate"] = {
1296987,
},
["Cavalgante da Bruxavil Corada"] = {
1296988,
},
["Cavalgante da Bruxavil Carmim"] = {
1296989,
},
["Coletar Arandela Enrosca-almas"] = {
1297066,
},
["Coletar Caldeirão de Ula'tek"] = {
1297069,
},
["Contorcíneo Corrosivo"] = {
1297094,
},
["Viperiveno Volátil"] = {
1297098,
},
["Serpente da Peçonha - Roxa"] = {
1297216,
},
["Viperiveno Cáustico"] = {
1297217,
},
["Viperiveno Carmesim"] = {
1297220,
},
["Serpente da Peçonha - Branca"] = {
1297223,
},
["Viperiveno Aurífero"] = {
1297224,
},
["Esmagador de Almas Apófico"] = {
1297404,
},
["Amigo do Céu Primevo"] = {
1297405,
},
["Aniquilador Magichama"] = {
1297407,
},
["Fúria do Rapinador"] = {
1297408,
},
["Gelidus Maximus"] = {
1297417,
},
["Silento"] = {
1297418,
},
["Engolidor Torturado"] = {
1297427,
},
["R0CKY"] = {
1297523,
1297585,
},
["C3PÓ"] = {
1297638,
},
["G-05M4"] = {
1297647,
},
["Peridoto Amani Opalescente"] = {
1297679,
},
["Lápis Amani Perfurante"] = {
1297680,
},
["Granada Amani Urrante"] = {
1297681,
},
["Guarda Prismático do Rapinador"] = {
1297702,
},
["Quebra-fenda do Rapinador"] = {
1297704,
},
["Amarra-joias Miasmático"] = {
1309820,
},
["Coração Voraz de Ula'tek"] = {
1297760,
1297761,
},
["Caldeirão das Sangra-coração Vivo"] = {
1297808,
},
["Fonte de Raiva Peçonhenta"] = {
1297908,
1297911,
},
["Coletar Pinhão Ardente de Zul'Aman"] = {
1298012,
},
["Coletar Broto de Palmeira do Pântano de Zul'Aman"] = {
1298014,
},
["Coletar Raizpango Rasteira de Zul'Aman"] = {
1298016,
},
["Zatha'tek, Sopro de Corrupção"] = {
1298023,
},
["Coletar Ninhada de Ovos da Prole Nutridos"] = {
1298034,
},
["Coletar Aglomerado de Ovos da Prole Nutridos"] = {
1298036,
},
["Coletar Ovos da Prole Nutridos"] = {
1298038,
},
["Coletar Ninhada de Ovos da Prole Dormentes"] = {
1298040,
},
["Coletar Ovo da Prole Dormente"] = {
1298042,
},
["Coletar Aglomerado de Ovos da Prole Dormentes"] = {
1298048,
},
["Evocar Imersobô 8002"] = {
1298054,
},
["Jan'thrazet, a Presa Anímica"] = {
1298085,
},
["Vitória Corrosiva"] = {
1298433,
},
["Roca Pintada do Festival do Sol"] = {
1298439,
},
["Indumentária: Totens das Chamas do Festival do Sol"] = {
1298441,
},
["Coletar Simulacro do Omnium dos Andassol"] = {
1298527,
},
["Espólios Raros"] = {
1298538,
1298540,
1298542,
},
["Itens de Raide"] = {
1298543,
},
["Emético de Dezi"] = {
1298659,
},
["Esmagador de Almas Corroído"] = {
1298808,
},
["[DNT] Delete Item"] = {
1298918,
},
["Mascarar"] = {
1298957,
},
["Suporte de Troféu do Rapinador"] = {
1299034,
},
["Coletar Pepe"] = {
1299046,
},
["Viperiveno Vibrante"] = {
1299089,
},
["Coletar Cômodo Celeiro de Cerro Oeste Outonal"] = {
1299150,
},
["Coletar Cômodo Celeiro de Cerro Oeste Primaveril"] = {
1299151,
},
["Mate por Mim!"] = {
1299193,
},
["Nhek'zali"] = {
1299255,
},
["Coletar Cômodo Cozinha de Ventobravo"] = {
1299265,
},
["Colocar Bola"] = {
1299336,
},
["Tabardo da Aliança Temporário"] = {
1299384,
},
["Tabardo da Horda Temporário"] = {
1299385,
},
["Coletar Tocha de Rotação de Trambik"] = {
1299420,
},
["Coletar Plataforma de Transporte Lumivéu"] = {
1299424,
},
["Coletar Estandarte de Guerra do Soldado Fulgurante"] = {
1299426,
},
["Coletar Barricada Dourada do Defensor Fulgurante"] = {
1299429,
},
["Arsenal: Armamentos Forjados a Luz"] = {
1299505,
},
["Sinalizador de Coração de Lumivéu"] = {
1299513,
},
["Sinalizador de Recuo de Lumivéu"] = {
1299515,
1299516,
1299517,
},
["Leitor Rúnico Lumivéu"] = {
1299518,
},
["Matriz de Vidência do Tecnomante"] = {
1299519,
},
["Coletar Console Forjado a Luz do Grande Artífice Romuul"] = {
1299662,
},
["Coletar Quebra-cerco Desenergizado Forjado a Luz"] = {
1299665,
},
["Coletar Vela Devocional Amani"] = {
1299718,
},
["Coletar Velas Rituais Amani"] = {
1299720,
},
["Ilusão: Floração Solar de Verão"] = {
1299923,
},
["Presaceleste de Topázio"] = {
1299961,
},
["Presaceleste de Dorso Violeta"] = {
1299963,
},
["Presaceleste Esmeralda"] = {
1299965,
},
["Álcool sem Álcool"] = {
1300021,
},
["Coletar Barricada de Maruukai Larga"] = {
1300051,
},
["Pergaminho da Respiração Profunda"] = {
1300058,
},
["Pergaminho do Peixe-vela"] = {
1300069,
},
["Coletar Barricada de Maruukai"] = {
1300266,
},
["Coletar Barricada de Maruukai Afunilada"] = {
1300268,
},
["Coletar Bola Favorita de Bakar"] = {
1300270,
},
["Coletar Mesa de Madeira de Maruukai"] = {
1300272,
},
["Coletar Mesa de Banquete de Maruukai"] = {
1300274,
},
["Coletar Fogão do Chef de Maruukai"] = {
1300277,
},
["Coletar Tapete de Cochilo de Bakar"] = {
1300279,
},
["Coletar Tapete Ornado de Khanam"] = {
1300281,
},
["Coletar Tapete Ornado de Khanam Grande"] = {
1300283,
},
["Coletar Cesta de Armazenamento de Maruukai"] = {
1300285,
},
["Coletar Cesta de Armazenamento de Maruukai Aberta"] = {
1300287,
},
["Coletar Lanche de Bakar"] = {
1300289,
},
["Coletar Janta de Bakar"] = {
1300291,
},
["Coletar Comedouro e Bebedouro de Mascote"] = {
1300293,
},
["Pergaminho do Souvenir Salgado"] = {
1300536,
1300538,
1300540,
},
["A Ninhada Retorcida"] = {
1300776,
},
["Espiríleo Peçonhento"] = {
1300777,
},
["Horror Enrolado Índigo"] = {
1300778,
},
["Contórcia de Rubi"] = {
1300779,
},
["Indumentária: Induto da Fênix de Chamalvor"] = {
1300978,
},
["Coletar Ninho da Fênix de Chamalvor"] = {
1300983,
},
["Bafo Pestilento"] = {
1301070,
},
["Bafo da Ruína"] = {
1301074,
},
["Indumentária: Vestimenta do Escolhido de Jan'alai"] = {
1301099,
},
["Indumentária: Equipamento de Batalha do Escolhido de Halazzi"] = {
1301100,
},
["Indumentária: Malha de Anéis do Escolhido de Akil'zon"] = {
1301101,
},
["Indumentária: Plastrão do Escolhido de Nalorakk"] = {
1301102,
},
["Arsenal: Armamentos dos Loas"] = {
1301243,
},
["Talhasa Aqir"] = {
1301393,
},
["Ídolo de Ula'tek"] = {
1301489,
},
["Coletar Ninho de Ave Aconchegante"] = {
1301617,
},
["Coletar Incubadora de Falcodragos de Luaprata"] = {
1301691,
},
["Coletar Jaula de Mascote de Cerro Oeste"] = {
1301698,
},
["Coletar Jaula de Mascote da Encruzilhada"] = {
1301700,
},
["Coletar Jaula de Mascote Rudimentar"] = {
1301704,
},
["Coletar Aquário de Breanni"] = {
1301723,
},
["Coletar Vitória-régia Floraluz Aconchegante"] = {
1301725,
},
["Coletar Pedestal de Companheiro Leal"] = {
1301730,
},
["Cinzas Umbráticas"] = {
1301775,
},
["Corujulfo Asa de Sarça"] = {
1301817,
},
["Aprender Livro"] = {
1301850,
},
["Familiar Enfeitiçado"] = {
1301935,
},
["Coletar Urna Escamoderme Embrulhada"] = {
1301939,
},
["Coletar Urna Cicatroz Rachada"] = {
1301942,
},
["Coletar Urna Presapus Encantada"] = {
1301944,
},
["Coletar Cavalete de Armas Cicatroz"] = {
1302004,
},
["Familiar do Arquimago"] = {
1302008,
},
["Gatorramas"] = {
1302084,
},
["Gat'Thuzad"] = {
1302088,
},
["Miaukahen"] = {
1302094,
},
["Amiaubisath"] = {
1302095,
},
["Coletar Relicário Serpentino Selado"] = {
1302103,
},
["Vela de Bagata"] = {
1302216,
},
["Bálsamo de Moscas"] = {
1302221,
},
["Muco Virulento"] = {
1302577,
},
["Veneno Amaldiçoado"] = {
1302580,
},
["Gêiser de Miasma"] = {
1302600,
},
["Peste da Corrosão"] = {
1302602,
},
["Isca para Cabeça-de-cobra-de-Ula'tek"] = {
1302819,
1302820,
},
["Coletar Tenda Tortollana Tradicional"] = {
1302899,
},
["Coletar Estojo de Pergaminho Tortollano Envelhecido"] = {
1302901,
},
["Coletar Placa Tortollana Azul"] = {
1302903,
},
["Coletar Pilha de Algas Amareladas"] = {
1302905,
},
["Coletar Cavalete de Peixe Rústico"] = {
1302907,
},
["Coletar Alga Amarelada Pendurada"] = {
1302909,
},
["Lâmina Amaldiçoada de Jaktu"] = {
1303056,
},
["Contrato: Forças de Zul'jarra"] = {
1303144,
1303146,
1303151,
},
["Máscara Amani Antiga"] = {
1303320,
},
["Coletar Espada de Brinquedo de Arathor"] = {
1303363,
},
["Coletar Velas Pendentes de Kobold"] = {
1303370,
},
["Cornucópia Amani Substancial"] = {
1303407,
},
["Coleta dos Loas Substancial"] = {
1303408,
},
["Banquete de Conhecimento Substancial"] = {
1303409,
},
["Pele Descartada"] = {
1303586,
},
["Indumentária: Armadura Polida do Rapinador"] = {
1303606,
},
["Indumentária: Armadura Rústica do Rapinador"] = {
1303607,
},
["Indumentária: Armadura Elegante do Rapinador"] = {
1303608,
},
["Indumentária: Armadura Refinada do Rapinador"] = {
1303609,
},
["Coletar Tampo de Caixote de Luaprata Resistente"] = {
1303636,
},
["Coletar Candelabro Sin'dorei Misterioso"] = {
1303639,
},
["Coletar Bússola de Luaprata Dourada"] = {
1303642,
},
["Coletar Caixote de Luaprata Resistente"] = {
1303645,
},
["Coletar Jarro Sin'dorei Talhado em Pedra"] = {
1303654,
},
["Coletar Algibeira Sin'dorei Adornada"] = {
1303657,
},
["Coletar Escudo Decorativo do Cavaleiro Sangrento"] = {
1303660,
},
["Coletar Armadilha de Rede com Ganchos"] = {
1303663,
},
["Peixe de Três Olhos"] = {
1303722,
},
["Grasnador Movido a Corda Clássico"] = {
1304105,
},
["Grasnador Movido a Corda Aquático"] = {
1304106,
},
["Arsenal: Armamentos Perdidos do Rapinante"] = {
1304280,
},
["Coletar Caixão do Atendente Real"] = {
1304312,
},
["Arsenal: Armamentos Perdidos do Rapinador"] = {
1304394,
},
["Presa Pestífera Atrativa"] = {
1304469,
},
["Remanente de Enrosca-almas"] = {
1304581,
},
["Pérola Cerúlea"] = {
1304657,
},
["Pérola Pecaminosa"] = {
1304663,
},
["Pérola Âmbar"] = {
1304665,
},
["Pérola Pragatada"] = {
1304667,
},
["Pérola Empesteada"] = {
1304670,
},
["Retículo Corrosivo"] = {
1304693,
},
["Coletar Efígie com Escamas do Rapinador"] = {
1304700,
},
["Coletar Efígie com Presas do Rapinador"] = {
1304706,
},
["Coletar Busto com Presas do Rapinador"] = {
1304708,
},
["Coletar Efígie do Terror do Rapinador"] = {
1304711,
},
["Coletar Busto com Escamas do Rapinador"] = {
1304713,
},
["Coletar Busto do Terror do Rapinador"] = {
1304715,
},
["Bibelô Sinistro"] = {
1304752,
},
["Chamar Peixe de Três Olhos"] = {
1304786,
},
["Estrela Dourada Fixável"] = {
1305146,
},
["R0CKY pra Viagem"] = {
1305148,
},
["Bênção Enrolada"] = {
1305166,
},
["Prof Gear Venom Bonus (DNT)"] = {
1305168,
},
["Escamátema Pálida"] = {
1305199,
},
["Camufolha Abrasado com Crista"] = {
1305204,
},
["Camufolha Azul-turquesa com Crista"] = {
1305206,
},
["Camufolha Verdejante com Crista"] = {
1305207,
},
["Camufolha Violeta com Crista"] = {
1305209,
},
["Indumentária: Vestuário do Assassino Corvoforte"] = {
1305221,
},
["Indumentária: Vestuário do Assassino Sombrespinho"] = {
1305229,
},
["Indumentária: Vestuário do Assassino Dentessangue"] = {
1305231,
},
["Indumentária: Vestuário do Assassino do Brilho Lunar"] = {
1305232,
},
["Indumentária: Armadura de Cavaleiro da Morte do Gladiador Peçonhento de Elite"] = {
1305235,
},
["Indumentária: Armadura de Caçador de Demônios do Gladiador Peçonhento de Elite"] = {
1305236,
},
["Indumentária: Armadura de Druida do Gladiador Peçonhento de Elite"] = {
1305237,
},
["Indumentária: Armadura de Conjurante do Gladiador Peçonhento de Elite"] = {
1305238,
},
["Indumentária: Armadura de Caçador do Gladiador Peçonhento de Elite"] = {
1305239,
},
["Indumentária: Armadura de Mago do Gladiador Peçonhento de Elite"] = {
1305240,
},
["Indumentária: Armadura de Monge do Gladiador Peçonhento de Elite"] = {
1305241,
},
["Indumentária: Armadura de Paladino do Gladiador Peçonhento de Elite"] = {
1305242,
},
["Indumentária: Armadura de Sacerdote do Gladiador Peçonhento de Elite"] = {
1305243,
},
["Indumentária: Armadura de Ladino do Gladiador Peçonhento de Elite"] = {
1305244,
},
["Indumentária: Armadura de Xamã do Gladiador Peçonhento de Elite"] = {
1305245,
},
["Indumentária: Armadura de Bruxo do Gladiador Peçonhento de Elite"] = {
1305246,
},
["Indumentária: Armadura de Guerreiro do Gladiador Peçonhento de Elite"] = {
1305247,
},
["Arsenal: Armas do Gladiador Peçonhento de Elite"] = {
1305248,
},
["Indumentária: Armadura de Tecido do Escaramuçador Peçonhento"] = {
1305249,
},
["Indumentária: Armadura de Couro do Escaramuçador Peçonhento"] = {
1305250,
},
["Indumentária: Armadura de Malha do Escaramuçador Peçonhento"] = {
1305251,
},
["Indumentária: Armadura de Placa do Escaramuçador Peçonhento"] = {
1305252,
},
["Arsenal: Armas do Aspirante Peçonhento"] = {
1305253,
},
["Indumentária: Armadura de Cavaleiro da Morte do Gladiador Peçonhento"] = {
1305254,
},
["Indumentária: Armadura de Caçador de Demônios do Gladiador Peçonhento"] = {
1305255,
},
["Indumentária: Armadura de Druida do Gladiador Peçonhento"] = {
1305256,
},
["Indumentária: Armadura de Conjurante do Gladiador Peçonhento"] = {
1305257,
},
["Indumentária: Armadura de Caçador do Gladiador Peçonhento"] = {
1305258,
},
["Indumentária: Armadura de Mago do Gladiador Peçonhento"] = {
1305259,
},
["Indumentária: Armadura de Monge do Gladiador Peçonhento"] = {
1305260,
},
["Indumentária: Armadura de Paladino do Gladiador Peçonhento"] = {
1305261,
},
["Indumentária: Armadura de Sacerdote do Gladiador Peçonhento"] = {
1305262,
},
["Indumentária: Armadura de Ladino do Gladiador Peçonhento"] = {
1305263,
},
["Indumentária: Armadura de Xamã do Gladiador Peçonhento"] = {
1305264,
},
["Indumentária: Armadura de Bruxo do Gladiador Peçonhento"] = {
1305265,
},
["Indumentária: Armadura de Guerreiro do Gladiador Peçonhento"] = {
1305266,
},
["Arsenal: Armas do Gladiador Peçonhento"] = {
1305267,
},
["Arsenal: Armas do Fomentador da Guerra Peçonhento"] = {
1305272,
},
["Coletar Braseiro do Crepúsculo"] = {
1305401,
},
["Coletar Lanterna Pendente do Malte do Trovão"] = {
1305414,
},
["Coletar Caneco Dracthyr Purificado"] = {
1305431,
},
["Coletar Taça Goblínica Purificada"] = {
1305436,
},
["Coleção: Máscara Mogu"] = {
1305708,
},
["Coleção: Máscara de Bruxa"] = {
1305719,
},
["Coleção: Máscara Tol'vírica"] = {
1305740,
},
["Coleção: Máscara de Abominação"] = {
1305743,
},
["Coleção: Máscara de Sha"] = {
1305746,
},
["Coleção: Máscara de Arvoroso"] = {
1305747,
},
["Indumentária: Panóplia do Pisa-piras"] = {
1305755,
},
["Indumentária: Arnês do Espreitador das Brumas"] = {
1305756,
},
["Indumentária: Equipamento de Batalha do Cavaleiro da Tempestade"] = {
1305757,
},
["Indumentária: Plastrão do Portador do Juramento"] = {
1305758,
},
["Arsenal: Armamento Amani"] = {
1305759,
},
["Proteção dos Desenrolados"] = {
1305830,
1305837,
1305838,
},
["Coletar Incubadora de Ovos Sibilantes"] = {
1305879,
},
["Lembrancinha Esquecida"] = {
1305951,
},
["Indumentária: Indumentária da Bruxavil Invernal"] = {
1305953,
},
["Indumentária: Indumentária da Bruxavil Musgosa"] = {
1306002,
},
["Coletar Símbolo de Halazzi, Loa da Caçada"] = {
1306005,
},
["Indumentária: Indumentária da Bruxavil do Brilho Lunar"] = {
1306009,
},
["Indumentária: Indumentária da Bruxavil Escarlate"] = {
1306013,
},
["Indumentária: Indumentária da Bruxavil Outonal"] = {
1306025,
},
["Coletar Aglomerado de Estrelas-do-mar Estranhas"] = {
1306027,
},
["Coletar Vela Ritual Enrosca-almas"] = {
1306029,
},
["Coletar Caixa de Correio dos Exploradores Perdidos"] = {
1306032,
},
["Coletar Fonte das Presas Peçonhentas"] = {
1306036,
},
["Coletar Troféu Reluzente do Abismo Peçonhento"] = {
1306039,
},
["Coletar Troféu Argênteo do Abismo Peçonhento"] = {
1306041,
},
["Coletar Troféu Rebrilhante do Abismo Peçonhento"] = {
1306043,
},
["Coletar Pilar da Ilha Enrolada"] = {
1306045,
},
["Indumentária: Indumentária da Bruxavil Corada"] = {
1306050,
},
["Presacoleante"] = {
1306197,
},
["Coletar Pilar do Altar das Presas"] = {
1306276,
},
["Indumentária: Fatiota do Falcodrago Amaldiçoado por Peçonha"] = {
1306321,
},
["Indumentária: Induto do Lince Amaldiçoado por Peçonha"] = {
1306354,
},
["Indumentária: Escamas da Águia Amaldiçoada por Peçonha"] = {
1306355,
},
["Indumentária: Proteção do Urso Amaldiçoado por Peçonha"] = {
1306358,
},
["Coletar Pergaminho Tortollano Perdido"] = {
1306457,
},
["Coletar Pinheiro de Zul'Aman"] = {
1306493,
},
["Coletar Cavalete do Mestre Forjador Amani"] = {
1306559,
},
["Coletar Arpão Amani Enrolado"] = {
1306566,
},
["Coletar Lâmpada de Campo de Aeterlúmen"] = {
1306570,
},
["Coletar Lápis Amani Perfurante"] = {
1306574,
},
["Coletar Mural Amani Inscrito"] = {
1306505,
},
["Coletar Tabuleta Amani Cinzelada"] = {
1306506,
1309662,
},
["Coletar Granada Amani Urrante"] = {
1306507,
1309668,
},
["Coletar Cavalete de Couro de Cobra Esticado"] = {
1306587,
},
["Coletar Moby Empalhado"] = {
1306589,
},
["Coletar Roupa de Cama Enrolada"] = {
1306511,
},
["Coletar Saco de Tiracolo Tortollano"] = {
1306595,
},
["Coletar Lança Decorativa do Mestre Forjador Amani"] = {
1306554,
},
["Coletar Arremedo de Salpico de Peçonha"] = {
1306557,
},
["Coletar Máscara de Bagata Aguçada"] = {
1306561,
},
["Coletar Peixe da Nascente do Caos Encantado"] = {
1306564,
},
["Coletar Navio numa Garrafa de Proudmore"] = {
1306568,
},
["Coletar Saco de Dormir da Lâmina Crepuscular"] = {
1306591,
},
["Coletar Peridoto Amani Opalescente"] = {
1306598,
},
["Arsenal: Armas Amaldiçoadas por Peçonha"] = {
1306601,
},
["Ula'took"] = {
1306694,
},
["Tintura do Viajante Tortollano"] = {
1306702,
},
["Baú do Viajante Tortollano"] = {
1306703,
},
["Fogueira Compacta"] = {
1306704,
},
["Guisado Meia-concha"] = {
1306705,
},
["Memórias Antigas do Mar"] = {
1306706,
},
["Bibelô de Vidro do Mar"] = {
1306707,
},
["Poste de Luz de Vidro do Mar"] = {
1306708,
},
["Expositor Tortollano Vazio"] = {
1306709,
},
["Expositor Tortollano do Boticário"] = {
1306710,
},
["Expositor Tortollano do Pedreiro"] = {
1306711,
},
["Expositor Tortollano do Coletor"] = {
1306712,
},
["Saco de Couro Marinho"] = {
1306713,
},
["Algibeira de Couro Marinho"] = {
1306714,
},
["Tenda de Lona Tortollana"] = {
1306715,
},
["Combinar Fragmentos da Máscara de Troll Bagateiro"] = {
1306733,
},
["Coletar Mural \"Evocação de Ula'tek\""] = {
1306738,
},
["Coletar Xícara de Chá K'areshi"] = {
1306767,
},
["Coletar Cálice de Rocha Draeneico"] = {
1306771,
},
["Coletar Mural \"Fúria dos Agrilhoados\""] = {
1306832,
},
["Coletar Mural \"A Fome Desperta\""] = {
1306839,
},
["Poção do Retorno Peçonhento"] = {
1307435,
},
["Estabelecer Acampamento de Luaprata"] = {
1306929,
},
["Relembrar o Passado de Luaprata"] = {
1306938,
},
["Estandarte Ilustre do Campeão Peçonhento"] = {
1306978,
},
["Coletar Caveira de Enrosca-almas"] = {
1307311,
},
["Coletar Mandíbula de Enrosca-almas"] = {
1307313,
},
["Coletar Altar da Corrosão"] = {
1307326,
},
["Ki'clak"] = {
1307328,
},
["Pedra de Peçonha Insidiosa"] = {
1307442,
},
["Sino Emplumado"] = {
1307581,
1307582,
},
["Coletar Troféu de Caçador de Aqir"] = {
1307620,
},
["Purificador Latente"] = {
1307640,
1307641,
},
["Coldre de Machado Afiado"] = {
1307781,
},
["Limoninha"] = {
1307843,
},
["Coletar Ladrilho de Chão de Madeira Pequeno"] = {
1307851,
},
["Coletar Ladrilho de Chão de Madeira Grande"] = {
1307853,
},
["Coletar Ladrilho Triangular Pequeno de Madeira"] = {
1307855,
},
["Coletar Ladrilho Triangular Grande de Madeira"] = {
1307857,
},
["Coletar Coluna Alta e Redonda de Madeira"] = {
1307859,
},
["Coletar Coluna Baixa e Redonda de Madeira"] = {
1307861,
},
["Coletar Coluna Baixa e Quadrada de Madeira"] = {
1307863,
},
["Coletar Coluna Alta e Quadrada de Madeira"] = {
1307865,
},
["Coletar Ladrilho de Parede de Madeira Pequeno"] = {
1307867,
},
["Coletar Ladrilho de Parede de Madeira Grande"] = {
1307869,
},
["Coletar Escadaria de Madeira Larga"] = {
1307871,
},
["Coletar Escadaria em Espiral de Madeira"] = {
1307873,
},
["Rã-ponta-de-flecha"] = {
1307875,
},
["Cozinheiro de Cera das Tocas"] = {
1307900,
},
["Troço de Cavar Kobold"] = {
1307901,
},
["Concocção de Caldeirão"] = {
1307902,
},
["Troço de Sentar Kobold"] = {
1307903,
},
["Luz que Ilumina"] = {
1307904,
},
["Vela das Tocas Pequena"] = {
1307905,
},
["Acerto Crítico Amaldiçoado com Peçonha"] = {
1307906,
},
["Vela das Tocas Média"] = {
1307907,
},
["Vela das Tocas Grande"] = {
1307908,
},
["Vela das Tocas Trídia Grande"] = {
1307909,
},
["Gaiola de Vela"] = {
1307911,
},
["Tesouro Kobold Quente"] = {
1307912,
},
["Kabana do Kobold Korajoso"] = {
1307913,
},
["Caixote Kobold Macio"] = {
1307914,
},
["Corda de Mechalonga"] = {
1307917,
},
["Corda de Mechalonga Caída"] = {
1307918,
},
["Corda de Mechalonga Pendente"] = {
1307920,
},
["Maestria Amaldiçoada por Peçonha"] = {
1307923,
},
["Livro de Hora da História"] = {
1307925,
},
["Aceleração Amaldiçoada por Peçonha"] = {
1307928,
},
["Coletar Tenda de Lona Tortollana"] = {
1307947,
},
["Coletar Algibeira do Erudito Tortollano"] = {
1307950,
},
["Coletar Saco de Couro Marinho"] = {
1307953,
},
["Coletar Expositor Tortollano do Coletor"] = {
1307955,
},
["Coletar Expositor Tortollano do Pedreiro"] = {
1307957,
},
["Coletar Expositor Tortollano do Boticário"] = {
1307960,
},
["Coletar Expositor Tortollano Vazio"] = {
1307963,
},
["Coletar Poste de Luz de Vidro do Mar"] = {
1307965,
},
["Coletar Bibelô de Vidro do Mar"] = {
1307968,
},
["Coletar Memórias Antigas do Mar"] = {
1307970,
},
["Coletar Guisado Meia-concha"] = {
1307972,
},
["Coletar Fogueira Compacta"] = {
1307974,
},
["Coletar Baú do Viajante Tortollano"] = {
1307976,
},
["Coletar Tintura do Viajante Tortollano"] = {
1307978,
},
["Coletar Cozinheiro de Cera das Tocas"] = {
1307980,
},
["Coletar Troço de Cavar Kobold"] = {
1307982,
},
["Coletar Troço de Sentar Kobold"] = {
1307984,
},
["Coletar Luz que Ilumina"] = {
1307986,
},
["Coletar Vela das Tocas Pequena"] = {
1307988,
},
["Coletar Vela das Tocas Média"] = {
1307990,
},
["Coletar Vela das Tocas Grande"] = {
1307992,
},
["Coletar Vela das Tocas Trídia Grande"] = {
1307994,
},
["Coletar Gaiola de Vela"] = {
1307996,
},
["Coletar Tesouro Kobold Quente"] = {
1307998,
},
["Coletar Kabana do Kobold Korajoso"] = {
1308000,
},
["Coletar Caixote Kobold Macio"] = {
1308002,
},
["Coletar Corda de Mechalonga"] = {
1308004,
},
["Coletar Corda de Mechalonga Caída"] = {
1308006,
},
["Coletar Corda de Mechalonga Pendente"] = {
1308008,
},
["Coletar Caixote da CervaFest"] = {
1308292,
},
["Coletar Estandarte da CervaFest Tradicional"] = {
1308294,
},
["Coletar Cerca da CervaFest"] = {
1308296,
},
["Coletar Poste de Cerca da CervaFest"] = {
1308298,
},
["Coletar Guirlanda Dependurada da CervaFest"] = {
1308300,
},
["Lasca de Estilhaço das Sombras"] = {
1308559,
},
["Poção de Morte-viva Líquida"] = {
1308593,
},
["Distintivo Amaldiçoado dos Enrosca-almas"] = {
1308693,
},
["Brotos Espirituais"] = {
1308717,
},
["Cerveja do Pós-vida"] = {
1308734,
},
["Isca Inquietante"] = {
1308829,
},
["Algibeira Corroída de Fundobrões do Imersor"] = {
1308957,
},
["Coletar Vela de Cor Curiosa"] = {
1309097,
},
["Engaste do Joalheiro Peçonhento"] = {
1309139,
},
["Carinha Pequeno"] = {
1309175,
},
["Risada de Caveira"] = {
1309188,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_Book_Troll_03.M2"] = {
1309301,
},
["Cavalgante da Bruxavil Invernal"] = {
1309340,
},
["Fragmento do Escudo do Portaluz"] = {
1309434,
1309441,
},
["Coletar Colcha de Arroio da Lua Emoldurada"] = {
1309460,
},
["Coletar Cesta Floral da Fazenda dos Jansen"] = {
1309464,
},
["Coletar Cadeira de Balanço do Morro da Sentinela"] = {
1309466,
},
["Coletar Espremedor de Frutas do Pomar de Demont"] = {
1309469,
},
["Coletar Lampião de Colheita de Cerro Oeste"] = {
1309473,
},
["Coletar Sela do Estábulo de Maximiliano"] = {
1309475,
},
["Coletar Trator dos Chave-de-torque"] = {
1309477,
},
["Coletar Tapete Tecido Outonal dos Saldanha"] = {
1309479,
},
["Coletar Trio de Abóboras da Plantação do Taturana"] = {
1309481,
},
["Coletar Fileira de Milho da Fazenda dos Peçanha"] = {
1309484,
},
["Coletar Hera Sinistra de Arroio da Lua Antiga"] = {
1309486,
},
["Coletar Choupana do Fazendeiro de Cerro Oeste"] = {
1309489,
},
["Coletar Mesa de Piquenique do Morro da Sentinela"] = {
1309492,
},
["Coletar Janela de Dia de Arroio da Lua Antiga"] = {
1309494,
},
["Pacote Vinculado ao Bando de Brasões Brumosos do Herói"] = {
1309600,
},
["Pacote Vinculado ao Bando de Brasões Brumosos do Veterano"] = {
1309609,
},
["Coletar Mural \"Olhar Amaldiçoado de Ula'tek\""] = {
1309657,
},
["Coletar Barricada do Defensor Peçonhento"] = {
1309683,
},
["Justiça da Luz"] = {
1309762,
},
["Vitória Abençoada"] = {
1309827,
},
["Rastro de Halazzi"] = {
1309828,
},
["Patuá da Força de Nalorakk"] = {
1309830,
},
["Plumas de Akil'zon"] = {
1309831,
},
["Rito da Chama de Jan'alai"] = {
1309844,
},
["Signo do Eclipse Iminente"] = {
1309868,
},
["Coletar Memórias Fascinantes do Mar"] = {
1309929,
},
["Coletar Estojo de Pergaminho Tortollano Protegido"] = {
1309942,
},
["Coletar Primeiro Rascunho do Perscrutador"] = {
1309948,
},
["Isca Medonha"] = {
1310061,
},
["Chamar o Enxame"] = {
1310082,
},
["Indumentária: Vestuário Sombrio do Caçador de Bruxas"] = {
1310182,
},
["Indumentária: Vestuário Florestal do Caçador de Bruxas"] = {
1310187,
},
["Indumentária: Vestuário Ensanguentado do Caçador de Bruxas"] = {
1310188,
},
["Indumentária: Vestuário Marfim do Caçador de Bruxas"] = {
1310192,
},
["Coletar Capacho da BlizzCon"] = {
1310204,
},
["Pedra de Regresso Colmeinata"] = {
1310234,
},
["Lâmina-fênix Luminescente"] = {
1310252,
},
["Indumentária: Uniforme do Chef Executivo"] = {
1310399,
},
["Coletar Selo de Kith'ix"] = {
1310400,
},
["Tentáculo do Terror Pervertido"] = {
1310404,
1310446,
},
["Indumentária: Uniforme do Sous Chef"] = {
1310405,
},
["Indumentária: Uniforme do Chef Grelhador"] = {
1310406,
},
["Indumentária: Uniforme do Confeiteiro"] = {
1310409,
},
["Indumentária: Uniforme do Chef Molheiro"] = {
1310410,
},
["Indumentária: Uniforme do Chef de Cozinha"] = {
1310411,
},
["Verniz Peçonhento do Conquistador"] = {
1310575,
},
["Esmalte Peçonhento do Conquistador"] = {
1310578,
},
["Arsenal: Armas da Equipe de Batedores Sete"] = {
1310620,
},
["Pedra de Regresso Amaldiçoada pela Madeira"] = {
1310840,
},
["Coletar Tapete de Pele de Zevra"] = {
1310965,
},
["Coletar Tomo de Uldaman Ancestral"] = {
1311069,
},
["Coleta Estátua de Uldaman Quebrada"] = {
1311071,
},
["Indumentária: Almofre Preto do Contador de Histórias"] = {
1311548,
},
["Indumentária: Almofre Escuro do Contador de Histórias"] = {
1311549,
},
["Indumentária: Almofre Verde do Contador de Histórias"] = {
1311550,
},
["Indumentária: Almofre Carmesim do Contador de Histórias"] = {
1311552,
},
["Indumentária: Almofre Azul do Contador de Histórias"] = {
1311553,
},
["Indumentária: Almofre Marrom do Contador de Histórias"] = {
1311554,
},
["Indumentária: Almofre Branco do Contador de Histórias"] = {
1311555,
},
["Collect a Bunch of Rooms"] = {
1311707,
},
["Coletar Fio Peçonhento"] = {
1311824,
},
["Coletar Glóbulo Peçonhento"] = {
1311828,
},
["Coletar Cogumelo de Atal'Utek Pungente"] = {
1311831,
},
["Coletar Hera de Atal'Utek"] = {
1311833,
},
["Coletar Pergaminho de Parede Ritualístico Agourento"] = {
1311878,
},
["Pedra de Regresso do Criassombras"] = {
1311934,
},
["Coletar Baú Corrosivo"] = {
1311944,
},
["Coletar Lenda do Primeiro Chefe Guerreiro"] = {
1311970,
},
["Coletar Apanhador de Sonhos Imbuído em Ânima"] = {
1312186,
},
["Coletar Pilar Forjado a Luz Protegido"] = {
1312254,
},
["Coletar Holotela Forjada a Luz Decorativa"] = {
1312748,
},
["Coletar Vela de Noturnália Simples"] = {
1312906,
},
["Coletar Vela de Noturnália Encantada"] = {
1312941,
},
["Coletar Vela dos Sangra-coração"] = {
1312944,
},
["Coletar Espantalho Assustador"] = {
1312952,
},
["Coletar Lanterna de Abóbora Sorridente com Luz de Vela"] = {
1312960,
},
["Coletar Lanterna de Abóbora Sorridente Apagada"] = {
1312978,
},
["Coletar Chapéu de Bruxa com Fivela"] = {
1312990,
},
["Coletar Caveira Fulgurante de Luz Eterna"] = {
1313001,
},
["Coletar Marcações Rituais dos Sangra-coração"] = {
1313004,
},
["Coletar Estandarte dos Sangra-coração Agourento"] = {
1313006,
},
["Coletar Apanhador de Ruínas dos Sangra-coração Elaborado"] = {
1313008,
},
["Coletar Apanhador de Ruínas dos Sangra-coração"] = {
1313011,
},
["Coletar Estandarte Forjado a Luz Pendente"] = {
1313036,
},
["Coletar Holotorre Forjada a Luz"] = {
1313038,
},
["Coletar Holobarricada Forjada a Luz"] = {
1313040,
},
["Coletar Holoparapeito Forjado a Luz"] = {
1313042,
},
["Coletar Holoescudo Forjado a Luz"] = {
1313045,
},
["Coletar Altar Trabalhado em Pedra Dourado"] = {
1313048,
},
["Coletar Forja da Luz Rebrilhante"] = {
1313050,
},
["Coletar Luminária de Argunita Pendente"] = {
1313052,
},
["Coletar Arandela de Argunita"] = {
1313054,
},
["Coletar Luminária de Argunita de Chão"] = {
1313056,
},
["Coletar Bancada de Trabalho do Artífice de Eredath"] = {
1313058,
},
["Coletar Armazenamento de Cristal de Argunita"] = {
1313060,
},
["Coletar Suprimento de Argunita Bruta"] = {
1313062,
},
["Coletar Suprimento de Argunita Entalhada"] = {
1313064,
},
["Coletar Lata Forjada a Luz Cintilante"] = {
1313066,
},
["Coletar Mó Forjada a Luz Rebrilhante"] = {
1313068,
},
["Coletar Sinalizador de Recuo Forjado a Luz"] = {
1313070,
},
["Coletar Painel de Controle Forjado a Luz"] = {
1313073,
},
["Coletar Réplica da Coroa do Triunvirato"] = {
1313075,
},
["Coletar Cristal de Argunita Dourado"] = {
1313077,
},
["Coletar Cristal de Argunita Celadão"] = {
1313079,
},
["Coletar Cristal de Argunita Ametista"] = {
1313081,
},
["Coletar Ladrilho de Empirita Reforçado"] = {
1313083,
},
["Coletar Rolo de Teceluma Decorativo"] = {
1313085,
},
["Coletar Anel-mana Solar"] = {
1313087,
},
["Coletar Estandarte Forjado a Luz Cerimonial"] = {
1313089,
},
["Coletar Mesa de Trabalho de Eredath"] = {
1313091,
},
["Coletar Chapéu de Bruxa Araneiforme"] = {
1313159,
},
["Coletar Balde de Pegar Maçãs"] = {
1313172,
},
["Coletar Lanterna de Abóbora Estridente com Luz de Vela"] = {
1313175,
},
["Coletar Lanterna de Abóbora Ôgrica com Luz de Vela"] = {
1313177,
},
["Coletar Balde de Doces Cheio"] = {
1313179,
},
["Coletar Lanterna de Abóbora Estridente Apagada"] = {
1313181,
},
["Coletar Lanterna de Abóbora Ôgrica Apagada"] = {
1313184,
},
["Coletar Marcações Rituais dos Sangra-coração Elaboradas"] = {
1313186,
},
["Coletar Altar dos Sangra-coração Agourento"] = {
1313188,
},
["Coletar Círculo de Pedra dos Sangra-coração"] = {
1313190,
},
["Coletar Estandarte dos Sangra-coração"] = {
1313192,
},
["Coletar Efígie dos Sangra-coração Iminente"] = {
1313216,
},
["Esmagador Entalhado em Pedra"] = {
1313280,
},
["Saltador do Sonho Outonal"] = {
1313284,
},
["Vigilante de Madeira Pata Sombria"] = {
1313363,
},
["Coletar Pepe Espantalho"] = {
1313383,
},
["Coletar Cabeça do Cavaleiro Horrenda"] = {
1313385,
},
["Indumentária: Vestuário do Contrabandista Drustvar"] = {
1313434,
},
["Indumentária: Vestuário do Contrabandista Marítimo"] = {
1313435,
},
["Indumentária: Vestuário do Contrabandista das Docas"] = {
1313436,
},
["Indumentária: Paramentos de Patrulheiro da Aldeia"] = {
1313437,
},
["Punhado de Balas"] = {
1313454,
},
["Coletar Animumelo Feério"] = {
1313595,
},
["Indumentária: Colete Outono do Provedor"] = {
1313607,
},
["Indumentária: Traje Formal do Provedor"] = {
1313608,
},
["Indumentária: Colete Marinho do Provedor"] = {
1313609,
},
["Indumentária: Colete Carvalho do Provedor"] = {
1313610,
},
["Indumentária: Colete Acinzentado do Provedor"] = {
1313611,
},
["Indumentária: Colete Vinho do Provedor"] = {
1313612,
},
["Coletar Fachada de Celeiro de Cerro Oeste Outonal"] = {
1313651,
},
["Coletar Fachada de Celeiro de Cerro Oeste Primaveril"] = {
1313655,
},
["Coletar Janela de Noite de Arroio da Lua Antiga"] = {
1313663,
},
["Caminhante Fúngico Guarda-esporo"] = {
1313788,
},
["J'imothy"] = {
1313813,
},
["Rapidez de Akil'zon"] = {
1313862,
},
["Ferocidade de Nalorakk"] = {
1313875,
},
["Rastreador Fiel do Assassino"] = {
1314164,
},
["Padocamóvel de Motocross Fervente 4000"] = {
1314165,
},
["Padocamóvel de Motocross Fervente 4200"] = {
1314166,
},
["Padocamóvel de Motocross Fervente 4400"] = {
1314168,
},
["Padocamóvel de Motocross Fervente 4600"] = {
1314169,
},
["Mensageiro do Inquisidor"] = {
1314175,
},
["Planapavor Cinzento"] = {
1314189,
},
["Coletar Urzal Expansivo Nathriano"] = {
1314217,
},
["Coletar Urzal Bifurcado Nathriano"] = {
1314219,
},
["Coletar Raiz de Urzal Nathriano Grande"] = {
1314221,
},
["Coletar Raiz de Urzal Nathriano Pequena"] = {
1314223,
},
["Coletar Urzal Folhoso Nathriano"] = {
1314225,
},
["Coletar Sebe de Mata Nathriana"] = {
1314227,
},
["Coletar Pinheiro da Mata da Perdição Solitário"] = {
1314229,
},
["Coletar Topiaria Nathriana Esférica"] = {
1314231,
},
["Coletar Carvalho Pecamancha Nathriano"] = {
1314233,
},
["Coletar Arbusto Pecamancha Nathriano"] = {
1314235,
},
["Coletar Arbusto-garra Nathriano Luzqueimado"] = {
1314237,
},
["Coletar Raiz Nathriana Luzqueimada"] = {
1314239,
},
["Coletar Aglomerado de Heras Pecamancha Nathriano"] = {
1314241,
},
["Coletar Arbusto Pecaspeto do Charco Derradeiro"] = {
1314243,
},
["Coletar Flor de Ânima do Charco Derradeiro"] = {
1314245,
},
["Coletar Chapéu-podre Fúngico Nathriano"] = {
1314247,
},
["Coletar Rosa Nathriana Alva"] = {
1314249,
},
["Coletar Laminarbusto Nathriano Grande"] = {
1314251,
},
["Coletar Brotada de Rubirraiz Nathriana"] = {
1314253,
},
["Coletar Lanterna de Parede Anímica Feéria"] = {
1314361,
},
["Mortalha de Halazzi"] = {
1314367,
},
["Golpes de Falco"] = {
1314402,
},
["Coletar Sombrearbusto da Lua Negra Pequeno"] = {
1314477,
},
["Coletar Arbusto de Valuum Superdesenvolvido"] = {
1314479,
},
["Coletar Escama-folha do Charco Verdejante"] = {
1314481,
},
["Coletar Nenúfar Estelar Adulto"] = {
1314483,
},
["Coletar Faia Embaari"] = {
1314485,
},
["Coletar Salgueiro da Lua Negra Alvo"] = {
1314487,
},
["Coletar Floração do Pântano da Noite Agrupada"] = {
1314490,
},
["Coletar Sebe de Karabor Curvada"] = {
1314492,
},
["Coletar Sebe de Karabor Elaborada"] = {
1314494,
},
["Coletar Sebe de Karabor"] = {
1314496,
},
["Coletar Floração de Lírio da Sombra"] = {
1314498,
},
["Coletar Reluvagem do Bosque da Penumbra"] = {
1314500,
},
["Coletar Faia de Karabor"] = {
1314502,
},
["Coletar Salgueiro da Lua Negra Verdejante"] = {
1314504,
},
["Coletar Faia de Quedaluna"] = {
1314506,
},
["Coleta Bigorna Movida a Ânima"] = {
1314605,
},
["Coleta Signo Noctifeério Restaurado"] = {
1314607,
},
["Coletar Flor-lanterna Feéria"] = {
1314610,
},
["Coletar Arbusto-do-bosque Celestial"] = {
1314612,
},
["Coletar Estandarte de Guerra Vulperino"] = {
1314614,
},
["Coletar Folha-de-sonho Celestial Florescente"] = {
1314616,
},
["Coletar Mesa de Lunagalho Feéria"] = {
1314618,
},
["Coletar Lunavinha Cintilante Pequena"] = {
1314620,
},
["Coletar Caravana Vulperina de Madeira"] = {
1314622,
},
["Coletar Barricada Improvisada do Nômade Danificada"] = {
1314624,
},
["Coletar Pilha de Folhas do Bosque Selvagem"] = {
1314626,
},
["Coletar Casulo Lunagalho Feério"] = {
1314628,
},
["Coletar Samambaia do Bosque Selvagem Exuberante"] = {
1314630,
},
["Coletar Cabaça de Água Retorcida do Nômade"] = {
1314632,
},
["Coletar Lanterna de Aço do Nômade"] = {
1314634,
},
["Coletar Grelha de Fogueira de Acampamento do Nômade"] = {
1314636,
},
["Coletar Utensílios de Servir do Nômade"] = {
1314638,
},
["Coletar Almofada Vulperina Vermelha Longa"] = {
1314640,
},
["Coletar Caixa Postal Vulperina"] = {
1314642,
},
["Coletar Almofada Circular do Nômade"] = {
1314644,
},
["Coletar Pergaminho Lunagalho Feério"] = {
1314646,
},
["Coletar Forja de Aço do Nômade"] = {
1314648,
},
["Coletar Barricada Improvisada do Nômade Fortificada"] = {
1314650,
},
["Coletar Almofariz e Pilão do Nômade"] = {
1314652,
},
["Coletar Tigela de Servir com Tampa do Nômade"] = {
1314654,
},
["Coletar Tigela de Servir do Nômade"] = {
1314656,
},
["Coletar Jarro de Pedra do Nômade"] = {
1314658,
},
["Coletar Conjunto de Tigelas do Nômade"] = {
1314660,
},
["Coletar Barricada Improvisada do Nômade Reforçada"] = {
1314662,
},
["Coletar Poleiro do Urubu Vazio"] = {
1314664,
},
["Coletar Pergaminho Vulperino Fechado"] = {
1314666,
},
["Coletar Poste de Luz de Madeira do Nômade"] = {
1314668,
},
["Coletar Cabaça de Água Desgastada do Nômade"] = {
1314670,
},
["Coletar Cabaça de Água do Nômade"] = {
1314672,
},
["Coletar Mesa de Madeira do Nômade"] = {
1314674,
},
["Coletar Urna de Pedra do Nômade"] = {
1314676,
},
["Coletar Conjunto de Refeição do Nômade"] = {
1314678,
},
["Coletar Almofada Vulperina Azul"] = {
1314680,
},
["Coletar Almofada Vulperina Preta"] = {
1314682,
},
["Coletar Broto de Semente-estrela"] = {
1314684,
},
["Coletar Semente Selvagem Dormente"] = {
1314686,
},
["Coletar Caravana Vulperina Ornada"] = {
1314688,
},
["Coletar Semente Selvagem Pendente"] = {
1314690,
},
["Indumentária: Vestuário Lendário de Rexxar"] = {
1314712,
},
["Viajor Abençoado pelos Loas"] = {
1314715,
},
["Coletar Bigorna do Ferreiro da Caravana"] = {
1314719,
},
["Coletar Portão Lunagalho Feério"] = {
1314725,
},
["Coletar Árvore do Bosque Selvagem Inclinada"] = {
1314730,
},
["Coletar Hera do Bosque Selvagem Pendente"] = {
1314732,
},
["Coletar Lunagalho Celestial Exuberante"] = {
1314734,
},
["Coletar Orquídea Celestial Inclinada"] = {
1314736,
},
["Coletar Círculo Animumelo Feério"] = {
1314738,
},
["Armamentos dos Loas"] = {
1314756,
},
["Coletar Tomo do Mar"] = {
1314786,
},
["Coletar Origem do Punho de Prata"] = {
1314796,
},
["Coletar Uma Breve História dos Titãs"] = {
1314801,
},
["Indumentária: Socapa de Entidade do Assombra-bosque"] = {
1314836,
},
["Indumentária: Socapa de Entidade do Trilha-gelo"] = {
1314839,
},
["Indumentária: Socapa de Entidade Abrasada"] = {
1314840,
},
["Indumentária: Socapa de Entidade da Aparição de Gelo"] = {
1314841,
},
["Manifestação Amaldiçoada por Bagata"] = {
1315041,
},
["Couro de Ferro Ursino"] = {
1315082,
},
["Olho do Lince"] = {
1315084,
},
["Coletar Aglomerado de Trevos de Nagrand"] = {
1315126,
},
["Coletar Trigo Selvagem de Nagrand"] = {
1315128,
},
["Coletar Árvore Sentinela Jovem"] = {
1315131,
},
["Coletar Árvore Sentinela do Malho Imponente"] = {
1315133,
},
["Coletar Árvore Sentinela Errante"] = {
1315135,
},
["Coletar Carvalho da Floresta dos Espíritos Maduro"] = {
1315137,
},
["Coletar Toco de Carvalho da Floresta dos Espíritos"] = {
1315139,
},
["Coletar Raiz de Árvore Sentinela"] = {
1315141,
},
["Coletar Árvore Sentinela do Despenhadeiro Pétreo"] = {
1315143,
},
["Coletar Lírio de Kalandrios"] = {
1315145,
},
["Coletar Planta de Vagem de Aborius"] = {
1315147,
},
["Coletar Rocha Musgosa de Gordawg"] = {
1315149,
},
["Coletar Hera-coração de Nagrand"] = {
1315151,
},
["Coletar Árvore Sentinela do Celicanto"] = {
1315153,
},
["Coletar Gramado de Incineratus"] = {
1315155,
},
["Incunábulo da Matriarca"] = {
1315208,
},
["Asas da Matriarca"] = {
1315209,
},
["Coletar Solo da Floresta de Floretérnia"] = {
1315337,
},
["Zyg'ee"] = {
1315373,
},
["Balde de Pegar Maçãs"] = {
1315433,
},
["Chapéu de Bruxa Araneiforme"] = {
1315440,
},
["Coletar Piranha Importada Misteriosa"] = {
1315492,
},
["Coletar Estátua \"Orgulho de Ventobravo\""] = {
1315529,
},
["Coletar Murloc de Pelúcia Estimado"] = {
1315668,
},
["Coletar Lontruk de Pelúcia Estimado"] = {
1315670,
},
["Coletar Lontruuuuuuk de Pelúcia Estimado"] = {
1315672,
},
["Coletar Pato da Sorte de Pelúcia de Lillistrasza"] = {
1315674,
},
["Coletar Boneca de Pelúcia Estimada"] = {
1315676,
},
["Pato da Sorte de Pelúcia de Lillistrasza"] = {
1315691,
},
["Lontruk de Pelúcia Estimado"] = {
1315719,
},
["Lontruuuuuuk de Pelúcia Estimado"] = {
1315728,
},
["Murloc de Pelúcia Estimado"] = {
1315766,
},
["Coletar Pintura \"Gnoma Lisa\""] = {
1315776,
},
["Coletar Grelha de Fogo Aberto Amani"] = {
1315975,
},
["Coletar Vela de Bagata Amani"] = {
1315977,
},
["Coletar Mural Amani Ancestral"] = {
1315979,
},
["Coletar Arandela Amani Corroída"] = {
1315982,
},
["Coletar Canoa Amani Com Presas"] = {
1315984,
},
["Coletar Garrafa de Grogue de Boralus"] = {
1316040,
},
["Transformação da Mascote de Rexxar"] = {
1316093,
},
["Moeda de Reabastecimento de Valdrakken"] = {
1316100,
},
["Coletar Placa Sinalizadora Kyriana"] = {
1316161,
1316245,
},
["Coletar Hera Carmesim Arqueada"] = {
1316163,
},
["Coletar Raiz Carmesim Pervertida"] = {
1316165,
},
["Coletar Aglomerado de Chapéu-opalino de Drustvar"] = {
1316167,
},
["Coletar Toco de Carvalho Carmesim Curto"] = {
1316169,
},
["Coletar Erva-de-túmulo Murcha"] = {
1316171,
},
["Coletar Chapéu-de-prateleira de Drustvar"] = {
1316173,
},
["Coletar Pinheiro da Estrada Alta Atálgido"] = {
1316175,
},
["Coletar Samambruxa de Drustvar Exuberante"] = {
1316177,
},
["Coletar Carvalho Carmesim Dessecado"] = {
1316179,
},
["Coletar Carvalho Carmesim Grande"] = {
1316181,
},
["Coletar Carvalho de Drustvar Escarlate"] = {
1316183,
},
["Coletar Troncoespinho de Drustvar Escarlate"] = {
1316185,
},
["Coletar Toco de Carvalho de Drustvar Curto"] = {
1316187,
},
["Coletar Tapete de Folhas de Drustvar"] = {
1316189,
},
["Coletar Aglomerado de Folhas de Drustvar"] = {
1316191,
},
["Coletar Barril de Madeira-osso Aberto"] = {
1316193,
},
["Coletar Espeto Maldraxxi Ossificado"] = {
1316195,
},
["Coletar Cadeira de Encosto Alto de Madeira-osso"] = {
1316197,
},
["Coletar Cristal de Ânima Maldraxxi"] = {
1316199,
},
["Coletar Treliça de Proteção Maldraxxi"] = {
1316201,
},
["Coletar Crânio de Fera Cornífera Maldraxxi"] = {
1316203,
},
["Coletar Biblioteca do Lich Levitante"] = {
1316205,
},
["Coletar Pergaminho do Lich Suspenso"] = {
1316207,
},
["Coletar Lótus Elísio Exuberante"] = {
1316209,
},
["Coletar Cardiolótus Elísio"] = {
1316211,
},
["Coletar Coroa-régia Elísia Verdejante"] = {
1316213,
},
["Coletar Erva-de-lago Elísia Esparsa"] = {
1316215,
},
["Coletar Pluma-celeste Elísia Levada pelo Vento"] = {
1316217,
},
["Coletar Arbusto Elísio Levado pelo Vento"] = {
1316219,
},
["Coletar Celestera Elísia Pendente"] = {
1316221,
},
["Coletar Arbusto de Sinoflora Elísio Exuberante"] = {
1316223,
},
["Coletar Bulboflora Elísia"] = {
1316225,
},
["Coletar Lírio Elísio Exuberante"] = {
1316227,
},
["Coletar Salgueiro Elísio Levado pelo Vento"] = {
1316229,
},
["Coletar Espiralflora Elísia Alada"] = {
1316231,
},
["Coletar Lírio d'Água Elísio Radiante"] = {
1316233,
},
["Coletar Grama Elísia Levada pelo Vento"] = {
1316235,
},
["Coletar Fronde-celeste Elísia"] = {
1316237,
},
["Coletar Forno Kyriano Movido a Ânima"] = {
1316239,
},
["Coletar Clâmides Kyrianas Estreitas"] = {
1316241,
},
["Coletar Efígie de Mordomo Kyriano"] = {
1316243,
},
["Coletar Relicário Kyriano Rúnico"] = {
1316247,
},
["Coletar Estandarte Kyriano Cerimonial"] = {
1316249,
},
["Coletar Plataforma de Vidro Kyriana Ornada"] = {
1316251,
},
["Coletar Cavalete Alquímico dos Venthyr"] = {
1316253,
},
["Coletar Jarro de Ânima do Confessor"] = {
1316255,
},
["Coletar Estante de Livros Arqueada Pecádia"] = {
1316257,
},
["Coletar Forca do Pecador"] = {
1316259,
},
["Coletar Prisão do Pecador de Revendreth"] = {
1316261,
},
["Coletar Janela Nathriana"] = {
1316263,
},
["Coletar Cerca de Venthyr"] = {
1316265,
},
["Coletar Poste de Cerca de Venthyr"] = {
1316267,
},
["Coletar Mesa de Jantar Pecádia"] = {
1316269,
},
["Coletar Janela do Retiro Sombrio Pequena"] = {
1316271,
},
["Coletar Poça de Lava Obsidiana"] = {
1316298,
},
["Coletar Totem Gritante dos Barbatufão"] = {
1316532,
},
["Coletar Iluvelas de Ayada"] = {
1316562,
},
["Coletar Águas do Julgamento das Guardiãs"] = {
1316572,
},
["Coletar Almofariz e Pilão do Experimentador Ônix"] = {
1316633,
},
["Coletar Caixotes de Suprimentos da Liga dos Exploradores"] = {
1316635,
},
["Coletar Globo da Liga dos Exploradores"] = {
1316637,
},
["Coletar Lente de Inspeção da Liga dos Exploradores"] = {
1316639,
},
["Coletar Corda Enrolada da Liga dos Exploradores"] = {
1316641,
},
["Coletar Cantil da Liga dos Exploradores"] = {
1316643,
},
["Coletar Cartas de Conclave Goblínico Espalhadas"] = {
1316645,
},
["Coletar Baralho de Conclave Goblínico"] = {
1316648,
},
["Coletar Conjunto de Dados de Goblins & Grômulos"] = {
1316650,
},
["Coletar Dado de Quatro Faces de Goblins & Grômulos"] = {
1316652,
},
["Coletar Caixa de Suprimentos do Cartel Vazia"] = {
1316654,
},
["Coletar Placa em Forma de Escudo de Inframina Iluminada"] = {
1316656,
},
["Coletar Lanterna à Luz de Velas de Suramar Levitante"] = {
1316658,
},
["Coletar Cachepot de Arco Voltaico de Suramar"] = {
1316660,
},
["Coletar Travessa de Banquete de Suramar"] = {
1316662,
},
["Coletar Quadro de Pesquisa da Arcanista"] = {
1316664,
},
["Coletar Estátua da Tenacidade do Bosque Onírico"] = {
1316666,
},
["Coletar Estátua da Ferocidade do Bosque Onírico"] = {
1316668,
},
["Coletar Estátua do Equilíbrio do Bosque Onírico"] = {
1316670,
},
["Coletar Estátua do Recrescimento do Bosque Onírico"] = {
1316672,
},
["Coletar Arandela de Kraken de Trovamare"] = {
1316674,
},
["Coletar Grande Lustre de Dalaran"] = {
1317203,
},
["Coletar Pacote Premium, Postagem Paga"] = {
1317210,
},
["Armamento do Loa Venerado"] = {
1317337,
},
["Coletar Runa de Fogovil do Clã da Lua Negra"] = {
1317453,
},
["Coletar Runa de Estrela Negra do Clã da Lua Negra"] = {
1317455,
},
["Coletar Poste de Luz da Cidadela do Crepúsculo"] = {
1317495,
},
["Coletar Círculo de Runas do Caça-magos Lazúli"] = {
1317510,
},
["Ascendência Amaldiçoada por Peçonha"] = {
1317582,
},
["Coletar Baú do Tesouro Clássico"] = {
1317682,
},
["Coletar Fonte Zen de Pandária"] = {
1317689,
},
["Coletar Mesa de Trabalho Encantada de Ayada"] = {
1317701,
},
["Coletar Arco Embaari Ritualístico"] = {
1317707,
},
["Fragmento de Alma Heroico"] = {
1318437,
},
["Coletar Casa Pastoral Maré Sinistra Assombrada"] = {
1318594,
},
["Indumentária: Traje Comum de Veludo do Viajante"] = {
1319346,
},
["Indumentária: Traje Comum Carvão do Viajante"] = {
1319347,
},
["Indumentária: Traje Comum de Linho do Viajante"] = {
1319349,
},
["Indumentária: Traje Comum de Lã do Viajante"] = {
1319350,
},
["Indumentária: Coleção de Mantos Coloridos do Viajante"] = {
1319448,
},
["Indumentária: Galeria de Máscaras da Bruxa do Bosque Amaldiçoada"] = {
1319449,
},
["Indumentária: Casquetes Literários do Nobre"] = {
1319450,
},
["Chave Amani Arcaica"] = {
1319902,
},
["Coletar Planta-jarro de Zuldazar"] = {
1320032,
},
["Coletar Planta Armadilheira de Zuldazar"] = {
1320034,
},
["Coletar Palmeira-leque Abençoada pelos Loas"] = {
1320036,
},
["Coletar Flor Exuberante de Zuldazar"] = {
1320038,
},
["Coletar Vinha de Emboscada de Zuldazar"] = {
1320040,
},
["Coletar Hera de Estandarte de Zuldazar"] = {
1320042,
},
["Coletar Vinha-raiz de Zuldazar em Espiral"] = {
1320044,
},
["Coletar Vinha-raiz de Zuldazar Agarradora"] = {
1320046,
},
["Coletar Musgo de Parede Zanchuli"] = {
1320048,
},
["Coletar Palmeira de Zuldazar em Floração"] = {
1320053,
},
["Coletar Palmeira de Pa'kul"] = {
1320055,
},
["Coletar Flor-de-crista de Zuldazar"] = {
1320057,
},
["Coletar Árvore Coroa-de-espinhos de Zuldazar"] = {
1320059,
},
["Coletar Sortimento de Flor-de-chão de Zuldazar"] = {
1320061,
},
["Comenda da Singularidade"] = {
1320729,
},
["Estegodonte Ancestral Harmonizado"] = {
1320798,
},
["Estegodonte Ancestral Crepitante"] = {
1320801,
},
["Estegodonte da Selva Troante"] = {
1320802,
},
["Estegodonte Primevo Trovejante"] = {
1320803,
},
["Pena de Arrebatamento de Kinduru"] = {
1320854,
},
["Bumpe"] = {
1320926,
},
["Lumpe"] = {
1320950,
},
["Grumpe"] = {
1320954,
},
["Frumpe"] = {
1320959,
},
["Arremessar Laço"] = {
1320966,
},
["Amiguinho de Neve Miudinho"] = {
1320982,
},
["Engenhoca de Bengalinha Doce Movida a Pinho de Inverrrglno"] = {
1321944,
},
["Coletar O Ornamento da Meia-noite"] = {
1322033,
},
["Coletar Cama da Cabana Aconchegante"] = {
1322035,
},
["Coletar Caneca da Cabana Aconchegante"] = {
1322105,
},
["Coletar Lareira da Cabana Aconchegante"] = {
1322118,
},
["Coletar Cama de Mascote da Cabana Aconchegante"] = {
1322121,
},
["Coletar Sofá da Cabana Aconchegante"] = {
1322123,
},
["Coletar Meia da Cabana Aconchegante"] = {
1322125,
},
["Coletar Cordão de Luzes Amarelas da Cabana Aconchegante"] = {
1322127,
},
["Coletar Cortina da Cabana Aconchegante"] = {
1322129,
},
["Coletar Banheira de Hidromassagem da Geada Invernal"] = {
1322132,
},
["Coletar Trono da Geada Invernal"] = {
1322134,
},
["Coletar Sincelo Pequeno da Geada Invernal"] = {
1322136,
},
["Coletar Sincelo Grande da Geada Invernal"] = {
1322138,
},
["Coletar Pedaço de Sincelo da Geada Invernal"] = {
1322141,
},
["Coletar Boneco de Neve da Geada Invernal"] = {
1322144,
},
["Coletar Árvore Nevada da Geada Invernal"] = {
1322146,
},
["Coletar Janela Diurna da Cabana Aconchegante"] = {
1322148,
},
["Coletar Janela Noturna da Cabana Aconchegante"] = {
1322150,
},
["Coletar Cordão de Luzes Brancas da Cabana Aconchegante"] = {
1322726,
},
["Coletar Cordão de Luzes Azuis da Cabana Aconchegante"] = {
1322728,
},
["Markeet do Infinito"] = {
1323203,
},
["Coletar Escadas de Madeira em Espiral Invertida"] = {
1323264,
},
["Coletar Cortina Elegante Presa à Esquerda"] = {
1323279,
},
["Coletar Canhão da Cruzada Escarlate"] = {
1324010,
},
["Coletar Escudo do Cruzado Escarlate"] = {
1324012,
},
["Coletar Tenda de Comando da Cruzada Argêntea"] = {
1324018,
},
["Coletar Estandarte da Cruzada Escarlate"] = {
1324023,
},
["Coletar Altar da Catedral Escarlate"] = {
1324025,
},
["Coletar Bigorna Entalhada Morsana"] = {
1324027,
},
["Coletar Tenda de Campo da Cruzada Argêntea"] = {
1324029,
},
["Coletar Estantes da Biblioteca de Karazhan"] = {
1324032,
},
["Coletar Cenário de Romão e Julianne"] = {
1324037,
},
["Coletar Cenário da Chapeuzinho Vermelho"] = {
1324039,
},
["Coletar Cenário da Jornada de Doroteia"] = {
1324044,
},
["Coletar Réplica do Ancião de Pedra"] = {
1324053,
},
["Coletar Estátua de Carneiro Ammun'ari"] = {
1324065,
},
["Coletar Estátua de Falcão Rajh'ari"] = {
1324067,
},
["Coletar Estátua de Chacal Anub'ari"] = {
1324095,
},
["Coletar Fonte da Pirâmide de Ramkahen"] = {
1324104,
},
["Coletar Fonte do Pescador de Barbatana de Pérola"] = {
1324111,
},
["Coletar Fonte de Lótus Jinyu"] = {
1324113,
},
["Coletar Caixa de Correio Jinyu"] = {
1324115,
},
["Coletar Lampavinha de Barbatana de Pérola"] = {
1324119,
},
["Coletar Baú do Tesouro Azsh'ari"] = {
1324133,
},
["Coletar Berço de Ovo de Dragão Valdrakken"] = {
1324141,
},
["Coletar Ovo de Dragão Bronze Decorativo"] = {
1324146,
},
["Ovo de Dragão Negro Decorativo"] = {
1324151,
},
["Coletar Ovo de Dragão Verde Decorativo"] = {
1324153,
},
["Coletar Ovo de Dragão Vermelho Decorativo"] = {
1324155,
},
["Coletar Ovo de Dragão Azul Decorativo"] = {
1324157,
},
["Coletar Travessa do Palácio Eterno"] = {
1324159,
},
["Coletar Pilar da Biblioteca do Palácio Eterno"] = {
1324161,
},
["Coletar Poste de Luz Nazjatari de Vinha-de-coral"] = {
1324163,
},
["Coletar Boneco de Treinamento do Aspirante Kyriano"] = {
1324167,
},
["Coletar Arco do Necrolorde Maldraxxi"] = {
1324170,
},
["Coletar Fonte Noctifeéria Rúnica"] = {
1324172,
},
["Coletar Poste de Luz Venthyr Imbuído em Ânima"] = {
1324174,
},
["Coletar Arco da Passarela de Valdrakken"] = {
1324178,
},
["Coletar Arco de Vidro dos Jardins da Unidade"] = {
1324182,
},
["Coletar Arandela Nautiluz"] = {
1324377,
},
["Coletar Cicatriz de Bagata das Sangra-coração"] = {
1324519,
},
["Coletar Marcador Rúnico com Entalhe Drusto"] = {
1324521,
},
["Coletar Pilar Rúnico com Entalhe Drusto"] = {
1324523,
},
["Coletar Efígie de Vime das Sangra-coração"] = {
1324525,
},
["Coletar Mascarão de Cobre Esquerdo do Sábio das Marés"] = {
1324527,
},
["Coletar Mascarão de Cobre Direito do Sábio das Marés"] = {
1324529,
},
["Coletar Marcações de Bagata das Sangra-coração"] = {
1324532,
},
["Coletar Entalhes de Bagata das Sangra-coração"] = {
1324534,
},
["Coletar Anel de Pedra Rúnica das Sangra-coração"] = {
1324536,
},
["Coletar Vela das Sangra-coração"] = {
1324706,
},
["Coletar Apanhador de Bagata das Sangra-coração"] = {
1324709,
},
["Collect Gift Bow"] = {
1324804,
},
["Coletar Pisca-pisca de Véu de Inverno"] = {
1324808,
},
["Coletar Pisca-pisca Longo de Véu de Inverno"] = {
1324813,
},
["Coletar Presente de Véu de Inverno Branco e Grande"] = {
1324817,
},
["Coletar Meia de Véu de Inverno Costurada"] = {
1324823,
},
["Coletar Bengalinha Doce Pequena"] = {
1324828,
},
["Coletar Presente de Véu de Inverno Verde e Pequeno"] = {
1324831,
},
["Coletar Presente de Véu de Inverno Vermelho e Grande"] = {
1324833,
},
["Coletar Presente Embrulhado Vermelho e Dourado"] = {
1324835,
},
["Coletar Presente de Véu de Inverno Vermelho e Pequeno"] = {
1324839,
},
["Coletar Presente Embrulhado Verde e Pequeno"] = {
1324843,
},
["Coletar Cortinas de Teatro Almirantadas"] = {
1324845,
},
["Coletar Cortinas de Teatro Gloriosas"] = {
1324847,
},
["Coletar Cortinas de Teatro Chiques"] = {
1324849,
},
["Coletar Cortinas de Teatro Improvisadas"] = {
1324851,
},
["Coletar Cortinas de Teatro Leves"] = {
1324853,
},
["Coletar Cortinas de Teatro Estudantis"] = {
1324855,
},
["Coletar Cortinas de Teatro Tradicionais"] = {
1324857,
},
["Coletar Cortinas de Teatro Listradas"] = {
1324859,
},
["Coletar Cortinas de Teatro Arruinadas"] = {
1324861,
},
["Coletar Cortinas de Teatro Esfarrapadas"] = {
1324863,
},
["Coletar Poste de Bengalinha Doce com Corda"] = {
1324866,
},
["Coletar Corda de Bengalinha Doce"] = {
1324872,
},
["Coletar Meia de Véu de Inverno Listrada"] = {
1324874,
},
["Coletar Trenó de Inverno Ornado"] = {
1324880,
},
["Coletar Guirlanda de Véu de Inverno"] = {
1324882,
},
["Coletar Presente Embrulhado Preto e Dourado"] = {
1324885,
},
["Coletar Caixa de Presentes Preta e Dourada"] = {
1324893,
},
["Coletar Laço de Presente Roxo"] = {
1324901,
},
["Coletar Visco de Véu de Inverno"] = {
1324907,
},
["Indumentária: Kit do Caçador Errante"] = {
1325206,
},
["Raptor Esquelético Reanimado"] = {
1325226,
},
["Poção de Barreira"] = {
1326214,
},
["Coletar Vela Vermelha Festiva"] = {
1326321,
},
["Indumentária: Conjunto de Moletom do Greench Vermelho e Verde"] = {
1326630,
},
["Coletar Espelheira Amaldiçoada do Contador de Histórias"] = {
1326829,
},
["Coletar Espelheira do Contador de Histórias"] = {
1326834,
},
["Coletar Espelheira Sobrenatural"] = {
1326838,
},
["Coletar Espelheira Sanguínea"] = {
1326842,
},
["Coletar Espelheira Bagateada"] = {
1326844,
},
["Coletar Espelheira Feéria"] = {
1326846,
},
["Coletar Pepe Pena Grande"] = {
1326956,
},
["Tomo Minúsculo Bagateado"] = {
1327156,
},
["Surto de Sabedoria Narrada"] = {
1327239,
},
["Coletar Toca da Cabana Gélida"] = {
1328437,
},
["Coletar Toca da Cabana Aconchegante"] = {
1328439,
},
["Coletar Posto Avançado de Ventobravo Forjado a Luz"] = {
1329323,
},
["Indumentária: Armadura de Prata Brutal"] = {
1329374,
},
["Indumentária: Armadura de Ouro Brutal"] = {
1329391,
},
["Indumentária: Armadura de Ferro Brutal"] = {
1329413,
},
["Indumentária: Armadura de Aço Brutal"] = {
1329423,
},
["Coletar Estatueta de Renegado de Papelão"] = {
1309251,
},
["Coletar Estatueta de Humano de Papelão"] = {
1309253,
},
["Coletar Cômodo Full_Layout_HalloweenManor_Prefab_L01"] = {
1316945,
},
["Coletar Grande Mesa da Maré Sinistra"] = {
1317615,
},
["Coletar Mesa Lateral da Maré Sinistra"] = {
1317618,
},
["Coletar Cadeira de Jantar da Maré Sinistra"] = {
1317620,
},
["Coletar Sofá da Maré Sinistra"] = {
1317626,
},
["Coletar Tapete de Maré Sinistra Pequeno"] = {
1317628,
},
["Coletar Tapete da Maré Sinistra"] = {
1317630,
},
["Coletar Mesa de Centro da Maré Sinistra"] = {
1317632,
},
["Coletar Piano de Cauda da Maré Sinistra"] = {
1317634,
},
["Coletar Tentáculo da Maré Sinistra"] = {
1317640,
},
["Coletar Âncora Decorativa da Maré Sinistra"] = {
1317642,
},
["Coletar Velas Encantadas da Maré Sinistra"] = {
1317644,
},
["Coletar Lustre da Maré Sinistra"] = {
1317646,
},
["Coletar Arandela da Maré Sinistra"] = {
1317650,
},
["Coletar Candelabro da Maré Sinistra"] = {
1317653,
},
["Coletar Estante de Livros da Maré Sinistra"] = {
1317655,
},
["Coletar Alçapão da Maré Sinistra"] = {
1317657,
},
["Coletar Vela Encantada Alta da Maré Sinistra"] = {
1317660,
},
["Coletar Vela Encantada da Maré Sinistra"] = {
1317665,
},
["Coletar Vela Encantada Pequena da Maré Sinistra"] = {
1317668,
},
["Coletar Janela Maré Sinistra Noturna"] = {
1318784,
},
["Coletar Janela Maré Sinistra Diurna"] = {
1318786,
},
["Coletar Nascente Eólica"] = {
1282233,
},
["Coletar Sininhos do Moldavento"] = {
1282234,
},
["Coletar Estandarte dos Shen'dorei"] = {
1282235,
},
["Coletar Drapeado de Zefras"] = {
1282236,
},
["Coletar Travesseiro Shen'dorei Feito à Mão"] = {
1283496,
},
["Caranguejo-ermitão Morsano"] = {
1293028,
},
["Runa de Aprimoramento Juramarés"] = {
1295329,
},
["Palanquim do Sir"] = {
1266982,
},
["Indumentária: Vestes de Campo do Aventureiro Veterano"] = {
1306128,
},
["Tenda de Pesca no Gelo Morsana"] = {
1295126,
},
["Mindinho"] = {
1297823,
},
["Lady Escarlate"] = {
1267077,
},
["Espreitador do Olho"] = {
1315275,
},
["Delta"] = {
1295658,
},
["Falcão-agulha Sombrio"] = {
1299156,
},
["Indumentária: Induto do Magíster Shen'dorei"] = {
1289402,
},
["Indumentária: Induto do Pacificador Shen'dorei"] = {
1289407,
},
["Indumentária: Induto do Vidente do Céu Shen'dorei"] = {
1289417,
},
["Indumentária: Induto do Zelote Al'Aketh"] = {
1289419,
},
["Companheiro Leal do Aventureiro Veterano"] = {
1309376,
},
["Malícia Negra"] = {
1311627,
},
["Nascente Eólica Shen'dorei"] = {
1309196,
},
["Coletar Fosso de Chamas Morsano"] = {
1309118,
},
["Coletar Grelha Pendente Morsana"] = {
1309123,
},
["Coletar Cavalete de Equipamento de Pesca Morsano"] = {
1309127,
},
["Garraltiva Cerúleo"] = {
1309109,
},
["[PH] Purple Cat Mount"] = {
1309110,
},
["[PH] Brown Cat Mount"] = {
1309112,
},
["[PH] White Blue Cat Mount"] = {
1309114,
},
["Collect Coffer Chomper [DEPRECATED]"] = {
1315800,
},
["Coletar Baú Suspeito"] = {
1317813,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
