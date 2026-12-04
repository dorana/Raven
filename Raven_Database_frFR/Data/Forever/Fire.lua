local _, database = ...
if database.expansion ~= "Forever" or database.spellDataLoaded then return end

local spells = {
["Boule de feu"] = {
1283086,
8400,
8401,
8402,
9053,
9487,
9488,
10148,
10149,
10150,
10151,
11839,
11921,
11985,
12466,
13140,
13375,
14034,
15228,
15242,
15536,
15665,
16101,
16412,
16788,
17290,
18105,
18108,
18392,
19391,
19816,
20420,
20678,
20692,
20714,
20793,
20797,
20808,
20811,
20815,
20823,
21072,
21402,
21549,
22088,
23024,
23411,
24374,
24611,
447546,
1220408,
1231200,
1232762,
1236172,
1244960,
1248131,
1260424,
1261320,
1263473,
1305748,
},
["Bouclier de feu"] = {
134,
2947,
8316,
8317,
11351,
11770,
11771,
11966,
11968,
13376,
13377,
18268,
18968,
19626,
19627,
},
["Bouclier de feu II"] = {
184,
},
["Déclencheur de Marche dans les flammes (DNC)"] = {
269,
},
["Immolation"] = {
348,
4436,
9034,
9275,
11665,
11667,
11668,
11962,
11984,
12742,
12743,
12744,
15505,
15506,
15570,
15661,
15732,
15733,
17883,
18542,
19483,
20153,
20294,
20787,
20800,
20826,
1219389,
1219425,
1222930,
1222931,
1222933,
1235317,
1282590,
},
["Eclair de lave"] = {
15040,
15095,
},
["Résistance au Feu"] = {
15123,
27533,
28765,
},
["Gardien de feu"] = {
8457,
8458,
10223,
10225,
15041,
412214,
412218,
412230,
412231,
412232,
},
["Drain de vie"] = {
462221,
},
["Eclair de feu II"] = {
690,
},
["Eclair de feu"] = {
701,
3110,
7799,
7800,
7801,
7802,
9057,
11762,
11763,
14103,
15592,
15598,
18083,
18186,
18187,
20801,
},
["Flammes infernales"] = {
711,
1949,
11683,
11684,
},
["Bâton de feu"] = {
749,
},
["Bâton de feu II"] = {
753,
},
["Elémentaire de feu"] = {
895,
20564,
},
["Effet Pierre de feu inférieure"] = {
1054,
},
["Eclair de feu III"] = {
1084,
},
["Eclair de feu IV"] = {
1096,
},
["Inferno"] = {
19698,
22699,
364838,
461088,
461111,
1220927,
},
["Flammes infernales II"] = {
1124,
},
["Esprit des arcanes II"] = {
1450,
},
["Esprit des arcanes III"] = {
1451,
},
["Esprit des arcanes IV"] = {
1452,
},
["Esprit des arcanes V"] = {
1453,
},
["Bâton de feu III"] = {
1920,
},
["Bâton de feu IV"] = {
1921,
},
["Bâton de feu V"] = {
1922,
},
["Totem incendiaire"] = {
3599,
6363,
6364,
6365,
10437,
10438,
},
["FIRESTAFF (DND)"] = {
2110,
},
["Choc de flammes"] = {
8422,
8423,
10215,
10216,
11829,
12468,
16102,
16419,
18399,
18818,
20296,
20794,
20813,
20827,
22275,
24612,
30091,
447547,
1279983,
1279985,
1279987,
1279988,
1279989,
1279990,
1314281,
},
["Trait de feu"] = {
8412,
8413,
10197,
10199,
13339,
13340,
13341,
13342,
13374,
14145,
15573,
15574,
16144,
20623,
20679,
20795,
20832,
25028,
400616,
400618,
400619,
400620,
400621,
400622,
400623,
1213317,
},
["Frappe divine"] = {
1231493,
},
["Bouclier de feu III"] = {
2601,
},
["Bouclier de feu IV"] = {
2602,
},
["Damage 100 (TEST)"] = {
2653,
},
["Brûlure"] = {
2948,
8444,
8445,
8446,
10205,
10206,
10207,
13878,
15241,
17195,
17276,
454042,
1227180,
},
["Flammes infernales III"] = {
2951,
},
["Flèche de feu"] = {
3011,
6979,
6980,
20688,
429821,
},
["Effet Bouclier de feu"] = {
3052,
},
["Effet Bouclier de feu II"] = {
3053,
},
["Effet Bouclier de feu III"] = {
3054,
},
["Effet Bouclier de feu IV"] = {
3055,
},
["Kev"] = {
3121,
},
["Sapeur explosion"] = {
3204,
},
["Enflammer"] = {
3261,
412538,
412545,
1234540,
},
["Fouet de flammes"] = {
3356,
18543,
18958,
27655,
462386,
},
["Retour de flammes"] = {
3602,
},
["Attaque"] = {
3606,
6350,
6351,
6352,
10435,
10436,
15037,
22048,
446358,
},
["Bombe du Syndicat"] = {
3718,
},
["Explosion de la bombe de proximité"] = {
3822,
},
["Dynamite grossière"] = {
8333,
9002,
9003,
9004,
9009,
},
["Mouton explosif"] = {
4050,
1236268,
},
["Détonation"] = {
4043,
9435,
11815,
25099,
436694,
1231313,
},
["Boulet de canon"] = {
4170,
},
["Pluie de feu"] = {
4629,
11677,
11678,
11990,
16005,
19474,
19717,
20754,
24669,
28794,
365188,
365196,
369330,
460692,
460698,
460699,
460700,
469990,
1213451,
1282380,
1282381,
1282383,
1282384,
1282385,
},
["Téléportation"] = {
20534,
20618,
},
["Souffle brulant"] = {
5010,
},
["Flammes vives"] = {
5113,
},
["Explosion"] = {
20038,
20476,
27745,
461099,
462401,
465155,
465727,
1220830,
1231607,
},
["Fonte de minerai"] = {
5159,
},
["Auto-explosion"] = {
9575,
},
["Métal en fusion"] = {
5213,
},
["Effet Lame Fanatique"] = {
5263,
},
["Douleur brûlante"] = {
5676,
17919,
17920,
17921,
17922,
17923,
},
["Brûlure de torche"] = {
5679,
},
["Puissance du feu"] = {
11124,
},
["Effet Flammes infernales"] = {
5857,
11681,
11682,
},
["Tir du Canon des mers du sud"] = {
6252,
},
["Lancement de torche"] = {
6257,
},
["Enchantement flamboyant"] = {
6295,
},
["Eclat flamboyant"] = {
6297,
},
["Explosion de flammes"] = {
6305,
7101,
464558,
},
["Explosion polymorphique"] = {
6345,
},
["Feu de l'âme"] = {
6353,
17924,
},
["Création de Pierre de feu"] = {
6366,
17951,
17952,
17953,
},
["Téléportation à Ashcrombe"] = {
6422,
15742,
},
["Mineur squelettique Explosion"] = {
6469,
},
["LeCraft Test Spell"] = {
6560,
},
["Coup décisif"] = {
457191,
457612,
},
["Explosion de chariot"] = {
6636,
},
["Tir perforant"] = {
6685,
},
["Dards de flammes"] = {
6725,
8814,
},
["Silence"] = {
1224125,
},
["Flèche explosive"] = {
15495,
},
["Explosion de tonneau"] = {
7082,
},
["Protection contre le Feu"] = {
7230,
7231,
7232,
7234,
},
["Immolate Cumulative (TEST)"] = {
7288,
},
["Rougeoiement"] = {
1233832,
1233842,
1234862,
1234864,
1236879,
},
["Dynamite des Mortemines"] = {
7395,
},
["Enchantement"] = {
1270781,
},
["Exploser"] = {
25698,
25699,
26059,
},
["Choc de feu"] = {
7712,
7714,
7715,
7716,
7717,
7718,
7719,
436445,
468167,
468169,
},
["Carapace infernale"] = {
7739,
},
["Lame enflammée"] = {
7806,
7807,
7808,
},
["Don de Ragnaros"] = {
7891,
},
["Balle explosive"] = {
7896,
},
["Flammes"] = {
7897,
12796,
15643,
19628,
29115,
1252794,
},
["Chaleur"] = {
7902,
1289378,
},
["Lancer de dynamite"] = {
7978,
1291692,
1236269,
1294260,
},
["Brûlure de zone"] = {
8000,
},
["Arme Langue de feu"] = {
8024,
8027,
8030,
16339,
16341,
16342,
461634,
},
["Arme Langue de feu (proc)"] = {
8026,
8028,
8029,
10445,
},
["Horion de flammes"] = {
8050,
8052,
8053,
10447,
10448,
13729,
15039,
15096,
15616,
16804,
22423,
23038,
1213482,
1222942,
1226963,
1226972,
1245956,
1248000,
},
["Totem de résistance au Givre"] = {
8181,
10478,
10479,
},
["Totem de Magma"] = {
8187,
8190,
10579,
10580,
10581,
10585,
10586,
10587,
},
["Totem de Magma (passif)"] = {
8188,
10582,
10583,
10584,
},
["Totem Langue de feu"] = {
8227,
8230,
8249,
8250,
10521,
10526,
15036,
16387,
},
["Totem Langue de feu (proc)"] = {
8248,
8253,
10523,
16389,
},
["Totem de Jet de Lave"] = {
8264,
8265,
},
["Totem de Jet de Lave (passif)"] = {
8266,
},
["Retour de flammes de Dynamite Ev-Lan"] = {
8332,
23001,
},
["Nova de feu"] = {
8349,
8350,
8351,
8443,
8502,
8503,
8504,
8505,
8506,
8507,
8508,
8509,
11306,
11307,
11308,
11309,
11310,
11311,
11312,
11313,
11969,
11970,
12470,
16079,
16635,
17366,
18432,
20203,
20602,
23462,
26073,
408341,
408342,
408343,
408344,
408345,
408423,
408424,
408426,
408427,
408428,
461702,
1248008,
},
["Ténacité brûlante"] = {
8383,
},
["Grand Retour de flammes d'hydroglycérine"] = {
8510,
},
["Petit Retour de flammes d'hydroglycérine"] = {
8511,
},
["Dynamite"] = {
8800,
},
["Bombe"] = {
8858,
9143,
22334,
1318061,
},
["Souffle de flammes"] = {
8873,
9573,
16390,
16396,
17294,
18435,
20712,
23461,
},
["Défaillance des bottes-fusées"] = {
8893,
},
["Amplifier flammes"] = {
9482,
},
["Flammes incendiaires"] = {
9552,
},
["Rafale de flammes"] = {
9574,
9658,
10452,
16168,
16536,
22433,
22713,
23341,
25651,
25668,
},
["Tour des Défias II"] = {
9773,
},
["Tour des Défias III"] = {
9779,
},
["Autodestruction"] = {
9874,
9879,
},
["Attaque Langue de feu"] = {
10444,
16368,
29469,
29470,
},
["Implosion"] = {
10451,
},
["Pluie de flammes"] = {
10733,
441449,
},
["Brise-âme"] = {
10771,
},
["Flammes du chaos"] = {
10854,
},
["Invocation des braises"] = {
10869,
},
["Invocation d'un serviteur enflammé"] = {
10870,
},
["Crachat de flammes"] = {
11021,
},
["Empressement"] = {
11069,
},
["Ame ardente"] = {
11083,
},
["Jet de flammes"] = {
11100,
},
["Impact"] = {
11103,
12355,
1239832,
},
["Vague explosive"] = {
11113,
1291176,
13019,
13020,
13021,
15091,
15744,
16046,
17145,
17277,
20229,
22424,
23039,
23113,
23331,
25049,
30092,
469161,
1231538,
1235318,
},
["Masse critique"] = {
11115,
},
["Combustion"] = {
11129,
28682,
},
["Explosion pyrotechnique"] = {
11366,
12505,
12522,
12523,
12524,
12525,
12526,
17273,
17274,
18809,
20228,
24995,
434443,
460858,
460860,
1236173,
1236291,
},
["Transformation en Cafard"] = {
11391,
},
["TWEEP"] = {
11481,
},
["Volée de Boules de feu"] = {
11988,
11989,
15243,
15285,
16250,
17203,
22425,
23512,
364895,
},
["Souffle de feu"] = {
12278,
},
["Flamme d'Hakkar"] = {
12354,
},
["Mortier des gobelins"] = {
13238,
},
["Heaume-fusée gobelin"] = {
13821,
},
["Sanglier infernal"] = {
12896,
},
["Effet visuel d'Aura de fumée"] = {
12898,
},
["Fusil-dragon des gobelins"] = {
13184,
13466,
13479,
21833,
21910,
22739,
22741,
27603,
27604,
1236270,
1236271,
},
["Recharger"] = {
13239,
},
["Explosion suite à une défaillance"] = {
13261,
},
["Disfonctionnement"] = {
13319,
},
["Torche"] = {
13381,
13382,
23202,
},
["Jadefeu"] = {
13578,
},
["Résistance - Feu"] = {
13652,
1248239,
},
["Piège d'Immolation"] = {
13795,
14302,
14303,
14304,
14305,
22910,
},
["Piège d’immolation"] = {
13797,
14298,
14299,
14300,
14301,
1213271,
1230613,
1230633,
1230639,
1230807,
},
["Piège explosif"] = {
13812,
13813,
14314,
14315,
14316,
14317,
},
["Projection de magma"] = {
13879,
13880,
23378,
23379,
},
["Invocation d'un rejeton de Bael'Gar"] = {
13895,
},
["Arme flamboyante"] = {
13897,
},
["Tempête de feu"] = {
13899,
},
["Explosion féerique"] = {
13900,
15668,
},
["Goudron brûlant"] = {
14796,
14797,
},
["Flammes sacrées"] = {
17140,
17141,
17142,
18165,
18167,
23860,
},
["Totem de brûlure"] = {
15038,
},
["Marque des flammes"] = {
15128,
25050,
1331324,
},
["Goutte de flammes"] = {
15529,
15538,
},
["Canon à flammes"] = {
15575,
},
["Avatar des Flammes"] = {
15636,
},
["Visuel Attaque de flammes"] = {
15650,
},
["Effet visuel d'Attaque de flammes"] = {
15651,
},
["Craquement de flammes"] = {
15743,
},
["Totem de Feu lunaire"] = {
15787,
},
["Feu lunaire"] = {
15789,
},
["Chili de souffle de dragon"] = {
15851,
},
["Totem de rafale de flammes"] = {
15867,
},
["Effet visuel d'Immolation passif"] = {
16003,
},
["Malédiction de Brandefeu"] = {
16071,
},
["Cadavre en décomposition ardent"] = {
16146,
},
["Chair ardente"] = {
16147,
},
["Arme langue de feu (proc)"] = {
16343,
16344,
},
["Lave"] = {
16455,
1313252,
},
["Gelée"] = {
16456,
},
["Bombe étourdissante"] = {
16497,
},
["Courroux des flammes"] = {
16560,
461152,
461153,
},
["Flammes de Shahram"] = {
16596,
},
["Cassure des flammes"] = {
16785,
},
["Déflagration"] = {
16805,
1310512,
16806,
19428,
23023,
461048,
461214,
461215,
461216,
461217,
463537,
},
["Fureur cramoisie"] = {
16843,
16844,
},
["Brasier"] = {
23972,
},
["Respiration"] = {
17086,
17087,
17088,
17089,
17090,
17091,
17092,
17093,
17094,
17095,
17097,
18351,
18352,
18353,
18354,
18355,
18356,
18357,
18358,
18359,
18360,
18361,
18564,
18565,
18566,
18567,
18568,
18569,
18570,
18571,
18572,
18573,
18574,
18575,
18576,
18578,
18579,
18580,
18581,
18582,
18583,
18584,
18585,
18586,
18587,
18588,
18589,
18590,
18591,
18592,
18593,
18594,
18595,
18596,
18597,
18598,
18599,
18600,
18601,
18602,
18603,
18604,
18605,
18606,
18607,
18609,
18611,
18612,
18613,
18614,
18615,
18616,
18617,
18618,
18619,
18620,
18621,
18622,
18623,
18624,
18625,
18626,
18627,
18628,
21131,
21132,
21133,
21135,
21136,
21137,
21138,
21139,
22267,
22268,
},
["Tir de canon"] = {
17278,
462361,
1228376,
1228460,
1228463,
1232829,
1233815,
1233834,
1239456,
},
["Vents brûlants"] = {
17293,
},
["Fonte des os"] = {
17445,
},
["Main de Thaurissan"] = {
17492,
},
["Lumière sur Feu"] = {
17667,
},
["Eruption"] = {
17731,
18804,
19497,
20527,
},
["Attaque de Pierre de feu inférieure"] = {
17809,
},
["Coût en mana réduit - Feu"] = {
17904,
},
["Attaque de Pierre de feu"] = {
17933,
},
["Attaque de Pierre de feu supérieure"] = {
17934,
},
["Attaquer de Pierre de feu majeure"] = {
17935,
},
["Effet Pierre de feu"] = {
17936,
},
["Effet Pierre de feu supérieure"] = {
17940,
},
["Effet Pierre de feu majeure"] = {
17942,
},
["Conflagration"] = {
17962,
18930,
18931,
18932,
1293817,
1293818,
},
["Pyroclasme"] = {
18073,
18093,
1293803,
},
["Crépuscule"] = {
467361,
},
["Apocalypse"] = {
18096,
},
["Conséquences"] = {
18118,
},
["Montée d'adrénaline"] = {
18173,
23478,
23619,
23620,
23644,
24701,
},
["Cape de feu"] = {
18374,
},
["Surmultiplicateur"] = {
1308733,
},
["Ombre ardente"] = {
18789,
},
["Diablo"] = {
18874,
},
["Effet de cible Inferno"] = {
18947,
},
["Panda"] = {
19231,
},
["Explosion de Smokey"] = {
19237,
},
["Souffle de lave"] = {
19272,
21333,
444678,
444681,
},
["Flammes de cautérisation"] = {
19366,
},
["Chaleur d'affliction"] = {
19367,
},
["Brûlure d'âme"] = {
19393,
},
["Incinérer"] = {
23308,
23309,
412758,
429838,
462400,
1293812,
1293813,
},
["Crachat de magma"] = {
19449,
19450,
460848,
461144,
461146,
},
["Entraves de magma"] = {
19496,
},
["Cône de feu"] = {
19630,
},
["Fondre armure"] = {
19631,
460890,
},
["Fleur de feu"] = {
19637,
},
["Barrage pyroclaste"] = {
19641,
462395,
},
["Enflammer le mana"] = {
19659,
19665,
},
["Invocation de Ragnaros"] = {
19774,
},
["Inspirer"] = {
19779,
},
["Main de Ragnaros"] = {
19780,
},
["Lance de flammes"] = {
19781,
461139,
461142,
461143,
461189,
1236884,
},
["Annihilation"] = {
19811,
},
["Visuel de Nova de feu"] = {
19823,
},
["Soigne Ragnaros"] = {
19952,
},
["Linceul de flammes"] = {
20019,
20021,
},
["Effet d'explosion de l'orbe"] = {
20037,
},
["Bombe vivante"] = {
20475,
400613,
400614,
461090,
461105,
462402,
465725,
},
["Armageddon"] = {
20479,
461123,
461863,
},
["Eruption massive"] = {
20483,
},
["Chaleur intense"] = {
20532,
20533,
20676,
21155,
1309071,
1309072,
},
["Bombe surprise"] = {
20547,
},
["Trait de magma"] = {
20565,
},
["Colère de Ragnaros"] = {
20566,
},
["Ragnaros (émergé)"] = {
20568,
},
["Flammes très chaudes"] = {
20570,
},
["Anxiété de la séparation"] = {
21095,
23492,
},
["Explosion de lave"] = {
21158,
408490,
408491,
434523,
469320,
1238299,
1238300,
1238373,
1238376,
1326047,
},
["Attaque bombe étourdissante"] = {
21188,
},
["Fonte de l'arme"] = {
21387,
21388,
},
["Fonte de l'armure du Déchiqueteur"] = {
21559,
},
["Fait un feu"] = {
21650,
},
["Bouclier de lave"] = {
21857,
21858,
},
["Testing Totem"] = {
22047,
},
["Testing Totem Passive"] = {
22049,
},
["Terrain brûlant"] = {
22191,
22192,
22193,
22194,
22195,
22196,
22197,
22198,
22199,
22200,
22201,
22202,
},
["Aura de suppression"] = {
22247,
367427,
},
["Pouvoir d'espèce : Rouge"] = {
22284,
22558,
},
["Pouvoir d'espèce : Noir"] = {
22312,
22560,
},
["Aura de flammes"] = {
22436,
},
["Marque de détonation"] = {
22438,
22439,
},
["Flammes grandissantes"] = {
22442,
1275553,
},
["Impact de mine"] = {
22498,
},
["Flamme d'ombre"] = {
22972,
22975,
22976,
22977,
22978,
22979,
22980,
22981,
22982,
22983,
22984,
22985,
22986,
},
["Apo Mekhanes Theos"] = {
22694,
},
["Effet inferno"] = {
22703,
},
["Vulnérabilité au Feu"] = {
22959,
},
["Flammes échauffantes"] = {
23040,
},
["Affliction de l'espèce : rouge"] = {
23155,
23168,
},
["Aura de la chandelle du rituel"] = {
23226,
},
["Enflammer la chair"] = {
23315,
23316,
1234347,
},
["Totem Nova de feu corrompu"] = {
23419,
},
["Défaillance du transporteur"] = {
23449,
},
["Gros dégâts Feu de joie"] = {
23485,
},
["scaler test"] = {
23618,
},
["Lancer Feu liquide"] = {
23970,
},
["Invocation de feu liquide"] = {
23971,
},
["Décoction instable"] = {
24024,
},
["Sang vicié"] = {
460770,
460771,
},
["Météore"] = {
24340,
26558,
28884,
364844,
460883,
462582,
462778,
462779,
462780,
463661,
1231946,
1231947,
1231948,
1231950,
1231951,
1231952,
1231953,
1231969,
1238787,
},
["Gangrefeu"] = {
24530,
},
["Brume onirique"] = {
367723,
},
["Châtiment abyssal"] = {
24803,
},
["Feu infernal"] = {
24826,
},
["Bébé murloc"] = {
24984,
},
["Perturbation de l'esprit"] = {
25002,
},
["Mortier"] = {
25003,
},
["Lancer l'objet noyé dans les cauchemars"] = {
25004,
},
["Activation de la tourelle de mitrailleuse"] = {
25026,
},
["Lance-flammes"] = {
25027,
25029,
1223461,
1223462,
},
["Résistance - Résistance au Feu supérieure"] = {
25068,
},
["Résistance - Résistance à la Nature supérieure"] = {
25069,
},
["Danse du bébé murloc"] = {
25165,
},
["Tombeau de givre"] = {
367718,
},
["Fiery Death DND"] = {
25170,
},
["Sensibilité au Feu"] = {
25177,
},
["Sensibilité au Givre"] = {
25178,
},
["Maîtrise du feu supérieure"] = {
26276,
},
["Malédiction du Seigneur élémentaire"] = {
26977,
},
["Totem Nova de feu"] = {
27623,
},
["Mine périodique"] = {
27999,
},
["Déclencheur de mine"] = {
28000,
},
["Vague de puissance"] = {
415100,
},
["Visuel d'Eclair de Thadius"] = {
28136,
},
["Toucher du Bouteflammes"] = {
28329,
},
["Vengeance du Bouteflammes"] = {
28323,
},
["Bouteflammes - Visuel d'Immolation"] = {
28330,
},
["Flammes de la purification"] = {
28859,
29137,
},
["Feu vertueux"] = {
28882,
1228267,
},
["Maître des éléments"] = {
29074,
},
["Breuvage de feu"] = {
29221,
},
["Souffle de feu de la fête, effet"] = {
29387,
},
["Souffle de feu de la fête, effet (PNJ)"] = {
29403,
},
["Souffle de feu de la fête, conditionnel (PNJ)"] = {
29421,
},
["TEST Scorch"] = {
29515,
},
["Damage Bonfire (DND)"] = {
29831,
},
["Mortier d'épice"] = {
31364,
},
["Mascotte immergée"] = {
42598,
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
["Instabilité volcanique"] = {
1236152,
1236157,
},
["Retombées vivantes"] = {
364820,
364842,
461098,
461103,
},
["Appeler un météore"] = {
364847,
},
["Rain of Fire"] = {
365100,
365128,
},
["Trait de rubis"] = {
366831,
},
["Souffle de rubis"] = {
366907,
366908,
366910,
367840,
},
["Flammes de rubis"] = {
366909,
},
["Feu"] = {
1290047,
},
["Lancer de torche"] = {
1231297,
},
["Gerbe de flammes"] = {
367686,
367688,
367692,
367717,
},
["Trait d’ombreflamme"] = {
367708,
367710,
},
["Tir corrompu"] = {
367890,
},
["Montée d’adrénaline"] = {
367985,
367986,
367987,
368925,
467449,
469261,
},
["Destruction d’engin suppression"] = {
368156,
},
["Marque de flamme"] = {
368520,
},
["Surchauffe"] = {
436743,
},
["Réchauffement"] = {
400624,
400625,
},
["Éclair de givrefeu"] = {
401502,
1237312,
1237313,
},
["Flamme vivante"] = {
401556,
401558,
},
["Protection avancée"] = {
412115,
428738,
},
["Application de chaleur"] = {
401981,
469865,
},
["Trait du chaos"] = {
403629,
},
["Lac de feu"] = {
403650,
},
["Précipitations torrentielles"] = {
405360,
},
["Fouet de lave"] = {
408507,
},
["Ardeur épuisante"] = {
412286,
},
["Puissance des sorts"] = {
412322,
},
["Éclat solaire"] = {
1280669,
},
["Totem de fureur de lave corrompu"] = {
414791,
414900,
414901,
419636,
},
["Fureur de lave corrompue"] = {
414907,
414908,
},
["Dextérité mentale"] = {
415140,
},
["Cauchemar rampant"] = {
420850,
420861,
},
["Tarte malveillante"] = {
421268,
421276,
},
["Accès de rage aveugle"] = {
423253,
},
["Préservation chronostatique"] = {
436516,
436517,
443369,
},
["Vérification des dégâts de feu"] = {
425225,
},
["Enchantements brûlants"] = {
425226,
1213915,
1213916,
},
["Éclair de lave"] = {
425339,
},
["Fourrure emmêlée de graisse"] = {
425893,
},
["Évocation"] = {
426245,
426331,
},
["Flamme"] = {
426311,
},
["Ombreflamme"] = {
426320,
426325,
1219429,
1228049,
},
["Aura d’immolation"] = {
427725,
427726,
461053,
461054,
469357,
1219390,
1234545,
},
["Armure de la fournaise"] = {
428741,
428743,
},
["Trait de bûcher"] = {
428878,
},
["Sacrifice rituel"] = {
432106,
},
["Mésaventure pyromantique"] = {
435205,
},
["Mésaventure pyromantique (absorption de givre)"] = {
435206,
},
["Démantèlement"] = {
435467,
442206,
},
["Impact infernal"] = {
436479,
},
["Protocole de défense : bye-bye"] = {
436534,
},
["Souffle de dracorouage"] = {
436817,
},
["Braises de scories"] = {
436822,
436823,
},
["Vol de charognards"] = {
460759,
460760,
462999,
},
["Invocation : infernal"] = {
437933,
1231906,
1328069,
},
["Présence infernale"] = {
437840,
1231897,
},
["Coup de dracorouage"] = {
438683,
438704,
439154,
},
["Dracorouage"] = {
438710,
440014,
441281,
},
["Bombe incendiaire"] = {
438717,
438718,
438859,
1233955,
1233964,
1233987,
1234039,
1234046,
1234048,
1234055,
1234056,
1234213,
1234214,
1234306,
1234307,
1234354,
1234355,
1234852,
1234856,
1234863,
1234866,
1235703,
},
["Décimation"] = {
440870,
440873,
},
["Marque du chaos"] = {
440895,
},
["Lasso infernal"] = {
1312052,
},
["Gerbe de feu"] = {
445552,
469622,
},
["En feu !!"] = {
445555,
469624,
1234825,
},
["Rêves desséchés"] = {
446639,
},
["Regard incendiaire"] = {
446702,
},
["Bienfait du feu"] = {
453085,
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
},
["Choc de croissant"] = {
455994,
457613,
461352,
},
["Noble"] = {
456400,
},
["Transe de feu"] = {
457558,
},
["Feu de l’âme !"] = {
457643,
},
["Éruption"] = {
461342,
462388,
467194,
467195,
467199,
},
["Tim's Test Fireball"] = {
458819,
},
["Chaleur étouffante"] = {
461346,
},
["Dysfonctionnement du répétiteur"] = {
459164,
},
["Immoler"] = {
460341,
},
["Dévastation du destructeur"] = {
460399,
},
["Nova du Néant"] = {
460401,
},
["Coup de pied kérosène"] = {
462258,
462260,
},
["Couperet du Chaos"] = {
460408,
},
["En feu"] = {
1221325,
},
["Flamboiement"] = {
462482,
462542,
462545,
462547,
},
["Cœur de braise"] = {
462687,
},
["Mur de flamme"] = {
461022,
},
["Explosion violente"] = {
461056,
},
["Entraves brûlantes"] = {
461874,
461875,
461888,
},
["Bassin de feu"] = {
461062,
461798,
461812,
462272,
462273,
462274,
},
["Résistance - Couronnement hydraxien"] = {
461127,
},
["Invocation d’un chien du magma"] = {
461266,
},
["Flaque de magma"] = {
461133,
461140,
},
["Éruption !"] = {
461203,
461205,
462569,
},
["Le Cœur du Magma"] = {
461228,
461230,
},
["Fureur d’ombreflamme"] = {
461252,
},
["S03 – Cœur du Magma – Aura de résistance au feu alternative"] = {
461283,
},
["Totem du feu enragé"] = {
461297,
},
["Éclair de feu"] = {
469370,
},
["Dévastation du Destructeur"] = {
461761,
461773,
462160,
462161,
462222,
462223,
462224,
462225,
462226,
},
["Volée de boules de feu"] = {
462398,
464592,
1222546,
1269457,
},
["Serviteur des flammes et des écailles"] = {
464591,
},
["Blessures flamboyantes"] = {
466195,
},
["Fumée"] = {
466647,
},
["Kris's Test Spell"] = {
467055,
},
["Vide"] = {
467345,
},
["Feu de brousse"] = {
467489,
},
["Attaque vicieuse"] = {
468076,
},
["Salve de feu"] = {
469055,
},
["Salve d’éclairs"] = {
469058,
},
["Trait prismatique"] = {
469059,
},
["Délices diaboliques"] = {
469222,
},
["Souffle flamboyant"] = {
469259,
470016,
470017,
470018,
470026,
},
["[DNT] Magma Charge"] = {
469486,
},
["[DNT] Magma Missile"] = {
469487,
},
["[DNT] Magma Shock"] = {
469489,
},
["Piège de sable explosif"] = {
473496,
},
["Tir explosif"] = {
1213269,
},
["Tranchant d’obsidienne"] = {
1213941,
1214069,
1214115,
},
["Fragment de l’étoile tombée"] = {
1214223,
},
["Résistance au feu"] = {
1215509,
},
["Test de Torche"] = {
1217158,
},
["Chaleur insupportable"] = {
1217775,
1217868,
},
["Flammes tourbillonnantes"] = {
1219387,
1219388,
},
["Attraction des damnés"] = {
1219420,
},
["Souffle du dragon"] = {
1220410,
1220411,
},
["Couronne de flammes"] = {
1220431,
1220441,
1220829,
},
["Toiles brûlantes"] = {
1222097,
},
["Orbe incendiaire"] = {
1222702,
1222709,
1222771,
},
["Déferlante infernale"] = {
1222774,
},
["Impact incendiaire"] = {
1222775,
1222776,
1222777,
},
["Lumière"] = {
1222932,
1222950,
},
["Vestige ardent"] = {
1222938,
1222939,
1222941,
},
["Rocher incendiaire"] = {
1222943,
},
["Rocher en fusion"] = {
1222944,
},
["Restes en fusion"] = {
1222945,
},
["Catastrophe"] = {
1225972,
},
["Cartouche explosive"] = {
1228165,
1228170,
1228339,
1228444,
1228457,
1228467,
1228493,
1237323,
1237324,
},
["Poix ardente"] = {
1228495,
},
["Huile enflammée"] = {
1228503,
1228509,
},
["Flamme vertueuse"] = {
1229226,
},
["Déflagration divine"] = {
1229372,
1229397,
},
["Condamnation à mort"] = {
1229508,
},
["Courroux de la croisade"] = {
1230145,
},
["Faire flamber"] = {
1230242,
},
["Déclin du jour"] = {
1230270,
},
["Effondrement de la cathédrale"] = {
1230509,
1230510,
1230511,
1230512,
1236655,
1236656,
1236675,
},
["Éruption ardente"] = {
1230637,
},
["Flammesang"] = {
1230716,
1230809,
},
["Armements en fusion"] = {
1230990,
1235322,
},
["Assaut imprégné"] = {
1230996,
1235321,
},
["Décomposition en fusion"] = {
1230997,
},
["Vestige en fusion"] = {
1230998,
1231000,
},
["Bassin de lave"] = {
1231133,
1231282,
1231376,
},
["Souffle de wyverne"] = {
1231248,
1231249,
},
["Brandir la torche"] = {
1231293,
},
["En flammes"] = {
1231301,
},
["Traits divins"] = {
1231487,
},
["Marque divine"] = {
1231500,
},
["Point de fusion"] = {
1231561,
},
["Traînée de cendres"] = {
1231618,
1231654,
},
["Flammes du Rouge"] = {
1231625,
},
["Flèches écarlates"] = {
1231669,
},
["Combat au mortier"] = {
1231703,
1231704,
1231707,
1233016,
},
["Souffle terni"] = {
1231993,
},
["Aération ardente"] = {
1232018,
},
["Flamboiement écarlate"] = {
1232097,
1237171,
},
["Ambition"] = {
1232043,
},
["Caladbolg"] = {
1232323,
1232326,
1232718,
},
["Salve rayonnante"] = {
1232761,
},
["Grêlon"] = {
1232764,
},
["Flèche écarlate"] = {
1232840,
},
["Projectiles radieux"] = {
1233078,
1233079,
},
["Torrent de feu"] = {
1233570,
1233571,
1233625,
},
["Emprise écarlate"] = {
1233847,
},
["Gangrebraises"] = {
1240694,
1240707,
},
["Explosion solaire"] = {
1242871,
},
["Frappe ardente"] = {
1243974,
},
["Traits de flamme"] = {
1244896,
},
["Rugissement des flammes"] = {
1245130,
},
["Cellule de carburant instable"] = {
1251362,
},
["Tir accidentel"] = {
1251364,
},
["Séchage"] = {
1251791,
},
["Souffle fétide"] = {
1297653,
},
["Détonation sauvage"] = {
1254518,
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
["Brûler le bâton"] = {
1260464,
},
["Tout brûler"] = {
1260618,
},
["MRN Test Spell"] = {
1265376,
},
["Déferlante de flammes"] = {
1269434,
},
["Afflux d’énergie"] = {
1290510,
1290511,
1290512,
1290513,
},
["Cristal de canalisation"] = {
1285835,
},
["Invocation d’un assistant embrasé"] = {
1291218,
},
["Poudre d’explosion d’hydroglycérine"] = {
1291346,
},
["Incandescence"] = {
1291570,
},
["Rot enflammé"] = {
1291662,
},
["Frappe d’hydre"] = {
1292738,
},
["Flamber"] = {
1293228,
},
["Torture"] = {
1293429,
},
["Victime de torture"] = {
1293451,
},
["Marque démoniaque"] = {
1293696,
1293698,
},
["Lame ardente"] = {
1294269,
},
["Armes embrasées"] = {
1294270,
},
["Explosion ardente"] = {
1294482,
},
["Incinérateur"] = {
1294537,
},
["Robot de livraison de Long-Guet"] = {
1295633,
},
["Éruption de lave"] = {
1297431,
},
["Souffle"] = {
1297588,
},
["Nova explosive"] = {
1298428,
},
["Enflammer l’arme"] = {
1298437,
1298438,
},
["Éclat de rune explosive"] = {
1298856,
1299013,
1299048,
},
["Brûle."] = {
1298896,
},
["Brûlure du givre"] = {
1300130,
},
["Embrasement"] = {
1300782,
},
["Inflammable"] = {
1301928,
},
["Canaliser les flammes"] = {
1302347,
},
["Totem de jet de lave"] = {
1302351,
1302352,
},
["Rempart des saisons perdues"] = {
1306675,
},
["Yjn’raathma, épée du jour sans vent"] = {
1306934,
},
["Défense gauche d’Umbrinoth"] = {
1309321,
},
["Défense droite d’Umbrinoth"] = {
1309323,
},
["Flaque de feu"] = {
1310497,
1326144,
1326146,
},
["Brasier de rénovation"] = {
1314415,
},
["Dégâts sur la durée passifs"] = {
1315859,
},
["Petite bombe"] = {
1318031,
},
["Grosse bombe"] = {
1318068,
},
["Énorme bombe"] = {
1318121,
},
["Chances de toucher avec les sorts de la créature"] = {
1319206,
},
["Hâte de la créature"] = {
1319446,
},
["Invocation : marcheur du Vide"] = {
1322007,
},
["Invocation de compagnon ardent"] = {
1267194,
},
["Écailles incendiaires"] = {
1271604,
},
["Serres embrasées"] = {
1287756,
},
["Chaleur rayonnante"] = {
1310266,
1310267,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
