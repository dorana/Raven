local _, database = ...
if database.expansion ~= "Forever" or database.spellDataLoaded then return end

local spells = {
["Toucher mortel"] = {
5,
},
["Blizzard"] = {
10,
6141,
},
["Drain de mana"] = {
5138,
6226,
1292706,
},
["Mot de pouvoir : Bouclier"] = {
17,
592,
600,
3747,
6065,
6066,
},
["Etourdir"] = {
56,
17308,
23454,
},
["Sprint (TEST)"] = {
47,
},
["Attaque sournoise"] = {
25300,
},
["Hâte"] = {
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
["Invisibilité inférieure"] = {
66,
3680,
20408,
},
["Frappe héroïque"] = {
25286,
},
["Faiblesse"] = {
89,
18381,
},
["Démembrer"] = {
1324687,
},
["Charge"] = {
1538,
},
["Chaînes de glace"] = {
113,
512,
},
["Eclair de givre"] = {
116,
205,
837,
7322,
13439,
25304,
},
["Métamorphose"] = {
28271,
28272,
434754,
},
["Nova de givre"] = {
122,
865,
6131,
463448,
},
["Oeil de Kilrogg"] = {
126,
},
["Pierre de sort"] = {
1237152,
1237156,
1237159,
},
["Chute lente"] = {
130,
12438,
},
["Respiration aquatique"] = {
131,
7178,
11789,
1316928,
1320643,
1324752,
},
["Détection de l'invisibilité"] = {
132,
2970,
},
["Boule de feu"] = {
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
["Bouclier de feu"] = {
11350,
20322,
20323,
20324,
20326,
20327,
},
["Rénovation"] = {
139,
6074,
6075,
6076,
6077,
6078,
25315,
},
["Armure de givre"] = {
7300,
7301,
},
["Corruption"] = {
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
["Lenteur"] = {
246,
6146,
},
["Invocation d'un squelette"] = {
17490,
},
["Area Death (TEST)"] = {
265,
},
["Bouclier de foudre"] = {
324,
325,
905,
945,
},
["Vague de soins"] = {
332,
547,
913,
939,
959,
25357,
},
["Sarments"] = {
339,
1062,
5195,
5196,
9852,
9853,
},
["Immolation"] = {
707,
1094,
2941,
21142,
25309,
1316865,
},
["Provocation"] = {
355,
},
["Expiation"] = {
370,
},
["Eclair"] = {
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
},
["Chaîne d'éclairs"] = {
421,
16921,
21179,
},
["Boisson"] = {
430,
431,
432,
1133,
1135,
1137,
22734,
24355,
29007,
468767,
1330734,
},
["Nourriture"] = {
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
["Restauration du mana"] = {
437,
438,
2023,
11903,
17530,
17531,
21395,
21396,
},
["Potion de soins"] = {
439,
440,
441,
2024,
4042,
17534,
450106,
450107,
},
["Cheval bai"] = {
458,
},
["Loup gris"] = {
459,
},
["Aura de dévotion"] = {
17232,
},
["Epines"] = {
467,
782,
1075,
15438,
},
["Etalon blanc"] = {
468,
16083,
},
["Etalon noir"] = {
470,
},
["Étalon palomino"] = {
471,
},
["Cheval (pinto)"] = {
472,
},
["Maladresse"] = {
5917,
},
["Délivrance de la malédiction mineure"] = {
475,
},
["Bouclier de givre"] = {
476,
490,
6642,
},
["Elémentaire d'eau"] = {
481,
766,
},
["Déverrouillage de Khadgar"] = {
491,
857,
1302297,
},
["Protection divine"] = {
498,
5573,
},
["Armure de glace"] = {
7302,
7320,
},
["Loup fantôme"] = {
519,
2645,
},
["Guérison du poison"] = {
526,
26677,
},
["Dissipation de la magie"] = {
527,
988,
16908,
},
["Guérison des maladies"] = {
528,
2870,
},
["Charme (Possession)"] = {
530,
},
["Volonté inflexible"] = {
533,
575,
910,
},
["Eclair de lave"] = {
534,
561,
900,
924,
952,
},
["Force permanente"] = {
537,
567,
},
["Annuler maladie"] = {
2871,
},
["Résistance au Feu"] = {
541,
4057,
},
["Gardien de feu"] = {
543,
},
["Marche sur l’eau"] = {
546,
11319,
461120,
1299351,
},
["Annuler poison"] = {
550,
},
["Abolir maladie"] = {
552,
},
["Rappel astral"] = {
556,
},
["Armure spirituelle"] = {
560,
902,
},
["Rédemption"] = {
574,
7328,
},
["Loup noir"] = {
578,
},
["Loup rouge"] = {
579,
16080,
},
["Grand loup des bois"] = {
580,
},
["Loup blanc"] = {
581,
},
["Châtiment"] = {
591,
598,
984,
1004,
6060,
1299631,
},
["Oubli"] = {
1292765,
},
["Invocation de nourriture"] = {
587,
597,
990,
6129,
8736,
28612,
},
["Feu intérieur"] = {
588,
602,
1006,
},
["Mot de l'ombre : Douleur"] = {
589,
594,
970,
992,
2767,
},
["Prière de soins"] = {
596,
996,
25316,
},
["Plaie funeste"] = {
603,
},
["Atténuation de la magie"] = {
604,
},
["Contrôle mental"] = {
605,
},
["Dégénérescence mentale"] = {
606,
},
["Châtiment sacré"] = {
13519,
1326019,
},
["Soins inférieurs"] = {
2052,
2053,
},
["Mot de l'ombre : Maladresse"] = {
614,
999,
},
["Sceau de puissance"] = {
626,
653,
662,
},
["Lumière sacrée"] = {
639,
647,
1026,
1042,
3472,
25292,
},
["Bouclier divin"] = {
642,
1020,
},
["Ebullition"] = {
650,
655,
661,
},
["Création de Pierre de soins (supérieure)"] = {
657,
},
["Peur"] = {
5782,
6213,
6215,
},
["Élixir de défense mineure"] = {
673,
},
["Désarmement"] = {
11879,
13534,
},
["Trait de l'ombre"] = {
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
},
["Peau de démon"] = {
696,
},
["Invocation d'un diablotin"] = {
1366,
},
["Drain de vie"] = {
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
423304,
446317,
461683,
461684,
468184,
1213862,
1213874,
1214208,
1220711,
},
["Invocation d'un chasseur corrompu"] = {
8176,
8712,
8717,
},
["Création de pierre d'âme"] = {
693,
},
["Invocation d'un marcheur du Vide"] = {
1385,
7728,
9221,
9222,
25112,
},
["Sommeil"] = {
700,
1090,
3069,
9160,
448572,
461324,
},
["Eclair de feu"] = {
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
},
["Malédiction de faiblesse"] = {
702,
1108,
6205,
8552,
},
["Armure démoniaque"] = {
706,
1086,
},
["Invocation d'une succube"] = {
1403,
8674,
9223,
9224,
},
["Invocation d’incube"] = {
366881,
366894,
366902,
},
["Tranquillité"] = {
740,
461718,
},
["Poison"] = {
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
["Premiers soins"] = {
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
},
["Captation de vie"] = {
755,
3698,
3699,
3700,
},
["Pierre de feu"] = {
758,
17945,
17947,
17949,
},
["Invocation d'une agate de mana"] = {
759,
},
["Lucioles"] = {
770,
778,
1070,
13424,
13752,
},
["Pourfendre"] = {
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
["Récupération"] = {
774,
1058,
1430,
2090,
8070,
25299,
},
["Abolir la magie"] = {
776,
},
["Esquive miraculeuse"] = {
789,
},
["Ferveur"] = {
806,
},
["Feu de camp basique"] = {
1307227,
},
["Résistance"] = {
2380,
11364,
},
["Méditation"] = {
1248756,
},
["Intrépide"] = {
12733,
},
["Thé vert"] = {
833,
},
["Armure inférieure"] = {
834,
},
["Charme des flots"] = {
835,
},
["Forme éthérée"] = {
842,
3559,
},
["Métamorphose : mouton"] = {
851,
},
["Sceau de piété"] = {
864,
3093,
3094,
},
["Exorcisme"] = {
879,
5614,
5615,
},
["Invisibilité"] = {
885,
11392,
440505,
},
["Création de Potion de ferveur"] = {
898,
},
["Coup de tonnerre"] = {
926,
6343,
13532,
},
["Gardien sacré"] = {
936,
},
["Explosion mentale"] = {
950,
},
["Rappel astral (groupe)"] = {
967,
},
["Protection contre le Sacré"] = {
973,
7245,
17545,
},
["Protection contre l'Ombre"] = {
976,
7242,
17548,
},
["Plaie d'agonie"] = {
980,
},
["Mot de l'ombre : Désarroi"] = {
1003,
3086,
},
["Amplification de la magie"] = {
1008,
},
["Plaie d’agonie"] = {
1014,
6217,
},
["Bénédiction de protection"] = {
1022,
5599,
},
["Sceau de fureur"] = {
1037,
},
["Sacrifice"] = {
20381,
20382,
20383,
20384,
20385,
20386,
},
["Captation de mana"] = {
1101,
},
["Sceau de sagesse"] = {
1105,
3713,
7327,
},
["Inferno"] = {
1122,
},
["Marque du fauve"] = {
1126,
5232,
5234,
6756,
},
["Protection de Cristal"] = {
1138,
},
["Œil de glace"] = {
1139,
},
["Purification"] = {
1152,
17550,
450105,
1314297,
},
["Résistance au Givre"] = {
4077,
},
["Mot de pouvoir : Robustesse"] = {
1244,
1245,
2791,
},
["Connexion"] = {
1454,
1455,
1456,
},
["Intelligence des arcanes"] = {
1459,
1460,
1461,
},
["Esprit ardent"] = {
3693,
},
["Fusée éclairante"] = {
10113,
},
["Hébétement"] = {
13496,
},
["Enrager"] = {
12686,
446327,
},
["Lévitation"] = {
1706,
},
["Malédiction des langages"] = {
1714,
},
["Camouflage"] = {
460228,
1300180,
},
["Ignition"] = {
1940,
},
["Transfert"] = {
1953,
},
["Feinte"] = {
25302,
},
["Morsure de serpent"] = {
25295,
},
["Résurrection"] = {
2006,
2010,
},
["Esprit ancestral"] = {
2008,
},
["Forge"] = {
18711,
},
["Soins"] = {
2054,
2055,
6063,
6064,
10577,
14053,
1317424,
},
["Soins supérieurs"] = {
2060,
25314,
},
["Totem incendiaire"] = {
8200,
},
["Vision télépathique"] = {
2096,
},
["Eviscération"] = {
31016,
},
["Choc de flammes"] = {
2120,
2121,
18816,
},
["Gel"] = {
18799,
27867,
},
["Trait de feu"] = {
2136,
2137,
2138,
29644,
461896,
1314069,
1316039,
},
["Contresort"] = {
2139,
29443,
},
["Cape d'hiver légère"] = {
2156,
},
["Bottes d'hiver légères"] = {
2157,
},
["Bottes élégantes en cuir"] = {
2158,
},
["Pourpoint blanc en cuir"] = {
2163,
},
["Gants élégants en cuir"] = {
2164,
},
["Tunique noire en cuir"] = {
2169,
},
["Élixir de Force mineure"] = {
1245249,
},
["Elixir d'Agilité inférieure"] = {
2333,
},
["Elixir de Robustesse mineure"] = {
2334,
},
["Potion de Rapidité"] = {
2335,
},
["Breuvage des langages"] = {
2336,
2365,
},
["Sanctuaire"] = {
22850,
463105,
},
["Création de Pierre de sort"] = {
2362,
},
["Force inférieure"] = {
2367,
},
["Potion de régénération"] = {
2370,
22729,
},
["Agilité inférieure"] = {
2374,
},
["Intelligence inférieure"] = {
3166,
},
["Vie"] = {
2378,
},
["Vitesse"] = {
2379,
14530,
22863,
462149,
1213972,
},
["Resistance (OLD)"] = {
2381,
},
["Robe rouge en lin"] = {
2389,
},
["Robe grise en laine"] = {
2403,
},
["Coup étourdissant"] = {
15283,
},
["Tourte au foie de Broche-tripes"] = {
2542,
},
["Ragoût de la marche de l'Ouest"] = {
2543,
},
["Pince de crabe farcie"] = {
2545,
},
["Goulash des Carmines"] = {
2547,
},
["Côtes de porc aux herbes"] = {
2548,
},
["Kébab de loup assaisonné"] = {
2549,
},
["Cuisinier (expert)"] = {
19886,
},
["Affûtage de lame"] = {
2828,
},
["Horion"] = {
2606,
2607,
2608,
2609,
2610,
26415,
1213355,
},
["Tempête de foudre"] = {
3087,
3088,
3214,
},
["Plastron runique en cuivre"] = {
2667,
},
["Brassards grossiers en bronze"] = {
2671,
},
["Cuirasse en bronze argenté"] = {
2673,
},
["Choc"] = {
1218360,
},
["Délivrance de la malédiction"] = {
2782,
3750,
},
["Côtes de sanglier à la bière"] = {
2795,
},
["Colère divine"] = {
2812,
},
["Poison mortel"] = {
2823,
},
["Poison mortel II"] = {
2824,
},
["DONOTREUSE"] = {
2826,
2827,
},
["Affûtage de lame II"] = {
2829,
},
["Affûtage de lame III"] = {
2830,
},
["+8 à l’Armure, +1 à l’Endurance"] = {
2831,
},
["+16 à l’armure, +2 à l’endurance"] = {
2832,
},
["Renfort d’armure lourd"] = {
2833,
},
["Renvoi des morts-vivants"] = {
2878,
5627,
},
["Abolir le poison"] = {
2893,
14253,
},
["Feu stellaire"] = {
25298,
},
["Flèche de feu"] = {
29638,
},
["Malédiction de Stalvan"] = {
13524,
},
["Perfectionnement d'arme contondante"] = {
3112,
},
["Perfectionnement d'arme contondante II"] = {
3113,
},
["Perfectionnement d'arme contondante III"] = {
3114,
},
["Rage"] = {
6612,
9174,
},
["Agilité"] = {
3160,
8115,
8116,
8117,
11328,
12174,
},
["Force"] = {
3164,
8118,
8119,
8120,
12179,
},
["Intelligence"] = {
8096,
8097,
8098,
12176,
},
["Invulnérabilité"] = {
3169,
},
["Élixir de sang de Troll mineur"] = {
3219,
},
["Potion de résistance à la magie mineure"] = {
3172,
},
["Potion de purification du poison"] = {
3174,
},
["Potion d'invulnérabilité limitée"] = {
3175,
},
["Élixir de sang de Troll inférieur"] = {
3222,
},
["Élixir de force d’ogre"] = {
3188,
},
["Appel d'un esprit"] = {
3218,
},
["Armure"] = {
3220,
8091,
8094,
8095,
11349,
12175,
},
["Élixir de sang de Troll"] = {
3223,
3451,
},
["Elixir d'Agilité mineure"] = {
3230,
},
["QAEnchant Cloak +3 Agility"] = {
3231,
},
["Forme de goule"] = {
1220560,
},
["Poignard mortel en bronze"] = {
3295,
},
["Puissant marteau en fer"] = {
3297,
},
["Lorica en cuivre"] = {
3321,
},
["Gantelets ornés en cuivre"] = {
3325,
},
["Epaulières en bronze argenté"] = {
3330,
},
["Bottes en fer émeraude"] = {
3334,
},
["Gantelets en fer émeraude"] = {
3336,
},
["Fouet de flammes"] = {
27656,
462385,
},
["Invocation d'un gryphon"] = {
3363,
},
["Ouverture"] = {
3366,
6249,
6658,
6802,
8917,
21248,
21288,
423632,
461679,
463320,
},
["Steak de crocilisque"] = {
3370,
},
["Boudin"] = {
3371,
},
["Soupe aux ailerons de murloc"] = {
3372,
},
["Gombo de crocilisque"] = {
3373,
},
["Omelette au goût étrange"] = {
3376,
},
["Tourte d'araignée fondante"] = {
3377,
},
["Rosser"] = {
21919,
},
["Poison corrosif"] = {
13526,
1292657,
},
["Steak de grand ours"] = {
3397,
},
["Côtelettes de lion épicées"] = {
3398,
},
["Délicieux steak de lion"] = {
3399,
},
["Bisque de tortue apaisante"] = {
3400,
},
["Rune d'ouverture"] = {
3407,
},
["Poison affaiblissant"] = {
3408,
11202,
},
["Huile des ténèbres"] = {
3449,
3594,
},
["Élixir de robustesse inférieure"] = {
3450,
},
["Breuvage de détection de l’invisibilité inférieure"] = {
3453,
},
["Huile glaciale"] = {
3454,
3595,
},
["Epée courte en fer trempé"] = {
3492,
},
["Serpentine de jade"] = {
3493,
},
["Solide maillet en fer"] = {
3494,
},
["Destructeur en fer doré"] = {
3495,
},
["Epée d'acier lunaire"] = {
3496,
},
["Tigresse glaciale"] = {
3497,
},
["Gigantesque hache en fer"] = {
3498,
},
["Croissant des ombres"] = {
3500,
},
["Camail en écailles dorées"] = {
3503,
439126,
},
["Epaulières en fer émeraude"] = {
3504,
},
["Epaulières en écailles dorées"] = {
3505,
},
["Jambières en écailles dorées"] = {
3507,
439132,
},
["Cuirasse en écailles dorées"] = {
3511,
439124,
},
["Bottes en acier poli"] = {
3513,
},
["Bottes en écailles dorées"] = {
3515,
439122,
},
["Bénédiction de la source sacrée"] = {
3591,
},
["Guérit les affections"] = {
3592,
},
["Vie II"] = {
3593,
},
["Libération de Yenniku"] = {
3607,
},
["Déverrouiller le Pied de Maury"] = {
3670,
},
["Focalisation"] = {
3678,
18803,
},
["Sceau de Rétribution"] = {
3694,
3695,
},
["Tourment"] = {
20317,
20377,
20378,
20379,
20380,
446390,
450109,
},
["Croc de Gahz’rilla"] = {
3742,
},
["Sac vert en laine"] = {
3758,
},
["Gilet d'homme des collines en cuir"] = {
3762,
},
["Gants noirs en cuir"] = {
3765,
},
["Ceinture d'homme des collines"] = {
3767,
},
["Epaulières noires en cuir"] = {
3769,
},
["Gants barbares"] = {
3771,
},
["Armure verte en cuir"] = {
3772,
},
["Armure de gardien"] = {
3773,
},
["Ceinture de gardien"] = {
3775,
439112,
},
["Brassards de gardien en cuir"] = {
3777,
439110,
},
["Ceinture en cuir clouté de gemmes"] = {
3778,
},
["Ceinture barbare"] = {
3779,
},
["Nuage empoisonné"] = {
11790,
435169,
},
["Cape en laine épaisse"] = {
3844,
},
["Bottes rouges en laine"] = {
3847,
},
["Epaulières renforcées en laine"] = {
3849,
},
["Pantalon du phénix"] = {
3851,
},
["Gants azur en soie"] = {
3854,
},
["Mules en soie d'araignée"] = {
3856,
},
["Capuche d'enchanteur"] = {
3857,
},
["Chaperon des ombres"] = {
3858,
},
["Bottes de l'enchanteur"] = {
3860,
},
["Cape glaciale"] = {
3862,
},
["Ceinture de l'araignée"] = {
3863,
},
["Ceinture de l'étoile"] = {
3864,
},
["Gants du phénix"] = {
3868,
},
["Chemise jaune vif"] = {
3869,
},
["Chemise noire en soie"] = {
3870,
},
["Riche chemise violette en soie"] = {
3872,
},
["Chemise noire de bretteur"] = {
3873,
},
["Dynamite basique"] = {
4054,
},
["Bombe grossière en cuivre"] = {
4064,
},
["Ecureuil mécanique"] = {
3928,
4055,
},
["Dynamite grossière"] = {
4061,
},
["Leurre"] = {
4071,
},
["Petite charge d'hydroglycérine"] = {
3933,
4056,
},
["Grande bombe en cuivre"] = {
4065,
},
["Espingole amoureusement construite"] = {
3939,
},
["Lunettes des ombres"] = {
3940,
},
["Petite bombe en bronze"] = {
4066,
},
["Pare-flammes"] = {
3944,
},
["Dynamite puissante"] = {
4062,
},
["Grande bombe en bronze"] = {
4067,
},
["Recombobulateur mineur"] = {
3952,
},
["Carabine vise-lune"] = {
3954,
},
["Mouton explosif"] = {
4074,
},
["Pare-glace"] = {
3957,
},
["Rayon discombobulateur"] = {
3959,
},
["Mortier portable en bronze"] = {
3960,
},
["Grenade en fer"] = {
4068,
},
["Leurre perfectionné"] = {
4072,
},
["Monocle d'artisan"] = {
3966,
},
["Grande bombe en fer"] = {
4069,
},
["Mine gobeline"] = {
3968,
4100,
},
["Petit dragon mécanique"] = {
3969,
4073,
23076,
},
["Système d'occultation gnome"] = {
3971,
},
["Grande charge d'hydroglycérine"] = {
3972,
4075,
},
["Lunette basique"] = {
3974,
},
["Lunette standard"] = {
3975,
},
["Lunette de précision"] = {
3976,
3979,
},
["Discombobuler"] = {
4060,
},
["Moissonneur compact"] = {
4078,
},
["Occultation"] = {
4079,
},
["Aile de busard grillée"] = {
4094,
},
["Harnais en peau de raptor"] = {
4096,
},
["Ceinture en peau de raptor"] = {
4097,
},
["Bannir un Exilé ardent"] = {
4130,
},
["Bannir un Exilé grimpeur"] = {
4131,
},
["Bannir un Exilé foudroyant"] = {
4132,
},
["Invocation de Myzrael"] = {
4141,
},
["Détection de gemmes elfiques"] = {
4152,
},
["La ruse du raptor"] = {
4318,
},
["Lancer de rocher"] = {
23065,
},
["Activation des défenses"] = {
4239,
},
["Blessure mortelle"] = {
10373,
18206,
21140,
467167,
},
["SORT DE QUETE DE CHU"] = {
4506,
},
["Potion de soins mineure décolorée"] = {
4508,
1244863,
},
["Changement de phase"] = {
20329,
},
["Pluie de feu"] = {
5740,
6219,
},
["Bouclier de pierre"] = {
4941,
},
["Potion de Bouclier de pierre inférieure"] = {
4942,
},
["Invocation de Dagun"] = {
4945,
},
["Casser l’outil"] = {
4954,
},
["Poing de pierre"] = {
21951,
1294794,
},
["Création de Potion de Ferveur (Nouveau)"] = {
4960,
},
["Purifier le puits Winterhoof"] = {
4975,
},
["Remplissage"] = {
4976,
6609,
6610,
6611,
6803,
11758,
16073,
16077,
18397,
25855,
1278974,
},
["Purifier le puits Thunderhorn"] = {
4977,
},
["Purifier le puits Wildmane"] = {
4978,
},
["Appel de visions"] = {
4981,
},
["Dresser un pilier"] = {
4982,
},
["Epuration"] = {
4987,
},
["Tir"] = {
1225481,
},
["Stormstout"] = {
5020,
},
["Bière trogg"] = {
5021,
},
["Fuir"] = {
5024,
},
["Perturbation"] = {
5099,
},
["Explosion de Spores"] = {
5100,
},
["Absorption de coup"] = {
5102,
},
["Ouverture du coffre à butin"] = {
5107,
},
["Bombe éclairante"] = {
5134,
8243,
},
["Explosion"] = {
5140,
},
["Projectiles des arcanes"] = {
5143,
5144,
5145,
25345,
},
["Ranimer le Rat fouisseur"] = {
5161,
},
["Collecter les oeufs de silithide"] = {
5166,
},
["Déguisement de Défias"] = {
5169,
},
["Colère"] = {
5177,
5178,
5179,
5180,
6780,
18104,
},
["Toucher guérisseur"] = {
5186,
5187,
5188,
5189,
6778,
25297,
},
["Graines de plante"] = {
5206,
},
["Cri de guerre"] = {
25289,
},
["Sac en peau de kodo"] = {
5244,
},
["Tonnebière"] = {
5257,
},
["Déguisement de pirate des mers du Sud"] = {
5264,
},
["Déguisment de trogg Brisepierre"] = {
5265,
},
["Déguisement de membre du Syndicat"] = {
5266,
},
["Déguisement de sorcier de Dalaran"] = {
5267,
},
["Déguisement de nain Sombrefer"] = {
5268,
},
["Plume de raptor"] = {
5316,
},
["Totem guérisseur"] = {
8201,
},
["Récupération du mana"] = {
5405,
10052,
10057,
10058,
18385,
},
["Récupération du mana II"] = {
9253,
},
["Fendre armure"] = {
15280,
},
["Détection des démons"] = {
5500,
11407,
},
["Détection des morts-vivants"] = {
5502,
11389,
},
["Invocation d'eau"] = {
5504,
5505,
5506,
6127,
},
["Immunité : Immobiliser/Ralentir/Etourdir"] = {
5579,
},
["Fureur du Bogling"] = {
5665,
},
["Invocation d'un sylvain"] = {
5666,
},
["Totem Fontaine de mana"] = {
24854,
1300667,
},
["Respiration interminable"] = {
5697,
},
["Création de Pierre de soins"] = {
5699,
6202,
},
["Pierre de soin"] = {
5720,
},
["Pierre de soin supérieure"] = {
5723,
},
["Poison de distraction mentale"] = {
5761,
},
["Création d'une coupe de divination"] = {
5809,
9489,
},
["Puissance du feu"] = {
7844,
},
["Puissance du givre"] = {
21920,
},
["Puissance de l'ombre"] = {
11474,
},
["Bière coupée"] = {
5909,
},
["Puissance sacrée"] = {
1310077,
},
["Invocation d'un sabre-fantôme"] = {
6084,
},
["Perce-armure"] = {
17315,
434837,
1293005,
},
["Punch du raptor"] = {
6114,
},
["Transi"] = {
16927,
},
["Gardien de givre"] = {
28609,
},
["Double vue"] = {
6196,
},
["Gardien de l'ombre"] = {
6229,
28610,
},
["Incinération"] = {
6234,
1297921,
},
["Forme de traquelune"] = {
6298,
},
["Tir du canon"] = {
6250,
17199,
},
["Invocation de canon écarlate"] = {
6251,
1300668,
},
["Pierre de soin mineure"] = {
6262,
},
["Pierre de soin inférieure"] = {
6263,
},
["Humus rampant"] = {
18289,
},
["Enchanter : Eclat flamboyant"] = {
6296,
},
["Pacte de sang"] = {
20318,
20319,
20320,
20321,
20397,
},
["Sort du Parchemin de divination"] = {
6310,
},
["Gardien de peur"] = {
6346,
},
["Séduction"] = {
20407,
},
["Baiser apaisant"] = {
20403,
20404,
20405,
20406,
},
["Forme de furbolg"] = {
6405,
1214179,
},
["Kébab d'araignée kaldorei"] = {
6412,
},
["Surprise du scorpide"] = {
6413,
},
["Viande de kodo rôtie"] = {
6414,
},
["Filet de furie"] = {
6415,
},
["Brouet de trotteur"] = {
6416,
},
["Brouet de rat"] = {
6417,
},
["Queue de lézard croquante"] = {
6418,
},
["Venaison dégraissée"] = {
6419,
},
["QAEnchant Cloak +10 Shadow Resistance"] = {
6476,
},
["Soupe de palourdes"] = {
6501,
},
["Détection de l'invisibilité inférieure"] = {
6512,
},
["Marteau iridescent"] = {
6518,
},
["Déverrouillage"] = {
6527,
10738,
1277271,
},
["Ouverture du coffre de Benedict"] = {
6529,
},
["Volée de coups"] = {
13491,
},
["Vengeance"] = {
25288,
},
["Grande rage"] = {
6613,
},
["Libre action"] = {
6615,
},
["Potion de Rage"] = {
6617,
},
["Potion de Grande rage"] = {
6618,
},
["Placer le brouillard toxique"] = {
6620,
},
["Potion de libre action"] = {
6624,
},
["Placer une charge NG-5 (Bleue)"] = {
6626,
},
["Explosion télécommandée"] = {
6627,
6656,
},
["Placer une Charge NG-5 (Rouge)"] = {
6630,
},
["Jument alezane"] = {
6648,
},
["Toxine instantanée"] = {
6650,
6651,
},
["Loup redoutable"] = {
6653,
},
["Loup brun"] = {
6654,
},
["Feu rouge"] = {
6668,
},
["Sac rouge en lin"] = {
6686,
},
["Sac rouge en laine"] = {
6688,
},
["Robe d'Arcana"] = {
6692,
},
["Sac vert en soie"] = {
6693,
},
["Sac noir en soie"] = {
6695,
},
["Ceinture en écailles de murloc"] = {
6702,
},
["Cuirasse en écailles de murloc"] = {
6703,
},
["Armure épaisse de murloc"] = {
6704,
},
["Brassards en écailles de murloc"] = {
6705,
},
["Placer une carcasse de lion"] = {
6717,
},
["Lumière d'Elune"] = {
6724,
},
["Silence"] = {
18278,
1293654,
},
["Champignon empoisonné"] = {
6727,
},
["Fièvre collective"] = {
6758,
},
["Bélier gris"] = {
6777,
},
["Inondation"] = {
6805,
},
["Force de pierre"] = {
12731,
},
["Bélier noir"] = {
6896,
17461,
},
["Bélier bleu"] = {
6897,
},
["Bélier blanc"] = {
6898,
},
["Bélier brun"] = {
6899,
},
["Eternuer"] = {
6902,
},
["Invocation d'un écureuil Sniffetarin"] = {
6918,
},
["Bénédiction de sacrifice"] = {
6940,
},
["Connexion à la caméra de gnome"] = {
6974,
},
["Connexion de caméra de Goblin"] = {
7023,
},
["Furtivité"] = {
473544,
},
["Chiffon à poussière"] = {
7108,
},
["Illusion (passif)"] = {
469985,
},
["Pantalon élégant en cuir"] = {
7133,
},
["Jambières barbares"] = {
7149,
},
["Cape de gardien"] = {
7153,
},
["Potion de soins supérieure"] = {
1244434,
},
["Aiguillon de diablosaure"] = {
7211,
},
["Ardeur de palourde géante"] = {
7213,
},
["Eperons en mithril"] = {
9783,
9964,
},
["Pointe de bouclier en fer"] = {
7216,
7221,
},
["Contrepoids d’arme"] = {
7218,
},
["Immuniser contre le Désarmement"] = {
7219,
469348,
},
["Dragonne"] = {
7220,
},
["Contrepoids en fer"] = {
7222,
},
["Dragonne en acier"] = {
7224,
},
["Protection contre le Feu"] = {
7233,
12561,
17543,
29432,
},
["Protection contre le Givre"] = {
7239,
17544,
},
["Protection contre la Nature"] = {
7254,
17546,
},
["Potion de protection contre le Sacré"] = {
7255,
},
["Potion de protection contre l'Ombre"] = {
7256,
},
["Potion de protection contre le Feu"] = {
7257,
},
["Potion de protection contre le Givre"] = {
7258,
},
["Potion de protection contre la Nature"] = {
7259,
},
["Souffler dans la Corne des Maraudine"] = {
7285,
},
["Food (TEST)"] = {
7291,
},
["Aura de vindicte"] = {
420998,
},
["Recombobuler"] = {
18805,
23064,
},
["Rougeoiement"] = {
7363,
},
["Torche légère"] = {
7364,
},
["Huile de foie de poisson"] = {
7396,
},
["Test Affûtage de lame"] = {
7407,
},
["Enchantement de brassards (Endurance médiocre)"] = {
7418,
},
["Enchantement de plastron (Endurance médiocre)"] = {
7420,
},
["Ench. de plastron (Absorption mineure)"] = {
7426,
},
["Ench. de bracelets (Déviation mineure)"] = {
7428,
},
["Enchantement de plastron (Intelligence mineure)"] = {
7443,
},
["Imprégnation de plastron - Esprit mineur"] = {
7451,
},
["Ench. de cape (Résistance mineure)"] = {
7454,
},
["Ench. de bracelets (Endurance mineure)"] = {
7457,
},
["Esprit augmenté 05"] = {
7499,
},
["Gilet rouge en lin"] = {
7629,
},
["Gilet bleu en lin"] = {
7630,
},
["Robe bleue en lin"] = {
7633,
},
["Robe verte en laine"] = {
7636,
},
["Salopette bleue"] = {
7639,
},
["Robe d'adepte supérieur"] = {
7643,
},
["Potion de Bethor"] = {
7669,
},
["Ajoute des dégâts de Feu – Arme 02"] = {
7711,
},
["Ajoute des dégâts de Feu – Arme 04"] = {
7721,
},
["Pêche (expert)"] = {
19889,
},
["Ench. d'arme 2M (impact mineur)"] = {
7745,
},
["Enchantement de plastron (Endurance inférieure)"] = {
7748,
},
["Goujon brillant"] = {
7751,
},
["Maquereau ombré"] = {
7752,
},
["Lutjan à longue mâchoire"] = {
7753,
},
["Délice de furie du loch"] = {
7754,
},
["Poisson-chat moustachu"] = {
7755,
},
["Ench. de bracelets (Esprit mineur)"] = {
7766,
},
["Ench. de cape (Protection mineure)"] = {
7771,
},
["Enchantement de plastron (Intelligence inférieure)"] = {
7776,
},
["Ench. de bracelets (Agilité mineure)"] = {
7779,
},
["Ench. de bracelets (Force mineure)"] = {
7782,
},
["Ench. d'arme (Tueur de bête mineur)"] = {
7786,
},
["Ench. d'arme (Frappe mineure)"] = {
7788,
},
["Ench. d'arme 2M (Intelligence inférieure)"] = {
7793,
},
["Fouet de la douleur"] = {
20398,
20399,
20400,
20401,
20402,
},
["Thon arc-en-ciel"] = {
7827,
},
["Morue rochécaille"] = {
7828,
},
["Vitesse de nage"] = {
7840,
},
["Endurance"] = {
8099,
8100,
8101,
12178,
},
["Enchantement de plastron (Endurance)"] = {
7857,
},
["Ench. de bracelets (Esprit inférieur)"] = {
7859,
},
["Ench. de cape (Résistance au Feu inf.)"] = {
7861,
},
["Ench. de bottes (Endurance mineure)"] = {
7863,
},
["Ench. de bottes (Agilité mineure)"] = {
7867,
},
["Chemise bleue d'apparat"] = {
7892,
},
["Chemise verte d'apparat"] = {
7893,
},
["Capturer un Esprit"] = {
7914,
},
["Premiers soins (expert)"] = {
19903,
},
["Bandage épais en soie"] = {
7929,
},
["Anti-venin"] = {
7932,
},
["Sérum anti-venin supérieur"] = {
7933,
7935,
},
["Cape en écailles de déviant"] = {
7953,
},
["Gants en écailles de déviant"] = {
7954,
},
["Ceinture en écailles de déviant"] = {
7955,
},
["Placer un pendentif"] = {
8001,
},
["Vague de soins inférieurs"] = {
28849,
},
["Horion de flammes"] = {
29228,
},
["Poisson déviant"] = {
8063,
},
["Totem de Peau de pierre"] = {
8199,
},
["Totem de Force de la Terre"] = {
25361,
},
["Verroterie brillante"] = {
8087,
},
["Asticots"] = {
8088,
},
["Attracteur de poissons aquadynamique"] = {
8089,
},
["Verroterie"] = {
8090,
},
["Esprit"] = {
8112,
8113,
8114,
12177,
},
["Voie de Protecteur"] = {
8121,
},
["Zèle"] = {
8191,
},
["Vision du sapta"] = {
8202,
8898,
8899,
8900,
},
["Agrandir"] = {
8212,
},
["Délice de déviant"] = {
8213,
8238,
},
["Elixir de Taille de géant"] = {
8240,
},
["Maléfice vaudou"] = {
8277,
},
["Détection du camouflage"] = {
12608,
},
["Bâton de commandement de Sniffetarin"] = {
8283,
},
["Illusion permanente de Gelée"] = {
8299,
},
["Piège"] = {
8312,
},
["Succube Illusion Permanente"] = {
8315,
},
["Gilet Lueur-de-lune"] = {
8322,
},
["Chasseur elfe Illusion permanente"] = {
8324,
},
["Dynamite Ev-Lan"] = {
8331,
8339,
23000,
},
["Défibriller"] = {
8342,
22999,
435532,
},
["Télécommande universelle"] = {
8344,
},
["Bénédiction de Julie"] = {
8348,
},
["Illusion permanente Ombre"] = {
8357,
},
["Illusion permanente de dragonnet rêveur"] = {
8360,
},
["Cotte d'anneaux de Forgefer"] = {
8366,
},
["Cuirasse de Forgefer"] = {
8367,
},
["Gantelets de Forgefer"] = {
8368,
},
["QAEnchant Gloves +5 Mining"] = {
8375,
},
["Ronces"] = {
1297378,
},
["Sabre-de-givre rayé"] = {
8394,
},
["Raptor émeraude"] = {
8395,
},
["Lumière d’Uther"] = {
8397,
},
["Ouvrerture du coffre"] = {
8517,
},
["Oeil de poisson aquadynamique"] = {
8532,
},
["Symbole de vie"] = {
8593,
},
["Oeufs aux herbes"] = {
8604,
},
["Viande d'ours fumée"] = {
8607,
},
["Dépeçage"] = {
1300763,
},
["Voie du berserker"] = {
8616,
},
["Poison instantané"] = {
8679,
},
["Poison instantané II"] = {
8686,
},
["Poison instantané III"] = {
8688,
},
["Pierre de foyer"] = {
8690,
1315212,
},
["Poison de distraction mentale II"] = {
8693,
},
["Vitesse de nage 15"] = {
8747,
},
["Bottes des ténèbres"] = {
8778,
},
["Mains des ténèbres"] = {
8780,
},
["Gants de vraie foi"] = {
8782,
},
["Armure verte en soie"] = {
8784,
},
["Cape azur en soie"] = {
8786,
},
["Cape cramoisie en soie"] = {
8789,
},
["Epaulières cramoisies en soie"] = {
8793,
},
["Epaulières d'azur"] = {
8795,
},
["Ceinture terrestre en soie"] = {
8797,
439091,
},
["Robe cramoisie en soie"] = {
8802,
439085,
},
["Totem de Grâce aérienne"] = {
25359,
},
["Tibia courbé"] = {
8856,
},
["Bottes-fusées gobelines"] = {
8892,
8895,
},
["Purification sacrée"] = {
8913,
},
["Remplir la Flasque de Jennea"] = {
8919,
},
["Eclat lunaire"] = {
8921,
8924,
8925,
8926,
},
["Rétablissement"] = {
8936,
},
["Cheval squelette"] = {
8980,
},
["Remplir la flasque de Deino"] = {
9052,
},
["Créer Totems de Witherbark"] = {
9055,
},
["Pantalon en cuir robuste"] = {
9064,
},
["Cape de dragonnet noir"] = {
9070,
},
["Gants en cuir de dragonnet rouge"] = {
9072,
},
["Créer un Coffre"] = {
9082,
},
["Ver mangeur de chair"] = {
9092,
},
["Chants de manifestation"] = {
9095,
},
["Crochetage 5"] = {
9133,
},
["Gants d'herboriste"] = {
9146,
},
["Epaulières terrestres en cuir"] = {
9147,
},
["Gants de chapardeur"] = {
9148,
},
["Gants terrestres lourds"] = {
9149,
},
["Se soigner"] = {
9163,
},
["Lever le sceau"] = {
9172,
},
["Vitesse de course"] = {
9175,
},
["Fracas sacré"] = {
9176,
},
["Jambières en cuir mat"] = {
9195,
},
["Armure de dragonnet vert"] = {
9197,
},
["Brassards de dragonnet vert"] = {
9202,
},
["Bottes mates"] = {
9207,
},
["Bottes de rapidité"] = {
9208,
},
["Récupération du mana I"] = {
9252,
},
["Télécommande universelle gnome"] = {
9269,
},
["Défibrillateur gobelin"] = {
9273,
},
["Place un piège à ours"] = {
9437,
},
["Restauration d'énergie"] = {
9512,
},
["Thé de chardon"] = {
9513,
},
["Invocation d'un chien de chasse"] = {
9515,
},
["Flammes incendiaires"] = {
1227369,
},
["Verrouillage"] = {
468388,
},
["Bâton clé de Uldaman"] = {
9577,
},
["Echantillon d’eau"] = {
9583,
9584,
9586,
},
["Attacher le médaillon à la hampe"] = {
9594,
},
["Attacher la hampe au médaillon"] = {
9595,
},
["Tempête de lames"] = {
9632,
1231547,
},
["Canal de thaumaturgie"] = {
9712,
},
["Immuniser contre les sorts d'immobilisation"] = {
9774,
},
["Soin personnel 22 (proc)"] = {
9778,
},
["Pointe de bouclier en mithril"] = {
9781,
9939,
},
["Corruptrice"] = {
9796,
},
["Bouclier sacré"] = {
9800,
},
["Frappe fantôme"] = {
9806,
},
["Epaulières barbares en fer"] = {
9811,
},
["Cuirasse barbare en fer"] = {
9813,
},
["Casque barbare en fer"] = {
9814,
},
["Bottes barbares en fer"] = {
9818,
},
["Gants barbares en fer"] = {
9820,
},
["Affûtage de lame IV"] = {
9900,
},
["Perfectionnement d'arme contondante IV"] = {
9903,
},
["Jambières lourdes en mithril"] = {
9933,
},
["Brassards en plaques de mithril"] = {
9937,
},
["Gants en plaques de mithril"] = {
9942,
},
["Jambières ornées en mithril"] = {
9945,
},
["Gants ornés en mithril"] = {
9950,
},
["Epaulières ornées en mithril"] = {
9952,
},
["Jambières de guerre orques"] = {
9957,
},
["Épaulières en plaques de mithril"] = {
9966,
},
["Heaume lourd en mithril"] = {
9970,
},
["Cuirasse ornée en mithril"] = {
9972,
},
["Polly mange le B.G.A.C."] = {
9976,
},
["Bottes ornées en mithril"] = {
9979,
},
["Heaume orné en mithril"] = {
9980,
},
["Hache lumineuse bleue"] = {
9995,
},
["Lame corrompue en mithril"] = {
9997,
},
["Antidote du Toucher de Zanzil"] = {
10723,
},
["Rapière éblouissante en mithril"] = {
10005,
},
["Marteau runique en mithril"] = {
10009,
},
["Kriss d'ébène"] = {
10013,
},
["Portail : Hurlevent"] = {
10059,
},
["Tempête de sable"] = {
446389,
451415,
},
["Folie de Fizzule"] = {
10137,
},
["Renfort d’armure épais"] = {
10344,
},
["Peau de basilic"] = {
10351,
},
["Effet du snack Scooby"] = {
10369,
},
["Lacérations"] = {
10370,
},
["Sacrifier la filière"] = {
10459,
},
["Chapeau de cuir confortable"] = {
10490,
},
["Gants en écailles de tortue"] = {
10509,
439118,
},
["Epaulières de la nuit"] = {
10516,
},
["Robe du grand vaudou"] = {
10520,
439108,
},
["Cuirasse armée du scorpide"] = {
10525,
},
["Epaulières en cuir sauvage"] = {
10529,
},
["Masque du grand vaudou"] = {
10531,
439105,
},
["Brassards armés du scorpide"] = {
10533,
},
["Gants armés du scorpide"] = {
10542,
},
["Gilet en cuir sauvage"] = {
10544,
},
["Casque en cuir sauvage"] = {
10546,
},
["Cape de la nuit"] = {
10550,
},
["Bottes armées du scorpide"] = {
10554,
},
["Pantalon du grand vaudou"] = {
10560,
},
["Cape du grand vaudou"] = {
10562,
},
["Epaulières armées du scorpide"] = {
10564,
},
["Bottes en cuir sauvage"] = {
10566,
},
["Jambières armées du scorpide"] = {
10568,
},
["Casque armé du scorpide"] = {
10570,
},
["Jambières en cuir sauvage"] = {
10572,
},
["Cape en cuir sauvage"] = {
10574,
},
["Libérer Grifferage"] = {
10617,
},
["Protection élémentaire"] = {
10618,
},
["Casque tête-de-loup"] = {
17768,
},
["La colère des âges"] = {
10667,
},
["Esprit du sanglier"] = {
10668,
},
["Frappe du scorpok"] = {
10669,
},
["Invocation d'un chat (Bombay)"] = {
10673,
},
["Invocation d'un chat (Cornouailles)"] = {
10674,
},
["Invocation d'un chat (Maine Coon)"] = {
10675,
},
["Invocation d'un chat (tigré orange)"] = {
10676,
},
["Invocation d'un chat (siamois)"] = {
10677,
},
["Invocation d'un chat (tigré argent)"] = {
10678,
},
["Invocation d'un chaton blanc"] = {
10679,
},
["Invocation d'un cockatiel"] = {
10680,
},
["Invocation d'un macaw jacinthe"] = {
10682,
},
["Invocation d'un macaw aile verte"] = {
10683,
},
["Invocation d'un sénégal"] = {
10684,
},
["Invocation d'un ancona"] = {
10685,
},
["Invocation d'un cafard"] = {
10688,
},
["Un esprit infaillible"] = {
10692,
},
["Domination spirituelle"] = {
10693,
},
["Invocation d'un jeune dragonnet sombre"] = {
10695,
},
["Invocation d'un jeune dragonnet d'azur"] = {
10696,
},
["Invocation d'un jeune dragonnet cramoisi"] = {
10697,
},
["Invocation d'un jeune dragonnet d'émeraude"] = {
10698,
},
["Invocation d'un jeune dragonnet de bronze"] = {
10699,
},
["Invocation d'une grenouille forestière"] = {
10703,
},
["Invocation d'une grenouille sylvestre"] = {
10704,
},
["Invocation d'un grand-duc"] = {
10705,
},
["Invocation d'une chouette-faucon"] = {
10706,
},
["Invocation d'une grande chouette cornue"] = {
10707,
},
["Invocation d'un chien de prairie"] = {
10709,
},
["Invocation d'un lapin patte-blanche"] = {
10711,
},
["Invocation d’un lièvre arctique"] = {
10712,
},
["Invocation d'un cobra noir"] = {
10714,
},
["Invocation d'un serpent brun"] = {
10716,
},
["Invocation d'un serpent cramoisi"] = {
10717,
},
["Création du Tonneau de Weegli"] = {
10772,
},
["Brise-âme"] = {
17506,
},
["Panthère"] = {
10787,
},
["Léopard"] = {
10788,
},
["Sabre-de-givre tacheté"] = {
10789,
},
["Tigre"] = {
10790,
},
["Panthère tachetée"] = {
10792,
},
["Sabre-de-nuit rayé"] = {
10793,
},
["Raptor ivoire"] = {
10795,
17450,
436289,
},
["Raptor turquoise"] = {
10796,
},
["Raptor obsidienne"] = {
10798,
},
["Raptor violet"] = {
10799,
},
["Déflagration des arcanes"] = {
18091,
20883,
},
["Bandage en tisse-mage"] = {
10840,
},
["Puissants sels odorants"] = {
10844,
10850,
},
["Artisan secouriste"] = {
19902,
},
["Mécanotrotteur rouge"] = {
10873,
},
["Uppercut"] = {
466329,
},
["Mécanotrotteur bleu"] = {
10969,
},
["Alcool léger"] = {
11007,
},
["Alcool normal"] = {
11008,
},
["Alcool fort"] = {
11009,
},
["Vague explosive"] = {
13018,
},
["Invocation d'un marteau de forge"] = {
11209,
},
["Contresort amélioré"] = {
24429,
},
["Force supérieure"] = {
11405,
},
["Agilité supérieure"] = {
11334,
},
["Poison instantané IV"] = {
11338,
},
["Poison instantané V"] = {
11339,
},
["Poison instantané VI"] = {
11340,
},
["Armure supérieure"] = {
11348,
},
["Poison mortel III"] = {
11355,
},
["Poison mortel IV"] = {
11356,
},
["Restauration"] = {
11359,
349863,
},
["Don d'Arthas"] = {
11371,
11466,
},
["Potion de sauvageonne"] = {
11387,
11458,
},
["Elixir des arcanes"] = {
11390,
},
["Intelligence supérieure"] = {
11396,
},
["Poison de distraction mentale III"] = {
11399,
},
["Cloche de Shay"] = {
11402,
},
["Vision de rêve"] = {
11403,
},
["Potion de tueur de démons"] = {
11406,
11477,
},
["Gong de Zul'Farrak"] = {
11434,
},
["Créer le Maillet de Zul'Farrak"] = {
11435,
},
["Ouverture du coffre"] = {
11437,
},
["Assembler les morceaux de la carte"] = {
11438,
},
["Armure d'os"] = {
19409,
},
["Breuvage de marche sur l’eau"] = {
11447,
},
["Potion de résistance à la magie"] = {
11453,
},
["Cylindre damasquiné en mithril"] = {
11454,
},
["Carburant de fusée gobelin"] = {
11456,
},
["Pierre philosophale"] = {
11459,
},
["Potion d'invisibilité"] = {
11464,
},
["Breuvage de vision de rêve"] = {
11468,
},
["Élixir de Force supérieure"] = {
11472,
},
["Teinture fantôme"] = {
11473,
},
["Elixir de Puissance de l'ombre"] = {
11476,
},
["Transmutation : Fer en Or"] = {
11479,
},
["Transmutation de mithril en vrai-argent"] = {
11480,
},
["Potion de soins excellente"] = {
1244435,
},
["Flasque vide"] = {
11513,
},
["Ouvre le coffre"] = {
11535,
},
["Charger le Bâton d'Equinex"] = {
11537,
},
["Fusée bleue"] = {
11540,
23067,
},
["Fusée verte"] = {
11541,
23068,
},
["Bouquet rouge"] = {
11542,
},
["Fusée bleu blanc rouge"] = {
11543,
},
["Fusée \"rose jaune\""] = {
11544,
},
["Planter la Pique de Nimboya préparée"] = {
11547,
},
["Invocation du dieu araignée"] = {
11548,
},
["Appareil-photo pour Gammerita la tortue"] = {
11610,
},
["Alcool puissant"] = {
11629,
},
["Gantelets en écailles dorées"] = {
11643,
439120,
},
["Appel de Sul'thraze"] = {
11654,
},
["Jang'thraze"] = {
11657,
},
["Sul'thraze"] = {
11658,
},
["Pierre de soin majeure"] = {
11732,
},
["Creuse pour trouver du Cobalt"] = {
11757,
},
["Echantillon de basilic"] = {
11759,
},
["Echantillon de hyène"] = {
11760,
},
["Echantillon de scorpide"] = {
11761,
},
["Ouverture de la Cage"] = {
11792,
},
["Réactivateur de gigaflux électromagnétique"] = {
11826,
},
["Invocation d'Edana Serrehaine"] = {
11840,
},
["Capturer un tréant"] = {
11885,
},
["Capturer un Indomptable"] = {
11886,
},
["Capturer un hippogryphe"] = {
11887,
},
["Capturer un dragon féérique"] = {
11888,
},
["Capturer un géant des montagnes"] = {
11889,
},
["Réparer la Lame des héros"] = {
11923,
},
["Affaiblir"] = {
462178,
},
["Détection de Gahz'ridian"] = {
11992,
},
["Bicorne d'amiral"] = {
12022,
12081,
},
["Pouvoir des arcanes"] = {
430952,
},
["Kilt coloré"] = {
12047,
},
["Gilet rouge en tisse-mage"] = {
12056,
},
["Masque blanc de bandit"] = {
12059,
},
["Pantalon rouge en tisse-mage"] = {
12060,
},
["Pantalon en étoffe-tempête"] = {
12062,
},
["Gants en étoffe-tempête"] = {
12063,
},
["Chemise orange martiale"] = {
12064,
},
["Gants rouges en tisse-mage"] = {
12066,
},
["Gilet en étoffe-tempête"] = {
12068,
},
["Chemise lavande en tisse-mage"] = {
12075,
},
["Epaulières rouges en tisse-mage"] = {
12078,
},
["Chemise rose en tisse-mage"] = {
12080,
},
["Bandeau en étoffe-tempête"] = {
12083,
},
["Bandeau rouge en tisse-mage"] = {
12084,
},
["Chemise de smoking"] = {
12085,
},
["Masque en tisse-ombre"] = {
12086,
},
["Epaulières en étoffe-tempête"] = {
12087,
},
["Pantalon de smoking"] = {
12089,
},
["Bottes en étoffe-tempête"] = {
12090,
},
["Robe blanche de mariée"] = {
12091,
},
["Veste de smoking"] = {
12093,
},
["Pointe de bouclier"] = {
1308777,
},
["Invocation d'Echeyakee"] = {
12189,
},
["Invocation d'Ishamuhale"] = {
12199,
},
["Invocation d'un poulet mécanique"] = {
12243,
},
["Eteindre la Flamme éternelle"] = {
12253,
},
["Souffle de feu"] = {
12257,
29388,
},
["Jambières en bronze argenté"] = {
12259,
},
["Fusée de signalisation de Xiggs"] = {
12283,
},
["Brise-genou amélioré"] = {
24428,
},
["Trousse de dessin"] = {
12304,
},
["Réveille l'Ecorcheur d'âmes"] = {
12346,
},
["Attaque de Raze"] = {
12347,
},
["Détection du camouflage 15"] = {
12418,
},
["Dynamite solide"] = {
12419,
},
["Bombe explosive en mithril"] = {
12421,
},
["Lunette mortelle"] = {
12459,
12597,
},
["Lunette de sniper"] = {
12460,
12620,
},
["Flammes de châtiment"] = {
12534,
},
["Bombe explosive"] = {
12543,
},
["Le Mastoc"] = {
12562,
12754,
},
["Lunettes d'oeil brillant"] = {
12587,
},
["Lunettes d'oeil de chat"] = {
12607,
},
["Carabine de gros calibre en mithril"] = {
12614,
},
["Lunettes de fortification des sorts"] = {
12615,
},
["Cape parachute"] = {
12616,
},
["Casque de scaphandrier"] = {
12617,
},
["Petit dragon mécanique en mithril"] = {
12624,
23075,
1317985,
},
["Drapeau de Kadrak"] = {
12684,
},
["Invocation d'un esprit de hurleur"] = {
12699,
},
["Collecte de déchets"] = {
12709,
},
["Mortier des gobelins"] = {
13237,
},
["Casque de mineur gobelin"] = {
12717,
},
["Casque de chantier gobelin"] = {
12718,
},
["Remplir l'Oeuf d'Hakkar"] = {
12735,
},
["Distributeur de bombes des gobelins"] = {
12755,
},
["Heaume-fusée gobelin"] = {
12758,
},
["Rayon mortel gnome"] = {
12759,
13278,
},
["Charge de sapeur gobelin"] = {
12760,
13241,
},
["Nuage d’essence enchaînée"] = {
12766,
},
["Récupérer l'échantillon de l'Etang de la première marée"] = {
12802,
},
["Récupérer l'échantillon de l'Etang de la seconde marée"] = {
12805,
},
["Récupérer l'échantillon de l'Etang de la troisième marée"] = {
12806,
},
["Récupérer l'échantillon de l'Etang de la quatrième marée"] = {
12808,
},
["Lâcher les Chiens"] = {
12851,
},
["Longue-vue"] = {
12883,
25247,
},
["Lunettes gnomes"] = {
12897,
},
["Rayon réducteur gnome"] = {
12899,
1317286,
},
["Lance-filet automatique gnome"] = {
12902,
},
["Ceinture de prévention gnome"] = {
12903,
},
["Bottes-fusées gnomes"] = {
12905,
13141,
},
["Coq de combat gnome"] = {
12906,
23133,
1317479,
},
["Coiffe de contrôle mental gnome"] = {
12907,
13180,
},
["Fusil-dragon des gobelins"] = {
12908,
13183,
},
["Malédiction de Fel"] = {
12938,
},
["Rayon réducteur"] = {
13006,
},
["Appel du dragon"] = {
13049,
},
["Lance-filet automatique"] = {
13120,
},
["Invocation de Razelikh"] = {
13143,
},
["Aspect du faucon"] = {
25296,
},
["Poison douloureux"] = {
13219,
13225,
13226,
13227,
},
["Ceinture de prévention"] = {
13234,
},
["Charge furieuse"] = {
22641,
},
["Essence de Magie supérieure"] = {
13361,
},
["Essence de Magie inférieure"] = {
13362,
},
["Ench. de bouclier (Endurance mineure)"] = {
13378,
},
["Ench. d'arme 2M (Esprit inférieur)"] = {
13380,
},
["Cultiver un Paquet de graines"] = {
13399,
},
["Ench. de cape (Agilité mineure)"] = {
13419,
},
["Ench. de cape (Protection inférieure)"] = {
13421,
},
["Ench. de bouclier (Protection inférieure)"] = {
13464,
},
["Ouverture du coffret à reliques"] = {
13478,
},
["Planter la Tête de Gor'tesh"] = {
13484,
},
["Ench. de bouclier (Esprit inférieur)"] = {
13485,
},
["Blessure"] = {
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
["Lame des lamentations"] = {
13490,
},
["Essence astrale supérieure"] = {
13497,
},
["Essence astrale inférieure"] = {
13498,
},
["Ench. de bracelets (Endurance inférieure)"] = {
13501,
},
["Ench. d'arme (Frappe inférieure)"] = {
13503,
},
["Ench. de cape (Résistance à l'Ombre inf.)"] = {
13522,
},
["Puissance effritée"] = {
13528,
},
["Ench. d'arme 2M (Impact inférieur)"] = {
13529,
},
["Ench. de bracelets (Force inférieure)"] = {
13536,
},
["Ench. de plastron (Absorption inférieure)"] = {
13538,
},
["Invocation d'un poulet fermier"] = {
13548,
},
["Ouverture du coffre sombre"] = {
13564,
},
["Ouverture du coffre blindé"] = {
13565,
},
["Faux déclencheur"] = {
463529,
},
["Vitesse de la monture"] = {
13587,
1314065,
1315778,
},
["Enchantement de plastron (Intelligence)"] = {
13607,
},
["Ench. de gants (Minage)"] = {
13612,
},
["Ench. de gants (Herboristerie)"] = {
13617,
},
["Ench. de gants (Pêche)"] = {
13620,
},
["Ench. de bracelets (Intelligence inférieure)"] = {
13622,
},
["Ench. de plastron (Caract. mineures)"] = {
13626,
},
["Raclement"] = {
13630,
},
["Ench. de bouclier (Endurance inférieure)"] = {
13631,
},
["Essence mystique supérieure"] = {
13632,
},
["Essence mystique inférieure"] = {
13633,
},
["Ench. de cape (Défense)"] = {
13635,
},
["Ench. de bottes (Agilité inférieure)"] = {
13637,
},
["Enchantement de plastron (Endurance supérieure)"] = {
13640,
},
["Ench. de bracelets (Esprit)"] = {
13642,
},
["Ench. de bottes (Endurance inférieure)"] = {
13644,
},
["Ench. de bracelets (Déviation inférieure)"] = {
13646,
},
["Ench. de bracelets (Endurance)"] = {
13648,
},
["Ench. d'arme (Tueur de bête inférieur)"] = {
13653,
},
["Ench. d'arme (Tueur d'élémentaire inférieur)"] = {
13655,
},
["Ench. de cape (Résistance au Feu)"] = {
13657,
},
["Ench. de bouclier (Esprit)"] = {
13659,
},
["Ench. de bracelets (Force)"] = {
13661,
},
["Enchantement de plastron (Intelligence supérieure)"] = {
13663,
},
["Esquive augmentée 1"] = {
13669,
1217511,
},
["Ench. de bottes (Esprit inférieur)"] = {
13687,
},
["Ench. de bouclier (Blocage inférieur)"] = {
13689,
},
["Ench. d'arme (Frappe)"] = {
13693,
},
["Ench. d'arme 2M (Impact)"] = {
13695,
},
["Ench. de gants (Dépeçage)"] = {
13698,
},
["Ench. de plastron (Caract. inférieures)"] = {
13700,
},
["Déviation"] = {
1294243,
},
["Créer le Manuel du Samophlange"] = {
13714,
14199,
},
["Essence du néant supérieure"] = {
13739,
},
["Essence du néant inférieure"] = {
13740,
},
["Emblème flamboyant"] = {
13744,
},
["Ench. de cape (Défense supérieure)"] = {
13746,
},
["Coup de pied amélioré"] = {
24434,
},
["Ench. de cape (Résistance)"] = {
13794,
},
["Grenade à fragmentation M73"] = {
13808,
},
["Ench. de gants (Agilité)"] = {
13815,
},
["Ench. de bouclier (Endurance)"] = {
13817,
},
["Ench. de bracelets (Intelligence)"] = {
13822,
},
["Ench. de bottes (Endurance)"] = {
13836,
},
["Ench. de gants (Minage avancé)"] = {
13841,
},
["Ench. de bracelets (Esprit supérieur)"] = {
13846,
},
["Enchantement de plastron (Endurance excellente)"] = {
13858,
},
["Ench. de gants (Herboristerie avancée)"] = {
13868,
},
["Ench. de cape (Agilité inférieure)"] = {
13882,
},
["Ench. de gants (Force)"] = {
13887,
},
["Ench. de bottes (Vitesse mineure)"] = {
13890,
},
["Ench. d'arme (Arme flamboyante)"] = {
13898,
},
["Ench. de bouclier (Esprit supérieur)"] = {
13905,
},
["Ench. d'arme (Tueur de démons)"] = {
13915,
},
["Enchantement de plastron (Intelligence excellente)"] = {
13917,
},
["Ench. de bracelets (Déviation)"] = {
13931,
},
["Ench. de bouclier (Résistance au Givre)"] = {
13933,
},
["Ench. de bottes (Agilité)"] = {
13935,
},
["Ench. d'arme 2M (Impact supérieur)"] = {
13937,
},
["Ench. de bracelets (Force supérieure)"] = {
13939,
},
["Ench. de plastron (Caractéristiques)"] = {
13941,
},
["Ench. d'arme (Frappe supérieure)"] = {
13943,
},
["Ench. de bracelets (Endurance supérieure)"] = {
13945,
},
["Ench. de gants (Equitation)"] = {
13947,
},
["Ench. de gants (Hâte mineure)"] = {
13948,
},
["Charge électrostatique"] = {
13959,
1216968,
1292880,
},
["Invocation d'Aquementas"] = {
13978,
},
["Essence féerique de Bael'Gar"] = {
13982,
},
["Appât de Miblon"] = {
14008,
},
["Pointes"] = {
1292039,
},
["Trait de givre"] = {
16407,
18092,
18204,
18276,
18398,
19260,
20869,
1293653,
},
["Ouverture du Coffre secret"] = {
14125,
},
["Objet - Purification"] = {
14134,
},
["Signer"] = {
14209,
14210,
14227,
},
["Dissipation de Blazerunner"] = {
14247,
},
["Capturer Grark"] = {
14250,
},
["Martyre"] = {
1292749,
},
["Sac des six démons"] = {
14537,
},
["Mot de pouvoir : Bouclier amélioré"] = {
24191,
},
["Baguette Pétale-de-sang"] = {
14806,
},
["Lancer la bière sombrefer"] = {
14814,
},
["Remplir la Fiole de Nagmara"] = {
14929,
},
["Vigueur"] = {
21975,
},
["Invocation de l'esprit d'un ancien"] = {
15033,
},
["Invocation d'une bombe"] = {
15048,
},
["Invocation d'un robot"] = {
15049,
},
["Kit d'entretien mécanique"] = {
15057,
},
["Créer l'Enigmatron-PX83"] = {
15066,
},
["Invocation de jeune fée fléchetteuse"] = {
15067,
},
["Placer la carcasse de battrodon"] = {
15118,
},
["Appliquer la Glande de séduction"] = {
15119,
},
["Cristal de restauration"] = {
15229,
},
["Cristal de concentration"] = {
15231,
},
["Cristal de protection"] = {
15233,
},
["Cristal de réduction"] = {
15235,
},
["Cristal d'explosion"] = {
15239,
},
["Ouverture de la porte barrée"] = {
15276,
},
["Cristal de rétribution"] = {
15279,
},
["Pulvériseur en sombrefer"] = {
15292,
},
["Cotte de mailles en sombrefer"] = {
15293,
},
["Découpeuse en sombrefer"] = {
15294,
},
["Epaulières en sombrefer"] = {
15295,
},
["Harnois en sombrefer"] = {
15296,
},
["DEBUG Créer le manuel du Samophlange"] = {
15303,
},
["Petit cristal des arcanes"] = {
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
["Grand cristal des arcanes"] = {
15427,
15429,
15439,
15441,
15444,
15446,
15449,
15458,
},
["Cristal légendaire des arcanes"] = {
15463,
15490,
},
["Collecter l'Eau bénite"] = {
15491,
},
["Fureur de Forgewright"] = {
15494,
},
["Ranimer Ringo"] = {
15591,
},
["Force de volonté"] = {
15594,
},
["Coeur fumant de la montagne"] = {
15596,
},
["Main de justice"] = {
15600,
},
["Epée du seigneur général"] = {
15602,
},
["Second souffle"] = {
15604,
},
["Appliquer le leurre"] = {
15627,
},
["Bombinette"] = {
15628,
},
["Petit fumant"] = {
15633,
},
["Bijou de connaissance"] = {
15646,
},
["Invocation d'un chaton commun"] = {
15647,
},
["Invocation d'un chaton corrompu"] = {
15648,
},
["Collecter l'Eau corrompue"] = {
15649,
},
["Remplir le pot vide"] = {
15698,
15699,
15702,
},
["Tubercule de navetille"] = {
15700,
},
["Souffle de dragon nocturne"] = {
15701,
},
["Boomerang de Linken"] = {
15712,
},
["Invocation"] = {
468830,
},
["Geler l'Oeuf de la colonie"] = {
15748,
},
["Mécanotrotteur blanc"] = {
15779,
},
["Mécanotrotteur vert"] = {
17453,
},
["Sommeil sans rêve"] = {
15822,
},
["Chili de souffle de dragon"] = {
15852,
15906,
},
["Steak de loup"] = {
15853,
},
["Rôti de raptor"] = {
15855,
},
["Côtes de loup épicées"] = {
15856,
},
["Ragoût de la jungle"] = {
15861,
},
["Tourte surprise"] = {
15863,
},
["Ragoût mystère"] = {
15865,
},
["Ragoût épais de kodo"] = {
15910,
},
["Chili de crabe épicé"] = {
15915,
},
["Omelette monstrueuse"] = {
15933,
},
["Aile de chauve-souris croustillante"] = {
15935,
},
["Collecter l'Oeuf de la colonie"] = {
15958,
},
["Lame dorée flamboyante"] = {
15973,
},
["Percer"] = {
1314305,
1318250,
},
["Capturer un jeune worg"] = {
15998,
},
["Invocation d'un jeune worg"] = {
15999,
},
["Draco-Incarcinatrix 900"] = {
16007,
},
["Geler l'Oeuf de la colonie (prototype)"] = {
16028,
},
["Relâche le Limon corrompu"] = {
16031,
},
["Commotion"] = {
1318163,
},
["Empire des âmes"] = {
16053,
},
["Sabre-de-nuit"] = {
16055,
},
["Sabre-de-givre"] = {
16056,
},
["Placer le Sceau brut"] = {
16057,
},
["Léopard primal"] = {
16058,
},
["Tigre à dents de sabre fauve"] = {
16059,
},
["Tigre à dents de sabre doré"] = {
16060,
436329,
463006,
},
["Purifier et placer la nourriture"] = {
16072,
},
["Loup arctique"] = {
16081,
},
["Etalon palomino"] = {
16082,
},
["Raptor chamaré rouge"] = {
16084,
},
["Affûtage de lame V"] = {
16138,
},
["Volonté renforcée"] = {
437382,
},
["Créer une Sacoche d'articulations"] = {
16195,
},
["Sacoche de charmes vide"] = {
16197,
},
["Fuite de Juju"] = {
16321,
},
["Rafale de Juju"] = {
16322,
},
["Pouvoir de Juju"] = {
16323,
},
["Frisson de Juju"] = {
16325,
},
["Braise de Juju"] = {
16326,
},
["Fourberie de Juju"] = {
16327,
},
["Puissance de Juju"] = {
16329,
},
["Appel de Vaelastrasz"] = {
16349,
},
["Protection chromatique"] = {
16372,
},
["Relevé de température"] = {
16378,
},
["Déclencher le Défi d'Urok"] = {
16447,
},
["Invocation d'une couveuse"] = {
16450,
},
["Trait incendiaire"] = {
16454,
},
["Don de la pierre"] = {
16470,
},
["Douleur paralysante"] = {
16528,
},
["Glande à venin immature"] = {
16537,
},
["Blessure fatale"] = {
16549,
1300185,
1305394,
},
["Pics d'os"] = {
16550,
},
["Trucidante"] = {
16551,
},
["Courroux des flammes"] = {
16559,
461151,
461154,
},
["Complainte de la Banshee"] = {
17639,
},
["Elixir Noggenfogger"] = {
16589,
},
["Shahram"] = {
16602,
},
["Fourche démoniaque"] = {
16603,
},
["Cuirasse démoniaque"] = {
16611,
16667,
},
["Déplace une faille  temporelle"] = {
16613,
},
["Foudre"] = {
23686,
1213417,
},
["Ajoute des dégâts de Foudre - Arme 03"] = {
16615,
},
["Invulnérabilité personnelle (proc)"] = {
16620,
},
["Perfectionnement d'arme contondante V"] = {
16622,
},
["Pointe de bouclier en thorium"] = {
16623,
16651,
},
["Capturer l'esprit d'un gangrechien"] = {
16627,
},
["Capturer un Esprit d'Infernal"] = {
16628,
},
["Atténuateur en phase"] = {
16629,
},
["Armure en thorium"] = {
16642,
},
["Ceinture en thorium"] = {
16643,
},
["Brassards en thorium"] = {
16644,
},
["Ceinture radieuse"] = {
16645,
},
["Epaulières impériales en plaques"] = {
16646,
},
["Ceinture impériale en plaques"] = {
16647,
},
["Cuirasse radieuse"] = {
16648,
},
["Bracelets impériaux en plaques"] = {
16649,
},
["Cotte de mailles Ronce-sauvage"] = {
16650,
},
["Bottes en thorium"] = {
16652,
},
["Heaume en thorium"] = {
16653,
},
["Gantelets radieux"] = {
16654,
},
["Gantelets en plaques de feu"] = {
16655,
},
["Bottes radieuses"] = {
16656,
},
["Bottes impériales en plaques"] = {
16657,
},
["Heaume impérial en plaques"] = {
16658,
},
["Diadème radieux"] = {
16659,
},
["Epaulières du point du jour"] = {
16660,
},
["Gantelets tempêtes"] = {
16661,
},
["Jambières en thorium"] = {
16662,
},
["Pansière impériale"] = {
16663,
},
["Epaulières runiques en plaques"] = {
16664,
},
["Bottes runiques en plaques"] = {
16665,
},
["Rune démoniaque"] = {
16666,
},
["Heaume d'âme blanche"] = {
16724,
},
["Jambières radieuses"] = {
16725,
},
["Heaume runique en plaques"] = {
16726,
},
["Heaume du grand chef"] = {
16728,
},
["Heaume Cœur-de-lion"] = {
16729,
},
["Jambières impériales en plaques"] = {
16730,
},
["Cuirasse runique"] = {
16731,
},
["Jambières runiques en plaques"] = {
16732,
},
["Orbe de tromperie"] = {
16739,
},
["Gantelets de la forteresse"] = {
16741,
},
["Heaume en thorium enchanté"] = {
16742,
},
["Jambières en thorium enchanté"] = {
16744,
},
["Cuirasse en thorium enchanté"] = {
16745,
},
["Cotte de mailles invulnérable"] = {
16746,
},
["Assemblage des charmes"] = {
16781,
},
["Invocation de Shy-Rotam"] = {
16796,
},
["Colère améliorée"] = {
1248996,
},
["Eclat lunaire amélioré"] = {
28854,
},
["Malédiction du bois morne"] = {
16871,
},
["Enchantements de raid"] = {
16872,
},
["Elixir des arcanes supérieur"] = {
17539,
17573,
},
["Brasier"] = {
16898,
},
["Ouragan"] = {
1316319,
},
["Force du Champion"] = {
16916,
},
["Briser l'armure"] = {
16928,
},
["Vengeance ancestrale"] = {
1314143,
},
["Epée de guerre en thorium"] = {
16960,
},
["Bois morne taillé"] = {
16965,
},
["Marteau damasquiné en thorium"] = {
16967,
},
["Hachette ornée en thorium"] = {
16969,
},
["Courroux de l'aube"] = {
16970,
},
["Grande hache en thorium"] = {
16971,
},
["Marteau de guerre enchanté"] = {
16973,
},
["Rapière flamboyante"] = {
16978,
},
["Lame runique"] = {
16980,
},
["Orbe de feu"] = {
16982,
},
["Sérénité"] = {
16983,
1291103,
},
["Marteau volcanique"] = {
16984,
},
["Serre de sang"] = {
16986,
},
["Lance noire"] = {
16987,
},
["Marteau des Titans"] = {
16988,
},
["Plante une bannière"] = {
16989,
},
["Championne en arcanite"] = {
16990,
},
["Annihilateur"] = {
16991,
},
["Gardienne de givre"] = {
16992,
},
["Marteau-tempête ouvragé"] = {
16993,
},
["Déchireuse en arcanite"] = {
16994,
},
["Crève-coeur"] = {
16995,
},
["Poudre d'incendia"] = {
16996,
},
["Dévorer la magie"] = {
20426,
20427,
20428,
},
["Détruire la tente"] = {
17015,
},
["Place la Torche-balise"] = {
17016,
},
["Eau de feu des Tombe-hiver"] = {
17038,
},
["Gambit de l’aube"] = {
17045,
},
["Augmenter la réputation"] = {
17047,
24226,
465675,
1284783,
},
["Revendication d'âme"] = {
17048,
},
["Décomposition"] = {
446392,
450110,
},
["Créer la Poupée de Pamela"] = {
17133,
},
["Incandescente"] = {
17148,
},
["Destin"] = {
17152,
},
["La Tour verte"] = {
18097,
1325228,
},
["Eau purifiée pétillante"] = {
17155,
},
["Collecte un échantillon au Puits de lune"] = {
17161,
},
["Libérer le yéti d'Umi"] = {
17166,
},
["Tir de l'ombre"] = {
29641,
},
["Clé de la cage de la panthère"] = {
17176,
},
["Bénédiction de vie"] = {
17179,
},
["Transmutation d'arcanite"] = {
17187,
},
["Masse suintante"] = {
17196,
},
["Sabre-de-givre de Berceau-de-l'Hiver"] = {
17229,
},
["Marque du seigneur-dragon"] = {
17252,
},
["Test Crâne fétide"] = {
17271,
},
["Coeur de l'Ecaille"] = {
17275,
},
["Tir de canon"] = {
1233908,
},
["Briquet de Smokey"] = {
17283,
},
["Eau sacrée de Stratholme"] = {
17291,
461632,
},
["Aura de pénitence"] = {
17328,
},
["Fil de suspension"] = {
17330,
},
["Croc de l'araignée de cristal"] = {
17331,
},
["Baiser de l'araignée"] = {
28866,
},
["Aube d'argent"] = {
17350,
},
["Vengeresse d'argent"] = {
17352,
},
["Libérateur d'Egan"] = {
17368,
},
["Ouverture de la Boîte à lettres de Stratholme"] = {
17432,
},
["Cercle de flammes"] = {
17447,
462858,
},
["Testament d'espoir"] = {
17448,
},
["Mécanotrotteur brut"] = {
17454,
},
["Mécanotrotteur violet"] = {
17455,
},
["Mécanotrotteur rouge & bleu"] = {
17456,
},
["Mécanotrotteur vert fluorescent"] = {
17458,
},
["Mécanotrotteur bleu clair"] = {
17459,
},
["Bélier de givre"] = {
17460,
},
["Cheval squelette rouge"] = {
17462,
},
["Cheval squelette bleu"] = {
17463,
},
["Cheval squelette bai"] = {
17464,
},
["Cheval de guerre squelette vert"] = {
17465,
},
["Aura impie"] = {
17625,
},
["Familier poisson"] = {
17468,
},
["Familier pierre"] = {
17469,
},
["Réanimation morbide"] = {
1259093,
},
["Trouver le Fragment de la relique"] = {
17474,
},
["Destrier de la mort de Vaillefendre"] = {
17481,
},
["Flamboyante de Stratholme"] = {
17484,
},
["Ecu de vindicte"] = {
17495,
},
["Broyeur de Malown"] = {
17500,
},
["Main de Timmy"] = {
17505,
},
["Piccolo des feux ardents"] = {
18400,
},
["Rage puissante"] = {
17528,
},
["Elixir des Sages"] = {
17535,
17555,
},
["Réveiller Kerlonian"] = {
17536,
},
["Elixir de Force de brute"] = {
17537,
17557,
},
["Elixir de la Mangouste"] = {
17538,
17571,
},
["Bouclier de pierre supérieur"] = {
17540,
},
["Protection des arcanes"] = {
17549,
},
["Potion de rage puissante"] = {
17552,
},
["Potion de mana excellente"] = {
17553,
},
["Élixir de défense supérieure"] = {
17554,
},
["Transmutation de l'Air en Feu"] = {
17559,
},
["Transmutation du Feu en Terre"] = {
17560,
},
["Transmutation de la Terre en Eau"] = {
17561,
},
["Transmutation de l'Eau en Air"] = {
17562,
},
["Transmutation du Non-mort en Eau"] = {
17563,
},
["Transmutation de l'Eau en Non-mort"] = {
17564,
},
["Transmutation de la Vie en Terre"] = {
17565,
},
["Transmutation de la Terre en Vie"] = {
17566,
},
["Invocation d'un perroquet sanglant"] = {
17567,
},
["Potion de Bouclier de pierre supérieure"] = {
17570,
},
["Potion de purification"] = {
17572,
},
["Potion de Protection contre le Feu supérieure"] = {
17574,
},
["Potion de protection contre le Givre supérieure"] = {
17575,
},
["Potion de protection contre la Nature supérieure"] = {
17576,
},
["Potion de protection contre les Arcanes supérieure"] = {
17577,
},
["Potion de protection contre l'Ombre supérieure"] = {
17578,
},
["Potion de protection contre le Sacré supérieure"] = {
17579,
},
["Potion de mana majeure"] = {
17580,
},
["Pierre d'alchimiste"] = {
17619,
17632,
},
["Visions du passé"] = {
17623,
},
["Pétrification"] = {
17624,
},
["Flacon des Titans"] = {
17626,
17635,
},
["Sagesse distillée"] = {
17627,
},
["Pouvoir suprême"] = {
17628,
},
["Résistance chromatique"] = {
17629,
},
["Flacon de pétrification"] = {
17634,
},
["Flacon de sagesse distillée"] = {
17636,
},
["Flacon de pouvoir suprême"] = {
17637,
},
["Flacon de résistance chromatique"] = {
17638,
},
["Brevet de l'Aube d'argent"] = {
17670,
},
["Invocation d'un panda"] = {
17707,
330659,
},
["Invocation de Diablo"] = {
17708,
1310329,
},
["Invocation d'un zergling"] = {
17709,
},
["Soins par Pierre de vie"] = {
17712,
},
["Souffrance"] = {
20393,
20394,
20395,
20396,
},
["Camouflage 06"] = {
17746,
},
["Consumer les ombres"] = {
20387,
20388,
20389,
20390,
20391,
20392,
},
["Rabotin aiguisé"] = {
17816,
},
["Illusion écarlate"] = {
19690,
},
["Biscuit enrichi en manne"] = {
18071,
1226814,
},
["Crépuscule"] = {
23653,
},
["Fruit solaire béni"] = {
18124,
},
["Jus de Fruit solaire béni"] = {
18140,
},
["Kombobulateur kodo"] = {
18153,
},
["Esprit augmenté"] = {
1248751,
},
["Régénération de mana"] = {
24363,
},
["Jaune-queue tacheté"] = {
18238,
},
["Barracuda luisant cuit"] = {
18239,
},
["Calmar grillé"] = {
18240,
},
["Filet de rouget"] = {
18241,
},
["Perche fumée"] = {
18242,
},
["Soupe de lutjan nagenuit"] = {
18243,
},
["Saumon solécaille poché"] = {
18244,
},
["Ragoût de homard"] = {
18245,
},
["Steak de barracuda"] = {
18246,
},
["Pain de saumon"] = {
18247,
},
["Artisan pêcheur"] = {
19890,
},
["Artisan cuisinier"] = {
19887,
},
["Charge du maître"] = {
18264,
},
["Tué par un paysan"] = {
18307,
18308,
},
["Kodo de monte"] = {
18363,
},
["Cape de feu"] = {
18364,
18422,
},
["Soins de familier"] = {
18386,
},
["Oubli rapide"] = {
18388,
},
["Tunique tisse-givre"] = {
18403,
},
["Robe tisse-givre"] = {
18404,
},
["Sac en étoffe runique"] = {
18405,
},
["Robe en étoffe runique"] = {
18406,
},
["Tunique en étoffe runique"] = {
18407,
},
["Gilet en étoffe cendrée"] = {
18408,
},
["Cape en étoffe runique"] = {
18409,
},
["Ceinture en tisse-fantôme"] = {
18410,
},
["Gants tisse-givre"] = {
18411,
},
["Gants en étoffe cendrée"] = {
18412,
},
["Gants en tisse-fantôme"] = {
18413,
},
["Robe en étoffe lumineuse"] = {
18414,
},
["Gants en étoffe lumineuse"] = {
18415,
},
["Gilet en tisse-fantôme"] = {
18416,
},
["Gants en étoffe runique"] = {
18417,
},
["Cape en étoffe cendrée"] = {
18418,
},
["Pantalon en gangrétoffe"] = {
18419,
},
["Cape en étoffe lumineuse"] = {
18420,
},
["Jambières en tisse-sorcier"] = {
18421,
},
["Bottes en étoffe runique"] = {
18423,
},
["Pantalon tisse-givre"] = {
18424,
},
["Pantalon en étoffe cendrée"] = {
18434,
},
["Robe de la nuit hivernale"] = {
18436,
},
["Bottes en gangrétoffe"] = {
18437,
},
["Pantalon en étoffe runique"] = {
18438,
},
["Pantalon en étoffe lumineuse"] = {
18439,
},
["Jambières en étoffe lunaire"] = {
18440,
},
["Pantalon en tisse-fantôme"] = {
18441,
},
["Chaperon en gangrétoffe"] = {
18442,
},
["Bandeau en étoffe runique"] = {
18444,
},
["Sac en étoffe lunaire"] = {
18445,
},
["Robe en tisse-sorcier"] = {
18446,
},
["Gilet en étoffe lunaire"] = {
18447,
},
["Epaulières en étoffe lunaire"] = {
18448,
},
["Epaulières en étoffe runique"] = {
18449,
},
["Turban en tisse-sorcier"] = {
18450,
},
["Robe en gangrétoffe"] = {
18451,
},
["Diadème en étoffe lunaire"] = {
18452,
},
["Epaulières en gangrétoffe"] = {
18453,
},
["Gants de maîtrise magique"] = {
18454,
},
["Sac sans fond"] = {
18455,
463972,
},
["Habit de vraie foi"] = {
18456,
},
["Robe de l'archimage"] = {
18457,
},
["Robe du Vide"] = {
18458,
},
["Rituel de malédiction"] = {
18540,
},
["Pioche démoniaque"] = {
18559,
},
["Etoffe lunaire"] = {
18560,
},
["Bandage épais en étoffe runique"] = {
470349,
},
["Maladie affaiblissante"] = {
18633,
},
["Siphon de santé"] = {
18652,
},
["Main d'Iruxos"] = {
18762,
},
["Bénédiction céleste"] = {
18787,
},
["Rafaleuse"] = {
18797,
},
["Clairvoyance"] = {
18820,
},
["Sacrifice du Sauveur"] = {
18826,
},
["Invocation d'une Racine de lis"] = {
18831,
},
["Racine de lis"] = {
18832,
},
["Crée la Pique de Nimboya préparée"] = {
18887,
},
["La Corne du lion de Hurlevent"] = {
20847,
},
["Ouverture du Tonneau de termites"] = {
18952,
},
["Rendre la vie"] = {
18956,
18957,
},
["Invocation de Lunegriffe"] = {
18974,
19138,
},
["Crée une Liasse de reliques"] = {
18987,
},
["Kodo gris"] = {
18989,
},
["Kodo brun"] = {
18990,
},
["Kodo vert"] = {
18991,
},
["Kodo bleu"] = {
18992,
},
["Création de Pourriture coagulée"] = {
19029,
},
["Brassards en écailles de scorpide épaisses"] = {
19048,
},
["Gantelets corrompus en cuir"] = {
19049,
},
["Cuirasse en écailles de dragon vert"] = {
19050,
},
["Broigne en écailles de scorpide épaisses"] = {
19051,
},
["Brassards corrompus en cuir"] = {
19052,
},
["Gants chimériques"] = {
19053,
},
["Cuirasse en écailles de dragon rouge"] = {
19054,
},
["Gantelets runique en cuir"] = {
19055,
},
["Renfort d’armure robuste"] = {
19057,
},
["Jambières volcaniques"] = {
19059,
},
["Jambières en écailles de dragon vert"] = {
19060,
},
["Epaulières vivantes"] = {
19061,
},
["Epaulières en plumacier"] = {
19062,
},
["Bottes chimériques"] = {
19063,
},
["Gantelets en écailles de scorpide épaisses"] = {
19064,
},
["Brassards runiques en cuir"] = {
19065,
},
["Bottes de sabre-de-givre"] = {
19066,
},
["Pantalon tempétueux"] = {
19067,
},
["Harnais de l'ours de guerre"] = {
19068,
},
["Planter des Haricots magiques"] = {
19069,
},
["Ceinture en écailles de scorpide épaisses"] = {
19070,
},
["Bandeau corrompu en cuir"] = {
19071,
},
["Ceinture runique en cuir"] = {
19072,
},
["Jambières chimériques"] = {
19073,
},
["Jambières de sabre-de-givre"] = {
19074,
},
["Jambières en écailles de scorpide épaisses"] = {
19075,
},
["Cuirasse volcanique"] = {
19076,
},
["Cuirasse en écailles de dragon bleu"] = {
19077,
},
["Jambières vivantes"] = {
19078,
},
["Armure tempétueuse"] = {
19079,
},
["Jambières de l'ours de guerre"] = {
19080,
},
["Gilet chimérique"] = {
19081,
},
["Bandeau runique en cuir"] = {
19082,
},
["Pantalon corrompu en cuir"] = {
19083,
},
["Gantelets diablosaures"] = {
19084,
},
["Cuirasse en écailles de dragon noir"] = {
19085,
},
["Cuirasse en plumacier"] = {
19086,
},
["Gants de sabre-de-givre"] = {
19087,
},
["Heaume en écailles de scorpide épaisses"] = {
19088,
},
["Epaulières en écailles de dragon bleu"] = {
19089,
},
["Epaulières tempétueuses"] = {
19090,
},
["Pantalon runique en cuir"] = {
19091,
},
["Ceinture corrompue en cuir"] = {
19092,
},
["Cape en écailles d'Onyxia"] = {
19093,
22683,
},
["Epaulières en écailles de dragon noir"] = {
19094,
},
["Cuirasse vivante"] = {
19095,
},
["Jambières diablosaures"] = {
19097,
},
["Armure corrompue en cuir"] = {
19098,
},
["Epaulières en écailles de scorpide épaisses"] = {
19100,
},
["Epaulières volcaniques"] = {
19101,
},
["Armure runique en cuir"] = {
19102,
},
["Epaulières runiques en cuir"] = {
19103,
},
["Tunique de sabre-de-givre"] = {
19104,
},
["Cuirasse en écailles d'Onyxia"] = {
19106,
},
["Jambières en écailles de dragon noir"] = {
19107,
},
["Thé sucré"] = {
19199,
},
["Verrou magique"] = {
20433,
20434,
},
["Placement des Explosifs de Smokey"] = {
19250,
},
["Feindre la mort amélioré"] = {
24432,
},
["Cristal de Zin-Malor"] = {
19307,
},
["Invocation d'un yéti mécanique"] = {
19363,
},
["Gemme du serpent"] = {
19470,
},
["Corruption sanguine"] = {
20429,
20430,
20431,
20432,
},
["Paranoïa"] = {
20435,
},
["Appliquer le Baume"] = {
19512,
},
["Apprivoise un Ours Griffeglace"] = {
19548,
},
["Récupérer un Echantillon d'eau"] = {
19564,
19565,
},
["Tamis à sel"] = {
19566,
},
["Guérison du familier améliorée"] = {
23560,
},
["Placer l'Aimant fantôme"] = {
19588,
},
["Récupération de mana"] = {
19634,
},
["Pierreprime"] = {
19638,
},
["Passe-partout en argent"] = {
19646,
},
["Passe-partout en or"] = {
19649,
},
["Passe-partout en vrai-argent"] = {
19651,
},
["Passe-partout en arcanite"] = {
20709,
},
["Apprivoise un Grand sanglier des rochers"] = {
19674,
},
["Apprivoise un léopard des neiges"] = {
19687,
},
["Apprivoise un trotteur des plaines adulte"] = {
19688,
},
["Apprivoise un Traqueur des prairies"] = {
19689,
},
["Apprivoise un rapace"] = {
19692,
},
["Apprivoise un Sanglier tacheté redoutable"] = {
19694,
},
["Apprivoise un Clampant de l'écume"] = {
19696,
},
["Apprivoise un scorpide blindé"] = {
19697,
},
["Apprivoise une Rôdeuse Tissebois"] = {
19693,
},
["Apprivoise un Rôdeur sabre-de-nuit"] = {
19699,
},
["Apprivoise un Hurleur Strigid"] = {
19700,
},
["Utiliser le Colifichet"] = {
19719,
},
["Combiner les Pendentifs"] = {
19720,
},
["Bénédiction de puissance"] = {
25291,
},
["Bénédiction de sagesse"] = {
25290,
},
["Serre d'effroi"] = {
19755,
},
["Grenade en thorium"] = {
19769,
19790,
},
["Invocation d'un crapaud mécanique"] = {
19772,
},
["Bombe en sombrefer"] = {
19784,
19799,
},
["Résistance aux effets de silence 07"] = {
19786,
},
["Rouage en thorium"] = {
19791,
},
["Carabine en thorium"] = {
19792,
},
["Crapaud mécanique"] = {
19793,
},
["Lunettes de concentration extrême"] = {
19794,
},
["Tube en thorium"] = {
19795,
},
["Carabine en sombrefer"] = {
19796,
},
["Obus en thorium"] = {
19800,
},
["Tir tranquillisant"] = {
19801,
},
["Petit dragon en arcanite"] = {
19804,
19830,
1318325,
},
["Leurre ouvragé"] = {
19805,
19814,
},
["Convertisseur d'arcanite délicat"] = {
19815,
},
["Modulateur d'amplification vocale"] = {
19819,
},
["Bombe des arcanes"] = {
19821,
19831,
},
["Lunettes de maître ingénieur"] = {
19825,
},
["Carabine en arcanite sans défaut"] = {
19833,
},
["QAEnchant Cloak +7 Fire Resistance"] = {
19932,
},
["Illusion : draconien noir"] = {
19937,
},
["Réveiller un péon"] = {
19938,
},
["Ench. de bracelets (Intelligence supérieure)"] = {
20008,
},
["Ench. de bracelets (Esprit excellent)"] = {
20009,
},
["Ench. de bracelets (Force excellente)"] = {
20010,
},
["Ench. de bracelets (Endurance excellente)"] = {
20011,
},
["Ench. de gants (Agilité supérieure)"] = {
20012,
},
["Ench. de gants (Force supérieure)"] = {
20013,
},
["Ench. de cape (Résistance supérieure)"] = {
20014,
},
["Ench. de cape (Défense excellente)"] = {
20015,
},
["Ench. de bouclier (Esprit excellent)"] = {
20016,
},
["Ench. de bouclier (Endurance supérieure)"] = {
20017,
},
["Ench. de bottes (Endurance supérieure)"] = {
20020,
},
["Ench. de bottes (Agilité supérieure)"] = {
20023,
},
["Ench. de bottes (Esprit)"] = {
20024,
},
["Ench. de plastron (Caract. supérieures)"] = {
20025,
},
["Enchantement de plastron (Endurance majeure)"] = {
20026,
},
["Enchantement de plastron (Intelligence majeure)"] = {
20028,
},
["Ench. d'arme (Frisson glacial)"] = {
20029,
},
["Ench. d'arme 2M (Impact excellent)"] = {
20030,
},
["Ench. d'arme (Frappe excellente)"] = {
20031,
},
["Ench. d'arme (Vol de vie)"] = {
20032,
},
["Ench. d'arme (Arme impie)"] = {
20033,
},
["Ench. d'arme (Croisé)"] = {
20034,
},
["Ench. d'arme 2M (Esprit majeur)"] = {
20035,
},
["Ench. d'arme 2M (Intelligence majeure)"] = {
20036,
},
["Essence éternelle supérieure"] = {
20039,
},
["Essence éternelle inférieure"] = {
20040,
},
["Bâtonnet runique en arcanite"] = {
20051,
},
["Bénédiction"] = {
23236,
},
["Graine de Gaea enchantée"] = {
20269,
},
["Capture des termites"] = {
20274,
},
["Sceau du Croisé amélioré"] = {
28852,
},
["Enterrer le Cadavre de Samuel"] = {
20364,
},
["Marteau de la justice amélioré"] = {
24188,
},
["Cristal de résonite enchanté"] = {
20513,
},
["Relier Chapitre 1"] = {
20529,
},
["Relier Chapitre 2"] = {
20530,
},
["Relier Chapitre 3"] = {
20531,
},
["Fureur sanguinaire"] = {
24571,
},
["Arrachevent"] = {
20586,
},
["Chope sans fin de John le Loqueteux"] = {
20587,
},
["Soupe de palourdes d'Undermine"] = {
20626,
},
["Sac-médecine furbolg"] = {
20631,
},
["Résurrection de Pierre d'âme"] = {
20707,
20762,
20763,
20764,
20765,
},
["Invocation de la bannière de Karang"] = {
20737,
},
["Triage"] = {
20804,
},
["Récupérer de l'eau redoutable"] = {
20814,
},
["Mantelet Coeur-de-braise"] = {
20848,
},
["Gants Coeur-de-braise"] = {
20849,
},
["Bottes du Magma"] = {
20853,
},
["Casque de la fournaise"] = {
20854,
},
["Bottes en écailles de dragon noir"] = {
20855,
},
["Ceinturon en anneaux de feu"] = {
20872,
},
["Epaulières en anneaux de feu"] = {
20873,
},
["Brassards en sombrefer"] = {
20874,
},
["Rhum de Rumsey"] = {
20875,
},
["Jambières en sombrefer"] = {
20876,
},
["Vitalité"] = {
1220770,
},
["Déchireur en sombrefer"] = {
20890,
},
["Destructeur en sombrefer"] = {
20897,
},
["Truite tête-mithril"] = {
20916,
},
["Extase mélodieuse"] = {
21050,
},
["Echo d'Archimonde"] = {
21079,
},
["Portail de Maraudon"] = {
21127,
},
["Biscuit au pain d'épices"] = {
21143,
},
["Lait de poule"] = {
21144,
21149,
},
["Déchireur de Gutgore"] = {
21151,
},
["Trembleterre"] = {
21152,
},
["Fléau de Bonereaver"] = {
21153,
},
["Oeil de Sulfuras"] = {
21160,
},
["Marteau en sulfuron"] = {
21161,
460460,
},
["Boule de neige"] = {
21343,
25677,
},
["Oeil de Ryson"] = {
21171,
21425,
},
["Invocation de Tonitruante"] = {
21180,
},
["Invocation de frappe-ténèbres"] = {
21181,
},
["Arrache-moelle"] = {
21185,
},
["Peur corrompue"] = {
27780,
462229,
},
["Aspect de Neptulon"] = {
21332,
},
["Place la Balise de Guse"] = {
21355,
},
["Quintessence aquatique : Eteindre la Rune du Cœur du Magma"] = {
21358,
},
["Place la Balise de Jeztor"] = {
21370,
},
["Place la Balise de Mulverick"] = {
21371,
},
["Syndicate Tracker (MURP) DND"] = {
21391,
},
["Breuvage de soin"] = {
21393,
21394,
},
["Place la Balise de Ryson"] = {
21537,
21538,
},
["Créer un Déchiqueteur"] = {
21544,
21565,
},
["Prière de robustesse"] = {
21562,
21564,
},
["Place la Balise d'Ichman"] = {
21728,
},
["Place la Balise de Slidore"] = {
21729,
},
["Place la Balise de Vipore"] = {
21730,
},
["Illusion permanente de Squelette"] = {
21751,
},
["Muselière de Loup-de-Givre DND"] = {
21794,
},
["Bonhomme de neige"] = {
21848,
},
["Don du fauve"] = {
21849,
21850,
},
["Alterac Ram Collar DND"] = {
21866,
},
["Collecter le cristal orange liquide"] = {
21884,
},
["Purifier la vigne de Vylevrille"] = {
21885,
},
["Lame de l'hiver"] = {
21913,
},
["Elixir de Puissance du givre"] = {
21923,
},
["Ench. d'arme (Puissance de l'hiver)"] = {
21931,
},
["Maître-neige 9000"] = {
21935,
21940,
},
["Gants du Grandpère"] = {
21943,
},
["Chemise verte de fête"] = {
21945,
},
["Récite les mots de Cerebras"] = {
21950,
},
["Dissipation du poison"] = {
21954,
},
["Racine de Tranchefouet"] = {
21955,
},
["Protection physique"] = {
21956,
},
["Crée l'Amulette d'union"] = {
21957,
},
["Vaillance"] = {
21958,
},
["Manifestation des esprits"] = {
21960,
},
["Marque de l'Elu"] = {
21969,
},
["Ombres enveloppantes"] = {
21978,
},
["Talisman de lien"] = {
21991,
},
["Lame-tonnerre"] = {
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
["Cri de commandement"] = {
403215,
},
["Steak de loup tendre"] = {
22480,
},
["Remplir fiole d'améthyste"] = {
22562,
},
["Rappel"] = {
22563,
22564,
},
["Invocation d'Ar'lia"] = {
22567,
},
["Morsure féroce"] = {
31018,
},
["Bonus de rapidité 5%"] = {
22586,
},
["Bonus de rapidité 8%"] = {
22587,
},
["Bonus de rapidité 10%"] = {
22588,
},
["bonus de rapidité 13%"] = {
22589,
},
["bonus de rapidité 15%"] = {
22590,
},
["Mantelet de l'Aube de flammes"] = {
22593,
},
["Mantelet de l'Aube de givre"] = {
22594,
},
["Mantelet de l'Aube de l'ombre"] = {
22596,
},
["Mantelet de l'Aube de la nature"] = {
22597,
},
["Mantelet de l'Aube des arcanes"] = {
22598,
},
["Mantelet de l'Aube chromatique"] = {
22599,
},
["Disque de force réactif"] = {
22618,
22620,
22797,
},
["Griffes d'Eskhandar"] = {
22639,
},
["Rage d'Eskhandar"] = {
22640,
},
["Robot réparateur 74A"] = {
22700,
22704,
},
["Gants en peau d'ombre"] = {
22711,
},
["Palefroi de guerre noir"] = {
22717,
},
["Kodo de guerre noir"] = {
22718,
},
["Trotteur de bataille noir"] = {
22719,
},
["Bélier de guerre noir"] = {
22720,
},
["Raptor de guerre noir"] = {
22721,
},
["Cheval de guerre squelette rouge"] = {
22722,
},
["Tigre de guerre noir"] = {
22723,
},
["Loup de guerre noir"] = {
22724,
},
["Renfort d’armure du Magma"] = {
22725,
},
["Renfort d'armure du Magma"] = {
22727,
},
["Potion de régénération majeure"] = {
22732,
},
["Tenue d'ogre gordok"] = {
22736,
},
["Ench. d'arme (Puissance des sorts)"] = {
22749,
},
["Ench. d'arme (Pouvoir de guérison)"] = {
22750,
},
["Arme aiguisée - critique"] = {
22756,
},
["Pierre à aiguiser élémentaire"] = {
22757,
},
["Couvre-bras Coeur-de-braise"] = {
22759,
},
["Courante-surprise"] = {
22761,
},
["Brise-genou (Rage réduite)"] = {
22778,
},
["Hyperviseur Biznicks 247 x 128"] = {
22779,
22793,
},
["Grog vert gordok"] = {
22789,
},
["Bière-massue de Kreeg"] = {
22790,
},
["Planter épineux"] = {
22792,
},
["Carabine de tireur d'élite endurci"] = {
22795,
},
["Loup fantôme accéléré"] = {
22801,
},
["Respiration aquatique supérieure"] = {
22807,
},
["Arcanum de rapidité"] = {
22840,
},
["Arcanum de focalisation"] = {
22844,
},
["Arcanum de protection"] = {
22846,
},
["Dégâts du familier augmentés (chasseur)"] = {
22854,
423484,
},
["Collier de Pimgib"] = {
22855,
},
["Ceinture de l'archimage"] = {
22866,
},
["Gants en gangrétoffe"] = {
22867,
},
["Gants d'Inferno"] = {
22868,
},
["Gants en étoffe lunaire"] = {
22869,
},
["Cape de sauvegarde"] = {
22870,
},
["Annulation du contrôle des foules (voleur)"] = {
22891,
},
["Robe en étoffe lunaire"] = {
22902,
},
["Placer la lame brute"] = {
22905,
},
["Plonge la lame dans le cœur d'Onyxia"] = {
22906,
},
["Ceinturon de clairvoyance"] = {
22921,
},
["Bottes de la mangouste"] = {
22922,
},
["Brassards de vol rapide"] = {
22923,
},
["Cape chromatique"] = {
22926,
},
["Peau du Fauve"] = {
22927,
},
["Cape changeante"] = {
22928,
},
["Scelle le fragment de Gangrevigne"] = {
22949,
},
["La Séparation"] = {
22989,
},
["La Fusion"] = {
22990,
},
["Etendard de bataille"] = {
23034,
23035,
23538,
23539,
},
["Robot d'alarme"] = {
23096,
},
["Invocation d'un robot d'alarme"] = {
23004,
},
["Puissante charge d'hydroglycérine"] = {
23008,
23080,
},
["Invocation d'un orphelin"] = {
23012,
23013,
},
["Prison de cristal"] = {
23015,
},
["Illumination des arcanes"] = {
23028,
},
["Augmentation de l'absorption du Bouclier de mana"] = {
23037,
},
["Prononcer l'Anathème"] = {
23041,
},
["Prononcer la Bénédiction"] = {
23042,
461961,
1327993,
},
["Interruption réduite au lancement d'Attaque mentale"] = {
23043,
},
["Interruption réduite au lancement de Douleur brûlante"] = {
23046,
459607,
},
["Augmentation de la durée de Sprint"] = {
23049,
459605,
},
["Raviver Kroshius"] = {
23054,
},
["Fix Ritual Bell (DND)"] = {
23058,
},
["Caquètement de guerre"] = {
1317480,
},
["Réparer le Nœud d'énergie"] = {
23061,
},
["Fix Ritual Candle (DND)"] = {
23062,
},
["Dynamite dense"] = {
23063,
},
["Fusée rouge"] = {
23066,
},
["Dynamite Ev-Lan II"] = {
23069,
},
["Altérateur de vrai-argent"] = {
23071,
},
["Réflectoglace gyrogivre"] = {
23077,
},
["Défibrillateur gobelin XL"] = {
23078,
},
["Recombobulateur majeur"] = {
23079,
},
["Réflectoflamme hyper-radiant"] = {
23081,
},
["Réflectombre ultra-flash"] = {
23082,
},
["Réflectofeu"] = {
23097,
},
["Œil de la divinité"] = {
23101,
},
["Agrandisseur de monde"] = {
23126,
23129,
},
["Réflectogivre"] = {
23131,
},
["Réflectombre"] = {
23132,
},
["Bombe gobeline"] = {
23134,
},
["Balle en cuir lourd"] = {
23135,
23190,
},
["Libérer J'eevee"] = {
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
["Equilibre de la Lumière et de l'Ombre"] = {
23151,
},
["Invocation d'un destrier de l'effroi xorothien"] = {
23152,
},
["Réduction de mana du Tir des arcanes"] = {
23157,
},
["Corruption de l'Ombre"] = {
23179,
},
["Libération de diablotin"] = {
23180,
},
["Création de Rhok'delar"] = {
23192,
},
["Placer Clairvoyant"] = {
23204,
},
["Exorcisme des esprits"] = {
23208,
},
["Détection du camouflage 10"] = {
23217,
},
["Sabre-de-brume rapide"] = {
23219,
},
["Sabre-de-l'aube rapide"] = {
23220,
},
["Sabre-de-givre rapide"] = {
23221,
},
["Mécanotrotteur jaune rapide"] = {
23222,
},
["Mécanotrotteur blanc rapide"] = {
23223,
},
["Mécanotrotteur vert rapide"] = {
23225,
},
["Palomino rapide"] = {
23227,
},
["Palefroi blanc rapide"] = {
23228,
},
["Palefroi bai rapide"] = {
23229,
},
["Reliure Volume I"] = {
23231,
},
["Reliure Volume II"] = {
23232,
},
["Reliure Volume III"] = {
23233,
},
["Bélier brun rapide"] = {
23238,
},
["Bélier gris rapide"] = {
23239,
},
["Bélier blanc rapide"] = {
23240,
},
["Raptor bleu rapide"] = {
23241,
},
["Raptor vert olive rapide"] = {
23242,
},
["Raptor orange rapide"] = {
23243,
},
["Cheval de guerre squelette violet"] = {
23246,
},
["Grand kodo blanc"] = {
23247,
},
["Grand kodo gris"] = {
23248,
},
["Grand kodo brun"] = {
23249,
},
["Loup brun rapide"] = {
23250,
},
["Loup des bois rapide"] = {
23251,
},
["Loup gris rapide"] = {
23252,
},
["Rachat de l'âme"] = {
23254,
},
["Aura ardente"] = {
23266,
461694,
},
["Pouvoir éphémère"] = {
23271,
},
["Immunité : Charme/Peur/Métamorphose"] = {
23273,
},
["Immunité : Peur/Métamorphose/Ralentir"] = {
23274,
},
["Immunité : Peur/Métamorphose/Etourdir"] = {
23276,
},
["Immunité : Charme/Peur/Etourdir"] = {
23277,
},
["Jugement Sceau du croisé augmenté"] = {
23300,
},
["Sabre-tempête rapide"] = {
23338,
},
["Transmogrifier !"] = {
23359,
},
["Brassards barbares"] = {
23399,
},
["Atterrissage moelleux"] = {
23409,
},
["Invocation d'une gueule d'acier albinos"] = {
23428,
},
["Invocation d'une gueule d'acier caouanne"] = {
23429,
},
["Invocation d'une gueule d'acier olivâtre"] = {
23430,
},
["Invocation d'une gueule d'acier luth"] = {
23431,
},
["Invocation d'une gueule d'acier imbriqué"] = {
23432,
},
["Coups critiques du Sacré augmentés"] = {
23435,
},
["Transporteur (Long-guet)"] = {
23442,
},
["Transporteur gnome"] = {
23453,
},
["Pierre de soins mineure"] = {
23468,
23469,
},
["Pierre de soins inférieure"] = {
23470,
23471,
},
["Pierre de soins"] = {
23472,
23473,
},
["Pierre de soins supérieure"] = {
23474,
23475,
},
["Pierre de soins majeure"] = {
23476,
23477,
},
["Aura de protection"] = {
23506,
},
["Feu d'artifice \"Explosion serpentine\""] = {
23507,
},
["Hurleur loup-de-givre"] = {
23509,
},
["Destrier de bataille foudrepique"] = {
23510,
},
["Placer le message pour les Wildhammer"] = {
23514,
},
["Invocation d'un minuscule dragon rouge"] = {
23530,
},
["Invocation d'un minuscule dragon vert"] = {
23531,
},
["Ration enrichie du goulet des Chanteguerres"] = {
23540,
},
["Ration de fer du goulet des Chanteguerres"] = {
23541,
},
["Ration de campagne du goulet des Chanteguerres"] = {
23542,
},
["Chiffon"] = {
23595,
},
["Réduire la menace"] = {
23604,
},
["Vulnérabilité aux sorts"] = {
23605,
},
["Ceinture épaisse grumegueule"] = {
23628,
},
["Bottes lourdes grumegueules"] = {
23629,
},
["Ceinturon de l'Aube"] = {
23632,
},
["Gants de l'Aube"] = {
23633,
},
["Heaume en sombrefer"] = {
23636,
},
["Gantelets en sombrefer"] = {
23637,
},
["Amnistie noire"] = {
23638,
},
["Fureur noire"] = {
23639,
},
["Sable de sablier"] = {
23645,
},
["Main d'ébène"] = {
23650,
},
["Garde noire"] = {
23652,
},
["Sagesse des Grumegueules"] = {
23662,
},
["Mantelet des Grumegueules"] = {
23663,
},
["Bottes de l'Aube d'argent"] = {
23664,
},
["Epaulières de l'Aube d'argent"] = {
23665,
},
["Robe Coeur-de-braise"] = {
23666,
},
["Jambières Coeur-de-braise"] = {
23667,
},
["Suite de Fauves"] = {
23677,
},
["Suite de Seigneurs de guerre"] = {
23678,
},
["Suite d'Elémentaires"] = {
23679,
},
["Suite de Portails"] = {
23680,
},
["Héroïsme"] = {
23689,
1213419,
},
["Néant distordu"] = {
23701,
1213411,
},
["Aura du dragon bleu"] = {
23688,
1213421,
},
["Boisson gazeuse énergisante"] = {
23692,
24384,
},
["Eau de source d'Alterac"] = {
23698,
},
["Pouvoir des Grumegueules"] = {
23703,
},
["Batailleurs grumegueules"] = {
23704,
},
["Demi-bottes de l'aube"] = {
23705,
},
["Mantelet doré de l'Aube"] = {
23706,
},
["Ceinture de lave"] = {
23707,
},
["Gantelets chromatiques"] = {
23708,
},
["Ceinture du Magma"] = {
23709,
},
["Ceinture de la fournaise"] = {
23710,
},
["Fureur indomptée"] = {
23719,
469828,
},
["Bénédiction du Livre noir"] = {
23720,
467459,
},
["Imprégnation des arcanes"] = {
23721,
467446,
},
["Vivacité d'esprit"] = {
23723,
},
["Rune de transformation"] = {
23724,
},
["Don de vie"] = {
23725,
467499,
},
["Totem venimeux"] = {
23726,
467511,
},
["Lumière aveuglante"] = {
23733,
467522,
},
["Alignement sur la nature"] = {
23734,
467523,
},
["Egide de préservation"] = {
23780,
},
["Anti-venin puissant"] = {
23786,
23787,
},
["Ench. d'arme (Force)"] = {
23799,
},
["Ench. d'arme (Agilité)"] = {
23800,
},
["Ench. de bracelets (Régénération de mana)"] = {
23801,
},
["Ench. de bracelets (Pouvoir de guérison)"] = {
23802,
},
["Ench. d'arme (Esprit renforcé)"] = {
23803,
},
["Ench. d'arme (Intelligence renforcée)"] = {
23804,
},
["Invocation d'un jubelin"] = {
23811,
},
["Eclosion"] = {
23851,
},
["Recharge de jubelin"] = {
23853,
},
["Sceau de l'Aube"] = {
23930,
},
["Objet - Vitesse de course (mineure)"] = {
23990,
},
["Absorption des dégâts"] = {
23991,
25746,
25747,
25750,
},
["Don de la moisson"] = {
24006,
},
["Vitesse de déplacement (mineure)"] = {
24090,
},
["Gilet en vignesang"] = {
24091,
},
["Jambières en vignesang"] = {
24092,
},
["Bottes en vignesang"] = {
24093,
},
["Pourpoint en peau de chauve-souris primordiale"] = {
24121,
},
["Gants en peau de chauve-souris primordiale"] = {
24122,
},
["Brassards en peau de chauve-souris primordiale"] = {
24123,
},
["Cuirasse du tigre-sang"] = {
24124,
},
["Epaulières du tigre-sang"] = {
24125,
},
["Cuirasse d'âmesang"] = {
24136,
},
["Epaulières d'âmesang"] = {
24137,
},
["Gantelets d'âmesang"] = {
24138,
},
["Cuirasse de ténébrâme"] = {
24139,
},
["Jambières de ténébrâme"] = {
24140,
},
["Epaulières de ténébrâme"] = {
24141,
},
["Présence de la puissance"] = {
24149,
468373,
},
["Signe du syncrétiste"] = {
24160,
},
["Etreinte de la mort"] = {
24161,
},
["Appel de l'épervier"] = {
24162,
},
["Etreinte vigilante du vaudouisan"] = {
24163,
},
["Présence de la vision"] = {
24164,
468380,
},
["Maléfice porte-guigne"] = {
24165,
468365,
},
["Aura prophétique"] = {
24167,
468342,
},
["Caresse de l'animiste"] = {
24168,
},
["Offrande à Uther"] = {
24194,
},
["Offrande à Grom"] = {
24195,
},
["Rune de l'Aube"] = {
24198,
},
["Décapitation"] = {
25669,
467819,
},
["Raptor razzashi rapide"] = {
24242,
},
["Relier les têtes"] = {
24245,
},
["Hachoir zulien"] = {
24251,
467738,
},
["Tigre zulien rapide"] = {
24252,
},
["Sifflement du serpent"] = {
24254,
},
["Coup écrasant de Jeklik"] = {
24257,
467642,
},
["Extinction"] = {
24264,
},
["Accélération mentale de Mar'li"] = {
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
["Ligne de pêche en éternium"] = {
24302,
},
["Siphon de sang"] = {
1299948,
},
["Lancer de la pointe de Pagle - Créer Appât au Puant de vase"] = {
24325,
},
["Ressusciter"] = {
437138,
},
["Hameçon de pêche magistrale"] = {
24347,
},
["Résistance à la Peur 4"] = {
24351,
},
["Œil noir du diablosaure"] = {
24352,
},
["Dent de diablosaure"] = {
24353,
},
["Bénédiction du chapelet"] = {
24354,
},
["Lunettes en vignesang"] = {
24356,
},
["Lentille en vignesang"] = {
24357,
},
["Sommeil sans rêve supérieur"] = {
24360,
},
["Élixir de sang de Troll majeur"] = {
24361,
24368,
},
["Armes de pugilat 1M augmentées"] = {
24362,
},
["Libre action ravivée"] = {
24364,
},
["Elixir magesang"] = {
24365,
},
["Potion de sommeil sans rêve supérieure"] = {
24366,
},
["Potion de vive action"] = {
24367,
},
["Détruire Bijou"] = {
24377,
1213146,
},
["Esprit de Zanza"] = {
24382,
},
["Rapidité de Zanza"] = {
24383,
},
["Lésions cérébrales"] = {
1290950,
},
["Feu du chaos"] = {
24389,
},
["Gelée soudaine"] = {
24392,
},
["Bottes en sombrefer"] = {
24399,
},
["Ration de campagne du bassin d'Arathi"] = {
24409,
},
["Ration de fer du bassin d'Arathi"] = {
24410,
},
["Ration enrichie du bassin d'Arathi"] = {
24411,
},
["Brillance de Zanza"] = {
24417,
},
["Ragoût épais de crocilisque"] = {
24418,
},
["Cachet de sérénité zandalar"] = {
24420,
},
["Cachet de mojo zandalar"] = {
24421,
},
["Cachet de puissance zandalar"] = {
24422,
},
["Pluie de feu/Flammes infernales améliorées"] = {
24430,
},
["Colère/Feu stellaire améliorés"] = {
24433,
468260,
},
["Copie de Totems de mana/points de vie améliorés"] = {
24436,
},
["Lumière éclatante"] = {
24498,
468461,
},
["Bouclier dynamisé"] = {
24499,
468460,
},
["Refocalisation"] = {
24531,
},
["Explosion d'énergie"] = {
24532,
},
["Toucher guérisseur agile"] = {
24542,
},
["Destruction massive"] = {
24543,
468540,
},
["Toute-puissance des arcanes"] = {
24544,
},
["Soins accélérés"] = {
24546,
468531,
},
["Armure fragile"] = {
24574,
446310,
},
["Monture chromatique"] = {
24576,
},
["Moulinet cassé de Pagle"] = {
24610,
468164,
},
["Puissance instable"] = {
24658,
},
["Force inconstante"] = {
24661,
},
["Puissance d'attaque - Farouche (+574)"] = {
24694,
},
["Invocation de Bourbie"] = {
24696,
},
["Puissance d'attaque - Farouche (+280)"] = {
24697,
},
["Cuirasse de rêvécaille"] = {
24703,
1213751,
},
["Lancement de boule puante"] = {
24706,
},
["Costume de pirate"] = {
24717,
},
["Costume de ninja"] = {
24718,
466596,
},
["Costume de gnome lépreux"] = {
24719,
},
["Costume aléatoire"] = {
24720,
},
["Costume de squelette"] = {
24724,
},
["Nommer un adjoint de Nozdormu"] = {
24726,
},
["Costume de chauve-souris"] = {
24733,
},
["Costume de fantôme"] = {
24737,
},
["Costume de feu follet"] = {
24741,
},
["Déguisement en sectateur du crépuscule"] = {
24748,
24782,
},
["Dessiner les glyphes anciens"] = {
24815,
},
["Briser la Gemme d'âme"] = {
24828,
},
["Pierre de pouvoir sacrée"] = {
24833,
},
["Brassards de crache-feu"] = {
24846,
1213726,
},
["Gantelets de crache-feu"] = {
24847,
1213728,
},
["Cuirasse de crache-feu"] = {
24848,
1213731,
},
["Brassards de traqueuse des sables"] = {
24849,
1213717,
},
["Gantelets de traqueuse des sables"] = {
24850,
1213720,
},
["Cuirasse de traqueuse des sables"] = {
24851,
1213723,
},
["Orbe sanctifié"] = {
24865,
},
["Création d'un blason de signal : Feu"] = {
24874,
},
["Glyphe terrestre"] = {
24884,
},
["Création d'un blason de signal : Air"] = {
24885,
},
["Création d'un blason de signal : Terre"] = {
24887,
},
["Création d'un blason de signal : Eau"] = {
24888,
},
["Création d'une chevalière de signal : Feu"] = {
24889,
},
["Création d'une chevalière de signal : Air"] = {
24890,
},
["Création d'une chevalière de signal : Terre"] = {
24891,
},
["Création d'une chevalière de signal : Eau"] = {
24892,
},
["Création d'un sceptre de signal : Feu"] = {
24895,
},
["Création d'un sceptre de signal : Air"] = {
24896,
},
["Création d'un sceptre de signal : Terre"] = {
24897,
},
["Création d'un sceptre de signal : Eau"] = {
24898,
},
["Jambières runiques ténébreuses"] = {
24901,
},
["Ceinture runique ténébreuse"] = {
24902,
},
["Bottes runiques ténébreuses"] = {
24903,
},
["Gantelets de sombrerune"] = {
24912,
},
["Heaume de sombrerune"] = {
24913,
},
["Cuirasse de sombrerune"] = {
24914,
},
["Bonbon de la Sanssaint"] = {
24930,
},
["Tunique de dragonnet noir"] = {
24940,
},
["Nettoyer la boule puante"] = {
24973,
},
["Explosion d'acide"] = {
24993,
},
["Soins des âges"] = {
24998,
1213147,
},
["Invocation de Murki"] = {
25018,
},
["Rhum doux de Rumsey"] = {
25037,
},
["Enchantement de gants (Menace)"] = {
25072,
},
["Enchantement de gants (Puissance de l'ombre)"] = {
25073,
},
["Enchantement de gants (Puissance du givre)"] = {
25074,
},
["Enchantement de gants (Puissance du feu)"] = {
25078,
},
["Enchantement de gants (Pouvoir de guérison)"] = {
25079,
},
["Enchantement de gants (Agilité excellente)"] = {
25080,
},
["Ench. de cape (Résistance au Feu supérieure)"] = {
25081,
},
["Ench. de cape (Résistance à la Nature supérieure)"] = {
25082,
},
["Enchantement de cape (Camouflage)"] = {
25083,
},
["Enchantement de cape (Discrétion)"] = {
25084,
},
["Enchantement de cape (Esquive)"] = {
25086,
},
["Huile de sorcier mineure"] = {
25117,
25124,
},
["Huile de mana mineure"] = {
25118,
25125,
},
["Huile de sorcier inférieure"] = {
25119,
25126,
},
["Huile de mana inférieure"] = {
25120,
25127,
},
["Huile de sorcier"] = {
25121,
25128,
},
["Huile de sorcier brillante"] = {
25122,
25129,
},
["Huile de mana brillante"] = {
25123,
25130,
},
["Transmutation : Feu élémentaire"] = {
25146,
},
["Invocation d'un suinteux dégoûtant"] = {
25162,
},
["Poison mortel V"] = {
25347,
25351,
},
["Feu d'artifice"] = {
25465,
},
["Pyro-côtelettes de chimaerok à la Dirge"] = {
25659,
},
["Narain !"] = {
25688,
},
["Nourriture cérébrale"] = {
25692,
25693,
},
["Sagerelle fumée"] = {
25704,
},
["Relier Le draconique pour les nuls"] = {
25719,
},
["Déposer le butin"] = {
25720,
},
["Rhum brun de Rumsey"] = {
25722,
},
["Disjonction mystique"] = {
25767,
},
["Placer la bouée en arcanite"] = {
25783,
},
["Torche d'invocation de démon"] = {
25793,
},
["Rhum de Rumsey label noir"] = {
25804,
},
["Pétards"] = {
25822,
},
["Tache lumineuse"] = {
25823,
},
["Invocation d'un bébé requin"] = {
25849,
},
["Tête légère"] = {
25851,
1307411,
},
["Chope de fête vide"] = {
25853,
},
["Transformation en renne"] = {
25860,
434495,
},
["Invocation d'un char d'assaut qiraji noir"] = {
26656,
},
["Choc de terre"] = {
25891,
1214278,
},
["Grâce de la terre"] = {
25892,
},
["Sorts explosifs"] = {
25906,
1214280,
},
["Invocation d'un char d'assaut qiraji bleu"] = {
25953,
},
["Délice de sagerelle"] = {
25954,
},
["Gâteau aux fruits secs de Graccu"] = {
25990,
},
["Gui"] = {
26004,
},
["Santé !"] = {
26008,
},
["Invocation d'un yéti mécanique paisible"] = {
26010,
},
["QAEnchant Boots +8% Speed"] = {
26019,
},
["QAEnchant Gloves +5 Herbalism"] = {
26020,
},
["Baies de fleur-de-vent"] = {
26030,
},
["Invocation d'un bonhomme de neige"] = {
26469,
},
["Invocation d'un char d'assaut qiraji rouge"] = {
26054,
},
["Invocation d'un char d'assaut qiraji jaune"] = {
26055,
},
["Invocation d'un char d'assaut qiraji vert"] = {
26056,
},
["Défenseur des Grumegueules"] = {
26066,
1318470,
},
["Invocation d'un grinche mécanique"] = {
26067,
},
["Esprit des fêtes"] = {
26074,
},
["Bourse d'âme"] = {
26085,
},
["Sac en gangrétoffe"] = {
26086,
},
["Sac en gangrétoffe du Magma"] = {
26087,
},
["Grondeterre"] = {
1320498,
},
["Aperçu de la folie"] = {
26108,
1214205,
},
["Puissance d'attaque - Farouche (+140)"] = {
26153,
},
["Clairvoyance d'obsidienne"] = {
26166,
},
["Epines chitineuses"] = {
26168,
},
["Résistance aux effets de silence 10"] = {
26208,
},
["Dim Sum"] = {
26263,
},
["Création d'une Pierre d'Elune"] = {
26265,
},
["Élixir de puissance sacrée"] = {
26277,
},
["Gants tempétueux"] = {
26279,
},
["Petite fusée de feu d'artifice rouge"] = {
26286,
},
["Petite fusée de feu d'artifice bleue"] = {
26291,
},
["Petite fusée de feu d'artifice verte"] = {
26292,
},
["Petite fusée de feu d'artifice violette"] = {
26293,
},
["Petite fusée de feu d'artifice blanche"] = {
26294,
},
["Petite fusée de feu d'artifice jaune"] = {
26295,
},
["Création d'un lanceur de fusées de feu d'artifice"] = {
26298,
},
["Création d'un lanceur de chapelet de comètes"] = {
26299,
},
["Chapelet de fusées bleu"] = {
26304,
},
["Chapelet de fusées vert"] = {
26325,
},
["Chapelet de fusées violet"] = {
26326,
},
["Chapelet de fusées rouge"] = {
26327,
},
["Chapelet de fusées blanc"] = {
26328,
},
["Chapelet de fusées jaune"] = {
26329,
},
["Grande fusée de feu d'artifice bleue"] = {
26333,
},
["Grande fusée de feu d'artifice verte"] = {
26334,
},
["Grande fusée de feu d'artifice violette"] = {
26335,
},
["Grande fusée de feu d'artifice rouge"] = {
26336,
},
["Grande fusée de feu d'artifice blanche"] = {
26337,
},
["Grande fusée de feu d'artifice jaune"] = {
26338,
},
["Invitation lunaire"] = {
26373,
},
["Chandelle d'Elune"] = {
26374,
},
["Alcool Lueur de lune"] = {
26389,
},
["Appel du tentacule"] = {
26391,
1214206,
},
["Voile des arcanes"] = {
26400,
},
["Robe de fête"] = {
26403,
},
["Habit de fête"] = {
26407,
},
["Petite comète bleue"] = {
26416,
},
["Petite comète verte"] = {
26417,
},
["Petite comète rouge"] = {
26418,
},
["Grande comète bleue"] = {
26420,
},
["Grande comète verte"] = {
26421,
},
["Grande comète rouge"] = {
26422,
},
["Chapelet de comètes bleues"] = {
26423,
},
["Chapelet de comètes vertes"] = {
26424,
},
["Chapelet de comètes rouges"] = {
26425,
},
["Chapelet de grandes comètes bleues"] = {
26426,
},
["Chapelet de grandes comètes vertes"] = {
26427,
},
["Chapelet de grandes comètes rouges"] = {
26428,
},
["Lanceur de fusées"] = {
26442,
},
["Lanceur de chapelets de fusées"] = {
26443,
},
["Bouclier mercurien"] = {
26463,
1213209,
},
["Bouclier persistant"] = {
26467,
},
["Insigne de garde-essaim"] = {
26480,
1213297,
},
["Grand chapelet de fusées bleu"] = {
26488,
},
["Grand chapelet de fusées vert"] = {
26490,
},
["Grand chapelet de fusées violet"] = {
26516,
},
["Grand chapelet de fusées rouge"] = {
26517,
},
["Grand chapelet de fusées blanc"] = {
26518,
},
["Grand chapelet de fusées jaune"] = {
26519,
},
["Fusée lunaire porte-bonheur"] = {
26521,
},
["Invocation d'un renne"] = {
26529,
},
["Invocation d'un assistant"] = {
26532,
},
["Invocation d'une assistante"] = {
26541,
},
["Ouverture du Coffre de scarabées"] = {
26587,
},
["Ouverture du Coffre de scarabées supérieur"] = {
26588,
},
["Création de Coeur en sucre"] = {
26678,
},
["Eau de cologne"] = {
26681,
},
["Parfum"] = {
26682,
},
["QAEnchant Weapon +20 Spirit"] = {
26743,
},
["Fragment de l'étoile tombée"] = {
26789,
},
["QAEnchant Weapon +15 Agility"] = {
26792,
},
["QAEnchant Weapon +22 Intellect"] = {
26793,
},
["Couverture de pique-nique"] = {
26846,
},
["Donner Bracelet d'amitié"] = {
26899,
},
["Camouflage 8"] = {
27037,
},
["Points de vie du familier augmentés +3%"] = {
27038,
},
["Coups critiques du familier augmentés +2%"] = {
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
["Morceau gauche de l'amulette du seigneur Valthalak"] = {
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
["Dégâts du familier augmentés +3%"] = {
27206,
},
["Armure du familier augmentée +10%"] = {
27225,
},
["Invocation de Gloubie"] = {
27241,
},
["Instill Lord Valthalak's Spirit DND"] = {
27360,
},
["Alambic ectoplasmique"] = {
27433,
},
["Summon Thelrin DND"] = {
27517,
},
["Réduction des dégâts des sorts"] = {
27518,
1214276,
},
["Déclencheur de drain de mana"] = {
27522,
1214258,
},
["Armure en obsidienne"] = {
27539,
1215508,
},
["Déclencheur de silence"] = {
27561,
1214272,
},
["Invocation de Colportecoeur"] = {
27570,
},
["Cascade de roses"] = {
27571,
},
["Ceinture lourde en obsidienne"] = {
27585,
1213746,
},
["Bouclier dentelé en obsidienne"] = {
27586,
1214270,
},
["Cuirasse épaisse en obsidienne"] = {
27587,
1215507,
},
["Ceinture légère en obsidienne"] = {
27588,
1213748,
},
["Emprise noire du Destructeur"] = {
27589,
1214257,
},
["Tunique de mailles en obsidienne"] = {
27590,
1214274,
},
["Révélateur de fantômes extradimensionnel"] = {
27616,
},
["Elixir de résistance"] = {
27652,
},
["Elixir d'esquive"] = {
27653,
},
["Bourse enchantée en tisse-mage"] = {
27658,
},
["Sac enchanté en étoffe runique"] = {
27659,
},
["Grand sac d'enchantement"] = {
27660,
},
["Tourtereau"] = {
27661,
},
["Lancer une flèche de Cupidon"] = {
27662,
},
["Cadeau d'amitié de Hurlevent"] = {
27664,
},
["Cadeau d'amitié de Forgefer"] = {
27665,
},
["Cadeau d'amitié de Darnassus"] = {
27666,
},
["Création d'un Assortiment de cadeaux de l'Alliance"] = {
27667,
},
["Création d'un Assortiment de cadeaux de la Horde"] = {
27668,
},
["Cadeau d'amitié d'Orgrimmar"] = {
27669,
},
["Cadeau d'amitié de Thunder Bluff"] = {
27670,
},
["Cadeau d'amitié de Fossoyeuse"] = {
27671,
},
["Infusion chromatique"] = {
462636,
},
["Prière de protection contre l'Ombre"] = {
27683,
},
["Création d'un Sac de pain artisanal de Hurlevent"] = {
27700,
},
["Création d'un Monceau de cartes de Hurlevent"] = {
27701,
},
["Création de Serments de loyauté de Hurlevent"] = {
27702,
},
["Création d'un Ballot de cartes de Forgefer"] = {
27703,
},
["Création de Serments de loyauté de Forgefer"] = {
27704,
},
["Création d'une Caisse de bière artisanale de Forgefer"] = {
27706,
},
["Création d'une Boîte de sculptures sur bois de Darnassus"] = {
27708,
},
["Création d'une Pile de cartes de Darnassus"] = {
27709,
},
["Création de Serments de loyauté de Darnassus"] = {
27710,
},
["Création d'un Paquet de cartes d'Orgrimmar"] = {
27711,
},
["Création d'une Boîte de tartelettes d'Orgrimmar"] = {
27712,
},
["Création de Serments de loyauté d'Orgrimmar"] = {
27713,
},
["Création d'un Panier de fleurs de Thunder Bluff"] = {
27714,
},
["Création d'un Sac de cartes de Thunder Bluff"] = {
27715,
},
["Création de Serments de loyauté de Thunder Bluff"] = {
27716,
},
["Création d'un Recueil de poèmes romantiques de Fossoyeuse"] = {
27717,
},
["Création d'une Liasse de cartes de Fossoyeuse"] = {
27718,
},
["Création de Serments de loyauté de Fossoyeuse"] = {
27719,
},
["Délice au lait"] = {
27720,
},
["Fondant aux myrtilles"] = {
27721,
},
["Douce surprise"] = {
27722,
},
["Désir noir"] = {
27723,
},
["Sac d'herbes cénarien"] = {
27724,
},
["Sacoche de Cénarius"] = {
27725,
},
["Morceau droit de l'amulette du seigneur Valthalak"] = {
27738,
},
["Morceau supérieur de l'amulette du seigneur Valthalak"] = {
27739,
},
["Coût de Remous réduit"] = {
27797,
},
["Jambières titanesques"] = {
27829,
},
["Eloquente"] = {
27830,
},
["Lame feuille-de-saule"] = {
27832,
},
["Ench. d'arme 2M (Agilité)"] = {
27837,
},
["Incantation de Toucher guérisseur plus rapide"] = {
27846,
},
["Coût d'Epuration réduit"] = {
27847,
},
["Augmentation de la durée des sceaux"] = {
27848,
},
["Coût de Purification et d’Épuration réduit"] = {
27850,
},
["Coût de Griffe et Griffure réduit"] = {
27851,
},
["Soins de Rétablissement augmentés"] = {
27853,
},
["Vague de soins inférieurs augmentée"] = {
27855,
},
["Dégâts des Horions augmentés"] = {
27859,
},
["Rune ténébreuse"] = {
27869,
},
["[PH] Get Token"] = {
27922,
},
["[PH] Buttress Activator"] = {
28086,
},
["Pouvoir du Gardien"] = {
28142,
28143,
28144,
28145,
1219552,
1219553,
1219557,
1219558,
},
["Portail : Karazhan"] = {
28148,
},
["Puissance d'attaque - Farouche (+420)"] = {
28154,
},
["Garde sauvage"] = {
28161,
},
["Garde-glace"] = {
28163,
},
["Ombregarde"] = {
28165,
},
["Ascendance"] = {
28200,
},
["Gants glaciaires"] = {
28205,
},
["Gilet glaciaire"] = {
28207,
},
["Cape glaciaire"] = {
28208,
},
["Poignets glaciaires"] = {
28209,
},
["Etreinte de Gaïa"] = {
28210,
},
["Tunique polaire"] = {
28219,
},
["Gants polaires"] = {
28220,
},
["Brassards polaires"] = {
28221,
},
["Cuirasse glacécaille"] = {
28222,
},
["Gantelets glacécaille"] = {
28223,
},
["Brassards glacécaille"] = {
28224,
},
["Cuirasse plaie-de-glace"] = {
28242,
},
["Gantelets plaie-de-glace"] = {
28243,
},
["Brassards plaie-de-glace"] = {
28244,
},
["Métamorphose : vache"] = {
28270,
},
["Porte-cendres"] = {
28282,
},
["Création de la Hampe d'Atiesh"] = {
28324,
},
["Commande de chariotte à vapeur"] = {
28327,
45440,
},
["Siphon dimensionnel"] = {
28347,
},
["Exorcisme d'Atiesh"] = {
28354,
},
["Appel du Porte-cendres"] = {
28414,
},
["Cuirasse de vignefer"] = {
28461,
1213715,
},
["Gants de vignefer"] = {
28462,
1213711,
},
["Ceinture de vignefer"] = {
28463,
1213709,
},
["Casque de la ronceraie"] = {
28472,
1213738,
},
["Bottes de la ronceraie"] = {
28473,
1213736,
},
["Ceinture de la ronceraie"] = {
28474,
1213734,
},
["Gilet sylvestre"] = {
28480,
1213744,
},
["Couronne sylvestre"] = {
28481,
1213742,
},
["Epaulières sylvestres"] = {
28482,
},
["Summon Terky"] = {
28487,
},
["Summon Poley"] = {
28505,
},
["Augmentation de dégâts de Flèches multiples"] = {
28539,
459593,
},
["Puissance d’attaque – Farouche (+305)"] = {
28717,
},
["Invocation de Bip-bip"] = {
28738,
},
["Invocation de M. Trémousse"] = {
28739,
},
["Invocation de Moustaches"] = {
28740,
},
["Quête - Préparer ordre de mission"] = {
28745,
},
["Infusion de mana"] = {
28760,
1219506,
},
["Glyphe de déviation"] = {
28773,
1219520,
},
["Blason de tueur"] = {
28777,
1219519,
},
["Reflet d'Horreb"] = {
28778,
},
["Essence de Sapphiron"] = {
28779,
1219515,
},
["L'Oeil du mort"] = {
28780,
},
["Mot de dégel"] = {
28800,
},
["Alimenter le feu de joie"] = {
28806,
},
["Recouvrement du toucher guérisseur"] = {
28847,
},
["Soins d'Eclair lumineux augmentés"] = {
28851,
},
["Libram de divinité"] = {
28853,
},
["Coût réduit de Mutiler et Balayage"] = {
28855,
},
["Charges de bouclier d’eau augmentées"] = {
28856,
},
["Dégâts de foudre augmentés"] = {
28857,
},
["L'Oeil de diminution"] = {
28862,
},
["Consomption"] = {
1231330,
},
["Invocation d'un esprit de l'été"] = {
28871,
},
["Arme consacrée"] = {
28891,
469647,
1224422,
},
["Huile de sorcier bénie"] = {
28898,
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
["Palefroi squelettique"] = {
29059,
},
["Griller du S'morc"] = {
29116,
},
["Décharge électrique"] = {
29150,
1220536,
},
["Etreinte stygienne"] = {
29162,
},
["Bière scintillante"] = {
29236,
},
["Invocation d'un élémentaire de braise"] = {
29305,
},
["Test Sapper Charge"] = {
29324,
},
["Petit pain grillé"] = {
29332,
},
["Saucisse du solstice d'été"] = {
29333,
},
["S'morc grillé"] = {
29334,
},
["Tarte au sureau"] = {
29335,
},
["Puissance du Fléau"] = {
29467,
1219510,
},
["Résistance du Fléau"] = {
29475,
1219507,
},
["Robustesse du Fléau"] = {
29480,
1219511,
},
["Pouvoir du Fléau"] = {
29483,
1219512,
},
["La Carapace du fouisseur"] = {
29506,
1213375,
},
["Jom Gabbar"] = {
29602,
1213366,
},
["Boulet de canon enflammé"] = {
29639,
},
["Tir d'épines"] = {
29646,
},
["Obus incendiaire"] = {
29647,
1314040,
},
["Tir de venin"] = {
29653,
},
["Piqûre du gardien"] = {
29655,
},
["Pastille de cristal pour la gorge"] = {
30018,
},
["Bandage imprégné de cristaux"] = {
30021,
},
["Recette : Pastille de cristal pour la gorge"] = {
30048,
},
["Marque de l'Aube inférieure"] = {
30088,
},
["Marque de l'Aube"] = {
30089,
},
["Marque de l'Aube supérieure"] = {
30090,
},
["Invocation d'un bébé tigre blanc"] = {
30152,
},
["Invocation d'un jeune hippogryphe"] = {
30156,
},
["Fusée violette"] = {
30161,
},
["Cocktail de jus de poumon permanent"] = {
30164,
},
["Costume d'ogre violet"] = {
30167,
},
["Poudre de scorpok terrestre permanente"] = {
30173,
},
["Tortue de monte"] = {
30174,
},
["Potion de cortex cérébral permanente"] = {
30175,
},
["Gomme de gésier permanente"] = {
30177,
},
["R.O.I.D.S. permanent"] = {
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
["Sens amplifiés"] = {
30297,
},
["Brillance de Zanza permanente"] = {
30331,
},
["Esprit de Zanza permanent"] = {
30336,
},
["Rapidité de Zanza permanente"] = {
30338,
},
["Aspect de la vipère"] = {
415423,
},
["Ombrefiel"] = {
401977,
},
["Sprotchelin sinistre"] = {
42609,
},
["Découverte de poissons"] = {
43308,
},
["Vêtements d’hiver vert"] = {
44950,
},
["Bottes d’hiver"] = {
44953,
},
["Vêtements d’hiver rouge"] = {
44958,
},
["Apprentissage"] = {
55884,
402265,
},
["Ravasaure peau-de-venin"] = {
64659,
},
["Invocation du jeune peau-de-venin"] = {
65183,
},
["Lanterne lunaire"] = {
104047,
},
["Lanterne de fête"] = {
104049,
},
["Paquetage du service client"] = {
308395,
},
["Chargement"] = {
349858,
},
["Éclair de givre"] = {
1293790,
1298416,
},
["Trait de l’ombre"] = {
467740,
1292155,
1292158,
1293407,
1305398,
1312438,
},
["Flacon de diamant"] = {
1318073,
},
["CUL SEC ! CUL SEC ! CUL SEC !"] = {
363881,
},
["Potion de soigneur supérieure"] = {
1251744,
1251946,
},
["Lancer de torche"] = {
367062,
1293966,
},
["Allumer la torche"] = {
369463,
1235777,
},
["Éclair"] = {
434842,
1292679,
1292851,
},
["Pierre de mort supérieure"] = {
370289,
},
["Rune de téléportation : antichambre"] = {
370301,
},
["Orbe de corruption"] = {
370303,
},
["Bâtonnet de nécromancie"] = {
370308,
},
["Amas de spores fongiques"] = {
370336,
},
["Rune de téléportation : antre du Wyrm de givre"] = {
370343,
},
["Dague rituelle"] = {
370347,
},
["Phylactère de secours"] = {
370391,
},
["Masque funéraire"] = {
370423,
},
["Relique squelette"] = {
370531,
},
["Rune de bonne fortune"] = {
370630,
},
["Invocation d’un palefroi squelettique"] = {
381599,
},
["Barre d’attache squelettique"] = {
370647,
},
["Éclairs de Thaddius"] = {
370831,
},
["Don de l’araignée"] = {
370832,
},
["Invocation d’une araignée"] = {
1314364,
},
["Poches pleines de friandises"] = {
398117,
},
["Tireur rapide"] = {
398197,
},
["Runecarving Test - Crippling Poison"] = {
398608,
},
["Gravure de plastron (Breuvage mortel)"] = {
400080,
},
["Gravure de pantalon (Entre les deux yeux)"] = {
400081,
},
["Gravure de plastron (Juste une égratignure)"] = {
400082,
},
["Gravure de bottes (Encaisser les coups)"] = {
400093,
},
["Gravure de gants (Estropier)"] = {
400094,
},
["Gravure de plastron (Tireur rapide)"] = {
400095,
},
["Gravure de ceinture (Lancer de shuriken)"] = {
400096,
},
["Gravure de pantalon (Danse des lames)"] = {
400099,
},
["Gravure de ceinture (Pas de l’ombre)"] = {
400101,
},
["Gravure de pantalon (Envenimer)"] = {
400102,
},
["Gravure de gants (Frappe-ténèbres)"] = {
400105,
},
["Gravure runique : enseigne la gravure Rune de Cutty"] = {
401489,
},
["Exhumer le trésor"] = {
401617,
416304,
417433,
418599,
421424,
},
["Traduire les notes de sort"] = {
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
["Gravure de cape (Barrage des arcanes)"] = {
401722,
},
["Gravure de casque (Bonne série)"] = {
401749,
},
["Gravure de bottes (Gel mental)"] = {
401752,
},
["Gravure de casque (Protection avancée)"] = {
401754,
},
["Gravure de gants (Déflagration des arcanes)"] = {
401757,
},
["Gravure de plastron (Ardeur épuisante)"] = {
401759,
},
["Gravure de gants (Javelot de glace)"] = {
401760,
},
["Gravure de brassards (Remonter le temps)"] = {
401761,
},
["Gravure de ceinture (Éclair de givrefeu)"] = {
401762,
},
["Gravure de ceinture (Barrage de projectiles)"] = {
401763,
},
["Gravure de cape (Surchauffe)"] = {
401764,
},
["Gravure de plastron (Doigts de givre)"] = {
401765,
},
["Gravure de plastron (Régénération)"] = {
401767,
},
["Gravure de pantalon (Flamme vivante)"] = {
401768,
},
["Combiner les éléments de carte"] = {
401847,
416288,
417434,
418600,
421425,
},
["Gravure de pantalon (Prière de guérison)"] = {
402848,
},
["Gravure de gants (Mot de l’ombre : Mort)"] = {
402849,
},
["Gravure de cape (Protection de l’âme)"] = {
402850,
},
["Gravure de pantalon (Homoncules)"] = {
402852,
},
["Gravure de cape (Soins de lien)"] = {
402853,
},
["Gravure de pantalon (Souffrance partagée)"] = {
402854,
},
["Gravure de bottes (Suppression de la douleur)"] = {
402855,
},
["Gravure de cape (Toucher vampirique)"] = {
402857,
},
["Gravure de gants (Cercle de soins)"] = {
402859,
},
["Gravure de gants (Pénitence)"] = {
402862,
},
["Gravure de casque (Œil du Vide)"] = {
402864,
},
["Crochet à viande"] = {
403228,
},
["Gravure de bottes (Régénération enragée)"] = {
403467,
},
["Gravure de gants (Ivresse de la victoire)"] = {
403470,
},
["Gravure de bottes (Intervention)"] = {
403472,
},
["Gravure de plastron (Frénésie sanglante)"] = {
403474,
},
["Gravure de gants (Dévaster)"] = {
403475,
},
["Gravure de pantalon (Tonnerre furieux)"] = {
403476,
},
["Gravure de plastron (Flagellation)"] = {
403480,
},
["Gravure de casque (Rage infinie)"] = {
403489,
},
["Gangrarmure"] = {
403619,
},
["Salve de Traits de l’ombre"] = {
1314274,
},
["Gravure de gants (Hanter)"] = {
403919,
},
["Gravure de cape (Siphon d’âme)"] = {
403920,
},
["Gravure de gants (Trait du chaos)"] = {
403925,
},
["Gravure de plastron (Maîtrise de la canalisation)"] = {
403932,
},
["Gravure de gants (Salve de traits de l’ombre)"] = {
403936,
},
["Gravure de plastron (Lac de feu)"] = {
403937,
},
["Gravure de gants (Métamorphose)"] = {
403938,
},
["Combiner les éléments de rune"] = {
406651,
},
["Déflagration des profondeurs"] = {
406746,
},
["Invocation de Soboz"] = {
407580,
417056,
417315,
418065,
},
["Courroux vengeur"] = {
407788,
},
["Sceau du martyr"] = {
407798,
},
["Chaîne d’éclairs"] = {
461686,
461687,
463641,
463946,
468671,
},
["Offrande de sang"] = {
408755,
426639,
},
["Apprendre la relique"] = {
408824,
421508,
},
["Libram de découverte"] = {
408833,
},
["Gravure de ceinture (Rage concentrée)"] = {
409163,
},
["Cœur de lion"] = {
409580,
},
["Apprendre la relique (Jugement)"] = {
409920,
},
["Libram de jugement"] = {
409930,
},
["Pourfendeur de cobras"] = {
410115,
},
["Gravure de gants (Guide de lumière)"] = {
409999,
},
["Gravure de gants (Main de rétribution)"] = {
410001,
},
["Gravure de gants (Frappe du croisé)"] = {
410002,
},
["Gravure de pantalon (Maîtrise des auras)"] = {
416037,
},
["Gravure de pantalon (Bouclier du vengeur)"] = {
410008,
},
["Gravure de pantalon (Main de sacrifice)"] = {
410010,
},
["Gravure de pantalon (Source d’inspiration)"] = {
410011,
},
["Gravure de brassard (Marteau du vertueux)"] = {
410013,
},
["Gravure de plastron (Tempête divine)"] = {
410014,
},
["Gravure de cape (Lumière divine)"] = {
410015,
},
["Gravure de plastron (Frappes féroces)"] = {
410021,
},
["Gravure de pantalon (Rugissement sauvage)"] = {
410023,
},
["Gravure de gants (Mutilation)"] = {
410025,
},
["Gravure de bottes (Instincts de survie)"] = {
410027,
},
["Gravure de gants (Croissance sauvage)"] = {
410028,
},
["Gravure de Ceinture (Éclipse)"] = {
410029,
},
["Gravure de pantalon (Fleur de vie)"] = {
410033,
},
["Gravure de ceinture (Nourrir)"] = {
410059,
},
["Gravure de bottes (État de rêve)"] = {
410060,
},
["Gravure de plastron (Fureur de Hurlorage)"] = {
410061,
},
["Gravure de ceinture (Nova de feu)"] = {
410093,
},
["Gravure de plastron (Surcharge)"] = {
410094,
},
["Gravure de gants (Explosion de lave)"] = {
410095,
},
["Gravure de plastron (Spécialisation Ambidextrie)"] = {
410096,
},
["Gravure de gants (Bouclier d’eau)"] = {
410097,
},
["Gravure de plastron (Maîtrise du bouclier)"] = {
410098,
},
["Gravure de pantalon (Soutien ancestral)"] = {
410099,
},
["Gravure de ceinture (Arme du Maelström)"] = {
410100,
},
["Gravure de pantalon (Bouclier de terre)"] = {
410101,
},
["Gravure de bottes (Esprit de l’alpha)"] = {
410103,
},
["Gravure de brassards (Remous)"] = {
410105,
},
["Gravure de pantalon (Voie de la terre)"] = {
410107,
},
["Gravure de ceinture (Tir assuré)"] = {
410109,
},
["Gravure de plastron (Maîtrise des bêtes)"] = {
410110,
},
["Gravure de pantalon (Tir mortel)"] = {
410111,
},
["Gravure de plastron (Maître tireur)"] = {
410113,
},
["Gravure de ceinture (Perce-faille)"] = {
410114,
},
["Gravure de bottes (Spécialisation Ambidextrie)"] = {
410116,
},
["Gravure de bottes (Lance-piège)"] = {
410118,
},
["Gravure de gants (Tir de la chimère)"] = {
410121,
},
["Gravure de plastron (Loup solitaire)"] = {
410122,
},
["Gravure de gants (Tir explosif)"] = {
410123,
},
["Apprendre la rune par souvenir"] = {
410958,
},
["Apprendre la rune par prophétie"] = {
410971,
},
["Placer l’appât"] = {
411186,
416772,
418489,
421295,
422488,
428604,
1283137,
},
["Musc de chien de prairie"] = {
411622,
},
["Apprivoiser une bête"] = {
1277794,
1278028,
1278029,
},
["Déguisement rusé ?"] = {
412179,
},
["Création d’onguent"] = {
412428,
},
["Filet de poisson"] = {
412718,
},
["Icône de barricade"] = {
413338,
},
["Icône dyadique"] = {
413429,
},
["Icône lithique"] = {
413432,
},
["Combination des Fleurs de la prairie"] = {
413651,
},
["Icône kajarique"] = {
413839,
},
["Placer la Couronne de prairie"] = {
414724,
},
["Apprendre l’idole (Rage ursine)"] = {
414825,
},
["Idole de la rage ursine"] = {
414826,
},
["Bulbe de plante"] = {
414953,
},
["Icône clastique"] = {
415012,
},
["Icône galvanique"] = {
415015,
},
["Exorciste"] = {
415076,
},
["Gravure de cape (Tempête cramoisie)"] = {
415918,
},
["Gravure de cape (Tromblon)"] = {
415922,
},
["Gravure de bottes (Affût)"] = {
415926,
},
["Gravure de bottes (Puissance des sorts)"] = {
415934,
},
["Gravure de gants (Bombe vivante)"] = {
415936,
},
["Gravure de pantalon (Régénération de masse)"] = {
415939,
},
["Gravure de plastron (Illumination)"] = {
415942,
},
["Gravure de ceinture (Trait givre-sort)"] = {
415948,
},
["Gravure de casque (Douleur et souffrance)"] = {
415991,
},
["Gravure de plastron (Heureux hasard)"] = {
415995,
},
["Gravure de gants (Incandescence mentale)"] = {
415996,
},
["Gravure de plastron (Force d’âme)"] = {
415997,
},
["Gravure de bottes (Posture du gladiateur)"] = {
416002,
},
["Gravure de gants (Fureur obsessionnelle)"] = {
416003,
},
["Gravure de ceinture (Vague de sang)"] = {
416004,
},
["Gravure de ceinture (Moment exact)"] = {
416005,
},
["Gravure de pantalon (Affliction éternelle)"] = {
416008,
},
["Gravure de plastron (Tactique démoniaque)"] = {
416009,
},
["Gravure de bottes (Connaissance démoniaque)"] = {
416014,
},
["Gravure de brassards (Incinérer)"] = {
416015,
},
["Gravure de bottes (Danse des malveillants)"] = {
416017,
},
["Gravure de bottes (Bouclier saint)"] = {
416028,
},
["Gravure de bottes (L’art de la guerre)"] = {
416031,
},
["Gravure de bottes (Gardé par la Lumière)"] = {
416035,
},
["Gravure de plastron (Survie du plus fort)"] = {
416042,
},
["Gravure de gants (Éclat solaire)"] = {
416044,
},
["Gravure de gants (Coup de crâne)"] = {
416046,
},
["Gravure de pantalon (Lacérer)"] = {
416049,
},
["Gravure de plastron (Graine de vie)"] = {
416050,
},
["Gravure de brassards (Feux d’Élune)"] = {
416051,
},
["Gravure de ceinture (Surtension)"] = {
416054,
},
["Gravure de casque (Dextérité mentale)"] = {
416055,
},
["Gravure de plastron (Pluie guérisseuse)"] = {
416057,
},
["Gravure de cape (Cohérence)"] = {
416062,
},
["Gravure de casque (Brûler)"] = {
416066,
},
["Gravure de casque (Réflexes félins)"] = {
416083,
},
["Gravure de casque (Prêt à tirer)"] = {
416085,
},
["Gravure de ceinture (Spécialiste de la mêlée)"] = {
416086,
},
["Gravure de bottes (Frappe de wyverne)"] = {
416089,
},
["Gravure de casque (Tueur rapide)"] = {
416090,
},
["Gravure de pantalon (Entraînement de sniper)"] = {
416091,
},
["Gravure de brassards (Fureur du raptor)"] = {
416093,
},
["Phéromone d’aspic"] = {
416861,
},
["Restauration amplifiée"] = {
417123,
},
["Elixir de Videre"] = {
417627,
},
["Falsifier des documents"] = {
417743,
},
["Musc de lapin"] = {
418236,
},
["Sanguinaire primordial"] = {
418509,
},
["Affaiblissement Résistance au feu -15"] = {
418738,
},
["Idole lunaire"] = {
419288,
},
["Un endroit très accueillant"] = {
419417,
},
["Idole féroce"] = {
420493,
},
["Placer l’œuf"] = {
420664,
},
["Placer la bannière de guerre"] = {
420666,
},
["Bannière de guerre de la Horde"] = {
420667,
},
["Nourriture de l’âme"] = {
420709,
},
["Forme onirique"] = {
1234770,
},
["Icône de tempête"] = {
420799,
},
["Mirage"] = {
1231806,
},
["Main secourable"] = {
420877,
420878,
},
["Allumer le baril de poudre"] = {
420899,
},
["Harpon de pêche"] = {
420964,
},
["Puits aux souhaits - Donner la rune"] = {
421197,
},
["Indigestion diabolique"] = {
421262,
},
["Musc de daim"] = {
421311,
},
["Totem de bataille"] = {
421406,
},
["Combiner des fleurs de la clairière"] = {
421436,
},
["Géode en forme de crâne"] = {
421479,
},
["Libram des bénédictions"] = {
421510,
},
["Libram de justice"] = {
421535,
},
["Donner un appât"] = {
421599,
},
["Donner une friandise"] = {
422171,
},
["Planter des graines de citrouille"] = {
422387,
},
["Harpon noueux"] = {
422397,
},
["Création d’un prototype de moteur"] = {
422477,
},
["Installation de moteur"] = {
422478,
},
["Plaie des branchies"] = {
422746,
},
["Poison corrosif antique"] = {
422996,
},
["Puissance d’attaque – Farouche (+59)"] = {
423002,
},
["Tonnerre fracassant"] = {
423003,
},
["Coups de vent"] = {
423004,
},
["Idole déséquilibrée de la Lune"] = {
423186,
},
["Équilibre"] = {
423187,
},
["Vitesse de nage mineure"] = {
423298,
},
["Bonus d’équipement de tueur de bête"] = {
423299,
},
["Protection de M’grrgl"] = {
423300,
},
["Fétiche de Malice"] = {
423474,
},
["Baguette d’apprivoisement de wyverne"] = {
423478,
},
["Détection du camouflage mineure"] = {
423481,
},
["Imprégnation de baguette"] = {
423549,
1234598,
},
["Idole déséquilibrée du Fauve"] = {
424336,
},
["Idole déséquilibrée du Rêve"] = {
424339,
},
["Expérience de mort imminente"] = {
424472,
},
["Unité d’autorecyclage de déchiqueteur"] = {
424641,
},
["Gravure de pantalon (Éruption stellaire)"] = {
424718,
},
["Gravure de ceinture (Berserk)"] = {
424760,
},
["Gravure de bottes (Roi de la jungle)"] = {
424765,
},
["Recyclage"] = {
424788,
},
["Gravure de gants (Coup de sabre)"] = {
424984,
},
["Gravure de gants (Coupe-gorge)"] = {
424988,
},
["Gravure de gants (Main gauche)"] = {
424990,
},
["Gravure de plastron (Ombres meurtrières)"] = {
424992,
},
["Exploser la porte"] = {
425067,
},
["Combiner les demi-clés"] = {
425094,
},
["Gravure de ceinture (Couteau empoisonné)"] = {
425102,
},
["Gravure de bottes (Maître de la discrétion)"] = {
425103,
},
["Gravure de pantalon (Veines glaciales)"] = {
425170,
},
["Gravure de pantalon (Éruption d’arcanes)"] = {
425171,
},
["Gravure de bottes (Préservation chronostatique)"] = {
425189,
},
["Gravure de brassards (Mot de pouvoir : Barrière)"] = {
425213,
},
["Gravure de plastron (Foi distordue)"] = {
425215,
},
["Gravure de bottes (Fléau du Vide)"] = {
425216,
},
["Invocation d’un élémentaire putréfié"] = {
425285,
},
["Gravure de ceinture (Rénovation surpuissante)"] = {
425309,
},
["Gravure de ceinture (Regain d’espoir)"] = {
425310,
},
["Gravure de bottes (Esprit du rédempteur)"] = {
425312,
},
["Gravure de bottes (Dispersion)"] = {
425314,
},
["Rage long-voyante"] = {
425336,
},
["Gravure de pantalon (Loup fantôme supérieur)"] = {
425343,
},
["Gravure de gants (Éclair de lave)"] = {
425344,
},
["Gravure de gants (Frappe rapide)"] = {
425443,
},
["Gravure de plastron (Coup déchaîné)"] = {
425444,
},
["Gravure de plastron (Porteguerre)"] = {
425445,
},
["Gravure de pantalon (Consumé par la rage)"] = {
425446,
},
["Gravure de pantalon (Assaut frénétique)"] = {
425447,
},
["Mangeur de rêves"] = {
451439,
},
["Gravure de pantalon (Pacte démoniaque)"] = {
425476,
},
["Gravure de pantalon (Grâce démoniaque)"] = {
425477,
},
["Lancer d’appât"] = {
425497,
},
["Cor de Lordaeron"] = {
425600,
},
["Gravure de plastron (Sol sacré)"] = {
425618,
},
["Gravure de plastron (Egide)"] = {
425619,
},
["Gravure de pantalon (Réprimandes)"] = {
425621,
},
["Gravure de gants (Écharper)"] = {
425758,
},
["Gravure de plastron (Frappes de cobra)"] = {
425759,
},
["Gravure de pantalon (Propagation du serpent)"] = {
425760,
},
["Gravure de pantalon (Frappe latérale)"] = {
425762,
},
["Latence de l’arène"] = {
425798,
},
["Gravure de bottes (Totem de leurre)"] = {
425882,
},
["Gravure de bottes (Éveil ancestral)"] = {
425883,
},
["Plaie de la pourriture"] = {
425887,
},
["Champifond"] = {
426019,
},
["Idole du fauve"] = {
426072,
},
["Gravure de ceinture (Protection malléable)"] = {
426175,
},
["Gravure de ceinture (Fourreau de lumière)"] = {
426178,
},
["Gravure de ceinture (Imprégnation de lumière)"] = {
426180,
},
["Icône sulfureuse"] = {
426257,
},
["Gravure de ceinture (Évocation)"] = {
426443,
},
["Gravure de ceinture (Grimoire de synergie)"] = {
426445,
},
["Gravure de ceinture (Ombre et flammes)"] = {
426452,
},
["Gravure de bottes (Ombreflamme)"] = {
426467,
},
["Gravure sur casque (Vengeance)"] = {
426470,
},
["Gravure de bottes (Cri de ralliement)"] = {
426491,
},
["Parler avec les morts ?"] = {
426606,
},
["Élixir des regrets accumulés"] = {
426607,
},
["Élixir de clairvoyance"] = {
426612,
},
["Carnage"] = {
426754,
},
["Vigilance"] = {
1302264,
},
["Remplacer les fournitures"] = {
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
["Mantelet de la Deuxième guerre"] = {
427061,
},
["Gravure de casque (Goût du sang)"] = {
427076,
},
["Gravure de casque (Vigilance)"] = {
427078,
},
["Gravure de casque (Maîtrise du bouclier)"] = {
427080,
},
["Gravure de brassards (Saccager)"] = {
427081,
},
["Gravure de brassards (Épée et bouclier)"] = {
427082,
},
["Gravure de brassards (Démolisseurs)"] = {
427084,
},
["Contrecoup du Vide"] = {
427144,
},
["Uniforme d’initié écarlate"] = {
427592,
},
["Bandages du phénix"] = {
428424,
},
["Transfert planaire"] = {
428489,
},
["Piéger la créature"] = {
428567,
},
["Étourdissement"] = {
436473,
461579,
461628,
},
["Gravure de brassards (Grâce de la Lumière)"] = {
429242,
},
["Gravure de casque (Sanctuaire amélioré)"] = {
429247,
},
["Gravure de casque (Colère)"] = {
429249,
},
["Gravure de casque (Fanatisme)"] = {
429251,
},
["Gravure de brassards (Puissance purifiante)"] = {
429255,
},
["Gravure de brassards (Marteau de courroux amélioré)"] = {
429261,
},
["Gravure de casque (Congélation)"] = {
429304,
},
["Gravure de casque (Anomalie temporelle)"] = {
429306,
},
["Gravure de brassards (Armure de la fournaise)"] = {
429308,
},
["Gravure de brassards (Déplacement)"] = {
429309,
},
["Gravure de brassards (Trait de bûcher)"] = {
429311,
},
["Talisman d’écailles changeantes"] = {
429339,
},
["Détruire la boîte"] = {
429347,
},
["Rameau d’ombres"] = {
431268,
},
["Libram de bannissement"] = {
429578,
},
["Explosifs de démolition"] = {
429732,
},
["Invocation de sabre-de-nuit sentinelle"] = {
429856,
},
["Invocation d’un loup voltigeur"] = {
429857,
},
["Démence du Vide"] = {
429867,
429868,
},
["Déroulement de sac"] = {
429961,
},
["Sombre clairvoyance"] = {
429972,
},
["Clairvoyance primordiale"] = {
430021,
},
["Déchiffrage de parchemin"] = {
437707,
467763,
467782,
468225,
},
["Réintégration"] = {
430318,
},
["Cri de ralliement d’Ashenvale"] = {
430352,
},
["Arme aiguisée – Toucher"] = {
430392,
},
["Pierre à aiguiser de Brassenoire"] = {
430397,
},
["Régénération du mana et toucher des sorts augmentés"] = {
430585,
},
["Huile de mana de Brassenoire"] = {
430409,
},
["Aguerri"] = {
430432,
},
["Récupération arcanique"] = {
430948,
},
["Précision des arcanes"] = {
430949,
},
["Protection arcanique : feu"] = {
430950,
},
["Protection arcanique : givre"] = {
430951,
},
["Réceptacle d’âme"] = {
431362,
},
["Gravure de casque (Étripage)"] = {
431447,
},
["Gravure de casque (Écorce améliorée)"] = {
431449,
},
["Gravure de casque (Grands vents)"] = {
431451,
},
["Gravure de brassards (Régénération frénétique améliorée)"] = {
431461,
},
["Gravure de brassards (Efflorescence)"] = {
431468,
},
["Gravure de brassards (Focalisation du feu)"] = {
431601,
},
["Gravure de brassards (T.N.T.)"] = {
431611,
},
["Gravure de casque (Égide divine)"] = {
431650,
},
["Gravure de ceinture (Pointe mentale)"] = {
431663,
},
["Gravure de brassards (Vague de Lumière)"] = {
431669,
},
["Gravure de brassards (Désespoir)"] = {
431673,
},
["Gravure de brassards (Zone de Vide)"] = {
431705,
},
["Gravure de casque (Pandémie)"] = {
431743,
},
["Gravure de casque (Explosion de fumées)"] = {
431745,
},
["Gravure de brassards (Affliction instable)"] = {
431747,
},
["Gravure de brassards (Invocation d’un gangregarde)"] = {
431756,
},
["Gravure de brassards (Aura d’immolation)"] = {
431758,
},
["Roueur automatique"] = {
432139,
},
["Trophée tête-de-loup"] = {
432190,
},
["Gravure de casque (Raz-de-marée)"] = {
432234,
},
["Gravure de brassards (Tonnerre grondant)"] = {
432236,
},
["Gravure de brassards (Horion statique)"] = {
432238,
},
["Gravure de brassards (Surchargé)"] = {
432241,
},
["Gravure de casque (Attaques focalisées)"] = {
432291,
},
["Gravure de casque (Toute-puissance de combat)"] = {
432293,
},
["Gravure de casque (Honneur des voleurs)"] = {
432295,
},
["Gravure de brassards (Tailler dans le vif)"] = {
432297,
},
["Gravure de brassards (Carnage)"] = {
432299,
},
["Gravure de brassards (Avantage déloyal)"] = {
432301,
},
["Canalisation"] = {
1287557,
},
["Potion de Brise-bourrasque"] = {
433427,
},
["Donner de l’eau"] = {
433551,
},
["Réceptacle d’âme infini"] = {
433813,
},
["Sacrifice de sang"] = {
1294644,
},
["Alchimie de sang"] = {
433883,
433884,
446672,
446674,
463556,
1216026,
1216027,
},
["Pose de bâtonnet d’éclair"] = {
434350,
},
["Hou, ça pique !"] = {
434488,
},
["Création de rosaire"] = {
434503,
},
["Passage liminal"] = {
434752,
},
["Mixture"] = {
434814,
},
["Purification de la corruption"] = {
434827,
},
["Choc d’électrocuteur"] = {
434839,
},
["Déchiqueteur arcanique de Mekkatorque"] = {
434841,
},
["Évocation mineure"] = {
434851,
},
["Collecte de spécimens"] = {
434957,
},
["Âme du Vide"] = {
434994,
},
["[DNT] Desiccated Seed Pod"] = {
434996,
},
["Sculpture en soufre"] = {
435086,
},
["Idole de moquerie"] = {
435097,
},
["Apprendre la rune"] = {
435120,
466668,
},
["Chambre de combustion miniature"] = {
435167,
},
["Eau d’Élune’ara"] = {
435180,
},
["Combiner des notes de sort partielles"] = {
435185,
},
["Offrande à l’esprit du vent"] = {
435218,
},
["Clé de cage à puma"] = {
435317,
},
["Un cœur dur"] = {
435359,
},
["DNT SF Phase"] = {
435445,
},
["Enchantement d’arme (Démantèlement)"] = {
435481,
},
["Puissance d’attaque – Farouche (+69)"] = {
435531,
},
["Armes de pugilat augmentées"] = {
439651,
},
["Compréhension"] = {
435563,
},
["Monocle gneuro-lié en arcano-filament"] = {
435610,
},
["[DNT] Tarnished Prayer Bead I"] = {
435818,
},
["Cuir faiblement luminescent"] = {
435819,
},
["Arcano-filament hyperconducteur"] = {
435827,
},
["[DNT] Tarnished Prayer Bead II"] = {
435833,
},
["Corde d’invocatrice"] = {
435841,
},
["[DNT] Tarnished Prayer Bead III"] = {
435844,
},
["Mantelet d’invocatrice"] = {
435848,
},
["Bénédiction de Jani"] = {
435869,
},
["Dissipation de gniode"] = {
435895,
},
["Expérience gyromatique 420b"] = {
435900,
},
["Enchantement de plastron (Électrocution vengeresse)"] = {
435903,
},
["Capuche gneuro-liée luminescente"] = {
435904,
},
["Cage cérébrale en vrai-argent réfléchissant"] = {
435906,
},
["Casque anti-interférences trempé"] = {
435908,
},
["Plaques en vrai-argent faiblement radioactif"] = {
435910,
},
["Camail hyperconducteur en écailles lumineux"] = {
435949,
},
["Chaperon de canalisation gneuro-conducteur"] = {
435951,
},
["Chaperon antiradiation en écailles"] = {
435953,
},
["Rouages polis en vrai-argent"] = {
435956,
},
["Mur de rouages en vrai-argent"] = {
435958,
},
["Feuille d’or hyperconductrice"] = {
435960,
439870,
},
["Libram de délivrance"] = {
435962,
},
["Bombe à radiations puissante"] = {
435963,
435964,
},
["Bombe à radiations Ev-Lan"] = {
435966,
435968,
},
["Gniode isolant"] = {
435969,
},
["Potion de régénération faiblement irradiée"] = {
435971,
},
["Radiations moyennes"] = {
435973,
},
["Bénédictions amplifiées"] = {
435984,
},
["Transfigurateur de trogg 3000"] = {
435986,
},
["Rune inerte"] = {
435994,
},
["Rapetisseur de monde"] = {
436041,
},
["Poulet d’attaque domestiqué"] = {
436069,
439731,
},
["Minuscule coffre renforcé"] = {
436104,
},
["Frapper le gong"] = {
436278,
},
["Horion sacré augmenté"] = {
436284,
},
["Coût d’Horion de flammes réduit"] = {
436286,
},
["Colère augmentée"] = {
436287,
},
["Raptor tacheté de sang"] = {
436288,
463007,
},
["Clé de la cage rouillée"] = {
436295,
},
["Course folle d’Aragriar"] = {
436326,
},
["Tigre du Bengale"] = {
436327,
},
["Exsanguination"] = {
436332,
},
["Talisman du bosquet sang-lié"] = {
436342,
},
["Nova de sang"] = {
436347,
},
["Gravure de plastron (Maîtrise à deux mains)"] = {
436368,
},
["Sanctuaire sanguin"] = {
436373,
},
["Essence de pacte infernal"] = {
436375,
},
["Talisman tigre-sang"] = {
436379,
},
["Bijou de tempête de sang"] = {
436381,
},
["Offrande de lumière sanglante"] = {
436383,
},
["Bénédiction du Loa du sang"] = {
436387,
},
["Tempête de sang"] = {
436414,
},
["Provisions de piste"] = {
436432,
},
["Fouette-sang"] = {
436469,
},
["Tempête mouchetée de sang"] = {
436477,
},
["Impact infernal"] = {
436478,
},
["Puissance d’attaque - Farouche (+80)"] = {
436480,
},
["Enchaînement écorce-sang"] = {
436482,
},
["Imprégnation de noyau du Vide"] = {
436545,
},
["DNT Void Phase"] = {
436563,
},
["Gravure de cape (Éventail de couteaux)"] = {
436609,
},
["Coups critiques du familier +1 %"] = {
436690,
},
["Intelligence étendue"] = {
436949,
},
["Robustesse augmentée"] = {
436951,
},
["Utiliser l’écho"] = {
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
["Fauverie accentuée"] = {
436956,
},
["Appel totémique"] = {
437009,
},
["Récolte d’âmes"] = {
437032,
},
["Coût des sceaux réduit"] = {
437059,
},
["Portail d’invocation"] = {
437169,
},
["Inspiration chargée"] = {
437327,
},
["Résistance radicale aux radiations"] = {
437340,
},
["Choc gneurologique"] = {
437349,
},
["Méditation gneuromantique"] = {
437357,
},
["Choc d’hyperconduction"] = {
437362,
},
["Rouages tranchants"] = {
437367,
},
["Pile ou face"] = {
437368,
},
["Concentration intense"] = {
437377,
},
["Redirection"] = {
438040,
},
["Recommandation sanglante"] = {
438105,
},
["Bijou JcJ"] = {
438273,
474386,
},
["Épines"] = {
1213813,
1213816,
1312955,
},
["Cachet d’Ariden"] = {
438295,
},
["Révélation de Cavalier noir"] = {
438305,
},
["Bombe incendiaire"] = {
1237147,
},
["Épaulières cramoisies en soie"] = {
439093,
},
["Bottes de l’enchanteur"] = {
439097,
},
["Capuche d’enchanteur"] = {
439102,
},
["Épée large en acier lunaire"] = {
439128,
},
["Épaulières en écailles dorées"] = {
439130,
},
["Cachet d’innovation"] = {
439155,
439156,
},
["Poison sébacé"] = {
439462,
439500,
},
["Poison ankylosant"] = {
439464,
439505,
},
["Poison atrophiant"] = {
439465,
439503,
},
["Gravure de cape (Balayage amélioré)"] = {
439765,
},
["Gravure de cape (Arbre de vie)"] = {
439767,
},
["Gravure de cape (Météores)"] = {
439770,
},
["Élixir des arcanes inférieur"] = {
439959,
439960,
1250791,
1250971,
},
["Cryo-détonation"] = {
440212,
},
["Imprégnation de lame"] = {
1302286,
1302293,
1302294,
},
["Gravure de cape (Viande fraîche)"] = {
440492,
},
["Gravure de cape (Mort soudaine)"] = {
440494,
},
["Gravure de cape (Ingéniosité)"] = {
440557,
},
["Gravure de cape (Salve améliorée)"] = {
440560,
},
["Gravure de cape (Attaque éclair)"] = {
440563,
},
["Gravure de cape (Esprit farouche)"] = {
440630,
},
["Puissance d’attaque - Farouche (+36)"] = {
440632,
},
["Gravure de cape (Tempête, terre et feu)"] = {
440634,
},
["Gravure de cape (Bouclier de piété)"] = {
440788,
},
["Gravure de cape (Choc et effroi)"] = {
440790,
},
["Gravure de cape (Vengeance vertueuse)"] = {
440792,
},
["Lancer la décoction"] = {
440827,
},
["Combiner les offrandes"] = {
440829,
},
["Imprégner l’emblème"] = {
440830,
},
["Sceau des morts"] = {
440841,
},
["Gravure de cape (Orbe gelé)"] = {
440858,
},
["Gravure de bottes (Décimation)"] = {
440922,
},
["Gravure de cape (Marque du chaos)"] = {
440924,
},
["Gravure de cape (Armure infernale)"] = {
440926,
},
["DNT SF Proc"] = {
441540,
},
["Lasso infernal"] = {
443265,
447590,
},
["Graine du renouveau"] = {
443278,
},
["Furie du maître-lame"] = {
443358,
},
["Capuche de filou"] = {
443632,
},
["Bouclier des éléments"] = {
444509,
},
["Embauche : bois de la Pénombre, mission I"] = {
444519,
},
["Embauche : bois de la Pénombre, mission II"] = {
444524,
},
["Embauche : bois de la Pénombre, mission III"] = {
444527,
},
["Embauche : bois de la Pénombre, mission IV"] = {
444528,
},
["Embauche : bois de la Pénombre, mission V"] = {
444530,
},
["Embauche : bois de la Pénombre, mission VI"] = {
444531,
},
["Embauche : bois de la Pénombre, mission VII"] = {
444532,
},
["Embauche : bois de la Pénombre, mission VIII"] = {
444533,
},
["Embauche : bois de la Pénombre, mission IX"] = {
444534,
},
["Embauche : bois de la Pénombre, mission X"] = {
444535,
},
["Embauche : bois de la Pénombre, mission XI"] = {
444537,
},
["Embauche : bois de la Pénombre, mission XII"] = {
444539,
},
["Embauche : bois de la Pénombre, mission XIII"] = {
444540,
},
["Embauche : bois de la Pénombre, mission XIV"] = {
444541,
},
["Embauche : bois de la Pénombre, mission XV"] = {
444542,
},
["Embauche : bois de la Pénombre, mission XVI"] = {
444543,
},
["Embauche : bois de la Pénombre, mission XVII"] = {
444544,
},
["Embauche : bois de la Pénombre, mission XVIII"] = {
444545,
},
["Embauche : Ashenvale, mission I"] = {
444550,
},
["Embauche : Ashenvale, mission II"] = {
444551,
},
["Embauche : Ashenvale, mission III"] = {
444552,
},
["Embauche : Ashenvale, mission IV"] = {
444553,
},
["Embauche : Ashenvale, mission V"] = {
444554,
},
["Embauche : Ashenvale, mission VI"] = {
444555,
},
["Embauche : Ashenvale, mission VII"] = {
444556,
},
["Embauche : Ashenvale, mission VIII"] = {
444557,
},
["Embauche : Ashenvale, mission IX"] = {
444558,
},
["Embauche : Ashenvale, mission X"] = {
444559,
},
["Embauche : Ashenvale, mission XI"] = {
444561,
},
["Embauche : Ashenvale, mission XII"] = {
444563,
},
["Embauche : Ashenvale, mission XIII"] = {
444565,
},
["Embauche : Ashenvale, mission XIV"] = {
444566,
},
["Embauche : Ashenvale, mission XV"] = {
444567,
},
["Embauche : Ashenvale, mission XVI"] = {
444568,
},
["Embauche : Ashenvale, mission XVII"] = {
444569,
},
["Embauche : Ashenvale, mission XVIII"] = {
444570,
},
["Embauche : Hinterlands, mission I"] = {
444571,
},
["Embauche : Hinterlands, mission II"] = {
444573,
},
["Embauche : Hinterlands, mission III"] = {
444574,
},
["Embauche : Hinterlands, mission IV"] = {
444575,
},
["Embauche : Hinterlands, mission V"] = {
444576,
},
["Embauche : Hinterlands, mission VI"] = {
444577,
},
["Embauche : Hinterlands, mission VII"] = {
444578,
},
["Embauche : Hinterlands, mission VIII"] = {
444579,
},
["Embauche : Hinterlands, mission IX"] = {
444580,
},
["Embauche : Hinterlands, mission X"] = {
444581,
},
["Embauche : Hinterlands, mission XI"] = {
444582,
},
["Embauche : Hinterlands, mission XII"] = {
444583,
},
["Embauche : Hinterlands, mission XIII"] = {
444584,
},
["Embauche : Hinterlands, mission XIV"] = {
444585,
},
["Embauche : Hinterlands, mission XV"] = {
444586,
},
["Embauche : Hinterlands, mission XVI"] = {
444587,
},
["Embauche : Hinterlands, mission XVII"] = {
444588,
},
["Embauche : Hinterlands, mission XVIII"] = {
444589,
},
["Embauche : Feralas, mission I"] = {
444590,
},
["Embauche : Feralas, mission II"] = {
444591,
},
["Embauche : Feralas, mission III"] = {
444592,
},
["Embauche : Feralas, mission IV"] = {
444593,
},
["Embauche : Feralas, mission V"] = {
444594,
},
["Embauche : Feralas, mission VI"] = {
444595,
},
["Embauche : Feralas, mission VII"] = {
444596,
},
["Embauche : Feralas, mission VIII"] = {
444597,
},
["Embauche : Feralas, mission IX"] = {
444598,
},
["Embauche : Feralas, mission X"] = {
444599,
},
["Embauche : Feralas, mission XI"] = {
444600,
},
["Embauche : Feralas, mission XII"] = {
444601,
},
["Embauche : Feralas, mission XIII"] = {
444602,
},
["Embauche : Feralas, mission XIV"] = {
444603,
},
["Embauche : Feralas, mission XV"] = {
444604,
},
["Embauche : Feralas, mission XVI"] = {
444605,
},
["Embauche : Feralas, mission XVII"] = {
444606,
},
["Embauche : Feralas, mission XVIII"] = {
444607,
},
["Parasomnie"] = {
446707,
},
["Vision du sapta trouble"] = {
445181,
446580,
446581,
446582,
},
["Diablotin explorateur"] = {
445459,
},
["Combiner un fragment d’air"] = {
445748,
},
["Fermeture de portail gangrené"] = {
448381,
},
["Marteau de la géode"] = {
446089,
},
["Protection gneurostatique"] = {
446092,
},
["Idole du traînard enragé"] = {
446095,
},
["Cristal de résonance de cauchemar"] = {
446097,
},
["Bâtonnet à maléfice hétérodoxe"] = {
446098,
},
["Inanimation"] = {
446100,
},
["Cérémonie du sang atal’ai"] = {
446101,
},
["Rocher enchanté d’Atal’alarion"] = {
446104,
},
["Invocation d’un serpent du vent squelettique"] = {
446105,
},
["Tir de hache-fusil"] = {
446106,
},
["Barboteuse de Murloc serre-aileron verte"] = {
446137,
},
["Déchirure améliorée"] = {
446212,
},
["Bouclier sacré amélioré"] = {
446213,
},
["Totem de l’ascendance tourmentée"] = {
446220,
},
["Puissance cauchemardesque"] = {
446228,
},
["Cachet des rêves vivants"] = {
446240,
},
["Mojo de magie interdite atal’ai"] = {
446256,
},
["Force implacable"] = {
446289,
},
["Puissance débridée"] = {
446297,
},
["Voile d’émeraude"] = {
446322,
},
["Mojo de guerre atal’ai"] = {
446336,
},
["Rebâtir Iodax"] = {
446363,
},
["Harmonisé avec le Vide"] = {
446382,
},
["Suite de Dunes"] = {
446384,
},
["Suite de Cauchemars"] = {
446385,
},
["Suite de Pestes"] = {
446386,
},
["Suite de Natures"] = {
446387,
},
["Surcroissance"] = {
446395,
},
["Mojo de vie atal’ai"] = {
446396,
},
["Générateur d’arc-en-ciel"] = {
446397,
},
["Percevoir"] = {
446398,
},
["Signet de puissance atal’ai"] = {
446451,
},
["Canalisation des cristaux telluriques"] = {
446454,
},
["Signet de mojo atal’ai"] = {
446459,
},
["Signet de sérénité atal’ai"] = {
446472,
},
["Charge explosive pour les nuls"] = {
446504,
},
["Faire une offrande"] = {
446509,
},
["Échos de la folie"] = {
446518,
},
["Échos de la démence"] = {
446545,
},
["Échos des dérangés"] = {
446570,
},
["Échos de l’effroi"] = {
446579,
},
["Échos de la peur"] = {
446592,
},
["Échos des damnés"] = {
446620,
},
["Chiffon de nettoyage d’armes"] = {
446637,
},
["Partage de rêve"] = {
446665,
},
["Siphon cauchemardesque"] = {
446675,
},
["Angoisse du Rêve"] = {
446689,
},
["Rugissement d’Agamaggan"] = {
446704,
},
["Rugissement du Rêve"] = {
446705,
},
["Puissance d’attaque – Farouche (+73)"] = {
446708,
},
["Rugissement du Gardien"] = {
446709,
},
["Rugissement du bosquet"] = {
446710,
},
["Durian de la jungle"] = {
446715,
},
["Voleur d’œufs"] = {
446716,
},
["Arc de combattant de la fosse Gurubashi"] = {
446723,
},
["Bloodthirst Bow Health Drain Trigger"] = {
446724,
},
["Vitesse troll"] = {
446729,
},
["Totem de la précision ardente"] = {
446730,
},
["Lance barbelée de chasseur de têtes"] = {
446731,
},
["Combiner un fragment de feu"] = {
446802,
},
["Combiner un fragment de terre"] = {
446803,
},
["Combiner un fragment d’eau"] = {
446804,
},
["Maléfice englouti"] = {
446806,
},
["Invocation d’Agamaggan"] = {
446891,
},
["Invocation de marcheur du Vide enragé"] = {
447054,
},
["Puissance d’attaque – Farouche (+67)"] = {
447274,
},
["Idole de l’essaim"] = {
447296,
},
["Préparer la teinture"] = {
447472,
},
["Teinture de satyrienne"] = {
447475,
1217130,
},
["Combiner l’aura d’immolation"] = {
447537,
},
["Combiner le bâton de nature malade"] = {
447556,
},
["Piqûre du serpent"] = {
447894,
},
["Rêves troublés"] = {
448084,
},
["Sagesse d’Hyjal"] = {
448149,
},
["Buisson des affaires"] = {
448614,
},
["Caisse de fournitures vide"] = {
448618,
},
["Parchemin de guérison spatiale"] = {
448624,
},
["Harmonisation de ligne tellurique"] = {
448627,
},
["Interception de fournitures"] = {
448629,
},
["Zila Gular"] = {
448686,
},
["Puissance d’attaque – Farouche (+114)"] = {
449668,
},
["Bienveillance"] = {
1292142,
},
["Attaque supplémentaire"] = {
1214927,
1223010,
},
["Libram de la sainte rapidité"] = {
449980,
1249152,
},
["Mortier gobelin"] = {
451714,
},
["Gla’sir"] = {
452428,
453017,
},
["Rae’lar"] = {
452432,
},
["Invocation de Gla’sir"] = {
452433,
},
["Invocation de Rae’lar"] = {
452434,
},
["Terrestris"] = {
452466,
469183,
},
["Défense des Vols draconiques"] = {
452474,
},
["Puissance d’attaque – Farouche (+260)"] = {
453053,
},
["Forme astrale"] = {
469271,
},
["Gravure d’anneau (Spécialisation Épée)"] = {
453635,
},
["Gravure d’anneau (Spécialisation Hache)"] = {
453688,
},
["Gravure d’anneau (Spécialisation Masse)"] = {
453689,
},
["Gravure d’anneau (Spécialisation Dague)"] = {
453690,
},
["Gravure d’anneau (Spécialisation Armes de pugilat)"] = {
453691,
},
["Gravure d’anneau (Spécialisation Armes à distance)"] = {
453692,
},
["Gravure d’anneau (Spécialisation Armes d’hast)"] = {
453694,
},
["Gravure d’anneau (Spécialisation Arcanes)"] = {
453695,
},
["Gravure d’anneau (Spécialisation Feu)"] = {
453696,
},
["Gravure d’anneau (Spécialisation Givre)"] = {
453697,
},
["Gravure d’anneau (Spécialisation Nature)"] = {
453698,
},
["Gravure d’anneau (Spécialisation Ombre)"] = {
453700,
},
["Gravure d’anneau (Spécialisation Sacré)"] = {
453702,
},
["Gravure d’anneau (Spécialisation Combat farouche)"] = {
453703,
},
["Portail de redirection"] = {
454017,
454466,
},
["Surcharger"] = {
454469,
},
["Noyau d’obsidienne en fusion"] = {
455586,
},
["Polissage"] = {
455876,
},
["Icône voltaïque"] = {
456223,
},
["Combiner des notes de sort déchirées"] = {
456937,
},
["Enduit d’ichor"] = {
457012,
},
["Morceau de chair rance"] = {
457021,
},
["Poison occulte I"] = {
458821,
458822,
},
["Invocation d’un écuyer"] = {
459170,
459207,
459232,
473384,
},
["Sonar du désert"] = {
459217,
459221,
},
["Capturer un écho"] = {
459261,
},
["Gravure d’anneau (Spécialisation Défense)"] = {
459313,
},
["Réduction de coût des changements de forme"] = {
459594,
},
["Interruption réduite au lancement de Colère"] = {
459595,
},
["Augmentation de la durée d’Écorce"] = {
459596,
},
["Augmentation des dégâts d’Attaque du raptor"] = {
459598,
},
["Augmentation de l’absorption de Bouclier de mana"] = {
459599,
},
["Interruption réduite au lancement de Déflagration des arcanes"] = {
459600,
},
["Augmentation de dégâts de Jugement"] = {
459601,
},
["Augmentation des chances de coup critique de Horion sacré"] = {
459602,
1306429,
},
["Réduction de la durée de l’effet Âme affaiblie"] = {
459603,
},
["Interruption réduite au lancement d’Attaque mentale"] = {
459604,
},
["Vitesse de loup fantôme"] = {
459606,
},
["Brise-genou (rage réduite)"] = {
459608,
},
["Accélérateur de flottaison guidée"] = {
459613,
},
["Détermination"] = {
1234903,
},
["Rumsey chaud à la crème"] = {
460332,
},
["Immoler"] = {
460335,
},
["Purification par le feu"] = {
460338,
460340,
},
["Puissance d’attaque – Farouche (+358)"] = {
460339,
},
["Puissance d’attaque – Farouche (+124)"] = {
460343,
},
["Détruire la protection de Kel’Thuzad"] = {
460363,
},
["Invocation de l’esprit nain"] = {
460375,
},
["Œil de Sulfuras"] = {
460462,
},
["Explosion d’énergie"] = {
468458,
},
["Toucher guérisseur faible"] = {
460928,
},
["Mantelet de l’Aube de flammes bénies"] = {
460963,
},
["[DNT] Calyx - Complete Quest"] = {
462516,
},
["Domaine du duc"] = {
461084,
},
["Répondre à l’appel"] = {
461124,
},
["Couronnement hydraxien"] = {
461129,
},
["Serment de la mer"] = {
461137,
},
["Main d’injustice"] = {
461164,
},
["Sang souillé par les démons"] = {
461224,
},
["Cœur du tréant"] = {
461226,
},
["Gardien de nature"] = {
461227,
},
["Éteindre le feu"] = {
461231,
},
["Fureur de traquelune"] = {
461235,
},
["Crâne d’ombreflamme"] = {
461237,
},
["Gardien altruiste"] = {
461240,
461241,
},
["Fureur d’ombreflamme"] = {
461253,
},
["Anneau diplomatique"] = {
461269,
},
["Gardien d’illusion crocs-d’ombre"] = {
461289,
},
["Libram du consacré"] = {
463146,
},
["Libram du dévoué"] = {
461292,
},
["Totem du tonnerre"] = {
461295,
1249154,
},
["Totem du feu enragé"] = {
461298,
},
["Totem de vitalité terrestre"] = {
461299,
},
["Totem des plaines"] = {
461301,
},
["Idole d’exsanguination"] = {
461304,
},
["Idole d’exsanguination (ours)"] = {
461306,
},
["Idole du bosquet"] = {
461308,
},
["Serment de protection"] = {
461314,
},
["Épingle à cheveux de Prestor"] = {
461317,
},
["Cadeau de Gob"] = {
461318,
},
["Vaillance d’Azeroth"] = {
461475,
},
["[DNT] Power Overwhelming"] = {
461520,
},
["Puissance d’attaque – Farouche (+172)"] = {
461580,
},
["Destrier divin"] = {
461607,
},
["Puissance d’attaque – Farouche (+109)"] = {
461629,
},
["[DNT] Idol of the Huntress"] = {
461640,
},
["[DNT] Idol of the Huntress Setup"] = {
461644,
},
["Épaulières en écailles de dragon bleu affûtées"] = {
461645,
},
["Marteau-tempête ouvragé de vol dynamique"] = {
461647,
},
["Jambières en écailles de dragon vert vivantes"] = {
461649,
},
["Gantelets en plaques de feu de la technique cachée"] = {
461651,
},
["Cape chromatique brillante"] = {
461653,
},
["Cuirasse en écailles de dragon noir durcies"] = {
461655,
},
["Jambières en écailles de dragon noir durcies"] = {
461657,
},
["Épaulières en écailles de dragon noir durcies"] = {
461659,
},
["Cuirasse volcanique ouvragée"] = {
461661,
},
["Épaulières volcaniques ouvragées"] = {
461663,
},
["Jambières volcaniques ouvragées"] = {
461665,
},
["Harnois en sombrefer trempé"] = {
461667,
},
["Championne en arcanite raffinée"] = {
461669,
},
["Gantelets de forteresse majeure"] = {
461671,
},
["Cuirasse en écailles de dragon bleu affûtées"] = {
461673,
},
["Faucheuse en arcanite raffinée"] = {
461675,
},
["Gantelets en écailles de dragon vert vivantes"] = {
461677,
},
["Puissance éphémère"] = {
461680,
},
["Combat farouche amélioré"] = {
461681,
},
["Éventreur sanguinolent"] = {
461682,
},
["Puissance d’attaque – Farouche (+189)"] = {
461685,
},
["Invocation de Frappe-ténèbres"] = {
461688,
464946,
},
["Invocation de Frappe-tonnerre"] = {
461689,
464945,
},
["Cape changeante ouvragée"] = {
461690,
},
["Tenue d’ogre gordok synthétique"] = {
461692,
},
["Éclair de feu"] = {
461695,
1292152,
1293980,
1300753,
1322295,
},
["Faucheuse spinale"] = {
461700,
},
["Grâce de Geddon"] = {
461701,
},
["Protège-bras de vol rapide"] = {
461706,
},
["Robe en étoffe lunaire incandescente"] = {
461708,
},
["Fusil de précision du noyau enflammé"] = {
461710,
},
["Marteau des titans raffiné"] = {
461712,
},
["Violation"] = {
461714,
},
["Crève-cœur mortel"] = {
461716,
},
["Cuirasse en écailles de dragon vert vivantes"] = {
461720,
},
["Gantelets diablocœur"] = {
461722,
},
["Jambières diablocœur"] = {
461724,
},
["Sac en étoffe runique renforcé de cuir"] = {
461727,
},
["Garde de givre durcie"] = {
461730,
},
["Marteau d’armes subtilement enchanté"] = {
461733,
},
["Maille invincible"] = {
461735,
},
["Gantelets de la tempête"] = {
461737,
},
["Cimier de guerre du grand chef"] = {
461739,
},
["Lame feuille-de-saule de l’archimagus"] = {
461743,
},
["Gilet en étoffe lunaire incandescent"] = {
461747,
},
["Diadème en étoffe lunaire incandescent"] = {
461750,
},
["Jambières en étoffe lunaire incandescentes"] = {
461752,
},
["Ceinturon de clairvoyance des arcanes"] = {
461754,
},
["Cachet d’émission"] = {
461833,
},
["Prononcer l’Anathème"] = {
461962,
1327991,
},
["Typhon"] = {
461985,
},
["Instinct primal"] = {
462214,
},
["Ceinture brodée de l’archimage"] = {
462282,
},
["Invocation d’un canon cramoisi"] = {
462358,
},
["Création de Rhok’delar"] = {
462623,
},
["Batte suintante"] = {
462628,
},
["Plonge la lame dans le cœur d’Onyxia"] = {
462675,
},
["Pas de temps"] = {
463001,
1221794,
},
["Mécanotrotteur vert fluo"] = {
463005,
},
["Équilibre de la Lumière et de l’Ombre"] = {
463008,
},
["Blocage de la mère des couvées"] = {
463564,
},
["Cachet des eaux courantes"] = {
463864,
463866,
},
["Revêtement de bouclier conducteur"] = {
463868,
463869,
},
["Enchantement de bouclier (Loi de la nature)"] = {
463871,
},
["Ajoute des dégâts du sacré – Arme 04"] = {
465412,
},
["Zèle de croisé"] = {
465414,
},
["Changer de posture"] = {
465417,
465418,
},
["Créer un campement"] = {
465447,
},
["Clean Up Quel'Serrar SoD to Era [DNT]"] = {
465699,
},
["Clean Up Masterwork Volcanic Leggings in Era [DNT]"] = {
465719,
},
["Clairvoyance prophétique"] = {
465787,
},
["Téléportation : Autretemps"] = {
465789,
},
["Harmonisation du bâton infernal"] = {
466116,
},
["Harmonisation du bâton du givre"] = {
466117,
},
["Harmonisation du bâton de l’ordre"] = {
466118,
},
["Masque de ninja"] = {
466513,
466565,
466653,
466745,
466747,
467348,
},
["Vivacité d’esprit"] = {
467141,
},
["Frappe-coeur"] = {
467145,
},
["Souffle de dragon"] = {
467271,
},
["Griffe du chromatique"] = {
467407,
},
["The Black Book Dummy"] = {
467466,
},
["Cachet de changeforme"] = {
467467,
},
["Lifegiving Gem Dummy"] = {
467508,
},
["Venomous Totem Dummy"] = {
467512,
},
["Égide de préservation"] = {
467525,
},
["Aegis of Preservation Dummy"] = {
467528,
},
["Rugissement de l’animiste"] = {
468323,
},
["Parasites cérébraux de Mar’li"] = {
467720,
},
["Mar'li's Eye Dummy"] = {
467751,
},
["Ancient Cornerstone Grimoire Dummy"] = {
467753,
},
["Esprit serpentin"] = {
467754,
},
["Combiner le bâton de l’ordre"] = {
467790,
},
["Écraseur de Jeklik"] = {
467813,
},
["Piqûre collatérale"] = {
469672,
469673,
},
["Exterminateur de poissons"] = {
467836,
467837,
},
["Imprégner l’essence de feu"] = {
468125,
},
["Débuter l’essence de feu"] = {
468133,
},
["Ajoute des dégâts de feu – Arme 02"] = {
468168,
468170,
},
["Fermer la faille gangrenée croissante"] = {
468211,
},
["Nettoyer la rune"] = {
468252,
},
["Dégâts du familier augmentés +3 %"] = {
468268,
},
["Dégâts du familier augmentés +2 %"] = {
468270,
},
["Dégâts du familier augmentés +1 %"] = {
468272,
},
["Réduction du temps de recharge d’Orbe gelé"] = {
468273,
},
["Mot de pouvoir : Bouclier amélioré"] = {
468278,
},
["S03 – Item – Cutthroat Bonus Chance"] = {
468288,
},
["Réduction du temps de recharge de Totem de leurre"] = {
468289,
},
["Temps de recharge d’Enchaînement réduit"] = {
468303,
},
["Coût de Heurt de bouclier réduit"] = {
468309,
},
["Courroux bestial amélioré"] = {
468310,
},
["Caresse de l’animiste"] = {
468314,
},
["Équilibre de l’animiste"] = {
468318,
},
["Fureur de l’animiste"] = {
468321,
},
["Appel de l’épervier"] = {
468325,
},
["Sceau du syncrétiste"] = {
468328,
},
["Cachet du syncrétiste"] = {
468330,
},
["Écu du syncrétiste"] = {
468332,
},
["Emblème du syncrétiste"] = {
468339,
},
["Malédiction prophétique"] = {
468344,
},
["Caresse de la mort"] = {
468347,
},
["Avancée de la mort"] = {
468349,
},
["Caresse du vaudouisan"] = {
468351,
},
["Linceul du vaudouisan"] = {
468354,
},
["Charme du vaudouisan"] = {
468359,
},
["Vigilance du vaudouisan"] = {
468362,
},
["Malédiction vaudou"] = {
468368,
},
["Présence de la vaillance"] = {
468376,
},
["Fureur de l’épervier"] = {
468383,
},
["Alignement avec la nature"] = {
468387,
},
["Renataki's Charm of Trickery Dummy"] = {
468459,
},
["Garde de Gri’lek"] = {
468462,
},
["Toute-puissance du givre"] = {
468512,
},
["[DNT] Priest Epic Book - Cosmetic"] = {
468528,
469823,
},
["Punctured Voodoo Doll WLK  DND"] = {
468557,
},
["Imprégner l’essence de givre"] = {
468638,
},
["Ouvrir les fournitures suspectes"] = {
468698,
},
["Puissance d’attaque – Farouche (+338)"] = {
468700,
},
["Gravure d’anneau (Spécialisation en soins)"] = {
468761,
},
["Gravure d’anneau (Spécialisation en méditation)"] = {
468763,
},
["Invocation d’eau"] = {
468766,
},
["Courroux de Wray"] = {
468768,
},
["Réflectonature"] = {
468769,
},
["Cellule de foudre"] = {
468780,
},
["Combiner la faux du Chaos épuisée"] = {
468836,
468837,
468838,
468839,
},
["Combiner la faux du Chaos"] = {
468840,
},
["Libram d’admiration"] = {
468913,
},
["Puissance d’attaque – Farouche (+298)"] = {
468993,
},
["Fermeture d’un nouveau portail gangrené"] = {
469020,
},
["Sculpture de l’ombre"] = {
469085,
},
["Suzerain, Defender of the Dragonflights"] = {
469086,
},
["Combiner les fragments de cachet"] = {
469128,
},
["Faucon pèlerin"] = {
469140,
},
["Aspect de l’épervier"] = {
469145,
},
["Bloody Test Visual [DNT]"] = {
469147,
},
["Crécerelle"] = {
469148,
},
["Tome de Cassandre"] = {
469191,
},
["Refroidir les flammes"] = {
469199,
},
["Ignition de flammes"] = {
469201,
},
["Faux du Chaos"] = {
469211,
},
["Moisson démoniaque"] = {
469221,
},
["Butin de parchemin : SEENECS ED VIREG"] = {
469231,
},
["Bâton de l’ordre"] = {
469236,
},
["Bâton infernal"] = {
469237,
},
["Bâton du givre"] = {
469238,
},
["Transgobification"] = {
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
["Pépé"] = {
469699,
},
["Appeler Aeonas"] = {
469891,
},
["QAEnchant Shield Law of Nature"] = {
469753,
},
["Blackwing Lair Ahoy!"] = {
469777,
},
["Forme de félin de feu"] = {
470037,
},
["Libram d’abondance"] = {
470078,
},
["Idole de focalisation céleste"] = {
470079,
},
["Idole de focalisation féline"] = {
470080,
},
["Totem des tempêtes enragées"] = {
470081,
},
["Totem des éléments"] = {
470105,
},
["Totem du flux astral"] = {
470235,
},
["Totem des courants conducteurs"] = {
470240,
},
["Libram de colère"] = {
470246,
},
["Libram de vengeance"] = {
470263,
},
["Soins de Nourrir augmentés"] = {
470266,
},
["Idole de cruauté"] = {
470269,
},
["Secourisme"] = {
470345,
1290863,
1290865,
1290867,
},
["Bisque de Pince-noire"] = {
470359,
},
["Rouget fumé"] = {
470370,
},
["Exploiter une faiblesse"] = {
470497,
},
["Encaustique troll magnifique"] = {
471400,
471401,
},
["Âme du démon"] = {
471698,
},
["Cor de l’Aube"] = {
1218121,
},
["Berceuse de fleur-de-chant"] = {
1218071,
},
["Bénédiction de Neptulon"] = {
1218072,
},
["Puissance de Rochenoire"] = {
1218074,
},
["Sombre prédiction de dégâts"] = {
1218073,
},
["Chaudron d’eau de feu"] = {
473466,
},
["Rêves de Zandalar"] = {
1218075,
},
["Disjonction élémentaire"] = {
473482,
},
["Piège de sable explosif"] = {
473493,
},
["Rayon givromatique"] = {
473525,
},
["Lasso"] = {
473561,
},
["Invocation d’un ancien"] = {
473702,
},
["Invocation d’un char d’assaut qiraji vert clair"] = {
473847,
},
["Invocation d’un char d’assaut qiraji bleu foncé"] = {
473856,
},
["Invocation d’un char d’assaut qiraji bleu clair"] = {
473862,
},
["Invocation d’un char d’assaut qiraji orange"] = {
473872,
},
["Invocation d’un char d’assaut qiraji du crépuscule"] = {
473881,
},
["Invocation d’un char d’assaut silithide apprivoisé"] = {
473900,
},
["Amulette de vile sauvegarde"] = {
474116,
},
["Immersion"] = {
474127,
},
["Pensées foisonnantes"] = {
474142,
},
["Prophètes qiraji"] = {
474196,
},
["Enlever le bâton des prophètes qiraji"] = {
474232,
},
["Bénédiction de Ji’zhi"] = {
474236,
},
["Élixir Noggenfogger inépuisable"] = {
1213144,
},
["Encensoir du faux prophète"] = {
1213145,
},
["Collier de pureté"] = {
1213232,
},
["Recomposition"] = {
1213234,
},
["Résolution du garde de guerre"] = {
1213238,
},
["Voile terrestre"] = {
1213335,
},
["Frappe usée par le temps"] = {
1213390,
},
["Tir usé par le temps"] = {
1213395,
},
["Sort usé par le temps"] = {
1213398,
},
["Soins usés par le temps"] = {
1213405,
},
["Expertise usée par le temps"] = {
1213407,
},
["Cervelière de Tranchépic"] = {
1213481,
},
["Plaques d’épaules de Tranchépic"] = {
1213484,
},
["Harnois de bataille d’épaules de Tranchépic"] = {
1213490,
},
["Saccageur en obsidienne"] = {
1213492,
},
["Championne en obsidienne"] = {
1213498,
},
["Destructeur d’obsidienne"] = {
1213500,
},
["Marteau-tempête d’obsidienne"] = {
1213502,
},
["Lame feuille-de-saule d’obsidienne"] = {
1213504,
},
["Défenseur d’obsidienne"] = {
1213506,
},
["Renfort d’armure en chitine luminescente"] = {
1213513,
},
["Renfort d’armure en chitine affûtée"] = {
1213519,
},
["Capuche de Roncerasoir"] = {
1213521,
},
["Protège-épaules de Roncerasoir"] = {
1213523,
},
["Armure en cuir de Roncerasoir"] = {
1213525,
},
["Capuche vampirique"] = {
1213527,
},
["Châle vampirique"] = {
1213530,
},
["Robe vampirique"] = {
1213532,
},
["Écharpe en soie qiraji"] = {
1213534,
},
["Pèlerine en soie qiraji"] = {
1213536,
},
["Cape en soie qiraji"] = {
1213538,
},
["Drapé en soie qiraji"] = {
1213540,
},
["Flacon de chagrin inflexible"] = {
1213544,
1213886,
},
["Flacon de savoir antique"] = {
1213546,
1213892,
},
["Flacon des Dieux très anciens"] = {
1213548,
1213901,
},
["Flacon de folie"] = {
1213552,
1213897,
},
["Élixir du ratel"] = {
1213559,
1213904,
},
["Élixir du seigneur-mage"] = {
1213563,
1213914,
},
["Élixir du cuirassé"] = {
1213565,
1213917,
},
["Élixir d’empressement"] = {
1213571,
1213922,
},
["Mégabombe des arcanes"] = {
1213573,
1213924,
},
["Le Fumigateur"] = {
1213576,
1213935,
},
["Bombe en obsidienne"] = {
1213578,
1213946,
},
["Générateur 80NN-V18"] = {
1213586,
1213955,
},
["Disque de force réactif syntonisé"] = {
1213588,
1213963,
},
["Pierre de vitesse"] = {
1213593,
},
["Larme de la Rêveuse"] = {
1213595,
},
["Magnétite de vengeance"] = {
1213598,
},
["Chronomètre enchanté"] = {
1213600,
},
["Broche incrustée de rubis"] = {
1213603,
},
["Parchemin : Courroux de l’essaim"] = {
1213607,
1214001,
},
["Répulsif enchanté"] = {
1213610,
1214004,
},
["Enchantement de plastron (Caractéristiques vivantes)"] = {
1213616,
},
["Enchantement de gants (Puissance sacrée)"] = {
1213622,
},
["Enchantement de gants (Pouvoir des arcanes)"] = {
1213626,
},
["Tome de prière enchanté"] = {
1213628,
1214058,
},
["Totem enchanté"] = {
1213633,
1214059,
},
["Champignon enchanté"] = {
1213635,
1214063,
},
["Barre de thorium imprégnée d’obsidienne"] = {
1213638,
},
["Silex à aiguiser d’obsidienne"] = {
1213643,
},
["Poudre explosive d’obsidienne"] = {
1213646,
},
["Épaulières sylvestres"] = {
1213740,
},
["Dégâts des sorts +10"] = {
1213829,
},
["Bouclier de dégâts +20"] = {
1213833,
},
["Tranchant d’obsidienne"] = {
1214125,
1214143,
},
["Innovation débridée"] = {
1213967,
},
["Crève-cœur en obsidienne"] = {
1214137,
},
["Fusil en obsidienne"] = {
1214145,
},
["Décomposition usée par le temps"] = {
1214155,
},
["Libram de purification"] = {
1214158,
},
["Poison occulte II"] = {
1214169,
1214171,
},
["Rouleau de soie qiraji"] = {
1214173,
},
["Fragment de l’étoile tombée"] = {
1214214,
},
["Clairvoyance d’obsidienne"] = {
1214233,
},
["Épines chitineuses"] = {
1214263,
},
["Forme de naga"] = {
1214281,
},
["Tigre spectral rapide"] = {
1214283,
},
["Forme de drakônide"] = {
1214284,
},
["Morsure féroce/Lambeau améliorés"] = {
1214285,
},
["Mutilation/Balayage améliorés"] = {
1214286,
},
["Idole de santé"] = {
1214289,
},
["Totem de vie"] = {
1214292,
},
["Colère/Éclat lunaire améliorés"] = {
1214295,
},
["Frappe du croisé/Exorcisme améliorés"] = {
1214296,
},
["Horion sacré amélioré"] = {
1214297,
},
["Libram de sainteté"] = {
1216010,
},
["Marteau du vertueux/Bouclier de piété améliorés"] = {
1214299,
},
["Frappe-tempête/Arme Furie-des-vents améliorées"] = {
1214300,
},
["Horion de flammes/Éclair de lave améliorés"] = {
1214301,
},
["Explosion de lave/Éclair améliorés"] = {
1214302,
},
["Kilt de rêvécaille"] = {
1214303,
},
["Brassards de rêvécaille"] = {
1214306,
},
["Mitaines de rêvécaille"] = {
1214307,
},
["Visière de rêvécaille"] = {
1214309,
},
["Void-Touched Dummy [DNT]"] = {
1214883,
},
["Touché par le Vide"] = {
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
["Explosion d’acide"] = {
1215377,
},
["Tigre couvert de sang"] = {
1215378,
},
["Raptor couvert de sang"] = {
1215380,
},
["Pyromancie usée par le temps"] = {
1215404,
},
["Combiner les gantelets couverts de bave"] = {
1215615,
},
["Capturer l’essence"] = {
1215969,
},
["Libram de piété"] = {
1216005,
},
["Libram de l’exorciste"] = {
1216007,
},
["Totem de tonnerre pyroclastique"] = {
1216014,
},
["Totem de frappes tonitruantes"] = {
1216016,
},
["Totem de magma libéré"] = {
1216018,
},
["Idole de courroux sidéral"] = {
1216020,
},
["Idole de férocité féline"] = {
1216022,
},
["Idole de la puissance ursine"] = {
1216024,
},
["[DNT] Dummy Equip Aura"] = {
1216494,
},
["Moral indéfectible"] = {
1216997,
},
["Philtre des sables"] = {
1217084,
1218485,
},
["Invocation d’un char d’assaut qiraji jaune sans défaut"] = {
1217141,
},
["Invocation d’un char d’assaut qiraji vert sans défaut"] = {
1217145,
},
["Invocation d’un char d’assaut qiraji bleu sans défaut"] = {
1217149,
},
["Invocation d’un char d’assaut qiraji rouge sans défaut"] = {
1217153,
},
["Test de Torche"] = {
1217157,
},
["Bannière de guerre des Grumegueules"] = {
1217160,
},
["Enchantement de brassards (Puissance des sorts)"] = {
1217189,
},
["Enchantement de brassards (Agilité)"] = {
1217203,
1248497,
},
["Lunette en obsidienne"] = {
1217206,
1217207,
},
["Pierre de transe"] = {
1217297,
},
["Brandir"] = {
1218367,
},
["Ténèbres rampantes"] = {
1219019,
},
["Pulvérisation de cadavre"] = {
1219043,
},
["Bouclier fragmenté"] = {
1219083,
},
["Étreinte stygienne"] = {
1220521,
},
["Baiser de l’araignée"] = {
1219500,
},
["Reflet d’Horreb"] = {
1219501,
},
["L’Œil de diminution"] = {
1219503,
},
["L’Œil du mort"] = {
1219513,
},
["Sceau de l’Aube"] = {
1219539,
1219548,
},
["Enchantement d’objet en main gauche (Intelligence excellente)"] = {
1219577,
},
["Enchantement d’objet en main gauche (Esprit remarquable)"] = {
1219578,
},
["Enchantement d’objet en main gauche (Sagesse)"] = {
1219579,
},
["Enchantement d’arme 2M (Explosion de sort)"] = {
1219580,
},
["Enchantement de bouclier (Endurance excellente)"] = {
1219581,
},
["Enchantement de cape (Agilité)"] = {
1219587,
},
["Âme de tactique"] = {
1219740,
},
["Âme d’ancien combattant"] = {
1219742,
},
["Âme de prédiction de combat"] = {
1219743,
},
["Âme de sanguinaire"] = {
1219745,
},
["Âme de titan"] = {
1219747,
},
["Âme de destruction"] = {
1219748,
},
["Âme de lien par la mort"] = {
1219749,
},
["Âme de sanguinité"] = {
1219751,
},
["Âme de blocage parfait"] = {
1219752,
1219861,
},
["Âme de sauvagerie"] = {
1219753,
},
["Âme d’inimitié"] = {
1219754,
},
["Âme de déflexion"] = {
1219755,
},
["Âme de revanche"] = {
1219756,
},
["Âme d’assaut incessant"] = {
1219757,
},
["Âme de portefoudre"] = {
1219758,
},
["Âme de sentinelle"] = {
1219760,
},
["Âme de gaucher"] = {
1219762,
},
["Âme de gladiateur"] = {
1219763,
},
["Âme des répliques"] = {
1219764,
},
["Âme d’évitement"] = {
1219766,
},
["Âme de toxicologue"] = {
1219767,
},
["Âme d’exécution"] = {
1219768,
},
["Âme d’opportuniste"] = {
1219769,
},
["Âme de boucherie"] = {
1219770,
},
["Âme de fantôme"] = {
1219771,
},
["Âme de vaurien"] = {
1219772,
},
["Âme des sensations fortes"] = {
1219773,
},
["Âme de scientifique du coutelas"] = {
1219774,
},
["Âme de la traque"] = {
1219775,
},
["Âme d’efficacité"] = {
1219776,
},
["Âme de jongleur de couteau"] = {
1219777,
},
["Âme de maîtrise des ombres"] = {
1219778,
},
["Âme d’équilibriste"] = {
1219779,
},
["Âme de préparation à la bagarre"] = {
1219780,
},
["Âme de ceinture noire"] = {
1219781,
},
["Âme de fourgue"] = {
1219782,
},
["Âme de bretteur"] = {
1219783,
},
["Âme de soif de sang"] = {
1219784,
},
["Âme de transfusion"] = {
1219785,
},
["Âme de raffinement"] = {
1219786,
1219825,
1219870,
1219903,
},
["Âme de décimation"] = {
1219787,
},
["Âme de putrescence"] = {
1219788,
},
["Âme de malveillance"] = {
1219789,
},
["Âme de ténébromancie"] = {
1219790,
},
["Âme de messager du chaos"] = {
1219791,
},
["Âme d’incendiaire"] = {
1219792,
},
["Âme de berger infernal"] = {
1219793,
},
["Âme de seigneur démoniaque"] = {
1219794,
},
["Âme d’exorcisme démoniaque"] = {
1219795,
},
["Âme de souffrance"] = {
1219796,
},
["Âme de flamme spectrale"] = {
1219797,
},
["Âme de dévorechair"] = {
1219798,
},
["Âme de l’abysse"] = {
1219799,
},
["Âme d’engeance du Vide"] = {
1219800,
},
["Âme de lame ombreuse"] = {
1219801,
},
["Âme de ritualiste"] = {
1219802,
},
["Âme d’épandage de douleur"] = {
1219803,
},
["Âme de duperie"] = {
1219804,
},
["Âme de chercheproie"] = {
1219805,
},
["Âme de tir de précision"] = {
1219806,
},
["Âme de harcèlement périlleux"] = {
1219807,
},
["Âme d’alternateur"] = {
1219808,
},
["Âme de toxinologue"] = {
1219809,
},
["Âme de chasseur de primes"] = {
1219810,
},
["Âme de tir d’adresse"] = {
1219811,
},
["Âme de soins des bêtes"] = {
1219812,
},
["Âme de maîtrise des molosses"] = {
1219813,
},
["Âme de domptage des alphas"] = {
1219815,
},
["Âme de vénerie"] = {
1219816,
},
["Âme de représailles"] = {
1219818,
},
["Âme des échos"] = {
1219819,
},
["Âme de flagellation mortelle"] = {
1219820,
},
["Âme de cinétiste"] = {
1219821,
},
["Âme de stratège"] = {
1219822,
},
["Âme de frappe létale"] = {
1219823,
},
["Âme de prompte guérison"] = {
1219824,
},
["Âme de noces"] = {
1219826,
},
["Âme de fidélité"] = {
1219827,
},
["Âme de bon augure"] = {
1219828,
},
["Âme de résonance"] = {
1219829,
},
["Âme de dévotion"] = {
1219830,
},
["Âme d’archevêque"] = {
1219831,
},
["Âme de pénitence"] = {
1219832,
},
["Âme de garde des âmes"] = {
1219833,
},
["Âme d’arpenteur du crépuscule"] = {
1219834,
},
["Âme de brise-esprits"] = {
1219835,
},
["Âme de dispensateur de mort"] = {
1219836,
},
["Âme des fonts des esprits"] = {
1219837,
},
["Âme de zélote"] = {
1219838,
},
["Âme de profanateur inébranlable"] = {
1219839,
},
["Âme de contemption"] = {
1219840,
},
["Âme de porte-peste"] = {
1219841,
},
["Âme de réverbération"] = {
1219842,
},
["Âme de chronosoins"] = {
1219843,
},
["Âme d’aspiration temporelle"] = {
1219844,
},
["Âme de précognition"] = {
1219845,
},
["Âme d’arcaniste"] = {
1219846,
},
["Âme de responsabilité éternelle"] = {
1219847,
},
["Âme de lien de sorts"] = {
1219848,
},
["Âme de taille-charme"] = {
1219849,
},
["Âme d’emprise de l’hiver"] = {
1219850,
},
["Âme de cryomancie"] = {
1219851,
},
["Âme d’évocation"] = {
1219852,
},
["Âme d’élémentaliste"] = {
1219853,
},
["Âme d’armurerie magique"] = {
1219854,
},
["Âme de boutefeu"] = {
1219855,
},
["Âme de convergence embrasée"] = {
1219856,
},
["Âme de brasier perpétuel"] = {
1219857,
},
["Âme de pyromanie"] = {
1219858,
},
["Âme d’ignition"] = {
1219859,
},
["Âme d’embrasement"] = {
1219860,
},
["Âme de gardelumière"] = {
1219862,
},
["Âme de défense radieuse"] = {
1219863,
},
["Âme de porte-bouclier"] = {
1219864,
},
["Âme de bastion"] = {
1219865,
},
["Âme de rétribution"] = {
1219866,
},
["Âme de cuirassé"] = {
1219867,
},
["Âme de la garde"] = {
1219868,
},
["Âme de garde-paix"] = {
1219869,
},
["Âme d’exemple"] = {
1219871,
},
["Âme d’inquisition"] = {
1219872,
},
["Âme du souverain"] = {
1219873,
},
["Âme de dominus"] = {
1219874,
},
["Âme de vindication"] = {
1219875,
},
["Âme d’altruisme"] = {
1219876,
},
["Âme d’arbitre"] = {
1219877,
},
["Âme de porte-sceaux"] = {
1219878,
},
["Âme de justicier"] = {
1219879,
},
["Âme de judicature"] = {
1219880,
},
["Âme d’ascendance"] = {
1219881,
},
["Âme de vindicte"] = {
1219882,
},
["Âme d’excommunication"] = {
1219883,
},
["Âme du Porteur de Lumière"] = {
1219884,
},
["Âme de l’exil"] = {
1219885,
},
["Âme de templier"] = {
1219886,
},
["Âme de marche-vent"] = {
1219887,
},
["Âme de maîtrise du bouclier"] = {
1219888,
},
["Âme de protection totémique"] = {
1219889,
},
["Âme d’absorption des chocs"] = {
1219890,
},
["Âme de rempart spirituel"] = {
1219891,
},
["Âme de porteur de Maelström"] = {
1219892,
},
["Âme de marche-lave"] = {
1219893,
},
["Âme d’alpha véritable"] = {
1219894,
},
["Âme de garde-totem"] = {
1219895,
},
["Âme des ancêtres"] = {
1219896,
},
["Âme de tisse-esprit"] = {
1219897,
},
["Âme de marche-vagues"] = {
1219898,
},
["Âme de soins des tempêtes"] = {
1219899,
},
["Âme de prophétie élémentaire"] = {
1219900,
},
["Âme de vitaliste"] = {
1219901,
},
["Âme de soignesprit"] = {
1219902,
},
["Âme de chef"] = {
1219904,
},
["Âme de fureur chargée"] = {
1219905,
},
["Âme de brise-tempête"] = {
1219906,
},
["Âme de la tempête"] = {
1219907,
},
["Âme de fracas sismique"] = {
1219908,
},
["Âme de porte-flamme"] = {
1219909,
},
["Âme de volcan"] = {
1219910,
},
["Âme de la flamme violente"] = {
1219911,
},
["Âme de maîtrise élémentaire"] = {
1219912,
},
["Âme de tribu"] = {
1219913,
},
["Âme de guide spirituel"] = {
1219914,
},
["Âme de l’ancien"] = {
1219915,
},
["Âme des éléments"] = {
1219916,
},
["Âme de sage de lave"] = {
1219917,
},
["Âme de garde ancestral"] = {
1219918,
},
["Âme de corruption"] = {
1219919,
},
["Âme de la patte douce"] = {
1219920,
},
["Âme de férocité"] = {
1219921,
},
["Âme de métamorphose"] = {
1219922,
},
["Âme de territoire"] = {
1219923,
},
["Âme de bête"] = {
1219924,
},
["Âme de lacération"] = {
1219925,
},
["Âme de furie"] = {
1219926,
},
["Âme de mutilation"] = {
1219927,
},
["Âme d’innervation"] = {
1219928,
},
["Âme de nourrice"] = {
1219929,
},
["Âme de tranquillité"] = {
1219930,
},
["Âme de marcherêve"] = {
1219931,
},
["Âme de sylvenier du Bosquet"] = {
1219932,
},
["Âme de sage à plumes"] = {
1219933,
},
["Âme de bienveillance prophétique"] = {
1219934,
},
["Âme de tisse-vie"] = {
1219935,
},
["Âme d’illumination"] = {
1219936,
},
["Âme des instincts prédateurs"] = {
1219937,
},
["Âme de déchirure"] = {
1219938,
},
["Âme de la griffe"] = {
1219939,
},
["Âme de l’orgueil"] = {
1219940,
},
["Âme de barbarie"] = {
1219941,
},
["Âme de frénésie"] = {
1219942,
},
["Âme d’exsanguination"] = {
1219943,
},
["Âme de garde-ronces"] = {
1219944,
},
["Âme de lunatique"] = {
1219945,
},
["Âme de mande-étoiles"] = {
1219946,
},
["Âme de la nuit"] = {
1219947,
},
["Âme des gardiens"] = {
1219948,
},
["Âme du courroux"] = {
1219949,
},
["Âme de grâce"] = {
1219950,
},
["Âme d’ascendance astrale"] = {
1219951,
},
["Âme de mande-comète"] = {
1219952,
},
["Âme de la forêt"] = {
1219953,
},
["Âme d’expertise animaliste"] = {
1219954,
},
["Puissance d’attaque – Farouche (+423)"] = {
1220418,
},
["Sceau de l’aube"] = {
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
["Poigne stygienne"] = {
1220533,
},
["Protection contre le feu"] = {
1220538,
},
["Forme de squelette"] = {
1220561,
},
["Forme humaine"] = {
1220562,
},
["Forme de Troll"] = {
1220563,
},
["Forme de golem d’os"] = {
1220564,
},
["Guerre"] = {
1220565,
},
["Conquête"] = {
1220566,
},
["Mort"] = {
1220567,
},
["Famine"] = {
1220568,
},
["Enchantement de bouclier (Coup critique)"] = {
1220623,
},
["Enchantement de brassards (Puissance des sorts supérieure)"] = {
1220624,
},
["Remous/Salve de guérison/Bouclier de terre améliorés"] = {
1220642,
},
["Lumière sacrée/Horion sacré/Bouclier saint améliorés"] = {
1220645,
},
["Puissance d’attaque – Farouche (+469)"] = {
1220650,
},
["Puissance d’attaque – Farouche (+592)"] = {
1220651,
},
["Pouvoir impie"] = {
1220668,
1287768,
},
["Idole de longévité"] = {
1220702,
},
["Camouflage +8"] = {
1220707,
},
["Déplacé"] = {
1220708,
},
["Senseur à censeur navrant"] = {
1220980,
1221012,
},
["Soulfrost Seal [DNT]"] = {
1220987,
},
["Insigne écarlate"] = {
1221309,
},
["Arbuste improvisé"] = {
1221337,
1228088,
},
["Fusée éclairante enchantée"] = {
1221404,
},
["Placer l’équipement de collection suspect"] = {
1222018,
},
["Placer le mélange neutralisant suspect"] = {
1222050,
},
["Augmentation des dégâts sur la durée"] = {
1222974,
1222994,
1222997,
},
["Inquisition écarlate"] = {
1223341,
},
["Charge en cours"] = {
1223679,
},
["Arme à deux mains consacrée"] = {
1223689,
},
["Rage d’Eskhandar"] = {
1223975,
},
["Huile de sorcier bénite"] = {
1224410,
},
["Chaperon d’augure écarlate"] = {
1224607,
},
["Mantelet d’augure écarlate"] = {
1224608,
},
["Habits d’augure écarlate"] = {
1224609,
},
["Crispins d’augure écarlate"] = {
1224610,
},
["Mitaines d’augure écarlate"] = {
1224611,
},
["Attache d’augure écarlate"] = {
1224612,
},
["Jambières d’augure écarlate"] = {
1224613,
},
["Semelles d’augure écarlate"] = {
1224614,
},
["Bandana d’infiltrateur écarlate"] = {
1224615,
},
["Protège-épaules d’infiltrateur écarlate"] = {
1224616,
},
["Gilet d’infiltrateur écarlate"] = {
1224617,
},
["Brassards d’infiltrateur écarlate"] = {
1224618,
},
["Gants d’infiltrateur écarlate"] = {
1224619,
},
["Ceinture d’infiltrateur écarlate"] = {
1224620,
},
["Chausses d’infiltrateur écarlate"] = {
1224621,
},
["Chaussures d’infiltrateur écarlate"] = {
1224622,
},
["Camail de chasseur écarlate"] = {
1224623,
},
["Espauliers de chasseur écarlate"] = {
1224624,
},
["Chaîne de chasseur écarlate"] = {
1224625,
},
["Garde-poignets de chasseur écarlate"] = {
1224626,
},
["Garde-mains de chasseur écarlate"] = {
1224627,
},
["Fermoir de chasseur écarlate"] = {
1224628,
},
["Garde-jambes de chasseur écarlate"] = {
1224629,
},
["Bottes de chasseur écarlate"] = {
1224630,
},
["Casque de soldat écarlate"] = {
1224631,
},
["Spallières de soldat écarlate"] = {
1224632,
},
["Pansière de soldat écarlate"] = {
1224633,
},
["Protecteurs de soldat écarlate"] = {
1224635,
},
["Poignes de soldat écarlate"] = {
1224636,
},
["Sangle de soldat écarlate"] = {
1224637,
},
["Cuissards de soldat écarlate"] = {
1224638,
},
["Croquenots de soldat écarlate"] = {
1224639,
},
["Énergie démoniaque"] = {
1302190,
},
["Neutralisation"] = {
1225291,
},
["Noyau d’élémentaire d’air"] = {
1225438,
},
["Condamnation"] = {
1231694,
},
["Talent"] = {
1303457,
},
["Guide de terrain"] = {
1262985,
1307243,
},
["Steak de rôdeur"] = {
1225758,
},
["Filet de flanc"] = {
1225759,
},
["Omelette du Lever de soleil"] = {
1225760,
},
["Festin de loche à taches claires"] = {
1225762,
1225906,
},
["Grand banquet de homard"] = {
1225763,
1225907,
},
["Bricolage : téléporteur"] = {
1225951,
1226210,
},
["[DNT] Heart of Doom Treasure Tracker"] = {
1225970,
},
["Bricolage : nitro-survolteurs"] = {
1225982,
1226211,
},
["Bricolage : déplacement magnétique"] = {
1226001,
1226212,
},
["Boîte bricolée"] = {
1226206,
},
["Boîte bricolée : téléporteur"] = {
1226207,
},
["Boîte bricolée : nitro-survolteurs"] = {
1226208,
},
["Boîte bricolée : déplacement magnétique"] = {
1226209,
},
["Transporteur semi-sécurisé : Nouvelle-Avalon"] = {
1226213,
1226215,
},
["Brûlure caustique"] = {
1226310,
},
["Agiter la liane corrompue"] = {
1226350,
},
["Téléscopomme"] = {
1226396,
},
["Prendre une pomme"] = {
1226402,
},
["Carquois écarlate"] = {
1226689,
},
["Giberne écarlate"] = {
1226690,
},
["Déposer un objet"] = {
1226800,
},
["Rocher sur les épaules"] = {
1226810,
},
["Mélanger les fleurs gangrenées"] = {
1227019,
},
["Vision des ombres démoniaques"] = {
1227022,
},
["Lire le livre de recettes"] = {
1227080,
},
["Sac à dos de croisade"] = {
1227723,
},
["Sac en étoffe de l’Aube cramoisie"] = {
1227724,
},
["La volonté de la montagne"] = {
1228025,
},
["Triangulation"] = {
1228294,
},
["Arsenal : collection touchée par les esprits"] = {
1228332,
},
["Climatastrophe"] = {
1229305,
},
["Palefroi écarlate"] = {
1229308,
},
["Volonté du Porte-Cendres"] = {
1229340,
},
["Lire le manuel de bricolage"] = {
1229402,
},
["Tente du camp"] = {
1307230,
},
["Bannière de faction"] = {
1307239,
1307240,
},
["Chaise du camp"] = {
1307229,
},
["Bougie d’encens"] = {
1307251,
},
["Bocal à poisson"] = {
1307245,
},
["Trousse de premiers soins"] = {
1307244,
},
["Magnétite"] = {
1307254,
},
["Meule à aiguiser"] = {
1307392,
},
["Puits de mana"] = {
1307259,
},
["Prototype d’aimant"] = {
1230583,
},
["Porte-Cendres"] = {
1230595,
},
["Luth enchanté"] = {
1307234,
},
["Robot vendeur de composants"] = {
1307266,
},
["Réassembler la lame"] = {
1230671,
},
["Cœur de lumière"] = {
1230942,
},
["Expérience abandonnée"] = {
1231874,
},
["Didjeridou de sire Dornel"] = {
1230944,
},
["Infusion d’âmes"] = {
1232103,
},
["Étendard de Stiltz"] = {
1230980,
},
["Téléportation aléatoire"] = {
1231024,
},
["Prototype de nitro-survolteurs"] = {
1231091,
},
["Appeau à oiseau"] = {
1231123,
},
["Enchantement d’arme (Grand croisé)"] = {
1231128,
},
["Enchantement d’arme à deux mains (Grand arcaniste)"] = {
1231139,
},
["Enchantement d’arme (Grand sorcier)"] = {
1231164,
},
["Rempart écarlate"] = {
1231254,
},
["Pourriture"] = {
1231258,
1295744,
},
["En garde !"] = {
1231267,
},
["Avatar de la montagne"] = {
1231289,
},
["En flammes"] = {
1320925,
},
["Dévouement farouche"] = {
1231382,
1235681,
},
["Rafale lumepoing"] = {
1231402,
},
["Coup d’état"] = {
1231417,
},
["Réginicide"] = {
1232181,
},
["Miséricorde par le feu"] = {
1235351,
},
["Puissance de Vis’era"] = {
1231502,
},
["Soif de Vis’era"] = {
1231507,
},
["Pouvoir sacré"] = {
1231548,
1231551,
},
["Ajoute des dégâts du sacré – Arme 2"] = {
1231550,
},
["Rossée démoniaque"] = {
1231553,
1231554,
},
["Potion de soins majeure décolorée"] = {
1231578,
1231583,
},
["Arme d’hast de la Bête"] = {
1231586,
},
["Chauffer la lame"] = {
1231588,
},
["Tremper la lame"] = {
1231589,
},
["Filament du destin"] = {
1231604,
1232946,
},
["8OOM-EXPERIMENTAL !!!"] = {
1231605,
},
["Frappe soporifique"] = {
1231612,
},
["Trépas de Tyr"] = {
1231620,
},
["Vestiges du Rouge"] = {
1231624,
},
["Mirage, bâtonnet d’illusion"] = {
1231628,
},
["Dilemme"] = {
1231656,
},
["Cime de sacrifice"] = {
1231681,
},
["Allégeance"] = {
1231698,
},
["Enclume"] = {
1263041,
1307175,
},
["Bastion écarlate"] = {
1231904,
},
["Main de la justice renaissante"] = {
1232044,
1232047,
},
["Canalisation clairvoyante"] = {
1232054,
1232077,
1232079,
1232176,
},
["Doublon porte-bonheur"] = {
1232057,
},
["Vitesse de déplacement +3 %"] = {
1232066,
},
["Puissance d’attaque – Farouche (+756)"] = {
1232150,
},
["Enchantement d’arme à deux mains (Grand Inquisiteur)"] = {
1232172,
},
["Cordes du destin"] = {
1232193,
},
["Caladroche"] = {
1232312,
},
["Caladbolg"] = {
1232322,
},
["Ajout de page"] = {
1232349,
1232351,
1232352,
1232353,
1232355,
1232356,
},
["Réparer le calice"] = {
1232438,
},
["Bâton de la clairière"] = {
1232896,
},
["Test de la peste"] = {
1232989,
1232990,
},
["Gâchette"] = {
1232996,
},
["Expertise augmentée 2/Toucher des sorts augmenté 2"] = {
1234040,
1234805,
},
["Léogan"] = {
1234299,
},
["Porte-choc écarlate"] = {
1234326,
},
["Revendication d’âme"] = {
1234594,
},
["Lunette de précision avicole"] = {
1235011,
1237064,
},
["Pierre de foyer de l’Aube"] = {
1235126,
},
["Croisade écarlate"] = {
1235320,
},
["Test de Combo PROC"] = {
1235493,
},
["Experiment-800M"] = {
1236813,
},
["Ranger le minerai"] = {
1241821,
},
["Creuser"] = {
1243356,
1292560,
},
["Invocation de Vek’zol"] = {
1243960,
},
["Eau-de-feu distillée"] = {
1244421,
},
["Potion de soins majeure"] = {
1244436,
},
["Siphon de ligne tellurique"] = {
1244625,
},
["Potion de soins inférieure décolorée"] = {
1244864,
},
["Potion de soins décolorée"] = {
1244865,
},
["Potion de soins supérieure décolorée"] = {
1244866,
},
["Potion de soins excellente décolorée"] = {
1244867,
},
["Élixir des arcanes mineur"] = {
1245244,
},
["Compétence de minage"] = {
1245608,
},
["Compétence d’herboristerie"] = {
1245609,
},
["Compétence de dépeçage"] = {
1245610,
},
["Cataplasme à base d’herbes"] = {
1246026,
},
["Chasse aux Kobolds"] = {
1246031,
},
["Plantation de graine"] = {
1277808,
},
["Lire l’étiquette"] = {
1247168,
},
["Remplir la caisse"] = {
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
["Ouvrir la lettre"] = {
1247526,
1269670,
1269671,
1269673,
1269675,
},
["Denrée nutritive"] = {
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
["Enchantement de brassards (Intelligence mineure)"] = {
1248458,
},
["Enchantement de brassards (Pouvoir de guérison mineur)"] = {
1248459,
},
["Enchantement de brassards (Agilité inférieure)"] = {
1248460,
},
["Baguette du Néant distordue"] = {
1248461,
},
["Enchantement de brassards (Pouvoir de guérison inférieur)"] = {
1248498,
},
["Enchantement de brassards (Agilité supérieure)"] = {
1248500,
},
["Baguette éternelle inférieure"] = {
1248505,
},
["Baguette branchonirique"] = {
1248509,
},
["Enchant 2H Weapon - Lesser Agility"] = {
1248510,
},
["Enchant 2H Weapon - Lesser Strength"] = {
1248511,
},
["Baguette éternelle supérieure"] = {
1248515,
},
["Enchantement de gants (Dépeçage avancé)"] = {
1248528,
},
["Enchantement de brassards (Agilité excellente)"] = {
1248599,
},
["Enchant 2H Weapon - Mighty Spell Power"] = {
1248607,
},
["Enchant 2H Weapon - Mighty Healing Power"] = {
1248636,
},
["Enchantement de gants (Force excellente)"] = {
1248640,
},
["Enchantement de gants (Puissance naturelle)"] = {
1248645,
},
["Baguette brillante"] = {
1248650,
},
["Enchantement de brassards (Intelligence excellente)"] = {
1248661,
},
["Enchantement de brassards (Déviation excellente)"] = {
1248665,
},
["Enchant 2H Weapon - Strength"] = {
1248668,
},
["Destructions des sceaux"] = {
1248682,
},
["Bâton scintillant"] = {
1248703,
},
["Bâton des âmes"] = {
1248739,
},
["Orbe de clairvoyance mystique"] = {
1248745,
},
["Orbe des âmes"] = {
1248748,
},
["Champignon mystique"] = {
1248752,
},
["Doctrines de la Main d’argent"] = {
1248754,
},
["Icône en bois flotté poli"] = {
1248755,
},
["Enchantement d’arme (Clairvoyance)"] = {
1248757,
},
["Enchantement d’arme (Récupération)"] = {
1248760,
},
["Enchantement d’arme (Révélation)"] = {
1248805,
},
["Serres de la colère"] = {
1248974,
},
["Réduction du coût des Sceaux"] = {
1249005,
},
["Libram d’invocation"] = {
1249006,
},
["Totem de protection ancestrale"] = {
1249011,
1249015,
},
["Enchantement de collier (Force)"] = {
1249019,
},
["Enchantement de collier (Puissance des sorts)"] = {
1249057,
},
["Enchantement de collier (Pouvoir de guérison)"] = {
1249058,
},
["Enchantement de collier (Agilité)"] = {
1249059,
},
["Enchantement de collier (Déviation)"] = {
1249060,
},
["Bâton radieux"] = {
1249061,
},
["Bâton onirique"] = {
1249064,
},
["Conduit en vrai-argent"] = {
1249069,
},
["Jarre d’essence distordue"] = {
1249070,
},
["Enchantement de plastron (Absorption)"] = {
1249071,
},
["Cœur gelé de la montagne"] = {
1249107,
},
["Puissance chtonienne"] = {
1249110,
},
["Cœur brûlant de la montagne"] = {
1249112,
},
["Fureur de lave"] = {
1249113,
},
["Cœur dormant de la montagne"] = {
1249114,
},
["Puissance éternelle"] = {
1249118,
},
["Idole du Rêve"] = {
1249128,
},
["Boisson nutritive"] = {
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
["Thé de sérénité"] = {
1249957,
},
["Thé royal"] = {
1249958,
},
["Thé aux racines"] = {
1249959,
},
["Thé de triage"] = {
1249960,
},
["Thé du soleil"] = {
1249961,
},
["Thé des sages"] = {
1249962,
},
["Frappé venimeux"] = {
1249963,
},
["Frappé gélatineux"] = {
1249964,
},
["Frppl mrrggl"] = {
1249965,
},
["Frappé calcifié"] = {
1249966,
},
["Frappé épicé"] = {
1249967,
},
["Frappé pernicieux"] = {
1249968,
},
["Invocation de flagellin"] = {
1250013,
1250014,
1250015,
1250016,
},
["Mini-burgers de cerf savoureux"] = {
1250142,
},
["Pamplona d’envergure"] = {
1250143,
},
["Hachis de chauve-souris"] = {
1250144,
},
["Ragoût de tortue savoureux"] = {
1250145,
},
["Flanchet au poivre"] = {
1250146,
},
["Bruscitt d’ours"] = {
1250147,
},
["Steak de cerf fumant"] = {
1250148,
},
["Steak de frappe rapide"] = {
1250149,
},
["Côtelettes de raptor bouillantes"] = {
1250150,
},
["Poitrine d’ours"] = {
1250151,
},
["Effiloché de raptor préhistorique"] = {
1250152,
},
["Paupiette de raptor"] = {
1250153,
},
["Émincé de raptor aux deux épices"] = {
1250154,
},
["Œufs brouillés géants"] = {
1250155,
},
["Délicieuses bouchées au raptor"] = {
1250156,
},
["Omelette de petit déjeuner"] = {
1250157,
},
["Linguines aux palourdes"] = {
1250158,
},
["Breuvage de révélation"] = {
1250775,
1250887,
},
["Potion de sens de prédateur"] = {
1250776,
1250889,
},
["Élixir de ruse"] = {
1250777,
1250918,
},
["Élixir de la phalange"] = {
1250778,
1250920,
},
["Élixir des clercs mineur"] = {
1250779,
1250922,
},
["Élixir des clercs inférieur"] = {
1250780,
1250924,
},
["Élixir des clercs"] = {
1250781,
1250925,
},
["Élixir des clercs supérieur"] = {
1250782,
1250926,
},
["Élixir de robustesse"] = {
1250783,
1250928,
},
["Élixir de robustesse supérieure"] = {
1250784,
1250931,
},
["Élixir de régénération maudite"] = {
1250785,
1250932,
},
["Élixir de la chouette"] = {
1250786,
1250940,
},
["Élixir des sages"] = {
1250787,
1250941,
},
["Élixir magesang mineur"] = {
1250788,
1250942,
},
["Élixir magesang inférieur"] = {
1250789,
1250944,
},
["Élixir magesang supérieur"] = {
1250790,
1250948,
},
["Élixir de puissance de la nature"] = {
1250792,
1250972,
},
["Élixir d’Esprit mineur"] = {
1250793,
1250974,
},
["Élixir d’Esprit inférieur"] = {
1250794,
1250976,
},
["Élixir d’Esprit"] = {
1250795,
1250978,
},
["Élixir d’Esprit supérieur"] = {
1250796,
1250979,
},
["Élixir de la baleine"] = {
1250797,
1250981,
},
["Élixir de Force"] = {
1250798,
1250984,
},
["Élixir de férocité"] = {
1250799,
1250985,
},
["Élixir du grizzly"] = {
1250800,
1250986,
},
["Élixir d’Intelligence inférieure"] = {
1250801,
1250988,
},
["Élixir d’Intelligence"] = {
1250802,
1250989,
},
["Paquet instable"] = {
1251286,
},
["Arrimage"] = {
1251692,
},
["Potion d’explosion de sorts mineure"] = {
1251729,
1251919,
},
["Potion d’explosion de sorts inférieure"] = {
1251730,
1251922,
},
["Potion d’explosion de sorts"] = {
1251731,
1251923,
},
["Potion d’explosion de sorts supérieure"] = {
1251732,
1251924,
},
["Potion d’explosion de sorts excellente"] = {
1251733,
1251931,
},
["Potion d’explosion de sorts majeure"] = {
1251734,
1251932,
},
["Potion de frénésie mineure"] = {
1251735,
1251933,
},
["Potion de frénésie inférieure"] = {
1251736,
1251935,
},
["Potion de frénésie"] = {
1251737,
1251936,
},
["Potion de frénésie supérieure"] = {
1251738,
1251937,
},
["Potion de frénésie excellente"] = {
1251739,
1251938,
},
["Potion de frénésie majeure"] = {
1251740,
1251940,
},
["Potion de soigneur mineure"] = {
1251741,
1251942,
},
["Potion de soigneur inférieure"] = {
1251742,
1251944,
},
["Potion de soigneur"] = {
1251743,
1251945,
},
["Potion de soigneur excellente"] = {
1251745,
1251947,
},
["Potion de soigneur majeure"] = {
1251747,
1251948,
},
["Potion de sang envenimé"] = {
1251748,
},
["Potion de brume caustique"] = {
1251749,
1252525,
},
["Potion de brume déroutante"] = {
1251750,
1252544,
},
["Potion de feu draconique"] = {
1251751,
1252554,
},
["Potion de purge d’élémentaires"] = {
1251752,
1252558,
},
["Potion de tueur de bêtes"] = {
1251753,
1252559,
},
["Sang envenimé"] = {
1251986,
},
["Bottes ornées en cuivre"] = {
1252229,
},
["Bottes étranges en cuivre"] = {
1252230,
},
["Bottes brillantes en cuivre"] = {
1252231,
},
["Bottes en argent fin"] = {
1252232,
},
["Jambières en argent fin"] = {
1252233,
},
["Gantelets en argent fin"] = {
1252234,
},
["Épaulières en argent fin"] = {
1252235,
},
["Cuirasse en argent fin"] = {
1252236,
},
["Cotte d’anneaux de vétéran"] = {
1252237,
},
["Cotte d’anneaux de garde"] = {
1252238,
},
["Cotte d’anneaux de protecteur"] = {
1252239,
},
["Cotte d’anneaux d’acolyte"] = {
1252240,
},
["Cotte d’anneaux de croisé"] = {
1252241,
},
["Jambières de vétéran en anneaux"] = {
1252242,
},
["Jambières de garde en anneaux"] = {
1252243,
},
["Jambières de protecteur en anneaux"] = {
1252244,
},
["Jambières d’acolyte en anneaux"] = {
1252245,
},
["Jambières de croisé en anneaux"] = {
1252246,
},
["Heaume de vétéran en anneaux"] = {
1252247,
},
["Heaume de garde en anneaux"] = {
1252248,
},
["Heaume de protecteur en anneaux"] = {
1252249,
},
["Heaume d’acolyte en anneaux"] = {
1252250,
},
["Heaume de croisé en anneaux"] = {
1252251,
},
["Bottes de vétéran"] = {
1252252,
},
["Bottes de garde"] = {
1252253,
},
["Bottes de protecteur"] = {
1252254,
},
["Bottes d’acolyte"] = {
1252255,
},
["Bottes de croisé"] = {
1252256,
},
["Gants de vétéran"] = {
1252257,
},
["Gants de garde"] = {
1252258,
},
["Gants de protecteur"] = {
1252259,
},
["Gants d’acolyte"] = {
1252260,
},
["Gants de croisé"] = {
1252261,
},
["Ceinture de vétéran en anneaux"] = {
1252262,
},
["Ceinture de garde en anneaux"] = {
1252263,
},
["Ceinture de protecteur en anneaux"] = {
1252264,
},
["Ceinture d’acolyte en anneaux"] = {
1252265,
},
["Ceinture de croisé en anneaux"] = {
1252266,
},
["Cotte d’anneaux argentés de vétéran"] = {
1252267,
},
["Cotte d’anneaux argentés de garde"] = {
1252268,
},
["Cotte d’anneaux argentés de protecteur"] = {
1252269,
},
["Cotte d’anneaux argentés d’acolyte"] = {
1252270,
},
["Cotte d’anneaux argentés de croisé"] = {
1252271,
},
["Jambières de vétéran en anneaux argentés"] = {
1252272,
},
["Jambières de garde en anneaux argentés"] = {
1252273,
},
["Jambières de protecteur en anneaux argentés"] = {
1252274,
},
["Jambières d’acolyte en anneaux argentés"] = {
1252275,
},
["Jambières de croisé en anneaux argentés"] = {
1252276,
},
["Heaume de vétéran en anneaux argentés"] = {
1252277,
},
["Heaume de garde en anneaux argentés"] = {
1252278,
},
["Heaume de protecteur en anneaux argentés"] = {
1252279,
},
["Heaume d’acolyte en anneaux argentés"] = {
1252280,
},
["Heaume de croisé en anneaux argentés"] = {
1252281,
},
["Thorax doré dur"] = {
1252282,
},
["Bottes dorées dures"] = {
1252283,
},
["Brassards dorés durs"] = {
1252284,
},
["Jambières dorées dures"] = {
1252285,
},
["Camail doré dur"] = {
1252286,
},
["Gantelets dorés durs"] = {
1252287,
},
["Espauliers dorés durs"] = {
1252288,
},
["Cuirasse brillante en mithril"] = {
1252289,
},
["Espauliers brillants en mithril"] = {
1252290,
},
["Bottes brillantes en mithril"] = {
1252291,
},
["Heaume brillant en mithril"] = {
1252292,
},
["Pantalon brillant en mithril"] = {
1252293,
},
["Gantelets brillants en mithril"] = {
1252294,
},
["Bottes d’officier"] = {
1252295,
},
["Bottes de sentinelle"] = {
1252296,
},
["Bottes de grand gardien"] = {
1252297,
},
["Bottes de préfet"] = {
1252298,
},
["Bottes de justicier"] = {
1252299,
},
["Gants d’officier"] = {
1252300,
},
["Gants de sentinelle"] = {
1252301,
},
["Gants de grand gardien"] = {
1252302,
},
["Gants de préfet"] = {
1252303,
},
["Gants de justicier"] = {
1252304,
},
["Ceinture d’officier"] = {
1252305,
},
["Ceinture de sentinelle"] = {
1252306,
},
["Ceinture de grand gardien"] = {
1252307,
},
["Ceinture de préfet"] = {
1252308,
},
["Ceinture de justicier"] = {
1252309,
},
["Solerets d’officier"] = {
1252310,
},
["Solerets de sentinelle"] = {
1252311,
},
["Solerets de grand gardien"] = {
1252312,
},
["Solerets de préfet"] = {
1252313,
},
["Solerets de justicier"] = {
1252314,
},
["Gantelets d’officier"] = {
1252315,
},
["Gantelets de sentinelle"] = {
1252316,
},
["Gantelets de grand gardien"] = {
1252317,
},
["Gantelets de préfet"] = {
1252318,
},
["Gantelets de justicier"] = {
1252319,
},
["Sangle d’officier"] = {
1252320,
},
["Sangle de sentinelle"] = {
1252321,
},
["Sangle de grand gardien"] = {
1252322,
},
["Sangle de préfet"] = {
1252323,
},
["Sangle de justicier"] = {
1252324,
},
["Espauliers d’officier"] = {
1252325,
},
["Espauliers de sentinelle"] = {
1252326,
},
["Espauliers de grand gardien"] = {
1252327,
},
["Espauliers de préfet"] = {
1252328,
},
["Espauliers de justicier"] = {
1252329,
},
["Garde-poignets d’officier"] = {
1252330,
},
["Garde-poignets de sentinelle"] = {
1252331,
},
["Garde-poignets de grand gardien"] = {
1252332,
},
["Garde-poignets de préfet"] = {
1252333,
},
["Garde-poignets de justicier"] = {
1252334,
},
["Espauliers bénis en plaques"] = {
1252335,
},
["Bottes bénies en plaques"] = {
1252336,
},
["Gantelets bénis en plaques"] = {
1252337,
},
["Gantelets impériaux en plaques"] = {
1252338,
},
["Brassards bénis en plaques"] = {
1252339,
},
["Jambières bénies en plaques"] = {
1252340,
},
["Ceinture bénie en plaques"] = {
1252341,
},
["Heaume béni en plaques"] = {
1252342,
},
["Plastron béni en plaques"] = {
1252343,
},
["Cuirasse en thorium enrichi"] = {
1252344,
},
["Jambières en thorium enrichi"] = {
1252345,
},
["Heaume en thorium enrichi"] = {
1252346,
},
["Cuissards de champion"] = {
1252347,
},
["Heaume infrangible"] = {
1252348,
},
["Cuissards de martyr"] = {
1252349,
},
["Cuirasse du salut"] = {
1252350,
},
["Coup de poing en laiton"] = {
1252351,
},
["Dory en bronze"] = {
1252352,
},
["Poings de fer"] = {
1252353,
},
["Lance en acier"] = {
1252354,
},
["Étoile du matin en fer"] = {
1252355,
},
["Épée courte en mithril"] = {
1252356,
},
["Marteau de guerre en mithril"] = {
1252357,
},
["Griffes en mithril"] = {
1252358,
},
["Claymore en mithril"] = {
1252359,
},
["Stylet en mithril"] = {
1252360,
},
["Hache d’armes chargée en mithril"] = {
1252361,
},
["Plombée en thorium"] = {
1252362,
},
["Ceste en thorium"] = {
1252363,
},
["Hache d’hast en thorium"] = {
1252364,
},
["Miséricorde audacieuse"] = {
1252365,
},
["Grave-Tempête"] = {
1252366,
},
["Bagh Nakh"] = {
1252367,
},
["Glaive en légionite"] = {
1252368,
},
["Délice de fantaileron"] = {
1252566,
1252576,
},
["Placer l’appât à Gratte-tête"] = {
1253108,
},
["+16 À l’Armure, +2 à l’Endurance"] = {
1254738,
},
["+16 À l’Armure, +4 à la puissance d’attaque"] = {
1254740,
},
["+16 À l’Armure, +2 à la puissance des sorts"] = {
1254742,
},
["+24 À l’Armure, +3 à l’Endurance"] = {
1254747,
},
["Renfort d’armure lourd énergique"] = {
1254748,
1255095,
},
["Renfort d’armure lourd mystique"] = {
1254750,
1255096,
},
["+32 À l’Armure, +4 à l’Endurance"] = {
1254766,
},
["Renfort d’armure épais mystique"] = {
1254767,
1255074,
},
["Renfort d’armure épais énergique"] = {
1254768,
1255073,
},
["Renfort d’armure robuste mystique"] = {
1254770,
1254966,
},
["+40 À l’Armure, +5 à l’Endurance"] = {
1254771,
},
["Renfort d’armure robuste énergique"] = {
1254772,
1254965,
},
["Jambières en écailles de scorpide immaculées"] = {
1254967,
},
["Heaume en écailles de dragon noir"] = {
1254968,
},
["Heaume en écailles de dragon bleu"] = {
1254969,
},
["Jambières en écailles de dragon rouge"] = {
1254970,
},
["Bottes en écailles de scorpide chargées"] = {
1254971,
},
["Solerets en écailles de scorpide souples"] = {
1254972,
},
["Jambières en écailles de scorpide chargées"] = {
1254973,
},
["Gilet en écailles de scorpide souples"] = {
1254974,
},
["Gilet en écailles de scorpide chargées"] = {
1254975,
},
["Heaume en écailles de scorpide souples"] = {
1254976,
},
["Gantelets en écailles de scorpide chargées"] = {
1254977,
},
["Ceinture en écailles de scorpide souples"] = {
1254978,
},
["Bottes en écailles de scorpide épaisses"] = {
1254979,
},
["Brassards en écailles de scorpide chargées"] = {
1254980,
},
["Épaulières en écailles de scorpide souples"] = {
1254981,
},
["Ceinture de soigneur en mailles"] = {
1254982,
},
["Ceinture d’escarmouche en mailles"] = {
1254983,
},
["Ceinture de mande-ciel en mailles"] = {
1254984,
},
["Ceinture de traqueur en mailles"] = {
1254985,
},
["Gantelets de soigneur en mailles"] = {
1254986,
},
["Gantelets d’escarmouche en mailles"] = {
1254987,
},
["Gantelets de mande-ciel en mailles"] = {
1254988,
},
["Gantelets de traqueur en mailles"] = {
1254989,
},
["Épaulières en écailles de scorpide chargées"] = {
1254990,
},
["Brassards en écailles de scorpide souples"] = {
1254991,
},
["Heaume en écailles de scorpide chargées"] = {
1254992,
},
["Jambières en écailles de scorpide souples"] = {
1254993,
},
["Solerets de soigneur en mailles"] = {
1254994,
},
["Solerets d’escarmouche en mailles"] = {
1254995,
},
["Solerets de mande-ciel en mailles"] = {
1254996,
},
["Solerets de traqueur en mailles"] = {
1254997,
},
["Ceinture en écailles de scorpide chargées"] = {
1254998,
},
["Bottes en écailles de scorpide souples"] = {
1254999,
},
["Brassards de soigneur en mailles"] = {
1255000,
},
["Brassards d’escarmouche en mailles"] = {
1255001,
},
["Brassards de mande-ciel en mailles"] = {
1255002,
},
["Brassards de traqueur en mailles"] = {
1255003,
},
["Épaulières de soigneur en mailles"] = {
1255004,
},
["Épaulières d’escarmouche en mailles"] = {
1255005,
},
["Épaulières de mande-ciel en mailles"] = {
1255006,
},
["Épaulières de traqueur en mailles"] = {
1255007,
},
["Bottes de soigneur en mailles"] = {
1255008,
},
["Bottes d’escarmouche en mailles"] = {
1255009,
},
["Bottes de mande-ciel en mailles"] = {
1255010,
},
["Bottes de traqueur en mailles"] = {
1255011,
},
["Jambières en plumacier"] = {
1255012,
},
["Heaume de l’ours de guerre"] = {
1255013,
},
["Tunique grumegueule"] = {
1255014,
},
["Armure de l’aube"] = {
1255015,
},
["Couronne vivante"] = {
1255016,
},
["Chapeau en suédine bleue"] = {
1255017,
},
["Pantalon ouvragé en cuir"] = {
1255018,
},
["Brassards en suédine bleue"] = {
1255019,
},
["Épaulettes ouvragées en cuir"] = {
1255020,
},
["Ceinture en suédine bleue"] = {
1255021,
},
["Brassards ouvragés en cuir"] = {
1255022,
},
["Épaulières corrompues en cuir"] = {
1255023,
},
["Armure en suédine bleue"] = {
1255024,
},
["Couronne ouvragée en cuir"] = {
1255025,
},
["Épaulières en suédine bleue"] = {
1255026,
},
["Gantelets ouvragés en cuir"] = {
1255027,
},
["Bottes corrompues en cuir"] = {
1255028,
},
["Pantalon en suédine bleue"] = {
1255029,
},
["Armure ouvragée en cuir"] = {
1255030,
},
["Sangle de soigneur en cuir"] = {
1255031,
},
["Sangle de mande-ciel en cuir"] = {
1255032,
},
["Sangle de garde en cuir"] = {
1255033,
},
["Sangle de furtivité en cuir"] = {
1255034,
},
["Sangle de rôdeur en cuir"] = {
1255035,
},
["Gantelets de soigneur en cuir"] = {
1255036,
},
["Gantelets de mande-ciel en cuir"] = {
1255037,
},
["Gantelets de garde en cuir"] = {
1255038,
},
["Gantelets de furtivité en cuir"] = {
1255039,
},
["Gantelets de rôdeur en cuir"] = {
1255040,
},
["Gants en suédine bleue"] = {
1255041,
},
["Bottes ouvragées en cuir"] = {
1255042,
},
["Bottes de soigneur en cuir"] = {
1255043,
},
["Bottes de mande-ciel en cuir"] = {
1255044,
},
["Bottes de garde en cuir"] = {
1255045,
},
["Bottes de furtivité en cuir"] = {
1255046,
},
["Bottes de rôdeur en cuir"] = {
1255047,
},
["Chaussures en suédine bleue"] = {
1255048,
},
["Ceinture ouvragée en cuir"] = {
1255049,
},
["Brassards de soigneur en cuir"] = {
1255050,
},
["Brassards de mande-ciel en cuir"] = {
1255051,
},
["Brassards de garde en cuir"] = {
1255052,
},
["Brassards de furtivité en cuir"] = {
1255053,
},
["Brassards de rôdeur en cuir"] = {
1255054,
},
["Épaulières de soigneur en cuir"] = {
1255055,
},
["Épaulières de mande-ciel en cuir"] = {
1255056,
},
["Épaulières de garde en cuir"] = {
1255057,
},
["Épaulières de furtivité en cuir"] = {
1255058,
},
["Épaulières de rôdeur en cuir"] = {
1255059,
},
["Chaussures de soigneur en cuir"] = {
1255060,
},
["Chaussures de mande-ciel en cuir"] = {
1255061,
},
["Chaussures de garde en cuir"] = {
1255062,
},
["Chaussures de furtivité en cuir"] = {
1255063,
},
["Chaussures de rôdeur en cuir"] = {
1255064,
},
["Gants de soigneur en cuir"] = {
1255065,
},
["Gants de mande-ciel en cuir"] = {
1255066,
},
["Gants d’escarmouche en cuir"] = {
1255067,
},
["Gants de garde en cuir"] = {
1255068,
},
["Gants de traqueur en cuir"] = {
1255069,
},
["Gants de furtivité en cuir"] = {
1255070,
},
["Gants de rôdeur en cuir"] = {
1255071,
},
["Ceinture de soigneur en cuir"] = {
1255075,
},
["Ceinture de mande-ciel en cuir"] = {
1255076,
},
["Ceinture d’escarmouche en cuir"] = {
1255077,
},
["Ceinture de garde en cuir"] = {
1255078,
},
["Ceinture de traqueur en cuir"] = {
1255079,
},
["Ceinture de furtivité en cuir"] = {
1255080,
},
["Ceinture de rôdeur en cuir"] = {
1255081,
},
["Jambières de sagesse en cuir"] = {
1255082,
},
["Kilt de chevaucheur de tempête en cuir"] = {
1255083,
},
["Jambières totémiques en cuir"] = {
1255084,
},
["Kilt de défenseur en cuir"] = {
1255085,
},
["Garde-jambes de trappeur en cuir"] = {
1255086,
},
["Garde-jambes de bagarreur en cuir"] = {
1255087,
},
["Casque de sagesse en cuir"] = {
1255088,
},
["Casque de chevaucheur de tempête en cuir"] = {
1255089,
},
["Casque totémique en cuir"] = {
1255090,
},
["Casque de défenseur en cuir"] = {
1255091,
},
["Casque de trappeur en cuir"] = {
1255092,
},
["Casque de bagarreur en cuir"] = {
1255093,
},
["Tunique de sagesse en cuir"] = {
1255097,
},
["Tunique de chevaucheur de tempête en cuir"] = {
1255098,
},
["Tunique totémique en cuir"] = {
1255099,
},
["Tunique de défenseur en cuir"] = {
1255100,
},
["Tunique de trappeur en cuir"] = {
1255101,
},
["Tunique de bagarreur en cuir"] = {
1255102,
},
["Bottes d’homme des collines en cuir"] = {
1255103,
},
["Chaperon de sagesse en cuir"] = {
1255104,
},
["Chaperon de chevaucheur de tempête en cuir"] = {
1255105,
},
["Chaperon totémique en cuir"] = {
1255106,
},
["Chaperon de défenseur en cuir"] = {
1255107,
},
["Chaperon de trappeur en cuir"] = {
1255108,
},
["Chaperon de bagarreur en cuir"] = {
1255109,
},
["Pantalon de sagesse en cuir"] = {
1255110,
},
["Pantalon de chevaucheur de tempête en cuir"] = {
1255111,
},
["Pantalon totémique en cuir"] = {
1255112,
},
["Pantalon de défenseur en cuir"] = {
1255113,
},
["Pantalon de trappeur en cuir"] = {
1255114,
},
["Pantalon de bagarreur en cuir"] = {
1255115,
},
["Bottes de sagesse en cuir"] = {
1255116,
},
["Bottes de chevaucheur de tempête en cuir"] = {
1255117,
},
["Bottes totémiques en cuir"] = {
1255118,
},
["Bottes de défenseur en cuir"] = {
1255119,
},
["Bottes de trappeur en cuir"] = {
1255120,
},
["Bottes de bagarreur en cuir"] = {
1255121,
},
["Renfort d’armure moyen énergique"] = {
1255123,
},
["Renfort d’armure moyen mystique"] = {
1255124,
},
["Gants de sagesse en cuir"] = {
1255125,
},
["Gants de chevaucheur de tempête en cuir"] = {
1255126,
},
["Gants totémiques en cuir"] = {
1255127,
},
["Gants de défenseur en cuir"] = {
1255128,
},
["Gants de trappeur en cuir"] = {
1255129,
},
["Gants de bagarreur en cuir"] = {
1255130,
},
["Armure de sagesse en cuir"] = {
1255131,
},
["Armure de chevaucheur de tempête en cuir"] = {
1255132,
},
["Armure totémique en cuir"] = {
1255133,
},
["Armure de défenseur en cuir"] = {
1255134,
},
["Armure de trappeur en cuir"] = {
1255135,
},
["Armure de bagarreur en cuir"] = {
1255136,
},
["Ceinture de sagesse en cuir"] = {
1255137,
},
["Ceinture de chevaucheur de tempête en cuir"] = {
1255138,
},
["Ceinture totémique en cuir"] = {
1255139,
},
["Ceinture de défenseur en cuir"] = {
1255140,
},
["Ceinture de trappeur en cuir"] = {
1255141,
},
["Ceinture de bagarreur en cuir"] = {
1255142,
},
["Bottes lueur-de-lune"] = {
1255143,
},
["Chaussures en écailles de Murloc"] = {
1255144,
},
["Bottes noires en cuir"] = {
1255145,
},
["Mules de dragonnet noir"] = {
1255146,
},
["Ragoût purificateur"] = {
1255241,
},
["Source d’irritation auditive"] = {
1255924,
},
["Refroidisseuse"] = {
1255935,
},
["Encabulateur d’imitation morphologique miniature"] = {
1255936,
},
["Invocation de Wimdy"] = {
1256151,
},
["Frapper la voltemouche"] = {
1257010,
},
["Sac de composants en lin"] = {
1257013,
},
["Sac de composants en laine"] = {
1257017,
},
["Écharpe d’arcaniste novice"] = {
1257368,
},
["Écharpe ardente de novice"] = {
1257369,
},
["Bottes immaculées"] = {
1257370,
},
["Bottes soyeuses"] = {
1257371,
},
["Bottes des flammes"] = {
1257372,
},
["Bottes ombreuses"] = {
1257373,
},
["Bottes nacrées"] = {
1257374,
},
["Bottes brillantes"] = {
1257375,
},
["Robe immaculée filigranée"] = {
1257376,
},
["Robe soyeuse filigranée"] = {
1257377,
},
["Robe des flammes filigranée"] = {
1257378,
},
["Robe ombreuse filigranée"] = {
1257379,
},
["Robe nacrée filigranée"] = {
1257380,
},
["Robe brillante filigranée"] = {
1257381,
},
["Gants immaculés"] = {
1257382,
},
["Gants soyeux"] = {
1257383,
},
["Gants des flammes"] = {
1257384,
},
["Gants ombreux"] = {
1257385,
},
["Gants nacrés"] = {
1257386,
},
["Gants brillants"] = {
1257387,
},
["Écharpe immaculée"] = {
1257388,
},
["Écharpe soyeuse"] = {
1257389,
},
["Écharpe des flammes"] = {
1257390,
},
["Écharpe ombreuse"] = {
1257391,
},
["Écharpe nacrée"] = {
1257392,
},
["Écharpe brillante"] = {
1257393,
},
["Jambières immaculées filigranées"] = {
1257394,
},
["Jambières soyeuses filigranées"] = {
1257395,
},
["Jambières des flammes filigranées"] = {
1257396,
},
["Jambières ombreuses filigranées"] = {
1257397,
},
["Jambières nacrées filigranées"] = {
1257398,
},
["Jambières brillantes filigranées"] = {
1257399,
},
["Diadème immaculé"] = {
1257400,
},
["Diadème soyeux"] = {
1257401,
},
["Diadème des flammes"] = {
1257402,
},
["Diadème ombreux"] = {
1257403,
},
["Diadème nacré"] = {
1257404,
},
["Diadème brillant"] = {
1257405,
},
["Robe immaculée"] = {
1257406,
},
["Robe soyeuse"] = {
1257407,
},
["Robe des flammes"] = {
1257408,
},
["Robe ombreuse"] = {
1257409,
},
["Robe nacrée"] = {
1257410,
},
["Robe brillante"] = {
1257411,
},
["Sac de composants en soie"] = {
1257412,
},
["Diadème immaculé filigrané"] = {
1257413,
},
["Diadème soyeux filigrané"] = {
1257414,
},
["Diadème des flammes filigrané"] = {
1257415,
},
["Diadème ombreux filigrané"] = {
1257416,
},
["Diadème nacré filigrané"] = {
1257417,
},
["Diadème brillant filigrané"] = {
1257418,
},
["Jambières immaculées"] = {
1257419,
},
["Jambières soyeuses"] = {
1257420,
},
["Jambières des flammes"] = {
1257421,
},
["Jambières ombreuses"] = {
1257422,
},
["Jambières nacrées"] = {
1257423,
},
["Jambières brillantes"] = {
1257424,
},
["Jambières terrestres"] = {
1257425,
},
["Mules ambrées"] = {
1257426,
},
["Mules écumeuses"] = {
1257427,
},
["Mules embrasées"] = {
1257428,
},
["Mules noires"] = {
1257429,
},
["Mules dorées"] = {
1257430,
},
["Mules radieuses"] = {
1257431,
},
["Mules terrestres en soie"] = {
1257432,
},
["Chaperon terrestre en soie"] = {
1257433,
},
["Gants terrestres en soie"] = {
1257434,
},
["Crispins terrestres en soie"] = {
1257435,
},
["Protège-mains ambrés"] = {
1257436,
},
["Protège-mains écumeux"] = {
1257437,
},
["Protège-mains embrasés"] = {
1257438,
},
["Protège-mains noirs"] = {
1257439,
},
["Protège-mains dorés"] = {
1257440,
},
["Protège-mains radieux"] = {
1257441,
},
["Épaulières terrestres en soie"] = {
1257442,
},
["Sac de composants en tisse-mage"] = {
1257443,
},
["Corde ambrée"] = {
1257444,
},
["Corde écumeuse"] = {
1257445,
},
["Corde embrasée"] = {
1257446,
},
["Corde noire"] = {
1257447,
},
["Corde dorée"] = {
1257448,
},
["Corde radieuse"] = {
1257449,
},
["Épaulières d’or-du-Néant"] = {
1257450,
},
["Épaulières d’écume-du-Néant"] = {
1257451,
},
["Épaulières de flamme-du-Néant"] = {
1257452,
},
["Épaulières de perle-du-Néant"] = {
1257453,
},
["Épaulières d’éclat-du-Néant"] = {
1257454,
},
["Épaulières de lumière-du-Néant"] = {
1257455,
},
["Crispins d’or-du-Néant"] = {
1257456,
},
["Crispins d’écume-du-Néant"] = {
1257457,
},
["Crispins de flamme-du-Néant"] = {
1257458,
},
["Crispins de perle-du-Néant"] = {
1257459,
},
["Crispins d’éclat-du-Néant"] = {
1257460,
},
["Crispins de lumière-du-Néant"] = {
1257461,
},
["Corde en tisse-fantôme"] = {
1257462,
},
["Gants en tisse-terrestre"] = {
1257463,
},
["Corde en tisse-terrestre"] = {
1257464,
},
["Sac de composants en étoffe runique"] = {
1257465,
},
["Corde cintrée ambrée"] = {
1257466,
},
["Corde cintrée écumeuse"] = {
1257467,
},
["Corde cintrée embrasée"] = {
1257468,
},
["Corde cintrée noire"] = {
1257469,
},
["Corde cintrée dorée"] = {
1257470,
},
["Corde cintrée radieuse"] = {
1257471,
},
["Bottes en tisse-terrestre"] = {
1257472,
},
["Gants ambrés"] = {
1257473,
},
["Gants écumeux"] = {
1257474,
},
["Gants embrasés"] = {
1257475,
},
["Gants noirs"] = {
1257476,
},
["Gants dorés"] = {
1257477,
},
["Gants radieux"] = {
1257478,
},
["Sandales ambrées"] = {
1257479,
},
["Sandales écumeuses"] = {
1257480,
},
["Sandales embrasées"] = {
1257481,
},
["Sandales noires"] = {
1257482,
},
["Sandales dorées"] = {
1257483,
},
["Sandales radieuses"] = {
1257484,
},
["Mantelet en tisse-terrestre"] = {
1257485,
},
["Gilet en tisse-terrestre"] = {
1257486,
},
["Crispins en étoffe runique"] = {
1257487,
},
["Jambières en tisse-terrestre"] = {
1257488,
},
["Mantelet en tisse-fantôme"] = {
1257489,
},
["Bottes en tisse-fantôme"] = {
1257490,
},
["Crispins en tisse-terrestre"] = {
1257491,
},
["Sac de composants en étoffe lunaire"] = {
1257492,
},
["Chaperon en tisse-fantôme"] = {
1257493,
},
["Couronne en tisse-terrestre"] = {
1257494,
},
["Sac de composants sans fond"] = {
1257495,
},
["Prendre un échantillon d’eau"] = {
1258773,
},
["Nécromancie"] = {
1258812,
1302108,
},
["Poser les explosifs"] = {
1258822,
},
["Imprégnation de vent"] = {
1259231,
},
["Anti-venin efficace"] = {
1259326,
1259341,
},
["Cataplasme simple"] = {
1259330,
},
["Cataplasme rusé"] = {
1259332,
1259343,
},
["Cataplasme excellent"] = {
1259333,
1259344,
},
["Cataplasme puissant"] = {
1259334,
1259345,
},
["Garrot en laine"] = {
1259335,
},
["Garrot en cuir"] = {
1259336,
1259348,
},
["Garrot chirurgical"] = {
1259337,
1259349,
},
["Création de bâton en draenéthyste"] = {
1259904,
},
["Dissipation de la malédiction"] = {
1260031,
},
["Réanimation de khan"] = {
1261692,
},
["Jardin de pierres"] = {
1262975,
1307386,
},
["Festin de Macaron"] = {
1262978,
1307257,
},
["Serre"] = {
1262980,
1307248,
},
["Établi de trappeur"] = {
1262982,
1307397,
},
["Râtelier de pêche"] = {
1262990,
1307247,
},
["Étude des toxines"] = {
1262996,
1307396,
},
["Hutte de pêche"] = {
1262998,
1307246,
},
["Laboratoire de médecin de peste"] = {
1263001,
1307265,
},
["Fermenteur"] = {
1263005,
1307242,
},
["Râtelier de tannage"] = {
1263031,
1307395,
},
["Rouet"] = {
1263032,
1307393,
},
["Robot réparateur"] = {
1263034,
1307385,
},
["Récupérateur arcanique"] = {
1263056,
1307223,
},
["Four en fer"] = {
1263067,
1307226,
},
["Hybrideur de graines"] = {
1263070,
1307387,
},
["Fonderie en fusion"] = {
1263071,
1307264,
},
["Forge magistrale"] = {
1263073,
1307261,
},
["Laboratoire d’alchimie"] = {
1263078,
1307172,
},
["Machine à coudre"] = {
1263079,
1307391,
},
["Métier à tisser"] = {
1263080,
1307255,
},
["Forge arcanique"] = {
1263082,
1307176,
},
["Établi d’anarchiste"] = {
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
["Dissipation du rituel raté"] = {
1263770,
},
["Dissipation de barrière"] = {
1264887,
},
["Appât du chapeau de pêche"] = {
1265220,
},
["Cuissarde de pêche des grands fonds"] = {
1265304,
},
["Puissance des anciens"] = {
1318159,
},
["Extinction d’Astrebois"] = {
1265776,
},
["Création de bouquet"] = {
1265886,
},
["Restauration de la page du journal"] = {
1266339,
},
["Languette SUR-T"] = {
1266893,
},
["Dynamite SUR-T"] = {
1266905,
1269155,
},
["Bombe en cuivre SUR-T"] = {
1266906,
1269161,
},
["Emballage Ev-Lan"] = {
1266907,
},
["Bombe en cuivre XL Ev-Lan"] = {
1266908,
1269192,
},
["Rembourrage antidérapant SUR-T"] = {
1266909,
},
["Bombe en bronze SUR-T"] = {
1266910,
1269216,
},
["Dynamite géante SUR-T"] = {
1266911,
1269264,
},
["Cloche SUR-T"] = {
1266912,
},
["Mouton de sécurité"] = {
1266913,
1269265,
},
["Mèche ignifugée Ev-Lan"] = {
1266914,
},
["Mortier en bronze Ev-Lan"] = {
1266915,
1269268,
},
["Grenade Ev-Lan"] = {
1266916,
1269270,
},
["Coque SUR-T"] = {
1266917,
},
["Bombe SUR-T"] = {
1266918,
1269272,
},
["Cape d’urgence de terrain"] = {
1266919,
},
["Porte-créature compact"] = {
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
["Parachute jetable SUR-T"] = {
1266923,
},
["Couteau de l’armée gnome"] = {
1266924,
},
["Plumerang"] = {
1266925,
1271485,
},
["Tube SUR-T"] = {
1266926,
},
["Dynamite futée SUR-T"] = {
1266927,
1269282,
},
["Obus Ev-Lan"] = {
1266928,
},
["Grenade en thorium Ev-Lan"] = {
1266929,
1269330,
},
["Bombe ténébreuse Ev-Lan"] = {
1266930,
1269334,
},
["Bombe de mana Ev-Lan"] = {
1266931,
1269337,
},
["Transporteur de terrain Ev-Lan vers Gadgetzan"] = {
1266932,
},
["Déchiqueteur d’urgence SUR-T – Long-Guet"] = {
1266933,
},
["Transporteur de terrain SUR-VLAN vers le mont Hyjal"] = {
1266934,
},
["Batterie rechargeable super sûre"] = {
1266935,
1270940,
},
["Transporteur dimensionnel vers le mont Hyjal"] = {
1266936,
},
["Pouletisateur gnome"] = {
1266937,
},
["Planeur gobelin ultraléger"] = {
1266938,
},
["Machine météorologique gnome"] = {
1266939,
},
["Camoufleur 52"] = {
1266940,
},
["Nitro-survolteurs SUR-T"] = {
1266941,
},
["Piston magnétique Ev-Lan"] = {
1266942,
},
["Téléporteur SUR-T"] = {
1266943,
},
["Transporteur du mont Hyjal"] = {
1269339,
},
["Ragoût d’Hyjal de Ketharas"] = {
1269354,
},
["Ranger la plume"] = {
1269577,
1269580,
},
["Falsifier le reçu de livraison"] = {
1269600,
},
["Échantillon d’eau"] = {
1269692,
1276954,
1277050,
1277112,
},
["Ruse de changeforme"] = {
1270470,
},
["Charge enflammée"] = {
1270478,
},
["Peau encore plus épaisse"] = {
1270490,
},
["Affinité totémique"] = {
1270492,
},
["Biscuit en forme de bestiole"] = {
1270632,
},
["Soufflé de Mur-Céleste"] = {
1270633,
},
["Bouchées à la chair de pinces"] = {
1270635,
},
["Pouletisateur"] = {
1270941,
},
["(DNT) Linken' Boots of Iron"] = {
1289404,
},
["Vol fluide"] = {
1271049,
},
["Apprivoiser un vuldrène"] = {
1271103,
},
["Champ de camouflage"] = {
1271266,
},
["Falsifier la commission d’artisan"] = {
1271421,
},
["Falsifier le certificat de compagnonnage"] = {
1271422,
},
["Falsifier le certificat d’expertise"] = {
1271423,
},
["Ragoût copieux"] = {
1273312,
},
["Cheval squelette vert"] = {
1277329,
},
["Cheval squelette sombre"] = {
1277330,
},
["Cheval squelette violet"] = {
1277336,
},
["Enfouissement"] = {
1277874,
},
["Dissipation de protection"] = {
1279523,
},
["Apprivoiser un clampant"] = {
1280003,
},
["Apprivoiser un trotteur des trombes"] = {
1280046,
},
["Filet à renard"] = {
1280481,
},
["Invocation d’un saute-poussière chanteur"] = {
1281641,
},
["Planter les graines"] = {
1282398,
1282736,
1282737,
1282738,
},
["Plaie brûlante"] = {
1282482,
},
["Souffle des vents brûlants"] = {
1282503,
},
["Placer la charge"] = {
1282576,
},
["Déverrouiller le coffre"] = {
1282662,
},
["Sert de la viande"] = {
1282775,
},
["Rituel de purification"] = {
1282953,
},
["Capturer un esclave du Crépuscule"] = {
1283133,
},
["Feu de camp de compagnon"] = {
1283400,
1307252,
},
["Invocation d’Uber Diablo"] = {
1283932,
},
["Saupoudrer la mixture"] = {
1284035,
1284701,
},
["Mod Speed 05"] = {
1284734,
},
["Trotteur des trombes empyréen rapide"] = {
1286011,
},
["Trotteur des trombes régalien rapide"] = {
1286021,
},
["Trotteur des trombes tempêtueux rapide"] = {
1286022,
},
["Trotteur des trombes empyréen"] = {
1286024,
},
["Trotteur des trombes régalien"] = {
1286025,
},
["Trotteur des trombes tempêtueux"] = {
1286026,
},
["Invocation d’un louveteau neigeux"] = {
1286629,
},
["Dispositif de déploiement de bannière centaure"] = {
1286792,
},
["Pédale en forme de sabot"] = {
1286796,
1286814,
},
["Déployer la bannière centaure"] = {
1286800,
},
["Récupérer de l’eau des sources chaudes"] = {
1286953,
},
["Lancer des graines enchantées"] = {
1287099,
},
["Placement de bougie"] = {
1287321,
},
["Placer le paquet de cerf sacré"] = {
1287327,
},
["Puissance dérobée"] = {
1287561,
1318002,
1318003,
1318004,
},
["Singeries"] = {
1287571,
},
["Autorité"] = {
1287704,
1317999,
1318000,
1318001,
},
["Œil de la bête"] = {
1287840,
},
["Bastion de tyrannie"] = {
1287842,
},
["Balise de lumière lunaire"] = {
1287963,
},
["Panneau d’artisanat orc"] = {
1288237,
},
["Panneau d’artisanat nain"] = {
1288261,
},
["Ajouter une enseigne"] = {
1288298,
},
["Signer le formulaire"] = {
1288322,
},
["Utiliser le certificat"] = {
1289195,
1289196,
1289197,
1289198,
1289199,
1289200,
},
["Empennage de tas de bois"] = {
1289210,
},
["Lance transperçante de fortune"] = {
1289248,
},
["Ensemble : atours de magistère shen’dorei"] = {
1289402,
},
["Ensemble : atours de garde-paix shen’dorei"] = {
1289407,
},
["Ensemble : atours d’augure céleste shen’dorei"] = {
1289417,
},
["Ensemble : atours de zélote al’aketh"] = {
1289419,
},
["Trousse de dessin de la Ligue des explorateurs"] = {
1289422,
},
["Appel des hauts-trotteurs"] = {
1289490,
},
["Don du galop"] = {
1289654,
},
["Saper la puissance"] = {
1289714,
},
["Taper un brochepâle"] = {
1289718,
},
["Réparation et recharge du pylône"] = {
1289727,
},
["Lame fantasmatique"] = {
1289866,
},
["Invocation d’un enfant de By’zaali"] = {
1290131,
},
["Appliquer un bandage"] = {
1290242,
},
["Rations de fer des îles des Sombrelances"] = {
1290859,
},
["Rations de campagne des îles des Sombrelances"] = {
1290860,
},
["Rations enrichies des îles des Sombrelances"] = {
1290861,
},
["Réduction de temps de recharge de Puissance fluctuante"] = {
1291059,
},
["Rage d’Enrager augmentée"] = {
1291060,
},
["Durée d’Essaim d’insectes augmentée"] = {
1291061,
},
["Réduction de temps de recharge de Prompte guérison"] = {
1291075,
1306488,
},
["Coût de Vague de soins réduit"] = {
1291076,
},
["Durée d’Horion de flamme augmentée"] = {
1291077,
},
["Activation d’Arme du Maelström par Éclair"] = {
1291078,
},
["Réduction de temps de recharge de Jugement rapide"] = {
1291083,
},
["Dégâts de Jugement augmentés"] = {
1291086,
},
["Réduction du coût en mana de Lumière sacrée"] = {
1291089,
},
["Sigmoïde de dégâts"] = {
1291097,
},
["Analyse des faiblesses"] = {
1291101,
},
["Stabilisation"] = {
1291105,
},
["Feu de camp de spécialiste"] = {
1291341,
1307237,
},
["Recycler l’objet"] = {
1293242,
},
["Collecte de toxine"] = {
1291549,
},
["Incandescence"] = {
1291568,
},
["Rot enflammé"] = {
1291686,
},
["Sporidie toxique"] = {
1291698,
},
["Moins 25 % à la vitesse de déplacement"] = {
1291748,
},
["Vitesse de Nage – 33 %"] = {
1291749,
},
["Échapper à l’immobilisation"] = {
1291758,
},
["Seau de Skum"] = {
1291782,
},
["Découpe"] = {
1291896,
},
["Plaqué or"] = {
1291906,
},
["Improved Smelting 01"] = {
1291915,
},
["Distraction et vol à la tire améliorés – 1"] = {
1291987,
},
["Chair attendrie"] = {
1292008,
},
["Bâton de la marche de l’Ouest"] = {
1292011,
},
["Sac d’ossements blanchis de démoniste"] = {
1292052,
},
["Seigneurie du donjon d’Ombrecroc"] = {
1292121,
},
["Pomme de pin visqueuse"] = {
1292139,
},
["Stealth Detection 05"] = {
1292149,
},
["Safe Fall 05"] = {
1292150,
},
["Voile funèbre"] = {
1292160,
},
["Resist Silence 04"] = {
1292222,
},
["Fléau des Worgens"] = {
1292252,
},
["Resist Disorient 07"] = {
1292268,
},
["Préparer un poisson"] = {
1292332,
},
["Sentinelle du sommet"] = {
1292497,
},
["Protection ancestrale"] = {
1292532,
},
["Réduire la durée d’effets – ralentissement/immobilisation 10"] = {
1292546,
},
["Resist Fear 04"] = {
1292574,
},
["Furtivité nocturne"] = {
1292575,
},
["Lockpicking 04"] = {
1292581,
},
["Collecte de dettes"] = {
1292594,
},
["Perforation cardiaque"] = {
1292647,
},
["Resist Sleep 05"] = {
1292652,
},
["Carapace d’épines"] = {
1292670,
},
["Œil de Murloc maudit"] = {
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
["Souvenir de la brume"] = {
1292804,
},
["Chausses de gardien du bosquet"] = {
1292920,
},
["Poignes de gardien du bosquet"] = {
1292921,
},
["Protège-épaules de gardien du bosquet"] = {
1292923,
},
["Croquenots de gardien du bosquet"] = {
1292924,
},
["Kilt de gardien du bosquet"] = {
1292925,
},
["Mitaines de gardien du bosquet"] = {
1292926,
},
["Mantelet de gardien du bosquet"] = {
1292927,
},
["Sandales de gardien du bosquet"] = {
1292928,
},
["Garde-jambes de gardien du bosquet"] = {
1292929,
},
["Garde-mains de gardien du bosquet"] = {
1292930,
},
["Espauliers de gardien du bosquet"] = {
1292931,
},
["Bottes de gardien du bosquet"] = {
1292932,
},
["Jambières de gardien du bosquet"] = {
1292933,
},
["Gantelets de gardien du bosquet"] = {
1292934,
},
["Spallières de gardien du bosquet"] = {
1292935,
},
["Bottines de gardien du bosquet"] = {
1292936,
},
["Garde-jambes de traqueur sauvage"] = {
1292937,
},
["Gantelets de traqueur sauvage"] = {
1292938,
},
["Spallières de traqueur sauvage"] = {
1292939,
},
["Grèves de traqueur sauvage"] = {
1292940,
},
["Pantalon de fuse-mana"] = {
1292941,
},
["Gants de fuse-mana"] = {
1292942,
},
["Mantelet de fuse-mana"] = {
1292943,
},
["Bottes de fuse-mana"] = {
1292944,
},
["Jambières de la justice"] = {
1292945,
},
["Gantelets de la justice"] = {
1292946,
},
["Spallières de la justice"] = {
1292947,
},
["Grèves de la justice"] = {
1292948,
},
["Cuissards de la justice"] = {
1292949,
},
["Gants de la justice"] = {
1292950,
},
["Épaulettes de la justice"] = {
1292951,
},
["Bottines de la justice"] = {
1292952,
},
["Garde-jambes de la justice"] = {
1292953,
},
["Garde-mains de la justice"] = {
1292954,
},
["Espauliers de la justice"] = {
1292955,
},
["Solerets de la justice"] = {
1292956,
},
["Pantalon de conviction"] = {
1292957,
},
["Gants de conviction"] = {
1292958,
},
["Mantelet de conviction"] = {
1292959,
},
["Bottines de conviction"] = {
1292960,
},
["Jambières de conviction"] = {
1292961,
},
["Garde-mains de conviction"] = {
1292962,
},
["Espauliers de conviction"] = {
1292963,
},
["Bottes de conviction"] = {
1292964,
},
["Pantalon sombrepoint"] = {
1292965,
},
["Gants sombrepoint"] = {
1292966,
},
["Spallières sombrepoint"] = {
1292967,
},
["Bottes sombrepoint"] = {
1292968,
},
["Jambières de mande-esprit"] = {
1292969,
},
["Poignes de mande-esprit"] = {
1292970,
},
["Spallières de mande-esprit"] = {
1292971,
},
["Bottines de mande-esprit"] = {
1292972,
},
["Pantalon de mande-esprit"] = {
1292973,
},
["Gantelets de mande-esprit"] = {
1292974,
},
["Épaulettes de mande-esprit"] = {
1292975,
},
["Grèves de mande-esprit"] = {
1292976,
},
["Jambières cœur-de-démon"] = {
1292977,
},
["Gants cœur-de-démon"] = {
1292978,
},
["Spallières cœur-de-démon"] = {
1292979,
},
["Bottes cœur-de-démon"] = {
1292980,
},
["Cuissards de gloire"] = {
1292981,
},
["Gantelets de gloire"] = {
1292982,
},
["Épaulières de gloire"] = {
1292983,
},
["Grèves de gloire"] = {
1292984,
},
["Garde-jambes de gloire"] = {
1292985,
},
["Garde-mains de gloire"] = {
1292986,
},
["Espauliers de gloire"] = {
1292987,
},
["Solerets de gloire"] = {
1292988,
},
["Sagesse de l’archimagistère"] = {
1292997,
},
["Déversement noir"] = {
1293003,
},
["Stealth 05"] = {
1293068,
},
["Camouflage – 10"] = {
1293069,
},
["Batterie 9-60"] = {
1293085,
1293088,
},
["Fleur d’épines"] = {
1293183,
},
["Anneau d’Agamaggan"] = {
1293199,
},
["Sinistre fétiche"] = {
1293306,
},
["Appât à Ghansurok"] = {
1293329,
},
["Thorncurse - Add Nature Dam - Weap 02"] = {
1293331,
},
["Durabilité de gardien"] = {
1293342,
},
["Purifier le cœur"] = {
1293359,
},
["Torture"] = {
1293433,
},
["Méthode douce... mais ferme"] = {
1293482,
},
["Invocation d’un chien de chasse"] = {
1293501,
},
["Débroussaillant"] = {
1293518,
1293568,
},
["Vindicte écarlate"] = {
1293539,
},
["Ressuscitation améliorée"] = {
1293540,
},
["Interruption réduite au lancement de Soins rapides"] = {
1293542,
},
["Chances de critique d’Éclair lumineux augmentées"] = {
1293544,
},
["Flacon de justesse naturelle"] = {
1293559,
1293740,
1293743,
},
["Flacon d’agression naturelle"] = {
1293560,
1293741,
},
["Flacon de précision naturelle"] = {
1293561,
1293742,
},
["Flacon de rapidité naturelle"] = {
1293562,
},
["Targe de douleur vagabonde"] = {
1293701,
},
["Tranchesort"] = {
1293714,
},
["Poings du pourceau"] = {
1293783,
},
["Fendoir sacré"] = {
1293787,
},
["Tonique de purification peau-d’écorce"] = {
1293800,
},
["Cosse en éveil"] = {
1293805,
},
["Chevalière de férocité de la gardienne"] = {
1293806,
},
["Chevalière de brillance de la gardienne"] = {
1293807,
},
["Chevalière de prudence de la gardienne"] = {
1293808,
},
["Chevalière de récupération de la gardienne"] = {
1293809,
},
["Reduce Mechanic Duration - Snare/Root 07"] = {
1293819,
},
["Soldat de plomb"] = {
1293820,
},
["Flèche plumevive"] = {
1293849,
},
["Munitions de frappe rapide"] = {
1293850,
},
["Pendule du destin"] = {
1293881,
},
["Consommation des énergies gangrenées"] = {
1293986,
},
["Confiture patte-douce"] = {
1294014,
},
["Dynamisation"] = {
1294025,
},
["Enchantement de gants (Griffe du lotus)"] = {
1294054,
},
["Obsidienne blanche"] = {
1294055,
},
["Défenseur peau-d’écorce"] = {
1294063,
1318514,
},
["Sentinelle de roche"] = {
1294064,
},
["Aspects funestes"] = {
1294234,
},
["Garde de Zum’rah"] = {
1294255,
},
["Cache-sabots de centaure"] = {
1294289,
},
["Exécution farraki"] = {
1294339,
},
["Rage de Sul’thraze"] = {
1294430,
},
["Électricité statique"] = {
1294477,
},
["Incinérateur"] = {
1294530,
},
["Dernier souffle de Theka"] = {
1294617,
},
["Rose des sables"] = {
1294646,
},
["Stimulation personnelle 88 (proc)"] = {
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
["Sésame appliqué"] = {
1294877,
1294909,
1294911,
1294913,
},
["Sabre-de-l’aube rayé"] = {
1294897,
},
["Sabre givreffroi"] = {
1294939,
},
["Fléau des serpents"] = {
1295039,
},
["Gueule de Min’loth"] = {
1295064,
},
["Cœur des primitifs"] = {
1295233,
},
["Bottes détrempées"] = {
1295267,
},
["Prototype de sculpte-chemin"] = {
1295270,
},
["Robot de livraison de Long-Guet"] = {
1295271,
},
["Bipeur de prêtre parachutiste"] = {
1295272,
1318317,
},
["Souvenirs de combat"] = {
1295298,
},
["Cheval de guerre squelette ocre"] = {
1295387,
},
["Bougie de protection"] = {
1295608,
},
["Émanations du marécage des rives Claires"] = {
1295639,
},
["Trotteur des trombes ombreux"] = {
1295678,
},
["Trotteur des trombes ombreux rapide"] = {
1295683,
},
["Tonique de Tessa"] = {
1295688,
},
["Imprégnation de flamme inférieure"] = {
1295720,
},
["Rocher de Bolder’ok"] = {
1295736,
},
["Invocation d’une poule sauvage"] = {
1295738,
},
["Ragoût de fruits de mer saumâtre"] = {
1295805,
},
["Bonne vieille viande de brochepâle"] = {
1295834,
},
["[DNT] Test Item Internal Only"] = {
1295904,
},
["Familier rat"] = {
1296202,
},
["Imprégnation de couteau gelé"] = {
1296225,
},
["Entraînement décuplé"] = {
1296317,
1296347,
1296348,
1296349,
1296350,
1296351,
1296353,
1296354,
},
["Lichemort"] = {
1296564,
},
["Odeur irrésistible"] = {
1296664,
},
["Maladresse enflammée"] = {
1296730,
},
["Œil d’influence"] = {
1297085,
},
["Protection en queue de renard"] = {
1297109,
},
["Gants de crache-venin"] = {
1297120,
},
["Corde de crache-venin"] = {
1297121,
},
["Souliers de crache-venin"] = {
1297122,
},
["Gants de couve-colonie"] = {
1297123,
},
["Corde de couve-colonie"] = {
1297124,
},
["Souliers de couve-colonie"] = {
1297125,
},
["Griffes de cloque-bilieuse"] = {
1297126,
},
["Ceinturon de cloque-bilieuse"] = {
1297127,
},
["Bottes de cloque-bilieuse"] = {
1297128,
},
["Griffes de saccage-essaim"] = {
1297129,
},
["Ceinturon de saccage-essaim"] = {
1297130,
},
["Bottes de saccage-essaim"] = {
1297131,
},
["Agrippeurs de tripécaille"] = {
1297132,
},
["Ceinture de tripécaille"] = {
1297133,
},
["Bottines de tripécaille"] = {
1297134,
},
["Agrippeurs de garde-couvée"] = {
1297135,
},
["Ceinture de garde-couvée"] = {
1297136,
},
["Bottines de garde-couvée"] = {
1297137,
},
["Poignes de sangtaille"] = {
1297138,
},
["Support de sangtaille"] = {
1297139,
},
["Croquenots de sangtaille"] = {
1297140,
},
["Poignes de couverain"] = {
1297141,
},
["Support de couverain"] = {
1297142,
},
["Croquenots de couverain"] = {
1297143,
},
["Lance reforgée"] = {
1297357,
},
["Purification rituelle"] = {
1297370,
},
["Increased Fist Weapons 01"] = {
1297442,
},
["Boisson d’agent de terrain"] = {
1297448,
},
["Resist Charm 06"] = {
1297455,
},
["Invocation de gelée nerveuse"] = {
1297608,
},
["Puissance recyclée"] = {
1297671,
},
["Uniforme du Syndicat"] = {
1297705,
},
["Souffle-hélice"] = {
1297762,
},
["Conscience magique"] = {
1297774,
},
["Poil-de-pin"] = {
1297910,
},
["Épaulières de forme-pierre"] = {
1298230,
},
["Agiter la touffe de poils de renard"] = {
1298392,
},
["Trancheuse glacelame"] = {
1298413,
},
["Remplissage de gourde"] = {
1298445,
},
["Kodo blanc"] = {
1298450,
},
["Cheval squelette noir"] = {
1298496,
},
["Essence rétablie"] = {
1298497,
},
["Lame de guerre de Caer Darrow"] = {
1298500,
},
["Decrease Threat All 01"] = {
1298501,
},
["Réduire toute la menace – 02"] = {
1298502,
},
["Réduire toute la menace – 04"] = {
1298505,
},
["Cloche des Barov"] = {
1298508,
},
["Livre des morts"] = {
1298517,
},
["Saupoudrer la mixture raffinée"] = {
1298546,
},
["Éclat de rune explosive"] = {
1298707,
},
["Tir au pigeon"] = {
1312745,
},
["Tous les coups sont permis !"] = {
1299095,
},
["Invocation d’un petit appât amer"] = {
1299341,
},
["Fléau des démons"] = {
1299440,
},
["Éclairs de Ramstein"] = {
1299443,
},
["Mange-cadavres"] = {
1299869,
},
["Kilt de mande-esprit"] = {
1299914,
},
["Gants de mande-esprit"] = {
1299915,
},
["Mantelet de mande-esprit"] = {
1299916,
},
["Bottes de mande-esprit"] = {
1299917,
},
["Résistance aux effets de sommeil – 03"] = {
1300001,
},
["Brûlure du givre"] = {
1300128,
},
["Prise de tête"] = {
1300141,
},
["Matraquer"] = {
1300209,
},
["Force de vie"] = {
1300356,
},
["Gardé"] = {
1300364,
},
["Lunombre"] = {
1300435,
},
["Chute amortie – 08"] = {
1300663,
},
["Acier-rasoir"] = {
1300680,
},
["Avertir Jurgens"] = {
1300739,
1300740,
},
["Âme libératrice"] = {
1300744,
},
["Cœur de la montagne"] = {
1300752,
},
["Sphère des Exaltés"] = {
1300754,
},
["Résistance aux effets de saignement – 10"] = {
1300755,
},
["Embrasement"] = {
1300781,
},
["Abattoir"] = {
1300783,
},
["Grâce des sept"] = {
1300890,
},
["Résistance aux effets de charme – 10"] = {
1300925,
},
["Fureur du Forgebusier"] = {
1301046,
},
["Résistance aux effets de peur – 08"] = {
1301126,
},
["Increased Hit Chance - Ranged - 03"] = {
1301127,
},
["Cocon de métamorphose"] = {
1301167,
1316049,
},
["Vin chatoyant de Lune-d’Argent éternel"] = {
1301195,
},
["Cotte de mailles forge-ciel nuageuse"] = {
1301421,
},
["Garde-poignets forge-ciel nuageux"] = {
1301422,
},
["Gantelets forge-ciel nuageux"] = {
1301423,
},
["Chaîne forge-ciel nuageuse"] = {
1301424,
},
["Garde-jambes forge-ciel nuageux"] = {
1301425,
},
["Grèves forge-ciel nuageuses"] = {
1301426,
},
["Harnais tisse-souffle nuageux"] = {
1301427,
},
["Brassards tisse-souffle nuageux"] = {
1301428,
},
["Gants tisse-souffle nuageux"] = {
1301429,
},
["Ceinture tisse-souffle nuageuse"] = {
1301430,
},
["Chausses tisse-souffle nuageuses"] = {
1301431,
},
["Bottes tisse-souffle nuageuses"] = {
1301432,
},
["Pourpoint mêle-vent nuageux"] = {
1301433,
},
["Garde-bras mêle-vent nuageux"] = {
1301434,
},
["Mitaines mêle-vent nuageuses"] = {
1301435,
},
["Lanière mêle-vent nuageuse"] = {
1301436,
},
["Pantalon mêle-vent nuageux"] = {
1301437,
},
["Bottillons mêle-vent nuageux"] = {
1301438,
},
["Gilet fil-tempête nuageux"] = {
1301439,
},
["Crispins fil-tempête nuageux"] = {
1301440,
},
["Protège-mains fil-tempête nuageux"] = {
1301441,
},
["Corde fil-tempête nuageuse"] = {
1301442,
},
["Jambières fil-tempête nuageuses"] = {
1301443,
},
["Chaussures fil-tempête nuageuses"] = {
1301444,
},
["Cotte de mailles forge-ciel azur"] = {
1301445,
},
["Garde-poignets forge-ciel azur"] = {
1301446,
},
["Gantelets forge-ciel azur"] = {
1301447,
},
["Chaîne forge-ciel azur"] = {
1301448,
},
["Garde-jambes forge-ciel azur"] = {
1301449,
},
["Grèves forge-ciel azur"] = {
1301450,
},
["Harnais tisse-souffle azur"] = {
1301451,
},
["Brassards tisse-souffle azur"] = {
1301452,
},
["Gants tisse-souffle azur"] = {
1301453,
},
["Ceinture tisse-souffle azur"] = {
1301454,
},
["Chausses tisse-souffle azur"] = {
1301455,
},
["Bottes tisse-souffle azur"] = {
1301456,
},
["Pourpoint mêle-vent azur"] = {
1301457,
},
["Garde-bras mêle-vent azur"] = {
1301458,
},
["Mitaines mêle-vent azur"] = {
1301459,
},
["Lanière mêle-vent azur"] = {
1301460,
},
["Pantalon mêle-vent azur"] = {
1301461,
},
["Bottillons mêle-vent azur"] = {
1301462,
},
["Gilet fil-tempête azur"] = {
1301463,
},
["Crispins fil-tempête azur"] = {
1301464,
},
["Protège-mains fil-tempête azur"] = {
1301465,
},
["Corde fil-tempête azur"] = {
1301466,
},
["Jambières fil-tempête azur"] = {
1301468,
},
["Chaussures fil-tempête azur"] = {
1301469,
},
["Heaume forge-ciel nuageux"] = {
1301526,
},
["Espauliers forge-ciel nuageux"] = {
1301527,
},
["Chaperon tisse-souffle nuageux"] = {
1301528,
},
["Spallières tisse-souffle nuageuses"] = {
1301529,
},
["Couvre-chef mêle-vent nuageux"] = {
1301530,
},
["Drapé mêle-vent nuageux"] = {
1301531,
},
["Capuche fil-tempête nuageuse"] = {
1301532,
},
["Épaulettes fil-tempête nuageuses"] = {
1301533,
},
["Heaume forge-ciel azur"] = {
1301534,
},
["Espauliers forge-ciel azur"] = {
1301535,
},
["Chaperon tisse-souffle azur"] = {
1301536,
},
["Spallières tisse-souffle azur"] = {
1301537,
},
["Couvre-chef mêle-vent azur"] = {
1301538,
},
["Drapé mêle-vent azur"] = {
1301539,
},
["Capuche fil-tempête azur"] = {
1301540,
},
["Épaulettes fil-tempête azur"] = {
1301541,
},
["Marche-flammes"] = {
1301625,
},
["Kodo de bât"] = {
1301636,
},
["Lanceur de signal de supplanteur de moissonneur"] = {
1301683,
1302161,
},
["Pipeau de bruyère"] = {
1301707,
1318326,
1318327,
},
["Cargaison de la Conciergerie placée"] = {
1301784,
},
["Transport d’encens fumant"] = {
1301818,
},
["Port de la flamme"] = {
1302112,
},
["Tranche-vague"] = {
1302166,
},
["Gantelets-rasoirs"] = {
1302193,
},
["Invocation d’un louveteau des prairies"] = {
1302196,
},
["Ouvresprit"] = {
1302205,
},
["Imprégnation de frappe"] = {
1302217,
},
["Imprégnation de flammosphère"] = {
1302219,
},
["Imprégnation d’étincelle"] = {
1302227,
},
["Manger"] = {
1302229,
},
["Add Arcane Dam - Weap 02"] = {
1302248,
},
["Fracasse-pierre"] = {
1302279,
},
["Imprégnation de givre"] = {
1302283,
},
["Imprégnation de couteau de glace"] = {
1302284,
},
["Familier grenouille"] = {
1302285,
},
["Réprimande d’élémentaires"] = {
1302301,
},
["Familier chat"] = {
1302303,
},
["Imprégnation de flamme"] = {
1302304,
},
["Imprégnation de torvegivre"] = {
1302305,
},
["Imprégnation de justesse"] = {
1302306,
},
["Imprégnation de vivacité"] = {
1302307,
},
["Imprégnation de lame de mana"] = {
1302308,
},
["Cryo-détonation supérieure"] = {
1302309,
},
["Imprégnation de précision"] = {
1302310,
},
["Imprégnation de flamme supérieure"] = {
1302311,
},
["Imprégnation de givre supérieur"] = {
1302312,
},
["Taillade d’esprit"] = {
1302341,
},
["Feu xorothien"] = {
1302343,
},
["Taille-haies"] = {
1302344,
},
["Distraction et vol à la tire améliorés – 02"] = {
1302345,
},
["Résistance aux effets de peur – 10"] = {
1302346,
},
["Canalisation de mana"] = {
1302348,
},
["Tueur de tréant"] = {
1302354,
},
["Magnétisation"] = {
1302356,
},
["Magie interdite"] = {
1302359,
},
["Protection de l’Eidolon"] = {
1302362,
},
["Dégâts accrus – morts-vivants 01"] = {
1302545,
},
["Bottes grossières en anneaux de cuivre"] = {
1302598,
},
["Sac de composants en cuir léger"] = {
1302604,
},
["Invocation d’un ourson spectral"] = {
1302650,
},
["Ours spectral"] = {
1302661,
},
["Miroir du mirage"] = {
1302833,
},
["Graine de fleur mystique"] = {
1302874,
1317283,
},
["Rations des Bat-le-désert"] = {
1302968,
},
["Kodo lavande"] = {
1303075,
},
["Kodo de la caravane"] = {
1303215,
},
["Brûlure rituelle"] = {
1303304,
},
["Planter une bannière de Forgefer"] = {
1303317,
},
["Répandre l’encens"] = {
1303509,
1310133,
},
["Préparer de l’encens"] = {
1303520,
1310132,
},
["Bannière écarlate"] = {
1303543,
},
["Lancer une pierre de foyer"] = {
1303869,
},
["Déchets gnomes"] = {
1303853,
},
["Dispersion de poussière tombale"] = {
1305116,
},
["Clé du royaume"] = {
1305400,
},
["Grimoire antique de la pierre angulaire"] = {
1305405,
},
["Tromperie"] = {
1305416,
},
["Éclat de l’écaille"] = {
1305424,
},
["Appel de la matrone"] = {
1305732,
},
["Marcheur du bosquet"] = {
1306076,
},
["Ensemble : tenue d’extérieur d’aventurier vétéran"] = {
1306128,
},
["Trame-lune"] = {
1306158,
},
["Marque de voyage"] = {
1306267,
},
["Résistance aux effets de ralentissement/immobilisation – 15"] = {
1306362,
},
["Restauration d’amulette de Mathystra"] = {
1306410,
},
["Amulette de Mathystra"] = {
1306411,
},
["Augmentation de la valeur de blocage de Bouclier sacré"] = {
1306433,
},
["Chances de critique de Vague de soins inférieurs"] = {
1306448,
},
["Chances de réinitialisation de Mutilation de Lacérer"] = {
1306483,
},
["Torche de lumière"] = {
1306520,
},
["Libram inébranlable"] = {
1306521,
},
["Libram d’imprégnation"] = {
1306522,
},
["Totem d’urgence"] = {
1306523,
},
["Idole de rapidité"] = {
1306524,
},
["Idole des ours jumeaux"] = {
1306525,
},
["Corde cintrée de Sylvancienne"] = {
1306526,
},
["Collerette de hors-la-loi"] = {
1306527,
},
["Pantalon de Sylvancienne"] = {
1306528,
},
["Espauliers d’éternité"] = {
1306529,
},
["Garde-poignets de tranquillité"] = {
1306530,
},
["Garde-mains endeuillés"] = {
1306531,
},
["Renfort d’armure en cuir fauve"] = {
1306532,
},
["Lame en bois-de-fer"] = {
1306533,
},
["Hache de défense de la forêt"] = {
1306534,
},
["Vertmartel"] = {
1306535,
},
["Bouclier sempervirent"] = {
1306536,
},
["Solerets en thorium appauvri"] = {
1306537,
},
["Gantelets lourds en thorium"] = {
1306538,
},
["Cuissards en azerothium"] = {
1306539,
},
["Robe de dévastation ardente"] = {
1306540,
},
["Corde imprégnée de mana"] = {
1306541,
},
["Bottes incrustées de givre"] = {
1306542,
},
["Pèlerine gangrenée"] = {
1306543,
},
["Cape de la terre et du ciel"] = {
1306544,
},
["Sac d’âme gangresang"] = {
1306545,
},
["Lunettes d’ultra-précision SUR-T"] = {
1306546,
1307050,
},
["Carabine de précision hyper luxe Mod. XVII"] = {
1306547,
},
["Réduire la durée du type de dissipation – maladie 15"] = {
1306607,
},
["Appeler une sentinelle"] = {
1306608,
},
["Fendoir à pourriture"] = {
1306622,
},
["Ramasser de la neige"] = {
1306628,
},
["Marcheur du bosquet tombé"] = {
1306632,
},
["Efficacité – mana 01"] = {
1306650,
},
["Mycéfleur"] = {
1306672,
},
["Rempart des saisons perdues"] = {
1306676,
},
["Résistance aux effets de peur – 05"] = {
1306680,
},
["Chances de toucher avec la main gauche augmentées – 2"] = {
1306681,
},
["Rumination"] = {
1306682,
},
["Grand heaume du Colosse"] = {
1306686,
1306687,
},
["Instructions"] = {
1306693,
1306695,
},
["Granite vivant"] = {
1306699,
},
["Placer la fiole"] = {
1306700,
},
["Pendentif garde-ciel"] = {
1306759,
},
["Tir tempétueux"] = {
1306765,
},
["Libram du ciel sauvage"] = {
1306786,
},
["Modificateur de chances de coup critique – cible à 06 % de ses points de vie"] = {
1306900,
},
["Croc de l’abandon"] = {
1306905,
},
["Renfort d’armure en cuir sauvage"] = {
1306907,
},
["Marche-givre"] = {
1306908,
},
["Yjn’raathma, épée du jour sans vent"] = {
1306933,
},
["Œil du vieux Sombrerôdeur"] = {
1307014,
},
["Boucle d’échos retentissants"] = {
1307199,
1318328,
},
["Totem du Sous-bosquet"] = {
1307208,
},
["Arrachage d’âme"] = {
1307315,
},
["Masque de parle-fantôme"] = {
1307334,
},
["Idole de la cour sauvage"] = {
1307400,
},
["Pierre de Goaz"] = {
1307423,
1308528,
},
["Racine de ronces"] = {
1307508,
},
["Étoile filante"] = {
1307509,
},
["Volonté de lieur de racines"] = {
1307519,
},
["Ruine-ciel"] = {
1307696,
},
["Harnois de guerre du fardeau"] = {
1307760,
},
["Jappement de l’écaille"] = {
1307792,
},
["Lumière dans l’obscurité"] = {
1307940,
},
["Distraction et vol à la tire améliorés – 3"] = {
1307943,
},
["Jambières sabre-de-nuit"] = {
1308020,
},
["Traque-forêt"] = {
1308022,
},
["Fleur-de-l’aube"] = {
1308023,
},
["Graine d’éternité"] = {
1308118,
},
["Prisme de dualité"] = {
1308128,
},
["Baudrier fantaisiste"] = {
1308178,
},
["Ceinturon à gadgets"] = {
1308179,
},
["Corde cliquetante"] = {
1308180,
},
["Lanière dentelée"] = {
1308182,
},
["Lunettes molles"] = {
1308183,
},
["Lunettes tordues"] = {
1308184,
},
["Lunettes à bouton cassé"] = {
1308185,
},
["Lunettes cabossées"] = {
1308186,
},
["Chair de griffe pourrie malveillante"] = {
1308246,
},
["Don de Cénarius"] = {
1308250,
},
["Invocation d’un écureuil trombenoire"] = {
1308283,
},
["Bottes de neige"] = {
1308351,
1308352,
},
["Création du tome de Dalaran"] = {
1308377,
},
["Scission"] = {
1308463,
},
["Froid cinglant"] = {
1308511,
1308516,
},
["Conseil d’Ursoc"] = {
1308520,
},
["Sagesse d’Ursol"] = {
1308531,
},
["Espauliers des sommets fracassés"] = {
1308764,
},
["Garde-talus"] = {
1308769,
1308770,
},
["Trotteuses d’eau-plate"] = {
1308816,
},
["Épée damnée"] = {
1308843,
},
["Invocation de Sorj Charançon"] = {
1308870,
},
["Purification de poigne-venin"] = {
1308911,
},
["Vigilance maternelle"] = {
1308917,
},
["Totem des anciens"] = {
1308939,
},
["Pique Buriza-Do"] = {
1309005,
},
["Idole d’attirance primitive"] = {
1309062,
},
["Mord-faille"] = {
1309191,
},
["Fièregriffe céruléen"] = {
1309208,
},
["Résistance aux effets de ralentissement/immobilisation – 10"] = {
1309230,
},
["Jambards des flammes grandissantes"] = {
1309241,
},
["Sabre gardien noir"] = {
1309268,
},
["Sabre gardien brun"] = {
1309270,
},
["Sabre gardien gris"] = {
1309271,
},
["Sabre gardien blanc"] = {
1309272,
},
["! muorV"] = {
1309283,
},
["Avatar de la vengeance"] = {
1309318,
},
["Défense gauche d’Umbrinoth"] = {
1309320,
},
["Défense droite d’Umbrinoth"] = {
1309322,
},
["Diablosaure noir"] = {
1309346,
},
["Diablosaure bleu"] = {
1309347,
},
["Diablosaure vert"] = {
1309348,
},
["Diablosaure violet"] = {
1309349,
},
["Diablosaure blanc"] = {
1309350,
},
["Armes réprouvées"] = {
1309369,
},
["Élan druidique noir"] = {
1309377,
},
["Élan druidique blanc"] = {
1309379,
},
["Élan druidique vert"] = {
1309380,
},
["Élan druidique gris"] = {
1309381,
},
["Compagnon fidèle d’aventurier aguerri"] = {
1309405,
},
["Torche du guetteur de nuit"] = {
1309410,
},
["Invocation d’un pachimari"] = {
1309420,
},
["Rage de la terre"] = {
1309422,
},
["Poussin trotteur des trombes"] = {
1309423,
},
["Invocation d’un Furbolg noir"] = {
1309436,
},
["Invocation d’un Furbolg marron"] = {
1309437,
},
["Invocation d’un Furbolg gris"] = {
1309438,
},
["Invocation d’un Furbolg beige"] = {
1309439,
},
["Invocation d’un Furbolg blanc"] = {
1309440,
},
["Étreinte de la tempête"] = {
1309442,
},
["Invocation d’un Ent violet"] = {
1309501,
},
["Invocation d’un Ent rouge"] = {
1309503,
},
["Invocation d’un Ent bleu"] = {
1309504,
},
["Invocation d’un Ent gris"] = {
1309505,
},
["Invocation d’un Ent orange"] = {
1309506,
},
["Invocation d’un Ent jaune"] = {
1309507,
},
["Griffe de porte-marées"] = {
1309539,
},
["Invocation d’un cafard pestiféré"] = {
1309545,
},
["Invocation d’un cafard de Fossoyeuse"] = {
1309546,
},
["Invocation d’un boa de la jungle"] = {
1309547,
},
["Claymore des Deux-Lunes"] = {
1309550,
},
["Sabot-de-flammes brûlant"] = {
1309551,
},
["Puits de vent shen’dorei"] = {
1309618,
},
["Talisman de cassure des flammes"] = {
1315878,
},
["Sacoche de potions"] = {
1309685,
},
["Invocation d’un écureuil terrestre brun"] = {
1309730,
},
["Invocation d’un écureuil terrestre rouge"] = {
1309736,
},
["Invocation d’un lapin marron"] = {
1309752,
},
["Déstabiliser la bête"] = {
1309788,
},
["Vitesse krol’dok"] = {
1310015,
1319423,
1319426,
1319427,
},
["Lame de déboiseur desserrée"] = {
1310168,
},
["Invocation de carabine"] = {
1310181,
},
["Invocation d’un zergling"] = {
1310330,
},
["Invocation d’un panda"] = {
1310331,
},
["Remplissage de la fiole"] = {
1310594,
},
["Voile de Berceau-de-l’Hiver"] = {
1310655,
},
["Sérum sifflant"] = {
1310681,
},
["Vitesse d’Hyjal"] = {
1311895,
},
["Explosion de la forge"] = {
1312176,
},
["Pierre de foyer croulante"] = {
1312670,
},
["Potion de soins restaurée"] = {
1312698,
},
["Potion de mana restaurée"] = {
1312702,
},
["Pain revitalisant"] = {
1312719,
},
["Invocation d’un bébé crocilisque"] = {
1312880,
},
["Fondre la clé"] = {
1313374,
},
["Invocation d’un jeune condor"] = {
1314120,
},
["Flamme de rénovation"] = {
1314412,
},
["Cachet brise-doigts"] = {
1314784,
},
["Piqûre empoisonnée"] = {
1314888,
},
["Bourse à goûter de Zarla"] = {
1315190,
},
["Créer une pierre de foyer écarlate"] = {
1315213,
},
["Mettre à jour les interactions"] = {
1315226,
},
["Invoquer un jeune haut-trotteur"] = {
1315267,
},
["Toucher de la lune"] = {
1315339,
},
["Invoquer un minfernal"] = {
1315451,
},
["Charme"] = {
1315557,
},
["Cri du hurleur"] = {
1330916,
},
["Museau de nez plat porte-bonheur"] = {
1315844,
},
["Os de béhémoth"] = {
1315849,
},
["Rune de perfection"] = {
1315969,
1315971,
1317443,
1317444,
},
["Heurt"] = {
1315972,
},
["Rune de devoir"] = {
1315989,
1315990,
1317441,
1317442,
},
["Sceau d’écumeur"] = {
1316051,
1316052,
},
["Sceau enrichi"] = {
1316053,
1316054,
1318131,
1318132,
},
["Sceau vaudou sombrelance"] = {
1316055,
1316056,
1318124,
1318125,
},
["Sceau porte-bonheur de volontaire"] = {
1316057,
1316058,
1318102,
1318103,
},
["Augmentation de la durée de Repentir"] = {
1316101,
},
["Cheville tranchée"] = {
1316346,
},
["Invocation de mule miniature"] = {
1316778,
},
["Invocation de loup"] = {
1316847,
},
["Sainte grenade"] = {
1317268,
},
["Bénédiction de grenade"] = {
1317269,
},
["Grenade non sanctifiée"] = {
1317270,
},
["Transmutation : légionite"] = {
1317279,
},
["Maître de l’arène"] = {
1317285,
},
["Frappe de forge"] = {
1317432,
},
["Extraction couverte de limon"] = {
1317446,
},
["Distributeur de bombes gobelin"] = {
1317483,
},
["Vitesse marécageuse"] = {
1317486,
},
["Allumage des lampes"] = {
1317605,
},
["Boussole de Smotts"] = {
1317740,
},
["Sacoche de bombes en cuivre"] = {
1317958,
},
["Sacoche de bombes en bronze"] = {
1317959,
},
["Sacoche de bombes en fer"] = {
1317960,
},
["Sacoche de bombes en sombrefer"] = {
1317961,
},
["Marteau de forgeron fêlé"] = {
1317962,
},
["Marteau de forgeron en mithril"] = {
1317963,
},
["Marteau de forgeron en arcanite"] = {
1317964,
},
["Petite sacoche de bombes"] = {
1318034,
},
["Sacoche de bombes"] = {
1318062,
},
["Grosse sacoche de bombes"] = {
1318069,
},
["Bourse à goûter d’Emma"] = {
1318104,
},
["Appel du Dragon"] = {
1318108,
},
["Énormes bombes"] = {
1318123,
},
["Sceau de chevaucheur implacable"] = {
1318129,
1318130,
},
["Crâne fêlé"] = {
1318178,
},
["Grand maître de l’arène"] = {
1318318,
},
["Broche en runebois parfumé"] = {
1318323,
},
["Sceau royal d’Eldre’Thalas"] = {
1318476,
1318477,
1318478,
1318479,
1318480,
},
["Emblème draconique imprégné"] = {
1318931,
},
["Magnétite de contre-attaque"] = {
1318938,
},
["Plaque de Main-noire"] = {
1318944,
1318945,
},
["Critique augmenté 1 – Mêlée et distance"] = {
1318954,
},
["Critique augmenté 1 - Sort"] = {
1318956,
},
["Pelle de profanation"] = {
1319047,
},
["Petite fusée violette"] = {
1319154,
},
["Petite fusée blanche"] = {
1319155,
},
["Petite fusée jaune"] = {
1319156,
},
["Grande fusée violette"] = {
1319157,
},
["Grande fusée blanche"] = {
1319158,
},
["Grande fusée jaune"] = {
1319159,
},
["Chapelet de fusées violettes"] = {
1319160,
},
["Chapelet de comètes blanche"] = {
1319161,
},
["Chapelet de comètes jaunes"] = {
1319162,
},
["Chapelet de grandes comètes violettes"] = {
1319163,
},
["Chapelet de grandes comètes blanches"] = {
1319164,
},
["Chapelet de grandes comètes jaunes"] = {
1319165,
},
["Invocation de Corverrou"] = {
1319256,
},
["Poisson cuirassé"] = {
1319313,
},
["Motivation"] = {
1319421,
},
["Cadeau de fête mystère"] = {
1319453,
},
["Cœur fleuri"] = {
1320093,
},
["Brise-Kof"] = {
1320269,
},
["Collier en corne noire"] = {
1320330,
1320332,
},
["Vents du désert"] = {
1320579,
},
["Libération d’essaim"] = {
1320658,
},
["Augmentation du combat farouche"] = {
1320726,
},
["Invocation d’un rejeton de Grubthor"] = {
1320758,
},
["Réparation de la lance atal’ai"] = {
1320864,
},
["Lancer de cœur de cristal"] = {
1320898,
},
["Pièce d’argent brillante"] = {
1321320,
},
["Forgefeu sacré"] = {
1322218,
},
["Coupe-cadavre"] = {
1322303,
},
["Touillette de Macaron"] = {
1322312,
},
["Youpi"] = {
1322587,
},
["Déjeuner de Kyle"] = {
1323075,
},
["Kill Credit"] = {
1325859,
},
["Résistance aux effets de peur – 02"] = {
1324578,
},
["Robot réparateur portatif"] = {
1324661,
},
["Barrière déterrée"] = {
1324686,
},
["Désenchantant"] = {
1324981,
},
["Terre remuée"] = {
1325180,
},
["Gants de puissance sacrée"] = {
1330855,
},
["Forme en perfectionnement"] = {
1325535,
},
["Sac de poudre noire"] = {
1326475,
},
["Élixir d’Intelligence infinie"] = {
1327736,
},
["Élixir de puissance infinie"] = {
1327737,
},
["Élixir de soins infinis"] = {
1327738,
},
["Élixir de rapidité infinie"] = {
1327751,
},
["Élixir d’opportunité infinie"] = {
1327753,
},
["Parchemin de robustesse infinie"] = {
1327754,
},
["Élixir de mana infini"] = {
1328032,
},
["Élixir de croissance infinie"] = {
1328118,
},
["Parchemin de vitesse infinie"] = {
1328119,
},
["Élixir d’expérience infinie"] = {
1328127,
},
["Lancer de poussière pourpre"] = {
1328348,
},
["Enchantement de bottes – Vitesse"] = {
1328948,
},
["Camper's Lure"] = {
1331725,
},
["Invocation d’un feu follet shen’dorei"] = {
1313392,
},
["Arcanum de lien"] = {
1314331,
},
["Placer la garde antique"] = {
1314774,
},
["Esprit shen’dorei"] = {
1321504,
},
["Pack de loup spectral"] = {
1321233,
},
["Ensemble : armure ambrée de maître-lame"] = {
1323998,
},
["Rosy"] = {
1297823,
},
["Ancien en fleurs"] = {
142880,
},
["Ensemble : costume de pêche eau-plate"] = {
1236676,
},
["Tente d’aventurier"] = {
1325145,
},
["Tortue de mer verdoyante"] = {
1321200,
},
["Gill’el"] = {
464808,
},
["Déguisement de soldat de marine de Theramore"] = {
1284543,
},
["Combiner les insignes"] = {
1306734,
},
["Agent d’Alcaz"] = {
1306800,
},
["Grosse pierre dans la tête"] = {
1306816,
},
["Pierre dans la tête"] = {
1309967,
},
["Électrochocs de masse"] = {
1311505,
},
["Tunnel spatiotemporel"] = {
1324635,
},
["Invocation d’Azurbie"] = {
1318286,
},
["Coq cramoisi"] = {
1321221,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
