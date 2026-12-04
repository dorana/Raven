local _, database = ...
if database.expansion ~= "Forever" or database.spellDataLoaded then return end

local spells = {
["Death Touch"] = {
5,
},
["Nevasca"] = {
10,
6141,
},
["Drenar Mana"] = {
5138,
6226,
1292706,
},
["Palavra de Poder: Escudo"] = {
17,
592,
600,
3747,
6065,
6066,
},
["Atordoar"] = {
56,
17308,
23454,
436473,
461579,
461628,
},
["Sprint (TEST)"] = {
47,
},
["Punhalada pelas Costas"] = {
25300,
},
["Aceleração"] = {
65,
13494,
13533,
14824,
14825,
14826,
14827,
14828,
14829,
21165,
29413,
29414,
29415,
29416,
29417,
29418,
460455,
},
["Invisibilidade Inferior"] = {
66,
3680,
20408,
},
["Golpe Heroico"] = {
25286,
},
["Aleijar"] = {
89,
18381,
},
["Desmembrar"] = {
1324687,
},
["Passo Temporal"] = {
463001,
1221794,
},
["Correntes de Gelo"] = {
113,
512,
},
["Seta de Gelo"] = {
116,
205,
837,
7322,
13439,
25304,
1293790,
1298416,
},
["Polimorfia"] = {
28271,
28272,
434754,
},
["Nova Congelante"] = {
122,
865,
6131,
463448,
},
["Olho de Kilrogg"] = {
126,
},
["Pedra Mágica"] = {
1237152,
1237156,
1237159,
},
["Queda Lenta"] = {
130,
12438,
},
["Respiração Aquática"] = {
131,
7178,
11789,
1320643,
1324752,
},
["Detectar Invisibilidade"] = {
132,
2970,
},
["Bola de Fogo"] = {
133,
143,
145,
3140,
10578,
13438,
15662,
16413,
16415,
18082,
18199,
18796,
21159,
21162,
25306,
460342,
1299850,
},
["Curar Ajudante"] = {
18386,
},
["Renovar"] = {
139,
6074,
6075,
6076,
6077,
6078,
25315,
},
["Armadura Gélida"] = {
7300,
7301,
},
["Corrupção"] = {
172,
6222,
6223,
13530,
16985,
17510,
18088,
18656,
25311,
},
["Retardar"] = {
246,
6146,
},
["Evocar Esqueleto"] = {
17490,
},
["Area Death (TEST)"] = {
265,
},
["Escudo de Raios"] = {
324,
325,
905,
945,
},
["Onda Curativa"] = {
332,
547,
913,
939,
959,
25357,
},
["Raízes Enredantes"] = {
339,
1062,
5195,
5196,
9852,
9853,
},
["Imolação"] = {
707,
1094,
2941,
21142,
25309,
460335,
1316865,
},
["Provocar"] = {
355,
},
["Expurgar"] = {
370,
},
["Raio"] = {
403,
529,
548,
915,
943,
13482,
13527,
14119,
18081,
18089,
19874,
23592,
434842,
1292679,
1292851,
},
["Cadeia de Raios"] = {
421,
16921,
21179,
461686,
461687,
463641,
463946,
468671,
},
["Bebida"] = {
430,
431,
432,
1133,
1135,
1137,
22734,
24355,
29007,
},
["Comida"] = {
433,
434,
435,
1127,
1129,
1131,
2639,
5004,
5007,
6410,
7737,
10256,
24005,
24707,
24869,
25660,
29008,
29073,
470362,
470369,
1225769,
1225771,
1225772,
},
["Restaurar Mana"] = {
437,
438,
2023,
11903,
17530,
17531,
21395,
21396,
},
["Poção de Cura"] = {
439,
440,
441,
2024,
4042,
17534,
450106,
450107,
},
["Cavalo Castanho"] = {
458,
},
["Lobo Cinza"] = {
459,
},
["Aura de Devoção"] = {
17232,
},
["Espinhos"] = {
467,
782,
1075,
15438,
1213813,
1213816,
1292039,
1312955,
},
["Garanhão Branco"] = {
468,
16083,
},
["Garanhão Preto"] = {
470,
},
["Garanhão Baio"] = {
471,
16082,
},
["Cavalo Tobiano"] = {
472,
},
["Deixar Escapar"] = {
5917,
},
["Remover Maldição Inferior"] = {
475,
},
["Escudo Gélido"] = {
476,
490,
6642,
},
["Elemental da Água"] = {
481,
766,
},
["Destravamento de Hadggar"] = {
491,
857,
1302297,
},
["Proteção Divina"] = {
498,
5573,
},
["Armadura de Gelo"] = {
7302,
7320,
},
["Lobo Fantasma"] = {
519,
2645,
},
["Curar Veneno"] = {
526,
26677,
},
["Dissipar Magia"] = {
527,
988,
16908,
},
["Curar Doença"] = {
528,
2870,
},
["Encantar (Possuir)"] = {
530,
},
["Vontade Obstinada"] = {
533,
575,
910,
},
["Impacto Derretido"] = {
534,
561,
900,
924,
952,
},
["Força Imortal"] = {
537,
567,
},
["Anular Doença"] = {
2871,
},
["Resistência ao Fogo"] = {
541,
4057,
},
["Proteção contra Fogo"] = {
543,
},
["Andar sobre a Água"] = {
546,
11319,
1299351,
},
["Anular Veneno"] = {
550,
},
["Abolir Doença"] = {
552,
},
["Revocação Astral"] = {
556,
},
["Armadura Espiritual"] = {
560,
902,
},
["Redenção"] = {
574,
7328,
},
["Lobo Preto"] = {
578,
},
["Lobo Vermelho"] = {
579,
16080,
},
["Lobo Silvestre Grande"] = {
580,
},
["Lobo Invernal"] = {
581,
},
["Punição"] = {
591,
598,
984,
1004,
6060,
1299631,
},
["Desvanecer"] = {
1292765,
},
["Conjurar Comida"] = {
587,
597,
990,
6129,
8736,
28612,
},
["Fogo Interior"] = {
588,
602,
1006,
},
["Palavra Sombria: Dor"] = {
589,
594,
970,
992,
2767,
},
["Prece de Cura"] = {
596,
996,
25316,
},
["Ruína do Destino"] = {
603,
},
["Atenuar Magia"] = {
604,
},
["Controle Mental"] = {
605,
},
["Putrefação da Mente"] = {
606,
},
["Punição Sagrada"] = {
13519,
1326019,
},
["Cura Inferior"] = {
2052,
2053,
},
["Palavra Sombria: Deixar Escapar"] = {
614,
999,
},
["Selo do Poder"] = {
626,
653,
662,
},
["Luz Sagrada"] = {
639,
647,
1026,
1042,
3472,
25292,
},
["Escudo Divino"] = {
642,
1020,
},
["Sangue Fervente"] = {
650,
655,
661,
},
["Criar Pedra de Vida Maior"] = {
657,
},
["Medo"] = {
5782,
6213,
6215,
},
["Elixir de Defesa Menor"] = {
673,
},
["Desarmar"] = {
11879,
13534,
},
["Seta Sombria"] = {
695,
705,
1088,
7617,
7619,
13440,
13480,
14106,
16408,
16409,
16784,
17483,
18138,
18205,
18211,
18214,
18217,
25307,
29626,
467740,
1292155,
1292158,
1293407,
1305398,
1312438,
},
["Pele de Demônio"] = {
696,
},
["Evocar Diabrete"] = {
1366,
},
["Drenar Vida"] = {
689,
699,
709,
16375,
16414,
18084,
18815,
21170,
24585,
26693,
29155,
446317,
461683,
461684,
468184,
1213862,
1213874,
1214208,
1220711,
},
["Evocar Caçador Vil"] = {
8176,
8712,
8717,
},
["Criar Pedra da Alma"] = {
693,
},
["Evocar Emissário do Caos"] = {
1385,
7728,
9221,
9222,
25112,
},
["Sono"] = {
700,
1090,
3069,
9160,
448572,
461324,
},
["Seta de Fogo"] = {
9233,
13441,
13442,
15599,
18086,
18112,
18833,
20270,
20312,
20313,
20314,
20315,
20316,
23267,
461695,
1292152,
1293980,
1300753,
1322295,
},
["Maldição da Fraqueza"] = {
702,
1108,
6205,
8552,
},
["Armadura Demoníaca"] = {
706,
1086,
},
["Evocar Súcubo"] = {
1403,
8674,
9223,
9224,
},
["Evocar Íncubo"] = {
366881,
366894,
366902,
},
["Tranquilidade"] = {
740,
461718,
},
["Veneno"] = {
8313,
13518,
16400,
16401,
17511,
18077,
18197,
18203,
18208,
21952,
1291663,
1309315,
1317583,
},
["Primeiros Socorros"] = {
746,
1159,
3267,
3268,
7926,
7927,
10838,
10839,
18608,
18610,
23567,
23568,
23569,
23696,
24412,
24413,
24414,
30020,
470345,
1290863,
1290865,
1290867,
},
["Funil de Vida"] = {
755,
3698,
3699,
3700,
},
["Pedra de Fogo"] = {
758,
17945,
17947,
17949,
},
["Conjurar Ágata de Mana"] = {
759,
},
["Fogo Feérico"] = {
770,
778,
1070,
13424,
13752,
},
["Dilacerar"] = {
13318,
14118,
16403,
16406,
17153,
17504,
18075,
18078,
18200,
18202,
21949,
1294426,
1300787,
1320824,
},
["Rejuvenescer"] = {
774,
1058,
1430,
2090,
8070,
25299,
},
["Abolir Magia"] = {
776,
},
["Fuga Divina"] = {
789,
},
["Fervor"] = {
806,
},
["Fogueira Básica"] = {
1307227,
},
["Resistência"] = {
2380,
11364,
},
["Meditação"] = {
1248756,
},
["Destemor"] = {
12733,
},
["Chá Verde"] = {
833,
},
["Armadura Inferior"] = {
834,
},
["Patuá das Marés"] = {
835,
},
["Forma Etérea"] = {
842,
3559,
},
["Polimorfia: Ovelha"] = {
851,
},
["Selo da Retidão"] = {
864,
3093,
3094,
},
["Exorcismo"] = {
879,
5614,
5615,
},
["Invisibilidade"] = {
885,
11392,
440505,
},
["Criar Poção Fervorosa"] = {
898,
},
["Trovoada"] = {
926,
6343,
13532,
},
["Defesa Sagrada"] = {
936,
},
["Bomba Psíquica"] = {
950,
},
["Revocação Astral em Grupo"] = {
967,
},
["Proteção Sagrada"] = {
973,
7245,
17545,
},
["Proteção Sombria"] = {
976,
7242,
17548,
},
["Ruína da Agonia"] = {
980,
1014,
6217,
},
["Palavra Sombria: Estontear"] = {
1003,
3086,
},
["Amplificar Magia"] = {
1008,
},
["Bênção de Proteção"] = {
1022,
5599,
},
["Selo da Fúria"] = {
1037,
},
["Sacrificar"] = {
20381,
20382,
20383,
20384,
20385,
20386,
},
["Funil de Mana"] = {
1101,
},
["Selo da Sabedoria"] = {
1105,
3713,
7327,
},
["Inferno"] = {
1122,
},
["Marca do Indomado"] = {
1126,
5232,
5234,
6756,
},
["Proteção de Cristal"] = {
1138,
15233,
},
["Olho Frio"] = {
1139,
},
["Purificar"] = {
1152,
},
["Palavra de Poder: Fortitude"] = {
1244,
1245,
2791,
},
["Conversão de Vida"] = {
1454,
1455,
1456,
},
["Inteligência Arcana"] = {
1459,
23028,
},
["Intelecto Arcano"] = {
1460,
1461,
},
["Espírito Incandescente"] = {
3693,
},
["Domar Fera"] = {
1277794,
1278028,
1278029,
},
["Carregando"] = {
1538,
349858,
1223679,
},
["Estonteado"] = {
13496,
},
["Enfurecer"] = {
12686,
446327,
},
["Levitar"] = {
1706,
},
["Maldição de Línguas"] = {
1714,
},
["Furtividade"] = {
460228,
473544,
1300180,
},
["Impacto do Foguete"] = {
1940,
},
["Lampejo"] = {
1953,
},
["Finta"] = {
25302,
},
["Picada de Serpente"] = {
25295,
},
["Ressurreição"] = {
2006,
2010,
},
["Espírito Ancestral"] = {
2008,
},
["Cura"] = {
2054,
2055,
6063,
6064,
10577,
14053,
1317424,
},
["Cura Maior"] = {
2060,
25314,
},
["Totem Calcinante"] = {
8200,
},
["Visão da Mente"] = {
2096,
},
["Eviscerar"] = {
31016,
},
["Golpe Flamejante"] = {
2120,
2121,
18816,
},
["Congelamento"] = {
18799,
27867,
},
["Impacto de Fogo"] = {
2136,
2137,
2138,
29644,
461896,
1314069,
1316039,
},
["Contrafeitiço"] = {
2139,
29443,
},
["Manto de Inverno Leve"] = {
2156,
},
["Botas de Inverno Leves"] = {
2157,
},
["Botas de Couro de Qualidade"] = {
2158,
},
["Gibão de Couro Branco"] = {
2163,
},
["Luvas de Couro de Qualidade"] = {
2164,
},
["Túnica de Couro Escuro"] = {
2169,
},
["Elixir de Agilidade Inferior"] = {
2333,
},
["Elixir de Fortitude Menor"] = {
2334,
},
["Poção de Rapidez"] = {
2335,
},
["Tisana de Línguas"] = {
2336,
2365,
},
["Santuário"] = {
22850,
463105,
},
["Criar Pedra Mágica"] = {
2362,
},
["Força Inferior"] = {
2367,
},
["Poção de Rejuvenescimento"] = {
2370,
22729,
},
["Agilidade Menor"] = {
2374,
},
["Pontos de Vida"] = {
2378,
3593,
},
["Velocidade"] = {
2379,
14530,
22863,
462149,
1213972,
},
["Resistance (OLD)"] = {
2381,
},
["Veste de Linho Vermelha"] = {
2389,
},
["Veste Cinza de Lã"] = {
2403,
},
["Pancada Atordoante"] = {
15283,
},
["Empadão de Fígado de Goretusco"] = {
2542,
},
["Ensopado de Cerro Oeste"] = {
2543,
},
["Pinça de Caranguejo Cozida"] = {
2545,
},
["Gulache de Cristarrubra"] = {
2547,
},
["Costelinhas Suínas Suculentas"] = {
2548,
},
["Kebab Temperado de Lobo"] = {
2549,
},
["Cozinheiro Perito"] = {
19886,
},
["Afiar Lâmina"] = {
2828,
},
["Choque"] = {
2606,
2607,
2608,
2609,
2610,
26415,
1213355,
},
["Tempestade de Raios"] = {
3087,
3088,
3214,
},
["Peitoral Rúnico de Cobre"] = {
2667,
},
["Braçadeiras Rústicas de Bronze"] = {
2671,
},
["Peitoral de Bronze Prateado"] = {
2673,
},
["Arrebentar"] = {
1218360,
},
["Remover Maldição"] = {
2782,
3750,
},
["Costelinhas de Javali na Cerveja"] = {
2795,
},
["Ira Sagrada"] = {
2812,
},
["Veneno Mortal"] = {
2823,
},
["Veneno Mortal II"] = {
2824,
},
["DONOTREUSE"] = {
2826,
2827,
},
["Afiar Lâmina II"] = {
2829,
},
["Afiar Lâmina III"] = {
2830,
},
["Armadura +8, Vigor +1"] = {
2831,
},
["Armadura +16, Vigor +2"] = {
2832,
1254738,
},
["Kit de Armadura Pesada"] = {
2833,
},
["Esconjurar Morto-vivo"] = {
2878,
5627,
},
["Abolir Veneno"] = {
2893,
14253,
},
["Fogo Estelar"] = {
25298,
},
["Escudo de Fogo"] = {
11350,
20322,
20323,
20324,
20326,
20327,
},
["Calcinar"] = {
1291568,
},
["Maldição de Galvão"] = {
13524,
},
["Melhorar Arma Contundente"] = {
3112,
},
["Melhorar Arma Contundente II"] = {
3113,
},
["Melhorar Arma Contundente III"] = {
3114,
},
["Agilidade"] = {
3160,
8115,
8116,
8117,
11328,
12174,
},
["Força"] = {
3164,
8118,
8119,
8120,
12179,
},
["Intelecto Inferior"] = {
3166,
},
["Intelecto"] = {
8096,
8097,
8098,
12176,
},
["Invulnerabilidade"] = {
3169,
},
["Elixir de Sangue de Troll Menor"] = {
3219,
},
["Poção Menor de Resistência à Magia"] = {
3172,
},
["Poção Antiveneno"] = {
3174,
},
["Poção de Invulnerabilidade Limitada"] = {
3175,
},
["Elixir de Sangue de Troll Inferior"] = {
3222,
},
["Elixir de Força de Ogro"] = {
3188,
},
["Convocar Espírito"] = {
3218,
},
["Armadura"] = {
3220,
8091,
8094,
8095,
11349,
12175,
},
["Elixir de Sangue de Troll"] = {
3223,
3451,
},
["Elixir de Agilidade Menor"] = {
3230,
},
["QAEnchant Cloak +3 Agility"] = {
3231,
},
["Forma de Carniçal"] = {
1220560,
},
["Punhal Mortal de Bronze"] = {
3295,
},
["Martelo Potente de Ferro"] = {
3297,
},
["Colete Encadeado de Cobre"] = {
3321,
},
["Manoplas de Cobre com Gemas"] = {
3325,
},
["Omoplatas de Bronze Prateado"] = {
3330,
},
["Botas Verdes de Ferro"] = {
3334,
},
["Manoplas Verdes de Ferro"] = {
3336,
},
["Açoite Flamejante"] = {
27656,
462385,
},
["Evocar Grifo de Montaria"] = {
3363,
},
["Abrindo"] = {
3366,
6249,
6658,
6802,
8917,
21248,
21288,
461679,
463320,
},
["Bife de Crocolisco"] = {
3370,
},
["Chouriço"] = {
3371,
},
["Sopa de Barbatana de Murloc"] = {
3372,
},
["Bobó de Crocolisco"] = {
3373,
},
["Omelete Curiosamente Saboroso"] = {
3376,
},
["Bolo de Aranha Pegajoso"] = {
3377,
},
["Surra"] = {
21919,
},
["Veneno Corrosivo"] = {
13526,
1292657,
},
["Filé de Ursão"] = {
3397,
},
["Costeletas Picantes de Leão"] = {
3398,
},
["Bife Saboroso de Leão"] = {
3399,
},
["Caldo Reconfortante de Tartaruga"] = {
3400,
},
["Runa de Abertura"] = {
3407,
},
["Veneno Debilitante"] = {
3408,
11202,
},
["Óleo de Sombra"] = {
3449,
3594,
},
["Elixir de Fortitude Inferior"] = {
3450,
},
["Tisana de Detectar Invisibilidade Inferior"] = {
3453,
},
["Óleo Gélido"] = {
3454,
3595,
},
["Espada Curta de Ferro Temperado"] = {
3492,
},
["Espada Viperina de Jade"] = {
3493,
},
["Malho de Ferro Maciço"] = {
3494,
},
["Destruidor de Ferro Dourado"] = {
3495,
},
["Espada Larga de Lunaço"] = {
3496,
439128,
},
["Lâmina do Tigre de Gelo"] = {
3497,
},
["Machado Sólido de Ferro"] = {
3498,
},
["Machado Crescente das Sombras"] = {
3500,
},
["Coifa de Escama Dourada"] = {
3503,
439126,
},
["Omoplatas Verdes de Ferro"] = {
3504,
},
["Omoplatas de Escama Dourada"] = {
3505,
439130,
},
["Perneiras de Escama Dourada"] = {
3507,
439132,
},
["Corselete de Escama Dourada"] = {
3511,
439124,
},
["Botas de Aço Polido"] = {
3513,
},
["Botas de Escama Dourada"] = {
3515,
439122,
},
["Bênção da Fonte Sagrada"] = {
3591,
},
["Curar Enfermidades"] = {
3592,
},
["Libertação de Yennikan"] = {
3607,
},
["Destravar Pé do Maury"] = {
3670,
},
["Concentrando"] = {
3678,
},
["Selo da Desforra"] = {
3694,
3695,
},
["Tormento"] = {
20317,
20377,
20378,
20379,
20380,
446390,
450109,
},
["Presa de Gahz'rilla"] = {
3742,
},
["Bolsa de Lã Verde"] = {
3758,
},
["Colete de Couro do Montanhista"] = {
3762,
},
["Luvas de Couro Escuro"] = {
3765,
},
["Cinto do Montanhista"] = {
3767,
},
["Omoplatas de Couro Escuro"] = {
3769,
},
["Luvas Barbarescas"] = {
3771,
},
["Armadura de Couro Verde"] = {
3772,
},
["Armadura do Guardião"] = {
3773,
},
["Cinto do Guardião"] = {
3775,
439112,
},
["Braçadeiras de Couro do Guardião"] = {
3777,
439110,
1255052,
},
["Cinto de Couro Rematado de Gemas"] = {
3778,
},
["Cinto Barbaresco"] = {
3779,
},
["Nuvem de Veneno"] = {
11790,
435169,
},
["Manto Pesado de Lã"] = {
3844,
},
["Botas de Lã Vermelhas"] = {
3847,
},
["Omoplatas Reforçadas de Linho"] = {
3849,
},
["Calças da Fênix"] = {
3851,
},
["Luvas de Seda Lazúli"] = {
3854,
},
["Sapatilhas de Seda de Aranha"] = {
3856,
},
["Capucho do Encantador"] = {
3857,
439102,
},
["Capuz das Sombras"] = {
3858,
},
["Botas do Encantador"] = {
3860,
439097,
},
["Manto Gelado"] = {
3862,
},
["Cinto da Aranha"] = {
3863,
},
["Cinto das Estrelas"] = {
3864,
},
["Luvas da Fênix"] = {
3868,
},
["Camisa Amarela Berrante"] = {
3869,
},
["Camisa de Seda Preta"] = {
3870,
},
["Camisa Luxuosa de Seda Roxa"] = {
3872,
},
["Camisa Preta do Espadachim"] = {
3873,
},
["Dinamite Grosseira"] = {
4054,
},
["Bomba Grosseira de Cobre"] = {
4064,
},
["Esquilo Mecânico"] = {
3928,
4055,
},
["Dinamite Granulosa"] = {
4061,
},
["Boneco-alvo"] = {
4071,
},
["Carga Pequena de Cequatrum"] = {
3933,
4056,
},
["Bomba Grande de Cobre"] = {
4065,
},
["Cano de Atirar Feito com Carinho"] = {
3939,
},
["Óculos Sombrios"] = {
3940,
},
["Bomba Pequena de Bronze"] = {
4066,
},
["Defletor de Chamas"] = {
3944,
},
["Dinamite Pesada"] = {
4062,
},
["Bomba Grande de Bronze"] = {
4067,
},
["Rebotocador Menor"] = {
3952,
},
["Rifle Miraluna"] = {
3954,
},
["Ovelha Explosiva"] = {
4074,
},
["Defletor de Gelo"] = {
3957,
},
["Raio Abotocador"] = {
3959,
},
["Morteiro Portátil de Bronze"] = {
3960,
},
["Granada de Ferro"] = {
4068,
},
["Boneco-alvo Avançado"] = {
4072,
},
["Monóculo do Artífice"] = {
3966,
},
["Bomba Grande de Ferro"] = {
4069,
},
["Mina Terrestre Goblínica"] = {
3968,
4100,
},
["Dragonete Mecânico"] = {
3969,
4073,
23076,
},
["Dispositivo Ocultador Gnômico"] = {
3971,
},
["Carga Grande de Cequatrum"] = {
3972,
4075,
},
["Mira Rudimentar"] = {
3974,
},
["Mira Padrão"] = {
3975,
},
["Mira de Precisão"] = {
3976,
3979,
},
["Abotocar"] = {
4060,
},
["Resistência ao Gelo"] = {
4077,
},
["Ceifa-colheitas Compacto"] = {
4078,
},
["Ocultação"] = {
4079,
},
["Asa de Urubu Grelhada"] = {
4094,
},
["Arnês de Pelego de Raptor"] = {
4096,
},
["Cinto de Pelego de Raptor"] = {
4097,
},
["Banir Exilado em Chamas"] = {
4130,
},
["Banir Exilado Vagalhante"] = {
4131,
},
["Banir Exilado Trovejante"] = {
4132,
},
["Evocar Myzrael"] = {
4141,
},
["Detectar Gemas Élficas"] = {
4152,
},
["Logro do Raptor"] = {
4318,
},
["Arremessar Rocha"] = {
23065,
},
["Ativando Defesas"] = {
4239,
},
["FEITIÇO de MISSÃO DE CHU"] = {
4506,
},
["Poção Descolorida de Cura Menor"] = {
4508,
1244863,
},
["Mudança de Fase"] = {
20329,
},
["Chuva de Fogo"] = {
5740,
6219,
},
["Escudopétreo"] = {
4941,
},
["Poção Inferior de Escudopétreo"] = {
4942,
},
["Evocar Dagun"] = {
4945,
},
["Quebrar Ferramenta"] = {
4954,
},
["Punho de Pedra"] = {
21951,
1294794,
},
["Criar Poção Fervorosa (Nova)"] = {
4960,
},
["Limpar Poço Casco Invernal"] = {
4975,
},
["Enchendo"] = {
4976,
6609,
6610,
6611,
6803,
16073,
16077,
18397,
25855,
1278974,
},
["Limpar Poço Chifre Troante"] = {
4977,
},
["Limpar Poço Juba Agreste"] = {
4978,
},
["Induzir Visão"] = {
4981,
},
["Investigando Pilar"] = {
4982,
},
["Purificação"] = {
4987,
17550,
450105,
1314297,
},
["Atirar"] = {
1225481,
},
["Malte do Trovão"] = {
5020,
},
["Cerveja Trogg"] = {
5021,
},
["Fugir"] = {
5024,
},
["Rompimento"] = {
5099,
},
["Estouro de Esporos"] = {
5100,
},
["Absorver Pancada"] = {
5102,
},
["Abrindo Baú de Butim"] = {
5107,
},
["Bomba de Clarão"] = {
5134,
8243,
},
["Detonar"] = {
5140,
},
["Mísseis Arcanos"] = {
5143,
5144,
5145,
25345,
},
["Reviver Ratoupeira"] = {
5161,
},
["Colher Ovo de Silitídeo"] = {
5166,
},
["Disfarce Défias"] = {
5169,
},
["Ira"] = {
5177,
5178,
5179,
5180,
6780,
18104,
},
["Toque de Cura"] = {
5186,
5187,
5188,
5189,
6778,
25297,
},
["Plantar Sementes"] = {
5206,
1282398,
1282736,
1282737,
1282738,
},
["Respiração Subaquática"] = {
1316928,
},
["Brado de Batalha"] = {
25289,
},
["Bolsa de Pelego de Kodo"] = {
5244,
},
["Cervaforte"] = {
5257,
},
["Máscara de Pirata dos Mares do Sul"] = {
5264,
},
["Disfarce de Trogg Lascapedra"] = {
5265,
},
["Disfarce da Camarilha"] = {
5266,
},
["Disfarce de Teurgo de Dalaran"] = {
5267,
},
["Disfarce de Anão Ferro Negro"] = {
5268,
},
["Pena de Raptor"] = {
5316,
},
["Totem de Torrente Curativa"] = {
8201,
},
["Reabastecer Mana"] = {
5405,
10052,
10057,
10058,
18385,
},
["Reabastecer Mana II"] = {
9253,
},
["Cutilar Armadura"] = {
15280,
},
["Detectar Demônios"] = {
5500,
},
["Detectar Morto-vivo"] = {
5502,
11389,
},
["Conjurar Água"] = {
5504,
5505,
5506,
6127,
468766,
},
["Imune a Enraizar/Lerdeza/Atordoamento"] = {
5579,
},
["Fúria do Charcal"] = {
5665,
},
["Evocar Muscoide"] = {
5666,
},
["Totem Fonte de Mana"] = {
24854,
1300667,
},
["Fôlego Interminável"] = {
5697,
},
["Criar Pedra de Vida"] = {
5699,
6202,
},
["Pedra de Vida"] = {
5720,
23472,
23473,
},
["Pedra de Vida Maior"] = {
5723,
23474,
23475,
},
["Veneno Entorpecente"] = {
5761,
439464,
439505,
},
["Criar Bacia de Vidência"] = {
5809,
9489,
},
["Poder Ígneo"] = {
7844,
},
["Poder Gélido"] = {
21920,
},
["Poder Sombrio"] = {
11474,
},
["Cerveja Aguada"] = {
5909,
},
["Poder Sagrado"] = {
1310077,
},
["Evocar Sabre Fantasma"] = {
6084,
},
["Ponche de Raptor"] = {
6114,
},
["Gelado"] = {
16927,
},
["Proteção contra Gelo"] = {
28609,
},
["Visão Distante"] = {
6196,
},
["Proteção contra Sombra"] = {
6229,
28610,
},
["Incineração"] = {
6234,
},
["Forma do Espreitaluna"] = {
6298,
},
["Disparar Canhão"] = {
6250,
17199,
},
["Evocar Canhão Escarlate"] = {
6251,
1300668,
},
["Pedra de Vida Menor"] = {
6262,
23468,
23469,
},
["Pedra de Vida Inferior"] = {
6263,
23470,
23471,
},
["Mofo Gradativo"] = {
18289,
},
["Encantar: Labareda Abrasadora"] = {
6296,
},
["Pacto de Sangue"] = {
20318,
20319,
20320,
20321,
20397,
},
["Feitiço de Pergaminho Divinatório"] = {
6310,
},
["Proteção contra Medo"] = {
6346,
},
["Sedução"] = {
20407,
},
["Beijo Reconfortante"] = {
20403,
20404,
20405,
20406,
},
["Forma de Pelurso"] = {
6405,
1214179,
},
["Kebab Kaldorei de Aranha"] = {
6412,
},
["Escondidinho de Escorpídeo"] = {
6413,
},
["Carne Assada de Kodo"] = {
6414,
},
["Filé de Farnesim"] = {
6415,
},
["Ensopado de Moa"] = {
6416,
},
["Ensopado de Ratoupeira"] = {
6417,
},
["Rabo de Lagarto Crocante"] = {
6418,
},
["Carne Magra de Caça"] = {
6419,
},
["QAEnchant Cloak +10 Shadow Resistance"] = {
6476,
},
["Ensopado de Marisco"] = {
6501,
},
["Detectar Invisibilidade Inferior"] = {
6512,
},
["Martelo Iridescente"] = {
6518,
},
["Destrancando"] = {
6527,
10738,
1277271,
},
["Abrindo o Baú do Bento"] = {
6529,
},
["Murro"] = {
13491,
},
["Revanche"] = {
25288,
},
["Raiva"] = {
6612,
9174,
},
["Grande Raiva"] = {
6613,
},
["Ação Desimpedida"] = {
6615,
},
["Poção de Raiva"] = {
6617,
},
["Poção Grande de Raiva"] = {
6618,
},
["Colocar Vaporizador Tóxico"] = {
6620,
},
["Poção de Ação Desimpedida"] = {
6624,
},
["Instalar Carga de NG-5 (Azul)"] = {
6626,
},
["Detonação Remota"] = {
6627,
6656,
},
["Instalar Carga de NG-5 (Vermelho)"] = {
6630,
},
["Égua Alazã"] = {
6648,
},
["Toxina Instantânea"] = {
6650,
6651,
},
["Lobo Hediondo"] = {
6653,
},
["Lobo Marrom"] = {
6654,
},
["Fogos de Artifício Vermelhos"] = {
6668,
23066,
},
["Bolsa de Linho Vermelha"] = {
6686,
},
["Bolsa Vermelha de Lã"] = {
6688,
},
["Vestes de Arcana"] = {
6692,
},
["Mochila de Seda Verde"] = {
6693,
},
["Mochila de Seda Preta"] = {
6695,
},
["Cinto de Escama de Murloc"] = {
6702,
},
["Peitoral de Escama de Murloc"] = {
6703,
},
["Armadura Grossa de Murloc"] = {
6704,
},
["Braçadeiras de Escama de Murloc"] = {
6705,
},
["Colocar Carcaça de Leão"] = {
6717,
},
["Luz de Eluna"] = {
6724,
},
["Silêncio"] = {
18278,
1293654,
},
["Cogumelo Venenoso"] = {
6727,
},
["Febre Festeira"] = {
6758,
},
["Carneiro Cinza"] = {
6777,
},
["Extinguindo"] = {
6805,
},
["Força da Pedra"] = {
12731,
},
["Carneiro Preto"] = {
6896,
17461,
},
["Carneiro Azul"] = {
6897,
},
["Carneiro Branco"] = {
6898,
},
["Carneiro Marrom"] = {
6899,
},
["Ataque de Espirro"] = {
6902,
},
["Evocar Fungafuça"] = {
6918,
},
["Bênção do Sacrifício"] = {
6940,
},
["Conexão de Câmera Gnômica"] = {
6974,
},
["Conexão de Câmera Goblínica"] = {
7023,
},
["Toalhinha Úmida"] = {
7108,
},
["Ilusão Passivo"] = {
469985,
},
["Calças de Couro de Qualidade"] = {
7133,
},
["Perneiras Barbarescas"] = {
7149,
},
["Manto do Guardião"] = {
7153,
},
["Poção Maior de Cura"] = {
1244434,
},
["Farpa para Demossauro"] = {
7211,
},
["Torresmo de Marisco Gigante"] = {
7213,
},
["Esporas de Mithril"] = {
9783,
9964,
},
["Espigão de Escudo de Ferro"] = {
7216,
7221,
},
["Contrapeso de Arma"] = {
7218,
},
["Imune a Desarmar"] = {
7219,
469348,
},
["Corrente de Arma"] = {
7220,
},
["Contrapeso de Ferro"] = {
7222,
},
["Corrente de Arma de Aço"] = {
7224,
},
["Proteção Ígnea"] = {
7233,
12561,
17543,
29432,
1220538,
},
["Proteção Gélida"] = {
7239,
17544,
},
["Proteção Natural"] = {
7254,
17546,
},
["Poção de Proteção contra o Sagrado"] = {
7255,
},
["Poção de Proteção contra a Sombra"] = {
7256,
},
["Poção de Proteção contra o Fogo"] = {
7257,
},
["Poção de Proteção contra o Gelo"] = {
7258,
},
["Poção de Proteção contra a Natureza"] = {
7259,
},
["Soprar Chifre Maraudino"] = {
7285,
},
["Food (TEST)"] = {
7291,
},
["Aura da Retribuição"] = {
420998,
},
["Rebotocar"] = {
18805,
23064,
},
["Brilho Ígneo"] = {
7363,
},
["Acender Tocha"] = {
7364,
369463,
1235777,
},
["Óleo de Fígado de Peixe"] = {
7396,
},
["Teste de Afiar Lâmina"] = {
7407,
},
["Encantamento Reduzido de Vigor - Braçadeiras"] = {
7418,
},
["Encantamento Reduzido de Vigor - Torso"] = {
7420,
},
["Encantamento Menor de Absorção - Torso"] = {
7426,
},
["Encantamento Menor de Desviar - Braçadeiras"] = {
7428,
},
["Encantamento Menor de Intelecto - Torso"] = {
7443,
},
["Imbuir Espírito Menor - Torso"] = {
7451,
},
["Encantamento Menor de Resistência - Manto"] = {
7454,
},
["Encantamento Menor de Vigor - Braçadeiras"] = {
7457,
},
["Espírito Aumentado 05"] = {
7499,
},
["Colete Vermelho de Linho"] = {
7629,
},
["Colete Azul de Linho"] = {
7630,
},
["Veste Azul de Linho"] = {
7633,
},
["Veste de Lã Verde"] = {
7636,
},
["Jardineira Azul"] = {
7639,
},
["Veste do Grandioso Adepto"] = {
7643,
},
["Poção de Boanerges"] = {
7669,
},
["Adicionar Dano de Fogo: Arma 02"] = {
7711,
468168,
468170,
},
["Adicionar Dano de Fogo: Arma 04"] = {
7721,
},
["Pescador Perito"] = {
19889,
},
["Encantamento Menor de Impacto - Arma de 2M"] = {
7745,
},
["Encantamento Inferior de Vigor - Torso"] = {
7748,
},
["Peixinho Brilhante"] = {
7751,
},
["Cavala Deslizapele"] = {
7752,
},
["Pargo-da-lama Bocalonga"] = {
7753,
},
["Delícia de Farnesim Lacustre"] = {
7754,
},
["Bagre de Suíças Cerdosas"] = {
7755,
},
["Encantamento Menor de Espírito - Braçadeiras"] = {
7766,
},
["Encantamento Menor de Proteção – Manto"] = {
7771,
},
["Encantamento Inferior de Intelecto - Torso"] = {
7776,
},
["Encantamento Menor de Agilidade - Braçadeiras"] = {
7779,
},
["Encantamento Menor de Força - Braçadeiras"] = {
7782,
},
["Encantamento Menor de Matador de Feras - Arma"] = {
7786,
},
["Encantamento Menor de Ataque - Arma"] = {
7788,
},
["Encantamento Inferior de Intelecto - Arma de 2M"] = {
7793,
},
["Açoite da Dor"] = {
20398,
20399,
20400,
20401,
20402,
},
["Albacora Arco-íris"] = {
7827,
},
["Bacalhau Escama-de-pedra"] = {
7828,
},
["Velocidade de Nado"] = {
7840,
},
["Vigor"] = {
8099,
8100,
8101,
12178,
},
["Encantamento de Vigor - Torso"] = {
7857,
},
["Encantamento Inferior de Espírito - Braçadeiras"] = {
7859,
},
["Encantamento Inferior de Resistência ao Fogo - Manto"] = {
7861,
},
["Encantamento Menor de Vigor - Botas"] = {
7863,
},
["Encantamento Menor de Agilidade - Botas"] = {
7867,
},
["Camisa Azul Estilosa"] = {
7892,
},
["Camisa Verde Estilosa"] = {
7893,
},
["Capturar Espírito"] = {
7914,
},
["Socorrista Perito"] = {
19903,
},
["Bandagem Grossa de Seda"] = {
7929,
},
["Antipeçonha"] = {
7932,
},
["Antipeçonha Forte"] = {
7933,
7935,
},
["Manto de Escama Anormal"] = {
7953,
},
["Luvas de Escama Anormal"] = {
7954,
},
["Cinto de Escama Anormal"] = {
7955,
},
["Colocando Pingente"] = {
8001,
},
["Onda Curativa Menor"] = {
28849,
},
["Choque Flamejante"] = {
29228,
},
["Peixe Anormal"] = {
8063,
},
["Totem Litopele"] = {
8199,
},
["Totem da Força da Terra"] = {
25361,
},
["MIçanga Brilhosa"] = {
8087,
},
["Reptantes"] = {
8088,
},
["Pega-peixes Aquadinâmico"] = {
8089,
},
["Iscas Brilhantes"] = {
8090,
},
["Espírito"] = {
8112,
8113,
8114,
12177,
},
["Caminho da Defesa"] = {
8121,
},
["Zelo"] = {
8191,
},
["Vislumbre de Sapta"] = {
8202,
8898,
8899,
8900,
},
["Alargar"] = {
8212,
},
["Delícia de Peixe Anormal"] = {
8213,
8238,
},
["Elixir de Crescimento Gigantesco"] = {
8240,
},
["Bagata Vodu"] = {
8277,
},
["Detecção de Furtividade"] = {
12608,
},
["Comando do Fungafuça"] = {
8283,
},
["Ilusão de Visgo Perm."] = {
8299,
},
["Armadilha"] = {
8312,
},
["Ilusão de Súcubo Perm."] = {
8315,
},
["Colete Brilho da Lua"] = {
8322,
},
["Ilusão de Caçador HE Perm."] = {
8324,
},
["Dinamite Taca-fácil"] = {
8331,
8339,
23000,
},
["Desfibrilar"] = {
8342,
22999,
435532,
},
["Controle Remoto Universal"] = {
8344,
},
["Bênção de Julie"] = {
8348,
},
["Explorar Fraqueza"] = {
470497,
},
["Ilusão de Vulto Perm."] = {
8357,
},
["Ilusão de Dragonete Sonhador Perm."] = {
8360,
},
["Corrente de Altaforja"] = {
8366,
},
["Peitoral de Altaforja"] = {
8367,
},
["Manoplas de Altaforja"] = {
8368,
},
["QAEnchant Gloves +5 Mining"] = {
8375,
},
["Sabre-de-gelo Listrado"] = {
8394,
},
["Raptor Esmeralda"] = {
8395,
},
["Luz de Uther"] = {
8397,
},
["Abrindo Caixa-forte"] = {
8517,
},
["Peixescópio Aquadinâmico"] = {
8532,
},
["Símbolo da Vida"] = {
8593,
},
["Ovo Assado com Ervas"] = {
8604,
},
["Carne de Urso Defumada"] = {
8607,
},
["Esfolamento"] = {
1300763,
},
["Caminho do Berserker"] = {
8616,
},
["Veneno Instantâneo"] = {
8679,
},
["Veneno Instantâneo II"] = {
8686,
},
["Veneno Instantâneo III"] = {
8688,
},
["Pedra de Regresso"] = {
8690,
1315212,
},
["Veneno Entorpecente II"] = {
8693,
},
["Velocidade de Nado 15"] = {
8747,
},
["Botas da Escuridão"] = {
8778,
},
["Mãos das Trevas"] = {
8780,
},
["Luvas da Fé Verdadeira"] = {
8782,
},
["Armadura de Seda Verde"] = {
8784,
},
["Manto de Seda Lazúli"] = {
8786,
},
["Manto de Seda Carmesim"] = {
8789,
},
["Omoplatas de Seda Carmesim"] = {
8793,
439093,
},
["Omoplatas Lazúli"] = {
8795,
},
["Cinto de Seda Terreno"] = {
8797,
},
["Veste de Seda Carmesim"] = {
8802,
439085,
},
["Totem da Graça do Ar"] = {
25359,
},
["Dobrando Osso de Canela"] = {
8856,
},
["Botas-foguete Goblínicas"] = {
8892,
8895,
},
["Purificação Sagrada"] = {
8913,
},
["Encher Frasco de Jennea"] = {
8919,
},
["Fogo Lunar"] = {
8921,
8924,
8925,
8926,
},
["Recrescimento"] = {
8936,
},
["Cavalo Descarnado"] = {
8980,
},
["Encher Frasco de Denya"] = {
9052,
},
["Criar Feixe de Totens Cascasseca"] = {
9055,
},
["Calças de Couro Rústico"] = {
9064,
},
["Manto de Dragonete Negro"] = {
9070,
},
["Luvas de Dragonete Vermelho"] = {
9072,
},
["Salva de Setas Sombrias"] = {
1314274,
},
["Criar Cofre de Contenção"] = {
9082,
},
["Verme Come-carne"] = {
9092,
},
["Cantochão da Manifestação"] = {
9095,
},
["Arrombamento 5"] = {
9133,
},
["Luvas do Herborista"] = {
9146,
},
["Omoplatas Terrenas de Couro"] = {
9147,
},
["Luvas do Surrupiador"] = {
9148,
},
["Luvas Terrenas Pesadas"] = {
9149,
},
["Autocura"] = {
9163,
},
["Remover Selo"] = {
9172,
},
["Velocidade de Corrida"] = {
9175,
},
["Fenda Sagrada"] = {
9176,
},
["Perneiras de Couro Crepuscular"] = {
9195,
},
["Armadura de Dragonete Verde"] = {
9197,
},
["Braçadeiras de Dragonete Verde"] = {
9202,
},
["Botas Crepusculares"] = {
9207,
},
["Botas Velozes"] = {
9208,
},
["Reabastecer Mana I"] = {
9252,
},
["Controle Remoto Universal Gnômico"] = {
9269,
},
["Cabo de Chupeta Goblínico"] = {
9273,
},
["Colocando Armadilha de Urso"] = {
9437,
},
["Restaurar Energia"] = {
9512,
},
["Chá de Cardo"] = {
9513,
},
["Evocar Hiena de Caça"] = {
9515,
1293501,
},
["Chamas Calcinantes"] = {
1227369,
},
["Cajado Chave de Uldaman"] = {
9577,
},
["Amostra de Água"] = {
9583,
9584,
9586,
1269692,
1276954,
1277050,
1277112,
},
["Unir Medalhão com Bastão"] = {
9594,
},
["Unir Bastão com Medalhão"] = {
9595,
},
["Tornado de Aço"] = {
9632,
1231547,
},
["Canal de Taumaturgia"] = {
9712,
},
["Imunidade a Enraizamento"] = {
9774,
},
["Efeito Secundário Curar a Si 22"] = {
9778,
},
["Espigão de Escudo de Mithril"] = {
9781,
9939,
},
["Praga"] = {
9796,
},
["Escudo Sagrado"] = {
9800,
},
["Golpe Fantasma"] = {
9806,
},
["Omoplatas de Ferro Barbarescas"] = {
9811,
},
["Peitoral de Ferro Barbaresco"] = {
9813,
},
["Elmo de Ferro Barbaresco"] = {
9814,
},
["Botas de Ferro Barbarescas"] = {
9818,
},
["Luvas de Ferro Barbarescas"] = {
9820,
},
["Afiar Lâmina IV"] = {
9900,
},
["Melhorar Arma Contundente IV"] = {
9903,
},
["Calças Pesadas de Mithril"] = {
9933,
},
["Braçadeiras de Placa de Mithril"] = {
9937,
},
["Luvas de Placa de Mithril"] = {
9942,
},
["Calças Ornadas de Mithril"] = {
9945,
},
["Luvas Ornadas de Mithril"] = {
9950,
},
["Ombreiras Ornadas de Mithril"] = {
9952,
},
["Perneiras de Guerra Órquicas"] = {
9957,
},
["Omoplatas de Placa de Mithril"] = {
9966,
},
["Elmo Pesado de Mithril"] = {
9970,
},
["Peitoral Ornado de Mithril"] = {
9972,
},
["Louro Come o B.E.C.A."] = {
9976,
},
["Botas Ornadas de Mithril"] = {
9979,
},
["Elmo Ornado de Mithril"] = {
9980,
},
["Machado Azul Reluzente"] = {
9995,
},
["Lâmina Maléfica de Mithril"] = {
9997,
},
["Toque de Cura de Zanzil"] = {
10723,
},
["Florete Ofuscante de Mithril"] = {
10005,
},
["Martelo de Mithril Rúnico"] = {
10009,
},
["Estoque de Ébano"] = {
10013,
},
["Portal: Ventobravo"] = {
10059,
},
["Tempestade de Areia"] = {
446389,
451415,
},
["Sinalizdor"] = {
10113,
},
["Tolice de Arruela"] = {
10137,
},
["Kit de Armadura Grossa"] = {
10344,
},
["Pele de Basilisco"] = {
10351,
},
["Efeito do Biscoito do Scooby"] = {
10369,
},
["Lacerações"] = {
10370,
},
["Ferida Letal"] = {
10373,
16549,
18206,
21140,
467167,
1300185,
1305394,
},
["Sacrificar Fiandeira"] = {
10459,
},
["Chapéu Confortável de Couro"] = {
10490,
},
["Luvas de Escama de Tartaruga"] = {
10509,
439118,
},
["Omoplatas da Escapada Noturna"] = {
10516,
},
["Veste do Grande Vodu"] = {
10520,
439108,
},
["Peitoral Escorpídeo Resistente"] = {
10525,
},
["Omoplatas de Couro Silvestre"] = {
10529,
},
["Máscara do Grande Vodu"] = {
10531,
439105,
},
["Braçadeiras Escorpídeas Resistentes"] = {
10533,
},
["Luvas Escorpídeas Resistentes"] = {
10542,
},
["Colete de Couro Silvestre"] = {
10544,
},
["Capacete de Couro Silvestre"] = {
10546,
},
["Manto da Escapada Noturna"] = {
10550,
},
["Botas Escorpídeas Resistentes"] = {
10554,
},
["Calças do Grande Vodu"] = {
10560,
},
["Manto do Grande Vodu"] = {
10562,
},
["Omoplatas Escorpídeas Resistentes"] = {
10564,
},
["Botas de Couro Silvestre"] = {
10566,
},
["Perneiras Escorpídeas Resistentes"] = {
10568,
},
["Elmo Escorpídeo Resistente"] = {
10570,
},
["Perneiras de Couro Silvestre"] = {
10572,
},
["Manto de Couro Silvestre"] = {
10574,
},
["Libertar Patafúria"] = {
10617,
},
["Proteção Elemental"] = {
10618,
},
["Elmo Cabeça de Lobo"] = {
17768,
},
["Fúria das Eras"] = {
10667,
},
["Espírito de Javali"] = {
10668,
},
["Golpe do Escórpode"] = {
10669,
},
["Evocar Gato Bombaim"] = {
10673,
},
["Evocar Gato Crespo"] = {
10674,
},
["Evocar Tigrado Preto"] = {
10675,
},
["Evocar Tigrado Amarelo"] = {
10676,
},
["Evocar Gato Siamês"] = {
10677,
},
["Evocar Gato Tigrado Cinzento"] = {
10678,
},
["Evocar Gatinho Branco"] = {
10679,
},
["Evocar Cacatua"] = {
10680,
},
["Evocar Arara-jacinto"] = {
10682,
},
["Evocar Arara-da-asa-verde"] = {
10683,
},
["Evocar Senegal"] = {
10684,
},
["Evocar Galinha Ancona"] = {
10685,
},
["Evocar Galinha Selvagem"] = {
1295738,
},
["Evocar Barata"] = {
10688,
},
["Mente Infalível"] = {
10692,
},
["Dominação Espiritual"] = {
10693,
},
["Evocar Dragonetinho Negro"] = {
10695,
},
["Evocar Dragonetinho Lazúli"] = {
10696,
},
["Evocar Dragonetinho Carmesim"] = {
10697,
},
["Evocar Dragonetinho Esmeralda"] = {
10698,
},
["Evocar Dragonetinho Brônzeo"] = {
10699,
},
["Evocar Sapo dos Bosques"] = {
10703,
},
["Evocar Sapo Arborícola"] = {
10704,
},
["Evocar Coráquila"] = {
10705,
},
["Evocar Falcoruja"] = {
10706,
},
["Evocar Grande Coruja com Chifres"] = {
10707,
},
["Evocar Cão-da-pradaria Marrom"] = {
10709,
},
["Evocar Coelho-nevinhal"] = {
10711,
},
["Evocar Lebre Ártica"] = {
10712,
},
["Evocar Cobra-rei Preta"] = {
10714,
},
["Evocar Cobra Marrom"] = {
10716,
},
["Evocar Cobra Carmesim"] = {
10717,
},
["Criar Barrica do Weegli"] = {
10772,
},
["Pantera"] = {
10787,
},
["Leopardo"] = {
10788,
},
["Sabre-de-gelo Malhado"] = {
10789,
},
["Tigre"] = {
10790,
},
["Pantera Pintada"] = {
10792,
},
["Sabre-da-noite Listrado"] = {
10793,
},
["Raptor Marfim"] = {
10795,
17450,
436289,
},
["Raptor Turquesa"] = {
10796,
},
["Raptor Obsidiano"] = {
10798,
},
["Raptor Violeta"] = {
10799,
},
["Impacto Arcano"] = {
18091,
20883,
},
["Bandagem de Magitrama"] = {
10840,
},
["Sais Aromáticos Poderosos"] = {
10844,
10850,
},
["Socorrista Artífice"] = {
19902,
},
["Mecanostruz Vermelho"] = {
10873,
},
["Gancho"] = {
466329,
},
["Mecanostruz Azul"] = {
10969,
},
["Álcool Fraco"] = {
11007,
},
["Álcool Comum"] = {
11008,
},
["Álcool Forte"] = {
11009,
},
["Guarda de Zum'rah"] = {
1294255,
},
["Onda de Impacto"] = {
13018,
},
["Evocar Martelo de Ferreiro"] = {
11209,
},
["Contrafeitiço Aprimorado"] = {
24429,
},
["Agilidade Maior"] = {
11334,
},
["Veneno Instantâneo IV"] = {
11338,
},
["Veneno Instantâneo V"] = {
11339,
},
["Veneno Instantâneo VI"] = {
11340,
},
["Armadura Grande"] = {
11348,
},
["Veneno Mortal III"] = {
11355,
},
["Veneno Mortal IV"] = {
11356,
},
["Restauração"] = {
11359,
},
["Dádiva de Arthas"] = {
11371,
11466,
},
["Poção de Vinha Selvagem"] = {
11387,
11458,
},
["Elixir Arcano"] = {
11390,
},
["Intelecto Maior"] = {
11396,
},
["Veneno Entorpecente III"] = {
11399,
},
["Sino de Shay"] = {
11402,
},
["Visão de Sonho"] = {
11403,
},
["Força Maior"] = {
11405,
},
["Poção da Matança de Demônios"] = {
11406,
11477,
},
["Detectar Demônio"] = {
11407,
},
["Tocar Gongo de Zul'Farrak"] = {
11434,
},
["Criar Marreta de Zul'Farrak"] = {
11435,
},
["Abrindo Baú"] = {
11437,
},
["Juntar Fragmentos do Mapa"] = {
11438,
},
["Armadura de Ossos"] = {
19409,
},
["Tisana de Andar sobre a Água"] = {
11447,
},
["Poção de Resistência à Magia"] = {
11453,
},
["Cilindro Marchetado de Mithril"] = {
11454,
},
["Combustível de Foguete Goblínico"] = {
11456,
},
["Pedra Filosofal"] = {
11459,
},
["Poção de Invisibilidade"] = {
11464,
},
["Tisana de Visão de Sonhos"] = {
11468,
},
["Elixir de Força Maior"] = {
11472,
},
["Pigmento Fantasma"] = {
11473,
},
["Elixir de Poder Sombrio"] = {
11476,
},
["Transmutar: Ferro em Ouro"] = {
11479,
},
["Transmutar: Mithril em Veraprata"] = {
11480,
},
["Poção Superior de Cura"] = {
1244435,
},
["Frasco Vazio"] = {
11513,
},
["Abrindo Cofre"] = {
11535,
},
["Carregar Báculo de Equinex"] = {
11537,
},
["Fogos de Artifício Azuis"] = {
11540,
23067,
},
["Fogos de Artifício Verdes"] = {
11541,
23068,
},
["Fogos de Artifício de Centelhas Vermelhas"] = {
11542,
},
["Fogos de artifício vermelhos, brancos e azuis"] = {
11543,
},
["Fogos de Artifício da Rosa Amarela"] = {
11544,
},
["Cravar Pique de Nimboya Repleto"] = {
11547,
},
["Evocar Deusa Aranha"] = {
11548,
},
["Câmera Tartaruga Gammerita"] = {
11610,
},
["Álcool Potente"] = {
11629,
},
["Manoplas de Escama Dourada"] = {
11643,
439120,
},
["Chamado de Sul'Thraze"] = {
11654,
},
["Jang'thraze"] = {
11657,
},
["Sul'thraze"] = {
11658,
},
["Pedra de Vida Elevada"] = {
11732,
23476,
23477,
},
["Cavando em Busca de Cobalto"] = {
11757,
},
["Rabdomanceando"] = {
11758,
},
["Amostra de Basilisco"] = {
11759,
},
["Amostra de Hiena"] = {
11760,
},
["Amostra de Escorpídeo"] = {
11761,
},
["Puncionar Armadura"] = {
17315,
434837,
1293005,
},
["Abrindo Jaula"] = {
11792,
},
["Reativador do Gigafluxo Eletromagnético"] = {
11826,
},
["Evocar Edana Iragarra"] = {
11840,
},
["Capturar Arvoroso"] = {
11885,
},
["Capturar Coruscante"] = {
11886,
},
["Capturar Hipogrifo"] = {
11887,
},
["Capturar Dragoleta"] = {
11888,
},
["Capturar Gigante da Montanha"] = {
11889,
},
["Reparar a Lâmina dos Heróis"] = {
11923,
},
["Debilitar"] = {
462178,
},
["Detectar Gahz'ridian"] = {
11992,
},
["Chapéu do Almirante"] = {
12022,
12081,
},
["Poder Arcano"] = {
430952,
},
["Kilt Colorido"] = {
12047,
},
["Colete de Magitrama Vermelho"] = {
12056,
},
["Máscara Branca do Bandido"] = {
12059,
},
["Calças de Magitrama Vermelhas"] = {
12060,
},
["Calças de Tempestrama"] = {
12062,
},
["Luvas de Tempestrama"] = {
12063,
},
["Camisa Marcial Laranja"] = {
12064,
},
["Luvas de Magitrama Vermelhas"] = {
12066,
},
["Colete de Tempestrama"] = {
12068,
},
["Camisa de Magitrama Lavanda"] = {
12075,
},
["Omoplatas de Magitrama Vermelhas"] = {
12078,
},
["Camisa de Magitrama Rosa"] = {
12080,
},
["Bandana de Tempestrama"] = {
12083,
},
["Bandana de Magitrama Vermelha"] = {
12084,
},
["Camisa de Smoking"] = {
12085,
},
["Máscara de Umbratrama"] = {
12086,
},
["Omoplatas de Tempestrama"] = {
12087,
},
["Calças de Smoking"] = {
12089,
},
["Botas de Tempestrama"] = {
12090,
},
["Vestido de Noiva Branco"] = {
12091,
},
["Paletó de Smoking"] = {
12093,
},
["Espigão de Escudo"] = {
1308777,
},
["Evocar Echeyaki"] = {
12189,
},
["Evocar Ishamuhale"] = {
12199,
},
["Evocar Frango Mecânico"] = {
12243,
},
["Extinguir Chama Eterna"] = {
12253,
},
["Bafo de Onça"] = {
12257,
29388,
},
["Perneiras de Bronze Prateado"] = {
12259,
},
["Sinal de Fumaça do Xisto"] = {
12283,
},
["Cortar Tendão Aprimorado"] = {
24428,
},
["Kit de Desenho"] = {
12304,
},
["Despertar o Esfolador de Almas"] = {
12346,
},
["Ataque do Arrasa"] = {
12347,
},
["Detecção de Furtividade 15"] = {
12418,
},
["Dinamite Maciça"] = {
12419,
},
["Bomba de Fragmentação de Mithril"] = {
12421,
},
["Mira Letal"] = {
12459,
12597,
},
["Mira de Francoatirador"] = {
12460,
12620,
},
["Chamas da Retribuição"] = {
12534,
},
["Bomba de Alto-explosivo"] = {
12543,
},
["O Bombão"] = {
12562,
},
["Óculos Brilho-do-olhar"] = {
12587,
},
["Ultraóculos Olho de Gato"] = {
12607,
},
["Rifle de Mithril de Grosso Calibre"] = {
12614,
},
["Óculos de Poder Mágico Xtremo"] = {
12615,
},
["Manto Paraquedas"] = {
12616,
},
["Capacete das Profundezas"] = {
12617,
},
["Dragonete Mecânico de Mithril"] = {
12624,
23075,
1317985,
},
["Bandeira de Kadrak"] = {
12684,
},
["Evocar Espírito Guinchador"] = {
12699,
},
["Coletando Precipitação Radioativa"] = {
12709,
},
["Morteiro Goblínico"] = {
13237,
451714,
},
["Capacete de Mineração Goblínico"] = {
12717,
},
["Capacete de Operário Goblínico"] = {
12718,
},
["Encher Ovo de Hakkar"] = {
12735,
},
["Bomba Bombada"] = {
12754,
},
["Distribuidor de Bombas Goblínico"] = {
12755,
1317483,
},
["Capacete-foguete Goblínico"] = {
12758,
},
["Raio Gnômico da Morte"] = {
12759,
13278,
},
["Carga Sapadora Goblínica"] = {
12760,
13241,
},
["Nuvem da Essência Encadeada"] = {
12766,
},
["Coletar Amostra de Poça de Maré nº 1"] = {
12802,
},
["Coletar Amostra de Poça de Maré nº 2"] = {
12805,
},
["Coletar Amostra de Poça de Maré nº 3"] = {
12806,
},
["Coletar Amostra de Poça de Maré nº 4"] = {
12808,
},
["Soltem os Cães"] = {
12851,
},
["Visão ao Longe"] = {
12883,
25247,
},
["Óculos Gnômicos"] = {
12897,
},
["Raio Gnômico Encolhedor"] = {
12899,
1317286,
},
["Projetor Gnômico Redomático"] = {
12902,
},
["Cinto Gnômico de Prevenção de Ferimentos"] = {
12903,
},
["Botas-foguete Gnômicas"] = {
12905,
13141,
},
["Frango de Batalha Gnômico"] = {
12906,
23133,
1317479,
},
["Casquete Gnômico de Controle Mental"] = {
12907,
13180,
},
["Pistola Dragônica Goblínica"] = {
12908,
13183,
},
["Maldição Vil"] = {
12938,
},
["Raio Encolhedor"] = {
13006,
},
["Chamado do Dragão"] = {
13049,
1318108,
},
["Redomático"] = {
13120,
},
["Evocar Razelikh"] = {
13143,
},
["Aspecto do Falcão"] = {
25296,
469145,
},
["Veneno Ferino"] = {
13219,
13225,
13226,
13227,
},
["Cinto de Prevenção de Ferimentos"] = {
13234,
},
["Investida Impensada"] = {
22641,
},
["Essência Mágica Maior"] = {
13361,
},
["Essência Mágica Inferior"] = {
13362,
},
["Encantamento Menor de Vigor - Escudo"] = {
13378,
},
["Encantamento Inferior de Espírito - Arma de 2M"] = {
13380,
},
["Cultivar Pacote de Sementes"] = {
13399,
},
["Encantamento Menor de Agilidade - Manto"] = {
13419,
},
["Encantamento Inferior de Proteção – Manto"] = {
13421,
},
["Encantamento Inferior de Proteção - Escudo"] = {
13464,
},
["Abrindo Arca de Relíquia"] = {
13478,
},
["Plantar Cabeça de Gor'tesh"] = {
13484,
},
["Encantamento Inferior de Espírito - Escudo"] = {
13485,
},
["Ferida"] = {
13486,
14126,
16405,
16433,
17407,
18090,
18107,
21961,
1291551,
1292573,
1294226,
1314011,
1320808,
},
["Lâmina Uivante"] = {
13490,
},
["Essência Astral Maior"] = {
13497,
},
["Essência Astral Inferior"] = {
13498,
},
["Encantamento Inferior de Vigor - Braçadeiras"] = {
13501,
},
["Encantamento Inferior de Ataque - Arma"] = {
13503,
},
["Encantamento Inferior de Resistência à Sombra - Manto"] = {
13522,
},
["Poder Decaído"] = {
13528,
},
["Encantamento Inferior de Impacto - Arma de 2M"] = {
13529,
},
["Encantamento Inferior de Força - Braçadeiras"] = {
13536,
},
["Encantamento Inferior de Absorção – Torso"] = {
13538,
},
["Evocar Frango de Cerro Oeste"] = {
13548,
},
["Abrindo Cofre Sombrio"] = {
13564,
},
["Abrindo Cofre Seguro"] = {
13565,
},
["Gatilho Simulado"] = {
463529,
},
["Velocidade de Montaria"] = {
13587,
1314065,
1315778,
},
["Encantamento de Intelecto - Torso"] = {
13607,
},
["Encantamento de Mineração - Luvas"] = {
13612,
},
["Encantamento de Herborismo - Luvas"] = {
13617,
},
["Encantamento de Pescaria - Luvas"] = {
13620,
},
["Encantamento Inferior de Intelecto - Braçadeiras"] = {
13622,
},
["Encantamento Menor de Atributos - Torso"] = {
13626,
},
["Raspando"] = {
13630,
},
["Encantamento Inferior de Vigor - Escudo"] = {
13631,
},
["Essência Mística Maior"] = {
13632,
},
["Essência Mística Inferior"] = {
13633,
},
["Encantamento de Defesa - Manto"] = {
13635,
},
["Encantamento Inferior de Agilidade - Botas"] = {
13637,
},
["Encantamento Maior de Vigor - Torso"] = {
13640,
},
["Encantamento de Espírito - Braçadeiras"] = {
13642,
},
["Encantamento Inferior de Vigor - Botas"] = {
13644,
},
["Encantamento Inferior de Deflexão - Braçadeiras"] = {
13646,
},
["Encantamento de Vigor - Braçadeiras"] = {
13648,
},
["Encantamento Inferior de Matador de Feras - Arma"] = {
13653,
},
["Encantamento Inferior de Matador de Elementais - Arma"] = {
13655,
},
["Encantamento de Resistência ao Fogo – Manto"] = {
13657,
},
["Encantamento de Espírito - Escudo"] = {
13659,
},
["Encantamento de Força - Braçadeiras"] = {
13661,
},
["Encantamento Maior de Intelecto - Torso"] = {
13663,
},
["Esquiva Aumentada 1"] = {
13669,
1217511,
},
["Encantamento Inferior de Espírito - Botas"] = {
13687,
},
["Encantamento Inferior de Bloqueio - Escudo"] = {
13689,
},
["Encantamento de Ataque – Arma"] = {
13693,
},
["Encantamento de Impacto - Arma de 2M"] = {
13695,
},
["Encantamento de Esfolamento - Luvas"] = {
13698,
},
["Encantamento Inferior de Atributos – Torso"] = {
13700,
},
["Deflexão"] = {
1294243,
},
["Criar Manual da Rebimboca"] = {
13714,
14199,
},
["Essência Etérea Maior"] = {
13739,
},
["Essência Etérea Inferior"] = {
13740,
},
["Emblema Fulgurante"] = {
13744,
},
["Encantamento Maior de Defesa - Manto"] = {
13746,
},
["Chute Aprimorado"] = {
24434,
},
["Encantamento de Resistência – Manto"] = {
13794,
},
["Granada de Fragmentação M73"] = {
13808,
},
["Encantamento de Agilidade – Luvas"] = {
13815,
},
["Encantamento de Vigor - Escudo"] = {
13817,
},
["Encantamento de Intelecto – Braçadeiras"] = {
13822,
},
["Encantamento de Vigor - Botas"] = {
13836,
},
["Encantamento de Mineração Avançada - Luvas"] = {
13841,
},
["Encantamento Maior de Espírito - Braçadeiras"] = {
13846,
},
["Encantamento Superior de Vigor – Torso"] = {
13858,
},
["Encantamento de Herborismo Avançado - Luvas"] = {
13868,
},
["Encantamento Inferior de Agilidade - Manto"] = {
13882,
},
["Encantamento de Força - Luvas"] = {
13887,
},
["Encantamento Menor de Velocidade - Botas"] = {
13890,
},
["Encantamento de Arma Ígnea - Arma"] = {
13898,
},
["Encantamento Maior de Espírito - Escudo"] = {
13905,
},
["Encantamento de Demonicídio - Arma"] = {
13915,
},
["Encantamento Superior de Intelecto - Torso"] = {
13917,
},
["Encantamento de Deflexão - Braçadeiras"] = {
13931,
},
["Encantamento de Resistência ao Gelo - Escudo"] = {
13933,
},
["Encantamento de Agilidade – Botas"] = {
13935,
},
["Encantamento Maior de Impacto - Arma de 2M"] = {
13937,
},
["Encantamento Maior de Força - Braçadeiras"] = {
13939,
},
["Encantamento de Atributos - Torso"] = {
13941,
},
["Encantamento Maior de Ataque - Arma"] = {
13943,
},
["Encantamento Maior de Vigor - Braçadeiras"] = {
13945,
},
["Encantamento de Perícia de Montaria - Luvas"] = {
13947,
},
["Encantamento Menor de Aceleração - Luvas"] = {
13948,
},
["Carga Eletrostática"] = {
13959,
1216968,
1292880,
},
["Evocar Aquementas"] = {
13978,
},
["Essência Abrasadora de Bael'Gar"] = {
13982,
},
["Isca de Miblon"] = {
14008,
},
["Impacto Gélido"] = {
16407,
18092,
18204,
18276,
18398,
19260,
20869,
1293653,
},
["Abrindo Cofre Secreto"] = {
14125,
},
["Item - Purificar"] = {
14134,
},
["Assinando"] = {
14209,
14210,
14227,
},
["Dissipação de Agni"] = {
14247,
},
["Capturar Grark"] = {
14250,
},
["Martírio"] = {
1292749,
},
["Bolsa Seis Demônios"] = {
14537,
},
["Palavra de Poder Aprimorada: Escudo"] = {
24191,
468278,
},
["Fulminadora de Pétala Sangrenta"] = {
14806,
},
["Arremessar Cerveja Ferro Negro"] = {
14814,
},
["Encher Ampola de Nagmara"] = {
14929,
},
["Viril"] = {
21975,
},
["Evocar Espíritos Ancestrais"] = {
15033,
},
["Evocar Bombinha de Estimação"] = {
15048,
},
["Evocar Fumacinho"] = {
15049,
},
["Kit de Consertos Mecânicos"] = {
15057,
},
["Criar PX83-Enigmatron"] = {
15066,
},
["Evocar Filhote de Dardejante"] = {
15067,
},
["Colocar Carcaça de Manguadonte"] = {
15118,
},
["Aplicar Glândula de Sedução"] = {
15119,
},
["Restauração de Cristal"] = {
15229,
},
["Força de Cristal"] = {
15231,
},
["Subjugação de Cristal"] = {
15235,
},
["Carga de Cristal"] = {
15239,
},
["Abrindo Porta do Bar"] = {
15276,
},
["Aguilhão de Cristal"] = {
15279,
},
["Pulverizador Ferro Negro"] = {
15292,
},
["Cota de Malha Ferro Negro"] = {
15293,
},
["Talhador Ferro Negro"] = {
15294,
},
["Omoplatas Ferro Negro"] = {
15295,
},
["Peitoral Ferro Negro"] = {
15296,
},
["DEBUG Criar Manual da Rebimboca"] = {
15303,
},
["Amalgamação Arcana Inferior"] = {
15340,
15389,
15391,
15394,
15397,
15400,
15402,
15404,
15406,
},
["Amalgamação Arcana Maior"] = {
15427,
15429,
15439,
15441,
15444,
15446,
15449,
15458,
},
["Amalgamação Arcana Lendária"] = {
15463,
15490,
},
["Coletar Água Abençoada"] = {
15491,
},
["Fúria do Forgífice"] = {
15494,
1301046,
},
["Reviver Ringo"] = {
15591,
},
["Força de Vontade"] = {
15594,
},
["Coração Fumegante da Montanha"] = {
15596,
},
["Mão da Justiça"] = {
15600,
},
["Espada do Grão-general"] = {
15602,
},
["Fôlego Renovado"] = {
15604,
},
["Usar a Isca"] = {
15627,
},
["Bombinha de Estimação"] = {
15628,
},
["Fumacinho"] = {
15633,
},
["Explosão de Conhecimento"] = {
15646,
},
["Evocar Gato Comum"] = {
15647,
},
["Evocar Gatinho Corrompido"] = {
15648,
},
["Coletar Água Corrompida"] = {
15649,
},
["Enchendo Jarra Vazia"] = {
15698,
15699,
15702,
},
["Tubérculo de Raiz-açoite"] = {
15700,
},
["Sopro do Dragão Noturno"] = {
15701,
},
["Bumerangue de Linken"] = {
15712,
},
["Congelar Ovo de Viveiro"] = {
15748,
},
["Mecanostruz Branco"] = {
15779,
},
["Mecanostruz Verde"] = {
17453,
},
["Sonho sem Sonhos"] = {
15822,
},
["Chili Bafo de Dragão"] = {
15852,
15906,
},
["Filé de Lobo Magro"] = {
15853,
},
["Raptor Assado"] = {
15855,
},
["Costelinhas Picantes de Lobo"] = {
15856,
},
["Ensopado da Selva"] = {
15861,
},
["Escondidinho de Carniceiro"] = {
15863,
},
["Ensopado Misterioso"] = {
15865,
},
["Ensopado Grosso de Kodo"] = {
15910,
},
["Chili Temperado de Caranguejo"] = {
15915,
},
["Omelete Monstro"] = {
15933,
},
["Asa de Morcego Crocante"] = {
15935,
},
["Coletar Ovo de Viveiro"] = {
15958,
},
["Lâmina Dourada Calcinante"] = {
15973,
},
["Puncionar"] = {
1314305,
1318250,
},
["Capturar Filhote de Worg"] = {
15998,
},
["Evocar Filhote de Worg"] = {
15999,
},
["Draco-incarcinatrix 900"] = {
16007,
},
["Congelar Ovo de Viveiro – Protótipo"] = {
16028,
},
["Liberando Gosma Corrupta"] = {
16031,
},
["Domínio da Alma"] = {
16053,
},
["Sabre-da-noite"] = {
16055,
},
["Sabre-de-gelo"] = {
16056,
},
["Colocar Selo não Forjado"] = {
16057,
},
["Leopardo Primevo"] = {
16058,
},
["Gato-de-sabre Castanho"] = {
16059,
},
["Gato-de-sabre Dourado"] = {
16060,
436329,
463006,
},
["Purificar e Colocar Comida"] = {
16072,
},
["Lobo Ártico"] = {
16081,
},
["Raptor Vermelho Mosqueado"] = {
16084,
},
["Portal de Evocação"] = {
437169,
},
["Afiar Lâmina V"] = {
16138,
},
["Criar Bornal de Nós-dos-dedos"] = {
16195,
},
["Bolsa de Patuás Vazia"] = {
16197,
},
["Esquiva Juju"] = {
16321,
},
["Lufada Juju"] = {
16322,
},
["Poderio Juju"] = {
16323,
},
["Calafrio Juju"] = {
16325,
},
["Brasa Juju"] = {
16326,
},
["Astúcia Juju"] = {
16327,
},
["Poder Juju"] = {
16329,
},
["Chamado de Vaelastrasz"] = {
16349,
},
["Proteção Cromática"] = {
16372,
},
["Leitura de Temperatura"] = {
16378,
},
["Aparecimento do Desafio a Urok"] = {
16447,
},
["Evocar Queimateia"] = {
16450,
},
["Impacto Causticante"] = {
16454,
},
["Dádiva de Pedra"] = {
16470,
},
["Dor Entorpecente"] = {
16528,
},
["Vesícula de Peçonha Imatura"] = {
16537,
},
["Espetosso"] = {
16550,
},
["Adagavil"] = {
16551,
},
["Ira Chamejante"] = {
16559,
461151,
461154,
},
["Elixir Nublacuca"] = {
16589,
},
["Shahram"] = {
16602,
},
["Garfo do Demônio"] = {
16603,
},
["Peitoral Forjado pelo Demônio"] = {
16611,
16667,
},
["Deslocando Abismo Temporal"] = {
16613,
},
["Golpe com Raio"] = {
23686,
1213417,
},
["Adicionar Dano de Raio: Arma 03"] = {
16615,
},
["Coração de Leão"] = {
409580,
},
["Autoinvulnerabilidade Efeito Secundário"] = {
16620,
},
["Melhorar Arma Contundente V"] = {
16622,
},
["Espigão de Escudo de Tório"] = {
16623,
16651,
},
["Capturar Espírito de Canisvil"] = {
16627,
},
["Capturar Espírito Infernal"] = {
16628,
},
["Amortecedor Sintonizado"] = {
16629,
},
["Armadura de Tório"] = {
16642,
},
["Cinto de Tório"] = {
16643,
},
["Braçadeiras de Tório"] = {
16644,
},
["Cinto Radiante"] = {
16645,
},
["Omoplatas de Placa Imperial"] = {
16646,
},
["Cinto de Placa Imperial"] = {
16647,
},
["Peitoral Radiante"] = {
16648,
},
["Braçadeiras de Placa Imperial"] = {
16649,
},
["Cota de Malha Cardagreste"] = {
16650,
},
["Botas de Tório"] = {
16652,
},
["Elmo de Tório"] = {
16653,
},
["Luvas Radiantes"] = {
16654,
1257478,
},
["Manoplas de Placa Abrasadoras"] = {
16655,
},
["Botas Radiantes"] = {
16656,
},
["Botas de Placa Imperial"] = {
16657,
},
["Elmo de Placa Imperial"] = {
16658,
},
["Diadema Radiante"] = {
16659,
},
["Omoplatas d'Alvorada"] = {
16660,
},
["Manoplas da Tempestade"] = {
16661,
},
["Perneiras de Tório"] = {
16662,
},
["Torso de Placa Imperial"] = {
16663,
},
["Omoplatas de Placa Rúnica"] = {
16664,
},
["Botas de Placa Rúnica"] = {
16665,
},
["Runa Demoníaca"] = {
16666,
},
["Elmo da Alma Alva"] = {
16724,
},
["Perneiras Radiantes"] = {
16725,
},
["Elmo de Placa Rúnica"] = {
16726,
},
["Elmo do Grande Chefe"] = {
16728,
},
["Elmo Coração de Leão"] = {
16729,
},
["Perneiras de Placa Imperial"] = {
16730,
},
["Peitoral Rúnico"] = {
16731,
},
["Perneiras de Placa Rúnica"] = {
16732,
},
["Orbe do Logro"] = {
16739,
},
["Manoplas da Fortaleza"] = {
16741,
},
["Elmo de Tório Encantado"] = {
16742,
},
["Perneiras de Tório Encantado"] = {
16744,
},
["Peitoral de Tório Encantado"] = {
16745,
},
["Cota de Malha Invulnerável"] = {
16746,
},
["Combinar Pingentes"] = {
16781,
19720,
},
["Evocar Shy-Rotam"] = {
16796,
},
["Ira Aprimorada"] = {
436287,
1248996,
},
["Fogo Lunar Aprimorado"] = {
28854,
},
["Maldição da Lenhavil"] = {
16871,
},
["Bônus de Raide"] = {
16872,
},
["Elixir Arcano Maior"] = {
17539,
17573,
},
["Labareda"] = {
16898,
},
["Furacão"] = {
1316319,
},
["Força do Campeão"] = {
16916,
},
["Dilaceração de Armadura"] = {
16928,
},
["Vingança do Ancestral"] = {
1314143,
},
["Montante de Tório"] = {
16960,
},
["Desbasteiro de Lenhavil"] = {
16965,
},
["Martelo Marchetado de Tório"] = {
16967,
},
["Machadinha Ornada de Tório"] = {
16969,
},
["Limiar da Aurora"] = {
16970,
},
["Machado de Batalha de Tório Enorme"] = {
16971,
},
["Martelo de Batalha Encantado"] = {
16973,
},
["Florete Fulgurante"] = {
16978,
},
["Gume Rúnico"] = {
16980,
},
["Orbe de Fogo"] = {
16982,
},
["Serenidade"] = {
16983,
1291103,
},
["Martelo Vulcânico"] = {
16984,
},
["Garra Sangrenta"] = {
16986,
},
["Lançanegra"] = {
16987,
},
["Martelo dos Titãs"] = {
16988,
},
["Plantando Estandarte"] = {
16989,
},
["Campeão de Arcanita"] = {
16990,
},
["Aniquilador"] = {
16991,
},
["Guardafria"] = {
16992,
28163,
},
["Martelo Magistral da Tempestade"] = {
16993,
},
["Foice de Arcanita"] = {
16994,
},
["Furacórdio"] = {
16995,
},
["Pó de Incendia"] = {
16996,
},
["Devorar Magia"] = {
20426,
20427,
20428,
},
["Destruir Tenda"] = {
17015,
},
["Colocando Tocha sinalizadora"] = {
17016,
},
["Aguardente Invernosa"] = {
17038,
},
["Aposta da Aurora"] = {
17045,
},
["Aumentar Reputação"] = {
17047,
24226,
465675,
1284783,
},
["Reivindicar Alma"] = {
17048,
1234594,
},
["Criar Boneca de Pâmela"] = {
17133,
},
["Talha-mentes"] = {
17148,
},
["Destino"] = {
17152,
},
["A Torre Verde"] = {
18097,
1325228,
},
["Borrifo de Água Purificada"] = {
17155,
},
["Colhendo Amostra do Poço Lunar"] = {
17161,
},
["Soltar Yeti da Umi"] = {
17166,
},
["Disparo Sombrio"] = {
29641,
},
["Chave da Jaula da Pantera"] = {
17176,
},
["Dádiva da Vida"] = {
17179,
23725,
467499,
},
["Transmutar: Arcanita"] = {
17187,
},
["Salgueiro Intruso"] = {
17196,
462628,
},
["Sabre-de-gelo de Hibérnia"] = {
17229,
},
["Exuberância"] = {
446395,
},
["Marca do Senhor dos Dragões"] = {
17252,
},
["Teste do Crânio Fétido"] = {
17271,
},
["Coração da Escama"] = {
17275,
},
["Disparo de Canhão"] = {
1233908,
},
["Isqueiro do Fumaça"] = {
17283,
},
["Água Benta de Stratholme"] = {
17291,
461632,
},
["Aura de Penitência"] = {
17328,
},
["Fio Pendente"] = {
17330,
},
["Presa da Aranha de Cristal"] = {
17331,
},
["Beijo da Aranha"] = {
28866,
1219500,
},
["Aurora Argêntea"] = {
17350,
},
["Vingadora Argêntea"] = {
17352,
},
["Canhão de Ectoplasma do Egan"] = {
17368,
},
["Abrindo Caixa de Correio de Stratholme"] = {
17432,
},
["Círculo de Fogo"] = {
17447,
462858,
},
["Testamento de Esperança"] = {
17448,
},
["Mecanostruz sem Pintura"] = {
17454,
},
["Mecanostruz Roxo"] = {
17455,
},
["Mecanostruz Vermelho e Azul"] = {
17456,
},
["Mecanostruz Verde Fluorescente"] = {
17458,
463005,
},
["Mecanostruz Azul Gélido"] = {
17459,
},
["Carneiro do Gelo"] = {
17460,
},
["Cavalo Descarnado Vermelho"] = {
17462,
},
["Cavalo Descarnado Azul"] = {
17463,
},
["Cavalo Descarnado Castanho"] = {
17464,
},
["Cavalo de Guerra Descarnado Verde"] = {
17465,
},
["Aura Profana"] = {
17625,
},
["Peixe de Estimação"] = {
17468,
},
["Pedra de Estimação"] = {
17469,
},
["Reviver Morto"] = {
1259093,
},
["Achar Fragmento de Relíquia"] = {
17474,
},
["Corcel da Morte de Rivendare"] = {
17481,
},
["Marca de Craniforja"] = {
17484,
},
["Escudo da Retribuição"] = {
17495,
},
["Marretão do Malone"] = {
17500,
},
["Mão de Tico"] = {
17505,
},
["Quebra-alma"] = {
17506,
},
["Flautim do Fogo Flamejante"] = {
18400,
},
["Raiva Potente"] = {
17528,
},
["Elixir dos Sábios"] = {
17535,
17555,
1250787,
1250941,
},
["Despertar Kerlonian"] = {
17536,
},
["Elixir da Força Bruta"] = {
17537,
17557,
},
["Elixir do Mangusto"] = {
17538,
17571,
},
["Grande Escudopétreo"] = {
17540,
},
["Proteção Arcana"] = {
17549,
},
["Poção Potente de Raiva"] = {
17552,
},
["Poção Superior de Mana"] = {
17553,
},
["Elixir de Defesa Maior"] = {
17554,
},
["Transmutar: Ar em Fogo"] = {
17559,
},
["Transmutar: Fogo em Terra"] = {
17560,
},
["Transmutar: Terra em Água"] = {
17561,
},
["Transmutar: Água em Ar"] = {
17562,
},
["Transmutar: Morte-viva em Água"] = {
17563,
},
["Transmutar: Água em Morte-viva"] = {
17564,
},
["Transmutar: Vida em Terra"] = {
17565,
},
["Transmutar: Terra em Vida"] = {
17566,
},
["Evocar Papagaio de Sangue"] = {
17567,
},
["Poção Maior de Escudopétreo"] = {
17570,
},
["Poção de Purificação"] = {
17572,
},
["Poção Maior de Proteção contra o Fogo"] = {
17574,
},
["Poção Maior de Proteção contra o Gelo"] = {
17575,
},
["Poção Maior de Proteção contra a Natureza"] = {
17576,
},
["Poção Maior de Proteção contra o Arcano"] = {
17577,
},
["Poção Maior de Proteção contra a Sombra"] = {
17578,
},
["Poção Maior de Proteção contra o Sagrado"] = {
17579,
},
["Poção Elevada de Mana"] = {
17580,
},
["Pedra do Alquimista"] = {
17619,
17632,
},
["Visões do Passado"] = {
17623,
},
["Petrificação"] = {
17624,
},
["Frasco dos Titãs"] = {
17626,
17635,
},
["Sabedoria Destilada"] = {
17627,
},
["Poder Supremo"] = {
17628,
},
["Resistência Cromática"] = {
17629,
},
["Frasco de Petrificação"] = {
17634,
},
["Frasco de Sabedoria Destilada"] = {
17636,
},
["Frasco de Poder Supremo"] = {
17637,
},
["Frasco de Resistência Cromática"] = {
17638,
},
["Uivo da Banshee"] = {
17639,
},
["Parafusos Eletrificados de Ramstein"] = {
1299443,
},
["Ordem da Aurora Argêntea"] = {
17670,
},
["Evocar Filhote de Panda"] = {
17707,
330659,
1310331,
},
["Evocar Diablinho"] = {
17708,
1310329,
},
["Evocar Zergnídeo"] = {
17709,
1310330,
},
["Cura da Pedra Vital"] = {
17712,
},
["Sofrimento"] = {
20393,
20394,
20395,
20396,
},
["Furtividade 6"] = {
17746,
},
["Consumir Sombras"] = {
20387,
20388,
20389,
20390,
20391,
20392,
},
["Elegantérrimo"] = {
17816,
},
["Ilusão Escarlate"] = {
19690,
},
["Biscoito de Maná Enriquecido"] = {
18071,
1226814,
},
["Martelo do Ocaso"] = {
23653,
},
["Frutassol Abençoada"] = {
18124,
},
["Suco de Frutassol Abençoada"] = {
18140,
},
["Kodoagrupandador"] = {
18153,
},
["Espírito Aumentado"] = {
1248751,
},
["Regeneração de Mana"] = {
24363,
},
["Rabo-amarelo Mosqueado"] = {
18238,
},
["Parrudo Lustroso Cozido"] = {
18239,
},
["Lula Grelhada"] = {
18240,
},
["Filé de Vermelhão"] = {
18241,
},
["Robalo Defumado Picante"] = {
18242,
},
["Sopa de Pinoturno"] = {
18243,
},
["Salmão Helióscamo Poché"] = {
18244,
},
["Ensopado de Lagosta"] = {
18245,
},
["Filé de Parrudo"] = {
18246,
},
["Salmão Assado"] = {
18247,
},
["Pescador Artífice"] = {
19890,
},
["Cozinheiro Artífice"] = {
19887,
},
["Dever do Diretor"] = {
18264,
},
["Morto por Camponês"] = {
18307,
18308,
},
["Kodo de Montaria"] = {
18363,
},
["Manto de Fogo"] = {
18364,
18422,
},
["Desvanecer Rápido"] = {
18388,
},
["Túnica de Friotrama"] = {
18403,
},
["Veste de Friotrama"] = {
18404,
},
["Bolsa de Runatrama"] = {
18405,
},
["Veste de Runatrama"] = {
18406,
},
["Túnica de Runatrama"] = {
18407,
},
["Colete de Brasatrama"] = {
18408,
},
["Manto de Runatrama"] = {
18409,
},
["Cinto de Espectrama"] = {
18410,
},
["Luvas de Friotrama"] = {
18411,
},
["Luvas de Brasatrama"] = {
18412,
},
["Luvas de Espectrama"] = {
18413,
},
["Veste de Lumetrama"] = {
18414,
},
["Luvas de Lumetrama"] = {
18415,
},
["Colete de Espectrama"] = {
18416,
},
["Luvas de Runatrama"] = {
18417,
},
["Manto de Brasatrama"] = {
18418,
},
["Calças de Tecido Vil"] = {
18419,
},
["Manto de Lumetrama"] = {
18420,
},
["Perneiras de Bruxatrama"] = {
18421,
},
["Botas de Runatrama"] = {
18423,
},
["Calças de Friotrama"] = {
18424,
},
["Calças de Brasatrama"] = {
18434,
},
["Veste da Noite de Inverno"] = {
18436,
},
["Botas de Tecido Vil"] = {
18437,
},
["Calças de Runatrama"] = {
18438,
},
["Calças de Lumetrama"] = {
18439,
},
["Perneiras de Lunatrama"] = {
18440,
},
["Calças de Espectrama"] = {
18441,
},
["Capuz de Tecido Vil"] = {
18442,
},
["Bandana de Runatrama"] = {
18444,
},
["Bolsa de Lunatrama"] = {
18445,
},
["Veste de Bruxatrama"] = {
18446,
},
["Colete de Lunatrama"] = {
18447,
},
["Omoplatas de Lunatrama"] = {
18448,
},
["Omoplatas de Runatrama"] = {
18449,
},
["Turbante de Bruxatrama"] = {
18450,
},
["Veste de Tecido Vil"] = {
18451,
},
["Diadema de Lunatrama"] = {
18452,
},
["Omoplatas de Tecido Vil"] = {
18453,
},
["Luvas de Maestria em Feitiçaria"] = {
18454,
},
["Bolsa sem Fundo"] = {
18455,
463972,
},
["Vestimenta da Fé Verdadeira"] = {
18456,
},
["Veste do Arquimago"] = {
18457,
},
["Veste do Caos"] = {
18458,
},
["Ritual de Fatalidade"] = {
18540,
},
["Picareta do Diabo"] = {
18559,
},
["Lunatrama"] = {
18560,
},
["Doença Enfraquecedora"] = {
18633,
},
["Sifão da Vida"] = {
18652,
},
["Forjando"] = {
18711,
},
["Mão da Iruxos"] = {
18762,
},
["Poder Profano"] = {
1220668,
1287768,
},
["Bênção dos Céus"] = {
18787,
},
["Machado de Rajadas"] = {
18797,
},
["Concentração"] = {
18803,
},
["Percepção"] = {
18820,
446398,
},
["Sacrifício do Salvador"] = {
18826,
},
["Conjurar Raiz de Lírio"] = {
18831,
},
["Raiz de Lírio"] = {
18832,
},
["Criar Pique de Nimboya Repleto"] = {
18887,
},
["Trombeta Leonina de Ventobravo"] = {
20847,
},
["Abrindo Barril de Cupins"] = {
18952,
},
["Restaurar Vida"] = {
18956,
18957,
},
["Evocar Lunagarra"] = {
18974,
19138,
},
["Criar Saco de Relíquias"] = {
18987,
},
["Kodo Cinza"] = {
18989,
},
["Kodo Marrom"] = {
18990,
},
["Kodo Verde"] = {
18991,
},
["Kodo Ardósia"] = {
18992,
},
["Criar Putrefação Coagulada"] = {
19029,
},
["Braçadeiras Escorpídeas Pesadas"] = {
19048,
},
["Manoplas de Couro Maléfico"] = {
19049,
},
["Peitoral de Escama de Dragão Verde"] = {
19050,
},
["Colete Escorpídeo Pesado"] = {
19051,
},
["Braçadeiras de Couro Maléfico"] = {
19052,
},
["Luvas Quiméricas"] = {
19053,
},
["Peitoral de Escama de Dragão Vermelha"] = {
19054,
},
["Manoplas de Couro Rúnico"] = {
19055,
},
["Kit de Armadura Rústica"] = {
19057,
},
["Perneiras Vulcânicas"] = {
19059,
},
["Perneiras de Escama de Dragão Verde"] = {
19060,
},
["Omoplatas Vivas"] = {
19061,
},
["Omoplatas de Penaférrea"] = {
19062,
},
["Botas Quiméricas"] = {
19063,
},
["Manoplas Escorpídeas Pesadas"] = {
19064,
},
["Braçadeiras de Couro Rúnico"] = {
19065,
},
["Botas Sabre-de-gelo"] = {
19066,
},
["Calças do Véu da Tempestade"] = {
19067,
},
["Arnês de Urso de Guerra"] = {
19068,
},
["Plantar Feijões Mágicos"] = {
19069,
},
["Cinto Escorpídeo Pesado"] = {
19070,
},
["Bandana de Couro Maléfico"] = {
19071,
},
["Cinto de Couro Rúnico"] = {
19072,
},
["Perneiras Quiméricas"] = {
19073,
},
["Perneiras Sabre-de-gelo"] = {
19074,
},
["Perneiras Escorpídeas Pesadas"] = {
19075,
},
["Peitoral Vulcânico"] = {
19076,
},
["Peitoral de Escama de Dragão Azul"] = {
19077,
},
["Perneiras Vivas"] = {
19078,
},
["Armadura do Véu da Tempestade"] = {
19079,
},
["Bermuda de Urso de Guerra"] = {
19080,
},
["Colete Quimérico"] = {
19081,
},
["Bandana de Couro Rúnico"] = {
19082,
},
["Calças de Couro Maléfico"] = {
19083,
},
["Manoplas de Demossauro"] = {
19084,
},
["Peitoral de Escama de Dragão Preta"] = {
19085,
},
["Peitoral de Penaférrea"] = {
19086,
},
["Luvas Sabre-de-gelo"] = {
19087,
},
["Elmo Escorpídeo Pesado"] = {
19088,
},
["Omoplatas de Escama de Dragão Azul"] = {
19089,
},
["Omoplatas do Véu da Tempestade"] = {
19090,
},
["Calças de Couro Rúnico"] = {
19091,
},
["Cinto de Couro Maléfico"] = {
19092,
},
["Manto de Escama da Onyxia"] = {
19093,
22683,
},
["Omoplatas de Escama de Dragão Preta"] = {
19094,
},
["Peitoral Vivo"] = {
19095,
},
["Perneiras de Demossauro"] = {
19097,
},
["Armadura de Couro Maléfico"] = {
19098,
},
["Omoplatas Escorpídeas Pesadas"] = {
19100,
},
["Omoplatas Vulcânicas"] = {
19101,
},
["Armadura de Couro Rúnico"] = {
19102,
},
["Omoplatas de Couro Rúnico"] = {
19103,
},
["Túnica Sabre-de-gelo"] = {
19104,
},
["Peitoral de Escama da Onyxia"] = {
19106,
},
["Perneiras de Escama de Dragão Preta"] = {
19107,
},
["Chá com Açúcar"] = {
19199,
},
["Bloquear Feitiço"] = {
20433,
20434,
},
["Plantando Explosivos do Fumaça"] = {
19250,
},
["Fingir de Morto Aprimorado"] = {
24432,
},
["Cristal de Zin-Malor"] = {
19307,
},
["Mordida Feroz"] = {
31018,
},
["Evocar Yeti Mecânico"] = {
19363,
},
["Gema da Serpente"] = {
19470,
},
["Sangue Maculado"] = {
20429,
20430,
20431,
20432,
},
["Paranoia"] = {
20435,
},
["Aplicar Remédio"] = {
19512,
},
["Domar Urso Garra de Gelo"] = {
19548,
},
["Coletar Amostra de Água"] = {
19564,
19565,
},
["Refinador de Sal"] = {
19566,
},
["Divisão"] = {
1308463,
},
["Curar Ajudante Aprimorado"] = {
23560,
},
["Colocar Imã Fantasma"] = {
19588,
},
["Rejuvenescimento de Mana"] = {
19634,
},
["Pedraprisma"] = {
19638,
},
["Chave-mestra de Prata"] = {
19646,
},
["Chave-mestra Dourada"] = {
19649,
},
["Chave-mestra de Veraprata"] = {
19651,
},
["Chave-mestra de Arcanita"] = {
20709,
},
["Domar Rochetusco Grande"] = {
19674,
},
["Domar Leopardo da Neve"] = {
19687,
},
["Domar Pinote Adulto"] = {
19688,
},
["Domar Espreitador-da-pradaria"] = {
19689,
},
["Domar Rapineiro"] = {
19692,
},
["Domar Mosquetusco Hediondo"] = {
19694,
},
["Domar Surfatisco"] = {
19696,
},
["Domar Escorpídeo Encouraçado"] = {
19697,
},
["Domar Tocaieira Lenhateia"] = {
19693,
},
["Domar Espreitador Sabre-da-noite"] = {
19699,
},
["Domar Guinchadora Estrígida"] = {
19700,
},
["Usar Badulaque"] = {
19719,
},
["Bênção do Poder"] = {
25291,
},
["Bênção de Sabedoria"] = {
25290,
},
["Gadanhorror"] = {
19755,
},
["Granada de Tório"] = {
19769,
19790,
},
["Evocar Sapo Realista"] = {
19772,
},
["Bomba de Ferro Negro"] = {
19784,
19799,
},
["Resistir ao Silêncio 7"] = {
19786,
},
["Treco de Tório"] = {
19791,
},
["Rifle de Tório"] = {
19792,
},
["Sapo Mecânico Realista"] = {
19793,
},
["Óculos de Poder Mágico Xtremo Plus"] = {
19794,
},
["Tubo de Tório"] = {
19795,
},
["Rifle Ferro Negro"] = {
19796,
},
["Cartuchos de Tório"] = {
19800,
},
["Tiro Tranquilizante"] = {
19801,
},
["Dragonete de Arcanita"] = {
19804,
19830,
1318325,
},
["Boneco-alvo Magistral"] = {
19805,
19814,
},
["Conversor Delicado de Arcanita"] = {
19815,
},
["Modulador de Amplificação de Voz"] = {
19819,
},
["Bomba Arcana"] = {
19821,
19831,
},
["Óculos do Mestre Engenheiro"] = {
19825,
},
["Rifle Impecável de Arcanita"] = {
19833,
},
["QAEnchant Cloak +7 Fire Resistance"] = {
19932,
},
["Ilusão: Draconiano Negro"] = {
19937,
},
["Despertar Operário"] = {
19938,
},
["Encantamento Maior de Intelecto - Braçadeiras"] = {
20008,
},
["Encantamento Superior de Espírito - Braçadeiras"] = {
20009,
},
["Encantamento Superior de Força - Braçadeiras"] = {
20010,
},
["Encantamento Superior de Vigor - Braçadeiras"] = {
20011,
},
["Encantamento Maior de Agilidade - Luvas"] = {
20012,
},
["Encantamento Maior de Força - Luvas"] = {
20013,
},
["Encantamento Maior de Resistência - Manto"] = {
20014,
},
["Encantamento Superior de Defesa - Manto"] = {
20015,
},
["Encantamento Superior de Espírito - Escudo"] = {
20016,
},
["Encantamento Maior de Vigor - Escudo"] = {
20017,
},
["Encantamento Maior de Vigor - Botas"] = {
20020,
},
["Encantamento Maior de Agilidade - Botas"] = {
20023,
},
["Encantamento de Espírito - Botas"] = {
20024,
},
["Encantamento Maior de Atributos – Torso"] = {
20025,
},
["Encantamento Elevado de Vigor - Torso"] = {
20026,
},
["Encantamento Elevado de Intelecto - Torso"] = {
20028,
},
["Encantamento de Arrepio Gélido - Arma"] = {
20029,
},
["Encantamento Superior de Impacto - Arma de 2M"] = {
20030,
},
["Encantamento Superior de Ataque - Arma"] = {
20031,
},
["Encantamento de Roubo de Vida – Arma"] = {
20032,
},
["Encantamento de Arma Profana - Arma"] = {
20033,
},
["Encantamento do Cruzado – Arma"] = {
20034,
},
["Encantamento Elevado de Espírito – Arma de 2M"] = {
20035,
},
["Encantamento Elevado de Intelecto - Arma de 2M"] = {
20036,
},
["Essência Eterna Maior"] = {
20039,
},
["Essência Eterna Inferior"] = {
20040,
},
["Bastão Rúnico de Arcanita"] = {
20051,
},
["Bênção"] = {
23236,
},
["Semente Encantada de Gaia"] = {
20269,
},
["Capturando Cupins"] = {
20274,
},
["Selo do Cruzado Aprimorado"] = {
28852,
},
["Enterrar Restos Mortais de Samuel"] = {
20364,
},
["Martelo da Justiça Aprimorado"] = {
24188,
},
["Cristal de Ressonita Encantado"] = {
20513,
},
["Reunir Capítulo 1"] = {
20529,
},
["Reunir Capítulo 2"] = {
20530,
},
["Reunir Capítulo 3"] = {
20531,
},
["Fúria Sangrenta"] = {
24571,
},
["Ceifavento"] = {
20586,
},
["Caneca Interminável do João Roto"] = {
20587,
},
["Ensopado de Marisco Inframina"] = {
20626,
},
["Bolsa Medicinal de Pelurso"] = {
20631,
},
["Flecha Calcinante"] = {
29638,
},
["Ressurreição com Pedra da Alma"] = {
20707,
20762,
20763,
20764,
20765,
},
["Evocar Estandarte de Karang"] = {
20737,
},
["Triagem"] = {
20804,
},
["Coletar Água Hedionda"] = {
20814,
},
["Dragonas do Núcleo Flamífero"] = {
20848,
},
["Luvas do Núcleo Flamífero"] = {
20849,
},
["Botas de Cão do Núcleo"] = {
20853,
},
["Elmo Derretido"] = {
20854,
},
["Botas de Escama de Dragão Preta"] = {
20855,
},
["Cinturão Encadeado Abrasador"] = {
20872,
},
["Omoplatas Encadeadas Abrasadoras"] = {
20873,
},
["Braçadeiras Ferro Negro"] = {
20874,
},
["Rum Rumsey"] = {
20875,
},
["Perneiras de Ferro Negro"] = {
20876,
},
["Vitalidade"] = {
1220770,
},
["Aniquilador Ferro Negro"] = {
20890,
},
["Destruidor Ferro Negro"] = {
20897,
},
["Truta Cabeça-de-mithril"] = {
20916,
},
["Enlevo Melodioso"] = {
21050,
},
["Eco de Arquimonde"] = {
21079,
},
["Portal de Maraudon"] = {
21127,
},
["Biscoito de Gengibre"] = {
21143,
},
["Gemada"] = {
21144,
21149,
},
["Rasgatripas"] = {
21151,
461682,
},
["Treme-terra"] = {
21152,
},
["Gume Rasgaosso"] = {
21153,
},
["Olho de Sulfuras"] = {
21160,
460462,
},
["Martelo de Sulfuron"] = {
21161,
460460,
},
["Bola de Neve"] = {
21343,
25677,
},
["Olho de Rúben no Céu"] = {
21171,
21425,
},
["Evocar Golpe Trovejante"] = {
21180,
},
["Evocar Golpe Sombrio"] = {
21181,
461688,
464946,
},
["Ceifa-espinhaço"] = {
21185,
461700,
},
["Medo Corrompido"] = {
27780,
462229,
},
["Aspecto de Neptulon"] = {
21332,
},
["Colocação da Tocha de Guse"] = {
21355,
},
["Quintessência Aquática – Runa de Extinguir Núcleo Derretido"] = {
21358,
},
["Colocação da Tocha de Jeztor"] = {
21370,
},
["Colocação da Tocha de Mulverick"] = {
21371,
},
["Syndicate Tracker (MURP) DND"] = {
21391,
},
["Trago Curativo"] = {
21393,
21394,
},
["Colocação da Tocha de Rúben"] = {
21537,
21538,
},
["Criar Retalhador"] = {
21544,
21565,
},
["Prece da Fortitude"] = {
21562,
21564,
},
["Colocação da Tocha de Ichman"] = {
21728,
},
["Colocação da Tocha de Slidore"] = {
21729,
},
["Colocação da Tocha de Vipore"] = {
21730,
},
["Ilusão de Esqueleto Perm."] = {
21751,
},
["Frostwolf Muzzle DND"] = {
21794,
},
["Boneco de Neve"] = {
21848,
},
["Dádiva do Indomado"] = {
21849,
21850,
},
["Alterac Ram Collar DND"] = {
21866,
},
["Coletar Líquido Cristalino Laranja"] = {
21884,
},
["Curar Cipó Caule Torpe"] = {
21885,
},
["Limiar do Inverno"] = {
21913,
},
["Elixir de Poder Gélido"] = {
21923,
},
["Encantamento de Poder do Inverno - Arma"] = {
21931,
},
["Mestreneves 9000"] = {
21935,
21940,
},
["Luvas do Grande Pai"] = {
21943,
},
["Camisa Verde Festiva"] = {
21945,
},
["Recitar Palavras de Celebras"] = {
21950,
},
["Dissipar Veneno"] = {
21954,
},
["Raiz de Azorrague"] = {
21955,
},
["Proteção Física"] = {
21956,
},
["Criar Amuleto da União"] = {
21957,
},
["Coração Intrépido"] = {
21958,
},
["Manifestar Espírito"] = {
21960,
},
["Marca do Escolhido"] = {
21969,
},
["Sombras Devoradoras"] = {
21978,
},
["Talismã da União"] = {
21991,
},
["Tormentária"] = {
21992,
468156,
},
["QAEnchant Bracer +9 Strength"] = {
22051,
},
["QAEnchant Bracer +9 Stamina"] = {
22052,
},
["QAEnchant Bracer +9 Spirit"] = {
22053,
},
["QAEnchant Bracer +7 Intellect"] = {
22054,
},
["QAEnchant Chest +100 Health"] = {
22089,
},
["QAEnchant Chest +100 Mana"] = {
22090,
},
["QAEnchant Cloak +5 Resistances"] = {
22091,
},
["QAEnchant Cloak +70 Armor"] = {
22092,
},
["QAEnchant 2H Weapon +9 Damage"] = {
22094,
},
["QAEnchant Weapon +5 Damage"] = {
22095,
},
["QAEnchant Shield +7 Stamina"] = {
22098,
},
["QAEnchant Shield +8 Frost Resistance"] = {
22099,
},
["QAEnchant Shield +9 Spirit"] = {
22100,
},
["QAEnchant Boots +7 Agility"] = {
22101,
},
["QAEnchant Boots +5 Spirit"] = {
22102,
},
["QAEnchant Boots +7 Stamina"] = {
22103,
},
["QAEnchant Gloves +7 Strength"] = {
22104,
},
["QAEnchant Gloves +7 Agility"] = {
22105,
},
["QAEnchant Gloves +1% Haste"] = {
22106,
},
["Brado de Comando"] = {
403215,
},
["Filé Macio de Lobo"] = {
22480,
},
["Encher Frasco de Ametista"] = {
22562,
},
["Revocar"] = {
22563,
22564,
},
["Evocar Ar'lia"] = {
22567,
},
["5% de Bônus de Velocidade"] = {
22586,
},
["8% de bônus de velocidade"] = {
22587,
},
["10% de Bônus de Velocidade"] = {
22588,
},
["13% de Bônus de Velocidade"] = {
22589,
},
["15% de Bônus de Velocidade"] = {
22590,
},
["Dragonas Flamejantes da Aurora"] = {
22593,
},
["Dragonas Gélidas da Aurora"] = {
22594,
},
["Dragonas Sombrias da Aurora"] = {
22596,
},
["Dragonas Naturais da Aurora"] = {
22597,
},
["Dragonas Arcanas da Aurora"] = {
22598,
},
["Dragonas Cromáticas da Aurora"] = {
22599,
},
["Disco de Força Reativa"] = {
22618,
22620,
22797,
},
["Estraçalhamento de Eskhandar"] = {
22639,
},
["Raiva de Eskhandar"] = {
22640,
1223975,
},
["Robô de Reparos em Campo 74A"] = {
22700,
22704,
},
["Luvas de Couro Sombrio"] = {
22711,
},
["Corcel de Guerra Preto"] = {
22717,
},
["Kodo de Guerra Preto"] = {
22718,
},
["Tanquestruz Preto"] = {
22719,
},
["Carneiro de Guerra Preto"] = {
22720,
},
["Raptor de Guerra Preto"] = {
22721,
},
["Cavalo de Guerra Descarnado Vermelho"] = {
22722,
},
["Tigre de Guerra Preto"] = {
22723,
},
["Lobo de Guerra Preto"] = {
22724,
},
["Kit de Armadura do Núcleo"] = {
22725,
22727,
},
["Poção Elevada de Rejuvenescimento"] = {
22732,
},
["Traje de Ogro Gordok"] = {
22736,
},
["Encantamento de Poder Mágico - Arma"] = {
22749,
},
["Encantamento de Poder de Cura - Arma"] = {
22750,
},
["Amolar Arma - Crítico"] = {
22756,
},
["Pedra de Afiar Elemental"] = {
22757,
},
["Braceletes do Núcleo Flamífero"] = {
22759,
},
["Escondidinho de Batata Rataplã"] = {
22761,
},
["Raiva de Cortar Tendão Reduzida"] = {
22778,
459608,
},
["Precisoscópio 247x128 Biznicks"] = {
22779,
22793,
},
["Grogue Verde dos Gordok"] = {
22789,
},
["Engasga-gato do Kreeg"] = {
22790,
},
["Espinim de Planta"] = {
22792,
},
["Rifle Nuclear de Atirador Perito"] = {
22795,
},
["Velocidade do Lobo Fantasma"] = {
22801,
459606,
},
["Respiração Aquática Maior"] = {
22807,
},
["Arcano de Rapidez"] = {
22840,
},
["Arcano de Concentração"] = {
22844,
},
["Arcano de Proteção"] = {
22846,
},
["Dano de Ajudante de Caçador Aumentado"] = {
22854,
423484,
},
["Colar do Diabretão"] = {
22855,
},
["Cinto do Arquimago"] = {
22866,
},
["Luvas de Tecido Vil"] = {
22867,
},
["Luvas Inferno"] = {
22868,
},
["Luvas de Lunatrama"] = {
22869,
},
["Manto de Proteção"] = {
22870,
},
["Desfazer Controle Coletivo Ladino"] = {
22891,
},
["Veste de Lunatrama"] = {
22902,
},
["Colocar Lâmina Virgem"] = {
22905,
},
["Cravando Lâmina em Onyxia"] = {
22906,
462675,
},
["Cinturão da Percepção"] = {
22921,
},
["Botas do Mangusto"] = {
22922,
},
["Braçadeiras do Voo Veloz"] = {
22923,
},
["Manto Cromático"] = {
22926,
},
["Pelego da Natureza"] = {
22927,
},
["Manto Cambiante"] = {
22928,
},
["Selar Lasca de Vinhavil"] = {
22949,
},
["O Rompimento"] = {
22989,
},
["A Forma"] = {
22990,
},
["Estandarte de Batalha"] = {
23034,
23035,
23538,
23539,
},
["Alarmobô"] = {
23096,
},
["Evocar Alarmobô"] = {
23004,
},
["Carga Poderosa de Cequatrum"] = {
23008,
23080,
},
["Evocar Órfão"] = {
23012,
23013,
},
["Prisão de Cristal"] = {
23015,
},
["Aumento da Absorção do Escudo de Mana"] = {
23037,
459599,
},
["Chamar Anátema"] = {
23041,
461962,
1327991,
},
["Chamar Bênção"] = {
23042,
461961,
1327993,
},
["Retardo de Lançamento de Impacto Mental Reduzido"] = {
23043,
459604,
},
["Retardo de Lançamento de Dor Lancinante Reduzido"] = {
23046,
459607,
},
["Aumentar Duração de Disparada"] = {
23049,
459605,
},
["Acendendo Kroshius"] = {
23054,
},
["Fix Ritual Bell (DND)"] = {
23058,
},
["Grasnido de Batalha"] = {
1317480,
},
["Fixar Nó Ritual"] = {
23061,
},
["Fix Ritual Candle (DND)"] = {
23062,
},
["Dinamite Densa"] = {
23063,
},
["Dinamite Taca-fácil II"] = {
23069,
},
["Transformador Veraprata"] = {
23071,
},
["Refletor de Gelo Girogélido"] = {
23077,
},
["Cabo de Chupeta Goblínico XG"] = {
23078,
},
["Rebotocador Maior"] = {
23079,
},
["Refletor de Chamas Hiper-radiante"] = {
23081,
},
["Refletor de Sombras Ultrafulgurante"] = {
23082,
},
["Refletor de Fogo"] = {
23097,
},
["Olho da Divindade"] = {
23101,
},
["Aumentador de Mundo"] = {
23126,
23129,
},
["Refletor de Gelo"] = {
23131,
},
["Refletor de Sombras"] = {
23132,
},
["Bomba Goblínica"] = {
23134,
},
["Bola de Couro Pesado"] = {
23135,
23190,
},
["Liberar Jivil"] = {
23136,
},
["QAEnchant Weapon Crusader"] = {
23141,
},
["QAEnchant Weapon Icy Chill"] = {
23142,
},
["QAEnchant Weapon Spell Power"] = {
23143,
},
["QAEnchant Weapon Healing Power"] = {
23144,
},
["Equilíbrio entre Luz e Sombra"] = {
23151,
463008,
},
["Evocar Corcel Medonho Zorothiano"] = {
23152,
},
["Redução de Mana do Tiro Arcano"] = {
23157,
},
["Mácula das Sombras"] = {
23179,
},
["Liberar Diabrete"] = {
23180,
},
["Formação de Rhok'delar"] = {
23192,
462623,
},
["Colocar Áugure"] = {
23204,
},
["Exorcizar Espíritos"] = {
23208,
},
["Detecção de Furtividade 10"] = {
23217,
},
["Sabre-das-brumas Veloz"] = {
23219,
},
["Sabre-da-aurora Veloz"] = {
23220,
},
["Sabre-de-gelo Veloz"] = {
23221,
},
["Mecanostruz Amarelo Veloz"] = {
23222,
},
["Mecanostruz Branco Veloz"] = {
23223,
},
["Mecanostruz Verde Veloz"] = {
23225,
},
["Baio Veloz"] = {
23227,
},
["Corcel Branco Veloz"] = {
23228,
},
["Corcel Castanho Veloz"] = {
23229,
},
["Encadernando Volume I"] = {
23231,
},
["Encadernando Volume II"] = {
23232,
},
["Encadernando Volume III"] = {
23233,
},
["Carneiro Marrom Veloz"] = {
23238,
},
["Carneiro Cinza Veloz"] = {
23239,
},
["Carneiro Branco Veloz"] = {
23240,
},
["Raptor Azul Veloz"] = {
23241,
},
["Raptor Oliva Veloz"] = {
23242,
},
["Raptor Laranja Veloz"] = {
23243,
},
["Cavalo de Guerra Descarnado Roxo"] = {
23246,
},
["Grande Kodo Branco"] = {
23247,
},
["Grande Kodo Cinza"] = {
23248,
},
["Grande Kodo Marrom"] = {
23249,
},
["Lobo Marrom Veloz"] = {
23250,
},
["Lobo Silvestre Veloz"] = {
23251,
},
["Lobo Cinza Veloz"] = {
23252,
},
["Redimindo a Alma"] = {
23254,
},
["Aura Abrasadora"] = {
23266,
461694,
},
["Poder Efêmero"] = {
23271,
461680,
},
["Imune a efeitos de Encanto, Medo e Polimorfia."] = {
23273,
},
["Imune a Medo/Polimorfia/Lerdeza"] = {
23274,
},
["Imune a Medo/Polimorfia/Atordoamento"] = {
23276,
},
["Imune a Encantar/Medo/Atordoar"] = {
23277,
},
["Aumento do Selo do Julgamento do Cruzado"] = {
23300,
},
["Sabre-trovão Veloz"] = {
23338,
},
["Transmogrificar!"] = {
23359,
},
["Braçadeiras Barbarescas"] = {
23399,
},
["Pouso Suave"] = {
23409,
},
["Evocar Mordelisca Albina"] = {
23428,
},
["Evocar Mordelisca Cabeçuda"] = {
23429,
},
["Evocar Mordelisca Verde"] = {
23430,
},
["Evocar Mordelisca Couraçada"] = {
23431,
},
["Evocar Mordelisca Falconil"] = {
23432,
},
["Increased Holy Criticals"] = {
23435,
},
["Transportador de Visteterna"] = {
23442,
},
["Transportador Gnômico"] = {
23453,
},
["Aura de Proteção"] = {
23506,
},
["Rojão Rabo-de-cobra"] = {
23507,
},
["Uivador dos Lobo do Gelo"] = {
23509,
},
["Carneiro de Batalha Lançatroz"] = {
23510,
},
["Colocando Mensagem para os Martelo Feroz"] = {
23514,
},
["Evocar Pequeno Dragão Vermelho"] = {
23530,
},
["Evocar Pequeno Dragão Verde"] = {
23531,
},
["Ração Enriquecida da Ravina Brado Guerreiro"] = {
23540,
},
["Ração de Ferro da Ravina Brado Guerreiro"] = {
23541,
},
["Ração de Batalha da Ravina Brado Guerreiro"] = {
23542,
},
["Bucha"] = {
23595,
},
["Reduzir Ameaça"] = {
23604,
},
["Vulnerabilidade a Feitiços"] = {
23605,
},
["Cinto Pesado dos Presamatos"] = {
23628,
},
["Botas Pesadas dos Presamatos"] = {
23629,
},
["Cinturão da Aurora"] = {
23632,
},
["Luvas da Aurora"] = {
23633,
},
["Elmo Ferro Negro"] = {
23636,
},
["Manoplas Ferro Negro"] = {
23637,
},
["Anistia Negra"] = {
23638,
},
["Fúria Negra"] = {
23639,
},
["Areia de Ampulheta"] = {
23645,
},
["Mão de Ébano"] = {
23650,
},
["Guarda Negra"] = {
23652,
},
["Sabedoria dos Presamatos"] = {
23662,
},
["Dragonas dos Presamatos"] = {
23663,
},
["Botas Argênteas"] = {
23664,
},
["Omoplatas Argênteas"] = {
23665,
},
["Veste do Núcleo Flamífero"] = {
23666,
},
["Perneiras do Núcleo Flamífero"] = {
23667,
},
["Baralho de Feras"] = {
23677,
},
["Baralho de Generais"] = {
23678,
},
["Baralho de Elementais"] = {
23679,
},
["Baralho de Portais"] = {
23680,
},
["Heroísmo"] = {
23689,
1213419,
},
["Espiral Etérea"] = {
23701,
1213411,
},
["Aura do Dragão Azul"] = {
23688,
1213421,
},
["Biscoito de Maná de Alterac"] = {
23692,
},
["Água da Fonte de Alterac"] = {
23698,
},
["Poder dos Presamatos"] = {
23703,
},
["Soqueiras dos Presamatos"] = {
23704,
},
["Botinas da Aurora"] = {
23705,
},
["Dragonas Douradas da Aurora"] = {
23706,
},
["Cinto de Lava"] = {
23707,
},
["Manoplas Cromáticas"] = {
23708,
},
["Cinto do Cão do Núcleo"] = {
23709,
},
["Cinto Derretido"] = {
23710,
},
["Fúria Indomada"] = {
23719,
469828,
},
["Bênção do Livro Preto"] = {
23720,
467459,
},
["Infuso Arcano"] = {
23721,
467446,
},
["Pensapresto"] = {
23723,
467141,
},
["Runa Metamórfica"] = {
23724,
},
["Totem Peçonhento"] = {
23726,
467511,
},
["Luz Ofuscante"] = {
23733,
467522,
},
["Em Harmonia com a Natureza"] = {
23734,
467523,
},
["Égide de Preservação"] = {
23780,
467525,
},
["Antipeçonha Poderoso"] = {
23786,
23787,
},
["Encantamento de Força - Arma"] = {
23799,
},
["Encantamento de Agilidade - Arma"] = {
23800,
},
["Encantamento de Regeneração de Mana - Braçadeiras"] = {
23801,
},
["Encantamento de Poder de Cura – Braçadeiras"] = {
23802,
},
["Encantamento Potente de Espírito – Arma"] = {
23803,
},
["Encantamento Potente de Intelecto – Arma"] = {
23804,
},
["Evocar Jublinho"] = {
23811,
},
["Chocar Ovo"] = {
23851,
},
["Recarga de Jublinho"] = {
23853,
},
["Selo da Aurora"] = {
23930,
1219539,
1219548,
1220514,
1223348,
1223349,
1223350,
1223351,
1223352,
1223353,
1223354,
1223355,
1223357,
1223367,
1223368,
1223370,
1223371,
1223372,
1223373,
1223374,
1223375,
1223376,
1223379,
1223380,
1223381,
1223382,
1223383,
1223384,
1223385,
1223386,
1223387,
},
["Item - Velocidade de Corrida Inferior"] = {
23990,
},
["Absorção de Dano"] = {
23991,
25746,
25747,
25750,
},
["Recompensa da Colheita"] = {
24006,
},
["Velocidade Menor de Movimento"] = {
24090,
},
["Colete Vinassangre"] = {
24091,
},
["Perneiras Vinassangre"] = {
24092,
},
["Botas Vinassangre"] = {
24093,
},
["Gibão Primevo de Pele de Morcego"] = {
24121,
},
["Luvas Primevas de Pele de Morcego"] = {
24122,
},
["Braçadeiras Primevas de Pele de Morcego"] = {
24123,
},
["Peitoral do Tigre Sangrento"] = {
24124,
},
["Omoplatas do Tigre Sangrento"] = {
24125,
},
["Peitoral Almassangre"] = {
24136,
},
["Omoplatas Almassangre"] = {
24137,
},
["Manoplas Almassangre"] = {
24138,
},
["Peitoral Almanegra"] = {
24139,
},
["Perneiras Almanegra"] = {
24140,
},
["Omoplatas Almanegra"] = {
24141,
},
["Presença de Poder"] = {
24149,
468373,
},
["Signo do Sincretista"] = {
24160,
468330,
},
["Abraço da Morte"] = {
24161,
468347,
},
["Chamado do Falcão"] = {
24162,
468325,
},
["Abraço Protetor do Voduzeiro"] = {
24163,
},
["Presença de Visão"] = {
24164,
468380,
},
["Mandinga Azarenta"] = {
24165,
468365,
},
["Aura Profética"] = {
24167,
468342,
},
["Carícia do Animista"] = {
24168,
468314,
},
["Tributo a Uther"] = {
24194,
},
["Tributo a Grom"] = {
24195,
},
["Runa da Aurora"] = {
24198,
},
["Decapitar"] = {
25669,
467819,
},
["Raptor Razzashi Veloz"] = {
24242,
},
["Enfileirar Cabeças"] = {
24245,
},
["Corte Zulian"] = {
24251,
467738,
},
["Tigre Zulian Veloz"] = {
24252,
},
["Sibilo da Serpente"] = {
24254,
},
["Golpe Esmagador de Jeklik"] = {
24257,
467642,
},
["Extinguir"] = {
24264,
},
["Acelerador Cerebral de Mar'li"] = {
24268,
},
["Punctured Voodoo Doll DRU DND"] = {
24279,
468559,
},
["Punctured Voodoo Doll HUN DND"] = {
24280,
468563,
},
["Punctured Voodoo Doll ROG DND"] = {
24281,
468560,
},
["Punctured Voodoo Doll MAG DND"] = {
24282,
468556,
},
["Punctured Voodoo Doll PRT DND"] = {
24284,
468558,
},
["Punctured Voodoo Doll PAL DND"] = {
24285,
468562,
},
["Punctured Voodoo Doll SHM DND"] = {
24288,
468555,
},
["Punctured Voodoo Doll WAR DND"] = {
24289,
468552,
},
["Punctured Voodoo Doll WLK DND"] = {
24290,
},
["Linha de Pesca de Etérnio"] = {
24302,
},
["Sifão de Sangue"] = {
1299948,
},
["Lançamento do Pontal do Pagle – Criar Isca para Gambalama"] = {
24325,
},
["Reviver"] = {
437138,
},
["Anzol do Pescador-mestre"] = {
24347,
},
["Resistência ao Medo 4"] = {
24351,
},
["Olhar de Demossauro"] = {
24352,
},
["Dente de Demossauro"] = {
24353,
},
["Bênção das Contas de Oração"] = {
24354,
},
["Óculos Vinassangre"] = {
24356,
},
["Lente Vinassangre"] = {
24357,
},
["Sonho sem Sonhos Maior"] = {
24360,
},
["Elixir Elevado de Sangue de Troll"] = {
24361,
24368,
},
["Perícia Arma de Punho de 1M Aumentada"] = {
24362,
},
["Ação Desimpedida Ativa"] = {
24364,
},
["Elixir de Sangue de Mago"] = {
24365,
},
["Poção Maior do Sono sem Sonhos"] = {
24366,
},
["Poção de Ação Vivaz"] = {
24367,
},
["Destruir Biju"] = {
24377,
1213146,
},
["Espírito de Zanza"] = {
24382,
},
["Rapidez de Zanza"] = {
24383,
},
["Mangaroma"] = {
24384,
},
["Dano Cerebral"] = {
1290950,
},
["Fogo do Caos"] = {
24389,
},
["Descarga Gelada"] = {
24392,
},
["Botas Ferro Negro"] = {
24399,
},
["Ração de Campanha da Bacia Arathi"] = {
24409,
},
["Ração de Ferro da Bacia Arathi"] = {
24410,
},
["Ração Enriquecida da Bacia Arathi"] = {
24411,
},
["Reflexo de Zanza"] = {
24417,
},
["Ensopado Grosso de Crocolisco"] = {
24418,
},
["Sinete Zandalar de Serenidade"] = {
24420,
},
["Sinete Zandalar de Mojo"] = {
24421,
},
["Sinete Zandalar de Poder"] = {
24422,
},
["Frasco de Diamante"] = {
1318073,
},
["Chuva de Fogo/Fogo do Inferno Aprimorados"] = {
24430,
},
["Fogo Estelar/Ira Aprimorados"] = {
24433,
468260,
},
["Copy of Improved Mana/Health Totems"] = {
24436,
},
["Bênçãos Aprimoradas"] = {
435984,
},
["Luz Brilhante"] = {
24498,
468461,
},
["Escudo Carregado"] = {
24499,
468460,
},
["Reconcentrar"] = {
24531,
},
["Estouro de Energia"] = {
24532,
468458,
},
["Toque de Cura Ágil"] = {
24542,
},
["Destruição Maciça"] = {
24543,
468540,
},
["Potência Arcana"] = {
24544,
},
["Cura Rápida"] = {
24546,
468531,
},
["Armadura Frágil"] = {
24574,
446310,
},
["Montaria Cromática"] = {
24576,
},
["Carretel Quebrado de Pagle"] = {
24610,
468164,
},
["Poder Instável"] = {
24658,
},
["Força Inquieta"] = {
24661,
},
["Poder de Ataque - Feral (+574)"] = {
24694,
},
["Evocar Murquinho"] = {
24696,
},
["Poder de Ataque - Feral (+280)"] = {
24697,
},
["Peitoral de Escama de Sonhos"] = {
24703,
1213751,
},
["Lançar Bomba Fedida"] = {
24706,
},
["Fantasia de Pirata"] = {
24717,
},
["Fantasia de Ninja"] = {
24718,
466596,
},
["Fantasia de Gnomo Leproso"] = {
24719,
},
["Fantasia Aleatória"] = {
24720,
},
["Fantasia de Esqueleto"] = {
24724,
},
["Delegar Agente de Nosdormu"] = {
24726,
},
["Fantasia de Morcego"] = {
24733,
},
["Fantasia de Fantasma"] = {
24737,
},
["Fantasia de Fogo-fátuo"] = {
24741,
},
["Disfarce de Sectário do Crepúsculo"] = {
24748,
24782,
},
["Desenhar Glifos Antigos"] = {
24815,
},
["Estilhaçar Gema Anímica"] = {
24828,
},
["Megalito Sagrado"] = {
24833,
},
["Braçadeiras Cospefogo"] = {
24846,
1213726,
},
["Manoplas Cospefogo"] = {
24847,
1213728,
},
["Peitoral Cospefogo"] = {
24848,
1213731,
},
["Braçadeiras Espreitareia"] = {
24849,
1213717,
},
["Manoplas Espreitareia"] = {
24850,
1213720,
},
["Peitoral Espreitareia"] = {
24851,
1213723,
},
["Orbe Santificado"] = {
24865,
},
["Criar Escudo Chamariz: Fogo"] = {
24874,
},
["Signo Terreno"] = {
24884,
},
["Criar Escudo Chamariz: Ar"] = {
24885,
},
["Criar Escudo Chamariz: Terra"] = {
24887,
},
["Criar Escudo Chamariz: Água"] = {
24888,
},
["Criar Sinete Chamariz: Fogo"] = {
24889,
},
["Criar Sinete Chamariz: Ar"] = {
24890,
},
["Criar Sinete Chamariz: Terra"] = {
24891,
},
["Criar Sinete Chamariz: Água"] = {
24892,
},
["Criar Cetro Chamariz: Fogo"] = {
24895,
},
["Criar Cetro Chamariz: Ar"] = {
24896,
},
["Criar Cetro Chamariz: Terra"] = {
24897,
},
["Criar Cetro Chamariz: Água"] = {
24898,
},
["Perneiras Rúnicas Estígias"] = {
24901,
},
["Cinto Rúnico Estígio"] = {
24902,
},
["Botas Rúnicas Estígias"] = {
24903,
},
["Manoplas Runanegra"] = {
24912,
},
["Elmo Runanegra"] = {
24913,
},
["Peitoral Runanegra"] = {
24914,
},
["Gostosura do Noturnália"] = {
24930,
},
["Túnica de Dragonete Negro"] = {
24940,
},
["Limpar Bomba Fedida"] = {
24973,
},
["Impacto Ácido"] = {
24993,
1215377,
},
["Cura das Eras"] = {
24998,
1213147,
},
["Evocar Murki"] = {
25018,
},
["Rum Rumsey Claro"] = {
25037,
},
["Encantamento de Ameaça – Luvas"] = {
25072,
},
["Encantamento de Poder Sombrio – Luvas"] = {
25073,
},
["Encantamento de Poder Gélido – Luvas"] = {
25074,
},
["Encantamento de Poder Ígneo – Luvas"] = {
25078,
},
["Encantamento de Poder de Cura – Luvas"] = {
25079,
},
["Encantamento Superior de Agilidade – Luvas"] = {
25080,
},
["Encantamento Maior de Resistência ao Fogo – Manto"] = {
25081,
},
["Encantamento Maior de Resistência à Natureza – Manto"] = {
25082,
},
["Encantamento de Furtividade – Manto"] = {
25083,
},
["Encantamento de Sutileza – Manto"] = {
25084,
},
["Encantamento de Esquiva – Manto"] = {
25086,
},
["Óleo Menor de Teurgo"] = {
25117,
25124,
},
["Óleo Menor de Mana"] = {
25118,
25125,
},
["Óleo Inferior de Teurgo"] = {
25119,
25126,
},
["Óleo Inferior de Mana"] = {
25120,
25127,
},
["Óleo de Teurgo"] = {
25121,
25128,
},
["Óleo Brilhante de Teurgo"] = {
25122,
25129,
},
["Óleo Brilhante de Mana"] = {
25123,
25130,
},
["Transmutar: Fogo Elemental"] = {
25146,
},
["Evocar Gosmícula Nojenta"] = {
25162,
},
["Veneno Mortal V"] = {
25347,
25351,
},
["Fogos de Artifício"] = {
25465,
},
["Costeletas Sinistronas de Quiméroco do Funesto"] = {
25659,
},
["Energizar"] = {
1294025,
},
["Narain!"] = {
25688,
},
["Bom Pro Cérebro"] = {
25692,
25693,
},
["Sabichão Defumado"] = {
25704,
},
["Atar Dracônico para Leigos"] = {
25719,
},
["Colocar Saque"] = {
25720,
},
["Rum Rumsey Carta Ouro"] = {
25722,
},
["Disjunção Mística"] = {
25767,
},
["Colocar Boia de Arcanita"] = {
25783,
},
["Tocha de Evocação Demoníaca"] = {
25793,
},
["Rum Rumsey Carta Negra"] = {
25804,
},
["Bombinhas"] = {
25822,
},
["Holofote"] = {
25823,
},
["Evocar Tubarinho"] = {
25849,
},
["Cabeça nas Nuvens"] = {
25851,
1307411,
},
["Caneca Festiva Vazia"] = {
25853,
},
["Transformação em Rena"] = {
25860,
434495,
},
["Evocar Tanque de Batalha Qiraji Preto"] = {
26656,
},
["Golpe Terreno"] = {
25891,
1214278,
},
["Dádiva da Terra"] = {
25892,
},
["Impacto de Feitiço"] = {
25906,
1214280,
},
["Evocar Tanque de Batalha Qiraji Azul"] = {
25953,
},
["Delícia de Sabichão"] = {
25954,
},
["Bolo de Frutas com Carne Moída do Gracco"] = {
25990,
},
["Visco"] = {
26004,
},
["Brinde"] = {
26008,
},
["Evocar Yeti Mecânico Pacato"] = {
26010,
},
["QAEnchant Boots +8% Speed"] = {
26019,
},
["QAEnchant Gloves +5 Herbalism"] = {
26020,
},
["Amoras do Botão Selvagem"] = {
26030,
},
["Evocar Tanque de Batalha Qiraji Vermelho"] = {
26054,
},
["Evocar Tanque de Batalha Qiraji Amarelo"] = {
26055,
},
["Evocar Tanque de Batalha Qiraji Verde"] = {
26056,
},
["Defensor dos Presamatos"] = {
26066,
1318470,
},
["Evocar Greench Mecânico"] = {
26067,
},
["Alegria das Festas"] = {
26074,
},
["Bolsa de Almas"] = {
26085,
},
["Bolsa de Tecido Vil"] = {
26086,
},
["Bolsa Principal de Tecido Vil"] = {
26087,
},
["Pisada Trovejante"] = {
1320498,
},
["Vestígio de Loucura"] = {
26108,
1214205,
},
["Poder de Ataque - Feral (+140)"] = {
26153,
},
["Percepção Obsidiana"] = {
26166,
1214233,
},
["Aguilhões Quitinosos"] = {
26168,
1214263,
},
["Resistir ao Silêncio 10"] = {
26208,
},
["Dim Sum"] = {
26263,
},
["Criar Pedra de Eluna"] = {
26265,
},
["Elixir de Poder Sagrado"] = {
26277,
},
["Luvas do Véu da Tempestade"] = {
26279,
},
["Foguete Vermelho Pequeno"] = {
26286,
26418,
},
["Foguete Azul Pequeno"] = {
26291,
26416,
},
["Foguete Verde Pequeno"] = {
26292,
26417,
},
["Foguete Roxo Pequeno"] = {
26293,
1319154,
},
["Foguete Branco Pequeno"] = {
26294,
1319155,
},
["Foguete Amarelo Pequeno"] = {
26295,
1319156,
},
["Criar Lançador de Foguetes de Fogos de Artifício"] = {
26298,
},
["Cria um Lança-foguetes de Salva"] = {
26299,
},
["Salva de Fogos de Artifício Azuis"] = {
26304,
},
["Salva de Fogos de Artifício Verdes"] = {
26325,
},
["Salva de Fogos de Artifício Roxos"] = {
26326,
},
["Salva de Fogos de Artifício Vermelhos"] = {
26327,
},
["Salva de Fogos de Artifício Brancos"] = {
26328,
},
["Salva de Fogos de Artifício Amarelos"] = {
26329,
},
["Foguete Azul Grande"] = {
26333,
26420,
},
["Foguete Verde Grande"] = {
26334,
26421,
},
["Foguete Roxo Grande"] = {
26335,
1319157,
},
["Foguete Vermelho Grande"] = {
26336,
26422,
},
["Foguete Branco Grande"] = {
26337,
1319158,
},
["Foguete Amarelo Grande"] = {
26338,
1319159,
},
["Convite Lunar"] = {
26373,
},
["Vela de Eluna"] = {
26374,
},
["Álcool Brilho da Lua"] = {
26389,
},
["Chamado do Tentáculo"] = {
26391,
1214206,
},
["Mortalha Arcana"] = {
26400,
},
["Vestido do Festival"] = {
26403,
},
["Roupa do Festival"] = {
26407,
},
["Salva de Foguetes Azuis"] = {
26423,
},
["Salva de Foguetes Verdes"] = {
26424,
},
["Salva de Foguetes Vermelhos"] = {
26425,
},
["Grande Salva de Foguetes Azuis"] = {
26426,
},
["Grande Salva de Foguetes Verdes"] = {
26427,
},
["Grande Salva de Foguetes Vermelhos"] = {
26428,
},
["Lançador de Fogos de Artifício"] = {
26442,
},
["Lançador de Salva de Fogos de Artifício"] = {
26443,
},
["Escudo Mercurial"] = {
26463,
1213209,
},
["Escudo Persistente"] = {
26467,
},
["Evocar Boneco de Neve"] = {
26469,
},
["Distintivo dos Zanguardas"] = {
26480,
},
["Salva Grande de Fogos de Artifício Azuis"] = {
26488,
},
["Salva Grande de Fogos de Artifício Verdes"] = {
26490,
},
["Salva Grande de Fogos de Artifício Roxos"] = {
26516,
},
["Salva de Fogos de Artifício Vermelhos Grande"] = {
26517,
},
["Salva Grande de Fogos de Artifício Brancos"] = {
26518,
},
["Salva Grande de Fogos de Artifício Amarelos"] = {
26519,
},
["Foguete Lunar da Sorte"] = {
26521,
},
["Evocar Rena-do-inverno"] = {
26529,
},
["Evocar Ajudante"] = {
26532,
26541,
},
["Anular"] = {
1225291,
},
["Abrindo Arca do Escaravelho"] = {
26587,
},
["Abrindo Arca do Escaravelho Maior"] = {
26588,
},
["Criar Coração Doce"] = {
26678,
},
["Colônia"] = {
26681,
},
["Perfume"] = {
26682,
},
["QAEnchant Weapon +20 Spirit"] = {
26743,
},
["Fragmento da Estrela Caída"] = {
26789,
1214214,
},
["QAEnchant Weapon +15 Agility"] = {
26792,
},
["QAEnchant Weapon +22 Intellect"] = {
26793,
},
["Toalha de Piquenique"] = {
26846,
},
["Dar Bracelete da Amizade"] = {
26899,
},
["Furtividade 8"] = {
27037,
},
["Vida de Ajudante Aumentada +3%"] = {
27038,
},
["Crítico de Ajudante Aumentado +2%"] = {
27043,
},
["QAEnchant Weapon +15 Strength"] = {
27093,
},
["QAEnchant Weapon Unholy"] = {
27102,
},
["QAEnchant Weapon Lifestealing"] = {
27104,
},
["QAEnchant Chest +4 Stats"] = {
27107,
},
["QAEnchant Gloves +20 Frost Damage"] = {
27108,
},
["QAEnchant Gloves +20 Fire Damage"] = {
27109,
},
["QAEnchant Gloves +20 Shadow Damage"] = {
27110,
},
["QAEnchant Gloves +30 Healing"] = {
27111,
},
["QAEnchant Gloves +15 Agility"] = {
27112,
},
["QAEnchant Gloves +2% Threat"] = {
27113,
},
["QAEnchant Gloves +5 Skinning"] = {
27114,
},
["QAEnchant Bracer +4 Mana\\5"] = {
27115,
},
["QAEnchant Bracer +24 Healing"] = {
27116,
},
["QAEnchant Shield +2% Block Chance"] = {
27117,
},
["QAEnchant Cloak +15 Fire Resistance"] = {
27118,
},
["QAEnchant Cloak +15 Nature Resistance"] = {
27119,
},
["QAEnchant Cloak +8 Stealth"] = {
27120,
},
["QAEnchant Cloak -2% Threat"] = {
27121,
},
["QAEnchant Cloak +1% Dodge"] = {
27122,
},
["Parte Esquerda do Amuleto do Lorde Valthalak"] = {
27146,
},
["Summon Mor Grayhoof DND"] = {
27184,
},
["Summon Isalien DND"] = {
27190,
},
["Summon Jarien and Sothos DND"] = {
27191,
},
["Summon Kormok DND"] = {
27201,
},
["Summon Lord Valthalak DND"] = {
27202,
},
["Summon Various DND"] = {
27203,
},
["Dano de Ajudante Aumentado +3%"] = {
27206,
468268,
},
["Armadura de Ajudante Aumentada +10%"] = {
27225,
},
["Evocar Gurquinha"] = {
27241,
},
["Instill Lord Valthalak's Spirit DND"] = {
27360,
},
["Destilador Ectoplásmico"] = {
27433,
},
["Summon Thelrin DND"] = {
27517,
},
["Dano Mágico Reduzido"] = {
27518,
1214276,
},
["Gatilho de Drenar Mana"] = {
27522,
1214258,
},
["Armadura Obsidiana"] = {
27539,
1215508,
},
["Gatilho de Silêncio"] = {
27561,
1214272,
},
["Evocar Ligeirinho Coração"] = {
27570,
},
["Cascata de Rosas"] = {
27571,
},
["Cinto Pesado de Obsidiana"] = {
27585,
1213746,
},
["Escudo Serrilhado Obsidiano"] = {
27586,
1214270,
},
["Peitoral Grosso de Obsidiana"] = {
27587,
1215507,
},
["Cinto Leve de Obsidiana"] = {
27588,
1213748,
},
["Garra Negra do Destruidor"] = {
27589,
1214257,
},
["Túnica de Malha de Obsidiana"] = {
27590,
1214274,
},
["Revelador Extradimensional de Fantasmas"] = {
27616,
},
["Elixir de Resistência"] = {
27652,
},
["Elixir de Esquiva"] = {
27653,
},
["Saco de Magitrama Encantado"] = {
27658,
},
["Bolsa de Runatrama Encantada"] = {
27659,
},
["Grande Saco de Encantamentos"] = {
27660,
},
["Tolo Apaixonado"] = {
27661,
},
["Atirar Flecha de Cupido"] = {
27662,
},
["Presente de Amizade de Ventobravo"] = {
27664,
},
["Presente de Amizade de Altaforja"] = {
27665,
},
["Presente de Amizade de Darnassus"] = {
27666,
},
["Criar Coleção de Presentes da Aliança"] = {
27667,
},
["Criar Coleção de Presentes da Horda"] = {
27668,
},
["Presente de Amizade de Orgrimmar"] = {
27669,
},
["Presente de Amizade do Penhasco do Trovão"] = {
27670,
},
["Presente de Amizade da Cidade Baixa"] = {
27671,
},
["Infusão Cromática"] = {
462636,
},
["Prece de Proteção Sombria"] = {
27683,
},
["Criar Saco de Pão Caseiro de Ventobravo"] = {
27700,
},
["Criar Monte de Cartões de Ventobravo"] = {
27701,
},
["Criar Juras de Lealdade de Ventobravo"] = {
27702,
},
["Criar Embrulho de Cartões de Altaforja"] = {
27703,
},
["Criar Juras de Lealdade de Altaforja"] = {
27704,
},
["Criar Engradado de Cerveja Caseira de Altaforja"] = {
27706,
},
["Criar Caixa de Artigos de Madeira de Darnassus"] = {
27708,
},
["Criar Pilha de Cartões de Darnassus"] = {
27709,
},
["Criar Juras de Lealdade de Darnassus"] = {
27710,
},
["Criar Pacote de Cartões de Orgrimmar"] = {
27711,
},
["Criar Caixa com Tortas Fresquinhas de Orgrimmar"] = {
27712,
},
["Criar Juras de Lealdade de Orgrimmar"] = {
27713,
},
["Criar Cesta de Flores do Penhasco do Trovão"] = {
27714,
},
["Criar Mochila de Cartões do Penhasco do Trovão"] = {
27715,
},
["Criar Juras de Lealdade do Penhasco do Trovão"] = {
27716,
},
["Criar Livro de Poesias Românticas da Cidade Baixa"] = {
27717,
},
["Criar Braçada de Cartões da Cidade Baixa"] = {
27718,
},
["Criar Juras de Lealdade da Cidade Baixa"] = {
27719,
},
["Delícia de Leitelho"] = {
27720,
},
["Creme Tutta Fruta"] = {
27721,
},
["Doce Surpresa"] = {
27722,
},
["Desejo Negro"] = {
27723,
},
["Bolsa de Herborismo Cenariana"] = {
27724,
},
["Algibeira de Cenarius"] = {
27725,
},
["Parte Direita do Amuleto do Lord Valthalak"] = {
27738,
},
["Parte Superior do Amuleto do Lorde Valthalak"] = {
27739,
},
["Custo de Contracorrente Reduzido"] = {
27797,
},
["Perneiras Titânicas"] = {
27829,
},
["Persuasor"] = {
27830,
},
["Lâmina do Sábio"] = {
27832,
},
["Encantamento de Agilidade - Arma de 2M"] = {
27837,
},
["Lançamento Mais Rápido do Toque de Cura"] = {
27846,
},
["Custo de Purificação Reduzido"] = {
27847,
},
["Aumento na Duração de Selos"] = {
27848,
},
["Custo de Purificar e Limpar Reduzido"] = {
27850,
},
["Custo Reduzido de Garra e Estraçalhar"] = {
27851,
},
["Cura de Recrescimento Aumentada"] = {
27853,
},
["Onda Curativa Menor Aumentada"] = {
27855,
},
["Dano de Choque Aumentado"] = {
27859,
},
["Runa Negra"] = {
27869,
},
["[PH] Get Token"] = {
27922,
},
[""] = {
1320332,
},
["[PH] Buttress Activator"] = {
28086,
},
["Poder do Guardião"] = {
28142,
28143,
28144,
28145,
1219552,
1219553,
1219557,
1219558,
},
["Portal: Karazhan"] = {
28148,
},
["Poder de Ataque - Feral (+420)"] = {
28154,
},
["Guarda Selvagem"] = {
28161,
},
["Guardassombra"] = {
28165,
},
["Ascendência"] = {
28200,
},
["Luvas Glaciais"] = {
28205,
},
["Colete Glacial"] = {
28207,
},
["Manto Glacial"] = {
28208,
},
["Pulsos Glaciais"] = {
28209,
},
["Abraço de Gaia"] = {
28210,
},
["Túnica Polar"] = {
28219,
},
["Luvas Polares"] = {
28220,
},
["Braçadeiras Polares"] = {
28221,
},
["Peitoral de Escama Gelada"] = {
28222,
},
["Manoplas de Escama Gelada"] = {
28223,
},
["Braçadeiras de Escama Gelada"] = {
28224,
},
["Peitoral da Perdição Gélida"] = {
28242,
},
["Manoplas da Perdição Gélida"] = {
28243,
},
["Braçadeiras da Perdição Gélida"] = {
28244,
},
["Polimorfia: Vaca"] = {
28270,
},
["A Crematória"] = {
28282,
},
["Montagem do Cajado de Atiesh"] = {
28324,
},
["Controlador de Tonque a Vapor"] = {
28327,
45440,
},
["Sifão Dimensional"] = {
28347,
},
["Exorcizar Atiesh"] = {
28354,
},
["Chamado da Crematória"] = {
28414,
},
["Peitoral Vinaferro"] = {
28461,
1213715,
},
["Luvas Vinaferro"] = {
28462,
1213711,
},
["Cinto Vinaferro"] = {
28463,
1213709,
},
["Elmo de Sarça"] = {
28472,
1213738,
},
["Botas de Sarça"] = {
28473,
1213736,
},
["Cinto de Sarça"] = {
28474,
1213734,
},
["Colete Silvestre"] = {
28480,
1213744,
},
["Coroa Silvestre"] = {
28481,
1213742,
},
["Omoplatas Silvestres"] = {
28482,
1213740,
},
["Summon Terky"] = {
28487,
},
["Summon Poley"] = {
28505,
},
["Aumento do Dano de Tiro Múltiplo"] = {
28539,
459593,
},
["Dreno de Vida"] = {
423304,
},
["Poder de Ataque - Feral (+305)"] = {
28717,
},
["Evocar Ligeirinho"] = {
28738,
},
["Evocar Sr. Leitão"] = {
28739,
},
["Evocar Bigodes"] = {
28740,
},
["Missão – Preparar Papéis de Serviço em Campanha"] = {
28745,
},
["Infusão de Mana"] = {
28760,
1219506,
},
["Glifo de Deflexão"] = {
28773,
1219520,
},
["Escudo do Matador"] = {
28777,
1219519,
},
["Reflexão de Repugnaz"] = {
28778,
1219501,
},
["Essência de Sapphiron"] = {
28779,
1219515,
},
["Olho dos Mortos"] = {
28780,
1219513,
},
["Palavra do Degelo"] = {
28800,
},
["Jogar Combustível na Fogueira"] = {
28806,
},
["Compensação do Toque de Cura"] = {
28847,
},
["Cura de Clarão de Luz Aumentada"] = {
28851,
},
["Incunábulo da Divindade"] = {
28853,
},
["Custo Reduzido de Malho e Patada"] = {
28855,
},
["Cargas de Escudo de Água Aprimoradas"] = {
28856,
},
["Dano de Raio Aumentado"] = {
28857,
},
["O Olho da Diminuição"] = {
28862,
1219503,
},
["Consumição"] = {
1231330,
},
["Evocar Espírito do Verão"] = {
28871,
},
["Arma Consagrada"] = {
28891,
469647,
1224422,
},
["Óleo Abençoado de Teurgo"] = {
28898,
1224410,
},
["Transform to Dancer"] = {
29004,
},
["Bubbly Refreshment"] = {
29006,
},
["Fizzy Energy Drink"] = {
29029,
},
["Tasty Summer Treat"] = {
29041,
},
["Refreshing Red Apple"] = {
29055,
},
["Corcel Descarnado"] = {
29059,
},
["Tostar Orcmellow"] = {
29116,
},
["Descarga Elétrica"] = {
29150,
1220536,
},
["Pegada Estígia"] = {
29162,
1220521,
},
["Cerveja Tremeluz"] = {
29236,
},
["Evocar Elemental das Cinzas"] = {
29305,
},
["Test Sapper Charge"] = {
29324,
},
["Pão doce tostado no fogo"] = {
29332,
},
["Linguiça do Solstício"] = {
29333,
},
["Orcmellow tostado"] = {
29334,
},
["Torta de sabugo"] = {
29335,
},
["Poder do Flagelo"] = {
29467,
29483,
1219510,
1219512,
},
["Resiliência do Flagelo"] = {
29475,
1219507,
},
["Fortitude do Flagelo"] = {
29480,
1219511,
},
["A Carapaça do Escavador"] = {
29506,
1213375,
},
["Jom Gabbar"] = {
29602,
1213366,
},
["Bala de Canhão Flamejante"] = {
29639,
},
["Disparo de Aguilhão"] = {
29646,
},
["Cápsula Flamejante"] = {
29647,
},
["Disparo Peçonhento"] = {
29653,
},
["Aguilhão do Guardião"] = {
29655,
},
["Pastilha de Cristal"] = {
30018,
},
["Bandagem Infusa com Cristal"] = {
30021,
},
["Receita: Pastilha de Cristal"] = {
30048,
},
["Marca Inferior da Aurora"] = {
30088,
},
["Marca da Aurora"] = {
30089,
},
["Marca Maior da Aurora"] = {
30090,
},
["Evocar Cria de Tigre Branco"] = {
30152,
},
["Evocar Filhote de Hipogrifo"] = {
30156,
},
["Fogo de Artifício Roxo"] = {
30161,
},
["Coquetel de Sumo de Pulmão Permanente"] = {
30164,
},
["Fantasia de Ogro Roxo"] = {
30167,
},
["Amostra de Escórpode Macetado Permanente"] = {
30173,
},
["Tartaruga de Montaria"] = {
30174,
},
["Composto de Córtex Cerebral Permanente"] = {
30175,
},
["Chiclete de Moela Permanente"] = {
30177,
},
["B.O.M.B.A. Permanente"] = {
30178,
},
["QAEnchant Weapon - Fiery Weapon"] = {
30183,
},
["QAEnchant Gloves +5 Fishing"] = {
30187,
},
["QAEnchant Gloves - Riding Skill"] = {
30190,
},
["QAEnchant 2H Weapom +25 Agility"] = {
30229,
},
["Sentidos Aguçados"] = {
30297,
},
["Reflexo de Zanza Inesgotável"] = {
30331,
},
["Espírito de Zanza Permanente"] = {
30336,
},
["Rapidez de Zanza Permanente"] = {
30338,
},
["Aspecto da Víbora"] = {
415423,
},
["Demônio das Sombras"] = {
401977,
},
["Aboborito Sinistro"] = {
42609,
},
["Localizar Peixes"] = {
43308,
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
["Aprendizagem"] = {
55884,
402265,
},
["Ravassauro Pelenoso"] = {
64659,
},
["Evocar Filhote de Pelenoso"] = {
65183,
},
["Lanterna Lunar"] = {
104047,
},
["Lanterna do Festival"] = {
104049,
},
["Kit de sobrevivência do Atendimento ao Cliente"] = {
308395,
},
["Restaurando"] = {
349863,
},
["VIRA! VIRA! VIRA! VIROU!"] = {
363881,
},
["Eletricidade Estática"] = {
1294477,
},
["Poção Maior do Reparador"] = {
1251744,
1251946,
},
["Arremessar Tocha"] = {
367062,
1293966,
},
["Pedra Mortal Maior"] = {
370289,
},
["Runa de Teleporte: Antecâmara"] = {
370301,
},
["Orbe da Corrupção"] = {
370303,
},
["Bastão da Necromancia"] = {
370308,
},
["Aglomerado de Esporos Fúngicos"] = {
370336,
},
["Runa de Teleporte: Covil da Serpe Gélida"] = {
370343,
},
["Adaga Ritualística"] = {
370347,
},
["Filactério Infalível"] = {
370391,
},
["Máscara da Morte"] = {
370423,
},
["Artefato Esqueletal"] = {
370531,
},
["Runa da Fortuna"] = {
370630,
},
["Evocar Corcel Descarnado"] = {
381599,
},
["Poste de Amarrar Esqueletal"] = {
370647,
},
["Raios de Thaddius"] = {
370831,
},
["Dádiva da Aranha"] = {
370832,
},
["Evocar Aranha"] = {
1314364,
},
["Gostosura no Bolso"] = {
398117,
},
["Saque Rápido"] = {
398197,
},
["Runecarving Test - Crippling Poison"] = {
398608,
},
["Gravar Peitoral - Mistura Mortífera"] = {
400080,
},
["Gravar Calça - No Meio da Testa"] = {
400081,
},
["Gravar Peitoral - Só Um Arranhão"] = {
400082,
},
["Gravas Botas - Adaptar à Situação"] = {
400093,
},
["Gravar Luvas - Mutilar"] = {
400094,
},
["Gravar Peitoral - Saque Rápido"] = {
400095,
},
["Gravar Cinto - Lançar Shuriken"] = {
400096,
},
["Gravar Calça - Dança de Lâminas"] = {
400099,
},
["Gravar Cinto - Passo Furtivo"] = {
400101,
},
["Gravar Calça - Envenenar"] = {
400102,
},
["Gravar Luvas - Golpe Sombrio"] = {
400105,
},
["Runogravura: Aprender Runa do Picote"] = {
401489,
},
["Escavar Tesouro"] = {
401617,
416304,
417433,
418599,
421424,
},
["Traduzir Anotações de Feitiços"] = {
401681,
402308,
402311,
402319,
418347,
420794,
421596,
424645,
426359,
},
["Gravar Manto - Salva Arcana"] = {
401722,
},
["Gravar Elmo - Embalo de Fogo"] = {
401749,
},
["Gravar Botas - Congelamento Cerebral"] = {
401752,
},
["Gravar Elmo - Proteção Avançada"] = {
401754,
},
["Gravar Luvas - Impacto Arcano"] = {
401757,
},
["Gravar Peitoral - Combustão"] = {
401759,
},
["Gravar Luvas - Lança de Gelo"] = {
401760,
},
["Gravar Braçadeiras - Retroceder Tempo"] = {
401761,
},
["Gravar Cinto - Seta de Fogofrio"] = {
401762,
},
["Gravar Cinto - Salva de Mísseis"] = {
401763,
},
["Gravar Manto - Superaquecimento"] = {
401764,
},
["Gravar Peitoral - Dedos Glaciais"] = {
401765,
},
["Gravar Peitoral - Regeneração"] = {
401767,
},
["Gravar Calça - Chama Viva"] = {
401768,
},
["Combinar Partes do Mapa"] = {
401847,
416288,
417434,
418600,
421425,
},
["Gravar Calça - Prece da Recomposição"] = {
402848,
},
["Gravar Luvas - Palavra Sombria: Morte"] = {
402849,
},
["Gravar Manto - Proteção Anímica"] = {
402850,
},
["Gravar Calça - Homúnculos"] = {
402852,
},
["Gravar Manto - Cura Vinculada"] = {
402853,
},
["Gravar Calça - Dor Compartilhada"] = {
402854,
},
["Gravar Botas - Supressão de Dor"] = {
402855,
},
["Gravar Manto - Toque Vampírico"] = {
402857,
},
["Gravar Luvas - Círculo de Cura"] = {
402859,
},
["Gravar Luvas - Penitência"] = {
402862,
},
["Gravar Elmo - Olho do Caos"] = {
402864,
},
["Gancho de Açougue"] = {
403228,
},
["Gravar Botas - Regeneração Enfurecida"] = {
403467,
},
["Gravar Luvas - Ímpeto da Vitória"] = {
403470,
},
["Gravar Botas - Comprar Briga"] = {
403472,
},
["Gravar Peitoral - Frenesi de Sangue"] = {
403474,
},
["Gravar Luvas - Devastar"] = {
403475,
},
["Gravar Calça - Trovão Furioso"] = {
403476,
},
["Gravar Peitoral - Flagelação"] = {
403480,
},
["Gravar Elmo - Raiva Infinita"] = {
403489,
},
["Armadura Vil"] = {
403619,
},
["Gravar Luvas - Assombrar"] = {
403919,
},
["Gravar Manto - Sifão da Alma"] = {
403920,
},
["Gravar Luvas - Seta do Caos"] = {
403925,
},
["Gravar Peitoral - Mestre Canalizador"] = {
403932,
},
["Gravar Luvas - Salva de Setas Sombrias"] = {
403936,
},
["Gravar Peitoral - Lago de Fogo"] = {
403937,
},
["Gravar Luvas - Metamorfose"] = {
403938,
},
["Combinar Peças de Runa"] = {
406651,
},
["Impacto das Profundezas"] = {
406746,
},
["Evocar Soboz"] = {
407580,
417056,
417315,
418065,
},
["Ira Vingativa"] = {
407788,
},
["Selo do Martírio"] = {
407798,
},
["Oferenda de Sangue"] = {
408755,
426639,
},
["Aprender Relíquia"] = {
408824,
421508,
},
["Incunábulo da Descoberta"] = {
408833,
},
["Gravar Cinto - Raiva Concentrada"] = {
409163,
},
["Aprender Relíquia (Julgamento)"] = {
409920,
},
["Incunábulo do Julgamento"] = {
409930,
},
["Sobrecarga"] = {
454469,
},
["Exterminador de Najas"] = {
410115,
},
["Gravar Luvas - Foco de Luz"] = {
409999,
},
["Gravar Luvas - Ato de Bravura"] = {
410001,
},
["Gravar Luvas - Golpe do Cruzado"] = {
410002,
},
["Gravar Calça - Proficiência em Auras"] = {
416037,
},
["Gravar Calça - Escudo do Vingador"] = {
410008,
},
["Gravar Calça - Mão do Sacrifício"] = {
410010,
},
["Gravar Calça - Modelo de Inspiração"] = {
410011,
},
["Gravar Braçadeiras - Martelo do Íntegro"] = {
410013,
},
["Gravar Peitoral - Tempestade Divina"] = {
410014,
},
["Gravar Manto - Luz Divina"] = {
410015,
},
["Gravar Peitoral - Golpe Selvagem"] = {
410021,
},
["Gravar Calça - Rugido Selvagem"] = {
410023,
},
["Gravar Luvas - Destroçar"] = {
410025,
},
["Gravar Botas - Instintos de Sobrevivência"] = {
410027,
},
["Gravar Luvas - Crescimento Silvestre"] = {
410028,
},
["Gravar Cinto - Eclipse"] = {
410029,
},
["Gravar Calça - Brotar da Vida"] = {
410033,
},
["Gravar Cinto - Nutrir"] = {
410059,
},
["Gravar Botas - Estado Onírico"] = {
410060,
},
["Gravar Peitoral - Fúria de Tempesfúria"] = {
410061,
},
["Gravar Cinto - Nova de Fogo"] = {
410093,
},
["Gravar Peitoral - Sobrecarga"] = {
410094,
},
["Gravar Luvas - Estouro de Lava"] = {
410095,
},
["Gravar Peitoral - Especialização em Duas Armas"] = {
410096,
},
["Gravar Luvas - Escudo de Água"] = {
410097,
},
["Gravar Peitoral - Proficiência em Escudo"] = {
410098,
},
["Gravar Calça - Conselho dos Ancestrais"] = {
410099,
},
["Gravar Cinto - Arma da Voragem"] = {
410100,
},
["Gravar Calça - Escudo da Terra"] = {
410101,
},
["Gravar Botas - Espírito do Alfa"] = {
410103,
},
["Gravar Braçadeiras - Contracorrente"] = {
410105,
},
["Gravar Calça - Caminho Telúrico"] = {
410107,
},
["Gravar Cinto - Tiro Firme"] = {
410109,
},
["Gravar Peitoral - Domínio das Feras"] = {
410110,
},
["Gravar Calça - Tiro Mortal"] = {
410111,
},
["Gravar Peitoral - Mestre Atirador Perito"] = {
410113,
},
["Gravar Cinto - Expor Fraqueza"] = {
410114,
},
["Gravar Botas - Especialização em Duas Armas"] = {
410116,
},
["Gravar Botas - Lançador de Armadilhas"] = {
410118,
},
["Gravar Luvas - Tiro Quimérico"] = {
410121,
},
["Gravar Peitoral - Lobo Solitário"] = {
410122,
},
["Gravar Luvas - Tiro Explosivo"] = {
410123,
},
["Aprender Runa de Memória"] = {
410958,
},
["Aprender Runa da Profecia"] = {
410971,
},
["Pôr Isca"] = {
411186,
416772,
418489,
421295,
422488,
428604,
},
["Almíscar de Cão-da-pradaria"] = {
411622,
},
["Disfarce Sagaz?"] = {
412179,
},
["Criar Pomada"] = {
412428,
},
["Filé de Peixe"] = {
412718,
},
["Ícone do Baluarte"] = {
413338,
},
["Ícone Diádico"] = {
413429,
},
["Ícone Lítico"] = {
413432,
},
["Combinar Flores da Pradaria"] = {
413651,
},
["Ícone Jakárico"] = {
413839,
},
["Pôr Coroa da Pradaria"] = {
414724,
},
["Aprender Ídolo (Raiva Ursina)"] = {
414825,
},
["Ídolo de Raiva Ursina"] = {
414826,
},
["Bulbo de Planta"] = {
414953,
},
["Ícone Clástico"] = {
415012,
},
["Ícone Galvânico"] = {
415015,
},
["Exorcista"] = {
415076,
},
["Gravar Manto - Tempestade Carmesim"] = {
415918,
},
["Gravar Manto - Bacamarte"] = {
415922,
},
["Gravar Botas - Atocaiar"] = {
415926,
},
["Gravar Botas - Poder Mágico"] = {
415934,
},
["Gravar Luvas - Bomba Viva"] = {
415936,
},
["Gravar Calça - Regeneração em Massa"] = {
415939,
},
["Gravar Peitoral - Esclarecimento"] = {
415942,
},
["Gravar Cinto - Seta de Gelo Mágico"] = {
415948,
},
["Gravar Elmo - Dor e Sofrimento"] = {
415991,
},
["Gravar Peitoral - Serendipidade"] = {
415995,
},
["Gravar Luvas - Calcinação Mental"] = {
415996,
},
["Gravar Peitoral - Força da Alma"] = {
415997,
},
["Gravar Botas - Postura do Gladiador"] = {
416002,
},
["Gravar Cinto - Fúria Obcecada"] = {
416003,
},
["Gravar Cinto - Rebentação de Sangue"] = {
416004,
},
["Gravar Cinto - Momento Exato"] = {
416005,
},
["Gravura Calça - Agonia Eterna"] = {
416008,
},
["Gravar Peitoral - Táticas Demoníacas"] = {
416009,
},
["Gravar Botas - Conhecimento Demoníaco"] = {
416014,
},
["Gravar Braçadeiras - Incinerar"] = {
416015,
},
["Gravar Botas - Dança dos Perversos"] = {
416017,
},
["Gravar Botas - Escudo Sagrado"] = {
416028,
},
["Gravar Botas - A Arte da Guerra"] = {
416031,
},
["Gravar Botas - Protegido pela Luz"] = {
416035,
},
["Gravar Peitoral - A Lei da Selva"] = {
416042,
},
["Gravar Luvas - Fogo Solar"] = {
416044,
},
["Gravar Luvas - Esmagar Crânio"] = {
416046,
},
["Gravar Calça - Lacerar"] = {
416049,
},
["Gravar Peitoral - Semente Viva"] = {
416050,
},
["Gravar Braçadeiras - Chamas de Eluna"] = {
416051,
},
["Gravar Cinto - Surto de Poder"] = {
416054,
},
["Gravar Elmo - Destreza Mental"] = {
416055,
},
["Gravar Peitoral - Chuva Curativa"] = {
416057,
},
["Gravar Manto - Coerência"] = {
416062,
},
["Gravar Elmo - Queimadura"] = {
416066,
},
["Gravar Elmo - Reflexos Felinos"] = {
416083,
},
["Gravar Elmo - Largar o Dedo"] = {
416085,
},
["Gravar Cinto - Especialista em Corpo a Corpo"] = {
416086,
},
["Gravar Botas - Golpe da Mantícora"] = {
416089,
},
["Gravar Elmo - Matança Veloz"] = {
416090,
},
["Gravar Calça - Treinamento de Franco-atirador"] = {
416091,
},
["Gravar Braçadeiras - Fúria do Raptor"] = {
416093,
},
["Feromônio de Áspide"] = {
416861,
},
["Restauração Aprimorada"] = {
417123,
},
["Experiência de Quase Morte"] = {
424472,
},
["Elixir Videre"] = {
417627,
},
["Forjar Documentos"] = {
417743,
},
["Almíscar de Coelho"] = {
418236,
},
["Sede de Sangue Primeva"] = {
418509,
},
["Penalidade de Resistir ao Fogo -15"] = {
418738,
},
["Ídolo Lunar"] = {
419288,
},
["Lugar Aconchegante como o Lar"] = {
419417,
},
["Ídolo Feroz"] = {
420493,
},
["Pôr Ovo"] = {
420664,
},
["Pôr Estandarte de Guerra"] = {
420666,
},
["Estandarte de Guerra da Horda"] = {
420667,
},
["Alimentar Alma"] = {
420709,
},
["Forma-de-sonho"] = {
1234770,
},
["Ícone Tempestuoso"] = {
420799,
},
["Miragem"] = {
1231806,
},
["Mão Amiga"] = {
420877,
420878,
},
["Acender Barril de Pólvora"] = {
420899,
},
["Arpão de Pesca"] = {
420964,
},
["Poço dos Desejos - Dar Runa"] = {
421197,
},
["Indigestão Infernal"] = {
421262,
},
["Almíscar de Cervo"] = {
421311,
},
["Totem de Batalha"] = {
421406,
},
["Combinar Flores da Clareira"] = {
421436,
},
["Geodo de Caveira"] = {
421479,
},
["Incunábulo das Bênçãos"] = {
421510,
},
["Incunábulo de Justiça"] = {
421535,
},
["Dar Isca"] = {
421599,
},
["Dar Petisco"] = {
422171,
},
["Plantar Sementes de Abóbora"] = {
422387,
},
["Arpão Nodoso"] = {
422397,
},
["Criar Protótipo de Motor"] = {
422477,
},
["Instalar Motor"] = {
422478,
},
["Bate-guelra"] = {
422746,
},
["Veneno Corrosivo Ancestral"] = {
422996,
},
["Poder de ataque: Feral (+59)"] = {
423002,
},
["Trovão Estrondoso"] = {
423003,
},
["Vento Tempestuoso"] = {
423004,
},
["Abertura"] = {
423632,
},
["Lua do Ídolo Desequilibrado"] = {
423186,
},
["Equilíbrio"] = {
423187,
},
["Velocidade de Nado Menor"] = {
423298,
},
["Bônus de Equipamento de Matador de Feras"] = {
423299,
},
["Proteção de M'grrgl"] = {
423300,
},
["Fetiche de Traquinagem"] = {
423474,
},
["Varinha de Domar Mantícora"] = {
423478,
},
["Detecção de Furtividade Menor"] = {
423481,
},
["Imbuir Varinha"] = {
423549,
1234598,
},
["Ídolo Desequilibrado Selvagem"] = {
424336,
},
["Ídolo Desequilibrado Onírico"] = {
424339,
},
["Unidade Retalhadora Autorrecuperável"] = {
424641,
},
["Gravar Calça - Surto Estelar"] = {
424718,
},
["Gravar Cinto - Berserk"] = {
424760,
},
["Gravar Botas - Rei da Selva"] = {
424765,
},
["Reciclar"] = {
424788,
},
["Gravar Luvas - Talho de Sabre"] = {
424984,
},
["Gravar Luvas - Perfídia"] = {
424988,
},
["Gravar Luvas - Adaga de Bloqueio"] = {
424990,
},
["Gravar Peitoral - Atacar das Sombras"] = {
424992,
},
["Passar pelo Portão"] = {
425067,
},
["Combinar Metades de Chave"] = {
425094,
},
["Gravar Cinto - Faca Envenenada"] = {
425102,
},
["Gravar Botas - Mestre do Subterfúgio"] = {
425103,
},
["Gravar Calça - Veias Gélidas"] = {
425170,
},
["Gravar Calça - Surto Arcano"] = {
425171,
},
["Gravar Botas - Preservação Cronostática"] = {
425189,
},
["Gravar Braçadeiras - Palavra de Poder: Barreira"] = {
425213,
},
["Gravar Peitoral - Fé Corrompida"] = {
425215,
},
["Gravar Botas - Peste do Caos"] = {
425216,
},
["Evocar Elemental Decomposto"] = {
425285,
},
["Gravar Cinto - Renovação Potencializada"] = {
425309,
},
["Gravar Cinto - Esperança Renovada"] = {
425310,
},
["Gravar Botas - Espírito do Redentor"] = {
425312,
},
["Gravar Botas - Dispersão"] = {
425314,
},
["Fúria do Clarividente"] = {
425336,
},
["Gravar Calça - Lobo Fantasma Maior"] = {
425343,
},
["Gravar Luvas - Impacto Derretido"] = {
425344,
},
["Gravar Luvas - Golpe Rápido"] = {
425443,
},
["Gravar Peitoral - Golpe Furioso"] = {
425444,
},
["Gravar Peitoral - Armipotente"] = {
425445,
},
["Gravar Calça - Consumido pela Raiva"] = {
425446,
},
["Gravar Calça - Ataque Frenético"] = {
425447,
},
["Devorador do Sonho"] = {
451439,
},
["Gravar Calça - Pacto Demoníaco"] = {
425476,
},
["Gravar Calça - Graça Demoníaca"] = {
425477,
},
["Jogar Isca"] = {
425497,
},
["Trompa de Lordaeron"] = {
425600,
},
["Gravar Peitoral - Solo Consagrado"] = {
425618,
},
["Gravar Peitoral - Égide"] = {
425619,
},
["Gravar Calça - Repreensão"] = {
425621,
},
["Gravar Luvas - Trinchar"] = {
425758,
},
["Gravar Peitoral - Golpes de Naja"] = {
425759,
},
["Gravar Calça - Espalhar de Serpente"] = {
425760,
},
["Gravar Calça - Ataque Flanqueante"] = {
425762,
},
["Fadiga de Arena"] = {
425798,
},
["Gravar Botas - Totem Chamariz"] = {
425882,
},
["Gravar Botas - Despertar Ancestral"] = {
425883,
},
["Ruína dos Pútridos"] = {
425887,
},
["Charcomelo"] = {
426019,
},
["Ídolo do Selvagem"] = {
426072,
},
["Gravar Cinto - Proteção Maleável"] = {
426175,
},
["Gravar Cinto - Bainha de Luz"] = {
426178,
},
["Gravar Cinto - Infusão de Luz"] = {
426180,
},
["Ícone Sulfúreo"] = {
426257,
},
["Gravar Cinto - Invocação"] = {
426443,
},
["Gravar Cinto - Grimório de Sinergia"] = {
426445,
},
["Gravar Cinto - Sombra e Chama"] = {
426452,
},
["Gravar Botas - Chama Sombria"] = {
426467,
},
["Gravar Elmo - Vingança"] = {
426470,
},
["Gravar Botas - Brado de Convocação"] = {
426491,
},
["Falar com os Mortos?"] = {
426606,
},
["Elixir do Arrependimento Coalescido"] = {
426607,
},
["Elixir da Percepção"] = {
426612,
},
["Dessangramento"] = {
426754,
436332,
},
["Suprimentos de Reposição"] = {
427020,
428837,
428838,
428840,
428842,
428843,
428844,
428845,
428846,
428847,
428848,
428849,
428850,
428851,
428853,
428855,
428856,
428857,
428858,
430374,
430375,
430376,
430378,
430380,
430383,
430385,
430387,
430388,
430389,
430393,
430394,
430395,
430396,
430399,
430401,
430402,
430403,
430404,
430405,
430771,
430773,
430776,
435912,
435913,
435914,
435915,
435916,
435917,
435918,
435919,
435920,
435922,
435923,
435924,
435925,
435926,
435927,
435928,
435929,
435930,
435931,
435934,
435935,
435936,
435938,
435940,
435941,
435942,
435943,
435944,
435945,
435946,
435947,
435948,
446132,
446133,
446134,
446135,
446140,
446141,
446142,
446147,
446153,
446156,
446158,
446159,
446162,
446163,
446164,
446165,
446166,
446167,
446168,
446171,
446172,
446173,
446174,
446176,
446177,
},
["Dragonas da Segunda Guerra"] = {
427061,
},
["Gravar Elmo - Apetite por Sangue"] = {
427076,
},
["Gravar Elmo - Vigilância"] = {
427078,
},
["Gravar Elmo - Proficiência em Escudo"] = {
427080,
},
["Gravar Braçadeiras - Alvoroço"] = {
427081,
},
["Gravar Braçadeiras - Espada e Escudo"] = {
427082,
},
["Gravar Braçadeiras - Violência Gratuita"] = {
427084,
},
["Reação Caótica"] = {
427144,
},
["Uniforme de Iniciado Escarlate"] = {
427592,
},
["Braceletes da Fênix"] = {
428424,
},
["Deslocamento Planar"] = {
428489,
},
["Prender Bicho"] = {
428567,
},
["Gravar Braçadeiras - Graça da Luz"] = {
429242,
},
["Gravar Elmo - Santuário Aprimorado"] = {
429247,
},
["Gravar Elmo - Ira"] = {
429249,
},
["Gravar Elmo - Fanatismo"] = {
429251,
},
["Gravar Braçadeiras - Poder Purificador"] = {
429255,
},
["Gravar Braçadeiras - Martelo da Ira Aprimorado"] = {
429261,
},
["Gravar Elmo - Congelamento Profundo"] = {
429304,
},
["Gravar Elmo - Anomalia Temporal"] = {
429306,
},
["Gravar Braçadeiras - Armadura Derretida"] = {
429308,
},
["Gravar Braçadeiras - Deslocamento"] = {
429309,
},
["Gravar Braçadeiras - Seta Incendiária"] = {
429311,
},
["Talismã de Escama Cambiante"] = {
429339,
},
["Destruir a Caixa"] = {
429347,
},
["Ramo das Sombras"] = {
431268,
},
["Incunábulo do Banimento"] = {
429578,
},
["Explosivos de Demolição"] = {
429732,
},
["Evocar Sabre-da-noite Sentinela"] = {
429856,
},
["Evocar Lobo Desbravador"] = {
429857,
},
["Loucura do Caos"] = {
429867,
429868,
},
["Abrir Saco"] = {
429961,
},
["Percepção Sombria"] = {
429972,
},
["Percepção Primeva"] = {
430021,
},
["Decifrar Pergaminho"] = {
437707,
467763,
467782,
468225,
},
["Reintegração"] = {
430318,
},
["Brado de Convocação do Vale Gris"] = {
430352,
},
["Amolar Arma - Acerto"] = {
430392,
},
["Pedra de Afiar das Profundezas Negras"] = {
430397,
},
["Regeneração Aumentada de Mana e Acerto de Feitiço"] = {
430585,
},
["Óleo de Mana das Profundezas Negras"] = {
430409,
},
["Experiência em Batalha"] = {
430432,
},
["Recuperação Arcana"] = {
430948,
},
["Precisão Arcana"] = {
430949,
},
["Proteção Arcana - Fogo"] = {
430950,
},
["Proteção Arcana - Gelo"] = {
430951,
},
["Receptáculo de Alma"] = {
431362,
},
["Gravar Elmo - Escornar"] = {
431447,
},
["Gravar Elmo - Pele de Árvore Aprimorada"] = {
431449,
},
["Gravar Elmo - Ventos Tormentosos"] = {
431451,
},
["Gravar Braçadeiras - Regeneração Frenética Aprimorada"] = {
431461,
},
["Gravar Braçadeiras - Eflorescência"] = {
431468,
},
["Gravar Braçadeiras - Fogo Concentrado"] = {
431601,
},
["Gravar Braçadeiras - T.N.T."] = {
431611,
},
["Gravar Elmo - Égide Divina"] = {
431650,
},
["Gravar Cinto - Aguilhão Mental"] = {
431663,
},
["Gravar Braçadeiras - Torrente de Luz"] = {
431669,
},
["Gravar Braçadeiras - Desespero"] = {
431673,
},
["Gravar Braçadeiras - Área de Caos"] = {
431705,
},
["Gravar Elmo - Pandemia"] = {
431743,
},
["Gravar Elmo - Cortina de Fogo"] = {
431745,
},
["Gravar Braçadeiras - Agonia Instável"] = {
431747,
},
["Gravar Braçadeiras - Evocar Guarda Vil"] = {
431756,
},
["Gravar Braçadeiras - Aura de Imolação"] = {
431758,
},
["Espanca-gente Automático"] = {
432139,
},
["Troféu de Cabeça de Lobo"] = {
432190,
},
["Gravar Elmo - Mar Revolto"] = {
432234,
},
["Gravar Braçadeiras - Eco Ribombante"] = {
432236,
},
["Gravar Braçadeiras - Choque Estático"] = {
432238,
},
["Gravar Braçadeiras - Sobrecarga"] = {
432241,
},
["Gravar Elmo - Ataques Concentrados"] = {
432291,
},
["Gravar Elmo - Vigor em Combate"] = {
432293,
},
["Gravar Elmo - Honra Entre Ladrões"] = {
432295,
},
["Gravar Braçadeiras - Ir ao Ponto"] = {
432297,
},
["Gravar Braçadeiras - Chacina"] = {
432299,
},
["Gravar Braçadeiras - Vantagem Desleal"] = {
432301,
},
["Poção Quebra-ventos"] = {
433427,
},
["Dar Água"] = {
433551,
},
["Receptáculo de Alma Eterno"] = {
433813,
},
["Sacrifício de Sangue"] = {
1294644,
},
["Alquimia Sangrenta"] = {
433883,
433884,
446672,
446674,
463556,
1216026,
1216027,
},
["Fincar Para-raios"] = {
434350,
},
["Apimentado!"] = {
434488,
},
["Criar Rosário"] = {
434503,
},
["Passagem Liminar"] = {
434752,
},
["Mistura"] = {
434814,
},
["Purificar Corrupção"] = {
434827,
},
["Choque do Eletrocutor"] = {
434839,
},
["Retalhador Arcano do Mekkatorque"] = {
434841,
},
["Evocação Menor"] = {
434851,
},
["Coletar Espécime"] = {
434957,
},
["Alma do Caos"] = {
434994,
},
["[DNT] Desiccated Seed Pod"] = {
434996,
},
["Entalhe com Enxofre"] = {
435086,
},
["Ídolo da Interpelação"] = {
435097,
},
["Aprender Runa"] = {
435120,
466668,
},
["Câmara de Combustão Miniaturizada"] = {
435167,
},
["Águas de Eluna'ara"] = {
435180,
},
["Combinar Anotações de Feitiços Parciais"] = {
435185,
},
["Oferenda ao Espírito do Vento"] = {
435218,
},
["Chave de Jaula de Puma"] = {
435317,
},
["Reforço de Fora para Dentro"] = {
435359,
},
["DNT SF Phase"] = {
435445,
},
["Encantamento de Desmanche - Arma"] = {
435481,
},
["Poder de Ataque - Feral (+69)"] = {
435531,
},
["Compreensão"] = {
435563,
},
["Monóculo Gneuroarticulado de Arcanofilamento"] = {
435610,
},
["[DNT] Tarnished Prayer Bead I"] = {
435818,
},
["Couro Levemente Luminoso"] = {
435819,
},
["Arcanofilamento Hipercondutor"] = {
435827,
},
["[DNT] Tarnished Prayer Bead II"] = {
435833,
},
["Cordão do Invocador"] = {
435841,
},
["[DNT] Tarnished Prayer Bead III"] = {
435844,
},
["Dragonas do Invocador"] = {
435848,
},
["Bênção de Jani"] = {
435869,
},
["Dissipação de Gniodina"] = {
435895,
},
["Experimento Giromático 420b"] = {
435900,
},
["Encantamento de Re-talhação - Torso"] = {
435903,
},
["Capucho Gneuroarticulado Luminescente"] = {
435904,
},
["Guarda-cérebro de Veraprata Refletor"] = {
435906,
},
["Elmo Temperado com Cancelamento de Interferências"] = {
435908,
},
["Placas de Veraprata de Baixa Radioatividade"] = {
435910,
},
["Coifa de Escama Hipercondutora Luminescente"] = {
435949,
},
["Capuz Gneurocondutor do Canalizador"] = {
435951,
},
["Capuz de Escamas com Resistência à Radiação"] = {
435953,
},
["Engrenagens de Veraprata Polidas"] = {
435956,
},
["Engrenomuralha de Veraprata Rodopiante"] = {
435958,
},
["Faixa de Ouro Hipercondutora"] = {
435960,
439870,
},
["Incunábulo da Libertação"] = {
435962,
},
["Bomba Radioativa de Alta Potência"] = {
435963,
435964,
},
["Bomba Radioativa Taca-fácil"] = {
435966,
435968,
},
["Gniodina com Isolamento Térmico"] = {
435969,
},
["Poção de Rejuvenescimento Ligeiramente Irradiada"] = {
435971,
},
["Levemente Irradiado"] = {
435973,
},
["Transfigura-trogg 3000"] = {
435986,
},
["Runa Dormente"] = {
435994,
},
["Encolhedor de Mundo"] = {
436041,
},
["Galinha de Ataque Domesticada"] = {
436069,
439731,
},
["Caixa-forte Minúscula"] = {
436104,
},
["Bater no Gongo"] = {
436278,
},
["Choque Sagrado Aprimorado"] = {
436284,
1214297,
},
["Custo de Choque Flamejante Reduzido"] = {
436286,
},
["Raptor Sanguíneo Mosqueado"] = {
436288,
463007,
},
["Chave da Jaula Enferrujada"] = {
436295,
},
["Passeio Insano de Aragriar"] = {
436326,
},
["Tigre-de-bengala"] = {
436327,
},
["Talismã do Bosque com Elos de Sangue"] = {
436342,
},
["Nova de Sangue"] = {
436347,
},
["Gravar Peitoral - Maestria em Duas Mãos"] = {
436368,
},
["Santuário Sanguíneo"] = {
436373,
},
["Essência do Pacto Infernal"] = {
436375,
},
["Talismã Sangue de Tigre"] = {
436379,
},
["Joia da Tempestade de Sangue"] = {
436381,
},
["Oferenda de Luz Sangrenta"] = {
436383,
},
["Bênção do Loa Sangrento"] = {
436387,
},
["Tempestade de Sangue"] = {
436414,
},
["Petisco do Rastro"] = {
436432,
},
["Açoite de Sangue"] = {
436469,
},
["Tempestade Manchada de Sangue"] = {
436477,
},
["Impacto Infernal"] = {
436478,
},
["Poder de Ataque - Feral (+80)"] = {
436480,
},
["Cutelo de Casca Sanguínea"] = {
436482,
},
["Infundir Núcleo de Caos"] = {
436545,
},
["DNT Void Phase"] = {
436563,
},
["Gravar Manto - Leque de Facas"] = {
436609,
},
["Crítico de Ajudante Aumentado +1%"] = {
436690,
},
["Intelecto Expandido"] = {
436949,
},
["Fortitude Aumentada"] = {
436951,
},
["Usar Eco"] = {
436952,
437053,
437054,
437055,
458454,
461764,
461765,
461767,
461769,
461770,
461771,
461772,
},
["Indomabilidade Profunda"] = {
436956,
},
["Chamado Totêmico"] = {
437009,
},
["Colheita de Almas"] = {
437032,
},
["Custo de Selo Reduzido"] = {
437059,
},
["Inspiração Carregada"] = {
437327,
},
["Resistência Radio-radical"] = {
437340,
},
["Choque Gneuro-lógico"] = {
437349,
},
["Meditação Gneuromante"] = {
437357,
},
["Choque Hipercondutor"] = {
437362,
},
["Engrenagens Cortantes"] = {
437367,
},
["Cara ou Coroa"] = {
437368,
},
["Concentração Intensa"] = {
437377,
},
["Força de Vontade Reforçada"] = {
437382,
},
["Redirecionar"] = {
438040,
},
["Comenda Sangrenta"] = {
438105,
},
["Berloque JxJ"] = {
438273,
474386,
},
["Signo de Ariden"] = {
438295,
},
["Revelar Cavalgante Negro"] = {
438305,
},
["Bomba Incendiária"] = {
1237147,
},
["Cinto de Seda Terrano"] = {
439091,
},
["Signo da Inovação"] = {
439155,
439156,
},
["Veneno Sebáceo"] = {
439462,
439500,
},
["Veneno Atrófico"] = {
439465,
439503,
},
["Perícia em Armas de Punho Aumentada"] = {
439651,
},
["Gravar Manto - Patada Aprimorada"] = {
439765,
},
["Gravar Manto - Árvore da Vida"] = {
439767,
},
["Gravar Manto - Chuva Estelar"] = {
439770,
},
["Elixir Arcano Inferior"] = {
439959,
439960,
1250791,
1250971,
},
["Crioimpacto"] = {
440212,
},
["Imbuir Lâmina"] = {
1302286,
1302293,
1302294,
},
["Gravar Manto - Carne Fresca"] = {
440492,
},
["Gravar Manto - Morte Súbita"] = {
440494,
},
["Gravura Manto - Desenvoltura"] = {
440557,
},
["Gravar Manto - Salva Aprimorada"] = {
440560,
},
["Gravar Manto - Bater e Correr"] = {
440563,
},
["Gravar Manto - Espírito Feral"] = {
440630,
},
["Poder de Ataque: Feral (+36)"] = {
440632,
},
["Gravar Manto - Tempestade, Terra e Fogo"] = {
440634,
},
["Gravar Manto - Escudo de Retidão"] = {
440788,
},
["Gravar Manto - Choque e Admiração"] = {
440790,
},
["Gravar Manto - Vingança Íntegra"] = {
440792,
},
["Lançar Concocção"] = {
440827,
},
["Combinar Oferendas"] = {
440829,
},
["Imbuir Emblema"] = {
440830,
},
["Proteção dos Mortos"] = {
440841,
},
["Gravar Manto - Orbe Congelado"] = {
440858,
},
["Gravar Botas - Dizimação"] = {
440922,
},
["Gravar Manto - Marca do Caos"] = {
440924,
},
["Gravar Manto - Armadura Infernal"] = {
440926,
},
["DNT SF Proc"] = {
441540,
},
["Laço Infernal"] = {
443265,
447590,
},
["Semente de Renovação"] = {
443278,
},
["Fúria do Mestre de Espadas"] = {
443358,
},
["Capucho do Mão-leve"] = {
443632,
},
["Escudo dos Elementos"] = {
444509,
},
["Delegar: Missão da Floresta do Crepúsculo I"] = {
444519,
},
["Delegar: Missão da Floresta do Crepúsculo II"] = {
444524,
},
["Delegar: Missão da Floresta do Crepúsculo III"] = {
444527,
},
["Delegar: Missão da Floresta do Crepúsculo IV"] = {
444528,
},
["Delegar: Missão da Floresta do Crepúsculo V"] = {
444530,
},
["Delegar: Missão da Floresta do Crepúsculo VI"] = {
444531,
},
["Delegar: Missão da Floresta do Crepúsculo VII"] = {
444532,
},
["Delegar: Missão da Floresta do Crepúsculo VIII"] = {
444533,
},
["Delegar: Missão da Floresta do Crepúsculo IX"] = {
444534,
},
["Delegar: Missão da Floresta do Crepúsculo X"] = {
444535,
},
["Delegar: Missão da Floresta do Crepúsculo XI"] = {
444537,
},
["Delegar: Missão da Floresta do Crepúsculo XII"] = {
444539,
},
["Delegar: Missão da Floresta do Crepúsculo XIII"] = {
444540,
},
["Delegar: Missão da Floresta do Crepúsculo XIV"] = {
444541,
},
["Delegar: Missão da Floresta do Crepúsculo XV"] = {
444542,
},
["Delegar: Missão da Floresta do Crepúsculo XVI"] = {
444543,
},
["Delegar: Missão da Floresta do Crepúsculo XVII"] = {
444544,
},
["Delegar: Missão da Floresta do Crepúsculo XVIII"] = {
444545,
},
["Delegar: Missão do Vale Gris I"] = {
444550,
},
["Delegar: Missão do Vale Gris II"] = {
444551,
},
["Delegar: Missão do Vale Gris III"] = {
444552,
},
["Delegar: Missão do Vale Gris IV"] = {
444553,
},
["Delegar: Missão do Vale Gris V"] = {
444554,
},
["Delegar: Missão do Vale Gris VI"] = {
444555,
},
["Delegar: Missão do Vale Gris VII"] = {
444556,
},
["Delegar: Missão do Vale Gris VIII"] = {
444557,
},
["Delegar: Missão do Vale Gris IX"] = {
444558,
},
["Delegar: Missão do Vale Gris X"] = {
444559,
},
["Delegar: Missão do Vale Gris XI"] = {
444561,
},
["Delegar: Missão do Vale Gris XII"] = {
444563,
},
["Delegar: Missão do Vale Gris XIII"] = {
444565,
},
["Delegar: Missão do Vale Gris XIV"] = {
444566,
},
["Delegar: Missão do Vale Gris XV"] = {
444567,
},
["Delegar: Missão do Vale Gris XVI"] = {
444568,
},
["Delegar: Missão do Vale Gris XVII"] = {
444569,
},
["Delegar: Missão do Vale Gris XVIII"] = {
444570,
},
["Delegar: Missão das Terras Agrestes I"] = {
444571,
},
["Delegar: Missão das Terras Agrestes II"] = {
444573,
},
["Delegar: Missão das Terras Agrestes III"] = {
444574,
},
["Delegar: Missão das Terras Agrestes IV"] = {
444575,
},
["Delegar: Missão das Terras Agrestes X"] = {
444576,
444581,
},
["Delegar: Missão das Terras Agrestes VI"] = {
444577,
},
["Delegar: Missão das Terras Agrestes VII"] = {
444578,
},
["Delegar: Missão das Terras Agrestes VIII"] = {
444579,
},
["Delegar: Missão das Terras Agrestes IX"] = {
444580,
},
["Delegar: Missão das Terras Agrestes XI"] = {
444582,
},
["Delegar: Missão das Terras Agrestes XII"] = {
444583,
},
["Delegar: Missão das Terras Agrestes XIII"] = {
444584,
},
["Delegar: Missão das Terras Agrestes XIV"] = {
444585,
},
["Delegar: Missão das Terras Agrestes XV"] = {
444586,
},
["Delegar: Missão das Terras Agrestes XVI"] = {
444587,
},
["Delegar: Missão das Terras Agrestes XVII"] = {
444588,
},
["Delegar: Missão das Terras Agrestes XVIII"] = {
444589,
},
["Delegar: Missão de Feralas I"] = {
444590,
},
["Delegar: Missão de Feralas II"] = {
444591,
},
["Delegar: Missão de Feralas III"] = {
444592,
},
["Delegar: Missão de Feralas IV"] = {
444593,
},
["Delegar: Missão de Feralas V"] = {
444594,
},
["Delegar: Missão de Feralas VI"] = {
444595,
},
["Delegar: Missão de Feralas VII"] = {
444596,
},
["Delegar: Missão de Feralas VIII"] = {
444597,
},
["Delegar: Missão de Feralas IX"] = {
444598,
},
["Delegar: Missão de Feralas X"] = {
444599,
},
["Delegar: Missão de Feralas XI"] = {
444600,
},
["Delegar: Missão de Feralas XII"] = {
444601,
},
["Delegar: Missão de Feralas XIII"] = {
444602,
},
["Delegar: Missão de Feralas XIV"] = {
444603,
},
["Delegar: Missão de Feralas XV"] = {
444604,
},
["Delegar: Missão de Feralas XVII"] = {
444605,
444606,
},
["Delegar: Missão de Feralas XVIII"] = {
444607,
},
["Parassonia"] = {
446707,
},
["Vislumbre de Sapta de Murquinho"] = {
445181,
},
["Diabrete Explorador"] = {
445459,
},
["Combinar Fragmento de Ar"] = {
445748,
},
["Fechar Portal Vil"] = {
448381,
},
["Martelo de Geodo"] = {
446089,
},
["Proteção Gneurostática"] = {
446092,
},
["Ídolo do Trôpego Enraivecido"] = {
446095,
},
["Cristal de Ressonância do Pesadelo"] = {
446097,
},
["Vareta de Bagata Inusual"] = {
446098,
},
["Inanimado"] = {
446100,
},
["Cerimônia do Sangue Atal'ai"] = {
446101,
},
["Pedregulho Encantado de Atal'alarion"] = {
446104,
},
["Evocar Serpente Alada Descarnada"] = {
446105,
},
["Disparo de Armachado"] = {
446106,
},
["Macacão de Murloc Pinafofo Verde"] = {
446137,
},
["Rasgar Aprimorado"] = {
446212,
},
["Escudo Sagrado Aprimorado"] = {
446213,
},
["Totem da Ancestralidade Atormentada"] = {
446220,
},
["Poder Pesadelar"] = {
446228,
},
["Signo dos Sonhos Vivos"] = {
446240,
},
["Mojo da Magia Proibida Atal'ai"] = {
446256,
},
["Força Implacável"] = {
446289,
},
["Poder Irrefreado"] = {
446297,
},
["Mortalha Esmeralda"] = {
446322,
},
["Mojo de Guerra Atal'ai"] = {
446336,
},
["Reconstruir Iodax"] = {
446363,
},
["Harmonizado ao Caos"] = {
446382,
},
["Baralho de Dunas"] = {
446384,
},
["Baralho de Pesadelos"] = {
446385,
},
["Baralho de Pestes"] = {
446386,
},
["Baralho de Selvas"] = {
446387,
},
["Decomposição"] = {
446392,
450110,
},
["Mojo da Vida Atal'ai"] = {
446396,
},
["Gerador de Arco-íris"] = {
446397,
},
["Sinete de Poder Atal'ai"] = {
446451,
},
["Canalizar Meridistais"] = {
446454,
},
["Sinete de Mojo Atal'ai"] = {
446459,
},
["Sinete de Serenidade Atal'ai"] = {
446472,
},
["Carga Explosiva X-Plode Fácil"] = {
446504,
},
["Fazer Oferenda"] = {
446509,
},
["Ecos da Loucura"] = {
446518,
},
["Ecos da Insanidade"] = {
446545,
},
["Ecos dos Depravados"] = {
446570,
},
["Ecos do Pavor"] = {
446579,
},
["Vislumbre de Sapta Turvo"] = {
446580,
446581,
446582,
},
["Ecos do Medo"] = {
446592,
},
["Ecos dos Malditos"] = {
446620,
},
["Flanela de Limpar Arma"] = {
446637,
},
["Compartilhar Sonho"] = {
446665,
},
["Dreno do Pesadelo"] = {
446675,
},
["Angústia do Sonho"] = {
446689,
},
["Rugido de Agamaggan"] = {
446704,
},
["Rugido do Sonho"] = {
446705,
},
["Poder de Ataque - Feral (+73)"] = {
446708,
},
["Rugido do Guardião"] = {
446709,
},
["Rugido do Bosque"] = {
446710,
},
["Beber"] = {
468767,
1330734,
},
["Durião da Selva"] = {
446715,
},
["Ladrão de Ovo"] = {
446716,
},
["Arco do Lutador de Arena Gurubashi"] = {
446723,
},
["Bloodthirst Bow Health Drain Trigger"] = {
446724,
},
["Velocidade Trólica"] = {
446729,
},
["Totem da Precisão Abrasadora"] = {
446730,
},
["Lança Farpada do Caçador de Cabeças"] = {
446731,
},
["Combinar Fragmento de Fogo"] = {
446802,
},
["Combinar Fragmento de Terra"] = {
446803,
},
["Combinar Fragmento de Água"] = {
446804,
},
["Bagata Submersa"] = {
446806,
},
["Evocar Agamaggan"] = {
446891,
},
["Evocar Emissário do Caos Enfurecido"] = {
447054,
},
["Poder de Ataque - Feral (+67)"] = {
447274,
},
["Ídolo do Enxame"] = {
447296,
},
["Criar Tintura"] = {
447472,
},
["Tintura de Satirídea"] = {
447475,
1217130,
},
["Combinar Aura de Imolação"] = {
447537,
},
["Combinar Cajado da Natureza Adoecida"] = {
447556,
},
["Picada da Serpente"] = {
447894,
},
["Sonhos Inquietos"] = {
448084,
},
["Sabedoria de Hyjal"] = {
448149,
},
["Arbusto de Barganha"] = {
448614,
},
["Caixote de Suprimentos Vazio"] = {
448618,
},
["Pergaminho da Recomposição Espacial"] = {
448624,
},
["Harmonizar Meridiano"] = {
448627,
},
["Interceptar Suprimentos"] = {
448629,
},
["Zila Gular"] = {
448686,
},
["Poder de Ataque: Feral (+114)"] = {
449668,
},
["Benevolência"] = {
1292142,
},
["Ataque Extra"] = {
1214927,
1223010,
},
["Incunábulo da Diligência Sagrada"] = {
449980,
1249152,
},
["Gla'sir"] = {
452428,
453017,
},
["Rae'lar"] = {
452432,
},
["Evocar Gla'sir"] = {
452433,
},
["Evocar Rae'lar"] = {
452434,
},
["Terrestris"] = {
452466,
469183,
},
["Defesa das Revoadas Dragônicas"] = {
452474,
},
["Poder de Ataque: Feral (+260)"] = {
453053,
},
["Forma Astral"] = {
469271,
},
["Gravar Anel - Especialização em Espada"] = {
453635,
},
["Gravar Anel - Especialização em Machado"] = {
453688,
},
["Gravar Anel - Especialização em Maça"] = {
453689,
},
["Gravar Anel - Especialização em Adaga"] = {
453690,
},
["Gravar Anel - Especialização em Arma de Punho"] = {
453691,
},
["Gravar Anel - Especialização em Arma de Longo Alcance"] = {
453692,
},
["Gravar Anel - Especialização em Arma de Haste"] = {
453694,
},
["Gravar Anel - Especialização Arcana"] = {
453695,
},
["Gravar Anel - Especialização em Fogo"] = {
453696,
},
["Gravar Anel - Especialização Gélida"] = {
453697,
},
["Gravar Anel - Especialização em Natureza"] = {
453698,
},
["Gravar Anel - Especialização em Sombra"] = {
453700,
},
["Gravar Anel - Especialização Sagrada"] = {
453702,
},
["Gravar Anel - Especialização em Combate Feral"] = {
453703,
},
["Redirecionar Portal"] = {
454017,
454466,
},
["Núcleo Obsidiano Derretido"] = {
455586,
},
["Polir"] = {
455876,
},
["Ícone Voltaico"] = {
456223,
},
["Combinar Anotações de Feitiços Rasgadas"] = {
456937,
},
["Cobertura de Icor"] = {
457012,
},
["Naco de Carne Rançoso"] = {
457021,
},
["Veneno Oculto I"] = {
458821,
458822,
},
["Evocar Escudeiro"] = {
459170,
459207,
459232,
473384,
},
["Sonar do Deserto"] = {
459217,
459221,
},
["Capturar Eco"] = {
459261,
},
["Gravar Anel - Especialização de Defesa"] = {
459313,
},
["Redução de Custo de Metamorfose"] = {
459594,
},
["Redução de Retardo de Lançamento de Ira"] = {
459595,
},
["Duração de Pele de Árvore Aumentada"] = {
459596,
},
["Aumento do Dano de Golpe do Raptor"] = {
459598,
},
["Redução de Retardo de Lançamento de Impacto Arcano"] = {
459600,
},
["Aumento do Dano de Julgamento"] = {
459601,
},
["Aumento na Chance de Crítico de Choque Sagrado"] = {
459602,
1306429,
},
["Redução na Duração de Alma Enfraquecida"] = {
459603,
},
["Acelerador de Flutuação Guiado"] = {
459613,
},
["Dedicação"] = {
1234903,
},
["Rumsey Aquecido com Creme"] = {
460332,
},
["Expurgo pelo Fogo"] = {
460338,
460340,
},
["Poder de Ataque: Feral (+358)"] = {
460339,
},
["Poder de Ataque: Feral (+124)"] = {
460343,
},
["Destruir Proteção de Kel'Thuzad"] = {
460363,
},
["Evocar Espírito Enânico"] = {
460375,
},
["Toque de Cura Fraco"] = {
460928,
},
["Dragonas Flamejantes da Aurora Abençoadas"] = {
460963,
},
["[DNT] Calyx - Complete Quest"] = {
462516,
},
["Domínio do Duque"] = {
461084,
},
["Andar na Água"] = {
461120,
},
["Atender Chamada"] = {
461124,
},
["Coroação Hidraxiana"] = {
461129,
},
["Jura do Mar"] = {
461137,
},
["Mão da Injustiça"] = {
461164,
},
["Sangue Maculado pelo Demônio"] = {
461224,
},
["Coração do Arvoroso"] = {
461226,
},
["Guardião da Natureza"] = {
461227,
},
["Extinguir Fogo"] = {
461231,
},
["Fúria de Espreitaluna"] = {
461235,
},
["Caveira de Chama Sombria"] = {
461237,
},
["Proteção Altruísta"] = {
461240,
461241,
},
["Fúria da Chama Sombria"] = {
461253,
},
["Anel de Diplomata"] = {
461269,
},
["Proteção de Ilusão Caninegro"] = {
461289,
},
["Incunábulo do Consagrado"] = {
463146,
},
["Incunábulo do Devoto"] = {
461292,
},
["Totem do Trovão"] = {
461295,
1249154,
},
["Totem do Fogo em Fúria"] = {
461298,
},
["Totem da Vitalidade Terrena"] = {
461299,
},
["Totem das Planícies"] = {
461301,
},
["Ídolo do Sangramento"] = {
461304,
},
["Ídolo do Sangramento (Urso)"] = {
461306,
},
["Ídolo do Bosque"] = {
461308,
},
["Jura de Proteção"] = {
461314,
},
["Grampo de Cabelo de Prestor"] = {
461317,
},
["Dádiva de Gob"] = {
461318,
},
["Bravura de Azeroth"] = {
461475,
},
["[DNT] Power Overwhelming"] = {
461520,
},
["Poder de Ataque: Feral (+172)"] = {
461580,
},
["Corcel Divino"] = {
461607,
},
["Poder de Ataque: Feral (+109)"] = {
461629,
},
["[DNT] Idol of the Huntress"] = {
461640,
},
["[DNT] Idol of the Huntress Setup"] = {
461644,
},
["Omoplatas de Escama de Dragão Azul Polida"] = {
461645,
},
["Martelo Magistral da Tempestade do Piloto Aéreo"] = {
461647,
},
["Molde: Perneiras de Escama de Dragão Verde Viva"] = {
461649,
},
["Manoplas de Placa Abrasadoras da Técnica Oculta"] = {
461651,
},
["Manto Cromático Brilhante"] = {
461653,
},
["Peitoral de Escama de Dragão Negro Endurecida"] = {
461655,
},
["Perneiras de Escama de Dragão Negro Endurecida"] = {
461657,
},
["Omoplatas de Escama de Dragão Negro Endurecida"] = {
461659,
},
["Peitoral Vulcânico Magistral"] = {
461661,
},
["Omoplatas Vulcânicas Magistrais"] = {
461663,
},
["Perneiras Vulcânicas Magistrais"] = {
461665,
},
["Peitoral Ferro Negro Temperado"] = {
461667,
},
["Campeão de Arcanita Refinada"] = {
461669,
},
["Manoplas da Fortaleza Maior"] = {
461671,
},
["Peitoral de Escama de Dragão Azul Polida"] = {
461673,
},
["Retalhador de Arcanita Refinada"] = {
461675,
},
["Manoplas de Escama de Dragão Verde Viva"] = {
461677,
},
["Combate Feral Aumentado"] = {
461681,
1320726,
},
["Poder de Ataque: Feral (+189)"] = {
461685,
},
["Evocar Golpeforte"] = {
461689,
464945,
},
["Manto Cambiante Feito com Maestria"] = {
461690,
},
["Traje de Ogro Gordok Sintético"] = {
461692,
},
["Graça de Geddon"] = {
461701,
},
["Avambraços do Voo Veloz"] = {
461706,
},
["Veste de Lunatrama Incandescente"] = {
461708,
},
["Rifle de Atirador de Elite do Núcleo de Fogo"] = {
461710,
},
["Martelo dos Titãs Refinado"] = {
461712,
},
["Profanação"] = {
461714,
},
["Acerta-peito Mortal"] = {
461716,
},
["Peitoral de Escama de Dragão Verde Viva"] = {
461720,
},
["Manoplas de Democerne"] = {
461722,
},
["Perneiras de Democerne"] = {
461724,
},
["Bolsa de Runatrama Reforçada em Couro"] = {
461727,
},
["Guardafria Endurecida"] = {
461730,
},
["Martelo de Batalha Encantado com Primor"] = {
461733,
},
["Malha Invencível"] = {
461735,
},
["Manoplas da Tormenta"] = {
461737,
},
["Cimeira do Grande Chefe"] = {
461739,
},
["Lâmina do Sábio do Arquimago"] = {
461743,
},
["Colete de Lunatrama Incandescente"] = {
461747,
},
["Diadema de Lunatrama Incandescente"] = {
461750,
},
["Perneiras de Lunatrama Incandescente"] = {
461752,
},
["Cinturão da Percepção Arcana"] = {
461754,
},
["Signo de Envio"] = {
461833,
},
["Tufão"] = {
461985,
},
["Instinto Primevo"] = {
462214,
},
["Molde: Cinto Ornado do Arquimago"] = {
462282,
},
["Evocar Canhão Carmesim"] = {
462358,
},
["Bloqueio da Prolemadre"] = {
463564,
},
["Signo de Águas Abundantes"] = {
463864,
463866,
},
["Revestimento de Escudo Condutivo"] = {
463868,
463869,
},
["Encantamento de Lei da Natureza - Escudo"] = {
463871,
},
["Adicionar Dano Sagrado - Arma 04"] = {
465412,
},
["Zelo do Cruzado"] = {
465414,
},
["Alterar Postura"] = {
465417,
465418,
},
["Criar Acampamento"] = {
465447,
},
["Clean Up Quel'Serrar SoD to Era [DNT]"] = {
465699,
},
["Clean Up Masterwork Volcanic Leggings in Era [DNT]"] = {
465719,
},
["Percepção Profética"] = {
465787,
},
["Teleporte: Outrora"] = {
465789,
},
["Harmonizar Cajado do Inferno"] = {
466116,
},
["Harmonizar Cajado da Geada"] = {
466117,
},
["Harmonizar Cajado da Ordem"] = {
466118,
},
["Máscara Ninja"] = {
466513,
466565,
466653,
466745,
466747,
467348,
},
["Furapeito"] = {
467145,
},
["Bafo de Dragão"] = {
467271,
},
["Garra Cromática"] = {
467407,
},
["The Black Book Dummy"] = {
467466,
},
["Signo do Metamorfo"] = {
467467,
},
["Lifegiving Gem Dummy"] = {
467508,
},
["Venomous Totem Dummy"] = {
467512,
},
["Aegis of Preservation Dummy"] = {
467528,
},
["Infestadores Cerebrais de Mar'li"] = {
467720,
},
["Mar'li's Eye Dummy"] = {
467751,
},
["Ancient Cornerstone Grimoire Dummy"] = {
467753,
},
["Espírito Serpentino"] = {
467754,
},
["Combinar Cajado da Ordem"] = {
467790,
},
["Esmagador da Jeklik"] = {
467813,
},
["Ferroada Colateral"] = {
469672,
469673,
},
["Exterminador de Peixes"] = {
467836,
467837,
},
["Imbuir Essência do Fogo"] = {
468125,
},
["Acender a Essência do Fogo"] = {
468133,
},
["Fechar Fissura Vil Crescente"] = {
468211,
},
["Limpar Runa"] = {
468252,
},
["Dano de Ajudante Aumentado +2%"] = {
468270,
},
["Dano de Ajudante Aumentado +1%"] = {
468272,
},
["Recarga de Orbe Congelado Reduzida"] = {
468273,
},
["S03 - Item - Chance de Bônus de Degolador"] = {
468288,
},
["Recarga de Totem Chamariz Reduzida"] = {
468289,
},
["Recarga de Cutilada Reduzida"] = {
468303,
},
["Custo de Escudada Reduzido"] = {
468309,
},
["Ira Bestial Aprimorada"] = {
468310,
},
["Equilíbrio do Animista"] = {
468318,
},
["Fúria do Animista"] = {
468321,
},
["Rugido do Animista"] = {
468323,
},
["Selo do Sincretista"] = {
468328,
},
["Brasão do Sincretista"] = {
468332,
},
["Emblema do Sincretista"] = {
468339,
},
["Maldição Profética"] = {
468344,
},
["Avanço da Morte"] = {
468349,
},
["Abraço do Voduzeiro"] = {
468351,
},
["Mortalha do Voduzeiro"] = {
468354,
},
["Patuá do Voduzeiro"] = {
468359,
},
["Vigilância do Voduzeiro"] = {
468362,
},
["Maldição Azarenta"] = {
468368,
},
["Presença da Bravura"] = {
468376,
},
["Fúria do Falcão"] = {
468383,
},
["Alinhado com a Natureza"] = {
468387,
},
["Disponibilidade Total"] = {
468388,
},
["Renataki's Charm of Trickery Dummy"] = {
468459,
},
["Guarda de Gri'lek"] = {
468462,
},
["Potência Gélida"] = {
468512,
},
["[DNT] Priest Epic Book - Cosmetic"] = {
468528,
469823,
},
["Punctured Voodoo Doll WLK  DND"] = {
468557,
},
["Imbuir Essência do Gelo"] = {
468638,
},
["Abrir Suprimentos Suspeitos"] = {
468698,
},
["Poder de Ataque: Feral (+338)"] = {
468700,
},
["Gravar Anel - Especialização em Cura"] = {
468761,
},
["Gravar Anel - Especialização em Meditação"] = {
468763,
},
["Ira de Wray"] = {
468768,
},
["Refletor Natural"] = {
468769,
},
["Cela de Raios"] = {
468780,
},
["Evocando"] = {
468830,
},
["Combinar Foice do Caos Esgotada"] = {
468836,
468837,
468838,
468839,
},
["Combinar Foice do Caos"] = {
468840,
},
["Incunábulo da Admiração"] = {
468913,
},
["Poder de Ataque: Feral (+298)"] = {
468993,
},
["Fechar Novo Portal Vil"] = {
469020,
},
["Entalhe de Sombras"] = {
469085,
},
["Suzerain, Defender of the Dragonflights"] = {
469086,
},
["Combinar Fragmentos de Signo"] = {
469128,
},
["Peregrino"] = {
469140,
},
["Bloody Test Visual [DNT]"] = {
469147,
},
["Francelho"] = {
469148,
},
["Tomo de Cassandra"] = {
469191,
},
["Resfriar Chamas"] = {
469199,
},
["Deflagrar Chamas"] = {
469201,
},
["Foice do Caos"] = {
469211,
},
["Ceifa Demoníaca"] = {
469221,
},
["Saquear Pergaminho: ÊASSENIC OD ELGO"] = {
469231,
},
["Cajado da Ordem"] = {
469236,
},
["Cajado do Inferno"] = {
469237,
},
["Cajado da Geada"] = {
469238,
},
["Gobmogrificado"] = {
469262,
},
["Dummy Test Visual Proc Driver [DNT]"] = {
469632,
471695,
1215456,
},
["Bloodied Zin'rokh Visual [DNT]"] = {
469674,
},
["Pepe"] = {
469699,
},
["Evocar Aeonas"] = {
469891,
},
["QAEnchant Shield Law of Nature"] = {
469753,
},
["Blackwing Lair Ahoy!"] = {
469777,
},
["Forma de Felino Flamejante"] = {
470037,
},
["Incunábulo da Abundância"] = {
470078,
},
["Ídolo de Concentração Celestial"] = {
470079,
},
["Ídolo de Concentração Felina"] = {
470080,
},
["Totem de Tempestades Furiosas"] = {
470081,
},
["Totem dos Elementos"] = {
470105,
},
["Totem de Fluxo Astral"] = {
470235,
},
["Totem de Correntes Condutoras"] = {
470240,
},
["Incunábulo da Ira"] = {
470246,
},
["Incunábulo da Vingança"] = {
470263,
},
["Cura de Nutrir Aumentada"] = {
470266,
},
["Ídolo da Crueldade"] = {
470269,
},
["Bandagem Densa de Runatrama"] = {
470349,
},
["Caldo de Garrumbra"] = {
470359,
},
["Vermelhão Defumado"] = {
470370,
},
["Brilhotrólico Magnífico"] = {
471400,
471401,
},
["Alma do Demônio"] = {
471698,
},
["Trompa da Aurora"] = {
1218121,
},
["Acalanto da Flor da Canção"] = {
1218071,
},
["Bênção de Neptulon"] = {
1218072,
},
["Poder da Rocha Negra"] = {
1218074,
},
["Previsão Sombria de Dano"] = {
1218073,
},
["Caldeirão de Aguardente"] = {
473466,
},
["Sonhos de Zandalar"] = {
1218075,
},
["Disjunção Elemental"] = {
473482,
},
["Armadilha de Areia Explosiva"] = {
473493,
},
["Raio Gelomático"] = {
473525,
},
["Laço"] = {
473561,
},
["Evocar Anciente"] = {
473702,
},
["Evocar Tanque de Batalha Qiraji Verde-claro"] = {
473847,
},
["Evocar Tanque de Batalha Qiraji Azul-escuro"] = {
473856,
},
["Evocar Tanque de Batalha Qiraji Azul-claro"] = {
473862,
},
["Evocar Tanque de Batalha Qiraji Laranja"] = {
473872,
},
["Evocar Tanque de Batalha Qiraji Crepuscular"] = {
473881,
},
["Evocar Tanque Silitídeo Domado"] = {
473900,
},
["Amuleto da Proteção Penosa"] = {
474116,
},
["Imersão"] = {
474127,
},
["Pensamentos Fervilhantes"] = {
474142,
},
["Profetas Qiraji"] = {
474196,
},
["Desequipar Cajado dos Profetas Qiraji"] = {
474232,
},
["Bênção de Ji'zhi"] = {
474236,
},
["Elixir Nublacuca sem Fundo"] = {
1213144,
},
["Incensório do Falso Profeta"] = {
1213145,
},
["Colar da Pureza"] = {
1213232,
},
["Recomposto"] = {
1213234,
},
["Determinação da Guarda de Batalha"] = {
1213238,
},
["Distintivo dos Guarda-enxames"] = {
1213297,
},
["Mortalha Terrana"] = {
1213335,
},
["Golpe Envelhecido"] = {
1213390,
},
["Disparo Envelhecido"] = {
1213395,
},
["Feitiço Envelhecido"] = {
1213398,
},
["Cura Envelhecida"] = {
1213405,
},
["Aptidão Envelhecida"] = {
1213407,
},
["Jaula Craniana Aguilâmina"] = {
1213481,
},
["Placa d'Ombros Aguilâmina"] = {
1213484,
},
["Loriga Aguilâmina"] = {
1213490,
},
["Aniquilador Obsidiano"] = {
1213492,
},
["Campeão Obsidiano"] = {
1213498,
},
["Destruidor Obsidiano"] = {
1213500,
},
["Martelo da Tempestade Obsidiano"] = {
1213502,
},
["Lâmina do Sábio Obsidiana"] = {
1213504,
},
["Defensor Obsidiano"] = {
1213506,
},
["Kit de Armadura de Quitina Chamejante"] = {
1213513,
},
["Kit de Armadura de Quitina Afiada"] = {
1213519,
},
["Capucho de Espinheira-brava"] = {
1213521,
},
["Ombreiras de Espinheira-brava"] = {
1213523,
},
["Couros de Espinheira-brava"] = {
1213525,
},
["Capucho Vampírico"] = {
1213527,
},
["Xale Vampírico"] = {
1213530,
},
["Veste Vampírica"] = {
1213532,
},
["Lenço de Seda Qiraji"] = {
1213534,
},
["Capa de Seda Qiraji"] = {
1213536,
},
["Manto de Seda Qiraji"] = {
1213538,
},
["Clâmide de Seda Qiraji"] = {
1213540,
},
["Frasco de Tristeza sem Fim"] = {
1213544,
1213886,
},
["Frasco de Conhecimento Ancestral"] = {
1213546,
1213892,
},
["Frasco dos Deuses Antigos"] = {
1213548,
1213901,
},
["Frasco de Loucura"] = {
1213552,
1213897,
},
["Elixir do Texugo Melífero"] = {
1213559,
1213904,
},
["Elixir do Lorde-mago"] = {
1213563,
1213914,
},
["Elixir do Ladoférreo"] = {
1213565,
1213917,
},
["Elixir de Diligência"] = {
1213571,
1213922,
},
["Megabomba Arcana"] = {
1213573,
1213924,
},
["O Fumigador"] = {
1213576,
1213935,
},
["Bomba Obsidiana"] = {
1213578,
1213946,
},
["Gerador V1B3-B04"] = {
1213586,
1213955,
},
["Disco de Força Reativa Ajustado"] = {
1213588,
1213963,
},
["Pedracélere"] = {
1213593,
},
["Lágrima da Sonhadora"] = {
1213595,
},
["Magnetita da Retaliação"] = {
1213598,
},
["Cronômetro Encantado"] = {
1213600,
},
["Broche Incrustado de Rubis"] = {
1213603,
},
["Pergaminho: Ira do Enxame"] = {
1213607,
1214001,
},
["Repelente Encantado"] = {
1213610,
1214004,
},
["Encantamento de Atributos Vivos - Torso"] = {
1213616,
},
["Encantamento de Poder Sagrado - Luvas"] = {
1213622,
},
["Encantamento de Poder Arcano - Luvas"] = {
1213626,
},
["Tomo Encantado de Orações"] = {
1213628,
1214058,
},
["Totem Encantado"] = {
1213633,
1214059,
},
["Cogumelo Encantado"] = {
1213635,
1214063,
},
["Fundir Barra de Tório Infusa em Obsidiana"] = {
1213638,
},
["Pedra de Amolar Obsidiana"] = {
1213643,
},
["Pó Explosivo Obsidiano"] = {
1213646,
},
["Dano Mágico +10"] = {
1213829,
},
["Dano de Proteção +20"] = {
1213833,
},
["Em Chamas"] = {
1320925,
},
["Fio Obsidiano"] = {
1214125,
1214143,
},
["Inovação Incontida"] = {
1213967,
},
["Acerta-peito Obsidiano"] = {
1214137,
},
["Espingarda Obsidiana"] = {
1214145,
},
["Decomposição Envelhecida"] = {
1214155,
},
["Incunábulo de Purificação"] = {
1214158,
},
["Veneno Oculto II"] = {
1214169,
1214171,
},
["Rolo de Seda Qiraji"] = {
1214173,
},
["Forma de Naga"] = {
1214281,
},
["Tigre Espectral Veloz"] = {
1214283,
},
["Forma de Draconídeo"] = {
1214284,
},
["Mordida Feroz/Despedaçar Aprimorado"] = {
1214285,
},
["Destroçar/Patada Aprimorada"] = {
1214286,
},
["Ídolo da Saúde"] = {
1214289,
},
["Totem da Vida"] = {
1214292,
},
["Fogo Lunar/Ira Aprimorada"] = {
1214295,
},
["Golpe do Cruzado/Exorcismo Aprimorado"] = {
1214296,
},
["Incunábulo de Santidade"] = {
1216010,
},
["Escudo de Retidão/Martelo do Íntegro Aprimorado"] = {
1214299,
},
["Arma de Fúria dos Ventos/Ataque da Tempestade Aprimorado"] = {
1214300,
},
["Impacto Derretido/Choque Flamejante Aprimorado"] = {
1214301,
},
["Estouro de Lava/Raio Aprimorado"] = {
1214302,
},
["Kilt de Escama de Sonhos"] = {
1214303,
},
["Braçadeiras de Escama de Sonhos"] = {
1214306,
},
["Luvetes de Escama de Sonhos"] = {
1214307,
},
["Visor de Escama de Sonhos"] = {
1214309,
},
["Void-Touched Dummy [DNT]"] = {
1214883,
},
["Tocado pelo Caos"] = {
1214884,
1216319,
1216327,
1216340,
1216349,
1216350,
1216354,
1216355,
1216356,
1216357,
1216360,
1216361,
1216362,
1216363,
1216364,
1216365,
1216366,
1216367,
1216368,
1216369,
1216370,
1216371,
1216372,
1216373,
1216374,
1216375,
1216376,
1216377,
1216378,
1216379,
1216380,
1216381,
1216382,
1216383,
1216384,
1216385,
1216386,
1216387,
1216388,
1216389,
1216390,
1216844,
},
["Tigre Incrustado de Sangue"] = {
1215378,
},
["Raptor Incrustado de Sangue"] = {
1215380,
},
["Piromancia Envelhecida"] = {
1215404,
},
["Combinar Manopla Coberta de Gosma"] = {
1215615,
},
["Capturar Essência"] = {
1215969,
},
["Incunábulo da Retidão"] = {
1216005,
},
["Incunábulo do Exorcista"] = {
1216007,
},
["Totem de Trovão Piroclástico"] = {
1216014,
},
["Totem de Ataques Tempestuosos"] = {
1216016,
},
["Totem de Fluxo Magmático"] = {
1216018,
},
["Ídolo da Ira Sideral"] = {
1216020,
},
["Ídolo de Ferocidade Felina"] = {
1216022,
},
["Ídolo de Poder Ursino"] = {
1216024,
},
["[DNT] Dummy Equip Aura"] = {
1216494,
},
["Moral Inabalável"] = {
1216997,
},
["Tisana das Areias"] = {
1217084,
1218485,
},
["Evocar Tanque de Batalha Qiraji Amarelo Impecável"] = {
1217141,
},
["Evocar Tanque de Batalha Qiraji Verde Impecável"] = {
1217145,
},
["Evocar Tanque de Batalha Qiraji Azul Impecável"] = {
1217149,
},
["Evocar Tanque de Batalha Qiraji Vermelho Impecável"] = {
1217153,
},
["Testar Tocha"] = {
1217157,
},
["Estandarte de Guerra dos Presamatos"] = {
1217160,
},
["Encantamento de Poder Mágico - Braçadeiras"] = {
1217189,
},
["Encantamento de Agilidade - Braçadeiras"] = {
1217203,
1248497,
},
["Mira Obsidiana"] = {
1217206,
1217207,
},
["Pedra do Transe"] = {
1217297,
},
["Brandir"] = {
1218367,
},
["Escuridão Abominável"] = {
1219019,
},
["Pulverizar Cadáver"] = {
1219043,
},
["Escudo Farpado"] = {
1219083,
},
["Encantamento de Intelecto Superior - Mão Secundária"] = {
1219577,
},
["Encantamento Excelente de Espírito - Mão Secundária"] = {
1219578,
},
["Encantamento de Sabedoria - Mão Secundária"] = {
1219579,
},
["Encantamento de Impacto Mágico - Arma de 2M"] = {
1219580,
},
["Encantamento Excelente de Vigor - Escudo"] = {
1219581,
},
["Encantamento de Agilidade - Manto"] = {
1219587,
},
["Alma do Estrategista"] = {
1219740,
1219822,
},
["Alma do Veterano de Guerra"] = {
1219742,
},
["Alma do Preditor de Batalhas"] = {
1219743,
},
["Alma do Sanguinário"] = {
1219745,
},
["Alma do Titã"] = {
1219747,
},
["Alma do Destruidor"] = {
1219748,
},
["Alma do Ata-morte"] = {
1219749,
},
["Alma do Sanguinista"] = {
1219751,
},
["Alma do Bloqueador Imaculado"] = {
1219752,
1219861,
},
["Alma do Selvagem"] = {
1219753,
},
["Alma da Hostilidade"] = {
1219754,
},
["Alma do Defletor"] = {
1219755,
},
["Alma do Vingador"] = {
1219756,
},
["Alma do Incessante"] = {
1219757,
},
["Alma do Arauto do Trovão"] = {
1219758,
},
["Alma da Sentinela"] = {
1219760,
},
["Alma do Canhoto"] = {
1219762,
},
["Alma do Gladiador"] = {
1219763,
},
["Alma do Tremor Secundário"] = {
1219764,
},
["Alma do Evasivo"] = {
1219766,
},
["Alma do Toxicologista"] = {
1219767,
},
["Alma do Carrasco"] = {
1219768,
},
["Alma do Oportunista"] = {
1219769,
},
["Alma do Açougueiro"] = {
1219770,
},
["Alma do Fantasma"] = {
1219771,
},
["Alma do Biltre"] = {
1219772,
},
["Alma do Caçador de Emoções"] = {
1219773,
},
["Alma do Sábio da Estocada"] = {
1219774,
},
["Alma do Espreitador"] = {
1219775,
},
["Alma do Eficiente"] = {
1219776,
},
["Alma do Malabarista de Facas"] = {
1219777,
},
["Alma do Mestre das Sombras"] = {
1219778,
},
["Alma do Equilibrista"] = {
1219779,
},
["Alma do Brigão de Prontidão"] = {
1219780,
},
["Alma do Faixa Preta"] = {
1219781,
},
["Alma do Esgrimista"] = {
1219782,
},
["Alma do Espadachim"] = {
1219783,
},
["Alma do Sedento de Sangue"] = {
1219784,
},
["Alma do Transfusor"] = {
1219785,
},
["Alma do Refinado"] = {
1219786,
1219825,
1219870,
1219903,
},
["Alma do Dizimador"] = {
1219787,
},
["Alma do Arauto da Podridão"] = {
1219788,
},
["Alma do Malevolente"] = {
1219789,
},
["Alma do Sombramante"] = {
1219790,
},
["Alma do Emissário do Caos"] = {
1219791,
},
["Alma do Incendiário"] = {
1219792,
},
["Alma do Pastor Infernal"] = {
1219793,
},
["Alma do Lorde-demônio"] = {
1219794,
},
["Alma do Exorcista Demoníaco"] = {
1219795,
},
["Alma do Aflito"] = {
1219796,
},
["Alma do Flamespectro"] = {
1219797,
},
["Alma do Devorador de Carne"] = {
1219798,
},
["Alma do Abissal"] = {
1219799,
},
["Alma do Caosnato"] = {
1219800,
},
["Alma da Lâmina Umbrática"] = {
1219801,
},
["Alma do Ritualista"] = {
1219802,
},
["Alma do Dissemina-dor"] = {
1219803,
},
["Alma do Enganador"] = {
1219804,
},
["Alma do Rapinante"] = {
1219805,
},
["Alma do Atirador de Elite"] = {
1219806,
},
["Alma do Caçador de Perigo"] = {
1219807,
},
["Alma do Alternador"] = {
1219808,
},
["Alma do Toxinologista"] = {
1219809,
},
["Alma do Caçador de Recompensas"] = {
1219810,
},
["Alma do Atirador Truqueiro"] = {
1219811,
},
["Alma do Tratador de Feras"] = {
1219812,
},
["Alma do Mestre dos Cães"] = {
1219813,
},
["Alma do Domador Alfa"] = {
1219815,
},
["Alma do Guarda-caça"] = {
1219816,
},
["Alma do Retaliador"] = {
1219818,
},
["Alma dos Ecos"] = {
1219819,
},
["Alma do Açoitador Letal"] = {
1219820,
},
["Alma do Cineticista"] = {
1219821,
},
["Alma do Golpeador Mortal"] = {
1219823,
},
["Alma do Curador Apressado"] = {
1219824,
},
["Alma do Celebrante"] = {
1219826,
},
["Alma do Fiel"] = {
1219827,
},
["Alma do Fortuito"] = {
1219828,
},
["Alma do Ressonante"] = {
1219829,
},
["Alma do Devoto"] = {
1219830,
},
["Alma do Arcebispo"] = {
1219831,
},
["Alma do Penitente"] = {
1219832,
},
["Alma do Guardião de Almas"] = {
1219833,
},
["Alma do Andarilho do Crepúsculo"] = {
1219834,
},
["Alma do Rompe-mentes"] = {
1219835,
},
["Alma do Causamortis"] = {
1219836,
},
["Alma da Fonte Espiritual"] = {
1219837,
},
["Alma do Zelote"] = {
1219838,
},
["Alma do Profanador Inabalável"] = {
1219839,
},
["Alma do Desdenhador"] = {
1219840,
},
["Alma do Pestífero"] = {
1219841,
},
["Alma do Reverberante"] = {
1219842,
},
["Alma do Cronocurador"] = {
1219843,
},
["Alma do Anseio Temporal"] = {
1219844,
},
["Alma do Precognitivo"] = {
1219845,
},
["Alma do Arcanista"] = {
1219846,
},
["Alma do Zelador Eterno"] = {
1219847,
},
["Alma do Mesmerizador"] = {
1219848,
},
["Alma do Molda-defesa"] = {
1219849,
},
["Alma das Garras do Inverno"] = {
1219850,
},
["Alma do Criomante"] = {
1219851,
},
["Alma do Conjurante"] = {
1219852,
},
["Alma do Elementalista"] = {
1219853,
},
["Alma do Armoreiro Mágico"] = {
1219854,
},
["Alma do Archótius"] = {
1219855,
},
["Alma da Convergência Ardente"] = {
1219856,
},
["Alma da Chama Perpétua"] = {
1219857,
},
["Alma do Piromaníaco"] = {
1219858,
},
["Alma do Incendiante"] = {
1219859,
},
["Alma do Ateador"] = {
1219860,
},
["Alma do Protetor da Luz"] = {
1219862,
},
["Alma do Defensor Radiante"] = {
1219863,
},
["Alma do Porta-escudo"] = {
1219864,
},
["Alma do Bastião"] = {
1219865,
},
["Alma do Julgador"] = {
1219866,
},
["Alma do Blindado"] = {
1219867,
},
["Alma do Guardião"] = {
1219868,
},
["Alma do Pacificador"] = {
1219869,
},
["Alma do Exemplar"] = {
1219871,
},
["Alma do Inquisidor"] = {
1219872,
},
["Alma do Soberano"] = {
1219873,
},
["Alma do Dominus"] = {
1219874,
},
["Alma do Vindicante"] = {
1219875,
},
["Alma do Altruísta"] = {
1219876,
},
["Alma do Juiz"] = {
1219877,
},
["Alma do Porta-selos"] = {
1219878,
},
["Alma do Justicar"] = {
1219879,
},
["Alma do Judicante"] = {
1219880,
},
["Alma do Ascendente"] = {
1219881,
},
["Alma do Retribuidor"] = {
1219882,
},
["Alma do Excomungador"] = {
1219883,
},
["Alma do Arauto da Luz"] = {
1219884,
},
["Alma do Exilado"] = {
1219885,
},
["Alma do Templário"] = {
1219886,
},
["Alma do Andarilho do Vento"] = {
1219887,
},
["Alma do Mestre do Escudo"] = {
1219888,
},
["Alma do Protetor Totêmico"] = {
1219889,
},
["Alma do Amortecedor de Choques"] = {
1219890,
},
["Alma do Baluarte Espiritual"] = {
1219891,
},
["Alma do Arauto da Voragem"] = {
1219892,
},
["Alma do Andarilho da Lava"] = {
1219893,
},
["Alma do Verdadeiro Alfa"] = {
1219894,
},
["Alma do Guardião de Totem"] = {
1219895,
},
["Alma dos Ancestrais"] = {
1219896,
},
["Alma do Tece-espíritos"] = {
1219897,
},
["Alma do Andarilho da Água"] = {
1219898,
},
["Alma do Domador de Tempestades"] = {
1219899,
},
["Alma do Vidente Elemental"] = {
1219900,
},
["Alma do Vitalista"] = {
1219901,
},
["Alma do Anjo da Cura"] = {
1219902,
},
["Alma do Chefe"] = {
1219904,
},
["Alma do Enfurecido"] = {
1219905,
},
["Alma do Rompe-procelas"] = {
1219906,
},
["Alma da Tormenta"] = {
1219907,
},
["Alma do Esmagador Sísmico"] = {
1219908,
},
["Alma do Flamarauto"] = {
1219909,
},
["Alma do Vulcão"] = {
1219910,
},
["Alma das Chamas Enraivecidas"] = {
1219911,
},
["Alma do Mestre Elemental"] = {
1219912,
},
["Alma do Nativo"] = {
1219913,
},
["Alma do Espírito-guia"] = {
1219914,
},
["Alma do Ancião"] = {
1219915,
},
["Alma dos Elementos"] = {
1219916,
},
["Alma do Sábio da Lava"] = {
1219917,
},
["Alma do Guardião Ancestral"] = {
1219918,
},
["Alma do Corrompido"] = {
1219919,
},
["Alma da Pata Gentil"] = {
1219920,
},
["Alma do Feroz"] = {
1219921,
},
["Alma do Translocador"] = {
1219922,
},
["Alma do Territorial"] = {
1219923,
},
["Alma da Fera"] = {
1219924,
},
["Alma do Lacerador"] = {
1219925,
},
["Alma do Furioso"] = {
1219926,
},
["Alma do Destroçador"] = {
1219927,
},
["Alma do Inervador"] = {
1219928,
},
["Alma do Alimentador"] = {
1219929,
},
["Alma do Tranquilo"] = {
1219930,
},
["Alma do Andassonho"] = {
1219931,
},
["Alma da Mantenedora do Bosque"] = {
1219932,
},
["Alma do Sábio Emplumado"] = {
1219933,
},
["Alma do Vidente Benevolente"] = {
1219934,
},
["Alma do Tece-vidas"] = {
1219935,
},
["Alma do Iluminador"] = {
1219936,
},
["Alma dos Instintos Predatórios"] = {
1219937,
},
["Alma do Estripador"] = {
1219938,
},
["Alma da Garra"] = {
1219939,
},
["Alma do Orgulhoso"] = {
1219940,
},
["Alma do Bárbaro"] = {
1219941,
},
["Alma do Frenético"] = {
1219942,
},
["Alma do Dessangrador"] = {
1219943,
},
["Alma do Guardião dos Espinhos"] = {
1219944,
},
["Alma do Lunático"] = {
1219945,
},
["Alma do Arauto Estelar"] = {
1219946,
},
["Alma da Noite"] = {
1219947,
},
["Alma dos Guardiões"] = {
1219948,
},
["Alma do Irascível"] = {
1219949,
},
["Alma do Gracioso"] = {
1219950,
},
["Alma do Ascendente Astral"] = {
1219951,
},
["Alma do Evocador de Cometas"] = {
1219952,
},
["Alma da Floresta"] = {
1219953,
},
["Alma de Aptidão Animalesca"] = {
1219954,
},
["Poder de Ataque: Feral (+423)"] = {
1220418,
},
["Garras Estígias"] = {
1220533,
},
["Forma de Esqueleto"] = {
1220561,
},
["Forma Humana"] = {
1220562,
},
["Forma de Troll"] = {
1220563,
},
["Forma de Golem de Ossos"] = {
1220564,
},
["Guerra"] = {
1220565,
},
["Conquista"] = {
1220566,
},
["Morte"] = {
1220567,
},
["Fome"] = {
1220568,
},
["Encantamento de Acerto Crítico - Escudo"] = {
1220623,
},
["Encantamento Maior de Poder Mágico - Braçadeiras"] = {
1220624,
},
["Contracorrente/Cura Encadeada/Escudo da Terra Aprimorado"] = {
1220642,
},
["Luz Sagrada/Choque Sagrado/Escudo Sagrado Aprimorado"] = {
1220645,
},
["Poder de Ataque: Feral (+469)"] = {
1220650,
},
["Poder de Ataque: Feral (+592)"] = {
1220651,
},
["Ídolo da Longevidade"] = {
1220702,
},
["Furtividade +8"] = {
1220707,
},
["Deslocado"] = {
1220708,
},
["Sensores de Censura Sinistros"] = {
1220980,
1221012,
},
["Soulfrost Seal [DNT]"] = {
1220987,
},
["Insígnia Escarlate"] = {
1221309,
},
["Arbusto Instantâneo"] = {
1221337,
1228088,
},
["Sinalizador Encantado"] = {
1221404,
},
["Colocar Equipamento de Coleta Suspeito"] = {
1222018,
},
["Colocar Composto Neutralizante Suspeito"] = {
1222050,
},
["Aumento do Dano ao Longo do Tempo"] = {
1222974,
1222994,
1222997,
},
["Inquisição Escarlate"] = {
1223341,
},
["Arma de Duas Mãos Consagrada"] = {
1223689,
},
["Capuz do Áugure Escarlate"] = {
1224607,
},
["Dragonas do Áugure Escarlate"] = {
1224608,
},
["Veste do Áugure Escarlate"] = {
1224609,
},
["Manilhas do Áugure Escarlate"] = {
1224610,
},
["Luvetes do Áugure Escarlate"] = {
1224611,
},
["Correia do Áugure Escarlate"] = {
1224612,
},
["Perneiras do Áugure Escarlate"] = {
1224613,
},
["Solas do Áugure Escarlate"] = {
1224614,
},
["Bandana do Infiltrador Escarlate"] = {
1224615,
},
["Ombreiras do Infiltrador Escarlate"] = {
1224616,
},
["Colete do Infiltrador Escarlate"] = {
1224617,
},
["Braçadeiras do Infiltrador Escarlate"] = {
1224618,
},
["Luvas do Infiltrador Escarlate"] = {
1224619,
},
["Cinto do Infiltrador Escarlate"] = {
1224620,
},
["Calçotes do Infiltrador Escarlate"] = {
1224621,
},
["Sapatos do Infiltrador Escarlate"] = {
1224622,
},
["Coifa do Guarda-caça Escarlate"] = {
1224623,
},
["Brafoneiras do Guarda-caça Escarlate"] = {
1224624,
},
["Corrente do Guarda-caça Escarlate"] = {
1224625,
},
["Munhequeiras do Guarda-caça Escarlate"] = {
1224626,
},
["Protetores de Mão do Guarda-caça Escarlate"] = {
1224627,
},
["Fecho do Guarda-caça Escarlate"] = {
1224628,
},
["Guarda-pernas do Guarda-caça Escarlate"] = {
1224629,
},
["Botas do Guarda-caça Escarlate"] = {
1224630,
},
["Capacete do Soldado Escarlate"] = {
1224631,
},
["Espaldares do Soldado Escarlate"] = {
1224632,
},
["Guarda-peito do Soldado Escarlate"] = {
1224633,
},
["Protetores do Soldado Escarlate"] = {
1224635,
},
["Guantes do Soldado Escarlate"] = {
1224636,
},
["Cinta do Soldado Escarlate"] = {
1224637,
},
["Coxotes do Soldado Escarlate"] = {
1224638,
},
["Pisoteadores do Soldado Escarlate"] = {
1224639,
},
["Núcleo de Elemental do Ar"] = {
1225438,
},
["Condenação"] = {
1231694,
},
["Guia de Campo"] = {
1262985,
1307243,
},
["Bife de Predador"] = {
1225758,
},
["Filé de Lombo"] = {
1225759,
},
["Omelete d'Alvorada"] = {
1225760,
},
["Rega-bofe de Pinamancha"] = {
1225762,
1225906,
},
["Banquete de Lagosta Grandioso"] = {
1225763,
1225907,
},
["Gambiarra: Teleporte"] = {
1225951,
1226210,
},
["[DNT] Heart of Doom Treasure Tracker"] = {
1225970,
},
["Gambiarra: Aceleração Nitrosa"] = {
1225982,
1226211,
},
["Gambiarra: Deslocamento Magnético"] = {
1226001,
1226212,
},
["Caixa de Gambiarra"] = {
1226206,
},
["Caixa de Gambiarra: Teleporte"] = {
1226207,
},
["Caixa de Gambiarra: Aceleração Nitrosa"] = {
1226208,
},
["Caixa de Gambiarra: Deslocamento Magnético"] = {
1226209,
},
["Transportador Semisseguro: Nova Avalon"] = {
1226213,
1226215,
},
["Queimadura Acidífera"] = {
1226310,
},
["Agitar Cipó Corrompido"] = {
1226350,
},
["Telescópio de Maçã"] = {
1226396,
},
["Pegar Maçã"] = {
1226402,
},
["Aljava Escarlate"] = {
1226689,
},
["Bornal de Munição Escarlate"] = {
1226690,
},
["Encaixotar Item"] = {
1226800,
},
["Pedregulho sobre os Ombros"] = {
1226810,
},
["Combinar Flores Maculadas pela Vileza"] = {
1227019,
},
["Visão de Vultos Demoníacos"] = {
1227022,
},
["Ler Livro de Receitas"] = {
1227080,
},
["Mochila do Cruzado"] = {
1227723,
},
["Bolsa Alvorecente Carmesim"] = {
1227724,
},
["Vontade da Montanha"] = {
1228025,
},
["Triangular"] = {
1228294,
},
["Arsenal: Coleção Tocada no Espírito"] = {
1228332,
},
["Nimbus"] = {
1229305,
},
["Corcel Escarlate"] = {
1229308,
},
["Vontade da Crematória"] = {
1229340,
},
["Ler Manual de Gambiarras"] = {
1229402,
},
["Barraca de Acampamento"] = {
1307230,
},
["Estandarte de Facção"] = {
1307239,
1307240,
},
["Cadeira de Acampamento"] = {
1307229,
},
["Vela de Incenso"] = {
1307251,
},
["Aquário"] = {
1307245,
},
["Kit de Primeiros Socorros"] = {
1307244,
},
["Magnetita"] = {
1307254,
},
["Roda de Afiar"] = {
1307392,
},
["Poço de Mana"] = {
1307259,
},
["Protótipo de Ímã"] = {
1230583,
},
["Crematória"] = {
1230595,
},
["Alaúde Encantado"] = {
1307234,
},
["Robô de Reagentes"] = {
1307266,
},
["Remontar a Lâmina"] = {
1230671,
},
["Coração de Luz"] = {
1230942,
},
["Experimento Abandonado"] = {
1231874,
},
["Didjeridu de Sir Dornel"] = {
1230944,
},
["Infusão de Almas"] = {
1232103,
},
["Estandarte de Estephânio"] = {
1230980,
},
["Teleporte para Algum Lugar"] = {
1231024,
},
["Protótipo de Aceleração Nitrosa"] = {
1231091,
},
["Apito de Pássaro"] = {
1231123,
},
["Encantamento do Grande Cruzado - Arma"] = {
1231128,
},
["Encantamento de Grande Feiticeiro - Arma de 2M"] = {
1231139,
},
["Encantamento de Grande Feiticeiro - Arma"] = {
1231164,
},
["Baluarte Escarlate"] = {
1231254,
},
["Podridão"] = {
1231258,
},
["Em Guarda!"] = {
1231267,
},
["Avatar da Montanha"] = {
1231289,
},
["Dedicação Feral"] = {
1231382,
1235681,
},
["Rajada do Punho da Luz"] = {
1231402,
},
["Golpe"] = {
1231417,
},
["Cruzada Carmesim"] = {
1235320,
},
["Ruína da Rainha"] = {
1232181,
},
["Misericórdia do Fogo"] = {
1235351,
},
["Poder de Vis'era"] = {
1231502,
},
["Sede de Vis'era"] = {
1231507,
},
["Poderio Sagrado"] = {
1231548,
1231551,
},
["Adicionar Dano Sagrado - Arma 02"] = {
1231550,
},
["Surra Demoníaca"] = {
1231553,
1231554,
},
["Poção Elevada Descolorida de Cura"] = {
1231578,
1231583,
},
["Acha-de-armas da Fera"] = {
1231586,
},
["Aquecer a Lâmina"] = {
1231588,
},
["Resfriar a Lâmina"] = {
1231589,
},
["Fio do Destino"] = {
1231604,
1232946,
},
["EXPERIMENT-C48UM!!!"] = {
1231605,
},
["Ataque Soporífico"] = {
1231612,
},
["Queda de Tyr"] = {
1231620,
},
["Resquícios da Vermelha"] = {
1231624,
},
["Miragem, Bastão da Ilusão"] = {
1231628,
},
["Enigma"] = {
1231656,
},
["Pináculo do Sacrifício"] = {
1231681,
},
["Lealdade"] = {
1231698,
},
["Bigorna"] = {
1263041,
1307175,
},
["Bastião Escarlate"] = {
1231904,
},
["Mão da Justiça Renascida"] = {
1232044,
1232047,
},
["Canalizar Percepção"] = {
1232054,
1232077,
1232079,
1232176,
},
["Dobrão da Sorte"] = {
1232057,
},
["Velocidade de Movimento +3%"] = {
1232066,
},
["Poder de Ataque: Feral (+756)"] = {
1232150,
},
["Encantamento de Grande Inquisidor - Arma de 2M"] = {
1232172,
},
["Cordas do Destino"] = {
1232193,
},
["Caladfraga"] = {
1232312,
},
["Gatilho"] = {
1232996,
},
["Caladbolg"] = {
1232322,
},
["Adicionar Página"] = {
1232349,
1232351,
1232352,
1232353,
1232355,
1232356,
},
["Consertar Cálice"] = {
1232438,
},
["Cajado da Clareira"] = {
1232896,
},
["Testar Peste"] = {
1232989,
1232990,
},
["Aptidão Aumentada 2/Acerto do Lançador 2"] = {
1234040,
1234805,
},
["Leogan"] = {
1234299,
},
["Esmagatória Escarlate"] = {
1234326,
},
["Mira de Precisão Aviária"] = {
1235011,
1237064,
},
["Pedra de Regresso da Aurora"] = {
1235126,
},
["Teste de ATIVAÇÃO do Combo"] = {
1235493,
},
["Experiment-800M"] = {
1236813,
},
["Canalizando"] = {
1287557,
},
["Armazenar Minério"] = {
1241821,
},
["Cavar"] = {
1243356,
1292560,
},
["Evocar Vek'zol"] = {
1243960,
},
["Aguardente Destilada"] = {
1244421,
},
["Poção Elevada de Cura"] = {
1244436,
},
["Sugar Meridiano"] = {
1244625,
},
["Poção Inferior Descolorida de Cura"] = {
1244864,
},
["Poção Descolorida de Cura"] = {
1244865,
},
["Poção Maior Descolorida de Cura"] = {
1244866,
},
["Poção Superior Descolorida de Cura"] = {
1244867,
},
["Elixir Arcano Menor"] = {
1245244,
},
["Elixir de Potência Menor"] = {
1245249,
},
["Perícia em Mineração"] = {
1245608,
},
["Perícia em Herborismo"] = {
1245609,
},
["Perícia em Esfolamento"] = {
1245610,
},
["Cataplasma de Solo Herbal"] = {
1246026,
},
["Caça aos Kobolds"] = {
1246031,
},
["Ler Rótulo"] = {
1247168,
},
["Abastecer Caixote"] = {
1247426,
1247427,
1247428,
1247429,
1247430,
1247431,
1247432,
1247433,
1247434,
1247435,
1247436,
1247437,
1247438,
1247439,
1247440,
1247441,
1247442,
1247443,
1247446,
1247447,
1247448,
1247449,
1247450,
1247451,
1247452,
1247453,
1247454,
1247455,
1247456,
1247457,
},
["Abrir Carta"] = {
1247526,
1269670,
1269671,
1269673,
1269675,
},
["Comida Nutritiva"] = {
1248377,
1248378,
1248379,
1248380,
1248381,
1248382,
1248383,
1248384,
1248386,
1248387,
1248388,
1248389,
1248390,
1248391,
1248392,
1248393,
1248394,
1248395,
1248396,
1248397,
1248398,
1248399,
1248400,
1248401,
1248687,
1249500,
1249501,
1249502,
1249503,
1249504,
1249505,
1249506,
1249507,
1249508,
1249509,
1249510,
1249511,
1249512,
1249513,
1249514,
1249515,
1249516,
1249522,
1255415,
1294006,
1302066,
1319311,
},
["Encantamento Menor de Intelecto - Braçadeiras"] = {
1248458,
},
["Elixir de Ferocidade"] = {
1250799,
1250985,
},
["Encantamento Menor de Poder de Cura - Braçadeiras"] = {
1248459,
},
["Encantamento Inferior de Agilidade - Braçadeiras"] = {
1248460,
},
["Varinha de Éter Retorcida"] = {
1248461,
},
["Encantamento Inferior de Poder de Cura - Braçadeiras"] = {
1248498,
},
["Encantamento Maior de Agilidade - Braçadeiras"] = {
1248500,
},
["Varinha Eterna Inferior"] = {
1248505,
},
["Varinha de Ramonírico"] = {
1248509,
},
["Enchant 2H Weapon - Lesser Agility"] = {
1248510,
},
["Enchant 2H Weapon - Lesser Strength"] = {
1248511,
},
["Varinha Eterna Maior"] = {
1248515,
},
["Encantamento Avançado de Esfolamento – Luvas"] = {
1248528,
},
["Encantamento Superior de Agilidade - Braçadeiras"] = {
1248599,
},
["Enchant 2H Weapon - Mighty Spell Power"] = {
1248607,
},
["Enchant 2H Weapon - Mighty Healing Power"] = {
1248636,
},
["Encantamento Superior de Força - Luvas"] = {
1248640,
},
["Encantamento de Poder Natural - Luvas"] = {
1248645,
},
["Varinha Brilhante"] = {
1248650,
},
["Encantamento Superior de Intelecto - Braçadeiras"] = {
1248661,
},
["Encantamento Superior de Deflexão - Braçadeiras"] = {
1248665,
},
["Enchant 2H Weapon - Strength"] = {
1248668,
},
["Destruir Selos"] = {
1248682,
},
["Cajado Luzente"] = {
1248703,
},
["Cajadânimo"] = {
1248739,
},
["Orbe da Perspicácia Mística"] = {
1248745,
},
["Orbe das Almas"] = {
1248748,
},
["Cogumelo Místico"] = {
1248752,
},
["Preceitos do Punho de Prata"] = {
1248754,
},
["Ícone de Madeira Flutuante Polida"] = {
1248755,
},
["Encantamento de Percepção - Arma"] = {
1248757,
},
["Encantamento de Recuperação - Arma"] = {
1248760,
},
["Encantamento de Revelação - Arma"] = {
1248805,
},
["Garras da Ira"] = {
1248974,
},
["Redução de Custo de Selo"] = {
1249005,
},
["Incunábulo de Invocação"] = {
1249006,
},
["Totem da Proteção Ancestral"] = {
1249011,
1249015,
},
["Encantamento de Força - Colar"] = {
1249019,
},
["Encantamento de Poder Mágico - Colar"] = {
1249057,
},
["Encantamento de Poder de Cura - Colar"] = {
1249058,
},
["Encantamento de Agilidade - Colar"] = {
1249059,
},
["Encantamento de Deflexão - Colar"] = {
1249060,
},
["Cajado Radiante"] = {
1249061,
},
["Cajadonírico"] = {
1249064,
},
["Conduíte de Veraprata"] = {
1249069,
},
["Jarra de Essência Espiralada"] = {
1249070,
},
["Encantamento de Absorção - Torso"] = {
1249071,
},
["Coração Congelado da Montanha"] = {
1249107,
},
["Poder Ctônico"] = {
1249110,
},
["Coração Derretido da Montanha"] = {
1249112,
},
["Fúria Derretida"] = {
1249113,
},
["Coração Dormente da Montanha"] = {
1249114,
},
["Energia Eterna"] = {
1249118,
},
["Ídolo do Sonho"] = {
1249128,
},
["Bebida Nutritiva"] = {
1249906,
1249914,
1249915,
1249916,
1249917,
1249918,
1249919,
1249920,
1249921,
1249922,
1249923,
1249924,
1249925,
},
["Chá da Paz"] = {
1249957,
},
["Chá Real"] = {
1249958,
},
["Chá de Raiz"] = {
1249959,
},
["Chá de Triagem"] = {
1249960,
},
["Chá Ensolarado"] = {
1249961,
},
["Chá do Sábio"] = {
1249962,
},
["Vitamina Peçonhenta"] = {
1249963,
},
["Vitamina Viscosa"] = {
1249964,
},
["Vitamrrrna Mrrggl"] = {
1249965,
},
["Vitamina Calcificada"] = {
1249966,
},
["Vitamina Picante"] = {
1249967,
},
["Vitamina Perversa"] = {
1249968,
},
["Evocar Broto de Açoitadeira"] = {
1250013,
1250014,
1250015,
1250016,
},
["Sanduichinhos Saborosos de Cervo"] = {
1250142,
},
["Pamplona Alada"] = {
1250143,
},
["Hachee de Morcego"] = {
1250144,
},
["Ensopado Saboroso de Tartaruga"] = {
1250145,
},
["Bife de Flanco au Poivre"] = {
1250146,
},
["Bruscitti de Urso"] = {
1250147,
},
["Bife Fumegante de Cervo"] = {
1250148,
},
["Bife Golpepresto"] = {
1250149,
},
["Costelas de Raptor Furioso"] = {
1250150,
},
["Carne de Peito de Urso"] = {
1250151,
},
["Raptor Desfiado Pré-histórico"] = {
1250152,
},
["Rouladen de Raptor"] = {
1250153,
},
["Fatia de Raptor Duplamente Temperada"] = {
1250154,
},
["Ovos Mexidos Gigantes"] = {
1250155,
},
["Belisquete Saboroso de Raptor"] = {
1250156,
},
["Omelete de Café da Manhã"] = {
1250157,
},
["Linguine com Mariscos"] = {
1250158,
},
["Tisana Reveladora"] = {
1250775,
1250887,
},
["Poção de Sentidos Predatórios"] = {
1250776,
1250889,
},
["Elixir da Astúcia"] = {
1250777,
1250918,
},
["Elixir da Falange"] = {
1250778,
1250920,
},
["Elixir Menor do Clérigo"] = {
1250779,
1250922,
},
["Elixir Inferior do Clérigo"] = {
1250780,
1250924,
},
["Elixir do Clérigo"] = {
1250781,
1250925,
},
["Elixir Maior do Clérigo"] = {
1250782,
1250926,
},
["Elixir de Fortitude"] = {
1250783,
1250928,
},
["Elixir Maior de Fortitude"] = {
1250784,
1250931,
},
["Elixir da Regeneração Perversa"] = {
1250785,
1250932,
},
["Elixir da Coruja"] = {
1250786,
1250940,
},
["Elixir Menor de Sangue de Mago"] = {
1250788,
1250942,
},
["Elixir Inferior de Sangue de Mago"] = {
1250789,
1250944,
},
["Elixir Maior de Sangue de Mago"] = {
1250790,
1250948,
},
["Elixir de Poder da Natureza"] = {
1250792,
1250972,
},
["Elixir Menor de Espírito"] = {
1250793,
1250974,
},
["Elixir Inferior de Espírito"] = {
1250794,
1250976,
},
["Elixir de Espírito"] = {
1250795,
1250978,
},
["Elixir Maior de Espírito"] = {
1250796,
1250979,
},
["Elixir da Baleia"] = {
1250797,
1250981,
},
["Elixir de Força"] = {
1250798,
1250984,
},
["Elixir do Cinzento"] = {
1250800,
1250986,
},
["Elixir Inferior de Intelecto"] = {
1250801,
1250988,
},
["Elixir de Intelecto"] = {
1250802,
1250989,
},
["Pacote Instável"] = {
1251286,
},
["Aterrado"] = {
1251692,
},
["Poção Menor de Impacto Mágico"] = {
1251729,
1251919,
},
["Poção Inferior de Impacto Mágico"] = {
1251730,
1251922,
},
["Poção de Impacto Mágico"] = {
1251731,
1251923,
},
["Poção Maior de Impacto Mágico"] = {
1251732,
1251924,
},
["Poção de Superior Impacto Mágico"] = {
1251733,
1251931,
},
["Poção Elevada de Impacto Mágico"] = {
1251734,
1251932,
},
["Poção Menor de Frenesi"] = {
1251735,
1251933,
},
["Poção Inferior de Frenesi"] = {
1251736,
1251935,
},
["Poção de Frenesi"] = {
1251737,
1251936,
},
["Poção Maior de Frenesi"] = {
1251738,
1251937,
},
["Poção Superior de Frenesi"] = {
1251739,
1251938,
},
["Poção Elevada de Frenesi"] = {
1251740,
1251940,
},
["Poção Menor do Reparador"] = {
1251741,
1251942,
},
["Poção Inferior do Reparador"] = {
1251742,
1251944,
},
["Poção do Reparador"] = {
1251743,
1251945,
},
["Poção Superior do Reparador"] = {
1251745,
1251947,
},
["Poção Elevada do Reparador"] = {
1251747,
1251948,
},
["Poção de Sangue Peçonhento"] = {
1251748,
},
["Poção de Névoa Cáustica"] = {
1251749,
1252525,
},
["Poção de Névoa Desorientadora"] = {
1251750,
1252544,
},
["Poção de Fogo de Dragão"] = {
1251751,
1252554,
},
["Poção da Purga Elemental"] = {
1251752,
1252558,
},
["Poção da Matança de Feras"] = {
1251753,
1252559,
},
["Sangue Peçonhento"] = {
1251986,
},
["Botas de Cobre com Gemas"] = {
1252229,
},
["Botas de Cobre Estranho"] = {
1252230,
},
["Botas de Cobre Brilhante"] = {
1252231,
},
["Botas de Prata Esterlina"] = {
1252232,
},
["Perneiras de Prata Esterlina"] = {
1252233,
},
["Manoplas de Prata Esterlina"] = {
1252234,
},
["Omoplatas de Prata Esterlina"] = {
1252235,
},
["Peitoral de Prata Esterlina"] = {
1252236,
},
["Camisa Encadeada do Veterano"] = {
1252237,
},
["Camisa Encadeada do Guarda"] = {
1252238,
},
["Camisa Encadeada do Protetor"] = {
1252239,
},
["Camisa Encadeada do Acólito"] = {
1252240,
},
["Camisa Encadeada do Cruzado"] = {
1252241,
},
["Perneiras Encadeadas do Veterano"] = {
1252242,
},
["Perneiras Encadeadas do Guarda"] = {
1252243,
},
["Perneiras Encadeadas do Protetor"] = {
1252244,
},
["Perneiras Encadeadas do Acólito"] = {
1252245,
},
["Perneiras Encadeadas do Cruzado"] = {
1252246,
},
["Elmo Encadeado do Veterano"] = {
1252247,
},
["Elmo Encadeado do Guarda"] = {
1252248,
},
["Elmo Encadeado do Protetor"] = {
1252249,
},
["Elmo Encadeado do Acólito"] = {
1252250,
},
["Elmo Encadeado do Cruzado"] = {
1252251,
},
["Botas do Veterano"] = {
1252252,
},
["Botas do Guarda"] = {
1252253,
},
["Botas do Protetor"] = {
1252254,
},
["Botas do Acólito"] = {
1252255,
},
["Botas do Cruzado"] = {
1252256,
},
["Luvas do Veterano"] = {
1252257,
},
["Luvas do Guarda"] = {
1252258,
},
["Luvas do Protetor"] = {
1252259,
},
["Luvas do Acólito"] = {
1252260,
},
["Luvas do Cruzado"] = {
1252261,
},
["Cinto Encadeado do Veterano"] = {
1252262,
},
["Cinto Encadeado do Guarda"] = {
1252263,
},
["Cinto Encadeado do Protetor"] = {
1252264,
},
["Cinto Encadeado do Acólito"] = {
1252265,
},
["Cinto Encadeado do Cruzado"] = {
1252266,
},
["Camisa Encadeada Prateada do Veterano"] = {
1252267,
},
["Camisa Encadeada Prateada do Guarda"] = {
1252268,
},
["Camisa Encadeada Prateada do Protetor"] = {
1252269,
},
["Camisa Encadeada Prateada do Acólito"] = {
1252270,
},
["Camisa Encadeada Prateada do Cruzado"] = {
1252271,
},
["Perneiras Encadeadas Prateadas do Veterano"] = {
1252272,
},
["Perneiras Encadeadas Prateadas do Guarda"] = {
1252273,
},
["Perneiras Encadeadas Prateadas do Protetor"] = {
1252274,
},
["Perneiras Encadeadas Prateadas do Acólito"] = {
1252275,
},
["Perneiras Encadeadas Prateadas do Cruzado"] = {
1252276,
},
["Elmo Encadeado Prateado do Veterano"] = {
1252277,
},
["Elmo Encadeado Prateado do Guarda"] = {
1252278,
},
["Elmo Encadeado Prateado do Protetor"] = {
1252279,
},
["Elmo Encadeado Prateado do Acólito"] = {
1252280,
},
["Elmo Encadeado Prateado do Cruzado"] = {
1252281,
},
["Corselete de Ouro Duro"] = {
1252282,
},
["Botas de Ouro Duro"] = {
1252283,
},
["Braçadeiras de Ouro Duro"] = {
1252284,
},
["Perneiras de Ouro Duro"] = {
1252285,
},
["Coifa de Ouro Duro"] = {
1252286,
},
["Manoplas de Ouro Duro"] = {
1252287,
},
["Brafoneiras de Ouro Duro"] = {
1252288,
},
["Peitoral de Mithril Rutilante"] = {
1252289,
},
["Brafoneiras de Mithril Rutilante"] = {
1252290,
},
["Botas de Mithril Rutilante"] = {
1252291,
},
["Elmo de Mithril Rutilante"] = {
1252292,
},
["Calças de Mithril Rutilante"] = {
1252293,
},
["Manoplas de Mithril Rutilante"] = {
1252294,
},
["Botas do Oficial"] = {
1252295,
},
["Botas da Sentinela"] = {
1252296,
},
["Botas do Guardador"] = {
1252297,
},
["Botas do Prefeito"] = {
1252298,
},
["Botas do Justicar"] = {
1252299,
},
["Luvas do Oficial"] = {
1252300,
},
["Luvas da Sentinela"] = {
1252301,
},
["Luvas do Guardador"] = {
1252302,
},
["Luvas do Prefeito"] = {
1252303,
},
["Luvas do Justicar"] = {
1252304,
},
["Cinto do Oficial"] = {
1252305,
},
["Cinto da Sentinela"] = {
1252306,
},
["Cinto do Guardador"] = {
1252307,
},
["Cinto do Prefeito"] = {
1252308,
},
["Cinto do Justicar"] = {
1252309,
},
["Escarpes do Oficial"] = {
1252310,
},
["Escarpes da Sentinela"] = {
1252311,
},
["Escarpes do Guardador"] = {
1252312,
},
["Escarpes do Prefeito"] = {
1252313,
},
["Escarpes do Justicar"] = {
1252314,
},
["Manoplas do Oficial"] = {
1252315,
},
["Manoplas da Sentinela"] = {
1252316,
},
["Manoplas do Guardador"] = {
1252317,
},
["Manoplas do Prefeito"] = {
1252318,
},
["Manoplas do Justicar"] = {
1252319,
},
["Cinta do Oficial"] = {
1252320,
},
["Cinta da Sentinela"] = {
1252321,
},
["Cinta do Guardador"] = {
1252322,
},
["Cinta do Prefeito"] = {
1252323,
},
["Cinta do Justicar"] = {
1252324,
},
["Brafoneiras do Oficial"] = {
1252325,
},
["Brafoneiras da Sentinela"] = {
1252326,
},
["Brafoneiras do Guardador"] = {
1252327,
},
["Brafoneiras do Prefeito"] = {
1252328,
},
["Brafoneiras do Justicar"] = {
1252329,
},
["Munhequeiras do Oficial"] = {
1252330,
},
["Munhequeiras da Sentinela"] = {
1252331,
},
["Munhequeiras do Guardador"] = {
1252332,
},
["Munhequeiras do Prefeito"] = {
1252333,
},
["Munhequeiras do Justicar"] = {
1252334,
},
["Brafoneiras de Placa Abençoada"] = {
1252335,
},
["Botas de Placa Abençoada"] = {
1252336,
},
["Manoplas de Placa Abençoada"] = {
1252337,
},
["Manoplas de Placa Imperial"] = {
1252338,
},
["Braçadeiras de Placa Abençoada"] = {
1252339,
},
["Perneiras de Placa Abençoada"] = {
1252340,
},
["Cinto de Placa Abençoada"] = {
1252341,
},
["Elmo de Placa Abençoada"] = {
1252342,
},
["Peitoral de Placa Abençoada"] = {
1252343,
},
["Peitoral de Tório Enriquecido"] = {
1252344,
},
["Perneiras de Tório Enriquecido"] = {
1252345,
},
["Elmo de Tório Enriquecido"] = {
1252346,
},
["Coxotes do Campeão"] = {
1252347,
},
["Elmo Impávido"] = {
1252348,
},
["Coxotes do Mártir"] = {
1252349,
},
["Peitoral da Salvação"] = {
1252350,
},
["Soqueira"] = {
1252351,
},
["Dóri de Bronze"] = {
1252352,
},
["Punhos de Ferro"] = {
1252353,
},
["Lança de Aço"] = {
1252354,
},
["Maça-estrela de Ferro"] = {
1252355,
},
["Espada Curta de Mithril"] = {
1252356,
},
["Martelo de Guerra de Mithril"] = {
1252357,
},
["Garras de Mithril"] = {
1252358,
},
["Espadão de Mithril"] = {
1252359,
},
["Estilete de Mithril"] = {
1252360,
},
["Machado de Batalha de Mithril Carregado"] = {
1252361,
},
["Grande Maça de Tório"] = {
1252362,
},
["Cestus de Tório"] = {
1252363,
},
["Acha-de-armas de Tório"] = {
1252364,
},
["Punhal Vistoso"] = {
1252365,
},
["Talha-tempestades"] = {
1252366,
},
["Bagh Nakh"] = {
1252367,
},
["Glaive de Legionita"] = {
1252368,
},
["Delícia Saborosa de Barbatanástica"] = {
1252566,
1252576,
},
["Colocar Isca de Coçador de Cabeça"] = {
1253108,
},
["Armadura +16, Poder de Ataque +4"] = {
1254740,
},
["Armadura +16, Poder Mágico +2"] = {
1254742,
},
["Armadura +24, Vigor +3"] = {
1254747,
},
["Kit de Armadura Pesada Vigorosa"] = {
1254748,
1255095,
},
["Kit de Armadura Pesada Mística"] = {
1254750,
1255096,
},
["Armadura +32, Vigor +4"] = {
1254766,
},
["Kit de Armadura Grossa Mística"] = {
1254767,
1255074,
},
["Kit de Armadura Grossa Vigorosa"] = {
1254768,
1255073,
},
["Kit de Armadura Rústica Mística"] = {
1254770,
1254966,
},
["Armadura +40, Vigor +5"] = {
1254771,
},
["Kit de Armadura Rústica Vigorosa"] = {
1254772,
1254965,
},
["Perneiras Escorpídeas Imaculadas"] = {
1254967,
},
["Elmo de Escama de Dragão Negro"] = {
1254968,
},
["Elmo de Escama de Dragão Azul"] = {
1254969,
},
["Perneiras de Escama de Dragão Vermelho"] = {
1254970,
},
["Botas Escorpídeas Carregadas"] = {
1254971,
},
["Escarpes Escorpídeos Flexíveis"] = {
1254972,
},
["Perneiras Escorpídeas Carregadas"] = {
1254973,
},
["Colete Escorpídeo Flexível"] = {
1254974,
},
["Colete Escorpídeo Carregado"] = {
1254975,
},
["Elmo Escorpídeo Flexível"] = {
1254976,
},
["Manoplas Escorpídeas Carregadas"] = {
1254977,
},
["Cinto Escorpídeo Flexível"] = {
1254978,
},
["Botas Escorpídeas Pesadas"] = {
1254979,
},
["Braçadeiras Escorpídeas Carregadas"] = {
1254980,
},
["Omoplatas Escorpídeas Flexíveis"] = {
1254981,
},
["Cinto de Malha do Reparador"] = {
1254982,
},
["Cinto de Malha do Escaramuçador"] = {
1254983,
},
["Cinto de Malha do Clamacéus"] = {
1254984,
},
["Cinto de Malha do Espreitador"] = {
1254985,
},
["Manoplas de Malha do Reparador"] = {
1254986,
},
["Manoplas de Malha do Escaramuçador"] = {
1254987,
},
["Manoplas de Malha do Clamacéus"] = {
1254988,
},
["Manoplas de Malha do Espreitador"] = {
1254989,
},
["Omoplatas Escorpídeas Carregadas"] = {
1254990,
},
["Braçadeiras Escorpídeas Flexíveis"] = {
1254991,
},
["Elmo Escorpídeo Carregado"] = {
1254992,
},
["Perneiras Escorpídeas Flexíveis"] = {
1254993,
},
["Escarpes de Malha do Reparador"] = {
1254994,
},
["Escarpes de Malha do Escaramuçador"] = {
1254995,
},
["Escarpes de Malha do Clamacéus"] = {
1254996,
},
["Escarpes de Malha do Espreitador"] = {
1254997,
},
["Cinto Escorpídeo Carregado"] = {
1254998,
},
["Botas Escorpídeas Flexíveis"] = {
1254999,
},
["Braçadeiras de Malha do Reparador"] = {
1255000,
},
["Braçadeiras de Malha do Escaramuçador"] = {
1255001,
},
["Braçadeiras de Malha do Clamacéus"] = {
1255002,
},
["Braçadeiras de Malha do Espreitador"] = {
1255003,
},
["Omoplatas de Malha do Reparador"] = {
1255004,
},
["Omoplatas de Malha do Escaramuçador"] = {
1255005,
},
["Omoplatas de Malha do Clamacéus"] = {
1255006,
},
["Omoplatas de Malha do Espreitador"] = {
1255007,
},
["Botas de Malha do Reparador"] = {
1255008,
},
["Botas de Malha do Escaramuçador"] = {
1255009,
},
["Botas de Malha do Clamacéus"] = {
1255010,
},
["Botas de Malha do Espreitador"] = {
1255011,
},
["Perneiras de Penaférrea"] = {
1255012,
},
["Elmo de Urso de Guerra"] = {
1255013,
},
["Túnica Presamatos"] = {
1255014,
},
["Armadura da Aurora"] = {
1255015,
},
["Coroa Viva"] = {
1255016,
},
["Chapéu de Camurça Azul"] = {
1255017,
},
["Calças de Couro Trabalhado"] = {
1255018,
},
["Braçadeiras de Camurça Azul"] = {
1255019,
},
["Palas de Couro Trabalhado"] = {
1255020,
},
["Cinto de Camurça Azul"] = {
1255021,
},
["Braçadeiras de Couro Trabalhado"] = {
1255022,
},
["Omoplatas de Couro Maléficas"] = {
1255023,
},
["Armadura de Camurça Azul"] = {
1255024,
},
["Coroa de Couro Trabalhado"] = {
1255025,
},
["Omoplatas de Camurça Azul"] = {
1255026,
},
["Manoplas de Couro Trabalhado"] = {
1255027,
},
["Botas de Couro Maléficas"] = {
1255028,
},
["Calças de Camurça Azul"] = {
1255029,
},
["Armadura de Couro Trabalhado"] = {
1255030,
},
["Cinta de Couro do Reparador"] = {
1255031,
},
["Cinta de Couro do Clamacéus"] = {
1255032,
},
["Cinta de Couro do Guardião"] = {
1255033,
},
["Cinta de Couro do Sorrateiro"] = {
1255034,
},
["Cinta de Couro do Predador"] = {
1255035,
},
["Manoplas de Couro do Reparador"] = {
1255036,
},
["Manoplas de Couro do Clamacéus"] = {
1255037,
},
["Manoplas de Couro do Guardião"] = {
1255038,
},
["Manoplas de Couro do Sorrateiro"] = {
1255039,
},
["Manoplas de Couro do Predador"] = {
1255040,
},
["Luvas de Camurça Azul"] = {
1255041,
},
["Botas de Couro Trabalhado"] = {
1255042,
},
["Botas de Couro do Reparador"] = {
1255043,
},
["Botas de Couro do Clamacéus"] = {
1255044,
},
["Botas de Couro do Guardião"] = {
1255045,
},
["Botas de Couro do Sorrateiro"] = {
1255046,
},
["Botas de Couro do Predador"] = {
1255047,
},
["Sapatos de Camurça Azul"] = {
1255048,
},
["Cinto de Couro Trabalhado"] = {
1255049,
},
["Braçadeiras de Couro do Reparador"] = {
1255050,
},
["Braçadeiras de Couro do Clamacéus"] = {
1255051,
},
["Braçadeiras de Couro do Sorrateiro"] = {
1255053,
},
["Braçadeiras de Couro do Predador"] = {
1255054,
},
["Omoplatas de Couro do Reparador"] = {
1255055,
},
["Omoplatas de Couro do Clamacéus"] = {
1255056,
},
["Omoplatas de Couro do Guardião"] = {
1255057,
},
["Omoplatas de Couro do Sorrateiro"] = {
1255058,
},
["Omoplatas de Couro do Predador"] = {
1255059,
},
["Sapatos de Couro do Reparador"] = {
1255060,
},
["Sapatos de Couro do Clamacéus"] = {
1255061,
},
["Sapatos de Couro do Guardião"] = {
1255062,
},
["Sapatos de Couro do Sorrateiro"] = {
1255063,
},
["Sapatos de Couro do Predador"] = {
1255064,
},
["Luvas de Couro do Reparador"] = {
1255065,
},
["Luvas de Couro do Clamacéus"] = {
1255066,
},
["Luvas de Couro do Escaramuçador"] = {
1255067,
},
["Luvas de Couro do Guardião"] = {
1255068,
},
["Luvas de Couro do Espreitador"] = {
1255069,
},
["Luvas de Couro do Sorrateiro"] = {
1255070,
},
["Luvas de Couro do Predador"] = {
1255071,
},
["Cinto de Couro do Reparador"] = {
1255075,
},
["Cinto de Couro do Clamacéus"] = {
1255076,
},
["Cinto de Couro do Escaramuçador"] = {
1255077,
},
["Cinto de Couro do Guardião"] = {
1255078,
},
["Cinto de Couro do Espreitador"] = {
1255079,
},
["Cinto de Couro do Sorrateiro"] = {
1255080,
},
["Cinto de Couro do Predador"] = {
1255081,
},
["Perneiras de Couro da Sabedoria"] = {
1255082,
},
["Kilt de Couro do Cavalgaventos"] = {
1255083,
},
["Perneiras de Couro Totêmico"] = {
1255084,
},
["Kilt de Couro do Defensor"] = {
1255085,
},
["Guarda-pernas de Couro do Coureador"] = {
1255086,
},
["Guarda-pernas de Couro do Brigão"] = {
1255087,
},
["Elmo de Couro da Sabedoria"] = {
1255088,
},
["Elmo de Couro do Cavalgaventos"] = {
1255089,
},
["Elmo de Couro Totêmico"] = {
1255090,
},
["Elmo de Couro do Defensor"] = {
1255091,
},
["Elmo de Couro do Coureador"] = {
1255092,
},
["Elmo de Couro do Brigão"] = {
1255093,
},
["Túnica de Couro da Sabedoria"] = {
1255097,
},
["Túnica de Couro do Cavalgaventos"] = {
1255098,
},
["Túnica de Couro Totêmico"] = {
1255099,
},
["Túnica de Couro do Defensor"] = {
1255100,
},
["Túnica de Couro do Coureador"] = {
1255101,
},
["Túnica de Couro do Brigão"] = {
1255102,
},
["Botas de Couro do Montanhista"] = {
1255103,
},
["Capuz de Couro da Sabedoria"] = {
1255104,
},
["Capuz de Couro do Cavalgaventos"] = {
1255105,
},
["Capuz de Couro Totêmico"] = {
1255106,
},
["Capuz de Couro do Defensor"] = {
1255107,
},
["Capuz de Couro do Coureador"] = {
1255108,
},
["Capuz de Couro do Brigão"] = {
1255109,
},
["Calças de Couro da Sabedoria"] = {
1255110,
},
["Calças de Couro do Cavalgaventos"] = {
1255111,
},
["Calças de Couro Totêmico"] = {
1255112,
},
["Calças de Couro do Defensor"] = {
1255113,
},
["Calças de Couro do Coureador"] = {
1255114,
},
["Calças de Couro do Brigão"] = {
1255115,
},
["Botas de Couro da Sabedoria"] = {
1255116,
},
["Botas de Couro do Cavalgaventos"] = {
1255117,
},
["Botas de Couro Totêmico"] = {
1255118,
},
["Botas de Couro do Defensor"] = {
1255119,
},
["Botas de Couro do Coureador"] = {
1255120,
},
["Botas de Couro do Brigão"] = {
1255121,
},
["Kit de Armadura Média Vigorosa"] = {
1255123,
},
["Kit de Armadura Média Mística"] = {
1255124,
},
["Luvas de Couro da Sabedoria"] = {
1255125,
},
["Luvas de Couro do Cavalgaventos"] = {
1255126,
},
["Luvas de Couro Totêmico"] = {
1255127,
},
["Luvas de Couro do Defensor"] = {
1255128,
},
["Luvas de Couro do Coureador"] = {
1255129,
},
["Luvas de Couro do Brigão"] = {
1255130,
},
["Armadura de Couro da Sabedoria"] = {
1255131,
},
["Armadura de Couro do Cavalgaventos"] = {
1255132,
},
["Armadura de Couro Totêmico"] = {
1255133,
},
["Armadura de Couro do Defensor"] = {
1255134,
},
["Armadura de Couro do Coureador"] = {
1255135,
},
["Armadura de Couro do Brigão"] = {
1255136,
},
["Cinto de Couro da Sabedoria"] = {
1255137,
},
["Cinto de Couro do Cavalgaventos"] = {
1255138,
},
["Cinto de Couro Totêmico"] = {
1255139,
},
["Cinto de Couro do Defensor"] = {
1255140,
},
["Cinto de Couro do Coureador"] = {
1255141,
},
["Cinto de Couro do Brigão"] = {
1255142,
},
["Botas Brilho da Lua"] = {
1255143,
},
["Sapatos de Escama de Murloc"] = {
1255144,
},
["Botas de Couro Escuro"] = {
1255145,
},
["Sapatilhas de Dragonete Negro"] = {
1255146,
},
["Ensopado Purificante"] = {
1255241,
},
["Irritador de Orelha"] = {
1255924,
},
["Calor Refrescante"] = {
1255935,
},
["Encabular Mímico Morfológico em Miniatura"] = {
1255936,
},
["Evocar Ventoso"] = {
1256151,
},
["Acertar Asaleve"] = {
1257010,
},
["Sacola de Reagentes de Linho"] = {
1257013,
},
["Sacola de Reagentes de Lã"] = {
1257017,
},
["Faixa do Arcanista Aprendiz"] = {
1257368,
},
["Faixa do Ardente Aprendiz"] = {
1257369,
},
["Botas Imaculadas"] = {
1257370,
},
["Botas Sedosas"] = {
1257371,
},
["Botas da Chama"] = {
1257372,
},
["Botas Sombrias"] = {
1257373,
},
["Botas Peroladas"] = {
1257374,
},
["Botas Rutilantes"] = {
1257375,
},
["Toga Imaculada Filigranada"] = {
1257376,
},
["Toga Sedosa Filigranada"] = {
1257377,
},
["Toga da Chama Filigranada"] = {
1257378,
},
["Toga Sombria Filigranada"] = {
1257379,
},
["Toga Perolada Filigranada"] = {
1257380,
},
["Toga Rutilante Filigranada"] = {
1257381,
},
["Luvas Imaculadas"] = {
1257382,
},
["Luvas Sedosas"] = {
1257383,
},
["Luvas da Chama"] = {
1257384,
},
["Luvas Sombrias"] = {
1257385,
},
["Luvas Peroladas"] = {
1257386,
},
["Luvas Rutilantes"] = {
1257387,
},
["Faixa Imaculada"] = {
1257388,
},
["Faixa Sedosa"] = {
1257389,
},
["Faixa da Chama"] = {
1257390,
},
["Faixa Sombria"] = {
1257391,
},
["Faixa Perolada"] = {
1257392,
},
["Faixa Rutilante"] = {
1257393,
},
["Perneiras Imaculadas Filigranadas"] = {
1257394,
},
["Perneiras Sedosas Filigranadas"] = {
1257395,
},
["Perneiras da Chama Filigranadas"] = {
1257396,
},
["Perneiras Sombrias Filigranadas"] = {
1257397,
},
["Perneiras Peroladas Filigranadas"] = {
1257398,
},
["Perneiras Rutilantes Filigranadas"] = {
1257399,
},
["Diadema Imaculado"] = {
1257400,
},
["Diadema Sedoso"] = {
1257401,
},
["Diadema da Chama"] = {
1257402,
},
["Diadema Sombrio"] = {
1257403,
},
["Diadema Perolado"] = {
1257404,
},
["Diadema Rutilante"] = {
1257405,
},
["Toga Imaculada"] = {
1257406,
},
["Toga Sedosa"] = {
1257407,
},
["Toga da Chama"] = {
1257408,
},
["Toga Sombria"] = {
1257409,
},
["Toga Perolada"] = {
1257410,
},
["Toga Rutilante"] = {
1257411,
},
["Sacola de Reagentes de Seda"] = {
1257412,
},
["Diadema Imaculado Filigranado"] = {
1257413,
},
["Diadema Sedoso Filigranado"] = {
1257414,
},
["Diadema da Chama Filigranado"] = {
1257415,
},
["Diadema Sombrio Filigranado"] = {
1257416,
},
["Diadema Perolado Filigranado"] = {
1257417,
},
["Diadema Rutilante Filigranado"] = {
1257418,
},
["Perneiras Imaculadas"] = {
1257419,
},
["Perneiras Sedosas"] = {
1257420,
},
["Perneiras da Chama"] = {
1257421,
},
["Perneiras Sombrias"] = {
1257422,
},
["Perneiras Peroladas"] = {
1257423,
},
["Perneiras Rutilantes"] = {
1257424,
},
["Perneiras Terranas"] = {
1257425,
},
["Sapatilhas Douradas"] = {
1257426,
},
["Sapatilhas Espumantes"] = {
1257427,
},
["Sapatilhas de Fogo"] = {
1257428,
},
["Sapatilhas Pretas"] = {
1257429,
},
["Sapatilhas Áureas"] = {
1257430,
},
["Sapatilhas Radiantes"] = {
1257431,
},
["Sapatilhas de Seda Terranas"] = {
1257432,
},
["Capuz de Seda Terrano"] = {
1257433,
},
["Luvas de Seda Terranas"] = {
1257434,
},
["Manilhas de Seda Terranas"] = {
1257435,
},
["Mitenes Douradas"] = {
1257436,
},
["Mitenes Espumantes"] = {
1257437,
},
["Mitenes de Fogo"] = {
1257438,
},
["Mitenes Pretas"] = {
1257439,
},
["Mitenes Áureas"] = {
1257440,
},
["Mitenes Radiantes"] = {
1257441,
},
["Omoplatas de Seda Terranas"] = {
1257442,
},
["Sacola de Reagentes de Magitrama"] = {
1257443,
},
["Cordão Dourado"] = {
1257444,
},
["Cordão Espumante"] = {
1257445,
},
["Cordão de Fogo"] = {
1257446,
},
["Cordão Preto"] = {
1257447,
},
["Cordão Áureo"] = {
1257448,
},
["Cordão Radiante"] = {
1257449,
},
["Omoplatas de Etributo"] = {
1257450,
},
["Omoplatas de Eterspuma"] = {
1257451,
},
["Omoplatas de Eterflama"] = {
1257452,
},
["Omoplatas de Eterpérola"] = {
1257453,
},
["Omoplatas de Eterlume"] = {
1257454,
},
["Omoplatas de Eterluz"] = {
1257455,
},
["Manilhas de Etributo"] = {
1257456,
},
["Manilhas de Eterspuma"] = {
1257457,
},
["Manilhas de Eterflama"] = {
1257458,
},
["Manilhas de Eterpérola"] = {
1257459,
},
["Manilhas de Eterlume"] = {
1257460,
},
["Manilhas de Eterluz"] = {
1257461,
},
["Cordão de Espectrama"] = {
1257462,
},
["Luvas de Terratrama"] = {
1257463,
},
["Cordão de Terratrama"] = {
1257464,
},
["Sacola de Reagentes de Runatrama"] = {
1257465,
},
["Cinto de Corda Dourado"] = {
1257466,
},
["Cinto de Corda Espumante"] = {
1257467,
},
["Cinto de Corda de Fogo"] = {
1257468,
},
["Cinto de Corda Preto"] = {
1257469,
},
["Cinto de Corda Áureo"] = {
1257470,
},
["Cinto de Corda Radiante"] = {
1257471,
},
["Botas de Terratrama"] = {
1257472,
},
["Luvas Douradas"] = {
1257473,
},
["Luvas Espumantes"] = {
1257474,
},
["Luvas de Fogo"] = {
1257475,
},
["Luvas Pretas"] = {
1257476,
},
["Luvas Áureas"] = {
1257477,
},
["Sandálias Douradas"] = {
1257479,
},
["Sandálias Espumantes"] = {
1257480,
},
["Sandálias de Fogo"] = {
1257481,
},
["Sandálias Pretas"] = {
1257482,
},
["Sandálias Áureas"] = {
1257483,
},
["Sandálias Radiantes"] = {
1257484,
},
["Dragonas de Terratrama"] = {
1257485,
},
["Colete de Terratrama"] = {
1257486,
},
["Manilhas de Runatrama"] = {
1257487,
},
["Perneiras de Terratrama"] = {
1257488,
},
["Dragonas de Espectrama"] = {
1257489,
},
["Botas de Espectrama"] = {
1257490,
},
["Manilhas de Terratrama"] = {
1257491,
},
["Sacola de Reagentes de Lunatrama"] = {
1257492,
},
["Capuz de Espectrama"] = {
1257493,
},
["Coroa de Terratrama"] = {
1257494,
},
["Sacola de Reagentes sem Fundo"] = {
1257495,
},
["Pegar Amostra de Água"] = {
1258773,
},
["Necromancia"] = {
1258812,
1302108,
},
["Posicionar Explosivos"] = {
1258822,
},
["Infusão de Vento"] = {
1259231,
},
["Antipeçonha Potente"] = {
1259326,
1259341,
},
["Cataplasma Simples"] = {
1259330,
},
["Cataplasma Inteligente"] = {
1259332,
1259343,
},
["Cataplasma Superior"] = {
1259333,
1259344,
},
["Cataplasma Poderoso"] = {
1259334,
1259345,
},
["Torniquete de Lã"] = {
1259335,
},
["Torniquete de Couro"] = {
1259336,
1259348,
},
["Torniquete Cirúrgico"] = {
1259337,
1259349,
},
["Criar Cajado de Draenetista"] = {
1259904,
},
["Dissipar Maldição"] = {
1260031,
},
["Ressuscitar Khan"] = {
1261692,
},
["Jardim de Pedras"] = {
1262975,
1307386,
},
["Banquete do Cuca"] = {
1262978,
1307257,
},
["Estufa"] = {
1262980,
1307248,
},
["Bancada de Coureador"] = {
1262982,
1307397,
},
["Cavalete de Pesca"] = {
1262990,
1307247,
},
["Estudo de Toxina"] = {
1262996,
1307396,
},
["Cabana de Pesca"] = {
1262998,
1307246,
},
["Laboratório de Médico da Peste"] = {
1263001,
1307265,
},
["Fermento"] = {
1263005,
1307242,
},
["Cavalete de Curtimento"] = {
1263031,
1307395,
},
["Roca"] = {
1263032,
1307393,
},
["Robô de Reparos"] = {
1263034,
1307385,
},
["Recuperador Arcano"] = {
1263056,
1307223,
},
["Forno de Ferro"] = {
1263067,
1307226,
},
["Misturador de Semente"] = {
1263070,
1307387,
},
["Fundição Derretida"] = {
1263071,
1307264,
},
["Forja Mestre"] = {
1263073,
1307261,
},
["Laboratório de Alquimia"] = {
1263078,
1307172,
},
["Máquina de Costura"] = {
1263079,
1307391,
},
["Tear"] = {
1263080,
1307255,
},
["Forja Arcana"] = {
1263082,
1307176,
},
["Bancada de Anarquista"] = {
1263083,
1307174,
},
["Flag Tracking Quest"] = {
1293571,
1293576,
1293577,
1293578,
1293857,
1293858,
1293875,
1293876,
1293877,
1293878,
},
["Dissipar Ritual Fracassado"] = {
1263770,
},
["Dissipar Barreira"] = {
1264887,
},
["Isca Chapéu de Pescador"] = {
1265220,
},
["Galochas de Mar Profundo"] = {
1265304,
},
["Poder Antigo"] = {
1318159,
},
["Extinguir Selwyrd"] = {
1265776,
},
["Criar Buquê"] = {
1265886,
},
["Restaurar Página de Diário"] = {
1266339,
},
["Aletas SGR-O"] = {
1266893,
},
["Dinamite SGR-O"] = {
1266905,
1269155,
},
["Bomba de Cobre SGR-O"] = {
1266906,
1269161,
},
["Invólucro Taca-fácil"] = {
1266907,
},
["Bomba de Cobre Taca-fácil XG"] = {
1266908,
1269192,
},
["Revestimento SGR-O Antiderrapante"] = {
1266909,
},
["Bomba de Bronze SGR-O"] = {
1266910,
1269216,
},
["Megadinamite SGR-O"] = {
1266911,
1269264,
},
["Sino SGR-O"] = {
1266912,
},
["Ovelha NR-19"] = {
1266913,
1269265,
},
["Fusível à Prova de Fogo Taca-fácil"] = {
1266914,
},
["Morteiro de Bronze Taca-fácil"] = {
1266915,
1269268,
},
["Granada Taca-fácil"] = {
1266916,
1269270,
},
["Carcaça SGR-O"] = {
1266917,
},
["Bomba SGR-O"] = {
1266918,
1269272,
},
["Manto de Campo de Emergência"] = {
1266919,
},
["Porta-bichos Compacto"] = {
1266920,
1318024,
},
["EZ-Thro Tru-Trigger"] = {
1266921,
},
["Tru-Trigger Frag Bomb"] = {
1266922,
1269278,
},
["Paraquedas SGR-O Descartável"] = {
1266923,
},
["Canivete \"Só-isso?\" Gnômico"] = {
1266924,
},
["Saque-o-rangue"] = {
1266925,
1271485,
},
["Tubo SGR-O"] = {
1266926,
},
["Dinamite Esperto SGR-O"] = {
1266927,
1269282,
},
["Carapaça Taca-fácil"] = {
1266928,
},
["Granada de Tório Taca-fácil"] = {
1266929,
1269330,
},
["Bomba Negra Taca-fácil"] = {
1266930,
1269334,
},
["Bomba de Mana Taca-fácil"] = {
1266931,
1269337,
},
["Transportador de Campo Taca-fácil: Geringontzan"] = {
1266932,
},
["Estripador de Emergência SGR-O: Visteterna"] = {
1266933,
},
["Transportador Dimensional Fácil e SGR-O: Monte Hyjal"] = {
1266934,
},
["Bateria Recarregável Ultrassegura"] = {
1266935,
1270940,
},
["Transportador Dimensional: Monte Hyjal"] = {
1266936,
},
["Galinhaitor Gnômico"] = {
1266937,
},
["Planador Goblínico Ultraleve"] = {
1266938,
},
["Climáquina Gnômica"] = {
1266939,
},
["Furtivex 52"] = {
1266940,
},
["Aceleração Nitrosa SGR-O"] = {
1266941,
},
["Deslocador Magnético Taca-fácil"] = {
1266942,
},
["Teleporte SGR-O"] = {
1266943,
},
["Transportador do Monte Hyjal"] = {
1269339,
},
["Caldo de Hyjal de Ketharas"] = {
1269354,
},
["Guardar Pena"] = {
1269577,
1269580,
},
["Forjar Recibo de Entrega"] = {
1269600,
},
["Metamorfo Astuto"] = {
1270470,
},
["Carregado de Chamas"] = {
1270478,
},
["Pelego Mais Grosso"] = {
1270490,
},
["Afinidade Totêmica"] = {
1270492,
},
["Biscoito de Bicho"] = {
1270632,
},
["Suflê da Muralha Celeste"] = {
1270633,
},
["Belisquete de Pinças"] = {
1270635,
},
["Galinhaitor"] = {
1270941,
},
["(DNT) Linken' Boots of Iron"] = {
1289404,
},
["Planando no Ar"] = {
1271049,
},
["Domar Vuldren"] = {
1271103,
},
["Área de Furtividade"] = {
1271266,
},
["Forjar Escritura do Artífice"] = {
1271421,
},
["Forjar Édito de Profissional"] = {
1271422,
},
["Forjar Édito de Especialista"] = {
1271423,
},
["Ensopado Substancial"] = {
1273312,
},
["Cavalo Descarnado Verde"] = {
1277329,
},
["Cavalo Descarnado Escuro"] = {
1277330,
},
["Cavalo Descarnado Roxo"] = {
1277336,
},
["Plantar Semente"] = {
1277808,
},
["Enterrando"] = {
1277874,
},
["Remover Proteção"] = {
1279523,
},
["Domar Rastejante"] = {
1280003,
},
["Domar Vagaventos"] = {
1280046,
},
["Rede para Caçar Raposas"] = {
1280481,
},
["Evocar Saltalufada Musical"] = {
1281641,
},
["Ferimento Calcinante"] = {
1282482,
},
["Impacto Lufardente"] = {
1282503,
},
["Instalar Carga"] = {
1282576,
},
["Destrancar baú"] = {
1282662,
},
["Servindo Carne"] = {
1282775,
},
["Ritual de Purificação"] = {
1282953,
},
["Capturar Servo do Crepúsculo"] = {
1283133,
},
["Colocar Isca"] = {
1283137,
},
["Fogueira Profissional"] = {
1283400,
1307252,
},
["Evocar Superdiablo"] = {
1283932,
},
["Espalhar Mistura"] = {
1284035,
1284701,
},
["Mod Speed 05"] = {
1284734,
},
["Vagaventos Empíreo Veloz"] = {
1286011,
},
["Vagaventos Régio Veloz"] = {
1286021,
},
["Vagaventos Tempestuoso Veloz"] = {
1286022,
},
["Vagaventos Empíreo"] = {
1286024,
},
["Vagaventos Régio"] = {
1286025,
},
["Vagaventos Tempestuoso"] = {
1286026,
},
["Evocar Filhote de Lobo Nevado"] = {
1286629,
},
["Dispositivo de Posicionamento de Estandarte de Centauro"] = {
1286792,
},
["Pedal em Forma de Casco"] = {
1286796,
1286814,
},
["Implantar Estandarte de Centauro"] = {
1286800,
},
["Coletar Água das Fontes Termais"] = {
1286953,
},
["Jogar Sementes Encantadas"] = {
1287099,
},
["Posicionar Vela"] = {
1287321,
},
["Colocar Fardo de Cervo Sagrado"] = {
1287327,
},
["Poder Roubado"] = {
1287561,
1318002,
},
["Miquinhos Amestrados"] = {
1287571,
},
["Autoridade"] = {
1287704,
1317999,
1318000,
1318001,
},
["Olho da Fera"] = {
1287840,
},
["Bastião da Tirania"] = {
1287842,
},
["Sinalizador de Luar"] = {
1287963,
},
["Placa de Profissões Órquica"] = {
1288237,
},
["Placa de Profissões Enânicas"] = {
1288261,
},
["Adicionar Placa"] = {
1288298,
},
["Assinar Formulário"] = {
1288322,
},
["Resgatar Certificado"] = {
1289195,
1289196,
1289197,
1289198,
1289199,
1289200,
},
["Braçada de Madeira para Emplumar"] = {
1289210,
},
["Lança de Espetar Improvisada"] = {
1289248,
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
["Kit de Desenho da Liga dos Exploradores"] = {
1289422,
},
["Chamado da Moa"] = {
1289490,
},
["Dádiva do Galope"] = {
1289654,
},
["Detonar Poder"] = {
1289714,
},
["Bater em Palitusco"] = {
1289718,
},
["Consertar e Recarregar Pilar"] = {
1289727,
},
["Lâmina Fantasmal"] = {
1289866,
},
["Evocar Filho de By'zaali"] = {
1290131,
},
["Aplicar Bandagem"] = {
1290242,
},
["Ração de Ferro das Ilhas Lançanegra"] = {
1290859,
},
["Ração de Batalha das Ilhas Lançanegra"] = {
1290860,
},
["Ração Enriquecida das Ilhas Lançanegra"] = {
1290861,
},
["Redução de Recarga de Poder Cambiante"] = {
1291059,
},
["Raiva de Enfurecer Aumentada"] = {
1291060,
},
["Duração de Nuvem de Insetos Aumentada"] = {
1291061,
},
["Redução de Recarga de Recomposição Rápida"] = {
1291075,
1306488,
},
["Custo de Onda Curativa Reduzido"] = {
1291076,
},
["Duração de Choque Flamejante Aumentada"] = {
1291077,
},
["Raio Pode Ativar Arma da Voragem"] = {
1291078,
},
["Redução de Recarga de Julgamento Célere"] = {
1291083,
},
["Dano de Julgamento Aumentado"] = {
1291086,
},
["Redução do Custo de Mana de Luz Sagrada"] = {
1291089,
},
["Dano Sigmoide"] = {
1291097,
},
["Analisando Fraquezas"] = {
1291101,
},
["Estabilizado"] = {
1291105,
},
["Fogueira do Especialista"] = {
1291341,
1307237,
},
["Desmanchar Item"] = {
1293242,
},
["Coletar Toxina"] = {
1291549,
},
["Arroto de Fogo"] = {
1291686,
},
["Esporídio Tóxico"] = {
1291698,
},
["-25% de Velocidade de Movimento"] = {
1291748,
},
["Velocidade de Nado 33%"] = {
1291749,
},
["Raiz de Fuga"] = {
1291758,
},
["Balde do Skória"] = {
1291782,
},
["Fatiamento"] = {
1291896,
},
["Com Placas de Ouro"] = {
1291906,
},
["Improved Smelting 01"] = {
1291915,
},
["Bater Carteira e Distração Aprimorados 01"] = {
1291987,
},
["Amaciado"] = {
1292008,
},
["Cajado do Cerro Oeste"] = {
1292011,
},
["Saco de Ossos de Bruxos Cinzentos"] = {
1292052,
},
["Senhor da Bastilha da Presa Negra"] = {
1292121,
},
["Pinha Gosmenta"] = {
1292139,
},
["Stealth Detection 05"] = {
1292149,
},
["Safe Fall 05"] = {
1292150,
},
["Tristevéu"] = {
1292160,
},
["Resist Silence 04"] = {
1292222,
},
["Flagelo dos Worgens"] = {
1292252,
},
["Resist Disorient 07"] = {
1292268,
},
["Preparar Peixe"] = {
1292332,
},
["Sentinela do Cume"] = {
1292497,
},
["Guarida Ancestral"] = {
1292532,
},
["Reduz Duração Mecânica - Lerdeza/Raízes 10"] = {
1292546,
},
["Resist Fear 04"] = {
1292574,
},
["Sorrateiro Noturno"] = {
1292575,
},
["Lockpicking 04"] = {
1292581,
},
["Cobrança de Dívidas"] = {
1292594,
},
["Trespassar Coração"] = {
1292647,
},
["Resist Sleep 05"] = {
1292652,
},
["Casco Farpado"] = {
1292670,
},
["Olho de Murloc Amaldiçoado"] = {
1292674,
},
["Increase Threat All 01"] = {
1292683,
},
["Increase Threat All 02"] = {
1292684,
},
["Spell Damage Reduction 05"] = {
1292692,
},
["Memória da Bruma"] = {
1292804,
},
["Calçotes de Guarda-bosque"] = {
1292920,
},
["Guantes de Guarda-bosque"] = {
1292921,
},
["Ombreiras de Guarda-bosque"] = {
1292923,
},
["Pisoteadores de Guarda-bosque"] = {
1292924,
},
["Kilt de Guarda-bosque"] = {
1292925,
},
["Luvetes de Guarda-bosque"] = {
1292926,
},
["Dragonas de Guarda-bosque"] = {
1292927,
},
["Sandálias de Guarda-bosque"] = {
1292928,
},
["Guarda-pernas de Guarda-bosque"] = {
1292929,
},
["Protetores de Mão de Guarda-bosque"] = {
1292930,
},
["Brafoneiras de Guarda-bosque"] = {
1292931,
},
["Botas de Guarda-bosque"] = {
1292932,
},
["Perneiras de Guarda-bosque"] = {
1292933,
},
["Manoplas de Guarda-bosque"] = {
1292934,
},
["Espaldares de Guarda-bosque"] = {
1292935,
},
["Botinas de Guarda-bosque"] = {
1292936,
},
["Guarda-pernas do Espreitador Selvagem"] = {
1292937,
},
["Manoplas do Espreitador Selvagem"] = {
1292938,
},
["Espaldares do Espreitador Selvagem"] = {
1292939,
},
["Grevas do Espreitador Selvagem"] = {
1292940,
},
["Calças de Manachama"] = {
1292941,
},
["Luvas de Manachama"] = {
1292942,
},
["Dragonas de Manachama"] = {
1292943,
},
["Botas de Manachama"] = {
1292944,
},
["Perneiras da Justiça"] = {
1292945,
},
["Manoplas da Justiça"] = {
1292946,
},
["Espaldares da Justiça"] = {
1292947,
},
["Grevas da Justiça"] = {
1292948,
},
["Coxotes da Justiça"] = {
1292949,
},
["Luvas da Justiça"] = {
1292950,
},
["Palas da Justiça"] = {
1292951,
},
["Botinas da Justiça"] = {
1292952,
},
["Guarda-pernas da Justiça"] = {
1292953,
},
["Protetores de Mão da Justiça"] = {
1292954,
},
["Brafoneiras da Justiça"] = {
1292955,
},
["Escarpes da Justiça"] = {
1292956,
},
["Calças da Convicção"] = {
1292957,
},
["Luvas da Convicção"] = {
1292958,
},
["Dragonas da Convicção"] = {
1292959,
},
["Botinas da Convicção"] = {
1292960,
},
["Perneiras da Convicção"] = {
1292961,
},
["Protetores de Mão da Convicção"] = {
1292962,
},
["Brafoneiras da Convicção"] = {
1292963,
},
["Botas da Convicção"] = {
1292964,
},
["Calças de Costuratroz"] = {
1292965,
},
["Luvas de Costuratroz"] = {
1292966,
},
["Espaldares de Costuratroz"] = {
1292967,
},
["Botas de Costuratroz"] = {
1292968,
},
["Perneiras de Evoca-espírito"] = {
1292969,
},
["Guantes de Evoca-espírito"] = {
1292970,
},
["Espaldares de Evoca-espírito"] = {
1292971,
},
["Botinas de Evoca-espírito"] = {
1292972,
},
["Calças de Evoca-espírito"] = {
1292973,
},
["Manoplas de Evoca-espírito"] = {
1292974,
},
["Palas de Evoca-espírito"] = {
1292975,
},
["Grevas de Evoca-espírito"] = {
1292976,
},
["Perneiras de Coração Demoníaco"] = {
1292977,
},
["Luvas de Coração Demoníaco"] = {
1292978,
},
["Espaldares do Coração Demoníaco"] = {
1292979,
},
["Botas de Coração Demoníaco"] = {
1292980,
},
["Coxotes da Glória"] = {
1292981,
},
["Manoplas da Glória"] = {
1292982,
},
["Omoplatas da Glória"] = {
1292983,
},
["Grevas da Glória"] = {
1292984,
},
["Guarda-pernas da Glória"] = {
1292985,
},
["Protetores de Mão da Glória"] = {
1292986,
},
["Brafoneiras da Glória"] = {
1292987,
},
["Escarpes da Glória"] = {
1292988,
},
["Sabedoria do Arquimago"] = {
1292997,
},
["Com Gasolina"] = {
1293003,
},
["Stealth 05"] = {
1293068,
},
["Furtividade 10"] = {
1293069,
},
["Bateria Extra 9-60"] = {
1293085,
1293088,
},
["Punhal Espinhado"] = {
1293183,
},
["Gancho de Agamaggan"] = {
1293199,
},
["Fetiche Macabro"] = {
1293306,
},
["Isca de Ghansurok"] = {
1293329,
},
["Thorncurse - Add Nature Dam - Weap 02"] = {
1293331,
},
["Durabilidade do Guardião"] = {
1293342,
},
["Purificar Coração"] = {
1293359,
},
["Tortura"] = {
1293433,
},
["Carinho e Disciplina"] = {
1293482,
},
["Matador de Grama"] = {
1293518,
1293568,
},
["Retaliação Escarlate"] = {
1293539,
},
["Reviver Aprimorado"] = {
1293540,
},
["Retardo de Lançamento de Cura Célere Reduzido"] = {
1293542,
},
["Chance de Crítico de Clarão de Luz Aumentada"] = {
1293544,
},
["Frasco da Exatidão Natural"] = {
1293559,
1293740,
1293743,
},
["Frasco da Agressão Natural"] = {
1293560,
1293741,
},
["Frasco da Precisão Natural"] = {
1293561,
1293742,
},
["Frasco da Rapidez Natural"] = {
1293562,
},
["Broquel do Flagelâmbulo"] = {
1293701,
},
["Corta-feitiços"] = {
1293714,
},
["Punhos de Javali"] = {
1293783,
},
["Cutelo Sagrado"] = {
1293787,
},
["Tônico de Purificação dos Pele de Árvore"] = {
1293800,
},
["Vagem Desperta"] = {
1293805,
},
["Sinete da Guardiã da Ferocidade"] = {
1293806,
},
["Sinete da Guardiã da Inteligência"] = {
1293807,
},
["Sinete da Guardiã da Cautela"] = {
1293808,
},
["Sinete da Guardiã da Recuperação"] = {
1293809,
},
["Reduce Mechanic Duration - Snare/Root 07"] = {
1293819,
},
["Soldado de Brinquedo"] = {
1293820,
},
["Flecha Penaveloz"] = {
1293849,
},
["Projétil Tiroveloz"] = {
1293850,
},
["Pêndulo da Perdição"] = {
1293881,
},
["Consumindo Energias Vis"] = {
1293986,
},
["Reavivar"] = {
1294014,
},
["Encantamento de Garra de Lótus - Luvas"] = {
1294054,
},
["Obsidiana Branca"] = {
1294055,
},
["Defensor dos Pele de Árvore"] = {
1294063,
1318514,
},
["Sentinela de Pedra"] = {
1294064,
},
["Aspectos da Perdição"] = {
1294234,
},
["Esquenta-cascos de Centauro"] = {
1294289,
},
["Justiça Farraki"] = {
1294339,
},
["Fúria de Sul'thraze"] = {
1294430,
},
["Incinerador"] = {
1294530,
},
["Último Suspiro de Theka"] = {
1294617,
},
["A Rosa do Deserto"] = {
1294646,
},
["Ativar Autoenergização 88"] = {
1294668,
},
["Increased Hit Chance - Ranged - 01"] = {
1294769,
},
["Reduce Dispel Type Duration - Poison 10"] = {
1294777,
},
["Resist Charm 05"] = {
1294786,
},
["Melhorado"] = {
1294877,
1294909,
1294911,
1294913,
},
["Sabre-da-aurora Listrado"] = {
1294897,
},
["Sabre Gelorror"] = {
1294939,
},
["Ruína da Serpente"] = {
1295039,
},
["Gorja de Min'loth"] = {
1295064,
},
["Coração do Primevo"] = {
1295233,
},
["Botas Encharcadas"] = {
1295267,
},
["Protótipo de Abrecaminhos"] = {
1295270,
},
["Robô Entregador de Visteterna"] = {
1295271,
},
["Pager de Sacerdote-paraquedas"] = {
1295272,
1318317,
},
["Memórias de Batalha"] = {
1295298,
},
["Cavalo de Guerra Descarnado Ocre"] = {
1295387,
},
["Vela de Proteção"] = {
1295608,
},
["Gás do Pântano das Sendas do Rio"] = {
1295639,
},
["Vagaventos Umbero"] = {
1295678,
},
["Vagaventos Umbero Veloz"] = {
1295683,
},
["Tônico de Tessa"] = {
1295688,
},
["Imbuir Chama Inferior"] = {
1295720,
},
["Pedregulho de Bolder'ok"] = {
1295736,
},
["Putrefação"] = {
1295744,
},
["Ensopado Salgado de Frutos do Mar"] = {
1295805,
},
["Palitusco Basicão"] = {
1295834,
},
["[DNT] Test Item Internal Only"] = {
1295904,
},
["Familiar Rato"] = {
1296202,
},
["Imbuir Facafria"] = {
1296225,
},
["Treinamento Encorajado"] = {
1296317,
1296347,
1296348,
1296349,
1296350,
1296351,
1296353,
1296354,
},
["Matalich"] = {
1296564,
},
["Fragrância Irresistível"] = {
1296664,
},
["Flamasneira"] = {
1296730,
},
["Olho da Influência"] = {
1297085,
},
["Proteção de Rabo-de-raposa"] = {
1297109,
},
["Luvas Cospe-peçonha"] = {
1297120,
},
["Cordão Cospe-peçonha"] = {
1297121,
},
["Pisantes Cospe-peçonha"] = {
1297122,
},
["Luvas do Trata-enxames"] = {
1297123,
},
["Cordão do Trata-enxames"] = {
1297124,
},
["Pisantes do Trata-enxames"] = {
1297125,
},
["Garras Pustulentas"] = {
1297126,
},
["Cinturão Pustulento"] = {
1297127,
},
["Botas Pustulentas"] = {
1297128,
},
["Garras do Esmaga-ninhos"] = {
1297129,
},
["Cinturão do Esmaga-ninhos"] = {
1297130,
},
["Botas do Esmaga-ninhos"] = {
1297131,
},
["Espremedores Tripescama"] = {
1297132,
},
["Cinto Tripescama"] = {
1297133,
},
["Botinas Tripescama"] = {
1297134,
},
["Espremedores do Cuidador"] = {
1297135,
},
["Cinto do Cuidador"] = {
1297136,
},
["Botinas do Cuidador"] = {
1297137,
},
["Guantes Dilacerantes"] = {
1297138,
},
["Suporte Dilacerante"] = {
1297139,
},
["Pisoteadores Dilacerantes"] = {
1297140,
},
["Guantes do Senhor da Garra"] = {
1297141,
},
["Suporte do Senhor da Garra"] = {
1297142,
},
["Pisoteadores do Senhor da Garra"] = {
1297143,
},
["Lança Reforjada"] = {
1297357,
},
["Purificação Ritual"] = {
1297370,
},
["Espinheiras"] = {
1297378,
},
["Increased Fist Weapons 01"] = {
1297442,
},
["Bebida do Agente de Campo"] = {
1297448,
},
["Resist Charm 06"] = {
1297455,
},
["Evocar Visgo Suscetível"] = {
1297608,
},
["Poder Reciclado"] = {
1297671,
},
["Uniforme da Camarilha"] = {
1297705,
},
["Turbilhão Propulsor"] = {
1297762,
},
["Consciência Mágica"] = {
1297774,
},
["Pinhespinho"] = {
1297910,
},
["Cremar"] = {
1297921,
},
["Omoplatas Feitas de Pedra"] = {
1298230,
},
["Tufo de Pelo de Raposa"] = {
1298392,
},
["Decepador Gelâmina"] = {
1298413,
},
["Reabastecendo Cabaça de Bebida"] = {
1298445,
},
["Kodo Branco"] = {
1298450,
},
["Cavalo Descarnado Preto"] = {
1298496,
},
["Restaurar Essência"] = {
1298497,
},
["Lâmina de Guerra de Castro das Flechas"] = {
1298500,
},
["Decrease Threat All 01"] = {
1298501,
},
["Reduzir Ameaça Total 2"] = {
1298502,
},
["Reduzir Ameaça Total 4"] = {
1298505,
},
["Convocador de Serviçais de Barov"] = {
1298508,
},
["Livro dos Mortos"] = {
1298517,
},
["Espalhar Mistura Refinada"] = {
1298546,
},
["Fragmento Rúnico Explosivo"] = {
1298707,
},
["Tiro de Chumbinho"] = {
1312745,
},
["Vale Tudo!"] = {
1299095,
},
["Evocar Isquito Amargo"] = {
1299341,
},
["Matador de Demônio"] = {
1299440,
},
["Comedor de Cadáveres"] = {
1299869,
},
["Kilt de Evoca-espírito"] = {
1299914,
},
["Luvas de Evoca-espírito"] = {
1299915,
},
["Dragonas de Evoca-espírito"] = {
1299916,
},
["Botas de Evoca-espírito"] = {
1299917,
},
["Resistir a Sono 3"] = {
1300001,
},
["Queimadura do Gelo"] = {
1300128,
},
["Sem Paciência"] = {
1300141,
},
["Porrete"] = {
1300209,
},
["Força Vital"] = {
1300356,
},
["Guardado"] = {
1300364,
},
["Umbraluna"] = {
1300435,
},
["Queda Segura 8"] = {
1300663,
},
["Navalhaço"] = {
1300680,
},
["Sinalizar para Jurguém"] = {
1300739,
1300740,
},
["Alma Libertadora"] = {
1300744,
},
["Coração da Montanha"] = {
1300752,
},
["Esfera Encantada"] = {
1300754,
},
["Resistir a Sangramento 10"] = {
1300755,
},
["Ignição"] = {
1300781,
},
["Massacre"] = {
1300783,
},
["Graça dos Sete"] = {
1300890,
},
["Resistir a Encantamento 10"] = {
1300925,
},
["Resistir a Medo 8"] = {
1301126,
},
["Increased Hit Chance - Ranged - 03"] = {
1301127,
},
["Casulo Transformador"] = {
1301167,
1316049,
},
["Vinholume de Luaprata Sempiterno"] = {
1301195,
},
["Malha de Anéis da Forja Celeste Neblinosa"] = {
1301421,
},
["Munhequeiras da Forja Celeste Neblinosas"] = {
1301422,
},
["Manoplas da Forja Celeste Neblinosas"] = {
1301423,
},
["Corrente da Forja Celeste Neblinosa"] = {
1301424,
},
["Guarda-pernas da Forja Celeste Neblinosos"] = {
1301425,
},
["Grevas da Forja Celeste Neblinosas"] = {
1301426,
},
["Arnês Tecido com Lufadas Neblinoso"] = {
1301427,
},
["Braçadeiras Tecidas com Lufadas Neblinosas"] = {
1301428,
},
["Luvas Tecidas com Lufadas Neblinosas"] = {
1301429,
},
["Cinto Tecido com Lufadas Neblinoso"] = {
1301430,
},
["Calçotes Tecidos com Lufadas Neblinosos"] = {
1301431,
},
["Botas Tecidas com Lufadas Neblinosas"] = {
1301432,
},
["Gibão Desfiado pelo Vento Neblinoso"] = {
1301433,
},
["Guarda-braços Desfiados pelo Vento Neblinosos"] = {
1301434,
},
["Luvetes Desfiados pelo Vento Neblinosos"] = {
1301435,
},
["Correia Desfiada pelo Vento Neblinosa"] = {
1301436,
},
["Calças Desfiadas pelo Vento Neblinosas"] = {
1301437,
},
["Palmilhas Desfiadas pelo Vento Neblinosas"] = {
1301438,
},
["Colete Costurado a Tempestade Neblinoso"] = {
1301439,
},
["Manilhas Costuradas a Tempestade Neblinosas"] = {
1301440,
},
["Mitenes Costuradas a Tempestade Neblinosas"] = {
1301441,
},
["Cordão Costurado a Tempestade Neblinoso"] = {
1301442,
},
["Perneiras Costuradas a Tempestade Neblinosas"] = {
1301443,
},
["Sapatos Costurados a Tempestade Neblinosos"] = {
1301444,
},
["Malha de Anéis da Forja Celeste Lazúli"] = {
1301445,
},
["Munhequeiras da Forja Celeste Lazúli"] = {
1301446,
},
["Manoplas da Forja Celeste Lazúli"] = {
1301447,
},
["Corrente da Forja Celeste Lazúli"] = {
1301448,
},
["Guarda-pernas da Forja Celeste Lazúli"] = {
1301449,
},
["Grevas da Forja Celeste Lazúli"] = {
1301450,
},
["Arnês Tecido com Lufadas Lazúli"] = {
1301451,
},
["Braçadeiras Tecidas com Lufadas Lazúli"] = {
1301452,
},
["Luvas Tecidas com Lufadas Lazúli"] = {
1301453,
},
["Cinto Tecido com Lufadas Lazúli"] = {
1301454,
},
["Calçotes Tecidos com Lufadas Lazúli"] = {
1301455,
},
["Botas Tecidas com Lufadas Lazúli"] = {
1301456,
},
["Gibão Desfiado pelo Vento Lazúli"] = {
1301457,
},
["Guarda-braços Desfiados pelo Vento Lazúli"] = {
1301458,
},
["Luvetes Desfiados pelo Vento Lazúli"] = {
1301459,
},
["Correia Desfiada pelo Vento Lazúli"] = {
1301460,
},
["Calças Desfiadas pelo Vento Lazúli"] = {
1301461,
},
["Palmilhas Desfiadas pelo Vento Lazúli"] = {
1301462,
},
["Colete Costurado a Tempestade Lazúli"] = {
1301463,
},
["Manilhas Costuradas a Tempestade Lazúli"] = {
1301464,
},
["Mitenes Costuradas a Tempestade Lazúli"] = {
1301465,
},
["Cordão Costurado a Tempestade Lazúli"] = {
1301466,
},
["Perneiras Costuradas a Tempestade Lazúli"] = {
1301468,
},
["Sapatos Costurados a Tempestade Lazúli"] = {
1301469,
},
["Elmo da Forja Celeste Neblinoso"] = {
1301526,
},
["Brafoneiras da Forja Celeste Neblinosas"] = {
1301527,
},
["Capuz Tecido com Lufadas Neblinoso"] = {
1301528,
},
["Espaldares Tecidos com Lufadas Neblinosos"] = {
1301529,
},
["Murça Desfiada pelo Vento Neblinosa"] = {
1301530,
},
["Clâmide Desfiada pelo Vento Neblinosa"] = {
1301531,
},
["Capucho Costurado a Tempestade Neblinoso"] = {
1301532,
},
["Palas Costuradas a Tempestade Neblinosas"] = {
1301533,
},
["Elmo da Forja Celeste Lazúli"] = {
1301534,
},
["Brafoneiras da Forja Celeste Lazúli"] = {
1301535,
},
["Capuz Tecido com Lufadas Lazúli"] = {
1301536,
},
["Espaldares Tecidos com Lufadas Lazúli"] = {
1301537,
},
["Murça Desfiada pelo Vento Lazúli"] = {
1301538,
},
["Clâmides Desfiadas pelo Vento Lazúli"] = {
1301539,
},
["Capucho Costurado a Tempestade Lazúli"] = {
1301540,
},
["Palas Costuradas a Tempestade Lazúli"] = {
1301541,
},
["Pisa-chamas"] = {
1301625,
},
["Kodo de Carga"] = {
1301636,
},
["Emissor de Sinal de Controle de Ceifadora"] = {
1301683,
1302161,
},
["Junco Rosabrava"] = {
1301707,
1318326,
1318327,
},
["Carregamento da Portaria Posicionado"] = {
1301784,
},
["Portando Incensório Incandescente"] = {
1301818,
},
["Empunhando a Chama"] = {
1302112,
},
["Corta-onda"] = {
1302166,
},
["Energia Demoníaca"] = {
1302190,
},
["Manoplas-navalha"] = {
1302193,
},
["Evocar Filhote de Lobo da Pradaria"] = {
1302196,
},
["Destrava-mentes"] = {
1302205,
},
["Imbuir Ataque"] = {
1302217,
},
["Imbuir Ruinaflama"] = {
1302219,
},
["Imbuir Fagulha"] = {
1302227,
},
["Comer"] = {
1302229,
},
["Add Arcane Dam - Weap 02"] = {
1302248,
},
["Vigilante"] = {
1302264,
},
["Quebra-pedra"] = {
1302279,
},
["Imbuir Gelo"] = {
1302283,
},
["Imbuir Faca de Gelo"] = {
1302284,
},
["Familiar Rã"] = {
1302285,
},
["Elemental de Repreensão"] = {
1302301,
},
["Familiar Gato"] = {
1302303,
},
["Imbuir Chama"] = {
1302304,
},
["Imbuir Ruína Gélida"] = {
1302305,
},
["Imbuir Exatidão"] = {
1302306,
},
["Imbuir Aceleração"] = {
1302307,
},
["Imbuir Lâmina de Mana"] = {
1302308,
},
["Crioimpacto Maior"] = {
1302309,
},
["Imbuir Precisão"] = {
1302310,
},
["Imbuir Chama Maior"] = {
1302311,
},
["Imbuir Gelo Maior"] = {
1302312,
},
["Talhar Mente"] = {
1302341,
},
["Fogo Zorothiano"] = {
1302343,
},
["O Podador"] = {
1302344,
},
["Bater Carteira e Distração Aprimorados 2"] = {
1302345,
},
["Resistir a Medo 10"] = {
1302346,
},
["Canalização de Mana"] = {
1302348,
},
["Matador de Arvorosos"] = {
1302354,
},
["Magnetizar"] = {
1302356,
},
["Mágica Proibida"] = {
1302359,
},
["Proteção Eidolon"] = {
1302362,
},
["Dano a Mortos-vivos Aumentado 01"] = {
1302545,
},
["Botas Encadeadas de Cobre Grosseiras"] = {
1302598,
},
["Sacola de Reagentes de Couro Leve"] = {
1302604,
},
["Evocar Ursinho Espectral"] = {
1302650,
},
["Urso Espectral"] = {
1302661,
},
["Espelho de Miragem"] = {
1302833,
},
["Semente de Mistiflora"] = {
1302874,
1317283,
},
["Rações dos Errantes do Deserto"] = {
1302968,
},
["Kodo Lavanda"] = {
1303075,
},
["Kodo de Caravana"] = {
1303215,
},
["Incineração Ritual"] = {
1303304,
},
["Fincar Estandarte de Altaforja"] = {
1303317,
},
["Habilidoso"] = {
1303457,
},
["Incenso Espalhado"] = {
1303509,
},
["Criar Incenso"] = {
1303520,
1310132,
},
["Estandarte Escarlate"] = {
1303543,
},
["Arremessar Pedra de Regresso"] = {
1303869,
},
["Lixo Gnômico"] = {
1303853,
},
["Liberar Poeira de Tumba"] = {
1305116,
},
["Chave do Reino"] = {
1305400,
},
["Grimório Antigo da Pedra Angular"] = {
1305405,
},
["Trapaça"] = {
1305416,
},
["Estilhaço da Escama"] = {
1305424,
},
["Chamado da Matriarca"] = {
1305732,
},
["Andarilho do Bosque"] = {
1306076,
},
["Indumentária: Vestes de Campo do Aventureiro Veterano"] = {
1306128,
},
["Tramaluna"] = {
1306158,
},
["Marca do Viajante"] = {
1306267,
},
["Resistir a Lerdeza/Raízes 15"] = {
1306362,
},
["Restaurar Amuleto de Mathistra"] = {
1306410,
},
["Amuleto de Mathistra"] = {
1306411,
},
["Aumento do Valor de Bloqueio do Escudo Sagrado"] = {
1306433,
},
["Chance de Crít de Onda Curativa Menor"] = {
1306448,
},
["Chance de Lacerar Recarregar Destroçar"] = {
1306483,
},
["Tocha de Luz"] = {
1306520,
},
["Incunábulo Constante"] = {
1306521,
},
["Incunábulo de Infusão"] = {
1306522,
},
["Totem da Urgência"] = {
1306523,
},
["Ídolo de Rapidez"] = {
1306524,
},
["Ídolo dos Gêmeos Ursinos"] = {
1306525,
},
["Cinto de Corda de Velhamata"] = {
1306526,
},
["Colar do Fora da Lei"] = {
1306527,
},
["Calças de Velhamata"] = {
1306528,
},
["Brafoneiras da Eternidade"] = {
1306529,
},
["Munhequeiras Pacatas"] = {
1306530,
},
["Protetores de Mão da Lamentação"] = {
1306531,
},
["Kit de Armadura de Couro Silvestre"] = {
1306532,
1306907,
},
["Lâmina de Pau-ferro"] = {
1306533,
},
["Machado do Defensor da Floresta"] = {
1306534,
},
["Marteloverde"] = {
1306535,
},
["Escudo Perene"] = {
1306536,
},
["Escarpes de Tório Desgastados"] = {
1306537,
},
["Manoplas de Tório Pesadas"] = {
1306538,
},
["Coxotes de Azerótio"] = {
1306539,
},
["Vestes da Devastação das Chamas"] = {
1306540,
},
["Cordão Imbuído de Mana"] = {
1306541,
},
["Botas Incrustadas de Geada"] = {
1306542,
},
["Capa Vil"] = {
1306543,
},
["Manto da Terra e Céu"] = {
1306544,
},
["Bolsa de Almas Sangrevil"] = {
1306545,
},
["Mira de Ultraprecisão SGR-O"] = {
1306546,
1307050,
},
["Rifle de Franco-atirador HiperDeluxe v.XVII"] = {
1306547,
},
["Reduz Duração de Tipo de Dissipação - Doença 15"] = {
1306607,
},
["Chamar Sentinela"] = {
1306608,
},
["Talho da Putrefação"] = {
1306622,
},
["Coletar Neve"] = {
1306628,
},
["Andarilho do Bosque Caído"] = {
1306632,
},
["Eficiência - Mana 1"] = {
1306650,
},
["Brotesporo"] = {
1306672,
},
["Baluarte das Estações Perdidas"] = {
1306676,
},
["Resistir a Medo 5"] = {
1306680,
},
["Acerto da Mão Secundária Aumentado 2"] = {
1306681,
},
["Ruminação"] = {
1306682,
},
["Grande Elmo do Colosso"] = {
1306686,
1306687,
},
["Instruções"] = {
1306693,
1306695,
},
["Granito Vivo"] = {
1306699,
},
["Colocar Ampola"] = {
1306700,
},
["Pingente Guarda Céu"] = {
1306759,
},
["Tiro da Tempestade"] = {
1306765,
},
["Incunábulo do Céu Selvagem"] = {
1306786,
},
["Alterar Chance de Crítico em Alvo Abaixo de 6% de Vida"] = {
1306900,
},
["Presa do Desolado"] = {
1306905,
},
["Marchaneves"] = {
1306908,
},
["Yjn'raathma, a Espada do Vento Interrompido"] = {
1306933,
},
["Olho do Velho Espreitreva"] = {
1307014,
},
["Elo dos Ecos Persistentes"] = {
1307199,
},
["Totem do Bosque Baixo"] = {
1307208,
},
["Rasgo na Alma"] = {
1307315,
},
["Máscara do Vozalma"] = {
1307334,
},
["Ídolo da Corte Selvagem"] = {
1307400,
},
["Pedra de Goaz"] = {
1307423,
1308528,
},
["Raiz de Espinheiro"] = {
1307508,
},
["Estrela Fulgurante"] = {
1307509,
},
["Vontade do Tece-raízes"] = {
1307519,
},
["Rasga-céus"] = {
1307696,
},
["Plastrão do Fardo"] = {
1307760,
},
["Casca da Escama"] = {
1307792,
},
["Luz na Escuridão"] = {
1307940,
},
["Bater Carteira e Distração Aprimorados 3"] = {
1307943,
},
["Perneiras de Sabre-da-noite"] = {
1308020,
},
["Espreita-floresta"] = {
1308022,
},
["Floralvor"] = {
1308023,
},
["Semente da Eternidade"] = {
1308118,
},
["Prisma da Dualidade"] = {
1308128,
},
["Banda Extravagante"] = {
1308178,
},
["Cinturão de Engenhocas"] = {
1308179,
},
["Cordão Tilintante"] = {
1308180,
},
["Correia Serrilhada"] = {
1308182,
},
["Óculos Molengas"] = {
1308183,
},
["Óculos Tortos"] = {
1308184,
},
["Óculos de Botão Travado"] = {
1308185,
},
["Óculos Amassados"] = {
1308186,
},
["Carne de Patapodre Maligno"] = {
1308246,
},
["Graça de Cenarius"] = {
1308250,
},
["Evocar Esquilo Umbréolo"] = {
1308283,
},
["Correneves"] = {
1308351,
1308352,
},
["Criar Tomo de Dalaran"] = {
1308377,
},
["Frio Implacável"] = {
1308511,
1308516,
},
["Orientação do Ursoc"] = {
1308520,
},
["Sabedoria de Ursol"] = {
1308531,
},
["Brafoneiras dos Cumes Estilhaçados"] = {
1308764,
},
["Guarda-tálus"] = {
1308769,
1308770,
},
["Botas de Águas Paradas"] = {
1308816,
},
["Excalibruxa"] = {
1308843,
},
["Evocar Bezorra A. Trevida"] = {
1308870,
},
["Purificação Trancapeçonha"] = {
1308911,
},
["Vigília Materna"] = {
1308917,
},
["Totem dos Anciãos"] = {
1308939,
},
["Espeto Buriza-Do"] = {
1309005,
},
["Ídolo da Atração Primitiva"] = {
1309062,
},
["Mordida da Fissura"] = {
1309191,
},
["Garraltiva Cerúlea"] = {
1309208,
},
["Resistir a Lerdeza/Raízes 10"] = {
1309230,
},
["Culotes da Chama Crescente"] = {
1309241,
},
["Tigre-de-sabre Guardião de Montaria Preto"] = {
1309268,
},
["Tigre-de-sabre Guardião de Montaria Marrom"] = {
1309270,
},
["Tigre-de-sabre Guardião de Montaria Cinza"] = {
1309271,
},
["Tigre-de-sabre Guardião de Montaria Branco"] = {
1309272,
},
["!edadicoleV"] = {
1309283,
},
["Avatar da Vingança"] = {
1309318,
},
["Presa Esquerda de Umbrinoth"] = {
1309320,
},
["Presa Direita de Umbrinoth"] = {
1309322,
},
["Demossauro de Montaria Preto"] = {
1309346,
},
["Demossauro de Montaria Azul"] = {
1309347,
},
["Demossauro de Montaria Verde"] = {
1309348,
},
["Demossauro de Montaria Roxo"] = {
1309349,
},
["Demossauro de Montaria Branco"] = {
1309350,
},
["Armas dos Renegados"] = {
1309369,
},
["Alce Druídico de Montaria Preto"] = {
1309377,
},
["Alce Druídico de Montaria Branco"] = {
1309379,
},
["Alce Druídico de Montaria Verde"] = {
1309380,
},
["Alce Druídico de Montaria Cinza"] = {
1309381,
},
["Companheiro Leal do Aventureiro Veterano"] = {
1309405,
},
["Tocha do Vigia Noturno"] = {
1309410,
},
["Evocar Pachimari"] = {
1309420,
},
["Cólera da Terra"] = {
1309422,
},
["Pintinho Vagaventos"] = {
1309423,
},
["Evocar Mascote Pelurso Preto"] = {
1309436,
},
["Evocar Mascote Pelurso Marrom"] = {
1309437,
},
["Evocar Mascote Pelurso Cinza"] = {
1309438,
},
["Evocar Mascote Pelurso Castanho"] = {
1309439,
},
["Evocar Mascote Pelurso Branco"] = {
1309440,
},
["Garras da Tempestade"] = {
1309442,
},
["Evocar Mascote Arvoroso Roxo"] = {
1309501,
},
["Evocar Mascote Arvoroso Vermelho"] = {
1309503,
},
["Evocar Mascote Arvoroso Azul"] = {
1309504,
},
["Evocar Mascote Arvoroso Cinza"] = {
1309505,
},
["Evocar Mascote Arvoroso Laranja"] = {
1309506,
},
["Evocar Mascote Arvoroso Amarelo"] = {
1309507,
},
["Garra do Arauto das Marés"] = {
1309539,
},
["Evocar Barata Pestilenta"] = {
1309545,
},
["Evocar Barata da Cidade Baixa"] = {
1309546,
},
["Evocar Jiboia da Selva"] = {
1309547,
},
["Espadão das Duas Luas"] = {
1309550,
},
["Cascoflama Escaldante"] = {
1309551,
},
["Nascente Eólica Shen'dorei"] = {
1309618,
},
["Talismã Rompechamas"] = {
1315878,
},
["Algibeira de Poções"] = {
1309685,
},
["Evocar Esquilo-terrestre Marrom"] = {
1309730,
},
["Evocar Esquilo-terrestre Vermelho"] = {
1309736,
},
["Evocar Coelho Castanho"] = {
1309752,
},
["Confundir Fera"] = {
1309788,
},
["Velocidade Krol'Dok"] = {
1310015,
},
["Espalhar Incenso"] = {
1310133,
},
["Lâmina de Fio-afiado Solta"] = {
1310168,
},
["Conjurar Rifle"] = {
1310181,
},
["Enchendo Tubo"] = {
1310594,
},
["Mortalha de Hibérnia"] = {
1310655,
},
["Soro Sibilante"] = {
1310681,
},
["Velocidade em Hyjal"] = {
1311895,
},
["Estouro da Forja"] = {
1312176,
},
["Pedra de Regresso Esfacelada"] = {
1312670,
},
["Poção de Cura Recuperada"] = {
1312698,
},
["Poção de Mana Recuperada"] = {
1312702,
},
["Pão Restaurador"] = {
1312719,
},
["Evocar Crocolisco Bebê"] = {
1312880,
},
["Derreter Chave"] = {
1313374,
},
["Casco Ardente"] = {
1314040,
},
["Evocar Filhote de Condor"] = {
1314120,
},
["Chama Renovadora"] = {
1314412,
},
["Selo do Quebra-dedos"] = {
1314784,
},
["Aguilhão Venenoso"] = {
1314888,
},
["Bornal de Petiscos de Zarla"] = {
1315190,
1318104,
},
["Criar Pedra de Regresso Escarlate"] = {
1315213,
},
["Atualizar Interações"] = {
1315226,
},
["Evocar Filhote de Moa"] = {
1315267,
},
["Toque da Lua"] = {
1315339,
},
["Evocar Minfernal"] = {
1315451,
},
["Enfeitiçar"] = {
1315557,
},
["Grito do Uivador"] = {
1330916,
},
["Nariz de Focinho-de-pá da Sorte"] = {
1315844,
},
["Osso de Beemote"] = {
1315849,
},
["Runa da Perfeição"] = {
1315969,
1315971,
1317443,
1317444,
},
["Esmagado"] = {
1315972,
},
["Runa do Dever"] = {
1315989,
1315990,
1317441,
1317442,
},
["Selo do Saqueador"] = {
1316051,
1316052,
},
["Selo Enriquecido"] = {
1316053,
1316054,
1318131,
1318132,
},
["Selo de Vodu dos Lançanegra"] = {
1316055,
1316056,
1318124,
1318125,
},
["Selo da Sorte do Voluntário"] = {
1316057,
1316058,
1318102,
1318103,
},
["Aumento de Duração de Contrição"] = {
1316101,
},
["Tornozelo Cortado"] = {
1316346,
},
["Evocar Minimula"] = {
1316778,
},
["Evocar Lobo"] = {
1316847,
},
["Santa Granada de Mão"] = {
1317268,
},
["Abençoar Granada"] = {
1317269,
},
["Granada Não Santificada"] = {
1317270,
},
["Transmutar: Legionita"] = {
1317279,
},
["Mestre da Arena"] = {
1317285,
},
["Golpe Forjante"] = {
1317432,
},
["Minerador Coberto de Gosma"] = {
1317446,
},
["Velocidade no Pântano"] = {
1317486,
},
["Acender Lâmpada"] = {
1317605,
},
["Bússola de Smotts"] = {
1317740,
},
["Algibeira de Bombas de Cobre"] = {
1317958,
},
["Algibeira de Bombas de Bronze"] = {
1317959,
},
["Algibeira de Bombas de Ferro"] = {
1317960,
},
["Algibeira de Bombas de Ferro Negro"] = {
1317961,
},
["Martelo de Ferreiro Rachado"] = {
1317962,
},
["Martelo de Ferreiro de Mithril"] = {
1317963,
},
["Martelo de Ferreiro de Arcanita"] = {
1317964,
},
["Poder roubado"] = {
1318003,
1318004,
},
["Algibeira de Bombas Pequena"] = {
1318034,
},
["Algibeira de Bombas"] = {
1318062,
},
["Algibeira de Bombas Grande"] = {
1318069,
},
["Bombas Imensas"] = {
1318123,
},
["Selo do Saqueador Implacável"] = {
1318129,
1318130,
},
["Concutido"] = {
1318163,
},
["Crânio Rachado"] = {
1318178,
},
["Grande Mestre da Arena"] = {
1318318,
},
["Broche de Pau-rúnico Aromático"] = {
1318323,
},
["Aro dos Ecos Persistentes"] = {
1318328,
},
["Selo Real de Eldre'thalas"] = {
1318476,
},
["Selo Real de Eldre'Thalas"] = {
1318477,
1318478,
1318479,
1318480,
},
["Emblema Dracônico Infuso"] = {
1318931,
},
["Magnetita de Contra-ataque"] = {
1318938,
},
["Amplitude do Mão Negra"] = {
1318944,
1318945,
},
["Crítico Aumentado 1 - Corpo a Corpo e Longo Alcance"] = {
1318954,
},
["Crítico Aumentado 1 - Feitiço"] = {
1318956,
},
["Pá do Roubacovas"] = {
1319047,
},
["Salva de Foguetes Roxos"] = {
1319160,
},
["Salva de Foguetes Brancos"] = {
1319161,
},
["Salva de Foguetes Amarelos"] = {
1319162,
},
["Grande Salva de Foguetes Roxos"] = {
1319163,
},
["Grande Salva de Foguetes Brancos"] = {
1319164,
},
["Grande Salva de Foguetes Amarelos"] = {
1319165,
},
["Evocar Mechanegra"] = {
1319256,
},
["Peixe-armadura de Placas"] = {
1319313,
},
["Motivado"] = {
1319421,
},
["Velocidade em Krol'Dok"] = {
1319423,
1319426,
1319427,
},
["Presente Festivo Misterioso"] = {
1319453,
},
["Coração Florescente"] = {
1320093,
},
["Desdentar"] = {
1320269,
},
["Colar de Chifre Preto"] = {
1320330,
},
["Ventos do Deserto"] = {
1320579,
},
["Liberar Enxame"] = {
1320658,
},
["Evocar Cria de Larvator"] = {
1320758,
},
["Consertar a Lança dos Atal'ai"] = {
1320864,
},
["Jogar Coração de Cristal"] = {
1320898,
},
["Moeda de Prata Brilhante"] = {
1321320,
},
["Forjaflama Sagrada"] = {
1322218,
},
["Picador de Cadáveres"] = {
1322303,
},
["Cajado Mexedor do Cuca"] = {
1322312,
},
["Oba"] = {
1322587,
},
["Almoço do Kyle"] = {
1323075,
},
["Kill Credit"] = {
1325859,
},
["Resistir ao Medo 02"] = {
1324578,
},
["Robô de Conserto Portátil"] = {
1324661,
},
["Barreira Desenterrada"] = {
1324686,
},
["Desencantador"] = {
1324981,
},
["Vasculhar Solo"] = {
1325180,
},
["Luvas do Poder Sagrado"] = {
1330855,
},
["Forma Ascendente"] = {
1325535,
},
["Saco de Chamas"] = {
1326475,
},
["Elixir de Intelecto Infinito"] = {
1327736,
},
["Elixir de Poder Infinito"] = {
1327737,
},
["Elixir de Cura Infinita"] = {
1327738,
},
["Elixir de Rapidez Infinita"] = {
1327751,
},
["Elixir de Oportunidade Infinita"] = {
1327753,
},
["Pergaminho de Fortitude Infinita"] = {
1327754,
},
["Elixir de Mana Infinito"] = {
1328032,
},
["Elixir de Crescimento Infinito"] = {
1328118,
},
["Pergaminho de Velocidade Infinita"] = {
1328119,
},
["Elixir de Experiência Infinita"] = {
1328127,
},
["Jogar Pó Violeta"] = {
1328348,
},
["Encantamento de Velocidade - Botas"] = {
1328948,
},
["Camper's Lure"] = {
1331725,
},
["Evocar Fogo-fátuo Shen'dorei"] = {
1313392,
},
["Arcano da Vinculação"] = {
1314331,
},
["Colocar Punho Antigo"] = {
1314774,
},
["Espírito Shen'dorei"] = {
1321504,
},
["Alcateia de Lobos Espectrais"] = {
1321233,
},
["Indumentária: Armadura do Mestre de Espadas Dourado"] = {
1323998,
},
["Mindinho"] = {
1297823,
},
["Anciente Florescente"] = {
142880,
},
["Indumentária: Vestuário de Pescador de Água Parada"] = {
1236676,
},
["Barraca do Aventureiro"] = {
1325145,
},
["Tartaruga Marinha Verdejante"] = {
1321200,
},
["Guelr'el"] = {
464808,
},
["Disfarce de Fuzileiro de Theramore"] = {
1284543,
},
["Combinar Insígnias"] = {
1306734,
},
["Operativo de Alcaz"] = {
1306800,
},
["Pedrada Maior na Cara"] = {
1306816,
},
["Pedrada na Cara"] = {
1309967,
},
["Eletrochoques Aterrados"] = {
1311505,
},
["Buraco de Minhoca"] = {
1324635,
},
["Evocar Lazurquinho"] = {
1318286,
},
["Galo Carmesim"] = {
1321221,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
