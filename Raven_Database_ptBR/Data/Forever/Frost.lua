local _, database = ...
if database.expansion ~= "Forever" or database.spellDataLoaded then return end

local spells = {
["Nevasca"] = {
1271375,
8364,
8427,
10185,
10186,
10187,
15783,
19099,
20680,
21096,
21367,
25019,
26607,
27618,
30093,
1213279,
1220862,
1279949,
1279976,
1279977,
1279978,
1279979,
1279980,
1271394,
1291167,
1291168,
},
["Healing Touch (TEST)"] = {
49,
},
["Correntes de Gelo"] = {
22744,
22745,
},
["Seta de Gelo"] = {
1283410,
8406,
8407,
8408,
9672,
10179,
10180,
10181,
11538,
12675,
13322,
15043,
15497,
15530,
16249,
16799,
17503,
20297,
20792,
20806,
20819,
20822,
21369,
23102,
23412,
24942,
28478,
28479,
350025,
406680,
420526,
1213276,
1220854,
1244970,
1248148,
1303226,
1283420,
1300715,
1310353,
},
["Cone de Frio"] = {
120,
8492,
10159,
10160,
10161,
12557,
12611,
15244,
20828,
22746,
30095,
},
["Nova Congelante"] = {
1300716,
9915,
10230,
11831,
12674,
12748,
14907,
15063,
15531,
15532,
22645,
29849,
30094,
1220855,
1289447,
1301016,
1310354,
},
["Armadura Gélida"] = {
168,
1283419,
12544,
12556,
15784,
18100,
},
["Evocar Esqueleto"] = {
261,
},
["Armadura de Gelo"] = {
10219,
10220,
},
["Resistência ao Fogo"] = {
8185,
10534,
10535,
},
["Evocar Programador Furioso"] = {
897,
},
["Armadilha Congelante"] = {
1499,
3355,
14308,
14309,
14310,
14311,
27753,
1288849,
1288852,
1294351,
1294353,
1294444,
1324500,
1324501,
1324502,
},
["Congelamento"] = {
5276,
16350,
18763,
18798,
27868,
438720,
439939,
},
["Freeze III Efeito Secundário"] = {
2647,
},
["Sopro Gélido"] = {
3129,
3131,
16094,
16099,
16340,
21099,
22479,
28524,
29318,
31688,
425895,
1266641,
1327657,
},
["Garra de Gelo"] = {
3130,
},
["Sopro Congelante"] = {
3132,
1314794,
},
["Rugido Glacial"] = {
3143,
},
["Garra Gelada"] = {
3145,
},
["Resistência ao Gelo"] = {
4080,
27534,
28766,
1215510,
},
["Toque Congelante de Trelane"] = {
4320,
},
["Trigger Test (PT)"] = {
5103,
},
["Cárcere de Gelo"] = {
5249,
22856,
},
["ImmuneSleep (JEFFTEST)"] = {
5306,
},
["Totem de Torrente Curativa"] = {
5394,
6375,
6377,
10462,
10463,
},
["Quebrar das Ondas"] = {
5403,
},
["Totem de Fonte de Mana"] = {
5675,
},
["Totem Fonte de Mana"] = {
10495,
10496,
10497,
},
["Gelado"] = {
6136,
7321,
12484,
15850,
18101,
20005,
1296223,
1307019,
1323731,
},
["Proteção contra Gelo"] = {
6143,
8461,
8462,
10177,
15044,
412202,
412205,
412207,
412209,
412210,
},
["Silêncio"] = {
1224125,
},
["Calafrio Pútrido"] = {
6873,
},
["Seta de Gelo Fraca"] = {
6949,
},
["Disparo Gélido"] = {
6984,
6985,
12551,
18802,
},
["Proteção Gélida"] = {
7236,
7237,
7238,
7240,
},
["Bolha d'Água"] = {
7383,
465196,
},
["GGOODMANTEST"] = {
7585,
},
["Arma da Marca Gélida"] = {
8033,
8038,
10456,
16355,
16356,
461633,
},
["Ataque de Marca Gélida"] = {
8034,
8037,
10458,
16352,
16353,
},
["Choque Gélido"] = {
8056,
8058,
10472,
10473,
12548,
15089,
15499,
19133,
21030,
21401,
22582,
23115,
1248001,
},
["Totem de Resistência ao Fogo"] = {
8184,
10537,
10538,
},
["Água Pura"] = {
8384,
},
["Salva de Setas de Gelo"] = {
8398,
12737,
22643,
1220853,
1266642,
1289448,
},
["Bênção das Profundezas Negras"] = {
8733,
},
["Congelamento Cerebral"] = {
9178,
400731,
},
["Aumentar Dano de Gelo 16"] = {
9304,
},
["Aumentar Dano de Gelo 17"] = {
9305,
},
["Aumentar Dano de Gelo 19"] = {
9306,
},
["Aumentar Dano de Gelo 20"] = {
9307,
},
["Aumentar Dano de Gelo 21"] = {
9308,
},
["Obstrução Congelante"] = {
10017,
},
["Nova de Queijo"] = {
10018,
},
["Casca Química"] = {
10253,
},
["Tempestade de Granizo"] = {
10734,
10737,
},
["Reverter para Mecano-gelâmbulo Passivo"] = {
10830,
},
["Vulnerável ao Gelo"] = {
10868,
},
["Gêiser"] = {
10987,
},
["Queimadura de Frio"] = {
11071,
12494,
},
["Sincelo"] = {
11131,
},
["Gelo Perfurante"] = {
11151,
},
["Canalização Glacial"] = {
11160,
},
["Calafrio do Inverno"] = {
12579,
},
["Estilhaços de Gelo"] = {
11207,
},
["Impacto de Gelo"] = {
11264,
15876,
15878,
467369,
467370,
467832,
},
["Barreira de Gelo"] = {
11426,
13031,
13032,
13033,
1213278,
},
["Totalmente Gélido"] = {
11836,
},
["Bloco de Gelo"] = {
11958,
27619,
},
["Toque Congelante"] = {
12529,
12531,
18146,
},
["Jato d'Água"] = {
13586,
21790,
},
["Armadilha Gélida"] = {
13809,
13810,
},
["Aumentar Dano de Gelo 29"] = {
13831,
},
["Impacto Gélido"] = {
14105,
18085,
29879,
1326053,
1326054,
1326055,
},
["OLDFrost Trap Effect"] = {
14207,
},
["Vento Gélido"] = {
15849,
},
["Cristalizar"] = {
1286050,
1290043,
1290044,
1293889,
1315286,
},
["Totem de Vagalhão de Mana"] = {
16190,
17354,
17359,
1325256,
},
["Congelamento Instantâneo"] = {
16803,
},
["Tumba de Gelo"] = {
16869,
},
["Garra Congelante"] = {
17010,
17011,
},
["Aumentar Dano de Gelo 23"] = {
17889,
},
["Aumentar Dano de Gelo 24"] = {
17890,
},
["Aumentar Dano de Gelo 26"] = {
17891,
},
["Aumentar Dano de Gelo 27"] = {
17892,
},
["Aumentar Dano de Gelo 30"] = {
17893,
},
["Aumentar Dano de Gelo 31"] = {
17894,
},
["Aumentar Dano de Gelo 33"] = {
17895,
},
["Aumentar Dano de Gelo 34"] = {
17896,
},
["Aumentar Dano de Gelo 36"] = {
17897,
},
["Aumentar Dano de Gelo 37"] = {
17898,
},
["Aumentar Dano de Gelo 39"] = {
17899,
},
["Aumentar Dano de Gelo 40"] = {
17900,
},
["Aumentar Dano de Gelo 41"] = {
17901,
},
["Aumentar Dano de Gelo 43"] = {
17902,
},
["Aumentar Dano de Gelo 44"] = {
17903,
},
["Aumentar Dano de Gelo 46"] = {
17905,
},
["Aumentar Dano de Gelo 47"] = {
17906,
},
["Aumentar Dano de Gelo 49"] = {
17907,
},
["Aumentar Dano de Gelo 50"] = {
17908,
},
["Aumentar Dano de Gelo 51"] = {
17909,
},
["Aumentar Dano de Gelo 53"] = {
17910,
},
["Aumentar Dano de Gelo 54"] = {
17911,
},
["Reduzir Custo de Mana - Gelo"] = {
17914,
},
["Nova Gélida"] = {
18099,
},
["Evocar Totem de Gelo"] = {
18975,
},
["Gélido"] = {
18977,
},
["Totem de Gelo"] = {
18978,
},
["Custo Reduzido de Julgamento"] = {
20376,
},
["Tempestade de Mana"] = {
21097,
464629,
464630,
1327984,
1327987,
},
["Calafrio"] = {
21098,
28534,
28547,
1219357,
1308651,
1327989,
},
["Poder do Inverno"] = {
21930,
},
["Poder da Linhagem: Azul"] = {
22290,
22559,
},
["Seta Gelada"] = {
22357,
28522,
28526,
31800,
},
["Contracorrente"] = {
22419,
},
["Submersão"] = {
22420,
},
["Água"] = {
22422,
},
["Nova de Gelo"] = {
22519,
},
["Hidrojato"] = {
22715,
22716,
},
["Suplício da Linhagem: Azul"] = {
23153,
23393,
},
["Marca de Gelo"] = {
23182,
23183,
23184,
},
["Aura de Gelo"] = {
23185,
23186,
},
["Queimadura de Gelo"] = {
23187,
23189,
},
["Totem Corrompido de Torrente Curativa"] = {
23422,
},
["Energia Gélida"] = {
24405,
},
["Aumentar Dano de Gelo 132"] = {
24666,
},
["Aumentar Dano de Gelo 72"] = {
24667,
26727,
},
["Medo de Noturnália"] = {
25022,
25023,
},
["Aura de Natureza"] = {
25043,
},
["Tumba Gélida"] = {
367672,
467367,
467368,
},
["Congelamento de Viscidus"] = {
25937,
1215737,
},
["Solidão do Enigma"] = {
26132,
},
["Aumentar Dano de Gelo 56"] = {
26716,
},
["Aumentar Dano de Gelo 57"] = {
26717,
},
["Aumentar Dano de Gelo 59"] = {
26718,
},
["Aumentar Dano de Gelo 60"] = {
26719,
},
["Aumentar Dano de Gelo 61"] = {
26720,
},
["Aumentar Dano de Gelo 63"] = {
26721,
},
["Aumentar Dano de Gelo 64"] = {
26722,
},
["Aumentar Dano de Gelo 66"] = {
26723,
},
["Aumentar Dano de Gelo 67"] = {
26724,
},
["Aumentar Dano de Gelo 69"] = {
26725,
},
["Aumentar Dano de Gelo 70"] = {
26726,
},
["Desaparecimento do Bloco de Gelo"] = {
28523,
30132,
},
["Aura Gélida"] = {
28531,
348191,
1284376,
1284377,
},
["Evocar Bloco de Gelo"] = {
28535,
},
["Evocar Nevasca"] = {
28560,
28561,
1219351,
1219352,
1235263,
},
["Copy of Frostbolt"] = {
29163,
},
["Flecha Gélida"] = {
29502,
407819,
},
["Feitiço de Gelo de Debug"] = {
29607,
},
["Você é um Zumbi!"] = {
43869,
},
["Morte do Zumbi"] = {
61454,
},
["Chamado dos Elementos"] = {
66842,
},
["Chamado dos Antepassados"] = {
66843,
},
["Chamado dos Espíritos"] = {
66844,
},
["Sopro Lazúli"] = {
366996,
366999,
367002,
367006,
},
["Gelo"] = {
1315396,
},
["Seta Lazúli"] = {
367729,
367735,
367739,
},
["Calafrio Sinistro"] = {
367740,
},
["Congelamento Total"] = {
367741,
438721,
},
["Frost Tomb"] = {
369534,
},
["Lança de Gelo"] = {
400640,
1240044,
1240045,
1240046,
1240047,
1312002,
},
["Dedos Glaciais"] = {
400647,
400669,
400670,
},
["Bola de Fogo!"] = {
400730,
},
["Seta de Fogofrio"] = {
401502,
1237312,
1237313,
},
["Engano Criomântico"] = {
401956,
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
["Golpe Aqua"] = {
403993,
404275,
},
["Seta de Gelo Maior"] = {
404316,
413698,
},
["Feixe de Bolhas"] = {
404373,
405998,
405999,
413664,
413671,
1234675,
},
["Chuva Torrencial"] = {
405953,
},
["Bolhas da Contracorrente"] = {
405688,
},
["Carapaça Aqua"] = {
407014,
},
["Bolha Instável"] = {
406985,
407010,
},
["Flecha Congelante"] = {
407546,
407548,
407551,
407553,
407568,
1288845,
1288847,
1288850,
},
["Imunidade a Flecha Congelante"] = {
407812,
},
["Engano Criomântico (Absorção de Fogo)"] = {
408916,
},
["Estouro das Marés"] = {
411253,
411280,
},
["Seta d'Água"] = {
412437,
1290978,
469371,
},
["Seta de Gelo Mágico"] = {
412532,
},
["Veias Gélidas"] = {
425121,
429125,
},
["Preservação Cronostática"] = {
436516,
436517,
443369,
},
["Bloco de Gelo Polido"] = {
425235,
},
["Apetite por Sangue"] = {
426969,
},
["Poço Purificante"] = {
427750,
},
["Congelamento Profundo"] = {
428739,
428917,
428920,
},
["Seta Incendiária"] = {
428878,
},
["Aguilhão Mental"] = {
431655,
},
["Estouro Torrencial"] = {
433254,
},
["Tempestade à Vista"] = {
433354,
433559,
},
["Resfriamento"] = {
435204,
},
["Desmantelar"] = {
435467,
},
["Protocolo de Defesa: Tchau"] = {
436534,
},
["Pancada Super-resfriada"] = {
438719,
439158,
439159,
},
["Descarga de Refrigerante"] = {
438723,
},
["Estilhaços Congelados"] = {
438724,
439336,
},
["Desmanchar"] = {
442206,
},
["Orbe Congelado"] = {
440802,
440804,
440809,
440813,
460651,
},
["Disparo Triplo"] = {
448573,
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
["Tolo"] = {
456401,
},
["Geladura"] = {
457534,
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
["Domínio do Duque"] = {
461113,
},
["Totalmente Congelado"] = {
464650,
464658,
},
["Julgamento Célere"] = {
467530,
},
["Salva de Gelo"] = {
469056,
},
["Resfriando"] = {
469869,
},
["Cobrir com Gelo"] = {
1218345,
},
["Colisão Glacial"] = {
1219733,
},
["Impacto Uivante"] = {
1310514,
},
["Campo Congelante"] = {
1220882,
1220885,
},
["Estouro Congelante"] = {
1220886,
},
["Granizo"] = {
1232770,
},
["Rugido Estrondoso"] = {
1245154,
},
["Gelito"] = {
1252110,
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
["Cristal de Canalização"] = {
1285982,
},
["Calafrio Penetrante"] = {
1289375,
1294488,
1294498,
},
["Crystallize Trigger"] = {
1290045,
},
["Revitalization Trigger"] = {
1290046,
},
["Golpe da Hidra"] = {
1292739,
},
["Lâmina Congelante"] = {
1294273,
},
["Armamentos Gélidos"] = {
1294274,
},
["Sabre Gelorror"] = {
1294940,
},
["Decepador Gelâmina"] = {
1298414,
},
["Lâmina de Guerra de Castro das Flechas"] = {
1298499,
},
["Garra Afogadora"] = {
1306224,
1306225,
},
["Congelado"] = {
1306620,
},
["DpT Passivo"] = {
1315859,
},
["Modificar Chance de Acerto de Feitiço da Criatura"] = {
1319206,
},
["Modificar Aceleração da Criatura"] = {
1319446,
},
["Poder Frígido"] = {
1326891,
},
["Evocar Ajudante Aquoso"] = {
1267192,
},
["Salva da Seta d'Água"] = {
1282860,
},
["Dilúvio"] = {
1283239,
},
["Encharcamento"] = {
1283250,
},
["Congelar Água"] = {
1290980,
1290983,
},
["Burrice Arcana"] = {
1301017,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
