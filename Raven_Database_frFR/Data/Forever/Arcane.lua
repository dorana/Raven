local _, database = ...
if database.expansion ~= "Forever" or database.spellDataLoaded then return end

local spells = {
["Drain de mana"] = {
17008,
17243,
17682,
},
["Arrêt du temps"] = {
23171,
367699,
367701,
367719,
},
["Métamorphose"] = {
118,
12824,
12825,
12826,
29124,
},
["Lenteur"] = {
11436,
13747,
18972,
19137,
22356,
24415,
1240686,
1303350,
},
["Déverrouillage de Khadgar"] = {
10165,
10166,
},
["Dissipation de la magie"] = {
19476,
21076,
},
["Jaillissement des arcanes"] = {
568,
},
["Invocation de nourriture"] = {
10144,
10145,
},
["Atténuation de la magie"] = {
8450,
8451,
10173,
10174,
},
["Récupération"] = {
28722,
28723,
28724,
1219706,
1219707,
1219708,
},
["Régénération"] = {
401417,
456485,
},
["Invisibilité"] = {
23452,
1227700,
},
["Amplification de la magie"] = {
8455,
10169,
10170,
},
["Marque du chasseur"] = {
1130,
14323,
14324,
14325,
1213268,
},
["Explosion des arcanes"] = {
1449,
1300992,
8437,
8438,
8439,
9433,
10201,
10202,
11975,
13745,
15253,
15453,
19712,
21073,
22271,
22460,
22938,
23413,
25679,
26192,
26643,
27989,
28450,
30096,
441454,
449907,
1241325,
1242252,
1294442,
1304398,
},
["Intelligence des arcanes"] = {
10156,
10157,
16876,
},
["Bouclier de mana"] = {
1463,
8494,
8495,
10191,
10192,
10193,
17740,
17741,
412116,
412118,
412120,
412121,
412122,
412123,
},
["Salve"] = {
1510,
14294,
14295,
22908,
1279715,
1279719,
1279721,
},
["Fusée éclairante"] = {
1543,
1279692,
},
["Enrager"] = {
3019,
},
["Disparition"] = {
24699,
24700,
1234595,
},
["Transfert"] = {
428865,
},
["Résurrection"] = {
1294281,
},
["Contresort"] = {
15122,
19715,
20537,
20788,
1233255,
},
["Vitesse"] = {
23451,
23978,
1286345,
},
["Flèches multiples"] = {
14443,
18651,
20735,
21390,
1286183,
},
["Délivrance de la malédiction"] = {
15729,
30281,
},
["Feu stellaire"] = {
2912,
8949,
8950,
8951,
9875,
9876,
21668,
463285,
},
["Précision"] = {
29438,
},
["Tir des arcanes"] = {
3044,
14281,
14282,
14283,
14284,
14285,
14286,
14287,
},
["Tir rapide"] = {
3045,
},
["Invocation d'une jade de mana"] = {
3552,
},
["Téléportation : Hurlevent"] = {
3561,
},
["Téléportation : Forgefer"] = {
3562,
},
["Téléportation : Fossoyeuse"] = {
3563,
},
["Téléportation : Darnassus"] = {
3565,
},
["Téléportation : Thunder Bluff"] = {
3566,
},
["Téléportation : Orgrimmar"] = {
3567,
},
["Invocation d'un esprit d'antan"] = {
3652,
},
["Téléportation"] = {
20682,
},
["Trait de choc"] = {
5116,
17174,
22914,
27634,
1236191,
},
["Projectiles des arcanes"] = {
7268,
7269,
7270,
8416,
8417,
8418,
8419,
10211,
10212,
10273,
10274,
15735,
15736,
15790,
15791,
22272,
22273,
25346,
31751,
1303498,
1303499,
1308937,
},
["Toucher guérisseur"] = {
28848,
},
["Invocation d'eau"] = {
10138,
10139,
10140,
},
["Armure du mage"] = {
6117,
22782,
22783,
},
["Oeil d'aigle"] = {
6197,
},
["Coup décisif"] = {
457191,
457612,
},
["Silence"] = {
1224125,
},
["Rayon polymorphique"] = {
6965,
},
["Perce-faille"] = {
23577,
23578,
},
["Recombobuler"] = {
27677,
},
["Vague de soins inférieurs"] = {
28850,
},
["Agrandir"] = {
24109,
},
["Eclat lunaire"] = {
8927,
8928,
8929,
9833,
9834,
9835,
15798,
20690,
21669,
22206,
23380,
24957,
27737,
},
["Vision fantôme"] = {
28469,
},
["Invocation d'une citrine de mana"] = {
10053,
},
["Invocation d'un rubis de mana"] = {
10054,
},
["Invisibilité supérieure"] = {
10228,
16380,
},
["Eclats stellaires"] = {
10797,
19296,
19299,
19302,
19303,
19304,
19305,
22822,
22823,
27636,
},
["Déflagration des arcanes"] = {
10833,
16067,
22893,
22920,
22940,
24857,
42896,
400573,
400574,
400586,
1214029,
1239696,
1239697,
1239699,
1239700,
1300176,
1300177,
},
["Subtilité des arcanes"] = {
11210,
},
["Concentration des arcanes"] = {
11213,
},
["Focalisation des arcanes"] = {
11222,
17633,
},
["Esprit des arcanes"] = {
11232,
},
["Portail : Forgefer"] = {
11416,
},
["Portail : Orgrimmar"] = {
11417,
},
["Portail : Fossoyeuse"] = {
11418,
},
["Portail : Darnassus"] = {
11419,
},
["Portail : Thunder Bluff"] = {
11420,
},
["Maléfice"] = {
457326,
},
["Pouvoir des arcanes"] = {
12042,
},
["Evocation"] = {
12051,
},
["Idées claires"] = {
12536,
16246,
},
["Illumination"] = {
412324,
412325,
412326,
},
["Effet de Soin de Métamorphose"] = {
12939,
},
["Croissance"] = {
16711,
24244,
1266369,
},
["Réflexion du Feu et des Arcanes"] = {
13022,
},
["Disfonctionnement"] = {
1241329,
},
["AOD"] = {
13716,
},
["Eclair des arcanes"] = {
13748,
13901,
15124,
15230,
15254,
15451,
15979,
20720,
20829,
25055,
},
["Poussée d'adrénaline"] = {
28753,
},
["La princesse invoque le portail"] = {
13912,
},
["Trait provocateur"] = {
14274,
15629,
15630,
15631,
15632,
20736,
},
["Invocation"] = {
22995,
1221575,
},
["Feu lunaire"] = {
15788,
},
["Invocation d'un vétéran Blackhand"] = {
15792,
},
["Invocation d'un tisseur d'effroi Blackhand"] = {
15794,
},
["Attaque Nefarius 000"] = {
16070,
},
["Chaos chromatique"] = {
16337,
},
["Eclair des arcanes chargé"] = {
16570,
},
["Malédiction de Shahram"] = {
16597,
},
["Volonté de Shahram"] = {
16598,
},
["Bénédiction de Shahram"] = {
16599,
},
["Puissance de Shahram"] = {
16600,
},
["Poing de Shahram"] = {
16601,
},
["Shahram"] = {
16604,
16606,
},
["Bière spéciale"] = {
16712,
},
["Fantomatique"] = {
16713,
440072,
441739,
1238358,
},
["Dévorer la magie"] = {
17012,
},
["Résistance aux Arcanes"] = {
17175,
27540,
},
["Invocation d'une âme en peine illusoire"] = {
17231,
},
["Invocation d'un fusilier cramoisi"] = {
17279,
},
["Domination"] = {
17405,
1222581,
},
["Cravache d'esclavagiste"] = {
17494,
},
["Protection des arcanes"] = {
21892,
1241695,
},
["Coût en mana réduit - Arcanes"] = {
17915,
},
["Illusion écarlate"] = {
17961,
},
["Toutes les résistances"] = {
18114,
},
["Malédiction du Centaure vengeur"] = {
18159,
},
["Force d'Arko'narin"] = {
18163,
},
["Régénération du mana augmentée"] = {
18378,
18379,
20959,
21359,
21360,
21361,
21362,
21363,
21364,
21365,
21366,
21618,
21619,
21620,
21621,
21622,
21623,
21624,
21625,
21626,
21627,
21628,
21629,
21630,
21631,
21632,
21633,
21634,
21635,
21636,
21637,
21638,
21639,
21640,
21641,
21642,
21643,
21644,
23212,
23795,
25114,
25115,
26647,
},
["Explosion désarçonnante"] = {
18396,
},
["Contresort - Silencieux"] = {
18469,
},
["Malédiction d'Hakkar"] = {
18502,
},
["Téléportation : Reflet-de-Lune"] = {
18960,
},
["Cape en écailles d'Onyxia"] = {
22684,
},
["Aura de précision"] = {
19506,
20905,
20906,
1299346,
1299348,
},
["Réflexion de l'Ombre et du Givre"] = {
19595,
},
["Malédiction de Shazzrah"] = {
19713,
461343,
465194,
465195,
},
["Amortissement de la magie"] = {
19714,
},
["Bombe des arcanes"] = {
462664,
466283,
},
["Invocation de légionnaires de l'Aile noire"] = {
19824,
},
["Invocation d'un gardien de Nefarian"] = {
19829,
},
["Invocation de dragonnets d'onyx"] = {
20171,
},
["Renvoi de la magie"] = {
20223,
20619,
},
["Météores"] = {
20687,
26540,
429820,
439748,
439753,
439755,
439756,
449431,
457847,
1213250,
1271759,
1271898,
1286114,
1288390,
1294725,
1294728,
1300361,
},
["Bouclier de puissance 500"] = {
20705,
},
["Souffle de sable"] = {
20716,
20717,
},
["Dgt Epines +3"] = {
20886,
},
["Dgt Epines +2"] = {
20887,
},
["Dgt Epines +1"] = {
20888,
},
["Dgt Epines +4"] = {
20889,
},
["Reflet tordu"] = {
21063,
},
["Bouclier de dégâts"] = {
21075,
},
["Intelligence des arcanes améliorée"] = {
21088,
},
["Frappe de vindicte"] = {
21091,
},
["Robustesse améliorée"] = {
21093,
},
["Volonté de Ragnaros"] = {
21134,
},
["Vide des arcanes"] = {
21147,
},
["Sort offensif (leurre)"] = {
21912,
},
["Disparition du Mannequin de Gizlock"] = {
21934,
},
["Marque de l'élu"] = {
21970,
},
["Focalisation de Vent du néant"] = {
22008,
},
["Bouclier élémentaire"] = {
22277,
22278,
22279,
22280,
22281,
},
["Pouvoir d'espèce : Bronze"] = {
22642,
},
["Luisant (rouge)"] = {
22518,
},
["Luisant (bleu)"] = {
22576,
},
["Luisant (vert)"] = {
22577,
463004,
},
["Luisant (noir)"] = {
22578,
},
["Luisant (orange)"] = {
22579,
},
["Luisant (jaune)"] = {
22580,
},
["Luisant (violet)"] = {
22581,
},
["Appel d'Eskhandar"] = {
22648,
},
["Invocation d'Eskhandar"] = {
22649,
},
["Elémentaire des arcanes"] = {
22697,
},
["Invocation d'explosions de mana"] = {
22939,
},
["Portail d'Immol'thar"] = {
22950,
},
["Porte de Shazzrah"] = {
23138,
23139,
461344,
},
["Affliction de l'espèce : bronze"] = {
23170,
},
["Copie de Régénération du mana augmentée"] = {
23211,
},
["Trou de temps"] = {
23310,
23312,
},
["Métamorphose sauvage"] = {
23603,
402686,
},
["Détonation des arcanes"] = {
23722,
467447,
},
["Volonté d'Hakkar"] = {
24178,
},
["Servant of Hakkar DND"] = {
24184,
},
["Costume de pirate"] = {
24708,
24709,
},
["Costume de ninja"] = {
24710,
24711,
},
["Costume de gnome lépreux"] = {
24712,
24713,
},
["Blague"] = {
24753,
},
["Costume de squelette"] = {
24723,
},
["Débiliter"] = {
1240750,
},
["Costume de chauve-souris"] = {
24732,
},
["Costume de fantôme"] = {
24735,
24736,
},
["Costume de feu follet"] = {
24740,
470868,
},
["Bonbon ou blague déjà reçu"] = {
24755,
},
["Régénération du mana et soins augmentés"] = {
25116,
},
["Eruption des arcanes"] = {
25672,
},
["Invocation d'un démon de mana"] = {
25681,
25682,
25683,
},
["Invocation de démons de mana"] = {
25684,
},
["Disjonction mystique"] = {
25768,
},
["Sorts explosifs"] = {
25907,
1214279,
},
["Déserteur"] = {
26013,
},
["Fouir"] = {
26381,
},
["Murmures de C'Thun"] = {
26195,
26197,
26198,
26258,
26259,
},
["Copie d'Eclat lunaire"] = {
26386,
},
["Luisant (Incolore)"] = {
26388,
26390,
},
["Fête - Point de téléportation lunaire : Hurlevent"] = {
26406,
},
["Fête - Point de téléportation lunaire : Forgefer"] = {
26408,
},
["Fête - Point de téléportation lunaire : Darnassus"] = {
26409,
},
["Fête - Point de téléportation lunaire : Fossoyeuse"] = {
26410,
},
["Fête - Point de téléportation lunaire : Thunder Bluff"] = {
26412,
},
["Fête - Point de téléportation lunaire : Orgrimmar"] = {
26414,
},
["Fête - Téléportation : Reflet-de-lune"] = {
26448,
},
["Fête - Téléportation lunaire : Darnassus"] = {
26450,
},
["Fête - Téléportation : Reflet-de-lune (soi-même)"] = {
26451,
},
["Fête - Téléportation lunaire : Forgefer"] = {
26452,
},
["Fête - Téléportation lunaire : Orgrimmar"] = {
26453,
},
["Fête - Téléportation lunaire : Hurlevent"] = {
26454,
},
["Fête - Téléportation lunaire : Thunderbluff"] = {
26455,
},
["Fête - Téléportation lunaire : Fossoyeuse"] = {
26456,
},
["Réduction de mana 3%"] = {
27514,
},
["Infusion chromatique"] = {
27675,
},
["La tempête furieuse"] = {
449934,
},
["Montée de mana"] = {
27777,
},
["Bonté de la nature"] = {
27782,
27783,
27784,
27798,
},
["Copie de Portail : Fossoyeuse"] = {
28146,
},
["Contrecoup de métamorphose"] = {
28406,
},
["Moisson d'âme"] = {
28679,
},
["Etreinte de la veuve"] = {
28732,
},
["Absent"] = {
28762,
},
["Transformed"] = {
29001,
29002,
29003,
},
["Glowy (iCoke Promotion)"] = {
29042,
},
["Maître des éléments"] = {
29077,
},
["Leurre Peau de pierre"] = {
29154,
},
["Absorption de magie"] = {
29441,
},
["Vous êtes un zombie !"] = {
43869,
},
["Conduire véhicule"] = {
57346,
438487,
1251232,
},
["Mort de zombie"] = {
61454,
},
["Intelligence des Arcanes"] = {
364161,
},
["Souffle de bronze"] = {
366995,
367001,
367004,
367009,
},
["Accélération temporelle"] = {
367756,
367792,
},
["Trait de bronze"] = {
367788,
367795,
367796,
},
["Explosion des Arcanes"] = {
368186,
1231648,
1235421,
},
["Pourriture arcanique"] = {
370099,
},
["Fracas illusoire"] = {
370148,
1214777,
1214871,
},
["Rune de bonne fortune"] = {
370603,
384135,
},
["Barrage de projectiles"] = {
400589,
467409,
1326083,
},
["Barrage des arcanes"] = {
400610,
},
["Balise temporelle"] = {
400735,
},
["Soins chronomantiques"] = {
401405,
433455,
},
["Régénération rapide"] = {
401460,
},
["Remonter le temps"] = {
401462,
},
["Flamme vivante"] = {
401556,
401558,
},
["Métamorphose guérie"] = {
402010,
418334,
},
["Trait du chaos"] = {
403629,
},
["Tonneau chargé"] = {
403680,
403683,
404805,
404806,
},
["Éclipse"] = {
408248,
},
["État de rêve"] = {
408258,
},
["Cadavre explosé"] = {
409423,
},
["Camouflage hâtif"] = {
411993,
},
["Délivrance de la malédiction supérieure"] = {
412113,
},
["Régénération de masse"] = {
412510,
},
["Trait givre-sort"] = {
412532,
},
["Harmonisation"] = {
1259691,
},
["Pierre lunaire frappée par l’Éclat lunaire"] = {
415003,
},
["Non alimenté"] = {
415004,
},
["Puissance acquise"] = {
415005,
},
["Éruption stellaire"] = {
417157,
1280472,
},
["Luminescence (Yeux rouges noirs)"] = {
420710,
},
["Mirage du désert"] = {
420818,
},
["Mirage"] = {
420825,
1231629,
1231633,
},
["Transfert de mirage"] = {
420843,
},
["Sentier Sans-Étape"] = {
421063,
421084,
},
["Éruption d’arcanes"] = {
425124,
},
["Préservation chronostatique"] = {
436516,
436517,
443369,
},
["Évocation"] = {
1303599,
},
["Trait de bûcher"] = {
428878,
},
["Anomalie temporelle"] = {
428885,
428888,
428895,
},
["Talisman d’écailles changeantes"] = {
429340,
},
["Éclat lunaire"] = {
429823,
1280468,
1316474,
1323651,
1331079,
},
["Régénération du mana et toucher des sorts augmentés"] = {
430406,
},
["Causalité entrelacée"] = {
432069,
},
["Démantèlement"] = {
435467,
442206,
},
["Invocation de charme de compréhension"] = {
435849,
},
["Talisman tigre-sang"] = {
436377,
},
["Protocole de défense : bye-bye"] = {
436534,
},
["Transformation en pilote de méca (Rouge)"] = {
438505,
},
["Transformation en pilote de méca (Bleu)"] = {
438602,
},
["Transformation en pilote de méca (Vert)"] = {
438603,
},
["Transformation en pilote de méca (Gris)"] = {
438604,
},
["Invocation d’eau océanique"] = {
443635,
},
["Coquille prismatique"] = {
445801,
},
["Projectile transféré"] = {
448809,
},
["Rugissement du Rêve"] = {
446706,
},
["Eaux revitalisantes"] = {
446783,
446785,
446786,
446792,
},
["Dispel Shadows (DNT)"] = {
449010,
},
["Clairvoyance soudaine"] = {
450554,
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
["Éruption de mana"] = {
1259243,
},
["Altruiste"] = {
456399,
},
["Fin d’une époque"] = {
456463,
1234320,
},
["Visages en fusion"] = {
456549,
},
["Nova du Néant"] = {
460401,
},
["Appel de chien du magma"] = {
461267,
},
["Dévastation du Destructeur"] = {
461761,
462160,
462222,
462224,
462225,
462226,
},
["Appel d’Eskhandar"] = {
461990,
},
["Invocation d’Eskhandar"] = {
463512,
},
["S03 – Item – T2- Druid – Restoration 2P Bonus"] = {
467099,
},
["Clairvoyance des arcanes"] = {
467404,
},
["Défaire le simulacre"] = {
468466,
},
["Échos de trahison"] = {
468784,
},
["DNT"] = {
1302207,
1305122,
1305137,
1307660,
1307667,
1308019,
1309013,
1321337,
1321339,
1321343,
},
["Ombre"] = {
1293760,
},
["Résistance aux arcanes"] = {
1215514,
},
["Chronorecyclage"] = {
1218699,
},
["Crocs spectraux"] = {
1220836,
},
["Toile maudite"] = {
1220843,
1220844,
1220845,
},
["Portail"] = {
1221051,
},
["Fusée éclairante enchantée"] = {
1221416,
},
["Frappe soporifique"] = {
1231614,
},
["Soporifique"] = {
1231616,
},
["Ambition"] = {
1232043,
},
["Convergence mortelle"] = {
1232244,
},
["Lent"] = {
1236220,
},
["Éclair des arcanes"] = {
1240682,
1241506,
1327506,
},
["Drain de vitalité"] = {
1240738,
},
["Expulsion de mana"] = {
1240921,
1240938,
},
["Cascade des arcanes"] = {
1241359,
},
["Déflagration focalisée"] = {
1241501,
1241514,
},
["Mana bondissant"] = {
1241515,
1241523,
1241524,
},
["Transfusion"] = {
1242163,
},
["Puissance éternelle"] = {
1249119,
},
["Sanctuaire des Shen’dorei"] = {
1253151,
},
["Souffle fétide"] = {
1253722,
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
["Sauvetage de Fillion Flammebrise"] = {
1258428,
1258429,
1258446,
},
["Coalescence de mana"] = {
1259246,
},
["Lecture des lignes telluriques"] = {
1259705,
},
["Porter un cerf"] = {
1260626,
1260639,
1260686,
},
["Mana siphonné"] = {
1263284,
},
["Explosion de mana"] = {
1263333,
},
["Puissance des anciens"] = {
1265634,
},
["Gonflement de pouvoir"] = {
1269428,
},
["Portail : Valanaar"] = {
1269466,
},
["Feu de la lune"] = {
1270650,
},
["Décomposition lunaire"] = {
1270803,
},
["Expulsion lunaire"] = {
1270830,
},
["Afflux d’énergie"] = {
1270842,
},
["Évacuation lunaire"] = {
1271100,
},
["Marque lunaire"] = {
1271351,
1294888,
},
["Effondrement d’étoile"] = {
1271357,
1271414,
},
["Rempart astral"] = {
1271632,
},
["Colère des arcanes"] = {
1280471,
1326079,
1326080,
1326081,
1326082,
},
["Appel lunaire"] = {
1280530,
},
["Trace lunaire"] = {
1280533,
},
["Frappe lunaire"] = {
1280540,
},
["Décret royal"] = {
1288015,
1288016,
1288020,
1288021,
1288024,
},
["Rempart ombreux"] = {
1288387,
},
["Cascade lunaire"] = {
1288388,
1294848,
},
["Bombardement lunaire"] = {
1288389,
1288391,
1288392,
},
["Rayon lucide"] = {
1288490,
1300821,
},
["Faiblesse astrale"] = {
1289131,
},
["Portail des arcanes"] = {
1290875,
},
["Bénédiction de la plume d’Aviana"] = {
1292399,
},
["Perception de l’archimagistère"] = {
1293736,
},
["Garde"] = {
1294331,
},
["Kit de survie d’aviation"] = {
1294674,
},
["Suffusion lunaire"] = {
1294683,
1294684,
1300678,
},
["Suffusion ombreuse"] = {
1294690,
},
["Œil d’influence"] = {
1297082,
},
["Téléportation : Dalaran"] = {
1297659,
1308652,
},
["[DNT] TEST - DELETE - Increased Mana Regen"] = {
1297685,
},
["Nombre"] = {
1298533,
},
["Coruscant (cheval de guerre mort-vivant)"] = {
1298750,
},
["Prise de tête"] = {
1300140,
},
["Lunombre"] = {
1300438,
},
["Écoulement lunaire"] = {
1300844,
1300846,
},
["Saturation lunaire"] = {
1300875,
},
["Esprit sapé"] = {
1302206,
},
["Force imprégnée"] = {
1302247,
},
["Esprit entaillé"] = {
1302342,
},
["Magie interdite"] = {
1302360,
},
["Invocation d’un wyrm juvénile"] = {
1304455,
},
["Astraea's Promise UNUSED"] = {
1306691,
},
["Rage lunaire"] = {
1306794,
1306811,
},
["Prisme de dualité"] = {
1308132,
},
["Invocation de compagnon des arcanes"] = {
1267189,
},
["Dégâts sur la durée passifs"] = {
1315859,
},
["Chances de toucher avec les sorts de la créature"] = {
1319206,
},
["Lune croissante"] = {
1319378,
},
["Hâte de la créature"] = {
1319446,
},
["Vide de mana"] = {
1324282,
},
["Escapade arcanique"] = {
1324306,
},
["Contresort – Silence"] = {
1329552,
},
["Psittamorphose"] = {
1300996,
},
["Furie arcanique"] = {
1301001,
},
["Invocation d’une âme en peine arcanique"] = {
1301011,
},
["Rétrécissement"] = {
1301019,
},
["Malédiction de Gratte-coque"] = {
1301023,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
