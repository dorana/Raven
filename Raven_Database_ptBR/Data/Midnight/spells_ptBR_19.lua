local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "ptBR" then return end

local spells = {
["[DNT] Black Hole Implosion"] = {
1218524,
1218690,
1219320,
},
["Bastão de Variáveis Pesadas"] = {
1218526,
1218529,
1218607,
1219455,
},
["Coletar Meleca"] = {
1218530,
},
["Banquete de Essência"] = {
1218534,
1218538,
1221013,
},
["[DNT] Ballista Fire"] = {
1218535,
},
["Estatísticas de Pontuação, Bônus"] = {
1218536,
},
["Cartas Marcadas"] = {
1218537,
1219158,
},
["Parede Protetora"] = {
1218539,
},
["Evocação de Área"] = {
1218541,
},
["Não Qualificado para o Bônus Misterioso Diário"] = {
1218542,
},
["Channel: Shadow Void Hands while Kneeling [DNT]"] = {
1218549,
},
["Área de Expulsão"] = {
1218552,
1218557,
1219466,
1219471,
1224082,
1246113,
},
["Tigela de Comida"] = {
1218559,
1218571,
1218572,
1218580,
1218611,
1218628,
1218629,
1218630,
1218634,
1218637,
},
["[DNT] Object Interact Spell - Content 016 - Ballista - Load"] = {
1218560,
},
["Impacto da Balista Sureki"] = {
1218561,
},
["Necroarraia Laçada"] = {
1218562,
1218578,
},
["Conversation Aura: Talk/Point/Roar [DNT]"] = {
1218564,
},
["Soltar Bastão de Variáveis Pesadas"] = {
1218565,
1218570,
1218573,
1218608,
1218615,
1219344,
1219345,
},
["Marisco da Inframina"] = {
1218567,
},
["[DNT] Skitterling Aura - Has Missile"] = {
1218579,
},
["Lasso: Area Trigger Dummy"] = {
1218581,
},
["[Do not use]Shadow Corruption"] = {
1218584,
1227278,
1238444,
},
["Cortador de Energia"] = {
1218586,
1218593,
1218668,
1218669,
1237084,
1246104,
1247381,
},
["Kareshi Kutter Cosmetic Spell"] = {
1218591,
},
["[DNT] Charge to Ballista"] = {
1218594,
},
["[DNT] Load Ballista"] = {
1218597,
},
["Bobina Elétrica Experimental"] = {
1218600,
1218704,
1218706,
1219081,
1221324,
},
["[DNT] Ballista Missiles"] = {
1218602,
},
["Abraço Gelado da Morte"] = {
1218603,
},
["Alma Vacilante"] = {
1218614,
},
["Artilharia Sombria"] = {
1218621,
1218633,
1219000,
1219002,
},
["Palco"] = {
1218622,
},
["Matriz de Deslocamento"] = {
1218625,
1218626,
1227910,
},
["Alma Esgarçada"] = {
1218627,
},
["Foguetes da Desordem"] = {
1218631,
1218696,
},
["Remover a Barreira"] = {
1218640,
},
["[DNT] Xal'atath - Barrier"] = {
1218641,
},
["Chest Picker [DNT]"] = {
1218642,
1218670,
1218671,
1218672,
1218673,
1218674,
1218675,
},
["Pedras-sangrentas"] = {
1218692,
1218698,
},
["Criar Pedra-sangrenta"] = {
1218702,
},
["Hipercarregado"] = {
1218708,
},
["Nunca Pare de Explodir"] = {
1218712,
},
["Adrenalina Explosiva"] = {
1218713,
},
["Marca-passo Improvisado de Cequatrum"] = {
1218714,
},
["Se Pá Para de Explodir"] = {
1218715,
},
["Escotilhas de Chamas de K.U.-J.O."] = {
1218716,
1219410,
},
["Expelindo"] = {
1218717,
},
["Indumentária: Paramentos dos Mortos Escolhidos"] = {
1218718,
1218719,
1218720,
1218721,
},
["Indumentária: Correntes Coletadas de Karazhan"] = {
1218734,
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
["Positivado"] = {
1218999,
},
["[DNT] Pick Up Missile"] = {
1219001,
},
["Viajando por Transporte Arcano"] = {
1219009,
1219119,
1241535,
1241544,
},
["Negativado"] = {
1219011,
},
["Aplicar Aura de Exibição"] = {
1219015,
},
["Passageiro no Pé-na-Tábua G-99"] = {
1219017,
},
["[DNT]Boss check stack of aura"] = {
1219023,
},
["[Do not use][DNT]Summon"] = {
1219025,
1219027,
1219028,
1219048,
1219051,
},
["Controlador de Movimento do Filtro Arcano"] = {
1219032,
1219033,
},
["Rolamento Quente"] = {
1219035,
},
["Warlock Affliction 11.1 Class Set 4pc"] = {
1219036,
},
["Almatrama"] = {
1219037,
1219040,
1219052,
1219053,
1239988,
},
["Fulminação Estática"] = {
1219041,
},
["Impacto Catastrófico Polarizado"] = {
1219047,
},
["[Do not use]Soul Energy"] = {
1219049,
},
["Extração coletada"] = {
1219050,
},
["Reinicialização do Circuito"] = {
1219062,
1226890,
1226891,
},
["[DNT] Prelaunch 02 Rift Event"] = {
1219064,
},
["[DNT] Prelaunch Skybox Changer"] = {
1219065,
},
["[DNT] Mouthpiece Visual State"] = {
1219067,
},
["Evocar Myi Kaa"] = {
1219070,
1228043,
},
["Brecha Abissal"] = {
1219074,
1219075,
1219078,
1219210,
1234562,
1234563,
1234811,
1234845,
},
["Evocação de Cortador"] = {
1219084,
},
["Mordida Calcinante"] = {
1219088,
1219089,
},
["[Do not use]Follow my command"] = {
1219091,
},
["Plantar Explosão"] = {
1219092,
},
["Jogar Lixeira"] = {
1219094,
1219096,
1219097,
1219116,
1219117,
},
["Lamacento"] = {
1219102,
},
["Cuca-zap de Gigazap"] = {
1219103,
},
["Curacóptero dos Sombrafuso"] = {
1219104,
1220488,
1220539,
1220592,
1220605,
1220641,
},
["Manobra Preventiva"] = {
1219122,
},
["Insetucho"] = {
1219126,
},
["Ping Striders (DNT)"] = {
1219154,
},
["Bug"] = {
1219157,
},
["Corte Estripador"] = {
1219163,
},
["Evocar Resíduo do Caos"] = {
1219167,
},
["Abismo Incessante"] = {
1219171,
},
["<DNT> area trigger summon maintain"] = {
1219177,
},
["Venham Todos"] = {
1219180,
1219181,
},
["[DNT] Ping Unit"] = {
1219186,
},
["Anunciante do Oásis"] = {
1219196,
},
["Colisão de Mi Kou"] = {
1219197,
},
["Pedido!"] = {
1219198,
},
["Olha que Gracinha!"] = {
1219202,
1219203,
},
["Urro Berserker"] = {
1219209,
1227751,
},
["Brecha da Alma"] = {
1219212,
},
["Adote um Insetucho!"] = {
1219213,
1219214,
},
["Doe!"] = {
1219215,
},
["Doe para o Oásis!"] = {
1219216,
},
["Venha para o Oásis"] = {
1219218,
},
["Venha para o Oásis!"] = {
1219219,
},
["Cena da Linha Temporal da Empreendimentos Zoando"] = {
1219220,
},
["Atomizar"] = {
1219223,
1221110,
1226334,
1246120,
1260890,
},
["Carregando Placa"] = {
1219240,
},
["Bloqueador de Mi Kou"] = {
1219251,
},
["Q4 Complete [DNT]"] = {
1219259,
},
["Canhão Arcano da Obliteração"] = {
1219263,
1219346,
1219347,
1219439,
1233999,
1252407,
},
["Flagelo dos Aspectos"] = {
1219265,
},
["Soundwave Cosmetic"] = {
1219268,
},
["Destruir Amp"] = {
1219271,
},
["Amp Destroyed"] = {
1219272,
},
["Breaking Control"] = {
1219273,
},
["[DNT] Vehicle Explodes"] = {
1219276,
1219277,
},
["Exterminador de Pragas de Gallygrana"] = {
1219278,
1219279,
1219280,
1219281,
1229331,
},
["Blindagem Experimental"] = {
1219283,
1225927,
1225928,
},
["Chamar Chegados"] = {
1219284,
},
["DEBUG Attack Speed"] = {
1219285,
},
["Controles de Gigacarga"] = {
1219287,
},
["CoT Stratholme Skip [DNT]"] = {
1219292,
},
["Último Recurso de Lixomante"] = {
1219294,
1219296,
1219301,
1219314,
},
["Carregando Barril de Combustível"] = {
1219297,
},
["Contrato de Pagamento Dobrado"] = {
1219298,
},
["Apocalixo"] = {
1219299,
},
["Nascido das Chamas"] = {
1219307,
},
["Raios Sobrecarregados"] = {
1219309,
1219311,
1219313,
1230167,
},
["Summon Shadowguard Assassin"] = {
1219310,
1219371,
1219372,
},
["Mmm, Tacos..."] = {
1219312,
},
["[DNT] Swarm Summon"] = {
1219315,
},
["Evento: Gerar Arthas"] = {
1219316,
},
["[DNT] Swarm Summon - Periodic Aura"] = {
1219317,
},
["Eletricidade Radiante"] = {
1219318,
1219319,
1219322,
1227443,
},
["Reversão de Sina"] = {
1219323,
},
["Quest Push: Ascent of the Lich King [DNT]"] = {
1219324,
},
["Pompous Mage Add Name Override [DNT]"] = {
1219327,
},
["Evocar Massa Caótica"] = {
1219328,
},
["Disparo Final de Gallygrana"] = {
1219331,
1219333,
},
["Swimming [DNT]"] = {
1219332,
},
["Pompous Mage Add Name Override Refresh [DNT]"] = {
1219335,
},
["Nulabomba - Invertida"] = {
1219336,
},
["Disfarce de Comercialista"] = {
1219339,
},
["[DNT] Sylvanas Shoots Bow - Missile"] = {
1219341,
},
["Ping para Assassino"] = {
1219349,
},
["Seta de Sucata"] = {
1219350,
},
["Resíduo de Mana Potente"] = {
1219354,
1223313,
},
["Pouso Ígneo"] = {
1219366,
1252548,
},
["Coletar Lareira de Pedra Ornada"] = {
1219380,
},
["Add Decor 81 To Storage"] = {
1219381,
},
["Foguetes de Sucata"] = {
1219384,
1219385,
1219386,
},
["Pula Peixe"] = {
1219393,
1219395,
},
["Visgo Babão"] = {
1219405,
},
["Grilhões do Senhor das Feras"] = {
1219416,
1219417,
},
["Ligas de Baixa Entropia"] = {
1219430,
},
["Holding Kaja Pack [DNT]"] = {
1219431,
},
["Translocando-se"] = {
1219433,
},
["Destacar Evidência"] = {
1219435,
},
["Add Decor 386 To Storage"] = {
1219437,
},
["Incendiários"] = {
1219438,
1219442,
1219445,
1219446,
1219447,
1219448,
},
["Matrizes Manifestas"] = {
1219449,
1219450,
1219459,
1226752,
},
["[DNT] Diruj Void Glass Explode"] = {
1219451,
},
["Sai Daqui!"] = {
1219452,
1220604,
},
["Holding Potion [DNT]"] = {
1219453,
},
["[DNT] Dismount Jump Charge"] = {
1219456,
},
["Especialidade da Casa"] = {
1219458,
},
["KCtP: Arrive at Arathi [DNT]"] = {
1219460,
},
["Cosmetic - Sleep Zzz (Breath)"] = {
1219463,
},
["Evento Repetível - Duplas da Discórdia - Placa do Zepelim"] = {
1219464,
},
["Holding Bomb Up [DNT]"] = {
1219469,
},
["Goblin Hold KajaCola [DNT]"] = {
1219473,
1224479,
1224542,
},
["Garras de Fissura"] = {
1219482,
1219535,
},
["[DNT]Disapproval of the Crowd"] = {
1219489,
1219490,
},
["Beber Gosma"] = {
1219492,
1219497,
},
["Weapons Visual [DNT]"] = {
1219498,
},
["Cancelar Conversa no Tour"] = {
1219502,
},
["Silhueta Sombria"] = {
1219514,
},
["Revolution Waiver [DNT]"] = {
1219525,
},
["Impressionante"] = {
1219527,
},
["[DNT]Chromatic Dragon Sleep Aura"] = {
1219530,
},
["Saraivada Erradicante"] = {
1219531,
1219532,
1219605,
1219607,
1219611,
1229387,
1229761,
1229762,
1241142,
1249211,
},
["Zagaia de Amarração"] = {
1219536,
1219537,
1219704,
1220671,
1220691,
1221542,
1221544,
1221561,
1221562,
1231852,
1234857,
1234860,
1236126,
1236130,
1239487,
1244459,
},
["Golpe de Travessia"] = {
1219542,
1220384,
1220386,
1220390,
1220427,
1220468,
1227137,
1227142,
1227144,
1227148,
1227152,
1227900,
1227918,
1228501,
1239281,
1240810,
1242061,
1242085,
},
["Lançamento Reverso: Desafio"] = {
1219546,
},
["[DNT] Challenge"] = {
1219547,
},
["Repeatable Event - Dastardly Duos - Spotlight - Bunny"] = {
1219556,
},
["[DNT] Achievement Disqualified"] = {
1219559,
},
["Act 1 - Q05 - Stay Awhile RP Chat Bubble [DNT]"] = {
1219560,
},
["Corporealizar"] = {
1219561,
},
["[DNT] Void Dissolve Out 3 sec"] = {
1219562,
},
["[DNT] Void Power Tracker"] = {
1219564,
},
["[DNT] Void Power - Summon Missile"] = {
1219565,
},
["[DNT] Void Power - On Death, Cast Summon X(Points) Times"] = {
1219582,
},
["[DNT] Void Power - Target Creature Dest"] = {
1219583,
},
["<DNT> Package"] = {
1219589,
},
["Trilha do Códice de Tinta"] = {
1219592,
},
["[DNT] Void Power Credit"] = {
1219593,
},
["[DNT] Void Power Visual"] = {
1219594,
},
["<DNT> Delay"] = {
1219595,
1219621,
1219622,
1219624,
1219695,
1220726,
1226751,
},
["[DNT] Void Power - Summon Void Orb"] = {
1219596,
},
["Revés Abissal"] = {
1219598,
1219599,
},
["Buzina"] = {
1219600,
1219601,
1219602,
1219603,
1219604,
},
["Aumentado por Ve'nari"] = {
1219606,
1219610,
1219615,
1219625,
},
["Botão de Saída de Emergência"] = {
1219608,
},
["Puxada de Gancho"] = {
1219612,
1251320,
},
["11.2.9 - Housing Endeavors - Gather Dragon Isles - (JKM)"] = {
1219619,
},
["Farrapão Patafofa"] = {
1219626,
},
["Grimório Companheiro"] = {
1219629,
1303857,
},
["[DNT] Summon Broodlings"] = {
1219635,
},
["[DNT] Send Event: Q04a+b Accepted"] = {
1219644,
},
["Alvo do Revés"] = {
1219645,
1219649,
},
["[DNT] Cosmetic - Chair Missile"] = {
1219651,
},
["Weather Test"] = {
1219653,
1257561,
},
["[DNT] Cosmetic - Lightning Strike"] = {
1219654,
},
["Ponche \"à Prova de fogo\""] = {
1219656,
},
["Abandon Accept - Flying Segment"] = {
1219659,
},
["[DNT] NI Underway"] = {
1219660,
},
["Refrigerante \"à Prova de Choque\""] = {
1219665,
},
["Teleporte para Acampamento"] = {
1219666,
},
["[DNT] AICast - Stabilizing"] = {
1219668,
},
["Fora do Curso"] = {
1219672,
},
["Summon Lash'ir [DNT]"] = {
1219677,
},
["Maintain Summon: Lash'ir [DNT]"] = {
1219681,
},
["[DNT] Delayed Zone Aura Updater"] = {
1219683,
},
["Autômato Energizado"] = {
1219687,
1223364,
},
["Lenda da Pedra-chave Obtida"] = {
1219688,
},
["Fail - Visual [DNT]"] = {
1219689,
},
["Fail - Message [DNT]"] = {
1219691,
},
["Enter Phase Diving"] = {
1219692,
},
["<DNT> Start Task"] = {
1219694,
},
["[DNT] NI - Desolace"] = {
1219697,
},
["Sob o Poder Dela"] = {
1219699,
},
["Exit Phase Diving"] = {
1219701,
1233909,
},
["Port to Camp (visual on porter)"] = {
1219702,
},
["Bode de Montaria Negro Mosqueado"] = {
1219705,
},
["Iniciar Arthas"] = {
1219709,
1285801,
},
["Raio Carregado"] = {
1219712,
1237033,
},
["Repeatable Event - Dastardly Duos - Port to Camp (prompt)"] = {
1219714,
},
["Batendo de Frente"] = {
1219717,
},
["Celeridade Lazúli"] = {
1219723,
},
["Buscando..."] = {
1219725,
},
["Custódio do Om"] = {
1219730,
1219735,
},
["Act 2 - Q03 - Devouring Seeker - Searching for Enemies 01 [DNT]"] = {
1219734,
},
["Trigger KC after delay [DNT]"] = {
1219738,
},
["[DNT] Cancel Play Scene due to mountup"] = {
1219739,
},
["Queda do Caos"] = {
1219746,
1253304,
1256301,
1256302,
1256322,
1258880,
1258881,
1258882,
1258883,
1266786,
1269160,
},
["[DNT] Scattered Rubbish"] = {
1219750,
1219765,
},
["Tim's Test Aoe Spell"] = {
1220373,
},
["11.2.7 - Horde Housing District - Test Endeavor - Reset Gather Quest - (JKM)"] = {
1220374,
},
["Distraindo"] = {
1220376,
1220377,
},
["[DNT] Warrant Flyer"] = {
1220378,
1220383,
1220387,
1221185,
1222132,
},
["Revés Cristalino"] = {
1220379,
1227542,
},
["Fire Bolt (DNT)"] = {
1220380,
},
["[DNT] Energy"] = {
1220385,
1228866,
1230196,
1305046,
},
["Revelação Caótica"] = {
1220388,
1220389,
1220393,
},
["Cho Co'quente"] = {
1220391,
},
["Revés Estilhaçante"] = {
1220394,
1220395,
1227376,
1239848,
},
["[DNT] Piloting Scouting Creature - Maintain"] = {
1220402,
1231304,
},
["[DNT] Piloting Scouting Creature - Summon"] = {
1220403,
1231306,
},
["[DNT] Override Name: Brave Revolutionary"] = {
1220404,
},
["[DNT] Override Name: Darkfuse Riotsquasher"] = {
1220405,
},
["[DNT] Piloting Scouting Creature - Flight Aura"] = {
1220412,
},
["Cosmetic - Frozen Anim Book Read, top only"] = {
1220414,
},
["Turboacionamento"] = {
1220415,
},
["[DNT] Return to Locus Point"] = {
1220417,
},
["Ethereal Anim Replacement [DNT]"] = {
1220440,
},
["Repeatable Event - Dastardly Duos - Gravestone"] = {
1220444,
},
["[DNT] Bag Counter - Purple"] = {
1220450,
},
["[DNT] Bag Counter - Green"] = {
1220455,
},
["[DNT] Bag Counter - Blue"] = {
1220458,
},
["Lixo Pútrido da Lixomestra"] = {
1220481,
1220483,
},
["Ataque Sobrecarregado"] = {
1220482,
1220485,
},
["Protocolo: Expurgar"] = {
1220487,
1220489,
1220512,
1220553,
1220554,
1220555,
1220589,
1220610,
1220618,
1220981,
1220982,
1224074,
1224205,
1224282,
1224296,
1224305,
1224420,
1228077,
},
["Pilhador do Cartel Xy"] = {
1220493,
},
["Edifício em Erupção"] = {
1220494,
1220500,
},
["Cancelar Bolhas de Altaforja"] = {
1220495,
},
["Cancelar Bolhas de Orgrimmar"] = {
1220504,
},
["Brutalidade Gritante"] = {
1220506,
},
["Safanão Abissal!"] = {
1220508,
1220644,
},
["Spellbook Death Replacement (DNT)"] = {
1220509,
},
["[DNT] Quest - Delay Aura"] = {
1220522,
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
["Cena da Linha Temporal de Mais Sangue Negro"] = {
1220527,
},
["[DNT] Z2 Quest Accept"] = {
1220528,
},
["[DNT] Timer - Pause Aura"] = {
1220530,
},
["Aí É Demais"] = {
1220531,
1220590,
},
["Bomba de Fragmentação Instável"] = {
1220541,
1220544,
1220549,
1220551,
1221224,
1228266,
},
["[DNT] RDDelve: Teleport"] = {
1220547,
},
["[DNT] RDDelve: Fade to Black"] = {
1220548,
},
["[DNT] Apply Stacking Buff - Monsters Only"] = {
1220569,
},
["Empanturrado de Tribulações"] = {
1220570,
1220572,
},
["[DNT] Apply Void Power Tracking Buff - Players Only"] = {
1220571,
},
["[DNT] Void Power Applicator"] = {
1220573,
1266007,
},
["Coletar Pilar Interno Arredondado de Orgrimmar"] = {
1220575,
},
["Coletar Pilar Interno Quadrado de Orgrimmar"] = {
1220576,
},
["Desafiar Torentia"] = {
1220583,
},
["Para Estepes Ardentes"] = {
1220587,
},
["[DNT] Debug - Empty Amp Power"] = {
1220593,
},
["Cancel Activation Auras [DNT]"] = {
1220597,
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
["Act 2 - Q07 - Portation Tag Area Trigger [DNT]"] = {
1220607,
},
["Consumir Signo"] = {
1220609,
1220766,
},
["Poder Bronze"] = {
1220615,
},
["Poção Pega"] = {
1220616,
},
["[DNT] Torentia Key Cosmetic"] = {
1220619,
},
["Up na Lata"] = {
1220620,
},
["Garrafa de Invisibilidade"] = {
1220621,
1234058,
},
["Consumir Signo de Torentia"] = {
1220622,
},
["Ampola da Cura"] = {
1220625,
},
["11.1 Raid - Undermine - Boss - Arena - Mechasaur - Sound Crusher"] = {
1220628,
},
["11.1.5 Repeatable Event - Dastardly Duos - Potion - Goblet"] = {
1220629,
},
["Kill Credit Timer 03 [DNT]"] = {
1220631,
},
["M.A.G.N.O. Spawn [DNT]"] = {
1220633,
},
["Channel: Cosmic Void Beam to Target Control Metal [DNT]"] = {
1220634,
},
["Escaneamento de Identidade"] = {
1220636,
1220638,
1220709,
1223908,
},
["Clone de Identidade"] = {
1220639,
},
["Caos Rasgado"] = {
1220640,
},
["Pedras-chave Resilientes"] = {
1220643,
},
["Marcado para \"Reciclagem\""] = {
1220648,
},
["Areia Horrenda do Tempo"] = {
1220660,
},
["Areias do Tempo Horrendas"] = {
1220661,
1220690,
1232931,
},
["Lealdade Corrupta"] = {
1220663,
},
["Batida Sobrecarregada"] = {
1220664,
1220665,
},
["Flamestrike [DNT]"] = {
1220667,
1220673,
},
["[DNT] Cosmetic Weapon Enchant"] = {
1220676,
},
["Pedido de Comida Pego"] = {
1220681,
},
["11.1.5 Repeatable Event - Dastardly Duos - Ordered Food - 01"] = {
1220682,
},
["11.1.5 Repeatable Event - Dastardly Duos - Ordered Food - 02"] = {
1220688,
},
["11.1.5 Repeatable Event - Dastardly Duos - Ordered Food - 03"] = {
1220689,
},
["11.1.5 Repeatable Event - Dastardly Duos - Order Food - 01"] = {
1220692,
},
["11.1.5 Repeatable Event - Dastardly Duos - Order Food - 02"] = {
1220695,
},
["11.1.5 Repeatable Event - Dastardly Duos - Order Food - 03"] = {
1220696,
},
["[DNT] Eject Tarbonara"] = {
1220698,
},
["[DNT] Eject Landro"] = {
1220699,
1221737,
},
["[DNT] Eject End Ping"] = {
1220705,
},
["[DNT] Cosmetic Broker Nervous"] = {
1220710,
},
["[DNT] Undermine: Play IGC"] = {
1220713,
},
["[DNT] Teleport High Roller Suite"] = {
1220718,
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
["Glifo Arcano Volátil"] = {
1220727,
},
["Act 2 - Q08 - Cancel Quest Auras by Label [DNT]"] = {
1220728,
},
["Pedra de Regresso Explosiva"] = {
1220729,
},
["Scene Delay [DNT]"] = {
1220730,
1229054,
},
["[DNT] Devouring Host - Control Metalled"] = {
1220734,
1233171,
1233202,
1252514,
1278076,
1279587,
},
["Revivificação Misteriosa"] = {
1220736,
},
["[DNT] Singed"] = {
1220737,
},
["Barreira Potencializada"] = {
1220739,
1220755,
1220758,
1221107,
},
["O Reciclador"] = {
1220752,
1220757,
1221313,
},
["Urso Equipado"] = {
1220753,
},
["Lembrancinha de Torq"] = {
1220759,
1220760,
},
["Latas do Mecaengenheiro"] = {
1220761,
},
["[DNT] Cool Move"] = {
1220762,
1232022,
},
["Detonação do Mandante"] = {
1220763,
},
["Lembrança de Flarendo"] = {
1220767,
1220768,
},
["Balão de Bate-papo de RP de Gasganete MBB"] = {
1220771,
},
["Evocar Lorde Vil"] = {
1220773,
},
["[DNT] Terminas Scry"] = {
1220774,
},
["Resisting Vesheen's Power - Send Event for Assist Arator Boss Whisper [DNT]"] = {
1220775,
},
["[DNT] Terminas Trap - Jump"] = {
1220778,
},
["Bomba com Manilhas Autotravantes"] = {
1220781,
1220784,
1220791,
},
["[DNT] Woozy"] = {
1220782,
},
["[DNT] Terminas Trap - Teleport + Credit"] = {
1220783,
},
["<DNT> Valid for Rewards"] = {
1220785,
},
["Baú de Gorjeta Socialmente Esperada"] = {
1220786,
},
["Baú de Gorjeta Generosa"] = {
1220787,
},
["Baú de Gorja Extravagante"] = {
1220789,
},
["Act 2 - Q08 - Resisting Vesheen's Power - Player Version 02 - Apply to Arator [DNT]"] = {
1220793,
},
["<DNT> Delay Procedural"] = {
1220794,
},
["<DNT> Delay T3"] = {
1220795,
},
["<DNT> Delay T4"] = {
1220796,
},
["<DNT> Delay T5"] = {
1220797,
},
["<DNT> Delay T6"] = {
1220798,
},
["<DNT> Delay T7"] = {
1220799,
},
["<DNT> Delay T8"] = {
1220800,
},
["<DNT> Delay T9/16"] = {
1220801,
},
["<DNT> Delay T10"] = {
1220802,
},
["<DNT> Delay T11"] = {
1220803,
},
["<DNT> Delay T12"] = {
1220804,
},
["<DNT> Delay T13"] = {
1220805,
},
["<DNT> Delay T14"] = {
1220806,
},
["[DNT] Toolbox Thrown"] = {
1220807,
1220831,
},
["<DNT> Delay T17"] = {
1220808,
},
["<DNT> Delay T18"] = {
1220809,
},
["<DNT> Delay T19"] = {
1220810,
},
["<DNT> Delay T20"] = {
1220811,
},
["<DNT> Delay T22"] = {
1220812,
},
["<DNT> Delay T23"] = {
1220813,
},
["<DNT> Delay T24"] = {
1220814,
},
["<DNT> Delay T25"] = {
1220816,
},
["<DNT> Delay T26"] = {
1220817,
},
["<DNT> Delay T27"] = {
1220818,
},
["<DNT> Delay T28"] = {
1220819,
},
["<DNT> Delay T30"] = {
1220820,
},
["<DNT> Delay T32"] = {
1220821,
},
["<DNT> Delay T33"] = {
1220822,
},
["<DNT> Delay T34"] = {
1220823,
},
["<DNT> Delay T36"] = {
1220824,
},
["<DNT> Delay T37"] = {
1220825,
},
["<DNT> Delay T38"] = {
1220826,
},
["<DNT> Delay T39"] = {
1220827,
},
["<DNT> Delay T40"] = {
1220828,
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
["Derretimento do Controle"] = {
1220846,
},
["Aguardando"] = {
1220847,
},
["Arroxeado"] = {
1220849,
},
["Esverdeado"] = {
1220851,
},
["Act 2 - Q08 - Cancel Resisting Vesheen's Power - Player Version 02 - Apply to Arator [DNT]"] = {
1220852,
},
["Ácaro-do-lixo Faminto"] = {
1220857,
},
["Limpar Aparência do Jogador"] = {
1220860,
},
["[DNT] Teleport Aquarium"] = {
1220861,
},
["Balão de Bate-papo de RP de Grimla VAU"] = {
1220863,
},
["[DNT] Arena Force Reaction - Unfriendly"] = {
1220865,
},
["C.H.A.T.A."] = {
1220870,
1221183,
},
["Conflagração Misteriosa"] = {
1220872,
},
["[DNT] Player in Arena"] = {
1220875,
},
["[DNT] High Stacks"] = {
1220878,
},
["[DNT] Med Stacks"] = {
1220879,
},
["[DNT] Low Stacks"] = {
1220880,
},
["[DNT] Incorporeal"] = {
1220887,
1299285,
},
["Talho com Salto"] = {
1220889,
},
["Suprachoque Misterioso"] = {
1220895,
},
["Suprachoque"] = {
1220896,
},
["Act 2 - Q09 - Stay Awhile RP Chat Bubble [DNT]"] = {
1220898,
},
["[DNT] Ready Spellcast"] = {
1220964,
1252369,
1252370,
1252371,
},
["[DNT] Void Craft"] = {
1220974,
1251803,
},
["[DNT] Attack Barge"] = {
1220975,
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
["Atagelo"] = {
1220993,
},
["[DNT] Attack Barge - Periodic"] = {
1220995,
},
["[DNT] Holiday Hat"] = {
1221003,
1221004,
1221009,
},
["RP Chat Bubble on Soul-Scribe [DNT]"] = {
1221005,
},
["Sismofarpas Misteriosas"] = {
1221007,
},
["Sismofarpas"] = {
1221008,
},
["Soul-Scribe Stay Awhile Heard [DNT]"] = {
1221011,
},
["Sismofarpa"] = {
1221014,
},
["Canalizar: Raio Arcano ao Alvo"] = {
1221015,
1252706,
1270441,
},
["Canalizar: Capturar Sombra com Arcano"] = {
1221018,
1239085,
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
["Canalizar: Infundir Área com Arcano"] = {
1221023,
},
["Prisão Etérea Capturada"] = {
1221024,
},
["Act 2 - Q10 - Maw Gateway used 04 - Clone Arator in the Maw [DNT]"] = {
1221025,
},
["Marca da Tempestade de Fogo"] = {
1221028,
},
["Don't Follow Me (DNT)"] = {
1221038,
},
["Despawn Self [DNT]"] = {
1221043,
},
["Clear Quest [DNT]"] = {
1221045,
1221046,
1221047,
1221048,
1221406,
1244513,
},
["Act 2 - Q10 - Maw Gateway used 03 - Detect PC Movement Aura [DNT]"] = {
1221049,
},
["[DNT] Legion Remix Off"] = {
1221053,
},
["[DNT] Rest - Boar"] = {
1221054,
},
["[DNT] Attack Barge - Impact"] = {
1221055,
},
["Pacotinho de Jaka em Falta"] = {
1221059,
},
["Act 2 - Q08 - Arator - Spawn E - Ready2H State w/Observer Condition [DNT]"] = {
1221062,
},
["11.2 K'aresh - Campaign - Ch3 - Q6b - Wastelander Camp - Energy Pylon - VFX (MDE)"] = {
1221064,
},
["11.1.5 Repeatable Events - Dastardly Duos - Send Mailer"] = {
1221066,
},
["Zap Visual"] = {
1221067,
},
["Act 2 - Q10 - Maw Gateway 01 - AICast [DNT]"] = {
1221068,
},
["Act 2 - Q10 - Maw Gateway 03 - Dummy After Teleport Visual [DNT]"] = {
1221070,
},
["<DNT> Cancel Crate Carrying"] = {
1221072,
},
["Tirar Fofoca a Limpo"] = {
1221077,
},
["Sistema de Trânsito EXTREMO"] = {
1221078,
1221102,
1221138,
},
["Verniz do Conquistador Precioso"] = {
1221088,
},
["Esmalte do Conquistador Precioso"] = {
1221091,
},
["Seduzir"] = {
1221101,
},
["Lintel Sprocket Cosmetic"] = {
1221108,
},
["[DNT] Rolling Rubbish"] = {
1221109,
},
["11.1.5 Repeatable Event - Dastardly Duos - Ordered Food 99 (spell)"] = {
1221111,
},
["Lintel Sprocket Dismount"] = {
1221112,
},
["Hambúrguer Carnudo"] = {
1221113,
},
["Peixe com Camarão \"Desafiador\""] = {
1221114,
},
["11.1.5 Repeatable Event - Dastardly Duos - Eat Food 3 (Hot Dog)"] = {
1221115,
},
["Pernil Carnudo"] = {
1221116,
},
["Bolo de Fã"] = {
1221117,
},
["11.1.5 Repeatable Event - Dastardly Duos - Ordered Food 98 (spell)"] = {
1221125,
},
["[DNT]Machine go Melee"] = {
1221127,
},
["[DNT]time to spawn melee"] = {
1221128,
},
["[DNT]time to spawn range"] = {
1221129,
},
["K'arroc Resplandecente"] = {
1221132,
},
["[DNT] Food Destroyed Credit"] = {
1221140,
},
["Lama Ritual Ressonante"] = {
1221145,
},
["Eco da Lama"] = {
1221146,
1221151,
},
["[DNT] Captive Freed"] = {
1221148,
},
["Pegar Ferradura"] = {
1221153,
1221157,
1221158,
1221159,
},
["Protótipo do A.S.M.R."] = {
1221155,
},
["Areia Rodopiante"] = {
1221161,
1221164,
1221165,
},
["Metamorphosis Duration"] = {
1221169,
},
["Lintel Sprocket Callouts"] = {
1221175,
},
["Ferradura Amaldiçoada"] = {
1221176,
},
["[DNT] Dummy: Ping Spell"] = {
1221177,
},
["[DNT] Sewers: Threat Drop"] = {
1221178,
},
["[DNT] Sewers: Blocker Aura"] = {
1221182,
},
["Surto de Sabedoria Misteriosa"] = {
1221184,
},
["Masmorra da Série"] = {
1221188,
},
["Evento Repetível - Duplas da Discórdia - Pontuação - Durante a Luta"] = {
1221189,
},
["RP Chat Bubble on Arator [DNT]"] = {
1221193,
1261227,
},
["[DNT] Rapid Fire"] = {
1221197,
1221198,
},
["[DNT] Win"] = {
1221201,
1253290,
},
["Equipamento de Segurança de Zo'kita"] = {
1221202,
1221271,
1221273,
},
["[DNT] Get Ready"] = {
1221203,
1221204,
},
["Aura Autoajustável de Midnight"] = {
1221208,
},
["Arena Approach RP - Gorilla [DNT]"] = {
1221209,
},
["Arena Approach RP - Mecha [DNT]"] = {
1221210,
},
["Arena Approach Visual - Sky Darken [DNT]"] = {
1221211,
},
["[DNT] Show Temp Houses Housing"] = {
1221218,
},
["Ativação do Sr. IMERSOR"] = {
1221220,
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
["Seu Monstro..."] = {
1221232,
},
["A Fiandeira"] = {
1221233,
1238123,
1259730,
},
["O General"] = {
1221234,
1238125,
1259734,
},
["O Vizir"] = {
1221235,
1238126,
1259735,
},
["Comenda dos Fios Cortados"] = {
1221237,
1238127,
1259728,
},
["Missão Mundial da Inframina"] = {
1221239,
},
["[DNT] Debug - Blowout Knockback"] = {
1221240,
},
["Estocada da Tempestade"] = {
1221241,
1221242,
1221246,
1221247,
1221258,
},
["Forjando Escudo"] = {
1221243,
},
["Traveling Gold 05 (DNT)"] = {
1221245,
},
["Add Phase Capacitor (DNT)"] = {
1221249,
},
["Add Arcane Filter (DNT)"] = {
1221252,
},
["Add Quad-lateral Bypss System (DNT)"] = {
1221253,
},
["Add Screws (DNT)"] = {
1221254,
},
["[DNT] Ethereal Barrel"] = {
1221257,
},
["Trigger Remove Phase (DNT)"] = {
1221263,
},
["Explorador da Inframina"] = {
1221265,
},
["Futum"] = {
1221268,
},
["Chefes Mundiais"] = {
1221269,
},
["Pegar Fruta Zo'kita"] = {
1221279,
},
["Evento Repetível - Duplas da Discórdia - Pontuação - Bônus Pós-luta"] = {
1221280,
},
["Trigger Remove Filter  (DNT)"] = {
1221303,
},
["Trigger Remove Bypass  (DNT)"] = {
1221304,
},
["Trigger Remove Screw (DNT)"] = {
1221305,
},
["Trigger Arcane Filter Visual (DNT)"] = {
1221306,
},
["Trigger Bypass Visual (DNT)"] = {
1221307,
},
["Tornozeleiras Elevadas"] = {
1221308,
},
["Flying High [DNT]"] = {
1221310,
},
["Trigger Screw Visual (DNT)"] = {
1221311,
},
["Ping Fans (DNT)"] = {
1221346,
},
["Ping Fans Start (DNT)"] = {
1221349,
},
["Bioimpressão I"] = {
1221350,
1221397,
1221398,
},
["Electric Missile [DNT]"] = {
1221351,
},
["Canalizar: Feixe do Caos ao Alvo"] = {
1221352,
1237344,
1245876,
1253987,
1258135,
},
["Indumentária: Mais Esperto da Cidade"] = {
1221358,
},
["Lavada Recentemente"] = {
1221374,
},
["Ficha Oficial do Gallagio"] = {
1221381,
},
["Caixote de Suprimentos da Inframina"] = {
1221382,
},
["[DNT] Undermine Countdown Widget"] = {
1221387,
},
["Bioimpressão II"] = {
1221399,
1221400,
},
["Vínculo do Arauto do Caos"] = {
1221401,
1221411,
},
["Cosmetic Cast [DNT]"] = {
1221412,
},
["Smoking [DNT]"] = {
1221419,
},
["[DNT] Summon Warp Stalkers"] = {
1221423,
1221424,
1221425,
},
["Sentindo a Sorte"] = {
1221429,
1243749,
},
["[DNT] Ping Barge for Damage"] = {
1221436,
},
["[DNT] Barge Damage Self"] = {
1221438,
},
["[DNT] Spawn H 2 loop"] = {
1221442,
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
["[DNT] Player is Drifting"] = {
1221447,
},
["[DNT] Spawn Unbound Soul"] = {
1221450,
},
["Guard Cleanup [DNT]"] = {
1221457,
1221461,
},
["[DNT] Spawn H loop 1"] = {
1221462,
},
["[DNT] Spawn M loop 2"] = {
1221463,
},
["Muito Prazer, Um Beijo e Um Queijo?"] = {
1221472,
},
["[DNT] Feed Rat"] = {
1221473,
},
["Passo Fantasma"] = {
1221474,
1221475,
1238129,
},
["Surto K'areshi"] = {
1221478,
1239229,
1242857,
},
["[DNT] Destroy Documents Visual"] = {
1221481,
1221482,
},
["[DNT] Arcing Energy"] = {
1221485,
1221615,
},
["[DNT] Bronze Orb - Loot"] = {
1221489,
},
["Chamuscado pela Vileza"] = {
1221490,
},
["[DNT] Create Vigor Orb"] = {
1221505,
1221506,
},
["[DNT] Create Bronze Orb"] = {
1221508,
1221509,
1235853,
1235854,
},
["Aura do Jogador Rumo às Lendas"] = {
1221512,
},
["[DNT] Drop Loot"] = {
1221513,
1235849,
},
["Mandar pra Dentro!"] = {
1221516,
},
["Gênero Fluido"] = {
1221521,
},
["Cara de Hob"] = {
1221522,
},
["[DNT] Q04a + b Accepted - Send Event"] = {
1221523,
},
["Modo Rato"] = {
1221524,
},
["Cosmetic Aura [DNT]"] = {
1221525,
},
["Ritual Errático"] = {
1221532,
1221533,
1221536,
1244414,
1244415,
1244468,
1291762,
1291763,
},
["[DNT] Voluntary Barge Exit"] = {
1221537,
},
["[DNT] Create Shirt"] = {
1221538,
},
["Scrubbing Floor (w/ brush + bubbles) (Elf)"] = {
1221539,
},
["Lodo Horroroso"] = {
1221543,
},
["Despawn Timer [DNT]"] = {
1221545,
},
["Bombardeio da Alma"] = {
1221556,
1221558,
1221559,
1236385,
},
["Black Blood Hold [DNT]"] = {
1221557,
},
["Implexo da Alma"] = {
1221563,
1221565,
1236327,
1236376,
},
["[DNT] Ejection"] = {
1221564,
},
["Ping Grimla [DNT]"] = {
1221568,
1221570,
},
["[DNT] - Dummy"] = {
1221608,
},
["Vigor Infinito"] = {
1221613,
1250231,
},
["[DNT] Ready for Clone"] = {
1221616,
},
["Despertar Fungos"] = {
1221622,
1221756,
1221758,
1221901,
1300034,
1300035,
},
["Cogumelinho"] = {
1221639,
},
["Apresentando Prova"] = {
1221643,
},
["Alleria Shoot [DNT]"] = {
1221663,
},
["[DNT] Spawn FX"] = {
1221673,
},
["Salto do Caçador"] = {
1221676,
},
["Lança Altaluz"] = {
1221677,
1221678,
1221692,
1221696,
1221705,
1221706,
1221748,
},
["Salto do Espreita-longe"] = {
1221679,
1222183,
1229369,
},
["[DNT] Visual - Projection"] = {
1221681,
},
["Onboarding Training Spell Grants Kill Credit (DAS)"] = {
1221682,
},
["Apresentar Prova"] = {
1221683,
},
["Tanquetalhador Empreendedor"] = {
1221694,
},
["Ping Ethereals [DNT]"] = {
1221711,
},
["Disparo de Praga"] = {
1221717,
},
["[DNT] Root"] = {
1221718,
1231835,
1252880,
1256112,
},
["Consertando Transmogrificador"] = {
1221719,
},
["Onboarding Training Spell Starts Convo (DAS)"] = {
1221723,
},
["[DNT] Vehicle Ejection Visual"] = {
1221740,
1221741,
1221743,
1221744,
1221752,
},
["[DNT] Spawn Visuals - Swarmer"] = {
1221767,
1300030,
},
["Pura Fofura"] = {
1221768,
},
["Derrubar Caixote"] = {
1221775,
},
["Punho Pútrido"] = {
1221781,
1222289,
},
["Pústulas Estilhaçantes"] = {
1221787,
1222278,
1281443,
},
["Arcobalista Abençoada pelo Sol"] = {
1221809,
1221810,
1221811,
1221812,
1221816,
1259676,
},
["Onboarding Training Spell Applies Invisible Buff (DAS)"] = {
1221814,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (1) Periodic Sound Trigger - Traffic Flyby - High"] = {
1221822,
1227337,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (2) Periodic Sound Spell - Traffic Flyby - High"] = {
1221827,
1227336,
},
["Evento Repetível - Duplas da Discórdia - Confirmar Contagem Regressiva"] = {
1221842,
},
["Evento Repetível - Duplas da Discórdia - Começar Contagem Regressiva"] = {
1221846,
},
["Pegar Sela"] = {
1221859,
},
["[DNT] Hitstop Knockback"] = {
1221864,
},
["[DNT] Hitstop"] = {
1221865,
},
["Black Hole [DNT]"] = {
1221876,
},
["Pegar Bolsa"] = {
1221879,
},
["Equipamento de Cavalga-lobo Surrado"] = {
1221899,
},
["Reforço do Caos"] = {
1221908,
},
["Investigar Tapete"] = {
1221920,
},
["Mag'Guila"] = {
1221941,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (2) Periodic Sound Spell - Traffic Flyby - Mid"] = {
1221952,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (1) Periodic Sound Trigger - Traffic Flyby - Mid"] = {
1221953,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (2) Periodic Sound Spell - Traffic Flyby - Low"] = {
1221954,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (1) Periodic Sound Trigger - Traffic Flyby - Low"] = {
1221955,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (2) Periodic Sound Spell - Car Alarm"] = {
1221959,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (1) Periodic Sound Trigger - Car Alarm"] = {
1221960,
},
["Cogumelo Estilhaçante"] = {
1221965,
1221974,
1286106,
},
["E Condenar"] = {
1221973,
},
["Chamado Fúngico"] = {
1221990,
1263092,
1263094,
1263108,
},
["Repique de Esporo"] = {
1222006,
1222011,
1222037,
1222124,
1222272,
},
["Self Ultra-Slow"] = {
1222022,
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
["Espeto Cósmico"] = {
1222085,
},
["Vinhas Purulentas"] = {
1222088,
1222091,
1222122,
1222125,
},
["Arremetida Etérea"] = {
1222098,
1222100,
1222103,
1222105,
1241224,
1241355,
1296901,
1298673,
},
["Tornado Arco-íris"] = {
1222126,
1222128,
1222131,
1222133,
1222152,
},
["Vinhas Estrebuchantes"] = {
1222129,
},
["Sono da Vida Selvagem no Distrito de Moradia da Horda"] = {
1222146,
},
["Lógica"] = {
1222154,
},
["Alimentação da Vida Selvagem no Distrito de Moradia da Horda"] = {
1222156,
},
["Trabalho da Vida Selvagem no Distrito de Moradia da Horda"] = {
1222157,
},
["Clarão de Vinheta de Teste"] = {
1222170,
},
["[DNT] See Sky Rings"] = {
1222174,
},
["[DNT] No Sky Rings"] = {
1222175,
},
["Pústulas Putrefatas"] = {
1222176,
1222284,
},
["Curtindo a Boca-livre"] = {
1222178,
},
["Check Bind (DNT)"] = {
1222186,
},
["Cólera do Devorador"] = {
1222232,
1224005,
1226269,
1226330,
1226367,
1226539,
1226768,
1245575,
1245578,
},
["Lodoso"] = {
1222245,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (2) Periodic Sound Spell - Distant Horns"] = {
1222252,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (1) Periodic Sound Trigger - Distant Horns"] = {
1222253,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (2) Periodic Sound Spell - Tire Skid"] = {
1222257,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (1) Periodic Sound Trigger - Tire Skid"] = {
1222258,
},
["Crescimento Esporádico"] = {
1222264,
1222279,
1222513,
1295050,
},
["Amante da Natureza"] = {
1222265,
1287960,
},
["[DNT] Visual Hit React"] = {
1222267,
},
["Tocar a Buzina!"] = {
1222275,
1223284,
1223285,
1223287,
1223288,
1223289,
},
["Nuvesporo"] = {
1222286,
1222306,
1243167,
1243169,
1263307,
},
["Ritual Fúngico"] = {
1222311,
1222316,
1222353,
1222405,
},
["Torrente Instável"] = {
1222329,
},
["<DNT> Delay T15"] = {
1222340,
},
["Pancada Pútrida"] = {
1222352,
1222368,
1222369,
},
["Travessia"] = {
1222356,
1228095,
1228105,
1228230,
1228231,
1235864,
1242358,
1242636,
1244913,
1245786,
},
["Foguete Planador Remodelado"] = {
1222357,
1222358,
},
["Cancel Stormwind TP (DNT)"] = {
1222359,
},
["Check Mount (DNT)"] = {
1222363,
1248597,
},
["Provocar Parasita"] = {
1222371,
1222382,
1222519,
},
["Respire Fundo!"] = {
1222380,
1222381,
1222745,
},
["Idle: Ready1H"] = {
1222384,
},
["Fretes e Remessas: Prova de Tempo"] = {
1222388,
},
["Fretes e Remessas: Sequência de Trabalhos"] = {
1222389,
},
["Cabeça Maioral: Mag'Guila"] = {
1222408,
1225932,
},
["Fungo"] = {
1222409,
},
["Cuspe Infestado"] = {
1222470,
},
["Success Heal [DNT]"] = {
1222489,
},
["Cogumelo da Ruína Estilhaçante"] = {
1222495,
},
["Vazando Fluido"] = {
1222510,
1222514,
1222515,
},
["Aparo de Pintura"] = {
1222534,
},
["Tapa de Tentáculo"] = {
1222539,
},
["Cosmetic - Chef Hat (Cockroach) [DNT]"] = {
1222544,
},
["Cogumelos do Estrondo"] = {
1222566,
1222586,
1222594,
},
["NOVA Batata Quente Goblínica"] = {
1222622,
1222637,
},
["Saiu pela Culatra!"] = {
1222639,
},
["Garra Grandiosa"] = {
1222642,
},
["Cogumelo do Estrondo"] = {
1222654,
1222661,
},
["[DNT] Broker Portal Closed"] = {
1222656,
},
["Fertilização Cruzada"] = {
1222684,
},
["Aura Tóxica"] = {
1222692,
1222693,
1247420,
1247423,
},
["Frenesi Assassino"] = {
1222698,
},
["Agitação Fúngica"] = {
1222718,
1222719,
1222730,
},
["Fight Ring [DNT]"] = {
1222725,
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
["Start Random Private Conversation [DNT]"] = {
1222742,
},
["Postura de Combate de Agarrões"] = {
1222744,
},
["Score Counter - 1 [DNT]"] = {
1222748,
},
["Score Counter - 2 [DNT]"] = {
1222749,
},
["Score Counter - 3 [DNT]"] = {
1222750,
},
["Placar"] = {
1222751,
},
["Remover Ponto"] = {
1222754,
},
["Cascata de Caos"] = {
1222755,
1222756,
1222758,
1227247,
},
["Adicionar Ponto"] = {
1222757,
},
["[DNT] Time of Day Tracker"] = {
1222781,
},
["Onboarding Training Spell Starts Convo and Kill Credit (DAS)"] = {
1222790,
},
["[DNT] Cosmetic Immune Aura"] = {
1222797,
},
["[DNT] Day Night Aura"] = {
1222798,
},
["[DNT] Day Night Aura - Day"] = {
1222799,
},
["[DNT] Day Night Aura - Night"] = {
1222801,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (2) Periodic Sound Spell - Engine Rev"] = {
1222825,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (1) Periodic Sound Trigger - Engine Rev"] = {
1222826,
},
["Mordidas Frenéticas"] = {
1222827,
1222828,
1311850,
},
["Bobinas Sobrecarregadas"] = {
1222831,
1222842,
1222846,
},
["Cachorro-quente Descartável"] = {
1222833,
},
["Grelha Descartável"] = {
1222834,
},
["Hambúrguer Descartável"] = {
1222835,
1224444,
1224445,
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
["[DNT] Cosmetic Molotov"] = {
1222854,
1222855,
1222859,
1222864,
},
["<DNT> Delay T21"] = {
1222857,
},
["Goblin Hold KajaCola + Sit [DNT]"] = {
1222866,
},
["RP Cena 13 Acidente de Tanque de Guerra Destruído"] = {
1222869,
},
["Flutuador de Foguete - Edição Limitada"] = {
1222880,
},
["RP Cena 13 Salto de Tanque de Guerra"] = {
1222881,
},
["Flutuador de Cálice de Bebida Artesanal"] = {
1222884,
},
["Flutuador de Beef Wellington de Origem Orgânica"] = {
1222888,
},
["Inspect Wrench [DNT]"] = {
1222889,
1225622,
1225625,
},
["<DNT> Arrow to Destination - T29"] = {
1222890,
},
["<DNT> Delay T29"] = {
1222892,
},
["<DNT> Cancel Arrow to Destination - T29"] = {
1222893,
1233055,
},
["Safety Detection (DNT)"] = {
1222898,
},
["Pray [DNT]"] = {
1222900,
},
["Kill Credit: Trash Jumped On (ERW)"] = {
1222902,
},
["Jump on Trash - Proc [DNT]"] = {
1222903,
},
["Jump on Trash - Boss Emote [DNT]"] = {
1222904,
},
["Teleport - Excavation Site 9 - (DNT)"] = {
1222905,
},
["Teleport - Sidestreet Sluice - (DNT)"] = {
1222906,
},
["Blessing [DNT]"] = {
1222908,
},
["Paixão do Caos"] = {
1222911,
1222914,
1222927,
1255741,
1255742,
1271618,
1271644,
1271646,
1271672,
1277482,
},
["Paixão do Caos Esgotada"] = {
1222915,
},
["Rato Agarrado"] = {
1222916,
1222917,
1222918,
1222919,
1222920,
},
["Paixão do Caos Inefável"] = {
1222921,
},
["Paixão do Caos Enaltecida"] = {
1222926,
},
["Fragmento de Aéter"] = {
1222947,
},
["Sonhos de Freya"] = {
1222954,
},
["Foguezuns de Mimiron"] = {
1222955,
},
["[DNT] Go Home"] = {
1222956,
1224953,
},
["Pascal, o Cãozinho Maravilha"] = {
1222968,
},
["Visualizador Ótico Harmonizado a Bichos"] = {
1222969,
},
["Definir Elmo 01"] = {
1222973,
},
["Disfarce de Murloc Verde"] = {
1222978,
},
["Disfarce de Raposa Cinzenta"] = {
1222979,
},
["Disfarce de Tubarão Cinzento"] = {
1222980,
},
["Cascata Estilhaçante"] = {
1222999,
},
["Abraço de K'aresh"] = {
1223000,
1227001,
},
["<DNT> Random Line"] = {
1223003,
},
["[DNT] Set Energy & Run Replacement"] = {
1223005,
},
["Erupção na Toca"] = {
1223006,
1223007,
1223008,
1226289,
1226290,
1226291,
1227777,
1227779,
1227789,
},
["Teleporte para Acampamento (do Domo)"] = {
1223011,
},
["Mergulho Aéreo"] = {
1223012,
1223013,
1326525,
1326531,
},
["Sobrecarga de Planta Imbuída"] = {
1223014,
},
["Ocioso: Pronto FL"] = {
1223015,
},
["Generic: Dest Knockback - Heavy"] = {
1223017,
},
["Pistão de Salto Sísmico de Carga Única"] = {
1223018,
},
["Indumentária: Coleção de Malte do Trovão"] = {
1223019,
},
["Assalto Perverso"] = {
1223027,
1223029,
1223169,
},
["[DNT] Cancel Conversation!"] = {
1223028,
},
["[DNT] Broker Portal Open"] = {
1223035,
},
["Cartão de Recompensas de Fidelidade do Gallagio"] = {
1223041,
},
["K'arroc com Escudo Caótico"] = {
1223044,
},
["[DNT] Personal Phase Aura"] = {
1223050,
},
["[DNT] Phase Transition - Pt 03c - Vehicle Jump Charge"] = {
1223051,
},
["[DNT] Arena Phase Transition - Begin"] = {
1223053,
},
["Diagrama Detalhado"] = {
1223055,
},
["Turbina Arcana"] = {
1223056,
1232673,
},
["[DNT] Terminas Void Grab"] = {
1223057,
},
["Lanterna de Rua"] = {
1223058,
},
["[DNT] Arena Phase Transition - IN - Alleria"] = {
1223059,
},
["Taco de Bombabola"] = {
1223060,
},
["[DNT] Arena Phase Transition - IN - Alleria - Jump Charge 02"] = {
1223061,
},
["[DNT] Phase Transition - Pt 04 - Knockback from Vehicle"] = {
1223063,
},
["Fim do Expediente"] = {
1223067,
},
["[DNT] Phase Transition - OUT"] = {
1223070,
},
["[DNT]Adds Self Buff"] = {
1223074,
1223259,
},
["[DNT] Despawn Burrow"] = {
1223091,
},
["Evocar Nêmesis"] = {
1223092,
1223094,
1223107,
},
["Corrida com a Bomba"] = {
1223093,
},
["Descontrole Estilhaçante"] = {
1223096,
1225203,
},
["Floração da Tranquilidade"] = {
1223099,
1223101,
},
["Sanguispinho"] = {
1223104,
1223135,
},
["[DNT] Bomb Explosion"] = {
1223105,
1253985,
},
["Raizeroth"] = {
1223106,
1223137,
},
["[DNT] Interrupt Transform on Combat"] = {
1223113,
},
["[DNT] Challenge Torentia Override"] = {
1223115,
},
["[DNT] Material Creation - Small"] = {
1223116,
1223117,
1223118,
1223127,
1258044,
1258053,
1258239,
1258241,
},
["[DNT] Enter Follower Dungeon"] = {
1223125,
1223241,
1228110,
},
["Folhargêntea"] = {
1223129,
1223138,
},
["Poder de Strom'kar"] = {
1223131,
},
["Lírio de Mana"] = {
1223132,
1223139,
},
["Sobrecarregar Golem"] = {
1223133,
1231176,
},
["[Do not use]Soul Eruption"] = {
1223134,
1223143,
1223152,
1223153,
1223199,
1223200,
1223203,
1223495,
1223502,
1225607,
1225654,
},
["Plantas Exuberantes"] = {
1223140,
},
["RTC Complete [DNT]"] = {
1223142,
1224207,
1235137,
},
["Folhargêntea Exuberante"] = {
1223146,
},
["Floração da Tranquilidade Exuberante"] = {
1223148,
},
["Lírio de Mana Exuberante"] = {
1223149,
},
["Raizeroth Exuberante"] = {
1223150,
},
["Sanguispinho Exuberante"] = {
1223151,
},
["Miasma Entrópico"] = {
1223160,
1225327,
},
["Raiva Divina"] = {
1223161,
1223163,
},
["Ram Racing Vehicle [DNT]"] = {
1223162,
},
["Carga de Caos"] = {
1223164,
},
["Pra Durar"] = {
1223170,
1248358,
},
["Máscara Sem-rosto da Nêmesis"] = {
1223175,
1223189,
1223195,
},
["<DNT> Hide Breakneck Icon (LQM)"] = {
1223176,
},
["Entropic Conjunction NOT USED"] = {
1223177,
},
["Terror do Deserto"] = {
1223187,
},
["Rasgar Fiação"] = {
1223188,
},
["Terror da Noite"] = {
1223191,
},
["Oblívio Envolvente"] = {
1223196,
1223202,
1235042,
1235045,
1239650,
},
["Picada de Caos"] = {
1223205,
1223206,
1223343,
},
["Conjunção Entrópica"] = {
1223209,
1223517,
1225938,
1228155,
1230610,
1240562,
1246806,
},
["Despawn Lava Pools [DNT]"] = {
1223214,
},
["[DNT] Vehicle Blocker Aura"] = {
1223218,
},
["Pulso de Energia Descontrolado"] = {
1223219,
},
["Combo Event Push [DNT]"] = {
1223230,
1223625,
1223708,
1235613,
1258678,
1258679,
},
["Lodo Arcano"] = {
1223234,
1223235,
},
["Explosão Descontrolada"] = {
1223238,
},
["Grande Explosão da Torreta"] = {
1223239,
},
["Plantar Semente de Midnight"] = {
1223244,
},
["Arma de Dedo Tempestira"] = {
1223254,
},
["Arma de Oferenda"] = {
1223258,
},
["Sede de Poder"] = {
1223260,
1269942,
1279206,
},
["Corrupção Ascendente"] = {
1223261,
1223290,
1227032,
},
["Fúria Descontrolada do Guardião da Terra"] = {
1223270,
},
["[DNT] Create Artifact Trait Tree Config"] = {
1223273,
},
["[DNT] Quest GENERIC"] = {
1223275,
},
["[DNT] Scouting Report Event + Conv"] = {
1223280,
},
["[DNT] Screen Effect: Fade to Black"] = {
1223286,
1231868,
},
["Alto e Bom Som"] = {
1223292,
},
["Orbes Gravíticos"] = {
1223298,
1263982,
1310025,
},
["Romper Encanamento"] = {
1223302,
},
["Dá um Tempo!"] = {
1223304,
},
["<DNT> Honk Tracker"] = {
1223305,
},
["[DNT] Creature - Summon T0"] = {
1223308,
1242670,
1242984,
1243514,
},
["[DNT] Ping Creature"] = {
1223310,
1284056,
},
["[DNT] Jump to Ground"] = {
1223322,
1266294,
1284938,
},
["Vínculo Inquebrável"] = {
1223323,
1298446,
},
["[DNT] Land Spell"] = {
1223326,
1266291,
1268781,
1286693,
1302729,
},
["RP Chat Bubble on Decimus [DNT]"] = {
1223331,
},
["Aposta Eletrostática"] = {
1223332,
1223410,
},
["[DNT] Clear Void Power Auras"] = {
1223333,
},
["[DNT] Q04b - Ping Captive"] = {
1223338,
},
["Em um Falcostruz"] = {
1223345,
},
["Cancelar Falcostruz"] = {
1223346,
},
["[DNT] Terminas Trap - Jump - NPCs"] = {
1223356,
},
["Robô Seguidor"] = {
1223359,
},
["Override Hemet's Look [DNT]"] = {
1223361,
},
["Mau Perdedor"] = {
1223362,
},
["[DNT] Goo Aura"] = {
1223365,
1266295,
},
["Aplicando Mau Perdedor"] = {
1223378,
1223449,
1223509,
},
["Bile do Caos"] = {
1223390,
1225196,
},
["[DNT] Energy to 100"] = {
1223392,
1252214,
},
["Ativação da Floraluz"] = {
1223400,
1282188,
},
["Entrar na Batalha da Ponte"] = {
1223409,
},
["Estouro Resplandecente"] = {
1223414,
1225621,
},
["Recomposição Resplandecente"] = {
1223415,
},
["Caos Avassalador"] = {
1223416,
1232957,
1242134,
1284468,
},
["Transportar Carregamento"] = {
1223428,
},
["Q02a/b - Quest Accept Conversation [DNT]"] = {
1223429,
1235812,
},
["Sair da Batalha da Ponte"] = {
1223434,
},
["Vasculhando a Sucata"] = {
1223435,
1223438,
},
["A Natureza se Ergue"] = {
1223436,
1223441,
1223444,
},
["Terminar a Batalha da Ponte"] = {
1223439,
},
["[DNT] Light Orb Visual"] = {
1223447,
},
["Guarda Etéreo"] = {
1223453,
},
["Tratado da Sabedoria do Conselho"] = {
1223471,
1223472,
1223473,
},
["Aura da Coluna A"] = {
1223483,
},
["Aura da Coluna B"] = {
1223484,
},
["Aura da Coluna C"] = {
1223485,
},
["Aura da Coluna D"] = {
1223486,
},
["Aura da Coluna E"] = {
1223489,
},
["Aura da Coluna F"] = {
1223493,
},
["[DNT]Soul Eruption"] = {
1223500,
},
["[DNT] Scry Override Aura"] = {
1223501,
},
["[DNT] Cancel Scrying Auras + Teleport"] = {
1223505,
1231332,
},
["[DNT] Scrying Flight Path"] = {
1223507,
},
["Desposicionador de Franco-atirador \"Inofensivo\" XG"] = {
1223510,
1223511,
},
["[DNT] Scrying Creature Visual"] = {
1223512,
},
["Porta-tocha"] = {
1223514,
1266113,
1266627,
},
["11.1.5 Repeatable Event - Dastardly Duos - Order Food - 04"] = {
1223519,
},
["11.1.5 Repeatable Event - Dastardly Duos - Order Food - 05"] = {
1223520,
},
["[DNT] Ping Eggs"] = {
1223525,
},
["[DNT] Show Temp Neighborhood Buildings"] = {
1223528,
},
["[DNT] Stop The Music"] = {
1223530,
},
["[DNT] Scrying Vehicle Visuals"] = {
1223531,
},
["Caos Desestabilizado"] = {
1223532,
1223549,
1223551,
1223623,
1225145,
},
["Pedravil"] = {
1223534,
1223536,
1223537,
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
["[DNT] Kill Torentia"] = {
1223550,
},
["[DNT] Void Dissolve In - Quick"] = {
1223552,
},
["Pintura Extraordinária"] = {
1223553,
1223554,
1223555,
},
["Shhhh!"] = {
1223557,
1270750,
1270762,
1270763,
},
["Adaga Para-coração"] = {
1223562,
1223563,
},
["Ovo de Moreia Vil"] = {
1223569,
1223570,
1223571,
},
["Portal para o Átrio"] = {
1223572,
},
["Kill Credit: Arrive at Sanctum of Light [DNT]"] = {
1223591,
},
["Comida Caída"] = {
1223593,
},
["Deflexão Energizada"] = {
1223597,
},
["Dente de Skrog"] = {
1223600,
1223601,
1223603,
1223604,
},
["[DNT] Egg Explosion"] = {
1223605,
},
["Evocações da Luz"] = {
1223610,
1227747,
1227749,
1227755,
1249095,
1260845,
1260846,
1260848,
1260851,
1260852,
1260853,
1260859,
1260860,
1260861,
1260866,
1260867,
1260868,
1260876,
1260878,
1260879,
1260887,
1260888,
1260889,
},
["Barreira Etérea"] = {
1223612,
1226567,
1226569,
},
["Barricada Etérea"] = {
1223614,
},
["Olhar Amaldiçoado"] = {
1223615,
1223620,
1223634,
1223661,
1258656,
1258657,
1258658,
},
["Descartar Tocha"] = {
1223622,
},
["Rolar no Chão"] = {
1223626,
},
["Chamado"] = {
1223627,
},
["Teste de Canalizar Fogo"] = {
1223632,
},
["[DNT]Fireball"] = {
1223635,
},
["Q06 - Set Female Snake Name: Madame Noodles [DNT]"] = {
1223638,
},
["Q06 - Quest Abandon [DNT]"] = {
1223640,
},
["Q06 - Set Female Snake Name: Ember [DNT]"] = {
1223642,
},
["Q06 - Set Female Snake Name: Scarlet [DNT]"] = {
1223643,
},
["[DNT]Rend"] = {
1223644,
},
["[DNT]Hammer of Justice"] = {
1223648,
},
["Channel: Necromancy Beam To MANY Targets [DNT]"] = {
1223652,
},
["[DNT]Healing Wave"] = {
1223655,
},
["[DNT] Void Bait Override Aura"] = {
1223662,
},
["Nexo Sináptico"] = {
1223670,
1223921,
1223936,
1244456,
},
["Q06 - Set Male Snake Name: Indigo [DNT]"] = {
1223673,
},
["Q06 - Set Male Snake Name: Slim [DNT]"] = {
1223674,
},
["Q06 - Set Male Snake Name: Mister Snuggles [DNT]"] = {
1223675,
},
["[DNT] Arator Healing Cosmetic"] = {
1223677,
},
["Criaturas Estranhas"] = {
1223678,
},
["Recebeu Carinho"] = {
1223681,
1311821,
},
["Acariciar"] = {
1223682,
},
["Ambição de Torentia"] = {
1223685,
},
["Fome de Severum"] = {
1223686,
},
["Fuga do Amor"] = {
1223693,
},
["Estouro Solar Forçado"] = {
1223697,
1223700,
1223706,
1223735,
1223736,
1225825,
1226107,
},
["Arcane Projector - Aura Required [DNT] NOT USED"] = {
1223698,
},
["Arcane Projector [DNT] NOT USED"] = {
1223699,
1223703,
},
["Arsenal de Fogo Indômito"] = {
1223701,
},
["[DNT] Phase Transition - OUT - Send Event"] = {
1223702,
},
["Arcane Projector - Cancel Everything [DNT]  NOT USED"] = {
1223704,
},
["Kill Credit [DNT] USE THIS"] = {
1223705,
},
["Q07a - Data Analysis complete Kill Credit with Label to Player Only [DNT]"] = {
1223713,
},
["Espalhamento Ocular"] = {
1223721,
1223723,
},
["Tier 8 (Off Season Nemesis) (DNT)"] = {
1223724,
1257497,
1260964,
},
["Tier 11 (Off Season Nemesis) (DNT)"] = {
1223726,
1257496,
1260974,
},
["Q07b - Fragrant Dreaming Glory planted Kill Credit with Label to Player Only [DNT]"] = {
1223727,
},
["Interagir com o Console"] = {
1223729,
},
["Feixe de Aniquilação"] = {
1223740,
1223743,
1223749,
1223750,
1223751,
},
["Problemas Goblínicos"] = {
1223745,
},
["[DNT]Power Word: Shield"] = {
1223748,
},
["[DNT]Battle Shout"] = {
1223752,
},
["[DNT]Thunder Clap"] = {
1223754,
},
["[DNT]Consecration"] = {
1223756,
1223757,
},
["[DNT]Refreshing Wave"] = {
1223806,
1223807,
},
["[DNT]Meteor Swarm"] = {
1223808,
1223809,
},
["[DNT]Metor Swarm"] = {
1223810,
},
["[DNT] Scrying Bunny Visual"] = {
1223811,
},
["[DNT] Highlight Scout Ping"] = {
1223812,
},
["[DNT] Torentia Fight Active"] = {
1223816,
},
["[DNT] Torentia Fight Area Trigger"] = {
1223818,
},
["Atraindo as Cobras"] = {
1223820,
},
["[DNT] Celestial Barrage Cooldown"] = {
1223821,
1223825,
1223826,
1223827,
},
["Morteiro Ocular"] = {
1223828,
1223829,
1223831,
1223834,
1223837,
1223841,
},
["Teleport to Eagle Temple [DNT]"] = {
1223836,
},
["Triplicar"] = {
1223847,
1296205,
},
["[DNT] Void Dissolve + Transform Invis Stalker - Slow"] = {
1223851,
},
["Desafiar a Natureza"] = {
1223856,
1225756,
},
["[DNT] Terminas Trap - Screen Fade"] = {
1223860,
},
["Inside Cave [DNT]"] = {
1223864,
},
["[DNT] Radiant Missiles"] = {
1223865,
},
["[Do not use]Whip of the Soul"] = {
1223866,
1223868,
1223979,
1223980,
1223983,
},
["[DNT] Radiant Missiles - Impact"] = {
1223867,
},
["[DNT] Creature - OnDeath T0"] = {
1223869,
},
["[DNT] Creature - Spawn Visual"] = {
1223871,
1226055,
1242430,
1243513,
1244281,
1247281,
1294635,
1294636,
1294675,
1302358,
},
["[DNT] Player Vehicle Aura - Crystals"] = {
1223873,
},
["[DNT] Cancel Vehicle Aura - Via Interact"] = {
1223876,
},
["[DNT] Crystal Cover Spell"] = {
1223877,
},
["Marca de Azeroth"] = {
1223878,
},
["Percepção Selvagem"] = {
1223879,
1225704,
},
["Barragem Ocular"] = {
1223880,
1223881,
1223882,
1223883,
1223885,
1245616,
},
["Extração de Espírito"] = {
1223884,
},
["Tomo Santificado do Abade"] = {
1223886,
1223887,
},
["[DNT] Quest - Push Quest/Scenario"] = {
1223895,
1242697,
1242874,
1243537,
},
["Especializações"] = {
1223896,
1241417,
1313331,
},
["Tomo Santificado do Zelote"] = {
1223898,
1223899,
},
["[DNT] Rumble Precast"] = {
1223900,
},
["Tomo Santificado do Cruzado"] = {
1223901,
1223902,
},
["Tomo Santificado do Clérigo"] = {
1223903,
1223904,
},
["[DNT] Creature - OnDeath T3"] = {
1223912,
},
["Desperdício Zero"] = {
1223918,
},
["Q09a - Summon Nagrand Snake [DNT]"] = {
1223922,
},
["[DNT] Summon Crystal - Vehicle Rider"] = {
1223926,
1223959,
1223960,
},
["Mão da Luz"] = {
1223935,
},
["Carregando Resquícios Radiantes"] = {
1223938,
},
["Canalizar Vida"] = {
1223940,
1225832,
},
["Cosmetic Aura: Necromancy [DNT]"] = {
1223941,
},
["Banquete Fásico"] = {
1223942,
1223943,
1223944,
1223949,
1223970,
1224009,
},
["Vida Canalizada"] = {
1223945,
1224570,
},
["Evento Repetível - Duplas da Discórdia - Opção do Vini - Famoso"] = {
1223947,
},
["Channel: Show-Off (Necromancy) [DNT]"] = {
1223951,
},
["Devoto"] = {
1223952,
},
["[DNT] The Apothecary Area Trigger Visuals"] = {
1223956,
},
["Ferroada Cósmica"] = {
1223957,
1223958,
1223961,
1283904,
1283913,
1284954,
1284958,
},
["[DNT] Crystal Catch"] = {
1223962,
},
["Soltar Resquícios Radiantes"] = {
1223964,
},
["[DNT] RESET - Quests/Auras"] = {
1223966,
1242885,
1243539,
},
["Coalescência de Essência"] = {
1223967,
},
["Molhando Cobra Ressecada"] = {
1223969,
},
["Molhada"] = {
1223971,
},
["Q09a/b - Quest Accept Conversation [DNT]"] = {
1223972,
},
["Acrimônia"] = {
1223976,
},
["Evento Repetível - Duplas da Discórdia - Poder - Bomba de Aplauso - Quase Famoso"] = {
1223977,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (2) Periodic Sound Spell - Rocket Fly By"] = {
1223985,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (1) Periodic Sound Trigger - Rocket Fly By"] = {
1223986,
},
["[DNT] Guano Carry"] = {
1223991,
},
["Sem Tempo"] = {
1223994,
1245304,
1247003,
},
["[DNT] Force Teleport"] = {
1223996,
1227928,
1246472,
},
["[DNT] Force Hearthstone"] = {
1223998,
},
["Evento Repetível - Duplas da Discórdia - Opção do Vini - Diva da Discórdia"] = {
1224008,
},
["Seta Purificante"] = {
1224018,
1241680,
1242130,
1251721,
},
["[DNT]Spawn H loop 4"] = {
1224022,
},
["Evento Repetível - Duplas da Discórdia - Opção do Vini - Diva da Discórdia, Azarão"] = {
1224023,
},
["Açoite Místico"] = {
1224025,
1224026,
1237607,
1237629,
1241100,
1245493,
1248464,
},
["Q10 - Kill Credit with Label to Player Only [DNT]"] = {
1224027,
},
["Indumentária: Placas do Aniquilixeiro"] = {
1224030,
},
["Advert (DNT)"] = {
1224031,
1282577,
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
["[Do not use]Mega Soul Eruption"] = {
1224042,
1224044,
},
["Regador Mágico"] = {
1224045,
},
["Regar Mágico"] = {
1224047,
1303849,
},
["Manaplano do Imersor"] = {
1224048,
},
["Desativando Console"] = {
1224049,
},
["Sabotando Condensador"] = {
1224052,
},
["Caos Sobrecarregado"] = {
1224054,
1224056,
1224072,
1224073,
1224081,
1224099,
1225390,
1225411,
1225413,
1225418,
1225434,
1225436,
1283252,
1283258,
1283265,
1283323,
1283325,
1283326,
},
["Battleline Cosmetic"] = {
1224057,
},
["[DNT] Start Events"] = {
1224059,
},
["[DNT] Creature - OnDeath T2"] = {
1224060,
1229248,
1234353,
1241103,
1241104,
1241105,
},
["Rejuvenescer Resplendoroso"] = {
1224063,
},
["Glifo da Estrige"] = {
1224066,
1234336,
1234337,
1234338,
},
["BFA Timewalking Marker"] = {
1224077,
1224084,
},
["Indumentária: Coleção Deformada pelo Sha de Malte do Trovão"] = {
1224080,
},
["Evento Repetível - Duplas da Discórdia - Progresso de Conquista - Conexões"] = {
1224085,
},
["Secreções do Caos"] = {
1224088,
1224095,
1224100,
1224104,
1253851,
},
["(DNT) Ride M'arla"] = {
1224091,
1224092,
},
["Munição de Estilhaços"] = {
1224105,
1224132,
1224136,
1250020,
1326755,
1326859,
1326861,
1326893,
1326925,
1326951,
},
["Dissipar Disfarces"] = {
1224106,
},
["Fechar Parede"] = {
1224109,
},
["Lane Visual A"] = {
1224117,
},
["Carvão Engastado"] = {
1224119,
},
["Evento Repetível - Duplas da Discórdia - Cenográfico - Presente de Conexões"] = {
1224121,
},
["Aperto Astral"] = {
1224129,
1224299,
1224337,
1224406,
},
["[DNT] Normal Slash One"] = {
1224130,
},
["[DNT] Normal Slash Two"] = {
1224134,
},
["[DNT] Spawn Check"] = {
1224135,
},
["[DNT] Normal Slash Three"] = {
1224281,
},
["Desativação Forçada"] = {
1224291,
},
["Aeronau Etérea: Asas 1 - Lata"] = {
1224293,
},
["Aeronau Etérea: Traseira 1 - Propulsores Elétricos"] = {
1224294,
},
["Aeronau Etérea: Frente 1 - Emissor"] = {
1224295,
},
["[DNT] Target Num"] = {
1224297,
},
["Aeronau Etérea: Topo 1 - Quadriplanador"] = {
1224298,
},
["Q11a - Quest Interaction Teleport Visual - Comfy Snake Bed [DNT]"] = {
1224308,
},
["Apresentação Especial"] = {
1224309,
},
["Q11a - Quest Interaction Teleport Visual - Extra Cushiony Moss [DNT]"] = {
1224310,
},
["Q11a - Quest Interaction Teleport Visual - Cozy Heat Lamp [DNT]"] = {
1224311,
},
["[DNT] Dungeon Complete"] = {
1224318,
},
["Aeronau Etérea: Cor de Chassi 1 - Caos"] = {
1224319,
},
["Lendas de Bravura"] = {
1224321,
},
["Q11a - Ready to Turn In Flavor Event 01 [DNT]"] = {
1224325,
},
["Q11a - Ready to Turn In Flavor Event 02 - Summon Ember [DNT]"] = {
1224327,
},
["Pedra-ume Refulgente"] = {
1224328,
1224331,
1230758,
},
["Q11a - Ready to Turn In Flavor Event 02 - Summon Scarlet [DNT]"] = {
1224329,
},
["Q11a - Ready to Turn In Flavor Event 02 - Summon Madame Noodles [DNT]"] = {
1224330,
},
["Contrapeso Refulgente"] = {
1224332,
1224333,
1230759,
},
["Lamipedra Refulgente"] = {
1224334,
1224335,
1230760,
},
["Martelo de Reparo Refulgente"] = {
1224338,
1230764,
},
["Q11a - Ready to Turn In Flavor Event 02 - Summon Indigo [DNT]"] = {
1224339,
},
["Q11a - Ready to Turn In Flavor Event 02 - Summon Slim [DNT]"] = {
1224340,
},
["Q11a - Ready to Turn In Flavor Event 02 - Summon Mister Snuggles [DNT]"] = {
1224341,
},
["[DNT] Ping Lock Bunny"] = {
1224344,
},
["[DNT] Fishing Rod"] = {
1224348,
},
["Acalmando Cobras Agitadas"] = {
1224356,
},
["[DNT] Keep Talking"] = {
1224359,
},
["[DNT] Outfitter Currency"] = {
1224364,
},
["Q11b - Soothed Snake Clone Name Change [DNT]"] = {
1224365,
},
["[DNT] Keep Sitting"] = {
1224370,
1224999,
},
["Q11a/b - Quest Accept Conversation [DNT]"] = {
1224374,
},
["[DNT] Phase Transition Cosmetic"] = {
1224380,
},
["[DNT] Carry Water Bucket"] = {
1224381,
},
["[DNT] Acherus: Fade to Black"] = {
1224382,
1224383,
},
["Sapador Sobrecarregado"] = {
1224386,
},
["Sapador Elétrico"] = {
1224387,
1225325,
1240361,
},
["[DNT] Arator's Shield"] = {
1224388,
},
["Portão do Caos"] = {
1224394,
1224395,
1224538,
1226313,
1226324,
},
["Spray Pirotécnico"] = {
1224399,
1224450,
},
["Fase 2"] = {
1224404,
1224405,
},
["Instabilidade Dimensional"] = {
1224409,
1226326,
},
["Arremesso de Ampola"] = {
1224411,
1224412,
1224548,
1226530,
},
["Âncora da Realidade"] = {
1224413,
1224417,
1225521,
1225522,
},
["Chamando para a Janta"] = {
1224416,
},
["0.0 - Onboarding Training Spell - Spell Visuals - Book in hand (DAS)"] = {
1224418,
},
["Civil Resgatado"] = {
1224423,
},
["Limpando Destroços"] = {
1224424,
1224425,
1224426,
},
["Arremessar Bomba de Gravidade"] = {
1224433,
},
["[DNT] Burrow - Combat Leave Leash"] = {
1224435,
1224436,
1224437,
1224438,
},
["[DNT] Lightning Torrent Precast Area Trigger Visual"] = {
1224439,
},
["Cliente de Luaprata"] = {
1224441,
1224442,
},
["Bar"] = {
1224448,
1224461,
},
["Talho da Pragalâmina"] = {
1224456,
},
["Sismo Sombrio"] = {
1224457,
1228149,
1234053,
1234054,
},
["Égide do Andarilho das Sombras"] = {
1224459,
1227803,
1227810,
},
["[Do not use]Void Corrosion"] = {
1224460,
},
["[Do not use]Soul Punch"] = {
1224462,
},
["Um dos Devotos"] = {
1224463,
1234211,
1234212,
},
["[Do not use]Fragile Void Orb"] = {
1224466,
1224467,
1225243,
1225265,
1226250,
1226364,
},
["[Do not use]Abyssal Detonation"] = {
1224472,
1224474,
1224476,
1227149,
1227157,
1237110,
},
["Evocar Civil Resgatado"] = {
1224473,
1224485,
1224487,
},
["Evocar Habitante Assustado"] = {
1224475,
1224484,
1224486,
},
["[Do not use]Last Devotion"] = {
1224477,
},
["Inspiração Resplendorosa"] = {
1224480,
},
["Evocar Civil Assustado"] = {
1224488,
},
["Evocar Habitante Resgatado"] = {
1224489,
},
["Evento Repetível - Duplas da Discórdia - Mergulho do Céu"] = {
1224491,
},
["Evento Repetível - Duplas da Discórdia - Mergulho do Céu, Lançamento"] = {
1224493,
},
["Choque Rápido"] = {
1224494,
},
["Mergulho do Céu"] = {
1224495,
},
["[DNT] Create AreaTrigger"] = {
1224496,
1224535,
},
["[DNT] Spawn Spell"] = {
1224500,
1253575,
1285034,
1285036,
1286957,
1289580,
1289664,
1290451,
1295165,
1295343,
1295866,
1316946,
1319721,
},
["[DNT] Hold the Line"] = {
1224501,
1254172,
},
["[DNT] Crystal Credit Spell"] = {
1224506,
},
["Evento Repetível - Duplas da Discórdia - Mergulho do Céu, Terra"] = {
1224508,
},
["Toy Return Limiter [DNT]"] = {
1224509,
1227967,
},
["Toy Return Jump [DNT]"] = {
1224512,
},
["Lightbloom VFX [TEMP]"] = {
1224517,
1224524,
},
["Lightbloom VFX [DNT]"] = {
1224521,
1224525,
},
["DNT  Podium Vehicle Rec"] = {
1225111,
},
["[DNT] Name and Melee Weapon Override: Ferocious Pitfighter"] = {
1224531,
},
["Domínio de Terminas"] = {
1224533,
},
["Máscara Sem-rosto da Vingança"] = {
1224534,
1224537,
1224539,
},
["[DNT] Corrupted Crystal Credit - Destroy Crystal"] = {
1224536,
},
["[DNT] Phase Transition - Pt 03e - Conversation Event"] = {
1224543,
},
["Ressonância do Caos"] = {
1224544,
1242018,
1242021,
},
["Infestação de Carrapato"] = {
1224546,
1224558,
1224957,
},
["[DNT] Start Scene - DSU"] = {
1224547,
},
["[DNT] Start Scene - LBR"] = {
1224552,
},
["[DNT] Kill Credit: Portal Opened"] = {
1224554,
},
["[DNT] Kill Credit: Dungeon"] = {
1224555,
},
["Raízes de Floraluz Purulentas"] = {
1224562,
},
["Tic-tac, o Cronococker Spaniel"] = {
1224569,
},
["[DNT] Conversation: The Dragon Isles Awaits"] = {
1224573,
},
["[DNT] Deadly Lunge"] = {
1224582,
1224601,
},
["Travamento Fásico"] = {
1224584,
1242978,
},
["Kill Credit Rescue"] = {
1224587,
},
["Cosmético - Lendo Livro"] = {
1224600,
},
["Estrangulamento da Luz"] = {
1224603,
},
["Óculos Escuros de Mordomo Cosmético"] = {
1224642,
},
["[DNT] Housing - On or Near Road"] = {
1224654,
},
["[DNT]9.0 Dungeon - Theater of Pain - Lich Boss - Door Visual - ML"] = {
1224655,
},
["[DNT] Void Power T1 Stacker"] = {
1224683,
},
["[DNT] Void Power T0 Stacker"] = {
1224684,
},
["[DNT] Apply Void Power Tracking Buff - T1"] = {
1224685,
},
["<DNT> Summon"] = {
1224688,
1245887,
},
["[DNT] Refill Water Bucket"] = {
1224689,
},
["[DNT] Pour Water Bucket"] = {
1224691,
},
["Evocar Falcodrago da Nascente do Sol"] = {
1224696,
1224705,
},
["Respirômetro"] = {
1224700,
1271613,
1271614,
1271615,
1271620,
1289396,
},
["Cancelar Aura de Veículo"] = {
1224709,
},
["[DNT] Carry Slop Bucket"] = {
1224710,
},
["[DNT] Carry Empty Water Bucket"] = {
1224711,
},
["Sombreador do Caos"] = {
1224714,
1224717,
1236880,
1236881,
1245735,
1245736,
1253824,
1264285,
1264466,
1287728,
1304213,
},
["Esmagamento Expurgante"] = {
1224719,
1224733,
},
["Estilhaçar Parede"] = {
1224720,
},
["[DNT] Tanner"] = {
1224725,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium"] = {
1224728,
},
["[DNT] Pour Slop Bucket"] = {
1224729,
},
["[DNT] Refill Slop Bucket"] = {
1224730,
},
["Decreto: Jurado"] = {
1224731,
1224734,
},
["Núcleo Protegido"] = {
1224736,
1224749,
1231234,
},
["Jurado"] = {
1224737,
1239997,
},
["Plantar Semente Resiliente Chamejante"] = {
1224738,
},
["[DNT] Fishkeeping"] = {
1224739,
},
["Falcodrago da Nascente do Sol"] = {
1224751,
},
["Plantar Semente Resiliente Primeva"] = {
1224758,
},
["Plantar Semente Resiliente Selvagem"] = {
1224759,
},
["Turbilhões Arcanos"] = {
1224762,
1224763,
1224765,
},
["Quebra-jura"] = {
1224764,
},
["Servo do Rei"] = {
1224767,
1249240,
1252449,
},
["Evocar Buraco do Caos"] = {
1224768,
1224772,
},
["[DNT] Holding Pitchfork"] = {
1224769,
1224770,
},
["Pescaria no Buraco do Caos"] = {
1224771,
},
["Vórtice Oceânico"] = {
1224773,
1303632,
},
["Luz Espiralante"] = {
1224774,
1224821,
},
["Colar do Devoto"] = {
1224775,
},
["Regra de Subjugação"] = {
1224776,
},
["[DNT] Berserker Collar"] = {
1224779,
},
["Ping de Evocar Clone"] = {
1224786,
},
["Conquistar"] = {
1224787,
1224791,
1224794,
1224795,
1232503,
1233491,
1247142,
1247150,
},
["Vigília do Rei do Nexus"] = {
1224792,
1234816,
1234819,
1234948,
1250899,
},
["Sussurros do Destino"] = {
1224793,
1224799,
1224808,
1224811,
1224813,
1224823,
1225215,
1228379,
1228480,
1236913,
1237187,
1240879,
1249985,
},
["Pedido Sendo Anotado"] = {
1224805,
},
["Maintain Summon - Lor'themar [DNT] NOT USED"] = {
1224817,
},
["Maintain Summon - Lor'themar [DNT]"] = {
1224818,
1224819,
},
["Esfolando"] = {
1224824,
1257712,
1258234,
},
["Bênção de Faol"] = {
1224826,
1228382,
1284956,
1291029,
},
["Fragmento Tocado pelo Caos"] = {
1224856,
1224916,
1224917,
1224918,
},
["Crystallized[NOT USED]"] = {
1224861,
},
["Avaliação de Cinco Estrelas!"] = {
1224863,
},
["Destinado"] = {
1224865,
1225003,
1228380,
1245141,
},
["Imagens Fractais"] = {
1224867,
1225099,
1227760,
},
["Farpas de Destino"] = {
1224868,
1237184,
},
["[DNT] Q01 - Stay Awhile RP Chat Bubble"] = {
1224869,
},
["Signo do Violador de Almas"] = {
1224870,
1225149,
1225151,
},
["Carry Wood VFX [TEMP]"] = {
1224871,
1224873,
},
["Fingir de Morto Permanente (Atordoar, Não Rastreável, Imune, WADead06)"] = {
1224872,
},
["Phase Diving Puzzle - Start"] = {
1224875,
},
["Plantas Fundidas com Luz"] = {
1224877,
},
["Plantas Primevas"] = {
1224878,
},
["Plantas Selvagens"] = {
1224879,
},
["Plantas do Caos"] = {
1224880,
},
["Folhargêntea Fundida com Luz"] = {
1224882,
},
["Floração da Tranquilidade Fundida com Luz"] = {
1224883,
},
["Lírio de Mana Fundido com Luz"] = {
1224884,
},
["Raizeroth Fundida com Luz"] = {
1224885,
},
["Sanguispinho Fundido com Luz"] = {
1224886,
},
["Folhargêntea Primeva"] = {
1224887,
},
["Floração da Tranquilidade Primeva"] = {
1224888,
},
["Lírio de Mana Primevo"] = {
1224889,
},
["Raizeroth Primeva"] = {
1224890,
},
["Sanguispinho Primevo"] = {
1224891,
},
["Folhargêntea Selvagem"] = {
1224892,
},
["Floração da Tranquilidade Selvagem"] = {
1224893,
},
["Lírio de Mana Selvagem"] = {
1224894,
},
["Raizeroth Selvagem"] = {
1224895,
},
["Sanguispinho Selvagem"] = {
1224896,
},
["Folhargêntea Distorcida pelo Caos"] = {
1224897,
},
["Floração da Tranquilidade Distorcida pelo Caos"] = {
1224898,
},
["Lírio de Mana Distorcido pelo Caos"] = {
1224899,
},
["Raizeroth Distorcida pelo Caos"] = {
1224900,
},
["Sanguispinho Distorcido pelo Caos"] = {
1224901,
},
["Receptáculo do Ministro de Arathor"] = {
1224902,
},
["Zona de Supressão"] = {
1224903,
1224992,
1225015,
1250098,
1250105,
},
["Invocar o Juramento"] = {
1224906,
},
["Chopping Wood VFX [TEMP]"] = {
1224908,
1224909,
},
["Carry Crate [DNT]"] = {
1224912,
1253477,
},
["Arcos de Mana"] = {
1224913,
1224977,
1224980,
1225106,
1249800,
1249801,
1249803,
1249806,
},
["Sharpen Weapon [DNT]"] = {
1224914,
},
["[DNT] Umbric Struggling"] = {
1224954,
},
["[DNT] Torentia Wounded"] = {
1224955,
},
["[DNT] Carry Guts Bucket"] = {
1224956,
},
["[DNT] Carry Empty Bucket"] = {
1224958,
},
["[DNT] Severum Key Consume Override"] = {
1224966,
},
["Voo Cósmico"] = {
1224969,
1224971,
1224975,
},
["Café Gourmet"] = {
1224976,
},
["Q11a - Quest Interaction Teleport Visual - Fragrant Dreaming Glory [DNT]"] = {
1224997,
},
["Comandar Draco"] = {
1225009,
},
["Comando: Decapitar"] = {
1225010,
1234904,
},
["Fragmentos Etéreos"] = {
1225011,
1225028,
1225054,
1225078,
1225107,
1270352,
},
["Comando: Sitiar"] = {
1225016,
},
["Levantamento Heroico"] = {
1225018,
},
["[DNT] Severum's Hunger"] = {
1225019,
1225021,
},
["Clarão Purgatório"] = {
1225025,
},
["Tributo"] = {
1225027,
1225035,
1225036,
1225037,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - Exit"] = {
1225029,
},
["[DNT] Root Spell"] = {
1225071,
},
["Runa Inferior da Devastação do Crepúsculo"] = {
1225074,
},
["[DNT] Feign Death"] = {
1225075,
1304089,
1308028,
},
["Portal para o Oásis"] = {
1225104,
},
["Choque Energizante"] = {
1225113,
1225125,
},
["Mina de Estase"] = {
1225116,
1225136,
1225142,
},
["Guardian: Arator (DNT)"] = {
1225122,
1226344,
},
["Arator"] = {
1225123,
1226345,
},
["Fragmento Maléfico"] = {
1225126,
1226727,
1226728,
1226729,
1227578,
1227584,
1227585,
},
["Sobrecarga de Planta Fundida com Luz"] = {
1225128,
},
["[DNT] Exit Vehicle - Voluntary"] = {
1225129,
},
["[DNT] Exit Vehicle"] = {
1225134,
1253610,
},
["Sobrecarga de Planta Primeva"] = {
1225137,
},
["Levantamento Curativo"] = {
1225138,
},
["Sobrecarga de Planta Distorcida pelo Caos"] = {
1225144,
},
["Sobrecarga de Planta Selvagem"] = {
1225150,
},
["Pisão na Ampola"] = {
1225152,
},
["[DNT] AreaTrigger"] = {
1225158,
1285141,
1285471,
1294523,
1295979,
},
["[DNT] Vehicle Ejected AreaTrigger Check"] = {
1225161,
},
["Adaga Cerimonial"] = {
1225162,
1225174,
1225175,
1225179,
},
["Descarga Anômala"] = {
1225163,
1225166,
1225167,
1225172,
},
["Repeatable Event - Dastardly Duos - Podium - bunny"] = {
1225165,
},
["[DNT] Res Spell"] = {
1225178,
},
["Cauda de Fênix Talassiana"] = {
1225182,
},
["Fundação 6 Repetível Concluída"] = {
1225188,
},
["Fundação 2 Repetível Concluída"] = {
1225189,
},
["Fundação 3 Repetível Concluída"] = {
1225190,
},
["Fundação 4 Repetível Concluída"] = {
1225191,
},
["Fundação 1 Repetível Concluída"] = {
1225192,
},
["Onda de Silêncio"] = {
1225193,
1225201,
1225205,
1244569,
1244570,
},
["Fundação 5 Repetível Concluída"] = {
1225194,
},
["[DNT] Heal Injured Arathi"] = {
1225195,
},
["Fundação 7 Repetível Concluída"] = {
1225197,
},
["[DNT] Player AreaTrigger"] = {
1225202,
},
["Espiráculo de Mana"] = {
1225209,
1225213,
1225225,
1225237,
1225524,
1225526,
1225529,
1225530,
1225533,
1225534,
1225536,
1225546,
1225547,
1225548,
1225573,
},
["Descontrole Enfurecido"] = {
1225210,
},
["Pavor do Desconhecido"] = {
1225218,
1225221,
1225226,
1225308,
1235815,
1239691,
},
["Exaustão de Mana"] = {
1225219,
},
["Portão Fase 3"] = {
1225224,
},
["Prey [DNT]"] = {
1225229,
1229225,
1231697,
},
["Fragmento sobre Evocações Sombrias"] = {
1225232,
},
["Excerto sobre Rituais Sacrificiais"] = {
1225233,
1227565,
},
["Excerto sobre Morte Profética"] = {
1225234,
1227551,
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
["Peixe-serpe"] = {
1225244,
},
["Enxameador Sin'dorei"] = {
1225245,
1225259,
},
["Caçador de Sangue"] = {
1225246,
1225274,
},
["Tetra Perverso"] = {
1225247,
1225280,
},
["Peixe da Nascente do Sol"] = {
1225248,
1225278,
},
["Loa da Sorte"] = {
1225249,
1225284,
},
["Garoupa do Vazio"] = {
1225250,
1225267,
},
["Lumitana Macio"] = {
1225251,
1225281,
},
["Sábio da Distorção"] = {
1225252,
1225279,
1235207,
1235208,
1235210,
},
["Lúcio Fungipele"] = {
1225253,
1225276,
},
["Peixe-caos Nulo"] = {
1225254,
1225268,
},
["Peixe-espinho Cintilante"] = {
1225255,
1225272,
},
["Baiacu Contorcido"] = {
1225256,
},
["Peixe-canção Restaurado"] = {
1225257,
1225277,
},
["Polvo Agourento"] = {
1225258,
1225273,
},
["Manjubinha Caudaflora"] = {
1225260,
1225266,
},
["Sirena Cintilante"] = {
1225261,
1225271,
},
["Lebiste Ensanguentado"] = {
1225262,
1225275,
},
["Peixe-lince"] = {
1225263,
1225270,
},
["Truta de Canto Eterno"] = {
1225264,
1225283,
},
["Caranguejo de Raiz"] = {
1225269,
},
["Peixe-serpe Arcano"] = {
1225282,
},
["Fishing Journal - Looted - Learn - Entry"] = {
1225292,
},
["Fidelização"] = {
1225298,
1225299,
1225300,
},
["Fast Food"] = {
1225301,
1225543,
},
["[DNT] Challenge Torentia Area Trigger"] = {
1225302,
},
["Salto Cósmico"] = {
1225305,
},
["Repulsão da Carga de Caos"] = {
1225307,
},
["Anomalia Estável"] = {
1225309,
1225569,
},
["Entropic Consumption NOT USED"] = {
1225311,
},
["Acumulando Paixão do Caos"] = {
1225312,
},
["Esmagamento Galáctico"] = {
1225315,
1225316,
1225317,
1225319,
1225321,
1225331,
1225631,
1226601,
1226602,
1226640,
1226647,
1226648,
1234817,
1234824,
1234896,
1236178,
1236184,
1236187,
1236199,
1236202,
1236203,
1236206,
1248128,
1248132,
1248210,
},
["Volatilidade Fortalecida"] = {
1225318,
},
["[DNT] Webbed State"] = {
1225320,
},
["Floresta do Canto Eterno"] = {
1225322,
},
["[DNT] Remove Web"] = {
1225324,
},
["Zul'Aman"] = {
1225335,
},
["Harandar"] = {
1225337,
},
["Pesca em Midnight"] = {
1225340,
},
["Cobre Refulgente"] = {
1225343,
},
["Proteção de Arator"] = {
1225346,
1225401,
1225403,
1225446,
1231211,
1238155,
1260770,
},
["Estanho Umbrático"] = {
1225347,
},
["Prata Brilhante"] = {
1225348,
},
["Cobre Refulgente Enriquecido"] = {
1225349,
},
["Jazida de Cobre Refulgente"] = {
1225350,
},
["Cobre Refulgente Fundido com Luz"] = {
1225351,
},
["Cobre Refulgente Distorcido pelo Caos"] = {
1225352,
},
["Cobre Refulgente Selvagem"] = {
1225353,
},
["Cobre Refulgente Primevo"] = {
1225354,
},
["Prata Brilhante Abundante"] = {
1225355,
},
["[DNT] Beam Finished"] = {
1225356,
},
["Jazida de Prata Brilhante"] = {
1225357,
},
["Prata Brilhante Fundida com Luz"] = {
1225359,
},
["Prata Brilhante Primeva"] = {
1225361,
},
["Prata Brilhante Distorcida pelo Caos"] = {
1225362,
},
["Prata Brilhante Selvagem"] = {
1225363,
},
["Estanho Umbrático Abundante"] = {
1225365,
},
["Jazida de Estanho Umbrático"] = {
1225366,
},
["Estanho Umbrático Fundido com Luz"] = {
1225367,
},
["Estanho Umbrático Selvagem"] = {
1225368,
},
["Estanho Umbrático Primevo"] = {
1225369,
},
["Estanho Umbrático Distorcido pelo Caos"] = {
1225370,
},
["Teia Agarrante"] = {
1225375,
},
["Projeção de Umbrovisor"] = {
1225380,
},
["Vigília de Arator"] = {
1225383,
},
["Aura Secundária de Arator"] = {
1225384,
},
["Passando por Reparos"] = {
1225386,
},
["[DNT] Kill Arena Combatant"] = {
1225388,
},
["Exploit Area Trigger Damage"] = {
1225391,
},
["Sobrecarga de Depósito Imbuído"] = {
1225392,
},
["Escolher Área"] = {
1225400,
},
["Retomar Destino"] = {
1225404,
1225440,
1225450,
1226848,
},
["Travessia Fásica"] = {
1225406,
1225408,
1225496,
1227884,
1228246,
1228251,
1228252,
1230338,
1232328,
1232524,
1232527,
1232528,
1232680,
1235068,
1242219,
1242221,
1242226,
1242374,
1242375,
1242377,
1242401,
1244116,
1247214,
1247601,
1250559,
1251629,
1251834,
1262124,
1278246,
},
["Égide do Destino"] = {
1225407,
1229040,
},
["Cancel Stun [DNT]"] = {
1225410,
},
["Follow Trail 01 (DNT)"] = {
1225421,
},
["Cancel Scene 01 (DNT)"] = {
1225422,
1305203,
1310619,
},
["Prey Trail [DNT]"] = {
1225424,
1289353,
},
["Guardian: Orweyna (DNT)"] = {
1225426,
1225608,
},
["Orweyna"] = {
1225427,
1225606,
1226320,
},
["Start Q08 (DNT)"] = {
1225431,
},
["Cancel Guardian (DNT)"] = {
1225432,
1225609,
1294104,
},
["Abandon Q08 (DNT)"] = {
1225433,
},
["Boss Skirt Knockback Visual"] = {
1225437,
},
["Repulsão ao Redor do Chefe"] = {
1225441,
},
["RP Chat Bubble on Alleria [DNT]"] = {
1225463,
},
["Fogo Sagrado Ardente"] = {
1225466,
1265839,
},
["[DNT] Create Note"] = {
1225480,
},
["[DNT] Summon Rats"] = {
1225507,
1227134,
},
["Abrir Contrato de Vizinhança"] = {
1225512,
},
["Interagir (Evocar Falcostruz Pronto para Cavalgar)"] = {
1225514,
},
["[DNT] Gallagio Loyalty Rewards Renown Unlock"] = {
1225515,
},
["Experimentação Imprudente"] = {
1225518,
},
["Poças de Sangue Negro"] = {
1225520,
},
["<DNT> Mark Optionals Complete"] = {
1225528,
},
["<DNT> Wrong Choice"] = {
1225531,
},
["[DNT] Cosmetic Fire Ghost"] = {
1225532,
1268812,
},
["A Misericórdia da Luz"] = {
1225535,
},
["<DNT> Take Increased Damage from Caster"] = {
1225539,
},
["Totem de Nalorakk Consumidor"] = {
1225541,
},
["Fúria de Nolarakk"] = {
1225545,
},
["Auxílio dos Loas"] = {
1225549,
1226000,
1226011,
},
["[DNT] TLS: Betrayal"] = {
1225552,
},
["[DNT] TLS: Betrayal - Delay"] = {
1225553,
},
["Grana na Mão"] = {
1225559,
},
["Abelha Botânica na Cabeça"] = {
1225564,
},
["Caos Partido"] = {
1225570,
},
["[DNT] Empower Arator Visual"] = {
1225571,
},
["Ambulovisão"] = {
1225572,
1233096,
1233432,
1233433,
1242263,
1246035,
1246089,
1246139,
1248617,
1251530,
1251777,
1264438,
1264606,
},
["Dádiva de Aln'hara"] = {
1225578,
1225579,
1225580,
1225664,
1238438,
1238445,
},
["Chamado de Almas"] = {
1225582,
1235213,
},
["Imagem Corporal"] = {
1225585,
1264625,
},
["Cast After Teleport Broker VFX [DNT]"] = {
1225588,
},
["Marcador da Coluna A"] = {
1225594,
},
["11.2 Renown - Delves - Purchasable Rare Delve Key - 1"] = {
1225596,
},
["11.2 Renown - Delves - Purchaseable Rare Delve Key - 2"] = {
1225597,
},
["Pescador do Abismo"] = {
1225598,
1253064,
1256189,
1281946,
1294525,
1294534,
},
["Desaparecer com o Corpo"] = {
1225599,
1233095,
1264612,
},
["Maintain Summon - Arator [DNT]"] = {
1225602,
1225604,
1227112,
1254253,
1254254,
},
["Respirômetro - Perda Passiva"] = {
1225603,
},
["Corrupção de Floraluz"] = {
1225605,
},
["Respirômetro - 0%"] = {
1225610,
},
["[DNT] Slash Combo One - Range Check"] = {
1225612,
},
["Feixe de Exaustão"] = {
1225613,
1225617,
1225627,
1225630,
1225639,
1225657,
1225698,
1233186,
},
["Diver - CANCEL ALL"] = {
1225614,
},
["Convergência de Fogo d'Alma"] = {
1225616,
1225623,
1225624,
1225626,
1225629,
1235120,
1249065,
1249068,
},
["Mundo no Crepúsculo"] = {
1225634,
1249203,
1249213,
1249216,
1249217,
1249234,
1249235,
},
["Visual da Pira"] = {
1225637,
1225661,
1225746,
1225747,
1225749,
},
["Escuridão Soberana"] = {
1225642,
},
["Incursão da Pancadaria"] = {
1225643,
1225653,
},
["Aguilhões Crepusculares"] = {
1225645,
1239878,
1239879,
1239880,
1239888,
1239889,
1239892,
1239896,
1239897,
1239899,
1239900,
1239908,
1239910,
1239912,
1239953,
1239955,
1239956,
1239960,
1239962,
1239964,
1239965,
1251213,
1263130,
1263131,
1263136,
1263148,
1263149,
},
["Estilhaçamento Enfurecido"] = {
1225673,
},
["Proibição"] = {
1225675,
},
["Rutaani"] = {
1225678,
},
["[DNT] Area - Eversong Woods - Summon Orweyna"] = {
1225680,
},
["Vinhas Primevas"] = {
1225681,
},
["Marcador da Coluna B"] = {
1225682,
},
["Active A1 [DNT]"] = {
1225683,
},
["[DNT]Savage Mauling"] = {
1225685,
},
["Marcador da Coluna C"] = {
1225686,
},
["Marcador da Coluna D"] = {
1225687,
},
["Marcador da Coluna E"] = {
1225688,
},
["Marcador da Coluna F"] = {
1225689,
},
["Active A2 [DNT]"] = {
1225691,
},
["Cancel Everything and Active Puzzle Auras [DNT]"] = {
1225697,
1291175,
},
["[DNT] BOSS 01 Aura"] = {
1225703,
1301815,
},
["Kill Credit - Match A [DNT]"] = {
1225705,
1225706,
},
["Active B1 [DNT]"] = {
1225708,
},
["Active B2 [DNT]"] = {
1225709,
},
["Kill Credit - Match B [DNT]"] = {
1225710,
1225711,
},
["Active C1 [DNT]"] = {
1225713,
},
["Active D1 [DNT]"] = {
1225714,
},
["Send Event and Clean Up [DNT]"] = {
1225715,
1225727,
1225729,
1225730,
1225733,
1225801,
1225803,
1225805,
},
["[DNT] Slash Combo Two  - Range Check"] = {
1225716,
1225717,
},
["Temporariamente Travado"] = {
1225718,
},
["Kill Credit - Match C [DNT]"] = {
1225723,
1225731,
},
["Kill Credit - Match D [DNT]"] = {
1225724,
1225732,
},
["Active D2 [DNT]"] = {
1225725,
},
["Active C2 [DNT]"] = {
1225726,
},
["[DNT] Deer Sleep + Create Advert channel"] = {
1225735,
},
["[DNT] Carry Empty Slop Bucket"] = {
1225737,
},
["[DNT] Turtle Sleep + Create Advert channel"] = {
1225739,
},
["[DNT] Discharge"] = {
1225741,
},
["Iniciar Mergulho"] = {
1225742,
1225743,
1256208,
},
["Vinculados pelo Caos"] = {
1225745,
1225786,
},
["Teleportar de Volta à Área de Jogo [protótipo]"] = {
1225748,
},
["Abrir Olho de Sethraliss"] = {
1225750,
1310696,
1310700,
1310701,
},
["[DNT] Material Node - Spawn Visual"] = {
1225751,
1242445,
1242682,
1243515,
1252073,
},
["Motor: Cruzeiro Controlado"] = {
1225753,
},
["[DNT] Player Close Ping"] = {
1225755,
},
["Esfolamento – Ping de Desaparecimento"] = {
1225757,
},
["[DNT] Delete Neighborhood Charter"] = {
1225765,
},
["Evocação do Chihuahua - Definir Exibição"] = {
1225768,
},
["Lócus da Sombra"] = {
1225793,
},
["[DNT] Random Void Beam Periodic"] = {
1225797,
},
["[DNT] Random Void Beam"] = {
1225798,
},
["Accessibility Vehicle [DNT]"] = {
1225800,
},
["Placeholder Scrolling Text RTC"] = {
1225804,
1294190,
},
["Cashback"] = {
1225809,
},
["Update Phase Shift and Update Interaction [DNT]"] = {
1225812,
},
["Potencializar Olho"] = {
1225813,
},
["Clue Missile [DNT]"] = {
1225814,
},
["Sobrecarga de Depósitos Primevos"] = {
1225817,
},
["Sobrecarga de Depósito Fundido com Luz"] = {
1225818,
},
["Sobrecarga de Depósitos Selvagens"] = {
1225819,
},
["Sobrecarga de Depósitos Distorcidos pelo Caos"] = {
1225820,
},
["Kill Credit - puzzle solved [DNT]"] = {
1225824,
},
["Energia de Floraluz"] = {
1225830,
},
["[DNT] Stay A while - AVL Begin"] = {
1225833,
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
1296728,
1331903,
},
["Sensação de Puxão"] = {
1225844,
},
["[DNT] Hologram Aura - Transform - Crypt Lord"] = {
1225847,
},
["[DNT] Hologram Aura - Transform - Evolved"] = {
1225849,
},
["[DNT] Hologram Aura - Transform - Thaed"] = {
1225850,
},
["[DNT] Hologram Aura - Transform - Mylton"] = {
1225851,
},
["[DNT] Scale Down"] = {
1225854,
},
["Corrente Anímica"] = {
1225859,
},
["[DNT] Cover Spell - Object"] = {
1225861,
},
["[DNT] Cover Spell - Hologram"] = {
1225862,
},
["Create Conversation + Send Game Event [DNT]"] = {
1225868,
1227568,
1227623,
},
["Realizando os Ritos Fúnebres"] = {
1225869,
},
["[DNT] Phase Transition Darkness"] = {
1225872,
},
["Runa Maior do Caos Ecoante"] = {
1225873,
},
["Disfarce de Murloc Roxo"] = {
1225877,
},
["[DNT] Hologram Aura - Transform - Crypt Lord - Despawn"] = {
1225882,
},
["Disfarce de Vermelha Raposa"] = {
1225884,
},
["[DNT] Hologram Aura - Transform - Evolved - Despawn"] = {
1225885,
},
["Disfarce de Tubarão Azul"] = {
1225888,
},
["[DNT] Hologram Aura - Transform - Shrink Despawn"] = {
1225890,
},
["[DNT] Hologram Aura - Transform - Shrink Despawn - Impact"] = {
1225891,
},
["[DNT] Phase Transition Meteor"] = {
1225893,
1225905,
},
["Erradicar os Fracos"] = {
1225895,
1277402,
},
["Escamas Revenidas pelo Caos"] = {
1225897,
},
["Couro Revenido pelo Caos"] = {
1225901,
},
["Pelego Revenido pelo Caos"] = {
1225902,
},
["Blindagem Revenida pelo Caos"] = {
1225903,
},
["Pelego Revenido pelo Caos Refinado"] = {
1225908,
},
["[DNT] Challenge Mode"] = {
1225909,
1225910,
},
["[DNT] Cancel Challenge Mode"] = {
1225912,
1225913,
},
["[DNT] Give Challenge Mode Credit"] = {
1225915,
1225916,
},
["Tecnomancia Arcana"] = {
1225918,
},
["[DNT] 12.0 Z4 - Local 01 - Matrean eats meat (DAS)"] = {
1225936,
},
["Esvaziar Bateria"] = {
1225937,
1225973,
},
["Difusor de Floraluz"] = {
1225939,
},
["Difusor Primevo"] = {
1225940,
},
["Difusor Selvagem"] = {
1225941,
},
["Difusor do Caos"] = {
1225942,
},
["Isca de Canto Eterno Majestosa"] = {
1225943,
1226226,
},
["Isca de Zul'Aman Majestosa"] = {
1225944,
1226227,
},
["Isca de Harandar Majestosa"] = {
1225945,
1226228,
},
["Isca de Tempestade do Caos Majestosa"] = {
1225946,
1226229,
},
["Início de Missão: Canto Eterno"] = {
1225947,
},
["Isca de Fera Grandiosa"] = {
1225948,
1226230,
},
["Ira Justa"] = {
1225949,
1253060,
},
["Transportar Bateria"] = {
1225953,
1225986,
1225991,
1225993,
1225997,
1225998,
1226003,
1226036,
1226050,
},
["Início de Missão: Zul'Aman"] = {
1225957,
},
["Início de Missão: Harandar"] = {
1225958,
},
["[DNT] Kid Reading Map"] = {
1225959,
},
["Início de Missão: Tempestade do Caos"] = {
1225963,
},
["Início de Missão: Arator"] = {
1225964,
},
["Deslocamento Propagante"] = {
1225966,
},
["Gosma Devoradora"] = {
1225974,
1252058,
1303526,
},
["[DNT] Teleport: Dalaran"] = {
1225977,
},
["Proteção do Bronze"] = {
1225990,
},
["Camuflagem de Halazzi"] = {
1225999,
},
["Chama de Jan'alai"] = {
1226010,
1235180,
1235507,
},
["Talho do Mata-estrela"] = {
1226018,
1226024,
1226025,
1226347,
1226360,
1226442,
1226449,
1249037,
},
["[DNT] Face Terminas"] = {
1226020,
},
["Nova do Mata-estrela"] = {
1226042,
},
["[DNT] Summon Swiftsting"] = {
1226043,
},
["[DNT] Entry - Player Choice, Basic Run"] = {
1226047,
1242575,
1242683,
1243529,
1294022,
},
["[DNT] Entry - Player Choice, Abundant Run"] = {
1226049,
1242577,
1242684,
1243530,
},
["[DNT] Entry - Player Choice"] = {
1226051,
1242579,
1242685,
1243527,
},
["Desaparecimento de Arraias Laçadas"] = {
1226052,
1226054,
},
["[DNT] Entry - Player Choice, Door Open"] = {
1226056,
1242573,
1242686,
1243528,
},
["[DNT] Phase Transition Begin - Teleport"] = {
1226059,
},
["Nódulo de Septário"] = {
1226062,
},
["Mordida Distorcional"] = {
1226064,
},
["Depósitos Abundantes"] = {
1226065,
},
["Jazida de Depósitos"] = {
1226066,
},
["Invite Menu [DNT]"] = {
1226067,
},
["Depósitos Fundidos com Luz"] = {
1226068,
},
["Depósitos Selvagens"] = {
1226069,
},
["Depósitos Primevos"] = {
1226070,
},
["Depósitos Distorcidos pelo Caos"] = {
1226072,
},
["Relógio Arcano"] = {
1226081,
},
["Nexus de Cristal Volátil"] = {
1226088,
},
["Nexus de Cristal"] = {
1226089,
},
["Ritual Cast [DNT]"] = {
1226090,
},
["[DNT] Fire: Medium"] = {
1226094,
},
["[DNT] Fire: BIG"] = {
1226099,
},
["[DNT] Fire: HUGE"] = {
1226100,
},
["Void Empowerment Beam [DNT]"] = {
1226102,
},
["Onda de Choque Pulverizadora"] = {
1226104,
},
["Dádiva de Sethraliss"] = {
1226131,
},
["Send Event, conditioned [DNT] TO DEPRECATE"] = {
1226142,
1226374,
1227601,
1227611,
1227613,
},
["Cronocorsário"] = {
1226144,
},
["Ativar Coletor"] = {
1226152,
1231570,
},
["Reiniciar Coletor e Manaforja"] = {
1226153,
1252435,
1254780,
},
["[DNT] Berserker Faction Override"] = {
1226155,
},
["[DNT] AOE Taunt - Periodic"] = {
1226156,
},
["Isca de Loa da Sorte"] = {
1226157,
1235312,
1237964,
},
["Proteção de Pescador Amani"] = {
1226159,
1237919,
1237920,
},
["Isca de Caçador de Sangue"] = {
1226160,
1235486,
1237974,
},
["Isca de Polvo Agourento"] = {
1226161,
1237965,
},
["[DNT] Torentia Key Consume Override"] = {
1226162,
},
["Maintain Summon - Halduron [DNT]"] = {
1226163,
1226164,
},
["Rações de Andarilho"] = {
1226166,
},
["Mix Quel'dorei"] = {
1226168,
1259657,
},
["Banquete Desabrochante"] = {
1226169,
1237104,
1259656,
},
["Marmita do Campeão"] = {
1226170,
},
["Assado Real"] = {
1226171,
},
["Caçadora Sangrenta na Brasa"] = {
1226172,
},
["Lula Carmesim"] = {
1226173,
},
["Tetra Defumado Delicioso"] = {
1226174,
},
["Comemoração de Harandar"] = {
1226175,
1259658,
},
["Caranguejo de Raiz Amanteigado"] = {
1226176,
},
["Espetinhos Brilhantes"] = {
1226177,
},
["Prato de Nulidade e Caos"] = {
1226178,
},
["Lumitana Dourado ao Sol"] = {
1226179,
},
["Rolinhos de Peixe Beijados pelo Caos"] = {
1226180,
},
["Cortes de Sábio da Distorção"] = {
1226181,
},
["Filé Beijado pela Vileza"] = {
1226182,
},
["Costeletas Arcanas"] = {
1226183,
},
["Mix de Peixe do Crepúsculo"] = {
1226184,
},
["Filé de Fogo Místico"] = {
1226185,
},
["Cauda de Sábio"] = {
1226186,
},
["Caudaflora Frita"] = {
1226187,
},
["Pudim de Canto Eterno"] = {
1226188,
},
["Delícia da Nascente do Sol"] = {
1226189,
},
["Figo de Moranvil"] = {
1226190,
},
["Ceia Calor-caseiro"] = {
1226191,
},
["Costeletas Embrulhadas em Cardossangue"] = {
1226192,
},
["Chá de Lírio de Mana"] = {
1226193,
},
["Chá de Folhargêntea"] = {
1226194,
},
["Chá de Sanguispinho"] = {
1226195,
},
["Chá de Floração da Tranquilidade"] = {
1226196,
},
["Chá de Raizeroth"] = {
1226197,
},
["Espetinhos Florais"] = {
1226198,
},
["Ensopado Imbuído de Mana"] = {
1226199,
},
["Biscoitos Condimentados"] = {
1226200,
},
["Petisco de Luaprata"] = {
1226201,
},
["Mix do Forrageador"] = {
1226202,
},
["Sanduíche Rápido"] = {
1226203,
},
["Lanchinho para Viagem"] = {
1226204,
},
["Lâminas do Infinito"] = {
1226216,
1227671,
1227672,
1227675,
1227677,
1258746,
},
["Runas do Despertar"] = {
1226222,
1226231,
1226233,
1226245,
1226249,
1226252,
1227667,
1227750,
},
["Capturar!"] = {
1226225,
1271084,
},
["Infusor Cósmico"] = {
1226232,
1242255,
1242261,
1258761,
},
["Evocar Fera Majestosa de Canto Eterno"] = {
1226234,
},
["Evocar Fera Majestosa de Zul'Aman"] = {
1226235,
},
["Evocar Fera Majestosa de Harandar"] = {
1226236,
},
["Evocar Fera Majestosa da Tempestade do Caos"] = {
1226237,
},
["Evocar Fera Grandiosa"] = {
1226238,
},
["<DNT> Conversation 1 Kill Credit"] = {
1226239,
},
["<DNT> Conversation 2 Kill Credit"] = {
1226240,
},
["<DNT> Conversation 3 Kill Credit"] = {
1226241,
},
["Fanatismo pela Luz"] = {
1226256,
},
["Recém-enfaixado"] = {
1226266,
},
["Port to Staging Area (visual on self)"] = {
1226268,
},
["Play RTC: ETV [DNT]"] = {
1226271,
1239539,
},
["Play RTC: LTV [DNT]"] = {
1226273,
1239612,
},
["Play RTC: DTV [DNT]"] = {
1226274,
},
["[DNT] Force Amani Faction - Hostile"] = {
1226275,
},
["Battle for Azeroth Timewalking Marker"] = {
1226276,
},
["Uivo Entrópico"] = {
1226277,
1270279,
},
["[DNT] Phase Transition Begin - Screen Fade -> Teleport"] = {
1226279,
},
["[DNT] Cosmetic - Amani Wagon Beast Reigns"] = {
1226283,
1256041,
1269207,
},
["Comando Pavoroso"] = {
1226285,
1226287,
},
["Entrar no Portal"] = {
1226293,
1226639,
1226642,
1226702,
1226706,
1226708,
},
["Latido de Convocação"] = {
1226294,
1226295,
1226297,
1226301,
1226302,
1226307,
1226329,
},
["Devorador Filhote"] = {
1226298,
},
["Empanturrador"] = {
1226299,
},
["Trrrceirgl"] = {
1226305,
},
["Amarra de Infusão"] = {
1226311,
1226312,
1226314,
1226315,
1230505,
1237173,
1237891,
1238197,
1238751,
1238923,
1239800,
1243776,
},
["Arco Longo de Fio Etéreo"] = {
1226316,
1242279,
1242281,
1242285,
1258844,
},
["Seda Viva"] = {
1226318,
1226322,
1226366,
},
["Wave Event: Orweyna (DNT)"] = {
1226319,
},
["Icor Arcano"] = {
1226321,
1235797,
1243771,
1245318,
},
["Cancel Summon (DNT)"] = {
1226325,
},
["[DNT] 12.0 Z4 - Local 01 - The Void Peers Back - Q06 - Matrean transforms (DAS)"] = {
1226327,
},
["Harmonização Titânica"] = {
1226333,
1226348,
},
["Morte Giratória"] = {
1226339,
1226587,
1226605,
1226610,
1226641,
},
["Cajado da Desintegração"] = {
1226342,
1227632,
1227636,
1227638,
1258836,
},
["Fatiador Dimensional"] = {
1226351,
1241326,
1241328,
1241335,
1241341,
1258935,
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
["Chaga Crepuscular"] = {
1226362,
1226363,
},
["[DNT] Create Arena"] = {
1226370,
},
["Tether Break Trigger [DNT]"] = {
1226376,
},
["Comenda dos Ankoanos Lamionda"] = {
1226379,
},
["(DNT) Kill Credit"] = {
1226382,
},
["Órbita Sombria"] = {
1226384,
},
["Coletor Ativado"] = {
1226386,
},
["Fulminação Errante"] = {
1226389,
1226398,
1237734,
1239139,
1244109,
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
["Estouro de Superinfusão"] = {
1226394,
1226395,
1236759,
1248318,
1250175,
},
["Magister - Common A [DNT]"] = {
1226397,
},
["Comenda do Império Zandalari"] = {
1226399,
},
["Comenda dos Libertos"] = {
1226400,
},
["Amarração em Massa"] = {
1226401,
1226427,
1226437,
1241901,
1241904,
1241905,
1241906,
1241910,
1241915,
1241918,
1241927,
1245489,
1254484,
1254487,
1254488,
1254489,
1254490,
},
["Comenda dos Campeões de Azeroth"] = {
1226403,
},
["Imagem Soberana"] = {
1226404,
},
["Comenda dos Peregrinos Tortollanos"] = {
1226405,
},
["Comenda da Resistência Ferrúgia"] = {
1226410,
},
["[DNT]Cancel Astral Timepiece Aura"] = {
1226411,
},
["Aida, a Pitchula"] = {
1226412,
},
["Estilhaçado pelas Estrelas"] = {
1226413,
1226417,
1226418,
1226420,
},
["Comenda do Acordo de Uldum"] = {
1226419,
},
["Lince Imperial Radiante"] = {
1226421,
},
["[DNT] Hover Cosmetic"] = {
1226425,
},
["Energy Controller 1 [DNT]"] = {
1226428,
},
["Atado"] = {
1226440,
1231169,
},
["Ruptura Nula"] = {
1226441,
1226443,
1227209,
},
["Destino Ferido"] = {
1226444,
},
["Égide Ecoante"] = {
1226445,
1226505,
},
["Aspecto de Escamas"] = {
1226448,
},
["Aspecto de Presas"] = {
1226450,
},
["Potencialização Maléfica"] = {
1226469,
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
["Reunião de Almas"] = {
1226478,
1235769,
1243479,
1245957,
},
["Caminho da Casa Cheia"] = {
1226482,
},
["Ritual Interrompido"] = {
1226492,
},
["Estilhaço de Naaru"] = {
1226494,
},
["[DNT] Void Teleport In"] = {
1226506,
1266670,
},
["Ouriço da Colheita Primaveril"] = {
1226511,
},
["Área Potencializada Sagrada"] = {
1226512,
},
["Minas Rastaterra"] = {
1226516,
1226573,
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
["11.1.5 Repeatable Events - Dastardly Duos - Bots - Enable"] = {
1226535,
},
["11.1.5 Repeatable Events - Dastardly Duos - Bots - Disable"] = {
1226536,
},
["Esconder Local"] = {
1226541,
},
["Fosso do Pavor"] = {
1226542,
1226579,
},
["Fenda Rastejante"] = {
1226543,
1226577,
},
["Trama Espiral"] = {
1226544,
1226583,
},
["O Subforte"] = {
1226545,
1226570,
},
["Loucura Fúngica"] = {
1226546,
1226571,
},
["Caverna Micomante"] = {
1226547,
1226575,
},
["Repouso de Kriegval"] = {
1226548,
1226572,
},
["Usina Hidráulica"] = {
1226549,
1226578,
},
["A Fossa"] = {
1226550,
1226576,
},
["Tak-Rethan"] = {
1226551,
1226582,
},
["Santuário do Ocaso"] = {
1226552,
1226568,
},
["Ralo da Ruela"] = {
1226553,
1226588,
},
["Sítio de Escavação 9"] = {
1226555,
1226584,
},
["Esconder-se na Grama"] = {
1226556,
},
["Ataque Arquivístico"] = {
1226558,
1226599,
},
["Modo Imagem Etérea"] = {
1226559,
},
["S.E.L.F.I.E. Etérea"] = {
1226561,
},
["Escondendo-se na Grama"] = {
1226564,
},
["Cancel Aura: Phase Diving"] = {
1226581,
},
["[DNT] Send Event - 12.0 Z4 - Local 01 - Q6 Complete"] = {
1226592,
},
["Atravessar"] = {
1226598,
},
["Baforada de Fumaça dos Shul'ka"] = {
1226604,
},
["Reação de Detecção"] = {
1226622,
},
["De Frente para o Canal"] = {
1226628,
},
["Fragmento Cósmico"] = {
1226656,
},
["[DNT] Tracking Data Flag: G-99 Breakneck Upgrade"] = {
1226661,
},
["Molho Apimentado do Incontinental"] = {
1226665,
1226666,
1226667,
1226668,
},
["Cabo de Chupeta do Cartel"] = {
1226675,
1226676,
1226677,
1226678,
1226679,
1235399,
1235400,
},
["Create Rewards Card [DNT]"] = {
1226681,
},
["Nas Chamas"] = {
1226693,
1267045,
},
["[DNT] Boss Jump"] = {
1226698,
1226707,
},
["Antigravidade"] = {
1226703,
},
["Anti-gravity Area Trigger (DNT)"] = {
1226704,
},
["Sustentar a Nascente do Sol"] = {
1226712,
1226715,
1235787,
1235788,
1243066,
1245717,
1245732,
1264510,
1264511,
1264542,
},
["Evocar Lucestipe"] = {
1226714,
},
["Projétil de Sombra Periódico"] = {
1226717,
},
["Enredamento Sedoso"] = {
1226721,
},
["[DNT] Void Bait Boss Emote"] = {
1226723,
},
["Sobreposição Arcana"] = {
1226724,
1242151,
},
["[DNT] Lock Conversation Ping"] = {
1226732,
},
["Guardião de Portal"] = {
1226733,
},
["Escriba d'Alma Morta"] = {
1226736,
},
["Sem Regeneração de Mana"] = {
1226737,
},
["Magmera Chama Fria"] = {
1226740,
},
["Uíxi"] = {
1226743,
},
["[DNT] Exit Vehicle - Involuntary"] = {
1226748,
},
["Tomo Santificado"] = {
1226749,
1226754,
1226755,
1226756,
1226757,
},
["Calor da Chama"] = {
1226753,
},
["Eventos Repetíveis - Duplas da Discórdia - Baú de Recompensa - Já Aberto"] = {
1226759,
},
["Grande Corvo do Profeta"] = {
1226760,
},
["Evento Repetível - Duplas da Discórdia - Teleporte para Acampamento - Do Domo (prompt)"] = {
1226767,
},
["[DNT] Summon Blood Elf"] = {
1226769,
1226773,
},
["[DNT] Plunderstorm Mainline Power Push Loot"] = {
1226770,
1226960,
1227135,
},
["<DNT> Play RTC"] = {
1226772,
1278121,
},
["Fugindo!"] = {
1226776,
1255678,
1255681,
},
["Olhar Titânico"] = {
1226777,
},
["[DNT] Pet Detection"] = {
1226784,
},
["Terror Entrópico"] = {
1226788,
},
["Tocado pela Fissura"] = {
1226790,
1226937,
},
["[Do not use]Astral Infusion Burst"] = {
1226817,
1226821,
1226824,
1228441,
},
["Summon Flying Mount [DNT]"] = {
1226818,
1285487,
1285492,
},
["Proteção de Wey'nan"] = {
1226822,
1226835,
1226987,
1228028,
},
["Quebrar Farpa de Lumineira"] = {
1226825,
},
["Orbe Rasgalmas"] = {
1226827,
1241090,
},
["[DNT] End Q02a"] = {
1226828,
},
["Fragmentos de Pedra Preciosa"] = {
1226831,
},
["Melodia Enlutada"] = {
1226839,
},
["Repeatable Event - Dastardly Duos - Rideable Vehicle - UNUSED"] = {
1226847,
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
["Coice do Nexus"] = {
1226859,
},
["Evento Repetível - Duplas da Discórdia - Veículo de Montar - Guiar (Chave-mestra)"] = {
1226860,
},
["Tempestade Mágica Primeva"] = {
1226862,
1226867,
1226875,
1226876,
1226877,
1226908,
1230115,
},
["Pela Esperança da Luz"] = {
1226872,
1226873,
},
["Colisão Estrelar"] = {
1226879,
},
["Private Conversation, conditioned [DNT]"] = {
1226880,
1266049,
},
["[DNT] In Scrying Area"] = {
1226885,
},
["[DNT] Leaving Scrying Area - Warning"] = {
1226886,
},
["Magia Desvanecente"] = {
1226887,
},
["[DNT] Leaving Scrying Area - Cancel Aura"] = {
1226888,
},
["[DNT] Leaving Scrying Area - Wrapper"] = {
1226889,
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
["Cubo de Seda"] = {
1226900,
},
["Fatia da Colheita"] = {
1226903,
},
["Send Event - Quests Accepted"] = {
1226904,
},
["Espaço Desprendido"] = {
1226906,
},
["Despedaçamento Dimensional"] = {
1226909,
1227005,
1227020,
},
["Vela de Segurança de Chispa"] = {
1226910,
1226914,
},
["Recipiente Cheio de Seda"] = {
1226911,
},
["Magister - Common B [DNT]"] = {
1226920,
},
["Magister - Uncommon [DNT]"] = {
1226921,
},
["Magister - Rare [DNT]"] = {
1226922,
},
["Magister - Epic [DNT]"] = {
1226923,
},
["Grau 1 + Transferência"] = {
1226925,
},
["Grau 2 + Transferência"] = {
1226926,
},
["Grau 3 + Transferência"] = {
1226927,
},
["Grau 4 + Transferência"] = {
1226928,
},
["Grau 5 + Transferência"] = {
1226929,
},
["Grau 6 + Transferência"] = {
1226930,
},
["Grau 7 + Transferência"] = {
1226932,
},
["Grau 8 + Transferência"] = {
1226933,
},
["Grau 9 + Transferência"] = {
1226934,
},
["Grau 10 + Transferência"] = {
1226935,
},
["Grau 11 + Transferência"] = {
1226936,
},
["Reação do Pó-de-aln"] = {
1226939,
},
["Lendas Perdidas - Reaceitar"] = {
1226940,
},
["Tema a Escuridão"] = {
1226941,
1315479,
1315587,
},
["Mansel"] = {
1226942,
},
["Escuridão Amarga"] = {
1226943,
},
["<Realocado para Combate>"] = {
1226944,
},
["Loucura Cega"] = {
1226946,
},
["Escudo da Penumbra"] = {
1226948,
},
["<DNT> Channel Beam"] = {
1226953,
},
["Mordidas Arcanas"] = {
1226954,
1226955,
},
["Chama Abissal"] = {
1226962,
1226964,
1226967,
1226968,
1226979,
},
["<DNT> Play ARTC"] = {
1226966,
},
["Conversation: Setup [DNT]"] = {
1226980,
1277273,
},
["Grande Corvo do Arquimago"] = {
1226983,
},
["Sincronizando"] = {
1226993,
1226996,
1227037,
},
["Sob o Manto das Trevas"] = {
1226995,
},
["Parar a Cruzada"] = {
1227000,
1227004,
},
["[DNT] Q02ab Accept Event"] = {
1227002,
},
["Luz de Liadrin"] = {
1227007,
1227009,
},
["Areias K'areshi"] = {
1227013,
1227014,
},
["[DNT] Q02ab Turn In Event"] = {
1227027,
},
["Estandarte da Discórdia"] = {
1227030,
},
["Cultivo Arcano"] = {
1227031,
1231542,
1231699,
1231702,
},
["Shul'ka Event [DNT]"] = {
1227034,
},
["Emboscada de Lâmina-caótica"] = {
1227048,
1227049,
1227050,
1227051,
1248979,
},
["Cosmetic - Explosion [DNT]"] = {
1227053,
},
["Manifestation Beam [DNT]"] = {
1227054,
},
["Mastigando"] = {
1227061,
},
["Pódio do Vencedor"] = {
1227063,
},
["Coberto de Caos"] = {
1227065,
1232179,
},
["Vraumôndega Bolanhesa"] = {
1227066,
},
["[DNT] Devourer Vortex"] = {
1227068,
},
["Acompanhado por Zul'jarra"] = {
1227071,
},
["Pódio do Vencedor, Pontuação alta"] = {
1227073,
},
["Ganhar Medida: Nível de Item Médio"] = {
1227074,
},
["<DNT> Zul'jarra Summon"] = {
1227075,
},
["Tortirana"] = {
1227076,
},
["Naticaos"] = {
1227078,
},
["[DNT] Cancel Sea's Bounty Aura"] = {
1227083,
},
["<DNT> Summon Zul'jarra"] = {
1227089,
},
["<DNT> Summon Zul'jin"] = {
1227090,
},
["<DNT> Summon Liadrin"] = {
1227091,
},
["<DNT> Followers"] = {
1227092,
},
["Lançando a partir do caderno espoliado."] = {
1227100,
},
["Corromper Essência"] = {
1227102,
1255438,
},
["12.0 Z4 - Local 01 - The Void Peers Back - Q06 - Doodad Spell Visual (DAS)"] = {
1227103,
},
["[DNT] Ride Through Maisara"] = {
1227104,
1227106,
1227116,
1227125,
},
["11.2 Delves - Fungarians01 - V04 - Teleporter: Area Trigger (Hufton)"] = {
1227105,
},
["Bênção de Halazzi"] = {
1227122,
1235249,
1235499,
1250998,
},
["Proteção da Chama Sagrada"] = {
1227124,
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
["Onda Estrebuchante"] = {
1227140,
1227163,
1227226,
1227227,
},
["Incremento de Evento de Pedra Rúnica"] = {
1227143,
1233493,
1233593,
1238805,
1240398,
},
["Na sua Vizinhança"] = {
1227147,
},
["Isca Caótica"] = {
1227158,
1227174,
1235967,
},
["[DNT] Void Tug of War"] = {
1227173,
},
["Coletar Lustre de Ferro Forjado"] = {
1227187,
},
["Arauto de Sa'bak"] = {
1227192,
},
["[DNT] Summon voidspawn"] = {
1227195,
},
["Colisão Cósmica"] = {
1227197,
1227264,
1300372,
},
["Runa Maior das Estrelas Infinitas"] = {
1227206,
},
["Escudo de Senn"] = {
1227208,
1232974,
},
["Portal para a Central Amani"] = {
1227213,
},
["Revolta Voraz"] = {
1227221,
1227224,
1227225,
1227233,
},
["[DNT] Boss Spawn in Visual"] = {
1227222,
},
["[DNT] Despawn RP Clone"] = {
1227230,
},
["Escudo de Bellamia"] = {
1227243,
},
["Líder"] = {
1227246,
},
["Passo Fásico"] = {
1227250,
},
["Abençoado de Sa'bak"] = {
1227251,
},
["Projeção Mágica"] = {
1227253,
},
["[DNT] Restart Quest"] = {
1227255,
1227260,
},
["Cusparada Volátil"] = {
1227259,
},
["Fio Perfurante"] = {
1227261,
1227263,
1227265,
1227742,
1237212,
1237907,
1245602,
1250388,
},
["Aniquilação Desfialma"] = {
1227276,
1227277,
1227279,
1240197,
1240865,
1241357,
1246539,
},
["[Do not use]Mystic Orbstorm"] = {
1227281,
1227282,
1227283,
},
["Infusão de Runarcana"] = {
1227284,
1227285,
1227329,
1237103,
},
["Escudo de Faol"] = {
1227287,
1232975,
},
["Runa Maior de Ferida Torrente"] = {
1227288,
},
["Runa Maior do Apêndice Retorcido"] = {
1227294,
},
["Evento Repetível - Duplas da Discórdia - Holofote, Anguloso"] = {
1227307,
},
["Runa Maior do Ritual do Caos"] = {
1227311,
},
["Fase 4"] = {
1227318,
1239420,
},
["Sol Partido Fase 4"] = {
1227320,
},
["Arcane Projector - Aura Required [DNT]"] = {
1227321,
},
["Projetor Arcano"] = {
1227322,
1227324,
},
["Coletor Desativado"] = {
1227323,
},
["Arcane Projector - Cancel Everything [DNT]"] = {
1227325,
},
["Coletor Energizado"] = {
1227332,
},
["Levantar Terra"] = {
1227341,
1227342,
},
["Raio do Frenesi"] = {
1227344,
},
["Cataclismo Astral"] = {
1227347,
1227348,
1237131,
1237134,
},
["Evocar Leona Passombrio"] = {
1227356,
1227357,
1258569,
1258570,
1261656,
1261657,
},
["Campo de Fogo"] = {
1227363,
1227366,
},
["Rachaconcha"] = {
1227367,
1227373,
},
["Contenção do Cristal"] = {
1227378,
},
["Cria do Caos"] = {
1227381,
1250138,
},
["Estandarte do Resplendor da Chama"] = {
1227383,
},
["Em combate"] = {
1227387,
1227391,
},
["[DNT] Summon Rare - Camp 002 - Rare 001"] = {
1227389,
},
["[DNT] Summon Rare - Camp 004 - Rare 002"] = {
1227396,
},
["Fase 1 de Teleporte"] = {
1227398,
},
["[DNT] Stack of aura visual"] = {
1227399,
1227402,
1227403,
1227404,
1227405,
},
["Reinício de Provocação"] = {
1227407,
},
["[DNT] Summon Rare - Camp 007 - Rare 002"] = {
1227408,
},
["Gossip Ping [DNT]"] = {
1227411,
},
["Zap Filter [DNT]"] = {
1227412,
},
["Potencialização Fugaz"] = {
1227413,
1235627,
1235629,
},
["Disruptor Arcano"] = {
1227414,
1227535,
1227537,
},
["[DNT] Summon Rare - Camp 021 - Rare 002"] = {
1227415,
},
["[DNT] Summon Rare - Camp 023 - Rare 002"] = {
1227418,
},
["[DNT] Summon Rare - Camp 024 - Rare 002"] = {
1227419,
},
["Presença Voraz"] = {
1227420,
1251978,
},
["Olhar que vem de Cima"] = {
1227422,
1277434,
},
["[DNT] Xal'atath Dissolve In"] = {
1227424,
},
["[DNT] Xal'atath Dissolve Out"] = {
1227425,
1257596,
},
["Rastreador de Runa de Despertar"] = {
1227428,
},
["Summon the Haranir [DNT]"] = {
1227445,
},
["Summon Shul'ka [DNT]"] = {
1227446,
},
["Summon Orweyna [DNT]"] = {
1227447,
},
["[DNT] Cosmetic - Invisible Channel (Always Face Target)"] = {
1227449,
},
["Dispensador de Runas Estourado"] = {
1227451,
},
["Grande Vitória!"] = {
1227453,
},
["Imensa Vitória!"] = {
1227454,
},
["Grande Derrota!"] = {
1227456,
},
["Transformação em Consternador"] = {
1227461,
},
["Salto Consternador"] = {
1227465,
1227467,
},
["Evento Repetível - Duplas da Discórdia - Desmontar do Tanque de Fogos de Artifício"] = {
1227473,
},
["11.2 Faction Feature - Set Level and Gear Level Boss Whisper Warning [DNT]"] = {
1227474,
},
["Carregado com Caos"] = {
1227475,
},
["Ritual do Despertar"] = {
1227477,
1227479,
1227668,
},
["Sintonizando"] = {
1227481,
},
["Tornado Caótico"] = {
1227482,
},
["Preparando Elixir"] = {
1227497,
1232845,
1304120,
},
["Evocar Órfão de Khaz Algar"] = {
1227498,
},
["Guincho do Consternador"] = {
1227500,
},
["Play RTC: Shaladrassil Overrun [DNT]"] = {
1227505,
},
["Play RTC: Haranir Elders Refuse [DNT]"] = {
1227507,
},
["Feromônios Potencializadores"] = {
1227511,
},
["Carregando Lumineira"] = {
1227519,
},
["Aguilhões do Shul'ka"] = {
1227521,
},
["Intervenção de Amarakk"] = {
1227523,
1227525,
},
["[DNT] Arcane Zap"] = {
1227526,
1227545,
},
["RP (DNT)"] = {
1227527,
},
["12.0 Delves - Eversong01 - Escape Rope: 2. Teleport (Hufton)"] = {
1227531,
},
["12.0 Delves - Eversong01 - Escape Rope: 1. Prompt (Hufton)"] = {
1227532,
},
["Morte Voadora"] = {
1227533,
1275631,
},
["Evocar Atacante do Ringue de Batalha"] = {
1227536,
},
["Zagaia de Lumineira"] = {
1227538,
1227539,
1227588,
},
["[DNT] Arcane Ritual"] = {
1227544,
},
["Ímpeto de Pulo"] = {
1227547,
1255192,
},
["Cosmos Devorador"] = {
1227555,
1227556,
1227557,
1227559,
1238843,
1238865,
1238882,
1261387,
1261388,
},
["Frio Definhante"] = {
1227560,
},
["Evento Repetível - Duplas da Discórdia - Brinquedo - Estandarte - No Domo - Ameaça"] = {
1227561,
},
["Raiva Inexorável"] = {
1227563,
},
["Carregar Caixote - Naga (Nadar)"] = {
1227569,
},
["Vigiando"] = {
1227570,
1227625,
},
["Enviar Ping a Leona - Ramon'ta derrotado"] = {
1227575,
},
["Pisada de Planta"] = {
1227577,
},
["Golpes de Pedra Preciosa"] = {
1227582,
},
["Golpe de Pedra Preciosa"] = {
1227586,
},
["Uivo do Inverno"] = {
1227587,
},
["Play Camera Grab Scene (DNT)"] = {
1227592,
1247673,
1248494,
1251459,
1261105,
1263375,
1282948,
1284011,
1285590,
1290387,
1290403,
1296181,
1296186,
1302233,
},
["Play Timeline Scene (DNT)"] = {
1227593,
1235029,
1236995,
1237116,
1239499,
1239660,
1240327,
1242625,
1246380,
1250090,
1253626,
1277832,
1282853,
1283588,
1283782,
1285653,
1286062,
1286065,
1288669,
1288670,
1288882,
1292013,
1292835,
1298771,
1306210,
1306271,
1306309,
1308080,
1311088,
1317697,
1320989,
},
["Repeatable Event - Dastardly Duos - Mob - Widget - Survival Score (on player)"] = {
1227597,
},
["Distribuidor de Conjunção Entrópica"] = {
1227604,
},
["Energy Bar [DNT]"] = {
1227605,
1309059,
},
["Distribuidor de Endurecimento Etéreo"] = {
1227607,
},
["Tentáculo Questionável"] = {
1227612,
},
["[DNT] Kill Credit - Javelin Sharpened"] = {
1227614,
},
["[DNT] Legendary Cloak Talent Config"] = {
1227617,
},
["Repeatable Event - Dastardly Duos - Grant Credit - Win"] = {
1227620,
},
["Modificador de Escala 200-300%"] = {
1227630,
},
["[DNT] Exclude Summon"] = {
1227634,
},
["Xô, Falcostruz"] = {
1227643,
1233791,
},
["Cosmetic - Small Explosion [DNT]"] = {
1227644,
},
["combat target: Rutaani (DNT)"] = {
1227645,
},
["Cancel combat target (DNT)"] = {
1227646,
},
["Mite Kill Credit [DNT]"] = {
1227648,
},
["Iniciar Fase de Ritual"] = {
1227649,
1227969,
},
["Dissipador de Sombra"] = {
1227652,
},
["Summon Mite Big Boys [DNT]"] = {
1227653,
},
["Trigger IGC [DNT]"] = {
1227654,
},
["Summon Mite [DNT]"] = {
1227655,
},
["Conversation: Payoff [DNT]"] = {
1227657,
},
["Punhos do Senhor do Caos"] = {
1227659,
1227663,
1227665,
1227864,
1243053,
1243054,
1243055,
1243056,
1243057,
1244609,
1244610,
1252103,
},
["Cosmetic - Ward [DNT]"] = {
1227664,
},
["[DNT] Q05 Power Bar"] = {
1227670,
},
["Batida de Estilhaços"] = {
1227676,
},
["Carregar Caixote - Naga (em Pé)"] = {
1227678,
},
["A Ceifa de Carl"] = {
1227679,
1227697,
1227701,
1227937,
1227938,
},
["[DNT] Dissolve Out"] = {
1227680,
},
["Talho Voraz"] = {
1227681,
1227682,
1227685,
1239123,
1239127,
1239507,
1239519,
1239525,
1239541,
1239542,
},
["Bloqueador de Batida de Estilhaços"] = {
1227683,
},
["[DNT] Kill Credit - Wood Chopped"] = {
1227687,
},
["Oblívio Volátil"] = {
1227688,
1227705,
1227757,
1227761,
1227763,
1227766,
1227767,
1227780,
1229334,
1229335,
1229379,
1233991,
1233993,
1234011,
1234012,
1235150,
1235152,
},
["Ofensiva Sedosa"] = {
1227689,
},
["Entangling Roots Casting [DNT]"] = {
1227693,
},
["Espreitador de Alvo de Revés"] = {
1227698,
},
["[DNT] Kill Credit - Javelin Placed"] = {
1227706,
},
["Aplicar Óleo de Cinzas de Falcodrago"] = {
1227708,
1227709,
1227711,
},
["[DNT] Ethereal Arcane Cloak"] = {
1227712,
},
["Coalescer Asa do Caos"] = {
1227715,
1227734,
1227891,
1227897,
1227898,
},
["Add Decor 744 To Storage"] = {
1227716,
},
["[DNT] Cosmetic - Coal Visual"] = {
1227717,
},
["Greater Alndust Spawn Spell [DNT]"] = {
1227718,
},
["Aplicando Pó-de-aln"] = {
1227725,
},
["[DNT] Cosmetic Light"] = {
1227726,
},
["Pórtico"] = {
1227727,
1227890,
1227899,
1230367,
1230806,
1230808,
1233319,
1233363,
1233373,
1234803,
1239568,
1239573,
1239576,
1239580,
1239638,
1239639,
1240107,
1240149,
1240589,
1241130,
1247095,
1247630,
1247631,
1247697,
1247700,
1247704,
1247706,
1247707,
1247708,
1249898,
1249899,
1249900,
1249901,
1249902,
1250249,
1250250,
1251035,
1300340,
1301301,
1301630,
1301632,
},
["Conversation Aura: Talk/Salute [DNT]"] = {
1227731,
},
["Stun DR Tracker"] = {
1227732,
},
["Chamado das Chamas"] = {
1227740,
1227771,
},
["[DNT] Dismiss Summon"] = {
1227741,
},
["[DNT] Breadcrumb Questgiver Spawn Aura"] = {
1227743,
},
["[DNT] Shortsighted Darkness"] = {
1227744,
1239320,
},
["Pinging Guards [DNT]"] = {
1227762,
},
["Customer Controller - Alliance [DNT]"] = {
1227764,
},
["Prey Hunt Meter - Periodic Aura [DNT]"] = {
1227769,
1230202,
1231637,
},
["[DNT] Despawn Instantly"] = {
1227770,
},
["Prey Hunt Meter - Stacks [DNT]"] = {
1227773,
1230201,
1231135,
},
["Energy Controller 2 [DNT]"] = {
1227775,
},
["Reforjar Máscara da Nêmesis"] = {
1227781,
},
["Indignação Arcana"] = {
1227782,
1227784,
1233978,
1243908,
},
["Invasores do Além"] = {
1227786,
},
["Sem Desafio"] = {
1227787,
},
["[DNT] Void Debuffed"] = {
1227788,
},
["Potencializado por Lumineira"] = {
1227797,
},
["Player Adverts (DNT)"] = {
1227801,
},
["[DNT] Material Collection - TEST POINTS"] = {
1227802,
},
["Vingativo"] = {
1227821,
},
["Parar e Avaliar"] = {
1227822,
},
["[DNT] [AUTOGEN] Add Decor 749 To Storage"] = {
1227824,
},
["[DNT] [AUTOGEN] Add Decor 750 To Storage"] = {
1227825,
},
["Coletar Caneca de Madeira"] = {
1227826,
},
["[DNT] [AUTOGEN] Add Decor 752 To Storage"] = {
1227827,
},
["[DNT] [AUTOGEN] Add Decor 753 To Storage"] = {
1227828,
},
["[DNT] [AUTOGEN] Add Decor 754 To Storage"] = {
1227829,
},
["[DNT] [AUTOGEN] Add Decor 755 To Storage"] = {
1227830,
},
["[DNT] [AUTOGEN] Add Decor 756 To Storage"] = {
1227831,
},
["[DNT] [AUTOGEN] Add Decor 757 To Storage"] = {
1227832,
},
["[DNT] [AUTOGEN] Add Decor 758 To Storage"] = {
1227833,
},
["Coletar Travessa de Minas e Queijo de Dornic"] = {
1227834,
},
["[DNT] [AUTOGEN] Add Decor 760 To Storage"] = {
1227835,
},
["[DNT] [AUTOGEN] Add Decor 761 To Storage"] = {
1227836,
},
["[DNT] [AUTOGEN] Add Decor 762 To Storage"] = {
1227837,
},
["[DNT] [AUTOGEN] Add Decor 763 To Storage"] = {
1227839,
},
["[DNT] [AUTOGEN] Add Decor 764 To Storage"] = {
1227840,
},
["[DNT] [AUTOGEN] Add Decor 765 To Storage"] = {
1227841,
},
["Coletar Tomo do Niilismo Crepuscular Aberto"] = {
1227842,
},
["[DNT] [AUTOGEN] Add Decor 767 To Storage"] = {
1227843,
},
["Coletar Tomo do Niilismo Crepuscular"] = {
1227844,
},
["[DNT] [AUTOGEN] Add Decor 769 To Storage"] = {
1227845,
},
["Implosão de Essência"] = {
1227848,
1231059,
1239975,
1239976,
1239980,
1261800,
},
["[DNT] [AUTOGEN] Add Decor 770 To Storage"] = {
1227853,
},
["[DNT] [AUTOGEN] Add Decor 482 To Storage"] = {
1227854,
},
["[DNT] [AUTOGEN] Add Decor 483 To Storage"] = {
1227855,
},
["[DNT] [AUTOGEN] Add Decor 484 To Storage"] = {
1227856,
},
["[DNT] [AUTOGEN] Add Decor 487 To Storage"] = {
1227857,
},
["[DNT] [AUTOGEN] Add Decor 488 To Storage"] = {
1227858,
},
["[DNT] [AUTOGEN] Add Decor 492 To Storage"] = {
1227859,
},
["[DNT] [AUTOGEN] Add Decor 493 To Storage"] = {
1227860,
},
["[DNT] [AUTOGEN] Add Decor 771 To Storage"] = {
1227861,
},
["[DNT] [AUTOGEN] Add Decor 772 To Storage"] = {
1227862,
},
["[DNT] [AUTOGEN] Add Decor 773 To Storage"] = {
1227863,
},
["Massa em Excesso"] = {
1227865,
1227866,
1228206,
},
["[DNT] Arcane Holo Cosmetic"] = {
1227869,
},
["Falar com Carl"] = {
1227872,
},
["11.1.7 Lorewalking - Elves - Sunwell Visual (AS)"] = {
1227873,
},
["Test Cone Explosion 2 Not USED"] = {
1227877,
},
["Onda de Choque Entrópica"] = {
1227881,
},
["Feixe da Relíquia"] = {
1227893,
1228101,
1228102,
},
["[DNT] East Stave Spawngroup Event"] = {
1227903,
},
["[DNT] Central Stave Spawngroup Event"] = {
1227905,
},
["[DNT] West Stave Spawngroup Event"] = {
1227906,
},
["[DNT] Stun"] = {
1227908,
1231190,
},
["Pilotagem Aérea Básica"] = {
1227912,
},
["Morte do Caos"] = {
1227913,
},
["Processador de Alimentos 3000"] = {
1227923,
1227925,
1227932,
1227936,
},
["[DNT] Bronze Teleport Visual"] = {
1227924,
},
["Rolo de Arcanotrama"] = {
1227926,
},
["Corda de Subir"] = {
1227927,
1227934,
},
["Marinheiro Sobrevivente"] = {
1227929,
},
["Caminhada com a Raiz"] = {
1227930,
1227931,
1228145,
1238686,
1260226,
1260227,
1266797,
1307042,
1307043,
},
["Arcanotecelagem"] = {
1227935,
1227943,
},
["Test Spell 3 [DNT]"] = {
1227939,
},
["teleport (DNT)"] = {
1227941,
1228522,
1287515,
1287560,
1292908,
},
["Test Spell 4 [DNT]"] = {
1227942,
1283444,
},
["Emboscada com Pancada Peixosa"] = {
1227945,
},
["Precipitação do Ritual"] = {
1227946,
1227951,
1227952,
1227953,
},
["Matrean Name Override [DNT]"] = {
1227949,
},
["Desprendido"] = {
1227956,
},
["Evocar Montaria Haranir"] = {
1227957,
1227960,
},
["Estado de Máscara"] = {
1227959,
},
["Arremesso de Pó-de-aln"] = {
1227965,
},
["IU de Passagem de Bombardeio"] = {
1227966,
},
["Reiniciar Montaria Haranir"] = {
1227968,
1286534,
},
["Carregando Estilhaço do Caos"] = {
1227972,
1227973,
1227974,
1240751,
},
["Blood Knight - Common A [DNT]"] = {
1227976,
},
["Farstrider - Common B [DNT]"] = {
1227977,
},
["Blood Knight - Epic [DNT]"] = {
1227978,
},
["Blood Knight - Rare [DNT]"] = {
1227979,
},
["Blood Knight - Uncommon [DNT]"] = {
1227980,
},
["Farstrider - Common A [DNT]"] = {
1227981,
},
["Blood Knight - Common B [DNT]"] = {
1227982,
},
["Farstrider - Epic [DNT]"] = {
1227983,
},
["Farstrider - Rare [DNT]"] = {
1227984,
},
["Farstrider - Uncommon [DNT]"] = {
1227985,
},
["Shadow - Common A [DNT]"] = {
1227986,
},
["Shadow - Common B [DNT]"] = {
1227987,
},
["Shadow - Epic [DNT]"] = {
1227988,
},
["Shadow - Rare [DNT]"] = {
1227989,
},
["Shadow - Uncommon [DNT]"] = {
1227990,
},
["Magister - Weekly Complete [DNT]"] = {
1227992,
},
["Visual de Primeira"] = {
1227993,
},
["[DNT] [AUTOGEN] Add Decor 825 To Storage"] = {
1227994,
},
["[DNT] [AUTOGEN] Add Decor 826 To Storage"] = {
1227995,
},
["[DNT] [AUTOGEN] Add Decor 827 To Storage"] = {
1227996,
},
["Coletar Namoradeira Incontinental Bem-Iluminada"] = {
1227997,
},
["Coletar Sofá do Incontinental Bem Iluminado"] = {
1227998,
},
["Start Conversation + Send Event if Condition is True[DNT]"] = {
1227999,
1244952,
1245290,
1249032,
1263302,
},
["[DNT] Quest Push: Create a Neighborhood"] = {
1228012,
},
["Adicionar Poeira - Esquerda"] = {
1228013,
},
["Adicionar Pó na Esquerda"] = {
1228014,
},
["Adicionar mais"] = {
1228015,
1228018,
1228022,
},
["Adicionar muito"] = {
1228016,
1228019,
1228023,
},
["Adicionar Pó no Meio"] = {
1228017,
},
["Adicionar Poeira - Centro"] = {
1228020,
},
["Adicionar Pó na Direita"] = {
1228021,
},
["Adicionar Poeira - Direita"] = {
1228024,
},
["Energizar Coletor"] = {
1228027,
},
["Runas sob os Pés"] = {
1228029,
},
["Garra Agonizante"] = {
1228030,
1228031,
},
["[DNT] Legion Remix Designer"] = {
1228039,
},
["Override Spell Testing"] = {
1228040,
},
["Override Spell Testing 2"] = {
1228041,
},
["[DNT] RP Battlecry"] = {
1228042,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - High Score"] = {
1228057,
},
["Raiva Desatada"] = {
1228059,
1228069,
1228070,
1228144,
1240194,
1240215,
1240260,
1245693,
},
["Rolo de Seda de Fogo Solar"] = {
1228060,
},
["Tecelagem de Seda de Fogo Solar"] = {
1228062,
1228064,
},
["Reagrupar a Guarda Sombria"] = {
1228065,
1230568,
},
["Príncipe do Nexus"] = {
1228067,
},
["Invite Rep Script [DNT]"] = {
1228071,
},
["Void Confluence [DNT]"] = {
1228073,
},
["Feixes do Nexus"] = {
1228075,
1228076,
1228080,
1228081,
1228082,
1232396,
},
["[DNT] Artifact Swap"] = {
1228078,
},
["Ritual Final"] = {
1228084,
},
["Maintain Arator Guardian [DNT]"] = {
1228087,
},
["Summon Arator [DNT]"] = {
1228092,
},
["Summon Mel [DNT]"] = {
1228093,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - Last Score"] = {
1228094,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - Cap"] = {
1228096,
},
["Exclusion Aura [DNT]"] = {
1228097,
},
["Bonus Token [DNT]"] = {
1228104,
},
["Enviar Ping para Guardião"] = {
1228106,
},
["Influenciando"] = {
1228107,
},
["Quebra-éter"] = {
1228113,
1228114,
1228115,
1228116,
1228119,
1228156,
1228202,
1236873,
1237101,
},
["Maestria do Amarra-caos"] = {
1228117,
1228147,
1228174,
1228201,
1243344,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - Gear"] = {
1228124,
},
["Kill Credit to Player (DNT)"] = {
1228125,
},
["Tempesmaça"] = {
1228126,
1228127,
1261645,
1261652,
1310309,
},
["Trompa de Guerra Rúnica"] = {
1228128,
},
["Evento Repetível - Duplas da Discórdia - Pódio - Escolher Métrica - Finais - Maior Pontuação"] = {
1228137,
},
["Evento Repetível - Duplas da Discórdia - Pódio - Escolher Métrica - Finais - Última Pontuação"] = {
1228138,
},
["Reintrodução de Crocolisco"] = {
1228146,
},
["Blood Elf Hold Clipboard/notes/paper [DNT]"] = {
1228153,
},
["Entropic Conjunction Previs NOT USED"] = {
1228154,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - Average iLvl"] = {
1228157,
},
["Repeatable Event - Dastardly Duos - Podium - Choose Metric - Average iLvl"] = {
1228158,
},
["O Freguês Quer uma Bebida"] = {
1228159,
1240302,
},
["Tormenta Silenciosa"] = {
1228161,
1228166,
1228168,
1228188,
},
["Sopro Dimensional"] = {
1228163,
1228164,
1228196,
1228197,
1236872,
1236874,
1237068,
},
["Fulminação Cósmica"] = {
1228167,
},
["Praga Infestante"] = {
1228172,
},
["[DNT] Dummy Aura - Brew Obtained"] = {
1228175,
1240301,
},
["Sino Antigo do Badalar Incessante"] = {
1228177,
1228183,
},
["Sino Amaldiçoado do Badalar Infinito"] = {
1228199,
1228200,
},
["Turfa Roxa"] = {
1228204,
},
["Injeção Peçonhenta"] = {
1228205,
},
["Gravidade Coletiva"] = {
1228207,
1247217,
1247218,
},
["Colheita Astral"] = {
1228209,
1228210,
1228212,
1228213,
1228214,
1229049,
1229051,
1229177,
1229346,
1229347,
1229348,
1231015,
1231390,
1233979,
1233997,
1244998,
},
["Manifestação Arcana"] = {
1228211,
1229160,
},
["Obliteração Arcana"] = {
1228215,
1228216,
1228217,
1228218,
1232775,
},
["Marca Astral"] = {
1228219,
},
["IT Test"] = {
1228221,
},
["NG Test"] = {
1228222,
},
["[DNT] Wrapper Viewed"] = {
1228227,
},
["Baú Etéreo Aberto"] = {
1228235,
},
["[DNT] Hidden: Winds of Mysterious Fortune - Rep"] = {
1228236,
},
["[DNT] Hidden: Winds of Mysterious Fortune - XP"] = {
1228239,
},
["Ping Guardian - Mel [DNT]"] = {
1228240,
},
["Ping Guardian - Arator [DNT]"] = {
1228241,
},
["Construct Name Override [DNT]"] = {
1228244,
},
["Collector Energy Progress 02"] = {
1228247,
},
["Collector Energy Progress 03"] = {
1228254,
},
["[DNT] Fishing Channel"] = {
1228261,
1303846,
},
["Fome do Rei"] = {
1228265,
1228280,
1228293,
1228317,
1231101,
1231142,
1231150,
},
["[DNT] Update Preferences"] = {
1228272,
1228377,
1228378,
1241615,
1241616,
1241617,
1241618,
1241619,
1241620,
1241621,
1241622,
1241623,
1241634,
1241635,
1241636,
1241637,
1241638,
1241639,
},
["Colocando Estilhaço"] = {
1228273,
},
["Pedra de Pórtico"] = {
1228297,
},
["Indumentária: Vestuário do Arauto d'Espírito"] = {
1228299,
},
["Peixplosão"] = {
1228301,
},
["Ocultamento à Vista"] = {
1228305,
},
["Rearmonizando"] = {
1228306,
},
["Chamar Águia Gigante"] = {
1228313,
},
["Falha Tectônica"] = {
1228314,
1228316,
1228318,
1228319,
},
["Indumentária: Vestuário do Arauto d'Alma"] = {
1228320,
},
["Void Cosmetic - Stage 1"] = {
1228322,
},
["Indumentária: Vestuário da Runa d'Espírito"] = {
1228323,
},
["Event send if Condition Met [DNT]"] = {
1228324,
1229389,
1230280,
1230585,
1245764,
1247418,
1270435,
1270678,
1270699,
},
["Indumentária: Vestuário da Runa d'Alma"] = {
1228326,
},
["Cenário do Ocaso"] = {
1228329,
},
["Arsenal: Coleção Tocada no Espírito"] = {
1228332,
},
["Adivinhação Líquida"] = {
1228333,
1229230,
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
["Loucura do Caos"] = {
1228345,
},
["Golpe Inconcebível"] = {
1228347,
1228348,
1228354,
},
["11.1 Character Cleanup Action  - Brann Bronzebeard Season 1 -> Season 2 Faction Standing Rollover"] = {
1228350,
},
["Golpes Inconcebíveis"] = {
1228351,
},
["Medidor de Caça às Presas"] = {
1228352,
1228508,
1228524,
1230208,
1230212,
1230256,
1230257,
1231136,
1231641,
1231676,
},
["Conversation: Accept [DNT]"] = {
1228353,
1270543,
},
["Punho de Elemêntio"] = {
1228356,
1228357,
1228358,
},
["[DNT] [AUTOGEN] Add Decor 837 To Storage"] = {
1228359,
},
["[DNT] [AUTOGEN] Add Decor 838 To Storage"] = {
1228360,
},
["[DNT] [AUTOGEN] Add Decor 839 To Storage"] = {
1228361,
},
["[DNT] [AUTOGEN] Add Decor 840 To Storage"] = {
1228362,
},
["Mochila de Ve'sto"] = {
1228383,
},
["Mochila de Om'sto"] = {
1228384,
},
["(WIP) Channel: Ogre, Cosmic Void Hands [DNT]"] = {
1228432,
},
["Marca de Poder"] = {
1228450,
1228454,
},
["Vulnerabilidade de Ressonância"] = {
1228458,
},
["Medidor de Caça"] = {
1228461,
1231638,
},
["Void Cosmetic - Stage 2"] = {
1228464,
},
["Detonação Ressoante"] = {
1228465,
},
["Void Cosmetic - Stage 3"] = {
1228469,
},
["Equipar Glaive"] = {
1228474,
},
["PvP - Racial + PvP Trinket Shared Trigger (Healers)"] = {
1228476,
},
["[DNT] Maintain Invis Vehicle Summon"] = {
1228481,
},
["[DNT] Invis Vehicle Summon"] = {
1228482,
1229688,
},
["[DNT] Ride Vehicle - Current Target"] = {
1228485,
},
["Teleportador Oeste"] = {
1228488,
},
["[DNT] Wagon Bot Aura (Founder's Point)"] = {
1228491,
},
["[DNT] Terminas Grab Visual"] = {
1228494,
1234910,
},
["Evocar Cerita"] = {
1228496,
},
["Localizar Presa"] = {
1228498,
1228499,
1289356,
},
["Disparo da Tempestade Titânica"] = {
1228504,
1228507,
1228511,
1228512,
},
["Prey Hunt Meter - Proc Trigger [DNT]"] = {
1228514,
1230259,
1231643,
},
["[DNT] Material Collection - Small"] = {
1228515,
},
["Sombras Subservientes"] = {
1228516,
},
["Protetor da Fissura"] = {
1228518,
},
["[DNT] Material Collection - Medium"] = {
1228519,
},
["[DNT] Material Collection - Large"] = {
1228520,
},
["[DNT] Material Collection - Tiny"] = {
1228521,
},
["[DNT] Machine visual"] = {
1228523,
},
["[DNT] Play Scene - Adarus kicked through Portal"] = {
1228527,
},
["Teleportador Leste"] = {
1228530,
},
["Enviar Ping a Adarus - Chutado!"] = {
1228731,
},
["Repeatable Event - Dastardly Duos - Mob - Widget - Survival Bonus (on player)"] = {
1228797,
},
["Lince Marcado pelo Caos"] = {
1228865,
},
["Rolo de Linho Brilhante"] = {
1228939,
},
["Rolo de Linho Brilhante Imbuído"] = {
1228940,
},
["Bandagem de Linho Brilhante"] = {
1228941,
},
["Coroa do Mártir"] = {
1228942,
},
["Luvas do Mártir"] = {
1228943,
},
["Banda do Mártir"] = {
1228944,
},
["Braceletes do Mártir"] = {
1228945,
},
["Vestimenta do Mártir"] = {
1228946,
},
["Perneiras do Mártir"] = {
1228947,
},
["Sapatilhas do Mártir"] = {
1228948,
},
["Dragonas do Mártir"] = {
1228949,
},
["Mortalha Sedosa do Seguidor"] = {
1228950,
},
["Elmo Cortesão"] = {
1228951,
},
["Luvas Cortesãs"] = {
1228952,
},
["Cinto Cortesão"] = {
1228953,
},
["Pulsos Cortesãos"] = {
1228954,
},
["Vestes Cortesãs"] = {
1228955,
},
["Calças Cortesãs"] = {
1228956,
},
["Sapatilhas Cortesãs"] = {
1228957,
},
["Manto Cortesão"] = {
1228958,
},
["Omoplatas Cortesãs"] = {
1228959,
},
["Forro de Seda de Fogo Solar"] = {
1228960,
1230364,
1241711,
1286623,
},
["Forro de Arcanotrama"] = {
1228961,
1229511,
1230205,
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
["Avental de Alquimia de Linho Brilhante"] = {
1228968,
},
["Chapéu de Culinária de Linho Brilhante do Chef"] = {
1228969,
},
["Chapéu de Encantamento de Linho Brilhante"] = {
1228970,
},
["Chapéu de Pescaria de Linho Brilhante"] = {
1228971,
},
["Chapéu de Herborismo de Linho Brilhante"] = {
1228972,
},
["Veste de Alfaiataria de Linho Brilhante"] = {
1228973,
},
["Magilinha de Seda de Fogo Solar"] = {
1228974,
1229437,
1229442,
},
["Magilinha de Arcanotrama"] = {
1228975,
1229450,
1229452,
1229453,
1229454,
},
["Magilinha de Linho Brilhante"] = {
1228976,
1229456,
1229457,
},
["Mochila de Linho Brilhante Imbuída"] = {
1228977,
},
["Algibeira de Reagentes de Linho Brilhante"] = {
1228978,
},
["Mochilão de Reagentes de Arcanotrama"] = {
1228979,
},
["Mochila de Seda de Fogo Solar"] = {
1228980,
},
["Braçadeiras de Fogo Solar"] = {
1228981,
},
["Manto de Fogo Solar"] = {
1228982,
},
["Botinas de Fogo Solar"] = {
1228983,
},
["Manto de Arcanotrama"] = {
1228985,
},
["Botinas de Arcanotrama"] = {
1228986,
},
["Faixa de Fogo Solar"] = {
1228987,
1241503,
1241522,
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
["[DNT] Material Creation - Medium"] = {
1229014,
1229015,
1229024,
1229026,
1251528,
1258045,
1258054,
1258242,
1258243,
},
["Usando Quebra-guaridas"] = {
1229017,
1229018,
1229019,
1229020,
1229021,
},
["[DNT] Material Creation - Large"] = {
1229028,
1229029,
1229030,
1229031,
1258046,
1258055,
1258244,
1258245,
},
["Splat!"] = {
1229032,
},
["Holy Fire Funeral Rites [DNT]"] = {
1229034,
},
["Visible Credit [DNT]"] = {
1229035,
},
["[DNT] Kill Credit: Garrison Mission"] = {
1229042,
},
["[DNT] Distance Tracker (Periodic)/Detector Quest"] = {
1229046,
},
["[DNT] [AUTOGEN] Add Decor 848 To Storage"] = {
1229048,
},
["Proteção Acionada"] = {
1229055,
1229244,
1231892,
},
["[DNT] [AUTOGEN] Add Decor 854 To Storage"] = {
1229056,
},
["[DNT] [AUTOGEN] Add Decor 855 To Storage"] = {
1229057,
},
["[DNT] [AUTOGEN] Add Decor 856 To Storage"] = {
1229058,
},
["[DNT] [AUTOGEN] Add Decor 857 To Storage"] = {
1229059,
},
["[DNT] [AUTOGEN] Add Decor 858 To Storage"] = {
1229060,
},
["[DNT] [AUTOGEN] Add Decor 859 To Storage"] = {
1229061,
},
["[DNT] [AUTOGEN] Add Decor 860 To Storage"] = {
1229062,
},
["[DNT] [AUTOGEN] Add Decor 861 To Storage"] = {
1229063,
},
["[DNT] [AUTOGEN] Add Decor 862 To Storage"] = {
1229064,
},
["[DNT] [AUTOGEN] Add Decor 863 To Storage"] = {
1229065,
},
["[DNT] [AUTOGEN] Add Decor 864 To Storage"] = {
1229066,
},
["Coletar Tapete Arredondado Renegado"] = {
1229067,
},
["[DNT] Tracker Ping"] = {
1229072,
},
["[DNT] Ping From Player - 30yd"] = {
1229082,
},
["[DNT] In My Neighborhood (Maintain Aura)"] = {
1229083,
},
["[DNT] [AUTOGEN] Add Decor 866 To Storage"] = {
1229117,
},
["[DNT] Scrying Vehicle Flight Aura"] = {
1229168,
},
["Adaga Ritual de Oferenda"] = {
1229174,
},
["[DNT] Scoreboard - End - UIToast"] = {
1229176,
1253233,
1273114,
1273115,
1273116,
1280008,
1280009,
1280010,
1283455,
1283462,
1283464,
1283466,
},
["Teleportador Pronto"] = {
1229178,
},
["[DNT] Void Teleport Out"] = {
1229179,
1250252,
},
["Transformação do Teleportador"] = {
1229183,
},
["Conversor de Energia Etérea"] = {
1229185,
1229186,
1229187,
1229188,
1230900,
1230912,
1230935,
1233899,
1233940,
1233949,
},
["Óculos Tintos de Mana"] = {
1229189,
1229190,
1229191,
1229192,
1232121,
1232205,
1232228,
1233377,
1233455,
1233456,
1233457,
1233458,
1233654,
1233655,
1233656,
},
["Dispositivo Zombeteiro"] = {
1229193,
1229194,
1229195,
1229196,
1231109,
1233898,
1233938,
1233948,
},
["Chapéu-bumerangue"] = {
1229197,
1229198,
1229199,
1229200,
1233109,
1233111,
1233141,
1233146,
1233148,
1233155,
1233224,
1233270,
1233271,
1233273,
1233659,
1233660,
1233661,
},
["Matriz de Sobreposição Etérea"] = {
1229201,
1229202,
1229203,
1229204,
1231216,
1231218,
1231219,
1231263,
1234847,
1234848,
1234849,
},
["Areias de K'aresh"] = {
1229205,
1229206,
1229207,
1229208,
1230698,
1230706,
1230708,
1230709,
1230710,
1233693,
1233694,
1233695,
1242469,
},
["Cristal de Desaceleração Temporal"] = {
1229209,
1229210,
1229211,
1229212,
1230309,
1230586,
1230588,
1233897,
1233937,
1233947,
},
["Égide Desgastada"] = {
1229213,
1229214,
1229215,
1229216,
1230148,
1230151,
1230166,
1233896,
1233936,
1233946,
},
["Cristal Amplificador de Áudio"] = {
1229217,
1229218,
1229219,
1229220,
1229461,
1233895,
1233935,
1233945,
},
["Conduíte do Vento Favorável"] = {
1229221,
1229222,
1229223,
1229224,
1229261,
1233894,
1233933,
1233942,
1315490,
1315491,
1315493,
1315495,
},
["[DNT] Scrying Vehicle Departure Teleport"] = {
1229227,
1258273,
},
["Nuvem de Tinta"] = {
1229229,
},
["Enviar Ping a Leona - Q02 - Conversa ao Aceitar Missão 2. Ping"] = {
1229231,
},
["Enviar Ping a Leona - Q02 - Conversa ao Aceitar Missão 1. Atraso de Cobertura"] = {
1229232,
},
["Override [DNT]"] = {
1229234,
1231814,
1231818,
1231821,
1231824,
1232113,
1256891,
1257059,
1257061,
1270966,
1271686,
},
["Exaurir Quebra-guaridas"] = {
1229235,
1232114,
},
["[DNT] Ping - Close to Large Traveler"] = {
1229237,
},
["[DNT] Scoreboard - Points - Basic Nodes"] = {
1229238,
},
["[DNT] Ping - Closer to Large Traveler"] = {
1229239,
},
["[DNT] Scoreboard - Points - Large Materials"] = {
1229240,
},
["[DNT] Ping - Closest to Large Traveler"] = {
1229242,
},
["Pré-empanturramento"] = {
1229243,
},
["Ping Leona - Q02 - Boss Area Conversation - Ping (SMART)"] = {
1229245,
},
["Rune Visual [DNT]"] = {
1229256,
},
["[DNT] RESET - Points, Player Scores"] = {
1229258,
},
["[DNT] Avoid The Road"] = {
1229260,
},
["Borrasca Etérica"] = {
1229262,
},
["[DNT] RESET - Points, Public Contribution Trackers"] = {
1229263,
1243538,
},
["Morcevil Guarda-sangue"] = {
1229264,
},
["Bênção da Abundância"] = {
1229266,
1229501,
1229681,
1289575,
},
["[DNT] Apply large traveler triggers"] = {
1229267,
},
["Zéfiro Etérico"] = {
1229270,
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
["[DNT] Arathi Armor"] = {
1229285,
},
["Morcevil Esquecido"] = {
1229286,
},
["Thief Appears [DNT]"] = {
1229287,
},
["Morcevil Repulsivo"] = {
1229288,
},
["Stopped [DNT]"] = {
1229290,
},
["[DNT] Brain Channel - Wave Anim - 3 sec"] = {
1229292,
},
["Stopping [DNT]"] = {
1229294,
},
["Lince Portador"] = {
1229295,
},
["Recompensa do Resplendor da Chama"] = {
1229302,
1229303,
1229304,
},
["[DNT]Ethereal Spawn anim"] = {
1229309,
},
["Rumbling Ground Visual"] = {
1229314,
},
["[DNT] Doomhammer Kills Lothar RTC"] = {
1229315,
},
["[DNT] Void Missile"] = {
1229362,
},
["Caçando Presa"] = {
1229363,
},
["Cheiro de Presa"] = {
1229364,
1300152,
1300157,
1300163,
},
["[DNT] Target Check Ping"] = {
1229365,
},
["[DNT] Accept Wrapper"] = {
1229367,
},
["[DNT] Abandon Wrapper"] = {
1229368,
},
["Summon Track [DNT]"] = {
1229373,
},
["Assistente de Rotação"] = {
1229376,
},
["Bocadinho"] = {
1229381,
},
["Petisco"] = {
1229382,
},
["Canalizar: Consumo Atordoante"] = {
1229386,
},
["Prey Teleport - Zul Aman - Bear Loa Shrine [DNT]"] = {
1229388,
},
["Brann"] = {
1229390,
},
["Estabilização de Entrada"] = {
1229394,
1242143,
},
["[DNT] Remix Credit - Garrison"] = {
1229408,
},
["Tracking Aura - Serving [DNT]"] = {
1229414,
1240298,
},
["Centro da atenção"] = {
1229421,
},
["Centro da Atenção (Grau 2)"] = {
1229422,
},
["Centro da Atenção (Grau 3)"] = {
1229424,
},
["[DNT] 12.0 Blacksmithing Recipe Spell Template"] = {
1229427,
},
["Feitas pra Bater"] = {
1229445,
},
["Feitas pra Bater (Grau 2)"] = {
1229447,
},
["Feitas pra Bater (Grau 3)"] = {
1229448,
},
["Feitas pra Bater (Grau 4)"] = {
1229449,
},
["Inderrotável"] = {
1229455,
},
["Inderrotável (2 vezes)"] = {
1229458,
},
["Inderrotável (3 vezes)"] = {
1229459,
},
["Feixe do Estilhaço da Caverna"] = {
1229460,
},
["Travelling Merchant [DNT]"] = {
1229464,
},
["Melhore!"] = {
1229467,
},
["Stopped - Blocker Aura [DNT]"] = {
1229470,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - Latest - Yards"] = {
1229477,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - Highest Yards"] = {
1229478,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - Latest - Spotlight Time"] = {
1229479,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - Highest Spotlight Time"] = {
1229480,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - Highest - Score per ilvl"] = {
1229481,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - Latest Survival Run"] = {
1229482,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - Highest Survival Run"] = {
1229483,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - Latest Score per ilvl"] = {
1229484,
},
["Ping Leona - Q07 - Adarus Kicked - Ritual Complete 1. Delay Cover"] = {
1229486,
},
["Ping Leona - Q07 - Adarus Kicked - Ritual Complete 2. Ping"] = {
1229489,
},
["Repeatable Event - Dastardly Duos - Podium - Choose Metric - Highest - Score per ilvl"] = {
1229490,
},
["[DNT] Remix Credit - Troops"] = {
1229491,
},
["Evento Repetível - Duplas da Discórdia - Pódio - Escolher Métrica - Maior Duração da Sobrevivência"] = {
1229492,
},
["Repeatable Event - Dastardly Duos - Podium - Choose Metric - Highest Time in Spotlight"] = {
1229493,
},
["Evento Repetível - Duplas da Discórdia - Pódio - Escolher Métrica - Finais - Metros Finais"] = {
1229494,
},
["[DNT] Remix Credit - Turn In Wrapper"] = {
1229495,
},
["Repeatable Event - Dastardly Duos - Podium - Choose Metric - Latest - Time in Spotlight"] = {
1229496,
},
["Evento Repetível - Duplas da Discórdia - Pódio - Escolher Métrica - Metros Finais"] = {
1229497,
},
["[DNT] Remix Credit - Tech Tree"] = {
1229498,
},
["Repeatable Event - Dastardly Duos - Podium - Choose Metric - Latest - Survival Length"] = {
1229499,
},
["Repeatable Event - Dastardly Duos - Podium - Choose Metric - Latest - Score per ilvl"] = {
1229500,
},
["Geração Acelerada"] = {
1229502,
1230088,
1230094,
},
["Ovo de Aranha Irrompendo"] = {
1229507,
},
["Bônus da Abundância – Controlador"] = {
1229514,
},
["Martelo do Ferreiro Abençoado pelo Sol"] = {
1229598,
},
["Faca do Coureiro Abençoada pelo Sol"] = {
1229599,
},
["Faca de Esfolamento Abençoada pelo Sol"] = {
1229600,
},
["Picareta Abençoada pelo Sol"] = {
1229601,
},
["Foice Abençoada pelo Sol"] = {
1229602,
},
["Caixa de Ferramentas do Ferreiro Abençoada pelo Sol"] = {
1229603,
},
["Jogo de Ferramentas do Coureiro Abençoado pelo Sol"] = {
1229604,
},
["Conjunto de Agulhas Abençoado pelo Sol"] = {
1229605,
},
["Martelo do Ferreiro Talassiano"] = {
1229606,
},
["Faca do Coureiro Talassiano"] = {
1229607,
},
["Faca de Esfolamento Talassiana"] = {
1229608,
},
["Picareta Talassiana"] = {
1229609,
},
["Gadanha Talassiana"] = {
1229610,
},
["Caixa de Ferramentas do Ferreiro Talassiano"] = {
1229611,
},
["Jogo de Ferramentas do Coureiro Talassiano"] = {
1229612,
},
["Conjunto de Agulhas Talassiano"] = {
1229613,
},
["Machado Pesado Primeforjado"] = {
1229614,
},
["Divisor Albaforjado"] = {
1229615,
},
["Maça de Guerra Albaforjada"] = {
1229616,
},
["Soqueiras Primeforjadas"] = {
1229617,
},
["Lâmina Longa Albaforjada"] = {
1229618,
},
["Gume Albaforjado"] = {
1229619,
},
["Faca Ritualística Albaforjada"] = {
1229620,
},
["Manoplas Temperadas em Sangue"] = {
1229621,
},
["Brafoneiras Temperadas em Sangue"] = {
1229622,
},
["Braçadeiras Temperadas em Sangue"] = {
1229623,
},
["Perneiras Temperadas em Sangue"] = {
1229624,
},
["Bacinete Temperado em Sangue"] = {
1229625,
},
["Baluarte Temperado em Sangue"] = {
1229626,
},
["Correão Temperado em Sangue"] = {
1229627,
},
["Guarda-peito Temperado em Sangue"] = {
1229628,
},
["Grevas Temperadas em Sangue"] = {
1229629,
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
["Picador do Andarilho"] = {
1229646,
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
["Ultimato do Quebra-feitiço"] = {
1229656,
},
["Glaive de Guerra do Quebra-feitiço"] = {
1229657,
},
["Lâmina do Quebra-feitiço"] = {
1229658,
},
["Misericórdia do Andarilho"] = {
1229659,
},
["Determinação do Quebra-feitiço"] = {
1229660,
},
["Dragonas do Quebra-feitiço"] = {
1229661,
},
["Braçadeiras do Quebra-feitiço"] = {
1229662,
},
["Guarda-pernas do Quebra-feitiço"] = {
1229663,
},
["Murça do Quebra-feitiço"] = {
1229664,
},
["Repreensão do Quebra-feitiço"] = {
1229665,
},
["Cinturão do Quebra-feitiço"] = {
1229666,
},
["Cota do Quebra-feitiço"] = {
1229667,
},
["Marcha do Quebra-feitiço"] = {
1229668,
},
["Random Cone Missiles [DNT]"] = {
1229669,
},
["[DNT] Key Consumed Cosmetic"] = {
1229675,
},
["[DNT] Material Orb - Invis Aura"] = {
1229676,
1251544,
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
["[DNT] Debug Out Of Intermission"] = {
1229687,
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
["[DNT] Arena Phase Transition - IN - Active"] = {
1229703,
},
["Evento Repetível - Duplas da Discórdia - Pódio - Escolher Métrica - Último - nvl-i"] = {
1229706,
},
["[DNT] Phase Transition - Pt 03d - AICast Conversation"] = {
1229711,
},
["[DNT] Bonus Obj C - Runaway Squash"] = {
1229721,
1242525,
1242559,
1243511,
},
["[DNT] Boss Taunt"] = {
1229722,
},
["[DNT] Exit - Kick Out Sequence"] = {
1229723,
1229724,
1229725,
1229726,
1242706,
1242707,
1242708,
1242872,
1242873,
1243531,
1243532,
1243533,
1251346,
1251347,
1251348,
1279079,
1285955,
1286199,
1289572,
1292060,
1312193,
1312194,
1312196,
1312197,
},
["[DNT] Bubble Attack Missile"] = {
1229727,
},
["[DNT] Bone Bunny Visual"] = {
1229731,
},
["[DNT] AoE Taunt"] = {
1229732,
},
["Infestação de Floraluz"] = {
1229735,
1229943,
1253826,
1254038,
},
["Block [DNT]"] = {
1229740,
},
["Percepção de Arcanotrama"] = {
1229746,
},
["Ping (DNT)"] = {
1229747,
1234019,
1246333,
1246505,
1249191,
},
["[DNT] Energy Color"] = {
1229749,
},
["Manutenção do Portal na Hora Certa"] = {
1229751,
},
["[DNT] 12.0 Inscription Recipe Spell Template"] = {
1229752,
},
["Engrenagem da Canção"] = {
1229755,
},
["Rebimboca de Alma"] = {
1229853,
},
["Lumifluxo"] = {
1229855,
},
["Engrenagem Aperfeiçoada"] = {
1229856,
},
["Engrenagem Engraxada"] = {
1229857,
},
["Engrenagem Consistente"] = {
1229858,
},
["Engrenagem de Fluxo"] = {
1229859,
},
["Visor-zoom de Evinúcleo"] = {
1229862,
},
["Vulto de Evinúcleo"] = {
1229863,
},
["Reconhecimento de Evinúcleo"] = {
1229864,
},
["Protetor Ocular de Evinúcleo"] = {
1229865,
},
["Amarra de Pulso de Evinúcleo"] = {
1229866,
},
["Braceletes de Evinúcleo"] = {
1229867,
},
["Braçadeiras de Corrente de Evinúcleo"] = {
1229868,
},
["Peso de Engrenagem de Evinúcleo"] = {
1229869,
},
["Invólucro Ocular de Aeterlúmen"] = {
1229870,
},
["Optovisores de Aeterlúmen"] = {
1229871,
},
["Proteção de Visão de Aeterlúmen"] = {
1229872,
},
["Guarda de Sol de Aeterlúmen"] = {
1229873,
},
["Manilhas Sedosas de Aeterlúmen"] = {
1229874,
},
["Embraces de Aeterlúmen"] = {
1229875,
},
["Braceletes de Aeterlúmen"] = {
1229876,
},
["Guardas de Aeterlúmen"] = {
1229877,
},
["Pisa-leves de Aeterlúmen"] = {
1229878,
},
["Pisantes de Aeterlúmen"] = {
1229879,
},
["Trambotas de Aeterlúmen"] = {
1229880,
},
["Pisoteadores de Aeterlúmen"] = {
1229881,
},
["Óculos de Tecido Quel'dorei"] = {
1229882,
},
["Optovisores de Couro Quel'dorei"] = {
1229883,
},
["Mortalha de Malha Quel'dorei"] = {
1229884,
},
["Visor Quel'dorei"] = {
1229885,
},
["Manilhas Sedosas Quel'dorei"] = {
1229886,
},
["Embraces Quel'dorei"] = {
1229887,
},
["Braceletes Quel'dorei"] = {
1229888,
},
["Guardas Quel'dorei"] = {
1229889,
},
["Pisa-leves Quel'dorei"] = {
1229890,
},
["Pisantes Quel'dorei"] = {
1229891,
},
["Trambotas Quel'dorei"] = {
1229892,
},
["Pisoteadores Quel'dorei"] = {
1229893,
},
["Lanterna de Cabeça Sin'dorei"] = {
1229894,
},
["Vara Amadora de Andarilho"] = {
1229895,
},
["Multiferramenta de Sucateiro"] = {
1229896,
},
["Capacete Dourado Sin'dorei"] = {
1229897,
},
["Torquês de Andarilho"] = {
1229898,
},
["Algibeira de Pedra de Andarilho"] = {
1229899,
},
["Tesoura de Tecido de Andarilho"] = {
1229900,
},
["Visor de Sucata de Sucateiro"] = {
1229901,
},
["Vara de Pescar Sin'dorei"] = {
1229902,
},
["Multiferramenta de Sucateiro Turbo"] = {
1229903,
},
["Capacete de Andarilho"] = {
1229904,
},
["Torquês Sin'dorei"] = {
1229905,
},
["Bolsão de Sucateiro"] = {
1229906,
},
["Tesourinhas Sin'dorei"] = {
1229907,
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
1229916,
1246298,
1246299,
},
["M3D1 de Bolso"] = {
1229917,
},
["Detonadores de Tornozelo Cinéticos"] = {
1229919,
1246302,
1246303,
1246304,
1246305,
1246306,
1246307,
1246308,
},
["P51U, Filhotinho Sossegado"] = {
1229921,
1259648,
},
["B1P, Calcinador de Almas"] = {
1229922,
1246309,
1279407,
},
["Vínculo Anímico de Emergência"] = {
1229923,
1247510,
1259644,
1259645,
1259646,
},
["M3D1"] = {
1229924,
1286390,
},
["C40 D3 GU4RD4"] = {
1229926,
1259647,
},
["Botão Vermelho Peculiar"] = {
1229927,
},
["Gerador de Buraco de Minhoca: Quel'thalas"] = {
1229928,
},
["[DNT] 12.0 Engineering Recipe Spell Template"] = {
1229931,
},
["Pé-ligeiro de Evinúcleo"] = {
1229935,
},
["Rasteiras Costuradas de Evinúcleo"] = {
1229936,
},
["Corredoras de Evinúcleo"] = {
1229937,
},
["Placas de Pés de Evinúcleo"] = {
1229938,
},
["Devoração de Crorg"] = {
1229945,
},
["Tinta de Sienna"] = {
1230016,
},
["Tinta de Munsell"] = {
1230017,
},
["Raizeroth Codificada"] = {
1230018,
},
["Código de Alma"] = {
1230019,
},
["Rolo de Macarrão Amador"] = {
1230020,
},
["Bastão de Mistura do Alquimista Amador"] = {
1230021,
},
["Pena do Escriba Amador"] = {
1230022,
},
["Rolo de Macarrão Sin'dorei"] = {
1230023,
},
["Bastão de Mistura do Alquimista Sin'dorei"] = {
1230024,
},
["Pena Sin'dorei"] = {
1230025,
},
["Tratado Talassiano sobre Ferraria"] = {
1230026,
},
["Tratado Talassiano sobre Mineração"] = {
1230027,
},
["Tratado Talassiano sobre Herborismo"] = {
1230028,
},
["Tratado Talassiano sobre Joalheria"] = {
1230029,
},
["Tratado Talassiano sobre Encantamento"] = {
1230030,
},
["Tratado Talassiano sobre Couraria"] = {
1230031,
},
["Tratado Talassiano sobre Escrivania"] = {
1230032,
},
["Tratado Talassiano sobre Alfaiataria"] = {
1230033,
},
["Tratado Talassiano sobre Alquimia"] = {
1230034,
},
["Tratado Talassiano sobre Esfolamento"] = {
1230035,
},
["Tratado Talassiano sobre Engenharia"] = {
1230036,
},
["Missiva Talassiana do Gumepresto"] = {
1230037,
},
["Missiva Talassiana do Inigualável"] = {
1230038,
},
["Missiva Talassiana do Harmonioso"] = {
1230039,
},
["Missiva Talassiana do Clarão de Fogo"] = {
1230040,
},
["Missiva Talassiana da Febre Ardente"] = {
1230041,
},
["Missiva Talassiana da Aurora"] = {
1230042,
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
1230050,
1276340,
1276471,
1276718,
1277389,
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
["Bastão do Faunador"] = {
1230055,
},
["Bengala do Florador"] = {
1230056,
},
["Lampião do Guardirraiz"] = {
1230057,
},
["Confiança do Faunador"] = {
1230058,
},
["Cajado-pique de Aln'hara"] = {
1230059,
},
["Bengala de Aln'hara"] = {
1230060,
},
["Lanterna de Aln'hara"] = {
1230061,
},
["Ramo Fulminante de Aln'hara"] = {
1230062,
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
["Domínio de Negraluna: Sangue"] = {
1230070,
},
["Domínio de Negraluna: Podridão"] = {
1230071,
},
["Domínio de Negraluna: Caçada"] = {
1230072,
},
["Domínio de Negraluna: Caos"] = {
1230073,
},
["Signo de Negraluna: Sangue"] = {
1230074,
},
["Signo de Negraluna: Podridão"] = {
1230075,
},
["Signo de Negraluna: Caçada"] = {
1230076,
},
["Signo de Negraluna: Caos"] = {
1230077,
},
["Transcrever: Caos"] = {
1230078,
},
["Inscrever: Caos"] = {
1230079,
},
["Transcrever: Podridão"] = {
1230080,
},
["Inscrever: Podridão"] = {
1230081,
},
["Transcrever: Caçada"] = {
1230082,
},
["Inscrever: Caçada"] = {
1230083,
},
["Transcrever: Sangue"] = {
1230084,
},
["Inscrever: Sangue"] = {
1230085,
},
["Lançando a partir do caderno restaurado"] = {
1230096,
1240764,
},
["11.1.7 Lorewalking - Elves - Mind Flay"] = {
1230101,
},
["[DNT] Hold Loop High Priority"] = {
1230103,
},
["Chispeiro Larápio"] = {
1230104,
},
["Reavaliar"] = {
1230111,
},
["Void Portal Visual [DNT]"] = {
1230114,
1240461,
1240462,
1240650,
1240681,
},
["[DNT] Material Creation - Tiny"] = {
1230118,
1230119,
1230120,
1230121,
1258043,
1258050,
1258236,
1258237,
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
["Test Aura [DNT]"] = {
1230141,
},
["Evocar Destien"] = {
1230149,
},
["[DNT] Scoreboard - End - Calculation"] = {
1230152,
1253231,
},
["Sequência Fatal"] = {
1230153,
1230916,
},
["Void Beam - Between Wards 1 and 2 [DNT]"] = {
1230159,
},
["Fragilidade Mortal"] = {
1230168,
},
["Aura Guardiã de Destien"] = {
1230175,
},
["Aura Guardiã de Fiote"] = {
1230176,
},
["Aura Guardiã de Cerita"] = {
1230177,
},
["Aura Guardiã de Kitzy"] = {
1230178,
},
["Evocar Fiote"] = {
1230182,
},
["Evocar Kitzy"] = {
1230184,
},
["[DNT] Periodic Summon Siphoid"] = {
1230192,
},
["[DNT] Summon Siphoid"] = {
1230193,
},
["[DNT] Update Phase"] = {
1230195,
},
["[DNT] Void Precast"] = {
1230204,
1234281,
1259632,
},
["[DNT] Dead Berserker Cosmetic"] = {
1230207,
},
["Create Trait Config"] = {
1230209,
1230210,
},
["[DNT] Void Frayed Hand"] = {
1230211,
},
["Consumir Signo de Severum"] = {
1230214,
},
["Evocar Caçador Goblin"] = {
1230220,
},
["Lâminas Uivantes"] = {
1230223,
1231082,
1231083,
},
["Amostra Experimental"] = {
1230227,
},
["[DNT] Alleria Kill Arena Combatant"] = {
1230232,
},
["Coletando Informações"] = {
1230233,
},
["Transição de Fase P2 -> P1B"] = {
1230234,
},
["[DNT] Kill Arena Combatant - Periodic"] = {
1230235,
},
["[Do not use]Soulflare Sacrifice"] = {
1230236,
},
["Sacrifício do Clarão da Alma"] = {
1230237,
1230240,
},
["Translocador da Manaforja"] = {
1230238,
1230253,
1230274,
1230789,
1230790,
1230791,
1230792,
1232613,
1232614,
1235017,
1235018,
1243137,
1243138,
1244638,
1244640,
1248963,
1248965,
},
["Alinhar Proteção"] = {
1230244,
},
["[DNT] Kill Arena Combatant - Damage"] = {
1230246,
},
["[DNT] Missile Impact Pt 01"] = {
1230248,
},
["[DNT] Alleria Kill Arena Combatant - Area"] = {
1230250,
},
["<DNT> Cancel Ward Aura"] = {
1230251,
},
["Evocar Conjurante Dracthyr"] = {
1230260,
},
["[DNT] Torentia Phase Aura"] = {
1230262,
},
["[Do not use]Mega Arcane Transformation"] = {
1230265,
1230369,
},
["Ofensiva Gélida"] = {
1230272,
1230273,
},
["Grilhões da Alma do Observador"] = {
1230281,
1230285,
1231065,
},
["[DNT] Summon Beast"] = {
1230282,
1270252,
},
["Vento Norte"] = {
1230284,
},
["Extrair Feromônio"] = {
1230286,
},
["[DNT] Start Run"] = {
1230299,
},
["[DNT] Detective Mode"] = {
1230318,
},
["Void Beam - Between Wards 2 and 3 [DNT]"] = {
1230332,
},
["[DNT] Scry Ping Vehicle Visual"] = {
1230350,
},
["[DNT] Dummy Passenger Visual"] = {
1230354,
},
["[DNT] Vehicle Takeoff Leap"] = {
1230355,
},
["Civis em Fuga"] = {
1230356,
1230363,
},
["[DNT] Face Random Direction"] = {
1230359,
},
["Perspicácia Radiante"] = {
1230366,
},
["[DNT] Pseudopod Cosmetic"] = {
1230368,
},
["Peridoto Veloz"] = {
1230437,
},
["Peridoto Mortal"] = {
1230439,
},
["Peridoto Primoroso"] = {
1230440,
},
["Peridoto Versátil"] = {
1230441,
},
["Peridoto Veloz Impecável"] = {
1230442,
},
["Peridoto Mortal Impecável"] = {
1230443,
},
["Peridoto Primoroso Impecável"] = {
1230444,
},
["Peridoto Versátil Impecável"] = {
1230445,
},
["Lápis Veloz"] = {
1230446,
},
["Lápis Mortal"] = {
1230447,
},
["Lápis Primoroso"] = {
1230448,
},
["Lápis Versátil"] = {
1230449,
},
["Lápis Veloz Impecável"] = {
1230450,
},
["Lápis Mortal Impecável"] = {
1230451,
},
["Lápis Primoroso Impecável"] = {
1230452,
},
["Lápis Versátil Impecável"] = {
1230453,
},
["Ametista Veloz"] = {
1230454,
},
["Ametista Mortal"] = {
1230455,
},
["Ametista Primorosa"] = {
1230456,
},
["Ametista Versátil"] = {
1230457,
},
["Ametista Veloz Impecável"] = {
1230458,
},
["Ametista Mortal Impecável"] = {
1230459,
},
["Ametista Primorosa Impecável"] = {
1230460,
},
["Ametista Versátil Impecável"] = {
1230461,
},
["Granada Veloz"] = {
1230462,
},
["Granada Mortal"] = {
1230463,
},
["Granada Primorosa"] = {
1230464,
},
["Granada Versátil"] = {
1230465,
},
["Granada Veloz Impecável"] = {
1230466,
},
["Granada Mortal Impecável"] = {
1230467,
},
["Granada Primorosa Impecável"] = {
1230468,
},
["Granada Versátil Impecável"] = {
1230469,
},
["Diamante do Canto Eterno Poderoso"] = {
1230470,
1258209,
},
["Diamante do Canto Eterno Telúrico"] = {
1230471,
1258210,
},
["Diamante do Canto Eterno Estoico"] = {
1230472,
},
["Diamante do Canto Eterno Indecifrável"] = {
1230473,
},
["Prisma Caleidoscópico"] = {
1230474,
},
["Lente Sin'dorei"] = {
1230475,
},
["Ampola de Vitrissol"] = {
1230476,
},
["Íris Focalizadora Prismática"] = {
1230477,
1251906,
1252383,
1252389,
1252411,
},
["Bandoleira de Gemas Estabilizadora"] = {
1230478,
1251905,
},
["Elo do Adorador dos Loas"] = {
1230479,
1251904,
},
["Prisma de Peridoto de Harandar"] = {
1230481,
},
["Prisma de Lápis Amani"] = {
1230482,
},
["Prisma de Ametista Tenebrosa"] = {
1230483,
},
["Prisma de Granada Sanguínea"] = {
1230484,
},
["Elo Sin'dorei Magistral"] = {
1230485,
},
["Amuleto Sin'dorei Magistral"] = {
1230486,
},
["Sinete das Bênçãos Azerothianas"] = {
1230487,
1251902,
},
["Torque de Fênix Talassiana"] = {
1230488,
1251815,
},
["Elo de Cobre Rebrilhante"] = {
1230489,
},
["Patuá Noturno"] = {
1230490,
},
["Estilhaço Focalizador de Luaprata"] = {
1230491,
},
["Lupas de Luaprata"] = {
1230492,
},
["Focalizador de Fonte Fantástico"] = {
1230493,
},
["Bifocais do Biógrafo Audaz"] = {
1230494,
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
1230499,
1235258,
1235264,
1235266,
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
["[DNT] Pseudopod Eject"] = {
1230508,
},
["Sacrifício de Mana"] = {
1230513,
1230529,
},
["11.1.5 Evento Repetível - Duplas da Discórdia - Rastreamento - Chefe Derrotado - Falagrum"] = {
1230514,
},
["11.1.5 Evento Repetível - Duplas da Discórdia - Rastreamento - Chefe Derrotado - Walden"] = {
1230516,
},
["11.1.5 Evento Repetível - Duplas da Discórdia - Rastreamento - Chefe Derrotado - Silverlaine"] = {
1230518,
},
["11.1.5 Evento Repetível - Duplas da Discórdia - Rastreamento - Chefe Derrotado - Gargulmar"] = {
1230519,
},
["11.1.5 Evento Repetível - Duplas da Discórdia - Rastreamento - Chefe Derrotado - Thespia"] = {
1230520,
},
["11.1.5 Evento Repetível - Duplas da Discórdia - Rastreamento - Chefe Derrotado - Badulak"] = {
1230521,
},
["11.1.5 Repeatable Event - Dastardly Duos - Tracking - Boss Defeated - Foe Reaper"] = {
1230522,
},
["11.1.5 Evento Repetível - Duplas da Discórdia - Rastreamento - Chefe Derrotado - Crono-lorde"] = {
1230523,
},
["11.1.5 Evento Repetível - Duplas da Discórdia - Rastreamento - Chefe Derrotado - Broggok"] = {
1230524,
},
["11.1.5 Evento Repetível - Duplas da Discórdia - Rastreamento - Chefe Derrotado - Ossorrange"] = {
1230525,
},
["Increment Quest Objective (DNT)"] = {
1230528,
},
["Rommath Anim [DNT]"] = {
1230540,
},
["Contra a Horda Sombria"] = {
1230541,
1230542,
},
["Pegando Projetor"] = {
1230543,
},
["Salpicado de Esporos"] = {
1230544,
},
["[DNT] Fungal Feast"] = {
1230546,
},
["[DNT] Void Gate Destroyed"] = {
1230547,
},
["Miúdo"] = {
1230550,
1230555,
},
["Carne do Caos"] = {
1230553,
1230556,
},
["Cachorro-quente \"Desafiador\""] = {
1230570,
},
["Com Gases"] = {
1230575,
},
["[DNT] Stalker Corpse Arrow"] = {
1230582,
},
["Event send if Condition Met and Cancel Timepiece Aura [DNT]"] = {
1230591,
},
["[DNT] Accept Quest"] = {
1230594,
1231260,
1251493,
},
["Tempos da Corrida: Ousadia do Oásis"] = {
1230599,
},
["Núcleo Etéreo"] = {
1230600,
1230648,
},
["Portal Set [DNT]"] = {
1230602,
},
["Livro na Boca do Cachorro"] = {
1230607,
},
["Manopla Tonteante"] = {
1230608,
},
["Assign Portal World States [DNT]"] = {
1230618,
},
["Nulabomba - Passar por Cima"] = {
1230622,
1230627,
},
["Tracking Aura - Cooking [DNT]"] = {
1230629,
1240295,
},
["Infecção Estranha"] = {
1230631,
},
["[DNT] Frayed Thread Acquired Aura"] = {
1230644,
},
["Pacote de Brasões Etéreos Rúnicos"] = {
1230660,
},
["Algibeira de Brasões Etéreos Entalhados"] = {
1230662,
1245639,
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
["DUMMY - You're in a Dome! [DNT]"] = {
1230672,
},
["Espaguetificação"] = {
1230674,
1230675,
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
["[DNT] Scrying End Summon"] = {
1230682,
},
["[DNT] Monstrous Voidscythe Attack"] = {
1230684,
},
["Fé da Retidão"] = {
1230685,
},
["Vamos Voltar"] = {
1230686,
},
["[DNT] Gorging - Anim"] = {
1230687,
},
["Vigilância Ordenada"] = {
1230688,
},
["[DNT] Gorging - Meat"] = {
1230689,
},
["Esmagamento Cósmico"] = {
1230690,
1230691,
1230692,
},
["[DNT] Fear Area"] = {
1230694,
},
["DUMMY - You're Crossing a Dome Threshold! [DNT]"] = {
1230701,
},
["Empanturrado de Caos"] = {
1230707,
},
["Diabo da Areia"] = {
1230713,
1230714,
},
["[DNT] Gorged with Strife Proc Aura"] = {
1230715,
},
["Distribuir Vários Panfletos"] = {
1230718,
},
["Lingote de Cobre Refulgente"] = {
1230761,
},
["Liga Crepuscular"] = {
1230762,
},
["Liga Excelente"] = {
1230763,
},
["Martelo de Reparo do Mestre Talassiano"] = {
1230765,
},
["Pés Ligeiros da Travessa do Assassino"] = {
1230766,
1237361,
1237362,
},
["Paliçada do Cavaleiro Comandante"] = {
1230767,
1237608,
1239399,
},
["Anzol da Travessa do Assassino"] = {
1230768,
1237874,
1237882,
1250528,
1250529,
},
["Martelo do Ferreiro Forjado em Sol"] = {
1230769,
},
["[DNT] Phase Fatestealer Cosmetic"] = {
1230771,
},
["Hammer of Perdition [DNT]"] = {
1230774,
},
["[DNT] Kill Karion"] = {
1230776,
},
["Evocar Draco Bronze"] = {
1230777,
},
["[DNT] Kill Karion Missile"] = {
1230778,
},
["[DNT] Kill Karion Target Finder"] = {
1230785,
},
["test test test (Hufton)"] = {
1230787,
},
["[DNT] Kill Karion Periodic Aura"] = {
1230788,
},
["[DNT] [AUTOGEN] Add Decor 916 To Storage"] = {
1230793,
},
["[DNT] Lothraxion Fire Fists"] = {
1230803,
},
["Carregar Pilha de Tocos WA (Kit de Animação Cintura Acima)"] = {
1230804,
},
["Camberon explica o caldeirão dele"] = {
1230805,
},
["Armamentos Sacros"] = {
1230810,
1230813,
},
["Extrato Entrópico"] = {
1230854,
},
["Flora Composta"] = {
1230855,
1248781,
},
["Sinergista Maravilhoso"] = {
1230856,
},
["Caldeirão de Poções da Luz Caótica"] = {
1230857,
},
["Preservação da Luz"] = {
1230858,
1235568,
},
["Poção da Imprudência"] = {
1230859,
1236994,
1248832,
},
["Grogue da Impulsividade Desenfreada"] = {
1230860,
1236998,
1237154,
1248834,
},
["Pedra Filosofal Primeva"] = {
1230861,
1244876,
},
["Poção dos Sonhos Devorados"] = {
1230862,
1239479,
1248831,
},
["Poção do Fanatismo"] = {
1230863,
1238443,
1248796,
},
["Extrato Amani"] = {
1230864,
1263074,
},
["Poção de Mana Fundida com Luz"] = {
1230865,
1236648,
1244942,
},
["Poção de Vida de Luaprata"] = {
1230866,
1234768,
},
["Tintura Envolta em Caos"] = {
1230867,
1248839,
},
["Soro Revigorante"] = {
1230868,
},
["Potencial da Luz"] = {
1230869,
1236616,
1243219,
},
["Frasco de Finesse Haranir"] = {
1230870,
1236767,
},
["Tubo de Engenhosidade Haranir"] = {
1230872,
1239755,
1248848,
},
["Frasco da Percepção Haranir"] = {
1230873,
1236763,
1248849,
},
["Caldeirão de Frascos Sin'dorei"] = {
1230874,
},
["Frasco da Resistência Talassiana"] = {
1230875,
1235057,
},
["Frasco dos Magísteres"] = {
1230876,
1235108,
1248845,
},
["Frasco dos Cavaleiros Sangrentos"] = {
1230877,
1235110,
1248842,
},
["Frasco do Sol Partido"] = {
1230878,
1235111,
1248840,
},
["Frasco Cruel da Honra Talassiana"] = {
1230883,
1239355,
},
["Pedra do Alquimista do Magíster"] = {
1230885,
1280591,
},
["Tônico da Iluminação"] = {
1230886,
},
["Transmutar: Grânulo de Magia Selvagem"] = {
1230887,
},
["Transmutar: Grânulo de Caos Puro"] = {
1230888,
},
["Transmutar: Grânulo de Energia Primeva"] = {
1230889,
},
["Transmutar: Grânulo de Luz"] = {
1230890,
},
["Caixa de Rochas"] = {
1230891,
},
["Buquê de Ervas"] = {
1230892,
1248784,
},
["Cardume de Joias"] = {
1230893,
1248787,
},
["[DNT] Sacred Armament"] = {
1230894,
},
["Chama Sagrada de Lothráxion"] = {
1230898,
1231784,
},
["[DNT] Arena Override 01"] = {
1230904,
},
["[DNT] Arena Override 02"] = {
1230905,
},
["[DNT] Arena Override 03"] = {
1230906,
},
["Abundance - Phase 1 Aura"] = {
1230909,
},
["Cosmetic Orbs"] = {
1230910,
},
["[DNT] Powered Up"] = {
1230911,
1230913,
1231303,
},
["Cosmetic - SitGround - Breakable"] = {
1230919,
},
["Entrar em GM3"] = {
1230920,
},
["Nova Etérea"] = {
1230921,
1233699,
1233700,
1233701,
},
["Detonação do Nexus"] = {
1230923,
1232115,
1232129,
1232208,
1232209,
1232212,
},
["Awakening Runes"] = {
1230925,
},
["Onda Etérea"] = {
1230929,
},
["Explosão do Nexus"] = {
1230932,
},
["Baluarte Domanaar"] = {
1230934,
},
["[DNT] Void Orb - Power Node - Interact"] = {
1230936,
},
["[DNT] [AUTOGEN] Add Decor 922 To Storage"] = {
1230949,
},
["[DNT] [AUTOGEN] Add Decor 923 To Storage"] = {
1230950,
},
["[DNT] [AUTOGEN] Add Decor 924 To Storage"] = {
1230951,
},
["Coletar Barril de Elodor"] = {
1230952,
},
["Coletar Caixote Argussiano"] = {
1230953,
},
["[DNT] [AUTOGEN] Add Decor 927 To Storage"] = {
1230954,
},
["[DNT] [AUTOGEN] Add Decor 928 To Storage"] = {
1230955,
},
["[DNT] [AUTOGEN] Add Decor 929 To Storage"] = {
1230956,
},
["[DNT] [AUTOGEN] Add Decor 930 To Storage"] = {
1230957,
},
["[DNT] [AUTOGEN] Add Decor 931 To Storage"] = {
1230958,
},
["[DNT] [AUTOGEN] Add Decor 932 To Storage"] = {
1230960,
},
["[DNT] [AUTOGEN] Add Decor 933 To Storage"] = {
1230961,
},
["[DNT] [AUTOGEN] Add Decor 934 To Storage"] = {
1230962,
},
["[DNT] [AUTOGEN] Add Decor 935 To Storage"] = {
1230963,
},
["[DNT] [AUTOGEN] Add Decor 936 To Storage"] = {
1230964,
},
["[DNT] [AUTOGEN] Add Decor 937 To Storage"] = {
1230965,
},
["[DNT] [AUTOGEN] Add Decor 938 To Storage"] = {
1230966,
},
["[DNT] [AUTOGEN] Add Decor 939 To Storage"] = {
1230967,
},
["[DNT] [AUTOGEN] Add Decor 940 To Storage"] = {
1230968,
},
["[DNT] [AUTOGEN] Add Decor 941 To Storage"] = {
1230969,
},
["[DNT] [AUTOGEN] Add Decor 942 To Storage"] = {
1230970,
},
["[DNT] [AUTOGEN] Add Decor 943 To Storage"] = {
1230971,
},
["Coletar Tapete Retangular de Lordaeron"] = {
1230972,
},
["[DNT] [AUTOGEN] Add Decor 945 To Storage"] = {
1230973,
},
["[DNT] [AUTOGEN] Add Decor 946 To Storage"] = {
1230974,
},
["[DNT] [AUTOGEN] Add Decor 947 To Storage"] = {
1230975,
},
["Coletar Braseiro Espinhoso Renegado"] = {
1230976,
},
["Coletar Braseiro Espinhoso Renegado Grande"] = {
1230977,
},
["Instalando Motor"] = {
1230981,
},
["Instalando Escapamento"] = {
1230982,
},
["Instalando Bateria"] = {
1230983,
},
["Instalando Banco"] = {
1230984,
},
["Instalando Rodas"] = {
1230985,
},
["Instalando Guidão"] = {
1230986,
},
["Aprender Feitiço: Mortecicleta do Fogo do Caos"] = {
1230987,
1231019,
},
["Manifestação Genérica"] = {
1230993,
1230994,
1230995,
},
["Fissão"] = {
1231004,
1231005,
1231194,
},
["Evocar Manifestação Arcana"] = {
1231006,
1231007,
1231008,
},
["Irrupção Astral"] = {
1231009,
1236207,
},
["Grilhões Gélidos"] = {
1231016,
},
["[DNT] Scrying Vehicle Departure Teleport - Demon Creator"] = {
1231017,
},
["[DNT] Holy Cone"] = {
1231018,
1232069,
1232083,
},
["[DNT] Holy Dissolve + transform invis stalker"] = {
1231020,
1253460,
},
["[DNT] Corpse Holy Fire"] = {
1231021,
},
["Abundance Buff - TEST"] = {
1231031,
},
["Crash!"] = {
1231032,
},
["Explosão do Motor do Caos"] = {
1231033,
},
["Tracking Aura - Gathering [DNT]"] = {
1231034,
1240296,
},
["Modificador de Escala 105-130%"] = {
1231038,
},
["[DNT] Phase Rampager"] = {
1231039,
},
["Mover?"] = {
1231041,
},
["Armas!"] = {
1231042,
},
["Energia Desprendida"] = {
1231043,
},
["Oferecer Brinquedo Artesanal"] = {
1231045,
},
["[DNT] Scry Departure Teleport Cover"] = {
1231052,
},
["[DNT] Scrying Cancel Stalker"] = {
1231055,
},
["[DNT] Scry Arrive Teleport Cover"] = {
1231056,
},
["[DNT] Arathi Helmet"] = {
1231058,
},
["Impulso Abundante"] = {
1231062,
},
["Marcado para Extração"] = {
1231063,
},
["Volte pra Luta!"] = {
1231064,
},
["Campeão de Azmerloth"] = {
1231072,
},
["Vehicle [DNT]"] = {
1231074,
1231075,
1231178,
1231179,
1231181,
1231182,
1266129,
},
["[DNT] Copy Appearance"] = {
1231076,
1261931,
},
["[DNT] Power Dissipating"] = {
1231081,
},
["Enemy Aura Test"] = {
1231089,
},
["Isca de Devorastro Enrolado"] = {
1231090,
},
["HOUSING WOODCUTTER ANIM TEST - ZGS"] = {
1231096,
},
["Bateria K'areshi Esgotada"] = {
1231099,
1231104,
1231107,
},
["Patalépida"] = {
1231110,
},
["Ajuda Zombeteira"] = {
1231115,
},
["Evocar Exército"] = {
1231116,
},
["Vida Zombeteira"] = {
1231117,
},
["Impulso Zombeteiro"] = {
1231118,
},
["[DNT] Interact Buffer"] = {
1231125,
},
["Prospecção de Midnight"] = {
1231127,
},
["Atar Almas"] = {
1231130,
},
["Trituramento de Midnight"] = {
1231132,
},
["Sopro Nulo"] = {
1231144,
1231146,
1238892,
1238895,
1247555,
1247556,
1247565,
1261355,
1277199,
1277214,
},
["[DNT] Velf Carry Box"] = {
1231145,
},
["Garras do Oblívio"] = {
1231165,
1231166,
1231174,
},
["[DNT] Devour on Death"] = {
1231210,
1233365,
1234063,
1270867,
1283092,
1283106,
},
["[DNT] Consumptor Summon"] = {
1231213,
},
["[DNT] Consumptor Summon - Periodic Aura"] = {
1231214,
1234061,
1270863,
1270870,
},
["Mortalha de Mana Encobertante"] = {
1231217,
1231221,
},
["Proteção de Mana Encobertante"] = {
1231220,
},
["[DNT] Chance to Devour on Death"] = {
1231225,
1234062,
1270871,
1271312,
},
["Dissipador de Sangue Negro"] = {
1231232,
1231240,
1231243,
},
["[DNT] Blood Dissolve Out"] = {
1231241,
},
["[DNT] Worm Chomp"] = {
1231253,
1250062,
},
["Aperta aí!"] = {
1231257,
},
["Núcleo de Fogovil"] = {
1231262,
1231353,
},
["[DNT] Worm Chomp - Emerge"] = {
1231265,
1250065,
},
["[DNT] On Approach"] = {
1231268,
1241504,
1242098,
1282852,
},
["Fogos de Artifício!"] = {
1231271,
},
["Revelado!"] = {
1231279,
},
["AI Brains - WALean Upper, Stand Lower - Breakable (DNT)"] = {
1231290,
},
["Inoculação Fétida"] = {
1231291,
},
["Evocar Enxameador"] = {
1231294,
1231320,
},
["[DNT] Remix Credit - Collect/Other"] = {
1231295,
1256845,
},
["Elena Test Cover"] = {
1231296,
},
["Ping Umbric - Summon Scryer"] = {
1231298,
},
["Evocando Áugure do Caos"] = {
1231300,
},
["Assassino da Guarda Sombria"] = {
1231307,
},
["Equipar Arma Desprendida"] = {
1231308,
},
["Captura Eólica"] = {
1231318,
1231319,
},
["Pull Down Statue Creature Effect [DNT]"] = {
1231325,
},
["Núcleo Estilhaçado"] = {
1231328,
1231334,
},
["Virei Pássaro"] = {
1231331,
},
["Reagrupar o Bando"] = {
1231333,
1241599,
},
["Relíquia do Poder"] = {
1231340,
1232265,
},
["Evocar Relíquia"] = {
1231344,
1231345,
},
["Loucura Ancestral"] = {
1231346,
1304485,
},
["[DNT] Node and Wires Visibility"] = {
1231348,
},
["Devoração de Mana"] = {
1231352,
1231363,
},
["Equipando Arma Desprendida"] = {
1231354,
},
["Câmera S.E.L.F.I.E. Apropriada"] = {
1231357,
},
["Banquete de Mana"] = {
1231360,
1231361,
1242628,
1242629,
1244644,
},
["Seguir Periódico"] = {
1231364,
},
["Sinalizar para Kuri"] = {
1231367,
1231371,
1231459,
1231460,
1231462,
1231463,
1231465,
1231467,
},
["Portal: Infinite Bazaar - Dalaran"] = {
1231368,
},
["Obter Máscara"] = {
1231372,
},
["[DNT] Accept Quest Credit - Legion Remix - Paladin Craft Barding Cover"] = {
1231373,
},
["Copiar Semblante"] = {
1231374,
},
["Mover-se para o Console"] = {
1231391,
1231392,
1231393,
},
["[DNT] Demoralizing Shout - Cosmetic"] = {
1231395,
},
["Calejamento Fásico"] = {
1231396,
},
["Impacto de Seda"] = {
1231403,
},
["[DNT] 11.2 - Karesh - Eco Dome - Sound Squisher"] = {
1231410,
},
["Caos Turbulento"] = {
1231412,
},
["Mina Terrestre Descartada"] = {
1231413,
},
["[DNT] Gomphusta Decay"] = {
1231415,
},
["Devoção Fumegante"] = {
1231437,
},
["Eliminação de Explosivos"] = {
1231440,
1231627,
},
["Sem Furtividade"] = {
1231442,
1235117,
},
["Explosão Errante"] = {
1231443,
1231446,
1231478,
1231496,
},
["Pisada Umbrática"] = {
1231445,
},
["Lixando"] = {
1231447,
},
["Scry Highlight [DNT]"] = {
1231450,
},
["Ping Bunny for Objective"] = {
1231452,
},
["Pegar Cabeça de Zarat"] = {
1231454,
},
["[DNT] Scry Ping Vehicle - Objective 1 Complete"] = {
1231480,
},
["[DNT] Scry Ping Vehicle - Objective 2 Complete"] = {
1231485,
},
["[DNT] Scry Ping Vehicle - Objective 3 Complete"] = {
1231486,
},
["Estouro Estufado"] = {
1231494,
},
["Cancel Scry Highlight [DNT]"] = {
1231495,
},
["Fulminador do Fulminador"] = {
1231499,
1238945,
},
["Fúria Vingativa"] = {
1231506,
},
["[DNT] Dummy Ping - Entered Trigger"] = {
1231522,
},
["Coletar Cadeira Acolchoada Elegante"] = {
1231527,
},
["Coletar Banqueta Acolchoada Elegante"] = {
1231528,
},
["[DNT] [AUTOGEN] Add Decor 986 To Storage"] = {
1231529,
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
["[DNT] [AUTOGEN] Add Decor 991 To Storage"] = {
1231535,
},
["Coletar Caixote de Madeira Élfico Aberto"] = {
1231536,
},
["[DNT] [AUTOGEN] Collect Open Elegant Elven Barrel - DO NOT USE - duplicate"] = {
1231537,
},
["[DNT] [AUTOGEN] Add Decor 994 To Storage"] = {
1231539,
},
["Sequência Primária"] = {
1231567,
1231568,
1231569,
1237322,
},
["Iniciar Console"] = {
1231571,
},
["[DNT] Worm Chomp - Trigger Aura"] = {
1231572,
1250064,
},
["[DNT] Worm Chomp - Ping Vehicle"] = {
1231573,
1250063,
},
["AI Brains - Void Elf - Play Music Breakable [DNT]"] = {
1231574,
},
["[DNT] You Clone Cosmetic Aura"] = {
1231575,
1261937,
},
["Marca com Sinalizador"] = {
1231576,
},
["[DNT] Ping Stormrider"] = {
1231577,
},
["Arremesso Tempestuoso"] = {
1231584,
},
["[DNT] Destroy Ping"] = {
1231606,
},
["Enxame do Caos"] = {
1231610,
1231680,
1272955,
1272957,
1273027,
1273033,
1301511,
1301668,
1301787,
1301793,
1301794,
1302096,
1302098,
1310729,
},
["Caos Enxameante"] = {
1231613,
1231679,
},
["Cancel Tether [DNT]"] = {
1231619,
},
["Esporulado"] = {
1231626,
},
["Contemplem!"] = {
1231630,
1231649,
1231655,
1231659,
1231660,
1231880,
1236428,
},
["Chutabomba"] = {
1231631,
1231749,
},
["[DNT] Maintain Scry Highlight Aura"] = {
1231640,
},
["Areia Revolvida"] = {
1231664,
},
["Miniatura de Jardim Arenoso de Reshii"] = {
1231665,
},
["Pisotear Alga"] = {
1231670,
1231672,
1266435,
1266746,
1266747,
1266749,
},
["Cozinhando"] = {
1231673,
1247077,
1266827,
1300215,
},
["Impacto de Hiperluz"] = {
1231674,
},
["[DNT] Hammer Throw"] = {
1231684,
},
["Recuperação Calculada"] = {
1231690,
},
["Investida Desprendida"] = {
1231691,
},
["Prey Teleport - Eversong - Suncrown [DNT]"] = {
1231693,
},
["Cortador de Envoltórios"] = {
1231701,
},
["Extinguir Estrelas"] = {
1231716,
1231717,
1232391,
},
["Activate Manaforge 01"] = {
1231718,
},
["Evocar Coletor"] = {
1231719,
1231720,
1254321,
},
["Coletor do Console de Ativação"] = {
1231721,
1231722,
1231723,
},
["Energização do Chefe"] = {
1231724,
1254022,
},
["Defeated Aura"] = {
1231725,
},
["[DNT] Maella Backflip"] = {
1231727,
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
["Provando"] = {
1231747,
1266884,
},
["Pintura"] = {
1231753,
1239195,
},
["[DNT] Anims: AdvFly Replacements to Fly"] = {
1231756,
},
["Bomba-rainha"] = {
1231757,
1231762,
},
["Emaranhado de Mana"] = {
1231760,
1231761,
1233160,
1233372,
1233792,
},
["Evento Repetível - Duplas da Discórdia - Conquista - Lápides suficientes criadas"] = {
1231766,
},
["Voar para a Plataforma de Krasus"] = {
1231771,
},
["Chest Credit [DNT]"] = {
1231786,
},
["Runestone Credit [DNT]"] = {
1231788,
},
["[DNT] Portal to Dalaran - Krasus' Landing"] = {
1231793,
},
["[DNT] Ping Stalker Clone"] = {
1231795,
},
["Lerdeza Arcana"] = {
1231799,
},
["[DNT] Ping Stalker Clone - Objective"] = {
1231800,
},
["Celeridade Sombria"] = {
1231804,
},
["Luz do Redentor"] = {
1231808,
},
["Sem Controle"] = {
1231811,
},
["Veículo Destruído - Teleporte"] = {
1231812,
1232471,
1232629,
},
["Dríade Aparece"] = {
1231815,
},
["Inspecionar Proteção"] = {
1231816,
1231819,
1231820,
1231823,
},
["[DNT] Sit on Crate"] = {
1231825,
1231832,
},
["[DNT] Hold Arathi Plans"] = {
1231827,
},
["Chamando na Chincha"] = {
1231828,
},
["Chamando na Chincha 2"] = {
1231829,
},
["[DNT] Lamplighter's Torch"] = {
1231830,
},
["Chamando na Chincha 3"] = {
1231831,
},
["Colocando Manacélula"] = {
1231846,
},
["Olhar Devorador"] = {
1231847,
},
["[DNT] Hold Chest"] = {
1231848,
},
["Talho Fantasma"] = {
1231849,
},
["Pedra-chave Fragmentada"] = {
1231856,
},
["Surgir/Sumir"] = {
1231857,
1232472,
1232750,
},
["Ping Ethereal Game Object [DNT]"] = {
1231861,
},
["Harmonizando Quebra-guaridas"] = {
1231862,
1231864,
},
["Absorb Test"] = {
1231870,
},
["Batida de Onda de Choque"] = {
1231871,
1240005,
},
["Arremesso da Lança"] = {
1231875,
},
["Teleporte do Futuro"] = {
1231876,
},
["[DNT] Accept Quest Credit - Legion Remix - Rogue Mathias Missions Accept Cover"] = {
1231877,
},
["[DNT] Dummy - Pact Backup"] = {
1231878,
1231879,
},
["De Volta Para o Futuro"] = {
1231881,
},
["[DNT] Cave Condition"] = {
1231889,
},
["Coletar Tapete de Salão de Ventobravo"] = {
1231895,
},
["Estrela de Caos"] = {
1231909,
1231921,
1231925,
1232397,
},
["Empalamento da Centelha Nuclear"] = {
1231915,
1231917,
1231919,
1231923,
},
["[DNT] Push Item Template"] = {
1231926,
},
["[DNT] Give Khaz Algar Orphan Whistle"] = {
1231927,
},
["Remover Aura Guardiã de Cerita"] = {
1231928,
},
["Jorro do Caos"] = {
1231935,
1239677,
1278983,
},
["Arsenal: Conjunto de Armas da Guarda de Ventobravo para Crianças"] = {
1231936,
},
["Arsenal: Conjunto de Armas da Guarda de Orgrimmar para Crianças"] = {
1231938,
},
["Espada de Cerita"] = {
1231943,
},
["Gotas de Seda"] = {
1231944,
},
["Óculos de Destien"] = {
1231945,
1234028,
},
["Troca de Barreira"] = {
1231949,
},
["Envoltório de Harmonização"] = {
1231954,
1231955,
1237240,
},
["Encantar Seda"] = {
1231956,
},
["Write Letter Sound + Work emote [DNT]"] = {
1231959,
},
["Robô de Fiote"] = {
1231965,
},
["Desenho de Perfuratriz a Jato de Fiote"] = {
1231966,
},
["Teia Lançada por Fiote"] = {
1231967,
},
["Prancheta de Mão do Segurança"] = {
1231968,
1263159,
},
["Embalando a Comida!"] = {
1231970,
},
["Trama de Seda Nerubiana"] = {
1231971,
},
["Complete Wonderous Weave Puzzle [DNT]"] = {
1231972,
},
["Remover Aura Guardiã de Destien"] = {
1231974,
},
["Remover Aura Guardiã de Fiote"] = {
1231975,
},
["Remover Aura Guardiã de Kitzy"] = {
1231976,
1234241,
},
["Aglomerado de Arcanocristal Versátil"] = {
1231978,
},
["Contracorrente de Azshara"] = {
1231979,
1231980,
},
["[DNT] Alleria Line Attack"] = {
1231983,
},
["[DNT] Alleria Directed Attack"] = {
1231988,
1231989,
1231990,
1231994,
},
["Marca da Presa"] = {
1231992,
},
["Cadeira para Dormir Sentado"] = {
1231996,
1303845,
},
["Xy'buchi Desprendido"] = {
1231999,
1232001,
1232002,
1232003,
1232006,
1232007,
},
["[DNT] Void Elf Arrival"] = {
1232000,
},
["[DNT] Entropic Embrace NPC"] = {
1232010,
},
["Visões"] = {
1232011,
},
["Punhos Serrilhadas"] = {
1232012,
},
["[DNT] Water Pool"] = {
1232016,
},
["Fita Preferida de Soposo"] = {
1232024,
},
["Afixo de Presa: Aterramento!"] = {
1232035,
},
["[DNT] Astre Void Transform"] = {
1232042,
},
["Pergaminho na Boca do Gato"] = {
1232061,
},
["Evocar Arator"] = {
1232071,
1232073,
1232341,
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
["[DNT] Alleria Cool Move"] = {
1232098,
},
["[DNT] Terminas Trap - Jump - Vehicle"] = {
1232099,
},
["[DNT] 12.0 Z4 - Local 01 - The Void Peers Back - Q06 - Matrean transforms - Buff Only (DAS)"] = {
1232109,
},
["Pecado da Moda"] = {
1232110,
},
["Redimensionar o Pináculo"] = {
1232123,
1232124,
1232174,
},
["Estilhaços do Nexus"] = {
1232130,
},
["Combat Phase Aura [DNT]"] = {
1232131,
},
["Lançamento Certeiro"] = {
1232147,
},
["Abraçar a Tempestade"] = {
1232189,
},
["Espaldares do Primeiro Sátiro"] = {
1232194,
},
["[DNT] Highlight Scout Ping - Cancel"] = {
1232195,
},
["[DNT] Alleria Shoot Cosmetic"] = {
1232196,
},
["[DNT] Arator Shield Cover"] = {
1232197,
},
["[DNT] Arator Shield Bash Ping"] = {
1232198,
},
["Allarator Kill Credit (DNT)"] = {
1232199,
},
["[DNT] Cancel Arena Auras by Label"] = {
1232201,
},
["[DNT] Cancel Arena Auras by Label - EXTRA BUTTONS"] = {
1232204,
},
["Eco do Predador"] = {
1232206,
},
["[DNT] Arena Transition Stumble"] = {
1232210,
},
["Manifestações do Despertar"] = {
1232213,
1232215,
1232219,
1232255,
1232293,
1232301,
1232303,
1232305,
},
["[DNT] Override Aura"] = {
1232214,
1251550,
},
["[DNT] Bubble Attack Impact"] = {
1232220,
},
["Eco do Cambaleante"] = {
1232223,
},
["[DNT] Bubble Attack Target Finder"] = {
1232224,
},
["[DNT] Bubble Attack Periodic Aura"] = {
1232226,
},
["Umbracom Importações"] = {
1232229,
1232231,
1232258,
1232261,
1232267,
1232276,
1232278,
1232587,
1232589,
1232652,
1232654,
1232655,
1232659,
1232664,
1232665,
},
["[DNT] Override Aura - Bear"] = {
1232233,
},
["Bebendo Chá"] = {
1232236,
1232264,
1282991,
},
["Retaliação Temporal"] = {
1232259,
1232262,
1234417,
1234418,
1234419,
1234420,
1234421,
1257172,
},
["Livro Flutuante"] = {
1232266,
},
["[DNT] Void Dissolve In - Quick 1s"] = {
1232277,
},
["1 - Wave 1 Spawn Event"] = {
1232288,
},
["Sorvo da Recomposição"] = {
1232290,
1232298,
},
["[DNT] Repeatable Event - Dastardly Duos - Push Key"] = {
1232292,
},
["Fogo Amigo"] = {
1232294,
},
["[DNT] Summon Arator"] = {
1232296,
1232297,
1232347,
},
["Jogue Bem, Jogue Limpo"] = {
1232299,
1234016,
},
["Combat Anim [DNT]"] = {
1232304,
},
["Enviar para Lista-chave"] = {
1232314,
},
["Manto de Nulidade"] = {
1232315,
1263269,
},
["Ping the Void Elf for Credit and Clone Scene"] = {
1232319,
},
["Lacrar a Forja"] = {
1232327,
1232329,
1232388,
1232392,
1234728,
1234732,
1234746,
},
["Remover Energizar Coletor"] = {
1232342,
},
["Guinchado do Caos"] = {
1232343,
1232348,
1232359,
},
["Falcodrago de Lady Liadrin"] = {
1232344,
},
["[DNT] Cancell All"] = {
1232350,
},
["Ladino Aparece"] = {
1232357,
},
["Caos Sufocante"] = {
1232360,
1232366,
1232376,
1239706,
1243576,
1243583,
1254288,
1254289,
1271417,
1287398,
1291939,
1292754,
1294552,
},
["[DNT] Cosmetic - Kneel Emote (Loop)"] = {
1232361,
},
["Indumentária: Conjunto de Moletom da Meia-noite"] = {
1232362,
},
["Lounge + Wine [DNT]"] = {
1232363,
},
["Lounge + Wine (Blended) [DNT]"] = {
1232365,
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
["Morteiro Medonho"] = {
1232399,
1232403,
1232404,
1232405,
1285636,
},
["Surto Instável"] = {
1232407,
1232408,
1232409,
1232410,
},
["Aglomerado de Arcanocristal Rápido"] = {
1232416,
},
["[DNT] Umbric Create Portal"] = {
1232417,
},
["Aglomerado de Arcanocristal Fatal"] = {
1232418,
},
["Aglomerado de Arcanocristal Primoroso"] = {
1232419,
},
["Estilhaço Faminto de Mana Ancestral"] = {
1232420,
},
["Cristal do Meridiano Energizado"] = {
1232421,
},
["Flor do Sonho Esmeralda"] = {
1232422,
},
["Gema de Mana do Kirin Tor"] = {
1232423,
},
["Argunita Abençoada"] = {
1232424,
},
["Estilhaço de Arcanocristal Fortificado"] = {
1232425,
},
["Estilhaço de Arcanocristal Poderoso"] = {
1232426,
},
["Hora do Remix"] = {
1232427,
1236723,
},
["Ação de Empurrar Definida para Defender"] = {
1232428,
},
["[PH] Placeholder"] = {
1232430,
},
["[DNT] Torentia Death Cosmetic"] = {
1232431,
},
["Fatiga de Batalha"] = {
1232434,
},
["Pôr Recursos"] = {
1232437,
1235665,
1240498,
1240499,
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
["Deposit Resources [DNT]"] = {
1232442,
1235666,
1240497,
1240500,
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
["Gaivota da Enseada Aparece"] = {
1232451,
},
["[DNT] Lock Conversation Ping - Delay"] = {
1232452,
},
["Reset Visual"] = {
1232453,
},
["Brewgarden Ingredient removal - pretzel [DNT]"] = {
1232456,
1240508,
},
["Brewgarden Ingredient removal - soup [DNT]"] = {
1232457,
1240509,
},
["Brewgarden Ingredient removal - brew [DNT]"] = {
1232458,
1240510,
},
["Coletor Vivo"] = {
1232460,
},
["Cosmetic - Void Breath"] = {
1232461,
},
["Enlace do Vazio"] = {
1232467,
1232470,
1232798,
1233118,
1233243,
1233248,
1260007,
1260026,
1260027,
1260061,
1260062,
1260063,
1260064,
1260081,
1260082,
1280872,
},
["Desativar Manaforja"] = {
1232468,
},
["Medo de Gaivotas"] = {
1232469,
},
["Kal'shin"] = {
1232474,
1232475,
1232635,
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
1257554,
},
["[DNT] Scrying Screen Effect"] = {
1232495,
},
["[DNT] Cling"] = {
1232505,
1232510,
1232515,
1232517,
1253662,
},
["Soberba"] = {
1232506,
},
["[DNT] Cancel Q07 Spells"] = {
1232511,
},
["Brewgarden - Cooking aura - Pretzels [DNT]"] = {
1232512,
},
["Coletor Arcano"] = {
1232518,
},
["[DNT] Summon Lothraxion"] = {
1232523,
1232530,
},
["[DNT] Lorewalker Cho Reading"] = {
1232526,
},
["Enviar Ping para Arator dar Suporte ao Elfo Caótico"] = {
1232531,
},
["Preparando Balão de Ar Quente do Festival"] = {
1232532,
1232535,
},
["Enviar Ping para Arator PARAR de dar Suporte ao Elfo Caótico"] = {
1232537,
},
["Poder Irradiante"] = {
1232544,
1232547,
1232566,
},
["[DNT] Summon Alleria"] = {
1232546,
1232548,
},
["[DNT] Kill Shot - Root"] = {
1232561,
},
["Cleanup After Cutscene COE [DNT]"] = {
1232570,
},
["Gatilho de Repulsão"] = {
1232573,
},
["Channel: Eat Grape (SitGround) [DNT]"] = {
1232580,
},
["[DNT] Scry Outline Friendly"] = {
1232588,
},
["[DNT] Scry Missile"] = {
1232593,
},
["Pilares de Luz"] = {
1232616,
},
["Pilar de Luzes"] = {
1232617,
},
["Tormento Duplo"] = {
1232618,
},
["Entrada/Saída"] = {
1232630,
},
["Wierd summon test thing [DNT]"] = {
1232631,
},
["[DNT] Ping Arriving Elf"] = {
1232647,
},
["[DNT] Scry Missile Outline"] = {
1232650,
},
["Frenesi do Curral"] = {
1232660,
1232661,
},
["11.2 Delves - Fungarians01 - V04 - Black Blood Puddle: Fade Away (Hufton)"] = {
1232662,
},
["Esquife do Mar Lazúli"] = {
1232666,
1232668,
1232669,
},
["Cosmetic - Nod Off Standing Sleep Zzz"] = {
1232672,
},
["Aligned Views - Combat Phase"] = {
1232675,
},
["Deflexão de Luz"] = {
1232688,
},
["[DNT] Summon Holy Charge On Hit"] = {
1232694,
},
["[DNT] 12.0 - Housing - NI - Kun-Lai - Kill Credit"] = {
1232695,
},
["[DNT] Stay a While - DoD"] = {
1232698,
},
["[DNT] Launch Friend of the Grummles"] = {
1232699,
},
["Balão de Ar Quente do Festival"] = {
1232700,
1232729,
},
["11.2 Delves - Fungarians01 - V04 - Black Blood Puddle: Apply (Hufton)"] = {
1232708,
},
["[DNT] Cancel Stay a While"] = {
1232712,
1251240,
1264472,
},
["Égide Quebrada"] = {
1232714,
1243705,
},
["[DNT] Aegis Tracker"] = {
1232715,
},
["[DNT] Stay A while - AAD Begin"] = {
1232716,
},
["Seda Viva de Fian'dhar"] = {
1232719,
1232721,
},
["[DNT] Name and Weapon Override: Voidwalker Baleguard"] = {
1232722,
},
["Evocar Xy'guts"] = {
1232723,
},
["Energia Fugaz"] = {
1232724,
},
["[DNT] Meta Jump Up"] = {
1232725,
1232727,
1232728,
1234717,
1234718,
1234719,
},
["Auxílio de Lindormi"] = {
1232726,
},
["Brewgarden - Cooking vehicle - Pretzels [DNT]"] = {
1232730,
},
["Apito do Eremita"] = {
1232731,
},
["Manter Xy'guts"] = {
1232732,
},
["Brewfest pretzels - leave vehicle [DNT]"] = {
1232733,
},
["Silvorator"] = {
1232739,
},
["12.0 Z4 - Bladeburrows - Void Touched Creature (DAS)"] = {
1232746,
},
["[DNT] [AUTOGEN] Add Decor 1080 To Storage"] = {
1232747,
},
["Carregar Barril Etéreo"] = {
1232748,
1246884,
1278226,
1279058,
},
["[DNT] Mod Speed Flight 0 - 20%"] = {
1232752,
},
["Tracking Quest Flag [DNT]"] = {
1232759,
1315796,
},
["Lacerações de Cristal"] = {
1232760,
},
["[DNT] Shrouding Allies"] = {
1232763,
},
["Chamado Pavoroso da Ninhada"] = {
1232765,
1232766,
1232767,
},
["[DNT] Void Dissolve Out/In 1 Second"] = {
1232768,
},
["Feridas Perenes"] = {
1232774,
},
["Comando do Rei do Nexus"] = {
1232776,
},
["Acobertando Aliados"] = {
1232777,
},
["Chamado Umbrático"] = {
1232778,
1232779,
1232780,
1232787,
1232789,
1232790,
},
["Ferroada Sombria"] = {
1232781,
1244874,
1244879,
1244902,
},
["Vazio Estilhaçante"] = {
1232784,
1255378,
1255392,
1255402,
1260055,
1260057,
1260059,
1260060,
1260094,
},
["[DNT] Meditation Orb"] = {
1232786,
},
["[DNT] Meditation Missile"] = {
1232788,
},
["Sobrecarga de Infusão"] = {
1232792,
},
["[IGC] A Queda"] = {
1232793,
},
["Forja Ritual de Araz"] = {
1232797,
1232802,
},
["Pilha de Metal"] = {
1232804,
},
["Areias Deslindantes"] = {
1232807,
1232808,
},
["[DNT] Unraveling Sands Override"] = {
1232809,
},
["[DNT] Check Remove Extra Legion Trash"] = {
1232811,
},
["Portal de Obliterum"] = {
1232812,
1232813,
},
["[DNT]Flaming Wreckage"] = {
1232821,
},
["Arma-artefato \"Emprestada\""] = {
1232822,
},
["[DNT] Force Equip"] = {
1232823,
1232849,
1232850,
1232851,
1232852,
1232853,
1232854,
1232855,
1232856,
1232857,
1232858,
1232859,
1232860,
1232861,
1232862,
1232863,
1232864,
1232865,
1232866,
1232867,
1232868,
1232869,
1232870,
1232871,
1232872,
1232873,
1232874,
1232875,
1232876,
1232877,
1232878,
1232879,
1232880,
1232881,
1232882,
1232883,
},
["[DNT] On Endeavor Aura (RPS)"] = {
1232826,
},
["[DNT] Portal Open Visual"] = {
1232828,
},
["[DNT] Hide Portal"] = {
1232830,
},
["[DNT] Hide Portal - Cancel"] = {
1232831,
},
["[DNT] Show Portal Bunny"] = {
1232832,
1273019,
},
["[DNT] Show Portal Bunny - Cancel"] = {
1232833,
},
["Iniciativa da Vizinhança"] = {
1232834,
},
["[DNT] Vehicle Fade to Black"] = {
1232835,
},
["[DNT] Terminas Scry - Push Actionset"] = {
1232841,
},
["[DNT] Terminas Scry Blast - Ping Vehicle"] = {
1232844,
},
["[DNT] Hieron Read Idle"] = {
1232887,
},
["Poder Cósmico Fenomenal"] = {
1232888,
},
["Inspiração de Lycara"] = {
1232897,
},
["[DNT] AI Brain - Musician"] = {
1232911,
},
["[DNT] Ping Portal Clone"] = {
1232923,
},
["Rasga-faixa"] = {
1232929,
},
["<DNT> Searing Light Aura [Unused]"] = {
1232930,
},
["Atendendo ao Chamado"] = {
1232933,
1290448,
},
["Sangue-de-k'aresh"] = {
1232935,
1232940,
},
["[DNT] [AUTOGEN] Add Decor 1081 To Storage"] = {
1232936,
},
["[DNT] Shredclaw Collar"] = {
1232937,
},
["[DNT] Loot Bronze Simulacrum"] = {
1232939,
},
["Alma Ecoante"] = {
1232941,
},
["Relíquia"] = {
1232943,
1234292,
1234293,
1272675,
},
["[DNT] Jump Forward"] = {
1232949,
},
["Escudo de Kourth"] = {
1232950,
},
["12.0 Max Campaign - Ch 1 - Dissolve out cosmetic aura"] = {
1232951,
},
["[DNT] [AUTOGEN] Add Decor 1083 To Storage"] = {
1232954,
},
["Precisão Incomparável"] = {
1232955,
},
["[DNT] Quest Cancelled"] = {
1232956,
},
["Purificação do Bando de Guerra"] = {
1232960,
1232961,
},
["Escudo de Punhonte"] = {
1232962,
},
["Imagem Fásica"] = {
1232964,
1232966,
1232968,
1232970,
1232972,
1239901,
1239902,
1239920,
1239924,
1239925,
},
["Recuperar Tecnologia Roubada"] = {
1232984,
1233169,
1248988,
1249000,
},
["Sinos que Dobram"] = {
1232992,
},
["Buscar: Águia"] = {
1232995,
},
["Impacto Letal"] = {
1233014,
},
["[DNT] Emote State - Sit"] = {
1233024,
},
["[DNT] Emote State - Sleep"] = {
1233026,
},
["Contaminação com Surto Caótico"] = {
1233030,
},
["Phase Transition P2 -> P3"] = {
1233072,
},
["Singularidade Sombria"] = {
1233073,
1233075,
1233076,
1233299,
1233300,
1233301,
1241296,
1243628,
},
["Montar no Corvo"] = {
1233082,
},
["[DNT] I'm Busy (Moving Cancels)"] = {
1233090,
},
["Q07a - Gossip Controller Aura + Send Event + Drone Kill Credit [DNT]"] = {
1233094,
},
["Sussurros do Caos"] = {
1233099,
1233343,
1233436,
1233628,
1233630,
1233639,
},
["[DNT] Shredclaw Leash"] = {
1233101,
},
["Desativar Fase Final da Manaforja"] = {
1233102,
},
["Resíduo Escuro"] = {
1233105,
},
["[DNT] Ping Alleria Gossip 1"] = {
1233106,
},
["Raio Expurgador"] = {
1233110,
},
["11.2 Delves - Fungarians01 - V04 - Pickup and Carry Object: Summon (Hufton)"] = {
1233114,
},
["Carga de Porcas e Parafusos"] = {
1233115,
},
["[DNT] Void Orb Cosmetic"] = {
1233117,
1255240,
},
["Reciclar Poções"] = {
1233129,
},
["Reciclar Frascos"] = {
1233130,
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
["[DNT] Void Debuff"] = {
1233140,
},
["Galhardete da Lenda Astral"] = {
1233142,
},
["[DNT] Black Hole"] = {
1233143,
},
["[DNT] Can Pickup Light Orbs"] = {
1233149,
},
["[DNT] Cosmetic Void Missile Channel Periodic"] = {
1233150,
1298513,
},
["[DNT] Cosmetic Void Missile"] = {
1233153,
1269315,
1269316,
},
["[DNT]  Cosmetic Void Missile Channel - Target Finder"] = {
1233154,
1298514,
},
["[DNT] Lothraxion Yanked"] = {
1233166,
},
["Deslizamento Fásico"] = {
1233167,
},
["[DNT] Pull Fighters Visual and Ping"] = {
1233172,
},
["[DNT] Decimus Yanked"] = {
1233176,
},
["Ira da Tormenta"] = {
1233179,
1233181,
1233196,
1242225,
},
["[DNT] Show Torentia Attention Widget"] = {
1233183,
},
["Supressão da Proteção de Aterramento"] = {
1233189,
},
["Proteção de Aterramento"] = {
1233190,
1233193,
},
["11.2 Ka'resh - Quest \"Stealing What is Ours\" - Packed Blue Berry (MDE)"] = {
1233192,
},
["Ira Persistente"] = {
1233194,
},
["[DNT] Send Event - 12.0 Z4 - Local 01 - Q2Q3 Accepted (DAS)"] = {
1233200,
},
["Sinergia de Síntese"] = {
1233201,
1233203,
1233205,
1233206,
},
["Guardando"] = {
1233208,
},
["Evocar Azulino"] = {
1233210,
1233211,
},
["Encaixe Comum"] = {
1233212,
},
["Encaixe Incomum"] = {
1233213,
},
["Feiticeiro Comum"] = {
1233215,
},
["Feiticeiro Raro"] = {
1233216,
},
["Feiticeiro Incomum"] = {
1233217,
},
["Feiticeiro Épico"] = {
1233219,
},
["Feiticeiro Lendário"] = {
1233221,
},
["Runa Maior da Devastação do Crepúsculo"] = {
1233223,
},
["Matador Raro"] = {
1233228,
},
["Matador Incomum"] = {
1233229,
},
["Matador Lendário"] = {
1233234,
},
["Matador Épico"] = {
1233235,
},
["Matador Comum"] = {
1233236,
},
["Evocar Importação em Fuga"] = {
1233240,
1233241,
1233244,
1233245,
},
["Druida Elfo Noturno Aparece"] = {
1233242,
},
["[DNT] Send Event - 12.0 Z4 - Local 01 - Q4Q5 Accepted (DAS)"] = {
1233246,
},
["[DNT] Claim Mantle Cosmetic Explosion"] = {
1233251,
},
["Paladino Elfo Sangrento Aparece"] = {
1233252,
},
["[DNT] Reveal Decimus with Alleria"] = {
1233254,
},
["Estouro Eruptivo"] = {
1233256,
1233264,
1243000,
1243016,
1243748,
1259184,
1259186,
1259225,
1259234,
1259455,
1269301,
1269302,
1272787,
1272790,
1275571,
1275572,
1290250,
1307375,
1307376,
},
["Start Conversation if conditions are tru e[DNT]"] = {
1233258,
},
["Carregar Impacto"] = {
1233259,
},
["Activate Manaforge 02"] = {
1233260,
},
["Dispositivo de Informações Seguras Confiável"] = {
1233261,
1233262,
1233515,
1233642,
1233644,
1236137,
1236138,
1236280,
1236281,
1236282,
1236283,
1236284,
1236285,
1236286,
},
["Q03 - Stay a While [DNT]"] = {
1233263,
},
["Disco de Acrescência"] = {
1233266,
1233292,
1233397,
1252456,
},
["Eclipse Lunar"] = {
1233272,
},
["[DNT] Made by elves"] = {
1233277,
},
["RP Chat Bubble on Lothraxion [DNT]"] = {
1233281,
},
["[DNT] Start SAW"] = {
1233295,
},
["Alastramento Caótico"] = {
1233305,
},
["[DNT] Alleria Arrow Cone"] = {
1233306,
},
["Oferecer Kafaccino"] = {
1233320,
},
["Kill Credit: Stay a while (DNT)"] = {
1233321,
},
["[DNT] Play Scene - DBU"] = {
1233338,
},
["[DNT] End Metamorphosis"] = {
1233340,
1233341,
},
["[DNT] Kill Credit: Mantle Claimed"] = {
1233342,
},
["Eclipse Solar"] = {
1233346,
},
["Rasgo na Faixa"] = {
1233352,
},
["Sobreposição do Eclipse Lunar"] = {
1233353,
},
["Runa Inferior do Caos Ecoante"] = {
1233355,
},
["[DNT] Name and Weapon Override: Seething Ultradon"] = {
1233356,
},
["Cerveja Reparadora"] = {
1233357,
},
["Calcinante Vivaz"] = {
1233360,
1234084,
1234087,
},
["Cervejada"] = {
1233364,
1233366,
1233367,
1233368,
1233370,
},
["Runa Inferior das Estrelas Infinitas"] = {
1233375,
},
["Núcleo Arcano Erradicante"] = {
1233384,
1240896,
1241847,
1241899,
},
["Runa Inferior da Ferida Torrente"] = {
1233385,
},
["[DNT] Force React: Force Reaction 2 Hostile"] = {
1233386,
},
["[DNT] Meta Land"] = {
1233387,
1233388,
1233393,
1234694,
1234695,
1234696,
1234724,
1234726,
1234727,
},
["Runa Inferior do Apêndice Retorcido"] = {
1233392,
},
["Runa Inferior do Ritual do Caos"] = {
1233394,
},
["Guincho Insano"] = {
1233398,
},
["[DNT] Hold Paraso/Umbrellal - Random Color"] = {
1233413,
},
["Estilhaço de Mana"] = {
1233415,
1233422,
1233423,
},
["Test Spell (BJS)"] = {
1233420,
},
["11.2 Delves - Fungarians01 - V04 - Final Boss: Squish (Hufton)"] = {
1233440,
},
["Test Cone [DNT]"] = {
1233441,
},
["Rato Aprisionado"] = {
1233446,
1233449,
1234003,
},
["Essência Arcana"] = {
1233450,
1233477,
},
["Alvoroço Rolado"] = {
1233460,
1233461,
1234099,
1234100,
},
["Void Beam to Bunny [DNT]"] = {
1233469,
},
["Amarra Umbrática"] = {
1233470,
1233482,
1233953,
1235862,
1237844,
},
["Rasgar e Retalhar"] = {
1233471,
1233472,
1233474,
1233485,
1269413,
1311778,
},
["Locus-Walker Gives [DNT]"] = {
1233473,
},
["[DNT] Arcane Essence Visual"] = {
1233488,
},
["[DNT] Void Essence Visual"] = {
1233489,
},
["[DNT] Spirit Essence Visual"] = {
1233490,
},
["Kobold Child - Mount Spell"] = {
1233495,
},
["Housing - Carry Crate"] = {
1233496,
},
["Pasta de Rato"] = {
1233499,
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
["[DNT] Cosmetic Relic Aura"] = {
1233522,
},
["[DNT] Relic Channel"] = {
1233524,
},
["Dissolução Sagrada de Entrada"] = {
1233527,
1233824,
1278134,
},
["Criar Equipamentos Essenciais"] = {
1233528,
},
["Nerubian Child - Mount Spell"] = {
1233530,
1234581,
},
["[DNT] Cancel Lothraxion"] = {
1233531,
1233532,
},
["Despedaçar Defesa"] = {
1233535,
},
["[DNT] Cancel Alleria"] = {
1233536,
1233537,
},
["Evocar Tapete"] = {
1233538,
},
["[DNT] Cancel Arator"] = {
1233540,
1233541,
},
["O Congelador de Ossos"] = {
1233542,
},
["Evocar Tapete da Hora da História"] = {
1233544,
},
["Rastejante do Caos Rubi"] = {
1233546,
},
["Rastejante do Caos Acidífero"] = {
1233547,
},
["Dispensar Tapete da Hora da História"] = {
1233548,
},
["Prisméter Inexorável"] = {
1233553,
1233556,
1239674,
},
["Roubando Suprimentos"] = {
1233555,
},
["Densidade"] = {
1233557,
},
["Azulino"] = {
1233559,
},
["Costadura Curioso"] = {
1233561,
},
["[DNT] Cosmetic Fog"] = {
1233565,
1235240,
},
["Inquisidor Incomum"] = {
1233568,
},
["[DNT] 12.0 - Housing - NI - Friend of the Grummles - Global Credit"] = {
1233574,
},
["Processamento de Madeira"] = {
1233580,
},
["[DNT] Cancel Endeavor Auras"] = {
1233581,
},
["Cosmetic - ZZZ above head"] = {
1233597,
},
["[DNT] Meta Takeoff"] = {
1233598,
1233599,
1234315,
},
["Flecha Platilacerante"] = {
1233602,
1233617,
1233649,
1235356,
1257540,
1257544,
1257574,
1257575,
1259870,
1259872,
1278954,
},
["Público da Hora da História"] = {
1233604,
},
["Criar Área de Hora da História"] = {
1233611,
},
["Trocar Frutinhas"] = {
1233612,
},
["Abraço de Xi’ra"] = {
1233613,
1233616,
1253136,
},
["Cosmetic - Sleep Zzz - Breath - (JKM)"] = {
1233626,
},
["[DNT] Missile Test"] = {
1233634,
},
["Gerar Madeira"] = {
1233635,
1233638,
},
["Teleportar para Casa"] = {
1233637,
},
["Sopa de Cogumelo Saborosa"] = {
1233641,
},
["Prisma Etéreo"] = {
1233657,
},
["[DNT] Ping Carrion Consumptors"] = {
1233664,
},
["Ping Alleria Hold Portal Open [DNT]"] = {
1233665,
},
["Wall Visual Stalker 6 Visual"] = {
1233667,
1233676,
},
["[DNT] Void Portal Teleport"] = {
1233668,
},
["Wall Visual Stalker 7 Visual"] = {
1233669,
},
["Wall Visual Stalker 8 Visual"] = {
1233671,
},
["Wall Visual Stalker 9 Visual"] = {
1233673,
},
["Wall Visual Stalker 10 Visual"] = {
1233675,
},
["[DNT] Generic - Cosmetic Blue Circle"] = {
1233677,
1251323,
},
["[DNT] Collect Ritual"] = {
1233680,
1233681,
},
["[DNT] Drop it!!"] = {
1233682,
},
["[DNT] Ping Dead Voidwalker for Dissolve"] = {
1233683,
},
["Encaixe Lendário"] = {
1233686,
},
["Encaixe Raro"] = {
1233687,
},
["[DNT] Collector Channel"] = {
1233688,
},
["Resíduo de Prata"] = {
1233689,
1235013,
1235014,
1235015,
1239647,
},
["11.2 Delves - Fungarians01 - V04 - Power Pylon: Summon Collision (Hufton)"] = {
1233692,
},
["Escolta de Nádia"] = {
1233697,
},
["Evocar Nádia"] = {
1233698,
},
["Sombras Detestáveis"] = {
1233773,
},
["Disco Eterno de Naran"] = {
1233775,
1233783,
1234283,
},
["[DNT] Cosmetic - Sleeping Frog"] = {
1233776,
},
["Escuridão Ecoante"] = {
1233778,
1239279,
1243870,
1281706,
1281707,
},
["Olho Vigilante de Nádia"] = {
1233779,
},
["Wall Visual Stalker 6 Beam"] = {
1233780,
},
["Enviar Ping para Nádia lhe Curar"] = {
1233781,
},
["[DNT] Cancel SAW"] = {
1233785,
},
["Terreno Gélido"] = {
1233786,
},
["Mão Sombria"] = {
1233787,
1233789,
1233790,
},
["Wall Visual Stalker 7 Beam"] = {
1233796,
},
["Arco Etéreo Fásico"] = {
1233800,
1233803,
1233807,
1235082,
},
["Wall Visual Stalker 8 Beam"] = {
1233801,
},
["Wall Visual Stalker 9 Beam"] = {
1233802,
},
["Wall Visual Stalker 10 Beam"] = {
1233804,
},
["Caçando Lince"] = {
1233806,
1233821,
},
["Bênção de Naran"] = {
1233808,
},
["Expulsão do Caos"] = {
1233819,
1233822,
1233826,
1255368,
1264531,
1264532,
1264569,
1281383,
1282587,
1282625,
1283236,
1287354,
},
["Vestígios de Caos"] = {
1233825,
1242553,
},
["Caminhada da Fissura"] = {
1233833,
1233843,
1248003,
1248004,
},
["[DNT] Override Name: Ravenous Predator"] = {
1233836,
},
["Repeatable Event - Dastardly Duos - Toy - Banner - In Dome - Threat"] = {
1233838,
},
["Void Beam to Ward Focus [DNT]"] = {
1233845,
},
["11.2 Delves - Fungarians01 - V04 - Scenario: Set Step (Hufton)"] = {
1233856,
},
["Distorcer Mente"] = {
1233857,
1233862,
},
["[DNT] Burning Spectator"] = {
1233858,
},
["[DNT] Summon Legion Portal"] = {
1233859,
},
["Corona Nula"] = {
1233865,
1233867,
1233887,
1238183,
1242567,
},
["Enviar Ping para Nádia usar Queda Lenta"] = {
1233874,
},
["Wind Visual"] = {
1233875,
},
["12.0 Max Campagn - Ch 1 - Q07 - COSMETIC - Void Ambiance"] = {
1233879,
},
["Enviar Ping para Nádia para o Ponto Final perto de Alleria"] = {
1233885,
},
["DNT 11.1.5 Repeatable Event - Dastardly Duos - Area POI - Set Widget"] = {
1233888,
},
["Wall Visual Stalker Enrage Visual"] = {
1233891,
},
["Wall Visual Stalker Enrage Beam"] = {
1233893,
},
["Estado Defensivo"] = {
1233902,
1233957,
},
["Abrigado"] = {
1233904,
},
["[DNT] Override Name: Training Dummy + Chained"] = {
1233907,
},
["12.0 Max Campaign - Q09 - Alleria Confronts Turalyon (ACT) - Placeholder Scrolling Text TLS [DNT]"] = {
1233910,
},
["[DNT] Equip Artifact"] = {
1233913,
1245110,
1265482,
},
["Derrapagem"] = {
1233916,
},
["[DNT] Remix Artifact Weapon"] = {
1233922,
1250213,
},
["Cascata Carmesim de Lana'thel"] = {
1233925,
},
["Caos Furioso"] = {
1233929,
},
["Caos Enraivecido"] = {
1233931,
1233941,
},
["Do Futuro"] = {
1233932,
},
["Enviar Ping para Elfo Caótico Libertado"] = {
1233944,
},
["[DNT] Penumbral Attendant"] = {
1233950,
},
["Emote State - Dance"] = {
1233951,
},
["Void Beam - Between Wards 3 and Focus [DNT]"] = {
1233952,
},
["Void Beam - Between Focus and Ward 1 [DNT]"] = {
1233954,
},
["Proteção do Caos"] = {
1233960,
1239268,
1239270,
1249246,
1296408,
},
["[DNT] Where we're going, we don't need plot"] = {
1233963,
},
["Bandaging Ping (DNT)"] = {
1233966,
},
["Cosmetic - ZZZ with Delay"] = {
1233973,
},
["Cover {DNT}"] = {
1233974,
},
["Cosmetic - Eat Meat Breakable"] = {
1233976,
1233977,
},
["Rompante de Aguanegra"] = {
1233980,
},
["Enviar Ping para Bucha Etérea"] = {
1233985,
},
["[DNT]Fall Damage Reduction Aura"] = {
1233994,
},
["Rugido do Lince"] = {
1233995,
},
["Segurar Ferramenta de Mineração"] = {
1234001,
},
["Vento da Águia"] = {
1234004,
},
["Feixe Estabilizador"] = {
1234009,
},
["Arremetida Sagrada"] = {
1234010,
},
["Carregar Feno WA (Kit de Animação Cintura Acima)"] = {
1234013,
},
["[DNT] Coin"] = {
1234017,
1248481,
1273125,
1317324,
1328246,
1328688,
},
["Batida Quebraterra"] = {
1234021,
1235123,
1253268,
1270428,
},
["Environment Test"] = {
1234023,
},
["Portal: Retornar a Dalaran"] = {
1234038,
},
["DNT Repeatable Event - Dastardly Duos - Firework Tank (Pyro Machine) Death"] = {
1234043,
},
["[DNT] Beam Origin"] = {
1234045,
},
["Revitalização de Mana"] = {
1234059,
1234311,
},
["Pancada da Breja"] = {
1234060,
},
["Criacerva"] = {
1234064,
1234065,
},
["Pilha de Carne"] = {
1234070,
},
["Disfarce de Mascote Atrativo"] = {
1234072,
},
["Coax Pet Ping (DNT)"] = {
1234075,
1234080,
},
["[DNT] 12.0 - Housing - NI - Kun-Lai - Teleport (RPS)"] = {
1234076,
},
["Desvanecer do Caos"] = {
1234079,
},
["Give Keystone [DNT]"] = {
1234088,
1255973,
},
["[DNT] Cancel Auras + Cancel Convos"] = {
1234092,
},
["[DNT] [AUTOGEN] Add Decor 1118 To Storage"] = {
1234093,
},
["Coletar Tapete de Pele de Urso de Loch Modan"] = {
1234094,
},
["[DNT] [AUTOGEN] Add Decor 1120 To Storage"] = {
1234095,
},
["[DNT] [AUTOGEN] Add Decor 1121 To Storage"] = {
1234096,
},
["Coletar Banco de Madeira Resistente"] = {
1234097,
},
["[DNT] [AUTOGEN] Add Decor 1123 To Storage"] = {
1234098,
},
["[DNT] Scrying Outline Effect"] = {
1234103,
},
["[DNT] Scrying Outline Target - Friendly"] = {
1234104,
},
["Carregando Vela Engraçada"] = {
1234107,
},
["Vela Engraçada"] = {
1234108,
},
["[DNT] Scry Outline Hostile"] = {
1234111,
},
["[DNT] Scrying Outline Target - Hostile"] = {
1234112,
},
["Guerreiro Worgen Aparece"] = {
1234115,
},
["Domo da Vanguarda (Pequeno)"] = {
1234122,
},
["Evocações do Caos"] = {
1234124,
},
["Domo da Vanguarda (Grande)"] = {
1234125,
},
["Coleção de Arraia de Mana Completa"] = {
1234190,
},
["Abandonar Coleção de Arraias de Mana"] = {
1234191,
},
["Sair da Casa"] = {
1234193,
},
["Separando"] = {
1234201,
},
["Infundindo"] = {
1234208,
1246956,
1256227,
1256228,
1264909,
1269187,
},
["Pilha de Cogumelos"] = {
1234216,
},
["[DNT] Cosmetic Plant"] = {
1234218,
},
["Futebomba na Fuça"] = {
1234219,
},
["[DNT] Summon Plants"] = {
1234221,
1234224,
},
["Mago Anão Aparece"] = {
1234222,
},
["Saco das Costas"] = {
1234223,
},
["Suprimentos Estragados"] = {
1234233,
1234730,
1234734,
1234738,
1234843,
},
["Distorção Gravitacional"] = {
1234242,
},
["Gravidade Esmagadora"] = {
1234243,
1234248,
},
["Gravidade Inversa"] = {
1234244,
1234249,
1234252,
1248483,
},
["Repeatable Event - Dastardly Duos - Animatronic - Gear Grabbed"] = {
1234245,
},
["Repeatable Event - Dastardly Duos - Animatronic - create gear"] = {
1234246,
},
["Repeatable Event - Dastardly Duos - Animatronic - lose gear"] = {
1234247,
},
["Bônus de Multichefe"] = {
1234250,
},
["Manutenção do Portal"] = {
1234257,
1241593,
},
["Ritual dos Filhos da Noite"] = {
1234258,
1234259,
1234260,
1247803,
},
["Marcador de Objetivo"] = {
1234262,
1234302,
},
["Fragilidade Cósmica"] = {
1234266,
},
["Desmascarar Ilusão"] = {
1234272,
1248257,
},
["Zarpar para Bel'ameth"] = {
1234276,
},
["[DNT] Artifact Weapon"] = {
1234277,
1263415,
},
["Apresentar Arco"] = {
1234278,
1234280,
1234285,
1248263,
1248264,
},
["Oferenda do Poço Lunar"] = {
1234279,
1234288,
1248262,
},
["Apresentar Thas'alann"] = {
1234282,
},
["[DNT] Arena Phase Transition - Begin - Transition Blocker"] = {
1234284,
},
["Fortitude Altamontesa"] = {
1234286,
1234432,
1234433,
1234434,
1234435,
1234683,
},
["Evocar Imperatus"] = {
1234289,
},
["Manter Imperatus"] = {
1234291,
},
["[DNT] Phase Transition - Pt 02c - Fog of War"] = {
1234294,
},
["11.2 Delves - Kobolds01 - V04 - Void Bubble: Pulse (Hufton)"] = {
1234295,
},
["11.2 Delves - Kobolds01 - V04 - Void Bubble: Spell Visual (Hufton)"] = {
1234296,
},
["Enredado pelo Caos"] = {
1234297,
},
["Blaa"] = {
1234300,
},
["[DNT] 11.1.5 Repeatable Event - Dastardly Duos - Port relative"] = {
1234301,
},
["Falcodrago Asa do Caos"] = {
1234303,
},
["Falcodrago Asa da Luz"] = {
1234305,
},
["Disposição Desafiadora"] = {
1234308,
},
["Inspiração Desafiadora"] = {
1234309,
},
["Disparo Fotônico"] = {
1234310,
1234316,
1234324,
1234328,
1234579,
1235346,
},
["[DNT] Battlefield Portal Cosmetic"] = {
1234322,
},
["11.2 Delves - Kobolds01 - V04 - Void Bubble: Static (Hufton)"] = {
1234330,
},
["Erupção Mental"] = {
1234348,
},
["Inspiração Arcana"] = {
1234351,
1242146,
},
["Eu Sou Minhas Cicatrizes!"] = {
1234357,
1234358,
1234359,
1234360,
1234361,
1241996,
1242022,
},
["Toque da Malícia"] = {
1234362,
1234363,
1234364,
1234365,
1234366,
1242992,
1245385,
},
["Condutor de Tempestade"] = {
1234372,
1234373,
1234374,
1234375,
1234376,
1241854,
1241867,
1241874,
1242524,
1242563,
1242627,
},
["Archote Drogbar"] = {
1234377,
1234378,
1234379,
1234380,
1234381,
},
["Fogo de Valhallas"] = {
1234387,
1234388,
1234389,
1234390,
1234391,
},
["Mrrmgmrl Grmmlmglrg"] = {
1234407,
1234408,
1234409,
1234410,
1234411,
},
["Magias Voláteis"] = {
1234412,
1234413,
1234414,
1234415,
1234416,
1234774,
1234775,
},
["Almas Crocitantes"] = {
1234427,
1234428,
1234429,
1234430,
1234431,
1235159,
1235164,
1235209,
1241938,
1242102,
1256316,
},
["Despertar Catastrófico"] = {
1234438,
},
["Cosmetic - EmoteTalkSubdued"] = {
1234523,
},
["Portal Etéreo Atado com Mana"] = {
1234526,
1234692,
},
["[DNT] Arator Attack"] = {
1234528,
},
["Mandíbula Cósmica"] = {
1234529,
1234533,
1234902,
},
["[DNT] Arator Shield"] = {
1234530,
},
["Eterizar"] = {
1234535,
},
["Ofuscamento Dimensional"] = {
1234539,
1234541,
1234543,
},
["Tormentor Presence [DNT]"] = {
1234544,
},
["Catástrofe Argiroaniquilante"] = {
1234546,
1234550,
1234551,
1235329,
1235332,
1235334,
1235342,
1235343,
1275797,
1275798,
},
["Ferroada Flamejante"] = {
1234558,
},
["Barragem Platilacerante"] = {
1234564,
1235553,
1235617,
1243981,
1243982,
1276210,
1276211,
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
["[DNT] Cancel DoD Stay a While"] = {
1234599,
},
["[DNT] [AUTOGEN] Add Decor 1135 To Storage"] = {
1234600,
},
["[DNT] [AUTOGEN] Add Decor 1136 To Storage"] = {
1234601,
},
["[DNT] [AUTOGEN] Add Decor 1137 To Storage"] = {
1234602,
},
["[DNT] [AUTOGEN] Add Decor 1138 To Storage"] = {
1234603,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_Bench01.m2 - DUPLICATE do not use"] = {
1234604,
},
["[DNT] [AUTOGEN] Add Decor 1140 To Storage"] = {
1234605,
},
["[DNT] [AUTOGEN] Add Decor 1141 To Storage"] = {
1234606,
},
["[DNT] [AUTOGEN] Add Decor 1142 To Storage"] = {
1234607,
},
["[DNT] [AUTOGEN] Add Decor 1143 To Storage"] = {
1234608,
},
["[DNT] [AUTOGEN] Add Decor 1144 To Storage"] = {
1234609,
},
["[DNT] [AUTOGEN] Add Decor 1145 To Storage"] = {
1234610,
},
["[DNT] [AUTOGEN] Add Decor 1146 To Storage"] = {
1234611,
},
["[DNT] [AUTOGEN] Add Decor 1147 To Storage"] = {
1234612,
},
["[DNT] [AUTOGEN] Add Decor 1148 To Storage"] = {
1234613,
},
["[DNT] [AUTOGEN] Add Decor 1149 To Storage"] = {
1234614,
},
["[DNT] [AUTOGEN] Add Decor 1150 To Storage"] = {
1234615,
},
["[DNT] [AUTOGEN] Add Decor 1151 To Storage"] = {
1234616,
},
["[DNT] [AUTOGEN] Add Decor 1152 To Storage"] = {
1234617,
},
["Empolgada"] = {
1234618,
},
["[DNT] [AUTOGEN] Add Decor 1153 To Storage"] = {
1234619,
},
["[DNT] [AUTOGEN] Add Decor 1154 To Storage"] = {
1234620,
},
["Coletar Cavalete de Armas de Chão Ornado"] = {
1234621,
},
["[DNT] [AUTOGEN] Add Decor 1156 To Storage"] = {
1234622,
},
["Coletar Cadeira Haranir Robusta"] = {
1234623,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Furniture_Chair01_SitMedium.m2"] = {
1234624,
},
["[DNT] [AUTOGEN] Add Decor 1159 To Storage"] = {
1234625,
},
["[DNT] [AUTOGEN] Add Decor 1160 To Storage"] = {
1234626,
},
["[DNT] [AUTOGEN] Add Decor 1161 To Storage"] = {
1234627,
},
["[DNT] [AUTOGEN] Add Decor 1162 To Storage"] = {
1234628,
},
["[DNT] [AUTOGEN] Add Decor 1163 To Storage"] = {
1234629,
},
["[DNT] [AUTOGEN] Add Decor 1164 To Storage"] = {
1234630,
},
["[DNT] [AUTOGEN] Add Decor 1165 To Storage"] = {
1234631,
},
["[DNT] [AUTOGEN] Add Decor 1166 To Storage"] = {
1234632,
},
["[DNT] [AUTOGEN] Add Decor 1167 To Storage"] = {
1234633,
},
["Coletar Tapete de Dazar'alor Vermelho"] = {
1234634,
},
["[DNT] [AUTOGEN] Add Decor 1169 To Storage"] = {
1234635,
},
["[DNT] [AUTOGEN] Add Decor 1170 To Storage"] = {
1234636,
},
["[DNT] [AUTOGEN] Add Decor 1171 To Storage"] = {
1234637,
},
["[DNT] [AUTOGEN] Add Decor 1172 To Storage"] = {
1234638,
},
["Coletar Lanterna de Canto Eterno com Gemas"] = {
1234639,
},
["[DNT] [AUTOGEN] Add Decor 1174 To Storage"] = {
1234640,
},
["[DNT] [AUTOGEN] Add Decor 1175 To Storage"] = {
1234641,
},
["[DNT] [AUTOGEN] Add Decor 1176 To Storage"] = {
1234642,
},
["[DNT] [AUTOGEN] Add Decor 1177 To Storage"] = {
1234643,
},
["[DNT] [AUTOGEN] Add Decor 1178 To Storage"] = {
1234644,
},
["[DNT] [AUTOGEN] Add Decor 1179 To Storage"] = {
1234645,
},
["Coletar Tapete de Dazar'alor Azul"] = {
1234646,
},
["[DNT] [AUTOGEN] Add Decor 1181 To Storage"] = {
1234647,
},
["[DNT] [AUTOGEN] Add Decor 1182 To Storage"] = {
1234648,
},
["[DNT] [AUTOGEN] Add Decor 1183 To Storage"] = {
1234649,
},
["[DNT] [AUTOGEN] Add Decor 1184 To Storage"] = {
1234650,
},
["[DNT] [AUTOGEN] Add Decor 1185 To Storage"] = {
1234651,
},
["[DNT] [AUTOGEN] Add Decor 1186 To Storage"] = {
1234652,
},
["[DNT] [AUTOGEN] Add Decor 1187 To Storage"] = {
1234653,
},
["[DNT] [AUTOGEN] Add Decor 1188 To Storage"] = {
1234654,
},
["[DNT] [AUTOGEN] Add Decor 1189 To Storage"] = {
1234655,
},
["[DNT] [AUTOGEN] Add Decor 1190 To Storage"] = {
1234656,
},
["[DNT] [AUTOGEN] Add Decor 1191 To Storage"] = {
1234657,
},
["[DNT] [AUTOGEN] Add Decor 1192 To Storage"] = {
1234658,
},
["[DNT] [AUTOGEN] Add Decor 1193 To Storage"] = {
1234659,
},
["[DNT] [AUTOGEN] Add Decor 1194 To Storage"] = {
1234660,
},
["[DNT] [AUTOGEN] Add Decor 1195 To Storage"] = {
1234661,
},
["[DNT] [AUTOGEN] Add Decor 1196 To Storage"] = {
1234662,
},
["Coletar Cavalete de Armas Zandalari"] = {
1234663,
},
["[DNT] [AUTOGEN] Add Decor 1198 To Storage"] = {
1234664,
},
["[DNT] [AUTOGEN] Add Decor 1199 To Storage"] = {
1234665,
},
["[DNT] [AUTOGEN] Add Decor 1200 To Storage"] = {
1234666,
},
["[DNT] [AUTOGEN] Add Decor 1201 To Storage"] = {
1234667,
},
["[DNT] [AUTOGEN] Add Decor 1202 To Storage"] = {
1234668,
},
["[DNT] [AUTOGEN] Add Decor 1203 To Storage"] = {
1234669,
},
["[DNT] Reset Relics"] = {
1234670,
},
["[DNT] [AUTOGEN] Add Decor 1204 To Storage"] = {
1234672,
},
["[DNT] [AUTOGEN] Add Decor 1205 To Storage"] = {
1234673,
},
["Pilar do Ataque Etéreo"] = {
1234674,
1235599,
},
["[DNT] Alleria + Lothraxion Arrive - Conditional Event"] = {
1234676,
},
["Pilar de Defesa Etérea"] = {
1234678,
1238119,
},
["Brewgarden - Cooking vehicle - Brew [DNT]"] = {
1234679,
1240479,
},
["Brewgarden - Cooking aura - Brew [DNT]"] = {
1234680,
1240480,
},
["Urro Voraz"] = {
1234681,
1235118,
},
["Força Pétrea"] = {
1234685,
},
["Fragmentos de Cristal de Reshii"] = {
1234687,
},
["Lança do Grilhão de Sombra"] = {
1234688,
1234705,
1234777,
1234786,
1237877,
},
["Harmonização de Reshii"] = {
1234690,
},
["Boss Root [DNT]"] = {
1234693,
},
["Triturador de Grãos"] = {
1234697,
1240481,
},
["Cosmetic - Stun (Permanent)"] = {
1234700,
},
["Céus Inamistosos"] = {
1234707,
1320787,
},
["Esforços dos Ren'dorei"] = {
1234710,
},
["Purificar a Câmara"] = {
1234713,
1234733,
1235510,
},
["Antena Astral"] = {
1234714,
1239640,
1239641,
},
["Espaço para Relíquia doo Gelo vazio"] = {
1234716,
},
["No Stealth"] = {
1234721,
},
["Batida Primeva"] = {
1234729,
},
["Osmose do Caos"] = {
1234735,
},
["Cogumelo Podre"] = {
1234740,
1245569,
},
["Disparar Seta de Lumineira"] = {
1234742,
1238911,
1277655,
1277765,
},
["Gerar Cesta de Peixes"] = {
1234748,
},
["Batida Rochosa"] = {
1234753,
1234773,
1234778,
},
["Boss Body Connection [DNT]"] = {
1234757,
},
["[DNT] Screenshake and Kill Credit"] = {
1234764,
},
["Especialização em Armadura"] = {
1234769,
},
["Colisão Raiva Vil"] = {
1234771,
1234783,
1234787,
},
["[DNT] Teleport To Ethereal"] = {
1234776,
},
["Cancelar Todos os EABs pelo Rótulo"] = {
1234779,
},
["[DNT] Phase Transition - Pt 00 - Cover"] = {
1234781,
},
["Greda Fértil"] = {
1234782,
1234802,
1253657,
1253669,
},
["Start Trail 01 (DNT)"] = {
1234784,
1305205,
},
["Reforçar Barreira"] = {
1234788,
},
["[DNT] Phase Transition - Pt 01 - Stun + Sanctuary"] = {
1234789,
},
["Poder na Adversidade"] = {
1234791,
},
["[DNT] Phase Transition - Pt 02a - Screen Fade + Teleport"] = {
1234794,
},
["[DNT] summon grain"] = {
1234795,
1240482,
},
["Start Talking Head Convo [DNT]"] = {
1234797,
1235021,
1235276,
1235427,
1235660,
1235990,
1236757,
1247599,
1261422,
1261429,
1261437,
},
["[DNT] Phase Transition - Pt 02b - Teleport"] = {
1234798,
},
["[DNT] Phase Transition - Pt 03a - Maintain Vehicle Summon"] = {
1234799,
},
["[DNT] Phase Transition - Pt 03b - Vehicle Summon"] = {
1234801,
},
["Ira do Brejo"] = {
1234810,
},
["Rastejante do Caos Cruel"] = {
1234820,
1234821,
},
["Ixthal, o Observínio"] = {
1234822,
},
["Follow Trail 02 (DNT)"] = {
1234828,
},
["Cancel Scene 02 (DNT)"] = {
1234829,
},
["[DNT] Salhadaar Random Lines"] = {
1234830,
},
["Housing - Carry Fish Basket"] = {
1234832,
},
["Follow Trail 03 (DNT)"] = {
1234837,
},
["Cancel Scene 03 (DNT)"] = {
1234838,
},
["[DNT] Warp Stalker Clone"] = {
1234844,
},
["Arremetida do Semeia-luz"] = {
1234850,
1234851,
1234858,
1235373,
1235542,
1235546,
},
["Dreno Gravitacional"] = {
1234853,
1234919,
1234920,
1234923,
},
["Aura Insidiosa"] = {
1234855,
1250695,
},
["Corcel Gélido da Banshee"] = {
1234859,
},
["Restaurar Luz"] = {
1234861,
},
["Controle do Caos"] = {
1234867,
1234868,
1234869,
1287503,
},
["Motivação de Mana"] = {
1234871,
},
["[DNT] [AUTOGEN] Add Decor 1216 To Storage"] = {
1234873,
},
["[DNT] [AUTOGEN] Add Decor 1217 To Storage"] = {
1234874,
},
["[DNT] [AUTOGEN] Add Decor 1218 To Storage"] = {
1234875,
},
["[DNT] [AUTOGEN] Add Decor 1219 To Storage"] = {
1234876,
},
["[DNT] [AUTOGEN] Add Decor 1220 To Storage"] = {
1234877,
},
["[DNT] [AUTOGEN] Add Decor 1221 To Storage"] = {
1234878,
},
["[DNT] [AUTOGEN] Add Decor 1222 To Storage"] = {
1234879,
},
["[DNT] [AUTOGEN] Add Decor 1223 To Storage"] = {
1234880,
},
["[DNT] [AUTOGEN] Add Decor 1224 To Storage"] = {
1234881,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Structure_Fountain01.m2 - DUPLICATE do not use"] = {
1234882,
},
["[DNT] [AUTOGEN] Add Decor 1226 To Storage"] = {
1234883,
},
["[DNT] [AUTOGEN] Add Decor 1227 To Storage"] = {
1234884,
},
["[DNT] [AUTOGEN] Add Decor 1228 To Storage"] = {
1234885,
},
["[DNT] [AUTOGEN] Add Decor 1229 To Storage"] = {
1234886,
},
["[DNT] [AUTOGEN] Add Decor 1230 To Storage"] = {
1234887,
},
["Investida Arrebentadora"] = {
1234888,
1234889,
1234890,
1234917,
1234924,
},
["Colapso do Nexus"] = {
1234906,
},
["[DNT] Traits Changed"] = {
1234909,
},
["[DNT] Phase Transition - Alleria - Jump Charge"] = {
1234911,
},
["Espaço para Relíquia Vil vazio"] = {
1234912,
},
["Espaço para Relíquia de Ferro vazio"] = {
1234913,
},
["Espaço para Relíquia de Fogo vazio"] = {
1234914,
},
["[DNT] Phase Transition Bunny Cosmetiic"] = {
1234916,
},
["O Caos: Criação"] = {
1234921,
1234925,
},
["Garantia"] = {
1234922,
},
["[DNT]Grain Smash Aura Stacks"] = {
1234926,
1240476,
},
["Brewgarden - Cooking vehicle - Brew - Stove [DNT]"] = {
1234928,
1240475,
},
["Brewgarden - Cooking aura - Brew - Stove [DNT]"] = {
1234929,
1240474,
},
["[DNT] [AUTOGEN] Add Decor 1231 To Storage"] = {
1234930,
},
["[DNT] [AUTOGEN] Add Decor 1232 To Storage"] = {
1234931,
},
["[DNT] [AUTOGEN] Add Decor 1233 To Storage"] = {
1234932,
},
["[DNT] [AUTOGEN] Add Decor 1234 To Storage"] = {
1234933,
},
["[DNT] [AUTOGEN] Add Decor 1235 To Storage"] = {
1234934,
},
["[DNT] [AUTOGEN] Add Decor 1236 To Storage"] = {
1234935,
},
["Controle de Temperatura"] = {
1234938,
1240468,
},
["Stove - Red [DNT]"] = {
1234943,
1240469,
},
["Stove - Yellow [DNT]"] = {
1234944,
1240470,
},
["Stove - Green [DNT]"] = {
1234945,
1240471,
},
["Presença Pútrida"] = {
1234947,
},
["Stove - Neutral / off [DNT]"] = {
1234950,
1240472,
},
["[DNT] I'm a Leader"] = {
1234953,
},
["[DNT] Arator Anim Replacement"] = {
1234956,
},
["[DNT] Arcane Javelin"] = {
1234966,
},
["Aprimoramento Etéreo"] = {
1234969,
},
["Cancel Unfriendly Skies [DNT]"] = {
1234970,
},
["Grrloc Grandioso"] = {
1234971,
},
["[DNT] Work"] = {
1234974,
},
["[DNT] Run In Progress"] = {
1234982,
},
["[DNT] Summon Followers - Tourist (default)"] = {
1234986,
},
["Núcleo Caótico Diamantino"] = {
1234996,
1239221,
1239233,
1239234,
},
["[DNT] Legion Remix Start"] = {
1235009,
},
["Adicionar Pitada de Lúpulo"] = {
1235019,
1240484,
},
["[DNT] End Run"] = {
1235025,
1315703,
},
["Cosmetic Portal Back Piece [DNT]"] = {
1235036,
},
["Medidas Providenciais"] = {
1235037,
1235065,
1235066,
1235067,
1235072,
1235075,
1235076,
1253185,
1253193,
1253194,
},
["Mão Direita Vermelha"] = {
1235038,
},
["[DNT] Return to Sagehold"] = {
1235039,
},
["Leave NPE Confirm (DNT)"] = {
1235040,
},
["Play Movie, Load (DNT)"] = {
1235041,
1235059,
1238030,
1238031,
},
["Postura Obstinada"] = {
1235047,
},
["Complete Q08 (DNT)"] = {
1235051,
},
["Lâmina Coberta de Ânima"] = {
1235055,
},
["Armadura Maculada de Ânima"] = {
1235060,
},
["[DNT] Shatter Fates"] = {
1235069,
},
["Naval"] = {
1235081,
},
["Tocaia"] = {
1235091,
},
["[DNT] Ability Cover"] = {
1235098,
},
["Suprimentos Transbordantes"] = {
1235105,
},
["[DNT]Soulfire Convergence"] = {
1235112,
1245008,
},
["Reshii Elevada"] = {
1235114,
1238981,
1238982,
},
["Fugir!"] = {
1235121,
1269164,
},
["Urro Substancial"] = {
1235125,
1235127,
},
["Batida de Espetosso"] = {
1235129,
1235192,
},
["Estilhaços do Caos"] = {
1235130,
1235136,
1266647,
1266648,
},
["Raizemoto"] = {
1235131,
1235135,
1235142,
},
["Raízes em Erupção"] = {
1235134,
},
["Tacape de Guerra"] = {
1235144,
1235177,
1235199,
1276514,
},
["[DNT] [AUTOGEN] Add Decor 1241 To Storage"] = {
1235145,
},
["[DNT] [AUTOGEN] Add Decor 1242 To Storage"] = {
1235146,
},
["[DNT] [AUTOGEN] Add Decor 1243 To Storage"] = {
1235147,
},
["[DNT] [AUTOGEN] Add Decor 1244 To Storage"] = {
1235148,
},
["Manipular Oblívio"] = {
1235149,
},
["Glasses Test [DNT]"] = {
1235160,
},
["Start Conversation: Ch 2 Q01 Innkeeper [DNT]"] = {
1235166,
},
["Evocar Caranguejos de Raizilândia"] = {
1235168,
},
["1237974"] = {
1235169,
},
["Bênção de Jan'alai"] = {
1235170,
1235186,
1235508,
},
["Crescimento Ancestral"] = {
1235171,
1235175,
},
["Caranguejo-raiz"] = {
1235172,
},
["[DNT] Light Barrier Aura"] = {
1235174,
},
["Estado Etéreo"] = {
1235176,
},
["Acometido pelo Caos"] = {
1235182,
},
["Abandonar Veículo (0,3 s)"] = {
1235184,
},
["<DNT> Fire Particles"] = {
1235185,
},
["Entrada de Mana"] = {
1235189,
1235191,
1235222,
1235223,
1235233,
1235235,
1247156,
},
["Tracking Aura - Participating In Scenario [DNT]"] = {
1235194,
1240297,
},
["[DNT] Ethereal Sparks"] = {
1235195,
},
["Coletar Tapete Élfico Circular"] = {
1235196,
},
["Coletar Tapete Élfico Retangular"] = {
1235197,
},
["[DNT] [AUTOGEN] Add Decor 1247 To Storage"] = {
1235198,
},
["Cometa do Caos"] = {
1235200,
1235201,
1235202,
1249141,
1270866,
1270868,
1270869,
},
["[DNT] Warping Wise Teleport"] = {
1235215,
1251219,
1251220,
1251221,
1251222,
1251223,
1251224,
1251225,
1251226,
1251227,
},
["Abraço da Atalmas"] = {
1235218,
1235425,
1235633,
},
["[DNT] Landing Slowfall"] = {
1235220,
},
["Filamento de Anomalia"] = {
1235221,
1235238,
1235239,
1235485,
},
["Marca da Cólera Incessante"] = {
1235225,
1235946,
},
["Evocar Anomalia do Pescador"] = {
1235228,
},
["Dissolução de Entrada do Caos Cósmico"] = {
1235229,
},
["Surpresa do Kit do Aventureiro de Khaz Algar"] = {
1235243,
},
["Start Conversation: Q02 Quest Accept [DNT]"] = {
1235247,
},
["<DNT> Target of Halazzi"] = {
1235248,
1235588,
},
["Golpe do Lince"] = {
1235250,
},
["Rapidez Fásica"] = {
1235256,
1235259,
1235260,
1235267,
1235268,
1235269,
1235281,
},
["Indumentária: Vestuário Profético do Grande Mestre"] = {
1235265,
},
["Gritos de um Céu Esquecido"] = {
1235272,
},
["[DNT] Falling"] = {
1235274,
1235275,
1320228,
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
["Cancel All Scenario Auras [DNT]"] = {
1235285,
},
["[DNT] [AUTOGEN] Add Decor 1251 To Storage"] = {
1235287,
},
["Coletar Roda d'Água Tauren"] = {
1235288,
},
["[DNT] Frayed Thread Burst"] = {
1235289,
},
["Simulacro da Criação"] = {
1235290,
},
["Bag of Brewfest Merchandise [PH]"] = {
1235292,
1235293,
1235294,
1266436,
1266437,
1266438,
},
["[DNT] Void Portal"] = {
1235295,
1237041,
1239565,
},
["Espinhos Drustos"] = {
1235297,
1235298,
1242781,
1242791,
},
["Manifestação de Dalaran"] = {
1235300,
},
["Fardo da Culpa"] = {
1235301,
1269937,
},
["Portão Umbrático"] = {
1235302,
1235463,
1235466,
1235467,
},
["Abraço da Emissária"] = {
1235303,
1235468,
1243348,
},
["Exaurir"] = {
1235313,
},
["Servir Sopa"] = {
1235314,
1240306,
},
["Servir Pretzel"] = {
1235315,
1235668,
1240303,
1240545,
},
["O Freguês Quer Sopa"] = {
1235319,
1240308,
},
["O Freguês Quer Pretzel"] = {
1235323,
1235667,
1240309,
1240544,
},
["Guinchado Perturbador"] = {
1235326,
},
["Floração de Aquário"] = {
1235333,
},
["Phase Transition None"] = {
1235338,
},
["Hagar Stay Awhile Heard [DNT]"] = {
1235350,
},
["RP Chat Bubble on Hagar [DNT]"] = {
1235352,
},
["Signo da Caçada Cósmica"] = {
1235360,
},
["Explosão de Missão - Mapa de Escolha da Área"] = {
1235365,
},
["Prisão Cósmica"] = {
1235370,
},
["Carregando Estilhaço de Beledar"] = {
1235374,
},
["[DNT] Conditional Test"] = {
1235375,
},
["[DNT] Treasure Spawn"] = {
1235376,
1235377,
1269523,
1269524,
},
["Paciência Recompensada"] = {
1235378,
1269521,
},
["[DNT] Patiently Rewarded"] = {
1235380,
1269522,
},
["[DNT] Test Cancel"] = {
1235381,
},
["Açoite Místico de Naazindhri"] = {
1235387,
1239809,
1239810,
},
["Ethereal Seamless Transfer Screen Effect (DNT)"] = {
1235389,
1249575,
},
["Alcance Umbrático"] = {
1235397,
},
["Efeitos Visuais de Desprendido"] = {
1235398,
},
["Jubilante Boneco de Neve"] = {
1235401,
},
["Espetossado"] = {
1235405,
},
["Evocar Presente"] = {
1235406,
},
["Graça de Reshii"] = {
1235409,
1254904,
1254905,
1254906,
},
["Silkworm Phase Transition Trigger [DNT]"] = {
1235410,
},
["Posicionar Estrela-guia"] = {
1235412,
},
["Evocar Presente Danado"] = {
1235417,
},
["Silkworm Body Anim Override [DNT]"] = {
1235418,
},
["Nascente da Sombra"] = {
1235419,
1282027,
1282028,
},
["[DNT] [AUTOGEN] Add Decor 1255 To Storage"] = {
1235428,
},
["[DNT] [AUTOGEN] Add Decor 1256 To Storage"] = {
1235429,
},
["[DNT] [AUTOGEN] Add Decor 1257 To Storage"] = {
1235430,
},
["Coletar Mesa da Inframina Retangular"] = {
1235431,
},
["[DNT] [AUTOGEN] Add Decor 1259 To Storage"] = {
1235432,
},
["[DNT] [AUTOGEN] Add Decor 1260 To Storage"] = {
1235433,
},
["[DNT] [AUTOGEN] Add Decor 1261 To Storage"] = {
1235434,
},
["[DNT] [AUTOGEN] Add Decor 1262 To Storage"] = {
1235435,
},
["[DNT] [AUTOGEN] Add Decor 1263 To Storage"] = {
1235436,
},
["[DNT] [AUTOGEN] Add Decor 1264 To Storage"] = {
1235437,
},
["[DNT] [AUTOGEN] Add Decor 1265 To Storage"] = {
1235438,
},
["[DNT] [AUTOGEN] Add Decor 1266 To Storage"] = {
1235439,
},
["Coletar Mesa de Chefe de Cartel Chiquetosa"] = {
1235440,
},
["[DNT] [AUTOGEN] Add Decor 1268 To Storage"] = {
1235441,
},
["[DNT] [AUTOGEN] Add Decor 1269 To Storage"] = {
1235442,
},
["[DNT] [AUTOGEN] Add Decor 1270 To Storage"] = {
1235443,
},
["[DNT] [AUTOGEN] Add Decor 1271 To Storage"] = {
1235444,
},
["[DNT] [AUTOGEN] Add Decor 1272 To Storage"] = {
1235445,
},
["Coletar Tapete Listra-de-zevra"] = {
1235446,
},
["[DNT] [AUTOGEN] Add Decor 1274 To Storage"] = {
1235447,
},
["[DNT] [AUTOGEN] Add Decor 1275 To Storage"] = {
1235448,
},
["[DNT] [AUTOGEN] Add Decor 1276 To Storage"] = {
1235449,
},
["[DNT] [AUTOGEN] Add Decor 1277 To Storage"] = {
1235450,
},
["[DNT] [AUTOGEN] Add Decor 1278 To Storage"] = {
1235451,
},
["[DNT] [AUTOGEN] Add Decor 1279 To Storage"] = {
1235452,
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
["Trigger for Liadrin Moment [DNT]"] = {
1235458,
},
["Trigger for Shandris Moment [DNT]"] = {
1235459,
},
["Trigger for Thalyssra Moment [DNT]"] = {
1235460,
},
["Trigger for Umbric Moment [DNT]"] = {
1235461,
},
["Void Beam to Arator + Umbric [DNT]"] = {
1235462,
},
["Pôr Cerveja"] = {
1235475,
1236298,
1240541,
1240543,
},
["Cerveja"] = {
1235477,
1236299,
1240540,
1240542,
},
["Pôr Sopa"] = {
1235478,
1236295,
1240516,
1240518,
},
["Sopa"] = {
1235479,
1236296,
1240517,
1240519,
},
["[DNT] Dummy Aura - Soup Obtained"] = {
1235480,
1240305,
},
["[DNT] Dummy Aura - Pretzel Obtained"] = {
1235481,
1235669,
1240304,
1240547,
},
["Pôr Pretzel"] = {
1235482,
1236218,
1240520,
1240523,
},
["Pretzel"] = {
1235483,
1236219,
1240521,
1240522,
},
["Isca da Floração"] = {
1235484,
},
["Brewgarden Completed [DNT]"] = {
1235489,
1239873,
},
["Jato Astrofísico"] = {
1235490,
1235491,
1237089,
1237097,
1237098,
},
["[DNT] Remix Intro Complete"] = {
1235495,
},
["Esconder-se no Arbusto"] = {
1235496,
},
["Núcleo que Tudo Devora"] = {
1235500,
1236691,
},
["Seamless Transfer (DNT)"] = {
1235501,
1235502,
},
["<DNT> Jan'alai visibility"] = {
1235505,
},
["Fronde Espessa"] = {
1235509,
1265395,
},
["Águia de Alta Montanha Nevada"] = {
1235513,
},
["[DNT] [AUTOGEN] Add Decor 1286 To Storage"] = {
1235515,
},
["[DNT] [AUTOGEN] Add Decor 1287 To Storage"] = {
1235516,
},
["[DNT] [AUTOGEN] Add Decor 1288 To Storage"] = {
1235517,
},
["[DNT] [AUTOGEN] Add Decor 1289 To Storage"] = {
1235518,
},
["[DNT] [AUTOGEN] Add Decor 1290 To Storage"] = {
1235519,
},
["[DNT] [AUTOGEN] Add Decor 1291 To Storage"] = {
1235520,
},
["Coletar Moinho Tauren"] = {
1235521,
},
["[DNT] [AUTOGEN] Add Decor 1293 To Storage"] = {
1235522,
},
["[DNT] [AUTOGEN] Add Decor 1294 To Storage"] = {
1235523,
},
["[DNT] [AUTOGEN] Add Decor 1295 To Storage"] = {
1235524,
},
["[DNT] [AUTOGEN] Add Decor 1296 To Storage"] = {
1235525,
},
["[DNT] [AUTOGEN] Add Decor 1297 To Storage"] = {
1235526,
},
["Marca da Cólera"] = {
1235527,
},
["Adicionando Lúpulo"] = {
1235528,
1235532,
1235547,
1240483,
1240486,
1240488,
},
["[DNT] Devour Broker"] = {
1235533,
1235558,
1235559,
},
["Stacks of Hops [DNT]"] = {
1235534,
1240485,
},
["Modulação de Fase"] = {
1235535,
1235578,
1235580,
1246807,
1249482,
1249679,
},
["Adicionar Salpico de Lúpulo"] = {
1235540,
1240493,
},
["Ajuste de Fase"] = {
1235541,
1235543,
1235573,
1235575,
1246329,
},
["Tormento Glacial"] = {
1235548,
1235549,
},
["Projetor Pérfido"] = {
1235557,
1235566,
1244444,
1244636,
},
["Select Chip [DNT]"] = {
1235560,
},
["Select Candy [DNT]"] = {
1235561,
},
["Reset Selection [DNT]"] = {
1235562,
},
["Feixe do Botão de Luz"] = {
1235564,
1235574,
1235577,
},
["Phase Conduit - Phase"] = {
1235569,
},
["Portal para Distrito de Moradia da Horda"] = {
1235590,
1288632,
},
["Portal para Distrito de Moradia da Aliança"] = {
1235595,
1288631,
},
["Bênção de Akil'zon"] = {
1235600,
1235602,
1235605,
},
["Trigger for Lor'themar Moment [DNT]"] = {
1235603,
},
["Canalizando o Poder de Akil'zon"] = {
1235609,
},
["[DNT] Broker Glow"] = {
1235612,
},
["Virote de Luz"] = {
1235616,
1238063,
1263697,
},
["Canalizando o Poder de Halazzi"] = {
1235618,
},
["Canalizando o Poder de Jan'alai"] = {
1235619,
},
["Erupção de Singularidade"] = {
1235622,
1235624,
1235631,
},
["Borrasca Selvagem"] = {
1235623,
1235625,
1235635,
1235638,
1235641,
1270809,
1296649,
},
["Olho Preto"] = {
1235630,
1236654,
},
["Cosmetic Boxes [DNT]"] = {
1235637,
1235661,
1236665,
},
["[DNT] 11.2 - Dungeon - Eco Dome Al'dani - Sound Squisher"] = {
1235639,
},
["Lâmina Espinhosa"] = {
1235640,
1235642,
1235865,
1238066,
1238071,
1238076,
1261276,
1261301,
},
["[DNT] [AUTOGEN] Add Decor 1307 To Storage"] = {
1235647,
},
["[DNT] [AUTOGEN] Add Decor 1308 To Storage"] = {
1235648,
},
["[DNT] [AUTOGEN] Add Decor 1309 To Storage"] = {
1235649,
},
["[DNT] [AUTOGEN] Add Decor 1310 To Storage"] = {
1235650,
},
["[DNT] [AUTOGEN] Add Decor 1311 To Storage"] = {
1235651,
},
["[DNT] [AUTOGEN] Add Decor 1312 To Storage"] = {
1235652,
},
["[DNT] [AUTOGEN] Add Decor 1313 To Storage"] = {
1235653,
},
["[DNT] [AUTOGEN] Add Decor 1314 To Storage"] = {
1235654,
},
["[DNT] [AUTOGEN] Add Decor 1315 To Storage"] = {
1235655,
},
["Fanatismo Cego"] = {
1235659,
},
["[DNT] Guide"] = {
1235662,
},
["Alliance Wagon Decoration [DNT]"] = {
1235663,
},
["Soltar Pretzel"] = {
1235671,
1236300,
1240546,
},
["Serving Tutorial - Plate Visual [DNT]"] = {
1235672,
},
["Mundo Quebrado"] = {
1235674,
1236617,
1237080,
1238165,
1238303,
1242647,
1242650,
},
["[DNT] Space Weather"] = {
1235676,
},
["11.2 Delves - Kobolds01 - V04 - Void Bubble: Static, Large (Hufton)"] = {
1235679,
},
["Glória da Caçada Infindável"] = {
1235683,
1235685,
},
["Presença de Domanaar"] = {
1235686,
1235691,
},
["[DNT] Dummy Aura - Pretzel Cooking Table"] = {
1235687,
1240502,
},
["Fadiga de Domanaar"] = {
1235688,
},
["Phase Diving - Tutorial - On Quest Accept - Event"] = {
1235690,
},
["Indumentária: Coleção Emplumada do Arquimago"] = {
1235693,
},
["[DNT] Ccsmetic Fire"] = {
1235695,
},
["Indumentária: Coleção Emplumada do Profeta"] = {
1235696,
},
["Definir Energia como 10%"] = {
1235701,
},
["Carregar Anúncio"] = {
1235709,
},
["Sovar a Massa"] = {
1235710,
},
["Parar de Sovar a Massa"] = {
1235711,
},
["[DNT] [AUTOGEN] Add Decor 1317 To Storage"] = {
1235712,
},
["[DNT] [AUTOGEN] Add Decor 1318 To Storage"] = {
1235713,
},
["[DNT] [AUTOGEN] Add Decor 1319 To Storage"] = {
1235714,
},
["[DNT] [AUTOGEN] Add Decor 1320 To Storage"] = {
1235715,
},
["[DNT] [AUTOGEN] Add Decor 1321 To Storage"] = {
1235716,
},
["[DNT] [AUTOGEN] Add Decor 1322 To Storage"] = {
1235717,
},
["[DNT] [AUTOGEN] Add Decor 1323 To Storage"] = {
1235718,
},
["[DNT] [AUTOGEN] Add Decor 1324 To Storage"] = {
1235719,
},
["[DNT] [AUTOGEN] Add Decor 1325 To Storage"] = {
1235720,
},
["[DNT] [AUTOGEN] Add Decor 1326 To Storage"] = {
1235721,
},
["[DNT] [AUTOGEN] Add Decor 1327 To Storage"] = {
1235723,
},
["[DNT] [AUTOGEN] Add Decor 1328 To Storage"] = {
1235724,
},
["Coletar Divã Acolchoado Elegante"] = {
1235725,
},
["Adding Hops [DNT]"] = {
1235727,
},
["Empanturrado de Luz"] = {
1235729,
},
["Orweyna Stay Awhile Heard [DNT]"] = {
1235732,
},
["Queda do Asteroide"] = {
1235740,
1235742,
},
["Magister Token Turn-In [DNT]"] = {
1235741,
},
["Profusão Verde de Floraluz"] = {
1235751,
1235752,
},
["Blood Knight Token Turn-In [DNT]"] = {
1235753,
},
["Farstrider Token Turn-In [DNT]"] = {
1235754,
},
["Shadow Token Turn-In [DNT]"] = {
1235755,
},
["Tabuleiro Profético do Grande Mestre"] = {
1235756,
},
["Pressão Galáctica"] = {
1235757,
1235760,
1235761,
1235776,
1235813,
},
["[DNT] Loot"] = {
1235758,
1295268,
},
["Tabuleiro Profundo do Grande Mestre"] = {
1235763,
},
["Arcane Bombardment - Ping Bridge Enemy [DNT]"] = {
1235768,
},
["Pilar Etéreo"] = {
1235778,
1235780,
1235821,
1235835,
},
["Adicionar Punhado de Lúpulo"] = {
1235781,
1240494,
},
["Espetáldigo Estilhaçante"] = {
1235783,
1235786,
1235792,
1235795,
},
["Enxertado com Sombra"] = {
1235785,
1250729,
1258365,
1259176,
1264202,
1281835,
1281836,
1281844,
1281848,
1281849,
1281853,
1281885,
1281886,
1281888,
1281889,
1281890,
1281891,
1281896,
1281899,
1281902,
1281903,
1281953,
1281956,
1281958,
1287191,
1287221,
1294504,
1310314,
},
["[DNT]Generic Power Bar Color - Revendreth/Anima"] = {
1235789,
},
["11.2 Delves - Kobolds01 - V04 - Funny Candle: Cancel Aura (Hufton)"] = {
1235791,
},
["[DNT] Defeat Devourers"] = {
1235794,
},
["Fenda de Plasma"] = {
1235798,
},
["Anel de Defesa"] = {
1235799,
},
["Vitalidade Arcana"] = {
1235801,
1235804,
},
["Ariscos"] = {
1235802,
},
["Tabuleiro Régio do Grande Mestre"] = {
1235803,
},
["Tabuleiro Fúmeo do Grande Mestre"] = {
1235806,
},
["Terra Queimada pela Luz"] = {
1235814,
1235828,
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
["Add Load Need [DNT]"] = {
1235824,
},
["Runa de Polimorfia"] = {
1235825,
1235830,
},
["Posição de Defesa"] = {
1235831,
},
["Comandar Esquadrão"] = {
1235843,
1237036,
1237081,
1252613,
1260745,
1261393,
1261395,
},
["Sovar"] = {
1235845,
1240514,
},
["Sovar Massa"] = {
1235846,
1240507,
},
["[DNT] Dummy Aura - Kneading complete"] = {
1235847,
1240506,
},
["Tocha de Filho do Deserto"] = {
1235848,
},
["[DNT] Sleep"] = {
1235850,
1235855,
1319415,
},
["[DNT] SitGround"] = {
1235852,
},
["Adicionar Sal"] = {
1235857,
1240505,
},
["Assar a Massa"] = {
1235860,
1240504,
},
["Acionar Defesa"] = {
1235861,
1236102,
1236104,
1236106,
1236107,
1244474,
1246183,
1246186,
1246188,
1246191,
1246192,
1246193,
1246194,
1246195,
1246196,
1246197,
1246198,
1246199,
1246200,
1246201,
1248298,
1248299,
1248300,
1248301,
1248302,
1251496,
1251521,
1251527,
1272166,
1272167,
1272168,
1272169,
1272170,
1272171,
1272172,
1272173,
1272174,
1272456,
1272457,
1272465,
1272467,
1272469,
1272470,
1272697,
1272738,
1272740,
1272759,
1272760,
1282442,
},
["[DNT] - Destroy Item & remove auras - Pretzel Bag"] = {
1235863,
1240503,
},
["Mexendo a Panela"] = {
1235866,
1235867,
1240525,
1240529,
},
["Parar de Mexer"] = {
1235868,
1240535,
},
["Caos Exalante"] = {
1235872,
1235874,
1235876,
},
["Stacks of Stirs [DNT]"] = {
1235873,
1240524,
},
["Mexer em Sentido Anti-horário"] = {
1235875,
1240526,
},
["[DNT] Dummy Aura - Blue"] = {
1235877,
1240527,
},
["[DNT] Dummy Aura - Red"] = {
1235878,
1240528,
},
["Mexer em Sentido Horário"] = {
1235881,
1240534,
},
["[DNT] Artifact Choice Simulacrum Conversation"] = {
1235933,
},
["Condensed Void Energy [DNT]"] = {
1235942,
},
["[DNT] Lobotomize Followers"] = {
1235947,
},
["Cancel Condensed Void Energy [DNT]"] = {
1235953,
},
["Mage Spellslinger 11.2 Class Set 2pc"] = {
1235959,
},
["Void Lure EAB - For Boss Summon [DNT]"] = {
1235961,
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
["Barricada de Luz"] = {
1235968,
1244096,
},
["Barreira do Caos Vingativa"] = {
1235973,
},
["Cachorro na Cesta"] = {
1235978,
},
["Balanço de Tela (Todos em um raio de 40 m)"] = {
1235979,
},
["[DNT] 11.2 - Dungeon - Eco Dome Al'dani - Dome - Sound Squisher"] = {
1235984,
1329330,
1329371,
1329377,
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
["Acionar Defesas"] = {
1236096,
1236113,
1236114,
1236117,
},
["Encantamento da Maestria Arcana - Arma"] = {
1236097,
},
["Adorno Ilusório - Luz Florescente"] = {
1236098,
1236743,
1291455,
1291459,
},
["Adorno Ilusório - Abraço da Natureza"] = {
1236099,
1236744,
1291464,
1291466,
},
["Adorno Ilusório - Maculado pelo Caos"] = {
1236100,
1236745,
1291460,
1291465,
},
["Raios Carregados"] = {
1236108,
1236109,
1236110,
1241244,
},
["Setas Cauterizantes"] = {
1236115,
1236122,
},
["Raio Cauterizante"] = {
1236116,
},
["Raios Cauterizantes"] = {
1236118,
1241245,
},
["[DNT] - Destroy Item & remove auras - Soup Bag"] = {
1236120,
1236293,
1240531,
1240532,
},
["Cadeia Crítica"] = {
1236123,
1236142,
1236272,
1241246,
},
["Estouro Faiscante"] = {
1236124,
1236144,
1236273,
1236936,
1241251,
},
["Ejeção Anímica"] = {
1236127,
},
["Línguas do Santuário"] = {
1236133,
},
["Light Portal Visual [DNT]"] = {
1236171,
},
["Entregando Semente"] = {
1236180,
},
["Runa de Força Explosiva"] = {
1236192,
1236201,
},
["Brewgarden Cooking Tutorial Ingredient removal - pretzel [DNT]"] = {
1236195,
1240511,
},
["Brewgarden Cooking Tutorial Ingredient removal - soup [DNT]"] = {
1236197,
1240512,
},
["Brewgarden Cooking Tutorial Ingredient removal - brew [DNT]"] = {
1236198,
1240513,
},
["Character Set Up (DNT)"] = {
1236208,
},
["Ride Wagon [DNT]"] = {
1236210,
},
["Voo Galáctico"] = {
1236213,
1236230,
1239538,
1252823,
1260268,
1260355,
},
["Alleria Correventos"] = {
1236216,
1241842,
1279163,
1279170,
1279171,
1282498,
},
["Repulsor Arcano"] = {
1236228,
1236229,
},
["Distorção Temporal Menor"] = {
1236231,
1260277,
},
["Salto Quebra-duna"] = {
1236244,
1236247,
1236251,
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
1236992,
},
["Cutilada Vorpal"] = {
1236256,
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
["Escorregando e Deslizando"] = {
1236274,
},
["Step 3 Cancel Auras for Boss Fight [DNT]"] = {
1236288,
1252660,
},
["Ira da Nevasca"] = {
1236289,
1236323,
},
["Soltar Sopa"] = {
1236301,
},
["Kill Credit - puzzle 1 - solved [DNT]"] = {
1236303,
},
["Indumentária: Vestuário do Contrabandista Grimpagris"] = {
1236309,
},
["Apply RPE Walking (DNT)"] = {
1236321,
},
["Runa de Estase"] = {
1236322,
1236575,
},
["Canalizando o Poder de Nalorakk"] = {
1236325,
},
["Ver Próxima Aventura"] = {
1236329,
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
["[DNT]Frost Cosmetic Missiles"] = {
1236341,
1236344,
},
["Preparando-se para Atacar"] = {
1236342,
},
["Gancho de Detetive do Porto"] = {
1236346,
},
["Bênção de Nalorakk"] = {
1236349,
1236351,
},
["Void Power Shard Released Visuals - COSMETIC"] = {
1236350,
1237242,
},
["Q04a - Distance Tracker (Periodic)/Detector Quest - Area Aura [DNT]"] = {
1236352,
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
1237201,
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
["Renovar Aliado"] = {
1236386,
},
["Proteção de Barreira"] = {
1236388,
1236561,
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
1238285,
},
["Shaman Farseer 11.2 Class Set 4pc"] = {
1236407,
},
["Shaman Stormbringer 11.2 Class Set 2pc"] = {
1236408,
},
["Shaman Stormbringer 11.2 Class Set 4pc"] = {
1236409,
1238156,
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
["Bastão de Cobre Refulgente Rúnico"] = {
1236486,
},
["Bastão de Prata Brilhante Rúnico"] = {
1236487,
},
["Bastão de Tório Ofuscante Rúnico"] = {
1236488,
},
["Varinha do Tecencantos Talassiano"] = {
1236489,
},
["Grande Foco do Magíster"] = {
1236490,
},
["Óleo de Fênix Talassiano"] = {
1236491,
1237006,
1237008,
},
["Óleo da Aurora"] = {
1236492,
1237001,
1237002,
1237014,
1237016,
},
["Gume Encantado do Contrabandista"] = {
1236493,
1237003,
1237004,
1237009,
1237010,
1237012,
1237013,
},
["Sopro Cósmico"] = {
1236497,
1236548,
1251624,
},
["Cidadela de Tempestrião"] = {
1236498,
},
["[DNT] [AUTOGEN] Add Decor 1351 To Storage"] = {
1236500,
},
["[DNT] [AUTOGEN] Add Decor 1352 To Storage"] = {
1236501,
},
["[DNT] [AUTOGEN] Add Decor 1353 To Storage"] = {
1236502,
},
["[DNT] [AUTOGEN] Add Decor 1354 To Storage"] = {
1236503,
},
["[DNT] [AUTOGEN] Add Decor 1355 To Storage"] = {
1236504,
},
["Coletar Mesa de Amendoeira Elegante"] = {
1236505,
},
["Gancho de Detetive do Porto 2"] = {
1236506,
},
["Blood Elf - Hold Scroll [DNT]"] = {
1236507,
},
["Tracking Quest (DNT)"] = {
1236533,
},
["[DNT] Add to Scenario Defense"] = {
1236535,
},
["Detecção de Vileza"] = {
1236550,
1238072,
},
["Envolto em Caos"] = {
1236551,
},
["[DNT] Cosmic Void Warning"] = {
1236552,
},
["Sentidos de Vileza"] = {
1236553,
},
["[DNT] Ping Weak Spot"] = {
1236554,
},
["Dissolução de Entrada do Caos Cósmico + Puf"] = {
1236555,
1247918,
},
["<DNT> Explosion Visual"] = {
1236562,
},
["Pelo Cinzento"] = {
1236564,
},
["Cascos Acelerados"] = {
1236565,
},
["Manter Animação"] = {
1236569,
},
["Baluarte Arcano"] = {
1236572,
1260783,
1293661,
1293677,
},
["Q04a - Area - Rift of Aln - Summon En'liahn [DNT]"] = {
1236577,
},
["[DNT] Phase Diving Interactible"] = {
1236585,
},
["[DNT]Container Spawn Visual"] = {
1236588,
},
["Poção de Rejuvenescimento Básica"] = {
1236590,
},
["Gerar Closet Pequeno 1"] = {
1236595,
1236596,
},
["Restauração Arcana"] = {
1236600,
},
["Generic - Test Mount - Gearglider Player Standing Position"] = {
1236604,
},
["Generic - Test Mount - Kah, Legend of the Deep Player Position"] = {
1236606,
},
["Carregando Livros"] = {
1236611,
},
["Prata e Caos"] = {
1236612,
1236621,
},
["Demonstração de Poder"] = {
1236614,
1236615,
},
["Summon Bruvk (DNT)"] = {
1236619,
1236620,
},
["Minirradar S4qu3"] = {
1236623,
1236625,
},
["Arremessando Abóboras"] = {
1236628,
1236629,
},
["[DNT] Wind Tunnel - Marker 01"] = {
1236630,
},
["[DNT] Wind Tunnel - Marker 02"] = {
1236632,
},
["[DNT] Wind Tunnel - Marker 03"] = {
1236633,
},
["[DNT] Wind Tunnel - Marker 04"] = {
1236634,
},
["[DNT] Wind Tunnel - Marker 05"] = {
1236635,
},
["[DNT] Wind Tunnel - Marker 06"] = {
1236636,
},
["[DNT] Wind Tunnel - Marker 07"] = {
1236637,
},
["[DNT]Telekinetic Toss"] = {
1236639,
},
["Dom de Eluna"] = {
1236644,
1249464,
},
["Relíquia da Libertação"] = {
1236645,
},
["Collector Energy Progress 01"] = {
1236646,
},
["[DNT]Telekinetic Onslaught"] = {
1236649,
1236682,
1236751,
1236752,
1236753,
1236755,
},
["Raízes do Espinho Sangrento"] = {
1236650,
1236658,
1236695,
1236696,
1236717,
1236987,
1237021,
1237330,
1258814,
1259362,
1259364,
1259365,
},
["Indumentária: Vestuário do Contrabandista da Vela Sangrenta"] = {
1236651,
},
["[DNT] Health Tracker Aura"] = {
1236653,
},
["Colapso da Fenda"] = {
1236657,
},
["Enviando para Casa"] = {
1236659,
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
["Horde Wagon Decoration [DNT]"] = {
1236664,
},
["Summon Pumpkin (DNT)"] = {
1236666,
},
["Em Cativeiro"] = {
1236668,
1239676,
},
["Assolação Desenfreada"] = {
1236671,
},
["[DNT]Erupting Torment"] = {
1236674,
},
["Indumentária: Vestuário do Pescador de Água Parada"] = {
1236676,
},
["Push Loot - Sermon Item [DNT]"] = {
1236679,
},
["Push Loot - Guard Schedule Item [DNT]"] = {
1236680,
},
["Push Loot - Scout Report Item [DNT]"] = {
1236683,
},
["Reconstituição Caótica"] = {
1236692,
},
["Dissolução Sombria"] = {
1236693,
1237677,
},
["Sombras Estabilizadas"] = {
1236694,
},
["Peças Estilhaçadas"] = {
1236699,
},
["Tessitura Eterna"] = {
1236703,
1236705,
1236710,
1236910,
},
["Marca do Magíster"] = {
1236707,
1236708,
},
["Rugido de Clamaspinho"] = {
1236709,
1236715,
1236731,
},
["Maestria Arcana"] = {
1236712,
1236721,
1241729,
},
["Fragmento de Singularidade"] = {
1236714,
1236716,
},
["Gerar Closet Pequeno 2"] = {
1236718,
1236719,
},
["Núcleo Potencializado"] = {
1236720,
1266014,
1272071,
},
["Precisão de Jan'alai"] = {
1236724,
1236725,
1241722,
},
["Tenacidade da Alma do Mundo"] = {
1236729,
1236730,
1241727,
},
["[DNT] Material Collection - Orb Follow"] = {
1236732,
1236806,
1236809,
1236810,
},
["Força de Halazzi"] = {
1236733,
1236734,
1241721,
},
["Berço da Alma do Mundo"] = {
1236735,
1236736,
1241724,
1242003,
},
["Égide da Alma do Mundo"] = {
1236737,
1236738,
1241725,
1242032,
1242035,
1261443,
},
["Chamas dos Sin'dorei"] = {
1236739,
1236740,
1241728,
},
["Acuidade dos Ren'dorei"] = {
1236741,
1236742,
1241710,
},
["Pisada Verdejante"] = {
1236746,
1236747,
},
["Paladin Templar 11.2 Class Set 4pc Driver"] = {
1236748,
},
["[DNT] Farstrider Shoots Bow - Missile"] = {
1236756,
1238861,
1238943,
1239059,
},
["[DNT] Glide Suppression"] = {
1236758,
},
["Arcane Bombardment - Ping Boss or Boss Support Enemy [DNT]"] = {
1236762,
},
["[DNT] Hey look free bronze"] = {
1236764,
},
["[DNT] I Have the Power!"] = {
1236765,
},
["[DNT] Summoning Shader"] = {
1236766,
},
["Gêiser Arcano"] = {
1236770,
1236774,
1236778,
1236779,
1236780,
1236782,
},
["Chama Interior"] = {
1236776,
1242745,
1242747,
},
["Nexus Quebradiço"] = {
1236784,
},
["Nexus Infuso de Caos"] = {
1236785,
},
["Erupção da Orbe do Caos"] = {
1236788,
},
["Espionar"] = {
1236789,
1236790,
1236791,
1236793,
1236794,
1236795,
},
["Agindo Discretamente"] = {
1236796,
1236797,
1236798,
},
["Fúria do Caos"] = {
1236802,
1236953,
},
["Poder dos Domanaar"] = {
1236804,
},
["Engenhosidade dos Domanaar"] = {
1236805,
},
["Benesse da Dríade"] = {
1236807,
1236851,
1236853,
1252024,
},
["Absorver Poder"] = {
1236811,
},
["[DNT] Gain Power"] = {
1236812,
},
["Cover Credit [DNT]"] = {
1236820,
1237130,
},
["Núcleo Energizado"] = {
1236824,
},
["Indumentária: Induto de Navegação da Frota Dourada"] = {
1236826,
},
["Preparando-se para Pular"] = {
1236829,
},
["[DNT] Preparing to Jump"] = {
1236832,
},
["Núcleo Exaurido"] = {
1236835,
1237766,
1259146,
1259147,
},
["Cartão de Memória do Dispositivo de Informações Seguras Confiável"] = {
1236836,
},
["Golpe Treinado"] = {
1236849,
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
["[Do not use][DNT]Become Tank"] = {
1236876,
},
["[Do not use]Arcane Armor"] = {
1236882,
},
["Acariciando...?"] = {
1236883,
},
["Runa Vantus: Manaforja Ômega"] = {
1236886,
1236887,
1236888,
1236889,
1236890,
1236891,
1236908,
},
["Runa Vantus: Sentinela do Plexo"] = {
1236892,
1236900,
},
["Runa Vantus: Fian'dhar"] = {
1236893,
1236901,
},
["Runa Vantus: Atalmas Naazindhri"] = {
1236894,
1236902,
},
["Runa Vantus: Tece-forja Araz"] = {
1236895,
1236903,
},
["Runa Vantus: Os Caça-almas"] = {
1236896,
1236904,
},
["Runa Vantus: Fractillus"] = {
1236897,
1236905,
},
["Runa Vantus: Rei do Nexus Salhadaar"] = {
1236898,
1236906,
},
["Runa Vantus: Dimensius, que Tudo Devora"] = {
1236899,
1236907,
},
["Stormwind Prompt (DNT)"] = {
1236911,
1236912,
1277530,
1277532,
},
["Apply RPE (DNT)"] = {
1236914,
},
["Legion Remix"] = {
1236916,
},
["Orgrimmar Prompt (DNT)"] = {
1236918,
1236920,
},
["RPE Generic Return Text (DNT)"] = {
1236919,
},
["Dragonflight Prompt (DNT)"] = {
1236923,
1236924,
1236926,
1236927,
1236928,
},
["Ateando Fogo nos Mortos"] = {
1236934,
},
["Sobrecarga Crítica"] = {
1236935,
1236940,
},
["<DNT> Ping Ultradon"] = {
1236946,
},
["<DNT> Damage Self"] = {
1236947,
},
["<DNT> Kill Credit"] = {
1236948,
1242269,
1244945,
},
["Start Private Convo [DNT]"] = {
1236950,
},
["Poder absorvido"] = {
1236951,
},
["Esquife"] = {
1236952,
},
["Cusparada Devorante"] = {
1236958,
1236959,
},
["[DNT]Statue Collision"] = {
1236960,
},
["[DNT] Emote Replacement - Duck"] = {
1236963,
},
["Centelha Vibrante"] = {
1236974,
1236983,
},
["Aljava Pestilenta"] = {
1236975,
1236976,
1264291,
},
["[DNT]Anti-Exploit Area Trigger"] = {
1236977,
1241143,
},
["[DNT] Test Sound Void Channel Beam"] = {
1236980,
},
["Filhote de Falcostruz"] = {
1236986,
},
["Luar Crescente"] = {
1236989,
},
["Impregnação de Luar"] = {
1236990,
},
["Alma Potencializada"] = {
1236996,
},
["Crystal [DNT]"] = {
1236999,
},
["Onda de Energia"] = {
1237011,
},
["Proteção da Aurora"] = {
1237015,
1237017,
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
["[DNT] Test Sound Void Channel Omni"] = {
1237026,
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
["Ferroada de Espreitador do Caos"] = {
1237035,
1237038,
1237040,
1238180,
1258403,
1271226,
},
["[DNT] Test Sound Void Bolt Large"] = {
1237037,
},
["[DNT] Test Sound Void Bolt Medium"] = {
1237042,
},
["[DNT] Test Sound Void Bolt Small"] = {
1237043,
},
["Infusão de Violência"] = {
1237044,
1239595,
1239597,
},
["Comando dos Domanaar"] = {
1237050,
1237053,
1237070,
},
["Kneel (DNT)"] = {
1237057,
},
["Fall to Void [DNT]"] = {
1237066,
},
["Reduzindo"] = {
1237069,
},
["Frenesi Floralouco"] = {
1237073,
1237075,
1263420,
},
["Batida Voraz"] = {
1237079,
1331742,
},
["Potencialização Etérea"] = {
1237082,
1237142,
1237202,
1237208,
1245763,
1251149,
},
["Repulsão de Proteção"] = {
1237085,
},
["Carregar Arma de Lumineira"] = {
1237087,
1263750,
},
["Surto de Olhar Nulo"] = {
1237088,
1237226,
},
["Olhar Sedento de Sangue"] = {
1237090,
1237091,
1237092,
1253410,
1253418,
1257310,
1317906,
},
["Ladrinas Esmagadoras"] = {
1237093,
},
["Energia Fásica"] = {
1237094,
1237095,
1237096,
1238017,
},
["Consumição da Alma do Mundo"] = {
1237102,
1237111,
},
["[DNT] Ping Roots"] = {
1237112,
},
["Detonação Liberada"] = {
1237113,
},
["[DNT] Ping Followers - Chat"] = {
1237115,
},
["Casting (DNT)"] = {
1237118,
},
["[DNT] Don't run! Walk! Slowly!"] = {
1237121,
},
["Teleporte: Ecodomo Al'dani"] = {
1237124,
},
["Ídolo de Urso"] = {
1237132,
1237133,
},
["[DNT] Ping Nearby Summon"] = {
1237136,
},
["Sobrecarga Vorpal"] = {
1237137,
1237140,
},
["Pegando Núcleo"] = {
1237139,
},
["[DNT] Ping Followers - Photo Spot"] = {
1237141,
},
["[DNT] Match Leader's Facing"] = {
1237143,
},
["Definir Mapa da Pedra-chave: Ecodomo Al'dani"] = {
1237145,
},
["Poça de Radiação"] = {
1237146,
1237160,
},
["Sifonando Caos"] = {
1237153,
},
["O Preço do Caos"] = {
1237157,
1263342,
},
["Estouro do Fanatismo"] = {
1237158,
},
["Simulacro da Fenda"] = {
1237163,
1237192,
1237194,
1237206,
1237214,
1261016,
1261017,
1261342,
1261343,
1261344,
},
["Incisar"] = {
1237166,
1237167,
1237267,
},
["[DNT] Scoreboard - Points - Token Used"] = {
1237169,
},
["Ativar Ídolo de Urso"] = {
1237170,
},
["Destinos Estilhaçados"] = {
1237186,
},
["Sede Opressora"] = {
1237193,
},
["Superfloração"] = {
1237197,
1237200,
1237207,
1237210,
1265301,
1265302,
},
["[DNT] Dummy Aura - Table Interact complete"] = {
1237209,
1240501,
},
["Q04a - En'liahn Image Visibility Area Trigger [DNT]"] = {
1237213,
},
["Caminho do Ecodomo"] = {
1237215,
},
["Cogumelo da Lentidão"] = {
1237219,
},
["Tempestade de Areia Cortante"] = {
1237220,
1237224,
},
["[DNT] Ain't No Rest..."] = {
1237222,
},
["Restauração de Rio"] = {
1237225,
},
["[DNT] Cast Random Aura"] = {
1237228,
},
["[dnt] Eth Barrel applies extra action aura"] = {
1237230,
},
["Cogumelo Cintilante"] = {
1237231,
},
["Used Skyward Ascent (DNT)"] = {
1237234,
},
["Cogumelo do Encolhimento"] = {
1237237,
},
["Inspiração Dracônica"] = {
1237241,
},
["Cuspe Decrepitante"] = {
1237245,
},
["Força Torrencial"] = {
1237246,
},
["Vidência Intermundana"] = {
1237247,
},
["Bombardeio Caótico"] = {
1237253,
1254853,
1254854,
1254858,
1255176,
1299891,
},
["Arremesso Incapacitante"] = {
1237256,
},
["Poça Decrepitante"] = {
1237257,
1237258,
},
["Potencializar Área"] = {
1237259,
},
["Retirada Desprendida"] = {
1237261,
1237288,
},
["Totem Torrencial"] = {
1237262,
},
["Cancel Aura - Tutorial Pretzel Deposit [DNT]"] = {
1237264,
1240549,
},
["Cancel Aura - Tutorial Soup Deposit [DNT]"] = {
1237265,
1240550,
},
["Cancel Aura - Tutorial Brew Deposit [DNT]"] = {
1237266,
1240551,
},
["Ciclo Temporal"] = {
1237269,
},
["Urdidura do Covil"] = {
1237272,
1237285,
1237286,
1237307,
1237309,
1237310,
1237339,
1237903,
},
["Used Skyward Ascent For Real  (DNT)"] = {
1237290,
},
["Used Surge Forward  (DNT)"] = {
1237292,
},
["Emprestar Poder"] = {
1237293,
1237294,
1237298,
1237299,
},
["Estouro Gama"] = {
1237318,
1237319,
1237320,
1237321,
1237325,
1248337,
},
["Equip Glaive Conditioned [DNT]"] = {
1237326,
},
["Equip Glaive [DNT]"] = {
1237327,
},
["[DNT] Test Sound Holy Retribution Bolt Stereo"] = {
1237329,
},
["Acrescentar Afixo de Pedra-chave: Areias do Tempo"] = {
1237331,
},
["<DNT> Stun Ultradon"] = {
1237332,
},
["[DNT] Test Sound Holy Retribution Bolt"] = {
1237333,
1237341,
1237343,
},
["<DNT> Summon Wound 2"] = {
1237334,
},
["<DNT> Summon Wound"] = {
1237335,
1237336,
1237337,
},
["Mount Up (DNTT)"] = {
1237338,
},
["<DNT> Ride Vehicle"] = {
1237340,
},
["Haranir - Raça Aliada"] = {
1237342,
},
["Fingir de Morto Permanente (Floraluz, Lince)"] = {
1237346,
},
["[DNT] Test Sound Holy Retribution Channel Omni"] = {
1237349,
},
["Q05 - Ritual of Severing - Summon Vehicle [DNT]"] = {
1237350,
},
["Q05 - Ritual of Severing - Kill Credit + Maintain Auras + Summons [DNT]"] = {
1237351,
},
["<DNT> Clean Up All Weak Spots"] = {
1237353,
},
["Fingir de Morto Permanente (Floraluz, Falcodraco)"] = {
1237354,
},
["[DNT] Test Sound Holy Retribution Nova Heavy"] = {
1237356,
},
["CONVERSATION 03 - ON SENTRY DEATH"] = {
1237357,
},
["<DNT> Personal Phase for Ballista (LQM)"] = {
1237365,
},
["Cancel - Haranir - Allied Race"] = {
1237366,
},
["Monitorar"] = {
1237368,
1245208,
1249168,
1261696,
1267035,
1289420,
1293346,
1293450,
},
["Gerar Cogumelos"] = {
1237371,
},
["Raposinha K'areshi - Alaranjada"] = {
1237372,
},
["Alliance Turn In Visual [DNT]"] = {
1237373,
},
["Tangle Cosmetic Despawn [DNT]"] = {
1237374,
},
["Caudespinho Viridiano"] = {
1237377,
},
["Horde Turn In Visual [DNT]"] = {
1237378,
},
["Caudespinho Bom de Briga"] = {
1237379,
},
["Saraivada do Constructo Arcano"] = {
1237381,
1237598,
1237600,
},
["[DNT] Exit - Countdown Timer"] = {
1237382,
1247298,
1251340,
1251341,
1276975,
1276976,
1292059,
},
["<DNT> Summon Nalorakk"] = {
1237387,
},
["[DNT] Summon Angry Voidwalker"] = {
1237389,
},
["<DNT> Summon Ultradon"] = {
1237391,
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
["Túnica de Couro do Contrabandista"] = {
1237499,
},
["Pisantes de Couro do Contrabandista"] = {
1237500,
},
["Luvas Reforçadas do Contrabandista"] = {
1237501,
},
["Capuz Reforçado do Contrabandista"] = {
1237502,
},
["Calças Reforçadas do Contrabandista"] = {
1237503,
},
["Guarda-ombros Reforçados do Contrabandista"] = {
1237504,
},
["Amarra Reforçada do Contrabandista"] = {
1237505,
},
["Munhequeiras de Couro do Contrabandista"] = {
1237506,
},
["Casaca do Agente de Luaprata"] = {
1237507,
},
["Calçados do Agente de Luaprata"] = {
1237508,
},
["Mitenes do Agente de Luaprata"] = {
1237509,
},
["Carapuça do Agente de Luaprata"] = {
1237510,
},
["Perneiras do Agente de Luaprata"] = {
1237511,
},
["Dragonas do Agente de Luaprata"] = {
1237512,
},
["Cinto de Utilidades do Agente de Luaprata"] = {
1237513,
},
["Defletores do Agente de Luaprata"] = {
1237514,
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
["Botas em Escamas do Batedor"] = {
1237529,
},
["Manoplas Polidas do Batedor"] = {
1237530,
},
["Morrião Polido do Batedor"] = {
1237531,
},
["Guarda-pernas Polidos do Batedor"] = {
1237532,
},
["Espaldares Polidos do Batedor"] = {
1237533,
},
["Mantelete Polido do Batedor"] = {
1237534,
},
["Braçadeiras em Escamas do Batedor"] = {
1237535,
},
["Colete de Patrulha do Andarilho"] = {
1237536,
},
["Garras de Navalha do Andarilho"] = {
1237537,
},
["Garras Afiadas do Andarilho"] = {
1237538,
},
["Semblante Inabalável do Andarilho"] = {
1237539,
},
["Falda Reforçada do Andarilho"] = {
1237540,
},
["Plumas Brilhantes do Andarilho"] = {
1237541,
},
["Cinto de Troféu do Andarilho"] = {
1237542,
},
["Braçadeiras de Placa do Andarilho"] = {
1237543,
},
["Kit de Armadura do Caçador da Floresta"] = {
1237544,
},
["Kit de Armadura do Cavaleiro Sangrento"] = {
1237545,
},
["Kit de Armadura do Batedor Talassiano"] = {
1237546,
},
["Tambores Tocados pelo Caos"] = {
1237547,
1243972,
},
["Casquete do Químico"] = {
1237548,
},
["Chapéu do Alquimista Sin'dorei"] = {
1237549,
},
["Chapéu de Mistura do Alquimista Talassiano"] = {
1237550,
},
["Avental do Aprendiz de Ferreiro"] = {
1237551,
},
["Murça do Mestre Forjador Sin'dorei"] = {
1237552,
},
["Paramentos do Dobraferro Talassiano"] = {
1237553,
},
["Protetores de Mão do Faz-tudo"] = {
1237554,
},
["Luvas do Engenheiro Sin'dorei"] = {
1237555,
},
["Manoplas do Mestre Sucateiro Talassiano"] = {
1237556,
},
["Algibeira do Botanista de Canto Eterno"] = {
1237557,
},
["Mochila do Herborista Sin'dorei"] = {
1237558,
},
["Berço do Herbacista Talassiano"] = {
1237559,
},
["Avental do Aprendiz de Joalheiro"] = {
1237560,
},
["Murça do Joalheiro Sin'dorei"] = {
1237561,
},
["Grande Murça do Moldagemas Talassiano"] = {
1237562,
},
["Murça do Courista"] = {
1237563,
},
["Guarda-pó do Moldapeles Sin'dorei"] = {
1237564,
},
["Paramentos do Moldacouro Talassiano"] = {
1237565,
},
["Mochila do Esfolador"] = {
1237566,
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
["Pelego Tecido em Escamas"] = {
1237572,
},
["Pelego Tecido em Escamas Imbuído"] = {
1237573,
},
["Elo de Armadura Sin'dorei"] = {
1237574,
},
["Invólucro de Arma de Luaprata"] = {
1237575,
},
["Patuá de Pango Abençoado"] = {
1237577,
1244243,
1259060,
},
["Vínculo de Esporos Primevos"] = {
1237578,
1244276,
1259124,
1259127,
},
["Elo Devorador"] = {
1237579,
1244238,
1259213,
1259216,
1259229,
},
["Proteção de Shul'ka"] = {
1237583,
1237587,
},
["Vitória Etérea"] = {
1237584,
1237613,
},
["<DNT> Stun Cover Spell"] = {
1237585,
},
["Véu do Caos"] = {
1237586,
1237588,
1237594,
1237595,
},
["[DNT] Ping Nearby Monster"] = {
1237590,
},
["Q05 - Summon Coalesced Spirit 000 [DNT]"] = {
1237596,
},
["Test Missiles"] = {
1237597,
},
["Template - Character Data Elements (DNT)"] = {
1237604,
},
["Realidade Atada"] = {
1237610,
1237620,
},
["Proteção da Paliçada"] = {
1237611,
},
["Q05 - Summon Rift Shade 000 [DNT]"] = {
1237612,
},
["Marca da Capitã-patrulheira"] = {
1237614,
1237623,
1237625,
1259856,
1259861,
1259863,
1260010,
1260100,
},
["Caos Transbordante"] = {
1237615,
},
["[DNT] Ping Weak Spot Demon Creator"] = {
1237616,
},
["Q05 - Summon Decaying Essence 000 [DNT]"] = {
1237617,
},
["Q05 - Summon Ectoplasmic Ooze 000 [DNT]"] = {
1237619,
},
["Carvão de Jan'alai"] = {
1237621,
1239454,
1239455,
1255269,
},
["Q05 - Summon Ectoplasmic Ooze 001 [DNT]"] = {
1237622,
},
["Q05 - Ritual of Severing completed - Kill Credit with Label to Player Only [DNT]"] = {
1237626,
},
["Loombeast Walk anim replacement [DNT]"] = {
1237630,
},
["Sabre-da-noite Enluarado"] = {
1237631,
},
["<DNT> Shrink"] = {
1237633,
},
["Q05 - Summon Coalesced Spirit 001 [DNT]"] = {
1237637,
},
["Q05 - Summon Decaying Essence 001 [DNT]"] = {
1237641,
},
["Q05 - Summon Ectoplasmic Ooze 002 [DNT]"] = {
1237644,
},
["Q05 - Summon Rift Shade 001 [DNT]"] = {
1237646,
},
["Q05 - Summon Coalesced Spirit 002 [DNT]"] = {
1237648,
},
["Q05 - Summon Ectoplasmic Ooze 003 [DNT]"] = {
1237649,
},
["Q05 - Summon Ectoplasmic Ooze 004 [DNT]"] = {
1237650,
},
["Q05 - Summon Ectoplasmic Ooze 005 [DNT]"] = {
1237651,
},
["Q05 - Summon Decaying Essence 002 [DNT]"] = {
1237653,
},
["Q05 - Summon Rift Shade 002 [DNT]"] = {
1237655,
},
["Q05 - Summon En'liahn [DNT]"] = {
1237658,
},
["Teleportar para a Nascente da Sombra"] = {
1237675,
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
["Start Conversation - Truth Response [DNT]"] = {
1237685,
},
["Start Conversation - Lie Response [DNT]"] = {
1237686,
},
["Collect [DNT] Small String of Schmancy Goblin Lights - DO NOT USE - duplicate"] = {
1237692,
},
["Coletar Relógio de Sol de Luaprata"] = {
1237693,
},
["Ejeção de Massa"] = {
1237694,
},
["Nova de Poeira Estelar"] = {
1237695,
},
["Campo de Destroços"] = {
1237696,
},
["Ira Entrópica"] = {
1237697,
1237698,
1237699,
1237700,
},
["Crinabruta de Marfim"] = {
1237703,
},
["[DNT] Put on a raincloak (random color)"] = {
1237709,
},
["Cruzada Degenerada"] = {
1237711,
1242247,
1257606,
},
["11.2 Delves - Ethereals01 - V03 - Energy Pipe: Explosion (Hufton)"] = {
1237714,
},
["[DNT] Test Sound Holy Retribution Channel Beam"] = {
1237715,
},
["Ricochete Platilacerante"] = {
1237716,
1237727,
1237729,
1241148,
1259864,
1259866,
1259867,
1259869,
1259998,
},
["[DNT] HUB - SPAWN TEST"] = {
1237717,
},
["Mana Sobrecarregado"] = {
1237718,
},
["[PH] Pitlord AoE"] = {
1237722,
},
["Trabalho em Equipe!"] = {
1237723,
},
["[PH] Pitlord Finisher"] = {
1237724,
},
["CONVERSATION 07 - ON SENTRY APPROACH - Rommath Spawn"] = {
1237732,
},
["Alma de Velaryn"] = {
1237735,
1237743,
1237750,
},
["Penitência da Paliçada"] = {
1237736,
},
["Rupturas Nulas"] = {
1237737,
},
["Emergir da Espiral Etérea"] = {
1237738,
},
["Consumido por Mana"] = {
1237739,
1237740,
1237753,
1238243,
},
["Ecos de Shattrath"] = {
1237741,
1237744,
},
["[DNT] Soul Stacking"] = {
1237742,
},
["Torreta de Cerco"] = {
1237746,
},
["Alma de Adarus"] = {
1237754,
1237765,
1237767,
},
["Alma de Ilyssa"] = {
1237756,
1237758,
1237760,
},
["[DNT] Spawn 8 mythic Unbound Soul"] = {
1237757,
},
["Evocando Caoticamente"] = {
1237761,
},
["<DNT> Ping Bosses on Quest Accept"] = {
1237768,
},
["Invocação Ecoante"] = {
1237769,
1237770,
1238867,
},
["[DNT] Spawn Rifts"] = {
1237771,
},
["Tensionamento Forte"] = {
1237772,
},
["Frenesi do Lince"] = {
1237774,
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
["[DNT] Test Sound Holy Retribution State Large Stereo"] = {
1237806,
},
["[DNT] Spawn 4 Unbound Soul"] = {
1237807,
},
["CONVERSATION 08 - GUARDS ARRIVE"] = {
1237808,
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
["[DNT] Test Sound Holy Retribution State Large"] = {
1237813,
},
["[DNT] Test Sound Holy Retribution State Medium"] = {
1237814,
},
["CONVERSATION 09 - BOSS 2: ERASIUS SUNLASH"] = {
1237815,
},
["[DNT] Test Sound Holy Retribution State Small"] = {
1237816,
},
["[DNT] Draenei Home Portal"] = {
1237818,
},
["Shield Strength [DNT]"] = {
1237839,
},
["[DNT] Ping Nearby Cave Draenei"] = {
1237840,
1239602,
},
["Drenar Escudo"] = {
1237842,
1251306,
1254246,
},
["A Fome"] = {
1237847,
},
["Tenho que Me Certificar"] = {
1237851,
},
["Exibir Cinosura"] = {
1237852,
},
["Golpe Rupterra"] = {
1237855,
1237856,
},
["Abraço de Alma Estilhaçada"] = {
1237859,
},
["CONVERSATION 13: BOSS 4 - DEGENTRIUS - ON DEATH"] = {
1237867,
},
["[Do not use]Precast missile from tubes"] = {
1237870,
},
["Cosmetic - Arcane Teleport"] = {
1237871,
},
["[Do not use]Precast missile"] = {
1237872,
1240059,
},
["[DNT] Override Name: Tul'amar, Thrice-Exiled"] = {
1237873,
},
["NPE Mode Completed (DNT)"] = {
1237876,
},
["Sobrecarga Remota"] = {
1237881,
},
["[DNT] Phased Enraged Lapbug"] = {
1237883,
},
["Entocando-se..."] = {
1237884,
},
["Floração de Espinhos"] = {
1237885,
1238467,
1238474,
},
["[DNT] Phased Creatures"] = {
1237890,
1237892,
},
["Rugido Rompe-véu"] = {
1237893,
1238078,
1238079,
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
["Carregar Caixote Amani"] = {
1237908,
},
["Lançamento Reverso de Imagem Espelhada Evocada"] = {
1237909,
},
["Atrás das Linhas Inimigas"] = {
1237913,
1237915,
1237916,
},
["Send Event and Private Conversation, conditioned [DNT]"] = {
1237917,
},
["[DNT] Timewalker's Might"] = {
1237921,
},
["[DNT] Add Need + Advert - Remove Weather Equipment"] = {
1237923,
},
["[DNT] Remove Weather Equipment"] = {
1237924,
},
["[DNT] Cancel \"Cosmetic Aura - Weather-Dependent\" auras"] = {
1237925,
},
["Disable DR Tracker"] = {
1237926,
},
["[DNT] Phased Souls"] = {
1237927,
},
["[DNT] Phase Flier Cosmetic"] = {
1237928,
},
["[DNT] Remix Intro Alt Skip"] = {
1237930,
},
["Brann-morfador Etéreo"] = {
1237944,
1237975,
1237983,
1237984,
1240273,
},
["Fantasia de Brann Barbabronze"] = {
1237945,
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
["Isca de Caranguejo de Raizilândia"] = {
1237963,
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
["Carga de Ritmo"] = {
1237978,
},
["Gerar Flores"] = {
1237981,
},
["Brann-morfado"] = {
1237986,
},
["Névoa Mística"] = {
1237990,
1238023,
1238029,
1284993,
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
["Ethereal Control Zone 01 Visual [DNT]"] = {
1238001,
1319510,
},
["Collect [DNT] Silvermoon Round Interior Pillar - DO NOT USE - duplicate"] = {
1238004,
},
["Ethereal Control Zone 02 Visual [DNT]"] = {
1238005,
},
["Ethereal Control Zone 03 Visual [DNT]"] = {
1238006,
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
["Q05 - Ritual of Severing Vehicle - Shul'ka Warding 03 - Ward VFX [DNT]"] = {
1238012,
},
["Calcinação da Magilâmina"] = {
1238015,
1238016,
},
["Summon Portal [DNT]"] = {
1238018,
1247186,
},
["[DNT] 11.2 - Karesh - Tazavesh - Dome - Sound Squisher"] = {
1238021,
},
["Loucura Fissural"] = {
1238024,
1245007,
1264756,
1264757,
1264780,
1264782,
1264975,
1268901,
1268905,
1268994,
1268995,
1275637,
},
["Com a Mão na Botija"] = {
1238027,
},
["Volte pra briga!"] = {
1238028,
},
["Aguente firme!"] = {
1238034,
},
["Não vou... conseguir..."] = {
1238035,
},
["Isso aqui levanta mais que sopa de avó."] = {
1238036,
},
["[DNT] Snack"] = {
1238037,
},
["Ei! Te cuida."] = {
1238038,
},
["Faça alguma coisa!"] = {
1238040,
},
["Golpe Ionizador"] = {
1238042,
},
["Dádiva de Aln"] = {
1238045,
},
["Essa foi rente demais pro meu gosto!"] = {
1238046,
},
["Hora de sentar o relho!"] = {
1238048,
},
["O velho Brann tá contigo!"] = {
1238049,
},
["Cosmetic - Submerged/Emerge"] = {
1238051,
},
["Ira da Matriarca"] = {
1238053,
1287244,
1287248,
1298367,
1298369,
1301120,
1301122,
1302337,
1302338,
1302339,
1302340,
1302364,
1302365,
1302366,
1302367,
1302368,
1307505,
1307510,
1307537,
1311037,
1318608,
},
["Pick Event [DNT]"] = {
1238054,
},
["Vigia Distraído"] = {
1238055,
},
["Ritual do Decepamento"] = {
1238056,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_Workbench02.m2"] = {
1238059,
},
["Espinhos de Esporos"] = {
1238084,
1238085,
},
["Q1 Indicator [DNT]"] = {
1238086,
},
["Q2 Indicator [DNT]"] = {
1238087,
},
["Q01 - See En'liahn's Rift Madness Aura [DNT]"] = {
1238093,
},
["Convocatório"] = {
1238101,
},
["Armadilheiro"] = {
1238102,
},
["Rico"] = {
1238103,
},
["Jogar Objeto"] = {
1238113,
},
["Tempestades Despertantes"] = {
1238133,
},
["[DNT] Affix Placard"] = {
1238136,
},
["Bobina de Energia"] = {
1238137,
},
["Push Loot Arcane Transfer Staff (DNT)"] = {
1238138,
},
["Polinização de Floraluz"] = {
1238158,
},
["Coletar Cabeça da Prolemadre"] = {
1238162,
},
["Piromaestria"] = {
1238171,
1238187,
},
["Surto de Pólen"] = {
1238173,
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
1247416,
1247417,
1270338,
1270345,
1270397,
1289955,
1290050,
1290051,
1290067,
1290068,
1290072,
1290074,
1290076,
1290603,
1291704,
1292237,
1292240,
1292241,
},
["[DNT] Teleport to Freehold"] = {
1238188,
1238191,
},
["Terra Perfurante"] = {
1238189,
1238231,
},
["Florescer Desvairado"] = {
1238190,
1238200,
1238203,
1255420,
},
["[DNT] Cancel Aura - Need/Advert - Weather Equip Removal"] = {
1238208,
},
["[DNT] Cancel Need/Advert aura on removal (timed)"] = {
1238209,
},
["PH"] = {
1238211,
1238212,
},
["O Imersor Interior"] = {
1238213,
},
["Carregando Barris de Arcandor"] = {
1238227,
},
["Disparo de Semente"] = {
1238232,
},
["Amarrada"] = {
1238239,
},
["Amaldiçoante"] = {
1238241,
},
["Summon Guardians [DNT]"] = {
1238245,
},
["Evocar Zul'jarra"] = {
1238246,
},
["Encounter Done (DNT)"] = {
1238253,
},
["A Nascente da Aurora"] = {
1238254,
1242592,
},
["Espírito Rodopiante"] = {
1238255,
1320845,
},
["Eco de Xal'atath, a Lâmina do Império Negro"] = {
1238260,
},
["Salto de Garrespinho"] = {
1238261,
1238262,
1238263,
1269123,
1269126,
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
["Arma Entalhada com Runas"] = {
1238281,
1238673,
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
["Finalização Rápida"] = {
1238286,
},
["Carregar Aquário Vazio"] = {
1238288,
1249993,
},
["Intento Mortal"] = {
1238295,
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
["[DNT] [AUTOGEN] Add Decor 1696 To Storage"] = {
1238344,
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
["Fúria Barrilante"] = {
1238362,
},
["Coletar Quadro \"Formas nas Nuvens\""] = {
1238364,
},
["[DNT] Cosmetic - Use (flying compat)"] = {
1238365,
},
["Feixes de Gorjaluz"] = {
1238368,
1238463,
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
["[DNT] Put on a raincloak (neighborhood watch)"] = {
1238383,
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
["Mergulho da Navalha"] = {
1238439,
1238440,
},
["[DNT] Channel: Infuse Area With Void"] = {
1238441,
},
["[DNT] Hydra Head 1 Cosmetic Channel"] = {
1238452,
},
["How to Train Your Protegee Path Decision - 1 (Farstrider) (DNT)"] = {
1238455,
},
["How to Train Your Protegee Path Decision - 2 (Blood Knight) (DNT)"] = {
1238456,
},
["How to Train Your Protegee Path Decision - 3 (Magister) (DNT)"] = {
1238457,
},
["[DNT] Hydra Head 2 Cosmetic Channel"] = {
1238458,
},
["11.2 Delves - Ethereals - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
1238459,
},
["Tether Pull Trigger [DNT]"] = {
1238460,
1245954,
},
["[DNT] Hydra Head 3 Cosmetic Channel"] = {
1238461,
},
["Ataques Lanhados"] = {
1238462,
},
["Grau Mundial Heroico"] = {
1238465,
1238841,
1238853,
1238860,
1238870,
1241193,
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
["Momento de Desejo"] = {
1238488,
1238495,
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
["Proteção Entretecida"] = {
1238502,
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
["Inoculando Pó-de-aln"] = {
1238538,
1239029,
1285991,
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
["Escudo Espinhento"] = {
1238581,
1238588,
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
["Projéteis de Semente"] = {
1238626,
1238630,
1238638,
1238642,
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
["Em Guarda"] = {
1238644,
1238656,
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
["Forma Coalescida"] = {
1238672,
},
["Generic - Root Self: 30 seconds (Hufton)"] = {
1238674,
},
["Predador Subterrâneo"] = {
1238677,
},
["Vontade de Atagelo"] = {
1238680,
},
["Banquete da Penúria"] = {
1238687,
1238725,
1249737,
},
["Estilhaços de Vitrocaos"] = {
1238693,
},
["Caminhada com a Raiz: Retorno"] = {
1238695,
},
["Barreira de Vitrocaos"] = {
1238697,
},
["Cultivo Invasivo"] = {
1238698,
},
["Relato de Leona sobre Adarus a Vernaa"] = {
1238707,
},
["Inquisidor Épico"] = {
1238717,
},
["Inquisidor Raro"] = {
1238718,
},
["Inquisidor Lendário"] = {
1238722,
},
["Encaixe Épico"] = {
1238723,
},
["Inquisidor Comum"] = {
1238724,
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
["Cutilada de Essência"] = {
1238737,
},
["[DNT] Vote To Abandon Stun Visual - LSH"] = {
1238738,
},
["Molda-almas"] = {
1238739,
},
["Dança Etérea"] = {
1238741,
1238745,
1238748,
},
["Cortar Tornozelo"] = {
1238744,
},
["[DNT] Cosmetic Rutaani Holy Missile"] = {
1238746,
},
["Perfuração no Rim"] = {
1238747,
},
["Facada no Fígado"] = {
1238749,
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
["Efígie da Inanição"] = {
1238760,
},
["Descarga de Drenagem"] = {
1238761,
1238762,
1238763,
},
["Lança Quebraterra"] = {
1238779,
1238780,
1238781,
1238782,
},
["[DNT] Ping Sheep"] = {
1238783,
},
["11.2 Delves - Ethereals - AI Behavior: Levitate (Hufton)"] = {
1238786,
},
["Caldeirão dos Ecos"] = {
1238789,
},
["Imersões Sobrecarregadas"] = {
1238795,
},
["Lendas Perdidas - Concluir"] = {
1238797,
},
["[DNT] Cosmetic Rutaani Holy Missile Area Units"] = {
1238800,
},
["[DNT] Cosmetic Rutaani Missile Area Lashers Only"] = {
1238802,
},
["[DNT] Sound - Sound Bus Override - Open World Player Sound Reduction"] = {
1238806,
},
["[DNT] Cosmetic Rutaani Use With Channel Hands Aura"] = {
1238808,
},
["Óculo Demoníaco"] = {
1238810,
1269643,
},
["[DNT] Ping Sheep Dog"] = {
1238812,
},
["Latido!"] = {
1238814,
1241247,
},
["Tipo de Inimigo e Controle Coletivo"] = {
1238815,
},
["[DNT] Azerite Shader"] = {
1238822,
},
["Falcodrago Espectral Veloz"] = {
1238827,
},
["Barragem de Ecos"] = {
1238834,
1238838,
1238844,
1238869,
1238872,
1238906,
},
["[DNT] Transparent VFX Ghostly Cosmetic"] = {
1238839,
},
["Golpe Estilhaçado"] = {
1238840,
},
["Hino da Despedida"] = {
1238846,
1238848,
},
["DNT 11.1.5 Repeatable Event - Dastardly Duos - FIXUP  Reset Stats and Scores"] = {
1238850,
},
["Maestria: Monstro Interior"] = {
1238855,
},
["Grau Mundial Normal"] = {
1238856,
1238862,
1305100,
},
["Raízes Frenéticas"] = {
1238857,
},
["[DNT] Cosmetic Saptor Jump Charge"] = {
1238863,
},
["Tormenta Ecoante"] = {
1238873,
1238874,
1238875,
1238878,
},
["[DNT] Cosmetic Grovecrawler Spit Missile Dest"] = {
1238877,
},
["Brumas Concentradas"] = {
1238883,
},
["Tell Player Send Farstrider Event (DNT)"] = {
1238887,
},
["Send Farstrider Defeat Event (DNT)"] = {
1238888,
},
["[DNT] Cosmetic Hydra Beam Channel"] = {
1238889,
},
["Send Blood Knight Defeat Event (DNT)"] = {
1238893,
},
["Tell Player Send Blood Knight Event (DNT)"] = {
1238894,
},
["As Proteções"] = {
1238899,
},
["Maestria da Sepultura"] = {
1238900,
1238902,
},
["Trabalho Magistral"] = {
1238903,
1271387,
},
["[DNT] Emote WorkNoSheathe + Cloud"] = {
1238905,
},
["Coletor de Destroços"] = {
1238913,
},
["Botão Vermelho Pequeno"] = {
1238914,
1238939,
1238940,
1246977,
},
["Amiguinho de Neve"] = {
1238915,
},
["[DNT] Flying Enabled"] = {
1238916,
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
["Evocar Armadilha Goblínica"] = {
1238941,
},
["Projétil do Armadilheiro"] = {
1238942,
1238952,
1238953,
},
["Ira de Aln'hara"] = {
1238946,
1239054,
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
["Derrete-osso"] = {
1238954,
1238956,
1238960,
1238964,
1238968,
},
["Um Visitante Aparece!"] = {
1238961,
1238966,
1238967,
1239693,
1241045,
1241046,
1241047,
},
["Reforços Próximos!"] = {
1238963,
1241048,
},
["DNT Rally Portal"] = {
1238965,
},
["Juramento Vingativo"] = {
1238975,
1238976,
1238977,
1238980,
1238984,
1238985,
1239135,
1239136,
},
["Eagle Event [DNT]"] = {
1238986,
},
["[DNT] Wayward Sheep"] = {
1238988,
},
["Colher Frutinhas"] = {
1239001,
},
["[dnt] Cosmetic - Fly and Use"] = {
1239005,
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
["<DNT> Transform Scale"] = {
1239025,
},
["<DNT> Transform Scale Large"] = {
1239026,
},
["Precipitação do Caos"] = {
1239036,
1239037,
1239039,
},
["Channeling (DNT)"] = {
1239042,
1239043,
},
["Poça de Salmões"] = {
1239051,
1239053,
1239214,
1239218,
},
["Sexto Sentido"] = {
1239058,
1239120,
1239121,
1239122,
1239151,
},
["Siphoned Already! [DNT]"] = {
1239063,
},
["Buquê Saboroso"] = {
1239067,
},
["Captured Cultist (DNT)"] = {
1239070,
1239071,
1239163,
},
["Aprender Brinquedo: Eco de Xal'atath, a Lâmina do Império Negro"] = {
1239072,
1239110,
},
["Determine Targets for Kill Credit [DNT]"] = {
1239076,
1270482,
1289060,
},
["Tiro no Tornozelo"] = {
1239079,
},
["Aspecto do Fim"] = {
1239080,
1239111,
1239112,
1239119,
1239128,
1239129,
1239167,
1239183,
},
["Arma Menor"] = {
1239091,
1239276,
1239282,
},
["Ventoforte"] = {
1239099,
1241004,
1241007,
1241008,
1241009,
},
["Translocador da Guarda Sombria"] = {
1239107,
},
["Ensurdecedor"] = {
1239117,
},
["[DNT] Cosmetic - Sleeping Murloc"] = {
1239118,
},
["Fall go splat [DNT]"] = {
1239124,
1239125,
},
["Tranquilização Cósmica"] = {
1239134,
},
["Queimadura Cósmica"] = {
1239137,
},
["Rebentador da Luz Caótica"] = {
1239138,
1245962,
1247592,
1247593,
1247594,
1248162,
1248163,
1248462,
1248463,
},
["[DNT] Magical Mischief"] = {
1239140,
},
["Estilhaçar Conduíte"] = {
1239141,
},
["Dino"] = {
1239142,
},
["Conclusão Crítica"] = {
1239144,
},
["Quer Machado?"] = {
1239145,
1239147,
},
["Hóspede de Zul'Aman"] = {
1239146,
},
["Sobrecarregado..."] = {
1239148,
},
["Bênção: Pressão de Nalorakk"] = {
1239152,
1239223,
1239295,
},
["Caminho do que Tudo Devora"] = {
1239155,
},
["Bênção: Perspicácia de Halazzi"] = {
1239158,
1239217,
1239293,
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
["Bênção: Ventania de Akil'zon"] = {
1239164,
1239215,
1239292,
},
["Transbordamento Elemental"] = {
1239170,
},
["Bênção: Fogo Perene de Jan'alai"] = {
1239171,
1239180,
1239181,
1239220,
1239294,
},
["Bola de Neve Rolando"] = {
1239176,
1240712,
1255501,
},
["Magmático"] = {
1239177,
1241095,
1241096,
1241098,
1241099,
},
["Bênção: Queimadura Perene"] = {
1239178,
},
["Coletar Pilar Interno Arredondado de Luaprata"] = {
1239185,
},
["Teleport Clone Behind (DNT)"] = {
1239189,
},
["Incandescente"] = {
1239191,
},
["Coletar Parede Interna Estreita de Luaprata"] = {
1239192,
},
["Coletar Parede Interna de Luaprata"] = {
1239193,
},
["<DNT> Learn 1st and 2nd Durable Information Storage Container Abilities"] = {
1239198,
},
["Escaldante"] = {
1239200,
},
["Tormentoso"] = {
1239203,
},
["Amarra Cósmica"] = {
1239211,
1239213,
},
["Proteção Frenética"] = {
1239216,
},
["Tormenta do Frenesi"] = {
1239224,
1239226,
},
["Estudo da Morte"] = {
1239231,
1239232,
},
["Emote [DNT]"] = {
1239235,
},
["[DNT]Check interrupt"] = {
1239238,
},
["[DNT] Loa Blessing - Controller"] = {
1239239,
1239287,
},
["[DNT] Ping 02"] = {
1239250,
1267117,
},
["Eco Escuro"] = {
1239252,
},
["Blood Elf - Hold Book + Channel Spell [DNT]"] = {
1239257,
},
["Light Shield [DNT]"] = {
1239258,
1283897,
},
["Return Home - Finish [DNT]"] = {
1239259,
},
["Cruz do Conquistador"] = {
1239261,
1239262,
1239263,
1239264,
1239271,
1246540,
1251233,
1251234,
1251235,
},
["Conversation Aura: Roar [DNT]"] = {
1239266,
},
["Channel: Void Orb (Can Move) [DNT]"] = {
1239277,
1239369,
},
["[DNT] Cosmetic - Suspended in shadow"] = {
1239285,
},
["Arremessar Livro"] = {
1239289,
},
["[DNT] Skyriding Slipstreams Active"] = {
1239297,
},
["Colher Maçãs"] = {
1239300,
},
["Aroma Tentador"] = {
1239302,
1239349,
},
["Coletando Suprimentos"] = {
1239303,
},
["Entregando Suprimentos"] = {
1239304,
},
["Lançar Elixir"] = {
1239306,
},
["Lançar Elixir (Impacto)"] = {
1239308,
},
["Névoas Pesadas"] = {
1239318,
1239347,
1239606,
},
["Sangue de Asporo"] = {
1239319,
},
["Push Loot Arcane Transfer Staff and Private Convo 1(DNT)"] = {
1239324,
},
["Push Loot Arcane Transfer Staff and Private Convo 2 (DNT)"] = {
1239325,
},
["Push Loot Arcane Transfer Staff and Private Convo 3 (DNT)"] = {
1239326,
},
["Rush [DNT]"] = {
1239328,
},
["Cancel Private Convos (DNT)"] = {
1239329,
},
["Cosmic Burn Visual"] = {
1239330,
},
["Glide [DNT]"] = {
1239331,
},
["Double Jump [DNT]"] = {
1239333,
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
["Channel: Void Orb (Flier Carrying) [DNT]"] = {
1239348,
},
["[DNT] Summon Queue Bunny pt. 2"] = {
1239353,
},
["[DNT] Summon Queue Bunny pt. 1"] = {
1239354,
},
["[DNT] I'm Queuing"] = {
1239357,
},
["Estabilização Fásica"] = {
1239358,
},
["Zéfiro Gravitacional"] = {
1239359,
},
["[DNT] Lorewalking Teleport to Base"] = {
1239361,
1239362,
1239378,
1239383,
1239389,
1239406,
1239444,
1239446,
1239452,
1243403,
1262494,
1272381,
1272448,
1277657,
1285969,
1285989,
1286060,
1286175,
1286176,
1286231,
1286232,
1286255,
1286391,
1286425,
1286427,
1287401,
1290136,
1290184,
1290185,
1298105,
1310546,
1322562,
1322750,
1329829,
1329830,
},
["Anomalia Gravitacional"] = {
1239363,
1251384,
1272378,
},
["Erupção Cromática"] = {
1239370,
1239371,
1239387,
1239392,
},
["[DNT] Queue is Moving"] = {
1239373,
},
["[DNT] First in Line"] = {
1239374,
},
["Morte Duradoura"] = {
1239377,
},
["Send Runaway Automaton Defeat Event (DNT)"] = {
1239379,
},
["Tell Player Send Final RP Event (DNT)"] = {
1239380,
},
["Respingo Cromático"] = {
1239386,
},
["Channel: Void Orb (Boss Carrying) [DNT]"] = {
1239391,
},
["Subir na Bola de Neve"] = {
1239393,
},
["[DNT] Spawn Portals"] = {
1239395,
1239397,
1239398,
},
["Hold Wine [DNT]"] = {
1239400,
},
["Ofensiva Cósmica"] = {
1239401,
1239494,
},
["Coletar Lanterna de Fumaça de Bradensbrook"] = {
1239402,
},
["Coletar Poço Espinhoso de Bradensbrook"] = {
1239404,
},
["Hold Sack [DNT]"] = {
1239411,
},
["Fase 4 de Teleporte"] = {
1239417,
},
["Sobrecarregando a Canalização..."] = {
1239418,
1239419,
1242886,
},
["Manda pro Fundo!"] = {
1239426,
1239427,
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
["Ready Anim [DNT]"] = {
1239441,
},
["Surto Harmônico"] = {
1239442,
1239443,
1270958,
1271011,
1271045,
},
["Partida Ígnea"] = {
1239447,
1248467,
1248468,
},
["Retalho"] = {
1239450,
1255461,
1260819,
},
["[DNT] Pulse"] = {
1239458,
1239459,
1241894,
},
["Enable [DNT]"] = {
1239475,
},
["[DNT] Send Event - 12.0 Z4 - Local 14 - Q0708 Accepted (DAS)"] = {
1239476,
},
["Semblante Real"] = {
1239480,
},
["[DNT] Shop Spot Bunny - There's a Queue"] = {
1239481,
},
["Energia Potencial"] = {
1239483,
1270990,
1271048,
},
["[DNT] Shop Spot Bunny - Remove \"There's a Queue\" Aura"] = {
1239484,
},
["[DNT] Summon Queue Bunny pt. 3"] = {
1239485,
},
["Oferenda de Comida"] = {
1239489,
},
["Aceitar Oferenda"] = {
1239491,
},
["Incursão Caótica"] = {
1239492,
1239493,
},
["Crona Aparece"] = {
1239496,
},
["Lira Desolada"] = {
1239497,
1239504,
1263887,
1263888,
1263889,
1263891,
},
["Client Scene Checker (DNT)"] = {
1239500,
},
["Cadáveres Fases 1, 2 e 3"] = {
1239501,
},
["Disparo Prateado"] = {
1239502,
1260723,
},
["Cadáveres"] = {
1239505,
1241708,
1258851,
},
["Criar Oferenda"] = {
1239511,
},
["Extrair a Essência"] = {
1239513,
},
["Batida de Éter"] = {
1239514,
1239516,
1239521,
},
["Despejando"] = {
1239517,
},
["10.1.0 Diablo Promo - Summon TG - Spawn Jump"] = {
1239518,
},
["[DNT] Food Supply Tracker"] = {
1239522,
},
["Coletar Passagem Interna de Luaprata"] = {
1239527,
},
["Um Portal Aparece!"] = {
1239530,
1239712,
},
["Nevoeiro Tênue"] = {
1239531,
1239532,
1247638,
1247639,
},
["Resíduos Cósmicos"] = {
1239533,
},
["Crona Sai"] = {
1239534,
},
["Segunda Porção"] = {
1239537,
},
["Devorar: Signo da Chama"] = {
1239540,
},
["[DNT] Override"] = {
1239564,
1239587,
1239589,
1239593,
1239594,
1239629,
1239630,
1239631,
1239632,
1239634,
},
["Inteligência Demoníaca"] = {
1239569,
},
["Esmagar Crânios"] = {
1239575,
},
["Fenecimento Contínuo"] = {
1239577,
},
["Frostmourne RP Credit [DNT]"] = {
1239584,
},
["[DNT] Fire: Line Wall"] = {
1239600,
},
["Carregar Aquário"] = {
1239605,
1250000,
},
["[DNT] Cosmetic Bonfire Aura"] = {
1239607,
1257705,
},
["Prognóstico Imediato"] = {
1239608,
1246798,
1246799,
},
["Velocidade Visionária"] = {
1239609,
},
["Conectado"] = {
1239611,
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
["Combat Phase - Void Decal 02 [DNT]"] = {
1239621,
},
["Coletar Mesa de Bar de Madeira Entalhada"] = {
1239623,
},
["Remover Suprimentos"] = {
1239642,
},
["Loucura Luminar"] = {
1239648,
1242550,
1243188,
},
["Beijos Brutos"] = {
1239664,
1239665,
1239668,
1239688,
},
["[DNT] FIRE VFX TEST"] = {
1239666,
},
["[DNT] Ping Mean Summon"] = {
1239670,
},
["[DNT] Lightwood Weapon Swap"] = {
1239673,
},
["Pra Cima Deles!"] = {
1239678,
1295669,
},
["Coletar Escrivaninha do Burocrata de Orgrimmar"] = {
1239679,
},
["Coletar Lareira do Sábio das Marés"] = {
1239680,
},
["Partir ao Meio"] = {
1239681,
},
["Cortando Lenha"] = {
1239682,
},
["Talhadeira de Lumineira"] = {
1239684,
},
["Atirar Talhadeira de Lumineira"] = {
1239685,
},
["Alma Demoníaca Devastadora"] = {
1239689,
},
["Outro Portal Aparece!"] = {
1239694,
},
["[DNT] AI Brains - Kneeling, Inspecting [WIP]"] = {
1239701,
},
["[DNT] AI Brains - Kneeling, Inspecting"] = {
1239702,
},
["[DNT] Trader Hint"] = {
1239704,
1239777,
1239778,
1239779,
1239780,
1239782,
1239783,
1239786,
1239787,
},
["Nevoeiro do Caos"] = {
1239705,
1269590,
1271416,
},
["Meneio da Alma"] = {
1239714,
1269049,
},
["Cristal da Memória K'areshi"] = {
1239717,
1240555,
1240556,
1240557,
1240558,
1240559,
1241321,
1244024,
},
["Mais alto!"] = {
1239719,
},
["Devorador do Gelo"] = {
1239722,
},
["Portal Tremeluzente"] = {
1239725,
1239752,
1256937,
},
["Possuir Mobília"] = {
1239730,
1239734,
1239968,
1247401,
1247402,
},
["Vórtice de Floraluz"] = {
1239738,
1239741,
1239799,
},
["[DNT] Cowering from Weather pt. 1"] = {
1239747,
},
["[DNT] Lightbloom Vortex Cosmetics"] = {
1239748,
},
["Evocar Portal Tremeluzente"] = {
1239749,
},
["TEMPESTADE DE PORTAIS!"] = {
1239753,
},
["Empalamento da Alma"] = {
1239754,
1239757,
1239758,
1239761,
},
["Passo da Alma"] = {
1239756,
},
["Guardian: Taelia  (DNT)"] = {
1239759,
},
["Taelia"] = {
1239760,
},
["Guardian: Salandria  (DNT)"] = {
1239763,
},
["Salandria"] = {
1239764,
},
["Cancelar Guardiões"] = {
1239765,
},
["Meneio Arcano"] = {
1239766,
1292515,
},
["Summon Paladins (DNT)"] = {
1239767,
},
["Cinde-terra"] = {
1239768,
},
["Pisada das Sombras"] = {
1239770,
},
["[DNT] Teleport to Oribos"] = {
1239784,
1239785,
},
["Terraformar"] = {
1239789,
1239797,
1250081,
1250091,
},
["Memória Estilhaçada dos Naarus"] = {
1239790,
},
["Golpe Místico"] = {
1239792,
},
["Aplaudir Jogador"] = {
1239801,
},
["Terra Terraformada"] = {
1239802,
1239804,
},
["Queimaluz do Vórtice"] = {
1239806,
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
["Ira do Guardião da Luz"] = {
1239821,
1260581,
},
["Fulgorígneo"] = {
1239824,
1239825,
1256260,
},
["Coletar Poste de Luz do Crescente"] = {
1239827,
},
["Raios Fulgorígneos"] = {
1239830,
1239919,
1253796,
},
["Golpe Aéreo"] = {
1239831,
1269682,
},
["[DNT] Market Adds Summon Dummy"] = {
1239834,
},
["AI Brains - WALean Breakable (VAR 01,02) (DNT)"] = {
1239839,
},
["Holding Knife [DNT]"] = {
1239840,
},
["[DNT] Ping Void Stalk"] = {
1239842,
},
["[DNT] Track and Face Demon Creator"] = {
1239843,
1289992,
},
["[DNT] Kill Critter"] = {
1239846,
},
["[DNT] In Plot"] = {
1239847,
},
["Golpe do Céu"] = {
1239855,
1239856,
1282766,
},
["Surto Criogênico"] = {
1239860,
1239871,
},
["[DNT]Machine opening + Energy visual buff"] = {
1239862,
1246963,
1246988,
},
["[DNT] Cowering from Weather pt. 2"] = {
1239863,
},
["[DNT]Machine close + closed buff"] = {
1239865,
1247208,
},
["[DNT] - Lightbloom"] = {
1239866,
1239867,
1239869,
},
["[DNT]I am alive!!!!"] = {
1239868,
},
["Ira Frígida"] = {
1239874,
1297723,
},
["11.2 Delves - Ethereals01 - V04 - Energy: Destroy Item + Event (Hufton)"] = {
1239876,
},
["Metamorfose: Luniscante"] = {
1239882,
1260585,
},
["Metamorfose: Haranir"] = {
1239883,
},
["Metamorfose: Urso"] = {
1239885,
},
["[DNT] Nature Casting"] = {
1239898,
},
["Patuá da Proficiência"] = {
1239930,
1239931,
},
["Patuá da Selvageria"] = {
1239932,
1239933,
},
["Patuá da Adaptabilidade"] = {
1239935,
1239936,
},
["Patuá Grande do Morcego"] = {
1239937,
1239938,
},
["Patuá Grande do Mangusto"] = {
1239940,
1239941,
},
["Santuário Hash'ey"] = {
1239950,
},
["[DNT] Callum Anim Replacer"] = {
1239952,
},
["[DNT] Callum Cosmetic Anim 01"] = {
1239957,
},
["Estouro Desprendido"] = {
1239963,
1239967,
},
["Jump to Summon the Worm - Proc [DNT]"] = {
1239969,
},
["Glória Ardente"] = {
1239970,
},
["[DNT] Moonkin Beam Visual"] = {
1239971,
},
["Foco Desprendido"] = {
1239973,
1239974,
},
["Torreta do Caos"] = {
1239979,
1239995,
},
["[DNT]World Effect Aura"] = {
1239982,
},
["[Do not use]Essence Implosion"] = {
1239989,
},
["[DNT]time to spawn Enforcer"] = {
1239992,
},
["Create Midnight Flask of Haste (DNT)"] = {
1239993,
1239994,
},
["[Do not use][DNT]Pick add become Enforcer"] = {
1239996,
},
["[DNT]Spotlight Aura"] = {
1239999,
},
["Bênção do Jurado"] = {
1240000,
1240578,
},
["[Do not use]Check melee or Enforcer"] = {
1240001,
},
["Barreira do Jurado"] = {
1240002,
},
["Viljavardo Mortusco Desencouraçado"] = {
1240003,
},
["[Do not use]Check Range or Enforcer"] = {
1240004,
},
["[DNT]Cancle aura"] = {
1240009,
},
["Create Midnight Flask of Mastery (DNT)"] = {
1240013,
1240041,
},
["Create Midnight Flask of Versatility (DNT)"] = {
1240014,
1240015,
},
["Create Midnight Flask of Critical Strike (DNT)"] = {
1240016,
1240017,
},
["Preparar Caldeirão de Frascos da Meia-noite"] = {
1240019,
1240195,
},
["Palavra Curativa: Glória"] = {
1240020,
},
["Pela Irmandade!"] = {
1240021,
1240022,
1240341,
1240342,
1240343,
},
["[DNT] Rainbow Teleport Impact"] = {
1240024,
},
["Fúria Desatada"] = {
1240025,
1240027,
},
["Potencial Infinito"] = {
1240028,
1249990,
1250078,
1250095,
1250110,
1250120,
1250121,
1250279,
1250321,
1250322,
1251032,
1252696,
1271328,
},
["Tornado de Aço Abençoado"] = {
1240033,
1240034,
1240412,
1240428,
1240429,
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
["Ping Paladin (DNT)"] = {
1240039,
},
["[DNT] Intermission"] = {
1240048,
1240067,
1240068,
1240070,
1240072,
1240073,
1240074,
1240076,
1240077,
1240078,
1240311,
1240312,
1240313,
1240314,
1240530,
},
["Conversation Aura: Talk/Question/No [DNT]"] = {
1240063,
},
["[DNT] Blackout"] = {
1240066,
},
["[DNT]Bound By Fate Prevention Aura"] = {
1240075,
},
["[DNT] Pauldron Cosmetic"] = {
1240081,
},
["Santuário Abençoado pelo Mar"] = {
1240082,
},
["Balão do Cervejeiro"] = {
1240088,
},
["Janela de Construção: Caldeirão de Frascos da Meia-noite"] = {
1240090,
},
["Midnight Flask Cauldron Tracker (DNT)"] = {
1240092,
},
["[DNT] Is in OC Delve"] = {
1240093,
},
["Luzcadente"] = {
1240098,
1240100,
1240152,
1260602,
1260603,
1260612,
},
["Bombas-relógio"] = {
1240102,
},
["Comenda dos Rajani"] = {
1240103,
},
["Notando Você"] = {
1240110,
},
["Redirecionamento Arcano"] = {
1240115,
},
["11.2 Delves - Ethereals01 - V04 - Stuck in Pit Guidance (Hufton)"] = {
1240117,
},
["Evocar Saque"] = {
1240118,
},
["Evocar Clone Sombrio"] = {
1240119,
},
["Drenar Estrela-guia"] = {
1240123,
},
["[DNT] Faerin and Eitrig [FAE] [TLS] temp convo"] = {
1240125,
},
["Balanço de Tela em Si - Forte + Expressão do Bate-papo + Gerar Chefe"] = {
1240128,
},
["Enchant Visual - Test - RONQ"] = {
1240130,
},
["Balanço de Tela em Si - Fraco"] = {
1240132,
},
["Balanço de Tela em Si - Fraco + ChatEmote"] = {
1240133,
},
["Fusão de Fragmentos Titânicos"] = {
1240134,
1245245,
1245252,
1245271,
},
["Balanço de Tela em Si - Médio + ChatEmote"] = {
1240135,
},
["Balanço de Tela em Si - Médio"] = {
1240136,
},
["Influenciado pelo Caos"] = {
1240138,
},
["[DNT] Heroic Spirit Healer Visual"] = {
1240147,
},
["Tisana do Assassino"] = {
1240148,
1246677,
},
["Vigilância Honorável"] = {
1240157,
},
["Vapores Restaurativos"] = {
1240164,
1251599,
},
["11.2 K'aresh - Complex 01 - Rare - Malek'ta - Area Trigger"] = {
1240176,
},
["Fogo Celestial"] = {
1240185,
},
["Pacto do Devorador"] = {
1240187,
1241345,
},
["Esculpir as Estrelas"] = {
1240188,
},
["Presença Decompositora"] = {
1240190,
1240232,
},
["Soul Shear - NYI"] = {
1240192,
},
["Mordida do Devorador"] = {
1240201,
1241532,
1241534,
},
["Bênção do Clarão Caótico"] = {
1240202,
1241922,
},
["[DNT] Heroic Spirit Healer"] = {
1240207,
},
["Golpes Pulverizantes"] = {
1240210,
1240222,
1240257,
},
["Chama Efêmera"] = {
1240217,
},
["Pedra de Regresso Expresso do Chefe do C.O.R.R.E.I.O."] = {
1240219,
},
["Preparar Caldeirão de Poções da Meia-noite"] = {
1240225,
1240267,
},
["Enxameadores Naticaos"] = {
1240229,
1240231,
1240321,
1240322,
1241525,
1241526,
1241942,
1241943,
},
["Ventania Inexorável"] = {
1240235,
},
["Jorro Vigoroso"] = {
1240237,
},
["Create Midnight Mana Potion (DNT)"] = {
1240238,
1240246,
},
["Create Light's Potential Potion (DNT)"] = {
1240239,
1240247,
},
["Create Potion of Zealotry (DNT)"] = {
1240241,
1240248,
},
["Create Potion of Recklessness (DNT)"] = {
1240242,
1240249,
},
["Create Draught of Rampant Abandon (DNT)"] = {
1240244,
1240250,
},
["Create Potion of Devoured Dreams (DNT)"] = {
1240245,
1240252,
},
["Teleporte de Consternador"] = {
1240254,
},
["Feign Death [DNT]"] = {
1240256,
1250209,
},
["Midnight Potion Cauldron Tracker (DNT)"] = {
1240258,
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
["Desafio de Eluna"] = {
1240283,
1240285,
},
["Alvoroço Estremecedor"] = {
1240286,
1240815,
},
["<DNT> Belt Acquire - Set 1st Element for Tootlip"] = {
1240293,
},
["Destruição Total"] = {
1240310,
1265978,
},
["[DNT] Cowering from Weather pt. 0"] = {
1240316,
},
["[DNT] Cowering from Weather pt. 3"] = {
1240318,
},
["Construindo Pórtico"] = {
1240320,
1248062,
},
["Visões horrendas"] = {
1240332,
1243069,
},
["[dnt] trigger volatile energy reservoir"] = {
1240335,
},
["[DNT] Test spell"] = {
1240349,
},
["Colisão Abissal"] = {
1240352,
},
["[DNT] Activate Abductor Gate"] = {
1240353,
},
["Coletar Almofada de Assento de Suramar Laranja"] = {
1240354,
},
["Coletar Almofada de Assento de Suramar Vermelha"] = {
1240355,
},
["Entropia Refratada (Quebrada)"] = {
1240356,
},
["Raio do Cristal de Energia"] = {
1240362,
},
["Ping - Velen"] = {
1240369,
},
["Cosmetic Cosmic Missile"] = {
1240370,
},
["Cosmetic Cosmic Missile (Missile)"] = {
1240371,
1291100,
},
["Toque Maculado"] = {
1240373,
},
["Arcane Missile On Bunny"] = {
1240374,
},
["Explosão do Estufamento"] = {
1240376,
},
["Imperioso"] = {
1240379,
},
["Potencialização Imperiosa"] = {
1240381,
},
["[Do not use]Living Silk Barrier"] = {
1240382,
1240383,
1240393,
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
["Tessitura da Loucura"] = {
1240394,
},
["Sopro Conspurcante"] = {
1240395,
1240397,
},
["Cancel Elemental Auras [DNT]"] = {
1240402,
},
["Mirada da Mãe da Luz"] = {
1240406,
},
["Oração da Mãe do Raio"] = {
1240407,
},
["Pináculo Abençoado pelo Raio"] = {
1240408,
},
["[DNT] Alert Visual"] = {
1240411,
},
["Collect [DNT] Silvermoon Small Platform - WMO - DO NOT USE"] = {
1240417,
},
["Surto Volátil"] = {
1240434,
1240437,
1240440,
},
["Gerar Clone Sombrio"] = {
1240435,
},
["Collect [DNT] Silvermoon Large Platform - WMO - DO NOT USE"] = {
1240438,
},
["Collect [DNT] Silvermoon Round Platform - WMO - DO NOT USE"] = {
1240439,
},
["Block Fog (DNT)"] = {
1240441,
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
["Evocar Sala do Desafio"] = {
1240447,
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
["Manter a Formação"] = {
1240533,
},
["Nevoento"] = {
1240553,
},
["Cancel Volatile Surge"] = {
1240564,
},
["Acogumelado"] = {
1240569,
},
["11.2 Delves - Ethereals01 - V04 - Waygate Piece: Destroy Item (Hufton)"] = {
1240570,
},
["[DNT] [Object Name]"] = {
1240575,
},
["Deslizamento Taquiônico"] = {
1240576,
},
["Coletar Cordão de Luzes Goblínicas Chiquetosas"] = {
1240580,
},
["Idle Anim Replacement"] = {
1240591,
},
["Set Target 1 [DNT]"] = {
1240592,
},
["Set Target 2 [DNT]"] = {
1240593,
},
["Set Target 3 [DNT]"] = {
1240594,
},
["Set Target 4 [DNT]"] = {
1240595,
},
["Set Target 5 [DNT]"] = {
1240596,
},
["Set Target 6 [DNT]"] = {
1240597,
},
["Set Target 7 [DNT]"] = {
1240598,
},
["Set Target 8 [DNT]"] = {
1240599,
},
["Set Target 9 [DNT]"] = {
1240600,
},
["Set Target 10 [DNT]"] = {
1240601,
},
["Set Target 11 [DNT]"] = {
1240602,
},
["Set Target 12 [DNT]"] = {
1240603,
},
["Set Target 13 [DNT]"] = {
1240604,
},
["Set Target 14 [DNT]"] = {
1240605,
},
["Set Target 15 [DNT]"] = {
1240606,
},
["Set Target 16 [DNT]"] = {
1240607,
},
["Set Target 17 [DNT]"] = {
1240608,
},
["Set Target 18 [DNT]"] = {
1240609,
},
["Set Target 19 [DNT]"] = {
1240610,
},
["Set Target 20 [DNT]"] = {
1240611,
},
["Set Target 21 [DNT]"] = {
1240612,
},
["Set Target 22 [DNT]"] = {
1240614,
},
["Set Target 23 [DNT]"] = {
1240615,
},
["Set Target 24 [DNT]"] = {
1240616,
},
["Set Target 25 [DNT]"] = {
1240617,
},
["Set Target 26 [DNT]"] = {
1240619,
},
["Set Target 27 [DNT]"] = {
1240620,
},
["Set Target 28 [DNT]"] = {
1240621,
},
["Set Target 29 [DNT]"] = {
1240622,
},
["Set Target 30 [DNT]"] = {
1240623,
},
["Set Zone 1 [DNT]"] = {
1240624,
},
["Set Zone 2 [DNT]"] = {
1240625,
},
["Set Zone 3 [DNT]"] = {
1240626,
},
["Set Zone 4 [DNT]"] = {
1240627,
},
["Set Difficulty 1 [DNT]"] = {
1240628,
},
["Set Difficulty 2 [DNT]"] = {
1240629,
},
["Set Difficulty 3 [DNT]"] = {
1240630,
},
["Reset Data [DNT]"] = {
1240631,
1271707,
},
["Crolusco Perolado"] = {
1240632,
},
["[DNT-TEST] Happy Balloon Day! (LSH COPY)"] = {
1240644,
},
["Pilar da Destruição"] = {
1240693,
},
["Agulha-arcana do Costureiro de Mana"] = {
1240700,
},
["Colapso Instável"] = {
1240703,
},
["Queimadura Astral"] = {
1240705,
1240708,
1251092,
},
["Cancel Astral Burn"] = {
1240713,
},
["Perseguição Fatiante"] = {
1240714,
1240717,
1240718,
1240726,
},
["Placa de Éter"] = {
1240725,
1241382,
},
["[DNT] Prelaunch 03 Boss Event"] = {
1240740,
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
["Void Shard Visual [DNT]"] = {
1240747,
},
["Ride (DNT)"] = {
1240753,
},
["[Do not use]Breath Noose"] = {
1240766,
},
["Puxão de Vinha de Planta Murcha"] = {
1240769,
},
["Removendo Fungos"] = {
1240775,
},
["Erguidor Vil"] = {
1240777,
1240778,
1247691,
},
["Suprimido"] = {
1240779,
},
["[DNT] Legion Remix - Global Creature Spawn"] = {
1240780,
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
["Channel: Cosmic Void Books Flying [DNT]"] = {
1240799,
},
["Garras Pútridas"] = {
1240802,
},
["Batida Energizada"] = {
1240811,
1240820,
1240821,
1240837,
},
["Guincho Abissal"] = {
1240828,
},
["Dummy Ping, conditioned [DNT]"] = {
1240829,
},
["Random Choice - Normal [DNT]"] = {
1240867,
},
["[DNT] Altar A - Altar Active Aura"] = {
1240868,
},
["[DNT] Altar A - Rare Active Aura"] = {
1240871,
1242148,
},
["[DNT] Altar B - Altar Active Aura"] = {
1240876,
},
["[DNT] Altar B - Rare Active Aura"] = {
1240877,
1242406,
},
["[DNT] Altar C - Altar Active Aura"] = {
1240882,
},
["[DNT] Altar C - Rare Active Aura"] = {
1240883,
1242409,
},
["[DNT] [AUTOGEN] Collect Ornate Ironforge Bench - DO NOT USE - new asset coming"] = {
1240888,
},
["[DNT] [AUTOGEN] Collect Pyrewood Glass Bottle - DO NOT USE - duplicate"] = {
1240889,
},
["Periodic Widget Modifier (DNT)"] = {
1240895,
},
["Item - Evergreen - Meteor Scaling Token Dummy"] = {
1240903,
},
["Invocação Fásica"] = {
1240904,
1240915,
1241172,
1241174,
},
["Eclipse Aprimorado"] = {
1240906,
},
["Meteoritos"] = {
1240907,
1240913,
},
["Impacto Arcano Erradicante"] = {
1240916,
},
["[DNT] Arcane Beam Visual"] = {
1240917,
1247559,
1253556,
1254377,
1286700,
},
["Cancel Conv (DNT)"] = {
1240920,
},
["Barragem Errática"] = {
1240925,
1240998,
1241000,
},
["Pórtico Tremeluzente"] = {
1240991,
1240995,
},
["Tontura Arcana"] = {
1240993,
},
["Poder Imprevisto"] = {
1240999,
},
["Create Item - Outsider's Gear [DNT]"] = {
1241001,
},
["Efeito de desaparecimento da Bola de Neve"] = {
1241006,
},
["UI Toast [DNT]"] = {
1241010,
},
["Uivo do Inferno"] = {
1241014,
},
["Aviso Final"] = {
1241023,
1241032,
1258336,
},
["Erguer os Decaídos"] = {
1241033,
},
["[DNT]Solution Display Filter Aura"] = {
1241034,
},
["Chance na Vida"] = {
1241035,
},
["Medo do Decaído"] = {
1241037,
},
["[DNT] 11.1.7 Diablo Promo - Fallen Coward"] = {
1241038,
1250637,
},
["[Do not use]Mystweave Tether"] = {
1241039,
1241040,
1241042,
1241043,
1241044,
1241053,
1241056,
1241060,
},
["[DNT] 11.1.7 Diablo Promo - Diabolic Bovine"] = {
1241041,
},
["[DNT] Prelaunch 04 Boss Event"] = {
1241052,
},
["Surra Penosa"] = {
1241058,
},
["[Do not use]Mystether Rupture"] = {
1241061,
},
["[DNT] Lightbloom Boss 3 Spirit Cosmetic State"] = {
1241064,
},
["Quest Bang [DNT]"] = {
1241065,
},
["Largar Espada"] = {
1241066,
},
["Espíritos do Vale"] = {
1241067,
1241075,
},
["[DNT] Available for Petting"] = {
1241068,
},
["Engolidor Deslocado"] = {
1241070,
},
["Acariciar Mascote"] = {
1241073,
},
["Última Refeição de Sthaarbs"] = {
1241076,
},
["Oferenda do Assassino"] = {
1241078,
},
["[Do not use]Soulfire Convergence"] = {
1241084,
},
["Combat Phase - Void Fire (Small) [DNT]"] = {
1241085,
},
["Esporos Oníricos"] = {
1241091,
},
["Combat Phase - Void Fire (Large) [DNT]"] = {
1241092,
},
["Add Leave Need [DNT]"] = {
1241094,
},
["Determinação de Niuzao"] = {
1241097,
1241109,
},
["Perícia do Assassino"] = {
1241101,
},
["Tempestade Mágica"] = {
1241108,
1241113,
},
["You Can Leave [DNT]"] = {
1241110,
1289288,
},
["Sair do Anúncio"] = {
1241111,
},
["Teleporte do Pórtico Tremeluzente"] = {
1241112,
},
["Erupção Fervente"] = {
1241114,
1241116,
1241117,
1241118,
1241121,
},
["Q04a - Distance Tracker (Periodic)/Detector Quest - Tracker Ping [DNT]"] = {
1241119,
},
["Push Loot Farstrider Recommendation (DNT)"] = {
1241126,
},
["Push Loot Blood Knight Recommendation (DNT)"] = {
1241127,
},
["You Can't Leave [DNT]"] = {
1241128,
1258072,
},
["Push Loot Magister Recommendation (DNT)"] = {
1241129,
},
["Nuvem Tormentosa"] = {
1241131,
1241132,
1241133,
1241134,
},
["Entropia Refratada"] = {
1241137,
},
["Em um Tempo Mais Seguro"] = {
1241138,
},
["Gore Burst [DNT]"] = {
1241145,
},
["Covered in Gore [DNT]"] = {
1241146,
},
["Investida Rançosa"] = {
1241155,
1241176,
1241249,
},
["Interrogation (DNT)"] = {
1241156,
1241158,
},
["Gritos dos Malditos"] = {
1241157,
1241160,
1241161,
1241177,
},
["Pena de Luz"] = {
1241162,
1243559,
1270306,
1282400,
1282401,
1282407,
},
["Pena do Caos"] = {
1241163,
1243560,
1270309,
1282409,
1282410,
1282411,
},
["Usar Força"] = {
1241164,
},
["Cofre Etéreo: Pergavéus"] = {
1241165,
1241166,
},
["Peste Virulenta (Erupção)"] = {
1241167,
},
["Peste Medonha (Erupção)"] = {
1241171,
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
["Oferenda da Restauração"] = {
1241187,
},
["Escuridão sem Fim"] = {
1241188,
},
["Reshii Fortificado"] = {
1241190,
},
["Oferenda da Rapidez"] = {
1241191,
},
["[DNT] Sequenced Clues"] = {
1241195,
},
["[DNT] Second Clue"] = {
1241197,
},
["[DNT] Third Clue"] = {
1241198,
},
["[DNT] Heroic World Tier Scaling"] = {
1241201,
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
["[DNT] Challenge Shul'ka"] = {
1241207,
},
["[DNT] ReverseCast: Challenge Shul'ka"] = {
1241208,
},
["[DNT] Phase Phase burrower Cosmetic"] = {
1241209,
},
["Cogusplosão"] = {
1241213,
},
["[DNT] Butterfly Druid Ping"] = {
1241215,
},
["[DNT] Vision of Self"] = {
1241218,
},
["Vigília da Matriarca"] = {
1241219,
},
["Inoculação Estilhaçante"] = {
1241220,
},
["[DNT] Summon Vision of Self"] = {
1241222,
},
["Ataque da Gosma"] = {
1241223,
},
["Sangue Ebuliente"] = {
1241226,
},
["Ornamentos de Arcanotrama"] = {
1241227,
1241262,
},
["[DNT] Six Stacks"] = {
1241229,
},
["[DNT] Five Stacks"] = {
1241230,
},
["[DNT] Prelaunch 14 Boss Event"] = {
1241232,
},
["[DNT] Four Stacks"] = {
1241233,
},
["[DNT] Three Stacks"] = {
1241234,
},
["Cajado de Senhor da Bagata"] = {
1241235,
},
["[DNT] Two Stacks"] = {
1241236,
},
["[DNT] One Stacks"] = {
1241237,
},
["12.0 Delves - DevouringHost01 - V01 - Carry Object: Summon (Hufton)"] = {
1241256,
},
["[DNT] Brain Channel - Leaning forward/down, Inspecting"] = {
1241259,
},
["[DNT] Grab"] = {
1241261,
},
["Carruagem SC91"] = {
1241263,
},
["[DNT] Prelaunch 15 Boss Event"] = {
1241264,
},
["[DNT] Prelaunch 16 Boss Event"] = {
1241266,
},
["Raiva da Luz Caótica"] = {
1241267,
1241268,
},
["Escamas Espinhosas"] = {
1241279,
1241281,
1241629,
1241630,
1260792,
1260793,
},
["Ovo Cinzento"] = {
1241280,
1241869,
1243217,
1243222,
1263450,
1267118,
},
["Brasas de Belo'ren"] = {
1241282,
},
["Pick Aura [DNT]"] = {
1241284,
},
["Lâmina-caótica"] = {
1241285,
1245412,
1245414,
},
["Audácia de Arcanotrama"] = {
1241289,
1241467,
},
["[DNT] Maintain Advert - Converse with Me"] = {
1241290,
},
["Mergulho da Luz"] = {
1241291,
1241292,
1241293,
},
["Escavação Arcana"] = {
1241294,
1241297,
1241307,
1241310,
1241312,
1241330,
},
["Visão da Verdadeira Vocação"] = {
1241295,
},
["Cutilada Agressiva"] = {
1241298,
1241299,
1241308,
1241309,
},
["Casulo de Energia Poderoso"] = {
1241314,
},
["[DNT] OC Delve Belt Initial Setting"] = {
1241315,
},
["Caos Cadente"] = {
1241317,
1250982,
1250993,
1250994,
},
["Coletar Barril Listrado Espinhento"] = {
1241323,
},
["Pedra Ancestral do Verdadeiro Chamado - Visão"] = {
1241327,
},
["[DNT] Prelaunch 05 Boss Event"] = {
1241332,
},
["Mergulho Mortal"] = {
1241333,
1241875,
1246709,
},
["Escavação de Espirapó"] = {
1241334,
1241336,
1241337,
1241342,
1241343,
1241344,
},
["Mergulho do Caos"] = {
1241339,
1241340,
1241834,
},
["[DNT]Generic Power Bar Color - Grey/Web"] = {
1241348,
},
["[DNT]Machine go Range"] = {
1241349,
},
["[DNT]Machine go LT"] = {
1241350,
},
["Visão da Orientação da Deusa"] = {
1241353,
},
["[DNT] Prelaunch 18 Boss Event"] = {
1241364,
},
["Coletar Plataforma de Vigas de Ventobravo"] = {
1241365,
},
["Legion Invasion Spawn"] = {
1241366,
},
["Pedra de Regresso Demoníaca"] = {
1241367,
},
["Sinalizador do Caos"] = {
1241368,
1241370,
1241371,
1241372,
1241374,
1241375,
1241376,
1241377,
1241378,
1272246,
1272247,
1272248,
1272252,
1272253,
1272254,
1272257,
},
["[DNT] Brain Channel - Lean forward, Inspect (short)"] = {
1241369,
},
["[DNT] Void Stalker Emerge Area Trigger"] = {
1241373,
},
["[DNT] Summoned Chaos"] = {
1241379,
1252159,
},
["<DNT> Push Celestial Invitation"] = {
1241380,
},
["[DNT]cosmic missile"] = {
1241381,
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
["[DNT] Prelaunch 11 Boss Event"] = {
1241402,
},
["[DNT] Prelaunch 17 Boss Event"] = {
1241403,
},
["[DNT] Prelaunch 08 Rift Event"] = {
1241404,
},
["[DNT]Power up"] = {
1241407,
},
["[DNT] Prelaunch 10 Boss Event"] = {
1241408,
},
["[DNT] Prelaunch 12 Boss Event"] = {
1241411,
},
["[DNT] Prelaunch 06 Boss Event"] = {
1241415,
},
["[DNT] Prelaunch 09 Boss Event"] = {
1241416,
},
["Reposicionamento Evasivo"] = {
1241419,
1241420,
1241513,
},
["[DNT] Modify Gravity"] = {
1241422,
},
["Cosmetic - Entangling Roots Visual - At Feet"] = {
1241424,
},
["Recuo Temporal"] = {
1241425,
},
["Golpe Lamentoso"] = {
1241427,
},
["Corcel de Inárius"] = {
1241429,
},
["Void Beam to Focus [DNT]"] = {
1241461,
},
["Tumba Glacial"] = {
1241463,
1241464,
1241468,
1241533,
1241556,
},
["Marca Lazulígnea"] = {
1241500,
1241543,
1241550,
1241555,
1241559,
1241563,
},
["Conflagração Radiante"] = {
1241502,
},
["Chamado do Íntegro"] = {
1241511,
},
["No Highlight Exclusion Aura [DNT]"] = {
1241516,
},
["Caos da Nascente da Sombra"] = {
1241518,
},
["Abrindo portais de capitais"] = {
1241527,
},
["Intuição Hábil"] = {
1241530,
},
["Fé Ardente"] = {
1241531,
},
["Sono Encantado"] = {
1241536,
1241539,
},
["Retinir dos Céus"] = {
1241542,
},
["Bênçãos da Nascente do Sol"] = {
1241545,
1241552,
1241653,
},
["Treinamento Estratégico da Lâmina Crepuscular"] = {
1241557,
1249102,
},
["Active Ambush [DNT]"] = {
1241561,
},
["O Baluarte do Crepúsculo"] = {
1241564,
},
["Surto do Ocaso Definhante"] = {
1241565,
1241568,
1241572,
},
["Ambush Blocker [DNT]"] = {
1241566,
},
["Blood Elf - Hold Void Crystal [DNT]"] = {
1241579,
},
["Emboscada Fixada"] = {
1241591,
},
["Mordidas Purulentas"] = {
1241598,
1241628,
},
["Determinação Vingativa"] = {
1241600,
},
["Recuada"] = {
1241601,
},
["Cascata Ruinosa"] = {
1241602,
1242243,
1242246,
1242248,
1242249,
1242490,
},
["Preparado para Entrar em Tazavesh, o Mercado Oculto"] = {
1241604,
1241859,
1241861,
},
["Barragem Amaldiçoada"] = {
1241609,
1241610,
1241611,
1241614,
1241973,
1253070,
1253072,
1253208,
1253449,
},
["Pergaminho de Resistência"] = {
1241625,
1249543,
},
["Ornamentos de Seda de Fogo Solar"] = {
1241632,
},
["Édito da Luz Caótica"] = {
1241640,
1241678,
},
["Saltos Cortantes"] = {
1241641,
1241644,
1241647,
},
["Édito de Luz"] = {
1241646,
1261217,
1265781,
},
["Sacrificar Emissário do Caos"] = {
1241648,
},
["Recuperar Vínculo"] = {
1241650,
},
["Indumentária: Moda Carmesim de Lana’thel"] = {
1241657,
},
["Embaraço das Sombras"] = {
1241658,
},
["11.2 - Renown - Renown UI Unlock"] = {
1241660,
},
["12.0 Delves - DevouringHost01 - V01 - Injured Solider: Spawn Spell (Hufton)"] = {
1241673,
},
["Sermões da Sabedoria"] = {
1241674,
},
["12.0 Delves - DevouringHost01 - V01 - Injured Solider: Interact (Hufton)"] = {
1241675,
},
["Édito do Caos"] = {
1241676,
1261218,
1265793,
},
["Sendrax History (DNT)"] = {
1241684,
},
["Síntese Florescente"] = {
1241685,
},
["Batida de Garrassombra"] = {
1241686,
1241692,
1241768,
1241769,
1241770,
1241807,
1241808,
1241836,
1244012,
1244097,
1244100,
1244101,
1244114,
1244293,
1272328,
1272329,
1273152,
1273153,
1281906,
1281954,
},
["[DNT] Obelisk Check"] = {
1241697,
},
["[DNT] Obelisk Spawned"] = {
1241698,
},
["[DNT] Spawn Obelisk"] = {
1241701,
1272255,
},
["Maior Número"] = {
1241705,
},
["Marcha da Loucura"] = {
1241707,
1244158,
},
["Fase 4 de Cadáveres"] = {
1241709,
},
["Barreira Seráfica"] = {
1241714,
1241717,
},
["[DNT] Obelisk Visuals"] = {
1241731,
},
["[DNT] Void Orb Visual"] = {
1241746,
1242519,
},
["Fuça Vil Radirrugem"] = {
1241750,
},
["Solicitar Oferenda"] = {
1241752,
1241814,
1252196,
},
["Infusão do Portal"] = {
1241753,
1241776,
1241777,
1241778,
1242162,
1242185,
},
["Portal da Guarda Sombria"] = {
1241754,
1241772,
1241781,
},
["[DNT] Void Orb Credit"] = {
1241755,
1242520,
1258108,
},
["Fuça Vil Presa-de-pó"] = {
1241756,
},
["Oferenda do Pacto"] = {
1241757,
},
["Percepção Genial"] = {
1241759,
},
["Fuça Vil Mofado"] = {
1241760,
},
["Precisão do Falcodrago"] = {
1241761,
},
["Foco Frenético"] = {
1241762,
},
["Fuça Vil Chifrepodre"] = {
1241763,
},
["Tenacidade da Natureza"] = {
1241764,
},
["Tubulação de Mana"] = {
1241765,
1241787,
1241790,
1241791,
1241793,
1241795,
1241796,
},
["[DNT] On Quest Accept - Event"] = {
1241771,
},
["Autossíntese"] = {
1241773,
},
["Frenesi Arrebentador"] = {
1241774,
1241832,
1243875,
},
["Despawn Ambush [DNT]"] = {
1241775,
},
["Garras Encharcadas de Sangue Negro"] = {
1241779,
},
["[DNT] Outsiders helped"] = {
1241780,
},
["Garra Abençoada pela Luz"] = {
1241783,
1241799,
},
["Garras de Halazzi"] = {
1241784,
1252814,
},
["Dali"] = {
1241794,
},
["Ídolo de Pedra Amaldiçoado"] = {
1241801,
1241806,
1241809,
1242326,
},
["[DNT] Arriving to Cave"] = {
1241804,
},
["[DNT] Entering the Cave"] = {
1241811,
},
["12.0 Delves - DevouringHost01 - All - Destroy Items (Hufton)"] = {
1241815,
},
["Carregando uma Arma de Haste"] = {
1241816,
1243148,
},
["Obelisco Transtemporal da Rapidez"] = {
1241820,
},
["Esfera do Mar"] = {
1241823,
},
["Obelisco Transtemporal da Restauração"] = {
1241825,
},
["Obelisco Transtemporal do Assassino"] = {
1241826,
},
["[DNT] Give me your buff!"] = {
1241827,
},
["Ondarilhar"] = {
1241830,
},
["Treinamento de Reação da Lâmina Crepuscular"] = {
1241835,
},
["Rastro de Luz"] = {
1241838,
1241840,
},
["\"Em Chamas\""] = {
1241839,
},
["Rastro do Caos"] = {
1241841,
1241845,
},
["Essência de Aln'hara"] = {
1241846,
1259755,
1259762,
},
["Reflexos Rápidos"] = {
1241851,
},
["Devoção Profana"] = {
1241858,
1270491,
},
["[DNT] Brain Channel - Lean forward, Use (short)"] = {
1241860,
},
["Prey Scouting Map Validation Aura [DNT]"] = {
1241863,
},
["[DNT] Boss 02 Hiding Aura"] = {
1241865,
},
["[DNT] Boss 02 RP Teleport"] = {
1241873,
},
["Forma de Luz"] = {
1241878,
1244536,
},
["Pego de Surpresa"] = {
1241884,
},
["[DNT] Kobyss Movement Speed Boost - Cosmetic"] = {
1241885,
},
["Reflexos Lentos"] = {
1241886,
},
["12.0 Delves - DevouringHost01 - V01 - Dead Solider: Spawn Spell (Hufton)"] = {
1241907,
},
["[DNT] Speed Boost - Fake"] = {
1241909,
1242100,
},
["En'liahn Periodic Cosmetic Stun [DNT]"] = {
1241921,
},
["Carregando uma Seta de Balista"] = {
1241928,
},
["Problemas de Portal"] = {
1241931,
},
["Convergência de Luz Caótica"] = {
1241932,
1242515,
1242517,
1261446,
},
["En'liahn Periodic Cosmetic Stun - Controller for Summoned En'liahn [DNT]"] = {
1241933,
},
["[DNT] Spawn M loop 1"] = {
1241936,
},
["Imolação de Alma"] = {
1241937,
1242475,
1266696,
},
["Cosmetic - SitChairLow and Eat Apple"] = {
1241939,
},
["[DNT] Summon Fidoficus"] = {
1241941,
1241955,
},
["Perscrutar em Busca de Aliados"] = {
1241944,
},
["Sacrificar Hidra"] = {
1241947,
},
["Start RTC: Allies [DNT]"] = {
1241950,
},
["Jump: Allies [DNT]"] = {
1241951,
},
["Bênção do Reabastecimento"] = {
1241952,
},
["Q04b - First Aln'haran Tear collapsed - Kill Credit with Label to Player Only [DNT]"] = {
1241953,
},
["Orbe do Reabastecimento"] = {
1241956,
},
["Oferenda da Brutalidade"] = {
1241957,
},
["Círculo de Podridão"] = {
1241962,
1241977,
1241990,
1242004,
},
["[DNT] Spawn M loop 3"] = {
1241963,
},
["[DNT] Take Fish"] = {
1242891,
1242892,
1242893,
1242894,
},
["Credit: Injured Allies Observed [DNT]"] = {
1241970,
},
["Perscrutar em Busca de Inimigos"] = {
1241971,
},
["Perscrutar em Busca dos Capturados"] = {
1241972,
},
["Jump: Voidstalker Look [DNT]"] = {
1241974,
},
["Start RTC: Voidstalker [DNT]"] = {
1241975,
},
["Credit: Voidstalker Observed [DNT]"] = {
1241976,
},
["Jump: Captured [DNT]"] = {
1241978,
},
["Start RTC: Captured [DNT]"] = {
1241979,
},
["Credit: Captured Observed [DNT]"] = {
1241980,
},
["Bomba-relógio K'areshi"] = {
1241991,
1242024,
1242033,
},
["Cálamo de Luz"] = {
1241992,
1242093,
1242232,
1263430,
},
["Oferenda do Desafiante"] = {
1241993,
},
["Detecção de Linha"] = {
1241994,
},
["Ecos do Destino"] = {
1242000,
1242006,
},
["[DNT] Prelaunch 07 Boss Event"] = {
1242001,
},
["Tentando Desarmar Armadilha"] = {
1242005,
1259286,
1259477,
},
["[DNT] Prelaunch 13 Boss Event"] = {
1242007,
},
["Conflagração Súbita"] = {
1242009,
},
["Carne Pustulenta"] = {
1242011,
},
["Chaminasa Evocada"] = {
1242012,
},
["[DNT] Fade"] = {
1242014,
1244256,
},
["[DNT] 11.1.7 Diablo Promo Treasure Goblin - Affix - Health Globes - Bunny"] = {
1242015,
},
["Derrube-me"] = {
1242017,
},
["Lança da Explosão de Sombras"] = {
1242028,
1242041,
1242045,
1242048,
1242070,
},
["Espasmos Agourentos"] = {
1242030,
},
["Ecos Gêmeos"] = {
1242031,
1242759,
},
["[DNT] Inscribed Oar"] = {
1242037,
},
["Oferenda de Caos"] = {
1242042,
},
["Frenesi do Ouro de Tolo"] = {
1242043,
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
["Agressividade Progressiva"] = {
1242072,
1242074,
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
["Cálamo do Caos"] = {
1242091,
1242094,
1242234,
1263435,
},
["[DNT] Speed Boost - Fake - Revealed"] = {
1242103,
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
["[DNT] Speed Boost - Fake - Warning"] = {
1242113,
},
["Tecelagem de Sonhos"] = {
1242114,
1242115,
1242116,
},
["Coletar Lustre Ferro Negro"] = {
1242117,
},
["Maré Galvânica"] = {
1242118,
},
["Frenesi Desperto"] = {
1242119,
1242122,
1242125,
},
["Fogo da Fênix"] = {
1242127,
1242129,
},
["Goal Area Trigger (DNT)"] = {
1242132,
},
["Devoração da Alma"] = {
1242133,
},
["Ferida Atroz"] = {
1242135,
},
["[TEMP] Abundance - Enchanting - Combat Phase"] = {
1242141,
},
["Raio do Solário"] = {
1242149,
},
["[DNT] M loop 1 pre"] = {
1242150,
},
["[DNT] LT Shine before spawn"] = {
1242155,
},
["Consequência da Nascente da Aurora"] = {
1242160,
},
["[dnt] Ethereal missile"] = {
1242166,
},
["Carregando Primeiros Socorros"] = {
1242168,
},
["Espiral Necrótica"] = {
1242172,
1242174,
1242175,
1242178,
1256194,
},
["Coletar Cortina Elegante Presa à Direita"] = {
1242176,
},
["Praga do Guardião da Luz"] = {
1242180,
1242200,
1242213,
1254046,
},
["[DNT] Orweyna Walking to War Gear"] = {
1242181,
},
["12.0 Delves - DevouringHost01 - V01 - Ballista: Interact (Hufton)"] = {
1242183,
},
["12.0 Delves - DevouringHost01 - V01 - Ballista: Spawn Spell (Hufton)"] = {
1242190,
},
["Revolta Selvagem"] = {
1242192,
1275887,
},
["Drenar Potencial"] = {
1242193,
1242201,
1245476,
1253738,
1253741,
},
["Tormenta em Expansão"] = {
1242203,
},
["Consequência Ardente"] = {
1242208,
1242212,
1242222,
},
["Cosmetic - Shadowstep"] = {
1242215,
},
["Enjoo de Teleportação"] = {
1242233,
},
["Impaciência de Nostwin"] = {
1242240,
},
["Propagação de Praga"] = {
1242244,
},
["Trilha Temporal"] = {
1242245,
1243496,
},
["Vínculo de Combustível"] = {
1242250,
},
["Portal Funesto"] = {
1242251,
1242267,
1242268,
1242633,
1242638,
1242641,
1242676,
1242677,
1242695,
},
["Pegando Arma"] = {
1242253,
},
["Seiva Viscosa"] = {
1242254,
},
["[DNT] 1 Hour Spawn Timer"] = {
1242256,
},
["Cálamos Imbuídos"] = {
1242260,
1282768,
1282776,
},
["Rouba-infusão Pelumbra"] = {
1242265,
},
["Asa do Caos Régio"] = {
1242272,
},
["Desaparecimento de Carniçal Menor"] = {
1242274,
},
["[DNT] No Flirting"] = {
1242275,
},
["Chamado da Legião: Inquisidor Infernal"] = {
1242276,
},
["[DNT] Air Tank Cosmetic"] = {
1242277,
},
["Fenda Sangrenta"] = {
1242278,
1242282,
},
["[DNT] machine Shine before spawn"] = {
1242288,
},
["Senhor dos Mortos"] = {
1242289,
1256813,
1292072,
1293166,
},
["[DNT] M loop 2 pre"] = {
1242290,
},
["[DNT] M loop 3 pre"] = {
1242291,
},
["[DNT] Pre- machine visual Check"] = {
1242292,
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
["Avanço Estrebuchante"] = {
1242303,
},
["Custom Hunt [DNT]"] = {
1242305,
},
["Disfarce de Sectário do Crepúsculo"] = {
1242307,
1246263,
},
["Pico de Fluxo"] = {
1242325,
1243506,
1243544,
1243570,
1243578,
1243611,
1243620,
1243624,
1243649,
1243663,
1243669,
1247397,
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
["Canalizador de Velocidade"] = {
1242340,
1242341,
1242342,
},
["Harmonização com o Aéter"] = {
1242344,
1242345,
1242346,
},
["Aprimoramento Empanturrado de Almas"] = {
1242347,
},
["[DNT] Ping Compressed Air"] = {
1242348,
},
["Tsunami Arcano"] = {
1242357,
1245422,
},
["Portal: Voidstorm Muster Point [DNT]"] = {
1242359,
1285019,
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
["Chamado da Legião: Esfoladora Infernal"] = {
1242368,
},
["12.0 Delves - DevouringHost01 - V01 - Ballista: Part 3 Interact (Hufton)"] = {
1242369,
},
["12.0 Delves - DevouringHost01 - V01 - Barricade: Part 3 Interact (Hufton)"] = {
1242370,
},
["Salto do Inferno"] = {
1242371,
1242378,
1277058,
1277094,
},
["Knockback Trigger"] = {
1242372,
1250184,
1250196,
1250198,
},
["Summon Anguish [DNT]"] = {
1242379,
1242380,
1242385,
},
["Fenda Errática"] = {
1242388,
1243941,
1244112,
1246616,
},
["Roubo de Alma Infernal"] = {
1242390,
},
["Chamado da Legião: Carcereiro Infernal"] = {
1242391,
},
["Sean's Blocking Aura (DNT)"] = {
1242392,
},
["Salto Fásico"] = {
1242410,
1242414,
1242421,
1242432,
},
["[DNT] Delves Boss Underwater Effect"] = {
1242411,
},
["Ping Abandon (DNT)"] = {
1242417,
},
["Explosão Brutal"] = {
1242426,
},
["Trap Activated [DNT]"] = {
1242427,
},
["Despawn Ping [DNT]"] = {
1242428,
},
["[DNT]DO not target me if I have this Soulfire Convergence"] = {
1242429,
},
["[DNT]DO not target me if I have Soulfray Annihilation"] = {
1242434,
},
["Conversa de Aceitar de Missão do Guardião de Arator"] = {
1242435,
},
["Investida Nervosa"] = {
1242453,
1242543,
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
["Lâmina Impregnada de Caos"] = {
1242465,
1242466,
},
["Enfeitiçando"] = {
1242467,
1242485,
},
["Vitalidade Serena"] = {
1242468,
1285660,
},
["[DNT] Galvanic Tide - Base"] = {
1242491,
},
["[DNT] Voidling"] = {
1242494,
},
["Eco do Impacto Mental"] = {
1242498,
},
["Tacar Podridão"] = {
1242499,
1242501,
1314991,
},
["KristyTest"] = {
1242505,
},
["Pedra de Regresso Cósmica"] = {
1242509,
1261068,
},
["Fora da Página"] = {
1242510,
1252945,
1252959,
1279802,
1286887,
1304315,
},
["Chamar Voaduna"] = {
1242521,
1244891,
},
["É Uma Vassoura"] = {
1242527,
},
["Enviar Ping a Arator para Retornar de Missões"] = {
1242544,
},
["Garras Espectrais"] = {
1242547,
1242552,
},
["Dissolve In Visual"] = {
1242548,
},
["[DNT] Stop dressing like that"] = {
1242549,
},
["Foice da Decomposição"] = {
1242561,
1282565,
},
["Frenesi Gorjassombra"] = {
1242590,
1242591,
1242593,
1242595,
1242603,
1242605,
1242606,
1242612,
1242615,
1242617,
1242644,
1243004,
},
["Corrupção Pustulenta"] = {
1242601,
},
["Flagelante"] = {
1242604,
},
["Obelisco Transtemporal da Brutalidade"] = {
1242607,
},
["Obelisco Transtemporal do Caos"] = {
1242609,
},
["Obelisco Transtemporal do Desafiante"] = {
1242610,
},
["Obelisco Transtemporal do Pacto"] = {
1242611,
},
["Pragacadente"] = {
1242616,
1271967,
1271974,
1271975,
1272116,
},
["[DNT] Leviathan Cosmetic Aura"] = {
1242620,
},
["Evocar Desafiante Demonarca"] = {
1242621,
},
["[DNT] Reuse Me"] = {
1242624,
},
["Wrath of Void (DNT)"] = {
1242626,
},
["Apanhando"] = {
1242639,
1243820,
},
["Caçadores Verdejantes"] = {
1242648,
1258588,
},
["Ceifadora"] = {
1242654,
1244519,
},
["Sopro de Floraluz"] = {
1242664,
},
["AI Brain - Generic - NPCs Interact - Ad on Aura: ChannelCastDirected and Cower (Hufton)"] = {
1242665,
},
["Escuridão Descendente"] = {
1242666,
},
["Umbralâminas"] = {
1242678,
1242681,
1280918,
},
["Floração Podre"] = {
1242691,
1242749,
1242969,
},
["Auxiliando Alleria"] = {
1242696,
1242709,
},
["Sincronizar Harmonia"] = {
1242699,
},
["[DNT] Quest - Accept"] = {
1242701,
1243525,
},
["[DNT] Z3 Quest Accept"] = {
1242702,
},
["[DNT] Test Sound Water Boiling Bolt"] = {
1242741,
1244595,
},
["[DNT] Ping Flyers"] = {
1242744,
},
["Forçar Equipar Escudo de Guarda Elfo Sangrento"] = {
1242746,
1303836,
},
["Bagata Sorvedora Potencializada"] = {
1242751,
1242754,
1242755,
1242760,
},
["Receptáculo Indigno"] = {
1242752,
},
["Surto Vigoroso"] = {
1242757,
1242761,
1242767,
1242785,
},
["Molda-almas Aprimorado"] = {
1242763,
},
["Açoitamento"] = {
1242766,
},
["Doce Alívio"] = {
1242768,
1244307,
},
["[DNT] Test Sound Water Underwater Bolt Large"] = {
1242771,
},
["Runa da Evasão Potencializada"] = {
1242772,
1242773,
1242774,
},
["Passo do Andarilho"] = {
1242775,
},
["Etéreo Consumido"] = {
1242777,
1242780,
},
["Ameaça Fantasma"] = {
1242779,
},
["Açoite Arcano"] = {
1242784,
},
["Átrio do Umbral Dia 1"] = {
1242786,
},
["Talho Atropelador"] = {
1242790,
1242797,
1242810,
},
["Incubação de Chamas"] = {
1242792,
1283491,
},
["Bênção da Velocidade Potencializada"] = {
1242798,
1242799,
1242800,
1242807,
},
["Chamas de Luz"] = {
1242803,
},
["Vento Ígneo Efêmero"] = {
1242804,
1242812,
},
["Coletar Estante de Livros de Orgrimmar Pequena"] = {
1242811,
},
["Coletar Treliça de Madeira Robusta"] = {
1242813,
},
["[DNT] Outsider Found"] = {
1242818,
},
["Massa Viva"] = {
1242823,
1242989,
},
["Imbuindo Energia de Reshii"] = {
1242841,
1242842,
},
["Tesouro Inesperado"] = {
1242844,
1242845,
},
["12.0 Delves - DevouringHost - Submerge (Hufton)"] = {
1242846,
},
["Piloto de Esquife"] = {
1242847,
1242848,
1242852,
1242854,
1242859,
1242861,
1242876,
1242898,
1242899,
1242908,
1244239,
1244240,
1244241,
1244288,
1249195,
1249196,
1249197,
},
["[DNT] Show Siphon Energy"] = {
1242849,
},
["[DNT] Siphon Energy"] = {
1242851,
},
["Floração de Aln'hara"] = {
1242855,
},
["Malho Ecoante"] = {
1242860,
1242868,
1242869,
1242887,
1242976,
1256331,
},
["Dúvida Instilada"] = {
1242862,
},
["Scritches and Scratches On Me (DNT)"] = {
1242863,
},
["AI Brains - DruidCatRake"] = {
1242870,
},
["Gritos de um Céu Esquecido: An'xoth"] = {
1242875,
},
["Gravidade Abissal"] = {
1242881,
},
["Pétalas Dilacerantes"] = {
1242889,
1242890,
},
["Gritos de um Céu Esquecido: An'zuq"] = {
1242895,
},
["Echo Spawn FX [DNT]"] = {
1242896,
},
["Gritos de um Céu Esquecido: An'shuul"] = {
1242897,
},
["Implosão Abissal"] = {
1242901,
},
["Maintain Summon [DNT]"] = {
1242902,
1302324,
},
["Supernova d'Alma"] = {
1242903,
},
["Cinzas de Belo'ren"] = {
1242904,
},
["[DNT] Warning Decal"] = {
1242906,
},
["Cavil"] = {
1242909,
1242916,
1242973,
1242997,
1250630,
},
["Infusão de Jade"] = {
1242910,
},
["A Bênção do Capelão"] = {
1242914,
1243075,
},
["Técnicas Proibidas"] = {
1242917,
},
["Summon Prey [DNT]"] = {
1242919,
1242922,
1242923,
1242924,
1242925,
1242926,
1242927,
1242928,
1242929,
1242930,
1242931,
1242932,
1242933,
1242934,
1242935,
1242936,
1242937,
1242938,
1242939,
1242940,
1242941,
1242942,
1242943,
1242944,
1242945,
1242946,
1242947,
1242948,
1242949,
1242950,
1302320,
1302321,
1302322,
1302323,
},
["[DNT] Brain Channel - dummy (5 mins/movement breaks)"] = {
1242920,
},
["Trem de Carga"] = {
1242921,
},
["Bênção da Escuridão"] = {
1242952,
},
["Eco de Nalorakk"] = {
1242953,
},
["União de Forças"] = {
1242955,
1242960,
},
["Ira Caótica"] = {
1242956,
},
["[DNT] Conversation Starter"] = {
1242959,
},
["AI Brains - Chat Periodic (NO CHANNEL) - Pt 01 - Breakable [DNT]"] = {
1242961,
},
["Override Aura [DNT]"] = {
1242970,
},
["Ecos Radiantes"] = {
1242981,
},
["[DNT] Creature - Summon Cover"] = {
1242985,
},
["[DNT] Darkmaw Frenzy Cosmetic"] = {
1242999,
},
["Fúria do Deus da Guerra"] = {
1243002,
1243011,
1243015,
1243029,
1243273,
1243488,
},
["Traje de Meca Forjado em Luz"] = {
1243003,
},
["Perseverança de Momentus"] = {
1243005,
1243008,
},
["Ferroada Desprendida"] = {
1243010,
1243019,
1243023,
1243027,
},
["Impacto Arenoso"] = {
1243017,
},
["Garras Gêmeas"] = {
1243020,
},
["Fúria dos Deuses da Guerra"] = {
1243025,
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
["Relíquia Pendente"] = {
1243061,
},
["O Destino dos Devorados"] = {
1243062,
},
["[DNT] Checkpoint Stone Despawn"] = {
1243065,
},
["Fardo da Guerra"] = {
1243078,
1249100,
},
["Meditação de Batalha"] = {
1243097,
},
["Visão Horrenda"] = {
1243105,
1243113,
},
["[DNT] Challenge Venel Lightblood"] = {
1243107,
},
["Dispersão de Brumas"] = {
1243110,
1243112,
},
["Garra da Distorção Incorpórea"] = {
1243118,
1243121,
1243308,
1243415,
},
["[DNT] Brain Channel [SITTING] - dummy (5 mins/movement breaks)"] = {
1243123,
},
["12.0 Delves - DevouringHost01 - V01 - Pickup and Carry: Summon (Hufton)"] = {
1243128,
},
["Rearmando"] = {
1243129,
},
["Garras Radiantes"] = {
1243131,
},
["[DNT] Brain Channel - SitGround and Talk Breakable"] = {
1243132,
},
["Golpe da Distorção Incorpóreo"] = {
1243133,
},
["Grânulo do Caos B"] = {
1243134,
},
["Grânulo do Caos C"] = {
1243135,
},
["Grânulo do Caos D"] = {
1243136,
},
["Murro Vingativo"] = {
1243140,
1243141,
1243142,
1243340,
},
["Cancelar Aura: Mergulho Fásico"] = {
1243146,
},
["Rompante Florescente"] = {
1243149,
},
["Eat My Corpse (DNT)"] = {
1243152,
},
["Caminho da Serpente"] = {
1243155,
},
["Silk Ball [DNT]"] = {
1243160,
},
["Bênção: Cura Vitoriosa"] = {
1243161,
1273317,
},
["Acompanhado por Chania e Iz'ken"] = {
1243163,
},
["Rompimento de Contenção"] = {
1243165,
1243272,
},
["<DNT> Summon Chana"] = {
1243168,
},
["Bênção: Vitória do Relaxamento"] = {
1243171,
1273336,
},
["<DNT> Summon Iz'ken"] = {
1243172,
},
["Bênção: Ondas Vitoriosas"] = {
1243173,
1273348,
},
["Bênção: Presença do Vitorioso"] = {
1243174,
1276083,
},
["Bênção: Pedrada da Vitória"] = {
1243175,
1273359,
},
["Bênção: Vitória pelo Subterfúgio"] = {
1243176,
1273372,
},
["Bênção: Ímpeto Abundante"] = {
1243177,
1273402,
},
["Bênção: Vitória a Qualquer Custo"] = {
1243178,
1273699,
1283756,
},
["Bênção: Crescimento Vitorioso"] = {
1243179,
1274177,
},
["Bênção: Caça Perpétua"] = {
1243184,
1273318,
},
["Bênção: Caça por Simplicidade"] = {
1243185,
1273339,
},
["Bênção: Adaptação Devotada"] = {
1243186,
1277714,
},
["Bênção: Capitulação Garantida"] = {
1243187,
1276094,
},
["Bênção: Pedrada da Caçada"] = {
1243189,
1273360,
},
["Bênção: A Caça Sagaz"] = {
1243190,
1273391,
},
["Bênção: Guia da Colheita"] = {
1243191,
1273404,
1281578,
},
["Bênção: Aposta do Predador"] = {
1243192,
1274009,
1280904,
},
["Bênção: Caçador Paciente"] = {
1243193,
1274308,
1274311,
},
["Bênção: Chama da Vitalidade"] = {
1243194,
1273324,
},
["Bênção: Chama Farfalhante"] = {
1243195,
1277707,
},
["Bênção: Chama Flutuante"] = {
1243196,
1273353,
},
["Bênção: Chama Enfeitiçante"] = {
1243197,
1276099,
},
["Bênção: Pedrada do Fogo"] = {
1243198,
1273361,
},
["Bênção: Chama Rastejante"] = {
1243200,
1273395,
},
["Bênção: Aceleração de Colheita"] = {
1243201,
1273405,
},
["Bênção: Vidro Voraz"] = {
1243202,
1273696,
},
["Bênção: Chama Sempreviva"] = {
1243203,
1274391,
1274452,
},
["Bênção: Guerra de Atrito"] = {
1243204,
1273332,
},
["Bênção: Guerra contra Ameaças"] = {
1243205,
1273345,
1273346,
1273347,
1276233,
},
["Bênção: Guerra contra as Correntes"] = {
1243206,
1273354,
},
["Bênção: Corrompido pela Guerra"] = {
1243207,
1276107,
},
["Bênção: Pedrada da Guerra"] = {
1243208,
1273362,
},
["Bênção: Preparativos de Guerra"] = {
1243209,
1273399,
},
["Bênção: Permanência Abundante"] = {
1243210,
1273457,
1273519,
1273535,
},
["Bênção: Banquete Imprudente"] = {
1243211,
1274138,
},
["Bênção: Experiência de Comando"] = {
1243213,
},
["Blessing: Eagle-Pangolin (WIP)"] = {
1243214,
},
["Blessing: Eagle/Capybara (WIP)"] = {
1243215,
},
["Blessing: Eagle/Threshadon (WIP)"] = {
1243216,
},
["Gosma Sombria"] = {
1243220,
1243270,
},
["Blessing: Eagle/Snapdragon (WIP)"] = {
1243221,
},
["Blessing: Eagle/Mammoth (WIP)"] = {
1243223,
},
["Vereesa Está Próxima"] = {
1243224,
1243250,
},
["Blessing: Eagle/Spider (WIP)"] = {
1243225,
},
["Blessing: Eagle/Rat (WIP)"] = {
1243226,
},
["Blessing: Eagle/Shark (WIP)"] = {
1243227,
},
["Blessing: Eagle/Giant (WIP)"] = {
1243228,
},
["Blessing: Lynx/Pangolin (WIP)"] = {
1243230,
},
["Blessing: Lynx/Capybara (WIP)"] = {
1243231,
},
["Blessing: Lynx/Threshadon (WIP)"] = {
1243232,
},
["Blessing: Lynx/Snapdragon (WIP)"] = {
1243233,
},
["Blessing: Lynx/Mammoth (WIP)"] = {
1243234,
},
["Blessing: Lynx/Spider (WIP)"] = {
1243235,
},
["Blessing: Lynx/Rat (WIP)"] = {
1243236,
},
["Blessing: Lynx/Shark (WIP)"] = {
1243238,
},
["Blessing: Lynx/Giant (WIP)"] = {
1243239,
},
["Blessing: Dragonhawk/Pangolin (WIP)"] = {
1243240,
},
["Blessing: Dragonhawk/Capybara (WIP)"] = {
1243241,
},
["Blessing: Dragonhawk/Threshadon (WIP)"] = {
1243243,
},
["Blessing: Dragonhawk/Snapdragon (WIP)"] = {
1243244,
},
["Blessing: Dragonhawk/Mammoth (WIP)"] = {
1243245,
},
["Blessing: Dragonhawk/Spider (WIP)"] = {
1243246,
},
["Blessing: Dragonhawk/Rat (WIP)"] = {
1243247,
},
["Blessing: Dragonhawk/Shark (WIP)"] = {
1243248,
},
["Blessing: Dragonhawk/Giant (WIP)"] = {
1243249,
},
["Blessing: Bear/Pangolin (WIP)"] = {
1243252,
},
["Blessing: Bear/Capybara (WIP)"] = {
1243253,
},
["Blessing: Bear/Threshadon (WIP)"] = {
1243254,
},
["Blessing: Bear/Snapdragon (WIP)"] = {
1243255,
},
["Blessing: Bear/Giant (WIP)"] = {
1243256,
},
["Blessing: Bear/Shark (WIP)"] = {
1243257,
},
["Caçadores de Floraluz"] = {
1243258,
1243260,
1243261,
},
["Blessing: Bear/Mammoth (WIP)"] = {
1243259,
},
["Blessing: Bear/Spider (WIP)"] = {
1243262,
},
["Blessing: Bear/Rat (WIP)"] = {
1243263,
},
["Atirar Sujeira"] = {
1243267,
},
["Sondagem de Área"] = {
1243271,
},
["Atirar Retalhos"] = {
1243275,
},
["Ysera Corrupted (DNT)"] = {
1243276,
},
["Ysera Death  (DNT)"] = {
1243277,
},
["Ysera Rebirth  (DNT)"] = {
1243278,
},
["Vereesa Está Próxima (Limpar)"] = {
1243279,
},
["Entropia Instável"] = {
1243282,
},
["[DNT] Collect"] = {
1243303,
},
["Impacto de Tempestade Nula"] = {
1243304,
1243305,
},
["Cena da Passagem de Bombardeio"] = {
1243313,
},
["Aethas Está Próximo"] = {
1243321,
1243324,
},
["K'aresh Intro"] = {
1243322,
},
["Aethas Está Próximo (Limpar)"] = {
1243325,
},
["[DNT] Z1 Quest Accept"] = {
1243331,
},
["[DNT] Z4 Quest Accept"] = {
1243332,
},
["Manifestação do Caos"] = {
1243333,
1243591,
},
["[DNT] The Silversun Compact - Completed"] = {
1243334,
},
["Pacto de Solargento"] = {
1243335,
},
["Sufusão do Caos"] = {
1243336,
1258534,
1264038,
},
["Zo'ya"] = {
1243337,
},
["[DNT] Torment Dragonhawk"] = {
1243341,
},
["Tormento da Luz"] = {
1243342,
1254235,
},
["Mergulhador Fora de Fase"] = {
1243343,
},
["Bofetada Rompe-véu"] = {
1243346,
1243347,
1243508,
1250171,
1250173,
},
["Fenômenos Florais"] = {
1243352,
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
["[DNT] Solentino go home"] = {
1243363,
},
["[DNT] Phase Lost Creeper"] = {
1243364,
},
["Hackeamento da Escória I"] = {
1243365,
},
["Hackeamento da Escória II"] = {
1243366,
},
["Hackeamento da Escória III"] = {
1243367,
},
["[DNT] Excite Crowd Location Marker"] = {
1243378,
},
["[DNT] Targeting Trigger"] = {
1243382,
},
["Adubar!"] = {
1243383,
1243384,
1243385,
},
["Previs Area Trigger"] = {
1243390,
},
["[DNT] Update Phase Delay"] = {
1243395,
},
["(DNT) Start Conversation"] = {
1243398,
1243547,
1247527,
1251802,
},
["Espiando o Mestre das Sombras Vesheen"] = {
1243399,
},
["[DNT] Ethereal Challenge Room - Initialization"] = {
1243401,
1252804,
},
["Fúria Ecoante"] = {
1243405,
1243408,
1243447,
1255485,
1261976,
1262063,
1265855,
},
["Pular para Fase 02"] = {
1243406,
},
["Bote Devorador"] = {
1243409,
1243470,
1243473,
},
["Pular para Fase 03"] = {
1243410,
},
["Ataque da Lança Dimensional"] = {
1243411,
},
["Pular para Fase Final"] = {
1243420,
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
["Teleporte Fásico"] = {
1243432,
1243437,
1243438,
1243439,
1243441,
1243442,
1243444,
1243445,
1250106,
},
["Proficiência em Orbes"] = {
1243435,
1272960,
},
["Impacto de Página"] = {
1243443,
1243446,
},
["Juramento da Vingança"] = {
1243448,
},
["Convergência do Caos"] = {
1243453,
1247738,
1252112,
1270009,
1270263,
},
["Turbilhão Selvagem"] = {
1243462,
1243464,
1243782,
},
["Traje pronto"] = {
1243463,
},
["[DNT] Piloting Warframe Creature - Maintain"] = {
1243465,
},
["[DNT] Piloting Warframe Creature - Summon"] = {
1243466,
},
["Pilotando o Mecatraje"] = {
1243467,
},
["Decapissapão"] = {
1243471,
},
["[DNT] Jump Charge Into Arena"] = {
1243472,
1243475,
1243523,
1243524,
},
["Periodic Slow [DNT]"] = {
1243476,
},
["Slow Trigger [DNT]"] = {
1243477,
},
["Cancel Vehicle and Clientscene Auras [DNT]"] = {
1243481,
},
["Caçar os Fracos"] = {
1243482,
1243483,
1249998,
1249999,
},
["Debelamento de Chamas"] = {
1243486,
},
["Técnica de Hadggar"] = {
1243492,
},
["Mãos Firmes"] = {
1243494,
1249432,
},
["LSH Test Heal Absorb"] = {
1243499,
},
["Esmagada do Sapérculo"] = {
1243501,
1243521,
},
["Técnica de Aegwynn"] = {
1243507,
},
["Investida Terminal"] = {
1243536,
1243541,
1243546,
1243614,
},
["Percepção Transbordante"] = {
1243542,
},
["O Pacto de Solargento - Limpeza"] = {
1243543,
},
["[DNT] Jump Charge Into Arena - Knockback"] = {
1243555,
1243558,
},
["Montanha Calcinante"] = {
1243556,
1243566,
1243567,
},
["Ofensiva Avassaladora"] = {
1243569,
1243585,
1243590,
1243607,
1243608,
1266160,
1285586,
1285588,
1297792,
1297793,
1297794,
1297795,
1298551,
},
["Gravidade Invertida"] = {
1243571,
1243577,
1243580,
1243581,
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
["No Ar"] = {
1243609,
1243617,
1243621,
1243662,
1243665,
1243666,
1243670,
},
["Widget Test"] = {
1243626,
},
["Barragem de Impactos Mentais"] = {
1243639,
1243642,
},
["Coletar Saco de Dormir dos Grômulos"] = {
1243650,
},
["Coletar Cadeira de Madeira Robusta Alta"] = {
1243651,
},
["(DNT) NPC Ride Vehicle"] = {
1243652,
},
["Golpes Hábeis"] = {
1243658,
},
["Voz Ressonante"] = {
1243660,
},
["Trigger Visual [DNT]"] = {
1243661,
},
["Echo Charging FX [DNT]"] = {
1243664,
},
["Maldição Perene"] = {
1243673,
1243674,
},
["Caçada: Os Caça-almas"] = {
1243675,
},
["Caçada: Rei do Nexus Salhadaar"] = {
1243676,
},
["Caçada: Tece-forja Araz"] = {
1243677,
},
["Caçada: horrores da forja"] = {
1243678,
},
["Caçada: Dimensius, que Tudo Devora"] = {
1243679,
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
["Caçada: Fian'dhar"] = {
1243684,
},
["Bolsa de Brasões Aurorais do Veterano"] = {
1243685,
1272085,
},
["Algibeira de Brasões Aurorais do Campeão"] = {
1243686,
},
["Pacote de Brasões Aurorais do Herói"] = {
1243687,
},
["Espaço Estilhaçado"] = {
1243689,
1243690,
1243692,
1243693,
1243694,
},
["Fragmento Espacial"] = {
1243695,
1243696,
1243697,
1243698,
1243699,
},
["Quebra de Égide"] = {
1243707,
},
["[DNT] Jump Charge - Kicked"] = {
1243708,
1248024,
},
["Poção da Arcanista"] = {
1243710,
1266554,
1326902,
1326922,
1329662,
},
["<DNT> Despawn Target"] = {
1243716,
},
["Esporos Instáveis"] = {
1243725,
1243727,
1244177,
1245336,
1245337,
1245383,
},
["Esporonado"] = {
1243728,
1243737,
},
["Dardo de Luz"] = {
1243733,
},
["Título: Definitivamente não É um Sectário"] = {
1243738,
},
["Tremor Suspensivo"] = {
1243743,
},
["Fingir de Morto Permanente (Dessaturado, Dissolver do Caos)"] = {
1243745,
},
["Camada Escorregadia"] = {
1243751,
1243752,
},
["Abismo Voraz"] = {
1243753,
1243766,
1243795,
1243825,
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
["Visão de Halazzi"] = {
1243762,
1243764,
},
["Caçadores de Esporos"] = {
1243763,
},
["[DNT] Argus Campaign Skip"] = {
1243767,
},
["Small Test Memento"] = {
1243778,
},
["Cerca Gnômica"] = {
1243780,
},
["Poste de Cerca Gnômico"] = {
1243783,
},
["12.0 Delves - DevouringHost01 - V01 - On Scenario Step 5 (Hufton)"] = {
1243785,
},
["[DNT] Animkit Safety (moving cancels)"] = {
1243786,
},
["Poste de Luz Gnômico Mecânico"] = {
1243788,
},
["Caixote de Moto-contínuo"] = {
1243793,
},
["Suporte de Armaria de Gnomecan"] = {
1243801,
},
["Distribuidor de Alimentos de Gnomecan"] = {
1243803,
},
["Pólen de Revigoramento"] = {
1243806,
},
["Purificação nas Águas de Har'kuai"] = {
1243809,
},
["Sair do Mecatraje de Assalto"] = {
1243816,
},
["Parápode Azhiccarano"] = {
1243818,
},
["Falar com Halazzi"] = {
1243826,
1243827,
},
["Ácaro Azhiccarano"] = {
1243828,
1243839,
1243849,
},
["(DNT) Kill Credit: Boat Destroyed (MA)"] = {
1243834,
},
["Banquete dos Ácaros"] = {
1243843,
},
["Fazendo Fogueira"] = {
1243855,
},
["Aggro Boss [DNT]"] = {
1243858,
},
["Immune to Daze [DNT]"] = {
1243865,
},
["Ruptura de Luz Caótica"] = {
1243866,
},
["Ceifa do Caos"] = {
1243873,
1243874,
1243887,
1243901,
1243904,
1243910,
1243911,
1243912,
1243915,
1245002,
},
["Chamado da General-patrulheira"] = {
1243876,
1258545,
},
["[DNT] TEMP!!! visuals"] = {
1243877,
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
["Supressão de Orbe de Energia"] = {
1243882,
},
["Tramandinga Necrótica"] = {
1243883,
},
["[DNT] H loop 1 pre"] = {
1243885,
},
["[DNT] H loop 2 pre"] = {
1243890,
},
["[DNT] H loop 3 pre"] = {
1243893,
},
["[DNT] H loop 4 pre"] = {
1243894,
},
["Tempespena Fétida"] = {
1243900,
1249474,
1249475,
1256157,
1256247,
},
["Poder Azerothiano"] = {
1243903,
1246714,
1246739,
},
["Large Test Memento"] = {
1243906,
},
["Alvo do Frenesi Arrebentador"] = {
1243914,
1243918,
1243921,
1281856,
1281857,
1295278,
},
["Clima da Invasão do Caos"] = {
1243923,
},
["Trago do Poder"] = {
1243926,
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
["[DNT] Rowdy Crowd - Periodic"] = {
1243950,
},
["[DNT] Rowdy Crowd - Missile"] = {
1243951,
},
["[DNT] Intro Conversation"] = {
1243952,
1243953,
},
["[DNT] Conversation Blocker"] = {
1243955,
},
["Putricaule da Discórdia"] = {
1243961,
},
["Fenda Resplandecente"] = {
1243963,
1243967,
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
["Fissura Resplandecente"] = {
1243987,
},
["Rachadura Cegante"] = {
1243988,
},
["Imagem Espelhada de Clone Tremeluzente"] = {
1243990,
},
["Contemple!"] = {
1243991,
1269949,
1278228,
1285957,
1285958,
},
["Pena do Escritor Inspirado"] = {
1243994,
},
["Singularidade Arcana"] = {
1244001,
},
["Materiais da Travessa do Assassino"] = {
1244005,
1259297,
},
["Ceifador Corrompido da Guarda Sombria"] = {
1244007,
1246543,
1246544,
1246545,
1246868,
},
["Portão Etéreo Caótico"] = {
1244008,
1246637,
1246649,
1246837,
1246851,
},
["Tempo de Recarga"] = {
1244009,
},
["Completion [DNT]"] = {
1244010,
},
["Target Accept Shared [DNT]"] = {
1244011,
},
["Caixote de Suprimentos K'areshi"] = {
1244013,
},
["Tazavesh, o Mercado Oculto, Modo Difícil"] = {
1244018,
},
["Brasas Imorredouras"] = {
1244019,
1244022,
1272405,
},
["[DNT] Raid Warning - It Could Be Anything"] = {
1244020,
},
["Paramentos do Guardirraiz"] = {
1244021,
},
["Conjuração Aprimorada"] = {
1244025,
},
["Manipulação Espacial"] = {
1244031,
},
["Carregamento de Caixote"] = {
1244032,
1244040,
},
["12.0 Delves - DevouringHost01 - V02 - Intro NPC: Spawn Spell (Hufton)"] = {
1244035,
},
["Clone Tremeluzente"] = {
1244038,
1244046,
1244050,
},
["Dissolução Sagrada de Saída"] = {
1244042,
1252820,
1283589,
},
["Caixote de Suprimentos dos Corretores"] = {
1244065,
},
["Bandeja de Amostras de Elixir"] = {
1244067,
},
["Inventário do Mestre da Doca"] = {
1244068,
},
["Barreira de Gelo Aprimorada"] = {
1244069,
},
["Luz do Sol Calcinante"] = {
1244070,
},
["Lamparina da Alfândega Tazaveshi"] = {
1244071,
},
["Produtos Contrabandeados"] = {
1244073,
},
["Problemix do Cartel Xy"] = {
1244074,
},
["Console de Lócus"] = {
1244076,
},
["Onda de Choque Propagante"] = {
1244077,
},
["Modelo de Ecodomo"] = {
1244081,
},
["Jaula de Energia Portátil"] = {
1244082,
},
["Vaso de Energia K'areshi"] = {
1244083,
},
["Missiva Rúnica K'areshi"] = {
1244084,
},
["Barraca Etérea"] = {
1244085,
1248030,
},
["Interpor"] = {
1244088,
1244091,
},
["[DNT] Ethereal Beam Crawler"] = {
1244089,
},
["Realinhamento Temporal"] = {
1244090,
1244092,
1244093,
},
["Óculos K'areshi Superajustados"] = {
1244099,
},
["Tinta?"] = {
1244103,
},
["Coletar Prensa de Kafa"] = {
1244104,
},
["Patuá de Aegwynn"] = {
1244105,
},
["Tecendo Seda de Mana"] = {
1244106,
},
["Patuá de Medivh"] = {
1244107,
},
["Baluarte Glacial"] = {
1244110,
},
["[DNT] Magic Paintbrush 1"] = {
1244111,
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
["Play Movie (DNT)"] = {
1244159,
},
["Olho Gigante"] = {
1244164,
1310469,
},
["Erupção do Nexus"] = {
1244165,
1244170,
},
["Revolta Entrópica"] = {
1244171,
},
["Sincronizando Poder Infinito"] = {
1244172,
},
["[DNT] Quest Completed"] = {
1244173,
},
["Promoção de Pesquisa"] = {
1244174,
1248762,
1248763,
1248764,
},
["Máscara do Mergulhador Fásico"] = {
1244178,
},
["[DNT] Orange on Head"] = {
1244180,
},
["Kristy Test"] = {
1244185,
},
["Mercenário da Umbracom"] = {
1244194,
1244195,
1244199,
1252800,
1252801,
1272902,
},
["Indumentária: Traje de Banho Atador do Caos"] = {
1244197,
},
["Dimensius, que Tudo Devora - Modo História"] = {
1244202,
},
["[DNT] Invisible model"] = {
1244206,
},
["Cerco Etéreo"] = {
1244208,
1247731,
},
["Centelha de Luz Estelar Fraturada"] = {
1244210,
},
["Disfarçando-se"] = {
1244216,
1244219,
},
["Expurgo Caótico"] = {
1244220,
},
["Sopro do Pavor"] = {
1244221,
1244225,
1255595,
1255612,
1255979,
1257842,
1280242,
},
["Gume do Devorador"] = {
1244222,
},
["Cadeirada"] = {
1244227,
},
["Ultimato Sombrio"] = {
1244229,
},
["Tormento Ondulante"] = {
1244235,
1244237,
1277769,
},
["[DNT] Magic Paint"] = {
1244242,
},
["Elekk Crivado de Trovões"] = {
1244247,
},
["Atropelar"] = {
1244249,
1244252,
1244265,
1244964,
},
["Impacto de Cerco Arcano"] = {
1244251,
1244255,
},
["Contenção Congelafundo"] = {
1244257,
1244294,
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
["Poço Insaciável"] = {
1244262,
1244263,
},
["Pesquisa Zorothiana"] = {
1244266,
},
["Mordida Ferroante"] = {
1244267,
},
["Evocar Monumento de Jade"] = {
1244268,
},
["[DNT]Sigar Respawn"] = {
1244270,
},
["[DNT] Sync"] = {
1244273,
},
["Provocar Multidão"] = {
1244274,
},
["[DNT] In Ethereal Challenge Room"] = {
1244279,
},
["Arsenal: Armamento Etéreo"] = {
1244280,
},
["Entropia Treinada"] = {
1244284,
},
["Controlador de Abocanhar"] = {
1244292,
},
["Doce Sofrimento"] = {
1244295,
},
["Montar Esquife"] = {
1244304,
},
["Conduíte Fásico"] = {
1244306,
1250111,
},
["Energia Torrencial"] = {
1244308,
1244309,
1244311,
1244313,
1290703,
1290704,
},
["Butler [DNT]"] = {
1244322,
},
["Projéteis Potencializados"] = {
1244329,
1277009,
},
["Corrente Solar"] = {
1244333,
1260788,
},
["Kill Credit and Ping invis bunny wearing VFX aura [DNT]"] = {
1244342,
},
["Queimaduras Eternas"] = {
1244344,
},
["Queimadura de Luz"] = {
1244345,
1244348,
},
["Arremesso Colossal"] = {
1244346,
1244366,
1252119,
1257835,
1259292,
1260733,
1261304,
},
["Portões Amaldiçoados"] = {
1244353,
1244501,
1244541,
},
["Bofetada da Maldição Sombria"] = {
1244356,
1244357,
1244359,
},
["[DNT] Test Sound Water Nova Large"] = {
1244361,
},
["Coletar Mesa de Madeira Coberta Pequena"] = {
1244372,
},
["Coletar Mesa de Madeira Robusta Pequena"] = {
1244373,
},
["Pipe Test Repro"] = {
1244375,
},
["Zona Abissal"] = {
1244380,
1244390,
1244672,
},
["[DNT] Taunt Crowd - Ping"] = {
1244381,
},
["[DNT] Taunt Crowd - Override"] = {
1244382,
},
["[DNT] Taunt Crowd Circle"] = {
1244383,
},
["[DNT] Taunt Crowd - Aura Stack Credit"] = {
1244384,
},
["[DNT] Taunt Crowd - Aura Stack"] = {
1244385,
},
["[DNT] Taunt Crowd - Credit Event"] = {
1244386,
},
["Lembrança das Eras Ressoante"] = {
1244387,
},
["Lembrança das Eras Aperfeiçoada"] = {
1244388,
},
["[DNT] Digging - Enemy Spawn Warning"] = {
1244391,
},
["[DNT] Dig Bunny Aura"] = {
1244392,
},
["Ativador de Abocanhar"] = {
1244393,
},
["Desativador de Abocanhar"] = {
1244394,
},
["Ameaça Avante"] = {
1244395,
},
["[DNT] Arcane Right Hand"] = {
1244399,
},
["Seta de Balista"] = {
1244400,
1244616,
1254318,
1254320,
1254322,
},
["Impacto da Balista"] = {
1244401,
},
["Luneta do Caçador de Essência"] = {
1244402,
},
["Aetercélula Manaforjada"] = {
1244405,
1245397,
},
["Gaze Etérea Simbiótica"] = {
1244406,
1245429,
1245431,
},
["Desconfiando"] = {
1244409,
1244418,
},
["Devorador de Essência Incorpóreo"] = {
1244410,
1247205,
1247207,
},
["Réquiem da Morte"] = {
1244412,
1249615,
1249618,
1249620,
1249663,
},
["Estalo Abissal"] = {
1244413,
},
["Mana Fátuo Pervertido"] = {
1244417,
1247081,
1247297,
1247500,
1247511,
},
["Pulso Subjugante"] = {
1244419,
},
["Feitiço de Criar Estudante"] = {
1244420,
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
["[DNT] Temp Lower Aggro Radius"] = {
1244430,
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
["Guarda Sombria, a mim!"] = {
1244448,
},
["ejetar (hufton)"] = {
1244450,
},
["Medidor Social"] = {
1244454,
},
["Social Meter Drain [DNT]"] = {
1244457,
},
["Socialmente Esgotado"] = {
1244458,
},
["Devastação Aprimorada"] = {
1244460,
},
["Invocação das Sombras"] = {
1244461,
1244462,
1244464,
1244465,
},
["12.0 Delves - DevouringHost01 - V02 - Pickup and Carry: Summon (Hufton)"] = {
1244466,
},
["Núcleo de Tempestrião"] = {
1244467,
},
["As Sombras"] = {
1244472,
1250052,
1250943,
},
["Adentrar as Sombras"] = {
1244473,
1244477,
1244859,
},
["Astúcia da Pantera"] = {
1244475,
1280316,
1280352,
},
["Cusparada Nóxia"] = {
1244478,
1301104,
},
["Ecodomo Al'dani"] = {
1244479,
},
["Mãos de Lagarto"] = {
1244480,
},
["A Dog-eared Book"] = {
1244481,
},
["Descartando"] = {
1244485,
1244486,
1244491,
1244492,
},
["Erudição Man'ari"] = {
1244490,
},
["Natureza em Fúria"] = {
1244494,
1244503,
1244507,
1244508,
1244560,
1245118,
1245143,
1245149,
},
["Eco Forjado"] = {
1244502,
},
["Sombras Cambiantes"] = {
1244505,
1244509,
1244525,
1245003,
1247756,
},
["Mysterious Notebook"] = {
1244506,
},
["Drenada"] = {
1244511,
},
["Multiversal Energy Dynamics and the Murmuration Paradox"] = {
1244512,
},
["Ba'key's Aromatic Broker Cookies Recipes"] = {
1244515,
},
["From Vengeance to Void"] = {
1244517,
},
["The Facets of K'aresh"] = {
1244518,
},
["Coins: An Oath We Exchange"] = {
1244520,
},
["I Have Become Void!"] = {
1244521,
},
["<DNT> Spawn"] = {
1244526,
},
["Salpicado de Sangue"] = {
1244532,
},
["Presa Espinhenta"] = {
1244538,
},
["[DNT] Test Sound Water Bubbling Channel Beam"] = {
1244539,
},
["[DNT] Market Adds Ping"] = {
1244540,
1244542,
},
["Desejo de Combate"] = {
1244547,
1244550,
1244553,
},
["Oferecer Estilhaços do Céu"] = {
1244548,
1244549,
1269912,
},
["Cosmetic - Combat Knockdown Self"] = {
1244554,
},
["Cusparada Caótica"] = {
1244556,
},
["[DNT] Test Sound Water Channel Omni"] = {
1244558,
},
["[DNT] Become  Hostile"] = {
1244559,
},
["Solo Infeccioso"] = {
1244563,
},
["Inoculação de Caos"] = {
1244564,
},
["[DNT] Test Sound Water Channel Beam"] = {
1244568,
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
["[DNT] Test Sound Water Bubbling Bolt Medium"] = {
1244593,
},
["Nota Guinchante"] = {
1244596,
},
["Esporos Promissores"] = {
1244614,
},
["Vidro Caótico"] = {
1244617,
},
["Dizimar!"] = {
1244620,
},
["Fratura Rúnica"] = {
1244623,
},
["Colhendo Cuidadosamente"] = {
1244624,
},
["Luz Florescente"] = {
1244628,
},
["Impacto Sonoro"] = {
1244630,
1244633,
1244634,
},
["[DNT] Test Sound Water Boiling State Medium"] = {
1244635,
},
["Caçadores Radiantes"] = {
1244660,
},
["[DNT] Test Sound Water Bubbling State Medium"] = {
1244669,
},
["Cosmetic - Petalwing Kidnap Child"] = {
1244670,
},
["Montar Falcostruz Selado"] = {
1244807,
},
["Sopro Fétido"] = {
1244834,
1258594,
},
["Volta da Vitória"] = {
1244862,
},
["Estabilizador do Caos"] = {
1244869,
},
["Muco do Caos"] = {
1244870,
1244888,
},
["Sinalizador do Salvador"] = {
1244878,
1244893,
1245367,
1245368,
1245369,
1270083,
1270102,
1280173,
},
["Tenazes do Moldador de Enxertos"] = {
1244880,
1277820,
},
["Martelo do Moldador de Enxertos"] = {
1244881,
1277821,
},
["Cinzel do Moldador de Enxertos"] = {
1244884,
1277822,
},
["Louros Etéreos"] = {
1244887,
},
["Chamado do Espreitador Dimensional"] = {
1244892,
},
["Early Death Transition [DNT]"] = {
1244894,
1244898,
},
["Grânulo de Caos Puro"] = {
1244895,
},
["<DNT> Scale Aura"] = {
1244899,
},
["Golpe Violento!"] = {
1244901,
1277825,
},
["<DNT> Missile to Trigger scale"] = {
1244903,
},
["VO Testing"] = {
1244904,
},
["Ferida Rúnica"] = {
1244906,
1244910,
},
["Glaive Rúnica"] = {
1244907,
1270858,
},
["Cinzel Empalador"] = {
1244914,
1277824,
},
["Rasgo do Moldador de Enxertos"] = {
1244919,
1277823,
},
["Rapidez Destrutiva"] = {
1244928,
},
["Diário de Campo de Geólogo"] = {
1244930,
},
["Lista de Pequenos Prazeres"] = {
1244932,
},
["Assusta-estudante"] = {
1244935,
},
["Reevaluate Quest [DNT]"] = {
1244937,
1244957,
1316611,
},
["Grânulo de Energia Primeva"] = {
1244939,
},
["Grânulo de Luz"] = {
1244940,
},
["Ira de Alythessa"] = {
1244941,
1244947,
},
["Evocar Shadra"] = {
1244946,
1244949,
1282655,
},
["Quiet Suicide [DNT]"] = {
1244950,
1244975,
},
["Coletar Porta Entalhada Elegante"] = {
1244954,
},
["Coletar Treliça de Vinha-do-bosque Élfica"] = {
1244955,
},
["Shadra [DNT]"] = {
1244961,
},
["[DNT] Luke Test AT Create"] = {
1244968,
},
["Coletor de Anomalias"] = {
1244969,
1244971,
1244973,
},
["Batida do Charco do Medo"] = {
1244974,
},
["Marca de Ruvaraad"] = {
1244977,
1244983,
1244990,
},
["Projétil de Anomalia"] = {
1244984,
1244995,
1245014,
},
["Dummy - Can Siphon [DNT]"] = {
1244987,
},
["Convocar um Marcelo da Tempestade"] = {
1244991,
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
["Astúcia do Andarilho"] = {
1245025,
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
["Tentáculos Enfermos"] = {
1245044,
},
["[DNT] Despawn Sporbits"] = {
1245060,
},
["[DNT] Boss Whirlwind Cosmetic"] = {
1245061,
},
["Relic 04 - Area Trigger - Manifestation Discordance - 5 yards [DNT]"] = {
1245065,
1285014,
},
["Relic 04 - Area Trigger - Manifestation Discordance - 2.5 yards [DNT]"] = {
1245066,
1285015,
},
["Discordância de Manifestação"] = {
1245071,
},
["[DNT] Underwater Walking"] = {
1245082,
},
["Olhovil Duradouro"] = {
1245090,
1245094,
1245116,
1245122,
1245163,
1245166,
1246913,
1246915,
},
["Poça de Tinta"] = {
1245091,
},
["Chefe Etéreo"] = {
1245096,
1245097,
1245169,
},
["Cosmetic - Haranir Reading Scroll"] = {
1245098,
1277285,
},
["[DNT] Painter Green"] = {
1245099,
},
["[DNT] Painter Random Picker"] = {
1245100,
},
["[DNT] Painter Purple"] = {
1245101,
},
["[DNT] Painter Blue"] = {
1245105,
},
["Show Aura [DNT]"] = {
1245115,
},
["[DNT] Painter Yellow"] = {
1245121,
},
["[DNT] Painter Red"] = {
1245124,
},
["[DNT] Placement"] = {
1245125,
},
["[DNT] Painter Monotone"] = {
1245127,
},
["[DNT] Painter Orange"] = {
1245128,
},
["[DNT] Painter Black"] = {
1245129,
},
["[DNT] Ping Blooming Corpse"] = {
1245133,
},
["Dispositivo Arcano Improvisado"] = {
1245134,
1245136,
1245137,
1283876,
1283877,
1283899,
1284488,
},
["[DNT] Hey, Free Artifact Weapon!"] = {
1245139,
},
["[DNT] Entry Door - Spawn Visual"] = {
1245144,
},
["Ódio Fraturador de Mentes"] = {
1245148,
1245637,
1246378,
},
["Long Damage Visual Area Trigger"] = {
1245152,
1245170,
1245176,
1245179,
1245195,
1245196,
},
["Caos Assolador"] = {
1245153,
1245155,
},
["Grande Entrada de Ky’veza"] = {
1245156,
},
["Arrebentação Saltitante"] = {
1245157,
},
["[DNT] Shell reward"] = {
1245159,
},
["Natureza Predatória"] = {
1245173,
1245174,
1245178,
1245180,
},
["Grânulo Negro"] = {
1245177,
1249847,
1249849,
1249850,
1250089,
1250102,
1250236,
1250246,
1250248,
1250755,
1250759,
1260614,
1260620,
1261052,
1261053,
1265760,
1266327,
},
["Podridão Opressora"] = {
1245181,
1271960,
},
["[DNT] Combat Keeper"] = {
1245182,
},
["[DNT] Reinforced Barrier"] = {
1245184,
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
["Carregando Efígies Amaldiçoadas"] = {
1245204,
},
["Corcel Santificado do Cavaleiro Sem Cabeça"] = {
1245205,
},
["[DNT] Bonus Collection - Player Choice"] = {
1245209,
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
["Peçonha Viscosa"] = {
1245286,
},
["[DNT] Spawn LFR/N loop 1"] = {
1245293,
},
["[DNT] Spawn LFR/N loop 2"] = {
1245294,
},
["[DNT] Spawn LFR/N loop 3"] = {
1245295,
},
["[DNT] Spawn LFR/N loop 4"] = {
1245296,
},
["[DNT] LFR/N loop 1 pre"] = {
1245297,
},
["[DNT] LFR/N loop 2 pre"] = {
1245298,
},
["[DNT] LFR/N loop 3 pre"] = {
1245299,
},
["[DNT] LFR/N loop 4 pre"] = {
1245300,
},
["Oblívio Avassalador"] = {
1245305,
1275058,
1275625,
},
["Long Damage Visual Area Trigger Mythic"] = {
1245307,
1245316,
1245317,
1245319,
},
["Águas Agitadas"] = {
1245323,
1245328,
},
["Track Pets"] = {
1245326,
},
["Ativador de Treco"] = {
1245329,
1245331,
1245334,
1245335,
},
["Vindicação Gloriosa"] = {
1245332,
1245339,
1245353,
},
["[DNT]Relocator Visual - Circle"] = {
1245349,
},
["[DNT]Relocator Visual - Square"] = {
1245350,
1245352,
},
["[DNT]Relocator Visual - Triangle"] = {
1245351,
},
["Visão de Santidade"] = {
1245354,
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
["Punção Primitiva"] = {
1245362,
},
["Desafiando para um \"Treino\""] = {
1245366,
},
["Pé-de-brisa Turrão"] = {
1245370,
},
["[DNT] Override Spells"] = {
1245373,
},
["Caçador Arcano"] = {
1245376,
},
["[DNT]Portal Teleport"] = {
1245379,
},
["[DNT]DespawnRelocators"] = {
1245380,
},
["Trapeira de Floraluz"] = {
1245387,
},
["Talho do Inferno"] = {
1245388,
1245389,
},
["[DNT] Summon Petalwing"] = {
1245390,
},
["<DNT> Totem"] = {
1245399,
},
["Pipe Test Repro Copy 1"] = {
1245401,
},
["Pipe Test Repro Copy 2"] = {
1245403,
},
["Grow +30% [DNT]"] = {
1245407,
},
["Grow +60% [DNT]"] = {
1245408,
},
["Grow +90% [DNT]"] = {
1245409,
},
["Lançamento Reverso de Montaria Assento 1 (ID da String de Alvo de Sequestro)"] = {
1245415,
},
["[DNT] Roamer Noise"] = {
1245419,
},
["Campo de Penumbra"] = {
1245420,
1245421,
},
["12.0 Delves - DevouringHost01 - V03 - Bomb: Summon (Hufton)"] = {
1245426,
1284476,
},
["[NYI] New Talent Pending"] = {
1245427,
},
["Spawn in VFX"] = {
1245432,
},
["[DNT] K'aresh Fox Noise"] = {
1245435,
},
["Invadiu"] = {
1245436,
},
["Pedra do Caos K'areshi"] = {
1245440,
},
["[DNT] Flying Timer"] = {
1245441,
},
["[DNT] Perma Portal Visual"] = {
1245442,
},
["Enviar Ping para Errante Celestial"] = {
1245444,
1245445,
},
["Devastação Corrompida"] = {
1245446,
1245452,
1245462,
1245486,
1245541,
1272607,
1282856,
},
["<DNT> Summon Skeleton"] = {
1245448,
},
["(DNT) Knockback Self - Forward + Kill"] = {
1245449,
},
["[PH] Shieldbloom"] = {
1245454,
},
["Estouro de Pragósporo"] = {
1245456,
},
["[DNT] Holy Missile to Boss"] = {
1245457,
1245459,
},
["Move Cover Spell (DNT)"] = {
1245461,
},
["Move Forward 02 (DNT)"] = {
1245463,
},
["Move Forward03  (DNT)"] = {
1245464,
},
["Move Forward 04 (DNT)"] = {
1245465,
},
["Esporo-bomba"] = {
1245466,
1245468,
1245665,
1248033,
1248057,
1248067,
1248068,
},
["Preço do Retalhador"] = {
1245470,
1245523,
},
["[DNT] Boss Jump Charge"] = {
1245471,
},
["Bagateado!"] = {
1245472,
},
["<DNT> Summon Totem"] = {
1245473,
1245475,
},
["Agressão de Erus"] = {
1245477,
1245561,
},
["Lodo Feculento"] = {
1245482,
},
["12.0 Delves - DevouringHost01 - V03 - Delayed Cancel Aura P2 (Hufton)"] = {
1245487,
},
["Lente Focalizadora"] = {
1245490,
},
["Rugido Feral"] = {
1245492,
1245505,
},
["Corrente de Éter"] = {
1245498,
},
["Cosmetic - Alpha State 0% - W/Sound"] = {
1245501,
},
["Verificação de Chute do Sol Nascente"] = {
1245502,
},
["Verificação de Chute Giratório da Garça"] = {
1245503,
},
["Verificação de Chute Blecaute"] = {
1245504,
},
["Verificação de Palma do Tigre"] = {
1245506,
},
["Poção de Aceleração de Wenalo"] = {
1245507,
},
["Bônus de Maestria"] = {
1245513,
},
["Elixir de Finesse de Ilomai"] = {
1245515,
},
["Unguento Crítico de Nayeli"] = {
1245516,
},
["Voador do Caos Escarlate"] = {
1245517,
},
["Lower Move (DNT)"] = {
1245518,
},
["Upper Move (DNT)"] = {
1245519,
},
["[DNT] Haranir Children Buffs - Pick One"] = {
1245520,
},
["Send Nayeli's Buff Event (DNT)"] = {
1245525,
},
["Send Shao'mal's Buff Event (DNT)"] = {
1245526,
},
["Send Ilomai's  Buff Event (DNT)"] = {
1245527,
},
["Send Wenalo's  Buff Event (DNT)"] = {
1245528,
},
["Periodic Tap List Ping (DNT)"] = {
1245532,
},
["[DNT] Culling Malganis Convo Trigger - Conversation"] = {
1245533,
},
["[DNT] Culling Malganis Convo Trigger"] = {
1245534,
},
["Putrefação da Mente Fúngica"] = {
1245537,
},
["Move Right (DNT)"] = {
1245540,
},
["TIme to Move (DNT)"] = {
1245545,
},
["Reiniciar Energia"] = {
1245546,
1292777,
},
["Move Aura (DNT)"] = {
1245547,
},
["Marcado pela Penumbra"] = {
1245554,
1283711,
1283712,
},
["[DNT] Boss Emerge"] = {
1245555,
},
["[DNT] Player Jump Charge"] = {
1245556,
1245557,
},
["[DNT] Pyrotechnic Bunny Aura"] = {
1245558,
},
["[DNT] Pyrotechnic Effect"] = {
1245560,
},
["Memória Cristalizada"] = {
1245562,
1245566,
1245831,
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
["12.0 Delves - DevouringHost01 - V03 - Bomb: Spawn Spell (Hufton)"] = {
1245564,
},
["Unhas Dilacerantes"] = {
1245565,
},
["[dnt] Meat to Cauldron"] = {
1245571,
},
["Cancelar Armas"] = {
1245589,
},
["Extrato Torturante"] = {
1245592,
1252451,
},
["[dnt] Signal Meat to Cauldron"] = {
1245600,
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
["Kill Credit to Demon Creator (DNT)"] = {
1245620,
},
["Corantes do Vento"] = {
1245621,
},
["Pressão de Pó"] = {
1245629,
},
["Ventania de Sanguispinho"] = {
1245635,
},
["Rajada de Lírio de Mana"] = {
1245636,
},
["Ventos Argênteos"] = {
1245642,
},
["Insanidade Arcana"] = {
1245643,
},
["Presa de Ezzorak"] = {
1245645,
1245647,
1245652,
1264892,
1280355,
},
["[DNT] Fill Reliquary"] = {
1245648,
},
["Vamos Montar!"] = {
1245649,
},
["Cancel Saddled Up [DNT]"] = {
1245650,
},
["Subjugar Monstruosidade"] = {
1245651,
},
["Desmantelando"] = {
1245653,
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
["Embalo de Caçador"] = {
1245658,
},
["Hawkstrider Vehicle - Ping Self and Summons [DNT]"] = {
1245661,
},
["Esporos-bomba"] = {
1245662,
},
["Reverse Cast Taplist (DNT)"] = {
1245663,
},
["Regurgitar Kobold"] = {
1245667,
1245715,
},
["[Do not use]Soulweave Chrysalis"] = {
1245670,
},
["[Do not use][DNT]Machine go LT Mage"] = {
1245676,
},
["[DNT]time to spawn LT Mage"] = {
1245678,
},
["[DNT] Post-Wave Transition"] = {
1245679,
},
["Fractillus"] = {
1245688,
},
["[dnt] Mushrooms to Cauldron"] = {
1245691,
},
["Esporos Vorazes"] = {
1245696,
1245700,
1245702,
},
["Visão do Aln"] = {
1245698,
1264920,
1266686,
},
["Visual da Pedra Rúnica"] = {
1245699,
},
["[dnt] Signal Mushroom to Cauldron"] = {
1245701,
},
["Mortalha-de-Aln"] = {
1245727,
1270820,
1276114,
},
["Penas Corrompidas"] = {
1245728,
1245771,
1263436,
1263442,
},
["[Do not use]Final Offering"] = {
1245730,
},
["[DNT] Unstoppable Charge"] = {
1245731,
},
["Clone [DNT]"] = {
1245733,
},
["[DNT]Multi-Interrupt Initial Teleportation"] = {
1245744,
},
["Perto da Exaustão"] = {
1245745,
},
["Carne Lodosa"] = {
1245746,
},
["Energia de Pó-de-aln"] = {
1245748,
},
["Cabeçada de Praga"] = {
1245749,
},
["Lente da Singularidade"] = {
1245750,
},
["Play Client Scene (DNT)"] = {
1245755,
1245783,
},
["[DNT] In Reality"] = {
1245762,
},
["Comando Sangrento"] = {
1245767,
1245779,
},
["Dívida de Sangue"] = {
1245769,
1310372,
},
["Ruptura de Pragarraiz"] = {
1245772,
1245780,
1245790,
1245791,
},
["Podridão do Caos"] = {
1245773,
},
["Fúria do Asporo"] = {
1245774,
},
["[DNT]Technique Enabling Aura"] = {
1245776,
},
["Shadowy Fingers [DNT]"] = {
1245777,
1268902,
},
["Eco da Predação"] = {
1245792,
1245794,
1245795,
1246140,
1284079,
},
["[DNT] Lucia Yanks Player"] = {
1245793,
1245849,
},
["Evocar Cria da Aparição"] = {
1245796,
1270080,
},
["[dnt] Snack to Ground"] = {
1245797,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Decor_Pillow01_Destroyed.m2"] = {
1245802,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_BeanBag01_Destroyed.m2"] = {
1245803,
},
["Saída do Ringue"] = {
1245825,
1245826,
1247670,
},
["Desafiando"] = {
1245827,
},
["Orbe Cósmico"] = {
1245829,
1245841,
1245851,
1255897,
},
["Generic: Camera Shake with Rumble Sound (Hufton)"] = {
1245833,
},
["[dnt] Snack to Player"] = {
1245836,
},
["Escolha de Pedra Rúnica"] = {
1245837,
1245938,
1245939,
1245941,
1245943,
},
["[dnt] Summon Snack Emitter"] = {
1245838,
},
["[DNT] Moldering Fighter Explosion"] = {
1245840,
},
["Essência Canibalizada"] = {
1245842,
1245844,
1255546,
1280655,
},
["Escombros Desmoronantes"] = {
1245846,
},
["Zah'ran"] = {
1245850,
1272093,
1296394,
},
["[DNT] Cancel Aura + Clear Tracking Quest"] = {
1245853,
},
["Essência de Pó-de-aln"] = {
1245857,
1245919,
1254839,
1254959,
1262694,
1263026,
},
["[DNT] Flag Bunny"] = {
1245862,
},
["[DNT[ Summon Manifestations"] = {
1245864,
1245886,
1245914,
1249525,
},
["Pegar (Parte 1)"] = {
1245865,
1303834,
},
["Pegar (Parte 2)"] = {
1245866,
},
["Matéria Orbitante"] = {
1245874,
1245925,
1246001,
},
["Sendo Evocado"] = {
1245875,
},
["Catch Part 1 (Reverse Cast 2) (DNT)"] = {
1245878,
},
["Catch Part 2 (Reverse Cast 1) (DNT)"] = {
1245879,
},
["Indumentária: Coleção Gélida do Cavaleiro"] = {
1245880,
},
["Bênção Menor de Halazzi"] = {
1245881,
},
["Bênção Menor de Jan'alai"] = {
1245884,
},
["Bênção Elevada de Halazzi"] = {
1245885,
},
["Consolação"] = {
1245891,
1245923,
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
["Lançar Estilhaços do Céu"] = {
1245915,
},
["Poder da Rompenoite"] = {
1245916,
1254007,
},
["Desagregação"] = {
1245922,
},
["Cápsula de Harmonização"] = {
1245927,
1245936,
1245942,
},
["Derrota"] = {
1245929,
},
["Play Air Battle Scene (DNT)"] = {
1245930,
},
["[DNT] Leap Timer"] = {
1245931,
},
["[dnt] Fidoficus Eats Snack"] = {
1245933,
},
["Ato de Serviço"] = {
1245937,
},
["[DNT] Aln'sharan's Call"] = {
1245946,
},
["Limites Desatados"] = {
1245947,
},
["Bênção Efêmera"] = {
1245950,
},
["Montar Kalgorg"] = {
1245953,
},
["[DNT] Loot Spore - Spawn Warning"] = {
1245966,
},
["[DNT] Change Research Preferences"] = {
1245970,
},
["Cruzada Audaz"] = {
1245979,
1246042,
1246142,
},
["Esferas Explosivas"] = {
1245980,
1245997,
1245999,
1246002,
},
["[DNT] NPC Ride Kalgorg"] = {
1245990,
},
["Travessa de Minas e Queijo de Dornic"] = {
1245993,
},
["Tijolo Queijoso da Hospitalidade Terrana"] = {
1245994,
},
["Pão de Mina Fatiado de Dornic"] = {
1245995,
},
["Ecos"] = {
1245996,
},
["Destrancando Arca Escondida"] = {
1246003,
},
["Arcane Portal [DNT]"] = {
1246004,
},
["Follow the Echo [DNT]"] = {
1246005,
},
["Brasa de Luz"] = {
1246008,
},
["Brasa Caótica"] = {
1246009,
},
["[DNT] Kill Manifestations"] = {
1246013,
},
["[DNT] Inside House Interior"] = {
1246018,
},
["Perdendo Massa"] = {
1246020,
},
["Perdendo Poder"] = {
1246021,
},
["Derramamento Harmonizado"] = {
1246022,
},
["Cria Estilhaçada"] = {
1246025,
},
["Push Loot Farstrider Rec (DNT)"] = {
1246034,
},
["Indumentária: Coleção Macabra do Cavaleiro"] = {
1246036,
},
["Laceração Purulenta"] = {
1246038,
},
["Indumentária: Coleção Flamejante do Cavaleiro"] = {
1246039,
},
["Indumentária: Coleção Santificada do Cavaleiro"] = {
1246041,
},
["Abastecer"] = {
1246044,
1246048,
},
["Abastecimento Ômega"] = {
1246053,
},
["Quintessência"] = {
1246056,
1246094,
1246463,
1260753,
1261182,
},
["Unicorn Storybook Missile [DNT]"] = {
1246057,
},
["[DNT]Trigger protect soul"] = {
1246058,
},
["[dnt] Local 05 - Q02 - Extra action button aura - Bone"] = {
1246060,
},
["Comando: Exercer Dominância"] = {
1246061,
1246164,
1246253,
},
["Arma de Haste Abissal"] = {
1246065,
1246068,
},
["Tornado de Aço Abissal"] = {
1246066,
1246067,
},
["Coletar Janela de Suramar"] = {
1246069,
},
["Coletar Barraca Externa Shal'dorei"] = {
1246070,
},
["[DNT] Moldering Fighter Aura"] = {
1246073,
},
["Coletar Cabeça de Dragão Esquelético do Tirocerto"] = {
1246075,
},
["Fúria de Luaprata"] = {
1246078,
1246079,
1246080,
},
["Push Loot Blood Knight Rec (DNT)"] = {
1246081,
},
["Quartel-general do Imersor"] = {
1246082,
1251977,
},
["Push Loot Magister Rec (DNT)"] = {
1246083,
},
["Triple Cast Rec Loot (DNT)"] = {
1246084,
},
["Fragmento de Cristal"] = {
1246085,
1246093,
1246095,
1246096,
1246097,
1246098,
},
["[DNT] Summon Chunks"] = {
1246090,
},
["Cosmetic - Void Teleport Away"] = {
1246091,
},
["Lealdade"] = {
1246099,
1247773,
},
["Incrementando"] = {
1246103,
1309596,
1309597,
},
["Portal Advert (DNT)"] = {
1246107,
1246109,
},
["Sinalizar para Vereesa"] = {
1246110,
},
["Cancel Extra Action Button [DNT]"] = {
1246111,
},
["Cleanup After Cutscene BSH [DNT]"] = {
1246114,
},
["Play Cutscene BSH [DNT]"] = {
1246115,
},
["A Chama Sem Eco"] = {
1246116,
1246220,
1246251,
1255177,
},
["Admoestação da Luz"] = {
1246117,
1246121,
},
["Gerente do Evento de Morte"] = {
1246119,
},
["Estase de Suramar"] = {
1246123,
},
["Quartzo Guinchante"] = {
1246124,
},
["[DNT]Waystone Visual"] = {
1246125,
},
["Chamado de Ohn'ahra"] = {
1246126,
},
["[DNT] Call for Help"] = {
1246127,
},
["Chamado da Floração"] = {
1246128,
},
["12.0 Delves - Lightbloom - NPCs Interact - Ad on Aura: Talk & Talk (Hufton)"] = {
1246129,
},
["Penalidade do Clone Sombrio"] = {
1246130,
},
["Chamado de Al'Akir"] = {
1246131,
},
["Mortalha da Fissura"] = {
1246132,
},
["Florescer Floral"] = {
1246141,
},
["Toque do Oblívio"] = {
1246143,
1246145,
},
["Remover Vínculo"] = {
1246144,
},
["Armadura de Espinhos"] = {
1246146,
1246147,
1260798,
1260799,
},
["Revolta de Pó-de-aln"] = {
1246149,
1246654,
1246827,
1246829,
1246831,
1262289,
1262303,
1262305,
1262410,
1262422,
1266835,
1268920,
1282001,
1282073,
1282074,
1282137,
},
["Bruma Curativa"] = {
1246150,
},
["Evocar Za'hran"] = {
1246153,
1247674,
1247675,
1247676,
1247677,
1269552,
},
["Trama de Raiz-selvagem"] = {
1246154,
1246156,
1246157,
1263711,
1263714,
1263720,
1263741,
1263759,
},
["Repossuído"] = {
1246159,
},
["[dnt] Local 05 - Q02 - Extra action button aura - Elves"] = {
1246163,
},
["Bravura Fumegante"] = {
1246166,
},
["Efígies Ardentes"] = {
1246170,
1246177,
1257901,
},
["[DNT] Lucia Kalgorg Beam"] = {
1246171,
},
["Aura de Retribuição"] = {
1246172,
1246173,
1246174,
1264582,
1264765,
},
["Desvelamento Entrópico"] = {
1246175,
1247907,
1254018,
1254019,
},
["Eco de Memória"] = {
1246176,
},
["Manter Eco de Memória"] = {
1246178,
},
["Play Ship Cannons Scene (DNT)"] = {
1246180,
},
["Coletar Boneco-alvo de Pandaren"] = {
1246181,
},
["Aura de Recomposição"] = {
1246184,
1246221,
},
["Portal Tremeluzente Ativado"] = {
1246187,
},
["Relic 04 - Attune to the Echoless Flame (CHANGE TO START MINI-GAME!) [DNT]"] = {
1246189,
},
["Cosmetic Belf Wine Glass"] = {
1246205,
},
["Estalo Brutal"] = {
1246209,
},
["Açoite Raiz"] = {
1246212,
},
["Quebra Gelo"] = {
1246216,
},
["Estalo de Mana"] = {
1246217,
},
["Pavor Súbito"] = {
1246218,
},
["Queimadura Umbrática"] = {
1246219,
},
["Estática Reverberante"] = {
1246222,
},
["Sussurros Lancinantes"] = {
1246223,
},
["Tempestades Sufocantes"] = {
1246226,
},
["Vinhas Espinhosas"] = {
1246228,
},
["Geada Lancinante"] = {
1246232,
},
["Suplício Pútrido"] = {
1246234,
},
["Vulto Fumegante"] = {
1246235,
},
["Capturabô Evocado"] = {
1246236,
},
["Espreitador do Caos Evocado"] = {
1246237,
},
["Rastejante Evocado"] = {
1246238,
},
["Urso de Guerra Evocado"] = {
1246239,
},
["Tormenta Evocada"] = {
1246240,
},
["Falcodrago Evocado"] = {
1246241,
},
["Rastejante do Bosque Evocado"] = {
1246242,
},
["Cria da Luz Evocada"] = {
1246243,
},
["Aparição Caótica Evocada"] = {
1246244,
},
["Emissário do Caos Evocado"] = {
1246245,
},
["Carniçal Evocado"] = {
1246246,
},
["Manamaníaco Evocado"] = {
1246247,
},
["Saltadrusto Evocado"] = {
1246248,
},
["Sombra Evocada"] = {
1246249,
},
["[dnt] Local 05 - Q02 - Extra action button aura - Critter"] = {
1246252,
},
["[DNT] Spawn H 3 loop"] = {
1246254,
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
["Ingredient A (Steel Ingot) Visuals"] = {
1246292,
},
["Ingredient B (Water) Visuals"] = {
1246293,
},
["Ingredient C (Phoenix Feather) Visuals"] = {
1246294,
},
["Ingredient D (Wyrmdust) Visuals"] = {
1246297,
},
["AI Advert - Endeavor - Mechagon -  Mechagnome Teleport"] = {
1246310,
},
["Ação de Empurrar Definida para Visitante Gnomecânico"] = {
1246311,
},
["M3DI de Bolso"] = {
1246312,
},
["Evocar Miniequipe Médica"] = {
1246313,
},
["[dnt] Fear"] = {
1246314,
1277156,
},
["[dnt] Despawn (with Delay)"] = {
1246315,
},
["Medicalizar"] = {
1246316,
1246319,
},
["Meddy Dialogue (DNT)"] = {
1246317,
},
["Miniequipe Médica"] = {
1246320,
1246321,
},
["Holofote (Na Escala da Criatura)(50% Alfa)"] = {
1246322,
},
["Corta-fase"] = {
1246323,
1246324,
1246328,
1247713,
},
["Deslizador Dimensional"] = {
1246325,
},
["Mortificado!"] = {
1246326,
},
["First Vision Trigger"] = {
1246330,
},
["Segunda Visão"] = {
1246331,
1246449,
},
["Terceira Visão"] = {
1246332,
1246450,
},
["KC: Clues [DNT]"] = {
1246334,
},
["Evocar Médi"] = {
1246335,
},
["Apertou o Botão"] = {
1246336,
},
["[DNT] 11.2.7 - Neighborhood - Intiaitive - Mechagon - Phase Aura - (JKM)"] = {
1246337,
},
["Imersão da Horda"] = {
1246340,
},
["Imersão da Aliança"] = {
1246341,
},
["Deixar que Pessoas se Escondam"] = {
1246342,
},
["Poção Sanguefase"] = {
1246344,
1246345,
1246346,
1248290,
1248291,
1248294,
1248303,
1248308,
},
["Vínculo Caótico"] = {
1246349,
1246350,
},
["Fome do Além"] = {
1246357,
1248322,
},
["Estouro Galvânico"] = {
1246359,
},
["Manha das Ruas"] = {
1246366,
},
["[DNT]Disqualified Aura"] = {
1246368,
},
["Caçada Dimensional"] = {
1246369,
1246371,
},
["Morta'ka Contido"] = {
1246370,
},
["Despertar a Floraluz"] = {
1246372,
1246382,
1246527,
1246559,
},
["Resquícios da Conquista"] = {
1246374,
},
["Resquícios da Entropia"] = {
1246375,
},
["Lâmina Semiformada"] = {
1246376,
1257506,
},
["Coração do Devorador"] = {
1246377,
},
["Chamado da Sede de Sangue"] = {
1246381,
1246383,
1246465,
1246467,
},
["Seekers 01 (DNT)"] = {
1246420,
},
["Maculado por Floraluz"] = {
1246443,
},
["Update Interaction [DNT]"] = {
1246444,
},
["Reação Nula"] = {
1246446,
},
["Primeira Visão"] = {
1246447,
},
["Seekers 02 (DNT)"] = {
1246451,
},
["Seekers 03 (DNT)"] = {
1246452,
},
["[dnt] Void Channeling / Precast"] = {
1246459,
1270676,
},
["Talho da Fenda"] = {
1246461,
1246462,
1258401,
},
["Lâmina Lapiana"] = {
1246468,
1260787,
},
["[DNT] Remix Intro"] = {
1246470,
},
["[DNT] Apparatus Missile"] = {
1246471,
},
["Autoridade Empírea"] = {
1246481,
},
["Veredito Abrangente"] = {
1246488,
},
["Espreitador Sonoro do Filtro de Arcanomatriz"] = {
1246489,
1246511,
},
["Passo Espinhento"] = {
1246492,
},
["Cancel Holding Brew [DNT]"] = {
1246495,
1246498,
1246500,
1246501,
1246503,
1246504,
},
["Charge Straight Forward (DNT)"] = {
1246499,
},
["{DNT} Remove Extras"] = {
1246510,
},
["Serenidade Definitiva"] = {
1246517,
1250548,
1250581,
},
["Despertar das Raízes"] = {
1246518,
1246520,
},
["[DNT] Summon Cosmetics"] = {
1246519,
},
["Vehicle Casts: Saddled Up [DNT]"] = {
1246528,
},
["Vehicle Casts: Cancel Saddled Up [DNT]"] = {
1246529,
},
["Signos Arcanos"] = {
1246530,
1246531,
},
["[DNT]hit by soul orb"] = {
1246532,
},
["Unidade Entrópica"] = {
1246536,
1246537,
},
["[DNT]Ok to break the machine"] = {
1246538,
},
["Atamento do Nada"] = {
1246541,
1246542,
},
["[DNT] Object Cosmetic"] = {
1246546,
1246548,
},
["Fulminador Empíreo"] = {
1246552,
1246755,
},
["Alma Amena"] = {
1246555,
},
["Imolação Espontânea"] = {
1246556,
1292047,
},
["[DNT] Object Cosmetic - Destroyed"] = {
1246557,
},
["Abraço da Foice"] = {
1246558,
},
["[ DNT]11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - Area Aura"] = {
1246560,
},
["[DNT] 11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - Update Interactions"] = {
1246561,
},
["Dever Eterno"] = {
1246562,
},
["[DNT]Zo'phex Qualifying Aura"] = {
1246563,
},
["[DNT] Void Rift Audio"] = {
1246564,
},
["[DNT]Menagerie Qualifying Aura"] = {
1246567,
},
["[DNT]Mailroom Qualifying Aura"] = {
1246568,
},
["[DNT]Speakeasy Qualifying Aura"] = {
1246569,
},
["[DNT]Ninja Qualifying Aura"] = {
1246570,
},
["[DNT]Titan Qualifying Aura"] = {
1246571,
},
["[DNT]Pirate Dragon Qualifying Aura"] = {
1246572,
},
["[DNT] 12.1.7 GM3 - System - Arcanist"] = {
1246573,
},
["Mecabomba"] = {
1246575,
1246722,
},
["Caos Implosivo"] = {
1246576,
1246723,
},
["Rugido de Nalorakk"] = {
1246578,
1246725,
},
["Totem Condutor"] = {
1246579,
1246726,
},
["Flechas Furacórdias"] = {
1246581,
1246727,
},
["Raízes Captoras"] = {
1246582,
1246728,
},
["Congelamento Súbito"] = {
1246586,
1246732,
},
["Mana Selvagem"] = {
1246587,
1246733,
},
["Espinhos Irrompentes"] = {
1246588,
1246734,
},
["[DNT]Empowered Broker Qualifying Aura"] = {
1246590,
},
["[DNT]Aura Checks"] = {
1246606,
},
["Feixe de Luz Concentrado"] = {
1246607,
1246751,
1253690,
1253694,
1276747,
1302809,
1302811,
},
["Master EAB Control [DNT]"] = {
1246608,
},
["Trinchador Celestial"] = {
1246610,
1246758,
},
["Precisão Arcânica"] = {
1246611,
},
["Comando Verdejante"] = {
1246617,
1246618,
1255371,
1255372,
1280661,
},
["Arsenal: Armamentos do Martelo do Crepúsculo Desgastados"] = {
1246619,
},
["Muco Cáustico"] = {
1246621,
1246653,
},
["Sobrecarregando Sifão de Mana"] = {
1246622,
},
["[DNT] Control Bunny Clickable Box"] = {
1246623,
},
["Fúria da Floresta"] = {
1246628,
1246629,
1246630,
},
["Kill Credit (DNT) - chose lie"] = {
1246631,
},
["[DNT] 12.1.7 GM3 - System - Outfitter"] = {
1246633,
},
["[DNT] 12.1.7 GM3 - System - Attributes"] = {
1246635,
},
["[DNT] 12.1.7 GM3 - System - Antiquarian"] = {
1246636,
},
["[DNT] Free Captive"] = {
1246638,
},
["Ativação de Vidência"] = {
1246639,
},
["Fireball [DNT]"] = {
1246640,
},
["Ingredient D Visuals"] = {
1246644,
},
["Ping Big Bloom [DNT]"] = {
1246647,
},
["[DNT] Overload Cage - Ping Bunny"] = {
1246648,
},
["Dream Burst - Periodic [DNT]"] = {
1246650,
},
["Afetado"] = {
1246651,
},
["Elixir de Yu'relen"] = {
1246655,
},
["Lumisseiva"] = {
1246660,
1246753,
},
["Rend [DNT]"] = {
1246662,
},
["Rêmiges Infectadas"] = {
1246666,
},
["Hammer of Justice [DNT]"] = {
1246667,
},
["Holding Letter [DNT]"] = {
1246668,
},
["Poção da Concentração"] = {
1246673,
1246702,
1293868,
},
["Catalisador Sanguíneo"] = {
1246674,
},
["Tintura Enfeitiçada"] = {
1246676,
},
["Poção do Sábio"] = {
1246679,
1296729,
1331902,
},
["Cerveja Efervescente"] = {
1246688,
1251425,
},
["Poção da Energia"] = {
1246707,
1319562,
1319597,
},
["[DNT]check stack of aura visual"] = {
1246712,
},
["Voto Registrado"] = {
1246718,
},
["[DNT] Create Flower"] = {
1246721,
},
["[DNT] Breath Facing"] = {
1246743,
},
["Floating Teapot [DNT]"] = {
1246750,
},
["Maestria: Congelamento e Estilhaçar"] = {
1246752,
},
["Grilhão Mágico"] = {
1246756,
1246997,
1247000,
1247001,
},
["Precisão Arcana"] = {
1246757,
},
["Caos Residual"] = {
1246759,
},
["Medir Corrupção"] = {
1246762,
},
["Fel Dampening Ward - Apply Shader Aura"] = {
1246766,
},
["Testada Recentemente"] = {
1246770,
},
["Corrompida!"] = {
1246771,
},
["[DNT]hit by soul orb(current target)"] = {
1246772,
},
["Estilhapulso"] = {
1246775,
1250008,
},
["Chá de Brumaflora"] = {
1246776,
1247739,
},
["Coletar Mesa de Armazenamento de Vento Cortante"] = {
1246777,
},
["Voador do Caos Lazúli"] = {
1246781,
},
["Ping Corrupted Creature [DNT]"] = {
1246782,
},
["Fatiota do Galgaluz"] = {
1246785,
},
["Núcleo Estelar"] = {
1246787,
1246930,
},
["[DNT] Collecting - AICast"] = {
1246788,
},
["[DNT] Galvanic Rifle Override"] = {
1246790,
},
["[DNT] Sky Rift"] = {
1246794,
1247304,
1247308,
1247309,
1247310,
},
["[DNT] Captive Comsetic Aura"] = {
1246795,
},
["Rachadura Temporal"] = {
1246796,
},
["[DNT] Infernal Spawn"] = {
1246800,
},
["Evocando Heka'tamos"] = {
1246808,
},
["Ritual Cosmetic"] = {
1246809,
1246812,
1246814,
},
["Tomar Chá"] = {
1246810,
1249583,
1249586,
},
["Estilhaçar Aprimorado"] = {
1246811,
},
["Esporo do Caos"] = {
1246813,
},
["O 1 Anel"] = {
1246815,
},
["Armário da Invencibilidade"] = {
1246818,
},
["Magma Calcinante"] = {
1246821,
1246825,
},
["Fim da Jornada (Série 3)"] = {
1246824,
},
["Flecha Caça-joelho"] = {
1246826,
1246833,
},
["[DNT] Unstable Mixture Ping"] = {
1246828,
},
["Planta Murcha - Açoitadeira"] = {
1246830,
},
["Sapador da Guarda Sombria"] = {
1246835,
},
["Botas da Velocidade Cegante"] = {
1246841,
1246844,
},
["Sobrecarregar Barreira Arcana"] = {
1246843,
},
["[DNT] Arcane Barrier Cosmetic"] = {
1246846,
},
["[DNT]Energy"] = {
1246848,
},
["Espinheiras Florescentes"] = {
1246849,
1246852,
},
["Baralho de Muitas Coisas"] = {
1246850,
1246853,
1246854,
1246859,
},
["Fixação Falsa"] = {
1246857,
1246880,
},
["Essência da Floraluz"] = {
1246858,
1246866,
1247036,
1247160,
1308388,
},
["Fúria de Martin"] = {
1246861,
1246863,
},
["Void Elf Destroy Cannon [DNT]"] = {
1246864,
},
["Puxão de Planta Murcha"] = {
1246867,
},
["Akil'zon, Loa da Vitória"] = {
1246869,
},
["[DNT]Relocator Cooldown Aura"] = {
1246873,
},
["Jarro de Maionese Infinita"] = {
1246876,
1246879,
},
["Sobrepujar Presa"] = {
1246877,
1266249,
},
["[DNT] Talent Tree - Creat Trait Config"] = {
1246878,
1252929,
},
["[DNT] Fixating"] = {
1246883,
},
["[DNT] Ping Ent"] = {
1246885,
},
["Enormous Roar [DNT]"] = {
1246886,
},
["Impacto da Aflição"] = {
1246887,
},
["Armilaria Ren'dorei Tenebrosa"] = {
1246889,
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
["Harpa Brilhante de Águia Fênix"] = {
1246895,
},
["[DNT] Summon Spores"] = {
1246896,
},
["[DNT] Spawn Infernal"] = {
1246897,
1246900,
},
["[DNT] Infernal Check"] = {
1246899,
1246901,
},
["Picareta Sin'dorei Animada"] = {
1246902,
},
["Repositório de Postagens Ren'dorei"] = {
1246903,
},
["Vassoura Enfeitiçada"] = {
1246904,
},
["Fonte de Água Rebrilhante"] = {
1246905,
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
["Bruma Radiante"] = {
1246910,
},
["Cosmetic - Void Teleport In"] = {
1246911,
1266245,
1293822,
1296005,
1303931,
},
["Bagata Vinculante"] = {
1246914,
},
["Travesseiro de Luaprata Chique"] = {
1246919,
},
["Fade from Black - Loaded Into Wandering Isle zone [DNT]"] = {
1246920,
},
["Pilares de Infusão"] = {
1246921,
1246990,
1246991,
1246993,
1247637,
1247663,
1247664,
1247665,
1247672,
1247971,
1247972,
1250103,
1252185,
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
["Halazzi, Loa da Caçada"] = {
1246931,
},
["Jan'alai, Loa da Magia"] = {
1246932,
},
["Nalorakk, Loa da Guerra"] = {
1246933,
},
["Kurzi, Loa da Cura"] = {
1246934,
},
["Filo, Loa da Infância"] = {
1246935,
},
["Pahk, Loa das Profundezas"] = {
1246936,
},
["Tapete de Pele Sin'dorei em Alto Relevo"] = {
1246937,
},
["Prateleira de Parede Haranir Envolta em Couro"] = {
1246938,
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
["Mot'amra, Loa da Pestilência"] = {
1246944,
},
["Emissor do Arcano de Braço"] = {
1246945,
},
["Indumentária: Coleção Cerimonial dos Martelo Feroz"] = {
1246946,
},
["Indumentária: Coleção Cerimonial dos Ferro Negro"] = {
1246951,
},
["Bile Florescente"] = {
1246952,
1246953,
1260800,
1260801,
1285838,
1285883,
1285885,
1285892,
},
["Gosma Abissal"] = {
1246955,
},
["Eco Primevo"] = {
1246957,
},
["[DNT] Throw Missile"] = {
1246958,
},
["[DNT] Warp Stalker Catch"] = {
1246961,
1246964,
},
["Ping - Combinar Visgo"] = {
1246962,
},
["Mortalha Psíquica"] = {
1246965,
1246968,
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
["Vendado"] = {
1246980,
},
["Salva de Lanças Envenenadas"] = {
1246986,
1246987,
1247028,
1247030,
1253315,
1253326,
},
["[DNT] Rescue Bark - Ethereal"] = {
1247009,
},
["Emissário do Fim dos Tempos"] = {
1247010,
},
["[DNT] Rescue Bark - Void Elf"] = {
1247017,
},
["Caos em Fusão"] = {
1247018,
},
["Evocado"] = {
1247019,
},
["[DNT] Bonfire - HWT"] = {
1247020,
},
["Nova Excessiva"] = {
1247029,
},
["Em fase."] = {
1247038,
},
["Estouro Fluorescente"] = {
1247039,
},
["Desafio de Astalor"] = {
1247041,
1248063,
},
["12.0 Max - Q02a/Q02b - Quest Accept VO"] = {
1247042,
},
["Hiperinfusão"] = {
1247045,
},
["Sifão de Caos"] = {
1247046,
},
["Escudo Fluorescente"] = {
1247050,
},
["Poder da Floraluz"] = {
1247052,
},
["Foco Frígido"] = {
1247055,
},
["Gavinhas Chocantes"] = {
1247056,
1247057,
},
["Filetagem"] = {
1247064,
},
["Translocador"] = {
1247065,
1247079,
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
["Pulo Sombrio"] = {
1247078,
1247115,
1247117,
},
["Pilar de Estase"] = {
1247083,
},
["Redemoinho de Caos"] = {
1247085,
},
["[DNT] Siphon Stave Trail - West"] = {
1247088,
},
["Cone Gélido"] = {
1247090,
},
["Amortalhado em Sombras"] = {
1247091,
},
["[DNT] Siphon Stave Trail - Central"] = {
1247092,
},
["Dádiva do Tecnomante"] = {
1247093,
},
["[DNT] Siphon Stave Trail - Eastern"] = {
1247096,
},
["Pintando Mural"] = {
1247108,
},
["Fofura?"] = {
1247128,
},
["Medo?"] = {
1247129,
},
["Preces Eficientes"] = {
1247131,
},
["Ritual de Transformação"] = {
1247134,
},
["Raiz Express!"] = {
1247135,
},
["Dobrar Raízes à Vontade de Ruilla"] = {
1247148,
},
["Relic 06 - Wire Uncrossing Mini-Game 03 - Kill Credit to Player Only + Cancel Aura [DNT]"] = {
1247151,
},
["Aura do Jogador"] = {
1247155,
1293467,
},
["Arcane Manifestation Death Cosmetic"] = {
1247158,
},
["Massacrar Presa"] = {
1247161,
1247191,
},
["Void Manifestation Death Cosmetic"] = {
1247162,
},
["[DNT] Outsiders Leave"] = {
1247165,
},
["Aflição de Troco"] = {
1247167,
},
["Relic 06 - Area Trigger - Poison from Above [DNT]"] = {
1247172,
},
["[DNT]Cancel Root Dash Delivery Aura"] = {
1247173,
},
["Relic 06 - Poison from Above - Cancel Area Trigger Aura + Kill Credit with Label [DNT]"] = {
1247177,
},
["Repositório Espiritual"] = {
1247178,
},
["[DNT] Hidden Altar - Door Visual"] = {
1247184,
},
["Açoitadeira Queimada Rejuvenescedora"] = {
1247185,
},
["Flecha Lancinante"] = {
1247196,
1247197,
},
["Apaziguando a Terra"] = {
1247203,
},
["[DNT] Brew Tea"] = {
1247204,
},
["Garra Fractal"] = {
1247212,
1247213,
1247215,
},
["[DNT] Boss Channeling Visual - Wider Circle"] = {
1247222,
},
["[DNT] Siphon Stave Trail - Issam"] = {
1247223,
},
["[DNT] Om'taha to Player"] = {
1247225,
},
["[DNT] Sleeping"] = {
1247226,
},
["Dark Mojo Visual"] = {
1247228,
},
["[DNT] Bonfire - Horde"] = {
1247235,
},
["[DNT] Bonfire - Alliance"] = {
1247236,
},
["Saciar"] = {
1247244,
1247247,
1247251,
1247514,
},
["[DNT] Wastes Sparkle"] = {
1247250,
},
["Sob Proteção da Natureza"] = {
1247255,
},
["[DND] Trading Post Activity - Credit"] = {
1247256,
},
["[DNT] Burning Writ-Weaver"] = {
1247257,
},
["[DNT] Goddess' Call"] = {
1247258,
},
["[DNT] Memorial Plaque"] = {
1247259,
},
["[DNT] Cancel All Barge Auras - Quest Abandon"] = {
1247260,
},
["[DNT] Bonfire - Goodbye"] = {
1247268,
},
["[DNT] Cancel All Barge Convos"] = {
1247269,
},
["Iniciativa de Russula"] = {
1247270,
},
["Raiz do Mundo"] = {
1247271,
},
["Chamado de On'ohia"] = {
1247272,
},
["[DNT] Bonfire - Silly"] = {
1247273,
},
["Esperança do Céu"] = {
1247274,
},
["[DNT] Bonfire - Nothing"] = {
1247276,
},
["Feixe Purificante"] = {
1247282,
},
["Loucura do Trilha-tempo"] = {
1247283,
},
["[DNT] Test Targeting"] = {
1247286,
},
["Hex Guard Cosmetic - Hex Mask 01"] = {
1247292,
},
["Hex Guard Cosmetic - Tiki  Mask 01"] = {
1247293,
},
["Hex Guard Cosmetic - Tiki  Mask 02"] = {
1247294,
},
["Tambor dos Vínculos Renovados"] = {
1247311,
1247625,
1247626,
1247627,
1247628,
1247951,
1269166,
},
["Relic 06 - Accepting Guardianship 01 - Root + Client-Side Scene [DNT]"] = {
1247314,
},
["Relic 06 - Accepting Guardianship 02 - Kill Credit with Label to Player Only [DNT]"] = {
1247315,
},
["Npc Join Player Party"] = {
1247322,
1247558,
1249690,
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
["Negrinúcleo"] = {
1247370,
1247375,
},
["Escolhido de Nalorakk"] = {
1247374,
1267088,
1282836,
},
["Totem Volátil"] = {
1247376,
1247516,
1309924,
1309925,
},
["Xilema Gosmento"] = {
1247377,
1247644,
},
["Relic 06 - Root Path Client-Side Scenes [DNT]"] = {
1247380,
},
["Relic 06 - PC BattleRoar Animkit to Chase away Poison from Above [DNT]"] = {
1247388,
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
["Missão Mundial de K'aresh"] = {
1247398,
},
["[DNT]So'leah Great Vault Credit Aura"] = {
1247399,
},
["Portal para a Floresta do Canto Eterno"] = {
1247406,
},
["Portal para Z2"] = {
1247407,
},
["Portal para Z3"] = {
1247408,
},
["Portal para Z4"] = {
1247409,
},
["Portal para Diversão"] = {
1247410,
},
["Podridão de Raiz"] = {
1247411,
},
["[DNT] Brain Channel - Nature Beam"] = {
1247414,
},
["Presa Enfraquecida"] = {
1247415,
},
["Véu Vermelho, Punho Pronto"] = {
1247421,
},
["Bravura Calcinante"] = {
1247422,
},
["Consumição Nula"] = {
1247424,
},
["Aço Frio e Afiado"] = {
1247492,
},
["Fase de Agoureiro"] = {
1247502,
},
["Feixe de Floraluz"] = {
1247513,
1260803,
1285894,
},
["Raiz Torpe"] = {
1247517,
1259067,
},
["Summon Voidstalkers [DNT]"] = {
1247518,
},
["Combustão Explosiva"] = {
1247522,
1247524,
},
["Pedacinhos de Alma Robusta"] = {
1247523,
},
["Feitiçaria Esférica"] = {
1247525,
},
["[DNT] Rootways - Portal"] = {
1247530,
},
["[DNT] Rootway Burst - Portal"] = {
1247532,
},
["Glutão d'Alma"] = {
1247534,
},
["Estouro de Floraluz"] = {
1247536,
},
["Instinto Demoníaco"] = {
1247538,
},
["Refração Cristalina"] = {
1247544,
},
["Summon Voidstalkers - Portals [DNT]"] = {
1247545,
},
["Aggro Ping 50 [DNT]"] = {
1247546,
},
["[DNT] 11.2.7 Sound - Housing - Ambience - Test - Void - Enabler"] = {
1247548,
},
["[DNT] 11.2.7 Sound - Housing - Ambience - Test - Flavor - Enabler"] = {
1247552,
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
["Libertando Nádia"] = {
1247572,
},
["[DNT] Feed Tea"] = {
1247573,
},
["Clareza de Akil'zon"] = {
1247577,
1301768,
},
["Rapidez de Halazzi"] = {
1247578,
},
["Calor de Jan'alai"] = {
1247579,
1308662,
},
["Determinação de Nolarakk"] = {
1247580,
},
["Som de Descida da Arcanomatriz"] = {
1247585,
},
["[DNT] Create Bonfire"] = {
1247595,
},
["[DNT]Telekinetic Onslaught Ping"] = {
1247600,
},
["[DNT]Desaturate"] = {
1247602,
1247604,
},
["[DNT] Freedom"] = {
1247603,
},
["Fora de Combate"] = {
1247606,
},
["Onda Gravitacional"] = {
1247611,
1247612,
1250836,
1250838,
},
["Equipar Traje de Transmogrificação"] = {
1247613,
1263886,
1283376,
},
["Channel: Cosmic Void Beam to Target Base [DNT]"] = {
1247614,
},
["[DNT] Launch Housing Tutorial - 01"] = {
1247620,
},
["[DNT] Launch Housing Tutorial Aura - 01"] = {
1247621,
},
["[DNT] Housing Tutorial Tour Cred"] = {
1247622,
},
["Presente de Shadra"] = {
1247624,
1248161,
},
["Estrela num Pote"] = {
1247632,
1247681,
},
["[DNT] [Do not use] UX test break all machine"] = {
1247633,
},
["Provação de Eternus: Areias do Tempo"] = {
1247636,
1247643,
},
["Salva de Espinhos Florescentes"] = {
1247641,
1260790,
},
["Venda Sobressalente de Adarus"] = {
1247645,
1247656,
1247724,
},
["Summon Voidstalkers - Portal 1 [DNT]"] = {
1247647,
},
["Summon Voidstalkers - Portal 2 [DNT]"] = {
1247648,
},
["Summon Voidstalkers - Portals and Voidstalkers 1. Cover [DNT]"] = {
1247649,
1292528,
},
["Summon Voidstalker 1 [DNT]"] = {
1247650,
},
["Summon Voidstalker 2 [DNT]"] = {
1247652,
},
["[DNT] Capital City - Embassy"] = {
1247654,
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
["Disparo de Luminesporo"] = {
1247669,
},
["Não Está Sendo Fácil"] = {
1247671,
},
["[DNT] Taunt Crowd - On Channel Interrupted"] = {
1247678,
},
["[DNT] [Do not use] UX test break 1 machine"] = {
1247682,
},
["Punhal Espinhado"] = {
1247685,
1247746,
},
["Armadilha de Lampejo Artesanal"] = {
1247687,
1247690,
},
["Mofando"] = {
1247688,
},
["Proteger e Curar Harandar"] = {
1247696,
},
["Cálculo de Moratari"] = {
1247702,
1247705,
1247710,
},
["[DNT] Boss 2 Approach"] = {
1247703,
1247709,
1247711,
1247715,
},
["[DNT]Shadow soul Edge Glow"] = {
1247714,
},
["[DNT]Arcane soul Edge Glow"] = {
1247717,
},
["Remover Relembrança"] = {
1247718,
},
["Iniciar Relembrança de The War Within"] = {
1247722,
1247723,
1247725,
1247726,
},
["[DNT] Unit Condition Vis Test - A"] = {
1247732,
},
["[DNT] Unit Condition Vis Test - B"] = {
1247733,
},
["Cute Vote [DNT]"] = {
1247735,
},
["Scary Vote [DNT]"] = {
1247737,
},
["Geadeiro"] = {
1247743,
},
["Tempo Inclemente"] = {
1247744,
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
["Provação de Eternus: Manifestação dos Percursos Temporais"] = {
1247752,
1247755,
},
["Loucuraluzente"] = {
1247753,
1247960,
1247981,
1253902,
1253903,
1255708,
1255710,
},
["Manifestação dos Percursos Temporais"] = {
1247757,
1247758,
1247760,
1247761,
1255767,
},
["Harmonização Glacial"] = {
1247759,
},
["Desestabilizar Percursos Temporais"] = {
1247762,
},
["[DNT]Silkworm Power Bar Color"] = {
1247763,
},
["Desestabilizar o Tempo"] = {
1247764,
},
["[DNT][DO not use] UX test switch range ethereal"] = {
1247765,
},
["[DNT] Shade Pings Sideras"] = {
1247766,
},
["[DNT][DO not use] UX test switch melee ethereal"] = {
1247767,
},
["[DNT][DO not use] UX test switch LT ethereal"] = {
1247768,
},
["Ímpeto Aprimorado"] = {
1247769,
},
["Indumentária: Trouxa de Mantos Etéreos"] = {
1247772,
},
["Fim do Inverno"] = {
1247775,
1280757,
},
["Indumentária: Estoque de Faixas K'areshi"] = {
1247776,
},
["Chuva de Cometas!"] = {
1247778,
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
["[DNT] Hex Glow"] = {
1247801,
},
["Eco Pulsante"] = {
1247802,
},
["Grânulos de Caos"] = {
1247805,
1247806,
},
["Evocar Mercenário Faminto"] = {
1247811,
1247813,
1247821,
1247824,
1247866,
1247868,
},
["Explodicuspe"] = {
1247812,
},
["[DNT] Altar - Auto-Collect"] = {
1247814,
1247815,
1247817,
1247818,
1247819,
1247820,
1247822,
1247823,
1251321,
1251322,
1251575,
1251576,
},
["Eco Repulsivo"] = {
1247846,
},
["[DNT] Cancel Steward Guardian Aura"] = {
1247884,
},
["Tempo Estabilizado"] = {
1247901,
},
["[DNT] Heckle"] = {
1247903,
1247905,
1247915,
1248370,
1248371,
1248373,
},
["11.2 Delves - Ethereals01 - V03 - Energy Pipe: Uninteractable Script (Hufton)"] = {
1247906,
},
["Limpar transmogrificações atuais"] = {
1247917,
},
["Coletar Frutinhas"] = {
1247920,
1247941,
1254962,
},
["Cancel Bombing Run Clientscene [DNT]"] = {
1247927,
},
["Purifying Beam (Impact Visual) [DNT]"] = {
1247936,
},
["Açoite Umbrático"] = {
1247937,
1248006,
1248007,
1252885,
1271388,
},
["[DNT] Close to Steward"] = {
1247950,
},
["Portal para o Pináculo do Ódio"] = {
1247954,
1247959,
},
["Fardo da Derrota"] = {
1247957,
},
["Revidar Derrota"] = {
1247958,
},
["Agoureiro: Opção 1"] = {
1247961,
},
["12.0 Max Campaign - Ch 1 - Technicians Servicing Warframe"] = {
1247962,
},
["[DNT] Ping Steward - Cover"] = {
1247964,
},
["Agoureiro: Opção 2"] = {
1247968,
},
["Agoureiro: Opção 3"] = {
1247969,
},
["[DNT] Healing Wave"] = {
1247970,
},
["Lampejo de Cicatriz da Luz"] = {
1247975,
1247976,
1247984,
1255699,
1261558,
1264429,
1264439,
1264450,
1264452,
1265954,
1265960,
1265984,
1265985,
1271433,
},
["Coletar Micropoço"] = {
1247977,
1247986,
},
["Provação de Eternus: Crepúsculo do Infinito"] = {
1247979,
1247980,
},
["Zelotismo"] = {
1247982,
},
["Crepúsculo do Infinito"] = {
1247983,
},
["Espírito Revivido"] = {
1247992,
1247995,
1247996,
1248005,
},
["Assassino Motivado"] = {
1247993,
},
["Provação de Eternus: Reflexões Crepusculares"] = {
1247994,
1248051,
},
["Infusão Volátil"] = {
1247999,
1289647,
},
["Dreno de Calor"] = {
1248002,
},
["Términus Sombrio"] = {
1248009,
},
["Adepto do Lançamento Duplo"] = {
1248014,
},
["Patrulha Astral"] = {
1248015,
},
["[DNT] Lightbloom Beam"] = {
1248020,
},
["[DNT] Lightbloom Teleport"] = {
1248022,
},
["Bota de Gosma"] = {
1248023,
},
["[DNT] Log"] = {
1248025,
},
["[DNT] Test Chat Emote"] = {
1248029,
},
["Credit - Market Guardian [DNT]"] = {
1248031,
},
["Protocolo de Reparo Disponível"] = {
1248034,
},
["[DNT] Ping Thornmaw"] = {
1248036,
},
["Coletar Baú do Tesouro da Serpente das Nuvens Dourada"] = {
1248037,
},
["Escolha de Relembrança"] = {
1248038,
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
["Evocar Tomo"] = {
1248048,
1257537,
},
["Consultar o Tomo"] = {
1248049,
1255165,
},
["Quebra-orbe"] = {
1248052,
},
["Reflexões Crepusculares"] = {
1248053,
1248054,
1249912,
},
["[DNT] Massive Damage"] = {
1248056,
},
["Essência Amalgamada"] = {
1248064,
},
["Reforço de Deslocamento"] = {
1248066,
},
["Portal para o Pináculo da Mágoa"] = {
1248069,
1248075,
},
["[DNT] Bomb Spore Cosmetic"] = {
1248072,
},
["[DNT] Cancel Clientscene + Abandon Vehicle + Return"] = {
1248079,
},
["[DNT] Follow Trail 01"] = {
1248088,
},
["TransportGUID"] = {
1248092,
},
["[DNT] Reroll"] = {
1248097,
1277475,
},
["[DNT] Dagger Visual"] = {
1248098,
},
["[DNT] Dead Thornmaw Cosmetic"] = {
1248101,
},
["[DNT] Ping Bomb Spore"] = {
1248103,
},
["Ornato do Corsário Véu-de-sal"] = {
1248104,
},
["Sementino Distorcido pelo Éter"] = {
1248105,
1248107,
1248307,
},
["Extrair Fibra"] = {
1248106,
},
["Contrato de Sangue"] = {
1248108,
1248109,
1249932,
},
["[DNT] Cancel Trail 01"] = {
1248110,
},
["Singularidade Instável"] = {
1248112,
1248116,
1248121,
1248130,
1263984,
1264188,
1264191,
1282770,
},
["Portal para o Fosso do Rancor (Masmorra: Arena da Chaga do Caos)"] = {
1248113,
1248117,
},
["Espião do Crepúsculo"] = {
1248114,
1266712,
},
["Iniciar Emissário"] = {
1248118,
},
["[DNT] Cosmetic Attack"] = {
1248124,
1248125,
},
["Pagamento em Sangue"] = {
1248126,
},
["Dissolução Sagrada de Entrada + Puf"] = {
1248127,
},
["Fique um Pouco Mais – Drama Familiar"] = {
1248135,
},
["{DNT} Teleport to Northrend"] = {
1248136,
},
["Summon: Mount [DNT]"] = {
1248144,
},
["[DNT] Kill Credit for House Already Owned"] = {
1248145,
},
["[DNT] Summon Flower"] = {
1248149,
1248160,
},
["Atirar Placa"] = {
1248157,
},
["Atrapalhar Presa"] = {
1248159,
},
["O que Tem pro Almoço"] = {
1248164,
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
["[PH] Trigger Minigame"] = {
1248170,
},
["Adaga no Pescoço"] = {
1248172,
1249933,
},
["Coletar Máscara Tiki Furiosa"] = {
1248176,
1306499,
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
["[DNT] Slow Aura"] = {
1248183,
1295373,
},
["[DNT]anim swap overwrite"] = {
1248185,
},
["Teleporte: Travessa do Assassino"] = {
1248186,
1253942,
1289775,
},
["Chamar Cascasseca"] = {
1248194,
1248198,
},
["[DNT] Follow Trail 02"] = {
1248199,
},
["[DNT] Follow Trail 03"] = {
1248200,
},
["[DNT] Follow Trail 04"] = {
1248201,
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
["Veneno Cristalino"] = {
1248205,
1270889,
},
["[DNT] Scorpion Tail"] = {
1248208,
1261019,
1272451,
},
["Talho Fásico"] = {
1248209,
1248211,
},
["Teleport to Entrance (DNT)"] = {
1248212,
},
["Jurassangue"] = {
1248214,
},
["Indumentária: Clâmides Aladas da Sentinela Oca"] = {
1248215,
},
["[DNT]Littler machine on"] = {
1248216,
},
["Indumentária: Capavis Ferozes do Canisvil das Chamas"] = {
1248220,
},
["Indumentária: Plumas da Mãe Águia"] = {
1248221,
},
["Plumante"] = {
1248222,
1248731,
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
["Evocar Astre"] = {
1248227,
1248732,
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
["Ira da Atalmas"] = {
1248236,
},
["Coletar Braseiro Pendente Tauren"] = {
1248238,
},
["Quest Push"] = {
1248241,
1248242,
1248245,
1248246,
1248247,
1248248,
1248249,
1248250,
1248251,
1248252,
1248253,
1248254,
},
["Agro Próximo"] = {
1248258,
},
["[DNT] House Denied from Tocho - 01"] = {
1248265,
},
["[DNT] House Denied from Tocho - 02"] = {
1248266,
},
["[DNT] House Denied from Tocho - 03"] = {
1248267,
},
["[DNT] Housing - Tutorials - House Hunting Time Out Convo - Tocho - 01 - Guardian"] = {
1248275,
},
["[DNT] House Hunting Time Out - 01"] = {
1248279,
},
["[DNT] House Hunting Time Out - 02"] = {
1248280,
},
["[DNT] Housing - Tutorials - Clear Auras"] = {
1248284,
},
["[DNT] Brightthorn Entrance"] = {
1248285,
},
["Zarpar para Luaprata"] = {
1248297,
},
["[DNT] House Purchased"] = {
1248306,
1265354,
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
["Toque Inibidor"] = {
1248319,
1248323,
1248333,
},
["Ethereal Chest (DNT)"] = {
1248326,
},
["Coletar Planetário da Colheita Negra"] = {
1248330,
},
["Vigas da Prisão"] = {
1248332,
},
["Loom'ithar[DNT]"] = {
1248336,
},
["Dispensador Automático de Futebomba Danificado"] = {
1248340,
},
["Voar como uma Águia"] = {
1248341,
1248376,
},
["Pitched (DNT)"] = {
1248342,
},
["Landed (DNT)"] = {
1248346,
},
["[DNT] AICast - Killer Heckle"] = {
1248375,
},
["[DNT] Heckler Cosmetic"] = {
1248404,
},
["Hex Guard Cosmetic - Tiki  Mask 03"] = {
1248407,
},
["[DNT] Heckle Death"] = {
1248408,
},
["Onda Cósmica"] = {
1248418,
},
["[DNT] Haranir Allied Race Border"] = {
1248426,
},
["[DNT] Haranir Allied Race Border - Area Trigger"] = {
1248427,
},
["Erro de Impressão Tridimensional"] = {
1248428,
1248429,
},
["Mecanismo de Foguete a Biocombustível Danificado"] = {
1248431,
},
["[DNT] 11.2 Raid - Manaforge - Electric Pipe - Sound Squisher"] = {
1248441,
},
["Coletar Arandela Esfumaçada"] = {
1248448,
},
["Aura de Paz"] = {
1248451,
1248452,
1250812,
},
["[DNT] Cancel Weapon Visuals"] = {
1248454,
},
["Poder Recíproco"] = {
1248457,
},
["Sobrecarga Estelar"] = {
1248479,
},
["[DNT] Moldering Fighter Emerge"] = {
1248487,
},
["[DNT] Terrified Spectator Flees"] = {
1248488,
1248489,
},
["Pergaminho do Templo de Zin-Malor"] = {
1248495,
},
["Sinalizar para Astre"] = {
1248496,
},
["[DNT]Tank Teleport"] = {
1248499,
1248502,
1248506,
},
["Veneno do Mestre Esquecido"] = {
1248501,
1248517,
1249934,
},
["[DNT] Shotgun Visual"] = {
1248503,
},
["Brilho das Armas"] = {
1248504,
1248653,
},
["Bolsa sem Fundo de Entropia"] = {
1248507,
},
["RPE Intro Scene Done (DNT)"] = {
1248512,
},
["Gancho Estripalado"] = {
1248513,
},
["Título da Celebração Bronze: Entusiasta de Khaz Algar"] = {
1248520,
},
["Arremessar Tocha do Solstício"] = {
1248524,
},
["[DNT] Cancel Weapon Auras"] = {
1248563,
},
["Nenhuma Testemunha"] = {
1248595,
1249946,
},
["[DNT] Spores"] = {
1248596,
},
["Enviar Ping para Guardiões"] = {
1248598,
1249172,
1258567,
1265597,
},
["[DNT] Spore Fog"] = {
1248600,
},
["Efeito Secundário de Nenhuma Testemunha"] = {
1248601,
},
["Macerando Plantas do Pântano"] = {
1248608,
1248609,
1281519,
1281520,
},
["Projetor de Caos Ren'dorei"] = {
1248610,
},
["Poste de Luz Ren'dorei"] = {
1248611,
},
["Cristal Carregado de Aéter Ambiente"] = {
1248612,
},
["Miráster dos Ren'dorei"] = {
1248613,
},
["Lâmpada de Telogrus Pequena"] = {
1248614,
},
["Estrutura de Criação Ren'dorei"] = {
1248615,
},
["Orbe de Dobra Ren'dorei"] = {
1248616,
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
["[DNT] M'arla - Abandon"] = {
1248639,
},
["Catapult - Load (DNT)"] = {
1248641,
1248649,
1248657,
},
["Relic 07 - Back to your Body [DNT]"] = {
1248643,
},
["Reverência à Chama"] = {
1248648,
},
["Montar Cocar"] = {
1248651,
},
["[DNT] Sheathing/Unsheathing Test"] = {
1248658,
},
["Equipamento Fantasma"] = {
1248660,
1263310,
},
["Fila de Lançamento: Implacável"] = {
1248662,
},
["Exoesqueleto Cósmico"] = {
1248666,
1248667,
1265844,
},
["Colocando Runa"] = {
1248670,
},
["Despejar Mistura do Rito Fúnebre"] = {
1248677,
1248678,
1248679,
1249487,
1249488,
1249489,
1249490,
1249491,
1249492,
1249493,
1249494,
1249495,
1281538,
1281539,
1281541,
1281568,
1281569,
1281570,
1281575,
1281576,
1281577,
},
["Proteção Acelerante"] = {
1248689,
1271317,
},
["Comando Despótico"] = {
1248697,
1260808,
1260823,
1260835,
},
["Calcanhar do Fogo Celeste"] = {
1248704,
1248705,
1248712,
},
["Mandíbula Sugadora"] = {
1248706,
1248708,
},
["Segurando Vinho"] = {
1248707,
},
["Chamas Paradisíacas"] = {
1248716,
1316481,
1316482,
1316483,
1316484,
1316485,
},
["Soando o Alarme"] = {
1248717,
},
["Vitalidade Cósmica"] = {
1248720,
1248725,
1248729,
1248730,
1248733,
1248744,
},
["Sóis Calcinantes"] = {
1248724,
1327760,
1327761,
},
["[DNT] Decimus Conversation Choice"] = {
1248727,
},
["Catalisador Maligno"] = {
1248741,
1248742,
1282509,
1282516,
1282518,
1282525,
1282600,
1282624,
1282642,
1291736,
1294107,
1297226,
1297227,
1297291,
1297292,
1297294,
},
["Fragmentos de Luz"] = {
1248743,
},
["Punhos Avassaladores"] = {
1248747,
},
["Desvio Ciclônico"] = {
1248749,
},
["Pilha de Cronoquestões"] = {
1248769,
},
["Ímpeto Inabalável"] = {
1248774,
1248775,
},
["[DNT] Housing Tutorial Tidy Alliance Cred"] = {
1248780,
},
["Convo Trigger (DNT)"] = {
1248782,
},
["[DNT] Housing Tutorial Remove Junk Cred"] = {
1248783,
},
["Corromper o Sangue"] = {
1248785,
},
["[DNT] Housing Tutorial Tidy Complete Cred"] = {
1248788,
},
["[DNT]Tazavesh Scenario Complete Check Aura"] = {
1248789,
},
["Complete Event [DNT]"] = {
1248790,
},
["Complete Event in Favor of N [DNT]"] = {
1248791,
},
["Complete Event in Favor of J [DNT]"] = {
1248792,
},
["Eliminar Testemunhas"] = {
1248793,
},
["Personal Phase - Aura [DNT]"] = {
1248794,
},
["Estilhaço de Arcanocristal Expedito"] = {
1248795,
},
["Acordo Desfeito"] = {
1248798,
},
["[DNT] Flag Decor Tutorial Quests"] = {
1248801,
},
["Push Loot - Ethereal Energy Item [DNT]"] = {
1248804,
},
["[DNT] Container 2 Filled"] = {
1248810,
},
["[DNT] Container 3 Filled"] = {
1248811,
},
["12.0 Delves - DevouringHost01 - V01 - Injured Soldier: Leave (Hufton)"] = {
1248814,
},
["Eco Forjado no Caos"] = {
1248816,
},
["{DNT} Teleport to Magni"] = {
1248821,
},
["Punhos Flamejade"] = {
1248823,
},
["[DNT] Research Count"] = {
1248824,
},
["Ritmo Aéreo"] = {
1248833,
1248835,
},
["Câmara do Furacão"] = {
1248837,
},
["[DNT] Place Decor"] = {
1248841,
},
["[DNT] Bonfire - IR"] = {
1248850,
},
["[DNT] Bonfire - Quests"] = {
1248852,
},
["[DNT] Bonfire - Demons"] = {
1248854,
},
["[DNT] Bonfire - Power"] = {
1248855,
},
["Maldição Ourobórica"] = {
1248856,
1248858,
1248859,
1248860,
1248903,
1295825,
1295836,
1295843,
1305627,
1305628,
1305629,
1315060,
1315159,
},
["Decadência Espectral"] = {
1248857,
1253779,
1266723,
},
["Dragonas das Estrelas"] = {
1248861,
1248862,
1248864,
1248866,
1248907,
1255768,
1255771,
1255772,
1255773,
1255774,
1266529,
1266530,
1266531,
},
["Receptáculo de Gorja-letal"] = {
1248863,
1248879,
1252864,
},
["Édito do Sacrário"] = {
1248867,
1248868,
1248869,
1248870,
1248911,
1265593,
1265780,
1265915,
1265916,
1265919,
},
["Cris Entrópico Etéreo"] = {
1248871,
1248872,
1248873,
1248874,
1248915,
1266072,
1266077,
1266078,
},
["Lança Biliosa Corrosiva"] = {
1248875,
1248876,
1248877,
1248878,
1248919,
1295761,
1295762,
1305083,
1305642,
1305643,
1305644,
1315061,
1315162,
},
["Nulimaré Imóvel"] = {
1248880,
1248881,
1248882,
1248883,
1248923,
1256628,
1266533,
1266534,
1266535,
1279997,
1315480,
1315481,
1315482,
1315483,
},
["Mandato da Morte Sagrada"] = {
1248884,
1248885,
1248886,
1248887,
1248927,
1261324,
1261341,
1262359,
1262364,
1262365,
},
["Coroa de Ébano da Subjugação"] = {
1248888,
1248889,
1248890,
1248891,
1248931,
1261040,
1262376,
1262377,
1262378,
},
["Benevolência de Dundun"] = {
1248892,
1248893,
1248894,
1248895,
1248935,
1289519,
1296018,
1296019,
1296039,
1296041,
1296043,
1305673,
1305674,
1305675,
1315063,
1315183,
},
["Apanhador de Sonhos Racha-almas"] = {
1248896,
1248897,
1248898,
1248899,
1248939,
1296121,
1305682,
1305683,
1305684,
1315064,
1315185,
},
["Summon Interrupt Bot (DNT)"] = {
1248949,
1248953,
1249192,
},
["Mordida Florescente"] = {
1248950,
},
["[DNT] Eternus Advances the Timeline"] = {
1248960,
},
["[DNT] Delve Entrance Clickable"] = {
1248964,
},
["Loot + Event [DNT]"] = {
1248966,
},
["Limpar as Ruas de Dalaran"] = {
1248972,
},
["Dissipação Absoluta"] = {
1248975,
},
["[DNT] Test Interact Aura"] = {
1248978,
},
["Floreio Radiante"] = {
1248982,
1260797,
},
["Funcionando Ininterruptamente"] = {
1248984,
},
["Florada Selvagem"] = {
1248987,
1249134,
1249140,
1249142,
1249143,
1249145,
1249146,
1249147,
},
["Indumentária: Vestuário do Sectário do Crepúsculo Bem Gasto"] = {
1248993,
},
["[dnt] A Voice Inside: Voidcaster Ping"] = {
1248997,
},
["Varinha de Proporções Diminutas"] = {
1248999,
},
["Flama da Flora"] = {
1249002,
1260785,
},
["Executado"] = {
1249010,
1249022,
},
["Choque Interruptível"] = {
1249013,
1249021,
},
["Passo Eclipsante"] = {
1249014,
1249020,
1249027,
1249043,
1252875,
1261560,
},
["Golpes Elementais"] = {
1249016,
1249099,
1249161,
1249170,
},
["Grito Terrível"] = {
1249017,
1255156,
1265940,
},
["Bolinha de Raiva"] = {
1249018,
},
["Ajudante de Papai Inverno Musical"] = {
1249023,
},
["Seta Florescente"] = {
1249025,
1255324,
1260795,
},
["Interrupt Check (DNT)"] = {
1249028,
},
["[DNT] Marker: Spawned Version of Creature"] = {
1249030,
},
["Barreira Florescente"] = {
1249031,
1260796,
},
["Balanço Esquerdo"] = {
1249036,
},
["[DNT] Skyriding Area Trigger"] = {
1249038,
},
["Balanço Direito"] = {
1249039,
},
["Reset Interrupt (DNT)"] = {
1249042,
},
["Agora Cante \"Balanço Esquerdo\""] = {
1249045,
1331083,
},
["Agora Cante \"Balanço Direito\""] = {
1249049,
1331084,
},
["Force Spawn [DNT]"] = {
1249050,
},
["Ping Eagles [DNT]"] = {
1249076,
1276790,
},
["Ping Spiders [DNT]"] = {
1249080,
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
["Lançamento de Moeda Destinada"] = {
1249093,
},
["[dnt] 12.0 Z4 - Local 07 - Q02 - Quest Summons Pulse"] = {
1249096,
},
["[dnt] 12.0 Z4 - Local 07 - Q02 - Corpse Return Void Missiles"] = {
1249097,
},
["Libertar Umbric"] = {
1249098,
},
["[DNT] Summon Zul'jarra"] = {
1249101,
1249151,
1268708,
},
["Transformado!"] = {
1249104,
},
["Make Interactible - Targeted"] = {
1249109,
},
["Receber Faixas"] = {
1249111,
},
["Reset RPE Cutscene (DNT)"] = {
1249117,
},
["[DNT] Taxi"] = {
1249120,
},
["[DNT] Channel Fel Energy"] = {
1249121,
},
["[DNT] Marker: Geoffrey at the Inn"] = {
1249125,
},
["Mana Wyrm Name Override [DNT]"] = {
1249129,
},
["Enviar Ping para Zul'jarra"] = {
1249131,
},
["Remover Elmo de Nanea"] = {
1249132,
},
["[DNT] Turn Snapdragons"] = {
1249137,
},
["Aura da Bomba de Fumaça da Arena"] = {
1249139,
},
["Canalizar: Foco do Caos em Si"] = {
1249153,
},
["Raio para Canal do Meridiano"] = {
1249158,
},
["Desafinado"] = {
1249162,
},
["[DNT] Summon Om'taha for Bark"] = {
1249163,
1249164,
},
["{DNT} Teleport to Coreway"] = {
1249166,
1257533,
},
["Ativar Nalorakk"] = {
1249177,
},
["Pergaminho do Poder"] = {
1249178,
},
["Espinheiro de Floraluz"] = {
1249179,
},
["[DNT] Dummy Ping - Eagles"] = {
1249180,
},
["[DNT] Manaforge Vandals Rewards Renown Unlock"] = {
1249181,
},
["Boss Death Cosmetic"] = {
1249182,
1249184,
},
["Compactuado"] = {
1249185,
},
["Investir"] = {
1249186,
1250029,
1260446,
1270268,
1271547,
},
["[DNT] Snow Storm"] = {
1249187,
},
["{DNT} Teleport to Meadery"] = {
1249188,
},
["Bolsa Transbordante"] = {
1249190,
},
["Ruína Materializada"] = {
1249194,
},
["Echo Death Cosmetic"] = {
1249199,
1249200,
},
["Festejo do Escolhido"] = {
1249201,
1249202,
},
["Corrida ao Inevitável"] = {
1249204,
1249208,
},
["{DNT} Teleport to Taelloch"] = {
1249205,
},
["Urro Dissonante"] = {
1249207,
1255164,
},
["[DNT] Timewarped Obelisk Despawn Visual"] = {
1249210,
},
["Destino Interligado"] = {
1249215,
},
["Coletar Mapa de Patrulha do Martelo Vil"] = {
1249218,
},
["Esperança Restaurada"] = {
1249220,
},
["Submerge (DNT)"] = {
1249222,
},
["Talho Sanguinolento"] = {
1249223,
},
["Dirt Credit [DNT]"] = {
1249224,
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
["[DNT] Cloak Currency"] = {
1249244,
1249245,
},
["Revolta Sombria"] = {
1249251,
1259900,
1259903,
},
["[DNT] Lightbloom Critter"] = {
1249253,
},
["Cosmetic - SitGround and Eat Breakable (Eagle Egg, Right Hand)"] = {
1249254,
},
["Dundun"] = {
1249256,
1298951,
1299672,
},
["Mísseis Arcanos Potencializados"] = {
1249258,
},
["Ajuda de Hash'ey"] = {
1249259,
1249260,
},
["Colapso Umbrático"] = {
1249261,
1249262,
1249265,
1249266,
1249309,
1249716,
1257697,
1260203,
1260206,
1265398,
},
["12.0 Delves - DevouringHost01 - V03 - Portal Stone: Spawn Spell (Hufton)"] = {
1249263,
1259189,
},
["Scour Thy Soul"] = {
1249268,
1332952,
1332954,
},
["Culpa"] = {
1249270,
1316458,
1316459,
1316460,
},
["Destructive Technique"] = {
1249278,
1332605,
},
["Até o Osso"] = {
1249279,
1327339,
},
["Rastro de Brasa"] = {
1249280,
1326683,
1326688,
1326721,
},
["Gambito de Despedida"] = {
1249281,
1326511,
1326512,
1326529,
},
["Cirurgião Infernal"] = {
1249282,
1326743,
},
["Bala de Prata"] = {
1249284,
1326939,
1326942,
},
["Stygian Fireworks"] = {
1249285,
1332903,
},
["Cano Serrado"] = {
1249286,
1326953,
},
["Vínculo Fatal"] = {
1249287,
1329461,
1329466,
1329490,
1329491,
},
["Dança com o Diabo"] = {
1249288,
1332628,
1332630,
1332631,
1332640,
},
["Cosmético Marchando"] = {
1249321,
1284667,
},
["[DNT] Check Armor"] = {
1249328,
1249329,
1249330,
},
["Máximo de Pontos de Vida"] = {
1249331,
1249398,
1249399,
1249400,
1249401,
1249402,
1249403,
1249404,
1249405,
1249406,
},
["{DNT} Teleport to Bronzebeards"] = {
1249335,
},
["[DNT] Kill Credit: Loa Open Arena Door"] = {
1249337,
},
["Essence Siphon"] = {
1249346,
},
["Concentração Máxima"] = {
1249349,
1249350,
1249351,
1249352,
1249353,
},
["Chance de Acerto Crítico"] = {
1249359,
1249407,
1249408,
1249409,
1249410,
1249568,
},
["Demônio Chamado"] = {
1249362,
1249366,
},
["Fadiga de Treinamento"] = {
1249363,
},
["Stay Awhile Push [DNT]"] = {
1249364,
},
["Encerramento de Argus"] = {
1249365,
1287397,
},
["Coletar Réplica do Tomo dos Segredos Vis"] = {
1249367,
},
["[DNT] Mor'duun Cosmetic Aura"] = {
1249368,
},
["Fulgor Solar"] = {
1249369,
},
["Sal e Enxofre"] = {
1249370,
1327008,
},
["Minas-aranha"] = {
1249371,
1327024,
},
["Saudar Vanguarda"] = {
1249375,
},
["Bagata de Sarça"] = {
1249378,
1328400,
1328403,
1328405,
1328413,
1328436,
1328443,
1328444,
},
["Espinhos Agonizantes"] = {
1249379,
1329613,
},
["Noturno"] = {
1249383,
1329626,
1329629,
1329637,
1329642,
1329643,
1329646,
1329657,
1329660,
},
["Sapos Túrgidos"] = {
1249386,
1329184,
1329194,
1329195,
1329198,
1329201,
1329329,
},
["Mariposas Lunares"] = {
1249388,
1316399,
1332253,
1332257,
1332258,
},
["Portento da Noite"] = {
1249389,
1316428,
1316429,
1328480,
1328500,
},
["Bênçãos do Cruzado"] = {
1249392,
},
["Relicário Sanguíneo"] = {
1249393,
},
["Caixa-enigma do Arauto"] = {
1249394,
},
["[DNT] Skip Credit"] = {
1249397,
1278088,
},
["Dano de Acerto Crítico"] = {
1249411,
1249412,
1249413,
1249414,
1249415,
1249416,
1249569,
1331373,
},
["Chance de Esquiva"] = {
1249417,
1249418,
1249419,
1249420,
1249421,
1249570,
},
["Peixe Oracular"] = {
1249426,
},
["Harpa do Sátiro"] = {
1249427,
},
["Folha da Árvore do Mundo"] = {
1249428,
},
["Familiar da Bruxa Má"] = {
1249429,
},
["Broto de Gigante"] = {
1249431,
1332124,
},
["Passo Aliviado"] = {
1249434,
1249435,
},
["Nova do Fragmento Estelar"] = {
1249454,
1251619,
1251627,
},
["Fragmento Estelar"] = {
1249455,
1249456,
1254379,
1254382,
1254385,
},
["Devaneio de Brumaflora"] = {
1249460,
},
["Create Translocator [DNT]"] = {
1249461,
},
["Acordo: Cartel Zo"] = {
1249462,
1249463,
1291477,
},
["Acordo: Cartel Ba"] = {
1249465,
1249466,
1291474,
},
["Acordo: Cartel Om"] = {
1249467,
1249468,
1291475,
},
["Encanto Espirituoso - Etéreo"] = {
1249469,
},
["Cápsula Secreta Zo"] = {
1249470,
},
["Cápsula Secreta Ba"] = {
1249471,
},
["Cápsula Secreta Om"] = {
1249472,
},
["Transmorfador do Cartel"] = {
1249473,
},
["Rasante de Carniça"] = {
1249477,
1249478,
1249479,
1249481,
1249638,
1249669,
1249781,
1256387,
1286491,
},
["[DNT] Polygon Area Trigger"] = {
1249483,
},
["Memória de Fogo"] = {
1249484,
},
["Seguindo o Caminho de Pasm'ohn"] = {
1249499,
},
["{DNT} Teleport to Halls of Awakening"] = {
1249527,
},
["Ferramentas do Ofício"] = {
1249528,
1251603,
},
["Assalto Flamejante"] = {
1249530,
},
["{DNT} Teleport to Dawntower"] = {
1249533,
},
["{DNT} Teleport to Memorial"] = {
1249535,
},
["[DNT] Waves On"] = {
1249537,
1301745,
},
["Pergaminho dos Elementos"] = {
1249538,
},
["Pergaminho da Fluidez"] = {
1249541,
},
["Guarda Aprimorada"] = {
1249547,
1249548,
1249549,
1249551,
1319337,
},
["Melhoria de Barreira"] = {
1249552,
1249553,
1249554,
1249555,
},
["Carga de Desviar"] = {
1249556,
1249557,
1249559,
},
["Pontos de Vida"] = {
1249560,
},
["Cargas de Desviar"] = {
1249571,
},
["{DNT} Teleport to Ship"] = {
1249577,
},
["12.0 Delves - TwilightsBlade02 - V01 - Wall Spears: Ping (Hufton)"] = {
1249581,
},
["[DNT] Spell Ping"] = {
1249589,
1249597,
1249600,
1249767,
1249768,
},
["Relic 07 - \"Sky's Hope\" - Abandon Quest [DNT]"] = {
1249596,
},
["[DNT] Cosmetic AreaTrigger"] = {
1249598,
},
["Prey Killed Cleanup [DNT]"] = {
1249605,
},
["Indumentária: Coleção de Inverno do Nobre"] = {
1249608,
},
["Toque do Lago Elrendar"] = {
1249610,
},
["Indumentária: Coleção de Inverno do Marinheiro"] = {
1249611,
},
["Indumentária: Coleção de Inverno de Drustvar"] = {
1249614,
},
["Relic 07 - Awe'ohna's Flight Path Completed [DNT]"] = {
1249616,
},
["Areia Violenta"] = {
1249621,
},
["Indumentária: Coleção do Inverno Tocado pelo Caos"] = {
1249622,
},
["{DNT} Teleport to Orweyna"] = {
1249624,
},
["{DNT} Teleport to Weaver"] = {
1249628,
},
["{DNT} Teleport to Overlook"] = {
1249636,
},
["Bateria de Mana"] = {
1249639,
1257124,
},
["Cisão Nula"] = {
1249645,
1282745,
},
["Evocar Cerul"] = {
1249647,
},
["Dádiva das Reshii"] = {
1249651,
},
["Corte Nulo"] = {
1249652,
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
["Bordoada de Cauda"] = {
1249657,
},
["Barreira do Arcano"] = {
1249667,
1262564,
},
["Comunhão com o Fogo"] = {
1249668,
},
["[DNT] Test Sound Lightbloom Bolt Stereo"] = {
1249672,
},
["[DNT] Test Sound Lightbloom Bolt"] = {
1249673,
1249677,
1249683,
},
["[DNT] Ping Other Fence Posts"] = {
1249676,
},
["[DNT] Bright trigger"] = {
1249678,
},
["Peçonha da Correnteza"] = {
1249684,
},
["Teia Cônica"] = {
1249685,
1288955,
},
["[DNT] Free Animal"] = {
1249687,
},
["Teceteia Fofinha"] = {
1249688,
},
["[DNT] Fire Beam End"] = {
1249692,
},
["{DNT} Teleport to Edicts"] = {
1249693,
},
["12.0 Delves - TwilightsBlade02 - V01 - Summoner: Spawn Spel, Smalll (Hufton)"] = {
1249694,
},
["Receber Fibras"] = {
1249703,
},
["[DNT] Test Sound Lightbloom Channel Omni"] = {
1249704,
},
["Summon Adds"] = {
1249706,
},
["[DNT] Dead Shredclaw"] = {
1249710,
},
["Eternus"] = {
1249715,
},
["[DNT] Test Sound Lightbloom Nova Heavy"] = {
1249717,
},
["[DNT] Test Sound Lightbloom Channel Beam"] = {
1249719,
},
["Relic 07 - Blessing Ceremony Witnessed - Kill Credit with Label to Player Only [DNT]"] = {
1249720,
},
["[DNT] Leash Beam"] = {
1249726,
1249729,
1250099,
1250101,
},
["Relic 07 - Sky's Hope Interact Controller [DNT]"] = {
1249727,
},
["[DNT] Test Sound Lightbloom State Large Stereo"] = {
1249732,
},
["[DNT] Test Sound Lightbloom State Large"] = {
1249733,
},
["Penas Imbuídas"] = {
1249741,
1267007,
1283587,
},
["Chamas da Meia-noite"] = {
1249748,
1250071,
},
["Esperando Energia"] = {
1249752,
},
["Sessão de Porrada: Chute do Sol Nascente"] = {
1249753,
},
["Sessão de Porrada: Chute Giratório da Garça"] = {
1249754,
},
["Sessão de Porrada: Palma do Tigre"] = {
1249756,
},
["Sessão de Porrada: Chute Blecaute"] = {
1249757,
},
["Sessão de Porrada: Punhos da Fúria"] = {
1249758,
},
["Sessão de Porrada: Ventos Cortantes"] = {
1249759,
},
["Personal Phase - Spawn Boss [DNT]"] = {
1249760,
1281522,
},
["Sessão de Porrada: Tempestade, Terra e Fogo"] = {
1249762,
},
["Sessão de Porrada: Pisão de Zênite"] = {
1249763,
},
["Sessão de Porrada: Raio Jade Crepitante"] = {
1249764,
},
["Sessão de Porrada: Soco Giratório do Dragão"] = {
1249765,
},
["Sessão de Porrada: Golpe do Senhor dos Ventos"] = {
1249766,
},
["[DNT] Marker: Villager No Interactions"] = {
1249773,
},
["[DNT] Icy Death"] = {
1249776,
},
["{DNT} Play Movie"] = {
1249777,
1249785,
1249913,
1255787,
1255788,
1268906,
1283049,
},
["{DNT} Teleport to Battle"] = {
1249780,
},
["Flecha Verdejante"] = {
1249782,
},
["[DNT] Test Sound Lightbloom State Medium"] = {
1249783,
},
["[DNT] Test Sound Lightbloom State Small"] = {
1249788,
},
["Sessão de Porrada: Conduíte Celestial"] = {
1249790,
},
["Sessão de Porrada: Toque da Morte"] = {
1249791,
},
["12.0 Delves - TwilightsBlade02 - V01 - Spear Trap: Closed (Hufton)"] = {
1249794,
},
["Teia Abobadada"] = {
1249795,
1288947,
},
["Céu Estilhaçado"] = {
1249796,
1249797,
},
["Arame Farpado"] = {
1249802,
},
["{DNT} Teleport to Undermine"] = {
1249807,
},
["[DNT] Summon Own Spirit"] = {
1249808,
},
["Termine o Trabalho"] = {
1249809,
1249810,
},
["Brigada da Bengalinha Doce"] = {
1249811,
1330937,
},
["Rito da Caçada"] = {
1249812,
},
["Trazendo a Brigada"] = {
1249813,
1330988,
},
["Entrada de Taz'Rah"] = {
1249814,
1249835,
1249992,
},
["Respingo Corrosivo"] = {
1249820,
},
["Doador de Presentes da Vizinhança"] = {
1249826,
},
["Elemental Arcane Shader - Visual - KM"] = {
1249827,
1249830,
},
["Espiral Obsidiana"] = {
1249832,
1249833,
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
["12.0 Delves - TwilightsBlade02 - V01 - Lever (Hufton)"] = {
1249848,
},
["12.0 Delves - TwilightsBlade02 - V01 - Wall Spears: Blocking Volume (Hufton)"] = {
1249853,
},
["Valeera Test Add Rep"] = {
1249855,
},
["[DNT] Arcane Charge Pickup"] = {
1249856,
},
["Vackpack [DNT]"] = {
1249861,
},
["Bênção dos Rutaani"] = {
1249895,
},
["Bênção dos Fungorianos"] = {
1249896,
},
["[DNT] Apply Area Triggers"] = {
1249909,
},
["[DNT] Arcane Deposit Trigger"] = {
1249910,
1255529,
},
["[DNT] Void Deposit Trigger"] = {
1249911,
},
["[DNT] Arcane Dunk Charge"] = {
1249928,
},
["Vassoura de Entrega"] = {
1249929,
},
["[DNT] Arcane Dunk Charge - Ping"] = {
1249935,
},
["[DNT] Void Dunk Charge - Ping"] = {
1249936,
},
["[DNT] Torch Visual"] = {
1249938,
},
["Relic 07 - Spoke with Tarati & Thornhat - Kill Credit with Label to Player Only [DNT]"] = {
1249939,
},
["Ceifa Vampírica"] = {
1249953,
1249956,
1250821,
1285815,
1285818,
1285821,
1285825,
1290656,
1302591,
1302596,
},
["Orbe Ceifado"] = {
1249969,
1302595,
},
["{DNT} Teleport to Taz'avesh"] = {
1249970,
},
["Coletando Carga Arcana"] = {
1249971,
},
["Fogos de Artifício do Solstício"] = {
1249972,
1250275,
1250300,
1250302,
1250304,
1250306,
1250308,
1252589,
1252591,
1252594,
1252596,
1252598,
1252600,
1252904,
1253968,
1254036,
1254143,
1254145,
1254147,
1254149,
1254151,
1254153,
1254155,
1254157,
1254160,
1254173,
1254177,
1254184,
1257333,
1258113,
1258188,
},
["[DNT] Midsummer Presence"] = {
1249973,
1250276,
1250301,
1250303,
1250305,
1250307,
1250309,
1252590,
1252592,
1252595,
1252597,
1252599,
1252601,
1252905,
1253969,
1254037,
1254144,
1254146,
1254148,
1254150,
1254152,
1254154,
1254156,
1254158,
1254161,
1254174,
1254178,
1254185,
1257336,
1258114,
1258189,
1258227,
1258228,
},
["Rações de Alimento"] = {
1249974,
},
["Revitalização Vampírica"] = {
1249975,
1302599,
},
["Teleport to Docks Start[DNT]"] = {
1249976,
1290057,
},
["[DNT] Area Denial Cosmetic"] = {
1249984,
},
["[DNT] Dunk Charge - Despawn Anomalies"] = {
1249987,
},
["{DNT} Teleport to K'aresh overlook"] = {
1249988,
},
["{DNT} Teleport to Eco-Dome Primus"] = {
1249994,
},
["Assalto Sombrio"] = {
1249996,
1259220,
},
["Aura de Pontos de Remix"] = {
1250003,
},
["{DNT} Teleport to Oasis"] = {
1250005,
},
["Difficulty Debugger (DNT)"] = {
1250006,
1250038,
1250039,
},
["Defesa de Casco"] = {
1250021,
},
["Tempestade Espiralante"] = {
1250024,
},
["{DNT} Teleport to Shadow Point"] = {
1250025,
},
["Drink Wine [DNT]"] = {
1250028,
},
["[DNT] Dummy Ping - Ogre"] = {
1250035,
},
["Golpe Inspirador"] = {
1250036,
},
["Pacote Médico"] = {
1250037,
},
["Combo Harmônico"] = {
1250041,
},
["Técnica de Eco"] = {
1250042,
},
["Broom Ride [DNT]"] = {
1250057,
},
["Pegar Fantasma"] = {
1250058,
},
["Raio Fantasma"] = {
1250059,
},
["[DNT] Grant Kill Credit in Radius: Good Neighbor [1]"] = {
1250066,
},
["Fantasmas Coletados"] = {
1250072,
},
["[DNT] Remove 1 stack, add to tank"] = {
1250073,
},
["Prey Torment Clone Visuals [DNT]"] = {
1250076,
},
["[DNT] Boss 4 FX Stalker Cosmetics"] = {
1250080,
},
["(DNT) Teleport to Dalaran"] = {
1250082,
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
["Proteção de Alma"] = {
1250096,
},
["[DNT] Skybox Test"] = {
1250097,
},
["Arremesso de Língua"] = {
1250100,
},
["Em Combate"] = {
1250104,
1250206,
1251217,
1251218,
1293105,
},
["[DNT] Rare FX"] = {
1250107,
},
["[DNT] Decor Tutorial Choice"] = {
1250108,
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
["[DNT] Decor Player Choice"] = {
1250119,
},
["[DNT] Choose Decor Tutorials"] = {
1250122,
},
["[DNT] Choose Skip Tutorials"] = {
1250123,
},
["[DNT] Open Decor Player Choice"] = {
1250125,
},
["[DNT] Missile From Dead Animal"] = {
1250139,
1250140,
1253554,
},
["Envenenamento Secundário"] = {
1250141,
1250216,
},
["Vapores do Frasco Rubro"] = {
1250162,
1250166,
1250741,
1250822,
1289679,
1289684,
1289726,
},
["11.2 K'aresh - Devourer Attack - 3 - Boss - Harvester - COSMETIC [DNT]"] = {
1250165,
},
["Raio Gelado"] = {
1250168,
1250170,
1250382,
},
["[DNT]Energize Binder"] = {
1250174,
},
["[DNT]Energize Binder start"] = {
1250176,
},
["[DNT]Energize Binder Whole"] = {
1250177,
},
["Agilidade Aliviada"] = {
1250187,
},
["Ira Ancestral"] = {
1250190,
},
["Wine Tray [DNT]"] = {
1250192,
},
["Ovas de Sapo"] = {
1250199,
1250200,
},
["[dnt] 12.0 - Silvermoon - Jet Says A - Sig Roth B"] = {
1250202,
},
["[dnt] 12.0 - Silvermoon - Roth Says B - Sig Jet C"] = {
1250205,
},
["Bolhas Mortais"] = {
1250210,
},
["Preparar Armadilhas"] = {
1250211,
},
["Sit + Hold Wine [DNT]"] = {
1250217,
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
["Nodo de Táxi: Mergulho Fásico"] = {
1250235,
},
["Runa Vil de Proteção"] = {
1250244,
1250251,
1250258,
},
["Sair do Mergulho Fásico"] = {
1250247,
1250255,
1257664,
1257665,
},
["Anomalia do Caos"] = {
1250259,
1250523,
1251914,
1251916,
1253962,
},
["Carga Resiliente"] = {
1250270,
},
["Maestria dos Diabretes"] = {
1250280,
},
["11.2 Delves - Fungarians01 - V04 - Pickup and Carry Object: Send Event (Hufton)"] = {
1250281,
},
["[dnt] 12.0 - Silvermoon - Jet Says C - Sig Roth D"] = {
1250283,
},
["[dnt] 12.0 - Silvermoon - Roth Says D - Sig Jet E"] = {
1250284,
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
["Coffee Tray [DNT]"] = {
1250292,
},
["Ocultista"] = {
1250293,
},
["Hold Coffee [DNT]"] = {
1250294,
},
["Flor-fantasma"] = {
1250314,
},
["Condicionamento Gélido"] = {
1250315,
},
["Flor-fantasma Exuberante"] = {
1250317,
},
["Ímpeto do Envenenador"] = {
1250318,
1250319,
},
["Recompensa do Regicídio"] = {
1250325,
1250331,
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
["Depósito Desolado"] = {
1250351,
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
["Depósito Desolado Abundante"] = {
1250356,
},
["Avulsão"] = {
1250358,
},
["Golpes Engenhosos"] = {
1250359,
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
["Cadência Elemental"] = {
1250364,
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
["Rituais Refinados"] = {
1250375,
},
["Aura de Retorno de Pena da Tempestade"] = {
1250376,
1290943,
},
["Retorno da Pena da Tempestade - Remover Aura"] = {
1250377,
1290944,
},
["Ilusão Espectral"] = {
1250378,
1250385,
},
["Implosão Aprimorada"] = {
1250384,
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
["Ranged Sheath [DNT]"] = {
1250397,
1252713,
},
["Generic - Freeze Animation (Combat Wound)"] = {
1250398,
},
["Assassino Revelado"] = {
1250399,
},
["Hold Sword [DNT]"] = {
1250400,
1254383,
},
["Light [DNT]"] = {
1250401,
},
["Cheio de Enguias Elétricas"] = {
1250406,
},
["Show Off Fire [DNT]"] = {
1250407,
},
["Show Off Arcane [DNT]"] = {
1250408,
},
["[DNT] A"] = {
1250413,
},
["[DNT] B"] = {
1250414,
},
["[DNT] 12.1.7 GM3 - System - Scribe"] = {
1250429,
1250430,
1250431,
},
["11.2 Delves - Ethereals01 - V03 - Energy Pipe: Spawn Spell (Hufton)"] = {
1250435,
},
["[DNT] Tutorial Guardian Accepted"] = {
1250436,
},
["[DNT] Trigger Convo for Steward Farewell"] = {
1250437,
},
["[DNT] Random Aura Picker"] = {
1250463,
},
["Montaria em Fase"] = {
1250469,
},
["[DNT] Tocho Guardian"] = {
1250470,
},
["[DNT] Tocho Guardian Aura"] = {
1250471,
},
["[DNT] Lyssabel Guardian"] = {
1250472,
},
["[DNT] Lyssabel Guardian Aura"] = {
1250473,
},
["[DNT] Steward Met"] = {
1250475,
},
["[DNT]Removing Disqualified Auras Cheat"] = {
1250479,
},
["Ur’zul Bilevolto"] = {
1250481,
},
["Ur'zul Assombrado"] = {
1250482,
},
["Montaria de Mergulho em Fase"] = {
1250484,
},
["Fera de Alto Valor"] = {
1250486,
},
["Encontre Feras de Alto Valor"] = {
1250491,
},
["Sussurros Atormentadores"] = {
1250492,
},
["[DNT] Release Eel Missile"] = {
1250496,
},
["[DNT] Summon Cosmetic Eel"] = {
1250497,
},
["[DNT] House Denied from Lyssabel - 01"] = {
1250498,
},
["[DNT] House Denied from Lyssabel - 02"] = {
1250500,
},
["[DNT] House Denied from Lyssabel - 03"] = {
1250501,
},
["Onda de Calor de Brasalado"] = {
1250508,
},
["Correfase Domesticado"] = {
1250517,
},
["[DNT] Housing - Tutorials - House Hunting Time Out Convo - Tocho - 02 - Guardian"] = {
1250522,
},
["[DNT] Housing - Tutorials - House Hunting Time Out Convo - Lyssabel - 01 - Guardian"] = {
1250525,
},
["[DNT] Housing - Tutorials - House Hunting Time Out Convo - Lyssabel - 02 - Guardian"] = {
1250526,
},
["Núcleo Altaluz"] = {
1250527,
},
["Frasco do Cargueiro"] = {
1250533,
},
["Eco da Maldição Eterna"] = {
1250541,
1264613,
1264626,
1264709,
},
["Signo do Furamentes"] = {
1250546,
},
["Rare 04 - Solo - The Grudge Pit - Fungarian - Cosmetic Channel [DNT]"] = {
1250556,
},
["Mandato de Execução do Caos"] = {
1250557,
},
["Gancho Torto de Agaturro"] = {
1250561,
1254193,
1254328,
1255298,
1255379,
},
["Palavras Inspiradoras"] = {
1250562,
},
["Estandarte de Guerra de Kroluk"] = {
1250563,
1255816,
},
["Último Rugido de Xathuux"] = {
1250564,
1254180,
},
["Toque Angelical"] = {
1250565,
},
["Raiva de Nalorakk"] = {
1250567,
1258222,
1258223,
},
["Ruptura do Núcleo"] = {
1250568,
1257692,
},
["Vestir Capacete"] = {
1250569,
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
1259352,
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
1260321,
},
["Peste Rastejante"] = {
1250589,
1264146,
1264156,
},
["Remédio Micólico"] = {
1250591,
1264293,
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
1263445,
},
["Coração do Vento"] = {
1250599,
},
["Olho do Caos Sufocante"] = {
1250601,
1255476,
},
["Receptáculo das Almas"] = {
1250602,
1265513,
},
["Broto de Raizaurora"] = {
1250604,
},
["[DNT] Console FX"] = {
1250605,
1250606,
},
["Redirecionando Energia..."] = {
1250607,
1250609,
1250610,
1260303,
},
["Throw Gold Fabric [DNT]"] = {
1250608,
},
["Energia do Console"] = {
1250611,
},
["Throw Purple Fabric [DNT]"] = {
1250612,
},
["Força Anômala"] = {
1250614,
},
["[DNT] Repair spot triggers"] = {
1250629,
},
["[DNT] Housing - Tutorials - House Hunting Time Out Convo - Tocho - 02 - Close"] = {
1250631,
},
["[DNT] Housing - Tutorials - House Hunting Time Out Convo - Tocho - 01 - Close"] = {
1250632,
},
["[DNT] Housing - Tutorials - House Hunting Time Out Convo - Lyssabel - 02 - Close"] = {
1250633,
},
["[DNT] Housing - Tutorials - House Hunting Time Out Convo - Lyssabel - 01 - Close"] = {
1250634,
},
["Montaria de Mergulho Fásico"] = {
1250635,
},
["[DNT] Show Energy"] = {
1250642,
1250644,
},
["Ping Repeat Path (DNT)"] = {
1250649,
},
["[DNT] Endeavor Task Personal Highlight"] = {
1250651,
},
["[DNT]Disable Periodic Affix"] = {
1250652,
},
["[DNT] Remove Endeavor Task Personal Highlight"] = {
1250653,
},
["Fome Enxameante"] = {
1250654,
},
["[DNT] Spawn N 1 Loop"] = {
1250656,
},
["[DNT] Channel Up Arcane Energy - Both Hands - No Anim"] = {
1250657,
},
["[DNT] Cosmetic Personal Responsibility Target and Target Rim"] = {
1250659,
1252227,
},
["[DNT] Spawn N2 Loop"] = {
1250660,
},
["[DNT] Spawn N 3 Loop"] = {
1250661,
},
["Agarrão Frenético"] = {
1250663,
},
["[DNT] N loop 1 pre"] = {
1250664,
},
["[DNT] Arcane Shield"] = {
1250667,
1297689,
},
["[DNT] N loop 2 pre"] = {
1250669,
},
["[DNT] N loop 3 pre"] = {
1250670,
},
["Filtro de Arcanomatriz"] = {
1250671,
},
["[DNT] Channel Up Arcane Energy - Left Hand - No Anim"] = {
1250673,
},
["[DNT] Channel Up Arcane Energy - Right Hand - No Anim"] = {
1250674,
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
["Recompensa do Coletor"] = {
1250683,
},
["Súplica Resplandecente"] = {
1250684,
},
["Emissário Ganancioso"] = {
1250685,
},
["Distorção Obscura"] = {
1250686,
},
["Ambição de Eternus"] = {
1250687,
1250688,
},
["[DNT] Housing - Tutorials - TEMP Choice Unblocker"] = {
1250690,
},
["[dnt] Void Visions Projection"] = {
1250697,
},
["[DNT] Housing - Tutorials - 02 - Tidying Started"] = {
1250698,
},
["[DNT] Housing - Tutorials - 02 - Tidying Midpoint"] = {
1250699,
},
["[DNT] Housing - Tutorials - 02 - Tidying Complete"] = {
1250700,
},
["[DNT] Housing - Tutorials - 03 - Decorating Started"] = {
1250703,
},
["[DNT] Housing - Tutorials - 03 - Decorating Midpoint"] = {
1250704,
},
["[DNT] Housing - Tutorials - 03 - Decorating Complete"] = {
1250705,
},
["Ritual Arcano"] = {
1250706,
1279710,
},
["Convergência Necrótica"] = {
1250708,
1250713,
1251139,
1251144,
1251611,
1256324,
1263735,
1277556,
},
["Reserva de Vinho Arcano da Lady Marilin"] = {
1250711,
1257810,
1257884,
},
["Reparando Cerca"] = {
1250714,
},
["Kill Credit: Hieron Approached (DNT)"] = {
1250716,
},
["Laçado... Por Enquanto"] = {
1250720,
},
["Comer um Lanchinho"] = {
1250723,
},
["[DNT] Summon Hunter"] = {
1250730,
},
["Enxertado com Luz"] = {
1250731,
},
["Lanterna Apagada"] = {
1250734,
},
["Angústia Mental"] = {
1250735,
1250737,
},
["Lanterna Acesa"] = {
1250736,
},
["Draco de Thorignir"] = {
1250740,
},
["FX - Helpers - Dawnwell - 01 - Pool - Aura - EZ"] = {
1250743,
},
["Aura da Acuidade"] = {
1250745,
1250746,
},
["Evocar Pena da Tempestade, Redefinir (EM SI)"] = {
1250749,
1290953,
},
["Abraço da Noite"] = {
1250761,
},
["Mata-dor"] = {
1250763,
1250823,
},
["Rare 08 - Solo - Blooming Lattice - Fish, Deep Sea - Speed Increase +Custom Spell 01 Animation [DNT]"] = {
1250771,
},
["Gamescom 2025 [DNT]"] = {
1250774,
},
["Crepúsculo Estilhaçante"] = {
1250803,
1253024,
1253032,
1253911,
1262847,
1262912,
1262974,
1262989,
1263093,
1268992,
1271399,
1271739,
},
["[DNT] Cosmetic - Chamber of the Guardian - Despawn Enemy"] = {
1250804,
},
["Falsa Autonomia"] = {
1250806,
},
["Decisão Executória"] = {
1250807,
},
["Veneno da Sede de Almas"] = {
1250808,
1250826,
1251862,
},
["[DNT] Cosmetic - Chamber of the Guardian - Despawn Enemy - Caster"] = {
1250809,
},
["Poder Revelado"] = {
1250817,
},
["Força da Determinação"] = {
1250820,
},
["Cutilada Odiosa"] = {
1250824,
},
["Decimus Revelado"] = {
1250827,
},
["Exposição ao Caos"] = {
1250828,
1250832,
1273001,
},
["Arremesso de Tubergirino"] = {
1250829,
1250831,
},
["[DNT] Cosmetic - Obliterum Forge - Despawn Enemy"] = {
1250830,
},
["Iluminação Sombria"] = {
1250835,
},
["Throw Sequins[DNT]"] = {
1250841,
},
["Throw Shears [DNT]"] = {
1250852,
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
["Cicatriz de Kathra'natir"] = {
1250892,
1250896,
1251118,
1279081,
1279084,
1322550,
},
["Lançar Voador"] = {
1250893,
1250895,
},
["Comandante Avernal"] = {
1250897,
1281559,
},
["O Arcanjo Negro"] = {
1250898,
1251080,
1251331,
1251343,
1263266,
1276051,
1276052,
},
["Lembrança de Ysera"] = {
1250906,
1250913,
},
["Essência de Língua de Serpe Transtemporal"] = {
1250908,
},
["[PH] Void Ritual"] = {
1250909,
},
["Clarividente"] = {
1250914,
},
["Língua de Serpe Transtemporal"] = {
1250915,
},
["Proteção da Floresta"] = {
1250923,
},
["Agitar Rede"] = {
1250929,
},
["[DNT] Time Poof"] = {
1250930,
},
["12.0 - DawnWell - FX - Chicken - Aura - City Glow - EZ"] = {
1250933,
},
["[DNT] Remix - Legion - Intro - Q03 - Beckon - Talk to Momentus"] = {
1250960,
},
["Guardian: Valeera (DNT)"] = {
1250962,
},
["Frenesi de Bronze"] = {
1250963,
},
["Valira"] = {
1250964,
},
["[DNT] Mote of Bronze"] = {
1250965,
},
["[DNT] Player Got Orb"] = {
1250970,
},
["Grilhões de Guerra"] = {
1250983,
},
["Sessão de Porrada: Chute do Vento Veloz"] = {
1250987,
},
["Radiação Obscura"] = {
1250991,
1285211,
1285504,
},
["Phase Aura [DNT]"] = {
1250995,
},
["Mesa de Guerra de Luaprata"] = {
1251016,
},
["Emersão da Fenda"] = {
1251021,
1258610,
1258611,
1258622,
},
["Destruindo Altar"] = {
1251022,
},
["Gravemente Ferida"] = {
1251027,
},
["Furar Mente"] = {
1251029,
},
["Invocação Dolorosa"] = {
1251030,
},
["Coletar Corrente de Açovil Vertical"] = {
1251031,
},
["[DNT] Drain Chosen"] = {
1251036,
},
["[DNT] Ping Potadpoles"] = {
1251037,
},
["[DNT] Drain Beam"] = {
1251038,
},
["12.0 - Darkwell - FX - Chicken - Pool - Aura - EZ"] = {
1251044,
},
["Julgamento do Vindicante"] = {
1251045,
1251046,
1251049,
1251408,
1251427,
},
["Colocar Garfo Proibido no Armazenamento"] = {
1251048,
},
["Seu Primeiro Erro"] = {
1251050,
1251051,
1251119,
},
["[DNT] Void Barricade Visual"] = {
1251052,
1254426,
},
["[DNT] Void Focus Cosmetic"] = {
1251057,
},
["Grilhões da Tempestade"] = {
1251059,
1251069,
},
["[DNT] Val'Sharah Nightmare Fog"] = {
1251060,
},
["Disciplinas Gêmeas"] = {
1251077,
},
["ModLâminas Ensanguentadas"] = {
1251079,
},
["Lâminas Ensanguentadas"] = {
1251081,
1251122,
},
["Mestre de Matilha Infernal"] = {
1251090,
1251704,
},
["Golpes Hemorrágicos"] = {
1251091,
1251683,
},
["[DNT] Witness"] = {
1251094,
},
["Lynx Visual [DNT]"] = {
1251095,
},
["Mortalha do Lince"] = {
1251096,
},
["Ataque Vindo das Sombras"] = {
1251101,
1251102,
1251121,
},
["Toxina Criptossanguínea"] = {
1251111,
1251113,
1251120,
1251997,
},
["Alma Enredada"] = {
1251112,
1251140,
1251291,
1251335,
},
["Cancel {DNT}"] = {
1251117,
},
["[DNT] Ping Brightwing"] = {
1251124,
},
["Veneno e Pureza"] = {
1251132,
},
["Mineração do Artífice"] = {
1251134,
1251135,
1251136,
1251137,
},
["[DNT] Antenorian Portal Cosmetic"] = {
1251142,
},
["Glória Concedida"] = {
1251143,
},
["Essência Decrepitante"] = {
1251145,
},
["Coleta de Artífice"] = {
1251147,
1251148,
1251150,
1251151,
},
["Desencantamento de Artífice"] = {
1251152,
1257759,
},
["[DNT] Artisan Node"] = {
1251153,
1251154,
1251155,
},
["Esfolamento de Artífice"] = {
1251156,
1251157,
1251158,
1251159,
1257758,
},
["[DNT] Event Bonus - Random Reward"] = {
1251171,
},
["Guincho Aterrador"] = {
1251172,
1270857,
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
["Matriz do Meridiano"] = {
1251183,
1251558,
1251579,
1251626,
1251804,
1251832,
1255817,
1265841,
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
["Chuva da Abundância"] = {
1251194,
1251195,
1251197,
1251254,
1251256,
1270312,
1270327,
1270328,
1270329,
1270335,
1270336,
1270342,
},
["[DNT] Ribbons"] = {
1251196,
},
["Emergindo do Caos"] = {
1251199,
},
["Subjugar Fantasmas"] = {
1251201,
1251204,
},
["Abrindo um Portal do Caos"] = {
1251202,
},
["[DNT] Dummy Ping - Summoner"] = {
1251210,
},
["[DNT] Dummy Ping - Wranglers"] = {
1251212,
},
["[DNT] Stay A while - AAL Begin"] = {
1251239,
},
["[DNT] Torentia Flight Transform"] = {
1251241,
1251242,
},
["Águia de Alta Montanha Coparbórea"] = {
1251255,
},
["Manassabre Jubalgida"] = {
1251257,
},
["Desbloquear Baú Abundante"] = {
1251258,
},
["Acrescentar Afixo de Pedra-chave: Tiranicamente Fortificado"] = {
1251259,
},
["Diálogo de Leva 1"] = {
1251261,
},
["Diálogo de Leva 2"] = {
1251262,
},
["Diálogo de Leva 3"] = {
1251263,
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
["[DNT] Kill Credit Prep Defense"] = {
1251280,
1276150,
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
["[DNT] Explode + Dissolve"] = {
1251301,
},
["Pronto para Ser Drenado"] = {
1251303,
},
["Iniciar Diálogo de Preparação de Evento"] = {
1251304,
},
["Corcel Ósseo do Triunfo"] = {
1251305,
},
["Corcel Ósseo do Derramamento de Sangue"] = {
1251307,
},
["[DNT] Abundance Tutorial - Q02 - Abandon Spell"] = {
1251308,
1251722,
},
["Corcel Ósseo da Praga"] = {
1251309,
},
["[DNT] RESET - Auras"] = {
1251310,
},
["Corcel Ósseo do Oblívio"] = {
1251311,
},
["Caos Reivindicado"] = {
1251317,
1255751,
1255752,
1255753,
1265478,
},
["Armadura de Enredo"] = {
1251328,
1332067,
1332068,
},
["[dnt] tracking buff for Heals on Hand"] = {
1251330,
},
["Teleporte do Caos"] = {
1251332,
1293823,
1300994,
},
["Bandagem Élfica"] = {
1251336,
},
["Feixe da Nascente da Sombra"] = {
1251337,
},
["GLORIOSA ABUNDÂNCIA"] = {
1251339,
},
["Amostras de Defesa"] = {
1251344,
},
["Resina da Praga"] = {
1251345,
},
["[DNT] Kill Cred: Stage 1"] = {
1251349,
},
["Travesseiro da Rainha Fada"] = {
1251352,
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
["Avanço da Sombra"] = {
1251358,
1251361,
1253312,
1253691,
1262776,
},
["Agonia Sem Fim"] = {
1251359,
1251360,
},
["Curas Disponíveis"] = {
1251363,
},
["Particularmente Veloz"] = {
1251371,
},
["Bola de Fogo Calcinante"] = {
1251372,
},
["Transbordamento Adrenal"] = {
1251373,
},
["Colheita Sinistra"] = {
1251374,
1252099,
1252427,
1292601,
1292605,
1292606,
1292610,
1292612,
1332627,
},
["Estimulante Perene"] = {
1251377,
1332066,
},
["Anomalia Espacial"] = {
1251379,
},
["Combine as Runas"] = {
1251382,
},
["Chowdown Seats Empty [DNT]"] = {
1251383,
},
["Prisma da Salvaguarda"] = {
1251386,
1266508,
},
["Feixe de Nascente do Sol"] = {
1251387,
},
["Matriz da Salvaguarda"] = {
1251388,
1251389,
1294321,
},
["Dilúvio Celestial"] = {
1251391,
1264788,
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
["[DNT] Mechagon Haze"] = {
1251401,
},
["Calibrar Defesas"] = {
1251410,
},
["Ativar Posições de Defesa"] = {
1251411,
},
["<DNT> Bear Mount"] = {
1251421,
},
["Armas Guardadas"] = {
1251423,
1295929,
},
["Pegar Armas"] = {
1251424,
1295930,
},
["<DNT> Instakill"] = {
1251430,
},
["Penassol Amani"] = {
1251433,
},
["Fotoproteção"] = {
1251435,
},
["Agente Entorpecente"] = {
1251441,
1332065,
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
["Paralisante"] = {
1251462,
1332064,
},
["Catalisador Sangrento"] = {
1251465,
1332061,
},
["Dor É Fraqueza"] = {
1251466,
1332062,
1332063,
},
["Talento Mágico"] = {
1251467,
1332059,
1332060,
},
["Vehicle Invis [DNT]"] = {
1251480,
},
["Esmagamento Berserker"] = {
1251481,
1251502,
},
["Carrying Body - Blood Elf [DNT]"] = {
1251482,
},
["[DNT] Abundance - Collection Bar"] = {
1251494,
},
["Pórtico de Emergência"] = {
1251499,
1251909,
1254408,
1254409,
},
["Magic Hands [DNT]"] = {
1251501,
},
["Núcleo de Tempestrião de Selune"] = {
1251503,
},
["Energia do Sol"] = {
1251504,
},
["[DNT] Tender Ping"] = {
1251505,
},
["[DNT] Spotlight Cosmetic"] = {
1251529,
1251561,
1251668,
1251702,
1253973,
1273000,
},
["Mordida Maléfica"] = {
1251537,
},
["Evocar Pilar de Choque Etéreo"] = {
1251540,
},
["Eco do Mais Corajoso"] = {
1251542,
},
["[DNT] Tutorial Q02 - Area Trigger"] = {
1251546,
1251548,
},
["[DNT] Dundun Spawn Jump"] = {
1251547,
},
["Portal para Tazavesh"] = {
1251551,
},
["Valira Sanguinar"] = {
1251557,
},
["[DNT] Dundun's Abundance"] = {
1251560,
1251580,
},
["Evocar Olho Preto"] = {
1251564,
},
["Abundância de Dundun"] = {
1251566,
},
["Garra Berserker"] = {
1251571,
1251572,
1251573,
1251578,
},
["[DNT] Voidwalker Tank Energy Controller"] = {
1251577,
},
["[DNT] Tutorial - RESET POINTS"] = {
1251581,
1251582,
},
["Marcha dos Eternos"] = {
1251583,
1253271,
1253793,
1260980,
1260981,
1264962,
1270429,
1270514,
1270546,
1282091,
1282094,
1282187,
1282240,
1283975,
1283976,
1284007,
},
["Ping de Pontos de Vida Baixos"] = {
1251584,
1264116,
},
["[DNT] Abundance Tutorial - Q02 - Quest Complete"] = {
1251587,
},
["[INUTILIZAR]Redemoinho"] = {
1251589,
},
["Piche Presardente"] = {
1251592,
1251595,
1251610,
1251614,
},
["Naloki"] = {
1251593,
},
["Iluminação Arcana"] = {
1251594,
1284782,
},
["Encontros Infinitos com Moratari"] = {
1251596,
1251602,
},
["Mortalha Fúnebre"] = {
1251598,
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
["[DNT] Random Conversation - Enter"] = {
1251607,
},
["[DNT] Random Conversation - Midway"] = {
1251608,
},
["[DNT] Random Conversation - Exit"] = {
1251609,
},
["Iluminação Resplandecente"] = {
1251613,
},
["[DNT] Abundant Tether"] = {
1251625,
1251710,
1251711,
1251712,
},
["Cosmetic - Sleep Zzz - Very Small Zs - Breakable [DNT]"] = {
1251628,
},
["Arauto do Vento Amani"] = {
1251630,
},
["Indumentária: Coleção Florestal do Aldeão"] = {
1251631,
},
["Ignimpacto de Distorção Temporal"] = {
1251632,
},
["Indumentária: Coleção Litorânea do Aldeão"] = {
1251633,
},
["[DNT] Active Conduit"] = {
1251634,
1265868,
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
["Ping Wyrm [DNT]"] = {
1251646,
},
["Drenar Seda"] = {
1251647,
},
["Cristal da Meia-noite"] = {
1251650,
1251651,
1251652,
},
["Cristal Crepuscular"] = {
1251653,
1251654,
1251655,
},
["Coletar Arandela Pendente com Chifres"] = {
1251656,
},
["Ecos Vinculativos"] = {
1251659,
1251676,
},
["[DNT] Task Highlight Visibility"] = {
1251660,
1282572,
},
["[dnt] Prey Feature - Linear Quest - Q05 - Cleanup Buffs"] = {
1251661,
},
["Relic 05 - Spoke with Commanders - [DNT]"] = {
1251663,
},
["[DNT] Abundance Instructions"] = {
1251664,
},
["[DNT] Bonus Event - Active Aura"] = {
1251677,
},
["Visão de Russula"] = {
1251679,
},
["Grugulejeiro do Planalto"] = {
1251680,
},
["[dnt] Hold Crystal"] = {
1251681,
},
["Golpe Nulo"] = {
1251682,
},
["Peru Excêntrico"] = {
1251685,
},
["Sombra Desvelada"] = {
1251686,
1251701,
},
["[DNT] - Fire"] = {
1251687,
},
["Peru-guerreiro Berinjela"] = {
1251689,
},
["Peru Precioso"] = {
1251690,
},
["[DNT] Boss 4 Ready Cosmetics"] = {
1251695,
},
["Perfura-nuvens"] = {
1251696,
},
["Planamato Nevindouro"] = {
1251697,
},
["Enjoo de Evocação"] = {
1251709,
},
["Raiva na Garrafa"] = {
1251715,
1332058,
},
["Ataque em Conjunto"] = {
1251717,
1251779,
},
["Dois Contra Muitos"] = {
1251718,
},
["[DNT] Fix Fence"] = {
1251719,
},
["[dnt] Hand Crystal"] = {
1251720,
},
["Moreia de Mana Roxa"] = {
1251746,
},
["Tuberpinote"] = {
1251761,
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
["Carga de Refluxo"] = {
1251767,
1251772,
1251785,
1257836,
1264681,
1282915,
},
["Moreia de Mana Azul"] = {
1251770,
},
["Moreia de Mana Colérica"] = {
1251771,
},
["Perseguição Final"] = {
1251773,
1251775,
1251797,
1251811,
1256336,
1261361,
},
["Pilha de Bronze"] = {
1251776,
},
["Moreia de Mana do Caos"] = {
1251782,
},
["Apresentando Cristal"] = {
1251786,
},
["Dissolução Espectral"] = {
1251787,
},
["Fratura Cósmica"] = {
1251789,
1251807,
},
["[dnt] Astalor Absorbs Blood Crystal"] = {
1251796,
},
["Terra Devoradora"] = {
1251799,
},
["[DNT] Create Purple Hawkstrider"] = {
1251816,
},
["Guião da Companhia da Luz"] = {
1251817,
1262496,
},
["Coração da Fome Antiga"] = {
1251822,
1262753,
},
["Corrente de Akil'zon"] = {
1251827,
},
["Alma Podre"] = {
1251828,
1251833,
},
["Julgamento do Íntegro"] = {
1251840,
},
["[DNT] Create Amber Treeflitter"] = {
1251851,
},
["[DNT] Create Blue Mana Wyrm"] = {
1251852,
},
["Escuridão Manifesta"] = {
1251853,
},
["[DNT] Create Purple Mana Wyrm"] = {
1251854,
},
["[DNT] Create Holy Red Mana Wyrm"] = {
1251856,
},
["[DNT] Create Green Dragonhawk"] = {
1251858,
},
["[DNT] Create Black Snaplizard"] = {
1251860,
},
["[DNT] Create Pangolil"] = {
1251861,
},
["[DNT] Create Striped Light Ferret"] = {
1251865,
},
["[DNT] Create Dark Swamp Frog"] = {
1251866,
},
["[DNT] Create Brown Amani Eagle"] = {
1251867,
},
["[DNT] Create Tan Potadpole"] = {
1251868,
},
["[DNT] Create Blue Baby Sporebat"] = {
1251869,
},
["[DNT] Create Tan Grovecrawler"] = {
1251870,
},
["[DNT] Create Caterpillar Pet"] = {
1251872,
},
["[DNT] Create Green Swamp Leech"] = {
1251873,
},
["[DNT] Create Void Mana Wyrm"] = {
1251874,
},
["[DNT] Create Blue Tick"] = {
1251875,
},
["Dádiva de um Guardião Antigo"] = {
1251876,
1251877,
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
["[DNT] Ping Blight Bunny"] = {
1251910,
},
["[DNT] No Chronostabilizing"] = {
1251911,
},
["[DNT] Stabilizer Beam"] = {
1251913,
},
["Pavores Crepusculares"] = {
1251917,
1251918,
1251921,
1251941,
1251949,
1281634,
1281637,
1282723,
1282724,
},
["Forjado a Luz"] = {
1251920,
},
["Emerrrgl"] = {
1251934,
},
["Raizfunda"] = {
1251939,
},
["Fazer um Brinde"] = {
1251943,
},
["Golpe em Fúria"] = {
1251952,
},
["Machado Ciclone"] = {
1251953,
1251982,
},
["Matriz de Proteção de Pedra do Caos"] = {
1251983,
1252022,
},
["[DNT] Grapple Point"] = {
1251985,
},
["[DNT] Valeera Bark - Charge"] = {
1251988,
},
["Examinando Girassol..."] = {
1251999,
},
["[DNT] Dummy Sound Aura"] = {
1252001,
},
["Diabretes Anciões"] = {
1252002,
},
["Diabrete Ancião"] = {
1252008,
},
["[DNT] Arcane Craft"] = {
1252016,
},
["Cadeira Sussurrante"] = {
1252019,
1252021,
1264957,
},
["Brewgarden - Horde [DNT]"] = {
1252020,
},
["[DNT] Void Breach"] = {
1252025,
1277019,
},
["[DNT] Cosmetic - Aln Dust Sparkles"] = {
1252028,
},
["Assombrado?"] = {
1252029,
1266270,
},
["[DNT] Potatoad Jump Charge"] = {
1252033,
1252581,
},
["Generic - SpellVisual: EmoteWork w/ Pickaxe, Inherit Alpha, Diffusion, and Materials (Hufton)"] = {
1252045,
},
["[DNT] Test Level Up Houses"] = {
1252051,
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
["Cosmetic Portal"] = {
1252060,
},
["Dreno Entrópico"] = {
1252062,
},
["Generic: Hammering w/ Hammer, Inherit Alpha (Hufton)"] = {
1252063,
},
["Indumentária: Armadura de Tecido do Fomentador da Guerra Astral"] = {
1252066,
},
["Guincho Explosivo"] = {
1252067,
1277773,
1277774,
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
["Chamado Sombrio"] = {
1252072,
1252074,
1252076,
1252134,
1280168,
},
["Suma daqui!"] = {
1252079,
1252081,
1252085,
},
["Reluzindo com Abundância"] = {
1252080,
},
["[DNT] Material Node - Health Aura"] = {
1252082,
1252084,
1252118,
1252133,
1252139,
1252140,
1258190,
1273008,
},
["Desemaranhando Circuitos"] = {
1252086,
},
["Dispensar Tomo"] = {
1252088,
},
["Indumentária: Equipamento de Batalha Marencharcado"] = {
1252090,
},
["Maldição de Pavor"] = {
1252095,
1260197,
},
["Trovão Severo"] = {
1252096,
},
["Vinhas Cortantes"] = {
1252109,
},
["Ping RP (DNT)"] = {
1252113,
1269293,
1269295,
1269299,
1271670,
},
["[DNT] Exit Taxi"] = {
1252120,
1252123,
},
["Sabotar o Tabuleiro de Prática do Eletricista"] = {
1252121,
},
["Toca"] = {
1252124,
},
["Religar"] = {
1252125,
},
["Fênix Ressurgente"] = {
1252136,
1252143,
1252144,
},
["Find Crystals Ping (DNT)"] = {
1252142,
},
["Caçada ao Cristal"] = {
1252145,
},
["[DNT] Throw Head"] = {
1252146,
1258977,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Structure_Statue01_Mirrored.m2"] = {
1252150,
},
["Implosão da Zona Abissal"] = {
1252157,
1285954,
},
["[DNT] Waygate Make Active"] = {
1252161,
},
["[DNT] Patram's Elite Guard"] = {
1252181,
},
["Evocar Manutenção de Tempestrião"] = {
1252184,
},
["Voo das Val’kyren"] = {
1252190,
1252191,
1252192,
1252516,
1252517,
1252527,
},
["Escolhido de Odyn"] = {
1252193,
},
["Ordens Empíreas"] = {
1252198,
},
["[DNT]Generic Full Energy (120 sec)"] = {
1252201,
},
["Dádiva das Bênçãos Azerothianas"] = {
1252202,
},
["Evocar Conspirador da Singularidade"] = {
1252203,
},
["Véu Sanguessuga"] = {
1252204,
1252211,
1252213,
1252218,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 01: Interact, Tripped (Hufton)"] = {
1252209,
},
["Tomado pela Angústia"] = {
1252210,
1254860,
1274306,
},
["12.0 Delves - TwilghtsBlade02 - V01 - Lever: Spawn Spell (Hufton)"] = {
1252212,
},
["[DNT] Grant Kill Credit in Radius: Good Neighbor [5]"] = {
1252225,
},
["Foco de Sombra"] = {
1252226,
},
["Mascote Mágica Clique-claque"] = {
1252228,
},
["Entrance [DNT]"] = {
1252379,
1293663,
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
["Golpe Subjugador"] = {
1252390,
},
["Espírito de K'aresh"] = {
1252394,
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
["Apavurro"] = {
1252406,
},
["Raiexplosivo"] = {
1252409,
},
["Impacto de Nuluarte"] = {
1252414,
1252417,
1252425,
1252429,
},
["Nova do Prodígio"] = {
1252416,
},
["Marcador de Sepultura"] = {
1252420,
1263823,
1263831,
1263834,
1263837,
1263841,
1263865,
1306419,
1306423,
},
["Raio Poderoso (Liberto)"] = {
1252431,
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
["Tempestade de Manguais"] = {
1252450,
1252621,
1252622,
1252628,
1282676,
1282677,
1282678,
1282679,
},
["Gira-gira (Veículo)"] = {
1252452,
},
["Teleport - Stormwind [DNT]"] = {
1252453,
},
["Teleport - Orgrimmar [DNT]"] = {
1252454,
},
["[DNT] Intro - Class - Choose Witch"] = {
1252462,
},
["[DNT] Intro - Class - Choose Monster Hunter"] = {
1252471,
},
["[DNT] Intro - Class - Choose Inquisitor"] = {
1252474,
},
["Spawn Treasure [DNT]"] = {
1252475,
1252476,
1277269,
1286087,
},
["Livrar das Teias"] = {
1252478,
},
["Escalando Trepadeira"] = {
1252479,
},
["[DNT] Interact Visual"] = {
1252480,
},
["[DNT] Oil Spill Clean Ping"] = {
1252483,
},
["[DNT] Summon Oil Spill p2"] = {
1252484,
},
["[DNT] Summon Oil Spill p1"] = {
1252485,
},
["Caçada Precipitada"] = {
1252486,
},
["Caçada Concentrada"] = {
1252487,
},
["Caçada Primorosa"] = {
1252488,
},
["Caçada Versátil"] = {
1252489,
},
["Limpar Derramamento de Óleo"] = {
1252490,
},
["[DNT] Clean Oil Spill Override"] = {
1252491,
},
["[DNT] Apply Oil Clean Override Area"] = {
1252492,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 02: Interact, Tripped (Hufton)"] = {
1252510,
},
["[DNT] Altar - Auto-Collect Missile"] = {
1252513,
1252520,
1252521,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 03: Interact, Tripped (Hufton)"] = {
1252518,
},
["Memory [DNT]"] = {
1252519,
1255961,
},
["Estouro Orbital"] = {
1252522,
1252701,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 04: Interact, Tripped (Hufton)"] = {
1252523,
},
["Bênção da Capivara"] = {
1252524,
},
["Cosmetic Orb"] = {
1252528,
},
["Ingredientes coletados"] = {
1252529,
},
["[DNT] Dak Departs"] = {
1252530,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 05: Interact, Tripped (Hufton)"] = {
1252531,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 06: Interact, Tripped (Hufton)"] = {
1252533,
},
["(DNT) Cosmetic - Sleep Zzz - Primal Dog"] = {
1252534,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 07: Interact, Tripped (Hufton)"] = {
1252538,
},
["Alma do Mundo"] = {
1252540,
},
["Dissociação"] = {
1252541,
},
["Carnificina!"] = {
1252542,
},
["[dnt] Silvermoon gardener loop - Shovel"] = {
1252547,
},
["Arrancar Cenoura"] = {
1252550,
},
["[DNT] Bomb Spore VFX"] = {
1252551,
1252553,
},
["12.0.5 Event - Prop Hunt - Controller Bunny - Area"] = {
1252552,
},
["Sombras Cadentes"] = {
1252555,
1252715,
1252886,
1252887,
},
["[dnt] Silvermoon gardener loop - spade dig"] = {
1252556,
},
["12.0 Z1 - Silvermoon Spawning - Cosmetic - Fire Beam Channel (RRN)"] = {
1252557,
},
["[dnt] Cosmetic - Read Book"] = {
1252561,
},
["Ataque Retalhador"] = {
1252564,
1252567,
},
["Enrolar Carretilha"] = {
1252574,
},
["Spent Wyrm Name Override [DNT]"] = {
1252579,
},
["Geração de Orbe"] = {
1252593,
1252605,
},
["Revirando Barril"] = {
1252603,
1252619,
1252620,
},
["Morte Coalescida"] = {
1252611,
},
["Sair do Sonho"] = {
1252615,
1252682,
1252689,
1252692,
},
["Sit (ground) + Hold Wine [DNT]"] = {
1252623,
},
["Atraindo a entidade..."] = {
1252626,
},
["Comando de Emboscada!"] = {
1252629,
1252643,
1252644,
},
["Coroa de Waverly"] = {
1252632,
},
["[DNT] Creature Blocker"] = {
1252636,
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
["Superar"] = {
1252645,
1252695,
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
["Lure Visual [DNT]"] = {
1252654,
1285808,
},
["[DNT] Death Sequence"] = {
1252657,
},
["[DNT] Treasure Hunting Beacon"] = {
1252658,
},
["[DNT] I am prepared to die"] = {
1252659,
},
["Tomo do Treino de Combate"] = {
1252671,
1253373,
},
["Esmagar Almas"] = {
1252672,
1252675,
1252676,
1252683,
1252704,
1252729,
1254347,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 08: Interact, Tripped (Hufton)"] = {
1252674,
},
["[DNT] Boss Whirlwind Knockback"] = {
1252677,
},
["Treasure - Unique, Simple 02 - The Cradle - Flavor - Throw Water 01 [DNT]"] = {
1252678,
},
["Treasure - Unique, Simple 02 - The Cradle - Flavor - Throw Water 02 [DNT]"] = {
1252680,
},
["12.0 Delves - TwilightsBlade02 - V01 - Summoner: Spawn Spell, Big (Hufton)"] = {
1252681,
},
["Cosmetic Void Cloud"] = {
1252684,
},
["Entrar na Refrega"] = {
1252685,
1252686,
1252687,
1252688,
1252694,
1252697,
},
["Vendaval Explosivo"] = {
1252690,
1252691,
1252733,
1258216,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 09: Interact, Tripped (Hufton)"] = {
1252693,
},
["Vanguarda Nula"] = {
1252703,
},
["Emissor Cósmico Ilegal"] = {
1252705,
1252710,
1252711,
1252744,
1252747,
1252831,
},
["[DNT] Z Axis Check"] = {
1252707,
},
["[DNT] Scale - 600%"] = {
1252712,
},
["[DNT] Void Assaults - System - Minor Scenario Eligible"] = {
1252717,
},
["[DNT] Scale 500%"] = {
1252718,
1253753,
},
["Ajuste Micélico"] = {
1252719,
},
["[DNT] Mod Speed -80%"] = {
1252720,
},
["12.0.5 Event - Prop Hunt - Player Aura - Player"] = {
1252721,
},
["Cell State 01"] = {
1252728,
},
["Cell State 02"] = {
1252730,
1252926,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 01: Interact, Untripped (Hufton)"] = {
1252732,
},
["Caminho do Mangusto"] = {
1252742,
},
["Conhecimento Infinito"] = {
1252745,
},
["[DNT] Fishing (Brain channel version)"] = {
1252746,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 02: Interact, Untripped (Hufton)"] = {
1252748,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 03: Interact, Untripped (Hufton)"] = {
1252749,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 04: Interact, Untripped (Hufton)"] = {
1252750,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 05: Interact, Untripped (Hufton)"] = {
1252751,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 06: Interact, Untripped (Hufton)"] = {
1252752,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 07: Interact, Untripped (Hufton)"] = {
1252753,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 08: Interact, Untripped (Hufton)"] = {
1252754,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 09: Interact, Untripped (Hufton)"] = {
1252755,
},
["Ruptura Orbital"] = {
1252757,
1252758,
},
["Passagem do Luminífero"] = {
1252762,
1252764,
1252767,
1252808,
1252810,
1252838,
},
["[DNT] Force Reaction - Make Captured Creatures Appear Hostile"] = {
1252768,
},
["Prop Hunt - Player Aura - Player - Hiding"] = {
1252773,
},
["12.0.5 Event - Prop Hunt - Player Aura - Player - Seeking"] = {
1252774,
},
["Learn Argent Pets [DNT]"] = {
1252775,
},
["Exibição do Temporizador"] = {
1252778,
},
["[DNT]Energy Visual Override"] = {
1252781,
1263309,
},
["[DNT]Energize Aura"] = {
1252783,
1252869,
1253524,
1253546,
},
["[DNT] Food Looted"] = {
1252784,
1252785,
},
["Tragam Ela para Casa"] = {
1252789,
},
["12.0.5 Event - Prop Hunt - Player - Port out of play area"] = {
1252795,
},
["Aspirador Biológico"] = {
1252797,
1252799,
},
["Talho Ondeante"] = {
1252798,
},
["Golpe Expungente"] = {
1252802,
1252806,
},
["Soltar Presa"] = {
1252809,
},
["[DNT] Pathing Aura"] = {
1252812,
},
["Frio da Morte"] = {
1252813,
1252816,
},
["Chamas de Jan'alai"] = {
1252817,
},
["Grito da Vitória de Akil'zon"] = {
1252818,
},
["Pacote de Prêmios Prolíficos"] = {
1252822,
1252858,
},
["Reciprocidade Debilitante"] = {
1252824,
1252826,
},
["Parar Dundun"] = {
1252827,
},
["Sulco do Caos"] = {
1252828,
1255434,
},
["Impacto Angustiante"] = {
1252829,
},
["Dust Cloud (DNT)"] = {
1252830,
},
["Chamado para Guerra de Nalorakk"] = {
1252832,
1257183,
},
["[DNT] Ghost VFX"] = {
1252833,
},
["Coletar Mapa de Comando de Eterluz"] = {
1252835,
},
["Coletar Suporte de Armas com Presas"] = {
1252836,
},
["Cosmetic - Void Beam [DNT]"] = {
1252837,
1253102,
1265050,
1266272,
},
["Coletar Treliça de Orgrimmar Serrilhada"] = {
1252839,
},
["Coletar Banco Coberto de Peles"] = {
1252840,
},
["Águas Calmas"] = {
1252841,
},
["[DNT] Green Spirit VFX"] = {
1252842,
},
["12.0.5 Event - Prop Hunt - Label Bunny - New Round"] = {
1252845,
},
["Aprender Mascotes Argênteos"] = {
1252847,
},
["Rugido Dilacerador de Almas"] = {
1252849,
1253788,
1253804,
1253809,
1253820,
1253822,
1253839,
1254266,
1254281,
},
["Energia Dominante"] = {
1252856,
1260224,
1273087,
1281785,
},
["Alma Lacerada"] = {
1252857,
1259708,
1259713,
},
["Arcane Leatherworking (DNT)"] = {
1252859,
},
["[DNT] Energy Visual Override"] = {
1252867,
1253526,
1253545,
},
["Multirraio Encolhedor"] = {
1252868,
},
["Coletar Forja Draenoriana"] = {
1252870,
},
["Lua Vermelha"] = {
1252871,
1253582,
},
["[PH] Attacker Aura - Tree A"] = {
1252872,
},
["Chuva Calmante"] = {
1252874,
},
["Tormenta Dupla"] = {
1252882,
},
["Consumir os Indignos"] = {
1252883,
1252884,
1257980,
1259359,
1259360,
1259361,
1271684,
},
["[DNT] Death Prevention Aura"] = {
1252888,
1252889,
1254591,
1260465,
1286337,
1286347,
1286361,
1286362,
1286366,
1286370,
1286371,
1286372,
1286373,
1286375,
1286389,
1297732,
1313557,
1313626,
1313632,
1314363,
1314577,
1318371,
1320570,
1320585,
},
["Raízes da Floresta"] = {
1252891,
},
["[DNT] Treasure Hunt Placement"] = {
1252892,
},
["[DNT] Remaining Creature Highlight"] = {
1252900,
},
["[DNT] Check if Treasure Spawned"] = {
1252901,
},
["Farstrider Weaponsmaster name override [DNT]"] = {
1252906,
},
["[dnt] Carrying Crate 12BE_BloodElf_Storage_Crate01"] = {
1252913,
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
["Emissário do Caos Ávido"] = {
1252918,
1252919,
1252930,
},
["Treasure - Unique, Simple 05 - Harandar - Flavor - Rescue Baby Potadpole 02 [DNT]"] = {
1252921,
},
["12.0.5 Event - Prop Hunt - Label Bunny - Hide Phase"] = {
1252922,
},
["Rótulo - Fase de Procurar"] = {
1252923,
},
["12.0.5 Event - Prop Hunt - Label Bunny - Game Over"] = {
1252924,
},
["Transbordamento Abundante"] = {
1252925,
},
["Feixe de Cela"] = {
1252932,
},
["Quebra da Realidade"] = {
1252933,
1254836,
},
["Espalhar Sementes para Pássaros"] = {
1252934,
},
["Dentro dos Limites do Mapa"] = {
1252935,
},
["[DNT]  Treasure Hunt Refresh"] = {
1252937,
},
["Treasure - Unique, Simple 05 - Harandar - Flavor - Ongoing Love from Spawned Rescued Baby Potadpole"] = {
1252938,
},
["Portal para Refúgio Clarargênteo"] = {
1252940,
},
["Orbe Absorvido"] = {
1252941,
1252944,
},
["Imbuição de Fogo Indômito"] = {
1252943,
1252947,
1252966,
1252976,
},
["Verificação de Local"] = {
1252946,
},
["Hold Gem [DNT]"] = {
1252948,
},
["[DNT] Void Sphere Cosmetic"] = {
1252949,
},
["[DNT] Radius Test"] = {
1252950,
},
["Linha de Cela Vertical"] = {
1252973,
},
["Enfraquecendo"] = {
1252974,
1252975,
},
["Capturar Filhote de Falcostruz"] = {
1253011,
1253012,
},
["[dnt] Carrying Hay Stack Bale 11EA_Earthen_Storage_HayStack01"] = {
1253013,
},
["Ejeção d'Água"] = {
1253014,
},
["Pescadores do Abismo - Veículo"] = {
1253017,
1253021,
},
["[DNT] Cancel Maintain"] = {
1253018,
},
["[DNT] Diver Suit - Visual"] = {
1253019,
1253020,
},
["Cristal da Aurora"] = {
1253022,
1253050,
1266624,
1266628,
1266732,
1285070,
1288058,
},
["Trindade da Mata"] = {
1253028,
},
["Cintilando"] = {
1253031,
1254398,
},
["[dnt] Grooming Livestock"] = {
1253034,
},
["Raiva Dominada"] = {
1253035,
},
["Seta de Rocha"] = {
1253037,
},
["Nu'lan"] = {
1253038,
1253039,
},
["Caixote de Relíquias Vazio"] = {
1253042,
},
["Procurar Caixote"] = {
1253043,
},
["Escamas"] = {
1253046,
},
["Criar Fogueira"] = {
1253049,
1253051,
1253075,
1253078,
1253083,
1266984,
},
["Summon Add 01"] = {
1253058,
1253061,
1253063,
},
["Maestria da Luz"] = {
1253059,
},
["Precisão da Luz"] = {
1253062,
1285656,
},
["Ataque Rompedor"] = {
1253065,
1253074,
1253161,
1253166,
1256931,
},
["Falange das Sombras"] = {
1253076,
1264237,
1264322,
1264326,
1264754,
1265586,
1284786,
},
["[DNT] Impact Visual"] = {
1253080,
1253513,
1253514,
1255403,
1258527,
1265331,
1270460,
1271321,
1271363,
1276689,
1276923,
1277150,
1277543,
1277926,
1291135,
1291388,
1291442,
1292365,
1292456,
1293278,
1303262,
1303292,
1304571,
1305220,
1308785,
1310658,
1313575,
1314047,
1314105,
1314107,
1314109,
1315595,
1316289,
1316290,
1316297,
1322985,
1323335,
1326582,
1328864,
1330279,
},
["[DNT] Ready Unarmed Animation"] = {
1253081,
},
["Add Ingredient 1 (DNT)"] = {
1253085,
},
["Add Ingredient 2 (DNT)"] = {
1253086,
},
["Presença Dominadora"] = {
1253087,
1253098,
},
["Add Ingredient 3 (DNT)"] = {
1253088,
},
["Add Ingrediant 4 (DNT)"] = {
1253091,
},
["Controle das Correntes"] = {
1253093,
},
["Coletar Olhar de Lunala da Sentinela"] = {
1253095,
},
["Coletar Fonte Vil"] = {
1253096,
},
["Fluxo Rápido"] = {
1253099,
},
["Barreira do Alvorecer"] = {
1253103,
1253104,
1253770,
1253771,
1262751,
},
["Hold Bottle [DNT]"] = {
1253105,
},
["Hold Clipboard [DNT]"] = {
1253107,
},
["Dead Drunk [DNT]"] = {
1253109,
},
["Pata de Florráptor Fenecido"] = {
1253110,
1255226,
},
["Ídolo Perdido dos Hash'ey"] = {
1253111,
1282913,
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
1259442,
1259443,
},
["Dádiva da Luz"] = {
1253116,
1259228,
1259741,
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
1260076,
1260079,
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
["Farstrider Bowmaster name override [DNT]"] = {
1253134,
},
["Trigger Remove Ingredient 1 Aura (DNT)"] = {
1253135,
},
["Corda de Arpão - Canalizar"] = {
1253139,
1260097,
1293632,
1293634,
},
["[DNT] Health Aura - Set to 5"] = {
1253141,
},
["[dnt] Cosmetic - Shoot Bow - Missile, Impact, At Inanimate Solid"] = {
1253142,
},
["[DNT] Health Aura - Set to 99"] = {
1253143,
},
["Bolha de Baiacu"] = {
1253145,
1288888,
1288890,
},
["[DNT] Pufferfish - Mod Scale"] = {
1253146,
},
["[DNT] Health Aura - Set to 3"] = {
1253147,
},
["12.0 Delves - TwilightsBlade02 - V02 - Cage: Teleport (Hufton)"] = {
1253150,
},
["[DNT] Health Aura - Set to 10"] = {
1253153,
},
["[DNT] Shark Attack - Provoke"] = {
1253154,
},
["Nether Visual [DNT]"] = {
1253156,
1253157,
},
["[DNT] Shark Attack - Vehicle Ride"] = {
1253158,
1278263,
1278264,
},
["[DNT] Shark Attack - Vehicle Cover"] = {
1253159,
},
["[DNT] Shark Attack - Danger Radius"] = {
1253160,
},
["Trigger Ingredient 1 Visual (DNT)"] = {
1253163,
},
["[dnt] Cosmetic - Generic - Attack1H - Inanimate Object - Targets String ID"] = {
1253164,
},
["Hold Scroll [DNT]"] = {
1253178,
},
["Summon Add 02"] = {
1253179,
1253180,
1253181,
},
["[DNT] Do Nothing"] = {
1253184,
},
["Impacto de Geração de Orbe"] = {
1253188,
},
["Tentando Pegar"] = {
1253198,
},
["[DNT] Sporbit Despawn - Cosmetic"] = {
1253215,
},
["Centelha da Floração Solar"] = {
1253226,
},
["Projéteis de Magia Nula"] = {
1253227,
1253228,
1253229,
1253230,
1253237,
},
["[DNT] Door VFX"] = {
1253235,
},
["Corrupção do Estufamento"] = {
1253240,
},
["Summon Add 03"] = {
1253245,
1275788,
},
["[DNT] Scale -500%"] = {
1253247,
1253376,
},
["Ímpeto da Floração Solar"] = {
1253252,
},
["Abalo Vorpal"] = {
1253254,
1281756,
},
["Escolher Habilidade de Batida"] = {
1253258,
},
["Cell State 03"] = {
1253266,
1273135,
},
["Estouro de Raiz"] = {
1253267,
},
["Coletar Decoração de Teste"] = {
1253273,
},
["Tinto Elrendar de Areyn"] = {
1253282,
1257808,
1257863,
},
["Claret Crepúsculo de Zalene"] = {
1253287,
1257830,
1257894,
},
["Sair / Desistir"] = {
1253289,
},
["Trigger Remove Ingredient 2 Aura (DNT)"] = {
1253293,
},
["Trigger Remove Ingredient 3 Aura (DNT)"] = {
1253294,
},
["Trigger Remove Ingredient 4 Aura (DNT)"] = {
1253295,
},
["Trituratron 9000 Míni"] = {
1253296,
1253301,
},
["Aprender Disparada"] = {
1253297,
},
["Rosé Gargalhante de Sheri"] = {
1253299,
1253300,
1257828,
1257892,
},
["Maldição da Vertigem"] = {
1253302,
1253303,
},
["Kill Credit - Dead Scar (NJS)"] = {
1253309,
},
["Impositor da Animação"] = {
1253319,
1253323,
},
["Recrescimento Vicioso"] = {
1253320,
},
["Wagon Reigns to Hawkstrider [DNT]"] = {
1253324,
},
["Trigger Ingredient 2 Visual (DNT)"] = {
1253328,
},
["Bravura do Caçador"] = {
1253329,
1254098,
},
["Infusão Arcana de Limien"] = {
1253330,
1253331,
1257817,
1257887,
},
["Trigger Ingredient 3 Visual (DNT)"] = {
1253334,
},
["Trigger Ingredient 4 Visual (DNT)"] = {
1253335,
},
["Imitação de Hadggar de Kryenna"] = {
1253336,
1253337,
1257809,
1258410,
1258411,
},
["Hold Gun [DNT]"] = {
1253338,
},
["Hold [DNT]"] = {
1253339,
},
["Hold Poison [DNT]"] = {
1253340,
},
["Hold Poisoned Weapon [DNT]"] = {
1253342,
},
["Cupcake Tray [DNT]"] = {
1253343,
},
["Chope de Almismelão de Landraelanis"] = {
1253344,
1253345,
1257811,
1257885,
},
["Visão de Nubiambular da Garça"] = {
1253347,
1256593,
1257801,
},
["Essência de Borboleta de Nara"] = {
1253350,
1257824,
1257889,
},
["Merlot Dançante de Ocaso"] = {
1253352,
1257823,
1257888,
},
["Arcane Cupcake [DNT]"] = {
1253353,
},
["Blanc Velolucente de Vehn"] = {
1253354,
1257829,
1257893,
},
["Portal para o Sacrário da Luz"] = {
1253355,
},
["Sabre Abissal"] = {
1253357,
1265822,
},
["Dualidade do Tormento"] = {
1253358,
},
["Florete Resplandecente"] = {
1253359,
1266012,
},
["Medalhão Instável de Mana"] = {
1253360,
},
["Episódio Sanguíneo de Quarelestra"] = {
1253361,
1257826,
1257891,
},
["Ascensão Meteórica"] = {
1253377,
},
["[dnt] Pet Livestock"] = {
1253390,
},
["Queda Meteórica"] = {
1253391,
},
["[DNT] Spewing Deathcap Cosmetic"] = {
1253392,
},
["Caminho do Oblívio"] = {
1253399,
},
["[DNT] Lightbloom Arrival Cosmetic"] = {
1253401,
},
["Estado da Matéria"] = {
1253402,
},
["[DNT] Bird Despawn Spell"] = {
1253403,
1253405,
},
["Arcane Wine Glass [DNT]"] = {
1253406,
1304223,
},
["Aprender Escudo"] = {
1253412,
},
["Ecos Celestiais"] = {
1253415,
1256312,
},
["Fishing (Tuskarr Pole + Bird Bobber) [DNT]"] = {
1253417,
},
["12.0.5 Event - Prop Hunt - Prop - Basic Furniture - Summon (Hiding)"] = {
1253420,
},
["Prop Hunt - Get Furniture - Chair"] = {
1253421,
},
["Prop Hunt - Get Furniture - 00 Random"] = {
1253422,
},
["Throw Special 12TB_TwilightsBlade_Decor_Skull01 [DNT]"] = {
1253423,
},
["Prop Hunt - Get Furniture - Table"] = {
1253430,
},
["Imunidade de Rebanho"] = {
1253431,
1253432,
1253434,
},
["Wila'ma, Loa dos Viajantes"] = {
1253437,
},
["Shadra, Loa do Subterfúgio"] = {
1253438,
},
["Dundun, Loa da Abundância"] = {
1253439,
},
["Puul, Loa do Perigo"] = {
1253440,
},
["Oe, Loa do Crescimento"] = {
1253441,
},
["Chama Solar"] = {
1253446,
},
["Nova Solar"] = {
1253448,
},
["[DNT] Lightbloom Arrival Cosmetic - Flower"] = {
1253450,
},
["12.0 Delves - TwilightsBlade02 - V02 - Hostage: Interact Spell (Hufton)"] = {
1253453,
},
["Smith's Apprentice name override [DNT]"] = {
1253457,
},
["12.0 Delves - TwilightsBlade02 - V02 - Hostage: Spawn Spell (Hufton)"] = {
1253458,
},
["12.0.5 Event - Prop Hunt - Seeking - Look - Cap"] = {
1253459,
},
["[dnt] Channel: Arcane Beam to Target"] = {
1253465,
1255242,
},
["Segurando um Sapérculo"] = {
1253466,
},
["Cosmetic - WASit01 (Lower/Upper Body - High/Low Priority) (Anim Kit)"] = {
1253467,
1304130,
},
["[DNT] Health - UIWidget"] = {
1253468,
1290137,
},
["[DNT] Health - UIWidget - 1"] = {
1253469,
1255984,
},
["[DNT] Health - UIWidget - 2"] = {
1253470,
1255986,
},
["[DNT] Health - UIWidget - 3"] = {
1253471,
1255987,
},
["[DNT] Health - UIWidget - 4+"] = {
1253472,
1255988,
},
["Círculo Definhante"] = {
1253482,
1253483,
1253484,
1253485,
1318985,
1320899,
1320900,
1320901,
1320902,
1320903,
},
["Eco Atroz"] = {
1253489,
},
["Pergaminho de Logística"] = {
1253492,
},
["Corrupção do Superpredador"] = {
1253493,
1261203,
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
["Throw Ingredient 1 (DNT)"] = {
1253503,
},
["Throw Ingredient 2 (DNT)"] = {
1253504,
},
["Throw Ingredient 3 (DNT)"] = {
1253505,
},
["Throw Ingredient 4 (DNT)"] = {
1253506,
},
["Hold Crystal Basket [DNT]"] = {
1253509,
},
["Romper do Sol"] = {
1253510,
},
["[DNT] Airborne"] = {
1253512,
},
["Desforra da Bruaca"] = {
1253515,
1253516,
1253517,
1253518,
1255585,
1255586,
1255587,
1255588,
1330586,
},
["[DNT] Intro - Attributes - Player Choice"] = {
1253522,
},
["[DNT] Intro - Class - Player Choice"] = {
1253523,
},
["[DNT] Intro - Armor - Player Choice"] = {
1253525,
},
["[DNT] Team Name"] = {
1253533,
1253534,
1253535,
1253536,
},
["[dnt] - Show Ranged Weapon on  Back"] = {
1253537,
},
["Sinete Abençoado"] = {
1253547,
},
["Varapau Santificado"] = {
1253548,
},
["Raiz do Mundo da Luz Cingidora"] = {
1253549,
},
["Varapau Nulificado"] = {
1253550,
1253551,
},
["[DNT] Patram Cosmetic"] = {
1253553,
},
["[DNT] Skip First Housing Tutorial"] = {
1253555,
},
["[DNT] Borrow Gold from Lyssabel"] = {
1253557,
},
["[DNT] Borrow Gold from Tocho"] = {
1253559,
},
["[DNT] Dead Shredclaw Phase Shift"] = {
1253560,
},
["[DNT] Steward Money Check (RPS)"] = {
1253561,
},
["Increment NPE Status (DNT)"] = {
1253566,
},
["Núcleo de Mana Esgotado"] = {
1253571,
},
["House Purchase Cover Spell [DNT]"] = {
1253572,
},
["O Vale Ofuscante"] = {
1253573,
1253576,
},
["[DNT] House Denied Convo - Repeat"] = {
1253578,
},
["[DNT] House Denied - 01"] = {
1253579,
},
["[DNT] Common Chest Missile"] = {
1253581,
1253587,
},
["[DNT] Treasure Missiles"] = {
1253583,
},
["[DNT] Epic Chest Missile"] = {
1253584,
1253586,
},
["12.0 Delves - TwilightsBlade02 - V02 - Door: Interact (Hufton)"] = {
1253585,
},
["[dnt] Carrying TB storage Crate"] = {
1253588,
1303822,
},
["Dominar as Trevas"] = {
1253590,
1253591,
1253827,
1253845,
},
["12.0.5 Event - Prop Hunt - Seeking - Look - Area Trigger"] = {
1253594,
},
["Ira Lunar"] = {
1253600,
1253609,
},
["[DNT] HS"] = {
1253602,
},
["[DNT] Test HS"] = {
1253604,
1253613,
},
["12.0.5 Event - Prop Hunt - Seeking - Look - Area Trigger - Summon Beam"] = {
1253606,
},
["12.0.5 Event - Prop Hunt - Seeking - Look - Area Trigger - Beam"] = {
1253608,
},
["Impostor!"] = {
1253611,
},
["Trabalho em equipe"] = {
1253612,
1253633,
1253635,
1256636,
1256638,
1256641,
},
["Dilúvio Arcano"] = {
1253614,
1291020,
1293598,
},
["Companheiro Brakko"] = {
1253615,
},
["Momento de Compra de Casa"] = {
1253617,
1260705,
},
["[DNT] Alpha'd Out"] = {
1253622,
1254932,
},
["Sombras Estilhaçadas"] = {
1253624,
},
["[DNT] HS Missile Spawn Spell - Beam Visual"] = {
1253627,
},
["[DNT] Distant Boss Cosmetic (HCR)"] = {
1253631,
},
["Companheiro Tuktuk"] = {
1253632,
},
["Companheiro Ziny"] = {
1253634,
},
["Caça-vultos"] = {
1253647,
},
["Tiro Sombrio"] = {
1253650,
},
["[DNT] Flag House Purchased"] = {
1253658,
},
["Arranca-erva Crescinistro"] = {
1253664,
1253666,
1253667,
1254708,
1254709,
},
["Rasura Veloz"] = {
1253668,
},
["Punhalada do Caos"] = {
1253670,
},
["Play Stay A While Scene (DNT)"] = {
1253673,
1278037,
1278038,
1278039,
1278040,
1278041,
1278042,
1278043,
1278044,
1278143,
1278144,
1278270,
1278745,
1278758,
1278881,
1278992,
1279404,
1279435,
1279460,
1281717,
1282191,
1282193,
1282195,
1282508,
1282957,
1283104,
1283108,
1291611,
1292475,
1293194,
1293500,
1293514,
1293859,
1293982,
1294056,
1294517,
1295000,
1295104,
1301525,
1302620,
1304934,
1308904,
1309021,
1309749,
1310350,
},
["[DNT] Let Go"] = {
1253674,
},
["Açoite Mental em Massa"] = {
1253677,
},
["Diário da Vigília Cinzenta"] = {
1253678,
},
["Void Add Spawn"] = {
1253679,
},
["[DNT] AADC Spell Override Aura"] = {
1253682,
},
["Proteção do Magiguarda"] = {
1253683,
1253686,
1278049,
1284466,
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
["[DNT] Block"] = {
1253689,
1253841,
},
["[DNT] Sword"] = {
1253692,
},
["[DNT] 1 Hit"] = {
1253699,
},
["[DNT] Attack Aura Override"] = {
1253702,
},
["Elo Neural"] = {
1253705,
1253707,
1253709,
1253710,
1253773,
1271429,
1280215,
},
["Coletar Prateleira de Parede Coberta de Peles"] = {
1253706,
},
["[DNT] Talking Head: Scenario C2 S1"] = {
1253708,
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
["Punição Maior"] = {
1253724,
1253725,
},
["[DNT] Shrink Portal"] = {
1253727,
},
["[DNT] Lysikas Stealth"] = {
1253728,
},
["Piedade da Rompenoite"] = {
1253729,
},
["[DNT] Housing - Tutorials - Send Goodbye Ping"] = {
1253731,
},
["[DNT] Ping My Steward Guardian"] = {
1253735,
},
["Estraçalhar Carne"] = {
1253739,
},
["[DNT] Force React - All Friendly"] = {
1253742,
},
["Vulnerabilidade à Fissura"] = {
1253744,
},
["Aprendeu a Habilidade de Artefato"] = {
1253747,
},
["[DNT] Roll"] = {
1253758,
},
["Pegar Focalizador de Meridiano"] = {
1253762,
},
["Permitir Combate em Veículo"] = {
1253766,
},
["Consertar Conduíte de Meridiano"] = {
1253768,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 11: Interact, Untripped (Hufton)"] = {
1253776,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 11: Interact, Tripped (Hufton)"] = {
1253777,
},
["[DNT] Tutorial Q02 - Teleport NOT Available"] = {
1253778,
},
["[DNT] Training Dummy - Update Interactions"] = {
1253787,
1253791,
1253792,
1253814,
},
["Rugido Dizimador"] = {
1253799,
1253982,
},
["Bulbilúmen"] = {
1253801,
1253865,
},
["[DNT] Arcane Charge Pickup - Summoned"] = {
1253802,
},
["[DNT] Summon Arcane Charge - Missile"] = {
1253806,
},
["Abrir Fogo"] = {
1253807,
},
["[DNT] Summon Arcane Charge"] = {
1253808,
},
["[DNT] Summon Arcane Charge - Multi"] = {
1253810,
},
["Óculos do Técnico do Meridiano"] = {
1253816,
1269720,
1277790,
},
["Foco Sobrenatural"] = {
1253817,
},
["Efeitos Cosméticos da Estrela Negra"] = {
1253818,
},
["Realinhar Meridianos"] = {
1253819,
},
["Exit Visual [DNT]"] = {
1253821,
},
["Coletar Espreguiçadeira Alada Sin'dorei"] = {
1253829,
},
["Errar, Jamais"] = {
1253830,
},
["Armamentos Santificados"] = {
1253831,
1253836,
},
["[DNT] Block Stun"] = {
1253837,
1253849,
},
["Garras Arcanas"] = {
1253846,
},
["Dispersão Brilhante"] = {
1253848,
1253855,
1253864,
1253886,
1253890,
1253910,
1255503,
1282790,
},
["Floração Cadavérica"] = {
1253850,
},
["Teleport Impact [DNT]"] = {
1253853,
},
["[DNT] Ranged Attack"] = {
1253858,
},
["[DNT]Window Beam"] = {
1253861,
},
["Grito da Putrefação da Mente"] = {
1253863,
1253872,
},
["[DNT] Maintain Range"] = {
1253866,
},
["Lança do Paraíso"] = {
1253878,
1263970,
1266620,
1267049,
1286577,
},
["[DNT] Ping Area"] = {
1253885,
1272322,
},
["Condicionamento"] = {
1253887,
},
["Vigília do Batedor"] = {
1253892,
1286400,
},
["Consumidor de Energia"] = {
1253893,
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
["Salva da Estrela do Caos"] = {
1253900,
1253901,
1253904,
},
["Expulsão de Alma"] = {
1253909,
1279514,
1279517,
},
["Sit [DNT]"] = {
1253912,
},
["Glaives do Paraíso"] = {
1253915,
1253984,
1254076,
1254077,
},
["Glória do Imperador"] = {
1253917,
1253918,
1265487,
1265490,
1266255,
1270853,
},
["[DNT] Dunk Charge - Complete"] = {
1253920,
},
["[DNT] Dunk Charge - Transform Cover"] = {
1253921,
},
["Coletar Banco Ornado de Altaforja"] = {
1253922,
},
["Petalasa Brilhante"] = {
1253924,
},
["[DNT] Stabilizer Beam - Area Trigger"] = {
1253925,
},
["Petalasa Vibrante"] = {
1253927,
},
["Planasporo Cerúleo"] = {
1253929,
},
["Mas Eu Me Recuso!"] = {
1253930,
},
["Incompleto"] = {
1253935,
},
["Planasporo Rubicundo"] = {
1253938,
},
["Munição do Mangusto"] = {
1253945,
},
["Channel: Arcane Hands [DNT]"] = {
1253948,
},
["12.0.5 Event - Prop Hunt - Prop - Pick up Furniture (Drop)"] = {
1253949,
},
["Transição de Fase F1 -> F2"] = {
1253952,
},
["Gorja do Tamanho de um Iaque"] = {
1253957,
},
["Arcane Hands [DNT]"] = {
1253963,
},
["Mutilada pela Luz"] = {
1253965,
},
["Voo Caótico"] = {
1253970,
1255764,
1255766,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 10: Interact, Untripped (Hufton)"] = {
1253971,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 10: Interact, Tripped (Hufton)"] = {
1253972,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 12: Interact, Untripped (Hufton)"] = {
1253975,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 12: Interact, Tripped (Hufton)"] = {
1253976,
},
["Tiro de Rajada"] = {
1253978,
1253979,
1253986,
1253990,
1282966,
},
["[DNT] Bomb"] = {
1253983,
1253993,
1253997,
},
["Chute Galerozento"] = {
1253988,
},
["Gritos dos Caídos"] = {
1253996,
1254175,
1254200,
1259729,
1259731,
1259733,
},
["Sofrimento Eterno"] = {
1254010,
1254016,
1254025,
1254043,
},
["Estouro de Banana!"] = {
1254013,
1254050,
},
["Asas de Caos"] = {
1254020,
},
["Cuspe de Sangue"] = {
1254023,
},
["Pata sem Pausa"] = {
1254034,
},
["Perseguição do Predador"] = {
1254035,
},
["12.0.5 Event - Prop Hunt - Controller Bunny - Area - Circle Visual"] = {
1254047,
},
["12.0.5 Event - Prop Hunt - Controller Bunny - Area - Hide - Circle Visual"] = {
1254049,
},
["Armadilha de Banana"] = {
1254052,
},
["[DNT] Override Name: Kalgorg"] = {
1254055,
},
["Estilingue de Lama"] = {
1254058,
1254060,
1254062,
1254063,
1254067,
},
["Herdeiro do Céu da Meia-noite"] = {
1254061,
},
["Poça Lamacenta"] = {
1254064,
},
["[DNT] Summoning Boss"] = {
1254070,
1254075,
1254082,
1254085,
1254095,
1254097,
},
["[DNT] Pistol Visual"] = {
1254071,
},
["Truques do Aéter"] = {
1254074,
1254078,
},
["Evocar Senhor do Caos"] = {
1254080,
},
["Projeção Fraturada"] = {
1254081,
1254086,
},
["Salpico de Lama"] = {
1254084,
},
["Fratura Sombria"] = {
1254088,
1254299,
},
["Harmonização com o Éter"] = {
1254092,
},
["Laceração Caótica"] = {
1254093,
},
["Render Essência"] = {
1254096,
1257268,
1284797,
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
["Sinalizador de Fase Forjado a Luz"] = {
1254117,
1254118,
},
["Colapso da Singularidade"] = {
1254159,
1254410,
1254411,
},
["Bocanhinhas"] = {
1254162,
},
["Adagas Úmbreas"] = {
1254163,
},
["Proliferação Fraturada"] = {
1254169,
},
["[DNT] Fish"] = {
1254171,
},
["12.0 Delves - TwilightsBlade02 - V02 - Intro Enemy: Reset (Hufton)"] = {
1254190,
},
["Embate Sombrio"] = {
1254191,
1254204,
},
["Saul Escorregadio"] = {
1254201,
},
["Retirada Estável"] = {
1254202,
},
["Peixeira May"] = {
1254207,
},
["Keith Palipeixe"] = {
1254208,
},
["[DNT] Scale +50%"] = {
1254209,
},
["Teceterra"] = {
1254210,
},
["Iva Festiva"] = {
1254212,
},
["Paco Empacotado"] = {
1254213,
},
["[DNT] Give Me Swirly Ball"] = {
1254218,
},
["[DNT] Void Rift Decal"] = {
1254226,
},
["Desmaterialização Errática"] = {
1254239,
},
["Estouro Atador"] = {
1254240,
1254241,
},
["Alvo de Salto"] = {
1254242,
},
["Recuo do Caos"] = {
1254248,
1255700,
},
["[DNT] Area Trigger Cosmetic"] = {
1254249,
1292649,
},
["Lágrimas de L'ura"] = {
1254250,
1254257,
1254258,
1254259,
1254262,
},
["Correnteza Intensa"] = {
1254251,
},
["Lamento do Naaru"] = {
1254256,
},
["Void Portal Summon: Void Being [DNT]"] = {
1254260,
},
["Dardo do Caos"] = {
1254261,
},
["Adagas do Toque Mortal"] = {
1254265,
},
["Colisão Estelar"] = {
1254291,
1254292,
1254293,
1254297,
},
["Feixe Carbonizador"] = {
1254307,
1254310,
},
["Cosmetic - Fireball Always misses current Target"] = {
1254313,
},
["Read Scroll [DNT]"] = {
1254317,
},
["[DNT] Seal"] = {
1254319,
},
["[DNT] Seal!!"] = {
1254334,
},
["Aprender Desviar"] = {
1254335,
},
["Perversidade do Aéter"] = {
1254337,
1254340,
1254351,
1254352,
1254434,
1254445,
},
["Cristal Vilcórdio Instável"] = {
1254339,
1255200,
1266821,
},
["Energia Projetada"] = {
1254343,
},
["[DNT] Victory!"] = {
1254349,
1254357,
1254371,
1254374,
1254936,
},
["Explosão Umbrática"] = {
1254350,
},
["(PH LEGION REMIX MOUNT)"] = {
1254363,
},
["12.0.5 Event - Prop Hunt - Furniture - Can Grab More"] = {
1254366,
},
["12.0.5 Event - Prop Hunt - Furniture - Can Drop"] = {
1254367,
},
["Propulsão Umbrática"] = {
1254370,
},
["Rugido Pavoroso"] = {
1254373,
},
["Sapérculo Bagateado"] = {
1254376,
},
["Mascote de Filhote Guardião"] = {
1254381,
},
["Dilúvio Cósmico"] = {
1254387,
1254388,
1254389,
},
["Lodo Cósmico"] = {
1254392,
},
["[DNT]Inactive Book"] = {
1254393,
},
["Ovo de Sapérculo"] = {
1254394,
},
["Arremessar Sapérculo"] = {
1254399,
},
["Caminho dos Correventos"] = {
1254400,
},
["Interrupt [DNT]"] = {
1254402,
},
["Periodic [DNT]"] = {
1254404,
},
["Talking [DNT]"] = {
1254405,
},
["Massas Inquietas"] = {
1254441,
},
["12.0.5 Event - Prop Hunt - Furniture - Walking"] = {
1254454,
},
["Arraso da Chaga do Caos"] = {
1254455,
1254456,
1254457,
1254561,
1254583,
1254769,
1286394,
1286397,
},
["[DNT] Boo!"] = {
1254458,
1254459,
1254467,
1254468,
1254469,
1254485,
1254501,
1254502,
1254503,
1254922,
1254923,
},
["[DNT] Kids Keep Talking 01"] = {
1254470,
},
["[DNT] Kids Keep Talking 02"] = {
1254471,
},
["[DNT] Kids Keep Laughing"] = {
1254472,
},
["[DNT] Kid Done Laughing"] = {
1254473,
},
["[DNT] Kid Done Talking 02"] = {
1254474,
},
["[DNT] Kid Done Talking 01"] = {
1254476,
},
["[DNT] Delay While Moving - 1 sec"] = {
1254481,
},
["[DNT] Done Delaying"] = {
1254482,
},
["[DNT] Random Delay Dummy Aura 1-3 Seconds"] = {
1254483,
},
["[DNT]Animate Codex"] = {
1254493,
},
["[DNT] Fragile Supplies"] = {
1254511,
},
["Queimar Tudo"] = {
1254512,
},
["Guardiões dos Percursos Temporais"] = {
1254513,
},
["Geleia Coalescida"] = {
1254514,
},
["Prop Hunt - Get Furniture - Tombstone"] = {
1254515,
},
["Marcar Sobrevivente"] = {
1254519,
},
["Proteção Gelatinosa"] = {
1254520,
},
["[DNT] Destroy Explosion"] = {
1254522,
},
["Sobrecarga Arcana!"] = {
1254525,
},
["Debug Test"] = {
1254530,
},
["Orbe de Reabastecimento"] = {
1254534,
1254570,
1254577,
1254752,
},
["[DNT] Ping Arcane Charge Summon"] = {
1254535,
},
["[DNT]Bookcase Sparkle"] = {
1254536,
},
["[DNT]Book Missile"] = {
1254542,
1254544,
1254554,
},
["[DNT]Summon Arcane Tome"] = {
1254543,
},
["[DNT] Summon Arcane Charge on Death"] = {
1254547,
},
["Caminho do Desmazelo Sombrio"] = {
1254551,
},
["Caminho da Praga Implacável"] = {
1254555,
},
["Caminho do Pináculo Culminante"] = {
1254557,
},
["Caminho das Profundezas Cavernosas"] = {
1254559,
},
["Caminho do Núcleo Rachado"] = {
1254563,
},
["Guinchado Atroz"] = {
1254566,
1254569,
},
["[DNT] Spawn Drust Native Female"] = {
1254568,
},
["Caminho da Magistralidade Dedicada"] = {
1254572,
},
["[DNT]RP Fighting"] = {
1254587,
},
["Geração de Cristal"] = {
1254592,
},
["[DNT] Mysterious Iridescence - Contagion Checker"] = {
1254593,
},
["Liberação de Energia"] = {
1254595,
},
["[DNT] Outro"] = {
1254597,
1261353,
1261406,
1261408,
1269083,
1269115,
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
["Recompensa do Caça-tesouros"] = {
1254631,
1293799,
},
["Coletar Cerca Quebrada do Marco do Fundador"] = {
1254632,
},
["Coletar Cerca Velha e Quebrada do Marco do Fundador"] = {
1254633,
},
["Disenchant [DNT]"] = {
1254634,
},
["Maré Negra"] = {
1254635,
1263253,
1263255,
1263256,
1285719,
1287074,
},
["Coletar Cadeira Estofada Macia"] = {
1254636,
},
["Ignição do Imo Solar"] = {
1254638,
1257988,
1257989,
},
["Coletar Bacia Fúngica do Jardim Verdejante"] = {
1254639,
},
["Prisma Flamissolar"] = {
1254640,
1255504,
},
["Glóbulo Putrefato"] = {
1254641,
1257925,
1257969,
},
["Nascente Trovejante"] = {
1254642,
1254644,
},
["Chama Medonha"] = {
1254643,
},
["Desobediência Desperta"] = {
1254651,
},
["[DNT] Lost Balloon pt. 1"] = {
1254664,
},
["[DNT] Lost Balloon pt. 2 - Maintain Summon"] = {
1254665,
},
["Chakram Ricocheteante"] = {
1254666,
},
["[DNT] Lost Balloon pt. 3"] = {
1254667,
},
["[DNT] Lost Balloon pt. 4 - Returned Balloon"] = {
1254668,
},
["Garra Ígnea"] = {
1254671,
1254672,
},
["Aurora Fulgurante"] = {
1254673,
},
["[DNT] Lost Balloon pt. 5 - Balloon Pickup Trigger"] = {
1254674,
},
["[DNT] Lost Balloon pt. 6 - Balloon Invisibility Aura"] = {
1254675,
},
["Garras Eólicas"] = {
1254676,
1254677,
},
["Vento Colérico"] = {
1254678,
1254679,
},
["[DNT] Lost Balloon pt. 7 - Cosmetic NPC Summon"] = {
1254680,
},
["[DNT] Grant Kill Credit in Radius: Good Neighbor [20]"] = {
1254681,
},
["Canção do Vendaval"] = {
1254682,
1254683,
1254684,
1254685,
},
["Faminto por Sangue"] = {
1254689,
1254690,
1254691,
},
["[DNT] Brain Channel - Applaud Anim - 3 sec"] = {
1254692,
},
["[DNT] Summon Invasive Roots"] = {
1254693,
},
["Consertar Mecanotanque"] = {
1254695,
},
["[DNT] Launch Quest - HWT"] = {
1254696,
},
["[DNT] Oil Spill Cooldown"] = {
1254698,
},
["Elixir Evasivo"] = {
1254699,
1254700,
1261065,
},
["[DNT] Suspicious Rock"] = {
1254701,
},
["[DNT] Ping Rock"] = {
1254702,
},
["[DNT] Highlight Spectral Sight"] = {
1254703,
},
["[DNT] Summon Bonus Power"] = {
1254705,
1254765,
1254920,
1254930,
},
["Quebrar Ilusão"] = {
1254707,
},
["Fervor da Meia-noite"] = {
1254711,
1254712,
},
["Nightborne Seamless Transfer Screen Effect (DNT)"] = {
1254713,
},
["Chuva Rejuvenescedora"] = {
1254714,
},
["Baluarte do Crepúsculo"] = {
1254715,
1254718,
},
["[DNT] Dirt Cosmetic"] = {
1254717,
1254753,
},
["[DNT] Quest Complete, Push Quest"] = {
1254723,
},
["Devoção do Crepúsculo"] = {
1254724,
1254891,
},
["Olho da Revelação"] = {
1254731,
1254733,
1254751,
1254754,
1254755,
},
["Beber da Jarra"] = {
1254732,
},
["[DNT] Kill Credit - Item Purchased"] = {
1254734,
},
["[DNT] Q03 - Quest Abandon"] = {
1254736,
},
["[DNT] Lockbox Destroyed"] = {
1254737,
},
["[TEST] Mysterious Opalescent Iridescence"] = {
1254749,
},
["12.0.5 Event - Prop Hunt - Controller Bunny - Area - Enter Scenario Only"] = {
1254759,
},
["Golpe Paranoico"] = {
1254760,
},
["Salva de Projéteis das Épocas"] = {
1254761,
1255423,
},
["12.0.5 Event - Prop Hunt - Controller Bunny - Area - Hide And Seek Only"] = {
1254764,
},
["[DNT] Stealth"] = {
1254773,
},
["Estilhaço de Chave de Cofre"] = {
1254774,
},
["12.0 Delves - TwilightsBlade02 - V03 - Entangler: Spawn Spell"] = {
1254776,
},
["Esfregando Chão (c/ esponja e bolhas) (Haranir)"] = {
1254778,
},
["[DNT] Arcane Blistercreep Cosmetic"] = {
1254781,
},
["Rapidez de Garra"] = {
1254816,
},
["Seta de Agrilhoamento"] = {
1254817,
},
["TEST - Material Orb"] = {
1254821,
},
["Confidente Lumináureo"] = {
1254822,
},
["Tirando de Serviço"] = {
1254825,
},
["12.0.5 Event - Prop Hunt - Prop - Hiding (invis to non hiders)"] = {
1254831,
},
["[TEST] Mysterious Opalescent Aura"] = {
1254835,
},
["Teleporte: Pico dos Correventos"] = {
1254840,
},
["Canto Perene"] = {
1254841,
1254843,
1255203,
1255204,
},
["[DNT] Storm LT Cosmetic Spawning"] = {
1254842,
1254845,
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
["Nova Devoradora"] = {
1254856,
},
["Coletar Porta da Frente do Marco do Fundador"] = {
1254859,
},
["Escolha de Área Feita"] = {
1254861,
},
["Escolha de Área Redefinida"] = {
1254863,
},
["[DNT]Deathless Chest Interaction Aura"] = {
1254875,
},
["[DNT]Cancel Deathless Chest Aura"] = {
1254876,
},
["Excedente de Pesquisa"] = {
1254877,
1254878,
1254879,
1254880,
},
["[DNT] Riding Yak Pack Aura"] = {
1254881,
},
["Ventos Quentes de Verão"] = {
1254882,
1254961,
1256928,
1256929,
1256930,
1256932,
},
["Suporte de Galinhas"] = {
1254883,
},
["[DNT] Riding Yak - Summon"] = {
1254885,
},
["Rasgo Crepuscular"] = {
1254886,
1255244,
1255245,
},
["[DNT] Riding Yak - Maintain Summons"] = {
1254887,
1287215,
},
["[DNT] Grab Hen"] = {
1254888,
},
["Poder do Crepúsculo"] = {
1254889,
1254890,
},
["[DNT] Hen Hop On"] = {
1254893,
},
["[DNT] Boss Temp Invis"] = {
1254895,
},
["[DNT] Riding Yak - Aura Removals"] = {
1254901,
},
["Pegajoso"] = {
1254907,
1266464,
1302083,
1302100,
1302280,
},
["Área Nula"] = {
1254908,
1254909,
1256000,
1256013,
1256014,
1256045,
1286512,
1287010,
1287014,
},
["Contagem de Galinhas"] = {
1254911,
},
["[DNT] Remove Hen Driver Buff Stack"] = {
1254912,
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
["[dnt] Crystalline Vessel visuals"] = {
1254917,
},
["[DNT] Riding Hen Anim Replacement"] = {
1254919,
},
["[DNT] Riding Yak - Override"] = {
1254921,
},
["[DNT] Remove Hen Holder"] = {
1254924,
},
["É Lançador"] = {
1254931,
},
["O Chamado Totêmico"] = {
1254933,
1254934,
1254948,
},
["Incapacitar"] = {
1254937,
1254938,
},
["[DNT] Ping Nomi"] = {
1254939,
},
["Impulso de Kafa"] = {
1254941,
1277385,
1277388,
},
["[dnt] Cast Ritual Override Aura"] = {
1254943,
},
["[DNT] Deposit Candy"] = {
1254946,
},
["Lançando Magia Ritual"] = {
1254947,
1255180,
},
["Lançar Ritual"] = {
1254949,
},
["[DNT] Salute"] = {
1254950,
},
["12.0 Delves - TwilightsBlade02 - V03 - Bound Loa: Xray Vision (Hufton)"] = {
1254952,
},
["Incinerar Raízes"] = {
1254955,
},
["Tiro de Mestre Flamejante"] = {
1254956,
},
["[DNT] Berry Cluster"] = {
1254958,
},
["Relembrando"] = {
1254960,
},
["[DNT] Splat Spill"] = {
1255148,
},
["Cosmetic - SitMedium and Talk Breakable [DNT]"] = {
1255149,
},
["[DNT] Berry Splat Spill"] = {
1255150,
},
["[DNT] Trapped Aura"] = {
1255151,
},
["Raio Malicioso"] = {
1255152,
1261439,
1278899,
},
["Sair da Recapitulação"] = {
1255153,
},
["Sair da Relembrança"] = {
1255154,
1255155,
1271820,
},
["Vertical Beam Cosmetic"] = {
1255157,
},
["Saciado pelo Caos"] = {
1255158,
},
["Protótipo Mecânico Pantera MK-0"] = {
1255159,
},
["Fonte dos Vultos"] = {
1255161,
1255167,
1255172,
1255444,
},
["Orb Visual [DNT]"] = {
1255162,
},
["Orb Transform [DNT]"] = {
1255163,
1255188,
1255189,
1255190,
1255191,
},
["Dispersão Explosiva"] = {
1255170,
1255171,
1255174,
},
["Protótipo Metálico Pantera MK-0"] = {
1255179,
},
["Morcego Pendurado"] = {
1255182,
},
["Recordação"] = {
1255183,
1255184,
},
["[dnt] Fettered Domanaar Dies"] = {
1255185,
},
["Marcha de Bellamia"] = {
1255193,
},
["Texto Roubado"] = {
1255197,
},
["Sugar Mana"] = {
1255199,
1255209,
},
["Chamar Falcodrago"] = {
1255202,
1255206,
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
["Tormenta Obsidiana"] = {
1255218,
},
["Pilha de Textos Roubados"] = {
1255219,
1255220,
},
["Housing Decor Placeholder"] = {
1255221,
},
["Armadilha de Arena"] = {
1255225,
},
["[DNT] Winter Veil Power Up"] = {
1255232,
1256135,
1262135,
},
["[DNT] Immune to Charging Thornmaw"] = {
1255233,
},
["Impacto das Frutinhas"] = {
1255234,
},
["Arremessar Frutinha"] = {
1255235,
},
["[DNT] On Jump Passenger Aura"] = {
1255236,
1277951,
},
["Falcodrago Arauto das Chamas"] = {
1255237,
1255239,
},
["[DNT] Bee Hive"] = {
1255238,
},
["Draco Etéreo da Centelha Estelar"] = {
1255246,
},
["Teleporte: Cavernas de Maisara"] = {
1255247,
},
["Definir Mapa da Pedra-chave: Cavernas de Maisara"] = {
1255252,
},
["[DNT] Remove On Jump Auras"] = {
1255263,
},
["Subjugador Prolevil Vilescarnecido"] = {
1255264,
},
["Coletando Frutinhas"] = {
1255266,
},
["Chamas Incendiárias"] = {
1255267,
},
["Catch Up - Return (DNT)"] = {
1255272,
1255273,
},
["[DNT] 1 Hen"] = {
1255274,
},
["[DNT] 2 Hen"] = {
1255275,
},
["[DNT] 3 Hen"] = {
1255276,
},
["Essência Vinculada a Aln"] = {
1255277,
1255460,
},
["Emaranhado de Vinhas Vibrantes"] = {
1255278,
1255296,
1255333,
1255357,
1255367,
},
["Conversa com a Primeira Âncora"] = {
1255280,
1255281,
1255282,
},
["Cicatriz Radiante"] = {
1255310,
1255389,
1257746,
1277597,
},
["Bagavela do Rio"] = {
1255331,
},
["Dádiva da Floração"] = {
1255332,
},
["assombrado"] = {
1255334,
},
["[DNT] - Destroy Items"] = {
1255342,
},
["[DNT]Arakkoa Chakram Weapon Aura"] = {
1255355,
},
["AI Brain - Generic - Spell Visual: Submerge w/ Delay (Hufton)"] = {
1255356,
1286856,
},
["[DNT] Trap Disarmed"] = {
1255364,
},
["Definir Mapa da Pedra-chave: Fosso de Saron"] = {
1255365,
},
["Teleporte: Fosso de Saron"] = {
1255366,
},
["Sorte-sims carregados"] = {
1255369,
1255670,
},
["Rechaçar"] = {
1255377,
1256558,
1257615,
},
["{DNT} Teleport to Anduin"] = {
1255381,
},
["Rugido Forçoso"] = {
1255385,
},
["Amarra do Caos"] = {
1255390,
1269545,
},
["Teleporte: Ponto de Nexus Xenas"] = {
1255391,
},
["12.0.5 Event - Prop Hunt - Furniture - In Scenario"] = {
1255395,
},
["Definir Mapa da Pedra-chave: Ponto de Nexus Xenas"] = {
1255396,
},
["Imune a Controle"] = {
1255397,
},
["Soltar Sorte-sim"] = {
1255398,
1255400,
1255401,
1255405,
1255406,
1255407,
1255409,
},
["[DNT]On Enter Charge"] = {
1255404,
1255408,
},
["Socão Curativo do Brigão"] = {
1255411,
},
["[DNT] Mecha Chicken Boost"] = {
1255412,
},
["12.0.5 Event - Prop Hunt - Furniture - NOT Walking"] = {
1255422,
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
["Teleporte: Terraço dos Magísteres"] = {
1255433,
},
["Evocar Veículo de Balista"] = {
1255435,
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
["Martelo Zeloso"] = {
1255452,
},
["Escuridão Retorcida"] = {
1255454,
1255455,
1255457,
},
["Falcolobo Vilescarnecido"] = {
1255456,
},
["Disco Vilescarnecido do Arquimago"] = {
1255463,
},
["[DNT]Spawn anim"] = {
1255464,
},
["Justiça Iminente"] = {
1255466,
1255468,
1255469,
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
["Viajando em Bando"] = {
1255483,
1255668,
1255832,
1255833,
1255835,
1255836,
1255837,
},
["Summon Voidwalkers [DNT]"] = {
1255486,
1255487,
1255488,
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
["Rolamento de Neve"] = {
1255498,
},
["Kill Credit and Cancel Scene [DNT]"] = {
1255502,
},
["Ameaça Opressora"] = {
1255527,
1255528,
},
["[DNT] Jewelry Equipped"] = {
1255532,
},
["[DNT] Horde - Kun Lai - Climbing Gear"] = {
1255534,
},
["Encantamento Inacabado do Estudante"] = {
1255535,
1255542,
1255545,
},
["[DNT] Horde - Kun Lai - Collectable Items"] = {
1255536,
},
["[DNT] Horde - Kun Lai - Starter Handhold"] = {
1255537,
},
["12.0 Delves - Lightbloom - NPCs Interact - Ad on Aura: Roar & Cower (Hufton)"] = {
1255538,
},
["[DNT] Alliance - Kun Lai - Climbing Gear"] = {
1255539,
},
["[DNT] Alliance - Kun Lai - Collectable Items"] = {
1255540,
},
["[DNT] Alliance - Kun Lai - Starter Handhold"] = {
1255541,
},
["Projeção de Chamas"] = {
1255547,
},
["[DNT] PDE Reset"] = {
1255548,
},
["Diário de Rabiscos de Feitiçaria"] = {
1255549,
1255551,
1255552,
},
["Texto Antigo Copiado"] = {
1255553,
1255554,
1255589,
1255590,
},
["[DNT] Thornmaw Path Marker"] = {
1255555,
},
["É Impositor"] = {
1255559,
},
["Tempestade do Cruzado"] = {
1255567,
},
["Intervalo 1"] = {
1255568,
1255571,
},
["Intervalo 2"] = {
1255572,
1255573,
},
["Intervalo 3"] = {
1255574,
1255575,
},
["Caos Rangente"] = {
1255579,
1255680,
1255683,
},
["Desforra da Noite"] = {
1255580,
1255581,
1255582,
1255583,
1320932,
},
["Nullaeus"] = {
1255592,
1255593,
},
["Salva Umbrática"] = {
1255594,
1255624,
},
["Experimento de Alquimia de Estudante"] = {
1255596,
1255597,
1255598,
},
["Aurora Radiante"] = {
1255622,
1255623,
1255627,
},
["Resíduo Espectral"] = {
1255629,
},
["A Sabedoria Infinita de Moratari"] = {
1255630,
},
["[DNT] Cosmetic - Diver Suit"] = {
1255631,
},
["[DNT] Summon Domanaar Brute"] = {
1255664,
},
["Cosmetic - Void Teleport Away [DNT]"] = {
1255667,
},
["Passo Espinhoso"] = {
1255669,
1255673,
1255674,
1255675,
1255676,
1255748,
1318772,
},
["Portal de Prévia da Marcha Eterna"] = {
1255679,
1285065,
1285069,
},
["12.0 Delves - DevouringHost - Voidwhisperer: Submerge (Hufton)"] = {
1255682,
},
["Protocolo da Violência"] = {
1255685,
},
["[DNT] Voidlust - Guarantee next kill"] = {
1255686,
},
["Protocolo da Subsistência"] = {
1255687,
},
["Protocolo da Predação"] = {
1255688,
},
["[DNT] Massive Smash"] = {
1255689,
},
["Revolta Cristalina"] = {
1255690,
1255693,
1255695,
1255698,
},
["[DNT] Health Aura - Set to X"] = {
1255694,
},
["Catch Up - TWW - Abandon Wrapper 3 (DNT)"] = {
1255696,
},
["Energizar Orbe do Caos"] = {
1255697,
1255908,
1255909,
1257210,
1257211,
1257213,
},
["Maldição Caótica"] = {
1255701,
},
["Baluarte de Piche"] = {
1255702,
1271432,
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
["Resplendor Calcinante"] = {
1255738,
1255739,
1258599,
1258603,
1258606,
1273071,
1273072,
1273073,
1276639,
1278092,
},
["Manifestação da Meia-noite"] = {
1255763,
1258744,
1259275,
},
["Segurar Peixe Arpoado"] = {
1255769,
},
["Rejeitado"] = {
1255775,
1255776,
},
["Foice Vilescarnecida do Descriador"] = {
1255777,
},
["[DNT] Arcantina Location Aura"] = {
1255778,
},
["Nodo de Transporte: Mergulho Fásico"] = {
1255779,
},
["[DNT] On Jump Rocket Chicken"] = {
1255780,
},
["[DNT] Remove On Jump Rocket Chicken"] = {
1255781,
},
["Chave da Arcantina"] = {
1255786,
1255801,
1255802,
1258080,
1258081,
1265364,
},
["Push Rogue Ring [DNT]"] = {
1255792,
1255913,
},
["Push Smuggler Ring [DNT]"] = {
1255794,
1255912,
},
["Push Soothsayer Ring [DNT]"] = {
1255796,
1255914,
},
["[DNT] 11.2.5 - Sound - Rostrum Mount - Panthera - Aura Test"] = {
1255799,
},
["Pedra Solar Radiante"] = {
1255804,
1255947,
},
["Núcleos Energizados"] = {
1255807,
1255812,
1255818,
},
["[DNT] Orb Pondering"] = {
1255808,
},
["[DNT] Maintain Door Barrier"] = {
1255810,
1255811,
1255815,
1324184,
},
["[DNT] Rocket Chicken Holder"] = {
1255813,
},
["[DNT] On Jump Rocket Aura"] = {
1255814,
},
["Feixe Nulo"] = {
1255819,
1255822,
},
["Channel Fel [DNT]"] = {
1255820,
},
["[DNT]Sun Talon Visual Channel"] = {
1255829,
},
["Lâminas Corrompidas do Rei Derrotado"] = {
1255831,
},
["Carry Fel Basket [DNT]"] = {
1255834,
},
["Supuração"] = {
1255844,
},
["Catch Up - TWW - Abandon Wrapper 2 (DNT)"] = {
1255847,
},
["Catch Up - TWW - Abandon Wrapper 1 (DNT)"] = {
1255848,
},
["Catch Up - TWW - Abandon Wrapper 4 (DNT)"] = {
1255849,
},
["Portal de Singularidade"] = {
1255852,
},
["Queimadura de Brasalado"] = {
1255853,
1255856,
1255857,
},
["Caosporte"] = {
1255858,
},
["Entrega de Pedra Rúnica"] = {
1255859,
1303821,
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
["Míssil Cósmico"] = {
1255879,
},
["Visgo Atraído"] = {
1255880,
},
["Lost (DNT)"] = {
1255882,
},
["Feixe Umbrático"] = {
1255884,
1255885,
1269935,
1269936,
},
["Carapaça do Oblívio"] = {
1255886,
},
["Gerar Portal de Rebento do Caos"] = {
1255890,
},
["Dissolução em Feixe"] = {
1255892,
1255910,
1255915,
1258162,
},
["Devoção Sombria"] = {
1255893,
1255896,
1256352,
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
["[DNT]Wind Beam"] = {
1255927,
},
["[DNT] Wind Orb"] = {
1255928,
},
["[DNT]Sun Beam"] = {
1255929,
},
["Focar no Alvo"] = {
1255930,
},
["Raio de Sol"] = {
1255931,
1255932,
1255933,
1255934,
},
["Extinguir Secundários"] = {
1255940,
},
["[DNT] Mecha Chicken Returned"] = {
1255948,
},
["[DNT] Chicken Passenger Ping (turn-in)"] = {
1255958,
},
["[DNT] Hen Holder Cleanup"] = {
1255959,
},
["[DNT] Chains Visual"] = {
1255963,
},
["[DNT] Chicken Jump Charge"] = {
1255965,
},
["Memória de Gelo"] = {
1255967,
},
["Foice do Descriador"] = {
1255968,
1255977,
},
["TWW Lost Teleport - Dalaran (DNT)"] = {
1255970,
},
["Prop Hunt - Furniture - Found"] = {
1255974,
},
["[DNT] Death Explosion"] = {
1255980,
},
["TWW Lost Teleport - Khaz Algar Beach (DNT)"] = {
1255981,
},
["Remove Lost (DNT)"] = {
1255982,
},
["TWW Lost Teleport - Dornogal (DNT)"] = {
1255983,
},
["Desemaranhar as Raízes"] = {
1255985,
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
["TWW Lost Teleport - Ringing Deeps (DNT)"] = {
1255999,
},
["Nigramares"] = {
1256005,
1256006,
1256042,
1256132,
1286327,
},
["Excursão na Muralha Sombria"] = {
1256007,
},
["Espírito Obstinado"] = {
1256016,
},
["Área Nula Periódica"] = {
1256017,
1257329,
},
["[DNT] Kafanated Flier - Aura Removals"] = {
1256018,
},
["[DNT] Kafanated Gryphon - Summon 01"] = {
1256019,
},
["[DNT] Kafanated Gryphon - Maintain Summons 01"] = {
1256020,
},
["Fervor Imprudente"] = {
1256021,
1256540,
},
["TWW Lost Teleport - Hallowfall (DNT)"] = {
1256023,
},
["[DNT] Kafanated Gryphon - Summon 02"] = {
1256024,
},
["[DNT] Kafanated Gryphon - Maintain Summons 02"] = {
1256025,
},
["Poder Aterrorizante"] = {
1256027,
1293726,
},
["[DNT] Tank Visual"] = {
1256028,
},
["Visões Espreitadoras"] = {
1256031,
},
["Respirômetro - Reduzir em X"] = {
1256033,
},
["Respirômetro - Reduzir em 5"] = {
1256036,
},
["Caos Nulo"] = {
1256040,
},
["[DNT] Barrel Roll Aura"] = {
1256046,
},
["Distorção de Tempo"] = {
1256048,
},
["Matador Elevado"] = {
1256049,
},
["Armadilha: Areias do Tempo"] = {
1256050,
},
["Buraco do Caos"] = {
1256051,
1256131,
1256160,
1256162,
1256164,
1256165,
1256167,
},
["Furtividade do Falcão Máxima ao Mirar 90"] = {
1256056,
1256057,
1269952,
},
["Giro no Ar"] = {
1256058,
},
["Escornada Dilacerante"] = {
1256059,
1260754,
},
["12.0 Delves - TwilightsBlade02 - V03 - Totem: Interact (Hufton)"] = {
1256060,
},
["[DNT] Player Count Threshold 01"] = {
1256062,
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
["[DNT] Player Count Threshold 02"] = {
1256067,
},
["[DNT] Player Count Threshold 03"] = {
1256068,
},
["[DNT] Player Count Threshold 04"] = {
1256069,
},
["[DNT] Player Count Threshold 05"] = {
1256070,
},
["Final da Corda de Arpão"] = {
1256071,
1256098,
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
["General Trigger 1 [DNT]"] = {
1256077,
},
["Wagon Explode - Instakill [DNT]"] = {
1256080,
},
["Signo das Terras Sombrias"] = {
1256081,
},
["Sintonizar"] = {
1256083,
},
["Ping Camera Spot (DNT)"] = {
1256085,
},
["Dummy - Vehicle Alive [DNT]"] = {
1256087,
},
["Gerar Objetos de Detrito"] = {
1256089,
},
["TWW Lost Teleport - Azj'kahet: The Reckoning (DNT)"] = {
1256090,
},
["[DNT] Score - Catch Rating"] = {
1256091,
},
["TWW Lost Teleport - Azj'kahet: Weaver's Lair (DNT)"] = {
1256092,
},
["Aniquilação do Véu Sombrio"] = {
1256093,
1256107,
1256108,
1256747,
1256764,
1256766,
1256777,
1289670,
},
["[DNT] Panther Mount - Goblin - Helm - Flames"] = {
1256096,
},
["[DNT] Panther Mount - Goblin - Audio"] = {
1256101,
},
["[DNT] Panther Mount - Goblin - Saddle - Flames"] = {
1256102,
},
["[DNT] Panther Mount - Goblin - Saddle - Coils"] = {
1256103,
},
["[DNT] Panther Mount - Goblin - Saddle - Amp"] = {
1256104,
},
["TWW Lost Teleport - Hallowfall Scenario Start (DNT)"] = {
1256109,
},
["Ilusão: Antivil"] = {
1256110,
},
["Gostosura Deliciosa"] = {
1256111,
},
["Diver - CANCEL/RESET Points"] = {
1256113,
},
["[DNT] Panther Mount - Iron Horde - Audio"] = {
1256117,
},
["[DNT] Panther Mount - Iron Horde - Nape - Flames"] = {
1256120,
},
["[DNT] Panther Mount - Iron Horde - Saddle - Engine"] = {
1256122,
},
["{DNT} Teleport to Rookery Quest"] = {
1256123,
},
["Pensando em Comida"] = {
1256127,
},
["Reset Custom Data [DNT]"] = {
1256129,
},
["Presença Gélida"] = {
1256134,
},
["Sit + Hold Coffee [DNT]"] = {
1256137,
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
["12.0 Delves - TwilightsBlade02 - V03 - Totem: Destroy (Hufton)"] = {
1256163,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
