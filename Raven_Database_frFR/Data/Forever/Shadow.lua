local _, database = ...
if database.expansion ~= "Forever" or database.spellDataLoaded then return end

local spells = {
["Toucher mortel"] = {
3108,
},
["Drain de mana"] = {
11703,
11704,
25671,
25676,
25754,
25755,
26457,
26559,
26639,
1215779,
1215781,
1216500,
1216501,
1324196,
1324200,
1324229,
},
["Fear (NYI)"] = {
16,
},
["Etourdir"] = {
20310,
},
["Invisibilité inférieure"] = {
7870,
},
["Editor Test Spell"] = {
68,
},
["Faiblesse"] = {
11443,
12552,
20812,
29212,
402808,
1238366,
1239241,
1250426,
},
["Pierre de sort"] = {
128,
},
["Corruption"] = {
7648,
11671,
11672,
16402,
18376,
21068,
23439,
23642,
468242,
1213450,
1219428,
1223963,
},
["Appel du Vide"] = {
271,
},
["Provocation"] = {
26281,
},
["Peau d'ombre"] = {
409,
},
["Peau d'ombre II"] = {
410,
},
["Peau d'ombre III"] = {
411,
},
["Apaisement"] = {
453,
8192,
10953,
},
["Wyatt Test"] = {
514,
28601,
28605,
},
["Esprit farouche"] = {
440580,
},
["Oubli"] = {
586,
9578,
9579,
9592,
10941,
10942,
},
["Mot de l'ombre : Douleur"] = {
10892,
10893,
10894,
11639,
23952,
24212,
},
["Contrôle mental"] = {
10911,
10912,
11446,
1213332,
},
["Création de Pierre de soins (supérieure)"] = {
23816,
23817,
23818,
},
["Peur"] = {
1283934,
12096,
12542,
22678,
26070,
26580,
27641,
27990,
29168,
30002,
411959,
469521,
469793,
469879,
1213452,
1222563,
1247087,
1271593,
1323802,
1324448,
1324451,
1324453,
1313471,
},
["Trait de l'ombre"] = {
686,
1106,
7641,
9613,
11659,
11660,
11661,
12471,
12739,
14122,
15232,
15472,
15537,
16410,
16783,
17393,
17434,
17435,
17509,
18111,
18164,
19728,
19729,
20298,
20791,
20807,
20816,
20825,
21077,
21141,
22336,
22677,
24668,
26006,
29317,
29640,
},
["Peau de démon"] = {
687,
20798,
},
["Invocation d'un diablotin"] = {
688,
11939,
23503,
},
["Drain de vie"] = {
7651,
11699,
11700,
12693,
16608,
17173,
17238,
17620,
18557,
18817,
20743,
24300,
24435,
24618,
27994,
28542,
403677,
403685,
403686,
403687,
403688,
403689,
1213864,
1213873,
1266011,
1310087,
},
["Invocation d'un chasseur corrompu"] = {
691,
23500,
},
["Terror (TEST)"] = {
692,
},
["Création de pierre d'âme"] = {
20752,
20756,
20757,
},
["Invocation d'un marcheur du Vide"] = {
697,
12746,
23501,
},
["Rituel d'invocation"] = {
698,
},
["Sommeil"] = {
8399,
9159,
12098,
15970,
20663,
20669,
20989,
24664,
450662,
460756,
462058,
462577,
1222578,
1326114,
},
["Malédiction de faiblesse"] = {
1283361,
7646,
11707,
11708,
11980,
12493,
12741,
17227,
18267,
21007,
},
["Malédiction de témérité"] = {
704,
7658,
7659,
11717,
16231,
1225841,
},
["Armure démoniaque"] = {
11733,
11734,
11735,
12956,
13787,
},
["Bannir"] = {
710,
8994,
18647,
24466,
27565,
457569,
465352,
1324462,
1324463,
},
["Invocation d'une succube"] = {
712,
8722,
23502,
},
["Invocation d’incube"] = {
713,
},
["Captation de vie"] = {
11693,
11694,
11695,
16569,
},
["Protection contre l'Ombre"] = {
7235,
7241,
7243,
7244,
10957,
10958,
16874,
},
["Malédiction d'idiotie"] = {
1010,
},
["Plaie d’agonie"] = {
11711,
11712,
11713,
},
["Sacrifice"] = {
7812,
19438,
19440,
19441,
19442,
19443,
22651,
},
["Subjugation de démon"] = {
1098,
11725,
11726,
1324468,
},
["Nova de l'ombre II"] = {
1112,
},
["Bouclier du chaos"] = {
1116,
},
["Siphon d'âme"] = {
1120,
8288,
8289,
11675,
18371,
},
["Inferno"] = {
24670,
},
["Connexion"] = {
11687,
11688,
11689,
31818,
468029,
},
["Malédiction des langages"] = {
1302039,
11719,
12889,
13338,
15470,
25195,
402794,
444046,
},
["Vision télépathique"] = {
10909,
450108,
1221421,
1221422,
},
["Toucher de faiblesse"] = {
2652,
2943,
19249,
19251,
19252,
19253,
19254,
19261,
19262,
19264,
19265,
19266,
28598,
},
["Vol d’Ame"] = {
2689,
},
["Effet Vol d’Ame"] = {
2690,
},
["Brûlure de mana"] = {
2691,
8129,
8131,
10874,
10875,
10876,
11981,
12745,
13321,
14033,
15785,
15800,
15980,
17615,
17630,
20817,
22189,
22936,
22947,
25779,
26046,
26049,
27992,
28301,
29310,
348789,
1213331,
},
["Bâton de l'ombre"] = {
27338,
},
["Effet Explosion mentale"] = {
2797,
},
["Peste dévorante"] = {
2944,
19276,
19277,
19278,
19279,
19280,
},
["Sombre sacrifice"] = {
1277324,
1277325,
1277326,
1277327,
1277328,
},
["Brûlure"] = {
1227180,
},
["Détection"] = {
1263808,
},
["Malédiction de Stalvan"] = {
3105,
},
["Invocation du garde d’Eliza"] = {
3107,
},
["Présence de la mort"] = {
3109,
},
["Toucher de maladie"] = {
3234,
},
["Sang rance"] = {
3322,
},
["Malédiction de Thule"] = {
3237,
},
["Nuée de peste"] = {
3256,
12001,
15728,
},
["Rage sauvage"] = {
3258,
7072,
},
["Toucher de Ravenclaw"] = {
3263,
},
["Bénédiction de Thule"] = {
3269,
},
["Fatigué"] = {
3271,
},
["Dire Wolf (TEST)"] = {
3362,
},
["Rage de Thule"] = {
3387,
},
["Déchirure de l'âme"] = {
3405,
},
["Esprit pestiféré"] = {
3429,
1303209,
},
["Peste galopante"] = {
3436,
3439,
8247,
450606,
450607,
450640,
},
["Asservir"] = {
3442,
},
["Vol d'esprit"] = {
3477,
},
["Hurlement de Cinglenuit"] = {
3485,
},
["Hurlement assourdissant"] = {
3589,
},
["Invocation d'un serpent de Dalaran"] = {
3615,
},
["Flèche noire"] = {
3674,
14296,
20733,
},
["Tourment"] = {
3716,
7809,
7810,
7811,
11774,
11775,
446391,
1231012,
},
["Résistance au Sacré"] = {
27536,
},
["Garde de Laze (passif)"] = {
3825,
},
["Effet Garde de Laze"] = {
3826,
},
["Reconstruction"] = {
10260,
},
["Rugissement puissant"] = {
445498,
},
["Rage dévorante"] = {
4514,
7750,
},
["Extraction d'essence"] = {
4538,
},
["Résistance à l'Ombre"] = {
27535,
28769,
},
["Toucher de flétrissement"] = {
4974,
13483,
},
["Marcheur du Vide"] = {
5108,
460201,
},
["Appel de la tombe"] = {
5137,
12020,
17831,
},
["Emprise de Thistlenettle"] = {
5219,
},
["Gardien marcheur du Vide"] = {
5252,
},
["Lame maudite"] = {
5271,
462228,
},
["Hurlement de terreur"] = {
5484,
17928,
},
["Vision assombrie"] = {
5514,
},
["Création de Pierre de soins"] = {
6201,
11729,
11730,
23813,
23814,
23815,
28023,
},
["Invocation d'un palefroi corrompu"] = {
5784,
},
["Malédiction de la Banshee"] = {
5884,
16867,
17105,
1306983,
},
["Nostalgie"] = {
6199,
},
["Gardien de l'ombre"] = {
11739,
11740,
},
["Totem de Dent-rouge"] = {
6239,
},
["Pacte de sang"] = {
6307,
7804,
7805,
11766,
11767,
},
["Réaction"] = {
6347,
13896,
19267,
19268,
19269,
19270,
19271,
19273,
19274,
19275,
447549,
},
["Séduction"] = {
6358,
},
["Baiser apaisant"] = {
6360,
7813,
11784,
11785,
},
["Gardiens d’Ilkrud"] = {
6487,
},
["Tremblement de terre"] = {
469065,
},
["Coup décisif"] = {
457191,
457612,
},
["Vengeance"] = {
435112,
},
["Hurlement terrifiant"] = {
6605,
},
["Silence"] = {
15487,
1224125,
1324427,
},
["Marque de la honte"] = {
6767,
},
["Voile mortel"] = {
6789,
17925,
17926,
28412,
1324459,
},
["Lit de mort"] = {
6894,
},
["Malédiction des épines"] = {
6909,
6910,
16247,
16248,
1304472,
1304473,
},
["Malédiction de la corne noire"] = {
6922,
},
["Douleurs intercostales"] = {
6945,
447555,
},
["Malédiction de Mornecoeur"] = {
6946,
},
["Malédiction de Mornecoeur (proc)"] = {
6947,
},
["Sangsue"] = {
6958,
24437,
},
["Compétence des Réprouvés : Epées"] = {
7038,
},
["Compétence des Réprouvés : Haches"] = {
7039,
},
["Compétence des Réprouvés : Dagues"] = {
7040,
},
["Compétence des Réprouvés : Masses"] = {
7041,
},
["Compétence des Réprouvés : Lances"] = {
7042,
},
["Compétence des Réprouvés : Arcs"] = {
7043,
},
["Compétence des Réprouvés : Armes à feu"] = {
7044,
},
["Compétence des Réprouvés : Haches 2M"] = {
7045,
},
["Compétence des Réprouvés : Masses 2M"] = {
7046,
},
["Compétence des Réprouvés : Epées 2M"] = {
7047,
},
["Compétence des Réprouvés : Défense"] = {
7048,
},
["Compétence des Réprouvés : Feu"] = {
7049,
},
["Compétence des Réprouvés : Givre"] = {
7050,
},
["Compétence des Réprouvés : Sacré"] = {
7051,
},
["Compétence des Réprouvés : Ombre"] = {
7053,
},
["Compétence des Réprouvés"] = {
7054,
},
["Esprits hanteurs"] = {
7057,
},
["Voile de l'ombre"] = {
7068,
17820,
22687,
23224,
24674,
28440,
},
["Aura d'ire"] = {
7069,
},
["Cris du passé"] = {
7074,
},
["Intimidation"] = {
7093,
},
["Malédiction de guérison"] = {
7098,
7099,
15730,
15731,
},
["Contagion pourrissante"] = {
7102,
7103,
},
["Restauration des ténèbres"] = {
7106,
},
["Invocation d'un garde-loup worg"] = {
7107,
},
["Bouclier anti-magie"] = {
7121,
19645,
24021,
},
["Drain sanglant"] = {
7122,
},
["Don d’Arugal"] = {
7124,
},
["Volonté vacillante"] = {
7127,
},
["Port de l'ombre"] = {
7136,
7586,
7587,
},
["Coup tordu"] = {
7139,
},
["Perce-faille"] = {
7140,
},
["Sombre offrande"] = {
7154,
24804,
1216119,
1218375,
},
["Siphon d’âme"] = {
7290,
9373,
1286301,
},
["Drain d’âme"] = {
7295,
},
["Terrifier"] = {
7399,
},
["Rage hurlante"] = {
7481,
7483,
7484,
},
["Drain du boucher"] = {
7485,
7486,
},
["Appel d'un worg pâle"] = {
7487,
},
["Appel d'un worg écumant"] = {
7488,
},
["Appel d'une Horreur Lupine"] = {
7489,
},
["Eclair de Vide"] = {
7588,
21066,
22709,
},
["Malédiction d’Arugal"] = {
7621,
},
["Emprise"] = {
7645,
14515,
15859,
20604,
20740,
429687,
429688,
1213356,
},
["Maléfice de Ravenclaw"] = {
7655,
7656,
7657,
},
["Transformation"] = {
7671,
},
["Plainte mortelle"] = {
7713,
},
["Liens partagés"] = {
7761,
},
["Fouet de la douleur"] = {
7814,
7815,
7816,
11778,
11779,
11780,
15968,
15969,
21987,
},
["Victime de la transformation"] = {
7821,
},
["Clone"] = {
7952,
14146,
27890,
},
["Cauchemar de Naralex"] = {
7967,
},
["Vortex de mana"] = {
7994,
},
["Léthargie druidique"] = {
8040,
},
["Assoupi"] = {
8064,
},
["Attaque mentale"] = {
8092,
8102,
8103,
8104,
8105,
8106,
10945,
10946,
10947,
13860,
15587,
17194,
17287,
20830,
26048,
425233,
426493,
474402,
1213336,
1222574,
1232743,
1326990,
},
["Cri psychique"] = {
8122,
8124,
10888,
10890,
13704,
15398,
22884,
26042,
27610,
437928,
},
["Brouillage"] = {
8140,
},
["Super Invis"] = {
1221579,
},
["Chaînes de Brûlure"] = {
8211,
24684,
441450,
},
["Agrandir"] = {
22710,
},
["Fuir !"] = {
8225,
},
["Sang maudit"] = {
8267,
8268,
},
["Tremblement psychique"] = {
8272,
},
["Malédiction du Sang"] = {
8282,
12279,
15042,
16098,
24673,
},
["Annulation du maléfice de Ravenclaw"] = {
8320,
},
["Panneau de contrôle"] = {
8345,
},
["Pouls de sangsue"] = {
8433,
8434,
},
["Effet d'invocation"] = {
8677,
},
["Drain d’esclave"] = {
8809,
},
["Garde de Zanzil (passif)"] = {
8833,
},
["Effet Garde de Zanzil"] = {
8834,
},
["Maléfice de faiblesse"] = {
9035,
19281,
19282,
19283,
19284,
19285,
25816,
},
["Salve de Traits de l'ombre"] = {
9081,
14887,
15245,
17228,
20741,
21341,
22665,
22878,
25586,
27382,
27383,
27646,
27831,
28407,
28448,
28599,
},
["Sommeil profond"] = {
9256,
469155,
},
["Augmente les dégâts d'ombre de 16"] = {
9324,
},
["Augmente les dégâts d'ombre de 17"] = {
9325,
},
["Augmente les dégâts d'ombre de 19"] = {
9326,
},
["Augmente les dégâts d'ombre de 20"] = {
9327,
},
["Augmente les dégâts d'ombre de 21"] = {
9328,
},
["Verrouillage"] = {
1228000,
},
["Balise de la faille"] = {
9614,
462498,
},
["Carapace de l'ombre"] = {
9657,
},
["Canal de thaumaturgie"] = {
21029,
},
["Gadoue"] = {
10267,
},
["Décimer"] = {
13459,
},
["Rebâtir"] = {
10345,
13951,
},
["Choc spirituel"] = {
10794,
},
["Flammes du chaos"] = {
10857,
},
["Appel d'Ilifar"] = {
10865,
},
["Appel de Gangrénaire"] = {
10867,
},
["Morsure d'âme"] = {
11016,
},
["Invocation d'un chasseur corrompu Witherbark"] = {
11017,
},
["Garde de Zum'rah"] = {
11088,
},
["Gardien de Zum'rah (passif)"] = {
11087,
},
["Mort & décomposition"] = {
11433,
},
["Toucher de Flétrissure"] = {
11442,
},
["Armure d'os"] = {
11445,
16431,
18828,
},
["Malédiction des éléments"] = {
402792,
440892,
1311676,
1311677,
1311680,
},
["Création de Pierre de soins (majeure)"] = {
20018,
23819,
23820,
23821,
},
["Détection de l’invisibilité"] = {
11743,
16882,
},
["Rédemption d'Antu'sul"] = {
11890,
},
["Disparition du Gardien"] = {
11893,
},
["Sbire d'Antu'sul"] = {
11894,
},
["Malédiction des Cognepeurs"] = {
11960,
11961,
},
["Affaiblir"] = {
11963,
1288558,
1290040,
},
["Bouclier de l'ombre"] = {
12040,
22417,
},
["Pouf"] = {
12244,
},
["Amplification des dégâts"] = {
12248,
12738,
},
["Malédiction de Tuten'kash"] = {
12255,
},
["Maléfice de Jammal'an"] = {
12479,
12480,
12483,
},
["Fragilité"] = {
12530,
446364,
1223265,
},
["Fouette-bile"] = {
12545,
12546,
},
["Invocation du trésor de la Horde"] = {
12554,
},
["Effet visuel d'invocation du Trésor de la Horde"] = {
12564,
},
["Illumination"] = {
12655,
},
["Brûlure d'âmes"] = {
12667,
},
["Gardiens d'Hukku"] = {
12790,
},
["Bouclier de Mordresh"] = {
12843,
},
["Rendre fou"] = {
12888,
24327,
26079,
474400,
1289434,
},
["Léthargie profonde"] = {
12890,
},
["Effondrement du champ de force"] = {
13235,
},
["Tempête d'effroi Brûlentrailles"] = {
13488,
},
["Malédiction des Mort-bois"] = {
13583,
},
["Douleurs insupportables (proc)"] = {
13616,
23771,
},
["Douleurs insupportables"] = {
13619,
},
["Mot de l'ombre : Douleur"] = {
14032,
15654,
17146,
19776,
23268,
27605,
},
["Tempête d'ombre"] = {
14297,
26546,
26555,
},
["Horion sonore"] = {
14538,
},
["Augmente les dégâts d'ombre de 23"] = {
14793,
},
["Augmente les dégâts d'ombre de 24"] = {
14794,
},
["Malédiction d'agonie"] = {
14868,
14875,
17771,
18266,
18671,
},
["Trait de l'ombre (échec)"] = {
14871,
},
["Tissage de l'ombre"] = {
15258,
},
["Aveuglement"] = {
15269,
},
["Connexion spirituelle"] = {
15271,
},
["Etreinte vampirique"] = {
15286,
15290,
},
["Fouet mental"] = {
15407,
16568,
17165,
17311,
17312,
17313,
17314,
18807,
22919,
23953,
26044,
26143,
28310,
29407,
368292,
368315,
412526,
474204,
474268,
1215740,
},
["Forme d'Ombre"] = {
15473,
16592,
22917,
},
["Cadavre véreux"] = {
16143,
},
["Ruban des âmes"] = {
16243,
22743,
},
["Toucher débilitant"] = {
16333,
},
["Fantômes hanteurs"] = {
16336,
},
["Invocation d'une gargouille Aile-de-roc"] = {
16381,
},
["Ombre perforante"] = {
16429,
1238321,
1238322,
},
["Connexion d'âme"] = {
16430,
24619,
},
["Marteau du Juge"] = {
16451,
},
["Complainte de la Banshee"] = {
16565,
16868,
},
["Esprit corrompu"] = {
16567,
},
["Cri strident"] = {
16576,
},
["Horion de l'ombre"] = {
16583,
17234,
17289,
17399,
17439,
18663,
19460,
20603,
22575,
24458,
24459,
24616,
30138,
},
["Murmures sombres"] = {
16587,
},
["Guérison ténébreuse"] = {
19775,
364908,
},
["Create Item Visual (DND)"] = {
16633,
},
["Guérison des dragons"] = {
16637,
},
["Fumeux"] = {
16714,
16715,
},
["Coup drainant"] = {
16793,
},
["Berceuse enchantée"] = {
16798,
},
["Hurlement de la Banshee"] = {
16838,
},
["Vengeance ancestrale"] = {
16939,
},
["Frénésie sanglante"] = {
445286,
},
["Dévorer la magie"] = {
19505,
19731,
19734,
19736,
462868,
1302511,
},
["Décomposition"] = {
446393,
446810,
449379,
},
["Barrière de l'ombre"] = {
17151,
},
["Invocation d'un chien écarlate"] = {
17164,
},
["Tir de l'ombre"] = {
17171,
18649,
},
["Résistance aux Arcanes"] = {
28770,
},
["Malédiction de vengeance"] = {
17213,
},
["Améliorer une Ziggourat"] = {
17224,
17236,
17237,
17239,
17240,
17241,
17242,
},
["Possession"] = {
17244,
19832,
23014,
},
["Transformation de Balnazzar"] = {
17288,
1326154,
},
["Le Sommeil noir"] = {
17446,
},
["Aura impie"] = {
17466,
17467,
27987,
27988,
28340,
28341,
},
["Pacte mortel"] = {
17471,
17472,
17698,
1242446,
},
["Réanimation morbide"] = {
17473,
17475,
17476,
17477,
17478,
17479,
17480,
1242436,
1242441,
1242442,
1242443,
1242444,
},
["Explosion morbide"] = {
17616,
},
["Invocation d'un laquais rebelle"] = {
17618,
},
["Gémissement des âmes"] = {
17631,
28459,
28460,
},
["Projection d'image"] = {
17652,
},
["Pandémie"] = {
427712,
},
["Malédiction de Marduk"] = {
17692,
},
["Aura de souillure"] = {
17695,
17697,
},
["Ombres brûlantes"] = {
17715,
17716,
24614,
24615,
},
["Création de pierre de sort"] = {
17727,
17728,
},
["Pierre de sort supérieure"] = {
17729,
},
["Pierre de sort majeure"] = {
17730,
},
["Souffrance"] = {
17735,
17750,
17751,
17752,
},
["Malédiction du Rat pestiféré"] = {
17738,
},
["Consumer les ombres"] = {
17767,
17850,
17851,
17852,
17853,
17854,
},
["Invocation d'illusions"] = {
17773,
},
["Vulnérabilité à l'Ombre"] = {
17794,
},
["Brûlure de l'ombre"] = {
17877,
18867,
18868,
18869,
18870,
18871,
},
["Coût en mana réduit - Ombre"] = {
17912,
},
["Transe de l'ombre"] = {
17941,
},
["Dévastation"] = {
1272973,
},
["Garde de l'ombre"] = {
18137,
19308,
19309,
19310,
19311,
19312,
28376,
28377,
28378,
28379,
28380,
28381,
28382,
},
["Toucher drainant"] = {
18152,
462665,
},
["Malédiction de fatigue"] = {
18223,
},
["Siphon de vie"] = {
18265,
18879,
18880,
18881,
1242957,
},
["Malédiction amplifiée"] = {
18288,
},
["Siphon de Vie"] = {
18653,
18654,
},
["Effet Plaie funeste"] = {
18662,
},
["Domination corrompue"] = {
18708,
},
["Absorption d'âme"] = {
18759,
18761,
},
["Sacrifice démoniaque"] = {
18788,
},
["Endurance corrompue"] = {
18790,
},
["Toucher brûlant"] = {
18791,
},
["Energie corrompue"] = {
18792,
},
["OLDSoul Link Effect"] = {
18814,
},
["Energie noire"] = {
18948,
},
["Lien spirituel"] = {
19028,
25228,
},
["Verrou magique"] = {
19244,
19647,
24259,
},
["Terreur ancienne"] = {
19365,
},
["Désespoir ancestral"] = {
19369,
},
["Hystérie ancienne"] = {
19372,
},
["Panique"] = {
19408,
461125,
},
["Frénésie"] = {
21340,
1327978,
},
["Corruption sanguine"] = {
19478,
19655,
19656,
19660,
},
["Effet de Corruption sanguine"] = {
19479,
19652,
19653,
19654,
},
["Paranoïa"] = {
19480,
},
["Effet dévorer la magie"] = {
19658,
19732,
19733,
19735,
},
["Malédiction imminente"] = {
19702,
},
["Malédiction de Lucifron"] = {
19703,
460932,
465192,
465193,
},
["Malédiction de Gehennas"] = {
19716,
461232,
461233,
463269,
463275,
},
["Frappe noire"] = {
19777,
22574,
},
["Vol de vie"] = {
20004,
},
["Malédiction impie"] = {
20006,
},
["Création de Pierre d'âme"] = {
20022,
20755,
},
["Aegis de Ragnaros"] = {
20620,
},
["Aura vampirique"] = {
20809,
20810,
},
["Asservissement de démon"] = {
20882,
},
["Malédiction des Tribus"] = {
21048,
},
["Capture une âme"] = {
21054,
},
["Marque de Kazzak"] = {
21056,
21058,
},
["Reflet tordu"] = {
21064,
},
["Peur corrompue"] = {
21330,
},
["Oubli réactif"] = {
21976,
},
["Terreur du démoniste"] = {
21898,
},
["Ombres enveloppantes"] = {
27860,
},
["Rayon bleu"] = {
22203,
470052,
1253931,
1270602,
},
["Déclenchement du rayon bleu"] = {
22205,
},
["Mains violettes"] = {
22313,
},
["Malédiction d'impuissance"] = {
22371,
},
["Douleur intense"] = {
22478,
},
["Flamme d'ombre"] = {
22539,
22682,
22992,
22993,
},
["Barrière de Nefarian"] = {
22663,
},
["Transfert d'ombre"] = {
22664,
22668,
22669,
22670,
22671,
22672,
22673,
22674,
22675,
22676,
22681,
},
["Ordre d'ombre"] = {
22667,
},
["Esprit de Courante"] = {
22735,
},
["Invocation de garde funeste"] = {
22865,
},
["Invocation de marcheur du néant"] = {
22876,
},
["Œil d'Immol'thar"] = {
22899,
22909,
},
["Echange de corps"] = {
22900,
22901,
},
["Fouet de soumission"] = {
23016,
},
["Crystal Prison Dummy DND"] = {
23019,
},
["Aura de la Cloche du rituel"] = {
23117,
},
["Bénédiction de la Marche noire"] = {
23120,
},
["Affliction de l'espèce : noir"] = {
23154,
},
["Invocation d'un destrier de l'effroi"] = {
23161,
},
["Frénésie démoniaque"] = {
1221576,
},
["Démoralisation"] = {
402811,
},
["Epouvante"] = {
23275,
},
["Faux de l'ombre"] = {
23278,
},
["Malédiction démoniaque"] = {
23298,
},
["Copie de Trait de l'ombre"] = {
23305,
},
["Ombre de Rochébène"] = {
23340,
23394,
},
["Berserk"] = {
23397,
},
["Transformation involontaire"] = {
23398,
},
["Soins corrompus"] = {
23401,
23402,
1310993,
},
["Magie sauvage"] = {
23410,
},
["Paralysie"] = {
23414,
},
["Siphon de bénédiction"] = {
23418,
},
["Totems corrompus"] = {
23424,
23425,
},
["Invocation d'infernaux"] = {
23426,
23427,
},
["Arme corrompue"] = {
23436,
368228,
},
["Création de fragment d'âme"] = {
23464,
},
["Création de Pierre de soins (mineure)"] = {
23517,
23518,
23519,
},
["Création de Pierre de soins (inférieure)"] = {
23520,
23521,
23522,
},
["Invocation pierre de rencontre"] = {
23598,
},
["Néant distordu"] = {
1237317,
},
["Sombre prédiction de Force de Sayge"] = {
23735,
},
["Sombre prédiction d'Agilité de Sayge"] = {
23736,
},
["Sombre prédiction d'Endurance de Sayge"] = {
23737,
},
["Sombre prédiction d'Esprit de Sayge"] = {
23738,
},
["Maître démonologue"] = {
23759,
23760,
23761,
23762,
23784,
23785,
23830,
23831,
23832,
427739,
1214098,
1214100,
1214101,
1214102,
},
["Sombre prédiction d'Intelligence de Sayge"] = {
23766,
},
["Sombre prédiction d'Armure de Sayge"] = {
23767,
},
["Sombre prédiction de dégâts de Sayge"] = {
23768,
1304769,
},
["Sombre prédiction de résistance de Sayge"] = {
23769,
1304767,
},
["Epuisement de l'esprit"] = {
23958,
28727,
29051,
},
["Explosion spirituelle"] = {
24050,
24051,
},
["Invocation d'un esprit vaudou"] = {
24052,
},
["Eclosion des œufs"] = {
24083,
},
["Lavage de cerveau"] = {
24261,
},
["Invocation du totem de lavage de cerveau"] = {
24262,
},
["Extinction"] = {
1230206,
},
["Illusions de Jin'do"] = {
24306,
},
["Invocation de l'ombre de Jin'do"] = {
24308,
},
["Siphon de sang"] = {
24324,
},
["Sang vicié"] = {
24328,
444253,
444255,
444261,
444273,
444280,
444284,
444285,
444286,
444290,
444291,
469105,
469110,
469114,
469115,
},
["Captation de sang"] = {
24617,
},
["Invocation de marcheurs du Vide fous"] = {
24622,
},
["Invocation de Van'Cleef"] = {
24623,
},
["Invocation de Mutanus le Dévoreur"] = {
24624,
},
["Invocation d'Aku'mai"] = {
24625,
},
["Invocation du maître canonnier Willey"] = {
24626,
},
["Invocation du postier Malown"] = {
24627,
},
["Invocation d'Amnennar le Porte-froid"] = {
24628,
},
["Débiliter"] = {
1240749,
},
["Invocation d'ombre spirituelle"] = {
24810,
},
["Attirer esprit"] = {
24811,
1213996,
1214002,
},
["Trait de l'ombre tourbillonnant"] = {
24820,
24821,
24822,
24823,
24834,
24835,
24836,
24837,
24838,
},
["Saphir noir"] = {
24893,
},
["Corruption de la terre"] = {
24910,
},
["Tombeau de givre"] = {
367718,
},
["Sensibilité à l'Ombre"] = {
25183,
},
["Ailes du désespoir"] = {
25260,
},
["Briser l'esprit"] = {
25774,
},
["Corruption de l'âme"] = {
25805,
},
["Créature de cauchemar"] = {
25806,
},
["Cri effrayant"] = {
25815,
},
["Aura de peur"] = {
25820,
26641,
28313,
28315,
1294620,
},
["Regard noir"] = {
26029,
},
["Coût réduit de Trait de l'ombre d'implorateur funeste"] = {
26117,
},
["Bonus aux dégâts des sorts d'implorateur de tempête"] = {
26119,
},
["Copie de Cri strident"] = {
26378,
},
["Cri perçant"] = {
1269546,
},
["Profanation"] = {
27177,
27178,
27183,
27192,
27193,
27194,
27195,
27196,
27197,
27198,
27199,
27200,
},
["Courroux ténébreux"] = {
27286,
},
["Drain d'âme du baron Rivendare"] = {
27640,
},
["Invocation de séides des os"] = {
27687,
},
["Bouclier d'os"] = {
27688,
},
["Invocation de séide des os"] = {
27690,
27691,
27692,
27693,
},
["Invocation de mages des os"] = {
27695,
},
["Invocation de mage des os"] = {
27696,
27697,
27698,
27699,
},
["Fissure d'ombre"] = {
27810,
},
["Trait de Vide"] = {
27812,
},
["Copie de Peste galopante"] = {
27857,
},
["Frappe du Fléau"] = {
28265,
},
["Copie de Corruption"] = {
28309,
},
["Souffle de Sargeras"] = {
28342,
28352,
},
["Voile des ténèbres"] = {
28350,
1236265,
1236339,
},
["Invocation de fantôme de Naxxramas"] = {
28389,
},
["Chaînes de Kel'Thuzad"] = {
28408,
28409,
28410,
},
["Aura d'agonie"] = {
28413,
},
["Explosion d'ombre"] = {
28447,
},
["Trait noir"] = {
28457,
28458,
},
["Test Curse of Agony"] = {
28608,
},
["Vulnérabilité élémentaire"] = {
28772,
},
["Marque"] = {
28836,
1263807,
},
["Zone de vide"] = {
28863,
},
["Consomption"] = {
28865,
1239256,
},
["Gifle de liche"] = {
28873,
},
["Invocation de l'esprit de Mograine"] = {
28928,
},
["Invocation de l'esprit de Blaumeux"] = {
28931,
},
["Invocation de l'esprit de Korth'azz"] = {
28932,
},
["Invocation de l'esprit de Zeliek"] = {
28934,
},
["Mât du solstice d'été"] = {
29134,
29160,
},
["Etreinte stygienne"] = {
29164,
},
["Psyché corrompue"] = {
29184,
29185,
29194,
29195,
29196,
29197,
29198,
29199,
29201,
},
["Malédiction inévitable"] = {
29204,
438501,
},
["Malédiction du Porte-peste"] = {
29213,
},
["Courroux du porte-peste"] = {
29214,
},
["Canal de Kel'Thuzad, effet"] = {
29422,
},
["Canal de Kel'Thuzad"] = {
29423,
},
["Copie de Peur"] = {
30001,
},
["Peste émétique"] = {
30079,
30080,
30081,
},
["Diablotin invoqué"] = {
30794,
},
["Succube invoquée"] = {
30795,
},
["Marcheur du Vide invoqué"] = {
30796,
},
["Chasseur corrompu invoqué"] = {
30797,
},
["Auto-peur"] = {
31365,
},
["Ombrefiel"] = {
34433,
440054,
},
["Vous êtes un zombie !"] = {
43869,
},
["Mort de zombie"] = {
61454,
},
["Trait de l’ombre"] = {
350026,
1283362,
402790,
429434,
446258,
446361,
450659,
460749,
461279,
461280,
1225482,
1226282,
1248147,
1293421,
1302768,
1303228,
1289322,
},
["Incube invoqué"] = {
366816,
},
["Souffle d’obsidienne"] = {
366994,
367000,
367003,
367007,
},
["Missile Test"] = {
367674,
367675,
},
["Gerbe de flammes"] = {
367717,
},
["Trait d’ombreflamme"] = {
367708,
367710,
},
["Trait d’obsidienne"] = {
367870,
367871,
367872,
},
["Cendre aveuglante"] = {
367873,
},
["Tir corrompu"] = {
367890,
},
["Anneaux corrompus"] = {
368216,
},
["Marque de l’Ombre"] = {
368519,
},
["Flamme d’ombre"] = {
368942,
},
["Visions de folie"] = {
370066,
370067,
},
["Dague rituelle"] = {
370877,
},
["Phylactère de secours"] = {
370417,
},
["Pierre à aiguiser corrompue"] = {
370575,
},
["Essence de C’Thun"] = {
370767,
},
["[DNT] Essence of C'Thun"] = {
370961,
},
["Sbire du chaos"] = {
371206,
},
["Mot de l’ombre : Mort"] = {
401955,
401962,
1309595,
1309598,
1309633,
1309635,
1309636,
},
["Forme d’ombre"] = {
1213334,
},
["Sangsue de mana"] = {
401984,
401988,
467666,
467667,
},
["Ombremarche"] = {
401990,
401991,
},
["Noir"] = {
402368,
},
["Toucher vampirique"] = {
402668,
402779,
},
["Œil du Vide"] = {
402789,
426506,
},
["Malédiction de l’ombre"] = {
402791,
},
["Homoncules"] = {
402799,
402801,
402802,
426502,
426503,
426504,
},
["Dégradation"] = {
402818,
},
["Flagellation"] = {
402906,
},
["Hanter"] = {
403501,
403506,
434001,
1269554,
1269872,
1293693,
1293694,
},
["Salve de Traits de l’ombre"] = {
438350,
1242440,
1280356,
1327251,
},
["Trait du chaos"] = {
403629,
},
["Enchaînement d’ombre"] = {
403835,
403839,
403840,
403841,
403842,
403843,
403844,
403848,
403851,
403852,
1219099,
1238307,
},
["Source d’inspiration"] = {
407880,
407881,
},
["Divination runique"] = {
409064,
435450,
448995,
461272,
461333,
462504,
462509,
},
["Douleur et souffrance"] = {
409076,
},
["Malédiction de Brassenoire"] = {
411956,
411973,
411978,
},
["Déferlante d’ombre"] = {
411990,
411991,
411992,
411995,
412009,
413052,
426069,
426070,
426197,
426198,
426199,
426496,
426498,
1238315,
1238316,
1238317,
1238318,
1238319,
1238910,
1238912,
},
["Attaque d’ombre"] = {
412072,
412079,
412080,
1231011,
},
["Renforcement du Vide"] = {
412114,
412248,
412296,
412421,
412443,
413045,
429329,
430587,
},
["Marche des Murlocs"] = {
412270,
412272,
412427,
412456,
412466,
},
["Forme d’Ombre"] = {
426223,
},
["Affliction éternelle"] = {
412698,
},
["Ébranlement"] = {
412787,
},
["Frappe infernale"] = {
412790,
},
["Danse des malveillants"] = {
412798,
},
["Incandescence mentale"] = {
413259,
413260,
},
["Cauchemar rampant"] = {
447585,
},
["Garde de l’ombre"] = {
421248,
466219,
466266,
},
["Découverte maudite"] = {
421322,
},
["Accès de rage aveugle"] = {
423253,
},
["Fléau du Vide"] = {
425204,
},
["Orbes d’ombre"] = {
425234,
460750,
},
["Orbes d’ombre Visuel 2"] = {
425236,
460751,
},
["Orbes d’ombre Visuel 3"] = {
425237,
460752,
},
["Chaînes ténébreuses"] = {
425239,
425265,
426494,
426495,
},
["Mangeur de rêves"] = {
425462,
},
["Grâce démoniaque"] = {
425463,
430025,
},
["Apeuré"] = {
425891,
},
["Évocation"] = {
426241,
426246,
426247,
426331,
454197,
454427,
},
["Grimoire de synergie"] = {
426303,
},
["Ombreflamme"] = {
426320,
1219429,
1228049,
},
["Dissipation d’illusion"] = {
426429,
},
["Rêves manifestes"] = {
426487,
426489,
},
["Rien que la souffrance"] = {
426764,
},
["Malédiction de vulnérabilité"] = {
427143,
},
["Explosion de fumées"] = {
427713,
},
["Affliction instable"] = {
427717,
427719,
1219436,
1242971,
1242972,
},
["Invocation d’un gangregarde"] = {
427733,
427748,
},
["Gangregarde invoqué"] = {
427735,
},
["Angoisse"] = {
427742,
},
["Bassin de purification"] = {
427751,
},
["Ténèbres écrasantes"] = {
427774,
},
["Suintement d’ombre"] = {
428482,
},
["Instabilité élémentaire"] = {
429390,
},
["Bassin corrosif"] = {
428733,
},
["Croc du Vide"] = {
429353,
},
["Bassin des ombres"] = {
429391,
429394,
},
["Rameau d’ombres"] = {
429407,
},
["Salve de traits de l’ombre"] = {
429429,
460753,
460754,
462590,
469156,
1220515,
},
["Pointe mentale"] = {
431655,
},
["Désespoir"] = {
431670,
},
["Zone de Vide"] = {
431681,
431688,
431690,
1238785,
1238926,
},
["Sacrifice rituel"] = {
432106,
},
["Canalisation"] = {
432330,
432439,
438262,
},
["Sacrifice de sang"] = {
1294645,
},
["Image miroir"] = {
433918,
},
["Rituel d’ombre du sacrifice"] = {
434869,
469010,
},
["Démantèlement"] = {
435467,
442206,
},
["Sacrifice sang-lié"] = {
436343,
},
["Nova de sang"] = {
436346,
444050,
},
["Sacrifice du Sanctuaire sanguin"] = {
436372,
},
["Sacrifice de tempête de sang"] = {
436380,
},
["Offrande de lumière sanglante"] = {
436382,
},
["Tempête de sang"] = {
436413,
},
["Fouette-sang"] = {
436471,
},
["Impact infernal"] = {
436479,
},
["Protocole de défense : bye-bye"] = {
436534,
},
["Récolte d’âmes"] = {
1242853,
},
["Portail d’invocation"] = {
437311,
},
["Cauchemar éveillé"] = {
437398,
},
["Vol de charognards"] = {
437475,
437479,
1231836,
1231838,
1234722,
1234809,
},
["Peur hurlante"] = {
437532,
1231885,
},
["Proie affaiblie"] = {
437648,
1231645,
},
["Ténèbres étouffantes"] = {
437739,
1219397,
1231777,
},
["Fouet mortel"] = {
437847,
},
["Faiblesse déchirante"] = {
437868,
},
["Sermon de l’ombre : Douleur"] = {
437927,
},
["Armure infernale"] = {
440882,
},
["Marque du chaos"] = {
461615,
},
["Sang en ébullition"] = {
443940,
443953,
},
["Chaînes d’esprit"] = {
443964,
443975,
},
["Hurlement effrayant"] = {
443990,
1282071,
},
["Insanité"] = {
444039,
},
["Drain de sang"] = {
444132,
},
["Squelettique"] = {
444165,
},
["Incitation à la folie"] = {
445080,
},
["Folie ardente"] = {
445081,
},
["Cauchemar récurrent"] = {
445867,
},
["Œil d’Ysera"] = {
445870,
},
["Obscurité"] = {
445875,
447578,
447579,
447580,
447581,
460725,
460726,
460727,
460728,
},
["Tonneau instable"] = {
445940,
},
["Festin de vos peurs"] = {
446090,
},
["Aura d’effroi paralysant"] = {
446091,
},
["Le Cauchemar"] = {
446093,
},
["Cérémonie du sang atal’ai"] = {
449414,
449420,
},
["Âme déliée"] = {
446287,
},
["Flétrissement douloureux"] = {
446292,
},
["Projectile transféré"] = {
446295,
},
["Réveil des morts"] = {
446296,
447588,
447890,
448779,
},
["Chaos familier"] = {
446299,
},
["Conceptualisation de paysages oniriques"] = {
446301,
},
["Triple éclair"] = {
448574,
},
["Gardiens d’Hukku"] = {
446360,
},
["Malédiction du sang"] = {
446362,
1283087,
},
["Échos de la folie"] = {
446528,
},
["Échos de la démence"] = {
446541,
},
["Échos des dérangés"] = {
446572,
},
["Tir pestiféré"] = {
446573,
},
["Échos de l’effroi"] = {
446577,
},
["Récolte de rêve"] = {
448642,
448653,
},
["Échos de la peur"] = {
446597,
},
["Échos des damnés"] = {
446618,
},
["Échos des corrompus"] = {
446630,
},
["Appel de l’arène"] = {
446722,
},
["Soif de sang"] = {
446725,
},
["Visual Effect (DNT)"] = {
447947,
},
["Malédiction funeste"] = {
449432,
},
["Malveillance"] = {
449920,
},
["Mot de l’ombre : Douleur"] = {
450646,
1226589,
},
["Bouclier de l’ombre"] = {
450654,
},
["Voile de l’ombre"] = {
455350,
460755,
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
["Connexion de douleur"] = {
457573,
},
["Minuit infini"] = {
458590,
458872,
458877,
458878,
466169,
466255,
1235190,
},
["Interruption"] = {
1241057,
},
["Gaine de soutien avec boulons d’ancrage"] = {
459197,
},
["Appareil de pressage en tandem flexible"] = {
459198,
462467,
},
["Système omni-champ avec loquet de rabat"] = {
459200,
},
["Rituel d’ombre du grand sacrifice"] = {
459837,
459845,
},
["Protection de Kel’Thuzad"] = {
460362,
},
["Nova du Néant"] = {
460401,
},
["Aura abyssale"] = {
460402,
},
["Désastre imminent"] = {
460931,
},
["Fureur d’ombreflamme"] = {
461252,
},
["Étreinte vampirique"] = {
461966,
1237618,
},
["Malédiction d’agonie"] = {
462250,
1233077,
},
["Invocation : diablotin"] = {
462863,
},
["Fumée"] = {
467801,
},
["Maîtrise de l’esprit"] = {
467632,
},
["Arrêtez !"] = {
467748,
},
["Allez !"] = {
467766,
},
["Heurt du Vide"] = {
467839,
467840,
467841,
},
["Essence d’âme"] = {
468062,
},
["Attaque vicieuse"] = {
468076,
},
["Destruction démoniaque"] = {
468543,
},
["Faux du Chaos"] = {
469220,
1219101,
},
["Marche du Vide"] = {
469224,
},
["Séduction des ombres"] = {
469225,
},
["Gangrechasse"] = {
469227,
469228,
},
["Chasseur du Chaos"] = {
469229,
},
["Égide démoniaque"] = {
470279,
},
["Entaille ombreuse"] = {
470280,
1222570,
},
["Ombre bondissante"] = {
470457,
470458,
470462,
1222206,
1222361,
1222362,
},
["(DNT) Darkness Test"] = {
471513,
},
["(DNT) Darkness Test - Fog of War"] = {
471514,
},
["Sombre prédiction de dégâts"] = {
473450,
},
["Chaudron d’eau de feu"] = {
1217520,
1217545,
},
["Ombre"] = {
474565,
1293816,
},
["Malédiction de désespoir"] = {
1213256,
1214956,
},
["Malédiction de décomposition"] = {
1220926,
},
["Trait de l’ombre tourbillonnant"] = {
1213997,
},
["Invocation d’ombre spirituelle"] = {
1213998,
1214003,
},
["Résistance à l’ombre"] = {
1215512,
},
["Résistance au sacré"] = {
1215513,
},
["[DNT] Blinding Admiration"] = {
1215743,
1217289,
},
["Admiration aveugle"] = {
1215744,
1215745,
},
["Ténèbres oppressantes"] = {
1221278,
},
["Warlock Pet Healup [DNT]"] = {
1217350,
},
["Inhibition gangrenée"] = {
1217424,
},
["La Mort rouge"] = {
1217694,
},
["Quiétude"] = {
1218091,
},
["Ténèbres vivantes"] = {
1218366,
1236340,
},
["Explosion ténébreuse"] = {
1219024,
},
["Peste de sang"] = {
1219121,
},
["Fièvre de givre"] = {
1219124,
},
["Marque de sang"] = {
1219153,
1219161,
},
["Désespoir accablant"] = {
1219243,
},
["Étreinte stygienne"] = {
1219270,
1220520,
},
["Esprits avides"] = {
1219741,
1219744,
1219814,
1224315,
},
["Armure d’os"] = {
1220517,
1266680,
},
["Charge des Cavaliers noirs"] = {
1220715,
1220900,
1223264,
1223266,
},
["Sécurisation d’esprit désincarné"] = {
1220908,
},
["Illusion du tourment"] = {
1220912,
1220913,
1220928,
1220929,
1221134,
1221136,
1221427,
1227268,
},
["Souffle nécrotique"] = {
1220920,
1220922,
1220924,
},
["Effroi accablant"] = {
1220921,
},
["Charge éthérée"] = {
1220938,
},
["Répit"] = {
1221076,
},
["Savoir effrayant"] = {
1221571,
},
["Destin funeste"] = {
1221577,
},
["Marque du maître"] = {
1221578,
},
["Derniers sacrements"] = {
1223048,
},
["[DNT] Torment's Rage"] = {
1224324,
},
["Énergie démoniaque"] = {
1243028,
},
["Plaie de tumulte"] = {
1243339,
1324473,
},
["Aura nécrotique"] = {
1225419,
},
["Douleur inflexible"] = {
1225484,
},
["Mort et vif"] = {
1262243,
1262307,
1262309,
1262310,
1262312,
1262315,
1262316,
1262317,
},
["Économie des composants"] = {
1262636,
1262638,
1262643,
1262647,
1262650,
1262654,
1262662,
},
["Lucre corrompu"] = {
1227207,
},
["Salve de charognards"] = {
1227421,
},
["Verrouillage 2"] = {
1228001,
},
["Portée divine"] = {
1228008,
},
["Ombre de la mort"] = {
1228237,
},
["Rituel d’invocation"] = {
1229506,
1326140,
},
["S’accrocher à la vie"] = {
1230579,
1230647,
},
["Flammesang"] = {
1230716,
1230809,
},
["Gangrevapeurs"] = {
1230992,
},
["Réprimandes atroces"] = {
1231010,
},
["Lame sombregravure"] = {
1231027,
1235705,
1235708,
},
["Secrets décortiqués"] = {
1231095,
1231273,
},
["Légifération"] = {
1231399,
},
["Malédiction de honte"] = {
1231509,
},
["Maladie infecte"] = {
1231580,
},
["Noyade dans les bas-fonds"] = {
1231592,
},
["Attrait des bas-fonds"] = {
1231594,
},
["Traînée de cendres"] = {
1231654,
},
["Quiétus"] = {
1231651,
},
["Calamité"] = {
1232291,
},
["Malédiction d’impuissance"] = {
1235328,
},
["Barrière d’ombre"] = {
1238320,
1238891,
1239100,
},
["Gangrebraises"] = {
1240692,
},
["Gangreflammes"] = {
1240710,
},
["Malédiction de la moisson"] = {
1242913,
},
["Trait de l’ombre diablement amélioré"] = {
1243064,
},
["Trait de l’ombre diablement improvisé"] = {
1243067,
},
["Trait de l’ombre diablement impressionnant"] = {
1243068,
},
["Trait de l’ombre diablement irréaliste"] = {
1243070,
},
["Trait de l’ombre diablement impossible"] = {
1243071,
},
["Trait de l’ombre diablement imprécis"] = {
1243072,
},
["Trait de l’ombre diablement impur"] = {
1243073,
},
["Trait de l’ombre diablement important"] = {
1243074,
},
["Trait de l’ombre diablement improbable"] = {
1243076,
},
["Trait de l’ombre diablement imparfait"] = {
1243077,
},
["Trait de l’ombre diablement impatient"] = {
1243079,
},
["Trait de l’ombre diablement impeccable"] = {
1243080,
},
["Trait de l’ombre diablement insaisissable"] = {
1243081,
},
["Trait de l’ombre diablement inefficace"] = {
1243082,
},
["Trait de l’ombre diablement diabolique"] = {
1243083,
},
["Trait de l’ombre diablement impétueux"] = {
1243084,
},
["Trait de l’ombre diablement passionné"] = {
1243088,
},
["Trait de l’ombre diablement incorrect"] = {
1243089,
},
["Trait de l’ombre diablement périlleux"] = {
1243090,
},
["Diable d’altération"] = {
1243229,
},
["Fuite"] = {
1243419,
1270031,
1282693,
},
["Inquiétude"] = {
1243461,
},
["Malédiction de la Sanssaint"] = {
1244967,
},
["Détonation cauchemardesque"] = {
1246362,
1246364,
1246365,
1246367,
},
["FX Test Aura"] = {
1248633,
},
["Désorientation d’invocation"] = {
1249755,
},
["Apeurement"] = {
1249834,
},
["Portail de faille"] = {
1249845,
1308461,
},
["Emprise du Néant"] = {
1249950,
1250419,
},
["Fuite !"] = {
1257055,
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
["Étude de pierre dressée"] = {
1258447,
},
["Nécromancie"] = {
1302109,
},
["Ouverture de portail"] = {
1259412,
},
["Toucher du tombeau"] = {
1260198,
},
["Mod Pet Spell Power Test"] = {
1260248,
},
["Crachat putride"] = {
1263738,
},
["Fardeau de guerre"] = {
1263998,
1263999,
},
["Quadricoptère"] = {
1264001,
},
["Apparition"] = {
1264530,
1266050,
1269135,
},
["Explosion d’âme"] = {
1264600,
},
["Animation des arcanes"] = {
1268813,
},
["Trait de dissimulation"] = {
1269404,
},
["Déchirure de l’âme"] = {
1269555,
1286298,
1286299,
},
["Âme fracturée"] = {
1269557,
},
["Mal"] = {
1270427,
},
["Longe de l’âme"] = {
1270498,
},
["Limite de ralentissement"] = {
1270593,
},
["Feu ombreux"] = {
1270651,
},
["Décomposition ombreuse"] = {
1271007,
},
["Expulsion ombreuse"] = {
1271008,
},
["Évacuation ombreuse"] = {
1271047,
},
["Marque ombreuse"] = {
1271352,
1294874,
},
["Effondrement ombreux"] = {
1271567,
1294914,
1294915,
1294929,
},
["Brume angoissante"] = {
1271816,
},
["Convergence de ligne tellurique"] = {
1271952,
},
["Convergence élémentaire"] = {
1271953,
},
["Renforcement du Crépuscule"] = {
1286699,
1322318,
},
["Lacération spectrale"] = {
1288462,
},
["[DNT] Shadow Bolt Visual"] = {
1288793,
},
["Conduit d’ombre"] = {
1289431,
1289433,
},
["Esprit torturé"] = {
1289435,
},
["Décomposition fleurie"] = {
1289531,
1289532,
},
["Malédiction de Courbenclume"] = {
1292602,
},
["Œil de Murloc maudit"] = {
1292675,
},
["Sinistre fétiche"] = {
1293308,
},
["Marque démoniaque"] = {
1293696,
1293697,
},
["Brume de décomposition"] = {
1293928,
},
["Singularité"] = {
1293989,
1293991,
},
["Garde de Zum’rah"] = {
1294256,
1294258,
},
["Fouet des ombres"] = {
1294431,
},
["Dernier souffle de Theka"] = {
1294626,
},
["Suffusion ombreuse"] = {
1294692,
},
["Puits de gravité"] = {
1294928,
},
["Bouleversement transplanaire"] = {
1296330,
},
["Zephras Cosmetic Vortex"] = {
1296344,
},
["Invocation de diablotin"] = {
1320183,
},
["Drain nécropile"] = {
1299735,
},
["Déferlement d’ossements"] = {
1299746,
},
["Essence enchaînée"] = {
1300241,
},
["Lunombre"] = {
1300437,
},
["Crainte affaiblissante"] = {
1300784,
},
["Bouclier antimagie"] = {
1301635,
},
["Invocation d’un essaim"] = {
1302760,
},
["Sombre prédiction d’armure de Sayge"] = {
1304771,
},
["Sombre prédiction d’intelligence de Sayge"] = {
1304772,
},
["Sombre prédiction d’esprit de Sayge"] = {
1304775,
},
["Sombre prédiction d’endurance de Sayge"] = {
1304778,
},
["Sombre prédiction d’agilité de Sayge"] = {
1304780,
},
["Sombre prédiction de force de Sayge"] = {
1304782,
},
["Malédiction du Crépuscule"] = {
1305819,
},
["Rempart des saisons perdues"] = {
1306678,
1306679,
},
["Arrachage d’âme"] = {
1307288,
},
["Défense gauche d’Umbrinoth"] = {
1309321,
},
["Défense droite d’Umbrinoth"] = {
1309323,
},
["Stridence assourdissante"] = {
1309823,
},
["Fouet du cavalier noir"] = {
1315077,
1330858,
},
["Dégâts sur la durée passifs"] = {
1315859,
},
["Calvaire"] = {
1316697,
},
["Emblème draconique imprégné"] = {
1318930,
},
["Chances de toucher avec les sorts de la créature"] = {
1319206,
},
["Hâte de la créature"] = {
1319446,
},
["Horion de l’ombre"] = {
1320509,
},
["Soins de pourriture"] = {
1321586,
},
["Coupe-cadavre"] = {
1322305,
},
["Sombre inspiration"] = {
1326168,
},
["Chaînes de Lardeur"] = {
1326548,
1326550,
},
["Éclair de Vide"] = {
1327241,
},
["Convertir"] = {
1280259,
},
["Infusion d’ombre"] = {
1280262,
1280265,
},
["Tir de l’ombre"] = {
1283365,
},
["Carapace de l’ombre"] = {
1283366,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
