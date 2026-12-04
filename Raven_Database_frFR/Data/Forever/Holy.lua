local _, database = ...
if database.expansion ~= "Forever" or database.spellDataLoaded then return end

local spells = {
["Mot de pouvoir : Bouclier"] = {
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
},
["Etourdir"] = {
20170,
},
["Justification"] = {
67,
440667,
440668,
},
["Boule de feu"] = {
1232762,
},
["Rénovation"] = {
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
["Bouclier de foudre"] = {
28820,
},
["Flamme vertueuse activée"] = {
461,
},
["Aura de dévotion"] = {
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
["Protection divine"] = {
13007,
27779,
458312,
458371,
1213300,
},
["Dissipation de la magie"] = {
15090,
17201,
23859,
27609,
364812,
1236156,
1270782,
1270784,
},
["Guérison des maladies"] = {
28133,
1231335,
},
["Rédemption"] = {
10322,
10324,
20772,
20773,
1234542,
},
["Châtiment"] = {
585,
10933,
10934,
437805,
459619,
1236159,
1277331,
1277332,
1277333,
1277334,
1277335,
},
["Feu intérieur"] = {
7128,
10951,
10952,
},
["Prière de protection"] = {
595,
},
["Prière de soins"] = {
10960,
10961,
13857,
15585,
},
["Châtiment sacré"] = {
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
["Soins inférieurs"] = {
2050,
},
["Imposition des mains"] = {
633,
2800,
9257,
10310,
17233,
},
["Lumière sacrée"] = {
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
["Bouclier divin"] = {
13874,
},
["Frappe sacrée"] = {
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
["Puits de lumière"] = {
724,
27870,
27871,
},
["Premiers soins"] = {
7162,
},
["Récupération"] = {
1248761,
},
["Marteau de la justice"] = {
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
["Sceau de piété"] = {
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
["Exorcisme"] = {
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
["Protection contre le Sacré"] = {
7246,
7247,
7248,
7249,
},
["Prière de protection II"] = {
994,
},
["Bénédiction de protection"] = {
10278,
442948,
},
["Sceau de protection"] = {
17177,
1232710,
},
["Sceau de fureur"] = {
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
["Bénédiction de liberté"] = {
1044,
},
["Sacrifice"] = {
1050,
1231689,
},
["Sceau de sagesse"] = {
20166,
20168,
20350,
20351,
20356,
20357,
},
["Empathie des jumeaux"] = {
1177,
},
["Mot de pouvoir : Robustesse"] = {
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
["Entraves des morts-vivants"] = {
9484,
9485,
10955,
11444,
},
["Lévitation"] = {
27986,
461329,
1270422,
},
["Super soins sur la durée"] = {
1908,
},
["Résurrection"] = {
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
["Soins"] = {
8812,
11642,
12039,
15586,
22167,
22883,
24947,
450650,
1232740,
1303227,
1316601,
},
["Soins supérieurs"] = {
10963,
10964,
10965,
22009,
},
["Soins rapides"] = {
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
["Sanctuaire"] = {
2351,
},
["Sanctuaire II"] = {
2353,
},
["Sanctuaire III"] = {
2354,
},
["Frappe divine"] = {
1231493,
},
["Grâce d'Elune"] = {
2651,
},
["Colère divine"] = {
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
["Boire la potion"] = {
3359,
9956,
},
["Boire une potion mineure"] = {
3368,
},
["Sceau de Rétribution"] = {
15277,
15346,
},
["Langue guérisseuse"] = {
4209,
8595,
},
["Langue guérisseuse II"] = {
4221,
},
["Faux Jeff 1"] = {
4504,
},
["Faux Jeff 2"] = {
4505,
},
["Réapprovisionnement"] = {
4961,
},
["Epuration"] = {
28788,
},
["Tir"] = {
1230438,
},
["Cuisine de Macaron"] = {
5174,
},
["Colère"] = {
429139,
},
["Sonner"] = {
25515,
1260650,
},
["Détection des morts-vivants"] = {
1241115,
},
["Bénédiction d’Aman"] = {
5862,
},
["Puissance sacrée"] = {
28790,
28791,
28793,
28795,
1220542,
1220543,
1220545,
1220546,
},
["Coup décisif"] = {
457191,
457612,
},
["Silence"] = {
1224125,
},
["Ame affaiblie"] = {
6788,
},
["Voile mortel"] = {
10848,
27978,
},
["Force altérée"] = {
1231339,
},
["Agilité altérée"] = {
1231406,
},
["Bénédiction de sacrifice"] = {
20729,
},
["Rénovation du Puits de lumière"] = {
7001,
27873,
27874,
},
["Mise en cage"] = {
7081,
},
["Défense de Proudmoore"] = {
7120,
},
["Aura de vindicte"] = {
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
["Lancer de potion"] = {
7638,
},
["Revigorer"] = {
8065,
},
["Potion du druide"] = {
8141,
},
["Aiguille de mana"] = {
8358,
},
["Pureté"] = {
8361,
},
["Heal Visual (DND)"] = {
8596,
},
["Bulle des arcanes"] = {
9438,
},
["Toucher de mort de l'Ours des chardons"] = {
9455,
},
["Soins personnels"] = {
9777,
},
["Oeil pour oeil"] = {
25997,
},
["Bouclier sacré"] = {
20925,
20927,
20928,
456544,
1239570,
},
["Infusion de puissance"] = {
10060,
},
["Jugement"] = {
20271,
23590,
23591,
428490,
},
["Effet Lumière d'Uther"] = {
10368,
},
["TEST - DBUCKLER"] = {
10654,
},
["Esprit de Kirith"] = {
10853,
},
["Courant des Ruissenord"] = {
11014,
},
["Appel de Thund"] = {
11024,
},
["Restauration"] = {
23396,
},
["Explosion d'Antu'sul"] = {
11891,
},
["Vague de soins d'Antu'sul"] = {
11895,
},
["Supprime tous les effets"] = {
12844,
},
["Torche"] = {
1221073,
},
["Invocation d'un cheval de guerre"] = {
13819,
},
["Indestructible désactivé"] = {
13835,
},
["Sceau de sacrifice"] = {
13903,
},
["Châtier le démon"] = {
13907,
},
["Prière du désespoir"] = {
13908,
19236,
19238,
19240,
19241,
19242,
19243,
},
["Objet - Purification"] = {
14129,
},
["Martyre"] = {
1292746,
},
["Esprit divin"] = {
14752,
14818,
14819,
16875,
27841,
},
["Inspiration"] = {
14893,
},
["Flammes sacrées"] = {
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
["Nova sacrée"] = {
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
["Effet Sceau de Rétribution"] = {
15278,
15347,
},
["Boire la Potion de soins"] = {
15503,
15504,
},
["Guérison ténébreuse"] = {
16588,
17613,
},
["Invulnérabilité personnelle"] = {
16621,
},
["Mot sacré : Robustesse"] = {
16873,
},
["Tir de canon"] = {
17501,
},
["Marteau de croisé"] = {
17286,
},
["Toxine de chaudron altérée"] = {
17650,
},
["Coût en mana réduit - Ombre"] = {
17916,
},
["Charisme"] = {
18520,
},
["Enchaînement sacré"] = {
18819,
1234894,
1236183,
},
["Clairvoyance"] = {
1248758,
},
["Soigner à la mort"] = {
18984,
},
["Aura de résistance"] = {
19726,
},
["Bénédiction de puissance"] = {
19740,
19834,
19835,
19836,
19837,
19838,
},
["Bénédiction de sagesse"] = {
19742,
19850,
19852,
19853,
19854,
},
["Aura de concentration"] = {
19746,
},
["Aura charismatique"] = {
19748,
},
["Eclair lumineux"] = {
19750,
19939,
19940,
19941,
19942,
19943,
19993,
25514,
},
["Intervention divine"] = {
19752,
19753,
},
["Aura de résistance à l'Ombre"] = {
19876,
19895,
19896,
},
["Aura de résistance au Givre"] = {
19888,
19897,
19898,
},
["Aura de résistance au Feu"] = {
19891,
19899,
19900,
},
["Force sacrée"] = {
20007,
},
["Repentir"] = {
20066,
1324538,
},
["Consécration"] = {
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
["Sceau du Croisé"] = {
20162,
20305,
20306,
20307,
20308,
21082,
},
["Sceau de justice"] = {
20164,
},
["Sceau de lumière"] = {
20165,
20167,
20333,
20334,
20340,
20347,
20348,
20349,
},
["Rétribution"] = {
1233507,
},
["Jugement de fureur"] = {
20183,
20232,
20411,
20412,
20413,
20414,
1311650,
1311655,
},
["Jugement de justice"] = {
20184,
25944,
25945,
},
["Jugement de lumière"] = {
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
["Jugement de sagesse"] = {
20186,
20268,
20352,
20353,
20354,
20355,
25757,
25758,
},
["Jugement de piété"] = {
20187,
20280,
20281,
20282,
20283,
20284,
20285,
20286,
},
["Jugement du Croisé"] = {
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
["Faveur divine"] = {
20216,
},
["Bénédiction des rois"] = {
20217,
1213408,
},
["Aura de sainteté"] = {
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
["Sceau d'autorité"] = {
20375,
20424,
20915,
20918,
20919,
20920,
},
["Jugement d'autorité"] = {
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
["Horion sacré"] = {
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
["Justice du généralissime"] = {
20683,
},
["Mot de pouvoir : Bouclier 500"] = {
20706,
},
["Esprit de rédemption"] = {
27827,
},
["Esprit de soins supérieurs"] = {
20936,
},
["Hyper Résurrection 4 secondes"] = {
20937,
},
["Test NPC Resurrection"] = {
21074,
},
["Score de coup critique des sorts augmenté"] = {
21092,
},
["Prière de robustesse"] = {
450086,
},
["Esprit de bénédiction"] = {
21744,
},
["Frappe du jugement"] = {
21889,
},
["Canal de guérison d'esprit"] = {
22011,
},
["Guérison d'esprit"] = {
22012,
},
["Divine Intervention (NEWTEST)"] = {
22270,
},
["Cercle de guérison"] = {
22458,
},
["Invocation d'hydrogénide"] = {
22714,
},
["Fureur des Loups-de-Givre"] = {
22751,
},
["Epuisement fiévreux"] = {
22752,
},
["Invocation de destrier"] = {
23214,
},
["Déflagration sacrée"] = {
23269,
},
["Bénédiction de protection améliorée"] = {
23415,
},
["Héroïsme"] = {
23682,
1213420,
},
["Salut de Foudrepique"] = {
23693,
},
["Soins de l'égide"] = {
23781,
},
["Soins exceptionnels"] = {
23954,
24208,
24209,
25807,
28306,
},
["Requiem du Ragesang"] = {
23964,
},
["Soins immédiats"] = {
23965,
},
["Nova de purification"] = {
24022,
},
["Copie de Toucher mortel"] = {
24080,
},
["Marteau de courroux"] = {
24239,
24274,
24275,
429151,
},
["Ressusciter"] = {
24341,
},
["Dissipation supérieure"] = {
24997,
},
["Quête - Soins personnels par résurrectino"] = {
25155,
},
["Bouclier de Rajaxx"] = {
25282,
},
["Aura de commandement"] = {
25516,
},
["Copie de Jugement de lumière"] = {
25751,
},
["Longanimité"] = {
25771,
},
["Fureur vertueuse"] = {
25780,
407627,
407628,
},
["Bénédiction de puissance supérieure"] = {
25782,
25916,
},
["Dissipation"] = {
25808,
},
["Prière d'Elune"] = {
25841,
},
["Bénédiction de sagesse supérieure"] = {
25894,
25918,
},
["Bénédiction des rois supérieure"] = {
25898,
},
["Tenue de combat de justice éternelle"] = {
26975,
},
["Soins d'oracle"] = {
26170,
},
["Soigner frères"] = {
26565,
},
["Bénédiction de lumière"] = {
26650,
},
["Sam's Test Aura"] = {
26659,
},
["Ressusciter tous"] = {
26687,
},
["Fermeté du guerrier"] = {
27418,
27419,
},
["Colère du croisé"] = {
27499,
},
["Prière d'Esprit"] = {
27681,
},
["La tempête furieuse"] = {
27775,
},
["Dynamiser (Armure chasseur)"] = {
27786,
},
["Dynamiser (Armure voleur)"] = {
27788,
},
["Rétablissement béni"] = {
27813,
1240755,
},
["Incantation focalisée"] = {
27828,
},
["Copie de Soins exceptionnels"] = {
28305,
},
["Acclamation du général"] = {
28418,
28419,
28420,
},
["Epiphanie"] = {
28804,
},
["Armure de la Foi"] = {
28810,
},
["Libram de divinité"] = {
1302540,
},
["Feu vertueux"] = {
1231138,
},
["Bénédiction de Lordaeron"] = {
30238,
},
["Affaiblissement Super soins sur la durée"] = {
30839,
},
["Prière de guérison"] = {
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
["Vous êtes un zombie !"] = {
43869,
},
["Bouclier saint"] = {
53601,
58597,
412018,
412019,
440651,
},
["Imprégnation de lumière"] = {
53672,
},
["Mort de zombie"] = {
61454,
},
["Voile de la mort"] = {
364459,
},
["Éclair sacré"] = {
368624,
1225458,
},
["[DNT] Essence of C'Thun"] = {
1239031,
1239032,
},
["Soins de lien"] = {
401937,
1240770,
1240771,
1240772,
1240773,
1240774,
},
["Cercle de soins"] = {
401946,
},
["Suppression de la douleur"] = {
402004,
},
["Pénitence"] = {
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
["Blanc"] = {
402362,
},
["Marteau du vertueux"] = {
407632,
},
["Main de rétribution"] = {
407774,
1219206,
},
["Tempête divine"] = {
407782,
407784,
437920,
},
["Courroux vengeur"] = {
407957,
},
["Sceau du martyr"] = {
407799,
407800,
407802,
},
["Jugement de martyr"] = {
407803,
},
["Sacrifice divin"] = {
407804,
},
["Sacrifice racheté"] = {
407805,
},
["Fleur de vie"] = {
408246,
},
["Rituel d’esprit"] = {
409856,
},
["Frappe du croisé"] = {
1319259,
},
["Lumière divine"] = {
458856,
458857,
},
["Maîtrise des auras"] = {
416863,
},
["Bouclier du vengeur"] = {
470264,
470265,
},
["Main de sacrifice"] = {
462853,
},
["Éclair lumineux"] = {
412020,
1313342,
1313343,
1313344,
1313345,
1313346,
},
["Heureux hasard"] = {
413247,
},
["Gardé par la Lumière"] = {
415058,
},
["Mot de pouvoir : Barrière"] = {
425205,
425207,
},
["Esprit du rédempteur"] = {
425284,
},
["Réprimandes"] = {
1302716,
},
["Fanatisme"] = {
426162,
429142,
1294666,
},
["Détruire"] = {
426597,
440820,
450066,
460933,
},
["Étourdissement"] = {
429147,
},
["Marteau de courroux amélioré"] = {
429152,
},
["Onction de la Lumière"] = {
429836,
},
["Onction d’Élune"] = {
430420,
},
["Onction des Loas"] = {
430421,
},
["Onction de la non-mort"] = {
430422,
},
["[DNT] Kill Credit"] = {
1229444,
1230517,
1230673,
1231930,
1269574,
},
["Égide divine"] = {
431624,
},
["Démantèlement"] = {
435467,
442206,
},
["Hyperconducteur énergisé"] = {
435978,
},
["Energiser"] = {
435981,
},
["Nova de sang"] = {
436346,
},
["Don du soleil"] = {
436429,
},
["Protocole de défense : bye-bye"] = {
436534,
},
["Marteaux de la justice"] = {
437915,
},
["Pénitence de masse"] = {
437921,
437924,
},
["Mot de pouvoir : Bouclier"] = {
437930,
1226566,
1236154,
},
["Bouclier de piété"] = {
440658,
},
["Jugement vertueux"] = {
440675,
440677,
},
["Jugement du Loa"] = {
446728,
},
["Sous la protection des ombres"] = {
449009,
},
["Hors limites"] = {
1235571,
},
["Bienveillance"] = {
449923,
},
["Sombre récompense"] = {
450583,
},
["S03 - Warrior Armor Heal Trigger - Battlegear of Valor"] = {
450587,
},
["S03 - Druid Energize Trigger - Wildheart Raiment"] = {
450608,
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
["Bastion de lumière"] = {
456540,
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
["Activation des grappins auxiliaires de lutte contre le sabotage"] = {
459293,
},
["Nova du Néant"] = {
460401,
},
["Destroy"] = {
461339,
},
["Destrier divin"] = {
1237632,
},
["Dévastation du Destructeur"] = {
461761,
462160,
462222,
462224,
462225,
462226,
},
["Frappe vengeresse"] = {
465411,
},
["Repéré !"] = {
1291920,
},
["Faveur d’espèce : Bronze"] = {
467410,
},
["Faveur d’espèce : Noir"] = {
467411,
},
["Faveur d’espèce : Bleu"] = {
467412,
},
["Faveur d’espèce : Vert"] = {
467413,
},
["Faveur d’espèce : Rouge"] = {
467414,
},
["Jugement rapide"] = {
1310994,
},
["Robustesse sacrée"] = {
467534,
},
["Échos curatifs"] = {
467588,
},
["Détruire le simulacre"] = {
468464,
470613,
},
["Rituel"] = {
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
["Protection pieuse"] = {
1213415,
},
["Libram de purification"] = {
1214157,
},
["Totem de vie"] = {
1214293,
},
["Libram de sainteté"] = {
1214298,
},
["S’asseoir un instant"] = {
1218363,
1310166,
},
["Libre !"] = {
1218364,
1232884,
1232988,
},
["Mort de Chauvinkel"] = {
1221052,
},
["Bonne conversation"] = {
1222536,
},
["Derniers sacrements"] = {
1223049,
},
["Inquisition écarlate"] = {
1223342,
},
["Condamnation"] = {
1225464,
1231696,
},
["Seconde chance"] = {
1262777,
},
["Blocage pieux"] = {
1226480,
},
["Dévotion"] = {
1226502,
1226504,
},
["Sancteforge"] = {
1227520,
},
["Lumière radieuse"] = {
1227571,
1227572,
1227573,
1227574,
1227576,
},
["Plongeon béni"] = {
1227736,
1227737,
1227738,
1227739,
1227807,
1237155,
},
["Tir de flèche"] = {
1227889,
},
["Rempart divin"] = {
1228002,
},
["Détonation rituelle"] = {
1228006,
},
["Portée divine"] = {
1228008,
},
["Crémation"] = {
1228058,
1228061,
1228063,
},
["Offrande dévouée"] = {
1229114,
},
["Flamme vertueuse"] = {
1229226,
},
["Reconquête"] = {
1229236,
},
["Déflagration divine"] = {
1229372,
1229397,
1229704,
},
["Cadeau d’Omarion"] = {
1229339,
},
["Lumière intarissable"] = {
1229409,
1231609,
},
["Lame de malice"] = {
1229462,
},
["Condamnation à mort"] = {
1229508,
},
["Menace d’arrestation"] = {
1230086,
},
["Invocation de l’arme"] = {
1230090,
},
["Courroux de la croisade"] = {
1230125,
1230137,
1230145,
},
["Pousser à la vérité"] = {
1230203,
},
["Châtiment cramoisi"] = {
1230215,
},
["Plaindre"] = {
1230228,
},
["Déclin du jour"] = {
1230268,
1230270,
1230271,
1231582,
},
["Entraves bénies"] = {
1230276,
},
["Porte-Cendres"] = {
1230596,
1231409,
},
["Être témoin"] = {
1230664,
},
["Jugé indigne"] = {
1230908,
},
["Rupture de stock"] = {
1231087,
1232637,
},
["Consécration divine"] = {
1231098,
1233069,
},
["Force vertueuse"] = {
1231124,
},
["Grand arcaniste"] = {
1231152,
},
["Explosion vertueuse"] = {
1231162,
},
["Grand sorcier"] = {
1231163,
},
["Colère de Porte-Cendres"] = {
1231377,
1239620,
},
["Traits divins"] = {
1231487,
},
["Marque divine"] = {
1231500,
},
["Révélation"] = {
1248806,
},
["Traînée de cendres"] = {
1231618,
},
["Le retour de Tyr"] = {
1231623,
},
["Blâmé"] = {
1231695,
},
["Allégeance"] = {
1231700,
1231708,
},
["Confession"] = {
1231873,
1231911,
1231912,
1231913,
1231914,
},
["Souffle terni"] = {
1231993,
},
["Chaînes de zèle"] = {
1232013,
},
["Flamboiement écarlate"] = {
1232097,
1237171,
},
["Ambition"] = {
1232043,
},
["Inquisition vertueuse"] = {
1232169,
},
["Détonation instable"] = {
1232332,
},
["Châtiment divin"] = {
1232364,
},
["Aura de domination"] = {
1232553,
},
["Lame inébranlable"] = {
1232389,
},
["Radiance sacrée"] = {
1232745,
1232749,
1239045,
},
["Salve rayonnante"] = {
1232761,
},
["Grêlon"] = {
1232764,
},
["Emprisonnement"] = {
1233029,
},
["Projectiles radieux"] = {
1233078,
1233079,
},
["Radiance libérée"] = {
1233291,
},
["Rétribution vertueuse"] = {
1233442,
},
["[DNT] Hammer Time"] = {
1233444,
},
["Emprise écarlate"] = {
1233847,
},
["Lumière du soleil"] = {
1239548,
},
["Force augmentée 20 – ensemble béni en plaques"] = {
1252009,
},
["Conversation écoutée"] = {
1254871,
},
["S’asseoir un instant…"] = {
1255950,
1255951,
1256875,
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
["Faire front"] = {
1257130,
},
["Données collectées"] = {
1258478,
},
["Ligne tellurique KC"] = {
1261770,
},
["Guérison de l’ombre"] = {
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
["Conversation d’Alvarion à Zéphras"] = {
1266644,
},
["Vue céleste CK"] = {
1268659,
},
["Conversation des Sculpte-vents de Zéphras"] = {
1271573,
},
["Conversation de l’Ordre suprême de Zéphras"] = {
1271575,
},
["Grâce divine"] = {
1277370,
1277371,
1277372,
1277374,
1277376,
1277377,
1277378,
},
["Éclair déconcertant"] = {
1277455,
},
["Plan d’urgence"] = {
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
["Invocation d’un cheval de guerre"] = {
1279399,
},
["Dessein sacré"] = {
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
["Patrouilleur écarlate"] = {
1293670,
1293733,
},
["Lumière enragée"] = {
1293675,
},
["Targe de douleur vagabonde"] = {
1293700,
},
["TEST Heal Self - Daves 1"] = {
1293973,
},
["Refinancement"] = {
1295778,
},
["Vente éclair"] = {
1295779,
},
["Mot de pouvoir : marché"] = {
1295780,
},
["Invocation d’un destrier des Réprouvés"] = {
1296534,
},
["Purification rituelle"] = {
1297369,
},
["Conversation des plans du culte de Zéphras"] = {
1297729,
},
["Essence rétablie"] = {
1298498,
},
["Soins – Coefficient de points de vie 1,0"] = {
1300664,
},
["Grâce des sept"] = {
1300891,
},
["Soins – Coefficient de points de vie 1,0 sur la durée"] = {
1300952,
},
["Béni"] = {
1302375,
},
["Victime de réprimandes"] = {
1302715,
},
["Purification de poigne-venin"] = {
1308910,
},
["Précision sacrée"] = {
1309957,
},
["Voix de la vérité"] = {
1310897,
},
["Vigile de Lumière"] = {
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
["Furie de la Lumière"] = {
1310927,
},
["Rempart de templier"] = {
1311015,
},
["Jugement sanctifié"] = {
1311077,
},
["Os de béhémoth"] = {
1315854,
},
["Dégâts sur la durée passifs"] = {
1315859,
},
["Indignation justifiée"] = {
1317271,
1317272,
},
["Chances de toucher avec les sorts de la créature"] = {
1319206,
},
["Aura de zèle"] = {
1319260,
},
["Hâte de la créature"] = {
1319446,
},
["Entraves des Morts-vivants"] = {
1324415,
1324420,
1324422,
},
["Gants de puissance sacrée"] = {
1325229,
},
["Serment de lumière"] = {
1328548,
},
["Lien sacré"] = {
1328570,
},
["Retirer le déguisement"] = {
1285371,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
