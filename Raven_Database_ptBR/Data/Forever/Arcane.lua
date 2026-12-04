local _, database = ...
if database.expansion ~= "Forever" or database.spellDataLoaded then return end

local spells = {
["Drenar Mana"] = {
17008,
17243,
17682,
},
["Polimorfia"] = {
118,
12824,
12825,
12826,
29124,
},
["Retardar"] = {
11436,
13747,
18972,
19137,
22356,
24415,
1240686,
1303350,
},
["Destravamento de Hadggar"] = {
10165,
10166,
},
["Dissipar Magia"] = {
19476,
21076,
},
["Estouro Arcano"] = {
568,
},
["Conjurar Comida"] = {
10144,
10145,
},
["Atenuar Magia"] = {
8450,
8451,
10173,
10174,
},
["Rejuvenescer"] = {
28722,
28723,
28724,
1219706,
1219707,
1219708,
},
["Regeneração"] = {
401417,
456485,
},
["Invisibilidade"] = {
23452,
1227700,
},
["Amplificar Magia"] = {
8455,
10169,
10170,
},
["Marca do Caçador"] = {
1130,
14323,
14324,
14325,
1213268,
},
["Explosão Arcana"] = {
1449,
1300992,
8437,
8438,
8439,
9433,
10201,
10202,
11975,
13745,
15253,
15453,
19712,
21073,
22271,
22460,
22938,
23413,
25679,
26192,
26643,
27989,
28450,
30096,
368186,
441454,
449907,
1231648,
1235421,
1241325,
1242252,
1294442,
1304398,
},
["Intelecto Arcano"] = {
10156,
10157,
16876,
364161,
},
["Escudo de Mana"] = {
1463,
8494,
8495,
10191,
10192,
10193,
17740,
17741,
412116,
412118,
412120,
412121,
412122,
412123,
},
["Salva"] = {
1510,
14294,
14295,
22908,
1279715,
1279719,
1279721,
},
["Sinalizador"] = {
1543,
1279692,
},
["Enfurecer"] = {
3019,
},
["Sumir"] = {
24699,
24700,
1234595,
},
["Lampejo"] = {
428865,
},
["Ressurreição"] = {
1294281,
},
["Contrafeitiço"] = {
15122,
19715,
20537,
20788,
1233255,
},
["Velocidade"] = {
23451,
23978,
1286345,
},
["Tiro Múltiplo"] = {
14443,
18651,
20735,
21390,
1286183,
},
["Remover Maldição"] = {
15729,
30281,
},
["Fogo Estelar"] = {
2912,
8949,
8950,
8951,
9875,
9876,
21668,
463285,
},
["Tiro Arcano"] = {
3044,
14281,
14282,
14283,
14284,
14285,
14286,
14287,
},
["Tiro Rápido"] = {
3045,
},
["Conjurar Jade de Mana"] = {
3552,
},
["Teleporte: Ventobravo"] = {
3561,
},
["Teleporte: Altaforja"] = {
3562,
},
["Teleporte: Cidade Baixa"] = {
3563,
},
["Teleporte: Darnassus"] = {
3565,
},
["Teleporte: Penhasco do Trovão"] = {
3566,
},
["Teleporte: Orgrimmar"] = {
3567,
},
["Evocar Espírito do Antigo"] = {
3652,
},
["Teleporte"] = {
20682,
},
["Tiro de Concussão"] = {
5116,
17174,
22914,
27634,
1236191,
},
["Mísseis Arcanos"] = {
7269,
7270,
8416,
8417,
8418,
8419,
10211,
10212,
10273,
10274,
15735,
15736,
15790,
15791,
22272,
22273,
25346,
31751,
1303498,
1303499,
},
["Toque de Cura"] = {
28848,
},
["Conjurar Água"] = {
10138,
10139,
10140,
},
["Armadura de Mago"] = {
6117,
22782,
22783,
},
["Olho de Águia"] = {
6197,
},
["Silêncio"] = {
1224125,
},
["Raio Polimórfico"] = {
6965,
},
["Expor Fraqueza"] = {
23577,
23578,
},
["Míssil Arcano"] = {
7268,
1308937,
},
["Rebotocar"] = {
27677,
},
["Onda Curativa Menor"] = {
28850,
},
["Alargar"] = {
24109,
},
["Fogo Lunar"] = {
8927,
8928,
8929,
9833,
9834,
9835,
15798,
20690,
21669,
22206,
23380,
24957,
27737,
429823,
1280468,
1316474,
1323651,
1331079,
},
["Conjurar Citrino de Mana"] = {
10053,
},
["Conjurar Rubi de Mana"] = {
10054,
},
["Invisibilidade Maior"] = {
10228,
16380,
},
["Fragmentos Estelares"] = {
10797,
19296,
19299,
19302,
19303,
19304,
19305,
22822,
22823,
27636,
},
["Impacto Arcano"] = {
10833,
16067,
22893,
22920,
22940,
24857,
42896,
400573,
400574,
400586,
1214029,
1239696,
1239697,
1239699,
1239700,
1300176,
1300177,
},
["Subterfúgio Arcano"] = {
11210,
},
["Concentração Arcana"] = {
11213,
11222,
17633,
},
["Mente Arcana"] = {
11232,
},
["Portal: Altaforja"] = {
11416,
},
["Portal: Orgrimmar"] = {
11417,
},
["Portal: Cidade Baixa"] = {
11418,
},
["Portal: Darnassus"] = {
11419,
},
["Portal: Penhasco do Trovão"] = {
11420,
},
["Bagata"] = {
457326,
},
["Debilitar"] = {
1240750,
},
["Poder Arcano"] = {
12042,
},
["Evocação"] = {
12051,
1303599,
},
["Abstração"] = {
12536,
16246,
},
["Esclarecimento"] = {
412324,
412325,
412326,
},
["Efeito de Cura Polimórfica"] = {
12939,
},
["Crescer"] = {
16711,
24244,
1266369,
},
["Reflexo Ígneo e Arcano"] = {
13022,
},
["Defeito"] = {
1241329,
},
["Precisão"] = {
29438,
},
["AOD"] = {
13716,
},
["Seta Arcana"] = {
13748,
13901,
15124,
15230,
15254,
15451,
15979,
20720,
20829,
25055,
1240682,
1241506,
1327506,
},
["Adrenalina"] = {
28753,
},
["Princesa Evoca Portal"] = {
13912,
},
["Tiro Distrativo"] = {
14274,
15629,
15630,
15631,
15632,
20736,
},
["Evocar"] = {
22995,
},
["Chama Lunar"] = {
15788,
},
["Evocar Veterano da Mão Negra"] = {
15792,
},
["Evocar Terrorista da Mão Negra"] = {
15794,
},
["Ataque de Nefarius 000"] = {
16070,
},
["Caos Cromático"] = {
16337,
},
["Seta Arcana Carregada"] = {
16570,
},
["Maldição de Shahram"] = {
16597,
},
["Vontade de Shahram"] = {
16598,
},
["Bênção de Shahram"] = {
16599,
},
["Poder de Shahram"] = {
16600,
},
["Punho de Shahram"] = {
16601,
},
["Shahram"] = {
16604,
16606,
},
["Beberagem Especial"] = {
16712,
},
["Fantasmagórico"] = {
16713,
440072,
441739,
1238358,
},
["Devorar Magia"] = {
17012,
},
["Resistir ao Arcano"] = {
17175,
},
["Evocar Espectro Ilusório"] = {
17231,
},
["Evocar Carabineiro Carmesim"] = {
17279,
},
["Dominação"] = {
17405,
1222581,
},
["Cajado do Feitor"] = {
17494,
},
["Proteção Arcana"] = {
21892,
1241695,
},
["Reduzir Custo de Mana - Arcano"] = {
17915,
},
["Ilusão Escarlate"] = {
17961,
},
["Resistir a Tudo"] = {
18114,
},
["Maldição do Centauro Vingativo"] = {
18159,
},
["Força de Arko'narin"] = {
18163,
},
["Regeneração Aumentada de Mana"] = {
18378,
18379,
20959,
21359,
21360,
21361,
21362,
21363,
21364,
21365,
21366,
21618,
21619,
21620,
21621,
21622,
21623,
21624,
21625,
21626,
21627,
21628,
21629,
21630,
21631,
21632,
21633,
21634,
21635,
21636,
21637,
21638,
21639,
21640,
21641,
21642,
21643,
21644,
23212,
23795,
25114,
25115,
26647,
},
["Impacto Apeador"] = {
18396,
},
["Contrafeitiço - Silenciado"] = {
18469,
1329552,
},
["Maldição de Hakkar"] = {
18502,
},
["Teleporte: Clareira da Lua"] = {
18960,
},
["Manto de Escama da Onyxia"] = {
22684,
},
["Aura de Tiro Certeiro"] = {
19506,
20905,
20906,
1299346,
1299348,
},
["Reflexo Sombrio e Gélido"] = {
19595,
},
["Maldição de Shazzrah"] = {
19713,
461343,
465194,
465195,
},
["Enfraquecer Magia"] = {
19714,
},
["Bomba Arcana"] = {
462664,
466283,
},
["Evocar Legionários Asa Negra"] = {
19824,
},
["Evocar Guardião de Nefarian"] = {
19829,
},
["Evocar Dragonetes Onyxianos"] = {
20171,
},
["Reflexão Mágica"] = {
20223,
20619,
},
["Chuva Estelar"] = {
20687,
26540,
429820,
439748,
439753,
439755,
439756,
449431,
457847,
1213250,
1271759,
1271898,
1286114,
1288390,
1294725,
1294728,
1300361,
},
["Escudo do Poder 500"] = {
20705,
},
["Sopro de Areia"] = {
20716,
20717,
},
["Dano de Espinhos +3"] = {
20886,
},
["Dano de Espinhos +2"] = {
20887,
},
["Dano de Espinhos +1"] = {
20888,
},
["Dano de Espinhos +4"] = {
20889,
},
["Reflexão Retorcida"] = {
21063,
},
["Escudo Danificador"] = {
21075,
},
["Intelecto Arcano Aprimorado"] = {
21088,
},
["Punição Retaliadora"] = {
21091,
},
["Fortitude Aprimorada"] = {
21093,
},
["Vontade de Ragnaros"] = {
21134,
},
["Vácuo Arcano"] = {
21147,
},
["Boneco Atirador"] = {
21912,
},
["Desaparecimento do Boneco de Bugitranca"] = {
21934,
},
["Marca do Escolhido"] = {
21970,
},
["Concentração de Vento Etéreo"] = {
22008,
},
["Escudo Elemental"] = {
22277,
22278,
22279,
22280,
22281,
},
["Poder da Linhagem: Bronze"] = {
22642,
},
["Brilhante (Vermelho)"] = {
22518,
},
["Brilhante (Azul)"] = {
22576,
},
["Brilhante (Verde)"] = {
22577,
463004,
},
["Brilhante (Preto)"] = {
22578,
},
["Brilhante (Laranja)"] = {
22579,
},
["Brilhante (Amarelo)"] = {
22580,
},
["Brilhante (Roxo)"] = {
22581,
},
["Chamado de Eskhandar"] = {
22648,
461990,
},
["Evocar Eskhandar"] = {
22649,
463512,
},
["Elemental Arcano"] = {
22697,
},
["Evocar Erupções de Mana"] = {
22939,
},
["Portal de Immol'thar"] = {
22950,
},
["Portal de Shazzrah"] = {
23138,
23139,
461344,
},
["Suplício da Linhagem: Bronze"] = {
23170,
},
["Parar o Tempo"] = {
23171,
367699,
367701,
367719,
},
["Copy of Increased Mana Regen"] = {
23211,
},
["Lapso de Tempo"] = {
23310,
23312,
},
["Polimorfia Selvagem"] = {
23603,
402686,
},
["Detonação Arcana"] = {
23722,
467447,
},
["Vontade de Hakkar"] = {
24178,
},
["Servant of Hakkar DND"] = {
24184,
},
["Resistência ao Arcano"] = {
27540,
1215514,
},
["Fantasia de Pirata"] = {
24708,
24709,
},
["Fantasia de Ninja"] = {
24710,
24711,
},
["Fantasia de Gnomo Leproso"] = {
24712,
24713,
},
["Travessura"] = {
24753,
},
["Fantasia de Esqueleto"] = {
24723,
},
["Fantasia de Morcego"] = {
24732,
},
["Fantasia de Fantasma"] = {
24735,
24736,
},
["Fantasia de Fogo-fátuo"] = {
24740,
470868,
},
["Travessuras ou Gostosuras"] = {
24755,
},
["Regeneração Aumentada de Mana e Vida"] = {
25116,
},
["Erupção Arcana"] = {
25672,
},
["Evocar Manalévolo"] = {
25681,
25682,
25683,
},
["Evocar Manalévolos"] = {
25684,
},
["Disjunção Mística"] = {
25768,
},
["Impacto de Feitiço"] = {
25907,
1214279,
},
["Desertor"] = {
26013,
},
["Escavar"] = {
26381,
},
["Sussuros de C'Thun"] = {
26195,
26197,
26198,
26258,
26259,
},
["Copy of Moonfire"] = {
26386,
},
["Brilhante (Sem Cor)"] = {
26388,
26390,
},
["Feriado – Casquete de Teleporte Lunar: Ventobravo"] = {
26406,
},
["Feriado – Casquete de Teleporte: Altaforja"] = {
26408,
},
["Feriado – Casquete de Teleporte Lunar: Darnassus"] = {
26409,
},
["Feriado – Casquete de Teleporte Lunar: Cidade Baixa"] = {
26410,
},
["Feriado – Casquete de Teleporte Lunar: Penhasco do Trovão"] = {
26412,
},
["Feriado – Casquete de Teleporte Lunar: Orgrimmar"] = {
26414,
},
["Feriado – Teleporte: Clareira da Lua"] = {
26448,
},
["Feriado – Teleporte Lunar: Darnassus"] = {
26450,
},
["Feriado – Teleporte: Clareira da Lua (si próprio)"] = {
26451,
},
["Feriado – Teleporte Lunar: Altaforja"] = {
26452,
},
["Feriado – Teleporte Lunar: Orgrimmar"] = {
26453,
},
["Feriado – Teleporte Lunar: Ventobravo"] = {
26454,
},
["Feriado – Teleporte Lunar: Penhasco do Trovão"] = {
26455,
},
["Feriado – Teleporte Lunar: Cidade Baixa"] = {
26456,
},
["Redução de Mana em 3%"] = {
27514,
},
["Infusão Cromática"] = {
27675,
},
["A Tempestade Furiosa"] = {
449934,
},
["Mana Súbito"] = {
27777,
},
["Recompensa da Natureza"] = {
27782,
27783,
27784,
27798,
},
["Copy of Portal: Undercity"] = {
28146,
},
["Polimorfia pela Culatra"] = {
28406,
},
["Visão Fantasma"] = {
28469,
},
["Ceifar Alma"] = {
28679,
},
["Abraço da Viúva"] = {
28732,
},
["Não Está Lá"] = {
28762,
},
["Transformed"] = {
29001,
29002,
29003,
},
["Glowy (iCoke Promotion)"] = {
29042,
},
["Domínio dos Elementos"] = {
29077,
},
["Litopele Simulado"] = {
29154,
},
["Absorção Mágica"] = {
29441,
},
["Você é um Zumbi!"] = {
43869,
},
["Guiar Veículo"] = {
57346,
438487,
1251232,
},
["Morte do Zumbi"] = {
61454,
},
["Sopro Bronze"] = {
366995,
367001,
367004,
367009,
},
["Aceleração Temporal"] = {
367756,
367792,
},
["Seta Bronze"] = {
367788,
367795,
367796,
},
["Putrefação Arcana"] = {
370099,
},
["Estilhaçamento Ilusório"] = {
370148,
1214777,
1214871,
},
["Runa da Fortuna"] = {
370603,
384135,
},
["Salva de Mísseis"] = {
400589,
467409,
1326083,
},
["Salva Arcana"] = {
400610,
},
["Foco Temporal"] = {
400735,
},
["Cura Cronomântica"] = {
401405,
433455,
},
["Regeneração Rápida"] = {
401460,
},
["Retroceder Tempo"] = {
401462,
},
["Chama Viva"] = {
401556,
401558,
},
["Polimorfia Curada"] = {
402010,
418334,
},
["Seta do Caos"] = {
403629,
},
["Carga das Profundezas"] = {
403680,
403683,
404805,
404806,
},
["Eclipse"] = {
408248,
},
["Estado Onírico"] = {
408258,
},
["Cadáver Explodido"] = {
409423,
},
["Camuflagem Fajuta"] = {
411993,
},
["Remover Maldição Superior"] = {
412113,
},
["Regeneração em Massa"] = {
412510,
},
["Seta de Gelo Mágico"] = {
412532,
},
["Em Harmonia"] = {
1259691,
},
["Pedra Lunar Atingida por Fogo Lunar"] = {
415003,
},
["Desenergizada"] = {
415004,
},
["Energizada"] = {
415005,
},
["Surto Estelar"] = {
417157,
1280472,
},
["Brilhante (Olhos Pretos e Vermelhos)"] = {
420710,
},
["Miragem do Deserto"] = {
420818,
},
["Miragem"] = {
420825,
1231629,
1231633,
},
["Lampejo da Miragem"] = {
420843,
},
["Caminho Sem Passos"] = {
421063,
421084,
},
["Surto Arcano"] = {
425124,
},
["Preservação Cronostática"] = {
436516,
436517,
443369,
},
["Seta Incendiária"] = {
428878,
},
["Anomalia Temporal"] = {
428885,
428888,
428895,
},
["Talismã de Escama Cambiante"] = {
429340,
},
["Regeneração Aumentada de Mana e Acerto de Feitiço"] = {
430406,
},
["Causalidade Emaranhada"] = {
432069,
},
["Carregado"] = {
1270842,
},
["Desmantelar"] = {
435467,
},
["Conjurar Patuás da Compreensão"] = {
435849,
},
["Talismã Sangue de Tigre"] = {
436377,
},
["Protocolo de Defesa: Tchau"] = {
436534,
},
["Transformação de Piloto do Meca (Vermelho)"] = {
438505,
},
["Transformação de Piloto do Meca (Azul)"] = {
438602,
},
["Transformação de Piloto do Meca (Verde)"] = {
438603,
},
["Transformação de Piloto do Meca (Cinza)"] = {
438604,
},
["Desmanchar"] = {
442206,
},
["Conjurar Água do Oceano"] = {
443635,
},
["Concha Prismática"] = {
445801,
},
["Míssil Lampejante"] = {
448809,
},
["Rugido do Sonho"] = {
446706,
},
["Águas Revivescentes"] = {
446783,
446785,
446786,
446792,
},
["Dispel Shadows (DNT)"] = {
449010,
},
["Ideia Inesperada"] = {
450554,
},
["Ataque Decisivo"] = {
455987,
455989,
457191,
457612,
461330,
},
["Pisada do Trovão"] = {
455991,
457614,
459290,
},
["Esmagamento Crescente"] = {
455994,
457613,
461352,
},
["Abnegado"] = {
456399,
},
["Fim das Eras"] = {
456463,
1234320,
},
["Faces Desfeitas"] = {
456549,
},
["Devastação do Destruidor"] = {
461761,
462160,
462222,
462224,
462225,
462226,
},
["Nova Etérea"] = {
460401,
},
["Chamado do Cão-magma"] = {
461267,
},
["S03 - Item - T2 - Druida - Bônus de Restauração de 2P"] = {
467099,
},
["Percepção Arcana"] = {
467404,
},
["Nulificação do Simulacro"] = {
468466,
},
["Ecos da Traição"] = {
468784,
},
["Evocando"] = {
1221575,
},
["DNT"] = {
1321337,
1321339,
1321343,
1302207,
1305122,
1305137,
1307660,
1307667,
1308019,
1309013,
},
["Cronorrecuperação"] = {
1218699,
},
["Presas Espectrais"] = {
1220836,
},
["Teia Amaldiçoada"] = {
1220843,
1220844,
1220845,
},
["Portal"] = {
1221051,
},
["Sinalizador Encantado"] = {
1221416,
},
["Ataque Soporífico"] = {
1231614,
},
["Soporífico"] = {
1231616,
},
["Ambição"] = {
1232043,
},
["Convergência Letal"] = {
1232244,
},
["Lento"] = {
1236220,
},
["Drenar Vitalidade"] = {
1240738,
},
["Expelindo Mana"] = {
1240921,
1240938,
},
["Cascata Arcana"] = {
1241359,
},
["Impacto Focal"] = {
1241501,
1241514,
},
["Mana Aprisionadora"] = {
1241515,
1241523,
1241524,
},
["Transfusão"] = {
1242163,
},
["Energia Eterna"] = {
1249119,
},
["Santuário dos Shen'dorei"] = {
1253151,
},
["Bafo Imundo"] = {
1253722,
},
["Golpe Total"] = {
1256138,
1256139,
1256140,
1256141,
1256142,
1256143,
1256144,
1256145,
1256146,
1256147,
1256148,
},
["Salvando Filião Brisardente"] = {
1258428,
1258429,
1258446,
},
["Estouro de Mana"] = {
1259243,
},
["Coalescência de Mana"] = {
1259246,
},
["Ler Meridiano"] = {
1259705,
},
["Carregar Cervo"] = {
1260626,
1260639,
1260686,
},
["Mana Sifonado"] = {
1263284,
},
["Erupção de Mana"] = {
1263333,
},
["Poder Antigo"] = {
1265634,
},
["Inchado de Poder"] = {
1269428,
},
["Portal: Valanaar"] = {
1269466,
},
["Fogo da Lua"] = {
1270650,
},
["Decomposição Lunar"] = {
1270803,
},
["Expulsão Lunar"] = {
1270830,
},
["Ventilação Lunar"] = {
1271100,
},
["Marca Lunar"] = {
1271351,
1294888,
},
["Estrela em Colapso"] = {
1271357,
1271414,
},
["Baluarte Astral"] = {
1271632,
},
["Ira Arcana"] = {
1280471,
1326079,
1326080,
1326081,
1326082,
},
["Chamado Lunar"] = {
1280530,
},
["Traçado Lunar"] = {
1280533,
},
["Golpe Lunar"] = {
1280540,
},
["Mandado Real"] = {
1288015,
1288016,
1288020,
1288021,
1288024,
},
["Baluarte Umbrático"] = {
1288387,
},
["Cascata Lunar"] = {
1288388,
1294848,
},
["Bombardeio Lunar"] = {
1288389,
1288391,
1288392,
},
["Feixe Luzidio"] = {
1288490,
1300821,
},
["Fraqueza Astral"] = {
1289131,
},
["Portal Arcano"] = {
1290875,
},
["Bênção de Aviana da Pena"] = {
1292399,
},
["Percepção do Arquimago"] = {
1293736,
},
["Sombreador"] = {
1293760,
},
["Guarda"] = {
1294331,
},
["Kit de Sobrevivência de Aviação"] = {
1294674,
},
["Sufusão Lunar"] = {
1294683,
1294684,
1300678,
},
["Sufusão Umbrática"] = {
1294690,
},
["Olho da Influência"] = {
1297082,
},
["Teleporte: Dalaran"] = {
1297659,
1308652,
},
["[DNT] TEST - DELETE - Increased Mana Regen"] = {
1297685,
},
["Muitos"] = {
1298533,
},
["Brilhante (Cavalo de Guerra Morto-vivo)"] = {
1298750,
},
["Sem Paciência"] = {
1300140,
},
["Umbraluna"] = {
1300438,
},
["Efusão Lunar"] = {
1300844,
1300846,
},
["Saturação Lunar"] = {
1300875,
},
["Mente Drenada"] = {
1302206,
},
["Força Imbuída"] = {
1302247,
},
["Mente Talhada"] = {
1302342,
},
["Mágica Proibida"] = {
1302360,
},
["Evocar Manícolo"] = {
1304455,
},
["Astraea's Promise UNUSED"] = {
1306691,
},
["Raiva Lunar"] = {
1306794,
1306811,
},
["Prisma da Dualidade"] = {
1308132,
},
["Evocar Ajudante Arcano"] = {
1267189,
},
["DpT Passivo"] = {
1315859,
},
["Modificar Chance de Acerto de Feitiço da Criatura"] = {
1319206,
},
["Lua Crescente"] = {
1319378,
},
["Modificar Aceleração da Criatura"] = {
1319446,
},
["Vácuo de Mana"] = {
1324282,
},
["Caminhada Arcana"] = {
1324306,
},
["Papagaiomorfo"] = {
1300996,
},
["Fúria Arcana"] = {
1301001,
},
["Evocar Aparição Arcana"] = {
1301011,
},
["Encolhido"] = {
1301019,
},
["Maldição do Querenoso"] = {
1301023,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
