local _, database = ...
if database.expansion ~= "Forever" or database.spellDataLoaded then return end

local spells = {
["Palavra de Poder: Escudo"] = {
10898,
10899,
10900,
10901,
11647,
11835,
11974,
17139,
20697,
22187,
27607,
437930,
1226566,
1236154,
},
["Atordoar"] = {
20170,
429147,
},
["Vindicação"] = {
67,
440667,
440668,
},
["Bola de Fogo"] = {
1232762,
},
["Renovar"] = {
8362,
10927,
10928,
10929,
11640,
22168,
23895,
25058,
27606,
425268,
425269,
425270,
425271,
425272,
425273,
425274,
425275,
425276,
425277,
438341,
450658,
1232734,
1236151,
1289450,
},
["New Magic Missile (Test)"] = {
142,
},
["Escudo de Raios"] = {
28820,
},
["Chamas Íntegras Ativadas"] = {
461,
},
["Aura de Devoção"] = {
465,
643,
1032,
1876,
8258,
10290,
10291,
10292,
10293,
1233344,
},
["Proteção Divina"] = {
13007,
27779,
458312,
458371,
1213300,
},
["Dissipar Magia"] = {
15090,
17201,
23859,
27609,
364812,
1236156,
1270782,
1270784,
},
["Curar Doença"] = {
28133,
1231335,
},
["Redenção"] = {
10322,
10324,
20772,
20773,
},
["Punição"] = {
585,
10933,
10934,
437805,
459619,
1236159,
},
["Fogo Interior"] = {
7128,
10951,
10952,
},
["Prece de Proteção"] = {
595,
},
["Prece de Cura"] = {
10960,
10961,
13857,
15585,
},
["Punição Sagrada"] = {
9481,
9734,
15238,
15498,
20695,
20696,
20820,
25054,
444895,
445501,
469134,
1232741,
1312330,
},
["Cura Inferior"] = {
2050,
},
["Impor as Mãos"] = {
633,
2800,
9257,
10310,
17233,
},
["Luz Sagrada"] = {
635,
10328,
10329,
13952,
15493,
19968,
19980,
19981,
19982,
25263,
469566,
1213298,
1232709,
1236181,
1313348,
1313349,
1313350,
1313351,
1313352,
1319258,
1319632,
},
["Escudo Divino"] = {
13874,
},
["Golpe Sagrado"] = {
678,
679,
680,
1866,
2495,
5569,
10332,
10333,
13953,
17143,
17284,
437891,
457848,
1231549,
1234870,
1280354,
1319257,
},
["Fonte de Luz"] = {
724,
27870,
27871,
},
["Primeiros Socorros"] = {
7162,
},
["Martelo da Justiça"] = {
853,
5588,
5589,
10308,
13005,
1213301,
1324513,
1324515,
1324516,
1324517,
},
["Selo da Retidão"] = {
20154,
20287,
20288,
20289,
20290,
20291,
20292,
20293,
21084,
25713,
25735,
25736,
25737,
25738,
25739,
25740,
25741,
25742,
},
["Exorcismo"] = {
10312,
10313,
10314,
17147,
17149,
415068,
415069,
415070,
415071,
415072,
415073,
},
["Proteção Sagrada"] = {
7246,
7247,
7248,
7249,
},
["Prece de Proteção II"] = {
994,
},
["Bênção de Proteção"] = {
10278,
442948,
},
["Selo de Proteção"] = {
17177,
1232710,
},
["Selo da Fúria"] = {
20163,
20231,
20415,
20416,
20417,
20418,
20419,
20421,
20422,
20423,
1311647,
1311649,
1311654,
1311656,
},
["Bênção da Liberdade"] = {
1044,
},
["Sacrificar"] = {
1050,
1231689,
},
["Selo da Sabedoria"] = {
20166,
20168,
20350,
20351,
20356,
20357,
},
["Empatia Gêmea"] = {
1177,
},
["Palavra de Poder: Fortitude"] = {
1243,
10937,
10938,
13864,
23947,
23948,
},
["Damage Immunity Test"] = {
1302,
},
["Agrilhoar Morto-vivo"] = {
9484,
9485,
10955,
11444,
1324415,
1324420,
1324422,
},
["Levitar"] = {
27986,
461329,
1270422,
},
["Super Cura Ao Longo do Tempo"] = {
1908,
},
["Ressurreição"] = {
10880,
10881,
20770,
24173,
439995,
439996,
439998,
440106,
1218624,
1222743,
1228009,
},
["Cura"] = {
8812,
11642,
12039,
15586,
22167,
22883,
24947,
450650,
1232740,
},
["Cura Maior"] = {
10963,
10964,
10965,
22009,
},
["Cura Célere"] = {
2061,
9472,
9473,
9474,
10915,
10916,
10917,
17137,
17138,
17843,
27608,
1232758,
1236153,
},
["Santuário"] = {
2351,
},
["Santuário II"] = {
2353,
},
["Santuário III"] = {
2354,
},
["Descobriram você!"] = {
1291920,
},
["Golpe Divino"] = {
1231493,
},
["Golpe do Cruzado"] = {
1319259,
},
["A graça de Eluna"] = {
2651,
},
["Ira Sagrada"] = {
10318,
23979,
28883,
429145,
429146,
1238817,
1238818,
1238819,
1238821,
},
["Sol L"] = {
3120,
},
["Sol M"] = {
3205,
},
["Sol H"] = {
3206,
},
["Sol U"] = {
3207,
},
["Beber Poção"] = {
3359,
9956,
},
["Beber Poção Menor"] = {
3368,
},
["Selo da Desforra"] = {
15277,
15346,
},
["Língua de Cura"] = {
4209,
8595,
},
["Língua de Cura II"] = {
4221,
},
["Jeff Dummy 1"] = {
4504,
},
["Jeff Dummy 2"] = {
4505,
},
["Reabastecimento"] = {
4961,
},
["Purificação"] = {
28788,
},
["Atirar"] = {
1230438,
},
["Culinária do Cuca"] = {
5174,
},
["Ira"] = {
429139,
},
["Trombar"] = {
25515,
1260650,
},
["Detectar Morto-vivo"] = {
1241115,
},
["Bênção de Aman"] = {
5862,
},
["Poder Sagrado"] = {
28790,
28791,
28793,
28795,
1220542,
1220543,
1220545,
1220546,
},
["Silêncio"] = {
1224125,
},
["Alma Enfraquecida"] = {
6788,
},
["Força Corrompida"] = {
1231339,
},
["Agilidade Corrompida"] = {
1231406,
},
["Bênção do Sacrifício"] = {
20729,
},
["Renovação da Fonte de Luz"] = {
7001,
27873,
27874,
},
["Enjaular"] = {
7081,
},
["Defesa de Proudmore"] = {
7120,
},
["Aura da Retribuição"] = {
7294,
8990,
10298,
10299,
10300,
10301,
13008,
449669,
463620,
463621,
1232703,
},
["Healing Aura (TEST)"] = {
7331,
},
["Arremessar Poção"] = {
7638,
},
["Envigorar"] = {
8065,
},
["Poção do Druida"] = {
8141,
},
["Afluxo de Mana"] = {
8358,
},
["Pureza"] = {
8361,
},
["Heal Visual (DND)"] = {
8596,
},
["Autocura"] = {
9777,
},
["Bolha Arcana"] = {
9438,
},
["Toque da Morte de Ursocardo"] = {
9455,
},
["Olho por Olho"] = {
25997,
},
["Escudo Sagrado"] = {
20925,
20927,
20928,
53601,
58597,
412018,
412019,
440651,
456544,
1239570,
},
["Infusão de Poder"] = {
10060,
},
["Julgamento"] = {
20271,
23590,
23591,
428490,
},
["Efeito da Luz de Uther"] = {
10368,
},
["TEST - DBUCKLER"] = {
10654,
},
["Mortalha da Morte"] = {
10848,
27978,
364459,
},
["Espírito de Kirith"] = {
10853,
},
["Fluxo da Nascente Norte"] = {
11014,
},
["Chamado de Tunda"] = {
11024,
},
["Restauração"] = {
23396,
},
["Impacto de Antu'sul"] = {
11891,
},
["Onda Curativa de Antu'sul"] = {
11895,
},
["Remover Todos os Efeitos"] = {
12844,
},
["Tocha"] = {
1221073,
},
["Evocar Cavalo de Guerra"] = {
13819,
1279399,
},
["Não Matável Desligado"] = {
13835,
},
["Selo do Sacrifício"] = {
13903,
},
["Punir Demônio"] = {
13907,
},
["Prece Desesperada"] = {
13908,
19236,
19238,
19240,
19241,
19242,
19243,
},
["Item - Purificar"] = {
14129,
},
["Martírio"] = {
1292746,
},
["Espírito Divino"] = {
14752,
14818,
14819,
16875,
27841,
},
["Inspiração"] = {
14893,
},
["Cura Espiritual"] = {
22012,
},
["Fogo Sagrado"] = {
14914,
15261,
15262,
15263,
15264,
15265,
15266,
15267,
437809,
459622,
1236162,
1236287,
},
["TEST Heal Self"] = {
15068,
},
["Nova Sagrada"] = {
15237,
15430,
15431,
20694,
23455,
23458,
23459,
23858,
27799,
27800,
27801,
27803,
27804,
27805,
437817,
437837,
},
["Efeito do Selo da Desforra"] = {
15278,
15347,
},
["Beber Poção de Cura"] = {
15503,
15504,
},
["Recomposição Negra"] = {
16588,
17613,
},
["Autoinvulnerabilidade"] = {
16621,
},
["Palavra Sagrada: Fortitude"] = {
16873,
},
["Disparo de Canhão"] = {
17501,
},
["Martelo do Cruzado"] = {
17286,
},
["Toxina Alterada do Caldeirão"] = {
17650,
},
["Reduzir Custo de Mana - Sombras"] = {
17916,
},
["Carisma"] = {
18520,
},
["Cutilada Sagrada"] = {
18819,
1234894,
1236183,
},
["Percepção"] = {
1248758,
},
["Cura ao Matar"] = {
18984,
},
["Castigar"] = {
1277331,
1277332,
1277333,
1277334,
1277335,
},
["Aura de Resistência"] = {
19726,
},
["Bênção do Poder"] = {
19740,
19834,
19835,
19836,
19837,
19838,
},
["Bênção de Sabedoria"] = {
19742,
19850,
19852,
19853,
19854,
},
["Aura de Concentração"] = {
19746,
},
["Aura Carismática"] = {
19748,
},
["Clarão de Luz"] = {
19750,
19939,
19940,
19941,
19942,
19943,
19993,
25514,
412020,
1313342,
1313343,
1313344,
1313345,
1313346,
},
["Intervenção Divina"] = {
19752,
19753,
},
["Aura de Resistência à Sombra"] = {
19876,
19895,
19896,
},
["Aura de Resistência ao Gelo"] = {
19888,
19897,
19898,
},
["Aura de Resistência ao Fogo"] = {
19891,
19899,
19900,
},
["Força Sagrada"] = {
20007,
},
["Contrição"] = {
20066,
1324538,
},
["Consagração"] = {
20116,
20922,
20923,
20924,
26573,
368218,
368235,
437887,
458285,
458286,
1232755,
1280345,
1280346,
1280347,
1280348,
1280349,
1280353,
},
["Selo do Cruzado"] = {
20162,
20305,
20306,
20307,
20308,
21082,
},
["Selo da Justiça"] = {
20164,
},
["Selo da Luz"] = {
20165,
20167,
20333,
20334,
20340,
20347,
20348,
20349,
},
["Ajuste de Contas"] = {
1233507,
},
["Julgamento da Fúria"] = {
20183,
20232,
20411,
20412,
20413,
20414,
1311650,
1311655,
},
["Julgamento de Justiça"] = {
20184,
25944,
25945,
},
["Julgamento da Luz"] = {
20185,
20267,
20341,
20342,
20343,
20344,
20345,
20346,
25752,
25753,
},
["Julgamento da Sabedoria"] = {
20186,
20268,
20352,
20353,
20354,
20355,
25757,
25758,
},
["Julgamento de Retidão"] = {
20187,
20280,
20281,
20282,
20283,
20284,
20285,
20286,
},
["Julgamento do Cruzado"] = {
20188,
20300,
20301,
20302,
20303,
21183,
25942,
25943,
456496,
},
["Favorecimento Divino"] = {
20216,
},
["Bênção dos Reis"] = {
20217,
1213408,
},
["Aura de Santidade"] = {
20218,
},
["Windsor's Inspriation DND"] = {
20273,
},
["Windsor's Inspiration Effect DND"] = {
20275,
},
["Windsor Reading Tablets DND"] = {
20358,
},
["Selo de Comando"] = {
20375,
20424,
20915,
20918,
20919,
20920,
},
["Julgamento de Comando"] = {
20425,
20467,
20961,
20962,
20963,
20964,
20965,
20966,
20967,
20968,
},
["Choque Sagrado"] = {
20473,
20929,
20930,
25902,
25903,
25911,
25912,
25913,
25914,
444894,
1311604,
1311605,
1311606,
},
["Justiça do Grão-lorde"] = {
20683,
},
["Palavra de Poder: Escudo 500"] = {
20706,
},
["Espírito da Redenção"] = {
27827,
},
["Espírito da Cura Maior"] = {
20936,
},
["Hiperressurreição 4 s"] = {
20937,
},
["Test NPC Resurrection"] = {
21074,
},
["Acerto Crítico de Feitiços Aumentado"] = {
21092,
},
["Prece da Fortitude"] = {
450086,
},
["Espírito das Bênçãos"] = {
21744,
},
["Punição do Julgamento"] = {
21889,
},
["Canal de Cura Espiritual"] = {
22011,
},
["Divine Intervention (NEWTEST)"] = {
22270,
},
["Círculo de Cura"] = {
22458,
401946,
},
["Evocar Aquatin"] = {
22714,
},
["Fúria do Lobo do Gelo"] = {
22751,
},
["Exaustão Febril"] = {
22752,
},
["Evocar Corcel"] = {
23214,
},
["Impacto Sagrado"] = {
23269,
},
["Bênção de Proteção Aprimorada"] = {
23415,
},
["Heroísmo"] = {
23682,
1213420,
},
["Salvação de Lançatroz"] = {
23693,
},
["Égide de Cura"] = {
23781,
},
["Cura Grande"] = {
23954,
24208,
24209,
25807,
28306,
},
["Réquiem do Sanguinário"] = {
23964,
},
["Cura Instantânea"] = {
23965,
},
["Nova Purificante"] = {
24022,
},
["Death Touch Copy"] = {
24080,
},
["Martelo da Ira"] = {
24239,
24274,
24275,
429151,
},
["Reviver"] = {
24341,
},
["Dissipação Maior"] = {
24997,
},
["Missão – Autocura da Ressurreição"] = {
25155,
},
["Escudo de Rajaxx"] = {
25282,
},
["Aura de Comando"] = {
25516,
},
["Energizar"] = {
435981,
},
["Copy of Judgement of Light"] = {
25751,
},
["Abstinência"] = {
25771,
},
["Fúria Íntegra"] = {
25780,
407627,
407628,
},
["Bênção Maior de Poder"] = {
25782,
25916,
},
["Dissipar"] = {
25808,
},
["Prece de Eluna"] = {
25841,
},
["Bênção Maior de Sabedoria"] = {
25894,
25918,
},
["Bênção Maior dos Reis"] = {
25898,
},
["Equipamento de Batalha da Justiça Eterna"] = {
26975,
},
["Cura Oracular"] = {
26170,
},
["Curar Irmãos"] = {
26565,
},
["Bênção de Luz"] = {
26650,
},
["Sam's Test Aura"] = {
26659,
},
["Revivertodos"] = {
26687,
},
["Determinação do Guerreiro"] = {
27418,
27419,
},
["Ira do Cruzado"] = {
27499,
},
["Prece do Espírito"] = {
27681,
},
["A Tempestade Furiosa"] = {
27775,
},
["Carregar Armadura de Caçador"] = {
27786,
},
["Carregar Armadura de Ladino"] = {
27788,
},
["Recuperação Abençoada"] = {
27813,
1240755,
},
["Lançamento Concentrado"] = {
27828,
},
["Copy of Great Heal"] = {
28305,
},
["Grito de Guerra do General"] = {
28418,
28419,
28420,
},
["Epifania"] = {
28804,
},
["Armadura da Fé"] = {
28810,
},
["Incunábulo da Divindade"] = {
1302540,
},
["Fogo da Retidão"] = {
1231138,
},
["Bênção de Lordaeron"] = {
30238,
},
["Penalidade de Super Cura ao Longo do Tempo"] = {
30839,
},
["Prece da Recomposição"] = {
401859,
401863,
401877,
401880,
401882,
1240826,
1240827,
1240848,
1240849,
1240918,
1240919,
1313379,
1313381,
},
["Você é um Zumbi!"] = {
43869,
},
["Infusão de Luz"] = {
53672,
},
["Morte do Zumbi"] = {
61454,
},
["Seta Sagrada"] = {
368624,
1225458,
},
["[DNT] Essence of C'Thun"] = {
1239031,
1239032,
},
["Cura Vinculada"] = {
401937,
1240770,
1240771,
1240772,
1240773,
1240774,
},
["Supressão de Dor"] = {
402004,
},
["Penitência"] = {
402174,
402261,
402277,
402284,
402289,
1240720,
1240721,
1240723,
1240724,
1240727,
1240730,
1240732,
1240733,
1240734,
1240736,
1316991,
1316992,
1316993,
1316994,
1316995,
},
["Branco"] = {
402362,
},
["Martelo do Íntegro"] = {
407632,
},
["Ato de Bravura"] = {
407774,
1219206,
},
["Tempestade Divina"] = {
407782,
407784,
437920,
},
["Ira Vingativa"] = {
407957,
},
["Selo do Martírio"] = {
407799,
407800,
407802,
},
["Julgamento do Martírio"] = {
407803,
},
["Sacrifício Divino"] = {
407804,
},
["Sacrifício Redimido"] = {
407805,
},
["Brotar da Vida"] = {
408246,
},
["Ritual do Espírito"] = {
409856,
},
["Luz Divina"] = {
458856,
458857,
},
["Proficiência em Auras"] = {
416863,
},
["Escudo do Vingador"] = {
470264,
470265,
},
["Mão do Sacrifício"] = {
462853,
},
["Serendipidade"] = {
413247,
},
["Protegido pela Luz"] = {
415058,
},
["Palavra de Poder: Barreira"] = {
425205,
425207,
},
["Espírito do Redentor"] = {
425284,
},
["Repreensão"] = {
1302716,
},
["Fanatismo"] = {
426162,
429142,
1294666,
},
["Destruir"] = {
426597,
440820,
450066,
460933,
},
["Martelo da Ira Aprimorado"] = {
429152,
},
["Unção da Luz"] = {
429836,
},
["Unção de Eluna"] = {
430420,
},
["Unção dos Loas"] = {
430421,
},
["Unção da Morte-viva"] = {
430422,
},
["[DNT] Kill Credit"] = {
1229444,
1230517,
1230673,
1231930,
1269574,
},
["Égide Divina"] = {
431624,
},
["Desmantelar"] = {
435467,
},
["Hipercondutor Energizado"] = {
435978,
},
["Nova de Sangue"] = {
436346,
},
["Dádiva do Sol"] = {
436429,
},
["Protocolo de Defesa: Tchau"] = {
436534,
},
["Martelos da Justiça"] = {
437915,
},
["Penitência em Massa"] = {
437921,
437924,
},
["Desmanchar"] = {
442206,
},
["Escudo de Retidão"] = {
440658,
},
["Julgamento Íntegro"] = {
440675,
440677,
},
["Julgamento do Loa"] = {
446728,
},
["Proteção das Sombras"] = {
449009,
},
["Fora dos Limites"] = {
1235571,
},
["Benevolência"] = {
449923,
},
["Recompensa Sombria"] = {
450583,
},
["S03 - Warrior Armor Heal Trigger - Battlegear of Valor"] = {
450587,
},
["S03 - Druid Energize Trigger - Wildheart Raiment"] = {
450608,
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
["Bastião da Luz"] = {
456540,
},
["Rebites Rebimbóticos Potencializantes"] = {
459197,
},
["Aparato de Tarefa Urgente Combinado Flex"] = {
459198,
462467,
},
["Tranca Móvel do Sistema Total"] = {
459200,
},
["Ativar Ganchos Auxiliares Anti-interferência"] = {
459293,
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
["Destroy"] = {
461339,
},
["Corcel Divino"] = {
1237632,
},
["Golpe Vingador"] = {
465411,
},
["Dom da Linhagem: Bronze"] = {
467410,
},
["Dom da Linhagem: Negra"] = {
467411,
},
["Dom da Linhagem: Azul"] = {
467412,
},
["Dom da Linhagem: Verde"] = {
467413,
},
["Dom da Linhagem: Vermelha"] = {
467414,
},
["Julgamento Célere"] = {
1310994,
},
["Fortitude Sagrada"] = {
467534,
},
["Ecos Curativos"] = {
467588,
},
["Destruir Simulacro"] = {
468464,
470613,
},
["Ritual"] = {
1228005,
},
["DNT"] = {
469160,
1317579,
1319202,
1285370,
1326044,
469648,
1233297,
1239482,
1261251,
1267046,
1268651,
1268652,
1269471,
1280445,
1280455,
1282264,
1286177,
1297727,
1308019,
1309013,
1313503,
1314159,
},
["Proteção da Retidão"] = {
1213415,
},
["Incunábulo de Purificação"] = {
1214157,
},
["Totem da Vida"] = {
1214293,
},
["Incunábulo de Santidade"] = {
1214298,
},
["Sentar Um Pouco"] = {
1218363,
},
["Livre!"] = {
1218364,
1232884,
1232988,
},
["Morte de Finkelbat"] = {
1221052,
},
["Boa Conversa"] = {
1222536,
},
["Últimos Ritos"] = {
1223049,
},
["Inquisição Escarlate"] = {
1223342,
},
["Condenação"] = {
1225464,
1231696,
},
["Segunda Chance"] = {
1262777,
},
["Bloqueio Íntegro"] = {
1226480,
},
["Devoção"] = {
1226502,
1226504,
},
["Forja de Luz"] = {
1227520,
},
["Luz Radiante"] = {
1227571,
1227572,
1227573,
1227574,
1227576,
},
["Mergulho Santificado"] = {
1227736,
1227737,
1227738,
1227739,
1227807,
1237155,
},
["Disparar Flecha"] = {
1227889,
},
["Baluarte Divino"] = {
1228002,
},
["Estouro do Ritual"] = {
1228006,
},
["Recôndito Divino"] = {
1228008,
},
["Cremação"] = {
1228058,
1228061,
1228063,
},
["Oferenda Devotada"] = {
1229114,
},
["Chama Íntegra"] = {
1229226,
},
["Reivindicação"] = {
1229236,
},
["Conflagração Divina"] = {
1229372,
1229397,
1229704,
},
["Dádiva de Omarion"] = {
1229339,
},
["Luz Transbordante"] = {
1229409,
1231609,
},
["Lâmina da Malícia"] = {
1229462,
},
["Pena de Morte"] = {
1229508,
},
["Ameaça de Prisão"] = {
1230086,
},
["Evocar Arma"] = {
1230090,
},
["Ira da Cruzada"] = {
1230125,
1230137,
1230145,
},
["Incitar a Verdade"] = {
1230203,
},
["Castigo Carmesim"] = {
1230215,
},
["Pena"] = {
1230228,
},
["Luz Agonizante"] = {
1230268,
1230270,
1230271,
1231582,
},
["Grilhões Abençoados"] = {
1230276,
},
["Crematória"] = {
1230596,
1231409,
},
["Testemunhar"] = {
1230664,
},
["Julgar Indigno"] = {
1230908,
},
["Golpe Devastador"] = {
1231087,
1232637,
},
["Consagração Divina"] = {
1231098,
1233069,
},
["Força Íntegra"] = {
1231124,
},
["Grande Arcanista"] = {
1231152,
},
["Impacto da Retidão"] = {
1231162,
},
["Grande Feiticeiro"] = {
1231163,
},
["Ira da Crematória"] = {
1231377,
1239620,
},
["Raios Divinos"] = {
1231487,
},
["Marca Divina"] = {
1231500,
},
["Rastro de Cinzas"] = {
1231618,
},
["Retorno de Tyr"] = {
1231623,
},
["Condenado"] = {
1231695,
},
["Lealdade"] = {
1231700,
1231708,
},
["Confissão"] = {
1231873,
1231911,
1231912,
1231913,
1231914,
},
["Sopro Maculado"] = {
1231993,
},
["Correntes Vis"] = {
1232013,
},
["Archote Carmesim"] = {
1232097,
1237171,
},
["Ambição"] = {
1232043,
},
["Inquisição Íntegra"] = {
1232169,
},
["Detonação Instável"] = {
1232332,
},
["Castigo Divino"] = {
1232364,
},
["Aura de Dominação"] = {
1232553,
},
["Lâmina Inabalável"] = {
1232389,
},
["Resplendor Sagrado"] = {
1232745,
1232749,
1239045,
},
["Salva Radiante"] = {
1232761,
},
["Granizo"] = {
1232764,
},
["Encarceramento"] = {
1233029,
},
["Mísseis Radiantes"] = {
1233078,
1233079,
},
["Radiância Incontida"] = {
1233291,
},
["Desforra Íntegra"] = {
1233442,
},
["[DNT] Hammer Time"] = {
1233444,
},
["Garra Escarlate"] = {
1233847,
},
["Redimido"] = {
1234542,
},
["Luz do Sol"] = {
1239548,
},
["Recuperação"] = {
1248761,
},
["Revelação"] = {
1248806,
},
["Aumentar Força 20 - Conjunto de Placas Abençoadas"] = {
1252009,
},
["Espionado"] = {
1254871,
},
["Sentar um Pouco..."] = {
1255950,
1255951,
1256875,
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
["Sofra as Consequências"] = {
1257130,
},
["Dados Coletados"] = {
1258478,
},
["CM Meridiano"] = {
1261770,
},
["Recomposição Sombria"] = {
1263350,
},
["DNT High Order"] = {
1263987,
},
["DNT Windshapers"] = {
1263988,
1266840,
},
["Zephras Finale Convo Trigger"] = {
1266349,
1266395,
1269436,
1269462,
},
["Conversa com Zefras Alvarion"] = {
1266644,
},
["CM de Visão do Céu"] = {
1268659,
},
["Conversa com os Moldavento de Zefras"] = {
1271573,
},
["Conversa com a Alta Ordem de Zefras"] = {
1271575,
},
["Graça Divina"] = {
1277370,
1277371,
1277372,
1277374,
1277376,
1277377,
1277378,
},
["Clarão Desconcertante"] = {
1277455,
},
["Plano de Contingência"] = {
1277456,
1277457,
1277458,
1277459,
1277460,
1277462,
1277463,
1277464,
1277465,
1277466,
1277467,
1277634,
1277638,
1277639,
1277640,
},
["Repreendido"] = {
1302715,
},
["Propósito Sagrado"] = {
1284536,
},
["(DNT) Blessing of Salvation - TEST RAID SPELL"] = {
1286251,
},
["(DNT) Blessing of Wisdom - TEST RAID SPELL"] = {
1286252,
},
["(DNT) Blessing of Might - TEST RAID SPELL"] = {
1286253,
},
["(DNT) Blessing of Kings - TEST RAID SPELL"] = {
1286254,
},
["(DNT) Prayer of Spirit - TEST RAID SPELL"] = {
1286257,
},
["Chakram"] = {
1288537,
},
["Guardião Escarlate"] = {
1293670,
1293733,
},
["Luz Enfurecida"] = {
1293675,
},
["Broquel do Flagelâmbulo"] = {
1293700,
},
["TEST Heal Self - Daves 1"] = {
1293973,
},
["Refinanciamento"] = {
1295778,
},
["Oferta Relâmpago"] = {
1295779,
},
["Palavra de Poder: Trato"] = {
1295780,
},
["Evocar Corcel Renegado"] = {
1296534,
},
["Purificação Ritual"] = {
1297369,
},
["Conversa dos Planos da Seita de Zefras"] = {
1297729,
},
["Restaurar Essência"] = {
1298498,
},
["Curar Pontos de Vida Coeficiente 1.0"] = {
1300664,
},
["Graça dos Sete"] = {
1300891,
},
["Curar Pontos de Vida ao Longo do Tempo Coeficiente 1.0"] = {
1300952,
},
["Abençoado"] = {
1302375,
},
["Curar"] = {
1303227,
1316601,
},
["Purificação Trancapeçonha"] = {
1308910,
},
["Precisão Sagrada"] = {
1309957,
},
["Sentar um Pouco"] = {
1310166,
},
["Voz da Verdade"] = {
1310897,
},
["Luz Zelosa"] = {
1310909,
1310910,
1310911,
1310912,
1310914,
1311590,
1311591,
1311592,
1311593,
1311594,
1311595,
1311596,
1311597,
1311598,
1311599,
1311806,
},
["Fúria da Luz"] = {
1310927,
},
["Baluarte do Templário"] = {
1311015,
},
["Julgamento Santificado"] = {
1311077,
},
["Ossos de Beemote"] = {
1315854,
},
["DpT Passivo"] = {
1315859,
},
["Indignação Íntegra"] = {
1317271,
1317272,
},
["Modificar Chance de Acerto de Feitiço da Criatura"] = {
1319206,
},
["Aura de Zelo"] = {
1319260,
},
["Modificar Aceleração da Criatura"] = {
1319446,
},
["Luvas do Poder Sagrado"] = {
1325229,
},
["Juramento de Luz"] = {
1328548,
},
["Vínculo Sagrado"] = {
1328570,
},
["Remover Disfarce"] = {
1285371,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
