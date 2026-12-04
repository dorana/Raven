local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["Death Touch"] = {
5,
},
["Suicídio"] = {
7,
},
["Atordoar"] = {
56,
17308,
23454,
308811,
},
["Aceleração"] = {
13533,
21165,
28507,
44484,
44598,
74198,
74199,
107983,
107984,
107987,
107989,
109710,
109712,
109743,
109745,
109775,
109777,
109788,
109790,
109803,
109805,
144238,
165531,
214120,
245705,
},
["Invisibilidade"] = {
11392,
155167,
168223,
175833,
},
["Vanguarda"] = {
395117,
},
["Desmembrar"] = {
310689,
},
["Seta de Gelo"] = {
13439,
144251,
},
["Polimorfia"] = {
28271,
61025,
61305,
61721,
61780,
126819,
161353,
161354,
161355,
277787,
277792,
389324,
391622,
460392,
},
["Nova Congelante"] = {
251940,
363355,
397236,
397237,
397238,
},
["Olho de Kilrogg"] = {
145731,
},
["Queda Lenta"] = {
12438,
220485,
},
["Bola de Fogo"] = {
133,
10578,
13438,
16413,
16415,
18082,
18199,
21162,
49512,
},
["Escudo de Fogo"] = {
11350,
},
["Curar Ajudante"] = {
18386,
},
["Corrupção"] = {
13530,
16985,
17510,
18656,
},
["Area Death (TEST)"] = {
265,
},
["Imolação"] = {
21142,
144317,
211918,
},
["Escudo da Terra"] = {
377874,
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
27089,
29007,
34291,
43154,
43182,
43183,
43706,
52911,
80166,
80167,
94468,
105209,
105221,
105232,
118358,
148922,
160599,
172786,
262568,
369161,
369162,
394350,
396919,
396920,
428659,
452382,
452384,
1269919,
1290929,
1291791,
1291831,
1291949,
1291950,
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
5005,
5006,
5007,
6410,
7737,
10256,
10257,
18229,
18230,
18232,
18233,
18234,
22731,
24005,
24707,
24800,
24869,
25660,
27094,
29008,
29073,
32112,
33253,
33255,
33258,
33260,
33262,
33264,
33266,
33269,
33725,
35270,
35271,
40543,
40768,
41030,
43180,
43763,
43777,
45548,
46683,
46812,
46898,
53283,
58886,
61874,
64056,
65418,
65419,
65420,
65421,
65422,
71068,
71071,
71073,
71074,
80168,
80169,
87544,
87566,
87567,
87568,
87570,
87571,
87572,
87573,
87577,
87584,
87586,
87587,
87588,
87594,
87595,
87597,
87599,
87601,
87602,
87604,
87636,
87637,
104235,
105233,
108029,
108033,
108034,
114726,
160598,
182080,
185785,
191876,
192000,
192126,
215752,
217878,
225737,
226803,
226806,
227229,
254065,
262265,
262569,
274910,
274911,
281605,
281606,
314648,
348439,
359070,
359936,
367764,
369156,
369159,
377990,
396917,
410668,
427553,
452276,
452319,
1269922,
1286535,
1290925,
1290926,
1291822,
1291825,
1291827,
1291838,
1291839,
1291840,
1291841,
1291842,
1291843,
1291844,
1291845,
1291847,
1291848,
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
28499,
41617,
41618,
43186,
78990,
105709,
},
["Poção de Cura"] = {
439,
440,
441,
2024,
4042,
17534,
28495,
41619,
41620,
43185,
53670,
78989,
105708,
139493,
1251230,
},
["Cavalo Castanho"] = {
458,
},
["Lobo Cinza"] = {
459,
},
["Espinhos"] = {
15438,
429001,
},
["Garanhão Branco"] = {
16083,
},
["Garanhão Preto"] = {
470,
},
["Baio"] = {
16082,
},
["Cavalo Tobiano"] = {
472,
},
["Remover Maldição"] = {
192438,
},
["Aprendendo"] = {
483,
55884,
152461,
155868,
155870,
155872,
156520,
156521,
156522,
156523,
156524,
156769,
161384,
161386,
161387,
161388,
161389,
161390,
161391,
161392,
161787,
161788,
161825,
161854,
161855,
161856,
161857,
161996,
161997,
162001,
162002,
162003,
162005,
162006,
162007,
162008,
162009,
162010,
162012,
162013,
162014,
162015,
162016,
162017,
162018,
162019,
162020,
162021,
162022,
162023,
162024,
162025,
162030,
162031,
162032,
162033,
162034,
162035,
162036,
162037,
162038,
162039,
162040,
162041,
162042,
162043,
162044,
162045,
162046,
162047,
162048,
162049,
162050,
165730,
171206,
171210,
171211,
171212,
171213,
171214,
171215,
171216,
171217,
171218,
171219,
171220,
171544,
171546,
171547,
185609,
186228,
186230,
186231,
186232,
186233,
397825,
397826,
409007,
425955,
1295508,
},
["Dissipar Magia"] = {
16908,
},
["Andar sobre a Água"] = {
11319,
391890,
},
["Lobo Preto"] = {
64658,
},
["Lobo Vermelho"] = {
16080,
},
["Lobo Silvestre"] = {
580,
},
["Lobo Invernal"] = {
581,
},
["Desvanecer"] = {
12685,
},
["Defesa Menor"] = {
673,
},
["Seta Sombria"] = {
7617,
7619,
13480,
14106,
18138,
18205,
18214,
18217,
29626,
69211,
69212,
144246,
144250,
144258,
144268,
144271,
144272,
144320,
},
["Evocar Caçador Vil"] = {
691,
8176,
8712,
},
["Evocar Emissário do Caos"] = {
697,
7728,
9221,
9222,
25112,
30208,
},
["Ritual de Evocação"] = {
67829,
74793,
},
["Sono"] = {
700,
1090,
9160,
},
["Maldição da Fraqueza"] = {
8552,
},
["Evocar Súcubo"] = {
712,
8674,
9223,
9224,
},
["Veneno"] = {
13518,
16400,
16401,
17330,
18077,
18197,
18208,
38615,
144248,
144265,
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
27030,
27031,
45543,
45544,
51809,
51827,
74553,
74554,
74555,
102694,
102695,
161255,
170401,
202850,
202852,
221409,
232495,
267198,
267199,
310944,
310945,
410220,
430836,
462162,
462167,
1229384,
1293411,
},
["Dilacerar"] = {
13318,
17153,
17504,
18078,
18200,
144263,
144264,
472175,
},
["Rejuvenescer"] = {
8070,
93932,
330615,
},
["Desvencilhar"] = {
361151,
396706,
441303,
441304,
},
["Fervor"] = {
806,
429389,
436460,
},
["Resistência à Natureza"] = {
243815,
},
["Chá Verde"] = {
833,
},
["Patuá das Marés"] = {
835,
},
["Cutilada"] = {
146136,
148233,
},
["Muralha de Escudos"] = {
372406,
},
["Bater Carteira"] = {
192986,
},
["Sacrificar"] = {
140271,
},
["Cura Encadeada"] = {
1064,
},
["Evocar Infernal"] = {
182831,
},
["Acerto Crítico"] = {
74201,
74230,
165540,
165542,
},
["Olho Frio"] = {
1139,
},
["Joe's God Mode"] = {
1234,
},
["Rastrear Feras"] = {
210065,
},
["Carregando"] = {
1538,
1238250,
1238251,
1238252,
1238256,
1238257,
1238258,
1238259,
},
["Sinalizador"] = {
183685,
230007,
230342,
268951,
},
["Estonteado"] = {
13496,
},
["Furtividade"] = {
25083,
28492,
70456,
1224598,
},
["Sumir"] = {
131364,
361061,
397209,
397301,
397302,
441490,
441491,
},
["Impacto do Foguete"] = {
1940,
},
["Fogo do Inferno"] = {
376361,
397667,
397669,
397671,
},
["Lampejo"] = {
361137,
427053,
436455,
439081,
},
["Tiro na Cabeça"] = {
201360,
},
["Cura"] = {
10577,
14053,
59195,
62352,
181867,
1223190,
},
["Golpe Flamejante"] = {
18816,
145727,
},
["Contrafeitiço"] = {
29443,
},
["Recomposição"] = {
74195,
363809,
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
["Poção de Rapidez"] = {
2335,
},
["Elixir de Línguas"] = {
2336,
},
["Força do Leão"] = {
2367,
278819,
},
["Poção de Rejuvenescimento"] = {
2370,
22729,
28517,
53761,
78992,
},
["Menor de Agilidade"] = {
2374,
7779,
7867,
13419,
},
["Fortitude Menor"] = {
2378,
},
["Velocidade"] = {
2379,
14530,
53908,
60609,
74193,
126599,
},
["Veste de Linho Vermelha"] = {
2389,
},
["Veste Cinza de Lã"] = {
2403,
},
["Localizar Tesouros"] = {
166352,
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
["Culinária"] = {
109659,
113957,
},
["Levantar Escudo"] = {
394809,
},
["Mineração"] = {
13612,
},
["Localizar Minérios"] = {
2580,
},
["Choque"] = {
26415,
},
["Lobo Fantasma"] = {
361620,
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
["Lançar"] = {
303328,
320670,
353878,
},
["Costelinhas de Javali na Cerveja"] = {
2795,
},
["Sede de Sangue"] = {
183846,
},
["Afiar Lâmina"] = {
2828,
29452,
29453,
},
["Afiar Lâmina II"] = {
2829,
},
["Afiar Lâmina III"] = {
2830,
},
["Aplicar Kit de Armadura"] = {
2831,
2832,
2833,
10344,
19057,
32397,
44968,
50906,
50909,
78165,
324064,
324068,
},
["Couro Leve"] = {
163206,
},
["Confortar"] = {
32599,
32641,
35352,
},
["Disparada"] = {
427030,
436458,
439083,
},
["Atirar"] = {
262125,
302571,
448217,
},
["Maldição de Galvão"] = {
13524,
},
["Seta de Fogo"] = {
9233,
13442,
18086,
18833,
23267,
},
["Melhorar Arma Contundente"] = {
3112,
34339,
},
["Melhorar Arma Contundente II"] = {
3113,
},
["Melhorar Arma Contundente III"] = {
3114,
},
["Sopro Gélido"] = {
261558,
},
["Inferior de Agilidade"] = {
3160,
13637,
13882,
},
["Força do Ogro"] = {
3164,
},
["Sabedoria"] = {
3166,
47899,
},
["Invulnerabilidade"] = {
3169,
},
["Poção Antídota"] = {
3174,
},
["Poção de Invulnerabilidade Limitada"] = {
3175,
},
["Elixir Forte de Sangue de Troll"] = {
3222,
},
["Elixir de Força do Ogro"] = {
3188,
},
["Sangue de Troll Fraco"] = {
3219,
},
["Defesa"] = {
3220,
13635,
},
["Elixir Elevado de Sangue de Troll"] = {
3223,
3451,
},
["Elixir de Agilidade Menor"] = {
3230,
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
},
["Beber Poção"] = {
220939,
},
["Draco Etéreo"] = {
3363,
},
["Abrindo"] = {
3366,
6478,
6658,
8917,
39220,
39264,
45137,
54530,
91261,
103864,
117500,
144528,
171051,
178134,
181952,
208057,
227022,
229273,
231932,
242113,
242317,
242318,
242319,
242320,
242321,
242322,
243126,
243127,
243128,
243131,
243132,
243133,
243134,
243135,
246755,
246756,
246757,
246758,
246759,
246760,
246761,
246762,
249084,
249085,
249086,
249087,
249088,
249090,
249091,
252080,
253747,
253748,
254385,
254386,
257232,
257630,
257631,
257632,
257633,
257634,
257635,
257636,
257637,
257638,
257639,
263148,
263149,
263150,
263151,
263152,
263153,
263154,
263155,
263156,
263157,
307596,
308036,
310142,
318045,
328630,
328634,
328635,
329997,
334725,
340291,
344498,
355192,
356539,
358761,
361695,
361696,
361697,
361698,
361699,
361700,
361702,
361703,
361704,
361705,
361707,
363989,
368069,
368089,
368090,
368092,
368093,
368094,
368095,
368096,
368098,
368099,
368100,
368920,
368921,
376196,
376635,
393518,
393536,
398409,
405669,
405674,
405680,
405682,
405683,
405684,
405687,
409451,
426196,
426293,
432479,
438787,
439051,
440078,
440081,
445454,
457036,
465320,
467241,
467260,
1237086,
1260504,
1265461,
1268983,
1289856,
1293532,
1307536,
1308284,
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
},
["Peste Errante"] = {
184983,
},
["Óleo de Sombra"] = {
3449,
3594,
},
["Elixir de Fortitude"] = {
3450,
3593,
},
["Elixir Inferior de Detectar Invisibilidade"] = {
3453,
},
["Óleo Gélido"] = {
3454,
3595,
55647,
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
},
["Omoplatas Verdes de Ferro"] = {
3504,
},
["Omoplatas de Escama Dourada"] = {
3505,
},
["Perneiras de Escama Dourada"] = {
3507,
},
["Corselete de Escama Dourada"] = {
3511,
},
["Botas de Aço Polido"] = {
3513,
},
["Botas de Escama Dourada"] = {
3515,
},
["Teleporte: Ventobravo"] = {
89157,
197107,
1221359,
1221360,
},
["Teleporte: Orgrimmar"] = {
89158,
197104,
1221356,
1221357,
},
["Teleporte: Dalaran"] = {
54406,
220989,
223352,
239570,
240913,
},
["Estouro da Tocha"] = {
354872,
354884,
},
["Bênção da Fonte Sagrada"] = {
3591,
},
["Curar Enfermidades"] = {
3592,
},
["Totem Calcinante"] = {
3599,
},
["Libertação de Yennikan"] = {
3607,
},
["Concentrando"] = {
3678,
},
["Invisibilidade Inferior"] = {
3680,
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
36389,
},
["Braçadeiras de Couro do Guardião"] = {
3777,
},
["Cinto de Couro Rematado de Gemas"] = {
3778,
},
["Cinto Barbaresco"] = {
3779,
},
["Nuvem de Veneno"] = {
12766,
93740,
245749,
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
},
["Capuz das Sombras"] = {
3858,
},
["Botas do Encantador"] = {
3860,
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
["Amuleto da Bruxa dos Ossos"] = {
3921,
},
["Bomba Grosseira de Cobre"] = {
4064,
},
["Caixa de Esquilo Mecânico"] = {
3928,
},
["Dinamite Granulosa"] = {
4061,
},
["Boneco-alvo"] = {
4071,
154490,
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
},
["Dispositivo Ocultador Gnômico"] = {
3971,
253513,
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
["Esquilo Mecânico"] = {
4055,
},
["Resistência ao Fogo"] = {
4057,
},
["Abotocar"] = {
4060,
},
["Guardião"] = {
4070,
},
["Resistência ao Gelo"] = {
4077,
302357,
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
["Ativando Defesas"] = {
4239,
},
["Propulsores"] = {
4336,
316042,
},
["Poção Descolorida de Cura"] = {
4508,
},
["Teleporte"] = {
63826,
216138,
231054,
361475,
361616,
361748,
418322,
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
258993,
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
6803,
16073,
16077,
18397,
25855,
41920,
336506,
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
17550,
190608,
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
["Abrindo Baú de Butim"] = {
5107,
},
["Bomba de Clarão"] = {
5134,
8243,
},
["Detonar"] = {
5140,
163886,
},
["Transformação em Rena"] = {
25860,
},
["Reviver Ratoupeira"] = {
5161,
},
["Derrubar"] = {
1222739,
},
["Colher Ovo de Silitídeo"] = {
5166,
},
["Ira"] = {
18104,
454795,
},
["Plantar Sementes"] = {
5206,
68355,
336256,
},
["Bolsa de Pelego de Kodo"] = {
5244,
},
["Brado Intimidador"] = {
372405,
397242,
397243,
397244,
},
["Cervaforte"] = {
5257,
},
["Congelamento"] = {
18799,
27867,
},
["Colocando Pena de Raptor"] = {
5316,
},
["Fingir de Morto"] = {
279843,
361063,
397279,
397280,
397281,
},
["Totem de Torrente Curativa"] = {
5394,
220170,
},
["Reabastecer Mana"] = {
5405,
18385,
71565,
71574,
},
["Cutilar Armadura"] = {
15280,
},
["Orbe de Ilusão"] = {
5513,
},
["Selvageria"] = {
27971,
},
["Fúria do Charcal"] = {
5665,
},
["Evocar Muscoide"] = {
5666,
},
["Regeneração da Pedra Vital"] = {
5707,
},
["Pancada Atordoante"] = {
15283,
},
["Criar Bacia de Vidência"] = {
5809,
9489,
},
["Deixar Escapar"] = {
5917,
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
["Visão Distante"] = {
6196,
},
["Pedra da Alma"] = {
20707,
},
["Fechando"] = {
259527,
},
["Incineração"] = {
6234,
},
["Forma do Espreitaluna"] = {
6298,
},
["Disparar Canhão"] = {
17199,
},
["Arremesso de Tocha"] = {
45732,
},
["Pedra de Vida"] = {
6262,
},
["Mofo Gradativo"] = {
18289,
},
["Encantar: Labareda Abrasadora"] = {
6296,
},
["Feitiço de Pergaminho Divinatório"] = {
6310,
},
["Forma de Pelurso"] = {
6405,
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
["Ensopado de Marisco"] = {
6501,
},
["Bexiga de Sangue"] = {
6509,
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
77533,
143917,
145690,
176342,
178964,
188889,
210002,
227316,
231495,
245414,
246394,
252694,
263315,
265685,
268310,
274612,
300415,
300464,
311333,
311806,
320139,
346000,
353227,
354767,
354851,
359911,
366949,
367879,
387538,
401840,
404320,
405269,
436324,
461223,
468888,
1294017,
},
["Rede"] = {
342261,
},
["Salto Heroico"] = {
361141,
427033,
436456,
439054,
},
["Murro"] = {
13491,
},
["Filling"] = {
6611,
},
["Raiva"] = {
6612,
67695,
194618,
236326,
},
["Grande Raiva"] = {
6613,
},
["Ação Desimpedida"] = {
6615,
172160,
},
["Poção de Raiva"] = {
6617,
},
["Grande Poção de Raiva"] = {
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
["Égua Baia"] = {
6648,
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
215648,
},
["Silêncio"] = {
18278,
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
["Espiral da Morte"] = {
361064,
},
["Instalando"] = {
6802,
299676,
472615,
472616,
472617,
472618,
472619,
472620,
1220584,
1220586,
1220588,
1220591,
},
["Extinguindo"] = {
6805,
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
["Fogo Feérico"] = {
13424,
13752,
},
["Decomposição de Força"] = {
13528,
},
["Toalhinha Úmida"] = {
7108,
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
["Respiração Aquática"] = {
7178,
11789,
44235,
48719,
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
28511,
29432,
53911,
},
["Proteção Gélida"] = {
7239,
17544,
28512,
53913,
},
["Proteção Sombria"] = {
7242,
17548,
28537,
53915,
},
["Proteção Sagrada"] = {
7245,
17545,
28538,
},
["Proteção Natural"] = {
7254,
17546,
28513,
53914,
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
["Rebotocar"] = {
18805,
23064,
},
["Brilho Ígneo"] = {
7363,
},
["Acender Tocha"] = {
7364,
133564,
},
["Subjugar"] = {
74763,
},
["Óleo de Fígado de Peixe"] = {
7396,
},
["Menor de Vida"] = {
7418,
7420,
},
["Menor de Absorção"] = {
7426,
},
["Menor de Esquiva"] = {
7428,
},
["Chave de Arco Voltaico"] = {
401219,
},
["Menor de Matador de Feras"] = {
7786,
},
["Runa do Destino do Vigor Insuperável"] = {
7434,
},
["Menor de Mana"] = {
7443,
},
["Inferior de Absorção"] = {
13538,
},
["Menor de Vigor"] = {
7457,
7863,
13378,
},
["Pesca"] = {
13620,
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
["Arremessar Poção"] = {
333213,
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
},
["Adicionar Dano de Fogo: Arma 04"] = {
7721,
},
["Menor de Impacto"] = {
7745,
},
["Inferior de Vida"] = {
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
["Menor de Versatilidade"] = {
7766,
},
["Menor de Proteção"] = {
7771,
},
["Inferior de Mana"] = {
7776,
},
["Menor de Força"] = {
7782,
},
["Menor de Acerto"] = {
7788,
},
["Inferior de Intelecto"] = {
7793,
13622,
},
["+5 Pesca"] = {
7823,
8083,
174479,
},
["+7 Pesca"] = {
7825,
},
["Albacora Arco-íris"] = {
7827,
},
["Bacalhau Escama-de-pedra"] = {
7828,
},
["Velocidade de Nado"] = {
7840,
8747,
},
["Poder Ígneo"] = {
7844,
25078,
},
["Vida"] = {
7857,
},
["Inferior de Versatilidade"] = {
7859,
13380,
13485,
13687,
},
["Runa do Destino da Quase Invencibilidade"] = {
7865,
},
["Camisa Azul Estilosa"] = {
7892,
},
["Camisa Verde Estilosa"] = {
7893,
},
["Calor"] = {
441110,
441115,
},
["Capturar Espírito"] = {
7914,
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
["Bomba de Fumaça"] = {
49075,
361150,
397312,
397313,
397314,
437229,
},
["Arremessar Dinamite"] = {
429418,
443259,
},
["Colocando Pingente"] = {
8001,
},
["Peixe Anormal"] = {
8063,
},
["+3 Pesca"] = {
15956,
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
["Armadura"] = {
8091,
8094,
8095,
11349,
12175,
33079,
43196,
44383,
58452,
58453,
89344,
},
["Intelecto"] = {
8096,
8097,
8098,
12176,
13822,
27945,
33078,
43195,
48099,
48100,
74202,
89347,
},
["Vigor"] = {
8099,
8100,
8101,
12178,
13648,
13817,
13836,
33081,
43198,
48101,
48102,
74200,
89345,
},
["Versatilidade"] = {
8112,
8113,
8114,
12177,
13642,
13659,
20024,
33080,
43197,
48103,
48104,
89342,
165534,
165543,
},
["Agilidade"] = {
8115,
8116,
8117,
11328,
12174,
13815,
13935,
23800,
27837,
33077,
43194,
58450,
58451,
89343,
96264,
},
["Força"] = {
8118,
8119,
8120,
12179,
13661,
13887,
23799,
33082,
43199,
58448,
58449,
89346,
},
["Vinhas Agarradoras"] = {
327827,
},
["Totem de Aterramento"] = {
372519,
397324,
397325,
397326,
},
["Zelo"] = {
8191,
},
["Vislumbre de Sapta"] = {
8202,
8898,
8899,
8900,
33019,
},
["Crescimento Gigantesco"] = {
8212,
},
["Peixe Anormal Cozido"] = {
8213,
},
["Delícia de Peixe Anormal"] = {
8238,
},
["Elixir de Crescimento Gigantesco"] = {
8240,
},
["Raio"] = {
13527,
23592,
59199,
308688,
},
["Bagata Vodu"] = {
8277,
},
["Detecção de Furtividade"] = {
12418,
23217,
38551,
},
["Comando do Fungafuça"] = {
8283,
},
["Armadilha"] = {
8312,
},
["Colete Brilho da Lua"] = {
8322,
},
["Dinamite Taca-fácil"] = {
8331,
8339,
23000,
},
["Desfibrilar"] = {
8342,
22999,
54732,
89022,
164729,
},
["Controle Remoto Universal"] = {
8344,
},
["Bênção de Julie"] = {
8348,
},
["Pureza"] = {
335056,
},
["Nevasca"] = {
341821,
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
["Atacando"] = {
176468,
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
["Enfurecer"] = {
12686,
},
["Vingança"] = {
351195,
},
["Ovo Assado com Ervas"] = {
8604,
},
["Carne de Urso Defumada"] = {
8607,
},
["Esfolamento"] = {
13698,
253059,
262315,
},
["Pedra de Regresso"] = {
8690,
401802,
},
["Conjurar Comida"] = {
8736,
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
["Escudo de Raios"] = {
82910,
},
["Manto de Seda Carmesim"] = {
8789,
},
["Omoplatas de Seda Carmesim"] = {
8793,
},
["Omoplatas Lazúli"] = {
8795,
},
["Cinto de Seda Terreno"] = {
8797,
},
["Veste de Seda Carmesim"] = {
8802,
},
["Evocar Esqueleto"] = {
17490,
69206,
},
["Dobrando Osso de Canela"] = {
8856,
},
["Botas-foguete Goblínicas"] = {
8892,
},
["Purificação Sagrada"] = {
8913,
82130,
},
["Encher Frasco de Jennea"] = {
8919,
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
["Energizar"] = {
9174,
59198,
70537,
190668,
},
["Velocidade de Corrida"] = {
9175,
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
["Reabastecer Mana II"] = {
9253,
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
["Bolha Arcana"] = {
397038,
},
["Punição Sagrada"] = {
13519,
},
["Ler Pergaminho"] = {
334036,
},
["Restaurar Energia"] = {
9512,
},
["Chá de Cardo"] = {
9513,
220668,
},
["Evocar Hiena de Caça"] = {
9515,
},
["Chamas Calcinantes"] = {
318293,
},
["Cajado Chave de Uldaman"] = {
9577,
},
["Amostra de Água"] = {
9583,
9584,
9586,
},
["Unir Medalhão com Bastão"] = {
9594,
},
["Unir Bastão com Medalhão"] = {
9595,
},
["Tornado de Aço"] = {
9632,
35131,
222634,
},
["Canal de Taumaturgia"] = {
9712,
},
["Liberdade"] = {
9774,
429026,
444082,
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
10011,
},
["Escudo Sagrado"] = {
9800,
433380,
433472,
433473,
433474,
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
["Braçadeiras de Escama de Mithril"] = {
9937,
},
["Luvas de Escama de Mithril"] = {
9942,
},
["Reflexão de Feitiço"] = {
361062,
397294,
397295,
397296,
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
["Omoplatas de Escama de Mithril"] = {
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
["O Despedaçador"] = {
10003,
},
["Florete Ofuscante de Mithril"] = {
10005,
},
["Lâmina Fantasma"] = {
10007,
},
["Martelo de Mithril Rúnico"] = {
10009,
},
["Estoque de Ébano"] = {
10013,
},
["Campeão Veraprata"] = {
10015,
},
["Infusão de Poder"] = {
187958,
},
["Sinalizdor"] = {
10113,
},
["Tolice de Arruela"] = {
10137,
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
16411,
21140,
454794,
},
["Sacrificar Fiandeira"] = {
10459,
},
["Chapéu Confortável de Couro"] = {
10490,
},
["Luvas de Escama de Tartaruga"] = {
10509,
},
["Omoplatas da Escapada Noturna"] = {
10516,
},
["Veste do Grande Vodu"] = {
10520,
},
["Peitoral Escorpídeo Resistente"] = {
10525,
},
["Omoplatas de Couro Silvestre"] = {
10529,
},
["Máscara do Grande Vodu"] = {
10531,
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
["Gato Bombaim"] = {
10673,
},
["Gato Crespo"] = {
10674,
},
["Gato Tigrado Preto"] = {
10675,
},
["Gato Tigrado Amarelo"] = {
10676,
},
["Gato Siamês"] = {
10677,
},
["Gato Tigrado Cinzento"] = {
10678,
},
["Gatinho Branco"] = {
10679,
},
["Cacatua"] = {
10680,
},
["Arara-jacinto"] = {
10682,
},
["Arara-da-asa-verde"] = {
10683,
},
["Senegal"] = {
10684,
},
["Galinha Ancona"] = {
10685,
},
["Barata da Cidade Baixa"] = {
10688,
},
["Mente Infalível"] = {
10692,
},
["Dominação Espiritual"] = {
10693,
},
["Dragonetinho Negro"] = {
10695,
},
["Dragonetinho Lazúli"] = {
10696,
},
["Dragonetinho Carmesim"] = {
10697,
},
["Dragonetinho Esmeralda"] = {
10698,
},
["Evocar Dragonetinho Brônzeo"] = {
10699,
},
["Sapo dos Bosques"] = {
10703,
},
["Sapo Arborícola"] = {
10704,
},
["Falcoruja"] = {
10706,
},
["Corujão-orelhudo"] = {
10707,
},
["Cão-da-pradaria Castanho"] = {
10709,
},
["Coelho-nevinhal"] = {
10711,
},
["Cobra Albina"] = {
10713,
},
["Cobra-rei Preta"] = {
10714,
},
["Cobra Marrom"] = {
10716,
},
["Cobra Carmesim"] = {
10717,
},
["Plantar Explosivos"] = {
10772,
},
["Sabre-da-noite Preto"] = {
16055,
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
17450,
},
["Raptor Turquesa"] = {
10796,
},
["Raptor Violeta"] = {
10799,
},
["Impacto Arcano"] = {
20883,
227171,
},
["Bandagem de Magitrama"] = {
10840,
},
["Conserto"] = {
316364,
316372,
316373,
316374,
316375,
333725,
},
["Mecanostruz Vermelho"] = {
10873,
},
["Gancho"] = {
212355,
},
["Mecanostruz Azul"] = {
10969,
},
["Álcool Fraco"] = {
11007,
42254,
42255,
42256,
42257,
42258,
42259,
42260,
42261,
42263,
42264,
43864,
43959,
43961,
305433,
},
["Álcool Comum"] = {
11008,
236818,
305436,
305438,
},
["Álcool Forte"] = {
11009,
46927,
279600,
305431,
305432,
},
["Evocar Martelo de Ferreiro"] = {
11209,
},
["Maior de Agilidade"] = {
11334,
20012,
20023,
34004,
42620,
104391,
},
["Armadura Grande"] = {
11348,
},
["Restauração"] = {
11359,
168935,
357775,
},
["Resistência"] = {
194286,
428914,
},
["Dádiva de Arthas"] = {
11371,
11466,
},
["Poção de Vinha Selvagem"] = {
11387,
11458,
},
["Detectar Morto-vivo"] = {
11389,
},
["Elixir Arcano"] = {
11390,
},
["Maior de Intelecto"] = {
11396,
20008,
60653,
74240,
},
["Sino de Shay"] = {
11402,
},
["Visão de Sonho"] = {
11403,
},
["Elixir dos Gigantes"] = {
11405,
},
["Elixir de Demonicídio"] = {
11406,
11477,
},
["Detectar Demônio"] = {
11407,
},
["Criar Marreta de Zul'Farrak"] = {
11435,
},
["Abrindo Baú"] = {
11437,
},
["Aleijar"] = {
18381,
},
["Agrilhoar Morto-vivo"] = {
58251,
},
["Armadura de Ossos"] = {
19409,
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
["Elixir de Visão de Sonhos"] = {
11468,
},
["Elixir de Gigantes"] = {
11472,
},
["Pigmento Fantasma"] = {
11473,
},
["Poder Sombrio"] = {
11474,
25073,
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
["Frasco Vazio"] = {
11513,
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
305434,
305435,
},
["Bagata"] = {
210873,
211004,
211010,
211015,
269352,
277778,
277784,
309328,
},
["Manoplas de Escama Dourada"] = {
11643,
},
["Chamado de Sul'Thraze"] = {
11654,
},
["Jang'thraze"] = {
258907,
},
["Sul'thraze"] = {
11658,
258933,
472302,
},
["Cavando em Busca de Cobalto"] = {
11757,
},
["Rabdomanceando"] = {
11758,
},
["Puncionar Armadura"] = {
11791,
17315,
144260,
},
["Abrindo Jaula"] = {
11792,
},
["Reativador do Gigafluxo Eletromagnético"] = {
245708,
},
["Evocar Edana Iragarra"] = {
11840,
},
["Capturar Arvoroso"] = {
11885,
},
["Capturar Fera"] = {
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
["Detectar Gahz'ridian"] = {
11992,
},
["Chapéu do Almirante"] = {
12022,
12081,
},
["Poder Arcano"] = {
32980,
},
["Kilt Colorido"] = {
12047,
},
["Evocação"] = {
45052,
},
["Colete de Magitrama Vermelho"] = {
12056,
},
["Cadeia de Raios"] = {
16921,
21179,
144230,
144240,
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
["Evocar Echeyaki"] = {
12189,
},
["Evocar Ishamuhale"] = {
12199,
},
["Frango Mecânico"] = {
12243,
},
["Extinguir Chama Eterna"] = {
31497,
},
["Bafo de Onça"] = {
12257,
},
["Perneiras de Bronze Prateado"] = {
12259,
},
["Sinal de Fumaça do Xisto"] = {
12283,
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
["Garra Voraz"] = {
223027,
},
["Bomba de Alto-explosivo"] = {
12543,
},
["Armadura Gélida"] = {
433214,
436528,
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
["Elixir Olho de Gato"] = {
12608,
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
12749,
},
["Esclarecimento"] = {
29601,
},
["Bandeira de Kadrak"] = {
12684,
},
["Drenar Vida"] = {
16375,
18815,
21170,
24585,
26693,
29155,
34696,
71838,
71839,
144231,
144237,
144241,
358831,
},
["Evocar Espírito Guinchador"] = {
12699,
},
["Coletando Precipitação Radioativa"] = {
12709,
},
["Morteiro Goblínico"] = {
13237,
},
["Insígnia de Mithril"] = {
12733,
},
["Encher Ovo de Hakkar"] = {
12735,
},
["Raio Gnômico da Morte"] = {
13278,
},
["Carga Sapadora Goblínica"] = {
13241,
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
321547,
},
["Botas-foguete Gnômicas"] = {
13141,
},
["Frango de Batalha Gnômico"] = {
23133,
},
["Casquete Gnômico de Controle Mental"] = {
13180,
},
["Pistola Dragônica Goblínica"] = {
13183,
},
["Maldição Vil"] = {
12938,
},
["Estilhaçar"] = {
454609,
454683,
454684,
454685,
},
["Raio Encolhedor"] = {
13006,
},
["Chá de Espinheira-dourada"] = {
13028,
},
["Chamado do Dragão"] = {
250093,
},
["Redomático"] = {
13120,
},
["Disco de Amplificação Mental"] = {
67799,
},
["Cinto de Prevenção de Ferimentos"] = {
13234,
},
["Desencantar"] = {
101985,
424039,
},
["Investida Impensada"] = {
22641,
},
["Impacto de Fogo"] = {
29633,
},
["Essência Mágica Maior"] = {
13361,
},
["Essência Mágica Inferior"] = {
13362,
},
["Espírito"] = {
419273,
},
["Inferior de Vigor"] = {
13501,
13631,
13644,
},
["Inferior de Força"] = {
13536,
},
["Tocha"] = {
43057,
1280636,
},
["Cultivar Pacote de Sementes"] = {
13399,
},
["Inferior de Proteção"] = {
13421,
13464,
},
["Abrindo Arca de Relíquia"] = {
13478,
},
["Ferida"] = {
13486,
14126,
16405,
17407,
18107,
144244,
454667,
},
["Lâmina Uivante"] = {
13490,
},
["Inferior de Acerto"] = {
13503,
},
["Inferior de Impacto"] = {
13529,
},
["Frango de Cerro Oeste"] = {
13548,
},
["Abrindo Cofre Sombrio"] = {
13564,
},
["Jato d'Água"] = {
213385,
297891,
},
["Velocidade de Montaria"] = {
48776,
48777,
377117,
},
["Mana"] = {
13607,
},
["Herborismo"] = {
13617,
},
["Menor de Atributos"] = {
13626,
},
["Inferior de Atributos"] = {
13700,
},
["Raspando"] = {
13630,
},
["Maior de Vida"] = {
13640,
},
["Inferior de Esquiva"] = {
13646,
27944,
},
["Inferior de Matador de Feras"] = {
13653,
},
["Inferior de Matador de Elementais"] = {
13655,
},
["Maior de Mana"] = {
13663,
},
["Inferior de Aparo"] = {
13689,
},
["Acerto"] = {
13693,
},
["Impacto"] = {
13695,
33993,
},
["Criar Manual da Rebimboca"] = {
13714,
14199,
},
["Emblema Fulgurante"] = {
13744,
},
["Maior de Defesa"] = {
13746,
},
["Granada de Fragmentação M73"] = {
13808,
},
["Atributos"] = {
13941,
27905,
},
["Maior de Vigor"] = {
13945,
20017,
20020,
74251,
},
["Maior de Força"] = {
13939,
20013,
},
["Avançado de Mineração"] = {
13841,
},
["Maior de Versatilidade"] = {
13846,
13905,
44508,
44509,
},
["Superior de Vida"] = {
13858,
},
["Avançado de Herborismo"] = {
13868,
},
["Menor de Velocidade"] = {
13890,
},
["Arma Ígnea"] = {
13898,
},
["Tempestade de Fogo"] = {
333097,
},
["Demonicídio"] = {
13915,
},
["Superior de Mana"] = {
13917,
},
["Menor de Aceleração"] = {
13948,
},
["Esquiva"] = {
13931,
25086,
44489,
46594,
},
["Maior de Impacto"] = {
13937,
44612,
},
["Maior de Acerto"] = {
13943,
},
["Perícia em Montaria"] = {
13947,
},
["Carga Eletrostática"] = {
13959,
245739,
},
["Evocar Aquementas"] = {
13978,
},
["Essência Abrasadora de Bael'Gar"] = {
13982,
},
["Suicídio de Missão"] = {
14050,
},
["Matança de Demônios"] = {
14097,
14098,
18079,
18087,
18212,
37651,
37652,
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
["Abolir Veneno"] = {
14253,
},
["Lançar Tocha"] = {
46747,
},
["Bolsa Seis Demônios"] = {
14537,
},
["Piche Ardente"] = {
71030,
},
["Fulminadora de Pétala Sangrenta"] = {
14806,
},
["Arremessar Cerveja Ferro Negro"] = {
14814,
},
["Bebendo"] = {
74431,
206548,
206807,
},
["Luz Calcinante"] = {
220164,
436586,
436589,
},
["Encher Ampola de Nagmara"] = {
14929,
},
["Evocar Espíritos Ancestrais"] = {
15033,
},
["Bombinha de Estimação"] = {
15048,
15628,
},
["Fumacinho"] = {
15049,
15633,
},
["Kit de Consertos Mecânicos"] = {
15057,
},
["Criar PX83-Enigmatron"] = {
15066,
},
["Dragoletinha"] = {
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
["Proteção de Cristal"] = {
15233,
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
["Amalgamação Arcana Inferior"] = {
15340,
15389,
15391,
15397,
15400,
15402,
15404,
15406,
},
["Coletar Água Abençoada"] = {
15491,
},
["Reviver Ringo"] = {
15591,
},
["Força de Vontade"] = {
15594,
242640,
469932,
},
["Coração Fumegante da Montanha"] = {
15596,
},
["Mão da Justiça"] = {
15600,
469927,
},
["Espada do Grão-general"] = {
248278,
470639,
},
["Alambique de Poder Infernal"] = {
15603,
},
["Fôlego Renovado"] = {
15604,
469930,
},
["Usar a Isca"] = {
15627,
},
["Explosão de Conhecimento"] = {
15646,
469925,
},
["Evocar Gato Comum"] = {
15647,
},
["Gatinho Corrompido"] = {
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
["Evocar"] = {
1315377,
168459,
1295724,
},
["Investida com Escudo"] = {
177259,
},
["Mecanostruz Branco Modelo B"] = {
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
["Empalar"] = {
34580,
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
["Capturar Filhote de Worg"] = {
15998,
},
["Filhote de Worg"] = {
15999,
},
["Draco-Incarcinatrix 900"] = {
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
["Sabre-de-gelo Ancião"] = {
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
["Proteção Cromática"] = {
16372,
},
["Leitura de Temperatura"] = {
16378,
},
["Impacto Gélido"] = {
16407,
18092,
18204,
18398,
19260,
20869,
144254,
304640,
308690,
},
["Aparecimento do Desafio a Urok"] = {
16447,
},
["Aranita Queimateia"] = {
16450,
},
["Impacto Causticante"] = {
16454,
},
["Dádiva de Pedra"] = {
16470,
309411,
470645,
},
["Vesícula de Peçonha Imatura"] = {
16537,
},
["Espetosso"] = {
16550,
},
["Adagavil"] = {
265083,
},
["Ira Chamejante"] = {
248175,
470641,
},
["Lamento da Banshee"] = {
353511,
},
["Elixir Nublacuca"] = {
16589,
},
["Shahram"] = {
345875,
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
107995,
109722,
109725,
193883,
},
["Adicionar Dano de Raio: Arma 03"] = {
16615,
},
["Coração de Leão"] = {
34513,
144232,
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
["Fumaça"] = {
382321,
452706,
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
["Combinar Patuás"] = {
16781,
},
["Rompechamas"] = {
75206,
},
["Evocar Shy-Rotam"] = {
16796,
},
["Congelamento Instantâneo"] = {
288164,
},
["Labareda"] = {
16898,
266949,
},
["Furacão"] = {
74223,
89086,
},
["Força do Campeão"] = {
16916,
144239,
},
["Dilaceração de Armadura"] = {
16928,
},
["Vingança do Ancestral"] = {
144243,
},
["Montante de Tório"] = {
16960,
},
["Desbasteiro de Lenhavil"] = {
16965,
},
["Martelo Tauxiado de Tório"] = {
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
["Investida Selvagem"] = {
441560,
441561,
},
["Gume Rúnico"] = {
16980,
},
["Orbe de Fogo"] = {
16982,
},
["Serenidade"] = {
16983,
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
["Destruir Tenda"] = {
17015,
},
["Colocando Tocha sinalizadora"] = {
17016,
},
["Aguardente Invernosa"] = {
17038,
},
["Artimanha de Alexei"] = {
17045,
},
["Aumentar Reputação"] = {
17047,
24226,
},
["Reivindicar Alma"] = {
17048,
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
},
["Borrifo de Água Purificada"] = {
17155,
},
["Coletando Amostra de Poço Lunar"] = {
17161,
},
["Soltar Yeti da Umi"] = {
17166,
},
["Disparo Sombrio"] = {
29632,
},
["Chave da Jaula da Pantera"] = {
17176,
},
["Dádiva da Vida"] = {
17179,
23725,
339643,
378283,
},
["Transmutar: Arcanita"] = {
17187,
},
["Salgueiro Intruso"] = {
265408,
},
["Salva de Setas Sombrias"] = {
108006,
109799,
109801,
},
["Sabre-de-gelo de Hibérnia"] = {
17229,
449133,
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
["Isqueiro do Fumaça"] = {
17283,
},
["Água Benta de Stratholme"] = {
17291,
},
["Nocautear"] = {
149813,
},
["Matador de Mortos-vivos"] = {
17319,
},
["Presa da Aranha de Cristal"] = {
17331,
},
["Beijo da Aranha"] = {
28866,
},
["Aurora Argêntea"] = {
17350,
},
["Vingadora Argêntea"] = {
265167,
},
["Canhão de Ectoplasma do Egan"] = {
17368,
},
["Dominação"] = {
359526,
359593,
},
["Círculo de Fogo"] = {
17447,
470626,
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
},
["Mecanostruz Azul-gelo Modelo A"] = {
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
372826,
},
["Achar Fragmento de Relíquia"] = {
17474,
},
["Corcel da Morte de Rivendare"] = {
17481,
},
["Retribuição"] = {
17495,
},
["Marretão do Malone"] = {
364917,
472303,
},
["Quebra-alma"] = {
472174,
},
["Poção Potente de Raiva"] = {
17552,
},
["Raiva Potente"] = {
17528,
},
["Elixir dos Sábios"] = {
17535,
17555,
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
["Elixir Arcano Maior"] = {
17539,
17573,
},
["Grande Escudopétreo"] = {
17540,
},
["Proteção Arcana"] = {
17549,
28536,
53910,
},
["Poção Superior de Mana"] = {
17553,
},
["Elixir de Defesa Superior"] = {
17554,
},
["Poção Elevada de Cura"] = {
17556,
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
1257698,
},
["Petrificação"] = {
17624,
240888,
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
["Poção de Petrificação"] = {
17634,
},
["Frasco de Sabedoria Destilada"] = {
17636,
},
["Frasco de Poder Supremo"] = {
17637,
},
["Uivo da Banshee"] = {
17639,
},
["Raios de Ramstein"] = {
17668,
},
["Ordem da Aurora Argêntea"] = {
17670,
},
["Descanso"] = {
96104,
},
["Pandinha"] = {
17707,
},
["Diablinho"] = {
17708,
},
["Zergnídeo"] = {
17709,
},
["Cura da Pedra Vital"] = {
17712,
},
["Furtividade 5"] = {
17746,
},
["Elegantérrimo"] = {
17816,
},
["Ilusão Escarlate"] = {
19690,
},
["Biscoito de Maná Enriquecido"] = {
18071,
},
["Matador de Mortos-vivos 30"] = {
18074,
},
["Matador de Mortos-vivos 45"] = {
18098,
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
["Matador de Mortos-vivos 66"] = {
18198,
},
["Matança de Feras 60"] = {
18207,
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
["Cozinheiro Artífice"] = {
19887,
},
["Dever do Diretor"] = {
18264,
},
["Chamar Grifo de Ossos"] = {
18277,
},
["Morto por Camponês"] = {
18307,
18308,
93742,
},
["Assombrado"] = {
53768,
170950,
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
["Túnica de Runatrama"] = {
18407,
},
["Colete de Brasatrama"] = {
18408,
},
["Luvas de Friotrama"] = {
18411,
},
["Luvas de Brasatrama"] = {
18412,
},
["Manto de Brasatrama"] = {
18418,
},
["Calças de Tecido Vil"] = {
18419,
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
["Calças de Lumetrama"] = {
18439,
},
["Perneiras de Lunatrama"] = {
18440,
},
["Capuz de Tecido Vil"] = {
18442,
},
["Bolsa de Lunatrama"] = {
18445,
},
["Colete de Lunatrama"] = {
18447,
},
["Omoplatas de Lunatrama"] = {
18448,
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
["Luvas de Proficiência em Feitiçaria"] = {
18454,
},
["Bolsa sem Fundo"] = {
18455,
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
["Bênção dos Céus"] = {
18787,
},
["Concentração"] = {
78993,
90900,
},
["Percepção"] = {
18820,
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
["Restaurar Vida"] = {
18956,
18957,
33510,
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
["Kodo Esverdeado"] = {
18992,
},
["Cavalgar Kodo"] = {
45875,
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
["Manto de Escama de Onyxia"] = {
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
["Peitoral de Escama de Onyxia"] = {
19106,
},
["Perneiras de Escama de Dragão Preta"] = {
19107,
},
["Precisão"] = {
44488,
59619,
60340,
74232,
74236,
104398,
},
["Chá com Açúcar"] = {
19199,
},
["Plantando Explosivos do Fumaça"] = {
19250,
},
["Firmeza"] = {
27954,
},
["Evocar Yeti Mecânico"] = {
19363,
},
["Matança de Feras 33"] = {
19380,
},
["Gema da Serpente"] = {
19470,
},
["Aplicar Remédio"] = {
19512,
62644,
220415,
},
["Domar Urso Garra de Gelo"] = {
19548,
},
["Coletar Amostra de Água"] = {
19564,
19565,
},
["Colocar Imã Fantasma"] = {
19588,
},
["Velocidade do Javali"] = {
34008,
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
["Matança de Feras 18"] = {
19691,
144340,
},
["Inferno"] = {
165988,
},
["Bem Alimentado"] = {
134094,
165802,
168349,
174062,
174077,
174078,
174079,
174080,
267948,
267949,
267950,
267951,
308629,
327707,
327714,
327860,
327877,
340111,
},
["Usar Badulaque"] = {
19719,
},
["Combinar Pingentes"] = {
19720,
},
["Gadanhorror"] = {
19755,
},
["Granada de Tório"] = {
19769,
19790,
},
["Sapo Realista"] = {
19772,
},
["Inspirar"] = {
325942,
},
["Lança Flamejante"] = {
66588,
},
["Bomba de Ferro Negro"] = {
19784,
19799,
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
["Tiro Tranquilizante"] = {
19801,
},
["Dragonete de Arcanita"] = {
19804,
19830,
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
["Fazer-se de Morto"] = {
209997,
},
["Óculos do Mestre Engenheiro"] = {
19825,
},
["Rifle Impecável de Arcanita"] = {
19833,
},
["Cozinheiro Perito"] = {
19886,
},
["Ilusão: Draconiano Negro"] = {
19937,
},
["Despertar Operário"] = {
19938,
268033,
},
["Superior de Força"] = {
20010,
},
["Superior de Vigor"] = {
20011,
104397,
},
["Superior de Intelecto"] = {
74235,
104403,
},
["Maior de Atributos"] = {
20025,
44616,
},
["Superior de Agilidade"] = {
25080,
44500,
44589,
},
["Elevado de Vida"] = {
20026,
},
["Elevado de Mana"] = {
20028,
},
["Superior de Versatilidade"] = {
20009,
},
["Superior de Defesa"] = {
20015,
},
["Vitalidade"] = {
20016,
20885,
21593,
21595,
21596,
21599,
27948,
},
["Arrepio Gélido"] = {
20029,
},
["Superior de Impacto"] = {
20030,
},
["Superior de Acerto"] = {
20031,
},
["Roubo de Vida"] = {
20032,
},
["Arma Profana"] = {
20033,
},
["Cruzado"] = {
20034,
},
["Elevado de Versatilidade"] = {
20035,
33990,
44593,
},
["Elevado de Intelecto"] = {
20036,
27968,
34001,
104445,
},
["Essência Eterna Maior"] = {
20039,
},
["Essência Eterna Inferior"] = {
20040,
},
["Nulificador do Lorde-comandante"] = {
20211,
},
["Semente Encantada de Gaia"] = {
20269,
},
["Capturando Cupins"] = {
20274,
},
["Enterrar Restos Mortais de Samuel"] = {
20364,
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
["Regeneração"] = {
38325,
},
["Fúria Sangrenta"] = {
24571,
},
["Resistência à Sombra"] = {
302356,
},
["Rapidez"] = {
191644,
},
["Ceifavento"] = {
265236,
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
29624,
},
["Evocar Estandarte"] = {
20737,
},
["Triagem"] = {
20804,
},
["Aura Vampírica"] = {
225130,
334547,
443855,
445046,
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
["Dano de Espinhos +1"] = {
20888,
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
["Escorregadio"] = {
280619,
},
["Rede de Anuniaq"] = {
21014,
},
["Enlevo Melodioso"] = {
21050,
},
["Eco de Arquimonde"] = {
21079,
},
["Calafrio"] = {
428644,
},
["Biscoito de Gengibre"] = {
21143,
},
["Batida de Ovo do Véu de Inverno"] = {
21144,
},
["Gemada"] = {
21149,
},
["Rasgatripas"] = {
21151,
69180,
69181,
},
["Treme-terra"] = {
21152,
375366,
},
["Gume Rasgaosso"] = {
21153,
},
["Olho de Sulfuras"] = {
21160,
},
["Martelo de Sulfuron"] = {
21161,
265240,
},
["Bola de Neve"] = {
21343,
25677,
401751,
},
["Olho de Rúben no Céu"] = {
21171,
21425,
},
["Evocar Golpeforte"] = {
21180,
},
["Evocar Golpe Sombrio"] = {
21181,
},
["Ceifa-espinhaço"] = {
21185,
},
["Aspecto de Neptulon"] = {
21332,
},
["Berserk"] = {
59621,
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
["Nuvem de Esporos"] = {
32642,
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
["Focinheira de Lobo do Gelo"] = {
21794,
},
["Soterrador"] = {
74246,
},
["Boneco de Neve"] = {
21848,
},
["Bandeira de Desafio"] = {
21855,
},
["Coleira de Carneiro de Alterac"] = {
21866,
},
["Custo de Metamorfose de Druida Reduzido"] = {
38314,
},
["Coletar Líquido Cristalino Laranja"] = {
21884,
},
["Curar Cipó Caule Torpe"] = {
21885,
},
["Meditação"] = {
343141,
},
["Limiar do Inverno"] = {
21913,
},
["Poder Gélido"] = {
21920,
25074,
},
["Elixir de Poder Gélido"] = {
21923,
},
["Poder do Inverno"] = {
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
["Manifestar Espírito"] = {
21960,
},
["Marca do Escolhido"] = {
21969,
},
["Tormentária"] = {
21992,
},
["Portal Demoníaco"] = {
113902,
},
["Filé Macio de Lobo"] = {
22480,
},
["Encher Frasco de Ametista"] = {
22562,
},
["Revocar"] = {
196079,
196080,
262100,
},
["Evocar Ar'lia"] = {
22567,
},
["Brilhante (Preto)"] = {
22578,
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
244041,
},
["Raiva de Eskhandar"] = {
22640,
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
["Redução da Duração de Desarmar"] = {
43588,
},
["Poder Mágico"] = {
22749,
27917,
32956,
35337,
36432,
39201,
47816,
48875,
51984,
62959,
144130,
},
["Poder de Cura"] = {
22750,
23802,
25079,
28491,
36347,
},
["Fúria do Lobo do Gelo"] = {
175618,
},
["Pedra de Afiar Elemental"] = {
22756,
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
},
["Respiração Aquática Maior"] = {
22807,
175844,
},
["Fragmentos Estelares"] = {
184876,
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
["Aumentar Dano Mágico Morto-vivo 35"] = {
22849,
},
["Dano de Ajudante de Caçador Aumentado"] = {
22854,
},
["Dano de Seta de Fogo de Diabrete Aumentado"] = {
22855,
},
["Retaliação"] = {
52423,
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
["Cravando Lâmina em Onyxia"] = {
22906,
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
["Fundir Elemêntio Encantado"] = {
22967,
},
["Fúria de Illidan"] = {
22988,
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
170479,
170482,
},
["Alarmobô Gnômico"] = {
23096,
},
["Evocar Alarmobô Gnômico"] = {
23004,
},
["Carga Poderosa de Cequatrum"] = {
23008,
23080,
},
["Evocar Órfão"] = {
23012,
23013,
282839,
283612,
1228497,
1230155,
1230183,
1230185,
},
["Prisão de Cristal"] = {
23015,
},
["Aumento da Absorção do Escudo de Mana"] = {
23037,
144318,
144319,
},
["Chamar Anátema"] = {
23041,
},
["Chamar Bênção"] = {
23042,
},
["Retardo de Lançamento de Impacto Mental Reduzido"] = {
23043,
},
["Aumento da Duração de Grito Psíquico"] = {
23044,
},
["Retardo de Lançamento de Dor Lancinante Reduzido"] = {
23046,
},
["Aumentar Duração de Disparada"] = {
23049,
},
["Acendendo Kroshius"] = {
23054,
},
["Fix Ritual Bell (DND)"] = {
23058,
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
["Arremessar Rocha"] = {
23065,
409277,
462168,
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
["Refletor de Chamas Hiperradiante"] = {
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
["Porta da Morte"] = {
48810,
},
["Refletor de Gelo"] = {
23131,
},
["Refletor de Sombras"] = {
23132,
172691,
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
["Equilíbrio entre Luz e Sombra"] = {
23151,
},
["Evocar Corcel Medonho Zorotiano"] = {
23152,
},
["Redução de Concentração de Tiro Arcano"] = {
23157,
},
["Mácula das Sombras"] = {
23179,
},
["Liberar Diabrete"] = {
23180,
213451,
},
["Formação de Rhok'delar"] = {
23192,
},
["Colocar Áugure"] = {
23204,
},
["Exorcizar Espíritos"] = {
23208,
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
["Bênção"] = {
23236,
222275,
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
},
["Poder Efêmero"] = {
23271,
},
["Selo do Cruzado Aprimorado Aumento de Julgamento"] = {
23300,
144306,
144307,
144308,
144309,
144310,
144311,
},
["Estandarte da Lâmina de Ébano"] = {
23301,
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
["Magia Selvagem"] = {
53909,
},
["Mordelisca Albina"] = {
23428,
},
["Mordelisca Cabeçuda"] = {
23429,
},
["Mordelisca Verde"] = {
23430,
},
["Mordelisca Couraçada"] = {
23431,
},
["Mordelisca Falconil"] = {
23432,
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
308250,
},
["Colocando Mensagem para os Martelo Feroz"] = {
23514,
},
["Pequeno Dragão Vermelho"] = {
23530,
},
["Pequeno Dragão Verde"] = {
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
["Subterfúgio"] = {
25084,
},
["Bucha"] = {
23595,
353529,
},
["Tiro de Dispersão"] = {
191164,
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
265270,
},
["Guarda Negra"] = {
23652,
},
["Ocaso"] = {
23653,
213782,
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
32955,
39200,
},
["Espiral Etérea"] = {
23701,
},
["Aura do Dragão Azul"] = {
23688,
},
["Biscoito de Maná de Alterac"] = {
23692,
},
["Água da Fonte de Alterac"] = {
23698,
},
["Força Incontrolável"] = {
299321,
299322,
299323,
299324,
},
["Poder dos Presamatos"] = {
23703,
},
["Soqueira dos Presamatos"] = {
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
},
["Bênção do Livro Preto"] = {
23720,
},
["Infuso Arcano"] = {
23721,
},
["Pensapresto"] = {
23723,
},
["Runa Metamórfica"] = {
23724,
},
["Totem Peçonhento"] = {
23726,
},
["Luz Ofuscante"] = {
23733,
},
["Em Harmonia com a Natureza"] = {
23734,
},
["Égide de Preservação"] = {
23780,
},
["Antipeçonha Poderoso"] = {
23786,
23787,
},
["Argênteo de Versatilidade"] = {
23801,
},
["Potente de Versatilidade"] = {
23803,
104393,
},
["Potente de Intelecto"] = {
23804,
60344,
96262,
},
["Jublinho"] = {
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
},
["Arremessar Fogo Líquido"] = {
260728,
},
["Poder Antigo"] = {
35733,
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
},
["Signo do Sincretista"] = {
24160,
},
["Abraço da Morte"] = {
24161,
334728,
},
["Chamado do Falcão"] = {
24162,
},
["Abraço Protetor do Voduzeiro"] = {
24163,
},
["Presença de Visão"] = {
24164,
},
["Mandinga Azarenta"] = {
24165,
},
["Aura Profética"] = {
24167,
},
["Carícia do Animista"] = {
24168,
},
["Martelo da Justiça Aprimorado"] = {
24188,
},
["Palavra de Poder Aprimorada: Escudo"] = {
24191,
},
["Tributo a Uther"] = {
24194,
},
["Tributo a Grom"] = {
24195,
},
["Aumentar Dano Mágico Morto-vivo 48"] = {
24197,
},
["Runa da Aurora"] = {
24198,
},
["Decapitar"] = {
25669,
},
["Raptor Razzashi Veloz"] = {
24242,
},
["Enfileirar Cabeças"] = {
24245,
},
["Corte Zulian"] = {
24251,
},
["Tigre Zulian Veloz"] = {
24252,
},
["Sibilo da Serpente"] = {
24254,
},
["Golpe Esmagador de Jeklik"] = {
24257,
},
["Extinguir"] = {
24264,
68283,
},
["Acelerador Cerebral de Mar'li"] = {
24268,
},
["Punctured Voodoo Doll DRU DND"] = {
24279,
},
["Punctured Voodoo Doll HUN DND"] = {
24280,
},
["Punctured Voodoo Doll ROG DND"] = {
24281,
},
["Punctured Voodoo Doll MAG DND"] = {
24282,
},
["Punctured Voodoo Doll PRT DND"] = {
24284,
},
["Punctured Voodoo Doll PAL DND"] = {
24285,
},
["Punctured Voodoo Doll SHM DND"] = {
24288,
},
["Punctured Voodoo Doll WAR DND"] = {
24289,
},
["Punctured Voodoo Doll WLK DND"] = {
24290,
},
["Matança de Dragões 48"] = {
24291,
},
["Matança de Dragões 117"] = {
24292,
},
["+14 Pesca"] = {
24301,
174481,
},
["Linha de Pesca de Etérnio"] = {
24302,
},
["Guilhotina"] = {
1291728,
},
["Sifão de Sangue"] = {
264108,
273516,
},
["Lançamento do Pontal do Pagle – Criar Isca para Gambalama"] = {
24325,
},
["Sangue Corrompido"] = {
253927,
},
["Mojo"] = {
24346,
43918,
},
["Mestre Pescador"] = {
24347,
},
["Resistência ao Medo 4"] = {
24351,
},
["Fúria Demossauro"] = {
24352,
},
["Instinto Primevo"] = {
50708,
273987,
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
["Elixir Potente de Sangue de Troll"] = {
24361,
24368,
},
["Elixir de Sangue de Mago"] = {
24363,
24365,
},
["Ação Desimpedida Ativa"] = {
24364,
},
["Poção Maior do Sono sem Sonhos"] = {
24366,
},
["Poção de Ação Vivaz"] = {
24367,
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
24388,
35409,
308776,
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
24427,
},
["Cortar Tendão Aprimorado"] = {
24428,
},
["Contrafeitiço Aprimorado"] = {
24429,
},
["Chuva de Fogo/Fogo do Inferno Aprimorados"] = {
24430,
},
["Fingir de Morto Aprimorado"] = {
24432,
},
["Chute Aprimorado"] = {
24434,
},
["Luz Brilhante"] = {
24498,
},
["Escudo Carregado"] = {
24499,
},
["Reconcentrar"] = {
24531,
},
["Estouro de Energia"] = {
24532,
},
["Toque de Cura Ágil"] = {
24542,
},
["Destruição Maciça"] = {
24543,
},
["Potência Arcana"] = {
24544,
},
["Cura Rápida"] = {
24546,
},
["Armadura Frágil"] = {
24574,
},
["Carretel Quebrado de Pagle"] = {
24610,
},
["Poder Instável"] = {
24658,
},
["Força Inquieta"] = {
24661,
},
["Murquinho"] = {
24696,
},
["Peitoral de Escama de Sonhos"] = {
24703,
},
["Lançar Bomba Fedida"] = {
24706,
},
["Fantasia de Pirata"] = {
24717,
},
["Fantasia de Ninja"] = {
24718,
},
["Fantasia de Gnomo Leproso"] = {
24719,
},
["Gostosura"] = {
354058,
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
["Desenhar Glifos Antigos"] = {
24815,
95168,
},
["Megalito Sagrado"] = {
24833,
},
["Braçadeiras Cospefogo"] = {
24846,
},
["Manoplas Cospefogo"] = {
24847,
},
["Peitoral Cospefogo"] = {
24848,
},
["Braçadeiras Espreitareia"] = {
24849,
},
["Manoplas Espreitareia"] = {
24850,
},
["Peitoral Espreitareia"] = {
24851,
},
["Totem Fonte de Mana"] = {
24854,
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
96030,
97187,
100052,
},
["Lurky"] = {
24988,
},
["Matador de Elementais"] = {
74211,
},
["Impacto Ácido"] = {
24993,
},
["Cura das Eras"] = {
24998,
},
["Totem de Espírito"] = {
79614,
},
["Murki"] = {
25018,
},
["Lança-chamas"] = {
65308,
76420,
78141,
273279,
417740,
472625,
},
["Lançar Foguete"] = {
273417,
},
["Rum Rumsey Claro"] = {
25037,
},
["Ameaça"] = {
25072,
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
["Gosmícula Nojenta"] = {
25162,
},
["Amuleto da Lua"] = {
25207,
25339,
},
["Colar Dourado Pesado da Batalha"] = {
25211,
25320,
},
["Anel de Pedra-da-lua Perversa"] = {
25323,
},
["Fogos de Artifício"] = {
25465,
127933,
},
["Pingente do Escudo de Ágata"] = {
25606,
25610,
},
["Pingente de Jade do Impacto"] = {
25607,
25618,
},
["Pingente de Citrino de Cura Dourada"] = {
25608,
25622,
},
["Soqueiras Pesadas de Ferro"] = {
25612,
},
["Pingente Rosa de Prata"] = {
25614,
},
["Anel de Citrino Fulgurante"] = {
25617,
},
["Olho de Jade"] = {
25619,
},
["Costeletas Sinistronas de Quiméroco do Funesto"] = {
25659,
},
["Reindeer"] = {
25675,
},
["Narain!"] = {
25688,
},
["Bom Pro Cérebro"] = {
25690,
25691,
25692,
25693,
42309,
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
["Energia Primeva"] = {
1225835,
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
["Dissipar"] = {
441153,
},
["Bombinhas"] = {
25822,
},
["Holofote"] = {
25823,
467730,
},
["Tubarinho"] = {
25849,
},
["Cabeça nas Nuvens"] = {
25851,
60060,
},
["Caneca Festiva Vazia"] = {
25853,
},
["Tanque de Batalha Qiraji Preto"] = {
26656,
},
["Golpe Terreno"] = {
25891,
},
["Dádiva da Terra"] = {
25892,
65115,
},
["Dano da Arma"] = {
25901,
26596,
26598,
33488,
40723,
},
["Impacto de Feitiço"] = {
25906,
},
["Tanque de Batalha Qiraji Azul"] = {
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
["Yeti Mecânico Pacato"] = {
26010,
26011,
},
["Vindicação"] = {
441092,
441093,
},
["Busca de Justiça"] = {
441564,
441565,
441566,
},
["Amoras do Botão Selvagem"] = {
26030,
},
["Bonequinho de Neve"] = {
26045,
},
["Tanque de Batalha Qiraji Vermelho"] = {
26054,
},
["Tanque de Batalha Qiraji Amarelo"] = {
26055,
},
["Tanque de Batalha Qiraji Verde"] = {
26056,
},
["Defensor dos Presamatos"] = {
26066,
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
["Tremor"] = {
398873,
},
["Vestígio de Loucura"] = {
26108,
},
["Reputação em Ventobravo"] = {
420226,
},
["Reputação em Orgrimmar"] = {
420225,
},
["Percepção Obsidiana"] = {
26166,
},
["Aguilhões Quitinosos"] = {
26168,
},
["Dim Sum"] = {
26263,
},
["Criar Pedra de Eluna"] = {
26265,
},
["Poder de Fogo Maior"] = {
26276,
},
["Elixir de Poder de Fogo Maior"] = {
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
},
["Foguete Branco Pequeno"] = {
26294,
},
["Foguete Amarelo Pequeno"] = {
26295,
},
["Criar Lançador de Foguete de Fogos de Artifício"] = {
26298,
},
["Criar Lançador de Foguetes de Salva"] = {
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
},
["Foguete Vermelho Grande"] = {
26336,
26422,
185696,
},
["Foguete Branco Grande"] = {
26337,
},
["Foguete Amarelo Grande"] = {
26338,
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
463301,
},
["Bênção de Eluna"] = {
247066,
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
129586,
},
["Lançador de Salva de Fogos de Artifício"] = {
26443,
},
["Escudo Mercurial"] = {
26463,
},
["Escudo Persistente"] = {
26467,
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
["Rena-do-inverno"] = {
26529,
},
["Ajudante do Papai Inverno"] = {
26533,
},
["Pequeno Ajudante do Inverno"] = {
26541,
},
["Coruja de Jade"] = {
26551,
120501,
131897,
},
["Evocar Portal de Arlote"] = {
26560,
},
["Pingente de Água-marinha do Guerreiro"] = {
26562,
},
["Lebre Dourada"] = {
26571,
},
["Pantera de Pérola Negra"] = {
26576,
},
["Furtividade 3"] = {
26578,
},
["Caranguejo de Veraprata"] = {
26581,
},
["Abrindo Arca do Escaravelho"] = {
26587,
},
["Abrindo Arca do Escaravelho Maior"] = {
26588,
},
["Javali de Veraprata"] = {
26593,
},
["Serpente de Rubi"] = {
26599,
},
["Coruja de Esmeralda"] = {
26600,
},
["Coroa Rubra"] = {
26605,
},
["Caranguejo de Diamante Preto"] = {
26609,
},
["Escorpídeo de Ferro Negro"] = {
26614,
},
["Curar Veneno"] = {
26677,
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
["Peça de Etertrama Imbuída"] = {
26747,
},
["Bolsa de Etertrama Imbuída"] = {
26749,
},
["Peça de Almatrama"] = {
26750,
},
["Lunatrama Primeva"] = {
26751,
},
["Cinto de Fogo Místico"] = {
26752,
},
["Luvas de Fogo Místico"] = {
26753,
},
["Veste de Fogo Místico"] = {
26754,
},
["Bolsa de Fogo Místico"] = {
26755,
},
["Omoplatas de Umbratrama Congeladas"] = {
26756,
},
["Botas de Umbratrama Congeladas"] = {
26757,
},
["Veste de Umbratrama Congelada"] = {
26758,
},
["Bolsombra Ebânea"] = {
26759,
},
["Cinto de Lunatrama Primeva"] = {
26760,
},
["Omoplatas de Lunatrama Primeva"] = {
26761,
},
["Veste de Lunatrama Primeva"] = {
26762,
},
["Bolsa de Lunatrama Primeva"] = {
26763,
},
["Veste de Etertrama"] = {
26773,
},
["Túnica de Etertrama"] = {
26774,
},
["Calças de Etertrama Imbuída"] = {
26775,
},
["Botas de Etertrama Imbuída"] = {
26776,
},
["Veste de Etertrama Imbuída"] = {
26777,
},
["Túnica de Etertrama Imbuída"] = {
26778,
},
["Luvas de Almatrama"] = {
26779,
},
["Omoplatas de Almatrama"] = {
26780,
},
["Colete de Almatrama"] = {
26781,
},
["Braçadeiras de Arcanotrama"] = {
26782,
},
["Botas de Arcanotrama"] = {
26783,
},
["Veste de Arcanotrama"] = {
26784,
},
["Fragmento da Estrela Caída"] = {
26789,
},
["Toalha de Piquenique"] = {
26846,
},
["Estatueta – Lebre Dourada"] = {
26873,
},
["Estatueta – Pantera de Pérola Negra"] = {
26875,
},
["Coroa Rubi de Restauração"] = {
26878,
},
["Estatueta – Caranguejo de Veraprata"] = {
26881,
},
["Estatueta – Javali de Veraprata"] = {
26882,
},
["Guardião Água-marinha"] = {
26887,
},
["Anel Cravejado de Gemas"] = {
26896,
},
["Colar de Impacto de Opala"] = {
26897,
},
["Coração Partido"] = {
71909,
},
["Dar Bracelete da Amizade"] = {
26899,
},
["Estatueta – Serpente de Rubi"] = {
26900,
},
["Coroa da Destruição Esmeralda"] = {
26906,
},
["Estatueta – Coruja de Esmeralda"] = {
26909,
},
["Anel das Sombras Amargas"] = {
26910,
},
["Estatueta – Caranguejo de Diamante Preto"] = {
26912,
},
["Estatueta – Escorpídeo de Ferro Negro"] = {
26914,
},
["Colar da Torre Diamante"] = {
26915,
},
["Pingente de Espada de Arcanita"] = {
26918,
},
["Coroa de Sangue"] = {
26920,
},
["Bandagem de Etertrama"] = {
27032,
},
["Bandagem Grossa de Etertrama"] = {
27033,
},
["Furtividade +8"] = {
27037,
},
["Vida de Ajudante Aumentada +3%"] = {
27038,
},
["Crítico de Ajudante Aumentado +2%"] = {
27043,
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
},
["Armadura de Ajudante Aumentada +10%"] = {
27225,
},
["Gurky"] = {
27241,
},
["Sifão de Energia"] = {
65008,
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
},
["Gatilho de Drenar Mana"] = {
27522,
},
["Armadura Obsidiana"] = {
27539,
},
["Gatilho de Silêncio"] = {
27561,
},
["Ligeirinho Coração"] = {
27570,
},
["Cascata de Rosas"] = {
27571,
},
["Enamorado"] = {
374906,
},
["Cinto Pesado de Obsidiana"] = {
27585,
},
["Escudo Serrilhado Obsidiano"] = {
27586,
},
["Peitoral Grosso de Obsidiana"] = {
27587,
},
["Cinto Leve de Obsidiana"] = {
27588,
},
["Garra Negra do Destruidor"] = {
27589,
},
["Túnica de Malha de Obsidiana"] = {
27590,
},
["Revelador Extradimensional de Fantasmas"] = {
27616,
},
["Bloco de Gelo"] = {
361059,
397291,
397292,
397293,
},
["Cortar Asas"] = {
105759,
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
27675,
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
["Aceleração Nitrosa"] = {
55016,
},
["Detonar Mana"] = {
92601,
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
["Runa Negra"] = {
27869,
},
["Briga"] = {
27899,
},
["Maior de Esquiva"] = {
27906,
47051,
47766,
},
["Bastão Disciplinador"] = {
27907,
},
["Superior de Cura"] = {
27911,
},
["Primário de Versatilidade"] = {
27913,
33991,
},
["Fortitude"] = {
27914,
27950,
67699,
67753,
},
["[PH] Get Token"] = {
27922,
},
["Aparo"] = {
27946,
},
["Destreza"] = {
27951,
},
["Excepcional de Vida"] = {
27957,
},
["Excepcional de Mana"] = {
27958,
},
["Excepcional de Atributos"] = {
27960,
},
["Elevado de Armadura"] = {
27961,
},
["Elevado de Acerto"] = {
27967,
},
["Potência"] = {
27972,
268523,
},
["Elevado de Poder Mágico"] = {
27975,
33997,
},
["Elevado de Agilidade"] = {
27977,
44529,
54494,
60663,
74213,
},
["Fogo Solar"] = {
27981,
},
["Congelar Alma"] = {
27982,
},
["Mangusto"] = {
27984,
},
["Surto de Feitiço"] = {
28003,
},
["Mestre de Batalha"] = {
28004,
},
["Óleo Superior de Mana"] = {
28013,
28016,
},
["Óleo Superior de Teurgo"] = {
28017,
28019,
},
["Pó Arcano"] = {
28021,
},
["Estilhaço Prismático Grande"] = {
28022,
},
["Velocidade da Luz"] = {
60346,
},
["Criar Ar Primevo"] = {
28100,
},
["Criar Terra Primeva"] = {
28101,
},
["Criar Fogo Primevo"] = {
28102,
},
["Criar Água Primeva"] = {
28103,
},
["Criar Sombra Primeva"] = {
28104,
},
["Criar Mana Primevo"] = {
28105,
},
["Criar Vida Primeva"] = {
28106,
},
["Clarão"] = {
333976,
452222,
},
["Surto de Poder"] = {
29271,
29308,
},
["Poder do Guardião"] = {
28142,
28143,
28144,
28145,
},
["Portal: Karazhan"] = {
28148,
},
["Guarda Selvagem"] = {
28161,
},
["Guardassombra"] = {
28165,
},
["Ascendência"] = {
28200,
458573,
463095,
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
["Evocando Aquantion"] = {
28226,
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
["Posicionar Cristal Infuso"] = {
28247,
},
["Escondidinho Crocante de Aranha"] = {
28267,
},
["Cardossangue"] = {
28273,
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
["Queimar Cadáveres Mumificados de Trolls"] = {
28451,
},
["Impacto Negro"] = {
215444,
},
["Peitoral Vinaferro"] = {
28461,
},
["Luvas Vinaferro"] = {
28462,
},
["Cinto Vinaferro"] = {
28463,
},
["Elmo de Sarça"] = {
28472,
},
["Botas de Sarça"] = {
28473,
},
["Cinto de Sarça"] = {
28474,
},
["Colete Silvestre"] = {
28480,
},
["Coroa Silvestre"] = {
28481,
},
["Omoplatas Silvestres"] = {
28482,
},
["Trago Flagelicida"] = {
28486,
},
["Terky"] = {
28487,
},
["Infusão Flagelicida"] = {
28488,
},
["Camuflagem"] = {
28489,
259332,
},
["Elevado de Força"] = {
28490,
33995,
96261,
},
["Poder Gélido Elevado"] = {
28493,
},
["Poção de Força Insana"] = {
28494,
28550,
},
["Detecção de Furtividade Maior"] = {
28496,
},
["Agilidade Potente"] = {
28497,
},
["Poder de Fogo Elevado"] = {
28501,
},
["Armadura Elevada"] = {
28502,
33992,
},
["Poder Sombrio Elevado"] = {
28503,
},
["Sonho sem Sonhos Elevado"] = {
28504,
},
["Vareta"] = {
28505,
},
["Poção dos Heróis"] = {
28506,
},
["Destruição"] = {
28508,
},
["Versatilidade Maior"] = {
28509,
},
["Potencialização"] = {
134870,
},
["Escudo de Ferro"] = {
28515,
},
["Torrente da Nascente do Sol"] = {
28516,
},
["Frasco de Fortificação"] = {
28518,
},
["Frasco de Versatilidade Poderosa"] = {
28519,
},
["Frasco do Ataque Implacável"] = {
28520,
},
["Frasco de Luz Cegante"] = {
28521,
},
["Flor-vil"] = {
28527,
},
["Aumento do Dano de Tiro Múltiplo"] = {
28539,
},
["Frasco de Pura Morte"] = {
28540,
},
["Elixir de Camuflagem"] = {
28543,
},
["Poção Furtiva"] = {
28546,
},
["Acobertar"] = {
28548,
},
["Elixir de Poder Gélido Elevado"] = {
28549,
},
["Elixir do Olhar Inquiridor"] = {
28552,
},
["Elixir de Agilidade Elevada"] = {
28553,
},
["Poção de Esconderijo"] = {
28554,
79528,
},
["Super Poção de Mana"] = {
28555,
},
["Elixir de Poder de Fogo Elevado"] = {
28556,
},
["Elixir de Defesa Elevada"] = {
28557,
},
["Elixir de Poder Sombrio Elevado"] = {
28558,
},
["Poção Elevada de Sono sem Sonhos"] = {
28562,
},
["Poção de Heroísmo"] = {
28563,
},
["Poção de Aceleração"] = {
28564,
},
["Poção de Destruição"] = {
28565,
},
["Transmutar: Ar Primevo em Fogo"] = {
28566,
},
["Transmutar: Terra Primeva em Água"] = {
28567,
},
["Transmutar: Fogo Primevo em Terra"] = {
28568,
},
["Transmutar: Água Primeva em Ar"] = {
28569,
},
["Elixir de Sangue de Mago Elevado"] = {
28570,
},
["Poção Elevada de Proteção contra o Fogo"] = {
28571,
},
["Poção Elevada de Proteção contra o Gelo"] = {
28572,
},
["Poção Elevada de Proteção contra a Natureza"] = {
28573,
},
["Poção Elevada de Proteção contra o Arcano"] = {
28575,
},
["Poção Elevada de Proteção contra a Sombra"] = {
28576,
},
["Poção Elevada de Proteção contra o Sagrado"] = {
28577,
},
["Elixir de Potencialização"] = {
28578,
},
["Poção de Escudo Férreo"] = {
28579,
},
["Curando Draenei Sobrevivente"] = {
28624,
},
["Dispersar Agente Neutralizador"] = {
28700,
},
["Chapéu-de-fogo"] = {
28714,
},
["Semente-do-pesadelo"] = {
28726,
},
["Ligeirinho"] = {
28738,
},
["Sr. Remexe"] = {
28739,
},
["Ratinho Bigodes"] = {
28740,
},
["Missão – Preparar Papéis de Serviço em Campanha"] = {
28745,
},
["Infusão de Mana"] = {
28760,
227414,
},
["Julgamento da Luz"] = {
247427,
},
["Escudo do Matador"] = {
28777,
},
["Reflexão de Repugnaz"] = {
28778,
},
["Essência de Sapphiron"] = {
28779,
},
["Olho dos Mortos"] = {
28780,
},
["Poder Sagrado"] = {
186987,
},
["Palavra do Degelo"] = {
28800,
},
["Jogar Combustível na Fogueira"] = {
28806,
},
["O Olho da Diminuição"] = {
28862,
},
["Consumição"] = {
214837,
},
["Matador de Mortos-vivos 60"] = {
28870,
},
["Espírito do Verão"] = {
28871,
},
["Increase Spell Dam Undead 26"] = {
28876,
},
["Consecrated Weapon"] = {
28891,
},
["Blessed Wizard Oil"] = {
28898,
},
["Granada Vermelha Brilhante"] = {
28903,
},
["Granada Vermelha Vistosa"] = {
28905,
},
["Espessarita Flamejante Inscrita"] = {
28910,
},
["Espessarita Flamejante Temerária"] = {
28912,
},
["Draenita das Sombras Irisada"] = {
28914,
},
["Espessarita Flamejante Potente"] = {
28915,
},
["Peridoto Profundo Radiante"] = {
28916,
},
["Peridoto Profundo Serrilhado"] = {
28917,
},
["Peridoto Profundo Régio"] = {
28918,
},
["Draenita das Sombras Eterna"] = {
28925,
},
["Draenita das Sombras Purificada"] = {
28927,
},
["Draenita das Sombras Cambiante"] = {
28933,
},
["Draenita das Sombras Soberana"] = {
28936,
},
["Draenita Dourada Lisa"] = {
28944,
},
["Draenita Dourada Sutil"] = {
28947,
},
["Pedra-da-lua Lazúli Rígida"] = {
28948,
},
["Pedra-da-lua Lazúli Maciça"] = {
28950,
},
["Pedra-da-lua Lazúli Rutilante"] = {
28953,
},
["Pedra-da-lua Lazúli Tempestuosa"] = {
28955,
},
["Litopele"] = {
313060,
},
["Transformar em Dançarino"] = {
29004,
},
["Refeição Borbulhante"] = {
29006,
},
["Bebida Energética Efervescente"] = {
29029,
},
["Guloseima Saborosa de Verão"] = {
29041,
},
["Desativar Cristal da Lua Noctiélfico"] = {
29049,
},
["Maçã Vermelha Refrescante"] = {
29055,
},
["Corcel da Morte de Naxxramas"] = {
29059,
},
["Bastão Soberano"] = {
29070,
},
["Campeão da Aurora"] = {
29112,
29113,
},
["Tostar Orcmellow"] = {
29116,
},
["Destruidor de Olhos"] = {
30740,
},
["Descarga Elétrica"] = {
29150,
},
["Pegada Estígia"] = {
29162,
},
["Purificar Carne de Javiltusco"] = {
29200,
},
["Bebida Fogosa do Festival"] = {
47175,
},
["Cerveja Tremeluz"] = {
29236,
217498,
},
["Raiz Adubada de Açoitadeira"] = {
29251,
},
["Resíduo de Mana Cristalizado"] = {
29276,
},
["Item - Place Signaling Gem DND"] = {
29279,
},
["Ampola Purificante"] = {
29297,
},
["Evocar Elemental das Cinzas"] = {
29305,
},
["Pó de Mana Condensado"] = {
29312,
},
["Missão – Unguento Curativo"] = {
29314,
},
["Carga Sapadora de Teste"] = {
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
["Abjurar Cristal Santificado"] = {
29343,
},
["Beberagem Especial de Aurinévoa"] = {
29348,
},
["Encapsular Emissário do Caos"] = {
29364,
},
["Acender Sinalizador"] = {
29384,
},
["Cospefogo"] = {
373272,
397625,
397626,
397627,
},
["Capturar Filhote de Kaliri Fêmea"] = {
29435,
},
["Convite para a Festa no Refúgio de Saltheril"] = {
29451,
},
["Espigão de Escudo de Açovil"] = {
29454,
29657,
},
["Poder do Flagelo"] = {
29467,
29483,
},
["Resiliência do Flagelo"] = {
29475,
},
["Fortitude do Flagelo"] = {
29480,
},
["Flecha Gélida"] = {
29501,
},
["A Carapaça do Escavador"] = {
29506,
},
["Proteção Inferior de Anteparo"] = {
29507,
29728,
},
["Veneno do Boticário"] = {
29517,
},
["Inocular Corujantes do Ninhal"] = {
29528,
},
["Encher Frasco Lazúli"] = {
29542,
},
["Malho de Adamantita"] = {
29566,
},
["Cutelo de Adamantita"] = {
29568,
},
["Adaga de Adamantita"] = {
29569,
},
["Florete de Adamantita"] = {
29571,
},
["Jom Gabbar"] = {
29602,
},
["Braçadeiras de Placa de Adamantita"] = {
29603,
},
["Luvas de Placa de Adamantita"] = {
29605,
},
["Peitoral de Adamantita"] = {
29606,
},
["Cinto de Adamantita Encantada"] = {
29608,
},
["Peitoral de Adamantita Encantada"] = {
29610,
},
["Botas de Adamantita Encantada"] = {
29611,
},
["Perneiras de Adamantita Encantada"] = {
29613,
},
["Braçadeiras Cortachama"] = {
29614,
},
["Elmo Cortachama"] = {
29615,
},
["Luvas Cortachama"] = {
29616,
},
["Peitoral Cortachama"] = {
29617,
},
["Luvas de Açovil"] = {
29619,
},
["Perneiras de Açovil"] = {
29620,
},
["Elmo de Açovil"] = {
29621,
},
["Manoplas da Torre de Ferro"] = {
29622,
},
["Bala de Canhão Flamejante"] = {
29625,
},
["Cinto de Kório"] = {
29628,
},
["Calças de Kório"] = {
29629,
},
["Botas de Kório"] = {
29630,
},
["Disparo de Aguilhão"] = {
29634,
},
["Cápsula Flamejante"] = {
29635,
},
["Aguilhão do Guardião"] = {
29637,
},
["Luvas de Furiaço"] = {
29642,
},
["Elmo de Furiaço"] = {
29643,
},
["Peitoral de Furiaço"] = {
29645,
},
["Luvas de Celeraço"] = {
29648,
},
["Peitoral da Paz Terrena"] = {
29649,
},
["Pedra de Afiar Vil"] = {
194484,
},
["Pedra de Afiar de Adamantita"] = {
29656,
},
["Manoplas Furiavil"] = {
29658,
},
["Manoplas Punho-de-aço"] = {
29662,
},
["Elmo da Tempestade"] = {
29663,
},
["Elmo do Defensor Impávido"] = {
29664,
},
["Elmo do Guardião do Juramento"] = {
29668,
},
["Braçadeiras de Açovil Pretas"] = {
29669,
},
["Braçadeiras da Fortaleza Verde"] = {
29671,
},
["Braçadeiras Abençoadas"] = {
29672,
},
["Transmutar: Poder Primevo"] = {
29688,
},
["Lâmina Longa de Açovil"] = {
29692,
},
["Campeão de Kório"] = {
29693,
},
["Machado de Batalha Cortevil"] = {
29694,
},
["Foice de Açovil"] = {
29695,
},
["Martelo Rúnico"] = {
29696,
},
["Malho Petrevil"] = {
29697,
},
["Lâmina Rúnica de Etérnio"] = {
29698,
},
["Réquiem"] = {
29699,
},
["Mão da Eternidade"] = {
29700,
},
["Proteção Maior de Anteparo"] = {
29720,
29729,
},
["Chamar Lobo Espiritual Ancestral"] = {
29731,
},
["Orbe de Avuo"] = {
29764,
},
["Sobrecarga"] = {
84973,
},
["Plantar Mudas de Árvore"] = {
29773,
},
["Usar Chapéu do Goró de Mirren"] = {
29830,
},
["Presença Intangível"] = {
230080,
},
["Florescer da Morte"] = {
275974,
},
["Jogar Rede de Pesca"] = {
29866,
48794,
393734,
},
["Mana Livre"] = {
230140,
},
["Algemas Élficas"] = {
29909,
},
["Alimentar Animal Capturado"] = {
29917,
},
["Boca Escancarada"] = {
275968,
},
["Espiral Flamejante"] = {
230257,
},
["Polimorfia em Massa"] = {
361095,
},
["Sopro do Dragão"] = {
371846,
397233,
397234,
397235,
},
["Combustão"] = {
220280,
303899,
},
["Evocar Robô"] = {
30009,
},
["Evocar Naias"] = {
30015,
},
["Revanche de Carinda"] = {
30077,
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
["Profanar Tumba de Uther"] = {
30098,
},
["Domar Falcodrago Enlouquecido"] = {
30099,
},
["Domar Garrataque Ancião"] = {
30102,
},
["Domar Brumorcego"] = {
30105,
},
["Deslocamento"] = {
38351,
225823,
},
["Ash'ana"] = {
30152,
},
["Hipogrifinho"] = {
30156,
},
["Fogo de Artifício Roxo"] = {
30161,
},
["Fantasia Vermelha de Ogro"] = {
30167,
},
["Tartaruga de Montaria"] = {
30174,
},
["Queimar Efígie do Homem de Palha"] = {
30212,
},
["Bomba de Ferrovil"] = {
30216,
},
["Granada de Adamantita"] = {
30217,
},
["Amostra de Água Pura"] = {
30226,
},
["Coletar Brasa Vil"] = {
30230,
},
["Hipervisão"] = {
30249,
},
["Mira de Adamantita"] = {
30250,
30329,
},
["Mira de Kório"] = {
30252,
30332,
},
["Mira Estável de Etérnio"] = {
30260,
30334,
},
["Evocar Robô Guerreiro"] = {
30261,
},
["Sinalizador de Fumaça Branca"] = {
30262,
30341,
},
["Sinalizador de Fumaça Vermelha"] = {
30263,
30342,
},
["Sinalizador de Fumaça Verde"] = {
30264,
30344,
},
["Sinalizador de Fumaça Azul"] = {
30265,
30343,
},
["Sentidos Aguçados"] = {
30297,
221748,
},
["Disfarce de Árvore"] = {
30298,
},
["Rifle de Adamantita"] = {
30313,
},
["Cano de Atirar de Açovil"] = {
30314,
},
["Rifle de Kório Ornado"] = {
30315,
},
["Óculos Rodagiros"] = {
30316,
},
["Lentes de Amplificação do Poder"] = {
30317,
},
["Óculos de Detecção Ultra-espectrópicos"] = {
30318,
},
["Óculos de Hipervisão"] = {
30325,
},
["Robô Bate–bate"] = {
30337,
},
["Caixa de Ferramentas de Ferrovil"] = {
30348,
},
["Caixa de Ferramentas de Titânio"] = {
30349,
},
["Infusão Arcana"] = {
51987,
},
["Abrindo Jaula de Ericerdo"] = {
30406,
},
["Despejando a Água Mais Pura"] = {
30408,
},
["Introdução à Leitura da Linguagem dos Pelursos"] = {
30419,
},
["Extrair Gás"] = {
30427,
48929,
},
["Carga Elemental de Cequatrum"] = {
30434,
30547,
},
["Aumentar Bicho"] = {
30435,
},
["Botas-foguete Equipadas"] = {
51582,
},
["Quase Invulnerabilidade"] = {
30458,
},
["O Bombaço"] = {
30461,
},
["Supercarga Sapadora"] = {
30486,
},
["Visão do Vidente"] = {
30489,
},
["Galinhaitor"] = {
30507,
},
["Capacete Reforçado do Encarregado"] = {
30519,
},
["Torreta Lança-chamas"] = {
30526,
},
["Extrator de Partículas Zapeacelera"] = {
30548,
},
["Redenção dos Caídos"] = {
30550,
228859,
},
["Injetor de Poção de Cura"] = {
30551,
67486,
},
["Injetor de Poção de Mana"] = {
30552,
67487,
},
["Ira dos Titãs"] = {
30557,
228916,
},
["Botas-foguete Xtremas"] = {
30556,
},
["Legado do Rei da Montanha"] = {
30562,
228807,
},
["Tormento dos Worgens"] = {
30567,
228849,
},
["Criar Decalque de Monumento"] = {
30602,
},
["Extrair Amostra de Cristal"] = {
30611,
30612,
30617,
},
["Colocar Comida"] = {
30635,
312271,
312272,
312273,
312274,
312275,
312276,
312277,
312278,
312279,
312280,
312281,
312282,
312283,
312284,
312285,
312286,
312287,
312288,
312289,
},
["Rastreamento de Nuvem de Gás"] = {
30645,
},
["Domar Barbatisco"] = {
30646,
},
["Domar Xilostruz Maior"] = {
30653,
},
["Domar Espreitanoite"] = {
30654,
},
["Infusão Vil"] = {
40396,
244176,
},
["Abrir Jaula"] = {
30767,
},
["Gatilho de Evocar Elekk do Kessel"] = {
30840,
},
["Vitalidade do Rastreador"] = {
30845,
},
["Percepção do Rastreador"] = {
30847,
},
["Ferocidade do Rastreador"] = {
30848,
},
["Marcar Murloc"] = {
30877,
},
["Evocar Aspecto de Keanna"] = {
30978,
},
["Posicionar Estandarte Draenei"] = {
30988,
},
["Absorção de Gelo"] = {
30994,
232499,
},
["Absorção de Fogo"] = {
30997,
},
["Absorção de Natureza"] = {
30999,
},
["Absorção de Sombras"] = {
31000,
},
["Absorção Arcana"] = {
31002,
232500,
},
["Abrindo Jaula da Princesa Pinhoquieto"] = {
31003,
},
["Colar Grosso de Açovil"] = {
31023,
31067,
},
["Pingente de Rubi Vivo"] = {
31024,
31068,
},
["Corrente Trançada de Etérnio"] = {
31025,
31070,
},
["Abraço da Alvorada"] = {
31026,
31072,
},
["Olho da Noite"] = {
31033,
31071,
},
["Corrente da Coruja Crepuscular"] = {
31035,
31076,
},
["Chama Verdejante"] = {
32981,
},
["Javali de Açovil"] = {
31038,
},
["Caranguejo de Aurolita"] = {
31039,
},
["Serpente de Rubi Vivo"] = {
31040,
},
["Coruja de Talassita"] = {
31045,
},
["Pantera de Olho-da-noite"] = {
31047,
},
["Anel Sombrio de Kório"] = {
31053,
},
["Anel Gélido de Kório"] = {
31054,
},
["Elo Infernal de Kório"] = {
31055,
},
["Anel de Folhas de Kório"] = {
31056,
},
["Elo Arcano de Kório"] = {
31057,
},
["Anel Pesado de Açovil"] = {
31058,
},
["Anel de Etérnio Delicado"] = {
31060,
},
["Anel de Etérnio Fulgurante"] = {
31061,
},
["Pingente da Chama Congelada"] = {
31062,
},
["Pingente do Degelo"] = {
31063,
},
["Pingente do Definhamento"] = {
31064,
},
["Pingente do Fim das Sombras"] = {
31065,
},
["Pingente da Runa em Branco"] = {
31066,
},
["Diadema da Chama Verdejante"] = {
31077,
},
["Diadema do Poder Arcano"] = {
31078,
},
["Estatueta – Javali de Açovil"] = {
31079,
},
["Estatueta – Caranguejo de Aurolita"] = {
31080,
},
["Estatueta – Serpente de Rubi Vivo"] = {
31081,
},
["Estatueta – Coruja de Talassita"] = {
31082,
},
["Estatueta – Pantera de Olho-da-noite"] = {
31083,
},
["Rubi Vivo Vistoso"] = {
31084,
},
["Rubi Vivo Delicado"] = {
31085,
},
["Rubi Vivo Brilhante"] = {
31088,
},
["Aurolita Sutil"] = {
31090,
},
["Rubi Vivo Dardejante"] = {
31091,
},
["Estrela-de-Eluna Maciça"] = {
31092,
},
["Estrela-de-Eluna Tempestuosa"] = {
31095,
},
["Aurolita Lisa"] = {
31097,
},
["Estrela-de-Eluna Rígida"] = {
31098,
},
["Aurolita Mística"] = {
31101,
},
["Olho-da-noite Soberano"] = {
31102,
},
["Olho-da-noite Cambiante"] = {
31103,
},
["Olho-da-noite Eterno"] = {
31104,
},
["Topázio Nobre Inscrito"] = {
31106,
},
["Topázio Nobre Potente"] = {
31107,
},
["Topázio Nobre Temerário"] = {
31108,
},
["Olho-da-noite Irisado"] = {
31109,
},
["Talassita Radiante"] = {
31111,
},
["Olho-da-noite Purificado"] = {
31112,
},
["Talassita Serrilhada"] = {
31113,
},
["Diário de Medivh"] = {
31114,
},
["Marcando Eclíptico"] = {
31118,
},
["Cartografando Constelações"] = {
31120,
},
["Plotando Órbitas"] = {
31121,
},
["Estrela-de-Eluna Rutilante"] = {
31149,
},
["Coletar Energia de Luz"] = {
45351,
},
["Recipiente Cintilante"] = {
31225,
},
["Incinerando Ossos de Dragão"] = {
31268,
},
["Enxame Carniceiro"] = {
225131,
},
["Sinal de Fumaça"] = {
31333,
77488,
163878,
195071,
},
["Rede de Etertrama"] = {
31367,
},
["Rede Pesada de Etertrama"] = {
31368,
31461,
},
["Magilinha Prateada"] = {
31369,
31431,
},
["Magilinha Dourada"] = {
31370,
31433,
},
["Magilinha Mística"] = {
31371,
31430,
},
["Magilinha Rúnica"] = {
31372,
31432,
},
["Encantrama"] = {
31373,
},
["Braçadeiras Obstinadas"] = {
31434,
},
["Braçadeiras da Tormenta"] = {
31435,
},
["Braçadeiras Golpenegro"] = {
31437,
},
["Manto do Caos Negro"] = {
31438,
},
["Manto da Eternidade"] = {
31440,
},
["Capa Curativa Branca"] = {
31441,
},
["Cinturão Obstinado"] = {
31442,
},
["Cinturão da Ruína"] = {
31443,
},
["Cinto Preto do Conhecimento"] = {
31444,
},
["Capa Resoluta"] = {
31448,
},
["Mantelete da Vingança"] = {
31449,
},
["Manto de Manatrama"] = {
31450,
},
["Calças Remendalvas"] = {
31451,
},
["Calças do Golpe Mágico"] = {
31452,
},
["Calças de Feitiço Bélico"] = {
31453,
},
["Capuz Remendalvo"] = {
31454,
},
["Capuz do Golpe Mágico"] = {
31455,
},
["Capuz de Feitiço Bélico"] = {
31456,
},
["Saco de Joias"] = {
31459,
},
["Evocar Ajudante Dragão do Lamaçal Negro"] = {
31479,
},
["Amostra de Água de Névoa Rubra"] = {
31549,
},
["Amuleto Corvo da Tormenta"] = {
31606,
},
["Fale novamente com Têmpera."] = {
31613,
},
["Desativando a Fonte de Energia"] = {
31614,
},
["Força da Terra"] = {
273461,
},
["Carapaça Antimagia"] = {
371909,
397272,
397273,
397274,
},
["Sensação Ruim"] = {
31694,
},
["Decreto da Abóbada das Sombras"] = {
31696,
},
["Carga Estática"] = {
136082,
443663,
443670,
},
["Sementes de Vinaferro"] = {
31736,
},
["Arremesso de Lança"] = {
156304,
},
["Seta Sagrada"] = {
230015,
},
["Carapaça da Coibição"] = {
31771,
},
["Concentração Mental"] = {
31794,
},
["Atiesh Visual"] = {
31796,
},
["Defensor Ardente"] = {
171554,
},
["Cereja de Nagrand"] = {
31920,
},
["Fogo Vivo"] = {
31927,
},
["Evocar Gaiola de Murloc"] = {
31949,
},
["Gatilho de Bomba Incendiária"] = {
31958,
},
["Bomba Incendiária"] = {
314806,
},
["Arremessar Penedo de Gordawg"] = {
32001,
},
["Perfurar"] = {
277673,
},
["Tocha da Expedição"] = {
32027,
},
["Abraço de Eluna"] = {
32028,
},
["Evocar Gurok"] = {
32036,
},
["Colocar Totem do Charco das Feras"] = {
32037,
},
["Ilusão de Espírito de Pássaro"] = {
32038,
},
["Cristal Violeta da Vidência"] = {
32042,
},
["Boas Graças de Thrallmar"] = {
32096,
},
["Boas Graças da Fortaleza da Honra"] = {
32098,
},
["Musgo Medicinal do Pântano"] = {
32125,
},
["Talismã da Horda"] = {
32140,
},
["Fogo Líquido"] = {
32146,
},
["Colocar Estandarte de Batalha de Mag'har"] = {
32205,
},
["Evasiva"] = {
32600,
146343,
},
["Grifo Dourado"] = {
32235,
},
["Grifo de Ébano"] = {
32239,
},
["Grifo Nevado"] = {
32240,
},
["Grifo Azul Veloz"] = {
32242,
},
["Mantícora Castanha"] = {
32243,
},
["Mantícora Azul"] = {
32244,
},
["Mantícora Verde"] = {
32245,
},
["Mantícora Vermelha Veloz"] = {
32246,
},
["Abrindo a Prisão de Corki"] = {
32249,
32255,
32384,
},
["Estátua de Pedra Rústica"] = {
32254,
},
["Runa Inferior de Proteção"] = {
32274,
},
["Runa Maior de Proteção"] = {
32282,
32285,
},
["Grifo Vermelho Veloz"] = {
32289,
},
["Grifo Verde Veloz"] = {
32290,
},
["Grifo Roxo Veloz"] = {
32292,
},
["Mantícora Verde Veloz"] = {
32295,
},
["Mantícora Amarela Veloz"] = {
32296,
},
["Mantícora Roxa Veloz"] = {
32297,
},
["Dragonete Etéreo"] = {
32298,
},
["Cogumelo de Caule Longo"] = {
32304,
},
["Toxina de Cogumelo"] = {
32305,
},
["Plantar Estandarte dos Ogros Guerramalho"] = {
32307,
},
["Plantar Estandarte de Kil'pesar"] = {
32314,
},
["Abrindo Prisão de Guerramalho"] = {
32347,
},
["Concentração de Poder"] = {
32355,
},
["Ódio Ardente"] = {
32362,
},
["Poder da Prece"] = {
32367,
},
["Kit de Armadura do Vindicante"] = {
32398,
32457,
},
["Kit de Armadura do Magíster"] = {
32399,
32458,
},
["Fazendo Sinais de Fumaça"] = {
32408,
},
["Solas Confortáveis"] = {
32426,
32482,
},
["Neutralizar Defesas de Véu Shalas"] = {
32446,
},
["Couro Nodoso"] = {
163205,
},
["Couro Nodoso Pesado"] = {
32455,
},
["Rebenque"] = {
32461,
47103,
},
["Chapéu Estiloso Roxo"] = {
32485,
},
["Chapéu Estiloso de Aventuras"] = {
32487,
},
["Chapéu Estiloso Carmesim"] = {
32488,
},
["Chapéu Estiloso de Safári"] = {
32489,
},
["Luvas de Couro Vil"] = {
32490,
},
["Botas de Couro Vil"] = {
32493,
},
["Perneiras de Couro Vil"] = {
32494,
},
["Colete Pesado de Fenoceronte"] = {
32495,
},
["Perneiras Pesadas de Fenoceronte"] = {
32496,
},
["Botas Pesadas de Fenoceronte"] = {
32497,
},
["Cinto do Espreitador Vil"] = {
32498,
},
["Braçadeiras do Espreitador Vil"] = {
32499,
},
["Peitoral do Espreitador Vil"] = {
32500,
},
["Cinto da Fúria Etérea"] = {
32501,
},
["Perneiras da Fúria Etérea"] = {
32502,
},
["Botas da Fúria Etérea"] = {
32503,
},
["Diagrama da Bomba Arcana - Página 1 (Aliança)"] = {
32574,
},
["Diagrama da Bomba Arcana - Página 2 (Aliança)"] = {
32575,
},
["Diagrama da Bomba Arcana - Página 3 (Aliança)"] = {
32576,
},
["Diagrama da Bomba Arcana - Página 4 (Aliança)"] = {
32577,
},
["Pomada de Gor'drek"] = {
32578,
},
["Fetiche Sinistramente Forte"] = {
32580,
},
["Purificar Altar"] = {
32633,
},
["Feitiço de Vidência"] = {
34717,
},
["Extrato da Vida Após a Morte"] = {
32646,
},
["Comungar com os Ancestrais"] = {
32649,
},
["Esfolar"] = {
171204,
},
["Plantando Bomba Incendiária"] = {
32744,
},
["Transmutar: Diamante Tempesterra"] = {
32765,
},
["Transmutar: Diamante Fogocéu"] = {
32766,
},
["Estátua de Pedra Bruta"] = {
32802,
},
["Estátua de Pedra Pesada"] = {
32803,
},
["Estátua de Pedra Maciça"] = {
32804,
},
["Estátua de Pedra Densa"] = {
32805,
},
["Estátua de Pedra Primeva"] = {
32806,
32810,
},
["Sinalizador de Fumaça Roxa"] = {
32812,
32814,
},
["Redimir Restos Mortais de Draenei"] = {
32834,
},
["Restauração de Mana"] = {
33511,
},
["Drenar Alma"] = {
266467,
},
["Diamante Tempesterra Poderoso"] = {
32866,
},
["Diamante Tempesterra Fortificante"] = {
32867,
},
["Diamante Tempesterra Tenaz"] = {
32868,
},
["Diamante Tempesterra Brutal"] = {
32869,
},
["Diamante Tempesterra Perceptivo"] = {
32870,
},
["Diamante Fogocéu Destrutivo"] = {
32871,
},
["Diamante Fogocéu Místico"] = {
32872,
},
["Diamante Fogocéu Veloz"] = {
32873,
},
["Diamante Fogocéu Enigmático"] = {
32874,
},
["Estoicismo"] = {
32957,
},
["Bônus de Alcance de Choque de Xamã"] = {
32973,
},
["Essência Planar Maior"] = {
32977,
},
["Essência Planar Inferior"] = {
32978,
},
["Queimar Máquina de Cerco da Horda"] = {
32979,
},
["Consumir Essência"] = {
33012,
},
["Consumir Vida"] = {
33014,
},
["Bônus de Escudo de Raios de Xamã"] = {
33020,
},
["Lagostim Mágico"] = {
33050,
},
["Faça um Pedido"] = {
33060,
},
["Redução de Recarga do Círculo Demoníaco"] = {
33063,
},
["Bônus de Alcance de Impacto de Fogo de Mago"] = {
33066,
},
["Queimar Máquina de Cerco da Aliança"] = {
33067,
},
["Vigilância do Colosso"] = {
33089,
},
["Determinação"] = {
410530,
411126,
},
["Rajada"] = {
454844,
},
["Filé de Lince"] = {
33276,
},
["Lombo Assado de Pastoluna"] = {
33277,
},
["Iscas de Morcego"] = {
33278,
},
["Iscas de Urubu"] = {
33279,
},
["Cachorro-quente de Assolador"] = {
33284,
},
["Basilisco Esturricado"] = {
33286,
},
["Fenoceronte Assado"] = {
33287,
},
["Hambúrguer Estranho"] = {
33288,
},
["Bife de Talbuque"] = {
33289,
},
["Truta Esturricada"] = {
33290,
},
["Delícia de Caudavil"] = {
33291,
},
["Esporoso Esturricado"] = {
33292,
},
["Muçum Grelhado"] = {
33293,
},
["Azulinho Poché"] = {
33294,
},
["Palitinhos de Peixe Dourado"] = {
33295,
},
["Lagostim Picante"] = {
33296,
},
["Frenesi Fúngico"] = {
33297,
},
["Mestre Cozinheiro"] = {
33361,
},
["Recomposição Acelerada"] = {
33400,
},
["Cartucho de Adamantina"] = {
33479,
},
["Mistério do Coração"] = {
33486,
},
["Velocidade Ofuscante"] = {
33489,
},
["Restauração de Mana 2"] = {
33522,
},
["Canhão Vil: Ódio"] = {
33531,
},
["Canhão Vil: Medo"] = {
33532,
},
["Corrente Elétrica"] = {
452883,
},
["Reflexão de Tormento"] = {
33648,
101288,
127926,
194607,
},
["Raiva do Desembaraçador"] = {
60066,
},
["Largando o Modulador de Éter"] = {
33655,
},
["Falcostruz Rosa Veloz"] = {
33660,
},
["Energia Arcana"] = {
33662,
144073,
144108,
},
["Ferocidade"] = {
33667,
144074,
},
["Tenacidade"] = {
33668,
40538,
45049,
},
["Lançar Explosivos"] = {
33670,
},
["Teleporte: Shattrath"] = {
46149,
},
["Chave de Necrogg"] = {
33715,
},
["Elixir da Ofensiva"] = {
33720,
},
["Elixir de Poder Mágico"] = {
33721,
},
["Elixir de Maestria"] = {
33726,
},
["Elixir do Adepto"] = {
54452,
},
["Cogumelo Infuso de Poder"] = {
33759,
},
["Largando Gnomo Gordo e Elfinho"] = {
33744,
},
["Cogumelo Infuso em Essência"] = {
33746,
},
["Frondes Perpétuas de Subesporo"] = {
33770,
},
["Vagem de Subesporo"] = {
33772,
},
["Queimar"] = {
206680,
302242,
},
["Ábaco das Probabilidades Violentas"] = {
33807,
},
["Lançando Rebenta-aníquilum"] = {
33824,
},
["Talismã da Aliança"] = {
33828,
},
["Aumento de Alcance do Ciclone"] = {
33830,
},
["Soltando Bomba Pesada"] = {
33836,
},
["Usar Controlador de Tonque a Vapor"] = {
45257,
},
["Chamusco"] = {
345705,
},
["Golpe Sombrio"] = {
253323,
},
["Essência de Vida"] = {
33953,
101290,
127914,
195008,
},
["Enterrar Pingente"] = {
33980,
},
["Golpes Exatos"] = {
33994,
48847,
},
["Ataque"] = {
33996,
60606,
60616,
},
["Elevado de Cura"] = {
33999,
34010,
},
["Pedra do Arcanista"] = {
34000,
},
["Inferior de Ataque"] = {
34002,
},
["Poder JxJ"] = {
34003,
},
["Rapidez do Gato"] = {
34007,
},
["Elevado de Vigor"] = {
34009,
62256,
},
["Espelho da Alma"] = {
34063,
95007,
},
["Mente Incerta"] = {
273559,
},
["Coragem Obstinada"] = {
34106,
},
["Impacto Incandescente"] = {
343538,
},
["Colocar Tomo de Belmara"] = {
34140,
},
["Colocar Lâmina do Dathric"] = {
34141,
},
["Colocar Manto de Luminrath"] = {
34142,
},
["Colocar Chapéu do Cohlien"] = {
34144,
},
["Coalescer"] = {
393995,
},
["Proteção dos Desolados"] = {
34199,
},
["Bênçãos sem Fim"] = {
34210,
},
["Recarga de Pilha"] = {
34219,
},
["Colapso"] = {
234142,
},
["Chamado do Nexus"] = {
34320,
},
["Lastrar Arma"] = {
34340,
322761,
322763,
},
["Sifonar Gema Sanguínea"] = {
34367,
},
["Falar com Arquimago Vargoth"] = {
34372,
},
["Detonando Pedras Rúnicas"] = {
34387,
},
["Elekk Marrom"] = {
34406,
},
["Grande Elekk de Elite"] = {
34407,
},
["Armadura Sombria"] = {
44631,
},
["Mestre Tático"] = {
92188,
},
["Bravura"] = {
34511,
40724,
144300,
},
["Resistência ao Medo 5"] = {
34514,
},
["Resistência ao Medo 8"] = {
34515,
},
["Proteção Etérea"] = {
34518,
},
["Benevolência do Tempo"] = {
34519,
},
["Extrator de Poder Elemental"] = {
34520,
},
["Queimar Equipamento dos Elfos Sangrentos"] = {
34526,
},
["Martelo de Punhodraco"] = {
265274,
},
["Presa do Dragão"] = {
265276,
},
["Trovão"] = {
445822,
},
["Trovão Profundo"] = {
265278,
},
["Apaixonado"] = {
34584,
},
["Veneno do Rômulo"] = {
34586,
},
["Granada Vermelha Delicada"] = {
34590,
},
["Veste de Lançador de Karazhan"] = {
34598,
},
["Disfarce Solfúria"] = {
34603,
},
["Contrapeso de Adamantita"] = {
34608,
},
["Trompa de Sopro Obstinada de Fogo do Inferno"] = {
34622,
},
["Aniquilata X6000"] = {
34630,
},
["Ativar Runa de Kirin'Var"] = {
34646,
},
["Administrar Antídoto"] = {
34665,
265510,
269938,
},
["Vislumbre das Sombras"] = {
170183,
283372,
},
["Poder Recorrente"] = {
34749,
},
["Distintivo do Protetor"] = {
34750,
},
["Berloque de Corpo a Corpo Magtheridon"] = {
34774,
},
["Talbuque de Guerra Escuro"] = {
34790,
},
["Falcostruz Vermelho"] = {
34795,
},
["Rajada Arcana"] = {
273265,
},
["Ponto de Triangulação Um"] = {
34830,
},
["Ponto de Triangulação Dois"] = {
34857,
},
["Evocar Fenda Dimensional"] = {
34888,
},
["Fendas Dimensionais – Coletar Éter Dimensional"] = {
34893,
},
["Desafiar Verakan"] = {
34895,
},
["Talbuque de Guerra Cobalto"] = {
34896,
},
["Talbuque de Guerra Branco"] = {
34897,
},
["Talbuque de Guerra Prateado"] = {
34898,
},
["Talbuque de Guerra Castanho"] = {
34899,
},
["Criar Emblema da Inquisidora"] = {
34990,
},
["Evocar Ekkorash"] = {
34992,
},
["Falcostruz Roxo"] = {
35018,
1250370,
},
["Falcostruz Azul"] = {
35020,
},
["Falcostruz Preto"] = {
35022,
},
["Falcostruz Verde Veloz"] = {
35025,
},
["Falcostruz Roxo Veloz"] = {
35027,
},
["Guerrastruz Veloz"] = {
35028,
},
["Evocar Fenda Dimensional na Escarpa do Caos"] = {
35036,
},
["Elo do Eterno Defensor"] = {
35077,
},
["Elo do Eterno Campeão"] = {
35080,
},
["Elo do Eterno Sábio"] = {
35083,
},
["Elo do Eterno Restaurador"] = {
35086,
},
["Medida da Distorção"] = {
35113,
},
["Resistência ao Silêncio 20%"] = {
35126,
},
["Cerveja Escura Banebruto dos Malho Sangrento"] = {
35129,
},
["Estrondo"] = {
400190,
},
["Jogar a Perdição do Cabum"] = {
35139,
},
["Morelita de Mana"] = {
35156,
},
["Bênção do Crescente Prateado"] = {
35163,
194645,
},
["Essência do Mártir"] = {
35165,
194637,
},
["Paixão por Batalha"] = {
35166,
194632,
194638,
},
["Matador de Demônios"] = {
35175,
},
["Bandagem"] = {
72925,
372009,
436889,
},
["Onda de Calor"] = {
1315083,
},
["Coelho Castanho"] = {
35239,
},
["Posicionar Marcador de Inspeção"] = {
35246,
},
["Desfibrilador de Aníquilus"] = {
35282,
},
["Ferida Torrente"] = {
58279,
318272,
1227291,
},
["Distorção Temporal"] = {
327351,
},
["Abrindo Prisão de Etéreum"] = {
35349,
},
["Abismo Temporal"] = {
35353,
},
["Inscrição de Proteção"] = {
35355,
},
["Incendiador do Protetorado"] = {
35372,
},
["Inscrição Maior de Proteção"] = {
35402,
},
["Inscrição da Fé"] = {
35403,
},
["Inscrição Maior da Fé"] = {
35404,
},
["Inscrição de Disciplina"] = {
35405,
},
["Inscrição Maior de Disciplina"] = {
35406,
},
["Inscrição de Vingança"] = {
35407,
},
["Semente da Revitalização"] = {
35413,
},
["Inscrição Maior de Vingança"] = {
35417,
},
["Inscrição do Cavaleiro"] = {
35432,
},
["Inscrição Maior do Cavaleiro"] = {
35433,
},
["Inscrição do Oráculo"] = {
35434,
},
["Inscrição Maior do Oráculo"] = {
35435,
},
["Inscrição do Orbe"] = {
35436,
},
["Inscrição Maior do Orbe"] = {
35437,
},
["Inscrição da Lâmina"] = {
35438,
},
["Inscrição Maior da Lâmina"] = {
35439,
},
["Inscrição de Resistência"] = {
35441,
},
["Fúria dos Anciãos Capuzcória"] = {
35460,
},
["Infusão"] = {
329328,
329337,
},
["Tambores do Pânico"] = {
35474,
35538,
},
["Tambores de Guerra"] = {
35475,
},
["Tambores de Batalha"] = {
35476,
35543,
},
["Tambores de Velocidade"] = {
35477,
35544,
},
["Tambores de Restauração"] = {
35478,
35539,
},
["Armadura de Perna de Pele de Naja"] = {
35488,
35549,
},
["Armadura de Perna de Pelego de Fenoceronte"] = {
35489,
35555,
},
["Armadura de Perna de Eternaja"] = {
35490,
35554,
},
["Armadura de Perna de Fenoceréter"] = {
35495,
35557,
},
["Destruir"] = {
1270421,
1289909,
},
["Kit de Armadura Gélida"] = {
375161,
},
["Perneiras Encantadas de Escamavil"] = {
35525,
},
["Luvas Encantadas de Escamavil"] = {
35526,
},
["Botas Encantadas de Escamavil"] = {
35527,
},
["Botas de Flamescama"] = {
35528,
},
["Perneiras de Flamescama"] = {
35529,
},
["Bolsa de Mineração Reforçada"] = {
35530,
},
["Cinto de Flamescama"] = {
35531,
},
["Perneiras Encantadas de Fenoceronte"] = {
35532,
},
["Luvas Encantadas de Fenoceronte"] = {
35533,
},
["Botas Encantadas de Fenoceronte"] = {
35534,
},
["Calças Antibombas"] = {
35535,
},
["Botas Antibombas"] = {
35536,
},
["Cinto Antibombas"] = {
35537,
},
["Tambores da Guerra"] = {
310463,
},
["Capuz de Escama de Naja"] = {
35558,
},
["Luvas de Escama de Naja"] = {
35559,
},
["Capuz de Escamas de Vento"] = {
35560,
},
["Capuz da Vida Primeva"] = {
35561,
},
["Luvas do Toque Vivo"] = {
35562,
},
["Braçadeiras do Mataventos"] = {
35563,
},
["Elmo Vivo de Escama de Dragão"] = {
35564,
},
["Botas Terrenas de Escama Etérea"] = {
35567,
},
["Luvas do Golpe de Vento"] = {
35568,
},
["Elmo de Draco Etéreo"] = {
35572,
},
["Luvas de Draco Etéreo"] = {
35573,
},
["Peitoral Grosso de Escama Etérea"] = {
35574,
},
["Açoitar Terrífero"] = {
35673,
},
["Colocando Disruptor de Protetorado"] = {
35683,
},
["Terapia de Eletrochoque"] = {
35685,
},
["Abrindo a Prisão de Tyralius"] = {
35707,
},
["Elekk Cinza"] = {
35710,
},
["Elekk Roxo"] = {
35711,
},
["Grande Elekk Verde"] = {
35712,
},
["Grande Elekk Azul"] = {
35713,
},
["Grande Elekk Roxo"] = {
35714,
},
["Arremessar Tocha"] = {
35724,
45819,
69228,
72940,
85600,
214114,
254058,
265957,
268665,
273646,
273860,
331621,
430764,
443565,
1227633,
},
["Abrindo Câmara de Estase Etéreum"] = {
35725,
41267,
},
["Largar Interruptor de Fases"] = {
35734,
},
["Detonar Canhão Vil"] = {
35738,
},
["Fechar Portal da Legião Ardente"] = {
35739,
},
["Pedra de Socrethar"] = {
35745,
},
["Fazer Leitura de Gerador de Domo"] = {
35755,
},
["Marcar Talbuque Vencido"] = {
35771,
},
["Modulador de Campo de Energia"] = {
35772,
},
["Mariposa Azul"] = {
35907,
},
["Mariposa Vermelha"] = {
35909,
},
["Mariposa Amarela"] = {
35910,
},
["Mariposa Branca"] = {
35911,
},
["Digitando o Código Final"] = {
35936,
},
["Falcodraguinho Dourado"] = {
36027,
},
["Falcodraguinho Vermelho"] = {
36028,
},
["Falcodraguinho Prateado"] = {
36029,
},
["Ramo da Rina"] = {
36030,
},
["Falcodraguinho Azul"] = {
36031,
},
["Vaga-lume"] = {
36034,
},
["Lamicárdio"] = {
36041,
},
["Poder do Rei Sol"] = {
36070,
},
["Chamar Totem dos Espíritos"] = {
36107,
},
["Quebra-mundo"] = {
36111,
},
["Lâmina Leve Forjada em Terra"] = {
36125,
},
["Florete Forjado em Vento"] = {
36131,
},
["Espadão Forjado em Pedra"] = {
36133,
},
["Machado Forjado em Tempestade"] = {
36134,
},
["Grande Machado Forjado em Céu"] = {
36135,
},
["Martelo de Guerra Forjado em Lava"] = {
36136,
},
["Grande Martelo Forjado em Terra"] = {
36137,
},
["Barrinha de Marisco"] = {
36210,
},
["Ataque Aéreo"] = {
244161,
},
["Arauto da Tormenta"] = {
265282,
},
["Pó de Encolhimento de Rina"] = {
36310,
},
["Presença do Vidente"] = {
36314,
},
["Cinto do Impacto"] = {
36315,
},
["Cinto da Longa Estrada"] = {
36316,
},
["Botas do Impacto"] = {
36317,
},
["Botas da Longa Estrada"] = {
36318,
},
["Super Lança-foguetes"] = {
36342,
},
["Cinto do Poder Natural"] = {
36349,
},
["Cinto da Sombra Profunda"] = {
36351,
},
["Cinto da Águia Negra"] = {
36352,
},
["Cinto da Monção"] = {
36353,
},
["Botas do Encanto Natural"] = {
36355,
},
["Botas da Escuridão Absoluta"] = {
36357,
},
["Botas do Falcão Carmesim"] = {
36358,
},
["Botas Furacão"] = {
36359,
},
["Falange"] = {
36372,
},
["Evocar Sinalizador de Fumaça"] = {
36374,
},
["Cinto Vermelho de Batalha"] = {
36390,
},
["Botas do Protetor"] = {
36391,
},
["Botas Vermelhas da Destruição"] = {
36392,
},
["Tiros Mortais"] = {
36413,
},
["Fulminador Ultradesconsolidador"] = {
36460,
},
["Infusão Rápida"] = {
36479,
},
["Campo de Proteção Mental"] = {
36480,
},
["Barreira Arcana"] = {
36481,
378019,
},
["Ruptura de Armadura"] = {
36482,
},
["Proteção Infernal"] = {
36488,
},
["Sifão de Poder"] = {
299104,
},
["Estandarte do Clã Giralança"] = {
36532,
},
["Ferver Sangue de Olhos Sangrentos"] = {
36546,
},
["Abrindo Baú das Serpentálias"] = {
36548,
},
["Combinação de Cristais"] = {
36565,
},
["Incubação"] = {
318542,
},
["Olho Cego"] = {
254568,
},
["Apito de Tubérculo"] = {
36652,
},
["Veste Eterflama"] = {
36665,
},
["Cinto Eterflama"] = {
36667,
},
["Botas Eterflama"] = {
36668,
},
["Perneiras do Sangue Vital"] = {
36669,
},
["Cinto do Sangue Vital"] = {
36670,
},
["Braçadeiras do Sangue Vital"] = {
36672,
},
["Umbratrama"] = {
36686,
},
["Cavalo de Guerra Fogoso"] = {
36702,
},
["Choque Elétrico"] = {
256067,
450902,
},
["Barreira de Choque"] = {
337825,
},
["Ruptura Arcana"] = {
49590,
},
["Desafio da Espada de Bethod"] = {
36851,
},
["Transportador Área 52"] = {
36890,
},
["Canalização de Lashh'an"] = {
36904,
},
["Assinando Renúncia"] = {
36923,
},
["Transportador da Estação do Tocha"] = {
36941,
},
["Draco Etéreo Veloz"] = {
37015,
},
["Ativar Comunicador da Legião"] = {
37020,
},
["Destruir Infernais da Cidadela da Legião"] = {
37055,
},
["Uísque de Halaani"] = {
37058,
},
["Plantando Feixe de Cardossangue"] = {
37062,
},
["Carcaça de Trachela"] = {
37065,
},
["Disfarce de Elfo Sangrento"] = {
37096,
160331,
},
["Disfarce de Caixote"] = {
37097,
},
["Potencializar"] = {
291068,
},
["Coletor de Magneto Protovoltaico"] = {
37136,
},
["Imbuir Cristal"] = {
37172,
},
["Penetração em Armadura"] = {
37173,
},
["Dano Mágico"] = {
37197,
},
["O Decapitador"] = {
37208,
},
["Carregado"] = {
38553,
},
["Controle do Cristal"] = {
37221,
37320,
37322,
37323,
},
["Maré Curativa Aprimorada"] = {
298690,
},
["Pronunciando Palavras da Danação"] = {
37236,
},
["Recuperar Mana"] = {
37247,
},
["Interromper Ritual de Evocação"] = {
37285,
},
["Berloque de Formas Druidas"] = {
37336,
},
["Conversor de Força"] = {
37346,
},
["Arma Consagrada"] = {
37360,
},
["Giro"] = {
64385,
290247,
290267,
308596,
},
["Oscillating Frequency Scanner"] = {
37390,
},
["Evocar Emissário do Corvo"] = {
37426,
},
["Gemas de Mana Aprimoradas"] = {
37447,
},
["Ressuscitar"] = {
50662,
},
["Abrir Cofre do Doutor"] = {
37452,
},
["Espectróculos"] = {
37468,
37495,
39841,
},
["Atração d'Alma"] = {
37475,
},
["Martelo da Tempestade"] = {
56448,
},
["Disparos Aprimorados"] = {
37507,
},
["Brado de Batalha Aprimorado"] = {
37536,
},
["Marca da Luz"] = {
1250582,
},
["Modulador de Fase Temporal"] = {
37573,
},
["Determinação Heroica"] = {
232043,
},
["Ruína de Illdari"] = {
37649,
},
["Bônus de Regeneração de Mana"] = {
37655,
49622,
},
["Capacitor de Relâmpagos"] = {
37657,
},
["Elixir das Sombras"] = {
37678,
162358,
},
["Evocar Canisvil de Guarda"] = {
1269298,
},
["Desconto de Cura"] = {
37705,
},
["Vasculhar Cocô"] = {
37822,
},
["Esfera de Magneto Repolarizada"] = {
37830,
},
["Cancelar Banimento de Azaloth"] = {
37834,
},
["Anel de Anteparo Arcano"] = {
37855,
},
["Manto de Evasão Arcana"] = {
37873,
},
["Bênção da Fé"] = {
37877,
},
["Braçadeiras do Coração Flamejante"] = {
37882,
},
["Luvas do Coração Flamejante"] = {
37883,
},
["Colete do Coração Flamejante"] = {
37884,
},
["Paraquedas"] = {
55001,
},
["Derramar Sangue"] = {
37898,
},
["Armadilha Luminosa Multiespectral"] = {
37899,
},
["Plantar Lança"] = {
37904,
404841,
},
["Livro dos Nomes Abjetos"] = {
37906,
},
["Temperar Lâmina da Ruína dos Illidari"] = {
37984,
},
["Sopro de Fogo"] = {
59197,
},
["Sangue Fervente"] = {
229102,
},
["Lança-foguetes"] = {
46567,
},
["Chamando Cavalga-vento Kor'kron"] = {
38119,
},
["Arremessar Chave"] = {
38134,
},
["Criar Disfarce de Feitor"] = {
38156,
},
["Disfarce de Supervisor"] = {
38157,
},
["Cavaleiros Obstinados"] = {
38164,
},
["Girar Cata-vento do Éter"] = {
38170,
},
["Evocar Espírito"] = {
38173,
272707,
},
["Rede de Dragonete Negro"] = {
38177,
},
["Aquecer Molde"] = {
38202,
},
["Abrir Porta Levadiça Pesada de Ferro"] = {
38214,
},
["Chamando Cavalga-grifo Martelo Feroz"] = {
38249,
},
["Abrir Baú Eclipsion"] = {
38273,
},
["Canção da Lâmina"] = {
38282,
},
["Destino Cumprido"] = {
38284,
},
["Santos' Blessing"] = {
38290,
},
["Tempo para Curar"] = {
38299,
},
["O Negro da Noite"] = {
38307,
},
["Conhecimento Esquecido"] = {
38319,
},
["Transformação - Dragonete Negro"] = {
38318,
},
["Crítico de Ameaça de Corpo a Corpo Reduzido"] = {
38326,
},
["Crítico de Ameaça de Feitiço Reduzido"] = {
38327,
},
["Bênção da Vida"] = {
38332,
},
["Bracelete das Bênçãos sem Fim"] = {
38334,
},
["Colocar Incenso Cerimonial"] = {
38336,
},
["Acender Tocha dos Olhos Sangrentos"] = {
38345,
},
["Crit Efeito Secundário Dano Mágico"] = {
38347,
},
["Surto das Marés"] = {
280402,
},
["Apito do Bufo"] = {
38362,
},
["Sugar Essência"] = {
40291,
101140,
244330,
},
["Colocando Carcaça de Esfola-pedra Garra-de-rocha"] = {
38439,
},
["Energizar Castão"] = {
38444,
},
["Máscara de Gás Devoto Vil"] = {
38448,
},
["Espremendo Miúdos"] = {
38453,
},
["Peitoral Selvaguarda"] = {
38473,
},
["Perneiras Selvaguarda"] = {
38475,
},
["Elmo Selvaguarda"] = {
38476,
},
["Peitoral Barragelo"] = {
38477,
},
["Perneiras Barragelo"] = {
38478,
},
["Elmo Barragelo"] = {
38479,
},
["Interromper Ritual do Conclave Negro"] = {
38482,
},
["Chance de Crítico da Maré Curativa do Xamã"] = {
38501,
},
["O Olho Congelado"] = {
38503,
},
["A Proteção Natural"] = {
38504,
},
["Pó Sonífero de Zibecrina"] = {
38510,
},
["Chance de Crítico de Clarão de Luz Aumentada"] = {
38522,
},
["Essência de Draco"] = {
38543,
},
["Coagir Marmota"] = {
38544,
},
["Furtividade Aprimorada"] = {
38552,
},
["Absorver Olho de Grillok"] = {
38554,
},
["Pena do Exorcismo"] = {
38606,
},
["Pena Hedionda - Criar Pena do Exorcismo"] = {
38612,
},
["Orbe de Grishnath - Criar Pena do Exorcismo"] = {
38613,
},
["Criar Amostra de Lunatrama Primeva"] = {
38614,
},
["Sintonização"] = {
38707,
254714,
},
["Bastão da Purificação"] = {
38736,
},
["Chave do Acampamento da Ira"] = {
38746,
},
["Força de Neltarako"] = {
38762,
},
["Abrindo Jaula de Véu Skith"] = {
38779,
},
["Totem Evocador de Espírito"] = {
38780,
},
["Sinal do Druida"] = {
38782,
},
["Destravando Correntes de Zuluhed"] = {
38790,
},
["Miniatura de Tanque de Controle Remoto"] = {
38842,
},
["Totem Coletor de Orbes"] = {
38862,
},
["Costelinhas de Mok'nathal"] = {
38867,
},
["Serpente Crocante"] = {
38868,
},
["Poção Vil de Regeneração"] = {
38908,
38962,
},
["Interferência Mental"] = {
38915,
},
["Mana Vil"] = {
38929,
},
["Elixir de Força Vil"] = {
38954,
38960,
},
["Poção Vil de Mana"] = {
38961,
},
["Desafio da Horda"] = {
39010,
},
["Onda Sombria"] = {
215089,
},
["Abrir Baú do Tesouro"] = {
39040,
},
["Cristal das Sombras Profundas"] = {
39094,
},
["Ativar Sinalizador de Espectro Etéreo"] = {
39105,
},
["Botarangue"] = {
40742,
},
["Deitar Totem"] = {
39161,
},
["[DND]Rescue Wyvern"] = {
39163,
},
["Aletita"] = {
39181,
},
["Criar Relíquia de Anacoreta"] = {
39183,
},
["Tocha Sha'tari"] = {
39189,
},
["Canhão Vil da Porta da Morte"] = {
39219,
},
["Chamar Rexxar"] = {
39223,
},
["Chamar Zibecrina"] = {
39224,
},
["Varinha do Arvoredo Eterno"] = {
39226,
},
["Bússola Argussiana"] = {
39228,
},
["Tocando Tambor"] = {
39238,
39246,
},
["Evocar Dragão Morto-vivo"] = {
39239,
},
["Evocar Zeppit"] = {
39242,
},
["Talbuque de Montaria Cobalto"] = {
39315,
},
["Talbuque de Montaria Escuro"] = {
39316,
},
["Talbuque de Montaria Prateado"] = {
39317,
},
["Talbuque de Montaria Castanho"] = {
39318,
},
["Talbuque de Montaria Branco"] = {
39319,
},
["Contas de Oração"] = {
39371,
},
["Aura da Cruzada"] = {
39438,
39440,
},
["Aura de Fúria"] = {
39442,
},
["Aura de Vingança"] = {
39444,
},
["Aura de Loucura"] = {
39446,
},
["Draenita das Sombras Velada"] = {
39466,
},
["Espessarita Flamejante Mortal"] = {
39467,
},
["Olho-da-noite Velado"] = {
39470,
},
["Topázio Nobre Mortal"] = {
39471,
},
["Chamar Salandria"] = {
39478,
},
["Chamar Dornaa"] = {
39479,
},
["Baralho de Bênçãos"] = {
39480,
},
["Baralho de Tormentas"] = {
39481,
},
["Baralho de Fúrias"] = {
39483,
},
["Baralho de Insânias"] = {
39484,
},
["Artimanha Grislíngua"] = {
39527,
},
["Elixir de Fortitude Elevada"] = {
39625,
},
["Elixir Terreno"] = {
39626,
39637,
},
["Elixir de Sabedoria Draenoriana"] = {
39627,
},
["Elixir de Pele de Ferro"] = {
39628,
39639,
},
["Abrindo Câmara de Estase Alfa Etéreum"] = {
39629,
},
["Abrindo Câmara de Estase das Tumbas de Mana"] = {
39640,
},
["Abrindo Câmara de Estase de Shaffar"] = {
39677,
},
["Evocar Tonque Goblin"] = {
39681,
},
["Evocar Tonque Gnômico"] = {
39684,
},
["Espinélio Carmesim Vistoso"] = {
39705,
},
["Espinélio Carmesim Delicado"] = {
39706,
},
["Lebrervo"] = {
39709,
},
["Espinélio Carmesim Brilhante"] = {
39711,
},
["Olho-de-leão Sutil"] = {
39713,
},
["Espinélio Carmesim Dardejante"] = {
39714,
},
["Safira Empírea Maciça"] = {
39715,
},
["Safira Empírea Rutilante"] = {
39716,
},
["Safira Empírea Tempestuosa"] = {
39718,
},
["Olho-de-leão Liso"] = {
39720,
},
["Safira Empírea Rígida"] = {
39721,
},
["Olho-de-leão Místico"] = {
39724,
},
["Ametista Cantonegro Soberana"] = {
39727,
},
["Ametista Cantonegro Cambiante"] = {
39728,
},
["Ametista Cantonegro Eterna"] = {
39731,
},
["Lumepedra Inscrita"] = {
39733,
},
["Lumepedra Potente"] = {
39734,
},
["Ametista Cantonegro Irisada"] = {
39736,
},
["Ametista Cantonegro Velada"] = {
39737,
},
["Lumepedra Mortal"] = {
39738,
},
["Esmeralda Espuma-marinha Régia"] = {
39739,
},
["Esmeralda Espuma-marinha Radiante"] = {
39740,
},
["Ametista Cantonegro Purificada"] = {
39741,
},
["Esmeralda Espuma-marinha Serrilhada"] = {
39742,
},
["Aumentar Visão"] = {
39750,
},
["Evocar Pardafalco Cenariano"] = {
39793,
},
["Arraia Etérea de Montaria Verde"] = {
39798,
},
["Arraia Etérea de Montaria Vermelha"] = {
39800,
},
["Arraia Etérea de Montaria Roxa"] = {
39801,
},
["Arraia Etérea de Montaria Prateada"] = {
39802,
},
["Arraia Etérea de Montaria Azul"] = {
39803,
},
["Rede de Pardafalco"] = {
39810,
},
["Carga Explosiva da Guarda Aérea"] = {
39844,
},
["Fiação com Fusível"] = {
39895,
},
["Não Há Lugar como o Lar"] = {
39937,
},
["Lançar Aguilhão"] = {
39948,
69466,
},
["Diamante Tempesterra Implacável"] = {
39961,
},
["Diamante Fogocéu Trovejante"] = {
39963,
},
["Granada de Gelo"] = {
39965,
},
["Barril de Cerveja Ôgrica da Lâmina Afiada"] = {
39980,
},
["Botas das Almas Acorrentadas"] = {
39997,
},
["Grevas das Almas Acorrentadas"] = {
40001,
},
["Cinta das Almas Acorrentadas"] = {
40002,
},
["Mocassins da Alma Redimida"] = {
40003,
},
["Munhequeiras da Alma Redimida"] = {
40004,
},
["Guarda-pernas da Alma Redimida"] = {
40005,
},
["Cilha da Alma Redimida"] = {
40006,
},
["Sapatilhas Guard'almas"] = {
40020,
},
["Braçadeiras Guard'almas"] = {
40021,
},
["Perneiras Guard'almas"] = {
40023,
},
["Cinturão Guard'almas"] = {
40024,
},
["Botas Sombradaço"] = {
40033,
},
["Braçadeiras Sombradaço"] = {
40034,
},
["Grevas Sombradaço"] = {
40035,
},
["Cinturão Sombradaço"] = {
40036,
},
["Introspecção"] = {
307531,
},
["Fim da Noite"] = {
40060,
},
["Evocar Deus Corvo"] = {
40098,
},
["Soco Derretido"] = {
163762,
},
["Arremessar Bomba"] = {
40160,
71024,
89892,
},
["Evocar Fetiche"] = {
40164,
},
["Cinzas de Al'ar"] = {
40192,
},
["Possuir Demônio"] = {
40309,
},
["Sortudo"] = {
40319,
40405,
59125,
},
["Cantochão de Vim'gol"] = {
40328,
},
["Resistência a Atordoamento Aumentada +10%"] = {
40386,
},
["Desconto de Corvo"] = {
40389,
},
["Brasas de Azzinoth"] = {
40393,
244193,
},
["Meditação Profunda"] = {
40402,
},
["Escudo de Tanque de Illidan"] = {
40407,
},
["Inquebrantável"] = {
244292,
},
["Fenda Dimensional"] = {
214869,
},
["Berloque de Sacerdote Tipo 6"] = {
40438,
},
["Berloque de Druida Tipo 6"] = {
40442,
},
["Bênção de Cenarius"] = {
420830,
},
["Vigor do Protetor"] = {
40464,
244189,
},
["Berloque de Guerreiro Tipo 6"] = {
40458,
},
["Berloque de Ladino Tipo 6"] = {
40460,
},
["Berloque de Xamã Tipo 6"] = {
40463,
},
["Servindo Carneiro Envenenado"] = {
40468,
},
["Berloque de Paladino Tipo 6"] = {
40470,
},
["Berloque de Corpo a Corpo do Templo Negro"] = {
40475,
},
["Berloque de Bruxo Tipo 6"] = {
40478,
},
["Berloque de Mago Tipo 6"] = {
40482,
},
["Berloque de Caçador Tipo 6"] = {
40485,
},
["Diabrete Engarrafado (Objeto)"] = {
40527,
},
["Piquenique"] = {
40530,
},
["Criar Foco de Cristal Carregado"] = {
40548,
},
["Bananas"] = {
40549,
},
["Frasco Instável do Bandido"] = {
40567,
},
["Frasco Instável do Ancião"] = {
40568,
},
["Frasco Instável da Fera"] = {
40572,
},
["Frasco Instável do Médico"] = {
40573,
},
["Frasco Instável do Soldado"] = {
40575,
},
["Frasco Instável do Feiticeiro"] = {
40576,
},
["Júnior"] = {
40613,
},
["Egberto"] = {
40614,
},
["Minduim"] = {
40634,
},
["Raio Arcano"] = {
225826,
},
["Reflexos Aguçados"] = {
40729,
},
["Infusão de Cristal Apexis"] = {
40744,
40747,
40748,
40749,
40752,
40753,
40754,
40755,
40756,
40757,
},
["Suturar Escamas"] = {
40764,
40765,
40766,
40767,
},
["Aproximar"] = {
303011,
},
["Aliado Asa Etérea"] = {
40811,
40815,
},
["Evocar Portal de Banimento"] = {
40817,
},
["Laço Estrangulador"] = {
40856,
},
["Evocar Pardafalco de Arthorn"] = {
40889,
},
["Jabe"] = {
454883,
470696,
},
["Varinha de Gelo de Malister"] = {
40969,
},
["Cura Bônus"] = {
40971,
},
["Bombinhas de Feknut"] = {
40978,
},
["Fedegoso"] = {
40990,
},
["Ilusão"] = {
131784,
},
["Suco de Teropinha Enriquecido"] = {
41031,
},
["Talhar"] = {
389123,
},
["Braçadeiras de Celeraço"] = {
41132,
},
["Omoplatas de Celeraço"] = {
41133,
},
["Braçadeiras de Alvoraço"] = {
41134,
},
["Omoplatas de Alvoraço"] = {
41135,
},
["Arremessar Adaga"] = {
177273,
},
["Braçadeiras da Vida Renovada"] = {
41156,
},
["Ombreiras da Vida Renovada"] = {
41157,
},
["Braçadeiras do Golpepresto"] = {
41158,
},
["Omoplatas do Golpepresto"] = {
41160,
},
["Braçadeiras do Reflexo Relâmpago"] = {
41161,
},
["Omoplatas do Reflexo Relâmpago"] = {
41162,
},
["Braceletes da Terra Viva"] = {
41163,
},
["Omoplatas da Terra Viva"] = {
41164,
},
["Disfarce Surrado de Arakkoa"] = {
41181,
},
["Braçadeiras do Pensamento Ligeiro"] = {
41205,
},
["Dragonas do Pensamento Ligeiro"] = {
41206,
},
["Braceletes da Cura Célere"] = {
41207,
},
["Dragonas da Cura Célere"] = {
41208,
},
["Colônia Bruta"] = {
41233,
},
["Teleporte: Templo Negro"] = {
41234,
1248491,
},
["Foco de Cristal Carregado"] = {
41237,
},
["Drenagem de Sangue"] = {
64579,
},
["Senhor dos Corvos"] = {
41252,
},
["Desígnio de Aviana"] = {
41260,
},
["Vontade de Aviana"] = {
41262,
},
["Canhão das Almas"] = {
41291,
},
["Estatueta Perdida no Tempo"] = {
41301,
},
["Bebida Azul"] = {
41304,
},
["Bebida Vermelha"] = {
41306,
},
["Libertar Olívia"] = {
41423,
},
["Caldeirão de Proteção Elevada Contra o Arcano"] = {
41443,
},
["Caldeirão de Proteção Elevada Contra o Fogo"] = {
41494,
},
["Caldeirão de Proteção Elevada Contra o Gelo"] = {
41495,
},
["Caldeirão de Proteção Elevada Contra a Natureza"] = {
41497,
},
["Caldeirão de Proteção Elevada Contra a Sombra"] = {
41498,
},
["Draco Asa Etérea Ônix"] = {
41513,
},
["Draco Asa Etérea Lazúli"] = {
41514,
},
["Draco Asa Etérea Cobalto"] = {
41515,
},
["Draco Asa Etérea Roxo"] = {
41516,
},
["Draco Asa Etérea Viridiano"] = {
41517,
},
["Draco Asa Etérea Violáceo"] = {
41518,
},
["Marca de Vashj"] = {
320291,
},
["Poder Supremo de Shattrath"] = {
41611,
},
["Restauração Potente de Shattrath"] = {
41610,
},
["Ataque Implacável de Shattrath"] = {
41608,
},
["Fortificação de Shattrath"] = {
41609,
},
["Rede de Lebrervo"] = {
41621,
},
["Usar Caneco Cheio da CervaFest"] = {
41921,
41943,
41944,
41945,
41946,
},
["Raio de Dispersão de Elekks"] = {
41985,
},
["Punhos da Fúria"] = {
99439,
},
["Fúria das Ondas Esmagadoras"] = {
42083,
},
["Cavaleiro Sem Cabeça – Extinguir Fogo (com míssil)"] = {
42114,
},
["Cavaleiro Sem Cabeça – Criar Ponto de Fogo"] = {
42118,
},
["Cavaleiro Sem Cabeça – Começa Fogo"] = {
42132,
},
["Óculos Cervejeiros"] = {
42156,
43944,
},
["Pó Reflexivo"] = {
42169,
},
["Resistência ao Silêncio 10%"] = {
42184,
},
["Proteção"] = {
53763,
74207,
74234,
385212,
},
["Almoço do Kyle"] = {
42222,
},
["Equipamento de Mergulho Consertado"] = {
42275,
},
["Recuperar Destroços"] = {
42287,
},
["Berloque JxJ"] = {
42292,
},
["Combinar Bilhetes dos Temível Totem"] = {
42301,
},
["Abrir Jaula Casco Negro"] = {
42323,
},
["Capturar Raptor"] = {
42325,
},
["Balde d'Água"] = {
42336,
},
["Isca de Raptor"] = {
42338,
},
["Jogar Balde"] = {
42340,
257171,
},
["Arremessar Crânio"] = {
276057,
334786,
},
["Queimar Posto Chifrebravo"] = {
42356,
},
["Fantasia de Murloc"] = {
42365,
190824,
},
["Crânio Vodu"] = {
42383,
},
["Deitar Coroa de Flores"] = {
42390,
},
["Arremessar Álcool"] = {
42391,
},
["Bombas de Fragmentação do Petrov"] = {
42406,
},
["Totem de Brogg"] = {
42411,
},
["Redimir Restos Mortais"] = {
42418,
},
["Plantar Estandarte de Pedramalho"] = {
42425,
},
["Beba!"] = {
42436,
},
["Plantar Totem Capturado"] = {
42452,
},
["Lançar Descarga de Gosma quando Energizado"] = {
42489,
},
["Acender a Tocha de Espanta-bruxa"] = {
42521,
},
["Tem Caneco da CervaFest"] = {
42533,
},
["Manto de Trevas"] = {
42546,
},
["Coração de Dom Julio"] = {
42558,
},
["Tocha Inextinguível"] = {
42564,
},
["Rosa de Kaili"] = {
42588,
},
["Sol Carmesim"] = {
42589,
},
["Estrela Cadente"] = {
42590,
},
["Pedra das Lâminas"] = {
42591,
},
["Sangue de Âmbar"] = {
42592,
},
["Faceta da Eternidade"] = {
42593,
},
["Aboborito Sinistro"] = {
42609,
},
["Pasta de peixe de Nat Pagle"] = {
42644,
},
["Omoplatas de Furiaço"] = {
42662,
},
["Corrente de Arma de Adamantita"] = {
42687,
42688,
},
["Dinamite Infalível do Aroferro"] = {
42703,
},
["Esmagamento Negro"] = {
220115,
},
["Couraça do Predador das Sombras"] = {
42731,
},
["Caldeirão de Gororoba Goblin"] = {
42753,
},
["Gororoba Goblin"] = {
42760,
},
["Cadeira de Pescador"] = {
42766,
},
["Soltar Cão Pestilento"] = {
42769,
},
["Criar Guloseimas de Abóbora (acumulável)"] = {
42775,
},
["Tigre Espectral"] = {
42776,
},
["Tigre Espectral Veloz"] = {
42777,
},
["Eco de Ymiron"] = {
42786,
43466,
},
["Alimentar Cão Pestilento"] = {
42788,
},
["Queimar Corpo"] = {
42793,
},
["A Marca dos Illidari"] = {
42801,
},
["Trompa do Arauto da Serpe"] = {
42817,
},
["Abrindo Jaula de Gjalerbron"] = {
42822,
},
["Abrindo Grande Jaula de Gjalerbron"] = {
42836,
},
["Gostosura Travessa"] = {
44436,
},
["Eia!"] = {
42924,
},
["Carrasco"] = {
42974,
},
["Abrindo Jaula de Esfola-dragão"] = {
42981,
},
["Desmembrar Cadáver"] = {
43036,
},
["Insígnia de Comando da Guarda Oeste"] = {
43042,
},
["Luneta"] = {
43051,
401432,
},
["Marcar Canhão"] = {
43076,
},
["Pergaminho Vraikal de Ascensão"] = {
43089,
},
["Emblema dos Casco Invernal"] = {
43102,
},
["Ampola da Peste"] = {
43115,
},
["Recipiente de Peste do Tilingaste"] = {
43157,
},
["Infusão de Alma"] = {
345806,
345807,
},
["Carne Pestilenta do Tilingaste"] = {
43172,
},
["Plantar Estandarte Renegado"] = {
43178,
},
["Testar Berrante"] = {
43189,
},
["Colocar Carne de Carneiro"] = {
43209,
},
["Rifle de Precisão"] = {
43210,
},
["Combinar Carne de Carneiro"] = {
43214,
},
["Evocar Cão Pestilento"] = {
43232,
},
["Queimar Estrutura"] = {
43233,
},
["Usar Serra-osso de Grick"] = {
43286,
},
["Arremessar Garrafa"] = {
51661,
382038,
},
["Localizar Peixes"] = {
43308,
},
["Insulto Vraikal"] = {
43315,
},
["Disparar Peste"] = {
43333,
},
["Pingente do Sedielle"] = {
49624,
},
["Núcleo de Gelo Encantado"] = {
43354,
},
["Disfarce de Worg"] = {
43369,
},
["Enchendo Frasco"] = {
43373,
43973,
},
["Misturando Sangue"] = {
43972,
},
["Misturando Sangue de Vraikal"] = {
43375,
},
["Spray Pestilento"] = {
43381,
},
["Batida Especial da Pepa"] = {
43386,
},
["Montar Abominação"] = {
43392,
},
["Bombas de Precisão de Metalomalho"] = {
43403,
},
["Cortar"] = {
289597,
},
["Arremessar Lança"] = {
71466,
137660,
231976,
},
["Criar Livro das Runas"] = {
43490,
},
["Talassita Estável"] = {
43493,
},
["Criar Runanegra"] = {
43521,
},
["Arremessar Gelo"] = {
56099,
},
["Espada Longa Pesada de Cobre"] = {
43549,
},
["Runa de Comando"] = {
49859,
},
["Desativar Runas"] = {
43666,
},
["Urso Guerreiro Amani"] = {
43688,
},
["Comparar Runas"] = {
43692,
},
["Dentinho"] = {
43697,
},
["Bafo-bravo"] = {
43698,
},
["Isca Chapéu de Pescador"] = {
43699,
128587,
},
["Sopa de Kranikola"] = {
43707,
},
["Remédio Diabólico"] = {
43710,
},
["Insânia Mojo"] = {
43712,
},
["Pele Endurecida"] = {
43713,
71586,
},
["Isca Fresca de Farpeixe"] = {
43955,
},
["Chamado do Berserker"] = {
43716,
},
["Ensopado de Kaliri"] = {
43718,
},
["Escondidinho que o Demônio Grelhou"] = {
43723,
},
["Canja Espiritual"] = {
43724,
},
["Eletrizado"] = {
43730,
},
["Remover Maldição Amani"] = {
43732,
},
["Costeletas Tempestuosas"] = {
43758,
},
["Pinassangre Grelhado"] = {
43761,
},
["Talbuque Apimentado"] = {
43765,
},
["Gancho de Escalada"] = {
268431,
291506,
458201,
},
["Guloseima para Ajudantes"] = {
43771,
142205,
},
["Iscas de Kibler"] = {
43772,
},
["Bolo de Chocolate Delicioso"] = {
43779,
},
["Barrica de Chopp da CervaFest"] = {
43808,
},
["Patuá do Dessangrador"] = {
43816,
},
["Patuá de Mojo Potente"] = {
43818,
},
["Patuá do Mandingueiro"] = {
43820,
},
["Patuá do Defensor Enraivecido"] = {
43822,
},
["Gélido Lamento"] = {
43827,
},
["Aumentar Vida"] = {
218194,
},
["Martelo do Poder Íntegro"] = {
43846,
},
["Risada do Cavaleiro Sem Cabeça"] = {
43873,
},
["Controlador do Cristal do Flagelo"] = {
50133,
},
["Carneiro da CervaFest"] = {
43899,
},
["Carneiro da CervaFest Veloz"] = {
43900,
},
["Hipogrifo de Guerra Cenariano"] = {
43927,
},
["Patuá de Penas"] = {
43969,
},
["Morte por Gnomos Vodu"] = {
43995,
98275,
},
["Usando Lança-arpão Vraikal"] = {
44002,
},
["Apanhador de Estrelas"] = {
44010,
},
["Jogar"] = {
44012,
361739,
399007,
},
["Disfarce de Pirata"] = {
44018,
},
["Tem a Bola"] = {
44021,
},
["Fortitude Tremenda"] = {
44055,
55915,
67596,
84960,
92223,
99714,
99737,
102438,
105144,
126697,
137211,
144129,
},
["Corrida de Revezamento – Possui Barril Portátil"] = {
44066,
},
["Bebida da CervaFest"] = {
44107,
44109,
44110,
44111,
44112,
44113,
44114,
44115,
44116,
65363,
69560,
69561,
},
["Plantando Estandarte da Aliança"] = {
44117,
},
["Essência Cósmica Inferior"] = {
44122,
},
["Essência Cósmica Maior"] = {
44123,
},
["Máquina Voadora Turbocarregada"] = {
44151,
},
["Máquina Voadora"] = {
44153,
},
["Refeição"] = {
44166,
57070,
57085,
57096,
57098,
57101,
57106,
57110,
57138,
57285,
57287,
57289,
57324,
57326,
57328,
57331,
57333,
57335,
57341,
57343,
57344,
57354,
57355,
57357,
57359,
57362,
57364,
57366,
57370,
57372,
58067,
59227,
64354,
95197,
104263,
104266,
104284,
104285,
104286,
104287,
104288,
104289,
104290,
104291,
104292,
104293,
104294,
104295,
104296,
124239,
124240,
124241,
124242,
124243,
124245,
124246,
124247,
124248,
124249,
125073,
125074,
125107,
125109,
125114,
125116,
128701,
130359,
130360,
130361,
130362,
130363,
130364,
130365,
130366,
130367,
130368,
130369,
130370,
130371,
130372,
131829,
142273,
142281,
142287,
145266,
145267,
145300,
145301,
145302,
145303,
148720,
148744,
148745,
148747,
148749,
160506,
160723,
160725,
160727,
160777,
160794,
160830,
160840,
160846,
160865,
160867,
160869,
160872,
160877,
160879,
160880,
160881,
160884,
160887,
160890,
160894,
160896,
160898,
160901,
160903,
167152,
174303,
174304,
174305,
174306,
174307,
174665,
177934,
180751,
180752,
180753,
180754,
180755,
180756,
188536,
188841,
193397,
201213,
201329,
201331,
201333,
201335,
201349,
225607,
225608,
225609,
225610,
225611,
225613,
225614,
225615,
225616,
225617,
230058,
232419,
232493,
232494,
257409,
257411,
257414,
257417,
257419,
257421,
257423,
257425,
272818,
286124,
288073,
288076,
294361,
296453,
297042,
297043,
297044,
297045,
297050,
308431,
308435,
308475,
308489,
308505,
308507,
308510,
308515,
308521,
308526,
382218,
382221,
382222,
382223,
382224,
382225,
382226,
382227,
382228,
382229,
382237,
382239,
382240,
382241,
382242,
382243,
382250,
382252,
382312,
398453,
403012,
454087,
454149,
454495,
455318,
455368,
456405,
456409,
456968,
457136,
457282,
457286,
457287,
457288,
457289,
457290,
457291,
457292,
457293,
457294,
457295,
457296,
457297,
457298,
457299,
457300,
473166,
1219187,
1227060,
1232246,
1232249,
1232250,
1232251,
1232252,
1232253,
1232256,
1232257,
1232481,
1232483,
1232484,
1232485,
1232486,
1232487,
1232488,
1232489,
1232901,
1232902,
1232903,
1232905,
1232906,
1232907,
1232908,
1232909,
1232910,
1232913,
1232914,
1232915,
1232916,
1232917,
1232919,
1232925,
1232926,
1232927,
1232928,
1269305,
},
["Aboborado!"] = {
44212,
},
["Tem Lanterna de Abóbora Grande DESPOJOS"] = {
44245,
},
["Tubo de Respiração"] = {
50002,
},
["Boia"] = {
208890,
},
["Grito Psíquico Aprimorado"] = {
44297,
},
["Golpe do Cruzado Aprimorado"] = {
44300,
},
["Redução da Recarga Global do Lampejo"] = {
44301,
},
["Draco Etéreo Impiedoso"] = {
44744,
},
["Caça com Falcão"] = {
44323,
44407,
50019,
},
["Paquiderminho Rosado"] = {
44369,
},
["Robô de Reparos em Campo 110G"] = {
44389,
44391,
},
["Sopa de Cavacorne"] = {
44438,
},
["Peixe-do-recife Delicioso"] = {
44454,
},
["Poção de Recuperação do Mergulhador"] = {
44467,
},
["Potente de Vida"] = {
44492,
},
["Coletador"] = {
44506,
},
["Excepcional de Versatilidade"] = {
44510,
74231,
74237,
},
["Maior de Ataque"] = {
44513,
44575,
60763,
},
["Quebragelo"] = {
44524,
},
["Maior de Fortitude"] = {
44528,
},
["Álcool de Ferro Negro"] = {
44540,
},
["Excepcional de Intelecto"] = {
44555,
},
["Guardavida"] = {
44576,
},
["Menor de Poder"] = {
44582,
},
["Maior de Vitalidade"] = {
44584,
},
["Armadura Excepcional"] = {
44588,
},
["Superior de Esquiva"] = {
44591,
74229,
},
["Excepcional de Poder Mágico"] = {
44592,
44629,
},
["Flagelicida"] = {
44595,
},
["Trilhagelo"] = {
60623,
},
["Matador de Gigantes"] = {
44621,
},
["Superatributos"] = {
44623,
},
["Homem de Armas"] = {
44625,
},
["Maior de Selvageria"] = {
44630,
},
["Excepcional de Agilidade"] = {
44633,
},
["Maior de Poder Mágico"] = {
44635,
62948,
},
["Flying Reindeer"] = {
44655,
},
["Decolar"] = {
351306,
},
["Colocar Estandarte de Kael"] = {
44740,
},
["Flocos de Neve"] = {
44755,
},
["Reforço para Luvas"] = {
44769,
},
["Diamante Fogocéu Caótico"] = {
44794,
},
["Lançar Bola"] = {
110557,
465265,
},
["Comendo"] = {
455289,
},
["Dispositivo de Alteração de Fase de Bash'ir"] = {
44856,
},
["Tocha Viva"] = {
44879,
},
["Encantar Assolador"] = {
44881,
},
["Sifão Vil"] = {
44937,
},
["Colocar Bandeira Pirata"] = {
44942,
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
["Missão - Diária de Nascente do Sol - Crédito de Proteção de Cristal"] = {
44969,
},
["Convertendo Sentinela"] = {
44997,
},
["Bebida Festiva"] = {
45019,
45020,
},
["Sidra de Maçã Quente"] = {
45022,
},
["Empalar Emissário"] = {
45030,
},
["Teleportador da Legião"] = {
45038,
},
["Círculo de Poder"] = {
45042,
},
["Poção do Alquimista Louco"] = {
45051,
45061,
53750,
},
["Desdém"] = {
45354,
},
["Aumentar Dor"] = {
45054,
},
["Manobras Evasivas"] = {
45057,
},
["Recipiente dos Naarus"] = {
45059,
45064,
},
["Cargas Arcanas"] = {
45072,
},
["Quirosporinho"] = {
45082,
1268686,
},
["Piquenique Romântico"] = {
45094,
},
["Orbe de Controle de Murloc"] = {
45109,
},
["Missão - Diária da Nascente do Sol - Bomba de Passagem de Bombardeio de Navio"] = {
45115,
},
["Bolsa de Muitos Pelegos"] = {
45117,
},
["Galinha Foguete"] = {
45125,
},
["Pipa de Dragão"] = {
45127,
},
["Arremessar Zepelim de Papel"] = {
45129,
65357,
},
["Criar Avião de Papel, Zepelim"] = {
45131,
},
["Lançar Máquina Voadora de Papel"] = {
45133,
},
["Criar Avião de Papel, Máquina Voadora"] = {
45135,
},
["Criar Avião de Papel"] = {
45136,
},
["Purificar Armamento de Ata'mal"] = {
45149,
},
["Soltar Fogos de Artifício"] = {
45153,
},
["Porco Dourado"] = {
45174,
},
["Porco Prateado"] = {
45175,
},
["Campo de Amostra de Meridiano"] = {
45191,
},
["Impacto Ígneo"] = {
60871,
},
["Lâminas Sombrias"] = {
253263,
},
["Concha Vazia do Rei"] = {
45274,
},
["Outro Traje do Rei Mrgl-Mrgl"] = {
45278,
},
["Devolvendo Artefato Vraikal"] = {
45323,
},
["Item - T7 Corpo a Corpo Berloque Base"] = {
45355,
},
["Fruta-sangue"] = {
45373,
},
["Cospe-fogo do Festival"] = {
45385,
},
["Revestimento Abençoado para Arma"] = {
45395,
},
["Revestimento Íntegro para Arma"] = {
45397,
},
["Calcular Leituras Sísmicas"] = {
45414,
},
["Pés de Chamas"] = {
45416,
},
["Banho de Flores de Verão"] = {
45417,
},
["Dança do Fogo"] = {
45418,
},
["Braseiro de Chamas Dançantes"] = {
45426,
},
["Abrindo Prisão Arcana"] = {
45441,
},
["Tocha de Iracarpos"] = {
45474,
},
["Ira da Luz"] = {
208011,
214858,
},
["Gorjal de Lançador da Nascente do Sol Exaltado"] = {
45481,
},
["Gorjal de Corpo a Corpo da Nascente do Sol Exaltado"] = {
45482,
},
["Gorjal de Tanque da Nascente do Sol Exaltado"] = {
45483,
},
["Gorjal de Curador da Nascente do Sol Exaltado"] = {
45484,
},
["Plantando Carga de Profundidade de Cequatrum"] = {
45503,
},
["Libertar Espírito de Kaskala"] = {
45504,
},
["Concluir Ritual do Ancestral"] = {
45536,
},
["Bandagem Grossa de Friotrama"] = {
45546,
},
["Ensopado Suculento de Orca"] = {
45547,
},
["Grande Banquete"] = {
57301,
},
["Mega-refeição Mamute"] = {
45555,
},
["Filé Macio de Cavacorne"] = {
45556,
},
["Vermeburguer Temperado"] = {
45557,
},
["Worg Muito Queimado"] = {
45558,
},
["Rinocerontes-quentes do Barulho"] = {
45559,
},
["Mangangá do Norte Escaldado"] = {
45567,
},
["Salmão Estalinho"] = {
45568,
},
["Filé de Arraia Imperial"] = {
45570,
},
["Peixe-urtiga Azul Picante"] = {
45571,
},
["Lançar Granada Gnômica"] = {
45583,
},
["Primevo de Imperean"] = {
45594,
},
["Fetiche de Kaganishu"] = {
45606,
},
["Correntes Arcanas"] = {
45611,
},
["Mortalha do Flagelo"] = {
45614,
},
["Aguilhão Neural"] = {
45634,
},
["Posicionar Totem da Sábia Aeire"] = {
45653,
},
["Chamado da Névoa"] = {
145430,
},
["Canhão Redutor Proto-Típico Ultra-Avançado da Abília"] = {
51912,
},
["Usar Tocha Morsana"] = {
45692,
},
["Lager do Capitão Rumsey"] = {
45694,
45695,
},
["Linha de Pesca de Veraprata"] = {
45697,
},
["Chamado do Velho Marinheiro"] = {
45703,
},
["Arremessar Fogo de Artifício"] = {
45729,
},
["Anzol Afiado"] = {
45731,
},
["Fincar Estandarte do Brado Guerreiro"] = {
45742,
},
["Disfarce de Orc Brado Guerreiro"] = {
45759,
},
["Ruptura do Caos"] = {
45765,
},
["Arremessar Detonador de Escudos de Berília"] = {
45780,
},
["Destrancando Jaula do Flagelo"] = {
45807,
},
["Sementes Purificadoras de Chapadalta"] = {
45834,
},
["Pó de Inibição da Tita"] = {
45835,
},
["Inspecionar Fossas"] = {
45853,
},
["Chamusquito Escaldante"] = {
45890,
},
["Abrir Badulaque do Gafamafo"] = {
45932,
},
["Abrir Badulaque do Mafagafo"] = {
45933,
},
["Evocar Alluvius"] = {
45942,
},
["Sinalizar Aliança"] = {
45958,
},
["Injeção de Maldição da Transformação"] = {
45980,
},
["Coletar Óleo"] = {
45990,
115029,
},
["Desgraça de Sanguesporo"] = {
45995,
46010,
},
["Evocar Treme-treme"] = {
46017,
},
["A Chave de Fenda Ultrassônica"] = {
46023,
},
["Escuridão"] = {
361628,
397309,
397310,
397311,
},
["Visão Justiceira"] = {
46078,
},
["Colocar Pele Falsa"] = {
46085,
},
["Capturado!"] = {
370823,
424061,
},
["Óculos da Maravilha Curativa XT68"] = {
46106,
},
["Lentes Justiceiras 3000"] = {
46107,
},
["Lentes de Supercura 9000"] = {
46108,
},
["Lunóculos de Hiper-aumento"] = {
46109,
},
["Óculos Primajustados"] = {
46110,
},
["Holóculos do Aniquilador"] = {
46111,
},
["Óculos Cinzelados com Raios"] = {
46112,
},
["Óculos Golpe-certeiro v3.0"] = {
46113,
},
["Lentes de Projeção da Desordem"] = {
46114,
},
["Óculos de Kório Duro"] = {
46115,
},
["Óculos Quad Golpe Mortal X44"] = {
46116,
},
["Anel do Poder Forjado"] = {
46122,
},
["Anel da Vida Fluida"] = {
46123,
},
["Anel de Kório Duro"] = {
46124,
},
["Pingente do Fogo Solar"] = {
46125,
},
["Amuleto da Vida Fluida"] = {
46126,
},
["Gargantilha de Kório Duro"] = {
46127,
},
["Mitenes do Fogo Solar"] = {
46128,
},
["Luvas da Luz Eterna"] = {
46129,
},
["Veste do Fogo Solar"] = {
46130,
},
["Veste da Luz Eterna"] = {
46131,
},
["Manoplas Solares de Couro"] = {
46132,
},
["Luvas-fênix do Seteiro"] = {
46133,
},
["Luvas do Crepúsculo Imortal"] = {
46134,
},
["Luvas de Escama Banhada de Sol"] = {
46135,
},
["Couraça Solar de Couro"] = {
46136,
},
["Abraço da Fênix"] = {
46137,
},
["Carapaça de Sol e Sombra"] = {
46138,
},
["Couraça de Escama Banhada de Sol"] = {
46139,
},
["Manoplas Abençoadas pelo Sol"] = {
46140,
},
["Manápulas de Kório Duro"] = {
46141,
},
["Peitoral Abençoado pelo Sol"] = {
46142,
},
["Loriga de Kório Duro"] = {
46144,
},
["Biscoito para Mascote"] = {
46168,
},
["Afundar Destroços da Máquina Voadora"] = {
46171,
},
["Foguéter X-51"] = {
46197,
},
["Foguéter X-51 X-TREMO"] = {
46199,
},
["Esmagar Armadilha de Mamute"] = {
46201,
},
["Máquina Climática Goblin"] = {
46203,
},
["Óculos Multifásicos"] = {
46273,
},
["Obter Leitura Multifásica"] = {
46281,
},
["Disfarce de Caranguejo"] = {
46337,
},
["Evocar Geni"] = {
46338,
},
["Fundir Kório Temperado"] = {
46353,
},
["Rede Reforçada"] = {
46361,
},
["Soprar Trompa Cenariana"] = {
46368,
},
["Plantar Totem Almeólico"] = {
46379,
},
["Curar Pelego de Caribu"] = {
46387,
},
["Aurolita Veloz"] = {
46403,
},
["Talassita Vigorosa"] = {
46405,
},
["Poder da Tempestade"] = {
46432,
},
["Ruginho"] = {
46425,
},
["Juca"] = {
46426,
},
["O Apanhador de Almas da Grande Mãe"] = {
46485,
},
["Ativar Reconstituidor Interdimensional"] = {
46547,
},
["Queimar Grãos"] = {
46574,
},
["Gelo da Morte"] = {
46578,
},
["Ninja Grenade [PH]"] = {
46590,
},
["Diamante Tempesterra Eterno"] = {
46597,
},
["Feniquinha"] = {
46599,
},
["Diamante Fogocéu Incandescente"] = {
46601,
},
["Arpão de Draco"] = {
46607,
},
["Falcostruz Branco Veloz"] = {
46628,
},
["Foice Gélida"] = {
46643,
372331,
},
["Bola de neve enorme"] = {
46661,
},
["Kebab Torrado de Urso"] = {
46684,
},
["Ursobúrguer Suculento"] = {
46688,
},
["Botas-foguete Xtremas Lite"] = {
46697,
},
["Não Requer Munição"] = {
46699,
},
["Quebrando"] = {
46700,
},
["Abrir Prisão Arcana"] = {
46760,
},
["Fogo Líquido de Eluna"] = {
46770,
},
["Estatueta – Jabuti Empíreo"] = {
46775,
},
["Estatueta – Javali de Kório"] = {
46776,
},
["Estatueta – Serpente Carmesim"] = {
46777,
},
["Estatueta – Pantera de Cantonegro"] = {
46778,
},
["Estatueta – Albatroz Espuma-marinha"] = {
46779,
},
["Jabuti Empíreo"] = {
46780,
},
["Javali de Kório"] = {
46782,
},
["Serpente Carmesim"] = {
46783,
},
["Pantera de Cantonegro"] = {
46784,
},
["Albatroz Espuma-marinha"] = {
46785,
},
["Ativar Concentração de Poder"] = {
46793,
},
["Missão – Tundra Boreana – Preparar Carrinho de Explosivos"] = {
46797,
},
["Talassita Régia"] = {
46803,
},
["Lançar Pedregulho"] = {
55818,
},
["Ira de Eluna"] = {
202911,
202916,
},
["Pura Morte de Shattrath"] = {
46837,
},
["Luz Cegante de Shattrath"] = {
46839,
},
["Sinalizador de Raelorasz"] = {
46849,
},
["Foguete de Fogos de Artifício Vermelhos"] = {
47004,
},
["Arremessar Pedregulho"] = {
47005,
},
["Apagar"] = {
279531,
},
["Restaurar Diário"] = {
47039,
},
["Montar Jaula"] = {
47042,
},
["Pedra do Alquimista do Guardião"] = {
47046,
},
["Pedra do Alquimista do Feiticeiro"] = {
47048,
},
["Pedra do Alquimista do Redentor"] = {
47049,
},
["Pedra do Alquimista do Assassino"] = {
47050,
},
["Esmeralda Espuma-marinha Vigorosa"] = {
47053,
},
["Esmeralda Espuma-marinha Estável"] = {
47054,
},
["Lumepedra Temerária"] = {
47055,
},
["Olho-de-leão Veloz"] = {
47056,
},
["Pedra Decifradora de Runas"] = {
47058,
},
["Teleporte de Agulha de Mana"] = {
47097,
},
["Evocar Imagem de Drakuru"] = {
47110,
},
["Lanterna Totêmica"] = {
47129,
},
["Preparar Sismógrafo"] = {
47130,
},
["Isca de Tu'u'gwar"] = {
47159,
},
["Convertendo Colheiteiro"] = {
47166,
},
["Empalar Leviroth"] = {
47170,
},
["Queiminação"] = {
47207,
},
["Infusão Rúnica"] = {
47215,
48846,
},
["Raiva Espumante"] = {
47217,
},
["Paraquedas de Exercício do Biela"] = {
47228,
},
["Carta em Chamas"] = {
47256,
},
["Evocar Lúrido"] = {
47276,
},
["Coletando Sangue Negro de Yogg-Saron"] = {
47291,
},
["Estandarte de Batalha Brado Guerreiro"] = {
47304,
},
["Carga Explosiva Potente"] = {
47305,
},
["Tem Cerveja Escura da Cerevísia"] = {
47331,
},
["Cerveja Escura da Cerevísia"] = {
47371,
},
["Anel de Controle do Foco da Linha do Meridiano"] = {
47374,
},
["Bênção de Karun"] = {
47394,
},
["Destrancando a Prisão Anub'ar"] = {
47412,
},
["Chamar Mantícora de Batalha Kor'kron"] = {
47423,
},
["Indigerível"] = {
47430,
},
["Capturar Cria de Yormungar"] = {
47431,
},
["Raspar Cuspe Corrosivo"] = {
47435,
},
["Evocar Nativo Morsano"] = {
47455,
},
["Amuleto de Controle do Foco da Linha do Meridiano"] = {
47469,
},
["Evocar Máquina Toupeira"] = {
265404,
},
["Detectar Demônios"] = {
47524,
},
["Casca dos Andarilhos"] = {
47530,
},
["Extrair Poder"] = {
47542,
},
["Dispersão"] = {
373016,
397275,
397276,
397278,
},
["Quebra-runas de Gavrocha"] = {
47604,
},
["Inoculação de Vida Selvagem"] = {
47627,
},
["Talismã de Controle do Foco da Linha do Meridiano"] = {
47634,
},
["Potente de Vigor"] = {
47672,
},
["Soar Gongos"] = {
47701,
},
["União Profana"] = {
47702,
},
["Drenar Gelo"] = {
47722,
},
["Poço Gravitacional"] = {
89496,
},
["Jogar Dado"] = {
47770,
},
["Jogue os Dados"] = {
47776,
95214,
},
["Soprar Neve"] = {
47778,
},
["Evocar Golem de Guerra"] = {
47794,
},
["Raiva Imponente"] = {
47806,
},
["Foco de Cura"] = {
47807,
},
["Maior de Velocidade"] = {
47898,
74256,
},
["Supervida"] = {
47900,
},
["Vitalidade de Tuskarr"] = {
47901,
},
["Óleo Excepcional de Mana"] = {
47904,
},
["Evocar Golem de Guerra Carregado"] = {
47910,
},
["Chamar Retalhador do Xink"] = {
47919,
},
["Atordoado"] = {
1222735,
},
["Destruir Núcleo de Força"] = {
47935,
},
["Sangue de Loguhn"] = {
47970,
},
["Vassoura Mágica"] = {
47977,
},
["Abrir Jaula de Dun Argol"] = {
47978,
},
["Cristal de Harmonização do Meridiano"] = {
48021,
},
["Montaria do Cavaleiro Sem Cabeça"] = {
48025,
},
["Elekk de Guerra Preto"] = {
48027,
},
["Evocar a Cervejeira"] = {
48041,
68270,
101286,
178422,
286577,
},
["Evocar a Cervejeira Negra"] = {
48042,
68271,
101285,
286542,
},
["Usar Câmera"] = {
48046,
},
["Imbuir Oferenda"] = {
48052,
},
["Colocar Oferenda"] = {
50564,
121172,
},
["Summon Offering Bunny"] = {
48061,
},
["Disfarce de Feitor da Runa Férrea"] = {
48064,
},
["Pergaminho de Revocação"] = {
48129,
60320,
60321,
},
["Bênção da Luz"] = {
220058,
241712,
},
["Ampola de Praga"] = {
48188,
},
["Amostrar Energia"] = {
48218,
},
["Baralho de Ladinos"] = {
48221,
48234,
48235,
},
["Esmagar"] = {
313033,
},
["Baralho de Espadas"] = {
48239,
48240,
48242,
48244,
},
["Protótipo de Aguilhão Neural"] = {
48252,
},
["Avanço da Morte"] = {
441751,
441752,
},
["Caixa de Ratos"] = {
48268,
},
["Rebenque da Ofensiva"] = {
48290,
},
["Evocar Grom'thar, o Arauto do Trovão"] = {
48328,
},
["Macaqueando!"] = {
48332,
},
["Bombas de Mestre de Cerco"] = {
48345,
},
["Bexiga de Respiração de Tua'kea"] = {
48359,
},
["Chamar Grifo de Invergarde"] = {
48388,
},
["O Burro e a Cenoura"] = {
48401,
},
["Espírito Esportivo"] = {
48406,
},
["Essência de Competitividade"] = {
48408,
},
["Cupins da Família Levine"] = {
48427,
},
["Água Escaldante do Boticário"] = {
48455,
},
["Tocha Verdejante"] = {
48481,
},
["Cinzas de Vordrassil"] = {
48549,
},
["Ferro de Marcar do Alto Executor"] = {
48603,
},
["Turbinar"] = {
446764,
},
["Coletando Minério Estranho"] = {
48625,
},
["Espelho Mágico da Banshee"] = {
48679,
},
["Pet Toy - Fetch Ball - Throw Ball"] = {
48650,
173368,
173388,
173409,
},
["Imbuir Poder"] = {
300968,
},
["Marco Destrutivo"] = {
48711,
},
["Bastão da Compulsão"] = {
48712,
},
["Coleira de Corda de Mascote"] = {
48722,
},
["Robô Teleguiado de Quarteirão"] = {
48731,
},
["Primeiro Respondente da Falésia Invernal"] = {
48739,
},
["Plantando Bomba da Mina Invergarde"] = {
48741,
},
["Chama de Neltharion"] = {
48790,
},
["Injetor Rúnico de Cura"] = {
48807,
67489,
},
["Renovar Escaramuçador"] = {
48812,
},
["Renovar Infantaria"] = {
48845,
},
["Fúria Feral"] = {
48848,
},
["Pureza Curadora"] = {
48855,
},
["Aura do Esquecido"] = {
48864,
},
["Graça Perfumada"] = {
48865,
},
["Canção de Orik"] = {
48866,
},
["Ataque Enlouquecido"] = {
48867,
},
["Rapidez do Clamacéus"] = {
48868,
48874,
},
["Bala de Canela de Ignimpacto"] = {
48889,
},
["JU.G.U.I.N.H.A."] = {
48890,
},
["Bala Reconfortante de Hortelã"] = {
48891,
},
["Quebra-queixo Vil"] = {
48892,
},
["Zevra Veloz"] = {
48954,
49322,
},
["Chamado do Noctífero"] = {
140453,
},
["Queimar Cadáver"] = {
48974,
58515,
85555,
136711,
},
["Sorriso Ofuscante"] = {
49007,
},
["Experiência Extracorpórea"] = {
49097,
},
["Reviver Carniçal"] = {
217050,
},
["Dardo Tranquilizante"] = {
49134,
286378,
465183,
474272,
1217095,
},
["Instabilidade Perpétua"] = {
49163,
},
["Draco Etéreo Vingativo"] = {
49193,
},
["Criar Ar Eterno"] = {
49234,
},
["Criar Fogo Eterno"] = {
49244,
},
["Criar Água Eterna"] = {
49245,
},
["Criar Sombra Eterna"] = {
49246,
},
["Criar Vida Eterna"] = {
49247,
},
["Criar Terra Eterna"] = {
49248,
},
["Pendurar Cenoura selvagem"] = {
49266,
},
["Assustar Mustangue das Terras Altas"] = {
49319,
},
["Prisão de Gelo"] = {
373239,
397258,
397261,
397262,
},
["Chamar Draco Esmeralda"] = {
49345,
},
["Plantando Bolota-rubi"] = {
49349,
},
["Controle-remoto do Carrinho Bate-bate"] = {
49352,
},
["Kodo de Montaria da CervaFest"] = {
49378,
},
["Grande Kodo da CervaFest"] = {
49379,
},
["Chamar Draco Âmbar"] = {
49461,
},
["Chamar Draco Rubi"] = {
49462,
},
["Ficar Sóbrio"] = {
177784,
},
["Olhos de Águia"] = {
49546,
},
["Penas de Garraérea"] = {
49566,
},
["Garra da Morte"] = {
361126,
397224,
397225,
397226,
},
["Sementes da Fúria da Natureza"] = {
49587,
},
["Sinalizador do Bravo"] = {
49625,
},
["Sinalizador do Sargento"] = {
49634,
},
["Rédeas de Grifo da Ofensiva"] = {
49642,
},
["Sapatos Sociais"] = {
49677,
},
["Mistura Experimental"] = {
49736,
},
["Granada Goblin de Propulsão a Foguete"] = {
49761,
},
["Visão de Zelig"] = {
49817,
},
["Usando Controle Remoto do Cervatroz"] = {
49844,
},
["Ampulheta da Eternidade"] = {
49890,
60808,
},
["Comerciante de Almas Etéreo"] = {
49964,
},
["Jura de Sangue"] = {
50141,
},
["Óculos Escuros Chiques"] = {
50009,
},
["Soltar Múmia"] = {
50032,
},
["Evocar Soldados Abóbora"] = {
50070,
177944,
},
["Bastão do Despertar"] = {
50165,
},
["Sangue de Worg"] = {
50166,
},
["Sacola Botânica de Mika"] = {
50194,
},
["Cosmético – Faísca da Mão Direita"] = {
50200,
},
["Caminho de Illidan"] = {
50247,
},
["Drenar Sangue"] = {
50251,
},
["Lança Envenenada"] = {
205736,
},
["Dedos Leves"] = {
50261,
},
["Agilidade do Marinheiro"] = {
50263,
},
["Arremessar Relíquia"] = {
50282,
},
["Evocar Globo Espelhado"] = {
50317,
},
["Controle de Arpão Vraikal"] = {
50331,
},
["Combinar Diagramas do Golem"] = {
50342,
},
["Licor Etéreo"] = {
50369,
},
["Essência Diluída de Etéreum"] = {
50425,
},
["Chamar Subjugador do Repouso das Serpes"] = {
50426,
},
["Elo Elemental de Água"] = {
50427,
},
["Zona Antimagia"] = {
361629,
397306,
397307,
397308,
},
["Esfera de Essência Etérea"] = {
50477,
},
["Ligação para o Plano das Águas"] = {
50632,
},
["Jaqueta de Aykaramba"] = {
50644,
},
["Pantalonas de Aykaramba"] = {
50647,
},
["Raio Concentrado"] = {
215630,
},
["Mojo Modificado"] = {
50706,
},
["Esmagar Maçã"] = {
50749,
},
["Runa do Destino da Energia Primeva"] = {
50781,
},
["Óleo de Fígado de Murloc"] = {
50809,
},
["Rato de Zul'Drak"] = {
50894,
},
["Armadura de Perna de Yormungar"] = {
50901,
},
["Armadura de Perna Nerubiana"] = {
50902,
},
["Armadura de Perna de Escama de Serpe"] = {
50913,
},
["Proteção contra Feras"] = {
50929,
},
["Armadura de Perna de Couro Álgido"] = {
60581,
},
["Armadura de Perna de Escama de Gelo"] = {
60582,
},
["Mala de Viagem do Coureador"] = {
50970,
},
["Bolsa de Mineração de Mamute"] = {
50971,
},
["Chapéu Cinzento"] = {
55248,
},
["Casquete do Norte"] = {
55247,
},
["Chapéu Confortável de Pele de Guaxinim"] = {
55246,
},
["O Atirador Perito Ríspido"] = {
55245,
},
["Falanginho Assustado"] = {
50979,
},
["Bagaceira de Sulfuron"] = {
50986,
},
["Matéria Negra"] = {
65025,
},
["Triturar Ervas"] = {
210219,
},
["Cerveja Atroz"] = {
51010,
},
["Lançar Ingrediente"] = {
1276072,
},
["Ter Betônica"] = {
51047,
},
["Ter Ovo de Águia Avinagrado"] = {
51056,
},
["Ter Guano Pintado"] = {
51058,
},
["Ter Asa Seca de Morcego"] = {
51060,
},
["Ter Sidra Redonda Envelhecida"] = {
51063,
},
["Ter Dentes Pulverizados de Gárgula"] = {
51065,
},
["Ter Verme de Lama Lodosa"] = {
51068,
},
["Ter Ovo Espinhento de Aranha"] = {
51070,
},
["Barragem de Sombras"] = {
395758,
397673,
397675,
397677,
},
["Ter Cabeça de Arenque Peludo"] = {
51075,
},
["Ter Perspiração Pútrida de Pirata"] = {
51078,
},
["Ter Água Engarrafada da Coroa de Gelo"] = {
51080,
},
["Ter Asas de Vespa"] = {
51082,
},
["Ter Mojo Prismático"] = {
51084,
},
["Ter Garra de Raptor"] = {
51086,
},
["Ter Semente Âmbar"] = {
51088,
},
["Ter Gelo Incandescente"] = {
51090,
},
["Ter Garra Encolhida de Dragão"] = {
51092,
},
["Ter Muco Gelado de Serpente"] = {
51094,
},
["Ter Mucoporco Cristalizado"] = {
51096,
},
["Ter Cristais Triturados de Basilisco"] = {
51098,
},
["Ter Matatroll"] = {
51101,
},
["Ter Linfa Congelada de Aranha"] = {
51104,
},
["Bomba Relógio"] = {
175631,
},
["Evocar Espírito do Coiote"] = {
51149,
},
["Colocar Cristais do Pilar Beira-céu"] = {
51151,
},
["Atirador de Novelo Emaranhado"] = {
51165,
},
["Evocar Goregek, o Caçador Pinhacerda"] = {
51186,
},
["Evocar Dajik, o Caça-vespas"] = {
51188,
},
["Evocar Zepik, o Caça-gorloc"] = {
51189,
},
["Evocar Lafu"] = {
51190,
},
["Evocar Jaloot"] = {
51191,
},
["Evocar Mútli"] = {
51192,
},
["Usar Incenso de Su-Rahm"] = {
51210,
},
["Posicionar Estandarte"] = {
51247,
156222,
},
["Incinerar Cadáver"] = {
51276,
},
["Disfarce de Samambaia-da-areia"] = {
51319,
},
["Disparar RJR"] = {
51330,
},
["Escavando em Busca de Tesouro"] = {
51333,
},
["Derrota da Empreendimentos S.A!"] = {
51346,
51352,
},
["Derrota da Empreendimentos S.A."] = {
51349,
51359,
},
["Lançador de Arpões"] = {
51355,
},
["Andar de trenó"] = {
51358,
},
["Arremessar Granada"] = {
51381,
},
["Chave do Cristal do Ritual"] = {
51404,
},
["Grande Urso de Batalha"] = {
51412,
},
["Aura de Sopro Peçonhento"] = {
51414,
},
["Tempestade Relampejante"] = {
372532,
397265,
397266,
397267,
},
["Punho de Ferro"] = {
134832,
},
["G.R.A.N.A.D.A de Festa"] = {
51510,
},
["Perneiras Árticas Escuras"] = {
51569,
},
["Peito d'Armas Ártico Escuro"] = {
51570,
},
["Colocar Bandeira de Provocação"] = {
51640,
},
["Colocar Arnês"] = {
51659,
},
["Arraiazinha Etérea"] = {
51716,
},
["Blasonar Lâmina Rúnica"] = {
51737,
51769,
},
["Gritos dos Mortos"] = {
214798,
214817,
},
["Descarga Estática"] = {
245745,
},
["Alma Perdida"] = {
333801,
},
["Crescimento Cristalino"] = {
196783,
},
["Completar Missão Tenris Sanguebreu (ITEM)"] = {
51812,
},
["Tufão"] = {
91341,
144205,
371793,
},
["Proteção de Freya"] = {
51845,
},
["Morceguinho Vampírico"] = {
51851,
},
["Chutar Nabunda"] = {
51866,
},
["Bigodes de Har'koa"] = {
51895,
},
["Caos"] = {
1244254,
1245052,
1253220,
},
["Amuleto da Sorte de Ferro Negro"] = {
51952,
},
["Cachimbo de Ferro Negro"] = {
51953,
},
["Alçado"] = {
51954,
},
["Bêbado Abjeto"] = {
51955,
},
["Chamado do Guardião da Vida"] = {
51957,
},
["Teleporte: Zul'Farrak"] = {
51958,
},
["Rede para Galinha"] = {
51959,
},
["Oferecer Ponche da Selva"] = {
51962,
},
["Incenso do Atormentador"] = {
51964,
},
["Disfarce do Flagelo"] = {
51966,
},
["Visgo de Yormungar"] = {
51978,
},
["Olhos de Visão Longínqua"] = {
51985,
},
["Agente Mutagênico Etéreo"] = {
52009,
},
["Evocar Bacia"] = {
52023,
},
["Chamado do Etimidiano"] = {
52066,
},
["Faca de Ahunae"] = {
52090,
},
["Olho de Negraluna"] = {
132789,
},
["Rede de Morcego"] = {
52151,
},
["Chapéu Famoso de Dom Ramón"] = {
52172,
},
["Diluir Caldeirões da Praga"] = {
52227,
},
["Vara Mandingada de Quetz'lun"] = {
52251,
},
["Canalizar Encantar"] = {
52252,
52389,
52487,
53102,
},
["Evocar Kartak"] = {
52276,
},
["Coletar Amostra de Muco"] = {
52308,
},
["Colocar Cargas"] = {
52315,
},
["Evocar Soo-holu"] = {
52333,
},
["Ritual de Quetz'lun"] = {
52366,
},
["Posicionar Carga de Cequatrum"] = {
52410,
},
["Carregar Cequatrum"] = {
52418,
66271,
},
["Deflexão"] = {
52420,
},
["Dádiva do Ceifador"] = {
52481,
},
["Medalhão de Mam'toth"] = {
52596,
},
["Gelito"] = {
52615,
170225,
170293,
},
["Escudo Caótico"] = {
177268,
},
["Deslocamento Temporal"] = {
225138,
299894,
},
["Removedor de Bagata da Carranca"] = {
52655,
},
["Espada de Yara"] = {
52668,
},
["Cerimônia de Dervixe da Carranca"] = {
52669,
},
["Tiki de Drek'maz"] = {
52673,
},
["Encantamento Mágico de Tiri"] = {
52674,
},
["Aura de Cetro de Teleporte"] = {
52678,
},
["Beberagem Especial do Noth"] = {
52697,
},
["Eletricamente Carregado"] = {
202887,
},
["Braçadeiras das Almas Acorrentadas"] = {
52733,
},
["Tintura da Reparadora Sombria"] = {
52741,
},
["Disparo Impactante"] = {
289391,
},
["Golpe Persuasivo"] = {
52781,
},
["Chave do Senhor da Guerra Zol'maz"] = {
52815,
},
["Canto de Vento e Água"] = {
52892,
},
["Canto da Purificação"] = {
52941,
},
["Convocação do Profeta de Akali"] = {
52956,
},
["Recolher Água Tocada pelo Sol"] = {
52963,
},
["Criar Cordissangue Tocado pelo Sol"] = {
52967,
},
["Ensanguentar Espada do Rejek"] = {
52992,
},
["Bandeira de Duelo"] = {
1269623,
},
["Trompa da Fecundidade"] = {
53020,
},
["Paraquedas do Cruzado"] = {
53031,
},
["Didjeridu da Contemplação"] = {
53038,
},
["Kentaum"] = {
53056,
},
["Cobertura"] = {
53061,
},
["Bomba de Estilhaço"] = {
53075,
},
["Armadilha Volátil"] = {
53079,
},
["Armadilha Enredante"] = {
53078,
},
["Tyraelzinho"] = {
53082,
},
["Lançar Explosivos da Empreendimentos S.A."] = {
53145,
},
["Ter Baba de Carniçal"] = {
53146,
},
["Ter Tripas de Abominação"] = {
53147,
},
["Ter Cristal da Praga"] = {
53149,
},
["Chamado de Ninhálgida"] = {
53173,
},
["Apocalipse"] = {
202618,
214839,
},
["Granada de Saronita"] = {
54466,
},
["Cristal da Garra Gélida"] = {
53279,
},
["Cristal da Tempestade Violenta"] = {
53286,
},
["Cristal de Energia Instável"] = {
53287,
},
["Crânio Fantasmagórico"] = {
53316,
},
["Jogar Isca de Lobo"] = {
53326,
},
["Força dos Feralma"] = {
53355,
},
["Poder dos Grandiosos"] = {
53371,
},
["Cerveja Forte do Cervaforte"] = {
53373,
},
["Misturar Força Secreta dos Feralma"] = {
53392,
},
["Energizar Cristal Polido"] = {
53416,
},
["Estripador de Arcanita"] = {
53440,
},
["WotLK Prologue Frozen Shade Summon Aura"] = {
53459,
},
["Dardo"] = {
259758,
},
["Presas Envenenadas"] = {
274590,
},
["Elixir de Ira"] = {
53746,
},
["Elixir da Versatilidade"] = {
53747,
},
["Potente de Força"] = {
53748,
74254,
},
["Elixir do Guru"] = {
53749,
},
["Elixir de Fortitude Potente"] = {
53751,
},
["Frasco Inferior de Resistência"] = {
53752,
},
["Sono do Pesadelo"] = {
53753,
},
["Frasco da Serpe Gélida"] = {
53755,
},
["Frasco de Sangue Pétreo"] = {
53758,
},
["Frasco da Raiva Infinita"] = {
53760,
},
["Indestrutível"] = {
53762,
},
["Versatilidade Poderosa"] = {
53764,
},
["Óleo de Pigmeu"] = {
53808,
},
["Rubi Escarlate Vistoso"] = {
53830,
},
["Cristal do Sol Místico"] = {
53857,
},
["Cristal Sombrio Misterioso"] = {
53865,
},
["Cristal Sombrio do Defensor"] = {
53869,
},
["Citrino Grande Resplandecente"] = {
53875,
},
["Citrino Grande Mortal"] = {
53877,
},
["Citrino Grande Luzidio"] = {
53879,
},
["Citrino Grande Obstinado"] = {
53884,
},
["Citrino Grande Temerário"] = {
53885,
},
["Jade-escuro Ligeiro"] = {
53917,
},
["Jade-escuro Estável"] = {
53919,
},
["Cristal Sombrio Purificado"] = {
53921,
},
["Jade-escuro Turvo"] = {
53924,
},
["Jade-escuro Radiante"] = {
53932,
},
["Jade-escuro Estilhaçado"] = {
53933,
},
["Poção Potente de Proteção contra o Arcano"] = {
53936,
},
["Poção Potente de Proteção contra o Gelo"] = {
53937,
},
["Poção Potente de Proteção contra a Sombra"] = {
53938,
},
["Poção Potente de Proteção contra o Fogo"] = {
53939,
},
["Poção Potente de Proteção contra a Natureza"] = {
53942,
},
["Calcedônia Tempestuosa"] = {
53943,
},
["Rubi Escarlate Delicado"] = {
53945,
},
["Rubi Escarlate Brilhante"] = {
53946,
},
["Luz-do-outono Sutil"] = {
53948,
},
["Rubi Escarlate Dardejante"] = {
53949,
},
["Rubi Escarlate Exato"] = {
53951,
},
["Safira Celeste Maciça"] = {
53952,
},
["Safira Celeste Rutilante"] = {
53954,
},
["Safira Celeste Tempestuosa"] = {
53955,
},
["Luz-do-outono Lisa"] = {
53957,
},
["Safira Celeste Rígida"] = {
53958,
},
["Luz-do-outono Mística"] = {
53960,
},
["Luz-do-outono Veloz"] = {
53961,
},
["Opala-do-crepúsculo Soberana"] = {
53962,
},
["Opala-do-crepúsculo Cambiante"] = {
53963,
},
["Opala-do-crepúsculo Eterna"] = {
53965,
},
["Opala-do-crepúsculo Purificada"] = {
53966,
},
["Opala-do-crepúsculo Misteriosa"] = {
53968,
},
["Opala-do-crepúsculo do Defensor"] = {
53972,
},
["Opala-do-crepúsculo do Guardião"] = {
53974,
},
["Topázio Monarca Inscrito"] = {
53975,
},
["Opala-do-crepúsculo Cinzelada"] = {
53976,
},
["Topázio Monarca do Campeão"] = {
53977,
},
["Topázio Monarca Resplandecente"] = {
53978,
},
["Topázio Monarca Mortal"] = {
53988,
},
["Opala-do-crepúsculo Irisada"] = {
53980,
},
["Topázio Monarca Luzidio"] = {
53981,
},
["Topázio Monarca Potente"] = {
53984,
},
["Opala-do-crepúsculo Velada"] = {
53985,
},
["Topázio Monarca Obstinado"] = {
53986,
},
["Topázio Monarca Temerário"] = {
53987,
},
["Topázio Monarca Hábil"] = {
53991,
},
["Topázio Monarca Impávido"] = {
53993,
},
["Opala-do-crepúsculo Precisa"] = {
53994,
},
["Esmeralda-da-floresta Serrilhada"] = {
53996,
},
["Esmeralda-da-floresta Ligeira"] = {
53997,
},
["Esmeralda-da-floresta Régia"] = {
53998,
},
["Esmeralda-da-floresta Estável"] = {
54000,
},
["Esmeralda-da-floresta Vigorosa"] = {
54001,
},
["Esmeralda-da-floresta Fumê"] = {
54003,
},
["Esmeralda-da-floresta Turva"] = {
54005,
},
["Esmeralda-da-floresta Relampejante"] = {
54009,
},
["Esmeralda-da-floresta Energizada"] = {
54011,
},
["Esmeralda-da-floresta Radiante"] = {
54012,
},
["Esmeralda-da-floresta Estilhaçada"] = {
54014,
},
["Topázio Monarca Tenaz"] = {
54019,
},
["Topázio Monarca Resoluto"] = {
54023,
},
["Acender Lâmpada"] = {
60535,
},
["Kit do Mata-monstros"] = {
54092,
},
["Robô-foguete de Corda"] = {
54187,
},
["Sifão do Sangue Vital"] = {
54191,
},
["Voo em Clima Frio"] = {
54197,
},
["Frasco de Puro Mojo"] = {
54212,
},
["Impacto d'Água"] = {
77571,
450908,
},
["WotLK Prologue Dual-plagued Brain Summon Aura"] = {
54295,
},
["Evocar Matriarca Ursa de Guerra"] = {
54301,
56345,
},
["Evocar Cavaleiro Argênteo"] = {
54308,
},
["Estandarte da Aurora Argêntea"] = {
54329,
},
["Isca Explosiva"] = {
54359,
},
["Estouro"] = {
364002,
364639,
},
["Pedra do Flagelo"] = {
54403,
},
["Argent Tome Bunny Spawn"] = {
54418,
},
["Armadura Inferior"] = {
54497,
},
["Mortalha da Escuridão"] = {
220110,
},
["Mina Terrestre Aprimorada"] = {
54536,
},
["Abrindo Baú da Ofensiva Escarlate"] = {
54544,
},
["Arremessar C.M.O.R.R.E."] = {
54577,
},
["Explosivo Instável"] = {
54584,
},
["Leiloeiro a Vapor"] = {
54614,
},
["Destravando Prisão d'Alma"] = {
54669,
},
["Item - Base de Angústia do Cavaleiro da Morte"] = {
54695,
},
["Rastrear Unidades Mecânicas"] = {
229533,
},
["Sonic Awareness (DND)"] = {
54707,
},
["UAL-LI"] = {
54710,
},
["Sucatinho"] = {
54711,
},
["Golpes Mortais"] = {
60341,
},
["Montaria Alada da Lâmina de Ébano"] = {
54729,
},
["Gerador PEM"] = {
54736,
},
["Estrela de Luz"] = {
54738,
},
["Urso Polar Branco"] = {
54753,
},
["Vraikal Gélido da Reação da Força"] = {
54784,
},
["Escudo Sônico"] = {
54808,
},
["Espírito Purificado"] = {
54838,
},
["Capacitor de Trovões"] = {
54841,
},
["Óculos de Raios-X"] = {
54844,
},
["Marca da Orca"] = {
54872,
},
["Traje Mecatrônico ZX-5103"] = {
54903,
},
["Arpão das Hyldnir"] = {
54933,
},
["Célula de Energia do Teleporte"] = {
54963,
},
["Evocar e Montar Cão do Gelo"] = {
54964,
},
["Omoplatas Reforçadas de Cobalto"] = {
54978,
},
["Elmo Reforçado de Cobalto"] = {
54979,
},
["Coxotes Reforçados de Cobalto"] = {
54980,
},
["Peito d'Armas Reforçado de Cobalto"] = {
54981,
},
["Forro de Flexitrama"] = {
55002,
},
["Extintor de Incêndio"] = {
55037,
},
["Entrar em contato com Brann"] = {
61122,
},
["Gerador de Raios Gnômico"] = {
55039,
},
["Pikolino"] = {
55068,
},
["Mira Solar"] = {
55076,
},
["Destrancar Grilhão"] = {
55083,
103878,
103879,
103880,
},
["Corcel Luzente"] = {
55115,
},
["Mira Furacórdio"] = {
55135,
},
["Recuperar Dados"] = {
55161,
},
["Combinar Fragmentos de Disco"] = {
55165,
},
["Disco Carregado"] = {
55197,
},
["Avalanche"] = {
74197,
},
["Beber Vinho"] = {
55296,
},
["Fome Voraz"] = {
331624,
},
["Lentes Focalizadoras de Jade-escuro"] = {
55346,
},
["Evocar Stefan"] = {
55368,
},
["Diamante Farpacéu Protegido"] = {
55384,
},
["Diamante Farpacéu Incansável"] = {
55386,
},
["Diamante Farpacéu Esquecido"] = {
55387,
},
["Diamante Farpacéu Impassível"] = {
55388,
},
["Diamante Farpacéu Caótico"] = {
55389,
},
["Diamante Farpacéu Destrutivo"] = {
55390,
},
["Diamante Farpacéu Incandescente"] = {
55392,
},
["Diamante Farpacéu Enigmático"] = {
55393,
},
["Diamante Farpacéu Ligeiro"] = {
55394,
},
["Diamante Farpacéu Trovejante"] = {
55395,
},
["Diamante Terracerco Sagaz"] = {
55396,
},
["Diamante Terracerco Fortificante"] = {
55397,
},
["Diamante Terracerco Eterno"] = {
55398,
},
["Diamante Terracerco Poderoso"] = {
55399,
},
["Diamante Terracerco Implacável"] = {
55400,
},
["Diamante Terracerco Austero"] = {
55401,
},
["Diamante Terracerco Persistente"] = {
55402,
},
["Diamante Terracerco Cortante"] = {
55403,
},
["Diamante Terracerco Revigorante"] = {
55404,
},
["Diamante Terracerco Rutilante"] = {
55405,
},
["Diamante Farpacéu Revitalizante"] = {
55407,
},
["Fogos de Artifício de Dalaran"] = {
55420,
},
["Evocar Flor"] = {
61818,
},
["Clamor da Terra"] = {
299393,
},
["Plantar Feixe Explosivo"] = {
55522,
},
["Explodindo a Tranca de Gymer"] = {
55525,
},
["Mecanotoca"] = {
55531,
60866,
433865,
},
["Rede de Friotrama"] = {
55536,
},
["Assear"] = {
55592,
},
["Magilinha Rutilante"] = {
55630,
},
["Magilinha Brilhante"] = {
55631,
56009,
},
["Magilinha Lazúli"] = {
55632,
},
["Magilinha Safira"] = {
55634,
56011,
},
["Eterna Fivela de Cinto"] = {
55655,
},
["Minerar Terra Encantada"] = {
55705,
},
["Disparo Gelado"] = {
55735,
},
["Fúria Argêntea"] = {
55747,
},
["Pancada Gelada"] = {
55755,
},
["Cataplasma Terreno"] = {
55797,
},
["Corrente de Arma de Titânio"] = {
55836,
},
["Vórtice"] = {
398870,
},
["Forçar Reação Filhos de Hodir"] = {
55953,
},
["Descanso Eterno"] = {
55983,
},
["Camisa Vermelha de Lenhador"] = {
55993,
},
["Camisa Azul de Lenhador"] = {
55994,
},
["Camisa Amarela de Lenhador"] = {
55995,
},
["Camisa Verde de Lenhador"] = {
55996,
},
["Camisa Vermelha de Operário"] = {
55997,
},
["Camisa Azul de Operário"] = {
55998,
},
["Camisa Rústica de Operário"] = {
55999,
},
["Camisa Verde de Operário"] = {
56000,
},
["Mortaluna"] = {
56001,
},
["Ebanotrama"] = {
56002,
},
["Feititrama"] = {
56003,
},
["Bolsa Abissal"] = {
56004,
},
["Bolsa Glacial"] = {
56005,
},
["Bolsa Misteriosa"] = {
56006,
},
["Bolsa de Friotrama"] = {
56007,
},
["Manto do Fogo-fátuo"] = {
56016,
},
["Manto do Calafrio Mortal"] = {
56017,
},
["Chapéu da Ruína Invernal"] = {
56018,
},
["Botas Stalactus Sedosas"] = {
56019,
},
["Calças de Lunálgida"] = {
56021,
},
["Meias-luvas Abençoadas pela Luz"] = {
56022,
},
["Sapatilhas da Aurora"] = {
56023,
},
["Veste de Mortaluna"] = {
56024,
},
["Luvas de Mortaluna"] = {
56025,
},
["Veste de Ebanotrama"] = {
56026,
},
["Luvas de Ebanotrama"] = {
56027,
},
["Veste de Feititrama"] = {
56028,
},
["Luvas de Feititrama"] = {
56029,
},
["Bastão de Disciplina"] = {
56033,
},
["Água Cristalizada"] = {
56040,
},
["Terra Cristalizada"] = {
56041,
},
["Fogo Cristalizado"] = {
56042,
},
["Vida Cristalizada"] = {
56043,
},
["Sombra Cristalizada"] = {
56044,
},
["Ar Cristalizado"] = {
56045,
},
["Olho-do-dragão Vistoso"] = {
56049,
},
["Olho-do-dragão Delicado"] = {
56052,
},
["Olho-do-dragão Brilhante"] = {
56053,
},
["Olho-do-dragão Sutil"] = {
56055,
},
["Olho-do-dragão Dardejante"] = {
56056,
},
["Olho-do-dragão Místico"] = {
56079,
},
["Olho-do-dragão Exato"] = {
56081,
},
["Olho-do-dragão Veloz"] = {
56083,
},
["Olho-do-dragão Rígido"] = {
56084,
},
["Olho-do-dragão Liso"] = {
56085,
},
["Olho-do-dragão Maciço"] = {
56086,
},
["Olho-do-dragão Rutilante"] = {
56087,
},
["Olho-do-dragão Tempestuoso"] = {
56088,
},
["Lebre de Rubi"] = {
56121,
},
["Cerveja – Rastreador de Bebidas"] = {
56128,
},
["Serpente do Ocaso"] = {
56184,
},
["Coruja de Safira"] = {
56186,
},
["Javali de Esmeralda"] = {
56188,
},
["Soprar Corneta de Guerra"] = {
56189,
},
["Lentes Focalizadoras de Cristal Sombrio"] = {
56190,
},
["Lentes Focalizadoras de Jade Sombra"] = {
56191,
},
["Destrancando Jaula de Jotunheim"] = {
56192,
},
["Recuperar Cadáver"] = {
56227,
},
["Bolo Comemorativo de Chocolate"] = {
56245,
},
["Bolo Adorável"] = {
56255,
},
["Pastelão de Cereja"] = {
56261,
},
["Bomba de Petrenedo"] = {
56275,
},
["Ler Pronunciamento"] = {
56278,
},
["Guarda Vil"] = {
56285,
},
["Evocar Worg Etéreo"] = {
56313,
},
["Bomba de Saronita"] = {
56350,
},
["Espigão de Escudo de Titânio"] = {
56353,
},
["Alimentar Águia da Crista de Gelo"] = {
56393,
},
["Injetor Rúnico de Mana"] = {
56403,
67490,
},
["Juramento Terrano"] = {
56409,
},
["Fé Cega"] = {
355893,
364828,
},
["Bomba de Fragmentação de Cobalto"] = {
67769,
},
["Carga Sapadora Termal Global"] = {
56488,
},
["Elo de Impacto de Titânio"] = {
56496,
},
["Anel de Titânio Terraguarda"] = {
56497,
},
["Anel do Choque Místico de Titânio"] = {
56498,
},
["Gargantilha de Impacto de Titânio"] = {
56499,
},
["Corrente de Titânio Terraguarda"] = {
56500,
},
["Colar do Choque Místico de Titânio"] = {
56501,
},
["Ativar Banco de Dados Móvel"] = {
56510,
},
["Trinchar Flanco de Urso"] = {
56562,
},
["Atrair Yorcuttar"] = {
56573,
},
["Ovos de Frango Selvagem"] = {
56576,
},
["Metamorfose de Bicho"] = {
56599,
},
["Lança de Hodir"] = {
56671,
},
["Campeão Argênteo"] = {
57819,
},
["Dente de Arngrim"] = {
56727,
},
["Beber Álcool"] = {
91292,
},
["Plantar Totem do Chefe"] = {
56765,
},
["Colocar Ovos Roubados"] = {
56788,
},
["Detecção"] = {
210108,
},
["Ventania"] = {
452221,
},
["Transformar-se em Casco Feroz"] = {
56863,
},
["Trompa da Fúria Elemental"] = {
56893,
},
["Evocar Cartomante de Negraluna"] = {
56894,
},
["Baralho de Lordes"] = {
57310,
57311,
57312,
57313,
57314,
57315,
57316,
57317,
},
["Berrante do Inverno"] = {
224678,
},
["Carta de Negraluna: Grandiosidade"] = {
57345,
},
["Carregando uma GG-PF"] = {
57348,
},
["Barreira Ilusória"] = {
57350,
},
["Berserker!"] = {
57351,
},
["Carta de Negraluna: Morte"] = {
57352,
},
["Bônus de Experiência de Herança +10%"] = {
57353,
},
["Minas Terrestres"] = {
57375,
},
["Carregando MTIs"] = {
57378,
},
["Belisquete de Bicho"] = {
57388,
},
["Banquete de Frutos do Mar"] = {
57423,
57426,
},
["Arenque Frito Picante"] = {
57433,
},
["Filé de Verme Rinolicioso"] = {
57434,
},
["Belisquete de Bichos"] = {
57435,
},
["Rinoceronte Saboroso"] = {
57436,
},
["Pargo Extremo"] = {
57437,
},
["Filé de Worg Esturricado"] = {
57438,
},
["Filé de Choco"] = {
57439,
},
["Delícias Temperadas de Mamute"] = {
57440,
},
["Pinadrago Esturricado"] = {
57441,
},
["Filé de Pinadrago"] = {
57442,
},
["Lanchinho do Rastreador"] = {
57443,
},
["Tempestade Arcana"] = {
387111,
397654,
397656,
397658,
},
["A Bomba Nua"] = {
57489,
},
["Escape de Voltarus"] = {
57553,
},
["Tigela de Maçãs de Dalaran"] = {
57653,
},
["Runa do Destino da Intenção Funesta"] = {
57672,
},
["Bolo de Carne de Cogumelo Infuso"] = {
57686,
},
["Saciado"] = {
375330,
1239149,
},
["Runa do Destino dos Pés Ligeiros"] = {
57727,
},
["Bandeja de Queijo e Vinho"] = {
57729,
},
["Cesta de Mostardos-quentes"] = {
57760,
},
["Cozido Vegetariano"] = {
57768,
},
["Ativação do Cristal de Controle"] = {
57804,
},
["Aspergir Água Benta"] = {
57806,
},
["Tem Tabardo"] = {
57818,
},
["Campeão de Ébano"] = {
57820,
},
["Campeão do Kirin Tor"] = {
57821,
},
["Campeão do Repouso das Serpes"] = {
57822,
},
["Marisco de Aguanegra"] = {
57844,
},
["Cajado do Evocador Mestre"] = {
57853,
},
["Proporção Inferior"] = {
58188,
},
["Trompa de Guerra de Áquerus"] = {
57906,
},
["Tecido Manchado"] = {
57908,
},
["Harmonizar Martelo da História"] = {
57939,
},
["Posicionar Orbe Olhar da Morte"] = {
57957,
},
["Plantar Estandarte Abençoado"] = {
58013,
},
["Amuleto de Jade Sangrento"] = {
58069,
},
["Estatueta de Mármore Faiscante"] = {
58073,
},
["Broche Solar Perverso"] = {
58074,
},
["Estatueta de Osso Intrincada"] = {
58075,
},
["Relíquia de Armadura Brilhante"] = {
58076,
},
["Antiguidade Solar Cambiante"] = {
58077,
},
["Derreter Fragmentos Serrilhados"] = {
58085,
},
["Lindo Colar de Calcedônia"] = {
58115,
},
["Inscrição de Disciplina Superior"] = {
58126,
},
["Inscrição de Cunhalva"] = {
58128,
},
["Inscrição dos Reis"] = {
58129,
},
["Anel do Poder Terreno"] = {
58147,
},
["Anel das Sombras Escarlates"] = {
58148,
},
["Anel Flaméolo"] = {
58149,
},
["Anel das Lágrimas do Norte"] = {
58150,
},
["Espreitador Ágil Subjugado"] = {
58151,
},
["O Ursol Camaleônico"] = {
58158,
},
["Marisco Jaggal"] = {
58160,
},
["Marisco Boca-grande"] = {
58165,
},
["Marisco de Casca Grossa"] = {
58168,
},
["Marisquinho com Cracas"] = {
58172,
},
["Vingança Alada"] = {
58244,
},
["Fogo dos Céus"] = {
58247,
},
["Lobo Espectral"] = {
58261,
92232,
},
["Poço das Almas"] = {
58275,
},
["Vitória Potente"] = {
58281,
},
["Arremessar"] = {
291514,
291624,
291784,
291786,
295851,
298979,
324357,
},
["Cerveja Descerredonda"] = {
58441,
},
["Cerveja Clara Carbonatada"] = {
58442,
},
["Cerveja de Aveia Dente de Worg"] = {
58444,
},
["Cerveja \"Bafo de Dragão\""] = {
58454,
},
["Banquete Gigantesco"] = {
58465,
58527,
},
["Banquete Pequeno"] = {
58474,
58528,
},
["Anel de Titânio Selvagem"] = {
58492,
},
["Moicanomorfose!"] = {
58493,
},
["Triste"] = {
58496,
},
["Feliz"] = {
58499,
438543,
},
["Furioso"] = {
58500,
},
["Frasco da Bota de Ferro"] = {
58501,
},
["Amedrontado"] = {
58502,
},
["Elo de Titânio Selvagem"] = {
58507,
},
["Jogar Maçã Podre"] = {
135445,
},
["Bolinho Saboroso"] = {
58512,
},
["Jogar Banana Podre"] = {
135447,
},
["Mamute da Semana Passada"] = {
58521,
},
["Mariscos Ruins"] = {
58523,
},
["Arenque Assombrado"] = {
58525,
},
["Cadáver do Vigia"] = {
58539,
},
["Draco Etéreo Brutal"] = {
58615,
},
["Tocha do Olakin"] = {
58641,
},
["Geist"] = {
58707,
},
["Viveiro Profano"] = {
58723,
},
["Bacanérrimo"] = {
58783,
},
["Reanimar Cruzado Olakin"] = {
58856,
},
["Andar Espiritual"] = {
441577,
441578,
},
["Lágrimas da Angústia"] = {
58901,
},
["Anel de Titânio Guardafria"] = {
58954,
},
["Grande Urso da Blizzard"] = {
58983,
},
["Evocar Dummy"] = {
59036,
},
["Elixir de Ira Diluído"] = {
59042,
},
["A Noite Mais Escura"] = {
59043,
95678,
127890,
},
["Elixir de Poder Mágico Diluído"] = {
59066,
},
["Elixir Nublacuca Diluído"] = {
59070,
},
["Biscoito do Ajudante Feliz"] = {
59090,
},
["+1000 Pesca"] = {
59188,
},
["Majestoso"] = {
59191,
},
["Esperto"] = {
59202,
},
["Rato Gigante de Esgoto"] = {
59250,
},
["Teleportar"] = {
59317,
},
["Vexame"] = {
59345,
},
["Certificado de Propriedade"] = {
59387,
},
["Como coletar tecidos"] = {
59390,
},
["Chave-mestra de Titânio"] = {
59403,
},
["Chave-mestra de Cobalto"] = {
59404,
},
["Evocar Abominação Reanimada"] = {
59565,
},
["Draco Lazúli"] = {
59567,
},
["Draco Azul"] = {
59568,
},
["Draco Bronze"] = {
59569,
246836,
},
["Draco Vermelho"] = {
59570,
},
["Draco do Crepúsculo"] = {
59571,
},
["Urso Polar Preto"] = {
59572,
},
["Urso Polar Marrom"] = {
59573,
},
["Foguete Antiaéreo"] = {
459838,
},
["Magia Negra"] = {
59625,
},
["Elixir dos Esgotos"] = {
59640,
},
["Criar Fluido Espinal Pustulento"] = {
59648,
},
["Draco Preto"] = {
59650,
},
["Neutralizar Praga"] = {
59655,
},
["Bravura Argêntea"] = {
59657,
},
["Heroísmo Argênteo"] = {
59658,
},
["+13 Pesca"] = {
59731,
},
["Fúria dos Feralma"] = {
59755,
59818,
},
["Estatueta - Caranguejo Monarca"] = {
59757,
},
["Inscrição de Triunfo"] = {
59771,
},
["Inscrição de Dominância"] = {
59773,
},
["Supremacia do Oráculo"] = {
59776,
},
["Mamute de Guerra Preto"] = {
59785,
59788,
},
["Abluções do Oráculo"] = {
59787,
},
["Mamute Lanoso"] = {
59791,
59793,
},
["Mamute do Gelo"] = {
59797,
59799,
},
["Grande Mamute do Gelo"] = {
61469,
61470,
},
["Lâmina Cruel"] = {
182395,
},
["Mão Veloz da Justiça"] = {
59906,
},
["Olho Penetrante da Fera"] = {
59915,
},
["Construir Barricada"] = {
59925,
},
["Couro Boreano"] = {
59926,
},
["Inscrição da Tempestade"] = {
59927,
},
["Inscrição do Rochedo"] = {
59928,
},
["Inscrição do Machado"] = {
59929,
},
["Inscrição do Pináculo"] = {
59932,
},
["Inscrição Maior do Machado"] = {
59934,
},
["Inscrição Maior do Rochedo"] = {
59936,
},
["Inscrição Maior da Tempestade"] = {
59937,
},
["Inscrição Maior do Pináculo"] = {
59941,
},
["Baralho de Magos"] = {
59953,
59956,
59957,
59958,
59959,
},
["Protodraco Vermelho"] = {
59961,
},
["Baralho de Demônios"] = {
59962,
59964,
59966,
59967,
59968,
},
["Protodraco Negro"] = {
59976,
},
["Protodraco Azul"] = {
59996,
},
["Protodraco Perdido no Tempo"] = {
60002,
},
["Protodraco Pestilento"] = {
60021,
},
["Protodraco Violeta"] = {
60024,
},
["Draco Albino"] = {
60025,
},
["Runa da Distorção"] = {
60036,
},
["Medalha de Bravura da Primeira Guerra"] = {
60054,
194625,
},
["Fluxo de Tempo"] = {
60061,
},
["A Hora é Agora!"] = {
60063,
101292,
127924,
194626,
},
["Atirar com MSG-3"] = {
60079,
},
["Atirar com Pistola de Dardos"] = {
60100,
},
["Temperos Velhos"] = {
60106,
},
["Grifo Emprestado"] = {
64749,
},
["Urso Marrom Encouraçado"] = {
60114,
60116,
},
["Urso de Guerra Preto"] = {
60118,
60119,
},
["Tempero Bebê"] = {
60122,
},
["Resoluto"] = {
60180,
234793,
},
["Selo do Panteão"] = {
60214,
},
["Talismã de Lavanthor"] = {
60215,
},
["Essência de Teia Diáfana"] = {
60221,
},
["Aura de Desaparecimento de Papagaio de Sangue"] = {
60244,
},
["Baralho de Prismas"] = {
60245,
},
["Baralho de Nobres"] = {
60255,
},
["Coletar Amostras"] = {
60256,
},
["Runa de Repulsão"] = {
60258,
},
["Baralho de Caos"] = {
60265,
},
["Baralho de Morte-viva"] = {
60276,
},
["Código do Defensor"] = {
60286,
},
["Fragmento de Incisivo"] = {
60299,
},
["Pedra-ume de Meteorito"] = {
60301,
},
["Combinar Essência"] = {
60304,
},
["Coração de Dragão"] = {
60305,
},
["Vestígio de Haldor"] = {
60306,
},
["Arremessar Massa Trêmula"] = {
60310,
},
["Discernimento Sombrio"] = {
60311,
},
["Fúria das Cinco Revoadas"] = {
60313,
},
["Sinete de Edward, o Excêntrico"] = {
60317,
},
["Marca de Norgannon"] = {
60319,
256827,
},
["Defesa Potente"] = {
60343,
},
["Pensamentos Potentes"] = {
60347,
},
["Motoca do Mecangenheiro"] = {
60424,
60867,
},
["Ácido Volátil"] = {
60428,
},
["Badalada Sinistra"] = {
60436,
},
["Sombra de Repugnaz"] = {
60439,
},
["Insígnia do Bandido"] = {
60442,
},
["Tente a Sorte!"] = {
60458,
},
["Ascensão"] = {
455394,
455482,
},
["Tomo de Fenômenos Arcanos"] = {
60471,
},
["Brasa de Forja"] = {
60473,
},
["Marca do Prisioneiro de Guerra"] = {
60480,
},
["Pêndulo das Correntes Telúricas"] = {
60482,
},
["Gravura da Alma Dragônica"] = {
60485,
},
["Extrato de Poder Necromântico"] = {
60487,
},
["Abraço da Aranha"] = {
60490,
},
["Praga Agonizante"] = {
60493,
},
["Salva-alma"] = {
60510,
},
["Talismã da Divindade Troll"] = {
60517,
},
["Centelha de Vida"] = {
60519,
},
["Talismã Alado"] = {
60521,
},
["Estatueta do Dragão Majestoso"] = {
60524,
},
["Cristais de Gelo Vivos"] = {
60526,
},
["Fluxo de Essências"] = {
60527,
},
["Bastão de Sifão"] = {
60528,
},
["Talismã da Premeditação"] = {
60529,
},
["Alma dos Mortos"] = {
60537,
},
["Maior de Potência"] = {
60621,
},
["Esmagador"] = {
60668,
188235,
},
["Criar Tese"] = {
60679,
60680,
60681,
},
["Estouro Pútrido"] = {
347047,
},
["Massacre"] = {
60691,
},
["Poderoso de Atributos"] = {
60692,
},
["Máscara do Eviscerador"] = {
60697,
},
["Ombreiras do Eviscerador"] = {
60702,
},
["Couraça do Eviscerador"] = {
60703,
},
["Braceletes do Eviscerador"] = {
60704,
},
["Manoplas do Eviscerador"] = {
60705,
},
["Cinta do Eviscerador"] = {
60706,
},
["Superior de Potência"] = {
60707,
},
["Guarda-pernas do Eviscerador"] = {
60711,
},
["Botinas do Eviscerador"] = {
60712,
},
["Potente de Poder Mágico"] = {
60714,
},
["Cimeira Debruada"] = {
60715,
},
["Espaldares Debruados"] = {
60716,
},
["Couraça Debruada"] = {
60718,
},
["Braçadeiras Debruadas"] = {
60720,
},
["Mitenes Debruadas"] = {
60721,
},
["Cinto Debruado"] = {
60723,
},
["Perneiras Debruadas"] = {
60725,
},
["Botas Debruadas"] = {
60727,
},
["Elmo Velosseta"] = {
60728,
},
["Guarda-ombros Velosseta"] = {
60729,
},
["Cota Velosseta"] = {
60730,
},
["Braçadeiras Velosseta"] = {
60731,
},
["Manoplas Velosseta"] = {
60732,
},
["Cinto Velosseta"] = {
60734,
},
["Perneiras Velosseta"] = {
60735,
},
["Botas Velosseta"] = {
60737,
},
["Coroa de Borrascouro"] = {
60743,
},
["Omoplatas de Borrascouro"] = {
60746,
},
["Cota de Borrascouro"] = {
60747,
},
["Munhequeiras de Borrascouro"] = {
60748,
},
["Guantes de Borrascouro"] = {
60749,
},
["Cinto de Borrascouro"] = {
60750,
},
["Guarda-pernas de Borrascouro"] = {
60751,
},
["Pisoteadores de Borrascouro"] = {
60752,
},
["Guarda-pernas Grandestrago"] = {
60754,
},
["Braçadeiras Grandestrago"] = {
60755,
},
["Peitoral do Elemental Vingativo"] = {
60756,
},
["Botinas do Elemental Vingativo"] = {
60757,
},
["Espaldares Tecidos pelos Trolls"] = {
60758,
},
["Cinturão Tecido pelos Trolls"] = {
60759,
},
["Guarda-pernas da Terra Fecunda"] = {
60760,
},
["Botas da Terra Fecunda"] = {
60761,
},
["Superior de Poder Mágico"] = {
60767,
},
["Criar Restos Mortais de Alumeth"] = {
60820,
60822,
60823,
60824,
},
["Restos Mortais de Alumeth"] = {
60831,
},
["Gorila de Brinquedo"] = {
60832,
},
["Carrinho de Cobre Confiável"] = {
60838,
},
["Abrasar"] = {
219594,
},
["Tapete Voador"] = {
61451,
},
["Tapete Voador Magnífico"] = {
61309,
},
["Sinalizador Brilhante"] = {
60983,
},
["Medalhão do Heroísmo"] = {
60986,
},
["Colete Polar"] = {
60996,
},
["Corda Polar"] = {
60997,
},
["Botas Polares"] = {
60998,
},
["Couraça de Escama Gelada"] = {
60999,
},
["Cinto de Escama Gelada"] = {
61000,
},
["Botas de Escama Gelada"] = {
61002,
},
["Botinas da Perdição Gélida"] = {
413510,
},
["Carrinho de Cobre Ligeirinho"] = {
61021,
},
["Carrinho de Cobre Pesado"] = {
61022,
},
["Trenzinho de Brinquedo"] = {
61031,
},
["Peça de Queijo Azedo de Dalaran Curado"] = {
61033,
},
["Peça de Queijo Furado de Dalaran"] = {
61035,
},
["Pão de Dalaran Fresco"] = {
61038,
},
["Garrafa de Tinto de Dalaran"] = {
61045,
},
["Garrafa de Branco de Dalaran"] = {
61047,
},
["Garrafa de Tinto de Dalaran Envelhecido"] = {
61050,
},
["Barril de Branco de Dalaran"] = {
61052,
},
["Barril de Tinto de Dalaran"] = {
61053,
},
["Barril de Tinto de Dalaran Envelhecido"] = {
61057,
},
["Garrafa de Tinto de Dalaran Maduro"] = {
61063,
},
["Barril de Tinto de Dalaran Maduro"] = {
61067,
},
["Capuz de Sectário"] = {
61131,
},
["Extinguir Fogo"] = {
78369,
119443,
},
["Grifo Nevado Encouraçado"] = {
61229,
},
["Mantícora Azul Encouraçada"] = {
61230,
},
["Poção de Cura Intravenosa"] = {
61247,
},
["Dano de Mutilar"] = {
61252,
},
["Redução de Recarga da Armadilha"] = {
61255,
},
["Missão Cumprida"] = {
185907,
186143,
186169,
187300,
187316,
187317,
188386,
188490,
188753,
191660,
191692,
191693,
191694,
192238,
192693,
192697,
192698,
192700,
192704,
192707,
192712,
198172,
200877,
201170,
202733,
203855,
204553,
},
["Vassoura Emprestada"] = {
61289,
},
["Protodraco Verde"] = {
61294,
},
["Menção Honrosa do Kirin Tor"] = {
61306,
},
["Menção Honrosa do Repouso das Serpes"] = {
61308,
},
["Menção Honrosa da Cruzada Argêntea"] = {
61311,
},
["Menção Honrosa da Lâmina de Ébano"] = {
61312,
420223,
},
["Bebida dos Feralma"] = {
61340,
},
["Bicantinho"] = {
61348,
},
["Bicantinho Branco"] = {
61349,
},
["Protinho"] = {
61350,
},
["Najinha"] = {
61351,
},
["Pengu"] = {
61357,
},
["Cascata de Pétalas de Ébano"] = {
61415,
},
["Fundição"] = {
312692,
332413,
},
["Mamute Túndrico do Viajante"] = {
61425,
61447,
},
["Espírito Infinito"] = {
61426,
},
["Velocidade Infinita"] = {
61427,
},
["Poder Infinito"] = {
61428,
1250552,
1250717,
1250750,
1250751,
1250753,
1250757,
1250760,
1257586,
},
["Familiar do Kirin Tor"] = {
61472,
},
["Grande Mamute de Guerra Preto"] = {
61465,
61467,
},
["Mira Refratora Milimetricamente Medida"] = {
61468,
},
["Resistência ao Gelo Aumentada 20"] = {
61477,
},
["Estandarte da Aliança"] = {
77935,
133808,
},
["Estandarte da Horda"] = {
77951,
133801,
},
["Brilho Cálido"] = {
61617,
},
["Tentáculos"] = {
61618,
},
["Coração Sangrento"] = {
61620,
},
["Aspecto do Camaleão"] = {
61648,
},
["Galho em Flor"] = {
61717,
},
["Coelho da Primavera"] = {
61725,
},
["Coelhinho de Jardinova"] = {
227113,
},
["Criar Estilhaço Onírico"] = {
61755,
},
["Peru Gorducho"] = {
61773,
},
["Garras Ceifadoras"] = {
61778,
},
["Penas de Peru"] = {
61781,
},
["Corrida do Ovo!"] = {
61810,
},
["Coelho!"] = {
61815,
},
["Manabonkado!"] = {
61819,
},
["Ovo Colorido Brilhante"] = {
61820,
1216789,
},
["Urso Bebê da Blizzard"] = {
61855,
},
["Coleira do Ajudante de Fita Vermelha"] = {
61856,
},
["Atirar com Rifle de Ar"] = {
67533,
},
["[PH] Squirt Gun"] = {
61868,
},
["Poder Subjugador"] = {
266180,
},
["Marisco de Casca Mole"] = {
61898,
},
["Vestido Elegante"] = {
61980,
},
["Corcinho"] = {
61991,
},
["Falcodrago Azul"] = {
61996,
},
["Falcodrago Vermelho"] = {
61997,
},
["Chamador de Perus"] = {
62012,
},
["Frio Penetrante"] = {
334678,
},
["Bonequinha de Trapos Verde"] = {
62040,
},
["Torta de Abóbora"] = {
62044,
66036,
},
["Peru Assado Lentamente"] = {
62045,
66037,
},
["Criar Peru Inteiro"] = {
62047,
},
["Falcolapso Illidari"] = {
62048,
},
["Chutney de Mirtilo"] = {
62049,
66035,
},
["Farofa de Pão de Especiarias"] = {
62050,
66038,
},
["Batata Doce Caramelizada"] = {
62051,
66034,
},
["Montaria de Festa"] = {
62061,
},
["Montaria da CervaFest"] = {
62062,
},
["Evocar Mula Fiel"] = {
62067,
},
["Mula de Carga"] = {
62076,
},
["Braçadeiras de Ciclone Frenético"] = {
62081,
},
["Logro do Infiltrador"] = {
62088,
},
["Criar Fardo de Ervas Abençoadas"] = {
62090,
},
["Ramalhete Abençoado"] = {
62092,
},
["Zarabatana de To'kini"] = {
62105,
},
["Fluxo de Conhecimento"] = {
62114,
},
["Força dos Titãs"] = {
62115,
},
["Cinturão Estelar"] = {
62134,
},
["Destrancando Jaula de Animal"] = {
62143,
},
["Botas Rasgavento"] = {
62176,
},
["Perneiras Rasgavento"] = {
62177,
},
["Blindagem de Titânio"] = {
62201,
62202,
},
["Espada Titã"] = {
62257,
},
["Centelha de Raelorasz"] = {
62272,
},
["Worg Tartare"] = {
62350,
},
["Perseguido"] = {
1305858,
1306258,
1306275,
},
["Quebradiço"] = {
436578,
436582,
},
["Inscrição Maior do Gladiador"] = {
62384,
},
["Óleo Etéreo"] = {
62408,
},
["Ventilar as Chamas"] = {
102522,
},
["Absorver Fogo"] = {
62430,
},
["Armadura de Perna Terrena"] = {
62447,
},
["Poder Rúnico de Correntes de Gelo"] = {
62459,
},
["Monte de Neve"] = {
398721,
398735,
398737,
398739,
433364,
433373,
433374,
433375,
},
["Lançar Granada"] = {
181987,
255011,
255248,
},
["Broto de Teldrassil"] = {
62491,
},
["Garrafa de Fogo Indômito"] = {
62506,
},
["Ursinho de Dun Morogh"] = {
62508,
},
["Morceguinho de Tirisfal"] = {
62510,
},
["Escorpião de Durotar"] = {
62513,
},
["Relojobô de Alarme"] = {
62514,
},
["Cordeiro de Elwynn"] = {
62516,
},
["Presença de Eluna"] = {
62517,
},
["Moalita de Mulgore"] = {
62542,
},
["Beiratisco"] = {
62561,
},
["Açoitadeirazinha do Vale Ammen"] = {
62562,
},
["Vassoura Encantada"] = {
62564,
},
["Protetor Labial Xô-verruga"] = {
62574,
},
["Fúria da Natureza"] = {
65455,
248083,
354161,
364931,
423862,
},
["Lança Dríade"] = {
62599,
},
["Incendiar Suprimentos Lança Partida"] = {
62624,
},
["Apresentar Oferenda"] = {
62629,
},
["Agrilhoar"] = {
88797,
},
["Açoite de Raio"] = {
78460,
},
["Casca Endurecida"] = {
129787,
},
["Mecanopiu"] = {
62674,
},
["Estandarte de Ventobravo"] = {
62736,
},
["Estandarte de Altaforja"] = {
62737,
},
["Estandarte de Sen'jin"] = {
62738,
},
["Estandarte de Darnassus"] = {
62739,
},
["Estandarte da Exodar"] = {
62740,
},
["Estandarte de Gnomeregan"] = {
62741,
},
["Estandarte de Orgrimmar"] = {
62742,
},
["Estandarte da Cidade Baixa"] = {
62743,
},
["Estandarte de Luaprata"] = {
62744,
},
["Estandarte do Penhasco do Trovão"] = {
62745,
},
["Quebrar Maldição de Gelo"] = {
62767,
},
["Evocar Espírito de Gorat"] = {
62772,
},
["Evocar Corcel do Torneio"] = {
62774,
},
["Arremessar Zagaia"] = {
311792,
},
["Evocar Carneiro do Torneio"] = {
62779,
},
["Evocar Mecanostruz do Torneio"] = {
62780,
},
["Evocar Elekk do Torneio"] = {
62781,
},
["Evocar Sabre-da-noite do Torneio"] = {
62782,
},
["Evocar Lobo do Torneio"] = {
62783,
},
["Evocar Raptor do Torneio"] = {
62784,
},
["Evocar Kodo do Torneio"] = {
62785,
},
["Evocar Falcostruz do Torneio"] = {
62786,
},
["Evocar Cavalo de Guerra do Torneio"] = {
62787,
},
["Luz Estelar"] = {
1238333,
},
["Formação de Val'anyr, o Martelo dos Reis Antigos"] = {
62812,
},
["Manto de Cenarius"] = {
62817,
},
["Destrancando Jaula do Torturador"] = {
62820,
},
["Lança Equipada"] = {
62853,
},
["Tigre de Balanço"] = {
62857,
107926,
135007,
135008,
135009,
},
["Rebenta-trem de Corda"] = {
62949,
},
["EM GUARDA!"] = {
62972,
},
["Ataque com Espada de Espuma"] = {
62973,
},
["Concocção não Banhada"] = {
62981,
},
["Cavalete para Espada de Espuma"] = {
62985,
},
["Cortar Árvore"] = {
62990,
64605,
},
["Investigar Túmulo"] = {
63070,
},
["Incapacitar Maloric"] = {
63124,
},
["Usar Bridão Encantado"] = {
63163,
},
["Proficiência em Alfaiataria"] = {
63166,
},
["Cinto dos Titãs"] = {
63187,
},
["Botas de Placa do Senhor da Batalha"] = {
63188,
},
["Cinturão de Placa da Integridade"] = {
63189,
},
["Botinas do Destino"] = {
63190,
},
["Cinturão de Placa Indestrutível"] = {
63191,
},
["Causamortis Farpadas"] = {
63192,
},
["Cinto dos Dragões"] = {
63194,
},
["Botas de Escama Viva"] = {
63195,
},
["Cinto Azul do Caos"] = {
63196,
},
["Botas Aterradas"] = {
63197,
},
["Cinto Aquecido pela Morte"] = {
63198,
},
["Pisantes do Silêncio"] = {
63199,
},
["Cinto da Vida Ártica"] = {
63200,
},
["Botas da Resistência Invernal"] = {
63201,
},
["Faixa do Poder Ancestral"] = {
63203,
},
["Sapatilhas do Lançafeitiços"] = {
63204,
},
["Cordão do Alvorecer Branco"] = {
63205,
},
["Sapatilhas do Salvador"] = {
63206,
},
["Corcel de Ventobravo"] = {
63232,
},
["Evocar Corcel Fiel de Ventobravo"] = {
63234,
},
["Glória do Justador"] = {
63251,
},
["Sujus, o Gladiador"] = {
63318,
},
["Cinzel Goblínico"] = {
63381,
},
["Escuridão Profunda"] = {
443760,
},
["Sifonar Fogo Vil"] = {
63565,
},
["Galho do Nodoso"] = {
63578,
},
["Camiseta Roxa Épica de Linhão"] = {
63604,
},
["Raptor Lançanegra"] = {
63635,
},
["Carneiro de Altaforja"] = {
63636,
},
["Sabre-da-noite Darnassiano"] = {
63637,
},
["Mecanostruz de Gnomeregan"] = {
63638,
},
["Elekk da Exodar"] = {
63639,
},
["Lobo de Orgrimmar"] = {
63640,
},
["Kodo do Penhasco do Trovão"] = {
63641,
},
["Falcostruz de Luaprata"] = {
63642,
},
["Cavalo de Guerra dos Renegados"] = {
63643,
},
["Evocar Corcel do Torneio Argênteo"] = {
63663,
},
["Evocar Corcel da Morte do Torneio"] = {
63664,
},
["Combinando Espíritos Imaculados"] = {
63682,
},
["Juntando o Coração da Floresta"] = {
63697,
},
["Fetiche de Sen'jin"] = {
63712,
},
["Precisão Inferior"] = {
63729,
},
["Inferior de Precisão"] = {
63746,
},
["Bonito"] = {
63751,
},
["Cabeça de Mimiron"] = {
63796,
},
["Jogar Sangue"] = {
63797,
},
["Colocar Armadilha para Murloc Babadentes"] = {
63828,
},
["Jogar Pó Sinalizador"] = {
63829,
},
["Menção Honrosa de Darnassus"] = {
63832,
},
["Menção Honrosa da Exodar"] = {
63833,
},
["Menção Honrosa de Gnomeregan"] = {
63834,
},
["Menção Honrosa de Altaforja"] = {
63835,
},
["Menção Honrosa de Ventobravo"] = {
63836,
},
["Menção Honrosa de Orgrimmar"] = {
63837,
},
["Menção Honrosa de Sen'Jin"] = {
63838,
},
["Menção Honrosa de Luaprata"] = {
63839,
},
["Menção Honrosa do Penhasco do Trovão"] = {
63840,
},
["Menção Honrosa da Cidade Baixa"] = {
63841,
},
["Hipogrifo Argênteo"] = {
63844,
},
["Disfarce"] = {
63899,
397488,
},
["Bolsa Esmeralda"] = {
63924,
},
["Banimento Rubro"] = {
63943,
},
["Protodraco Férreo"] = {
63956,
},
["Protodraco Enferrujado"] = {
63963,
},
["Missão Fase 1"] = {
64000,
},
["Lua Nova"] = {
64046,
64047,
64048,
64049,
64052,
214842,
419393,
},
["Rituais da Lua Nova"] = {
64051,
},
["Jogar Minério Amaldiçoado"] = {
64074,
},
["Nas Entranhas do Deus Antigo"] = {
64184,
},
["Marisco Gigante de Aguanegra"] = {
64202,
},
["Fase 2 da Missão"] = {
64504,
},
["Chamar Arvoroso Murcho"] = {
64306,
},
["Livro da Proficiência em Glifos"] = {
64323,
},
["Esforços Combinados"] = {
64347,
},
["Robô Construtor XS-001"] = {
64351,
},
["Peixe-espectro Fantasma"] = {
64366,
},
["Minhoca Luminosa"] = {
64401,
},
["Val'anyr, o Martelo dos Reis Antigos – Efeito de equipar"] = {
64415,
},
["Núcleo Magnético"] = {
64444,
},
["Proteção de Lâmina"] = {
64441,
},
["Discos Platinados de Batalha"] = {
64524,
},
["Discos Platinados de Feitiçaria"] = {
64525,
},
["Discos Platinados de Velocidade"] = {
64527,
},
["Arremessar Balde d'Água"] = {
64558,
113949,
},
["Cavalo de Guerra Descarnado Azul"] = {
64656,
},
["Kodo Branco"] = {
64657,
},
["Ravassauro Pelenoso"] = {
64659,
},
["Mantícora Emprestada"] = {
64762,
},
["Balança do Destino"] = {
64707,
},
["Chama Viva"] = {
64712,
},
["Chamas dos Céus"] = {
64714,
},
["Tartaruga Marinha"] = {
64731,
},
["Prova da Fé"] = {
64738,
},
["Apelo de Pandora"] = {
64742,
},
["Coração de Ferro"] = {
64763,
},
["O Coração do General"] = {
64764,
},
["Cauda do Cometa"] = {
64786,
},
["Sangue do Deus Antigo"] = {
64792,
},
["Pedra da Ira"] = {
64800,
},
["Serpe Gélida do Gladiador Mortal"] = {
64927,
},
["Cavalo Descarnado Preto"] = {
64977,
},
["Evocar Tentáculo Derrotado Aleatório"] = {
64981,
282131,
},
["Inspiração Meteórica"] = {
64999,
},
["Trança de Cabelo de Orc"] = {
65001,
},
["Lembrança de Sif"] = {
65002,
},
["Prontidão dos Elementos"] = {
65005,
},
["Olho da Grande Mãe"] = {
65007,
},
["Custo de Feitiço Reduzido"] = {
65010,
91171,
},
["Pedra da Fornalha"] = {
65011,
},
["Selo Real do Rei Llane"] = {
65012,
},
["Infusão de Pirita"] = {
65013,
},
["Pedra Rúnica de Mjolnir"] = {
65020,
},
["[DND] Tournament Brew Aura"] = {
65041,
},
["Murchão"] = {
65046,
},
["Capturando"] = {
332571,
1231088,
1280652,
},
["Evocar Filhote de Pelenoso"] = {
65183,
},
["Proteção da Costa Negra"] = {
65188,
},
["Criar Óleo de Brumaçoite"] = {
65196,
},
["Alimentar Filhote de Pelenoso"] = {
65200,
65258,
65265,
},
["Destruição do Artefato"] = {
65207,
},
["Extinguir Chamas"] = {
74359,
103160,
},
["Muito Bem Alimentado"] = {
65247,
},
["Mistura da Raiva Infinita"] = {
65252,
},
["Mistura da Serpe Gélida"] = {
65253,
},
["Mistura de Puro Mojo"] = {
65254,
},
["Mistura de Sangue Pétreo"] = {
65255,
},
["Construir"] = {
65273,
190713,
191189,
191190,
191191,
},
["Enviar Ping para Artefato"] = {
65300,
},
["Chamar Órfão Oráculo"] = {
65352,
},
["Chamar Órfão Guaxinante"] = {
65353,
},
["Gato Tricolor"] = {
65358,
},
["Evocar Totem Reconfortante Energizado"] = {
65361,
},
["Oraculinho Curioso"] = {
65381,
},
["Guaxinantinho Curioso"] = {
65382,
},
["Flores dos Mortos"] = {
65393,
},
["À espreita"] = {
65426,
},
["Lançar Explosivos do Pulga"] = {
65433,
},
["Reconstruir Artefato"] = {
65435,
},
["Serpe Gélida do Gladiador Furioso"] = {
65439,
},
["Usando o Controlador de MiniZep"] = {
65451,
},
["Pão dos Mortos"] = {
65454,
},
["Vela de Espírito"] = {
65460,
},
["Lançar Explosivo"] = {
117631,
},
["Purificação da Lágrima de Eluna"] = {
65514,
},
["Evocar Caçadora Sentinela"] = {
65517,
},
["Fingindo de Morto"] = {
65535,
1222737,
},
["Rede de Grol'dom"] = {
65580,
},
["Evocar Crinavalha Manietado"] = {
65595,
},
["Óculos da Visão Cervejárica"] = {
65607,
},
["Bastão de Dartol"] = {
65622,
65752,
},
["Ensolarado"] = {
333570,
},
["Grande Elekk Vermelho"] = {
65637,
},
["Sabre-da-lua Veloz"] = {
65638,
},
["Falcostruz Vermelho Veloz"] = {
65639,
},
["Corcel Cinza Veloz"] = {
65640,
},
["Grande Kodo Dourado"] = {
65641,
},
["Turbostruz"] = {
65642,
},
["Carneiro Violeta Veloz"] = {
65643,
},
["Raptor Roxo Veloz"] = {
65644,
},
["Cavalo de Guerra Descarnado Branco"] = {
65645,
},
["Lobo Grená Veloz"] = {
65646,
},
["Combustível Bélico Azul"] = {
65673,
},
["Guerrobô"] = {
65682,
},
["Combustível Bélico Vermelho"] = {
65683,
},
["Essência da Luz"] = {
220356,
},
["A resistência final: Missão Cumprida"] = {
65731,
},
["Raio de Detecção Élfica do Aziago"] = {
65739,
},
["Posicionar Estandarte dos Dente Sangrento"] = {
65740,
},
["Caminho de Cenarius"] = {
65745,
},
["Evocar Guia de Tonga"] = {
65751,
},
["Chiclete Cor-de-rosa"] = {
65780,
},
["Piñata de Ogro"] = {
65783,
},
["A Caminho"] = {
267879,
},
["Luz Desatada"] = {
177264,
334447,
},
["Fixar Estandarte da Horda"] = {
248105,
},
["Plantar Cultura de Fungos"] = {
65849,
},
["Luz da Lua"] = {
299283,
},
["Galo Mágico"] = {
65917,
},
["Toque da Luz"] = {
125561,
},
["Evocar Canissangue de Guilnéas"] = {
65953,
},
["Experiência"] = {
180419,
225517,
255249,
347495,
347496,
347497,
347498,
347499,
357445,
357447,
357448,
362986,
},
["Grunhinho"] = {
66030,
},
["Lúpulo Fresco dos Anões"] = {
66050,
},
["Lúpulo Fresco dos Goblins"] = {
66051,
},
["Lúpulo Fresco de CervaFest"] = {
66052,
},
["Hipogrifo do Pacto de Prata"] = {
66087,
},
["Falcodrago de Fendessol"] = {
66088,
},
["Corcel Quel'dorei"] = {
66090,
},
["Falcostruz de Fendessol"] = {
66091,
},
["Morelita Cintilante"] = {
66096,
},
["Plantar Mina Limpet"] = {
66165,
},
["Marionete Macabra"] = {
66175,
},
["Soar Trompa Sinalizadora Pirata"] = {
66204,
},
["Insígnia do Lobo do Gelo"] = {
66214,
},
["Teleporte: Campos do Torneio Argênteo"] = {
66238,
},
["Estandarte do Cruzado Argênteo"] = {
66241,
},
["Portal Etéreo"] = {
75136,
},
["Posicionar Bomba de Cequatrum"] = {
66268,
},
["Plepalando Almadilha pla Laptor"] = {
66280,
},
["Fantasia de Peregrino"] = {
66303,
},
["Chapéu do Peregrino"] = {
66304,
},
["Olho-de-zul Régio"] = {
66338,
},
["Ler Ritos Finais"] = {
66390,
},
["Dando um rolé com os mano: Evocar Carango"] = {
66393,
},
["Olho-de-zul Estável"] = {
66428,
},
["Olho-de-zul Ligeiro"] = {
66429,
},
["Olho-de-zul Serrilhado"] = {
66431,
},
["Medolita Eterna"] = {
66432,
},
["Olho-de-zul Vigoroso"] = {
66434,
},
["Olho-de-zul Fumê"] = {
66435,
},
["Olho-de-zul Relampejante"] = {
66439,
},
["Olho-de-zul Radiante"] = {
66441,
},
["Olho-de-zul Energizado"] = {
66442,
},
["Olho-de-zul Estilhaçado"] = {
66443,
},
["Olho-de-zul Turvo"] = {
66445,
},
["Rubi Cardinal Brilhante"] = {
66446,
},
["Rubi Cardinal Vistoso"] = {
66447,
},
["Rubi Cardinal Delicado"] = {
66448,
},
["Rubi Cardinal Exato"] = {
66450,
},
["Âmbar-do-rei Sutil"] = {
66452,
},
["Rubi Cardinal Dardejante"] = {
66453,
},
["Lançar Rede"] = {
66474,
298559,
343565,
385850,
},
["Banquete Abundante"] = {
66476,
66486,
},
["Banquete"] = {
290464,
},
["Zircônio Majestoso Maciço"] = {
66497,
},
["Zircônio Majestoso Rutilante"] = {
66498,
},
["Zircônio Majestoso Tempestuoso"] = {
66499,
},
["Zircônio Majestoso Rígido"] = {
66501,
},
["Âmbar-do-rei Liso"] = {
66502,
},
["Âmbar-do-rei Místico"] = {
66505,
},
["Âmbar-do-rei Veloz"] = {
66506,
},
["Batucar Tambor"] = {
66512,
},
["Tigre de Jade"] = {
66520,
},
["Abrir Jaula Preta"] = {
66531,
},
["Foguete Incendiário"] = {
246445,
273728,
},
["Pesadelo Lúcido"] = {
247402,
},
["Medolita Soberana"] = {
66554,
},
["Medolita Purificada"] = {
66556,
},
["Medolita Cambiante"] = {
66557,
},
["Medolita do Defensor"] = {
66560,
},
["Medolita do Guardião"] = {
66561,
},
["Medolita Misteriosa"] = {
66562,
},
["Ametrina Inscrita"] = {
66567,
},
["Ametrina Mortal"] = {
66568,
},
["Ametrina Potente"] = {
66569,
},
["Medolita Velada"] = {
66570,
},
["Ametrina Obstinada"] = {
66571,
},
["Medolita Cinzelada"] = {
66572,
},
["Medolita Irisada"] = {
66573,
},
["Ametrina Temerária"] = {
66574,
},
["Medolita Precisa"] = {
66576,
},
["Ametrina do Campeão"] = {
66579,
},
["Ametrina Impávida"] = {
66581,
},
["Ametrina Resplandecente"] = {
66582,
},
["Ametrina Tenaz"] = {
66583,
},
["Ametrina Hábil"] = {
66584,
},
["Ametrina Luzidia"] = {
66585,
},
["Ametrina Resoluta"] = {
66586,
},
["Evocar o Chamabruma"] = {
66621,
},
["Trompa de Guerra Kvaldir"] = {
66642,
},
["Exibir Estandarte Capturado"] = {
66661,
},
["Posicionar Bomba de Cequatrum Enorme"] = {
66674,
},
["Bênção da Paz"] = {
66719,
},
["Fúria Ardente"] = {
112793,
},
["Jogar Isca na Água"] = {
66741,
},
["Cavalo de Guerra Descarnado Ocre"] = {
66846,
},
["Sabre-da-aurora Listrado"] = {
66847,
},
["Resplendor"] = {
455393,
},
["Corcel Argênteo"] = {
66906,
},
["Cavalo de Guerra Argênteo"] = {
67466,
},
["Borbulhante"] = {
301975,
},
["Conceder Pônei Argênteo"] = {
67056,
},
["Veste Real Mortaluna"] = {
67064,
67144,
},
["Braçadeiras Reais Mortaluna"] = {
67065,
67147,
},
["Veste de Merlin"] = {
67066,
67146,
},
["Braçadeiras Adornadas do Teurgo"] = {
67079,
67145,
},
["Peitoral Nerubiano Enfeitiçado"] = {
67080,
67136,
},
["Braçadeiras de Quitina Preta"] = {
67081,
67137,
},
["Peitoral de Escama de Dragão do Cruzado"] = {
67082,
67138,
},
["Braçadeiras de Escama de Dragão do Cruzado"] = {
67083,
67143,
},
["Vestes do Eclipse Lunar"] = {
67084,
67140,
},
["Guarda-braços Umbraluna"] = {
67085,
67141,
},
["Carapaça da Ruína do Cavaleiro"] = {
67086,
67142,
},
["Braçadeiras da Morte Rápida"] = {
67087,
67139,
},
["Peitoral do Cavaleiro Branco"] = {
67091,
67130,
},
["Quebra-lâminas de Saronita"] = {
67092,
67131,
},
["Couraça de Titânio"] = {
67093,
67132,
},
["Guarda-punhos Espiculados de Titânio"] = {
67094,
67133,
},
["Peitoral Forjado em Sol"] = {
67095,
67134,
},
["Braçadeiras Forjadas em Sol"] = {
67096,
67135,
},
["Soldador de Raios Goblínico"] = {
67324,
},
["Serpe Gélida do Gladiador Implacável"] = {
67336,
},
["Recarnificação"] = {
67362,
},
["Espremer Melões"] = {
67402,
},
["Evocar Vórtice Tênue"] = {
67410,
},
["Dartinho"] = {
67413,
},
["Raptinho Anormal"] = {
67414,
},
["Raptinho de Gundrak"] = {
67415,
},
["Raptinho Saltitante"] = {
67416,
},
["Raptinho Obsidiano"] = {
67417,
},
["Ravassaurinho"] = {
67418,
},
["Raptinho Rasgaqueixo"] = {
67419,
},
["Raptinho Razzashi"] = {
67420,
},
["Boné Engenhoso para Enganar Patetas de Roberto"] = {
67435,
},
["Evocar Vórtice Furioso"] = {
67501,
},
["Pantera de Ônix"] = {
67527,
},
["Restaurar Munição"] = {
67538,
},
["Chapéu de Mestre-cuca"] = {
67556,
},
["Evocar Topógrafa Goblina"] = {
67569,
},
["Berloque de Tanque do Coliseu 5"] = {
67653,
},
["Berloque de Curador do Coliseu 5"] = {
67667,
},
["Poder Elusivo"] = {
71579,
},
["Berloque de Lançador do Coliseu 5"] = {
67670,
},
["Berloque de Corpo a Corpo do Coliseu 5"] = {
67672,
},
["Bombas Catapumba"] = {
67682,
},
["Celeridade"] = {
67683,
91173,
166354,
340087,
},
["Hospitalidade"] = {
67684,
},
["Táticas de Defesa"] = {
67694,
},
["Item - Berloque de Curador Normal 25 Coliseu"] = {
67698,
},
["Item - Berloque Corpo a Corpo Normal 25 Coliseu"] = {
67702,
},
["Item - Berloque de Lançador Normal 25 Coliseu"] = {
67712,
},
["Poder Ascendente"] = {
67726,
67740,
},
["Endurecer Armadura"] = {
67728,
67742,
153674,
},
["Oferecer Sacrifício"] = {
67733,
},
["Poder Volátil"] = {
67736,
67744,
},
["Fúria Crescente"] = {
67738,
67747,
},
["Item - Berloque de Curador Heroico 25 Coliseu"] = {
67752,
},
["Item - Berloque de Lançador Heroico 25 Coliseu"] = {
67758,
},
["Item - Berloque Corpo a Corpo Heroico 25 Coliseu"] = {
67771,
},
["Ritual de Guerra de Eluna"] = {
67785,
},
["Evocar Mastim Guilneano"] = {
67807,
},
["Jarbas"] = {
67826,
68067,
157066,
},
["Buraco de Minhoca"] = {
67833,
163830,
},
["Colocar Ovo de Rapineiro"] = {
94215,
},
["Bananas de Nitro-potássio"] = {
67917,
},
["Evocar Carga Arcana"] = {
67922,
},
["Mirar Barragem de Morteiro"] = {
67923,
},
["Lançar Sacerdote do Ar"] = {
68007,
},
["Lobo Veloz da Horda"] = {
68056,
},
["Corcel Veloz da Aliança"] = {
68057,
},
["Disfarce de Naga"] = {
68167,
},
["Raio e Trovão"] = {
68163,
},
["Aura do Tridente Sibilâmina"] = {
68171,
},
["Aura do Cajado Sibilâmina"] = {
68181,
},
["Cavalo de Guerra Branco do Cruzado"] = {
68187,
},
["Cavalo de Guerra Preto do Cruzado"] = {
68188,
},
["Criar Tabuleta de Neptulon"] = {
68201,
},
["Bate-ervas"] = {
68211,
},
["Lágrima do Pesadelo"] = {
68253,
},
["CCJ Altamira"] = {
68280,
},
["Infestação de Sanguessugas"] = {
68290,
},
["Evocar Concocção para Kodos"] = {
68304,
},
["Lentes Infravermelhas de Calor"] = {
69303,
77396,
78049,
},
["Carregar Cequatrum Enorme"] = {
68377,
},
["Esponjoso!"] = {
68413,
},
["Papel de Embrulho – Feitiço de Teste"] = {
68417,
},
["Embrulho vazio - Feitiço de Teste"] = {
68418,
},
["Evocar Lorde da Água Escaldante"] = {
68422,
},
["Esquiva Ébria"] = {
68443,
101293,
127967,
},
["Espírito da Tempestade"] = {
363668,
364473,
},
["Destruir Relíquias Profanadas"] = {
68490,
},
["Dominar Demônio"] = {
68524,
213463,
},
["Imune a Perfume"] = {
68529,
},
["Imune a Colônia"] = {
68530,
},
["Chapéu de Teurgo Encardido"] = {
68531,
},
["Mochila-foguete"] = {
68645,
73077,
77814,
},
["Chamar Mastins de Ataque"] = {
68682,
},
["Pipa Morsana"] = {
68767,
},
["Pequeno Garanhão Branco"] = {
68768,
},
["Pequeno Raptor Marfim"] = {
68769,
},
["Evocar Golpeforte Recuperado"] = {
68787,
},
["Tigrinho Espectral"] = {
68810,
},
["Almas Ululantes"] = {
242609,
},
["Evocar Elfo Noturno Moicano"] = {
68887,
},
["Dragonetinho Onyxiano"] = {
69002,
},
["Barragem Explosiva"] = {
432333,
433361,
},
["Disfarce de Embaixadora"] = {
69054,
},
["Cemitério de Espigões Ósseos"] = {
273088,
},
["Arremessar Barril"] = {
69094,
},
["Lente de Congelamento Criomático 16"] = {
69230,
},
["Destrancando Jaula do Crepúsculo"] = {
69217,
},
["Sinalizador do G.O.P.E."] = {
69310,
},
["Montando"] = {
359607,
359716,
471342,
1213755,
1213756,
1272083,
},
["Evocar Espírito de Águia"] = {
69340,
},
["Barco do Amor"] = {
227150,
},
["Evocar Espírito de Lobo"] = {
69390,
},
["Draco Onyxiano"] = {
69395,
},
["Evocar Golpeforte Reforçado"] = {
69419,
},
["Coração de Arkkoroc"] = {
69437,
},
["Jato de Perfume"] = {
69445,
},
["Cãozinho-magma"] = {
69452,
},
["Confortar Espírito da Terra"] = {
69453,
},
["Amostra de Chocolate"] = {
69489,
},
["Colecionador de Patuás"] = {
69510,
},
["Criar Pulseira de Patuás Adoráveis"] = {
69531,
},
["Grifinho"] = {
69535,
},
["Manticorinha"] = {
69536,
},
["Tigre Zipao"] = {
69539,
},
["Monge Pandaren"] = {
69541,
},
["Jato de Colônia"] = {
69563,
},
["Jogar Água"] = {
401112,
},
["Evocar Sacerdote Voador"] = {
69624,
},
["Tomar Terrenos de Frente para a Praia"] = {
69648,
},
["Kel'thuzinho"] = {
69677,
},
["GAF"] = {
69743,
},
["Gerador de Área de Furtividade"] = {
69744,
},
["Menção Honrosa dos Filhos de Hodir"] = {
69757,
},
["Criar Fogos de Artifício Roxos Perpétuos"] = {
69773,
},
["Criar Ídolo de Ogro Entalhado"] = {
69777,
},
["Reforjar Quel'Delar"] = {
69838,
},
["Curar Montanhista Ferido"] = {
69855,
},
["Roubo do Estandarte de Koroth"] = {
69858,
},
["Jogar Artefato Inestimável"] = {
434661,
},
["Temperar Quel'Delar"] = {
69922,
},
["Evocar Pedrisco de Basalto"] = {
69947,
},
["Compulsão Quel'Delar"] = {
70013,
},
["Queimadura"] = {
428661,
},
["Soprar Trompa do Desafio"] = {
70155,
},
["Jato de Vômito"] = {
78830,
},
["Análise de Ar Perfumado"] = {
70192,
},
["Perfume \"VITÓRIA\""] = {
70233,
},
["Perfume \"Encantadora\""] = {
70234,
},
["Perfume \"Para Sempre\""] = {
70235,
},
["Colônia \"Bravata\""] = {
70242,
},
["Colônia \"INCONDICIONAL\""] = {
70243,
},
["Colônia \"Feitiçaria\""] = {
70244,
},
["Manto de Garrafuso"] = {
70287,
},
["Botas Cenarianas Abençoadas"] = {
70555,
},
["Guarda-cérebro"] = {
70313,
},
["Fita do Precioso"] = {
72968,
},
["Sementes Reconfortantes"] = {
70458,
},
["Ritos Funéreos"] = {
70476,
},
["Purificar Quel'Delar"] = {
70477,
70548,
},
["Jaka'Cola"] = {
70478,
201134,
},
["Perneiras da Morte Tecida"] = {
70550,
},
["Botas de Gelo da Morte"] = {
70551,
},
["Perneiras Tecelume"] = {
70552,
},
["Sandálias da Consagração"] = {
70553,
},
["Culotes da Natureza Incontida"] = {
70554,
},
["Perneiras Laminatas"] = {
70556,
},
["Pisantes da Morte Iminente"] = {
70557,
},
["Perneiras Infusas em Raio"] = {
70558,
},
["Botas Almaterrena"] = {
70559,
},
["Guarda-pernas Dracônicos Lascossos"] = {
70560,
},
["Botinas Firmes como Rocha"] = {
70561,
},
["Coxotes Puriaço"] = {
70562,
},
["Protetores da Vida"] = {
70563,
},
["Coxotes da Morte Dolorosa"] = {
70565,
},
["Esmaga-osso Congelado no Inferno"] = {
70566,
},
["Pilares do Poder"] = {
70567,
},
["Botas do Levante Majestoso"] = {
70568,
},
["Coração Doce"] = {
70574,
70575,
70576,
70577,
70578,
70579,
70580,
70581,
},
["Vingador da Luz"] = {
1253867,
1253868,
1253869,
1253870,
},
["Pug Esperto"] = {
70613,
},
["Brandir Tocha"] = {
70631,
424546,
},
["Libertação"] = {
441165,
441166,
},
["Cartão Adorável"] = {
70771,
70774,
70777,
70779,
},
["Talismã de Belysra"] = {
70797,
},
["Desmembramento"] = {
70813,
},
["Apito de Garrassangre"] = {
70874,
},
["Escola de Ajudantes"] = {
70884,
},
["Disparo de Gancho"] = {
70885,
87937,
},
["Corda de Raptor"] = {
70927,
},
["Chifre de Tal'doren"] = {
71061,
},
["Rosa Adorável"] = {
71087,
},
["Necessidade Insaciada"] = {
71168,
},
["Fogos de Artifício Controlados Remotamente"] = {
71170,
},
["Orbe Congelado"] = {
361372,
397646,
397710,
397712,
},
["Parte-corações X-45"] = {
71342,
},
["Capturar Semente de Açoitadeira"] = {
71349,
},
["Bônus de Experiência de Herança +5%"] = {
71354,
},
["Florete dos Patriotas Guilneanos"] = {
71388,
},
["Item - Berloque de Corpo a Corpo Emblema 25 Coroa de Gelo"] = {
71397,
},
["Item - Berloque de Corpo a Corpo Normal 10 Coroa de Gelo"] = {
71402,
},
["Item - Berloque Corpo a Corpo Masmorra Coroa de Gelo"] = {
71404,
},
["Capacitor da Ira"] = {
71406,
71545,
348249,
},
["Rachar Coco"] = {
71421,
},
["+10 Pesca"] = {
71435,
},
["Teleporte: Angra do Butim"] = {
71436,
},
["Item - Berloque de Corpo a Corpo Normal 25 Coroa de Gelo"] = {
71519,
},
["Item - Berloque Corpo a Corpo Heroico 10 Coroa de Gelo"] = {
71540,
},
["Item - Berloque Corpo a Corpo Heroico 25 Coroa de Gelo"] = {
71562,
},
["Precisão Mortal"] = {
71563,
},
["Item - Berloque de Curador Masmorra Coroa de Gelo"] = {
71567,
},
["Urgência"] = {
71568,
},
["Fortitude Aumentada"] = {
71569,
},
["Item - Berloque de Lançador Normal 10 Coroa de Gelo"] = {
71571,
},
["Item - Berloque de Lançador Heroico 10 Coroa de Gelo"] = {
71573,
},
["Item - Berloque de Tanque Normal 10 Coroa de Gelo"] = {
71576,
},
["Item - Berloque Tanque Heroico 10 Coroa de Gelo"] = {
71578,
},
["Coroa de Gelo – Anel de Reputação – Caminho do Lançador"] = {
71581,
},
["Item - Berloque de Curador Emblema 25 Coroa de Gelo"] = {
71585,
},
["Item - Base 1 Berloque de Lançador Heroico 25 Coroa de Gelo"] = {
71602,
71645,
},
["Item - 2 Berloque de Lançador Normal 25 Coroa de Gelo"] = {
71606,
},
["Libertação da Luz"] = {
71607,
71646,
},
["Item - 2 Berloque de Curador Normal 25 Coroa de Gelo"] = {
71611,
},
["Item - 1 Berloque de Tanque Normal 25 Coroa de Gelo"] = {
71634,
},
["Égide de Dalaran"] = {
71635,
71638,
},
["Item - 2 Berloque de Lançador Heroico 25 Coroa de Gelo"] = {
71637,
},
["Item - 1 Berloque Tanque Heroico 25 Coroa de Gelo"] = {
71640,
},
["Item - 2 Berloque de Curador Heroico 25 Coroa de Gelo"] = {
71642,
},
["Mecatubarão X-Plode"] = {
71648,
},
["Coroa de Gelo – Anel de Reputação – Caminho do Corpo a Corpo"] = {
71650,
},
["Coroa de Gelo – Anel de Reputação – Caminho do Tanque"] = {
71653,
},
["Coroa de Gelo – Anel de Reputação – Caminho do Curador"] = {
71655,
},
["Localizador de Fósseis 3000"] = {
71684,
},
["Pescador"] = {
71692,
},
["Escavar Osso de Dinossauro Enorme"] = {
71697,
},
["Crafty Bomb"] = {
71755,
},
["Jogar Carne"] = {
71775,
},
["Serpe Gélida do Gladiador Colérico"] = {
71810,
},
["Item - Efeito Secundário Arma de Longo Alcance Normal 25 Coroa de Gelo"] = {
71835,
},
["Item - Efeito Secundário Arma Longo Alcance Heroico 25 Coroa de Gelo"] = {
71836,
},
["Monturinho Tóxico"] = {
71840,
},
["Item - Efeito Secundário Arma Lançador Normal 25 Coroa de Gelo"] = {
71845,
},
["Item - Efeito Secundário Arma Lançador Heroico 25 Coroa de Gelo"] = {
71846,
},
["Estandarte Cartel Borraquilha"] = {
1218159,
},
["Item - Efeito Secundário Arma Curador Normal 25 Coroa de Gelo"] = {
71865,
},
["Item - Efeito Secundário Arma Curador Heroico 25 Coroa de Gelo"] = {
71868,
},
["Item - Efeito Secundário Arma Tanque Normal 25 Coroa de Gelo"] = {
71871,
},
["Item - Efeito Secundário Arma Tanque Heroico 25 Coroa de Gelo"] = {
71873,
},
["Item - Efeito Secundário Adaga Normal 25 Coroa de Gelo"] = {
71880,
},
["Item - Efeito Secundário Adaga Heroico 25 Coroa de Gelo"] = {
71892,
},
["Oferendas Funéreas"] = {
71898,
},
["Item - Lamento Sombrio Lendário"] = {
71903,
},
["Pônei Inflável Irresistível"] = {
71914,
},
["Visual da Máscara de Gás (Roxo)"] = {
71947,
},
["Raspar Piche Grudento"] = {
71969,
71978,
},
["Emanações Torpes"] = {
71988,
},
["Tormento Gélido"] = {
278541,
},
["Colocar Fetiche Territorial"] = {
72070,
},
["#N/D"] = {
77275,
},
["Invencível"] = {
72286,
},
["Item - Corpo a Corpo Anel Reputação Coroa de Gelo"] = {
72413,
},
["Item - Gatilho de Tanque Anel Reputação Coroa de Gelo"] = {
72415,
},
["Item - Gatilho de Lançador Anel Reputação Coroa de Gelo"] = {
72417,
},
["Item - Gatilho de Curador Anel Reputação Coroa de Gelo"] = {
72419,
},
["Infusão de Vida"] = {
72424,
},
["Jogar Rumolotov"] = {
72520,
},
["Chamar Megs"] = {
72547,
},
["Corpo e Alma: Corpo de Sërguëi - Master"] = {
72652,
},
["Atirar Naco de Hiena"] = {
72659,
},
["Cheiro de Sangue"] = {
213887,
277679,
},
["Abracadáver!"] = {
72770,
},
["Em Transformação"] = {
418584,
},
["Conquistador Ninhálgida Congélido"] = {
72807,
},
["Conquistador Ninhálgida Ensanguentado"] = {
72808,
},
["Colocar Oferendas Abençoadas"] = {
72853,
},
["Botas-foguete Superpropulsoras"] = {
72891,
},
["Botas-foguete Carregadas de Pó Irado"] = {
72971,
},
["Traje Reformado de Ogro"] = {
72984,
},
["Botazuca"] = {
73066,
},
["Arremessar Bocado"] = {
73068,
},
["Preparar Radiageigertrom"] = {
73082,
},
["Correia de Murloc"] = {
73108,
95847,
},
["Tuscajado"] = {
73141,
},
["Vigilância"] = {
454679,
},
["Cornalina Dardejante"] = {
73224,
},
["Zefirita Tempestuosa"] = {
73229,
},
["Alicita Sutil"] = {
73231,
},
["Noctilita do Defensor"] = {
73242,
},
["Noctilita do Guardião"] = {
73244,
},
["Noctilita Purificada"] = {
73245,
},
["Noctilita Retaliadora"] = {
73248,
},
["Hessonita Polida"] = {
73258,
},
["Hessonita Inscrita"] = {
73260,
},
["Hessonita Mortal"] = {
73262,
},
["Desenho: Hessonita Potente"] = {
73263,
},
["Hessonita Tenaz"] = {
73264,
},
["Hessonita Hábil"] = {
73265,
},
["Hessonita Temerária"] = {
73266,
},
["Hessonita de Qualidade"] = {
73269,
},
["Hessonita Afiada"] = {
73271,
},
["Jaspe Régio"] = {
73272,
},
["Jaspe Ligeiro"] = {
73273,
},
["Jaspe Perfurante"] = {
73275,
},
["Jaspe Estável"] = {
73276,
},
["Jaspe Vigoroso"] = {
73277,
},
["Jaspe Relampejante"] = {
73278,
},
["Jaspe Zen"] = {
73280,
},
["Colocar Vela de Sinalização"] = {
73287,
},
["Corcel da Morte Carmesim"] = {
73313,
},
["Ilusão Gelonata"] = {
73320,
},
["Portal: Dalaran"] = {
73324,
},
["Salto da Fé"] = {
384975,
441471,
441472,
},
["Tabardo do Arauto da Luz"] = {
73326,
},
["Lamento dos Altaneiros"] = {
73331,
},
["Rubi Infernal Vistoso"] = {
73335,
},
["Rubi Infernal Delicado"] = {
73336,
},
["Rubi Infernal Dardejante"] = {
73337,
},
["Rubi Infernal Brilhante"] = {
73338,
},
["Rubi Infernal Exato"] = {
73339,
},
["Safira Oceânica Maciça"] = {
73340,
},
["Safira Oceânica Rutilante"] = {
73341,
},
["Safira Oceânica Tempestuosa"] = {
73343,
},
["Safira Oceânica Rígida"] = {
73344,
},
["Âmbar Raro Sutil"] = {
73345,
},
["Âmbar Raro Liso"] = {
73346,
},
["Âmbar Raro Místico"] = {
73347,
},
["Âmbar Raro Veloz"] = {
73348,
},
["Âmbar Raro Fraturado"] = {
73349,
},
["Olho-de-demônio Soberano"] = {
73350,
},
["Olho-de-demônio Cambiante"] = {
73351,
},
["Olho-de-demônio do Defensor"] = {
73352,
},
["Olho-de-demônio Eterno"] = {
73353,
},
["Olho-de-demônio do Guardião"] = {
73354,
},
["Olho-de-demônio Purificado"] = {
73355,
},
["Olho-de-demônio Cinzelado"] = {
73356,
},
["Olho-de-demônio Irisado"] = {
73357,
},
["Olho-de-demônio Retaliador"] = {
73358,
},
["Olho-de-demônio Velado"] = {
73359,
},
["Olho-de-demônio Preciso"] = {
73360,
},
["Topázio Incandescente Polido"] = {
73361,
},
["Topázio Incandescente Resoluto"] = {
73362,
},
["Topázio Incandescente Inscrito"] = {
73364,
},
["Topázio Incandescente Mortal"] = {
73365,
},
["Topázio Incandescente Potente"] = {
73366,
},
["Topázio Incandescente Tenaz"] = {
73367,
},
["Topázio Incandescente Hábil"] = {
73368,
},
["Topázio Incandescente Temerário"] = {
73369,
},
["Topázio Incandescente Habilidoso"] = {
73370,
},
["Topázio Incandescente Proficiente"] = {
73371,
},
["Topázio Incandescente de Qualidade"] = {
73372,
},
["Topázio Incandescente Ardiloso"] = {
73373,
},
["Topázio Incandescente Afiado"] = {
73374,
},
["Esmeralda Onírica Régia"] = {
73375,
},
["Esmeralda Onírica Ligeira"] = {
73376,
},
["Esmeralda Onírica Serrilhada"] = {
73377,
},
["Esmeralda Onírica Perfurante"] = {
73378,
},
["Esmeralda Onírica Estável"] = {
73379,
},
["Esmeralda Onírica Vigorosa"] = {
73380,
},
["Esmeralda Onírica Relampejante"] = {
73381,
},
["Esmeralda Onírica Pujante"] = {
73382,
},
["Esmeralda Onírica Zen"] = {
73383,
},
["Esmeralda Onírica do Sensei"] = {
73384,
},
["Ponham-nos a Ferros"] = {
73387,
},
["Olho-da-quimera Vistoso"] = {
73396,
},
["Olho-da-quimera Delicado"] = {
73397,
},
["Olho-da-quimera Dardejante"] = {
73398,
},
["Olho-da-quimera Brilhante"] = {
73399,
},
["Olho-da-quimera Exato"] = {
73400,
},
["Olho-da-quimera Maciço"] = {
73401,
},
["Olho-da-quimera Rutilante"] = {
73402,
},
["Olho-da-quimera Tempestuoso"] = {
73403,
},
["Olho-da-quimera Rígido"] = {
73404,
},
["Olho-da-quimera Sutil"] = {
73405,
},
["Olho-da-quimera Liso"] = {
73406,
},
["Olho-da-quimera Místico"] = {
73407,
},
["Olho-da-quimera Veloz"] = {
73408,
},
["Olho-da-quimera Fraturado"] = {
73409,
},
["Algibeira de Granadas"] = {
73417,
},
["Domar Quiropúsculo Vampírico"] = {
73461,
},
["Domar Urso Pestilento"] = {
73462,
},
["Domar Trevateia Malévola"] = {
73463,
},
["Diamante Umbraspírito Lépido"] = {
73464,
},
["Diamante Umbraspírito Caótico"] = {
73465,
},
["Diamante Umbraspírito Fortificante"] = {
73466,
},
["Diamante Umbraspírito Eterno"] = {
73467,
},
["Diamante Umbraspírito Austero"] = {
73468,
},
["Diamante Umbraspírito Fulgurante"] = {
73469,
},
["Diamante Umbraspírito Incandescente"] = {
73470,
},
["Diamante Umbraspírito Revitalizante"] = {
73471,
},
["Diamante Umbraspírito Destrutivo"] = {
73472,
},
["Diamante Umbraspírito Poderoso"] = {
73473,
},
["Diamante Umbraspírito Enigmático"] = {
73474,
},
["Diamante Umbraspírito Impassível"] = {
73475,
},
["Diamante Umbraspírito Esquecido"] = {
73476,
},
["Anel de Lâminas"] = {
73498,
},
["Marisco Abissal"] = {
73500,
},
["Anel dos Elementos Antagônicos"] = {
73502,
},
["Anel de Moebius de Elemêntio"] = {
73503,
},
["Gargantilha de Elemêntio Entrelaçada"] = {
73504,
},
["Olho-das-muitas-mortes"] = {
73505,
},
["Guardião de Elemêntio"] = {
73506,
},
["Raio de Noctilita"] = {
73507,
},
["Anel de Elemêntio do Destruidor"] = {
73520,
},
["Medalhão de Elemêntio Brônzeo"] = {
73521,
},
["Rei dos Javalis"] = {
73522,
},
["Pantera Demoníaca"] = {
73549,
},
["Guardião Terrano"] = {
73550,
},
["Serpente Cravejada"] = {
73551,
},
["Coruja Onírica"] = {
73552,
},
["Bomba Espiritual"] = {
191332,
},
["Jaka'Cola Zero-um"] = {
73583,
},
["Poeira Estelar"] = {
73619,
229110,
},
["Óculos Escuros de Vidrilho"] = {
73623,
},
["Monóculo de Safira do Joalheiro"] = {
73624,
73626,
},
["Monóculo de Rubi do Joalheiro"] = {
73625,
},
["Monóculo de Âmbar do Joalheiro"] = {
73627,
},
["Poeira Estelar n.º 2"] = {
73667,
},
["Totem de Extração de Veneno"] = {
73673,
},
["Pedra da Alma de Ruinumbra"] = {
73702,
},
["Tempestade Iminente"] = {
273409,
},
["Luneta de Thonk"] = {
73817,
},
["Incentivar"] = {
74035,
},
["Coroa de Gelo – Anel de Reputação – Caminho da Força"] = {
73961,
},
["Treinamento Mental"] = {
73984,
},
["Colocar Pôster"] = {
74033,
74098,
},
["Incenso Ardente"] = {
74075,
},
["Evocar Espírito de Lo'Gosh"] = {
74475,
},
["Evocar Espírito de Goldrinn"] = {
74474,
},
["Nocautear Recruta"] = {
74087,
},
["Maestria"] = {
74132,
74226,
74238,
104338,
165485,
165535,
},
["Evocar Cria de Árderos"] = {
74138,
},
["Alimentar Cria de Árderos"] = {
74142,
},
["Discursar"] = {
74148,
74222,
},
["Soprar Bolha"] = {
74151,
77825,
},
["Instalar Robô-açougueiro"] = {
74175,
},
["Lança-de-fogo Crepuscular Equipada"] = {
74180,
},
["Bater Asas"] = {
164862,
},
["Essência Celestial Maior"] = {
74186,
},
["Essência Celestial Inferior"] = {
74187,
},
["Criar Pedaço do Paraíso"] = {
74188,
},
["Vitalidade Terrena"] = {
74189,
},
["Potente de Atributos"] = {
74191,
},
["Inferior de Poder"] = {
74192,
},
["Excepcional de Força"] = {
74212,
104390,
},
["Armadura Potente"] = {
74214,
},
["Maior de Aceleração"] = {
74220,
74239,
104407,
104416,
},
["Canto Celeste"] = {
74225,
},
["Torrente de Poder"] = {
74242,
},
["Andavento"] = {
74244,
},
["Maior de Acerto Crítico"] = {
74247,
74248,
},
["Inigualável de Atributos"] = {
74250,
},
["Passo do Assassino"] = {
74252,
},
["Andalava"] = {
74253,
},
["Maior de Maestria"] = {
74255,
},
["Disfarce da Seita"] = {
74267,
},
["Selar Portal Onírico"] = {
74409,
},
["Capturar Alma de Gordok"] = {
74415,
},
["Mensageiro do Juízo Final"] = {
74491,
},
["Couro Selvagem"] = {
74493,
},
["Alimentar com Frutinhas"] = {
74513,
},
["Crise de Identidade"] = {
74589,
},
["Resgatando"] = {
254276,
},
["Convocar Hipogrifo Selvagem"] = {
74674,
},
["Convocar Fogo-fátuo Selvagem"] = {
74738,
},
["Convocar Arvoroso Selvagem"] = {
74756,
},
["Garrafa de Grogue"] = {
75541,
75542,
},
["Marca de Consumição"] = {
1252114,
},
["Bomba de Tinta"] = {
74797,
},
["Evocar Verínias"] = {
74804,
},
["Capote de Gnomeregan"] = {
74842,
},
["Hipogrifo Fulgurante"] = {
74856,
},
["Estátua instantânea"] = {
74890,
},
["Harmonizar"] = {
74903,
},
["Rinoceronte Branco Lanoso"] = {
74918,
},
["Gelito Frígido"] = {
74932,
},
["Inspiração"] = {
227098,
},
["Liberem os Sapos!"] = {
74977,
},
["Colocar Totem de Prisão Terrena Modificado"] = {
74994,
},
["Subjugar Naga"] = {
75005,
},
["Tambores de Guerra de Vol'jin"] = {
75102,
},
["Coloque Totem da Garra de Pedra Modificado"] = {
75089,
},
["Coloque Totem da Força da Terra Modificado"] = {
75090,
},
["Coloque Totem Litopele Modificado"] = {
75091,
},
["Controle-remoto do Carrinho Bate-bate Azul"] = {
75111,
},
["Robô-foguete Azul de Corda"] = {
75134,
},
["Bonequinha de Trapos Azul"] = {
75135,
},
["Rede de Seribrasa"] = {
75148,
},
["Magilinha Fantasma"] = {
75149,
},
["Magilinha Fantasma Poderosa"] = {
75150,
75310,
},
["Magilinha Encantada"] = {
75151,
},
["Magilinha Encantada Poderosa"] = {
75152,
75309,
},
["Montar em Tartaruga Marinha"] = {
75189,
},
["Enfraquecimento"] = {
75192,
},
["Cavalo Marinho de Vashj'ir"] = {
75207,
},
["Traje de Gala de Seribrasa Preto"] = {
75288,
},
["Cartola da Alta Sociedade"] = {
75289,
},
["Cinto das Profundezas"] = {
75298,
},
["Cinto sem Sonhos"] = {
75299,
},
["Culotes dos Pesadelos Reparados"] = {
75300,
},
["Pantalonas do Ascendido pelas Chamas"] = {
75301,
},
["Calças de Ignitrama Cruéis"] = {
75302,
},
["Veste de Ignitrama Cruel"] = {
75303,
},
["Capucho de Ignitrama Cruel"] = {
75304,
},
["Veste de Seribrasa Cruel"] = {
75305,
},
["Capucho de Seribrasa Cruel"] = {
75306,
},
["Calças de Seribrasa Cruéis"] = {
75307,
},
["Bolsa Ilusória"] = {
75308,
},
["Tsunami"] = {
89183,
},
["Lança de Caça de Toshe"] = {
75342,
},
["Inflar Balão de Ar"] = {
75346,
},
["Punhada"] = {
394019,
},
["Evocar Isca de Tubarão"] = {
254813,
},
["Isca de Tubarão"] = {
75400,
},
["Item - Berloque de Corpo a Corpo 25 Câmara dos Aspectos"] = {
75455,
},
["Item - Berloque de Corpo a Corpo Heroico 25 Câmara dos Aspectos"] = {
75457,
},
["Item - Berloque de Atirador 25 Câmara dos Aspectos"] = {
75465,
},
["Item - Berloque de Atirador Heroico 25 Câmara dos Aspectos"] = {
75474,
},
["Item - Berloque de Tanque 25 Câmara dos Aspectos"] = {
75475,
},
["Item - Berloque de Tanque Heroico 25 Câmara dos Aspectos"] = {
75481,
},
["Olhos do Crepúsculo"] = {
75490,
75495,
},
["Trama de Teias Grudenta"] = {
341750,
},
["Orgulho de Gnomeregan"] = {
75531,
},
["Orgulho dos Lançanegra"] = {
75532,
},
["Soltar Isca"] = {
75535,
76694,
},
["Ascendência das Chamas"] = {
75554,
},
["Arremessar Orbe Aquoso"] = {
75564,
},
["Quebrar Magnetita"] = {
75594,
},
["Tapete Voador Gélido"] = {
75596,
75597,
},
["Dragão Celestial"] = {
75613,
},
["Corcel Celestial"] = {
75614,
},
["Capacete de Mergulho do Barcódromo"] = {
75651,
},
["Drenar Essência"] = {
444401,
},
["Enviar Ping para Guarda"] = {
75682,
},
["Pé-de-cabra de Pirata"] = {
75689,
},
["Capote dos Lançanegra"] = {
75693,
},
["Sementes da Discórdia"] = {
75724,
},
["Mochila-foguete de Emergência"] = {
162896,
},
["Crescimento Desenfreado"] = {
278515,
},
["Barcaça"] = {
76203,
},
["Extração de Químicos de Anêmona"] = {
75868,
},
["XTzinho"] = {
75906,
},
["Foguete de Passeio X-53"] = {
75973,
},
["Florescer"] = {
126605,
184879,
},
["Aplicar Substâncias Químicas de Anêmona"] = {
76033,
},
["Ferimento de Queimadura"] = {
346279,
},
["Carregando um Urso"] = {
76119,
},
["Movido pelo Fogo"] = {
76139,
},
["Movido pela Terra"] = {
76142,
},
["Movido pelo Vento"] = {
76145,
},
["Movido pela Água"] = {
76148,
},
["Fivela de Cinto de Açoébano"] = {
76168,
76439,
},
["Manoplas de Obsídio Endurecido"] = {
76180,
},
["Cinto de Obsídio Endurecido"] = {
76181,
},
["Botas de Obsídio Endurecido"] = {
76182,
},
["Fúria do Lobo"] = {
76201,
97498,
97605,
},
["Evocar Tecechamas Esmeralda"] = {
76212,
},
["Destruindo Núcleo"] = {
76241,
},
["Omoplatas de Obsídio Endurecido"] = {
76258,
},
["Guarda-pernas de Obsídio Endurecido"] = {
76259,
},
["Elmo de Obsídio Endurecido"] = {
76260,
},
["Peitoral de Obsídio Endurecido"] = {
76261,
},
["Braçadeiras de Aço Rubro"] = {
76262,
},
["Manoplas de Aço Rubro"] = {
76263,
},
["Cinto de Aço Rubro"] = {
76264,
},
["Botas de Aço Rubro"] = {
76265,
},
["Omoplatas de Aço Rubro"] = {
76266,
},
["Guarda-pernas de Aço Rubro"] = {
76267,
},
["Elmo de Aço Rubro"] = {
76269,
},
["Peitoral de Aço Rubro"] = {
76270,
},
["Braçadeiras Forjadas em Tempestade"] = {
76280,
},
["Manoplas Forjadas em Tempestade"] = {
76281,
},
["Cinto Forjado em Tempestade"] = {
76283,
},
["Botas Forjadas em Tempestade"] = {
76285,
},
["Omoplatas Forjadas em Tempestade"] = {
76286,
},
["Guarda-pernas Forjados em Tempestade"] = {
76287,
},
["Elmo Forjado em Tempestade"] = {
76288,
},
["Peitoral Forjado em Tempestade"] = {
76289,
},
["Escudo de Obsídio Endurecido"] = {
76291,
},
["Escudo Forjado em Tempestade"] = {
76293,
},
["Pulmoespiral"] = {
76350,
},
["Isca de Orca"] = {
76382,
},
["Trompa de Cenarius"] = {
76421,
},
["Navalha do Degolador"] = {
76433,
},
["Estoque Forjado em Frio"] = {
76434,
},
["Adaga Gravada a Fogo"] = {
76435,
},
["Martelo de Força Vital"] = {
76436,
},
["Executor de Obsídio"] = {
76437,
},
["Chave-mestra de Obsídio"] = {
76438,
94574,
},
["Espigão de Escudo de Pírio"] = {
76440,
92437,
},
["Espigão de Escudo de Elemêntio"] = {
76441,
92433,
},
["Corrente de Arma de Pírio"] = {
76442,
93448,
},
["Cota de Elemêntio Temperado"] = {
76443,
},
["Cinturão de Elemêntio Temperado"] = {
76444,
},
["Necroplacas de Elemêntio"] = {
76445,
},
["Cinturão da Dor de Elemêntio"] = {
76446,
},
["Couraça Leve de Elemêntio"] = {
76447,
},
["Cinto Leve de Elemêntio"] = {
76448,
},
["Lâmina Enfeitiçada de Elemêntio"] = {
76449,
},
["Martelo de Elemêntio"] = {
76450,
},
["Foice de Elemêntio"] = {
76451,
},
["Racha-ossos de Elemêntio"] = {
76452,
},
["Estoque de Elemêntio"] = {
76453,
},
["Terraguarda de Elemêntio"] = {
76454,
},
["Escudo Tonante de Elemêntio"] = {
76455,
},
["Braçadeiras de Pírio Cruéis"] = {
76456,
},
["Manoplas de Pírio Cruéis"] = {
76457,
},
["Cinto de Pírio Cruel"] = {
76458,
},
["Botas de Pírio Cruéis"] = {
76459,
},
["Omoplatas de Pírio Cruéis"] = {
76461,
},
["Guarda-pernas de Pírio Cruéis"] = {
76462,
},
["Elmo de Pírio Cruel"] = {
76463,
},
["Peitoral de Pírio Cruel"] = {
76464,
},
["Braçadeiras de Pírio Ornadas Cruéis"] = {
76465,
},
["Manoplas de Pírio Ornadas Cruéis"] = {
76466,
},
["Cinto de Pírio Ornado Cruel"] = {
76467,
},
["Botas de Pírio Ornadas Cruéis"] = {
76468,
},
["Omoplatas de Pírio Ornadas Cruéis"] = {
76469,
},
["Guarda-pernas de Pírio Ornados Cruéis"] = {
76470,
},
["Elmo de Pírio Ornado Cruel"] = {
76471,
},
["Peitoral de Pírio Ornado Cruel"] = {
76472,
},
["Lança-gume de Obsídio"] = {
76474,
},
["Tesouro Falso"] = {
76488,
},
["Jogar Barril"] = {
434376,
},
["Criar Lanche Marinho Encantado"] = {
76536,
},
["Jogar Lanche Marinho"] = {
76550,
},
["Colocar Crânio de Draco"] = {
76559,
},
["Entranhas de Caranguejo"] = {
76581,
},
["Tambores do Deus Tartaruga"] = {
76607,
},
["Criar Medalhão da Lady La-La"] = {
76644,
},
["Oferenda"] = {
76724,
},
["Abrindo Jaula da Horda"] = {
76734,
},
["Chamando Blaithe"] = {
76759,
},
["Abrindo Jaula da Caçadora Illiona"] = {
76762,
},
["Prender Corrente"] = {
76795,
},
["Cajado de Alma"] = {
76873,
},
["Dissolver Minério"] = {
76958,
},
["Raspador de Incendicita"] = {
77020,
},
["Interromper Ritual"] = {
87026,
87142,
},
["Arrancar Armadura"] = {
77231,
},
["Lâmina da Dama Guerreira Naz'jar"] = {
77292,
},
["Kit de Decalque Rudimentar"] = {
77295,
},
["Prisão dos Altaneiros"] = {
77306,
},
["Reabastecer Munição"] = {
77313,
},
["Queimar Totem de Constrição"] = {
77314,
},
["Marca do Casco Fendido"] = {
77327,
},
["Explosivos Improvisados"] = {
264955,
468988,
},
["Rojão Sinalizador"] = {
77346,
},
["Examinando"] = {
214263,
},
["Vidência"] = {
86382,
},
["Faca de Pedra"] = {
77380,
},
["Lançamento de Pedra"] = {
163085,
185980,
},
["Instale uma Perfuratriz de Petróleo"] = {
77390,
},
["Prece a Aviana"] = {
77394,
},
["Plantando Feixe de Dinamite"] = {
77416,
},
["Coletando Granito Carbonizado"] = {
77420,
},
["Jogar Caixote de Armas da Aliança"] = {
77526,
},
["Sobrecarga da Bomba"] = {
77585,
},
["Apito de Hipogrifo de Thal'darah"] = {
77631,
},
["Ping Bunny"] = {
122816,
},
["Lançar Corda"] = {
77664,
398591,
},
["Redemoinho Ígneo"] = {
361451,
397207,
397715,
397717,
431777,
432746,
432748,
432750,
},
["Pedra da Respiração"] = {
77671,
},
["Arremessar Rede"] = {
77682,
},
["Sinalizador de Resgate"] = {
77741,
},
["Estouro da Manada"] = {
441497,
441498,
},
["Casco de Tortolla"] = {
77770,
},
["Dar Runa do Retorno"] = {
77819,
},
["Cavar em Busca de Artefatos"] = {
77821,
},
["Armar Mina Terrestre"] = {
77976,
},
["Isca"] = {
78047,
81945,
},
["Rastreamento"] = {
474095,
},
["Kit de Armadura Selvagem Pesada"] = {
78166,
78437,
},
["Armadura de Perna Carbonizada"] = {
78169,
78419,
},
["Armadura de Perna Crepuscular"] = {
78170,
78420,
},
["Armadura de Perna de Escama de Dragão"] = {
78171,
78477,
},
["Armadura de Perna de Chamuscama"] = {
78172,
78478,
},
["Zero Absoluto"] = {
334692,
},
["Evocar Dispositivo Enguiexplosiva"] = {
78277,
78514,
},
["Dominar Criatura"] = {
78287,
},
["Chicoteie-os"] = {
78315,
},
["Poder Vodu"] = {
78336,
},
["Soprar Trompa de Guerra Kobold"] = {
78341,
},
["Bomba de Gás Natural"] = {
78348,
},
["Equipamento de Combate a Incêndio"] = {
78363,
},
["Totem de Confinamento de Erunak"] = {
78365,
},
["Manto Selvagem"] = {
78380,
},
["Thorzinho"] = {
78381,
},
["Braçadeiras Tsunami"] = {
78388,
},
["Plantar o Estandarte de Altaforja"] = {
78395,
},
["Cinto Tsunami"] = {
78396,
},
["Braçadeiras Marcanegra"] = {
78398,
},
["Luvas Marcanegra"] = {
78399,
},
["Braçadeiras Ventaneiras"] = {
78400,
},
["Luvas Ventaneiras"] = {
78401,
},
["Braçadeiras Conchavalha"] = {
78402,
},
["Omoplatas Conchavalha"] = {
78404,
},
["Manto de Escama Endurecida"] = {
78405,
},
["Luvas Tsunami"] = {
78406,
},
["Botas Marcanegra"] = {
78407,
},
["Botas Ventaneiras"] = {
78408,
},
["Botas Conchavalha"] = {
78409,
},
["Botas Tsunami"] = {
78410,
},
["Omoplatas Marcanegra"] = {
78411,
},
["Cinto Ventaneiro"] = {
78413,
},
["Luvas Conchavalha"] = {
78414,
},
["Omoplatas Tsunami"] = {
78415,
},
["Cinto Marcanegra"] = {
78416,
},
["Omoplatas Ventaneiras"] = {
78417,
},
["Cinto Conchavalha"] = {
78418,
},
["Couraça Tsunami"] = {
78423,
},
["Elmo Marcanegra"] = {
78424,
},
["Perneiras Ventaneiras"] = {
78425,
},
["Elmo Conchavalha"] = {
78426,
},
["Perneiras Tsunami"] = {
78427,
},
["Couraça Marcanegra"] = {
78428,
},
["Torso Ventaneiro"] = {
78429,
},
["Perneiras Conchavalha"] = {
78430,
},
["Elmo Tsunami"] = {
78432,
},
["Perneiras Marcanegra"] = {
78433,
},
["Elmo Ventaneiro"] = {
78434,
},
["Torso Conchavalha"] = {
78435,
},
["Couro Selvagem Pesado"] = {
78436,
},
["Manto das Feras"] = {
78438,
},
["Manto de Guerra"] = {
78439,
},
["Braçadeiras de Couro de Serpe Cruéis"] = {
78444,
},
["Cinto de Couro de Serpe Cruel"] = {
78445,
},
["Braçadeiras de Couro Cruéis"] = {
78446,
},
["Luvas de Couro Cruéis"] = {
78447,
},
["Braçadeiras de Chamuscama Cruéis"] = {
78448,
},
["Luvas de Chamuscama Cruéis"] = {
78449,
},
["Braçadeiras de Escama de Dragão Cruéis"] = {
78450,
},
["Omoplatas de Escama de Dragão Cruéis"] = {
78451,
},
["Luvas de Couro de Serpe Cruéis"] = {
78452,
},
["Botas de Couro de Serpe Cruéis"] = {
78453,
},
["Botas de Couro Cruéis"] = {
78454,
},
["Omoplatas de Couro Cruéis"] = {
78455,
},
["Botas de Chamuscama Cruéis"] = {
78456,
},
["Cinto de Chamuscama Cruel"] = {
78457,
},
["Botas de Escama de Dragão Cruéis"] = {
78458,
},
["Luvas de Escama de Dragão Cruéis"] = {
78459,
},
["Cinto dos Sussurros Nefastos"] = {
78461,
},
["Açoite de Coriscouro"] = {
78462,
},
["Cinturão de Cordas Viperinas"] = {
78463,
},
["Omoplatas de Couro de Serpe Cruéis"] = {
78464,
},
["Peitoral de Couro de Serpe Cruel"] = {
78467,
},
["Cinto de Couro Cruel"] = {
78468,
},
["Elmo de Couro Cruel"] = {
78469,
},
["Omoplatas de Chamuscama Cruéis"] = {
78470,
},
["Perneiras de Chamuscama Cruéis"] = {
78471,
},
["Cinto de Escama de Dragão Cruel"] = {
78473,
},
["Elmo de Escama de Dragão Cruel"] = {
78474,
},
["Manto Navalhada"] = {
78475,
},
["Manto Crepuscular de Escama de Dragão"] = {
78476,
},
["Perneiras de Couro de Serpe Cruéis"] = {
78479,
},
["Elmo de Couro de Serpe Cruel"] = {
78480,
},
["Peitoral de Couro Cruel"] = {
78481,
},
["Perneiras de Couro Cruéis"] = {
78482,
},
["Peitoral de Chamuscama Cruel"] = {
78483,
},
["Elmo de Chamuscama Cruel"] = {
78484,
},
["Perneiras de Escama de Dragão Cruéis"] = {
78485,
},
["Peitoral de Escama de Dragão Cruel"] = {
78486,
},
["Couraça da Fúria da Natureza"] = {
78487,
},
["Guarda-peito do Assassino"] = {
78488,
},
["Couraça de Escama Crepuscular"] = {
78489,
},
["Túnica do Matador de Dragões"] = {
78490,
},
["Bomba Martelo de Ferro"] = {
78499,
},
["Extrair Óleo"] = {
78547,
},
["Laço do Cavalo-marinho"] = {
78612,
},
["Óleo de Pedrafunda"] = {
78640,
},
["Prisão"] = {
78628,
},
["Joustezinho Azul"] = {
78683,
},
["Joustezinho Dourado"] = {
78685,
},
["Poção Misteriosa"] = {
78778,
105704,
},
["Granada de Mão de Botãozinho"] = {
78811,
},
["Flecha Explosiva de Elomara"] = {
78838,
},
["Evocar Socorrista Goblin"] = {
78922,
},
["Bolsa de Pelego Maculado"] = {
78978,
},
["Perna Esmagada de Espreitanoite"] = {
78979,
},
["Pasta de Cérebro de Guinchador"] = {
78980,
},
["Mistura Demoníaca"] = {
78981,
78983,
},
["Recipiente Demoníaco"] = {
78982,
78984,
},
["Quebrar Transe de Marl"] = {
78985,
},
["Pedra Rúnica da Vinculação Harmonizada"] = {
79045,
},
["Totem de Encolhimento de Valoren"] = {
79127,
},
["Botas Ribombantes"] = {
79160,
},
["Graça do Andarilho Espiritual"] = {
441619,
441620,
},
["Sandbag Visual [DND]"] = {
79252,
},
["Evocar Casa do Lu"] = {
79262,
},
["Evocar Vulto Sombrio"] = {
167449,
},
["Domínio"] = {
345180,
},
["Tambores Revatusco"] = {
79402,
},
["Acordar Golem Colheiteiro"] = {
79436,
},
["Oferecer Ensopado de Cerro Oeste"] = {
79450,
},
["Barriga Cheia"] = {
377087,
},
["Elixir Fantasma"] = {
79468,
},
["Frasco de Pele de Aço"] = {
79469,
105694,
},
["Frasco da Mente Dracônica"] = {
79470,
105691,
},
["Frasco dos Ventos"] = {
79471,
105689,
},
["Frasco de Força Titânica"] = {
79472,
105696,
},
["Elixir das Nagas"] = {
79474,
105683,
},
["Armadura Terrena"] = {
79475,
105698,
},
["Poder Vulcânico"] = {
79476,
},
["Elixir da Naja"] = {
79477,
},
["Elixir da Terra Profunda"] = {
79480,
105681,
},
["Precisão Impossível"] = {
79481,
105686,
},
["Controle de Akil'darah"] = {
79500,
},
["Tocha Tiki"] = {
79513,
},
["Peixada"] = {
302358,
},
["Fervor Sangrento"] = {
268605,
},
["Lança"] = {
79572,
},
["Visão do Passado"] = {
79586,
},
["Peçonha Necrossangue"] = {
79625,
},
["Velocidade Potente"] = {
79632,
105684,
},
["Agilidade de Tol'vir"] = {
79633,
},
["Força do Golem"] = {
79634,
105706,
},
["Elixir do Mestre"] = {
79635,
105688,
},
["Um Raptinho Batecauda: Evocar Filhote Recrutador"] = {
79648,
},
["Laçada de Elemêntio"] = {
79688,
},
["Proclamação da Harmonia Telúrica"] = {
79715,
},
["Destruir Mecanotanque"] = {
79751,
},
["Sentinela Cega"] = {
79781,
},
["Engraxar Sapato"] = {
192930,
},
["Mirar"] = {
80101,
},
["Galho em Chamas"] = {
80108,
},
["Crânio Gurubashi"] = {
80114,
},
["Mangueira d'Água"] = {
430811,
},
["Borrifar Água"] = {
80199,
},
["Bolsa de Comida para Raptor"] = {
80210,
},
["Trompa dos Anciãos"] = {
80230,
},
["Teleporte: Geodomo"] = {
80256,
},
["Poção para Achar Tesouros"] = {
80263,
},
["Poção de Ilusão"] = {
80265,
},
["Arrebentar Corrente"] = {
80351,
},
["Emplastro Colante Explosivo"] = {
80413,
},
["Compósito de Cristal de Jade"] = {
80462,
},
["Ritual de Shadra"] = {
80469,
},
["Elixir Prismático"] = {
105687,
134873,
},
["Poção Mítica de Cura"] = {
80498,
},
["Triturar"] = {
295356,
},
["Evocar Composto de Cristal de Jade"] = {
80524,
},
["Perfuração de Armadura"] = {
80532,
},
["Isca de Verme"] = {
80534,
1250232,
},
["Evocar Desafiante de Gurubashi"] = {
80598,
82594,
},
["Filetar Tamboril-real"] = {
80615,
},
["Bênção do Petrarca: Estandarte do Petrarca - Cobertura"] = {
80670,
},
["Reagente de Avalanche"] = {
80675,
},
["Controlar Gorjala"] = {
80704,
},
["Bolo Formigueiro de Cerro Oeste"] = {
80760,
},
["Ritual de sangue"] = {
187395,
},
["Alimentar Bicavalha Adestrado"] = {
80782,
},
["Isca de Olho de Cervo"] = {
80868,
},
["Libertando Danforth"] = {
80887,
},
["Faca Filetadora de Razgar"] = {
80948,
},
["Matar Peixe-pedra Dourado"] = {
80962,
},
["Fetiche de Chabal"] = {
80985,
},
["Kit de Conserto de Veiofundo"] = {
80987,
},
["Convocar Dragoleta Selvagem"] = {
80989,
},
["Convocar Gigante Selvagem da Montanha"] = {
80995,
},
["Veloférreo"] = {
426512,
},
["Eflorescência"] = {
220184,
},
["Kit de Campanha da Companhia Bravo"] = {
82580,
82587,
},
["Frieza"] = {
288424,
},
["Nossos inimigos mortais: Evocar Caolho"] = {
81490,
},
["Abrindo Prisão de Rocha Negra"] = {
81515,
},
["Destravando Proteção de Ilgalar"] = {
81776,
},
["Evocar Hipogrifo"] = {
311750,
},
["Atualizar Interações"] = {
81882,
107829,
161006,
},
["Mira de Raios-X Gnômica"] = {
81932,
},
["Localizador de Perigos R19"] = {
81933,
},
["Kit de Remoção de Lingueta de Segurança"] = {
81934,
},
["Destruidor Pessoal de Mundos"] = {
81937,
},
["Chamar Galvão"] = {
82029,
},
["Totem do Fogo de Almada"] = {
82044,
},
["Ampola de Espargosa"] = {
82058,
},
["Mascote Mecânico Desarmificado"] = {
82173,
},
["Nuvem de Incenso Reconfortante"] = {
82194,
},
["Engenheiro Jr."] = {
82204,
},
["Setas Explosivas"] = {
82207,
},
["Atualizar Mudança de Fase"] = {
82238,
},
["Golpear Cristal Ressoante"] = {
82260,
},
["Evocar Emerine"] = {
82269,
},
["Felicidade"] = {
291561,
},
["Fetiche de Maywiki"] = {
82540,
},
["Trinchar carne"] = {
82563,
},
["Dragonete de Elemêntio"] = {
82645,
},
["Teleporte com Defeito"] = {
82674,
},
["Jogar Dinamite"] = {
267895,
273385,
},
["O Machado da Mutilação Terrena"] = {
82747,
},
["Disfarce Inteligente de Planta"] = {
82788,
},
["Feromônio Potente de Murloc"] = {
82799,
},
["Quebrar"] = {
434651,
},
["Para-raios"] = {
443471,
443498,
},
["Granada de Mão"] = {
83108,
},
["Posicionar Barris do Trépido"] = {
83176,
},
["Saída de Vapor"] = {
452882,
},
["Interromper Portão"] = {
83883,
},
["Libertação de Escravo"] = {
83522,
},
["Evocação Dracônica"] = {
83660,
},
["Caixote de Trogg"] = {
83699,
},
["Encher um Saco de Crescimento Miraculoso dos Verlok"] = {
83792,
},
["Posicionar Carne de Basilisco"] = {
83851,
},
["Libertar Frango do Mato Mutante Doente"] = {
83902,
},
["Posicionar Estandarte da Harmonia Telúrica"] = {
83934,
},
["Chamas Dançantes"] = {
246654,
},
["Liberar Gárgula de Ébano"] = {
84009,
},
["Chamado às Armas"] = {
356684,
364858,
},
["Evocar Totem Exaurido"] = {
84169,
},
["Baralho de Ofícios"] = {
84193,
},
["Glifo de Deflexão"] = {
84212,
},
["Engenhosidade Gnômica"] = {
84213,
194543,
},
["Garra Rastejante"] = {
84263,
},
["Barril de Pólvora"] = {
119033,
},
["Carga de Cequatrum Volátil"] = {
84340,
},
["Saque-o-rangue"] = {
84342,
225762,
},
["Raio do Relacionamento"] = {
84343,
},
["Turíbulo Sagrado"] = {
84375,
},
["Bênção de Uther"] = {
85752,
},
["Assassino de Papelão"] = {
84425,
},
["Isca Giratória Temperada"] = {
95244,
},
["Criar Cajado das Estrelas"] = {
84446,
},
["Cascalho"] = {
84492,
},
["Barril de Cerveja Explosiva"] = {
84514,
},
["Fanatismo"] = {
278615,
},
["Raptor Fossilizado"] = {
84751,
},
["Filhote Fossilizado"] = {
84752,
},
["Proficiência em Escudo"] = {
184927,
},
["Malhonegro"] = {
354358,
},
["Artefatos Shu'halo"] = {
84925,
},
["Sementes de Rayne"] = {
84964,
},
["Chamado da Vitória"] = {
84966,
92224,
99713,
99740,
102434,
105133,
126679,
},
["Chamado de Dominância"] = {
84968,
92225,
99712,
99741,
102437,
105134,
126683,
},
["Chamado da Conquista"] = {
84969,
92226,
99711,
99739,
102441,
105132,
126690,
},
["Surto de Conquista"] = {
85011,
92221,
99718,
99749,
102440,
105136,
126708,
182060,
190028,
},
["Surto de Dominância"] = {
85024,
92219,
99720,
99743,
102436,
105138,
126706,
182058,
190030,
},
["Surto de Vitória"] = {
85034,
92217,
99722,
99747,
102433,
105140,
126702,
182063,
190029,
},
["Disfarce de Sectário da Morte"] = {
85141,
},
["Coletar Amostra de Líquido"] = {
85144,
},
["Enterrar Lâmina"] = {
85252,
},
["Teste da cripta"] = {
85308,
},
["Evocar Portal"] = {
389588,
},
["Surpresa da Caixa de Presentes do Landro"] = {
85325,
},
["Destruir o Corpo de Thresh'jin"] = {
85327,
},
["Fôlego de Baiacu"] = {
91722,
},
["Plantando Sementes Rubi"] = {
85389,
},
["Sinalizador de Quiroscuro"] = {
85431,
},
["Sinalizador de Artilharia"] = {
85478,
85481,
},
["Evoca Tentáculos Fumacentos"] = {
85551,
},
["Ventos Congelantes"] = {
327364,
},
["Evocar Fonte de Luz Argêntea"] = {
85590,
},
["Pedra de Regresso de Gidwin"] = {
85609,
},
["Tarô de Alquimia"] = {
85621,
85857,
85858,
85859,
85860,
},
["Carne de Hambúrguer Especial do Yance"] = {
85624,
},
["Visão de Safira"] = {
85697,
},
["Sinalizador de Ataque"] = {
85720,
243345,
243350,
243351,
243352,
243353,
},
["Evocar Heth'Jatar"] = {
85784,
},
["Baralho Vulcânico"] = {
86043,
},
["Abrir"] = {
291198,
351857,
355776,
356030,
358165,
361839,
361864,
368867,
383606,
404574,
421833,
421860,
421862,
},
["Brisa Calmante"] = {
184907,
},
["Baralho de Furacões"] = {
86217,
},
["Baralho de Terremotos"] = {
86229,
},
["Baralho de Maremotos"] = {
86241,
},
["Ativar Sinalizador de Teleporte"] = {
86264,
},
["Desconstruindo"] = {
86416,
},
["Explosão do Bode"] = {
86425,
},
["O Machado de Elemêntio"] = {
86466,
},
["Água da Vida"] = {
86499,
},
["Origami de Visgo"] = {
86644,
89211,
},
["Origami de Rocha"] = {
86645,
89201,
},
["Origami de Besouro"] = {
86646,
89188,
},
["Ler a Proclamação do Rei"] = {
86767,
},
["Energia Selvagem"] = {
1225834,
},
["Prender Sectário"] = {
86839,
87355,
},
["Inscrição do Quartzo Inquebrantável"] = {
86847,
},
["Inscrição Maior do Quartzo Inquebrantável"] = {
86854,
},
["Coletando"] = {
218934,
262151,
301161,
441033,
1315312,
1315317,
1315318,
1315319,
},
["Controle do Portal de Fogo"] = {
86873,
},
["Inscrição da Magnetita Carregada"] = {
86898,
},
["Inscrição Maior da Magnetita Carregada"] = {
86899,
},
["Inscrição da Pedra Serrilhada"] = {
86900,
},
["Inscrição Maior da Pedra Serrilhada"] = {
86901,
},
["Inscrição do Cristal Estilhaçado"] = {
86909,
},
["Inscrição Maior do Cristal Estilhaçado"] = {
86907,
},
["Ler Diário"] = {
86939,
},
["Ritual dos Portais"] = {
86986,
87149,
},
["Evocar Projetor Holográfico"] = {
87020,
},
["Triciclo Goblínico"] = {
87090,
},
["Turbo-triciclo Goblínico"] = {
87091,
},
["Enredado"] = {
127763,
},
["Ler a Proclamação do Chefe Guerreiro"] = {
87140,
},
["Apagar Chamas"] = {
87250,
161761,
258814,
272332,
},
["Tem Balde d'Água"] = {
87268,
},
["Marcado para Remoção"] = {
87293,
87296,
},
["Chifre de Ramkahen"] = {
87298,
},
["Asinha da Morte"] = {
87344,
},
["Misturador de Controles de Meca"] = {
87368,
},
["Criar Dispositivo de Ativação Titânico"] = {
87585,
},
["Ativar Guardião"] = {
87623,
},
["Biscoito da Sorte"] = {
88019,
},
["Banquete de Dragão Grelhado"] = {
87643,
88011,
},
["Banquete de Frutos do Mar Magnífico"] = {
87644,
88036,
},
["Isca de Penas"] = {
87646,
88017,
},
["Café Expresso Fogo Estelar"] = {
87648,
88045,
},
["Satisfeito"] = {
87649,
},
["Totem da Tempestade"] = {
304673,
},
["Coma o Ovo"] = {
87863,
},
["Churrascão Goblin"] = {
87915,
},
["Atirar o CLAP"] = {
87996,
},
["Peixe-pedra Cozido"] = {
88003,
},
["Fígado-quente de Basilisco"] = {
88004,
},
["Crocolisco com Molho de Cerveja"] = {
88005,
},
["Tônico de Natação de Romprata"] = {
88026,
},
["Truta da Montanha Grelhada"] = {
88012,
},
["Biscoito de Chocolate"] = {
88013,
},
["Gratinado de Crocolisco"] = {
88014,
},
["Delícia de Rabo de Sabichão"] = {
88016,
},
["Fritada de Peixe"] = {
88018,
},
["Dragão Grelhado"] = {
88020,
},
["Sopa Nutritiva de Frutos do Mar"] = {
88021,
},
["Espíritos das Terras Altas"] = {
88022,
},
["Filé de Lavascama"] = {
88024,
},
["Canja de Lavascama"] = {
88025,
},
["Tocaieiro Mal Passado"] = {
88028,
},
["Assado de Tocaieiro"] = {
88030,
},
["Muçum com Molho de Cogumelos"] = {
88031,
},
["Lebiste em Conserva"] = {
88033,
},
["Sushi de Barriga-preta"] = {
88034,
},
["Olho Salgado"] = {
88035,
},
["Caranguejo Temperado"] = {
88037,
},
["Cabeça Cortada de Sabichão"] = {
88039,
},
["Enguia no Espetinho"] = {
88042,
},
["Chá Gelado da Ilha Sul"] = {
88044,
},
["Filé de Tartaruga Macio"] = {
88046,
},
["Bobó de Cristalva"] = {
88047,
},
["Ventos Cortantes"] = {
433082,
433184,
433185,
433186,
},
["Limpeza"] = {
303509,
355046,
},
["Disfarce de Planta"] = {
88728,
},
["Script de Uniforme Reformado de Soldado"] = {
88236,
},
["Roubar Mel"] = {
88254,
},
["Criar Tripetricina do Crepúsculo"] = {
88259,
},
["Saco de Diabrete Encantado"] = {
88354,
},
["Draco de Pedra Vulcânico"] = {
88331,
},
["Draco do Vento Leste"] = {
88335,
},
["Teleporte: Tol Barad"] = {
89597,
89598,
},
["Encher Frasco da Fornalha"] = {
88418,
},
["Coletor de Sucata Magnetizado"] = {
88434,
},
["Deslocado"] = {
88438,
170295,
170298,
},
["Retalhos"] = {
240064,
},
["Atraindo"] = {
88449,
123799,
},
["Canhão Criogênico de Pico-léguas"] = {
88452,
},
["Congelando os canos: Mochila do Canhão Criogênico de Pico-léguas"] = {
88454,
},
["Colher"] = {
474631,
},
["Tripetricina Consagrada"] = {
88547,
},
["Destrancando Baús da Caravana do Crepúsculo"] = {
88553,
},
["Queimar Feno"] = {
88646,
},
["Talho de Taecondrius"] = {
88697,
},
["Draco de Pedra Fosforescente"] = {
88718,
},
["Draco do Vento Oeste"] = {
88741,
},
["Draco do Vento Norte"] = {
88742,
},
["Draco do Vento Sul"] = {
88744,
},
["Draco de Pedra Vítreo"] = {
88746,
},
["Cogumelo Selvagem"] = {
361724,
},
["Camelo Marrom de Montaria"] = {
88748,
},
["Camelo Castanho de Montaria"] = {
88749,
},
["Camelo Cinza de Montaria"] = {
88750,
},
["Disfarce do Baluarte"] = {
88796,
},
["Peçonha Drenante"] = {
88882,
},
["Ganchos Caça-serpes"] = {
88914,
},
["Nulificador Elemental"] = {
88928,
},
["Reino Espiritual"] = {
188023,
},
["Luz Purificadora"] = {
88983,
},
["Fênix Negra"] = {
88990,
},
["Chama da Mãe"] = {
89008,
},
["Feniquinha Negra"] = {
89039,
},
["Lágrima de Alexstrasza"] = {
89040,
},
["Lanterna de Tol Barad"] = {
89054,
},
["Poção de Cura de Baradin"] = {
89078,
},
["Poção de Mana de Baradin"] = {
89083,
},
["Vulcão"] = {
89088,
},
["Pá"] = {
89089,
},
["7º Compartimento do Banco da Guilda"] = {
89145,
},
["8º Compartimento do Banco da Guilda"] = {
89146,
},
["Venda de Vicíssitus"] = {
89151,
},
["Terremoto Poderoso"] = {
89181,
},
["Disfarce de Rocha Negra"] = {
89261,
},
["Mostrar Identificação"] = {
89297,
},
["Orbe das Estrelas"] = {
89314,
},
["Restaurar Velino"] = {
89375,
},
["Encher Ampola"] = {
89402,
385010,
427351,
427628,
427630,
427631,
427632,
427633,
},
["Despejar Água do Poço Lunar"] = {
89406,
},
["Marreta!"] = {
89431,
},
["Farpa Afiada de Escorpídeo"] = {
89447,
},
["Gaivota da Vila Montanha da Ferrugem"] = {
89472,
},
["Trompa do Chamado"] = {
89477,
},
["Estandarte de Batalha da Guilda"] = {
89479,
90626,
90628,
90631,
90632,
90633,
},
["Atira-lança Cai-cai-dragão"] = {
89557,
},
["Borduna da Disciplina de Rocha Negra"] = {
89562,
},
["Bandagem de Tol Barad"] = {
89595,
},
["Evocar Arco-íris"] = {
89622,
132610,
},
["Paizão"] = {
89637,
},
["Tatuzinho"] = {
89670,
},
["Acender Vela"] = {
1280853,
1281709,
},
["Coletar Espécime"] = {
89752,
},
["Worgserra"] = {
89776,
},
["Queimar Livro do Crepúsculo"] = {
89777,
},
["Estilhaço de Meteoro"] = {
245729,
265353,
},
["Supersinalizador"] = {
89809,
},
["Bastão de Helcolar"] = {
89821,
},
["Agarrar Balão de Óleo"] = {
89822,
},
["Lubrificar Retalhador"] = {
89828,
},
["Menção Honrosa dos Protetores de Baradin"] = {
89835,
},
["Menção Honrosa do Punho de Grito Infernal"] = {
89836,
},
["Hálito de Cenarius"] = {
89914,
},
["Indomável"] = {
108007,
109785,
109786,
},
["Chamado da Revoada Vermelha"] = {
90079,
},
["Capturar Fogo-fátuo"] = {
90114,
90156,
},
["Capa dos Criadores"] = {
90139,
},
["Florir"] = {
176160,
},
["Enviar Evento 27246"] = {
90283,
},
["Libertar Flamiguarda"] = {
90292,
},
["Destruir Arma"] = {
90332,
},
["Envenenar Suprimentos de Grãos"] = {
90417,
},
["Maré Súbita"] = {
278713,
},
["Gnomo de Corda"] = {
90523,
},
["Sininhos de Vento Kaldorei"] = {
91749,
},
["Rei Dourado"] = {
90621,
},
["Raposinha"] = {
90637,
},
["Bênção de Crepax"] = {
90679,
},
["Estandarte de Batalha dos Protetores de Baradin"] = {
90687,
},
["Estandarte de Batalha do Punho de Grito Infernal"] = {
90688,
},
["Seteiro da Mente"] = {
90842,
},
["Item - Efeito Secundário Poder Mágico"] = {
90848,
90897,
90990,
90993,
91048,
},
["Item - Acumulando Poder Mágico"] = {
90855,
},
["Chamado da Banshee"] = {
90976,
},
["Item - Efeito Secundário de Taxa de Aceleração"] = {
90886,
91142,
91822,
92044,
92125,
92343,
92350,
},
["Ampulheta da Bruxaria"] = {
90888,
},
["Fúria dos Terranos"] = {
90889,
},
["Item - Efeito Secundário Taxa de Acerto Crítico"] = {
90892,
92054,
92127,
92353,
144202,
},
["Beijo da Morte"] = {
336133,
},
["Tentáculos das Trevas"] = {
90899,
},
["Item - Efeito Secundário Poder Mágico Cumulativo"] = {
90943,
92326,
},
["Ventos Mortos"] = {
90986,
},
["Chegada dos Naarus"] = {
91752,
},
["Sofrimento Crescente"] = {
91003,
},
["Canção da Tristeza"] = {
90998,
},
["Item - Efeito Secundário Poder Mágico em Dn"] = {
91011,
92319,
},
["Poder da Alma"] = {
91019,
},
["Item - Efeito Secundário Maestria"] = {
91025,
92322,
},
["Item - Efeito Secundário Acumulando Poder Mágico"] = {
91031,
},
["Julgamento do Coração"] = {
91041,
92328,
},
["Evocar Mau'ari"] = {
91073,
},
["Item - Efeito Secundário Wandering DoT"] = {
91080,
},
["Posicionar Ogiva Nuclear de Bolso Goblínica"] = {
91085,
},
["Leviatã"] = {
91135,
179830,
},
["Sabedoria do Leviatã"] = {
91136,
},
["Item - Proc Versatility On Crit"] = {
91137,
},
["Lágrimas Purificadoras"] = {
91140,
},
["Canção da Chuva"] = {
91144,
},
["Item - Proc Versatility"] = {
91148,
91150,
91186,
92333,
146316,
},
["Alma Expansiva"] = {
91155,
},
["Item - Efeito Secundário Intelecto"] = {
91193,
146183,
},
["A Filha do Estalajadeiro"] = {
94719,
},
["Distintivo de Bravura de Ramkahen"] = {
91290,
},
["Casca de Ovo"] = {
91296,
91308,
},
["Sensação Estranha"] = {
193841,
},
["Item - Proc Stacking Versatility"] = {
91321,
92330,
},
["Ponto Cego"] = {
91322,
92331,
},
["Levantamento de Peso"] = {
91336,
},
["Item - Efeito Secundário Acumulando Força"] = {
91339,
91811,
},
["Bênção do Caçador de Maré"] = {
91340,
},
["Pequena Aranha Xistosa"] = {
91343,
},
["Lute!"] = {
91344,
},
["Favorito"] = {
91345,
},
["Polarização"] = {
91351,
91352,
},
["Item - Efeito Secundário Aceleração Quando Crítico"] = {
91353,
92056,
},
["Item - Efeito Secundário Força"] = {
91361,
91817,
92346,
146247,
146251,
},
["Encorajar"] = {
91365,
},
["Item - Efeito Secundário Força Ao Crít"] = {
91366,
91369,
},
["Destreza em Combate"] = {
91374,
91376,
},
["Oferecer Água"] = {
91400,
},
["Sobrecarga de Totem"] = {
91647,
},
["Fonte do Conhecimento"] = {
91743,
},
["Recebe a Bênção do Deus Antigo."] = {
91754,
},
["Sussurro"] = {
91756,
},
["Resistir à Transformação"] = {
91760,
},
["Forma de Fogo-fátuo"] = {
91771,
},
["Colocar Explosivos do Flintlocke"] = {
91787,
},
["Emoção da Vitória"] = {
91828,
},
["Item - Efeito Secundário Ativador de Acúmulo (5)"] = {
91833,
},
["Fúria Forjada"] = {
91836,
},
["Enviar Ping para Sinal de Fumaça"] = {
91957,
},
["Plantar Explosivos do Tique"] = {
91976,
},
["Cancelar Aura de Armadilha"] = {
92028,
},
["Poder de Concentração"] = {
92045,
},
["Arauto da Ruína"] = {
265162,
},
["Chave Final"] = {
92093,
},
["Item - Efeito Secundário Agilidade"] = {
92070,
146309,
146311,
148895,
148904,
},
["Ligeiro"] = {
92071,
},
["Graça"] = {
92090,
},
["Item - Efeito Secundário Acumulando Agilidade"] = {
92086,
92105,
},
["Graça do Arauto"] = {
92088,
},
["Item - Efeito Secundário Agilidade Quando Crítico"] = {
92095,
92097,
},
["Velocidade do Pensamento"] = {
92098,
92099,
},
["Item - Proc Increased Attack Power"] = {
92114,
},
["Enigma"] = {
92123,
},
["Talho Abrasador"] = {
1249338,
},
["Tempestade de Escaravelhos"] = {
92146,
},
["Tanque de Batalha Qiraji Ultramarinho"] = {
92155,
},
["Mentalmente Preparado"] = {
92162,
},
["Item - Efeito Secundário Taxa de Maestria"] = {
92164,
95878,
144204,
},
["Grande Fortitude"] = {
92172,
},
["Adaptação Carcinizada"] = {
92175,
},
["Blindagem de Chumbo"] = {
92185,
},
["Item - Efeito Secundário Armadura"] = {
92180,
},
["Fortitude Impressionante"] = {
92186,
92187,
1256126,
},
["Mestre de Espadas"] = {
92199,
92200,
},
["Duelista"] = {
92207,
},
["Item - Efeito Secundário Esquiva"] = {
92209,
},
["Memória da Invencibilidade"] = {
92213,
92357,
},
["Imagem de Imortalidade"] = {
92222,
},
["Corcel Espectral"] = {
92231,
},
["Item - Efeito Secundário Esquiva Abaixo de 35%"] = {
92234,
},
["Item - Efeito Secundário Maestria Abaixo de 35%"] = {
92236,
92356,
},
["Fita Arrasadora"] = {
92245,
},
["Item - Coletando Mana"] = {
92272,
},
["Kill Credit"] = {
156630,
228175,
314808,
331854,
345728,
369381,
369383,
372732,
},
["Pônei Inflável de Emergência"] = {
92317,
},
["Evocar Soldado Morto"] = {
92336,
},
["Evocar Bruto Morto"] = {
92337,
},
["Escudeiro de Guilda"] = {
92395,
92396,
},
["Arauto da Guilda"] = {
92397,
92398,
},
["Explosão de Vida"] = {
277667,
},
["Caldeirão da Batalha"] = {
92643,
92649,
},
["Grande Caldeirão da Batalha"] = {
92688,
92712,
},
["Frasco de Batalha"] = {
92679,
},
["Plantar Bomba da Ricket"] = {
92786,
},
["Chapéu Charmoso do Burgy Cordisnero"] = {
93095,
},
["Abraço da Luz"] = {
95216,
},
["Combater Moinhos"] = {
93225,
},
["Último Suspiro"] = {
93229,
},
["Chifre do Traidor"] = {
93248,
},
["Draco de Arenito"] = {
93326,
},
["Frasco das Areias"] = {
93328,
},
["Campeão de Ramkahen"] = {
93337,
},
["Campeão da Harmonia Telúrica"] = {
93339,
},
["Campeão dos Guardiões de Hyjal"] = {
93341,
},
["Campeão de Therazane"] = {
93347,
},
["Campeão do Clã Martelo Feroz"] = {
93368,
},
["Fechar Tesserato"] = {
93392,
},
["Atualizar Auras da Zona"] = {
93425,
305124,
},
["Voltar para Haleh"] = {
93445,
},
["XTzinho do Landro"] = {
93624,
},
["Suspensão da Execução"] = {
96988,
97145,
},
["Areias do Tempo"] = {
225124,
246822,
246874,
},
["Draco Mosqueado"] = {
93623,
},
["Fogueira Sinistra"] = {
93636,
},
["Aniquilador Kor'kron"] = {
93644,
},
["Sr. Fofinho"] = {
93739,
},
["Glória de Lanque"] = {
93749,
},
["Jaula de Pigmeus de Sullah"] = {
93753,
},
["Isca de Hiena"] = {
93770,
},
["Equalizar Ponto de Vista"] = {
93773,
},
["Almofada"] = {
93791,
},
["Campeão de Ventobravo"] = {
93795,
},
["Campeão de Altaforja"] = {
93805,
},
["Campeão de Darnassus"] = {
93806,
},
["Gerador de Arco-íris"] = {
203534,
},
["Campeão da Exodar"] = {
93811,
},
["Mosca-lume Pequeno"] = {
93813,
},
["Bolhas"] = {
93815,
437600,
},
["Campeão de Guilnéas"] = {
93816,
},
["Lambreta, a lesma"] = {
93817,
},
["Lagartizo"] = {
93818,
},
["Campeão de Gnomeregan"] = {
93821,
},
["Girassol Cantante"] = {
93823,
},
["Campeão de Orgrimmar"] = {
93825,
},
["Campeão Lançanegra"] = {
93827,
},
["Campeão de Luaprata"] = {
93828,
},
["Campeão Borraquilha"] = {
93830,
},
["Lanterna Encantada"] = {
93836,
93841,
},
["Lâmpada Mágica"] = {
93837,
93843,
},
["Geodo de Elemêntio"] = {
93838,
},
["Atualizar Auras da Zona e Mudança de Fase"] = {
105815,
},
["Dummy Self"] = {
294870,
},
["Abelhas!"] = {
441135,
},
["Mortezinho"] = {
94070,
},
["Campeão do Clã Presa do Dragão"] = {
94158,
},
["Frasco de Água Corrente"] = {
94160,
105693,
},
["Agrilhoar Camelo"] = {
94428,
},
["Campeão da Cidade Baixa"] = {
94462,
},
["Campeão do Penhasco do Trovão"] = {
94463,
},
["Condensador Eletrostático"] = {
94559,
},
["Dança da Espada"] = {
94690,
},
["Rasgatripa de Elemêntio"] = {
94718,
},
["Esmaga-mentes de Elemêntio Forjado"] = {
94732,
},
["Tragada do Senhor do Fogo"] = {
94826,
},
["Disfarce de Ovo"] = {
95035,
},
["Visão Além do Alcance"] = {
95061,
},
["Filho de Rhea"] = {
95185,
},
["Encolhedor do Tacachave"] = {
95227,
},
["Potente de Agilidade"] = {
95471,
},
["Estômago do Devorador"] = {
95879,
},
["+3 Mineração"] = {
95521,
},
["Limite de Fim de Medo Aumentado"] = {
95677,
},
["Topázio Incandescente Obstinado"] = {
95754,
},
["Topázio Incandescente Luzidio"] = {
95755,
},
["Topázio Incandescente Resplandecente"] = {
95756,
},
["Lunisquito"] = {
95786,
95909,
247429,
},
["Ragnarinho"] = {
95787,
},
["Limpador de Doce"] = {
95853,
},
["Abrindo Baú da Horda Afundado"] = {
95864,
},
["Raio em Garrafa"] = {
95870,
},
["Ímã de Meteoro"] = {
95871,
},
["Chamas Imortais"] = {
95872,
},
["Palavras Calcinantes"] = {
95874,
235007,
},
["Desfibrilado"] = {
95875,
},
["Canção de La-la"] = {
95877,
},
["Relógio do Emissário"] = {
95880,
},
["Dádiva de Omarion"] = {
95881,
},
["Mandíbula de Sublorde"] = {
95882,
},
["Agente Extintor"] = {
95964,
96022,
},
["Alimentar Filhote de Sabre-do-inverno"] = {
95968,
95994,
},
["Evocar Tigrinho de Hibérnia"] = {
95971,
},
["+12 Pesca"] = {
96043,
},
["Montar Brinquedo de Sabre-do-inverno"] = {
96048,
},
["Arremessar Brinquedo de Sabre-do-inverno"] = {
96059,
},
["Alimentado"] = {
96087,
123803,
},
["Sifonar Óleo"] = {
96107,
},
["Acionar Dispositivo Salva-vidas"] = {
96125,
},
["Focinhudo Escaldante"] = {
96133,
},
["Aumento de Alcance das Raízes"] = {
96148,
},
["Casca de Ovo Corrompido"] = {
96173,
},
["Esmeralda Onírica Vívida"] = {
96226,
},
["Inscrição Maior de Intelecto Feroz"] = {
96249,
},
["Inscrição Maior de Força Feroz"] = {
96250,
},
["Inscrição Maior de Agilidade Feroz"] = {
96251,
},
["Diamante Umbraspírito Ágil"] = {
96255,
},
["Diamante Umbraspírito Reverberante"] = {
96256,
},
["Diamante Umbraspírito Abrasador"] = {
96257,
},
["+1 Pesca"] = {
96285,
},
["Linha de Pesca Reforçada"] = {
96286,
},
["Medalhão Assombrado de Kalytha"] = {
96312,
},
["Pedra de Regresso do Herói"] = {
96333,
},
["Pedra de Regresso do Veterano"] = {
96334,
},
["Evocar Facilitador de Aceiro"] = {
96352,
},
["Rédeas à Prova de Fogo"] = {
96354,
},
["Raptor Razzashi Armadurado"] = {
96491,
},
["Pantera Zulian Veloz"] = {
96499,
},
["Falcodrago Amani"] = {
96503,
},
["Olhos de Cobra"] = {
275846,
},
["Panterinha"] = {
96571,
},
["Mundo Espiritual"] = {
155161,
},
["Fogo Indômito"] = {
288755,
398872,
432445,
433356,
},
["Arremessar Veneno"] = {
196039,
},
["Lichzinho do Landro"] = {
96817,
},
["Filhote de Sabre-da-noite"] = {
96819,
},
["Kit com 2 Pipas de Dragão"] = {
96864,
97584,
},
["Fogo Focalizado"] = {
278531,
},
["Peso de uma Pena"] = {
96879,
97117,
},
["Reserva Equilibrada"] = {
96880,
},
["Capacitor de Relâmpagos de Pulso Variável"] = {
96887,
97119,
},
["Vitória"] = {
96908,
97121,
},
["Fome Incontrolável"] = {
96910,
97126,
},
["Casca de Tuga"] = {
96919,
},
["Aparato de Khaz'goroth"] = {
96924,
},
["Bênção de Khaz'goroth"] = {
96934,
97127,
},
["Tear do Destino"] = {
96947,
97130,
},
["Foco Necromântico"] = {
96963,
97132,
},
["Olho do Poder Fulgurante"] = {
96967,
97137,
},
["Reestabilizador Matricial"] = {
96976,
97138,
},
["Instrumento da Aceleração"] = {
96981,
97143,
},
["Marca do Senhor do Fogo"] = {
97007,
97146,
},
["Quintessência Abrasadora"] = {
97008,
97176,
},
["Antiga Semente Petrificada"] = {
97009,
97177,
},
["Essência da Chama Eterna"] = {
97010,
97179,
},
["Cajado do Guardião"] = {
97012,
},
["Comer Cone de Frio"] = {
97020,
97602,
},
["Máscara de Elfa Sangrenta"] = {
97026,
},
["Máscara de Elfo Sangrento"] = {
97030,
},
["Máscara de Draenaia"] = {
97033,
},
["Máscara de Draenei"] = {
97034,
},
["Máscara de Anã"] = {
97035,
},
["Máscara de Anão"] = {
97054,
},
["Máscara de Gnomida"] = {
97055,
},
["Máscara de Gnomo"] = {
97056,
},
["Máscara de Goblina"] = {
97057,
},
["Máscara de Goblin"] = {
97058,
},
["Máscara de Humana"] = {
97059,
},
["Máscara de Humano"] = {
97061,
},
["Máscara de Elfa Noturna"] = {
97062,
},
["Máscara de Elfo Noturno"] = {
97063,
},
["Máscara de Orquisa"] = {
97096,
},
["Máscara de Orc"] = {
97097,
},
["Máscara de Taurena"] = {
97107,
},
["Máscara de Tauren"] = {
97108,
},
["Máscara de Trolesa"] = {
97109,
},
["Máscara de Troll"] = {
97111,
},
["Máscara de Morta-viva"] = {
97112,
},
["Máscara de Morto-vivo"] = {
97113,
},
["Máscara de Worgenin"] = {
97115,
},
["Máscara de Worgen"] = {
97116,
},
["Máscara de Murloc Fêmea"] = {
97150,
},
["Máscara de Murloc Macho"] = {
97159,
},
["Máscara de Naga Fêmea"] = {
97162,
},
["Máscara de Naga Macho"] = {
97163,
},
["Máscara de Ogra"] = {
97165,
},
["Máscara de Ogro"] = {
97166,
},
["Máscara de Vraikal Fêmea"] = {
97167,
},
["Máscara de Vraikal Macho"] = {
97169,
},
["Pena da Rainha-pássaro"] = {
97241,
97324,
},
["Campeão da Guilda"] = {
97340,
97341,
},
["HMC - Test Spell"] = {
97343,
},
["Hipogrifo Protetor das Chamas"] = {
97359,
},
["Poste de Amarração do Grupo de Guerra"] = {
97394,
},
["Falcão de Fogo Puro-sangue"] = {
97493,
},
["Falcão de Fogovil"] = {
97501,
},
["Bênção de Aessina"] = {
97517,
},
["Ouro de Tolo"] = {
97555,
},
["Falcão de Fogo Corrompido"] = {
97560,
},
["Raptor Selvagem"] = {
97581,
},
["Tigrinho de Hibérnia"] = {
97638,
},
["Pomada Encantada"] = {
97670,
},
["Olho Atemporal"] = {
97708,
},
["Raptinho Batecauda"] = {
97779,
},
["Tocado pelo Caos"] = {
1264426,
},
["[DND] Mestre do Ringue"] = {
97866,
},
["Pernas"] = {
98079,
},
["Arremessar Rato"] = {
98181,
},
["Urso de Batalha Amani"] = {
98204,
},
["Tem Rato"] = {
98208,
},
["Isca de Rato"] = {
157933,
},
["O Remédio Amargo"] = {
98261,
},
["Fome Ardente"] = {
364454,
},
["[DND] Tem as Botas do Martelo Cruel"] = {
98356,
},
["Cabeça Decepada de Pinazul"] = {
98414,
},
["Chifre de Bebida Vraikal"] = {
98444,
},
["Aprisionado em Âmbar"] = {
98445,
},
["Tambores da Guerra Assombrados"] = {
98447,
},
["Termômetro de Dholo"] = {
98511,
},
["Pterrorzinho"] = {
98571,
},
["Estatueta Vodu"] = {
98587,
},
["Coletar Essência da Asa Etérea"] = {
98592,
},
["Mata-passarinho"] = {
98628,
},
["Ovo de Falcão de Fogo"] = {
98638,
},
["Caixa Gorjeante"] = {
98681,
},
["Cavalo-marinho Dominado"] = {
98718,
},
["Guardião Alado"] = {
98727,
},
["Guardiãozinho Alado"] = {
98736,
},
["Flutuador de Vidro para Pesca"] = {
98849,
},
["Anel do Castigador"] = {
98921,
},
["Evocar Balão Verde"] = {
99104,
},
["Chama Cauterizante"] = {
405068,
405098,
},
["Evocar Balão Amarelo"] = {
99159,
},
["Druida das Chamas"] = {
99245,
},
["Druida da Chama"] = {
99246,
},
["Pedregulho Derretido"] = {
402380,
402436,
402442,
402449,
},
["Alimentar Bicho-da-seda"] = {
99294,
},
["Oferecer Costelas"] = {
99307,
},
["Cozinhar Costelas"] = {
99309,
},
["Isca de Verme Carniceiro"] = {
99315,
},
["Filetar Bagre Gigante"] = {
99334,
},
["Fome"] = {
129812,
},
["Descontrole"] = {
335282,
},
["Restauração Crepuscular"] = {
339547,
},
["Mostrar Jovem Ferroqueixo"] = {
99429,
},
["Alimente o Sapujo"] = {
99431,
},
["Isca de Grimnur"] = {
99435,
},
["Filetar Bagre-cego"] = {
99438,
},
["Protetores de Mão de Elemêntio Eterno"] = {
99440,
},
["Manoplas da Chama Sagrada"] = {
99441,
},
["Luvas de Fogo de Dragão"] = {
99443,
},
["Luvas das Chamas Impiedosas"] = {
99445,
},
["Garras do Mal"] = {
99446,
},
["Luvas da Lua Divinas"] = {
99447,
},
["Guantes da Realidade Alterada"] = {
99448,
},
["Meias-luvas Infernais de Dom Tayo"] = {
99449,
},
["Coturnos dos Senhores Poderosos"] = {
99452,
},
["Botas Espelhadas"] = {
99453,
},
["Botas de Elemêntio Forjadas em Brasa"] = {
99454,
},
["Escarpes de Escama Terrana"] = {
99455,
},
["Palmilhas do Fogo Extinto"] = {
99456,
},
["Botinas do Ofício"] = {
99457,
},
["Ladrinas Etéreas"] = {
99458,
},
["Botas do Sonho Eterno"] = {
99459,
},
["Botas da Chama Negra"] = {
99460,
},
["Criar Iscomática Gnômica"] = {
99474,
},
["Oferecer Rações"] = {
99479,
},
["Abrir Pinha de Mulgore"] = {
99500,
},
["Arremessar Sapo"] = {
99508,
},
["Simular Presença da Aliança"] = {
99511,
},
["Assar Pão Condimentado de Mulgore"] = {
99512,
},
["Hipogrifinho Cenariano"] = {
99578,
},
["Lançador de Esquilos do Flintlocke"] = {
99623,
100587,
},
["Cancelar Ver Invis"] = {
99648,
},
["Fura-miolo"] = {
99652,
},
["Lâmina Enfeitiçada de Elemêntio Magistral"] = {
99653,
},
["Martelo de Elemêntio Forjado a Luz"] = {
99654,
},
["Escalpelador com Gume de Elemêntio"] = {
99655,
},
["Defensora de Feitiços de Pírio"] = {
99656,
},
["Guardião Inquebrantável"] = {
99657,
},
["Lâmina Mortal de Elemêntio Magistral"] = {
99658,
},
["Cadeira de Cogumelo"] = {
99659,
},
["Ceifador do Caçador de Bruxas"] = {
99660,
},
["Ursinho de Hyjal"] = {
99663,
},
["Açoitadeira Carmesim"] = {
99668,
},
["Hora do Jantar"] = {
335105,
},
["Chamado de Mylune"] = {
99732,
},
["Homenzinho de Palha"] = {
99767,
},
["Lançar Tora"] = {
99915,
193346,
203689,
400788,
},
["Fantasia de Aboborito"] = {
99976,
},
["Tatu-bomba"] = {
131650,
},
["Trampolim"] = {
99985,
},
["Dummy"] = {
279418,
},
["Aura de Animado"] = {
100309,
},
["Familiar Felino"] = {
100330,
},
["Corcel de Guerra Cruel"] = {
100332,
},
["Lobo de Guerra Cruel"] = {
100333,
},
["Canção Festiva"] = {
100343,
},
["Comida Generosa"] = {
100365,
100374,
100376,
100379,
},
["Evocar Poço Lunar"] = {
100612,
},
["Foco de Fogaça Descarregado"] = {
100463,
},
["Foco de Riólito Descarregado"] = {
100464,
},
["Foco Quitinoso Descarregado"] = {
100465,
},
["Foco de Pedra Incandescente Descarregado"] = {
100466,
},
["Colocar Foco de Riólito Descarregado"] = {
100475,
},
["Colocar Foco de Pedra Incandescente Descarregado"] = {
100488,
},
["Colocar Foco Quitinoso Descarregado"] = {
100489,
},
["Colocar Foco de Fogaça Descarregado"] = {
100491,
},
["Abrir Portal de Fogo"] = {
100528,
101067,
101068,
101069,
},
["Tarecgosinha"] = {
100576,
},
["Algibeira do Escriba Real"] = {
100583,
},
["Bolsa de Gemas de Seda Luxuosa"] = {
100585,
},
["Bolsa de Mineração Triplamente Reforçada"] = {
100586,
},
["Frenesi Predatório"] = {
278529,
},
["Caixote Sinistro"] = {
100684,
},
["Esburacadora de Alto Impacto"] = {
100687,
},
["Crédito por Pegar Arma"] = {
100706,
},
["Main Hand Weapon Equipped Credit"] = {
100707,
},
["Comenda Oficial de Guilnéas"] = {
100764,
},
["Comenda Oficial de Borraquilha"] = {
100765,
},
["Colecionador de Troféus"] = {
100775,
},
["Aura do Sussurro do Mestre"] = {
100785,
},
["Aura do Sussurro do Mestre II"] = {
100873,
},
["8º Aniversário do WoW"] = {
100951,
},
["Pônei de Barrica"] = {
100959,
},
["Tiqueteco"] = {
100970,
},
["Ira de Tarecgosa"] = {
101056,
},
["Aura do Sussurro do Mestre FINAL"] = {
101151,
},
["Medalhão de Leyara"] = {
101184,
},
["Draco do Crepúsculo do Gladiador Cruel"] = {
101282,
},
["Marcar Missão"] = {
431124,
431126,
431127,
},
["Kaliri Brilhante"] = {
101424,
},
["Evocar Águas Derramadas"] = {
101492,
},
["Baiacu Roxo"] = {
101493,
},
["Estrela-do-mar de Arremesso"] = {
101498,
},
["Criar Estrela-do-mar de Arremesso"] = {
101500,
},
["Golpes Carregados"] = {
101515,
},
["Garrachama de Alysrazor"] = {
101542,
},
["Chute Voador da Serpente"] = {
373231,
397680,
397683,
397686,
},
["Andareia Veloz"] = {
101573,
},
["Curtindo uma Gelada"] = {
101582,
},
["Trampolim MII"] = {
101586,
},
["Armadura de Perna de Couro Dracônico"] = {
101598,
101599,
},
["Murkablo"] = {
101606,
},
["Pancada-no-Gnoll!"] = {
101612,
},
["Forma de Tarecgosa"] = {
101641,
407555,
},
["Arremesso de argolas"] = {
102058,
},
["Macaco de Negraluna"] = {
101733,
},
["Cordierita do Geodomo Rígida"] = {
101735,
},
["Cordierita do Geodomo Tempestuosa"] = {
101740,
},
["Cordierita do Geodomo Rutilante"] = {
101741,
},
["Cordierita do Geodomo Sólida"] = {
101742,
},
["Peridoto Élfico Fumê"] = {
101743,
},
["Peridoto Élfico Perfurante"] = {
101744,
},
["Peridoto Élfico Relampejante"] = {
101745,
},
["Peridoto Élfico do Sensei"] = {
101746,
},
["Peridoto Élfico Infuso"] = {
101747,
},
["Peridoto Élfico Zen"] = {
101748,
},
["Peridoto Élfico Balanceado"] = {
101749,
},
["Peridoto Élfico Vívido"] = {
101750,
},
["Peridoto Élfico Turvo"] = {
101751,
},
["Peridoto Élfico Radiante"] = {
101752,
},
["Peridoto Élfico Estilhaçado"] = {
101753,
},
["Peridoto Élfico Energizado"] = {
101754,
},
["Peridoto Élfico Serrilhado"] = {
101755,
},
["Desenho: Peridoto Élfico Régio"] = {
101756,
},
["Peridoto Élfico Vigoroso"] = {
101757,
},
["Peridoto Élfico Ligeiro"] = {
101758,
},
["Peridoto Élfico Pujante"] = {
101759,
},
["Peridoto Élfico Estável"] = {
101760,
},
["Coral-lava Mortal"] = {
101761,
},
["Coral-lava Esmerado"] = {
101762,
},
["Coral-lava Potente"] = {
101763,
},
["Coral-lava Inscrito"] = {
101764,
},
["Coral-lava Polido"] = {
101765,
},
["Coral-lava Resoluto"] = {
101766,
},
["Coral-lava Impávido"] = {
101767,
},
["Coral-lava do Campeão"] = {
101768,
},
["Coral-lava Hábil"] = {
101769,
},
["Coral-lava Maléfico"] = {
101770,
},
["Coral-lava Temerário"] = {
101771,
},
["Coral-lava Tenaz"] = {
101772,
},
["Coral-lava Proficiente"] = {
101773,
},
["Coral-lava Afiado"] = {
101774,
},
["Coral-lava Ardiloso"] = {
101775,
},
["Coral-lava de Qualidade"] = {
101776,
},
["Coral-lava Habilidoso"] = {
101777,
},
["Coral-lava Luzidio"] = {
101778,
},
["Coral-lava Tênue"] = {
101779,
},
["Coral-lava Obstinado"] = {
101780,
},
["Coral-lava Esplêndido"] = {
101781,
},
["Coral-lava Resplandecente"] = {
101782,
},
["Espinélio Sombrio Irisado"] = {
101783,
},
["Espinélio Sombrio Preciso"] = {
101784,
},
["Espinélio Sombrio Velado"] = {
101785,
},
["Espinélio Sombrio Retaliador"] = {
101786,
},
["Espinélio Sombrio Cinzelado"] = {
101787,
},
["Espinélio Sombrio Misterioso"] = {
101788,
},
["Espinélio Sombrio Purificado"] = {
101789,
},
["Espinélio Sombrio Cambiante"] = {
101790,
},
["Espinélio Sombrio do Guardião"] = {
101791,
},
["Espinélio Sombrio Eterno"] = {
101792,
},
["Espinélio Sombrio do Defensor"] = {
101793,
},
["Espinélio Sombrio Soberano"] = {
101794,
},
["Granada Régia Delicada"] = {
101795,
},
["Granada Régia Exata"] = {
101796,
},
["Granada Régia Brilhante"] = {
101797,
},
["Granada Régia Dardejante"] = {
101798,
},
["Granada Régia Vistosa"] = {
101799,
},
["Luminita Lisa"] = {
101800,
},
["Luminita Sutil"] = {
101801,
},
["Luminita Veloz"] = {
101802,
},
["Luminita Fraturada"] = {
101803,
},
["Luminita Mística"] = {
101804,
},
["Tomo da Descoberta"] = {
101805,
},
["Draco do Crepúsculo do Gladiador Inclemente"] = {
101821,
},
["Consertar Tonque Danificado"] = {
101838,
},
["Criar Ferradura"] = {
101845,
},
["Colocar Ferradura na Bebê"] = {
101847,
},
["Moer Plantas Exóticas"] = {
101863,
},
["Inscrever Previsão do Malaby"] = {
101868,
},
["Confeccionar Prêmio de Negraluna"] = {
101874,
},
["Curar Trabalhador Ferido"] = {
101883,
},
["Calças do Reparador do Mundo"] = {
101920,
},
["Culotes da Magmoto"] = {
101921,
},
["Braça-sonhos da Luz"] = {
101922,
},
["Braçadeiras do Poder Insubjugável"] = {
101923,
},
["Coxotes de Pírio do Mal Purificado"] = {
101924,
},
["Coxotes do Destruidor Implacável"] = {
101925,
},
["Alicerces da Coragem"] = {
101928,
},
["Braçadeiras do Redentor de Almas"] = {
101929,
},
["Braçadeiras da Força Destrutiva"] = {
101931,
},
["Braceletes da Guarda Titânica"] = {
101932,
},
["Perneiras do Campeão da Natureza"] = {
101933,
},
["Perneiras de Mortescama"] = {
101934,
},
["Perneiras Laminumbra"] = {
101935,
},
["Perneiras da Terra Fendida"] = {
101936,
},
["Braçadeiras da Serenidade Fluida"] = {
101937,
},
["Munhequeiras de Mortescama Trovejantes"] = {
101939,
},
["Munhequeiras Laminumbra"] = {
101940,
},
["Braçadeiras do Caçador-assassino"] = {
101941,
},
["Balão da Aliança"] = {
101986,
},
["Fazer Lunamora Espumante"] = {
101988,
},
["Balão da Horda"] = {
101989,
},
["Hastear Estandarte de Negraluna"] = {
101992,
},
["Confeccionar Estandarte de Negraluna"] = {
101993,
},
["Rãs Empanadas"] = {
102050,
},
["Cozinhar Rã Crocante"] = {
102053,
},
["Evocar Ar Vivo"] = {
106299,
},
["Criar \"Gema\" Brilhante"] = {
102221,
},
["Procurando"] = {
381410,
},
["Capeta Gregário"] = {
102317,
},
["Marcado!"] = {
264919,
},
["Moa Veloz da Floresta"] = {
102346,
},
["Primavestruz Ligeiro"] = {
102349,
},
["Moamor Veloz"] = {
102350,
},
["Escaravelho da Areia"] = {
102353,
},
["Disfarce de Ogro-mago Vermelho"] = {
102362,
},
["Sarcófago Espúrio"] = {
102365,
},
["Couro Brumaculado"] = {
102366,
},
["Cuspir Sidra"] = {
102375,
},
["Camelo Branco de Montaria"] = {
102488,
},
["Hipogrifo Corrompido"] = {
102514,
},
["Flecha do Tempo"] = {
102658,
},
["Rosário da Luz"] = {
102661,
110008,
203691,
},
["Dádiva Repulsiva"] = {
102663,
109908,
},
["Broche de Varo'then"] = {
102665,
},
["Véu de Mentiras"] = {
102666,
},
["Força da Coragem"] = {
102775,
},
["Evasiva da Cobra"] = {
102778,
},
["Maestria da Vivacidade"] = {
102776,
},
["Agilidade do Tigre"] = {
102743,
},
["Aceleração do Mangusto"] = {
102745,
102777,
},
["Espírito da Sabedoria"] = {
102780,
},
["Intelecto do Sábio"] = {
102779,
},
["Corrupção do Asa da Morte"] = {
102797,
},
["No Tumulto"] = {
102953,
},
["Tartaruga de Negraluna"] = {
103074,
},
["Balão de Negraluna"] = {
103076,
140218,
},
["Urso Dançante de Negraluna"] = {
103081,
},
["Coagir o Espírito da Água"] = {
103116,
},
["Pelotinho"] = {
103125,
},
["Enchendo Barril"] = {
103126,
},
["Cavalo da Montanha"] = {
103195,
},
["Cavalo Veloz da Montanha"] = {
103196,
},
["Evocar Dinamite Improvisada"] = {
103205,
},
["Update Zone Auras, Phase Shift, and Interactions"] = {
103261,
},
["Ativar Distribuidor de Módulos Teleguiados"] = {
103366,
},
["Tonque de Negraluna"] = {
103544,
},
["Zepelim de Negraluna"] = {
103549,
},
["Pônei-marinho"] = {
103588,
},
["Purificado"] = {
310362,
},
["Magiataque"] = {
109888,
},
["Golpe Duplo"] = {
384157,
},
["Fogos de Artifício de Negraluna"] = {
103740,
},
["Crepúsculo"] = {
243499,
},
["Dose Dupla"] = {
273007,
},
["Criar Fragmento Etéreo"] = {
103850,
},
["Chapa Quente Craniana"] = {
103977,
},
["Lanterna Lunar"] = {
104047,
},
["Lanterna do Festival"] = {
104049,
},
["Lançar Veneno de Kiryn"] = {
104238,
},
["Efeito da Planta Alcoolofóbica"] = {
104244,
},
["Bife de Tigre na Brasa"] = {
104298,
},
["Peixe das Flores Eternas"] = {
104299,
},
["Costela ao Camarão com Pimenta do Reino"] = {
104300,
},
["Cenouras Salteadas"] = {
104301,
},
["Fritada do Vale"] = {
104302,
},
["Bifum Névoa Marinha"] = {
104303,
},
["Sopa de Névoa Rodopiante"] = {
104304,
},
["Tartaruga na Brasa"] = {
104305,
},
["Ensopado de Peixe Mogu"] = {
104306,
},
["Bolinho de Camarão"] = {
104307,
},
["Salmão Espírito de Fogo"] = {
104308,
},
["Surpresa de Caranguejo ao Vapor"] = {
104309,
},
["Assado de Ave Selvagem"] = {
104310,
},
["Travessa de Dois Peixes"] = {
104311,
},
["Rolinhos Primavera Chuan Tian"] = {
104312,
},
["Elevado de Esquiva"] = {
104385,
},
["Superintelecto"] = {
104389,
},
["Superarmadura"] = {
104392,
},
["Atributos Gloriosos"] = {
104395,
},
["Maior de Proteção"] = {
104401,
},
["Superior de Acerto Crítico"] = {
104404,
},
["Maior de Precisão"] = {
104408,
},
["Velocidade Embaçada"] = {
104409,
},
["Passo do Pandaren"] = {
104414,
},
["Superior de Aceleração"] = {
104417,
},
["Superforça"] = {
104419,
},
["Superior de Maestria"] = {
104420,
},
["Canção do Vento"] = {
104425,
},
["Espírito de Jade"] = {
104427,
},
["Força Elemental"] = {
104430,
},
["Aço Inquieto"] = {
104434,
},
["Colosso"] = {
104440,
},
["Canção do Rio"] = {
104442,
},
["Deciframento"] = {
104581,
},
["Chamado do Mago Espiritual"] = {
104596,
},
["Arremessar Garrafa Espiritual"] = {
104737,
},
["Cerveja Torpe"] = {
104895,
},
["Banquete Pandarênico"] = {
104958,
105190,
},
["Meditar"] = {
104973,
},
["Laço de Panda Vermelho"] = {
104962,
},
["Evocar Elemental"] = {
267535,
},
["Ódio Calcinante"] = {
444410,
},
["Leopardinho de Negraluna"] = {
105122,
},
["Espelho da Visão Verdadeira"] = {
105147,
},
["Grande Banquete Pandarênico"] = {
105193,
105194,
},
["Birita"] = {
105222,
},
["Balão Verde"] = {
105228,
},
["Balão Amarelo"] = {
105229,
},
["Tempestade Congelada"] = {
278487,
},
["Laço do Rancheiro"] = {
105355,
},
["Conduto de Raio"] = {
275388,
},
["Orquídeas Purificando"] = {
105383,
},
["Óleo Eletrificado"] = {
105406,
},
["Colocar Armadilha"] = {
105447,
189038,
},
["Caixa Aberta"] = {
105518,
},
["Entregar Sementes de Lótus"] = {
105553,
},
["Pedra do Alquimista Zen"] = {
105574,
},
["Beber"] = {
113703,
192001,
192128,
201312,
215753,
225738,
227227,
236393,
236817,
236819,
236820,
236823,
236824,
236825,
236826,
236827,
236879,
274913,
274914,
303634,
303680,
314646,
348436,
},
["Frasco do Alquimista"] = {
105617,
},
["Xamã Carranco"] = {
105633,
},
["Elixir do Hozen Louco"] = {
105682,
},
["Elixir da Paz"] = {
105685,
},
["Estandarte de Theramore"] = {
129624,
},
["Mordida de Vermingue"] = {
105697,
},
["Poção de Concentração"] = {
105701,
},
["Poção da Serpente de Jade"] = {
105702,
},
["Poção Aguanegra"] = {
105707,
},
["Furto de Tempo"] = {
246834,
},
["Inicializar Sinal de Fumaça"] = {
105960,
},
["Lançar Pescador Goblin"] = {
105999,
},
["Grogue de Nazgrim"] = {
106243,
},
["Lançar Nabo Pintado de Laranja"] = {
106263,
},
["Curtindo Pandária adoidado: Evocar Li Li"] = {
106276,
},
["Coletando Água Barrenta"] = {
106318,
},
["Escuridão Iminente"] = {
1253327,
},
["Explosão de Cerveja"] = {
239177,
},
["Evasivo"] = {
315607,
315608,
315609,
},
["Abraço do Destruidor"] = {
107082,
},
["Corcel de Tyrael"] = {
107203,
},
["Neblina de Ódio"] = {
273262,
},
["Sugar Energia"] = {
406981,
},
["Rolamento"] = {
361138,
427026,
436457,
439082,
},
["Grifo Espectral"] = {
107516,
},
["Mantícora Espectral"] = {
107517,
},
["Diamante Primevo Ágil"] = {
107753,
},
["Diamante Primevo Austero"] = {
107754,
},
["Diamante Primevo Flamejante"] = {
107756,
},
["Diamante Primevo Destrutivo"] = {
107757,
},
["Diamante Primevo Fulgente"] = {
107758,
},
["Diamante Primevo Incandescente"] = {
107759,
},
["Diamante Primevo Enigmático"] = {
107760,
},
["Diamante Primevo Eterno"] = {
107762,
},
["Diamante Primevo Lépido"] = {
107763,
},
["Diamante Primevo Melancólico"] = {
107764,
},
["Diamante Primevo Impassivo"] = {
107765,
},
["Diamante Primevo Poderoso"] = {
107766,
},
["Diamante Primevo Reverberante"] = {
107767,
},
["Diamante Primevo Revitalizante"] = {
107768,
},
["Lançar Fogos de Artifício"] = {
336211,
},
["Item - Dragon Soul - Efeito Secundário - Agi Melee 1H Axe"] = {
107786,
},
["Item - Dragon Soul - Proc - Int Versatile Staff"] = {
107805,
},
["Item - Dragon Soul - Efeito Secundário - Str Melee 2H Sword"] = {
107810,
},
["Item - Dragon Soul - Efeito Secundário - Agi Ranged Gun"] = {
107822,
},
["Item - Dragon Soul - Proc - Agi Melee Polearm"] = {
107824,
},
["Item - Dragon Soul - Efeito Secundário - Int Hit Dagger"] = {
107832,
},
["Item - Dragon Soul - Efeito Secundário - Int Spirit Mace 1H"] = {
107836,
},
["Draco Fulgurante"] = {
107842,
},
["Precursor do Crepúsculo"] = {
107844,
},
["Aia da Mãe da Vida"] = {
107845,
},
["Rabugento"] = {
186299,
},
["Item - Dragon Soul - Proc - Str Tank Sword"] = {
107895,
},
["Sombra"] = {
107905,
246105,
},
["Ágil"] = {
107947,
109714,
109715,
},
["Poder Extremo"] = {
107948,
109791,
109792,
},
["Força Titânica"] = {
107949,
109746,
109747,
},
["Esquivo"] = {
107951,
109778,
109779,
},
["Item - Dragon Soul Stacking Agility Trinket"] = {
107961,
109718,
109720,
},
["Item - Dragon Soul Stacking Healer Trinket"] = {
107963,
109812,
109814,
},
["Item - Dragon Soul Stacking Strength Trinket"] = {
107967,
109749,
109751,
},
["Item - Dragon Soul Stacking Dodge Trinket"] = {
107969,
109781,
109783,
},
["Item - Dragon Soul Stacking Caster Trinket"] = {
107971,
109794,
109796,
},
["Redemoinho Voraz"] = {
107998,
109753,
109755,
},
["Bem na Hora"] = {
108002,
109823,
109826,
},
["Arpão"] = {
377081,
},
["Encantar Arma - Ninja (Versão de Teste)"] = {
108115,
},
["Regar Plantas"] = {
108129,
},
["Garra de Sanguinávido"] = {
374050,
397268,
397269,
397270,
},
["Pacto Sombrio"] = {
441744,
441745,
},
["Desespero"] = {
202863,
},
["Libertar Caça-mariposa"] = {
108811,
},
["Arremessar Mantra"] = {
108863,
},
["Dragonete Pandaren"] = {
109078,
},
["Mira da Ruína do Lorde Bombington"] = {
109086,
},
["Mira Espelhada"] = {
109093,
},
["Barril de Pólvora do Arrombador"] = {
109094,
},
["Tubarão Terrestre G91"] = {
124199,
},
["Off Hand Weapon Equipped Credit"] = {
109239,
},
["Máscara da Dúvida"] = {
109705,
148365,
},
["Item - Dragon Soul - Proc - Str Tank Sword LFR"] = {
109829,
},
["Item - Dragon Soul - Proc - Str Tank Sword Heroic"] = {
109832,
},
["Item - Dragon Soul - Proc - Str Melee 2H Sword LFR"] = {
109839,
},
["Item - Dragon Soul - Proc - Str Melee 2H Sword Heroic"] = {
109841,
},
["Item - Dragon Soul - Proc - Int Versatile Staff LFR"] = {
109843,
},
["Item - Dragon Soul - Proc - Int Versatile Staff Heroic"] = {
109846,
},
["Item - Dragon Soul - Proc - Int Spirit Mace 1H LFR"] = {
109848,
},
["Item - Dragon Soul - Proc - Int Spirit Mace 1H Heroic"] = {
109850,
},
["Item - Dragon Soul - Proc - Int Hit Dagger LFR"] = {
109853,
},
["Item - Dragon Soul - Proc - Int Hit Dagger Heroic"] = {
109855,
},
["Item - Dragon Soul - Proc - Agi Ranged Gun LFR"] = {
109857,
},
["Item - Dragon Soul - Proc - Agi Ranged Gun Heroic"] = {
109859,
},
["Item - Dragon Soul - Proc - Agi Melee Polearm LFR"] = {
109862,
},
["Item - Dragon Soul - Proc - Agi Melee Polearm Heroic"] = {
109865,
},
["Item - Dragon Soul - Proc - Agi Melee 1H Axe LFR"] = {
109866,
},
["Item - Dragon Soul - Proc - Agi Melee 1H Axe Heroic"] = {
109873,
},
["Aquafogo de Negraluna"] = {
109933,
185562,
},
["Geodo Cristalino"] = {
109946,
},
["Geodo Revestido de Elemêntio"] = {
109947,
},
["Geodo Perfeito"] = {
109948,
},
["Revelar as Sombras"] = {
109954,
},
["Mestre da Luta Livre"] = {
109996,
},
["Insígnia de Luta Livre"] = {
109995,
},
["Chama da Vigia de Zhu"] = {
110027,
},
["Alma dos Aspectos"] = {
110029,
},
["Experimento 12-B"] = {
110039,
},
["Coração dos Aspectos"] = {
110051,
},
["Queda"] = {
226812,
},
["Colocar Máscara"] = {
110169,
110697,
115092,
},
["Corda de Seda"] = {
110171,
},
["Lâminas com Peso Extra"] = {
110211,
},
["Semente Misteriosa (DND)"] = {
110366,
},
["Criar Pincel de Gavião"] = {
110434,
},
["Percatripa Respirando"] = {
110450,
},
["Alimentar Filhote"] = {
110455,
264559,
},
["Criar Carne Salcosteira"] = {
110456,
},
["Máscara excêntrica de caveira"] = {
110648,
},
["Plantar Repolho Verde"] = {
111102,
},
["Regador Enferrujado"] = {
111108,
251780,
},
["Aperto Gélido"] = {
278542,
},
["Muralha de Gelo"] = {
352278,
397239,
397240,
397241,
},
["Determinação Inabalável"] = {
335629,
},
["Reviver Enviado de Arado de Pedra"] = {
111446,
},
["Sombrio"] = {
316646,
},
["Dar Presente"] = {
1249821,
},
["Comida Revigorante"] = {
111842,
},
["Baralho do Tigre"] = {
111860,
},
["Baralho do Boi"] = {
111868,
},
["Baralho da Garça"] = {
111876,
},
["Baralho da Serpente"] = {
111884,
},
["Fogos de Artifício de Colheita de Romãs"] = {
111915,
},
["Céus"] = {
112660,
},
["Banquete do Falcão"] = {
112792,
},
["Olho da Legião"] = {
112994,
},
["Jogar Balde de Comida de Cachorro Suculenta"] = {
113029,
},
["Inscrição da Pérola da Serpente Secreta"] = {
113044,
},
["Inscrição da Asa da Garça Secreta"] = {
113045,
},
["Inscrição da Garra do Tigre Secreta"] = {
113046,
},
["Inscrição da Presa do Tigre Secreta"] = {
113047,
},
["Inscrição do Chifre do Boi Secreta"] = {
113048,
},
["Aspecto do Caçador de Demônios"] = {
113095,
},
["Prisão Arcana"] = {
171366,
},
["Draco Vil"] = {
113120,
},
["Serpente das Nuvens de Jade"] = {
113199,
},
["Combinando Retalhos"] = {
113282,
},
["Dit-Da-Jow"] = {
113285,
},
["Dissipação"] = {
265007,
},
["Bênção das Águas"] = {
276226,
},
["Tempestade Furiosa"] = {
215293,
215296,
},
["Estouro de Luz"] = {
219679,
},
["Posicionar Fogos de Artifício"] = {
113897,
},
["Estatueta Quílen"] = {
130486,
},
["Boneco Anatômico"] = {
130505,
},
["Máscara Qu Mo"] = {
114033,
},
["Erva-goma"] = {
114060,
},
["Coelho de Negraluna"] = {
114090,
},
["Estudando"] = {
371146,
375086,
375750,
375805,
375806,
375813,
375819,
375827,
375835,
376061,
376067,
376068,
377674,
377675,
377677,
377678,
377682,
377683,
377684,
377685,
377686,
377688,
384364,
384369,
384370,
384371,
384372,
384373,
384375,
384418,
384421,
384422,
384423,
384424,
384426,
384427,
384428,
384891,
385483,
386533,
386534,
386535,
391591,
392923,
393123,
393125,
393129,
393133,
393135,
393141,
393144,
393153,
393154,
393155,
393156,
393157,
393158,
393159,
393160,
393161,
393162,
393163,
393224,
393225,
393226,
393227,
393228,
393229,
393230,
393231,
393232,
393233,
393234,
393235,
393236,
393237,
393238,
393239,
393240,
393241,
393242,
393243,
393244,
393245,
393328,
394217,
394221,
394222,
394223,
394224,
394225,
394226,
394227,
394228,
394229,
394230,
394232,
394233,
394234,
409559,
409561,
409562,
409563,
409566,
409567,
409568,
409570,
409571,
409573,
409575,
410035,
410036,
410037,
410038,
410039,
410040,
410041,
410042,
410043,
410044,
410045,
410046,
410047,
410048,
410049,
410050,
410051,
410052,
410053,
410054,
410055,
410056,
450698,
450793,
450818,
450819,
450821,
450824,
450827,
450828,
450835,
450836,
450840,
452259,
452260,
453371,
453372,
453440,
453443,
453444,
453447,
453448,
453450,
453452,
453453,
453454,
453455,
453456,
453880,
454023,
454355,
454358,
457715,
457717,
457718,
457719,
457720,
457721,
457722,
457723,
457724,
457725,
457726,
458432,
458477,
458681,
458690,
458719,
458722,
458726,
458728,
458729,
458731,
458733,
458734,
458738,
459885,
459886,
459887,
459888,
459889,
459890,
459891,
459892,
459893,
459894,
459895,
459896,
459897,
459898,
459899,
459900,
459901,
459902,
459903,
459904,
459905,
459906,
459907,
459908,
459909,
459910,
459911,
459912,
459913,
459914,
459915,
459916,
459917,
460234,
460240,
460258,
462138,
462141,
462142,
462143,
462144,
462146,
462902,
462903,
462904,
462905,
462906,
462907,
462908,
462909,
462910,
462911,
462912,
462913,
462914,
462915,
462916,
462917,
463199,
463200,
463201,
463202,
463203,
463204,
463205,
470728,
470729,
470730,
470731,
470732,
470733,
470735,
470736,
470737,
470738,
470739,
1215496,
1218643,
1218644,
1218645,
1218646,
1218647,
1218648,
1218649,
1218650,
1218651,
1218652,
1218653,
1223243,
1223324,
1225342,
1225344,
1225358,
1225644,
1225646,
1225652,
1225655,
1225656,
1225658,
1225660,
1225662,
1225666,
1225667,
1225668,
1225669,
1241733,
1241734,
1241735,
1241736,
1241737,
1241738,
1241739,
1241740,
1241741,
1241742,
1241743,
1241745,
1241747,
1241748,
1241749,
1241751,
1250888,
1251165,
1251166,
1251168,
1251672,
1251673,
1251674,
1251675,
1261784,
1261829,
1263262,
1263265,
1264572,
1264601,
1264602,
1264604,
1264607,
1264608,
1264609,
1264610,
1269210,
1269211,
1269212,
1270530,
1270531,
1270532,
1270533,
1270534,
1270535,
1270536,
1270537,
1270538,
1270539,
1270540,
1280988,
1280992,
1282284,
1282300,
1282301,
1282302,
1282303,
1282304,
1282305,
1282306,
1282307,
1282308,
1282309,
1294335,
1294806,
1294808,
1294809,
1294810,
1294812,
1294813,
1294818,
1294819,
1309200,
1309202,
},
["Posicionando Herança"] = {
114245,
},
["Chamar Cachorro"] = {
124927,
},
["Forma de Arvoroso"] = {
114282,
},
["Energia Pura"] = {
114297,
},
["Tentáculos do Caos"] = {
189421,
},
["Plantar Esporos"] = {
114430,
},
["Curar Problema de Barriga"] = {
114450,
},
["A Bênção da Juta"] = {
128081,
},
["A Chama do Mestre"] = {
114610,
},
["Incenso de Jasmim"] = {
114612,
},
["Incenso de Sálvia-prata"] = {
114619,
127771,
},
["Remédio da Floresta"] = {
114648,
},
["New Holy Hand Grenade of the Resistance"] = {
114706,
},
["Óleo Profano"] = {
127563,
},
["Ovo Imaculado de Garça"] = {
115027,
},
["Forma de Montaria"] = {
210053,
},
["Jornada Herbal de Ling-Ting"] = {
115037,
},
["Crédito de Abate - Ovo Imaculado de Grou"] = {
115044,
},
["Coragem Flamejante"] = {
115079,
},
["Botar Ovo"] = {
340188,
},
["Plantar Repolho Verde Extra-rápido"] = {
115347,
},
["Pegar Peixe com Lança"] = {
115369,
},
["Colocar Explosivos"] = {
115437,
},
["Pulverizador Antigo"] = {
115481,
},
["Barris Explosivos"] = {
115550,
},
["Barrels of Fun: Wear Barrel Visual"] = {
115553,
},
["Clarão de Aço"] = {
126484,
245998,
},
["Desbloquear Torneira de Cerveja"] = {
115732,
},
["Sabedoria dos Quatro Ventos"] = {
115913,
},
["Bomba de Pesca Goblínica"] = {
116111,
},
["Punhos de Raio"] = {
124643,
},
["Jogar Sementes de Repolho Verde"] = {
116356,
},
["Arado Superior"] = {
116357,
},
["Medalhão do Grilo Cantador"] = {
117652,
},
["Medalhão da Víbora do Bosque"] = {
117653,
},
["Medalhão Cevada Flamejante"] = {
117655,
},
["Ídolo de Moscâmbar"] = {
117656,
},
["Emblema de Conta de Seda"] = {
117657,
},
["Descargas de Vida"] = {
117660,
},
["Ídolo de Jade Fumê"] = {
117661,
},
["A Banana Dourada"] = {
116484,
},
["Cutucar Armadilha Fluviaço"] = {
116500,
},
["Push Daisy Aura"] = {
116684,
},
["Medalhão do Catador"] = {
116763,
},
["Emblema do Catador"] = {
116764,
},
["Medalha do Catador"] = {
116765,
},
["Insígnia do Catador"] = {
116766,
},
["Distintivo do Catador"] = {
116767,
},
["Regaining Honor: Carrying Zhen's Banner"] = {
116800,
},
["Noia de Kafa"] = {
117164,
},
["Comer"] = {
213306,
213392,
276030,
},
["Capacete das Profundezas 2.0"] = {
117053,
},
["Choque da Enguia Dojani"] = {
117434,
},
["Garrafada Curativa dos Pandarens"] = {
117472,
},
["Medalhão da Cobra Coral"] = {
117654,
},
["Emblema do Corre-espelhos"] = {
117658,
},
["Ídolo Pataverde"] = {
117659,
},
["Liberar Vapor"] = {
463949,
},
["Caminhante das Águas Lazúli"] = {
118089,
},
["Botar Fogo"] = {
118103,
},
["Incenso de Lírio-das-neves"] = {
127772,
},
["Cavando"] = {
259523,
},
["Ativação"] = {
386198,
390961,
},
["Lançar Pérola"] = {
118222,
},
["Grandy"] = {
118276,
},
["Posicionar Totem da Harmonia"] = {
118330,
118527,
},
["Porquinho-espinho"] = {
118414,
},
["Jogar moeda"] = {
138170,
173930,
},
["Pele em Pedra"] = {
127249,
},
["Medalhão Pontazul"] = {
118617,
},
["Medalhão do Texugo"] = {
118618,
},
["Medalhão do Espancador"] = {
118619,
},
["Medalhão do Canoro da Clareira"] = {
118620,
},
["Entalhe Sedonato"] = {
118621,
},
["Emblema do Arquivista"] = {
118622,
},
["Pena do Pega-carpa"] = {
118623,
},
["Ídolo da Caçadora da Selva"] = {
118625,
},
["Medalhão da Encarnação das Brumas"] = {
118616,
},
["Pena de Pinceiro da Clareira"] = {
118624,
},
["Pipa Pandarênica"] = {
118737,
130985,
},
["Medalhão da Floresta Desvanecida"] = {
118762,
},
["Emblema da Floresta Desvanecida"] = {
118763,
},
["Medalha da Floresta Desvanecida"] = {
118764,
},
["Insígnia da Floresta Desvanecida"] = {
118765,
},
["Distintivo da Floresta Desvanecida"] = {
118766,
},
["Update Zone Auras"] = {
344479,
},
["Pata de Cauda-de-mola da Sorte"] = {
118876,
},
["Folha de Milho"] = {
118877,
},
["Rabo de Raposa da Sombra"] = {
118878,
},
["Chifre de Mushan"] = {
118879,
},
["Dente de Colmilhuda"] = {
118880,
},
["Asa de Sedonata"] = {
118881,
},
["Pena de Águia-da-planície"] = {
118882,
},
["Pé de \"Coelho\" da Sorte"] = {
118883,
},
["Carapaça de Torniquete"] = {
118884,
},
["Chifre de Cauda-castanha"] = {
118885,
},
["Totem Capacitor"] = {
362919,
397230,
397231,
397232,
},
["Conversa Espiritual"] = {
118927,
},
["Armadilha de Raiva Cegante"] = {
118938,
},
["Meteoro Vil"] = {
214054,
214057,
},
["Tocha do Desafio"] = {
119303,
},
["Sinalizador Shado-Pan"] = {
119431,
123193,
},
["Ataque Esmagador"] = {
278751,
},
["It Takes A Village Quest Credit"] = {
119636,
},
["Pote de Fogo"] = {
119743,
},
["Leite de Iaque"] = {
119892,
},
["Fonte de Vida"] = {
119920,
119921,
279875,
},
["Evocar Rútero"] = {
120108,
},
["Pantera de Ônix Ornamentada"] = {
120043,
120045,
},
["Laçar Iaque"] = {
120084,
},
["Teleporte Antigo: Dalaran"] = {
120145,
},
["Portal Antigo: Dalaran"] = {
120146,
},
["Moeda das Bênçãos"] = {
120181,
},
["Moeda da Serendipidade"] = {
120182,
},
["Moeda da Sorte"] = {
120183,
},
["Moeda da Boa Sorte"] = {
120184,
},
["Moeda Sorte-sim"] = {
120185,
},
["Marca do Andarilho das Lendas"] = {
120186,
},
["Emblema do Andarilho das Lendas"] = {
120187,
},
["Signo do Andarilho das Lendas"] = {
120188,
},
["Medalhão do Andarilho das Lendas"] = {
120189,
},
["Insígnia do Andarilho das Lendas"] = {
120190,
},
["Marca do Alpinista"] = {
120259,
},
["Medalha do Alpinista"] = {
120260,
},
["Emblema do Alpinista"] = {
120261,
},
["Insígnia do Alpinista"] = {
120262,
},
["Distintivo do Alpinista"] = {
120263,
},
["Tartalisca-dragão Verde"] = {
120395,
},
["Jogar Orbe Volátil"] = {
128225,
},
["Panterinha Safira"] = {
120507,
131898,
},
["Ping"] = {
294447,
},
["Bandagem Infundida em Cintron"] = {
120573,
},
["Bronze"] = {
1254431,
},
["Arma-dragão Shado-Pan"] = {
120754,
129115,
},
["Amplificação"] = {
146051,
},
["Incansável"] = {
336128,
},
["Grande Tartalisca-dragão Vermelha"] = {
120822,
},
["Sha"] = {
148071,
},
["Contemplação"] = {
121183,
},
["Inscrição da Presa do Tigre Maior"] = {
121192,
},
["Inscrição da Garra do Tigre Maior"] = {
121193,
},
["Inscrição do Chifre do Boi Maior"] = {
121194,
},
["Inscrição da Asa da Garça Maior"] = {
121195,
},
["Bênção do Parlágua"] = {
216528,
},
["Diapasão Klaxxi"] = {
121527,
122779,
126372,
},
["Cão"] = {
121717,
},
["Noturnala Obsidiana"] = {
121820,
},
["Engastar Cristal Ressoante Klaxxi"] = {
121833,
},
["Pantera Safira"] = {
121836,
121842,
},
["Pantera de Jade"] = {
121837,
121844,
},
["Pantera Rubi"] = {
121838,
121841,
},
["Pantera de Pedra Solar"] = {
121839,
121843,
},
["Prisão de Âmbar"] = {
127266,
},
["Caneca Coletada"] = {
121906,
},
["Bomba da Praia"] = {
122080,
},
["Pandalizado"] = {
122099,
},
["Sinalizador de Canhão"] = {
122101,
},
["Ajuda de Rikkitun"] = {
122153,
},
["Garras de Aço"] = {
122157,
},
["Mochila de Cerveja Pandarênica"] = {
122159,
},
["Medicamento Hozen Antigo"] = {
122190,
},
["Trança das Dez Canções"] = {
122698,
},
["Relíquia das Terras Devastadas"] = {
122273,
},
["Signo das Terras Devastadas"] = {
122274,
},
["Emblema das Terras Devastadas"] = {
122275,
},
["Insígnia das Terras Devastadas"] = {
122276,
},
["Distintivo das Terras Devastadas"] = {
122277,
},
["Marca das Catacumbas"] = {
122319,
},
["Signo das Catacumbas"] = {
122320,
},
["Emblema das Catacumbas"] = {
122321,
},
["Medalhão das Catacumbas"] = {
122322,
},
["Símbolo das Catacumbas"] = {
122323,
},
["Signo da Compaixão"] = {
122324,
},
["Signo da Fidelidade"] = {
122325,
},
["Signo da Graça"] = {
122326,
},
["Signo da Paciência"] = {
122327,
},
["Signo da Devoção"] = {
122328,
},
["Armadura de Perna de Escamas de Ferro"] = {
122386,
124128,
},
["Armadura de Perna de Couro Sombrio"] = {
122387,
124129,
},
["Armadura de Perna de Couro da Fúria"] = {
122388,
124127,
},
["Magilinha Cerúlea Maior"] = {
122392,
125555,
},
["Magilinha Perolada Maior"] = {
122393,
125554,
},
["Tacar"] = {
359951,
},
["Queimar Cadáver de Mantídeo"] = {
122523,
},
["Elmo da Guarda Espiritual Magistral"] = {
122592,
},
["Omoplatas da Guarda Espiritual Magistrais"] = {
122593,
},
["Peitoral da Guarda Espiritual Magistral"] = {
122594,
},
["Manoplas da Guarda Espiritual Magistrais"] = {
122595,
},
["Coxotes da Guarda Espiritual Magistrais"] = {
122596,
},
["Braçadeiras da Guarda Espiritual Magistrais"] = {
122597,
},
["Botas da Guarda Espiritual Magistrais"] = {
122598,
},
["Cinto da Guarda Espiritual Magistral"] = {
122599,
},
["Elmo Retaliador do Rival"] = {
122616,
},
["Omoplatas Retaliadoras do Rival"] = {
122617,
},
["Peitoral Retaliador do Rival"] = {
122618,
},
["Manoplas Retaliadoras do Rival"] = {
122619,
},
["Coxotes Retaliadores do Rival"] = {
122620,
},
["Braçadeiras Retaliadoras do Rival"] = {
122621,
},
["Botas Retaliadoras do Rival"] = {
122622,
},
["Cinto Retaliador do Rival"] = {
122623,
},
["Elmo Espiritual do Rival"] = {
122624,
},
["Omoplatas Espirituais do Rival"] = {
122625,
},
["Peitoral Espiritual do Rival"] = {
122626,
},
["Manoplas Espirituais do Rival"] = {
122627,
},
["Coxotes Espirituais do Rival"] = {
122628,
},
["Braçadeiras Espirituais do Rival"] = {
122629,
},
["Botas Espirituais do Rival"] = {
122630,
},
["Cinto Espiritual do Rival"] = {
122631,
},
["Fivela de Cinto de Aço Vivo"] = {
122632,
131467,
},
["Chave-mestra Fantasma"] = {
130100,
},
["Escudo de Finoaço Magistral"] = {
122642,
},
["Escudo da Guarda Espiritual Magistral"] = {
122643,
},
["Machado de Armação de Forja Magistral"] = {
122644,
},
["Lâmina da Forja Espectral Magistral"] = {
122645,
},
["Martelo Espectral Magistral"] = {
122646,
},
["Lâmina Espectral Dizimadora Magistral"] = {
122647,
},
["Fragmento Fantasma Magistral"] = {
122648,
},
["Peitoral do Aniquilador Fantasma"] = {
122649,
},
["Manoplas do Aniquilador Fantasma"] = {
122650,
},
["Peitoral de Aço Vivo"] = {
122651,
},
["Manoplas de Aço Vivo"] = {
122652,
},
["Peitoral de Aço Ancião"] = {
122653,
},
["Manoplas de Aço Ancião"] = {
122654,
},
["Relíquia do Verme do Medo"] = {
122696,
},
["Amuleto das Dez Canções"] = {
122697,
},
["Nó das Dez Canções"] = {
122699,
},
["Distintivo do Verme do Medo"] = {
122700,
},
["Relíquia de Kypari Zar"] = {
122701,
},
["Signo de Kypari Zar"] = {
122702,
},
["Emblema de Kypari Zar"] = {
122703,
},
["Insígnia de Kypari Zar"] = {
122704,
},
["Distintivo de Kypari Zar"] = {
122705,
},
["Grande Iaque da Expedição"] = {
122708,
},
["Jade Raccoon Despawn Aura - HW"] = {
122732,
},
["Peixim"] = {
122748,
},
["Bandagens Shado-pan"] = {
122829,
},
["Relíquia Rastejante"] = {
122901,
},
["Signo Rastejante"] = {
122902,
},
["Emblema Rastejante"] = {
122903,
},
["Insígnia Rastejante"] = {
122904,
},
["Distintivo Rastejante"] = {
122905,
},
["Relíquia do Sonho Dourado"] = {
122922,
},
["Signo do Sonho Dourado"] = {
122923,
},
["Emblema do Sonho Dourado"] = {
122924,
},
["Insígnia do Sonho Dourado"] = {
122925,
},
["Distintivo do Sonho Dourado"] = {
122926,
},
["Linguista Arcano"] = {
210086,
},
["Pavor"] = {
341492,
},
["Cerva Medonha"] = {
123145,
},
["Garça Carmesim de Montaria"] = {
123160,
},
["Iaque de Kafa"] = {
123182,
},
["Lançar Barris Explosivos"] = {
123199,
},
["Hino de Batalha"] = {
298717,
},
["Forquilha da Ruína"] = {
123226,
},
["Queimar Estandarte de Shao-Tien"] = {
123301,
},
["Mascote Desenjaulado"] = {
123302,
},
["Cancel Aura"] = {
272922,
},
["Plantar Cenoura Mordelícia"] = {
123361,
},
["Lançar Sementes de Cenoura Mordelícia"] = {
123362,
},
["Plantar Cebolinhas"] = {
123388,
},
["Lançar Sementes de Cebolinha"] = {
123389,
},
["Test"] = {
210215,
},
["Plantar Abóbora Mogu"] = {
123485,
},
["Lançar Sementes de Abóbora Mogu"] = {
123486,
},
["Âmbar Vivo"] = {
123498,
291556,
},
["Plantar Alho-poró de Florada Vermelha"] = {
123535,
},
["Lançar Sementes de Alho-poró de Florada Vermelha"] = {
123537,
},
["Decifrando"] = {
373854,
380552,
380553,
380554,
380555,
380556,
380558,
380559,
380560,
380561,
380562,
380563,
380564,
380565,
380566,
380567,
380568,
380569,
380570,
380571,
380572,
380573,
380574,
380575,
380576,
380577,
380578,
380579,
380580,
380581,
380582,
380583,
380584,
380585,
380586,
380587,
380588,
380589,
380590,
380591,
380592,
380593,
380594,
380595,
380596,
380597,
380598,
380599,
380600,
380601,
380602,
380603,
380604,
380605,
380606,
380607,
380608,
380609,
380610,
380611,
380612,
380613,
380614,
380615,
380683,
380684,
380686,
380687,
380688,
380689,
380690,
380691,
380692,
380693,
380694,
380695,
380696,
380697,
380698,
380699,
380700,
380701,
380702,
380703,
380704,
380705,
380706,
380707,
380708,
380709,
380710,
380711,
380712,
380713,
380714,
380715,
380716,
380718,
380719,
380720,
380721,
380722,
380723,
380724,
380725,
380726,
380727,
380728,
380729,
380731,
380732,
380733,
380734,
380735,
380736,
380737,
380738,
380739,
380740,
380741,
380742,
380743,
380744,
380745,
380746,
380747,
380748,
380749,
380750,
380752,
380943,
380944,
380945,
380946,
380947,
380948,
380949,
380950,
380951,
380952,
380953,
380954,
380955,
380956,
380957,
380958,
380959,
380960,
380961,
380962,
380963,
380964,
380965,
380966,
380967,
380968,
380969,
380970,
380971,
380972,
380973,
380974,
380975,
380976,
380977,
380978,
380979,
380980,
380981,
380982,
380983,
380984,
380985,
380986,
380987,
380988,
380989,
380990,
380991,
380992,
380993,
380994,
380995,
380996,
380997,
380998,
380999,
381000,
381001,
381002,
381003,
381004,
381005,
381176,
381177,
381178,
381179,
381180,
381181,
381182,
381183,
381184,
381185,
381186,
381187,
381188,
381189,
381190,
381191,
381192,
381193,
381194,
381195,
381196,
381197,
381198,
381199,
381200,
381201,
381202,
381203,
381204,
381205,
381206,
381207,
381208,
381209,
381210,
381211,
381212,
381213,
381214,
381215,
381216,
381217,
381218,
381219,
381220,
381221,
381222,
381223,
381224,
381225,
381226,
381227,
381228,
381229,
381233,
381234,
381235,
394780,
394789,
398365,
398368,
398369,
398371,
398372,
398374,
398375,
399865,
399866,
399867,
399868,
399869,
399870,
399871,
399872,
399873,
399874,
399875,
399876,
399877,
399878,
399879,
399880,
399881,
399882,
399883,
399884,
399885,
399886,
399887,
399888,
399889,
399890,
399891,
399892,
399893,
399894,
399895,
399896,
399897,
399898,
399899,
399900,
399901,
399902,
399903,
399904,
399905,
399906,
399907,
399908,
399909,
399910,
399911,
399912,
399913,
399914,
399915,
399916,
399917,
399918,
399919,
399920,
399921,
399922,
399924,
399925,
399926,
399927,
399928,
399929,
399930,
399931,
399932,
409482,
410722,
410775,
417096,
417097,
417098,
417099,
417100,
417101,
417102,
417103,
417104,
417105,
417106,
417107,
417108,
417110,
417111,
417112,
417113,
417114,
417115,
417116,
417117,
417118,
417119,
417877,
417879,
417880,
417882,
417883,
418518,
419941,
420460,
420708,
421623,
421628,
425647,
425815,
425817,
425835,
425844,
425845,
425862,
425863,
425865,
425866,
425868,
425869,
425870,
426085,
426087,
431005,
434849,
451741,
},
["Plantar Nabo Rosa"] = {
123565,
},
["Lançar Sementes de Nabo Rosa"] = {
123566,
},
["Lançar Sementes de Nabo Branco"] = {
123567,
},
["Plantar Nabo Branco"] = {
123568,
},
["Plantar Semente de Raiz-de-cobra"] = {
123773,
},
["Plantar Semente Enigma"] = {
123774,
},
["Plantar Semente de Bulbo do Mago"] = {
123775,
},
["Plantar Semente Sinistra"] = {
123777,
},
["Nabo Terrível"] = {
123778,
},
["Trilha Ardente"] = {
123780,
},
["Plantar Árvore de Flor de Outono"] = {
123782,
},
["Grilo Vermelho"] = {
123784,
},
["Queimar Casulos de Aranhas Teiacinza"] = {
123873,
},
["Escorpião de Âmbar"] = {
123886,
},
["Plantar Árvore de Flor da Primavera"] = {
123890,
},
["Plantar Árvore de Flor de Inverno"] = {
123891,
},
["Plantar Broto de Flor de Outono"] = {
123892,
},
["Plantar Broto de Flor de Inverno"] = {
123894,
},
["Armadilha de Cobra Come-cara"] = {
123913,
},
["Armadilha de Fumaça Lenta"] = {
123917,
},
["Alimentando"] = {
255363,
280093,
},
["Serpente das Nuvens Lazúli"] = {
123992,
},
["Serpente das Nuvens Dourada"] = {
123993,
},
["Raio Tigre Crepitante"] = {
125932,
},
["Peixinho Dourado"] = {
124000,
},
["Sopa de Torniquete"] = {
124029,
},
["Croquete de Krasarang"] = {
124032,
},
["+8 Pesca"] = {
124034,
},
["Canoa dos Pescadores"] = {
124036,
},
["Kit de Armadura do Sha"] = {
124091,
},
["Armadura de Perna Fortalecida"] = {
124116,
},
["Armadura de Perna Tocada pelo Sha"] = {
124118,
},
["Armadura de Perna Brutal"] = {
124119,
},
["Verminguinho Feral"] = {
124152,
},
["Queimar Tenda Shao-Tien"] = {
124174,
},
["Destrancando Jaula de Shao-Tien"] = {
124178,
},
["+4 Esfolamento"] = {
124181,
},
["Armazenar Transformação"] = {
124281,
},
["Frasco de Bebida"] = {
124282,
124298,
124299,
},
["Raiva Ressoante"] = {
367937,
},
["Colocar Bomba de Gás"] = {
124301,
},
["Coletar Olho"] = {
124323,
},
["+4 Perícia de Mineração"] = {
124349,
},
["+4 Herborismo"] = {
124353,
},
["Serpente das Nuvens de Jade Trovejante"] = {
124408,
},
["Apagar Chamas dos Braseiros"] = {
124528,
},
["Draco do Crepúsculo do Gladiador Cataclísmico"] = {
124550,
},
["Elmo de Couro de Serpe do Combatente"] = {
124587,
},
["Omoplatas de Couro de Serpe do Combatente"] = {
124588,
},
["Couraça de Couro de Serpe do Combatente"] = {
124589,
},
["Luvas de Couro de Serpe do Combatente"] = {
124590,
},
["Perneiras de Couro de Serpe do Combatente"] = {
124591,
},
["Braçadeiras de Couro de Serpe do Combatente"] = {
124592,
},
["Botas de Couro de Serpe do Combatente"] = {
124593,
},
["Cinto de Couro de Serpe do Combatente"] = {
124594,
},
["Elmo de Escama do Combatente"] = {
124595,
},
["Omoplatas de Escama do Combatente"] = {
124596,
},
["Couraça de Escama do Combatente"] = {
124597,
},
["Luvas de Escama do Combatente"] = {
124598,
},
["Perneiras de Escama do Combatente"] = {
124599,
},
["Braçadeiras de Escama do Combatente"] = {
124600,
},
["Botas de Escama do Combatente"] = {
124601,
},
["Cinto de Escama do Combatente"] = {
124602,
},
["Elmo de Couro do Combatente"] = {
124603,
},
["Omoplatas de Couro do Combatente"] = {
124604,
},
["Couraça de Couro do Combatente"] = {
124605,
},
["Luvas de Couro do Combatente"] = {
124606,
},
["Perneiras de Couro do Combatente"] = {
124607,
},
["Braçadeiras de Couro do Combatente"] = {
124608,
},
["Botas de Couro do Combatente"] = {
124609,
},
["Cinto de Couro do Combatente"] = {
124610,
},
["Elmo de Escama de Dragão do Combatente"] = {
124611,
},
["Omoplatas de Escama de Dragão do Combatente"] = {
124612,
},
["Couraça de Escama de Dragão do Combatente"] = {
124613,
},
["Luvas de Escama de Dragão do Combatente"] = {
124614,
},
["Perneiras de Escama de Dragão do Combatente"] = {
124615,
},
["Braçadeiras de Escama de Dragão do Combatente"] = {
124616,
},
["Botas de Escama de Dragão do Combatente"] = {
124617,
},
["Cinto de Escama de Dragão do Combatente"] = {
124618,
},
["Couraça Sombreante"] = {
124619,
},
["Luvas Sombreantes"] = {
124620,
},
["Colete Sangue Selvagem"] = {
124621,
},
["Luvas Sangue Selvagem"] = {
124622,
},
["Veste do Guarda-vidas"] = {
124623,
},
["Luvas do Guarda-vidas"] = {
124624,
},
["Couraça da Harmonia Terrana"] = {
124625,
},
["Luvas da Harmonia Terrana"] = {
124626,
},
["Couraça do Nêmesis"] = {
124638,
},
["Luvas do Assassino"] = {
124639,
},
["Veste do Fogo Noturno"] = {
124640,
},
["Luvas de Couro de Runa Viva"] = {
124641,
},
["Couraça Rompe-procelas"] = {
124642,
},
["Indumentária de Sangue e Ossos"] = {
124644,
},
["Luvas do Senhor dos Corvos"] = {
124645,
},
["Poção do Fôlego de Mazu"] = {
124657,
},
["Quílen Imperial"] = {
124659,
},
["Quilenzinho Sortudo"] = {
124660,
},
["Extrato de Âmbar"] = {
124679,
},
["Emissão Sônica"] = {
124729,
},
["Barril de Fogos de Artifício"] = {
443465,
},
["Apagar Incêndio no Telhado"] = {
124907,
},
["Cerveja Pandarênica"] = {
124950,
131798,
},
["Boia de Emergência do Salta-névoa"] = {
124960,
},
["Pegar"] = {
125050,
317224,
},
["Puxar Dentes Trituradores"] = {
125055,
},
["Lançador de Rede"] = {
172775,
},
["Salmão Apimentado"] = {
125120,
},
["Lascas de Legumes Apimentadas"] = {
125123,
},
["Banquete da Grelha"] = {
125141,
126492,
},
["Grande Banquete da Grelha"] = {
125142,
126494,
},
["Chute do Tigre Ascendente"] = {
125152,
},
["Antigo Talismã de Pesca Pandarênico"] = {
125167,
},
["Energia do Kafa"] = {
125282,
450669,
1289374,
},
["Capucho de Seda do Combatente"] = {
125531,
},
["Sobreveste de Seda do Combatente"] = {
125532,
},
["Indumentária de Seda do Combatente"] = {
125533,
},
["Mitenes de Seda do Combatente"] = {
125534,
},
["Calças de Seda do Combatente"] = {
125535,
},
["Manilhas de Seda do Combatente"] = {
125536,
},
["Palmilhas de Seda do Combatente"] = {
125537,
},
["Cinto de Seda do Combatente"] = {
125538,
},
["Capucho de Cetim do Combatente"] = {
125539,
},
["Sobreveste de Cetim do Combatente"] = {
125540,
},
["Indumentária de Cetim do Combatente"] = {
125541,
},
["Mitenes de Cetim do Combatente"] = {
125542,
},
["Calças de Cetim do Combatente"] = {
125543,
},
["Manilhas de Cetim do Combatente"] = {
125544,
},
["Palmilhas de Cetim do Combatente"] = {
125545,
},
["Cinto de Cetim do Combatente"] = {
125546,
},
["Grandes Vestes do Torce-feitiços"] = {
125547,
},
["Luvas do Torce-feitiços"] = {
125548,
},
["Vestes da Criação"] = {
125549,
},
["Luvas da Criação"] = {
125550,
},
["Magilinha Perolada"] = {
131863,
},
["Magilinha Cerúlea"] = {
131862,
},
["Algibeira Real"] = {
125556,
},
["Vestes do Governo Eterno"] = {
125558,
},
["Luvas Imperiais de Seda"] = {
125559,
},
["Legado do Imperador"] = {
125560,
},
["Banquete da Wok"] = {
125594,
126495,
},
["Grande Banquete da Wok"] = {
125595,
126496,
},
["Banquete da Panela"] = {
125596,
126497,
},
["Grande Banquete da Panela"] = {
125597,
126498,
},
["Banquete da Vaporeira"] = {
125598,
126499,
},
["Grande Banquete da Vaporeira"] = {
125599,
126500,
},
["Banquete do Forno"] = {
125600,
126501,
},
["Grande Banquete do Forno"] = {
125601,
126502,
},
["Banquete da Infusão"] = {
125602,
126503,
},
["Grande Banquete da Infusão"] = {
125603,
126504,
},
["Chamar Nomi"] = {
125634,
},
["Evocar Kovok"] = {
125989,
},
["Rum com Essência de Banana"] = {
125686,
126655,
},
["Fogos de Artifício de Cho"] = {
125700,
125923,
},
["Honra"] = {
125739,
},
["Disfarce de Ovelha"] = {
125748,
},
["test"] = {
127469,
},
["Posição de Luta"] = {
125874,
},
["Pão Fresco"] = {
125879,
},
["Voo Zen"] = {
125883,
},
["Livro de Receitas do Aprendiz"] = {
125889,
},
["Ira do Manipulador"] = {
128853,
},
["Filé Delicioso!"] = {
126058,
},
["Cara ou Coroa"] = {
126109,
},
["Dardo Letárgico"] = {
126118,
},
["Confissão"] = {
126123,
},
["Cerveja dos Quatro Sentidos"] = {
126144,
126654,
},
["Fundir Estilhaços"] = {
126180,
},
["Remover Proteções"] = {
126182,
},
["Martelo dos Dez Trovões"] = {
126207,
},
["Lâmina Infundida em Jade"] = {
126208,
},
["Fogo Yaungol"] = {
126212,
},
["Item - Proc Armor"] = {
126237,
126534,
},
["Saltídeo"] = {
126247,
},
["Andarilho Aquático"] = {
126249,
},
["Moedor"] = {
126251,
},
["Coração de Fogo"] = {
126260,
363671,
364472,
},
["Item - Proc Intellect"] = {
126268,
138896,
},
["Frasco de Sangue Icoroso"] = {
126270,
},
["Quest - Townlong Steppes - Flag Wu Kao Loot Tracking Quest"] = {
126286,
},
["Pistola Dragônica Goblínica, Modelo II"] = {
126294,
},
["Buzinaço"] = {
126318,
197828,
},
["Mestre Forrageador"] = {
126342,
},
["Planador Goblínico"] = {
126389,
},
["Campeão Tushui"] = {
126434,
},
["Campeão Huojin"] = {
126436,
},
["Sopro do Príncipe Negro"] = {
126448,
},
["Perfurar Bruma"] = {
126457,
},
["Blingtron 4000"] = {
126459,
},
["Bigorna Termal"] = {
126462,
},
["Item - Proc Mana Energize"] = {
126468,
},
["Predação"] = {
126473,
},
["Congelamento Rápido"] = {
126478,
},
["Item - Attacks Proc Haste"] = {
126482,
},
["Item - Attack Crits Proc Agi"] = {
126490,
250075,
},
["Foguete de Kypário Esgotado"] = {
126507,
},
["Giramundo Geossíncrono"] = {
126508,
},
["Item - Attacks Proc Crit"] = {
126516,
},
["Lições do Mestre da Escuridão"] = {
126519,
250047,
},
["Restos Perpétuos"] = {
126547,
},
["Item - Proc Agility"] = {
126552,
138700,
226990,
},
["Sininho de Vento Yaungol"] = {
126555,
},
["Evocar Familiar Arcano"] = {
126589,
},
["Evocar Familiar Fogoso"] = {
126587,
},
["Evocar Familiar Gelado"] = {
126586,
},
["Conjurar Familiar"] = {
126578,
},
["Item - Periodics Proc Int"] = {
126579,
},
["Item - Proc Strength"] = {
126583,
138701,
138871,
148901,
},
["Item - Heals Proc Int"] = {
126590,
},
["Estatueta de Senhor da Guerra de Jade"] = {
126597,
},
["Pergaminho dos Ancestrais Reverenciados"] = {
126606,
},
["Item - Heals Proc Versatility"] = {
126641,
},
["Intocável"] = {
295277,
},
["Item - Hits Proc Dodge"] = {
126647,
},
["Item - Hits Proc Critical Strike"] = {
126650,
},
["Item - Hits Proc Haste"] = {
126658,
},
["Item - Spell Hits Proc Haste"] = {
126660,
138704,
},
["Pele Espinhosa"] = {
351897,
},
["As Val'kyren"] = {
126695,
},
["Buraco de Minhoca: Pandária"] = {
126755,
},
["Lâminas dos Ungidos"] = {
126787,
126843,
},
["Amigos Sombrios"] = {
126797,
},
["Cantando"] = {
347182,
},
["Campo de Atenuação"] = {
407428,
},
["Rompimento Sônico"] = {
126825,
},
["Amostra de Seiva Imperial"] = {
126845,
},
["Placa-sangue Obstinada"] = {
126850,
},
["Manoplas do Comando de Batalha"] = {
126851,
},
["Loriga Ornamentada do Mestre"] = {
126852,
},
["Punhos de Guerra Forjados em Sangue"] = {
126853,
},
["Guarda-peito da Fé Ilimitada"] = {
126854,
},
["Manoplas da Devoção Infinita"] = {
126855,
},
["Dragonete Mecânico Pandarênico"] = {
126885,
},
["Ensinamentos Ancestrais do Monastério"] = {
337172,
},
["Encaixotar Artefato Restaurado"] = {
126935,
196451,
196452,
},
["Magnetita do Andarilho das Lendas"] = {
126956,
},
["Mapa do Andarilho das Lendas"] = {
126957,
},
["Dádiva do Poder"] = {
1266972,
1279740,
},
["Cerveja de Ella"] = {
126987,
127141,
},
["Garça de Origami"] = {
130918,
},
["Rã de Origami"] = {
130957,
},
["Pipa de Yu'lon"] = {
127006,
},
["Pipa de Chi-ji"] = {
127008,
},
["Inscrição do Chifre do Boi"] = {
127012,
},
["Inscrição da Asa da Garça"] = {
127013,
},
["Inscrição da Garra do Tigre"] = {
127014,
},
["Inscrição da Presa do Tigre"] = {
127015,
},
["Pacote de Mantimentos"] = {
127031,
127032,
127033,
127034,
127035,
127036,
127037,
127038,
127039,
127040,
127042,
127043,
127044,
127045,
127046,
127051,
127052,
127053,
127054,
127055,
127056,
127057,
127058,
127059,
127060,
127062,
},
["Barril do Mestre Cervejeiro Honorário"] = {
127145,
},
["Serpente das Nuvens de Ônix"] = {
127154,
},
["Serpente das Nuvens Carmesim"] = {
127156,
},
["Serpente das Nuvens de Ônix Celestial"] = {
127158,
},
["Serpente das Nuvens Carmesim Celestial"] = {
127161,
},
["Serpente das Nuvens Dourada Celestial"] = {
127164,
},
["Yu'lei, Irmã de Jade"] = {
127165,
},
["Serpente das Nuvens Lazúli Celestial"] = {
127169,
},
["Serpente das Nuvens Astral"] = {
127170,
},
["Unlocking Ancient Guo-Lai Cache"] = {
127173,
},
["Garça Lazúli de Montaria"] = {
127174,
},
["Garça Dourada de Montaria"] = {
127176,
},
["Garça de Montaria Régia"] = {
127177,
},
["Garça Selvagem de Montaria"] = {
127178,
},
["Garça Albina de Montaria"] = {
127180,
},
["Lembrança do Sr. Castiga"] = {
127207,
},
["Iaque de Montaria Negro"] = {
127209,
},
["Modesto Iaque da Expedição"] = {
127213,
},
["Iaque de Montaria Cinzento"] = {
127216,
},
["Iaque de Montaria Loiro"] = {
127220,
},
["Visões da Loucura"] = {
127230,
},
["Libertar Filhotes"] = {
127233,
234639,
},
["Evocar Guerreiro de Terracota"] = {
127247,
},
["Vínculo Pétreo"] = {
127261,
},
["Ritual Ancestral"] = {
129861,
},
["Evocar Redemoinho de Lâminas"] = {
127265,
},
["Frenesi Eterno"] = {
127269,
},
["Caminhante das Águas Carmesim"] = {
127271,
},
["Caminhante das Águas Laranja"] = {
127272,
},
["Caminhante das Águas de Jade"] = {
127274,
},
["Caminhante das Águas Dourado"] = {
127278,
},
["Liberar Tornado"] = {
127282,
},
["Água Brilhante"] = {
127285,
},
["Tartalisca-dragão Negra"] = {
127286,
},
["Tartalisca-dragão Azul"] = {
127287,
},
["Tartalisca-dragão Castanha"] = {
127288,
},
["Tartalisca-dragão Roxa"] = {
127289,
},
["Tartalisca-dragão Vermelha"] = {
127290,
},
["Lente d'Água"] = {
127292,
},
["Grande Tartalisca-dragão Verde"] = {
127293,
},
["Grande Tartalisca-dragão Negra"] = {
127295,
},
["Grande Tartalisca-dragão Azul"] = {
127302,
},
["Grande Tartalisca-dragão Castanha"] = {
127308,
},
["Grande Tartalisca-dragão Roxa"] = {
127310,
},
["Imagem do Espelho do Céu"] = {
129803,
},
["Brisa Suave"] = {
127318,
},
["Banana Mágica"] = {
127320,
},
["Oferenda de Paz"] = {
127322,
},
["Explosão da Praia"] = {
127323,
},
["Evocar Wikky Prestativo"] = {
127325,
},
["Evocar Filhotes de Boca-do-inferno"] = {
127326,
},
["Detonador de Cadáver"] = {
127344,
},
["Pedra do Caminhante das Águas"] = {
127354,
},
["Soro Instável"] = {
170336,
},
["Arrombar Porta"] = {
313978,
},
["Evocar Martar"] = {
127464,
},
["Tinta Encarnada"] = {
127475,
},
["Granada Experimental de Korven"] = {
127506,
},
["Munificência"] = {
127549,
},
["Rebrilhante"] = {
127569,
},
["Sussurro dos Espíritos"] = {
127570,
177592,
},
["Item - Healing Proc Spellpower"] = {
127573,
},
["Perfeição"] = {
127575,
},
["Palavra Final"] = {
127577,
},
["Bomba de Melancia"] = {
127721,
128520,
},
["Encantar Criatura da Floresta"] = {
127757,
},
["Energia do Kafa Grãofino"] = {
127770,
},
["Bolo Grômulo"] = {
127843,
},
["Barril de Verão do Cevada Flamejante"] = {
127789,
},
["Barril Reserva de Furor Ébrio"] = {
127793,
},
["Saco de Pancadas de Nabo"] = {
127800,
},
["Arma de Tinta para Nabo"] = {
127803,
},
["Serpentinha Trovejante"] = {
127813,
},
["Grilo Cantador"] = {
127815,
},
["Garcinha de Jade"] = {
127816,
},
["Nabo Pintado"] = {
127819,
128522,
},
["Marmota Portátil"] = {
127829,
},
["Thaumaturgist's Aura"] = {
127850,
},
["Barril Explosivo"] = {
127858,
128274,
222667,
},
["Barril Chutável"] = {
127864,
},
["Escarradeira de Shushen"] = {
127874,
},
["Delícia contorcente"] = {
127882,
},
["Olhar Calcinante de Fedô"] = {
128018,
},
["Inhaca"] = {
331462,
},
["Quebra-chão"] = {
389113,
},
["Alterações Cirúrgicas"] = {
129023,
},
["Concha de Gokk'lok"] = {
128150,
},
["Totem da Harmonia"] = {
128180,
},
["Disparo da Arma de Nurong"] = {
128191,
},
["Fogos de Artifício do Coração da Serpente"] = {
128227,
128262,
},
["Fogos de Artifício da Grande Celebração"] = {
128228,
128261,
},
["Fogos de Artifício Celestiais"] = {
128229,
128260,
1246888,
},
["Cremar"] = {
128275,
},
["Corrente de Arma de Aço Vivo"] = {
128286,
131929,
},
["Piquenique Pandarênico"] = {
128321,
},
["Cervejita Galerosa"] = {
128290,
},
["Cerveja Triplamente Filtrada"] = {
128295,
},
["Cerveja de Jin Barril Quente"] = {
128320,
},
["Bebida Borbulhante"] = {
128307,
},
["Água Borbulhante"] = {
128308,
},
["Jogar Cachaça Barriga de Ferro"] = {
128327,
},
["Máscara de Ken-Ken"] = {
128328,
},
["Evocar Lança de Pesca Morsana"] = {
128329,
},
["Xícara de Kafa"] = {
128337,
},
["Energia do Caos"] = {
1225836,
},
["Lobo Empanturrado"] = {
128363,
},
["Raposa de Pelúcia"] = {
128364,
},
["Bomba do Ben"] = {
128365,
},
["Diário de Pesca do Nat"] = {
128366,
},
["Biscoitos de Chao"] = {
128367,
},
["Veneno Mantídeo"] = {
128387,
},
["Vegetron 4000"] = {
128507,
},
["Dia de Sol"] = {
128396,
},
["Relíquia de Xuen"] = {
128445,
128989,
},
["Fiandeira de Maripozilla"] = {
128525,
},
["Flamelager Kegwell Despawn Aura"] = {
128529,
},
["Vire-a"] = {
129339,
},
["Evocar Raposacóptero"] = {
128797,
},
["Velocidade do Guardião do Enxame"] = {
128887,
},
["Fúria do Sanguinário"] = {
128896,
},
["Abrindo o Cofre Antigo"] = {
128908,
},
["Tintura de Sangue de Tigre"] = {
128940,
},
["Proteção dos Celestiais"] = {
128988,
},
["Relíquia de Yu'lon"] = {
128990,
},
["Relíquia de Chi Ji"] = {
128991,
},
["Medir Nível de Influência do Sha"] = {
129089,
},
["Saltar pela Argola"] = {
129312,
},
["Evocar Bandeira de Corrida"] = {
129336,
129435,
},
["Evocar Linha de Chegada"] = {
129337,
129436,
},
["Botar Mel"] = {
129350,
},
["Criar Espírito da Harmonia"] = {
129352,
},
["Plantar Explosivo Wu Kao"] = {
129362,
},
["Coleira de Enforcamento"] = {
129417,
},
["Âmbar Restaurador"] = {
129498,
},
["Fênix Pandarênica Carmesim"] = {
129552,
},
["Runa Mogu da Paralisia"] = {
129554,
},
["Plantar Semente de Cacto Cortavento"] = {
129623,
},
["Plantar Semente de Rapteira"] = {
129628,
},
["Mini Bomba de Mana"] = {
129635,
},
["Evocar Lançador de Fogos de Artifício"] = {
129694,
},
["Velo Dourado Principal"] = {
129737,
},
["Melodia de Flauta de Pã"] = {
129836,
},
["Plantar Semente de Campainha"] = {
129863,
},
["Distração de Salyin"] = {
129864,
},
["Tábuas de Madeira Quebráveis"] = {
129892,
},
["Tábuas de Bambu Quebráveis"] = {
129893,
},
["Pilha de Blocos Quebráveis"] = {
129894,
},
["Serpente das Nuvens Trovejante Augusta"] = {
129918,
},
["Tigre de Montaria Shado-pan Verde"] = {
129932,
},
["Tigre de Montaria Shado-pan Azul"] = {
129934,
},
["Tigre de Montaria Shado-pan Vermelho"] = {
129935,
},
["Plantar Uvas-de-bruxa"] = {
129974,
},
["Plantar Abóbora Jade"] = {
129976,
},
["Plantar Melão Listrado"] = {
129978,
},
["Aura de Desaparecimento do Guerreiro de Terracota"] = {
130067,
},
["Aura de Desaparecimento do Redemoinho de Lâminas"] = {
130070,
},
["Bode de Montaria Marrom"] = {
130086,
},
["Nuvem Flutuante Vermelha"] = {
130092,
},
["Aura de Desaparecimento do Martar"] = {
130108,
},
["Aura de Desaparecimento do Boca-do-inferno"] = {
130112,
},
["Aura de Desaparecimento dos Filhotes Sequestrados"] = {
130119,
},
["Moeda da Sorte de Scotty"] = {
130121,
},
["Bode de Montaria Branco"] = {
130137,
},
["Bode de Montaria Negro"] = {
130138,
},
["+10 de Culinária de Pandária"] = {
130145,
130147,
},
["Evocar Broto Tranquilo"] = {
130146,
},
["Aura de Desaparecimento do Broto Tranquilo"] = {
130156,
},
["Plantar Broto de Flor da Primavera"] = {
130170,
},
["Iluminação"] = {
291372,
303992,
1236652,
},
["Patas Sujas"] = {
1284800,
},
["Chamar Ataque Aéreo"] = {
130373,
},
["Marcar Alvo"] = {
186851,
252103,
},
["Picaretada"] = {
370545,
},
["Sinalizador Nazgrim"] = {
130415,
130871,
},
["Sinalizador do Sully"] = {
130469,
130546,
},
["Quilen Statuette Despawn Aura"] = {
130484,
},
["Espírito da Vida"] = {
130649,
},
["Espírito da Água"] = {
130650,
},
["Beemote Indisciplinado"] = {
130678,
},
["Tentáculo de Jade"] = {
130726,
},
["Bode Doido de Kafa"] = {
130730,
},
["Enxameador Corrompido"] = {
1301331,
},
["Tentando Equipar a Bolsa"] = {
130747,
},
["Excepcional de Força (Escalonando)"] = {
130749,
},
["Maior de Aparo"] = {
130758,
},
["Vênus"] = {
130759,
},
["Podre"] = {
433649,
},
["Iaque Furioso"] = {
130895,
},
["Filho de Gailleon"] = {
130965,
},
["Segurando Pulverizador Antigo"] = {
131063,
},
["Segurando Regador"] = {
131064,
},
["Segurando Arado"] = {
131065,
},
["Arremesse Sementes de Uvas-de-bruxa"] = {
131093,
},
["Arremesse Sementes de Abóbora Jade"] = {
131094,
},
["Arremesse Sementes de Melão Listrado"] = {
131095,
},
["Mordida de Tubarão"] = {
268624,
},
["Marca do Guepardo"] = {
131151,
},
["Espantalho Pandarênico"] = {
131171,
},
["Arrancar"] = {
186839,
},
["Limpar Plantação"] = {
131187,
},
["Segurando Pá"] = {
131188,
},
["Foguete da Flor de Jade"] = {
131200,
131258,
},
["Foguete da Flor de Outono"] = {
131210,
131256,
},
["Coletar Água de Mil Anos"] = {
131230,
},
["Sombras Adentro"] = {
183666,
},
["Minigostosura Mágica"] = {
131307,
},
["Foguete da Aliança"] = {
131317,
171072,
},
["Foguete da Horda"] = {
131318,
171073,
},
["Espigão de Escudo de Ferro Fantasma"] = {
131464,
131928,
},
["Melhores Amigos"] = {
131493,
},
["Banimento Descontrolado"] = {
131510,
},
["Picadinho"] = {
131585,
},
["Elo de Conchas"] = {
131582,
},
["Evocar o Lorde-garra"] = {
131583,
},
["Espírito da Água Pandaren"] = {
131590,
},
["Olho-de-serpente"] = {
131776,
},
["Elmo de Cerveja"] = {
131785,
},
["Levado pelo Vento"] = {
235019,
288391,
},
["Serpente das Nuvens Rubi Trovejante"] = {
132036,
},
["Fênix Pandarênica Cinzenta"] = {
132117,
},
["Fênix Pandarênica Esmeralda"] = {
132118,
},
["Fênix Pandarênica Violeta"] = {
132119,
},
["Relíquias de Guo-Lai"] = {
132278,
},
["Relíquia do Rei Trovão"] = {
132279,
},
["Evocar Cervo Empilhável"] = {
133371,
},
["Canção de Sun-Lute"] = {
132452,
},
["Jogar Pelota"] = {
132480,
},
["Chutar Bola"] = {
132563,
1221338,
},
["Assopra o Apito de Negraluna"] = {
132568,
},
["Mariposa Imperial"] = {
132574,
},
["Bicho-da-seda Imperial"] = {
132580,
},
["Poder JxJ aumentado (Valor de Arma de Duas-mãos JxJ)"] = {
132586,
},
["Sha-cal das Sombras"] = {
132602,
},
["Fruta Podre"] = {
132690,
},
["9º Aniversário do WoW"] = {
132700,
},
["Filhote Espectral"] = {
132759,
},
["Filhote de Negraluna"] = {
132762,
},
["Lâminas Afiadas"] = {
272911,
},
["Moscaluz de Negraluna"] = {
132785,
},
["Evocar Ogudei"] = {
132826,
},
["Bomba Grudenta"] = {
220931,
},
["Pipa Pandarênica de Jade"] = {
133023,
},
["Tubérculo de Raiz-estalo"] = {
133024,
},
["Plantar Fragmento de Portal Instável"] = {
133036,
},
["Fragmento de Portal de Orgrimmar"] = {
136259,
},
["Fragmento de Portal de Ventobravo"] = {
136258,
},
["Fragmento de Portal do Penhasco do Trovão"] = {
136257,
},
["Fragmento de Portal da Cidade Baixa"] = {
136256,
},
["Fragmento de Portal de Luaprata"] = {
136253,
},
["Fragmento de Portal de Altaforja"] = {
136255,
},
["Fragmento de Portal de Darnassus"] = {
136254,
},
["Fragmento de Portal de Exodar"] = {
136252,
},
["Poder Esmagador"] = {
329831,
},
["Bem Abastecido"] = {
134104,
},
["Queimar Suprimentos"] = {
133406,
},
["Supremacia da Horda"] = {
134956,
},
["Supremacia da Aliança"] = {
134946,
},
["Cavucobô Reprogramado"] = {
133476,
},
["Molotov Borraquilha"] = {
133505,
},
["Colocar Sentinela"] = {
344266,
},
["Contratar Mago"] = {
133574,
133781,
},
["Contratar Paladino"] = {
133575,
133782,
},
["Contratar Sacerdote"] = {
133577,
133783,
},
["Contratar Druida"] = {
133579,
133784,
},
["Contratar Guerreiro"] = {
133580,
133785,
},
["Contratar Ladino"] = {
133581,
133786,
},
["Contratar Xamã"] = {
133582,
133787,
},
["Abastecer Portal: Posto Avançado Foguetelouco"] = {
133584,
},
["Abastecer Portal: Orgrimmar"] = {
133585,
},
["Abastecer Portal: Santuário das Duas Luas"] = {
133586,
},
["Banquete do Ponto de Dominação"] = {
133590,
},
["Item - Attacks Proc Mastery"] = {
133631,
},
["Trabalho Manual"] = {
133632,
},
["Contratar Guardas"] = {
133695,
133696,
133697,
133698,
134404,
134405,
},
["Banquete do Ancoradouro do Leão"] = {
133791,
},
["Conjurar Portal: Celesfogo"] = {
133788,
},
["Conjurar Portal: Santuário das Sete Estrelas"] = {
133789,
},
["Conjurar Portal: Ventobravo"] = {
133790,
},
["Destravar Tomo"] = {
133806,
},
["\"Novas\" e \"Melhoradas\" Lentes Infravermelhas de Calor"] = {
133937,
},
["Controle Remoto Universal-Explosão"] = {
133955,
},
["Ressuscita Mascotes de Batalha"] = {
133994,
},
["Memória da Lua Negra"] = {
134013,
140217,
},
["Memória da Lâmina Afiada"] = {
134023,
140216,
},
["Pedra de Regresso de Vol'jin"] = {
134026,
},
["Olhar"] = {
195503,
},
["Memória de Eternévoa"] = {
134039,
140215,
},
["Estandartes da Horda"] = {
134141,
},
["Caixote de Roedores"] = {
134142,
134148,
},
["Obelisco do Engano"] = {
134143,
134149,
},
["Altar da Visão da Mente"] = {
134144,
134150,
},
["Cavucobôs Reprogramados"] = {
134146,
134151,
},
["Estandartes da Aliança"] = {
134147,
},
["Carregado para Caçar Ursos"] = {
134155,
},
["Abrir Baú"] = {
332582,
},
["Golem Celeste"] = {
134359,
139192,
},
["Corrente de Ar Descendente"] = {
214340,
},
["Pedra de Batalha Elemental Impecável"] = {
134448,
},
["Pedra de Batalha Feral Impecável"] = {
134482,
},
["Pedra de Batalha dos Bichos Impecável"] = {
134484,
},
["Pedra de Batalha Voadora Impecável"] = {
134486,
},
["Pedra de Batalha Mágica Impecável"] = {
134487,
},
["Pedra de Batalha Aquática Impecável"] = {
134488,
},
["Pedra de Batalha Mecânica Impecável"] = {
134489,
},
["Pedra de Batalha dos Mortos-vivos Impecável"] = {
134490,
},
["Pedra de Batalha dos Humanoides Impecável"] = {
134491,
},
["Pedra de Batalha dos Draconianos Impecável"] = {
134492,
},
["Pedra de Batalha Elemental Polida"] = {
134494,
},
["Pedra de Batalha Feral Polida"] = {
134495,
},
["Pedra de Batalha Polida"] = {
134496,
},
["Pedra de Batalha Voadora Polida"] = {
134497,
},
["Pedra de Batalha Mágica Polida"] = {
134498,
},
["Pedra de Batalha Aquática Polida"] = {
134499,
},
["Pedra de Batalha Mecânica Polida"] = {
134501,
},
["Pedra de Batalha dos Mortos-vivos Polida"] = {
134502,
},
["Pedra de Batalha dos Humanoides Polida"] = {
134503,
},
["Pedra de Batalha dos Draconianos Polida"] = {
134504,
},
["Gatinho Borralheiro"] = {
134538,
},
["Corcel da Ventania"] = {
134573,
},
["Enchendo o Barril"] = {
134641,
},
["Pedra de Batalha Impecável"] = {
134644,
},
["Fornecer Caldeirão"] = {
134673,
134684,
134923,
},
["Criar Disfarce de Kor'kron"] = {
134731,
},
["Disfarce de Kor'kron"] = {
134734,
141886,
},
["Pedra de Batalha dos Bichos Polida"] = {
134761,
},
["Drenar"] = {
181068,
322065,
},
["Memory Wine Scene: Init"] = {
134868,
},
["Disfarce de Grômulo"] = {
134886,
},
["Espírito do Fogo Pandaren"] = {
134892,
},
["Espírito do Ar Pandaren"] = {
134894,
},
["Espírito da Terra Pandaren"] = {
134895,
},
["Determinação do Soldado Raso"] = {
134944,
},
["Treinamento da AVIN"] = {
134945,
},
["Tenacidade do Bruto"] = {
134953,
},
["Elite Kor'kron"] = {
134954,
},
["Escuta Bem Disfarçada"] = {
134970,
},
["Poção do Poder do Brigão"] = {
134986,
},
["Poção da Astúcia do Brigão"] = {
134987,
},
["Poção da Destreza do Brigão"] = {
134989,
},
["Decodificando"] = {
134993,
167981,
},
["Poção de Cura do Brigão"] = {
134998,
},
["Inicializador de Incorporealidade Incompleta"] = {
135002,
},
["Solução Química de Kafa de Aceleração do Helix"] = {
135011,
},
["Lançar Fruta Podre"] = {
135014,
},
["Dragão do Carrossel"] = {
135022,
},
["Grifo do Carrossel"] = {
135023,
},
["Murloc do Carrossel"] = {
135025,
},
["Foguete do Carrossel"] = {
135026,
},
["Mantícora do Carrossel"] = {
135027,
},
["Poção de Cura Mega Potente do Brigão"] = {
135081,
},
["Favor de Amigo"] = {
135082,
},
["Gerador de Algoritmo de Predição de Ataque"] = {
135088,
},
["Motor de Combustão Externa"] = {
135149,
},
["Pegapega"] = {
135156,
},
["Área de Furtividade"] = {
156136,
},
["Spray Bicho-xô Mão na roda"] = {
135224,
},
["Aranha Descarnada Gigante"] = {
135254,
},
["Abominação Fúngica"] = {
135255,
},
["Sr. Bigglesworth"] = {
135256,
},
["Filhotinho Remendado"] = {
135257,
},
["Arauto das Chamas"] = {
135258,
},
["Diabrete Flamecerne"] = {
135259,
},
["Núcleo de Pedra-borralho"] = {
135261,
},
["Filhote Bravo"] = {
135263,
},
["Chrominius"] = {
135264,
},
["Dragoguarda Garra da Morte"] = {
135265,
},
["Glóbulo de Viscidus"] = {
135266,
},
["Ídolo Anubisath"] = {
135267,
},
["Matamentes em Miniatura"] = {
135268,
},
["Lágrima dos Sin'dorei"] = {
135330,
},
["Engarrafado"] = {
135376,
},
["Pó do Sono Encantado"] = {
135388,
},
["Grande Grifo Encouraçado"] = {
135416,
},
["Grande Mantícora Encouraçada"] = {
135418,
},
["Choque Remoto Reconfigurado"] = {
135422,
},
["Jogar Melancia Podre"] = {
135446,
},
["Lançando Explosivo Instável"] = {
135458,
},
["Jogos Mentais"] = {
440339,
},
["Bomba de Raios"] = {
257531,
},
["Pierre"] = {
138824,
139196,
},
["Grande Comenda do Pescador"] = {
135704,
},
["Laborer's Tool Boss Emote"] = {
135708,
},
["Grande Comenda da Operação: Muralha de Escudos"] = {
135710,
},
["Grande Comenda da Ofensiva de Dominância"] = {
135711,
},
["Grande Comenda dos Andarilhos das Lendas"] = {
135712,
},
["Grande Comenda da Ordem da Serpente das Nuvens"] = {
135713,
},
["Grande Comenda dos Lavradores"] = {
135714,
},
["Grande Comenda Shado-pan"] = {
135715,
},
["Grande Comenda dos Celestiais Majestosos"] = {
135716,
},
["Grande Comenda do Lótus Dourado"] = {
135717,
},
["Grande Comenda dos Klaxxi"] = {
135719,
},
["Battle Rations Boss Emote"] = {
135721,
},
["Brittle Roots Boss Emote"] = {
135724,
},
["Jungle Hops Boss Emote"] = {
135729,
},
["Krasari Iron Boss Emote"] = {
135736,
},
["Liquid Fire Boss Emote"] = {
135740,
},
["Meaty Haunch Boss Emote"] = {
135744,
},
["Misplaced Keg Boss Emote"] = {
135747,
},
["Snake Oil Boss Emote"] = {
135751,
},
["Spirit-Kissed Water Boss Emote"] = {
135756,
},
["Unexploded Cannonball Boss Emote"] = {
135761,
},
["Adorned Sceptre Boss Emote"] = {
135765,
},
["Soggy Journal Boss Emote"] = {
135768,
},
["Inevitabilidade"] = {
278683,
},
["Summon Fennie"] = {
135912,
},
["Petisco de Bicho da Ella"] = {
135935,
},
["Agulha e Linha"] = {
136083,
},
["Identificar Fraqueza"] = {
136084,
},
["Bloqueio de Vapor"] = {
136085,
},
["Graça do Arqueiro"] = {
136086,
},
["Aquece-coração"] = {
136087,
},
["Mira Certeira"] = {
136088,
175633,
},
["Visão Arcana"] = {
136089,
},
["Amuleto do Reparador"] = {
136090,
},
["Bravura Cavaleiresca"] = {
136091,
},
["Durabilidade Superior"] = {
136092,
},
["Convite Encharcado de Sangue"] = {
136149,
},
["Grande Grifo"] = {
136163,
},
["Grande Mantícora"] = {
136164,
},
["Wrathion - OCL - Add Prismatic Socket Effect"] = {
136213,
},
["Gritacéu Encouraçado"] = {
136400,
},
["Polimorfia: Bode"] = {
136426,
},
["Rebento de Horridon"] = {
136471,
},
["Chamando a Fera"] = {
136483,
},
["Grimório Soprante"] = {
136484,
},
["Atacante Horrendo"] = {
136505,
},
["Portal Negro"] = {
136508,
},
["Cartola de Negraluna"] = {
136583,
},
["Boné de Pesca de Negraluna"] = {
136600,
},
["Emancipação Arcana"] = {
136798,
},
["Encantamento de Gura"] = {
136909,
},
["Jogar o Rastejante"] = {
136950,
},
["Sifão de Ressonância"] = {
136970,
},
["Máscara Espiritual"] = {
245469,
},
["Moganita Carregada"] = {
137257,
},
["Panda Vermelho"] = {
137568,
},
["Arenídeo Vivo"] = {
137977,
},
["Espírito Vingativo"] = {
222271,
},
["Realizar Ritual"] = {
423935,
423936,
423937,
},
["Sifonar Cristal"] = {
138072,
},
["Microssentinela Fendessol"] = {
138082,
},
["Morde-joelho Zandalari"] = {
138087,
},
["Encantamento de Haqin"] = {
138110,
},
["Filho de Animus"] = {
138161,
},
["Bolsa do Sobrevivente"] = {
138215,
},
["Purificador"] = {
300990,
},
["Porquinho-espinho Espectral"] = {
138285,
},
["Escornante Atrofiado"] = {
138287,
},
["Alter Item Test"] = {
138369,
},
["Panda Pelossol"] = {
138380,
},
["Panda Nevado"] = {
138381,
},
["Panda da Montanha"] = {
138382,
},
["Insígnia Shado-Pan Roubada"] = {
138417,
},
["Insígnia Klaxxi Roubada"] = {
138418,
},
["Insígnia Celestial Roubada"] = {
138419,
},
["Insígnia do Lótus Dourado Roubada"] = {
138420,
},
["Escornante Primordial de Cobalto"] = {
138423,
},
["Escornante Primordial de Âmbar"] = {
138424,
},
["Escornante Primordial de Ardósia"] = {
138425,
},
["Escornante Primordial de Jade"] = {
138426,
},
["Sabedoria Ancestral Zandalari"] = {
138430,
},
["Gangorra"] = {
144399,
},
["Encantamento de Deng"] = {
138487,
},
["Rare Drop Tracking Quest"] = {
138545,
},
["Raptor Primevo Branco-osso"] = {
138640,
},
["Raptor Primevo Vermelho"] = {
138641,
},
["Raptor Primevo Preto"] = {
138642,
},
["Raptor Primevo Verde"] = {
138643,
},
["Lingote de Aço Relâmpago"] = {
138646,
},
["Rare Ritual Stone Flagquest, OnLoot"] = {
138670,
},
["Disfarce de Escornante"] = {
138686,
},
["Sangue Vital"] = {
138724,
295078,
295165,
},
["Mudança de Tática"] = {
138728,
},
["Item - Proc Stacking Agility"] = {
138757,
},
["Item - Proc Stacking Strength"] = {
138758,
},
["Item - Proc Stacking Intellect"] = {
138790,
},
["Escornante Pigmeu"] = {
138825,
},
["Item - Proc Mana Per Time"] = {
138849,
},
["Item - Proc Mastery On Dodge"] = {
138865,
},
["Gume Planar, Renascido"] = {
138876,
},
["Lua Crescente, Renascida"] = {
138877,
},
["Martelo de Punhodraco, Renascido"] = {
138882,
},
["Trovão, Renascido"] = {
138883,
},
["Flamiguarda, Renascida"] = {
138888,
},
["Lâmina do Coração de Leão, Renascida"] = {
138889,
},
["Item - Proc Haste"] = {
138894,
177090,
177104,
},
["Cria de G'nathus"] = {
138913,
},
["Item - Proc Absorb"] = {
138924,
},
["Proteção Zandalari"] = {
138925,
},
["Essência Flamejante"] = {
138927,
},
["Item - Attacks Proc Agility and Voodoo Gnomes"] = {
138939,
},
["Item - Proc Charges For Strength Transform"] = {
138957,
},
["Item - Spell Damage Proc 100% Critical Strike"] = {
138964,
},
["Item - Proc Charges For Use Absorb"] = {
138968,
},
["Item - Proc Heal Below 35%"] = {
138972,
},
["Barreira de Almas"] = {
138979,
},
["Item - Attacks Proc Highest Rating"] = {
139116,
},
["Item - Crits Proc Intellect"] = {
139134,
},
["Filhote de Ji-Kun"] = {
139148,
},
["Escornante Nanico"] = {
139153,
},
["Item - Crits Proc Stacking Crit"] = {
139171,
},
["Fonte de Energia Peculiar de Jard"] = {
139176,
143743,
},
["Banimento Eterno"] = {
228196,
},
["Item - Proc Charges For Smart Heal"] = {
139190,
},
["Unidade de Refrigeração Avançada"] = {
139197,
},
["Orbe do Guarda-pórtico"] = {
139274,
},
["Pequena Carpa Vermelha"] = {
139361,
},
["Pequena Carpa Azul"] = {
139362,
},
["Pequena Carpa Verde"] = {
139363,
},
["Pequena Carpa Branca"] = {
139365,
},
["Serpente das Nuvens do Gladiador Malevolente"] = {
139407,
},
["Teleporte: Arena de Brig'ga Fea"] = {
139432,
},
["Teleporte: Bar Brigalhada do Bizmo"] = {
139437,
},
["Serpente das Nuvens Trovejante Cobalto"] = {
139442,
},
["Tempestade de Meteoros"] = {
432402,
433358,
},
["Garra de Ji-Kun"] = {
139448,
},
["Propulsor Arcano"] = {
139459,
},
["Pó do Sono"] = {
139488,
},
["Destrancando Portão Antigo"] = {
139489,
},
["Armadilha Rúnica de Gelo"] = {
139490,
},
["Poção de Passos Leves"] = {
139492,
},
["Uma Pedra Comum"] = {
139495,
},
["Pesca com Lança Gumeskuma"] = {
139505,
},
["Asarrubra Encouraçado"] = {
139595,
},
["Destruir Coletor de Mana Fendessol"] = {
139603,
},
["Encantamento de Tirania Gloriosa - Arma"] = {
139631,
},
["Encantamento de Vu"] = {
139657,
},
["Destruir Foco de Mana do Kirin Tor"] = {
139736,
},
["Abrindo Baú Tempestuoso"] = {
139770,
},
["Corta-tornozelo Zandalari"] = {
139932,
},
["Talha-pés Zandalari"] = {
139933,
},
["Morde-dedo Zandalari"] = {
139934,
},
["Lançar Sementes de Campainha"] = {
139975,
},
["Lançar Sementes de Raiz-de-cobra"] = {
139977,
},
["Lançar Sementes Enigma"] = {
139978,
},
["Lançar Sementes de Bulbo do Mago"] = {
139981,
},
["Lançar Sementes de Cactus Cortavento"] = {
139983,
},
["Lançar Sementes de Rapteira"] = {
139986,
},
["Magnificência do Couro"] = {
140040,
},
["Magnificência de Escamas"] = {
140041,
},
["Coração da Serpente"] = {
140050,
},
["Diamante Primevo"] = {
140060,
},
["Insígnia da Ofensiva Fendessol"] = {
140143,
},
["Insígnia Maior da Ofensiva Fendessol"] = {
140144,
},
["Insígnia da Ofensiva do Kirin Tor"] = {
140145,
},
["Insígnia Maior da Ofensiva do Kirin Tor"] = {
140147,
},
["Insígnia do Ataque Shado-Pan"] = {
140152,
},
["Destrancando a Câmara Subterrânea de Lei Shen"] = {
140156,
},
["Evocar Imagem de Wrathion"] = {
140195,
},
["Grande Comenda da Ofensiva do Kirin Tor"] = {
140226,
},
["Grande Comenda da Investida Fendessol"] = {
140228,
},
["Grande Comenda do Ataque Shado-Pan"] = {
140235,
},
["Escornante Primevo Dourado"] = {
140249,
},
["Escornante Primevo Carmesim"] = {
140250,
},
["Sinalizador do Kirin Tor"] = {
140295,
},
["Sinalizador Fendessol"] = {
140300,
},
["Barril de Cerveja"] = {
422465,
},
["Estandarte da Ofensiva do Kirin Tor"] = {
140365,
},
["Estandarte da Investida Fendessol"] = {
140370,
},
["Criar Minério de Ferro Fantasma"] = {
141363,
},
["Criar Kyparita"] = {
141406,
},
["Lobinho Mau"] = {
141433,
},
["Zelador do Viveiro"] = {
141434,
},
["Eterespaço Abissal"] = {
141435,
},
["Planáguas"] = {
141436,
},
["Ondino Maculado"] = {
141437,
},
["Espreitador Presacurva"] = {
141446,
},
["Aniquilador de Bolso"] = {
141447,
},
["Arauto do Caos Inferior"] = {
141448,
},
["Filhote de Águia Fênix"] = {
141449,
},
["Tito"] = {
141450,
},
["Diabrete Bestial"] = {
141451,
},
["Arma"] = {
423956,
423957,
423958,
423959,
423960,
},
["Criar Folha de Chá Verde"] = {
141656,
},
["Criar Papoula-da-chuva"] = {
141657,
},
["Criar Flor-de-seda"] = {
141658,
},
["Criar Lírio-das-neves"] = {
141659,
},
["Criar Chapéu dos Tolos"] = {
141660,
},
["Criar Planta Profanada"] = {
141661,
},
["Raiva Primeva"] = {
289520,
},
["Gahz'rooki"] = {
141789,
},
["Infundir Armadura - Cinto"] = {
141843,
},
["Cientista Louco"] = {
433079,
},
["Infundir Armadura - Peitoral"] = {
141861,
},
["Infundir Armadura - Botas"] = {
141863,
},
["Infundir Armadura - Luvas"] = {
141864,
},
["Infundir Armadura - Elmo"] = {
141865,
},
["Infundir Armadura - Perneiras"] = {
141866,
},
["Infundir Armadura - Ombros"] = {
141867,
},
["Encolhe-corpo Integral"] = {
141917,
},
["Vendo Cores"] = {
141930,
},
["Tambores Espirituais de Sen'jin"] = {
141970,
},
["Fluido Vivo"] = {
142028,
},
["Horror Viscoso"] = {
142029,
},
["Imundito"] = {
142030,
},
["Corcel de Regresso"] = {
142073,
},
["Saque do Cenário Heroico 5.3"] = {
142116,
},
["Guloseima para Ajudantes Inferior"] = {
142204,
},
["Campeão de Briga"] = {
143625,
},
["Val'kyr Não Nascida"] = {
1294046,
},
["Falcodrago Vermelho Encouraçado"] = {
142266,
},
["Inchaço Granabrau"] = {
142278,
},
["Arma Gêiser Shado-Pan"] = {
142325,
},
["Controlar Gerônimo"] = {
142372,
},
["5.3 Scenario - Heroic - Push Loot"] = {
142397,
},
["Encantamento de Aço Inquieto Sangrento – Arma"] = {
142468,
},
["Encantamento de Espírito de Conquista - Arma"] = {
142469,
},
["Falcodrago Azul Encouraçado"] = {
142478,
},
["Caravana Itinerante do Guardião da Lareira"] = {
142515,
},
["Cura Completa"] = {
184914,
},
["Fera Mushan Vultosa do Brigão"] = {
142641,
},
["Pulso"] = {
215264,
},
["Dragão Feérico Encantado"] = {
142878,
},
["Anciente Em Flor"] = {
142880,
},
["5.3 Scenario - Heroic - Push Loot (Guaranteed Loot)"] = {
142901,
},
["Poste de Amarrar de Ferro"] = {
142905,
},
["Corcel Espectral Férreo"] = {
142910,
},
["Estandarte de Batalha Lançanegra"] = {
142915,
},
["Flauta de Xan'tish"] = {
142917,
},
["Pau de Chuva"] = {
142920,
},
["Colocar Caixote de Suprimentos"] = {
142933,
},
["Fincar Estandarte dos Lobo do Gelo"] = {
143414,
151088,
},
["Tecido Celestial e seus Usos"] = {
143626,
},
["Summon Zeradar"] = {
143637,
},
["Pelego Magnífico Endurecido e seus Usos"] = {
143644,
},
["Lingote de Trílio Equilibrado e seus Usos"] = {
143646,
},
["Atirando a Tocha da Chama Selvagem"] = {
143654,
},
["Malandrobô"] = {
143703,
143714,
},
["Abílio"] = {
143732,
},
["Pira Funeral"] = {
447565,
447567,
},
["Prontidão"] = {
145955,
146019,
146025,
},
["Thunderlord Cache Quest Credit"] = {
143926,
},
["Marca da Arrogância"] = {
429241,
436461,
},
["Quest - Default Interact Objective Placement Visual State"] = {
144373,
},
["Defesa Destemida"] = {
335582,
},
["Luluno"] = {
144761,
},
["Manto de Presa Lunar"] = {
144787,
},
["Sopa de Macarrão"] = {
149026,
},
["Sopa de Macarrão Luxo"] = {
144959,
},
["Sopa de Macarrão Tesouro Pandarênico"] = {
144960,
},
["Kit Carrinho de Macarrão"] = {
145038,
},
["Kit Carrinho de Macarrão Luxo"] = {
145061,
},
["Kit Carrinho de Macarrão Tesouro Pandarênico"] = {
145062,
},
["Carrinho de Macarrão"] = {
145166,
},
["Carrinho de Macarrão Luxo"] = {
145169,
},
["Carrinho de Macarrão Tesouro Pandarênico"] = {
145196,
},
["Presa Lunar"] = {
145133,
},
["Kit Grande Carrinho de Macarrão"] = {
145167,
},
["Kit Grande Carrinho de Macarrão Luxo"] = {
145170,
},
["Kit Grande Carrinho de Macarrão Tesouro Pandarênico"] = {
145197,
},
["Aspecto de Presa Lunar"] = {
145255,
},
["Tempestade de Vento"] = {
433256,
433263,
433264,
433265,
},
["Fatias de Romã Temperada"] = {
145305,
},
["Sopa de Brotos Apimentada"] = {
145307,
},
["Manga Gelada"] = {
145308,
},
["Delícia da Fazenda"] = {
145309,
},
["Luxomelos Recheados"] = {
145310,
},
["Omelete Fofo de Penasseda"] = {
145311,
},
["Coletar Cerveja"] = {
145333,
},
["Xu-Fu, Filhote de Xuen"] = {
145696,
},
["Chi-Chi, Filhote de Chi-Ji"] = {
145697,
},
["Yu'la, Filhote de Yu'lon"] = {
145698,
},
["Zao, Cria de Niuzao"] = {
145699,
},
["Glifo de Anjos"] = {
148275,
},
["Pergaminho da Ressurreição"] = {
442201,
},
["Arrogância"] = {
234113,
},
["Item - Attacks Proc Intellect"] = {
146047,
148898,
148907,
},
["Resistência de Niuzao"] = {
146193,
},
["Ímpeto de Xuen"] = {
146195,
},
["Essência de Yu'lon"] = {
146197,
440836,
},
["Espírito de Chi-Ji"] = {
146199,
},
["Item - Feitiços Efeito Secundário Acerto Crítico"] = {
146219,
},
["Criar Cinto"] = {
146236,
146259,
146268,
146276,
168682,
168705,
168718,
168731,
168744,
168757,
181719,
185216,
187906,
187918,
187926,
187934,
240417,
242854,
252887,
254631,
254632,
254633,
254778,
294412,
400676,
421766,
},
["Criar Botas"] = {
146237,
146260,
146269,
146277,
252884,
254624,
254625,
254626,
254780,
294416,
400678,
421756,
469460,
},
["Criar Peito d'Armas"] = {
146238,
146261,
146270,
400668,
421761,
},
["Criar Luvas"] = {
146239,
146263,
146271,
146279,
294406,
400682,
421758,
},
["Criar Elmo"] = {
146240,
146264,
146272,
146280,
168685,
168708,
168721,
168734,
168747,
168760,
181725,
185213,
187903,
187915,
187923,
187931,
240414,
242859,
252895,
254646,
254648,
254649,
254783,
400665,
421763,
},
["Criar Perneiras"] = {
146241,
146265,
146273,
146281,
400671,
421764,
},
["Criar Omoplatas"] = {
146242,
146266,
146274,
146282,
168683,
168706,
168719,
168732,
168745,
168758,
181731,
185215,
187905,
187917,
187925,
187933,
189834,
240416,
242863,
252893,
254637,
254638,
254639,
254773,
},
["Criar Braçadeiras"] = {
146243,
146267,
146275,
146283,
168084,
168712,
168725,
168738,
168751,
168764,
181721,
185205,
187899,
187911,
187919,
187927,
240411,
242842,
252890,
254617,
254622,
254623,
254776,
294418,
400674,
421760,
},
["Criar Anel"] = {
146244,
168103,
168681,
168704,
168717,
168730,
168743,
168756,
181730,
185217,
187907,
240418,
242862,
252883,
254781,
400686,
421773,
},
["Criar Manto"] = {
146246,
168679,
168702,
168715,
168728,
168741,
168754,
181723,
185219,
187909,
240420,
242857,
252892,
254774,
294408,
400684,
421753,
},
["Criar Vestes"] = {
146278,
},
["Item - Efeito Secundário Acerto Crítico"] = {
146286,
177071,
},
["Item - Acertos Efeito Secundário Aceleração"] = {
146295,
},
["Item - Ataques Proc Maestria"] = {
146313,
},
["Item - Cura Efeito Secundário Intelecto"] = {
146315,
148912,
},
["Contemplação Interior"] = {
146323,
},
["Manobras Defensivas"] = {
146344,
},
["Apanhar Grãos"] = {
146349,
},
["Estrategista"] = {
146395,
},
["Essência de Wrathion"] = {
146428,
},
["Tambores da Raiva"] = {
146555,
146613,
},
["Chave-mestra"] = {
146589,
1237238,
},
["Impacto Propagante"] = {
389082,
},
["Shadowmoonwell: Quest Completion"] = {
146611,
},
["Sabre-de-guerra Cruel Kaldorei"] = {
146615,
},
["Cavalo de Guerra Descarnado Cruel"] = {
146622,
},
["Medalhão da Tenacidade Artesanal do Gladiador Malévolo"] = {
146638,
},
["Glifo de Esqueleto"] = {
148266,
},
["Glifo de Evaporação"] = {
148271,
},
["Totem do Caos"] = {
176274,
},
["Açoite do Caos"] = {
317290,
},
["Armadilha de Almas de Gul'dan"] = {
146915,
},
["Elixir de Sabedoria Duradouro"] = {
146939,
},
["Glifo de Pilar de Luz"] = {
148274,
},
["Glifo do Mestre das Armas"] = {
148292,
},
["Glifo de Elemental Liberto"] = {
148270,
},
["Forjar a Armadilha de Almas de Gul'dan"] = {
147002,
},
["Cristal Cantante"] = {
147055,
},
["Glifo de Hinos Inspirados"] = {
148278,
},
["Blingzinho"] = {
147124,
},
["Livro das Eras"] = {
147226,
},
["Sabedoria das eras"] = {
243877,
},
["Proteção Espiritual"] = {
1294330,
},
["Fortitude de Niuzao"] = {
440838,
},
["Fazendo um Desafio"] = {
147286,
},
["Pena ao Vento"] = {
148521,
},
["Fardo da Eternidade"] = {
147343,
},
["Mestre de Armas"] = {
148114,
},
["Elixir dos Espíritos Errantes"] = {
147412,
},
["Comunhão com a Natureza"] = {
147420,
},
["Criar Elmo de Classe"] = {
147433,
147434,
147435,
},
["Orvalho da Manhã Eterna"] = {
147476,
},
["Destruindo"] = {
347129,
},
["Corvo da Tormenta"] = {
147595,
},
["Destrancar Baú de Armadura"] = {
147597,
148099,
148103,
148104,
},
["Pequena Bolsa de Moedas Perenes"] = {
147598,
},
["Leão de Chácara"] = {
446434,
},
["Destrancando Tesouro Afundado"] = {
147604,
},
["Elmo Amaldiçoado do Esfregador"] = {
147643,
},
["Chuva de Sapos"] = {
147709,
},
["Cabeça de Escama-escarlate Arrancada"] = {
147728,
},
["Glifo do Sha"] = {
148276,
},
["Glifo de Raptores Espirituais"] = {
148281,
},
["Ativando"] = {
302513,
302624,
309460,
312743,
335664,
351760,
},
["Esqueleto"] = {
147963,
},
["Elemental Liberto"] = {
147970,
},
["Evaporação"] = {
147971,
},
["Pilar de Luz"] = {
147974,
},
["Medidor de Tempo de Bronze Curioso"] = {
147985,
147988,
},
["Evoca o Navio Fantasma Vazúvio"] = {
148026,
},
["Duendezinho Folhacinza"] = {
148046,
},
["Filhote de Garça de Lazúli"] = {
148047,
},
["Bombinha Pavio Preto"] = {
148049,
},
["Gotícula de Rubi"] = {
148050,
},
["Dente-de-leão Bagunceiro"] = {
148051,
},
["Pequena Áspide da Morte"] = {
148052,
},
["Gotícula de Y'Shaarj"] = {
148058,
},
["Shazinho Pegajoso"] = {
148059,
},
["Dançarino Névoa de Jade"] = {
148060,
},
["Kovok"] = {
148061,
},
["Chama Sinistra"] = {
148062,
},
["Cervejante Forte"] = {
148063,
},
["Caranguejo Garrespinha"] = {
148066,
},
["Rãzinha Gulosa"] = {
148067,
},
["Hinos Inspirados"] = {
148074,
},
["Raptores Espirituais"] = {
148079,
},
["Ancestrais Persistentes"] = {
148080,
},
["Evocar Familiar Elemental"] = {
148118,
},
["Cavalheiro nos Trinques"] = {
148206,
},
["Consumir Gororoba Ôgrica"] = {
148238,
},
["Princesinha"] = {
148244,
},
["Pirata Medonho"] = {
148245,
},
["Laçarote Rosa"] = {
148246,
},
["Glifo de Ancestrais Remanescentes"] = {
148282,
},
["Máscara da Raiva"] = {
148361,
},
["Máscara do Medo"] = {
148366,
},
["Máscara do Ódio"] = {
148367,
},
["Máscara da Violência"] = {
148368,
},
["Defensor Celestial"] = {
149228,
},
["Pauladas"] = {
148373,
},
["Incensário da Agonia Eterna"] = {
148385,
},
["Cinzas Pretas"] = {
148386,
},
["Cinzas Brancas"] = {
148388,
},
["Prole de Galakras"] = {
148392,
},
["Lobo de Guerra Kor'kron"] = {
148396,
},
["Jaganata Kor'kron"] = {
148417,
},
["Porquinho-espinho Vingativo"] = {
148427,
},
["Fera Mushan Courogris"] = {
148428,
},
["Juramento do Vigilante do Fogo"] = {
148429,
},
["Ventos do Tempo"] = {
148446,
},
["Serpente das Nuvens Ônix Trovejante"] = {
148476,
},
["Bruma Jade"] = {
148523,
},
["Erva Bruxuleante"] = {
148525,
},
["Seda Grudenta"] = {
148526,
},
["Enxameante Gu'chi"] = {
148527,
},
["Casco de Santola"] = {
148528,
},
["Balada do Marinheiro Perdido no Tempo"] = {
148529,
},
["Porquinho-espinho Harmonioso"] = {
148530,
},
["Palavra Derretida de Ordos"] = {
148533,
},
["Campainha da Morte de Ordon"] = {
148534,
},
["Chama Morredoura"] = {
148537,
},
["Adagas Negroflama"] = {
148538,
},
["Tempestade de Neve"] = {
173120,
},
["Pedra de Chuva"] = {
148547,
},
["Pedra de Nevasca"] = {
148548,
},
["Pedra de Cinzas"] = {
148549,
},
["Pedra do Entardecer"] = {
148550,
},
["Espírito Flamejade"] = {
148552,
},
["Forno Eterno"] = {
148553,
},
["Esporos Estranhos"] = {
148554,
},
["Musgo Dourado"] = {
148558,
},
["Grogue Espectral"] = {
148565,
},
["Ajudante Pútrido do Inverno"] = {
148567,
},
["Usando Controlador de Voador"] = {
148577,
},
["Going Undercover: Force Reaction"] = {
148593,
},
["Aura de Dispensa da Tripulação da Craca"] = {
148596,
},
["Convocar Tripulação da Craca"] = {
148597,
},
["Serpente das Nuvens do Gladiador Tirano"] = {
148618,
},
["Serpente das Nuvens do Gladiador Atroz"] = {
148619,
},
["Serpente das Nuvens do Gladiador Orgulhoso"] = {
148620,
},
["Núcleo Cauterizante"] = {
148623,
},
["Mushan Courogris Furioso"] = {
148626,
},
["Placa de Aviso"] = {
148627,
},
["Lanterna do Céu"] = {
148684,
},
["Evocar Mestre Cervejeiro Espectral"] = {
148732,
},
["Evocar Andarilho do Vento Espectral"] = {
148733,
},
["Evocar Tecelão da Névoa Espectral"] = {
148734,
},
["Criar Lavalliere"] = {
148740,
},
["A União Faz a Força"] = {
271546,
},
["Criar Raridade"] = {
148746,
},
["Planador Dourado"] = {
148773,
},
["Force Cast - Journal 1 Response"] = {
148863,
},
["Force Cast - Journal 2 Response"] = {
148864,
},
["Force Cast - Journal 3 Response"] = {
148866,
},
["Fagulhas"] = {
219574,
},
["Item - Heals Proc Intellect"] = {
148909,
},
["Coragem"] = {
345743,
},
["Beber Goró do Macaco Louco"] = {
305441,
},
["Salto do Detector de Perigo"] = {
149013,
},
["Fugindo do Perigo"] = {
149018,
},
["X.A.P.A. de Dragão"] = {
149023,
},
["Evocando o Coração de Fernus"] = {
149073,
},
["Criar Cristal de Sha"] = {
149087,
},
["Bolsa da Sabedoria Duradoura"] = {
149222,
},
["Bolsa Grande da Sabedoria Duradoura"] = {
149223,
},
["Visão do Tempo Cena 1"] = {
149370,
},
["Visão do Tempo Cena 2"] = {
149371,
},
["Visão do Tempo Cena 3"] = {
149372,
},
["Visão do Tempo Cena 4"] = {
149373,
},
["Visão do Tempo Cena 5"] = {
149374,
},
["Visão do Tempo Cena 6"] = {
149375,
},
["Pó Explosivo Rocha Negra"] = {
149511,
},
["Sabotar Canhão"] = {
149517,
},
["Cãonhaquinho de Alterac"] = {
149787,
},
["Sinalizador de D'kaan"] = {
149791,
},
["Murquixote"] = {
149792,
},
["Machado de Garloc"] = {
149797,
},
["Hipogrifo Esmeralda"] = {
149801,
},
["Goblin do Tesouro"] = {
149810,
},
["Corrida"] = {
149821,
},
["Asas de Água"] = {
149855,
},
["Lâmina de Kroga"] = {
149882,
},
["Longe de Invulnerável: Lâmina de Kroga 02"] = {
150066,
},
["Martelo de Rakish"] = {
149926,
},
["Damage Absorber - Gives Speed Boost"] = {
149935,
},
["Longe de Invulnerável: Machado de Garloc Pego"] = {
150065,
},
["Fazer Poder Perto dos Veios Minerais"] = {
150081,
},
["Longe de Invulnerável: Martelo de Rakish Pego"] = {
150093,
},
["Gancho do Senhor do Trovão"] = {
150258,
},
["Signo de Karabor"] = {
150317,
},
["OnDamage Proc Detector"] = {
150355,
},
["Fragmento do Caos"] = {
174014,
1248973,
},
["Espírito Furiachama"] = {
150806,
},
["QA Test Spell -  [DNT]"] = {
150808,
},
["Prisão do Caos"] = {
181098,
},
["Cavar"] = {
370349,
},
["Spray de Ódio no Javali"] = {
150916,
},
["Power Lobber Missile - Tripwire"] = {
150929,
},
["Raio de Cristal de Mellosita"] = {
151050,
151536,
151724,
},
["10º Aniversário do WoW"] = {
150986,
},
["Rasgo do Caos"] = {
472696,
472852,
472859,
472866,
},
["Talismãs Vinculadores"] = {
151085,
},
["Ovo Vazio"] = {
456505,
},
["Vínculo Elemental"] = {
399242,
},
["Almas Vinculadas"] = {
288802,
},
["Teleporte: Minas de Escória do Malho Sangrento"] = {
151895,
},
["Adaptação"] = {
274072,
336135,
},
["Ritual de Sacrifício"] = {
279966,
},
["Sabotar Máquina de Guerra"] = {
152324,
},
["Iceberg Saculejante de Bipsi"] = {
152421,
},
["Armas da Horda de Ferro"] = {
152666,
152675,
},
["Espasmos de Morte"] = {
278659,
},
["Send Event"] = {
228544,
},
["Gatilho"] = {
210696,
},
["Roubar Gronn de Ferro"] = {
152823,
},
["Laçar Poder"] = {
316043,
},
["Solução do Gasganete"] = {
152958,
},
["RRP Test Spell"] = {
153061,
193616,
},
["Espinho da Morte"] = {
354731,
364926,
},
["Evocar Ancestrais"] = {
1264356,
},
["Aura"] = {
425472,
},
["Açoitador Vil"] = {
254271,
},
["Devastacéu de Ferro"] = {
153489,
},
["Enviar Evento"] = {
222304,
222429,
222435,
225475,
225483,
225490,
234832,
},
["Criar Minério de Ferro Draenoriano"] = {
153702,
},
["Criar Minério de Prata"] = {
153811,
},
["Criar Minério de Estanho"] = {
153812,
},
["Criar Minério de Ouro"] = {
153813,
},
["Criar Minério de Ferro"] = {
153814,
},
["Criar Minério de Tório"] = {
153815,
},
["Criar Minério de Veraprata"] = {
153816,
},
["Criar Minério de Mithril"] = {
153817,
},
["Criar Minério de Ferrovil"] = {
153818,
},
["Criar Minério de Adamantita"] = {
153819,
},
["Criar Minério de Etérnio"] = {
153820,
},
["Criar Minério de Kório"] = {
153821,
},
["Criar Minério de Cobalto"] = {
153822,
},
["Criar Minério de Saronita"] = {
153823,
},
["Criar Minério de Obsídio"] = {
153824,
},
["Criar Minério de Elemêntio"] = {
153825,
},
["Criar Minério de Pirita"] = {
153826,
},
["Granada Grudenta"] = {
168655,
},
["Criar Língua-de-áspide"] = {
153838,
},
["Criar Líquen-antigo"] = {
153839,
},
["Criar Véu-de-azshara"] = {
153841,
},
["Criar Ervacega"] = {
153842,
},
["Criar Cravespinho"] = {
153843,
},
["Criar Ervamossa"] = {
153844,
},
["Criar Cinzanilha"] = {
153845,
},
["Criar Urtiga-morta"] = {
153846,
},
["Criar Dentes-de-dragão"] = {
153847,
},
["Criar Folha-de-sonho"] = {
153848,
},
["Criar Glória Sonhadora"] = {
153849,
},
["Criar Raiz-telúrica"] = {
153850,
},
["Criar Some-folha"] = {
153851,
},
["Criar Vilerva"] = {
153852,
},
["Criar Folha-de-fogo"] = {
153853,
},
["Criar Ignídea"] = {
153854,
},
["Criar Cogumelo-fantasma"] = {
153855,
},
["Criar Trevo Dourado"] = {
153856,
},
["Criar Sonsona-dourada"] = {
153857,
},
["Criar Espinheira-dourada"] = {
153858,
},
["Criar Musgo-de-tumba"] = {
153859,
},
["Criar Sangue-de-Grom"] = {
153860,
},
["Criar Coronália"] = {
153861,
},
["Criar Chapéu-de-gelo"] = {
153862,
},
["Criar Gelocardo"] = {
153863,
},
["Criar Bigode-de-Hadggar"] = {
153864,
},
["Criar Sangue-real"] = {
153865,
},
["Criar Flor-de-lich"] = {
153866,
},
["Criar Raiz-da-vida"] = {
153867,
},
["Criar Magi-real"] = {
153868,
},
["Criar Manacardo"] = {
153869,
},
["Criar Sálvia-prata-da-montanha"] = {
153870,
},
["Criar Floretérea"] = {
153871,
},
["Criar Vinha-do-pesadelo"] = {
153872,
},
["Criar Lótus Roxo"] = {
153873,
},
["Criar Trapovéu"] = {
153874,
},
["Criar Limágoa"] = {
153875,
},
["Criar Tempesvina"] = {
153876,
},
["Criar Estrangulalga"] = {
153877,
},
["Criar Ervassol"] = {
153878,
},
["Criar Cardo-veloz"] = {
153879,
},
["Criar Rosa-de-talandra"] = {
153880,
},
["Criar Teropinha"] = {
153881,
},
["Criar Lírio-tigre"] = {
153882,
},
["Criar Jasmim-do-crepúsculo"] = {
153883,
},
["Criar Azorrague."] = {
153884,
},
["Criar Ácera-agreste"] = {
153885,
},
["Criar Minério de Titânio"] = {
153890,
},
["Debug - Garrison - Spellbar- Parent"] = {
153915,
},
["Moa Mecânica"] = {
153982,
},
["Evocar Thaelin Forjanegra"] = {
154042,
},
["Criar Lingote de Aço Draenoriano"] = {
154161,
},
["Inspecionando"] = {
1245439,
1246358,
},
["Aprender Especialização de Guarnição: Portal de Chamada"] = {
154471,
},
["Atualizar Auras/Fases do Jogador Após 0,5 s"] = {
154665,
},
["Seguidora: Ferreira Na'shra"] = {
154672,
},
["Rolezeiro Bate–bate"] = {
154694,
},
["Atropelador de Bate-bate"] = {
154696,
},
["Canhão de Bate-bate"] = {
154697,
},
["Morteiro de Bate-bate"] = {
154698,
},
["Incendiário de Bate-bate "] = {
154699,
},
["Criar Tonque Inferno"] = {
154701,
},
["Sal Rochafunda"] = {
154807,
},
["Administrando Antídoto"] = {
154883,
},
["Evocar Mini Portal Negro"] = {
154919,
},
["Destrancando Baú"] = {
155038,
411436,
},
["Trompa de Guerra do Mestre da Arena"] = {
155042,
},
["Libertando"] = {
254830,
},
["Holograma Pessoal"] = {
155111,
162214,
},
["Refinar Meteorito"] = {
155445,
},
["Presa de Elekk Blindado"] = {
155447,
},
["Cogumelo do Destino"] = {
155449,
},
["Ignição da Alma"] = {
345214,
345251,
423611,
},
["Esquilo Fervido no Caos"] = {
155485,
},
["Soro Rejuvenescedor"] = {
326376,
},
["enchant gloves - test"] = {
155692,
},
["Corvo Medonho"] = {
155741,
},
["Filhote Medonho"] = {
155748,
},
["Estrelita de Ferro"] = {
155838,
},
["Capacete de Mergulho de Pele de Sapo"] = {
155853,
},
["Mina de Linha da Horda de Ferro"] = {
155918,
},
["Incandescer"] = {
432442,
433362,
},
["Chamado das Sombras"] = {
331993,
},
["Racha-Míssil de Olhatorto"] = {
156050,
},
["Filamento de Megawatt"] = {
156061,
162203,
},
["Frasco de Agilidade Draenoriano Maior"] = {
156064,
156569,
},
["Frasco Draenoriano de Versatilidade"] = {
156067,
},
["Frasco de Aceleração de Draenor"] = {
156069,
},
["Frasco de Intelecto Draenoriano"] = {
156070,
156563,
},
["Frasco de Força Draenoriano"] = {
156071,
156564,
},
["Frasco de Versatilidade Draenoriano"] = {
156072,
},
["Frasco de Agilidade Draenoriano"] = {
156073,
156561,
},
["Frasco de Armadura de Draenor"] = {
156074,
156567,
},
["Gambiarra do Thaelin"] = {
156075,
},
["Frasco de Vigor Draenoriano"] = {
156077,
156568,
},
["Frasco de Aceleração de Draenor Maior"] = {
156078,
},
["Frasco de Intelecto Draenoriano Maior"] = {
156079,
156571,
},
["Frasco de Força Draenoriano Maior"] = {
156080,
156572,
},
["Frasco Draenoriano de Versatilidade Maior"] = {
156081,
},
["Frasco de Espírito de Draenor Maior"] = {
156082,
},
["UNUSED"] = {
156083,
156481,
156562,
156565,
156566,
156570,
156573,
156574,
156575,
},
["Frasco de Vigor Draenoriano Maior"] = {
156084,
156576,
},
["Explosão de Bomba de Piche"] = {
156101,
},
["Sombras Convulsas"] = {
176874,
},
["Encolhedor de Mundo"] = {
156132,
162206,
},
["Choque de Lava"] = {
273448,
},
["Poção de Agilidade Draenoriana"] = {
156423,
156577,
},
["Poção de Intelecto Draenoriana"] = {
156426,
156578,
},
["Poção de Força Draenoriana"] = {
156428,
156579,
},
["Poção de Versatilidade Draenoriana"] = {
156430,
156580,
},
["Poção de Mana Canalizado Draenoriana"] = {
156432,
156581,
},
["Poção de Mana Draenoriana"] = {
156436,
156582,
},
["Tônico Curativo"] = {
156438,
172540,
},
["Poção de Rejuvenescimento Draenoriana"] = {
156445,
156584,
},
["Estrela Negra"] = {
369774,
397632,
397634,
397636,
},
["Pedra Filosofal Draenoriana"] = {
156560,
157136,
},
["Óleo de Crescente"] = {
156585,
},
["Caldeirão do Alquimista"] = {
160434,
},
["Catalisador Alquímico"] = {
156587,
},
["Catalisador Alquímico - Ervígnea"] = {
156588,
},
["Catalisador Alquímico - Papa-mosca"] = {
156589,
},
["Catalisador Alquímico - Florestrela"] = {
156590,
},
["Alquimia Primeva"] = {
156591,
},
["Catalisador Alquímico - Orquídea"] = {
156592,
},
["Catalisador Alquímico - Lótus"] = {
156593,
},
["Um Tratado sobre Alquimia de Draenor"] = {
156614,
},
["Soro de Mutação"] = {
156624,
},
["Lembrança do Lobo do Gelo Veterano"] = {
156654,
},
["GUMM-E"] = {
156756,
},
["Silenciador Neural"] = {
156779,
},
["Santa Granada de Mão da Resistência Renovada"] = {
156899,
},
["Romper Selo"] = {
356221,
},
["template"] = {
157016,
},
["Caule de Erválgida Quebrado"] = {
157022,
},
["Caule de Ervígnea Quebrado"] = {
157023,
},
["Néctar de Papa-mosca de Gorgrond"] = {
157024,
},
["Pétala de Florestrela"] = {
157025,
},
["Pétala de Ponta-de-seta de Nagrand"] = {
157027,
},
["Pétala de Orquídea de Talador"] = {
157028,
},
["Cequatrum Rocha Negra"] = {
157067,
},
["Teleporte do Buraco de Minhoca"] = {
250796,
299083,
299084,
324031,
},
["Garra do Caos"] = {
253793,
},
["Fragmento de Rocha Negra"] = {
157516,
},
["Pepita de Ferro Verdadeiro"] = {
157517,
},
["Chapéu de Frutas Fascinante"] = {
157737,
},
["Trituralma"] = {
176602,
},
["Isca de Sorrateiro Sem-queixo"] = {
158031,
},
["Verificar Temperatura"] = {
158033,
},
["Isca de Pestana Gordo"] = {
158034,
},
["Isca de Esturjão Cego do Lago"] = {
158035,
},
["Isca de Amonita de Fogo"] = {
158036,
},
["Isca de Escorpião do Mar"] = {
158037,
},
["Isca de Enguia Abissal"] = {
158038,
},
["Isca de Azorrague Aguanegra"] = {
158039,
},
["Abominaçãozinha"] = {
158261,
},
["Purificar a Alma"] = {
158278,
},
["Item - Dummy - 6.0 Ilvl Example Aura"] = {
158316,
},
["Item - Dummy - 6.0 Ilvl Example Aura [Wordy]"] = {
158352,
},
["Chapéu de Safári Selvagem"] = {
158474,
},
["Reforço Festivo"] = {
158483,
},
["Batata Quente Goblínica"] = {
158484,
},
["Chapéu de Safári"] = {
158486,
},
["Competição de Fisiculturismo Goblínico"] = {
158490,
},
["Bola de Praia de Couro"] = {
158515,
},
["Urso Polar Surpresa"] = {
158526,
},
["Emboscar Libélula"] = {
158533,
},
["Controlador Mental"] = {
158581,
},
["Dissipação Arcana"] = {
158647,
},
["Lançar as Chamas"] = {
158653,
},
["Debug - Garrison - Attack Event - Spellbar"] = {
158680,
},
["Feromônios de Peixe"] = {
158693,
},
["Sopro de Acerto Crítico"] = {
158877,
158880,
158892,
158907,
},
["Sopro de Aceleração"] = {
158878,
158893,
158895,
158908,
},
["Sopro de Maestria"] = {
158879,
158894,
158909,
158910,
},
["Sopro de Versatilidade"] = {
158881,
158896,
158911,
},
["Dádiva de Acerto Crítico"] = {
158884,
158887,
158899,
158914,
},
["Dádiva de Aceleração"] = {
158885,
158900,
158902,
158915,
},
["Dádiva de Maestria"] = {
158886,
158901,
158916,
158917,
},
["Dádiva de Versatilidade"] = {
158889,
158903,
158918,
},
["Retalhos de Pelego de Fera Cru"] = {
159069,
},
["Munição Incendiária"] = {
264762,
265099,
},
["Caçada"] = {
1245050,
1245054,
1253219,
},
["Marca do Senhor do Trovão"] = {
159235,
},
["Marca da Mão Despedaçada"] = {
159236,
},
["Sobrinhas"] = {
159296,
},
["Saraivada"] = {
436565,
436571,
},
["Viagem nos Ventos"] = {
390783,
},
["Cenoura Louca"] = {
159581,
},
["Fome Insaciável"] = {
353699,
364752,
},
["Marca do Brado Guerreiro"] = {
159671,
},
["Marca do Lobo do Gelo"] = {
159672,
},
["Marca da Lua Negra"] = {
159673,
},
["Marca da Rocha Negra"] = {
159674,
},
["Coração do Leão"] = {
364416,
},
["Rajada de Gelo"] = {
159904,
},
["Mapa do Tesouro: Serra Fogofrio"] = {
159960,
},
["Ressuscitando"] = {
426874,
},
["Flores Misteriosas"] = {
160093,
},
["Seguidor: Lokra"] = {
160096,
},
["Evocar Retalhador"] = {
265293,
},
["Evocar Equipe de Morteiro Enânica"] = {
160178,
},
["Tratado sobre Mineração em Draenor"] = {
160315,
},
["Compêndio das Plantas de Draenor"] = {
160319,
},
["Guia de Esfolamento em Draenor"] = {
160321,
},
["Guia para Pescar em Draenor"] = {
160326,
},
["Introdução à Culinária de Draenor"] = {
160360,
},
["Sussurros Enlouquecedores"] = {
222046,
},
["Bicortante Mecânico"] = {
160403,
162209,
},
["Alma Atormentada"] = {
1306916,
},
["Chamas Instáveis"] = {
279899,
},
["Botas Fumegantes"] = {
160688,
},
["Garrison - Event - Roll Random Event, Stage 1 (Force Alternate Stage 1 Attack)"] = {
160713,
},
["Banquete Sangrento"] = {
160740,
173978,
},
["Álcool Excepcional"] = {
160748,
},
["Item - Attacks Proc Critical Strike"] = {
160819,
},
["Garrison Attack - Debug Event - Begin"] = {
160870,
},
["Garrison Attack - Debug Event - Start Stage 1"] = {
160871,
},
["Guarnição - Atacar - Limpeza do ataque"] = {
160875,
},
["Garrison Attack - Debug Event - Progress - Stage 1 and 2"] = {
160876,
},
["Debug - Garrison - Spellbar - Attack Debug Event"] = {
160878,
},
["Banquete das Águas"] = {
160914,
173979,
},
["Bife Nutritivo de Elekk"] = {
160958,
},
["Presunto da Rocha Negra"] = {
160962,
},
["Talbuque Tostado"] = {
160966,
},
["Fera-do-rio na Brasa"] = {
160968,
},
["Crepe de Rylak"] = {
160969,
},
["Salsichas de Fenoceronte"] = {
160971,
},
["Escorpião no Vapor"] = {
160973,
},
["Enguia Grelhada"] = {
160978,
},
["Ensopado de Esturjão"] = {
160979,
},
["Bolos para Pestana Gordo"] = {
160981,
},
["Lula-fogueira"] = {
160982,
},
["Ensopado de Sorrateiro"] = {
160983,
},
["Filé com Peixe de Talador"] = {
160984,
},
["Churrasco da Rocha Negra"] = {
160986,
},
["Ensopado de Gelito"] = {
160987,
},
["Surpresa de Pestana"] = {
160989,
},
["Crepes de Lula"] = {
160999,
},
["Ensopado de Gorgrond"] = {
161000,
},
["Peixe-sabre Crescente Pequeno"] = {
161131,
},
["Elixir da Clareza"] = {
161135,
},
["Peixe-sabre Crescente"] = {
161225,
},
["Peixe-sabre Crescente Enorme"] = {
161226,
},
["Sorrateiro Sem-queixo Pequeno"] = {
161230,
},
["Esturjão Cego do Lago Pequeno"] = {
161231,
},
["Pestana Gordo Pequeno"] = {
161232,
},
["Amonita de Fogo Pequena"] = {
161234,
},
["Escorpião do Mar Pequeno"] = {
161237,
},
["Enguia Abissal Pequena"] = {
161241,
},
["Azorrague Aguanegra Pequeno"] = {
161261,
},
["Azorrague Aguanegra"] = {
161266,
},
["Enguia Abissal"] = {
161267,
279205,
},
["Escorpião do Mar"] = {
161269,
},
["Amonita de Fogo"] = {
161270,
},
["Esturjão Cego do Lago"] = {
161272,
},
["Pestana Gordo"] = {
161273,
},
["Sorrateiro Sem-queixo"] = {
161274,
},
["Azorrague Aguanegra Enorme"] = {
161275,
},
["Enguia Abissal Enorme"] = {
161276,
},
["Escorpião do Mar Enorme"] = {
161277,
},
["Amonita de Fogo Enorme"] = {
161279,
},
["Esturjão Cego do Lago Enorme"] = {
161281,
},
["Pestana Gordo Enorme"] = {
161283,
},
["Sorrateiro Sem-queixo Enorme"] = {
161284,
},
["Arma S.N.U.R.F."] = {
161398,
},
["Trocar"] = {
161399,
},
["Blingtron 5000"] = {
161414,
162218,
},
["Tubérculo de Raiz-estrela"] = {
161495,
},
["Bico-de-grão Régio"] = {
161643,
},
["Extrator de Gás Goren"] = {
161775,
},
["Um Tratado sobre Escrivania Draenoriana"] = {
161789,
},
["Suprimentos de Engenharia"] = {
161836,
},
["Olho Malévolo"] = {
161940,
},
["Guia: Desvencilhar"] = {
162116,
},
["Javali de Gelo Mecânico Realista"] = {
162135,
162210,
},
["Mecanóculos Cibergenéticos"] = {
162195,
},
["Mecanóculos de Visão Noturna"] = {
162196,
},
["Mecanóculos de Plasma"] = {
162197,
},
["Mecanóculos Guardafiada"] = {
162198,
},
["Retalhador da Retalha-ferro"] = {
162199,
},
["Parte-mísseis de Olhatorto"] = {
162202,
},
["Kit de Planador Goblínico"] = {
162204,
},
["Saque-o-rangue de Findle"] = {
162205,
},
["Furtivex 54"] = {
162207,
},
["Ultra Canivete \"Só-isso?\" Gnômico"] = {
162208,
},
["Centrífuga Buraco de Minhoca"] = {
162216,
},
["Trocatiro"] = {
162217,
},
["Veredito Final"] = {
337247,
},
["Armadura Calcinante"] = {
334456,
},
["Transmutado"] = {
162313,
},
["Rugido Encorajador"] = {
290033,
},
["Granada de Fumaça"] = {
162334,
},
["Transformar em Recurso da Guarnição"] = {
162367,
170888,
175836,
176549,
},
["Pérola Brilhante"] = {
162402,
},
["Tintura Transmutada"] = {
162403,
},
["Bônus de Miçanga Brilhosa TESTE"] = {
162426,
},
["Fetiche Samedi"] = {
162495,
},
["Aprender Especialização da Guarnição: Carregamento de Peixe"] = {
162527,
},
["Elixir das Sombras Elevado"] = {
162565,
},
["Pergaminho de Teleporte em Massa"] = {
162568,
164202,
164203,
},
["Amputando"] = {
162618,
},
["Pedra de Batalha de Treino de Teste"] = {
162784,
},
["Deque de Ferro"] = {
162887,
},
["Deque da Lua"] = {
162889,
},
["Deque da Guerra"] = {
162890,
},
["Deque das Visões"] = {
162891,
},
["Pó Mágico"] = {
162906,
},
["Ampulheta Alada"] = {
162914,
},
["Crânio da Guerra"] = {
162916,
},
["Distintivo do Cavaleiro"] = {
162918,
},
["Bolsa de Morfeu"] = {
162920,
},
["Poste de Amarrar do Pesadelo"] = {
162979,
},
["Pedra de Treinamento Feral"] = {
162984,
370240,
},
["Pesadelo Forjado para a Guerra"] = {
163024,
},
["Aniquilador Sorridente"] = {
163025,
},
["Escama de Dragão Enegrecida"] = {
163164,
},
["Escama Abissal"] = {
163168,
},
["Escala Prismática"] = {
163171,
},
["Escama de Dragão Gelada"] = {
163179,
},
["Quitina Nerubiana"] = {
163186,
214492,
},
["Escama de Yormungar"] = {
163188,
},
["Couro Grosso de Fenoceronte"] = {
163190,
},
["Couro Imbuído em Cristal"] = {
163191,
},
["Escamas Vis"] = {
163193,
},
["Pelego Vil"] = {
163195,
},
["Escamas de Dragão Etéreo"] = {
163202,
},
["Escamas de Naja"] = {
163203,
},
["Escamas de Vento"] = {
163204,
},
["Tomando Notas"] = {
314224,
},
["Prisma Refletor"] = {
163219,
170731,
},
["Carta de Negraluna de Draenor"] = {
163294,
},
["Pira"] = {
163349,
},
["Abrindo a porta dos fundos"] = {
163381,
},
["Garrison Ambient, Axe Sticks, For Players, Check Target"] = {
163427,
},
["Lentes Focalizadoras Prismáticas"] = {
163441,
170732,
},
["Bomba de Inhaca Tenebrosa"] = {
163522,
},
["Pó Brilhante"] = {
278917,
},
["Tocar Harpa"] = {
346012,
},
["Item - Dano instantâneo de efeito secundário de arma de duas mãos"] = {
163721,
},
["Item - Dano AdE instantâneo de efeito secundário de arma de duas mãos"] = {
163722,
},
["Item - Efeito Secundário do Berloque - Evocar Guardião"] = {
163727,
},
["Aprender Especialização da Guarnição: Pescando Iscas"] = {
163738,
},
["Aprender Especialização da Guarnição: Cavernícola"] = {
163739,
},
["Mordida Fria"] = {
163759,
},
["Guardião da Geada"] = {
163764,
},
["Jogar Peixe"] = {
163769,
},
["Enfaixando"] = {
258650,
267467,
297415,
303713,
354656,
401534,
},
["C5"] = {
163879,
},
["Feixe Brilhante"] = {
163909,
},
["Lança-chamas QR58"] = {
163949,
},
["Foguete destruidor G-14"] = {
164197,
},
["Terogarrinha"] = {
164212,
},
["Contratar Ka'la dos Lobos de Gelo"] = {
164268,
},
["Contratar Daleera Presa Lunar"] = {
164316,
},
["Criar Disfarce Sargerei"] = {
164321,
},
["Comungar com Drek'Thar"] = {
164326,
},
["Disfarce Sargerei"] = {
164352,
176567,
},
["Carregar Cristal"] = {
202594,
},
["Evocar Vexin"] = {
164433,
},
["Garras Afiadas"] = {
268517,
},
["Evocar Demônio"] = {
180284,
463942,
},
["Fôlego Roubado"] = {
169291,
},
["Anel de Espinhos"] = {
164987,
},
["Posicionar Efígies Ilusórias"] = {
165110,
},
["Roupa Goren"] = {
165120,
},
["Amuleto de Sangarra"] = {
165185,
},
["Crédito de Abate"] = {
319926,
},
["Quebrador de Pedras"] = {
405075,
},
["Comungar com Nobambo"] = {
165306,
},
["Evocar Rexxar"] = {
460306,
},
["Fincar Estandarte"] = {
272019,
292178,
375846,
1218068,
},
["Égide Arcana"] = {
1234424,
1234425,
1234426,
},
["Item - Dano instantâneo de efeito secundário de arma de uma mão"] = {
165678,
},
["Aprender Especialização da Guarnição: Guardas da Mina"] = {
165728,
},
["Runa da Voracidade Infinda"] = {
165787,
},
["Cajado Ígneo do Mestre Guerreiro"] = {
165804,
},
["Item - Ataque com efeito secundário de aceleração"] = {
165821,
},
["Item - Ataque com efeito secundário de maestria"] = {
165825,
},
["Item - Ataque com Efeito Secundário de Acerto Crítico"] = {
165835,
},
["Aprimorar Armadura"] = {
225158,
225160,
225161,
239242,
},
["Item - Item com efeito secundário de versatilidade"] = {
165840,
},
["Aprender Especialização da Guarnição: Vagonetes "] = {
165930,
},
["Consertar Item"] = {
166030,
166153,
166156,
166460,
166481,
166487,
166507,
166509,
166513,
166520,
166526,
166529,
166531,
166574,
166578,
166582,
166586,
166589,
166593,
166599,
166600,
166606,
166611,
166619,
166739,
166744,
166764,
166770,
166788,
166796,
166800,
166801,
166900,
166905,
166909,
166915,
166980,
166985,
167089,
167096,
},
["Mapa do Tesouro: Vale da Lua Negra"] = {
170681,
},
["Mapa do Tesouro: Gorgrond"] = {
170682,
},
["Mapa do Tesouro: Talador"] = {
170683,
},
["Mapa do Tesouro: Agulhas de Arak"] = {
170684,
},
["Elekk de Pelúcia"] = {
166071,
168849,
},
["Posicionando Sinalizador"] = {
166074,
},
["Mordida Hidrófoba"] = {
328273,
},
["Pedra de Gelo"] = {
166301,
},
["Tocaieiro do Caos"] = {
408063,
},
["Aprender Especialização da Guarnição: Moedor de Pedras"] = {
166323,
},
["Furtalma"] = {
166353,
},
["Transfusão de Poder"] = {
166355,
},
["Cajado Mágico de Cristalfogo"] = {
166356,
},
["Sangue de Ogro"] = {
166357,
},
["Cajado de Guerra de Lâmina Insculpida"] = {
166359,
},
["Orgulho"] = {
166361,
},
["Tomo das Sombras"] = {
166363,
},
["Cristal de Arma"] = {
166366,
},
["Corpo Ardente"] = {
194067,
},
["Cristal Inscrito"] = {
166430,
},
["Cristal Volátil"] = {
166432,
},
["Virar Carta"] = {
166550,
},
["Kit de Polimento de Armadura do Vindicante"] = {
166592,
},
["Evocar Sapo Pançudo"] = {
166717,
},
["Fantasmômetro 12000"] = {
166806,
},
["Chave dos Grilhões"] = {
167020,
},
["Queimar Cadáver de Anciente"] = {
169216,
},
["Cinzas de A'kumbo"] = {
167253,
},
["Petroglifo de Obsidiana do Lobo do Gelo"] = {
167262,
},
["Flor Generosa de Ba'ruun"] = {
167268,
},
["Sussurros de Rai'vosh"] = {
167273,
},
["Espírito de Shinri"] = {
174004,
},
["Lagostromancia"] = {
167326,
},
["Mordida de Presavento"] = {
167329,
},
["Zomstrok"] = {
167336,
},
["Estrelinha de Ferro"] = {
167362,
},
["Broto Outonal"] = {
167389,
},
["Broto da Floresta"] = {
167390,
},
["Broto de Alga"] = {
167392,
},
["Broto de Beladona"] = {
167394,
},
["Broto de Espoleta"] = {
167395,
},
["Broto do Sol"] = {
167397,
},
["Transformar em Árvore"] = {
167399,
},
["Veneno Destruidor"] = {
167569,
},
["Armadilha de Ferro"] = {
180609,
},
["Bode Fantasmagórico"] = {
167731,
},
["Hipnotizar Bicho"] = {
167839,
},
["Múrmur do Murmúrio"] = {
167865,
},
["Pesquisa: Tinta do Ataguerras"] = {
167948,
},
["Cerveja deliciosa"] = {
167982,
},
["Escavação"] = {
455799,
},
["Criar Luva"] = {
168115,
168686,
168709,
168722,
168735,
168748,
168761,
181724,
185212,
187902,
187914,
187922,
187930,
240422,
242858,
252889,
254634,
254635,
254636,
254777,
},
["Montagem Delicada da Didi"] = {
168121,
169078,
},
["Atacar!"] = {
1259633,
},
["Destrancar Baú"] = {
168128,
170675,
},
["Definir Nível"] = {
168143,
168150,
168151,
168242,
168243,
168244,
168389,
},
["Subir Nível"] = {
168154,
168155,
168157,
168235,
168236,
168238,
189387,
},
["Reciclagem"] = {
168178,
168179,
168180,
174798,
220971,
220972,
220973,
},
["Míssil Teleguiado \"Namoscas\" XD-57"] = {
168207,
378089,
},
["Raio Abotocador Preservado"] = {
168224,
},
["Evocar Máquina Voadora Portátil Descartável"] = {
168232,
170407,
},
["Foles Elementais"] = {
184919,
},
["Criar Berloque"] = {
168339,
168678,
168701,
168714,
168727,
168740,
168753,
181732,
185220,
240421,
242864,
252882,
254782,
400691,
421775,
},
["Sistema de Entregas \"Celesterror\""] = {
168343,
},
["Minipropulsor GG-117"] = {
168362,
378090,
},
["Peixe Pescado"] = {
1239108,
},
["Galo-robô"] = {
168407,
},
["Bruto"] = {
177004,
},
["Senhor da Guerra"] = {
278752,
},
["Isca de Aguilhoador Friospinha"] = {
168448,
},
["Torres de Vigia"] = {
168551,
},
["Luva de Poder Pneumática"] = {
168555,
168653,
},
["Contratar Ulna Mangual"] = {
168643,
},
["Contratar Bruma Petralume"] = {
168645,
},
["Varinha de Bolhas"] = {
168657,
},
["Novilho de Campinante"] = {
168668,
},
["Criar Arma"] = {
168677,
168700,
168713,
168726,
168739,
168752,
181733,
185222,
187910,
400693,
421776,
},
["Criar Pescoço"] = {
168680,
168703,
168716,
168729,
168742,
168755,
181729,
185218,
187908,
240419,
242861,
252894,
254784,
},
["Criar Calças"] = {
168684,
168707,
168720,
168733,
168746,
168759,
181726,
185214,
187904,
187916,
187924,
187932,
240415,
242860,
252886,
254628,
254629,
254630,
254779,
294414,
},
["Criar Bota"] = {
168687,
168710,
168723,
168736,
168749,
168762,
181720,
185210,
187901,
187913,
187921,
187929,
240413,
242855,
},
["Criar Torso"] = {
168688,
168711,
168724,
168737,
168750,
168763,
181722,
185209,
187900,
187912,
187920,
187928,
240412,
242856,
252891,
254641,
254642,
254645,
254775,
},
["Biscoito Scruby"] = {
168697,
},
["Desencadear Conversação"] = {
294854,
},
["Signo da Garra da Morte"] = {
168793,
},
["Tomo de Lampejo"] = {
168795,
},
["Livro da Forma Voadora"] = {
168796,
},
["Pergaminho de Toque da Letalidade"] = {
168797,
},
["Manual do Gatuno"] = {
168798,
},
["Tabuleta de Lobo Fantasma"] = {
168799,
},
["Grimório de Conversão de Demônios"] = {
168800,
},
["Manual de Salto Heroico"] = {
168801,
},
["Incunábulo do Carcereiro"] = {
168802,
},
["Códice da Ascensão"] = {
168803,
},
["Tecido Tramandinga"] = {
168835,
},
["Bordado de Tramandinga"] = {
168836,
168864,
},
["Dragonas de Tramandinga"] = {
168837,
},
["Capucho de Tramandinga"] = {
168838,
},
["Perneiras de Tramandinga"] = {
168839,
},
["Luvas de Tramandinga"] = {
168840,
},
["Veste de Tramandinga"] = {
168841,
},
["Braçadeiras de Tramandinga"] = {
168842,
},
["Sapatilhas de Tramandinga"] = {
168843,
},
["Cinto de Tramandinga"] = {
168844,
},
["Manto de Tramandinga Poderoso"] = {
168845,
},
["Manto de Tramandinga Ligeiro"] = {
168846,
},
["Manto de Tramandinga Brilhante"] = {
168847,
},
["Bolsa de Tramandinga"] = {
168848,
},
["Carpete Rastejante"] = {
168850,
},
["Tapete Voador em Miniatura"] = {
168851,
},
["Capucho Suntuoso"] = {
168852,
},
["Vestes Suntuosas"] = {
168853,
},
["Perneiras Suntuosas"] = {
168854,
},
["Essência de Tramandinga"] = {
168855,
},
["Isca de Patola de Conchaluna"] = {
168868,
},
["Novilho do Mar"] = {
168977,
},
["Protótipo de Motoca do Mecangenheiro"] = {
169029,
},
["Protótipo de Mecanotoca"] = {
169037,
},
["Raspagraxa Travarroda"] = {
169076,
},
["Peças de Molagrenagem"] = {
169080,
},
["Fragmento Luminoso"] = {
169091,
},
["Cristal Temporal"] = {
169092,
},
["Golpe Venenoso"] = {
259006,
},
["Filhote da Vigília da Morte"] = {
169220,
},
["Marcar Botas de Tanaan"] = {
169254,
},
["Marcar Anel de Tanaan"] = {
169255,
},
["Marcar Mãos de Tanaan"] = {
169256,
},
["Marcar Pulso de Tanaan"] = {
169257,
},
["Reciclar Armadura"] = {
169335,
},
["Serenata Pura da Flor da Canção"] = {
169356,
},
["REUSE"] = {
256010,
},
["Armadilha de Ferro Aprimorada"] = {
180610,
},
["Missiva da Legião Ardente"] = {
169464,
},
["Mochila-foguete Goblínico"] = {
169489,
},
["Imbuir Tecido"] = {
169508,
170566,
},
["Desfazer Encantamento de Gelo"] = {
169515,
},
["Barril de Veneno"] = {
173793,
},
["Microdefensor Draeneico"] = {
169666,
},
["Caçarola de Elekk"] = {
169692,
},
["Corgi de Lava"] = {
169695,
},
["Bife Marinado de Elekk"] = {
169697,
},
["Costela de Elekk Picante"] = {
169701,
},
["Abrir Baú de Suprimentos da Aliança"] = {
169760,
},
["Abrir Baú de Suprimentos da Horda"] = {
169761,
},
["Ferraria Draenoriana"] = {
169923,
},
["Alfaiataria Draenoriana"] = {
169924,
},
["Couraria Draenoriana"] = {
169925,
},
["Joalheira Draenoriana"] = {
169926,
},
["Tapete Rastejante"] = {
169952,
},
["Interromper Tempo Encantamento Alvo"] = {
169973,
},
["Fragmento Elemental"] = {
170221,
},
["Fuça"] = {
170267,
},
["Centelhatroz, o Tampinha"] = {
170268,
},
["Umbrogênito, Cria de Umbrogênito"] = {
170269,
},
["Ikky"] = {
170270,
},
["Arraiacéu"] = {
170271,
},
["Dente-de-leão Pavoroso"] = {
170272,
},
["Hidrinha"] = {
170273,
},
["Fantasma de Filhote de Lobo do Gelo"] = {
170274,
},
["Olho de Observação"] = {
170275,
},
["Alma da Forja"] = {
170276,
177169,
},
["Filho de Sethe"] = {
170277,
},
["Serviçal de Dêmidos"] = {
170278,
},
["Terror da Poça"] = {
170279,
},
["Devora-minério"] = {
170280,
},
["Filhote de Lobo do Gelo"] = {
170281,
},
["Ralapedra"] = {
170282,
},
["Filhote de Mira-véu"] = {
170283,
},
["Caçador de Frutas"] = {
170285,
},
["Vespa Óssea"] = {
170286,
},
["Bezerro Ribeirinho Albino"] = {
170287,
},
["Escorpídeo Mecânico"] = {
170288,
176732,
},
["Asatempéria"] = {
170289,
},
["Asígnea"] = {
170291,
},
["Bô Celeste"] = {
170292,
},
["Criar Rádio Cassete"] = {
170296,
},
["Cão-magma"] = {
170347,
},
["Adaptação Rápida"] = {
170397,
182073,
},
["Caixa de Música de Kowalski"] = {
170398,
},
["Poção de Cura de Ashran"] = {
170403,
},
["Foguete Mensageiro"] = {
170406,
},
["Disfarce de Assassinárvore"] = {
170425,
},
["Criar Fragmento Luminoso"] = {
170440,
},
["Criar Cristal Temporal"] = {
170443,
},
["Gravador de LeBlanc"] = {
170453,
178408,
},
["Combinar Runas Elementais"] = {
170470,
},
["Código de Honra"] = {
170493,
},
["Rebenque Veloz"] = {
170495,
},
["Óculos de Raios X Frágil"] = {
170522,
},
["Pintar Alvo"] = {
170526,
466882,
},
["Poção Revolta de Ashran"] = {
170530,
},
["Soro Maravilhoso de Krixel"] = {
170554,
},
["Sinalizador de Magali"] = {
170555,
},
["Sinalizador de Emergência"] = {
226748,
285052,
342909,
},
["Evocar Peões/ Lenhadores - Mestre"] = {
170612,
},
["Glória do Senhor do Trovão"] = {
170627,
},
["Glória da Lua Negra"] = {
170628,
},
["Glória da Rocha Negra"] = {
170629,
},
["Glória do Brado Guerreiro"] = {
170630,
},
["Glória do Lobo do Gelo"] = {
170631,
},
["Quebrando ao Meio"] = {
170648,
},
["Recristalizador de Taladita"] = {
170701,
173016,
},
["Amplificador de Taladita"] = {
170702,
},
["Anel de Ferro Chamejante"] = {
170704,
},
["Anel de Ferro Cambiante"] = {
170705,
},
["Anel de Ferro Sussurrante"] = {
170706,
},
["Gargantilha de Ferro Chamejante"] = {
170707,
},
["Gargantilha de Ferro Cambiante"] = {
170708,
},
["Gargantilha de Ferro Sussurrante"] = {
170709,
},
["Anel da Rocha Negra Chamejante"] = {
170710,
},
["Anel de Rocha Negra Cambiante"] = {
170711,
},
["Anel da Rocha Negra Sussurrante"] = {
170712,
},
["Anel de Taladita Chamejante"] = {
170713,
},
["Anel de Taladita Cambiante"] = {
170714,
},
["Anel de Taladita Sussurrante"] = {
170715,
},
["Pingente de Taladita Chamejante"] = {
170716,
},
["Pingente de Taladita Cambiante"] = {
170717,
},
["Pingente de Taladita Sussurrante"] = {
170718,
},
["Taladita de Acerto Crítico"] = {
170719,
},
["Taladita de Aceleração"] = {
170720,
},
["Taladita de Maestria"] = {
170721,
},
["Taladita de Versatilidade"] = {
170723,
},
["Taladita de Vigor"] = {
170724,
},
["Taladita de Acerto Crítico Maior"] = {
170725,
},
["Taladita de Aceleração Maior"] = {
170726,
},
["Taladita de Maestria Maior"] = {
170727,
},
["Taladita de Versatilidade Maior"] = {
170729,
},
["Taladita de Vigor Maior"] = {
170730,
},
["Disfarce de Rastejante do Magma"] = {
170755,
},
["Caçula, a Lula"] = {
170774,
},
["Anel das Promessas Quebradas"] = {
170788,
},
["Paranoia de Zorkra"] = {
170830,
},
["Bafo de Talador"] = {
170833,
},
["Ilusão do Rastejante do Magma"] = {
170839,
},
["Asas Fulgurantes"] = {
170869,
},
["Flamóleo"] = {
170876,
},
["Linha de Pescar da Sorte de Rook"] = {
170886,
},
["Pedra do Feiticeiro de Ango'rosh"] = {
170895,
},
["Comida e Bebida"] = {
192002,
195472,
257427,
257428,
279739,
308429,
308433,
360640,
369166,
396921,
452389,
460938,
462179,
470480,
1290927,
1290928,
1291851,
1291855,
1291857,
1291859,
},
["Almoço de Talador Gostoso"] = {
170908,
},
["Todo Enrolado"] = {
170932,
},
["Veneno de Talador"] = {
170935,
},
["Engasga-gato Saberon"] = {
170937,
},
["Vivacidade"] = {
454857,
455391,
463611,
},
["Comprar"] = {
170978,
},
["Serpente Explosiva"] = {
171074,
171083,
},
["Globo de Água"] = {
225183,
},
["Filhote de Moamor"] = {
171118,
},
["Trenó de Madeira Vermelho"] = {
171164,
192060,
},
["Foguete Esperto"] = {
171182,
},
["Ramalhete Místico da Primavera"] = {
171222,
},
["Pergaminho da Contação de Histórias"] = {
171234,
},
["Pergaminho de Invisibilidade"] = {
171245,
},
["Pergaminho de Portal da Cidade"] = {
171247,
259731,
278212,
1263901,
},
["Pergaminho de Proteção"] = {
171249,
},
["Pergaminho da Velocidade"] = {
171250,
},
["Pedra de Regresso da Guarnição"] = {
171253,
},
["Elmo de Excursão"] = {
171260,
},
["Vestes de Excursão"] = {
171261,
},
["Pantalonas de Excursão"] = {
171262,
},
["Elmo de Viagem"] = {
171263,
},
["Túnica de Viagem"] = {
171264,
},
["Perneiras de Viagem"] = {
171265,
},
["Kit para Lustrar Couro"] = {
171266,
173362,
},
["Manto Lustrado Poderoso"] = {
171267,
},
["Manto Lustrado Ligeiro"] = {
171268,
},
["Manto Lustrado Brilhante"] = {
171269,
},
["Guarda-ombros Flexíveis"] = {
171270,
},
["Elmo Flexível"] = {
171271,
},
["Perneiras Flexíveis"] = {
171272,
},
["Luvas Flexíveis"] = {
171273,
},
["Colete Flexível"] = {
171274,
},
["Braçadeiras Flexíveis"] = {
171275,
},
["Botas Flexíveis"] = {
171276,
},
["Cinta Flexível"] = {
171277,
},
["Guarda-ombros de Jornada"] = {
171278,
},
["Elmo de Jornada"] = {
171279,
},
["Perneiras de Jornada"] = {
171280,
},
["Luvas de Jornada"] = {
171281,
},
["Túnica de Jornada"] = {
171282,
},
["Braçadeiras de Jornada"] = {
171283,
},
["Botas de Jornada"] = {
171284,
},
["Cinto de Jornada"] = {
171285,
},
["Essência Polida"] = {
171286,
},
["Bolsa de Couro Lustrada"] = {
171288,
},
["Bolsa de Mineração Lustrada"] = {
171289,
},
["Bolsa de Escrivania Lustrada"] = {
171290,
},
["Arnês de Cavagaldura"] = {
171291,
},
["Caminho Derretido"] = {
171352,
},
["Ovo Pintado"] = {
171361,
171363,
171376,
},
["Bomba de Saque"] = {
171439,
},
["Gronnídeo Corneante"] = {
171436,
},
["Fantasia de \"Alquimista Louco\""] = {
171470,
},
["Fantasia de Estrelinha"] = {
171479,
},
["Frango do Mato"] = {
171500,
},
["Batalhas de Mascotes 6.0 - Suprimentos para Mascotes"] = {
171513,
178508,
},
["Pedra de Treinamento Aquática"] = {
171515,
},
["Pedra de Treinamento Draconiana"] = {
171516,
},
["Pedra de Treinamento Humanoide"] = {
171517,
},
["Pedra de Treinamento Voadora"] = {
171518,
},
["Pedra de Treinamento Morta-viva"] = {
171519,
},
["Pedra de Treinamento dos Bichos"] = {
171520,
},
["Pedra de Treinamento Mágica"] = {
171521,
},
["Pedra de Treinamento Elemental"] = {
171522,
},
["Pedra de Treinamento Mecânica"] = {
171523,
},
["Pedra de Treinamento Impecável"] = {
171525,
},
["Fogueira Aconchegante"] = {
171549,
},
["Rastejante das Brasas Fulgurantes"] = {
171552,
},
["Espírito da Vingança"] = {
171567,
},
["Armadilha de Estacas com Molas"] = {
171571,
},
["Espírito do Sofrimento"] = {
171573,
},
["Espírito da Paz"] = {
171574,
},
["Espírito da Ansiedade"] = {
171575,
},
["Desmonte Rápido"] = {
171604,
},
["Raio do Amor"] = {
171607,
},
["Fogos de Artifício Adoráveis"] = {
171615,
},
["Pisoteante Couro-crespo"] = {
171616,
},
["Casco Gélido Treinado"] = {
171617,
},
["Cascacoiro Ancião"] = {
171618,
},
["Casco Gélido da Tundra"] = {
171619,
},
["Boi Casco Sangrento"] = {
171620,
},
["Destruidor Cascoferro"] = {
171621,
},
["Campinante Mosqueado"] = {
171622,
},
["Campinante Treinado"] = {
171623,
},
["Presa-de-pérola Umbrapele"] = {
171624,
},
["Couropedra Empoeirado"] = {
171625,
},
["Presaferro Armadurado"] = {
171626,
},
["Javali de Batalha de Aço Negro"] = {
171627,
},
["Javaliço Petradente"] = {
171628,
},
["Javali de Gelo Armadurado"] = {
171629,
},
["Costagume Armadurado"] = {
171630,
},
["Crédito pela Conquista"] = {
171631,
},
["Javaliço da Planície Congelada"] = {
171632,
},
["Goretusco Selvagem"] = {
171633,
},
["Costagume Domesticado"] = {
171634,
},
["Fuçafria Gigante"] = {
171635,
},
["Grande Cinzatusco"] = {
171636,
},
["Petradente Treinado"] = {
171637,
},
["Espojarrio Treinado"] = {
171638,
},
["Elmo Abrasador"] = {
171691,
},
["Peitoral Abrasador"] = {
171692,
},
["Grevas Abrasadoras"] = {
171693,
},
["Machadão Forjado em Aço"] = {
171694,
},
["Sabre Forjado em Aço"] = {
171695,
},
["Adaga Forjada em Aço"] = {
171696,
},
["Martelo Forjado em Aço"] = {
171697,
},
["Escudo Forjado em Aço"] = {
171698,
},
["Triturador de Vero-aço"] = {
171699,
173347,
},
["Brafoneiras de Vero-aço"] = {
171700,
},
["Elmo de Vero-aço"] = {
171701,
},
["Grevas de Vero-aço"] = {
171702,
},
["Manoplas de Vero-aço"] = {
171703,
},
["Peitoral de Vero-aço"] = {
171704,
},
["Guarda-braços de Vero-aço"] = {
171705,
},
["Botas de Vero-aço"] = {
171706,
},
["Cinta de Vero-aço"] = {
171707,
},
["Essência de Vero-aço"] = {
171708,
},
["Essência Forjada em Aço"] = {
171710,
},
["Varinha da Neutralização"] = {
171722,
},
["Varinha de Roubar Mana"] = {
171723,
},
["Varinha de Escudo de Raios"] = {
171725,
},
["Isca de Anzol de Nat"] = {
171740,
},
["Ritual do Caos"] = {
318286,
318479,
318480,
1227314,
},
["Cervejante Maltado"] = {
171758,
},
["Grelha para Linguiça Vapornalha"] = {
171760,
},
["Estandarte da CervaFest"] = {
171761,
},
["Lendo"] = {
172694,
343890,
353824,
354222,
356203,
356208,
356214,
356215,
356216,
356258,
356373,
356615,
359657,
359658,
359706,
366983,
383901,
383902,
383903,
383904,
383905,
383906,
383907,
383908,
383909,
383910,
383911,
450934,
450935,
450936,
450937,
450938,
450940,
450942,
450943,
450944,
450945,
450947,
470494,
1259300,
1259301,
1259302,
1259303,
1259305,
1259306,
1259307,
1259308,
1259309,
1259310,
1259313,
},
["Canhão de Blixthraz"] = {
171772,
},
["Almofada de Abacaxi"] = {
171775,
},
["Almofada Felpuda Verde"] = {
171776,
},
["Almofada de Zevra"] = {
171779,
},
["Almofada Safári"] = {
171780,
},
["Controle do Retalhador Bate-bate"] = {
171782,
},
["Positivo"] = {
171804,
},
["Fera-do-rio Safira"] = {
171824,
},
["Espojarrio Pelemusgo"] = {
171825,
},
["Fera-do-rio Lamacosta"] = {
171826,
},
["Infernal do Fogo do Inferno"] = {
171827,
},
["Falcão-agulha Solar"] = {
171828,
},
["Disparador Crinassombra"] = {
171829,
},
["Pé-de-brisa Ligeiro"] = {
171830,
},
["Peleprata Treinado"] = {
171831,
},
["Garanhão Pé-de-brisa"] = {
171832,
},
["Comespinhos Pálido"] = {
171833,
},
["Carneiro de Guerra Tresvario"] = {
171834,
},
["Raptor de Guerra Tresvario"] = {
171835,
},
["Garn Gorjaço"] = {
171836,
},
["Presabrava do Brado Guerreiro"] = {
171837,
},
["Lobo do Gelo Armadurado"] = {
171838,
},
["Lobo da Guerra Ladoférreo"] = {
171839,
},
["Infernal Chama Fria"] = {
171840,
},
["Rosnador Treinado"] = {
171841,
},
["Lobo do Gelo Veloz"] = {
171842,
},
["Lobo Atroz Cinzento"] = {
171843,
},
["Lobo Atroz Pelosujo"] = {
171844,
},
["Rodas Mortais do Senhor da Guerra"] = {
171845,
},
["Laminerrante do Campeão"] = {
171846,
},
["Corcel Crinagris"] = {
171847,
},
["Yeti de Guerra do Desafiante"] = {
171848,
},
["Gronnídeo Courosol"] = {
171849,
},
["Predador de Llothien"] = {
171850,
},
["Garn Uivo Noturno"] = {
171851,
},
["O Sol"] = {
171891,
},
["Birmanês Amaldiçoado"] = {
171912,
},
["Cacareco, o Extinto"] = {
171915,
},
["Fantasia de \"Pug-saron\""] = {
171930,
},
["Estudar Diagramas"] = {
171936,
},
["Terminar Construções"] = {
171942,
},
["Fantasia Soberba de Lich Rei"] = {
171958,
},
["Fantasia de Visgo"] = {
172004,
},
["Fantasia de Carniçal"] = {
172006,
},
["Fantasia de Abominação"] = {
172009,
},
["Fantasia de Geist"] = {
172017,
},
["Veneno de Caudagulha"] = {
172023,
},
["Fantasia de Aranha"] = {
172022,
},
["Rosa Exuberante"] = {
172027,
},
["Disfarce de Goren"] = {
172033,
175832,
},
["Fantasma Roxo"] = {
172047,
},
["Sol del Santo"] = {
172049,
},
["Demônio da Noite"] = {
172052,
},
["Coruja da Neve"] = {
172053,
},
["Cano de Atirar Bum!"] = {
172074,
},
["Picareta de Mineração do Peão"] = {
172100,
},
["Ativar Ziri'ak"] = {
172102,
},
["Toque Gentil do Sangreflor"] = {
172107,
},
["Fragmentos do Caos"] = {
176875,
287637,
},
["Olho de Anzu"] = {
172318,
172665,
},
["Ventos Furiosos"] = {
184920,
},
["Antipeçonha da Guarda Negra"] = {
172368,
172541,
},
["Óleo de Amonita de Fogo"] = {
172376,
172542,
},
["Manual: Sumir"] = {
172399,
},
["Imbuído em Caos"] = {
220335,
},
["Armar Tenda"] = {
172413,
172501,
172502,
172503,
172504,
172505,
172507,
172508,
172509,
172510,
172511,
172512,
172513,
172514,
172515,
172516,
172517,
172518,
172519,
172520,
172521,
172522,
172523,
},
["Ovo de Serpe Gélida"] = {
172445,
},
["Guardião do Ninho Ancestral"] = {
172632,
},
["Pergaminho de Reabastecimento"] = {
172548,
},
["Infestação Subversiva"] = {
172609,
},
["Varinha da Morte"] = {
172641,
},
["Magnetita do Arqueólogo Draenoriano"] = {
172644,
},
["Mapa do Arqueólogo Draenoriano"] = {
172645,
},
["Fio Serrilhado"] = {
344311,
},
["Refletor de Fogofrio"] = {
172693,
},
["Tubarão Terrestre"] = {
172695,
},
["Pepe"] = {
181943,
242014,
},
["Acender Fogueira"] = {
172809,
},
["Relíquia de Rukhmar"] = {
172929,
},
["Lanticorinha"] = {
172998,
},
["Abelhas! ABELHAS! ABEEELHAAAS!"] = {
173102,
},
["AUGH"] = {
173125,
},
["Tremores Estrondosos"] = {
278709,
},
["Convocar Espíritos"] = {
440335,
},
["Escudo Escudotrônico"] = {
173260,
173309,
},
["Mecamíssil"] = {
173266,
173308,
},
["Furacórdio do Rosarães"] = {
173287,
173289,
},
["Marca do Olho Sangrento"] = {
173323,
},
["Remoldador de Vero-aço"] = {
173353,
173355,
},
["Bomba de Gelo"] = {
173357,
214584,
},
["Ogro Assustador"] = {
173359,
},
["Pet Toy - Fetch Ball - Throw Ball (Murloc Plush)"] = {
173397,
},
["Bola de Futebol Americano Pequena"] = {
173416,
},
["Subir de Nível"] = {
173490,
},
["Lapela do Comandante da Vigia Branson"] = {
173520,
},
["Esporo Zangar"] = {
173532,
},
["Esporo Carmesim"] = {
173542,
},
["Esporo do Charco Sombrio"] = {
173543,
},
["Esporo Marinho"] = {
173544,
},
["Esporo Brilhante"] = {
173547,
},
["Marca da Sentinela"] = {
219064,
},
["Laço"] = {
173686,
174070,
452010,
1218551,
},
["Estandarte de Batalha Temível"] = {
173703,
175087,
},
["Ilusão: Agilidade"] = {
173716,
},
["Ilusão: Mestre de Batalha"] = {
173717,
},
["Ilusão: Berserk"] = {
173718,
},
["Ilusão: Poder Mágico Maior"] = {
173719,
},
["Ilusão: Cruzado"] = {
173720,
},
["Ilusão: Força Elemental"] = {
173721,
},
["Ilusão: Carrasco"] = {
173722,
217253,
},
["Ilusão: Arma Ígnea"] = {
173723,
},
["Ilusão: Ocultação"] = {
173724,
},
["Ilusão: Soterrador"] = {
173725,
},
["Ilusão: Roubar Vida"] = {
173726,
},
["Ilusão: Mangusto"] = {
173727,
217255,
},
["Ilusão: Envenenado"] = {
173728,
217768,
},
["Ilusão: Torrente de Poder"] = {
173729,
217263,
},
["Ilusão: Surto de Feitiço"] = {
173730,
},
["Ilusão: Acerto"] = {
173731,
},
["Ilusão: Profano"] = {
173732,
},
["Ativar"] = {
352830,
},
["Aluneth Scroll Text 01"] = {
173767,
},
["Aluneth Scroll Text 02"] = {
173774,
},
["Aluneth Scroll Text 03"] = {
173775,
},
["Aluneth Scroll Text 04"] = {
173776,
},
["Aluneth Scroll Text 05"] = {
173777,
},
["ROLKOR ESMAGA"] = {
173835,
},
["Livro de Diagramas da Guarnição"] = {
173838,
},
["Lâmina Ardente"] = {
189363,
},
["Petrificar Bicho"] = {
173893,
},
["Espírito de Bashiok"] = {
173895,
},
["Kit de Cervejaria Ôgrica"] = {
173910,
},
["Arrebentalopagus"] = {
173914,
},
["Fantasia de Pirata da Horda de Ferro"] = {
173956,
},
["Chamado da Mãe-loba"] = {
173982,
},
["Poção de Visão Pálida"] = {
174018,
},
["Traição Ribombante"] = {
174021,
},
["Oferenda à Mãe Corvo"] = {
174031,
},
["Evocar Rosnador em Treinamento"] = {
174216,
},
["Evocar Casco Gélido em Processo de Adestramento"] = {
174218,
},
["Evocar Campinante em Treinamento"] = {
174219,
},
["Evocar Espojarrio em Treinamento"] = {
174220,
},
["Evocar Petradente em Treinamento"] = {
174221,
},
["Evocar Peleprata em Treinamento"] = {
174222,
},
["Treinar Seguidor Outra Vez"] = {
174254,
},
["Disparo Letal"] = {
272935,
},
["Montar Módulo de Cristal Arcano"] = {
174418,
},
["Minhoca Suprema"] = {
174471,
},
["Montar Módulo de Controle de Leilões"] = {
174513,
},
["Fundir Módulo de Idiomas Universal"] = {
174515,
},
["Fundir Módulo de Super Resfriamento"] = {
174521,
},
["Fundir Módulo de Poder Cíclico"] = {
174522,
},
["Incrível!"] = {
174524,
},
["Lamuriento"] = {
174528,
},
["Ova de Peixe"] = {
174551,
},
["Acordar Comerciante"] = {
174569,
},
["Chifre Perdido do Rosarães"] = {
174650,
},
["Pergaminho de Invocação de Yu'lon, a Serpente de Jade"] = {
174662,
},
["Chili da Legião"] = {
174707,
},
["Trompa Sinalizadora"] = {
174760,
},
["Aprender a Dançar"] = {
174828,
},
["Profissional de Hearthstone"] = {
174829,
},
["Obrigado!"] = {
174841,
},
["Piranha Selvagem Crua"] = {
174862,
},
["Potencializar!"] = {
174914,
},
["Ilusão: Drenagem de Sangue"] = {
174979,
217262,
},
["Test Flask"] = {
175021,
},
["Chave"] = {
235627,
},
["Ilusão: Espírito de Jade"] = {
175070,
217266,
},
["Ilusão: Marca Gélida"] = {
175071,
217448,
},
["Ilusão: Labareda"] = {
175072,
217447,
},
["Ilusão: Fúria dos Ventos"] = {
175074,
217450,
},
["Ilusão: Terraviva"] = {
175076,
217446,
},
["Ilusão: Trinca-pedra"] = {
175078,
217449,
},
["Ilusão: Recomposição"] = {
175085,
217264,
},
["Ilusão: Canção do Rio"] = {
175086,
},
["Ilusão: Chamas de Ragnaros"] = {
217451,
},
["Banquete Selvagem"] = {
175215,
},
["Isca de Nat"] = {
175369,
},
["Aprimoramento Robusto"] = {
175439,
},
["Hiper Aumento"] = {
175456,
},
["Aumento de Concentração"] = {
175457,
},
["Card de Hearthstone Autografado"] = {
175513,
},
["Ascender a Giralança"] = {
175604,
},
["Ascender a Karabor"] = {
175608,
},
["Bravura do Conselho"] = {
175623,
},
["Garra dos Proscritos"] = {
175630,
},
["Caveira Zoeira"] = {
175632,
},
["Estandarte de Batalha Inspirador"] = {
175637,
176300,
},
["Draco Esmeralda"] = {
175700,
},
["Item - Reputação 6.0 - Orcs Lobo do Gelo - Honrado - Efeito Secundário do Berloque - Evocar Guardião"] = {
175724,
},
["Item - 6.0 Reputation - Council of Exarchs - Honored - Trinket Proc Summon Guardian"] = {
175732,
},
["Item - Reputação 6.0 - Arakkoa Proscrito - Honrado - Efeito Secundário do Berloque - Evocar Guardião"] = {
175734,
},
["Item - 6.0 Reputation - Steamwheedle Preservation Society - Honored - Trinket Proc Summon Guardian"] = {
175736,
},
["Item - Reputação 6.0 - Orcs Gargaveira - Honrado - Efeito Secundário do Berloque - Evocar Guardião"] = {
175738,
},
["Item - Reputação 6.0 - Defesa Sha'tari - Honrado - Efeito Secundário do Berloque - Evocar Guardião"] = {
175740,
},
["Passeio Radical do Sr. Belisco"] = {
175754,
},
["Som de Tique-taque"] = {
175759,
},
["Ídolo Arakkoa"] = {
175761,
},
["Notas do Cartógrafo Draenoriano"] = {
175764,
},
["6.0 Pet Battles - Pet Supplies (Bulging)"] = {
175767,
},
["Asas dos Proscritos"] = {
175771,
},
["Batida Colossal"] = {
225132,
},
["Poção de Rapidez Draenoriana"] = {
175790,
},
["Poção de Ação Vivaz Draenoriana"] = {
175817,
},
["Raiva Pura"] = {
175821,
},
["Andar sobre a Água Draenoriana"] = {
175841,
},
["Ladrão de Sangue"] = {
175877,
},
["Segredos da Alquimia Draenoriana"] = {
175880,
},
["Adquirir o Mapa do Tesouro: Serra Fogofrio"] = {
175887,
},
["Adquirir Mapa do Tesouro: Vale da Lua Negra"] = {
175894,
},
["Adquirir Mapa do Tesouro: Gorgrond"] = {
175895,
},
["Adquirir Mapa do Tesouro: Talador"] = {
175896,
},
["Adquirir Mapa do Tesouro: Agulhas de Arak"] = {
175897,
},
["Adquirir Mapa do Tesouro: Nagrand"] = {
175898,
},
["Apito do Capitão"] = {
175914,
},
["Livro do Renascimento"] = {
176021,
},
["Invisível"] = {
250873,
307195,
},
["Café do Mineiro"] = {
176049,
},
["Cerveja Chique do Grobo"] = {
176057,
},
["Segredos da Alfaiataria Draenoriana"] = {
176058,
},
["Mania Descontrolada"] = {
176059,
},
["Picareta de Mineração Preservada"] = {
176061,
},
["Esporos Sinistros"] = {
176064,
},
["Segredos da Joalheria Draenoriana"] = {
176087,
},
["Segredos da Couraria Draenoriana"] = {
176089,
},
["Segredos da Ferraria Draenoriana"] = {
176090,
},
["Poção de Agilidade do Brigão Draenica"] = {
176107,
},
["Poção de Intelecto Draenoriana do Brigão"] = {
176108,
},
["Poção de Força Draenoriana do Brigão"] = {
176109,
},
["Tônico Curativo do Brigão"] = {
176114,
230038,
},
["Bico-de-grão de Floretérnia"] = {
176137,
},
["Mascote da Sentinela"] = {
176140,
},
["Sussurros da Insanidade"] = {
176151,
},
["Evocar Arauto do Caos"] = {
176166,
},
["Aura de Desaparecimento do Arauto do Caos"] = {
176168,
},
["Espírito Heroico de Gamon"] = {
176179,
},
["Duplicar Millhouse"] = {
176180,
},
["Barril Misterioso"] = {
176212,
},
["Pena de Aviana"] = {
176282,
},
["Placa de Aviso de Lílian"] = {
176310,
},
["Tem Elixir Cuca Nubla"] = {
176372,
},
["Beber Cerveja Cuca Nubla"] = {
176378,
},
["[DND]Upgrade Ring"] = {
176394,
176906,
177059,
177068,
177072,
177073,
178030,
178031,
178032,
178033,
178034,
178035,
178036,
178037,
178038,
},
["Famosa Encerada do Tristão"] = {
176438,
},
["Atirar Maçã"] = {
176457,
},
["Perseverança Tola de Kyb"] = {
176460,
},
["Combinar"] = {
176482,
176483,
176484,
176485,
176486,
176487,
176488,
176489,
176490,
176491,
176934,
1276358,
},
["Toque dos Naarus"] = {
176594,
},
["Totem Fogofúria"] = {
176595,
},
["Caveira Maneira"] = {
176665,
},
["Totem das Cócegas"] = {
176669,
},
["Inalar Alma"] = {
176681,
},
["Evocar Cristal de Defesa de Shattrath"] = {
176706,
},
["Redemoinho Negro"] = {
176750,
},
["Rolador de \"Tronco\" Goren"] = {
176759,
},
["Rolador da Estrela de Ferro"] = {
176762,
},
["Reconvocação Arriscada"] = {
176766,
},
["Salva Alma"] = {
176785,
},
["Horror dos Tensores"] = {
176873,
},
["Visão do Ciclope"] = {
176876,
},
["Tum-tum"] = {
176878,
},
["Cura Cáustica"] = {
176879,
},
["Emblema Turbulento"] = {
176881,
},
["Cristal de Concentração Turbulento"] = {
176882,
},
["Frasco de Toxina Turbulento"] = {
176883,
},
["Relíquia da Falsidade Turbulento"] = {
176884,
},
["Selo do Desafio Turbulento"] = {
176885,
},
["Carta Furiosa da CervaFest"] = {
176887,
},
["Tabuleiro de Hearthstone"] = {
176888,
},
["Card de Hearthstone Dourado: Lorde Jaraxxus"] = {
176889,
},
["Mão Vitoriosa"] = {
176890,
},
["Evocar Espeto"] = {
176893,
},
["Diário de Farondis"] = {
176894,
},
["Bandeira da Vitória do Senhor da Guerra"] = {
176897,
},
["Gnomobulação"] = {
176898,
},
["Estandarte do Gladiador"] = {
176899,
176900,
},
["Item - Attacks Proc Mastery [Fizzlebang's Folly]"] = {
176904,
},
["Bomba Brilhante Supergrudenta"] = {
176905,
},
["Item - Attacks Proc Strength [Bajheric Bangle]"] = {
176913,
},
["Item - Attacks Proc Haste [Everblooming Thorny Hibiscus]"] = {
176915,
},
["Item - Attacks Proc Agility [Pajeet-Nov's Perpetual Puzzle]"] = {
176918,
},
["Item - Attacks Proc Versatility [Bronzed Elekk Statue]"] = {
176930,
},
["Item - Attacks Proc Mastery [Formidable Fang]"] = {
176936,
},
["Item - Attacks Proc Haste [Formidable Relic of Blood]"] = {
176938,
},
["Item - Attacks Proc Mastery [Formidable Jar of Doom]"] = {
176940,
},
["Item - Attacks Proc Mastery [Formidable Orb of Putrescence]"] = {
176942,
},
["Item - Attacks Proc Haste [Formidable Censer of Faith]"] = {
176944,
},
["Delvar Punho de Ferro"] = {
176948,
},
["Patrulheira Kaalya"] = {
176949,
},
["Rangari Chel"] = {
176950,
},
["Roona"] = {
176951,
},
["Artífice Romuul"] = {
176952,
},
["Vindicante Onaala"] = {
176953,
},
["Artífice Andren"] = {
176954,
},
["Conchita Pakita"] = {
176955,
},
["Qiana Umbraluna"] = {
176956,
},
["Daleera Presa Lunar"] = {
176957,
},
["Rulkan"] = {
176958,
},
["Fiona"] = {
176959,
},
["Almirante Taylor"] = {
176960,
},
["Defensora Illona"] = {
176961,
},
["Almôndega"] = {
176962,
},
["Dagg"] = {
176963,
},
["Nat Pagle"] = {
176964,
},
["Arquimago Vargoth"] = {
176965,
},
["Pilarco, o Sempre-verde"] = {
176966,
},
["Aknor Trazaço"] = {
176967,
},
["Tormmok"] = {
176969,
},
["Blook"] = {
176970,
},
["Millhouse Manavento"] = {
176971,
},
["Lantresor da Lâmina"] = {
176972,
},
["Juba d'Ouro"] = {
176973,
},
["Abu'gar"] = {
176975,
},
["Item - Attacks Proc Versatility [Mote of the Mountain]"] = {
176976,
},
["Croman"] = {
176977,
},
["Item - Attacks Proc Critical Strike [Immaculate Living Mushroom]"] = {
176979,
},
["Item - Attacks Proc Haste [Heart of the Fury]"] = {
176981,
},
["Item - Attacks Proc Critical Strike [Stoneheart Idol]"] = {
176983,
},
["Kimzi Beliscapito"] = {
176985,
},
["Kurakk"] = {
176986,
},
["Item - Attacks Proc Haste [Blackheart Enforcer's Medallion]"] = {
176987,
},
["Sacerdote da Garra Ishaal"] = {
176988,
},
["Ziri'ak"] = {
176990,
},
["Leorajh"] = {
176991,
},
["Deliciotron 8000"] = {
176992,
},
["Atalmas Tuulani"] = {
176993,
},
["Ahm"] = {
176994,
},
["Leeroy Jenkins"] = {
176996,
},
["Choluna"] = {
176997,
},
["Tessália Corvina"] = {
176998,
},
["Alexei Barov"] = {
176999,
},
["Weldon Barov"] = {
177000,
},
["Magali Xique-xique"] = {
177002,
},
["Glirin"] = {
177003,
},
["Maguula, o Pugilista"] = {
177005,
},
["Espírito de Ohrra Ossudo"] = {
177006,
},
["Rangari Erdanii"] = {
177007,
},
["Clérigo Maluuf"] = {
177008,
},
["Karg Fúria Sangrenta"] = {
177009,
},
["Professor Impacto Vil"] = {
177010,
},
["Buscalva Rukaryx"] = {
177011,
},
["Ossorriso"] = {
177012,
},
["Vindicante Heluun"] = {
177013,
},
["Patrulheira Sombria Velonara"] = {
177014,
},
["Hulda Umbralâmina"] = {
177015,
},
["Magíster Krelas"] = {
177017,
},
["Magíster Serena"] = {
177018,
},
["Vivianne"] = {
177019,
},
["Lokra"] = {
177020,
},
["Mestra de Espadas Na'Shra"] = {
177021,
},
["Caçador de Gronns Rokash"] = {
177022,
},
["Mulverick"] = {
177024,
},
["Ka'la"] = {
177025,
},
["Olin Courumbra"] = {
177027,
},
["Caçador Sombrio Rala"] = {
177028,
},
["Kaz, a Guinchadora"] = {
177029,
},
["Benjamin Colares"] = {
177030,
},
["Aeda Brilhalvo"] = {
177031,
},
["Item - Attacks Proc Haste [Meaty Dragonspine Trophy]"] = {
177036,
},
["Item - Attacks Proc Mastery [Balanced Fate]"] = {
177039,
},
["Item - Attacks Proc Critical Strike [Tectus' Beating Heart]"] = {
177041,
},
["Segredos do Encantamento Draenoriano"] = {
177043,
},
["Item - Attacks Proc Mastery [Screaming Spirits]"] = {
177044,
},
["Segredos da Escrivania Draenoriana"] = {
177045,
},
["Item - Attacks Proc Critical Strike [Howling Soul]"] = {
177047,
},
["Item - Attacks Proc Haste [Instability]"] = {
177052,
},
["Segredos da Engenharia Draenoriana"] = {
177054,
},
["Item - Attacks Proc Versatility [Gazing Eye]"] = {
177055,
},
["Fornalha Explosiva"] = {
188252,
},
["Item - Attacks Proc Mastery [Blast Furnace]"] = {
177057,
},
["Item - Attacks Proc Spirit [Squeak Squeak]"] = {
177062,
},
["Item - Attacks Proc Critical Strike [Elemental Shield]"] = {
177064,
},
["Detonando"] = {
189134,
},
["Item - Proc Mastery"] = {
177085,
177098,
},
["Remédio Selvagem"] = {
177154,
},
["Item - Efeito secundário dos ataques da Incandescência do Arquimago"] = {
177163,
},
["Item - Efeito secundário dos ataques do Incandescência Maior do Arquimago"] = {
177171,
},
["Técnica de Espadachim"] = {
177189,
},
["Morketh Lâmina Uivante"] = {
177190,
},
["Miall"] = {
177191,
},
["Medalhão do Defensor Sha'tari"] = {
177192,
},
["Caminho do Caos"] = {
177206,
},
["Camuflagem Botani"] = {
177207,
},
["Quimerinha Albina"] = {
177212,
},
["Caminho de Chamas"] = {
177214,
},
["Filhote de Kaliri"] = {
177215,
},
["Vaca Pigmeia"] = {
177216,
},
["Tortuguito"] = {
177217,
},
["Talbuque Jovem"] = {
177218,
},
["Casquinho"] = {
177219,
},
["Zéfiro Encrenqueiro"] = {
177221,
},
["Gelíneo Brincalhão"] = {
177222,
},
["Enguiazinha Choquelisa"] = {
177223,
},
["Petríneo Gargalhante"] = {
177224,
},
["Chamas Risonhas"] = {
177225,
},
["Broto de Cardossarça"] = {
177226,
},
["Kaliri do Fogo Solar"] = {
177227,
},
["Escorpídeo Ferrão Mortal"] = {
177228,
},
["Quitino Casca-de-areia"] = {
177229,
},
["Fogucho"] = {
177230,
},
["Calopunho Falso"] = {
177231,
},
["Argi"] = {
177232,
},
["Trombalhão"] = {
177233,
},
["Grommloc"] = {
177234,
},
["Bodinho Barrancudo"] = {
177235,
},
["Aranita Teia de Chamas"] = {
177236,
},
["Rastejareia Conchalume"] = {
177237,
},
["Serpente Óssea"] = {
177238,
},
["Tintoso"] = {
177239,
},
["Polvilho"] = {
177240,
},
["Poró"] = {
177241,
},
["Barnabé"] = {
177242,
},
["Capitão Bico"] = {
177243,
},
["Pexera"] = {
177244,
},
["Máquina de Cerco Sobrecarregada"] = {
177246,
},
["Demolidor Sobrecarregado"] = {
177247,
},
["Soco no Estômago"] = {
177248,
},
["Sapatos de Treinamento"] = {
177250,
},
["Rodas de Treinamento"] = {
177257,
},
["Cabeça de Ogro Gigante"] = {
177258,
},
["Ácido Horrível"] = {
177260,
},
["Redirecionamento Mágico"] = {
177261,
},
["Cortar Alma"] = {
177262,
},
["Tecer Alma"] = {
177263,
},
["Agilidade dos Arakkoas"] = {
177265,
},
["Punhalada pelas Costas Aprimorada"] = {
177266,
},
["Proclamação Heroica"] = {
177267,
},
["Tiro Certeiro"] = {
177269,
},
["Floretérnia"] = {
177270,
},
["Corta Membros"] = {
177271,
},
["Defesa Titânica"] = {
177272,
},
["Usar efígie"] = {
177301,
},
["Criar Efígie"] = {
177302,
},
["Suco de Umbrósia"] = {
177304,
},
["Lanterna do Caos"] = {
177305,
},
["Canhão Anti-bicho"] = {
177309,
},
["Gatilho de Ferro Verdadeiro"] = {
177363,
},
["Clareza Súbita"] = {
177594,
},
["Virada da Sorte"] = {
177597,
367464,
},
["Disfarce de Guerreira Kor'kron"] = {
177655,
},
["Bandeira da Vitória"] = {
177739,
177759,
},
["Insígnia da Lança de Vol'jin"] = {
177780,
},
["Insígnia da Vanguarda de Wrynn"] = {
177781,
},
["Mapa Estelar"] = {
177938,
},
["Abrindo Porta Enferrujada da Câmara"] = {
177956,
},
["Poder Acumulado"] = {
178122,
},
["Estouro de Experiência"] = {
178188,
223985,
227183,
227184,
227186,
227187,
227188,
227189,
227190,
227191,
227192,
227193,
227194,
227196,
227197,
227198,
227199,
227200,
233567,
241413,
286218,
287057,
1303631,
},
["Tambores da Fúria"] = {
178207,
178208,
},
["Peitoral de Ferro"] = {
178209,
178217,
178225,
178227,
},
["Perneiras de Ferro"] = {
178210,
178218,
178221,
178228,
},
["Luvas de Ferro"] = {
178211,
178219,
178222,
178229,
},
["Elmo de Ferro"] = {
178212,
178216,
178224,
178226,
},
["Ombreiras de Ferro"] = {
178213,
178220,
178223,
178230,
},
["Machado Forjaférrea"] = {
178243,
},
["Égide Forjaférrea"] = {
178245,
},
["Tarô Encantado"] = {
178248,
},
["Mistura Espiritual"] = {
178251,
178252,
178253,
178254,
},
["Fantasia de Orc Brado Guerreiro"] = {
178305,
},
["Ilusão: Tirania Gloriosa"] = {
217454,
},
["Ilusão: Vitória Primeva"] = {
217455,
},
["What Must Be Done: Collect Remains Item Pickup Kill Credit"] = {
178397,
},
["Caldo Morno de Iaque Tostado"] = {
178398,
},
["Criar Aprimoramento de Armadura"] = {
178444,
212000,
240860,
},
["Criar Bônus de Arma"] = {
178445,
},
["Energia do Éter"] = {
224153,
},
["Aprimorar Seguidor"] = {
178473,
},
["Gororoba de Lutador"] = {
193399,
201514,
201541,
201561,
},
["Guia: Tiro de Precisão"] = {
178545,
},
["Cristal Encantado de Congelamento"] = {
178651,
},
["Cristal Encantado do Reabastecimento"] = {
178653,
},
["Frasco Duradouro da Rapidez"] = {
178660,
},
["Gema Anímica"] = {
178787,
},
["Evocar um Barril de Bandanas"] = {
179001,
},
["Pilha de Armas"] = {
179071,
281937,
},
["Vestes da Academia de Nar'thalas"] = {
179186,
},
["Chapéu da Academia de Nar'thalas"] = {
179187,
},
["Varinha da Academia de Nar'thalas"] = {
179188,
},
["Livro da Academia de Nar'thalas"] = {
179189,
},
["\"Combustível Nitro\" do Beliscapito"] = {
179198,
},
["Evocar Motorista"] = {
179244,
179245,
},
["Credit"] = {
179340,
179708,
179722,
179723,
179726,
179728,
179729,
179730,
179736,
179754,
179757,
179759,
179789,
179931,
179932,
179933,
179940,
180027,
180095,
180096,
180097,
},
["Rasga-caos da Estrela Negra"] = {
179478,
},
["Selando a Fenda"] = {
179501,
},
["Do Pó ao Pó"] = {
179546,
363677,
364370,
},
["Substituir Ataque Desarmado"] = {
189023,
},
["Grotesco"] = {
179811,
},
["Abysmus"] = {
179831,
},
["Fragmento da Raiva"] = {
179832,
},
["Fragmento do Sofrimento"] = {
179833,
},
["Fragmento do Desejo"] = {
179834,
},
["Irmã da Tentação"] = {
179835,
},
["Podrescente"] = {
179836,
},
["Fogo-fátuo de Hyjal"] = {
179837,
},
["Microdefensor Gumélion"] = {
179838,
},
["Filhote do Caos"] = {
179839,
},
["Serviçal Ignóbil"] = {
179840,
},
["F'ofu"] = {
179841,
},
["Cancelar Aura Reserva"] = {
179856,
},
["Olhar de Negraluna"] = {
179869,
},
["Pena de Arakkoa Duplamente Maldita"] = {
179872,
},
["Observador de Negraluna"] = {
179873,
},
["Tacar Anéis"] = {
179880,
},
["Controle de Tonque Bate-bate"] = {
179892,
},
["Grande Mãe Geyah"] = {
179922,
},
["Kal'gor, o Honorável"] = {
179923,
},
["Bruma Petralume"] = {
179925,
},
["Placa Atrativa"] = {
179942,
},
["Ampola do Come-fogo"] = {
179950,
},
["MiniZep da Corrida"] = {
179954,
},
["Bandeira Quadriculada"] = {
179969,
},
["Canhão de Negraluna"] = {
179971,
},
["Crematória"] = {
265170,
},
["Pena de Rukhmar Tocada pelo Sol"] = {
180420,
},
["Memória Sagrada de Rukhmar"] = {
180441,
},
["Sabre de Runa Místico"] = {
180545,
},
["Esteroides de Combate"] = {
180550,
},
["Bênção de Aggramar"] = {
197102,
},
["Dispositivo de Miniaturização de Guarda-costas"] = {
181642,
},
["Armadilha de Ferro Letal"] = {
180606,
},
["Libera \"Lendas de Azeroth\""] = {
180698,
},
["Treinar Novamente Habilidade do Seguidor"] = {
180702,
},
["Treinar Novamente Especialização do Seguidor"] = {
180703,
},
["Libera \"A Legião Ardente\""] = {
180706,
},
["Gelo Liso"] = {
327508,
},
["Aprimoramento"] = {
180733,
180734,
180735,
180736,
},
["Ordens Perdidas da Missão"] = {
180744,
},
["Rolinho de Lula Salgado"] = {
180757,
},
["Enguia em Conserva"] = {
180758,
},
["Lobo do Mar Enorme"] = {
180759,
},
["Filé de Azorrague"] = {
180760,
},
["Esturjão Amanteigado"] = {
180761,
},
["Sushi de Pestana"] = {
180762,
},
["Relatório do Batedor da Guarnição"] = {
180833,
},
["Recuperar a Crematória"] = {
180850,
225110,
},
["Pedidos Urgentes: Celeiro"] = {
180905,
},
["Pedidos Urgentes: Serraria"] = {
180906,
},
["Sangue de Malinoth"] = {
180953,
},
["Cura Recebida Aumentada"] = {
180959,
},
["Vida Aumentada"] = {
180960,
},
["Cura Regenerativa Aumentada"] = {
180961,
},
["Chance de Acerto Crítico Aumentada"] = {
180962,
},
["Aceleração Aumentada"] = {
180963,
},
["Dano de Acerto Crítico Aumentado"] = {
180964,
},
["Velocidade de Corrida Aumentada"] = {
180965,
},
["Dano Físico Recebido Reduzido"] = {
180966,
},
["CC Reduzido"] = {
180967,
},
["Dano Periódico Aumentado"] = {
180968,
},
["Dano às Mascotes Aumentado"] = {
180969,
},
["Poder Aumentado"] = {
180970,
},
["Reconhecimento"] = {
303522,
},
["Treinamento de Batalha Máximo"] = {
181062,
370183,
},
["Preparado Volátil de Reshad"] = {
181071,
},
["Coração de Carvalho"] = {
181072,
},
["Grande Pedra Rúnica"] = {
181083,
},
["Estandarte da Horda de Ferro Ensanguentado"] = {
181084,
},
["Tumbas"] = {
181086,
},
["Sinalizador da Legião"] = {
181088,
},
["Relíquia Arcana do Malho Imponente"] = {
181095,
},
["Pedido Urgente: Casamata Enânica"] = {
181215,
},
["Pedido Urgente: Moinho de Guerra"] = {
181217,
},
["Pedido Urgente: Carregamento do Jardim"] = {
181219,
181220,
},
["Pedido Urgente: Carregamento da Mina"] = {
181221,
181222,
},
["Pedido Urgente: Laboratório de Alquimia"] = {
181228,
181229,
181507,
},
["Pedido Urgente: A Forja"] = {
181230,
181231,
181520,
},
["Pedido Urgente: Gabinete do Encantador"] = {
181232,
181233,
181524,
},
["Pedido Urgente: Ala de Engenharia"] = {
181234,
181235,
181525,
},
["Pedido Urgente: Ala do Escriba"] = {
181236,
181237,
181519,
},
["Pedido Urgente: Butique de Gemas"] = {
181238,
181239,
181522,
},
["Pedido Urgente: O Curtume"] = {
181240,
181241,
181518,
},
["Pedido Urgente: Ateliê de Costura"] = {
181242,
181243,
181521,
},
["Pedido Urgente: Santuário do Gladiador"] = {
181244,
},
["Pedido Urgente: Posto Comercial"] = {
181245,
181246,
},
["Pedido Urgente: Geringonças Gnômicas"] = {
181249,
},
["Pedido Urgente: Oficina Goblínica"] = {
181250,
},
["Ordem de Conclusão de Missão"] = {
181253,
},
["Desbloquear \"Ira do Lich Rei\""] = {
181277,
},
["Desbloquear \"A Ruptura\""] = {
181280,
},
["6.1 Pet Battles - Pet Supplies (Traveler's)"] = {
181405,
},
["Aprender Chegado dos Ogros"] = {
181523,
},
["Aprender Observador de Pássaros"] = {
181529,
},
["Aprender Selvagem"] = {
181530,
},
["Aprender Aficionado por Aves Mecanoides"] = {
181531,
},
["Destravar \"Coração de Pandária"] = {
181570,
},
["Destravar \"Mundos Sitiados\""] = {
181575,
},
["Destravar \"Ventobravo\""] = {
181576,
},
["Destravar \"Alto-mar\""] = {
181577,
},
["Destravar \"Altaforja\""] = {
181578,
},
["Destravar \"Montanha Gélida\""] = {
181579,
},
["Destravar \"Canção da Noite\""] = {
181580,
},
["Destravar \"Gnomeregan\""] = {
181581,
},
["Destravar \"Vila da Gambiarra\""] = {
181583,
},
["Destravar \"Exodar\""] = {
181584,
},
["Destravar \"Maldição dos Worgens\""] = {
181585,
},
["Destravar \"Orgrimmar\""] = {
181586,
},
["Destravar \"Marcha de Guerra\""] = {
181587,
},
["Destravar \"Cidade Baixa\""] = {
181588,
},
["Destravar \"Penhasco do Trovão\""] = {
181589,
},
["Destravar \"Planície de Mulgore\""] = {
181590,
},
["Destravar \"Vodu de Zul'Gurub\""] = {
181591,
},
["Destravar \"Os Zandalari\""] = {
181592,
},
["Destravar \"Luaprata\""] = {
181596,
},
["Destravar \"O Resgate ao Chefe Guerreiro\""] = {
181598,
},
["Destravar \"Caminho do Monge\""] = {
181599,
},
["Destravar \"Canção de Liu Lang\""] = {
181600,
},
["Destravar \"Angelical\""] = {
181601,
},
["Destravar \"Fantasma\""] = {
181602,
},
["Destravar \"Montanhas\""] = {
181603,
},
["Destravar \"Magia\""] = {
181604,
},
["Destravar \"Templo Negro\""] = {
181605,
},
["Destravar \"Invencível\""] = {
181607,
},
["Destravar \"Ópera de Karazhan\""] = {
181609,
},
["Destravar \"O Torneio Argênteo\""] = {
181611,
},
["Evocar Espírito de Sangue"] = {
181626,
},
["Tomo dos Elementos Enfeitiçados"] = {
181638,
},
["Transmutar: Sangue Selvagem"] = {
181643,
},
["Tomo das Pedras Elementais"] = {
181651,
},
["Missão de Exploração"] = {
181652,
},
["Destravar \"Lamento dos Altaneiros\""] = {
181654,
},
["Destravar \"Dragoleta\""] = {
181655,
},
["Destravar \"Totens da Bocaina Velha\""] = {
181656,
},
["Destravar \"Montanhas Trovejantes\""] = {
181657,
},
["Destravar \"Carrossel de Negraluna\""] = {
181658,
},
["Destravar \"Ilha Shalandis\""] = {
181659,
},
["Disfarce de Kvaldir"] = {
193226,
},
["Fortitude Selvagem"] = {
181706,
},
["Câmera de S.E.L.F.I.E."] = {
181765,
},
["Lanterna de Helira"] = {
181790,
},
["Força Sombria"] = {
308914,
},
["Conjunto de Lentes de S.E.L.F.I.E."] = {
181883,
},
["Câmera de S.E.L.F.I.E. 2.0"] = {
181884,
},
["Evocar Audiofone Portátil"] = {
182015,
},
["Bênção de Elothir"] = {
182111,
},
["Peneira de Vero-aço"] = {
182116,
},
["Solda Primeva"] = {
182120,
},
["Couraria Espiritual"] = {
182121,
},
["Trama Primeva"] = {
182123,
},
["O Espírito da Guerra"] = {
182125,
},
["Lapidação Primeva"] = {
182127,
},
["Vinculação Temporal"] = {
182129,
},
["Filhote Vil"] = {
184480,
},
["Anzol Tiraosso"] = {
182226,
},
["Murloc Abissal"] = {
182284,
},
["Flautim do Fogo Flamejante"] = {
182346,
},
["Foto B.O.M.B.A."] = {
182512,
},
["Disfarce de Corvurso"] = {
192999,
},
["Água do Poço Lunar"] = {
182536,
},
["Chamado de Odyn"] = {
182568,
},
["Aspecto de Ursol"] = {
182665,
},
["Libertar"] = {
340096,
},
["Aspecto de Shakama"] = {
182723,
},
["Aspecto de Eluna"] = {
182724,
},
["_JKL Test Item In Spell Cast"] = {
182810,
},
["Aniquilador de Açovil"] = {
182912,
},
["Guarda-braços de Pedra de Meridiano"] = {
182928,
182962,
182970,
},
["Cinta de Pedra de Meridiano"] = {
182929,
182963,
182971,
},
["Brafoneiras de Pedra de Meridiano"] = {
182930,
182964,
182972,
},
["Grevas de Pedra de Meridiano"] = {
182931,
182965,
191931,
},
["Elmo de Pedra de Meridiano"] = {
182932,
182966,
191929,
},
["Manoplas de Pedra de Meridiano"] = {
182933,
182967,
191930,
},
["Botas de Pedra de Meridiano"] = {
182934,
182968,
191928,
},
["Peitoral de Pedra de Meridiano"] = {
182935,
182969,
182973,
},
["7.0 Vignette PH Fake Rares"] = {
182939,
},
["Guarda-braços de Demonaço"] = {
182944,
182974,
182982,
},
["Cinta de Demonaço"] = {
182945,
182975,
182983,
},
["Brafoneiras de Demonaço"] = {
182946,
182976,
182984,
},
["Grevas de Demonaço"] = {
182947,
182977,
182985,
},
["Elmo de Demonaço"] = {
182948,
182978,
182986,
},
["Manoplas de Demonaço"] = {
182949,
182979,
182987,
},
["Botas de Demonaço"] = {
182950,
182980,
182988,
},
["Peitoral de Demonaço"] = {
182951,
182981,
182989,
},
["Tesouros de Trommheim"] = {
182957,
},
["Tesouros de Azsuna"] = {
182958,
},
["Ferraduras de Pedra de Meridiano"] = {
182993,
182999,
},
["Terrorasa Corrompido"] = {
183117,
},
["Usar Forja"] = {
183149,
},
["Conjunto de Armadura de Pedra de Meridiano"] = {
183359,
},
["Orbe da Destruição"] = {
225133,
},
["Infusão Elemental"] = {
218295,
},
["Atraindo o Asacruel Alfa"] = {
183546,
},
["Pergaminho Rúnico"] = {
183614,
},
["Raiva Eredar"] = {
183617,
},
["Proteção de Sargeras"] = {
183650,
},
["Imbuir Efeitos Vis"] = {
183659,
},
["Insígnia da Lua Negra Profanada"] = {
183775,
},
["Mecanostruz de Guerra Cruel"] = {
183889,
},
["Desafio ao Presanegra!"] = {
183918,
183973,
183975,
},
["Cibório Malicioso"] = {
183927,
},
["Intuição Súbita"] = {
183929,
},
["Penacho Maldito de Anzu"] = {
183932,
},
["Fome Infinita"] = {
183942,
242536,
},
["Olhar Duro de Sethe"] = {
183951,
},
["Ampola de Aqualuna"] = {
183959,
},
["Destruir Totem"] = {
211828,
},
["Profecia do Medo"] = {
184066,
},
["Loucura Ululante"] = {
184249,
},
["Espirro de Sangue do Lorde Abissal"] = {
184257,
},
["Espelho em Chamas"] = {
184270,
},
["Capacitor das Almas"] = {
184291,
},
["Barra de Demonaço"] = {
184442,
},
["Depósito de Pedra de Meridiano"] = {
184454,
184456,
184457,
},
["Filhote de Éter Perdido"] = {
184481,
},
["Brasinha"] = {
184482,
},
["Estrato de Pedra de Meridiano"] = {
184484,
184485,
184486,
},
["Pedra de Meridiano Viva"] = {
184488,
184489,
184490,
},
["Depósito de Vilardósia"] = {
184492,
184493,
184494,
},
["Estrato de Vilardósia"] = {
184496,
184497,
184498,
},
["Vilardósia Viva"] = {
184500,
184501,
184502,
},
["Enxofre Infernal"] = {
184504,
184505,
},
["Meteoro Cadente"] = {
333167,
},
["Escudo Vil"] = {
253277,
256055,
},
["Coalescer Espíritos"] = {
184618,
},
["Emissão de Sombra Vil"] = {
184670,
},
["Ampola de Purificação do Mal"] = {
184727,
},
["Preencher Barril"] = {
396616,
396698,
396699,
},
["Olho da Morte de Kilrogg"] = {
184762,
},
["Decreto do Tirano"] = {
184767,
},
["Celeridade de Lince"] = {
184877,
},
["Guardião Impávido"] = {
184878,
},
["Espiral Profana"] = {
184897,
},
["Obliteração Congelada"] = {
184898,
},
["Senhor das Feras"] = {
184900,
},
["Visão Longínqua"] = {
184901,
},
["Breu"] = {
184902,
},
["Arcanista Selvagem"] = {
184903,
},
["Piromania"] = {
184904,
},
["Lança Atroz"] = {
184905,
},
["Movimentos Elusivos"] = {
184906,
},
["Sol Furioso"] = {
184908,
},
["Luz Amplificadora"] = {
184909,
},
["Dádiva do Salvador"] = {
184910,
},
["Foco da Vingança"] = {
184911,
},
["Disciplina dos Naaru"] = {
184912,
},
["Fadiga Mental"] = {
184915,
},
["Mutilador Tóxico"] = {
184916,
},
["Lâmina Esvisceradora"] = {
184917,
},
["Escondidos na Escuridão"] = {
184918,
},
["Maré Baixa"] = {
184921,
},
["Epidemia"] = {
184922,
},
["Enxame de Gul'dan"] = {
184923,
},
["Flambado"] = {
184924,
},
["Surto Tático"] = {
184925,
},
["Fúria do Berserker"] = {
184926,
},
["Kodo de Guerra Cruel"] = {
185052,
},
["Sino do Pesadelo"] = {
185055,
},
["Tocha Acesa"] = {
185109,
1281488,
1281490,
1281518,
1299520,
1299521,
},
["Frasco Rubro"] = {
212198,
224557,
},
["Aventureiro de Negraluna"] = {
185381,
},
["Breu Absoluto"] = {
185394,
},
["Choque Nitroelétrico"] = {
185443,
},
["Fórmula da Supremacia"] = {
185464,
},
["Tintura da Supremacia"] = {
185470,
},
["Fórmula de Flexibilidade"] = {
185471,
},
["Tintura de Flexibilidade"] = {
185472,
},
["Fórmula de Deflexão"] = {
185474,
},
["Tintura de Deflexão"] = {
185475,
},
["Tintura de Destreza"] = {
185476,
},
["Fórmula de Destreza"] = {
185477,
},
["Fórmula de Defesa"] = {
185478,
},
["Tintura de Defesa"] = {
185479,
},
["Fórmula de Divergência"] = {
185480,
},
["Tintura de Divergência"] = {
185481,
},
["Fórmula de Alacridade"] = {
185482,
},
["Tintura de Alacridade"] = {
185483,
},
["Fórmula de Precisão"] = {
185484,
},
["Tintura de Precisão"] = {
185485,
},
["Tônico Curativo de Negraluna"] = {
185490,
},
["Poção de Cura do Gladiador"] = {
185491,
},
["Rosquinha de Negraluna Dormida"] = {
185587,
},
["Caranguejo Casca-fantasma"] = {
185591,
},
["Blorp"] = {
185601,
},
["Construir Destróier"] = {
185603,
189658,
},
["Bomba de Porão"] = {
185606,
},
["Filé com Limão e Ervas"] = {
185703,
185704,
},
["Banquete Chique de Negraluna"] = {
185705,
185706,
},
["Banquete de Frutos do Mar Açucarado"] = {
185708,
185709,
},
["Apito do Marinheiro"] = {
185712,
},
["Tesouros de Val'sharah"] = {
185719,
},
["Construir Submarino"] = {
185842,
189660,
},
["Braçadeiras de Tramasseda"] = {
185934,
185942,
},
["Cilha de Tramasseda"] = {
185935,
185943,
},
["Palas de Tramasseda"] = {
185936,
185944,
},
["Pantalonas de Tramasseda"] = {
185937,
208353,
},
["Capuz de Tramasseda"] = {
185938,
208351,
},
["Luvas de Tramasseda"] = {
185939,
208350,
},
["Sapatilhas de Tramasseda"] = {
185940,
208352,
},
["Veste de Tramasseda"] = {
185941,
185945,
},
["Braçadeiras de Tramasseda Imbuída"] = {
185946,
185954,
},
["Cilha de Tramasseda Imbuída"] = {
185927,
185947,
185955,
},
["Palas de Tramasseda Imbuída"] = {
185928,
185948,
185956,
},
["Pantalonas de Tramasseda Imbuída"] = {
185929,
185949,
185957,
},
["Capuz de Tramasseda Imbuída"] = {
185930,
185950,
185958,
},
["Luvas de Tramasseda Imbuída"] = {
185931,
185951,
185959,
},
["Sapatilhas de Tramasseda Imbuída"] = {
185932,
185952,
185960,
},
["Veste de Tramasseda Imbuída"] = {
185933,
185953,
185961,
},
["Marcando o Alvo"] = {
186052,
300618,
},
["Capote de Tramasseda"] = {
186091,
},
["Paramento de Tramasseda"] = {
186094,
},
["Murça de Tramasseda"] = {
186097,
},
["Clâmide de Tramasseda"] = {
186100,
},
["Beca de Tramasseda Imbuída"] = {
186106,
186107,
186108,
},
["Paramento de Tramasseda Imbuída"] = {
186109,
186110,
186111,
},
["Murça de Tramasseda Imbuída"] = {
186112,
186113,
186114,
},
["Clâmide de Tramasseda Imbuída"] = {
186115,
186116,
186117,
},
["Lâminas do Príncipe Caído"] = {
190435,
},
["Construir Nau de Batalha"] = {
186222,
189659,
},
["Construir Transporte"] = {
186223,
},
["Construir Porta-aeronaus"] = {
186225,
},
["Lobo Atroz Infernal"] = {
186305,
},
["Grande Mestre da Arena"] = {
186318,
},
["Fortitude do Campeão"] = {
186323,
},
["Diligência do Campeão"] = {
186325,
},
["Algibeira de Tramasseda"] = {
186388,
},
["Conjunto de Tramasseda"] = {
186514,
},
["Planador Capenga"] = {
186530,
},
["Baú da Peste Chamejante"] = {
186745,
},
["Conversa"] = {
363492,
},
["Gronnídeo Sangrevil do Gladiador Primevo"] = {
186828,
},
["Cristal Refinador"] = {
186840,
},
["Disfarce de Plantíneo"] = {
186842,
},
["Farol Alto de Nevoeiro"] = {
187001,
},
["Tubarão Adamastor Adestrado"] = {
187002,
},
["Tomo dos Segredos"] = {
187146,
},
["Joia do Fogo do Inferno"] = {
187150,
},
["Mortalha Espiritual"] = {
187349,
},
["Sinalizar aos Canhões"] = {
187352,
},
["Imagem Mística"] = {
187356,
},
["Quirósporo Brilhante"] = {
187376,
},
["Chifre de Odyn - \"Derrote o Guarda-pórtico: Desperte o Guarda-pórtico\""] = {
187378,
},
["Asesporo Poeirento"] = {
187383,
},
["Filhote de Espinho Sangrento"] = {
187384,
},
["Osso Indestrutível"] = {
187399,
},
["Crânio do Chefe Louco"] = {
187451,
},
["Essência Polida Potente"] = {
187489,
},
["Essência Forjada em Aço Potente"] = {
187490,
},
["Essência de Vero-aço Potente"] = {
187491,
},
["Essência de Tramandinga Potente"] = {
187492,
},
["Amplificador de Taladita Potente"] = {
187493,
},
["Cristal de Arma Potente"] = {
187494,
},
["Tarô Encantado Potente"] = {
187495,
},
["Rebimboca Avançada"] = {
187496,
},
["Redutor de Ruído Bidirecional"] = {
187497,
},
["Essência Polida Selvagem"] = {
187513,
},
["Essência Forjada em Aço Selvagem"] = {
187514,
},
["Essência de Vero-aço Selvagem"] = {
187515,
},
["Essência de Tramandinga Selvagem"] = {
187516,
},
["Amplificador de Taladita Selvagem"] = {
187517,
},
["Cristal de Arma Selvagem"] = {
187518,
},
["Tarô Encantado Selvagem"] = {
187519,
},
["Percussor de Taladita"] = {
187520,
},
["Lentes Anti-infra-azul"] = {
187521,
},
["Descoberta"] = {
319244,
319246,
319247,
},
["Guardião do Ninho Corrompido"] = {
187532,
},
["6.2 Pet Battles - Pet Supplies (Fel-Touched)"] = {
187534,
},
["Instalar Explosivos"] = {
187547,
},
["Bezerro Silvestre"] = {
187555,
},
["Pedra de Treinamento Maculada pela Vilania"] = {
187567,
},
["Maalus"] = {
187605,
187615,
},
["Nithramus"] = {
187607,
187611,
},
["Thorasus"] = {
187608,
187614,
},
["Sanctus"] = {
187609,
187613,
},
["Eteralus"] = {
187610,
187612,
},
["Taladita de Acerto Crítico Imaculada"] = {
187750,
},
["Taladita de Aceleração Imaculada"] = {
187754,
},
["Taladita de Maestria Imaculada"] = {
187755,
},
["Taladita de Vigor Imaculada"] = {
187757,
},
["Bomb Collected Credit"] = {
187657,
},
["A Flor Perfeita"] = {
187676,
},
["Pétala Vil"] = {
187681,
},
["Trinchar"] = {
272502,
},
["Braseiro do Despertar"] = {
187748,
},
["Seta Ofuscante"] = {
187892,
},
["Bastão Ofuscante"] = {
187935,
},
["Poção de Cura Ancestral"] = {
188016,
188297,
188299,
188300,
},
["Poção de Mana Ancestral"] = {
188017,
188301,
188302,
188303,
},
["Poção de Rejuvenescimento Ancestral"] = {
188018,
188304,
188305,
188306,
},
["Fórmula de Magia Pura"] = {
188019,
188307,
188308,
188309,
},
["Elixir Silvestre"] = {
188020,
188310,
188311,
188312,
},
["Elixir Avalanche"] = {
188021,
188313,
188314,
188315,
},
["Poção do Passo Celeste"] = {
188024,
188319,
188320,
188321,
},
["Pedra do Alquimista Infernal"] = {
188026,
188322,
188323,
188324,
},
["Poção da Graça Mortal"] = {
188027,
188325,
188326,
188327,
},
["Poção da Guerra Antiga"] = {
188028,
188328,
188329,
188330,
},
["Poção Irredutível"] = {
188029,
188331,
188332,
188333,
},
["Poção da Torrente Meridional"] = {
188030,
188334,
188335,
188336,
},
["Frasco do Pacto Sussurrado"] = {
188031,
188337,
188338,
188339,
},
["Frasco do Sétimo Demônio"] = {
188033,
188340,
188341,
188342,
},
["Frasco dos Exércitos Incontáveis"] = {
188034,
188343,
188344,
188345,
},
["Frasco de Dez Mil Cicatrizes"] = {
188035,
188346,
188347,
188348,
},
["Caldeirão Espiritual"] = {
188036,
188349,
188350,
188351,
},
["Tubarão Esquerdo"] = {
188084,
},
["Frasco Espiritual"] = {
188116,
},
["Holofote Pessoal"] = {
188172,
},
["Pista 3"] = {
188193,
},
["Cadeira de Cogumelo da Caverna"] = {
188194,
},
["Elminho Viking"] = {
188226,
},
["Chapéu dos Barba de Ferro."] = {
188228,
},
["Mortalhazinha Ninja"] = {
188230,
},
["Espada da Verdade"] = {
188232,
},
["Elminho de Placas"] = {
188239,
},
["Chapelinho Pirata"] = {
188241,
},
["Reservas de Munição"] = {
188250,
},
["Radar Aéreo Automático"] = {
188251,
},
["Espaço Extra"] = {
188253,
},
["Lançador de Fumaça Vil"] = {
188254,
},
["Despensa"] = {
188255,
},
["Luneta Fantasmagórica"] = {
188256,
},
["Estabilizador Interno Giroscópico"] = {
188257,
},
["Cortador de Gelo"] = {
188258,
},
["Tanques de Nitro"] = {
188259,
},
["Minas Sonoras Q-43"] = {
188260,
},
["Tripulação Salgada"] = {
188261,
},
["Campo de Amplificação Sônica"] = {
188262,
},
["Leme de Ferro Verdadeiro"] = {
188263,
},
["Rede de Pesca Morsana"] = {
188264,
},
["Inafundável"] = {
188265,
},
["Módulo de Resgate de Naufrágio"] = {
188266,
},
["Skaggltraggo"] = {
188316,
188317,
188318,
},
["Fogueira de Chamas Vis"] = {
188401,
},
["Torso do Fogo do Inferno"] = {
188421,
},
["Manoplas do Fogo do Inferno"] = {
188422,
},
["Elmo do Fogo do Inferno"] = {
188423,
},
["Calças do Fogo do Inferno"] = {
188425,
},
["Omoplatas do Fogo do Inferno"] = {
188426,
},
["Distintivo do Fogo do Inferno"] = {
188427,
},
["11º Aniversário de WoW"] = {
188454,
},
["Borrifador para Insetos"] = {
188466,
},
["Gorja Rançosa"] = {
215404,
},
["Fome Eterna"] = {
208985,
},
["Fedor Violento"] = {
188696,
},
["Sombras Mortíferas"] = {
340092,
},
["Evocando Diabrete"] = {
188728,
},
["Tesouros de Alta Montanha"] = {
188741,
},
["Essência de Zanzil Destilada"] = {
188756,
},
["Pegador de Vela"] = {
188769,
},
["Transmutação Selvagem"] = {
188800,
188801,
188802,
},
["Busca de Tesouros"] = {
188843,
364478,
},
["Potencializando Item"] = {
188845,
},
["Isca de Farnesim Bocavil"] = {
188904,
},
["Segredo da Gosma"] = {
189016,
},
["Gronnídeo Sangrevil do Gladiador Selvagem"] = {
189043,
},
["Gronnídeo Sangrevil do Gladiador Pugnaz"] = {
189044,
},
["Espadas Cristalinas"] = {
214838,
},
["Tratado Comercial: Arakkoas Proscritos"] = {
189205,
},
["O Chifre de Havi"] = {
189244,
},
["Obelisco Corrompido Primevo"] = {
189269,
},
["Fragmento de Cyrukh"] = {
189357,
},
["Gronnídeo Carvopunho"] = {
189364,
},
["Transformar em Recursos da Guarnição"] = {
189386,
},
["Medalhão da Legião"] = {
189389,
},
["Converter em Petróleo"] = {
189419,
},
["Evocar Esquife do Capitão"] = {
189439,
},
["As Lâminas Gêmeas do Enganador"] = {
189916,
},
["Bolsa de Gostosuras de Esquilo do Skoller"] = {
189561,
},
["Queimador de Chama de Meridiano"] = {
189624,
},
["Semente Mágica"] = {
189664,
},
["Você Pegou Vela"] = {
189807,
},
["Teleporte para o Estaleiro"] = {
189838,
},
["Lembrança da Árvore Mãe"] = {
339064,
},
["Pedido Urgente: Estaleiro"] = {
189962,
},
["Espreitador Vil Illidari"] = {
189998,
},
["Guardião do Bosque"] = {
189999,
},
["Petiska"] = {
190020,
},
["Evocar Brilhapata"] = {
190035,
},
["Evocar Murkidan"] = {
190036,
},
["Adquirir Mapa do Tesouro: Selva de Tanaan"] = {
190180,
},
["Summon Rescued Hatchling"] = {
190288,
},
["Especial de Helbrim"] = {
190337,
},
["Trituração em Massa de Erválgida"] = {
190381,
},
["Trituração em Massa de Ervígnea"] = {
190382,
},
["Trituração em Massa de Papa-mosca de Gorgrond"] = {
190383,
},
["Trituração em Massa de Florestrela"] = {
190384,
},
["Trituração em Massa de Ponta-de-seta de Nagrand"] = {
190385,
},
["Trituração em Massa de Orquídea de Talador"] = {
190386,
},
["Poção de Pústulas Borbulhantes"] = {
190532,
},
["Pallas"] = {
190583,
},
["Dáusia Bemboa"] = {
190584,
},
["Sacerdote Solar Vayx"] = {
190585,
},
["Construir Poço de Petróleo"] = {
190606,
},
["Criando Feixe"] = {
190626,
},
["Dáusia Faiscala"] = {
190631,
},
["Abre-trilhas"] = {
441348,
441355,
441357,
},
["Ensinamentos dos Saberon: Abre-trilhas"] = {
190633,
},
["Estandarte dos Caçadores de Cabeças de Vol'jin"] = {
190634,
},
["Estandarte da Mão do Profeta"] = {
190639,
},
["Estandarte dos Espreitapresa"] = {
190640,
},
["Estandarte da Ordem dos Despertos"] = {
190641,
},
["Vestes Cerimoniais de Karabor"] = {
190653,
},
["Equipamento de Batalha do Bruto do Lobo do Gelo"] = {
190655,
},
["Flamáquila Flamejante"] = {
190681,
},
["Filhote Selvagem"] = {
190682,
},
["Javiltusco Eriçado"] = {
190690,
},
["Ashbringer Credit"] = {
190777,
},
["Ovos Vis e Presunto"] = {
190788,
190829,
},
["Buscar Presa"] = {
190809,
190810,
299843,
},
["Fantasia de Gnoll"] = {
190826,
},
["Tormentária Inflável"] = {
190831,
},
["Fantasia Soberba de VanCleef"] = {
190837,
},
["Palavra do Acerto Crítico"] = {
190866,
190992,
191009,
},
["Palavra da Aceleração"] = {
190867,
190993,
191010,
},
["Palavra da Maestria"] = {
190868,
190994,
191011,
},
["Palavra da Versatilidade"] = {
190869,
190995,
191012,
211546,
},
["Vinculação do Acerto Crítico"] = {
190870,
190996,
191013,
},
["Vinculação da Aceleração"] = {
190871,
190997,
191014,
},
["Vinculação da Maestria"] = {
190872,
190998,
191015,
},
["Vinculação da Versatilidade"] = {
190873,
190999,
191016,
},
["Palavra da Força"] = {
190874,
191000,
191017,
},
["Palavra da Agilidade"] = {
190875,
191001,
191018,
},
["Palavra do Intelecto"] = {
190876,
191002,
191019,
},
["Vinculação da Força"] = {
190877,
191003,
191020,
},
["Vinculação da Agilidade"] = {
190878,
191004,
191021,
},
["Vinculação do Intelecto"] = {
190879,
191005,
191022,
},
["Marca da Garra"] = {
190892,
191006,
191023,
},
["Marca do Exército Distante"] = {
190893,
191007,
191024,
},
["Marca do Sátiro Oculto"] = {
190894,
191008,
191025,
},
["Dádiva do Coletor"] = {
190954,
},
["Dádiva do Caça-Gemas"] = {
190955,
},
["Dádiva do Ceifeiro"] = {
190956,
},
["Dádiva do Açougueiro"] = {
190957,
},
["Cerveja Misteriosa"] = {
190968,
},
["Viljavardo Mortusco"] = {
190977,
},
["Herborismo da Legião"] = {
190988,
},
["Mineração da Legião"] = {
190989,
},
["Esfolamento da Legião"] = {
190990,
},
["Sondagem da Legião"] = {
190991,
},
["Ativar Noturnália"] = {
191301,
},
["Chamado do Caçador"] = {
210642,
},
["Caldeirão Encantado"] = {
191071,
191074,
},
["Tocha Encantada"] = {
191072,
191075,
},
["Caneta Encantada"] = {
191073,
191076,
},
["Braseiro de Luz Meridiana"] = {
191078,
223297,
},
["Bola de Neve Selvagem"] = {
191135,
},
["Bombarda Endotérmica"] = {
191176,
},
["Fantasia Soberba de Asa da Morte"] = {
191194,
},
["Fantasia de Gárgula"] = {
191204,
},
["Fantasia de Nerubiano"] = {
191205,
},
["Fantasia de Entidade"] = {
191206,
},
["Sidra Frisante de Maçã"] = {
191212,
},
["Bola de Neve Amarela"] = {
191214,
},
["Ilusão: Garras do Inverno"] = {
217452,
},
["\"Duende Festivo\""] = {
191219,
},
["Pegando"] = {
278104,
},
["Ativar Lutadores Festivos"] = {
191300,
},
["Ativar Hóspedes Hediondos"] = {
191302,
},
["Ativar Cerveja da Bruxa"] = {
191303,
},
["Ativar Rastejantes Sinistros"] = {
191304,
},
["Pacote de Festa Haja Luz"] = {
191305,
},
["Árvores e Presentes"] = {
191306,
},
["Trenós e Arremessadores de Neve"] = {
191307,
},
["Guardas e Cheize"] = {
191308,
},
["Visco e Meias"] = {
191309,
},
["Lacaio de Rabugentus"] = {
191314,
},
["Convocação Real"] = {
191405,
191467,
},
["Espiral Mortífera"] = {
334949,
},
["Filhote de Gorjagris"] = {
191425,
},
["Runa Vantus: Ursoc"] = {
191464,
192808,
192860,
192891,
},
["Baralho de Domínio"] = {
191563,
191654,
},
["Baralho de Fogo do Inferno"] = {
191611,
191655,
},
["Baralho de Promessas"] = {
191623,
191656,
},
["Baralho de Imortalidade"] = {
191632,
191657,
},
["Celesterror Pairante"] = {
191633,
},
["Guardião da Tempestade"] = {
214864,
},
["Desbravamento de Draenor"] = {
191645,
},
["Carta de Negraluna da Legião"] = {
192859,
192890,
},
["Shuffle Aura"] = {
191661,
},
["Fedor"] = {
315304,
},
["Flor do Memorial"] = {
191846,
},
["Picareta de Ronos"] = {
191910,
},
["Bengalinha Doce"] = {
191920,
},
["Ataques Sombrios"] = {
215658,
},
["Rabugentino"] = {
191967,
},
["Espírito Regressante"] = {
191993,
},
["Lança de Luz"] = {
214203,
},
["Expelir Luz"] = {
214198,
},
["Vendaval"] = {
361149,
},
["Comer Rações"] = {
192119,
},
["Saco de Aranhas"] = {
192165,
},
["Saco de Aranhas Espectrais"] = {
192166,
},
["Moeda de Muitas Caras"] = {
192225,
},
["Poção de Proteção Vil"] = {
192233,
},
["Marca do Espreitador"] = {
195696,
},
["Marcar"] = {
192411,
},
["Fantasia Minúscula de Espantalho"] = {
192472,
},
["Flanco Podre"] = {
192475,
},
["Águas Ascendentes"] = {
289885,
},
["Pergaminho do Conhecimento Esquecido"] = {
192729,
192802,
},
["Disfarce Convincente de Bicho"] = {
195427,
},
["Ruína dos Reis"] = {
214320,
},
["Runa Vantus: Nythendra"] = {
192761,
192809,
192861,
192892,
},
["Runa Vantus: Il'gynoth, o Coração da Corrupção"] = {
192762,
192810,
192862,
192893,
},
["Runa Vantus: Dragões do Pesadelo"] = {
192763,
192811,
192863,
192894,
},
["Runa Vantus: Xavius"] = {
192764,
192812,
192864,
192895,
},
["Runa Vantus: Elerethe Renferal"] = {
192765,
192813,
192865,
192896,
},
["Runa Vantus: Cenarius"] = {
192766,
192814,
192866,
192897,
},
["Runa Vantus: Skorpyron"] = {
192767,
192815,
192867,
192898,
},
["Runa Vantus: Anomalia Cronomática"] = {
192768,
192816,
192868,
192899,
},
["Runa Vantus: Trilliax"] = {
192769,
192817,
192869,
192900,
},
["Runa Vantus: Magilâmina Aluriel"] = {
192770,
192818,
192870,
192901,
},
["Runa Vantus: Taecondrius"] = {
192771,
192819,
192871,
192902,
},
["Runa Vantus: Alto-botânico Tel'arn"] = {
192772,
192820,
192872,
192903,
},
["Runa Vantus: Krosus"] = {
192773,
192821,
192873,
192904,
},
["Runa Vantus: Áugure Estelar Etraeus"] = {
192774,
192822,
192874,
192905,
},
["Runa Vantus: Grã-magistra Elisande"] = {
192775,
192823,
192875,
192906,
},
["Runa Vantus: Gul'dan"] = {
192776,
192824,
192876,
192907,
},
["Kit de Romance Apimentado"] = {
211981,
},
["Glifo do Desvanecimento Fantasmagórico"] = {
192838,
},
["Grimório do Diabrete Vil"] = {
192839,
219425,
},
["Glifo de Fagulhas"] = {
192840,
},
["Glifo do Blecaute"] = {
192841,
},
["Glifo da Sentinela"] = {
192842,
},
["Glifo do Raio da Garça Crepitante"] = {
192843,
},
["Glifo do Raptor Espectral"] = {
192844,
},
["Glifo da Chama Estelar"] = {
192845,
},
["Glifo da Rainha"] = {
192846,
},
["Glifo de Almas Tocadas pela Vileza"] = {
192849,
},
["Glifo das Chamas Crepitantes"] = {
192850,
},
["Glifo das Asas Inativas"] = {
192851,
},
["Glifo das Asas Esfarrapadas"] = {
192852,
},
["Tarô da Profecia"] = {
192855,
192856,
},
["10 de Mana Ancestral"] = {
192922,
},
["Assinar o Contrato"] = {
192924,
},
["Lançar Frisbee"] = {
192968,
},
["Profanador do Bosque"] = {
193007,
},
["Colocando Curativos"] = {
193077,
},
["30 de Mana Ancestral"] = {
193080,
},
["70 de Mana Ancestral"] = {
193081,
},
["7.0 Item - Vignette - Stormheim - Wolf Pack Proc"] = {
193179,
},
["Credit - Shard Collected"] = {
193253,
},
["Filho do Sanguinolento"] = {
193279,
},
["Visão dos Vraikalen"] = {
193287,
},
["7.0 Stormheim - Vignette Reward - Head Squid - BJI"] = {
193291,
},
["Arremessar Barco de Brinquedo Vraikalen"] = {
193310,
},
["Convocar Vethir"] = {
193327,
},
["Memória do Espírito de Helheim"] = {
193333,
},
["Mordida de Fenri"] = {
193339,
},
["Gema Incrustada de Cracas"] = {
193345,
},
["Absorvendo"] = {
280636,
290822,
291566,
},
["Crispin"] = {
193368,
},
["Emmigosa"] = {
193388,
},
["Foguinho"] = {
453266,
},
["Vínculo com Jogador"] = {
193407,
},
["Geleia Aguatorpe"] = {
193434,
},
["Olhar da Legião"] = {
193456,
230150,
},
["Chamado ao Caos Eterno"] = {
336214,
},
["Bombardeio Vil"] = {
337775,
},
["Dragonetinho Filho da Tempestade"] = {
193514,
},
["Infusão de Cristal Vil"] = {
193547,
},
["Manamaníaco Energizado"] = {
193572,
},
["Manamaníaco Potencializado"] = {
193588,
},
["Manamaníaco Empíreo"] = {
193589,
},
["Fissura Dimensional Básico"] = {
193669,
},
["Tsunami Aguabranca"] = {
193679,
},
["Chifre Celeste Filhote"] = {
193680,
},
["Espectro"] = {
468317,
},
["Summon Sand Piper"] = {
193687,
},
["Corcel de Guerra Prestigioso"] = {
193695,
},
["Recuperando o Martelo da Perdição"] = {
193749,
},
["Teleporte: Salão do Guardião"] = {
193759,
},
["Extraindo Amostras"] = {
201044,
},
["Plantar Aethril"] = {
193795,
},
["Plantar Folha-de-sonho"] = {
193797,
},
["Plantar Flor-de-raposa"] = {
193798,
},
["Plantar Fjarnskaggl"] = {
193799,
},
["Plantar Rosa-da-luz-estelar"] = {
193800,
},
["Plantar Maltevil"] = {
193801,
},
["Botarangue de Bico Espetado"] = {
193832,
},
["Broot"] = {
193943,
},
["Criar Armadilha de Campo de Estática"] = {
193945,
},
["Armadilha de Urso Kvaldir"] = {
193958,
},
["Poção da Fuga Covarde"] = {
194076,
},
["Dente Inteiro"] = {
194170,
},
["Garra Inteira"] = {
194171,
},
["Carniçaria da Legião"] = {
194173,
},
["Estripamento da legião"] = {
194203,
},
["Espelho Perdido no Tempo"] = {
194812,
},
["Porquinho Vil"] = {
194294,
},
["Geleia Pesada"] = {
194330,
},
["Aranha de Creche"] = {
194357,
},
["Rapineiro Vigia-noite"] = {
194393,
},
["Infusão de Saylanna"] = {
194418,
},
["Falcodrago Eclipse"] = {
194464,
},
["Marca dos Grislíngua"] = {
194481,
},
["Luz Concentrada"] = {
290120,
},
["Vontade de Nortúndria"] = {
194544,
},
["Comenda do Kirin Tor"] = {
194553,
},
["Comenda da Lâmina de Ébano"] = {
194558,
},
["Comenda da Cruzada Argêntea"] = {
194559,
},
["Comenda dos Filhos de Hodir"] = {
194561,
},
["Comenda do Repouso das Serpes"] = {
194562,
},
["Assento do Amor"] = {
194623,
},
["Comenda do Consórcio"] = {
194568,
},
["Comenda dos Sha'tar"] = {
194569,
},
["Comenda de Thrallmar"] = {
194570,
},
["Comenda da Fortaleza da Honra"] = {
194574,
},
["Comenda da Expedição Cenariana"] = {
194575,
},
["Comenda dos Defensores do Tempo"] = {
194576,
},
["Comenda do Bairro Inferior"] = {
194578,
},
["Item - Ampulheta da Eternidade - Evocar"] = {
194579,
},
["Mácula do Mar"] = {
215670,
},
["Lança da Angústia"] = {
242605,
},
["Comenda da Expedição da Horda"] = {
194609,
},
["Comenda da Vanguarda da Aliança"] = {
194613,
},
["Espírito da Jornada"] = {
256697,
},
["Braceletes de Couro Bélico"] = {
194703,
194711,
},
["Cinto de Couro Bélico"] = {
194704,
194716,
},
["Guarda-ombros de Couro Bélico"] = {
194705,
194717,
},
["Calças de Couro Bélico"] = {
194706,
194712,
},
["Máscara de Couro Bélico"] = {
194707,
194713,
},
["Luvas de Couro Bélico"] = {
194708,
194714,
},
["Pisantes de Couro Bélico"] = {
194709,
194715,
},
["Gibão de Couro Bélico"] = {
194710,
194718,
},
["Braceletes de Couro Medonho"] = {
194719,
194727,
194787,
},
["Cinto de Couro Medonho"] = {
194720,
194728,
194788,
},
["Guarda-ombros de Couro Medonho"] = {
194721,
194729,
194789,
},
["Calças de Couro Medonho"] = {
194722,
194730,
194786,
},
["Máscara de Couro Medonho"] = {
194723,
194731,
194784,
},
["Luvas de Couro Medonho"] = {
194724,
194732,
194790,
},
["Pisantes de Couro Medonho"] = {
194725,
194733,
194785,
},
["Gibão de Couro Medonho"] = {
194726,
194734,
194791,
},
["Embraces Batalhantes"] = {
194743,
194751,
},
["Cinturão Batalhante"] = {
194744,
194756,
},
["Espaldares Batalhantes"] = {
194745,
194757,
},
["Perneiras Batalhantes"] = {
194746,
194752,
},
["Elmo Batalhante"] = {
194739,
194747,
194753,
},
["Guantes Batalhantes"] = {
194748,
194754,
},
["Botinas Batalhantes"] = {
194741,
194749,
194755,
},
["Cota Batalhante"] = {
194750,
194758,
},
["Embraces de Tumbescama"] = {
194759,
194767,
194796,
},
["Cinturão de Tumbescama"] = {
194760,
194768,
194797,
},
["Espaldares de Tumbescama"] = {
194761,
194769,
194798,
},
["Perneiras de Tumbescama"] = {
194762,
194770,
194792,
},
["Elmo de Tumbescama"] = {
194763,
194771,
194794,
},
["Guantes de Tumbescama"] = {
194764,
194772,
194799,
},
["Botinas de Tumbescama"] = {
194765,
194773,
194793,
},
["Cota de Tumbescama"] = {
194766,
194774,
194795,
},
["Argola Flamejante"] = {
194775,
213325,
},
["Cama de Couro para Mascote"] = {
194776,
},
["Coleira de Couro para Ajudante"] = {
194778,
213314,
},
["Assento do Amor de Couro"] = {
194779,
},
["Arnês de Montaria do Chifrancião"] = {
194780,
},
["Presa de Grisbocarra"] = {
194807,
},
["Criar Receita de Couraria"] = {
195093,
},
["Consertando o Núcleo"] = {
195130,
},
["Push Item - Hide of Icehowl"] = {
195157,
},
["Push Item - Hide of Occu'thar"] = {
195158,
},
["Push Item - Hide of Horridon"] = {
195159,
},
["Push Item - Hide of Fenryr"] = {
195160,
},
["Push Item - Scale of Drakol'nir"] = {
195161,
},
["Push Item - Scale of Netherspite"] = {
195162,
},
["Push Item - Scale of Sartharion"] = {
195163,
},
["Push Item - Scale of Garalon"] = {
195164,
},
["Push Item - Scale of Serpentrix"] = {
195165,
},
["Push Item - Enormous Hippogryph Scale"] = {
195166,
},
["Conversar com Cativo Naufragado"] = {
195183,
},
["Faca de Esfolamento da Mãe"] = {
195258,
},
["Evocações da Arquimaga Modera"] = {
195264,
},
["Armadura Reforçada"] = {
253084,
},
["Energia da Nascente da Noite"] = {
214571,
214577,
},
["Fúria Colérica"] = {
222266,
},
["Ondino Fétido"] = {
195368,
},
["Aventureiro Folhacardo"] = {
195369,
},
["Gatinho Sabre Erguido"] = {
195370,
},
["Atador da Luz Meridiana"] = {
195379,
},
["Dádiva do Torneio"] = {
195386,
},
["Berloque JxJ de Mercenário"] = {
195405,
},
["Efeitos do Bastão Syxsehnz"] = {
195461,
},
["Acionar Baú com Armadilha"] = {
195470,
},
["Broche de Prata Guilneano"] = {
195498,
},
["Disfarce de Folhacardo"] = {
195509,
},
["Mini Totem do Pesadelo"] = {
195545,
},
["Abrir Portal da Legião"] = {
195604,
},
["Acionar Tesouro Sem Fim"] = {
195692,
},
["Visão do Aspecto Verde"] = {
195708,
},
["Summon Worn Doll"] = {
195753,
},
["Summon Moonfeather Statue"] = {
195782,
},
["Butim do Vigilante do Caminho"] = {
195806,
},
["Gazua Adornada"] = {
195809,
},
["Âmbar Escuro Letal"] = {
195848,
},
["Azsunita Veloz"] = {
195849,
},
["Opala da Rainha Primorosa"] = {
195851,
},
["Olho da Profecia Mortal"] = {
195852,
},
["Aurorita Célere"] = {
195853,
},
["Rubiscuro Primoroso"] = {
195855,
},
["Aro de Âmbar Escuro"] = {
195856,
195902,
195923,
},
["Aro de Pedra Celeste"] = {
195857,
195903,
195924,
},
["Aro de Azsunita"] = {
195858,
195904,
195925,
},
["Pingente de Âmbar Escuro"] = {
195859,
195905,
195926,
},
["Pingente de Pedra Celeste"] = {
195860,
195906,
195927,
},
["Pingente de Azsunita"] = {
195861,
195907,
195928,
},
["Elo Profético"] = {
195862,
195908,
195929,
},
["Elo da Voragem"] = {
195863,
195909,
195930,
},
["Elo de Aurorita"] = {
195864,
195910,
195931,
},
["Pingente de Rubiscuro Mágico"] = {
195865,
195911,
195932,
},
["Medalhão de Aurorita Abençoado"] = {
195866,
195912,
195933,
},
["Gargantilha de Pandemonita Pervertida"] = {
195867,
195913,
195934,
},
["Pingente de Rubiscuro Sutil"] = {
195868,
195914,
195935,
},
["Colar da Profecia Sereno"] = {
195869,
195915,
195936,
},
["Gargantilha de Pandemonita Vingativa"] = {
195870,
195916,
195937,
},
["Amuleto da Voragem Silvestre"] = {
195871,
195917,
195938,
},
["Colar da Profecia Intrépido"] = {
195872,
195918,
195939,
},
["Amuleto da Voragem Ancestral"] = {
195873,
195919,
195940,
},
["Medalhão de Aurorita Íntegro"] = {
195874,
195920,
195941,
},
["Gorjal de Pedrafúria Furioso"] = {
195875,
195921,
195942,
},
["Gorjal de Pedrafúria Cruel"] = {
195876,
195922,
195943,
},
["Olho de Sabre"] = {
195877,
},
["Olho de Sabre da Força"] = {
195878,
},
["Olho de Sabre da Agilidade"] = {
195879,
},
["Olho de Sabre do Intelecto"] = {
195880,
},
["JoiaCraft"] = {
196067,
},
["Caminho de Elothir"] = {
195949,
},
["Amigo de Bolso"] = {
195991,
},
["Amizade de Bolso"] = {
195994,
},
["Sangue Ladino"] = {
196000,
},
["Felo'melorn"] = {
196023,
},
["Purificar Alma"] = {
323436,
},
["Assumindo Controle"] = {
196184,
},
["Vigor Profano"] = {
428921,
},
["Tempestade Turbulenta"] = {
278719,
},
["Abraço de Zanzil"] = {
196342,
},
["Montaria de Couro Pétreo"] = {
196648,
208705,
},
["Milagre Divino"] = {
226277,
},
["Luz nas Trevas"] = {
196415,
},
["Remove Tracking"] = {
196417,
},
["Passo Solar"] = {
196420,
},
["Sacrifício Eterno"] = {
196423,
},
["Remover Tomos"] = {
196431,
196433,
196435,
196436,
},
["Carpunhal"] = {
196446,
},
["Trompa do Escudeiro de Prata"] = {
196454,
},
["Perfurar a Bolha de Sashj'tar"] = {
196494,
},
["Sinalizador da Luz Estelar"] = {
196535,
},
["Magia Volátil"] = {
215857,
},
["Olho Cristalino de Undravius"] = {
196583,
},
["Riscado"] = {
315277,
315281,
315282,
},
["Corrupção Purgante"] = {
196669,
},
["Espírito de Eche'ro"] = {
196681,
},
["Imagem Divina"] = {
336400,
},
["Fazer Pipa Chifre Celeste"] = {
196757,
},
["Pipa Chifre Celeste Abandonada"] = {
196759,
},
["Pipa Chifre Celeste de Pena de Roca"] = {
196768,
},
["Gerador de Diabrete"] = {
196777,
},
["Colocar Carpa"] = {
196792,
},
["Alma Estilhaçada"] = {
218886,
},
["Majestosidade do Chifrancião"] = {
196847,
},
["Demonstone Aura"] = {
196904,
},
["Start Conversation"] = {
262222,
262258,
},
["Marcador de Caminhada Temporal TBC"] = {
196969,
},
["Marcador de Caminhada Temporal WLK"] = {
196970,
},
["Tiro de Bicho"] = {
196974,
},
["Rastejar"] = {
407366,
},
["Launch Mardum Scenario"] = {
197118,
},
["Send Rune Game Event and Destroy"] = {
197136,
},
["Rasgatripa"] = {
266937,
},
["Pé-de-cabra"] = {
197257,
},
["Vínculo de Hati"] = {
197344,
},
["Especial do Trovão"] = {
197373,
},
["Arma Amolada"] = {
197382,
},
["Finalização"] = {
340089,
},
["Força da Alma"] = {
309525,
},
["Lâmina da Ruína"] = {
340082,
},
["Agoureiro"] = {
205755,
},
["7.0 Artifacts - All Weapons - General Weapon Equipped Passive (CSA)"] = {
197886,
},
["Ceifador Brutal"] = {
214168,
},
["Seta Necrótica"] = {
329041,
},
["Postura da Montanha"] = {
214423,
},
["Grande Banquete de Valhallas"] = {
198643,
},
["Craniarma de Relampejo"] = {
198991,
199005,
},
["Craniarma Tática"] = {
198992,
199006,
},
["Craniarma de Ferrolho"] = {
198993,
199007,
},
["Craniarma Reforçada"] = {
198994,
199008,
},
["Canhão Craniano Semiautomágico"] = {
198968,
198995,
199009,
},
["Canhão Craniano Serrado"] = {
198969,
198996,
199010,
},
["Canhão Craniano de Cano Duplo"] = {
198970,
198997,
199011,
},
["Canhão Craniano com Mira de Ferro"] = {
198971,
198998,
199012,
},
["Distribuidor de Balas Portátil"] = {
198999,
199013,
200271,
},
["Carga de Pólvora"] = {
199000,
199014,
200285,
202039,
},
["Arma de Curativos de Recarga Ativa"] = {
199001,
199015,
200287,
},
["Kit de Armas"] = {
199002,
199016,
199059,
},
["Martelo Automático"] = {
199003,
199017,
199109,
},
["Pilar Detector de Falhas"] = {
199004,
199018,
199115,
},
["Arma de Pé"] = {
202844,
},
["Gerador de Buraco de Minhoca Intra-Dalaran"] = {
198979,
},
["Tutorial de Modelo de Circuito de Blingtron"] = {
198980,
200015,
},
["Módulo de Demólitus: Modo de Geração de Buraco de Minhoca"] = {
198983,
200149,
},
["Módulo de Demólitus: Modo de Conserto"] = {
198984,
200087,
},
["Módulo de Demólitus: Modo de Detecção de Falhas"] = {
198985,
200106,
},
["Módulo de Demólitus: Modo de Exibição de Fogos de Artifício"] = {
200144,
},
["Módulo de Demólitus: Modo de Distribuição de Petiscos"] = {
200145,
},
["Módulo de Demólitus: Modo Ostentação"] = {
198989,
200146,
},
["Módulo de Demólitus: Modo de Combate Tripulado"] = {
200148,
},
["Cetro de Toryl"] = {
199200,
},
["Pedra-da-lua Maior"] = {
199296,
},
["Criar uma Pedra do Portal da Legião Maior"] = {
199300,
},
["Ativar Portal Maior"] = {
222032,
},
["Evocar Redemoinho"] = {
199307,
},
["Absorver Carga"] = {
199404,
},
["Tesouros de Suramar"] = {
199416,
},
["Ira da Consumição"] = {
337128,
},
["Al'burq"] = {
199502,
},
["[DNT] Literally Jurassic Ping"] = {
199763,
},
["Recuperando as Armas da Tempestade"] = {
199859,
},
["Capacete"] = {
441807,
},
["Recuperando as Garras de Ursoc"] = {
199963,
},
["Buraco de Minhoca Intra-Dalaran"] = {
199978,
},
["Olho de Azzorok"] = {
200060,
},
["Summon Reaves"] = {
200061,
},
["Sangue"] = {
1245001,
1245053,
1253221,
},
["Gorja dos Condenados"] = {
200152,
},
["Moeda da Primeira Arcanista"] = {
200170,
},
["Devorar os Fracos"] = {
214224,
},
["Thas'dorah"] = {
200279,
},
["Pedra de Vida da Legião"] = {
200452,
},
["Estripar Lebre"] = {
200454,
},
["Melhorador Sônico de Ambiente"] = {
200466,
210563,
},
["Talhar Caça"] = {
200554,
},
["Libertação de Tyr"] = {
200652,
214855,
},
["Soterramento"] = {
214396,
},
["Comenda dos Vingadores de Hyjal"] = {
200706,
},
["Comenda do Clã Presa do Dragão"] = {
200708,
},
["Comenda dos Guardiões de Hyjal"] = {
200709,
},
["Comenda de Ramkahen"] = {
200711,
},
["Comenda da Harmonia Telúrica"] = {
200712,
},
["Comenda de Therazane"] = {
200713,
},
["Comenda do Clã Martelo Feroz"] = {
200714,
},
["Cata Timewalking Marker"] = {
200812,
},
["Fogo Lunar Duplo"] = {
200818,
},
["Fúria dos Valarjares"] = {
200845,
},
["Fúria do Adormecido"] = {
214844,
},
["Sobrecarga de Escudo"] = {
200858,
},
["Loucura de Sangue"] = {
273420,
},
["Pedra de Morte"] = {
324346,
324365,
},
["Badulaque Rebrilhante do Gurboggle"] = {
201072,
},
["Cronihilante Infinito"] = {
201098,
},
["Seguidor: Ritssyn Esgardechama"] = {
201163,
},
["Seguidora: Guadalupe Crepistala"] = {
201166,
},
["Simulador de Asa da Morte"] = {
201179,
},
["Carta Lacrada"] = {
201253,
},
["Coisa fina"] = {
201314,
},
["Ponta da Espada de Brutarg"] = {
201348,
},
["Banquete Farto"] = {
201351,
201515,
201542,
201562,
},
["Banquete Opulento de Suramar"] = {
201352,
201516,
201543,
201563,
},
["Plantando Semente"] = {
201353,
},
["Julgamento Divino"] = {
201371,
},
["Matador de Demônio"] = {
201404,
201407,
},
["Visão do Caos"] = {
201409,
},
["Canela ao Sal e Pimenta"] = {
201413,
201524,
201544,
},
["Baluarte da Pureza"] = {
201414,
},
["Demônios Interiores"] = {
337548,
},
["Pinalimo Fritadão"] = {
201496,
201525,
201545,
},
["Trovarraia em Conserva"] = {
201497,
201526,
201546,
},
["Refri de Faronaar"] = {
201498,
201527,
201547,
},
["Costela Assada no Tempero"] = {
201499,
201528,
201548,
},
["Costelas de Meridiano"] = {
201500,
201529,
201549,
},
["Filé com Peixe de Suramar"] = {
201501,
201530,
201550,
},
["Barracuda Mrglgagh"] = {
201502,
201531,
201551,
},
["Trovarraia ao Perfume de Carpa"] = {
201503,
201532,
201552,
},
["Salmão à Drogbar"] = {
201504,
201533,
201553,
},
["O Magíster Faminto"] = {
201505,
201534,
201554,
},
["Salada Azshari"] = {
201506,
201535,
201555,
},
["Travessa de Iguarias dos Filhos da Noite"] = {
201507,
201536,
201556,
},
["Prato de Peixes Empanados em Sementes"] = {
201508,
201537,
201557,
},
["Peixelesk Especial"] = {
201511,
201538,
201558,
},
["Tiras de Cavala Seca"] = {
201512,
201539,
201559,
},
["Tartare de Urso"] = {
201513,
201540,
201560,
},
["Aplicando Unguento de Folhavento."] = {
201583,
},
["Bacon"] = {
201676,
},
["Bacon Crocante"] = {
201683,
201684,
201685,
},
["Missões de Reaprender Mineração"] = {
201696,
},
["Arqueólogo da Legião"] = {
201709,
},
["Chaves da Academia"] = {
201712,
},
["Equipamento de Explorador Submarino"] = {
201721,
},
["Boia de Rebocador"] = {
201741,
231338,
},
["Lâmina do Império Negro"] = {
201780,
},
["Cogumelo Tampinha"] = {
201798,
},
["Cogumelo Chapelão"] = {
201799,
},
["Pedramelo"] = {
201800,
},
["Cogumelo Vermetalo"] = {
201801,
},
["Fungo Flutuante"] = {
201803,
},
["Unha do Dedão de Skrog"] = {
201804,
},
["Visgo de Murloc Aromático"] = {
201805,
},
["Concha Perolada"] = {
201806,
},
["Broche de Peixe-Rainha Enferrujado"] = {
201807,
},
["Espinha Podre"] = {
201808,
},
["O Miado do Gato"] = {
201809,
},
["Minhoca do Pesadelo"] = {
201810,
},
["Folhacardo Afogado"] = {
201811,
},
["Lesma Marinha Fedida"] = {
201812,
},
["Isca de Salmão"] = {
201813,
},
["Ovo de Murloc Inchado"] = {
201814,
},
["Minhoca Congelada"] = {
201815,
},
["Anzol de Chifre de Alce"] = {
201816,
},
["Manjubinha Escamaprata"] = {
201817,
},
["Anel Vraikal Antigo"] = {
201818,
},
["Escama de Draco Mole"] = {
201819,
},
["Isca Encantada"] = {
201820,
240800,
},
["Estapear Murloc Adormecido"] = {
201821,
},
["Detrito Demoníaco"] = {
201822,
},
["Isca de Peixe-Machado"] = {
201823,
},
["Tubarão Furioso e Atordoado"] = {
201824,
},
["Gordura de Baleia em Decomposição"] = {
201825,
},
["Jogar de Volta"] = {
201826,
221474,
228539,
240138,
241501,
241504,
241515,
241516,
241517,
},
["Inseticida"] = {
201854,
},
["Chamado das Profundezas"] = {
290183,
},
["Tensão Superficial"] = {
1303626,
},
["Monte de Carne Fresca"] = {
201958,
},
["Protótipo de Craniarma do Flintlocke"] = {
201963,
},
["Reativação"] = {
201976,
},
["Rasgo Vil"] = {
202610,
},
["Pesca Voraz"] = {
202131,
},
["Metamorfose Assustadora"] = {
202135,
},
["Fervor da Batalha"] = {
1243871,
},
["Chama Estelar"] = {
212463,
},
["Coice Potente do Boi"] = {
361618,
397248,
397249,
397250,
},
["Comer Pipoca"] = {
202432,
},
["Recuperando Sheilun, Cajado das Brumas"] = {
202435,
},
["Baile de Máscaras"] = {
202477,
},
["Sinalizador de Telemancia"] = {
202489,
230914,
298713,
},
["Summon Nomi"] = {
202510,
},
["Mapa do Tesouro"] = {
202554,
277457,
277460,
277506,
277513,
286788,
286792,
286793,
286794,
286795,
286796,
286797,
286798,
286830,
291150,
},
["Jaula do Carcereiro"] = {
357363,
},
["Beijo do Vampiro"] = {
215206,
},
["Maldição dos Alfanjes do Terror"] = {
214862,
},
["Prototype Pump-Action Bandage Gun - Cover"] = {
202686,
},
["Fortitude Amaldiçoada"] = {
202745,
},
["Praga da Banshee"] = {
202762,
357595,
359180,
},
["Fedentino Fedorento"] = {
202811,
},
["Rede de Cadáver Aveludada"] = {
202838,
},
["Sopro de Stellagosa"] = {
202840,
},
["Impulso do Draco Etéreo"] = {
202847,
},
["Protótipo de Arma de Pé"] = {
202851,
},
["Evocar Irastilha"] = {
202868,
},
["Surto de Meridiano"] = {
202874,
},
["Baluarte do Rompe-procelas"] = {
202889,
},
["Benção de Uriah"] = {
202898,
},
["Orientação de Navarrogg"] = {
202904,
},
["Purificação Crina Corrente"] = {
202909,
},
["Terra Infestada"] = {
221803,
},
["Destruir Fragmentos"] = {
203051,
},
["Podridão"] = {
1245051,
1245055,
1253222,
},
["Summon Wyrmtongue Collector"] = {
203101,
},
["Jogar Ampola"] = {
203104,
},
["Fúria da Águia"] = {
214848,
},
["Drogue Forte"] = {
203441,
},
["Leite de Mamute"] = {
203443,
},
["Criar Disfarce"] = {
203449,
},
["Drogue Azul"] = {
203451,
},
["Evocar Parceiro de Bebedeira"] = {
203472,
},
["Chave Coletada"] = {
203475,
},
["Drogue Zero"] = {
203491,
},
["Jarra de Drogue"] = {
203501,
},
["Fúria de Neltharion"] = {
214872,
},
["Balangandã de Gelo Preto"] = {
203533,
},
["Coração do Enxame"] = {
364152,
},
["Greater Invisibility"] = {
203613,
},
["Energia Caótica"] = {
214829,
},
["Anel-sinete de Elemêntio Eterno Nobre"] = {
203657,
},
["Homem-foguete"] = {
203711,
},
["Dissipar Ilusões"] = {
230392,
},
["Galhardete Honorável"] = {
203808,
},
["Sonolência"] = {
427044,
},
["Coelho do Chapéu"] = {
239560,
},
["Anel de Diamante Preto Eterno"] = {
203820,
},
["Galhardete de Prestígio"] = {
203843,
},
["Galhardete da Elite"] = {
203844,
},
["Galhardete Estimado"] = {
203845,
},
["Protótipo F"] = {
383668,
},
["Operador de Penalidade de Garranha"] = {
203919,
},
["Martelo Abençoado"] = {
362914,
397661,
397663,
397665,
},
["Sobrevento"] = {
214812,
},
["Winstonzinho"] = {
204148,
},
["Lobo de Guerra Prestigioso"] = {
204166,
},
["Summon Trap Rune"] = {
204192,
},
["Seguidor: Mog'dorg, o Rugoso"] = {
204547,
},
["Seguidor: O Grande Akazamzarak"] = {
204570,
},
["Fragmentos Estalantes"] = {
217611,
},
["Ulthalesh"] = {
204819,
},
["Combinar Páginas"] = {
204888,
},
["Combinar Capítulos"] = {
204890,
},
["Ventos da Perdição"] = {
214284,
335902,
},
["Destrancando o depósito Sashj'tar"] = {
204992,
},
["Torrente do Caos"] = {
214860,
},
["Descobrindo"] = {
205253,
216767,
},
["Remover Controle"] = {
205072,
},
["DW Weapon Equipped Passive"] = {
205075,
},
["2H Weapon Equipped Passive"] = {
205076,
},
["1H Weapon Equipped Passive"] = {
205077,
},
["Mão Pesada de Arcavon"] = {
205144,
},
["Matriz de Imprinting de Meca-vínculo"] = {
205154,
209646,
},
["Rastro de Cinzas"] = {
209122,
214083,
},
["Golpe do Senhor dos Ventos"] = {
214854,
},
["Escama do Guardião da Terra"] = {
208571,
},
["Summon Guardian - Luron"] = {
205381,
},
["Foice de Eluna"] = {
205387,
},
["Dádiva de Sheilun"] = {
214483,
},
["Armíferas da Bravura"] = {
205443,
},
["Missões de Reaprender Esfolamento"] = {
205500,
},
["Missões de Reaprender Herborismo"] = {
205501,
},
["Missões de Reaprender Alquimia"] = {
205502,
},
["Missões de Reaprender Ferraria"] = {
205503,
},
["Missões de Reaprender Encantamento"] = {
205504,
},
["Missões de Reaprender Engenharia"] = {
205505,
},
["Missões de Reaprender Escrivania"] = {
205507,
},
["Missões de Reaprender Joalheria"] = {
205508,
},
["Missões de Reaprender Couraria"] = {
205509,
},
["Missões de Reaprender Alfaiataria"] = {
205510,
},
["Curativo de Batalha"] = {
205522,
},
["Fúria de Odyn"] = {
214871,
},
["Garranha"] = {
208602,
},
["Braceletes do Tormento Gélido de Toravon"] = {
205658,
},
["Pirogênese de Alythessa"] = {
205678,
},
["Relicário das Almas"] = {
205702,
},
["Alma do Fogo"] = {
337547,
},
["Ritual Intermitente"] = {
205721,
},
["\"Sêo Puguim\""] = {
205751,
},
["Vínculo de Poder de Letendris"] = {
205753,
},
["Capuz do Desdém Eterno"] = {
205797,
},
["Barra Energética Ultradensa"] = {
205798,
},
["Coxotes de Osso de Ossorrange"] = {
205816,
},
["Bem Buffado"] = {
205929,
},
["Desarmando"] = {
278927,
},
["Chamado das Selvas"] = {
206332,
336742,
},
["Corrente de Thrayn"] = {
206338,
},
["Manopla da Fé de Tyr"] = {
206380,
},
["Jornada de Zann'esu"] = {
206397,
},
["Senhora da Guerra"] = {
206429,
214870,
},
["Frasco de Gás Anestésico"] = {
206494,
},
["Alma Obscurecida"] = {
222207,
},
["Arrancar Essência"] = {
278501,
},
["Nova"] = {
1272755,
},
["Saquear G'Hanir Corrompido"] = {
206859,
},
["Sapatos de Neve Muito Leves de Ullr"] = {
206889,
},
["Brinde de Petrícor"] = {
206902,
},
["TEST - Color Grading Aura"] = {
206926,
},
["Erupção do Caos"] = {
1310208,
},
["Conselho do Titã Sombrio"] = {
207271,
},
["Resistência Final de Belo'vir"] = {
207277,
},
["Rugido dos Sete Leões"] = {
207280,
},
["Pedra Mágica de Kel'danath"] = {
207862,
},
["Entalhador de Alma"] = {
214740,
},
["Obra Magna de Xavaric"] = {
207428,
},
["Passos de Aggramar"] = {
207438,
1221407,
},
["Sinete Rutilante"] = {
207523,
},
["Diadema do Fogo de Dragão de Darckli"] = {
207547,
},
["Transe de An'juna"] = {
207555,
},
["Guarda de Uther"] = {
207558,
},
["G'Hanir, a Árvore Mãe"] = {
207560,
},
["Expandir Conhecimento do Artefato"] = {
207586,
236302,
},
["Ilterendi, Joia da Coroa de Luaprata"] = {
207587,
},
["Imortalidade de Heathcliff"] = {
207599,
},
["Força de Fernando Marco"] = {
207614,
},
["Dádiva da Val'kyr Dourada"] = {
207628,
},
["Sussurro dos Nathrezim"] = {
207633,
},
["Cinidária, a Simbionte"] = {
207692,
},
["Flutuador de Lata de Minhocas"] = {
207695,
231291,
},
["Flutuador de Cabeça de Gato de Brinquedo"] = {
207696,
231319,
},
["Flutuador de Pato"] = {
207698,
231341,
},
["Flutuador de Murloc"] = {
207699,
231349,
},
["Boia Gigante"] = {
207700,
},
["Loucura de Mangaza"] = {
207701,
},
["Pedra-sangrenta"] = {
207757,
209984,
1218128,
},
["Aumentar Nível de Item"] = {
208142,
211996,
211997,
240855,
240857,
240858,
},
["O Toque Doloroso dos Gêmeos"] = {
207721,
},
["Chave de Kalyndras"] = {
207745,
},
["Coração de Pedra de Ayala"] = {
207767,
},
["Fúria de Fujieda"] = {
207775,
},
["Fúria de Ceann-Ar"] = {
207779,
},
["Ritual dos Ventos"] = {
207781,
},
["Frasco da Noite Solene"] = {
215224,
},
["Manoplas Escamarraio de Kakushan"] = {
207841,
},
["Intensidade Ardente"] = {
215813,
},
["Pedra de Lágrima de Eluna"] = {
207932,
},
["Edraith, Vínculos de Aglaya"] = {
207943,
},
["Controlando"] = {
251385,
263791,
272689,
},
["Golpe Negro de Látega"] = {
207952,
337111,
},
["Fragmento da Exodar"] = {
207970,
},
["Olho da Espiral Etérea"] = {
207994,
},
["Eclipse de Katsuo"] = {
208045,
},
["Segredo de Sephuz"] = {
208051,
234867,
},
["Braceleiras de Ataque de Rhonin"] = {
208080,
},
["Estratagema Perene"] = {
208091,
},
["Imagem de Kalec"] = {
208097,
},
["Toque Ardente de Koralon"] = {
208099,
},
["Garra da Lady Vashj"] = {
208146,
},
["Draugr, Cinturão do Rei Eterno"] = {
208161,
},
["Peso da Terra"] = {
208177,
},
["O apanhador de sonhos de esmeralda"] = {
208190,
},
["Essência da Infusão"] = {
208191,
},
["Energia Vil Manipulada"] = {
208199,
},
["Muda Nazjatar Intacta"] = {
208207,
},
["Atacantes de Ailuro"] = {
208209,
},
["Predição de Norgannon"] = {
236373,
1221409,
},
["Pegada de Skysec"] = {
208219,
},
["Sabedoria de Aman'Thul"] = {
208220,
},
["Determinação Dupla"] = {
208228,
},
["Essência de G'Hanir"] = {
214845,
},
["Promessa de Eluna, a Deusa da Lua"] = {
208283,
},
["A Bengala do Selvamorfo"] = {
208319,
},
["Encapsulamento Eterno de Elize"] = {
208342,
},
["Vontade de Valira"] = {
208402,
},
["Flecha"] = {
287997,
},
["Fúria de Liadrin Liberada"] = {
208408,
},
["Passo do Sátiro das Sombras"] = {
208436,
},
["Summon Boat"] = {
258829,
},
["Push Item - Hide of Dresaron"] = {
208677,
},
["Vestes de Bucha"] = {
208681,
},
["Medalhão do Gladiador"] = {
277179,
336126,
},
["A Trapaça do Senhor do Medo"] = {
208692,
},
["Acrimônia de Al'Akir"] = {
208699,
},
["Serviço do Sanguinávido"] = {
208706,
},
["Lição de Razúvio"] = {
208713,
},
["Ecos da Grande Cisão"] = {
208722,
336215,
},
["Núcleo Carregado de Emalon"] = {
208741,
},
["Redenção de Nobambo"] = {
208763,
},
["Reequilibradores Elementais"] = {
208776,
},
["Vontade Renovada de Koltirus"] = {
208782,
},
["Uvanimor, o Feio"] = {
208786,
},
["Máscara de Festa Encantada"] = {
208824,
},
["Insanidade de Streten"] = {
208821,
},
["Estabilizadores Biônicos de Mo'arg"] = {
208826,
},
["Fúria dos Meio-gigantes"] = {
208827,
},
["Cerveja Imperial de Gai Plin"] = {
208837,
},
["Ler"] = {
278436,
},
["Cenedril, Refletor do Ódio"] = {
208842,
},
["Malevolência Sin'dorei"] = {
208868,
},
["Observação Fundamental"] = {
208878,
},
["Dádiva de Veri'thas"] = {
208881,
},
["Curar Petrificação"] = {
208883,
},
["Máscara Vodu do Caçador Sombrio"] = {
208884,
},
["Criar Pó da Traição"] = {
208889,
},
["Negação dos Meio-gigantes"] = {
208892,
},
["Pisantes do Andatarde"] = {
208895,
},
["Algemas do Dessangramento de Mannoroth"] = {
208908,
},
["Visão da Sentinela"] = {
208912,
},
["Raízes de Shaladrassil"] = {
233665,
},
["Sacrifício de Loramus Talípedes"] = {
209002,
},
["Insígnia dos Corvoforte"] = {
209041,
},
["Consumição de Thal'kiel"] = {
209046,
},
["Tempo Acelerado"] = {
361428,
415089,
},
["Olho de Tyr"] = {
209202,
214856,
},
["Grilhões de Bryndaor"] = {
209228,
},
["Tampa de Chifre de Beber"] = {
209256,
},
["Kilt Místico do Mestre Rúnico"] = {
209280,
},
["Cordão da Infinidade"] = {
209311,
281263,
},
["Purchase the Book Credit"] = {
209321,
},
["Ilusões de Grandeza"] = {
209354,
},
["Intuição de Oneth"] = {
209405,
},
["Medicamento Crina Corrente"] = {
209418,
},
["Algemas Encharcadas do Peleverde"] = {
209420,
},
["Braceletes Renomados do Rei Sol"] = {
209450,
},
["Espeto Medonho"] = {
209496,
},
["Espeto de Ferro Rebrilhante"] = {
209497,
},
["Espeto Consagrado"] = {
209498,
},
["Espeto de Chamas"] = {
209499,
},
["\"A Vilíquia\""] = {
209501,
},
["Choquinador"] = {
209502,
},
["Fibrila de Alma"] = {
209507,
},
["Fibrila Imaculada"] = {
209509,
},
["Marca Aqual"] = {
209510,
},
["Marca Straszan"] = {
209511,
},
["Estribos de Demonaço"] = {
209563,
209564,
},
["Aro de Opala da Rainha"] = {
209603,
209606,
209609,
},
["Pingente de Opala da Rainha"] = {
209604,
209607,
209610,
},
["Elo Rubiscuro"] = {
209605,
209608,
209611,
},
["Boia de Pedra de Meridiano"] = {
209645,
},
["Voragem Cortante"] = {
214980,
},
["Sharas'dal, o Cetro dos Mares"] = {
209684,
},
["Presas do Devorador"] = {
209816,
},
["Chave da Porta da Cela"] = {
210097,
},
["Guarda Fiel"] = {
210132,
},
["Apagar Glifo"] = {
210212,
},
["Últimos Ritos"] = {
304129,
},
["Misturar Corante"] = {
210267,
},
["Pó Travajunta"] = {
210276,
},
["Glifo da Fera Camaleônica"] = {
225532,
},
["A Fera Camaleônica"] = {
210334,
},
["Florescer Outonal"] = {
210343,
},
["Siga-me, Doce Criaturinha"] = {
210390,
},
["Elixir do Sonho de Ysera"] = {
210427,
},
["Holy Paladin Temp Libram Passive"] = {
210510,
},
["Energizar Guardião"] = {
210523,
},
["Chamarés do Pretoriano"] = {
210604,
},
["Concentrador de Jonat, o Ancião"] = {
210606,
},
["Canções de Guerra"] = {
210608,
210653,
},
["Canções de Paz"] = {
210626,
210654,
},
["Canções da Legião"] = {
210628,
210656,
},
["Determinação Resoluta de Muze"] = {
210632,
},
["Falcoruja do Norte"] = {
210665,
},
["Ekospectro, Criador de Mundos"] = {
210667,
},
["Filhote de Coruja Guardiã"] = {
210669,
},
["Olho Extinto"] = {
210671,
},
["Olho Odioso"] = {
210672,
},
["Olho da Inquisição"] = {
210673,
},
["Dragonetinho Onírico"] = {
210674,
},
["Dragonetinho Apavorante"] = {
210675,
},
["Geleia do Cano de Esgoto"] = {
210677,
},
["Porquinho Escarpacosta"] = {
210678,
},
["Porquinho Marrom"] = {
210679,
},
["Porquinho Preto"] = {
210680,
},
["Porquinho Taumatúrgico"] = {
210681,
},
["Alarmobô"] = {
210682,
},
["Imitação de Blingtron"] = {
210683,
},
["Cria Vermelha"] = {
210690,
},
["Cria do Meridiano"] = {
210691,
},
["Filhote de Chifrancião"] = {
210694,
},
["Val'kyr Filha do Sol"] = {
210695,
},
["Serpim Tonquinho"] = {
210697,
},
["Bezerro Celestial"] = {
210698,
},
["Filhote de Morcevil"] = {
210699,
},
["Corginho"] = {
210701,
},
["Frenesi de Ashamane"] = {
214843,
},
["Ritual da Desvinculação"] = {
214953,
},
["Marca de Aluneth"] = {
214849,
},
["T'uure"] = {
210733,
},
["Invólucro do Pesadelo"] = {
210766,
},
["Profanação de Razelikh"] = {
210840,
337544,
},
["Clâmides de Áquerus"] = {
210852,
},
["Proteção da Serpente de Vol'jin"] = {
210858,
},
["Brafoneiras do Mestre de Runas"] = {
210867,
},
["Kirel Narak"] = {
210970,
},
["Espaldares de Pedra Obsidiana"] = {
210992,
},
["Máscara de Imagem Espelhada"] = {
211006,
},
["Pó de Fada"] = {
323695,
},
["50 de Mana Ancestral"] = {
211161,
222929,
},
["Taça de Vinho Arcano"] = {
211171,
},
["Retribuição do Arcebispo Benedictus"] = {
211317,
},
["Al'maiesh, o Cordão da Esperança"] = {
211435,
},
["Solidão"] = {
221837,
},
["Olhar da Justiça"] = {
211557,
},
["Fogos de Artifício Encantados"] = {
211613,
},
["Recuperando a Caveira dos Man'ari"] = {
211766,
},
["Lâminas do Caos"] = {
214796,
},
["Misturando Tinta"] = {
211808,
},
["Glifo do Salvador Fulgurante"] = {
225560,
},
["Salvador Fulgurante"] = {
211830,
},
["Punho de Prata"] = {
211838,
},
["Glifo do Olho do Inquisidor"] = {
225554,
},
["Olho do Inquisidor"] = {
211900,
},
["Olho do Demônio"] = {
211911,
},
["Aluneth"] = {
211954,
},
["Kit do Cervejeiro"] = {
211972,
},
["Trovão Titânico"] = {
212009,
},
["Golpe Temporal"] = {
419290,
},
["Uníssono"] = {
212123,
},
["A Marcha da Legião"] = {
212132,
},
["Odr, Xale do Ymirjar"] = {
212172,
337163,
},
["Selo da Necrofantasia"] = {
212216,
},
["Qa'pla, Ordem de Guerra de Eredun"] = {
212278,
336830,
},
["Garra do Predador-alfa"] = {
212329,
},
["Glifo do Tridente"] = {
225543,
},
["Tridente"] = {
212343,
},
["Glifo do Gancho"] = {
225541,
},
["Cerveja do Hiro"] = {
212400,
},
["Glifo de Aracnofobia"] = {
225535,
},
["Aracnofobia"] = {
212408,
},
["Glifo das Nêmeses de Rosarães"] = {
225536,
},
["Nêmese de Rosarães"] = {
212411,
},
["Glifo do Sinalizador Anti-Grav Goblínico"] = {
225539,
},
["Sinalizador Anti-Grav Goblínico"] = {
212452,
},
["Criar Runa Vil Empírea"] = {
212510,
},
["Glifo de Gelo Rachado"] = {
225522,
},
["Gelo Rachado"] = {
212525,
},
["Gelo Seco"] = {
212527,
},
["Botinas Travessas de Thraxi"] = {
212539,
},
["Botinas de Caça do Rosarães"] = {
212574,
},
["Raptor Espectral"] = {
212633,
},
["Cascalhos"] = {
212634,
},
["Glifo de Cascalhos"] = {
225552,
},
["Glifo de Tremeluz"] = {
225551,
},
["Tremeluz"] = {
212637,
},
["Rainha"] = {
212643,
},
["Inteligência de Dalaran"] = {
212660,
292849,
},
["Zoom"] = {
212749,
},
["Slay Courier"] = {
212750,
},
["Offer Wine"] = {
212781,
},
["Clonar Granada"] = {
212849,
},
["Pedra de Batalha dos Bichos Imaculada"] = {
212856,
},
["Pedra de Batalha Elemental Imaculada"] = {
212857,
370241,
},
["Pedra de Batalha Mágica Imaculada"] = {
212858,
},
["Pedra de Batalha Draconiana Imaculada"] = {
212859,
},
["Pedra de Batalha Voadora Imaculada"] = {
212860,
},
["Pedra de Batalha Mecânica Imaculada"] = {
212861,
},
["Pedra de Batalha Feral Imaculada"] = {
212862,
},
["Pedra de Batalha Aquática Imaculada"] = {
212863,
},
["Pedra de Batalha Morta-viva Imaculada"] = {
212864,
},
["Pedra de Batalha Humanoide Imaculada"] = {
212866,
},
["Mutiladores Vermelhos Flamejantes"] = {
212875,
},
["Cinticampo"] = {
212908,
},
["Força de Sal'salabim"] = {
212935,
},
["Mark for Assassination"] = {
212952,
},
["Lamento de Lanathel"] = {
212974,
},
["Recuperando as Presas de Ashamane"] = {
212994,
},
["Grilhões de Varo'then"] = {
213014,
},
["Baú de Roupas: Cidadãos de Dalaran"] = {
213031,
213035,
},
["Baú de Roupas: Núcleo Derretido"] = {
213032,
213037,
},
["Baú de Roupas: Casa de Ópera de Karazhan"] = {
213033,
213036,
},
["Toque Proibido do Mestre Oculto"] = {
213112,
},
["Viúva Dentessangue"] = {
213115,
},
["Vergonha"] = {
234109,
},
["Infernal Brasavil"] = {
213134,
},
["Helbrine, Corda do Espoliador da Bruma"] = {
213154,
},
["Sanguinolhos Predatório"] = {
213158,
},
["Caçador Pena Nevada"] = {
213163,
},
["Bicaustero Brilhante"] = {
213164,
},
["Garraguda Viridiana"] = {
213165,
},
["Devorador Açorado"] = {
213209,
},
["Recruta da Sociedade Empírea"] = {
213226,
},
["Pedra de Fenda Instável"] = {
213258,
},
["Cortando"] = {
258657,
},
["Cama para Mascote"] = {
213337,
},
["Grande Chifrancião do Norte"] = {
213339,
},
["Infernal Flamífero"] = {
213349,
},
["Infernal de Fragmento Gélido"] = {
213350,
},
["Justiça Absoluta de Akainu"] = {
213359,
},
["Intoxicação Alimentar"] = {
213416,
217846,
},
["Arremessar Glândula de Teia"] = {
213481,
},
["Criar Gazuas"] = {
213485,
},
["Pedra de Batalha Imaculada"] = {
213521,
},
["Blecaute"] = {
219694,
},
["Cerveja Ligeira"] = {
213664,
224551,
},
["Golpe Cuidadoso"] = {
213712,
},
["Criar Jaganata Azul"] = {
213792,
},
["Criar Jaganata Petróleo"] = {
213799,
},
["Criar Jaganata Verde"] = {
213800,
},
["Criar Jaganata Cinza"] = {
213802,
},
["Summon Blue Juggernaut"] = {
213810,
},
["Summon Green Juggernaut"] = {
213812,
},
["Summon Teal Juggernaut"] = {
213813,
},
["Summon Grey Juggernaut"] = {
213814,
},
["Learning"] = {
213820,
},
["Determinação Obstinada"] = {
318378,
},
["Arnês de Cão-magma Vil"] = {
213916,
},
["Oferenda Sangrenta"] = {
213918,
},
["Desbloquear Portal"] = {
214008,
214009,
214010,
214011,
214012,
214013,
},
["Comando Demoníaco"] = {
214038,
},
["Bomba Antipragas"] = {
214066,
},
["Mensagem Codificada"] = {
214079,
218892,
},
["Pacto de Sangue do Enganador"] = {
214131,
},
["Antitoxina Etérea"] = {
214140,
},
["Bomba do Vórtice"] = {
224158,
},
["Jornada Espiritual"] = {
214147,
},
["Maldição Final de Kazaak"] = {
214225,
},
["Tormentas da Tempestade"] = {
214260,
},
["Signo de Evocação Superior do Walfrido"] = {
214345,
337020,
},
["Essência do Pesadelo"] = {
214349,
},
["Corpo Cristalino"] = {
214366,
},
["Poder de Magtheridon"] = {
214403,
},
["Chamas Sufocantes"] = {
214449,
},
["Cristal do Meridiano Radiante"] = {
214482,
},
["Cordão de Maiev, Sacerdotisa da Lua"] = {
214484,
},
["Grilhões de Treinamento da Família Zodyck"] = {
214569,
},
["Skjoldr, Santuário de Ivagont"] = {
214576,
},
["Punhos de Xalan, o Temido"] = {
214620,
},
["Fortitude do Senhora da Guerra"] = {
214622,
},
["Inspiração de Dejahna"] = {
214633,
281456,
},
["Seta de Ébano"] = {
214851,
},
["Bandagem Abençoada"] = {
214689,
259483,
},
["Abraço de Firix"] = {
234689,
},
["Ébano Gélido"] = {
214775,
},
["Limpa-fundos Abissais d'Água Salgada"] = {
214791,
},
["Cintilapônei GG"] = {
214814,
},
["Barril Flamejante"] = {
214852,
},
["Dummy Tooltip and General Passive"] = {
214859,
214863,
214866,
214867,
},
["Envolto em gelo"] = {
214962,
},
["Bolha Gasosa"] = {
214971,
},
["Restos Mágicos"] = {
215043,
},
["As Paredes Caíram"] = {
215057,
},
["Comando de Tak'theritrix"] = {
215068,
},
["Condutor do Destino"] = {
215090,
},
["Vértebras de Naj'entus"] = {
215096,
},
["Lançar Zagaia"] = {
373924,
},
["Os Regicidas"] = {
215112,
},
["Gosma em Solidificação"] = {
215120,
},
["Regurgitação Fétida"] = {
215127,
},
["Estabilizando"] = {
247414,
435393,
},
["Olhos Caídos de Raddon"] = {
215149,
},
["Hipogrifo Esquecido"] = {
215159,
},
["Vigor do Deus do Trovão"] = {
215176,
},
["Gema Estranha"] = {
215193,
},
["Fiar Gradual"] = {
215196,
},
["Colhendo Água Arcana"] = {
215207,
},
["Último Suspiro de Anund"] = {
215209,
},
["Mortalha dos Naglfar"] = {
215247,
},
["Sedução da Mãe Shahraz"] = {
236523,
},
["Ecos Frágeis"] = {
215266,
},
["Aplicando"] = {
298668,
},
["Caixote Inconspícuo"] = {
215329,
},
["Sombra Desmoronante"] = {
215467,
},
["Indumentária: Armadura de Placas do Gladiador Brutal"] = {
215490,
},
["Armamentos do Desafiante de Draenor"] = {
215536,
},
["Mestre Artífice Tumulasa"] = {
215545,
},
["Rataranhão"] = {
215558,
},
["Coruja Pigmeia"] = {
215560,
},
["Cria Amplificador Arcano"] = {
215740,
},
["Cria de Serpentrix"] = {
215745,
},
["Organizador de Partículas"] = {
215751,
},
["Pedrex"] = {
215757,
},
["Flamescama"] = {
215767,
},
["Marés Altas"] = {
242458,
},
["Máter dos Diabretes - Construir Diabrete Aleatório"] = {
215892,
},
["Energia Volátil"] = {
230236,
},
["Pedra de Vida de Iralma"] = {
215909,
},
["Varinha de Hadggar v2"] = {
215910,
},
["Botas da Eficiência"] = {
215915,
},
["Roupa Emergencial de Pirata"] = {
215916,
},
["Livro de Insultos Levemente Amassado"] = {
215935,
},
["Sugar Alma"] = {
215936,
},
["Caminho do Valarjar"] = {
215956,
},
["Curiosidade de Xavier"] = {
215957,
},
["Item Aura"] = {
216042,
},
["Indumentária: Malha Encadeada da Cruzada Escarlate"] = {
216045,
},
["Indumentária: Escama da Cruzada Escarlate"] = {
216046,
},
["Perseverança do Mártir do Ébano"] = {
216059,
},
["Esquilo-Bomba Mecânico"] = {
216085,
},
["Pedra da Alma dos Filhos da Noite"] = {
233621,
},
["O Punho de Prata"] = {
216318,
},
["Ensopado de Batata"] = {
216333,
},
["Costelas"] = {
216347,
},
["Bombardeio Arcano"] = {
332892,
},
["\"Terceiro-Vento\""] = {
216431,
},
["Poção de Água Salgada"] = {
216468,
},
["Gambito da Chama Negra"] = {
216506,
},
["Óculos da Visão Cervejárica XL"] = {
216526,
},
["Indumentária: Conjunto de Placas do Gladiador Pugnaz"] = {
216541,
216542,
},
["Indumentária: Conjunto de Medoplacas do Gladiador Pugnaz"] = {
216543,
216544,
},
["Indumentária: Conjunto em Escamas do Gladiador Pugnaz"] = {
216545,
216546,
},
["Indumentária: Armadura de Cota Anilhada do Gladiador Pugnaz"] = {
216547,
216548,
},
["Indumentária: Armadura Encadeada do Gladiador Pugnaz"] = {
216549,
216550,
},
["Indumentária: Armadura de Couro de Dragão do Gladiador Pugnaz"] = {
216551,
216552,
},
["Indumentária: Armadura de Pele de Ferro do Gladiador Pugnaz"] = {
216553,
216554,
},
["Indumentária: Armadura de Couro do Gladiador Pugnaz"] = {
216555,
216556,
},
["Indumentária: Armadura de Seda do Gladiador Pugnaz"] = {
216557,
216558,
},
["Indumentária: Armadura de Cetim do Gladiador Pugnaz"] = {
216559,
216560,
},
["Indumentária: Armadura de Tramavil do Gladiador Pugnaz"] = {
216561,
216562,
},
["Indumentária: Armadura Encadeada do Combatente Primevo"] = {
216565,
216566,
},
["Indumentária: Armadura de Couro de Dragão do Combatente Primevo"] = {
216567,
216568,
},
["Indumentária: Conjunto de Medoplacas do Combatente Primevo"] = {
216569,
216570,
},
["Indumentária: Armadura de Tramavil do Combatente Primevo"] = {
216571,
216572,
},
["Indumentária: Armadura de Pele de Ferro do Combatente Primevo"] = {
216573,
216574,
},
["Indumentária: Armadura de Couro do Combatente Primevo"] = {
216575,
216576,
},
["Indumentária: Conjunto de Placas do Combatente Primevo"] = {
216577,
216578,
},
["Indumentária: Armadura de Cota Anilhada do Combatente Primevo"] = {
216579,
216580,
},
["Indumentária: Armadura de Cetim do Combatente Primevo"] = {
216581,
216582,
},
["Indumentária: Conjunto em Escamas do Combatente Primevo"] = {
216583,
216584,
},
["Indumentária: Armadura de Seda do Combatente Primevo"] = {
216585,
216586,
},
["Indumentária: Armadura Encadeada do Gladiador Primevo"] = {
216587,
216588,
},
["Indumentária: Armadura de Couro de Dragão do Gladiador Primevo"] = {
216589,
216590,
},
["Indumentária: Conjunto de Medoplacas do Gladiador Primevo"] = {
216591,
216592,
},
["Indumentária: Armadura de Tramavil do Gladiador Primevo"] = {
216593,
216594,
},
["Indumentária: Armadura de Pele de Ferro do Gladiador Primevo"] = {
216595,
216596,
},
["Indumentária: Armadura de Couro do Gladiador Primevo"] = {
216597,
216598,
},
["Indumentária: Conjunto de Placas do Gladiador Primevo"] = {
216599,
216600,
},
["Indumentária: Armadura de Cota Anilhada do Gladiador Primevo"] = {
216601,
216602,
},
["Indumentária: Armadura de Cetim do Gladiador Primevo"] = {
216603,
216604,
},
["Indumentária: Conjunto em Escamas do Gladiador Primevo"] = {
216605,
216606,
},
["Indumentária: Armadura de Seda do Gladiador Primevo"] = {
216607,
216608,
},
["Indumentária: Armadura Encadeada do Combatente Pugnaz"] = {
216610,
216611,
},
["Indumentária: Armadura de Couro de Dragão do Combatente Pugnaz"] = {
216612,
216613,
},
["Indumentária: Conjunto de Medoplacas do Combatente Pugnaz"] = {
216614,
216615,
},
["Indumentária: Armadura de Tramavil do Combatente Pugnaz"] = {
216616,
216617,
},
["Indumentária: Armadura de Pele de Ferro do Combatente Pugnaz"] = {
216618,
216619,
},
["Indumentária: Armadura de Couro do Combatente Pugnaz"] = {
216620,
216621,
},
["Indumentária: Conjunto de Placas do Combatente Pugnaz"] = {
216622,
216623,
},
["Indumentária: Armadura de Cota Anilhada do Combatente Pugnaz"] = {
216624,
216625,
},
["Indumentária: Armadura de Cetim do Combatente Pugnaz"] = {
216626,
216627,
},
["Indumentária: Conjunto em Escamas do Combatente Pugnaz"] = {
216628,
216629,
},
["Indumentária: Armadura de Seda do Combatente Pugnaz"] = {
216630,
216631,
},
["Armadura Encadeada do Combatente Indomado"] = {
216632,
216633,
},
["Indumentária: Armadura de Couro de Dragão do Combatente Indomado"] = {
216634,
216635,
},
["Indumentária: Conjunto de Medoplacas do Combatente Indomado"] = {
216636,
216637,
},
["Indumentária: Armadura de Tramavil do Combatente Indomado"] = {
216638,
216639,
},
["Indumentária: Armadura de Pele de Ferro do Combatente Indomado"] = {
216640,
216641,
},
["Indumentária: Armadura de Couro do Combatente Indomado"] = {
216642,
216643,
},
["Indumentária: Conjunto de Placas do Combatente Indomado"] = {
216644,
216645,
},
["Indumentária: Armadura de Cota Anilhada do Combatente Indomado"] = {
216646,
216647,
},
["Indumentária: Armadura de Cetim do Combatente Indomado"] = {
216648,
216649,
},
["Indumentária: Conjunto em Escamas do Combatente Indomado"] = {
216650,
216651,
},
["Indumentária: Armadura de Seda do Combatente Indomado"] = {
216652,
216653,
},
["Indumentária: Armadura Encadeada do Gladiador Indomado"] = {
216654,
216655,
},
["Indumentária: Armadura de Couro de Dragão do Gladiador Indomado"] = {
216656,
216657,
},
["Indumentária: Conjunto de Medoplacas do Gladiador Indomado"] = {
216658,
216659,
},
["Indumentária: Armadura de Tramavil do Gladiador Indomado"] = {
216660,
216661,
},
["Indumentária: Armadura de Pele de Ferro do Gladiador Indomado"] = {
216662,
216663,
},
["Indumentária: Armadura de Couro do Gladiador Indomado"] = {
216664,
216665,
},
["Indumentária: Conjunto de Placas do Gladiador Indomado"] = {
216666,
216667,
},
["Indumentária: Armadura de Cota Anilhada do Gladiador Indomado"] = {
216668,
216669,
},
["Indumentária: Armadura de Cetim do Gladiador Indomado"] = {
216670,
216671,
},
["Indumentária: Conjunto em Escamas do Gladiador Indomado"] = {
216672,
216673,
},
["Indumentária: Armadura de Seda do Gladiador Indomado"] = {
216674,
216675,
},
["Arsenal: Armas do Combatente Primevo"] = {
216729,
216730,
},
["Arsenal: Armas do Combatente Pugnaz"] = {
216731,
216732,
},
["Arsenal: Armas do Combatente Indomado"] = {
216733,
216734,
},
["Arsenal: Armas do Gladiador Primevo"] = {
216735,
216736,
},
["Arsenal: Armas do Gladiador Indomado"] = {
216738,
216739,
},
["Arsenal: Armas do Gladiador Pugnaz"] = {
216740,
216741,
},
["Poção do Desafio"] = {
216802,
},
["Poção da Invisibilidade Trivial"] = {
216805,
},
["Poção dos Sentidos Aguçados"] = {
216810,
},
["Arroba de Maçãs"] = {
216827,
},
["Sedativo Temporário"] = {
216867,
},
["Frasco de Mana de Kel'danath"] = {
216918,
},
["Somente Interno - Criar Tropas de Bruxo"] = {
216989,
},
["Tomo das Ilusões - Azeroth"] = {
217151,
},
["Surfe Lunar"] = {
217153,
281521,
},
["Desembaraçar"] = {
217165,
},
["Tomo das Ilusões - Terralém"] = {
217171,
},
["Tomo das Ilusões - Nortúndria"] = {
217172,
},
["Tomo das Ilusões - Cataclismo"] = {
217173,
},
["Tomo das Ilusões - Lordes Elementais"] = {
217174,
},
["Tomo das Ilusões - Pandária"] = {
217175,
},
["Tomo das Ilusões - Segredos dos Shado-Pan"] = {
217177,
},
["Tomo das Ilusões - Draenor"] = {
217180,
},
["Filhote de Arraia"] = {
217218,
},
["Ilusão: Fogo Solar"] = {
217257,
},
["Ilusão: Congelar Alma"] = {
217258,
},
["Ilusão: Proteção de Lâmina"] = {
217261,
},
["Ilusão: Colosso"] = {
217265,
},
["Ilusão: Marca da Lua Negra"] = {
217267,
},
["Ilusão: Marca da Mão Despedaçada"] = {
217269,
},
["Ilusão: Marca dos Olhos Sangrentos"] = {
217270,
},
["Ilusão: Marca da Rocha Negra"] = {
217271,
},
["Ilusão: Pesadelo"] = {
217435,
},
["Ilusão: Cronos"] = {
217440,
},
["Ilusão: Gelo da Morte"] = {
217453,
},
["Espíritos Espirituais"] = {
217461,
},
["Olhar de Collidus, o Observador Dimensional"] = {
217473,
},
["Saison Tempestuosa"] = {
217481,
},
["Bock Gordok"] = {
217489,
},
["Fragmento da Prisão do Traidor"] = {
217496,
},
["Cerveja Vermelha como Sangue de Mannoroth"] = {
217504,
},
["Pilares do Portal Negro"] = {
217519,
337065,
},
["Chapéu Místico de Calouro"] = {
217597,
},
["Triturar Cristal"] = {
217613,
},
["Faixa Invernal de Ovídio"] = {
217634,
},
["Tomo das Ilusões: Segredos dos Shado-Pan"] = {
217651,
},
["Tomo das Ilusões: Draenor"] = {
217655,
},
["Requisite a Visita do Mestre"] = {
217668,
},
["Arremessar Salsicha"] = {
217685,
},
["Refeição Conjurada de Meryl"] = {
217687,
},
["Famoso Chapéu de Salsicha do Gravil Trança d'Oiro"] = {
217708,
},
["Manto de Chamas Vis"] = {
217735,
},
["Fulminar Insetos"] = {
225022,
},
["Ilusão: Runa da Gelâmina"] = {
217776,
},
["Recuperando Fu Zan"] = {
217814,
},
["Isca Hipermagnética"] = {
217835,
},
["Sardinha Aurifágica"] = {
217836,
},
["Globo de Cola Grudenta à Beça"] = {
217837,
},
["Gerador de Microvórtices"] = {
217838,
},
["Cristal dos Desejos"] = {
217839,
},
["Agente de Ligação Alquímico"] = {
217840,
},
["Varinha da Sucção"] = {
217841,
},
["Estrela-do-mar na Corda"] = {
217842,
},
["Aparato Recolhedor Portátil"] = {
217844,
},
["Fantasia de Grommash Maravilhosa"] = {
217917,
},
["Portal para Mascotes Portátil"] = {
218078,
},
["Fantasia de Banshee"] = {
218131,
},
["Colapso Solar"] = {
225134,
},
["Desbloquear Berserker Fenecido"] = {
218195,
},
["Drenar Energia"] = {
293024,
},
["Fragmento de Pedra de Meridiano Reconfortante"] = {
218252,
},
["Elo dos Sussurros Calmantes"] = {
218254,
},
["Desbloquear Mana-fúria"] = {
218259,
},
["Desbloquear Mago-vidente"] = {
218270,
},
["Desbloquear Arauto Estelar"] = {
218271,
},
["Guloseima para Ajudantes Sinistra"] = {
218279,
},
["Fixando Boia"] = {
218377,
},
["Chamado da Luz"] = {
248851,
},
["Contido"] = {
406069,
},
["Golpes Recursivos"] = {
225135,
},
["Espírito da Águia"] = {
218513,
},
["Golpe de Bigorna"] = {
401306,
},
["Eu tenho uma garra!"] = {
218538,
},
["Eu tenho uma concha!"] = {
218540,
},
["Eu tenho um óleo!"] = {
218541,
},
["Eu tenho uma areia!"] = {
218542,
},
["Indumentária: Armadura de Placa de Forja Vil"] = {
218766,
},
["Indumentária: Armadura de Malha de Corrente Vil"] = {
218767,
},
["Indumentária: Armadura de Couro Neblivil"] = {
218768,
},
["Indumentária: Armadura de Tecido Vilinfusa"] = {
218769,
},
["Forjamento Vil"] = {
218772,
},
["Vigília Estrelança"] = {
218844,
},
["Isca Arcana"] = {
218861,
},
["Glifo da Carapaça Carmesim"] = {
225525,
},
["Carapaça Carmesim"] = {
218983,
},
["Glifo da Carapaça Gelada"] = {
225524,
},
["Carapaça Congelada"] = {
218991,
},
["Glifo do Caminho da Floresta"] = {
225533,
},
["O Caminho da Floresta"] = {
219094,
},
["12º Aniversário do WoW"] = {
219159,
},
["Glifo do Estábulo Atroz"] = {
225538,
},
["Estábulo Atroz"] = {
219184,
},
["Glifo de Bagata em Criaturas"] = {
225550,
},
["Bagata em Criaturas"] = {
219214,
},
["Rasante da Águia"] = {
390241,
},
["Grimório da Shivarra"] = {
219437,
225556,
},
["Grimório do Senhor do Caos"] = {
219446,
225558,
},
["Grimório do Abissal"] = {
219460,
225553,
},
["Grimório do Guardião Colérico"] = {
219468,
225559,
},
["Raio do Boi Crepitante"] = {
219511,
},
["Glifo do Raio do Boi Crepitante"] = {
232274,
},
["Raio da Garça Crepitante"] = {
219514,
},
["Insígnia dos Valarjares"] = {
219527,
228617,
240032,
241226,
1249738,
},
["Insígnia dos Tece-sonhos"] = {
219528,
228614,
240033,
241223,
1249744,
},
["Insígnia da Corte de Farondis"] = {
219529,
228613,
240034,
241222,
1249745,
},
["Insígnia da Tribo Alta Montanha"] = {
219530,
228615,
240035,
241224,
1249742,
},
["Insígnia das Guardiãs"] = {
219531,
228618,
240036,
241221,
1249736,
},
["Insígnia dos Noctívoros"] = {
219532,
228616,
240037,
241225,
1249739,
},
["Glifo da Graça de Yu'lon"] = {
225547,
},
["Graça de Yu'lon"] = {
219558,
},
["Glifo de Abrasamento"] = {
225546,
},
["Glifo de Proporções Polimórficas"] = {
225545,
},
["Proporções Polimórficas"] = {
219632,
},
["Desvanecimento Fantasmagórico"] = {
219670,
},
["Glifo de Estouro de Luz"] = {
225549,
},
["Crânio do Demônio"] = {
219708,
},
["Almas Tocadas pela Vileza"] = {
219714,
},
["Glifo de Almas Tocadas pelo Mana"] = {
225529,
},
["Almas Tocadas por Mana"] = {
219746,
},
["Feitiço de Cobertura do Galho Cristalizado"] = {
219773,
},
["Chamas Crepitantes"] = {
219832,
},
["Cetro de Sargeras"] = {
219839,
},
["Luz de A'dal"] = {
219840,
},
["Cristal de Concentração Vil"] = {
219871,
},
["Plantar Semente Onírica"] = {
224471,
},
["Banquete dos Esgotos"] = {
220021,
},
["Arnês do Rataranhão"] = {
220123,
},
["Asas Inativas"] = {
220158,
},
["Bananas Douradas"] = {
220181,
},
["Evocar Cria da Luz"] = {
220193,
},
["Plano Mestre"] = {
220195,
},
["Arneses do Rataranhão"] = {
220229,
},
["Glifo das Asas Vis"] = {
225527,
},
["Asas Vis"] = {
220230,
},
["Asas Esfarrapadas"] = {
220231,
},
["Belarugas Ninjas Mutantes"] = {
220236,
},
["Isca Vil"] = {
220237,
},
["Glifo de Inimigos-vis"] = {
225528,
},
["Inimigos-vis"] = {
220241,
},
["Glifo dos Inimigos de Sombra"] = {
225530,
},
["Inimigos de Sombra"] = {
220245,
},
["Descarga de Crocolisco"] = {
220253,
},
["Apito Guinchante"] = {
220260,
},
["Contrato de Vínculo com Diabrete"] = {
220265,
},
["Contrato da Irmã Viúva"] = {
220266,
},
["Varinha de Mana Selvagem"] = {
220273,
},
["Glifo de Combustão"] = {
225548,
},
["Evocar Sem-rosto"] = {
220287,
},
["Atrair Jorhuttam"] = {
220497,
},
["7.0 DK Order Hall Mount Dummy"] = {
220499,
},
["7.0 Paladin Order Hall Mount Dummy"] = {
220508,
},
["Manta de Sela do Totem de Sangue"] = {
220510,
220511,
},
["Emanação dos Ventos"] = {
220584,
},
["Ânima das Almas Retorcida"] = {
220645,
},
["Runas do Escurecimento"] = {
220651,
},
["Gancho do Ceifaosso"] = {
220655,
},
["Máscara do Mortívago"] = {
220658,
},
["Baluarte do Guardião de Ferro"] = {
220662,
},
["Flor do Sol"] = {
220663,
224301,
},
["Sapatos Escorregadios"] = {
220664,
},
["Pó de Fumaça"] = {
220665,
},
["Pena do Espírito da Lua"] = {
220670,
},
["Marca do Guardião da Clareira"] = {
220676,
},
["Semente dos Eternos"] = {
220679,
},
["Planos do Grande Arquiteto"] = {
220681,
},
["Facas Debilitantes"] = {
220682,
},
["Notas de Syriel Quedalúnula: Guardacórax"] = {
220683,
},
["Último Suspiro da Floresta"] = {
220684,
},
["Investida do Ovelhomante"] = {
220688,
},
["Desígnio das Estrelas"] = {
220690,
},
["Cristal Sempre-ardente"] = {
220691,
},
["Lenda do Rei Macaco"] = {
220692,
},
["Sopro da Serpente Imorredoura"] = {
220693,
},
["Punho de Tempestade"] = {
220694,
},
["Segredos Perdidos do Vigia"] = {
220696,
},
["Fagulha do Exarca Caído"] = {
220699,
},
["Coração da Corrupção"] = {
220701,
},
["Escritos do Fim"] = {
220703,
},
["Cajado dos Lumenatos"] = {
220705,
224310,
},
["Garra de N'Zoth"] = {
220706,
},
["O Código do Osso Quebrado"] = {
220708,
},
["Tomo dos Venenos de Outro Mundo"] = {
220709,
},
["Códice Perdido dos Amani"] = {
220710,
},
["Maça de Guerra de Shirvallah"] = {
220712,
},
["Espiral da Rainha Afogada"] = {
220715,
},
["Rito do Carrasco"] = {
220718,
},
["Face do Primeiro Arauto do Despertar"] = {
220724,
},
["Página de Diário de Aponi"] = {
220726,
},
["A Joia Ardente de Sargeras"] = {
220729,
},
["Strom'kar, a Rompelâminas"] = {
220731,
},
["Os Mata-dragões"] = {
220732,
228132,
},
["Sangue Ardente do Quebramundo"] = {
220734,
},
["Pergaminho de Teleporte: Corvoforte"] = {
220746,
},
["Teleporte: Niskara"] = {
220767,
},
["Caixote Suspeito"] = {
220856,
},
["Flag Rogue Vault Looted Quest"] = {
220965,
221763,
221765,
},
["Reformando"] = {
260384,
},
["Evocar Timolain"] = {
221259,
},
["Um Pequeno Par de Óculos"] = {
221346,
},
["Telúmino"] = {
221477,
},
["Grito dos Mortos - Criar Tropa Aleatória"] = {
221518,
},
["Cerveja Pata-veloz"] = {
221526,
},
["Cerveja Canção Celeste"] = {
221543,
},
["Cerveja Coração-forte"] = {
221544,
},
["Cerveja Barriga-de-bolha"] = {
221545,
},
["Cerveja Pulmão-do-mar"] = {
221547,
},
["Cerveja Pé-na-água"] = {
221548,
},
["Cerveja Pé-de-pena"] = {
221549,
},
["Cerveja Corregira"] = {
221550,
},
["Cerveja Encantexugo"] = {
221558,
},
["Ventos Esmeralda"] = {
221585,
},
["Cântico"] = {
221628,
},
["Águas Calmantes"] = {
272989,
},
["Fanático da Horda"] = {
221683,
},
["Entusiasta da Aliança"] = {
221684,
},
["Unguento Prateado"] = {
221690,
},
["Fúria do Deus Selvagem"] = {
221695,
},
["Rasga-carne"] = {
221767,
},
["Escrevendo uma Lenda"] = {
221777,
},
["Instinto de Sede de Sangue"] = {
221786,
},
["Enxame Pestilento"] = {
221811,
},
["Entrega"] = {
311517,
},
["Ciclone Atormentador"] = {
221845,
},
["Fragmento Espiritual"] = {
221873,
},
["Fogo-fátuo da Purificação"] = {
221992,
},
["Transmutante"] = {
221906,
},
["Morelita Desprendida"] = {
221907,
},
["Gatoruja Predadora"] = {
221908,
},
["7.0 Follower Equipment - All - Green - Order Hall Resources"] = {
221914,
},
["7.0 Follower Equipment - All - Blue - Order Hall Resources"] = {
221915,
},
["7.0 Follower Equipment - All - Purple - Order Hall Resources"] = {
221916,
},
["7.0 Follower Equipment - All - Green - World Quest Gold"] = {
221917,
},
["7.0 Follower Equipment - All - Blue - World Quest Gold"] = {
221918,
},
["7.0 Follower Equipment - All - Purple - World Quest Gold"] = {
221919,
},
["7.0 Follower Equipment - All - Green - Mission Duration"] = {
221920,
},
["7.0 Follower Equipment - All - Blue - Mission Duration"] = {
221921,
},
["7.0 Follower Equipment - All - Purple - Mission Duration"] = {
221922,
},
["7.0 Follower Equipment - All - Green - Success Chance"] = {
221923,
},
["7.0 Follower Equipment - All - Blue - Success Chance"] = {
221924,
},
["7.0 Follower Equipment - All - Purple - Success Chance"] = {
221925,
},
["7.0 Follower Equipment - All - Legendary - Order Hall Resources World Quest Gold"] = {
221926,
},
["7.0 Follower Equipment - All - Legendary - Order Hall Resources Mission Duration"] = {
221927,
},
["7.0 Follower Equipment - All - Legendary - Order Hall Resources Success Chance"] = {
221928,
},
["7.0 Follower Equipment - All - Legendary - World Quest Gold Order Hall Resources"] = {
221929,
},
["7.0 Follower Equipment - All - Legendary - World Quest Gold Mission Duration"] = {
221930,
},
["7.0 Follower Equipment - All - Legendary - World Quest Gold Success Chance"] = {
221931,
},
["7.0 Follower Equipment - All - Legendary - Mission Duration Order Hall Resources"] = {
221932,
},
["7.0 Follower Equipment - All - Legendary - Mission Duration World Quest Gold"] = {
221933,
},
["7.0 Follower Equipment - All - Legendary - Mission Duration Success Chance"] = {
221934,
},
["7.0 Follower Equipment - All - Legendary - Success Chance Order Hall Resources"] = {
221935,
},
["7.0 Follower Equipment - All - Legendary - Success Chance World Quest Gold"] = {
221936,
},
["7.0 Follower Equipment - All - Legendary - Success Chance Mission Duration"] = {
221937,
},
["7.0 Follower Equipment - Rogue - Green - Troop Affinity A"] = {
221938,
},
["7.0 Follower Equipment - Rogue - Purple - Troop Affinity A"] = {
221939,
},
["7.0 Follower Equipment - Rogue - Blue - Troop Affinity B"] = {
221940,
},
["7.0 Follower Equipment - Rogue - Purple - Troop Affinity B"] = {
221941,
},
["7.0 Follower Equipment - Demon Hunter - Green - Troop Affinity A"] = {
221942,
},
["7.0 Follower Equipment - Demon Hunter - Purple - Troop Affinity A"] = {
221943,
},
["7.0 Follower Equipment - Demon Hunter - Blue - Troop Affinity B"] = {
221944,
},
["7.0 Follower Equipment - Demon Hunter - Purple - Troop Affinity B"] = {
221945,
},
["7.0 Follower Equipment - Shaman - Green - Troop Affinity A"] = {
221946,
},
["7.0 Follower Equipment - Shaman - Purple - Troop Affinity A"] = {
221947,
},
["7.0 Follower Equipment - Shaman - Blue - Troop Affinity B"] = {
221948,
},
["7.0 Follower Equipment - Shaman - Purple - Troop Affinity B"] = {
221949,
},
["7.0 Follower Equipment - Mage - Green - Troop Affinity A"] = {
221950,
},
["7.0 Follower Equipment - Mage - Purple - Troop Affinity A"] = {
221951,
},
["7.0 Follower Equipment - Mage - Blue - Troop Affinity B"] = {
221952,
},
["7.0 Follower Equipment - Mage - Purple - Troop Affinity B"] = {
221953,
},
["7.0 Follower Equipment - Hunter - Green - Troop Affinity A"] = {
221954,
},
["7.0 Follower Equipment - Hunter - Purple - Troop Affinity A"] = {
221955,
},
["7.0 Follower Equipment - Hunter - Blue - Troop Affinity B"] = {
221956,
},
["7.0 Follower Equipment - Hunter - Purple - Troop Affinity B"] = {
221957,
},
["7.0 Follower Equipment - Warrior - Green - Troop Affinity A"] = {
221958,
},
["7.0 Follower Equipment - Warrior - Purple - Troop Affinity A"] = {
221959,
},
["7.0 Follower Equipment - Warrior - Blue - Troop Affinity B"] = {
221960,
},
["7.0 Follower Equipment - Warrior - Purple - Troop Affinity B"] = {
221961,
},
["7.0 Follower Equipment - Warlock - Green - Troop Affinity A"] = {
221962,
},
["7.0 Follower Equipment - Warlock - Purple - Troop Affinity A"] = {
221963,
},
["7.0 Follower Equipment - Warlock - Blue - Troop Affinity B"] = {
221964,
},
["7.0 Follower Equipment - Warlock - Purple - Troop Affinity B"] = {
221965,
},
["7.0 Follower Equipment - Monk - Green - Troop Affinity A"] = {
221966,
},
["7.0 Follower Equipment - Monk - Purple - Troop Affinity A"] = {
221968,
},
["7.0 Follower Equipment - Monk - Blue - Troop Affinity B"] = {
221969,
},
["7.0 Follower Equipment - Monk - Purple - Troop Affinity B"] = {
221970,
},
["7.0 Follower Equipment - Druid - Green - Troop Affinity A"] = {
221971,
},
["7.0 Follower Equipment - Druid - Purple - Troop Affinity A"] = {
221972,
},
["7.0 Follower Equipment - Druid - Blue - Troop Affinity B"] = {
221973,
},
["7.0 Follower Equipment - Druid - Purple - Troop Affinity B"] = {
221974,
},
["7.0 Follower Equipment - Paladin - Green - Troop Affinity A"] = {
221975,
},
["7.0 Follower Equipment - Paladin - Purple - Troop Affinity A"] = {
221976,
},
["7.0 Follower Equipment - Paladin - Blue - Troop Affinity B"] = {
221977,
},
["7.0 Follower Equipment - Paladin - Purple - Troop Affinity B"] = {
221978,
},
["7.0 Follower Equipment - Priest - Green - Troop Affinity A"] = {
221979,
},
["7.0 Follower Equipment - Priest - Purple - Troop Affinity A"] = {
221981,
},
["7.0 Follower Equipment - Priest - Blue - Troop Affinity B"] = {
221982,
},
["7.0 Follower Equipment - Priest - Purple - Troop Affinity B"] = {
221983,
},
["7.0 Follower Equipment - Death Knight - Green - Troop Affinity A"] = {
221984,
},
["7.0 Follower Equipment - Death Knight - Purple - Troop Affinity A"] = {
221985,
},
["7.0 Follower Equipment - Death Knight - Blue - Troop Affinity B"] = {
221986,
},
["7.0 Follower Equipment - Death Knight - Purple - Troop Affinity B"] = {
221987,
},
["Bufa"] = {
280333,
},
["Icor Pesadelar"] = {
222015,
},
["Intrépido"] = {
222040,
},
["Membros Horrendos"] = {
222167,
},
["Icor Volátil"] = {
222187,
},
["Ginete de Bronze Prestigioso"] = {
222202,
},
["Brincando com Fósforos"] = {
222206,
},
["Ginete Real Prestigioso"] = {
222236,
},
["Ginete Florestal Prestigioso"] = {
222237,
},
["Ginete Ebúrneo Prestigioso"] = {
222238,
},
["Ginete Lazúli Prestigioso"] = {
222240,
},
["Ginete da Meia-noite Prestigioso"] = {
222241,
},
["Determinação Lúgubre"] = {
222267,
},
["Retidão da Aurorita"] = {
222268,
},
["Orientação da Voragem"] = {
222269,
},
["Andarilho Silvestre"] = {
222270,
},
["Presença Tranquila"] = {
222272,
},
["Vantagem Sutil"] = {
222273,
},
["Completamente Pervertido"] = {
222274,
},
["Feitiçaria Arbitrária"] = {
222276,
},
["Cristal de Mana Ancestral"] = {
222333,
233126,
},
["Fragmentos de Mana Ancestral"] = {
222334,
},
["Gema de Mana Ancestral"] = {
222335,
222336,
},
["Baú de Roupas: Trajes de Festa Descartáveis"] = {
222367,
},
["Lenda Não Escrita"] = {
222408,
},
["Reflexo Sombrio"] = {
222478,
},
["Aliados da Natureza"] = {
222512,
},
["7.0 - Class Hall - Monk - Troop Unlock - Ox Initiate - Destroy Item Creator"] = {
222539,
},
["7.0 - Class Hall - Rogue - Troop Unlock - Lonika Stillblade - Destroy Item Creator"] = {
222551,
},
["7.0 - Class Hall - Demon Hunter - Tech Tree Unlock - Destroy Item Creator"] = {
222553,
},
["7.0 - Class Hall - Shaman - Troop Unlock - Elementals - Destroy Item Creator"] = {
222555,
},
["7.0 - Class Hall - Shaman - Tech Tree Unlock - Destroy Item Creator"] = {
222556,
227784,
},
["7.0 - Class Hall - Mage - Troop Unlock - Archmage Omniara - Destroy Item Creator"] = {
222557,
},
["7.0 - Class Hall - Mage - Tech Tree Unlock - Destroy Item Creator"] = {
222558,
},
["7.0 - Class Hall - Hunter - Troop Unlock - Troop A - Destroy Item Creator"] = {
222559,
},
["7.0 - Class Hall - Warrior - Troop Unlock - Troop A - Destroy Item Creator"] = {
222560,
},
["7.0 - Class Hall - Warrior - Tech Tree Unlock - Destroy Item Creator"] = {
222561,
},
["7.0 - Class Hall - Druid - Troop Unlock - Troop A - Destroy Item Creator"] = {
222562,
},
["7.0 - Class Hall - Druid - Tech Tree Unlock - Destroy Item Creator"] = {
222563,
},
["7.0 - Class Hall - Paladin - Troop Unlock - Troop A - Destroy Item Creator"] = {
222564,
},
["7.0 - Class Hall - Paladin - Tech Tree Unlock - Destroy Item Creator"] = {
222565,
},
["7.0 - Class Hall - Priest - Troop Unlock - Troop A - Destroy Item Creator"] = {
222566,
},
["7.0 - Class Hall - Priest - Tech Tree Unlock - Destroy Item Creator"] = {
222567,
},
["7.0 - Class Hall - Death Knight - Troop Unlock - Troop A - Destroy Item Creator"] = {
222568,
},
["7.0 - Class Hall - Death Knight - Tech Tree Unlock - Destroy Item Creator"] = {
222569,
},
["Bênção da Ordem"] = {
222578,
},
["Berrante Vraikal Forjado em Tempestade"] = {
222630,
},
["Thal'kiel Main Area Talk Buff"] = {
222649,
},
["Pedra de Regresso de Dalaran"] = {
222695,
450410,
1245828,
},
["Sonhos Envenenados"] = {
222705,
},
["Tabuleta, Vai!"] = {
222898,
},
["Dádiva do Catador"] = {
222851,
},
["Dádiva do Sedento de Mana"] = {
222852,
},
["Dádiva do Caçador de Sangue"] = {
222853,
},
["Espelho de Narcissa"] = {
222907,
},
["Dança da Morte"] = {
274441,
},
["100 de Mana Ancestral"] = {
222942,
},
["300 de Mana Ancestral"] = {
222945,
},
["150 de Mana Ancestral"] = {
222947,
},
["200 de Mana Ancestral"] = {
222950,
},
["Sinalizador de Telemancia Avançado"] = {
222978,
},
["Habitante das Profundezas"] = {
223018,
},
["Remanescente Arcano de Falanaar"] = {
223041,
241232,
},
["Bezerro Ribeirinho"] = {
223110,
},
["Miçanga Prismática"] = {
223143,
},
["7.0 - Class Hall - Warrior - Loyalty of the Valarjar Troop Grant"] = {
223224,
},
["Peixeira do Guaiamum"] = {
223303,
},
["Filhotinho de Quirígneo"] = {
223339,
},
["Cavalo de Guerra Guilneano Cruel"] = {
223341,
},
["Triciclo de Guerra Cruel"] = {
223354,
},
["Corginélio"] = {
223359,
},
["Guerrastruz Cruel"] = {
223363,
},
["Lagan"] = {
223409,
},
["Devolver Sinalizador de Telemancia Móvel"] = {
223444,
},
["Máscara de Festa Caseira"] = {
223446,
},
["Totem de Queda de Vento"] = {
223493,
},
["Arnês Bélico do Chifre Celeste"] = {
223497,
},
["Arnês Bélico da Crina Corrente"] = {
223498,
},
["Arnês Bélico do Totem de Sangue"] = {
223499,
},
["Arnês Bélico de Alta Montanha"] = {
223500,
},
["Ídolo Socalesk"] = {
223594,
},
["Arremessar Chamarcana"] = {
223549,
},
["Frutinhas Espirituais"] = {
223573,
},
["Elekk de Guerra Cruel"] = {
223578,
},
["Frutassol"] = {
223595,
},
["Frutinhas Oníricas"] = {
223602,
},
["Espalhador Vil de Bolso"] = {
223639,
},
["Óculos de Espião Estilosos"] = {
223665,
},
["Caulespinho"] = {
223667,
},
["Botão de G'Hanir"] = {
223670,
},
["Flor do Bosque Onírico Perfeita"] = {
223676,
},
["75 de Mana Ancestral"] = {
223677,
},
["Pólen de Helianto"] = {
223722,
},
["Galho Antigo"] = {
223733,
},
["Aumentar Dano"] = {
223740,
},
["Brasão do Heroísmo"] = {
223753,
223756,
},
["Brasão da Chacina"] = {
223754,
223757,
},
["Brasão da Devastação"] = {
223755,
223758,
},
["Fenda Dimensional Avançado"] = {
223805,
},
["Extrator de Lenha Mecanizado"] = {
223814,
},
["Rocha de Estimação"] = {
223839,
},
["Chamar Assassinos"] = {
223874,
},
["Canções da Horda"] = {
223937,
223940,
},
["Canções da Aliança"] = {
223938,
223941,
},
["7.0 Follower Equipment - All - Blue - Short Duration"] = {
223959,
},
["7.0 Follower Equipment - All - Green - Short Duration"] = {
223960,
},
["7.0 Follower Equipment - All - Purple - Short Duration"] = {
223961,
},
["7.0 Follower Equipment - All - Green - Long Duration"] = {
223978,
},
["7.0 Follower Equipment - All - Blue - Long Duration"] = {
223979,
},
["7.0 Follower Equipment - All - Purple - Long Duration"] = {
223980,
},
["Aprimoramento Profanado"] = {
224001,
284307,
},
["7.0 - Class Hall - Hunter - Tech Tree Unlock - Destroy Item Creator"] = {
224034,
},
["7.0 - Class Hall - Warlock - Tech Tree Unlock - Destroy Item Creator"] = {
224038,
},
["Sanha do Demossauro"] = {
224059,
},
["Luz de Vela"] = {
441994,
},
["Mordida do Demossauro"] = {
224073,
},
["Coleira Elétrica do Demossauro"] = {
224076,
},
["Marca da Corça"] = {
224123,
},
["Briga de Gorjala"] = {
224164,
},
["Infusão do Mestre da Caça"] = {
224169,
},
["Despedaçar Meridiano"] = {
224199,
},
["Owen Test"] = {
224300,
},
["Empurrar item - Pelego Pestilento de Nythendra"] = {
224308,
},
["Totem Inacabado"] = {
224309,
},
["Urna Funerária Encantada"] = {
224379,
},
["Anotações de Pesquisa de Krytos"] = {
224380,
},
["Cristal de Meridiano Volátil"] = {
224381,
},
["Pedra Infinita"] = {
224382,
},
["Elekk de Pelúcia de Lembrança"] = {
224397,
},
["Raptor de Pelúcia de Lembrança"] = {
224401,
},
["Escriba da Corte"] = {
224403,
},
["Almoço do Demossauro"] = {
224412,
},
["Mistura Clássica dos Andarilhos da Pedra de Fogo"] = {
224489,
},
["1 de Mana Ancestral"] = {
224531,
224533,
},
["3 de Mana Ancestral"] = {
224534,
},
["5 de Mana Ancestral"] = {
224535,
},
["Açoitadeira do Pesadelo"] = {
224536,
},
["Criar Armamentos"] = {
224540,
},
["Fome de Zevrim"] = {
224550,
},
["Os Alfanjes do Terror"] = {
232684,
},
["Nascente de Lava"] = {
224702,
},
["Analisar"] = {
370874,
},
["O Mar!"] = {
224753,
},
["+15 Pesca"] = {
224781,
},
["Arvoroso do Pesadelo"] = {
224786,
},
["Incunábulo da Verdade"] = {
224791,
},
["Pilha de Ossos e Troços – Construir Aberração"] = {
224813,
},
["Cinturão de Proto-escama Imaculado"] = {
224837,
},
["Crédito – Essência do Carrasco"] = {
224875,
},
["Eco de Falanaar"] = {
224989,
},
["Projeção de um Futuro Fal'dorei"] = {
224992,
},
["Potencialização de Iridi"] = {
224999,
},
["Arremesso de Aranha"] = {
225000,
},
["Vê só o que quer"] = {
225021,
},
["Carapaça Viva"] = {
225033,
},
["Aegisjalmur, os Guarda-braços do Espanto"] = {
225036,
},
["As Lâminas de Guerra Aldrachi"] = {
225107,
},
["Onda de Choque Cristalina"] = {
225123,
},
["Acelerando"] = {
225125,
},
["Bolo Delicioso!"] = {
225126,
},
["Revés Arcano"] = {
225127,
},
["Tranquilidade da Nascente da Noite"] = {
225128,
229670,
},
["Triunvirato"] = {
225129,
},
["Constelações"] = {
225136,
},
["Portal Estelar"] = {
225137,
},
["Presciência"] = {
225139,
},
["Contrato Infernal"] = {
225140,
},
["Raiva Enlouquecida Vil"] = {
225141,
},
["Pacto Nefasto"] = {
225142,
},
["Vê o que não quer ver"] = {
225151,
},
["Armadilha de Dedo do Frizzo"] = {
225155,
281262,
},
["Pacto do Diabrete"] = {
225167,
},
["Lápide do Carniçal"] = {
225173,
},
["Sinalizador Grislíngua"] = {
225179,
},
["Casca Encantada"] = {
225181,
},
["Ordens dos Arqueiros"] = {
225182,
},
["Promessa do Iniciado do Boi"] = {
225185,
},
["Jura do Escudeiro"] = {
225186,
},
["Votos do Acólito"] = {
225187,
},
["Cartaz de Procura-se Bandido"] = {
225188,
},
["Marca Terrana"] = {
225189,
},
["Elo Rúnico do Aspirante"] = {
225190,
},
["Benax"] = {
225200,
},
["Fusão de Comida"] = {
225405,
225406,
},
["Portal da Cidade: Shala'nir"] = {
225428,
},
["Portal da Cidade: Sashj'tar"] = {
225434,
},
["Portal da Cidade: Kal'delar"] = {
225435,
},
["Portal da Cidade: Faronaar"] = {
225436,
},
["Portal da Cidade: Lian'tril"] = {
225440,
},
["Extrato do Sangue de Sargeras"] = {
225443,
},
["Carregar Bomba-mágica"] = {
225513,
},
["Glifo da Corça"] = {
225531,
},
["Glifo de Florescer Outonal"] = {
225534,
},
["Insígnia da Honra"] = {
225567,
},
["Conversa de Thal'kiel - Caveira Matraqueira"] = {
225633,
225634,
225636,
225639,
225640,
225641,
},
["Sapujo"] = {
225663,
1294165,
},
["Melhoria de qualidade"] = {
225669,
},
["Promessas de N'ero"] = {
225683,
},
["Murloc de Pelúcia de Lembrança"] = {
225688,
},
["Traquinas"] = {
225761,
},
["Hipogrifo Pena de Meridiano"] = {
225765,
},
["Mojo Extragrosso"] = {
225798,
},
["Criar Pia de Mana"] = {
225819,
},
["Criar Chuveiro Arcano"] = {
225821,
},
["Posicionar Globo de Luz"] = {
225824,
},
["Abrindo Caixa de Pó"] = {
225828,
},
["Fogo-fátuo do Brilho da Noite"] = {
225832,
},
["Sonho do Despertar"] = {
278513,
},
["Prospecção em Massa de Pedra de Meridiano"] = {
225902,
},
["Prospecção em Massa de Vilardósia"] = {
225904,
},
["Poste Furioso"] = {
226040,
},
["Simetria de Shivarra"] = {
226045,
},
["Poste Feliz"] = {
226047,
},
["Poste Pensativo"] = {
226048,
},
["Reagrupar"] = {
433115,
},
["Ampola de Gosma Verde"] = {
226175,
},
["Códice da Mente Tranquila"] = {
226241,
226248,
227239,
227240,
},
["Removedor de Bagunça Potente"] = {
226267,
},
["Anotações de Pesquisa Perdidas"] = {
226297,
},
["Módulo Energizado"] = {
226310,
},
["Chama d'Alma da Fortificação"] = {
226322,
},
["Chama d'Alma da Diligência"] = {
226325,
},
["Chama d'Alma da Percepção"] = {
226326,
},
["Chama d'Alma do Rejuvenescimento"] = {
226327,
},
["Chama d'Alma do Castigo"] = {
226329,
},
["Sabedobola Maravilinda"] = {
226682,
},
["Corço Resgatado"] = {
226813,
},
["Lançador de Cápsula de Detonação Magnetizada"] = {
226841,
},
["Centelha do Meridiano"] = {
231941,
},
["Neutralizar Energias Anômalas"] = {
227039,
},
["Tomo da Mente Tranquila"] = {
227043,
},
["Murquinho Legionário"] = {
227051,
},
["Murquinho Capitão-cavaleiro"] = {
227052,
},
["Bomba-mágica Carregada"] = {
227092,
},
["Presagelo"] = {
227093,
},
["Apito do Mestre de Voo"] = {
248906,
253937,
},
["Mão Inicial"] = {
227388,
233428,
},
["Novo Crescimento"] = {
227409,
},
["Poção do Amor nº 13"] = {
227412,
},
["Ventania Flamejante"] = {
231952,
},
["Tomo da Mente Limpa"] = {
227561,
},
["Códice da Mente Limpa"] = {
227562,
227564,
},
["Pedra Divinatória de Mana"] = {
227723,
},
["Drusa de Mana Ancestral Cintilante"] = {
227729,
},
["Ritual do Trovão"] = {
230222,
},
["Leque de Seis Penas"] = {
227868,
},
["Berrante de Gjallar"] = {
227953,
},
["Tartaruga de Guerra Arcadiana"] = {
227956,
},
["Flamígneo"] = {
227964,
},
["Dragão da Tempestade do Gladiador Víndice"] = {
227986,
},
["Dragão da Tempestade do Gladiador Destemido"] = {
227988,
},
["Dragão da Tempestade do Gladiador Execrável"] = {
227989,
},
["Dragão da Tempestade do Gladiador Feroz"] = {
227991,
},
["Dragão da Tempestade do Gladiador Bravio"] = {
227994,
},
["Dragão da Tempestade do Gladiador Dominador"] = {
227995,
},
["Dádiva do Éter"] = {
228139,
},
["Observando o Cosmos"] = {
228140,
},
["Incensário Gigante de Marfisi"] = {
228141,
},
["Tabuleta Arcana de Falanaar"] = {
228211,
241228,
},
["Solucionando um Quebra-cabeça"] = {
228214,
},
["Coletando Amostra"] = {
228271,
},
["Ovo Pessoal"] = {
228290,
},
["Escudo de Krota"] = {
228323,
},
["Glifo de Pouso Trovejante"] = {
228381,
},
["Pouso Trovejante"] = {
228379,
},
["Marca do Pelego Grosso"] = {
228402,
228403,
228404,
},
["Marca da Sacerdotisa Ancestral"] = {
228408,
228409,
228410,
},
["Marca do Soldado Treinado"] = {
228405,
228406,
228407,
},
["Acesso às Ruínas de Falanaar"] = {
228411,
},
["Energia Estabilizada"] = {
228450,
},
["Gosto de Mana"] = {
228461,
},
["Sinete de Melandrus"] = {
228462,
},
["Brysngamen, Torque de Helheim"] = {
228463,
},
["Fragmento de Poder"] = {
228467,
228468,
},
["Coração Demoníaco Flamejante"] = {
228483,
},
["Coração Demoníaco Sombrio"] = {
228484,
},
["Coração Demoníaco Coercivo"] = {
228485,
},
["Coração Demoníaco Sussurrante"] = {
228486,
},
["Coração Demoníaco Imenso"] = {
228487,
},
["Pavio"] = {
449264,
},
["Exibir Símbolo"] = {
228886,
},
["Arraia Aguanegra"] = {
228919,
},
["Cabeça Falante de Aargoss"] = {
229016,
},
["Bolsa de Tramasseda Imbuída"] = {
229041,
229043,
229045,
},
["Deimogorja"] = {
229090,
},
["Nevold Nanico"] = {
229091,
},
["Enxameador Nerubiano"] = {
229092,
},
["Raivíneo de Magma"] = {
229093,
},
["Protodragonete Férreo"] = {
229094,
},
["Servidor Forjado em Runas"] = {
229095,
},
["Filhote do Sacrário"] = {
229096,
},
["Raivíneo do Inverno"] = {
229097,
},
["Flagestalo"] = {
229098,
},
["Ultratonk G0-R41-0N"] = {
229099,
},
["Tentáculo Rastejante"] = {
229100,
},
["Fragmósseo"] = {
229101,
},
["Putribafo"] = {
229103,
},
["Dragonetinho Alma Partida"] = {
229104,
},
["Carnisservo"] = {
229105,
},
["Alma Perversa"] = {
229106,
},
["Plantando uma Proteção"] = {
229170,
},
["Runa Vantus: Odyn"] = {
229174,
229177,
229180,
229183,
},
["Runa Vantus: Guarm"] = {
229175,
229178,
229181,
229184,
},
["Runa Vantus: Helya"] = {
229176,
229179,
229182,
229185,
},
["Poção do Poder Prolongado"] = {
229206,
229217,
229218,
229220,
},
["Arremessar Orbe de Telemancia"] = {
229213,
230839,
231094,
},
["Conceder Recursos da Ordem (200)"] = {
229238,
},
["Disfarce de Língua de Serpe"] = {
229332,
231046,
},
["7.1 - Class Hall - Build Troop - Moroes - Random Dinner Guest"] = {
229338,
},
["Ban-Lu, Mascote do Grão-mestre"] = {
229385,
},
["Falcolobo Leal do Mestre da Caça"] = {
229386,
},
["Subjugador Prolevil do Senhor da Morte"] = {
229387,
},
["Serpe de Guerra Sedenta de Sangue do Senhor da Batalha"] = {
229388,
},
["Armar Cidadão Rebelde"] = {
233234,
},
["Falcolobo Tenaz do Mestre da Caça"] = {
229438,
},
["Falcolobo Hediondo do Mestre da Caça"] = {
229439,
},
["Urso de Guerra Cruel"] = {
229486,
229487,
},
["Realeza"] = {
303348,
},
["Meia-noite"] = {
229499,
},
["Leão de Guerra Cruel"] = {
229512,
},
["Extend Hatchling Duration"] = {
229709,
},
["Anulação Arcana"] = {
229751,
},
["Ativar Aracnodrone"] = {
229833,
},
["Manchado de Óleo"] = {
229868,
},
["Fluido de Labutador"] = {
229836,
},
["Grandes Raios Vermelhos"] = {
229837,
},
["Indumentária: Armadura Enegrecida dos Défias"] = {
229863,
},
["Cartão de Briga: Guardião do Pesar"] = {
229936,
},
["Cartão de Briga: Manada de Pinguins"] = {
229955,
},
["Cartão de Briga: Batalha Fermentada"] = {
229956,
},
["Cartão de Briga: Sênia"] = {
229957,
},
["Cartão de Briga: Briga 05"] = {
229959,
},
["Cartão de Briga: Briga 06"] = {
229960,
},
["Cartão de Briga: Briga 07"] = {
229962,
},
["Cartão de Briga: Briga 08"] = {
229963,
},
["Berrante de Helya"] = {
229991,
},
["Garrote Cruel"] = {
230011,
},
["Poção do Poder Prolongado do Brigão"] = {
230039,
},
["Omelete de Falcossauro Condimentada"] = {
230046,
},
["Bucha Emplumada"] = {
230047,
},
["Esfregar Bucha"] = {
230048,
},
["Frenesi de Falcossauro"] = {
230400,
},
["Sineta da Janta"] = {
230101,
239990,
},
["Familiar do Guardião"] = {
230121,
},
["Teste de Iniciação"] = {
230193,
230492,
},
["Criar Rubi da Rocha Negra"] = {
230264,
},
["Pele de Lava"] = {
230286,
},
["Balangandã da Brasa Incandescente"] = {
230295,
},
["Garra de Marfim"] = {
230357,
},
["Marca de Presa"] = {
230381,
},
["Caçado"] = {
1235030,
},
["Construir Ninho"] = {
230387,
},
["Folha Regurgitada"] = {
230396,
},
["Pena de Marfim"] = {
230398,
},
["Falcostruz de Marfim"] = {
230401,
},
["Escudeiro Obediente"] = {
230443,
},
["Brutinho Obediente"] = {
230444,
},
["Desmontar Lançanegra"] = {
230467,
},
["Basilisco Parrudo do Brigão"] = {
230844,
},
["Tambores da Montanha"] = {
230935,
230936,
230954,
230955,
},
["Manassabre do Arcanista"] = {
230987,
},
["Escorpião de Guerra Cruel"] = {
230988,
},
["Óculos de Visão Meridiana"] = {
230998,
},
["Saco Rasgado de Suprimentos para Ajudantes"] = {
231015,
},
["Urubu Albino"] = {
231017,
},
["Flor Roxa"] = {
231129,
},
["Bolsinha"] = {
231142,
},
["Colher Suja"] = {
231143,
},
["Dentes Falsos"] = {
231144,
},
["Comandar Fenecidos"] = {
231207,
},
["Filhote de Dardejante do Sol"] = {
231215,
},
["Evocar Cubo da Memória"] = {
231375,
},
["Patuá da Vida Pequeno"] = {
231415,
1239923,
},
["Patuá da Inércia Pequeno"] = {
231422,
1239918,
},
["Patuá da Força"] = {
231423,
1239916,
},
["Patuá da Destreza"] = {
231424,
1239914,
},
["Serpe de Brasas Fumegantes"] = {
231428,
},
["Agouro Assassino do Umbralâmina"] = {
231434,
},
["Corcel Dourado do Grão-lorde"] = {
231435,
},
["Forma de Asaluna do Arquidruida"] = {
231437,
},
["Tormenta Furiosa do Clarividente"] = {
231442,
},
["Class Hall - Brawlers - Fight 01 - Overmax Reward Credit"] = {
231494,
},
["Patuá Grande da Serpente"] = {
231502,
1239911,
},
["Patuá Grande do Impávido"] = {
231503,
1239905,
},
["Portal da Cidade"] = {
231504,
231505,
350944,
471236,
1277185,
},
["Patuá da Peçonha"] = {
231510,
},
["Agouro Letal do Umbralâmina"] = {
231523,
},
["Agouro Funesto do Umbralâmina"] = {
231524,
},
["Agouro Carmesim do Umbralâmina"] = {
231525,
},
["Corcel Vingativo do Grão-lorde"] = {
231587,
},
["Corcel Vigilante do Grão-lorde"] = {
231588,
},
["Corcel Valoroso do Grão-lorde"] = {
231589,
},
["Bônus de Armadura de Torso"] = {
231626,
},
["Chifre da Serpe Gélida"] = {
363344,
},
["Indumentária: Vestimenta dos Mortos Escolhidos"] = {
231638,
231671,
231672,
231673,
},
["Simular Vida"] = {
231649,
},
["Indumentária: Induto dos Mortos Escolhidos"] = {
231674,
231675,
231676,
231677,
1218722,
1218723,
1218724,
1218725,
},
["Indumentária: Correntes dos Mortos Escolhidos"] = {
231678,
231679,
231680,
231681,
1218726,
1218727,
1218728,
1218729,
},
["Indumentária: Placa Funerária dos Mortos Escolhidos"] = {
231683,
231684,
231685,
231686,
1218730,
1218731,
1218732,
1218733,
},
["Tônico Kura-Tudo da Coroa S.A."] = {
231784,
},
["Centelha de Mana"] = {
231939,
},
["Arc-capacitor Flutuante"] = {
231943,
},
["Torso dos Previstos"] = {
231953,
},
["Luvas dos Previstos"] = {
231954,
},
["Elmo dos Previstos"] = {
231955,
},
["Perneiras dos Previstos"] = {
231956,
},
["Omoplatas dos Previstos"] = {
231957,
},
["Manto dos Previstos"] = {
231958,
},
["Class Hall - Brawlers - Fight 02 - Overmax Reward Credit"] = {
231979,
},
["Class Hall - Brawlers - Fight 03 - Overmax Reward Credit"] = {
231991,
},
["Glifo do Corcel Confiável"] = {
232275,
},
["Corcel Confiável"] = {
231997,
},
["Class Hall - Brawlers - Fight 04 - Overmax Reward Credit"] = {
232002,
},
["Class Hall - Brawlers - Intro - Reward Credit"] = {
232010,
},
["Dar Fruta"] = {
232112,
},
["Esfera de Energia Estranha"] = {
232195,
},
["Violão de Doze Cordas"] = {
232592,
},
["Tomo Vinculante Diabólico"] = {
232323,
},
["Sabre-das-chamas Primevo"] = {
232405,
},
["Soar Mrgrglhjorn"] = {
232454,
},
["Ondulação no Tempo"] = {
232491,
},
["Absorção de Chamas"] = {
232498,
},
["Verme Abissal"] = {
232519,
},
["Tartaruga de Guerra Cruel"] = {
232523,
232525,
},
["Prisma da Alma dos Illidari"] = {
232607,
},
["Flutuador: Pepe de Madeira"] = {
232613,
},
["Roedor de Tamanho Normal"] = {
232648,
},
["Bolacha"] = {
232867,
},
["Com o Dedinho Levantado"] = {
233027,
},
["Contenção de Cadáver"] = {
233029,
},
["Continência do Campeão"] = {
233069,
},
["Lembrete Incerto"] = {
234814,
},
["Carpa Manalisca"] = {
233232,
},
["Glifo de Florescer Crepuscular"] = {
233278,
},
["Florescer Crepuscular"] = {
233277,
},
["Suprimentos Úmidos para Ajudantes"] = {
233325,
},
["Esporo Sempre-vivo"] = {
233331,
},
["Caninana da Caverna"] = {
233333,
},
["Peçonhento Jovem"] = {
233335,
},
["Tapete Voador Tecido de Meridiano"] = {
233364,
},
["Aplicar Contra-agente"] = {
233438,
},
["Marcador da Caminhada Temporal em Brumas"] = {
233495,
},
["Indumentária: Armadura Encadeada do Gladiador Terrível"] = {
233578,
},
["Tempestade Congelante"] = {
363535,
364544,
},
["Indumentária: Armadura de Couro de Dragão do Gladiador Terrível"] = {
233580,
},
["Indumentária: Conjunto de Medoplacas do Gladiador Terrível"] = {
233588,
},
["Fantasia de Cabeça de Dragão Vermelho"] = {
233594,
},
["Fantasia de Corpo de Dragão Vermelho"] = {
233598,
},
["Fantasia de Cauda de Dragão Vermelho"] = {
233599,
},
["Indumentária: Armadura de Tramavil do Gladiador Terrível"] = {
233602,
},
["Indumentária: Armadura de Pele de Ferro do Gladiador Terrível"] = {
233603,
},
["Indumentária: Armadura de Couro do Gladiador Terrível"] = {
233604,
},
["Indumentária: Conjunto de Placa do Gladiador Terrível"] = {
233605,
},
["Indumentária: Armadura de Cota Anilhada do Gladiador Terrível"] = {
233606,
},
["Indumentária: Armadura de Cetim do Gladiador Terrível"] = {
233607,
},
["Indumentária: Conjunto em Escamas do Gladiador Terrível"] = {
233608,
},
["Indumentária: Armadura de Seda do Gladiador Terrível"] = {
233609,
},
["Indumentária: Armadura Encadeada do Gladiador Atroz"] = {
233610,
233611,
},
["Indumentária: Armadura de Couro de Dragão do Gladiador Atroz"] = {
233612,
233651,
},
["Indumentária: Conjunto de Medoplacas do Gladiador Atroz"] = {
233613,
233653,
},
["Indumentária: Armadura de Tramavil do Gladiador Atroz"] = {
233615,
233654,
},
["Indumentária: Armadura de Pele de Ferro do Gladiador Atroz"] = {
233617,
233655,
},
["Indumentária: Armadura de Couro do Gladiador Atroz"] = {
233618,
233656,
},
["Indumentária: Conjunto de Placa do Gladiador Atroz"] = {
233624,
233657,
},
["Indumentária: Armadura de Cota Anilhada do Gladiador Atroz"] = {
233625,
233658,
},
["Indumentária: Armadura de Cetim do Gladiador Atroz"] = {
233628,
233659,
},
["Indumentária: Conjunto em Escamas do Gladiador Atroz"] = {
233630,
233660,
},
["Indumentária: Armadura de Seda do Gladiador Atroz"] = {
233632,
233662,
},
["Tarantulita"] = {
233647,
},
["Naxxizinha"] = {
233649,
},
["Heartinho"] = {
233650,
},
["Gualixim"] = {
233805,
},
["Horde War Effort Credit"] = {
233814,
},
["Protocolo de Purificação"] = {
299316,
299317,
299318,
299320,
},
["Brutamontes Serpentálio – Criar Tropa"] = {
233865,
},
["Guerreiro do Temível Totem – Criar Tropa"] = {
233875,
},
["Pé de Coelho da Sorte"] = {
233893,
},
["Kam Xi'raff"] = {
233978,
281457,
},
["Expulsão Vil"] = {
234003,
},
["Arremessar Escudo Abissal"] = {
234024,
},
["Caos Liberado"] = {
275144,
},
["Repreensão Farpada"] = {
234106,
},
["Sufocador"] = {
234110,
},
["Veste de Sectário do Crepúsculo"] = {
234182,
},
["Capucho de Sectário do Crepúsculo"] = {
234184,
},
["Dragonas de Sectário do Crepúsculo"] = {
234185,
},
["Abrir Jaula da Legião"] = {
234410,
},
["Barquejando"] = {
234449,
},
["Comenda dos Klaxxi"] = {
234502,
},
["Comenda do Shado-Pan"] = {
234503,
},
["Comenda do Lótus Dourado"] = {
234504,
},
["Comenda dos Celestiais Majestosos"] = {
234505,
},
["Comenda da Investida Fendessol"] = {
234506,
},
["Comenda da Ofensiva do Kirin Tor"] = {
234507,
},
["Comenda dos Lavradores"] = {
234509,
},
["Comenda da Ordem da Serpente das Nuvens"] = {
234510,
},
["Comenda da Ofensiva de Dominância"] = {
234511,
},
["Comenda da Operação: Muralha de Escudos"] = {
234512,
},
["Comenda do Ataque Shado-Pan"] = {
234513,
},
["Comenda dos Pescadores"] = {
234514,
},
["Comenda do Imperador Shaohao"] = {
234515,
},
["Filhote Infinito"] = {
234555,
},
["Espírito do Paradoxo"] = {
234556,
},
["Construção Naval"] = {
234647,
},
["Determinação de Saruan"] = {
234653,
},
["Plano Oculto de Rammal"] = {
234710,
},
["Indumentária: Armadura Encadeada do Gladiador Orgulhoso"] = {
234729,
234753,
},
["Indumentária: Armadura de Couro de Dragão do Gladiador Orgulhoso"] = {
234732,
234754,
},
["Indumentária: Conjunto de Medoplacas do Gladiador Orgulhoso"] = {
234733,
234757,
},
["Indumentária: Armadura de Tramavil do Gladiador Orgulhoso"] = {
234735,
234759,
},
["Indumentária: Armadura de Pele de Ferro do Gladiador Orgulhoso"] = {
234738,
234760,
},
["Indumentária: Armadura de Couro do Gladiador Orgulhoso"] = {
234739,
234766,
},
["Indumentária: Conjunto de Placa do Gladiador Orgulhoso"] = {
234748,
234767,
},
["Indumentária: Armadura de Cota Anilhada do Gladiador Orgulhoso"] = {
234749,
234768,
},
["Indumentária: Armadura de Cetim do Gladiador Orgulhoso"] = {
234750,
234769,
},
["Indumentária: Conjunto em Escamas do Gladiador Orgulhoso"] = {
234751,
234770,
},
["Indumentária: Armadura de Seda do Gladiador Orgulhoso"] = {
234752,
234771,
},
["Imbuindo"] = {
417962,
},
["Mojo Jurássico"] = {
234781,
},
["Último Suspiro de Maraad"] = {
234848,
340458,
},
["Indumentária: Armadura Encadeada do Gladiador Tirano"] = {
234883,
234924,
},
["Indumentária: Armadura de Couro de Dragão do Gladiador Tirano"] = {
234887,
234925,
},
["Indumentária: Conjunto de Medoplacas do Gladiador Tirano"] = {
234907,
234926,
},
["Indumentária: Armadura de Tramavil do Gladiador Tirano"] = {
234909,
234927,
},
["Indumentária: Armadura de Cetim do Gladiador Tirano"] = {
234910,
234934,
},
["Indumentária: Armadura de Pele de Ferro do Gladiador Tirano"] = {
234911,
234928,
},
["Indumentária: Armadura de Couro do Gladiador Tirano"] = {
234912,
234930,
},
["Indumentária: Conjunto de Placa do Gladiador Tirano"] = {
234918,
234932,
},
["Indumentária: Armadura de Cota Anilhada do Gladiador Tirano"] = {
234919,
234933,
},
["Indumentária: Conjunto em Escamas do Gladiador Tirano"] = {
234921,
234935,
},
["Indumentária: Armadura de Seda do Gladiador Tirano"] = {
234923,
234936,
},
["Indumentária: Armadura de Seda do Gladiador Malévolo"] = {
234940,
},
["Indumentária: Conjunto em Escamas do Gladiador Malévolo"] = {
234942,
},
["Indumentária: Conjunto de Placa do Gladiador Malévolo"] = {
234943,
},
["Indumentária: Armadura de Pele de Ferro do Gladiador Malévolo"] = {
234945,
},
["Indumentária: Armadura de Couro do Gladiador Malévolo"] = {
234948,
},
["Indumentária: Armadura de Couro de Dragão do Gladiador Malévolo"] = {
234949,
},
["Indumentária: Armadura de Cetim do Gladiador Malévolo"] = {
234950,
},
["Indumentária: Armadura de Tramavil do Gladiador Malévolo"] = {
234951,
},
["Indumentária: Armadura de Cota Anilhada do Gladiador Malévolo"] = {
234952,
},
["Indumentária: Conjunto de Medoplacas do Gladiador Malévolo"] = {
234953,
},
["Indumentária: Armadura Encadeada do Gladiador Malévolo"] = {
234954,
},
["Varinha da Dissipação"] = {
234966,
},
["Marcar Missão de Rastreamento"] = {
346867,
},
["Proteção Férrea"] = {
235003,
},
["Preço do Progresso"] = {
235011,
},
["Melão-colia"] = {
235015,
},
["Furúnculo Fermentoso"] = {
235017,
},
["Iniciativa do Assassino do Mestre"] = {
235022,
},
["Carinho de X'oni"] = {
235039,
},
["Capacitor do Imperador"] = {
235053,
},
["Fortalecimento"] = {
278427,
},
["Arsenal: Armas do Gladiador Malévolo"] = {
235129,
},
["Arsenal: Armas do Gladiador Tirano"] = {
235134,
235135,
},
["Arsenal: Armas do Gladiador Orgulhoso"] = {
235137,
235141,
},
["Arsenal: Armas do Gladiador Atroz"] = {
235142,
235144,
},
["Renascimento do Ódio de Arquimonde"] = {
235169,
},
["Tempo de Gelo"] = {
235227,
},
["Esporógino"] = {
235258,
},
["Trufa Pungente"] = {
235260,
1232260,
},
["Vitalo Fúngico"] = {
235265,
},
["Touca"] = {
235269,
},
["Espiral da Gravidade"] = {
235273,
},
["Saco de Esporos Curativos"] = {
235292,
},
["Bigorna e Cajado"] = {
235300,
},
["Evocar Conchita"] = {
364255,
},
["Espírito da Chama das Trevas"] = {
235524,
337541,
},
["Marcha da Morte"] = {
235556,
},
["Hemostasia da Cranioflora"] = {
235558,
},
["Cavalgar Brutamontes"] = {
235570,
},
["Coração Gelado"] = {
235592,
},
["Âmago Gélido da Consorte"] = {
235605,
},
["Estabilizador Giroscópico Ver. 2.0"] = {
235691,
},
["Marca do Mestre"] = {
235695,
235699,
235703,
},
["Marca do Versátil"] = {
235696,
235700,
235704,
},
["Marca do Veloz"] = {
235697,
235701,
235705,
},
["Marca do Letal"] = {
235698,
235702,
235706,
},
["Abrigo de Rin"] = {
235719,
281301,
},
["Dragonas da Obediência"] = {
235721,
},
["Dádiva do Construtor"] = {
235731,
},
["Racha-cucas Sob Medida"] = {
235753,
},
["Racha-cucas Rústicos"] = {
235754,
},
["Racha-cucas Encadeados"] = {
235755,
},
["Racha-cucas Pesados"] = {
235756,
},
["Tolo Apaixonado Resistente"] = {
235759,
},
["Arraia de Mana Negresporo"] = {
235764,
},
["Bateria de Demólitus Recarregável"] = {
235775,
},
["Dádiva do Dono de Zoológico"] = {
235794,
},
["Tecido de Ignição Pirotéxica"] = {
235940,
},
["Visão do Futuro de Velen"] = {
235966,
},
["Anseio Ardente de Kil'jaeden"] = {
235991,
236062,
},
["Das Cinzas ao Pó"] = {
236106,
},
["Colher e Plantar"] = {
236114,
281494,
},
["Aulas de Espaço-tempo"] = {
236174,
281496,
},
["Lealdade do Arauto do Despertar"] = {
236199,
281495,
},
["Apodrecimento d'Alma"] = {
440348,
},
["Lava-iaque Portátil"] = {
236284,
},
["Tonhão Gronntesco"] = {
236285,
},
["Avental de Osso do Açougueiro"] = {
236447,
},
["Frases Trocadilhescas de Coração de Carvalho"] = {
236478,
},
["Descobrir uma História de Odyn"] = {
236495,
},
["Descobrir Uma História dos Valarjares"] = {
236508,
},
["Zuks Exterminatus"] = {
236545,
},
["7.2 Class Hall - Maximillian - Aqcuisition - Kickoff - Pickup Item"] = {
236779,
},
["Choque do Trovão"] = {
285469,
},
["Dragonetinho da Revoada Sangrenta"] = {
237250,
},
["Dragonetinho Ninhálgida"] = {
237251,
},
["Dragonetinho Prolevil"] = {
237252,
},
["Catador das Dunas"] = {
237286,
},
["Hiena Alabastrina"] = {
237287,
},
["Rédeas da Hiena de Guerra de Ônix"] = {
237288,
},
["Tremeluzir"] = {
1272852,
},
["Indumentária: Armadura de Seda do Combatente Víndice"] = {
237402,
237404,
},
["Indumentária: Conjunto em Escamas do Combatente Víndice"] = {
237405,
237406,
},
["Indumentária: Armadura de Cetim do Combatente Víndice"] = {
237407,
237408,
},
["Indumentária: Armadura de Cota Anilhada do Combatente Víndice"] = {
237409,
237410,
},
["Indumentária: Conjunto de Placa do Combatente Víndice"] = {
237411,
237412,
},
["Indumentária: Armadura de Couro do Combatente Víndice"] = {
237413,
237414,
},
["Indumentária: Armadura de Pele de Ferro do Combatente Víndice"] = {
237415,
237416,
},
["Indumentária: Armadura de Tramavil do Combatente Víndice"] = {
237417,
237418,
},
["Indumentária: Conjunto de Medoplaca do Combatente Víndice"] = {
237419,
237420,
},
["Indumentária: Armadura de Couro de Dragão do Combatente Víndice"] = {
237421,
237422,
},
["Indumentária: Armadura Encadeada do Combatente Víndice"] = {
237423,
237424,
},
["Indumentária: Armadura de Tramavil do Gladiador Víndice"] = {
237425,
237426,
},
["Indumentária: Armadura de Cetim do Gladiador Víndice"] = {
237427,
237428,
},
["Indumentária: Armadura de Seda do Gladiador Víndice"] = {
237429,
237430,
},
["Indumentária: Armadura de Couro do Gladiador Víndice"] = {
237431,
237432,
},
["Indumentária: Armadura de Pele de Ferro do Gladiador Víndice"] = {
237433,
237434,
},
["Indumentária: Armadura de Couro de Dragão do Gladiador Víndice"] = {
237435,
237436,
},
["Indumentária: Armadura Encadeada do Gladiador Víndice"] = {
237437,
237438,
},
["Indumentária: Armadura de Cota Anilhada do Gladiador Víndice"] = {
237439,
237440,
},
["Indumentária: Conjunto em Escamas do Gladiador Víndice"] = {
237441,
237442,
},
["Indumentária: Conjunto de Medoplaca do Gladiador Víndice"] = {
237443,
237444,
},
["Indumentária: Conjunto de Placa do Gladiador Víndice"] = {
237445,
237446,
},
["Indumentária: Armadura de Tecido do Combatente Destemido"] = {
237451,
237452,
},
["Indumentária: Conjunto de Placa do Combatente Destemido"] = {
237455,
237456,
},
["Indumentária: Armadura de Couro do Combatente Destemido"] = {
237457,
237458,
},
["Indumentária: Armadura de Malha do Combatente Destemido"] = {
237467,
237468,
},
["Indumentária: Armadura de Tramavil do Gladiador Destemido"] = {
237469,
237470,
},
["Indumentária: Armadura de Cetim do Gladiador Destemido"] = {
237471,
237472,
},
["Indumentária: Armadura de Seda do Gladiador Destemido"] = {
237473,
237474,
},
["Indumentária: Armadura de Couro do Gladiador Destemido"] = {
237475,
237476,
},
["Indumentária: Armadura de Pele de Ferro do Gladiador Destemido"] = {
237477,
237478,
},
["Indumentária: Armadura de Couro de Dragão do Gladiador Destemido"] = {
237479,
237480,
},
["Indumentária: Armadura Encadeada do Gladiador Destemido"] = {
237481,
237482,
},
["Indumentária: Armadura de Cota Anilhada do Gladiador Destemido"] = {
237483,
237484,
},
["Indumentária: Conjunto em Escamas do Gladiador Destemido"] = {
237485,
237486,
},
["Indumentária: Conjunto de Medoplaca do Gladiador Destemido"] = {
237487,
237488,
},
["Indumentária: Conjunto de Placa do Gladiador Destemido"] = {
237489,
237490,
},
["Indumentária: Armadura de Tramavil do Gladiador Destemido de Elite"] = {
237491,
237492,
},
["Indumentária: Armadura de Cetim do Gladiador Destemido de Elite"] = {
237493,
237494,
},
["Indumentária: Armadura de Seda do Gladiador Destemido de Elite"] = {
237495,
237496,
},
["Indumentária: Armadura de Couro do Gladiador Destemido de Elite"] = {
237497,
237498,
},
["Indumentária: Armadura de Pele de Ferro do Gladiador Destemido de Elite"] = {
237499,
237500,
},
["Indumentária: Armadura de Couro de Dragão do Gladiador Destemido de Elite"] = {
237501,
237502,
},
["Indumentária: Armadura Encadeada do Gladiador Destemido de Elite"] = {
237503,
237504,
},
["Indumentária: Armadura de Cota Anilhada do Gladiador Destemido de Elite"] = {
237505,
237506,
},
["Indumentária: Conjunto em Escamas do Gladiador Destemido de Elite"] = {
237507,
237508,
},
["Indumentária: Conjunto de Medoplaca do Gladiador Destemido de Elite"] = {
237509,
237510,
},
["Indumentária: Conjunto de Placa do Gladiador Destemido de Elite"] = {
237511,
237512,
},
["Indumentária: Armadura de Pelevil do Gladiador Destemido de Elite"] = {
237513,
237514,
},
["Indumentária: Armadura de Tramavil do Gladiador Víndice de Elite"] = {
237515,
237516,
},
["Indumentária: Armadura de Cetim do Gladiador Víndice de Elite"] = {
237517,
237518,
},
["Indumentária: Armadura de Seda do Gladiador Víndice de Elite"] = {
237519,
237520,
},
["Indumentária: Armadura de Couro do Gladiador Víndice de Elite"] = {
237521,
237522,
},
["Indumentária: Armadura de Pele de Ferro do Gladiador Víndice de Elite"] = {
237523,
237524,
},
["Indumentária: Armadura de Couro de Dragão do Gladiador Víndice de Elite"] = {
237525,
237526,
},
["Indumentária: Armadura Encadeada do Gladiador Víndice de Elite"] = {
237527,
237528,
},
["Indumentária: Armadura de Cota Anilhada do Gladiador Víndice de Elite"] = {
237529,
237530,
},
["Indumentária: Conjunto em Escamas do Gladiador Víndice de Elite"] = {
237531,
237532,
},
["Indumentária: Conjunto de Medoplaca do Gladiador Víndice de Elite"] = {
237533,
237534,
},
["Indumentária: Conjunto de Placa do Gladiador Víndice de Elite"] = {
237535,
237536,
},
["Indumentária: Armadura de Pelevil do Gladiador Víndice de Elite"] = {
237537,
237538,
},
["Indumentária: Armadura de Pelevil do Combatente Víndice de Elite"] = {
237539,
237540,
},
["Indumentária: Armadura de Pelevil do Gladiador Víndice"] = {
237541,
237542,
},
["Indumentária: Armadura de Pelevil do Gladiador Destemido"] = {
237545,
237546,
},
["Runa Vantus: Avatar Caído"] = {
237820,
},
["Runa Vantus: Goroth"] = {
237821,
},
["Runa Vantus: Irmãs da Lua"] = {
237822,
},
["Runa Vantus: Donzela da Vigilância"] = {
237823,
},
["Runa Vantus: Harjatan"] = {
237824,
},
["Runa Vantus: Kil'jaeden"] = {
237825,
},
["Runa Vantus: Senhora Sassz'ine"] = {
237826,
},
["Runa Vantus: O Anfitrião Desolado"] = {
237827,
},
["Runa Vantus: Inquisição Demoníaca"] = {
237828,
},
["Poção de Cura Valorosa"] = {
237875,
},
["Poção de Armadura Valorosa"] = {
237876,
},
["Precisão do Carrasco"] = {
272866,
},
["Criar Item"] = {
238151,
238153,
238154,
238155,
238156,
238157,
238158,
238159,
238160,
238161,
238162,
238163,
238164,
238165,
238166,
238167,
238168,
238169,
238170,
238171,
238172,
238173,
238174,
238175,
238176,
238177,
238178,
238179,
238180,
238181,
238182,
238183,
238184,
238185,
238186,
238187,
238188,
238189,
238190,
238191,
238192,
238193,
238194,
238195,
238196,
238197,
238198,
238199,
238200,
238201,
238202,
238203,
238204,
238205,
238206,
238207,
238208,
238209,
238210,
238211,
238212,
238213,
238214,
238219,
238220,
238221,
238222,
238227,
238228,
238229,
238230,
238231,
238232,
238236,
238237,
238238,
238239,
238242,
238243,
238254,
238255,
238256,
238257,
238258,
238259,
238260,
238261,
238262,
238263,
238264,
238265,
238266,
238267,
238268,
238269,
238270,
238271,
238272,
238273,
238274,
238275,
238276,
238277,
238279,
238281,
238282,
238283,
238284,
238285,
238286,
238287,
238288,
238289,
238292,
238296,
238297,
238298,
239581,
239583,
239584,
239586,
239587,
239589,
239590,
239591,
239592,
239596,
239597,
239598,
239599,
239600,
239601,
239602,
239603,
239604,
239605,
239606,
239607,
239608,
239609,
239610,
239611,
239612,
239613,
239614,
239615,
239616,
239617,
239618,
239619,
239620,
239621,
239622,
243727,
243728,
243729,
243730,
243731,
243732,
243733,
243734,
243735,
243736,
243738,
243740,
243741,
243742,
243743,
243744,
243745,
243746,
244352,
244353,
244354,
244355,
244356,
244357,
244358,
244359,
244360,
244363,
244365,
244367,
244369,
244370,
244372,
244374,
244375,
244376,
244377,
244378,
244379,
244423,
244424,
244425,
244426,
244427,
244428,
244429,
244430,
244431,
244432,
244434,
244435,
244436,
244437,
244438,
449788,
},
["Test Insignia"] = {
238308,
},
["Corcel Iracundo de Enxofre do Senhor do Éter"] = {
238452,
},
["Corcel Iracundo Amaldiçoado do Senhor do Éter"] = {
238454,
},
["Medolita"] = {
238498,
},
["Farpas Vis"] = {
238524,
},
["Engraxando as Engrenagens"] = {
238534,
},
["Runa Vantus: Tumba de Sargeras"] = {
238555,
238577,
238578,
238579,
},
["Saque IAQ"] = {
238640,
},
["Indumentária: Armadura de Tramavil do Gladiador Cataclísmico"] = {
238704,
},
["Indumentária: Armadura de Cetim do Gladiador Cataclísmico"] = {
238706,
},
["Indumentária: Armadura de Seda do Gladiador Cataclísmico"] = {
238708,
},
["Indumentária: Armadura de Couro do Gladiador Cataclísmico"] = {
238710,
},
["Indumentária: Armadura de Couro de Dragão do Gladiador Cataclísmico"] = {
238712,
},
["Indumentária: Armadura Encadeada do Gladiador Cataclísmico"] = {
238714,
},
["Indumentária: Armadura de Cota Anilhada do Gladiador Cataclísmico"] = {
238716,
},
["Indumentária: Conjunto em Escamas do Gladiador Cataclísmico"] = {
238718,
},
["Indumentária: Conjunto de Medoplaca do Gladiador Cataclísmico"] = {
238720,
},
["Indumentária: Conjunto de Placa do Gladiador Cataclísmico"] = {
238722,
},
["Indumentária: Armadura de Tramavil do Gladiador Cataclísmico de Elite"] = {
238724,
},
["Indumentária: Armadura de Cetim do Gladiador Cataclísmico de Elite"] = {
238726,
},
["Indumentária: Armadura de Seda do Gladiador Cataclísmico de Elite"] = {
238728,
},
["Indumentária: Armadura de Couro do Gladiador Cataclísmico de Elite"] = {
238730,
},
["Indumentária: Armadura de Couro de Dragão do Gladiador Cataclísmico de Elite"] = {
238732,
},
["Indumentária: Armadura Encadeada do Gladiador Cataclísmico de Elite"] = {
238734,
},
["Indumentária: Armadura de Cota Anilhada do Gladiador Cataclísmico de Elite"] = {
238736,
},
["Indumentária: Conjunto em Escamas do Gladiador Cataclísmico de Elite"] = {
238738,
},
["Indumentária: Conjunto de Medoplaca do Gladiador Cataclísmico de Elite"] = {
238740,
},
["Indumentária: Conjunto de Placa do Gladiador Cataclísmico de Elite"] = {
238742,
},
["Indumentária: Armadura de Tramavil do Gladiador Inclemente"] = {
238744,
},
["Indumentária: Armadura de Cetim do Gladiador Inclemente"] = {
238746,
},
["Indumentária: Armadura de Seda do Gladiador Inclemente"] = {
238748,
},
["Indumentária: Armadura de Couro do Gladiador Inclemente"] = {
238750,
},
["Indumentária: Armadura de Couro de Dragão do Gladiador Inclemente"] = {
238752,
},
["Indumentária: Armadura Encadeada do Gladiador Inclemente"] = {
238754,
},
["Indumentária: Armadura de Cota Anilhada do Gladiador Inclemente"] = {
238756,
},
["Indumentária: Conjunto em Escamas do Gladiador Inclemente"] = {
238758,
},
["Indumentária: Conjunto de Medoplaca do Gladiador Inclemente"] = {
238760,
},
["Indumentária: Conjunto de Placa do Gladiador Inclemente"] = {
238762,
},
["Indumentária: Armadura de Tramavil do Gladiador Inclemente de Elite"] = {
238764,
},
["Indumentária: Armadura de Cetim do Gladiador Inclemente de Elite"] = {
238766,
},
["Indumentária: Armadura de Seda do Gladiador Inclemente de Elite"] = {
238768,
},
["Indumentária: Armadura de Couro do Gladiador Inclemente de Elite"] = {
238770,
},
["Indumentária: Armadura de Couro de Dragão do Gladiador Inclemente de Elite"] = {
238772,
},
["Indumentária: Armadura Encadeada do Gladiador Inclemente de Elite"] = {
238774,
},
["Indumentária: Armadura de Cota Anilhada do Gladiador Inclemente de Elite"] = {
238776,
},
["Indumentária: Conjunto em Escamas do Gladiador Inclemente de Elite"] = {
238778,
},
["Indumentária: Armadura de Couro de Dragão do Gladiador Brutal"] = {
238948,
},
["Indumentária: Conjunto de Medoplaca do Gladiador Inclemente de Elite"] = {
238780,
},
["Indumentária: Conjunto de Placa do Gladiador Inclemente de Elite"] = {
238782,
},
["Indumentária: Armadura de Tramavil do Gladiador Cruel"] = {
238784,
},
["Indumentária: Armadura de Cetim do Gladiador Cruel"] = {
238786,
},
["Indumentária: Armadura de Seda do Gladiador Cruel"] = {
238788,
},
["Indumentária: Armadura de Couro do Gladiador Cruel"] = {
238790,
},
["Indumentária: Armadura de Couro de Dragão do Gladiador Cruel"] = {
238792,
},
["Indumentária: Armadura Encadeada do Gladiador Cruel"] = {
238794,
},
["Indumentária: Armadura de Cota Anilhada do Gladiador Cruel"] = {
238796,
},
["Indumentária: Conjunto em Escamas do Gladiador Cruel"] = {
238798,
},
["Indumentária: Conjunto de Medoplaca do Gladiador Cruel"] = {
238800,
},
["Indumentária: Conjunto de Placa do Gladiador Cruel"] = {
238802,
},
["Indumentária: Armadura de Tramavil do Gladiador Sedento de Sangue"] = {
238804,
},
["Indumentária: Armadura de Cetim do Gladiador Sedento de Sangue"] = {
238806,
},
["Indumentária: Armadura de Seda do Gladiador Sedento de Sangue"] = {
238808,
},
["Indumentária: Armadura de Couro do Gladiador Sedento de Sangue"] = {
238810,
},
["Indumentária: Armadura de Couro de Dragão do Gladiador Sedento de Sangue"] = {
238812,
},
["Indumentária: Armadura Encadeada do Gladiador Sedento de Sangue"] = {
238814,
},
["Indumentária: Armadura de Cota Anilhada do Gladiador Sedento de Sangue"] = {
238816,
},
["Indumentária: Conjunto em Escamas do Gladiador Sedento de Sangue"] = {
238818,
},
["Indumentária: Conjunto de Medoplaca do Gladiador Sedento de Sangue"] = {
238820,
},
["Indumentária: Conjunto de Placa do Gladiador Sedento de Sangue"] = {
238822,
},
["Indumentária: Armadura de Tramavil do Gladiador Colérico"] = {
238824,
},
["Indumentária: Armadura de Cetim do Gladiador Colérico"] = {
238826,
},
["Indumentária: Armadura de Seda do Gladiador Colérico"] = {
238828,
},
["Indumentária: Armadura de Couro do Gladiador Colérico"] = {
238830,
},
["Indumentária: Armadura de Couro de Dragão do Gladiador Colérico"] = {
238832,
},
["Indumentária: Armadura Encadeada do Gladiador Colérico"] = {
238834,
},
["Indumentária: Armadura de Cota Anilhada do Gladiador Colérico"] = {
238836,
},
["Indumentária: Armadura em Escamas do Gladiador Colérico"] = {
238838,
},
["Indumentária: Armadura de Medoplaca do Gladiador Colérico"] = {
238840,
},
["Indumentária: Armadura de Placa do Gladiador Colérico"] = {
238842,
},
["Indumentária: Armadura de Tramavil do Gladiador Implacável"] = {
238844,
},
["Indumentária: Armadura de Cetim do Gladiador Implacável"] = {
238846,
},
["Indumentária: Armadura de Seda do Gladiador Implacável"] = {
238848,
},
["Indumentária: Armadura de Couro do Gladiador Implacável"] = {
238850,
},
["Indumentária: Armadura de Couro de Dragão do Gladiador Implacável"] = {
238852,
},
["Indumentária: Armadura Encadeada do Gladiador Implacável"] = {
238854,
},
["Indumentária: Armadura de Cota Anilhada do Gladiador Implacável"] = {
238856,
},
["Indumentária: Armadura em Escamas do Gladiador Implacável"] = {
238858,
},
["Indumentária: Armadura de Medoplaca do Gladiador Implacável"] = {
238860,
},
["Indumentária: Armadura de Placa do Gladiador Implacável"] = {
238862,
},
["Indumentária: Armadura de Tramavil do Gladiador Furioso"] = {
238864,
},
["Indumentária: Armadura de Cetim do Gladiador Furioso"] = {
238866,
},
["Indumentária: Armadura de Seda do Gladiador Furioso"] = {
238868,
},
["Indumentária: Armadura de Couro do Gladiador Furioso"] = {
238870,
},
["Indumentária: Armadura de Couro de Dragão do Gladiador Furioso"] = {
238872,
},
["Indumentária: Armadura Encadeada do Gladiador Furioso"] = {
238874,
},
["Indumentária: Armadura de Cota Anilhada do Gladiador Furioso"] = {
238876,
},
["Indumentária: Armadura em Escamas do Gladiador Furioso"] = {
238878,
},
["Indumentária: Armadura de Medoplaca do Gladiador Furioso"] = {
238880,
},
["Indumentária: Armadura de Placa do Gladiador Furioso"] = {
238882,
},
["Indumentária: Armadura de Tramavil do Gladiador Mortal"] = {
238884,
},
["Indumentária: Armadura de Cetim do Gladiador Mortal"] = {
238886,
},
["Indumentária: Armadura de Seda do Gladiador Mortal"] = {
238888,
},
["Indumentária: Armadura de Couro do Gladiador Mortal"] = {
238890,
},
["Indumentária: Armadura de Couro de Dragão do Gladiador Mortal"] = {
238892,
},
["Indumentária: Armadura Encadeada do Gladiador Mortal"] = {
238894,
},
["Indumentária: Armadura de Cota Anilhada do Gladiador Mortal"] = {
238896,
},
["Indumentária: Armadura em Escamas do Gladiador Mortal"] = {
238898,
},
["Indumentária: Armadura de Medoplaca do Gladiador Mortal"] = {
238900,
},
["Indumentária: Armadura de Placa do Gladiador Mortal"] = {
238902,
},
["Indumentária: Armadura de Tramavil do Gladiador Odioso"] = {
238904,
},
["Indumentária: Armadura de Cetim do Gladiador Odioso"] = {
238906,
},
["Indumentária: Armadura de Seda do Gladiador Odioso"] = {
238908,
},
["Indumentária: Armadura de Couro do Gladiador Odioso"] = {
238910,
},
["Indumentária: Armadura de Couro de Dragão do Gladiador Odioso"] = {
238912,
},
["Indumentária: Armadura Encadeada do Gladiador Odioso"] = {
238914,
},
["Indumentária: Armadura de Cota Anilhada do Gladiador Odioso"] = {
238916,
},
["Indumentária: Armadura em Escamas do Gladiador Odioso"] = {
238918,
},
["Indumentária: Armadura de Medoplaca do Gladiador Odioso"] = {
238920,
},
["Indumentária: Armadura de Placa do Gladiador Odioso"] = {
238922,
},
["Indumentária: Armadura de Tramavil do Gladiador Selvagem"] = {
238924,
},
["Indumentária: Armadura de Cetim do Gladiador Selvagem"] = {
238926,
},
["Indumentária: Armadura de Seda do Gladiador Selvagem"] = {
238928,
},
["Indumentária: Armadura de Couro do Gladiador Selvagem"] = {
238930,
},
["Indumentária: Armadura de Couro de Dragão do Gladiador Selvagem"] = {
238932,
},
["Indumentária: Armadura Encadeada do Gladiador Selvagem"] = {
238934,
},
["Indumentária: Armadura de Cota Anilhada do Gladiador Selvagem"] = {
238936,
},
["Indumentária: Armadura em Escamas do Gladiador Selvagem"] = {
238938,
},
["Indumentária: Armadura de Medoplaca do Gladiador Selvagem"] = {
238940,
},
["Indumentária: Armadura de Placa do Gladiador Selvagem"] = {
238942,
},
["Indumentária: Armadura de Tramavil do Gladiador Brutal"] = {
238944,
},
["Indumentária: Armadura de Cetim do Gladiador Brutal"] = {
238945,
},
["Indumentária: Armadura de Seda do Gladiador Brutal"] = {
238946,
},
["Indumentária: Armadura de Couro do Gladiador Brutal"] = {
238947,
},
["Indumentária: Armadura Encadeada do Gladiador Brutal"] = {
238949,
},
["Indumentária: Armadura de Cota Anilhada do Gladiador Brutal"] = {
238950,
},
["Indumentária: Armadura em Escamas do Gladiador Brutal"] = {
238951,
},
["Indumentária: Armadura de Medoplaca do Gladiador Brutal"] = {
238952,
},
["Indumentária: Armadura de Placa do Gladiador Brutal"] = {
238953,
},
["Indumentária: Armadura de Tramavil do Gladiador Vingativo"] = {
238954,
},
["Indumentária: Armadura de Cetim do Gladiador Vingativo"] = {
238955,
},
["Indumentária: Armadura de Seda do Gladiador Vingativo"] = {
238956,
},
["Indumentária: Armadura de Couro do Gladiador Vingativo"] = {
238957,
},
["Indumentária: Armadura de Couro de Dragão do Gladiador Vingativo"] = {
238958,
},
["Indumentária: Armadura Encadeada do Gladiador Vingativo"] = {
238959,
},
["Indumentária: Armadura de Cota Anilhada do Gladiador Vingativo"] = {
238960,
},
["Indumentária: Armadura em Escamas do Gladiador Vingativo"] = {
238961,
},
["Indumentária: Armadura de Medoplaca do Gladiador Vingativo"] = {
238962,
},
["Indumentária: Armadura de Placa do Gladiador Vingativo"] = {
238963,
},
["Indumentária: Armadura de Tramavil do Gladiador Impiedoso"] = {
238964,
},
["Indumentária: Armadura de Cetim do Gladiador Impiedoso"] = {
238965,
},
["Indumentária: Armadura de Seda do Gladiador Impiedoso"] = {
238966,
},
["Indumentária: Armadura de Couro do Gladiador Impiedoso"] = {
238967,
},
["Indumentária: Armadura de Couro de Dragão do Gladiador Impiedoso"] = {
238968,
},
["Indumentária: Armadura Encadeada do Gladiador Impiedoso"] = {
238969,
},
["Indumentária: Armadura de Cota Anilhada do Gladiador Impiedoso"] = {
238970,
},
["Indumentária: Armadura em Escamas do Gladiador Impiedoso"] = {
238971,
},
["Indumentária: Armadura de Medoplaca do Gladiador Impiedoso"] = {
238972,
},
["Indumentária: Armadura de Placa do Gladiador Impiedoso"] = {
238973,
},
["Indumentária: Armadura de Tramavil do Gladiador"] = {
238974,
},
["Indumentária: Armadura de Cetim do Gladiador"] = {
238975,
},
["Indumentária: Armadura de Seda do Gladiador"] = {
238976,
},
["Indumentária: Armadura de Couro do Gladiador"] = {
238977,
},
["Indumentária: Armadura de Couro de Dragão do Gladiador"] = {
238978,
},
["Indumentária: Armadura Encadeada do Gladiador"] = {
238979,
},
["Indumentária: Armadura de Cota Anilhada do Gladiador"] = {
238980,
},
["Indumentária: Armadura em Escamas do Gladiador"] = {
238981,
},
["Indumentária: Armadura de Medoplaca do Gladiador"] = {
238982,
},
["Indumentária: Armadura de Placa do Gladiador"] = {
238983,
},
["Mecatraje Forjado a Luz"] = {
239013,
},
["Arsenal: Armas do Gladiador"] = {
239038,
},
["Arsenal: Armas do Gladiador Impiedoso"] = {
239039,
},
["Arsenal: Armas do Gladiador Vingativo"] = {
239040,
},
["Arsenal: Armas do Gladiador Brutal"] = {
239041,
},
["Arsenal: Armas do Gladiador Selvagem"] = {
239043,
},
["Crolusco de Obsidiana"] = {
239049,
},
["Extraindo"] = {
239181,
239183,
239195,
},
["Descosturando"] = {
239184,
239186,
},
["Tingindo"] = {
239185,
},
["Consertando"] = {
239187,
239189,
250209,
333306,
333690,
404322,
},
["Polindo"] = {
239188,
258630,
},
["Desmontando"] = {
239190,
239194,
},
["Forjaria de Martelos"] = {
239191,
239192,
239193,
},
["Untando"] = {
239196,
},
["Costurando"] = {
239197,
},
["Refúgio Eterno da Sentinela"] = {
241331,
},
["Poleiro da Vigilância"] = {
241332,
},
["Coragem Incessante de Rethu"] = {
241330,
},
["Conjurar Guia de Visão"] = {
239466,
},
["Libertar Seu Espírito"] = {
239475,
},
["Ingredientes Preparados"] = {
239550,
},
["Tanque de Guerra Qiraji Azul"] = {
239766,
},
["Tanque de Guerra Qiraji Vermelho"] = {
239767,
},
["Asas de Morcevil Esfarrapadas"] = {
239826,
},
["Vara de Salto dos Hozens"] = {
239905,
},
["Insígnia da Queda da Legião"] = {
240039,
1249740,
},
["Criar Estelatrama e Umbratrama"] = {
240094,
},
["Portal da Dominação"] = {
240123,
},
["Curando Ferimentos"] = {
240165,
342600,
},
["Criar Pelego Tocado por Fogo-fátuo"] = {
240220,
},
["Capturar Coruja"] = {
240257,
},
["Orbe da Sedutora Vil"] = {
240268,
},
["Grimório do Súcubo das Sombras"] = {
240271,
240272,
},
["Espírito do Pai das Corujas Capturado"] = {
240284,
},
["Portal da Dominação Maior"] = {
240297,
},
["Evocar Than'otalion"] = {
240298,
},
["Portal da Tempestade de Fogo"] = {
240299,
},
["Portal da Tempestade de Fogo Maior"] = {
240300,
},
["Evocar Skulguloth"] = {
240301,
},
["Portal da Chacina"] = {
240302,
},
["Portal da Chacina Maior"] = {
240303,
},
["Evocar General Xillious"] = {
240304,
},
["Portal da Fera de Guerra"] = {
240305,
},
["Portal da Fera de Guerra Maior"] = {
240306,
},
["Evocar An'thyna"] = {
240307,
},
["Portal da Engenharia"] = {
240308,
},
["Portal da Engenharia Maior"] = {
240309,
},
["Evocar Obliterador Vil"] = {
240310,
},
["Portal do Tormento"] = {
240311,
},
["Portal do Tormento Maior"] = {
240312,
},
["Evocar Illisthyndria"] = {
240313,
},
["Criar Martelo dos Heróis Esquecidos"] = {
240353,
},
["Criar Escama Guardiã Primeva"] = {
240386,
},
["Faiscante"] = {
245987,
},
["Identificar Lendário"] = {
240485,
240487,
240508,
240509,
240510,
240511,
240512,
240513,
240514,
240515,
240516,
240518,
},
["Sorte-sim do Fu Tum"] = {
240713,
},
["Torso dos Antecedentes"] = {
240716,
},
["Luvas dos Antecedentes"] = {
240717,
},
["Elmo dos Antecedentes"] = {
240718,
},
["Perneiras dos Antecedentes"] = {
240719,
},
["Omoplatas dos Antecedentes"] = {
240720,
},
["Manto dos Antecedentes"] = {
240721,
},
["Ban-Fu, Filhote de Ban-Lu"] = {
240794,
},
["Cocuruto de Demônio"] = {
240801,
},
["Totem Flutuante"] = {
240802,
},
["Elmo de Madeira Entalhado"] = {
240803,
},
["Réplica de Gôndola"] = {
240804,
},
["Face da Floresta"] = {
240806,
},
["Aplicador de Mangual"] = {
240856,
240863,
},
["Crescimento Vil"] = {
240924,
},
["Sangrataque"] = {
240936,
},
["A Dicotomia da Noite"] = {
241334,
},
["7.2 Broken Shore - Buildings - Command Center - Buff - Follower Token - Tracking Quest"] = {
241421,
},
["Para Argus!"] = {
241454,
},
["Arsenal: Armas do Gladiador Cataclísmico"] = {
241527,
},
["Arsenal: Armas do Gladiador Mortal"] = {
241528,
},
["Arsenal: Armas do Gladiador Furioso"] = {
241529,
},
["Arsenal: Armas do Gladiador Odioso"] = {
241530,
},
["Arsenal: Armas do Gladiador Implacável"] = {
241531,
},
["Arsenal: Armas do Gladiador Inclemente"] = {
241532,
},
["Arsenal: Armas do Gladiador Cruel"] = {
241533,
},
["Arsenal: Armas do Gladiador Colérico"] = {
241534,
},
["Absorver Conhecimento Ancestral"] = {
241567,
},
["Pedra d'Água"] = {
241710,
},
["Visão Amaldiçoada"] = {
279058,
},
["Usando o Simulador de Invasão da Legião"] = {
241968,
},
["Tocha de Cremação"] = {
241992,
250353,
},
["Filho de Skória"] = {
242047,
},
["7.2 Follower Equipment - All - Legendary - Order Hall Resources Artifact Power"] = {
242121,
},
["7.2 Follower Equipment - All - Legendary - Success Chance Bonus vs Hazard"] = {
242122,
},
["7.2 Follower Equipment - All - Legendary - Success Chance Bonus vs Minions"] = {
242123,
},
["7.2 Follower Equipment - All - Legendary - Success Chance Bonus vs Spells"] = {
242124,
},
["7.2 Follower Equipment - All - Legendary - Success Chance Mission Duration"] = {
242125,
},
["7.2 Follower Equipment - All - Legendary - World Quest Gold Artifact Power"] = {
242126,
},
["7.2 Follower Equipment - All - Legendary - World Quest Gold Order Hall Resources"] = {
242128,
},
["7.2 Follower Equipment - Warrior - Purple - Troop Affinity C"] = {
242131,
},
["7.2 Follower Equipment - Warlock - Purple - Troop Affinity C"] = {
242132,
},
["7.2 Follower Equipment - Shaman - Purple - Troop Affinity C"] = {
242133,
},
["7.2 Follower Equipment - Rogue - Purple - Troop Affinity C"] = {
242134,
},
["7.2 Follower Equipment - Priest - Purple - Troop Affinity C"] = {
242135,
},
["7.2 Follower Equipment - Paladin - Purple - Troop Affinity C"] = {
242136,
},
["7.2 Follower Equipment - Monk - Purple - Troop Affinity C"] = {
242137,
},
["7.2 Follower Equipment - Mage - Purple - Troop Affinity C"] = {
242138,
},
["7.2 Follower Equipment - Hunter - Purple - Troop Affinity C"] = {
242139,
},
["7.2 Follower Equipment - Druid - Purple - Troop Affinity C"] = {
242140,
},
["7.2 Follower Equipment - Demon Hunter - Purple - Troop Affinity C"] = {
242141,
},
["7.2 Follower Equipment - Death Knight - Purple - Troop Affinity C"] = {
242142,
},
["_JKL - Movement Test - Watcher"] = {
242150,
},
["Afinidade Híbrida"] = {
242155,
},
["Pele Infernal"] = {
242207,
},
["Cinzas Infernais"] = {
242215,
},
["Andarilho das Ruínas Zibelino"] = {
242305,
},
["Consciência Pesada"] = {
242325,
},
["Indumentária: Conjunto de Medoplaca do Gladiador Execrável de Elite"] = {
242408,
242409,
},
["Indumentária: Armadura de Medoplaca do Gladiador Execrável"] = {
242410,
242411,
},
["Indumentária: Armadura de Pelevil do Gladiador Execrável de Elite"] = {
242412,
242413,
},
["Indumentária: Armadura de Pelevil do Gladiador Execrável"] = {
242414,
242415,
},
["Indumentária: Armadura de Couro de Dragão do Gladiador Execrável de Elite"] = {
242416,
242417,
},
["Indumentária: Armadura de Couro de Dragão do Gladiador Execrável"] = {
242418,
242419,
},
["Indumentária: Armadura Encadeada do Gladiador Execrável de Elite"] = {
242420,
242421,
},
["Indumentária: Armadura Encadeada do Gladiador Execrável"] = {
242422,
242423,
},
["Indumentária: Armadura de Seda do Gladiador Execrável de Elite"] = {
242424,
242425,
},
["Indumentária: Armadura de Seda do Gladiador Execrável"] = {
242426,
242427,
},
["Indumentária: Armadura de Pele de Ferro do Gladiador Execrável de Elite"] = {
242428,
242429,
},
["Indumentária: Armadura de Pele de Ferro do Gladiador Execrável"] = {
242430,
242431,
},
["Indumentária: Conjunto em Escamas do Gladiador Execrável de Elite"] = {
242432,
242433,
},
["Indumentária: Conjunto em Escamas do Gladiador Execrável"] = {
242434,
242435,
},
["Indumentária: Armadura de Cetim do Gladiador Execrável de Elite"] = {
242436,
242437,
},
["Indumentária: Armadura de Cetim do Gladiador Execrável"] = {
242438,
242439,
},
["Indumentária: Armadura de Couro do Gladiador Execrável de Elite"] = {
242440,
242441,
},
["Indumentária: Armadura de Couro do Gladiador Execrável"] = {
242442,
242443,
},
["Indumentária: Armadura de Cota Anilhada do Gladiador Execrável de Elite"] = {
242444,
242445,
},
["Indumentária: Armadura de Cota Anilhada do Gladiador Execrável"] = {
242446,
242447,
},
["Indumentária: Armadura de Tramavil do Gladiador Execrável de Elite"] = {
242448,
242449,
},
["Indumentária: Armadura de Tramavil do Gladiador Execrável"] = {
242450,
242451,
},
["Indumentária: Conjunto de Placa do Gladiador Execrável de Elite"] = {
242452,
242453,
},
["Indumentária: Conjunto de Placa do Gladiador Execrável"] = {
242454,
242455,
},
["Abraço Oceânico"] = {
242459,
282788,
},
["Biscoito de Animais"] = {
242473,
},
["Toxina Incessante"] = {
242497,
},
["Indumentária: Conjunto de Medoplaca do Combatente Execrável"] = {
242498,
242499,
},
["Indumentária: Armadura de Pelevil do Combatente Execrável"] = {
242500,
242501,
},
["Indumentária: Armadura de Couro de Dragão do Combatente Execrável"] = {
242502,
242503,
},
["Indumentária: Armadura Encadeada do Combatente Execrável"] = {
242504,
242505,
},
["Indumentária: Armadura de Seda do Combatente Execrável"] = {
242506,
242507,
},
["Indumentária: Armadura de Pele de Ferro do Combatente Execrável"] = {
242508,
242509,
},
["Indumentária: Armadura em Escamas do Combatente Execrável"] = {
242510,
242511,
},
["Indumentária: Armadura de Cetim do Combatente Execrável"] = {
242512,
242513,
},
["Indumentária: Armadura de Couro do Combatente Execrável"] = {
242514,
242515,
},
["Indumentária: Armadura de Cota Anilhada do Combatente Execrável"] = {
242516,
242517,
},
["Indumentária: Armadura de Tramavil do Combatente Execrável"] = {
242518,
242519,
},
["Indumentária: Armadura de Placa do Combatente Execrável"] = {
242520,
242521,
},
["O Horror que Vem de Baixo"] = {
242524,
1234398,
1234399,
1234400,
1234401,
},
["Resgatar Filhotes"] = {
242727,
},
["Combinação do Caos"] = {
242538,
},
["Cálice do Luar"] = {
242541,
},
["Concentração Vil"] = {
242551,
},
["Tempestade de Glaives Umbrais"] = {
242553,
242561,
364271,
},
["Mudança Parcial de Mundo"] = {
242569,
},
["Coruja Espectral"] = {
242570,
},
["Drusa Estiletérea"] = {
242598,
242627,
},
["Insígnia da Queda da Legião Maior"] = {
242603,
},
["Vigor Demoníaco"] = {
242611,
},
["Graça dos Criadores"] = {
242616,
},
["Matriz Purificadora"] = {
242619,
},
["Mão Que Guia"] = {
242622,
248747,
},
["Astúcia do Enganador"] = {
242628,
242629,
},
["Dissipar Manifestação"] = {
242689,
},
["Ilusão: Tirania Demoníaca"] = {
242806,
},
["Chifrancião Altamontês"] = {
242874,
},
["Corcel Onírico Selvagem"] = {
242875,
},
["Hipogrifo Volanuvem"] = {
242881,
},
["Asatempéria Valarjar"] = {
242882,
},
["Raposa de Guerra Cruel"] = {
242896,
242897,
},
["Esporos Transviados"] = {
242916,
},
["Disfarçado"] = {
294043,
306920,
},
["Disco Mágico"] = {
242975,
},
["Vermental do Enigmista"] = {
243025,
},
["Casca Endurecida por Sal"] = {
243055,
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
["Morcevil Órfão"] = {
243136,
},
["Aparência de Guardiã"] = {
243139,
},
["Dragão da Tempestade do Gladiador Demoníaco"] = {
243201,
},
["Pedra-da-lua Crescente"] = {
243208,
},
["Vassourão Furtado"] = {
243209,
},
["Elixir do Maior Demonicídio"] = {
243227,
},
["Meteorito Vil"] = {
243232,
},
["Estandarte da Queda da Legião"] = {
243240,
},
["Estilhaço Dimensional Estranho"] = {
243246,
},
["Evocar Barril de Tapa-olhos"] = {
243248,
},
["Pedra da Ruína"] = {
243265,
},
["13º Aniversário do WoW"] = {
243305,
},
["Fantasia de Trogg"] = {
243317,
},
["Fantasia de Javatusco"] = {
243319,
},
["Fantasia de Yeti Mecânico Pacato"] = {
243321,
},
["Amolar Arma"] = {
322749,
322762,
},
["Atirar Ficha"] = {
243325,
},
["Agrupamento de Guerra"] = {
243327,
},
["Portal: Comando Avançado"] = {
243338,
},
["Arsenal: Armamentos da Lâmina de Ébano"] = {
243366,
},
["Arsenal: Armamentos do Punho de Prata"] = {
243367,
},
["Test Spell 1"] = {
243394,
},
["Mirestela Luminoso"] = {
243512,
},
["Seixo"] = {
243631,
},
["Ur'zul Agrilhoado"] = {
243651,
},
["Diabo Torpe"] = {
243652,
},
["Anjos"] = {
243677,
},
["Compreender Lunisquês"] = {
243697,
},
["Arsenal: Glaives de Guerra de Azzinoth"] = {
243721,
},
["Cataveia Saltador"] = {
243795,
},
["Alimentando..."] = {
243833,
},
["Larva de Carrapatroz"] = {
243902,
},
["REUSE ME"] = {
307198,
},
["Corrupção Insidiosa"] = {
243941,
},
["Tomo da Sanidade Deslindante"] = {
243952,
250998,
},
["Grandioso Pirata"] = {
243955,
},
["Medalhão de Ardenfúria"] = {
243988,
},
["Demolidor Empíreo"] = {
243994,
},
["Calming Wave Override"] = {
243997,
},
["Bastões de Dança Verdes"] = {
244014,
246229,
},
["Bastões de Dança Roxos"] = {
244015,
246228,
},
["Pedra-guia do Profeta"] = {
244018,
},
["Presa Negra Esmeralda"] = {
244034,
},
["Criar Equipamento"] = {
244052,
285433,
},
["Insânia do Traidor"] = {
244066,
},
["Recordação de Tyrande"] = {
244134,
},
["Reforço Aéreo"] = {
244174,
},
["Alimentar Lunisquito"] = {
244188,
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
["Conceder Recursos da Ordem (4000)"] = {
244301,
},
["Jogar Brinquedo"] = {
296983,
356487,
},
["Canhão de Bolso"] = {
244345,
},
["Bênção de Karabor"] = {
244381,
},
["Tricorne"] = {
244440,
},
["Ceifador Mascote 50"] = {
244466,
},
["Antídoto Luósculo"] = {
244493,
244495,
244496,
},
["Q: 47248 Chipped Urn"] = {
244566,
},
["Q: 47248 Weathered"] = {
244567,
},
["Aplicar Bálsamo"] = {
244636,
},
["Pterrorasa Espectral"] = {
244712,
},
["TBC Timewalking RAID Marker"] = {
244735,
},
["Tocha Fulgurante"] = {
244846,
},
["Casca Escorreguenta"] = {
245012,
},
["Alma do Umbralâmina"] = {
245011,
247509,
},
["Portal: Templo Negro"] = {
245173,
},
["Liberando Espírito"] = {
245096,
},
["Q: 47248 Battered"] = {
245214,
},
["Q: 47248 Broken Urn"] = {
245217,
},
["Q: 47248 Dusty Urn"] = {
245220,
},
["Q: 47248 Waterlogged"] = {
245223,
},
["Soulbound - Gee'dae"] = {
245233,
},
["Q: 47248 Ancient Urn"] = {
245313,
},
["Desespero Crescente"] = {
336182,
},
["Pegar Moscaluz"] = {
246096,
},
["Sinal de Navio"] = {
245437,
},
["Forjar Cristal de Alma"] = {
245537,
},
["Moedas de Vento"] = {
245616,
},
["Indumentária: Paramentos Gravados com Mana"] = {
245680,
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
["Persegue-céus de Ventobravo"] = {
245723,
},
["Interceptador de Orgrimmar"] = {
245725,
},
["Emergência de Moda"] = {
245730,
},
["Lanches de Nomi"] = {
245760,
},
["Pergaminho dos Arautos do Caos"] = {
245805,
},
["Apanhador de Pesadelos"] = {
245863,
245865,
},
["Dissipar Ilusão"] = {
351205,
},
["Rutilando Vigorosamente"] = {
245988,
},
["Aplicando Bálsamo"] = {
246085,
376906,
},
["Âncora de Vilardósia"] = {
246098,
247700,
},
["Visões do Presa de Ouro"] = {
263442,
},
["Notas Mortais Ressoantes"] = {
246193,
},
["Eco de Apresentação"] = {
246216,
},
["Fantasia Soberba de Xavius"] = {
246237,
},
["Fantasia de Rabo de Cavalo"] = {
246241,
},
["Fantasia de Cabeça de Cavalo"] = {
246242,
},
["Mostrar Grogue"] = {
246282,
},
["Hearthestação"] = {
246289,
246351,
},
["Bastões de Dança Eternos"] = {
246327,
},
["Página do Diário de Rakera"] = {
246378,
},
["Conjunto de Armas de Brinquedo"] = {
246407,
246413,
},
["Vínculo com o Coração Vil"] = {
248011,
},
["O Presente Perfeito"] = {
246422,
},
["Jogar Baqueta"] = {
246438,
},
["Evocar Reflexão Sinistra"] = {
246461,
},
["Reflexões Sinistras"] = {
246466,
},
["Música"] = {
246479,
246750,
246767,
},
["Reagente de Alquimia Experimental"] = {
246551,
},
["Cápsula de Absorção de Raios"] = {
246554,
},
["Explosivos Militares"] = {
246556,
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
361234,
361235,
404501,
404504,
},
["Mochila-foguete da Cora"] = {
246716,
},
["Atirar Esfera"] = {
246809,
363403,
},
["Reputação com Crona"] = {
246819,
246827,
246828,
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
["Amaldiçoado"] = {
341767,
},
["Glifo de Estilhaços Flutuantes"] = {
246984,
},
["Glifo de Estilhaços Abrasantes"] = {
246982,
},
["Estilhaços Abrasantes"] = {
246981,
},
["Estilhaços Flutuantes"] = {
246983,
},
["Glifo de Estilhaços Vilificados"] = {
246999,
},
["Estilhaços Vilificados"] = {
246998,
},
["Tempo Roubado"] = {
247006,
247007,
},
["Destrancar"] = {
247060,
288658,
292445,
302865,
316387,
316390,
316391,
316392,
316393,
329044,
331656,
331657,
332171,
337509,
362293,
407192,
},
["Sinalizador Sulfúreo"] = {
247063,
},
["Marmota Furtiva"] = {
247123,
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
["Ponto de Pressão"] = {
278577,
},
["Abrindo..."] = {
382212,
},
["Dirigível de Negraluna"] = {
247448,
},
["Macaco Minerador"] = {
247452,
},
["Ratoupeira"] = {
247474,
},
["Alma do Arquidruida"] = {
247503,
247505,
247506,
247507,
247508,
},
["Alma do Senhor da Morte"] = {
247518,
247523,
247524,
247525,
},
["Alma do Matador"] = {
247520,
247521,
247786,
},
["Alma do Mestre da Caça"] = {
247529,
247530,
247531,
247533,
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
["Alma do Grão-lorde"] = {
247566,
247578,
247579,
247580,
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
["Disfarce de Grimpagris"] = {
247642,
247648,
},
["Lágrimas dos Naaru"] = {
247686,
247688,
247690,
247691,
},
["Pedra do Alquimista Astral"] = {
247694,
247695,
247696,
},
["Transmutar: Sarguerita Primeva"] = {
247701,
},
["Peitoral Empirítico"] = {
247710,
247713,
247714,
},
["Sapatilhas de Redução Gravitacional"] = {
247717,
247732,
},
["Gerador de Buraco de Minhoca: Argus"] = {
247744,
},
["Coroa Cósmica Empirítica"] = {
247751,
247754,
247755,
},
["Coroa Profunda Empirítica"] = {
247756,
247757,
247758,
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
["Calções de Teceluma"] = {
247807,
247808,
247809,
},
["Trituração em Massa de Glória-astral"] = {
247861,
},
["Juntar Receita de Culinária"] = {
247875,
},
["Armadilha para Caranguejo"] = {
247876,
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
["Evocar Protodragonete Bronze"] = {
248025,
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
["Último Suspiro do Malte do Trovão"] = {
248044,
},
["Corrupção do Esfolador de Almas"] = {
248066,
},
["Chaos Theory"] = {
248072,
},
["Abraço do Oblívio"] = {
248074,
},
["Adorno de Beemote"] = {
248081,
},
["Ofidioglossia"] = {
248084,
},
["Celeridade dos Correventos"] = {
248087,
281297,
},
["Manto do Predador Oculto"] = {
248089,
},
["Arcane Barrage Procs Arcane Orb"] = {
248098,
},
["Núcleo Infernal Contido"] = {
248099,
},
["Fragmentos Estilhaçados de Sindragosa"] = {
248100,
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
},
["A Coroa Vazia"] = {
248106,
281492,
},
["Maldição da Inquietude"] = {
248107,
281493,
},
["O Primeiro dos Mortos"] = {
248110,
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
["Berserkers Valarjares"] = {
248120,
},
["Evocar Espreitadores do Abismo"] = {
248136,
},
["Luz da Lua Radiante"] = {
248163,
},
["Força de Magma"] = {
248168,
470647,
},
["Garra Fumegante"] = {
248171,
},
["Açougueiro Dracopresa"] = {
248173,
},
["Pergaminho do Inferno"] = {
248193,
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
["Armas do Mestre de Matilha"] = {
248218,
470629,
},
["Âmago do Caos"] = {
248296,
},
["Plataforma de Salto"] = {
361937,
},
["Evocar Draco Bronze Atemporal"] = {
248240,
},
["Soprafogo"] = {
248256,
},
["Punho de Sangue"] = {
248257,
470637,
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
["Evocar Mecatraje Forjado a Luz"] = {
250436,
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
["A Dama de Alabastro"] = {
248295,
},
["Talismã do Profeta"] = {
248345,
252295,
},
["Definir Nível de item"] = {
248384,
248385,
248386,
248387,
254483,
},
["Fogos de Artifício de Comemoração"] = {
308211,
},
["Pergaminho de Ilusão"] = {
248495,
},
["Forma de Gral"] = {
248527,
},
["Melodia do Mar"] = {
289971,
1249457,
},
["Mortalha dos Ecos Arcanos"] = {
248779,
},
["Prototype Gravitational Reduction Slippers - Cover"] = {
248872,
},
["Poção de Potencialização"] = {
248921,
},
["Óleo de Bronzeamento de Enstraa"] = {
248914,
},
["Argus Troop - Recruit Felbroken"] = {
248970,
},
["Argus Troop - Recruit Voidbroken"] = {
248972,
},
["Argus Troop - Recruit Army of the Light"] = {
248974,
},
["Dissipação Fraca"] = {
249115,
},
["Agarrão"] = {
335962,
},
["Micronax"] = {
249870,
},
["Encantamento de Contra-Feitiço"] = {
250023,
},
["Arsenal: Armas Forjadas a Luz"] = {
250032,
},
["Fura-bloqueio"] = {
250091,
},
["Livro dos Mortos"] = {
250092,
},
["Toque de Krag'wa"] = {
250127,
},
["Granada de Azerita"] = {
282553,
282894,
383675,
},
["Pergaminho de Ilusão: Pivete"] = {
250337,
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
["Rompe-terra"] = {
375685,
397639,
397641,
397643,
435018,
435021,
435023,
435025,
},
["Evocar Forjado a Luz"] = {
250531,
},
["Unguento do Chefe"] = {
250647,
},
["Esfera Animada"] = {
255732,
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
["Caos Sorvedouro"] = {
250765,
250896,
},
["Sussurros de L'ura"] = {
250768,
},
["Usar Transmissor Matricial"] = {
250779,
},
["Tentáculo do Caos"] = {
250846,
},
["Poção de Cura Costeira"] = {
250870,
252384,
},
["Poção de Mana Costeira"] = {
250871,
252387,
},
["Poção de Rejuvenescimento Costeira"] = {
250872,
252390,
},
["Poção do Passo Leve"] = {
250878,
252396,
},
["Chamado do Espreitador do Caos"] = {
250908,
250966,
},
["Poção do Ocultamento"] = {
250956,
252402,
},
["Manto dos Antoranos"] = {
251104,
},
["Torso dos Antoranos"] = {
251105,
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
["Poção de Névoa Marinha"] = {
251143,
252399,
},
["Tubarão Fantasma"] = {
251191,
},
["Totem da Traineira"] = {
251211,
},
["Poção de Pele de Aço"] = {
251231,
252336,
},
["Banquete dos Peixes"] = {
251254,
251258,
},
["Chamado de Alimentação da Alpaca"] = {
251267,
},
["Arco do Abutre de Confiança de Sezahjin"] = {
251288,
},
["Evocar Corbyn"] = {
251291,
},
["Esmeralda Telúmina"] = {
251315,
},
["Poção do Sangue Irruptivo"] = {
251316,
252343,
},
["Cajado do Cavernícola Gélido"] = {
253085,
},
["Indumentária: Armadura do Triunvirato Lustrada"] = {
251449,
},
["Indumentária: Paramentos do Triunvirato Trançados de Luz"] = {
251451,
},
["Indumentária: Malha de Anéis do Triunvirato Excelente"] = {
251453,
},
["Indumentária: Loriga do Triunvirato Venerada"] = {
251454,
},
["Imbuir em Luz"] = {
251479,
},
["Absorvendo Força Vital"] = {
268180,
},
["Gancho de Escalada de Sur'jan"] = {
251559,
},
["Queimar Totem"] = {
251584,
},
["Imbuir em Sombra"] = {
251587,
},
["Poção de Cura Astral"] = {
251645,
251646,
251651,
251658,
},
["Totem de Loti"] = {
251685,
},
["Insígnia do Grande Exército"] = {
251977,
},
["Disfarce de Troll Sangrento"] = {
251811,
},
["Frasco das Correntes Marítimas"] = {
251836,
252350,
},
["Frasco das Profundezas Infinitas"] = {
251837,
252353,
},
["Frasco do Horizonte Vasto"] = {
251838,
252356,
},
["Frasco da Correnteza"] = {
251839,
252359,
},
["Jogar Boleadeira"] = {
251902,
},
["Portais Instáveis"] = {
251925,
},
["Baluarte de Chamas"] = {
251946,
255587,
},
["Forjado com Martelo"] = {
251949,
251952,
},
["Olho dos Canazes"] = {
251963,
255768,
255769,
},
["Carregando Bala de Canhão de Azerita"] = {
251982,
},
["Trocar Canazes"] = {
252075,
255770,
255771,
},
["Fogo Purificador"] = {
252066,
},
["Criar Quinteto"] = {
252089,
},
["Estilhaça-caos"] = {
252106,
},
["Criar Disfarce de Troll Sangrento"] = {
252296,
},
["Poção do Reabastecimento"] = {
252340,
252753,
},
["Poção da Morte Crescente"] = {
252346,
269853,
},
["Tintura do Combate Renovado Infinita"] = {
252363,
},
["Pedra do Alquimista da Sirena"] = {
252370,
},
["Tintura de Poder Fracionado Infinita"] = {
252378,
},
["Pedra do Alquimista Jorrante"] = {
252381,
},
["Destilado de Engano do Demitri"] = {
252393,
},
["Enchendo Cantil"] = {
252541,
276940,
},
["Queimar Monte Esquelético"] = {
252718,
},
["Totem de Sumber"] = {
252754,
},
["Quebra"] = {
433080,
},
["Enfraquecer Vodu"] = {
252804,
},
["Foco Radiante"] = {
454558,
463108,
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
["Profanar Santuário"] = {
253029,
},
["Corredor Caótico Enlouquecido"] = {
253058,
},
["Canisvil das Trevas Antorano"] = {
253087,
},
["Canisvil das Chamas Antorano"] = {
253088,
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
267558,
286016,
},
["Estribos Reforçados com Monelita"] = {
267560,
},
["Escudo de Tempestaço"] = {
253118,
},
["Cinturão Reforçado"] = {
253119,
332618,
},
["Magilâmina do Combatente Honorável"] = {
253144,
253149,
},
["Martelo de Ferreiro Khaz'goriano"] = {
253145,
},
["Regulador Atitudinal de Precisão"] = {
253152,
},
["Adaga de Tempestaço"] = {
253158,
},
["Lança de Tempestaço"] = {
253161,
},
["Guarda-pernas de Tempestaço Imbuídos"] = {
253187,
},
["Guarda-pernas de Tempestaço Brasonados"] = {
253188,
},
["Cinturão de Tempestaço Imbuído"] = {
253191,
},
["Cinturão de Tempestaço Brasonado"] = {
253192,
},
["Telebomba Gnômica"] = {
253200,
},
["Martelo Khaz'goriano - Consertar"] = {
253201,
},
["Khaz'gorian Hammer - Aura (DNT)"] = {
253205,
},
["Protótipo de Dizimador Pessoal"] = {
253242,
},
["Bombardeio da Legião"] = {
255724,
256325,
},
["Vitalidade Reverberante"] = {
253258,
},
["Ciclo da Legião"] = {
253259,
},
["Ciclo de Retorno"] = {
253268,
},
["Pedra-chave de Tarratus"] = {
255924,
},
["Agonia Recorrente"] = {
253284,
255980,
},
["Cronômetro do Grande Pai"] = {
253285,
255932,
},
["Corrupção de Shatug"] = {
253304,
},
["Chamas de F'harg"] = {
253305,
},
["Minas de Fogo"] = {
253310,
253322,
},
["Eco de Gorshalak"] = {
253326,
},
["Construir Barragem de Rubrapedra"] = {
253373,
},
["Palavra da Recomposição"] = {
278645,
},
["Asamágis Violeta"] = {
253639,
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
["Urtiga-do-lago"] = {
253711,
},
["Disfarce de Língua de Serpe Colecionador"] = {
253784,
},
["Vomitozinho"] = {
253788,
},
["Experimento Descartado"] = {
253790,
},
["Gorjárdua"] = {
253799,
},
["Caçador do Caos"] = {
253802,
},
["Austéria Crepuscular"] = {
253805,
},
["Abraço do Caos"] = {
253807,
295174,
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
1290152,
},
["Eletrochoque Calcinante"] = {
269891,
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
["Trompa de Guerra da Montanha"] = {
253855,
},
["Consertar Gerador de Portal"] = {
253871,
},
["Dádiva do Mar"] = {
1227082,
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
["Canígneo"] = {
253916,
},
["Recluso Teia de Cinzas"] = {
253918,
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
["Sinal Krokul Argussiano"] = {
253938,
},
["Emissor de Portal Instável"] = {
253977,
},
["Alimentar o Rei Nhac-nhac"] = {
253998,
},
["Punhalada Envenenada"] = {
254011,
},
["Esculpir Barco de Brinquedo Vraikal"] = {
254050,
},
["Esmagador Vil Glorioso"] = {
254069,
},
["Frasco de Mojo Envenenado"] = {
254104,
},
["Criar Banquete Nojento"] = {
254105,
},
["Caixa de Entidades Maculadas pelo Caos"] = {
254107,
},
["Servir Banquete Nojento"] = {
254108,
},
["Agente do Onividente"] = {
254174,
},
["Pergaminho de Combustão"] = {
254180,
},
["Pergaminho do Expurgo"] = {
254185,
},
["Observador Cruzado"] = {
254196,
},
["Marsuul Órfão"] = {
254197,
},
["Cria da Luz"] = {
254226,
},
["Glifo da Cria da Luz"] = {
254227,
},
["Filho do Caos"] = {
254230,
254234,
},
["Glifo do Filho do Caos"] = {
254231,
},
["Glifo da Absolvição Sombria"] = {
254238,
},
["Absolvição Sombria"] = {
254237,
},
["Fogueira de Acampamento Cristalina"] = {
254240,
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
["Pedra da Alma do Demônio"] = {
254344,
},
["Tomo da Manipulação Nathrezim"] = {
254346,
},
["Gema de Controle de Radinax Quebrada"] = {
254365,
},
["Pináculo da Malevolência"] = {
254376,
},
["Pergaminho do Eterno Retorno"] = {
254396,
},
["Microartilharia de Estouro Vil"] = {
254397,
},
["Cubo da Descoberta"] = {
254405,
},
["Amuleto de Treinamento Man'ari"] = {
254409,
},
["Bridão do Corcel Valoroso"] = {
254466,
},
["Bridão do Corcel Vingativo"] = {
254468,
},
["Bridão do Corcel Vigilante"] = {
254470,
},
["Bridão do Corcel Dourado"] = {
254476,
},
["Runa de Poder Vermelha"] = {
254481,
},
["Runa de Poder Azul"] = {
254485,
},
["Runa de Poder Amarela"] = {
254486,
},
["Arremessar Luminosfera"] = {
254503,
},
["Gerador de Barreira"] = {
254513,
},
["Visão do Onividente"] = {
254533,
},
["Bandagem Abençoada Maior"] = {
254535,
},
["Espada Leve Estilhaçada"] = {
254537,
},
["Rubrossol"] = {
254544,
},
["Talbuque Turbo"] = {
254545,
},
["Dádiva dos Constantes"] = {
254584,
},
["Linha de Pesca Ancestral"] = {
254607,
},
["Portal para o Lócus do Observador"] = {
254667,
},
["Olho de Demônio Chapinhado"] = {
254670,
},
["Dádiva do Portaluz"] = {
254706,
},
["Carne de Talbuque Fresca"] = {
254742,
},
["Diabrete Rebelde"] = {
254749,
},
["Interceptador S.F.E."] = {
254752,
},
["Orbe de Comunicação da Legião"] = {
254756,
},
["Uuna"] = {
254763,
},
["Picareta de Mineração Krokul"] = {
254767,
},
["Curupaco"] = {
254811,
},
["Plumarinha Real"] = {
254812,
},
["Recruta da Maré-férrea"] = {
254873,
},
["Queimando Efígie"] = {
255030,
},
["Herborismo de Kul Tiraz"] = {
255035,
},
["Mineração de Kul Tiraz"] = {
255040,
},
["Esfolamento de Kul Tiraz"] = {
255065,
},
["Sondagem de Kul Tiraz"] = {
255066,
},
["Regresso Veloz"] = {
255068,
267495,
},
["Criação de Kul Tiraz"] = {
255070,
},
["Selo de Acerto Crítico"] = {
255071,
255094,
},
["Selo de Aceleração"] = {
255072,
255095,
},
["Selo de Maestria"] = {
255073,
255096,
},
["Selo de Versatilidade"] = {
255074,
255097,
},
["Pacto de Acerto Crítico"] = {
255075,
255098,
},
["Pacto de Aceleração"] = {
255076,
255099,
},
["Pacto de Maestria"] = {
255077,
255100,
},
["Pacto de Versatilidade"] = {
255078,
255101,
},
["Surto Costeiro"] = {
255103,
255105,
},
["Drenagem"] = {
255110,
255112,
352909,
365614,
},
["Torrente dos Elementos"] = {
255129,
255131,
},
["Ataque da Força Tempestuosa"] = {
255141,
255143,
},
["Dádiva da Rainha"] = {
374546,
},
["F.R.I.T.O."] = {
255252,
255394,
},
["Drenando Essência"] = {
1224458,
},
["Vetor da Peste Acelerado"] = {
255319,
},
["Mochila-foguete do Ferriny"] = {
255388,
},
["Vetor da Peste Termoacelerado"] = {
255397,
},
["Granada Abotocadora Orgânica"] = {
255409,
},
["Destruidor de Tempestaço Superajustado"] = {
255459,
},
["Coleção de Mascotes Interdimensionais"] = {
255473,
256084,
},
["Deslizador de Superfície XA-1000"] = {
255491,
256075,
},
["Administrar Tônico"] = {
255525,
},
["Apito de Caveira Rastari"] = {
255588,
},
["Trovão Condensado"] = {
255631,
},
["Garanhão Trança do Mar"] = {
255695,
},
["Ravassauro Dourado"] = {
255696,
},
["Capengo"] = {
255702,
},
["Elemental Vision"] = {
255825,
},
["Totem de Anulação"] = {
255876,
},
["Banir o Caos"] = {
255879,
},
["Agrilhoando"] = {
255898,
},
["Usar Antídoto"] = {
255911,
},
["Encantamento de Projetor de Horror Holográfico - Cinto"] = {
255936,
},
["Encantamento de Amplificador de Espaço Pessoal - Cinto"] = {
255940,
},
["Veneno de Caçador de Sangue"] = {
256003,
},
["Motivador de Montaria por Eletrochoque"] = {
256008,
256072,
},
["Xirofômpila TCM"] = {
256123,
},
["Motor Supercarregado"] = {
256132,
},
["Poção da Celeridade Espectral"] = {
307501,
},
["Poção da Pureza d'Alma"] = {
307199,
},
["Reposicionador de Vestuário Portátil"] = {
256153,
256156,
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
["Códice da Mente Quieta"] = {
256230,
256234,
},
["Tomo da Mente Quieta"] = {
256237,
},
["Carta de Negraluna da Guerra"] = {
256246,
},
["Receptáculo Inscrito do Misticismo"] = {
256249,
},
["Cajado da Diligência de Laríbola"] = {
256257,
},
["Cajado da Intuição de Diamante Escarlate"] = {
256260,
},
["Contrato: Almirantado Proudmore"] = {
256276,
256277,
256434,
},
["Contrato: Ordem das Brasas"] = {
256279,
256280,
256451,
},
["Contrato: Rastro da Tempestade"] = {
256282,
256283,
256452,
},
["Contrato: Império Zandalari"] = {
256285,
256286,
256453,
},
["Contrato: Expedição de Talanji"] = {
256288,
256289,
256455,
},
["Contrato: Voldunai"] = {
256291,
256293,
256456,
},
["Contrato: Peregrinos Tortollanos"] = {
256295,
256296,
},
["Contrato: Campeões de Azeroth"] = {
256298,
256299,
256460,
},
["Runa Vantus: Uldir"] = {
256302,
256303,
256304,
256305,
},
["Pergaminho de Emborcamento"] = {
256310,
},
["Tosquia"] = {
256323,
},
["Tirar Amostra de Sangue"] = {
256411,
},
["Disparo Enlaçador"] = {
256465,
262101,
},
["Contrato: Sequazes Tortollanos"] = {
256459,
},
["Aro de Âmbar Fulgurante"] = {
256515,
},
["Aro de Olho-de-coruja"] = {
256517,
},
["Aro de Ametista da Maré"] = {
256519,
},
["Aro de Quartzo Real"] = {
256521,
},
["Totem Apanhador de Almas"] = {
256659,
},
["Foco do Quebra-joias"] = {
256703,
},
["Cutucando"] = {
256738,
},
["Barda de Couro Grosseiro"] = {
256739,
286019,
286021,
},
["Tambores da Voragem"] = {
256740,
},
["Traje de Mergulho de Brilhescama"] = {
256742,
},
["Capacete de Mergulho de Brilhescama"] = {
256745,
},
["Botas da Tempestade Imbuídas"] = {
256766,
},
["Botas da Tempestade Brasonadas"] = {
256767,
},
["Perneiras da Tempestade Imbuídas"] = {
256769,
},
["Perneiras da Tempestade Brasonadas"] = {
256770,
},
["Botas de Brumescama Imbuídas"] = {
256772,
},
["Botas de Brumescama Brasonadas"] = {
256773,
},
["Perneiras de Brumescama Imbuídas"] = {
256775,
},
["Perneiras de Brumescama Brasonadas"] = {
256776,
},
["Soqueira de Brumescama"] = {
256781,
},
["Soqueira da Tempestade Endurecida"] = {
256784,
},
["Arco Recurvo da Baía"] = {
256789,
},
["Marca do Panteão"] = {
256814,
},
["Marca de Aggramar"] = {
256815,
},
["Marca de Aman'Thul"] = {
256817,
},
["Marca de Golganneth"] = {
256819,
},
["Marca de Eonar"] = {
256822,
},
["Marca de Khaz'goroth"] = {
256825,
},
["Seta Ruinosa"] = {
273150,
},
["Pergaminho dos Desaparecidos"] = {
256886,
},
["Alimentar Crolusco"] = {
256943,
},
["Abrir Estômago"] = {
257035,
},
["Manto do Mar Profundo Bordado"] = {
257116,
},
["Luvas do Mar Profundo Imbuídas"] = {
257120,
},
["Luvas do Mar Profundo Brasonadas"] = {
257121,
},
["Calções do Mar Profundo Imbuídos"] = {
257123,
},
["Calções do Mar Profundo Brasonados"] = {
257124,
},
["Bolsa do Mar Profundo"] = {
257127,
},
["Bolsa do Mar Profundo Bordada"] = {
257128,
257129,
257130,
},
["Bandeira de Batalha: Espírito da Liberdade"] = {
257133,
274827,
},
["Bandeira de Batalha: Defesa em Falange"] = {
257136,
274836,
},
["Bandeira de Batalha: Rapidez do Agrupamento"] = {
257139,
},
["Alimentar Arara"] = {
257294,
},
["Essência Despertada"] = {
257327,
},
["Guard'almas"] = {
274458,
},
["Golpe Rápido"] = {
429373,
436463,
},
["Arremesso de Lança Carregado"] = {
257490,
},
["Papagaio Peculiar de Percúlia"] = {
257603,
},
["Coberto de Visgo!"] = {
433647,
},
["Câmera S.E.L.F.I.E. Emprestada"] = {
257750,
262333,
},
["Entoando"] = {
257795,
},
["Esmagador Vil Forjado a Luz"] = {
258022,
},
["Embelezado"] = {
258053,
},
["Casco do Trovão de Alta Montanha"] = {
258060,
},
["Dardo de Espinho Sonífero"] = {
258235,
},
["Aqui, Garoto!"] = {
258242,
},
["Bomba Espinhosa"] = {
258257,
},
["Repelente Viscoso de Espinhos"] = {
258278,
},
["Kill Credit (DNT)"] = {
1227765,
1238464,
1243907,
1243954,
},
["Bola de Neve Gélida"] = {
258342,
},
["_JKL - SQL - Difficulty"] = {
258407,
},
["Chave de Primordium"] = {
258417,
},
["Aguamaré Imbuída"] = {
258638,
},
["Apito Militar"] = {
258737,
},
["Manassabre Filho da Noite"] = {
258845,
},
["Presa de Gahz'rilla"] = {
258885,
},
["Dentada de Serra'kis"] = {
258896,
},
["Ovinho"] = {
258904,
},
["A Mão de Antu'sul"] = {
258942,
},
["Serrote"] = {
258946,
},
["Talwar Aguanegra"] = {
258954,
},
["Cutelo do Glutão"] = {
258969,
},
["Víbora Pungente"] = {
258972,
},
["Laminador Diabólico"] = {
258976,
},
["Lâmina Vil Maldissangue"] = {
258981,
},
["Missão em Serviço Especial"] = {
258982,
259025,
259077,
259079,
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
},
["Colocar Totem Vodu de Jangalar"] = {
259041,
},
["Ônus Esquecido"] = {
259044,
259575,
270149,
279223,
},
["Removendo"] = {
315240,
},
["Acendendo..."] = {
275677,
},
["Encolhendo..."] = {
259144,
},
["Absorvendo Mojo de Fogo"] = {
259194,
},
["Andarilho Caótico da Estrela Maldita"] = {
259202,
},
["Garanhão do Almirantado"] = {
259213,
},
["Estandarte de Batalha dos Proudmore"] = {
259357,
},
["Sanguine Feather Quill of Lana'thel - Inventory Buff"] = {
259358,
},
["Garras Subjugadas de Yogg-Saron"] = {
259384,
282121,
},
["Shu-zen, a Sentinela Divina"] = {
259395,
},
["Banquete de Cozinha de Navio"] = {
259409,
259420,
},
["Banquete Abundante do Capitão"] = {
259410,
259422,
259423,
},
["Kul Tiramisu"] = {
259413,
},
["Pernil Assado com Mel"] = {
259416,
},
["Tortas de Fruta-corvo"] = {
259426,
},
["Peixe com Batatas do Pântano"] = {
259429,
},
["Bagre Grelhado"] = {
259432,
},
["Lombinho Condimentado"] = {
259435,
},
["Pão de Loa"] = {
259438,
},
["Torta do Marinheiro"] = {
259441,
},
["Sarapatroll"] = {
259444,
},
["Cioba Condimentada"] = {
259447,
},
["Cris da Maré"] = {
265333,
},
["Sinalizador Abissal"] = {
264859,
},
["Presentear Paramentos"] = {
259502,
},
["Fazendo oferenda..."] = {
259546,
},
["Édito do Sacrifício"] = {
259612,
},
["Avatar do Sacrifício"] = {
259664,
},
["Louco de Mel"] = {
261620,
},
["Jogar Fruta"] = {
356403,
},
["Pulante do Charco Verde"] = {
259740,
},
["Coletora Melombo"] = {
259741,
},
["Frasco de Fogo Vulpera"] = {
259806,
},
["Misturando"] = {
259929,
},
["Evocar Calisto"] = {
259937,
},
["Relatório de Inteligência da AVIN"] = {
260012,
},
["Dedetizador de Carrapatrozes"] = {
260060,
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
["M.O.J.O. Mania"] = {
260277,
},
["Ponta da Lança"] = {
381653,
},
["Silas' Sphere of Transmutation (DNT)"] = {
260385,
},
["Esfera de Transmutação de Silas"] = {
260403,
},
["Instintos Primevos"] = {
279806,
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
["Não é Azerita!"] = {
260490,
},
["Amuleto de Efígie Zandalari"] = {
260593,
},
["Despawn Globe"] = {
260774,
},
["Esconder Arbusto"] = {
260776,
},
["Enxame de Abelhas"] = {
260787,
},
["Esguichando - Feitiço de Cobertura"] = {
260851,
},
["Elemencarta"] = {
260887,
},
["Tempestade de Aço"] = {
273452,
},
["Meleca Fedida"] = {
343827,
},
["Credit - Chest Looted"] = {
267259,
},
["A Mente Coletiva"] = {
261395,
},
["Bolsa de Pedras de Transmutação"] = {
261416,
261594,
},
["Poção de Rejuvenescimento Espiritual"] = {
307194,
354568,
},
["Basilisco de Guerra Cruel"] = {
261433,
261434,
},
["Barão Mecanoide 2.0"] = {
261437,
274621,
},
["Desbruxadora"] = {
261479,
},
["Coletar Visgo"] = {
335123,
},
["Ativação de Coleta de Visgo"] = {
261546,
},
["Essência Coalescida"] = {
278224,
},
["Seloz"] = {
261602,
},
["Lançar Granada de Fumaça"] = {
261695,
},
["Tanquezinho Silitídeo"] = {
261755,
},
["Arremessar Armadilha"] = {
377852,
},
["Enfurecido por vodu..."] = {
261926,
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
["Veneno de Crorg"] = {
261951,
},
["Cuspitis"] = {
261981,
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
["Credit - Gun Looted"] = {
262037,
},
["Pó da Ilusão Forte"] = {
262119,
},
["Pó da Ilusão Fraco"] = {
262120,
},
["Pergaminho da Cura"] = {
262194,
},
["Botas da Velocidade"] = {
262195,
},
["Teleporte para Posto do Peregrino"] = {
262312,
},
["Tempestário nas Horas Vagas"] = {
262324,
},
["Trombador Terrano"] = {
262420,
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
["Mata-insetos"] = {
269305,
},
["Expurgar Corrupção"] = {
262558,
},
["Sintetizar Lendário"] = {
262946,
},
["Beijo de Biliasa"] = {
262960,
},
["Barreira de Sangue"] = {
329840,
329852,
},
["Dinamite Imbuída em Azerita"] = {
262990,
},
["Tocha Ardente"] = {
268808,
},
["Evocar Varredor"] = {
263033,
},
["Manipulador Titânico"] = {
263088,
},
["Falcoaria"] = {
263343,
},
["Cajado Ígneo"] = {
263401,
},
["Coletar Tinta"] = {
263538,
},
["Restaurando Gema do Clamacéus"] = {
263619,
},
["Remédio Fitoterápico"] = {
304126,
},
["Escornante Zandalari"] = {
263707,
},
["Dardo de Inoculação"] = {
263762,
},
["Presença Intimidadora"] = {
288641,
},
["Pele de Obsidiana"] = {
316651,
},
["Lâmina com Pó de Azerita"] = {
263909,
},
["Redemoinho Elemental"] = {
263984,
},
["Ouça Meu Chamado"] = {
263987,
},
["François"] = {
264001,
},
["Estabilizar Elemental de Magma"] = {
264046,
},
["Poderoso Brutossauro da Caravana"] = {
264058,
},
["Pergaminho Misterioso"] = {
265708,
},
["Óculos de Corgi Superajustados"] = {
264091,
},
["Pergaminho do Registro"] = {
264149,
},
["No Ritmo"] = {
264198,
},
["Poção de Enfraquecimento"] = {
264217,
},
["Poção da Perspicácia de Combate"] = {
264276,
},
["Contrapeso"] = {
286027,
},
["Dardo Envenenado"] = {
264402,
},
["Consumir Tudo"] = {
274106,
},
["Pergaminho de Guerra do Intelecto"] = {
264760,
},
["Pergaminho de Guerra do Brado de Batalha"] = {
264761,
},
["Pergaminho de Guerra da Fortitude"] = {
264764,
},
["Indumentária: Placas do Defensor Sha'tari"] = {
264826,
},
["Indumentária: Equipamento de Batalha dos Lobo do Gelo"] = {
264835,
},
["Indumentária: Ornatos Cerimoniais de Karabor"] = {
264837,
},
["Mira do Ninho do Corvo"] = {
264877,
264962,
},
["Ímã Coletor de Moedas"] = {
264894,
},
["Trigger Raimond Conversation"] = {
264914,
},
["Mojo da Visão de Talanji"] = {
264922,
},
["Mira de Monelita da Diligência"] = {
264959,
264967,
},
["Machado de Guerra Abrasador"] = {
265000,
},
["Cajado da Floresta do Crepúsculo"] = {
265003,
},
["Arqué"] = {
265025,
},
["Fitolâmina"] = {
265027,
},
["Laminegra Rúnica"] = {
265034,
},
["Garra do Sombramante"] = {
265036,
},
["Crescente Sangrento"] = {
265057,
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
["Ferramenta de Desarme da Shoni"] = {
265078,
},
["Martelo da Tempestade do Cavalga-grifo"] = {
265079,
},
["Espada da Maestria de Linken"] = {
265082,
},
["Munição Revestida de Gelo"] = {
265095,
265102,
},
["Cetro Mágico do Encantador"] = {
265112,
},
["Deslocador Temporal Instável"] = {
265116,
283915,
283916,
},
["Modo de Investigação do Uolly"] = {
265141,
},
["Flechespeto"] = {
265174,
},
["Martelo Friosso"] = {
265176,
},
["Usar Medicamento"] = {
265199,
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
["Quel'Serrar"] = {
265255,
},
["Espada do Velocista"] = {
265266,
},
["Lâmina da Infinitude"] = {
265285,
},
["Vis'kag, o Sangrador Chamuscado"] = {
265310,
},
["Quel'Serrar Rebrilhante"] = {
265317,
},
["Quel'Serrar Lustrada"] = {
265327,
},
["Vis'kag, o Dessangrador Temperado"] = {
265331,
},
["Salgueiro Petrificado"] = {
292824,
},
["Rasgarruína de Mão Negra"] = {
292975,
},
["Serra Maldita do Mão Negra"] = {
265416,
},
["Laminegra de Shahram"] = {
292991,
},
["Salgueiro Gotejante"] = {
265421,
},
["Tintura de Poder Fracionado"] = {
265440,
},
["Encantador de Serpentes"] = {
265447,
},
["Credit - Ring Looted"] = {
265457,
},
["Tintura Infinita do Combate Renovado"] = {
265477,
},
["Vapores de Raiva Cáusticos"] = {
265508,
},
["Pintador de Alvo"] = {
265593,
},
["Destrancar Jaula Improvisada"] = {
265784,
},
["Herborismo de Zandalar"] = {
267458,
},
["Mineração de Zandalar"] = {
267482,
},
["Esfolamento de Zandalar"] = {
267486,
},
["Criar Xirofômpila TCM"] = {
265935,
},
["Chassi Reforçado com Monelita"] = {
265937,
},
["Bandagens Ritualísticas"] = {
265946,
},
["Toque de Ouro"] = {
265954,
},
["Toque do Vodu"] = {
266018,
},
["Uivo Motivacional"] = {
266047,
},
["Espreitador das Tumbas"] = {
266058,
},
["Raptor Excêntrico e Zumbificado"] = {
266229,
},
["Lança-chamas Patenteado de Borraquilha"] = {
266310,
},
["Albatroz Asa-salgada"] = {
266925,
},
["Glóbulos de Azerita"] = {
266936,
},
["Ampola de Cheiro"] = {
266966,
},
["Baralho de Marés"] = {
267081,
276135,
},
["Baralho de Rajadas"] = {
267083,
276123,
},
["Baralho de Profundezas"] = {
267085,
276176,
},
["Baralho de Bloqueios"] = {
267087,
276202,
},
["Elementalzinho No Pote"] = {
267177,
},
["Barril Vermelho de Explosivos"] = {
267193,
},
["Encanto Relaxante"] = {
267224,
},
["Kua'fon"] = {
267270,
},
["Sussurro de Jani"] = {
267272,
},
["Lobo Atroz Mag'har"] = {
267274,
},
["Dados da Sorte do Arlão"] = {
274835,
},
["Pedra de Regresso de Zuldazar"] = {
267381,
},
["Glândula de Veneno Nóxio"] = {
267402,
},
["Sondagem de Zandalar"] = {
267490,
},
["Criação de Zandalar"] = {
267498,
},
["Dar Arma"] = {
267594,
326069,
},
["Teleporte: Silithus"] = {
267619,
},
["Velocidade Vital"] = {
267665,
},
["Ventos da Guerra"] = {
267671,
},
["Veios de Azerita"] = {
267683,
},
["Definir Mapa da Pedra-chave: Bosque Corenegro"] = {
267835,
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
["Atador de Feridas"] = {
267880,
},
["Recomposição Concentrada"] = {
267882,
},
["Salvador"] = {
267883,
441150,
441151,
},
["Calafrio Revigorante"] = {
267884,
},
["Recuperação Efêmera"] = {
267886,
},
["Presságios Abençoados"] = {
267889,
},
["Crescimento Sinergético"] = {
267892,
},
["Coração de Azeroth"] = {
267913,
268338,
277253,
301991,
302908,
},
["Vagens de Esporos Duradouras"] = {
268035,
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
["Acrescentar Afixo de Pedra-chave: Encorajadora"] = {
268049,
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
["X-PL0540"] = {
268128,
},
["Craca Salmoura"] = {
268191,
},
["Testemunhar Visão do Passado"] = {
268209,
268370,
},
["Bênção do Chamatormenta"] = {
268314,
281651,
},
["Pesca na Areia"] = {
268395,
},
["Coração de Elemental Ressonante"] = {
268441,
},
["Poção Volátil"] = {
284059,
},
["Semente-tempesta do Ancião"] = {
268503,
},
["Hora do Chá!"] = {
268504,
},
["Sininhos da Ventania"] = {
268506,
},
["Barganha por Poder"] = {
268507,
},
["Relíquia dos Criadores"] = {
268508,
},
["Mergulho na Lama"] = {
268526,
},
["Melodia da Sereia"] = {
268512,
},
["Funcionário Público"] = {
268514,
},
["Esporo Medonho"] = {
268516,
},
["Alguim do Primevista"] = {
325687,
},
["Barreira de Som"] = {
268531,
},
["Necessidades Supridas"] = {
268533,
},
["Melhor do Show"] = {
268535,
},
["Raio Engarrafado"] = {
268544,
},
["Exposição"] = {
268546,
},
["Orgulho do Grifo"] = {
268550,
},
["Cilindro de Óleo Vivo"] = {
268553,
},
["Pote de Mel Luminoso"] = {
268557,
},
["Contas de Oração de Rikal"] = {
268566,
},
["Baluarte das Massas"] = {
268595,
},
["Visão do Mestre"] = {
268603,
},
["PH Crit Buff - Nazmir"] = {
268608,
},
["Manipulador de Potência"] = {
268610,
},
["Onda de Vodu"] = {
268617,
},
["Frenesi de Dimetrodonte"] = {
268620,
},
["PH Verse Buff - Zuldazar"] = {
268621,
},
["Oferecer Petisco"] = {
417648,
},
["Morto à Vista"] = {
268758,
},
["Luneta da Terrível Capitã"] = {
268771,
},
["Sangue dos Meus Inimigos"] = {
268828,
},
["Coletando Leite"] = {
268830,
},
["Navegação Versátil"] = {
268852,
268879,
},
["Interruptor"] = {
299945,
},
["Navegação Rápida"] = {
268894,
268897,
},
["Navegação Primorosa"] = {
268901,
268903,
},
["Navegação Mortal"] = {
268907,
268909,
},
["Navegação Impávida"] = {
268913,
268915,
},
["Salto Estremecedor"] = {
435454,
435510,
435729,
435757,
},
["Rede de Linho Borrifado pela Maré"] = {
268965,
},
["Rede do Mar Profundo Enganchada"] = {
268966,
},
["Poção de Carnificação"] = {
268985,
},
["Galho de Fogaréu"] = {
268999,
},
["Chave-mestra de Monelita"] = {
269062,
},
["Pergaminho de Desbloqueio"] = {
280493,
},
["Bomba de Mojo de Bum-samdi"] = {
269068,
},
["Encantamento de Escudo de Plasma Miniaturizado - Cinto"] = {
269123,
},
["Musgo-estrela Fumegante"] = {
269229,
271196,
},
["Manoplas de Placa do Combatente Honorável"] = {
269422,
269423,
},
["Botas de Placa do Combatente Honorável"] = {
269425,
269426,
},
["Grevas de Placa do Combatente Honorável"] = {
269446,
269447,
},
["Cinta de Placa do Combatente Honorável"] = {
269449,
269450,
},
["Guarda-braços de Placa do Combatente Honorável"] = {
269452,
269453,
},
["Escudo do Combatente Honorável"] = {
269459,
269460,
},
["Alfanje do Combatente Honorável"] = {
269465,
269466,
},
["Quebra-deque do Combatente Honorável"] = {
269471,
269472,
},
["Estoque do Combatente Honorável"] = {
269477,
269478,
},
["Arma de Haste do Combatente Honorável"] = {
269480,
269481,
},
["Apanhador de Asinheira"] = {
277396,
},
["Polimorfia: Planta"] = {
269485,
271013,
},
["Botinas de Couro do Combatente Honorável"] = {
269517,
269518,
},
["Manoplas de Couro do Combatente Honorável"] = {
269520,
269521,
},
["Perneiras de Couro do Combatente Honorável"] = {
269523,
269524,
},
["Cinta de Couro do Combatente Honorável"] = {
269526,
269527,
},
["Guarda-braços de Couro do Combatente Honorável"] = {
269529,
269530,
},
["Botinas de Malha do Combatente Honorável"] = {
269532,
269533,
},
["Manoplas de Malha do Combatente Honorável"] = {
269535,
269536,
},
["Perneiras de Malha do Combatente Honorável"] = {
269538,
269539,
},
["Cinta de Malha do Combatente Honorável"] = {
269541,
269542,
},
["Guarda-braços de Malha do Combatente Honorável"] = {
269544,
269545,
},
["Arco do Combatente Honorável"] = {
269553,
269554,
},
["Magilinha Penosa"] = {
269558,
},
["Manto de Cetim do Combatente Honorável"] = {
269597,
269598,
},
["Botas de Cetim do Combatente Honorável"] = {
269600,
269601,
},
["Meias-luvas de Cetim do Combatente Honorável"] = {
269603,
269604,
},
["Calças de Cetim do Combatente Honorável"] = {
269606,
269607,
},
["Cinto de Cetim do Combatente Honorável"] = {
269609,
269610,
},
["Braçadeiras de Cetim do Combatente Honorável"] = {
269612,
269613,
},
["Cerveja Revigorante"] = {
269621,
},
["Ping Golems"] = {
269705,
},
["Cetro Mágico do Combatente Honorável"] = {
269716,
269719,
},
["PH Crit Buff - Zuldazar 2"] = {
269718,
},
["Abotocador do Combatente Honorável"] = {
269725,
269726,
},
["Destruidor de Tempestaço do Combatente Honorável"] = {
269728,
269729,
},
["Cajado Intuitivo do Combatente Honorável"] = {
269735,
269736,
},
["Receptáculo Cinzelado do Combatente Honorável"] = {
269741,
269742,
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
["Poder Liberto de Zem'lan"] = {
269884,
},
["Agressividade Residual"] = {
269886,
},
["Tempo de Ebulição"] = {
269888,
},
["Hut C Credit"] = {
269962,
},
["Montar Telescópio"] = {
269971,
},
["Bomba de Farinha"] = {
270020,
},
["Aprimoramento Escoriado"] = {
270058,
317065,
},
["Soltar Ratos"] = {
270163,
},
["Miniaturizador"] = {
428792,
},
["Pizza de Abacaxi"] = {
270372,
},
["Cardopomo"] = {
270395,
},
["Espelho Negro"] = {
270413,
},
["Espelho Arcano"] = {
270417,
},
["Início de Missão"] = {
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
279477,
279521,
286356,
286414,
286670,
286757,
287033,
287115,
},
["Fenoceronte de Guerra Cruel"] = {
270560,
},
["Campeão de Azeroth"] = {
280710,
},
["Plantar Broto de Mordida-de-akunda"] = {
270585,
},
["Rastro da Tempestade"] = {
289354,
},
["Surra Arcana"] = {
270669,
},
["Teleporte para Xibala"] = {
270721,
},
["Gema Anímica da Tece-teias"] = {
270809,
},
["Náutilo de Hadal"] = {
270921,
},
["R.A.D.A.R."] = {
270949,
},
["Bomba-robô de Fragmentação"] = {
271011,
},
["Morte Fácil do Arauto da Praga"] = {
271012,
279403,
},
["Concha dos Sussurros Sombrios"] = {
271072,
},
["Olho do Açougueiro"] = {
271104,
},
["Esplendor Dourado"] = {
271107,
},
["Estopim do Mago de Ignição"] = {
271117,
},
["Fura-bloqueio Kultireno"] = {
271190,
},
["Bagata de Mestre"] = {
271249,
},
["Regresso Seguro"] = {
271366,
},
["Grande Botão Vermelho de Frustrus"] = {
271374,
286603,
358833,
},
["Regresso Recarregado"] = {
271433,
},
["Boneca Vodu Apodrecida"] = {
271462,
},
["Disparar Canhão Portátil"] = {
271480,
},
["Carapaça Cristalina"] = {
271536,
},
["Proteção Ablativa"] = {
271540,
},
["Paraíso Cintilante"] = {
271557,
},
["Caixa de Música de Lady Capelo"] = {
271631,
271683,
},
["Cão-magma Ferro Negro"] = {
271646,
},
["Glaive de Vol'jin"] = {
271795,
275713,
},
["Fundir Prata Procelosa"] = {
271802,
},
["Supralupas Sintéticas AZ3-R1-T4"] = {
272057,
272058,
},
["Tecnóculos Telescópicos AZ3-R1-T4"] = {
272060,
272061,
},
["Bifocais Biônicos AZ3-R1-T4"] = {
272063,
272064,
},
["Optovisores Ortogonais AZ3-R1-T4"] = {
272066,
272067,
},
["Rugido de Rezan"] = {
272071,
},
["Atenuador Intrusivo Mágico"] = {
272126,
},
["Esfera do Oblívio"] = {
435313,
435854,
436724,
},
["Desbloquear"] = {
363810,
},
["Cabeça de Tongo"] = {
272310,
},
["Selo do Destino Implacável"] = {
363804,
},
["Ira de Zul"] = {
363806,
},
["Atirar Cebola"] = {
272442,
},
["Quiróprago da Cidade Baixa"] = {
272472,
},
["Pergaminho da Purificação"] = {
272476,
},
["Fera-do-rio de Guerra Cruel"] = {
272481,
},
["Cortes Profundos"] = {
272684,
},
["Mandíbulas Serrilhadas"] = {
272717,
},
["Cidadela de Gelo"] = {
272718,
},
["Ruína Supurante"] = {
272738,
},
["Dispersão de Fogo Indômito"] = {
272742,
336895,
},
["O Trilhamedo"] = {
272770,
},
["Evocar Destruidorzinho"] = {
272771,
},
["Evocar Capitão Bolacha"] = {
272772,
},
["Momento de Repouso"] = {
272775,
},
["Brilho Permeante"] = {
272780,
},
["Diálogo Calcinante"] = {
272788,
},
["Cerveja Fervente"] = {
272792,
},
["Essência Fúngica"] = {
272802,
},
["Punhos de Ferro"] = {
272804,
},
["Ribombo Ensurdecedor"] = {
272824,
},
["Evocar Beijocas"] = {
273215,
},
["Massacrar os Fracos"] = {
272836,
},
["Estrelas Sequentes"] = {
272871,
},
["Lucidez Lancinante"] = {
272891,
},
["Poder do Vingador"] = {
272898,
},
["Blob Deployer (DNT)"] = {
272920,
},
["Ping Slain Hunter"] = {
272926,
},
["Chamas da Diligência"] = {
272932,
},
["Mordida da Sombra"] = {
272944,
},
["Catalisador"] = {
272955,
},
["Gelo Compactado"] = {
272968,
},
["Baluarte da Luz"] = {
272976,
},
["Raio Vulcânico"] = {
272978,
},
["Deleite com a Dor"] = {
272983,
},
["Detonador Primevo"] = {
272992,
},
["Sopro do Mártir"] = {
273027,
},
["Frio Latente"] = {
273093,
},
["Experimento Hórrido"] = {
273095,
},
["Fúria de Rezan"] = {
273790,
429228,
},
["Evocar Cria de Merektha"] = {
273159,
},
["Evocar Visgo Imundo"] = {
273184,
},
["Evocar Doca"] = {
273195,
},
["Olhar Furioso"] = {
273231,
},
["Armadura Infernal"] = {
273236,
},
["Totem Borbulhante"] = {
273256,
},
["Analisando"] = {
1288474,
},
["Chifre de Val'kyr"] = {
273258,
},
["Veneno Latente"] = {
273283,
},
["Técnica do Sol Nascente"] = {
273291,
},
["Óleo de Peixe Aromático"] = {
273293,
},
["Por Bem ou Por Mal"] = {
273307,
},
["Santuário Abençoado"] = {
273313,
},
["Ceifador de Pensamentos"] = {
273319,
288340,
},
["Tempestade Cerebral"] = {
273326,
},
["Bruma Transbordante"] = {
273328,
},
["Preaquecimento"] = {
273331,
},
["Ferocidade Indomada"] = {
273338,
},
["Instintos Primorosos"] = {
273344,
},
["Alcance Invernal"] = {
273346,
},
["Poder da Lua"] = {
273367,
},
["Vingança Soturna"] = {
273418,
},
["Ataques Atordoantes"] = {
273464,
},
["Expurgo"] = {
273473,
},
["Evocar Sapos"] = {
273478,
},
["Torcer a Faca"] = {
273488,
},
["Evocar Bruxa Dançarina"] = {
273491,
},
["Momento de Compaixão"] = {
273513,
},
["Óbito Inevitável"] = {
273521,
},
["Flama Umbrática"] = {
273523,
},
["Crorg da Terra Podre"] = {
273541,
},
["Divindade Inabalável"] = {
273553,
},
["Fluxo e Refluxo"] = {
273597,
},
["Evocar Filhote de Naja Guardião"] = {
273839,
},
["Cadáver"] = {
388370,
},
["Evocar Crorg"] = {
274790,
},
["Maquinações Meticulosas"] = {
273682,
},
["Teleporte: Boralus"] = {
289284,
},
["Entalhe de Maokka"] = {
273799,
},
["Infusão Filha da Praga"] = {
273823,
},
["Segredos das Profundezas"] = {
273829,
},
["Transfusão Imunda"] = {
273834,
},
["Evocar Galinha Vingativa"] = {
273869,
},
["Norte Verdadeiro"] = {
273935,
},
["Espíritos Fortalecidos"] = {
273942,
},
["Voracidade"] = {
345595,
},
["Visão de Luneta"] = {
273955,
},
["Vontade do Loa"] = {
273975,
},
["Velocidade dos Espíritos"] = {
273991,
},
["Tutano"] = {
274057,
},
["Contágio Glacial"] = {
274070,
},
["Poder Purulento"] = {
274081,
},
["Anel do Devorão"] = {
274086,
},
["Evocar Pintoso"] = {
274145,
},
["Cinto Cravejado do Escornante"] = {
274155,
},
["Evocar Tikinha"] = {
274202,
},
["Evocar Filhote de Escornante"] = {
274348,
},
["Evocar Odrogtap"] = {
274353,
},
["Biscoitos Fresquinhos da Maria"] = {
276214,
},
["Evocar Assombração Restaurada"] = {
274380,
},
["Ardessol"] = {
274397,
},
["Fúria da Selva"] = {
274424,
},
["Relógio de Tique-taque Incessante"] = {
274429,
},
["Folhas do Outono"] = {
274432,
},
["Visão Infalível"] = {
274444,
},
["Frenesi do Berserker"] = {
274472,
},
["Evocar Raptor Esquelético"] = {
274477,
},
["Banana Jakificada"] = {
274484,
},
["Quest Launch"] = {
274509,
275199,
275431,
275648,
275697,
276227,
276927,
279445,
279446,
279497,
285877,
285965,
},
["Pressão Arcana"] = {
274594,
},
["Mestre dos Impactos"] = {
274596,
},
["Hipogrifo de Teldrassil"] = {
274610,
},
["Engenheureca"] = {
274644,
},
["Bomba Rebenta-barril"] = {
274754,
},
["Evocar Máscara Tiki Encantada"] = {
274760,
},
["Concluir Missão"] = {
295644,
},
["Evocar Múmia"] = {
274776,
},
["Rapidez do Agrupamento"] = {
274847,
},
["Magilinha Resiliente"] = {
274973,
},
["Lança da Maré Zeth'jir"] = {
275042,
},
["Laço de Alpaca Eletrificado Ultrasseguro"] = {
275066,
},
["Gema da Aquiescência"] = {
275089,
},
["Combinar Fragmentos Abissais"] = {
275121,
},
["Frasco de Invisibilidade"] = {
275122,
},
["Lançado ao Caos"] = {
275265,
},
["Carapaça Rígida"] = {
275350,
},
["Mascarazinha de Vodu"] = {
275369,
},
["Calamidade Cascateante"] = {
275372,
},
["Eco dos Elementais"] = {
275381,
},
["Potencial Explosivo"] = {
275395,
},
["Ponto de Fulgor"] = {
275425,
},
["Capacetinho de Mergulho"] = {
275446,
},
["Revelações Divinas"] = {
275463,
},
["Luz Interior"] = {
275477,
},
["Fluxo Dilatante"] = {
275488,
},
["Justiça Indomável"] = {
275496,
},
["Prova do Poder"] = {
275529,
},
["Profundezas das Sombras"] = {
275541,
},
["Litania Piedosa"] = {
275602,
},
["Serpente Sanguínea de Nazjatar"] = {
275623,
},
["Golpes Pulverizadores"] = {
275632,
},
["Sussurros dos Malditos"] = {
275722,
},
["Óculo de Revelação Portátil"] = {
275755,
},
["Pterrordax Cobaltino"] = {
275837,
},
["Espreitador do Pântano Capturado"] = {
275838,
},
["Raspadunas Voldunai"] = {
275840,
},
["Enxameador Sanguíneo da Expedição"] = {
275841,
},
["Grifo Capelo Crepuscular"] = {
275859,
},
["Revestimento Reforçado"] = {
275860,
},
["Vigia Litorâneo de Trovamare"] = {
275866,
},
["Batedor Marítimo de Proudmore"] = {
275868,
},
["Pronto para Estourar"] = {
275892,
},
["Lâmina nas Sombras"] = {
275896,
},
["Focinho de Porco"] = {
275903,
},
["Garras Pervertidas"] = {
275906,
},
["Uivo Ecoante"] = {
275917,
},
["Abraço dos Decaídos"] = {
275924,
},
["Decomposição Lancinante"] = {
275929,
},
["Poder Fervente"] = {
275934,
},
["Picos Brumosos"] = {
275975,
},
["Mandíbulas de Ferro"] = {
276021,
},
["Trufa Violeta"] = {
276024,
},
["Trufa Deliciosa"] = {
276041,
},
["Marca do Golfinho"] = {
276058,
},
["Glifo do Golfinho"] = {
276059,
},
["Fio Envenenado"] = {
276072,
},
["Marca do Planáguas"] = {
276087,
},
["Glifo do Planáguas"] = {
276088,
},
["Marca do Voador Humilde"] = {
276120,
},
["Glifo do Voador Humilde"] = {
276121,
},
["Sol da Aurora"] = {
276152,
},
["Casca Escarpada"] = {
276155,
},
["Aplicar Equipamento"] = {
276177,
276178,
276179,
276180,
276181,
276182,
276183,
276184,
276185,
276186,
276228,
276230,
285840,
},
["Poção da Restauração"] = {
276263,
},
["Botas de Salto de Kelsey"] = {
276421,
},
["Botas de Caminhada sobre Água de Kelsey"] = {
276442,
},
["Demolir Barreira"] = {
276769,
},
["Remover Resíduo Abissal"] = {
276654,
},
["Provocar Tempestade"] = {
276674,
},
["8.0 Missions - Troop Unlock - Destroy item Creator - Alliance"] = {
276681,
},
["8.0 Missions - Troop Unlock - Destroy item Creator - Horde"] = {
276682,
},
["Criando Fissura do Caos"] = {
276689,
},
["Frasco Místico"] = {
276970,
},
["Caldeirão Místico"] = {
276972,
276976,
276977,
},
["Ofertar Essência Abominável"] = {
277122,
},
["Relatório de Patrulha"] = {
277149,
277151,
277152,
277153,
277154,
277157,
277158,
278587,
278589,
278591,
278607,
278610,
278612,
},
["Insígnia do Gladiador"] = {
277182,
345229,
},
["Distintivo do Gladiador"] = {
277185,
345228,
},
["Emblema do Gladiador"] = {
277187,
345231,
357596,
},
["Missão de Rastreamento"] = {
1221476,
},
["Âncora Pessoal"] = {
277425,
},
["Baphofinho"] = {
277461,
},
["Administrar Medicamento"] = {
277546,
},
["Indumentária: Vestimenta dos Sábios das Marés"] = {
277554,
311272,
},
["Chili de Haw'li"] = {
277572,
},
["Preparar para o Impacto"] = {
277636,
},
["Fúria Infinita"] = {
277638,
},
["Onda Sísmica"] = {
277639,
},
["Caos Estrondoso"] = {
277644,
},
["Mira Estável"] = {
277651,
},
["Borrão de Garras"] = {
277653,
},
["Rastro de Brasas"] = {
277656,
},
["Costas Transbordantes"] = {
277658,
},
["Túnel de Gelo"] = {
277663,
},
["Bênção de Niuzao"] = {
277665,
},
["Ressonância Ancestral"] = {
277666,
},
["Chute Giratório Veloz"] = {
277669,
},
["Choque Sináptico"] = {
277671,
},
["Incandescência Radiante"] = {
277674,
},
["Defesa Criteriosa"] = {
277675,
},
["Ataque Relâmpago do Salteador"] = {
277676,
},
["Direito Divino"] = {
277678,
},
["Dádiva do Perdão"] = {
277680,
},
["Luz Infinita"] = {
277681,
},
["Aparições Detestáveis"] = {
277682,
},
["Grudinho"] = {
334145,
},
["14º Aniversário do WoW"] = {
277952,
},
["Conjunto de Armadura de Brinquedo"] = {
277955,
277956,
},
["Arpão na Mão"] = {
277962,
},
["Moldagem do Sangue"] = {
278053,
},
["Botas-foguete"] = {
456028,
},
["Impulso Titânico"] = {
278067,
},
["Sobrecarga Titânica"] = {
382822,
},
["Inoculação de Anticorpos Mutantes"] = {
278081,
},
["Destreza Crítica"] = {
278109,
},
["Seringa da Enfermidade Sanguínea"] = {
278112,
},
["Sabre de Tempestaço"] = {
278133,
},
["Corpúsculo Frenético"] = {
278140,
},
["Regressão Sistemática"] = {
278152,
},
["Poder Duradouro"] = {
278154,
},
["Mirada de Xalzaix"] = {
278158,
},
["Tentáculo de G'huun Derrotado"] = {
278161,
},
["Cascacúleos"] = {
278227,
},
["Fúria do Senhor da Floresta"] = {
278231,
},
["Maçã Mordida"] = {
278234,
},
["Pedra de Regresso do Papai Inverno"] = {
278244,
},
["Tempestade de Folhâminas"] = {
278248,
},
["Tempestade Aviária"] = {
278251,
},
["Aprimorado por Vibratório"] = {
278260,
},
["Sabedoria do Senhor da Floresta"] = {
278267,
},
["Força de Kraulok"] = {
278287,
},
["Maçã Podre"] = {
317252,
},
["Rastro da Ruína"] = {
278317,
},
["Ódio Sanguíneo"] = {
278356,
},
["Fúria Eriçada"] = {
278364,
},
["Tocha Encharcada de Piche"] = {
278367,
},
["Reafiado"] = {
278376,
},
["Malevolência Aumentada"] = {
278831,
},
["Intensidade Sombria"] = {
278378,
},
["Tormenta Marítima"] = {
278382,
},
["Tempestade Irascível"] = {
278383,
},
["Chamado da Ventania"] = {
278385,
},
["Instintos do Coração Gélido"] = {
278389,
},
["Detector de Azerita Improvisado"] = {
278411,
},
["Arma Rúnica Eterna"] = {
278479,
},
["Gelo Matador"] = {
278480,
},
["Feridas Gangrenantes"] = {
278482,
},
["Ossos dos Malditos"] = {
278484,
},
["Última Surpresa"] = {
278489,
},
["Espadas Sedentas"] = {
278493,
},
["Planador de Tormenta"] = {
278499,
},
["Olhos da Fúria"] = {
278500,
},
["Círculo da Vinculação"] = {
278502,
},
["Zênite"] = {
278505,
},
["Estilhaços Lunares"] = {
278507,
},
["Lacerações Jorrantes"] = {
278509,
},
["Regeneração Sanguinolenta"] = {
278510,
},
["Ira do Guardião"] = {
278511,
},
["Salmão da Meia-noite"] = {
278512,
},
["Alfa da Matilha"] = {
278528,
},
["Recarregamento Rápido"] = {
278530,
},
["Sobrevivência na Selva"] = {
278532,
},
["Bem Pertinho"] = {
278533,
},
["Centelha Galvanizadora"] = {
278536,
},
["Eco Explosivo"] = {
278537,
},
["Incineração Duplicativa"] = {
278538,
},
["Mente Ígnea"] = {
278539,
},
["Apresentar Paramentos"] = {
278549,
},
["Pedra de Regresso do Cavaleiro Sem Cabeça"] = {
278559,
},
["Treinamento de Niuzao"] = {
278569,
},
["Movimentação Evasiva"] = {
278571,
},
["Espíritos Elevados"] = {
278576,
},
["Ataques Meridianos"] = {
278580,
},
["Graça do Justicar"] = {
278593,
},
["Aurora Despontante"] = {
278594,
},
["Escudo Pairante"] = {
278605,
},
["Vanguarda Inspiradora"] = {
278609,
},
["Inquisidor Incansável"] = {
278617,
337297,
},
["Homilia Jactanciosa"] = {
278629,
},
["Luminescência Persistente"] = {
278643,
},
["Chama Sagrada"] = {
278655,
},
["Fênix Espectral"] = {
278656,
},
["Coro da Insanidade"] = {
278661,
},
["Sufocação Oculta"] = {
278666,
},
["Paraíso Perdido"] = {
278675,
},
["Ás na Manga"] = {
278676,
},
["Primeira Dança"] = {
278681,
},
["Harmonia Natural"] = {
278697,
},
["Chamado de Wa'mundi"] = {
278712,
},
["Espíritos Esguichantes"] = {
278715,
},
["Início Súbito"] = {
278721,
},
["Chamado Pavoroso"] = {
278727,
},
["Meteoro Demoníaco"] = {
278737,
},
["Conhecimento Proibido"] = {
278738,
},
["Devastação Contínua"] = {
278747,
},
["Inferno Caótico"] = {
278748,
},
["Raiva Fervente"] = {
278757,
},
["Saraivada Audaciosa"] = {
278758,
},
["Represália Impiedosa"] = {
278760,
},
["Fortaleza de Ferro"] = {
278765,
},
["Raia do Grande Oceano"] = {
278803,
},
["Perspicácia do Leão"] = {
278806,
},
["Graça do Leão"] = {
278815,
},
["Calafrio das Runas"] = {
278859,
},
["Turbocarregado"] = {
278864,
},
["Pilar Utilitário de Corda"] = {
278869,
},
["Jogar Tiki-bobo"] = {
278872,
278879,
},
["Véu Espectral"] = {
278873,
},
["Antena Condutora"] = {
278874,
},
["Tentáculo Peçonhento"] = {
278876,
},
["Orvalho Murmurante"] = {
278878,
},
["Lamipétala"] = {
278880,
},
["Borrasca Engarrafada"] = {
278897,
},
["Abdome de Moscaluz"] = {
278903,
},
["Escama Quebrapedra"] = {
278907,
},
["Rêmige Voo-certo"] = {
278908,
},
["Dente Serrilhado Afiado"] = {
278911,
},
["Atirar Baiacu Brilhante"] = {
278913,
},
["Corcel de Regresso Ígneo"] = {
278966,
},
["Água-viva da Rebentação"] = {
278979,
},
["Barril com Boneco de Gnoll"] = {
279063,
},
["Biscoito para Mascote Fantasmagórico"] = {
279065,
},
["Retorno Vinculatório do Espírito Fatigado"] = {
279066,
},
["Evocar Totem de Festa"] = {
279072,
},
["Água-viva de Discoteca"] = {
279073,
},
["Fogueira de Akunda"] = {
279076,
},
["Balanço Purificante"] = {
279078,
},
["Caveira do Viajante"] = {
279083,
},
["Combustão de Bichos"] = {
279092,
},
["Atirar Artefato Explosivo"] = {
279100,
},
["Radizoide"] = {
279129,
},
["Poção de Batalha do Intelecto"] = {
279151,
279164,
},
["Poção de Batalha da Agilidade"] = {
279152,
279161,
},
["Poção de Batalha da Força"] = {
279153,
279170,
},
["Poção de Batalha do Vigor"] = {
279154,
279167,
},
["Brutus"] = {
279171,
},
["Esporte Sangrento"] = {
279172,
},
["Abelha Brisamar"] = {
279206,
},
["Falcão de Corlain"] = {
279207,
},
["Porquinho de Drustvar"] = {
279208,
},
["Tapiti Frenético"] = {
279209,
},
["Espocador Presabílica"] = {
279210,
},
["Arara Bitelasa"] = {
279211,
},
["Cão-da-pradaria Mecânico"] = {
279212,
},
["Filhotinho de Vime"] = {
279213,
},
["Escornante Minúsculo"] = {
279214,
},
["Canelinha Zandalari"] = {
279215,
},
["Larva de Sangrinante"] = {
279216,
},
["Tragg, o Curioso"] = {
279217,
},
["Ben'fonzinha"] = {
279218,
},
["Ranishu Raquítico"] = {
279219,
},
["Filho de Jani"] = {
279220,
},
["Sapo do Pântano"] = {
279221,
},
["Bagateiro Amaldiçoado"] = {
279224,
},
["Filhote de Saurolisco"] = {
279225,
},
["Esvoaceira Azul"] = {
279226,
},
["Pinceiro de Água Doce"] = {
279227,
},
["Sapo Carmesim"] = {
279228,
},
["Caranguejo Ermitão Craquento"] = {
279230,
},
["Vespa Ferrareia"] = {
279231,
},
["Cou'pa"] = {
279232,
},
["Açoitadeira Carnívora"] = {
279233,
},
["Azeriti"] = {
279234,
},
["Nadadeiras Prateadas"] = {
279266,
},
["Tuba"] = {
279268,
},
["Encantadora"] = {
279270,
},
["[DNT] Kill Credit"] = {
315139,
320384,
321418,
321730,
321733,
385080,
432324,
432325,
433943,
446511,
459811,
460383,
460413,
463245,
463261,
464466,
464625,
464689,
464958,
465088,
465090,
465092,
465132,
465135,
465141,
465146,
468705,
474280,
1246148,
1273041,
1311702,
},
["[DNT] Cancel Aura"] = {
1235598,
},
["Dar Bolo de Fruta ao Brutossauro"] = {
279312,
},
["+20 de Engenharia de Kul Tiraz"] = {
279347,
},
["Assistente Digitado"] = {
279359,
},
["Manopla Melindrosa"] = {
279361,
},
["Bomba de Esporonita"] = {
279367,
},
["Estilha de Azerita"] = {
279365,
},
["Fascinante"] = {
279366,
},
["Engolidor Mecanizado"] = {
279368,
},
["Tarântula Gigante"] = {
279371,
},
["Rainha Naja"] = {
279372,
},
["Armadura do Beligerante Vulpera"] = {
279407,
},
["Estandarte de Batalha Voldunai"] = {
279408,
},
["Corte do Açougueiro"] = {
279426,
},
["Platissauro Perdido"] = {
279433,
},
["Crorg Bebê"] = {
279435,
},
["Bocalfanje do Conquistador"] = {
279454,
},
["Mustangue das Terras Altas"] = {
279456,
},
["Mustangue das Terras Altas Domado"] = {
279457,
},
["Vingador do Crepúsculo"] = {
279466,
},
["Salta-abismo Petrocórneo"] = {
279467,
},
["Canaz Eterno de Qinsho"] = {
279469,
},
["Escornante Alvapele"] = {
279474,
},
["Regresso"] = {
279486,
},
["Redomático 5000"] = {
279490,
},
["Dissolução"] = {
335910,
},
["Cutucada"] = {
279508,
},
["Tripa"] = {
1251228,
},
["Névoa de Sangue"] = {
279524,
},
["Rasgação Selvagem"] = {
279527,
},
["Juba Espessa"] = {
279552,
},
["Raptor Albino Veloz"] = {
279569,
},
["Carrapatroz Sugador"] = {
279576,
},
["Lâminas Revolventes"] = {
279581,
},
["Burrinho"] = {
279608,
},
["Estripacrânio"] = {
279611,
},
["Bizarrinho Felpudo"] = {
279631,
},
["Broto Aldrusiano"] = {
279638,
},
["Espírito Vivaz"] = {
279642,
},
["Agitacaos"] = {
279643,
},
["Orbe Titânico Pequenino"] = {
279657,
},
["Crostento"] = {
279686,
},
["Apontador Laser"] = {
279704,
},
["Raivosinho"] = {
279723,
},
["Penassuja"] = {
279724,
},
["Essência da Evocação"] = {
279740,
279758,
279764,
279792,
},
["Pergaminho das Lembranças Luxuosas"] = {
279741,
},
["Verdade Interior"] = {
279742,
},
["Camundongo Mecânico"] = {
279765,
},
["Cuidar do Bosque"] = {
279778,
},
["Arremesso de Osso"] = {
279786,
},
["Potencial Ígneo"] = {
279829,
},
["Ataque Glacial"] = {
279854,
},
["Impacto Anômalo"] = {
279867,
},
["Asacruel Cascasseca"] = {
279868,
},
["Comandante Supremo"] = {
279878,
},
["Rapidez de Torga"] = {
279882,
},
["Clarão Irruptivo"] = {
279909,
},
["Golpe de Palma Aberta"] = {
279918,
},
["Vínculo Terreno"] = {
279926,
},
["Fozinho"] = {
279929,
},
["Zih'co"] = {
279930,
},
["Casquete de Braseiro"] = {
279934,
},
["Bucho Horrendo"] = {
279963,
},
["Forma Espectral"] = {
279977,
},
["Máscara da Camarilha"] = {
279983,
},
["Jogar Pedra Mágica e Divertida"] = {
279989,
},
["Maldição de Sangra-coração"] = {
279997,
},
["Apanhador de Almas Drusto"] = {
280007,
},
["Dar Melancia Primitiva ao Brutossauro"] = {
280050,
},
["Dar Espetinho de Cobra ao Brutossauro"] = {
280051,
},
["Arrefecedor do Furiafria"] = {
280053,
},
["Blindagem de Baixaforja"] = {
280058,
},
["Blindagem Rocha Negra"] = {
280059,
},
["Sorte-sim de Bigode de Rato"] = {
280064,
},
["Patuá de Coelho"] = {
280065,
},
["Refrigerante Primaveril"] = {
280070,
},
["Barra de Cereais Colisão"] = {
280071,
},
["Goma de Mentataque"] = {
280073,
},
["Batatinhas \"Saudáveis\""] = {
280074,
},
["Armadura de Metal Bruto"] = {
280080,
},
["Gongo Cascasseca"] = {
280084,
},
["Luneta Engenhosa"] = {
280091,
},
["Bandeira de Rastreamento"] = {
280114,
},
["Fantasia de Kovork"] = {
280121,
},
["Morrião de Molok"] = {
280133,
},
["Cerveja Clarão de Fogo"] = {
280134,
},
["Abelhão"] = {
280157,
},
["Torrezinha de Cerco"] = {
280185,
},
["Maquininha de Guerra"] = {
280188,
},
["Torre de Cerco de Brinquedo"] = {
280190,
},
["Máquina de Guerra de Brinquedo"] = {
280196,
},
["Bruxalsicha"] = {
280276,
},
["Bruxalsicha Sangra-coração"] = {
280282,
},
["Adaga nas Costas"] = {
280284,
},
["Tambor Ritual de Umtripa"] = {
280308,
},
["Criar Filhotinho de Vime"] = {
280310,
},
["Filhote de Helióscamo"] = {
280331,
},
["Escavador Pedra-sangrenta"] = {
280332,
},
["Bezerrinho Almiscarisco"] = {
280334,
},
["Salconcha Jovem"] = {
280335,
},
["Filhote de Kunchong"] = {
280336,
},
["Correondas de Luz Fria"] = {
280337,
},
["Sugador Voru'kar"] = {
280338,
},
["Impacto Trovejante"] = {
280380,
},
["Rito de Sangue"] = {
280407,
},
["Incitar a Matilha"] = {
280410,
},
["Turbilhão de Areia"] = {
280429,
},
["Reaprender Técnicas de Herborismo"] = {
280517,
},
["Reaprender Técnicas de Mineração"] = {
280519,
},
["Reaprender Técnicas de Esfolamento"] = {
280520,
},
["Arquivo dos Titãs"] = {
280555,
},
["Matriz de Laser"] = {
280559,
},
["Glória em Combate"] = {
280577,
},
["Fúria Retaliatória"] = {
280579,
},
["Força Combinada"] = {
280580,
},
["Vontade Coletiva"] = {
280581,
},
["Concentração no Campo de Batalha"] = {
280582,
},
["Determinação de Sylvana"] = {
280598,
},
["Verificar Singularidade"] = {
280608,
352230,
},
["Saltador Molagrenagem"] = {
280617,
},
["Sangrinante Inchado"] = {
280618,
},
["Poder do Libertador"] = {
280623,
},
["Última Dádiva"] = {
280624,
},
["Juntos Somos Mais Fortes"] = {
280625,
},
["Todos Juntos"] = {
280626,
},
["Precisão no Campo de Batalha"] = {
280627,
},
["Dedicação de Anduin"] = {
280628,
},
["Vela de Ceracerda"] = {
280632,
},
["Cascobaldo"] = {
280727,
},
["Senhor Picada"] = {
280728,
},
["Gadanhovil Frenético"] = {
280729,
},
["Ginete Brioso"] = {
280730,
},
["Legion Legendary - Increase Damage Done"] = {
280737,
},
["Legion Legendary - Increase Healing Done and Damage Done"] = {
280740,
},
["Estandarte de Guerra do Herói de Orgrimmar"] = {
280827,
},
["Estandarte de Guerra do Campeão de Ventobravo"] = {
280828,
},
["Ginete Forjado em Sangue Prestigioso"] = {
281044,
},
["Galhardete Glorioso"] = {
281194,
},
["Embaixador Ogro"] = {
281266,
},
["Disfarce de Trogg"] = {
281298,
},
["Hozen Por Perto"] = {
281302,
},
["Máscara de Macaco Esquelético"] = {
281303,
},
["Admirador"] = {
281372,
},
["Teleporte: Dazar'alor"] = {
289283,
},
["Vinculação"] = {
281423,
},
["Aprimoramento de Processo"] = {
281543,
281797,
},
["Escrutínio de Landoi"] = {
281544,
},
["Grande Compilação do Choque Meridiânico"] = {
281547,
},
["Carroça Carniceira"] = {
281554,
},
["Adicionando"] = {
456535,
456550,
456551,
456552,
456553,
456554,
456555,
456556,
456557,
456558,
456559,
456560,
456561,
456957,
456958,
456959,
456960,
456962,
456963,
456965,
456966,
456967,
456969,
456970,
456971,
456972,
456979,
456980,
456981,
456982,
456983,
456984,
456987,
456988,
456989,
456990,
456991,
456993,
456994,
456995,
456996,
456997,
456998,
456999,
457001,
457002,
457003,
457004,
457005,
457006,
457007,
457008,
464725,
464726,
464727,
474559,
474561,
474562,
474563,
474572,
474573,
474574,
474576,
474577,
474578,
474579,
474580,
474581,
474582,
474583,
474584,
474585,
474586,
474587,
474588,
474589,
474590,
474591,
474592,
474593,
474594,
474595,
474596,
474599,
474600,
474601,
474605,
474606,
474607,
474608,
474609,
474610,
474611,
474612,
474613,
474614,
474615,
474616,
474617,
474618,
474619,
474620,
474621,
474622,
474623,
474624,
474625,
474626,
474627,
474628,
474629,
1224959,
1224961,
1224962,
1224963,
1224964,
1224965,
1224967,
1224968,
1224970,
1224972,
1224973,
1224974,
1224978,
1224979,
1224981,
1224982,
1224983,
1224985,
1224988,
1224989,
1224990,
1224991,
1224993,
1224994,
1224995,
1224996,
1224998,
1225000,
1225001,
1225061,
1225062,
1225063,
1225064,
1225065,
1225066,
1225067,
1225068,
1225069,
1225070,
1225072,
1225073,
1225076,
1225077,
1225079,
1225080,
1225081,
1225082,
1225083,
1225084,
1225085,
1225087,
1225088,
1225089,
1225090,
1225091,
1225092,
1225093,
1248523,
1248525,
1248526,
1248527,
1248529,
1248531,
1248532,
1248551,
1248552,
1248553,
1248554,
1248555,
1248556,
1248557,
1248558,
1248559,
1248560,
1248561,
1248562,
1248564,
1248565,
1248566,
1248577,
1248578,
1248579,
1248580,
1248581,
1248582,
1248583,
1248584,
1248585,
1248586,
1248587,
1248588,
1248589,
1248590,
1248591,
1248592,
1248593,
1248594,
1261812,
1261816,
1261817,
1261818,
1262069,
1262070,
1262071,
1262072,
1262113,
1262186,
1262188,
1262189,
1262268,
1262270,
1262271,
1262272,
1288603,
1288604,
1288605,
1288606,
1288609,
1288610,
1288611,
1288612,
1288613,
1288614,
1288615,
1288616,
1288617,
1288618,
1288619,
1288620,
1314571,
1314982,
1315161,
1315163,
1315173,
1315184,
1315186,
1315188,
},
["Torre Primacial"] = {
281613,
},
["Corte da Morte"] = {
281712,
},
["Bile Torpe"] = {
281720,
},
["Brisa do Mar"] = {
281723,
},
["Espanares do Capitão"] = {
281725,
},
["Cinturão Encadeado de Âncora"] = {
281726,
},
["Inquietude"] = {
281735,
},
["Vento Mercante"] = {
281841,
},
["Test Pet"] = {
281878,
},
["Sabre-de-guerra Preto Cruel"] = {
281887,
},
["Sabre-de-guerra Branco Cruel"] = {
281888,
},
["Corcel Ósseo Branco Cruel"] = {
281889,
},
["Corcel Ósseo Preto Cruel"] = {
281890,
},
["Peixe Secreto"] = {
281910,
},
["EXPLODOMÁTICO 9000"] = {
377680,
},
["Dádiva do Vento"] = {
288304,
},
["Infiltração"] = {
282119,
},
["Braçadeiras de Cetim do Combatente Sinistro"] = {
282165,
282166,
},
["Cinto de Cetim do Combatente Sinistro"] = {
282169,
282170,
},
["Calças de Cetim do Combatente Sinistro"] = {
282176,
282177,
},
["Meias-luvas de Cetim do Combatente Sinistro"] = {
282192,
282193,
},
["Botas de Cetim do Combatente Sinistro"] = {
282195,
282196,
},
["Manto de Cetim do Combatente Sinistro"] = {
282275,
282276,
},
["Arco do Combatente Sinistro"] = {
282278,
282281,
},
["Guarda-braços de Malha do Combatente Sinistro"] = {
282288,
282289,
},
["Cinta de Malha do Combatente Sinistro"] = {
282291,
282292,
},
["Perneiras de Malha do Combatente Sinistro"] = {
282303,
282305,
},
["Manoplas de Malha do Combatente Sinistro"] = {
282307,
282308,
},
["Botinas de Malha do Combatente Sinistro"] = {
282310,
282311,
},
["Guarda-braços de Couro do Combatente Sinistro"] = {
282313,
282314,
},
["Cinta de Couro do Combatente Sinistro"] = {
282319,
282320,
},
["Perneiras de Couro do Combatente Sinistro"] = {
282322,
282323,
},
["Manoplas de Couro do Combatente Sinistro"] = {
282325,
282326,
},
["Botinas de Couro do Combatente Sinistro"] = {
282328,
282329,
},
["Cajado Intuitivo do Combatente Sinistro"] = {
282344,
282345,
},
["Evocar Bombômatos de Pavio Curto"] = {
282460,
},
["Synchronous Thread - Aura"] = {
282465,
},
["Cerzindo o Tempo"] = {
282473,
},
["Evocar Boneco-alvo Ub3r-aprimorado"] = {
282485,
},
["Evocar Ub3r-sentin3l4 MK X8.0"] = {
282519,
},
["Inventar!"] = {
298196,
298221,
},
["Corcel Kultireno"] = {
282682,
},
["Carapaça Umbrática"] = {
295271,
},
["Bastão de Encantamento de Iwen"] = {
282748,
287494,
},
["Custódia das Profundezas"] = {
292650,
},
["Couro de Naga"] = {
298441,
298442,
300789,
},
["Blindagem de Platina"] = {
299869,
},
["Receptáculo Cinzelado do Combatente Sinistro"] = {
282804,
282805,
},
["Abotocador do Combatente Sinistro"] = {
282807,
282808,
},
["Destruidor de Tempestaço do Combatente Sinistro"] = {
282810,
282811,
},
["Cetro Mágico do Combatente Sinistro"] = {
282855,
282857,
},
["Arma de Haste do Combatente Sinistro"] = {
282860,
282861,
},
["Estoque do Combatente Sinistro"] = {
282863,
282864,
},
["Magilâmina do Combatente Sinistro"] = {
282866,
282867,
},
["Quebra-deque do Combatente Sinistro"] = {
282869,
282870,
},
["Alfanje do Combatente Sinistro"] = {
282872,
282873,
},
["Escudo do Combatente Sinistro"] = {
282878,
282879,
},
["Guarda-braços de Placa do Combatente Sinistro"] = {
283237,
283238,
},
["Exemplo"] = {
282930,
},
["Ub3r-módulo: Boneco de Treinamento"] = {
283094,
},
["Ub3r-módulo: Bombômatos de Pavio Curto"] = {
283098,
},
["Ub3r-módulo: Sentin3l4 MK X8.0"] = {
283100,
},
["Cabeça de Tridente"] = {
283101,
},
["Cabo de Tridente"] = {
283102,
},
["Lendo Pergaminho"] = {
430024,
},
["Cinta de Placa do Combatente Sinistro"] = {
283240,
283241,
},
["Grevas de Placa do Combatente Sinistro"] = {
283243,
283244,
},
["Manoplas de Placa do Combatente Sinistro"] = {
283247,
283248,
},
["Botas de Placa do Combatente Sinistro"] = {
283250,
283251,
},
["Evocar Placa"] = {
283455,
291486,
},
["Jogar Pãozinho de Semente Âmbar"] = {
283511,
},
["Aturdido"] = {
376238,
},
["Balão de Cavalo"] = {
283740,
},
["Balão de Murloc"] = {
283741,
},
["Balão de Lobo"] = {
283744,
},
["Plano de Fuga de Rhan'ka"] = {
283910,
},
["Suprimentos Roubados"] = {
438517,
},
["Zap!"] = {
456414,
},
["Taça de Vinho"] = {
1264653,
},
["Barganha de Bwonsamdi"] = {
288186,
},
["Contrato da 7ª Legião"] = {
284275,
284293,
284294,
},
["Contrato da Brigada da Honra"] = {
284277,
284296,
284297,
},
["Palavras de Akunda"] = {
284357,
},
["Ruína do Mar"] = {
304108,
},
["Coletar Almas"] = {
284447,
},
["Pulso Acelerado"] = {
318266,
318492,
318496,
},
["Bundle of Hard Wood Trap (DNT)"] = {
284729,
},
["Tomar Posto Avançado"] = {
284919,
284920,
284921,
284922,
284923,
284924,
284925,
284926,
284927,
284928,
284929,
284930,
284932,
},
["Dádiva de N'Zoth"] = {
295689,
},
["Calções do Mar Profundo Fortificados"] = {
285085,
},
["Luvas do Mar Profundo Fortificadas"] = {
285086,
},
["Botas de Brumescama Fortificadas"] = {
285087,
},
["Grevas de Brumescama Fortificadas"] = {
285088,
},
["Cinturão de Tempestaço Fortificado"] = {
285089,
},
["Guarda-pernas de Tempestaço Fortificados"] = {
285090,
},
["Botas da Tempestade Fortificadas"] = {
285091,
},
["Perneiras da Tempestade Fortificadas"] = {
285092,
},
["Calções do Mar Profundo Temperados"] = {
285093,
},
["Luvas do Mar Profundo Temperadas"] = {
285094,
},
["Botas de Brumescama Temperadas"] = {
285095,
},
["Grevas de Brumescama Temperadas"] = {
285096,
},
["Cinturão de Tempestaço Temperado"] = {
285097,
},
["Guarda-pernas de Tempestaço Temperados"] = {
285098,
},
["Botas da Tempestade Temperadas"] = {
285099,
},
["Perneiras da Tempestade Temperadas"] = {
285100,
},
["Poção Humanizadora"] = {
285343,
},
["Fã de Camisetas"] = {
285357,
},
["Pedra de Regresso do Ancião Lunar"] = {
285362,
},
["Pedra de Regresso Adorável de Ligeirinho Coração"] = {
285424,
},
["Fluxo Congelado"] = {
285471,
},
["Surto de Jakamita"] = {
285475,
},
["Ferocidade do Skrog"] = {
285482,
},
["Poder dos Bocanera"] = {
285489,
},
["Tocado pela Lua"] = {
285495,
},
["Orgulho de Gurubashi"] = {
285499,
},
["Fantasia de Cabeça de Dragão Azul"] = {
285519,
},
["Fantasia de Cabeça de Dragão Verde"] = {
285520,
},
["Fantasia de Corpo de Dragão Azul"] = {
285521,
},
["Fantasia de Corpo de Dragão Verde"] = {
285522,
},
["Fantasia de Cauda de Dragão Azul"] = {
285523,
},
["Fantasia de Cauda de Dragão Verde"] = {
285524,
},
["Bile Corrosiva"] = {
1292185,
},
["Runa Vantus: Batalha de Dazar'alor"] = {
285591,
285639,
285640,
285641,
},
["_JKL - Item Targeting Test"] = {
285631,
},
["Máscara Tiki Encantada"] = {
285644,
},
["Isca de Arenque Escarlate"] = {
285706,
},
["Estilhaço de Vesara"] = {
285730,
},
["Revelando"] = {
331998,
},
["Apply Equipment"] = {
285842,
},
["Tarântula de Cristarrubra"] = {
285843,
},
["Aprimoramento de Posto Avançado"] = {
285881,
285962,
286355,
286412,
286668,
286756,
},
["Runa Vantus: Caldeirão das Tempestades"] = {
285902,
285925,
285926,
285927,
},
["De Peito Aberto"] = {
285958,
},
["Pedra de Regresso do Jardineiro Nobre"] = {
286031,
},
["Banquete Sanguinolento"] = {
286050,
287110,
287112,
},
["Sombras Replicantes"] = {
286121,
},
["Calibragem"] = {
286178,
},
["Decreto da Luz"] = {
286229,
},
["Manto Desgastado"] = {
286277,
},
["Pedra de Regresso do Engolidor de Fogo"] = {
286331,
},
["Salvaguarda do Gladiador"] = {
286341,
},
["Imprecação do Gladiador"] = {
286349,
305251,
305252,
},
["Pedra de Regresso do Folião da CervaFest"] = {
286353,
},
["Poder Empíreo"] = {
286390,
},
["Portal de Mascotes Interdimensional"] = {
286438,
},
["Mecântula"] = {
286472,
286478,
286514,
},
["Peninha"] = {
286474,
},
["Lagarto Trovejante Pigmeu"] = {
286482,
},
["Filho de Pa'kul"] = {
286483,
},
["Cria de Krag'wa"] = {
286484,
},
["Grandificamento"] = {
286559,
},
["Nada Pessoal"] = {
286573,
},
["Barata Mecânica"] = {
286574,
},
["Rato Leproso"] = {
286576,
},
["Alarmacão"] = {
286582,
},
["Dança de Chi-Ji"] = {
286585,
},
["Minitanque Aranha"] = {
286790,
},
["Correntes Infernais"] = {
286832,
},
["Aparição de Vime"] = {
286837,
},
["Concentração Ressonante"] = {
374543,
},
["Bifocais Biônicos SA-G4Z-3S"] = {
286865,
},
["Bifocais Biônicos SA-G4Z-3S Carregados"] = {
286866,
},
["Tecnóculos Telescópicos SA-G4Z-3S"] = {
286868,
},
["Tecnóculos Telescópicos SA-G4Z-3S Carregados"] = {
286869,
},
["Optovisores Ortogonais SA-G4Z-3S"] = {
286871,
},
["Optovisores Ortogonais SA-G4Z-3S Carregados"] = {
286872,
},
["Supralupas Sintéticas SA-G4Z-3S"] = {
286874,
},
["Supralupas Sintéticas SA-G4Z-3S Carregadas"] = {
286875,
},
["Pedra Sagaz do Alquimista"] = {
286922,
},
["Pedra Eternal do Alquimista"] = {
286923,
},
["Trovão Tectônico"] = {
286949,
},
["Contrabandista"] = {
287028,
287113,
},
["Reabotocador"] = {
287052,
},
["Fúria de Xuen"] = {
287055,
440837,
},
["Invocação Perversa"] = {
287059,
},
["Apito da Brigada dos Cidadãos"] = {
287080,
},
["Repercussões Atrozes"] = {
287093,
},
["Consertos de Emergência"] = {
291077,
},
["Convicção Íntegra"] = {
287126,
},
["Colheita Temporã"] = {
287251,
},
["Fulgor de Luz"] = {
287268,
},
["Indignação do Dragonete Gélido"] = {
287283,
},
["Cristal de Mana Coletado"] = {
287287,
},
["Viragem da Maré"] = {
287300,
},
["Promessa de Libertação"] = {
287336,
},
["Revelação Súbita"] = {
287355,
},
["Bastião da Força"] = {
287377,
},
["Poção do Olho Desvelador"] = {
287443,
287448,
287449,
},
["Sombra de Eluna"] = {
287467,
},
["Pacote de Explosivos"] = {
290190,
},
["Proteção Envolvente"] = {
287568,
287603,
},
["Baluarte dos Ancientes"] = {
287604,
},
["Aspiradeiro de Azerita"] = {
287634,
},
["Misturas do Boticário"] = {
287631,
},
["Lâminas Ecoantes"] = {
287649,
},
["Fome Sem Fim"] = {
287662,
},
["Pelo Deus do Sangue!"] = {
287688,
},
["Estratagema Superior"] = {
287699,
},
["Tiros Irrompentes"] = {
287707,
},
["Morte Negada"] = {
287717,
},
["Proteção Empírea"] = {
287729,
},
["Fúria de Trovejardus"] = {
287768,
},
["Pulsar Arcânico"] = {
287773,
},
["Talismã Ankh Ancestral"] = {
287774,
},
["Trocar Alvo"] = {
287803,
},
["Usar Canhão Portátil Improvisado"] = {
287816,
},
["Luta ou Fuga"] = {
287818,
},
["Terror da Mente"] = {
287822,
},
["Infusão Secreta"] = {
287829,
},
["Pacto de Bwonsamdi"] = {
364915,
},
["V.I.G.O.R. Ativado"] = {
287915,
},
["Sobrecarga Oscilante"] = {
287917,
},
["Bálsamo da Natureza"] = {
287938,
},
["Espelho do Destino Entrelaçado"] = {
287999,
},
["Sendeiro"] = {
288006,
},
["Tanzil"] = {
288009,
},
["Barreira de Diamante"] = {
288034,
},
["Pão de Baga Selvagem"] = {
288029,
},
["Carne com Batata e Especiarias"] = {
288033,
},
["Elemental Jorrante"] = {
288046,
},
["Papagaio Decente"] = {
288054,
},
["Ferocidade Descontrolada"] = {
288056,
},
["De Tocaia"] = {
288079,
},
["Aço Frio, Sangue Quente"] = {
288080,
},
["Pensamento Veloz"] = {
288121,
},
["G.A.N.A."] = {
288173,
},
["Definir Nível da Pedra-chave: 14"] = {
288227,
},
["Definir Nível da Pedra-chave: 13"] = {
288228,
},
["Definir Nível da Pedra-chave: 12"] = {
288229,
},
["Definir Nível da Pedra-chave: 11"] = {
288230,
},
["Definir Nível da Pedra-chave: 10"] = {
288231,
},
["Definir Mapa da Pedra-chave: Atal'Dazar"] = {
288235,
},
["Definir Mapa da Pedra-chave: Angra do Facão"] = {
288237,
},
["Definir Mapa da Pedra-chave: Repouso do Rei"] = {
288239,
},
["Definir Mapa da Pedra-chave: Santuário da Tempestade"] = {
288241,
},
["Definir Mapa da Pedra-chave: Cerco de Boralus"] = {
288242,
},
["Definir Mapa da Pedra-chave: Templo de Sethraliss"] = {
288243,
},
["Definir Mapa da Pedra-chave: MEGAMINA!!!"] = {
288244,
},
["Definir Mapa da Pedra-chave: Terra Podre"] = {
288246,
},
["Definir Mapa da Pedra-chave: Tol Dagor"] = {
288247,
},
["Definir Mapa da Pedra-chave: Mansão Capelo"] = {
288248,
},
["Acrescentar Afixo de Pedra-chave: Infestada"] = {
288250,
},
["Invocação de Yu'lon"] = {
289521,
},
["Garra Pontiaguda de Kimbul"] = {
288328,
},
["Magus dos Mortos"] = {
288417,
},
["Patanegra"] = {
288438,
},
["Batida na Bigorna"] = {
288452,
},
["Sentinela da Costa Negra"] = {
288486,
},
["Quimera do Vale Gris"] = {
288495,
},
["Kodo Assustado"] = {
288499,
},
["Sabre-da-noite Umbero"] = {
288503,
},
["Sabre-da-noite Kaldorei"] = {
288505,
},
["Sabre-da-noite Arenoso"] = {
288506,
},
["Comida de Ravassauro"] = {
288515,
},
["Vida Mágica"] = {
288555,
},
["Intuição Primeva"] = {
288570,
},
["Rajada de Cyclarus"] = {
288582,
},
["Pulante do Charco Azul"] = {
288587,
},
["Pulante do Charco Amarelo"] = {
288589,
},
["Detetive Rai"] = {
288592,
},
["Gotícula de Água de Hydrath"] = {
288595,
},
["Arvoroso Sempre-ardente"] = {
288597,
},
["Água-viva do Caos"] = {
288598,
},
["Zur'aj, o Esgotado"] = {
288600,
},
["Mapa de Patrulha da 7ª Legião"] = {
288601,
},
["Mapa de Patrulha da Brigada da Honra"] = {
288602,
},
["Glória da Alvorada"] = {
288634,
},
["Cavalo Marinho de Água Salgada"] = {
288711,
},
["Chifrancião Couro Pétreo"] = {
288712,
},
["Terrorasa Sedento de Sangue"] = {
288714,
},
["Caçador Empanturrado de Sangue"] = {
288720,
},
["Escama Trovejante Insular"] = {
288721,
},
["Égua Reanimada"] = {
288722,
},
["Crolusco Casco-rubi"] = {
288735,
},
["Crolusco Casco-lazúli"] = {
288736,
},
["Sabre-da-lua da Sacerdotisa"] = {
288740,
},
["Poder Sedutor"] = {
288749,
},
["Transformação Caótica"] = {
288754,
},
["Prancha de Nodoso"] = {
288758,
},
["Lâmina Rúnica Sangrenta"] = {
289339,
},
["Jukebox de Meerah"] = {
288851,
},
["Bebê Couro Pétreo"] = {
288867,
},
["Guinchador Courasa"] = {
288868,
},
["Carniçal Apodrecido"] = {
288870,
},
["Costagulhinha"] = {
288875,
},
["Hora da Colheita"] = {
288878,
363560,
364392,
},
["Filhote Pena Sombria"] = {
288889,
},
["Vigilante Crepuscular Albino"] = {
288890,
},
["Zumbidor Ferrão-de-Fogo"] = {
288895,
},
["Lorde Latington"] = {
288901,
},
["Linguaçoite"] = {
288910,
},
["Buguinho"] = {
288914,
},
["Dragonetinho Escama Trovejante"] = {
288916,
},
["Polvo Carmesim"] = {
288919,
},
["Conventículo Traiçoeiro"] = {
288953,
},
["Tomo dos Sussurros Sombrios Empapado de Sangue"] = {
288956,
},
["Prosperidade no Caos"] = {
288973,
},
["De Olhos Abertos"] = {
288979,
},
["G.M.O.D."] = {
289083,
},
["Aniquilador dos Ventos de Dazar'alor"] = {
289101,
},
["Aro de Olho-de-kraken Imbuído"] = {
289174,
},
["Aro de Olho-de-kraken Brasonado"] = {
289175,
},
["Aro de Olho-de-kraken Vivaz"] = {
289180,
},
["Aro de Olho-de-kraken Eterno"] = {
289181,
},
["Capucho Sobressalente de Patrulheira Sombria"] = {
291148,
},
["Gás de Kelp'thar"] = {
289209,
},
["Anjo da Cura: Brynja"] = {
289277,
},
["RPPM Debug 1"] = {
289281,
},
["RPPM Debug 2"] = {
289285,
},
["RPPM Debug 3"] = {
289287,
},
["RPPM Debug 4"] = {
289289,
},
["Glifo das Marés"] = {
289312,
289313,
},
["Estouro de Selvageria"] = {
289314,
},
["Estratégia de Saída"] = {
289322,
},
["Caranguejo Rabugento"] = {
289330,
},
["Lançar Âncora"] = {
289337,
},
["Glifo de Rastro da Tempestade"] = {
289356,
},
["Vigia Guirlanda-da-noite"] = {
289359,
},
["Invocação Pandêmica"] = {
289364,
},
["Raid Buff and Debuff applications [DNT]"] = {
289369,
},
["Eco de Eluna"] = {
289474,
},
["Esplendor Incandescente"] = {
289522,
},
["Calafrio Perene"] = {
289525,
},
["Caixa de Música Proudmore"] = {
289531,
},
["Bufê de Café da Manhã da Presa de Ouro"] = {
289533,
},
["Tigela de Baiacu Chamejante"] = {
289536,
},
["Borrasca Glacial"] = {
289555,
},
["Robô Gorila Reconstruído"] = {
289604,
},
["Aranha Mecânica Reconstruída"] = {
289605,
},
["Filhote de Albatroz"] = {
289606,
},
["Morceguinho Carmesim"] = {
289622,
},
["Corvo de Cobalto"] = {
289629,
},
["Enguia Abissal Violeta"] = {
289633,
},
["Bruce"] = {
289639,
},
["Construir Aranha Mecânica"] = {
289815,
},
["Construir Gorila Mecânico"] = {
289816,
},
["Caminhada Espiritual"] = {
289849,
},
["Bombardeiro Empesteado"] = {
289887,
},
["Arremessador de Glaives"] = {
289888,
},
["Abertura"] = {
303579,
376808,
412574,
412740,
1313734,
},
["Grogue das Dez Terras"] = {
289982,
},
["Encantamento Primevo"] = {
290028,
},
["Pó Crepuscular"] = {
290031,
},
["Hino do Zelo"] = {
290032,
},
["Dreno de Tinta"] = {
290118,
},
["Extrair Joia"] = {
290119,
},
["Ub3r-construção"] = {
290121,
},
["Sonhador Silveriano"] = {
290132,
},
["Familiar Vulpino"] = {
290133,
},
["Javalus, Suíno da Boa Sorte"] = {
290134,
},
["Rojão do Poder da Horda"] = {
290151,
},
["Rojão do Orgulho do Leão"] = {
290152,
},
["Transmorfador Etéreo"] = {
290154,
},
["Alma Capturante"] = {
290219,
},
["Granada de Praga Desintoxicada"] = {
290225,
},
["Estampa de Moeda"] = {
290234,
},
["Aptidão do Grão-faz-tudo"] = {
290240,
},
["Caminho Dourado"] = {
290243,
},
["Luz do Mar"] = {
290249,
},
["Jóquei de Mecanoide"] = {
290255,
},
["Lembrança dos Altaneiros"] = {
290280,
},
["Maravilhasa 2.0"] = {
290328,
},
["Arrancar Gema"] = {
290333,
},
["Sabor da Vitória"] = {
292137,
},
["Âmbar do Entardecer"] = {
290364,
},
["Safira do Brilhantismo"] = {
290365,
},
["Esmeralda do Vigor"] = {
290367,
},
["Diamante do Sustento"] = {
290370,
},
["Topázio Estrela"] = {
290371,
},
["Turmalina Crepitante"] = {
290372,
},
["Chouriço de Boralus"] = {
290472,
290473,
},
["Jogo de Chá Enfeitiçante"] = {
290483,
},
["Leitura"] = {
303993,
},
["Jogo dos Cascos Mestre"] = {
290618,
},
["Lançador de Fogos de Artifício de Azerita"] = {
290627,
},
["Receber Espada"] = {
292237,
},
["Estandarte de Guerra de Reagrupamento"] = {
290636,
},
["Brilho Dourado"] = {
455486,
},
["Unidade Aérea R-21/X"] = {
290718,
},
["Entalhe"] = {
296625,
},
["Pedra do Alquimista Imbuída"] = {
291085,
},
["Pedra do Alquimista Brasonada"] = {
291086,
},
["Supralupas Sintéticas Brasonadas"] = {
291090,
},
["Tecnóculos Telescópicos Brasonados"] = {
291092,
},
["Bifocais Biônicos Brasonados"] = {
291094,
},
["Optovisores Ortogonais Brasonados"] = {
291096,
},
["Atirar Baiacu de Brilho"] = {
291110,
291112,
291114,
291117,
291119,
},
["Caranguejito"] = {
291203,
},
["Bicôncio"] = {
291214,
},
["Rãzinha"] = {
291215,
},
["Escaminha"] = {
291223,
},
["Trigger Event: Quest \"Tooling Around Vol'dun\""] = {
291242,
},
["Salmorita Flamejante"] = {
291301,
},
["Salmorita Âmbar"] = {
291304,
},
["Salmorita Jade"] = {
291305,
},
["Salmorita Lazúli"] = {
291309,
},
["Salmorita Violeta"] = {
291310,
},
["Receptáculo Consagrado do Andarilho Espiritual"] = {
291371,
},
["Extraindo..."] = {
291485,
},
["Mecarrastejante Enferrujado"] = {
291492,
},
["Garrapétrea"] = {
291513,
},
["Espírito Desobediente"] = {
291515,
},
["Vespa-cometa"] = {
291517,
},
["Armadilha de Sucata"] = {
291552,
378041,
},
["Baoh-Xi"] = {
291533,
},
["Caça-ventos Lazúli"] = {
291537,
},
["Ondarraia Liberta"] = {
291538,
},
["Espírito da Primavera"] = {
291547,
},
["Enxameante Kor'thik"] = {
291548,
},
["Aguilhante Brilhâmbar"] = {
291549,
},
["Cria de Garalon"] = {
291553,
},
["Orgulhíneo Voraz"] = {
291560,
},
["Reencantamento"] = {
291620,
},
["Kill Credit to Player Only"] = {
345526,
},
["Recalibrar"] = {
303521,
363152,
},
["Destrancar Grilhões"] = {
291851,
},
["Jogar Mecapetisco"] = {
291863,
},
["Impacto de PEM"] = {
291961,
},
["Transportador Ultrasseguro: Gnomecan"] = {
291981,
},
["Armadilha Engraxada"] = {
292061,
},
["Alga Tigrina"] = {
292187,
},
["Ondarraia Ankoana"] = {
292407,
},
["Flor da Rocha"] = {
292408,
},
["Beijo da Serpente"] = {
292409,
},
["Flor do Rei"] = {
292410,
},
["Aerorraia Azshari"] = {
292419,
},
["Raiz Enlameada"] = {
292423,
},
["Folha do Mar"] = {
292424,
},
["Flor-da-maré"] = {
292425,
},
["Kill Credit: Find a Recipe"] = {
292440,
},
["Tempestade Nímbus"] = {
295812,
},
["Extração"] = {
407051,
407054,
},
["Baqueta das Peles Trovejantes"] = {
292677,
292686,
293076,
},
["Retornando"] = {
292764,
},
["A trama do tempo - Linha Sincrônica de Delormi"] = {
292767,
},
["Linha Sincrônica"] = {
292946,
},
["Presente Imorredouro de Azeroth"] = {
294951,
298278,
298279,
298280,
},
["Resistência de Obleron"] = {
293025,
298370,
298383,
},
["Resistência de Obleron x2"] = {
293026,
},
["Proteção Irredutível"] = {
299538,
299539,
299540,
299541,
},
["Invocação da Mãe da Vida"] = {
299510,
299511,
299512,
299513,
},
["Julgamento de Gnomecan"] = {
301013,
},
["Hipnose Prismática"] = {
293404,
},
["Fedor de Peixe"] = {
293511,
},
["Pedra de Transporte de Silas"] = {
293642,
},
["Óculos de Peixes Secretos"] = {
293671,
},
["Ampola da Cura Contínua de Silas"] = {
293795,
},
["Glifo da Inteligência de Dalaran"] = {
293801,
},
["Poção de Prosperidade de Silas"] = {
293945,
293946,
},
["Caixa de Música do Perscrutador"] = {
294001,
},
["Dracolisco Real"] = {
294038,
},
["Santola Costestala"] = {
294039,
},
["Pedra dos Elementos"] = {
294117,
},
["Mecafelino X-995"] = {
294143,
},
["Poder Primevo"] = {
389987,
},
["Quebramundo Obsidiana"] = {
294197,
},
["Ampola Desintoxicante"] = {
294202,
},
["Nefarianinho"] = {
294206,
},
["Sininho"] = {
294211,
},
["Pintinha"] = {
294231,
},
["Carne-seca por Choque"] = {
294253,
},
["Pedra de Centelha Carregada"] = {
294254,
},
["Protocolo da Espinha de Ferro"] = {
294255,
},
["Bola de Borracha"] = {
294256,
},
["Fez de Voltrama"] = {
294257,
},
["Lesma do Mar Viscosa"] = {
294274,
},
["Lontra Viscosa"] = {
294275,
},
["Octópode Viscoso"] = {
294276,
},
["Presadente Viscoso"] = {
294277,
},
["Enguia Viscosa"] = {
294278,
},
["Caçassombra Viscoso"] = {
294279,
},
["Caranguejo-ermitão Viscoso"] = {
294280,
},
["Especiarias Secretas"] = {
295694,
298397,
},
["Submergir Estilhaços"] = {
294350,
},
["Talismã Tauren Ancestral"] = {
294378,
},
["Planador da Aliança"] = {
294383,
},
["Planador da Horda"] = {
294384,
},
["Tubarão Terrestre G99.99"] = {
302861,
},
["Ração Estufante"] = {
294422,
298372,
},
["Deterioração no Mergulho"] = {
294462,
},
["Equipado com Laminosserra"] = {
294703,
},
["Indumentária: Induto do Brigão"] = {
294522,
294523,
},
["Presaferro do Senhor das Feras"] = {
294568,
},
["Lobo de Guerra do Senhor das Feras"] = {
294569,
},
["Espetos de Obleron"] = {
294578,
298363,
298379,
},
["Espetos de Obleron x2"] = {
294587,
},
["Espetos de Obleron x3"] = {
294588,
},
["Ventos de Obleron"] = {
294592,
298368,
298381,
},
["Ventos de Obleron x2"] = {
294593,
},
["Ventos de Obleron x3"] = {
294594,
},
["Talismã de Obleron"] = {
294597,
298369,
298382,
},
["Talismã de Obleron x2"] = {
294600,
},
["Talismã de Obleron x3"] = {
294601,
},
["Efemeridade de Obleron"] = {
294602,
298371,
298384,
},
["Efemeridade de Obleron x2"] = {
294603,
},
["Peçonha de Obleron"] = {
294609,
298365,
298380,
},
["Peçonha de Obleron x2"] = {
294610,
},
["Poção de Cura Costeira dos Brigões"] = {
294622,
},
["Poção de Batalha da Agilidade dos Brigões"] = {
294625,
},
["Poção de Batalha da Força dos Brigões"] = {
294626,
},
["Poção de Batalha do Intelecto dos Brigões"] = {
294627,
},
["Avatar do Derramamento de Sangue"] = {
294632,
},
["Avatar do Oblívio"] = {
294633,
},
["Avatar do Guarda-sangue"] = {
294634,
},
["Comenda dos Arakkoas Proscritos"] = {
294666,
},
["Comenda da Ordem dos Despertos"] = {
294671,
},
["Comenda da Sociedade de Preservação de Bondebico"] = {
294675,
},
["Comenda dos Espreitapresa"] = {
294678,
},
["Comenda dos Orcs Lobo do Gelo"] = {
294680,
},
["Limpar Meia de Murloc"] = {
294692,
},
["Comenda do Conselho dos Exarcas"] = {
294702,
},
["Comenda dos Orcs Gargaveira"] = {
294704,
},
["Comenda da Defesa Sha'tari"] = {
294705,
},
["Peido"] = {
294717,
},
["Imbuir Coração de Azeroth"] = {
300948,
},
["Botas de Placa do Combatente Notório"] = {
294749,
294750,
},
["Manoplas de Placa do Combatente Notório"] = {
294752,
294753,
},
["Grevas de Placa do Combatente Notório"] = {
294755,
294756,
},
["Escudo do Combatente Notório"] = {
294758,
294759,
},
["Cinta de Placa do Combatente Notório"] = {
294761,
294762,
},
["Guarda-braços de Placa do Combatente Notório"] = {
294764,
294765,
},
["Alfanje do Combatente Notório"] = {
294767,
294768,
},
["Quebra-deque do Combatente Notório"] = {
294770,
294771,
},
["Magilâmina do Combatente Notório"] = {
294773,
294774,
},
["Estoque do Combatente Notório"] = {
294776,
294777,
},
["Arma de Haste do Combatente Notório"] = {
294779,
294780,
},
["Cetro Mágico do Combatente Notório"] = {
294782,
294783,
},
["Abotocador do Combatente Notório"] = {
294785,
294786,
},
["Destruidor de Tempestaço do Combatente Notório"] = {
294788,
294789,
},
["Receptáculo Cinzelado do Combatente Notório"] = {
294791,
294792,
},
["Cajado Intuitivo do Combatente Notório"] = {
294794,
294795,
},
["Botinas de Couro do Combatente Notório"] = {
294797,
294798,
},
["Manoplas de Couro do Combatente Notório"] = {
294800,
294801,
},
["Perneiras de Couro do Combatente Notório"] = {
294803,
294804,
},
["Cinta de Couro do Combatente Notório"] = {
294806,
294807,
},
["Guarda-braços de Couro do Combatente Notório"] = {
294809,
294810,
},
["Botinas de Malha do Combatente Notório"] = {
294812,
294813,
},
["Manoplas de Malha do Combatente Notório"] = {
294815,
294816,
},
["Perneiras de Malha do Combatente Notório"] = {
294818,
294819,
},
["Cinta de Malha do Combatente Notório"] = {
294821,
294822,
},
["Guarda-braços de Malha do Combatente Notório"] = {
294824,
294825,
},
["Arco do Combatente Notório"] = {
294827,
294828,
},
["Manto de Cetim do Combatente Notório"] = {
294830,
294831,
},
["Botas de Cetim do Combatente Notório"] = {
294833,
294834,
},
["Meias-luvas de Cetim do Combatente Notório"] = {
294836,
294837,
},
["Calças de Cetim do Combatente Notório"] = {
294839,
294840,
},
["Cinto de Cetim do Combatente Notório"] = {
294842,
294843,
},
["Braçadeiras de Cetim do Combatente Notório"] = {
294845,
294846,
},
["Esfera da Supressão"] = {
298292,
298418,
298419,
298420,
},
["Pérola de Mana Instável"] = {
294930,
},
["Dispositivo de Propulsão Submersível"] = {
294985,
},
["Geleia de Água-viva"] = {
294994,
},
["Estilhaço de Foco Apexis"] = {
295017,
},
["Estandarte da Lâmina Ardente"] = {
295037,
},
["Recipiente Maculado pela Vileza"] = {
295042,
},
["Evocar Oceano Hipercomprimido"] = {
295044,
},
["Toque do Sempiterno"] = {
298412,
298414,
298415,
298416,
},
["Fantom Aumentado"] = {
295070,
},
["Fantom Substancial"] = {
295071,
},
["Comenda dos Caçadores de Cabeças de Vol'jin"] = {
295101,
},
["Comenda da Mão do Profeta"] = {
295102,
},
["Vitalidade Drenada"] = {
295131,
},
["Rastro Lanhante"] = {
295133,
},
["Passofundo"] = {
295154,
},
["Ressonância da Veia do Mundo"] = {
295160,
295186,
295208,
295209,
298606,
298607,
298609,
298611,
},
["Vínculo Rancoroso"] = {
295175,
},
["Arreios do Rato-da-gorja"] = {
342780,
},
["Pacto Imortal"] = {
295193,
295198,
},
["Essência da Íris Focalizadora"] = {
298618,
298620,
298621,
298623,
},
["Maré Arrebatadora"] = {
295254,
},
["Granada de Sucata"] = {
295294,
},
["Psiquê Estilhaçada"] = {
344662,
},
["Garra de Gelo Couraçado"] = {
295386,
},
["Corcel Flanco Sangrento"] = {
295387,
},
["Lança do Oblívio"] = {
295391,
},
["Espetinho de Unagi"] = {
295402,
303788,
},
["Presente Insidioso"] = {
295501,
295508,
295513,
},
["Proteção do Marinheiro"] = {
295411,
296456,
},
["Angústia Desmedida"] = {
295427,
},
["Vigor Efêmero"] = {
295430,
},
["Consumição Indiscriminada"] = {
295440,
295962,
},
["Dor Fantasma"] = {
295446,
},
["Indumentária: Armadura da Trilha Amarantina"] = {
295447,
},
["Indumentária: Malha de Anéis da Caçada Atemporal"] = {
295464,
},
["Indumentária: Traje de Batalha Onírico Perseverante"] = {
295471,
},
["Relearn Engineering Quests - Tool of the Trade (DNT)"] = {
295515,
},
["Relearn Inscription Quests - Tool of the Trade (DNT)"] = {
295516,
},
["Lambada de Hati"] = {
295523,
},
["Indumentária: Paramentos do Vínculo Espiritual Sereno"] = {
295589,
},
["Vagem de Coral-profundo"] = {
295610,
},
["Equipar-se com Escudo"] = {
295646,
},
["Equipar-se com Luvas"] = {
295662,
},
["Ídolo Dourado"] = {
295732,
},
["Dínamo da Anulação"] = {
297384,
298281,
298282,
298284,
},
["Isquinha"] = {
377850,
},
["Força Vital Condensada"] = {
299312,
299313,
299314,
299315,
},
["Concha de Muda"] = {
295858,
},
["Lição do Clarividente"] = {
295948,
},
["Marcador de Caminhada Temporal de Warlords"] = {
295950,
},
["Égide Esfacelante"] = {
295963,
298391,
},
["Miasma Peculiar"] = {
295965,
298393,
},
["Eco de Azeroth"] = {
295978,
},
["Kill Credit: Chum collected"] = {
295996,
},
["A Maré Ascendente"] = {
299514,
299515,
299516,
299517,
},
["Artífice do Tempo"] = {
299506,
299507,
299508,
299509,
},
["Potencialização Esmeralda"] = {
296126,
},
["Poço da Existência"] = {
299524,
299526,
299527,
299528,
},
["Coletor de Metal Raro"] = {
296137,
},
["Jazida de Osmenita"] = {
296144,
},
["Depósito de Osmenita"] = {
296148,
},
["Arremessar Fruto"] = {
1249627,
},
["Cintilação de Escama Angelical"] = {
296206,
},
["Condutor de Vitalidade"] = {
299550,
299551,
299552,
299554,
},
["Lasca Prismática"] = {
296307,
},
["Alma Prismática"] = {
296309,
},
["Célula de Ânima Saqueada"] = {
296316,
},
["Visão da Perfeição"] = {
298084,
299296,
299297,
299298,
299299,
},
["Legado do Sumo Sacerdote"] = {
296485,
},
["Legado da Umbralâmina"] = {
296499,
},
["Legado do Grão-lorde"] = {
296502,
},
["Legado do Senhor da Batalha"] = {
296503,
},
["Legado do Matador"] = {
296504,
},
["Legado do Senhor da Morte"] = {
296507,
},
["CAREK-371"] = {
296597,
},
["Update Phases - The Stuff Dreams Are Made Of"] = {
297205,
},
["Gancho das Profundezas"] = {
296623,
},
["Montagem"] = {
296635,
298060,
299619,
307281,
366956,
370298,
401085,
1214328,
1214329,
},
["Desmontar Peixe"] = {
296750,
},
["Falcão Tocado pelo Sol"] = {
296759,
},
["Summon Mechaspider - Test Drive"] = {
296787,
},
["Mecaciclo Modelo W"] = {
296788,
},
["Sapatos de Montaria Infláveis"] = {
299971,
},
["Estandarte de Batalha dos Ramkahen"] = {
296806,
},
["Barda Confortável do Cavalgante"] = {
300027,
},
["Arcanismo Latente"] = {
296971,
305190,
},
["Tinta Condutora"] = {
296963,
},
["Teleporte para Silithus"] = {
460271,
},
["Corrente de Sofrimento"] = {
297104,
305188,
},
["Refeição Alimentadora Nutritiva de Geração Otimizada"] = {
297048,
297106,
297107,
},
["Olho de Theras"] = {
297061,
},
["Caldeirada Aromática"] = {
297074,
},
["Big Meca do Meca Donaldo"] = {
297080,
},
["Batata Canoa Assada"] = {
297083,
},
["Risole Frito no Abi'sal"] = {
297086,
},
["Carnisseca"] = {
297089,
},
["Sela-quedas"] = {
300031,
},
["Sangue do Inimigo"] = {
297969,
297970,
297971,
299039,
},
["Errante da Pilha de Sucata"] = {
297157,
},
[" Ânima da Vida e Morte"] = {
297365,
298286,
298287,
298288,
},
["Espírito da Preservação"] = {
297961,
297964,
297965,
299149,
},
["Filha de Torcali"] = {
297560,
},
["Sentença Deferida"] = {
302645,
},
["Placas de Casco do Passo Leve"] = {
299712,
},
["Mochila-foguete de Ferrúgia"] = {
1299345,
},
["Caminhante das Águas dos Pescadores"] = {
299583,
},
["Orbis Cristallum"] = {
297849,
},
["Pipocador da Xique-xique"] = {
297860,
},
["Arremesso de Esponja"] = {
297894,
},
["Varinha do Dilúvio"] = {
297977,
},
["Pacto da Aceleração"] = {
297989,
298016,
},
["Pacto da Versatilidade"] = {
297993,
297999,
},
["Pacto da Maestria"] = {
297995,
298002,
},
["Pacto do Acerto Crítico"] = {
298009,
298011,
},
["8.2 Missions - Horde - Troops Unlocked"] = {
298041,
},
["8.2 Missions - Alliance - Troops Unlocked"] = {
298042,
},
["Pedra de Regresso de Digitalização Holográfica"] = {
298068,
},
["Selador Bêntico"] = {
298109,
},
["Galinha-foguete de Emergência"] = {
299099,
},
["Insígnia da Resistência Ferrúgia"] = {
298151,
420222,
},
["Zin'antida"] = {
298143,
},
["Poção de Batalha Superior da Agilidade"] = {
298146,
298731,
},
["Poção de Batalha Superior do Intelecto"] = {
298152,
298743,
},
["Poção de Batalha Superior do Vigor"] = {
298153,
298749,
},
["Poção de Batalha Superior da Força"] = {
298154,
298752,
},
["Poção Superior de Pele de Aço"] = {
298155,
298736,
},
["Poção de Reconstituição"] = {
298157,
298740,
},
["Égide das Profundezas"] = {
299237,
299238,
299239,
299240,
},
["Ub3r-módulo: P.U.L.A.²"] = {
298188,
298255,
},
["Ub3r-módulo: Ub3r-bobina"] = {
298189,
298257,
},
["Ub3r-módulo: Canhão de Sucata"] = {
298191,
298256,
},
["Protocolo de Transferência"] = {
298208,
},
["Atirar Veneno"] = {
298209,
},
["Condensar Veneno"] = {
298210,
},
["Poção de Proximidade Potencializada"] = {
298225,
298728,
},
["Poção de Determinação Focada"] = {
298317,
298746,
},
["Memória de Sonhos Lúcidos"] = {
299300,
299302,
299304,
299305,
},
["Luz Bioluminescente"] = {
298358,
},
["Mollie"] = {
298367,
},
["Acrescentar afixo de Pedra-chave: Ceifadora"] = {
298378,
},
["Seiva Viva"] = {
298429,
},
["Inteligência do Maquinista"] = {
298431,
298433,
300770,
},
["Restauração Oceânica"] = {
298438,
298515,
},
["Multiplicador de Força"] = {
298439,
298440,
},
["Reverberações Persistentes"] = {
298561,
},
["Fissura Estalante"] = {
298562,
},
["Tremores Violentos"] = {
298563,
},
["Poder do Racha-mundos"] = {
298564,
},
["Rechace"] = {
435286,
435292,
435296,
435298,
},
["Caldeira das Chamas"] = {
298601,
298603,
298604,
298605,
},
["Runa Vantus: Palácio Eterno"] = {
298625,
298639,
298647,
298648,
},
["Urro Revigorante"] = {
298719,
},
["Pó do Crepúsculo"] = {
298721,
},
["Encantamento da Maré"] = {
298722,
},
["Frasco Maior das Correntes Marítimas"] = {
298836,
298845,
},
["Frasco Maior das Profundezas Infinitas"] = {
298837,
298848,
},
["Frasco Maior do Horizonte Vasto"] = {
298839,
298852,
},
["Frasco Maior da Correnteza"] = {
298841,
298855,
},
["Frasco Maior Místico"] = {
298859,
},
["Caldeirão Místico Maior"] = {
298861,
298864,
},
["Simulador Oceânico"] = {
298869,
},
["Dádiva do Clarividente"] = {
298884,
},
["Labareda Avassaladora"] = {
298891,
},
["Socapa Necrótica"] = {
306095,
},
["Blingtron 7000"] = {
298926,
298930,
},
["Fantasia Barata de K'thir"] = {
298948,
},
["Tributo de Ignan"] = {
298952,
},
["Mergulhador da Fossa"] = {
298955,
},
["Pedra do Alquimista Esmagadora"] = {
298996,
},
["Pedra do Alquimista Elevada"] = {
298997,
},
["Guarda-pernas de Osmenita Reforçados"] = {
298999,
},
["Guarda-pernas de Osmenita Cingidos"] = {
299000,
},
["Cinturão Reforçado de Osmenita"] = {
299002,
},
["Cinturão Cingido de Osmenita"] = {
299003,
},
["Supralupas Sintéticas EL3-V4-D4S"] = {
299005,
},
["Supralupas Sintéticas EL3-V4-D4S Carregadas"] = {
299006,
},
["Tecnóculos Telescópicos EL3-V4-D0S"] = {
299008,
},
["Tecnóculos Telescópicos EL3-V4-D0S Carregados"] = {
299009,
},
["Bifocais Biônicos EL3-V4-D0S"] = {
299011,
},
["Bifocais Biônicos EL3-V4-D0S Carregados"] = {
299012,
},
["Optovisores Ortogonais EL3-V4-D0S"] = {
299014,
},
["Optovisores Ortogonais EL3-V4-D0S Carregados"] = {
299015,
},
["Aro de Olho-de-leviatã Esmagador"] = {
299017,
},
["Aro de Olho-de-leviatã Elevado"] = {
299018,
},
["Botas Desencavadas Reforçadas"] = {
299020,
},
["Botas Dragadas Cingidas"] = {
299021,
},
["Perneiras Desencavadas Reforçadas"] = {
299023,
},
["Perneiras Dragadas Cingidas"] = {
299024,
},
["Botas Galgarroca Reforçadas"] = {
299026,
},
["Botas Galgarroca Cingidas"] = {
299027,
},
["Grevas Galgarroca Reforçadas"] = {
299029,
},
["Grevas Galgarroca Cingidas"] = {
299030,
},
["Luvas de Seda-marinha Reforçadas"] = {
299032,
},
["Luvas de Seda-marinha Cingidas"] = {
299033,
},
["Calções de Seda-marinha Reforçados"] = {
299035,
},
["Calções de Seda-marinha Cingidos"] = {
299036,
},
["Chocantemente Eficaz"] = {
299087,
},
["Varinha de Absorção"] = {
299101,
},
["Rádio do Mercado Negro Criptografado"] = {
299127,
},
["Escanear Banco de Dados"] = {
299140,
},
["Pacificador de Gnomecan"] = {
299158,
},
["Mecaranha Forjada de Sucata"] = {
299159,
},
["Resistor de Ferrúgia"] = {
299170,
},
["Ondas no Espaço"] = {
299306,
299307,
299309,
299310,
},
["Nimbo Galvanizador"] = {
299388,
},
["Chamado de Fogo"] = {
299391,
},
["Chamado do Raio"] = {
299392,
},
["Óculos do Observador de Abelhas"] = {
299445,
},
["Pergaminho do Poder Explosivo"] = {
300366,
300384,
},
["Contrato: Ankoanos"] = {
299661,
299665,
},
["Contrato: Libertos"] = {
299662,
299668,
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
["Estandarte de Ferrúgia"] = {
299846,
},
["Ímã de Geleia"] = {
299858,
},
["Queimadura de Fusão"] = {
299906,
},
["Loop Lógico de Manutenção"] = {
299909,
},
["Elo-bit Reinicializando"] = {
299910,
},
["Bexiga Cheia de Ar"] = {
303326,
},
["Resistência a Ácido"] = {
300025,
},
["Manto Colorido de Montebanco"] = {
300047,
},
["Estandarte de Guerra da Aliança"] = {
300104,
},
["Pendão de Guerra da Aliança"] = {
300108,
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
},
["Elo-bit em Curto"] = {
300127,
},
["Elo-bit Protetor"] = {
300128,
},
["Mestre do Lixo"] = {
300134,
},
["Pedra Divinatória"] = {
300539,
},
["Defletores Anodizados"] = {
300140,
},
["Pendão de Guerra da Horda"] = {
300141,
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
[" Corcel da Maré Rubro"] = {
300153,
},
["Corcel da Maré Prateado"] = {
300154,
},
["Garra-mecânica"] = {
301054,
},
["Microrrobô XD"] = {
301055,
},
["Mochila Antigravidade"] = {
302677,
},
["Torreta de Bolso de Ferrúgia"] = {
302841,
},
["Gangue dos Azucrinatrons"] = {
302882,
378032,
},
["Dragonetinho Fantasmagórico"] = {
300367,
},
["Viajar para Tiragarde"] = {
300372,
},
["Minimante"] = {
300387,
},
["Recebendo Reforços"] = {
336010,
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
},
["Aprimorar Sinapses"] = {
300612,
},
["Multiplicador de Potência"] = {
300788,
},
["Criar Glória-da-ascenção"] = {
300692,
},
["Alma Resiliente"] = {
300695,
},
["Poção da Fúria Descontrolada"] = {
300714,
300751,
},
["Porta das Sombras"] = {
441570,
441571,
},
["Poção da Recomposição Selvagem"] = {
300741,
300754,
},
["Criar Radicerne"] = {
300798,
},
["Marés Rodopiantes"] = {
300805,
},
["Baluarte Místico"] = {
300813,
},
["Compêndio Altaneiro da Cisão"] = {
300830,
},
["Poder Gosmento"] = {
300835,
},
["Compêndio Altaneiro das Tempestades"] = {
300913,
},
["Saltídeo Aventureiro"] = {
300934,
},
["Enferrujado"] = {
408106,
},
["Bateria de Mana Engenhosa"] = {
300969,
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
},
["Garra-robô Perdida"] = {
301053,
},
["Microrrobô 8D"] = {
301056,
},
["Rolar"] = {
337294,
},
["Morde-ossos"] = {
301136,
},
["Robozinho Aracnoide"] = {
301137,
},
["Zéfiro do Cume"] = {
301157,
},
["Gosmícula Ecoante"] = {
301162,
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
339799,
},
["Poção de Cura Abissal"] = {
301308,
301312,
},
["Cereal Farpas Metálicas Enferrujadas"] = {
301358,
},
["Manta de Sela da Brisa do Mar"] = {
301367,
},
["Mecabytes"] = {
301392,
},
["Espinho Perfurante"] = {
379983,
},
["Obter Escama Carregada"] = {
301522,
},
["Calafrio Peçonhento"] = {
301576,
301834,
},
["Poção de Cura Espiritual"] = {
307192,
},
["Relíquia do Império Negro"] = {
301628,
},
["Ecos Gladiatoriais"] = {
301641,
},
["Corrente da Alma"] = {
444666,
444667,
},
["Poção de Mana Espiritual"] = {
307193,
},
["Raio Tesselado"] = {
301753,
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
["Poção da Clareza Mental"] = {
301981,
},
["Bexiga Cheia de Água"] = {
301984,
},
["Arrotador Repulsivo"] = {
301985,
},
["Ziggy"] = {
301992,
},
["Carnífice da Cripta"] = {
301996,
},
["Plangíria"] = {
302003,
},
["Couro Desencavado"] = {
302010,
},
["Escama Pétrea"] = {
302015,
},
["BUM-TÁSTICO 3000"] = {
302021,
},
["Asa do Caos Incorrupto"] = {
302143,
},
["Mapa do Tesouro Perdido de Zem'lan"] = {
302150,
302933,
},
["Compêndio Altaneiro das Marés Rodopiantes"] = {
302187,
},
["Anteparo do Mecaciclo Resgatado"] = {
302258,
},
["Coração de um Campeão"] = {
302273,
},
["Dispositivo de Orientação Remota"] = {
302307,
302308,
},
["Transmissão de Aperfeiçoamento da Perfeição"] = {
302348,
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
["Garganta do Caos"] = {
1235531,
},
["Anima da Vida Concentrada"] = {
343816,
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
},
["Azeroth Mini: Izira Engreneira"] = {
303052,
},
["Azeroth Mini: Robochave"] = {
303144,
},
["Base de Exibição de Azeroth Mini: Gnomecan"] = {
302445,
},
["Azeroth Mini: Superchispa"] = {
303054,
},
["Azeroth Mini: Erazmin"] = {
303056,
},
["Azeroth Mini: Multifresa"] = {
303062,
},
["Pernas de Nadador"] = {
302459,
},
["Navegação Intraoceânica"] = {
302467,
},
["Vasculhando"] = {
304621,
},
["Digitalizador Semifacetado"] = {
302476,
},
["Kill Credit: Scrying Stone used"] = {
302481,
},
["Relicário Aquoso"] = {
304545,
},
["Sangue Coalescente do Dominado"] = {
302498,
},
["Ambientalista Bêntico"] = {
302502,
},
["Azeroth Mini: Neno Pechadas"] = {
303059,
},
["Azeroth Mini: Bitola Blocão"] = {
303058,
},
["Azeroth Mini: Gasganete"] = {
303053,
},
["Tromba D'água"] = {
302579,
306146,
},
["Azeroth Mini: Roadtrogg"] = {
303035,
},
["Azeroth Mini: HK-8"] = {
303057,
},
["Azeroth Mini: Rei Gnomecan"] = {
303055,
},
["Azeroth Mini: Rolha Guardagago"] = {
303060,
},
["Azeroth Mini: Devastatrônico"] = {
303061,
},
["Negociação Caótica"] = {
302696,
},
["Troféu do Bate-rango da CervaFest"] = {
362988,
},
["Bocada do Leviatã"] = {
302773,
},
["Intempérie Arcana"] = {
304471,
},
["Algas Luminosas"] = {
302776,
},
["Azeroth Mini: Safroneta"] = {
303063,
},
["Flor Atrativa"] = {
302906,
},
["Evocar Zoatroide"] = {
302918,
},
["Sifão"] = {
324003,
},
["Potência Prodigiosa"] = {
302986,
302988,
},
["Regeneração Instável"] = {
302987,
},
["Subcamada Irradiada"] = {
303003,
},
["Coração Arcano"] = {
303006,
},
["Leal até o Fim"] = {
303007,
},
["Marés Ondulantes"] = {
303008,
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
["Édito dos Ímpios"] = {
303036,
},
["Aumentar Peças Sobressalentes"] = {
303112,
},
["Baiacu Explosivo"] = {
303133,
},
["Caçador de Pesadelos"] = {
303134,
},
["Resource Proc Spell (DNT)"] = {
303137,
},
["Azeroth Mini: Pascal-R31"] = {
303169,
},
["Azeroth Mini: Bichômato"] = {
303172,
},
["Visão do Óbito"] = {
303277,
303455,
},
["Bainha Cerimonial Ankoana"] = {
303325,
},
["Botão Marinho Vibrante"] = {
303334,
},
["Supimpa"] = {
303346,
},
["Espinhos Paralisantes"] = {
303350,
305191,
},
["Fez"] = {
303352,
},
["Carga Bioelétrica"] = {
303353,
},
["Frenesi Delirante"] = {
303356,
},
["Projétil Peçonhento"] = {
303358,
},
["Lança Calafrienta"] = {
303361,
},
["Experiência dos Guardiões Libertos"] = {
303362,
},
["Desmontagem"] = {
303378,
304000,
},
["Experiência dos Guardiões Ankoanos"] = {
303426,
},
["Máscara Sem-rosto do Audacioso"] = {
303459,
},
["Coral Sanguinário"] = {
303499,
444435,
444455,
},
["Desemaranhar"] = {
303515,
},
["Caranguejo-ermitão Particularmente Sábio"] = {
303541,
},
["Decifração"] = {
303556,
},
["Coral Navalha"] = {
303564,
303573,
304877,
},
["Tomada"] = {
303591,
},
["Máscara Sem-rosto dos Aflitos"] = {
303600,
},
["Elementalinho Irradiado"] = {
303608,
},
["Enchendo..."] = {
303688,
},
["Algosma Luminosa"] = {
303696,
},
["Tempestade dos Eternos"] = {
303718,
303732,
303733,
303734,
303735,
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
["Conflito e Tribulação"] = {
303834,
303835,
303836,
303837,
},
["Anel do Amante Amaldiçoado"] = {
303854,
304922,
},
["Concha Abissal"] = {
303856,
303857,
},
["Ódio da Corte"] = {
303872,
},
["Recompensa Rara Comprada"] = {
303882,
},
["Flag Tracking Quest [DNT]"] = {
455457,
455458,
455459,
455460,
455462,
455463,
1255976,
1305952,
},
["Carnívoro das Profundezas"] = {
303893,
},
["Defesas Enguiletrificadas"] = {
303919,
},
["Influência do Encantador"] = {
303937,
},
["Morde-chocado"] = {
303953,
},
["Mapa da Última Veia do Mundo"] = {
303988,
303989,
},
["Chave de Corda Miúda"] = {
303990,
},
["Livro dos Libertos"] = {
303994,
},
["Patuá Entalhado Ankoano"] = {
303995,
},
["Peneirando"] = {
303998,
},
["Glifo das Profundezas Sombrias"] = {
304029,
304030,
},
["Glifo de Fúria Vaporífera"] = {
304032,
304033,
},
["Glifo das Ondas Frias"] = {
304035,
304036,
},
["Peixe Anormal Fermentado"] = {
304037,
},
["Glifo de Abelhas Atrozes"] = {
304042,
},
["Abelhas Atrozes"] = {
304041,
},
["Bexiga Cheia de Tinta"] = {
304102,
},
["Vigor Beligerante"] = {
304109,
},
["Sucata Enferrujada"] = {
304110,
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
["Defensor de Pandária"] = {
304134,
},
["Descanso da Natureza"] = {
304139,
},
["Insígnia do Caçador de Magos"] = {
304146,
},
["Voltar Feitiço"] = {
304151,
},
["Memória das Profundezas"] = {
304550,
},
["Botas de Placa do Combatente Portentoso"] = {
306086,
306087,
},
["Manoplas de Placa do Combatente Portentoso"] = {
306084,
306085,
},
["Grevas de Placa do Combatente Portentoso"] = {
306082,
306083,
},
["Escudo do Combatente Portentoso"] = {
306310,
306312,
},
["Cinta de Placa do Combatente Portentoso"] = {
306080,
306081,
},
["Guarda-braços de Placa do Combatente Portentoso"] = {
306078,
306079,
},
["Alfanje do Combatente Portentoso"] = {
305852,
305853,
},
["Quebra-deque do Combatente Portentoso"] = {
305850,
305851,
},
["Magilâmina do Combatente Portentoso"] = {
305848,
305849,
},
["Estoque do Combatente Portentoso"] = {
305846,
305847,
},
["Arma de Haste do Combatente Portentoso"] = {
305844,
305845,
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
["Botinas de Couro do Combatente Portentoso"] = {
304413,
304414,
},
["Manoplas de Couro do Combatente Portentoso"] = {
304416,
304417,
},
["Perneiras de Couro do Combatente Portentoso"] = {
304419,
304420,
},
["Cinta de Couro do Combatente Portentoso"] = {
304422,
304423,
},
["Guarda-braços de Couro do Combatente Portentoso"] = {
304425,
304426,
},
["Botinas de Malha do Combatente Portentoso"] = {
304428,
304429,
},
["Manoplas de Malha do Combatente Portentoso"] = {
304431,
304432,
},
["Perneiras de Malha do Combatente Portentoso"] = {
304434,
304435,
},
["Cinta de Malha do Combatente Portentoso"] = {
304437,
304438,
},
["Guarda-braços de Malha do Combatente Portentoso"] = {
304440,
304441,
},
["Arco do Combatente Portentoso"] = {
304443,
304444,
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
["Kill Credit: Third Page Found"] = {
304518,
},
["Kill Credit: Second Page Found"] = {
304519,
},
["Kill Credit: First Page Found"] = {
304520,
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
304566,
304567,
},
["Botas de Cetim do Combatente Portentoso"] = {
304569,
304570,
},
["Meias-luvas de Cetim do Combatente Portentoso"] = {
304572,
304573,
},
["Calças de Cetim do Combatente Portentoso"] = {
304575,
304576,
},
["Cinto de Cetim do Combatente Portentoso"] = {
304578,
304579,
},
["Braçadeiras de Cetim do Combatente Portentoso"] = {
304581,
304582,
},
["Lanterna Marinha Telúmina"] = {
304620,
},
["Disciplina dos Lamionda"] = {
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
304662,
},
["Visgo de Lodo"] = {
304663,
},
["Escudo Voltaicoide"] = {
304665,
},
["Guarda Mareante"] = {
304668,
},
["Totem do Mar"] = {
304672,
},
["Totem da Tormenta"] = {
304675,
},
["Glândula Odorífera de Dracolisco"] = {
304692,
},
["Barbatana Alfa"] = {
304696,
},
["Ataque do Búzio"] = {
304697,
},
["Pérola do Abismo"] = {
304699,
},
["Conchavalha"] = {
304701,
},
["Barbatanas Afiadas"] = {
304711,
},
["Gotícula das Marés"] = {
304715,
305271,
},
["Célula de Ânima Voraz"] = {
304898,
},
["Arnês de Canaz Almamorta"] = {
343635,
},
["Preço Divino"] = {
440337,
},
["Trans-mogu-rificação"] = {
305123,
},
["Orbe da Restauração de Sanidade"] = {
307870,
},
["Cajado Intuitivo do Combatente Portentoso"] = {
305170,
305171,
},
["Serpente Negra de N'Zoth"] = {
305182,
},
["Rastrear Alma"] = {
305453,
},
["Criar Broto-de-viúva"] = {
305580,
},
["Mecanostruz Gnomecano"] = {
305592,
},
["Redimensionando"] = {
305716,
325346,
},
["Criar Tocha-da-vigília"] = {
305761,
},
["Criar Botão-da-morte"] = {
305764,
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
["Proteção da Morte Necrótica"] = {
305824,
306200,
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
},
["Abotocador do Combatente Portentoso"] = {
305861,
305862,
},
["Cetro Mágico do Combatente Portentoso"] = {
305937,
305938,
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
305953,
305954,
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
["Pedra do Alquimista Inigualável"] = {
305992,
},
["Pedra do Alquimista Desperta"] = {
305993,
},
["Pedra do Alquimista Desvinculada"] = {
305994,
},
["Lendo Pedra de Pecado"] = {
306069,
},
["Armadura Pessoal X-52"] = {
306131,
313633,
},
["Orbe de Animatéria"] = {
306318,
},
["Rosnador dos Lobo do Gelo"] = {
306421,
},
["Hiena da Caravana"] = {
306423,
},
["[DNT] Start Conversation"] = {
331128,
331135,
331137,
331139,
},
["Doce Etéreo"] = {
306426,
},
["Excesso de Glicose"] = {
306453,
},
["Elixir Toletoso"] = {
306464,
},
["Runa Vantus: Ny'alotha, a Cidade Desperta"] = {
306481,
306482,
306483,
306506,
},
["Frenesi de Raiva"] = {
306548,
},
["[DNT] Dark Sermon Cover"] = {
306619,
},
["Decreto Elísio"] = {
440341,
},
["Drenar Ânima"] = {
310984,
},
["Potencializar Ashjra'kamas"] = {
307026,
},
["Caldeirão Eterno"] = {
307087,
307151,
307153,
307154,
307157,
},
["Poção da Agilidade Espectral"] = {
307159,
},
["Poção das Sombras Endurecidas"] = {
307160,
},
["Poção da Clareza Espiritual"] = {
307161,
},
["Poção do Intelecto Espectral"] = {
307162,
},
["Poção do Vigor Espectral"] = {
307163,
},
["Poção da Força Espectral"] = {
307164,
},
["Antipeçonha Espiritual"] = {
307165,
},
["Frasco de Poder Espectral"] = {
307185,
},
["Frasco de Vigor Espectral"] = {
307187,
},
["Óleo do Núcleo Sombrio"] = {
320798,
},
["Óleo do Embalsamador"] = {
321389,
},
["Aprendendo Segredos de N'Zoth"] = {
315104,
},
["Pedra-vulto"] = {
307143,
},
["Pedra em Minério"] = {
307144,
},
["Frasco Eterno"] = {
307166,
},
["Poção do Vislumbre das Sombras"] = {
307196,
},
["Caos Ecoante"] = {
318280,
318485,
318486,
1225880,
},
["Salta Selvas do Explorador"] = {
307256,
},
["Trilheiro das Dunas do Explorador"] = {
307263,
},
["Rikki"] = {
307264,
},
["Totem de Alargamento"] = {
307378,
},
["Poção dos Exorcismos Potencializados"] = {
307494,
},
["Poção do Fogo Fantasma"] = {
307495,
},
["Poção do Despertar Divino"] = {
307496,
},
["Poção de Fixação Mortal"] = {
307497,
},
["Montar Marreta Tonal"] = {
307426,
},
["Fagulha Radiante"] = {
440336,
},
["Carrilhão Limpo"] = {
307486,
},
["Sylvananica"] = {
307654,
},
["Minduin"] = {
307655,
},
["Chave-mestra de Laestrita"] = {
346245,
},
["Servo de N'Zoth"] = {
313172,
},
["EotJ: Add Points (200)"] = {
307836,
},
["EotJ: Add Points (300)"] = {
307838,
},
["Lança do Bastião"] = {
440331,
},
["Serpeterna Enfeitiçada"] = {
307932,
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
["Documentos Capturados"] = {
308022,
},
["Localizador de Ressonância"] = {
308023,
},
["Morelita de Ânima"] = {
308067,
},
["Espalhando Esporos"] = {
308071,
},
["Ratrevido, o Trapaceiro"] = {
308078,
},
["Yun da Boa Sorte"] = {
308087,
},
["15º Aniversário do WoW"] = {
308212,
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
["Margarida"] = {
308369,
},
["Banquete Surpreendentemente Palatável"] = {
308458,
},
["Banquete do Hedonismo Glutônico"] = {
308403,
308462,
},
["Kill Credit: Fragment Collected"] = {
308551,
319846,
319847,
},
["Ilusão: Areia Cortante"] = {
308594,
},
["Ilusão: Frio Espectral"] = {
308706,
},
["Pedra de Regresso do Viajante Eterno"] = {
308742,
},
["Onividente de Ny'alotha"] = {
308814,
},
["Abelha na Ânfora"] = {
308817,
},
["Regresso para Tranquillien"] = {
308841,
},
["Acrescentar Afixo de Pedra-chave: Encantadora"] = {
308844,
},
["Formando Constructo"] = {
308879,
},
["Pelego Calejado Pesado"] = {
308897,
},
["[DNT]"] = {
1271534,
1271535,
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
},
["Bomba de Ânima"] = {
329037,
},
["Tambores da Ferocidade Mortífera"] = {
309658,
},
["Cinto Afrouxado"] = {
309222,
},
["Aplicando Argila"] = {
309343,
},
["Dedos Grudentos"] = {
309429,
},
["Glifo de Porções Opulentas"] = {
309443,
},
["Porções Opulentas"] = {
309441,
},
["Leta"] = {
309516,
},
["Esvoaceira Ensolarada"] = {
309519,
},
["Lépida Carmesim"] = {
309522,
},
["Coleta nas Terras Sombrias"] = {
309524,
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
["Agilidade Eterna"] = {
309534,
},
["Baluarte Eterno"] = {
309535,
},
["Contusão Negra"] = {
309563,
},
["Alma Iluminada"] = {
309608,
},
["Intelecto Eterno"] = {
309609,
},
["Regresso Abrigado"] = {
309610,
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
},
["Graça Eterna"] = {
309621,
},
["Vigor Ascendido"] = {
309622,
},
["Revelação Pecaminosa"] = {
309623,
},
["Orientação Celestial"] = {
309627,
},
["Barra de Elétio Encantada"] = {
309636,
},
["Estilhaço Sagrado"] = {
309644,
},
["Ativar Opção Extra"] = {
309670,
},
["Tocando Gaita de Foles"] = {
309678,
},
["Máscara Sem-rosto da Ponte Destruída"] = {
310007,
},
["Máscara Sem-rosto da Noite Longa"] = {
310008,
},
["Máscara Sem-rosto da Imaginação Sombria"] = {
310010,
},
["Erupção Espinhal"] = {
313113,
},
["Obtendo Lucro: Mais 200"] = {
310089,
},
["Galho de Rebanho de Gorm"] = {
310105,
311721,
},
["Carapaça Psíquica"] = {
314585,
314621,
},
["Forma da Alma"] = {
441764,
441765,
},
["Vistanegra"] = {
310195,
},
["Kill Credit - Codex Looted"] = {
310223,
},
["Obtendo Lucro: Mais 100"] = {
310242,
},
["Obtendo Lucro: Mais 50"] = {
310243,
},
["Conversation - Decipher Lens"] = {
310313,
},
["Conversa - Criar Conexões"] = {
310316,
},
["Conversa - Ser Notado"] = {
310318,
},
["Disfarce de D'yet"] = {
310339,
},
["Armas de Ordem"] = {
440345,
},
["Granada Quebra-nozes"] = {
321271,
},
["Mina Terrestre Sombria"] = {
321283,
},
["Botas Redistribuidoras de Embalo"] = {
330914,
},
["P3G4-4LM4"] = {
330338,
},
["Microcapacitor Necrostático"] = {
332979,
332992,
},
["Aumentador de Alvo Óptico"] = {
321536,
},
["Mira Reflexiva Infraverde"] = {
321535,
},
["Gerador de Buraco de Minhoca: Terras Sombrias"] = {
310535,
},
["Isca de Linguado Perdido"] = {
331688,
},
["Isca de Olho-de-tauren Iridescente"] = {
331692,
},
["Isca de Lúcio Guelraprata"] = {
331690,
},
["Isca de Peixe-esqueleto Esburacado"] = {
331695,
},
["Isca de Piranha Espinhapina"] = {
331699,
},
["Isca de Thade Elísio"] = {
331698,
},
["Vara de Pescar dos Corretores - Aura de Isca"] = {
310674,
},
["Espalhar Pó de Fada"] = {
310677,
},
["Arrancar Ânima"] = {
310724,
},
["Ampola de Gosma Cáustica"] = {
310763,
},
["Vestimenta Ritualística Kyriana"] = {
310863,
314669,
},
["Manto de Malha Umbrática"] = {
310898,
},
["Bornal do Artesão"] = {
332684,
},
["Asas de Biguilim"] = {
341685,
},
["Sopro da Morbidez"] = {
311185,
311186,
311187,
311188,
},
["Poder Elísio"] = {
357996,
364930,
},
["Centelha da Inspiração"] = {
311214,
311215,
311216,
311217,
},
["Ampola da Autopreservação"] = {
311248,
},
["Certificado de Explorador"] = {
311270,
},
["Força do Guardião"] = {
311308,
311309,
311310,
311311,
},
["Kill Credit: Calibrated Mawstone Used"] = {
311381,
},
["Jogar Pó de Bufália"] = {
311385,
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
["Édito do Roubo de Túmulos"] = {
311649,
},
["Códice da Mente Plácida"] = {
311424,
324029,
},
["Baralho de Indomável"] = {
311444,
},
["Runa Vantus: Castelo de Nathria"] = {
311453,
311685,
},
["Édito da Fortitude de Outro Mundo"] = {
311461,
},
["Édito dos Brados de Batalha de Outro Mundo"] = {
311462,
},
["Visões Aglutinantes"] = {
311600,
},
["Kill Credit -Latchpick Looted"] = {
311607,
},
["Kill Credit - Lens Looted"] = {
311608,
},
["Baralho de Repouso"] = {
311625,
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
["Regresso para o Repouso de Faol"] = {
311643,
},
["Insígnia dos Rajani"] = {
311646,
},
["Insígnia do Acordo de Uldum"] = {
311647,
},
["Pedra Purificadora"] = {
311651,
},
["Visgo Pestífero"] = {
312833,
},
["Pergaminho de Teleporte do Nexus"] = {
311678,
},
["Pergaminho do Acampamento de Tirisfal"] = {
311681,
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
["Pergaminho da Barreira do Inferno"] = {
311711,
311800,
},
["Pergaminho da Floresta de Elwynn"] = {
311712,
},
["Comenda de Campo de Batalha"] = {
311724,
},
["Transporte para a Tumba de Uther"] = {
311749,
},
["Despejar Vermes"] = {
311786,
},
["Pergaminho de Karazhan"] = {
311798,
},
["Jarro da Pureza"] = {
311850,
},
["Jarro do Celeiro"] = {
311857,
},
["Jarra de Jade"] = {
311861,
},
["Doblete de Joia Revitalizante"] = {
311870,
},
["Transporte para a Clareira da Lua"] = {
311897,
},
["Sapo Marcado pelo Caos"] = {
312029,
},
["Filhotinho Marcado pelo Caos"] = {
312030,
},
["Vintage do Nomi"] = {
312049,
},
["Cancel Aura [DNT]"] = {
454716,
},
["Camada do E-Vapor"] = {
312169,
},
["Transformação Malévola"] = {
312455,
},
["Prazer da Violência"] = {
312643,
},
["Enxame Voraz"] = {
444301,
},
["Caos Disforme"] = {
312793,
312794,
312795,
312796,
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
["Runicervo Luz Onírica"] = {
312759,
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
["Predador Dourado"] = {
342334,
},
["Animácaro Trinador"] = {
312776,
},
["Terrorasa Pontargêntea"] = {
312777,
},
["Sacrifício Abnegado"] = {
312813,
},
["Reprimenda Ecoante"] = {
440333,
},
["Asas de Fada"] = {
331311,
},
["Isca de Ânima"] = {
313058,
},
["Tormento no Pote"] = {
313087,
},
["Garra de Obsidiana"] = {
313148,
313194,
},
["Concha Abissal Lampejante"] = {
313157,
313158,
},
["Fúria Espontânea"] = {
313168,
},
["Masoquista"] = {
313211,
},
["Superconfiante"] = {
313216,
},
["Último Agarrão"] = {
313246,
},
["Coisa do Além"] = {
313301,
},
["Encarar a Verdade"] = {
313377,
},
["Tisana Purificadora"] = {
313397,
},
["Imunidade à Gelogeada"] = {
317426,
},
["Toque do Sino"] = {
313480,
},
["Relúzia"] = {
313483,
},
["Carrilhão da Celeridade"] = {
313506,
},
["Correntes do Arrependimento"] = {
313512,
},
["Mesmerizador"] = {
313532,
},
["Voo do Dragão - Cobertura"] = {
313568,
},
["Retalhador de Psiquê"] = {
313640,
},
["Espalhar Pó de Alinto"] = {
313712,
},
["[DNT] Dummy"] = {
1256799,
},
["Manifesto da Loucura: Capítulo Um"] = {
313948,
},
["Drenando"] = {
1244510,
1245248,
},
["Manifesto da Loucura"] = {
314042,
},
["Send Event [DNT]"] = {
403036,
},
["Coágulo Gosmento"] = {
314070,
},
["Estilhaçar Filactério"] = {
314080,
},
["Bandeira de Desmonte"] = {
314081,
},
["Sino da Recordação"] = {
315988,
},
["Pó de Lótus-da-morte"] = {
314360,
315150,
},
["Pacto dos Espreita-almas"] = {
356262,
364739,
},
["Detritos da Alma Definhante"] = {
356254,
364937,
},
["Proteção da Avareza"] = {
314359,
},
["Cancelar Auras da Cena"] = {
314407,
},
["Osso Gostoso"] = {
314497,
},
["Fenda do Gladiador"] = {
314572,
314576,
},
["Enfurecer Libélume"] = {
314605,
},
["Ritual do Caos Ny'alothano"] = {
314631,
},
["Centelha de Força Resoluta"] = {
314671,
},
["Sopro do Espírito Sempiterno"] = {
314689,
},
["Sino de Vento Harmonioso"] = {
314737,
},
["Poder Cambiante"] = {
440344,
},
["Drenar Núcleo de Ânima"] = {
314924,
},
["Sintonizando Coração"] = {
314940,
},
["Eco das Eras"] = {
314988,
},
["Serpente das Nuvens Ebúrnea"] = {
315014,
},
["Grrloc Gigantesco"] = {
315132,
1305612,
},
["Imbuir a Chama Eterna"] = {
315152,
},
["Olho da Corrupção"] = {
315270,
},
["Muar"] = {
315221,
},
["Anubisath Marcado pelo Caos"] = {
315225,
},
["Cria de Colmeia Aqir"] = {
315229,
},
["Ra'kim"] = {
315231,
},
["Glub"] = {
315285,
},
["Acrescentar Afixo de Pedra-chave: Desperta"] = {
315287,
},
["C'Thufro"] = {
315290,
},
["Lebre Marcada pelo Caos"] = {
315297,
},
["Gato Marcado pelo Caos"] = {
315298,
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
["Bridão Espectral"] = {
315315,
},
["Ak'on Cheggo"] = {
315339,
},
["Tentáculo Corrompido"] = {
315353,
},
["Baforrível"] = {
315355,
},
["Escavador Aqir"] = {
315360,
},
["Malevolência do Gladiador"] = {
315362,
316008,
},
["Camelo Pigmeu"] = {
315363,
},
["Vigia da Duna Amaldiçoado"] = {
315367,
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
["Sifonar Ânima"] = {
315393,
},
["Serpente-guerreira Rajani"] = {
315427,
},
["Tomo da Iguarias Inefáveis"] = {
316389,
},
["Membro da Abominação"] = {
440346,
},
["Primoroso"] = {
315529,
315530,
315531,
},
["Expedito"] = {
315544,
315545,
315546,
},
["Versátil"] = {
315549,
315552,
315553,
},
["Grave"] = {
315554,
315557,
315558,
},
["Vislumbre de Clareza"] = {
315574,
318239,
},
["Vita Carregada"] = {
315586,
},
["Canalizador"] = {
315590,
315591,
315592,
},
["Lágrima de Azeroth"] = {
315613,
315629,
},
["Joias Voldunai Adornadas"] = {
315616,
},
["Cenoura com Temperos Exóticos"] = {
315623,
},
["Cobre de Guerra de Proudmore"] = {
315627,
},
["Tomo da Voz da Maré"] = {
315628,
},
["Insígnia de Soldado Morto"] = {
315638,
315649,
},
["Estatueta de Jani"] = {
315663,
},
["Morros Verdejantes de Esganavinha"] = {
315682,
},
["Caos Carregado"] = {
315736,
},
["Transmutar Cristal"] = {
315756,
},
["Draco dos Quatro Ventos"] = {
315847,
},
["Papa-carta"] = {
315987,
},
["Definir Mapa de Pedra-chave: Operação: Gnomecan - Ferro-velho"] = {
316052,
},
["Definir Mapa de Pedra-chave: Operação: Gnomecan - Oficina"] = {
316053,
},
["Espoliador do Deserto"] = {
316275,
},
["Celesterror Errante"] = {
316276,
},
["Pendurar Mordiscante Suculento"] = {
316317,
},
["Zangão Malevolente"] = {
316337,
},
["Zangão Farpassombra"] = {
316339,
},
["Enxameador Malévolo"] = {
316340,
},
["Parasita Contorcido"] = {
316343,
},
["Casco-veloz Esquivo"] = {
316493,
},
["Devorar Vitalidade"] = {
318294,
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
["Núcleo de Fusão em Colapso"] = {
316706,
},
["Lampejo de Perspicácia"] = {
318299,
},
["Canaz Vigoroso de Ren"] = {
316722,
},
["Xinlao"] = {
316723,
},
["R'feiçaum"] = {
316736,
316738,
316739,
316740,
316741,
},
["Verdades Sussurradas"] = {
316780,
},
["Alpaca Lã de Primavera"] = {
316802,
},
["Apêndice Retorcido"] = {
318481,
318482,
318483,
1227297,
},
["Soar o Chamado"] = {
316914,
},
["Colamentes da Desordem"] = {
316937,
},
["Um Chapeuzinho de Inverno"] = {
316934,
},
["Descenso Dracônico"] = {
316944,
},
["Olho Arrancado de N'Zoth"] = {
316985,
},
["Obelisco do Sol"] = {
316991,
},
["Recrutar Lanceiros de Ramkahen Veteranos"] = {
317057,
},
["Recrutar Fagulheiros Rajani Veteranos"] = {
317059,
},
["8.3 Missões - Acordo de Uldum - Tropas Desbloqueadas"] = {
317063,
},
["8.3 Missões - Rajani - Tropas Desbloqueadas"] = {
317064,
},
["Devastação do Crepúsculo"] = {
318276,
318477,
318478,
1225045,
},
["Pelino Quentinho de Sol"] = {
317177,
},
["Kit Barba-rente de Cortacacho"] = {
317204,
},
["Caveira Tocada pelo Caos"] = {
317210,
318407,
},
["Elixir Lamanegra"] = {
317216,
},
["Souvenir de Totem Tocado pelo Caos"] = {
317938,
},
["Coleira de Tentáculo do Caos"] = {
317219,
},
["Óculos do Caos Extremamente Sensíveis"] = {
317222,
},
["Estrelas Infinitas"] = {
318274,
318487,
318488,
1227211,
},
["Ilusão: Gume do Caos"] = {
317273,
},
["Evocando Emissário do Caos"] = {
317536,
},
["Peçonha Insidiosa"] = {
1302568,
},
["Flor-do-sossego"] = {
317741,
},
["Mordelícia Madura"] = {
317742,
},
["Potencialização Dracônica"] = {
317860,
},
["Tocar Flauta"] = {
338397,
339737,
346059,
},
["Cifra de Libertação"] = {
317978,
},
["Lumídia Sedosa"] = {
318051,
},
["Esfolasa do Mortífero"] = {
318052,
},
["Véspera do Véu Alado"] = {
318107,
},
["Matar"] = {
429378,
436464,
},
["Dissolvedor de Insetos"] = {
318164,
331009,
331015,
},
["[DNT] Credit - Chunk of Meat"] = {
318170,
},
["[DNT] Credit - Bug Meat"] = {
318173,
},
["[DNT] Credit - Void Meat"] = {
318180,
},
["Vitalidade Fervilhante"] = {
318270,
318495,
318499,
},
["Mente Afiada"] = {
318269,
318494,
318498,
},
["Inércia Mortífera"] = {
318268,
318493,
318497,
},
["Filhote de Farpassombra"] = {
318300,
318321,
318333,
},
["Verdade Inefável"] = {
318303,
318484,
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
["Exibição Particular"] = {
318593,
},
["Olhos que Tudo Veem"] = {
318571,
},
["Reni"] = {
318876,
},
["Cria um Pergaminho Selado de Apodrecimento d'Alma."] = {
319035,
},
["Combinando"] = {
319109,
420286,
463482,
1254539,
1255825,
1255826,
1255827,
1255828,
},
["Campo de Flores"] = {
319191,
},
["Cristal de Ânima Fraturado"] = {
319892,
},
["Propriedade das Terras Devastadas"] = {
319983,
},
["Coberto de Visgo"] = {
378423,
379011,
},
["Amigueza do Cabeça-de-pedra"] = {
343719,
},
["Sifão de Visgo"] = {
320616,
},
["Ferramentas de Niya: Carrapichos"] = {
320659,
},
["Ferramentas de Niya: Veneno"] = {
320660,
},
["Agite Bastante"] = {
320669,
},
["Salmo da Dor Rompida"] = {
336165,
},
["Sincelo Atroz"] = {
333393,
},
["Proteção do Triuno"] = {
333373,
},
["Garra de Endereth"] = {
337038,
},
["Bomboleadeira"] = {
321295,
},
["RSVP: Baronesa Vashj"] = {
321317,
321546,
},
["Gancho de Ceifar"] = {
330485,
},
["Caderneta de Planejamento de Festas de Temel"] = {
321443,
},
["Player Choice Window: Guests [DNT]"] = {
321451,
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
["Visão dos Truques"] = {
321578,
},
["RSVP: Alexandros Mograine"] = {
321586,
},
["RSVP: Capitã de Caça Korayn"] = {
321589,
},
["RSVP: Polemarco Adrestes"] = {
321591,
},
["RSVP: Rasgão e Cara-de-clava"] = {
321593,
},
["RSVP: Xufa"] = {
321597,
},
["RSVP: Guardião da Cripta Kassir"] = {
321599,
},
["RSVP: Droman Aliothe"] = {
321601,
},
["RSVP: Grão-mestre Vole"] = {
321603,
},
["RSVP: Kleia e Pelagos"] = {
321605,
},
["RSVP: Arquiteto da Peste Marileth"] = {
321607,
},
["RSVP: Sika"] = {
321609,
},
["Contrato: Decorações Tradicionais"] = {
321611,
},
["Contrato: Espelhos Misteriosos"] = {
321613,
},
["Contrato: Lembranças Mortais"] = {
321615,
},
["Contrato: Decoração 4"] = {
321617,
},
["Contrato: Rituais de Expiação"] = {
321619,
},
["Contrato: Vislumbre da Natureza Selvagem"] = {
321621,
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
["Contrato: Banda Cálice Perdido"] = {
321637,
},
["Contrato: Entretenimento 4"] = {
321639,
},
["Contrato: Chá das Cinco do Truco"] = {
321641,
},
["Contrato: Sobremesas Suntuosas"] = {
321643,
},
["Contrato: Surpresa de Cogumelos!"] = {
321645,
},
["Contrato: Acepipe 4"] = {
321647,
},
["Contrato: Voluntários Venthyr"] = {
321649,
},
["Contrato: Reservas de Litonatos"] = {
321651,
},
["Contrato: Exército Maldraxxi"] = {
321656,
},
["Contrato: Segurança 4"] = {
321658,
},
["Estaca de Ânima"] = {
326980,
},
["Poção da Essência Ofuscante"] = {
321899,
},
["Armamento Empíreo"] = {
345539,
345542,
345543,
},
["Fumaça Cegante"] = {
321985,
},
["Disfarce: Rato-da-gorja"] = {
322006,
},
["Frenesi Fugaz"] = {
322013,
},
["Poção de Ânima Sacrifical"] = {
322302,
},
["Colocando Flor de Ânima"] = {
322325,
},
["Elmo de Aço Umbrático"] = {
322590,
},
["Brafoneiras de Aço Umbrático"] = {
322593,
},
["Avigoramento do Bosque"] = {
322721,
},
["Estratagema Covarde"] = {
336747,
},
["Imbuir Catalisador"] = {
323169,
},
["Benefício: Água Imbuída em Ânima"] = {
323208,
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
["Chave do Andar 6"] = {
323596,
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
["Botinas de Alma"] = {
323609,
},
["Imbuir Espírito"] = {
323617,
},
["A Caçada"] = {
440340,
},
["Flagelação"] = {
440334,
},
["Vitalidade da Alma"] = {
323755,
},
["Torso Eterno"] = {
323760,
},
["Vínculos Eternos"] = {
323761,
},
["Atributos Sagrados"] = {
323762,
},
["Visgo Voraz"] = {
323826,
},
["Pó Alastrante"] = {
323836,
},
["Zagaia Fura-asa"] = {
323925,
},
["Iniciar Conversa"] = {
323934,
},
["Remover Cabeça"] = {
323959,
},
["Frasco de Espírito de Equipe"] = {
324038,
},
["Kit de Armadura Desolada Pesada"] = {
324088,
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
["Coletar Chama Eterna"] = {
324280,
},
["Kill Credit [DNT]"] = {
345283,
345284,
371173,
379042,
382910,
383711,
383720,
383721,
398425,
401143,
404863,
404886,
453108,
463341,
1237190,
1270789,
1286182,
},
["Longevidade Alquímica"] = {
324375,
},
["Longevidade Culinária"] = {
324376,
},
["Barda de Couro Desolado"] = {
324454,
},
["Libélumes no Barbante"] = {
343958,
},
["Corrupção - Inércia Mortífera 1"] = {
324680,
},
["Atributos Eternos"] = {
324773,
},
["Dismiss [DNT]"] = {
358933,
},
["Chakram da Morte"] = {
440343,
},
["Táticas da Caçada Selvagem"] = {
325066,
},
["Carrilhão de Untura"] = {
325142,
},
["Espetos de Ferro"] = {
351867,
},
["250 Estígias"] = {
325275,
},
["3 Almas Libertadas"] = {
325318,
},
["Kill Credit - Construct Parts"] = {
325387,
},
["Cifra de Relocação"] = {
325624,
},
["Ressonador Arcôntico"] = {
325651,
},
["Acalmar Pé-de-seda"] = {
325722,
326008,
},
["Enxame Adaptável"] = {
440342,
},
["Insígnia do Exército da Escuridão"] = {
325776,
},
["Fazer Oferenda"] = {
325786,
},
["Triunfo"] = {
353577,
364934,
},
["Frasco Curativo"] = {
1246659,
},
["Onda Primordial"] = {
440347,
},
["Pedra de Regresso de Ardena"] = {
326064,
},
["Dominando"] = {
326260,
},
["Trompa de Guerra do Barão"] = {
326315,
},
["Incinerador Coração Demoníaco"] = {
326390,
},
["16º Aniversário do WoW"] = {
326396,
},
["Bolo-surpresa Suturado"] = {
326411,
},
["Ping Stoneborn [DNT]"] = {
326442,
},
["Arremessar Guirlanda"] = {
326457,
},
["Chamar Cordi"] = {
326525,
},
["Arsenal de Heirmir: Pedra Preciosa Medular"] = {
326572,
},
["Lâmina Rúnica de Kein"] = {
326741,
},
["Bolsa de Rastejantes Sinistros"] = {
326750,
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
["Aro Espinhento"] = {
338388,
},
["Chamar Papa-mosca"] = {
327002,
},
["Restaurar Constructo"] = {
329065,
},
["Reforço Abominável"] = {
331389,
},
["Pisão Feelino"] = {
440196,
},
["Apanhando Sonhos"] = {
327166,
},
["Chamar Átticus"] = {
327203,
},
["Arremessar Gormíneo"] = {
327259,
339634,
346010,
},
["Armadilha de Ânima"] = {
327271,
},
["Redirecionamento Elemental"] = {
327273,
},
["Frente Fria"] = {
327284,
436573,
436577,
},
["RSVP: Cabeça-de-pedra"] = {
327299,
},
["RSVP: VIP 17"] = {
327303,
},
["RSVP: VIP 18"] = {
327308,
},
["RSVP: VIP 19"] = {
327313,
},
["RSVP: VIP 20"] = {
327318,
},
["Evocar Cadavraz"] = {
327360,
},
["Comando Disciplinar"] = {
327365,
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
["Garra-do-massacre Gigante"] = {
327405,
},
["Aranha de Guerra Cruel"] = {
327407,
327408,
},
["Potencial Expandido"] = {
327489,
},
["Fragmentos Glaciais"] = {
327492,
},
["Chamar Mart"] = {
327556,
},
["Chamar Rosatroz"] = {
327580,
},
["Valsa de Sangue"] = {
345431,
345432,
},
["Sibilante"] = {
327618,
},
["Decreto: Simpatia da Baronesa Vashj"] = {
327766,
},
["Decreto: Estima da Baronesa Vashj"] = {
327767,
},
["Decreto: Dom da Baronesa Vashj"] = {
327769,
},
["Determinação Imperturbável"] = {
327782,
327783,
327785,
},
["Arvorosinho"] = {
327824,
},
["Decomposição de Pimenta da Morte"] = {
327829,
},
["Ramo Rejuvenescedor"] = {
343656,
},
["Enredando Mefiles"] = {
327923,
},
["Visão Cega"] = {
328141,
},
["Chifre Consagrado de Deimorcego"] = {
328192,
},
["[PH] Potency Conduit - Class - Spec - Potency Trait 1"] = {
328242,
},
["Esquecer o Passado"] = {
328257,
},
["Meditação em Combate"] = {
328266,
},
["Restauração Sagrada"] = {
328301,
},
["Sepse"] = {
440332,
},
["Oferecer Pedra de Pecado"] = {
328524,
},
["Sorvedouro do Charco Derradeiro"] = {
328603,
},
["Dança Mortal"] = {
363736,
364438,
},
["Baralho de Negraluna: Indomável"] = {
328741,
},
["Perspectiva Dourada"] = {
328891,
},
["Ambição Florescente"] = {
328902,
},
["Brilho Invejável"] = {
328906,
},
["Evocar Flor de Vergônteo 02"] = {
328939,
},
["Summon Spriggan [DNT]"] = {
328942,
342036,
},
["Pecados Orgulhosos"] = {
329012,
},
["Extraindo Lembrança"] = {
336571,
336679,
337132,
337365,
337487,
339388,
339569,
339821,
340373,
340386,
},
["Teias de Aranha Extragrudentas"] = {
329023,
},
["Resistência ao Sagrado Limitada"] = {
329028,
},
["Pena Luxuosa"] = {
329049,
},
["Pata do Coelho Sombrio"] = {
329058,
},
["Estripar Hidra"] = {
329074,
},
["Acelerador Hidrodinâmico"] = {
329169,
},
["Aranhinhas!"] = {
329177,
},
["Espelho Deformado"] = {
335253,
},
["Música do Bastião"] = {
329289,
344873,
344912,
},
["Sinete dos Reis Atormentados"] = {
335266,
},
["Baralho de Negraluna: Voracidade"] = {
329446,
},
["Elo de Pau-dormido"] = {
329490,
},
["Broto de Putrissarça"] = {
329536,
},
["Atirar Fragmento"] = {
329582,
},
["Porção de Pretzels da CervaFest"] = {
329585,
},
["Pretzel de Cerveja da CervaFest"] = {
329593,
},
["Combinar Grânulos"] = {
329634,
},
["[DNT] Kill Credit: Throwin Skull"] = {
329660,
},
["Hastaguerra de Draka"] = {
329690,
350532,
},
["Inativador Gravimétrico"] = {
330744,
},
["Coral Carmesim"] = {
344806,
},
["Líquido Cáustico"] = {
329756,
},
["Correntes da Devastação"] = {
336735,
},
["Coragem Pontual"] = {
329778,
},
["Pedra do Tremor Profundo"] = {
336739,
},
["Totem da Garra de Sombra"] = {
329878,
331523,
},
["Brglhoso"] = {
329900,
},
["+20 de Engenharia de Shadowlands"] = {
329998,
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
["Metamorfo Liberto"] = {
330080,
330733,
330734,
330747,
330765,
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
["Dispositivo Quântico Inescrutável"] = {
330323,
348098,
},
["Acionar Equalizador de Ânima"] = {
330548,
},
["Máscara do Deus da Morte"] = {
330596,
},
["Oribisca"] = {
330634,
},
["Indumentária: Armadura de Tecido do Aspirante Medonho"] = {
330794,
330798,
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
["F4L-1NCE"] = {
330997,
331007,
},
["Tempestade Variólica"] = {
331011,
},
["Pústula Borbulhante"] = {
335966,
},
["Bomba de Raiz"] = {
331150,
},
["Brasas da Forja da Alma"] = {
336745,
},
["Rastreador de Demônio de Pedra"] = {
331263,
},
["Reserva do Embaixador"] = {
331354,
},
["Tutuzinho"] = {
331427,
},
["Disfarce de Constructo"] = {
331630,
},
["Calada da Noite"] = {
337539,
},
["Preparo Minucioso"] = {
331580,
},
["Duelista Inabalável"] = {
331584,
},
["Caçador de Emoções"] = {
331586,
},
["Destruir Núcleo Forjado em Almas"] = {
331674,
},
["Teach Legendary Powers (DNT)"] = {
331736,
},
["Insígnia de Feério Noturno"] = {
331869,
},
["Supercepa"] = {
334974,
},
["Amálgama de Pecado"] = {
331938,
331940,
331941,
331943,
331944,
331945,
331948,
331949,
331950,
332085,
332086,
332087,
332088,
332089,
332090,
332091,
332092,
332093,
332103,
332104,
332105,
332106,
332107,
332108,
332109,
332110,
332111,
332122,
},
["Poção de Cura de Alma Elevada"] = {
331974,
},
["Poção de Mana de Alma Elevada"] = {
331978,
},
["Bloqueio Sagrado"] = {
332121,
},
["Pedra de Pecado Esfacelada"] = {
332134,
},
["Equipamento do Rincão do Exílio"] = {
332194,
},
["Medrormônios"] = {
335177,
},
["Corrente de Gargono Enferrujada"] = {
332211,
},
["Creme Facial Luzente"] = {
332214,
},
["Guiiinch!"] = {
332235,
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
["Planador Navestruz"] = {
332308,
},
["Comedor de Almas do Gladiador Pecaminoso"] = {
332400,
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
["Tauralus Escolhido"] = {
332460,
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
["Presa de Sangue Pustulante"] = {
332478,
},
["Espinogorja"] = {
332480,
},
["Javacrânio de Cutilóssea"] = {
332482,
},
["Presa de Sangue Lúrido"] = {
332484,
},
["Chamado à Ação de Bron"] = {
333950,
},
["Pedras de Pecado"] = {
332563,
},
["Pó Onírico"] = {
418336,
},
["Harmonia Arcana"] = {
332769,
},
["Limpeza Poderosa"] = {
332770,
},
["Ressoar"] = {
351340,
},
["Terrorasa Hórrido"] = {
332882,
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
["Gargono da Inquisição"] = {
332923,
},
["Gargono de Pecádia"] = {
332927,
},
["Sifonar Tempestade"] = {
332928,
},
["Gargono da Cripta"] = {
332932,
},
["Gargono de Batalha do Desejo"] = {
332949,
},
["Fire Proc (DNT)"] = {
332950,
},
["Gargono de Batalha Tumular"] = {
333021,
},
["Gargona de Batalha Silêssa"] = {
333023,
},
["Devorador Leal"] = {
333027,
},
["Sortilégio Febril"] = {
333030,
},
["Explosão Perpétua Contida"] = {
356259,
364938,
},
["Do Ocaso à Aurora"] = {
337746,
},
["Patuá de Fortitude"] = {
337260,
},
["Raiva Imorredoura"] = {
355297,
},
["Aprender Projeto"] = {
335623,
},
["Bênção do Rei Sol"] = {
333313,
},
["Sementes do Crescimento Desenfreado"] = {
356218,
364735,
},
["Conduíte Elemental"] = {
356250,
364734,
},
["Disfarce de Casa Iracunda"] = {
333367,
},
["Pó-das-sombras Revigorante"] = {
340080,
},
["Disfarce de Possuído"] = {
333625,
},
["TEST - Optional Reagent Messaging (DNT)"] = {
333658,
333659,
333660,
},
["Baralho de Negraluna: Repouso"] = {
333721,
},
["Teia de Repouso"] = {
333734,
},
["Aranita Corada"] = {
333794,
},
["Iradinho"] = {
333795,
},
["Cria da Luz Vinculada"] = {
333796,
},
["Tomo Animado"] = {
333797,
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
["Pedreco"] = {
333819,
},
["Terrorasinha Carmesim"] = {
333865,
},
["Terrorasinha Violeta"] = {
333868,
},
["Baralho de Negraluna: Putrescência"] = {
333885,
},
["Essência Sombria"] = {
455640,
},
["Uma Canção Negra"] = {
334080,
},
["Poder JxJ do 9.0"] = {
334108,
},
["Pernalta Tranquila"] = {
334138,
},
["Garça Perolasa"] = {
334139,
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
["Criar Apanhador de Sonhos Feério"] = {
334176,
},
["Icor Cristalizado"] = {
334271,
},
["Luz Claudicante"] = {
334292,
},
["Sifonando Alma"] = {
334295,
},
["Polimorfia Imperfeita"] = {
334307,
},
["Suplício Nefasto"] = {
334311,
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
["Proeza Marcial Vasta"] = {
334345,
},
["Bicar Semente"] = {
334348,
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
["Arrasador de Clareira Espinogórjeo"] = {
334364,
},
["Muriácida Pálida"] = {
334365,
},
["Predador Pelo-rútilo Selvagem"] = {
334366,
},
["Falince da Lealdade"] = {
334382,
},
["Falince da Humildade"] = {
334386,
},
["Falince da Coragem"] = {
334391,
},
["Combinar Ferramentas"] = {
334397,
},
["Falince da Pureza"] = {
334398,
},
["Falince da Pureza Eterna"] = {
334403,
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
["Vela de Cuca Vermelha"] = {
334413,
},
["Barreira do Guardião"] = {
334428,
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
["Poção da Força Incomum"] = {
334436,
},
["Pedra da Alma \"Emprestada\""] = {
334438,
},
["Resíduo de Ânima"] = {
334443,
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
["Brasas Portáteis"] = {
334458,
},
["Mortívago da Restauração"] = {
334482,
},
["Chapéu de Festa Rosa"] = {
334499,
},
["Poder de Bryndaor"] = {
334501,
},
["Vínculo do Guarda-caça"] = {
344384,
344400,
},
["Órgão Devorador Gosmento"] = {
334512,
},
["Arma Rúnica Carmesim"] = {
334525,
},
["Máscara de Festividade Feéria"] = {
334537,
},
["Coroa do Íntegro"] = {
334548,
},
["Dominação do Sanguinávido"] = {
334580,
},
["Benesse de Koltirus"] = {
334583,
},
["Nuvem de Cinzas"] = {
334647,
},
["Cinzas Ofuscantes"] = {
334667,
},
["Lançar Armadilha de Espreita-almas"] = {
334670,
},
["Crônicas Ciclônicas"] = {
334680,
},
["Guantes do Eterno"] = {
334724,
},
["Tomo de Poder"] = {
334768,
386859,
},
["Coesão da Ala"] = {
334776,
},
["Penuvem Dourado"] = {
334789,
},
["Evocar Terogarra Prateado"] = {
334793,
},
["Zibelina"] = {
334796,
},
["Serpentinha Ofuscama"] = {
334798,
},
["Presença Inspiralada"] = {
334802,
},
["Fibra Enriquecida"] = {
334833,
},
["Trôpego Reanimado"] = {
334836,
},
["Treinamento de Gargono"] = {
334850,
},
["Lodo Cáustico"] = {
334863,
},
["Lodo Grudento"] = {
347411,
},
["Convocação de Guerra"] = {
334885,
},
["Reflexão Desesperadora"] = {
334886,
},
["Monstruosidade Frenética"] = {
334888,
},
["Certeza da Morte"] = {
334898,
},
["Ira Transbordante"] = {
334935,
},
["Chamas da Coragem"] = {
334962,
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
["Evocar Libélume Rosa"] = {
334989,
},
["Evocar Tartalisca-dragão Oliva"] = {
334991,
},
["Evocar Tartalisca Conchaprata"] = {
335050,
},
["Filhote Pata-d'ouro"] = {
335053,
},
["Evocar Vulpin Laranja"] = {
335060,
},
["Evocar Vulpin Vermelho"] = {
335062,
},
["Pernalta Dourado"] = {
335076,
},
["Evocar Garça Prateada"] = {
335080,
},
["Pernalta Devorado"] = {
335083,
},
["Índigo"] = {
335085,
},
["Potro Celestial Voluntarioso"] = {
335087,
},
["Abrasante"] = {
335099,
},
["Engolidor Impressionável"] = {
335102,
},
["Saltador"] = {
335214,
1305392,
},
["Gancho de Locomoção"] = {
335216,
},
["Senhor do Trovão"] = {
335229,
},
["A Muralha"] = {
335239,
},
["Senhor da Batalha"] = {
335274,
},
["Coletor de Dízimo"] = {
335276,
},
["Lira Eônica"] = {
335437,
},
["Oportunista"] = {
335451,
427054,
},
["Golpe Persistente"] = {
335458,
},
["Cara de Morcego"] = {
335484,
},
["Cadência de Fujieda"] = {
335555,
},
["Saco de Munições"] = {
356264,
364741,
},
["Causa Mortis"] = {
335567,
},
["Véspera da Clareza"] = {
356503,
},
["Patuá da Vivacidade"] = {
338127,
1239929,
},
["Determinação do Berserker"] = {
335594,
},
["Patuá da Persistência"] = {
338075,
},
["Patuá da Discórdia"] = {
338130,
},
["Patuá de Bônus 5"] = {
335624,
},
["Patuá do Foco"] = {
335845,
},
["Pergaminho de Teleporte: Teatro da Dor"] = {
335671,
},
["Braço de Oonar"] = {
335698,
},
["Signo das Memórias Assombrosas"] = {
335700,
},
["Convergência Harmônica"] = {
335714,
},
["Represália"] = {
335718,
},
["Tuscosso Corpulento"] = {
335753,
},
["Tuscosso Pernicioso"] = {
335755,
},
["Reverberação Sísmica"] = {
335758,
},
["Teceteia Luminosa"] = {
335762,
},
["Filossinho"] = {
335764,
},
["Cospeçonha Ligeiro"] = {
335765,
},
["Busca por Dárion"] = {
335785,
},
["Findolória"] = {
335840,
},
["Amuleto de Bônus 7"] = {
335852,
},
["Óleo da Força Etérea"] = {
335861,
},
["Destruir Pedra de Pecado"] = {
335862,
},
["Harmonia Terrana"] = {
335886,
},
["Núcleo Marítimo Primevo"] = {
335889,
},
["Totem das Marés do Andarilho Espiritual"] = {
335891,
},
["Concentração Natural de Jonat"] = {
335893,
},
["Atuadores de Lava Primevos"] = {
335895,
},
["Ossos de Lobo do Mandingueiro"] = {
335897,
},
["Legado da Bruxa Glacial"] = {
335899,
},
["Melvino Arredio"] = {
335969,
},
["Larva de Piolho-da-peste"] = {
335972,
},
["Larva de Piolho-de-defunto"] = {
335974,
},
["Larva Devoradora"] = {
335977,
},
["Espinha Retorcida"] = {
335979,
},
["Coluna Vertebral"] = {
335980,
},
["O Penitente"] = {
336011,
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
["Unha do Pé"] = {
336024,
},
["Ma'nolama"] = {
336030,
},
["Zumbidor Asquerasa"] = {
336031,
},
["Rasga-medula"] = {
336036,
},
["Esfolasa Implume"] = {
336038,
},
["Esfolasa Repulsivo"] = {
336039,
},
["Rocarne Serrosso"] = {
336041,
},
["Roca-da-morte Gigante"] = {
336042,
},
["Roca-da-peste Predadora"] = {
336045,
},
["Habilidades de Sobrevivência"] = {
336055,
},
["Ressurgência Magmática da Voz dos Ventos"] = {
336063,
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
["Adição"] = {
464659,
},
["Prisma da Chama Sombria"] = {
336143,
},
["Viagem Veloz"] = {
336159,
},
["Veste do Colaborador"] = {
336178,
},
["Forma de Duelo"] = {
336219,
},
["Mexericos"] = {
336238,
},
["Sombra Reconfortante"] = {
336239,
},
["Paladar Refinado"] = {
336243,
},
["Arremesso de Gosma"] = {
336253,
},
["Concentração Célere"] = {
336266,
},
["Aranita Sangrinante"] = {
336311,
},
["Aparato Harmonioso"] = {
336314,
},
["Depositar Ânima"] = {
336327,
336456,
345706,
347555,
},
["Sombras Cauterizantes"] = {
336370,
},
["Resistência Crítica"] = {
336371,
},
["Escudo de Luz Pulsante"] = {
336465,
},
["Câmara dos Céus"] = {
336470,
},
["Reflexão Cristalina"] = {
336507,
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
["Estilha do Bosque Murcho"] = {
336586,
},
["Fronde do Arauto do Despertar"] = {
336588,
},
["Vigília da Guarda da Rainha"] = {
336592,
},
["Raiz de Peneira-d'alma"] = {
336606,
},
["Equilíbrio Elemental"] = {
336730,
},
["Óbito Ígneo do Rompe-céus"] = {
336734,
},
["Elementos Profundamente Enraizados"] = {
336738,
},
["Lembrete Ancestral"] = {
336741,
},
["Instrumentos de Caça do Rosarães"] = {
336743,
},
["Chave do Morta-voz"] = {
336784,
},
["Comando Atroz"] = {
336819,
},
["Picada de Naja do Ardilante"] = {
336822,
},
["Chama da Batalha"] = {
336841,
346746,
},
["Presas Perfurantes do Caçador de Rylaks"] = {
336844,
},
["Concentração Real da Garra da Águia"] = {
336849,
},
["Núcleo de Abominação Pulsante"] = {
336865,
},
["Concentração de Brasa"] = {
336866,
},
["Tiros Sobretensos"] = {
336867,
},
["Ardil do Espreitador de Serpentes"] = {
336870,
},
["Segredos da Vigília Alerta"] = {
336878,
},
["Gêmeos da Sacerdotisa do Sol"] = {
336897,
},
["Golpes Desconcertantes do Caçador de Rylaks"] = {
336901,
},
["Injetores de Veneno Latente"] = {
336902,
},
["Fragmentos de Osso do Açougueiro"] = {
336907,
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
["Aprimoramento: Lista de Convidados"] = {
336986,
336987,
336988,
},
["Coração do Pecado"] = {
337031,
},
["Ganhando Conhecimento"] = {
337039,
},
["Relíquia de Sinergia Demoníaca"] = {
337057,
},
["Decreto: Bênção de Mikâniko"] = {
337086,
},
["Decreto: Estima de Mikâniko"] = {
337088,
},
["Decreto: Simpatia de Mikâniko"] = {
337089,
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
["Ira Maléfica"] = {
337122,
},
["Potencial Implosivo"] = {
337135,
},
["Chamado Medonho do Inquisidor Sombrio"] = {
337141,
},
["Forças do Pesadelo Chifrudo"] = {
337146,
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
["Núcleo Ardente da Tormentaranha"] = {
337159,
},
["Cinzas dos Azj'Aqir"] = {
337166,
},
["Loucura dos Azj'Aqir"] = {
337169,
},
["Sussurro de Yu'lon"] = {
337225,
},
["Tormenta do Arauto da Luz"] = {
337257,
},
["Brasas do Traje Diabólico"] = {
337272,
},
["Último Barrilete do Malte do Trovão"] = {
337288,
},
["Despejo Poderoso"] = {
337290,
},
["Capacitor do Último Imperador"] = {
337292,
},
["Toque Fatal"] = {
337296,
},
["Deleite do Invocador"] = {
337298,
},
["Estouro Proteico de Gorm"] = {
337317,
},
["Travessa de Quiche de Gorm"] = {
337319,
},
["Tática Primorosa"] = {
337322,
337323,
337324,
},
["Fluorescência"] = {
337327,
},
["Visgo Irradiado"] = {
337328,
},
["Visgo Hiper-reativo"] = {
337329,
},
["Beira-céu de Cascais"] = {
337334,
},
["Concentração Anuviada"] = {
337343,
},
["Lágrima da Manhã"] = {
337473,
},
["X'anshi, a Volta do Arcebispo Benedictus"] = {
337477,
},
["Equipamentos de Batalha de Xuen"] = {
337481,
},
["Ignição de Jade"] = {
337483,
},
["Réquiem Orfeano"] = {
337486,
},
["Angústia Coletiva"] = {
337504,
},
["Lanterna de Fogo Perene"] = {
435473,
},
["Potencialização de Meio-gigante"] = {
337532,
},
["Bênção do Clarão Sombrio"] = {
337534,
},
["Fortificação de Chama Vil"] = {
337545,
},
["Teoria do Caos"] = {
337551,
},
["Poder de Shaohao"] = {
337570,
},
["O Paragão Louco"] = {
337594,
},
["Devoção de Uther"] = {
337600,
},
["Embalo da Vanguarda"] = {
337638,
},
["Julgamento do Magistrado"] = {
337681,
},
["Núcleo Vil Errático"] = {
337685,
},
["Contrato de Mordomo"] = {
337694,
},
["Enxofre Abrasador"] = {
345154,
},
["Patuá da Rapidez"] = {
337766,
},
["Inflorescência da Nascente do Sol"] = {
337777,
},
["Quebrassombra, a Aurora do Sol"] = {
337812,
},
["Signo Gravado do Vingador Sagrado"] = {
337831,
},
["Definir Mapa da Pedra-chave: Chaga Necrótica"] = {
337836,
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
},
["Reino dos Reis Infinitos"] = {
337850,
},
["Lacração"] = {
337921,
},
["Furor Calcinante"] = {
338138,
},
["Força do Sangue"] = {
338385,
},
["Serviço de Comissário: Depósito de Reagente"] = {
338386,
},
["Espelho da Vaidade"] = {
338414,
338585,
},
["Acepipe da Alma"] = {
338447,
358523,
},
["Eco de Eonar"] = {
338477,
},
["Labareda Engarrafada de Fagulhante"] = {
338502,
},
["Relação Simbiótica"] = {
338506,
338507,
},
["Ilusão: Ira Pecaminosa"] = {
338542,
},
["Ilusão: Lâmina Pecaminosa"] = {
338554,
},
["Juramento do Druida Ancião"] = {
338608,
},
["Círculo de Vida e Morte"] = {
338657,
},
["Tragada da Concentração Profunda"] = {
338658,
},
["Visão Clara de Oneth"] = {
338661,
},
["Pulsar Arcânico Primordial"] = {
338668,
},
["Carta Extraordinária, Primeiro-promoter"] = {
338674,
},
["Jakamente!"] = {
338715,
},
["Ingrediente Um Pouco Efervescente"] = {
338736,
},
["Promoção da Banda Local"] = {
338740,
},
["Sacrifício de Vitalidade"] = {
338743,
},
["Manto d'Alma do Assassino"] = {
338784,
},
["Infusão Verdejante"] = {
338829,
},
["Lição do Titã Sombrio"] = {
338831,
},
["Visão do Crescimento Interminável"] = {
338832,
},
["Criar Chamado do Domínio"] = {
339047,
},
["Fúria de Ursoc Lembrada"] = {
339056,
},
["Terceiro Olho do Carcereiro"] = {
339058,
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
["Anseio do Predador-alfa"] = {
339139,
},
["Olho da Simetria Temível"] = {
339141,
},
["Badulaque Olho-de-gato"] = {
339144,
},
["Frasco da Resistência Torpe"] = {
339227,
},
["[DNT] Combine Scrolls"] = {
339296,
},
["Espinheiras do Frio Perene"] = {
339303,
},
["Restaurar"] = {
353590,
},
["Sagacidade de Norgannon"] = {
339340,
},
["Murmúrios na Escuridão"] = {
339343,
},
["Julgamento da Juíza"] = {
339344,
},
["Proclamação de Sephuz"] = {
339348,
},
["Atrator de Fantom Estável"] = {
339351,
},
["Chamar Sabrina"] = {
339451,
},
["Pó Luzente"] = {
339517,
346438,
},
["Chamado do Domínio"] = {
339536,
},
["Forçar Abertura"] = {
339586,
},
["Corredora Profana Brancurinha"] = {
339588,
},
["Terrorasinha Litopele"] = {
339590,
},
["Pena Perdida"] = {
339593,
},
["Bufo Arbóreo"] = {
339632,
},
["O Conde"] = {
339668,
},
["Guinchador de Pecádia"] = {
339670,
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
["Luz Cintilante"] = {
339700,
},
["Lanterna de Estrela"] = {
339723,
},
["Recomposição da Sonhadora"] = {
339735,
},
["Equilíbrio de Todas as Coisas"] = {
339942,
},
["Ata-sonhos Envelhecido"] = {
339949,
},
["Petisco de Larião"] = {
339950,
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
["Doidomelo"] = {
339976,
},
["Catedrático"] = {
339979,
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
["Saltador Runaluz"] = {
339997,
},
["Saltador Brumoso"] = {
339998,
},
["Acumulador de Lumínea"] = {
339999,
},
["Hebi"] = {
340002,
},
["Cifra de Ofuscação"] = {
340046,
},
["Elo Frenético"] = {
340053,
},
["Vislumbre Fugaz de Lycara"] = {
340059,
},
["Piiiiii!"] = {
340067,
},
["Mortívago Pecaminoso"] = {
340068,
},
["Marca do Mestre Assassino"] = {
340076,
},
["Pluma Robusta de Dragão"] = {
340077,
},
["Lâmina Tóxica Minúscula"] = {
340078,
},
["Essência de Dentessangue"] = {
340079,
},
["Biltre Ousado"] = {
340081,
},
["Insígnia de Zoldyck"] = {
340083,
},
["Jeitinho de Trilhapó"] = {
340084,
},
["Vimes do Peleverde"] = {
340085,
},
["Patuá da Perspicácia"] = {
340086,
},
["Bacamarte Escondido"] = {
340088,
},
["Fragmento da Alma de Akaari"] = {
340090,
},
["O Apodrecido"] = {
340091,
},
["O Necronomi-nham"] = {
340110,
},
["[DNT] Credit: Domination Blade"] = {
340131,
},
["Kit de Reparos de Cinto"] = {
340145,
344041,
},
["Asas Kyrianas Regurgitadas"] = {
340153,
},
["Ferida Exânime"] = {
340190,
},
["Chacoalho da Gorja"] = {
340197,
},
["Pedra de Regresso dos Necrolordes"] = {
340200,
},
["Panela da Poça de Lodo"] = {
340241,
},
["Recitação Rápida"] = {
340276,
},
["Cifra de Atenuação"] = {
340284,
},
["Chamar Felipe Ferro"] = {
340340,
},
["Chamar Palito de Dente"] = {
340465,
},
["Tranquilizando"] = {
340484,
},
["Chifre-de-foice Umbrático"] = {
340503,
},
["Bastão do Atormentador"] = {
340554,
},
["Carbinho"] = {
340710,
},
["Me Dá uma Mãozinha"] = {
340714,
},
["Carpal"] = {
340717,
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
["Manto da Morte"] = {
340766,
},
["Pergaminho de Teleportação de Crona"] = {
341154,
341259,
},
["Tomo Simples da Vinculação Óssea"] = {
340825,
},
["Como Treinar sua Serpente"] = {
340826,
},
["Chamar Guilhotina"] = {
340839,
},
["Chamar Naxx"] = {
340841,
},
["Arpéu Estígio"] = {
340845,
},
["Ilusão: Simpatia da Caça"] = {
340881,
},
["Chamar Bolsa de Gás"] = {
340882,
},
["Evocar os Caídos"] = {
340883,
},
["Rato-da-gorja Incendiário"] = {
341081,
},
["Estabilizador de Fluxo Anímico"] = {
341097,
},
["Magma Estígio"] = {
341155,
},
["Grimório Descartado"] = {
341169,
},
["Disfarce de Acólito"] = {
341175,
},
["Chamar o Professor"] = {
341181,
},
["Besta Górjura"] = {
341220,
},
["Nidore Ocularis"] = {
341228,
},
["Sortilégio Criassombras"] = {
341267,
},
["Ilusão: Espírito Imorredouro"] = {
341276,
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
["Tocaieiro da Thanator"] = {
341298,
},
["Mordiscante Lavanda"] = {
341301,
},
["Propósito de Remornia"] = {
341302,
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
["Aprendizagem"] = {
341427,
354484,
412282,
469627,
},
["Pigmento de Ametistina"] = {
341428,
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
["Indumentária: Diligência de Maldraxxus Suturada"] = {
341499,
},
["Indumentária: Perspicácia de Maldraxxus Suturada"] = {
341501,
},
["Indumentária: Racionalidade de Maldraxxus Suturada"] = {
341503,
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
["Ilusão: Determinação Inquebrantável"] = {
341598,
},
["O Guarda-sol da Condessa"] = {
341624,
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
["Imbuir Semente de Catalisador"] = {
341670,
},
["Filactério Miniaturizado"] = {
341674,
},
["Guarda-sol Preto Estiloso"] = {
341678,
},
["Guarda-sol Roxo Puído"] = {
341682,
},
["Cabeça de Arremesso"] = {
341698,
},
["Fúria do Campeão Congelado"] = {
341724,
},
["Cão das Trevas Cosido em Guerra"] = {
341766,
},
["Mensagem Ancestral"] = {
341773,
},
["Asalta Crina Negra"] = {
341776,
},
["Contemplação Comedida"] = {
341804,
},
["Geist Pútrido"] = {
341825,
},
["Ilusão: Alma Transcendental"] = {
341842,
},
["Ilusão: Alma Selvagem"] = {
341849,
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
["Olhoneta"] = {
342032,
},
["Restauração de Lembrança"] = {
342040,
367716,
},
["Pedra de Pecado Venthyr"] = {
342122,
},
["Liderança pelo Exemplo"] = {
342156,
},
["Meleca de Gorm Extrapegajosa"] = {
342216,
},
["Alterar Tempo"] = {
361147,
397315,
397316,
397317,
},
["Jogar Néctar"] = {
342279,
},
["Extrair Estígia"] = {
342285,
347666,
347667,
347669,
},
["Percepção Eterna"] = {
342316,
},
["Crinasa Ascendido"] = {
342335,
},
["Forrageio de Fungos"] = {
342337,
},
["Estratagema de Talbadar"] = {
342415,
},
["Golfada de Vento Carregado de Ânima"] = {
342427,
},
["Partícula de Sol Duradoura"] = {
342432,
342433,
},
["Atenuador Estígio"] = {
342478,
},
["Mestre da Travessa Caldinho"] = {
342487,
},
["Refeição Empírea"] = {
342520,
},
["Catalisador Cambiante"] = {
342634,
},
["Mariposa-de-ardena Âmbar"] = {
342666,
},
["Farfalheta Vibrante"] = {
342667,
},
["Caçador Asa do Deserto"] = {
342668,
},
["Cervídeo Régio Pálido"] = {
342671,
},
["Esvoaçante Vespoide"] = {
342678,
},
["Aurelídeo Estrelafunda"] = {
342680,
},
["Acrescentar Afixo de Pedra-chave: Orgulhosa"] = {
342699,
},
["Coerção Estígia"] = {
342725,
},
["Tributo do Margrave Krexus"] = {
342785,
},
["Minis das Terras Sombrias: Grão-mestre Vole"] = {
342791,
},
["Melhor Amigo do Constructo"] = {
342811,
},
["Matriz de Possibilidades"] = {
342815,
},
["Passagem Desimpedida"] = {
342890,
},
["Flag Quest - Great Luckydo Found"] = {
343042,
},
["Marca do Artesão III"] = {
343102,
343186,
343192,
343201,
343677,
},
["Força do Fogo"] = {
343191,
},
["Fugir da Realidade"] = {
343250,
},
["Ditando Carta"] = {
343305,
},
["Jaula de Ânima Transbordante"] = {
343385,
343387,
},
["Rasgar Ânima"] = {
343393,
343397,
},
["Coração de Gárgula"] = {
343399,
343401,
},
["Jogo de Chá de Pecavyr"] = {
343403,
},
["Liberar o Tempestade Óssea"] = {
343411,
},
["Semente Levemente Chamejante"] = {
343441,
},
["Áquilon Calejado"] = {
343550,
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
["Arnês do Perscrutador da Gorja"] = {
343632,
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
["[DNT] Kill Credit: Words have Power"] = {
343717,
},
["Convite: Xufa"] = {
343780,
},
["Convite: Grão-mestre Vole"] = {
343781,
},
["Patuá do Inverno Eterno"] = {
343817,
},
["Vínculo de Pedra de Pecado"] = {
343960,
},
["Vínculo Val'kyr"] = {
343963,
},
["Espeto Glutão"] = {
344063,
},
["Retorno Sináptico"] = {
344117,
},
["Sorte-sim Falsificada"] = {
344177,
},
["Infusão Devoradora"] = {
344221,
},
["Cão de Guerra Feito Para a Batalha"] = {
344228,
},
["Safra Sanguínea"] = {
344231,
},
["Espelho Manatado"] = {
344243,
344245,
},
["Poção da Velocidade do Mentor Espiritual"] = {
344314,
},
["[DNT] Animacones Collected"] = {
344326,
},
["Glifo do Camaleão Veloz"] = {
344335,
},
["Camaleão Veloz"] = {
344337,
},
["Glifo do Camaleão Aquático"] = {
344340,
},
["Camaleão Aquático"] = {
344339,
},
["Glifo do Camaleão Aéreo"] = {
344341,
},
["Camaleão Aéreo"] = {
344343,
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
["Poliedro Polimórfico"] = {
344531,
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
["Carrinho de Mão de Corrida"] = {
344646,
},
["Engolidor Voraz"] = {
344659,
},
["Legionário de Pedra"] = {
344686,
},
["Recipiente de Fogo Mórbido"] = {
349857,
},
["Dragonete Etéreo Tocado pela Lua"] = {
344755,
},
["Juíza da Vulgaridade"] = {
344785,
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
["Astúcia Angelical"] = {
344802,
},
["Coração Partido de Al'ar"] = {
344900,
},
["Tufo de Plumagem Fumegante"] = {
344915,
344916,
},
["Predador Sorrateiro"] = {
345019,
345113,
},
["Atirar Moeda"] = {
345053,
},
["Arsenal: Armas dos Mestres-das-suturas"] = {
345098,
},
["Amigos Penosos"] = {
426328,
},
["Reanimador Espectrofásico Descartável"] = {
345130,
},
["Tributo a Krexus"] = {
345256,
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
["Glifo de Assimilação"] = {
345319,
345500,
},
["Corrente Odiosa"] = {
345357,
},
["Ilusão: Espírito Devoto"] = {
345392,
},
["Pedra de Regresso Kyriana"] = {
345393,
},
["Frasco de Putrefação"] = {
345465,
},
["Dom da Arconte"] = {
345474,
345502,
},
["Realidade Ilimitada"] = {
345482,
},
["Aparato do Realinhamento Espacial"] = {
345487,
},
["Gosma Infinitamente Divisível"] = {
345490,
},
["Bateria Anímica Sobrecarregada"] = {
345530,
},
["Emissor de Campo de Ânima"] = {
345533,
},
["Toxina de Esfolasa"] = {
345545,
345547,
},
["Gancho de Carne Sobressalente"] = {
345548,
},
["Filactério Carregado"] = {
345549,
},
["Filactério Revolvente"] = {
345551,
},
["Escudo Estígio"] = {
413760,
},
["Algibeira dos Lacaios Espúrios"] = {
345567,
},
["Estalar de Dedos"] = {
345669,
},
["Ampola de Essência Espectral"] = {
345695,
},
["Vísceras do Ódio Coalescido"] = {
345697,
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
["Providenciar Maca"] = {
345753,
},
["Olhando"] = {
345780,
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
["Códice Sinistro"] = {
345877,
},
["Indumentária: Armadura de Placa do Gladiador Medonho"] = {
345833,
345835,
},
["Indumentária: Armadura de Placa do Gladiador Sinistro"] = {
345836,
345838,
},
["Convocar Comissário"] = {
345837,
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
["Marca da Pureza"] = {
345863,
},
["Brinquedo Favorito do Gelequito"] = {
345897,
},
["Suprimentos de Laboratório do Carlinhos"] = {
345899,
},
["Véspera da Convocação"] = {
345912,
},
["Ampola de Visgo Regenerativo"] = {
345939,
},
["Arsenal: Baú de Armas da Dúvida"] = {
345956,
},
["Arsenal: Baú de Armas da Sabedoria"] = {
345958,
},
["Extrator de Essência"] = {
345981,
},
["Armas Forjadas na Gorja"] = {
354538,
},
["[DNT] Place Egg"] = {
346120,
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
["\"Ascendido Lindinho\""] = {
346181,
},
["\"Fada Alada\""] = {
346182,
},
["Luci"] = {
346192,
},
["Coleira de Mascote Górjura"] = {
346226,
},
["Trapaceiro Vergônteo"] = {
346236,
},
["Vergônteo Folhinvernal"] = {
346260,
},
["Natureza Mais Sombria"] = {
346264,
},
["Dummy (DNT)"] = {
347299,
},
["Orbe de Contenção"] = {
346276,
},
["Foco do Ritual"] = {
346447,
},
["Planador de Tazavesh"] = {
346554,
},
["Traquinagem Mágica"] = {
452533,
1236603,
},
["PH Wolf Serpent"] = {
346718,
},
["Serenata"] = {
346719,
},
["Posicionar Correntes do Céu"] = {
346772,
},
["Talismã Estabilizador da Alma"] = {
346917,
},
["Signo da Ocultação"] = {
347020,
},
["Costura Bem Apertada"] = {
347050,
},
["Essência de Fendívago Aprisionada"] = {
347080,
},
["Palavra de Revocação"] = {
355318,
357919,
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
["Prisma Ritualístico da Fortuna"] = {
347113,
},
["Banquete de Frutos do Mar Açucarados"] = {
347175,
347176,
},
["Sacrifício do Ancião"] = {
347193,
},
["Rato-da-gorja da Velocidade Incomum"] = {
347231,
},
["Miasma Tocado pela Gorja"] = {
347232,
},
["Imbuidor Fantasmático"] = {
347233,
},
["Corrente Levitante Animada"] = {
347241,
},
["Senhor dos Moscadáveres"] = {
347250,
},
["Talhasa Pairante"] = {
347251,
},
["Coaxeiro de Guerra Cruel"] = {
347255,
347256,
},
["Mão Esquelética com Dedos Pegajosos"] = {
347378,
},
["Buscar Memórias Perdidas"] = {
347413,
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
["Filé com Muito Limão e Ervas"] = {
347455,
347457,
},
["Banquete Chiquérrimo de Negraluna"] = {
347509,
347510,
},
["Espancador Domado"] = {
347536,
},
["Neutralizador de Sentinela"] = {
347596,
},
["Rastreamento de Rubi Imbuído"] = {
347600,
347601,
},
["Privilégio de Denathrius"] = {
347649,
},
["Relíquia dos Primogênitos"] = {
347760,
},
["Couraça-de-cristal-de-berilo"] = {
347810,
},
["Abrasacéu Safira"] = {
347812,
},
["Aprimoramento Velado"] = {
347901,
},
["Fogo Devastador"] = {
353513,
},
["Hinário do Caminho"] = {
348135,
},
["Lira do Propósito Sagrado"] = {
348136,
348137,
},
["Sino Divino do Instrutor"] = {
367896,
},
["Anciente Andarilho"] = {
348162,
},
["Bolsinha de Grômulo"] = {
348560,
},
["Lourival"] = {
348561,
},
["Rabdomancia Estígia"] = {
348628,
},
["Sifão de Estígia"] = {
348633,
},
["Soul Ignition (Test)"] = {
348718,
},
["Gorm de Guerra Cruel"] = {
348769,
348770,
},
["Coesão Necrótica"] = {
348867,
},
["Looted Antonement Crypt Key [DNT]"] = {
348982,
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
},
["Aprimorador de Travessia dos Corretores"] = {
349397,
},
["Correntes da Dominação"] = {
367931,
},
["Espreitador-de-guerra Cruel"] = {
349823,
349824,
},
["Brúfalo Nobre"] = {
349935,
},
["Zigue-zigue Âmbar"] = {
349943,
},
["Inserir Página"] = {
349982,
349983,
349984,
},
["Precognição"] = {
377360,
},
["Devolver Fantom"] = {
350266,
},
["Magmacasco"] = {
350219,
},
["Lesma de Magma Líquido"] = {
350220,
},
["Poção de Putrefação"] = {
350233,
},
["Evocar Canaz-sombra Feral"] = {
350274,
},
["Detectar Enganação"] = {
350591,
},
["Correntes Potencializadas"] = {
350702,
},
["Códice de Vigor Renovado"] = {
351138,
},
["Lança do Coração Verdadeiro"] = {
351170,
356552,
},
["Enfurecido!"] = {
351211,
},
["Primeira Técnica"] = {
351308,
},
["Dorso-do-trovão Alfa Concedido"] = {
351408,
},
["17º Aniversário do WoW"] = {
351490,
},
["Carga Sobrenatural"] = {
351527,
},
["Truque da Lunamora"] = {
352729,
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
["Vermeloque de Ametista Impecável"] = {
351636,
},
["Algibeira Volátil"] = {
351679,
367901,
},
["Prendas"] = {
359040,
},
["Matrix Beacon (DNT)"] = {
387759,
},
["Ratamites de Cauda Longa"] = {
351847,
},
["Golpes Sorvedouros"] = {
351871,
},
["Lança de Korayn"] = {
351878,
},
["Surto Temporal"] = {
351896,
},
["Técnica Secreta de So'leah"] = {
351926,
351927,
368509,
368513,
},
["Credenciais Falsas"] = {
351986,
},
["Push Cash"] = {
352058,
},
["Credenciais Aceitáveis"] = {
352081,
},
["Disfarce Frágil"] = {
352115,
},
["Pão Chocho"] = {
1280854,
},
["Voo nas Terras Sombrias"] = {
352177,
},
["Cura de Primeira Classe"] = {
352270,
},
["Chamado de Xufa"] = {
352289,
},
["Mão de Bahmethra"] = {
352309,
},
["Elos de Bahmeht"] = {
352310,
},
["Sofrendo"] = {
352426,
},
["Elemencarta Minúscula em Envelope"] = {
352429,
},
["Cortapernas da Caçada Selvagem"] = {
352441,
},
["Cajado de Niya"] = {
352583,
},
["Siphon Fury (DNT)"] = {
352626,
},
["Carregar a Lâmina Rúnica"] = {
352696,
},
["Cão das Trevas Imorredouro"] = {
352742,
},
["Vingador"] = {
362629,
},
["Pedra de Fenda Desequilibrada"] = {
352795,
352915,
},
["Passochifre Pelecéu"] = {
352926,
},
["Summon Hostile"] = {
353031,
},
["Comedor de Almas do Gladiador Desacorrentado"] = {
353036,
},
["Arcanosfera"] = {
361382,
397622,
397623,
397624,
},
["Ladrão"] = {
353208,
},
["Abominito"] = {
353204,
353206,
},
["Serpe Aetérea Imbuída"] = {
353230,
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
["Truque da Lunamora: Lesma"] = {
353333,
},
["Astuta"] = {
353450,
},
["Dragonete Mecânico Perene"] = {
353442,
},
["Frenesi da Abominação"] = {
353447,
364754,
},
["Serpe Aetérea Dorso-de-cobre"] = {
353451,
},
["Vermeloque Rubi"] = {
353456,
},
["Vermeloque Turquesa"] = {
353457,
},
["Vermeloque Topázio"] = {
353458,
},
["Gurgu"] = {
353460,
},
["Júbilo Sádico"] = {
359168,
},
["Tomo Necromântico Proibido"] = {
353492,
356351,
},
["Gizmo"] = {
353525,
386356,
},
["Raridade"] = {
353528,
},
["Zumbidor Invasivo"] = {
353569,
},
["Aguilhoador Amarantino"] = {
353570,
},
["Manopla de Agarre"] = {
353638,
},
["Garrote-de-ferro"] = {
353639,
},
["Olho Dourado"] = {
353644,
},
["Bocanha"] = {
353645,
},
["Olho do Onividente"] = {
353648,
},
["Olho do Extermínio"] = {
353649,
},
["Restaurando"] = {
353650,
375361,
399324,
},
["Cavaleiro Sombrio Dourado"] = {
353656,
},
["Lacaio Górjuro"] = {
353658,
},
["Mord'al Estrela Vespertina"] = {
353659,
},
["Torre"] = {
353661,
},
["Espécime Korthiano"] = {
353663,
},
["Gromito Casaca-de-limo"] = {
353664,
},
["Aunian Doméstica"] = {
353665,
},
["Dente-que-range"] = {
353666,
},
["Reforjando"] = {
354232,
},
["Estudo"] = {
353692,
},
["Partículas de Lava"] = {
353713,
},
["Rastreamento de Ânima Guardada"] = {
353737,
},
["Sentença Final"] = {
353822,
364748,
},
["Fiapos de Lembrança"] = {
353852,
},
["Um Cajadinho de Inverno"] = {
353855,
},
["Silvestrito de Ardena"] = {
353856,
},
["Silvestrito de Outono"] = {
353857,
},
["Silvestrito de Inverno"] = {
353858,
},
["Silvestrito de Verão"] = {
353859,
},
["Silvestrito de Primavera"] = {
353860,
},
["Tumulasa Obsidiano"] = {
353866,
},
["Tumulasa de Pecádia"] = {
353872,
},
["Tumulasa Pálido"] = {
353873,
},
["Áquilon Elísio"] = {
353875,
},
["Áquilon Perjuro"] = {
353877,
},
["Áquilon do Ascendente"] = {
353880,
},
["Transferência Descontrolada"] = {
353882,
364755,
},
["Moscadáver Maldraxxi"] = {
353883,
},
["Moscadáver Régio"] = {
353884,
},
["Enxameador do Campo de Batalha"] = {
353885,
},
["Indumentária: Induto do Espírito Puro"] = {
353899,
},
["Indumentária: Induto do Bosque do Crepúsculo"] = {
353901,
},
["Indumentária: Induto da Promessa da Queda"] = {
353902,
},
["Indumentária: Induto do Crepúsculo Lazúli"] = {
353903,
},
["Troféu do Armagedom"] = {
353904,
},
["Indumentária: Vestimenta do Assistente de Marileth"] = {
353907,
},
["Indumentária: Vestimenta de Necromanto do Iniciado"] = {
353909,
},
["Indumentária: Vestimenta do Necromante da Linha de Frente"] = {
353910,
},
["Indumentária: Vestimenta do Necromante Ladino"] = {
353912,
},
["Indumentária: Vestuário da Corte do Ceifador"] = {
353914,
},
["Indumentária: Vestimenta do Inquisidor da Corte"] = {
353915,
},
["Indumentária: Vestuário do Venthyr Pecaminoso"] = {
353916,
},
["Indumentária: Vestimenta do Inquisidor Pecaminoso"] = {
353917,
},
["Indumentária: Vestuário de Campo de Batalha de Renathal"] = {
353918,
},
["Indumentária: Vestimenta do Inquisidor de Campo de Renathal"] = {
353920,
},
["Indumentária: Vestuário da Corte Radiante"] = {
353921,
},
["Indumentária: Vestimenta do Inquisidor Redimido"] = {
353922,
},
["Indumentária: Paramentos do Aspirante Almejante"] = {
353923,
},
["Indumentária: Paramentos do Aspirante Dedicado"] = {
353924,
},
["Indumentária: Paramentos do Mensageiro de Campo de Batalha"] = {
353925,
},
["Indumentária: Paramentos do Aspirante Perjuro"] = {
353926,
},
["Criar Coisas Essenciais"] = {
353944,
442459,
},
["Conceder Renome"] = {
353960,
},
["Conceder Conduítes"] = {
353962,
},
["Contrato: Avanço da Morte"] = {
353999,
354000,
},
["Ampola Minúscula de Visgo"] = {
354019,
},
["Indulgência Pecaminosa"] = {
364816,
},
["Afinidade Irmanada"] = {
364815,
},
["Espíritos Celestiais"] = {
364819,
},
["Enxame Descontrolado"] = {
364818,
},
["Surto Pecaminoso"] = {
354131,
364933,
},
["Ninho de Agulheiro Bravo"] = {
354171,
},
["Eco Harmônico"] = {
354186,
364853,
},
["Pedrisco de Pecado"] = {
354188,
},
["Um Pequeno Par de Asas"] = {
354214,
},
["Libertar Fantasma"] = {
354282,
},
["Gnose da Morte"] = {
354294,
364855,
},
["Conjurar Gêmeo"] = {
354305,
},
["Deleite Pecaminoso"] = {
354333,
364854,
},
["Ninhada de Rato-da-gorja"] = {
354336,
},
["Corcel Lúgubre do Sacrário"] = {
354351,
},
["Corcel Lúgubre Vinculado à Alma"] = {
354352,
},
["Corcel Decaído"] = {
354353,
},
["Mão de Nilganihmaht"] = {
354354,
},
["Mão de Salaranga"] = {
354355,
},
["Couraça-de-cristal-de-âmbar"] = {
354356,
},
["Couraça-de-cristal-carmesim"] = {
354357,
},
["Talhasa Agressivo"] = {
354359,
},
["Talhasa Granada"] = {
354360,
},
["Talhasa Luz do Poente"] = {
354361,
},
["Corça de Ardena Errante"] = {
354362,
},
["Runa Vantus: Sacrário da Dominação"] = {
354383,
354394,
},
["Asas Efêmeras"] = {
354411,
},
["Ofensiva Tóxica"] = {
354473,
364928,
},
["Runa de Dominância"] = {
354544,
},
["Estoque de Ânima"] = {
354965,
},
["Memórias de Tempos Brilhantes"] = {
354583,
},
["Consultar os Ossos"] = {
354603,
},
["Elementos Esilhaçados"] = {
354647,
},
["Estouro Florescente"] = {
354681,
354885,
},
["Flauta de Osso Pálido"] = {
354692,
354800,
},
["Obediência"] = {
354703,
364927,
},
["Tretínio"] = {
354743,
},
["Doce de Rocha Porosa"] = {
354759,
354768,
},
["Chá Crepuscular"] = {
354764,
},
["Pão de Farinha de Ossos"] = {
354766,
},
["Caçador de Relíquias das Terras Sombrias"] = {
354790,
},
["Olho de Ânima"] = {
354792,
},
["Pedra de Fenda Consertada"] = {
354795,
},
["Ossos Oraculares Pálidos"] = {
354797,
},
["Clareza Retumbante"] = {
354837,
364925,
},
["Explosão de Viúva"] = {
354873,
354882,
},
["Estouro Glorioso"] = {
354875,
354881,
},
["Estouro Medular"] = {
354877,
354880,
},
["Coleira Anímica"] = {
354888,
355184,
},
["Sacada Genial"] = {
355023,
},
["Supressão Auditiva"] = {
355065,
},
["Cálamo de Talhasa de Qualidade"] = {
355085,
},
["Ressonância Divina"] = {
364724,
},
["Martelete Devotado ao Dever"] = {
364719,
},
["Temporadas de Fartura"] = {
364715,
},
["Estátua de Pedra Porosa"] = {
355159,
355187,
},
["Estátua de Pedra Sombreada"] = {
355175,
355189,
},
["Toalha de Mão Amortalhada"] = {
355183,
},
["Guloseima para Mascotes Esquiva"] = {
355215,
355354,
},
["Dever Interminável"] = {
355298,
},
["Relíquia dos Ermos Gélidos"] = {
355301,
},
["Convocação do Lorde Gélido"] = {
355303,
},
["Felino Espectral"] = {
355304,
},
["Antecipação Invasiva"] = {
355305,
},
["Necromancia Proibida"] = {
356212,
},
["Glândula Ocular Titânica"] = {
355313,
},
["Égide de Annhylde"] = {
358712,
359152,
},
["Uma Voz na Escuridão"] = {
355319,
},
["Percepção Atormentada"] = {
355321,
356334,
},
["Decantador do Uivo Eterno"] = {
355323,
},
["Fragmento de Cavalete do Atormentador"] = {
355324,
},
["Torno de Alma-ébano"] = {
355327,
357558,
},
["Matriz de Defesa Reativa"] = {
355329,
},
["Amplificador de Fusão Reformado"] = {
355333,
},
["Grilhões Górjuros"] = {
355441,
},
["Brasas Radiantes"] = {
364722,
},
["Pena Esquecida"] = {
355582,
},
["Caixa de Correntes Chacoalhantes"] = {
355760,
},
["Mirada da Agonia"] = {
355886,
364827,
},
["Massacre Fulgurante"] = {
355890,
364825,
},
["Édito do Ceifador"] = {
451055,
},
["Bola e Corrente Pessoais"] = {
355953,
},
["Juramento Demoníaco"] = {
355996,
364826,
},
["Busca-Espião"] = {
356054,
},
["Portal da Fenda"] = {
356497,
},
["Anel da Duplicidade"] = {
356199,
},
["Catador de Estígia"] = {
356226,
},
["Runas Korthianas Antigas"] = {
356229,
},
["DNT - Shards of Domination - Tuning Buff"] = {
356245,
},
["Aprisionamento do Além"] = {
356248,
},
["Socapa do Metamorfo"] = {
356284,
},
["Exibir Gorjumelo Saboroso"] = {
356287,
},
["Estilhaço da Aniquilação"] = {
356344,
364936,
},
["Kill Credit: Key [DNT]"] = {
356348,
},
["Sentidos Sincronizados"] = {
356354,
},
["Espada do Decepamento"] = {
356360,
},
["Algibeira com Alma Decomposta"] = {
356362,
364935,
},
["Fragmentos dos Chifres Anciões"] = {
356375,
},
["Comando Pálido"] = {
364916,
},
["Palavra Sombria: Manipulação"] = {
364914,
},
["Harmonia das Esferas"] = {
364913,
},
["Julgar Alma"] = {
356419,
},
["Jogar Tentáculo"] = {
356439,
},
["Véspera da Harmonia"] = {
356451,
},
["Conto do Sarge"] = {
356488,
},
["Jogar Vara Chamejante"] = {
356496,
},
["Espancador Descontrolado"] = {
356501,
},
["Véspera da Fé"] = {
356505,
},
["Impostor"] = {
356516,
},
["Grilhões de Imprecação"] = {
356565,
356566,
},
["Preparado Abundante"] = {
356592,
364860,
},
["Energia Desatante"] = {
356593,
},
["Facetadora de Distorção de Ligas"] = {
356613,
},
["Bolsa de Fragmentos de Navalha"] = {
356618,
364740,
},
["Conceder Poder: Ataque Calculado"] = {
356628,
},
["Conceder Poder: Escudo Refrativo"] = {
356672,
},
["Jarro Sombrio de Zovaal"] = {
356688,
},
["Harmonia Feelina"] = {
356705,
364861,
},
["Gorjumelos Questionáveis"] = {
356708,
},
["Ajustar Arma"] = {
356750,
},
["Vórtice de Véspera Atroz"] = {
356789,
364733,
},
["Ensinamentos Sinistros"] = {
356818,
364859,
},
["Coração dos Feérios"] = {
356877,
364856,
},
["Entregar Relíquia"] = {
356933,
356934,
356936,
356938,
356939,
356940,
},
["Apito Superagudo"] = {
357012,
},
["Preparo do Kit de Oferenda"] = {
357020,
},
["Coração Aquecido"] = {
357044,
},
["Soltar o Chá"] = {
357079,
},
["[DNT] Kill Credit: Tea"] = {
357088,
},
["Espinho Ardente"] = {
469951,
},
["Tomo de Construções Monstruosas"] = {
357169,
},
["Algibeira da Segurança"] = {
357287,
},
["Espírito de Ka-Sha"] = {
357293,
},
["Cela de Luxo do Carcereiro"] = {
357381,
},
["Gorjumelos Evoluídos"] = {
357433,
},
["Primeira Pena do Comissário"] = {
357437,
},
["Visor do Gorjóculo"] = {
357459,
},
["Rango Eterno"] = {
1250721,
},
["Linimento Cinéreo"] = {
357489,
},
["Personalizador de Racer 19.9.3"] = {
357546,
},
["Tributo da Laceração"] = {
357585,
358607,
358617,
358618,
358620,
358621,
},
["Fardo da Divindade"] = {
357773,
359003,
},
["Armamentos Adormecidos"] = {
357590,
},
["Poder Torturante"] = {
357672,
},
["Gromito Bicanca"] = {
357998,
},
["Nevasca Corpórea"] = {
358072,
},
["Tomo dos Pequenos Pecados"] = {
358092,
},
["Chá Favorito de Theotar"] = {
358111,
},
["Acrescentar Afixo de Pedra-chave: Atormentada"] = {
358284,
},
["Mortívago Almatorpe"] = {
358319,
},
["Extrair Estilhaço"] = {
358498,
},
["Condução Cruel"] = {
358562,
358565,
358567,
358569,
358571,
},
["[DNT] Update Interactions (Self) (Aura Applied/Removed)"] = {
358675,
},
["Jaithys, a Lâmina da Prisão"] = {
358682,
},
["Autorreplicação"] = {
358714,
},
["Osvaldo"] = {
446465,
},
["Vigilância da Guarda dos Filhos da Noite"] = {
358927,
},
["Tendão de Aparição Fátua"] = {
358958,
},
["Penas de Flecha Etéreas"] = {
358959,
},
["Hipogrifo de Val'sharah"] = {
359013,
},
["Motivador de Firim"] = {
359037,
359089,
},
["Legion Timewalking Marker"] = {
359069,
363386,
},
["Vombate Lumecor"] = {
359229,
},
["Farejador de Cristais Curioso"] = {
359230,
},
["Vombate Escurecido"] = {
359231,
},
["Vombate Adornado"] = {
359232,
},
["Protocervo Ungido"] = {
359276,
},
["Corcel de Zereth Fendido"] = {
359277,
},
["Corremorte"] = {
359278,
},
["Mochila de Navarro"] = {
359307,
},
["Wen Lo, a Margem do Rio"] = {
359317,
},
["Tomo Flutuante"] = {
359318,
},
["Caçarola de Sopa de Pedra Vazia"] = {
359333,
},
["Preparar Caçarola de Sopa de Pedra"] = {
359336,
},
["Vespoide Asas-de-bronze"] = {
359364,
},
["Zum"] = {
359366,
},
["Malvadeza Forjada"] = {
359367,
},
["Rapinante Adaptada à Gorja"] = {
359372,
},
["Rapinante Ofensiva"] = {
359373,
},
["Helicídeo de Bronze"] = {
359376,
},
["Protótipo de Casulágil Malsucedido"] = {
359377,
},
["Helicídeo Escarlate"] = {
359378,
},
["Aurelídeo Cintilante"] = {
359379,
},
["Espreitador das Profundezas"] = {
359380,
},
["Aurelídeo Críptico"] = {
359381,
},
["Rastejante da Gênese"] = {
359401,
},
["Rastejante Taracnídeo"] = {
359402,
},
["Deslizante Inefável"] = {
359403,
},
["Mortívago Rebotalho"] = {
359407,
},
["Beijo Divino de Ohn'ahra"] = {
359408,
},
["Lontruk de Comerciante de Iskaara"] = {
359409,
},
["Bufonídeo Chapeado"] = {
359413,
},
["Armadilha de Contenção"] = {
359426,
359717,
1218997,
},
["Máquina de Dança"] = {
359464,
},
["Vínculo Estígio"] = {
359493,
},
["Desmantalizador"] = {
359507,
},
["18º Aniversário do WoW"] = {
359530,
},
["Corcel de Zereth Carcinizado"] = {
359545,
},
["Isca de Placodermo Precursor"] = {
359558,
},
["Evocar Arquétipo da Concentração"] = {
359559,
},
["Evocar Eco Ressonante"] = {
359604,
},
["Evocar Núcleo Onipotencial"] = {
359605,
},
["Evocar Geórdio"] = {
359606,
},
["Astutícora Liberta"] = {
359622,
},
["Contrato: Os Iluminados"] = {
359731,
},
["[DNT] Kill Credit to Player"] = {
466468,
},
["Evocar Arquétipo da Descoberta"] = {
359760,
},
["Contrato: Corretores Iluminados"] = {
359786,
},
["Murxstrasza"] = {
359805,
},
["Evocar Vombate Escavador"] = {
359813,
},
["Tece-sonhos Emaranhado"] = {
359843,
},
["Drakks"] = {
359855,
},
["Evocar Arquétipo do Movimento"] = {
359863,
},
["Poção de Cura Cósmica"] = {
359867,
},
["Runa Vantus: Sepulcro dos Primogênitos"] = {
359889,
359890,
},
["Evocar Arquétipo da Animação"] = {
359898,
},
["Revelar a Verdade"] = {
359944,
},
["Amassando Tudo"] = {
359977,
},
["Núcleo de Automa Regulado Magicamente"] = {
360007,
360072,
},
["Prototrama Cósmica"] = {
360013,
361020,
},
["Infusão: Purificação de Cadáver"] = {
360014,
360046,
},
["Pedra Harmonizadora Álica"] = {
360016,
},
["Extensões de Vela Puro-ar"] = {
360088,
360367,
360975,
},
["Estandarte Atormentado dos Oportunos"] = {
360123,
},
["Matriz de Gênese Errática"] = {
360126,
360370,
361287,
},
["Asas Cintilantes"] = {
360184,
},
["Pedra de Essência de Devorador"] = {
360317,
360980,
368212,
},
["Polimento de Armadura Reforçante"] = {
360318,
361118,
},
["Evocar Arquétipo da Serenidade"] = {
360389,
},
["Mortismóvel"] = {
360463,
},
["Sementes Mágicas"] = {
360464,
},
["Protomalha Espinhenta"] = {
360508,
},
["Tendões Acelerantes"] = {
360511,
},
["Exomuco Evoluído"] = {
360514,
},
["Mapa de Patrulha: Terras Sombrias"] = {
360518,
},
["Mapa de Patrulha das Ilhas Partidas"] = {
360532,
},
["Marca do Runicervo do Crepúsculo"] = {
360539,
360541,
},
["Marca do Deimorcego Espreitador Noturno"] = {
360542,
360543,
},
["Marca da Mariposa-de-ardena Cintilante"] = {
360547,
},
["Mapa de Patrulha: Draenor"] = {
360578,
},
["Mapa de Patrulha: Pandária"] = {
360579,
},
["Mapa de Patrulha: Cataclismo"] = {
360581,
},
["Mapa de Patrulha: Nortúndria"] = {
360582,
},
["Mapa de Patrulha: Terralém"] = {
360583,
},
["Mapa de Patrulha: Kul Tiraz e Zandalar"] = {
360593,
},
["Mapa de Patrulha: Kalimdor"] = {
360598,
},
["Mapa de Patrulha: Reinos do Leste"] = {
360599,
},
["Botas do Aprendiz de Visgomante"] = {
360686,
},
["Evocar Arquétipo da Multiplicidade"] = {
360691,
},
["[DNT] Fishing AI Cast"] = {
360718,
},
["Evocar Arquétipo da Metamorfose"] = {
360800,
},
["Marca do Deimorcego Régio"] = {
360880,
360881,
},
["Marca do Corvo Quiroscuro"] = {
360882,
360883,
},
["Marca do Runicervo da Meia-noite"] = {
360885,
360895,
},
["Marca da Mariposa-de-ardena Zibelina"] = {
360899,
360900,
},
["Usar Rede Feéria"] = {
360936,
},
["Draco do Planalto"] = {
360954,
},
["Evocar Arquétipo da Predação"] = {
360986,
},
["Estandarte Criptografado dos Oportunos"] = {
361085,
},
["Estandarte Amortalhado dos Oportunos"] = {
361090,
},
["PH - Banner of the Opportune"] = {
361091,
},
["Evocar Arquétipo da Sobrevivência"] = {
361157,
},
["Chamar Bufonídeo Saltador"] = {
361171,
},
["Mina do Castigador"] = {
367999,
},
["Portal de Pesca"] = {
361264,
},
["Percepciálico"] = {
361356,
},
["Rigiálico"] = {
361357,
},
["Diligiálico"] = {
361358,
},
["Evocar Arquétipo da Astúcia"] = {
361400,
},
["Evocar Arquétipo da Malícia"] = {
361572,
},
["[DNT] Summon Beetles"] = {
361612,
},
["Punhos da Fúria Terrana"] = {
361622,
398378,
398383,
398389,
},
["Kill Credit: E'rnee"] = {
361725,
},
["Infusão de Renome"] = {
361734,
370359,
},
["Halo Desintegrador"] = {
367236,
368794,
368943,
369322,
},
["Iniciador de Portal"] = {
361754,
},
["10 Oferendas Agradecidas"] = {
361886,
},
["1000 de Ânima"] = {
361952,
},
["Indumentária: Loriga Cristacorvo"] = {
362169,
},
["Poção de Proteção"] = {
372010,
},
["pscar test trinket"] = {
362332,
},
["Montante das Visões Desamparadas"] = {
362616,
},
["Chefe Mundial"] = {
1298539,
1298541,
},
["Evocar Arquétipo da Satisfação"] = {
362640,
},
["[DNT] Use Lure AI Cast"] = {
362793,
},
["Brilho Místico"] = {
362867,
},
["Atormentador Sem-Luz"] = {
363086,
},
["Determinação Meticulosa do Gladiador"] = {
363117,
},
["Determinação Ecoante do Gladiador"] = {
363121,
},
["Rato-da-gorja Garra de Ébano Colossal"] = {
363136,
},
["Rato-da-gorja Courúmbreo Colossal"] = {
363178,
},
["Rato-da-gorja Destruidor de Almas Colossal"] = {
363297,
},
["Laçando"] = {
365846,
},
["Tradutores Dimensionais"] = {
363327,
363328,
},
["Velocidade Bruta"] = {
363329,
},
["Autorrecriação"] = {
363330,
},
["Pocopoc Supimpa"] = {
366698,
},
["Aspirando"] = {
363374,
},
["Ataque Ártico"] = {
363411,
364383,
},
["Sombra Viva"] = {
363469,
},
["Ressonador do Gladiador"] = {
363481,
},
["Até a Alvorada"] = {
363494,
},
["Encarnação Efêmera"] = {
363495,
},
["Alinhador do Arquiteto"] = {
363496,
},
["Infusão Umbrática"] = {
363497,
},
["Foice do Leão"] = {
363498,
},
["Ímpeto Flamejante"] = {
363500,
364476,
},
["Égide Eterna do Gladiador"] = {
363522,
},
["Imprecação Devoradora do Gladiador"] = {
363532,
},
["Rugido do Leão"] = {
363557,
363572,
},
["Valsa Rúnica Infinita"] = {
363590,
364399,
},
["Rivalidade"] = {
363591,
364667,
},
["Gatilho de Tornado"] = {
363592,
364555,
},
["Pés de Harmonização de Cifra"] = {
363655,
},
["Farnesim Fatal"] = {
363665,
364492,
},
["Trapaça Concentrada"] = {
363666,
364491,
},
["Bombardeiro Vil"] = {
363667,
364490,
},
["Cura da Alma"] = {
363672,
364470,
},
["O Sol Há de Brilhar Mais Uma Vez"] = {
363674,
364468,
},
["Propósito Glorioso"] = {
363675,
364304,
},
["Lucidez Arcana"] = {
363682,
364539,
},
["Bufonídeo Paciente"] = {
363701,
},
["Protótipo de Saltador"] = {
363703,
},
["Bufonídeo Ferrugem"] = {
363706,
},
["Chá do Grande Afloramento"] = {
363733,
},
["Potencial Primordial"] = {
363734,
},
["Delimitador Voraz"] = {
363737,
},
["Destruição Enfurecida"] = {
363738,
364554,
},
["Pedra de Regresso Dominada"] = {
363799,
},
["Empilhamento"] = {
363913,
364553,
},
["Técnica Imortal"] = {
363949,
364557,
},
["Avatar da Destruição"] = {
363950,
},
["Pacto do Diabrete Malicioso"] = {
363951,
},
["Crescente Calamitoso"] = {
363953,
},
["Despojo Vantajoso"] = {
364086,
},
["Explosão Cósmica"] = {
364087,
},
["Evocar Dardejante Ambistano"] = {
364174,
},
["Evocar Escaravídeo Feroz"] = {
364176,
},
["Evocar Galinídeo Violento"] = {
364178,
},
["Evocar Multifrango"] = {
364181,
},
["Evocar Geoelemental Estabilizado"] = {
364182,
},
["Evocar Água-viva Aterradora"] = {
364184,
},
["[DNT] Kill Credit: Orb Picked Up"] = {
364186,
},
["Evocar Protocosquinhas"] = {
364193,
},
["Evocar Leporídeo Saltador"] = {
364251,
},
["Evocar Microlicídeo"] = {
364252,
},
["Evocar Arquétipo da Vigilância"] = {
364254,
},
["Evocar Ameaça Viperídea"] = {
364256,
},
["Evocar Arquétipo da Renovação"] = {
364259,
},
["Ritual de Ruína"] = {
364433,
},
["Desenho do Arquiteto"] = {
364362,
},
["Florir da Renovação"] = {
364365,
},
["Sopro do Cosmos"] = {
364415,
},
["Fonte Grandiosa"] = {
364417,
},
["Punhos do Primordium"] = {
364418,
},
["Pilar Celestial"] = {
364423,
},
["Mente Sombria"] = {
364424,
},
["Conhecimento"] = {
364427,
},
["Do Crepúsculo"] = {
364428,
},
["Arrancado do Portal"] = {
364436,
},
["Malícia Deliberada"] = {
364437,
},
["Gnomésia Pinhadeiro"] = {
364451,
},
["Ressonância de Pocopoc"] = {
364477,
},
["Visão Zereth"] = {
364480,
},
["Kill Credit: Find a Schematic"] = {
364521,
},
["Unidade"] = {
364642,
364738,
364743,
364758,
364814,
364824,
364852,
364857,
364911,
364922,
364929,
364939,
387431,
},
["Arremessando"] = {
364685,
},
["Elementos Estilhaçados"] = {
364736,
},
["Fragmentos dos Chifres Anciãos"] = {
364742,
},
["Revelar Anomalia"] = {
364871,
},
["Cristalizado"] = {
364999,
},
["Evocar E'rnee"] = {
366069,
},
["Pedra Harmonizadora de Efêmera"] = {
365457,
},
["Osmosiálico"] = {
365522,
},
["Flexiálico"] = {
365524,
},
["Concentrálico"] = {
365527,
},
["Velociálico"] = {
365528,
},
["Obscuriálico"] = {
365539,
},
["Potenciálico"] = {
365540,
},
["Constiálico"] = {
365541,
},
["Curálico"] = {
365542,
},
["Toxiciálico"] = {
365543,
},
["Deflexiálico"] = {
365544,
},
["Absorciálico"] = {
365545,
},
["Reflexiálico"] = {
365546,
},
["Extratiálico"] = {
365547,
},
["Fortiálico"] = {
365548,
},
["Robustiálico"] = {
365549,
},
["Confiálico"] = {
365550,
},
["Eficiálico"] = {
365551,
},
["Comedor de Almas do Gladiador Cósmico"] = {
365559,
},
["Definir Nível da Pedra-chave: 31"] = {
365654,
},
["Definir Nível da Pedra-chave: 32"] = {
365656,
},
["Definir Nível da Pedra-chave: 33"] = {
365658,
},
["Definir Nível da Pedra-chave: 34"] = {
365659,
},
["Definir Nível da Pedra-chave: 35"] = {
365660,
},
["Acrescentar Afixo de Pedra-chave: Infernal"] = {
365664,
},
["Glaive de Guerra Derretida Primeva"] = {
365729,
},
["Espadim Derretido Primevo"] = {
365730,
},
["Magilâmina Derretida Primeva"] = {
365731,
},
["Machadão Derretido Primevo"] = {
365734,
},
["Pocopoc Pirata"] = {
366696,
},
["Pocopoc Aventureira"] = {
366697,
},
["Domar Primordial: Orixal"] = {
365881,
},
["Domar Primordial: Hadeon, o Quebra-pedra"] = {
365941,
},
["Domar Primordial: Garudeon"] = {
365956,
},
["Salvador do Sepulcro"] = {
366057,
366061,
},
["Pocopoc Perversa"] = {
366700,
},
["Pocopoc Pacífica"] = {
366695,
},
["Purify (Cast)"] = {
366386,
},
["Corpo de Bronze e Ouro de Pocopoc"] = {
366270,
},
["Corpo de Berílio e Prata de Pocopoc"] = {
366280,
},
["Corpo de Cobalto e Cobre de Pocopoc"] = {
366281,
},
["Corpo de Rubi e Platina de Pocopoc"] = {
366282,
},
["Componentes de Ouro e Rubi de Pocopoc"] = {
366283,
},
["Câmera do Catalogador"] = {
372822,
406237,
1221728,
},
["Componentes de Prata e Berílio de Pocopoc"] = {
366291,
},
["Componentes de Cobre e Cobalto de Pocopoc"] = {
366292,
},
["Avambraços de Diamante de Pocopoc"] = {
366293,
},
["Enfeite de Rosto de Pocopoc"] = {
366298,
},
["Núcleo Protegido de Pocopoc"] = {
366299,
},
["Núcleo Aprimorado de Pocopoc"] = {
366300,
},
["Componentes de Platina e Esmeralda de Pocopoc"] = {
366301,
},
["Sayaad Aleatório"] = {
366330,
},
["[DNT] Consume Enhancement"] = {
366333,
},
["Tornilho da Gênese"] = {
366436,
},
["Acrescentar Afixo de Pedra-chave: Amortalhada"] = {
366563,
},
["Indumentária: Exoplaca do Autômato Vil"] = {
366626,
},
["Serpente das Nuvens Magenta"] = {
366647,
},
["Assistente Pré-Fabricado"] = {
366656,
},
["Pocopoc Chef"] = {
366694,
},
["Pocopoc Almirante"] = {
366699,
},
["Pocobold"] = {
366718,
},
["Indumentária: Vestimenta dos Valarjares Honrados"] = {
366715,
},
["Pepepoc"] = {
366735,
},
["Arsenal: Armamentos Ferro Negro"] = {
366756,
},
["Arsenal: Lâminas de Eluna"] = {
366786,
},
["Indumentária: Paramentos Perversos do Arcanum"] = {
366787,
},
["Indumentária: Panos da Meia-noite do Vagante"] = {
366788,
},
["Rastejante Cascudo"] = {
366789,
},
["Pacoruco"] = {
366790,
},
["Jigglesworth Sênior"] = {
366791,
},
["Barrilete dos Céus"] = {
366792,
},
["Maka'jinho"] = {
366833,
},
["Pippin"] = {
366841,
},
["Drazka'zet, o Irascível"] = {
366842,
},
["Esfera da Cogitação Iluminada"] = {
366861,
},
["Pocopoc Régia Adorável"] = {
366883,
},
["Incenso da Infinitude"] = {
366882,
},
["Pedra de Regresso Iluminada"] = {
366945,
},
["Ash'adar, o Arauto da Aurora"] = {
366962,
},
["Matriz de Deslocamento do Corretor"] = {
367013,
},
["Baú Minado de Xy'rath"] = {
367021,
},
["Traje Sobressalente de Xy'rath"] = {
367036,
},
["Mimo de Veludo Vermelho"] = {
367052,
},
["Criar Terra Desperta"] = {
367152,
},
["Percepção!"] = {
367155,
},
["Inventividade"] = {
367158,
},
["Criar Fogo Desperto"] = {
367161,
},
["Uso do Dispositivo"] = {
367162,
},
["Criar Ordem Desperta"] = {
367163,
},
["Criar Ar Desperto"] = {
367165,
},
["Criar Gelo Desperto"] = {
367166,
},
["Criar Decomposição Desperta"] = {
367167,
},
["Bô de Oficina Prestativo"] = {
367189,
},
["Sabre Singular de Xy'rath"] = {
367191,
},
["Círculo Musical Jiro"] = {
367202,
},
["Primeiro Signo"] = {
367241,
},
["Elegia dos Eternos"] = {
367246,
},
["Oferenda aos Primogênitos"] = {
367293,
},
["Engenhosidade do Arquiteto"] = {
367307,
368203,
},
["Brilhantismo Prismático"] = {
367325,
},
["Protoforja de Bolso"] = {
367333,
},
["Ninhada do Festim sem Fim"] = {
367336,
},
["Indumentária: Ornamentos da Meia-noite do Andarilho"] = {
367350,
},
["Pocopoc"] = {
367376,
},
["Glifo do Lupino Espectral"] = {
367389,
},
["Lupino Espectral"] = {
367388,
},
["Glifo do Vulpino Espectral"] = {
367393,
},
["Vulpino Espectral"] = {
367392,
},
["Aprimoramento Eterno"] = {
367405,
},
["Conduítes de Graça"] = {
367421,
},
["Implemento de Difusão do Protetor"] = {
367470,
},
["Criar Ira Desperta"] = {
367567,
},
["Transformação Protopológica"] = {
367568,
},
["Indumentária: Sinos do Arlequim de Negraluna"] = {
367579,
},
["Indumentária: Fios Violeta do Vagabundo"] = {
367582,
},
["Indumentária: Ornamentos Violeta do Andarilho"] = {
367583,
},
["Espada Longa Derretida Primeva"] = {
367585,
},
["Maça Derretida Primeva"] = {
367586,
},
["Bagateira Calcinada de Obsidiana"] = {
367587,
},
["Alabarda Calcinada de Obsidiana"] = {
367588,
},
["Quebra-fuça Calcinado de Obsidiana"] = {
367589,
},
["Espadão Calcinado de Obsidiana"] = {
367590,
},
["Esmagador Calcinado de Obsidiana"] = {
367591,
},
["Invocadora Calcinada de Obsidiana"] = {
367592,
},
["Fatiador Calcinado de Obsidiana"] = {
367593,
},
["Acha Rúnica Calcinada de Obsidiana"] = {
367594,
},
["Avambraços Derretidos Primevos"] = {
367601,
},
["Correão Derretido Primevo"] = {
367602,
},
["Brafoneiras Derretidas Primevas"] = {
367603,
},
["Coxotes Derretidos Primevos"] = {
367604,
},
["Elmo Derretido Primevo"] = {
367605,
},
["Manoplas Derretidas Primevas"] = {
367606,
},
["Escarpes Derretidas Primevas"] = {
367607,
},
["Peitoral Derretido Primevo"] = {
367608,
},
["Munhequeira Aliada do Companheirismo"] = {
367614,
},
["Guarda-peito Aliado da Generosidade"] = {
367615,
},
["Coturnos da Impunidade em Fúria"] = {
367616,
},
["Elmo da Vingança em Fúria"] = {
367617,
},
["Cinto de Fogofrio Instável"] = {
367618,
},
["Guarda-pernas de Fogofrio da Preparação"] = {
367619,
},
["Coral-espreitadora Ondarraia"] = {
367620,
},
["Defensor Derretido Primevo"] = {
367622,
},
["Escudo do Lar"] = {
367623,
372031,
},
["Indumentária: Munições do Coureador"] = {
367627,
},
["Indumentária: Correntes dos Valarjares Honrados"] = {
367633,
},
["Indumentária: Ornamentos Lazúli do Errante"] = {
367637,
},
["Indumentária: Panos Lazúli do Vagante"] = {
367638,
},
["Lupino do Elo do Coração"] = {
367673,
},
["Grande Serpe Empanturrada de Éter"] = {
367676,
},
["Cabeçada de Vombate"] = {
367682,
},
["Ichabod"] = {
367696,
},
["Definir Mapa da Pedra-chave: Tazavesh: Gambito de So'leah"] = {
367697,
},
["Definir Mapa da Pedra-chave: Tazavesh: Ruas das Maravilhas"] = {
367698,
},
["Ursoquinho"] = {
367702,
},
["Liga Calcinada de Obsidiana"] = {
367713,
},
["Liga em Fúria"] = {
367714,
},
["Talho de Lupino"] = {
367722,
},
["Sabedoria da Rapinante"] = {
367733,
},
["Zumbisson"] = {
367748,
},
["Garrlok"] = {
367768,
},
["Esmagacasco"] = {
367778,
},
["Guardiã da Caçadora"] = {
367800,
},
["Estilhaço da Fenda Pulsante"] = {
367802,
368775,
},
["Arca de Tesouros Adquiridos"] = {
367804,
367805,
},
["Impacto do Rompe-terra"] = {
367808,
},
["Tartaruga Casco Verde Selvagem"] = {
367826,
},
["Núcleo de Intensidade do Recuperador"] = {
367835,
368894,
},
["Kodo de Cerco Encouraçado"] = {
367875,
},
["Gaiola de Ideias Invasiva"] = {
367885,
},
["Xyspada para Longe"] = {
367891,
},
["Fonte de Poder Efêmero"] = {
367894,
},
["Recipiente das Possibilidades Profundas"] = {
367898,
},
["Teia Diáfana Ressoante"] = {
367938,
},
["Carapaça Ressoante"] = {
367939,
},
["Muco Ressoante"] = {
367940,
},
["Recrescimento Ressoante"] = {
367941,
},
["Eclipse Sinistro"] = {
367924,
},
["Cicatrizes da Contenda Fraterna"] = {
367929,
367930,
},
["Esperança do Leão"] = {
367950,
},
["Desespero do Remanescente"] = {
367951,
},
["Singularidade Suprema"] = {
367952,
},
["Julgamento Perverso"] = {
367953,
369238,
},
["Indumentária: Invólucro Bélico dos Valarjares Honrados"] = {
367967,
},
["Areias Prodigiosas"] = {
367973,
},
["Neutralizar Segurança"] = {
367983,
},
["Bufonídeos Pululantes"] = {
368029,
},
["Cera de Provis"] = {
368038,
},
["Integração de Automas"] = {
368050,
},
["Recipiente de Espécime de Firim"] = {
368121,
},
["Rato-da-gorja Empestilado Colossal"] = {
368105,
},
["Pterrordax Dourado Encouraçado"] = {
368126,
},
["Rato-da-gorja Espectrificado Colossal"] = {
368128,
},
["Feitor de Zereth"] = {
368158,
},
["Destino Desatado"] = {
368205,
},
["Indumentária: Talacascas do Pesadelo do Arquidruida"] = {
368236,
},
["Indumentária: Paramentos da Caldeira Adormecida"] = {
368248,
},
["Indumentária: Ossos do Caçador de Sangue"] = {
368249,
},
["Indumentária: Trapos do Bucaneiro Espadachim"] = {
368250,
},
["Indumentária: Ornamentos Carmesins do Errante"] = {
368270,
},
["Indumentária: Panos Carmesins do Vagante"] = {
368272,
},
["Saca de Frutas Misteriosas"] = {
368278,
},
["Indumentária: Loriga dos Valarjares Honrados"] = {
368301,
},
["Indumentária: Ornamentos Nevados do Andarilho"] = {
368305,
},
["Indumentária: Panos Nevados do Vagante"] = {
368306,
},
["Indumentária: Trapos do Bucaneiro Audaz"] = {
368307,
},
["Arsenal: Armamentos de Fogovil Rubi"] = {
368312,
},
["Ranúnculo"] = {
368314,
},
["Núcleo de Automa Infestado"] = {
368316,
},
["Acrescentar Afixo de Pedra-chave: Criptografada"] = {
368328,
},
["Ensinamentos dos Anciãos"] = {
368389,
},
["Decantador do Potencial Inexplorado"] = {
368491,
},
["Módulo de Ombros do Sepulcro"] = {
368663,
},
["Módulo de Torso do Sepulcro"] = {
368664,
},
["Módulo de Elmo do Sepulcro"] = {
368665,
},
["Módulo de Perna do Sepulcro"] = {
368666,
},
["Módulo de Mão do Sepulcro"] = {
368667,
},
["Disfarce de Guinchacéu Bem-penado"] = {
368743,
},
["Regresso para Montalvo"] = {
368788,
},
["Dracoleante Sinuoso"] = {
368893,
},
["Protodraco Renovado"] = {
368896,
},
["Velocidraco Pairavento"] = {
368899,
},
["Dracarisco do Penhasco"] = {
368901,
},
["Difusão de Infusão"] = {
369106,
},
["Criar Mapa do Tesouro"] = {
369177,
375917,
375923,
375927,
},
["Essência do Despertar"] = {
369277,
},
["Chamar Vulto Alado de Obsidiana"] = {
369293,
},
["Ventos de Ohn'ahra"] = {
381996,
},
["Proteção Terrena"] = {
375270,
},
["Mapa do Tesouro: Chapada Ohn'ahrana"] = {
369403,
378946,
},
["Preditor Brilhante, Jade"] = {
369451,
},
["Amálgama da Raiva"] = {
369476,
},
["Pulante do Charco Cerúleo"] = {
369480,
},
["Uivo Atroz"] = {
369666,
},
["Poção de Experiência"] = {
369707,
},
["Dragonetinho Ônix Adornado"] = {
369723,
374514,
},
["Rede Longa Versátil"] = {
369814,
},
["Remédio Ornitológico"] = {
369991,
},
["Reiniciar Corrida"] = {
370007,
},
["Caçada ao Tesouro"] = {
370090,
370304,
},
["Combinar Peças"] = {
370098,
},
["Arrancar Penas"] = {
370150,
},
["Arremesso de Paraquedas"] = {
374817,
},
["Deslocamento do Fogo"] = {
370274,
},
["Comedor de Almas do Gladiador Eterno"] = {
370346,
},
["Tributo ao Iluminado"] = {
370356,
},
["Ferramentas"] = {
370384,
},
["Companhia"] = {
370433,
},
["Frasco do Olho do Furacão"] = {
370438,
371354,
},
["Frasco de Ar Inerte"] = {
370453,
371204,
},
["Frasco de Preservação Gélida"] = {
370456,
370653,
370661,
370662,
},
["Frasco Enregelado de Raiva Corruptora"] = {
370457,
374000,
},
["Frasco do Isolamento Carregado"] = {
370460,
371386,
},
["Frasco de Fúria Glacial"] = {
370462,
373257,
},
["Frasco de Potencialização Estática"] = {
370463,
370652,
},
["Frasco da Versatilidade Tépida"] = {
370465,
371172,
},
["Frasco de Aptidão Aerado"] = {
370472,
371458,
393712,
393713,
},
["Frasco de Finesse Fumegante"] = {
370473,
371457,
393719,
393721,
},
["Frasco Carregado da Diligência"] = {
370476,
371186,
},
["Poção da Fatalidade Gélida"] = {
370478,
371646,
371651,
371653,
},
["Frasco da Percepção Cristalino"] = {
370483,
371454,
393715,
393716,
},
["Frasco do Caos Elemental"] = {
370504,
371339,
},
["Poção de Cura Revigorante"] = {
370511,
370539,
},
["Podridão Engarrafada"] = {
370521,
372046,
},
["Poção de Concentração Congelada"] = {
370524,
371033,
},
["Poção da Clareza Gelada"] = {
370525,
371149,
371151,
371152,
},
["Poção da Vitalidade Definhante"] = {
370528,
371039,
},
["Agente de Canalização Neural Residual"] = {
370533,
371622,
},
["Suspensão de Esporos Delicada"] = {
370536,
371055,
},
["Poção Elemental do Poder Extremo"] = {
370543,
371028,
},
["Poção de Mana Aerada"] = {
370547,
370607,
},
["Poção Elemental de Poder"] = {
370551,
371024,
},
["Poção do Zéfiro Silenciado"] = {
370556,
371125,
371133,
371134,
},
["Poção de Lufadas"] = {
370558,
371164,
371166,
371167,
},
["Poção da Revelação Chocante"] = {
370561,
},
["Auricular da Concentração Tranquila"] = {
370568,
},
["Jogar Torta"] = {
370616,
370937,
},
["Falcostruz Esmeralda Esquivo"] = {
370620,
},
["Caldeirão de Poção do Poder"] = {
370668,
371515,
371519,
371521,
},
["Caldeirão de Poção do Poder Extremo"] = {
370672,
},
["Caldeirão dos Pookas"] = {
370673,
},
["Pedra do Alquimista Reforçante"] = {
370676,
375844,
},
["Pedra do Alquimista Álacre"] = {
370677,
375626,
},
["Indumentária: Dedicação do Cavaleiro Sangrento"] = {
370686,
},
["Detector de Metal da Expedição"] = {
370687,
},
["Transmutar: Fogo Desperto"] = {
370707,
},
["Transmutar: Gelo Desperto"] = {
370708,
},
["Transmutar: Terra Desperta"] = {
370710,
},
["Transmutar: Ar Desperto"] = {
370711,
},
["Transmutar: Decomposição dos Elementos"] = {
370714,
},
["Transmutar: Ordem dos Elementos"] = {
370715,
},
["Convergente Primevo"] = {
370717,
},
["Omnium Draconis"] = {
370722,
},
["Incenso da Sagacidade"] = {
370723,
371233,
371282,
371283,
},
["Incenso Sonífero"] = {
370724,
371239,
371299,
371301,
},
["Incenso Exultante"] = {
370725,
371467,
371493,
371494,
371497,
371500,
},
["Incenso Férvido"] = {
370728,
},
["Dracônio Fluídico Estável"] = {
370729,
},
["Sal da Ninhada"] = {
370730,
},
["Óleo de Chamas Buliçosas"] = {
370731,
},
["Aprimoramento de Poção de Agitação"] = {
370732,
},
["Ornamentação do Frasco Reativo"] = {
370733,
},
["Percepção Ilustre"] = {
370735,
},
["Inibidor de Absorção de Poções"] = {
370738,
371700,
},
["Experimento Básico com Poção"] = {
370743,
},
["Experimento Avançado com Poção"] = {
370745,
},
["Experimento Básico com Frasco"] = {
370746,
},
["Experimento Avançado com Frasco"] = {
370747,
},
["Planacosta Morsano"] = {
370770,
},
["Fogofrio Instável"] = {
370788,
},
["Revelação Chocante"] = {
370816,
},
["Indumentária: Vestuário da Patrulheira Sombria"] = {
370822,
},
["Antídoto de Toxina"] = {
371045,
407187,
},
["Elixir Mágico do Peão com Vertigem de Movimento"] = {
371050,
},
["Disfarce de Guinchacéu Bem-penado v2"] = {
371103,
},
["Rastreamento de Bandeira"] = {
1298345,
1320592,
},
["Magmamute Subterrâneo"] = {
371176,
},
["Derreter Dracônio"] = {
371224,
},
["Derreter Serevita"] = {
371225,
},
["Garrafa de Água Salobra"] = {
371279,
371323,
},
["Tanque de Autoexcretocoleta de Troçapiu"] = {
371300,
},
["Linha de Ligação"] = {
371303,
},
["Espetos de Armadura"] = {
371349,
372528,
396581,
},
["Foice de Khaz'gorita"] = {
371365,
},
["Picareta de Khaz'gorita"] = {
371366,
},
["Faca de Esfolamento de Khaz'gorita"] = {
371367,
},
["Conjunto de Agulhas de Khaz'gorita"] = {
371368,
},
["Faca do Coureiro de Khaz'gorita"] = {
371369,
},
["Caixa de Ferramentas do Coureiro de Khaz'gorita"] = {
371371,
},
["Martelo Tocado pelo Dragão Negro"] = {
371372,
},
["Caixa de Ferramentas do Ferreiro de Khaz'gorita"] = {
371374,
},
["Chave-mestra de Serevita"] = {
371394,
371811,
},
["Martelo de Consertos de Serevita"] = {
371768,
},
["Bibi, a Bigorna"] = {
371403,
378738,
},
["Martelo de Ferreiro de Khaz'gorita"] = {
371412,
},
["Disfarce de Harpia Bem-penado da Professora Troçapiu"] = {
371470,
},
["Deciframento de Cifras Ancestrais"] = {
371525,
371574,
},
["Desgrenhado"] = {
371534,
},
["Preparar Caldeirão de Poção do Poder Extremo"] = {
406963,
406964,
406965,
},
["Bebida Suspeitosamente Nebulosa"] = {
371541,
371546,
371547,
},
["[DNT] Summon Brena's Totem"] = {
371593,
},
["Faísca"] = {
371594,
},
["Martelo e Prego"] = {
371603,
},
["Evocar Violência Violeta"] = {
371621,
},
["Evocar Patorrã Misteriosa"] = {
371636,
},
["M.A.S.S.A."] = {
371637,
},
["Ferramenta Aprimorada Primeva"] = {
371641,
371680,
371681,
},
["Pedra de Amolar Primeva"] = {
371650,
},
["Evocar Minimonstro Cristalino"] = {
371655,
},
["Contrapeso Primevo"] = {
371674,
},
["Evocar Senhor Muskoxeles"] = {
371675,
},
["Arma Balanceada Primeva"] = {
371676,
371677,
371678,
},
["Lamipetra Primeva"] = {
371682,
},
["Cetro do Meridiano"] = {
371689,
},
["Procurando na Bolsa"] = {
371831,
},
["Cave In Clear [DNT]"] = {
371707,
},
["Preparar Caldeirão dos Pookas"] = {
371723,
371724,
371725,
},
["Vingança em Fúria"] = {
371886,
},
["Evocar Yipper"] = {
371925,
},
["Astutícora Perdido no Tempo"] = {
371930,
},
["M.A.S.S.A.P.L.U.S."] = {
372084,
},
["Protodraco Renovado: Escamas Vermelhas"] = {
372091,
},
["Atirador de Estrelas"] = {
372092,
},
["Saco de Sabor Alquímico"] = {
372120,
},
["Batida Estelar 2"] = {
372282,
},
["Estandarte do Torneio"] = {
372403,
},
["Retirada Rápida"] = {
372409,
},
["Feixe de Desestabilização Temporal"] = {
372959,
373029,
},
["Lança Rubi"] = {
372533,
},
["Capacete-foguete com Imbuição Elemental"] = {
372573,
382371,
},
["Franjinha Lazúli"] = {
372585,
},
["Chamariz Carregado"] = {
372666,
390568,
},
["Evocar Peixe da Sorte de Jean"] = {
372750,
},
["Usar Cristal Lazúli Exaurido"] = {
372762,
},
["Item Equipado Rastreador de Totem"] = {
372848,
},
["Defensor Lazúli Potencializador"] = {
373031,
},
["M.A.S.S.A.P.R.E.M.I.U.M."] = {
373061,
},
["Açoite de Corda"] = {
373112,
},
["[PH] Primalist Keystone"] = {
373127,
},
["Absorver Elementos"] = {
373160,
},
["Dispositivo da Sabedoria Armazenada"] = {
373230,
},
["Soco do Dragão Sagrado"] = {
373235,
397648,
397650,
397652,
},
["Potencial Fatídico"] = {
373264,
},
["Destino Fatídico"] = {
373266,
},
["Black Dragon Touched Hammer Bonus (DNT)"] = {
373288,
},
["Furtivex 54 Defeituoso"] = {
373351,
},
["Essência da Água Concentrada"] = {
373463,
},
["Fusão dos Fragmentos de Chamas"] = {
373564,
},
["Drenar Grânulo Temporal"] = {
373569,
},
["Sopro Emprestado"] = {
373629,
},
["Magmamute Leal"] = {
373859,
},
["Bênção de Tyr"] = {
394716,
},
["Harmonização"] = {
373966,
},
["Zigue-zigue Domado"] = {
374032,
},
["Zigue-zigue Lazúli"] = {
374034,
},
["Zigue-zigue Verdejante"] = {
374048,
},
["Terrumador Concedido"] = {
374071,
},
["Salamantra Ancestral"] = {
374090,
},
["Salamantra Escamacoral"] = {
374097,
},
["Salamantra de Borrascouro"] = {
374098,
},
["Lesma Fumegante"] = {
374138,
},
["Caracolack"] = {
374155,
},
["Elesmental Pegajoso"] = {
374157,
},
["Lesmamundo Obstinada"] = {
374162,
},
["Mamute de Arrasto Concedido"] = {
374172,
},
["Mamute Musgoso"] = {
374194,
},
["Portador da Trilha-prado"] = {
374196,
},
["Fórmula Rejuvenescedora"] = {
374203,
375881,
},
["Besta de Carga de Couro Pétreo do Explorador"] = {
374204,
},
["Gelidez das Profundezas"] = {
374233,
},
["Purificação de Tyr"] = {
374243,
},
["Lizi, a Andarilha Dorso-do-trovão"] = {
374247,
},
["Passochifre Inquieto"] = {
374263,
},
["Magmamute Furioso"] = {
374275,
},
["Magmamute Renovado"] = {
374278,
},
["Rubi da Rainha Esmerado"] = {
374437,
},
["Safira Mística Zen"] = {
374438,
},
["Esmeralda Vibrante Energizada"] = {
374439,
},
["Ônix Fendido do Sensei"] = {
374440,
},
["Âmbar da Eternidade Sólido"] = {
374441,
},
["Alexstraszita Esmerada"] = {
374442,
},
["Alexstraszita do Sensei"] = {
374443,
},
["Alexstraszita Radiante"] = {
374444,
},
["Alexstraszita Mortal"] = {
374445,
},
["Malygita Radiante"] = {
374446,
},
["Malygita Energizada"] = {
374447,
},
["Malygita Zen"] = {
374448,
},
["Malygita Tempestuosa"] = {
374449,
},
["Yseralda Esmerada"] = {
374450,
},
["Yseralda Afiada"] = {
374453,
},
["Yseralda Energizada"] = {
374454,
},
["Yseralda Veloz"] = {
374455,
},
["Neltharita do Sensei"] = {
374456,
},
["Neltharita Afiada"] = {
374457,
},
["Neltharita Zen"] = {
374458,
},
["Neltharita Fraturada"] = {
374459,
},
["Nozdorita Serrilhada"] = {
374460,
},
["Nozdorita Vigorosa"] = {
374461,
},
["Nozdorita Pujante"] = {
374462,
},
["Nozdorita Estável"] = {
374463,
},
["Diamante Ilimitado Inscrito"] = {
374465,
},
["Diamante Ilimitado Ferino"] = {
374467,
},
["Diamante Ilimitado Habilidoso"] = {
374468,
},
["Testar Orbe da Pedra Primeva"] = {
374469,
},
["Diamante Ilimitado Resplandecente"] = {
374470,
},
["Armação de Medalhão em Camadas"] = {
374472,
},
["Fecho Cintilante"] = {
374475,
},
["Ampola Dracônica"] = {
374477,
},
["Lente sem Armação"] = {
374478,
},
["Pedra Lustrosa"] = {
374480,
},
["Areia Bisotante"] = {
374483,
},
["Boneca de Desenho"] = {
374484,
},
["Ídolo da Mãe da Vida"] = {
374486,
376642,
},
["Ídolo do Tecencantos"] = {
374488,
376640,
},
["Ídolo do Sonhador"] = {
374490,
376638,
},
["Ídolo do Guardião da Terra"] = {
374493,
376636,
},
["Pingente dos Perigos Iminentes"] = {
374494,
},
["Amuleto Adornado do Combatente Carmesim"] = {
374495,
},
["Sinete Adornado do Combatente Carmesim"] = {
374496,
},
["Sinete da Visão Titânica"] = {
374497,
},
["Ampulheta Envolta em Anéis"] = {
374498,
376300,
},
["Laço Elemental"] = {
374499,
375323,
},
["Gargantilha de Anteparo"] = {
374501,
375218,
},
["Estátua do Narcisista"] = {
374502,
376585,
},
["Entalhe Vermelho Revitalizante"] = {
374506,
376020,
},
["Estátua do Arauto de Tyr"] = {
374508,
376955,
},
["“Piñata” de Djaradin"] = {
374509,
},
["Dragonetinho Rubi Adornado"] = {
374510,
375711,
},
["Dragonetinho Esmeralda Adornado"] = {
374511,
375712,
},
["Dragonetinho Safira Adornado"] = {
374512,
375709,
},
["Dragonetinho Âmbar Adornado"] = {
374516,
375710,
},
["Prisma de Projeção"] = {
374518,
374957,
},
["Oferenda Adornada"] = {
374522,
},
["Prisma Convergente"] = {
374525,
376088,
},
["Bifocais para Negrito"] = {
374530,
},
["Lupa do Relicário para Canhoto"] = {
374531,
},
["Lupa de Ônix Fendido"] = {
374532,
},
["Foco Cromático"] = {
374537,
},
["Trifocais para Letras Miúdas"] = {
374538,
},
["Magnificador de Margem Magnífico"] = {
374540,
},
["Lupas de Alexstraszita"] = {
374542,
},
["Visão da Sonhadora"] = {
374547,
},
["Glória do Guardião"] = {
374548,
},
["Prêmio do Guarda da Terra"] = {
374549,
},
["Paciência do Vigia do Tempo"] = {
374550,
},
["Coração de Dragão Adornado"] = {
374551,
},
["Harmonia Elemental"] = {
374553,
},
["Castanha"] = {
374600,
},
["Difusor de Fumaça"] = {
374604,
},
["Criar Decalque de Tabuleta"] = {
374629,
},
["Batedora"] = {
374678,
},
["Planárvore Perdido no Tempo"] = {
374710,
},
["Pistache"] = {
374734,
},
["Espírito das Marés"] = {
374751,
},
["Espírito da Poeira"] = {
374755,
},
["Espírito Ardente"] = {
374840,
},
["Espírito da Ventania"] = {
374883,
},
["Pimpão"] = {
374887,
},
["Bigodruks"] = {
374889,
},
["Posses Mais Valiosas"] = {
374893,
},
["Xodó"] = {
374895,
},
["Definir Mapa da Pedra-chave: Docas de Ferro"] = {
374925,
},
["Definir Mapa da Pedra-chave: Central do Carrilcruel"] = {
374926,
},
["Tempestade Forjada"] = {
381698,
},
["Senhor Fofucho"] = {
374998,
},
["Chama Espectral"] = {
375035,
},
["Tomo Atormentado"] = {
375036,
},
["Rosana"] = {
375043,
},
["Bumbo"] = {
375045,
},
["Mamurelo"] = {
375047,
},
["Óculos Escuros de \"Vidrilho\""] = {
375063,
},
["Asa dos Desejos de Fênix"] = {
375084,
},
["Asagris"] = {
375085,
},
["Federico"] = {
375089,
},
["Iggy"] = {
375090,
},
["Máscara Resiliente do Combatente Carmesim"] = {
375126,
},
["Peito d'Armas Resiliente do Combatente Carmesim"] = {
375127,
},
["Calçotes Resilientes do Combatente Carmesim"] = {
375128,
},
["Ombreiras Resilientes do Combatente Carmesim"] = {
375129,
},
["Luvas Resilientes do Combatente Carmesim"] = {
375130,
},
["Botas Resilientes do Combatente Carmesim"] = {
375131,
},
["Munhecas Resilientes do Combatente Carmesim"] = {
375132,
},
["Cinto Resiliente do Combatente Carmesim"] = {
375133,
},
["Capucho Adamantino do Combatente Carmesim"] = {
375134,
},
["Malha de Anéis Adamantina do Combatente Carmesim"] = {
375135,
},
["Perneiras Adamantinas do Combatente Carmesim"] = {
375136,
},
["Palas Adamantinas do Combatente Carmesim"] = {
375137,
},
["Manoplas Adamantinas do Combatente Carmesim"] = {
375138,
},
["Botinas Adamantinas do Combatente Carmesim"] = {
375139,
},
["Manilhas Adamantinas do Combatente Carmesim"] = {
375140,
},
["Cinturão Adamantino do Combatente Carmesim"] = {
375141,
},
["Botas de Expulsão Viscosa"] = {
375142,
},
["Palmilhas de Espinhos Tóxicos"] = {
375143,
},
["Casaco de Pele do Coração Quentinho Aliado"] = {
375144,
},
["Munhecas do Espírito Antigo"] = {
375145,
},
["Fazedores de Bolas de Neve"] = {
375146,
},
["Cordão de Badulaques Espirituais"] = {
375147,
},
["Capuz do Espírito em Fúria"] = {
375148,
},
["Palmilhas da Reparação em Fúria"] = {
375149,
},
["Pisoteadores Encharcados de Peçonha"] = {
375150,
},
["Botinas de Granizo Ácido"] = {
375151,
},
["Laço do Espírito do Vento"] = {
375152,
},
["Gotejador de Orvalho do Ancestral"] = {
375153,
},
["Guantes com Rédeas Escamadas"] = {
375154,
},
["Botas do Indulto em Fúria"] = {
375155,
},
["Protetor de Elmo Encadeado em Fúria"] = {
375156,
},
["Guarda-pernas de Sansok Khan Aliados"] = {
375157,
},
["Adornos de Presa"] = {
377708,
},
["Kit de Armadura Feroz"] = {
375162,
},
["Tenda de Gnoll"] = {
375171,
},
["Pufe Morsano"] = {
375172,
376751,
},
["Pelego em Fúria"] = {
375176,
},
["Escamas em Fúria"] = {
375180,
},
["Bolsa Floral Luxuosa"] = {
375189,
},
["Mochila Reforçada"] = {
375190,
},
["Casquete do Esfolador Perito"] = {
375191,
},
["Murça Resplandecente"] = {
375192,
},
["Luvas à Prova de Choque"] = {
375193,
},
["Guarda-pó Magistral"] = {
375194,
},
["Avental à Prova de Chamas"] = {
375195,
},
["Chapéu do Alquimista Perito"] = {
375196,
},
["Capucho Fulgurante"] = {
381424,
},
["Pétala"] = {
375223,
},
["Salamantra Perdida no Tempo"] = {
375235,
},
["Salamantra Rosa"] = {
375242,
},
["Piloto"] = {
375266,
},
["Gume Entalhado"] = {
375293,
},
["Frasco d'Água"] = {
375295,
},
["Conjunto de Asa Garranegra"] = {
375298,
},
["Adenzinho"] = {
375312,
},
["Quack-E"] = {
375321,
382332,
},
["Pato Viridente"] = {
375344,
},
["Pato Perdido no Tempo"] = {
375355,
},
["Pedra de Regresso do Andarilho do Tempo"] = {
375357,
},
["Anel dos Sentimentos Maravilhoso"] = {
375369,
},
["Ajudante Cascudinho"] = {
375378,
},
["Kit Médico"] = {
375381,
},
["Aninhador Penapreta"] = {
375413,
},
["Plumaluz"] = {
375448,
},
["Dente-de-lenha Nado-costas"] = {
375473,
},
["Somnius"] = {
414994,
},
["Ventos Encantados"] = {
375497,
},
["Dentola"] = {
375499,
},
["Jubah"] = {
375511,
},
["Patos"] = {
375536,
},
["Juberílio"] = {
375553,
},
["Potro Vorquim Perdido no Tempo"] = {
375567,
},
["Lançar Ancinho"] = {
375570,
},
["Collibrius"] = {
414979,
},
["Magia Azul Fervilhante"] = {
375607,
},
["Kobaldt"] = {
375642,
},
["Spyragos"] = {
375707,
},
["Tempestinha Primevo"] = {
375713,
},
["Isca de Cavala de Bojo Escamoso"] = {
375779,
},
["Isca de Piranha de Mil-mordidas"] = {
375781,
},
["Isca de Cabeça de Dragão Temporal"] = {
375784,
},
["Isca de Peixe-espinho Cerúleo"] = {
375785,
},
["Lápis Cristalino"] = {
375845,
},
["Pote de Insetos de Keshki"] = {
375855,
},
["Mapa do Tesouro: Costa Desperta"] = {
375918,
},
["Mapa do Tesouro: Thaldraszus"] = {
375920,
},
["Mapa do Tesouro: Vasta Lazúli"] = {
375926,
},
["Feromônios Engarrafados"] = {
375935,
},
["Elo do Novo Começo"] = {
376233,
},
["Evocar Lorde Basilton"] = {
376302,
},
["Trompa do Caçador Potente"] = {
376438,
},
["Open Garrision Tree [DNT]"] = {
376443,
378853,
},
["Capuz do Surto Temporal"] = {
376492,
},
["Sobreveste dos Azuis"] = {
376493,
387144,
},
["Amarra da Gesticulação em Fúria"] = {
376494,
},
["Culotes da Possibilidade em Fúria"] = {
376495,
387307,
},
["Solas do Dragão Azul"] = {
376496,
383200,
},
["Munhequeiras Aliadas da Dilação Temporal"] = {
376497,
},
["Sapatilhas de Lazulinho"] = {
376501,
},
["Faixa de Cronotrama"] = {
376505,
},
["Manto de Selvatrama do Combatente Carmesim"] = {
376519,
},
["Túnica de Selvatrama do Combatente Carmesim"] = {
376520,
},
["Botinas de Selvatrama do Combatente Carmesim"] = {
376521,
},
["Luvas de Selvatrama do Combatente Carmesim"] = {
376522,
},
["Capuz de Selvatrama do Combatente Carmesim"] = {
376523,
},
["Perneiras de Selvatrama do Combatente Carmesim"] = {
376524,
},
["Ombreiras de Selvatrama do Combatente Carmesim"] = {
376525,
},
["Faixa de Selvatrama do Combatente Carmesim"] = {
376526,
},
["Embraces de Selvatrama do Combatente Carmesim"] = {
376527,
},
["Bolsa da Expedição de Lazulinho"] = {
376529,
},
["Estandarte dos Exploradores de Herbologia"] = {
376531,
387218,
387255,
387257,
},
["Estandarte dos Exploradores de Geologia"] = {
376532,
387911,
387935,
387937,
},
["Flanela de Polimento Vibrante"] = {
376534,
},
["Linha de Bordado Cromática"] = {
376536,
},
["Linha de Bordado Cintilante"] = {
376537,
},
["Magilinha Vibrante"] = {
387284,
387285,
387286,
},
["Magilinha Congelada"] = {
376539,
387291,
387293,
387294,
},
["Magilinha Temporal"] = {
376540,
387295,
387296,
387298,
},
["Revestimento Sedoso Azul"] = {
376541,
387335,
},
["Envoltório de Garra Brônzea"] = {
376542,
396442,
},
["Veste do Alquimista de Selvatrama Magistral"] = {
376544,
},
["Chapéu de Mestre-cuca de Selvatrama Magistral"] = {
376548,
},
["Chapéu de Encantador de Selvatrama Magistral"] = {
376550,
},
["Boné de Pesca de Selvatrama Magistral"] = {
376552,
},
["Chapéu de Jardinagem de Selvatrama Magistral"] = {
376554,
},
["Rolo de Selvatrama em Fúria"] = {
376559,
},
["Sacola de Reagentes de Cronotrama"] = {
376561,
},
["Futricar em Tesoura de Tecido de Dracônio"] = {
376563,
},
["Futricar em Tesoura de Tecido de Khaz'gorita"] = {
376564,
},
["Patinho de Pelúcia Fofuxo"] = {
376565,
},
["Mortalha Funerária Lastimosa"] = {
376566,
383503,
},
["Almofada de Viagem no Tempo"] = {
376567,
387288,
},
["Algifineteira"] = {
376568,
387381,
},
["Tenda de Expedição da Expedição Escama de Dragão"] = {
376570,
},
["Diamante Ilimitado Abrangente"] = {
376582,
},
["Bombarcana"] = {
376600,
},
["Guarda-braços de Dracônio do Combatente Carmesim"] = {
376617,
},
["Peitoral de Dracônio do Combatente Carmesim"] = {
376618,
},
["Manoplas de Dracônio do Combatente Carmesim"] = {
376619,
},
["Grevas de Dracônio do Combatente Carmesim"] = {
376620,
},
["Elmo de Dracônio do Combatente Carmesim"] = {
376621,
},
["Brafoneiras de Dracônio do Combatente Carmesim"] = {
376622,
},
["Escarpes de Dracônio do Combatente Carmesim"] = {
376623,
},
["Cinta de Dracônio do Combatente Carmesim"] = {
376624,
},
["Maçã Azeda"] = {
376662,
},
["Poleiro de Ohuna"] = {
376664,
},
["Escudo de Magma"] = {
379420,
},
["Presa Colorida de Ekrazathal"] = {
376801,
},
["Coragem Líquida"] = {
376814,
},
["Aplicar Kit de Armadura Gélida"] = {
376819,
376845,
376847,
},
["Aplicar Kit de Armadura Feroz"] = {
376822,
376844,
376848,
},
["Aplicar Kit de Armadura Reforçada"] = {
376839,
376843,
376849,
},
["Espalhar Terra"] = {
376868,
},
["Otto"] = {
376873,
},
["Lontruk Batedor Marrom"] = {
376875,
},
["Jaula de Almas Elementais"] = {
376878,
},
["Lontruk de Comerciante de Marfim"] = {
376879,
},
["Batedor Lontruk Amarelo"] = {
376880,
},
["Lontruk de Vanguarda Concedido"] = {
376898,
},
["Lontruk de Guerra Marrom"] = {
376910,
},
["Porta-aeronaus Lontruk de Lountro Mundo"] = {
376912,
},
["Lontruk de Guerra Amarelo"] = {
376913,
},
["Bola de Neve Mágica"] = {
393620,
},
["Arremessar Elemental da Água Engarrafado"] = {
376948,
},
["Ativar Mapa: Dossel do Ápice"] = {
376949,
},
["\"Piñata\" de Djaradin"] = {
376953,
377084,
377085,
},
["Draco do Gladiador Carmesim"] = {
377071,
},
["Rapidez do Andarilho do Horizonte"] = {
393762,
},
["Elevador Dragônico"] = {
377178,
421948,
},
["Força Duradoura"] = {
389419,
},
["Alívio Restaurado"] = {
377229,
},
["Protótipo de Estrutura de Barda Régia"] = {
377280,
},
["Protótipo de Estrutura de Barda de Explorador"] = {
377281,
},
["Weapon Visual"] = {
377318,
},
["Anotações do Armoreiro Nokhid"] = {
377327,
},
["Filhote de Garra de Neve"] = {
377361,
},
["Jabuti Mordinseto"] = {
377392,
},
["Caranguejo de Safira"] = {
377407,
},
["Morde-cobra Listrado"] = {
377417,
},
["Pulante Rosáceo"] = {
377423,
},
["Adorno de Chamas"] = {
377449,
394393,
},
["Globofrio Conjurado"] = {
377450,
396391,
},
["Ícone Encarnado Sussurrante"] = {
377452,
},
["Dom da Devoradora de Tempestade"] = {
377453,
382092,
},
["Rubi Tonitruante"] = {
377454,
},
["Ardil da Morte de Sanguefrio"] = {
377455,
},
["Caminho das Correntes Controladas"] = {
377456,
},
["Totem Total do Mestre"] = {
377457,
},
["Promessa da Guarda-prole"] = {
377462,
382280,
},
["Tocha Maníaca"] = {
377463,
394954,
},
["Invocação Desesperada"] = {
377464,
377465,
},
["Tempestade Detestável"] = {
377466,
},
["Aro da Sorte Absurdamente Luxuoso"] = {
377638,
},
["Colocar Armadilha de Pato"] = {
377679,
},
["Mina Rastejante Reciclada"] = {
377690,
},
["Construir Armadilha"] = {
377752,
},
["Compressão do Tempo"] = {
377781,
},
["Dar Baga Selvagem"] = {
377869,
},
["Recém-alimentado"] = {
1282987,
},
["Estatueta de Kalu'ak"] = {
377804,
377823,
378091,
378092,
},
["Congelar Lava"] = {
377892,
},
["Apontador de Gulchak"] = {
377953,
},
["Óculos de Lente Dividida"] = {
377960,
},
["Gancho Arcano"] = {
378061,
},
["Chocolate de Bolso"] = {
378093,
},
["Reunião para a Vitória"] = {
378134,
},
["Salto a Jato Roubado"] = {
378171,
},
["Toxificação"] = {
378758,
},
["Ajuda do Espírito Ancião"] = {
378225,
},
["Tenacidade de Basran"] = {
378233,
398064,
},
["Tentar de Novo"] = {
378452,
},
["Chocolate Gosmento"] = {
378302,
},
["Inspiração Selvagem"] = {
378315,
},
["Podridão do Tomo"] = {
378391,
},
["Bênção do Quebramundo"] = {
378461,
},
["Seta Titânica"] = {
378733,
},
["Laçar Protodraco"] = {
378778,
},
["Sonho Lúcido"] = {
378935,
},
["Cerveja Fina Dracônica Envelhecida"] = {
379076,
},
["Espinhos Vicejantes"] = {
379396,
379422,
},
["Pulverização"] = {
379492,
},
["Veneno Potente"] = {
379985,
380148,
},
["Summon Massive Lunker (cap)"] = {
380168,
},
["Pedra da Forja de Ombro do Cofre"] = {
380183,
},
["Pedra da Forja do Baú da Câmara"] = {
380184,
},
["Pedra da Forja da Luva da Câmara"] = {
380185,
},
["Pedra da Forja da Perneira da Câmara"] = {
380186,
},
["Pedra da Forja do Elmo da Câmara"] = {
380187,
},
["Calafrio Profundo"] = {
380717,
381064,
},
["Pergaminho das Vendas"] = {
381258,
384486,
384487,
385197,
},
["Placa de Artífice"] = {
381262,
381547,
},
["Frasco Aerado de Mãos Rápidas"] = {
381264,
381270,
393689,
393692,
},
["Garra Curva de Rasgoletal"] = {
381274,
},
["Tambores de Pelego Feral"] = {
381301,
},
["Águas do Salto"] = {
381304,
},
["Armar Tenda de Gnoll"] = {
398159,
},
["Capturar Energia"] = {
381319,
},
["Pedra de Sais de Rocha"] = {
381363,
},
["Temperos Exóticos Variados"] = {
381364,
},
["Batata Duplamente Assada"] = {
381365,
},
["Quacz com Queijo"] = {
381367,
},
["Cavala Assada"] = {
381368,
},
["Possível Proteína"] = {
381369,
},
["Ensopado de Marisco Azedinho Doce"] = {
381370,
},
["Café da Manhã dos Campeões Dracônicos"] = {
381371,
},
["Salada Extra"] = {
381373,
},
["Faca de Corte Impossivelmente Afiada"] = {
381375,
},
["Neve em Cone"] = {
381376,
},
["Bolinho de Banha"] = {
381377,
382761,
},
["Bolo Comemorativo"] = {
381378,
382880,
},
["Guloseima do Filhote Saborosa"] = {
381380,
382909,
},
["Água Condimentada"] = {
381381,
},
["Cuspe de Dragão Delicioso"] = {
381382,
},
["Chá Virabucho"] = {
381383,
},
["Bife de Zapo-de-chifre Calcinado"] = {
381385,
},
["Ovos de Basilisco Mexidos"] = {
381386,
},
["Kebab de Mamute Triplamente Temperado"] = {
381388,
},
["Supostamente Saudável"] = {
381389,
},
["Morte Oportuna"] = {
381391,
},
["Filé de Dentuço"] = {
381392,
},
["Surpresa da Mariposa do Mar"] = {
381393,
},
["Bolo de Peixe Assado no Sal"] = {
381395,
},
["Palitinhos de Peixe Apetitosos"] = {
381396,
},
["Travessa de Frutos do Mar Aromáticos"] = {
381397,
},
["Mix de Frutos do Mar Crepitante"] = {
381398,
},
["Vingança em Prato Frio"] = {
381399,
},
["Corta-língua Milossos"] = {
381400,
},
["Grande Mar Cerúleo"] = {
381402,
},
["Peito de Brúfalo no Bafo"] = {
381403,
},
["Piquenique da Ribeira"] = {
381404,
},
["Deleite de Pato Assado"] = {
381407,
},
["Carne Moída Salgada"] = {
381411,
},
["Biscoito da Sorte Fatídico"] = {
381412,
},
["Ensopado Nutritivo de Yusa"] = {
381413,
382423,
},
["Reverência de Gral"] = {
381415,
},
["Veneração de Gral"] = {
381417,
},
["Devoção de Gral"] = {
381418,
},
["Reserva de Iguarias Dracônicas"] = {
381420,
},
["Fragmento da Lança em Erupção"] = {
381471,
381484,
},
["Telix dos Chifres Tormentosos"] = {
381529,
},
["Aceleração do Relógio de Bolso"] = {
381609,
},
["Dragon Orb Tracker (DNT)"] = {
381643,
},
["Escama de Magmamute Mutante"] = {
381705,
},
["Dragon Orb Tracker 2H (DNT)"] = {
381712,
},
["Chapéu Bacana"] = {
381716,
},
["Pedra do Protetor Ancestral"] = {
381734,
},
["Dragonetes no Barbante"] = {
381736,
},
["Espólios de Neltharus"] = {
381766,
381768,
},
["Protótipo de Estrutura de Barda Finalizado"] = {
381848,
},
["Protótipo de Barda de Explorador Finalizado"] = {
381849,
},
["Muróculos"] = {
381856,
},
["Perda da Inibição"] = {
381879,
},
["Fornecedor de Biscoitos"] = {
381902,
},
["TDY Test Spell (DNT)"] = {
381912,
},
["Inalador de Almas Zapeacelera"] = {
381924,
387246,
},
["Vaporizador de Pragas"] = {
392625,
},
["Vagem Repleta de Vida"] = {
382108,
},
["Ídolo da Decomposição Pura"] = {
388603,
},
["Archote de Signoll Frenético"] = {
382119,
},
["Ardil da Morte de Diamante"] = {
382132,
},
["Isca de Criatura Esquiva"] = {
382134,
442680,
},
["Chifre de Raide da Terra Natal"] = {
382139,
387777,
},
["Baralho Infernal"] = {
382147,
},
["Chamar Bicho Agradecido"] = {
382159,
},
["Relógio do Hospedeiro"] = {
382161,
},
["Arcanocristalização"] = {
382307,
},
["Extensores de Manga Superdesenvolvidos"] = {
382317,
},
["Munhequeiras Desnecessariamente Complexas"] = {
382318,
},
["Manilhas Complicadas"] = {
382319,
},
["Protetores de Pulso Difíceis"] = {
382320,
},
["Carga de Desconstrução Primeva"] = {
382322,
384382,
},
["Granada de Graxa"] = {
382323,
384141,
392612,
392613,
},
["Gambiarra: Sopro de Neltharion"] = {
382324,
},
["Pinhão de Propulsão de Projétil"] = {
382325,
385775,
},
["Mira de Ataque Térmica Avançada"] = {
382326,
386152,
386153,
386154,
},
["Pacote de Fogos de Artifício"] = {
382327,
},
["S.A.L.V.A.D.O.R."] = {
382328,
},
["Amiga do Pescador de Khaz'gorita"] = {
382329,
},
["Lata de Combustão de Criaturas"] = {
382330,
386690,
386835,
386837,
},
["I.S.C.A.P.A.T.O."] = {
382331,
386279,
},
["Granada de Distorção Grudenta"] = {
382333,
384534,
384607,
384608,
},
["Gambiarra: Torretalarme"] = {
382334,
},
["Revoada Fulgurante Verde"] = {
382335,
383731,
},
["A.J.U.D.A."] = {
382336,
},
["Bancada de Trabalho do Faz-tudo Portátil"] = {
382337,
384908,
},
["Bancada de Laboratório de Alquimista Portátil"] = {
382338,
384907,
},
["Algibeira de Minério Agitalodo Sem Fundo"] = {
382339,
},
["Tesoura de Tecido de Khaz'gorita Elastomérica"] = {
382340,
},
["Capacete do Explorador de Khaz'gorita"] = {
382341,
},
["Grampos de Khaz'gorita do Lapidário"] = {
382342,
},
["Deslocador Gravitacional"] = {
382343,
384495,
384515,
384518,
},
["Gambiarra: Circuito Aterrado"] = {
382344,
},
["Fios Amarrados Aleatórios"] = {
382346,
},
["Turbinador Sobrecarregado"] = {
382348,
},
["Unidade de Prevenção de Falha Crítica"] = {
382349,
384341,
},
["Chave de Segurança Calibrada"] = {
382350,
},
["Magazine de Dardos Curativos"] = {
382351,
415446,
},
["Botão J.A.G.A.N.H.E.I. Tipo 10"] = {
382353,
384068,
},
["Caixote com Tique-taque Suspeito"] = {
382354,
},
["Lata de Combustão de Criaturas Taca-fácil"] = {
382355,
386839,
386841,
386843,
},
["Deslocador Gravitacional Taca-fácil"] = {
382356,
386582,
386585,
386588,
},
["Carga de Desconstrução Primeva Taca-fácil"] = {
382357,
386521,
},
["Caixote com Silêncio Suspeito"] = {
382358,
},
["Gambiarra: Supercolidotron"] = {
382359,
},
["Equipamento Muito Afiado"] = {
382361,
},
["Equipamento de Tique Rápido"] = {
382362,
},
["Equipamento Meticulosamente Ajustado"] = {
382363,
},
["Roda Dentada Para Todos os Tamanhos"] = {
382364,
},
["Foguetes Completamente Seguros"] = {
382365,
386243,
386245,
386246,
},
["Pilha de Agulhas Infinita"] = {
382366,
386252,
386254,
386255,
},
["Gerador de Buraco de Serpe: Ilhas do Dragão"] = {
382367,
},
["Emissor Precipitador Centralizado"] = {
382368,
},
["Emulador Ambiental"] = {
382369,
},
["Óculos Risonhos"] = {
382370,
384585,
},
["Óptica de Qualidade Garantida"] = {
382383,
},
["Amplificadores de Marco"] = {
382384,
},
["Mira Certeira Letal"] = {
382385,
},
["Supralupas Estabilizadas da Sentinela"] = {
382386,
},
["P.E.W. x2"] = {
382387,
},
["Lentes Oculares Leves"] = {
382388,
},
["Projetores de Visão Periférica"] = {
382389,
},
["Visores da Selva Oscilante"] = {
382390,
},
["Binóculos Prontos para o Combate"] = {
382391,
},
["Capacete do Explorador de Dracônio"] = {
382392,
},
["Algibeira de Minério Crostapétrea Sem Fundo"] = {
382393,
},
["Amigo do Pescador de Dracônio"] = {
382394,
},
["Ferrolhos de Dracônio do Lapidário"] = {
382395,
},
["Tesoura de Tecido de Dracônio Elastomérica"] = {
382396,
},
["Rebimboca Encapsulada de Dracônio"] = {
382397,
},
["Amplificador de Ondas Cerebrais de Dracônio"] = {
382398,
},
["Rebimboca Encapsulada de Khaz'gorita"] = {
382399,
},
["Amplificador de Ondas Cerebrais de Khaz'gorita"] = {
382400,
},
["Gambiarra: Deslocador de Avião"] = {
382401,
},
["Caleidoscópio Giroscópico"] = {
382402,
},
["Revoada Fulgurante Azul"] = {
382403,
383728,
},
["Revoada Fulgurante Vermelha"] = {
382404,
383730,
},
["Arma de Pé Dracônica"] = {
382405,
},
["Silenciador Neural V3"] = {
382407,
384129,
},
["Recalibrador Atômico"] = {
382408,
384911,
},
["Calafrio Desperto"] = {
382414,
},
["Dança Revigorante"] = {
382415,
384615,
},
["Vigia"] = {
382416,
},
["Grande Banquete dos Kalu'ak"] = {
382427,
},
["Pote de Visgo Excedente"] = {
382452,
},
["Inferno Fumegante"] = {
382455,
},
["[DNT] Kill Credit Artisan's Flyer 1"] = {
382724,
},
["[DNT] Kill Credit Artisan's Flyer 2"] = {
382725,
},
["[DNT] Kill Credit Artisan's Flyer 3"] = {
382726,
},
["Neve no Cone"] = {
382729,
},
["Energia do Fruto do Dragão"] = {
392721,
},
["Ninhada de Tremeteia"] = {
382811,
},
["Caixa de Baralho de Escama de Bronze"] = {
382913,
},
["Baralho de Negraluna: Inferno"] = {
382957,
},
["Dragonflight Darkmoon Deck Shuffler (DNT)"] = {
382958,
},
["Marisco Espinhado Maçante"] = {
383026,
},
["Pacote Impulsionador de Negraluna"] = {
383058,
},
["Preparar Farnel de Iguarias Dracônicas Crescente"] = {
383063,
},
["Soneca com Patinho"] = {
383065,
},
["Conceder Habilidades da Linha"] = {
383077,
},
["Panela de Cozinha Maruuk"] = {
383081,
},
["Isca de Mariposa do Mar Aileron"] = {
383093,
},
["Isca de Pexilha Dourada"] = {
383095,
},
["Amplificador Arcânico Lazúli"] = {
383166,
},
["Ferradura da Sorte"] = {
383169,
},
["Concha Particular"] = {
383188,
},
["\"Refeição\""] = {
383213,
},
["Bote Morsano"] = {
383268,
},
["Caixa de Baralho de Negraluna: Inferno"] = {
383325,
},
["Caixa de Baralho de Escama de Brasa"] = {
383333,
},
["Caixa de Baralho de Escama Lazúli"] = {
383336,
},
["Caixa de Baralho de Escama de Jato"] = {
383337,
},
["Caixa de Baralho de Escama de Sábio"] = {
383339,
},
["Encolhe-encolhe de Pantanol"] = {
383416,
},
["Arachnophobia Accessibility Test (DNT)"] = {
383463,
},
["Trufa Selvagem"] = {
392749,
},
["Pacote de Cartas: Ilhas do Dragão"] = {
383512,
},
["Tratado Dracônico sobre Herborismo"] = {
383515,
},
["Tratado Dracônico sobre Mineração"] = {
383516,
},
["Tratado Dracônico sobre Ferraria"] = {
383517,
},
["Tratado Dracônico sobre Couraria"] = {
383519,
},
["Tratado Dracônico sobre Alfaiataria"] = {
383520,
},
["Tratado Dracônico sobre Alquimia"] = {
383522,
},
["Tratado Dracônico sobre Encantamento"] = {
383523,
},
["Tratado Dracônico sobre Joalheria"] = {
383524,
},
["Runa Gorjeante"] = {
383525,
385330,
396147,
396148,
},
["Runa Zumbidora"] = {
383527,
385325,
385326,
385327,
},
["Runa Uivante"] = {
383529,
385575,
385576,
385577,
},
["Casca Retorcida Rúnica"] = {
383530,
},
["Runa Gelada"] = {
383531,
},
["Signo da Escama Lazúli"] = {
383533,
},
["Signo da Escama de Sábio"] = {
383534,
},
["Signo da Escama de Brasa"] = {
383535,
},
["Signo da Escama Bronze"] = {
383536,
},
["Signo da Escama Azeviche"] = {
383538,
},
["Compêndio do Explorador de Núcleos"] = {
383539,
},
["Códice Crepitante das Ilhas"] = {
383540,
},
["Pilar Iluminador das Ilhas"] = {
383541,
},
["Pilar Cinético das Ilhas"] = {
383542,
},
["Báculo de Casca Retorcida do Feitor"] = {
383543,
},
["Báculo de Casca Retorcida do Pioneiro"] = {
383544,
},
["Báculo do Explorador Ruído"] = {
383545,
386572,
},
["Runa Vantus: Câmara dos Encarnados"] = {
383546,
384154,
384248,
384306,
},
["Pena Laçada do Escriba"] = {
383547,
},
["Pena Resplandecente do Escriba"] = {
383548,
},
["Bastão de Mistura Resistente do Alquimista"] = {
383549,
},
["Bastão de Mistura Brilhante do Alquimista"] = {
383550,
},
["Rolo de Macarrão Liso do Chef"] = {
383551,
},
["Rolo de Macarrão Esplêndido do Chef"] = {
383552,
},
["Missiva Dracônica da Aurora"] = {
383554,
},
["Missiva Dracônica da Febre Ardente"] = {
383555,
},
["Missiva Dracônica do Clarão de Fogo"] = {
383556,
},
["Missiva Dracônica do Harmonioso"] = {
383560,
},
["Missiva Dracônica do Inigualável"] = {
383561,
},
["Missiva Dracônica do Gumepresto"] = {
383562,
},
["Sorte Fulgurante"] = {
383563,
},
["Pergaminho de Ilusão: Míssil de Magma"] = {
383565,
},
["Pergaminho de Ilusão: Torrente Aquática"] = {
383567,
},
["Pergaminho de Ilusão: Brisa Rodopiante"] = {
383569,
},
["Pergaminho de Ilusão: Estouro Arcano"] = {
383570,
},
["Pergaminho de Ilusão: Vento Congelante"] = {
383571,
},
["Pergaminho de Ilusão: Escudo de Feitiços"] = {
383572,
},
["Pergaminho de Ilusão: Orbe Sombrio"] = {
383573,
},
["Dracarisco do Penhasco: Cabeça Cônica"] = {
383574,
},
["Dracarisco do Penhasco: Cabelo Ruivo"] = {
383575,
},
["Dracarisco do Penhasco: Chifres Frontais Triplos"] = {
383576,
},
["Draco do Planalto: Cabelo Preto"] = {
383577,
},
["Draco do Planalto: Cabeça Espinhada"] = {
383578,
},
["Draco do Planalto: Pescoço Espinhado"] = {
383579,
},
["Protodraco Renovado: Padrão de Predador"] = {
383580,
},
["Protodraco Renovado: Chifres Bovinos"] = {
383581,
},
["Protodraco Renovado: Crista Espinhada"] = {
383582,
},
["Velocidraco Pairavento: Pele Preta"] = {
383583,
},
["Velocidraco Pairavento: Cabeça Espinhada"] = {
383584,
},
["Velocidraco Pairavento: Padrão de Ventania"] = {
383585,
},
["Protodraco Renovado: Armadura Prata e Azul"] = {
383586,
},
["Protodraco Renovado: Armadura Aço e Amarelo"] = {
383587,
},
["Contrato: Morsanos de Iskaara"] = {
383588,
},
["Contrato: Acordo de Valdrakken"] = {
383590,
},
["Contrato: Centauros Maruuk"] = {
383591,
},
["Contrato: Consórcio do Artífice"] = {
383592,
384317,
384320,
384321,
},
["Contrato: Expedição Escama de Dragão"] = {
383593,
384468,
384469,
384470,
},
["ARRANCAR ESPINHA"] = {
383611,
},
["Cavalete do Artista"] = {
384131,
},
["Garrafa de Ventos Espiralantes"] = {
383751,
},
["Tratado Dracônico sobre Escrivania"] = {
383759,
},
["Chama da Vida Liberta"] = {
383761,
},
["Caixa de Baralho de Negraluna: Geada"] = {
383767,
},
["Caixa de Baralho de Negraluna: Dança"] = {
383770,
},
["Caixa de Baralho de Negraluna: Vigia"] = {
383772,
},
["Enigma de Algeth'ar"] = {
383781,
},
["Tinta Fulgurante"] = {
383786,
},
["Tinta Florescente"] = {
383787,
},
["Tinta Serena"] = {
383788,
},
["Planador de Escama de Vento"] = {
383789,
},
["Tinta Cósmica"] = {
383790,
},
["Tinta Lustrada"] = {
383791,
},
["Apito de Treinador Esmeralda"] = {
383798,
398396,
},
["Casca de Dragonete Rubi"] = {
383812,
389843,
},
["Prisma da Paisagem Onírica"] = {
383815,
},
["Bússola do Atacamato"] = {
383817,
},
["Tratado Dracônico sobre Engenharia"] = {
383844,
},
["Penabrava Furiosa"] = {
383920,
},
["Vínculo de Fogo e Chamas"] = {
383926,
},
["Tocha de Ferro do Viajante"] = {
383929,
},
["Globo de Gelo Serrilhado"] = {
383931,
388931,
433824,
},
["Coração Pulsante de Água"] = {
383934,
432692,
},
["Poder Esfacelado"] = {
383941,
},
["Equipamento de Jogos Dragônicos"] = {
383950,
386692,
},
["Conversa Privada"] = {
411154,
},
["Pimentas Zandali Cruas"] = {
384009,
},
["Supercolidotron"] = {
384044,
454749,
},
["Deslocador de Avião"] = {
384081,
454748,
},
["Torretalarme"] = {
384098,
454747,
},
["Os Paquímetros do Cartógrafo"] = {
384112,
},
["Talho da Tempestade"] = {
384113,
},
["Sopro da Chapada"] = {
384163,
},
["Ponta de Flecha da Caçadora Shikaari"] = {
384191,
},
["Pesar Esmeraldino"] = {
384270,
},
["Revoada Fulgurante Negra"] = {
384310,
384313,
},
["Revoada Fulgurante Bronze"] = {
384311,
384314,
},
["Fusíveis de Segurança de Gambiarra"] = {
384338,
},
["Contrato: Morsano"] = {
384459,
384460,
384461,
},
["Contrato: Valdrakken"] = {
384462,
384463,
384464,
},
["Contrato: Centauros"] = {
384465,
384466,
384467,
},
["Invólucro de Capacitor Elastomérico"] = {
384489,
384491,
},
["Bênção do Vigia"] = {
384532,
},
["Trompete de Taivan"] = {
384539,
},
["Lufadas Mortais"] = {
384580,
},
["Sangue da Guardakhan"] = {
384594,
},
["Estátua Dragônica Ornada"] = {
384614,
},
["Consumir Vagens"] = {
384636,
},
["Brasas Calcinantes de Kyrakka"] = {
384649,
},
["Escama Perpétua de Granyth"] = {
384661,
433000,
434064,
},
["Escudo de Feitiços Ilusório"] = {
384710,
},
["Pergaminho de Feitiço Ilusório: Míssil de Magma"] = {
384711,
},
["Jogar Erva-dos-gatos"] = {
384825,
},
["Algibeira de Relicário Sem Fundo"] = {
384849,
},
["Tirando a Poeira"] = {
384855,
},
["Pergaminho de Ilusão: Feitiço de Amor"] = {
384869,
},
["Travesseiro Roxo Macio"] = {
384870,
},
["Almofada Fina do Relicário"] = {
384871,
},
["Almofada Pequena Triangular"] = {
384872,
},
["Saguiri Cinzento"] = {
384874,
},
["Estandarte da Liga dos Exploradores"] = {
384875,
},
["Estandarte do Relicário"] = {
384876,
},
["Indumentária: Armadura de Tecido do Expedicionário Renomado"] = {
384877,
},
["Indumentária: Armadura de Couro do Expedicionário Renomado"] = {
384878,
},
["Indumentária: Armadura de Malha do Expedicionário Renomado"] = {
384879,
},
["Indumentária: Armadura de Placa do Expedicionário Renomado"] = {
384880,
},
["Promissória"] = {
384890,
},
["Cabo de Chupeta Realista Convincente"] = {
384895,
384902,
384903,
},
["Fortuna Florescente"] = {
384948,
},
["Sorte Serena"] = {
384949,
},
["Vorquim Guardião"] = {
384963,
},
["Aulas de Reforço"] = {
385071,
},
["Evocar Emulador Ambiental"] = {
385085,
},
["Soneca"] = {
471904,
},
["Vorquim Encouraçado Majestoso"] = {
385115,
},
["Andarilho do Meridiano Vorquim Encouraçado"] = {
385131,
},
["Vorquim Encouraçado Veloz"] = {
385134,
},
["Ohuna Observadora Concedida"] = {
385260,
},
["Ohuna Quiroscuro"] = {
385262,
},
["Zenetinho"] = {
385266,
},
["Trenó Mágico"] = {
385297,
},
["Espaço para Sobremesa"] = {
385336,
},
["Corretores Vitais de Arco Voltaico"] = {
385404,
},
["Frenesi Avassalador"] = {
385420,
},
["Criar Mapa: Chapada Ohn'ahrana"] = {
385500,
},
["Sopro de Neltharion"] = {
385520,
},
["Pergaminho de Feitiço Ilusório: Vento Congelante"] = {
385584,
},
["Pergaminho de Feitiço Ilusório: Estouro Arcano"] = {
385585,
},
["Sinalizador de Fogo"] = {
385602,
},
["Pergaminho de Feitiço Ilusório: Brisa Rodopiante"] = {
385615,
},
["Criar Mapa: Thaldraszus"] = {
385708,
386308,
386311,
},
["Garracéu Temperamental"] = {
385738,
},
["Criar Mapa: Costa Desperta"] = {
385763,
386262,
386268,
391957,
},
["Aplicar Caleidoscópio Giroscópico"] = {
385766,
385768,
385770,
},
["Aplicar Pinhão de Propulsão de Projétil"] = {
385772,
385773,
},
["Evocar Emissor Precipitador Centralizado"] = {
385792,
},
["Arco de Caça"] = {
385804,
},
["Evocar S.A.L.V.A.D.O.R."] = {
385809,
385968,
385969,
},
["Pergaminho de Feitiço Ilusório: Feitiço de Amor"] = {
385822,
},
["Pergaminho de Feitiço Ilusório: Orbe Sombrio"] = {
385823,
},
["Garra Transgressora do Tempo"] = {
385884,
},
["Coração Fraturado de Umbracrânio"] = {
385902,
432699,
},
["Escolta do Pato da Sorte"] = {
385941,
},
["Olho-do-dragão Revelador"] = {
385996,
},
["Ressonância Inexorável"] = {
386000,
},
["Ressonador Inexorável"] = {
432995,
},
["Ídolo dos Cascos Atropelantes"] = {
386175,
},
["Moer em Incenso"] = {
386212,
},
["Aparas de Peixe Salgado"] = {
386267,
},
["Criar Mapa: Vasta Lazúli"] = {
386300,
386303,
386307,
},
["Bênção de Merithra"] = {
394704,
},
["Gerar Buraco de Serpe"] = {
386379,
},
["Peixe Apimentado"] = {
386413,
},
["Algas Variadas"] = {
386414,
},
["Naco de Banha"] = {
386415,
},
["Chá Famoso de Napa"] = {
386416,
},
["Leite de Orca Pelando"] = {
386417,
},
["Anchooovas"] = {
386418,
},
["Osso de Leviatã Minúsculo"] = {
386419,
},
["Protosserpe Ninhálgida"] = {
386452,
},
["Baralho do Destino"] = {
386497,
},
["Maestro Pato Mecânico"] = {
386508,
},
["Orquestrião do Maestro Pato"] = {
386522,
},
["Fractalizador de Matéria Fatídico"] = {
386528,
},
["Traco"] = {
386575,
},
["Amuleto de Penas de Cinza"] = {
386599,
},
["Geada do Despertar"] = {
386624,
},
["Pergaminho de Feitiço Ilusório: Aquatorrente"] = {
386638,
},
["Faz-tudo: Amplificador de Polaridade"] = {
386667,
},
["Granada de Graxa Taca-fácil"] = {
386670,
387903,
392614,
392615,
},
["Pontas de Aço Penitente"] = {
388400,
},
["Visalma Fraturada"] = {
388403,
},
["Empunhadura da Rainha Condenada"] = {
388408,
},
["Assinatura de Quebramundo"] = {
386848,
},
["Sugamana"] = {
386886,
},
["Mangangá Dorsálgido"] = {
386888,
},
["Grungo"] = {
386889,
},
["Peixe-clava"] = {
386890,
},
["Blênio Lakkamuk"] = {
386891,
},
["Esvaziar Caixa"] = {
386906,
},
["Pedrico"] = {
386985,
},
["Saco de Ventos Furiosos"] = {
387068,
},
["Atum Barbatana-da-geada Podre"] = {
387136,
},
["Cronotrama Trançada"] = {
393818,
},
["Armadurado do Granizo"] = {
387231,
},
["Catador de Tecido Dracônico das Ilhas do Dragão"] = {
387313,
},
["A.S.S.E.N.T.O."] = {
387447,
},
["Isca Tempestuosa Versátil"] = {
387459,
},
["Manto das Muitas Faces"] = {
387661,
},
["Insígnia do Caçador da Tempestade"] = {
387671,
},
["Entusiasta da Corrida de Bronze"] = {
387685,
},
["Feitiço da Obscuridade de Stéria"] = {
387686,
},
["Confluência Elemental Instável"] = {
387690,
388242,
},
["Ping sheep and summon dog - player uses whistle [DNT]"] = {
387745,
},
["Destroy Item if Item Cast [DND]"] = {
387829,
},
["Vestimenta de Lazulinho"] = {
393768,
},
["Indumentária: Vestimentas de Valdrakken Carmesins"] = {
388075,
},
["Indumentária: Vestimentas de Valdrakken Lazúli"] = {
388076,
},
["Indumentária: Vestimentas de Valdrakken Pretas"] = {
388077,
},
["Indumentária: Vestimentas de Valdrakken Verdes"] = {
388079,
},
["Indumentária: Vestimentas de Valdrakken Bronze"] = {
388080,
},
["Mordiscador Mágico"] = {
388085,
},
["Protodragonete Carmesim"] = {
388086,
},
["Estandarte dos Dragões Vermelhos"] = {
388088,
},
["Estandarte dos Dragões Negros"] = {
388089,
},
["Estandarte dos Dragões Azuis"] = {
388090,
},
["Estandarte dos Dragões Bronze"] = {
388091,
},
["Estandarte dos Dragões Verdes"] = {
388092,
},
["[DNT] Start Conversation Page 1"] = {
388124,
},
["[DNT] Start Conversation Page 2"] = {
388130,
},
["[DNT] Start Conversation Page 3"] = {
388136,
},
["[DNT] Start Conversation Page 4"] = {
388138,
},
["[DNT] Start Conversation Page 5"] = {
388139,
},
["[DNT] Start Conversation Page 6"] = {
388140,
},
["[DNT] Start Conversation Page 7"] = {
388141,
},
["Arbusto da Ocultação"] = {
388214,
},
["Boneco de Treinamento Morsano"] = {
388229,
},
["Indumentária: Armadura de Couro de Comerciante Morsano"] = {
388257,
},
["Panela de Sopa de Viagem Morsana"] = {
388258,
},
["Loucura do Pescador"] = {
388259,
},
["Cabeça de Peixe de Borracha"] = {
388261,
},
["Pufe Coberto de Azul"] = {
388262,
},
["Ferramentas de Topografia de Segunda Mão"] = {
388267,
},
["Carochalto Preto"] = {
388268,
},
["Bússola do Trilheiro"] = {
388275,
},
["Pá da Expedição Robusta"] = {
388279,
},
["Caixa de Madeira"] = {
388319,
},
["Tocha Lança-chamas"] = {
388465,
},
["Farpa Purulenta do Boca-de-árvore"] = {
395175,
},
["Tomo de Poder Instável"] = {
388559,
391290,
432777,
},
["Arremessar \"Gostosura\" Enigmática"] = {
388590,
},
["Misturando \"Gostosura\" Enigmática"] = {
388591,
},
["Poção de Vida"] = {
388620,
},
["Atum Barbatana-da-geada Gelado"] = {
388640,
},
["Mrgrglhjorn Superior"] = {
396963,
},
["Pedra Canora em Miniatura"] = {
388881,
396588,
},
["Kill Credit: Water Vial [DNT]"] = {
388892,
},
["Cleanup: Coneflower [DNT]"] = {
388907,
},
["Cleanup: Shallowlily [DNT]"] = {
388908,
},
["Tempestadinha"] = {
388913,
},
["Édito do Ataque Crítico"] = {
388930,
},
["Chifre de Nado em Lava Eterno"] = {
388966,
},
["Kill Credit: Stone With Hole [DND]"] = {
389026,
},
["Kill Credit: Strong Sea Kelp [DND]"] = {
389027,
},
["Sorte de Iniciante"] = {
389051,
},
["Coleção de Eus"] = {
389072,
},
["Granada Goblínica Generosa"] = {
389074,
},
["Zumbificado"] = {
389075,
},
["Odor Insuportável"] = {
389090,
},
["Talismã de Vento Cortante"] = {
389116,
},
["Édito da Aceleração"] = {
389135,
449297,
},
["Édito de Maestria"] = {
389136,
},
["Prisão Primevista"] = {
389140,
},
["Eco da Caverna"] = {
389143,
},
["Tormento Fulgurante"] = {
389144,
},
["Édito da Versatilidade"] = {
389151,
},
["Criar Equipamento de Batalha de Nokhid"] = {
389162,
},
["Marcial Nokhid"] = {
389168,
},
["Capucho do Soprafogo"] = {
389171,
},
["Essência Fulgurante"] = {
389175,
},
["Cristais de Gorloc"] = {
389199,
},
["Corante de Sino Branco"] = {
389200,
},
["Chaves de Mecanotoca"] = {
389290,
},
["Devoção de Ataque Crítico"] = {
389292,
},
["Devoção da Aceleração"] = {
389293,
},
["Devoção da Maestria"] = {
389294,
},
["Devoção da Versatilidade"] = {
389295,
},
["Édito de Evasão"] = {
389297,
389397,
},
["Édito de Sanguessuga"] = {
389298,
389398,
},
["Édito de Velocidade"] = {
389300,
},
["Devoção Evasiva"] = {
389301,
},
["Lembrança de Nultheria"] = {
389302,
},
["Devoção de Sanguessuga"] = {
389303,
},
["Devoção de Velocidade"] = {
389304,
},
["Eco do Inferno"] = {
389363,
},
["Eco das Profundezas"] = {
389378,
},
["Eco das Alturas"] = {
389384,
},
["Édito da Velocidade"] = {
389400,
},
["Pé-quente"] = {
389402,
},
["Evasão Graciosa"] = {
389403,
},
["Sorver Regenerativo"] = {
389404,
},
["Velocidade Estanciada"] = {
389405,
},
["Atributos Despertos"] = {
389410,
},
["Agilidade Acelerada"] = {
389416,
},
["Reserva do Intelecto"] = {
389417,
},
["Mascote Ohuna"] = {
389429,
},
["Criar Centelha de Engenhosidade"] = {
391331,
},
["Harmonização do Núcleo de Força"] = {
389437,
},
["Brisa do Corredor das Planícies"] = {
389479,
},
["Certeza do Cavalgante"] = {
389480,
},
["Greda do Vigilante"] = {
389484,
},
["Centelha dos Primevos"] = {
389498,
},
["Insígnia da Expedição Escama de Dragão"] = {
389500,
389664,
395658,
396830,
},
["Insígnia dos Morsanos de Iskaara"] = {
389502,
389667,
395659,
396832,
},
["Mascote Bakar"] = {
389503,
},
["Insígnia dos Centauros Maruuk"] = {
389504,
389668,
395660,
396835,
},
["Insígnia do Acordo de Valdrakken"] = {
389506,
389669,
395661,
396834,
},
["Destreza Dracônica"] = {
389508,
},
["Finesse Dracônico"] = {
389513,
},
["Engenhosidade Dracônica"] = {
389519,
},
["Percepção Dracônica"] = {
389525,
},
["Desenvoltura Dracônica"] = {
389530,
},
["Édito Ardente"] = {
389537,
},
["Édito Terrano"] = {
389540,
},
["Édito Sapiente"] = {
389542,
},
["Édito Gélido"] = {
389543,
},
["Édito Bafejante"] = {
389546,
},
["Devoção Ardente"] = {
389547,
},
["Devoção Terrana"] = {
389549,
},
["Devoção Sapiente"] = {
389550,
},
["Devoção Gélida"] = {
389551,
},
["Devoção Bafejante"] = {
389558,
},
["[DNT] Allow Shikaar Enabler"] = {
389712,
},
["[DNT] Flag Quest"] = {
389746,
389747,
389749,
389750,
389751,
389752,
389753,
389754,
389755,
},
["Ilusão: Maestria Primeva"] = {
389768,
390839,
},
["Desencantar Jogador"] = {
389769,
},
["Adorno Ilusório: Fogo"] = {
390951,
},
["Evento Privado"] = {
389793,
},
["Amálgama Sapiente"] = {
389801,
},
["+4 Ferraria"] = {
390067,
},
["Cetro do Espetáculo: Fogo"] = {
390124,
},
["Cetro do Espetáculo: Gelo"] = {
390235,
},
["Treinamento de Águia"] = {
390240,
},
["Descansando com sua Águia"] = {
390282,
},
["Mascote Jovial"] = {
390363,
},
["Artefato Titânico Recuperado"] = {
390420,
},
["Pelagem Muito Confortável"] = {
390444,
},
["Pilha Confortável de Pelagens"] = {
390453,
},
["Portador da Torrente"] = {
390458,
},
["Néctar de Panthis"] = {
390466,
},
["Cabeça de Chapelão Oleoso"] = {
390467,
},
["Sementes do Inferno"] = {
390468,
},
["Mina Goblínica"] = {
390580,
},
["Pedra Ritual do Monarca"] = {
390643,
390764,
},
["Caule Carnudo"] = {
390703,
},
["Semente de Hidrovida"] = {
390704,
},
["Missiva Dracônica da Engenhosidade"] = {
390847,
},
["Missiva Dracônica da Desenvoltura"] = {
390848,
},
["Missiva Dracônica da Multicriação"] = {
390849,
},
["Missiva Dracônica da Velocidade de Criação"] = {
390850,
},
["Missiva Dracônica da Finesse"] = {
390851,
},
["Missiva Dracônica da Percepção"] = {
390852,
},
["Missiva Dracônica da Destreza"] = {
390853,
},
["Abertura da Algibeira"] = {
390875,
},
["Arremessar Buquê"] = {
390907,
427700,
},
["Invocação Primeva"] = {
390975,
391075,
391076,
391122,
},
["Arcana Meio Estabilizada"] = {
391023,
},
["Pedra de Regresso do Sábio dos Ventos Ohn'ir"] = {
391042,
},
["Morsapalooza Feliz"] = {
391048,
},
["Ninho de Ovos Obsidianos"] = {
391148,
},
["Garras da Violação Temporal"] = {
391293,
},
["Definir Nível da Pedra-chave: 36"] = {
391388,
},
["Definir Nível da Pedra-chave: 37"] = {
391390,
},
["Definir Nível da Pedra-chave: 38"] = {
391391,
},
["Definir Nível da Pedra-chave: 39"] = {
391392,
},
["Definir Nível da Pedra-chave: 40"] = {
391393,
},
["Loreweaver's Shield TBD"] = {
391420,
},
["Bocarra Escancarada de Algeti"] = {
391525,
},
["Costeletas no Carvão"] = {
391589,
},
["Porter Calcinada"] = {
391590,
},
["Chá de Folha-prata com Limão"] = {
391594,
},
["Chá de Cinzanilha com Canela"] = {
391596,
},
["Torta de Amoras de Aruunem"] = {
391603,
},
["Criar Infusão Primeva Concentrada"] = {
391609,
},
["Acúmulo Estático"] = {
391612,
},
["Espeto de Flor das Torres de Pedra"] = {
391615,
},
["Salada dos Sonhos Druídica"] = {
391618,
},
["Soco da Fruta-do-dragão"] = {
391619,
},
["Lagosta Escaldada Azsuniana"] = {
391620,
},
["Nuvem de Veneno Ancestral"] = {
391621,
},
["Vinho Arcano Vintage Raro"] = {
391624,
},
["Bagre Caramelizado do Capitão"] = {
391626,
},
["Coquetel de Camarão Mantídeo"] = {
391628,
},
["Leite de Cabra de Venrik"] = {
391635,
},
["Essência do Vulto de Solethus"] = {
391637,
},
["Lámen de Névoa Marinha Grelhado"] = {
391641,
},
["Rolinhos do Imperador Fritos"] = {
391643,
},
["Pimentas Recheadas com Queijo Roquefort"] = {
391645,
},
["Bolo de Romã Picante"] = {
391653,
},
["Deleite de Panacota de Fruta-corvo"] = {
391657,
},
["Espresso Escolhido por Moira"] = {
391664,
},
["A bússola encantada"] = {
391679,
},
["Criar Infusão Primeva"] = {
391682,
},
["Bandeja de Queijos Finos Taladorianos"] = {
391693,
},
["Pétalas de Riterém"] = {
391747,
},
["Farpas de Cardo Garrado"] = {
391748,
},
["Dádiva do Bosque"] = {
391749,
},
["Folhas de Terata"] = {
391750,
},
["Bulbos de Sino do Rio"] = {
391751,
},
["Pétalas de Presadente"] = {
391752,
},
["Frutinhas de Inverno"] = {
391753,
},
["Pragumelo"] = {
391754,
},
["Orbe Meridiano"] = {
391756,
},
["Fibras de Lactina"] = {
391758,
},
["Frutas de Cipestre"] = {
391759,
},
["Extrato de Títia"] = {
391763,
},
["Extrato de Títia Magenta"] = {
391764,
},
["Fibras de Flor de Trepadeira"] = {
391766,
},
["Semente de Gratona"] = {
391767,
},
["Raiz de Thaldraszus"] = {
391768,
},
["Armário dos Mantos Infinitos"] = {
391776,
},
["Cetro do Espetáculo: Ar"] = {
393356,
},
["Cetro do Espetáculo: Terra"] = {
393370,
},
["Cetro do Espetáculo: Ordem"] = {
393375,
},
["Adorno Ilusório: Gelo"] = {
391809,
},
["Adorno Ilusório: Ar"] = {
391810,
},
["Adorno Ilusório: Terra"] = {
391811,
},
["Adorno Ilusório: Ordem"] = {
391812,
},
["Ilusão: Ar Primevo"] = {
391813,
392448,
},
["Ilusão: Terra Primeva"] = {
391814,
392469,
},
["Ilusão: Fogo Primevo"] = {
391815,
392473,
},
["Ilusão: Gelo Primevo"] = {
391816,
392475,
},
["Velocidraco Pairavento: Armadura Prata e Azul"] = {
391832,
},
["Draco do Planalto: Armadura Prata e Azul"] = {
391834,
},
["Dracarisco do Penhasco: Armadura Prata e Azul"] = {
391836,
},
["Draco do Planalto: Armadura Aço e Amarelo"] = {
391845,
},
["Dracarisco do Penhasco: Armadura Aço e Amarelo"] = {
391846,
},
["Velocidraco Pairavento: Armadura Aço e Laranja"] = {
391848,
},
["Flor de Fada Magicamente Mágica"] = {
391949,
},
["Jogar Armadilha de Água"] = {
392244,
},
["Pingente Prestigioso de Proteção de Chispipo"] = {
391968,
},
["Chifre Amassado de Grufoso"] = {
392008,
},
["Célula Arcana Instável"] = {
392090,
},
["Flanco Muito Apimentado"] = {
392123,
},
["Talismã de Sargha"] = {
392210,
},
["Pluma dos Esquecidos"] = {
392208,
},
["[DNT] Duckling"] = {
392219,
},
["Troféu do Caçador Experiente"] = {
392237,
},
["À Procura de Peixões"] = {
392270,
},
["Puxando Trenó"] = {
392311,
},
["Soco Cataclísmico"] = {
392359,
},
["Beber Ohn Lite"] = {
392343,
},
["Máscara de Lama Viva"] = {
392351,
},
["Lady Plumadiva"] = {
392380,
},
["Cápsula de Mana Selada pelo Vento"] = {
392409,
},
["Controle do Barquinho Pop Pop com Rodinhas"] = {
392427,
},
["Indumentária: Malha de Ginete de Dragão Glorioso"] = {
392450,
},
["Indumentária: Paramentos do Senhor das Runas Corrompido"] = {
392499,
},
["Indumentária: Loriga do Protetor de Val'Sharah"] = {
392500,
},
["Indumentária: Couros do Espreitador Silvestre"] = {
392502,
},
["Indumentária: Malha de Anéis do Chamaré"] = {
392522,
},
["Indumentária: Indumentária Atada ao Caos"] = {
392526,
},
["Indumentária: Equipamento de Batalha Atado ao Caos"] = {
392551,
},
["Indumentária: Induto do Vigia Solene"] = {
392601,
},
["Compêndio do Amor"] = {
392603,
},
["Néctar do Brilho Eterno"] = {
392647,
},
["Troféu de Máscara do Djaradin"] = {
392690,
},
["Semente de Almas Renovadas"] = {
392700,
},
["Indumentária: Armadura de Malha de Equipamento de Batalha Dracthyr Obsidiano"] = {
392707,
},
["Indumentária: Armadura de Tecido da Vestimenta de Sabellian"] = {
392747,
},
["Estilhaço Elemental: Ar"] = {
392761,
},
["Estilhaço Elemental: Terra"] = {
392812,
},
["Estilhaço Elemental: Fogo"] = {
392819,
},
["Estilhaço Elemental: Gelo"] = {
392820,
},
["Estilhaço Elemental: Ordem"] = {
392821,
},
["Gangue do Supercascokhan"] = {
392825,
},
["Indumentária: Correntes Atadas ao Caos"] = {
392850,
},
["Indumentária: Plastrão Atado ao Caos"] = {
392868,
},
["Tratado Dracônico sobre Esfolamento"] = {
392944,
},
["[DNT] Spawn Enkine"] = {
392974,
},
["Isca Apimentada"] = {
392978,
},
["Provisões com Estabilização Arcana"] = {
392998,
},
["Indumentária: Couros do Batedor Kvaldir"] = {
393028,
},
["Indumentária: Plastrão do Berserker Helarjar"] = {
393032,
},
["Aprimoramento de Equipamento JxJ"] = {
393073,
},
["Protodragonete Obsidiano"] = {
393330,
},
["Aprimoramento Dracônico"] = {
393438,
},
["Devaneio Esmeralda"] = {
393455,
},
["Definir Mapa da Pedra-chave: Pico da Rocha Negra Superior"] = {
393481,
},
["Definir Mapa da Pedra-chave: A Floretérnia"] = {
393482,
},
["Definir Mapa da Pedra-chave: Sepulcrário da Lua Negra"] = {
393483,
},
["Definir Mapa da Pedra-chave: Auchindoun"] = {
393484,
},
["Definir Mapa da Pedra-chave: Minas de Escória do Malho Sangrento"] = {
393485,
},
["Definir Mapa da Pedra-chave: Beira-céu"] = {
393486,
},
["Definir Mapa da Pedra-chave: Templo da Serpente de Jade"] = {
393487,
},
["Definir Mapa da Pedra-chave: Cervejaria Malte do Trovão"] = {
393488,
},
["Definir Mapa da Pedra-chave: Portal do Sol Poente"] = {
393489,
},
["Definir Mapa da Pedra-chave: Monastério Shado-pan"] = {
393490,
},
["Definir Mapa da Pedra-chave: Cerco ao Templo Niuzao"] = {
393491,
},
["Definir Mapa da Pedra-chave: Palácio Mogu'shan"] = {
393492,
},
["Definir Mapa da Pedra-chave: Scolomântia"] = {
393493,
},
["Definir Mapa da Pedra-chave: Salões Escarlates"] = {
393494,
},
["Definir Mapa da Pedra-chave: Monastério Escarlate"] = {
393495,
},
["Definir Mapa da Pedra-chave: Academia Algeth'ar"] = {
393496,
},
["Definir Mapa da Pedra-chave: Salões da Infusão"] = {
393497,
},
["Definir Mapa da Pedra-chave: Clareira de Courambaia"] = {
393498,
},
["Definir Mapa da Pedra-chave: A Câmara Lazúli"] = {
393499,
},
["Definir Mapa da Pedra-chave: A Ofensiva Nokhid"] = {
393500,
},
["Definir Mapa da Pedra-chave: Neltharus"] = {
393501,
},
["Definir Mapa da Pedra-chave: Poços da Vida Rubi"] = {
393502,
},
["Definir Mapa da Pedra-chave: Uldaman: Legado de Tyr"] = {
393503,
},
["Despejo Derretido"] = {
409091,
},
["Inspiração Primeva"] = {
393549,
},
["Martelo do Mestre"] = {
393583,
455533,
1224093,
},
["Cavaleiro da Morte, Sangue, Conjunto de Classe, 2 pç"] = {
393621,
},
["Cavaleiro da Morte, Sangue, Conjunto de Classe, 4 pç"] = {
393622,
},
["Cavaleiro da Morte, Gelo, Conjunto de Classe, 2 pç"] = {
393623,
},
["Cavaleiro da Morte, Gelo, Conjunto de Classe, 4 pç"] = {
393624,
},
["Cavaleiro da Morte, Profano, Conjunto de Classe, 2 pç"] = {
393626,
},
["Cavaleiro da Morte, Profano, Conjunto de Classe, 4 pç"] = {
393627,
},
["Caçador de Demônios, Devastação, Conjunto de Classe, 2 pç"] = {
393628,
},
["Caçador de Demônios, Devastação, Conjunto de Classe, 4 pç"] = {
393629,
},
["Caçador de Demônios, Vingança, Conjunto de Classe, 2 pç"] = {
393630,
},
["Caçador de Demônios, Vingança, Conjunto de Classe, 4 pç"] = {
393631,
},
["Druida, Equilíbrio, Conjunto de Classe, 2 pç"] = {
393632,
},
["Druida, Equilíbrio, Conjunto de Classe, 4 pç"] = {
393633,
},
["Druida, Feral, Conjunto de Classe, 2 pç"] = {
393635,
},
["Druida, Feral, Conjunto de Classe, 4 pç"] = {
393636,
},
["Druida, Guardião, Conjunto de Classe, 2 pç"] = {
393637,
},
["Druida, Guardião, Conjunto de Classe, 4 pç"] = {
393638,
},
["Druida, Restauração, Conjunto de Classe, 2 pç"] = {
393639,
},
["Druida, Restauração, Conjunto de Classe, 4 pç"] = {
393641,
},
["Conjurante, Devastação, Conjunto de Classe, 2 pç"] = {
393642,
},
["Conjurante, Devastação, Conjunto de Classe, 4 pç"] = {
393643,
},
["Conjurante, Preservação, Conjunto de Classe, 2 pç"] = {
393644,
},
["Conjurante, Preservação, Conjunto de Classe, 4 pç"] = {
393645,
},
["Caçador, Domínio das Feras, Conjunto de Classe, 2 pç"] = {
393646,
},
["Caçador, Domínio das Feras, Conjunto de Classe, 4 pç"] = {
393647,
},
["Caçador, Precisão, Conjunto de Classe, 2 pç"] = {
393648,
},
["Caçador, Precisão, Conjunto de Classe, 4 pç"] = {
393649,
},
["Caçador, Sobrevivência, Conjunto de Classe, 2 pç"] = {
393650,
},
["Caçador, Sobrevivência, Conjunto de Classe, 4 pç"] = {
393652,
},
["Mago, Arcano, Conjunto de Classe, 2 pç"] = {
393653,
},
["Mago, Arcano, Conjunto de Classe, 4 pç"] = {
393654,
},
["Mago, Fogo, Conjunto de Classe, 2 pç"] = {
393655,
},
["Mago, Fogo, Conjunto de Classe, 4 pç"] = {
393656,
},
["Mago, Gelo, Conjunto de Classe, 2 pç"] = {
393657,
},
["Mago, Gelo, Conjunto de Classe, 4 pç"] = {
393658,
},
["Monge, Mestre Cervejeiro, Conjunto de Classe, 2 pç"] = {
393659,
},
["Monge, Mestre Cervejeiro, Conjunto de Classe, 4 pç"] = {
393660,
},
["Monge, Tecelão da Névoa, Conjunto de Classe, 2 pç"] = {
393661,
},
["Monge, Tecelão da Névoa, Conjunto de Classe, 4 pç"] = {
393663,
},
["Monge, Andarilho do Vento, Conjunto de Classe, 2 pç"] = {
393666,
},
["Monge, Andarilho do Vento, Conjunto de Classe, 4 pç"] = {
393668,
},
["Paladino, Sagrado, Conjunto de Classe, 2 pç"] = {
393670,
},
["Paladino, Sagrado, Conjunto de Classe, 4 pç"] = {
393672,
},
["Paladino, Proteção, Conjunto de Classe, 2 pç"] = {
393673,
393710,
},
["Paladino, Proteção, Conjunto de Classe, 4 pç"] = {
393674,
393711,
},
["Paladino, Retribuição, Conjunto de Classe, 2 pç"] = {
393675,
},
["Paladino, Retribuição, Conjunto de Classe, 4 pç"] = {
393677,
},
["Sacerdote, Disciplina, Conjunto de Classe, 2 pç"] = {
393679,
},
["Sacerdote, Disciplina, Conjunto de Classe, 4 pç"] = {
393681,
},
["Sacerdote, Sagrado, Conjunto de Classe, 2 pç"] = {
393682,
},
["Sacerdote, Sagrado, Conjunto de Classe, 4 pç"] = {
393683,
},
["Sacerdote, Sombra, Conjunto de Classe, 2 pç"] = {
393684,
},
["Sacerdote, Sombra, Conjunto de Classe, 4 pç"] = {
393685,
},
["Xamã, Elemental, Conjunto de Classe, 2 pç"] = {
393688,
},
["Xamã, Elemental, Conjunto de Classe, 4 pç"] = {
393690,
},
["Xamã, Aperfeiçoamento, Conjunto de Classe, 2 pç"] = {
393691,
},
["Xamã, Aperfeiçoamento, Conjunto de Classe, 4 pç"] = {
393693,
},
["Xamã, Restauração, Conjunto de Classe, 2 pç"] = {
393695,
},
["Xamã, Restauração, Conjunto de Classe, 4 pç"] = {
393697,
},
["Bruxo, Suplício, Conjunto de Classe, 2 pç"] = {
393698,
},
["Bruxo, Suplício, Conjunto de Classe, 4 pç"] = {
393699,
},
["Bruxo, Demonologia, Conjunto de Classe, 2 pç"] = {
393701,
},
["Bruxo, Demonologia, Conjunto de Classe, 4 pç"] = {
393702,
},
["Bruxo, Destruição, Conjunto de Classe, 2 pç"] = {
393703,
},
["Bruxo, Destruição, Conjunto de Classe, 4 pç"] = {
393704,
},
["Guerreiro, Armas, Conjunto, 2 pç"] = {
393705,
},
["Guerreiro, Fúria, Conjunto, 2 pç"] = {
393708,
},
["Guerreiro, Fúria, Conjunto, 4 pç"] = {
393709,
},
["Ladino, Assassinato, Conjunto de Classe, 2 pç"] = {
393724,
},
["Ladino, Assassinato, Conjunto de Classe, 4 pç"] = {
393725,
},
["Ladino, Fora da Lei, Conjunto de Classe, 2 pç"] = {
393727,
},
["Ladino, Fora da Lei, Conjunto de Classe, 4 pç"] = {
393728,
},
["Ladino, Subterfúgio, Conjunto de Classe, 2 pç"] = {
393729,
},
["Ladino, Subterfúgio, Conjunto de Classe, 4 pç"] = {
393730,
},
["Estraçalhasa Qalashi"] = {
393839,
},
["Orbe da Escama Obsidiana"] = {
393866,
},
["Elmo Assombrado"] = {
393900,
},
["Areias Fugazes"] = {
393977,
},
["Areias de Mercúrio"] = {
393979,
},
["Areias Claudicantes"] = {
393985,
},
["Areias Bloqueadas Temporariamente"] = {
393989,
},
["Areias Fadigadas"] = {
393994,
},
["Paraquedas de Carne"] = {
394041,
},
["[DNT] Kill Credit - Cirrus Flower"] = {
394064,
},
["Plantar Semente das Ilhas do Dragão"] = {
394170,
},
["Chouriço de Bivigosa"] = {
394174,
},
["Growler Artesanal do Abrigo"] = {
394197,
},
["Plantar Semente Decomposta das Ilhas do Dragão"] = {
394188,
},
["Plantar Semente Propagadora das Ilhas do Dragão"] = {
394208,
},
["Vorquim Carmesim"] = {
394216,
},
["Vorquim Safira"] = {
394218,
},
["Vorquim Bronze"] = {
394219,
},
["Vorquim Obsidiano"] = {
394220,
},
["Plantar Semente Agitada das Ilhas do Dragão"] = {
394273,
},
["Criar Terra Estimulante"] = {
394276,
},
["Criar Fogo Estimulante"] = {
394277,
},
["Criar Ar Estimulante"] = {
394278,
},
["Criar Ordem Estimulante"] = {
394280,
},
["Criar Gelo Estimulante"] = {
394284,
},
["Criar Decomposição Estimulante"] = {
394285,
},
["Criar Ira Estimulante"] = {
394286,
},
["Conjunto de Chá de Ossos de Baleia"] = {
394317,
},
["Conjunto de Chá de Dragão"] = {
394318,
},
["Explosivos da Expedição"] = {
394322,
},
["Fulguração de Guarda-prole"] = {
394452,
},
["Barreira de Guarda-prole"] = {
394455,
},
["Códice Elemental do Poder Extremo"] = {
394505,
},
["Memória de Tyr"] = {
394713,
},
["Comenda de Tutaqan"] = {
394718,
},
["Dente-de-sabre Cruel"] = {
394737,
394738,
},
["Como Treinar Seu Draconiano"] = {
394788,
},
["Mining Tool Equipped (DNT)"] = {
394872,
},
["Mining Gear Equipped (DNT)"] = {
394914,
},
["Luz da Criação"] = {
394927,
},
["Nêmesis dos Céus"] = {
394928,
},
["QA Combat Test Trinket 2 (On Use Effect)"] = {
394995,
},
["Espada de Vanguarda"] = {
395014,
},
["Herbalism Tool Equipped (DNT)"] = {
395185,
},
["Definir Perícia de Todas as Profissões 100"] = {
395235,
},
["Orbe Trovejante"] = {
436789,
436794,
},
["Skinning Tool Equipped (DNT)"] = {
395335,
},
["Fishing Tool Equipped (DNT)"] = {
395369,
},
["Acrescentar Afixo de Pedra-chave: Trovejante"] = {
395388,
},
["Blacksmithing Tool Equipped (DNT)"] = {
395392,
},
["Leatherworking Tool Equipped (DNT)"] = {
395393,
},
["Alchemy Tool Equipped (DNT)"] = {
395394,
},
["Cooking Tool Equipped (DNT)"] = {
395395,
},
["Tailoring Tool Equipped (DNT)"] = {
395396,
},
["Engineering Tool Equipped (DNT)"] = {
395397,
},
["Enchanting Tool Equipped (DNT)"] = {
395398,
},
["Jewelcrafting Tool Equipped (DNT)"] = {
395399,
},
["Inscription Tool Equipped (DNT)"] = {
395400,
},
["Mamute do grande roubo"] = {
395425,
},
["Inscription Gear Equipped (DNT)"] = {
395467,
},
["Jewelcrafting Gear Equipped (DNT)"] = {
395468,
},
["Enchanting Gear Equipped (DNT)"] = {
395469,
},
["Engineering Gear Equipped (DNT)"] = {
395470,
},
["Tailoring Gear Equipped (DNT)"] = {
395471,
},
["Cooking Gear Equipped (DNT)"] = {
395472,
},
["Alchemy Gear Equipped (DNT)"] = {
395473,
},
["Leatherworking Gear Equipped (DNT)"] = {
395474,
},
["Blacksmithing Gear Equipped (DNT)"] = {
395475,
},
["Fishing Gear Equipped (DNT)"] = {
395476,
},
["Skinning Gear Equipped (DNT)"] = {
395477,
},
["Herbalism Gear Equipped (DNT)"] = {
395478,
},
["Indumentária: Armadura de Placa do Aspirante Cósmico"] = {
395515,
},
["Indumentária: Armadura de Malha do Aspirante Cósmico"] = {
395520,
},
["Indumentária: Armadura de Couro do Aspirante Cósmico"] = {
395522,
},
["Indumentária: Armadura de Tecido do Aspirante Cósmico"] = {
395523,
},
["Indumentária: Armadura de Guerreiro do Gladiador Cósmico"] = {
395524,
},
["Indumentária: Armadura de Bruxo do Gladiador Cósmico"] = {
395525,
},
["Indumentária: Armadura de Xamã do Gladiador Cósmico"] = {
395526,
},
["Indumentária: Armadura de Ladino do Gladiador Cósmico"] = {
395527,
},
["Indumentária: Armadura de Sacerdote do Gladiador Cósmico"] = {
395528,
},
["Indumentária: Armadura de Paladino do Gladiador Cósmico"] = {
395529,
},
["Indumentária: Armadura de Monge do Gladiador Cósmico"] = {
395530,
},
["Indumentária: Armadura de Mago do Gladiador Cósmico"] = {
395533,
},
["Indumentária: Armadura de Caçador do Gladiador Cósmico"] = {
395534,
},
["Indumentária: Armadura de Druida do Gladiador Cósmico"] = {
395536,
},
["Indumentária: Armadura de Caçador de Demônios do Gladiador Cósmico"] = {
395537,
},
["Indumentária: Armadura de Cavaleiro da Morte do Gladiador Cósmico"] = {
395538,
},
["Indumentária: Armadura de Placa do Aspirante Desacorrentado"] = {
395539,
},
["Indumentária: Armadura de Malha do Aspirante Desacorrentado"] = {
395575,
},
["Indumentária: Armadura de Couro do Aspirante Desacorrentado"] = {
395576,
},
["Indumentária: Armadura de Tecido do Aspirante Desacorrentado"] = {
395577,
},
["Indumentária: Armadura de Placa do Gladiador Desacorrentado"] = {
395579,
},
["Indumentária: Armadura de Malha do Gladiador Desacorrentado"] = {
395580,
},
["Indumentária: Armadura de Couro do Gladiador Desacorrentado"] = {
395581,
},
["Indumentária: Armadura de Tecido do Gladiador Desacorrentado"] = {
395583,
},
["Indumentária: Armadura de Placa do Aspirante Pecaminoso"] = {
395585,
},
["Indumentária: Armadura de Malha do Aspirante Pecaminoso"] = {
395587,
},
["Indumentária: Armadura de Couro do Aspirante Pecaminoso"] = {
395588,
},
["Indumentária: Armadura de Tecido do Aspirante Pecaminoso"] = {
395589,
},
["Indumentária: Armadura de Placa do Gladiador Pecaminoso"] = {
395590,
},
["Indumentária: Armadura de Malha do Gladiador Pecaminoso"] = {
395591,
},
["Indumentária: Armadura de Couro do Gladiador Pecaminoso"] = {
395592,
},
["Indumentária: Armadura de Tecido do Gladiador Pecaminoso"] = {
395593,
},
["Arsenal: Armas do Gladiador Cósmico"] = {
395595,
},
["Tempo Preparado"] = {
395601,
},
["Arsenal: Armas do Aspirante Cósmico"] = {
395614,
},
["Arsenal: Armas do Gladiador Desacorrentado"] = {
395615,
},
["Arsenal: Armas do Aspirante Desacorrentado"] = {
395616,
},
["Arsenal: Armas do Aspirante Pecaminoso"] = {
395617,
},
["Arsenal: Armas de Revendreth do Gladiador Pecaminoso"] = {
395618,
},
["Arsenal: Armas de Maldraxxus do Gladiador Pecaminoso"] = {
395619,
},
["Arsenal: Armas do Bastião do Gladiador Pecaminoso"] = {
395620,
},
["Arsenal: Armas de Ardena do Gladiador Pecaminoso"] = {
395621,
},
["Shatter Illustrious Insight (DNT)"] = {
395662,
},
["Combine Lesser Illustrious Insight (DNT)"] = {
395663,
},
["Arcanocristais Mistos"] = {
395705,
},
["Canhão de Arco Voltaico"] = {
395724,
},
["Anim Replacement Set"] = {
395731,
395733,
395748,
},
["Black Dragon's Challenge Dummy"] = {
395752,
},
["Equipamentos de Arco Voltaico"] = {
395770,
},
["Prospectar Núcleo Rúnico"] = {
395772,
},
["Pedra de Regresso de Thrall"] = {
395792,
},
["Munhequeiras Aliadas do Companheirismo"] = {
395959,
},
["Coração Pervertido"] = {
396046,
},
["Bandeira da Vitória do Rachador"] = {
396058,
},
["Rações de Autoaquecimento"] = {
396133,
},
["Arma Afiada Primeva"] = {
396155,
396156,
396157,
},
["Enganar para ganhar"] = {
396172,
},
["Areias da Perfeição Temporal"] = {
396176,
},
["Tempestade Perseguidora"] = {
396219,
},
["Pipa de Yennu"] = {
396236,
},
["Fábrica de Bolso"] = {
1216352,
},
["Fica Frio"] = {
396358,
},
["Salmão Escorregadio"] = {
396381,
},
["Poção de Velocidade Burlesca"] = {
396457,
},
["Retalho de Bandagem Primordial"] = {
396481,
},
["Experiência Desoxigenada"] = {
396509,
},
["Bolsa de Moedas Sumida"] = {
396543,
},
["Estandarte de Guerra da Ira"] = {
396555,
},
["Teleporte: Costa Adornada"] = {
396591,
},
["Ecos da Tempestade"] = {
396597,
},
["Tilápia Debatidiça"] = {
396621,
},
["Procurar Bolsa de Itens Úteis"] = {
396627,
},
["Cápsula de Diligência de Ataque"] = {
396700,
},
["Oferecer Barril"] = {
396703,
},
["Remover Gambiarra"] = {
396767,
},
["Frasco da Renovação Poderoso"] = {
396776,
},
["Unidade de Transposição Plenária"] = {
396781,
},
["Armamentos da Escama Estilhaçantes"] = {
396896,
},
["Robalo Salteante"] = {
397012,
},
["Alinhamento de Matéria"] = {
397035,
},
["Rasgo Corpóreo"] = {
397040,
},
["Indumentária: Ornamentos Rosados do Andarilho"] = {
397368,
},
["Indumentária: Panos Rosados do Vagante"] = {
397371,
},
["Tenebrita do Sana-caos"] = {
397399,
},
["Dedão de Gorjóssea"] = {
397400,
},
["Barbilhão Maravilha"] = {
397406,
},
["Indumentária: Ornamentos Fulgurantes do Errante"] = {
397413,
},
["Indumentária: Panos Fulgurantes do Vagante"] = {
397414,
},
["Borrifo Ácido"] = {
397455,
},
["Transocular Celestial"] = {
397719,
},
["Manipulador com Energia da Tempestade"] = {
397767,
},
["Criar Equipamento de Batalha Nokhid"] = {
397802,
397803,
},
["Boias Gigantes"] = {
397827,
},
["Essência Forjada em Aço Impressionante"] = {
397853,
},
["Essência Forjada em Aço Notável"] = {
397855,
},
["Essência de Vero-aço Impressionante"] = {
397856,
},
["Essência de Vero-aço Notável"] = {
397857,
},
["Raspagraxa Travarroda Impressionante"] = {
397858,
},
["Raspagraxa Travarroda Notável"] = {
397859,
},
["Gatilho de Ferro Verdadeiro Impressionante"] = {
397860,
},
["Gatilho de Ferro Verdadeiro Notável"] = {
397861,
},
["Receita: Essência Polida Impressionante"] = {
397862,
},
["Essência Polida Notável"] = {
397863,
},
["Receita: Essência de Tramandinga Impressionante"] = {
397864,
},
["Essência de Tramandinga Notável"] = {
397865,
},
["Cristal de Arma Instável"] = {
397866,
},
["Cristal de Arma Notável"] = {
397867,
},
["Mote Conversation [DNT]"] = {
397877,
},
["Tecnoleitores"] = {
398013,
417726,
},
["Forma de Pelurso Couro da Neve"] = {
398168,
},
["Pairinho"] = {
398170,
},
["Summon Convo NPC [DNT]"] = {
398405,
},
["Defensor dos Couro da Neve"] = {
398250,
},
["Totem Couro da Neve"] = {
398292,
398322,
},
["Armar Tenda do Mercado"] = {
398329,
},
["Armar Tenda da Expedição Escama de Dragão"] = {
398334,
},
["Arremessar Moedas de Ouro"] = {
398341,
},
["Batida do Totem de Recomposição"] = {
398393,
},
["Supercorreção"] = {
398404,
},
["+10 Esfolamento do Classic"] = {
398413,
},
["+10 Esfolamento de Cataclysm"] = {
398414,
},
["+10 Esfolamento de Draenor"] = {
398416,
},
["+5 Mineração do Classic"] = {
398424,
},
["+4 Mineração de Pandária"] = {
398426,
},
["+10 Coleta de Nortúndria"] = {
398432,
},
["+10 Coleta de Draenor"] = {
398434,
},
["+5 Herborismo do Classic"] = {
398436,
},
["Sorbet de Aguardente"] = {
398438,
},
["Jogar Brinquedo 01 C1"] = {
398485,
},
["Jogar Brinquedo 01 C2"] = {
398489,
},
["Jogar Brinquedo 01 C3"] = {
398490,
},
["Jogar Brinquedo 02 C1"] = {
398491,
},
["Jogar Brinquedo 02 C2"] = {
398492,
},
["Jogar Brinquedo 02 C3"] = {
398493,
},
["Rusziona está Perto"] = {
398502,
},
["Dispositivo de Destruição Final com Defeito"] = {
398572,
},
["Lançar Dispositivo de Destruição"] = {
398573,
},
["Transporte do Dispositivo de Destruição"] = {
398576,
},
["Ecolocalizador"] = {
398593,
},
["Obter Novo Brinquedo"] = {
398642,
},
["\"Pesca\""] = {
398703,
},
["Dispositivo Árquico"] = {
398714,
},
["+15 Pesca nas Ilhas do Dragão"] = {
398763,
},
["Comida..."] = {
398851,
},
["Zalethgos está Perto"] = {
398866,
},
["Afluxo"] = {
398871,
},
["Dados de Negraluna"] = {
398932,
},
["Fluido Corruptor Aberrante"] = {
398948,
},
["Fluido Resfriador Aberrante"] = {
398949,
},
["Fluido Derretedor Aberrante"] = {
398950,
},
["Fluido de Mistura Aberrante"] = {
398951,
},
["Fluido de Ventilação Aberrante"] = {
398952,
},
["Zhusadormu está Perto"] = {
398967,
},
["Posidriss está Perto"] = {
398993,
},
["Belastrasza está Perto"] = {
398995,
},
["Bússola Perdida"] = {
399041,
},
["Brinquedo do Ajudante - Peixe de Borracha - Lançar Bola"] = {
399046,
},
["Carga Desintoxicante"] = {
399084,
},
["Throw Toy 03 T1"] = {
399232,
},
["Throw Toy 03 T2"] = {
399235,
},
["Throw Toy 03 T3"] = {
399236,
},
["Throw Toy 04 T1"] = {
399247,
},
["Throw Toy 04 T2"] = {
399260,
},
["Throw Toy 04 T3"] = {
399261,
},
["Throw Toy 05 T1"] = {
399262,
},
["Throw Toy 05 T2"] = {
399263,
},
["Throw Toy 05 T3"] = {
399264,
},
["Throw Toy 06 T1"] = {
399265,
},
["Throw Toy 06 T2"] = {
399266,
},
["Throw Toy 06 T3"] = {
399267,
},
["Throw Toy 07 T1"] = {
399268,
},
["Throw Toy 07 T2"] = {
399269,
},
["Throw Toy 07 T3"] = {
399270,
},
["Sinal do Reparador"] = {
399300,
},
["Laçar Caracol"] = {
399344,
},
["Fungada Profunda"] = {
399500,
},
["Lançar Comida de Peixe"] = {
399695,
},
["Salamantra Tormentária"] = {
399708,
},
["Tradição do Leão"] = {
399729,
399730,
399731,
},
["Tradição de Draenor"] = {
399732,
399734,
399735,
},
["Medalhão do Combatente Carmesim"] = {
400026,
},
["Insígnia de Diligência do Combatente Carmesim"] = {
400027,
},
["Emblema do Combatente Carmesim"] = {
400028,
},
["Discussão Diplomática"] = {
400115,
},
["Amarra Elemental"] = {
400128,
},
["Pó de Supressão Dracônico"] = {
400270,
},
["Diapasão de Cristal"] = {
400812,
},
["Bolsa de Temperos Faiscante"] = {
400807,
},
["Marcador de Página de Cristal Brilhante"] = {
400809,
},
["Couro Imaculado Reforçado"] = {
400814,
},
["Runa de Dissipação Arcana"] = {
400811,
},
["Tridente Cerimonial Antigo"] = {
400808,
},
["Rádio Gnômico"] = {
400810,
},
["Rações Realocadas Cronologicamente"] = {
400379,
},
["Pipa Morqut Tradicional"] = {
400815,
},
["Romper Selo do Pergaminho"] = {
400399,
400401,
400402,
400403,
},
["Fornalha Derretida"] = {
469813,
},
["Fincar Estandartes"] = {
407453,
},
["Poção Purificante"] = {
400537,
},
["Fonte de Calor"] = {
400568,
},
["Criar Espaldares"] = {
400673,
421765,
},
["Criar Colar"] = {
400690,
421772,
},
["Pó de Embelezamento Multiuso de Trambik"] = {
400698,
463429,
},
["[DNT] Grab Heat Source"] = {
400705,
},
["Armamentos da Escama"] = {
400722,
},
["Retalhador-foguete 9001"] = {
400733,
},
["[DNT] Refresh Antidote"] = {
400755,
},
["Fricção do Tempo"] = {
400813,
},
["Relógio de Prata"] = {
400913,
},
["Poção de Invisibilidade Emprestada"] = {
400915,
},
["Gancho do Caos Zaqali"] = {
400955,
},
["Gancho Empalador"] = {
400956,
},
["Medoplaca Durável"] = {
400962,
},
["Fera-da-lua Rebrilhante"] = {
400976,
},
["Placas de Aço Infernal"] = {
400986,
},
["Indumentária: Armadura do Redemoinho de Poeira"] = {
401039,
},
["Indumentária: Equipamento de Batalha Ciclônico"] = {
401041,
},
["Indumentária: Paramentos da Explosão Nebulosa"] = {
401042,
},
["Indumentária: Armadura da Tempestade de Fogo"] = {
401044,
},
["Dissolvedor de Pedra"] = {
401093,
},
["Sobrecarga de Tempestade"] = {
401100,
443772,
443834,
},
["Evocar Rei da Pista"] = {
401118,
},
["Coração Derretido de Rashok"] = {
401183,
},
["Distribuidor de Bombas de Fogo de Dragão"] = {
408667,
408671,
},
["Proteção Contorcente"] = {
401238,
},
["Proteção da Ira Sem-rosto"] = {
401239,
},
["Ouro Gotejante"] = {
401246,
},
["Estandarte Trovejante dos Aspectos"] = {
401253,
},
["Bigorna de Bolso de Elemêntio"] = {
401303,
},
["Revólver de Rajada"] = {
401321,
},
["Mochila Dragônica Experimental"] = {
401375,
},
["Recipiente da Sombra Calcinante"] = {
401395,
},
["Chama Sombria Voraz"] = {
424320,
},
["Voo Ruidoso"] = {
401468,
},
["Ampola de Chamas"] = {
401470,
},
["Rede Pega-caracol"] = {
401485,
},
["Orbe Cromático Cintilante"] = {
401513,
},
["Ressonância Cromática"] = {
401515,
},
["Foguete Completamente Seguro"] = {
401538,
},
["Restaurar Joia Hakkari"] = {
401544,
},
["Chaves do Girocóptero"] = {
401654,
},
["Braseiro da Loucura"] = {
401672,
},
["Pedra Esculpida pelo Vento"] = {
401678,
},
["Glifo da Glaive Escolhida"] = {
408277,
},
["Glaive Escolhida"] = {
401758,
},
["Armamento Erguido"] = {
401772,
},
["Glifo do Armamento Elevado"] = {
408273,
},
["Elmo Gurubashi"] = {
402118,
},
["Entalhador Gurubashi"] = {
402123,
},
["Peçonhenta"] = {
402124,
1291718,
},
["Atiçador Gurubashi"] = {
402125,
},
["Moedor Gurubashi"] = {
402126,
},
["Bagateiro Gurubashi"] = {
402128,
},
["Cetro de Sortilégio"] = {
402129,
},
["Esmagador Gurubashi"] = {
402130,
},
["Forcado da Insânia Mojo"] = {
402131,
},
["Assoladora Peçonhenta"] = {
402133,
},
["Arauto do Sangue"] = {
402134,
},
["Aniquilador do Sangrelorde"] = {
402135,
},
["Vingança Abrasadora"] = {
402136,
},
["Lâminas de Guerra dos Hakkari Renascidas"] = {
402137,
},
["Fatiador Gurubashi"] = {
402138,
},
["Recôndito do Escravo Mental"] = {
402139,
},
["Bastão Azarento Gurubashi"] = {
402140,
},
["Julgamento dos Gurubashi"] = {
402141,
},
["Cajado Cerimonial Gurubashi"] = {
402142,
},
["Palmilhas do Animista"] = {
402143,
},
["Guarda-pernas do Animista"] = {
402144,
},
["Luvas do Atormentador"] = {
402146,
},
["Manoplas Fúria da Mata"] = {
402147,
},
["Perneiras Fúria da Mata"] = {
402148,
},
["Garra de Gurubashi"] = {
402150,
},
["Abraço do Sangrelorde"] = {
402151,
},
["Manto de Pele de Tigre Gurubashi"] = {
402152,
},
["Adereço de Cabeça Gurubashi"] = {
402155,
},
["Esquenta-pernas Ritualísticos"] = {
402156,
},
["Pepita de Ouro"] = {
402218,
},
["Urna do Conhecimento"] = {
402238,
},
["An'shuul, o Errante Cósmico"] = {
402574,
402583,
},
["Cordão de Cabeças Enrugadas"] = {
402615,
},
["Indumentária: Harúspice de Zandalar"] = {
402640,
},
["Essência de Esporos"] = {
402642,
},
["Indumentária: Predador de Zandalar"] = {
402650,
},
["Indumentária: Ilusionista de Zandalar"] = {
402651,
},
["Indumentária: Livre-pensador de Zandalar"] = {
402652,
},
["Indumentária: Confessor de Zandalar"] = {
402653,
},
["Indumentária: Lunático de Zandalar"] = {
402654,
},
["Indumentária: Áugure de Zandalar"] = {
402655,
},
["Indumentária: Demoníaco de Zandalar"] = {
402656,
},
["Indumentária: Vindicante de Zandalar"] = {
402657,
},
["Indumentária: Tecido Tingido de Sangue"] = {
402658,
},
["Indumentária: Couro Encharcado de Sangue"] = {
402659,
},
["Indumentária: Malha Manchada de Sangue"] = {
402660,
},
["Indumentária: Placa Impregnada de Sangue"] = {
402661,
},
["Baiacu de Lava Fumegante"] = {
402666,
},
["Azia Vulcânica"] = {
402685,
},
["Pedramar Ígnea"] = {
402813,
},
["Foco de Cristal"] = {
403011,
},
["Ovos Rechonchudamente Recheados"] = {
403018,
},
["Sapo Mecânico Dourado"] = {
403072,
},
["Estandarte do Clã"] = {
403127,
},
["Amuleto Adornado do Combatente Obsidiano"] = {
403131,
},
["Sinete Adornado do Combatente Obsidiano"] = {
403132,
},
["Máscara Resiliente do Combatente Obsidiano"] = {
403133,
},
["Peito d'Armas Resiliente do Combatente Obsidiano"] = {
403134,
},
["Calçotes Resilientes do Combatente Obsidiano"] = {
403135,
},
["Ombreiras Resilientes do Combatente Obsidiano"] = {
403136,
},
["Luvas Resilientes do Combatente Obsidiano"] = {
403137,
},
["Botas Resilientes do Combatente Obsidiano"] = {
403138,
},
["Munhecas Resilientes do Combatente Obsidiano"] = {
403139,
},
["Cinto Resiliente do Combatente Obsidiano"] = {
403140,
},
["Capucho Adamantino do Combatente Obsidiano"] = {
403141,
},
["Malha de Anéis Adamantina do Combatente Obsidiano"] = {
403142,
},
["Perneiras Adamantinas do Combatente Obsidiano"] = {
403143,
},
["Palas Adamantinas do Combatente Obsidiano"] = {
403144,
},
["Manoplas Adamantinas do Combatente Obsidiano"] = {
403145,
},
["Botinas Adamantinas do Combatente Obsidiano"] = {
403146,
},
["Manilhas Adamantinas do Combatente Obsidiano"] = {
403147,
},
["Cinturão Adamantino do Combatente Obsidiano"] = {
403148,
},
["Manto de Selvatrama do Combatente Obsidiano"] = {
403149,
},
["Túnica de Selvatrama do Combatente Obsidiano"] = {
403150,
},
["Botinas de Selvatrama do Combatente Obsidiano"] = {
403151,
},
["Luvas de Selvatrama do Combatente Obsidiano"] = {
403152,
},
["Capuz de Selvatrama do Combatente Obsidiano"] = {
403153,
},
["Perneiras de Selvatrama do Combatente Obsidiano"] = {
403154,
},
["Ombreiras de Selvatrama do Combatente Obsidiano"] = {
403155,
},
["Faixa de Selvatrama do Combatente Obsidiano"] = {
403156,
},
["Embraces de Selvatrama do Combatente Obsidiano"] = {
403157,
},
["Guarda-braços de Dracônio do Combatente Obsidiano"] = {
403158,
},
["Peitoral de Dracônio do Combatente Obsidiano"] = {
403159,
},
["Manoplas de Dracônio do Combatente Obsidiano"] = {
403160,
},
["Grevas de Dracônio do Combatente Obsidiano"] = {
403161,
},
["Elmo de Dracônio do Combatente Obsidiano"] = {
403162,
},
["Brafoneiras de Dracônio do Combatente Obsidiano"] = {
403163,
},
["Escarpes de Dracônio do Combatente Obsidiano"] = {
403164,
},
["Cinta de Dracônio do Combatente Obsidiano"] = {
403165,
},
["Medalhão do Combatente Obsidiano"] = {
403166,
},
["Insígnia de Diligência do Combatente Obsidiano"] = {
403167,
},
["Emblema do Combatente Obsidiano"] = {
403168,
},
["Caixa de Ferramentas Autoguiada Volátil"] = {
403243,
},
["Summon Monster [DNT]"] = {
403294,
},
["[DNT] 10.1 UG - Ch01 - C3 - A - Earth Key"] = {
403317,
},
["[DNT] 10.1 UG - Ch01 - C3 - A - Fire Key"] = {
403320,
},
["Chamado ao Caos de Neltharion"] = {
403366,
},
["Chamado à Dominância de Neltharion"] = {
403368,
},
["Chamado ao Sofrimento de Neltharion"] = {
403385,
},
["Coleta de Pergaminhos"] = {
403400,
},
["Pulverização Primordial"] = {
403464,
},
["Percepção de Nasz'uro"] = {
405061,
},
["Elemêntio Instável"] = {
403483,
},
["Determinação Inabalável de Hraxiano"] = {
403491,
},
["Cartão Perfurado Prismático"] = {
403541,
},
["Chama Anciã"] = {
403545,
408821,
},
["Pegando Glifos"] = {
403610,
},
["Preparar Caldeirão de Frascos Dracônico"] = {
403613,
406000,
406001,
},
["Evocar Azshara de Corda"] = {
403635,
},
["Magia Sombria de Bebericalma"] = {
403620,
},
["Magia Espiritual de Bebericalma"] = {
403637,
},
["Magia da Ferocidade de Bebericalma"] = {
403638,
},
["A Rainha Escarlate"] = {
403711,
},
["A Dama dos Sonhos"] = {
403733,
},
["O Atemporal"] = {
403770,
},
["Darkmoon Deck Dance - Passive Aura (DNT)"] = {
403777,
},
["Napalm Garranegra"] = {
403906,
},
["Petisco de Dragonete Rubi"] = {
404012,
},
["Bakar de Pelo Preto"] = {
404018,
},
["Pescoço de Piranha de Mil-mordidas"] = {
404089,
},
["Gurjão de Peixão"] = {
404090,
},
["Óleo de Fígado de Skrog"] = {
404091,
},
["Pó de Peixe \"Multiuso\" de Norukk"] = {
404092,
},
["Pasta de Cavala Fermentada"] = {
404093,
},
["Tinta de Lula das Profundezas"] = {
404094,
},
["Carne-seca de Caranguejo da Ilha"] = {
404095,
},
["Olho de Robalo"] = {
404096,
},
["Brúfalo aos Sete Temperos"] = {
404097,
},
["Argali Chama de Dragão"] = {
404098,
},
["Costela de Mamute Triplamente Torrada"] = {
404099,
},
["Pato \"Vulcão\""] = {
404100,
},
["Frutaverde"] = {
404101,
},
["Fruto do Dragão Fresco"] = {
404102,
},
["Baga Suculenta"] = {
404103,
},
["Lanceoada Calafrio Seca"] = {
404104,
},
["Batata Ohn'ahrana Deliciosa"] = {
404105,
},
["Massa Folhada"] = {
404106,
},
["Cacau em Pó Thaldrasziano Amargo"] = {
404107,
},
["Mistura de Quatro-queijos"] = {
404108,
},
["Rações: Escondidinho de Escorpídeo"] = {
404109,
},
["Rações: Ensopado de Marisco Inframina"] = {
404110,
},
["Rações: Ensopado de Cerro Oeste"] = {
404111,
},
["Rações: Chili Bafo de Dragão"] = {
404112,
},
["Arma Básica"] = {
404459,
},
["Pedras Primordiais"] = {
404518,
404864,
404865,
404866,
404867,
404868,
404869,
404870,
404871,
404872,
404873,
404874,
404875,
404876,
404877,
404878,
404879,
404880,
404881,
404882,
404883,
404884,
404885,
},
["Carne-seca Questionável"] = {
404578,
},
["Negociar"] = {
404583,
},
["Combinar Recortes de Receita"] = {
404592,
407373,
},
["Saquear Metalizado, Externo"] = {
404641,
},
["Sifonar Poder Elemental"] = {
404696,
},
["Desenrolar Metalizado de Prata"] = {
404670,
},
["Combinar Visgo"] = {
404680,
},
["Destroy [DNT]"] = {
1213650,
1235837,
1235838,
1235839,
},
["Poção de Fedor Reluzente"] = {
404840,
405832,
},
["Conservação de Esporos"] = {
404859,
},
["Núcleo de Elemental Escurecido"] = {
405064,
},
["Núcleo de Orbe Zumbidor"] = {
405066,
},
["Entrelace de Chama Sombria"] = {
405076,
},
["Água Restaurativa"] = {
405097,
},
["Núcleo Elemental de Bolso"] = {
405165,
},
["Urso de Pelúcia"] = {
405203,
},
["Suportes Quadrados"] = {
405205,
},
["Adaptabilidade Esporádica"] = {
405226,
},
["Fortalecer Pedra Primordial"] = {
405335,
},
["Cajado de Azuregos"] = {
405346,
},
["Infusão Esmeralda"] = {
405351,
},
["Vestimenta da Revoada Dragônica Negra"] = {
405356,
},
["Infusão Carmesim"] = {
405420,
},
["Drenar Elementos"] = {
405424,
},
["Infusão Temporal"] = {
405444,
},
["Infusão Prismática"] = {
405449,
},
["Infusão Primordial"] = {
405452,
},
["Infusão Pétrea"] = {
405454,
},
["Death Knight Blood 10.1 Class Set 2pc"] = {
405499,
},
["Death Knight Blood 10.1 Class Set 4pc"] = {
405500,
},
["Death Knight Frost 10.1 Class Set 2pc"] = {
405501,
},
["Death Knight Frost 10.1 Class Set 4pc"] = {
405502,
},
["Death Knight Unholy 10.1 Class Set 2pc"] = {
405503,
},
["Death Knight Unholy 10.1 Class Set 4pc"] = {
405504,
},
["Demon Hunter Havoc 10.1 Class Set 2pc"] = {
405505,
},
["Demon Hunter Havoc 10.1 Class Set 4pc"] = {
405507,
},
["Demon Hunter Vengeance 10.1 Class Set 2pc"] = {
405508,
},
["Demon Hunter Vengeance 10.1 Class Set 4pc"] = {
405509,
},
["Druid Balance 10.1 Class Set 2pc"] = {
405510,
},
["Druid Balance 10.1 Class Set 4pc"] = {
405511,
},
["Druid Feral 10.1 Class Set 2pc"] = {
405512,
},
["Druid Feral 10.1 Class Set 4pc"] = {
405513,
},
["Druid Guardian 10.1 Class Set 2pc"] = {
405514,
},
["Druid Guardian 10.1 Class Set 4pc"] = {
405515,
},
["Druid Restoration 10.1 Class Set 2pc"] = {
405516,
},
["Druid Restoration 10.1 Class Set 4pc"] = {
405517,
},
["Evoker Devastation 10.1 Class Set 2pc"] = {
405518,
},
["Evoker Devastation 10.1 Class Set 4pc"] = {
405519,
},
["Evoker Preservation 10.1 Class Set 2pc"] = {
405520,
},
["Totem da Terra Morqut"] = {
405521,
},
["Evoker Preservation 10.1 Class Set 4pc"] = {
405522,
},
["Hunter Beast Mastery 10.1 Class Set 2pc"] = {
405524,
},
["Hunter Beast Mastery 10.1 Class Set 4pc"] = {
405525,
},
["Hunter Marksmanship 10.1 Class Set 2pc"] = {
405526,
},
["Hunter Marksmanship 10.1 Class Set 4pc"] = {
405527,
},
["Hunter Survival 10.1 Class Set 2pc"] = {
405528,
},
["Hunter Survival 10.1 Class Set 4pc"] = {
405530,
},
["Mage Arcane 10.1 Class Set 2pc"] = {
405532,
},
["Mage Arcane 10.1 Class Set 4pc"] = {
405533,
},
["Mage Fire 10.1 Class Set 2pc"] = {
405534,
},
["Mage Fire 10.1 Class Set 4pc"] = {
405535,
},
["Mage Frost 10.1 Class Set 2pc"] = {
405536,
},
["Mage Frost 10.1 Class Set 4pc"] = {
405538,
},
["Monk Brewmaster 10.1 Class Set 2pc"] = {
405539,
},
["Monk Brewmaster 10.1 Class Set 4pc"] = {
405540,
},
["Monk Mistweaver 10.1 Class Set 2pc"] = {
405541,
},
["Monk Mistweaver 10.1 Class Set 4pc"] = {
405542,
},
["Monk Windwalker 10.1 Class Set 2pc"] = {
405543,
},
["Paladin Holy 10.1 Class Set 2pc"] = {
405545,
},
["Paladin Holy 10.1 Class Set 4pc"] = {
405546,
},
["Paladin Protection 10.1 Class Set 2pc"] = {
405547,
},
["Paladin Protection 10.1 Class Set 4pc"] = {
405548,
},
["Paladino Retribuição 10.1, Conjunto de Classe, 2 pç"] = {
405549,
},
["Paladino Retribuição 10.1, Conjunto de Classe, 4 pç"] = {
405550,
},
["Priest Discipline 10.1 Class Set 2pc"] = {
405551,
},
["Priest Discipline 10.1 Class Set 4pc"] = {
405553,
},
["Priest Holy 10.1 Class Set 2pc"] = {
405554,
},
["Priest Holy 10.1 Class Set 4pc"] = {
405556,
},
["Priest Shadow 10.1 Class Set 2pc"] = {
405557,
},
["Priest Shadow 10.1 Class Set 4pc"] = {
405558,
},
["Rogue Assassination 10.1 Class Set 2pc"] = {
405559,
},
["Rogue Assassination 10.1 Class Set 4pc"] = {
405560,
},
["Rogue Outlaw 10.1 Class Set 2pc"] = {
405561,
},
["Rogue Outlaw 10.1 Class Set 4pc"] = {
405562,
},
["Rogue Subtlety 10.1 Class Set 2pc"] = {
405563,
},
["Rogue Subtlety 10.1 Class Set 4pc"] = {
405564,
},
["Shaman Elemental 10.1 Class Set 2pc"] = {
405565,
},
["Shaman Elemental 10.1 Class Set 4pc"] = {
405566,
},
["Shaman Enhancement 10.1 Class Set 2pc"] = {
405567,
},
["Shaman Enhancement 10.1 Class Set 4pc"] = {
405568,
},
["Shaman Restoration 10.1 Class Set 2pc"] = {
405569,
},
["Shaman Restoration 10.1 Class Set 4pc"] = {
405570,
},
["Warlock Affliction 10.1 Class Set 2pc"] = {
405571,
},
["Warlock Affliction 10.1 Class Set 4pc"] = {
405572,
},
["Warlock Demonology 10.1 Class Set 2pc"] = {
405573,
},
["Warlock Demonology 10.1 Class Set 4pc"] = {
405574,
},
["Warlock Destruction 10.1 Class Set 2pc"] = {
405575,
},
["Warlock Destruction 10.1 Class Set 4pc"] = {
405576,
},
["Guerreiro Armas 10.1, Conjunto de Classe, 2 pç"] = {
405577,
},
["Guerreiro (Armas) 10.1, Conjunto de Classe, 4 pç"] = {
405578,
},
["Guerreiro Fúria 10.1, Conjunto de Classe, 2 pç"] = {
405579,
},
["Guerreiro, Fúria 10.1, Conjunto de Classe, 4 pç"] = {
405580,
},
["Guerreiro Proteção 10.1, Conjunto de Classe, 2 pç"] = {
405581,
},
["Guerreiro Proteção 10.1, Conjunto de Classe, 4 pç"] = {
405582,
},
["\"Maravilhovidade\" de Dragonaria"] = {
405634,
},
["Pergaminho de Percepção de Relicários"] = {
405637,
},
["Essência de Adivinhação"] = {
405638,
},
["Cristal de Vidência Lazúli"] = {
405639,
},
["Adorno Ilusório: Esporos"] = {
405650,
},
["Create Test Ring Test"] = {
405667,
},
["Revertendo Petrificação"] = {
405737,
},
["Ovo de Encantamento"] = {
405747,
},
["Ovo Chocado"] = {
405750,
},
["Amadurecendo Rápido"] = {
405783,
},
["Mamute Desperto"] = {
405795,
},
["Cacetete do Guarda de Esporos"] = {
405803,
},
["Transmutar: Dracotista"] = {
405847,
},
["Ganhar Primeiro Metalizado"] = {
405852,
},
["Caldeirão de Podridão Extraída"] = {
405879,
405892,
},
["Matriz de Treinamento Titânica V"] = {
405937,
},
["Mergulho Fervente"] = {
405940,
},
["Sacola de Reagentes Couro da Neve Feita à Pata"] = {
405974,
},
["Trompa de Batalha de Obsidiana"] = {
406077,
},
["[DNT] Consume Buff"] = {
406099,
},
["Caldeirão de Frascos Dracônico"] = {
406106,
},
["Brasão da Chama Sombria do Dragonetinho Encantado"] = {
406108,
},
["Kit de Armadura Bruxuleante"] = {
406214,
},
["Petrescamas Adaptativas"] = {
406219,
406928,
},
["Arfus"] = {
406225,
},
["Esporos da Decomposição Eterna"] = {
406244,
},
["Chama Sombria Turbulenta"] = {
406254,
},
["Guarda-ombros de Colônia de Esporos"] = {
406266,
},
["Guarda-braços de Dracotista Adaptativo"] = {
406267,
},
["Remendo de Armadura Temperado com Chama Sombria"] = {
406275,
},
["Aplicar Kit de Armadura Bruxuleante"] = {
406295,
406298,
406299,
},
["Criar Centelha de Chama Sombria"] = {
406381,
},
["Rastreador de Recompensa de Objetivo Público"] = {
406397,
406443,
406444,
406445,
406446,
406447,
},
["Brasão da Chama Sombria da Serpe Encantado"] = {
406413,
},
["Brasão da Chama Sombria do Aspecto Encantado"] = {
406418,
},
["Algibeira de Esporos Curativos"] = {
406448,
406823,
},
["Amizade Incensada"] = {
406459,
},
["Incensário da Amizade"] = {
406477,
},
["Tabuletas de Ostentação Djaradin"] = {
406610,
},
["Armadurado Infernal"] = {
406637,
},
["Pergaminho de Teleporte: Câmaras de Zskera"] = {
406714,
},
["Gotícula Sulfúrica Suspensa"] = {
406743,
},
["Morteiro de Adem"] = {
406870,
408230,
},
["Bomba de Polaridade"] = {
406905,
407005,
},
["Bomba de Polaridade Taca-fácil"] = {
407019,
},
["Surpresa de Pedra"] = {
407063,
407066,
},
["Cheddar Caridoso"] = {
407089,
407100,
},
["Indumentária: Paramentos do Diplomata Marenato"] = {
407401,
},
["Ferramenta de Mineração Titânica"] = {
407410,
},
["Carta de Controle Titânica"] = {
407418,
},
["Distribuição de Pedregulho"] = {
407422,
},
["Lascardente Instável"] = {
407431,
},
["Atenuação do Fogo"] = {
407434,
},
["Anéis Vinculantes"] = {
407440,
},
["Lascardente Temperado"] = {
407446,
},
["Roland"] = {
407492,
},
["Libertação Vinculada ao Calor"] = {
407512,
},
["Foco do Bradachamas"] = {
407523,
},
["[DNT] Aggro Sporemoths"] = {
407773,
},
["Câmera de Eric"] = {
407886,
},
["Rochas Drogbares"] = {
407895,
},
["Pedras Drogbares"] = {
407903,
},
["Poder dos Drogbares"] = {
407939,
},
["Chaminha"] = {
407918,
},
["Brasito"] = {
407921,
},
["Zapinho Lazúli"] = {
407926,
},
["Zapinho Esmeralda"] = {
407930,
},
["Annuna"] = {
407932,
},
["Zapinho Carmesim"] = {
407933,
},
["Zapinho Bronze"] = {
407935,
},
["Alface"] = {
407946,
},
["Foguetes de Chama Sombria"] = {
407949,
454750,
},
["Byrn"] = {
407955,
},
["Mosquitante Jade"] = {
408023,
},
["Lorde Stantley"] = {
408027,
},
["Lagostrok Selvagem"] = {
408032,
},
["Cheddar"] = {
408036,
},
["Devorador de Lagostrok"] = {
408039,
},
["Tocaieiro Abissal"] = {
408048,
},
["Gambiarra: Foguetes de Chama Sombria"] = {
408052,
},
["[DNT] Update Interactions"] = {
408061,
429044,
},
["Tocaieiro Mordelisca"] = {
408062,
},
["Punho de M.L.S."] = {
408067,
408231,
},
["Paulinho"] = {
408081,
},
["Rango"] = {
408088,
},
["Miloh"] = {
408100,
},
["Amador"] = {
408108,
},
["Lesk"] = {
408110,
},
["Jerrie"] = {
408130,
},
["Concha Diamante"] = {
408150,
},
["Tímido"] = {
408153,
},
["Thimblerig"] = {
408158,
},
["Matreiro"] = {
408161,
},
["Concha Rosa"] = {
408163,
},
["Leskee"] = {
408165,
},
["Dracoleante Sinuoso: Armadura Prata e Azul"] = {
408218,
},
["Dracoleante Sinuoso: Armadura Amarelo e Prata"] = {
408220,
},
["Dracoleante Sinuoso: Cabelo Branco"] = {
408221,
},
["Dracoleante Sinuoso: Chifre Curvado no Queixo"] = {
408222,
},
["Dracoleante Sinuoso: Placas de Garganta Pequenas"] = {
408223,
},
["Conceder Pedra-de-weyrn"] = {
410504,
},
["Ativar Pedra-de-weyrn"] = {
408234,
},
["Asaxisto Crispado"] = {
408251,
},
["Asaxisto Borralheiro"] = {
408252,
},
["Asaxisto Voraz"] = {
408253,
},
["Devorador Asaxisto"] = {
408254,
},
["Salvera"] = {
408257,
},
["Skaarn"] = {
408264,
},
["Fragofídio de Jade"] = {
408265,
},
["Runa Sibilante"] = {
408271,
409654,
409659,
409660,
},
["Runa Vantus: Aberrus, o Crisol Sombrio"] = {
408272,
409611,
410290,
410291,
},
["Contrato: Farins de Argília"] = {
408278,
409664,
409665,
409666,
},
["Liga Sombria"] = {
408282,
},
["Aniquilador Arrasador Sombrio"] = {
408283,
408711,
},
["Fecho de Cinto Sombrio"] = {
408288,
},
["Anel de Resgate Resistente a Calor"] = {
408299,
},
["Paraquedas Reserva"] = {
408304,
409838,
},
["Aquapó"] = {
408308,
},
["Mariposa Furacórdio"] = {
408311,
},
["Rei da Pista"] = {
408313,
},
["Teluriposa"] = {
408314,
},
["Mariposa Lacrimosa"] = {
408317,
},
["Manto de Esporos Ondulante"] = {
408318,
410230,
},
["Rithro"] = {
408323,
},
["Nelthara"] = {
408325,
},
["Broquel de Impacto Sombrio"] = {
408326,
408392,
},
["Sênega"] = {
408328,
},
["Axel"] = {
408330,
},
["Kromos"] = {
408332,
},
["Estatueta de Força Predita"] = {
408397,
},
["Estatueta da Tempestade Iminente"] = {
408398,
},
["Apanhador Farim"] = {
408467,
},
["Anel de Resgate"] = {
409286,
},
["Combinar Estilhaços de Dracotista"] = {
408595,
},
["Globo Telúmino"] = {
408607,
},
["Estilhaço de Cristal Volátil"] = {
408609,
},
["Carapaça de Azorrague Resistente"] = {
408612,
},
["Cálamo de Cristalospinha Fraturado"] = {
408625,
},
["Asaxisto Ígneo"] = {
408627,
},
["Patuá de Magma da Forja Dracônica"] = {
408631,
},
["Brasa do Crepúsculo Agitada"] = {
408641,
408644,
},
["Asaxisto Cobalto"] = {
408647,
},
["Asaxisto Esquentado"] = {
408648,
},
["Asaxisto de Chama Sombria"] = {
408649,
},
["Asaxisto Catalogado"] = {
408651,
},
["Uivo Fumegante"] = {
408652,
},
["Reboque de Pedregulho"] = {
408653,
},
["Asaxisto Arenoso"] = {
408654,
},
["Farejador de Petiscos"] = {
408655,
},
["Ashkandur, a Queda da Irmandade"] = {
408790,
},
["Isca de Serpente de Magma Anciã"] = {
408913,
},
["Isca de Magma"] = {
408915,
},
["Rogguinho"] = {
408949,
},
["Dracoleante do Gladiador Obsidiano"] = {
408977,
},
["Caracol de Guerra Cruel"] = {
409032,
409034,
},
["Importâncias dos Farins de Argília"] = {
409074,
},
["Lembrança de Laços Reacendidos"] = {
409092,
},
["Bússola do Explorador Honorário"] = {
409125,
},
["Luvetes de Escavação Farins"] = {
409147,
},
["Entregar Memórias Antigas"] = {
409218,
},
["Isca de Garra-de-magma"] = {
409265,
409269,
},
["Rajada da Extinção"] = {
419278,
419282,
},
["Isca de Azorrague"] = {
409308,
409309,
},
["Óculos de Tecido do Combatente Obsidiano"] = {
409351,
},
["Óculos de Couro do Combatente Obsidiano"] = {
409353,
},
["Óculos de Malha do Combatente Obsidiano"] = {
409355,
},
["Óculos de Placa do Combatente Obsidiano"] = {
409356,
},
["Estrela Silenciosa"] = {
409434,
},
["Alma Aflita"] = {
1306913,
},
["Convo [DNT]"] = {
409484,
409485,
},
["Insígnia dos Farins de Argília"] = {
409490,
409643,
411580,
425591,
},
["Indumentária: Uniforme de Laboratório do Dragão Negro Ornado"] = {
409603,
},
["Kit de Envoltório Médico"] = {
409839,
409923,
},
["Brasa de Chama Sombria Ardente"] = {
409891,
},
["Tambor de Dinn"] = {
410127,
},
["Carrinho de Mão do Pesquisador"] = {
410132,
},
["Escama de Dragão Perdida"] = {
410137,
410148,
},
["Ritual Incandescente"] = {
410172,
},
["Acepipe Agonizante"] = {
410267,
},
["Garra Estalante"] = {
410288,
},
["Glóbulo de Escamas Brilhantes Grudentas"] = {
410322,
},
["Pacote de Lava Derretida"] = {
410610,
},
["Tremores da Terra"] = {
410792,
},
["Garra Estalante Vibrante"] = {
410931,
},
["Pedra da Alma da Madame Sombra"] = {
412234,
},
["Invocar Sabedoria de Sênegos"] = {
410944,
},
["Acrescentar Afixo de Pedra-chave: Enredante"] = {
411013,
},
["Acrescentar Afixo de Pedra-chave: Aflita"] = {
411014,
},
["Acrescentar Afixo de Pedra-chave: Incorpórea"] = {
411015,
},
["Fantástico Fármaco Farínico Tira-Fungada"] = {
411060,
},
["Newsie"] = {
411110,
},
["Examinar Dispositivo"] = {
411137,
},
["Indumentária: Ornato de Renovação Lazúli"] = {
411139,
},
["Sal de Cheiro"] = {
411211,
},
["Monge Andarilho do Vento 10.1, Conjunto de Classe, 4 pç"] = {
411375,
},
["Ysergla"] = {
411448,
},
["Desativando Elementos"] = {
411472,
},
["Descartar Cascalho"] = {
411474,
},
["Entregar Mapa a Myrrit"] = {
411553,
414403,
},
["Escorpião de Cristal Vil"] = {
411565,
},
["Símbolo da Amizade"] = {
411602,
},
["Definir Mapa da Pedra-chave: O Pináculo do Vórtice"] = {
411613,
},
["Escultor Vulcânico"] = {
411634,
},
["Estandarte do Pesadelo"] = {
411653,
},
["Recuperar Desenhos"] = {
411656,
411662,
411663,
411665,
},
["Baa'lial"] = {
411791,
},
["Formar Salvera"] = {
411706,
},
["Indumentária: Capuz e Manto da Hostilidade"] = {
411727,
},
["Combinar Fragmentos"] = {
411729,
450842,
},
["Visão Real"] = {
420845,
},
["Tomo de Wrathion - Jogador Tem"] = {
411772,
},
["Cancelar Investida do Fogo"] = {
411781,
},
["Cancelar Investida de Gelo"] = {
411782,
},
["Anel da Ostentação Flamejante"] = {
411794,
},
["Partícula de Nasz'uro"] = {
411800,
},
["Frenesi de Fyrakk"] = {
411812,
},
["Aplicar Fecho de Cinto Sombrio"] = {
411897,
411898,
411899,
},
["Galhardete de Obsidiana"] = {
412015,
},
["Draco Asa Etérea da Gruta"] = {
412088,
},
["Acrescentar Afixo de Pedra-chave: Defensiva"] = {
412150,
},
["Teia Diáfana Temporal Potencializada"] = {
412350,
},
["Blub"] = {
412389,
},
["Galhardete da Lenda Obsidiana"] = {
412530,
},
["Caminho dos Naarus"] = {
412555,
},
["Transmogrificador Etéreo"] = {
412643,
},
["Cinco Brasões da Chama Sombria do Dragonetinho"] = {
412767,
},
["Dez Brasões da Chama Sombria do Dragonetinho"] = {
412773,
},
["Quinze Brasões da Chama Sombria do Dragonetinho"] = {
412776,
},
["Dez Brasões da Chama Sombria do Draco"] = {
412779,
},
["Cinco Brasões da Chama Sombria do Draco"] = {
412780,
},
["Quinze Brasões da Chama Sombria do Draco"] = {
412786,
},
["Patuá da Inteligência"] = {
412909,
1239890,
},
["Galhardete da Lenda Carmesim"] = {
412912,
},
["Indumentária: Fios Ensolarados do Vagabundo"] = {
412949,
},
["Indumentária: Fios Aquáticos do Vagabundo"] = {
412950,
},
["Indumentária: Fios Ameixa do Vagabundo"] = {
412951,
},
["Indumentária: Fios Desbotados do Vagabundo"] = {
412952,
},
["Indumentária: Fios Atijolados do Vagabundo"] = {
412953,
},
["Indumentária: Fios Camuflados do Vagabundo"] = {
412954,
},
["Indumentária: Fios Profundos do Vagabundo"] = {
412955,
},
["Indumentária: Fios Neblinosos do Vagabundo"] = {
412956,
},
["Indumentária: Fios Gramados do Vagabundo"] = {
412957,
},
["Indumentária: Fios Vivazes do Vagabundo"] = {
412958,
},
["Indumentária: Fios Sépia do Vagabundo"] = {
412960,
},
["Indumentária: Ornamentos Ensolarados do Errante"] = {
412966,
},
["Indumentária: Ornamentos Aquáticos do Errante"] = {
412967,
},
["Indumentária: Ornamentos Cor de Ameixa do Errante"] = {
412968,
},
["Indumentária: Ornamentos Desbotados do Errante"] = {
412969,
},
["Indumentária: Ornamentos Tijolo do Errante"] = {
412970,
},
["Indumentária: Ornamentos Camuflados do Errante"] = {
412971,
},
["Indumentária: Ornamentos Profundos do Errante"] = {
412973,
},
["Indumentária: Ornamentos Cor Neblinosos do Errante"] = {
412974,
},
["Indumentária: Ornamentos Gramados do Errante"] = {
412975,
},
["Indumentária: Ornamentos Vivazes do Errante"] = {
412976,
},
["Indumentária: Ornamentos Sépia do Errante"] = {
412977,
},
["Amuleto de Manequim"] = {
413025,
},
["Combinar Chamas"] = {
413033,
},
["Apito da Sentinela"] = {
413061,
},
["Potencializar Essência Espectral"] = {
413086,
},
["Armadilha Temporal!"] = {
413111,
},
["Realização do Ritual"] = {
413113,
417799,
},
["Reparar Ordem da Aurora Argêntea"] = {
413253,
},
["Destruir Proteção de Naxxramas"] = {
413328,
},
["[DNT] Say to Player"] = {
413359,
},
["Glifo do Shath'Yar"] = {
416125,
416137,
},
["Coração do Trovão"] = {
413419,
},
["Chapéu Glacial"] = {
413490,
},
["Palas Glaciais"] = {
413491,
},
["Amarras Glaciais"] = {
413492,
},
["Perneiras Glaciais"] = {
413494,
},
["Calçados Glaciais"] = {
413495,
},
["Elmo Polar"] = {
413496,
},
["Espaldares Polares"] = {
413497,
},
["Cinto Polar"] = {
413498,
},
["Perneiras Polares"] = {
413499,
},
["Aquecedor de Pés Polar"] = {
413500,
},
["Coroa de Escama Gelada"] = {
413501,
},
["Ombreiras de Escama Gelada"] = {
413502,
},
["Banda de Escama Gelada"] = {
413503,
},
["Perneiras de Escama Gelada"] = {
413504,
},
["Pisoteadores de Escama Gelada"] = {
413505,
},
["Coifa da Perdição Gélida"] = {
413506,
},
["Dragonas da Perdição Gélida"] = {
413507,
},
["Cinta da Perdição Gélida"] = {
413508,
},
["Perneiras da Perdição Gélida"] = {
413509,
},
["Armífera do Castro das Flechas"] = {
413511,
},
["Punhal das Flechas"] = {
413512,
},
["Protetor da Vila das Flechas"] = {
413513,
},
["Canção de Ninar de Mirna"] = {
413514,
},
["Lasca Cambiante"] = {
413515,
},
["Elmo do Poder Perene"] = {
413516,
},
["Adereço de Cabeça da Fúria Celeste"] = {
413517,
},
["Força de Menethil"] = {
413518,
},
["Vidente de Almas"] = {
413519,
},
["Relva da Meia-noite"] = {
413520,
},
["Presa da Tecelã"] = {
413521,
},
["Pranto da Viúva"] = {
413522,
},
["Lâmina da Sombra"] = {
413523,
},
["Édito do Cruzado Redimido"] = {
413524,
},
["Criar Gancho de Escalada"] = {
413666,
},
["Armazenar Gancho de Escalada"] = {
413668,
},
["Fragmento Paracausal de Sesquenau"] = {
413711,
418896,
},
["Distribuição de Equipamento"] = {
413724,
},
["Persuasor Nerubiano"] = {
413738,
},
["Lâmina do Poder Profano"] = {
413739,
},
["Machado de Osso Partido"] = {
413740,
},
["O Escarro Pestilento"] = {
413741,
},
["Braçadeiras da Vingança"] = {
413742,
},
["Gema dos Nerubianos"] = {
413743,
},
["O Último Sonho"] = {
413744,
},
["Cossolete de Placas do Constructo"] = {
413745,
},
["Lâmina do Serafim Caído"] = {
413746,
},
["Braceletes da Alma Ceifada"] = {
413747,
},
["Coração Frígido Encapsulado"] = {
413748,
},
["A Face da Ruína"] = {
413749,
},
["Precursor da Morte"] = {
413750,
},
["Olhar Frio da Serpe Gélida"] = {
413751,
},
["Encarada Frígida da Serpe Gélida"] = {
413752,
},
["Despertar da Perdição"] = {
413753,
},
["Brial Necrótico"] = {
413754,
},
["Manoplas do Implacável"] = {
413755,
},
["Botas do Deslocamento"] = {
413756,
},
["Jogo da Morte"] = {
413757,
},
["Cinto do Mentor"] = {
413758,
},
["Braço Substituto do Servo"] = {
413759,
},
["Solas Perdidas do Lucien"] = {
413761,
},
["Mortalha de Magia Proibida"] = {
413788,
},
["Grão Pestilento"] = {
413824,
},
["Pterrordax Escarlate"] = {
413825,
},
["Grifo do Porto"] = {
413827,
},
["Revelar Pergaminho Antigo"] = {
413869,
413906,
},
["Identificar Capacete"] = {
413876,
},
["Identificar Ombreiras"] = {
413877,
},
["Identificar Peito d'Armas"] = {
413878,
},
["Identificar Braçadeiras"] = {
413879,
},
["Identificar Manoplas"] = {
413880,
},
["Identificar Cinto"] = {
413881,
},
["Identificar Perneiras"] = {
413882,
},
["Identificar Botas"] = {
413883,
},
["Dragonas Glaciais Peculiares"] = {
413903,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
