local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "ptBR" then return end

local spells = {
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
298849,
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
298836,
298842,
298843,
298845,
},
["Frasco Maior das Profundezas Infinitas"] = {
298837,
298846,
298847,
298848,
},
["Frasco Maior do Horizonte Vasto"] = {
298839,
298850,
298851,
298852,
},
["Frasco Maior da Correnteza"] = {
298841,
298853,
298854,
298855,
},
["Apêndices Açoitadores"] = {
298856,
298857,
298866,
312258,
},
["Proteção Profanada"] = {
298858,
},
["Frasco Maior Místico"] = {
298859,
},
["Caldeirão Místico Maior"] = {
298860,
298861,
298862,
298863,
298864,
},
["Simulador Oceânico"] = {
298869,
},
["Tempestade Arrasante"] = {
298870,
},
["Xamã Vinculador"] = {
298871,
306322,
306323,
306324,
306325,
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
["Dádiva do Clarividente"] = {
298884,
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
298891,
298905,
298963,
},
["Bocarra Estalante"] = {
298893,
},
["Temp Scene (DNT)"] = {
298896,
},
["Tranco"] = {
298897,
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
306095,
},
["Ventos da Resistência"] = {
298910,
},
["Choque Derretido"] = {
298911,
},
["Blingtron 7000"] = {
298926,
298930,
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
["Borbulhas"] = {
298932,
298949,
298953,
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
["Fantasia Barata de K'thir"] = {
298948,
},
["Resistores Eletromagnéticos"] = {
298950,
},
["Ventania Envolvente"] = {
298951,
},
["Tributo de Ignan"] = {
298952,
},
["Frenesi das Feras"] = {
298954,
},
["Mergulhador da Fossa"] = {
298955,
},
["Erupção Cáustica"] = {
298956,
358058,
358059,
358060,
372045,
373927,
395363,
449033,
449034,
449037,
1290154,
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
["Speak with Nathanos Kill Credit [DNT]"] = {
298977,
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
["Pedra do Alquimista Esmagadora"] = {
298996,
},
["Pedra do Alquimista Elevada"] = {
298997,
},
["Guarda-pernas de Osmenita"] = {
298998,
},
["Guarda-pernas de Osmenita Reforçados"] = {
298999,
},
["Guarda-pernas de Osmenita Cingidos"] = {
299000,
},
["Cinturão de Osmenita"] = {
299001,
},
["Cinturão Reforçado de Osmenita"] = {
299002,
},
["Cinturão Cingido de Osmenita"] = {
299003,
},
["Supralupas Sintéticas Abissais"] = {
299004,
},
["Supralupas Sintéticas EL3-V4-D4S"] = {
299005,
},
["Supralupas Sintéticas EL3-V4-D4S Carregadas"] = {
299006,
},
["Tecnóculos Telescópicos Abissais"] = {
299007,
},
["Tecnóculos Telescópicos EL3-V4-D0S"] = {
299008,
},
["Tecnóculos Telescópicos EL3-V4-D0S Carregados"] = {
299009,
},
["Bifocais Biônicos Abissais"] = {
299010,
},
["Bifocais Biônicos EL3-V4-D0S"] = {
299011,
},
["Bifocais Biônicos EL3-V4-D0S Carregados"] = {
299012,
},
["Optovisores Ortogonais Abissais"] = {
299013,
},
["Optovisores Ortogonais EL3-V4-D0S"] = {
299014,
},
["Optovisores Ortogonais EL3-V4-D0S Carregados"] = {
299015,
},
["Aro de Olho-de-leviatã"] = {
299016,
},
["Aro de Olho-de-leviatã Esmagador"] = {
299017,
},
["Aro de Olho-de-leviatã Elevado"] = {
299018,
},
["Botas de Couro Desencavadas"] = {
299019,
},
["Botas Desencavadas Reforçadas"] = {
299020,
},
["Botas Dragadas Cingidas"] = {
299021,
},
["Perneiras de Couro Desencavadas"] = {
299022,
},
["Perneiras Desencavadas Reforçadas"] = {
299023,
},
["Perneiras Dragadas Cingidas"] = {
299024,
},
["Botas Galgarroca"] = {
299025,
},
["Botas Galgarroca Reforçadas"] = {
299026,
},
["Botas Galgarroca Cingidas"] = {
299027,
},
["Grevas Galgarroca"] = {
299028,
},
["Grevas Galgarroca Reforçadas"] = {
299029,
},
["Grevas Galgarroca Cingidas"] = {
299030,
},
["Luvas de Seda-marinha Dourados"] = {
299031,
},
["Luvas de Seda-marinha Reforçadas"] = {
299032,
},
["Luvas de Seda-marinha Cingidas"] = {
299033,
},
["Calções de Seda-marinha Dourados"] = {
299034,
},
["Calções de Seda-marinha Reforçados"] = {
299035,
},
["Calções de Seda-marinha Cingidos"] = {
299036,
},
["Reset Choice Quest [DNT]"] = {
299040,
},
["Controle de Circuitos Sinápticos"] = {
299042,
},
["Construction - Gears Visual - Flame Turret"] = {
299044,
},
["Construction - Gears Visual - Launch Pad"] = {
299045,
},
["Sub-rotina: Desfragmentação"] = {
299047,
},
["Coração da Forja"] = {
299049,
299050,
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
299053,
299054,
},
["Sub-rotina: Recalibração"] = {
299062,
299064,
},
["Recalibração"] = {
299065,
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
["Raio de Aracnoide"] = {
299086,
},
["Chocantemente Eficaz"] = {
299087,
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
["Varinha de Absorção"] = {
299101,
},
["Gerador de Buraco de Minhoca: Kul Tiraz"] = {
299105,
},
["Gerador de Buraco de Minhoca: Zandalar"] = {
299106,
},
["Orbe da Aniquilação"] = {
299108,
299110,
299111,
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
["Speak with Lor'themar Credit [DNT]"] = {
299122,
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
299127,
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
["Usando Modelo W"] = {
299134,
},
["Anim Replacement - Gnome Bar"] = {
299136,
},
["Escanear Banco de Dados"] = {
299140,
299143,
},
["GLOBAL - Hide Players (DNT)"] = {
299141,
322722,
},
["Imune"] = {
299144,
327177,
347865,
1310611,
},
["Scenario Complete"] = {
299154,
},
["Pacificador de Gnomecan"] = {
299158,
},
["Mecaranha Forjada de Sucata"] = {
299159,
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
1232900,
},
["Pulso de Plasma"] = {
299167,
},
["Esmagamento Arenoso"] = {
299169,
},
["Resistor de Ferrúgia"] = {
299170,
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
299184,
306114,
307237,
307254,
308880,
311745,
318448,
1243106,
1243114,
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
299191,
299195,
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
["Impacto do Capacitor"] = {
299198,
},
["Calibrar Modo de Voo"] = {
299199,
},
["Soldador de Plasma"] = {
299201,
299210,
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
299209,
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
["Cosmético - Influência do Conduíte do Caos"] = {
299244,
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
303480,
305387,
305399,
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
["Sanção"] = {
299276,
},
["Tostado"] = {
299284,
401533,
},
["Desvanecimento de Deslocamento Temporal"] = {
299285,
},
["Placas de Casco Suavizadas com Monelita"] = {
299291,
},
["Ondas no Espaço"] = {
299306,
299307,
299309,
299310,
302731,
302732,
302770,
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
["Nimbo Galvanizador"] = {
299388,
299389,
},
["Fog Cloud [DNT]"] = {
299390,
},
["Chamado de Fogo"] = {
299391,
378255,
},
["Chamado do Raio"] = {
299392,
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
["Sombras Pulsantes"] = {
299412,
299435,
},
["Bobina Carregada"] = {
299415,
299416,
299417,
301689,
301691,
301692,
456617,
456619,
},
["Chamado do Oceano"] = {
299418,
299421,
299427,
299555,
},
["Saltar pra Fora da Fumaça"] = {
299420,
},
["Translado Elétrico da Fumaça"] = {
299422,
},
["Barragem Gélida"] = {
299423,
299424,
299425,
299426,
299532,
300552,
300553,
300554,
300555,
300556,
392493,
392496,
392498,
1223020,
1223021,
1223024,
},
["Defeito: Falha no Servomecanismo!"] = {
299431,
},
["Defeito: Falha no Inibidor!"] = {
299432,
},
["Pisão Zangado"] = {
299434,
299806,
299807,
},
["Defeito: Falha Crítica!"] = {
299437,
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
["Escudo Repulsor"] = {
299443,
396964,
},
["Óculos do Observador de Abelhas"] = {
299445,
},
["[DNT] Despawn Stalker"] = {
299446,
},
["Desmanchador"] = {
299449,
299450,
},
["Sub-rotina: Consertos de Emergência"] = {
299453,
},
["Aprimoramentos de Terremoto"] = {
299454,
},
["Protocolo de Replicação"] = {
299455,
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
["Capacitores Regenerativos"] = {
299467,
},
["Lâminas Arcanas"] = {
299468,
299470,
},
["Redemoinho Sombrio"] = {
299472,
323927,
323928,
324072,
324108,
348749,
},
["Talho Estripador"] = {
299474,
},
["B.A.R.R.A.R"] = {
299475,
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
["Impacto de Sucata"] = {
299535,
302178,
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
["Fúria da Comandante"] = {
299563,
299575,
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
300366,
300384,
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
["Portal do Medo"] = {
299617,
299708,
299709,
299720,
299721,
299722,
300364,
301426,
301427,
301433,
},
["Croc"] = {
299618,
},
["Evocar Adição Horrenda no Reino do Medo"] = {
299621,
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
["Nefarian"] = {
299660,
},
["Contrato: Ankoanos"] = {
299661,
299665,
299666,
299667,
},
["Contrato: Libertos"] = {
299662,
299668,
299669,
299670,
},
["Nutrição Aquosa"] = {
299663,
},
["Contrato: Resistência Ferrúgia"] = {
299664,
299671,
},
["Contrato: Rajani"] = {
299672,
308188,
},
["Contrato: Acordo de Uldum"] = {
299673,
308189,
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
["Passagem Sombria"] = {
299702,
299703,
299705,
299706,
},
["Transbordamento"] = {
299704,
299713,
422815,
422820,
422821,
1262281,
},
["Escolha um Portal"] = {
299711,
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
["Cântico Ankoano"] = {
299744,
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
["Armadilha de Enguia"] = {
299752,
299802,
304211,
},
["Armadilha de Enguia Maior"] = {
299753,
299803,
},
["Aura do Espreitador das Ideias"] = {
299754,
304212,
},
["Vórtice do Tufão"] = {
299755,
299804,
304222,
},
["Dança das Ondas"] = {
299756,
299826,
304225,
},
["Cataplasma Curativo"] = {
299757,
},
["Ataduras Rejuvenescedoras"] = {
299758,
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
["Tempestade das Marés"] = {
299778,
299881,
},
["Chuva das Marés"] = {
299779,
299880,
299899,
},
["Borrifão"] = {
299780,
387719,
458166,
},
["Seta Salobra"] = {
299781,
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
["Sopro Sedimentário"] = {
299809,
299811,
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
["Presas Corroídas"] = {
299821,
},
["Transformar Lobo"] = {
299823,
},
["Soltar Rede"] = {
299827,
},
["Estouro Glacial"] = {
299828,
299844,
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
["Estandarte de Ferrúgia"] = {
299846,
},
["Claridade Celestial"] = {
299849,
},
["Farpa Congelada"] = {
299850,
},
["[DNT] Credit - Objective Complete"] = {
299851,
313446,
315449,
},
["Evocar Xuen"] = {
299852,
},
["Ímã de Geleia"] = {
299858,
},
["Linha de visão"] = {
299860,
299862,
},
["Aprimoramento de Aventureiro Avançado"] = {
299864,
},
["Armadilha Mental"] = {
299865,
299866,
299867,
299870,
304342,
304343,
304346,
304350,
},
["Play Exit RTC Alliance [DNT]"] = {
299868,
},
["Portal: Nazjatar"] = {
299873,
300292,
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
["Proteção de N'Zoth"] = {
299898,
301799,
},
["Aplicar Descansando"] = {
299902,
344344,
384058,
1283251,
},
["Queimadura de Fusão"] = {
299905,
299906,
},
["Fake Rock - Player (Reverse Cast)"] = {
299907,
},
["Malandragem Auditiva"] = {
299908,
},
["Loop Lógico de Manutenção"] = {
299909,
},
["Elo-bit Reinicializando"] = {
299910,
301861,
},
["Kill Credit - Mechanized Chest"] = {
299912,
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
["Impacto Nulificador"] = {
299925,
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
["Impacto Salobre"] = {
299965,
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
["Escolha um Pânico"] = {
299974,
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
302450,
307904,
307907,
333172,
333174,
333176,
},
["Bexiga Cheia de Ar"] = {
299997,
303326,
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
["Evocar Orbe do Surto de Poder"] = {
300017,
300059,
},
["Orbe de Sobrecarga"] = {
300019,
300069,
},
["Mount Construction Tracking Quest 1 (no Phase Shift) (Right Bot Job)"] = {
300021,
},
["Resistência a Ácido"] = {
300025,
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
["Manto Colorido de Montebanco"] = {
300047,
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
385572,
},
["Ao Abandonar, Gerar Tentáculos"] = {
300090,
},
["Explosão Mecânica"] = {
300092,
403636,
},
["Candelabro"] = {
300093,
},
["Sanidade Temporária"] = {
300100,
},
["Fumaça de Escapamento"] = {
300102,
300177,
468147,
468149,
468713,
1216987,
},
["Chamado de Habilidade: Todos os Reinos Abertos"] = {
300103,
300808,
},
["Estandarte de Guerra da Aliança"] = {
300104,
300922,
},
["Ajuda de Kee-La"] = {
300107,
},
["Pendão de Guerra da Aliança"] = {
300108,
300314,
},
["Debatendo-se"] = {
300109,
300110,
301061,
},
["Corrente de Ânima"] = {
300112,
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
["Loop Lógico de Sinergia"] = {
300123,
},
["Loop Lógico de Divisão"] = {
300124,
},
["Loop Lógico de Recursão"] = {
300125,
},
["Elo-bit Acelerado"] = {
300126,
301886,
},
["Elo-bit em Curto"] = {
300127,
301887,
},
["Elo-bit Protetor"] = {
300128,
301884,
},
["Protocolo de Autodestruição"] = {
300129,
},
["Capacete de Trogg 4 (Óculos)"] = {
300130,
},
["Arrebentada"] = {
300133,
},
["Mestre do Lixo"] = {
300134,
},
["Pedra Divinatória"] = {
300135,
300328,
300539,
},
["Estourar Ovo"] = {
300137,
},
["Torreta Mecarrastejante"] = {
300138,
},
["Águas da Fonte"] = {
300139,
300157,
},
["Defletores Anodizados"] = {
300140,
},
["Pendão de Guerra da Horda"] = {
300141,
300925,
},
["Munhequeiras Hipertrançadas"] = {
300142,
301564,
},
["Supercondutores Folheados a Ouro"] = {
300143,
},
["Estandarte de Guerra da Horda"] = {
300144,
300923,
},
["Indução Eletrostática"] = {
300145,
},
["Dracolisco Caçador-de-alga"] = {
300146,
},
["Dracolisco do Coral-profundo"] = {
300147,
},
["Planador Silencioso"] = {
300149,
},
["Quiomem"] = {
300150,
},
["Escavafundo Escamatinta"] = {
300151,
},
["Corcel da Maré"] = {
300152,
},
[" Corcel da Maré Rubro"] = {
300153,
},
["Corcel da Maré Prateado"] = {
300154,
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
["Canhão de Sucata"] = {
300188,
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
["Serpentina de Choque"] = {
300207,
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
["Corredeiras Furiosas"] = {
300244,
},
["Seguir caminho do táxi"] = {
300246,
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
301054,
},
["Microrrobô XD"] = {
300270,
301055,
},
["Diferencial Sincronizado Perfeitamente"] = {
300271,
},
["Mochila Antigravidade"] = {
300272,
302677,
303841,
},
["Torreta de Bolso de Ferrúgia"] = {
300273,
302841,
302843,
},
["Gangue dos Azucrinatrons"] = {
300274,
302882,
302883,
378032,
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
300373,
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
343942,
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
["Dragonetinho Fantasmagórico"] = {
300367,
},
["Viajar para Tiragarde"] = {
300372,
},
["Limpar penalidades da luta"] = {
300376,
},
["Montar Asacéu Lazúli"] = {
300377,
},
["[DNT] Remove Item"] = {
300380,
381600,
381895,
381941,
382462,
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
300388,
300411,
300412,
300426,
360561,
360562,
360565,
360858,
364488,
364493,
364942,
364943,
1270704,
},
["Minimante"] = {
300387,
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
["Seta Fervente"] = {
300395,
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
336010,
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
["Teleporte: Operação: Gnomecan"] = {
300433,
},
["Bagata Agarradora"] = {
300436,
},
["Purificar Coração Corrompido"] = {
300437,
},
["Velocidade Menor de Movimento+"] = {
300438,
},
["Bolha Reativa"] = {
300440,
300493,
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
300470,
317388,
317389,
317407,
317408,
317409,
317410,
317411,
317412,
317413,
317414,
317415,
317416,
317417,
317418,
317419,
318389,
391823,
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
403516,
403549,
403727,
},
["Teleporte: Saída da Masmorra de Gnomecan"] = {
300481,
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
301807,
301808,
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
["Bagata Enfraquecedora"] = {
300508,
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
["Canção de Azshara"] = {
300524,
303706,
303712,
303717,
},
["Entalhador de Mentes"] = {
300526,
300529,
300530,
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
300545,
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
362479,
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
["Portal da Realidade"] = {
300584,
302198,
302200,
302202,
302219,
303297,
},
["Grimpagris Derrotada"] = {
300585,
},
["Aproximação da Incubadora"] = {
300586,
},
["Gêiser Jorrante"] = {
300590,
300593,
300595,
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
300611,
300614,
300653,
300684,
},
["Aprimorar Sinapses"] = {
300612,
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
438773,
},
["Turbilhão de Caos"] = {
300629,
300630,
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
300635,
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
["Smog Sufocante"] = {
300650,
446328,
446332,
458430,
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
["Visgo Consumidor"] = {
300659,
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
300665,
300670,
300675,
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
300788,
300795,
300801,
300802,
300809,
300893,
355782,
1244443,
1244446,
},
["Criar Glória-da-ascenção"] = {
300692,
},
["Alma Resiliente"] = {
300695,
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
["Mácula Séptica"] = {
300705,
},
["Tentáculos Tóxicos"] = {
300706,
},
["Teleporte: Luz de Azshara"] = {
300710,
},
["Teleporte: Beemote de Aguanegra"] = {
300711,
},
["Teleporte: Lady Grimpagris"] = {
300712,
},
["Teleport: Incubadora"] = {
300713,
},
["Poção da Fúria Descontrolada"] = {
300714,
300717,
300749,
300750,
300751,
},
["Evocar Coelhinho a Laser"] = {
300716,
315359,
},
["Chão Séptico"] = {
300719,
300962,
},
["Teleporte: Conselho Naga"] = {
300720,
},
["Raio do Fulminatron Giratório"] = {
300721,
},
["Teleporte: Za'qul"] = {
300723,
},
["Teleporte: Azshara"] = {
300724,
},
["Cancel NRG-100 Auras + Flag Tracking Quest"] = {
300726,
},
["Evocar Guardiã Kee-La"] = {
300727,
},
["Porta das Sombras"] = {
300728,
319284,
320706,
320853,
323951,
323952,
328248,
329104,
329106,
330957,
337252,
337254,
340570,
341749,
341796,
341820,
345375,
345376,
346422,
346466,
346479,
346482,
346512,
347023,
362198,
374133,
441569,
441570,
441571,
},
["Guilhotina da Vitalidade"] = {
300730,
300731,
},
["Guilhotina Saciada"] = {
300733,
},
["[DNT] Ping - Watcher Boss Defeated"] = {
300737,
},
["Subida Elétrica"] = {
300739,
300740,
},
["Poção da Recomposição Selvagem"] = {
300741,
300744,
300752,
300753,
300754,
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
["Seta de Visgo"] = {
300764,
},
["Segurar Galinha"] = {
300766,
},
["Lâmina do Exterminador"] = {
300771,
300772,
},
["Onda Visguenta"] = {
300774,
300777,
300787,
300816,
},
["Teleporte: Raide de Nazjatar"] = {
300775,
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
300803,
},
["Criar Radicerne"] = {
300798,
},
["[DNT] Wayshrine Vehicle"] = {
300799,
},
["Marés Rodopiantes"] = {
300805,
300806,
},
["Baluarte Místico"] = {
300813,
300814,
},
["Catalizza - Reclama (JDA)"] = {
300815,
},
["Harpia Atrapalha Horda"] = {
300819,
},
["Compêndio Altaneiro da Cisão"] = {
300830,
302188,
},
["Kill Credit: Heart Forge"] = {
300831,
},
["Pressão Vulcânica"] = {
300832,
},
["Crédito de Abate: Interação Elevada"] = {
300833,
},
["[DNT] Summon Dark Iron Cog"] = {
300834,
302812,
},
["Poder Gosmento"] = {
300835,
},
["Ping Alliance to Summon Harpy (DNT)"] = {
300836,
},
["Roborrifo Preso"] = {
300838,
},
["Gosma Ardente"] = {
300840,
300841,
},
["Prisão Líquida"] = {
300842,
},
["Resíduo do Caos"] = {
300847,
329575,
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
300852,
300853,
300865,
300868,
300910,
},
["Cover Spell - Trigger Explosives"] = {
300854,
},
["Salva Lancinante"] = {
300855,
304870,
304875,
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
["Explosão Pútrida"] = {
300885,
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
315182,
316366,
397451,
449122,
452330,
1222792,
1231114,
1237239,
1289972,
1308204,
},
["Borrifo Purificador"] = {
300894,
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
300913,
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
["Ajuste de Contas das Tempestades"] = {
300917,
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
["Saltídeo Aventureiro"] = {
300934,
},
["5% do Revestimento - Rebelião Ferrúgia"] = {
300936,
},
["Evocar Sucatinho"] = {
300937,
},
["Pérola de Mana Verde Chamejante"] = {
300939,
},
["Pérola de Mana Vermelha Chamejante"] = {
300940,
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
408106,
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
300969,
300970,
300971,
300989,
307216,
},
["Naga Spawn Visual"] = {
300973,
},
["Pérola de Mana Amarela Chamejante"] = {
300974,
},
["Aguilhão Terrano"] = {
300975,
},
["Not Ready For Quest Credit"] = {
300977,
300981,
},
["[DNT] Emerald Dragonscale"] = {
300979,
},
["Resíduo Fumegante"] = {
300982,
300983,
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
300999,
301002,
301004,
301005,
301006,
314682,
},
["Nova Fumegante"] = {
301000,
301003,
},
["Icor Sombrio"] = {
301008,
301147,
301154,
323461,
323462,
323464,
},
["Placeholder's Teleport Start"] = {
301011,
},
["Placeholder's Teleport"] = {
301012,
},
["Atiçador Zanj'ir"] = {
301015,
},
["Pinalga"] = {
301020,
},
["Casco-de-diamante Lampejante"] = {
301021,
},
["Garrareia Busca-ninho"] = {
301022,
},
["Coruscasca Perolado"] = {
301023,
},
["Coruscasca Lustroso"] = {
301024,
},
["Coruscasca Brilhante"] = {
301025,
},
["Agulheiro Tremespinha"] = {
301026,
},
["Pesadelo da Caverna Escura"] = {
301027,
},
["Devorador Tremespinha"] = {
301028,
},
["Emboscador Trevoso"] = {
301029,
},
["Cria de Nalaada"] = {
301030,
},
["Frenessangue Cabeça-quente"] = {
301031,
},
["Dente-de-adaga Frenético"] = {
301032,
},
["Octópode Sem Nome"] = {
301033,
},
["Concha-leve de Ametista"] = {
301034,
},
["Concha-leve Prismática"] = {
301035,
},
["Lesma Lúmida"] = {
301036,
},
["Chocalhinho"] = {
301037,
},
["Fúria-do-mar"] = {
301038,
},
["Ira-da-tempestade"] = {
301039,
},
["Guardareia"] = {
301040,
},
["Hidra Escamosa"] = {
301041,
},
["Murguinho"] = {
301042,
},
["Girino Necropina"] = {
301043,
},
["Algano de Salmorita"] = {
301044,
},
["Broto de Algano"] = {
301045,
},
["Açoitadeirazinha do Coral"] = {
301046,
},
["Enguia Deslizante"] = {
301047,
},
["Afogadinho"] = {
301048,
},
["Capiba Dourada"] = {
301049,
},
["Mordiscante Puraneve"] = {
301050,
},
["Fuça Mofado"] = {
301051,
},
["OOX-35/MG"] = {
301052,
302102,
302148,
},
["Garra-robô Perdida"] = {
301053,
},
["Microrrobô 8D"] = {
301056,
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
301085,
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
301124,
},
["Rolar"] = {
301122,
301142,
327007,
337294,
388810,
},
["Bolha Caótica"] = {
301126,
301247,
1234321,
1256022,
1256043,
1256044,
},
["Morde-ossos"] = {
301136,
},
["Robozinho Aracnoide"] = {
301137,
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
["Zéfiro do Cume"] = {
301157,
},
["Gosmícula Ecoante"] = {
301162,
},
["Gryphon Ride Complete (DNT)"] = {
301165,
},
["Repeteco"] = {
301169,
301244,
303126,
304409,
304410,
},
["Linhas de Energia"] = {
301171,
301172,
301173,
},
["Escolha um Supremo"] = {
301179,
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
["Barganha Mortífera"] = {
301192,
},
["Play Scene - Waterfall Ship"] = {
301198,
},
["Scott Test Vehicle Record"] = {
301201,
},
["Scott Test Interactible Conditions"] = {
301202,
},
["Follow Taxi Path"] = {
301203,
},
["XP - Hunter Akana"] = {
301205,
},
["XP - Farseer Ori"] = {
301206,
},
["XP - Bladesman Inowari"] = {
301207,
},
["Encher"] = {
301275,
301276,
301277,
301997,
301998,
302000,
339799,
},
["Poção de Cura Abissal"] = {
301308,
301310,
301311,
301312,
},
["Evocar os Sufocados"] = {
301309,
304377,
},
["Longo-circuito"] = {
301330,
301349,
301381,
301388,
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
["Cereal Farpas Metálicas Enferrujadas"] = {
301358,
},
["Manta de Sela da Brisa do Mar"] = {
301367,
301378,
301403,
},
["Nova de Visgo"] = {
301372,
},
["[DNT] All Waves Complete"] = {
301390,
},
["[DNT] Wave Counter"] = {
301391,
301464,
},
["Mecabytes"] = {
301392,
},
["Bexiga de Couro Desencavada"] = {
301405,
},
["Decreto: Repeteco"] = {
301408,
},
["Superengrenagens"] = {
301418,
301423,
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
301477,
301492,
301494,
301725,
301929,
301930,
305187,
322735,
322736,
379983,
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
["Bruma Perturbadora"] = {
301516,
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
301522,
301654,
},
["Bioeletrificar"] = {
301524,
304183,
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
["Calafrio Peçonhento"] = {
301576,
301624,
301834,
305290,
},
["Dispensar Shandris"] = {
301577,
},
["Poção de Cura Espiritual"] = {
301578,
307192,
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
301595,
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
["Imagem de Azshara"] = {
301597,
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
301628,
301699,
},
["[DNT] Flower Patch + Sunshaft"] = {
301630,
},
["Condições de Interação do Teste de Jake"] = {
301631,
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
["Ecos Gladiatoriais"] = {
301641,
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
["Modificador de Escala de 120%"] = {
301651,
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
301656,
301771,
301773,
301774,
301795,
316771,
},
["Corrente da Alma"] = {
301657,
301937,
301944,
444665,
444666,
444667,
444670,
444677,
1242867,
1242882,
1242883,
1242900,
1243162,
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
307193,
},
["Correntes d'Alma"] = {
301684,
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
["Seen Horde (DNT)"] = {
301707,
},
["Potencializar Item"] = {
301708,
},
["Ruína Infinita"] = {
301709,
301716,
301717,
301729,
301748,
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
["Destruição Infinda"] = {
301730,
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
["Nevascal"] = {
301737,
301742,
376657,
376658,
376659,
393914,
393915,
393917,
397023,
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
["Raio Tesselado"] = {
301753,
301754,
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
["Coração Verdejante"] = {
301768,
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
301821,
301835,
301837,
301838,
301839,
301840,
301842,
301847,
301933,
401134,
405284,
405285,
},
["Contribuir: Valor de Recurso (60%)"] = {
301824,
},
["Toque de Silivaz"] = {
301825,
301828,
},
["Spam de Peguem Eles!"] = {
301827,
},
["Toque de Pashmar"] = {
301829,
301830,
},
["Aborrecido"] = {
301831,
},
["Fervor Fanático"] = {
301832,
314383,
},
["Erupção Potencializada"] = {
301836,
301849,
301851,
301862,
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
["Águas Profundas Potencializadas"] = {
301883,
301885,
},
["Seta de Terra Potencializada"] = {
301889,
301890,
},
["Tintômato Laranja"] = {
301892,
},
["Tintômato Azul"] = {
301893,
},
["Tintômato Verde"] = {
301894,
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
["Fogo Cosmético (Estrutura)"] = {
301908,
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
301950,
301954,
301961,
302055,
302090,
302099,
302105,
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
["Poção da Clareza Mental"] = {
301981,
},
["Bexiga Cheia de Água"] = {
301984,
301987,
301988,
302635,
},
["Arrotador Repulsivo"] = {
301985,
},
["Repulsão da Poça do Visgueiro"] = {
301989,
},
["Ziggy"] = {
301992,
},
["Carnífice da Cripta"] = {
301996,
},
["Limpeza da Pedramar"] = {
302002,
},
["Plangíria"] = {
302003,
},
["Couro Desencavado"] = {
302007,
302010,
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
302015,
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
["BUM-TÁSTICO 3000"] = {
302021,
},
["Foguete do Norbit"] = {
302022,
302147,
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
302030,
304757,
304758,
304759,
304760,
304761,
304762,
304763,
304764,
304766,
304768,
304770,
304771,
},
["Cuspir Moeda"] = {
302038,
302039,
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
["Cuspe Sanguessombrio"] = {
302048,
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
302060,
302088,
302103,
302125,
302128,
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
311095,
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
433558,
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
467226,
468218,
469739,
469741,
469885,
469887,
470798,
470860,
471189,
472066,
473787,
1225740,
1225811,
1226497,
1227094,
1227433,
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
1246474,
1247373,
1250422,
1257710,
1258119,
1259271,
1260727,
1262039,
1265365,
1265368,
1265791,
1266224,
1269327,
1270578,
1270725,
1271531,
1271532,
1271533,
1272461,
1272466,
1273130,
1273149,
1278024,
1278031,
1278032,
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
1294893,
1294907,
1294918,
1295255,
1318852,
1319068,
1319275,
},
["Abaixo da Unidade de Opressão Aérea HK-8"] = {
302111,
},
["Presas do Caos"] = {
302112,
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
["Asa do Caos Incorrupto"] = {
302143,
},
["Blackmane Supercharged Cosmetic State"] = {
302149,
},
["Mapa do Tesouro Perdido de Zem'lan"] = {
302150,
302933,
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
["Cria Arcana Libertada"] = {
302171,
302176,
302177,
},
["[DNT] Halls of Origination Image"] = {
302172,
},
["Visgo Estranho"] = {
302179,
302180,
302215,
},
["[DNT] Mogu'shan Vaults Image"] = {
302184,
},
["Para Voar"] = {
302186,
},
["Compêndio Altaneiro das Marés Rodopiantes"] = {
302187,
},
["Compêndio Altaneiro do Baluarte Místico"] = {
302190,
},
["Caos Proximal"] = {
302191,
302193,
302203,
302207,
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
["Montar na OOX-Bombardeira/MG"] = {
302217,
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
302224,
302226,
302251,
339936,
339937,
339938,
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
["Explosão Mucosa"] = {
302237,
302240,
302244,
302248,
302249,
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
["Solesa Naksu [DNT] Name"] = {
302257,
},
["Anteparo do Mecaciclo Resgatado"] = {
302258,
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
["Coração de um Campeão"] = {
302273,
},
["Fulminação Obliterante"] = {
302274,
},
["Imagem Instável"] = {
302280,
},
["Seta Dividida"] = {
302282,
},
["Fúria da Rainha"] = {
302284,
440188,
},
["Estala-espinha"] = {
302288,
},
["Dreno Mental"] = {
302289,
302294,
302304,
},
["Conversa com Usha Ranca-olho"] = {
302290,
},
["Unidade de Reparo Nanorrobótica"] = {
302291,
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
302307,
302308,
302311,
302312,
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
319687,
319688,
330468,
},
["[UNUSED]Remove Mine"] = {
302328,
},
["The Restless Cabal [DNT]"] = {
302334,
},
["Estilhaço Crepuscular"] = {
302336,
},
["Moving Mine-Bot 5000 Knockback Effect [DNT]"] = {
302345,
},
["Transmissão de Aperfeiçoamento da Perfeição"] = {
302348,
},
["Concha do Mar Profundo"] = {
302350,
302568,
},
["[UNUSED]Tampering Deterrent Field"] = {
302351,
302355,
},
["Boneco de VO de Pisar Fundo"] = {
302353,
},
["Boneco de VO de Combustão"] = {
302354,
},
["Acrobacia Submarina"] = {
302359,
},
["Navegação Interoceânica"] = {
302360,
},
["Garra Tempestária de Alabastro"] = {
302361,
},
["Trovoasa de Alabastro"] = {
302362,
},
["Espiral Crepuscular"] = {
302364,
302368,
},
["Garganta do Caos"] = {
302365,
302366,
1235531,
1237929,
1238128,
1271193,
1271194,
1271197,
},
["Verificador Raro"] = {
302370,
},
["Anima da Vida Concentrada"] = {
302372,
343816,
},
["Expurgo da Loucura"] = {
302373,
},
["Carta Saqueada"] = {
302376,
},
["Estoque dos Comerciantes"] = {
302380,
},
["Instintos Elementais"] = {
302381,
},
["Dano a Aberrações"] = {
302382,
},
["Velocidade Subaquática"] = {
302383,
},
["Vida ao Ressuscitar"] = {
302385,
305670,
},
["Azeroth Mini: Izira Engreneira"] = {
302389,
302506,
303052,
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
["Efusão Caótica"] = {
302394,
302395,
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
303144,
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
302445,
},
["Traje de Roadtrogg (Mini)"] = {
302409,
},
["Imagem Arcana"] = {
302410,
401648,
1228033,
1228034,
1297745,
},
["Imagem Caótica"] = {
302411,
},
["Imagem Aquosa"] = {
302412,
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
["Usar Base de Exibição da Miniatura de Azeroth"] = {
302414,
},
["Teleporte: Palácio Eterno"] = {
302415,
},
["Azeroth Mini: Superchispa"] = {
302416,
302557,
303054,
},
["Decreto da Rainha: Irrefreável"] = {
302417,
302418,
},
["Decreto da Rainha: Ocultação"] = {
302420,
302421,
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
303056,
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
303062,
},
["Trilha de Gelo"] = {
302452,
302453,
302522,
},
["Fragmento de Gelo Corrompido"] = {
302454,
},
["Fragmento de Chama Corrompida"] = {
302456,
},
["[DNT] Summon Eye Spy Whisper"] = {
302458,
},
["Pernas de Nadador"] = {
302459,
},
["[DNT] Pheromone Trail"] = {
302462,
},
["Azeroth Mini - Morte Instantânea"] = {
302464,
},
["Navegação Intraoceânica"] = {
302467,
},
["Vasculhando"] = {
302471,
304621,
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
302476,
302485,
305256,
},
["Evocar Civil"] = {
302479,
},
["Kill Credit: Scrying Stone used"] = {
302481,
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
["Crias de Thalyssra"] = {
302492,
},
["Rajada de Caos"] = {
302494,
423324,
423327,
442162,
442163,
442164,
1268670,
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
304545,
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
["Sangue Coalescente do Dominado"] = {
302498,
},
["Furor Florescente do Campo de Batalha"] = {
302499,
},
["Azeroth Mini 2ª Chance"] = {
302501,
},
["Ambientalista Bêntico"] = {
302502,
},
["Azeroth Mini: Neno Pechadas"] = {
302505,
302576,
303059,
},
["Picada Final"] = {
302507,
305996,
441485,
441489,
443487,
443491,
450697,
450700,
},
["Trogg Defeated Conversation"] = {
302510,
},
["Azeroth Mini: Bitola Blocão"] = {
302511,
303058,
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
303053,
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
["Barreira Luzente"] = {
302543,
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
["Tromba D'água"] = {
302550,
302579,
302580,
306146,
},
["Azeroth Mini: Roadtrogg"] = {
302551,
303035,
},
["Pó Sedativo"] = {
302552,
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
303057,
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
303055,
},
["Azeroth Mini: Rolha Guardagago"] = {
302574,
303060,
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
303061,
},
["[DNT] Teleport - Mogu'shan Palace"] = {
302590,
},
["foguete"] = {
302595,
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
["Negociação Caótica"] = {
302696,
302702,
302960,
303104,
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
["Aura do Sol"] = {
302721,
317445,
},
["Troféu do Bate-rango da CervaFest"] = {
302723,
302750,
362988,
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
["Sob proteção"] = {
302761,
302762,
},
["Bocada do Leviatã"] = {
302763,
302773,
},
["Anti-Gravity Backpack Ride [DNT]"] = {
302764,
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
["Mordida Carregada"] = {
302768,
302772,
447921,
},
["Intempérie Arcana"] = {
302769,
302774,
304471,
},
["Desafiando a Gravidade"] = {
302771,
1239219,
},
["Algas Luminosas"] = {
302775,
302776,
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
["Cusparada Condutiva"] = {
302792,
302798,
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
["Estilhaços de Azerita"] = {
302816,
302819,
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
304835,
},
["Taoshi Está Por Perto"] = {
302854,
},
["Rainha Azshara"] = {
302860,
304752,
304753,
304754,
304755,
304756,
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
302878,
302879,
302898,
},
["Tubarão Subterrâneo"] = {
302880,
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
302890,
1255417,
},
["Azeroth Mini: Safroneta"] = {
302891,
302894,
303063,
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
302901,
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
["Flor Atrativa"] = {
302906,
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
["Evocar Zoatroide"] = {
302918,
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
324003,
326159,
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
["Pisada Encharcante"] = {
302939,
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
["Potência Prodigiosa"] = {
302986,
302988,
302995,
303017,
303018,
},
["Regeneração Instável"] = {
302987,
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
["Subcamada Irradiada"] = {
303003,
},
["Brewfest - Alliance - Tapping Of The Keg - Event Starting - SOUND"] = {
303004,
},
["Coração Arcano"] = {
303006,
303209,
303210,
303211,
},
["Leal até o Fim"] = {
303007,
303250,
303365,
},
["Marés Ondulantes"] = {
303008,
303388,
303389,
303390,
303438,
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
["Coral-profundo Germinado"] = {
303020,
},
["Roborrifador 0D"] = {
303023,
},
["Promulgar Édito"] = {
303028,
},
["Placeholder [DNT]"] = {
303029,
303030,
303031,
303032,
},
["Édito dos Ímpios"] = {
303036,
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
303076,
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
339492,
341389,
344146,
344637,
1250718,
},
["Orbe Crepitante"] = {
303077,
303082,
303085,
},
["Crackling Orb Cosmetics"] = {
303079,
},
["Jump Behind (DNT)"] = {
303081,
303110,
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
["Salto Estático"] = {
303095,
303096,
},
["Raio Escalonador"] = {
303097,
},
["Azeroth Mini - Response Combat Ping"] = {
303098,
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
["ERRO"] = {
303103,
303105,
303178,
303181,
},
["jkwon test 5a"] = {
303106,
},
["Seta de Cancelamento de Azeroth Mini"] = {
303107,
},
["Cole Aura - Phase 2 (DNT)"] = {
303108,
},
["Aumentar Peças Sobressalentes"] = {
303112,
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
303133,
305313,
305314,
305315,
305331,
355423,
},
["Caçador de Pesadelos"] = {
303134,
305180,
},
["Azeroth Mini - Luta com Você - Fim da Luta"] = {
303136,
},
["Resource Proc Spell (DNT)"] = {
303137,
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
["Supressão Aérea"] = {
303151,
},
["Especial do Gasganete"] = {
303153,
},
["Azeroth Mini - Transformação do Esquilo"] = {
303154,
},
["Mecagerador"] = {
303155,
},
["Azeroth Mini - Especial do Superchispa"] = {
303159,
},
["Escudo Coralino"] = {
303160,
},
["Azeroth Mini: Pascal-R31"] = {
303163,
303169,
303170,
},
["Azeroth Mini - Esquilo"] = {
303164,
},
["Batida da Maré"] = {
303167,
398796,
},
["Feedback"] = {
303168,
303644,
1241316,
},
["Azeroth Mini: Bichômato"] = {
303171,
303172,
303173,
},
["Azeroth Mini - Limpeza"] = {
303174,
},
["Vínculo Elétrico"] = {
303184,
303186,
304856,
305692,
305693,
},
["Em Formação"] = {
303188,
},
["Plugue Faiscante"] = {
303194,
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
["FAZ A COISA!"] = {
303213,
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
303259,
303264,
},
["Fúria do Senhor da Maré"] = {
303260,
399069,
},
["Flag Flight Point - Alliance"] = {
303261,
},
["Portal da Fantasia"] = {
303262,
303270,
303273,
},
["Evocar: Warg da Morte"] = {
303263,
},
["Reino da Fantasia"] = {
303266,
},
["Flag Flight Point - Horde"] = {
303271,
},
["Visão do Óbito"] = {
303277,
303431,
303455,
},
["Expurgar Bola de Fogo"] = {
303281,
},
["Teleporte para o Centro da Área"] = {
303291,
},
["Flecha Embebida de Veneno"] = {
303296,
},
["Presa da Caçadora"] = {
303298,
},
["Fúria do Oceano"] = {
303302,
303303,
303304,
303305,
},
["Esfera de Influência"] = {
303306,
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
["Ressonância Impediente"] = {
303316,
303318,
},
["Conceder Lembranças"] = {
303317,
304950,
304994,
304995,
307687,
},
["Impacto Bioelétrico"] = {
303319,
},
["Carregando Pergaminhos"] = {
303321,
},
["Chão Eletrificado"] = {
303324,
1297034,
},
["Bainha Cerimonial Ankoana"] = {
303325,
},
["Pop!"] = {
303327,
449859,
449860,
449862,
471711,
1258150,
1258154,
1266340,
1298878,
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
["Fios Cruzados"] = {
303333,
},
["Botão Marinho Vibrante"] = {
303334,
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
303346,
338348,
373765,
},
["Espinhos Paralisantes"] = {
303350,
305191,
},
["Salva de Azerita"] = {
303351,
},
["Fez"] = {
303352,
},
["Carga Bioelétrica"] = {
303353,
303580,
303583,
303621,
},
["Tesouro dos Mares"] = {
303355,
},
["Frenesi Delirante"] = {
303356,
303584,
},
["Aprimoramento de Apito do Mestre de Voo: Nazjatar"] = {
303357,
},
["Projétil Peçonhento"] = {
303358,
303558,
},
["[DNT] Aviana Wind  Missile"] = {
303359,
},
["[DNT] Aviana Wind Missile"] = {
303360,
},
["Lança Calafrienta"] = {
303361,
303560,
},
["Experiência dos Guardiões Libertos"] = {
303362,
},
["Disparo Espinhoso"] = {
303364,
1266090,
},
["Jorro Eletrificado"] = {
303368,
303374,
303379,
303443,
303444,
303446,
},
["Salva de Setas Tóxicas"] = {
303373,
},
["Carga Liberada"] = {
303376,
303385,
303387,
},
["Evocar Guardião de Presas"] = {
303377,
},
["Desmontagem"] = {
303378,
304000,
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
["Extrair"] = {
303403,
303406,
},
["Activate Power Meter - Stand"] = {
303407,
},
["Carregando Azerita Não Processada"] = {
303408,
303423,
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
["Experiência dos Guardiões Ankoanos"] = {
303426,
},
["Atira Azerita Não Processada"] = {
303427,
},
["Ritual Complete - Burst (DNT)"] = {
303429,
},
["Campo EM"] = {
303430,
303433,
303436,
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
303459,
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
["Equipar Armas de Azerita"] = {
303464,
},
["Sabedoria do Voo"] = {
303466,
},
["Wekemara World Boss - Player Tester"] = {
303477,
303479,
},
["Subjugar Brutamontes"] = {
303478,
303481,
},
["Raio Guiado"] = {
303482,
303484,
303485,
303495,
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
["Estouro Elétrico"] = {
303488,
303491,
303498,
},
["Assadeira do Junkbrat"] = {
303489,
303490,
303769,
303770,
303785,
},
["Water Channel Visual"] = {
303493,
303494,
},
["Aniquilação de Pedregulho"] = {
303497,
},
["Coral Sanguinário"] = {
303499,
303505,
303520,
444433,
444434,
444435,
444455,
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
["Larry Testing 11508"] = {
303512,
},
["Kate's Dummy Spell [DNT]"] = {
303514,
},
["Desemaranhar"] = {
303515,
466282,
1287805,
1287806,
1287807,
1287811,
},
["Vesícula Negra"] = {
303523,
303533,
},
["[DNT]Summon: Tier 1 Stalker"] = {
303527,
},
["[DNT] Stealth Gauntlet Clean Up"] = {
303528,
},
["Resíduo de Visgo"] = {
303529,
},
["Intrepidez de Azshara"] = {
303531,
303534,
},
["Maré Vociferante"] = {
303532,
303536,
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
["Caranguejo-ermitão Particularmente Sábio"] = {
303541,
},
["Tracking Quest Complete - Weapon - Last Weapon"] = {
303544,
},
["Correntes Reconfortantes"] = {
303545,
303546,
378056,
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
["Decifração"] = {
303556,
},
["Comer Queijo"] = {
303557,
},
["Seta Calafrienta"] = {
303559,
},
["[UNUSED]Remove Impediment Visual [DNT]"] = {
303561,
},
["Lança Peçonhenta"] = {
303562,
1295790,
1295799,
1295800,
},
["Coral Navalha"] = {
303564,
303565,
303568,
303570,
303572,
303573,
304877,
},
["Evocar: Aranha Medonha"] = {
303578,
303751,
},
["Resíduo Sanguíneo"] = {
303589,
303594,
303597,
303682,
},
["Placa Lógica Crítica"] = {
303590,
305340,
306402,
306403,
},
["Tomada"] = {
303591,
},
["Placa Lógica Rápida"] = {
303592,
305341,
306404,
306405,
},
["Lâmina Adornada com Sombras"] = {
303593,
303598,
304866,
304867,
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
303600,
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
["Apressar o Fim"] = {
303604,
},
["Arma de Haste Energizada"] = {
303605,
303606,
},
["Elementalinho Irradiado"] = {
303608,
},
["Cutelo da Alma"] = {
303611,
},
["Alma Perene"] = {
303614,
303913,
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
["Escuridão Explosiva"] = {
303630,
303633,
},
["Encanto"] = {
303631,
303632,
},
["Lâminas Imbuídas em Tempestade"] = {
303677,
303686,
},
["Evocar Energizado"] = {
303681,
},
["[DNT] Statue Effect"] = {
303683,
},
["Enchendo..."] = {
303688,
452896,
452898,
},
["Tornado Estrepitante"] = {
303690,
303694,
303729,
},
["[DNT] Awaken"] = {
303691,
},
["Grito Inumano"] = {
303695,
},
["Algosma Luminosa"] = {
303696,
303698,
303699,
304617,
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
303718,
303722,
303723,
303724,
303725,
303726,
303731,
303732,
303733,
303734,
303735,
},
["Disparo de Fogos de Artifício"] = {
303720,
303859,
},
["Aniquilação Purificante"] = {
303727,
303736,
303742,
303755,
303757,
303760,
},
["Veículo de Serpente"] = {
303730,
},
["Evocar Elemental da Geleira"] = {
303738,
303739,
314602,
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
["Zangão Melombo"] = {
303766,
},
["Matriarca-da-colmeia Melombo"] = {
303767,
},
["Cofremático Blindado"] = {
303784,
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
["Impacto Opressivo"] = {
303800,
},
["Exército de Azshara"] = {
303802,
306176,
306177,
},
["Peste das Chamas"] = {
303803,
303805,
303808,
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
303834,
303835,
303836,
303837,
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
303849,
303851,
},
["Caos Adentro"] = {
303852,
},
["Anel do Amante Amaldiçoado"] = {
303854,
303855,
304922,
304923,
304924,
304925,
304943,
},
["Concha Abissal"] = {
303856,
303857,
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
["Ódio da Corte"] = {
303872,
303873,
},
["Gelo Sobrepujante"] = {
303875,
},
["Toxina Sobrepujante"] = {
303876,
},
["Recompensa Rara Comprada"] = {
303882,
},
["Flag Tracking Quest [DNT]"] = {
303884,
396944,
397059,
453564,
453565,
455046,
455047,
455048,
455049,
455051,
455053,
455457,
455458,
455459,
455460,
455462,
455463,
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
1255976,
1305952,
},
["Sem EXP/Saque"] = {
303887,
},
["Trovão Ribombante"] = {
303888,
},
["Condutor do Caos"] = {
303890,
},
["Carnívoro das Profundezas"] = {
303893,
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
["Defesas Enguiletrificadas"] = {
303919,
303929,
},
["Engraxado"] = {
303924,
},
["Lâminas da Tempestade"] = {
303935,
303961,
},
["Influência do Encantador"] = {
303937,
303943,
},
["Pesadelos Condensados"] = {
303939,
303942,
303945,
},
["Meca-perfeição Turbo"] = {
303947,
},
["Mecaranha"] = {
303948,
},
["Reforço"] = {
303952,
354328,
359933,
384262,
455670,
},
["Morde-chocado"] = {
303953,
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
303965,
305322,
305338,
},
["Pancada de Água-viva"] = {
303966,
305346,
},
["Retornar à Entrada"] = {
303967,
},
["Martelão Martelado"] = {
303968,
},
["Cosmetic [Do Not Translate]"] = {
303983,
303984,
304362,
304364,
304366,
304718,
305031,
305035,
},
["Mapa da Última Veia do Mundo"] = {
303988,
303989,
},
["Chave de Corda Miúda"] = {
303990,
},
["Pintura do Aerodeslizador"] = {
303991,
},
["Livro dos Libertos"] = {
303994,
},
["Patuá Entalhado Ankoano"] = {
303995,
},
["Azeroth Mini - Cogstar Visual"] = {
303996,
},
["Peneirando"] = {
303998,
},
["Azeroth Mini - Cogstar Effect"] = {
303999,
},
["Azeroth Mini - Ciência"] = {
304001,
304003,
304004,
},
["Azeroth Mini - Transformação da Ciência"] = {
304002,
},
["Exit Macaw Check"] = {
304024,
},
["Glifo das Profundezas Sombrias"] = {
304028,
304029,
304030,
},
["Glifo de Fúria Vaporífera"] = {
304031,
304032,
304033,
},
["Glifo das Ondas Frias"] = {
304034,
304035,
304036,
},
["Peixe Anormal Fermentado"] = {
304037,
},
["Glifo de Abelhas Atrozes"] = {
304039,
304042,
},
["Abelhas Atrozes"] = {
304041,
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
["Rajada de Arcanado"] = {
304065,
304066,
304067,
},
["Vincular os Caídos"] = {
304075,
},
["Drenar Orgulho"] = {
304087,
},
["Debilitar em Massa"] = {
304093,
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
["Bexiga Cheia de Tinta"] = {
304102,
304103,
304104,
},
["Marca da Aniquilação"] = {
304106,
},
["Aterrizador Automático do Cataplau"] = {
304107,
},
["Vigor Beligerante"] = {
304109,
},
["Sucata Enferrujada"] = {
304110,
304113,
},
["Vitalidade Beligerante"] = {
304111,
},
["Centelha dos Elementos"] = {
304112,
},
["Esporos Gangrenosos"] = {
304114,
},
["Nebulização Muscular"] = {
304115,
},
["Lutar ou Fugir"] = {
304116,
},
["Pedra-ume Envenenada"] = {
304117,
},
["Perfuratriz Aprimorada"] = {
304118,
},
["Braçadeira"] = {
304119,
},
["Velocidade Líquida"] = {
304120,
},
["Expurgo Natural"] = {
304122,
},
["Natureza Equilibradora"] = {
304124,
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
["Defensor de Pandária"] = {
304134,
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
["Descanso da Natureza"] = {
304139,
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
["Revendreth Reuseable Spell 01"] = {
304144,
},
["Revendreth Reuseable Spell 02"] = {
304145,
},
["Insígnia do Caçador de Magos"] = {
304146,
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
["Voltar Feitiço"] = {
304151,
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
["Vômito Desesperado"] = {
304165,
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
["Espeto Arcano"] = {
304186,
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
["Hasta de Gelo"] = {
304235,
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
304550,
},
["Realidade Distorciva"] = {
304241,
},
["Lança Tóxica"] = {
304245,
},
["Mente Alterada"] = {
304246,
},
["Aperto Imorredouro"] = {
304247,
304325,
},
["Fome Profana"] = {
304249,
},
["[DNT] Clear Quest Highlight"] = {
304250,
},
["Cálamos do Caos"] = {
304251,
},
["Olho Vigilante de Saurfang"] = {
304252,
},
["Cosmetic Flare"] = {
304257,
432189,
},
["Algas Rejuvenescedoras"] = {
304259,
304261,
},
["Finalizar os Vivos"] = {
304262,
304270,
304277,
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
304334,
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
["Muco Nojento"] = {
304297,
},
["Mostrar Cajado"] = {
304299,
},
["Teleporte para o Templo da Serpente de Jade"] = {
304304,
},
["Botas de Placa do Combatente Portentoso"] = {
304307,
306086,
306087,
},
["Manoplas de Placa do Combatente Portentoso"] = {
304308,
306084,
306085,
},
["Teleporte para Fora do Templo da Serpente de Jade"] = {
304309,
},
["[DNT] Entrance Teleport"] = {
304310,
},
["Atemporalidade"] = {
304311,
412710,
412712,
1289631,
},
["Grevas de Placa do Combatente Portentoso"] = {
304312,
306082,
306083,
},
["[DNT] Exit Teleport"] = {
304313,
469299,
},
["Escudo do Combatente Portentoso"] = {
304314,
306310,
306312,
},
["Cinta de Placa do Combatente Portentoso"] = {
304315,
306080,
306081,
},
["Guarda-braços de Placa do Combatente Portentoso"] = {
304317,
306078,
306079,
},
["Alfanje do Combatente Portentoso"] = {
304318,
305852,
305853,
},
["Quebra-deque do Combatente Portentoso"] = {
304320,
305850,
305851,
},
["Magilâmina do Combatente Portentoso"] = {
304322,
305848,
305849,
},
["Estoque do Combatente Portentoso"] = {
304323,
305846,
305847,
},
["Arma de Haste do Combatente Portentoso"] = {
304324,
305844,
305845,
},
["Canalização de Caos Direcionada"] = {
304326,
},
["Guinchado Pacificador"] = {
304349,
},
["Emanações Cáusticas"] = {
304358,
304359,
304360,
},
["Areia Quentinha de Sol"] = {
304369,
},
["Escamanegra"] = {
304370,
},
["Símbolo de Gral"] = {
304372,
},
["Baixela do Palácio Eterno"] = {
304373,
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
["Banho Fluido"] = {
304388,
},
["Banho de Chamas"] = {
304392,
378066,
378067,
393569,
393588,
393593,
399690,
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
["HK Cosmetics"] = {
304400,
},
["Salva Glacial"] = {
304403,
304406,
304476,
1239736,
1239743,
1239746,
1241412,
1297730,
},
["Leão Autômato"] = {
304405,
},
["Pretor"] = {
304411,
},
["Botinas de Couro do Combatente Portentoso"] = {
304412,
304413,
304414,
},
["Manoplas de Couro do Combatente Portentoso"] = {
304415,
304416,
304417,
},
["Perneiras de Couro do Combatente Portentoso"] = {
304418,
304419,
304420,
},
["Cinta de Couro do Combatente Portentoso"] = {
304421,
304422,
304423,
},
["Guarda-braços de Couro do Combatente Portentoso"] = {
304424,
304425,
304426,
},
["Botinas de Malha do Combatente Portentoso"] = {
304427,
304428,
304429,
},
["Manoplas de Malha do Combatente Portentoso"] = {
304430,
304431,
304432,
},
["Perneiras de Malha do Combatente Portentoso"] = {
304433,
304434,
304435,
},
["Cinta de Malha do Combatente Portentoso"] = {
304436,
304437,
304438,
},
["Guarda-braços de Malha do Combatente Portentoso"] = {
304439,
304440,
304441,
},
["Arco do Combatente Portentoso"] = {
304442,
304443,
304444,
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
["Cuspe das Sombras"] = {
304454,
304456,
304457,
},
["[DNT] Enable The Haunting"] = {
304455,
},
["Cuspe Viscoso"] = {
304459,
304461,
304462,
},
["Incinerado"] = {
304464,
305034,
305037,
1221036,
1226128,
1227622,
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
["Borrifo Borbulhante"] = {
304479,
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
1238022,
1243815,
1288035,
},
["Florescimento das Algas"] = {
304481,
},
["Exaustão Arcana"] = {
304482,
},
["Alga Agarradora"] = {
304494,
304525,
304531,
304535,
},
["Potencialização de Obsidiana"] = {
304495,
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
["Peixe Debatidiço"] = {
304502,
},
["Cavalete de Armas de Zanj'ir"] = {
304504,
},
["Placa de Aviso de Shirakess"] = {
304505,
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
["Kill Credit: Third Page Found"] = {
304518,
},
["Kill Credit: Second Page Found"] = {
304519,
},
["Kill Credit: First Page Found"] = {
304520,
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
["Jorro de Algas Marinhas"] = {
304546,
},
["Fragmento de Sanidade"] = {
304549,
304551,
304552,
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
["Luvas de Seda-marinha Perturbadoras"] = {
304559,
},
["Luvas de Seda-marinha Enlouquecedoras"] = {
304560,
},
["Luvas de Seda-marinha Sobrenaturais"] = {
304561,
},
["Calções de Seda-marinha Perturbadores"] = {
304562,
},
["Calções de Seda-marinha Enlouquecedora"] = {
304563,
},
["Calções de Seda-marinha Sobrenaturais"] = {
304564,
},
["Manto de Cetim do Combatente Portentoso"] = {
304565,
304566,
304567,
},
["Botas de Cetim do Combatente Portentoso"] = {
304568,
304569,
304570,
},
["Meias-luvas de Cetim do Combatente Portentoso"] = {
304571,
304572,
304573,
},
["Calças de Cetim do Combatente Portentoso"] = {
304574,
304575,
304576,
},
["Cinto de Cetim do Combatente Portentoso"] = {
304577,
304578,
304579,
},
["Braçadeiras de Cetim do Combatente Portentoso"] = {
304580,
304581,
304582,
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
["Trocar Saque"] = {
304596,
304597,
304598,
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
["[sucateado] Nexus Negro"] = {
304613,
304625,
},
["Maldição das Marés: Água Negra"] = {
304614,
304619,
},
["Lanterna Marinha Telúmina"] = {
304620,
},
["Repulsão para Segurança"] = {
304626,
},
["Disciplina dos Lamionda"] = {
304627,
304628,
},
["Caçador das Profundezas"] = {
304637,
},
["Usar Elevador: Andar 5"] = {
304641,
},
["Chave do Elevador: Nível 10"] = {
304642,
},
["Chave do Elevador: Nível 15"] = {
304643,
},
["Chave do Elevador: Nível 20"] = {
304644,
},
["Concha de Reluzespinha"] = {
304660,
},
["Atadura Lamacenta"] = {
304661,
304662,
},
["Visgo de Lodo"] = {
304663,
},
["Deslizar no Visgo"] = {
304664,
},
["Escudo Voltaicoide"] = {
304665,
304666,
},
["Sopro Voltaicoide"] = {
304667,
},
["Guarda Mareante"] = {
304668,
},
["Primeira Página de Diário"] = {
304669,
304674,
},
["[DNT] Ping - Rajani Guards Reset"] = {
304671,
},
["Totem do Mar"] = {
304672,
},
["Totem da Tormenta"] = {
304675,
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
361078,
},
["Blood Magic Visual"] = {
304686,
},
["Segunda Página de Diário"] = {
304691,
},
["Glândula Odorífera de Dracolisco"] = {
304692,
},
["Primeira e Segunda Páginas de Diário"] = {
304694,
},
["Barbatana Alfa"] = {
304696,
},
["Ataque do Búzio"] = {
304697,
304698,
},
["Pérola do Abismo"] = {
304699,
},
["Conhecimento Abissal"] = {
304700,
316286,
376183,
},
["Conchavalha"] = {
304701,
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
304711,
304712,
},
["Limpar Ferroadas"] = {
304713,
},
["Gotícula das Marés"] = {
304715,
304716,
305271,
305286,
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
["Lâmina de Abate"] = {
304736,
},
["Regurgitar Presa"] = {
304737,
},
["Sobrecarga Mágica"] = {
304738,
},
["Dom do Caçador de Magos"] = {
304739,
305458,
305460,
310549,
},
["Vingança de Pandária"] = {
304740,
},
["Veneno de Caça Ilegal"] = {
304741,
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
["Nojeira"] = {
304765,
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
["Mordida Voltaica"] = {
304793,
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
["Rede de Bolhas"] = {
304817,
304823,
304825,
},
["Icor Sangrento"] = {
304819,
314726,
},
["Manipular"] = {
304824,
},
["Gosma Radioativa"] = {
304826,
},
["Tridente Gélido"] = {
304827,
},
["Projétil Físsil"] = {
304830,
304832,
304834,
},
["Kill Credit: Blackwing Descent Reached"] = {
304836,
},
["Forçar Reação 2"] = {
304837,
},
["Emissão de Nêutrons"] = {
304838,
304839,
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
304898,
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
343635,
},
["Arreios do Perscrutador da Gorja"] = {
304915,
304916,
304918,
},
["Azshara Cosmetic Phase"] = {
304926,
},
["Ecos de Mardivas"] = {
304927,
},
["Últimos Suspiros"] = {
304931,
},
["JasonTest BadAuraIteration"] = {
304932,
},
["Pranto dos Altaneiros"] = {
304933,
},
["Gerar Tormento"] = {
304937,
},
["Sussurros de Azshara"] = {
304939,
},
["Fortaleza Sombria"] = {
304942,
335944,
337878,
337879,
356825,
356826,
},
["Bebendo..."] = {
304944,
},
["Manter"] = {
304945,
304947,
},
["Rasgo Sombrio"] = {
304946,
},
["Golpe Cadente"] = {
304948,
304949,
356814,
358871,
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
304970,
335945,
337880,
337881,
355695,
355696,
},
["Preço Divino"] = {
304971,
312952,
314594,
326011,
375576,
375609,
440337,
1248644,
1248646,
1248652,
1248655,
1248659,
},
["Substituindo"] = {
304972,
471222,
},
["Gritos do Caos"] = {
304975,
304976,
319643,
375767,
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
["Elo das Queimaduras Profundas"] = {
304992,
},
["Queimaduras Profundas"] = {
304993,
},
["Lascálgida"] = {
304996,
304997,
305119,
},
["Peridoto de Ciclo Tempestuoso"] = {
304998,
305000,
},
["Carregando um Vaso"] = {
305001,
},
["Íris Obscurecida"] = {
305002,
305003,
},
["Palavras de Glória Incompreensível"] = {
305004,
},
["Glória Incompreensível"] = {
305005,
},
["Pergaminho de Elchaver"] = {
305006,
305007,
},
["Taco de Hematoma"] = {
305008,
321928,
},
["Hematoma"] = {
305009,
},
["Bênção da Rainha"] = {
305010,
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
["Canalização de Água (Cosmético)"] = {
305033,
},
["Dedo da Fúria Congelada"] = {
305042,
305043,
308194,
},
["Pó de Raio"] = {
305044,
305045,
308195,
352069,
352070,
447396,
},
["Ventos Ofuscantes"] = {
305046,
},
["Antena da Corrupção"] = {
305047,
305049,
308196,
},
["Lumemosca Vigilante"] = {
305050,
305051,
},
["Lente de Elchaver"] = {
305052,
305053,
308193,
352072,
352099,
355698,
355699,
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
426965,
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
["Descarga Bioelétrica"] = {
305094,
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
["Trans-mogu-rificação"] = {
305123,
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
307870,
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
305170,
305171,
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
["Serpente Negra de N'Zoth"] = {
305182,
},
["Loucura: Vendo Coisas"] = {
305189,
},
["[DNT] Orange Paint Filled Bladder"] = {
305193,
305304,
},
["[DNT] Green Paint Filled Bladder"] = {
305194,
305305,
},
["[DNT] Blue Paint Filled Bladder"] = {
305195,
305303,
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
["Cinzas Sedentas por Chamas"] = {
305277,
},
["Teste de Som da Abertura da Bolsa - Somente Som"] = {
305279,
},
["Patuá Vitrasa"] = {
305282,
305284,
356920,
356921,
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
305293,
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
["Teleporte Seguro de Barco"] = {
305310,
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
["Tridente Venenoso"] = {
305349,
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
["Brado Horripilante"] = {
305378,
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
305437,
305440,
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
305453,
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
305459,
305461,
305495,
},
["Fase Cosmética de Azshara"] = {
305462,
},
["Olho Sinistro"] = {
305463,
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
305569,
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
305575,
314297,
1307919,
},
["Escolher Portal de Orbe"] = {
305577,
},
["Evocar Orbe do Caos"] = {
305579,
312603,
},
["Criar Broto-de-viúva"] = {
305580,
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
["Mecanostruz Gnomecano"] = {
305592,
},
["Viajar para a Costa Selvagem"] = {
305598,
},
["Desfecho"] = {
305600,
},
["Escolher Portal de Gol"] = {
305605,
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
["Manifestação Sombria"] = {
305625,
308903,
308904,
308908,
312111,
312117,
312125,
},
["Amortalhado"] = {
305628,
356352,
411254,
411542,
},
["Asas Pretas"] = {
305663,
},
["Remover Almirante Garrick"] = {
305666,
},
["Material Explosivo"] = {
305672,
305674,
305708,
305717,
305718,
312119,
312121,
312260,
},
["Alerta de Tarratrom A"] = {
305673,
},
["Égide Sombria"] = {
305675,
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
305716,
313269,
325345,
325346,
},
["Acerto Redimensionador"] = {
305721,
305724,
305742,
},
["Estilhaçamento Obsidiano"] = {
305722,
314909,
314911,
315098,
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
334066,
334067,
334068,
334069,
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
348254,
348782,
348783,
351068,
},
["Criar Tocha-da-vigília"] = {
305761,
},
["Loyalist Override Aura [DNT]"] = {
305763,
},
["Criar Botão-da-morte"] = {
305764,
},
["Está Perto da Beirada da Ponte"] = {
305770,
},
["Ambição"] = {
305772,
},
["Summon Darkmaul Plains Questgivers (DNT)"] = {
305776,
305777,
305778,
305779,
},
["Test Sound Frostbolt [DNT]"] = {
305783,
},
["Montar em Iaque"] = {
305789,
305928,
306306,
},
["Botas de Couro Desencavado Enlouquecedoras"] = {
305795,
},
["Botas de Couro Desencavado Perturbadoras"] = {
305796,
},
["Perneiras de Couro Desencavado Enlouquecedoras"] = {
305798,
},
["Perneiras de Couro Desencavado Sobrenaturais"] = {
305799,
},
["Grevas de Escama Pétrea Perturbadoras"] = {
305800,
},
["Botas de Escama Pétrea Sobrenaturais"] = {
305801,
},
["Botas de Escama Pétrea Enlouquecedoras"] = {
305802,
},
["Botas de Escama Pétrea Perturbadoras"] = {
305803,
},
["Perneiras de Couro Desencavado Perturbadoras"] = {
305804,
},
["Botas de Couro Desencavado Sobrenaturais"] = {
305805,
},
["Grevas de Escama Pétrea Enlouquecedoras"] = {
305806,
},
["Grevas de Escama Pétrea Sobrenaturais"] = {
305807,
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
305824,
305825,
305828,
305829,
305854,
306200,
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
["Cinturão de Osmenita Sobrenatural"] = {
305838,
},
["Cinturão de Osmenita Enlouquecedor"] = {
305839,
},
["Cinturão de Osmenita Perturbador"] = {
305840,
},
["Guarda-pernas de Osmenita Sobrenaturais"] = {
305841,
},
["Guarda-pernas de Osmenita Enlouquecedores"] = {
305842,
},
["Guarda-pernas de Osmenita Perturbadores"] = {
305843,
},
["Destruidor de Tempestaço do Combatente Portentoso"] = {
305858,
305859,
305860,
},
["Abotocador do Combatente Portentoso"] = {
305861,
305862,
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
["Fluido Visceral"] = {
305872,
305875,
305892,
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
305885,
370678,
1293530,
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
["Peçonha Ardente"] = {
305898,
305902,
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
305937,
305938,
},
["[DNT] Death Effect"] = {
305939,
},
["Tecnóculos Telescópicos Excelsos"] = {
305940,
},
["Tecnóculos Telescópicos Superiores"] = {
305941,
},
["Tecnóculos Telescópicos A-N0M-4-L05"] = {
305942,
},
["Supralupas Sintéticas Excelsas"] = {
305943,
},
["Supralupas Sintéticas Superiores"] = {
305944,
},
["Supralupas Sintéticas A-N0M-4-LA5"] = {
305945,
},
["Optovisores Ortogonais Excelsos"] = {
305946,
},
["Optovisores Ortogonais Superiores"] = {
305947,
},
["Optovisores Ortogonais A-N0M-4-L05"] = {
305948,
},
["Bifocais Biônicos Excelsos"] = {
305949,
},
["Bifocais Biônicos Superiores"] = {
305950,
},
["Bifocais Biônicos A-N0M-4-L05"] = {
305951,
},
["Receptáculo Cinzelado do Combatente Portentoso"] = {
305952,
305953,
305954,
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
["Aro de Olho-de-leviatã Inigualável"] = {
305980,
},
["Aro de Olho-de-leviatã Desperto"] = {
305981,
},
["Aro de Olho-de-leviatã Desvinculado"] = {
305982,
},
["Ping Dredgers"] = {
305983,
},
["Repreensão da Acusadora"] = {
305987,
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
["Pedra do Alquimista Inigualável"] = {
305992,
},
["Pedra do Alquimista Desperta"] = {
305993,
},
["Pedra do Alquimista Desvinculada"] = {
305994,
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
["Cuspir Mel"] = {
306028,
},
["Lendo Pedra de Pecado"] = {
306069,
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
["Torment Visuals"] = {
306093,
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
306775,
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
306131,
307174,
313293,
313300,
313421,
313633,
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
306170,
306182,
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
["Caos Libertado"] = {
306184,
426458,
426461,
426463,
426466,
447019,
1231933,
1231934,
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
1250026,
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
["Falha Crítica"] = {
306222,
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
315385,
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
["Chacoalhar Pólen"] = {
306277,
306278,
},
["Exposição à Instabilidade"] = {
306279,
},
["Teia Pegajosa"] = {
306280,
},
["Lightning Bolt (DNT)"] = {
306285,
},
["Teleportar para Acusadora Voando na Catedral"] = {
306286,
},
["Ritual Proibido"] = {
306290,
440306,
440324,
440326,
440606,
440679,
440680,
440754,
440913,
440914,
442238,
442239,
442253,
454778,
1282570,
1291717,
1291719,
1291720,
1291776,
1291866,
1291902,
1291903,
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
306295,
306296,
306301,
310611,
312367,
315305,
315306,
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
306318,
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
345896,
},
["Ping: Huntmaster Banefist"] = {
306320,
},
["Peçonha de Viúva-negra"] = {
306321,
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
328806,
328813,
328825,
328979,
345782,
345783,
345787,
345788,
345790,
345791,
345793,
345795,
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
["Rosnador dos Lobo do Gelo"] = {
306421,
},
["Evocar Anímato Desnorteado"] = {
306422,
306518,
306561,
},
["Hiena da Caravana"] = {
306423,
},
["[DNT] Start Conversation"] = {
306425,
331128,
331135,
331137,
331139,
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
422647,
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
["Doce Etéreo"] = {
306426,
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
306448,
},
["Excesso de Glicose"] = {
306449,
306453,
306795,
306797,
},
["Integrante do Pacto do Bastião"] = {
306451,
},
["ABELHAAAS!"] = {
306459,
306463,
306467,
309571,
},
["Elixir Toletoso"] = {
306464,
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
["Runa Vantus: Ny'alotha, a Cidade Desperta"] = {
306481,
306482,
306483,
306506,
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
["Cosméticos de Abrir Portal do Caos"] = {
306510,
},
["Pancada Grudenta"] = {
306511,
306512,
306514,
},
["Uivo Esquecido"] = {
306523,
},
["Solos Ardentes"] = {
306524,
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
306545,
310173,
1279355,
},
["Arremetida Espectral"] = {
306533,
306536,
306538,
},
["Pés Grudentos"] = {
306539,
},
["Enviar Ping para Mobi"] = {
306540,
306549,
306554,
},
["Doug Test - Enter Jailers Tower At Level X"] = {
306543,
},
["[DNT] Web Spinning"] = {
306547,
},
["Frenesi de Raiva"] = {
306548,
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
["Feixe de Portal do Caos"] = {
306582,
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
306634,
306641,
316012,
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
["[DNT] Dark Sermon Cover"] = {
306619,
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
["Acumular Raiva"] = {
306635,
},
["Carregando Óleo Viscoso"] = {
306636,
},
["Estouro do Caos Instável"] = {
306637,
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
["Mergulho Furioso"] = {
306642,
306644,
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
306660,
306662,
306670,
319811,
319812,
319813,
324109,
348131,
358189,
358190,
358191,
358192,
},
["Interação com Orbe do Caos"] = {
306663,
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
306701,
307065,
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
["Potencializado com Vita"] = {
306732,
},
["Ataque Terminal"] = {
306734,
315206,
},
["Cataclismo Ardente"] = {
306735,
306751,
306948,
306949,
306956,
},
["Baforada Lodosa"] = {
306736,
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
["Criar Marreta"] = {
306762,
},
["Bafo da Forja"] = {
306770,
},
["Foice d’Alma"] = {
306771,
},
["Foice Gigantesca"] = {
306772,
},
["Corrupção Pútrida"] = {
306776,
323171,
323670,
339262,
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
["Ataque Nulificador"] = {
306819,
},
["Conversa da Acusadora"] = {
306826,
},
["Decreto Elísio"] = {
306830,
307046,
312941,
327839,
339893,
339894,
394985,
440341,
},
["Arremesso de Enxame"] = {
306831,
306838,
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
["Golpe Capacitante"] = {
306870,
},
["Estouro Eletrostático"] = {
306875,
308864,
},
["Dádiva do Caos"] = {
306878,
306981,
306983,
306996,
307715,
307723,
310833,
1272847,
},
["Slug Jump"] = {
306879,
},
["Manter Ritual de Evocação"] = {
306880,
},
["Coletor de Ânima"] = {
306882,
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
310984,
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
["Sopro Umbrático"] = {
306928,
312528,
455838,
},
["Sopro Borbulhante"] = {
306929,
312529,
},
["Sopro Entrópico"] = {
306930,
312530,
},
["Invólucro Tóxico"] = {
306931,
306932,
},
["Invólucro Entrópico"] = {
306933,
306934,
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
306971,
306973,
306978,
316197,
417691,
417706,
},
["Dádiva do Caos (Manter Registros de Veículo do Jogador)"] = {
306980,
},
["Bomba de Insanidade"] = {
306984,
306985,
306986,
307564,
316224,
},
["Membrana Adaptativa"] = {
306988,
306990,
307052,
316847,
316848,
},
["Fumaça e Espelhos"] = {
306995,
307051,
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
["Semear Loucura"] = {
307008,
307010,
307011,
307012,
},
["Estátua de Warg da Morte"] = {
307009,
},
["Loucura Ardente"] = {
307013,
307056,
307085,
307086,
309733,
},
["Extrair Energia"] = {
307014,
310016,
371449,
371540,
},
["Fluxo Piroclástico"] = {
307017,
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
["Potencializar Ashjra'kamas"] = {
307026,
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
307057,
460213,
460366,
460367,
460368,
460369,
460370,
460377,
461496,
461779,
462305,
462489,
},
["Poças de Lava"] = {
307031,
307053,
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
["Antígeno Adaptativo"] = {
307042,
},
["Anticorpo de Pesadelo"] = {
307044,
},
["GGO - Testar Canal de Raios"] = {
307054,
},
["Massa Regenerativa"] = {
307058,
},
["Crescimento Micélico"] = {
307059,
307060,
307061,
307062,
417725,
417731,
},
["Gênese Cística"] = {
307063,
307064,
307826,
313118,
313119,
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
317423,
},
["GGO - Teste - Lampejo do Caos"] = {
307072,
},
["Poder dos Escolhidos"] = {
307075,
307116,
307141,
316009,
316745,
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
307087,
307150,
307151,
307153,
307154,
307157,
},
["9.0 Professions - REUSE"] = {
307088,
307090,
307091,
},
["Impacto Occipital"] = {
307089,
307092,
315878,
315891,
},
["Poção da Agilidade Espectral"] = {
307093,
307159,
},
["Poção das Sombras Endurecidas"] = {
307094,
307160,
},
["Poção da Clareza Espiritual"] = {
307095,
307161,
},
["Poção do Intelecto Espectral"] = {
307096,
307162,
},
["Poção do Vigor Espectral"] = {
307097,
307163,
},
["Poção da Força Espectral"] = {
307098,
307164,
},
["Despertando Espreitador Rochoso"] = {
307099,
307226,
},
["Antipeçonha Espiritual"] = {
307100,
307165,
},
["Frasco de Poder Espectral"] = {
307101,
307185,
},
["Frasco de Vigor Espectral"] = {
307103,
307187,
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
320798,
321382,
},
["Óleo do Embalsamador"] = {
307119,
321389,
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
313564,
313618,
313619,
317344,
317348,
317356,
317484,
},
["Aprendendo Segredos de N'Zoth"] = {
307132,
315104,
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
["Pedra-vulto"] = {
307143,
},
["Pedra em Minério"] = {
307144,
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
["Frasco Eterno"] = {
307166,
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
["Poção do Vislumbre das Sombras"] = {
307196,
},
["Pedra de Alquimia Espiritual"] = {
307200,
},
["Controle da Mente Coletiva de Ka'zir"] = {
307201,
315889,
},
["Gatilho de Fracasso de Mente Coletiva"] = {
307204,
},
["Dizimador do Crepúsculo"] = {
307206,
307212,
307218,
307250,
310225,
310237,
310238,
315762,
},
["Cancelamento Fracassado de Espalhar Chefes"] = {
307210,
},
["Controle da Mente Coletiva de Tek'ris"] = {
307213,
315884,
},
["Stack Bosses Failure Prevention Dummy"] = {
307215,
},
["Ressonância Psiônica"] = {
307217,
},
["General Draven Trigger 002"] = {
307229,
},
["General Draven Trigger 003"] = {
307230,
},
["Caos Ecoante"] = {
307232,
307236,
317014,
317020,
317022,
317029,
318280,
318485,
318486,
1225878,
1225879,
1225880,
1225883,
1225886,
1225887,
1225889,
},
["Eco do Caos"] = {
307233,
1239409,
1242996,
1243024,
1243026,
1245975,
},
["Semblante da Sombra Mortal"] = {
307238,
316559,
},
["Despedida Realizada"] = {
307239,
},
["Estouro Lodoso"] = {
307240,
311849,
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
["Salta Selvas do Explorador"] = {
307256,
},
["Loucura: Sedento de Sangue"] = {
307257,
311344,
},
["Trilheiro das Dunas do Explorador"] = {
307263,
},
["Rikki"] = {
307264,
},
["Hemorragia Horrenda"] = {
307270,
307290,
307293,
307299,
307306,
316866,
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
["Stonehead Pickup + Throw Outside"] = {
307296,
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
["Seta Capacitante"] = {
307303,
310121,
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
["Stonehead Pickup + Throw Inside"] = {
307323,
307346,
},
["Stonehead Pickup + Hold (Reverse Cast)"] = {
307324,
},
["Stonehead Pickup + Hold"] = {
307325,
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
327256,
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
["Resíduo Sombrio"] = {
307343,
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
["Tom Enlouquecedor"] = {
307354,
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
["Totem de Alargamento"] = {
307378,
},
["Cosmetic - ChannelCastOmni Breakable (Anima Orb)"] = {
307379,
},
["Absorção de Dueto Inseto"] = {
307380,
},
["Poção dos Exorcismos Potencializados"] = {
307381,
307494,
},
["Poção do Fogo Fantasma"] = {
307382,
307495,
},
["Poção do Despertar Divino"] = {
307383,
307496,
},
["Poção de Fixação Mortal"] = {
307384,
307497,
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
307396,
310298,
310311,
310315,
311267,
311268,
311269,
},
["9.0 Hearthstone Test"] = {
307397,
},
["Perdendo Sinal!"] = {
307398,
},
["Feridas Sombrias"] = {
307399,
310455,
314905,
314906,
315882,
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
["Poção da Lucidez Temporária"] = {
307423,
},
["Montar Marreta Tonal"] = {
307426,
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
307434,
308244,
308582,
309575,
316947,
317238,
327357,
327358,
327361,
351673,
351724,
351726,
351727,
351729,
351730,
351731,
351732,
353440,
},
["Evocar Meerah"] = {
307437,
},
["Meerah Está Perto"] = {
307439,
},
["Fagulha Radiante"] = {
307443,
307747,
312950,
314450,
376103,
376105,
440336,
},
["Projeção Ilusória"] = {
307445,
307725,
307861,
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
["O Caos Libertado"] = {
307453,
307491,
307492,
},
["Vulnerabilidade de Fagulha Radiante"] = {
307454,
376104,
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
324216,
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
["Carrilhão Limpo"] = {
307486,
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
307560,
307561,
313671,
313676,
},
["Presença de N'Zoth"] = {
307562,
307563,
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
["Abismo Devorado"] = {
307586,
307839,
309853,
310028,
310117,
315291,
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
307729,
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
["Evolução Acelerada"] = {
307635,
307636,
307637,
308227,
},
["Coração das Trevas"] = {
307639,
307645,
316101,
317137,
},
["Quest - Self Stun (2 sec, Hidden)"] = {
307640,
},
["Pegar - Impacto"] = {
307643,
},
["Sabedoria e Fúria"] = {
307647,
307652,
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
["Sylvananica"] = {
307654,
},
["Minduin"] = {
307655,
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
346245,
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
["Aniquilação Estígia"] = {
307773,
308044,
347224,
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
["Corrupção do Caos Potencializada"] = {
307828,
},
["Fragmento de Arconte - Explosão"] = {
307829,
345647,
},
["Servo de N'Zoth"] = {
307832,
308996,
313172,
316577,
316587,
},
["Proibido Dançar"] = {
307833,
},
["EotJ: Add Points (100)"] = {
307834,
},
["EotJ: Add Points (200)"] = {
307836,
},
["EotJ: Add Points (300)"] = {
307838,
},
["Outside Carapace (P1)"] = {
307857,
},
["Devorar Espírito"] = {
307859,
387821,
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
307865,
307871,
307954,
307961,
307963,
312957,
324497,
324499,
324500,
440331,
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
["Berrante de Alarme"] = {
307912,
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
["Carregando Frondes Forçosamente Fragrantes"] = {
307920,
},
["Cancel Hivemind Area Triggers"] = {
307925,
},
["Viséctus - Procurar Inimigos"] = {
307928,
},
["Fragmento de Arconte - Gerar Inimigos"] = {
307929,
},
["Serpeterna Enfeitiçada"] = {
307932,
},
["Dragador Estático"] = {
307933,
},
["Kill Credit: Fronds"] = {
307935,
},
["Despedaçar Psiquê"] = {
307937,
307950,
307952,
307955,
308063,
308065,
308066,
309680,
313276,
418238,
418240,
418241,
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
["Erupção Umbrática"] = {
307943,
307944,
307945,
308157,
446404,
1215842,
1269668,
1269677,
1269679,
1272130,
},
["Periodic Send Event"] = {
307946,
},
["Carregando Cascalho de Cripta"] = {
307947,
},
["Throw Gravel [DNT]"] = {
307948,
344772,
},
["Carregando Lobo"] = {
307949,
},
["Lago da Ilusão"] = {
307957,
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
307968,
},
["[DNT] Credit - Object Broken"] = {
307973,
},
["Throw Shroom [DNT]"] = {
307975,
344774,
},
["Carregando Cinzelo Condimentado"] = {
307976,
},
["Evocar Horror Suturado de Aço"] = {
307979,
},
["Throw Root [DNT]"] = {
307980,
344773,
},
["Carregando Radiluz Radiante"] = {
307981,
},
["Throw Thorn [DNT]"] = {
307982,
344775,
},
["Carregando Arbusto Ardiloso"] = {
307983,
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
["Indumentária: Equipamento de Batalha do Valor"] = {
308006,
},
["Indumentária: Traje de Brumedo"] = {
308007,
},
["Indumentária: Os Elementos"] = {
308008,
},
["Indumentária: Armadura da Arte Sombria"] = {
308009,
},
["Indumentária: Vestimenta do Devoto"] = {
308010,
},
["Indumentária: Armadura da Forja de Luz"] = {
308011,
},
["Indumentária: Paramentos do Magíster"] = {
308012,
},
["Indumentária: Armadura do Espreitador de Feras"] = {
308013,
},
["Indumentária: Traje do Coração Selvagem"] = {
308014,
},
["Anomalia Anímica"] = {
308016,
308041,
},
["[DNT] Encased"] = {
308017,
},
["Carapaça Rompida"] = {
308018,
308028,
},
["Documentos Capturados"] = {
308022,
},
["Localizador de Ressonância"] = {
308023,
},
["Limpar Aura"] = {
308024,
},
["Transbordamento Borbulhante"] = {
308025,
308149,
314735,
314736,
315885,
315886,
315888,
},
["Atiçando as chamas"] = {
308026,
308030,
},
["[DNT] Klaxxi Mind Meld"] = {
308031,
},
["[DNT] Klaxxi Mind Meld Sonic Missile"] = {
308032,
},
["[DNT] Klaxxi Mind Meld Periodic"] = {
308033,
},
["Fragmento de Arconte - Projétil Brilhoso"] = {
308034,
},
["Essência de Vita"] = {
308035,
},
["Reformar Ossos"] = {
308037,
308057,
},
["Cosmetic - Beer Beam Channel (Dredger Formation)"] = {
308045,
},
["Evocar Corl"] = {
308047,
308048,
},
["Carregando Chaleira"] = {
308049,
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
308056,
308058,
},
["Chamar Mestre"] = {
308060,
},
["Spear of Bastion Visual"] = {
308062,
358785,
358789,
},
["Morelita de Ânima"] = {
308067,
},
["Golpe do Mestre"] = {
308068,
308084,
},
["Evocar Hanrax Hug'oth"] = {
308069,
308070,
},
["Espalhando Esporos"] = {
308071,
},
["Revés Agravante"] = {
308073,
},
["Ratrevido, o Trapaceiro"] = {
308078,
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
["Yun da Boa Sorte"] = {
308087,
},
["Obelisco Preto"] = {
308091,
},
["Evento de Onda"] = {
308092,
},
["Inferno Estrondoso"] = {
308095,
308096,
308097,
308098,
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
["Destruir Cogumelos"] = {
308126,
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
308177,
},
["Comerciante de Máscaras - Missão Cumprida"] = {
308180,
},
["Praga Corrompida"] = {
308181,
308265,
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
["15º Aniversário do WoW"] = {
308212,
},
["Ender Visual"] = {
308213,
},
["Balões de Aniversário Vermelhos"] = {
308217,
},
["Balões de Aniversário Azuis"] = {
308218,
},
["Alfinete Pontiagudo"] = {
308219,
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
["Erupção Empesteada"] = {
308266,
308271,
308275,
308305,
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
308277,
325094,
},
["Céu Escurecido"] = {
308278,
308286,
308287,
308288,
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
308285,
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
["Sopro Ionizado"] = {
308335,
308336,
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
["Estouro Carregado"] = {
308352,
313930,
},
["Event - Abom"] = {
308353,
},
["Jorro Crescente"] = {
308358,
319366,
347526,
347527,
350692,
408303,
},
["Servir"] = {
308365,
308370,
},
["Tormento Agonizante"] = {
308366,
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
308369,
311796,
},
["Sair da Rede"] = {
308372,
343937,
},
["Regeneração Aberrante"] = {
308373,
308456,
},
["Flight Conversation"] = {
308374,
},
["Icor Imbuído em Caos"] = {
308377,
310670,
310964,
310968,
317989,
317990,
},
["Redetérea"] = {
308385,
308592,
},
["Quebrar Grilhões"] = {
308386,
308387,
},
["Estouro de Ânima"] = {
308388,
319457,
337210,
339450,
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
["Salto Entrópico"] = {
308401,
308406,
308408,
},
["Banquete Surpreendentemente Palatável"] = {
308402,
308458,
},
["Banquete do Hedonismo Glutônico"] = {
308403,
308462,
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
308432,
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
["Golpe de Fenda"] = {
308448,
308449,
308481,
308484,
308497,
308508,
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
["Explosão Entrópica"] = {
308470,
},
["Brasas da Fornalha"] = {
308471,
308483,
},
["Espalhando..."] = {
308472,
},
["Adicionar Braços de Abominação"] = {
308473,
308477,
},
["Chamas Revigorantes"] = {
308478,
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
308491,
308495,
308498,
312947,
314559,
},
["Sentry In Range [DNT]"] = {
308492,
},
["Mira Travada"] = {
308493,
},
["Sombras Instáveis"] = {
308499,
308502,
308527,
422732,
},
["Impacto Potencializado"] = {
308500,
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
["Kill Credit: Fragment Collected"] = {
308551,
319846,
319847,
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
308594,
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
["Feixe de Água-viva"] = {
308601,
308602,
},
["The Anathema's Fate Kill Credit"] = {
308603,
},
["Bobão"] = {
308604,
},
["A-belhíssimas Trilhas"] = {
308609,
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
315789,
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
316843,
337221,
337383,
337387,
337395,
},
["Crédito de Abate: Executor de N'Zoth"] = {
308628,
},
["Abomination - DPS V1"] = {
308631,
310728,
},
["Abomination - Sniff V1"] = {
308634,
310723,
},
["Abomination - Ride V1"] = {
308635,
},
["Abomination - Tank V1"] = {
308636,
310733,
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
308643,
402744,
},
["Arroto Pungente"] = {
308646,
},
["Raio Magnético Pulsante"] = {
308649,
},
["Visual de Lodo Volátil"] = {
308652,
309724,
},
["Proteger Crango"] = {
308654,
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
346706,
},
["Resquício de Insanidade"] = {
308674,
308675,
308686,
308711,
308784,
308809,
},
["Filamento Magnético Pulsante"] = {
308678,
},
["Escamas de Wrathion"] = {
308679,
308680,
308682,
308797,
},
["Evocar Olho do Caos"] = {
308681,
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
308706,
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
["Ativar Âncora Anímica"] = {
308714,
308740,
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
["Pedra de Regresso do Viajante Eterno"] = {
308742,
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
308791,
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
327000,
327020,
},
["Ocular Foco de Criação"] = {
308800,
},
["[PH] Maldraxxus Covenant Power"] = {
308802,
},
["Golpes Insanos"] = {
308803,
315082,
326999,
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
["Onividente de Ny'alotha"] = {
308814,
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
308817,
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
["Abomination - Visual - Prop - Safe Fall Pack"] = {
308830,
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
["[DNT] Void Rain"] = {
308837,
},
["Abominação - Visual - Objeto - Pássaro da Felicidade"] = {
308839,
},
["Regresso para Tranquillien"] = {
308841,
},
["Na Fase Mental"] = {
308842,
},
["Na Fase Física"] = {
308843,
},
["Acrescentar Afixo de Pedra-chave: Encantadora"] = {
308844,
},
["Emissão Torpe"] = {
308850,
308851,
},
["Abomination - Visual - Prop - Holiday Hat"] = {
308852,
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
["[DNT] Player Has Participated"] = {
308860,
},
["Erupção Instável"] = {
308862,
314386,
359689,
360730,
360734,
360737,
365631,
367108,
367109,
367151,
},
["Chute do Vento Crescente"] = {
308863,
},
["Evocações Pervertidas"] = {
308865,
308866,
308867,
308868,
308869,
308878,
},
["Granada Eletrostática"] = {
308870,
308871,
},
["Essência Fugaz"] = {
308876,
},
["Salva de Setas Pétreas"] = {
308877,
},
["Formando Constructo"] = {
308879,
309651,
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
["Criar Espinhos de Lava"] = {
308894,
308905,
},
["Couro Desolado"] = {
308895,
},
["Pelego Calejado"] = {
308896,
},
["Pelego Calejado Pesado"] = {
308897,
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
462788,
463520,
463522,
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
1227720,
1227722,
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
1271334,
1271445,
1271534,
1271535,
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
["Cria Pilares de Lava"] = {
308906,
},
["Fragmento Estalante"] = {
308907,
},
["Evocar Heirmir"] = {
308909,
308910,
352584,
},
["Toque de Therazane"] = {
308911,
},
["Toque do Senhor do Gelo"] = {
308912,
},
["Arcanismo das Chamas"] = {
308913,
},
["Toque do Arcanismo"] = {
308915,
},
["Devorar Manifestação"] = {
308916,
309315,
309316,
},
["Flores do Vivificador"] = {
308917,
},
["Encouraçado Bate–bate"] = {
308921,
},
["Nau de Batalha Bate–bate"] = {
308922,
},
["Azevinho Selvagem"] = {
308923,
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
308950,
},
["Espasmos de Agonia"] = {
308941,
308947,
},
["[DNT] Well 1"] = {
308942,
},
["Saco de Cobras"] = {
308944,
308946,
},
["Presa Venenosa"] = {
308949,
},
["Impacto Errante"] = {
308953,
308957,
315388,
315400,
315401,
318901,
},
["Precipitação Sangrenta"] = {
308956,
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
["Campo de Projeção Mental"] = {
308973,
},
["Carregando Guarda-sol"] = {
308974,
},
["Tumor Corruptor"] = {
308976,
308980,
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
461553,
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
308998,
309000,
1231047,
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
322515,
329027,
329037,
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
["Onda de Oblívio"] = {
309023,
445457,
445537,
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
["Projéteis Entrópicos"] = {
309035,
309373,
448940,
1228136,
1228142,
1272158,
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
["Caos Sinuoso"] = {
309043,
309044,
},
["Portão da Mente"] = {
309046,
312127,
316463,
316467,
},
["Dádiva do Vivificador"] = {
309047,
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
["Potencialização Estelar"] = {
309118,
},
["Tambores da Ferocidade Mortífera"] = {
309173,
309658,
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
["Cinto Afrouxado"] = {
309222,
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
309296,
309297,
309299,
315149,
315163,
315222,
315224,
315263,
},
["Mel Flor do Mar"] = {
309298,
},
["Erupção Solar"] = {
309305,
309308,
309310,
309311,
},
["Summon: Sybille [DNT]"] = {
309306,
},
["Restaurar a Consciência"] = {
309307,
},
["Cancel Mind Phase"] = {
309309,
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
309322,
317259,
351057,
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
["Aplicando Argila"] = {
309343,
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
["Seta Solar"] = {
309396,
},
["Conforto"] = {
309397,
315060,
1232538,
},
["Emissão Estelar"] = {
309399,
1234569,
1234570,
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
309427,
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
["Dedos Grudentos"] = {
309429,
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
309443,
},
["Porções Opulentas"] = {
309441,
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
["Perscrutador Cego"] = {
309453,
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
["Ken's Test Spell"] = {
309507,
362050,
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
["Leta"] = {
309516,
},
["Clean Up Personal Phase"] = {
309517,
},
["Esvoaceira Ensolarada"] = {
309519,
},
["Ambush 3 [DNT]"] = {
309520,
},
["Lépida Carmesim"] = {
309522,
},
["Técnica: Glifo de Porções Opulentas"] = {
309523,
},
["Coleta nas Terras Sombrias"] = {
309524,
323316,
},
["Força Eterna"] = {
309526,
},
["Velocidade Fortificada"] = {
309528,
},
["Evasão Fortificada"] = {
309530,
},
["Sorver Fortificado"] = {
309531,
},
["Andarilho d'Alma Ágil"] = {
309532,
},
["Fúria da Primogênita"] = {
309533,
309536,
},
["Agilidade Eterna"] = {
309534,
},
["Baluarte Eterno"] = {
309535,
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
309555,
},
["Dreno de Ânima"] = {
309556,
309560,
315698,
315699,
316086,
325421,
335334,
335681,
341331,
341335,
341342,
},
["Pecádia Desbloqueada"] = {
309558,
},
["Contusão Negra"] = {
309563,
},
["[DNT] Placeholder Broadcast"] = {
309564,
},
["Desperto para o Caos"] = {
309569,
312406,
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
["Alma Iluminada"] = {
309608,
},
["Intelecto Eterno"] = {
309609,
},
["Regresso Abrigado"] = {
309610,
323929,
},
["Barganha de Acerto Crítico"] = {
309612,
},
["Barganha de Aceleração"] = {
309613,
},
["Barganha de Maestria"] = {
309614,
},
["Barganha de Versatilidade"] = {
309615,
},
["Doutrina de Acerto Crítico"] = {
309616,
},
["Doutrina de Aceleração"] = {
309617,
},
["Doutrina de Maestria"] = {
309618,
},
["Doutrina de Versatilidade"] = {
309619,
},
["Força Trevosa"] = {
309620,
323932,
324183,
324184,
},
["Graça Eterna"] = {
309621,
324200,
324202,
},
["Vigor Ascendido"] = {
309622,
324224,
324226,
383892,
},
["Revelação Pecaminosa"] = {
309623,
324260,
},
["Paramentos de Véu de Inverno"] = {
309626,
309692,
309693,
309694,
},
["Orientação Celestial"] = {
309627,
324748,
},
["Barra de Elétio Encantada"] = {
309636,
},
["Pelego Calejado Pesado Encantado"] = {
309637,
},
["Seda Desluminada Encantada"] = {
309638,
},
["Estilhaço Sagrado"] = {
309644,
},
["Cristal Eterno"] = {
309645,
},
["Steph Test"] = {
309647,
},
["Polimorfia Maculada"] = {
309648,
312346,
},
["Entrando no Campo de Batalha"] = {
309649,
},
["Seta Ilusória"] = {
309652,
373932,
433029,
},
["Golem de Ânima"] = {
309653,
319865,
},
["Ultraje"] = {
309654,
},
["Encapsulado"] = {
309660,
311222,
},
["Bafo da Forja Potencializado"] = {
309661,
309665,
309671,
},
["Ativar Opção Extra"] = {
309670,
},
["Dádiva das Tempestades"] = {
309673,
309676,
309820,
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
["Tocando Gaita de Foles"] = {
309678,
},
["Psiquê Despedaçada"] = {
309681,
316019,
},
["Mente Iluminada"] = {
309683,
309684,
309685,
309686,
},
["Estouro Psíquico"] = {
309687,
318768,
319013,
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
309704,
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
["Erupção Tumultuosa"] = {
309877,
},
["Dunmira Chocada"] = {
309880,
309881,
},
["Garras de N'Zoth"] = {
309886,
309889,
},
["Megahertz"] = {
309887,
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
341142,
341209,
341262,
348195,
},
["Sentinela Relâmpago"] = {
309938,
309962,
309964,
309966,
},
["[DNT] Kill Credit + Sanctuary"] = {
309950,
},
["Olho de N'Zoth"] = {
309961,
311454,
},
["Porta de Fuga"] = {
309963,
321335,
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
["Cancelar Furtividade"] = {
309972,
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
["Lâmina da Dança das Sombras"] = {
309982,
309986,
309987,
309992,
},
["Engolir Energia"] = {
309985,
309995,
309996,
316336,
},
["Véu de Angústia"] = {
309988,
309990,
312602,
},
["Equipe do Pistônio"] = {
309989,
},
["Light Cannon Test"] = {
309998,
310002,
},
["Corona Caótica"] = {
309999,
310000,
310001,
312077,
312482,
314561,
314636,
314927,
314931,
314933,
314936,
314938,
},
["Máscara Sem-rosto da Ponte Destruída"] = {
310007,
313413,
313435,
314713,
},
["Máscara Sem-rosto da Noite Longa"] = {
310008,
313416,
313437,
314716,
},
["Máscara Sem-rosto da Imaginação Sombria"] = {
310010,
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
310019,
310021,
310022,
},
["Redimensionamento dos Vínculos Carregados"] = {
310020,
},
["Transformação Cintilante"] = {
310026,
310037,
310039,
310041,
329418,
342082,
342830,
},
["Rasante de Módulo"] = {
310029,
},
["Alvorada"] = {
310031,
450304,
450312,
450323,
463434,
463437,
463445,
},
["Batida Furiosa"] = {
310032,
310033,
310103,
310104,
361204,
361208,
361209,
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
["Estouro Tumultuoso"] = {
310042,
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
310073,
311392,
312209,
314372,
315772,
315788,
315834,
315876,
316025,
316027,
316180,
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
313113,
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
["Obtendo Lucro: Mais 200"] = {
310089,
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
310105,
311721,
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
314585,
314621,
},
["Ódio Eterno"] = {
310128,
310130,
310131,
},
["Entrega do Módulo"] = {
310132,
},
["Warmode Shift - Saurfang and Alliance [DNT]"] = {
310133,
},
["Manifestar Loucura"] = {
310134,
310135,
},
["Barra de Energia do Ritual do Caos"] = {
310136,
310137,
},
["Aura do Cão Se Foi"] = {
310139,
},
["Forma da Alma"] = {
310143,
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
344402,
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
441759,
441764,
441765,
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
["Angústia Gradativa"] = {
310184,
313224,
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
["Vistanegra"] = {
310195,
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
["Kill Credit - Codex Looted"] = {
310223,
},
["Flor de Aguafunda"] = {
310226,
310227,
310228,
310230,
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
["Mordida Decadente"] = {
310236,
},
["Espanto de Terror"] = {
310239,
},
["Caçando Inquisidor Sorin"] = {
310240,
},
["Summon Temel: Inquisitor 1 [DNT]"] = {
310241,
},
["Obtendo Lucro: Mais 100"] = {
310242,
},
["Obtendo Lucro: Mais 50"] = {
310243,
},
["Maintain Summon Temel: Inquisitor 1 [DNT]"] = {
310244,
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
["Caçando Inquisidor Predo"] = {
310256,
},
["Maintain Summon Temel: Inquisitor 2 [DNT]"] = {
310257,
},
["Summon Temel: Inquisitor 2 [DNT]"] = {
310258,
},
["Ler Pedra de Pecado do Inquisidor Predo"] = {
310259,
},
["Caçando Inquisidora Otília"] = {
310261,
},
["Maintain Summon Temel: Inquisitor 3 [DNT]"] = {
310262,
},
["Summon Temel: Inquisitor 3 [DNT]"] = {
310263,
},
["Ler Pedra de Pecado da Inquisidora Otília"] = {
310264,
},
["Caçando Inquisidor Traiano"] = {
310266,
},
["Maintain Summon Temel: Inquisitor 4 [DNT]"] = {
310267,
},
["Summon Temel: Inquisitor 4 [DNT]"] = {
310268,
},
["Ler Pedra de Pecado do Inquisidor Traiano"] = {
310269,
},
["Olhar Desconcertante"] = {
310271,
},
["Caçando a Alta-inquisidora Gabi"] = {
310272,
},
["Maintain Summon Temel: Inquisitor 5 [DNT]"] = {
310273,
},
["Summon Temel: Inquisitor 5 [DNT]"] = {
310274,
},
["Ler Pedra de Pecado da Alta-inquisidora Gabi"] = {
310275,
},
["Semente Volátil"] = {
310277,
},
["Caçando a Alta-inquisidora Radu"] = {
310278,
},
["Maintain Summon Temel: Inquisitor 6 [DNT]"] = {
310279,
},
["Summon Temel: Inquisitor 6 [DNT]"] = {
310280,
},
["Ler Pedra de Pecado da Alta-inquisidora Radu"] = {
310281,
},
["Caçando a Alta-inquisidora Magda"] = {
310283,
},
["Maintain Summon Temel: Inquisitor 7 [DNT]"] = {
310284,
},
["Summon Temel: Inquisitor 7 [DNT]"] = {
310285,
},
["Ler Pedra de Pecado da Alta-inquisidora Magda"] = {
310286,
},
["Corrupção Concêntrica"] = {
310289,
310308,
310310,
310418,
310779,
310781,
310786,
310806,
310809,
},
["Caçando o Alto-inquisidor Dacian"] = {
310290,
},
["Maintain Summon Temel: Inquisitor 8 [DNT]"] = {
310291,
},
["Summon Temel: Inquisitor 8 [DNT]"] = {
310292,
},
["Ler Pedra de Pecado do Alto-inquisidor Dacian"] = {
310293,
},
["Caçando o Grão-inquisidor Nico"] = {
310295,
},
["[DNT] Soul Ping"] = {
310296,
},
["Maintain Summon Temel: Inquisitor 9 [DNT]"] = {
310297,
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
["Caçando a Grã-inquisidora Aurica"] = {
310303,
},
["Maintain Summon Temel: Inquisitor 10 [DNT]"] = {
310304,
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
["Conversation - Decipher Lens"] = {
310313,
},
["Conversa - Criar Conexões"] = {
310316,
},
["Transferência de Ameaça de Wekemara"] = {
310317,
},
["Conversa - Ser Notado"] = {
310318,
},
["Olhar do Corruptor"] = {
310319,
310320,
310321,
310334,
310433,
},
["Charco de Corrupção"] = {
310322,
320515,
320516,
},
["Security Bypassed Visual"] = {
310328,
},
["Colisão Entrópica"] = {
310329,
310348,
},
["Olhar Caótico"] = {
310331,
310332,
310333,
310540,
},
["Disfarce de D'yet"] = {
310336,
310338,
310339,
},
["Lotado de Cabeças"] = {
310337,
},
["Gerar Aqir Ácido"] = {
310340,
313441,
},
["Aqir Ácido"] = {
310343,
310346,
310349,
312662,
313420,
316756,
},
["[DNT] Conversation - First Pack RP"] = {
310344,
},
["Resmungos de Insanidade"] = {
310351,
310352,
310358,
310359,
310380,
310381,
},
["Insanidade Libertada"] = {
310361,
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
310402,
310403,
313720,
315194,
1264670,
1264678,
1264755,
},
["Solidificar"] = {
310405,
},
["Pagar Dízimo de Ânima"] = {
310408,
319038,
319059,
348597,
},
["Abominação - Escolher"] = {
310429,
},
["Inversão: Míope"] = {
310450,
},
["Inversão: Não Olhe"] = {
310451,
},
["Armas de Ordem"] = {
310454,
311054,
311075,
311123,
312106,
312951,
314473,
387179,
387181,
387184,
387185,
440345,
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
["Vigília Salvadora"] = {
310479,
},
["Granada Quebra-nozes"] = {
310484,
321269,
321271,
},
["Mina Terrestre Sombria"] = {
310485,
321278,
321283,
321346,
},
["Lançador de Boleadeira e Bombas"] = {
310486,
},
["Botas Redistribuidoras de Embalo"] = {
310490,
322227,
322231,
330914,
},
["Canhão Arrastador Gravimétrico"] = {
310492,
321635,
341717,
},
["P3G4-4LM4"] = {
310493,
330338,
330609,
343987,
},
["Translocador Dimensional"] = {
310495,
321405,
321422,
},
["Eletrossalto"] = {
310496,
321419,
321425,
},
["Retaliador de Dano"] = {
310497,
321473,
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
332979,
332992,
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
321536,
330038,
},
["Mira Reflexiva Infraverde"] = {
310534,
321532,
321535,
329666,
},
["Gerador de Buraco de Minhoca: Terras Sombrias"] = {
310535,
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
310554,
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
310561,
310563,
},
["Resplendor de Azeroth"] = {
310564,
310565,
314819,
316271,
318741,
318744,
318761,
318762,
318763,
318764,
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
["Cosmetic - Ardenweald Druid State [DNT]"] = {
310590,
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
["Andar Tóxico"] = {
310619,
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
["Cancel: Soul Ward [DNT]"] = {
310625,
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
323373,
331997,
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
331688,
},
["Isca de Olho-de-tauren Iridescente"] = {
310664,
331692,
},
["Isca de Lúcio Guelraprata"] = {
310665,
331690,
},
["Isca de Peixe-esqueleto Esburacado"] = {
310666,
331695,
},
["Isca de Piranha Espinhapina"] = {
310667,
331699,
},
["Isca de Thade Elísio"] = {
310668,
331698,
},
["Vara de Pescar Trançada"] = {
310669,
},
["[DNT] Just Right Warning"] = {
310673,
},
["Vara de Pescar dos Corretores - Aura de Isca"] = {
310674,
},
["Pesca de Shadowlands"] = {
310675,
310676,
},
["Espalhar Pó de Fada"] = {
310677,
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
310690,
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
["Summon Abomination - Visual"] = {
310707,
},
["Carry Me Away [DNT]"] = {
310716,
},
["Abomination - Ride V2"] = {
310717,
},
["Abomination - Ride V3"] = {
310718,
},
["Abomination - Ride V4"] = {
310719,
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
["Arrancar Ânima"] = {
310724,
},
["Abomination - Sniff V2"] = {
310725,
},
["Abomination - Sniff V3"] = {
310726,
},
["Abomination - Sniff V4"] = {
310727,
},
["Trapped Soul [DNT]"] = {
310729,
},
["Abomination - DPS V2"] = {
310730,
},
["Abomination - DPS V3"] = {
310731,
},
["Abomination - DPS V4"] = {
310732,
},
["Abomination - Tank V2"] = {
310734,
},
["Abomination - Tank V3"] = {
310735,
},
["Abomination - Tank V4"] = {
310736,
},
["Summon Abomination - Reset"] = {
310742,
},
["Rever Memória"] = {
310743,
315330,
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
["Ampola de Gosma Cáustica"] = {
310763,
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
["Abomination - Visual - Extra - Crown"] = {
310789,
},
["Generic Ride Aura Seat 1 with Flight"] = {
310791,
},
["Abomination - Visual - Extra - Gas"] = {
310802,
},
["Paciência de Andira"] = {
310805,
328074,
},
["Abomination - Visual - Extra - Arrows"] = {
310810,
},
["Abomination - Visual - Prop - Green Doll"] = {
310811,
},
["O Jogo Está em Andamento"] = {
310812,
},
["Você Não Tem Graça!"] = {
310813,
},
["Abomination - Visual - Extra - Bugs"] = {
310815,
},
["Keeping Conversation"] = {
310816,
},
["Resposta Adequada"] = {
310820,
},
["Abominação - Visual - Objeto - Protetor de Crânio"] = {
310824,
},
["Reator de Faísca"] = {
310827,
},
["Abomination - Visual - Extra - Impaled Skull"] = {
310828,
},
["Golpe Desorientador"] = {
310830,
},
["Abomination - Visual - Extra - Papers"] = {
310831,
},
["Adaga Escurecida"] = {
310834,
},
["Armas Carregadas"] = {
310835,
},
["Leque de Facas Sombrias"] = {
310836,
},
["Void Trap Ping"] = {
310837,
},
["Meneio Sombrio"] = {
310838,
},
["Réquiem das Profundezas"] = {
310839,
310840,
},
["Punição Sombria"] = {
310845,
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
["Vestimenta Ritualística Kyriana"] = {
310863,
314669,
},
["Sino Tocado"] = {
310864,
},
["Abomination - Visual - Extra - Collector Dash"] = {
310865,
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
["Manto de Malha Umbrática"] = {
310898,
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
332684,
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
310952,
310954,
311071,
311072,
368465,
368466,
368712,
368714,
382768,
382780,
382783,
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
["Vomitório"] = {
310979,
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
341685,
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
311015,
311016,
},
["Evocar Esquilo Espiritual"] = {
311022,
311024,
328233,
},
["Pancada Medonha"] = {
311023,
314883,
},
["[DNT] Unused"] = {
311026,
321983,
375702,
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
["Impelir à Loucura"] = {
311041,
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
311073,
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
311097,
311098,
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
318223,
319296,
319297,
323538,
324526,
327014,
328601,
336768,
343622,
362383,
364236,
364241,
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
338965,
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
411849,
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
311164,
311165,
311169,
311170,
311171,
},
["Cadeira Ornada"] = {
311174,
311175,
},
["Vislumbre da Infinidade"] = {
311176,
314118,
314125,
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
["Sopro da Morbidez"] = {
311185,
311186,
311187,
311188,
},
["Cosmetic - ChannelCastOmni Breakable (Venthyr - Sinstone + Anima)"] = {
311191,
},
["Poder Elísio"] = {
311193,
357996,
364930,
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
["Centelha da Inspiração"] = {
311214,
311215,
311216,
311217,
},
["Teleporte: Raide de N'Zoth"] = {
311219,
},
["Anel da Purificação"] = {
311224,
311226,
},
["Teleporte: Wrathion"] = {
311227,
},
["Teleporte: Maut"] = {
311228,
},
["Confiscando..."] = {
311229,
},
["Teleporte: Profeta Skitra"] = {
311230,
},
["Orbe-guia"] = {
311231,
},
["Teleporte: Ka'zir e Zek'tix"] = {
311232,
},
["Teleporte: Inquisidora Sombria Zanesh"] = {
311233,
},
["Teleporte: Vexiona"] = {
311234,
},
["Teleporte: Shad'har, o Insaciável"] = {
311235,
},
["Teleporte: Il'gynoth, a Corrupção Reencarnada"] = {
311236,
},
["Teleporte: Ra-den, o Espoliado"] = {
311237,
},
["Teleporte: Drest'agath"] = {
311238,
},
["Teleporte: Carapaça de N'Zoth"] = {
311239,
},
["Teleporte: Mente de N'Zoth"] = {
311240,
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
["Ampola da Autopreservação"] = {
311248,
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
["Certificado de Explorador"] = {
311270,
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
313090,
},
["Peludonna"] = {
311289,
},
["Abominação do Bastião"] = {
311290,
343929,
},
["Totem de Véspera"] = {
311293,
312955,
324386,
324519,
324520,
324522,
324549,
356790,
356791,
375956,
375961,
375962,
375963,
375964,
375973,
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
["Força do Guardião"] = {
311308,
311309,
311310,
311311,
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
["Golpes Finais"] = {
311320,
311321,
},
["Cutelo Amaldiçoado"] = {
311323,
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
311367,
311401,
},
["Alinhamento Paralelo"] = {
311371,
311372,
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
["Kill Credit: Calibrated Mawstone Used"] = {
311381,
},
["Sincronizando..."] = {
311384,
},
["Jogar Pó de Bufália"] = {
311385,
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
["Efluxo"] = {
311394,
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
["Contrato: Os Ascendidos"] = {
311409,
311458,
},
["Contrato: A Caçada Selvagem"] = {
311410,
311459,
},
["Contrato: O Exército Imorredouro"] = {
311411,
311460,
},
["Contrato: Corte dos Ceifadores"] = {
311412,
311457,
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
311649,
311650,
},
["Códice da Mente Plácida"] = {
311424,
324028,
324029,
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
["Baralho de Indomável"] = {
311444,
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
["Runa Vantus: Castelo de Nathria"] = {
311453,
311685,
},
["Cosméticos de Criatura Controlada por Esfoladura da Alma"] = {
311455,
},
["Impacto Estrondoso"] = {
311456,
},
["Édito da Fortitude de Outro Mundo"] = {
311461,
},
["Édito dos Brados de Batalha de Outro Mundo"] = {
311462,
},
["Édito do Intelecto de Outro Mundo"] = {
311463,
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
["Estouro de Sangue Coagulado"] = {
311509,
},
["Evocar Fantasmas"] = {
311511,
311515,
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
["Medo dos Caos"] = {
311550,
311552,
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
311557,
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
["Cutilada Monstruosa"] = {
311574,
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
["Visões Aglutinantes"] = {
311600,
},
["[DNT] Formation Selection"] = {
311601,
311604,
311605,
},
["Kill Credit -Latchpick Looted"] = {
311607,
},
["Kill Credit - Lens Looted"] = {
311608,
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
["Abomination - Visual - Extra - Flies"] = {
311612,
},
["Abomination - Visual - Prop - Pirate Flag"] = {
311613,
},
["Abomination - Visual - Prop - Top Hat"] = {
311614,
},
["Abomination - Visual - Prop - Dash's Pack"] = {
311615,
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
311623,
311624,
311627,
},
["Baralho de Repouso"] = {
311625,
333812,
},
["Criar Baralho de Indomável"] = {
311626,
},
["Criar Baralho de Voracidade"] = {
311628,
},
["Baralho de Putrescência"] = {
311629,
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
311639,
1258174,
1260720,
},
["Kill Credit: All Gorm Burrows Collapsed"] = {
311642,
},
["Regresso para o Repouso de Faol"] = {
311643,
},
["Insígnia dos Rajani"] = {
311646,
},
["Insígnia do Acordo de Uldum"] = {
311647,
},
["Bruma Enxameante"] = {
311648,
311730,
312546,
337043,
},
["Pedra Purificadora"] = {
311651,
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
312833,
},
["Auxílio Dracônico"] = {
311677,
397924,
},
["Pergaminho de Teleporte do Nexus"] = {
311678,
},
["Cultist Boss - Arena Visuals"] = {
311679,
},
["Pergaminho do Acampamento de Tirisfal"] = {
311681,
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
311695,
},
["Instalação da Matriz"] = {
311702,
},
["Pergaminho do Castro das Flechas"] = {
311703,
},
["Pergaminho da Floresta do Crepúsculo"] = {
311704,
311709,
},
["Teleporte para a Angra do Butim"] = {
311705,
},
["Instruindo..."] = {
311710,
},
["Pergaminho da Barreira do Inferno"] = {
311711,
311800,
},
["Pergaminho da Floresta de Elwynn"] = {
311712,
},
["Peste Readaptada"] = {
311713,
},
["Kill Credit - 1st Portal"] = {
311717,
321816,
},
["Tomar a Cidade"] = {
311718,
},
["Escolta Não Concluída"] = {
311719,
},
["Abomination - Visual - Prop - Tea Table"] = {
311720,
},
["Refugo da Peste"] = {
311723,
},
["Comenda de Campo de Batalha"] = {
311724,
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
["Transporte para a Tumba de Uther"] = {
311749,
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
["Despejar Vermes"] = {
311786,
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
["Twigin's Ride Aura"] = {
311795,
},
["Acusadora Deixa a Cripta"] = {
311797,
},
["Pergaminho de Karazhan"] = {
311798,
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
["Agonia Periódica - Verificador de Estado do Mundo"] = {
311828,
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
["FX Test Spell"] = {
311843,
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
311850,
311851,
},
["Evocar Erazmin"] = {
311854,
},
["Equipe de Invasão de Cidade"] = {
311855,
},
["Jarro do Celeiro"] = {
311857,
311858,
},
["Drusa de Joia Versátil"] = {
311859,
},
["Recompensa de Elite Corrompida"] = {
311860,
},
["Jarra de Jade"] = {
311861,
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
311870,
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
1244642,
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
["Transporte para a Clareira da Lua"] = {
311897,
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
["Sapo Marcado pelo Caos"] = {
312029,
},
["Filhotinho Marcado pelo Caos"] = {
312030,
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
312049,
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
["Punição de Fada"] = {
312063,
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
["Abomination - Visual - Extra - Back Hooks"] = {
312081,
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
["Cancel Take City"] = {
312115,
},
["Intercessão"] = {
312123,
391054,
428227,
461622,
1270818,
1270841,
},
["A Barreira Eterna"] = {
312129,
312137,
312138,
312139,
312140,
312141,
312143,
312144,
312145,
312146,
312147,
312148,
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
["Transformação Proibida"] = {
312154,
},
["Ego Despedaçado"] = {
312155,
315664,
315672,
315675,
319015,
},
["Cosmetic - Possessed Fae State"] = {
312156,
320814,
},
["Ashjra'kamas, Mortalha da Determinação"] = {
312157,
312158,
312227,
312231,
312232,
312234,
317428,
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
454716,
454858,
463692,
465542,
467126,
467871,
468404,
472577,
1214497,
1215179,
1224272,
1224292,
1224358,
1228191,
1228269,
1228270,
1228271,
1232339,
1235673,
1237161,
1240307,
1240496,
1240548,
1240752,
1241645,
1246741,
1250070,
1288971,
},
["Camada do E-Vapor"] = {
312169,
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
["Pulsação Sombria"] = {
312174,
312183,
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
["Coração Escurecido"] = {
312186,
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
312202,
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
["Medo Aleatório"] = {
312207,
},
["Tirolesa de Ânima"] = {
312208,
312219,
312247,
312254,
312255,
312256,
325926,
325931,
327505,
327506,
334231,
334241,
334244,
334250,
334313,
334317,
334351,
334354,
334357,
334358,
334362,
334363,
334405,
334420,
334421,
334422,
334423,
335018,
335022,
344448,
344461,
344463,
344493,
346169,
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
["Carcaça de Âmbar"] = {
312243,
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
["Kill Credit - Necropolis Activated"] = {
312309,
},
["Inside Carapace (P2-P3 Center)"] = {
312312,
},
["Passive Zone Aura"] = {
312313,
},
["Control Location - Reset 1"] = {
312314,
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
312321,
312379,
312397,
312420,
312956,
314462,
},
["Coalescer Ânima"] = {
312324,
312608,
312609,
312612,
},
["Portal do Caos de Meta"] = {
312326,
},
["Varado de Fome"] = {
312329,
},
["Teleporte Especular: Casa"] = {
312330,
},
["Resíduo Viscoso"] = {
312332,
359779,
},
["Loucura Profunda"] = {
312333,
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
["Criar Assassinos"] = {
312389,
312391,
316929,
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
["Uivo Devorador de Alma"] = {
312419,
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
["Test Blindness"] = {
312429,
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
386344,
386401,
386402,
386448,
386454,
388067,
388068,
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
["Transformação Malévola"] = {
312455,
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
362052,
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
["Sangue de Ny'alotha"] = {
312485,
},
["Pesadelo Recorrente"] = {
312486,
},
["[DNT] Goliath Transform"] = {
312487,
},
["Como Si Mesmo"] = {
312489,
},
["Pústula Calcinante"] = {
312490,
312541,
312698,
313959,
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
["Peçonha Coberta de Âmbar"] = {
312516,
312517,
},
["N'Zoth"] = {
312521,
316763,
},
["Ping - Nit"] = {
312525,
},
["Ataque Caótico em Linha"] = {
312527,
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
["Cerimônia Blasfema"] = {
312560,
312619,
},
["Peçonha Concentrada"] = {
312568,
312584,
312587,
},
["Escamas de Ânima"] = {
312586,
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
312614,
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
312634,
312635,
312636,
338870,
467046,
467051,
},
["Carregar Autômato"] = {
312639,
},
["Inicia o Ato 1, Xavius"] = {
312641,
},
["Prazer da Violência"] = {
312643,
312647,
},
["Enxame Voraz"] = {
312645,
427028,
443507,
443509,
444301,
1234826,
1234827,
1234833,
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
["Violar Alma"] = {
312666,
},
["Provisões Estígias"] = {
312670,
312671,
312672,
},
["Iniciar Ato 3, Kil'jaeden"] = {
312675,
},
["Nevasca Uivante"] = {
312676,
354198,
354206,
354208,
354212,
354529,
359397,
362494,
362495,
362499,
362893,
362898,
},
["Seta Horripilante"] = {
312680,
},
["Entre Viagens (velho, não usar)"] = {
312689,
},
["Bênção de N'Zoth"] = {
312693,
},
["Ânima Impávida"] = {
312695,
312709,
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
["Cosmetic - Wear Blindfold"] = {
312719,
},
["Reverberações Psíquicas"] = {
312721,
312741,
},
["Réplica de Conhecimento"] = {
312725,
312764,
312768,
312770,
313046,
313921,
313922,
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
["Caos Disforme"] = {
312734,
312793,
312794,
312795,
312796,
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
312749,
314342,
321046,
321052,
321054,
333724,
333751,
333756,
333757,
348559,
},
["Atrair Pesadelo"] = {
312750,
},
["Ninhada de Ha-Li"] = {
312751,
},
["Gargono Esmaga-esperanças"] = {
312753,
},
["Gargono de Batalha Vrednic"] = {
312754,
},
["PH Phalynx"] = {
312756,
},
["PH Epic Phalynx"] = {
312758,
},
["Runicervo Luz Onírica"] = {
312759,
},
["[DNT] Kill Credit: Assist Helene"] = {
312760,
},
["Runicervo Luz Onírica Encantado"] = {
312761,
},
["Caçador de Almas Górjuro"] = {
312762,
},
["Cascadura do Couto Sombrio"] = {
312763,
},
["Dançarino do Sol"] = {
312765,
},
["Cascocaso Veloz"] = {
312767,
},
["Presença Simbiótica"] = {
312771,
312773,
312774,
312775,
312915,
313917,
313918,
313919,
313920,
319943,
},
["Predador Dourado"] = {
312772,
342334,
},
["Animácaro Trinador"] = {
312776,
},
["Terrorasa Pontargêntea"] = {
312777,
},
["Histeria Coletiva"] = {
312778,
},
["[DNT] Ring Bell Large"] = {
312780,
},
["Cancelar Fingir de Morto"] = {
312781,
448490,
},
["Convergência"] = {
312782,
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
312808,
312809,
312818,
336398,
377628,
377634,
401152,
},
["Desconexão de Tirna Vaal"] = {
312812,
},
["Sacrifício Abnegado"] = {
312813,
},
["Correspondência Aérea"] = {
312817,
},
["[DNT] Eject"] = {
312823,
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
312851,
312852,
312853,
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
["Chamas Cataclísmicas"] = {
312866,
312873,
313789,
},
["Chamas da Insanidade"] = {
312867,
313793,
319353,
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
312902,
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
["Vehicle Aura [DNT]"] = {
312944,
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
325013,
},
["Reprimenda Ecoante"] = {
312954,
323547,
323558,
323559,
323560,
354835,
354838,
375912,
375913,
375914,
375915,
375916,
385616,
394136,
394138,
394140,
440333,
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
312971,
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
["Poder do Sol"] = {
312973,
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
["Carregando Tomos Proibidos"] = {
312993,
},
["[DNT] Add Covenant Ability"] = {
312994,
},
["Interact Forbidden Books [DNT]"] = {
312995,
},
["Potencializado por Pesadelo"] = {
312996,
},
["Soltar Tomos Proibidos"] = {
312997,
},
["Pesadelo Instável"] = {
313002,
313003,
313077,
313109,
313133,
316035,
},
["Ping Self - At Library [DNT]"] = {
313005,
},
["[DNT] Grant Covenant Ability"] = {
313006,
},
["Crisálida Chocada Colocada"] = {
313013,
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
["Explosão Solar"] = {
313021,
},
["Evocar Orbe Solar"] = {
313023,
313028,
},
["Mostrar os Dentes"] = {
313026,
358726,
},
["Cuspir Ânima"] = {
313031,
},
["Deteriorando"] = {
313032,
313038,
},
["Desaparecimento do Portal do Caos"] = {
313034,
412726,
},
["Testemunho Obtido"] = {
313043,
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
331311,
331325,
},
["Aura - Interromper Terra/Nado"] = {
313057,
},
["Isca de Ânima"] = {
313058,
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
["Retribuição do Sol"] = {
313081,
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
["Tormento no Pote"] = {
313087,
},
["Agonia Libertada"] = {
313088,
},
["Explosão de Agonia"] = {
313089,
},
["Carregando Espinho"] = {
313098,
},
["[DNT] Periodic Ping Self"] = {
313099,
313100,
},
["Ampola de Cura"] = {
313110,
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
["Abomination - Visual - Extra - Maps"] = {
313127,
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
313146,
},
["Golpe Cacofônico"] = {
313143,
313144,
313145,
},
["\"Sempre Dá para Melhorar\" - Conversa de Chegada"] = {
313147,
},
["Garra de Obsidiana"] = {
313148,
313162,
313194,
318476,
},
["Raios de Cura"] = {
313151,
313152,
313153,
313154,
},
["Concha Abissal Lampejante"] = {
313157,
313158,
},
["Custo de Energia de Ataque do Tanque"] = {
313159,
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
313168,
313171,
313188,
},
["Núcleo Endurecido"] = {
313175,
},
["Suscitar Dúvida"] = {
313177,
329435,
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
["Sinapses Resilientes"] = {
313195,
318193,
},
["Cancelar Todas as Auras de Emboscada da Gorja"] = {
313196,
},
["Orbe de Exânimus"] = {
313197,
313202,
313205,
},
["Surto Histérico"] = {
313199,
},
["Ilusão Intangível"] = {
313208,
},
["Imagens Jorrantes"] = {
313210,
313215,
},
["Masoquista"] = {
313211,
313212,
},
["Superconfiante"] = {
313216,
313217,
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
["Ferida Apodrecida"] = {
313227,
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
["Último Agarrão"] = {
313246,
313272,
},
["Imaginação Sombria"] = {
313247,
315971,
315975,
315976,
315979,
},
["Loucura Sorrateira"] = {
313250,
313253,
314413,
314414,
},
["Ride to Covenant Hall [DNT]"] = {
313256,
},
["Instalação do Torso"] = {
313257,
},
["Toque da Tumba"] = {
313259,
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
["Dor do Passado"] = {
313277,
313278,
},
["Caos Arremessado"] = {
313281,
313282,
},
["Carga Plantada"] = {
313289,
329601,
329602,
},
["Ponte Queimada"] = {
313292,
313294,
313303,
},
["Evocar Christy"] = {
313295,
313357,
},
["Chamas da Gorja"] = {
313296,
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
["Coisa do Além"] = {
313301,
313321,
313333,
373277,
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
313338,
352116,
352117,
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
["Míssil Goblínico"] = {
313337,
313339,
313342,
313355,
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
["Teste de Calor X-tremo"] = {
313372,
313393,
313394,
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
["Encarar a Verdade"] = {
313377,
313379,
},
["Fazer Juramento"] = {
313378,
},
["Pergaminho Sobrenatural - Aura de Aparecimento"] = {
313390,
},
["Vita Sem Destino"] = {
313395,
315972,
},
["Teste de X-Plosivos"] = {
313396,
313401,
},
["Tisana Purificadora"] = {
313397,
},
["Caos Sem Destino"] = {
313398,
315974,
},
["Pesadelo Sem Destino"] = {
313399,
},
["Recompensa do Duelista Corrompido"] = {
313412,
},
["Reator AQUI"] = {
313422,
},
["Raio Exanímico"] = {
313423,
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
["Verdades Ignoradas"] = {
313429,
313431,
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
["Exaustão da Ânima"] = {
313439,
335158,
335159,
335160,
335161,
344421,
344422,
},
["Escudo Indomável"] = {
313440,
315090,
335574,
},
["Evocar Corruptor Cutilável"] = {
313442,
},
["Realidade"] = {
313443,
},
["Summon Acidic Aqir Cosmetics"] = {
313444,
},
["Incursão de Ny'alotha"] = {
313445,
},
["Setting Stage [DNT]"] = {
313447,
},
["Verdade Descoberta"] = {
313448,
},
["Peso do Mundo"] = {
313449,
},
["Especial Sem Pavio"] = {
313450,
313451,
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
["Explosão sem Pavio"] = {
313462,
},
["Drone de Mina Terrestre Goblínica"] = {
313467,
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
317426,
},
["Cassetete Goblínico"] = {
313476,
},
["Cancel: Sargeras Costume [ DNT]"] = {
313479,
},
["Toque do Sino"] = {
313480,
},
["[DNT] Parachute Delay"] = {
313481,
400498,
},
["Relúzia"] = {
313483,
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
["Incerteza Crescente"] = {
313498,
313499,
},
["Campo Eletrocutor"] = {
313500,
},
["[DNT] Stoneshaper Ritual"] = {
313501,
},
["Whisper Test (DNT)"] = {
313502,
},
["Carrilhão da Celeridade"] = {
313506,
},
["Orbe Carregado"] = {
313507,
313508,
313509,
384651,
},
["Pre-Finale Conversation"] = {
313511,
},
["Correntes do Arrependimento"] = {
313512,
},
["[DNT] Break"] = {
313513,
315689,
},
["Correntes da Solidão"] = {
313518,
},
["Salto Anímico"] = {
313524,
313539,
},
["Disparo Rastreador"] = {
313526,
313527,
313528,
317173,
317176,
317387,
},
["Mesmerizador"] = {
313532,
313534,
313542,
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
["Voo do Dragão - Cobertura"] = {
313568,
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
["Bomba de Ânima Acionada por Morte"] = {
313576,
313578,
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
["Transformação em Ogro"] = {
313583,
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
["Ogre Transformation (DNT)"] = {
313598,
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
["Salva de Setas de Âmbar"] = {
313632,
313936,
314321,
},
["Chafariz de Âmbar"] = {
313634,
313637,
313638,
},
["[DNT] Revendreth Anima Beam"] = {
313635,
328512,
},
["Retalhador de Psiquê"] = {
313640,
313663,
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
["Nova Entorpecente"] = {
313652,
},
["[DNT] Summon Brutal LT"] = {
313653,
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
313665,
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
["Eco Entrópico"] = {
313688,
313689,
313692,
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
["Energia Entrópica"] = {
313696,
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
["Espalhar Pó de Alinto"] = {
313712,
},
["Luta com \"Anduin\""] = {
313713,
},
["Summon: Anduin [ DNT]"] = {
313714,
},
["Um Nobre Corcel"] = {
313715,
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
["Barra de Energia da Mente Coletiva"] = {
313726,
},
["One Time Alliance Faction Swap Cleanup"] = {
313727,
},
["Gerenciamento de Energia da Mente Coletiva"] = {
313732,
},
["Abomination - Visual"] = {
313735,
},
["Devastação Abissal"] = {
313737,
313738,
313739,
313740,
313741,
313742,
313743,
},
["[DNT] Dummy"] = {
313745,
398407,
413932,
463475,
464205,
464522,
464574,
464576,
464577,
464910,
474677,
1222217,
1223547,
1223548,
1223580,
1233919,
1241049,
1242839,
1245847,
1256678,
1256799,
1264031,
},
["Destruição Abissal"] = {
313748,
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
["[DNT] Credit - Rare Kill"] = {
313776,
313785,
},
["[DNT] Credit - Elite Kill"] = {
313777,
},
["Punhos do Delírio"] = {
313784,
313786,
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
["Cutilada Ceifadora"] = {
313798,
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
["Entrar na Fenda"] = {
313923,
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
313931,
315801,
324587,
473467,
},
["Liberar Âmbar"] = {
313932,
},
["Escudo Grudento"] = {
313934,
},
["Void Priest Visuals"] = {
313937,
},
["Esmagamento"] = {
313938,
317175,
},
["Barragem Incendiária"] = {
313939,
},
["Cajado Necrótico"] = {
313943,
313944,
},
["Frenesi Psiônico"] = {
313945,
},
["Manifesto da Loucura: Capítulo Um"] = {
313948,
},
["Portal de Ny'alotha"] = {
313949,
315071,
315080,
315214,
323391,
326057,
},
["Ferida Ceifadora"] = {
313951,
},
["Totem do Chefe Ancestral"] = {
313952,
},
["Zangão Instável"] = {
313953,
313956,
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
315895,
315901,
315902,
315964,
317819,
317827,
317855,
317856,
317858,
317998,
318003,
318005,
318568,
319268,
319271,
320347,
320612,
},
["Maldição do Caos"] = {
313977,
},
["[DNT] Summon Cursed LT"] = {
313979,
},
["Talho Devastador"] = {
313980,
},
["[DNT] Summon Entropic LT"] = {
313981,
},
["[DNT] Summon Defiled LT"] = {
313982,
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
["Colocando Pedra da Gorja"] = {
314004,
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
332253,
333584,
339469,
346490,
392250,
392254,
399312,
409907,
409908,
416111,
455471,
469376,
1231833,
1244330,
1244510,
1245248,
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
["Mascarado"] = {
314025,
},
["[DNT] Completion Effect"] = {
314027,
},
["Abomination - Starter"] = {
314031,
},
["Nariz da Sorte"] = {
314037,
},
["Manifesto da Loucura: Capítulo Dois"] = {
314040,
},
["Manifesto da Loucura"] = {
314042,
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
403036,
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
314070,
314071,
314073,
},
["Orbe Coagulado"] = {
314074,
},
["Transferência de Ânima"] = {
314076,
324418,
},
["Empestear a Terra"] = {
314078,
314082,
314088,
},
["Estilhaçar Filactério"] = {
314080,
},
["Bandeira de Desmonte"] = {
314081,
314155,
},
["Chute da Noite sem Luar"] = {
314083,
},
["Conhecimento de Nomes"] = {
314084,
314086,
},
["Dark Ritualist Death Cosmetic"] = {
314085,
},
["Enriquecido"] = {
314087,
},
["Sino da Recordação"] = {
314089,
315988,
315989,
315990,
},
["Peças Úteis"] = {
314090,
314091,
314093,
314096,
},
["Terra Pestilenta"] = {
314092,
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
314111,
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
["Enzimas de Ação Lenta"] = {
314117,
},
["Orbes de Insanidade"] = {
314119,
314122,
314133,
314138,
},
["Enzimas de Ação Rápida"] = {
314121,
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
["Consumir Pensamentos"] = {
314135,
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
["Ritual Necrótico"] = {
314144,
316979,
319131,
325406,
325408,
326249,
360295,
360333,
360591,
360625,
364949,
366847,
},
["\"Try Not to Explode\" - Full Conversation"] = {
314145,
},
["Propósito da Pedra da Gorja Descoberto"] = {
314146,
314362,
321824,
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
314156,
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
314360,
315150,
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
["\"Tente Não Explodir\" Abandonada"] = {
314178,
},
["Açoite do Pecado"] = {
314182,
332860,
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
["[DNT] Hold Mawstone"] = {
314210,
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
335546,
},
["Pacto dos Espreita-almas"] = {
314247,
356262,
356263,
364739,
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
335752,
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
314590,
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
356254,
356255,
356641,
360953,
364937,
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
417569,
417577,
417582,
417590,
1250010,
1250992,
1251023,
1251024,
1253765,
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
445052,
445053,
445054,
449598,
449610,
457281,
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
314340,
330592,
330608,
330614,
},
["Gravitas"] = {
314341,
},
["Anima Destruction - With Explosion [DNT]"] = {
314343,
},
["Glóbulo Torpe"] = {
314346,
314348,
},
["Engasgo Nóxio"] = {
314347,
},
["Construção de Espírito"] = {
314350,
314351,
},
["Iniciar Eventos da Pedra da Gorja"] = {
314352,
},
["Iniciar Aplicações da Pedra da Gorja"] = {
314353,
},
["Cancelar todas as Mecânicas de \"Tente Não Explodir\""] = {
314354,
},
["Quebrar Conexão"] = {
314355,
},
["Reproduzir RTC: [PPV] Vinheta da Paragona da Pureza"] = {
314358,
},
["Proteção da Avareza"] = {
314359,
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
["Visgo Entrópico"] = {
314374,
314375,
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
["Corrupção Torpe"] = {
314387,
314392,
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
314395,
314398,
314403,
351626,
351629,
351630,
},
["Exércitos de N'Zoth"] = {
314397,
},
["Sangue Irruptivo"] = {
314400,
},
["[DNT] Summon Malicious Growth"] = {
314402,
},
["Mortalha de Fumaça Removida"] = {
314404,
},
["Pestilência Debilitante"] = {
314406,
},
["Cancelar Auras da Cena"] = {
314407,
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
314411,
322816,
322817,
},
["Iniciar Ato 6, N'Zoth"] = {
314412,
},
["N'Zoth Ongoing [DNT]"] = {
314415,
},
["Ruptura Volátil"] = {
314426,
314463,
314467,
},
["Aumento de Tartaruga"] = {
314427,
},
["Redução de Tartaruga"] = {
314428,
},
["Sangue Duradouro"] = {
314430,
},
["Fonte Sanguínea"] = {
314433,
314443,
314449,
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
["Borrifo Carmesim"] = {
314452,
314457,
1318731,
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
["Orientação de Draka"] = {
314465,
314641,
},
["[INTERNAL, DNT] Encounter Cleanup"] = {
314468,
},
["Terror Cascateante"] = {
314477,
314478,
314483,
},
["Golpe de Ânima"] = {
314479,
319617,
323161,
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
["Osso Gostoso"] = {
314497,
},
["8.3 N'Zoth Threats - World Boss - Bonus Roll Prompt - Mogu"] = {
314500,
314501,
},
["Quebra de Maldição"] = {
314502,
},
["Inspiração Maliciosa"] = {
314503,
314504,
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
314517,
315344,
320685,
},
["Pancada de Negação"] = {
314518,
},
["Enter Dungeon (DNT)"] = {
314521,
},
["N'Zoth Defeated [DNT]"] = {
314523,
},
["Tasty Bone Location Ping location"] = {
314525,
},
["Pensamentos Invasivos"] = {
314526,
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
["Fenda do Gladiador"] = {
314572,
314576,
},
["Vulnerabilidade ao Caos"] = {
314573,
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
["Salva Corruptiva"] = {
314604,
},
["Enfurecer Libélume"] = {
314605,
},
["Corrupção Cumulativa"] = {
314608,
},
["Convicção de Kael'thas"] = {
314613,
314637,
},
["Medo do Caos"] = {
314614,
},
["[DNT] All Phases"] = {
314615,
},
["Morte das Trevas"] = {
314616,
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
314631,
},
["Definir Vida (Aleatória 1%-5%)"] = {
314629,
},
["Bola CJ"] = {
314633,
},
["Ira do Sol"] = {
314635,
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
314680,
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
314671,
314678,
314679,
},
["[DNT] Credit - 10% Defended"] = {
314674,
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
314689,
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
["Lança Abissal"] = {
314696,
1267207,
1268598,
1268646,
1268647,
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
["Teleport Cosmetic"] = {
314699,
315460,
},
["[DNT] Kyrian FX 01"] = {
314700,
},
["Rebento do Caos"] = {
314703,
},
["[DNT] Kyrian FX 02"] = {
314704,
},
["Teleporte de Zanesh"] = {
314707,
},
["Luz do Sol Concentrada"] = {
314709,
314711,
314718,
314719,
},
["Aumento de Quantidade de Frutas"] = {
314710,
},
["Sino de Vento Harmonioso"] = {
314737,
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
["Cosmetic - Drust Spectral Form"] = {
314761,
},
["Cuspir Baú"] = {
314762,
},
["Fome Descontrolada"] = {
314764,
},
["Bomba de Fada"] = {
314765,
314766,
335706,
335707,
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
314791,
325130,
337435,
382440,
382445,
440344,
},
["Espelhos do Tormento"] = {
314793,
337048,
345417,
345977,
347436,
},
["Aura de Vitória"] = {
314795,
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
["Borrifo Viscoso"] = {
314812,
314813,
},
["Arco do Abalo Anímico"] = {
314814,
314815,
},
["Flecha do Abalo Anímico"] = {
314817,
},
["[DNT] Red Anima State"] = {
314818,
},
["Tentáculo Glutão"] = {
314820,
314824,
},
["Ping Lady Dana'triss [DNT]"] = {
314822,
},
["Rajada de Poder"] = {
314823,
},
["Ignimpacto Vingativo"] = {
314825,
317643,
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
["Dádiva do Corruptor"] = {
314843,
},
["Arco Estilhaçalma"] = {
314845,
314848,
},
["Absolvição Anímica"] = {
314849,
},
["Trevas em Expansão"] = {
314850,
314851,
},
["Colisão-relâmpago de Sombras"] = {
314853,
314854,
314855,
},
["Presas Manchadas de Caos"] = {
314861,
314862,
},
["Protoplasma Escurecido"] = {
314863,
},
["Sabá das Sombras"] = {
314867,
322105,
},
["Grito do Abismo"] = {
314868,
},
["Torrente Venenosa"] = {
314872,
314876,
},
["Portal para Loucura"] = {
314875,
314877,
314879,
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
["Sondar Mente"] = {
314889,
314891,
314892,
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
314926,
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
314956,
314958,
},
["Forma de Águia"] = {
314921,
},
["Drenar Núcleo de Ânima"] = {
314923,
314924,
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
["Estouro Reluzente"] = {
314935,
},
["Sintonizando Coração"] = {
314940,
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
["Eco das Eras"] = {
314988,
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
315000,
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
["Serpente das Nuvens Ebúrnea"] = {
315014,
},
["Missile: Expelled Anima (Kael'thas Visions) [DNT]"] = {
315015,
},
["Crisálida da Sonhadora Fixada"] = {
315016,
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
["Caos Profundo"] = {
315039,
315041,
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
["Forma da Visão"] = {
315052,
315053,
315110,
456478,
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
315084,
389694,
395001,
},
["Sombras Sinistras"] = {
315085,
},
["Sobrepor Ataque Automático do Necromante"] = {
315086,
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
["[DNT]Clear Dialogue And Flag Quests"] = {
315105,
},
["Pega"] = {
315107,
342952,
342955,
},
["Evocar Fogo-fátuo de Ânima"] = {
315109,
},
["Lembrança"] = {
315116,
340425,
340429,
434318,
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
["Grrloc Gigantesco"] = {
315132,
1305612,
},
["Entrar nas Visões"] = {
315136,
},
["O Tarratrom Está Próximo"] = {
315137,
},
["Transformação Inicial de Wrathion"] = {
315140,
320348,
},
["Desativar Dorna da Peste"] = {
315141,
},
["Remover Transformação de Wrathion"] = {
315142,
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
315152,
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
315161,
315169,
315270,
},
["Entrar no Fim do Sonho"] = {
315155,
315223,
337455,
},
["Defesas da Biblioteca"] = {
315156,
315157,
315158,
315164,
315166,
},
["Deixar o Fim do Sonho"] = {
315160,
337450,
},
["[DNT] Convo - Pre-Attack"] = {
315162,
},
["Construção do Espelho"] = {
315165,
},
["Abomination - Visual - Prop - Weapon Pack"] = {
315177,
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
315197,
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
["Muar"] = {
315221,
},
["Anubisath Marcado pelo Caos"] = {
315225,
},
["Crescimento Ósseo"] = {
315226,
315234,
315245,
315435,
315436,
320428,
320429,
320430,
320431,
},
["Cria de Colmeia Aqir"] = {
315229,
},
["Glimmerflies"] = {
315230,
},
["Ra'kim"] = {
315231,
},
["Cosmetic - Obelisk"] = {
315232,
},
["Hino da Pureza"] = {
315233,
338911,
},
["Chamado do Profundo"] = {
315243,
315244,
315246,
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
["Conhecimento Sobrenatural"] = {
315267,
315272,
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
["Toque de Insanidade"] = {
315276,
315278,
315279,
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
["Glub"] = {
315285,
},
["Acrescentar Afixo de Pedra-chave: Desperta"] = {
315287,
},
["Varinha de Queimadura de Frio"] = {
315288,
315289,
315293,
337194,
},
["C'Thufro"] = {
315290,
},
["Cor da Barra de Energia"] = {
315294,
348742,
},
["Lebre Marcada pelo Caos"] = {
315297,
},
["Gato Marcado pelo Caos"] = {
315298,
},
["Cardiocrosta Gélida"] = {
315300,
315312,
315313,
},
["Rato Marcado pelo Caos"] = {
315301,
},
["Anômalus"] = {
315302,
},
["Besouro Marcado pelo Caos"] = {
315303,
},
["Acender Espreitadores"] = {
315307,
},
["Espreitadores de Obscurecimento"] = {
315308,
},
["Bridão Espectral"] = {
315314,
315315,
},
["Espinhos Subterrâneos"] = {
315316,
},
["Introdução do Lorde dos Dízimos"] = {
315318,
},
["Aveia Espectral"] = {
315319,
347978,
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
["Ak'on Cheggo"] = {
315339,
},
["No Meio da Testa"] = {
315341,
},
["Início do Apanhador de Sonhos A"] = {
315343,
},
["Ataque ao Templo"] = {
315345,
},
["[DNT] Sand Pile"] = {
315346,
},
["Litonatos - Limpar"] = {
315347,
},
["Ping Ysera"] = {
315348,
335999,
},
["Ysera Morta"] = {
315351,
315500,
},
["Tentáculo Corrompido"] = {
315353,
},
["Baforrível"] = {
315355,
},
["Alterador de Montaria"] = {
315356,
315357,
},
["Escavador Aqir"] = {
315360,
},
["Observação do Larião"] = {
315361,
},
["Malevolência do Gladiador"] = {
315362,
315364,
315391,
315392,
316008,
},
["Camelo Pigmeu"] = {
315363,
},
["Garras da Condessa"] = {
315365,
},
["Vigia da Duna Amaldiçoado"] = {
315367,
},
["Caravana"] = {
315368,
},
["Explosão Sagrada"] = {
315369,
},
["Tocaieiro Perverso"] = {
315370,
},
["Defensor de Jade"] = {
315371,
},
["Pintinho Pena ao Vento"] = {
315372,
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
315393,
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
328684,
329391,
334256,
350074,
351938,
352908,
355554,
},
["Fim do Apanhador de Sonhos"] = {
315397,
},
["Dreamcatcher A Credit"] = {
315398,
},
["Tomo do Transporte"] = {
315399,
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
315422,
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
["Serpente-guerreira Rajani"] = {
315427,
},
["Feitiço de Transporte"] = {
315430,
317839,
318015,
320466,
320754,
326613,
327061,
328607,
328614,
328636,
328637,
334622,
334624,
341485,
359056,
},
["Tomo da Iguarias Inefáveis"] = {
315434,
316389,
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
315442,
324128,
324164,
324165,
337430,
341340,
},
["Membro da Abominação"] = {
315443,
323710,
323798,
323950,
335486,
335933,
340735,
383312,
383315,
431048,
440346,
1263566,
1263568,
1263569,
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
["Seta Valente"] = {
315454,
342168,
348019,
},
["Colocar Montaria nas Barras"] = {
315462,
315488,
315489,
},
["Cosmetic Hang Upside Down"] = {
315463,
},
["Gerar Faca"] = {
315467,
315602,
},
["[DNT] Bell Cosmetic 1"] = {
315469,
},
["Knife Cosmetic"] = {
315470,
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
318359,
390416,
390417,
391251,
391257,
408639,
408640,
408839,
408851,
410676,
411400,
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
["Armadilha Óssea"] = {
315511,
339440,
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
315529,
315530,
315531,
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
315544,
315545,
315546,
320257,
},
["[DNT] Emissary Tracker: Mantid"] = {
315547,
315548,
},
["Versátil"] = {
315549,
315552,
315553,
320259,
},
["[DNT] Emissary Tracker: Mogu"] = {
315550,
315551,
},
["Grave"] = {
315554,
315557,
315558,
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
["Ativar Âncora"] = {
315562,
315893,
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
315574,
318239,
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
315586,
315787,
316522,
},
["Canalizador"] = {
315590,
315591,
315592,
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
["Lágrima de Azeroth"] = {
315613,
315629,
},
["Alvim está Próximo"] = {
315614,
},
["Bunny Shouter [DNT]"] = {
315615,
},
["Joias Voldunai Adornadas"] = {
315616,
},
["[DNT] Cancel Alwin Aura"] = {
315619,
},
["Cenoura com Temperos Exóticos"] = {
315623,
},
["Mente Agrilhoada"] = {
315624,
},
["Cobre de Guerra de Proudmore"] = {
315627,
},
["Tomo da Voz da Maré"] = {
315628,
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
["Insígnia de Soldado Morto"] = {
315638,
315649,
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
["Estatueta de Jani"] = {
315663,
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
315862,
},
["Cancelar Conduíte Anímico"] = {
315676,
},
["Favor de N'Zoth"] = {
315678,
315679,
},
["Emeni"] = {
315680,
325188,
},
["Morros Verdejantes de Esganavinha"] = {
315682,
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
["Ressequenciamento"] = {
315695,
},
["Vá com Cuidado"] = {
315700,
315702,
315709,
},
["Summon Gargoyle [DNT]"] = {
315701,
},
["Desprezo"] = {
315710,
315715,
315718,
355236,
355238,
355240,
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
441245,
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
["Caos Carregado"] = {
315736,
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
334660,
},
["Agonia Periódica - Atualizador de Estado do Mundo"] = {
315754,
},
["Autoridade Concedida"] = {
315755,
},
["Transmutar Cristal"] = {
315756,
},
["Mordida de Canaz-sombra"] = {
315757,
},
["Mortalha do Caos"] = {
315763,
315774,
1227516,
},
["Transmutar Pedra"] = {
315764,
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
1287579,
},
["Initial Rp Credit [DNT]"] = {
315792,
},
["Delos"] = {
315794,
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
["Hálito Picante"] = {
315819,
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
["Rompendo Selo"] = {
315838,
315844,
315846,
},
["Geração de Visgo"] = {
315839,
},
["Poção Morosa"] = {
315845,
316100,
},
["Draco dos Quatro Ventos"] = {
315847,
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
315856,
343914,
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
["Relíquia Sagrada"] = {
315879,
317829,
1245872,
},
["Alma Emeni Escolhida"] = {
315883,
},
["Vazio do Silêncio"] = {
315887,
315890,
315892,
},
["Cancel Shift Phase [DNT]"] = {
315896,
331352,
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
["Cicatriz Preta"] = {
315954,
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
315963,
333215,
},
["[DNT] Condemn Soul"] = {
315977,
},
["[DNT] Relinquish Soul"] = {
315981,
},
["Neurônio Corrompido"] = {
315982,
318896,
},
["[DNT] Create Loot"] = {
315986,
},
["Papa-carta"] = {
315987,
},
["Olhar Malevolente"] = {
315991,
316020,
},
["Coragem Resoluta"] = {
315993,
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
["Geleia Real"] = {
316026,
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
["Movimento de Emeni"] = {
316033,
},
["Evocar Comida"] = {
316038,
},
["Ordenar que Comida Monte"] = {
316039,
},
["Borrifo Coagulado"] = {
316040,
},
["Evocar Espírito Fragmentado"] = {
316041,
},
["Enter Garden credit [DNT]"] = {
316048,
},
["Definir Mapa de Pedra-chave: Operação: Gnomecan - Ferro-velho"] = {
316052,
},
["Definir Mapa de Pedra-chave: Operação: Gnomecan - Oficina"] = {
316053,
},
["Gargoyle - Mount Anim Replacements"] = {
316055,
},
["Puxar Corrente da Ponte Levadiça"] = {
316058,
},
["Solo Irruptivo"] = {
316061,
316069,
316070,
316071,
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
319208,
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
323962,
324021,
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
341681,
341683,
341711,
350503,
350597,
365268,
},
["Recomposição dos Aqir"] = {
316097,
},
["[DNT] Enter Phase First Time Cooldown Aura"] = {
316098,
},
["Torpicada"] = {
316102,
316103,
316105,
316106,
},
["Arrebatamento Maléfico"] = {
316107,
324536,
324540,
324557,
417875,
418015,
1253939,
1254057,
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
["Espinhos de Aqir"] = {
316181,
},
["Start Event [DNT]"] = {
316190,
356074,
356376,
375060,
391908,
407587,
},
["Batida Atroz"] = {
316192,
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
["Onda de Terror"] = {
316211,
1264693,
},
["Cuspir Sujeira"] = {
316212,
316213,
316214,
},
["Mirada de Viséctus"] = {
316221,
331824,
337568,
},
["Borrifo Tóxico"] = {
316222,
396367,
421904,
421908,
421915,
421916,
1294934,
1294958,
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
["Dança do Esqueleto"] = {
316245,
},
["Litopele Inferior"] = {
316250,
},
["Cancelar Sombra Sinistra"] = {
316251,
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
["Espoliador do Deserto"] = {
316275,
},
["Celesterror Errante"] = {
316276,
},
["Placeholder Event Announce: Dest [DNT]"] = {
316280,
},
["Infestação"] = {
316285,
336782,
336783,
336788,
433740,
1290652,
1294443,
},
["Conhecimento Retalhador"] = {
316287,
},
["Test [DNT]"] = {
316288,
332441,
341806,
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
["Pendurar Mordiscante Suculento"] = {
316317,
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
["Zangão Malevolente"] = {
316337,
},
["Focinheira da Forjetérea"] = {
316338,
},
["Zangão Farpassombra"] = {
316339,
},
["Enxameador Malévolo"] = {
316340,
},
["Velocidade do Casco"] = {
316341,
325938,
334829,
354268,
},
["Parasita Contorcido"] = {
316343,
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
["Reflexão Astral"] = {
316367,
},
["Domínio das Sombras"] = {
316368,
362152,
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
["Reflexão da Chama Sombria"] = {
316386,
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
["O Olhar do Mestre"] = {
316397,
317941,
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
1281731,
1290647,
1293882,
1296129,
},
["Teleporte para Corte"] = {
316475,
},
["Defense Repaired Credit"] = {
316476,
},
["Fluxo Caótico"] = {
316477,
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
336794,
},
["Peçonha de Fura-coração"] = {
316483,
316496,
316506,
316513,
316521,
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
316501,
316512,
316516,
},
["Casco-veloz Esquivo"] = {
316493,
},
["Investida Trovejante"] = {
316499,
316503,
316508,
},
["Consumido por N'Zoth"] = {
316526,
},
["Velocidade dos Quatro Ventos"] = {
316530,
},
["Transformação Aterradora"] = {
316532,
316581,
316603,
},
["Baba Cáustica"] = {
316533,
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
316615,
316617,
318294,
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
["Detonação Psíquica"] = {
316623,
316626,
},
["Limpar Dissolução"] = {
316624,
},
["Açoitadeira Ululante"] = {
316627,
},
["Garrícula"] = {
316628,
},
["Experimento 13"] = {
316629,
},
["Furamentes Desperto"] = {
316637,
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
["Controlar Thiernax"] = {
316650,
},
["Reviver!"] = {
316653,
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
["Destruição Obsidiana"] = {
316661,
317420,
},
["Enxame Sombrio"] = {
316663,
316674,
455357,
1298798,
},
["[DNT] Redridge Farmer Vehicle"] = {
316665,
},
["Entropia do Caos"] = {
316666,
316675,
318017,
318025,
318026,
318088,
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
1215157,
1243586,
1243588,
1243602,
1243605,
1243613,
1243615,
1243616,
1250675,
},
["ReviveCredit [DNT]"] = {
316673,
},
["Parasita Germinante"] = {
316677,
316678,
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
["Infusão Micélica"] = {
316701,
},
["Núcleo de Fusão em Colapso"] = {
316706,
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
["Lampejo de Perspicácia"] = {
316717,
316744,
318299,
},
["Reproduzir Cena com Efeito de Script"] = {
316719,
319080,
},
["[DNT] Start Mogu Assault"] = {
316720,
316721,
},
["Canaz Vigoroso de Ren"] = {
316722,
},
["Xinlao"] = {
316723,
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
["R'feiçaum"] = {
316736,
316738,
316739,
316740,
316741,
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
316759,
316762,
316767,
316772,
},
["Chegada do Sangue"] = {
316765,
},
["Poder Negado"] = {
316768,
},
["Suprimir Ressurreição"] = {
316769,
},
["Poço de Vida"] = {
316773,
316774,
356794,
},
["Fim Antecipado da Fase B"] = {
316775,
316812,
},
["Visual com Manto Oculto, Suprime Revestimento dos Ombros"] = {
316776,
},
["Verdades Sussurradas"] = {
316780,
316782,
},
["Sifão de Ânima"] = {
316787,
334848,
334870,
334924,
334925,
334930,
339325,
348285,
348290,
},
["Correntes da Agonia"] = {
316788,
316789,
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
["Alpaca Lã de Primavera"] = {
316802,
},
["Transbordamento Rúnico"] = {
316803,
440097,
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
["Pulso Amaldiçoado"] = {
316813,
},
["Apêndice Retorcido"] = {
316815,
316818,
318481,
318482,
318483,
1227295,
1227296,
1227297,
1227300,
1227301,
1303681,
1303682,
1303683,
1303684,
1303685,
},
["Ovo Fumegante"] = {
316816,
1253424,
},
["Cosmetic Empowerment Channel"] = {
316817,
},
["Cinzento"] = {
316820,
355559,
},
["O Fim Está Próximo"] = {
316823,
1227316,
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
["Extração de Ânima em Massa"] = {
316846,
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
["Rumo à Aventura"] = {
316872,
},
["Evocação Necromântica"] = {
316874,
},
["Jurar Lealdade"] = {
316884,
316907,
},
["Barragem de Ânima"] = {
316886,
316887,
321914,
321915,
321916,
321917,
321922,
322819,
323317,
323318,
323320,
325939,
325940,
325941,
325943,
325948,
337717,
337970,
339025,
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
["Cosmetic - Ritual Component"] = {
316912,
},
["Soar o Chamado"] = {
316914,
},
["Pisotear Comida"] = {
316919,
316921,
316924,
},
["Fluidos Gástricos"] = {
316923,
316925,
317149,
},
["Mordida Peçonhenta"] = {
316927,
432125,
458311,
1265527,
},
["Thiernax Depart ping [DNT]"] = {
316928,
},
["Cast guardian ping spell [DNT]"] = {
316931,
},
["Colamentes da Desordem"] = {
316932,
316937,
},
["Um Chapeuzinho de Inverno"] = {
316934,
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
["Descenso Dracônico"] = {
316944,
},
["TEST SPELL"] = {
316945,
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
316958,
317221,
317223,
330382,
337050,
367918,
},
["Ácido Devorador"] = {
316959,
},
["Olho Arrancado de N'Zoth"] = {
316964,
316985,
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
316980,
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
["Obelisco do Sol"] = {
316991,
},
["Segurando o Núcleo de Ânimus"] = {
316998,
},
["Aversão Umbrática"] = {
317001,
},
["Aura de MAV"] = {
317002,
317732,
},
["Ping Dead"] = {
317005,
},
["Marca Pecaminosa"] = {
317009,
317075,
317076,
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
["Absorção Necrótica"] = {
317017,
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
326056,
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
["Ensinamentos Xavianos"] = {
317031,
},
["Reinício de Evento"] = {
317056,
},
["Recrutar Lanceiros de Ramkahen Veteranos"] = {
317057,
},
["Recrutar Fagulheiros Rajani Veteranos"] = {
317059,
},
["Tutor Demoníaca"] = {
317062,
},
["8.3 Missões - Acordo de Uldum - Tropas Desbloqueadas"] = {
317063,
},
["8.3 Missões - Rajani - Tropas Desbloqueadas"] = {
317064,
},
["Ceifar Pensamentos"] = {
317066,
317166,
322684,
456044,
},
["Provisões Errantes"] = {
317067,
},
["Geração de Chefe"] = {
317068,
},
["Cosmetic Anguish"] = {
317069,
},
["Containment Cell Visuals"] = {
317070,
317095,
317096,
317145,
340472,
343473,
},
["Entrar na Batalha por Tirna Glayn"] = {
317071,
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
["Evocar Angústia"] = {
317102,
317107,
317112,
317113,
317114,
319347,
319348,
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
345115,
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
["Aprender Escudo Divino"] = {
317130,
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
317147,
317155,
317159,
318276,
318477,
318478,
1225038,
1225039,
1225040,
1225042,
1225043,
1225045,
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
["Fúria Destrutiva"] = {
317157,
},
["Sabedoria de Thênios"] = {
317161,
},
["Massa Reativa"] = {
317163,
317164,
},
["Golfada Regenerativa"] = {
317165,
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
["Pelino Quentinho de Sol"] = {
317177,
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
["Kit Barba-rente de Cortacacho"] = {
317204,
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
317210,
317211,
318407,
},
["Mãos Tocadas pelo Caos"] = {
317212,
},
["Ceifagelo"] = {
317214,
1230301,
1230306,
1233351,
1233609,
1233619,
1233621,
},
["[DNT] Eating"] = {
317215,
362744,
1277477,
},
["Elixir Lamanegra"] = {
317216,
},
["Souvenir de Totem Tocado pelo Caos"] = {
317217,
317218,
317925,
317938,
},
["Coleira de Tentáculo do Caos"] = {
317219,
},
["Necrotic Field (DNT)"] = {
317220,
},
["Óculos do Caos Extremamente Sensíveis"] = {
317222,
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
317254,
331032,
334794,
},
["Estrelas Infinitas"] = {
317257,
317260,
317262,
317265,
318274,
318487,
318488,
318489,
318490,
1227210,
1227211,
1227212,
1227215,
1227216,
1227217,
1227218,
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
["Ilusão: Gume do Caos"] = {
317273,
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
["Paisagem Mental Desmoronada"] = {
317292,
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
451751,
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
["Garra Torpe"] = {
317362,
},
["Projéteis de Lich"] = {
317365,
317366,
317368,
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
["Aprender Ressurreição"] = {
317429,
},
["Arrastar Mefiles"] = {
317431,
320169,
320178,
},
["[DNT] Cancel - Dragging Mephiles"] = {
317437,
},
["Doug Test - Cackle"] = {
317438,
},
["Essência de Chi-Ji"] = {
317439,
317444,
},
["[DNT] Bat Event Over"] = {
317450,
},
["Gosma Gosmenta"] = {
317453,
317466,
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
["Condenar de Mão Secundária"] = {
317489,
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
["Projétil Gorm"] = {
317514,
317525,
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
["Evocando Emissário do Caos"] = {
317536,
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
["[DNT] Arcane Bolt"] = {
317562,
},
["Pisada do Caos"] = {
317563,
317587,
448910,
},
["Voidwalker Missile Right (DNT)"] = {
317564,
},
["Dispersão Caótica"] = {
317565,
317612,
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
["Cosmetic - Slime Lab"] = {
317574,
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
["Reação Atormentadora"] = {
317589,
342375,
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
317599,
1327938,
},
["Refestelar-se em Sangue"] = {
317610,
317614,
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
317626,
317655,
317657,
},
["Cosmetic - Ardenweald Kate tests Stuff Spell [DNT]"] = {
317632,
},
["[DNT] Ping Egg"] = {
317633,
},
["[DNT] Cancel Scourge Attack"] = {
317636,
},
["Poder Transcendente"] = {
317639,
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
317661,
323636,
357532,
1302568,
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
["Catapulta de Ardena"] = {
317679,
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
["Aprender Evocar Emissário do Caos"] = {
317697,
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
["Aprender Lobo Fantasma"] = {
317704,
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
["Flor-do-sossego"] = {
317741,
},
["Mordelícia Madura"] = {
317742,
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
1295078,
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
["Cosmetic - Bastion Hostile Memory State"] = {
317804,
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
317832,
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
317857,
317862,
317863,
},
["Potencialização Dracônica"] = {
317859,
317860,
},
["Sangue Roubado"] = {
317861,
},
["Cenário do Final do Aquecimento de Maldraxxus"] = {
317867,
},
["Olhar Estupefaciente"] = {
317873,
317874,
318975,
318976,
318977,
},
["Espírito Energizado"] = {
317878,
319444,
351078,
},
["Tutorial - Mounts (DNT)"] = {
317879,
},
["Fuligem Impediente"] = {
317880,
317882,
317883,
317884,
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
338397,
339737,
345815,
346059,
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
["Estouro Hemorrágico"] = {
317915,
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
["Doutrina Perjura"] = {
317936,
331213,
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
317948,
317950,
317952,
317954,
317955,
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
["Açoite Negro"] = {
317959,
338917,
358836,
365708,
},
["Cosmetic - Explode, then Burn"] = {
317961,
},
["Tempestade Areeira"] = {
317962,
317972,
1283123,
},
["Fardo do Conhecimento"] = {
317963,
},
["[DNT] Ping Vashj to Shoot Mor'Bitan"] = {
317964,
},
["[DNT] Spear Visual"] = {
317977,
387029,
},
["Cifra de Libertação"] = {
317978,
},
["Imbuir em Ânima"] = {
317982,
346735,
},
["Ataque Aniquilante"] = {
317985,
335531,
336447,
},
["Cosmetic - Bastion Friendly Memory State"] = {
317987,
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
["Olhar do Além"] = {
317999,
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
["Entrar no Caminho da Totalidade"] = {
318008,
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
["Lumídia Sedosa"] = {
318051,
},
["Esfolasa do Mortífero"] = {
318052,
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
["Carregar Coração"] = {
318066,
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
["Arremessar Coração"] = {
318084,
},
["Maintain Summon Temel [DNT]"] = {
318089,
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
318107,
},
["[DNT] Summon Parts"] = {
318106,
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
["Consumido pelo Caos"] = {
318123,
318129,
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
["Efeito da Sombra no Chão"] = {
318140,
},
["Cosmetic Unstable Afterimage"] = {
318142,
},
["Pós-imagem Instável"] = {
318143,
},
["Cosmetic - Moonbeam State"] = {
318144,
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
429377,
429378,
429379,
436464,
442424,
},
["Cosmetic - Frozen Memory State"] = {
318150,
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
318164,
318172,
319189,
331009,
331015,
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
["[DNT] Credit - Chunk of Meat"] = {
318170,
},
["[DNT] Ping - Bug Meat"] = {
318171,
},
["[DNT] Credit - Bug Meat"] = {
318173,
},
["[DNT] Credit - Void Meat"] = {
318180,
},
["Cuspe de Ânima"] = {
318181,
},
["[DNT] Ping - Void Meat"] = {
318182,
},
["Cosmetic - Night Warrior State"] = {
318183,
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
318196,
319261,
362206,
363735,
411164,
425422,
425423,
425433,
425436,
1233968,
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
["Peso da Infinitude"] = {
318197,
},
["[DNT] Necro Orb"] = {
318199,
},
["[DNT] Ping - Void Meat (Daily)"] = {
318200,
},
["Estouro Sagrado"] = {
318201,
318205,
318206,
318208,
1246213,
},
["[DNT] Ping - Amathet Toys"] = {
318203,
},
["[DNT] Ping - Sandstone Hatchling"] = {
318209,
},
["Vitalidade Fervilhante"] = {
318211,
318212,
318270,
318495,
318499,
},
["Mente Afiada"] = {
318214,
318216,
318269,
318494,
318498,
},
["Projétil do Estilhaço de Alma"] = {
318215,
},
["Proteção de Faia"] = {
318217,
},
["Inércia Mortífera"] = {
318218,
318219,
318268,
318493,
318497,
1250271,
1250272,
},
["[DNT] Ping - Mogu Anima"] = {
318228,
},
["Tirolesa de Ardena"] = {
318235,
318261,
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
["Evocar Espectro"] = {
318246,
318247,
330789,
330790,
},
["[DNT] Credit - Royal Jelly"] = {
318249,
},
["Vigia do Dano Instável"] = {
318253,
},
["Seta de Cinzas"] = {
318255,
347153,
384194,
384197,
1305860,
},
["Sobrecarga de Ânima"] = {
318259,
325599,
325600,
338291,
338293,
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
318300,
318320,
318321,
318328,
318330,
318333,
},
["Verdade Inefável"] = {
318303,
318484,
},
["Veneno do Visgo"] = {
318306,
},
["Salva de Visgo"] = {
318309,
318311,
318315,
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
["Borrasca Cinzenta"] = {
318402,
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
318409,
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
["Recrutar Tropa Corpo a Corpo Veterana"] = {
318427,
},
["Recrutar Tropa de Longo Alcance Veterana"] = {
318428,
},
["Recrutar Tropa Montada Veterana"] = {
318429,
},
["Recrutar Tropa Aquática Veterana"] = {
318430,
},
["Aglomerado de Ovos de Aqir"] = {
318453,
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
["[DNT] Gateway to Beyond"] = {
318533,
318536,
},
["Portal para o Além"] = {
318534,
},
["[DNT] Portal Cast Enabled"] = {
318535,
},
["Fome de Caos"] = {
318537,
},
["[DNT] Jump Out"] = {
318545,
},
["Exibição Particular"] = {
318546,
318593,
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
["Olhos que Tudo Veem"] = {
318571,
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
318623,
318656,
318673,
318705,
326417,
326418,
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
["Vísceras Corrompidas"] = {
318657,
318678,
318688,
318708,
318714,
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
318795,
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
["Sinapses Potencializadas"] = {
318769,
},
["Anomalia Psicofágica"] = {
318770,
318969,
},
["Coletar Ânima"] = {
318776,
318778,
322476,
},
["Ghostly Cosmetic (Hover, Allow While Dead)"] = {
318781,
},
["Evocar Mago"] = {
318782,
318783,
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
["Catch Renny: Ardenweald Credit"] = {
318805,
},
["Catch Renny: Bastion Credit"] = {
318806,
},
["Gume Talhante"] = {
318807,
},
["Portal para o Paraíso"] = {
318820,
},
["Morte Agarrante"] = {
318825,
318830,
},
["Clareira Etérea"] = {
318826,
},
["Golpes Irrompentes"] = {
318835,
318841,
318857,
},
["Seta do Pecado"] = {
318844,
319447,
341133,
344946,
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
["Catch Renny: Maldraxxus Credit"] = {
318874,
},
["Reni"] = {
318876,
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
318920,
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
318946,
319009,
},
["Arroto Purulento"] = {
318949,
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
318971,
318972,
318973,
318974,
319259,
1230978,
1230979,
1230988,
1230989,
1230999,
1231003,
1253616,
1256307,
1256308,
1269587,
1269588,
1269589,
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
["Impacto Estremecedor"] = {
319001,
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
319022,
347539,
},
["Rajada Negra"] = {
319026,
357192,
},
["Chamar Psicófagos"] = {
319028,
},
["Estocada Aprimorada"] = {
319032,
343232,
},
["Socar Árvore"] = {
319034,
},
["Cria um Pergaminho Selado de Apodrecimento d'Alma."] = {
319035,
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
["Pedestal Used (DNT)"] = {
319102,
},
["Lightspawn Freed (DNT)"] = {
319108,
},
["Combinando"] = {
319109,
420286,
463482,
1242050,
1254539,
1255825,
1255826,
1255827,
1255828,
},
["Speak with Alexstrasza Credit"] = {
319114,
},
["[DNT] Ping - Watcher Doors Closing"] = {
319116,
},
["Cosmetic Stalker Siphon"] = {
319117,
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
["Colisão Silvestre"] = {
319138,
319140,
},
["Esfera Purificante"] = {
319139,
319141,
319142,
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
["Efeito de Cancelar Espreita do Punho de Krengaath"] = {
319148,
},
["Ping Varlassen 1"] = {
319154,
},
["Impacto de Ânima"] = {
319155,
319156,
340061,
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
["Campo de Flores"] = {
319191,
320101,
342761,
342774,
342781,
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
319209,
347969,
347970,
356851,
356852,
},
["Cinza Petrificante"] = {
319207,
},
["Altamente Sociável"] = {
319210,
},
["Voz Reconfortante"] = {
319211,
320267,
},
["Crisálida Potencializada"] = {
319213,
320009,
},
["Cuidador de Casulos"] = {
319217,
320221,
320224,
320225,
320226,
348121,
350041,
},
["Tutorial -  Remind Use Item"] = {
319220,
},
["Estouro de Purpurina"] = {
319224,
319400,
},
["Projétil Sequencial do Grito Petrificante"] = {
319225,
},
["Presas Corrompidas"] = {
319226,
319228,
},
["Esmagamento Anímico"] = {
319227,
},
["Invocação Irascível"] = {
319229,
},
["Pacto Profano"] = {
319230,
319232,
319233,
319236,
319238,
319240,
319243,
319245,
319248,
319249,
319255,
},
["[DNT] Scene - Restart Forge"] = {
319242,
319888,
320205,
320206,
},
["Drenar os Perversos"] = {
319250,
319253,
},
["Sifonar Raiva"] = {
319251,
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
["Summon Ash Elemental Add Unlurk FX"] = {
319272,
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
["Evocar Elemental das Cinzas Transmissão Local de Dados Forçados"] = {
319307,
},
["Polinização Rebrilhante"] = {
319308,
},
["Kill Credit: End of the Road"] = {
319312,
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
["Trovão Sísmico"] = {
319343,
},
["Tributo Infinito"] = {
319346,
321428,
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
["Exaustão Terrível"] = {
319375,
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
["Caos Medonho"] = {
319383,
319384,
319385,
319404,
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
319401,
319402,
319944,
1215161,
},
["[DNT] Scene - Restart Engine"] = {
319405,
319410,
319413,
},
["Pecado Coalescido"] = {
319406,
319409,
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
["Rastejantes Sinistros"] = {
319417,
319440,
319443,
329238,
329239,
345414,
346862,
346863,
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
319454,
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
["Cosmetic - Slime Cauldron"] = {
319502,
},
["Olho do Carcereiro: Grau Atual 04"] = {
319503,
},
["Grilhões Pesados"] = {
319505,
319509,
},
["Estouro Odioso"] = {
319506,
},
["Esfolamento Meticuloso"] = {
319508,
319511,
322727,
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
319529,
319532,
319533,
},
["[DNT] Reuse Me [MTMM]"] = {
319515,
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
466840,
},
["Cálice Transbordante"] = {
319544,
336839,
357747,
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
1243715,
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
319592,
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
["Preparar Golpe de Ânima"] = {
319618,
},
["Armadilha de Deslocamento"] = {
319619,
319627,
319634,
319636,
320155,
320183,
320834,
334199,
},
["[DNT] Paralytic Toxin"] = {
319621,
},
["Realinhamento da Mira da Maldracita"] = {
319622,
},
["Roda de Ânima"] = {
319623,
},
["Andar Mais Alto"] = {
319624,
},
["Parasita Fantasmagórico"] = {
319626,
319765,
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
356135,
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
["Drenagem Faminta"] = {
319654,
319655,
},
["Carry Sinstone Medium 3 [DNT]"] = {
319656,
},
["Surto de Essência"] = {
319657,
320862,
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
["Pancada Decepadora"] = {
319685,
},
["Enter Torghast (DNT)"] = {
319692,
},
["[DNT] Fearstalker Slain By Accuser"] = {
319700,
},
["Torrente de Sangue"] = {
319702,
319703,
326389,
1303230,
1303235,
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
320053,
320059,
320065,
349950,
349952,
349953,
349955,
355272,
355274,
355275,
355281,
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
319759,
319768,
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
426100,
435099,
435346,
435530,
435562,
436301,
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
1308969,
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
319776,
319777,
324459,
324490,
326247,
326248,
326273,
327062,
327063,
327064,
327067,
327068,
327224,
327228,
327229,
327230,
327232,
327581,
327584,
327585,
327586,
327587,
327597,
327598,
327599,
327600,
327603,
327604,
327605,
327608,
327609,
327612,
327613,
327614,
328663,
333417,
333418,
333419,
335514,
335517,
335524,
335525,
339209,
339210,
339211,
339217,
339218,
339219,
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
319874,
319887,
319897,
319900,
319902,
319909,
321226,
333626,
333627,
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
["Carne Putrefata"] = {
319889,
319890,
},
["Cristal de Ânima Fraturado"] = {
319892,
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
319910,
319917,
},
["Visão do Pecado"] = {
319911,
},
["Horror Descosturado"] = {
319916,
},
["Abominação Descosturada"] = {
319920,
319921,
320075,
320391,
320392,
320393,
320406,
321959,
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
["Grashaal Ride [DNT]"] = {
319948,
},
["Teleport to Balcony [DNT]"] = {
319950,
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
["Colapso da Carne"] = {
319956,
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
["Destruição de Pedra"] = {
319965,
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
["Feito para Guerra"] = {
319973,
332841,
332842,
},
["Penumbra Perpétua"] = {
319978,
321012,
},
["Ânima Viva"] = {
319982,
},
["Propriedade das Terras Devastadas"] = {
319983,
333218,
333221,
333251,
},
["Vísceras da Alma"] = {
319984,
},
["Sobreposição de Longo Alcance"] = {
319985,
},
["Mordida Fétida"] = {
319994,
323885,
},
["Ânima Crepitante"] = {
319995,
320006,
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
["Exit Torghast (DNT)"] = {
320030,
},
["Treasure Key Placeholder"] = {
320031,
320032,
},
["Chama do Conhecimento"] = {
320033,
},
["Reação Agonizante"] = {
320035,
},
["Barreira Necromântica"] = {
320036,
},
["Carniceiro Pestilento"] = {
320040,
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
343641,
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
320062,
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
["Portal: Andares de Oribos"] = {
320076,
},
["Farpa Fantástica"] = {
320081,
},
["Portal: Oribos Floors - Down"] = {
320082,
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
355288,
355290,
355293,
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
324599,
329413,
},
["Colocar Jogadores na Arena"] = {
320117,
320315,
320316,
320330,
},
["Visgo Injetado"] = {
320121,
320128,
320129,
332581,
},
["Magia Por Toda Parte"] = {
320122,
},
["Chamar Aliados Nebulosos"] = {
320123,
320131,
},
["[DNT] Spell Visual - Necro Casting"] = {
320124,
},
["[DNT] Has Spear"] = {
320126,
},
["Arroz de Festa"] = {
320127,
320130,
320209,
320212,
},
["Arrotar Visgo"] = {
320135,
333921,
458610,
},
["Arrotar Lodo"] = {
320138,
320159,
320161,
320163,
320367,
320368,
320369,
320373,
320375,
343667,
343668,
343669,
343670,
343671,
},
["Ruína Diabóóóóóóólica!"] = {
320141,
320142,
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
["Patuá de Fada"] = {
320148,
},
["PvP Mechanic Dueling Ring Area Trigger"] = {
320149,
},
["[DNT] Flavor Area Trigger"] = {
320151,
},
["Portal: Oribos"] = {
320160,
344597,
344598,
359102,
359473,
},
["Portal: Sacrário de Ardena"] = {
320166,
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
["Casca Exaurida"] = {
320227,
},
["Dissolução de Casulo"] = {
320228,
320231,
},
["Aparato Explosivo"] = {
320230,
320232,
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
320243,
320255,
320256,
320263,
320282,
320283,
320290,
320312,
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
["Transferência Espectral"] = {
320272,
320277,
320278,
333222,
345701,
},
["Paul's Test Spell"] = {
320273,
},
["Check Player Class, Change Trigger (DNT)"] = {
320274,
},
["Barra de Energia de Sangue e Glória"] = {
320276,
},
["Energizar Sangue e Glória (Recarga)"] = {
320279,
},
["Transferência em Massa"] = {
320281,
},
["Tutorial - Check Combo Points"] = {
320284,
},
["Esmigalhar Visgo"] = {
320285,
343673,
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
320293,
320294,
342360,
},
["Gerar Runas"] = {
320295,
376722,
},
["Malevolência Perene"] = {
320297,
356975,
},
["Ossos Pingando"] = {
320298,
320304,
320308,
320309,
},
["Seta Necromântica"] = {
320300,
},
["Campo dos Sonhos"] = {
320302,
370062,
},
["Lança de Calíope"] = {
320311,
},
["Raiva Engolida"] = {
320313,
},
["Gosma Revitalizante"] = {
320319,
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
320329,
320723,
320727,
320730,
324090,
},
["Ping - Ardenweald Approach"] = {
320339,
},
["Warrior - Charge Proc (DNT)"] = {
320340,
320344,
},
["Extração em Massa"] = {
320341,
},
["Despertar Criação"] = {
320358,
334612,
348371,
},
["Interrupção Aprimorada"] = {
320361,
},
["Linfa Embalsamadora"] = {
320363,
320365,
320366,
327664,
334476,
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
320400,
328662,
346524,
378423,
379011,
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
320426,
},
["Rastro Brilhante"] = {
320427,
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
["Fonte de Sombras"] = {
320464,
320571,
320573,
320574,
345931,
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
["Garras Corroídas"] = {
320512,
},
["Praga Assoladora"] = {
320529,
320542,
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
["Gosma Obliteradora"] = {
320576,
328762,
},
["Amigueza do Cabeça-de-pedra"] = {
320577,
343719,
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
320589,
325469,
326745,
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
320596,
320697,
320699,
320700,
441097,
441116,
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
320613,
320615,
},
["Devoramento Sanguinário"] = {
320614,
320630,
},
["Sifão de Visgo"] = {
320616,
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
["Erupção Carniceira"] = {
320631,
},
["Necrolaser"] = {
320632,
},
["Slime Siphon - Spawn Nodules"] = {
320633,
},
["Evocar Varíola Fragmentada"] = {
320634,
},
["Vínculos Vingativos"] = {
320635,
},
["Gás Fétido"] = {
320637,
320646,
328146,
},
["Cascata de Cinzas"] = {
320638,
320648,
320650,
},
["Desconcertar!"] = {
320640,
},
["Revele-se!"] = {
320641,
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
["Continue a Andar"] = {
320658,
321467,
},
["Ferramentas de Niya: Carrapichos"] = {
320659,
},
["Ferramentas de Niya: Veneno"] = {
320660,
},
["Ferramentas de Niya: Plantas"] = {
320662,
},
["Agite Bastante"] = {
320669,
},
["Ceifa Encadeada"] = {
320674,
320748,
320749,
320751,
320752,
320762,
337054,
368583,
376034,
376036,
376037,
376038,
376039,
376045,
376047,
376048,
376055,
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
["Portal Down Visual"] = {
320684,
},
["Exaustão de Fenda"] = {
320686,
},
["Patrulha Veloz"] = {
320687,
321527,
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
["Xav"] = {
320695,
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
["Surto Telúrico"] = {
320746,
320747,
320756,
344478,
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
["Evocar Cristal de Poder"] = {
320787,
326899,
},
["Esquilo-bomba Mecânico"] = {
320793,
320825,
320830,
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
["Esquilo-bomba Experimental"] = {
320804,
320811,
320823,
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
["Barganha Final"] = {
320822,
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
321011,
321061,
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
334182,
335007,
335008,
1287896,
},
["Aprender Habilidades de Caçador"] = {
320858,
},
["Batida Profana"] = {
320859,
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
350068,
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
321179,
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
336165,
336167,
351631,
391316,
391318,
391320,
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
333393,
348007,
},
["Proteção do Triuno"] = {
320916,
333373,
},
["Tesserato Engarrafado"] = {
320917,
},
["Ecos de Elisande"] = {
320919,
},
["Paradoxo da Quebra Temporal"] = {
320920,
356346,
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
337038,
},
["Semblante da Letalidade"] = {
320952,
350958,
},
["Espadim Ensombrado"] = {
320953,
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
["[DNT] Relocation"] = {
320977,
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
["Estocada Ecoante"] = {
320991,
320999,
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
["Baluarte Profano"] = {
321000,
},
["Investida com Salto 5 m para Longe do Alvo"] = {
321002,
},
["Knowledge! (DNT)"] = {
321007,
},
["Névoa Santificada"] = {
321019,
321020,
334673,
334676,
},
["Teleport to Dest"] = {
321022,
},
["Recompor Centurião"] = {
321024,
321025,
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
["Annihilate [DNT]"] = {
321032,
},
["Estouro Nojento"] = {
321039,
321041,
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
321089,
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
["Extração de Sangue Vital"] = {
321105,
},
["Receber Primeira Habilidade"] = {
321109,
321110,
},
["Fogo Cruzado de Essência"] = {
321111,
321112,
321115,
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
["Atirar Órgãos"] = {
321130,
321131,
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
["Kill Credit - Wig'nit Location"] = {
321142,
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
321156,
},
["Kill Credit - Command Lattice"] = {
321157,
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
["Freezing Trap Override (DNT)"] = {
321163,
},
["Batida Irrompente"] = {
321166,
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
["Despertar Escuridão"] = {
321215,
321216,
321229,
321231,
},
["Contágio Rápido"] = {
321217,
321224,
321228,
344566,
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
321230,
321246,
321447,
323130,
333743,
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
321247,
321253,
321258,
327241,
327242,
327243,
333635,
333768,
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
323792,
324388,
324392,
328135,
333153,
345535,
345536,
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
321515,
},
["Evocar Óleo Viscoso"] = {
321265,
},
["Dissolução de Saída Necro"] = {
321266,
344898,
1285693,
},
["Contágio Coagulado"] = {
321268,
328175,
333737,
340271,
340273,
},
["Vítimas Empesteadas"] = {
321272,
},
["[DNT] Ping Flying Captive"] = {
321273,
},
["Infecção Rápida"] = {
321275,
321976,
331966,
331967,
340225,
340227,
340355,
340356,
340357,
340358,
},
["Bile Coagulada"] = {
321279,
321521,
},
["Expulsão Coagulada"] = {
321280,
321282,
322369,
},
["Tiro Rápido Aprimorado"] = {
321281,
},
["Batida Coagulada"] = {
321285,
},
["Treino de Pontaria"] = {
321287,
376456,
376457,
},
["Palavra de Poder: Abraço"] = {
321289,
},
["Bomba de Fogo Indômito Aprimorada"] = {
321290,
},
["Morte e Loucura"] = {
321291,
321973,
322098,
390628,
},
["Bomboleadeira"] = {
321294,
321295,
321375,
330555,
},
["Esfera de Luz"] = {
321296,
},
["Olhos da Fera"] = {
321297,
},
["Acorrentamento"] = {
321309,
335360,
357940,
},
["Chain Harvest"] = {
321310,
321311,
},
["Brotação Estranha"] = {
321313,
},
["Preto"] = {
321314,
},
["RSVP: Baronesa Vashj"] = {
321317,
321546,
},
["Injeção de Visgo"] = {
321318,
321319,
321320,
329110,
333531,
333532,
333534,
335641,
341108,
341109,
341110,
358234,
358235,
358236,
411808,
411811,
411813,
},
["Batida Pestilenta"] = {
321321,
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
["Bruma Absorvente"] = {
321349,
321723,
321724,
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
["Concentrar Magia"] = {
321358,
321363,
334180,
},
["Orbes da Morte"] = {
321360,
},
["Orbe Necrótico"] = {
321362,
321372,
321373,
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
327416,
},
["Égide Congélida"] = {
321368,
321370,
321754,
321755,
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
["Explosão Glutônica"] = {
321401,
},
["Estufamento"] = {
321402,
334653,
457359,
457388,
1217381,
1217383,
1220890,
1220891,
},
["Renascimento Profano"] = {
321403,
},
["Explosão Virulenta"] = {
321406,
329200,
329855,
329952,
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
330485,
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
346251,
},
["[DNT] Collect Lucent Heart"] = {
321440,
},
["Proteção Carmesim"] = {
321441,
},
["Caderneta de Planejamento de Festas de Temel"] = {
321443,
},
["Intelecto do Teurgo Louco"] = {
321445,
},
["9.0 Bastion - Steward Workshop - More Wings Dummy Aura"] = {
321449,
},
["Player Choice Window: Guests [DNT]"] = {
321451,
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
330695,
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
["Jogo de Adivinhação"] = {
321471,
336499,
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
["RSVP: Lady Lunamora"] = {
321484,
321551,
},
["RSVP: A Condessa"] = {
321485,
321584,
},
["RSVP: Mikâniko"] = {
321486,
321555,
},
["RSVP: Honra 5"] = {
321487,
},
["RSVP: Honra 6"] = {
321488,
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
["Plantas Revigorantes"] = {
321510,
},
["Mercadorias Inter-reinos"] = {
321512,
},
["Bomba de Grude"] = {
321514,
},
["Sementes de Fogaçoite"] = {
321516,
322177,
322202,
},
["Evocação Osseína"] = {
321520,
},
["Contágio Ardente"] = {
321522,
322099,
322100,
},
["Grilhão Espectral"] = {
321525,
},
["Adepto do Mana"] = {
321526,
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
["Slime Pool Cosmetic"] = {
321560,
333915,
},
["Recarga de Energia Vermelha"] = {
321561,
},
["Recarga de Energia Azul"] = {
321562,
},
["Dispersão Gosmenta"] = {
321563,
333808,
334528,
},
["Balista de Cerco"] = {
321564,
321565,
326190,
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
["Lacaios Imorredouros"] = {
321575,
},
["Aura Imorredoura"] = {
321576,
328575,
328686,
},
["Gancho Pendurado"] = {
321577,
},
["Visão dos Truques"] = {
321578,
},
["Seta de Fada"] = {
321579,
337406,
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
["RSVP: Alexandros Mograine"] = {
321586,
},
["Discover: VIP 6 [DNT]"] = {
321588,
},
["RSVP: Capitã de Caça Korayn"] = {
321589,
},
["Discover: VIP 7 [DNT]"] = {
321590,
},
["RSVP: Polemarco Adrestes"] = {
321591,
},
["Discover: VIP 8 [DNT]"] = {
321592,
},
["RSVP: Rasgão e Cara-de-clava"] = {
321593,
},
["Discover: VIP 9 [DNT]"] = {
321596,
},
["RSVP: Xufa"] = {
321597,
},
["Discover: VIP 10 [DNT]"] = {
321598,
},
["RSVP: Guardião da Cripta Kassir"] = {
321599,
},
["Discover: VIP 11 [DNT]"] = {
321600,
},
["RSVP: Droman Aliothe"] = {
321601,
},
["Discover: VIP 12 [DNT]"] = {
321602,
},
["RSVP: Grão-mestre Vole"] = {
321603,
},
["Discover: VIP 13 [DNT]"] = {
321604,
},
["RSVP: Kleia e Pelagos"] = {
321605,
},
["Discover: VIP 14 [DNT]"] = {
321606,
},
["RSVP: Arquiteto da Peste Marileth"] = {
321607,
},
["Discover: VIP 15 [DNT]"] = {
321608,
},
["RSVP: Sika"] = {
321609,
},
["Discover: Decoration 1 [DNT]"] = {
321610,
},
["Contrato: Decorações Tradicionais"] = {
321611,
},
["Discover: Decoration 2 [DNT]"] = {
321612,
},
["Contrato: Espelhos Misteriosos"] = {
321613,
},
["Discover: Decoration 3 [DNT]"] = {
321614,
},
["Contrato: Lembranças Mortais"] = {
321615,
},
["Discover: Decoration 4 [DNT]"] = {
321616,
},
["Contrato: Decoração 4"] = {
321617,
},
["Discover: Entertainment 1 [DNT]"] = {
321618,
},
["Contrato: Rituais de Expiação"] = {
321619,
},
["Discover: Entertainment 2 [DNT]"] = {
321620,
},
["Contrato: Vislumbre da Natureza Selvagem"] = {
321621,
},
["Discover: Entertainment 3 [DNT]"] = {
321622,
},
["[DNT] First Letter"] = {
321623,
},
["[DNT] Second Letter"] = {
321624,
},
["[DNT] Third Letter"] = {
321625,
},
["[DNT] Fourth Letter"] = {
321626,
},
["Fora da Carapaça (P1)"] = {
321631,
321632,
},
["Aprisionamento do Buraco Negro"] = {
321636,
},
["Contrato: Banda Cálice Perdido"] = {
321637,
},
["Discover: Entertainment 4 [DNT]"] = {
321638,
},
["Contrato: Entretenimento 4"] = {
321639,
},
["Discover: Refreshment 1 [DNT]"] = {
321640,
},
["Contrato: Chá das Cinco do Truco"] = {
321641,
},
["Discover: Refreshment 2 [DNT]"] = {
321642,
},
["Contrato: Sobremesas Suntuosas"] = {
321643,
},
["Discover: Refreshment 3 [DNT]"] = {
321644,
},
["Contrato: Surpresa de Cogumelos!"] = {
321645,
},
["Discover: Refreshment 4 [DNT]"] = {
321646,
},
["Contrato: Acepipe 4"] = {
321647,
},
["Discover: Security 1 [DNT]"] = {
321648,
},
["Contrato: Voluntários Venthyr"] = {
321649,
},
["Discover: Security 2 [DNT]"] = {
321650,
},
["Contrato: Reservas de Litonatos"] = {
321651,
},
["Espigões Ósseos"] = {
321652,
321757,
331237,
331240,
331242,
331243,
341815,
341816,
1292614,
1305702,
1305706,
1305766,
1305770,
},
["Flecha Branca"] = {
321653,
},
["Discover: Security 3 [DNT]"] = {
321655,
},
["Contrato: Exército Maldraxxi"] = {
321656,
},
["Discover: Security 4 [DNT]"] = {
321657,
},
["Contrato: Segurança 4"] = {
321658,
},
["Propágulos Espinhosos"] = {
321659,
321660,
321931,
333526,
},
["Scenario Start [DNT]"] = {
321663,
},
["Estouro Penalizador"] = {
321669,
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
324631,
324867,
331180,
346969,
350228,
350229,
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
["Cuspe Purificante"] = {
321703,
321705,
339389,
339390,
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
["Ameaça Crescente"] = {
321725,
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
["Perseguição do Portador"] = {
321759,
329779,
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
["Armadura de Casca d'Árvore"] = {
321764,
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
321777,
},
["Desaparecimento Enevoado"] = {
321779,
},
["Animar Morto"] = {
321780,
323954,
323957,
324022,
324024,
324026,
324027,
},
["Sombras Vivas"] = {
321785,
321789,
},
["Catástrofe Iminente"] = {
321792,
322167,
322170,
337055,
},
["Kill Credit - Stand"] = {
321794,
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
["[DNT] Ping - Walk In"] = {
321817,
},
["Trincha Selvagem"] = {
321818,
321819,
},
["Tripas Nojentas"] = {
321821,
335164,
},
["Tripas Voláteis"] = {
321822,
},
["Estaca de Ânima"] = {
321827,
326980,
},
["Adoleta"] = {
321828,
321830,
},
["Limpeza Geral"] = {
321829,
328014,
336662,
337923,
357147,
},
["Ops"] = {
321837,
},
["Update Spawns (Upgrade) [DNT]"] = {
321838,
},
["Ensinar Voo"] = {
321839,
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
321873,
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
321887,
321889,
321892,
321894,
321895,
321898,
323198,
323199,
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
["Poção da Essência Ofuscante"] = {
321899,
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
["Casco Ardente"] = {
321905,
321909,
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
["Imundície Debilitante"] = {
321935,
322410,
337002,
},
["Armamento Empíreo"] = {
321936,
323313,
323319,
323372,
323375,
324427,
324444,
345539,
345540,
345542,
345543,
},
["Fogo Fantasma"] = {
321937,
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
342961,
342962,
},
["Afago da Luz"] = {
321950,
322103,
},
["Bat Wings"] = {
321957,
},
["Despertar Divino"] = {
321958,
},
["Duel Me [DNT]"] = {
321960,
},
["Carregar Balista"] = {
321962,
1214359,
1254325,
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
321968,
323137,
343128,
357499,
358219,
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
["Glóbulos Virais"] = {
321975,
321999,
},
["Canalizar Ânima"] = {
321980,
342262,
},
["[DNT] Back Up - Start Assault Scenario"] = {
321982,
},
["[DNT] Mograine: Barrier"] = {
321984,
},
["Fumaça Cegante"] = {
321985,
321986,
321987,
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
["Presença Hipotérmica"] = {
321995,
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
322014,
322063,
329080,
},
["Disfarce: Rato-da-gorja"] = {
322006,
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
["[DNT] Kill Summoners"] = {
322012,
},
["Frenesi Fugaz"] = {
322013,
},
["Exorcismo Potencializado"] = {
322015,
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
["Chaleira do Truco"] = {
322057,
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
["Calafrio do Além"] = {
322087,
322088,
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
["Promessa da Luz"] = {
322115,
},
["Invocar Yu'lon, a Serpente de Jade"] = {
322118,
331644,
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
["Colisão Preocupante"] = {
322141,
},
["Lâmina de Ânima"] = {
322146,
},
["Digestores de Gormíneo"] = {
322148,
322322,
},
["Kill Credit: Stolen Missives delivered"] = {
322152,
},
["Excluir Itens"] = {
322153,
323770,
},
["Choque de Cajado Catártico"] = {
322154,
},
["Desconfiança Crescente"] = {
322169,
322207,
322212,
342480,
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
322193,
325359,
327135,
337484,
338352,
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
["Chuva Infecciosa"] = {
322232,
331399,
},
["Carry Bundle of Letters [DNT]"] = {
322234,
326993,
},
["Toque de Visgo"] = {
322236,
322239,
322240,
322311,
322313,
331460,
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
["Fixação Mortal"] = {
322253,
},
["Crescimento Fibroso"] = {
322254,
322272,
322290,
331531,
},
["Erupção Mortal"] = {
322256,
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
322302,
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
["Colocando Flor de Ânima"] = {
322325,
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
337338,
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
322356,
342026,
342088,
342093,
342103,
},
["Tensão Ardente"] = {
322358,
},
["Suporte Aéreo"] = {
322363,
322426,
322428,
322430,
322435,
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
322416,
322417,
322418,
328170,
},
["Captured Glimmerfly - Maintain Cosmetic Visuals"] = {
322419,
},
["Evocar Devoto"] = {
322424,
322466,
322467,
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
["Rejeição de Ânima"] = {
322465,
},
["Bolhas de Ebulição"] = {
322468,
322469,
},
["[DNT] Display Color Override"] = {
322472,
},
["Colisão Pestilenta"] = {
322473,
322474,
322475,
322479,
322480,
322481,
322482,
322483,
322484,
322485,
331289,
331290,
333941,
339195,
},
["Start Plague Crash Phase"] = {
322477,
},
["Brotação"] = {
322486,
322487,
328704,
328708,
},
["Emergir da Poça de Visgo"] = {
322489,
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
326263,
326278,
326281,
},
["Escudo Devorador"] = {
322527,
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
322561,
322565,
322570,
},
["Mão de Thros"] = {
322569,
322576,
},
["Fixação de Marcar a Presa"] = {
322572,
},
["Coalescer Manifestação"] = {
322573,
322574,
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
["Elmo de Aço Umbrático"] = {
322590,
},
["Grevas de Aço Umbrático"] = {
322591,
},
["Brafoneiras de Aço Umbrático"] = {
322593,
},
["Cinta de Aço Umbrático"] = {
322594,
},
["Guarda-braços de Aço Umbrático"] = {
322595,
},
["Elo Mental"] = {
322614,
322648,
322649,
331172,
331432,
},
["Ecos do Ódio"] = {
322650,
322661,
322760,
},
["Expulsão Ácida"] = {
322651,
322654,
322655,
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
322690,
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
398149,
1220994,
1231458,
1247949,
1248469,
1249458,
1329899,
},
["Justiça de Mograine"] = {
322704,
322705,
},
["CANCELAR Papão Espectral"] = {
322710,
},
["Luz Sacrílega Refratada"] = {
322711,
322913,
322918,
323006,
324044,
337929,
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
["Avigoramento do Bosque"] = {
322721,
342937,
},
["Ajustar Estado do Mundo: Felicidade Extra (JDA)"] = {
322728,
},
["Portal de Zolramus"] = {
322738,
322741,
334907,
},
["Investida Onírica"] = {
322745,
322752,
322765,
322769,
322770,
338800,
345462,
},
["Siga-me"] = {
322755,
431848,
},
["Ira de Zolramus"] = {
322756,
322757,
323344,
},
["Pedra de Pecado Inferior"] = {
322764,
322970,
},
["Barragem Fervente"] = {
322768,
322772,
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
["Impacto Psíquico"] = {
322802,
341367,
358468,
},
["Restringir Gancho Pendurado"] = {
322804,
},
["Erupção Pútrida"] = {
322805,
365853,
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
323115,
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
326558,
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
336747,
336748,
364469,
},
["Carne Descosturada"] = {
322883,
322884,
322886,
322887,
323309,
323311,
323312,
},
["[DNT] Teleport Player"] = {
322885,
325269,
328057,
},
["Desatar Carne"] = {
322888,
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
322903,
322969,
322976,
323891,
324103,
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
["[DNT] Kill Barriers"] = {
322912,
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
351488,
352719,
352720,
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
["Essência da Colheita"] = {
322938,
322939,
},
["Runa de Ânima"] = {
322940,
323002,
323050,
338803,
340731,
340732,
340740,
345463,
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
322977,
322982,
339237,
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
["Em Busca da Serenidade"] = {
322989,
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
323004,
325010,
},
["Discutir Sabores de Chá"] = {
323005,
325015,
},
["Desfrutar do Aroma"] = {
323007,
325016,
},
["Distorcido pelo Caos"] = {
323008,
},
["Liberar Ânima"] = {
323010,
337490,
},
["Ânima Liberada"] = {
323011,
323060,
327274,
327275,
},
["Escudo de Ânima"] = {
323013,
333874,
},
["Calcinação Sagrada"] = {
323017,
323018,
},
["Brotação Óssea"] = {
323022,
323052,
323055,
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
["Veneno Debilitante Potente"] = {
323033,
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
323044,
413904,
1306449,
1306450,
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
["Ira de Droman"] = {
323059,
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
["Luz Abençoante"] = {
323070,
},
["Lista de Convidados"] = {
323073,
},
["Solvente Volátil"] = {
323074,
336093,
},
["Ressonância Maléfica"] = {
323075,
323092,
323096,
323112,
323113,
1310732,
1310733,
1310734,
1310744,
1312132,
},
["[DNT] Painted Light Green"] = {
323077,
},
["[DNT] Painted Light Purple"] = {
323078,
},
["Chaveiro do Carlinhos"] = {
323079,
323427,
},
["Ânima Bruta"] = {
323080,
330683,
336562,
},
["Visgo Pestífero Purificador"] = {
323081,
323476,
323478,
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
["Viagem com Blup"] = {
323089,
},
["Ataque Preventivo do Pestento"] = {
323090,
323416,
},
["Revestimento Sem Fricção do Ooz"] = {
323091,
323385,
323536,
},
["Evocar Cristal de Maldracita"] = {
323093,
},
["[DNT] Missile"] = {
323094,
323099,
342221,
420489,
421585,
421586,
421588,
},
["Forma Definitiva"] = {
323095,
323524,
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
323116,
323124,
323126,
323222,
323223,
1252635,
},
["Deslocamento Sombrio"] = {
323117,
323227,
323260,
323337,
324755,
324757,
338627,
338930,
338944,
338951,
339011,
339020,
339798,
339805,
339994,
340114,
340122,
340434,
343494,
343495,
353151,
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
["Barra de Energia do Golpe Odioso"] = {
323122,
},
["Tempestade Estelar de Ânima"] = {
323123,
323133,
323136,
323576,
345493,
345498,
345503,
345504,
},
["Barra de Energia do Chefe das Abominações"] = {
323125,
},
["Tom da Pureza"] = {
323127,
323128,
323132,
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
["Entregue-se à Escuridão"] = {
323149,
325697,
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
323169,
324624,
},
["Julgamento: Orgulho"] = {
323170,
},
["Right Answer [DNT]"] = {
323172,
},
["Poder do Laser de Maldracita"] = {
323175,
},
["[DNT] General Trigger 6 - Distract"] = {
323176,
},
["Lágrimas da Floresta"] = {
323177,
323187,
323197,
323202,
323203,
323263,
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
["Benefício: Água Imbuída em Ânima"] = {
323208,
},
["Aura Cast Unit Test"] = {
323214,
323219,
},
["Renovação de Ânima"] = {
323229,
323394,
323395,
323400,
338802,
},
["Sofrimento Desenfreado"] = {
323230,
323232,
323236,
354114,
1236954,
1236955,
1236956,
1237687,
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
["Poça de Ânima"] = {
323250,
},
["Benefício: Coroa da Honra"] = {
323289,
},
["Benefício: Guarda-roupa Enfeitiçado"] = {
323290,
},
["Benefício: Cogumelos Molengas"] = {
323291,
},
["Benefício: Sineta de Convocação"] = {
323293,
},
["Benefício: Chaleira da Sorte do Truco"] = {
323294,
},
["Benefício: Osso do Totosso"] = {
323295,
},
["Benefício: Festa na Poça de Dragadores"] = {
323296,
},
["Benefício: Benefício 9"] = {
323297,
},
["Benefício: Alvará de Corrida"] = {
323298,
},
["Benefício: Benefício 11"] = {
323299,
},
["Benefício: Benefício 14"] = {
323300,
},
["Benefício: Benefício 13"] = {
323301,
},
["Benefício: Benefício 12"] = {
323302,
},
["Benefício: Benefício 15"] = {
323303,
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
323340,
},
["Escuridão Aderente"] = {
323347,
323365,
323378,
419670,
419671,
},
["Sentença de Xândria"] = {
323366,
323403,
},
["Ira de Xândria"] = {
323367,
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
323401,
323412,
323414,
328791,
328861,
328872,
328893,
335338,
335345,
343986,
},
["Sede de Aventura de Blup"] = {
323396,
323399,
327186,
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
["Seta da Desgraça"] = {
323409,
360525,
360589,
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
["Estigma do Orgulho"] = {
323437,
338903,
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
["Ataque Cáustico"] = {
323444,
},
["Toxina de Ânima"] = {
323446,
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
["Jake Test Spell [DNT]"] = {
323460,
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
["Solvente Volátil: Humanoide"] = {
323491,
},
["Bombardeamento Kyriano"] = {
323493,
323494,
323518,
323519,
334908,
334910,
353231,
},
["Efeito Mítico de Bomba de Ânima"] = {
323495,
},
["Solvente Volátil: Aberração"] = {
323497,
},
["Solvente Volátil: Fera"] = {
323498,
},
["Solvente Volátil: Demônio"] = {
323500,
},
["Solvente Volátil: Draconiano"] = {
323502,
},
["Solvente Volátil: Elemental"] = {
323504,
},
["Solvente Volátil: Gigante"] = {
323506,
},
["Solvente Volátil: Mecânico"] = {
323507,
},
["Solvente Volátil: Morto-vivo"] = {
323509,
323510,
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
["Desvitalizar"] = {
323531,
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
["Salva de Poder"] = {
323552,
},
["Credit - Sinstone A Examined [DNT]"] = {
323555,
},
["Guerra de Comida!"] = {
323562,
323574,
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
["Essência Derramada"] = {
323567,
323569,
332332,
332334,
},
["Borrifo Verde"] = {
323568,
326671,
1216108,
},
["Peste Ondulante"] = {
323572,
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
323585,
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
["Peçonha da Viúva"] = {
323592,
},
["Holding Cake [DNT]"] = {
323595,
344322,
},
["Chave do Andar 6"] = {
323596,
},
["Cortejo Espectral"] = {
323597,
323743,
},
["Chave do Andar 11"] = {
323598,
},
["Chave do Andar 16"] = {
323600,
},
["Chave do Andar 21"] = {
323601,
},
["Limpando as Mãos"] = {
323602,
},
["Ambrosia Saltito de Mel"] = {
323603,
},
["Saltito de Mel"] = {
323604,
},
["Fixação Assombrosa"] = {
323605,
323650,
323656,
},
["Devastação Sombria"] = {
323608,
323681,
324170,
1304925,
1304929,
1304930,
1304945,
1304946,
1304947,
1316062,
},
["Botinas de Alma"] = {
323609,
323612,
},
["Sacrifício Inabalável"] = {
323610,
},
["Fardo do Pecado"] = {
323611,
326693,
326699,
326700,
338569,
361607,
361608,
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
323617,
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
323639,
323802,
323996,
333762,
333883,
337431,
345335,
345396,
345422,
345423,
348302,
362220,
362221,
362222,
362224,
370965,
370966,
370967,
370968,
370969,
370970,
370971,
370973,
440340,
1227669,
1227809,
1227811,
1227823,
1227838,
1227846,
1227847,
1237067,
1245835,
1246167,
1246168,
1246169,
1252509,
1252535,
1301674,
1305801,
1305802,
1305805,
1305808,
},
["Cuspe Tocado pela Gorja"] = {
323642,
323643,
323644,
323645,
},
["Holding Mushroom 1 [DNT]"] = {
323653,
},
["Flagelação"] = {
323654,
337052,
345316,
345569,
349939,
384631,
394757,
394758,
440334,
},
["Estouro Gasoso"] = {
323655,
323661,
323664,
341694,
341695,
341696,
},
["Veneno Massacrante"] = {
323658,
323659,
323660,
323662,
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
["Fenda Agarradora"] = {
323683,
323685,
323825,
},
["Fenda Agarradora - Cosméticos de Criatura"] = {
323686,
},
["Feridas Podres"] = {
323689,
323726,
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
323739,
353396,
353397,
353403,
353404,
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
323848,
335365,
335368,
},
["Escolha 1 do Jogador"] = {
323754,
},
["Vitalidade da Alma"] = {
323755,
},
["Aparecimentos Iniciais"] = {
323756,
},
["Carne Residual"] = {
323759,
},
["Torso Eterno"] = {
323760,
323879,
323889,
},
["Vínculos Eternos"] = {
323761,
323923,
},
["Atributos Sagrados"] = {
323762,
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
["Perscrutador Sombrio"] = {
323804,
},
["Stand Var 0"] = {
323805,
},
["Borrão Perfurante"] = {
323810,
323821,
335915,
},
["Bile Pulsante"] = {
323811,
},
["Barra de Carga do Aparato Explosivo"] = {
323812,
},
["Piercing Blur Cosmetic Shadowy Visual"] = {
323814,
},
["Barra de Energia do Aparato Explosivo"] = {
323815,
},
["Vingadora Perjura"] = {
323816,
},
["Baluarte Eterno - Topo"] = {
323820,
},
["Visgo Voraz"] = {
323826,
323843,
348448,
},
["Imbuído - VISUAIS DE TESTE"] = {
323830,
},
["Maldição"] = {
323833,
323834,
},
["Renascimento Amaldiçoado"] = {
323835,
323837,
},
["Pó Alastrante"] = {
323836,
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
323853,
},
["Palavra de Nathria"] = {
323858,
323859,
},
["Escavação Virulenta"] = {
323860,
323861,
},
["Algibeira da Peste de Marileth"] = {
323866,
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
["Dedo Laser Eco X-tremo"] = {
323877,
323895,
323900,
323903,
323992,
324011,
324047,
},
["Envolvimento Brumal"] = {
323881,
323888,
},
["Obliterar Alma"] = {
323882,
323890,
323994,
325114,
325115,
325116,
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
["Osso Inscrito com Runas"] = {
323911,
324358,
},
["Teleporte: Trono do Prócer"] = {
323912,
324272,
338624,
345729,
},
["Carne Ondular"] = {
323913,
},
["Cordelâmina"] = {
323914,
},
["Firmeza dos Testados"] = {
323915,
},
["Emissão Sulfúrica"] = {
323916,
324263,
347684,
},
["A Lista"] = {
323917,
},
["Dedos em Formação"] = {
323918,
324463,
},
["Mastigadores Rangentes"] = {
323919,
324242,
},
["Aviso Prévio"] = {
323920,
432804,
},
["Pele Magnífica de Emeni"] = {
323921,
328210,
},
["Litonato Portando Lata de Ânima"] = {
323922,
},
["Zagaia Fura-asa"] = {
323925,
},
["Teleporte para Jardim de Ardena"] = {
323933,
324002,
},
["Iniciar Conversa"] = {
323934,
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
323956,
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
323959,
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
["Morte de um Progenitor"] = {
323995,
},
["Raio de Tigre Potencializado"] = {
323999,
335913,
360829,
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
1259677,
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
["Portal de Ardena"] = {
324015,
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
["Frasco de Espírito de Equipe"] = {
324038,
},
["Carta de Negraluna de Indomável"] = {
324039,
},
["Borrifo de Espírito de Equipe"] = {
324040,
},
["Cosmetic - Cursed Ardenweald Druid State"] = {
324042,
},
["AI Cast - Ingredient Mixed [DNT]"] = {
324055,
},
["Lançar Quebraossos"] = {
324061,
},
["Duelo do Destino"] = {
324069,
324121,
338833,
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
["Duel of Fate Trigger"] = {
324076,
},
["Kill Credit: For Honor"] = {
324077,
324078,
},
["Summon Vol'jin (DNT)"] = {
324080,
324081,
},
["Coloração"] = {
324084,
353614,
},
["Resplendor Rutilante"] = {
324086,
324092,
325742,
325747,
325752,
327107,
337778,
372986,
},
["Kit de Armadura Desolado"] = {
324087,
},
["Kit de Armadura Desolada Pesada"] = {
324088,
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
["Marca do Inquisidor"] = {
324110,
},
["Ativar Caixote de Corretor"] = {
324111,
},
["Seta Perversa"] = {
324112,
326829,
338003,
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
["Veneno Bebido"] = {
324125,
},
["Brinde à sua Saúde!"] = {
324126,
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
324143,
325788,
325862,
335931,
343714,
},
["[DNT] Ping Kleia 02"] = {
324144,
},
["Disparo Esfolador"] = {
324149,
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
["Marca do Esfolador"] = {
324156,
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
["Chave do Andar 26"] = {
324179,
},
["Chave do Andar 31"] = {
324180,
},
["Chave do Andar 36"] = {
324181,
},
["Chave do Andar 41"] = {
324182,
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
324209,
324211,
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
324220,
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
["Door of Shadows Cosmetic Dissolve In"] = {
324235,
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
["Rejuvenescer Verdejante"] = {
324262,
428715,
428716,
428721,
428730,
},
["Porta das Sombras (Chegada)"] = {
324265,
336934,
},
["Summon Shadra (DNT)"] = {
324267,
324268,
},
["Porta das Sombras (Partida)"] = {
324269,
},
["Semente de Ânima Amadurecida"] = {
324273,
324274,
},
["[DNT] Crown and Seed Cosmetic"] = {
324275,
},
["[DNT] Vyraz Spawns Ping"] = {
324276,
},
["[DNT] Mining Maldraxxian Living Ore - Effects"] = {
324277,
},
["[DNT] Purify Armor Pieces"] = {
324278,
},
["[DNT] Marileth Ping"] = {
324279,
},
["Coletar Chama Eterna"] = {
324280,
},
["Cela de Contenção"] = {
324281,
},
["Ossos Imbuídos em Visgo"] = {
324284,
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
324289,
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
["Grito Aterrador"] = {
324293,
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
324307,
324317,
},
["[DNT] Heirmir Ping"] = {
324313,
},
["Cajado Proscrito"] = {
324316,
324319,
},
["Ember Court: Owner Aura (Periodic) [DNT]"] = {
324318,
},
["Kill Credit [DNT]"] = {
324320,
334029,
334395,
338355,
338725,
338830,
339138,
345283,
345284,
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
371173,
371658,
372928,
372984,
373066,
374404,
377916,
378265,
379042,
382198,
382202,
382208,
382209,
382653,
382655,
382881,
382910,
383053,
383054,
383056,
383711,
383720,
383721,
384199,
385430,
385437,
385439,
385445,
385447,
385526,
386261,
387530,
388494,
390390,
398169,
398425,
398554,
398972,
399068,
399083,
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
401143,
401499,
404253,
404863,
404886,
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
420957,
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
453108,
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
463341,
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
472258,
472974,
472975,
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
1220630,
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
1237190,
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
1270789,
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
1286182,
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
["Ventos Ceifadores"] = {
324362,
324372,
},
["Perseguição Crepuscular"] = {
324367,
},
["Salva Atenuada"] = {
324368,
324369,
324370,
342654,
},
["Rolo de Corda"] = {
324371,
406461,
},
["Longevidade Alquímica"] = {
324375,
},
["Longevidade Culinária"] = {
324376,
},
["Foice Fria"] = {
324381,
},
["Espinhos Frígidos"] = {
324387,
324391,
},
["[DNT] Test Sound Anima Bastion Bolt"] = {
324389,
},
["Espinhos da Tumba"] = {
324390,
},
["Florete Equipado"] = {
324404,
},
["Energia Proibida"] = {
324409,
},
["[DNT] Eat Me"] = {
324410,
},
["Draining Essence (DNT)"] = {
324411,
324412,
335387,
335388,
335391,
335392,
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
["[DNT] Test Sound Anima Bastion Nova"] = {
324420,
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
["Pernas Cartilaginosas"] = {
324440,
324523,
},
["Pedra do Rimgresso"] = {
324441,
324547,
},
["[DNT] Test Sound Anima Bastion Channel Beam"] = {
324446,
},
["Talho Dilacerador"] = {
324447,
},
["Manifestar Morte"] = {
324449,
324514,
},
["Barda de Couro Desolado"] = {
324454,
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
327465,
327472,
327473,
327475,
327482,
327485,
327493,
328467,
328470,
328471,
328472,
329340,
338007,
338009,
338012,
338013,
339331,
339332,
339333,
339334,
343394,
343395,
343396,
344414,
346585,
},
["PARA: Grupo 2"] = {
324476,
},
["Lança Carregada de Ânima"] = {
324483,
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
324667,
324740,
326242,
326243,
332865,
333420,
333421,
333422,
342771,
342772,
448506,
448570,
448613,
450132,
453036,
453037,
453068,
453069,
},
["[DNT] Summon: Famu the Infinite"] = {
324507,
324508,
},
["Marcha Preênsil"] = {
324509,
324510,
324512,
324517,
},
["Potencialização de Osso Inscrito com Runas"] = {
324516,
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
459022,
459024,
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
340612,
346526,
346527,
346584,
346802,
},
["Libélumes no Barbante"] = {
324537,
324551,
330812,
343958,
359105,
},
["PARA: Sem Saída 4"] = {
324538,
},
["Na Provação"] = {
324539,
},
["Flechas de Ânima"] = {
324541,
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
["Harmonizar Pedra do Rimgresso"] = {
324545,
324559,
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
["História da Sibila Perdida"] = {
324554,
},
["Reverse Cast: Lost Sybille Ride [DNT]"] = {
324555,
},
["Credit - Dredger 1 (Cob)  Questioned Credit  [DNT]"] = {
324556,
},
["Teleport to Mad Duke's Parlor [DNT]"] = {
324558,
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
["História de Theotar"] = {
324573,
},
["História de Vulca"] = {
324576,
},
["Reverse Cast: Vulca Ride [DNT]"] = {
324577,
},
["Feitiço de Iniciante"] = {
324578,
},
["História de Truco e Treco"] = {
324582,
347809,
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
["Pisão Carregado"] = {
324608,
425149,
},
["Animar Arma"] = {
324609,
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
["Peste Debilitante"] = {
324652,
331238,
446475,
},
["Evocar Paragão da Humildade"] = {
324653,
},
["[DNT] Test Sound Anima Bastion Bolt Heavy"] = {
324654,
},
["[DNT] Kneel Stun"] = {
324655,
},
["Seta da Loucura"] = {
324657,
},
["[DNT] Ruiner Smash"] = {
324658,
},
["Flecha de Ânima"] = {
324661,
324664,
},
["Plasma Ionizado"] = {
324662,
},
["Descenço do Duque"] = {
324666,
},
["[DNT] Combat Tracker"] = {
324668,
376809,
},
["Manchinha de Chá"] = {
324669,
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
["Corrupção - Inércia Mortífera 1"] = {
324680,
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
324724,
337069,
344467,
344481,
344482,
344483,
344484,
344485,
347788,
},
["Obstinado"] = {
324725,
324728,
324734,
335303,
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
["Atributos Eternos"] = {
324773,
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
358933,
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
["Queimado pela Luz"] = {
324834,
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
["Decomposição Necrótica"] = {
324840,
324841,
395937,
395938,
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
["Emaranhamento de Arbusto Espinhoso"] = {
324859,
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
324876,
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
["Nutrir a Floresta"] = {
324914,
},
["Enviar Evento - Ta'eran"] = {
324916,
},
["Arremesso de Glóbulo"] = {
324920,
},
["Estouro de Espinheiro"] = {
324923,
325006,
325027,
341895,
341896,
341898,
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
["Nova Ascendida"] = {
325020,
325041,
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
325028,
325037,
325507,
325553,
335932,
361756,
440343,
},
["Da Carne"] = {
325029,
},
["Ilusão Frágil"] = {
325035,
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
["Investida da Caçada Selvagem"] = {
325065,
325296,
325303,
325304,
325305,
325321,
},
["Táticas da Caçada Selvagem"] = {
325066,
343594,
},
["Chifre da Caçada Selvagem"] = {
325067,
325268,
325270,
},
["Encarar seus Inimigos"] = {
325068,
325437,
372126,
372127,
},
["Técnicas de Afiação dos Vorkai"] = {
325072,
325485,
325486,
},
["Entrar em Formação"] = {
325073,
325443,
348392,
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
["[DNT] Test Sound Anima Bastion Nova Heavy"] = {
325079,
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
325117,
339073,
339100,
},
["Transfusão Profana"] = {
325118,
325203,
},
["Chama Valente"] = {
325119,
327131,
342543,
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
["Carrilhão de Untura"] = {
325142,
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
325190,
1263353,
1263641,
1263661,
1263667,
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
325184,
325186,
341130,
341136,
341183,
341230,
341249,
341285,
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
["Kill Credit - Freed Soul"] = {
325195,
},
["Evocar Chi-Ji, a Garça Vermelha"] = {
325197,
331645,
343818,
343820,
343821,
344035,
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
["Sopro Envolvente"] = {
325209,
358560,
},
["Invocar Chi-Ji, a Garça Vermelha"] = {
325211,
358522,
},
["Cerveja Pó de Osso"] = {
325216,
325217,
325218,
328296,
335937,
386274,
386275,
386276,
},
["Glifo de Destruição"] = {
325219,
325236,
325324,
325331,
325361,
},
["Cifra Caótica"] = {
325220,
},
["Injeção de Ânima"] = {
325223,
325224,
},
["Vazamento de Recipiente"] = {
325225,
327101,
327102,
},
["Detonação de Ânima"] = {
325226,
349999,
},
["Leque de Lâmina Venenosas"] = {
325230,
},
["[DNT] Vision"] = {
325231,
358840,
},
["Tiro de Ânima"] = {
325233,
},
["Tral'ruthen"] = {
325235,
},
["Breakable WAScrubbing 01 (Upper Only)"] = {
325237,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
