local _, database = ...
if database.expansion ~= "Forever" or database.spellDataLoaded then return end

local spells = {
["Word of Recall (OLD)"] = {
1,
},
["Word of Mass Recall (OLD)"] = {
3,
},
["Rapidité"] = {
11,
},
["Zone Recall (OLD)"] = {
50,
},
["Invisibilité inférieure"] = {
12845,
},
["Charge"] = {
441448,
1270893,
},
["Respiration aquatique"] = {
16881,
51244,
},
["Guérison du familier"] = {
136,
3111,
3661,
3662,
13542,
13543,
13544,
},
["Métamorphose : poulet"] = {
228,
},
["Bouclier de foudre"] = {
8134,
8788,
10431,
10432,
12550,
13585,
15507,
19514,
20545,
23551,
23552,
25020,
26363,
26364,
26365,
26366,
26367,
26369,
26370,
26545,
27635,
432143,
432144,
432145,
432146,
432147,
432148,
432149,
466739,
470743,
470744,
470745,
470746,
470748,
470749,
470753,
1213479,
1270462,
},
["Vague de soins"] = {
331,
1282611,
8005,
10395,
10396,
11986,
12491,
12492,
15982,
26097,
411210,
411220,
411239,
438019,
438338,
438339,
450603,
1289998,
1283422,
1283680,
},
["Sarments"] = {
11922,
12747,
19970,
19971,
19972,
19973,
19974,
19975,
20654,
20699,
21331,
22127,
22415,
22800,
24648,
26071,
28858,
435991,
460690,
1213253,
1263640,
1294112,
1303308,
1316480,
1320095,
},
["Provocation"] = {
28140,
},
["Expiation"] = {
8012,
25756,
27626,
462667,
},
["Bouclier de terre"] = {
379,
974,
408514,
408519,
},
["Eclair"] = {
6041,
8246,
9532,
10391,
10392,
12167,
14109,
15207,
15208,
15234,
15801,
16782,
20295,
20802,
20805,
20824,
22414,
26098,
},
["Chaîne d'éclairs"] = {
930,
2860,
8292,
10605,
11085,
12058,
15117,
15305,
15659,
16006,
16033,
20831,
22355,
23106,
23206,
24680,
25021,
27567,
28167,
28293,
},
["Séisme"] = {
424,
},
["Apaisement"] = {
1252716,
},
["Restauration spirituelle"] = {
455,
},
["Stupidité"] = {
457,
},
["Epines"] = {
8914,
9756,
9910,
16877,
21335,
21337,
22128,
22351,
22696,
25640,
25777,
},
["Maladresse"] = {
474,
},
["Forme de félin"] = {
27545,
},
["Maladresse II"] = {
507,
},
["Stupidité II"] = {
509,
855,
},
["Elémentaire de terre"] = {
513,
},
["Loup fantôme"] = {
415233,
1238640,
},
["Guérison du poison"] = {
8946,
},
["Furie sanguinaire II"] = {
553,
},
["Esprit farouche"] = {
555,
},
["Peau de démon"] = {
460673,
},
["Sommeil"] = {
24004,
24778,
468591,
469146,
},
["Enchevêtrement"] = {
22994,
1240688,
1259338,
},
["Tranquillité"] = {
8918,
9862,
9863,
21791,
25817,
367070,
1253568,
1280634,
1324542,
},
["Poison"] = {
744,
1291301,
11918,
13298,
17183,
17292,
19448,
24097,
25605,
25645,
28158,
28241,
348005,
468475,
},
["Rets"] = {
28991,
},
["Lucioles"] = {
6950,
9749,
9907,
16498,
20656,
21670,
1288561,
1289452,
},
["Récupération"] = {
2091,
3627,
8910,
9839,
9840,
9841,
12160,
15981,
20664,
20701,
27532,
417057,
417058,
417059,
417060,
417061,
417062,
417063,
417064,
417065,
417066,
417068,
1236307,
1280564,
1308568,
1310499,
1310502,
1317516,
},
["Forme d'arbre"] = {
775,
},
["Accomplissement véritable"] = {
785,
2313,
26525,
},
["Mutation de l'insecte"] = {
802,
},
["Explosion de l'insecte"] = {
804,
},
["Résistance à la Nature"] = {
10596,
10598,
10599,
27538,
28768,
},
["Charme des flots"] = {
1317288,
},
["Hâte II"] = {
839,
},
["Armure des éléments"] = {
849,
},
["Buée III"] = {
863,
},
["Maladresse III"] = {
867,
},
["Fureur élémentaire"] = {
877,
},
["Vol à la tire"] = {
420535,
},
["Coup de tonnerre"] = {
8078,
8147,
8732,
15548,
15588,
23931,
26554,
1213464,
},
["Restauration spirituelle II"] = {
932,
},
["Esprit farouche II"] = {
968,
},
["Ressusciter le familier"] = {
982,
23499,
439956,
},
["Oeil de la bête"] = {
1002,
},
["Poison lent II"] = {
1056,
},
["Salve de guérison"] = {
1064,
10622,
10623,
14900,
15799,
16367,
},
["Marque du fauve"] = {
8907,
9884,
9885,
16878,
24752,
364163,
1291335,
1310503,
},
["Forme d'ours (passif)"] = {
1178,
},
["Griffes bestiales"] = {
1179,
},
["Résistance au Givre"] = {
8182,
10476,
10477,
},
["Poison lent"] = {
3332,
1294208,
},
["Intelligence des arcanes"] = {
13326,
},
["Connaissance des bêtes"] = {
1462,
},
["Effrayer une bête"] = {
1513,
14326,
14327,
1324506,
1324507,
1324510,
},
["Apprivoise une bête"] = {
1515,
13481,
13535,
},
["Tourbillon"] = {
466799,
},
["Onde de choc"] = {
25425,
},
["Dérobade"] = {
456333,
},
["Griffes bestiales II"] = {
1849,
},
["Transfert"] = {
14514,
21655,
28391,
28401,
29208,
29209,
29210,
29211,
368188,
1236175,
1324299,
1324301,
1326189,
},
["Morsure de serpent"] = {
1978,
13549,
13550,
13551,
13552,
13553,
13554,
13555,
425728,
425729,
425730,
425732,
425733,
425734,
425735,
425736,
425737,
1232979,
1232980,
1232981,
1232982,
1264747,
1287976,
},
["Esprit ancestral"] = {
20609,
20610,
20776,
20777,
1326619,
},
["Totem de lien terrestre"] = {
2484,
15786,
1213480,
},
["Cécité"] = {
2094,
21060,
447563,
1324477,
},
["Effet de Stase"] = {
2140,
},
["Guérison"] = {
2147,
},
["Tracking (TEST)"] = {
2361,
},
["Horion"] = {
11084,
11824,
12553,
15236,
15306,
15500,
15605,
16034,
23104,
28099,
429827,
1259652,
1320930,
},
["Eclair V (Proc)"] = {
2626,
},
["Hibernation"] = {
2637,
18657,
18658,
},
["Flèches multiples"] = {
1293958,
},
["Poison mortel"] = {
2818,
3583,
10022,
13582,
21787,
21788,
434312,
},
["Poison mortel II"] = {
2819,
},
["Renvoi des morts-vivants"] = {
10326,
19725,
},
["Bear Form (PT) (NYI)"] = {
2882,
},
["Apaiser les animaux"] = {
2908,
8955,
9901,
},
["Forme de félin (Passive)"] = {
3025,
},
["Forme d’éclaireur"] = {
3033,
},
["Morsure de vipère"] = {
3034,
14279,
14280,
},
["Piqûre de scorpide"] = {
3043,
18545,
},
["Aura de putréfaction"] = {
3106,
25818,
25819,
1319792,
},
["Griffes bestiales III"] = {
3133,
},
["Ordre frénétique"] = {
3136,
},
["Effet Abolir le poison"] = {
3137,
},
["Rage"] = {
3150,
},
["Furie sanguinaire rapide"] = {
3229,
},
["Sang rance"] = {
3235,
},
["Nuée de peste"] = {
12002,
29350,
30122,
},
["Poil-moussu"] = {
3288,
},
["Limace des ténèbres"] = {
3335,
},
["Limon rance"] = {
3338,
},
["Effet Limon rance"] = {
3339,
},
["Poison de sangsue"] = {
3358,
8382,
1312869,
},
["Poison corrosif"] = {
3396,
24111,
},
["Poison affaiblissant"] = {
3409,
11201,
25809,
},
["Blessure infectée"] = {
3427,
17230,
29306,
29307,
},
["Rapidité enchantée"] = {
3443,
},
["Mélasse"] = {
434433,
434434,
440664,
},
["Rets de Naraxis"] = {
3542,
},
["Infection volatile"] = {
3584,
3585,
3586,
3587,
12094,
18149,
18150,
24928,
24929,
450642,
450643,
450644,
1213155,
1213175,
},
["Lien à la terre"] = {
3600,
},
["Fureur du combat"] = {
3631,
},
["Phase terminée"] = {
3648,
},
["Nuage empoisonné"] = {
3815,
23861,
24840,
25198,
},
["Poison de l’araignée"] = {
4940,
},
["Crachat empoisonné"] = {
4286,
},
["Forme d’ours de Kinelory"] = {
4948,
},
["Effet Venin de scorpion mineur"] = {
5105,
},
["Ordre de combat"] = {
5115,
},
["Aspect du guépard"] = {
5118,
},
["Explosion"] = {
20789,
1269508,
},
["Colère"] = {
5176,
8905,
9739,
9912,
17144,
20698,
21667,
21807,
460671,
462580,
469143,
1213248,
1289451,
1289530,
1316677,
1331071,
},
["Toucher guérisseur"] = {
5185,
8903,
9758,
9888,
9889,
11431,
20790,
23381,
27527,
426821,
462585,
},
["Cyclone"] = {
1289916,
},
["Harpon empoisonné"] = {
5208,
},
["Polymorph (TEST)"] = {
5254,
},
["Crinière acérée"] = {
5280,
},
["Grâce de Echeyakee"] = {
5320,
},
["Rage de Ishamuhale"] = {
5321,
},
["Tonnerre de Lakota'mani"] = {
5322,
},
["Rapidité d'Owatanka"] = {
5323,
},
["Résolution de Washte Pawne"] = {
5324,
},
["Force de Isha Awak"] = {
5325,
},
["Coup fané"] = {
5337,
},
["Trait de lézard"] = {
5401,
6255,
15611,
15612,
},
["Effet de Segra Darkthorn"] = {
5407,
},
["Echec d’Equilibre de la nature"] = {
5412,
},
["Catalyseur nauséabond"] = {
5413,
18151,
},
["Equilibre de la nature"] = {
5414,
},
["Dard venimeux"] = {
5416,
8257,
},
["Forme de voyage (Passif)"] = {
5419,
},
["Forme aquatique (Passif)"] = {
5421,
},
["Forme d’ours"] = {
7090,
19030,
426694,
},
["Essaim d'insectes"] = {
5570,
24974,
24975,
24976,
24977,
},
["Vengeance des Pins-tordus"] = {
5628,
},
["Guérisseur"] = {
5672,
6371,
6372,
10460,
10461,
},
["Fontaine de mana"] = {
5677,
10491,
10493,
10494,
24853,
},
["Totem Griffes de pierre (passif)"] = {
5728,
6397,
6398,
6399,
10425,
10426,
},
["Effet Totem Griffes de pierre"] = {
5729,
6393,
6394,
6395,
10423,
10424,
},
["Totem de Griffes de pierre"] = {
5730,
6390,
6391,
6392,
10427,
10428,
},
["Poison de distraction mentale"] = {
5760,
25810,
},
["Peau de pierre"] = {
8072,
8156,
8157,
10403,
10404,
10405,
},
["Camouflage de dryade"] = {
5858,
},
["Explosion de feux follets"] = {
6237,
447582,
447584,
},
["Dissiper Dent-rouge"] = {
6240,
},
["Eclairs en série"] = {
6254,
14200,
15549,
},
["Humus rampant"] = {
6278,
},
["Jet d’acide"] = {
6306,
},
["Poison de scorpide"] = {
6411,
24583,
24586,
24587,
24640,
},
["Totem de lien terrestre passif"] = {
6474,
},
["Totem Sentinelle"] = {
6495,
},
["Phase terminée Passif"] = {
6523,
},
["Poison du surveillant"] = {
6531,
},
["Nuage d'éclairs"] = {
6535,
8293,
19513,
22946,
23105,
24683,
25033,
26550,
},
["Affaiblissement"] = {
6558,
},
["Coup décisif"] = {
457191,
457612,
},
["Vengeance"] = {
8602,
25164,
25790,
26331,
27650,
},
["Malédiction de Jin’Zil"] = {
6584,
},
["Poison à effet rapide"] = {
6647,
},
["Silence"] = {
6726,
8988,
12528,
18327,
22666,
23207,
26069,
27559,
29943,
30225,
1214273,
1224125,
1304401,
},
["Linceul de vents"] = {
6728,
15535,
23103,
25189,
},
["Furie sanguinaire"] = {
6742,
16170,
21049,
23951,
24185,
27689,
468408,
1222564,
},
["Poison faible"] = {
6751,
},
["Toxine de Limace"] = {
6814,
},
["Mains couvertes de mousse"] = {
6866,
},
["Mains couvertes de mousse (proc)"] = {
6867,
},
["Chute"] = {
6869,
},
["Pieds couverts de mousse"] = {
6870,
},
["Pieds couverts de mousse (proc)"] = {
6871,
},
["Gelée putride"] = {
6907,
},
["Force de la nature"] = {
6913,
21962,
21963,
21964,
447587,
467079,
469142,
1281778,
},
["Crachat venimeux"] = {
6917,
15664,
16552,
16866,
17158,
23862,
24011,
25053,
25497,
27806,
1271513,
1303309,
},
["Puanteur accablante"] = {
6942,
},
["Force diminuée"] = {
6951,
},
["Force de Frostmane"] = {
6957,
},
["Barrière d’éclairs"] = {
6960,
},
["Bourrasque"] = {
6982,
},
["Flèche de givre"] = {
29501,
},
["Intimidation"] = {
19577,
},
["Bave toxique"] = {
7125,
},
["Protection contre la Nature"] = {
7250,
7251,
7252,
7253,
},
["Nuage de poussière"] = {
7272,
26072,
},
["Foudroyant"] = {
7273,
},
["Limace noire"] = {
7279,
},
["Dard empoisonné"] = {
7357,
1283416,
15656,
25748,
},
["Fiole de poison"] = {
7365,
22335,
},
["Morsure infectieuse"] = {
7367,
16128,
24339,
1290060,
},
["Soigner frère"] = {
7393,
},
["Odeur nauséabonde"] = {
7667,
7668,
},
["Exploser"] = {
28433,
},
["Transformation"] = {
28533,
},
["La sagesse d'Agammagan"] = {
7764,
},
["Coup de Tonnerre"] = {
7803,
},
["Agilité diminuée"] = {
7901,
},
["Morsure fatale"] = {
17170,
},
["Toxine localisée"] = {
7947,
},
["Régénération sauvage"] = {
7948,
9616,
},
["Invocation d'une vipère"] = {
7949,
},
["Crachat toxique"] = {
7951,
19452,
},
["Présage concernant Azrethoc"] = {
7960,
},
["Aura d’épines"] = {
7966,
8148,
1288548,
1330887,
},
["Poison engourdissant"] = {
7992,
14897,
},
["Puissance étourdissante"] = {
7997,
},
["Manteau de suie"] = {
7998,
7999,
},
["Vague de soins inférieurs"] = {
8004,
8008,
8010,
10466,
10467,
10468,
27624,
},
["Tétanos"] = {
8014,
},
["Décrépitude spirituelle"] = {
8016,
},
["Arme Croque-roc"] = {
8017,
8018,
8019,
10399,
16314,
16315,
16316,
461635,
},
["Forme de serpent"] = {
8041,
},
["Horion de terre"] = {
8042,
8044,
8045,
8046,
10412,
10413,
10414,
13281,
13728,
15501,
22885,
23114,
24685,
25025,
26194,
408681,
408683,
408685,
408687,
408688,
408689,
408690,
1220744,
1220746,
1220747,
1220748,
1220749,
1220750,
1220751,
},
["Esprit sain"] = {
8068,
},
["Totem de Peau de pierre"] = {
8071,
8154,
8155,
10406,
10407,
10408,
},
["Totem de Force de la Terre"] = {
8075,
8160,
8161,
10442,
},
["Force de la Terre"] = {
8076,
8162,
8163,
10441,
25362,
},
["Varicelle de silithide"] = {
8137,
},
["Champignon de Mirkfallon"] = {
8138,
},
["Fatigue fièvreuse"] = {
8139,
},
["Totem de Séisme"] = {
8143,
},
["Totem de Séisme (passif)"] = {
8145,
},
["Effet Totem de Séisme"] = {
8146,
},
["Fracas du tonnerre"] = {
8150,
1271522,
},
["Totem de Purification du poison"] = {
8166,
},
["Totem de purification du poison (passif)"] = {
8167,
},
["Effet Totem de purification du poison"] = {
8168,
},
["Totem de Purification des maladies"] = {
8170,
},
["Effet Totem de purification des maladies"] = {
8171,
},
["Totem de purification des maladies (passif)"] = {
8172,
},
["Totem de Glèbe"] = {
8177,
},
["Totem de glèbe"] = {
8178,
},
["Totem de Glèbe (passif)"] = {
8179,
},
["Arme Furie-des-vents"] = {
8232,
8233,
8235,
8236,
10484,
10486,
16361,
16362,
439431,
461636,
},
["Acide corrosif"] = {
8245,
23313,
23314,
},
["Toxine mortelle"] = {
8256,
11539,
},
["Tir empoisonné"] = {
8275,
8806,
1323656,
},
["Défibrilé !"] = {
8338,
},
["Parasite"] = {
8363,
},
["Vent léger"] = {
8385,
},
["Ronces"] = {
8393,
9464,
},
["Fourche d'éclairs"] = {
8435,
11828,
12549,
20299,
22945,
24682,
25034,
},
["Totem Furie-des-vents"] = {
8512,
8515,
10609,
10612,
10613,
10614,
27621,
},
["Souffle foudroyant"] = {
8598,
},
["Peste fièvreuse"] = {
8600,
},
["Poison instantané"] = {
8680,
28428,
},
["Poison instantané II"] = {
8685,
},
["Poison instantané III"] = {
8689,
},
["Poison de distraction mentale II"] = {
8692,
},
["Frénésie impie"] = {
8699,
24672,
27995,
462872,
1303264,
},
["Musc irrésistible"] = {
8713,
8714,
},
["Totem de Grâce aérienne"] = {
8835,
10627,
},
["Grâce aérienne"] = {
8836,
10626,
25360,
},
["Mosshide"] = {
8852,
},
["Rétablissement"] = {
8938,
8939,
8940,
8941,
9750,
9856,
9857,
9858,
16561,
20665,
22373,
22695,
27637,
436937,
436938,
436939,
436940,
436942,
436943,
436944,
436945,
436946,
},
["Invisibilité du rejeton de la faille"] = {
9093,
},
["Le Brave reprend forme humaine"] = {
9192,
},
["Puissance d'attaque %"] = {
9199,
},
["Créer un sapta"] = {
9200,
},
["Le Brave reprend sa forme de poulet"] = {
9220,
},
["Armor Debuff (TEST)"] = {
9234,
},
["Augmente les dégâts de feu de 20"] = {
25065,
},
["Augmente les dégâts de givre de 20"] = {
25066,
},
["Augmente les dégâts d'ombre de 20"] = {
25064,
},
["Augmente les dégâts des sorts de 13"] = {
9342,
},
["Augmente les dégâts des sorts de 14"] = {
9343,
},
["Augmente les dégâts des sorts de 15"] = {
9344,
},
["Augmente les dégâts des sorts de 16"] = {
9345,
},
["Augmente les dégâts des sorts de 18"] = {
9346,
},
["Augmente les dégâts des sorts de 9"] = {
446458,
},
["Cure de Tharnariun 1"] = {
9456,
},
["Limon corrosif"] = {
9459,
9460,
},
["Camouflage d’Onin"] = {
9572,
},
["Potion magique"] = {
9587,
},
["Crachat acide"] = {
9591,
15653,
20657,
20821,
21059,
24334,
25052,
26050,
28969,
450663,
1215757,
},
["Forme d'ours redoutable (passif)"] = {
9635,
},
["Eclairs bondissants"] = {
9654,
},
["Radiation"] = {
9769,
9770,
9798,
21862,
},
["Eclair de radiation"] = {
9771,
},
["Irradié"] = {
9775,
9776,
},
["Toucher de Zanzil"] = {
9991,
},
["Empathie de la pierre"] = {
9930,
},
["Antidote du Toucher de Zanzil"] = {
9999,
},
["Tempête de sable"] = {
446388,
449288,
},
["Maladie du Champignon magenta"] = {
10136,
},
["Infection de Crapaud-bile"] = {
10251,
},
["Décimer"] = {
28374,
},
["Nuage de radiation"] = {
10341,
},
["Arme Croque-roc (passif)"] = {
10400,
15567,
15568,
15569,
16311,
16312,
16313,
},
["Totem de résistance à la Nature"] = {
10595,
10600,
10601,
},
["Ralentissement"] = {
10855,
},
["Connexion perdue"] = {
10856,
},
["Effet Abolir maladie"] = {
10872,
},
["Battement d'aile"] = {
11019,
12882,
},
["Mégavolt"] = {
11082,
},
["Poison instantané IV"] = {
11335,
},
["Poison instantané V"] = {
11336,
},
["Poison instantané VI"] = {
11337,
},
["Poison mortel III"] = {
11353,
},
["Poison mortel IV"] = {
11354,
},
["Don d'Arthas"] = {
11374,
},
["Flèche d'infection"] = {
11397,
},
["Poison de distraction mentale III"] = {
11398,
},
["Toxine mortelle IV"] = {
11469,
},
["Toxine mortelle III"] = {
11470,
},
["Toxine mortelle II"] = {
11471,
},
["Tour de Lordaeron"] = {
11515,
},
["Empoisonnement par radiations"] = {
11638,
},
["Maléfice"] = {
11641,
1283409,
16097,
16707,
16708,
16709,
17172,
18503,
22566,
24053,
450600,
},
["Filet électrifié"] = {
11825,
},
["Barrière statique"] = {
11841,
},
["Fatigue fiévreuse"] = {
11964,
18847,
},
["Jet de vapeur"] = {
11983,
},
["Peste noire"] = {
12038,
18270,
1302767,
},
["Nuée maléfique"] = {
12187,
12188,
12625,
12626,
12627,
16345,
16346,
16577,
24063,
27793,
28153,
28156,
28358,
28361,
28362,
1325571,
1325573,
},
["Epine infectieuse"] = {
12245,
12246,
},
["Poison virulent"] = {
12251,
16427,
22412,
},
["Jet de rets"] = {
29484,
},
["Acide d'Hakkar"] = {
12280,
},
["Souffle d'acide"] = {
12533,
12884,
12891,
24839,
},
["Idées claires"] = {
16870,
457342,
467735,
},
["Eclat d'Afrasa"] = {
12732,
},
["Nuage d’essence enchaînée"] = {
1300240,
1318807,
},
["Léthargie profonde"] = {
437301,
437324,
437410,
437424,
450091,
450092,
1230545,
},
["Croissance"] = {
1277018,
1300087,
},
["Aspect de la meute"] = {
13159,
},
["Aspect de la bête"] = {
13161,
1299445,
1299446,
1299447,
},
["Aspect du singe"] = {
13163,
},
["Aspect du faucon"] = {
13165,
14318,
14319,
14320,
14321,
14322,
},
["Poison douloureux"] = {
13218,
13222,
13223,
13224,
},
["Canalisation de la nature"] = {
13236,
},
["Augmente les dégâts des sorts de 29"] = {
13881,
461697,
},
["Poison d'affliction"] = {
13884,
},
["Augmente les dégâts des sorts de 23"] = {
14047,
},
["Augmente les dégâts des sorts de 27"] = {
14054,
},
["Augmente les dégâts des sorts de 35"] = {
14055,
},
["Poison de Peau-de-venin"] = {
14108,
14792,
14795,
},
["Poison Pétale-de-sang"] = {
14110,
},
["Augmente les dégâts des sorts de 28"] = {
14127,
},
["Gelée acide"] = {
14147,
},
["Lames dentelées"] = {
1233853,
1233854,
},
["Goudron poisseux"] = {
14178,
14180,
},
["Augmente les dégâts des sorts de 21"] = {
14248,
},
["Augmente les dégâts des sorts de 19"] = {
14254,
},
["Venin de rampant"] = {
14532,
},
["Disjonction"] = {
14533,
},
["Dard acéré"] = {
14534,
},
["Maladie térébrante"] = {
14535,
},
["Enzyme putride"] = {
14539,
},
["Augmente les dégâts des sorts de 30"] = {
14798,
22747,
},
["Augmente les dégâts des sorts de 20"] = {
14799,
},
["Totem de Mur des vents"] = {
15107,
15111,
15112,
},
["Mur des vents"] = {
15108,
15109,
15110,
},
["Frénésie de Windsor"] = {
15167,
},
["Fureur de Ragnaros"] = {
15288,
},
["Sérénade de fleur-de-chant"] = {
15366,
473477,
1304690,
},
["Poison létal"] = {
15475,
},
["Augmente les dégâts des sorts de 22"] = {
15714,
},
["Augmente les dégâts des sorts de 25"] = {
15715,
},
["Souffle de foudre"] = {
15797,
17157,
20535,
20536,
20543,
20627,
20630,
24844,
25008,
25009,
25010,
25011,
25012,
1270197,
},
["Urticaire"] = {
15848,
},
["Limon ralentisseur"] = {
16050,
},
["Maîtrise de la foudre"] = {
16166,
},
["Robustesse des anciens"] = {
16177,
},
["Peste fiévreuse"] = {
16186,
},
["Vague de mana"] = {
16191,
17355,
17360,
1325257,
},
["Souffle d'acide corrosif"] = {
16359,
},
["Brume pestiférée"] = {
16432,
},
["Gelée"] = {
28801,
},
["Traite corrompue"] = {
16472,
},
["Eclair toxique"] = {
16554,
},
["Frappe de la Gargouille"] = {
16564,
16997,
},
["Bile putride"] = {
16573,
},
["Foudre"] = {
16614,
18979,
18980,
23687,
467366,
467827,
467829,
467831,
1213418,
1268650,
1310385,
},
["Emprise de la nature"] = {
16689,
16810,
16811,
16812,
16813,
17329,
460684,
1294111,
},
["Augure de clarté"] = {
16864,
},
["Grâce de la nature"] = {
16886,
},
["Ouragan"] = {
16914,
17401,
17402,
27530,
1278759,
1278965,
1278968,
1289129,
1289130,
1328040,
1328041,
},
["Puissance des arcanes"] = {
17150,
},
["La Tour verte"] = {
17154,
},
["Bave de Ver"] = {
17197,
},
["Augmente les dégâts des sorts de 43"] = {
17280,
},
["Baiser de l'araignée"] = {
17332,
17333,
},
["Augmente les dégâts des sorts de 32"] = {
17367,
},
["Augmente les dégâts des sorts de 44"] = {
17493,
},
["Explosion morbide"] = {
1302497,
},
["Pétrification"] = {
435195,
470108,
},
["Eclairs de Ramstein"] = {
17668,
17669,
},
["Acide mortel"] = {
17686,
17688,
},
["Pandémie"] = {
17689,
17690,
},
["Eruption"] = {
29371,
30244,
},
["Malédiction du sot"] = {
17734,
},
["Maladie"] = {
17739,
},
["Nuage pestilentiel"] = {
17742,
},
["Crachat infectieux"] = {
17745,
},
["Coût en mana réduit - Nature"] = {
17913,
},
["Augmente les dégâts des sorts de 26"] = {
18049,
},
["Augmente les dégâts des sorts de 33"] = {
18050,
},
["Augmente les dégâts des sorts de 34"] = {
18052,
},
["Augmente les dégâts des sorts de 36"] = {
18053,
},
["Augmente les dégâts des sorts de 37"] = {
18054,
},
["Augmente les dégâts des sorts de 39"] = {
18055,
},
["Augmente les dégâts des sorts de 40"] = {
18056,
},
["Augmente les dégâts des sorts de 41"] = {
18057,
},
["Augmente les dégâts des sorts de 42"] = {
18058,
},
["Hâte 10"] = {
18065,
},
["Champ statique"] = {
18147,
18148,
28135,
},
["Forme d'ours"] = {
18309,
27543,
},
["Frappe des ailes"] = {
442623,
443766,
443793,
},
["Prompte guérison"] = {
18562,
},
["Rétablissement fongique"] = {
18764,
},
["Poison atal'ai"] = {
18949,
},
["Soigner à la mort"] = {
18983,
},
["Eclair de tempête"] = {
19136,
},
["Crachat d'Acide corrosif"] = {
19463,
21047,
},
["Poison de l'esprit"] = {
19469,
},
["Apprivoise un Ours Griffeglace"] = {
19597,
},
["Guérison du familier améliorée"] = {
24406,
},
["Engagement spirituel"] = {
19578,
24529,
1310725,
},
["Effet de la peste"] = {
19594,
26557,
},
["Apprivoise un Grand sanglier des rochers"] = {
19677,
},
["Apprivoise un léopard des neiges"] = {
19676,
},
["Apprivoise un trotteur des plaines adulte"] = {
19678,
},
["Apprivoise un Traqueur des prairies"] = {
19679,
},
["Apprivoise un rapace"] = {
19680,
},
["Apprivoise un Sanglier tacheté redoutable"] = {
19681,
},
["Apprivoise un Clampant de l'écume"] = {
19682,
},
["Apprivoise un scorpide blindé"] = {
19683,
},
["Apprivoise une Rôdeuse Tissebois"] = {
19684,
},
["Apprivoise un Rôdeur sabre-de-nuit"] = {
19685,
},
["Apprivoise un Hurleur Strigid"] = {
19686,
},
["Invocation d'un élémentaire de terre"] = {
19704,
},
["Miasme aquatique"] = {
19727,
},
["Lance de flammes"] = {
461047,
},
["Tir tranquillisant"] = {
1218134,
},
["Apaisement des draconiens"] = {
19872,
},
["Aspect de la nature"] = {
20043,
20190,
},
["Renaissance"] = {
20484,
20739,
20742,
20747,
20748,
},
["Peste progressive"] = {
20512,
},
["Conduit statique"] = {
20542,
},
["Réincarnation"] = {
20608,
21169,
27740,
},
["Crachat de venin corrosif"] = {
20629,
},
["Ecorce"] = {
20655,
22812,
},
["Souffle d'Acide corrosif"] = {
20667,
},
["Somnambulisme"] = {
20668,
446733,
},
["Météores"] = {
457844,
457847,
458684,
},
["Vitalité"] = {
20885,
20969,
21109,
21168,
21345,
21346,
21347,
21348,
21349,
21350,
21587,
21588,
21589,
21590,
21592,
21593,
21594,
21595,
21596,
21597,
21598,
21599,
21600,
21601,
21602,
21603,
21604,
21605,
21606,
21607,
21608,
21609,
21610,
21611,
21612,
21613,
21614,
21615,
21616,
21617,
23210,
461696,
469499,
},
["Augmente les dégâts des sorts de 20 (morts-vivants)"] = {
21010,
},
["Augmente les dégâts des sorts de 14 (démons)"] = {
21011,
},
["Etincelle"] = {
21027,
},
["Souffle putride"] = {
21062,
},
["Eclair de poison"] = {
21067,
21971,
22937,
25424,
25811,
26052,
26601,
},
["Larve de Gelée"] = {
21069,
},
["Nuage nauséabond"] = {
21070,
},
["Forme d'ours (passif2)"] = {
21178,
},
["Battement d'aile du gryphon"] = {
21189,
},
["Nuage de spores"] = {
21547,
22948,
24871,
1213169,
1290054,
},
["Salve toxique"] = {
21687,
25812,
},
["Volée d'épines"] = {
21748,
21749,
},
["Tranquillité distordue"] = {
21793,
447548,
},
["Champ de poussière"] = {
21868,
},
["Critique de Nature augmenté"] = {
21870,
},
["Champ dévasté"] = {
21909,
},
["Corrompt les Forces de la nature"] = {
21968,
},
["Tornade"] = {
21990,
},
["Lame-tonnerre"] = {
27648,
468157,
},
["Pouvoir d'espèce : Vert"] = {
22289,
22561,
},
["Remous"] = {
408521,
1239242,
1239243,
},
["Horion empoisonné"] = {
22595,
22638,
24112,
25993,
28741,
1312870,
},
["Disque de force réactif"] = {
22600,
22619,
},
["Amollir"] = {
1230200,
},
["Flétrissement"] = {
22662,
1288560,
},
["Peau durcie"] = {
22693,
},
["Spores asphyxiantes"] = {
22802,
},
["Férocité de Fengus"] = {
22817,
1304759,
},
["Détermination de Mol'dar"] = {
22818,
},
["Jugeote de Slip'kik"] = {
22820,
},
["Spores de crochebois"] = {
22821,
},
["Arcanum de focalisation"] = {
22843,
},
["Augmente les dégâts des sorts de 35 (morts-vivants)"] = {
22849,
},
["Peste"] = {
22997,
26556,
},
["Larmes du Cherchevent"] = {
23011,
},
["Défibrillé !"] = {
23055,
},
["Peste bouillonnante"] = {
23072,
},
["Porte de la mort"] = {
23127,
},
["Affliction de l'espèce : vert"] = {
23169,
},
["Baiser de la Tentatrice"] = {
23205,
},
["Augmente les dégâts des sorts de 57"] = {
23213,
},
["Traumatisme de l'aiguillon"] = {
23299,
},
["Copie de Charge électrostatique"] = {
23306,
},
["Cours d'apprivoisement"] = {
23356,
},
["Totem de Peau de pierre corrompu"] = {
23420,
},
["Totem Furie-des-vents corrompu"] = {
23423,
414691,
414730,
414739,
},
["Défaillance du transporteur"] = {
23444,
23456,
23457,
},
["Jumeau maléfique"] = {
23445,
},
["Néant distordu"] = {
23683,
},
["Dégâts des sorts augm. de 84"] = {
23728,
},
["Dégâts des sorts augm. de 64"] = {
23730,
},
["Dégâts des sorts augm. de 56"] = {
23732,
},
["Flétrir"] = {
23772,
},
["Santé mentale affaiblie"] = {
23773,
},
["Choc systémique"] = {
23774,
},
["Stoneclaw Totem TEST"] = {
23789,
},
["Stoneclaw Totem Effect TEST"] = {
23790,
},
["Stoneclaw Totem Passive TEST"] = {
23792,
},
["Venoxis se transforme"] = {
23849,
},
["Revitalise"] = {
23863,
23864,
},
["Serpent parasite"] = {
23865,
23867,
468473,
468474,
},
["Invocation d'un serpent parasite"] = {
23866,
},
["Augmente les dégâts des sorts de 71"] = {
23929,
},
["Transformation de Jeklik"] = {
23966,
},
["Poison tranquilisant"] = {
24002,
24003,
},
["Décoction instable"] = {
1233849,
1233852,
},
["Transformation de Mar'li"] = {
24084,
},
["Salve d'éclairs de poison"] = {
24099,
25991,
28796,
},
["Racines d'herbe-fouet"] = {
24152,
},
["Transformation de Thekal"] = {
24169,
},
["Piège d'herbes-fouet"] = {
24170,
},
["Transformation d'Arlokk"] = {
24190,
},
["Augmente les dégâts des sorts 47"] = {
24196,
},
["Augmente les dégâts des sorts 840"] = {
24243,
},
["Abeilles tueuses !"] = {
24265,
},
["Invocation de nuage empoisonné"] = {
24319,
1215091,
},
["Sang empoisonné"] = {
24320,
24321,
26744,
},
["Siphon de sang"] = {
24323,
},
["Piqûre de wyverne"] = {
24335,
24336,
26180,
26233,
1215753,
},
["Flasque de diamant"] = {
24427,
},
["Augmente les dégâts des sorts de 24"] = {
24595,
},
["Venin enivrant"] = {
24596,
1233883,
},
["Aspect de Mar'li"] = {
24686,
},
["Aspect de Venoxis"] = {
24688,
},
["Débiliter"] = {
24725,
1288447,
1293874,
1307882,
},
["Brume onirique"] = {
24779,
24781,
367720,
367721,
367724,
367728,
446274,
446275,
449879,
},
["Invocation d'esprit de druide dément"] = {
24795,
24796,
},
["Brouillard humide"] = {
24813,
24814,
},
["Souffle nauséabond"] = {
24818,
1213170,
1216479,
1216480,
1216481,
1216482,
1216483,
1216484,
1216485,
1216486,
1216487,
},
["Vague de foudre"] = {
24819,
},
["Forme de sélénien (passif)"] = {
24905,
443359,
},
["Aura de sélénien"] = {
24907,
},
["Piège puant"] = {
24918,
},
["Nauséeux"] = {
24919,
},
["Totem des esprits"] = {
25000,
25001,
},
["Marque de la nature"] = {
25040,
25041,
25042,
},
["Aura de la nature"] = {
25044,
},
["Courant ascendant"] = {
25060,
},
["Réflexes du cobra"] = {
25076,
},
["Maîtrise de l'eau"] = {
25102,
},
["Augmente les dégâts des sorts de 8."] = {
25109,
},
["Augmente les dégâts des sorts de 16."] = {
25110,
},
["Augmente les dégâts des sorts de 24."] = {
25111,
},
["Augmente les dégâts des sorts de 36 et donne 1% de chances de coup critique"] = {
25113,
},
["Aura dégoûtante du Suinteux"] = {
25163,
},
["Sensibilité à la Nature"] = {
25180,
},
["Sensibilité aux Arcanes"] = {
25181,
},
["Démangeaison"] = {
25185,
26077,
},
["Catalyseur de la Ruche'Zara"] = {
25187,
},
["Charge de l'aiguillonneur"] = {
25190,
25191,
26081,
26082,
},
["Frog Self (TEST)"] = {
25199,
},
["Crachat d'abomination"] = {
25262,
},
["Poison mortel V"] = {
25349,
},
["Copie de Poison mortel IV"] = {
25348,
},
["Consumer"] = {
25371,
25373,
25374,
25410,
26196,
442299,
},
["Crachat"] = {
25383,
},
["Grondement du tonnerre"] = {
25599,
},
["Piège de sable"] = {
25656,
},
["Nourrir"] = {
408247,
},
["Jet de l'aiguillonneur"] = {
25749,
},
["Vapeurs toxiques"] = {
25786,
},
["Sables étouffants"] = {
25838,
},
["Rejoindre Viscidus"] = {
25896,
},
["Tranquillité de l'air"] = {
25909,
},
["Toxine"] = {
25989,
26575,
},
["Poison nauséabond"] = {
26053,
1215752,
1233901,
},
["Catalyseur de Vekniss"] = {
26078,
},
["Grondeterre"] = {
26090,
26187,
26188,
1264455,
},
["Secousse"] = {
26093,
},
["Rupture du sol"] = {
26478,
371049,
},
["Explosion de sable"] = {
26102,
},
["Courroux de l'implorateur des tempêtes"] = {
26121,
},
["Réponse à l'Enigme"] = {
26129,
},
["Bonus au Jugement du Vengeur"] = {
26130,
},
["Bonus au Bouclier de mana des secrets scellés"] = {
26131,
},
["Rayon accablant"] = {
26134,
341722,
370179,
},
["Tenue de combat de justice éternelle"] = {
26135,
},
["Augmente les dégâts des sorts de 53"] = {
26142,
},
["Augmente les dégâts des sorts de 59"] = {
26155,
},
["Augmente les dégâts des sorts de 60"] = {
26158,
},
["Fouir"] = {
26382,
},
["Acide digestif"] = {
26220,
26476,
26479,
},
["Morsure de la veuve"] = {
26226,
},
["Augmente les dégâts des sorts de 68"] = {
26227,
},
["Augmente les dégâts des sorts de 72"] = {
26395,
},
["Pluie d'acide"] = {
26419,
},
["Horion explosif"] = {
26458,
},
["Augmente les dégâts des sorts de 80"] = {
26459,
},
["Augmente les dégâts des sorts de 76"] = {
26460,
},
["Bouclier persistant"] = {
26470,
},
["Annuler"] = {
26552,
468078,
},
["Invocation d'une gelée toxique"] = {
26577,
26584,
},
["Invocation d'un nuage empoisonné"] = {
26590,
},
["Symboles de vie interminable"] = {
26976,
},
["Vomi bilieux"] = {
27807,
469537,
},
["Faire détoner mana"] = {
27819,
},
["Détonation de mana"] = {
27820,
},
["Bouffée de maladie"] = {
27891,
469548,
},
["Cracher"] = {
27919,
},
["Charge positive"] = {
28059,
28062,
29659,
370835,
370852,
},
["Charge négative"] = {
28084,
28085,
29660,
370836,
370854,
},
["Changement de polarité"] = {
28089,
},
["Chaîne de Stalagg"] = {
28096,
},
["Chaîne de Tesla"] = {
28108,
},
["Chaîne de Feugen"] = {
28111,
},
["Flash"] = {
28127,
},
["Flot de gelée"] = {
28137,
},
["Augmente les dégâts des sorts de 150"] = {
28141,
},
["Projection de gelée"] = {
28157,
},
["Garde sauvage"] = {
28162,
},
["Garde-glace"] = {
28164,
},
["Ombregarde"] = {
28166,
},
["Augmente les dégâts des sorts de 46"] = {
28264,
},
["Totem de foudre"] = {
28294,
28297,
},
["Foudre en boule"] = {
28299,
},
["Copie de Vague de soins"] = {
28304,
},
["Trait de gelée"] = {
28311,
32309,
},
["Tir de gelée"] = {
28318,
},
["Nuage d'embaumement"] = {
28322,
},
["Copie de Nuée maléfique"] = {
28356,
28357,
},
["Augmente les dégâts des sorts de 49"] = {
28360,
1214378,
},
["Gaz"] = {
28369,
30075,
},
["Gaz toxique"] = {
28370,
30074,
418442,
},
["Charge empoisonnée"] = {
28431,
},
["Augmente les dégâts des sorts de 132"] = {
28530,
},
["Entoilage"] = {
28622,
},
["Augmente les dégâts des sorts de 85"] = {
28687,
},
["Augmente les dégâts des sorts de 95"] = {
28693,
},
["Etreinte de la veuve"] = {
28797,
},
["Marcherêve"] = {
437416,
437418,
},
["Bénédiction de la griffe"] = {
28750,
},
["Augmente les dégâts des sorts de 51"] = {
28767,
},
["Poison nécrotique"] = {
28776,
1291932,
},
["Nuée de sauterelles"] = {
28786,
},
["Augmente les dégâts des sorts de 126"] = {
28792,
},
["Puissance totémique"] = {
28824,
28825,
28826,
28827,
1220683,
1220684,
1220685,
1220686,
},
["Augmente les dégâts des sorts de 113"] = {
28841,
},
["Augmente de 26 les dégâts des sorts infligés aux morts-vivants"] = {
28876,
},
["Augmente les dégâts des sorts de 58 (morts-vivants)"] = {
28890,
},
["Décharge électrique"] = {
29151,
1220535,
},
["Innervation"] = {
29166,
456195,
},
["Copie de Salve d'éclairs de poison"] = {
29169,
},
["Grâce guérisseuse"] = {
467204,
},
["Copie de transfert"] = {
29207,
},
["Floraison fongique"] = {
370337,
},
["Salve d'acide"] = {
29325,
},
["Appel de tous les croq'zombies"] = {
29681,
29682,
},
["Aura de poison"] = {
29865,
},
["Fièvre de décrépitude"] = {
29998,
1235327,
},
["Jet de poison"] = {
30043,
},
["Explosion de gelée"] = {
30109,
},
["Spores mutées"] = {
30110,
30111,
},
["Morsure putride"] = {
30113,
},
["Copie de Augmente les dégâts des sorts de 23"] = {
30776,
},
["Augmente les dégâts des sorts de 23 - Magistère"] = {
30777,
},
["Augmente les dégâts des sorts de 23 - Brume-funeste"] = {
30778,
},
["Augmente les dégâts des sorts de 23 - Dévot"] = {
30779,
},
["Augmente les dégâts des sorts de 23 - Éléments"] = {
30780,
},
["Bénédiction de la nature"] = {
1315427,
},
["QATest +1000 Spell Dmg"] = {
31750,
},
["Aspect de la vipère"] = {
34074,
415424,
},
["Rappel totémique"] = {
36936,
39104,
1323420,
},
["Vous êtes un zombie !"] = {
43869,
},
["Mort de zombie"] = {
61454,
},
["Appel des éléments"] = {
66842,
},
["Appel des ancêtres"] = {
66843,
},
["Appel des esprits"] = {
66844,
},
["Flacon de diamant"] = {
363880,
},
["Electricité statique"] = {
366305,
366541,
369292,
},
["Décharge électrostatique"] = {
366315,
366645,
},
["[DNT] Static Pulse"] = {
366720,
},
["Souffle d’émeraude"] = {
366966,
366967,
366969,
366970,
},
["Branchement défectueux"] = {
367476,
367507,
368000,
368003,
368130,
368136,
},
["Souffle onirique"] = {
367884,
367886,
367887,
367888,
367897,
},
["Éclair bondissant"] = {
368238,
368261,
},
["Ronces du Cauchemar"] = {
368324,
368329,
},
["Pulsation de foudre"] = {
368615,
368616,
},
["[DNT] Firemaw Cosmetic Electricity"] = {
368720,
},
["[DNT] Faulty Wiring"] = {
368716,
},
["Surcharge statique"] = {
368724,
},
["Pourriture illusoire"] = {
370100,
},
["Éclair"] = {
1283421,
370156,
408439,
408440,
408441,
408442,
408443,
408472,
408473,
408474,
408475,
408477,
411282,
411284,
434838,
450602,
466740,
469372,
1244981,
1247998,
1248152,
1271521,
1292879,
},
["Masque funéraire"] = {
370436,
},
["Trait du chaos"] = {
403629,
},
["Précipitations torrentielles"] = {
404433,
405953,
429984,
},
["Immobilisation"] = {
1312340,
},
["Fourche d’éclairs"] = {
407653,
407667,
407720,
407736,
407745,
},
["Frappe féroce"] = {
407973,
},
["Croissance sauvage"] = {
408120,
1238214,
1238215,
},
["Fleur de vie"] = {
408124,
408245,
},
["Éclipse"] = {
408255,
441260,
},
["Fureur de la nature"] = {
466436,
},
["Surcharge de foudre"] = {
408438,
},
["Chaîne d’éclairs"] = {
408479,
1283681,
408481,
408482,
408484,
429825,
446338,
450601,
465700,
468670,
1213477,
1244396,
1245324,
1257106,
1269904,
1270201,
1303551,
1321196,
1328034,
1291380,
1310513,
},
["Arme du Maelström"] = {
408498,
},
["Bouclier d’eau"] = {
408510,
408511,
},
["Voie de la terre"] = {
408531,
408680,
},
["Esprit de l’alpha"] = {
408696,
},
["Soutien ancestral"] = {
409324,
409333,
409337,
},
["Tir de la chimère"] = {
409433,
},
["Tir de la chimère – Serpent"] = {
409493,
436393,
436394,
436395,
},
["Tir de la chimère – Vipère"] = {
409494,
},
["Tir de la chimère – Scorpide"] = {
409495,
},
["Cœur de lion"] = {
409583,
},
["Fureur de Hurlorage"] = {
414800,
},
["Venin d’araignée"] = {
410140,
},
["Défense sauvage"] = {
410144,
},
["Infection nécrotique"] = {
410163,
},
["Apprivoiser une bête"] = {
411624,
411631,
469277,
469301,
469306,
},
["Graine de vie"] = {
414680,
414683,
},
["Éclat solaire"] = {
414684,
414687,
414689,
},
["Esprit endormi"] = {
414722,
},
["Totem de bouclier de foudre corrompu"] = {
414760,
414763,
414783,
},
["Summon Lightning VFX"] = {
415093,
},
["Cohérence"] = {
415096,
},
["Dextérité mentale"] = {
415144,
},
["Pluie guérisseuse"] = {
415236,
415240,
415242,
},
["Viveterre"] = {
415292,
},
["Efflorescence"] = {
417146,
417147,
417148,
},
["Lèpre envahissante"] = {
418441,
},
["En route"] = {
420543,
},
["Lance de foudre"] = {
420684,
},
["Main gauche"] = {
462752,
},
["Éveil ancestral"] = {
425858,
425861,
425864,
},
["Totem de leurre"] = {
425874,
425876,
436390,
436391,
},
["Inspiration martiale"] = {
426811,
434446,
},
["Génie du champ de bataille"] = {
427086,
427087,
427088,
427116,
427117,
427118,
427119,
427120,
427121,
},
["Maître de guerre suprême"] = {
427089,
427090,
427091,
},
["S03 – Évènement JcJ d’Ashenvale – Bonus de zone de chef – Contrôle de niveau de puissance (Alliance)"] = {
427123,
},
["Corrosion"] = {
427625,
},
["Invocation de gouttelettes corrosives"] = {
428700,
},
["Instabilité élémentaire"] = {
428710,
428761,
429543,
},
["Écorce"] = {
428713,
},
["Bassin corrosif"] = {
428732,
},
["S03 – Évènement JcJ d’Ashenvale – Mort de chef de l’Alliance"] = {
429432,
434436,
434698,
},
["S03 – Évènement JcJ d’Ashenvale – Mort de chef de la Horde"] = {
429436,
434435,
},
["Raz-de-marée"] = {
432041,
},
["Tonnerre grondant"] = {
432129,
452154,
},
["Honneur des voleurs"] = {
432266,
},
["Arc statique"] = {
433251,
442222,
442223,
442225,
442241,
},
["Jaillissement torrentiel"] = {
433254,
},
["L’arrivée de la tempête"] = {
433354,
433559,
},
["Pulsation magnétique"] = {
433355,
433359,
433363,
433368,
460773,
461156,
461188,
1253371,
},
["Protocole de discombobulation"] = {
433398,
},
["Brûlure de radiation"] = {
433546,
},
["Nuage irradié"] = {
434165,
434167,
434168,
434948,
},
["Nuage d’éclairs"] = {
434223,
466738,
467280,
470836,
470866,
1269323,
1301404,
},
["Poison mortel II"] = {
434313,
},
["Poison mortel III"] = {
434314,
},
["Poison mortel IV"] = {
434315,
},
["Poison mortel V"] = {
434316,
},
["Invocation de masse visqueuse irradiée"] = {
434358,
434370,
434371,
434372,
434762,
},
["Émission toxique"] = {
434398,
434399,
},
["Mal des rayons"] = {
434724,
438727,
},
["Rayonnement ambiant"] = {
434725,
434927,
},
["Vigueur toxique"] = {
434941,
},
["Démantèlement"] = {
435467,
439164,
442206,
},
["Bombe à radiations puissante"] = {
443813,
},
["Radiation ?"] = {
436059,
},
["Tempête de sang"] = {
436413,
},
["Âme de Stromgarde"] = {
436443,
},
["Consommer"] = {
437764,
},
["Enchaînement écorce-sang"] = {
436481,
},
["Protocole de défense : bye-bye"] = {
436534,
},
["Câble endommagé"] = {
436825,
436827,
},
["Bêlement binaire"] = {
436828,
},
["Cape statique"] = {
436829,
436830,
436831,
},
["Souffle corrosif"] = {
437353,
1294601,
},
["Poison léthargique"] = {
437390,
437425,
},
["Vol de charognards"] = {
460758,
460761,
460762,
460763,
},
["Revigoration"] = {
437999,
},
["Réseau électrique"] = {
438032,
438078,
438079,
439822,
439823,
439824,
439826,
440636,
440637,
440638,
440639,
440640,
440641,
440642,
440643,
},
["Fléchette empoisonnée"] = {
438089,
1263989,
},
["Dévorer"] = {
438101,
447037,
448824,
},
["Gaz nauséabond"] = {
438130,
438136,
446925,
},
["Chassie"] = {
438142,
},
["Épines"] = {
438294,
438326,
1213834,
1236308,
1291338,
},
["Marteau dangereux"] = {
438726,
439342,
439343,
},
["Bombe radioactive"] = {
438730,
439672,
441282,
},
["Ventilation toxique"] = {
438732,
440471,
441455,
},
["Haute tension !"] = {
438735,
440486,
440656,
},
["Poison sébacé"] = {
439471,
},
["Poison ankylosant"] = {
439472,
},
["Poison atrophiant"] = {
439473,
},
["Arbre de vie (passif)"] = {
439734,
},
["Ingéniosité"] = {
1242688,
},
["Poigne de terre"] = {
440574,
},
["Chasse des Esprits"] = {
440609,
},
["Battement d’aile"] = {
442620,
},
["Souffle d’acide"] = {
442622,
},
["Frappe des ailes retardée"] = {
442625,
443827,
443830,
},
["Graine du renouveau"] = {
443678,
},
["Sceau d’émeraude"] = {
443302,
},
["Floraison guérisseuse"] = {
443464,
},
["Rayon de statue"] = {
443540,
},
["Effet de la graine du renouveau"] = {
443631,
},
["Débordement caustique"] = {
443856,
},
["[DNT] Safe zone"] = {
443910,
},
["Rêve lucide"] = {
445158,
445235,
449422,
},
["Tir acide"] = {
445517,
},
["En feu !!"] = {
445555,
},
["Pluie acide"] = {
445571,
445575,
448223,
448246,
},
["Tonneau instable"] = {
445940,
},
["Pleurs de l’ascendance corrompue"] = {
446219,
},
["Éboulement"] = {
446265,
446270,
461463,
461466,
},
["Souffle virulent"] = {
446294,
},
["Rugissement des failles"] = {
446298,
447280,
447282,
447283,
},
["Triple éclair"] = {
446319,
},
["Haut-le-cœur répugnant"] = {
446348,
449203,
},
["Animer la flamme"] = {
446410,
446444,
},
["Lamentation du rêveur"] = {
446468,
},
["Souffle corrompu"] = {
446487,
},
["Propagation de la corruption"] = {
446506,
},
["Tir pestiféré"] = {
446573,
},
["Rêves desséchés"] = {
446639,
},
["Regard attentif"] = {
446703,
},
["Rugissement du bosquet"] = {
446711,
446712,
},
["[DNT] Spawn Nightmare Vines"] = {
447032,
447033,
},
["Accumulation statique"] = {
447267,
},
["Souffle d’acide corrosif"] = {
449869,
},
["Malveillance"] = {
1269624,
},
["Gla’sir"] = {
452424,
453009,
453021,
453028,
},
["Rae’lar"] = {
452430,
},
["Faiblesse dévoilée"] = {
455868,
},
["Frappe décisive"] = {
455987,
455989,
461330,
},
["Piétinement de tonnerre"] = {
455991,
457614,
459290,
469878,
470103,
},
["Choc de croissant"] = {
455994,
457613,
461352,
},
["S03 – Objet – P1 – Chaman – Bonus Élémentaire 4P"] = {
457520,
},
["S03 – Objet – P1 – Chaman – Bonus Élémentaire 6P"] = {
457524,
},
["Croisé"] = {
458112,
},
["Monticule de terre (effet)"] = {
458389,
},
["Éruption"] = {
458399,
},
["Poison occulte I"] = {
458820,
462286,
},
["Bombe de sable"] = {
458979,
458996,
},
["Nova du Néant"] = {
460401,
},
["Larmes corrompues"] = {
460509,
460510,
460512,
460514,
460515,
},
["Explosion de champignon"] = {
460560,
},
["Fouet épineux"] = {
460658,
},
["Toucher guérisseur faible"] = {
1286951,
},
["Flaque de magma"] = {
461140,
},
["Totem de vitalité terrestre"] = {
461300,
},
["Dévastation du Destructeur"] = {
461761,
462160,
462222,
462224,
462225,
462226,
},
["Loi de la nature"] = {
463873,
},
["Vrilles d’air"] = {
466211,
},
["Bassin toxique"] = {
466448,
1215421,
1233911,
1234708,
},
["Vents cycloniques"] = {
466774,
1289941,
},
["Zéphyr"] = {
466870,
},
["Bénédiction de Hethiss"] = {
466903,
466909,
},
["Increase Spell Dam 77"] = {
466938,
},
["Grain"] = {
466987,
472870,
},
["Bénédiction de Hir’eek"] = {
467103,
},
["Bénédiction de Shirvallah"] = {
467127,
},
["Tempête"] = {
467275,
467468,
},
["Increase Spell Dam 86"] = {
467432,
},
["Salve d’éclairs de poison"] = {
467561,
1283313,
467562,
467563,
467566,
1310365,
},
["Fulmination"] = {
467611,
468503,
},
["Pare-foudre"] = {
467810,
},
["Piqûre collatérale"] = {
467826,
},
["Va chercher !"] = {
468027,
},
["Viens ici !"] = {
468195,
468199,
},
["Invocation d’un serpent parasite"] = {
468472,
},
["(DNT) Stop Cast"] = {
468509,
},
["(DNT) Go Cast"] = {
468513,
},
["[DNT] Demitrian Summon"] = {
468710,
},
["Tempête déchaînée"] = {
468782,
},
["Gelée caustique"] = {
468925,
},
["Salve de terre"] = {
469057,
},
["Venin de rejeton"] = {
469132,
},
["Éclair de poison"] = {
469433,
1215888,
1237938,
},
["Idole de focalisation féline"] = {
470270,
},
["Augmente les dégâts des sorts de 36 et 1 % de chances de coup critique"] = {
471402,
},
["Berceuse de fleur-de-chant"] = {
473399,
},
["Bénédiction de Neptulon"] = {
473403,
},
["Immergé"] = {
474126,
},
["Pensées foisonnantes"] = {
474148,
},
["Visions du prophète"] = {
474198,
474214,
},
["Genèse"] = {
1213163,
},
["Résolution du garde de guerre"] = {
1213241,
},
["Malédiction de décomposition"] = {
1213258,
1213259,
},
["Voile terrestre"] = {
1220675,
1220678,
},
["Compagnon du guide"] = {
1213377,
},
["Disque de force réactif syntonisé"] = {
1213964,
},
["Dégâts du sacré augm. de 20"] = {
1213619,
},
["Dégâts des arcanes augm. de 20"] = {
1213625,
},
["Innovation débridée"] = {
1213970,
},
["Augmente les dégâts des sorts de 45 et donne 1 % de chances de coup critique"] = {
1214006,
},
["Invocation d’esprit de druide dément"] = {
1214082,
1214086,
},
["Éclair divergent"] = {
1214440,
},
["Poison occulte II"] = {
1214170,
},
["Idole de santé"] = {
1214290,
},
["Dégâts des sorts augm. de 81"] = {
1214376,
},
["Dégâts des sorts augm. de 50"] = {
1214377,
},
["Dégâts des sorts augm. de 54"] = {
1214379,
},
["Dégâts des sorts augm. de 55"] = {
1214380,
},
["Dégâts des sorts augm. de 61"] = {
1214381,
},
["Dégâts des sorts augm. de 62"] = {
1214382,
},
["Dégâts des sorts augm. de 63"] = {
1214383,
},
["Dégâts des sorts augm. de 65"] = {
1214384,
},
["Dégâts des sorts augm. de 67"] = {
1214385,
},
["Dégâts des sorts augm. de 69"] = {
1214386,
},
["Dégâts des sorts augm. de 70"] = {
1214387,
},
["Dégâts des sorts augm. de 82"] = {
1214388,
},
["Explosion nauséabonde"] = {
1215202,
1220637,
},
["Résistance à la nature"] = {
1215511,
},
["[DNT] Frenzy Ramp"] = {
1215756,
},
["Hunter Pet Healup [DNT]"] = {
1217353,
},
["Éruption de cocon d’œufs"] = {
1218212,
},
["Frénésie enragée"] = {
1218358,
},
["Explosion fongique"] = {
1219166,
},
["(DNT) Proximity Check"] = {
1219289,
1219290,
},
["Augmente les dégâts des sorts de 96"] = {
1219415,
},
["Dégâts des sorts augm. de 106"] = {
1220635,
},
["Dégâts des sorts augm. de 96"] = {
1220666,
},
["Dégâts des sorts augm. de 127"] = {
1220738,
},
["Lien terrestre"] = {
1238289,
},
["Frappe-tempête amélioré"] = {
1238931,
},
["Augmente les dégâts des sorts de 61 (morts-vivants)"] = {
1223795,
},
["Éveil"] = {
1312364,
},
["Énergie démoniaque"] = {
1302191,
},
["Prompte floraison"] = {
1226035,
},
["Régénérant"] = {
1226038,
},
["Récupération sauvage"] = {
1226046,
},
["Éruption solaire"] = {
1226105,
},
["Éruption lunaire"] = {
1226106,
},
["Absolution"] = {
1226500,
},
["Terre prompte"] = {
1227088,
},
["Vagues de soins"] = {
1227108,
},
["Étincelle de vie"] = {
1227160,
},
["Fissure sauvage"] = {
1230123,
},
["Tir enchevêtrant"] = {
1230279,
},
["Grand croisé"] = {
1231126,
},
["Pourriture"] = {
1231261,
},
["Manger la pomme"] = {
1231444,
},
["Poison rapide"] = {
1231579,
},
["Force des flots"] = {
1231585,
},
["Revitalisation"] = {
1232117,
1232119,
},
["Dégâts des sorts augm. de 169"] = {
1232153,
},
["Dégâts des sorts augm. de 157"] = {
1232155,
},
["Dégâts des sorts augm. de 144"] = {
1232157,
},
["Grand Inquisiteur"] = {
1232170,
},
["Dégâts des sorts augm. de 133"] = {
1232188,
},
["Dégâts des sorts augm. de 72"] = {
1232477,
},
["Dégâts des sorts augm. de 74"] = {
1232478,
},
["Dégâts des sorts augm. de 75"] = {
1232479,
},
["Dégâts des sorts augm. de 78"] = {
1232480,
},
["[DNT] Retribution Aura"] = {
1232706,
},
["Foudre et lave"] = {
1233835,
},
["Coagulant toxique"] = {
1233880,
},
["Toxine de vase"] = {
1233884,
},
["Gangrebraises"] = {
1240694,
1240706,
1240707,
1263985,
},
["Malédiction de la moisson"] = {
1242913,
},
["Compétence de minage"] = {
1265945,
1265947,
},
["Compétence d’herboristerie"] = {
1265953,
1265956,
},
["Compétence de dépeçage"] = {
1265955,
1265957,
},
["Détonation cauchemardesque"] = {
1246364,
1246365,
},
["Augmenter les dégâts des sorts de 55"] = {
1248606,
},
["Rafale de vent"] = {
1248802,
1301968,
},
["Postillon gangrené"] = {
1248947,
},
["Fureur des ancêtres"] = {
1249012,
},
["Infection de gangrène persistante"] = {
1249033,
},
["Potion de brume caustique"] = {
1252543,
},
["Potion de brume déroutante"] = {
1252546,
},
["Augmente les dégâts des sorts de 94"] = {
1251890,
},
["Force augmentée 20 – ensemble impérial"] = {
1251984,
},
["Sang envenimé"] = {
1251995,
},
["Agilité augmentée 18 – ensemble impérial"] = {
1251987,
},
["Salve infecte"] = {
1253552,
},
["Souffle fétide"] = {
1253722,
1297653,
},
["Cogner un tambour"] = {
1253916,
1253958,
},
["Ascenseur"] = {
1254021,
},
["Clair"] = {
1254290,
},
["Projection de putois"] = {
1255938,
},
["Frappe-tout"] = {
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
["(DNT) Mushrooms Visual Aura"] = {
1258381,
},
["Marche sur l’air"] = {
1259416,
1308663,
},
["Vue céleste"] = {
1259686,
},
["Bénédiction élémentaire"] = {
1259688,
},
["Eurêka !"] = {
1259812,
1259813,
1259817,
1259821,
1259823,
},
["Pic de vent"] = {
1260576,
},
["Crachat putride"] = {
1263733,
},
["Tranchant venteux"] = {
1263979,
},
["Déflagration sonore"] = {
1264478,
1264479,
1264480,
1264481,
1264482,
},
["Toile"] = {
1265843,
1265878,
1265880,
1265881,
1265883,
},
["Chuterêve"] = {
1269185,
1327341,
},
["Assimilation"] = {
1269532,
},
["Tombeau soyeux"] = {
1269632,
1269767,
1269770,
},
["Tempête de poussière"] = {
1316382,
},
["Courroux cosmique"] = {
1270178,
},
["Agonie ligeracine"] = {
1270260,
},
["Foudre d’émeraude"] = {
1270262,
1296416,
},
["Frappe des vents"] = {
1270400,
},
["Ronces écrasantes"] = {
1270998,
1271000,
1271001,
},
["Poussée d’angoisse"] = {
1271091,
},
["Apprivoiser un vuldrène"] = {
1271102,
},
["Complainte horrible"] = {
1271848,
},
["Agonie frémissante"] = {
1271867,
},
["Cadeau d’Halaan"] = {
1272014,
},
["Bond tempétueux"] = {
1272962,
},
["Appliquer le cataplasme"] = {
1276047,
1311523,
},
["Apprivoiser un sanglier"] = {
1277851,
},
["Loup apprivoisé"] = {
1278060,
},
["Apprivoiser un ours"] = {
1278061,
},
["Apprivoiser un clampant"] = {
1280004,
},
["Apprivoiser un trotteur des trombes"] = {
1280044,
},
["Cristal de canalisation"] = {
1285983,
},
["Vent hurlant"] = {
1286358,
},
["Affliction prismatique"] = {
1286043,
1288607,
},
["Invocation d’un nuage empoisonné"] = {
1287496,
},
["Force de la lune"] = {
1307848,
},
["Floraison"] = {
1288559,
1290041,
1328622,
},
["Faiblesse d’émeraude"] = {
1289126,
},
["Influence d’émeraude"] = {
1289127,
},
["Peau d’écorce"] = {
1289128,
},
["Faiblesse astrale"] = {
1289131,
},
["Influence astrale"] = {
1289132,
},
["Essaim d’insectes massif"] = {
1289133,
},
["Soutien lunaire"] = {
1289134,
1289135,
},
["Soutien féroce"] = {
1289138,
1289139,
},
["Revanche sigmoïde"] = {
1291099,
},
["Venin des rêves"] = {
1291806,
},
["Nova de peste"] = {
1293327,
},
["Malépine"] = {
1293333,
},
["Double vue de Farsen"] = {
1293681,
},
["Poings du pourceau"] = {
1293782,
},
["Lance empoisonnée"] = {
1294189,
},
["Piège de poison"] = {
1295579,
},
["Puissance recyclée"] = {
1297672,
},
["Augmenter les dégâts des sorts – morts-vivants 32"] = {
1298518,
},
["Miasme nauséabond"] = {
1298627,
1298630,
},
["Électrocution."] = {
1299444,
},
["Magnétisation"] = {
1302357,
},
["Électrocuter"] = {
1302717,
1302718,
},
["Photosynthétique"] = {
1302875,
},
["Fuite de mana"] = {
1303505,
},
["Jugeote de Slip’kik"] = {
1304751,
},
["Détermination de Mol’dar"] = {
1304753,
},
["Rempart des saisons perdues"] = {
1306677,
},
["Aura de foudre"] = {
1307008,
1307018,
},
["Marque d’Ala’ro"] = {
1307370,
},
["Volonté de lieur de racines"] = {
1307520,
},
["Prisme de dualité"] = {
1308131,
},
["Lames empoisonnées"] = {
1308474,
},
["Souffle de décomposition"] = {
1315237,
},
["Putréfaction"] = {
1315449,
},
["Explosion de spores"] = {
1315458,
},
["Dégâts sur la durée passifs"] = {
1315859,
},
["Électrocution paralysante"] = {
1315996,
},
["Colère énergique"] = {
1316680,
},
["Broche en runebois parfumé"] = {
1318324,
},
["Chances de toucher avec les sorts de la créature"] = {
1319206,
},
["Hâte de la créature"] = {
1319446,
},
["Vents du désert"] = {
1320580,
},
["Réparation de pierre des vents"] = {
1320965,
},
["Collecte de données"] = {
1320972,
},
["Renvoi des Morts-vivants"] = {
1324543,
1324545,
1324546,
},
["Barrière déterrée"] = {
1324685,
},
["L70 ETC Earthquake"] = {
1325800,
},
["Protection de Noirépine"] = {
1326056,
},
["Piétinement martial"] = {
1327245,
},
["Renvoi du mal"] = {
1328372,
1328373,
1328374,
},
["Arcanum de lien"] = {
1314330,
},
["Saumure"] = {
1282842,
1282843,
1282844,
},
["Germination"] = {
1291515,
1291548,
},
["Spores"] = {
1291516,
},
["Aveuglement."] = {
1291554,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
