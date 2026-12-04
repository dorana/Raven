local _, database = ...
if database.expansion ~= "Forever" or database.spellDataLoaded then return end

local spells = {
["Palabra de poder: escudo"] = {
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
["Aturdir"] = {
20170,
429147,
},
["Reivindicación"] = {
67,
},
["Bola de Fuego"] = {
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
["Escudo de relámpagos"] = {
28820,
},
["Llama justa prendida"] = {
461,
},
["Aura de devoción"] = {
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
["Protección divina"] = {
13007,
27779,
458312,
458371,
1213300,
},
["Disipar magia"] = {
15090,
17201,
23859,
27609,
364812,
1236156,
1270782,
1270784,
},
["Curar enfermedad"] = {
28133,
1231335,
},
["Redención"] = {
10322,
10324,
20772,
20773,
},
["Acometida"] = {
585,
10933,
10934,
},
["Fuego interno"] = {
7128,
10951,
10952,
},
["Rezo de protección"] = {
595,
},
["Rezo de curación"] = {
10960,
10961,
13857,
15585,
},
["Acometida Sagrada"] = {
9481,
9734,
15238,
15498,
20695,
20696,
20820,
25054,
},
["Curación inferior"] = {
2050,
},
["Imposición de manos"] = {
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
["Escudo divino"] = {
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
["Pozo de Luz"] = {
724,
27870,
27871,
},
["Primeros auxilios"] = {
7162,
},
["Martillo de justicia"] = {
853,
5588,
5589,
10308,
13005,
1213301,
},
["Sello de rectitud"] = {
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
["Rezo de protección II"] = {
994,
},
["Bendición de Protección"] = {
10278,
},
["Sello de protección"] = {
17177,
1232710,
},
["Sello de furia"] = {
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
["Bendición de Libertad"] = {
1044,
},
["Sacrificio"] = {
1050,
1231689,
},
["Sello de sabiduría"] = {
20166,
20168,
20350,
20351,
20356,
20357,
},
["Empatía gemela"] = {
1177,
},
["Palabra de poder: entereza"] = {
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
["Encadenar no-muerto"] = {
9484,
9485,
10955,
11444,
1324415,
1324420,
1324422,
},
["Alivio de las Sombras"] = {
1263350,
},
["Levitar"] = {
27986,
461329,
1270422,
},
["Uber Curación con tiempo"] = {
1908,
},
["Resurrección"] = {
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
["Curar"] = {
8812,
11642,
12039,
15586,
22167,
22883,
24947,
},
["Curación superior"] = {
10963,
10964,
10965,
22009,
},
["Destello curativo"] = {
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
},
["Santuario"] = {
2351,
},
["Santuario II"] = {
2353,
},
["Santuario III"] = {
2354,
},
["Golpe divino"] = {
1231493,
},
["Gracia de Elune"] = {
2651,
},
["Cólera sagrada"] = {
10318,
23979,
28883,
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
["Beber poción"] = {
3359,
9956,
},
["Beber poción menor"] = {
3368,
},
["Sello de señalización"] = {
15277,
15346,
},
["Lengua curativa"] = {
4209,
8595,
},
["Lengua curativa II"] = {
4221,
},
["Jeff Dummy 1"] = {
4504,
4505,
},
["Reabastecimiento"] = {
4961,
},
["Purgación"] = {
28788,
},
["Disparar"] = {
1230438,
},
["Cocina de Chefita"] = {
5174,
},
["Cólera"] = {
429139,
},
["Azote"] = {
25515,
1260650,
},
["Bendición de Amán"] = {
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
["Golpe decisivo"] = {
455987,
455989,
457191,
457612,
461330,
},
["Silencio"] = {
1224125,
},
["Alma debilitada"] = {
6788,
},
["Fuerza corrupta"] = {
1231339,
},
["Agilidad corrupta"] = {
1231406,
},
["Bendición de Sacrificio"] = {
20729,
},
["Renovar Pozo de Luz"] = {
7001,
27873,
27874,
},
["Enjaular"] = {
7081,
},
["Defensa de Valiente"] = {
7120,
},
["Protección contra lo Sagrado"] = {
7246,
7247,
7248,
7249,
},
["Aura de castigo"] = {
7294,
8990,
10298,
10299,
10300,
10301,
13008,
},
["Healing Aura (TEST)"] = {
7331,
},
["Lanzamiento de poción"] = {
7638,
},
["Envigorizar"] = {
8065,
},
["Poción del druida"] = {
8141,
},
["Punta de maná"] = {
8358,
},
["Pureza"] = {
8361,
},
["Heal Visual (DND)"] = {
8596,
},
["Autocuración"] = {
9777,
},
["Burbuja Arcana"] = {
9438,
},
["Toque de la muerte de oso cardo"] = {
9455,
},
["Ojo por ojo"] = {
25997,
},
["Escudo Sagrado"] = {
20925,
20927,
20928,
456544,
1239570,
},
["Infusión de poder"] = {
10060,
},
["Sentencia"] = {
20271,
23590,
23591,
428490,
},
["Efecto de luz de Uther"] = {
10368,
},
["TEST - DBUCKLER"] = {
10654,
},
["Granizo"] = {
1232764,
},
["Sayo de la muerte"] = {
10848,
27978,
364459,
},
["Espíritu de kirith"] = {
10853,
},
["Fluir de Nortearroyo"] = {
11014,
},
["Llamada de Thund"] = {
11024,
},
["Restauración"] = {
23396,
},
["Explosión Antu'sul"] = {
11891,
},
["Onda de curación de Antu'sul"] = {
11895,
},
["Deshacer todos los efectos"] = {
12844,
},
["Antorcha"] = {
1221073,
},
["Invocar a caballo de combate"] = {
13819,
},
["Improbable desactivado"] = {
13835,
},
["Sello de sacrificio"] = {
13903,
},
["Demonio acometedor"] = {
13907,
},
["Rezo desesperado"] = {
13908,
19236,
19238,
19240,
19241,
19242,
19243,
},
["Objeto: purificar"] = {
14129,
},
["Martirio"] = {
1292746,
},
["Espíritu divino"] = {
14752,
14818,
14819,
16875,
27841,
},
["Inspiración"] = {
14893,
},
["Fuego Sagrado"] = {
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
["Efecto de sello de señalización"] = {
15278,
15347,
},
["Beber poción de salud"] = {
15503,
15504,
},
["Remiendo oscuro"] = {
16588,
17613,
},
["Auntoinvulnerabilidad"] = {
16621,
},
["Palabra Sagrada: entereza"] = {
16873,
},
["Fuego de cañón"] = {
17501,
},
["Martillo del cruzado"] = {
17286,
},
["Toxina alterada del caldero"] = {
17650,
},
["Reducir coste de maná: Sombras"] = {
17916,
},
["Golpe crítico con hechizos aumentado"] = {
21092,
},
["Carisma"] = {
18520,
},
["Mella Sagrada"] = {
18819,
1234894,
1236183,
},
["Perspicacia"] = {
1248758,
},
["Curar al matar"] = {
18984,
},
["Castigar"] = {
1277331,
1277332,
1277333,
1277334,
1277335,
},
["Aura de resistencia"] = {
19726,
},
["Bendición del poderío"] = {
19740,
19834,
19835,
19836,
19837,
19838,
},
["Bendición de Sabiduría"] = {
19742,
19850,
19852,
19853,
19854,
},
["Aura de concentración"] = {
19746,
},
["Aura carismática"] = {
19748,
},
["Destello de Luz"] = {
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
["Intervención divina"] = {
19752,
19753,
},
["Aura de resistencia a las Sombras"] = {
19876,
19895,
19896,
},
["Aura de resistencia a la Escarcha"] = {
19888,
19897,
19898,
},
["Aura de Resistencia al Fuego"] = {
19891,
19899,
19900,
},
["Fuerza Sagrada"] = {
20007,
},
["Arrepentimiento"] = {
20066,
1324538,
},
["Consagración"] = {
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
["Sello del Cruzado"] = {
20162,
20305,
20306,
20307,
20308,
21082,
},
["Sello de justicia"] = {
20164,
},
["Sello de luz"] = {
20165,
20167,
20333,
20334,
20340,
20347,
20348,
20349,
},
["Sentencia de furia"] = {
20183,
20232,
20411,
20412,
20413,
20414,
1311650,
1311655,
},
["Sentencia de Justicia"] = {
20184,
25944,
25945,
},
["Sentencia de Luz"] = {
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
["Sentencia de Sabiduría"] = {
20186,
20268,
20352,
20353,
20354,
20355,
25757,
25758,
},
["Sentencia de Rectitud"] = {
20187,
20280,
20281,
20282,
20283,
20284,
20285,
20286,
},
["Sentencia del cruzado"] = {
20188,
20300,
20301,
20302,
20303,
21183,
25942,
25943,
},
["Favor divino"] = {
20216,
},
["Bendición de los Reyes"] = {
20217,
},
["Aura de santidad"] = {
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
["Sello de orden"] = {
20375,
20424,
20915,
20918,
20919,
20920,
},
["Sentencia de orden"] = {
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
["Justicia del Alto Señor"] = {
20683,
},
["Palabra de poder: escudo 500"] = {
20706,
},
["Espíritu de redencción"] = {
27827,
},
["Espíritu de curación superior"] = {
20936,
},
["Hiper-resurrección 4 segundos"] = {
20937,
},
["Test NPC Resurrection"] = {
21074,
},
["Rezo de entereza"] = {
450086,
},
["Espíritu de bendición"] = {
21744,
},
["Acometida de Sentencia"] = {
21889,
},
["Canalizar curación de espíritu"] = {
22011,
},
["Curación de espíritu"] = {
22012,
},
["Divine Intervention (NEWTEST)"] = {
22270,
},
["Círculo curativo"] = {
22458,
},
["Invocar a hydrolinga"] = {
22714,
},
["Furia de los Lobo Escarcha"] = {
22751,
},
["Agotamiento afiebrado"] = {
22752,
},
["Invocar a cargador"] = {
23214,
},
["Explosión Sagrada"] = {
23269,
},
["Bendición de protección mejorada"] = {
23415,
},
["Heroismo"] = {
23682,
},
["Heroísmo"] = {
1213420,
},
["Salvación de Pico Tomenta"] = {
23693,
},
["Cura auspiciosa"] = {
23781,
},
["Gran curación"] = {
23954,
24208,
24209,
25807,
28306,
},
["Requiem del sanguinario"] = {
23964,
},
["Curación instantánea"] = {
23965,
},
["Nova de purgación"] = {
24022,
},
["Copia de Toque mortífero"] = {
24080,
},
["Martillo de cólera"] = {
24239,
24274,
24275,
429151,
},
["Revivir"] = {
24341,
},
["Disipar superior"] = {
24997,
},
["Misión: autocuración de resurrección"] = {
25155,
},
["Escudo de Rajaxx"] = {
25282,
},
["Aura de mando"] = {
25516,
},
["Energizar"] = {
435981,
},
["Copia de Sentencia de Luz"] = {
25751,
},
["Paciencia"] = {
25771,
},
["Furia justa"] = {
25780,
},
["Bendición superior de poderío"] = {
25782,
25916,
},
["Disipar"] = {
25808,
},
["Rezo a Elune"] = {
25841,
},
["Bendición superior de sabiduría"] = {
25894,
25918,
},
["Bendición superior de reyes"] = {
25898,
},
["Armadura de batalla de justicia eterna"] = {
26975,
},
["Curación del oráculo"] = {
26170,
},
["Curar a Brethren"] = {
26565,
},
["Bendición de la luz"] = {
26650,
},
["Sam's Test Aura"] = {
26659,
},
["Revtodos"] = {
26687,
},
["Determinación de guerrero"] = {
27418,
27419,
},
["Ira del cruzado"] = {
27499,
},
["Rezo de espíritu"] = {
27681,
},
["La tormenta furiosa"] = {
27775,
},
["Energizar armadura de cazador"] = {
27786,
},
["Energía de armadura de pícaro"] = {
27788,
},
["Recuperación bendita"] = {
27813,
1240755,
},
["Conjuración enfocada"] = {
27828,
},
["Crematoria"] = {
1230596,
1231409,
},
["Copia de Gran curación"] = {
28305,
},
["Grito de Guerra del General"] = {
28418,
28419,
28420,
},
["Epifanía"] = {
28804,
},
["Armadura de Fe"] = {
28810,
},
["Tratado sobre divinidad"] = {
1302540,
},
["Fuego justo"] = {
1231138,
},
["Bendición de Lordaeron"] = {
30238,
},
["Perjudicar Uber Sanación con tiempo"] = {
30839,
},
["Rezo de alivio"] = {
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
["¡Te has transformado en zombi!"] = {
43869,
},
["Escudo sacro"] = {
53601,
58597,
412018,
412019,
440651,
},
["Infusión de Luz"] = {
53672,
},
["Zombi muere"] = {
61454,
},
["Descarga Sagrada"] = {
368624,
1225458,
},
["[DNT] Essence of C'Thun"] = {
1239031,
1239032,
},
["Sanación conjunta"] = {
401937,
1240770,
1240771,
1240772,
1240773,
1240774,
},
["Círculo de sanación"] = {
401946,
},
["Supresión de dolor"] = {
402004,
},
["Penitencia"] = {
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
["Blanco"] = {
402362,
},
["Furia recta"] = {
407627,
407628,
},
["Martillo del honrado"] = {
407632,
},
["Mano de expiación"] = {
407774,
1219206,
},
["Tormenta divina"] = {
407782,
407784,
437920,
},
["Cólera vengativa"] = {
407957,
},
["Sello de martirio"] = {
407799,
407800,
407802,
},
["Sentencia de martirio"] = {
407803,
},
["Sacrificio divino"] = {
407804,
},
["Sacrificio de redención"] = {
407805,
},
["Flor de vida"] = {
408246,
},
["Ritual espiritual"] = {
409856,
},
["Golpe de cruzado"] = {
1319259,
},
["Luz divina"] = {
458856,
458857,
},
["Maestría en auras"] = {
416863,
},
["Escudo de vengador"] = {
470264,
470265,
},
["Mano de sacrificio"] = {
462853,
},
["Serendipia"] = {
413247,
},
["Custodiado por la Luz"] = {
415058,
},
["Aura de reprensión"] = {
449669,
463620,
463621,
1232703,
},
["Palabra de poder: barrera"] = {
425205,
425207,
},
["Espíritu del redentor"] = {
425284,
},
["Reprimenda"] = {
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
["Cólera Sagrada"] = {
429145,
429146,
1238817,
1238818,
1238819,
1238821,
},
["Martillo de cólera mejorado"] = {
429152,
},
["Ungido por la Luz"] = {
429836,
},
["Ungido por Elune"] = {
430420,
},
["Ungido por los loa"] = {
430421,
},
["Ungido por la no-muerte"] = {
430422,
},
["[DNT] Kill Credit"] = {
1229444,
1230517,
1230673,
1231930,
1269574,
},
["Égida divina"] = {
431624,
},
["Desmantelar"] = {
435467,
442206,
},
["Hiperconductor energizado"] = {
435978,
},
["Nova de sangre"] = {
436346,
},
["Don del sol"] = {
436429,
},
["Protocolo de defensa: adiós"] = {
436534,
},
["Punición"] = {
437805,
459619,
1236159,
},
["Martillos de justicia"] = {
437915,
},
["Penitencia en masa"] = {
437921,
437924,
},
["Escudo de rectitud"] = {
440658,
},
["Vindicación"] = {
440667,
440668,
},
["Sentencia intachable"] = {
440675,
440677,
},
["Bendición de protección"] = {
442948,
},
["Punición Sagrada"] = {
444895,
445501,
469134,
1232741,
1312330,
},
["Sentencia de los loa"] = {
446728,
},
["Protegido por las sombras"] = {
449009,
},
["Benevolencia"] = {
449923,
},
["Recompensa oscura"] = {
450583,
},
["S03 - Warrior Armor Heal Trigger - Battlegear of Valor"] = {
450587,
},
["S03 - Druid Energize Trigger - Wildheart Raiment"] = {
450608,
},
["Sanar"] = {
450650,
1232740,
1303227,
1316601,
},
["Pisotón trueno"] = {
455991,
457614,
459290,
},
["Machaque creciente"] = {
455994,
457613,
461352,
},
["Sentencia del Cruzado"] = {
456496,
},
["Bastión de Luz"] = {
456540,
},
["Turbotornillos de conexión"] = {
459197,
},
["Sistema flexiprensador"] = {
459198,
462467,
},
["Cierre de sistema de campo completo"] = {
459200,
},
["Activar agarradores antimanipulación auxiliares"] = {
459293,
},
["Devastación del Destructor"] = {
461761,
462160,
462222,
462224,
462225,
462226,
},
["Nova abisal"] = {
460401,
},
["Destroy"] = {
461339,
},
["Corcel divino"] = {
1237632,
},
["Golpe vengador"] = {
465411,
},
["Don del linaje: bronce"] = {
467410,
},
["Don del linaje: negro"] = {
467411,
},
["Don del linaje: azul"] = {
467412,
},
["Don del linaje: verde"] = {
467413,
},
["Don del linaje: rojo"] = {
467414,
},
["Juicio presto"] = {
1310994,
},
["Fortaleza Sagrada"] = {
467534,
},
["Ecos sanadores"] = {
467588,
},
["Destruir simulacro"] = {
468464,
470613,
},
["Ritual"] = {
1228005,
},
["DNT"] = {
469160,
1285370,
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
1317579,
1319202,
1326044,
},
["Fuera de control"] = {
1235571,
},
["Bendición de los reyes"] = {
1213408,
},
["Escudado por la rectitud"] = {
1213415,
},
["Tratado sobre Purificación"] = {
1214157,
},
["Tótem de vida"] = {
1214293,
},
["Tratado sobre Santidad"] = {
1214298,
},
["Siéntate un momento"] = {
1218363,
1310166,
},
["¡Libre!"] = {
1218364,
1232884,
1232988,
},
["Muerte de Finkelbat"] = {
1221052,
},
["Buena conversación"] = {
1222536,
},
["Últimos ritos"] = {
1223049,
},
["Inquisición Escarlata"] = {
1223342,
},
["Condenación"] = {
1225464,
1231696,
},
["Segunda oportunidad"] = {
1262777,
},
["Bloqueo de rectitud"] = {
1226480,
},
["Devoción"] = {
1226502,
1226504,
},
["Forjaluz"] = {
1227520,
},
["Luz radiante"] = {
1227571,
1227572,
1227573,
1227574,
1227576,
},
["Zambullida sagrada"] = {
1227736,
1227737,
1227738,
1227739,
1227807,
1237155,
},
["Disparar flecha"] = {
1227889,
},
["Baluarte divino"] = {
1228002,
},
["Ráfaga ritual"] = {
1228006,
},
["Alcance divino"] = {
1228008,
},
["Cremación"] = {
1228058,
1228061,
1228063,
},
["Ofrenda del devoto"] = {
1229114,
},
["Llama de rectitud"] = {
1229226,
},
["Reclamación"] = {
1229236,
},
["Conflagración divina"] = {
1229372,
1229397,
1229704,
},
["Regalo de Omarion"] = {
1229339,
},
["Luz desbordante"] = {
1229409,
1231609,
},
["Filo de malicia"] = {
1229462,
},
["Sentencia de ejecución"] = {
1229508,
},
["Amenaza de arresto"] = {
1230086,
},
["Invocar arma"] = {
1230090,
},
["Ira de la Cruzada"] = {
1230125,
1230137,
1230145,
},
["Incitar la verdad"] = {
1230203,
},
["Punición carmesí"] = {
1230215,
},
["Compasión"] = {
1230228,
},
["Luz moribunda"] = {
1230268,
1230270,
1230271,
1231582,
},
["Grilletes benditos"] = {
1230276,
},
["Sé testigo"] = {
1230664,
},
["Juzgar como indigno"] = {
1230908,
},
["Ruptura de suministros"] = {
1231087,
1232637,
},
["Consagración divina"] = {
1231098,
1233069,
},
["Fuerza recta"] = {
1231124,
},
["Gran arcanista"] = {
1231152,
},
["Explosión de rectitud"] = {
1231162,
},
["Gran hechicero"] = {
1231163,
},
["Cólera de la Crematoria"] = {
1231377,
1239620,
},
["Descargas divinas"] = {
1231487,
},
["Marca divina"] = {
1231500,
},
["Estela de cenizas"] = {
1231618,
},
["El retorno de Tyr"] = {
1231623,
},
["Condenado"] = {
1231695,
},
["Lealtad"] = {
1231700,
1231708,
},
["Confesión"] = {
1231873,
1231911,
1231912,
1231913,
1231914,
},
["Aliento deslustrado"] = {
1231993,
},
["Cadenas de celo"] = {
1232013,
},
["Bengala carmesí"] = {
1232097,
1237171,
},
["Ambición"] = {
1232043,
},
["Inquisición justa"] = {
1232169,
},
["Detonación inestable"] = {
1232332,
},
["Reprensión divina"] = {
1232364,
},
["Aura de dominancia"] = {
1232553,
},
["Hoja resuelta"] = {
1232389,
},
["Radiancia Sagrada"] = {
1232745,
1232749,
1239045,
},
["Sanación relámpago"] = {
1232758,
1236153,
},
["Salva radiante"] = {
1232761,
},
["Encarcelamiento"] = {
1233029,
},
["Misiles radiantes"] = {
1233078,
1233079,
},
["Resplandor sin límite"] = {
1233291,
},
["Ajuste de cuentas expiatorio"] = {
1233442,
},
["[DNT] Hammer Time"] = {
1233444,
},
["Jui"] = {
1233507,
},
["Agarre Escarlata"] = {
1233847,
},
["Redimido"] = {
1234542,
},
["Luz solar"] = {
1239548,
},
["Captar no-muertos"] = {
1241115,
},
["Recuperación"] = {
1248761,
},
["Revelación"] = {
1248806,
},
["Aumentar fuerza 20 - Conjunto de placas benditas"] = {
1252009,
},
["Escuchado a escondidas"] = {
1254871,
},
["Siéntate un momento..."] = {
1255950,
1255951,
1256875,
},
["Omnigolpe"] = {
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
["Mantente firme"] = {
1257130,
},
["Datos recopilados"] = {
1258478,
},
["Línea Ley para crédito de muerte"] = {
1261770,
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
["Conversación con Alvarion en Zephras"] = {
1266644,
},
["Crédito de muerte por Visión cielonata"] = {
1268659,
},
["Conversación de Formavientos de Zephras"] = {
1271573,
},
["Conversación con la Orden Eminente en Zephras"] = {
1271575,
},
["Gracia divina"] = {
1277370,
1277371,
1277372,
1277374,
1277376,
1277377,
1277378,
},
["Destello desconcertante"] = {
1277455,
},
["Plan de contingencia"] = {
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
["Invocar corcel de guerra"] = {
1279399,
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
["¡Atrapado!"] = {
1291920,
},
["Chakram"] = {
1288537,
},
["Guardián Escarlata"] = {
1293670,
1293733,
},
["Luz enfurecida"] = {
1293675,
},
["Rodela de caminadolor"] = {
1293700,
},
["TEST Heal Self - Daves 1"] = {
1293973,
},
["Refinanciar"] = {
1295778,
},
["Rebajas relámpago"] = {
1295779,
},
["Palabra de poder: trato"] = {
1295780,
},
["Invocar destrero de los Renegados"] = {
1296534,
},
["Ritual de purificación"] = {
1297369,
},
["Conversación de planes del culto de Zephras"] = {
1297729,
},
["Restaurar esencia"] = {
1298498,
},
["Coeficiente de sanación 1.0"] = {
1300664,
},
["Gracia de los Siete"] = {
1300891,
},
["Coeficiente de sanación 1.0 en el tiempo"] = {
1300952,
},
["Bendito"] = {
1302375,
},
["Reprendido"] = {
1302715,
},
["Purificación de agarreveneno"] = {
1308910,
},
["Precisión Sagrada"] = {
1309957,
},
["Voz de la verdad"] = {
1310897,
},
["Vigilia de la Luz"] = {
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
["Furia de la Luz"] = {
1310927,
},
["Baluarte de templario"] = {
1311015,
},
["Sentencia santificada"] = {
1311077,
},
["Huesos de behemoth"] = {
1315854,
},
["Daño en el tiempo pasivo"] = {
1315859,
},
["Indignación justificada"] = {
1317271,
1317272,
},
["Probabilidad de golpear con hechizos de criaturas modificada"] = {
1319206,
},
["Aura de fervor"] = {
1319260,
},
["Celeridad de criaturas modificada"] = {
1319446,
},
["Martillo de Justicia"] = {
1324513,
1324515,
1324516,
1324517,
},
["Guantes de Poderío Sagrado"] = {
1325229,
},
["Juramento de luz"] = {
1328548,
},
["Vinculación sagrada"] = {
1328570,
},
["Quitar disfraz"] = {
1285371,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
