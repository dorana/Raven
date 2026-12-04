local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "frFR" then return end

local spells = {
["Barrage de crabe-à-bombes"] = {
1218008,
1218017,
1218021,
1218024,
1218029,
},
["Évènement répétable – Duos infâmes – Projecteur, grand"] = {
1218011,
},
["Papillon rubis"] = {
1218012,
},
["Papillon printanier"] = {
1218013,
},
["Coursier de la cour de la Nuit"] = {
1218014,
},
["[DNT] Summon Passenger - Maintain"] = {
1218015,
},
["Food Fight - Hamburger [DNT]"] = {
1218016,
},
["Food Fight - Fish [DNT]"] = {
1218020,
},
["Food Fight - Hotdog [DNT]"] = {
1218022,
},
["Food Fight - Mutton Leg [DNT]"] = {
1218023,
},
["Food Fight - Crab [DNT]"] = {
1218025,
},
["Food Fight - Mallet [DNT]"] = {
1218026,
},
["Food Fight - Orange Can [DNT]"] = {
1218027,
},
["Food Fight - Pink Can [DNT]"] = {
1218028,
},
["Coffret de mathurin"] = {
1218030,
},
["Ping Golem - Cancel Crates [DNT]"] = {
1218032,
},
["Distribut-air"] = {
1218034,
1218037,
1230773,
1230775,
},
["Throw 11XP_Special_JunkYard_Bomb01 [DNT]"] = {
1218035,
},
["Retour de flammes de crabe-à-bombes !"] = {
1218036,
},
["Grenades tissées"] = {
1218039,
1218041,
1218042,
1218043,
},
["KC: Flight Target [DNT]"] = {
1218040,
},
["Force des sbires"] = {
1218049,
},
["Gold [DNT]"] = {
1218058,
1218059,
},
["Mèche d’or"] = {
1218061,
},
["Explosion de larve infectieuse"] = {
1218063,
},
["Escargot d’émeraude"] = {
1218069,
},
["Ensemble : masques du charivari"] = {
1218079,
},
["Module de réfraction"] = {
1218084,
},
["KC: Supplies Destroyed [DNT]"] = {
1218095,
},
["Désapprobation du public"] = {
1218096,
1218098,
1218102,
1219484,
},
["Téléportation : Opération Vannes ouvertes"] = {
1218105,
},
["Ramasse du butin."] = {
1218106,
},
["(DNT) Knockback Self - Short"] = {
1218107,
},
["(DNT) Knockback Self - Medium"] = {
1218108,
},
["(DNT) Knockback Self - Long"] = {
1218109,
1245348,
},
["Ajouter l’affixe Marché de Xal’atath : pulsar à la clé mythique"] = {
1218110,
},
["Givre primordial"] = {
1218116,
},
["KC: Portal Controller [DNT]"] = {
1218126,
},
["Scies à déchets"] = {
1218127,
1218140,
},
["Bougies enflammées"] = {
1218130,
1218131,
1218132,
1218133,
1218135,
},
["Poudre explosive"] = {
1218150,
1218151,
},
["Débris enflammés"] = {
1218153,
1219470,
},
["Bannière du cartel Gentepression"] = {
1218160,
},
["Bannière du cartel des Flots noirs"] = {
1218161,
},
["Bannière de la KapitalRisk"] = {
1218162,
},
["Add Decor 373 To Storage"] = {
1218165,
},
["Add Decor 374 To Storage"] = {
1218166,
},
["Récupérer un chandelier à trois bougies en fer forgé"] = {
1218167,
},
["Add Decor 379 To Storage"] = {
1218168,
},
["Récupérer une lampe de salon en fer forgé"] = {
1218169,
},
["Add Decor 388 To Storage"] = {
1218170,
},
["Add Decor 389 To Storage"] = {
1218171,
},
["Add Decor 390 To Storage"] = {
1218172,
},
["Collecte des « déchets »"] = {
1218173,
1218174,
},
["Tir de poubelle"] = {
1218177,
},
["Détonation de brûlefeu imprégnée de Vide"] = {
1218186,
1218190,
},
["[DNT] Cannister Cosmetics"] = {
1218188,
},
["Incrémentation des données de compte"] = {
1218192,
},
["Incrémentation des données de personnage"] = {
1218193,
},
["Huile brûlefeu imprégnée de Vide"] = {
1218194,
1218217,
1218218,
},
["[DNT] Debug - Intermission Sequence"] = {
1218196,
1236808,
},
["[DNT] Cannister Channel"] = {
1218197,
},
["[DNT] Meet Kendo"] = {
1218200,
},
["[DNT] Meet Atom"] = {
1218201,
1218244,
},
["Croque métal"] = {
1218202,
},
["Invocation d’une terreur du Vide liée"] = {
1218206,
},
["[DNT] Summon Random Void Pet"] = {
1218207,
},
["Invocation d’un traqueur du Vide lié"] = {
1218208,
},
["Échelle supérieure 1"] = {
1218213,
},
["Échelle supérieure 2"] = {
1218214,
},
["Échelle supérieure 3"] = {
1218215,
},
["Canalisation de cartouches"] = {
1218222,
},
["Saccage magnétique"] = {
1218224,
1218227,
1218231,
},
["AICast [DNT]"] = {
1218228,
},
["Griffon marqué par le Vide"] = {
1218229,
},
["Fracture du nexus"] = {
1218230,
1226341,
1226607,
1226608,
},
["Punt [DNT]"] = {
1218237,
},
["Cage Opened Ping [DNT]"] = {
1218245,
},
["Floating Skeleton [DNT]"] = {
1218247,
},
["Puissance électrique détraquée"] = {
1218250,
},
["Éternuement répugnant"] = {
1218252,
1218261,
1218263,
1218265,
},
["Jouet à éclair de feu"] = {
1218257,
},
["Coup de poing géant"] = {
1218258,
},
["Déploiement de robot-ferrailleur"] = {
1218259,
},
["Jouet à éclair d’étincelles"] = {
1218260,
},
["Immune Toy [DNT]"] = {
1218262,
},
["Petit coup de poing"] = {
1218273,
},
["Cancel All [DNT]"] = {
1218274,
},
["[DNT] Debug - Intermission Berserk Sequence"] = {
1218284,
},
["[DNT] End Combat Section - Ping"] = {
1218286,
},
["[DNT] Kill Count Stacks"] = {
1218287,
},
["[DNT] Intermission Player Cosmetics"] = {
1218288,
},
["[DNT] Place Aura on Demon Creator"] = {
1218289,
},
["Sol gangrené"] = {
1218290,
1224000,
1231192,
},
["[DNT] Search Credit"] = {
1218292,
},
["Bug cérébral"] = {
1218293,
},
["Patraque"] = {
1218294,
1218298,
},
["Sélection grandissante de Brouillecaboche"] = {
1218297,
},
["Sélection rétrécissante de Brouillecaboche"] = {
1218300,
},
["Prototype de publicité automatique"] = {
1218301,
1218304,
},
["Étalon forgé par le Vide"] = {
1218305,
},
["Mère de meute marquée par le Vide"] = {
1218306,
},
["Coursier du vent marqué par le Vide"] = {
1218307,
},
["Modèle de test d’électroperforation"] = {
1218310,
1218315,
},
["Sélection stylée de Brouillecaboche"] = {
1218311,
},
["[DNT] Incense Cosmetic"] = {
1218312,
},
["Ver d’ombre de Ny’alotha"] = {
1218314,
},
["Corruption des Aspects"] = {
1218316,
},
["Panthère en cristal du Vide"] = {
1218317,
1226650,
},
["Explovide"] = {
1218319,
},
["Create Bugbrain [DNT]"] = {
1218320,
},
["Gazlowe Places the Bombs"] = {
1218324,
},
["Remove Bombs"] = {
1218328,
},
["Shadow Chains [DNT]"] = {
1218331,
},
["Giga coup de jus"] = {
1218332,
},
["Indignation tempétueuse"] = {
1218335,
1218336,
1218337,
},
["[DNT] Splatball Explosion"] = {
1218339,
1218340,
},
["Shrapnel instable"] = {
1218342,
},
["Hémotechnologie améliorée"] = {
1218344,
},
["RTC [DNT]"] = {
1218346,
},
["Fendage de foule"] = {
1218353,
1218354,
1218355,
1218356,
},
["Ensemble : cape de potentiel infini"] = {
1218357,
},
["Andy Test Checklist Player Choice"] = {
1218359,
},
["Cleanup After Cutscene ERD [DNT]"] = {
1218362,
},
["Atelier détraqué"] = {
1218365,
1218377,
1218382,
1218385,
1218386,
1218703,
1220467,
1227423,
1227436,
1227437,
1227438,
1227439,
1227440,
},
["Vacillement temporel"] = {
1218368,
},
["[DNT] Time Flicker"] = {
1218369,
},
["Œil du chaos"] = {
1218378,
},
["Perroquet marqué par le Vide"] = {
1218379,
},
["Scorpide marqué par le Vide"] = {
1218381,
},
["Jeune haut trotteur marqué par le Vide"] = {
1218383,
},
["Add Decor 521 To Storage"] = {
1218384,
},
["[DNT] Diluted Potion of Celerity [Do Not Use]"] = {
1218387,
},
["Célérité mystérieuse"] = {
1218388,
1296483,
},
["[DNT] Concentrated Potion of Celerity [Do Not Use]"] = {
1218389,
},
["Choix de l’arme"] = {
1218391,
},
["Bazooka imprégné de ténèbres"] = {
1218392,
1218398,
},
["Électro-matraque imprégnée de ténèbres"] = {
1218393,
1218399,
},
["Pétards imprégnés de ténèbres"] = {
1218394,
1218400,
},
["Puissant canon imprégné de ténèbres"] = {
1218395,
1218401,
},
["Décapiteur imprégné de ténèbres"] = {
1218396,
1218402,
},
["Call Xal'atath"] = {
1218404,
1218474,
1218480,
},
["Bouclier rituel"] = {
1218407,
1259928,
},
["Évènement répétable – Duos infâmes – Score – Score d’élimination, bonus (après le combat)"] = {
1218408,
},
["[DNT] Xal'atath - Skiff"] = {
1218410,
1218475,
1218481,
},
["Lancer de lame de scie"] = {
1218412,
1218413,
},
["Soupe de palourdes de Terremine authentique"] = {
1218414,
},
["Barge de pêche personnelle"] = {
1218420,
1218424,
1218425,
},
["Feux d’artifice splendides"] = {
1218421,
},
["Faerin  Name Change [DNT]"] = {
1218430,
},
["Joseph Name Change [DNT]"] = {
1218434,
},
["Boutique en boîte"] = {
1218435,
1218436,
},
["Mâchouille de ferraille"] = {
1218438,
},
["D.I.S.C.O."] = {
1218440,
1218446,
},
["Rictus de fer gobelino-mécanique"] = {
1218442,
},
["Rugissement fulminant"] = {
1218447,
},
["[DNT] Diluted Potion of Swiftstrike [Do Not Use]"] = {
1218453,
},
["Frappe rapide mystérieuse"] = {
1218454,
},
["[DNT] Concentrated Potion of Swiftstrike [Do Not Use]"] = {
1218456,
},
["Griffonnage de notes"] = {
1218459,
},
["Salve de tas d’ordures"] = {
1218461,
1218462,
},
["Hoquet gobelino-mécanique"] = {
1218463,
},
["Bon pour la poubelle"] = {
1218464,
},
["Divertissement"] = {
1218467,
1224312,
},
["Large sourire gobelino-mécanique"] = {
1218469,
},
["Machine Gob's Iron Bonk"] = {
1218470,
},
["Rire tonitruant gobelino-mécanique"] = {
1218471,
},
["Profondeurs du barrage"] = {
1218472,
1218473,
},
["Geya'rah Name Change [DNT]"] = {
1218486,
},
["Cartouches à dispersion"] = {
1218488,
1218489,
1218490,
1218491,
1218492,
1218493,
1220445,
1220446,
},
["Gigabombe déchargée"] = {
1218494,
1218982,
1218985,
1218986,
1218987,
1218989,
1218990,
1218991,
1218992,
1226488,
},
["[DNT] Diluted Potion of Tenacity [Do Not Use]"] = {
1218496,
},
["Ténacité mystérieuse"] = {
1218497,
},
["[DNT] Concentrated Potion of Tenacity [Do Not Use]"] = {
1218498,
},
["[DNT] Diluted Potion of Revivification [Do Not Use]"] = {
1218501,
},
["[dnt] Mysterious Revivification"] = {
1218502,
},
["[DNT] Concentrated Potion of Revivification [Do Not Use]"] = {
1218503,
},
["Gigarésidu d’explosion"] = {
1218504,
1218513,
},
["[Do not use]Arcane Beam"] = {
1218510,
1218512,
1218544,
1218568,
1218588,
1218590,
1223618,
1224278,
1224280,
1224283,
1224284,
1224286,
1224288,
1224290,
1225034,
1225086,
1226393,
1228442,
1237198,
},
["[DNT] Object Interact Spell - Content 016 - Ballista"] = {
1218517,
},
["Gigacharge"] = {
1218519,
},
["[DNT] Flute!"] = {
1218520,
},
["Éligible au bonus quotidien"] = {
1218521,
},
["[DNT] Ineligible for First Kill of the Day Bonus [Tracker]"] = {
1218523,
},
["[DNT] Black Hole Implosion"] = {
1218524,
1218690,
1219320,
},
["Bâtonnet variable alourdi"] = {
1218526,
1218529,
1218607,
1219455,
},
["Collecte de la crasse"] = {
1218530,
},
["Festin d’essence"] = {
1218534,
1218538,
1221013,
},
["[DNT] Ballista Fire"] = {
1218535,
},
["Statistiques sur les scores, bonus"] = {
1218536,
},
["Paquet de cartes"] = {
1218537,
1219158,
},
["Mur de garde"] = {
1218539,
},
["Invocation de zone"] = {
1218541,
},
["Inéligible au bonus mystérieux quotidien"] = {
1218542,
},
["Channel: Shadow Void Hands while Kneeling [DNT]"] = {
1218549,
},
["Zone d’expulsion"] = {
1218552,
1218557,
1219466,
1219471,
1224082,
1246113,
},
["Bol de nourriture"] = {
1218559,
1218571,
1218572,
1218580,
1218611,
1218628,
1218629,
1218630,
1218634,
1218637,
},
["[DNT] Object Interact Spell - Content 016 - Ballista - Load"] = {
1218560,
},
["Impact de baliste sureki"] = {
1218561,
},
["Nécroraie capturée au lasso"] = {
1218562,
1218578,
},
["Conversation Aura: Talk/Point/Roar [DNT]"] = {
1218564,
},
["Lâcher de bâtonnet variable alourdi"] = {
1218565,
1218570,
1218573,
1218608,
1218615,
1219344,
1219345,
},
["Palourde de Terremine"] = {
1218567,
},
["[DNT] Skitterling Aura - Has Missile"] = {
1218579,
},
["Lasso: Area Trigger Dummy"] = {
1218581,
},
["[Do not use]Shadow Corruption"] = {
1218584,
1227278,
1238444,
},
["Découpeur énergétique"] = {
1218586,
1218593,
1218668,
1218669,
1237084,
1246104,
1247381,
},
["Kareshi Kutter Cosmetic Spell"] = {
1218591,
},
["[DNT] Charge to Ballista"] = {
1218594,
},
["[DNT] Load Ballista"] = {
1218597,
},
["Prototype de bobine énergétique"] = {
1218600,
1218704,
1218706,
1219081,
1221324,
},
["[DNT] Ballista Missiles"] = {
1218602,
},
["Étreinte glaciale de la mort"] = {
1218603,
},
["Bombardement du Crépuscule"] = {
1218604,
1218605,
1218609,
},
["Refuser l’entrée"] = {
1218610,
1269907,
1269913,
1269947,
},
["Ombre antiaérienne"] = {
1218621,
1218633,
1219000,
1219002,
},
["Scène"] = {
1218622,
},
["Matrice de déplacement"] = {
1218625,
1218626,
1227910,
},
["Âme vacillante"] = {
1218627,
},
["Chaos de missiles"] = {
1218631,
1218696,
},
["Retirer la barrière"] = {
1218640,
},
["[DNT] Xal'atath - Barrier"] = {
1218641,
},
["Chest Picker [DNT]"] = {
1218642,
1218670,
1218671,
1218672,
1218673,
1218674,
1218675,
},
["Pierres de sang"] = {
1218692,
1218698,
},
["Création de pierre de sang"] = {
1218702,
},
["En surcharge"] = {
1218708,
},
["Gonfle sans cesse"] = {
1218712,
},
["Adrénaline explosive"] = {
1218713,
},
["Stimulateur cardiaque improvisé à l’hydroglycérine"] = {
1218714,
},
["Cesse peut-être de gonfler"] = {
1218715,
},
["Échappements de K.U.-J.0."] = {
1218716,
1219410,
},
["Ensemble : tenue de parade des défunts élus"] = {
1218718,
1218719,
1218720,
1218721,
},
["Ensemble : atours des défunts élus"] = {
1218722,
1218723,
1218724,
1218725,
},
["Ensemble : mailles des défunts élus"] = {
1218726,
1218727,
1218728,
1218729,
},
["Ensemble : plaques funéraires des défunts élus"] = {
1218730,
1218731,
1218732,
1218733,
},
["Ensemble : chaînes récupérées de Karazhan"] = {
1218734,
},
["Ensemble : tenue de parade de savoir semperardent"] = {
1218739,
1218740,
1218741,
1218742,
},
["Ensemble : habits du purificateur"] = {
1218743,
1218744,
1218745,
1218746,
},
["Ensemble : héritage d’Azj’Aqir"] = {
1218747,
1218748,
1218749,
1218750,
},
["Ensemble : habits de seconde vue"] = {
1218751,
1218752,
1218753,
1218754,
},
["Ensemble : atours du gardien astral"] = {
1218755,
1218756,
1218757,
1218758,
},
["Ensemble : habits de dissonance enveloppée"] = {
1218759,
1218760,
1218761,
1218762,
},
["Ensemble : tenue de combat lame-du-destin"] = {
1218763,
1218764,
1218765,
1218766,
},
["Ensemble : tenue de combat de Serre-d’Aigle"] = {
1218767,
1218768,
1218769,
1218770,
},
["Ensemble : tenue de parade des éléments enchaînés"] = {
1218771,
1218772,
1218773,
1218774,
1218775,
},
["Ensemble : harnois de bataille de wyrm de l’effroi"] = {
1218776,
1218777,
1218778,
1218779,
},
["Ensemble : harnois de bataille du généralissime"] = {
1218780,
1218781,
1218782,
1218783,
},
["Ensemble : harnois de guerre de l’Aspect d’obsidienne"] = {
1218784,
1218785,
1218786,
1218787,
},
["Ensemble : tenue de parade de la tempête arcanique"] = {
1218788,
1218789,
1218790,
1218791,
},
["Ensemble : habits d’absolution totale"] = {
1218792,
1218793,
1218794,
1218795,
},
["Ensemble : grande tenue diabolique"] = {
1218796,
1218797,
1218798,
1218799,
},
["Ensemble : armure du fléau des démons"] = {
1218800,
1218801,
1218802,
1218803,
},
["Ensemble : grande tenue cœur-de-tempête"] = {
1218804,
1218805,
1218806,
1218807,
},
["Ensemble : tenue de combat de Xuen"] = {
1218808,
1218809,
1218810,
1218811,
},
["Ensemble : armure de tueur carnassier"] = {
1218812,
1218813,
1218814,
1218815,
},
["Ensemble : armure de traqueur sauvage"] = {
1218816,
1218817,
1218818,
1218819,
},
["Ensemble : tenue de parade du Brise-ciel"] = {
1218820,
1218821,
1218822,
1218823,
},
["Ensemble : équipement du gardien de la tombe"] = {
1218824,
1218825,
1218826,
1218827,
},
["Ensemble : armure radieuse du porteur de Lumière"] = {
1218828,
1218829,
1218830,
1218831,
},
["Ensemble : armure d’assaut titanesque"] = {
1218832,
1218833,
1218834,
1218835,
},
["Ensemble : tenue de parade runeliée"] = {
1218836,
1218837,
1218838,
1218839,
},
["Ensemble : grande tenue du séraphin doré"] = {
1218840,
1218841,
1218842,
1218843,
},
["Ensemble : tenue de parade de l’inquisiteur sinistre"] = {
1218844,
1218845,
1218846,
1218847,
},
["Ensemble : habit du faucheur gangrené"] = {
1218848,
1218849,
1218850,
1218851,
},
["Ensemble : tenue de combat de Mantelours"] = {
1218852,
1218853,
1218854,
1218855,
},
["Ensemble : tenue de combat de Chi Ji"] = {
1218856,
1218857,
1218858,
1218859,
},
["Ensemble : tenue de parade du brigand audacieux"] = {
1218860,
1218861,
1218862,
1218863,
},
["Ensemble : semblance du traqueur de serpent"] = {
1218864,
1218865,
1218866,
1218867,
},
["Ensemble : atours des esprits vénérés"] = {
1218868,
1218869,
1218870,
1218871,
},
["Ensemble : armure de Noirsillage"] = {
1218872,
1218873,
1218874,
1218875,
},
["Ensemble : harnois de bataille de l’avant-garde de la Lumière"] = {
1218876,
1218877,
1218878,
1218879,
},
["Ensemble : tenue de combat du mastodonte"] = {
1218880,
1218881,
1218882,
1218883,
},
["Ensemble : habits de tissevil"] = {
1218884,
},
["Ensemble : tenue de combat de démon du Néant"] = {
1218885,
},
["Ensemble : cotte d’écailles des Ered’ruin"] = {
1218886,
},
["Ensemble : armure de plaques xorothienne"] = {
1218887,
},
["Ensemble : habits flambe-mana"] = {
1218888,
},
["Ensemble : étoffe-terreur de sorcière des mers"] = {
1218889,
},
["Ensemble : robes de Tombelune"] = {
1218890,
},
["Ensemble : tenue de combat de traque de peau-d’effroi"] = {
1218891,
},
["Ensemble : manteau en noctepeau"] = {
1218892,
},
["Ensemble : ossepeau du val d’Ambre"] = {
1218893,
},
["Ensemble : chaînes de l’étreinte du Cauchemar"] = {
1218894,
},
["Ensemble : chaînes de Helheim"] = {
1218895,
},
["Ensemble : liens de sombreguet"] = {
1218896,
},
["Ensemble : plaque argentée de Suramar"] = {
1218897,
},
["Ensemble : métal de plongée de Jandvik"] = {
1218898,
},
["Ensemble : armure d’hélioplaques de défense des lignes telluriques"] = {
1218899,
},
["Ensemble : vêture d’âmes empruntées"] = {
1218900,
},
["Ensemble : habits de serment sanguin"] = {
1218901,
},
["Ensemble : grande tenue de l’éternité nocturne"] = {
1218902,
},
["Ensemble : liens de la chair affamée"] = {
1218903,
},
["Ensemble : peaux assoiffées"] = {
1218904,
},
["Ensemble : semblance du traqueur nocturne"] = {
1218905,
},
["Ensemble : armure de l’élue du Ciel-Père"] = {
1218906,
},
["Ensemble : cotte de mailles en corvacier"] = {
1218907,
},
["Ensemble : cotte d’écailles de la nuit dévorante"] = {
1218908,
},
["Ensemble : plaques de vaillance forgées dans l’honneur"] = {
1218909,
},
["Ensemble : harnois de bataille de forge-sang"] = {
1218910,
},
["Ensemble : plaques gangrenées en forge-nuit"] = {
1218911,
},
["Ensemble : robes rêvemarquées verdoyantes"] = {
1218912,
},
["Ensemble : robes rêvemarquées flamboyantes"] = {
1218913,
},
["Ensemble : habits de garde-rêves"] = {
1218914,
},
["Ensemble : habits de cherche-rêve"] = {
1218915,
},
["Ensemble : robes nocterunes"] = {
1218916,
},
["Ensemble : robes de rune terrestre"] = {
1218917,
},
["Ensemble : robes de rune céleste"] = {
1218918,
},
["Ensemble : gardebalafre dorée de tuerie"] = {
1218919,
},
["Ensemble : gardebalafre argentée de tuerie"] = {
1218920,
},
["Ensemble : tenue de combat tachée de gangresang"] = {
1218921,
},
["Ensemble : atours de bataille d’écume des mers"] = {
1218922,
},
["Ensemble : atours de bataille de pille-clairière"] = {
1218923,
},
["Ensemble : brigandine de garde-ciel"] = {
1218926,
},
["Ensemble : brigandine de garde-océan"] = {
1218928,
},
["Ensemble : écailles de bataille du jarl"] = {
1218929,
},
["Ensemble : nécessaire de chasse au drake émeraude"] = {
1218930,
},
["Ensemble : nécessaire de chasse au drake rubis"] = {
1218931,
},
["Ensemble : écailles marquées par la corruption"] = {
1218932,
},
["Ensemble : cotte de mailles runiques solnée"] = {
1218933,
},
["Ensemble : écailles de dragon des Hauts-Pics"] = {
1218934,
},
["Ensemble : écailles de dragon arborêves"] = {
1218935,
},
["Ensemble : écailles de dragon brise-terre"] = {
1218936,
},
["Ensemble : écailles de dragon du ver-de-flamme"] = {
1218937,
},
["Ensemble : cornes de bataille du jarl"] = {
1218939,
},
["Ensemble : harnais de guerre de champion de la tempête"] = {
1218940,
},
["Ensemble : harnais de guerre de Val’kyr"] = {
1218941,
},
["Ensemble : plaques de garde émeraude de défense du Rêve"] = {
1218942,
},
["Ensemble : plaques ailées de champion du Valhalas"] = {
1218943,
},
["Ensemble : armure plaie-des-démons argusséenne"] = {
1218944,
},
["Ensemble : peaux stygiennes"] = {
1218945,
},
["Ensemble : habits du sacrifice d’Érédath"] = {
1218946,
},
["Ensemble : harnois de bataille doré de la garde antoréenne"] = {
1218947,
},
["Ensemble : armure ancestrale des Sancteforge (or sacré)"] = {
1218949,
},
["Ensemble : armure ancestrale des Sancteforge (sertie d’hologemmes)"] = {
1218950,
},
["Ensemble : armure ancestrale des Sancteforge (vengeance cramoisie)"] = {
1218951,
},
["Ensemble : armure ancestrale des Shal’dorei (rouge vignoble)"] = {
1218952,
},
["Ensemble : tenue de parade de parle-runes de Hrydshal"] = {
1218953,
},
["Ensemble : grande tenue du val du Croissant"] = {
1218954,
},
["Ensemble : robe de sombrevin royal"] = {
1218955,
},
["Ensemble : tenue de parade d’étude des lignes telluriques"] = {
1218956,
},
["Ensemble : peaux de Haut-Roc"] = {
1218957,
},
["Ensemble : armure de Haustvelt en cuir"] = {
1218958,
},
["Ensemble : habits en noirepeau"] = {
1218959,
},
["Ensemble : nécessaire de rôdeur de Llothien"] = {
1218960,
},
["Ensemble : tenue de combat de peurépine"] = {
1218961,
},
["Ensemble : écailles du souvenir de l’éternité"] = {
1218962,
},
["Ensemble : armure laminaire issue-des-tempêtes"] = {
1218963,
},
["Ensemble : écailles de rivière de Haut-Roc"] = {
1218964,
},
["Ensemble : garde d’os du Pic-Tonnerre"] = {
1218965,
},
["Ensemble : galons d’universitaire de Nar’thalas"] = {
1218966,
},
["Ensemble : harnois de bataille de Kal’delar"] = {
1218967,
},
["Ensemble : tenue de parade funéraire vrykule"] = {
1218968,
},
["Ensemble : armure de chante-destin en étoffe"] = {
1218969,
},
["Ensemble : armure du gardien d’Arinor en cuir"] = {
1218970,
},
["Ensemble : cotte de mailles du disciple d’Oronaar"] = {
1218971,
},
["Ensemble : armure de plaques du garde du Prétoire"] = {
1218972,
},
["Ensemble : tenue de parade de prêtrise divisée"] = {
1218973,
},
["Ensemble : armure chancrelune en cuir"] = {
1218974,
},
["Ensemble : tenue de combat ruine-sanctuaire"] = {
1218975,
},
["Ensemble : harnois de guerre brise-lune"] = {
1218976,
},
["Ensemble : soies stygiennes"] = {
1218977,
},
["Ensemble : harnois de bataille garothi"] = {
1218978,
},
["Positification"] = {
1218999,
},
["[DNT] Pick Up Missile"] = {
1219001,
},
["Déplacement par transporteur arcanique"] = {
1219009,
1219119,
1241535,
1241544,
},
["Négatification"] = {
1219011,
},
["Appliquer l’aura affichée"] = {
1219015,
},
["À bord d’un G-99 Ventraterre"] = {
1219017,
},
["[DNT]Boss check stack of aura"] = {
1219023,
},
["[Do not use][DNT]Summon"] = {
1219025,
1219027,
1219028,
1219048,
1219051,
},
["Contrôleur de déplacement du filtre arcanique"] = {
1219032,
1219033,
},
["Dés enflammés"] = {
1219035,
},
["Warlock Affliction 11.1 Class Set 4pc"] = {
1219036,
},
["Décharge d’énergie statique"] = {
1219041,
},
["Catastr’explosion polarisée"] = {
1219047,
},
["[Do not use]Soul Energy"] = {
1219049,
},
["Extraction obtenue"] = {
1219050,
},
["Redémarrage des circuits"] = {
1219062,
1226890,
1226891,
},
["[DNT] Prelaunch 02 Rift Event"] = {
1219064,
},
["[DNT] Prelaunch Skybox Changer"] = {
1219065,
},
["[DNT] Mouthpiece Visual State"] = {
1219067,
},
["Invocation de Myi Koo"] = {
1219070,
1228043,
},
["Brèche abyssale"] = {
1219074,
1219075,
1219078,
1219210,
1234562,
1234563,
1234811,
1234845,
},
["Invocation de découpeur"] = {
1219084,
},
["Morsure incendiaire"] = {
1219088,
1219089,
},
["[Do not use]Follow my command"] = {
1219091,
},
["Explosion végétale"] = {
1219092,
},
["Lancer de benne"] = {
1219094,
1219096,
1219097,
1219116,
1219117,
},
["Tas de boue"] = {
1219102,
},
["Zap-clap de Gigazap"] = {
1219103,
},
["Médicoptère imprégné de ténèbres"] = {
1219104,
1220488,
1220539,
1220592,
1220605,
1220641,
},
["Manœuvre préventive"] = {
1219122,
},
["Genouillée"] = {
1219126,
},
["Ping Striders (DNT)"] = {
1219154,
},
["Bug"] = {
1219157,
},
["Taillade d’éviscération"] = {
1219163,
},
["Invocation de résidu du Vide"] = {
1219167,
},
["Abysses perpétuels"] = {
1219171,
},
["<DNT> area trigger summon maintain"] = {
1219177,
},
["[DNT] Ping Unit"] = {
1219186,
},
["Publicitaire de l’Oasis"] = {
1219196,
},
["Raclée de Myi Koo"] = {
1219197,
},
["Qu’elles sont adorables !"] = {
1219202,
1219203,
},
["Rugissement de berserker"] = {
1219209,
1227751,
},
["Brèche de l’âme"] = {
1219212,
},
["Adopter une genouillée !"] = {
1219213,
1219214,
},
["Faire un don !"] = {
1219215,
},
["Faire un don à l’Oasis !"] = {
1219216,
},
["Venir à l’Oasis"] = {
1219218,
},
["Venir à l’Oasis !"] = {
1219219,
},
["Scène ligne temporelle La KapitalRisk agit"] = {
1219220,
},
["Porter un panneau"] = {
1219240,
},
["Bloqueur de Myi Koo"] = {
1219251,
},
["Q4 Complete [DNT]"] = {
1219259,
},
["Arcanocanon d’oblitération"] = {
1219263,
1219346,
1219347,
1219439,
1233999,
1252407,
},
["Fléau des Aspects"] = {
1219265,
},
["Soundwave Cosmetic"] = {
1219268,
},
["Destruction de l’ampli"] = {
1219271,
},
["Amp Destroyed"] = {
1219272,
},
["Breaking Control"] = {
1219273,
},
["[DNT] Vehicle Explodes"] = {
1219276,
1219277,
},
["Éliminateur de vermine de gallybrouzoufs"] = {
1219278,
1219279,
1219280,
1219281,
1229331,
},
["Plaque expérimentale"] = {
1219283,
1225927,
1225928,
},
["Appel de sbires"] = {
1219284,
},
["DEBUG Attack Speed"] = {
1219285,
},
["Commandes de gigacharge"] = {
1219287,
},
["CoT Stratholme Skip [DNT]"] = {
1219292,
},
["Dernière chance de fangemancien"] = {
1219294,
1219296,
1219301,
1219314,
},
["Porter un baril de carburant"] = {
1219297,
},
["Contrat à paie doublée"] = {
1219298,
},
["Fangepocalypse"] = {
1219299,
},
["Enfant des flammes"] = {
1219307,
},
["Traits surchargés"] = {
1219309,
1219311,
1219313,
1230167,
},
["Summon Shadowguard Assassin"] = {
1219310,
1219371,
1219372,
},
["Hmm, un taco…"] = {
1219312,
},
["[DNT] Swarm Summon"] = {
1219315,
},
["Évènement : apparition d’Arthas"] = {
1219316,
},
["[DNT] Swarm Summon - Periodic Aura"] = {
1219317,
},
["Électricité rayonnante"] = {
1219318,
1219319,
1219322,
1227443,
},
["Inversion du destin"] = {
1219323,
},
["Quest Push: Ascent of the Lich King [DNT]"] = {
1219324,
},
["Pompous Mage Add Name Override [DNT]"] = {
1219327,
},
["Invocation de masse du Vide"] = {
1219328,
},
["ID de la faction : Alliance"] = {
1219330,
},
["Dernière explosion de gallybrouzoufs"] = {
1219331,
1219333,
},
["Swimming [DNT]"] = {
1219332,
},
["Pompous Mage Add Name Override Refresh [DNT]"] = {
1219335,
},
["Bombe nulle – Inversion"] = {
1219336,
},
["Déguisement en commercialiste"] = {
1219339,
},
["[DNT] Sylvanas Shoots Bow - Missile"] = {
1219341,
},
["Ping d’assassin"] = {
1219349,
},
["Trait de décharge"] = {
1219350,
},
["Résidu de mana puissant"] = {
1219354,
1223313,
},
["Atterrissage ardent"] = {
1219366,
1252548,
},
["Récupérer un foyer orné en pierre"] = {
1219380,
},
["Add Decor 81 To Storage"] = {
1219381,
},
["Recyclage de roquettes"] = {
1219384,
1219385,
1219386,
},
["Vengeance des poissons"] = {
1219391,
1219398,
},
["Frétillement de poisson"] = {
1219393,
1219395,
},
["Gelée baveuse"] = {
1219405,
},
["Lien de belluaire"] = {
1219416,
1219417,
},
["Alliages à faible entropie"] = {
1219430,
},
["Holding Kaja Pack [DNT]"] = {
1219431,
},
["Mise en évidence de preuve"] = {
1219435,
},
["Add Decor 386 To Storage"] = {
1219437,
},
["Départs de feu"] = {
1219438,
1219442,
1219445,
1219446,
1219447,
1219448,
},
["Matrices manifestes"] = {
1219449,
1219450,
1219459,
1226752,
},
["[DNT] Diruj Void Glass Explode"] = {
1219451,
},
["Holding Potion [DNT]"] = {
1219453,
},
["[DNT] Dismount Jump Charge"] = {
1219456,
},
["Plat du jour"] = {
1219458,
},
["KCtP: Arrive at Arathi [DNT]"] = {
1219460,
},
["Cosmetic - Sleep Zzz (Breath)"] = {
1219463,
},
["Évènement répétable – Duos infâmes – Pancarte de zeppelin"] = {
1219464,
},
["Holding Bomb Up [DNT]"] = {
1219469,
},
["Goblin Hold KajaCola [DNT]"] = {
1219473,
},
["Bombe de « connaissance »"] = {
1219477,
},
["Griffes de faille"] = {
1219482,
1219535,
},
["[DNT]Disapproval of the Crowd"] = {
1219489,
1219490,
},
["Boire de la vase"] = {
1219492,
1219497,
},
["VFX"] = {
1219495,
1259912,
1264103,
},
["Weapons Visual [DNT]"] = {
1219498,
},
["Annuler la conversation pendant la visite"] = {
1219502,
},
["Chevaucheuse imprégnée de ténèbres"] = {
1219508,
},
["Chevaucheur imprégné de ténèbres"] = {
1219509,
},
["Revolution Waiver [DNT]"] = {
1219525,
},
["Impressionnant"] = {
1219527,
},
["[DNT]Chromatic Dragon Sleep Aura"] = {
1219530,
},
["Volée d’éradication"] = {
1219531,
1219532,
1219605,
1219607,
1219611,
1229387,
1229761,
1229762,
1241142,
1249211,
},
["Javelot de lien"] = {
1219536,
1219537,
1219704,
1220671,
1220691,
1221542,
1221544,
1221561,
1221562,
1231852,
1234857,
1234860,
1236126,
1236130,
1239487,
1244459,
},
["Frappe de téléportation"] = {
1219542,
1220384,
1220386,
1220390,
1220427,
1220468,
1227137,
1227142,
1227144,
1227148,
1227152,
1227900,
1227918,
1228501,
1239281,
1240810,
1242061,
1242085,
},
["Annuler l’incantation : Défi"] = {
1219546,
},
["[DNT] Challenge"] = {
1219547,
},
["Repeatable Event - Dastardly Duos - Spotlight - Bunny"] = {
1219556,
},
["[DNT] Achievement Disqualified"] = {
1219559,
},
["Act 1 - Q05 - Stay Awhile RP Chat Bubble [DNT]"] = {
1219560,
},
["Corporéalisation"] = {
1219561,
},
["[DNT] Void Dissolve Out 3 sec"] = {
1219562,
},
["[DNT] Void Power Tracker"] = {
1219564,
},
["[DNT] Void Power - Summon Missile"] = {
1219565,
},
["[DNT] Void Power - On Death, Cast Summon X(Points) Times"] = {
1219582,
},
["[DNT] Void Power - Target Creature Dest"] = {
1219583,
},
["Crabombe"] = {
1219588,
1219627,
1219628,
},
["<DNT> Package"] = {
1219589,
},
["Trace du codex encre-lié"] = {
1219592,
},
["[DNT] Void Power Credit"] = {
1219593,
},
["[DNT] Void Power Visual"] = {
1219594,
},
["<DNT> Delay"] = {
1219595,
1219621,
1219622,
1219624,
1219695,
1220726,
1226751,
},
["[DNT] Void Power - Summon Void Orb"] = {
1219596,
},
["Revers abyssal"] = {
1219598,
1219599,
},
["Klaxon"] = {
1219600,
1219601,
1219602,
1219603,
1219604,
},
["Agrandissement par Ve’nari"] = {
1219606,
1219610,
1219615,
1219625,
},
["Bouton d’extraction d’urgence"] = {
1219608,
},
["Lancer de crochet"] = {
1219612,
1251320,
},
["11.2.9 - Housing Endeavors - Gather Dragon Isles - (JKM)"] = {
1219619,
},
["Doucepatte grincheux"] = {
1219626,
},
["Complément de grimoire"] = {
1219629,
1303857,
},
["[DNT] Summon Broodlings"] = {
1219635,
},
["[DNT] Send Event: Q04a+b Accepted"] = {
1219644,
},
["Cible de revers"] = {
1219645,
1219649,
},
["[DNT] Cosmetic - Chair Missile"] = {
1219651,
},
["[DNT] Cosmetic - Lightning Strike"] = {
1219654,
},
["Punch « ignifugé »"] = {
1219656,
},
["Abandon Accept - Flying Segment"] = {
1219659,
},
["[DNT] NI Underway"] = {
1219660,
},
["Soda « antichoc »"] = {
1219665,
},
["Téléportation au camp"] = {
1219666,
},
["[DNT] AICast - Stabilizing"] = {
1219668,
},
["Hors piste"] = {
1219672,
},
["Summon Lash'ir [DNT]"] = {
1219677,
},
["Maintain Summon: Lash'ir [DNT]"] = {
1219681,
},
["[DNT] Delayed Zone Aura Updater"] = {
1219683,
},
["Fatuité"] = {
1219684,
1219685,
1219690,
},
["Automate activé"] = {
1219687,
1223364,
},
["Légende des clés obtenue"] = {
1219688,
},
["Fail - Visual [DNT]"] = {
1219689,
},
["Fail - Message [DNT]"] = {
1219691,
},
["Enter Phase Diving"] = {
1219692,
},
["<DNT> Start Task"] = {
1219694,
},
["[DNT] NI - Desolace"] = {
1219697,
},
["Transissement"] = {
1219698,
},
["En son pouvoir"] = {
1219699,
},
["Exit Phase Diving"] = {
1219701,
1233909,
},
["Port to Camp (visual on porter)"] = {
1219702,
},
["Chèvre de monte noire tachetée"] = {
1219705,
},
["Lancer la campagne des chroniques d’Arthas"] = {
1219709,
1285801,
},
["Repeatable Event - Dastardly Duos - Port to Camp (prompt)"] = {
1219714,
},
["Attaque à mains nues"] = {
1219715,
1248474,
},
["Collision frontale"] = {
1219717,
},
["Célérité d’azur"] = {
1219723,
},
["Traque…"] = {
1219725,
},
["Agent d’entretien d’Om"] = {
1219730,
1219735,
},
["Act 2 - Q03 - Devouring Seeker - Searching for Enemies 01 [DNT]"] = {
1219734,
},
["Trigger KC after delay [DNT]"] = {
1219738,
},
["[DNT] Cancel Play Scene due to mountup"] = {
1219739,
},
["Chute du Vide"] = {
1219746,
1241317,
1250982,
1250993,
1250994,
1258880,
1258881,
1258882,
1258883,
1266786,
1269160,
},
["[DNT] Scattered Rubbish"] = {
1219750,
1219765,
},
["Tim's Test Aoe Spell"] = {
1220373,
},
["11.2.7 - Horde Housing District - Test Endeavor - Reset Gather Quest - (JKM)"] = {
1220374,
},
["[DNT] Warrant Flyer"] = {
1220378,
1220383,
1220387,
1221185,
1222132,
},
["Revers cristallin"] = {
1220379,
1227542,
},
["Fire Bolt (DNT)"] = {
1220380,
},
["[DNT] Energy"] = {
1220385,
1228866,
1230196,
1305046,
},
["Révélation chaotique"] = {
1220388,
1220389,
1220393,
},
["Co’lathé chaud"] = {
1220391,
},
["Revers fracassant"] = {
1220394,
1220395,
1227376,
1239848,
},
["[DNT] Piloting Scouting Creature - Maintain"] = {
1220402,
1231304,
},
["[DNT] Piloting Scouting Creature - Summon"] = {
1220403,
1231306,
},
["[DNT] Override Name: Brave Revolutionary"] = {
1220404,
},
["[DNT] Override Name: Darkfuse Riotsquasher"] = {
1220405,
},
["[DNT] Piloting Scouting Creature - Flight Aura"] = {
1220412,
},
["Turbochargement"] = {
1220413,
1220871,
},
["Cosmetic - Frozen Anim Book Read, top only"] = {
1220414,
},
["Turbo-activation"] = {
1220415,
},
["[DNT] Return to Locus Point"] = {
1220417,
},
["Ethereal Anim Replacement [DNT]"] = {
1220440,
},
["Repeatable Event - Dastardly Duos - Gravestone"] = {
1220444,
},
["[DNT] Bag Counter - Purple"] = {
1220450,
},
["[DNT] Bag Counter - Green"] = {
1220455,
},
["[DNT] Bag Counter - Blue"] = {
1220458,
},
["Météore du Vide"] = {
1220469,
1220484,
},
["Déchets putrides d’as de la casse"] = {
1220481,
1220483,
},
["Assaut surchargé"] = {
1220482,
1220485,
},
["Protocole : épuration"] = {
1220487,
1220489,
1220512,
1220553,
1220554,
1220555,
1220589,
1220610,
1220618,
1220981,
1220982,
1224074,
1224205,
1224282,
1224296,
1224305,
1224420,
1228077,
},
["Pillard du cartel Xy"] = {
1220493,
},
["Édifice éruptif"] = {
1220494,
1220500,
},
["Annuler les bulles de Forgefer"] = {
1220495,
},
["Annuler les bulles d’Orgrimmar"] = {
1220504,
},
["Brutalité hurlante"] = {
1220506,
},
["Lancer musclé abyssal"] = {
1220508,
1220644,
},
["Spellbook Death Replacement (DNT)"] = {
1220509,
},
["[DNT] Quest - Delay Aura"] = {
1220522,
},
["Récupérer un mur intérieur étroit d’Orgrimmar"] = {
1220524,
},
["Récupérer une porte intérieure d’Orgrimmar"] = {
1220525,
},
["Récupérer un mur intérieur d’Orgrimmar"] = {
1220526,
},
["Scène de la ligne temporelle Plus de Sang noir"] = {
1220527,
},
["[DNT] Z2 Quest Accept"] = {
1220528,
},
["[DNT] Timer - Pause Aura"] = {
1220530,
},
["Un de trop"] = {
1220531,
1220590,
},
["Bombe à fragmentation instable"] = {
1220541,
1220544,
1220549,
1220551,
1221224,
1228266,
},
["[DNT] RDDelve: Teleport"] = {
1220547,
},
["[DNT] RDDelve: Fade to Black"] = {
1220548,
},
["[DNT] Apply Stacking Buff - Monsters Only"] = {
1220569,
},
["Satiété de combat"] = {
1220570,
1220572,
},
["[DNT] Apply Void Power Tracking Buff - Players Only"] = {
1220571,
},
["[DNT] Void Power Applicator"] = {
1220573,
1266007,
},
["Récupérer un pilier intérieur rond d’Orgrimmar"] = {
1220575,
},
["Récupérer un pilier intérieur carré d’Orgrimmar"] = {
1220576,
},
["Défier Torentia"] = {
1220583,
},
["Vers les steppes Ardentes"] = {
1220587,
},
["[DNT] Debug - Empty Amp Power"] = {
1220593,
},
["Cancel Activation Auras [DNT]"] = {
1220597,
},
["Récupérer un pilier intérieur de Hurlevent"] = {
1220599,
},
["Récupérer un mur intérieur étroit de Hurlevent"] = {
1220600,
},
["Récupérer un mur intérieur de Hurlevent"] = {
1220601,
},
["Récupérer une porte intérieure de Hurlevent"] = {
1220603,
},
["Act 2 - Q07 - Portation Tag Area Trigger [DNT]"] = {
1220607,
},
["Consommer le cachet"] = {
1220609,
1220766,
},
["Puissance de bronze"] = {
1220615,
},
["Potion prise"] = {
1220616,
},
["[DNT] Torentia Key Cosmetic"] = {
1220619,
},
["Canette d’Ampli"] = {
1220620,
},
["Bouteille d’invisibilité"] = {
1220621,
1234058,
},
["Consommer le cachet de Torentia"] = {
1220622,
},
["Fiole de soins"] = {
1220625,
},
["11.1 Raid - Undermine - Boss - Arena - Mechasaur - Sound Crusher"] = {
1220628,
},
["11.1.5 Repeatable Event - Dastardly Duos - Potion - Goblet"] = {
1220629,
},
["Kill Credit Timer 03 [DNT]"] = {
1220631,
},
["M.A.G.N.O. Spawn [DNT]"] = {
1220633,
},
["Channel: Cosmic Void Beam to Target Control Metal [DNT]"] = {
1220634,
},
["Analyse d’identité"] = {
1220636,
1220638,
1220709,
1223908,
},
["Clone d’identité"] = {
1220639,
},
["Effilochage du Vide"] = {
1220640,
},
["Clés résistantes"] = {
1220643,
},
["Porte la marque de « recyclage »"] = {
1220648,
},
["Sable du temps horrifiant"] = {
1220660,
},
["Sables du temps horrifiants"] = {
1220661,
1220690,
1232931,
},
["Allégeance corrompue"] = {
1220663,
},
["Heurtoir surchargé"] = {
1220664,
1220665,
},
["Flamestrike [DNT]"] = {
1220667,
1220673,
},
["[DNT] Cosmetic Weapon Enchant"] = {
1220676,
},
["Nourriture commandée prise"] = {
1220681,
},
["11.1.5 Repeatable Event - Dastardly Duos - Ordered Food - 01"] = {
1220682,
},
["11.1.5 Repeatable Event - Dastardly Duos - Ordered Food - 02"] = {
1220688,
},
["11.1.5 Repeatable Event - Dastardly Duos - Ordered Food - 03"] = {
1220689,
},
["11.1.5 Repeatable Event - Dastardly Duos - Order Food - 01"] = {
1220692,
},
["11.1.5 Repeatable Event - Dastardly Duos - Order Food - 02"] = {
1220695,
},
["11.1.5 Repeatable Event - Dastardly Duos - Order Food - 03"] = {
1220696,
},
["[DNT] Eject Tarbonara"] = {
1220698,
},
["[DNT] Eject Landro"] = {
1220699,
1221737,
},
["[DNT] Eject End Ping"] = {
1220705,
},
["[DNT] Cosmetic Broker Nervous"] = {
1220710,
},
["[DNT] Undermine: Play IGC"] = {
1220713,
},
["[DNT] Teleport High Roller Suite"] = {
1220718,
},
["Add Decor 533 To Storage"] = {
1220719,
},
["Add Decor 534 To Storage"] = {
1220721,
},
["Add Decor 535 To Storage"] = {
1220724,
},
["Add Decor 536 To Storage"] = {
1220725,
},
["Glyphe arcanique volatil"] = {
1220727,
},
["Act 2 - Q08 - Cancel Quest Auras by Label [DNT]"] = {
1220728,
},
["Pierre de foyer explosive"] = {
1220729,
},
["Scene Delay [DNT]"] = {
1220730,
1229054,
},
["[DNT] Devouring Host - Control Metalled"] = {
1220734,
1233171,
1233202,
1252514,
1278076,
1279587,
},
["Revitalisation mystérieuse"] = {
1220736,
},
["[DNT] Singed"] = {
1220737,
},
["Barrière surpuissante"] = {
1220739,
1220755,
1220758,
1221107,
},
["Équipement ursin"] = {
1220753,
},
["Torq à emporter"] = {
1220759,
1220760,
},
["Cartouches du Mékingénieur"] = {
1220761,
},
["[DNT] Cool Move"] = {
1220762,
1232022,
},
["Détonation organisée"] = {
1220763,
},
["Fusendo à emporter"] = {
1220767,
1220768,
},
["JdR Bulle de dialogue de Monte Gazleu MBB"] = {
1220771,
},
["Invocation de gangreseigneur"] = {
1220773,
},
["[DNT] Terminas Scry"] = {
1220774,
},
["Resisting Vesheen's Power - Send Event for Assist Arator Boss Whisper [DNT]"] = {
1220775,
},
["[DNT] Terminas Trap - Jump"] = {
1220778,
},
["Menottes explosives à verrouillage auto"] = {
1220781,
1220784,
1220791,
},
["[DNT] Woozy"] = {
1220782,
},
["[DNT] Terminas Trap - Teleport + Credit"] = {
1220783,
},
["<DNT> Valid for Rewards"] = {
1220785,
},
["Coffre à pourboire socialement attendu"] = {
1220786,
},
["Coffre à pourboire généreux"] = {
1220787,
},
["Coffre à pourboire extravagant"] = {
1220789,
},
["Act 2 - Q08 - Resisting Vesheen's Power - Player Version 02 - Apply to Arator [DNT]"] = {
1220793,
},
["<DNT> Delay Procedural"] = {
1220794,
},
["<DNT> Delay T3"] = {
1220795,
},
["<DNT> Delay T4"] = {
1220796,
},
["<DNT> Delay T5"] = {
1220797,
},
["<DNT> Delay T6"] = {
1220798,
},
["<DNT> Delay T7"] = {
1220799,
},
["<DNT> Delay T8"] = {
1220800,
},
["<DNT> Delay T9/16"] = {
1220801,
},
["<DNT> Delay T10"] = {
1220802,
},
["<DNT> Delay T11"] = {
1220803,
},
["<DNT> Delay T12"] = {
1220804,
},
["<DNT> Delay T13"] = {
1220805,
},
["<DNT> Delay T14"] = {
1220806,
},
["[DNT] Toolbox Thrown"] = {
1220807,
1220831,
},
["<DNT> Delay T17"] = {
1220808,
},
["<DNT> Delay T18"] = {
1220809,
},
["<DNT> Delay T19"] = {
1220810,
},
["<DNT> Delay T20"] = {
1220811,
},
["<DNT> Delay T22"] = {
1220812,
},
["<DNT> Delay T23"] = {
1220813,
},
["<DNT> Delay T24"] = {
1220814,
},
["<DNT> Delay T25"] = {
1220816,
},
["<DNT> Delay T26"] = {
1220817,
},
["<DNT> Delay T27"] = {
1220818,
},
["<DNT> Delay T28"] = {
1220819,
},
["<DNT> Delay T30"] = {
1220820,
},
["<DNT> Delay T32"] = {
1220821,
},
["<DNT> Delay T33"] = {
1220822,
},
["<DNT> Delay T34"] = {
1220823,
},
["<DNT> Delay T36"] = {
1220824,
},
["<DNT> Delay T37"] = {
1220825,
},
["<DNT> Delay T38"] = {
1220826,
},
["<DNT> Delay T39"] = {
1220827,
},
["<DNT> Delay T40"] = {
1220828,
},
["Frais de découverte"] = {
1220833,
1220837,
1220838,
1220839,
},
["Craboum"] = {
1220834,
},
["Rerouteur de pipeline du Gallagio"] = {
1220840,
},
["Défaillance des commandes"] = {
1220846,
},
["Violetissement"] = {
1220849,
},
["Verdissement"] = {
1220851,
},
["Act 2 - Q08 - Cancel Resisting Vesheen's Power - Player Version 02 - Apply to Arator [DNT]"] = {
1220852,
},
["Acarus des rebuts affamé"] = {
1220857,
},
["Effacer l’apparence du personnage-joueur"] = {
1220860,
},
["[DNT] Teleport Aquarium"] = {
1220861,
},
["JdR Bulle de dialogue de Grimla VAU"] = {
1220863,
},
["[DNT] Arena Force Reaction - Unfriendly"] = {
1220865,
},
["C.H.E.T.T."] = {
1220870,
1221183,
},
["Déflagration mystérieuse"] = {
1220872,
},
["[DNT] Player in Arena"] = {
1220875,
},
["[DNT] High Stacks"] = {
1220878,
},
["[DNT] Med Stacks"] = {
1220879,
},
["[DNT] Low Stacks"] = {
1220880,
},
["[DNT] Incorporeal"] = {
1220887,
1299285,
},
["Entaille bondissante"] = {
1220889,
},
["Électrosystème mystérieux"] = {
1220895,
},
["Électrosystème"] = {
1220896,
},
["Act 2 - Q09 - Stay Awhile RP Chat Bubble [DNT]"] = {
1220898,
},
["[DNT] Ready Spellcast"] = {
1220964,
1252369,
1252370,
1252371,
},
["[DNT] Void Craft"] = {
1220974,
1251803,
},
["[DNT] Attack Barge"] = {
1220975,
},
["Add Decor 562 To Storage"] = {
1220986,
},
["Boumroc de flambeur du Gallagio"] = {
1220989,
},
["Givre-lié mystérieux"] = {
1220992,
},
["Givre-lié"] = {
1220993,
},
["[DNT] Attack Barge - Periodic"] = {
1220995,
},
["[DNT] Holiday Hat"] = {
1221003,
1221004,
1221009,
},
["RP Chat Bubble on Soul-Scribe [DNT]"] = {
1221005,
},
["Trembléclats mystérieux"] = {
1221007,
},
["Trembléclats"] = {
1221008,
},
["Soul-Scribe Stay Awhile Heard [DNT]"] = {
1221011,
},
["Trembléclat"] = {
1221014,
},
["Canalisation : rayon des arcanes vers cible"] = {
1221015,
1252706,
1270441,
},
["Canalisation : Capture l’ombre grâce aux arcanes"] = {
1221018,
1239085,
},
["Add Decor 64 To Storage"] = {
1221019,
},
["Add Decor 61 To Storage"] = {
1221020,
},
["Add Decor 63 To Storage"] = {
1221021,
},
["Add Decor 65 To Storage"] = {
1221022,
},
["Canalisation : Zone d’imprégnation des arcanes"] = {
1221023,
},
["Prison éthérienne prise"] = {
1221024,
},
["Act 2 - Q10 - Maw Gateway used 04 - Clone Arator in the Maw [DNT]"] = {
1221025,
},
["Marque de tempête-de-feu"] = {
1221028,
},
["Don't Follow Me (DNT)"] = {
1221038,
},
["Despawn Self [DNT]"] = {
1221043,
},
["Clear Quest [DNT]"] = {
1221045,
1221046,
1221047,
1221048,
1221406,
1244513,
},
["Act 2 - Q10 - Maw Gateway used 03 - Detect PC Movement Aura [DNT]"] = {
1221049,
},
["[DNT] Legion Remix Off"] = {
1221053,
},
["[DNT] Rest - Boar"] = {
1221054,
},
["[DNT] Attack Barge - Impact"] = {
1221055,
},
["Pénurie du pack de 6 de Kaja’Cola"] = {
1221059,
},
["Act 2 - Q08 - Arator - Spawn E - Ready2H State w/Observer Condition [DNT]"] = {
1221062,
},
["11.2 K'aresh - Campaign - Ch3 - Q6b - Wastelander Camp - Energy Pylon - VFX (MDE)"] = {
1221064,
},
["11.1.5 Repeatable Events - Dastardly Duos - Send Mailer"] = {
1221066,
},
["Zap Visual"] = {
1221067,
},
["Act 2 - Q10 - Maw Gateway 01 - AICast [DNT]"] = {
1221068,
},
["Act 2 - Q10 - Maw Gateway 03 - Dummy After Teleport Visual [DNT]"] = {
1221070,
},
["<DNT> Cancel Crate Carrying"] = {
1221072,
},
["Commérage de confirmation de la conversation"] = {
1221077,
},
["Système de transport X-TREME"] = {
1221078,
1221102,
1221138,
},
["Vernis adulé de conquérant"] = {
1221088,
},
["Laque adulée de conquérant"] = {
1221091,
},
["Lintel Sprocket Cosmetic"] = {
1221108,
},
["[DNT] Rolling Rubbish"] = {
1221109,
},
["11.1.5 Repeatable Event - Dastardly Duos - Ordered Food 99 (spell)"] = {
1221111,
},
["Descendre de Lentil Pignon"] = {
1221112,
},
["Hamburger costaud"] = {
1221113,
},
["Poisson chétif « stimulant »"] = {
1221114,
},
["11.1.5 Repeatable Event - Dastardly Duos - Eat Food 3 (Hot Dog)"] = {
1221115,
},
["Cuissot dodu"] = {
1221116,
},
["Gâteau de fan"] = {
1221117,
},
["11.1.5 Repeatable Event - Dastardly Duos - Ordered Food 98 (spell)"] = {
1221125,
},
["[DNT]Machine go Melee"] = {
1221127,
},
["[DNT]time to spawn melee"] = {
1221128,
},
["[DNT]time to spawn range"] = {
1221129,
},
["K’arroc resplendissant"] = {
1221132,
},
["[DNT] Food Destroyed Credit"] = {
1221140,
},
["Boue rituelle retentissante"] = {
1221145,
},
["Écho boueux"] = {
1221146,
1221151,
},
["[DNT] Captive Freed"] = {
1221148,
},
["Prendre le fer à cheval"] = {
1221153,
1221157,
1221158,
1221159,
},
["Prototype d’A.S.M.R."] = {
1221155,
},
["Sable tourbillonnant"] = {
1221161,
1221164,
1221165,
},
["Metamorphosis Duration"] = {
1221169,
},
["Appel de Lentil Pignon"] = {
1221175,
},
["Fer à cheval maudit"] = {
1221176,
},
["[DNT] Dummy: Ping Spell"] = {
1221177,
},
["[DNT] Sewers: Threat Drop"] = {
1221178,
},
["[DNT] Sewers: Blocker Aura"] = {
1221182,
},
["Déferlement de sagesse mystérieuse"] = {
1221184,
},
["Sombre crachat"] = {
1221186,
},
["Donjon saisonnier"] = {
1221188,
},
["Évènement répétable – Duos infâmes – Score – Durant le combat"] = {
1221189,
},
["RP Chat Bubble on Arator [DNT]"] = {
1221193,
1261227,
},
["Gouffres"] = {
1221194,
},
["[DNT] Rapid Fire"] = {
1221197,
1221198,
},
["[DNT] Win"] = {
1221201,
1253290,
},
["Équipement de sécurité de Zo’kita"] = {
1221202,
1221271,
1221273,
},
["[DNT] Get Ready"] = {
1221203,
1221204,
},
["Aura d’échelonnage de Midnight"] = {
1221208,
},
["Arena Approach RP - Gorilla [DNT]"] = {
1221209,
},
["Arena Approach RP - Mecha [DNT]"] = {
1221210,
},
["Arena Approach Visual - Sky Darken [DNT]"] = {
1221211,
},
["[DNT] Show Temp Houses Housing"] = {
1221218,
},
["Activation de M. ARCHÉO"] = {
1221220,
},
["Ping Aggro (DNT)"] = {
1221229,
1238237,
1244207,
1246620,
1249283,
1249320,
1270884,
1286466,
},
["Sale monstre…"] = {
1221232,
},
["La Tisserande"] = {
1221233,
1238123,
1259730,
},
["Le général"] = {
1221234,
1238125,
1259734,
},
["Le vizir"] = {
1221235,
1238126,
1259735,
},
["Recommandation des Fils tranchés"] = {
1221237,
1238127,
1259728,
},
["Expédition de Terremine"] = {
1221239,
},
["[DNT] Debug - Blowout Knockback"] = {
1221240,
},
["Impulsion de la tempête"] = {
1221241,
1221242,
1221246,
1221247,
1221258,
},
["Forge du bouclier"] = {
1221243,
},
["Traveling Gold 05 (DNT)"] = {
1221245,
},
["Add Phase Capacitor (DNT)"] = {
1221249,
},
["Add Arcane Filter (DNT)"] = {
1221252,
},
["Add Quad-lateral Bypss System (DNT)"] = {
1221253,
},
["Add Screws (DNT)"] = {
1221254,
},
["[DNT] Ethereal Barrel"] = {
1221257,
},
["Trigger Remove Phase (DNT)"] = {
1221263,
},
["Exploration de Terremine"] = {
1221265,
},
["Récolte de fruits de Zo’kita"] = {
1221279,
},
["Évènement répétable – Duos infâmes – Score – Après le combat, bonus"] = {
1221280,
},
["Trigger Remove Filter  (DNT)"] = {
1221303,
},
["Trigger Remove Bypass  (DNT)"] = {
1221304,
},
["Trigger Remove Screw (DNT)"] = {
1221305,
},
["Trigger Arcane Filter Visual (DNT)"] = {
1221306,
},
["Trigger Bypass Visual (DNT)"] = {
1221307,
},
["Bracelets de cheville aériens"] = {
1221308,
},
["Flying High [DNT]"] = {
1221310,
},
["Trigger Screw Visual (DNT)"] = {
1221311,
},
["Placement de l’appât"] = {
1221334,
1228291,
},
["Ping Fans (DNT)"] = {
1221346,
},
["Ping Fans Start (DNT)"] = {
1221349,
},
["Bioimpression I"] = {
1221350,
1221397,
1221398,
},
["Electric Missile [DNT]"] = {
1221351,
},
["Canalisation : Rayon du Vide vers cible"] = {
1221352,
1237344,
1245876,
1253987,
1258135,
},
["Ensemble : Plus Sagace de la ville"] = {
1221358,
},
["Lavage récent"] = {
1221374,
},
["Jeton certifié du Gallagio"] = {
1221381,
},
["Caisse de fournitures de Terremine"] = {
1221382,
},
["[DNT] Undermine Countdown Widget"] = {
1221387,
},
["Bioimpression II"] = {
1221399,
1221400,
},
["Lien d’implorateur du Vide"] = {
1221401,
1221411,
},
["Cosmetic Cast [DNT]"] = {
1221412,
},
["Smoking [DNT]"] = {
1221419,
},
["[DNT] Summon Warp Stalkers"] = {
1221423,
1221424,
1221425,
},
["En veine"] = {
1221429,
1243749,
},
["[DNT] Ping Barge for Damage"] = {
1221436,
},
["[DNT] Barge Damage Self"] = {
1221438,
},
["[DNT] Spawn H 2 loop"] = {
1221442,
},
["Ensemble : Plus Classe de la ville"] = {
1221443,
},
["Ensemble : Plus Ficelle de la ville"] = {
1221444,
},
["Ensemble : Plus Coriace de la ville"] = {
1221445,
},
["[DNT] Player is Drifting"] = {
1221447,
},
["[DNT] Spawn Unbound Soul"] = {
1221450,
},
["Guard Cleanup [DNT]"] = {
1221457,
1221461,
},
["[DNT] Spawn H loop 1"] = {
1221462,
},
["[DNT] Spawn M loop 2"] = {
1221463,
},
["Un plaisir affiné de vous rencontrer"] = {
1221472,
},
["[DNT] Feed Rat"] = {
1221473,
},
["Pas fantôme"] = {
1221474,
1221475,
},
["Éruption k’areshi"] = {
1221478,
1239229,
1242857,
},
["[DNT] Destroy Documents Visual"] = {
1221481,
1221482,
},
["[DNT] Arcing Energy"] = {
1221485,
1221615,
},
["[DNT] Bronze Orb - Loot"] = {
1221489,
},
["Roussissement gangrené"] = {
1221490,
},
["[DNT] Create Vigor Orb"] = {
1221505,
1221506,
},
["[DNT] Create Bronze Orb"] = {
1221508,
1221509,
1235853,
1235854,
},
["Aura de personnage-joueur des entrelacs de l’histoire"] = {
1221512,
},
["[DNT] Drop Loot"] = {
1221513,
1235849,
},
["À la vôtre !"] = {
1221516,
},
["Fluide de genre"] = {
1221521,
},
["Comme un hob"] = {
1221522,
},
["[DNT] Q04a + b Accepted - Send Event"] = {
1221523,
},
["Mode rat"] = {
1221524,
},
["Cosmetic Aura [DNT]"] = {
1221525,
},
["Rituel erratique"] = {
1221532,
1221533,
1221536,
1244414,
1244415,
1244468,
1291762,
1291763,
},
["[DNT] Voluntary Barge Exit"] = {
1221537,
},
["[DNT] Create Shirt"] = {
1221538,
},
["Scrubbing Floor (w/ brush + bubbles) (Elf)"] = {
1221539,
},
["Mauvaise vase"] = {
1221543,
},
["Despawn Timer [DNT]"] = {
1221545,
},
["Mitraille d’âme"] = {
1221556,
1221558,
1221559,
1236385,
},
["Black Blood Hold [DNT]"] = {
1221557,
},
["Lacis de l’âme"] = {
1221563,
1221565,
1236327,
1236376,
},
["[DNT] Ejection"] = {
1221564,
},
["Ping Grimla [DNT]"] = {
1221568,
1221570,
},
["[DNT] - Dummy"] = {
1221608,
},
["Vigueur infinie"] = {
1221613,
1250231,
},
["[DNT] Ready for Clone"] = {
1221616,
},
["Éveil fongique"] = {
1221622,
1221756,
1221758,
1221901,
1300034,
1300035,
},
["Champignonnet"] = {
1221639,
},
["Présentation des preuves"] = {
1221643,
1221683,
},
["Alleria Shoot [DNT]"] = {
1221663,
},
["[DNT] Spawn FX"] = {
1221673,
},
["Bond de chasse"] = {
1221676,
},
["Lance flèche-lumineuse"] = {
1221677,
1221678,
1221692,
1221696,
1221705,
1221706,
1221748,
},
["Bond de traque-loin"] = {
1221679,
1222183,
1229369,
},
["[DNT] Visual - Projection"] = {
1221681,
},
["Onboarding Training Spell Grants Kill Credit (DAS)"] = {
1221682,
},
["Déchiquetank entreprenant"] = {
1221694,
},
["Ping Ethereals [DNT]"] = {
1221711,
},
["Tir de pourriture"] = {
1221717,
},
["[DNT] Root"] = {
1221718,
1231835,
1252880,
1256112,
},
["Réparation de transmogrifieur"] = {
1221719,
},
["Onboarding Training Spell Starts Convo (DAS)"] = {
1221723,
},
["[DNT] Vehicle Ejection Visual"] = {
1221740,
1221741,
1221743,
1221744,
1221752,
},
["[DNT] Spawn Visuals - Swarmer"] = {
1221767,
1300030,
},
["À croquer"] = {
1221768,
},
["Déposer la caisse"] = {
1221775,
},
["Poing putride"] = {
1221781,
1222289,
},
["Pustules explosives"] = {
1221787,
1222278,
1281443,
},
["Arbaleste bénie par le soleil"] = {
1221809,
1221810,
1221811,
1221812,
1221816,
1259676,
},
["Onboarding Training Spell Applies Invisible Buff (DAS)"] = {
1221814,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (1) Periodic Sound Trigger - Traffic Flyby - High"] = {
1221822,
1227337,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (2) Periodic Sound Spell - Traffic Flyby - High"] = {
1221827,
1227336,
},
["Évènement répétable – Duos infâmes – Confirmation du début du compte à rebours"] = {
1221842,
},
["Évènement répétable – Duos infâmes – Commencer le compte à rebours"] = {
1221846,
},
["Prendre la selle"] = {
1221859,
},
["[DNT] Hitstop Knockback"] = {
1221864,
},
["[DNT] Hitstop"] = {
1221865,
},
["Black Hole [DNT]"] = {
1221876,
},
["Prendre le sac"] = {
1221879,
},
["Équipement de chevaucheur de loup usé"] = {
1221899,
},
["Accélération du Vide"] = {
1221908,
},
["Examiner le tapis"] = {
1221920,
},
["Verr’Minh"] = {
1221941,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (2) Periodic Sound Spell - Traffic Flyby - Mid"] = {
1221952,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (1) Periodic Sound Trigger - Traffic Flyby - Mid"] = {
1221953,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (2) Periodic Sound Spell - Traffic Flyby - Low"] = {
1221954,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (1) Periodic Sound Trigger - Traffic Flyby - Low"] = {
1221955,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (2) Periodic Sound Spell - Car Alarm"] = {
1221959,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (1) Periodic Sound Trigger - Car Alarm"] = {
1221960,
},
["Champignon détonant"] = {
1221965,
1221974,
1286106,
},
["Et blâme"] = {
1221973,
},
["Mycobraillement"] = {
1221990,
},
["Spore-à-bond"] = {
1222006,
1222011,
1222037,
1222124,
1222272,
},
["Self Ultra-Slow"] = {
1222022,
},
["Costume du raton laveur forestier"] = {
1222040,
},
["Costume forestier du loup gris"] = {
1222041,
},
["Costume du renard rapide"] = {
1222043,
},
["Costume du goupil gilnéen"] = {
1222045,
},
["Pointe cosmique"] = {
1222085,
},
["Lianes purulentes"] = {
1222088,
1222091,
1222122,
1222125,
},
["Célérité du Néant"] = {
1222098,
1222100,
1222103,
1222105,
1241224,
1241355,
1296901,
1298673,
},
["Tornade arc-en-ciel"] = {
1222126,
1222128,
1222131,
1222133,
1222152,
},
["Vrilles frétillantes"] = {
1222129,
},
["Faune du quartier de logis de la Horde – Dormir"] = {
1222146,
},
["Logique"] = {
1222154,
},
["Faune du quartier de logis de la Horde – Manger"] = {
1222156,
},
["Faune du quartier de logis de la Horde – Travailler"] = {
1222157,
},
["Clignotement de la vignette test"] = {
1222170,
},
["[DNT] See Sky Rings"] = {
1222174,
},
["[DNT] No Sky Rings"] = {
1222175,
},
["Pustules purulentes"] = {
1222176,
1222284,
},
["Profiter de la nourriture gratuite"] = {
1222178,
},
["Check Bind (DNT)"] = {
1222186,
},
["Prod"] = {
1222210,
},
["Colère dévorante"] = {
1222232,
1224005,
1226269,
1226330,
1226367,
1226539,
1226768,
1245575,
1245578,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (2) Periodic Sound Spell - Distant Horns"] = {
1222252,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (1) Periodic Sound Trigger - Distant Horns"] = {
1222253,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (2) Periodic Sound Spell - Tire Skid"] = {
1222257,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (1) Periodic Sound Trigger - Tire Skid"] = {
1222258,
},
["Croissance sporadique"] = {
1222264,
1222279,
1222513,
1295050,
},
["Lien sauvage"] = {
1222265,
},
["[DNT] Visual Hit React"] = {
1222267,
},
["Coup de klaxon !"] = {
1222275,
1223284,
1223285,
1223287,
1223288,
1223289,
},
["Rituel fongique"] = {
1222311,
1222316,
1222353,
1222405,
},
["Torrent instable"] = {
1222329,
},
["<DNT> Delay T15"] = {
1222340,
},
["Fracas putride"] = {
1222352,
1222368,
1222369,
},
["Planeur à réaction remis à neuf"] = {
1222357,
1222358,
},
["Cancel Stormwind TP (DNT)"] = {
1222359,
},
["Check Mount (DNT)"] = {
1222363,
1248597,
},
["Provocation de rampant"] = {
1222371,
1222382,
1222519,
},
["Soufflez un peu !"] = {
1222380,
1222381,
1222745,
},
["Idle: Ready1H"] = {
1222384,
},
["Service d’expédition : contre la montre"] = {
1222388,
},
["Service d’expédition : missions en série"] = {
1222389,
},
["Tête pensante : Verr’Minh"] = {
1222408,
1225932,
},
["Crachat infesté"] = {
1222470,
},
["Success Heal [DNT]"] = {
1222489,
},
["Champignon funeste détonant"] = {
1222495,
},
["Fuite de fluide"] = {
1222510,
1222514,
1222515,
},
["Peinture de parade"] = {
1222534,
},
["Gifle de vrille"] = {
1222539,
},
["Cosmetic - Chef Hat (Cockroach) [DNT]"] = {
1222544,
},
["NOUVELLE patate chaude gobeline"] = {
1222622,
1222637,
},
["[DNT] Broker Portal Closed"] = {
1222656,
},
["Croisement"] = {
1222684,
},
["Aura toxique"] = {
1222692,
1222693,
1247420,
1247423,
},
["Volée de coups fongique"] = {
1222718,
1222719,
1222730,
},
["Fight Ring [DNT]"] = {
1222725,
},
["Posture de combat à mains nues"] = {
1222727,
},
["Posture de combat armée"] = {
1222733,
},
["Posture de combat magique"] = {
1222740,
},
["Start Random Private Conversation [DNT]"] = {
1222742,
},
["Posture de saisie"] = {
1222744,
},
["Score Counter - 1 [DNT]"] = {
1222748,
},
["Score Counter - 2 [DNT]"] = {
1222749,
},
["Score Counter - 3 [DNT]"] = {
1222750,
},
["Compteur de points"] = {
1222751,
},
["Retirer un point au score"] = {
1222754,
},
["Cascade du Vide"] = {
1222755,
1222756,
1222758,
1227247,
},
["Ajouter un point au score"] = {
1222757,
},
["[DNT] Time of Day Tracker"] = {
1222781,
},
["Onboarding Training Spell Starts Convo and Kill Credit (DAS)"] = {
1222790,
},
["[DNT] Cosmetic Immune Aura"] = {
1222797,
},
["[DNT] Day Night Aura"] = {
1222798,
},
["[DNT] Day Night Aura - Day"] = {
1222799,
},
["[DNT] Day Night Aura - Night"] = {
1222801,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (2) Periodic Sound Spell - Engine Rev"] = {
1222825,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (1) Periodic Sound Trigger - Engine Rev"] = {
1222826,
},
["Bobines surchargées"] = {
1222831,
1222842,
1222846,
},
["Hotdog jetable"] = {
1222833,
},
["Grill à usage unique"] = {
1222834,
},
["Hamburger jetable"] = {
1222835,
1224444,
1224445,
},
["Caisse de Terremine"] = {
1222837,
},
["Mug de jus d’ananas de collection"] = {
1222839,
},
["Plat à emporter à moitié mangé"] = {
1222840,
},
["[DNT] Cosmetic Molotov"] = {
1222854,
1222855,
1222859,
1222864,
},
["<DNT> Delay T21"] = {
1222857,
},
["Goblin Hold KajaCola + Sit [DNT]"] = {
1222866,
},
["Destruction de tank 13 JdR"] = {
1222869,
},
["Flotteur-missile en édition limitée"] = {
1222880,
},
["Saut de tank 13 JdR"] = {
1222881,
},
["Flotteur en forme de coupe à boisson artisanale"] = {
1222884,
},
["Flotteur biologique de Wellington"] = {
1222888,
},
["Inspect Wrench [DNT]"] = {
1222889,
1225622,
1225625,
},
["<DNT> Arrow to Destination - T29"] = {
1222890,
},
["<DNT> Delay T29"] = {
1222892,
},
["<DNT> Cancel Arrow to Destination - T29"] = {
1222893,
1233055,
},
["Safety Detection (DNT)"] = {
1222898,
},
["Pray [DNT]"] = {
1222900,
},
["Kill Credit: Trash Jumped On (ERW)"] = {
1222902,
},
["Jump on Trash - Proc [DNT]"] = {
1222903,
},
["Jump on Trash - Boss Emote [DNT]"] = {
1222904,
},
["Teleport - Excavation Site 9 - (DNT)"] = {
1222905,
},
["Teleport - Sidestreet Sluice - (DNT)"] = {
1222906,
},
["Blessing [DNT]"] = {
1222908,
},
["Désir du Vide"] = {
1222911,
1222914,
1222927,
1255741,
1255742,
1271618,
1271644,
1271646,
1271672,
1277482,
},
["Butin marin"] = {
1222913,
1227082,
},
["Désir du Vide épuisé"] = {
1222915,
},
["Rat attrapé"] = {
1222916,
1222917,
1222918,
1222919,
1222920,
},
["Désir du Vide indescriptible"] = {
1222921,
},
["Désir du Vide avivé"] = {
1222926,
},
["Fragment d’éther"] = {
1222947,
},
["Rêves de Freya"] = {
1222954,
},
["Folles-fusées de Mimiron"] = {
1222955,
},
["[DNT] Go Home"] = {
1222956,
1224953,
},
["Play Flute - Dredgers (DNT)"] = {
1222966,
1222972,
},
["Pascal le Chiot prodige"] = {
1222968,
},
["Visualiseur optique vermino-centrique"] = {
1222969,
},
["Heaume d’ensemble 01"] = {
1222973,
},
["Déguisement de murloc vert"] = {
1222978,
},
["Déguisement de renard gris"] = {
1222979,
},
["Déguisement de requin gris"] = {
1222980,
},
["Téléportation à distance"] = {
1222981,
1222983,
},
["Désintégration en cascade"] = {
1222999,
},
["Étreinte de K’aresh"] = {
1223000,
1227001,
},
["<DNT> Random Line"] = {
1223003,
},
["Mort instantanée du véhicule"] = {
1223004,
},
["[DNT] Set Energy & Run Replacement"] = {
1223005,
},
["Téléportation au camp (depuis le dôme)"] = {
1223011,
},
["Plongeon aérien"] = {
1223012,
1223013,
1326525,
1326531,
},
["Surcharge d’herbe imprégnée"] = {
1223014,
},
["Oisif : PrêtFL"] = {
1223015,
},
["Generic: Dest Knockback - Heavy"] = {
1223017,
},
["Piston à bond tectonique à charge unique"] = {
1223018,
},
["Ensemble : collection de Brune d’Orage"] = {
1223019,
},
["Assaut malfaisant"] = {
1223027,
1223029,
1223169,
},
["[DNT] Cancel Conversation!"] = {
1223028,
},
["[DNT] Broker Portal Open"] = {
1223035,
},
["Carte du programme de fidélité du Gallagio"] = {
1223041,
},
["K’arroc protégé du Vide"] = {
1223044,
},
["[DNT] Personal Phase Aura"] = {
1223050,
},
["[DNT] Phase Transition - Pt 03c - Vehicle Jump Charge"] = {
1223051,
},
["[DNT] Arena Phase Transition - Begin"] = {
1223053,
},
["Plans détaillés"] = {
1223055,
},
["Turbines des arcanes"] = {
1223056,
1232673,
},
["[DNT] Terminas Void Grab"] = {
1223057,
},
["Lanterne de rue"] = {
1223058,
},
["[DNT] Arena Phase Transition - IN - Alleria"] = {
1223059,
},
["Club de boomball"] = {
1223060,
},
["[DNT] Arena Phase Transition - IN - Alleria - Jump Charge 02"] = {
1223061,
},
["[DNT] Phase Transition - Pt 04 - Knockback from Vehicle"] = {
1223063,
},
["Arrêt de travail"] = {
1223067,
},
["[DNT] Phase Transition - OUT"] = {
1223070,
},
["[DNT]Adds Self Buff"] = {
1223074,
1223259,
},
["[DNT] Despawn Burrow"] = {
1223091,
},
["Invocation de Némésis"] = {
1223092,
1223094,
1223107,
},
["Course à la bombe"] = {
1223093,
},
["Crise fracassante"] = {
1223096,
1225203,
},
["Tranquillette"] = {
1223099,
1223101,
},
["Sanguironce"] = {
1223104,
1223135,
},
["[DNT] Bomb Explosion"] = {
1223105,
1253985,
},
["Azeracine"] = {
1223106,
1223137,
},
["[DNT] Interrupt Transform on Combat"] = {
1223113,
},
["[DNT] Challenge Torentia Override"] = {
1223115,
},
["[DNT] Material Creation - Small"] = {
1223116,
1223117,
1223118,
1223127,
1258044,
1258053,
1258239,
1258241,
},
["[DNT] Enter Follower Dungeon"] = {
1223125,
1223241,
1228110,
},
["Feuille-d’argent"] = {
1223129,
1223138,
},
["Puissance de Strom’kar"] = {
1223131,
},
["Lys de mana"] = {
1223132,
1223139,
},
["Surcharge de golem"] = {
1223133,
1231176,
},
["[Do not use]Soul Eruption"] = {
1223134,
1223143,
1223152,
1223153,
1223199,
1223200,
1223203,
1223495,
1223502,
1225607,
1225654,
},
["Herbes luxuriantes"] = {
1223140,
},
["RTC Complete [DNT]"] = {
1223142,
1224207,
1235137,
},
["Feuille-d’argent luxuriante"] = {
1223146,
},
["Tranquillette luxuriante"] = {
1223148,
},
["Lys de mana luxuriant"] = {
1223149,
},
["Azeracine luxuriante"] = {
1223150,
},
["Sanguironce luxuriante"] = {
1223151,
},
["Miasme entropique"] = {
1223160,
1225327,
},
["Rage divine"] = {
1223161,
1223163,
},
["Ram Racing Vehicle [DNT]"] = {
1223162,
},
["Charge du Vide"] = {
1223164,
},
["Tout en longueur"] = {
1223170,
1248358,
},
["Masque sans-visage de Némésis"] = {
1223175,
1223189,
1223195,
},
["<DNT> Hide Breakneck Icon (LQM)"] = {
1223176,
},
["Entropic Conjunction NOT USED"] = {
1223177,
},
["Terreur du désert"] = {
1223187,
},
["Arrachage du câblage"] = {
1223188,
},
["Terreur de la Nuit"] = {
1223191,
},
["Oubli envahissant"] = {
1223196,
1223202,
1235042,
1235045,
1239650,
},
["Impulsion d’énergie"] = {
1223201,
},
["Explosion de gangrefeu"] = {
1223204,
1293157,
},
["Piqûre du Vide"] = {
1223205,
1223206,
1223343,
},
["Conjonction entropique"] = {
1223209,
1223517,
1225938,
1228155,
1230610,
1240562,
1246806,
},
["Despawn Lava Pools [DNT]"] = {
1223214,
},
["[DNT] Vehicle Blocker Aura"] = {
1223218,
},
["Impulsion d’énergie détraquée"] = {
1223219,
},
["Incision arcanique"] = {
1223222,
},
["Combo Event Push [DNT]"] = {
1223230,
1223625,
1223708,
1235613,
1258678,
1258679,
},
["Vase arcanique"] = {
1223234,
1223235,
},
["Explosion détraquée"] = {
1223238,
},
["Grande explosion de tourelle"] = {
1223239,
},
["Plantation d’une graine de minuit"] = {
1223244,
},
["Offre d’arme"] = {
1223258,
},
["Soif de puissance"] = {
1223260,
1269942,
1279206,
1283393,
1283522,
},
["Escalade de corruption"] = {
1223261,
1223290,
1227032,
},
["Fureur débridée du Gardeterre"] = {
1223270,
},
["[DNT] Create Artifact Trait Tree Config"] = {
1223273,
},
["[DNT] Quest GENERIC"] = {
1223275,
},
["[DNT] Scouting Report Event + Conv"] = {
1223280,
},
["[DNT] Screen Effect: Fade to Black"] = {
1223286,
1231868,
},
["Haut et fort"] = {
1223292,
},
["Orbes gravitationnels"] = {
1223298,
1263982,
1310025,
},
["Arrachage des tuyaux"] = {
1223302,
},
["Temps mort !"] = {
1223304,
},
["<DNT> Honk Tracker"] = {
1223305,
},
["[DNT] Creature - Summon T0"] = {
1223308,
1242670,
1242984,
1243514,
},
["[DNT] Ping Creature"] = {
1223310,
1284056,
},
["[DNT] Jump to Ground"] = {
1223322,
1266294,
1284938,
},
["Lien indéfectible"] = {
1223323,
1298446,
},
["[DNT] Land Spell"] = {
1223326,
1266291,
1268781,
1286693,
1302729,
},
["RP Chat Bubble on Decimus [DNT]"] = {
1223331,
},
["Pari électrostatique"] = {
1223332,
1223410,
},
["[DNT] Clear Void Power Auras"] = {
1223333,
},
["[DNT] Q04b - Ping Captive"] = {
1223338,
},
["Sur un faucon-pérégrin"] = {
1223345,
},
["Annuler le faucon-pérégrin"] = {
1223346,
},
["Coup de volée !"] = {
1223347,
1223407,
1243709,
1292522,
1330890,
},
["[DNT] Terminas Trap - Jump - NPCs"] = {
1223356,
},
["Suivi du bot"] = {
1223359,
},
["Override Hemet's Look [DNT]"] = {
1223361,
},
["Infaillibilité"] = {
1223362,
},
["[DNT] Goo Aura"] = {
1223365,
1266295,
},
["Application d’Infaillibilité"] = {
1223378,
1223449,
1223509,
},
["Bile du Vide"] = {
1223390,
1225196,
},
["[DNT] Energy to 100"] = {
1223392,
1252214,
},
["Activation du luméclat"] = {
1223400,
1282188,
},
["Entrer dans la bataille du pont"] = {
1223409,
},
["Explosion radieuse"] = {
1223414,
1225621,
},
["Guérison radieuse"] = {
1223415,
},
["Vide accablant"] = {
1223416,
1232957,
1242134,
1284468,
},
["Q02a/b - Quest Accept Conversation [DNT]"] = {
1223429,
1235812,
},
["Quitter la bataille du pont"] = {
1223434,
},
["Fouille de la camelote"] = {
1223435,
1223438,
},
["Réveil de la nature"] = {
1223436,
1223441,
1223444,
},
["Finir la bataille du pont"] = {
1223439,
},
["[DNT] Light Orb Visual"] = {
1223447,
},
["Garde éthérée"] = {
1223453,
},
["Traité de sagesse du Conseil"] = {
1223471,
1223472,
1223473,
},
["Aura de la colonne A"] = {
1223483,
},
["Aura de la colonne B"] = {
1223484,
},
["Aura de la colonne C"] = {
1223485,
},
["Aura de la colonne D"] = {
1223486,
},
["Aura de la colonne E"] = {
1223489,
},
["Aura de la colonne F"] = {
1223493,
},
["[DNT]Soul Eruption"] = {
1223500,
},
["[DNT] Scry Override Aura"] = {
1223501,
},
["[DNT] Cancel Scrying Auras + Teleport"] = {
1223505,
1231332,
},
["[DNT] Scrying Flight Path"] = {
1223507,
},
["Délogeur de sniper « sans danger » XL"] = {
1223510,
1223511,
},
["[DNT] Scrying Creature Visual"] = {
1223512,
},
["Porte-torche"] = {
1223514,
1266113,
1266627,
},
["11.1.5 Repeatable Event - Dastardly Duos - Order Food - 04"] = {
1223519,
},
["11.1.5 Repeatable Event - Dastardly Duos - Order Food - 05"] = {
1223520,
},
["[DNT] Ping Eggs"] = {
1223525,
},
["[DNT] Show Temp Neighborhood Buildings"] = {
1223528,
},
["[DNT] Stop The Music"] = {
1223530,
},
["[DNT] Scrying Vehicle Visuals"] = {
1223531,
},
["Vide déstabilisé"] = {
1223532,
1223549,
1223551,
1223623,
1225145,
},
["Gangrepierre"] = {
1223534,
1223536,
1223537,
},
["Contaminant de Verre vide"] = {
1223542,
},
["Accessoire d’entrave"] = {
1223543,
},
["Bécher annonciateur"] = {
1223544,
},
["Offrande soyeuse"] = {
1223545,
},
["Marque de malédiction assoiffée"] = {
1223546,
},
["[DNT] Kill Torentia"] = {
1223550,
},
["[DNT] Void Dissolve In - Quick"] = {
1223552,
},
["Peinture exquise"] = {
1223553,
1223554,
1223555,
},
["Chuuuut !"] = {
1223557,
1270750,
1270762,
1270763,
},
["Dague arrête-cœur"] = {
1223562,
1223563,
},
["Œuf de wyrm gangrené"] = {
1223569,
1223570,
1223571,
},
["Portail vers l’Atrium"] = {
1223572,
},
["Passage en phase"] = {
1223586,
1223587,
1223588,
1223589,
1239390,
1285379,
},
["Kill Credit: Arrive at Sanctum of Light [DNT]"] = {
1223591,
},
["Nourriture tombée"] = {
1223593,
},
["Déflexion énergisée"] = {
1223597,
},
["Dent de Skrog"] = {
1223600,
1223601,
1223603,
1223604,
},
["[DNT] Egg Explosion"] = {
1223605,
},
["Invocations de la Lumière"] = {
1223610,
1227747,
1227749,
1227755,
1249095,
1260845,
1260846,
1260848,
1260851,
1260852,
1260853,
1260859,
1260860,
1260861,
1260866,
1260867,
1260868,
1260876,
1260878,
1260879,
1260887,
1260888,
1260889,
},
["Épuisement éthérien"] = {
1223611,
},
["Barricade éthérienne"] = {
1223612,
1223614,
1226567,
1226569,
},
["Regard maudit"] = {
1223615,
1223620,
1223634,
1223661,
1258656,
1258657,
1258658,
},
["Jeter la torche"] = {
1223622,
},
["Test de canalisation du feu"] = {
1223632,
},
["[DNT]Fireball"] = {
1223635,
},
["Q06 - Set Female Snake Name: Madame Noodles [DNT]"] = {
1223638,
},
["Q06 - Quest Abandon [DNT]"] = {
1223640,
},
["Q06 - Set Female Snake Name: Ember [DNT]"] = {
1223642,
},
["Q06 - Set Female Snake Name: Scarlet [DNT]"] = {
1223643,
},
["[DNT]Rend"] = {
1223644,
},
["[DNT]Hammer of Justice"] = {
1223648,
},
["Channel: Necromancy Beam To MANY Targets [DNT]"] = {
1223652,
},
["[DNT]Healing Wave"] = {
1223655,
},
["[DNT] Void Bait Override Aura"] = {
1223662,
},
["Nexus synaptique"] = {
1223670,
1223921,
1223936,
1244456,
},
["Q06 - Set Male Snake Name: Indigo [DNT]"] = {
1223673,
},
["Q06 - Set Male Snake Name: Slim [DNT]"] = {
1223674,
},
["Q06 - Set Male Snake Name: Mister Snuggles [DNT]"] = {
1223675,
},
["[DNT] Arator Healing Cosmetic"] = {
1223677,
},
["Étranges créatures"] = {
1223678,
},
["Caresse récente"] = {
1223681,
1311821,
},
["Ambition de Torentia"] = {
1223685,
},
["Faim de Sévérum"] = {
1223686,
},
["Affection en fuite"] = {
1223693,
},
["Éclat de soleil forcé"] = {
1223697,
1223700,
1223706,
1223735,
1223736,
1225825,
1226107,
},
["Arcane Projector - Aura Required [DNT] NOT USED"] = {
1223698,
},
["Arcane Projector [DNT] NOT USED"] = {
1223699,
1223703,
},
["Arsenal du feu de brousse"] = {
1223701,
},
["[DNT] Phase Transition - OUT - Send Event"] = {
1223702,
},
["Arcane Projector - Cancel Everything [DNT]  NOT USED"] = {
1223704,
},
["Kill Credit [DNT] USE THIS"] = {
1223705,
},
["Q07a - Data Analysis complete Kill Credit with Label to Player Only [DNT]"] = {
1223713,
},
["Éclaboussure persistante"] = {
1223721,
1223723,
},
["Tier 8 (Off Season Nemesis) (DNT)"] = {
1223724,
1257497,
1260964,
},
["Tier 11 (Off Season Nemesis) (DNT)"] = {
1223726,
1257496,
1260974,
},
["Q07b - Fragrant Dreaming Glory planted Kill Credit with Label to Player Only [DNT]"] = {
1223727,
},
["Interaction avec la console"] = {
1223729,
},
["Barils explosifs"] = {
1223744,
},
["Problèmes gobelins"] = {
1223745,
},
["[DNT]Power Word: Shield"] = {
1223748,
},
["[DNT]Battle Shout"] = {
1223752,
},
["[DNT]Thunder Clap"] = {
1223754,
},
["[DNT]Consecration"] = {
1223756,
1223757,
},
["Rebond des arcanes"] = {
1223800,
1223801,
},
["[DNT]Refreshing Wave"] = {
1223806,
1223807,
},
["[DNT]Meteor Swarm"] = {
1223808,
1223809,
},
["[DNT]Metor Swarm"] = {
1223810,
},
["[DNT] Scrying Bunny Visual"] = {
1223811,
},
["[DNT] Highlight Scout Ping"] = {
1223812,
},
["[DNT] Torentia Fight Active"] = {
1223816,
},
["[DNT] Torentia Fight Area Trigger"] = {
1223818,
},
["Attirer les serpents"] = {
1223820,
},
["[DNT] Celestial Barrage Cooldown"] = {
1223821,
1223825,
1223826,
1223827,
},
["Mortier oculaire"] = {
1223828,
1223829,
1223831,
1223834,
1223837,
1223841,
},
["Teleport to Eagle Temple [DNT]"] = {
1223836,
},
["Triplication"] = {
1223847,
1296205,
},
["[DNT] Void Dissolve + Transform Invis Stalker - Slow"] = {
1223851,
},
["Défier la nature"] = {
1223856,
1225756,
1310224,
},
["[DNT] Terminas Trap - Screen Fade"] = {
1223860,
},
["Inside Cave [DNT]"] = {
1223864,
},
["[DNT] Radiant Missiles"] = {
1223865,
},
["[Do not use]Whip of the Soul"] = {
1223866,
1223868,
1223979,
1223980,
1223983,
},
["[DNT] Radiant Missiles - Impact"] = {
1223867,
},
["[DNT] Creature - OnDeath T0"] = {
1223869,
},
["[DNT] Creature - Spawn Visual"] = {
1223871,
1226055,
1242430,
1243513,
1244281,
1247281,
1294635,
1294636,
1294675,
1302358,
},
["[DNT] Player Vehicle Aura - Crystals"] = {
1223873,
},
["[DNT] Cancel Vehicle Aura - Via Interact"] = {
1223876,
},
["[DNT] Crystal Cover Spell"] = {
1223877,
},
["Signe d’Azeroth"] = {
1223878,
},
["Perception sauvage"] = {
1223879,
1225704,
},
["Barrage oculaire"] = {
1223880,
1223881,
1223882,
1223883,
1223885,
1245616,
},
["Extraction spirituelle"] = {
1223884,
},
["Tome béni du monastère"] = {
1223886,
1223887,
},
["[DNT] Quest - Push Quest/Scenario"] = {
1223895,
1242697,
1242874,
1243537,
},
["Traits"] = {
1223896,
1241417,
1313331,
},
["Tome béni de zèle"] = {
1223898,
1223899,
},
["[DNT] Rumble Precast"] = {
1223900,
},
["Tome béni de croisade"] = {
1223901,
1223902,
},
["Tome béni du clergé"] = {
1223903,
1223904,
},
["[DNT] Creature - OnDeath T3"] = {
1223912,
},
["Aucun gaspillage"] = {
1223918,
},
["Q09a - Summon Nagrand Snake [DNT]"] = {
1223922,
},
["[DNT] Summon Crystal - Vehicle Rider"] = {
1223926,
1223959,
1223960,
},
["Main de la Lumière"] = {
1223935,
},
["Transporter des vestiges radieux"] = {
1223938,
},
["Canalisation de vie"] = {
1223940,
1225832,
},
["Cosmetic Aura: Necromancy [DNT]"] = {
1223941,
},
["Phase de festin"] = {
1223942,
1223943,
1223944,
1223949,
1223970,
1224009,
},
["Vie canalisée"] = {
1223945,
1224570,
},
["Évènement répétable – Duos infâmes – Option de Vinnie – Célèbre"] = {
1223947,
},
["Channel: Show-Off (Necromancy) [DNT]"] = {
1223951,
},
["[DNT] The Apothecary Area Trigger Visuals"] = {
1223956,
},
["Piqûre cosmique"] = {
1223957,
1223958,
1223961,
1283904,
1283913,
1284954,
1284958,
},
["[DNT] Crystal Catch"] = {
1223962,
},
["Lâcher les vestiges radieux"] = {
1223964,
},
["[DNT] RESET - Quests/Auras"] = {
1223966,
1242885,
1243539,
},
["Coalescence d’essence"] = {
1223967,
},
["Arrosage de serpent assoiffé"] = {
1223969,
},
["Q09a/b - Quest Accept Conversation [DNT]"] = {
1223972,
},
["Acrimonie"] = {
1223976,
},
["Évènement répétable – Duos infâmes – Bonus – Bombe d’applaudissements – Presque célèbre"] = {
1223977,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (2) Periodic Sound Spell - Rocket Fly By"] = {
1223985,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (1) Periodic Sound Trigger - Rocket Fly By"] = {
1223986,
},
["[DNT] Guano Carry"] = {
1223991,
},
["Déphasage temporel"] = {
1223994,
1245304,
1246797,
1247003,
},
["[DNT] Force Teleport"] = {
1223996,
1227928,
1246472,
},
["[DNT] Force Hearthstone"] = {
1223998,
},
["Évènement répétable – Duos infâmes – Option de Vinnie – Doux duo"] = {
1224008,
},
["Trait purificateur"] = {
1224018,
1241680,
1242130,
1251721,
},
["[DNT]Spawn H loop 4"] = {
1224022,
},
["Évènement répétable – Duos infâmes – Option de Vinnie – Doux duo, outsider"] = {
1224023,
},
["Fouet mystique"] = {
1224025,
1224026,
1237607,
1237629,
1241100,
1245493,
1248464,
},
["Q10 - Kill Credit with Label to Player Only [DNT]"] = {
1224027,
},
["Ensemble : armure de plaques de fauchaillerie"] = {
1224030,
},
["Advert (DNT)"] = {
1224031,
1282577,
},
["Ensemble : configuration de plateforme de tir"] = {
1224035,
},
["Ensemble : nitrocombinaison"] = {
1224038,
},
["Ensemble : harnais d’injection nocive"] = {
1224040,
},
["Arsenal : armes de Terremine"] = {
1224041,
},
["[Do not use]Mega Soul Eruption"] = {
1224042,
1224044,
},
["Arrosoir magique"] = {
1224045,
},
["Arrosage magique"] = {
1224047,
1303849,
},
["Manaoglisseur des archéologues"] = {
1224048,
},
["Désactivation de la console"] = {
1224049,
},
["Sabotage du condensateur"] = {
1224052,
},
["Vide surchargé"] = {
1224054,
1224056,
1224072,
1224073,
1224081,
1224099,
1225390,
1225411,
1225413,
1225418,
1225434,
1225436,
1283252,
1283258,
1283265,
1283323,
1283325,
1283326,
},
["Battleline Cosmetic"] = {
1224057,
},
["[DNT] Start Events"] = {
1224059,
},
["[DNT] Creature - OnDeath T2"] = {
1224060,
1229248,
1234353,
1241103,
1241104,
1241105,
},
["Récupération radieuse"] = {
1224063,
},
["Glyphe de la strix"] = {
1224066,
1234336,
1234337,
1234338,
},
["BFA Timewalking Marker"] = {
1224077,
1224084,
},
["Ensemble : collection déformée par les sha de Brune d’Orage"] = {
1224080,
},
["Évènement répétable – Duos infâmes – Progression de haut fait – Contacts"] = {
1224085,
},
["Sécrétions du Vide"] = {
1224088,
1224095,
1224100,
1224104,
1253851,
},
["(DNT) Ride M'arla"] = {
1224091,
1224092,
},
["Mitraille"] = {
1224105,
1224132,
1224136,
1250020,
1326755,
1326859,
1326861,
1326893,
1326925,
1326951,
},
["Dissipation des déguisements"] = {
1224106,
},
["Mur proche"] = {
1224109,
},
["Lane Visual A"] = {
1224117,
},
["Charbon incrusté"] = {
1224119,
},
["Évènement répétable – Duos infâmes – Accessoire – Cadeau de contacts"] = {
1224121,
},
["Emprise astrale"] = {
1224129,
1224299,
1224337,
1224406,
},
["[DNT] Normal Slash One"] = {
1224130,
},
["[DNT] Normal Slash Two"] = {
1224134,
},
["[DNT] Spawn Check"] = {
1224135,
},
["[DNT] Normal Slash Three"] = {
1224281,
},
["Aéronef éthérien : ailes 1 – Cartouche"] = {
1224293,
},
["Aéronef éthérien : arrière 1 – Propulseurs énergétiques"] = {
1224294,
},
["Aéronef éthérien : avant 1 – Émetteur"] = {
1224295,
},
["[DNT] Target Num"] = {
1224297,
},
["Aéronef éthérien : partie supérieure 1 – Quadri-planeur"] = {
1224298,
},
["Q11a - Quest Interaction Teleport Visual - Comfy Snake Bed [DNT]"] = {
1224308,
},
["Spectacle spécial"] = {
1224309,
},
["Q11a - Quest Interaction Teleport Visual - Extra Cushiony Moss [DNT]"] = {
1224310,
},
["Q11a - Quest Interaction Teleport Visual - Cozy Heat Lamp [DNT]"] = {
1224311,
},
["[DNT] Dungeon Complete"] = {
1224318,
},
["Aéronef éthérien : couleur de la coque 1 – Vide"] = {
1224319,
},
["Récits héroïques"] = {
1224321,
},
["Q11a - Ready to Turn In Flavor Event 01 [DNT]"] = {
1224325,
},
["Q11a - Ready to Turn In Flavor Event 02 - Summon Ember [DNT]"] = {
1224327,
},
["Pierre à aiguiser éclatante"] = {
1224328,
1224331,
1230758,
},
["Q11a - Ready to Turn In Flavor Event 02 - Summon Scarlet [DNT]"] = {
1224329,
},
["Q11a - Ready to Turn In Flavor Event 02 - Summon Madame Noodles [DNT]"] = {
1224330,
},
["Pierre de lest éclatante"] = {
1224332,
1224333,
1230759,
},
["Pierre-rasoir éclatante"] = {
1224334,
1224335,
1230760,
},
["Marteau de réparation éclatant"] = {
1224338,
1230764,
},
["Q11a - Ready to Turn In Flavor Event 02 - Summon Indigo [DNT]"] = {
1224339,
},
["Q11a - Ready to Turn In Flavor Event 02 - Summon Slim [DNT]"] = {
1224340,
},
["Q11a - Ready to Turn In Flavor Event 02 - Summon Mister Snuggles [DNT]"] = {
1224341,
},
["[DNT] Ping Lock Bunny"] = {
1224344,
},
["[DNT] Fishing Rod"] = {
1224348,
},
["Apaisement des serpents agités"] = {
1224356,
},
["[DNT] Keep Talking"] = {
1224359,
},
["[DNT] Outfitter Currency"] = {
1224364,
},
["Q11b - Soothed Snake Clone Name Change [DNT]"] = {
1224365,
},
["[DNT] Keep Sitting"] = {
1224370,
1224999,
},
["Q11a/b - Quest Accept Conversation [DNT]"] = {
1224374,
},
["[DNT] Phase Transition Cosmetic"] = {
1224380,
},
["[DNT] Carry Water Bucket"] = {
1224381,
},
["[DNT] Acherus: Fade to Black"] = {
1224382,
1224383,
},
["Explosif surchargé"] = {
1224386,
},
["Explosif électrique"] = {
1224387,
1225325,
1240361,
},
["[DNT] Arator's Shield"] = {
1224388,
},
["Parachute cosmétique"] = {
1224396,
1224397,
1224398,
},
["Vaporisateur pyrotechnique"] = {
1224399,
1224450,
},
["Instabilité dimensionnelle"] = {
1224409,
1226326,
},
["Lancer de fiole"] = {
1224411,
1224412,
1224548,
1226530,
},
["0.0 - Onboarding Training Spell - Spell Visuals - Book in hand (DAS)"] = {
1224418,
},
["Population civile secourue"] = {
1224423,
},
["En train de nettoyer un tas de débris"] = {
1224424,
1224425,
1224426,
},
["Lancer de bombe à gravité"] = {
1224433,
},
["[DNT] Burrow - Combat Leave Leash"] = {
1224435,
1224436,
1224437,
1224438,
},
["[DNT] Lightning Torrent Precast Area Trigger Visual"] = {
1224439,
},
["Clientèle de Lune-d’Argent"] = {
1224441,
1224442,
},
["Bar"] = {
1224448,
1224461,
},
["Taillade de la lame maudite"] = {
1224456,
},
["Secousse ténébreuse"] = {
1224457,
1228149,
},
["Égide d’arpente-ombre"] = {
1224459,
1227803,
1227810,
},
["[Do not use]Void Corrosion"] = {
1224460,
},
["[Do not use]Soul Punch"] = {
1224462,
},
["Être dévot"] = {
1224463,
1234211,
1234212,
},
["[Do not use]Fragile Void Orb"] = {
1224466,
1224467,
1225243,
1225265,
1226250,
1226364,
},
["[Do not use]Abyssal Detonation"] = {
1224472,
1224474,
1224476,
1227149,
1227157,
1237110,
},
["Invocation de population civile secourue"] = {
1224473,
1224485,
1224487,
},
["Invocation de population citoyenne apeurée"] = {
1224475,
1224484,
1224486,
},
["[Do not use]Last Devotion"] = {
1224477,
},
["Gobelin tenant un KajaCola [DNT]"] = {
1224479,
1224542,
},
["Inspiration radieuse"] = {
1224480,
},
["Invocation de population civile apeurée"] = {
1224488,
},
["Invocation de population citoyenne secourue"] = {
1224489,
},
["[DNT] Missile de test"] = {
1224490,
1224520,
1224522,
},
["Évènement répétable – Duos infâmes – Plongeon céleste"] = {
1224491,
},
["Évènement répétable – Duos infâmes – Plongeon céleste, lancement"] = {
1224493,
},
["Impact électrique"] = {
1224494,
},
["Plongeon céleste"] = {
1224495,
},
["[DNT] Create AreaTrigger"] = {
1224496,
1224535,
},
["[DNT] Pêche"] = {
1224497,
},
["[DNT] Spawn Spell"] = {
1224500,
1253575,
1285034,
1285036,
1286957,
1289580,
1289664,
1290451,
1295165,
1295343,
1295866,
1316946,
1319721,
},
["[DNT] Hold the Line"] = {
1224501,
1254172,
},
["[DNT] Crystal Credit Spell"] = {
1224506,
},
["Évènement répétable – Duos infâmes – Plongeon céleste, sol"] = {
1224508,
},
["Jouet limite retour [DNT]"] = {
1224509,
},
["[DNT] Feu"] = {
1224510,
1224513,
},
["Jouet saut retour [DNT]"] = {
1224512,
},
["[DNT] Soin personnel 100 %"] = {
1224515,
},
["[DNT] Aura de leurre"] = {
1224516,
},
["Lightbloom VFX [TEMP]"] = {
1224517,
1224524,
},
["[DNT] Ping de test"] = {
1224518,
},
["Lightbloom VFX [DNT]"] = {
1224521,
1224525,
},
["[DNT] Name and Melee Weapon Override: Ferocious Pitfighter"] = {
1224531,
},
["Domination de Terminas"] = {
1224533,
},
["Masque sans-visage de vengeance"] = {
1224534,
1224537,
1224539,
},
["[DNT] Corrupted Crystal Credit - Destroy Crystal"] = {
1224536,
},
["[DNT] Phase Transition - Pt 03e - Conversation Event"] = {
1224543,
},
["Résonance du Vide"] = {
1224544,
1242018,
1242021,
},
["Festin de tique"] = {
1224546,
1224558,
1224957,
},
["[DNT] Start Scene - DSU"] = {
1224547,
},
["[DNT] Start Scene - LBR"] = {
1224552,
},
["[DNT] Kill Credit: Portal Opened"] = {
1224554,
},
["[DNT] Kill Credit: Dungeon"] = {
1224555,
},
["[DNT] Abandonner la quête"] = {
1224559,
1224571,
},
["Racines luméclat purulentes"] = {
1224562,
},
["Tac, l’épagneul de l’horloge"] = {
1224569,
},
["[DNT] Conversation : Les îles aux Dragons vous attendent"] = {
1224573,
},
["[DNT] Détruire les objets"] = {
1224575,
},
["État d’emote (Danse)"] = {
1224581,
1224641,
1224662,
1224668,
1224670,
1224671,
1224881,
1224915,
1231908,
1233023,
},
["[DNT] Deadly Lunge"] = {
1224582,
1224601,
},
["Verrouillage phasique"] = {
1224584,
1242978,
},
["En chaînes"] = {
1224585,
},
["Kill Credit Rescue"] = {
1224587,
},
["DNT"] = {
1224591,
1292471,
1294759,
1294779,
},
["Décharge des arcanes"] = {
1224595,
1224677,
1224690,
1224698,
1224704,
1224718,
1240181,
1240226,
1240391,
},
["Lit un livre – cosmétique"] = {
1224600,
},
["Strangulation de la Lumière"] = {
1224603,
},
["Lunettes de soleil cosmétiques d’intendant"] = {
1224642,
},
["[DNT] Housing - On or Near Road"] = {
1224654,
},
["[DNT]9.0 Dungeon - Theater of Pain - Lich Boss - Door Visual - ML"] = {
1224655,
},
["Ruée de zerglings"] = {
1224657,
1224666,
1224667,
},
["[DNT] Void Power T1 Stacker"] = {
1224683,
},
["[DNT] Void Power T0 Stacker"] = {
1224684,
},
["[DNT] Apply Void Power Tracking Buff - T1"] = {
1224685,
},
["<DNT> Summon"] = {
1224688,
1245887,
},
["[DNT] Refill Water Bucket"] = {
1224689,
},
["[DNT] Pour Water Bucket"] = {
1224691,
},
["Invocation d’un faucon-dragon du Puits de soleil"] = {
1224696,
1224705,
},
["Jauge de respiration"] = {
1224700,
1271613,
1271614,
1271615,
1271620,
1289396,
},
["Annuler l’aura de véhicule"] = {
1224709,
},
["[DNT] Carry Slop Bucket"] = {
1224710,
},
["[DNT] Carry Empty Water Bucket"] = {
1224711,
},
["Vide flou"] = {
1224714,
1224717,
1236880,
1236881,
1264285,
1264466,
1287728,
1304213,
},
["Points de vie à 10 %"] = {
1224715,
},
["Choc purificateur"] = {
1224719,
1224733,
},
["Mur de fragmentation"] = {
1224720,
},
["[DNT] Tanner"] = {
1224725,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium"] = {
1224728,
},
["[DNT] Pour Slop Bucket"] = {
1224729,
},
["[DNT] Refill Slop Bucket"] = {
1224730,
},
["Décret : lien par serment"] = {
1224731,
1224734,
},
["Noyau protégé"] = {
1224736,
1224749,
1231234,
},
["Lien par serment"] = {
1224737,
1239997,
},
["Plantation de graine résistante luminescente"] = {
1224738,
},
["[DNT] Fishkeeping"] = {
1224739,
},
["Faucon-dragon du Puits de soleil"] = {
1224751,
},
["Plantation de graine résistante primordiale"] = {
1224758,
},
["Plantation de graine résistante sauvage"] = {
1224759,
},
["Déluges des arcanes"] = {
1224762,
1224763,
1224765,
},
["Parjure"] = {
1224764,
},
["Servitude du roi"] = {
1224767,
1249240,
1252449,
},
["Invocation de trou du Vide"] = {
1224768,
1224772,
},
["[DNT] Holding Pitchfork"] = {
1224769,
1224770,
},
["Coin de pêche du Vide"] = {
1224771,
},
["Vortex océanique"] = {
1224773,
1303632,
},
["Lumière tournoyante"] = {
1224774,
1224821,
},
["Collier de dévotion"] = {
1224775,
},
["Règle de subjugation"] = {
1224776,
},
["[DNT] Berserker Collar"] = {
1224779,
},
["Ping d’invocation de clone"] = {
1224786,
},
["Conquérir"] = {
1224787,
1224791,
1224794,
1224795,
1232503,
1233491,
1247142,
1247150,
},
["Veille du roi-nexus"] = {
1224792,
1234816,
1234819,
1234948,
1250899,
},
["Murmures du destin"] = {
1224793,
1224799,
1224808,
1224811,
1224813,
1224823,
1225215,
1228379,
1228480,
1236913,
1237187,
1240879,
1249985,
},
["Commande en cours"] = {
1224805,
},
["Vaincre"] = {
1224812,
1224814,
1224815,
1224816,
1233492,
1233702,
},
["Maintain Summon - Lor'themar [DNT] NOT USED"] = {
1224817,
},
["Maintain Summon - Lor'themar [DNT]"] = {
1224818,
1224819,
},
["Grâce de Faol"] = {
1224826,
1228382,
1284956,
1291029,
},
["Énigme"] = {
1224854,
},
["Fragment touché par le Vide"] = {
1224856,
1224916,
1224917,
1224918,
},
["Crystallized[NOT USED]"] = {
1224861,
},
["Avis à cinq étoiles !"] = {
1224863,
},
["Images fractales"] = {
1224867,
1225099,
1227760,
},
["Fragments de destin"] = {
1224868,
1237184,
},
["[DNT] Q01 - Stay Awhile RP Chat Bubble"] = {
1224869,
},
["Cachet de broyeur d’âmes"] = {
1224870,
1225149,
1225151,
},
["Carry Wood VFX [TEMP]"] = {
1224871,
1224873,
},
["Feindre la mort permanent (étourdissement, impossible à pister, insensible, WADead06)"] = {
1224872,
},
["Phase Diving Puzzle - Start"] = {
1224875,
},
["Herbes lumimprégnées"] = {
1224877,
},
["Herbes primordiales"] = {
1224878,
},
["Herbes sauvages"] = {
1224879,
},
["Herbes du Vide"] = {
1224880,
},
["Feuille-d’argent lumimprégnée"] = {
1224882,
},
["Tranquillette lumimprégnée"] = {
1224883,
},
["Lys de mana lumimprégné"] = {
1224884,
},
["Azeracine lumimprégnée"] = {
1224885,
},
["Sanguironce lumimprégnée"] = {
1224886,
},
["Feuille-d’argent primordiale"] = {
1224887,
},
["Tranquillette primordiale"] = {
1224888,
},
["Lys de mana primordial"] = {
1224889,
},
["Azeracine primordiale"] = {
1224890,
},
["Sanguironce primordiale"] = {
1224891,
},
["Feuille-d’argent sauvage"] = {
1224892,
},
["Tranquillette sauvage"] = {
1224893,
},
["Lys de mana sauvage"] = {
1224894,
},
["Azeracine sauvage"] = {
1224895,
},
["Sanguironce sauvage"] = {
1224896,
},
["Feuille-d’argent liée par le Vide"] = {
1224897,
},
["Tranquillette liée par le Vide"] = {
1224898,
},
["Lys de mana lié par le Vide"] = {
1224899,
},
["Azeracine liée par le Vide"] = {
1224900,
},
["Sanguironce liée par le Vide"] = {
1224901,
},
["Réceptacle de ministre d’Arathor"] = {
1224902,
},
["Zone de suppression"] = {
1224903,
1224992,
1225015,
1250098,
1250105,
},
["Invocation du serment"] = {
1224906,
},
["Chopping Wood VFX [TEMP]"] = {
1224908,
1224909,
},
["Carry Crate [DNT]"] = {
1224912,
1253477,
},
["Arc de mana"] = {
1224913,
1224977,
1224980,
1225106,
1249800,
1249801,
1249803,
1249806,
},
["Sharpen Weapon [DNT]"] = {
1224914,
},
["[DNT] Umbric Struggling"] = {
1224954,
},
["[DNT] Torentia Wounded"] = {
1224955,
},
["[DNT] Carry Guts Bucket"] = {
1224956,
},
["[DNT] Carry Empty Bucket"] = {
1224958,
},
["[DNT] Severum Key Consume Override"] = {
1224966,
},
["Vol cosmique"] = {
1224969,
1224971,
1224975,
},
["Café raffiné"] = {
1224976,
},
["Q11a - Quest Interaction Teleport Visual - Fragrant Dreaming Glory [DNT]"] = {
1224997,
},
["Commandement de drake"] = {
1225009,
},
["Ordre : décapitation"] = {
1225010,
1234904,
},
["Éclats éthériens"] = {
1225011,
1225028,
1225054,
1225078,
1225107,
1270352,
},
["Ordre : assiéger"] = {
1225016,
},
["[DNT] Severum's Hunger"] = {
1225019,
1225021,
},
["Éclair purificateur"] = {
1225025,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - Exit"] = {
1225029,
},
["[DNT] Root Spell"] = {
1225071,
},
["Rune inférieure de dévastation du Crépuscule"] = {
1225074,
},
["[DNT] Feign Death"] = {
1225075,
1304089,
1308028,
},
["Portail vers l’Oasis"] = {
1225104,
},
["DNT  Podium Vehicle Rec"] = {
1225111,
},
["Décharge énergisante"] = {
1225113,
1225125,
},
["Mine de stase"] = {
1225116,
1225136,
1225142,
},
["Guardian: Arator (DNT)"] = {
1225122,
1226344,
},
["Arator"] = {
1225123,
1226345,
},
["Extrait maléfique"] = {
1225126,
1226727,
1226728,
1226729,
1227578,
1227584,
1227585,
},
["Surcharge d’herbe lumimprégnée"] = {
1225128,
},
["[DNT] Exit Vehicle - Voluntary"] = {
1225129,
},
["[DNT] Exit Vehicle"] = {
1225134,
1253610,
},
["Surcharge d’herbe primordiale"] = {
1225137,
},
["Lancer curatif"] = {
1225138,
},
["Surcharge d’herbe liée par le Vide"] = {
1225144,
},
["Surcharge d’herbe sauvage"] = {
1225150,
},
["Piétiner la fiole"] = {
1225152,
},
["[DNT] AreaTrigger"] = {
1225158,
1285141,
1285471,
1294523,
1295979,
},
["[DNT] Vehicle Ejected AreaTrigger Check"] = {
1225161,
},
["Dague de cérémonie"] = {
1225162,
1225174,
1225175,
1225179,
},
["Décharge anormale"] = {
1225163,
1225166,
1225167,
1225172,
},
["Repeatable Event - Dastardly Duos - Podium - bunny"] = {
1225165,
},
["[DNT] Res Spell"] = {
1225178,
},
["Queue de phénix thalassienne"] = {
1225182,
},
["Quête répétable des fondations 6 terminée"] = {
1225188,
},
["Quête répétable des fondations 2 terminée"] = {
1225189,
},
["Quête répétable des fondations 3 terminée"] = {
1225190,
},
["Quête répétable des fondations 4 terminée"] = {
1225191,
},
["Quête répétable des fondations 1 terminée"] = {
1225192,
},
["Vague de silence"] = {
1225193,
1225201,
1225205,
1244569,
1244570,
1296594,
},
["Quête répétable des fondations 5 terminée"] = {
1225194,
},
["[DNT] Heal Injured Arathi"] = {
1225195,
},
["Quête répétable des fondations 7 terminée"] = {
1225197,
},
["Âme expulsée"] = {
1225199,
1242304,
},
["[DNT] Player AreaTrigger"] = {
1225202,
},
["Bouche d’aération à mana"] = {
1225209,
1225213,
1225225,
1225237,
1225524,
1225526,
1225529,
1225530,
1225533,
1225534,
1225536,
1225546,
1225547,
1225548,
1225573,
},
["Colère enragée"] = {
1225210,
},
["Crainte de l’inconnu"] = {
1225218,
1225221,
1225226,
1225308,
1235815,
1239691,
},
["Échappement de mana"] = {
1225219,
},
["Phase 3"] = {
1225222,
},
["Phase 3 – porte"] = {
1225224,
},
["Prey [DNT]"] = {
1225229,
1229225,
1231697,
},
["Extrait sur les sombres invocations"] = {
1225232,
},
["Extrait des rituels sacrificiels"] = {
1225233,
1227565,
},
["Extrait de la mort prophétique"] = {
1225234,
1227551,
},
["Tenue de combat de flamme froide"] = {
1225236,
},
["Costume en émeraude magmatique"] = {
1225238,
},
["Harnois de bataille magmatique"] = {
1225239,
},
["Costume en citrine magmatique"] = {
1225242,
},
["Poisson-wyrm"] = {
1225244,
},
["Carnassier sin’dorei"] = {
1225245,
1225259,
},
["Traque-sang"] = {
1225246,
1225274,
},
["Tétra distordu"] = {
1225247,
1225280,
},
["Poisson du Puits de soleil"] = {
1225248,
1225278,
},
["Loa porte-bonheur"] = {
1225249,
1225284,
},
["Mérou creux"] = {
1225250,
1225267,
},
["Luminageoire tendre"] = {
1225251,
1225281,
},
["Télésage"] = {
1225252,
1225279,
1235207,
1235208,
1235210,
},
["Brochet fongipeau"] = {
1225253,
1225276,
},
["Poisson Vide-Néant"] = {
1225254,
1225268,
},
["Poisson-hérisson chatoyant"] = {
1225255,
1225272,
},
["Poisson-globe gigotant"] = {
1225256,
},
["Chantécaille réintroduit"] = {
1225257,
1225277,
},
["Pieuvre sinistre"] = {
1225258,
1225273,
},
["Vairon florequeue"] = {
1225260,
1225266,
},
["Étinsirène"] = {
1225261,
1225271,
},
["Guppy étripeur"] = {
1225262,
1225275,
},
["Poisson-lynx"] = {
1225263,
1225270,
},
["Truite des Chants éternels"] = {
1225264,
1225283,
},
["Crabe des racines"] = {
1225269,
1235172,
},
["Poisson-wyrm des arcanes"] = {
1225282,
},
["Fishing Journal - Looted - Learn - Entry"] = {
1225292,
},
["Captivité"] = {
1225297,
},
["Clientèle fidèle"] = {
1225298,
1225299,
1225300,
},
["Restauration rapide"] = {
1225301,
1225543,
},
["[DNT] Challenge Torentia Area Trigger"] = {
1225302,
},
["Bond cosmique"] = {
1225305,
},
["Repoussement de charge du Vide"] = {
1225307,
},
["Anomalie stable"] = {
1225309,
1225569,
},
["Entropic Consumption NOT USED"] = {
1225311,
},
["Accumulation de Désir du Vide"] = {
1225312,
},
["Choc galactique"] = {
1225315,
1225316,
1225317,
1225319,
1225321,
1225331,
1225631,
1226601,
1226602,
1226640,
1226647,
1226648,
1234817,
1234824,
1234896,
1248128,
1248132,
1248210,
},
["Volatilité renforcée"] = {
1225318,
},
["[DNT] Webbed State"] = {
1225320,
},
["Bois des Chants éternels"] = {
1225322,
},
["[DNT] Remove Web"] = {
1225324,
},
["Zul’Aman"] = {
1225335,
},
["Harandar"] = {
1225337,
},
["Cuivre éclatant"] = {
1225343,
},
["Protection d’Arator"] = {
1225346,
1225401,
1225403,
1225446,
1231211,
1238155,
1260770,
},
["Étain ombreux"] = {
1225347,
},
["Argent brillant"] = {
1225348,
},
["Cuivre éclatant riche"] = {
1225349,
},
["Veine de cuivre éclatant"] = {
1225350,
},
["Cuivre éclatant lumimprégné"] = {
1225351,
},
["Cuivre éclatant lié par le Vide"] = {
1225352,
},
["Cuivre éclatant sauvage"] = {
1225353,
},
["Cuivre éclatant primordial"] = {
1225354,
},
["Argent brillant riche"] = {
1225355,
},
["[DNT] Beam Finished"] = {
1225356,
},
["Veine d’argent brillant"] = {
1225357,
},
["Argent brillant lumimprégné"] = {
1225359,
},
["Argent brillant primordial"] = {
1225361,
},
["Argent brillant lié par le Vide"] = {
1225362,
},
["Argent brillant sauvage"] = {
1225363,
},
["Étain ombreux riche"] = {
1225365,
},
["Veine d’étain ombreux"] = {
1225366,
},
["Étain ombreux lumimprégné"] = {
1225367,
},
["Étain ombreux sauvage"] = {
1225368,
},
["Étain ombreux primordial"] = {
1225369,
},
["Étain ombreux lié par le Vide"] = {
1225370,
},
["Toile saisissante"] = {
1225375,
},
["Projection de lance-ombre"] = {
1225380,
},
["Guet d’Arator"] = {
1225383,
},
["Aura déclenchée d’Arator"] = {
1225384,
},
["En réparation"] = {
1225386,
},
["[DNT] Kill Arena Combatant"] = {
1225388,
},
["Exploit Area Trigger Damage"] = {
1225391,
},
["Surcharge de gisement imprégné"] = {
1225392,
},
["Choisir une zone"] = {
1225400,
},
["Réappropriation du destin"] = {
1225404,
1225440,
1225450,
1226848,
},
["Distorsion phasique"] = {
1225406,
1225408,
1225496,
1227884,
1228246,
1228251,
1228252,
1230338,
1232328,
1232524,
1232527,
1232528,
1232680,
1235068,
1242219,
1242221,
1242226,
1242374,
1242375,
1242377,
1242401,
1244116,
1247214,
1247601,
1250559,
1251629,
1251834,
1262124,
1278246,
},
["Égide du destin"] = {
1225407,
1229040,
},
["Cancel Stun [DNT]"] = {
1225410,
},
["Follow Trail 01 (DNT)"] = {
1225421,
},
["Cancel Scene 01 (DNT)"] = {
1225422,
1305203,
1310619,
},
["Prey Trail [DNT]"] = {
1225424,
1289353,
},
["Guardian: Orweyna (DNT)"] = {
1225426,
1225608,
},
["Orweyna"] = {
1225427,
1225606,
1226320,
},
["Start Q08 (DNT)"] = {
1225431,
},
["Cancel Guardian (DNT)"] = {
1225432,
1225609,
1294104,
},
["Abandon Q08 (DNT)"] = {
1225433,
},
["Boss Skirt Knockback Visual"] = {
1225437,
},
["Repoussement d’escamotage de boss"] = {
1225441,
},
["RP Chat Bubble on Alleria [DNT]"] = {
1225463,
},
["Feu sacré brûlant"] = {
1225466,
1265839,
},
["[DNT] Create Note"] = {
1225480,
},
["[DNT] Summon Rats"] = {
1225507,
1227134,
},
["Ouvrir la charte de quartier"] = {
1225512,
},
["Interagir (invocation de faucon-pérégrin sellé)"] = {
1225514,
},
["[DNT] Gallagio Loyalty Rewards Renown Unlock"] = {
1225515,
},
["Expérience imprudente"] = {
1225518,
},
["Flaques de Sang noir"] = {
1225520,
},
["<DNT> Mark Optionals Complete"] = {
1225528,
},
["<DNT> Wrong Choice"] = {
1225531,
},
["[DNT] Cosmetic Fire Ghost"] = {
1225532,
1268812,
},
["La miséricorde de la Lumière"] = {
1225535,
},
["<DNT> Take Increased Damage from Caster"] = {
1225539,
},
["Consommation du totem de Nalorakk"] = {
1225541,
},
["Fureur de Nalorakk"] = {
1225545,
},
["Aide des Loas"] = {
1225549,
1226000,
1226011,
},
["[DNT] TLS: Betrayal"] = {
1225552,
},
["[DNT] TLS: Betrayal - Delay"] = {
1225553,
},
["C’est pour un retrait"] = {
1225559,
},
["Botaniste avec abeille sur la tête"] = {
1225564,
},
["Vide tranché"] = {
1225570,
},
["[DNT] Empower Arator Visual"] = {
1225571,
},
["Marche des visions"] = {
1225572,
1233096,
1233432,
1233433,
1242263,
1246035,
1246089,
1246139,
1248617,
1251530,
1251777,
1264436,
1264438,
1264606,
1280882,
},
["Cadeau d’Aln’hara"] = {
1225578,
1225579,
1225580,
1225664,
1238438,
1238445,
},
["Image corporelle"] = {
1225585,
1264625,
},
["Cast After Teleport Broker VFX [DNT]"] = {
1225588,
},
["Marqueur de colonne A"] = {
1225594,
},
["Cosmetic – SitChairMed and Eat Meat Breakable"] = {
1225595,
},
["11.2 Renown - Delves - Purchasable Rare Delve Key - 1"] = {
1225596,
},
["11.2 Renown - Delves - Purchaseable Rare Delve Key - 2"] = {
1225597,
},
["Pêche des abysses"] = {
1225598,
1253064,
1256189,
1281946,
1286703,
1286820,
1293613,
1293615,
1293618,
1294525,
1294534,
},
["Disparition du corps"] = {
1225599,
1233095,
1264612,
},
["Maintain Summon - Arator [DNT]"] = {
1225602,
1225604,
1227112,
1254253,
1254254,
},
["Jauge de respiration - perte passive"] = {
1225603,
},
["Corruption de luméclat"] = {
1225605,
},
["Jauge de respiration - 0 %"] = {
1225610,
},
["[DNT] Slash Combo One - Range Check"] = {
1225612,
},
["Rayon d’échappement"] = {
1225613,
1225617,
1225627,
1225630,
1225639,
1225657,
1225698,
1233186,
},
["Diver - CANCEL ALL"] = {
1225614,
},
["Convergence de feu d’âmes"] = {
1225616,
1225623,
1225624,
1225626,
1225629,
1235120,
1249065,
1249068,
},
["Monde crépusculaire"] = {
1225634,
1249203,
1249213,
1249216,
1249217,
1249234,
1249235,
},
["Visuel de bûcher"] = {
1225637,
1225661,
1225746,
1225747,
1225749,
},
["Ombre souveraine"] = {
1225642,
},
["Grondement mineur"] = {
1225643,
1225653,
},
["Piques du crépuscule"] = {
1225645,
1239878,
1239879,
1239880,
1239888,
1239889,
1239892,
1239896,
1239897,
1239899,
1239900,
1239908,
1239910,
1239912,
1239953,
1239955,
1239956,
1239960,
1239962,
1239964,
1239965,
1251213,
1263130,
1263131,
1263136,
1263148,
1263149,
},
["Fracture enragée"] = {
1225673,
},
["Interdiction"] = {
1225675,
},
["Ruutani"] = {
1225678,
},
["[DNT] Area - Eversong Woods - Summon Orweyna"] = {
1225680,
},
["Lianes primordiales"] = {
1225681,
},
["Marqueur de colonne B"] = {
1225682,
},
["Active A1 [DNT]"] = {
1225683,
},
["[DNT]Savage Mauling"] = {
1225685,
},
["Marqueur de colonne C"] = {
1225686,
},
["Marqueur de colonne D"] = {
1225687,
},
["Marqueur de colonne E"] = {
1225688,
},
["Marqueur de colonne F"] = {
1225689,
},
["Active A2 [DNT]"] = {
1225691,
},
["Cancel Everything and Active Puzzle Auras [DNT]"] = {
1225697,
1291175,
},
["[DNT] BOSS 01 Aura"] = {
1225703,
1301815,
},
["Kill Credit - Match A [DNT]"] = {
1225705,
1225706,
},
["Active B1 [DNT]"] = {
1225708,
},
["Active B2 [DNT]"] = {
1225709,
},
["Kill Credit - Match B [DNT]"] = {
1225710,
1225711,
},
["Active C1 [DNT]"] = {
1225713,
},
["Active D1 [DNT]"] = {
1225714,
},
["Send Event and Clean Up [DNT]"] = {
1225715,
1225727,
1225729,
1225730,
1225733,
1225801,
1225803,
1225805,
},
["[DNT] Slash Combo Two  - Range Check"] = {
1225716,
1225717,
},
["Abasourdissement temporaire"] = {
1225718,
},
["Kill Credit - Match C [DNT]"] = {
1225723,
1225731,
},
["Kill Credit - Match D [DNT]"] = {
1225724,
1225732,
},
["Active D2 [DNT]"] = {
1225725,
},
["Active C2 [DNT]"] = {
1225726,
},
["[DNT] Deer Sleep + Create Advert channel"] = {
1225735,
},
["[DNT] Carry Empty Slop Bucket"] = {
1225737,
},
["[DNT] Turtle Sleep + Create Advert channel"] = {
1225739,
},
["[DNT] Discharge"] = {
1225741,
},
["Commencer la plongée"] = {
1225742,
1225743,
1256208,
},
["Téléportation de retour dans l’arène [prototype]"] = {
1225748,
},
["Ouvrir l’œil de Sephraliss"] = {
1225750,
1310696,
1310700,
1310701,
},
["[DNT] Material Node - Spawn Visual"] = {
1225751,
1242445,
1242682,
1243515,
1252073,
},
["Moteur : croisière sous contrôle"] = {
1225753,
},
["[DNT] Player Close Ping"] = {
1225755,
},
["Dépeçage – Ping de disparition"] = {
1225757,
},
["[DNT] Delete Neighborhood Charter"] = {
1225765,
},
["Invocation de chihuahua – Affichage de l’ensemble"] = {
1225768,
},
["Siège de l’ombre"] = {
1225793,
},
["[DNT] Random Void Beam Periodic"] = {
1225797,
},
["[DNT] Random Void Beam"] = {
1225798,
},
["Accessibility Vehicle [DNT]"] = {
1225800,
},
["Placeholder Scrolling Text RTC"] = {
1225804,
1294190,
},
["Retour financier"] = {
1225809,
},
["Update Phase Shift and Update Interaction [DNT]"] = {
1225812,
},
["Renforcement de l’œil"] = {
1225813,
},
["Clue Missile [DNT]"] = {
1225814,
},
["Surcharge de gisements primordiaux"] = {
1225817,
},
["Surcharge de gisements lumimprégnés"] = {
1225818,
},
["Surcharge de gisements sauvages"] = {
1225819,
},
["Surcharge de gisements liés par le Vide"] = {
1225820,
},
["Kill Credit - puzzle solved [DNT]"] = {
1225824,
},
["Visuel cosmétique"] = {
1225828,
},
["Énergie de luméclat"] = {
1225830,
},
["[DNT] Stay A while - AVL Begin"] = {
1225833,
},
["Add Decor 669 To Storage"] = {
1225837,
},
["Add Decor 670 To Storage"] = {
1225838,
},
["Add Decor 671 To Storage"] = {
1225839,
},
["Add Decor 672 To Storage"] = {
1225840,
},
["Potion d’invulnérabilité"] = {
1225843,
1296728,
1331903,
},
["Tiraillement"] = {
1225844,
},
["[DNT] Hologram Aura - Transform - Crypt Lord"] = {
1225847,
},
["[DNT] Hologram Aura - Transform - Evolved"] = {
1225849,
},
["[DNT] Hologram Aura - Transform - Thaed"] = {
1225850,
},
["[DNT] Hologram Aura - Transform - Mylton"] = {
1225851,
},
["[DNT] Scale Down"] = {
1225854,
},
["[DNT] Cover Spell - Object"] = {
1225861,
},
["[DNT] Cover Spell - Hologram"] = {
1225862,
},
["Create Conversation + Send Game Event [DNT]"] = {
1225868,
1227568,
1227623,
},
["[DNT] Phase Transition Darkness"] = {
1225872,
},
["Rune supérieure du Vide résonnant"] = {
1225873,
},
["Déguisement de murloc violet"] = {
1225877,
},
["[DNT] Hologram Aura - Transform - Crypt Lord - Despawn"] = {
1225882,
},
["Déguisement de renard rouge"] = {
1225884,
},
["[DNT] Hologram Aura - Transform - Evolved - Despawn"] = {
1225885,
},
["Déguisement de requin bleu"] = {
1225888,
},
["[DNT] Hologram Aura - Transform - Shrink Despawn"] = {
1225890,
},
["[DNT] Hologram Aura - Transform - Shrink Despawn - Impact"] = {
1225891,
},
["[DNT] Phase Transition Meteor"] = {
1225893,
1225905,
},
["Éradication des faibles"] = {
1225895,
1277402,
},
["Écailles altérées par le Vide"] = {
1225897,
},
["Cuir tanné par le Vide"] = {
1225901,
},
["Peau tannée par le Vide"] = {
1225902,
},
["Plaque trempée par le Vide"] = {
1225903,
},
["Peau tannée par le Vide raffinée"] = {
1225908,
},
["[DNT] Challenge Mode"] = {
1225909,
1225910,
},
["[DNT] Cancel Challenge Mode"] = {
1225912,
1225913,
},
["[DNT] Give Challenge Mode Credit"] = {
1225915,
1225916,
},
["Technomancie arcanique"] = {
1225918,
},
["[DNT] 12.0 Z4 - Local 01 - Matrean eats meat (DAS)"] = {
1225936,
},
["Batterie vide"] = {
1225937,
1225973,
},
["Diffuseur de luméclat"] = {
1225939,
},
["Diffuseur primordial"] = {
1225940,
},
["Diffuseur sauvage"] = {
1225941,
},
["Diffuseur du Vide"] = {
1225942,
},
["Appât majestueux des Chants éternels"] = {
1225943,
1226226,
},
["Appât majestueux de Zul’Aman"] = {
1225944,
1226227,
},
["Appât majestueux d’Harandar"] = {
1225945,
1226228,
},
["Appât majestueux de la tempête du Vide"] = {
1225946,
1226229,
},
["Lancement de quête : Chants éternels"] = {
1225947,
},
["Appât de bête grandiose"] = {
1225948,
1226230,
},
["Courroux vertueux"] = {
1225949,
1253060,
},
["Lancement de quête : Zul’Aman"] = {
1225957,
},
["Lancement de quête : Harandar"] = {
1225958,
},
["[DNT] Kid Reading Map"] = {
1225959,
},
["Lancement de quête : tempête du Vide"] = {
1225963,
},
["Lancement de quête : Arator"] = {
1225964,
},
["Transposeur en arc"] = {
1225966,
},
["[DNT] Teleport: Dalaran"] = {
1225977,
},
["Protection de bronze"] = {
1225990,
},
["Suture"] = {
1225992,
1232549,
},
["Camouflage d’Halazzi"] = {
1225999,
},
["Flamme de Jan’alai"] = {
1226010,
1235180,
1235507,
},
["Frappe de fléau stellaire"] = {
1226018,
1226024,
1226025,
1226347,
1226360,
1226442,
1226449,
1249037,
},
["[DNT] Face Terminas"] = {
1226020,
},
["Nova de fléau stellaire"] = {
1226042,
},
["[DNT] Summon Swiftsting"] = {
1226043,
},
["[DNT] Entry - Player Choice, Basic Run"] = {
1226047,
1242575,
1242683,
1243529,
1294022,
},
["[DNT] Entry - Player Choice, Abundant Run"] = {
1226049,
1242577,
1242684,
1243530,
},
["[DNT] Entry - Player Choice"] = {
1226051,
1242579,
1242685,
1243527,
},
["Disparition des raies attrapées au lasso"] = {
1226052,
1226054,
},
["[DNT] Entry - Player Choice, Door Open"] = {
1226056,
1242573,
1242686,
1243528,
},
["[DNT] Phase Transition Begin - Teleport"] = {
1226059,
},
["Nodule septarien"] = {
1226062,
},
["Morsure de distorsion"] = {
1226064,
},
["Gisements riches"] = {
1226065,
},
["Gisement de veine"] = {
1226066,
},
["Invite Menu [DNT]"] = {
1226067,
},
["Gisements lumimprégnés"] = {
1226068,
},
["Gisements sauvages"] = {
1226069,
},
["Gisements primordiaux"] = {
1226070,
},
["Gisements liés par le Vide"] = {
1226072,
},
["Montre des arcanes"] = {
1226081,
},
["Nexus de cristal instable"] = {
1226088,
},
["Nexus de cristal"] = {
1226089,
},
["Ritual Cast [DNT]"] = {
1226090,
},
["[DNT] Fire: Medium"] = {
1226094,
},
["[DNT] Fire: BIG"] = {
1226099,
},
["[DNT] Fire: HUGE"] = {
1226100,
},
["Void Empowerment Beam [DNT]"] = {
1226102,
},
["Onde de choc pulvérisante"] = {
1226104,
},
["Don de Sephraliss"] = {
1226131,
},
["Send Event, conditioned [DNT] TO DEPRECATE"] = {
1226142,
1226374,
1227601,
1227611,
1227613,
},
["Chronocorsaire"] = {
1226144,
},
["Activation du collecteur"] = {
1226152,
1231570,
},
["Réinitialisation du collecteur et de la manaforge"] = {
1226153,
1252435,
1254780,
},
["[DNT] Berserker Faction Override"] = {
1226155,
},
["[DNT] AOE Taunt - Periodic"] = {
1226156,
},
["Appât à Loa porte-bonheur"] = {
1226157,
1235312,
1237964,
},
["Protection de pêche amani"] = {
1226159,
1237919,
1237920,
},
["Appât à traque-sang"] = {
1226160,
1235486,
1237974,
},
["Appât à pieuvre sinistre"] = {
1226161,
1237965,
},
["[DNT] Torentia Key Consume Override"] = {
1226162,
},
["Maintain Summon - Halduron [DNT]"] = {
1226163,
1226164,
},
["Rations de pérégrin"] = {
1226166,
},
["Farandole quel’dorei"] = {
1226168,
1259657,
},
["Festin fleuri"] = {
1226169,
1237104,
1259656,
},
["Bento de champion"] = {
1226170,
},
["Rôti royal"] = {
1226171,
},
["Traque-sang braisé"] = {
1226172,
},
["Calamar cramoisi"] = {
1226173,
},
["Délicieux tétra fumé"] = {
1226174,
},
["Célébration d’Harandar"] = {
1226175,
1259658,
},
["Crabe des racines au beurre"] = {
1226176,
},
["Brochettes scintillantes"] = {
1226177,
},
["Assiette Néant-et-Vide"] = {
1226178,
},
["Luminageoire brûlé par le soleil"] = {
1226179,
},
["Roulés de poisson touchés par le Vide"] = {
1226180,
},
["Sageailes déformées"] = {
1226181,
},
["Filet touché par la gangrène"] = {
1226182,
},
["Côtelettes d’arcano"] = {
1226183,
},
["Assortiment de pêche du Crépuscule"] = {
1226184,
},
["Filet au feu-sorcier"] = {
1226185,
},
["Sagequeues"] = {
1226186,
},
["Florequeue grillé"] = {
1226187,
},
["Entremets des Chants éternels"] = {
1226188,
},
["Délice du Puits de soleil"] = {
1226189,
},
["Figues gangrebaies"] = {
1226190,
},
["Souper au feu de cheminée"] = {
1226191,
},
["Côtelettes enroulées de chardon sanglant"] = {
1226192,
},
["Thé de lys de mana"] = {
1226193,
},
["Thé de feuille-d’argent"] = {
1226194,
},
["Thé de sanguironce"] = {
1226195,
},
["Thé de tranquillette"] = {
1226196,
},
["Thé d’azeracine"] = {
1226197,
},
["Brochettes de fleurs"] = {
1226198,
},
["Ragoût imprégné de mana"] = {
1226199,
},
["Biscuits d’épices"] = {
1226200,
},
["Classique de Lune-d’Argent"] = {
1226201,
},
["Assortiment de la fourrageuse"] = {
1226202,
},
["Sandwich rapide"] = {
1226203,
},
["En-cas portable"] = {
1226204,
},
["Lames d’infinité"] = {
1226216,
1227671,
1227672,
1227675,
1227677,
1258746,
},
["Runes d’éveil"] = {
1226222,
1226231,
1226233,
1226245,
1226249,
1226252,
1227667,
1227750,
},
["Masse d’infusion cosmique"] = {
1226232,
1242255,
1242261,
1258761,
},
["Invocation d’une bête majestueuse des Chants éternels"] = {
1226234,
},
["Invocation d’une bête majestueuse de Zul’Aman"] = {
1226235,
},
["Invocation d’une bête majestueuse d’Harandar"] = {
1226236,
},
["Invocation d’une bête majestueuse de la tempête du Vide"] = {
1226237,
},
["Invocation d’une bête grandiose"] = {
1226238,
},
["<DNT> Conversation 1 Kill Credit"] = {
1226239,
},
["<DNT> Conversation 2 Kill Credit"] = {
1226240,
},
["<DNT> Conversation 3 Kill Credit"] = {
1226241,
},
["Raté !"] = {
1226243,
},
["Fanatisme de la Lumière"] = {
1226256,
},
["Bandelettes récentes"] = {
1226266,
},
["Port to Staging Area (visual on self)"] = {
1226268,
},
["Play RTC: ETV [DNT]"] = {
1226271,
1239539,
},
["Play RTC: LTV [DNT]"] = {
1226273,
1239612,
},
["Play RTC: DTV [DNT]"] = {
1226274,
},
["[DNT] Force Amani Faction - Hostile"] = {
1226275,
},
["Battle for Azeroth Timewalking Marker"] = {
1226276,
},
["Hurlement entropique"] = {
1226277,
1270279,
},
["[DNT] Phase Transition Begin - Screen Fade -> Teleport"] = {
1226279,
},
["[DNT] Cosmetic - Amani Wagon Beast Reigns"] = {
1226283,
1256041,
1269207,
},
["Ordre effroyable"] = {
1226285,
1226287,
},
["Franchir le portail"] = {
1226293,
1226639,
1226642,
1226702,
1226706,
1226708,
},
["Aboiement d’invocation"] = {
1226294,
1226295,
1226297,
1226301,
1226302,
1226307,
1226329,
},
["Avorton dévorant"] = {
1226298,
},
["Gavodon"] = {
1226299,
},
["Thrrrdgl"] = {
1226305,
},
["Attache d’imprégnation"] = {
1226311,
1226312,
1226314,
1226315,
1230505,
1237173,
1237891,
1238197,
1238751,
1238923,
1239800,
1243776,
},
["Arc long brins-de-Néant"] = {
1226316,
1242279,
1242281,
1242285,
1258844,
},
["Soie vivante"] = {
1226318,
1226322,
1226366,
},
["Wave Event: Orweyna (DNT)"] = {
1226319,
},
["Ichor arcanique"] = {
1226321,
1235797,
1243771,
1245318,
},
["Vision titanesque"] = {
1226323,
1226328,
1226338,
},
["Cancel Summon (DNT)"] = {
1226325,
},
["[DNT] 12.0 Z4 - Local 01 - The Void Peers Back - Q06 - Matrean transforms (DAS)"] = {
1226327,
},
["Harmonisation titanesque"] = {
1226333,
1226348,
},
["Mort tournoyante"] = {
1226339,
1226587,
1226605,
1226610,
1226641,
},
["Bâton de désintégration"] = {
1226342,
1227632,
1227636,
1227638,
1258836,
},
["Tranchoir dimensionnel"] = {
1226351,
1241326,
1241328,
1241335,
1241341,
1258935,
},
["Recommandation de l’Ordre des Braises"] = {
1226352,
},
["Recommandation de l’Amirauté des Portvaillant"] = {
1226353,
},
["Recommandation du Sillage des tempêtes"] = {
1226356,
},
["Recommandation de la 7e Légion"] = {
1226361,
},
["Cicatrice du Crépuscule"] = {
1226362,
1226363,
},
["[DNT] Create Arena"] = {
1226370,
},
["Tether Break Trigger [DNT]"] = {
1226376,
},
["Recommandation des Ankoïens du Brisant"] = {
1226379,
},
["(DNT) Kill Credit"] = {
1226382,
},
["Orbite sombre"] = {
1226384,
},
["Collecteur activé"] = {
1226386,
},
["Éclair errant"] = {
1226389,
1226398,
1237734,
1239139,
1244109,
},
["Recommandation de l’Expédition de Talanji"] = {
1226390,
},
["Recommandation des Volduni"] = {
1226391,
},
["Recommandation de la Brigade de l’Honneur"] = {
1226392,
},
["Explosion de surinfusion"] = {
1226394,
1226395,
1236759,
1248318,
1250175,
},
["Magister - Common A [DNT]"] = {
1226397,
},
["Recommandation de l’Empire zandalari"] = {
1226399,
},
["Recommandation des Affranchis"] = {
1226400,
},
["Lien de masse"] = {
1226401,
1226427,
1226437,
1241901,
1241904,
1241905,
1241906,
1241910,
1241915,
1241918,
1241927,
1245489,
1254484,
1254487,
1254488,
1254489,
1254490,
},
["Recommandation des Champions d’Azeroth"] = {
1226403,
},
["Image souveraine"] = {
1226404,
},
["Recommandation des Chercheurs tortollans"] = {
1226405,
},
["Recommandation de la Résistance de Mécarouille"] = {
1226410,
},
["[DNT]Cancel Astral Timepiece Aura"] = {
1226411,
},
["Ada l’Adorable"] = {
1226412,
},
["Brisure stellaire"] = {
1226413,
1226417,
1226418,
1226420,
},
["Recommandation de l’Accord d’Uldum"] = {
1226419,
},
["Lynx impérial radieux"] = {
1226421,
},
["[DNT] Hover Cosmetic"] = {
1226425,
},
["Energy Controller 1 [DNT]"] = {
1226428,
},
["Rupture du néant"] = {
1226441,
1226443,
1227209,
},
["Destin blessé"] = {
1226444,
},
["Égide résonnante"] = {
1226445,
1226505,
},
["Aspect des écailles"] = {
1226448,
},
["Aspect des crocs"] = {
1226450,
},
["Attraction de l’âme"] = {
1226468,
1226801,
1226850,
1226852,
1227602,
1227603,
1228050,
1228051,
},
["Renforcement maléfique"] = {
1226469,
},
["Récupérer une caisse de stockage bénie par la lune"] = {
1226470,
},
["Add Decor 674 To Storage"] = {
1226471,
},
["Récupérer un brise-vue cénarien"] = {
1226472,
},
["Récupérer un lit luxueux de Val’sharah"] = {
1226473,
},
["Récupérer un tapis rectangulaire cénarien"] = {
1226474,
},
["[DNT] [AUTOGEN] Collect Cenarion Round Rug - do not use - new asset"] = {
1226475,
},
["Récupérer un bureau kaldorei"] = {
1226476,
},
["Chemin de la main pleine"] = {
1226482,
},
["Rituel interrompu"] = {
1226492,
},
["Éclat des Naaru"] = {
1226494,
},
["[DNT] Void Teleport In"] = {
1226506,
1266670,
},
["Porc-épic glaneur de printemps"] = {
1226511,
},
["Zone de renforcement sacrée"] = {
1226512,
},
["Mines de Rampeterre"] = {
1226516,
1226573,
},
["Vagabond forestier enchanté"] = {
1226531,
},
["Porc-épic glaneur d’hiver"] = {
1226532,
},
["Porc-épic glaneur d’automne"] = {
1226533,
},
["11.1.5 Repeatable Events - Dastardly Duos - Bots - Enable"] = {
1226535,
},
["11.1.5 Repeatable Events - Dastardly Duos - Bots - Disable"] = {
1226536,
},
["Masquer l’emplacement"] = {
1226541,
},
["La fosse de l’Effroi"] = {
1226542,
1226579,
},
["Brèche Grouillante"] = {
1226543,
1226577,
},
["La Trame spiralée"] = {
1226544,
1226583,
},
["Le donjon de l’Abîme"] = {
1226545,
1226570,
},
["Grotte de Mycomancie"] = {
1226547,
1226575,
},
["Repos de Kriegval"] = {
1226548,
1226572,
},
["Le moulin à eau"] = {
1226549,
1226578,
},
["Le Puisard"] = {
1226550,
1226576,
},
["Tak-Rethan"] = {
1226551,
1226582,
},
["Sanctuaire Noctechute"] = {
1226552,
1226568,
},
["Chenal de ruelle"] = {
1226553,
1226588,
},
["Site d’excavation 9"] = {
1226555,
1226584,
},
["Se cacher dans l’herbe"] = {
1226556,
},
["Assaut des archives"] = {
1226558,
1226599,
},
["Mode photo éthérien"] = {
1226559,
},
["S.E.L.F.I.E. éthérien"] = {
1226561,
},
["Annuler le mode appareil photo P.R.O.F.I.L."] = {
1226562,
},
["En train de se cacher dans l’herbe"] = {
1226564,
},
["Cancel Aura: Phase Diving"] = {
1226581,
},
["[DNT] Send Event - 12.0 Z4 - Local 01 - Q6 Complete"] = {
1226592,
},
["Bouffée de fumée des Shul’ka"] = {
1226604,
},
["Réaction du détecteur"] = {
1226622,
},
["Orientation face à la canalisation"] = {
1226628,
},
["Fragment cosmique"] = {
1226656,
},
["[DNT] Tracking Data Flag: G-99 Breakneck Upgrade"] = {
1226661,
},
["Sauce piquante de l’Incontinental"] = {
1226665,
1226666,
1226667,
1226668,
},
["Défibrillateur des cartels"] = {
1226675,
1226676,
1226677,
1226678,
1226679,
1235399,
1235400,
},
["Create Rewards Card [DNT]"] = {
1226681,
},
["Au cœur des flammes"] = {
1226693,
1267045,
},
["[DNT] Boss Jump"] = {
1226698,
1226707,
},
["Antigravité"] = {
1226703,
},
["Anti-gravity Area Trigger (DNT)"] = {
1226704,
},
["Soutenir le Puits de soleil"] = {
1226712,
1226715,
1235787,
1235788,
1243066,
1245717,
1245732,
1264510,
1264511,
1264542,
},
["Invocation de Lumicelle"] = {
1226714,
},
["Projectile d’ombre périodique"] = {
1226717,
},
["Entrave soyeuse"] = {
1226721,
},
["[DNT] Void Bait Boss Emote"] = {
1226723,
},
["Contournement arcanique"] = {
1226724,
1242151,
},
["[DNT] Lock Conversation Ping"] = {
1226732,
},
["Gardien du portail"] = {
1226733,
},
["Scribe de l’âme – mort"] = {
1226736,
},
["Pas de régénération du mana"] = {
1226737,
},
["Cormère de flamme froide"] = {
1226740,
},
["Weechi"] = {
1226743,
},
["[DNT] Exit Vehicle - Involuntary"] = {
1226748,
},
["Tome béni"] = {
1226749,
1226754,
1226755,
1226756,
1226757,
},
["Chaleur de la flamme"] = {
1226753,
},
["Évènement répétable – Duos infâmes – Coffre de récompense – Déjà ouvert"] = {
1226759,
},
["Grand corbeau du prophète"] = {
1226760,
},
["Évènement répétable – Duos infâmes – Téléportation au camp – depuis le dôme (message)"] = {
1226767,
},
["[DNT] Summon Blood Elf"] = {
1226769,
1226773,
},
["[DNT] Plunderstorm Mainline Power Push Loot"] = {
1226770,
1226960,
1227135,
},
["<DNT> Play RTC"] = {
1226772,
1278121,
},
["En fuite !"] = {
1226776,
1255678,
1255681,
},
["Regard titanesque"] = {
1226777,
},
["[DNT] Pet Detection"] = {
1226784,
},
["Obliger le personnage invocateur à monter sur le véhicule"] = {
1226787,
},
["Terreur entropique"] = {
1226788,
},
["Toucher de la faille"] = {
1226790,
1226937,
},
["[Do not use]Astral Infusion Burst"] = {
1226817,
1226821,
1226824,
1228441,
},
["Summon Flying Mount [DNT]"] = {
1226818,
1285487,
1285492,
},
["Protection de Wey’nan"] = {
1226822,
1226835,
1226987,
1228028,
},
["Cassage d’éclats de bois clair"] = {
1226825,
},
["Orbe déchiqueteur d’âme"] = {
1226827,
1241090,
},
["[DNT] End Q02a"] = {
1226828,
},
["Éclats de gemme"] = {
1226831,
},
["Mélodie endeuillée"] = {
1226839,
},
["Repeatable Event - Dastardly Duos - Rideable Vehicle - UNUSED"] = {
1226847,
},
["Cormère gangre-née"] = {
1226851,
},
["Cormère en fusion"] = {
1226855,
},
["Cormère magmatique"] = {
1226856,
},
["Rejet du nexus"] = {
1226859,
},
["Évènement répétable – Duos infâmes – Véhicule à conduire – Conduire (passe-partout)"] = {
1226860,
},
["Tempête-de-sort primordiale"] = {
1226862,
1226867,
1226875,
1226876,
1226877,
1226908,
1230115,
},
["Pour l’Espoir de Lumière"] = {
1226872,
1226873,
},
["Collision d’étoiles"] = {
1226879,
},
["Private Conversation, conditioned [DNT]"] = {
1226880,
1266049,
},
["[DNT] In Scrying Area"] = {
1226885,
},
["[DNT] Leaving Scrying Area - Warning"] = {
1226886,
},
["Magie faiblissante"] = {
1226887,
},
["[DNT] Leaving Scrying Area - Cancel Aura"] = {
1226888,
},
["[DNT] Leaving Scrying Area - Wrapper"] = {
1226889,
},
["Add Decor 714 To Storage"] = {
1226892,
},
["Add Decor 715 To Storage"] = {
1226893,
},
["Add Decor 716 To Storage"] = {
1226894,
},
["Add Decor 717 To Storage"] = {
1226895,
},
["Add Decor 718 To Storage"] = {
1226896,
},
["Add Decor 719 To Storage"] = {
1226897,
},
["Récupérer un télescope du Reliquaire"] = {
1226898,
},
["Cube de soie"] = {
1226900,
},
["Taillade de récolte"] = {
1226903,
},
["Send Event - Quests Accepted"] = {
1226904,
},
["Espace détaché"] = {
1226906,
},
["Bougie rassurante de Trotteuse"] = {
1226910,
1226914,
},
["Conteneur rempli de soie"] = {
1226911,
},
["Magister - Common B [DNT]"] = {
1226920,
},
["Magister - Uncommon [DNT]"] = {
1226921,
},
["Magister - Rare [DNT]"] = {
1226922,
},
["Magister - Epic [DNT]"] = {
1226923,
},
["Tier 1 + Transfert"] = {
1226925,
},
["Tier 2 + Transfert"] = {
1226926,
},
["Tier 3 + Transfert"] = {
1226927,
},
["Tier 4 + Transfert"] = {
1226928,
},
["Tier 5 + Transfert"] = {
1226929,
},
["Tier 6 + Transfert"] = {
1226930,
},
["Tier 7 + Transfert"] = {
1226932,
},
["Tier 8 + Transfert"] = {
1226933,
},
["Tier 9 + Transfert"] = {
1226934,
},
["Tier 10 + Transfert"] = {
1226935,
},
["Tier 11 + Transfert"] = {
1226936,
},
["Réaction de la poudre d’Aln"] = {
1226939,
},
["Légendes perdues - réaccepter"] = {
1226940,
},
["Monsieur Mans"] = {
1226942,
},
["Ténèbres amères"] = {
1226943,
},
["<En phase vers un combat>"] = {
1226944,
},
["Démence aveugle"] = {
1226946,
},
["Bouclier obscur"] = {
1226948,
},
["<DNT> Channel Beam"] = {
1226953,
},
["Morsure des arcanes"] = {
1226954,
1226955,
},
["Flambée abyssale"] = {
1226962,
1226964,
1226967,
1226968,
1226979,
},
["<DNT> Play ARTC"] = {
1226966,
},
["Courroux du Vide"] = {
1226976,
1226990,
1227018,
1227730,
1227783,
1231581,
1232154,
1232435,
1232436,
1232450,
1232519,
1232838,
1232885,
1237127,
1237129,
1237255,
1244976,
1244979,
1266991,
1266992,
1283772,
},
["Conversation: Setup [DNT]"] = {
1226980,
1277273,
},
["Grand corbeau de l’archimage"] = {
1226983,
},
["À la faveur des ténèbres"] = {
1226995,
},
["Arrêter la Croisade"] = {
1227000,
1227004,
},
["[DNT] Q02ab Accept Event"] = {
1227002,
},
["Lumière de Liadrin"] = {
1227007,
1227009,
},
["Sables k’areshi"] = {
1227013,
1227014,
},
["[DNT] Q02ab Turn In Event"] = {
1227027,
},
["Bannière infâme"] = {
1227030,
},
["Cultivation arcanique"] = {
1227031,
1231542,
1231699,
1231702,
},
["Shul'ka Event [DNT]"] = {
1227034,
},
["Canalisation verte tressée"] = {
1227041,
},
["Lame-du-Vide embusquée"] = {
1227048,
1227049,
1227050,
1227051,
1248979,
},
["Cosmetic - Explosion [DNT]"] = {
1227053,
},
["Manifestation Beam [DNT]"] = {
1227054,
},
["Craquant"] = {
1227061,
},
["Podium de victoire"] = {
1227063,
},
["Couverture de Vide"] = {
1227065,
1232179,
},
["Méchante boulette épicée"] = {
1227066,
},
["[DNT] Devourer Vortex"] = {
1227068,
},
["Marcher sur des œufs"] = {
1227069,
1271972,
},
["En compagnie de Zul’jarra"] = {
1227071,
},
["Podium de victoire, record"] = {
1227073,
},
["Mesure de victoire : niveau d’objet moyen"] = {
1227074,
},
["<DNT> Zul'jarra Summon"] = {
1227075,
},
["Tyrannotort"] = {
1227076,
},
["Lige-Vide"] = {
1227078,
},
["[DNT] Cancel Sea's Bounty Aura"] = {
1227083,
},
["<DNT> Summon Zul'jarra"] = {
1227089,
},
["<DNT> Summon Zul'jin"] = {
1227090,
},
["<DNT> Summon Liadrin"] = {
1227091,
},
["<DNT> Followers"] = {
1227092,
},
["Lance un sort des notes dérobées."] = {
1227100,
},
["12.0 Z4 - Local 01 - The Void Peers Back - Q06 - Doodad Spell Visual (DAS)"] = {
1227103,
},
["[DNT] Ride Through Maisara"] = {
1227104,
1227106,
1227116,
1227125,
},
["11.2 Delves - Fungarians01 - V04 - Teleporter: Area Trigger (Hufton)"] = {
1227105,
},
["Bénédiction d’Halazzi"] = {
1227122,
1235249,
1235499,
1250998,
},
["Protection de la Flamme sacrée"] = {
1227124,
},
["Add Decor 721 To Storage"] = {
1227129,
},
["Add Decor 722 To Storage"] = {
1227130,
},
["Add Decor 723 To Storage"] = {
1227131,
},
["Add Decor 724 To Storage"] = {
1227132,
},
["Add Decor 725 To Storage"] = {
1227133,
},
["Vague frémissante"] = {
1227140,
1227163,
1227226,
1227227,
},
["Incrémentation d’évènement de pierre runique"] = {
1227143,
1233493,
1233593,
1238805,
1240398,
},
["Dans votre quartier"] = {
1227147,
},
["Leurre du Vide"] = {
1227158,
1227174,
1235967,
},
["[DNT] Void Tug of War"] = {
1227173,
},
["Récupérer un chandelier en fer forgé"] = {
1227187,
},
["Héraut de Sa’bak"] = {
1227192,
},
["[DNT] Summon voidspawn"] = {
1227195,
},
["Impact cosmique"] = {
1227197,
1227264,
1300372,
},
["Rune supérieure des étoiles infinies"] = {
1227206,
},
["Bouclier de Senn"] = {
1227208,
1232974,
},
["Portail vers le centre des Amani"] = {
1227213,
},
["Soulèvement vorace"] = {
1227221,
1227224,
1227225,
1227233,
},
["[DNT] Boss Spawn in Visual"] = {
1227222,
},
["[DNT] Despawn RP Clone"] = {
1227230,
},
["Bouclier de Bellamy"] = {
1227243,
},
["Chef"] = {
1227246,
},
["Pas phasique"] = {
1227250,
},
["Béni de Sa’bak"] = {
1227251,
},
["Projection magique"] = {
1227253,
},
["[DNT] Restart Quest"] = {
1227255,
1227260,
},
["Crachat instable"] = {
1227259,
},
["Fil transperçant"] = {
1227261,
1227263,
1227265,
1227742,
1237212,
1237907,
1245602,
1250388,
},
["Démolition d’âme usée"] = {
1227276,
1227277,
1227279,
1240197,
1240865,
1241357,
1246539,
},
["[Do not use]Mystic Orbstorm"] = {
1227281,
1227282,
1227283,
},
["Infusion arcanorunique"] = {
1227284,
1227285,
1227329,
1237103,
},
["Bouclier de Faol"] = {
1227287,
1232975,
},
["Rune supérieure de blessure hémorragique"] = {
1227288,
},
["Rune supérieure de l’appendice dénaturé"] = {
1227294,
},
["Évènement répétable – Duos infâmes – Projecteur, à angle"] = {
1227307,
},
["Rune supérieure du rituel du Vide"] = {
1227311,
},
["Phase 4"] = {
1227318,
1239420,
},
["Phase 4 – soleil brisé"] = {
1227320,
},
["Arcane Projector - Aura Required [DNT]"] = {
1227321,
},
["Collecteur désactivé"] = {
1227323,
},
["Arcane Projector - Cancel Everything [DNT]"] = {
1227325,
},
["Collecteur alimenté"] = {
1227332,
},
["Apocalypse en vue"] = {
1227338,
1227707,
},
["Coup de pied dans la poussière"] = {
1227341,
1227342,
},
["Rayon frénétique"] = {
1227344,
},
["Cataclysme astral"] = {
1227347,
1227348,
1237131,
1237134,
},
["Consommation du Vide"] = {
1227351,
1255168,
},
["Invocation de Léona Marchobscure"] = {
1227356,
1227357,
1258569,
1258570,
1261656,
1261657,
},
["Champ du feu"] = {
1227363,
1227366,
},
["Brisecoquille"] = {
1227367,
1227373,
},
["Résonance arcanique"] = {
1227377,
1227379,
},
["Carcan cristallin"] = {
1227378,
},
["Bannière de la Radiance de la Flamme"] = {
1227383,
},
["[DNT] Summon Rare - Camp 002 - Rare 001"] = {
1227389,
},
["[DNT] Summon Rare - Camp 004 - Rare 002"] = {
1227396,
},
["Téléportation – phase 1"] = {
1227398,
},
["[DNT] Stack of aura visual"] = {
1227399,
1227402,
1227403,
1227404,
1227405,
},
["Phase 1"] = {
1227401,
1273408,
},
["Réinitialisation de la provocation"] = {
1227407,
},
["[DNT] Summon Rare - Camp 007 - Rare 002"] = {
1227408,
},
["Gossip Ping [DNT]"] = {
1227411,
},
["Zap Filter [DNT]"] = {
1227412,
},
["Renforcement fugace"] = {
1227413,
1235627,
1235629,
},
["Disrupteur arcanique"] = {
1227414,
1227535,
1227537,
},
["[DNT] Summon Rare - Camp 021 - Rare 002"] = {
1227415,
},
["[DNT] Summon Rare - Camp 023 - Rare 002"] = {
1227418,
},
["[DNT] Summon Rare - Camp 024 - Rare 002"] = {
1227419,
},
["Présence affamée"] = {
1227420,
1251978,
},
["Regard venu d’en haut"] = {
1227422,
1277434,
},
["[DNT] Xal'atath Dissolve In"] = {
1227424,
},
["[DNT] Xal'atath Dissolve Out"] = {
1227425,
1257596,
},
["Mort venue d’en haut"] = {
1227426,
1227430,
1250732,
1253310,
1277696,
},
["Suivi de rune d’éveil"] = {
1227428,
},
["Summon the Haranir [DNT]"] = {
1227445,
},
["Summon Shul'ka [DNT]"] = {
1227446,
},
["Summon Orweyna [DNT]"] = {
1227447,
},
["[DNT] Cosmetic - Invisible Channel (Always Face Target)"] = {
1227449,
},
["Distributeur de runes cassé"] = {
1227451,
},
["Gagnez !"] = {
1227452,
},
["Gagnez gros !"] = {
1227453,
},
["Gagnez plus gros !"] = {
1227454,
},
["Perdez !"] = {
1227455,
},
["Perdez gros !"] = {
1227456,
},
["Transformation de persécution"] = {
1227461,
},
["Bond de persécution"] = {
1227465,
1227467,
},
["Évènement répétable – Duos infâmes – Descente du tank à feux d’artifice"] = {
1227473,
},
["11.2 Faction Feature - Set Level and Gear Level Boss Whisper Warning [DNT]"] = {
1227474,
},
["Charge de Vide"] = {
1227475,
},
["Fermentation de l’élixir"] = {
1227497,
1232845,
1304120,
},
["Invocation d’orphelin de Khaz Algar"] = {
1227498,
},
["Cri de persécution"] = {
1227500,
},
["Play RTC: Shaladrassil Overrun [DNT]"] = {
1227505,
},
["Play RTC: Haranir Elders Refuse [DNT]"] = {
1227507,
},
["Phéromones stimulantes"] = {
1227511,
},
["Transport de bois clair"] = {
1227519,
},
["Pointes des Shul’ka"] = {
1227521,
},
["Intervention d’Amarakk"] = {
1227523,
1227525,
},
["[DNT] Arcane Zap"] = {
1227526,
1227545,
},
["RP (DNT)"] = {
1227527,
},
["12.0 Delves - Eversong01 - Escape Rope: 2. Teleport (Hufton)"] = {
1227531,
},
["12.0 Delves - Eversong01 - Escape Rope: 1. Prompt (Hufton)"] = {
1227532,
},
["Mort volante"] = {
1227533,
1275631,
},
["Invocation de personnage attaquant de l’arène"] = {
1227536,
},
["Javelot en bois clair"] = {
1227538,
1227539,
1227588,
},
["[DNT] Arcane Ritual"] = {
1227544,
},
["Charge de relance"] = {
1227547,
},
["Cosmos dévorant"] = {
1227555,
1227556,
1227557,
1227559,
1238843,
1238865,
1238882,
1261387,
1261388,
},
["Flétrissement de givre"] = {
1227560,
},
["Évènement répétable – Duos infâmes – Jouet – Bannière – Dans le dôme – Menace"] = {
1227561,
},
["Rage implacable"] = {
1227563,
},
["Transport de caisse - naga (nage)"] = {
1227569,
},
["Sur ses gardes"] = {
1227570,
1227625,
},
["Ping de Léona – Ramon’ta vaincu"] = {
1227575,
},
["Piétinement de plantation"] = {
1227577,
},
["Frappes de gemme"] = {
1227582,
},
["Frappe de gemme"] = {
1227586,
},
["Hurlement de l’hiver"] = {
1227587,
},
["Ping de personnage attaquant de l’arène"] = {
1227591,
},
["Play Camera Grab Scene (DNT)"] = {
1227592,
1247673,
1248494,
1251459,
1261105,
1263375,
1282948,
1284011,
1285590,
1290387,
1290403,
1296181,
1296186,
1302233,
},
["Play Timeline Scene (DNT)"] = {
1227593,
1235029,
1236995,
1237116,
1239499,
1239660,
1240327,
1242625,
1246380,
1250090,
1253626,
1277832,
1282853,
1283588,
1283782,
1285653,
1286062,
1286065,
1288669,
1288670,
1288882,
1292013,
1292835,
1298771,
1306210,
1306271,
1306309,
1308080,
1311088,
1317697,
1320989,
},
["Repeatable Event - Dastardly Duos - Mob - Widget - Survival Score (on player)"] = {
1227597,
},
["Distributeur d’amusement de Conjonction entropique"] = {
1227604,
},
["Energy Bar [DNT]"] = {
1227605,
1309059,
},
["Distributeur d’amusement de Durcissement du Néant"] = {
1227607,
},
["Tentacule douteux"] = {
1227612,
},
["[DNT] Kill Credit - Javelin Sharpened"] = {
1227614,
},
["[DNT] Legendary Cloak Talent Config"] = {
1227617,
},
["Repeatable Event - Dastardly Duos - Grant Credit - Win"] = {
1227620,
},
["Échelle : 200-300 %"] = {
1227630,
},
["[DNT] Exclude Summon"] = {
1227634,
},
["Effrayer le faucon-pérégrin"] = {
1227643,
1233791,
},
["Cosmetic - Small Explosion [DNT]"] = {
1227644,
},
["Cancel combat target (DNT)"] = {
1227646,
},
["Mite Kill Credit [DNT]"] = {
1227648,
},
["Phase de commencement du rituel"] = {
1227649,
1227969,
},
["Summon Mite Big Boys [DNT]"] = {
1227653,
},
["Trigger IGC [DNT]"] = {
1227654,
},
["Summon Mite [DNT]"] = {
1227655,
},
["Conversation: Payoff [DNT]"] = {
1227657,
},
["Poings du seigneur du Vide"] = {
1227659,
1227663,
1227665,
1227864,
1243053,
1243054,
1243055,
1243056,
1243057,
1244609,
1244610,
1252103,
},
["Cosmetic - Ward [DNT]"] = {
1227664,
},
["[DNT] Q05 Power Bar"] = {
1227670,
},
["Heurt d’éclat"] = {
1227676,
},
["Transport de caisse - naga (debout)"] = {
1227678,
},
["Fauchage de Carl"] = {
1227679,
1227697,
1227701,
1227937,
1227938,
},
["[DNT] Dissolve Out"] = {
1227680,
},
["Entaille dévorante"] = {
1227681,
1227682,
1227685,
1239123,
1239127,
1239507,
1239519,
1239525,
1239541,
1239542,
},
["Bloqueur de heurt d’éclat"] = {
1227683,
},
["[DNT] Kill Credit - Wood Chopped"] = {
1227687,
},
["Oubli instable"] = {
1227688,
1227705,
1227757,
1227761,
1227763,
1227766,
1227767,
1227780,
1229334,
1229335,
1229379,
1233991,
1233993,
1234011,
1234012,
1235150,
1235152,
},
["Assaut soyeux"] = {
1227689,
},
["Entangling Roots Casting [DNT]"] = {
1227693,
},
["Traqueur de cible de revers"] = {
1227698,
},
["[DNT] Kill Credit - Javelin Placed"] = {
1227706,
},
["Application d’huile de cendre de faucon-dragon"] = {
1227708,
1227709,
1227711,
},
["[DNT] Ethereal Arcane Cloak"] = {
1227712,
},
["Fusionner l’aile du Vide"] = {
1227715,
1227734,
1227891,
1227897,
1227898,
},
["Add Decor 744 To Storage"] = {
1227716,
},
["[DNT] Cosmetic - Coal Visual"] = {
1227717,
},
["Greater Alndust Spawn Spell [DNT]"] = {
1227718,
},
["Forme spectrale"] = {
1227721,
1229378,
},
["Application de poudre d’Aln"] = {
1227725,
},
["[DNT] Cosmetic Light"] = {
1227726,
},
["Portail d’accès"] = {
1227727,
1227890,
1227899,
1230367,
1230806,
1230808,
1233319,
1233363,
1233373,
1234803,
1239568,
1239573,
1239576,
1239580,
1239638,
1239639,
1240107,
1240149,
1240589,
1241130,
1247095,
1247630,
1247631,
1247697,
1247700,
1247704,
1247706,
1247707,
1247708,
1249898,
1249899,
1249900,
1249901,
1249902,
1250249,
1250250,
1251035,
1300340,
1301301,
1301630,
1301632,
},
["Conversation Aura: Talk/Salute [DNT]"] = {
1227731,
},
["Stun DR Tracker"] = {
1227732,
},
["L’appel de la flamme"] = {
1227740,
1227771,
},
["[DNT] Dismiss Summon"] = {
1227741,
},
["[DNT] Breadcrumb Questgiver Spawn Aura"] = {
1227743,
},
["[DNT] Shortsighted Darkness"] = {
1227744,
1239320,
},
["Pinging Guards [DNT]"] = {
1227762,
},
["Customer Controller - Alliance [DNT]"] = {
1227764,
},
["Prey Hunt Meter - Periodic Aura [DNT]"] = {
1227769,
1230202,
1231637,
},
["[DNT] Despawn Instantly"] = {
1227770,
},
["Prey Hunt Meter - Stacks [DNT]"] = {
1227773,
1230201,
1231135,
},
["Energy Controller 2 [DNT]"] = {
1227775,
},
["Reforger le masque de Némésis"] = {
1227781,
},
["Outrage des arcanes"] = {
1227782,
1227784,
1233978,
1243908,
},
["Invasions de l’au-delà"] = {
1227786,
},
["Pas de défi"] = {
1227787,
},
["[DNT] Void Debuffed"] = {
1227788,
},
["Renforcement par le bois clair"] = {
1227797,
},
["Player Adverts (DNT)"] = {
1227801,
},
["[DNT] Material Collection - TEST POINTS"] = {
1227802,
},
["Mâchoires d’ombre"] = {
1227814,
},
["Arrêter et faire le point"] = {
1227822,
},
["[DNT] [AUTOGEN] Add Decor 749 To Storage"] = {
1227824,
},
["[DNT] [AUTOGEN] Add Decor 750 To Storage"] = {
1227825,
},
["Récupérer une chope en bois"] = {
1227826,
},
["[DNT] [AUTOGEN] Add Decor 752 To Storage"] = {
1227827,
},
["[DNT] [AUTOGEN] Add Decor 753 To Storage"] = {
1227828,
},
["[DNT] [AUTOGEN] Add Decor 754 To Storage"] = {
1227829,
},
["[DNT] [AUTOGEN] Add Decor 755 To Storage"] = {
1227830,
},
["[DNT] [AUTOGEN] Add Decor 756 To Storage"] = {
1227831,
},
["[DNT] [AUTOGEN] Add Decor 757 To Storage"] = {
1227832,
},
["[DNT] [AUTOGEN] Add Decor 758 To Storage"] = {
1227833,
},
["Récupérer un plateau de fromages et mines de Dornic"] = {
1227834,
},
["[DNT] [AUTOGEN] Add Decor 760 To Storage"] = {
1227835,
},
["[DNT] [AUTOGEN] Add Decor 761 To Storage"] = {
1227836,
},
["[DNT] [AUTOGEN] Add Decor 762 To Storage"] = {
1227837,
},
["[DNT] [AUTOGEN] Add Decor 763 To Storage"] = {
1227839,
},
["[DNT] [AUTOGEN] Add Decor 764 To Storage"] = {
1227840,
},
["[DNT] [AUTOGEN] Add Decor 765 To Storage"] = {
1227841,
},
["Récupérer un tome de nihilisme du Crépuscule ouvert"] = {
1227842,
},
["[DNT] [AUTOGEN] Add Decor 767 To Storage"] = {
1227843,
},
["Récupérer un tome de nihilisme du Crépuscule"] = {
1227844,
},
["[DNT] [AUTOGEN] Add Decor 769 To Storage"] = {
1227845,
},
["Implosion d’essence"] = {
1227848,
1231059,
1239975,
1239976,
1239980,
1261800,
},
["[DNT] [AUTOGEN] Add Decor 770 To Storage"] = {
1227853,
},
["[DNT] [AUTOGEN] Add Decor 482 To Storage"] = {
1227854,
},
["[DNT] [AUTOGEN] Add Decor 483 To Storage"] = {
1227855,
},
["[DNT] [AUTOGEN] Add Decor 484 To Storage"] = {
1227856,
},
["[DNT] [AUTOGEN] Add Decor 487 To Storage"] = {
1227857,
},
["[DNT] [AUTOGEN] Add Decor 488 To Storage"] = {
1227858,
},
["[DNT] [AUTOGEN] Add Decor 492 To Storage"] = {
1227859,
},
["[DNT] [AUTOGEN] Add Decor 493 To Storage"] = {
1227860,
},
["[DNT] [AUTOGEN] Add Decor 771 To Storage"] = {
1227861,
},
["[DNT] [AUTOGEN] Add Decor 772 To Storage"] = {
1227862,
},
["[DNT] [AUTOGEN] Add Decor 773 To Storage"] = {
1227863,
},
["Masse excédentaire"] = {
1227865,
1227866,
1228206,
},
["[DNT] Arcane Holo Cosmetic"] = {
1227869,
},
["Parler à Carl"] = {
1227872,
},
["11.1.7 Lorewalking - Elves - Sunwell Visual (AS)"] = {
1227873,
},
["Test Cone Explosion 2 Not USED"] = {
1227877,
},
["Onde de choc entropique"] = {
1227881,
},
["Rayon de relique"] = {
1227893,
1228101,
1228102,
},
["[DNT] East Stave Spawngroup Event"] = {
1227903,
},
["[DNT] Central Stave Spawngroup Event"] = {
1227905,
},
["[DNT] West Stave Spawngroup Event"] = {
1227906,
},
["[DNT] Stun"] = {
1227908,
1231190,
},
["Vol dynamique basique"] = {
1227912,
},
["Mort du Vide"] = {
1227913,
},
["Transport de caisse"] = {
1227920,
1257167,
1303820,
},
["Robot culinaire 3000"] = {
1227923,
1227925,
1227932,
1227936,
},
["[DNT] Bronze Teleport Visual"] = {
1227924,
},
["Rouleau de tisse-arcane"] = {
1227926,
},
["Corde grappin"] = {
1227927,
1227934,
},
["Membre de l’équipage survivant"] = {
1227929,
},
["Arpente-racine"] = {
1227930,
1227931,
1228145,
1238686,
1260226,
1260227,
1260715,
1266797,
1307042,
1307043,
},
["Tissage arcanique"] = {
1227935,
1227943,
},
["Test Spell 3 [DNT]"] = {
1227939,
},
["teleport (DNT)"] = {
1227941,
1228522,
1287515,
1287560,
1292908,
},
["Test Spell 4 [DNT]"] = {
1227942,
1283444,
},
["Embuscade poissonneuse"] = {
1227945,
},
["Retombées du rituel"] = {
1227946,
1227951,
1227952,
1227953,
},
["Matrean Name Override [DNT]"] = {
1227949,
},
["Invocation de la monture des Haranir"] = {
1227957,
1227960,
},
["État masqué"] = {
1227959,
},
["Lancer de poudre d’Aln"] = {
1227965,
},
["Interface de bombardement"] = {
1227966,
},
["Toy Return Limiter [DNT]"] = {
1227967,
},
["Réinitialisation de la monture des Haranir"] = {
1227968,
1286534,
},
["Porte un éclat de Vide"] = {
1227972,
1227973,
1227974,
1240751,
},
["Blood Knight - Common A [DNT]"] = {
1227976,
},
["Farstrider - Common B [DNT]"] = {
1227977,
},
["Blood Knight - Epic [DNT]"] = {
1227978,
},
["Blood Knight - Rare [DNT]"] = {
1227979,
},
["Blood Knight - Uncommon [DNT]"] = {
1227980,
},
["Farstrider - Common A [DNT]"] = {
1227981,
},
["Blood Knight - Common B [DNT]"] = {
1227982,
},
["Farstrider - Epic [DNT]"] = {
1227983,
},
["Farstrider - Rare [DNT]"] = {
1227984,
},
["Farstrider - Uncommon [DNT]"] = {
1227985,
},
["Shadow - Common A [DNT]"] = {
1227986,
},
["Shadow - Common B [DNT]"] = {
1227987,
},
["Shadow - Epic [DNT]"] = {
1227988,
},
["Shadow - Rare [DNT]"] = {
1227989,
},
["Shadow - Uncommon [DNT]"] = {
1227990,
},
["Magister - Weekly Complete [DNT]"] = {
1227992,
},
["[DNT] [AUTOGEN] Add Decor 825 To Storage"] = {
1227994,
},
["[DNT] [AUTOGEN] Add Decor 826 To Storage"] = {
1227995,
},
["[DNT] [AUTOGEN] Add Decor 827 To Storage"] = {
1227996,
},
["Récupérer une causeuse éclairée de l’Incontinental"] = {
1227997,
},
["Récupérer un canapé éclairé de l’Incontinental"] = {
1227998,
},
["Start Conversation + Send Event if Condition is True[DNT]"] = {
1227999,
1244952,
1245290,
1249032,
1263302,
},
["[DNT] Quest Push: Create a Neighborhood"] = {
1228012,
},
["Ajouter de la poussière à gauche"] = {
1228013,
},
["Ajouter de la poudre à gauche"] = {
1228014,
},
["En ajouter"] = {
1228015,
1228018,
1228022,
},
["En ajouter beaucoup"] = {
1228016,
1228019,
1228023,
},
["Ajouter de la poudre au milieu"] = {
1228017,
},
["Ajouter de la poussière au milieu"] = {
1228020,
},
["Ajouter de la poudre à droite"] = {
1228021,
},
["Ajouter de la poussière à droite"] = {
1228024,
},
["Alimentation du collecteur"] = {
1228027,
},
["Debout sur une rune"] = {
1228029,
},
["[DNT] Legion Remix Designer"] = {
1228039,
},
["Override Spell Testing"] = {
1228040,
},
["Override Spell Testing 2"] = {
1228041,
},
["[DNT] RP Battlecry"] = {
1228042,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - High Score"] = {
1228057,
},
["Rage déliée"] = {
1228059,
1228069,
1228070,
1228144,
1240194,
1240215,
1240260,
1245693,
1270444,
1270448,
1270449,
1270476,
},
["Rouleau de soie du feu solaire"] = {
1228060,
},
["Tissage de soie du feu solaire"] = {
1228062,
1228064,
},
["Ralliement de l’Ombre-Garde"] = {
1228065,
1230568,
},
["Prince-nexus"] = {
1228067,
},
["Invite Rep Script [DNT]"] = {
1228071,
},
["Void Confluence [DNT]"] = {
1228073,
},
["Rayons du nexus"] = {
1228075,
1228076,
1228080,
1228081,
1228082,
1232396,
},
["[DNT] Artifact Swap"] = {
1228078,
},
["Rituel final"] = {
1228084,
},
["Maintain Arator Guardian [DNT]"] = {
1228087,
},
["Summon Arator [DNT]"] = {
1228092,
},
["Summon Mel [DNT]"] = {
1228093,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - Last Score"] = {
1228094,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - Cap"] = {
1228096,
},
["Exclusion Aura [DNT]"] = {
1228097,
},
["Bonus Token [DNT]"] = {
1228104,
},
["Ping du personnage gardien"] = {
1228106,
},
["Influence"] = {
1228107,
},
["Brise-Néant"] = {
1228113,
1228114,
1228115,
1228116,
1228119,
1228156,
1228202,
1236873,
1237101,
},
["Maîtrise du lieur du Vide"] = {
1228117,
1228147,
1228174,
1228201,
1243344,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - Gear"] = {
1228124,
},
["Kill Credit to Player (DNT)"] = {
1228125,
},
["Tempête de masses"] = {
1228126,
1228127,
1261645,
1261652,
1310309,
},
["Cor de guerre runique"] = {
1228128,
},
["Piège de forestière-sombre"] = {
1228135,
},
["Évènement répétable – Duos infâmes – Podium – Choix de mesure – Meilleur score"] = {
1228137,
},
["Évènement répétable – Duos infâmes – Podium – Choix de mesure – Plus récent score"] = {
1228138,
},
["Crocilisque réintroduit"] = {
1228146,
},
["Blood Elf Hold Clipboard/notes/paper [DNT]"] = {
1228153,
},
["Entropic Conjunction Previs NOT USED"] = {
1228154,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - Average iLvl"] = {
1228157,
},
["Repeatable Event - Dastardly Duos - Podium - Choose Metric - Average iLvl"] = {
1228158,
},
["Cette personne veut à boire"] = {
1228159,
1240302,
},
["Tempête de silence"] = {
1228161,
1228166,
1228168,
1228188,
},
["Souffle dimensionnel"] = {
1228163,
1237068,
1228164,
1228196,
1228197,
1236872,
1236874,
},
["Zap cosmique"] = {
1228167,
},
["Vermine grouillante"] = {
1228172,
},
["[DNT] Dummy Aura - Brew Obtained"] = {
1228175,
1240301,
},
["Cloche antique de tintement perpétuel"] = {
1228177,
1228183,
},
["Servir la boisson"] = {
1228185,
1240300,
},
["Cloche maudite de tintement incessant"] = {
1228199,
1228200,
},
["Tourbe violette"] = {
1228204,
},
["Injection empoisonnée"] = {
1228205,
},
["Gravité collective"] = {
1228207,
1247217,
1247218,
},
["Moisson astrale"] = {
1228209,
1228210,
1228212,
1228213,
1228214,
1229049,
1229051,
1229177,
1229346,
1229347,
1229348,
1231015,
1231390,
1233979,
1233997,
1244998,
},
["Manifestation arcanique"] = {
1228211,
1229160,
},
["Oblitération arcanique"] = {
1228215,
1228216,
1228217,
1228218,
1232775,
},
["Marque astrale"] = {
1228219,
},
["IT Test"] = {
1228221,
},
["NG Test"] = {
1228222,
},
["[DNT] Wrapper Viewed"] = {
1228227,
},
["Ouverture du coffre éthérien"] = {
1228235,
},
["[DNT] Hidden: Winds of Mysterious Fortune - Rep"] = {
1228236,
},
["[DNT] Hidden: Winds of Mysterious Fortune - XP"] = {
1228239,
},
["Ping Guardian - Mel [DNT]"] = {
1228240,
},
["Ping Guardian - Arator [DNT]"] = {
1228241,
},
["Construct Name Override [DNT]"] = {
1228244,
},
["Collector Energy Progress 02"] = {
1228247,
},
["Collector Energy Progress 03"] = {
1228254,
},
["[DNT] Fishing Channel"] = {
1228261,
1303846,
},
["Faim du roi"] = {
1228265,
1228280,
1228293,
1228317,
1231101,
1231142,
1231150,
},
["[DNT] Update Preferences"] = {
1228272,
1228377,
1228378,
1241615,
1241616,
1241617,
1241618,
1241619,
1241620,
1241621,
1241622,
1241623,
1241634,
1241635,
1241636,
1241637,
1241638,
1241639,
},
["Placement de l’éclat"] = {
1228273,
},
["Pierre d’accès"] = {
1228297,
},
["Ensemble : costume de porte-esprit"] = {
1228299,
},
["Exploisson"] = {
1228301,
},
["Dissimulation à vue"] = {
1228305,
},
["Réharmonisation"] = {
1228306,
},
["Appel d’aigle géant"] = {
1228313,
},
["Faille tectonique"] = {
1228314,
1228316,
1228318,
1228319,
},
["Ensemble : costume de psychopompe"] = {
1228320,
},
["Void Cosmetic - Stage 1"] = {
1228322,
},
["Ensemble : costume à rune d’esprit"] = {
1228323,
},
["Event send if Condition Met [DNT]"] = {
1228324,
1229389,
1230280,
1230585,
1245764,
1247418,
1270435,
1270678,
1270699,
},
["Ensemble : costume à rune d’âme"] = {
1228326,
},
["Scénario de la Noctechute"] = {
1228329,
},
["Arsenal : collection touchée par les esprits"] = {
1228332,
},
["Divination liquide"] = {
1228333,
1229230,
},
["Arsenal : collection touchée par les âmes"] = {
1228334,
},
["Fibre énergisante pure"] = {
1228338,
},
["Fibre précise pure"] = {
1228342,
},
["Fibre adroite pure"] = {
1228343,
},
["Fibre chronomatique pure"] = {
1228344,
},
["Folie du Vide"] = {
1228345,
},
["Frappe incommensurable"] = {
1228347,
1228348,
1228354,
},
["11.1 Character Cleanup Action  - Brann Bronzebeard Season 1 -> Season 2 Faction Standing Rollover"] = {
1228350,
},
["Frappes incommensurables"] = {
1228351,
},
["Jauge de traque"] = {
1228352,
1228508,
1228524,
1230208,
1230212,
1230256,
1230257,
1231136,
1231641,
1231676,
},
["Conversation: Accept [DNT]"] = {
1228353,
1270543,
},
["Poing d’élémentium"] = {
1228356,
1228357,
1228358,
},
["[DNT] [AUTOGEN] Add Decor 837 To Storage"] = {
1228359,
},
["[DNT] [AUTOGEN] Add Decor 838 To Storage"] = {
1228360,
},
["[DNT] [AUTOGEN] Add Decor 839 To Storage"] = {
1228361,
},
["[DNT] [AUTOGEN] Add Decor 840 To Storage"] = {
1228362,
},
["Sac de Ve’sto"] = {
1228383,
},
["Sac d’Om’sto"] = {
1228384,
},
["(WIP) Channel: Ogre, Cosmic Void Hands [DNT]"] = {
1228432,
},
["Brise-détermination"] = {
1228438,
1228439,
},
["Marque de puissance"] = {
1228450,
1228454,
},
["Vulnérabilité à la résonance"] = {
1228458,
},
["Jauge de la traque"] = {
1228461,
1231638,
},
["Void Cosmetic - Stage 2"] = {
1228464,
},
["Détonation résonnante"] = {
1228465,
},
["Void Cosmetic - Stage 3"] = {
1228469,
},
["Équiper un glaive"] = {
1228474,
},
["PvP - Racial + PvP Trinket Shared Trigger (Healers)"] = {
1228476,
},
["Ouverture d’un portail du Vide"] = {
1228477,
1251202,
1280018,
},
["[DNT] Maintain Invis Vehicle Summon"] = {
1228481,
},
["[DNT] Invis Vehicle Summon"] = {
1228482,
1229688,
},
["[DNT] Ride Vehicle - Current Target"] = {
1228485,
},
["Téléporteur ouest"] = {
1228488,
},
["[DNT] Wagon Bot Aura (Founder's Point)"] = {
1228491,
},
["[DNT] Terminas Grab Visual"] = {
1228494,
1234910,
},
["Invocation de Chouquette"] = {
1228496,
},
["Localiser la proie"] = {
1228498,
1228499,
1289356,
},
["Tir de tempête titanesque"] = {
1228504,
1228507,
1228511,
1228512,
},
["Prey Hunt Meter - Proc Trigger [DNT]"] = {
1228514,
1230259,
1231643,
},
["[DNT] Material Collection - Small"] = {
1228515,
},
["Ombres asservies"] = {
1228516,
},
["Protection de la faille"] = {
1228518,
},
["[DNT] Material Collection - Medium"] = {
1228519,
},
["[DNT] Material Collection - Large"] = {
1228520,
},
["[DNT] Material Collection - Tiny"] = {
1228521,
},
["[DNT] Machine visual"] = {
1228523,
},
["[DNT] Play Scene - Adarus kicked through Portal"] = {
1228527,
},
["Téléporteur est"] = {
1228530,
},
["Ping d’Adarus – Poussé !"] = {
1228731,
},
["Repeatable Event - Dastardly Duos - Mob - Widget - Survival Bonus (on player)"] = {
1228797,
},
["Lynx marqué par le Vide"] = {
1228865,
},
["Rouleau de lin éclatant"] = {
1228939,
},
["Rouleau de lin éclatant imprégné"] = {
1228940,
},
["Bandage en lin éclatant"] = {
1228941,
},
["Couronne de martyre"] = {
1228942,
},
["Gants de martyre"] = {
1228943,
},
["Baudrier de martyre"] = {
1228944,
},
["Manchettes de martyre"] = {
1228945,
},
["Habits de martyre"] = {
1228946,
},
["Jambières de martyre"] = {
1228947,
},
["Mules de martyre"] = {
1228948,
},
["Mantelet de martyre"] = {
1228949,
},
["Voile d’adhésion en soie"] = {
1228950,
},
["Casque de cour"] = {
1228951,
},
["Gants de cour"] = {
1228952,
},
["Ceinture de cour"] = {
1228953,
},
["Poignets de cour"] = {
1228954,
},
["Robe de cour"] = {
1228955,
},
["Pantalon de cour"] = {
1228956,
},
["Mules de cour"] = {
1228957,
},
["Cape de cour"] = {
1228958,
},
["Épaulières de cour"] = {
1228959,
},
["Doublure en soie du feu solaire"] = {
1228960,
1230364,
1241711,
1286623,
},
["Doublure en tisse-arcane"] = {
1228961,
1229511,
1230205,
1283697,
},
["Cotte d’alchimie d’élégant artisanat"] = {
1228962,
},
["Toque d’élégant artisanat"] = {
1228963,
},
["Chapeau d’enchantement d’élégant artisanat"] = {
1228964,
},
["Chapeau de pêche d’élégant artisanat"] = {
1228965,
},
["Chapeau d’herboristerie d’élégant artisanat"] = {
1228966,
},
["Robe de couture d’élégant artisanat"] = {
1228967,
},
["Tablier d’alchimie en lin éclatant"] = {
1228968,
},
["Toque de haute cuisine en lin éclatant"] = {
1228969,
},
["Chapeau d’enchantement en lin éclatant"] = {
1228970,
},
["Chapeau de pêche en lin éclatant"] = {
1228971,
},
["Chapeau d’herboristerie en lin éclatant"] = {
1228972,
},
["Robe de couture en lin éclatant"] = {
1228973,
},
["Fil ensorcelé de soie du feu solaire"] = {
1228974,
1229437,
1229442,
},
["Fil ensorcelé de tisse-arcane"] = {
1228975,
1229450,
1229452,
1229453,
1229454,
},
["Fil ensorcelé de lin éclatant"] = {
1228976,
1229456,
1229457,
},
["Sac à dos imprégné en lin éclatant"] = {
1228977,
},
["Sacoche à composants en lin éclatant"] = {
1228978,
},
["Sac à dos à composants en tisse-arcane"] = {
1228979,
},
["Sac à dos en soie du feu solaire"] = {
1228980,
},
["Brassards du feu solaire"] = {
1228981,
},
["Cape du feu solaire"] = {
1228982,
},
["Bottines du feu solaire"] = {
1228983,
},
["Cape en tisse-arcane"] = {
1228985,
},
["Bottines en tisse-arcane"] = {
1228986,
},
["Écharpe du feu solaire"] = {
1228987,
1241503,
1241522,
},
["Corde en tisse-arcane"] = {
1228988,
1241529,
},
["Poignets de compétition thalassienne en tissu"] = {
1228989,
},
["Cape de compétition thalassienne en tissu"] = {
1228990,
},
["Gants de compétition thalassienne en tissu"] = {
1228991,
},
["Chaperon de compétition thalassienne en tissu"] = {
1228992,
},
["Jambières de compétition thalassienne en tissu"] = {
1228993,
},
["Écharpe de compétition thalassienne en tissu"] = {
1228994,
},
["Protège-épaules de compétition thalassienne en tissu"] = {
1228995,
},
["Bottines de compétition thalassienne en tissu"] = {
1228996,
},
["Tunique de compétition thalassienne en tissu"] = {
1228997,
},
["Rideaux de Lune-d’Argent"] = {
1229000,
},
["Tapis moelleux de Telogrus"] = {
1229001,
},
["Coussin de salon luxueux de Lune-d’Argent"] = {
1229002,
},
["Lit moelleux de Lune-d’Argent"] = {
1229003,
},
["[DNT] Material Creation - Medium"] = {
1229014,
1229015,
1229024,
1229026,
1251528,
1258045,
1258054,
1258242,
1258243,
},
["Briser la protection"] = {
1229017,
1229018,
1229019,
1229020,
1229021,
},
["[DNT] Material Creation - Large"] = {
1229028,
1229029,
1229030,
1229031,
1258046,
1258055,
1258244,
1258245,
},
["Sprotch !"] = {
1229032,
},
["Holy Fire Funeral Rites [DNT]"] = {
1229034,
},
["Visible Credit [DNT]"] = {
1229035,
},
["[DNT] Kill Credit: Garrison Mission"] = {
1229042,
},
["[DNT] Distance Tracker (Periodic)/Detector Quest"] = {
1229046,
},
["[DNT] [AUTOGEN] Add Decor 848 To Storage"] = {
1229048,
},
["Protection activée"] = {
1229055,
1229244,
1231892,
},
["[DNT] [AUTOGEN] Add Decor 854 To Storage"] = {
1229056,
},
["[DNT] [AUTOGEN] Add Decor 855 To Storage"] = {
1229057,
},
["[DNT] [AUTOGEN] Add Decor 856 To Storage"] = {
1229058,
},
["[DNT] [AUTOGEN] Add Decor 857 To Storage"] = {
1229059,
},
["[DNT] [AUTOGEN] Add Decor 858 To Storage"] = {
1229060,
},
["[DNT] [AUTOGEN] Add Decor 859 To Storage"] = {
1229061,
},
["[DNT] [AUTOGEN] Add Decor 860 To Storage"] = {
1229062,
},
["[DNT] [AUTOGEN] Add Decor 861 To Storage"] = {
1229063,
},
["[DNT] [AUTOGEN] Add Decor 862 To Storage"] = {
1229064,
},
["[DNT] [AUTOGEN] Add Decor 863 To Storage"] = {
1229065,
},
["[DNT] [AUTOGEN] Add Decor 864 To Storage"] = {
1229066,
},
["Récupérer un tapis rond réprouvé"] = {
1229067,
},
["[DNT] Tracker Ping"] = {
1229072,
},
["[DNT] Ping From Player - 30yd"] = {
1229082,
},
["[DNT] In My Neighborhood (Maintain Aura)"] = {
1229083,
},
["[DNT] [AUTOGEN] Add Decor 866 To Storage"] = {
1229117,
},
["[DNT] Scrying Vehicle Flight Aura"] = {
1229168,
},
["Remise de la dague rituelle"] = {
1229174,
},
["[DNT] Scoreboard - End - UIToast"] = {
1229176,
1253233,
1273114,
1273115,
1273116,
1280008,
1280009,
1280010,
1283455,
1283462,
1283464,
1283466,
},
["Téléporteur terminé"] = {
1229178,
},
["[DNT] Void Teleport Out"] = {
1229179,
1250252,
},
["Transformation de téléporteur"] = {
1229183,
},
["Convertisseur d’énergie éthérien"] = {
1229185,
1229186,
1229187,
1229188,
1230900,
1230912,
1230935,
1233899,
1233940,
1233949,
},
["Lunettes teintées au mana"] = {
1229189,
1229190,
1229191,
1229192,
1232121,
1232205,
1232228,
1233377,
1233455,
1233456,
1233457,
1233458,
1233654,
1233655,
1233656,
},
["Appareil énigmatique"] = {
1229193,
1229194,
1229195,
1229196,
1231109,
1233898,
1233938,
1233948,
},
["Bout-de-rang"] = {
1229197,
1229198,
1229199,
1229200,
1233109,
1233111,
1233141,
1233146,
1233148,
1233155,
1233224,
1233270,
1233271,
1233273,
1233659,
1233660,
1233661,
},
["Matrice de superposition néantine"] = {
1229201,
1229202,
1229203,
1229204,
1231216,
1231218,
1231219,
1231263,
1234847,
1234848,
1234849,
},
["Sables de K’aresh"] = {
1229205,
1229206,
1229207,
1229208,
1230698,
1230706,
1230708,
1230709,
1230710,
1233693,
1233694,
1233695,
1242469,
},
["Cristal de décélération temporelle"] = {
1229209,
1229210,
1229211,
1229212,
1230309,
1230586,
1230588,
1233897,
1233937,
1233947,
},
["Égide endommagée"] = {
1229213,
1229214,
1229215,
1229216,
1230148,
1230151,
1230166,
1233896,
1233936,
1233946,
},
["Cristal d’amplification audio"] = {
1229217,
1229218,
1229219,
1229220,
1229461,
1233895,
1233935,
1233945,
},
["Conduit à vent arrière"] = {
1229221,
1229222,
1229223,
1229224,
1229261,
1233894,
1233933,
1233942,
1315490,
1315491,
1315493,
1315495,
},
["[DNT] Scrying Vehicle Departure Teleport"] = {
1229227,
1258273,
},
["Nuage d’encre"] = {
1229229,
},
["Ping de Léona – Q02 – Conversation d’acceptation de la quête 2. Ping"] = {
1229231,
},
["Ping de Léona – Q02 – Conversation d’acceptation de la quête 1. Retard de la couverture"] = {
1229232,
},
["Override [DNT]"] = {
1229234,
1231814,
1231818,
1231821,
1231824,
1232113,
1256891,
1257059,
1257061,
1270966,
1271686,
},
["Affaiblissement du brise-protection"] = {
1229235,
1232114,
},
["[DNT] Ping - Close to Large Traveler"] = {
1229237,
},
["[DNT] Scoreboard - Points - Basic Nodes"] = {
1229238,
},
["[DNT] Ping - Closer to Large Traveler"] = {
1229239,
},
["[DNT] Scoreboard - Points - Large Materials"] = {
1229240,
},
["[DNT] Ping - Closest to Large Traveler"] = {
1229242,
},
["Rassasiement préalable"] = {
1229243,
},
["Ping Leona - Q02 - Boss Area Conversation - Ping (SMART)"] = {
1229245,
},
["Rune Visual [DNT]"] = {
1229256,
},
["[DNT] RESET - Points, Player Scores"] = {
1229258,
},
["[DNT] Avoid The Road"] = {
1229260,
},
["Trombe éthérique"] = {
1229262,
},
["[DNT] RESET - Points, Public Contribution Trackers"] = {
1229263,
1243538,
},
["Gangroptère gardesang"] = {
1229264,
},
["Bénédiction d’abondance"] = {
1229266,
1229501,
1229681,
1289575,
},
["[DNT] Apply large traveler triggers"] = {
1229267,
},
["Zéphyr éthérique"] = {
1229270,
},
["Gangroptère de chasse-sang"] = {
1229276,
},
["Gangroptère ressuscité"] = {
1229278,
},
["Gangroptère de peste-cendre"] = {
1229283,
},
["[DNT] Arathi Armor"] = {
1229285,
},
["Gangroptère oublié"] = {
1229286,
},
["Thief Appears [DNT]"] = {
1229287,
},
["Gangroptère abject"] = {
1229288,
},
["Stopped [DNT]"] = {
1229290,
},
["[DNT] Brain Channel - Wave Anim - 3 sec"] = {
1229292,
},
["Stopping [DNT]"] = {
1229294,
},
["Messagère lynx"] = {
1229295,
},
["Récompenses de la Radiance de la Flamme"] = {
1229302,
1229303,
1229304,
},
["[DNT]Ethereal Spawn anim"] = {
1229309,
},
["Rumbling Ground Visual"] = {
1229314,
},
["[DNT] Doomhammer Kills Lothar RTC"] = {
1229315,
},
["[DNT] Void Missile"] = {
1229362,
},
["En quête de proie"] = {
1229363,
},
["Odeur de proie"] = {
1229364,
1300152,
1300157,
1300163,
},
["[DNT] Target Check Ping"] = {
1229365,
},
["[DNT] Accept Wrapper"] = {
1229367,
},
["[DNT] Abandon Wrapper"] = {
1229368,
},
["Summon Track [DNT]"] = {
1229373,
},
["Assistant à bouton unique"] = {
1229376,
},
["Cercle de Lumière"] = {
1229377,
1256029,
},
["Krik"] = {
1229381,
},
["Krok"] = {
1229382,
},
["Canalisation : Étourdissement-dîner"] = {
1229386,
},
["Prey Teleport - Zul Aman - Bear Loa Shrine [DNT]"] = {
1229388,
},
["Brann"] = {
1229390,
},
["Stabilisation d’entrée"] = {
1229394,
1242143,
},
["[DNT] Remix Credit - Garrison"] = {
1229408,
},
["Tracking Aura - Serving [DNT]"] = {
1229414,
1240298,
},
["Porter des rochers"] = {
1229416,
},
["Le centre d’attention"] = {
1229421,
},
["Le centre d’attention (niveau 2)"] = {
1229422,
},
["Le centre d’attention (niveau 3)"] = {
1229424,
},
["[DNT] 12.0 Blacksmithing Recipe Spell Template"] = {
1229427,
},
["Je n’existe que pour marcher"] = {
1229445,
},
["Je n’existe que pour marcher (niveau 2)"] = {
1229447,
},
["Je n’existe que pour marcher (niveau 3)"] = {
1229448,
},
["Je n’existe que pour marcher (niveau 4)"] = {
1229449,
},
["Imbattable"] = {
1229455,
},
["Imbattable (2 fois)"] = {
1229458,
},
["Imbattable (3 fois)"] = {
1229459,
},
["Rayon d’éclat de grotte"] = {
1229460,
},
["Travelling Merchant [DNT]"] = {
1229464,
},
["Faites mieux que ça !"] = {
1229467,
},
["Stopped - Blocker Aura [DNT]"] = {
1229470,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - Latest - Yards"] = {
1229477,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - Highest Yards"] = {
1229478,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - Latest - Spotlight Time"] = {
1229479,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - Highest Spotlight Time"] = {
1229480,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - Highest - Score per ilvl"] = {
1229481,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - Latest Survival Run"] = {
1229482,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - Highest Survival Run"] = {
1229483,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - Latest Score per ilvl"] = {
1229484,
},
["Ping Leona - Q07 - Adarus Kicked - Ritual Complete 1. Delay Cover"] = {
1229486,
},
["Ping Leona - Q07 - Adarus Kicked - Ritual Complete 2. Ping"] = {
1229489,
},
["Repeatable Event - Dastardly Duos - Podium - Choose Metric - Highest - Score per ilvl"] = {
1229490,
},
["[DNT] Remix Credit - Troops"] = {
1229491,
},
["Évènement répétable – Duos infâmes – Podium – Choix de mesure – Meilleure durée de survie"] = {
1229492,
},
["Repeatable Event - Dastardly Duos - Podium - Choose Metric - Highest Time in Spotlight"] = {
1229493,
},
["Évènement répétable – Duos infâmes – Podium – Choix de mesure – Plus longue distance"] = {
1229494,
},
["[DNT] Remix Credit - Turn In Wrapper"] = {
1229495,
},
["Repeatable Event - Dastardly Duos - Podium - Choose Metric - Latest - Time in Spotlight"] = {
1229496,
},
["Évènement répétable – Duos infâmes – Podium – Choix de mesure – Plus récente distance"] = {
1229497,
},
["[DNT] Remix Credit - Tech Tree"] = {
1229498,
},
["Repeatable Event - Dastardly Duos - Podium - Choose Metric - Latest - Survival Length"] = {
1229499,
},
["Repeatable Event - Dastardly Duos - Podium - Choose Metric - Latest - Score per ilvl"] = {
1229500,
},
["Apparition accélérée"] = {
1229502,
1230088,
1230094,
},
["Œuf d’araignée explosif"] = {
1229507,
},
["Amélioration d’abondance – Contrôle"] = {
1229514,
},
["Marteau de forge béni par le soleil"] = {
1229598,
},
["Couteau de travail du cuir béni par le soleil"] = {
1229599,
},
["Couteau à dépecer béni par le soleil"] = {
1229600,
},
["Pioche bénie par le soleil"] = {
1229601,
},
["Faucille bénie par le soleil"] = {
1229602,
},
["Boîte à outils de forge bénie par le soleil"] = {
1229603,
},
["Outils de travail du cuir bénis par le soleil"] = {
1229604,
},
["Jeu d’aiguilles béni par le soleil"] = {
1229605,
},
["Marteau de forge thalassien"] = {
1229606,
},
["Couteau de travail du cuir thalassien"] = {
1229607,
},
["Couteau à dépecer thalassien"] = {
1229608,
},
["Pioche thalassienne"] = {
1229609,
},
["Faucille thalassienne"] = {
1229610,
},
["Boîte à outils de forge thalassienne"] = {
1229611,
},
["Outils de travail du cuir thalassiens"] = {
1229612,
},
["Jeu d’aiguilles thalassien"] = {
1229613,
},
["Hache lourde primal-forgée"] = {
1229614,
},
["Hansart forgé par l’aube"] = {
1229615,
},
["Masse de guerre forgée par l’aube"] = {
1229616,
},
["Coup de poing primal-forgé"] = {
1229617,
},
["Lame longue forgée par l’aube"] = {
1229618,
},
["Tranchant forgé par l’aube"] = {
1229619,
},
["Couteau rituel forgé par l’aube"] = {
1229620,
},
["Gantelets à la trempe de sang"] = {
1229621,
},
["Espauliers à la trempe de sang"] = {
1229622,
},
["Brassards à la trempe de sang"] = {
1229623,
},
["Jambières à la trempe de sang"] = {
1229624,
},
["Bassinet à la trempe de sang"] = {
1229625,
},
["Rempart à la trempe de sang"] = {
1229626,
},
["Grande ceinture à la trempe de sang"] = {
1229627,
},
["Pansière à la trempe de sang"] = {
1229628,
},
["Grèves à la trempe de sang"] = {
1229629,
},
["Épée de compétition thalassienne"] = {
1229630,
},
["Estramaçon de compétition thalassienne"] = {
1229631,
},
["Brochette de compétition thalassienne"] = {
1229632,
},
["Hansart de compétition thalassienne"] = {
1229633,
},
["Rempart de compétition thalassienne"] = {
1229634,
},
["Maxime de compétition thalassienne"] = {
1229635,
},
["Couteau de compétition thalassienne"] = {
1229636,
},
["Pioche de compétition thalassienne"] = {
1229637,
},
["Garde-bras de compétition thalassienne en plaques"] = {
1229638,
},
["Sangle de compétition thalassienne en plaques"] = {
1229639,
},
["Espauliers de compétition thalassienne en plaques"] = {
1229640,
},
["Heaume de compétition thalassienne en plaques"] = {
1229641,
},
["Gantelets de compétition thalassienne en plaques"] = {
1229642,
},
["Solerets de compétition thalassienne en plaques"] = {
1229643,
},
["Grèves de compétition thalassienne en plaques"] = {
1229644,
},
["Cuirasse de compétition thalassienne en plaques"] = {
1229645,
},
["Couperet de pérégrin"] = {
1229646,
},
["Adieux de magistère"] = {
1229647,
},
["Lame de guerre de chevalier de sang"] = {
1229648,
},
["Griffe forgeflore"] = {
1229649,
},
["Couteau rituel de magistère"] = {
1229650,
},
["Épée de mana de magistère"] = {
1229651,
},
["Miséricorde de chevalier de sang"] = {
1229652,
},
["Impulsion de chevalier de sang"] = {
1229653,
},
["Fendoir de magistère"] = {
1229654,
},
["Bardiche forgeflore"] = {
1229655,
},
["Ultimatum de brise-sort"] = {
1229656,
},
["Glaive de guerre de brise-sort"] = {
1229657,
},
["Lame de brise-sort"] = {
1229658,
},
["Miséricorde de pérégrin"] = {
1229659,
},
["Résolution de brise-sort"] = {
1229660,
},
["Mantelet de brise-sort"] = {
1229661,
},
["Brassards de brise-sort"] = {
1229662,
},
["Garde-jambes de brise-sort"] = {
1229663,
},
["Couvre-chef de brise-sort"] = {
1229664,
},
["Réprimande de brise-sort"] = {
1229665,
},
["Ceinturon de brise-sort"] = {
1229666,
},
["Abri de brise-sort"] = {
1229667,
},
["Marche de brise-sort"] = {
1229668,
},
["Random Cone Missiles [DNT]"] = {
1229669,
},
["[DNT] Key Consumed Cosmetic"] = {
1229675,
},
["[DNT] Material Orb - Invis Aura"] = {
1229676,
1251544,
},
["Roue en flamme-du-Vide"] = {
1229679,
},
["Selle de cyclomort en cuir de sanglier"] = {
1229680,
},
["Fourche de fauchecrâne"] = {
1229682,
},
["[DNT] Debug Out Of Intermission"] = {
1229687,
},
["Cristal de Vide vibrant"] = {
1229690,
},
["Moteur quatre cylindres en ligne forgé par le Vide"] = {
1229691,
},
["Système d’échappement du cyclomort"] = {
1229702,
},
["[DNT] Arena Phase Transition - IN - Active"] = {
1229703,
},
["Évènement répétable – Duos infâmes – Podium – Choix de mesure – Plus récent NivO"] = {
1229706,
},
["[DNT] Phase Transition - Pt 03d - AICast Conversation"] = {
1229711,
},
["[DNT] Bonus Obj C - Runaway Squash"] = {
1229721,
1242525,
1242559,
1243511,
},
["[DNT] Boss Taunt"] = {
1229722,
},
["[DNT] Exit - Kick Out Sequence"] = {
1229723,
1229724,
1229725,
1229726,
1242706,
1242707,
1242708,
1242872,
1242873,
1243531,
1243532,
1243533,
1251346,
1251347,
1251348,
1279079,
1285955,
1286199,
1289572,
1292060,
1312193,
1312194,
1312196,
1312197,
},
["[DNT] Bubble Attack Missile"] = {
1229727,
},
["[DNT] Bone Bunny Visual"] = {
1229731,
},
["[DNT] AoE Taunt"] = {
1229732,
},
["Infestation luméclat"] = {
1229735,
1229943,
1253826,
1254038,
},
["Block [DNT]"] = {
1229740,
},
["Clairvoyance de tisse-arcane"] = {
1229746,
},
["Ping (DNT)"] = {
1229747,
1234019,
1246333,
1246505,
1249191,
},
["[DNT] Energy Color"] = {
1229749,
},
["Examine"] = {
1229750,
1229753,
1235083,
1235089,
1235092,
1235094,
},
["Maintien de portail opportun"] = {
1229751,
},
["[DNT] 12.0 Inscription Recipe Spell Template"] = {
1229752,
},
["Chanterouage"] = {
1229755,
},
["Pignon d’âme"] = {
1229853,
},
["Lumiflux"] = {
1229855,
},
["Roue dentée perfectionnée"] = {
1229856,
},
["Roue dentée graissée"] = {
1229857,
},
["Roue dentée constante"] = {
1229858,
},
["Roue dentée à flux"] = {
1229859,
},
["Perce-voile en étercœur"] = {
1229862,
},
["Solaires en étercœur"] = {
1229863,
},
["Reconnaissance en étercœur"] = {
1229864,
},
["Protège-vision en étercœur"] = {
1229865,
},
["Ferme-poignets en étercœur"] = {
1229866,
},
["Lien en étercœur"] = {
1229867,
},
["Garde-poignets annelés en étercœur"] = {
1229868,
},
["Leste-engrenage en étercœur"] = {
1229869,
},
["Couvre-regard en étherlume"] = {
1229870,
},
["Binocles en étherlume"] = {
1229871,
},
["Voile de vision en étherlume"] = {
1229872,
},
["Pare-soleil en étherlume"] = {
1229873,
},
["Crispins soyeux en étherlume"] = {
1229874,
},
["Poignets en étherlume"] = {
1229875,
},
["Bracelets en étherlume"] = {
1229876,
},
["Garde-poignets en étherlume"] = {
1229877,
},
["Pas-légers en étherlume"] = {
1229878,
},
["Sandalettes en étherlume"] = {
1229879,
},
["Ribouis en étherlume"] = {
1229880,
},
["Croquenots en étherlume"] = {
1229881,
},
["Lunettes quel’dorei en tissu"] = {
1229882,
},
["Binocles quel’dorei en cuir"] = {
1229883,
},
["Voile quel’dorei en mailles"] = {
1229884,
},
["Visière quel’dorei"] = {
1229885,
},
["Crispins quel’dorei en soie"] = {
1229886,
},
["Poignets quel’dorei"] = {
1229887,
},
["Bracelets quel’dorei"] = {
1229888,
},
["Garde-poignets quel’dorei"] = {
1229889,
},
["Pas-légers quel’dorei"] = {
1229890,
},
["Sandalettes quel’dorei"] = {
1229891,
},
["Ribouis quel’dorei"] = {
1229892,
},
["Croquenots quel’dorei"] = {
1229893,
},
["Lampe frontale sin’dorei"] = {
1229894,
},
["Canne de pérégrin dilettante"] = {
1229895,
},
["Outil multifonction de ferrailleuse"] = {
1229896,
},
["Casque de chantier doré sin’dorei"] = {
1229897,
},
["Pince de pérégrin"] = {
1229898,
},
["Sacoche de pierres de pérégrin"] = {
1229899,
},
["Ciseaux de couture de pérégrin"] = {
1229900,
},
["Visière en ferraille de ferrailleuse"] = {
1229901,
},
["Canne à pêche sin’dorei"] = {
1229902,
},
["Outil multifonction de turbo-ferrailleuse"] = {
1229903,
},
["Casque de chantier de pérégrin"] = {
1229904,
},
["Pince sin’dorei"] = {
1229905,
},
["Bon gros sac de ferrailleuse"] = {
1229906,
},
["Ciseaux à tissu sin’dorei"] = {
1229907,
},
["Lunettes de compétition thalassienne en tissu"] = {
1229908,
},
["Binocles de compétition thalassienne en cuir"] = {
1229909,
},
["Visière de compétition thalassienne en mailles"] = {
1229910,
},
["Garde-tête de compétition thalassienne en plaques"] = {
1229911,
},
["Crispins de compétition thalassienne en tissu"] = {
1229912,
},
["Poignets de compétition thalassienne en cuir"] = {
1229913,
},
["Liens de compétition thalassienne en mailles"] = {
1229914,
},
["Manchettes de compétition thalassienne en plaques"] = {
1229915,
},
["Porte-clés porte-bonheur"] = {
1229916,
1246298,
1246299,
},
["M3D1 de poche"] = {
1229917,
},
["Amorces de cheville cinétiques"] = {
1229919,
1246302,
1246303,
1246304,
1246305,
1246306,
1246307,
1246308,
},
["0U4F, chiot désinvolte"] = {
1229921,
1259648,
},
["B1P, brûleur d’âmes"] = {
1229922,
1246309,
1279407,
},
["Lien spirituel d’urgence"] = {
1229923,
1247510,
1259644,
1259645,
1259646,
},
["M3D1"] = {
1229924,
1286390,
},
["C-H1EN D3 G4RDE"] = {
1229926,
1259647,
},
["Étrange bouton rouge"] = {
1229927,
},
["Générateur de tunnel spatiotemporel : Quel’Thalas"] = {
1229928,
},
["[DNT] 12.0 Engineering Recipe Spell Template"] = {
1229931,
},
["Preste-pas en étercœur"] = {
1229935,
},
["Brode-grolles en étercœur"] = {
1229936,
},
["Turbomailles en étercœur"] = {
1229937,
},
["Graisse-plaques en étercœur"] = {
1229938,
},
["Encre de Sienne"] = {
1230016,
},
["Encre de Munsell"] = {
1230017,
},
["Azeracine codifiée"] = {
1230018,
},
["Formule d’âme"] = {
1230019,
},
["Rouleau à pâtisserie de dilettante"] = {
1230020,
},
["Spatule d’alchimiste dilettante"] = {
1230021,
},
["Plume de scribe dilettante"] = {
1230022,
},
["Rouleau à pâtisserie sin’dorei"] = {
1230023,
},
["Spatule d’alchimiste sin’dorei"] = {
1230024,
},
["Plume sin’dorei"] = {
1230025,
},
["Traité thalassien de forge"] = {
1230026,
},
["Traité thalassien de minage"] = {
1230027,
},
["Traité thalassien d’herboristerie"] = {
1230028,
},
["Traité thalassien de joaillerie"] = {
1230029,
},
["Traité thalassien d’enchantement"] = {
1230030,
},
["Traité thalassien de travail du cuir"] = {
1230031,
},
["Traité thalassien de calligraphie"] = {
1230032,
},
["Traité thalassien de couture"] = {
1230033,
},
["Traité thalassien d’alchimie"] = {
1230034,
},
["Traité thalassien de dépeçage"] = {
1230035,
},
["Traité thalassien d’ingénierie"] = {
1230036,
},
["Missive thalassienne de la prestelame"] = {
1230037,
},
["Missive thalassienne des Incomparables"] = {
1230038,
},
["Missive thalassienne de l’harmonie"] = {
1230039,
},
["Missive thalassienne des Éclats-de-feu"] = {
1230040,
},
["Missive thalassienne de la poussée de fièvre"] = {
1230041,
},
["Missive thalassienne de l’aurore"] = {
1230042,
},
["Missive thalassienne d’adresse"] = {
1230043,
},
["Missive thalassienne de perception"] = {
1230044,
},
["Missive thalassienne de finesse"] = {
1230045,
},
["Missive thalassienne de vitesse d’artisanat"] = {
1230046,
},
["Missive thalassienne de fabrication multiple"] = {
1230047,
},
["Missive thalassienne d’ingéniosité"] = {
1230048,
},
["Missive thalassienne d’inventivité"] = {
1230049,
},
["Rune de Vantus : radiance"] = {
1230050,
1276340,
1276471,
1276718,
1277389,
},
["Contrat : la cour de Lune-d’Argent"] = {
1230051,
1241690,
1241691,
},
["Contrat : tribu des Amani"] = {
1230052,
1241981,
1241984,
},
["Contrat : les Hara’ti"] = {
1230053,
1241982,
1241985,
},
["Contrat : la Singularité"] = {
1230054,
1241983,
1241986,
},
["Férule de soigne-faune"] = {
1230055,
},
["Béquille de soigne-flore"] = {
1230056,
},
["Lampe de garde-racines"] = {
1230057,
},
["Confiance de soigne-faune"] = {
1230058,
},
["Bâton à pointes d’Aln’hara"] = {
1230059,
},
["Canne d’Aln’hara"] = {
1230060,
},
["Lanterne d’Aln’hara"] = {
1230061,
},
["Tire-ramille d’Aln’hara"] = {
1230062,
},
["Lampe de compétition thalassienne"] = {
1230064,
},
["Bâton de compétition thalassienne"] = {
1230065,
},
["Pilier de compétition thalassienne"] = {
1230066,
},
["Emblème de compétition thalassienne"] = {
1230067,
},
["Insigne d’empressement de compétition thalassienne"] = {
1230068,
},
["Médaillon de compétition thalassienne"] = {
1230069,
},
["Domination de Sombrelune : Sang"] = {
1230070,
},
["Domination de Sombrelune : Putréfaction"] = {
1230071,
},
["Domination de Sombrelune : Chasse"] = {
1230072,
},
["Domination de Sombrelune : Vide"] = {
1230073,
},
["Cachet de Sombrelune : Sang"] = {
1230074,
},
["Cachet de Sombrelune : Putréfaction"] = {
1230075,
},
["Cachet de Sombrelune : Chasse"] = {
1230076,
},
["Cachet de Sombrelune : Vide"] = {
1230077,
},
["Transcription : Vide"] = {
1230078,
},
["Inscription : Vide"] = {
1230079,
},
["Transcription : Putréfaction"] = {
1230080,
},
["Inscription : Putréfaction"] = {
1230081,
},
["Transcription : Chasse"] = {
1230082,
},
["Inscription : Chasse"] = {
1230083,
},
["Transcription : Sang"] = {
1230084,
},
["Inscription : Sang"] = {
1230085,
},
["Lance un sort des notes restaurées"] = {
1230096,
1240764,
},
["11.1.7 Lorewalking - Elves - Mind Flay"] = {
1230101,
},
["[DNT] Hold Loop High Priority"] = {
1230103,
},
["Renifleur voleur"] = {
1230104,
},
["Réévaluation"] = {
1230111,
},
["Fin d’évènement"] = {
1230112,
},
["Void Portal Visual [DNT]"] = {
1230114,
1240461,
1240462,
1240650,
1240681,
},
["[DNT] Material Creation - Tiny"] = {
1230118,
1230119,
1230120,
1230121,
1258043,
1258050,
1258236,
1258237,
},
["Mesure de victoire : ferraillissime"] = {
1230131,
},
["Mesure de victoire : plus longue séquence de survie"] = {
1230133,
},
["Mesure de victoire : plus long temps sous les projecteurs"] = {
1230134,
},
["Mesure de victoire : plus longue distance en mètres parcourue"] = {
1230135,
},
["Mesure de victoire : ferraille"] = {
1230136,
},
["Mesure de victoire : longueur de la séquence de survie actuelle"] = {
1230138,
},
["Mesure de victoire : temps sous les projecteurs"] = {
1230139,
},
["Mesure de victoire : distance en mètres parcourue au dernier match"] = {
1230140,
},
["Test Aura [DNT]"] = {
1230141,
},
["Invocation de Destien"] = {
1230149,
},
["[DNT] Scoreboard - End - Calculation"] = {
1230152,
1253231,
},
["Void Beam - Between Wards 1 and 2 [DNT]"] = {
1230159,
},
["Fragilité mortelle"] = {
1230168,
},
["Aura de gardien de Destien"] = {
1230175,
},
["Aura de gardien de Filys"] = {
1230176,
},
["Aura de gardien de Chouquette"] = {
1230177,
},
["Aura de gardien de Kitzy"] = {
1230178,
},
["Invocation de Filys"] = {
1230182,
},
["Invocation de Kitzy"] = {
1230184,
},
["[DNT] Periodic Summon Siphoid"] = {
1230192,
},
["[DNT] Summon Siphoid"] = {
1230193,
},
["[DNT] Update Phase"] = {
1230195,
},
["[DNT] Void Precast"] = {
1230204,
1234281,
1259632,
},
["[DNT] Dead Berserker Cosmetic"] = {
1230207,
},
["Create Trait Config"] = {
1230209,
1230210,
},
["[DNT] Void Frayed Hand"] = {
1230211,
},
["Consommer le cachet de Sévérum"] = {
1230214,
},
["Invocation d’un personnage chasseur gobelin"] = {
1230220,
},
["Lames hurlantes"] = {
1230223,
1231082,
1231083,
},
["Échantillon expérimental"] = {
1230227,
},
["[DNT] Alleria Kill Arena Combatant"] = {
1230232,
},
["Recherche d’informations"] = {
1230233,
},
["Transition phase P2 -> P1B"] = {
1230234,
},
["[DNT] Kill Arena Combatant - Periodic"] = {
1230235,
},
["[Do not use]Soulflare Sacrifice"] = {
1230236,
},
["Sacrifice brûlâme"] = {
1230237,
1230240,
},
["Transposeur de manaforge"] = {
1230238,
1230253,
1230274,
1230789,
1230790,
1230791,
1230792,
1232613,
1232614,
1235017,
1235018,
1243137,
1243138,
1244638,
1244640,
1248963,
1248965,
},
["Réalignement des protections"] = {
1230244,
},
["[DNT] Kill Arena Combatant - Damage"] = {
1230246,
},
["[DNT] Missile Impact Pt 01"] = {
1230248,
},
["[DNT] Alleria Kill Arena Combatant - Area"] = {
1230250,
},
["<DNT> Cancel Ward Aura"] = {
1230251,
},
["Invocation d’un personnage évocateur dracthyr"] = {
1230260,
},
["Explosion de Néant"] = {
1230261,
1230263,
1230267,
},
["[DNT] Torentia Phase Aura"] = {
1230262,
},
["[Do not use]Mega Arcane Transformation"] = {
1230265,
1230369,
},
["Offensive gelée"] = {
1230272,
1230273,
},
["Fers d’âme d’observation"] = {
1230281,
1230285,
1231065,
},
["[DNT] Summon Beast"] = {
1230282,
1270252,
},
["Extraction de phéromones"] = {
1230286,
},
["[DNT] Start Run"] = {
1230299,
},
["[DNT] Detective Mode"] = {
1230318,
},
["Void Beam - Between Wards 2 and 3 [DNT]"] = {
1230332,
},
["[DNT] Scry Ping Vehicle Visual"] = {
1230350,
},
["[DNT] Dummy Passenger Visual"] = {
1230354,
},
["[DNT] Vehicle Takeoff Leap"] = {
1230355,
},
["Population en fuite"] = {
1230356,
1230363,
},
["[DNT] Face Random Direction"] = {
1230359,
},
["Sagacité rayonnante"] = {
1230366,
},
["[DNT] Pseudopod Cosmetic"] = {
1230368,
},
["Olivine rapide"] = {
1230437,
},
["Olivine mortelle"] = {
1230439,
},
["Olivine magistrale"] = {
1230440,
},
["Olivine polyvalente"] = {
1230441,
},
["Olivine rapide sans défaut"] = {
1230442,
},
["Olivine mortelle sans défaut"] = {
1230443,
},
["Olivine magistrale sans défaut"] = {
1230444,
},
["Olivine polyvalente sans défaut"] = {
1230445,
},
["Lapis rapide"] = {
1230446,
},
["Lapis mortel"] = {
1230447,
},
["Lapis magistral"] = {
1230448,
},
["Lapis polyvalent"] = {
1230449,
},
["Lapis rapide sans défaut"] = {
1230450,
},
["Lapis mortel sans défaut"] = {
1230451,
},
["Lapis magistral sans défaut"] = {
1230452,
},
["Lapis polyvalent sans défaut"] = {
1230453,
},
["Améthyste rapide"] = {
1230454,
},
["Améthyste mortelle"] = {
1230455,
},
["Améthyste magistrale"] = {
1230456,
},
["Améthyste polyvalente"] = {
1230457,
},
["Améthyste rapide sans défaut"] = {
1230458,
},
["Améthyste mortelle sans défaut"] = {
1230459,
},
["Améthyste magistrale sans défaut"] = {
1230460,
},
["Améthyste polyvalente sans défaut"] = {
1230461,
},
["Grenat rapide"] = {
1230462,
},
["Grenat mortel"] = {
1230463,
},
["Grenat magistral"] = {
1230464,
},
["Grenat polyvalent"] = {
1230465,
},
["Grenat rapide sans défaut"] = {
1230466,
},
["Grenat mortel sans défaut"] = {
1230467,
},
["Grenat magistral sans défaut"] = {
1230468,
},
["Grenat polyvalent sans défaut"] = {
1230469,
},
["Diamant des Chants éternels de puissance"] = {
1230470,
1258209,
},
["Diamant des Chants éternels tellurique"] = {
1230471,
1258210,
},
["Diamant des Chants éternels stoïque"] = {
1230472,
},
["Diamant des Chants éternels indéchiffrable"] = {
1230473,
},
["Prisme kaléidoscopique"] = {
1230474,
},
["Lentille sin’dorei"] = {
1230475,
},
["Fiole de verre solaire"] = {
1230476,
},
["Iris de focalisation prismatique"] = {
1230477,
1251906,
1252383,
1252389,
1252411,
},
["Cartouchière de gemmes de stabilisation"] = {
1230478,
1251905,
},
["Bague d’adoration de Loa"] = {
1230479,
1251904,
},
["Prisme d’olivines d’Harandar"] = {
1230481,
},
["Prisme de lapis amani"] = {
1230482,
},
["Prisme d’améthystes ténébreuses"] = {
1230483,
},
["Prisme de grenats hématiques"] = {
1230484,
},
["Bague sin’dorei ouvragée"] = {
1230485,
},
["Amulette sin’dorei ouvragée"] = {
1230486,
},
["Chevalière de bénédictions d’Azeroth"] = {
1230487,
1251902,
},
["Torque de phénix thalassien"] = {
1230488,
1251815,
},
["Bague en cuivre resplendissante"] = {
1230489,
},
["Charme de noctambule"] = {
1230490,
},
["Éclat de focalisation de Lune-d’Argent"] = {
1230491,
},
["Lunettes de joaillerie de Lune-d’Argent"] = {
1230492,
},
["Focalisation fantastique de fonte"] = {
1230493,
},
["Verres bifocaux de biographe intrépide"] = {
1230494,
},
["Cristal d’enchantement sin’dorei"] = {
1230495,
},
["Lunettes de joaillerie sin’dorei"] = {
1230496,
},
["Loupe pour droitier améliorée"] = {
1230497,
},
["Lunettes de scribe sin’dorei"] = {
1230498,
},
["Calice de monologue"] = {
1230499,
1235258,
1235264,
1235266,
},
["Héliotrope déterminé"] = {
1230500,
},
["Héliotrope cognitif"] = {
1230501,
},
["Héliotrope endurant"] = {
1230502,
},
["Chevalière de compétition thalassienne"] = {
1230503,
},
["Amulette de compétition thalassienne"] = {
1230504,
},
["[DNT] Pseudopod Eject"] = {
1230508,
},
["Sacrifice de mana"] = {
1230513,
1230529,
},
["Évènement répétable 11.1.5 – Duos infâmes – Pistage – Boss vaincu – Glubtok"] = {
1230514,
},
["Évènement répétable 11.1.5 – Duos infâmes – Pistage – Boss vaincu – Walden"] = {
1230516,
},
["Évènement répétable 11.1.5 – Duos infâmes – Pistage – Boss vaincu – Argelaine"] = {
1230518,
},
["Évènement répétable 11.1.5 – Duos infâmes – Pistage – Boss vaincu – Gargolmar"] = {
1230519,
},
["Évènement répétable 11.1.5 – Duos infâmes – Pistage – Boss vaincu – Thespia"] = {
1230520,
},
["Évènement répétable 11.1.5 – Duos infâmes – Pistage – Boss vaincu – Montevapeur"] = {
1230521,
},
["11.1.5 Repeatable Event - Dastardly Duos - Tracking - Boss Defeated - Foe Reaper"] = {
1230522,
},
["Évènement répétable 11.1.5 – Duos infâmes – Pistage – Boss vaincu – Chronoseigneur"] = {
1230523,
},
["Évènement répétable 11.1.5 – Duos infâmes – Pistage – Boss vaincu – Broggok"] = {
1230524,
},
["Évènement répétable 11.1.5 – Duos infâmes – Pistage – Boss vaincu – Cliquettripes"] = {
1230525,
},
["Increment Quest Objective (DNT)"] = {
1230528,
},
["Rommath Anim [DNT]"] = {
1230540,
},
["Contre la Horde noire"] = {
1230541,
1230542,
},
["Récupération du projecteur"] = {
1230543,
},
["Corps moucheté de spores"] = {
1230544,
},
["[DNT] Fungal Feast"] = {
1230546,
},
["[DNT] Void Gate Destroyed"] = {
1230547,
},
["Mordille"] = {
1230550,
1230555,
},
["Chair du Vide"] = {
1230553,
1230556,
},
["Hot dog « stimulant »"] = {
1230570,
},
["[DNT] Stalker Corpse Arrow"] = {
1230582,
},
["Event send if Condition Met and Cancel Timepiece Aura [DNT]"] = {
1230591,
},
["[DNT] Accept Quest"] = {
1230594,
1231260,
1251493,
},
["Temps des courses : L’omnium de l’Oasis"] = {
1230599,
},
["Noyau éthérien"] = {
1230600,
1230648,
},
["Portal Set [DNT]"] = {
1230602,
},
["Livre dans la gueule du chien"] = {
1230607,
},
["Gantelets hébétants"] = {
1230608,
},
["Assign Portal World States [DNT]"] = {
1230618,
},
["Bombe nulle – Remplacement"] = {
1230622,
1230627,
},
["Tracking Aura - Cooking [DNT]"] = {
1230629,
1240295,
},
["Infection étrange"] = {
1230631,
},
["[DNT] Frayed Thread Acquired Aura"] = {
1230644,
},
["Paquet d’écus runiques éthériens"] = {
1230660,
},
["Sacoche d’écus gravés éthériens"] = {
1230662,
1245639,
},
["Bourse d’écus abîmés éthériens"] = {
1230663,
},
["Glorieux amas d’écus dorés éthériens"] = {
1230665,
},
["Paquet festif d’écus runiques éthériens"] = {
1230667,
},
["Sacoche triomphale d’écus gravés éthériens"] = {
1230668,
},
["DUMMY - You're in a Dome! [DNT]"] = {
1230672,
},
["Spaghettification"] = {
1230674,
1230675,
},
["Add [DNT] Test Standing Lamp to storage"] = {
1230677,
},
["Add [DNT] Test Folk Plain Door to storage"] = {
1230678,
},
["Add [DNT] Test Rugged Fireplace to storage"] = {
1230679,
},
["Add [DNT] Test Folk Small Chandelier to storage"] = {
1230680,
},
["Add [DNT] Test Folk Large Chandelier to storage"] = {
1230681,
},
["[DNT] Scrying End Summon"] = {
1230682,
},
["[DNT] Monstrous Voidscythe Attack"] = {
1230684,
},
["Foi vertueuse"] = {
1230685,
},
["Rebroussons chemin"] = {
1230686,
},
["[DNT] Gorging - Anim"] = {
1230687,
},
["Vigilance imposée"] = {
1230688,
},
["[DNT] Gorging - Meat"] = {
1230689,
},
["Écrasement cosmique"] = {
1230690,
1230691,
1230692,
},
["[DNT] Fear Area"] = {
1230694,
},
["DUMMY - You're Crossing a Dome Threshold! [DNT]"] = {
1230701,
},
["Saturation de Vide"] = {
1230707,
},
["Tourbillon des sables"] = {
1230713,
1230714,
},
["[DNT] Gorged with Strife Proc Aura"] = {
1230715,
},
["Distribution de tonnes de tracts"] = {
1230718,
},
["Lingot de cuivre éclatant"] = {
1230761,
},
["Alliage de la tombée du jour"] = {
1230762,
},
["Alliage en argent"] = {
1230763,
},
["Marteau de réparation de maîtrise thalassien"] = {
1230765,
},
["Pied-léger de l’Allée du meurtre"] = {
1230766,
1237361,
1237362,
},
["Palissade de chevalier-commandant"] = {
1230767,
1237608,
1239399,
},
["Hameçon de l’Allée du meurtre"] = {
1230768,
1237874,
1237882,
1250528,
1250529,
},
["Marteau de forge de forge-soleil"] = {
1230769,
},
["[DNT] Phase Fatestealer Cosmetic"] = {
1230771,
},
["Hammer of Perdition [DNT]"] = {
1230774,
},
["[DNT] Kill Karion"] = {
1230776,
},
["Invocation d’un drake de bronze"] = {
1230777,
},
["[DNT] Kill Karion Missile"] = {
1230778,
},
["[DNT] Kill Karion Target Finder"] = {
1230785,
},
["test test test (Hufton)"] = {
1230787,
},
["[DNT] Kill Karion Periodic Aura"] = {
1230788,
},
["[DNT] [AUTOGEN] Add Decor 916 To Storage"] = {
1230793,
},
["[DNT] Lothraxion Fire Fists"] = {
1230803,
},
["Camberon explique son chaudron"] = {
1230805,
},
["Armes sacrées"] = {
1230810,
1230813,
},
["Extrait entropique"] = {
1230854,
},
["Flore composite"] = {
1230855,
1248781,
},
["Synergiste extraordinaire"] = {
1230856,
},
["Chaudron de potion de Lumière du Vide"] = {
1230857,
},
["Préservation de la Lumière"] = {
1230858,
1235568,
},
["Potion de témérité"] = {
1230859,
1236994,
1248832,
},
["Breuvage d’abandon effréné"] = {
1230860,
1236998,
1237154,
1248834,
},
["Pierre philosophale primordiale"] = {
1230861,
1244876,
},
["Potion de rêves dévorés"] = {
1230862,
1239479,
1248831,
},
["Potion de fanatisme"] = {
1230863,
1238443,
1248796,
},
["Extrait amani"] = {
1230864,
1263074,
},
["Potion de mana lumimprégné"] = {
1230865,
1236648,
1244942,
},
["Potion de soins de Lune-d’Argent"] = {
1230866,
1234768,
},
["Teinture enveloppée de Vide"] = {
1230867,
1248839,
},
["Sérum rafraîchissant"] = {
1230868,
},
["Potentiel de la Lumière"] = {
1230869,
1236616,
1243219,
},
["Flasque de finesse haranir"] = {
1230870,
1236767,
},
["Flasque d’inventivité haranir"] = {
1230872,
1239755,
1248848,
},
["Flasque de perception haranir"] = {
1230873,
1236763,
1248849,
},
["Chaudron de flacons sin’dorei"] = {
1230874,
},
["Flacon de résistance thalassienne"] = {
1230875,
1235057,
},
["Flacon des Magistères"] = {
1230876,
1235108,
1248845,
},
["Flacon des Chevaliers de sang"] = {
1230877,
1235110,
1248842,
},
["Flacon du Soleil brisé"] = {
1230878,
1235111,
1248840,
},
["Flacon vicieux d’honneur thalassien"] = {
1230883,
1239355,
},
["Pierre d’alchimiste de magistère"] = {
1230885,
1280591,
},
["Tonique d’illumination"] = {
1230886,
},
["Transmutation : particule de magie sauvage"] = {
1230887,
},
["Transmutation : particule de Vide pur"] = {
1230888,
},
["Transmutation : particule d’énergie primordiale"] = {
1230889,
},
["Transmutation : particule de Lumière"] = {
1230890,
},
["Boîte de pierres"] = {
1230891,
},
["Bouquet de plantes"] = {
1230892,
1248784,
},
["Banc de gemmes"] = {
1230893,
1248787,
},
["[DNT] Sacred Armament"] = {
1230894,
},
["Flamme sacrée de Lothraxion"] = {
1230898,
1231784,
},
["[DNT] Arena Override 01"] = {
1230904,
},
["[DNT] Arena Override 02"] = {
1230905,
},
["[DNT] Arena Override 03"] = {
1230906,
},
["Abundance - Phase 1 Aura"] = {
1230909,
},
["Cosmetic Orbs"] = {
1230910,
},
["[DNT] Powered Up"] = {
1230911,
1230913,
1231303,
},
["Cosmetic - SitGround - Breakable"] = {
1230919,
},
["Entrer dans GM3"] = {
1230920,
},
["Nova éthérée"] = {
1230921,
1233699,
1233700,
1233701,
},
["Détonation du nexus"] = {
1230923,
1232115,
1232129,
1232208,
1232209,
1232212,
},
["Awakening Runes"] = {
1230925,
},
["Aveuglement de la Lumière"] = {
1230926,
},
["État en cours"] = {
1230928,
},
["Onde éthérée"] = {
1230929,
},
["Explosion du nexus"] = {
1230932,
},
["Bastion domanaar"] = {
1230934,
},
["[DNT] Void Orb - Power Node - Interact"] = {
1230936,
},
["[DNT] [AUTOGEN] Add Decor 922 To Storage"] = {
1230949,
},
["[DNT] [AUTOGEN] Add Decor 923 To Storage"] = {
1230950,
},
["[DNT] [AUTOGEN] Add Decor 924 To Storage"] = {
1230951,
},
["Récupérer un tonneau d’Élodor"] = {
1230952,
},
["Récupérer une caisse argusséenne"] = {
1230953,
},
["[DNT] [AUTOGEN] Add Decor 927 To Storage"] = {
1230954,
},
["[DNT] [AUTOGEN] Add Decor 928 To Storage"] = {
1230955,
},
["[DNT] [AUTOGEN] Add Decor 929 To Storage"] = {
1230956,
},
["[DNT] [AUTOGEN] Add Decor 930 To Storage"] = {
1230957,
},
["[DNT] [AUTOGEN] Add Decor 931 To Storage"] = {
1230958,
},
["[DNT] [AUTOGEN] Add Decor 932 To Storage"] = {
1230960,
},
["[DNT] [AUTOGEN] Add Decor 933 To Storage"] = {
1230961,
},
["[DNT] [AUTOGEN] Add Decor 934 To Storage"] = {
1230962,
},
["[DNT] [AUTOGEN] Add Decor 935 To Storage"] = {
1230963,
},
["[DNT] [AUTOGEN] Add Decor 936 To Storage"] = {
1230964,
},
["[DNT] [AUTOGEN] Add Decor 937 To Storage"] = {
1230965,
},
["[DNT] [AUTOGEN] Add Decor 938 To Storage"] = {
1230966,
},
["[DNT] [AUTOGEN] Add Decor 939 To Storage"] = {
1230967,
},
["[DNT] [AUTOGEN] Add Decor 940 To Storage"] = {
1230968,
},
["[DNT] [AUTOGEN] Add Decor 941 To Storage"] = {
1230969,
},
["[DNT] [AUTOGEN] Add Decor 942 To Storage"] = {
1230970,
},
["[DNT] [AUTOGEN] Add Decor 943 To Storage"] = {
1230971,
},
["Récupérer un tapis rectangulaire de Lordaeron"] = {
1230972,
},
["[DNT] [AUTOGEN] Add Decor 945 To Storage"] = {
1230973,
},
["[DNT] [AUTOGEN] Add Decor 946 To Storage"] = {
1230974,
},
["[DNT] [AUTOGEN] Add Decor 947 To Storage"] = {
1230975,
},
["Récupérer un brasero réprouvé à pointes"] = {
1230976,
},
["Récupérer un grand brasero réprouvé à pointes"] = {
1230977,
},
["Installation du moteur"] = {
1230981,
},
["Installation du pot d’échappement"] = {
1230982,
},
["Installation de la batterie"] = {
1230983,
},
["Installation du siège"] = {
1230984,
},
["Installation des roues"] = {
1230985,
},
["Installation du guidon"] = {
1230986,
},
["Apprendre le sort : Cyclomort Feu-du-Vide"] = {
1230987,
1231019,
},
["Manifestation générique"] = {
1230993,
1230994,
1230995,
},
["Fission"] = {
1231004,
1231005,
1231194,
},
["Invocation de manifestation arcanique"] = {
1231006,
1231007,
1231008,
},
["Afflux astral"] = {
1231009,
1236207,
},
["Entraves gelées"] = {
1231016,
},
["[DNT] Scrying Vehicle Departure Teleport - Demon Creator"] = {
1231017,
},
["[DNT] Holy Cone"] = {
1231018,
1232069,
1232083,
},
["[DNT] Holy Dissolve + transform invis stalker"] = {
1231020,
1253460,
},
["[DNT] Corpse Holy Fire"] = {
1231021,
},
["Abundance Buff - TEST"] = {
1231031,
},
["Explosion de moteur du Vide"] = {
1231033,
},
["Tracking Aura - Gathering [DNT]"] = {
1231034,
1240296,
},
["Échelle : 105-130 %"] = {
1231038,
},
["[DNT] Phase Rampager"] = {
1231039,
},
["Déplacement ?"] = {
1231041,
},
["Des armes !"] = {
1231042,
},
["Énergie détachée"] = {
1231043,
},
["Donne un jouet sculpté à la main"] = {
1231045,
},
["[DNT] Scry Departure Teleport Cover"] = {
1231052,
},
["Conduite du véhicule"] = {
1231054,
1243087,
1252122,
1256030,
1325690,
},
["[DNT] Scrying Cancel Stalker"] = {
1231055,
},
["[DNT] Scry Arrive Teleport Cover"] = {
1231056,
},
["[DNT] Arathi Helmet"] = {
1231058,
},
["Coup de pouce d’abondance"] = {
1231062,
},
["Marque d’extraction"] = {
1231063,
},
["Retournez vous battre !"] = {
1231064,
},
["Champion d’Azmerloth"] = {
1231072,
},
["Vehicle [DNT]"] = {
1231074,
1231075,
1231178,
1231179,
1231181,
1231182,
1266129,
},
["[DNT] Copy Appearance"] = {
1231076,
1261931,
},
["[DNT] Power Dissipating"] = {
1231081,
},
["Enemy Aura Test"] = {
1231089,
},
["Appât à dévoreur d’étoile vrillé"] = {
1231090,
},
["HOUSING WOODCUTTER ANIM TEST - ZGS"] = {
1231096,
},
["Batterie k’areshi épuisée"] = {
1231099,
1231104,
1231107,
},
["Patte-Vive"] = {
1231110,
},
["Aide énigmatique"] = {
1231115,
},
["Invocation d’armée"] = {
1231116,
},
["Vie énigmatique"] = {
1231117,
},
["Améliorateur énigmatique"] = {
1231118,
},
["[DNT] Interact Buffer"] = {
1231125,
},
["Prospection de minuit"] = {
1231127,
},
["Broyage de minuit"] = {
1231132,
},
["Souffle du néant"] = {
1231144,
1231146,
1238892,
1238895,
1247555,
1247556,
1247565,
1261355,
1277199,
1277214,
},
["[DNT] Velf Carry Box"] = {
1231145,
},
["Griffes d’oubli"] = {
1231165,
1231166,
1231174,
},
["[DNT] Devour on Death"] = {
1231210,
1233365,
1234063,
1270867,
1283092,
1283106,
},
["[DNT] Consumptor Summon"] = {
1231213,
},
["[DNT] Consumptor Summon - Periodic Aura"] = {
1231214,
1234061,
1270863,
1270870,
},
["Linceul de voile de mana"] = {
1231217,
1231221,
},
["Protection de voile de mana"] = {
1231220,
},
["[DNT] Chance to Devour on Death"] = {
1231225,
1234062,
1270871,
1271312,
},
["Souffleur à Sang noir"] = {
1231232,
1231240,
1231243,
},
["[DNT] Blood Dissolve Out"] = {
1231241,
},
["[DNT] Worm Chomp"] = {
1231253,
1250062,
},
["Appuyez sur le bouton !"] = {
1231257,
},
["Noyau de gangrefeu"] = {
1231262,
1231353,
},
["[DNT] Worm Chomp - Emerge"] = {
1231265,
1250065,
},
["[DNT] On Approach"] = {
1231268,
1241504,
1242098,
1282852,
},
["Feux d’artifice !"] = {
1231271,
},
["AI Brains - WALean Upper, Stand Lower - Breakable (DNT)"] = {
1231290,
},
["Inoculation fétide"] = {
1231291,
},
["Invocation d’essaimeurs"] = {
1231294,
1231320,
},
["[DNT] Remix Credit - Collect/Other"] = {
1231295,
1256845,
},
["Elena Test Cover"] = {
1231296,
},
["Ping Umbric - Summon Scryer"] = {
1231298,
},
["Invocation d’un clairvoyant du Vide"] = {
1231300,
},
["Assassin ombre-garde"] = {
1231307,
},
["S’équiper d’une arme détachée"] = {
1231308,
},
["Pull Down Statue Creature Effect [DNT]"] = {
1231325,
},
["Noyau fracassé"] = {
1231328,
1231334,
},
["Oiseau d’Ima"] = {
1231331,
},
["Ralliement de la meute"] = {
1231333,
1241599,
},
["Relique de pouvoir"] = {
1231340,
1232265,
},
["Invocation de relique"] = {
1231344,
1231345,
},
["Folie antique"] = {
1231346,
1304485,
},
["[DNT] Node and Wires Visibility"] = {
1231348,
},
["Gavage de mana"] = {
1231352,
1231363,
},
["En train de s’équiper d’une arme détachée"] = {
1231354,
},
["Appareil photo P.R.O.F.I.L. acquis"] = {
1231357,
},
["Suivi périodique"] = {
1231364,
},
["Faire signe à Kuri"] = {
1231367,
1231371,
1231459,
1231460,
1231462,
1231463,
1231465,
1231467,
},
["Portal: Infinite Bazaar - Dalaran"] = {
1231368,
},
["Obtenir un masque"] = {
1231372,
},
["[DNT] Accept Quest Credit - Legion Remix - Paladin Craft Barding Cover"] = {
1231373,
},
["Copier le visage"] = {
1231374,
},
["Déplacement vers la console"] = {
1231391,
1231392,
1231393,
},
["[DNT] Demoralizing Shout - Cosmetic"] = {
1231395,
},
["Endurcissement par la phase"] = {
1231396,
},
["Explosion de soie"] = {
1231403,
},
["[DNT] 11.2 - Karesh - Eco Dome - Sound Squisher"] = {
1231410,
},
["Vide turbulent"] = {
1231412,
},
["Mine terrestre abandonnée"] = {
1231413,
},
["[DNT] Gomphusta Decay"] = {
1231415,
},
["Dévotion fumante"] = {
1231437,
},
["Jeter les explosifs"] = {
1231440,
1231627,
},
["Furtivité désactivée"] = {
1231442,
1235117,
},
["Piétinement ombreux"] = {
1231445,
},
["Ponçage"] = {
1231447,
},
["Scry Highlight [DNT]"] = {
1231450,
},
["Ping Bunny for Objective"] = {
1231452,
},
["Récupérer la tête de Zarat"] = {
1231454,
},
["[DNT] Scry Ping Vehicle - Objective 1 Complete"] = {
1231480,
},
["[DNT] Scry Ping Vehicle - Objective 2 Complete"] = {
1231485,
},
["[DNT] Scry Ping Vehicle - Objective 3 Complete"] = {
1231486,
},
["Explosion surgavée"] = {
1231494,
},
["Cancel Scry Highlight [DNT]"] = {
1231495,
},
["Surgavage"] = {
1231497,
},
["Zappeur de zappeur"] = {
1231499,
1238945,
},
["[DNT] Dummy Ping - Entered Trigger"] = {
1231522,
},
["Récupérer un siège rembourré élégant"] = {
1231527,
1261851,
},
["Récupérer un repose-pieds rembourré élégant"] = {
1231528,
},
["[DNT] [AUTOGEN] Add Decor 986 To Storage"] = {
1231529,
},
["Récupérer une penderie en bois élégante"] = {
1231531,
},
["Récupérer une petite table d’appoint élégante"] = {
1231532,
},
["Récupérer un râtelier d’armes ouvragé"] = {
1231533,
},
["Récupérer un tonneau elfe élégant"] = {
1231534,
},
["[DNT] [AUTOGEN] Add Decor 991 To Storage"] = {
1231535,
},
["Récupérer une caisse elfe en bois ouverte"] = {
1231536,
},
["[DNT] [AUTOGEN] Collect Open Elegant Elven Barrel - DO NOT USE - duplicate"] = {
1231537,
},
["[DNT] [AUTOGEN] Add Decor 994 To Storage"] = {
1231539,
},
["Séquence principale"] = {
1231567,
1231568,
1231569,
1237322,
},
["Démarrage de la console"] = {
1231571,
},
["[DNT] Worm Chomp - Trigger Aura"] = {
1231572,
1250064,
},
["[DNT] Worm Chomp - Ping Vehicle"] = {
1231573,
1250063,
},
["AI Brains - Void Elf - Play Music Breakable [DNT]"] = {
1231574,
},
["[DNT] You Clone Cosmetic Aura"] = {
1231575,
1261937,
},
["Marquage à la fusée éclairante"] = {
1231576,
},
["[DNT] Ping Stormrider"] = {
1231577,
},
["Période de la journée"] = {
1231593,
1231596,
1231597,
1231599,
},
["[DNT] Destroy Ping"] = {
1231606,
},
["Essaim du Vide"] = {
1231610,
1231680,
1272955,
1272957,
1273027,
1273033,
1301511,
1301668,
1301787,
1301793,
1301794,
1302096,
1302098,
1310729,
},
["Vide grouillant"] = {
1231613,
1231679,
},
["Cancel Tether [DNT]"] = {
1231619,
},
["Sporification"] = {
1231626,
},
["Admirez !"] = {
1231630,
1231649,
1231655,
1231659,
1231660,
1231880,
1236428,
1243991,
1269949,
1278228,
1285957,
1285958,
},
["Bombe à pied"] = {
1231631,
1231749,
},
["[DNT] Maintain Scry Highlight Aura"] = {
1231640,
},
["Sables dérangés"] = {
1231664,
},
["Jardin de sable miniature reshi"] = {
1231665,
},
["Piétinement de varech"] = {
1231670,
1231672,
1266435,
1266746,
1266747,
1266749,
},
["[DNT] Hammer Throw"] = {
1231684,
},
["Récupération calculée"] = {
1231690,
},
["Charge détachée"] = {
1231691,
},
["Prey Teleport - Eversong - Suncrown [DNT]"] = {
1231693,
},
["Tranchoir à bandelettes"] = {
1231701,
},
["Anéantir les étoiles"] = {
1231716,
1231717,
1232391,
},
["Activate Manaforge 01"] = {
1231718,
},
["Invocation du collecteur"] = {
1231719,
1231720,
1254321,
},
["Console d’activation du collecteur"] = {
1231721,
1231722,
1231723,
},
["Dynamisation du boss"] = {
1231724,
1254022,
},
["Defeated Aura"] = {
1231725,
},
["[DNT] Maella Backflip"] = {
1231727,
},
["Ensemble : houppelandes de parle-runes"] = {
1231729,
},
["Ensemble : cafetan né-des-tempêtes"] = {
1231730,
},
["Ensemble : pèlerines de chasse à la Légion"] = {
1231731,
},
["Ensemble : capes du combattant perdu"] = {
1231732,
},
["Ensemble : capes du gladiateur perdu"] = {
1231733,
},
["Ensemble : voiles d’Azj’Aqir"] = {
1231734,
},
["Ensemble : drapés en fourrure druidique"] = {
1231735,
},
["Ensemble : voiles des wyrms funestes perdus"] = {
1231736,
},
["Ensemble : capes de bagarre gangrenée"] = {
1231737,
},
["Ensemble : capes du gladiateur peau-de-fer"] = {
1231738,
},
["Ensemble : capes de savoir soyeux"] = {
1231739,
},
["Ensemble : capes d’élite de Dalaran en soie"] = {
1231740,
},
["Ensemble : drapés de la nuit dévorante"] = {
1231741,
},
["Ensemble : drapés de parure érédars"] = {
1231742,
},
["Ensemble : capes plaie-des-démons argusséennes"] = {
1231743,
},
["Ensemble : capes de la garde antoréenne"] = {
1231744,
},
["Ensemble : pèlerines de bataille érédar"] = {
1231745,
},
["Ensemble : capes des monts verdoyants"] = {
1231746,
},
["[DNT] Anims: AdvFly Replacements to Fly"] = {
1231756,
},
["Mère de tous les boums"] = {
1231757,
1231762,
},
["Embrouillamini de mana"] = {
1231760,
1231761,
1233160,
1233372,
1233792,
},
["Évènement répétable – Duos infâmes – Haut fait Création de suffisamment de pierres tombales"] = {
1231766,
},
["Vol vers l’aire de Krasus"] = {
1231771,
},
["Chaman/chamane Élémentaire"] = {
1231772,
},
["Chest Credit [DNT]"] = {
1231786,
},
["Runestone Credit [DNT]"] = {
1231788,
},
["[DNT] Portal to Dalaran - Krasus' Landing"] = {
1231793,
},
["[DNT] Ping Stalker Clone"] = {
1231795,
},
["Entrave arcanique"] = {
1231799,
},
["[DNT] Ping Stalker Clone - Objective"] = {
1231800,
},
["Empressement obscur"] = {
1231804,
},
["Lumière du Rédempteur"] = {
1231808,
},
["Véhicule détruit – téléportation"] = {
1231812,
1232471,
1232629,
},
["Apparition de dryade"] = {
1231815,
},
["Inspection de la protection"] = {
1231816,
1231819,
1231820,
1231823,
},
["[DNT] Sit on Crate"] = {
1231825,
1231832,
},
["[DNT] Hold Arathi Plans"] = {
1231827,
},
["Appel à tous les méchants"] = {
1231828,
},
["Appel à tous les méchants 2"] = {
1231829,
},
["[DNT] Lamplighter's Torch"] = {
1231830,
},
["Appel à tous les méchants 3"] = {
1231831,
},
["Placement de cellule de mana"] = {
1231846,
},
["Regard dévorant"] = {
1231847,
},
["[DNT] Hold Chest"] = {
1231848,
},
["Entaille fantôme"] = {
1231849,
},
["Cristal-clé fragmenté"] = {
1231856,
},
["Apparaître/Disparaître"] = {
1231857,
1232472,
1232630,
1232750,
},
["Ping Ethereal Game Object [DNT]"] = {
1231861,
},
["Harmonisation du brise-protection"] = {
1231862,
1231864,
},
["Malédiction pétrifiante"] = {
1231867,
},
["Absorb Test"] = {
1231870,
},
["Heurt de choc"] = {
1231871,
1240005,
},
["Projection de lance"] = {
1231875,
},
["Téléportation depuis le futur"] = {
1231876,
},
["[DNT] Accept Quest Credit - Legion Remix - Rogue Mathias Missions Accept Cover"] = {
1231877,
},
["[DNT] Dummy - Pact Backup"] = {
1231878,
1231879,
},
["Retour vers le futur"] = {
1231881,
},
["[DNT] Cave Condition"] = {
1231889,
},
["Récupérer un tapis d’entrée de Hurlevent"] = {
1231895,
},
["Étoile du Vide"] = {
1231909,
1231921,
1231925,
1232397,
1253759,
1253761,
1253763,
1254000,
},
["Empalement noyétincelle"] = {
1231915,
1231917,
1231919,
1231923,
},
["[DNT] Push Item Template"] = {
1231926,
},
["[DNT] Give Khaz Algar Orphan Whistle"] = {
1231927,
},
["Retirer l’aura de gardien de Chouquette"] = {
1231928,
},
["Arsenal : ensemble d’armes de gardes de Hurlevent pour enfant"] = {
1231936,
},
["Arsenal : ensemble d’armes de gardes d’Orgrimmar pour enfant"] = {
1231938,
},
["Épée de Chouquette"] = {
1231943,
},
["Soie dégoulinante"] = {
1231944,
},
["Lunettes de Destien"] = {
1231945,
1234028,
},
["Changement de barrière"] = {
1231949,
},
["Harmonisation des bandelettes"] = {
1231954,
1231955,
1237240,
},
["Enchantement de soie"] = {
1231956,
},
["Write Letter Sound + Work emote [DNT]"] = {
1231959,
},
["Robot de Filys"] = {
1231965,
},
["Image de foreuse à propulsion de Filys"] = {
1231966,
},
["Lancer de toile de Filys"] = {
1231967,
},
["Écritoire de la sécurité"] = {
1231968,
1263159,
},
["Emballe la nourriture !"] = {
1231970,
},
["Tissage de la soie nérubienne"] = {
1231971,
},
["Complete Wonderous Weave Puzzle [DNT]"] = {
1231972,
},
["Retirer l’aura de gardien de Destien"] = {
1231974,
},
["Retirer l’aura de gardien de Filys"] = {
1231975,
},
["Retirer l’aura de gardien de Kitzy"] = {
1231976,
1234241,
},
["Amas d’arcanocristaux polyvalents"] = {
1231978,
},
["Remous d’Azshara"] = {
1231979,
1231980,
},
["[DNT] Alleria Line Attack"] = {
1231983,
},
["[DNT] Alleria Directed Attack"] = {
1231988,
1231989,
1231990,
1231994,
},
["Marque de la traque"] = {
1231992,
},
["Chaise de sommeil"] = {
1231996,
1303845,
},
["Xy’bucha détaché"] = {
1231999,
1232001,
1232002,
1232003,
1232006,
1232007,
},
["[DNT] Void Elf Arrival"] = {
1232000,
},
["[DNT] Blood Elf Painting"] = {
1232008,
1303844,
},
["[DNT] Entropic Embrace NPC"] = {
1232010,
},
["Visions"] = {
1232011,
},
["Poings dentelés"] = {
1232012,
},
["[DNT] Water Pool"] = {
1232016,
},
["Ruban préféré de Croqueder"] = {
1232024,
},
["Affixe de proie : À terre !"] = {
1232035,
},
["[DNT] Astre Void Transform"] = {
1232042,
},
["Parchemin en langue de chat"] = {
1232061,
},
["Costume de préparation au grain"] = {
1232072,
},
["Costume de brume ceinte"] = {
1232075,
},
["Costume des jours de pluie"] = {
1232081,
},
["Costume imperméable"] = {
1232085,
},
["[DNT] Alleria Cool Move"] = {
1232098,
},
["[DNT] Terminas Trap - Jump - Vehicle"] = {
1232099,
},
["[DNT] 12.0 Z4 - Local 01 - The Void Peers Back - Q06 - Matrean transforms - Buff Only (DAS)"] = {
1232109,
},
["Péché esthétique"] = {
1232110,
},
["Escalader la flèche"] = {
1232123,
1232124,
1232174,
},
["Éclats du nexus"] = {
1232130,
},
["Combat Phase Aura [DNT]"] = {
1232131,
},
["Incantation d’Infaillibilité"] = {
1232147,
},
["Acceptation de la tempête"] = {
1232189,
},
["Spallières du premier Satyre"] = {
1232194,
},
["[DNT] Highlight Scout Ping - Cancel"] = {
1232195,
},
["[DNT] Alleria Shoot Cosmetic"] = {
1232196,
},
["[DNT] Arator Shield Cover"] = {
1232197,
},
["[DNT] Arator Shield Bash Ping"] = {
1232198,
},
["Allarator Kill Credit (DNT)"] = {
1232199,
},
["[DNT] Cancel Arena Auras by Label"] = {
1232201,
},
["[DNT] Cancel Arena Auras by Label - EXTRA BUTTONS"] = {
1232204,
},
["Écho du félin"] = {
1232206,
},
["[DNT] Arena Transition Stumble"] = {
1232210,
},
["Manifestations éveillées"] = {
1232213,
1232215,
1232219,
1232255,
1232293,
1232301,
1232303,
1232305,
},
["[DNT] Override Aura"] = {
1232214,
1251550,
},
["[DNT] Bubble Attack Impact"] = {
1232220,
},
["Écho des lourds pas"] = {
1232223,
},
["[DNT] Bubble Attack Target Finder"] = {
1232224,
},
["[DNT] Bubble Attack Periodic Aura"] = {
1232226,
},
["Importations ombréchange"] = {
1232229,
1232258,
1232261,
1232267,
1232276,
1232278,
1232587,
1232589,
1232654,
1232655,
1232664,
},
["Importation ombréchange"] = {
1232231,
1232652,
1232659,
1232665,
},
["[DNT] Override Aura - Bear"] = {
1232233,
},
["Boire du thé"] = {
1232236,
1232264,
1246810,
1249583,
1249586,
1282991,
},
["Représailles temporelles"] = {
1232259,
1232262,
1234417,
1234418,
1234419,
1234420,
1234421,
1257172,
},
["Livre flottant"] = {
1232266,
},
["[DNT] Void Dissolve In - Quick 1s"] = {
1232277,
},
["1 - Wave 1 Spawn Event"] = {
1232288,
},
["Ponction réparatrice"] = {
1232290,
1232298,
},
["[DNT] Repeatable Event - Dastardly Duos - Push Key"] = {
1232292,
},
["Tir ami"] = {
1232294,
},
["[DNT] Summon Arator"] = {
1232296,
1232297,
1232347,
},
["Respect et intégrité en jeu"] = {
1232299,
1234016,
},
["Combat Anim [DNT]"] = {
1232304,
},
["Envoi vers la liste de ponction"] = {
1232314,
},
["Mantelet néantin"] = {
1232315,
1263269,
},
["Ping the Void Elf for Credit and Clone Scene"] = {
1232319,
},
["Sceller la forge"] = {
1232327,
1232329,
1232388,
1232392,
1234728,
1234732,
1234746,
},
["Suppression de l’alimentation du collecteur"] = {
1232342,
},
["Faucon-dragon de dame Liadrin"] = {
1232344,
},
["[DNT] Cancell All"] = {
1232350,
},
["Apparition d’un personnage voleur"] = {
1232357,
},
["Vide suffocant"] = {
1232360,
1232366,
1232376,
1239706,
1243576,
1243583,
1254288,
1254289,
1271417,
1287398,
1291939,
1292754,
1294552,
},
["[DNT] Cosmetic - Kneel Emote (Loop)"] = {
1232361,
},
["Ensemble : tenue de sport de minuit"] = {
1232362,
},
["Lounge + Wine [DNT]"] = {
1232363,
},
["Lounge + Wine (Blended) [DNT]"] = {
1232365,
},
["Ensemble : tenue de sport azur"] = {
1232368,
},
["Ensemble : tenue de sport sépia"] = {
1232370,
},
["Ensemble : tenue de sport herbeuse"] = {
1232371,
},
["Ensemble : tenue de sport nuageuse"] = {
1232372,
},
["Ensemble : tenue de sport profonde"] = {
1232373,
},
["Ensemble : tenue de sport de camouflage"] = {
1232374,
},
["Ensemble : tenue de sport brique"] = {
1232375,
},
["Mortier effroyable"] = {
1232399,
1232403,
1232404,
1232405,
1285636,
},
["Afflux instable"] = {
1232407,
1232408,
1232409,
1232410,
},
["Amas d’arcanocristaux rapides"] = {
1232416,
},
["[DNT] Umbric Create Portal"] = {
1232417,
},
["Amas d’arcanocristaux mortels"] = {
1232418,
},
["Amas d’arcanocristaux magistraux"] = {
1232419,
},
["Éclat affamé de mana ancestral"] = {
1232420,
},
["Cristal tellurique énergisé"] = {
1232421,
},
["Floraison du Rêve d’émeraude"] = {
1232422,
},
["Gemme de mana du Kirin Tor"] = {
1232423,
},
["Argunite bénie"] = {
1232424,
},
["Éclat d’arcanocristal fortifié"] = {
1232425,
},
["Éclat d’arcanocristal puissant"] = {
1232426,
},
["Remixage temporel"] = {
1232427,
1236723,
},
["Push Action Set to Guard"] = {
1232428,
},
["[PH] Placeholder"] = {
1232430,
},
["[DNT] Torentia Death Cosmetic"] = {
1232431,
},
["Lassitude des combats"] = {
1232434,
},
["Déposer les ressources"] = {
1232437,
1235665,
1240498,
1240499,
},
["Ensemble : tenue de sport vive"] = {
1232439,
},
["Ensemble : tenue de sport délavée"] = {
1232440,
},
["Ensemble : tenue de sport carotte"] = {
1232441,
},
["Deposit Resources [DNT]"] = {
1232442,
1235666,
1240497,
1240500,
},
["Ensemble : tenue de sport rose"] = {
1232443,
},
["Ensemble : tenue de sport prune"] = {
1232444,
},
["Ensemble : tenue de sport cramoisie"] = {
1232445,
},
["Ensemble : tenue de sport pourpre"] = {
1232446,
},
["Ensemble : tenue de sport aquatique"] = {
1232447,
},
["Ensemble : tenue de sport neigeuse"] = {
1232448,
},
["Ensemble : tenue de sport ensoleillée"] = {
1232449,
},
["Apparition d’une mouette de la crique"] = {
1232451,
},
["[DNT] Lock Conversation Ping - Delay"] = {
1232452,
},
["Reset Visual"] = {
1232453,
},
["Brewgarden Ingredient removal - pretzel [DNT]"] = {
1232456,
1240508,
},
["Brewgarden Ingredient removal - soup [DNT]"] = {
1232457,
1240509,
},
["Brewgarden Ingredient removal - brew [DNT]"] = {
1232458,
1240510,
},
["Collecteur en vie"] = {
1232460,
},
["Cosmetic - Void Breath"] = {
1232461,
},
["Emprise de vacuité"] = {
1232467,
1232470,
1232798,
1233118,
1233243,
1233248,
1260007,
1260026,
1260027,
1260061,
1260062,
1260063,
1260064,
1260081,
1260082,
},
["Désactivation de la manaforge"] = {
1232468,
},
["Peur des mouettes"] = {
1232469,
},
["Kal’shin"] = {
1232474,
1232475,
1232635,
},
["Souvenir d’époque"] = {
1232494,
1232497,
1232499,
1232502,
1232504,
1233308,
1233309,
1233310,
1233311,
1233312,
1233313,
1233314,
1233315,
1233316,
1233317,
1233318,
1233322,
1233323,
1233324,
1233325,
1233326,
1233327,
1233328,
1233329,
1233330,
1233331,
1233332,
1233333,
1233334,
1233335,
1233336,
1233337,
1257554,
},
["[DNT] Scrying Screen Effect"] = {
1232495,
},
["[DNT] Cling"] = {
1232505,
1232510,
1232515,
1232517,
1253662,
},
["Condescendance"] = {
1232506,
},
["[DNT] Cancel Q07 Spells"] = {
1232511,
},
["Brewgarden - Cooking aura - Pretzels [DNT]"] = {
1232512,
},
["Collecteur arcanique"] = {
1232518,
},
["[DNT] Summon Lothraxion"] = {
1232523,
1232530,
},
["[DNT] Lorewalker Cho Reading"] = {
1232526,
},
["Ping d’Arator pour venir en aide à l’Elfe du Vide"] = {
1232531,
},
["Placement de montgolfière du festival"] = {
1232532,
1232535,
},
["Ping d’Arator pour ARRÊTER d’aider l’Elfe du Vide"] = {
1232537,
},
["Surcharge d’énergie"] = {
1232543,
1235545,
1235816,
},
["Puissance rayonnante"] = {
1232544,
1232547,
1232566,
},
["[DNT] Summon Alleria"] = {
1232546,
1232548,
},
["[DNT] Kill Shot - Root"] = {
1232561,
},
["Cleanup After Cutscene COE [DNT]"] = {
1232570,
},
["Déclencheur de repoussement"] = {
1232573,
},
["Channel: Eat Grape (SitGround) [DNT]"] = {
1232580,
},
["[DNT] Scry Outline Friendly"] = {
1232588,
},
["[DNT] Scry Missile"] = {
1232593,
},
["Piliers de lumière"] = {
1232616,
},
["Pilier de lumières"] = {
1232617,
},
["Wierd summon test thing [DNT]"] = {
1232631,
},
["[DNT] Ping Arriving Elf"] = {
1232647,
},
["[DNT] Scry Missile Outline"] = {
1232650,
},
["Frénésie de grange"] = {
1232660,
1232661,
},
["Esquif de la mer azur"] = {
1232666,
1232668,
1232669,
},
["Cosmetic - Nod Off Standing Sleep Zzz"] = {
1232672,
},
["Aligned Views - Combat Phase"] = {
1232675,
},
["Déviation lumineuse"] = {
1232688,
},
["[DNT] Summon Holy Charge On Hit"] = {
1232694,
},
["[DNT] 12.0 - Housing - NI - Kun-Lai - Kill Credit"] = {
1232695,
},
["[DNT] Stay a While - DoD"] = {
1232698,
},
["[DNT] Launch Friend of the Grummles"] = {
1232699,
},
["Montgolfière du festival"] = {
1232700,
1232729,
},
["11.2 Delves - Fungarians01 - V04 - Black Blood Puddle: Apply (Hufton)"] = {
1232708,
},
["[DNT] Cancel Stay a While"] = {
1232712,
1251240,
1264472,
},
["Égide brisé"] = {
1232714,
1243705,
},
["[DNT] Aegis Tracker"] = {
1232715,
},
["[DNT] Stay A while - AAD Begin"] = {
1232716,
},
["Soie vivante de Rou’ethar"] = {
1232719,
1232721,
},
["[DNT] Name and Weapon Override: Voidwalker Baleguard"] = {
1232722,
},
["Invocation de Xy’trihp"] = {
1232723,
},
["Énergie fugace"] = {
1232724,
},
["[DNT] Meta Jump Up"] = {
1232725,
1232727,
1232728,
1234717,
1234718,
1234719,
},
["Soutien de Lindormi"] = {
1232726,
1278156,
1284818,
},
["Brewgarden - Cooking vehicle - Pretzels [DNT]"] = {
1232730,
},
["Sifflet de l’ermite"] = {
1232731,
},
["Maintien de Xy’trihp"] = {
1232732,
},
["Brewfest pretzels - leave vehicle [DNT]"] = {
1232733,
},
["Parle-nature"] = {
1232739,
},
["12.0 Z4 - Bladeburrows - Void Touched Creature (DAS)"] = {
1232746,
},
["[DNT] [AUTOGEN] Add Decor 1080 To Storage"] = {
1232747,
},
["Transport de tonneau éthérien"] = {
1232748,
1246884,
1278226,
1279058,
},
["[DNT] Mod Speed Flight 0 - 20%"] = {
1232752,
},
["Tracking Quest Flag [DNT]"] = {
1232759,
1315796,
},
["Lacérations cristallines"] = {
1232760,
},
["[DNT] Shrouding Allies"] = {
1232763,
},
["Couvée appel d’effroi"] = {
1232765,
1232766,
1232767,
},
["[DNT] Void Dissolve Out/In 1 Second"] = {
1232768,
},
["Blessures persistantes"] = {
1232774,
},
["Ordre du roi-nexus"] = {
1232776,
},
["Dissimulation d’alliés"] = {
1232777,
},
["Appel ombreux"] = {
1232778,
1232779,
1232780,
1232787,
1232789,
1232790,
},
["Piqûre sombre"] = {
1232781,
1244874,
1244879,
1244902,
},
["Vacuité explosive"] = {
1232784,
1255378,
1255392,
1255402,
1260055,
1260057,
1260059,
1260060,
1260094,
},
["Emote – Attack Unarmed"] = {
1232785,
},
["[DNT] Meditation Orb"] = {
1232786,
},
["[DNT] Meditation Missile"] = {
1232788,
},
["Surcharge imprégnée"] = {
1232792,
},
["[IGC] La Chute"] = {
1232793,
},
["Forge rituelle d’Araz"] = {
1232797,
1232802,
},
["Pile de métal"] = {
1232804,
},
["[DNT] Unraveling Sands Override"] = {
1232809,
},
["[DNT] Check Remove Extra Legion Trash"] = {
1232811,
},
["Portail d’oblitérium"] = {
1232812,
1232813,
},
["[DNT]Flaming Wreckage"] = {
1232821,
},
["Arme prodigieuse « empruntée »"] = {
1232822,
},
["[DNT] Force Equip"] = {
1232823,
1232849,
1232850,
1232851,
1232852,
1232853,
1232854,
1232855,
1232856,
1232857,
1232858,
1232859,
1232860,
1232861,
1232862,
1232863,
1232864,
1232865,
1232866,
1232867,
1232868,
1232869,
1232870,
1232871,
1232872,
1232873,
1232874,
1232875,
1232876,
1232877,
1232878,
1232879,
1232880,
1232881,
1232882,
1232883,
},
["[DNT] On Endeavor Aura (RPS)"] = {
1232826,
},
["[DNT] Portal Open Visual"] = {
1232828,
},
["[DNT] Hide Portal"] = {
1232830,
},
["[DNT] Hide Portal - Cancel"] = {
1232831,
},
["[DNT] Show Portal Bunny"] = {
1232832,
1273019,
},
["[DNT] Show Portal Bunny - Cancel"] = {
1232833,
},
["Initiative de voisinage"] = {
1232834,
},
["[DNT] Vehicle Fade to Black"] = {
1232835,
},
["[DNT] Terminas Scry - Push Actionset"] = {
1232841,
},
["[DNT] Terminas Scry Blast - Ping Vehicle"] = {
1232844,
},
["[DNT] Hieron Read Idle"] = {
1232887,
},
["Pouvoir cosmique phénoménal"] = {
1232888,
},
["Inspiration de Lycara"] = {
1232897,
},
["[DNT] AI Brain - Musician"] = {
1232911,
},
["[DNT] Ping Portal Clone"] = {
1232923,
},
["Fauche-bandelettes"] = {
1232929,
},
["<DNT> Searing Light Aura [Unused]"] = {
1232930,
},
["Sang de K’aresh"] = {
1232935,
1232940,
},
["[DNT] [AUTOGEN] Add Decor 1081 To Storage"] = {
1232936,
},
["[DNT] Shredclaw Collar"] = {
1232937,
},
["[DNT] Loot Bronze Simulacrum"] = {
1232939,
},
["Âme résonnante"] = {
1232941,
},
["Relique"] = {
1232943,
1234292,
1234293,
1272675,
},
["[DNT] Jump Forward"] = {
1232949,
},
["Bouclier de Koruth"] = {
1232950,
},
["12.0 Max Campaign - Ch 1 - Dissolve out cosmetic aura"] = {
1232951,
},
["[DNT] [AUTOGEN] Add Decor 1083 To Storage"] = {
1232954,
},
["Précision inégalée"] = {
1232955,
},
["[DNT] Quest Cancelled"] = {
1232956,
},
["Purification de bataillon"] = {
1232960,
1232961,
},
["Bouclier de Poing-des-Cimes"] = {
1232962,
},
["Image phasique"] = {
1232964,
1232966,
1232968,
1232970,
1232972,
1239901,
1239902,
1239920,
1239924,
1239925,
},
["Récupérer la technologie volée"] = {
1232984,
1233169,
1248988,
1249000,
},
["Va chercher : aigle"] = {
1232995,
},
["Déflagration mortelle"] = {
1233014,
},
["[DNT] Emote State - Sit"] = {
1233024,
},
["[DNT] Emote State - Sleep"] = {
1233026,
},
["Contamination d’afflux du Vide"] = {
1233030,
},
["Phase Transition P2 -> P3"] = {
1233072,
},
["Singularité sombre"] = {
1233073,
1233075,
1233076,
1233299,
1233300,
1233301,
1241296,
1243628,
},
["Chevaucher un freux"] = {
1233082,
},
["[DNT] I'm Busy (Moving Cancels)"] = {
1233090,
},
["Q07a - Gossip Controller Aura + Send Event + Drone Kill Credit [DNT]"] = {
1233094,
},
["Murmures du Vide"] = {
1233099,
1233343,
1233436,
1233628,
1233630,
1233639,
},
["[DNT] Shredclaw Leash"] = {
1233101,
},
["Phase finale de la désactivation de la manaforge"] = {
1233102,
},
["[DNT] Ping Alleria Gossip 1"] = {
1233106,
},
["Foudre purificatrice"] = {
1233110,
},
["11.2 Delves - Fungarians01 - V04 - Pickup and Carry Object: Summon (Hufton)"] = {
1233114,
},
["Transport d’écrous et boulons"] = {
1233115,
},
["[DNT] Void Orb Cosmetic"] = {
1233117,
1255240,
},
["Recyclage de potions"] = {
1233129,
},
["Recyclage de flacons"] = {
1233130,
},
["Source entropique"] = {
1233132,
},
["Cuve racinaire"] = {
1233133,
},
["Encensoir fume-soleil"] = {
1233135,
},
["Pierre de faille"] = {
1233136,
},
["Conservateurs haranir"] = {
1233137,
},
["Fontaine en flèche de Lune-d’Argent"] = {
1233138,
},
["[DNT] Void Debuff"] = {
1233140,
},
["Pennon de légende astral"] = {
1233142,
},
["[DNT] Black Hole"] = {
1233143,
},
["[DNT] Can Pickup Light Orbs"] = {
1233149,
},
["[DNT] Cosmetic Void Missile Channel Periodic"] = {
1233150,
1298513,
},
["[DNT] Cosmetic Void Missile"] = {
1233153,
1269315,
1269316,
},
["[DNT]  Cosmetic Void Missile Channel - Target Finder"] = {
1233154,
1298514,
},
["[DNT] Lothraxion Yanked"] = {
1233166,
},
["Effleurage phasique"] = {
1233167,
},
["[DNT] Pull Fighters Visual and Ping"] = {
1233172,
},
["[DNT] Decimus Yanked"] = {
1233176,
},
["[DNT] Show Torentia Attention Widget"] = {
1233183,
},
["Annulation de la protection isolante"] = {
1233189,
},
["Protection isolante"] = {
1233190,
1233193,
},
["11.2 Ka'resh - Quest \"Stealing What is Ours\" - Packed Blue Berry (MDE)"] = {
1233192,
},
["Courroux tenace"] = {
1233194,
},
["[DNT] Send Event - 12.0 Z4 - Local 01 - Q2Q3 Accepted (DAS)"] = {
1233200,
},
["Synergie de synthèse"] = {
1233201,
1233203,
1233205,
1233206,
},
["Emballage"] = {
1233208,
},
["Invocation de Barry le Bleu"] = {
1233210,
1233211,
},
["Tenue commune"] = {
1233212,
},
["Tenue inhabituelle"] = {
1233213,
},
["Tenue de sorcellerie commune"] = {
1233215,
},
["Sorcellerie rare"] = {
1233216,
},
["Tenue de sorcellerie inhabituelle"] = {
1233217,
},
["Sorcellerie épique"] = {
1233219,
},
["Sorcellerie légendaire"] = {
1233221,
},
["Rune supérieure de dévastation du Crépuscule"] = {
1233223,
},
["Lame rare"] = {
1233228,
},
["Tenue pourfendeuse inhabituelle"] = {
1233229,
},
["Lame légendaire"] = {
1233234,
},
["Lame épique"] = {
1233235,
},
["Tenue pourfendeuse commune"] = {
1233236,
},
["Invocation d’importation en fuite"] = {
1233240,
1233241,
1233244,
1233245,
},
["Apparition de personnage druide elfe de la nuit"] = {
1233242,
},
["[DNT] Send Event - 12.0 Z4 - Local 01 - Q4Q5 Accepted (DAS)"] = {
1233246,
},
["[DNT] Claim Mantle Cosmetic Explosion"] = {
1233251,
},
["Apparition de personnage paladin elfe de sang"] = {
1233252,
},
["[DNT] Reveal Decimus with Alleria"] = {
1233254,
},
["Explosion cuisante"] = {
1233256,
1233264,
1243000,
1243016,
1243748,
1259184,
1259186,
1259225,
1259234,
1259455,
1269301,
1269302,
1272787,
1272790,
1275571,
1275572,
1290250,
1307375,
1307376,
},
["Start Conversation if conditions are tru e[DNT]"] = {
1233258,
},
["Activate Manaforge 02"] = {
1233260,
},
["Dispositif d’Informations Sécurisé de Qualité Universelle et Éprouvée"] = {
1233261,
1233262,
1233515,
1233642,
1233644,
1236137,
1236138,
1236280,
1236281,
1236282,
1236283,
1236284,
1236285,
1236286,
},
["Q03 - Stay a While [DNT]"] = {
1233263,
},
["Disque d’accrétion"] = {
1233266,
1233292,
1233397,
1252456,
},
["Invocation de souris"] = {
1233274,
1233437,
1233439,
1233462,
},
["[DNT] Made by elves"] = {
1233277,
},
["RP Chat Bubble on Lothraxion [DNT]"] = {
1233281,
},
["[DNT] Start SAW"] = {
1233295,
},
["[DNT] Alleria Arrow Cone"] = {
1233306,
},
["Offrande de kafaccino"] = {
1233320,
},
["Kill Credit: Stay a while (DNT)"] = {
1233321,
},
["[DNT] Play Scene - DBU"] = {
1233338,
},
["[DNT] End Metamorphosis"] = {
1233340,
1233341,
},
["[DNT] Kill Credit: Mantle Claimed"] = {
1233342,
},
["Éclipse solaire"] = {
1233346,
},
["Déchirure des bandelettes"] = {
1233352,
},
["Supplantation d’Éclipse lunaire"] = {
1233353,
},
["Rune inférieure du Vide résonnant"] = {
1233355,
},
["[DNT] Name and Weapon Override: Seething Ultradon"] = {
1233356,
},
["Bière revigorante"] = {
1233357,
},
["Flamme fougueuse"] = {
1233360,
1234084,
1234087,
},
["Flot de mousse"] = {
1233364,
1233366,
1233367,
1233368,
1233370,
},
["Rune inférieure des étoiles infinies"] = {
1233375,
},
["Noyau arcanique d’éradication"] = {
1233384,
1240896,
1241847,
1241899,
},
["Rune inférieure de blessure hémorragique"] = {
1233385,
},
["[DNT] Force React: Force Reaction 2 Hostile"] = {
1233386,
},
["[DNT] Meta Land"] = {
1233387,
1233388,
1233393,
1234694,
1234695,
1234696,
1234724,
1234726,
1234727,
},
["Chance"] = {
1233389,
1233573,
1296680,
},
["Rune inférieure de l’appendice dénaturé"] = {
1233392,
},
["Rune inférieure du rituel du Vide"] = {
1233394,
},
["Cri de folie"] = {
1233398,
},
["[DNT] Hold Paraso/Umbrellal - Random Color"] = {
1233413,
},
["Éclat de mana"] = {
1233415,
1233422,
1233423,
},
["Test Spell (BJS)"] = {
1233420,
},
["11.2 Delves - Fungarians01 - V04 - Final Boss: Squish (Hufton)"] = {
1233440,
},
["Test Cone [DNT]"] = {
1233441,
},
["Tient une souris"] = {
1233446,
1233449,
1234003,
},
["Essence arcanique"] = {
1233450,
1233477,
},
["Carnage roulant"] = {
1233460,
1233461,
1234099,
1234100,
},
["Void Beam to Bunny [DNT]"] = {
1233469,
},
["Attache ombreuse"] = {
1233470,
1233482,
1233953,
1235862,
1237844,
},
["Déchirure et taillade"] = {
1233471,
1233472,
1233474,
1233485,
1269413,
1311778,
},
["Locus-Walker Gives [DNT]"] = {
1233473,
},
["Rune de sang"] = {
1233480,
1233572,
},
["[DNT] Arcane Essence Visual"] = {
1233488,
},
["[DNT] Void Essence Visual"] = {
1233489,
},
["[DNT] Spirit Essence Visual"] = {
1233490,
},
["Kobold Child - Mount Spell"] = {
1233495,
},
["Housing - Carry Crate"] = {
1233496,
},
["Pâte de souris"] = {
1233499,
},
["K’arroc ombreux"] = {
1233511,
},
["Vol-au-vent k’arroc"] = {
1233516,
},
["K’arroc lavande"] = {
1233518,
},
["[DNT] Cosmetic Relic Aura"] = {
1233522,
},
["[DNT] Relic Channel"] = {
1233524,
},
["Dissolution du sacré"] = {
1233527,
1233824,
1278134,
},
["Création d’équipement essentiel"] = {
1233528,
},
["Masques sans-visage"] = {
1233529,
1234356,
},
["Nerubian Child - Mount Spell"] = {
1233530,
1234581,
},
["[DNT] Cancel Lothraxion"] = {
1233531,
1233532,
},
["Défense déchirante"] = {
1233535,
},
["[DNT] Cancel Alleria"] = {
1233536,
1233537,
},
["Invocation de tapis"] = {
1233538,
},
["[DNT] Cancel Arator"] = {
1233540,
1233541,
},
["Le Geleur d’Ossements"] = {
1233542,
},
["Invocation du tapis à histoires"] = {
1233544,
},
["Rampant du Vide rubis"] = {
1233546,
},
["Rampant du Vide acide"] = {
1233547,
},
["Ranger le tapis à histoires"] = {
1233548,
},
["Prisme néantin inflexible"] = {
1233553,
1233556,
1239674,
},
["Vol de provisions"] = {
1233555,
},
["Densité"] = {
1233557,
},
["Barry le Bleu"] = {
1233559,
},
["Ardospine curieuse"] = {
1233561,
},
["[DNT] Cosmetic Fog"] = {
1233565,
1235240,
},
["Tenue d’inquisition inhabituelle"] = {
1233568,
},
["[DNT] 12.0 - Housing - NI - Friend of the Grummles - Global Credit"] = {
1233574,
},
["Traitement du bois"] = {
1233580,
},
["[DNT] Cancel Endeavor Auras"] = {
1233581,
},
["Cosmetic - ZZZ above head"] = {
1233597,
},
["[DNT] Meta Takeoff"] = {
1233598,
1233599,
1234315,
},
["Flèche de frappe-argent"] = {
1233602,
1233617,
1233649,
1235356,
1257540,
1257544,
1257574,
1257575,
1259870,
1259872,
1278954,
},
["Audience du moment de l’histoire"] = {
1233604,
},
["Création d’une zone à histoires"] = {
1233611,
},
["Échange de baies"] = {
1233612,
},
["Étreinte de Xe’ra"] = {
1233613,
1233616,
1253136,
},
["Cosmetic - Sleep Zzz - Breath - (JKM)"] = {
1233626,
},
["[DNT] Missile Test"] = {
1233634,
},
["Apparition de bois"] = {
1233635,
1233638,
},
["Téléportation au foyer"] = {
1233637,
},
["Soupe aux champignons savoureux"] = {
1233641,
},
["Prisme du Néant"] = {
1233657,
},
["[DNT] Ping Carrion Consumptors"] = {
1233664,
},
["Ping Alleria Hold Portal Open [DNT]"] = {
1233665,
},
["Wall Visual Stalker 6 Visual"] = {
1233667,
1233676,
},
["[DNT] Void Portal Teleport"] = {
1233668,
},
["Wall Visual Stalker 7 Visual"] = {
1233669,
},
["Wall Visual Stalker 8 Visual"] = {
1233671,
},
["Wall Visual Stalker 9 Visual"] = {
1233673,
},
["Wall Visual Stalker 10 Visual"] = {
1233675,
},
["[DNT] Generic - Cosmetic Blue Circle"] = {
1233677,
1251323,
},
["[DNT] Collect Ritual"] = {
1233680,
1233681,
},
["[DNT] Drop it!!"] = {
1233682,
},
["[DNT] Ping Dead Voidwalker for Dissolve"] = {
1233683,
},
["Tenue légendaire"] = {
1233686,
},
["Tenue rare"] = {
1233687,
},
["[DNT] Collector Channel"] = {
1233688,
},
["Résidu d’argent"] = {
1233689,
1235013,
1235014,
1235015,
1239647,
},
["11.2 Delves - Fungarians01 - V04 - Power Pylon: Summon Collision (Hufton)"] = {
1233692,
},
["Escorte Nadia."] = {
1233697,
},
["Invocation de Nadia"] = {
1233698,
},
["Ombres malveillantes"] = {
1233773,
},
["Disque éternel de Naran"] = {
1233775,
1233783,
1234283,
},
["[DNT] Cosmetic - Sleeping Frog"] = {
1233776,
},
["Ténèbres résonnantes"] = {
1233778,
1239279,
1243870,
1281706,
1281707,
},
["Œil attentif de Nadia"] = {
1233779,
},
["Wall Visual Stalker 6 Beam"] = {
1233780,
},
["Ping de Nadia pour vous soigner"] = {
1233781,
},
["[DNT] Cancel SAW"] = {
1233785,
},
["Terrain glacé"] = {
1233786,
},
["Main obscure"] = {
1233787,
1233789,
1233790,
},
["Peur !"] = {
1233788,
},
["Wall Visual Stalker 7 Beam"] = {
1233796,
},
["Arc éthérien phasé"] = {
1233800,
1233803,
1233807,
1235082,
},
["Wall Visual Stalker 8 Beam"] = {
1233801,
},
["Wall Visual Stalker 9 Beam"] = {
1233802,
},
["Wall Visual Stalker 10 Beam"] = {
1233804,
},
["Piège un lynx"] = {
1233806,
1233821,
},
["Bénédiction de Naran"] = {
1233808,
},
["Vestiges du Vide"] = {
1233825,
1242553,
},
["Marche de la faille"] = {
1233833,
1233843,
1248003,
1248004,
},
["[DNT] Override Name: Ravenous Predator"] = {
1233836,
},
["Repeatable Event - Dastardly Duos - Toy - Banner - In Dome - Threat"] = {
1233838,
},
["Void Beam to Ward Focus [DNT]"] = {
1233845,
},
["11.2 Delves - Fungarians01 - V04 - Scenario: Set Step (Hufton)"] = {
1233856,
},
["[DNT] Burning Spectator"] = {
1233858,
},
["[DNT] Summon Legion Portal"] = {
1233859,
},
["Couronne de néant"] = {
1233865,
1233867,
1233887,
1238183,
1242567,
},
["Ping de Nadia pour lancer Chute lente"] = {
1233874,
},
["Wind Visual"] = {
1233875,
},
["Porte d’éther liée au mana"] = {
1234526,
1234692,
},
["12.0 Max Campagn - Ch 1 - Q07 - COSMETIC - Void Ambiance"] = {
1233879,
},
["Ping de Nadia au point d’arrivée proche d’Alleria"] = {
1233885,
},
["DNT 11.1.5 Repeatable Event - Dastardly Duos - Area POI - Set Widget"] = {
1233888,
},
["Wall Visual Stalker Enrage Visual"] = {
1233891,
},
["Wall Visual Stalker Enrage Beam"] = {
1233893,
},
["État défensif"] = {
1233902,
1233957,
},
["À l’abri"] = {
1233904,
},
["[DNT] Override Name: Training Dummy + Chained"] = {
1233907,
},
["12.0 Max Campaign - Q09 - Alleria Confronts Turalyon (ACT) - Placeholder Scrolling Text TLS [DNT]"] = {
1233910,
},
["[DNT] Equip Artifact"] = {
1233913,
1245110,
1265482,
},
["Dérapage"] = {
1233916,
},
["[DNT] Remix Artifact Weapon"] = {
1233922,
1250213,
},
["Cascade cramoisie de Lana’thel"] = {
1233925,
},
["Vide enragé"] = {
1233931,
1233941,
},
["Du futur"] = {
1233932,
},
["Ping de l’Elfe du Vide libre"] = {
1233944,
},
["[DNT] Penumbral Attendant"] = {
1233950,
},
["Void Beam - Between Wards 3 and Focus [DNT]"] = {
1233952,
},
["Void Beam - Between Focus and Ward 1 [DNT]"] = {
1233954,
},
["[DNT] Where we're going, we don't need plot"] = {
1233963,
},
["Bandaging Ping (DNT)"] = {
1233966,
},
["Alimentation périodique"] = {
1233969,
},
["Cosmetic - ZZZ with Delay"] = {
1233973,
},
["Cover {DNT}"] = {
1233974,
},
["Cosmetic - Eat Meat Breakable"] = {
1233976,
1233977,
},
["Frappe des Flots noirs"] = {
1233980,
},
["Ping de la chair à canon éthérienne"] = {
1233985,
},
["Lame sombre"] = {
1233992,
},
["[DNT]Fall Damage Reduction Aura"] = {
1233994,
},
["Rugissement du lynx"] = {
1233995,
},
["Tenir un outil de minage"] = {
1234001,
},
["Vent de l’aigle"] = {
1234004,
},
["Bélier sacré"] = {
1234010,
},
["WA Carry Hay (Upper Body Anim Kit)"] = {
1234013,
},
["[DNT] Coin"] = {
1234017,
1248481,
1273125,
1317324,
1328246,
1328688,
},
["Heurt de brise-terre"] = {
1234021,
1235123,
1253268,
1270428,
},
["Environment Test"] = {
1234023,
},
["Portail : retour à Dalaran"] = {
1234038,
},
["DNT Repeatable Event - Dastardly Duos - Firework Tank (Pyro Machine) Death"] = {
1234043,
},
["[DNT] Beam Origin"] = {
1234045,
},
["Tremblement d’ombre"] = {
1234053,
1234054,
},
["Revitalisation de mana"] = {
1234059,
1234311,
},
["Frappe bibine"] = {
1234060,
},
["Invocation orgeuse"] = {
1234064,
1234065,
},
["Tas d’os"] = {
1234068,
1276319,
1276357,
1276498,
1276502,
1276504,
1276506,
1276510,
1278748,
1278749,
1278994,
},
["Tas de viande"] = {
1234070,
},
["Couverture de mascotte amadouée"] = {
1234072,
},
["Amadoue"] = {
1234073,
},
["Coax Pet Ping (DNT)"] = {
1234075,
1234080,
},
["[DNT] 12.0 - Housing - NI - Kun-Lai - Teleport (RPS)"] = {
1234076,
},
["Give Keystone [DNT]"] = {
1234088,
1255973,
},
["[DNT] Cancel Auras + Cancel Convos"] = {
1234092,
},
["[DNT] [AUTOGEN] Add Decor 1118 To Storage"] = {
1234093,
},
["Récupérer un tapis de Loch Modan en peau d’ours"] = {
1234094,
},
["[DNT] [AUTOGEN] Add Decor 1120 To Storage"] = {
1234095,
},
["[DNT] [AUTOGEN] Add Decor 1121 To Storage"] = {
1234096,
},
["Récupérer un banc robuste en bois"] = {
1234097,
},
["[DNT] [AUTOGEN] Add Decor 1123 To Storage"] = {
1234098,
},
["[DNT] Scrying Outline Effect"] = {
1234103,
},
["[DNT] Scrying Outline Target - Friendly"] = {
1234104,
},
["Transport de bougie amusante"] = {
1234107,
},
["Bougie amusante"] = {
1234108,
},
["[DNT] Scry Outline Hostile"] = {
1234111,
},
["[DNT] Scrying Outline Target - Hostile"] = {
1234112,
},
["Apparition de personnage guerrier worgen"] = {
1234115,
},
["Dôme de l’avant-garde (petit)"] = {
1234122,
},
["Invocations du Vide"] = {
1234124,
},
["Dôme de l’avant-garde (grand)"] = {
1234125,
},
["Achèvement de la collecte de raies de mana"] = {
1234190,
},
["Abandon de la collecte de raies de mana"] = {
1234191,
},
["Quitter la maison"] = {
1234193,
},
["Séparation"] = {
1234201,
},
["Tas de champignons"] = {
1234216,
},
["[DNT] Cosmetic Plant"] = {
1234218,
},
["Bomballe en pleine tête"] = {
1234219,
},
["[DNT] Summon Plants"] = {
1234221,
1234224,
},
["Apparition de personnage mage nain"] = {
1234222,
},
["Havresacs"] = {
1234223,
},
["Fournitures gâtées"] = {
1234233,
1234730,
1234734,
1234738,
1234843,
},
["Distorsion gravitationnelle"] = {
1234242,
},
["Gravité écrasante"] = {
1234243,
1234248,
},
["Inversion de la gravité"] = {
1234244,
1234249,
1234252,
1248483,
},
["Repeatable Event - Dastardly Duos - Animatronic - Gear Grabbed"] = {
1234245,
},
["Repeatable Event - Dastardly Duos - Animatronic - create gear"] = {
1234246,
},
["Repeatable Event - Dastardly Duos - Animatronic - lose gear"] = {
1234247,
},
["Bonus multi-boss"] = {
1234250,
},
["Maintien du portail"] = {
1234257,
1241593,
},
["Rituel sacrenuit"] = {
1234258,
1234259,
1234260,
1247803,
},
["Marqueur d’objectif"] = {
1234262,
1234302,
},
["Fragilité cosmique"] = {
1234266,
},
["Rassurement"] = {
1234267,
1251519,
},
["Levée d’illusion"] = {
1234272,
1248257,
},
["Mettre le cap sur Bel’ameth"] = {
1234276,
},
["[DNT] Artifact Weapon"] = {
1234277,
1263415,
},
["Présentation de l’arc"] = {
1234278,
1234280,
1234285,
1248263,
1248264,
},
["Offrande du Puits de lune"] = {
1234279,
1234288,
1248262,
},
["Présentation de Thas’alann"] = {
1234282,
},
["[DNT] Arena Phase Transition - Begin - Transition Blocker"] = {
1234284,
},
["Robustesse de Haut-Roc"] = {
1234286,
1234432,
1234433,
1234434,
1234435,
1234683,
},
["Invocation d’Impératus"] = {
1234289,
},
["Maintien d’Impératus"] = {
1234291,
},
["[DNT] Phase Transition - Pt 02c - Fog of War"] = {
1234294,
},
["11.2 Delves - Kobolds01 - V04 - Void Bubble: Pulse (Hufton)"] = {
1234295,
},
["11.2 Delves - Kobolds01 - V04 - Void Bubble: Spell Visual (Hufton)"] = {
1234296,
},
["Blaa"] = {
1234300,
},
["[DNT] 11.1.5 Repeatable Event - Dastardly Duos - Port relative"] = {
1234301,
},
["Faucon-dragon aile du Vide"] = {
1234303,
},
["Faucon-dragon aile de Lumière"] = {
1234305,
},
["Humeur réfractaire"] = {
1234308,
},
["Inspiration réfractaire"] = {
1234309,
},
["Déflagration photonique"] = {
1234310,
1234316,
1234324,
1234328,
1234579,
1235346,
},
["[DNT] Battlefield Portal Cosmetic"] = {
1234322,
},
["11.2 Delves - Kobolds01 - V04 - Void Bubble: Static (Hufton)"] = {
1234330,
},
["Éruption mentale"] = {
1234348,
},
["Inspiration arcanique"] = {
1234351,
1242146,
},
["Cicatrices singulières"] = {
1234357,
1234358,
1234359,
1234360,
1234361,
1241996,
1242022,
},
["Toucher de malveillance"] = {
1234362,
1234363,
1234364,
1234365,
1234366,
1242992,
1245385,
},
["Protection des arcanes"] = {
1234367,
1234368,
1234369,
1234370,
1234371,
1242202,
1242204,
1242205,
1242207,
1242209,
1296546,
1296948,
},
["Déferleur de tempête"] = {
1234372,
1234373,
1234374,
1234375,
1234376,
1241854,
1241867,
1241874,
1242524,
1242563,
1242627,
},
["Petit bois drogbar"] = {
1234377,
1234378,
1234379,
1234380,
1234381,
},
["Flamme de Valhallas"] = {
1234387,
1234388,
1234389,
1234390,
1234391,
},
["Mrrmgmrl Grmmlmglrg"] = {
1234407,
1234408,
1234409,
1234410,
1234411,
},
["Sortilèges instables"] = {
1234412,
1234413,
1234414,
1234415,
1234416,
1234774,
1234775,
},
["Âmes de la nuée"] = {
1234427,
1234428,
1234429,
1234430,
1234431,
1235159,
1235164,
1235209,
1241938,
1242102,
1256316,
},
["Éveil catastrophique"] = {
1234438,
},
["Cosmetic - EmoteTalkSubdued"] = {
1234523,
},
["[DNT] Arator Attack"] = {
1234528,
},
["Gueule cosmique"] = {
1234529,
1234533,
1234902,
},
["[DNT] Arator Shield"] = {
1234530,
},
["Énergisement"] = {
1234531,
1246554,
},
["Éthérisation"] = {
1234535,
},
["Bond du Vide"] = {
1234538,
1234555,
1248206,
1248207,
},
["Regard dimensionnel"] = {
1234539,
1234541,
1234543,
},
["Tormentor Presence [DNT]"] = {
1234544,
},
["Catastrophe brise-argent"] = {
1234546,
1234550,
1234551,
1235329,
1235332,
1235334,
1235342,
1235343,
1275797,
1275798,
},
["Piqûre de flammes"] = {
1234558,
},
["Barrage de frappe-argent"] = {
1234564,
1235553,
1235617,
1243981,
1243982,
1276210,
1276211,
},
["Dévoreur d’étoiles délié"] = {
1234573,
},
["Attaches"] = {
1234576,
1234577,
1234578,
},
["Soubrespoir"] = {
1234588,
},
["Tristeplumes"] = {
1234591,
},
["[DNT] Cancel DoD Stay a While"] = {
1234599,
},
["[DNT] [AUTOGEN] Add Decor 1135 To Storage"] = {
1234600,
},
["[DNT] [AUTOGEN] Add Decor 1136 To Storage"] = {
1234601,
},
["[DNT] [AUTOGEN] Add Decor 1137 To Storage"] = {
1234602,
},
["[DNT] [AUTOGEN] Add Decor 1138 To Storage"] = {
1234603,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_Bench01.m2 - DUPLICATE do not use"] = {
1234604,
},
["[DNT] [AUTOGEN] Add Decor 1140 To Storage"] = {
1234605,
},
["[DNT] [AUTOGEN] Add Decor 1141 To Storage"] = {
1234606,
},
["[DNT] [AUTOGEN] Add Decor 1142 To Storage"] = {
1234607,
},
["[DNT] [AUTOGEN] Add Decor 1143 To Storage"] = {
1234608,
},
["[DNT] [AUTOGEN] Add Decor 1144 To Storage"] = {
1234609,
},
["[DNT] [AUTOGEN] Add Decor 1145 To Storage"] = {
1234610,
},
["[DNT] [AUTOGEN] Add Decor 1146 To Storage"] = {
1234611,
},
["[DNT] [AUTOGEN] Add Decor 1147 To Storage"] = {
1234612,
},
["[DNT] [AUTOGEN] Add Decor 1148 To Storage"] = {
1234613,
},
["[DNT] [AUTOGEN] Add Decor 1149 To Storage"] = {
1234614,
},
["[DNT] [AUTOGEN] Add Decor 1150 To Storage"] = {
1234615,
},
["[DNT] [AUTOGEN] Add Decor 1151 To Storage"] = {
1234616,
},
["[DNT] [AUTOGEN] Add Decor 1152 To Storage"] = {
1234617,
},
["[DNT] [AUTOGEN] Add Decor 1153 To Storage"] = {
1234619,
},
["[DNT] [AUTOGEN] Add Decor 1154 To Storage"] = {
1234620,
},
["Récupérer un râtelier d’armes ouvragé sur pied"] = {
1234621,
},
["[DNT] [AUTOGEN] Add Decor 1156 To Storage"] = {
1234622,
},
["Récupérer une chaise robuste haranir"] = {
1234623,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Furniture_Chair01_SitMedium.m2"] = {
1234624,
},
["[DNT] [AUTOGEN] Add Decor 1159 To Storage"] = {
1234625,
},
["[DNT] [AUTOGEN] Add Decor 1160 To Storage"] = {
1234626,
},
["[DNT] [AUTOGEN] Add Decor 1161 To Storage"] = {
1234627,
},
["[DNT] [AUTOGEN] Add Decor 1162 To Storage"] = {
1234628,
},
["[DNT] [AUTOGEN] Add Decor 1163 To Storage"] = {
1234629,
},
["[DNT] [AUTOGEN] Add Decor 1164 To Storage"] = {
1234630,
},
["[DNT] [AUTOGEN] Add Decor 1165 To Storage"] = {
1234631,
},
["[DNT] [AUTOGEN] Add Decor 1166 To Storage"] = {
1234632,
},
["[DNT] [AUTOGEN] Add Decor 1167 To Storage"] = {
1234633,
},
["Récupérer un tapis de Dazar’alor rouge"] = {
1234634,
},
["[DNT] [AUTOGEN] Add Decor 1169 To Storage"] = {
1234635,
},
["[DNT] [AUTOGEN] Add Decor 1170 To Storage"] = {
1234636,
},
["[DNT] [AUTOGEN] Add Decor 1171 To Storage"] = {
1234637,
},
["[DNT] [AUTOGEN] Add Decor 1172 To Storage"] = {
1234638,
},
["Récupérer une lanterne des Chants éternels ornée de gemmes"] = {
1234639,
},
["[DNT] [AUTOGEN] Add Decor 1174 To Storage"] = {
1234640,
},
["[DNT] [AUTOGEN] Add Decor 1175 To Storage"] = {
1234641,
},
["[DNT] [AUTOGEN] Add Decor 1176 To Storage"] = {
1234642,
},
["[DNT] [AUTOGEN] Add Decor 1177 To Storage"] = {
1234643,
},
["[DNT] [AUTOGEN] Add Decor 1178 To Storage"] = {
1234644,
},
["[DNT] [AUTOGEN] Add Decor 1179 To Storage"] = {
1234645,
},
["Récupérer un tapis de Dazar’alor bleu"] = {
1234646,
},
["[DNT] [AUTOGEN] Add Decor 1181 To Storage"] = {
1234647,
},
["[DNT] [AUTOGEN] Add Decor 1182 To Storage"] = {
1234648,
},
["[DNT] [AUTOGEN] Add Decor 1183 To Storage"] = {
1234649,
},
["[DNT] [AUTOGEN] Add Decor 1184 To Storage"] = {
1234650,
},
["[DNT] [AUTOGEN] Add Decor 1185 To Storage"] = {
1234651,
},
["[DNT] [AUTOGEN] Add Decor 1186 To Storage"] = {
1234652,
},
["[DNT] [AUTOGEN] Add Decor 1187 To Storage"] = {
1234653,
},
["[DNT] [AUTOGEN] Add Decor 1188 To Storage"] = {
1234654,
},
["[DNT] [AUTOGEN] Add Decor 1189 To Storage"] = {
1234655,
},
["[DNT] [AUTOGEN] Add Decor 1190 To Storage"] = {
1234656,
},
["[DNT] [AUTOGEN] Add Decor 1191 To Storage"] = {
1234657,
},
["[DNT] [AUTOGEN] Add Decor 1192 To Storage"] = {
1234658,
},
["[DNT] [AUTOGEN] Add Decor 1193 To Storage"] = {
1234659,
},
["[DNT] [AUTOGEN] Add Decor 1194 To Storage"] = {
1234660,
},
["[DNT] [AUTOGEN] Add Decor 1195 To Storage"] = {
1234661,
},
["[DNT] [AUTOGEN] Add Decor 1196 To Storage"] = {
1234662,
},
["Récupérer un râtelier d’armes zandalari"] = {
1234663,
},
["[DNT] [AUTOGEN] Add Decor 1198 To Storage"] = {
1234664,
},
["[DNT] [AUTOGEN] Add Decor 1199 To Storage"] = {
1234665,
},
["[DNT] [AUTOGEN] Add Decor 1200 To Storage"] = {
1234666,
},
["[DNT] [AUTOGEN] Add Decor 1201 To Storage"] = {
1234667,
},
["[DNT] [AUTOGEN] Add Decor 1202 To Storage"] = {
1234668,
},
["[DNT] [AUTOGEN] Add Decor 1203 To Storage"] = {
1234669,
},
["[DNT] Reset Relics"] = {
1234670,
},
["[DNT] [AUTOGEN] Add Decor 1204 To Storage"] = {
1234672,
},
["[DNT] [AUTOGEN] Add Decor 1205 To Storage"] = {
1234673,
},
["Pylône d’attaque éthérien"] = {
1234674,
1235599,
},
["[DNT] Alleria + Lothraxion Arrive - Conditional Event"] = {
1234676,
},
["Pylône de défense éthérien"] = {
1234678,
1238119,
},
["Brewgarden - Cooking vehicle - Brew [DNT]"] = {
1234679,
1240479,
},
["Brewgarden - Cooking aura - Brew [DNT]"] = {
1234680,
1240480,
},
["Rugissement dévorant"] = {
1234681,
1235118,
},
["Fragments de cristal de reshii"] = {
1234687,
},
["Lance ombrelien"] = {
1234688,
1234705,
1234777,
1234786,
1237877,
},
["Harmonisation de reshii"] = {
1234690,
},
["Boss Root [DNT]"] = {
1234693,
},
["Broyeur à grains"] = {
1234697,
1240481,
},
["Cieux hostiles"] = {
1234707,
1320787,
},
["Lutte des Ren’dorei"] = {
1234710,
},
["Purifier la chambre"] = {
1234713,
1234733,
1235510,
},
["Antenne astrale"] = {
1234714,
1239640,
1239641,
},
["Emplacement de relique de givre vide"] = {
1234716,
},
["No Stealth"] = {
1234721,
},
["Heurtoir primordial"] = {
1234729,
},
["Osmose du Vide"] = {
1234735,
},
["En poste sur une baliste"] = {
1234739,
1237386,
1238884,
1238885,
},
["Champignon gâté"] = {
1234740,
1245569,
},
["Tir de carreau de bois clair"] = {
1234742,
1277655,
1277765,
},
["Apparition de panier à poissons"] = {
1234748,
},
["Heurtoir de roche mère"] = {
1234753,
1234773,
1234778,
},
["Boss Body Connection [DNT]"] = {
1234757,
},
["[DNT] Screenshake and Kill Credit"] = {
1234764,
},
["Spécialisation d’armure"] = {
1234769,
},
["Impact de Lame-de-Fond"] = {
1234771,
1234783,
1234787,
},
["Froide revanche"] = {
1234772,
},
["[DNT] Teleport To Ethereal"] = {
1234776,
},
["Annulation de tous les boutons d’action supplémentaire par grade"] = {
1234779,
},
["[DNT] Phase Transition - Pt 00 - Cover"] = {
1234781,
},
["Terreau fertile"] = {
1234782,
1234802,
1253657,
1253669,
},
["Start Trail 01 (DNT)"] = {
1234784,
1305205,
},
["Renforcer la barrière"] = {
1234788,
},
["[DNT] Phase Transition - Pt 01 - Stun + Sanctuary"] = {
1234789,
},
["Surmonter l’adversité"] = {
1234791,
},
["[DNT] Phase Transition - Pt 02a - Screen Fade + Teleport"] = {
1234794,
},
["[DNT] summon grain"] = {
1234795,
1240482,
},
["Start Talking Head Convo [DNT]"] = {
1234797,
1235021,
1235276,
1235427,
1235660,
1235990,
1236757,
1247599,
1261422,
1261429,
1261437,
},
["[DNT] Phase Transition - Pt 02b - Teleport"] = {
1234798,
},
["[DNT] Phase Transition - Pt 03a - Maintain Vehicle Summon"] = {
1234799,
},
["[DNT] Phase Transition - Pt 03b - Vehicle Summon"] = {
1234801,
},
["Courroux du marais"] = {
1234810,
},
["Rampant du Vide vicieux"] = {
1234820,
1234821,
},
["Ixthal l’Observilleau"] = {
1234822,
},
["Follow Trail 02 (DNT)"] = {
1234828,
},
["Cancel Scene 02 (DNT)"] = {
1234829,
},
["[DNT] Salhadaar Random Lines"] = {
1234830,
},
["Housing - Carry Fish Basket"] = {
1234832,
},
["Follow Trail 03 (DNT)"] = {
1234837,
},
["Cancel Scene 03 (DNT)"] = {
1234838,
},
["[DNT] Warp Stalker Clone"] = {
1234844,
},
["Célérité de sème-lumière"] = {
1234850,
1234851,
1234858,
1235373,
1235542,
1235546,
},
["Siphon gravitationnel"] = {
1234853,
1234919,
1234920,
1234923,
},
["Aura insidieuse"] = {
1234855,
1250695,
},
["Destrier glaçant de la banshee"] = {
1234859,
},
["Lumière de retour"] = {
1234861,
},
["Contrôle du Vide"] = {
1234867,
1234868,
1234869,
1287503,
},
["Motivation de mana"] = {
1234871,
},
["[DNT] [AUTOGEN] Add Decor 1216 To Storage"] = {
1234873,
},
["[DNT] [AUTOGEN] Add Decor 1217 To Storage"] = {
1234874,
},
["[DNT] [AUTOGEN] Add Decor 1218 To Storage"] = {
1234875,
},
["[DNT] [AUTOGEN] Add Decor 1219 To Storage"] = {
1234876,
},
["[DNT] [AUTOGEN] Add Decor 1220 To Storage"] = {
1234877,
},
["[DNT] [AUTOGEN] Add Decor 1221 To Storage"] = {
1234878,
},
["[DNT] [AUTOGEN] Add Decor 1222 To Storage"] = {
1234879,
},
["[DNT] [AUTOGEN] Add Decor 1223 To Storage"] = {
1234880,
},
["[DNT] [AUTOGEN] Add Decor 1224 To Storage"] = {
1234881,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Structure_Fountain01.m2 - DUPLICATE do not use"] = {
1234882,
},
["[DNT] [AUTOGEN] Add Decor 1226 To Storage"] = {
1234883,
},
["[DNT] [AUTOGEN] Add Decor 1227 To Storage"] = {
1234884,
},
["[DNT] [AUTOGEN] Add Decor 1228 To Storage"] = {
1234885,
},
["[DNT] [AUTOGEN] Add Decor 1229 To Storage"] = {
1234886,
},
["[DNT] [AUTOGEN] Add Decor 1230 To Storage"] = {
1234887,
},
["Charge éclatante"] = {
1234888,
1234889,
1234890,
1234917,
1234924,
},
["Effondrement du nexus"] = {
1234906,
},
["Fissuration dimensionnelle"] = {
1234907,
},
["[DNT] Traits Changed"] = {
1234909,
},
["[DNT] Phase Transition - Alleria - Jump Charge"] = {
1234911,
},
["Emplacement de relique gangrenée vide"] = {
1234912,
},
["Emplacement de relique de fer vide"] = {
1234913,
},
["Emplacement de relique de feu vide"] = {
1234914,
},
["[DNT] Phase Transition Bunny Cosmetiic"] = {
1234916,
},
["Le Vide : création"] = {
1234921,
1234925,
},
["Mandat"] = {
1234922,
},
["[DNT]Grain Smash Aura Stacks"] = {
1234926,
1240476,
},
["Brewgarden - Cooking vehicle - Brew - Stove [DNT]"] = {
1234928,
1240475,
},
["Brewgarden - Cooking aura - Brew - Stove [DNT]"] = {
1234929,
1240474,
},
["[DNT] [AUTOGEN] Add Decor 1231 To Storage"] = {
1234930,
},
["[DNT] [AUTOGEN] Add Decor 1232 To Storage"] = {
1234931,
},
["[DNT] [AUTOGEN] Add Decor 1233 To Storage"] = {
1234932,
},
["[DNT] [AUTOGEN] Add Decor 1234 To Storage"] = {
1234933,
},
["[DNT] [AUTOGEN] Add Decor 1235 To Storage"] = {
1234934,
},
["[DNT] [AUTOGEN] Add Decor 1236 To Storage"] = {
1234935,
},
["Contrôle de la température"] = {
1234938,
1240468,
},
["Gavage d’essence"] = {
1234939,
},
["Stove - Red [DNT]"] = {
1234943,
1240469,
},
["Stove - Yellow [DNT]"] = {
1234944,
1240470,
},
["Stove - Green [DNT]"] = {
1234945,
1240471,
},
["Présence putride"] = {
1234947,
},
["Stove - Neutral / off [DNT]"] = {
1234950,
1240472,
},
["[DNT] I'm a Leader"] = {
1234953,
},
["[DNT] Arator Anim Replacement"] = {
1234956,
},
["[DNT] Arcane Javelin"] = {
1234966,
},
["Amélioration éthérée"] = {
1234969,
},
["Cancel Unfriendly Skies [DNT]"] = {
1234970,
},
["Grrloc grandiose"] = {
1234971,
},
["[DNT] Work"] = {
1234974,
},
["[DNT] Run In Progress"] = {
1234982,
},
["[DNT] Summon Followers - Tourist (default)"] = {
1234986,
},
["Noyau du Vide adamantin"] = {
1234996,
1239221,
1239233,
1239234,
},
["Bind"] = {
1235008,
},
["[DNT] Legion Remix Start"] = {
1235009,
},
["Ajouter un peu de houblon"] = {
1235019,
1240484,
},
["[DNT] End Run"] = {
1235025,
1315703,
},
["Cosmetic Portal Back Piece [DNT]"] = {
1235036,
},
["Mesures ingénieuses"] = {
1235037,
1235065,
1235066,
1235067,
1235072,
1235075,
1235076,
1253185,
1253193,
1253194,
},
["Main droite rouge"] = {
1235038,
},
["[DNT] Return to Sagehold"] = {
1235039,
},
["Leave NPE Confirm (DNT)"] = {
1235040,
},
["Play Movie, Load (DNT)"] = {
1235041,
1235059,
1238030,
1238031,
},
["Posture inflexible"] = {
1235047,
},
["Complete Q08 (DNT)"] = {
1235051,
},
["Lame enduite d’anima"] = {
1235055,
},
["Armure entachée d’anima"] = {
1235060,
},
["[DNT] Shatter Fates"] = {
1235069,
},
["Naval"] = {
1235081,
},
["[DNT] Ability Cover"] = {
1235098,
},
["Profusion de fournitures"] = {
1235105,
},
["[DNT]Soulfire Convergence"] = {
1235112,
1245008,
},
["Envol de reshii"] = {
1235114,
1238981,
1238982,
},
["Beuglement généreux"] = {
1235125,
1235127,
},
["Heurt de pics d’os"] = {
1235129,
1235192,
},
["Éclats du Vide"] = {
1235130,
1235136,
},
["Séisme racinaire"] = {
1235131,
1235135,
1235142,
},
["Éruption de racines"] = {
1235134,
},
["Massue de guerre"] = {
1235144,
1235177,
1235199,
1276514,
},
["[DNT] [AUTOGEN] Add Decor 1241 To Storage"] = {
1235145,
},
["[DNT] [AUTOGEN] Add Decor 1242 To Storage"] = {
1235146,
},
["[DNT] [AUTOGEN] Add Decor 1243 To Storage"] = {
1235147,
},
["[DNT] [AUTOGEN] Add Decor 1244 To Storage"] = {
1235148,
},
["Manipulation de l’oubli"] = {
1235149,
},
["Glasses Test [DNT]"] = {
1235160,
},
["Start Conversation: Ch 2 Q01 Innkeeper [DNT]"] = {
1235166,
},
["Invocation de crabe des racines"] = {
1235168,
},
["1237974"] = {
1235169,
},
["Bénédiction de Jan’alai"] = {
1235170,
1235186,
1235508,
},
["Croissance ancienne"] = {
1235171,
1235175,
},
["[DNT] Light Barrier Aura"] = {
1235174,
},
["État éthéré"] = {
1235176,
},
["Abandon du véhicule (0,3 s)"] = {
1235184,
},
["<DNT> Fire Particles"] = {
1235185,
},
["Assimilation de mana"] = {
1235189,
1235191,
1235222,
1235223,
1235233,
1235235,
1247156,
},
["Tracking Aura - Participating In Scenario [DNT]"] = {
1235194,
1240297,
},
["[DNT] Ethereal Sparks"] = {
1235195,
},
["Récupérer un tapis de sol elfe circulaire"] = {
1235196,
},
["Récupérer un tapis de sol elfe rectangulaire"] = {
1235197,
},
["[DNT] [AUTOGEN] Add Decor 1247 To Storage"] = {
1235198,
},
["Comète du Vide"] = {
1235200,
1235201,
1235202,
1249141,
1270866,
1270868,
1270869,
},
["Connexion ténébreuse"] = {
1235211,
},
["[DNT] Warping Wise Teleport"] = {
1235215,
1251219,
1251220,
1251221,
1251222,
1251223,
1251224,
1251225,
1251226,
1251227,
},
["Étreinte de la lieuse d’âmes"] = {
1235218,
1235425,
1235633,
},
["[DNT] Landing Slowfall"] = {
1235220,
},
["Filament d’anomalie"] = {
1235221,
1235238,
1235239,
1235485,
},
["Marque d’ire incessante"] = {
1235225,
1235946,
},
["Invocation d’une anomalie de pêche"] = {
1235228,
},
["Dissolution du Vide cosmique dans"] = {
1235229,
},
["Pack d’aventure surprise de Khaz Algar"] = {
1235243,
},
["Start Conversation: Q02 Quest Accept [DNT]"] = {
1235247,
},
["<DNT> Target of Halazzi"] = {
1235248,
1235588,
},
["Frappe de lynx"] = {
1235250,
},
["Ruée de phase"] = {
1235256,
1235259,
1235260,
1235267,
1235268,
1235269,
1235281,
},
["Ensemble : costume prophétique de grand maître"] = {
1235265,
},
["Cris d’un ciel oublié"] = {
1235272,
},
["[DNT] Falling"] = {
1235274,
1235275,
1320228,
},
["Ensemble : costume de grand maître profond"] = {
1235277,
},
["Ensemble : costume de grand maître royal"] = {
1235280,
},
["Ensemble : costume de grand maître fumé"] = {
1235282,
},
["Cancel All Scenario Auras [DNT]"] = {
1235285,
},
["[DNT] [AUTOGEN] Add Decor 1251 To Storage"] = {
1235287,
},
["Récupérer un moulin à eau tauren"] = {
1235288,
},
["[DNT] Frayed Thread Burst"] = {
1235289,
},
["Simulacre d’artisanat"] = {
1235290,
},
["Bag of Brewfest Merchandise [PH]"] = {
1235292,
1235293,
1235294,
1266436,
1266437,
1266438,
},
["[DNT] Void Portal"] = {
1235295,
1237041,
1239565,
},
["Épines drust"] = {
1235297,
1235298,
1242781,
1242791,
},
["Purgation de Dalaran"] = {
1235300,
},
["Poids de la culpabilité"] = {
1235301,
1269937,
},
["Porte ombreuse"] = {
1235302,
1235463,
1235466,
1235467,
},
["Étreinte de la messagère"] = {
1235303,
1235468,
1243348,
},
["Servir la soupe"] = {
1235314,
1240306,
},
["Servir le bretzel"] = {
1235315,
1235668,
1240303,
1240545,
},
["Cette personne veut une soupe"] = {
1235319,
1240308,
},
["Cette personne veut un bretzel"] = {
1235323,
1235667,
1240309,
1240544,
},
["Hurlement de déconcentration"] = {
1235326,
},
["Floraison du Verseau"] = {
1235333,
},
["Phase Transition None"] = {
1235338,
},
["Hagar Stay Awhile Heard [DNT]"] = {
1235350,
},
["RP Chat Bubble on Hagar [DNT]"] = {
1235352,
},
["Cachet de la chasse cosmique"] = {
1235360,
},
["Bang de quête – carte de sélection de zone"] = {
1235365,
},
["Prison cosmique"] = {
1235370,
},
["Transport de fragment de Beladar"] = {
1235374,
},
["[DNT] Conditional Test"] = {
1235375,
},
["[DNT] Treasure Spawn"] = {
1235376,
1235377,
1269523,
1269524,
},
["Patience récompensée"] = {
1235378,
1269521,
},
["[DNT] Patiently Rewarded"] = {
1235380,
1269522,
},
["[DNT] Test Cancel"] = {
1235381,
},
["Fouet mystique de Naazindhri"] = {
1235387,
1239809,
1239810,
},
["Ethereal Seamless Transfer Screen Effect (DNT)"] = {
1235389,
1249575,
},
["Portée ombreuse"] = {
1235397,
},
["Images détachées"] = {
1235398,
},
["Bonhomme de neige en liesse"] = {
1235401,
},
["Piqûre d’os"] = {
1235405,
},
["Invocation de cadeau"] = {
1235406,
},
["Grâce de reshii"] = {
1235409,
1254904,
1254905,
1254906,
},
["Silkworm Phase Transition Trigger [DNT]"] = {
1235410,
},
["Placer l’étoile polaire"] = {
1235412,
},
["Invocation de cadeau espiègle"] = {
1235417,
},
["Silkworm Body Anim Override [DNT]"] = {
1235418,
},
["Puits de ténèbres"] = {
1235419,
},
["[DNT] [AUTOGEN] Add Decor 1255 To Storage"] = {
1235428,
},
["[DNT] [AUTOGEN] Add Decor 1256 To Storage"] = {
1235429,
},
["[DNT] [AUTOGEN] Add Decor 1257 To Storage"] = {
1235430,
},
["Récupérer une table rectangulaire de Terremine"] = {
1235431,
},
["[DNT] [AUTOGEN] Add Decor 1259 To Storage"] = {
1235432,
},
["[DNT] [AUTOGEN] Add Decor 1260 To Storage"] = {
1235433,
},
["[DNT] [AUTOGEN] Add Decor 1261 To Storage"] = {
1235434,
},
["[DNT] [AUTOGEN] Add Decor 1262 To Storage"] = {
1235435,
},
["[DNT] [AUTOGEN] Add Decor 1263 To Storage"] = {
1235436,
},
["[DNT] [AUTOGEN] Add Decor 1264 To Storage"] = {
1235437,
},
["[DNT] [AUTOGEN] Add Decor 1265 To Storage"] = {
1235438,
},
["[DNT] [AUTOGEN] Add Decor 1266 To Storage"] = {
1235439,
},
["Récupérer un bureau chic de tête de cartel"] = {
1235440,
},
["[DNT] [AUTOGEN] Add Decor 1268 To Storage"] = {
1235441,
},
["[DNT] [AUTOGEN] Add Decor 1269 To Storage"] = {
1235442,
},
["[DNT] [AUTOGEN] Add Decor 1270 To Storage"] = {
1235443,
},
["[DNT] [AUTOGEN] Add Decor 1271 To Storage"] = {
1235444,
},
["[DNT] [AUTOGEN] Add Decor 1272 To Storage"] = {
1235445,
},
["Récupérer un tapis à zhévrures"] = {
1235446,
},
["[DNT] [AUTOGEN] Add Decor 1274 To Storage"] = {
1235447,
},
["[DNT] [AUTOGEN] Add Decor 1275 To Storage"] = {
1235448,
},
["[DNT] [AUTOGEN] Add Decor 1276 To Storage"] = {
1235449,
},
["[DNT] [AUTOGEN] Add Decor 1277 To Storage"] = {
1235450,
},
["[DNT] [AUTOGEN] Add Decor 1278 To Storage"] = {
1235451,
},
["[DNT] [AUTOGEN] Add Decor 1279 To Storage"] = {
1235452,
},
["Récupérer un coffre renforcé en bois"] = {
1235453,
},
["Récupérer un tapis des Pitons-du-Tonnerre"] = {
1235454,
},
["Récupérer un tapis de la cime des Anciens"] = {
1235455,
},
["Récupérer des rideaux de Lune-d’Argent attachés à gauche"] = {
1235456,
},
["Récupérer des rideaux de Lune-d’Argent attachés à droite"] = {
1235457,
},
["Trigger for Liadrin Moment [DNT]"] = {
1235458,
},
["Trigger for Shandris Moment [DNT]"] = {
1235459,
},
["Trigger for Thalyssra Moment [DNT]"] = {
1235460,
},
["Trigger for Umbric Moment [DNT]"] = {
1235461,
},
["Void Beam to Arator + Umbric [DNT]"] = {
1235462,
},
["Déposer la bière"] = {
1235475,
1236298,
1240541,
1240543,
},
["Déposer la soupe"] = {
1235478,
1236295,
1240516,
1240518,
},
["Soupe"] = {
1235479,
1236296,
1240517,
1240519,
},
["[DNT] Dummy Aura - Soup Obtained"] = {
1235480,
1240305,
},
["[DNT] Dummy Aura - Pretzel Obtained"] = {
1235481,
1235669,
1240304,
1240547,
},
["Déposer le bretzel"] = {
1235482,
1236218,
1240520,
1240523,
},
["Bretzel"] = {
1235483,
1236219,
1240521,
1240522,
},
["Verroterie fleurie"] = {
1235484,
},
["Brewgarden Completed [DNT]"] = {
1235489,
1239873,
},
["Projection astrophysique"] = {
1235490,
1235491,
1237089,
1237097,
1237098,
},
["[DNT] Remix Intro Complete"] = {
1235495,
},
["Dissimulation dans un buisson"] = {
1235496,
},
["Nucléus omni-dévoreur"] = {
1235500,
1236691,
},
["Seamless Transfer (DNT)"] = {
1235501,
1235502,
},
["<DNT> Jan'alai visibility"] = {
1235505,
},
["Canopée impénétrable"] = {
1235509,
1265395,
},
["Aigle des neiges de Haut-Roc"] = {
1235513,
},
["[DNT] [AUTOGEN] Add Decor 1286 To Storage"] = {
1235515,
},
["Cuire la pâte"] = {
1235860,
1240504,
},
["[DNT] [AUTOGEN] Add Decor 1287 To Storage"] = {
1235516,
},
["[DNT] [AUTOGEN] Add Decor 1288 To Storage"] = {
1235517,
},
["[DNT] [AUTOGEN] Add Decor 1289 To Storage"] = {
1235518,
},
["[DNT] [AUTOGEN] Add Decor 1290 To Storage"] = {
1235519,
},
["[DNT] [AUTOGEN] Add Decor 1291 To Storage"] = {
1235520,
},
["Récupérer un moulin à vent tauren"] = {
1235521,
},
["[DNT] [AUTOGEN] Add Decor 1293 To Storage"] = {
1235522,
},
["[DNT] [AUTOGEN] Add Decor 1294 To Storage"] = {
1235523,
},
["[DNT] [AUTOGEN] Add Decor 1295 To Storage"] = {
1235524,
},
["[DNT] [AUTOGEN] Add Decor 1296 To Storage"] = {
1235525,
},
["[DNT] [AUTOGEN] Add Decor 1297 To Storage"] = {
1235526,
},
["Marque de courroux"] = {
1235527,
},
["Ajouter du houblon"] = {
1235528,
1235540,
1235547,
1240483,
1240488,
1240493,
},
["Arrêter d’ajouter du houblon"] = {
1235532,
1240486,
},
["[DNT] Devour Broker"] = {
1235533,
1235558,
1235559,
},
["Stacks of Hops [DNT]"] = {
1235534,
1240485,
},
["Modulation phasique"] = {
1235535,
1235578,
1235580,
1246807,
1249482,
1249679,
},
["Ajustement phasique"] = {
1235541,
1235543,
1235573,
1235575,
1246329,
},
["Tourment glacial"] = {
1235548,
1235549,
},
["Projecteur perfide"] = {
1235557,
1235566,
1244444,
1244636,
},
["Select Chip [DNT]"] = {
1235560,
},
["Select Candy [DNT]"] = {
1235561,
},
["Reset Selection [DNT]"] = {
1235562,
},
["Faisceau lumiflore"] = {
1235564,
1235574,
1235577,
},
["Phase Conduit - Phase"] = {
1235569,
},
["Portail vers le quartier de logis de la Horde"] = {
1235590,
1288632,
},
["Portail vers le quartier de logis de l’Alliance"] = {
1235595,
1288631,
},
["Bénédiction d’Akil’zon"] = {
1235600,
1235602,
1235605,
},
["Transition phasique"] = {
1235601,
},
["Trigger for Lor'themar Moment [DNT]"] = {
1235603,
},
["Canalisation de la puissance d’Akil’zon"] = {
1235609,
},
["[DNT] Broker Glow"] = {
1235612,
},
["Traque sans répit"] = {
1235614,
},
["Trait de Lumière"] = {
1235616,
1238063,
1263697,
},
["Canalisation de la puissance d’Halazzi"] = {
1235618,
},
["Canalisation de la puissance de Jan’alai"] = {
1235619,
},
["Éruption de singularité"] = {
1235622,
1235624,
1235631,
},
["Ouragan déchaîné"] = {
1235623,
1235625,
1235635,
1235638,
1235641,
1270809,
1296649,
},
["Œil noir"] = {
1235630,
1236654,
},
["Cosmetic Boxes [DNT]"] = {
1235637,
1235661,
1236665,
},
["[DNT] 11.2 - Dungeon - Eco Dome Al'dani - Sound Squisher"] = {
1235639,
},
["Lame-épine"] = {
1235640,
1235642,
1235865,
1238066,
1238071,
1238076,
1261276,
1261301,
},
["[DNT] [AUTOGEN] Add Decor 1307 To Storage"] = {
1235647,
},
["[DNT] [AUTOGEN] Add Decor 1308 To Storage"] = {
1235648,
},
["[DNT] [AUTOGEN] Add Decor 1309 To Storage"] = {
1235649,
},
["[DNT] [AUTOGEN] Add Decor 1310 To Storage"] = {
1235650,
},
["[DNT] [AUTOGEN] Add Decor 1311 To Storage"] = {
1235651,
},
["[DNT] [AUTOGEN] Add Decor 1312 To Storage"] = {
1235652,
},
["[DNT] [AUTOGEN] Add Decor 1313 To Storage"] = {
1235653,
},
["[DNT] [AUTOGEN] Add Decor 1314 To Storage"] = {
1235654,
},
["[DNT] [AUTOGEN] Add Decor 1315 To Storage"] = {
1235655,
},
["Fanatisme aveuglant"] = {
1235659,
},
["[DNT] Guide"] = {
1235662,
},
["Alliance Wagon Decoration [DNT]"] = {
1235663,
},
["Lâcher le bretzel"] = {
1235671,
1236300,
1240546,
},
["Serving Tutorial - Plate Visual [DNT]"] = {
1235672,
},
["Monde brisé"] = {
1235674,
1236617,
1237080,
1238165,
1238303,
1242647,
1242650,
},
["[DNT] Space Weather"] = {
1235676,
},
["11.2 Delves - Kobolds01 - V04 - Void Bubble: Static, Large (Hufton)"] = {
1235679,
},
["Gloire de la chasse sans fin"] = {
1235683,
1235685,
},
["Présence des Domanaar"] = {
1235686,
1235691,
},
["[DNT] Dummy Aura - Pretzel Cooking Table"] = {
1235687,
1240502,
},
["Fatigue des Domanaar"] = {
1235688,
},
["Phase Diving - Tutorial - On Quest Accept - Event"] = {
1235690,
},
["Ensemble : collection ornée de plumes de l’archimage"] = {
1235693,
},
["[DNT] Ccsmetic Fire"] = {
1235695,
},
["Ensemble : collection ornée de plumes du prophète"] = {
1235696,
},
["Régler l’énergie sur 10 %"] = {
1235701,
},
["Charger une publicité"] = {
1235709,
},
["Pétrir la pâte"] = {
1235710,
1235846,
1240507,
},
["Arrêter de pétrir la pâte"] = {
1235711,
},
["[DNT] [AUTOGEN] Add Decor 1317 To Storage"] = {
1235712,
},
["[DNT] [AUTOGEN] Add Decor 1318 To Storage"] = {
1235713,
},
["[DNT] [AUTOGEN] Add Decor 1319 To Storage"] = {
1235714,
},
["[DNT] [AUTOGEN] Add Decor 1320 To Storage"] = {
1235715,
},
["[DNT] [AUTOGEN] Add Decor 1321 To Storage"] = {
1235716,
},
["[DNT] [AUTOGEN] Add Decor 1322 To Storage"] = {
1235717,
},
["[DNT] [AUTOGEN] Add Decor 1323 To Storage"] = {
1235718,
},
["[DNT] [AUTOGEN] Add Decor 1324 To Storage"] = {
1235719,
},
["[DNT] [AUTOGEN] Add Decor 1325 To Storage"] = {
1235720,
},
["[DNT] [AUTOGEN] Add Decor 1326 To Storage"] = {
1235721,
},
["La Vacuité"] = {
1235722,
1235746,
1235747,
},
["[DNT] [AUTOGEN] Add Decor 1327 To Storage"] = {
1235723,
},
["[DNT] [AUTOGEN] Add Decor 1328 To Storage"] = {
1235724,
},
["Récupérer un divan rembourré élégant"] = {
1235725,
},
["Adding Hops [DNT]"] = {
1235727,
},
["Gavage de lumière"] = {
1235729,
},
["Orweyna Stay Awhile Heard [DNT]"] = {
1235732,
},
["Chute d’astéroïde"] = {
1235740,
1235742,
},
["Magister Token Turn-In [DNT]"] = {
1235741,
},
["Lacis luméclat"] = {
1235751,
1235752,
},
["Blood Knight Token Turn-In [DNT]"] = {
1235753,
},
["Farstrider Token Turn-In [DNT]"] = {
1235754,
},
["Shadow Token Turn-In [DNT]"] = {
1235755,
},
["Échiquier prophétique de grand maître"] = {
1235756,
},
["Pression galactique"] = {
1235757,
1235760,
1235761,
1235776,
1235813,
},
["[DNT] Loot"] = {
1235758,
1295268,
},
["Échiquier profond de grand maître"] = {
1235763,
},
["Arcane Bombardment - Ping Bridge Enemy [DNT]"] = {
1235768,
},
["Pylône éthérique"] = {
1235778,
1235780,
1235821,
1235835,
},
["Ajouter beaucoup de houblon"] = {
1235781,
1240494,
},
["Pointe de givre fracassante"] = {
1235783,
1235786,
1235792,
1235795,
},
["Greffombres"] = {
1235785,
1258365,
1259176,
1264202,
1280558,
1281835,
1281836,
1281844,
1281848,
1281849,
1281853,
1281885,
1281886,
1281888,
1281889,
1281890,
1281891,
1281896,
1281899,
1281902,
1281903,
1281953,
1281956,
1281958,
1287191,
1287221,
1294504,
1310314,
},
["[DNT]Generic Power Bar Color - Revendreth/Anima"] = {
1235789,
},
["11.2 Delves - Kobolds01 - V04 - Funny Candle: Cancel Aura (Hufton)"] = {
1235791,
},
["[DNT] Defeat Devourers"] = {
1235794,
},
["Faille de plasma"] = {
1235798,
},
["Cercle défensif"] = {
1235799,
},
["Vitalité arcanique"] = {
1235801,
1235804,
},
["Échiquier royal de grand maître"] = {
1235803,
},
["Échiquier fumé de grand maître"] = {
1235806,
},
["Terre brûlée par la lumière"] = {
1235814,
1235828,
},
["Destrier grotesque de Réprouvé"] = {
1235817,
},
["Destrier de la banshee hurlante"] = {
1235819,
},
["Destrier damné par la foi"] = {
1235820,
},
["Add Load Need [DNT]"] = {
1235824,
},
["Rune de métamorphose"] = {
1235825,
1235830,
},
["Commander l’escadron"] = {
1235843,
1237036,
1237081,
1252613,
1260745,
1261393,
1261395,
},
["Pétrir"] = {
1235845,
1240514,
},
["[DNT] Dummy Aura - Kneading complete"] = {
1235847,
1240506,
},
["Torche de paria du désert"] = {
1235848,
},
["[DNT] Sleep"] = {
1235850,
1235855,
1319415,
},
["[DNT] SitGround"] = {
1235852,
},
["Ajouter du sel"] = {
1235857,
1240505,
},
["Déploiement défensif"] = {
1235861,
1236102,
1236104,
1236106,
1236107,
1244474,
1246183,
1246186,
1246188,
1246191,
1246192,
1246193,
1246194,
1246195,
1246196,
1246197,
1246198,
1246199,
1246200,
1246201,
1248298,
1248299,
1248300,
1248301,
1248302,
1251496,
1251521,
1251527,
1272166,
1272167,
1272168,
1272169,
1272170,
1272171,
1272172,
1272173,
1272174,
1272456,
1272457,
1272465,
1272467,
1272469,
1272470,
1272697,
1272738,
1272740,
1272759,
1272760,
1282442,
},
["[DNT] - Destroy Item & remove auras - Pretzel Bag"] = {
1235863,
1240503,
},
["Remuer la marmite"] = {
1235866,
1235867,
1240525,
1240529,
},
["Cesser de remuer"] = {
1235868,
1240535,
},
["Chaos suintant"] = {
1235872,
1235874,
1235876,
},
["Stacks of Stirs [DNT]"] = {
1235873,
1240524,
},
["Remuer dans le sens antihoraire"] = {
1235875,
1240526,
},
["[DNT] Dummy Aura - Blue"] = {
1235877,
1240527,
},
["[DNT] Dummy Aura - Red"] = {
1235878,
1240528,
},
["Remuer dans le sens horaire"] = {
1235881,
1240534,
},
["[DNT] Artifact Choice Simulacrum Conversation"] = {
1235933,
},
["Condensed Void Energy [DNT]"] = {
1235942,
},
["[DNT] Lobotomize Followers"] = {
1235947,
},
["Cancel Condensed Void Energy [DNT]"] = {
1235953,
},
["Mage Spellslinger 11.2 Class Set 2pc"] = {
1235959,
},
["Void Lure EAB - For Boss Summon [DNT]"] = {
1235961,
},
["Mage Sunfury 11.2 Class Set 2pc"] = {
1235962,
},
["Mage Frostfire 11.2 Class Set 2pc"] = {
1235963,
},
["Mage Spellslinger 11.2 Class Set 4pc"] = {
1235964,
},
["Mage Sunfury 11.2 Class Set 4pc"] = {
1235965,
},
["Mage Frostfire 11.2 Class Set 4pc"] = {
1235966,
},
["Barricade de lumière"] = {
1235968,
1244096,
},
["Barrière de Vide vengeresse"] = {
1235973,
},
["Chien de panier"] = {
1235978,
},
["Tremblement d’écran (tout à moins de 40 m)"] = {
1235979,
},
["[DNT] 11.2 - Dungeon - Eco Dome Al'dani - Dome - Sound Squisher"] = {
1235984,
1329330,
1329371,
1329377,
},
["Contrat : l’Entente de K’aresh"] = {
1235985,
1235987,
1235988,
1236170,
},
["Enchantement de plastron – marque de Nalorakk"] = {
1236054,
},
["Enchantement de casque – maléfice de sangsue"] = {
1236055,
},
["Enchantement de casque – maléfice de sangsue renforcé"] = {
1236056,
},
["Enchantement de bottes – dextérité du lynx"] = {
1236057,
},
["Enchantement d’anneau – maîtrise amani"] = {
1236058,
},
["Enchantement d’anneau – yeux de l’aigle"] = {
1236059,
},
["Enchantement d’anneau – maîtrise de Zul’jin"] = {
1236060,
},
["Enchantement d’épaulières – Vol de l’aigle"] = {
1236061,
},
["Enchantement d’épaulières – Rapidité d’Akil’zon"] = {
1236062,
},
["Enchantement d’outil – perception amani"] = {
1236063,
},
["Enchantement d’outil – ingéniosité amani"] = {
1236064,
},
["Enchantement d’arme – force d’Halazzi"] = {
1236065,
},
["Enchantement d’arme – précision de Jan’alai"] = {
1236066,
},
["Enchantement d’arme – rage du berserker"] = {
1236067,
},
["Enchantement de plastron – marque de garde-racines"] = {
1236068,
},
["Enchantement de plastron – marque de l’Âme-monde"] = {
1236069,
},
["Enchantement de casque – bénédiction de vitesse"] = {
1236070,
},
["Enchantement de casque – bénédiction de vitesse renforcée"] = {
1236071,
},
["Enchantement de bottes – racines de Shaladrassil"] = {
1236072,
},
["Enchantement d’anneau – courroux de la nature"] = {
1236073,
},
["Enchantement d’anneau – fureur de la nature"] = {
1236074,
},
["Enchantement d’épaulières – Grâce de la nature"] = {
1236075,
},
["Enchantement d’épaulières – Grâce d’Amirdrassil"] = {
1236076,
},
["Enchantement d’outil – finesse haranir"] = {
1236077,
},
["Enchantement d’outil – fabrication multiple haranir"] = {
1236078,
},
["Enchantement d’arme – berceau d’Âme-monde"] = {
1236079,
},
["Enchantement d’arme – égide d’Âme-monde"] = {
1236080,
},
["Enchantement d’arme – ténacité d’Âme-monde"] = {
1236081,
},
["Enchantement de plastron – marque de magistère"] = {
1236082,
},
["Enchantement de casque – rune d’évitement"] = {
1236083,
},
["Enchantement de casque – rune d’évitement renforcée"] = {
1236084,
},
["Enchantement de bottes – chasse de pérégrin"] = {
1236085,
},
["Enchantement d’anneau – hâte thalassienne"] = {
1236086,
},
["Enchantement d’anneau – polyvalence thalassienne"] = {
1236087,
},
["Enchantement d’anneau – empressement de Lune-d’Argent"] = {
1236088,
},
["Enchantement d’anneau – ténacité de Lune-d’Argent"] = {
1236089,
},
["Enchantement d’épaulières – Récupération thalassienne"] = {
1236090,
},
["Enchantement d’épaulières – Guérison de Lune-d’Argent"] = {
1236091,
},
["Enchantement d’outil – adresse des Sin’dorei"] = {
1236092,
},
["Enchantement d’outil – ingéniosité ren’dorei"] = {
1236093,
},
["Enchantement d’arme – flammes des Sin’dorei"] = {
1236094,
},
["Enchantement d’arme – acuité des Ren’dorei"] = {
1236095,
},
["Déploiement des défenses"] = {
1236096,
1236113,
1236114,
1236117,
},
["Enchantement d’arme – maîtrise des arcanes"] = {
1236097,
},
["Parure illusoire – lumière de floraison"] = {
1236098,
1236743,
1291455,
1291459,
},
["Parure illusoire – étreinte de la nature"] = {
1236099,
1236744,
1291464,
1291466,
},
["Parure illusoire – touchée par le Vide"] = {
1236100,
1236745,
1291460,
1291465,
},
["Éclairs chargés"] = {
1236108,
1236109,
1236110,
1241244,
},
["Éclairs cautérisants"] = {
1236115,
1236118,
1236122,
1241245,
},
["[DNT] - Destroy Item & remove auras - Soup Bag"] = {
1236120,
1236293,
1240531,
1240532,
},
["Chaîne critique"] = {
1236123,
1236142,
1236272,
1241246,
},
["Explosion d’étincelles"] = {
1236124,
1236144,
1236273,
1236936,
1241251,
},
["Éjection d’âme"] = {
1236127,
},
["Courant électrique"] = {
1236129,
1236148,
1236276,
1236937,
1236961,
1241243,
},
["Langages de Sanctuaire"] = {
1236133,
},
["Light Portal Visual [DNT]"] = {
1236171,
},
["Écrasement galactique"] = {
1236178,
1236184,
1236187,
1236199,
1236202,
1236203,
1236206,
},
["Donner la graine"] = {
1236180,
},
["Rune de force explosive"] = {
1236192,
1236201,
},
["Brewgarden Cooking Tutorial Ingredient removal - pretzel [DNT]"] = {
1236195,
1240511,
},
["Brewgarden Cooking Tutorial Ingredient removal - soup [DNT]"] = {
1236197,
1240512,
},
["Brewgarden Cooking Tutorial Ingredient removal - brew [DNT]"] = {
1236198,
1240513,
},
["Character Set Up (DNT)"] = {
1236208,
},
["Ride Wagon [DNT]"] = {
1236210,
},
["Vol galactique"] = {
1236213,
1236230,
1239538,
1252823,
1260268,
1260355,
},
["Alleria Coursevent"] = {
1236216,
1241842,
1279163,
1279170,
1279171,
1282498,
},
["Arcanorépulseur"] = {
1236228,
1236229,
},
["Distorsion temporelle inférieure"] = {
1236231,
1260277,
},
["Bond brise-dune"] = {
1236244,
1236247,
1236251,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Storage_Rowboat01.m2"] = {
1236248,
},
["Récupérer une table rectangulaire élégante"] = {
1236249,
},
["Death Knight Deathbringer 11.2 Class Set 2pc"] = {
1236253,
},
["Death Knight Deathbringer 11.2 Class Set 4pc"] = {
1236254,
1236992,
},
["Enchaînement vorpal"] = {
1236256,
},
["Death Knight San'layn 11.2 Class Set 2pc"] = {
1236259,
},
["Death Knight San'layn 11.2 Class Set 4pc"] = {
1236260,
},
["Serpent sage de Shaohao"] = {
1236262,
},
["Ça plane pour moi"] = {
1236274,
},
["Step 3 Cancel Auras for Boss Fight [DNT]"] = {
1236288,
1252660,
},
["Courroux du blizzard"] = {
1236289,
1236323,
},
["Lâcher la soupe"] = {
1236301,
},
["Lâcher la bière"] = {
1236302,
},
["Rempart arcanique"] = {
1236572,
1260783,
1293661,
1293677,
},
["Kill Credit - puzzle 1 - solved [DNT]"] = {
1236303,
},
["Ensemble : costume de contrebande corsandre"] = {
1236309,
},
["Apply RPE Walking (DNT)"] = {
1236321,
},
["Rune de stase"] = {
1236322,
1236575,
},
["Canalisation de la puissance de Nalorakk"] = {
1236325,
},
["Voir la prochaine aventure"] = {
1236329,
1258142,
},
["Druid Druid of the Claw 11.2 Class Set 4pc"] = {
1236330,
},
["Druid Druid of the Claw 11.2 Class Set 2pc"] = {
1236331,
},
["Druid Elune's Chosen 11.2 Class Set 2pc"] = {
1236332,
},
["Druid Elune's Chosen 11.2 Class Set 4pc"] = {
1236333,
},
["Druid Keeper of the Grove 11.2 Class Set 2pc"] = {
1236334,
},
["Druid Keeper of the Grove 11.2 Class Set 4pc"] = {
1236336,
},
["Druid Wildstalker 11.2 Class Set 2pc"] = {
1236337,
},
["Druid Wildstalker 11.2 Class Set 4pc"] = {
1236338,
},
["[DNT]Frost Cosmetic Missiles"] = {
1236341,
1236344,
},
["Se préparer à frapper"] = {
1236342,
},
["Détective du port - grappin"] = {
1236346,
},
["Bénédiction de Nalorakk"] = {
1236349,
1236351,
},
["Void Power Shard Released Visuals - COSMETIC"] = {
1236350,
1237242,
},
["Q04a - Distance Tracker (Periodic)/Detector Quest - Area Aura [DNT]"] = {
1236352,
},
["Death Knight Rider of the Apocalypse 11.2 Class Set 2pc"] = {
1236355,
},
["Death Knight Rider of the Apocalypse 11.2 Class Set 4pc"] = {
1236356,
},
["Demon Hunter Aldrachi Reaver 11.2 Class Set 2pc"] = {
1236358,
},
["Demon Hunter Aldrachi Reaver 11.2 Class Set 4pc"] = {
1236360,
},
["Demon Hunter Fel-Scarred 11.2 Class Set 2pc"] = {
1236361,
},
["Demon Hunter Fel-Scarred 11.2 Class Set 4pc"] = {
1236362,
},
["Evoker Flameshaper 11.2 Class Set 2pc"] = {
1236364,
},
["Evoker Flameshaper 11.2 Class Set 4pc"] = {
1236365,
},
["Evoker Scalecommander 11.2 Class Set 2pc"] = {
1236366,
1237201,
},
["Evoker Scalecommander 11.2 Class Set 4pc"] = {
1236367,
},
["Evoker Chronowarden 11.2 Class Set 2pc"] = {
1236368,
},
["Evoker Chronowarden 11.2 Class Set 4pc"] = {
1236369,
},
["Hunter Dark Ranger 11.2 Class Set 2pc"] = {
1236370,
},
["Hunter Dark Ranger 11.2 Class Set 4pc"] = {
1236371,
},
["Hunter Pack Leader 11.2 Class Set 2pc"] = {
1236372,
},
["Hunter Pack Leader 11.2 Class Set 4pc"] = {
1236373,
},
["Hunter Sentinel 11.2 Class Set 2pc"] = {
1236374,
},
["Hunter Sentinel 11.2 Class Set 4pc"] = {
1236375,
},
["Monk Master of Harmony 11.2 Class Set 2pc"] = {
1236377,
},
["Monk Master of Harmony 11.2 Class Set 4pc"] = {
1236378,
},
["Monk Shado-Pan 11.2 Class Set 2pc"] = {
1236379,
},
["Monk Shado-Pan 11.2 Class Set 4pc"] = {
1236380,
},
["Monk Conduit of the Celestials 11.2 Class Set 2pc"] = {
1236381,
},
["Monk Conduit of the Celestials 11.2 Class Set 4pc"] = {
1236382,
},
["Paladin Herald of the Sun 11.2 Class Set 2pc"] = {
1236383,
},
["Paladin Herald of the Sun 11.2 Class Set 4pc"] = {
1236384,
},
["Rénovation de personnage allié"] = {
1236386,
},
["Protection de la barrière"] = {
1236388,
1236561,
},
["Paladin Lightsmith 11.2 Class Set 2pc"] = {
1236389,
},
["Paladin Lightsmith 11.2 Class Set 4pc"] = {
1236390,
},
["Paladin Templar 11.2 Class Set 2pc"] = {
1236391,
},
["Paladin Templar 11.2 Class Set 4pc"] = {
1236392,
},
["Priest Oracle 11.2 Class Set 2pc"] = {
1236394,
},
["Priest Oracle 11.2 Class Set 4pc"] = {
1236395,
},
["Priest Voidweaver 11.2 Class Set 2pc"] = {
1236396,
},
["Priest Voidweaver 11.2 Class Set 4pc"] = {
1236397,
},
["Priest Archon 11.2 Class Set 2pc"] = {
1236398,
},
["Priest Archon 11.2 Class Set 4pc"] = {
1236399,
},
["Rogue Deathstalker 11.2 Class Set 2pc"] = {
1236400,
},
["Rogue Deathstalker 11.2 Class Set 4pc"] = {
1236401,
},
["Rogue Fatebound 11.2 Class Set 2pc"] = {
1236402,
},
["Rogue Fatebound 11.2 Class Set 4pc"] = {
1236403,
},
["Rogue Trickster 11.2 Class Set 2pc"] = {
1236404,
},
["Rogue Trickster 11.2 Class Set 4pc"] = {
1236405,
},
["Shaman Farseer 11.2 Class Set 2pc"] = {
1236406,
1238285,
},
["Shaman Farseer 11.2 Class Set 4pc"] = {
1236407,
},
["Shaman Stormbringer 11.2 Class Set 2pc"] = {
1236408,
},
["Shaman Stormbringer 11.2 Class Set 4pc"] = {
1236409,
1238156,
},
["Shaman Totemic 11.2 Class Set 2pc"] = {
1236410,
},
["Shaman Totemic 11.2 Class Set 4pc"] = {
1236411,
},
["Warlock Hellcaller 11.2 Class Set 2pc"] = {
1236413,
},
["Warlock Hellcaller 11.2 Class Set 4pc"] = {
1236414,
},
["Warlock Soul Harvester 11.2 Class Set 2pc"] = {
1236415,
},
["Warlock Soul Harvester 11.2 Class Set 4pc"] = {
1236416,
},
["Warlock Diabolist 11.2 Class Set 2pc"] = {
1236417,
},
["Warlock Diabolist 11.2 Class Set 4pc"] = {
1236418,
},
["Warrior Colossus 11.2 Class Set 2pc"] = {
1236419,
},
["Warrior Colossus 11.2 Class Set 4pc"] = {
1236420,
},
["Warrior Mountain Thane 11.2 Class Set 2pc"] = {
1236421,
},
["Warrior Mountain Thane 11.2 Class Set 4pc"] = {
1236422,
},
["Warrior Slayer 11.2 Class Set 2pc"] = {
1236423,
},
["Warrior Slayer 11.2 Class Set 4pc"] = {
1236424,
},
["Glamour enjoué : Haranir"] = {
1236464,
},
["Bâtonnet runique en cuivre éclatant"] = {
1236486,
},
["Bâtonnet runique en argent brillant"] = {
1236487,
},
["Bâtonnet runique en thorium éblouissant"] = {
1236488,
},
["Baguette de tisse-sort thalassienne"] = {
1236489,
},
["Grand canalisateur de magistère"] = {
1236490,
},
["Huile de phénix thalassienne"] = {
1236491,
1237006,
1237008,
},
["Huile de l’aube"] = {
1236492,
1237001,
1237002,
1237014,
1237016,
},
["Tranchant enchanté de contrebande"] = {
1236493,
1237003,
1237004,
1237009,
1237010,
1237012,
1237013,
},
["Souffle cosmique"] = {
1236497,
1236548,
1251624,
},
["Citadelle de Fulgarion"] = {
1236498,
},
["[DNT] [AUTOGEN] Add Decor 1351 To Storage"] = {
1236500,
},
["[DNT] [AUTOGEN] Add Decor 1352 To Storage"] = {
1236501,
},
["[DNT] [AUTOGEN] Add Decor 1353 To Storage"] = {
1236502,
},
["[DNT] [AUTOGEN] Add Decor 1354 To Storage"] = {
1236503,
},
["[DNT] [AUTOGEN] Add Decor 1355 To Storage"] = {
1236504,
},
["Récupérer une table en amande élégante"] = {
1236505,
},
["Détective du port - grappin 2"] = {
1236506,
},
["Blood Elf - Hold Scroll [DNT]"] = {
1236507,
},
["Tracking Quest (DNT)"] = {
1236533,
},
["[DNT] Add to Scenario Defense"] = {
1236535,
},
["Détection de gangrène"] = {
1236550,
1238072,
},
["Voile de Vide"] = {
1236551,
1270779,
},
["[DNT] Cosmic Void Warning"] = {
1236552,
},
["Sens gangrenés"] = {
1236553,
},
["[DNT] Ping Weak Spot"] = {
1236554,
},
["Dissolution du Vide cosmique dans + pouf"] = {
1236555,
},
["<DNT> Explosion Visual"] = {
1236562,
},
["Fourrure grisonnante"] = {
1236564,
},
["Sabots hâtifs"] = {
1236565,
},
["Crocs aiguisés"] = {
1236566,
1264774,
1264775,
},
["Maintenir l’anim"] = {
1236569,
},
["Q04a - Area - Rift of Aln - Summon En'liahn [DNT]"] = {
1236577,
},
["[DNT] Phase Diving Interactible"] = {
1236585,
},
["Éruption gloutonne"] = {
1236586,
1236638,
1239791,
1239794,
1243310,
},
["[DNT]Container Spawn Visual"] = {
1236588,
},
["Potion de régénération de base"] = {
1236590,
},
["Apparition de petite penderie 1"] = {
1236595,
1236596,
},
["Restauration arcanique"] = {
1236600,
},
["Malice magique"] = {
1236603,
},
["Generic - Test Mount - Gearglider Player Standing Position"] = {
1236604,
},
["Generic - Test Mount - Kah, Legend of the Deep Player Position"] = {
1236606,
},
["Transport de livres"] = {
1236611,
},
["Vide et argent"] = {
1236612,
1236621,
},
["Démonstration de puissance"] = {
1236614,
1236615,
},
["Summon Bruvk (DNT)"] = {
1236619,
1236620,
},
["RAID-R @ 8UT1N miniature"] = {
1236623,
1236625,
},
["Lancer de citrouilles"] = {
1236628,
1236629,
},
["[DNT] Wind Tunnel - Marker 01"] = {
1236630,
},
["[DNT] Wind Tunnel - Marker 02"] = {
1236632,
},
["[DNT] Wind Tunnel - Marker 03"] = {
1236633,
},
["[DNT] Wind Tunnel - Marker 04"] = {
1236634,
},
["[DNT] Wind Tunnel - Marker 05"] = {
1236635,
},
["[DNT] Wind Tunnel - Marker 06"] = {
1236636,
},
["[DNT] Wind Tunnel - Marker 07"] = {
1236637,
},
["[DNT]Telekinetic Toss"] = {
1236639,
},
["Don d’Élune"] = {
1236644,
1249464,
},
["Relique de libération"] = {
1236645,
},
["Collector Energy Progress 01"] = {
1236646,
},
["[DNT]Telekinetic Onslaught"] = {
1236649,
1236682,
1236751,
1236752,
1236753,
1236755,
},
["Racines épine-sanglante"] = {
1236650,
1236658,
1236695,
1236696,
1236717,
1236987,
1237021,
1237330,
1258814,
1259362,
1259364,
1259365,
},
["Ensemble : costume de contrebande de la Voile sanglante"] = {
1236651,
},
["[DNT] Health Tracker Aura"] = {
1236653,
},
["Effondrement de déchirure"] = {
1236657,
},
["Ensemble : collection glaçante de la banshee"] = {
1236660,
},
["Ensemble : collection grotesque de Réprouvé"] = {
1236661,
},
["Ensemble : collection de la banshee hurlante"] = {
1236662,
},
["Ensemble : habits damnés par la foi"] = {
1236663,
},
["Horde Wagon Decoration [DNT]"] = {
1236664,
},
["Summon Pumpkin (DNT)"] = {
1236666,
},
["En captivité"] = {
1236668,
1239676,
},
["Saccage ravageur"] = {
1236671,
},
["[DNT]Erupting Torment"] = {
1236674,
},
["Ensemble : costume de pêche eau-plate"] = {
1236676,
},
["Push Loot - Sermon Item [DNT]"] = {
1236679,
},
["Push Loot - Guard Schedule Item [DNT]"] = {
1236680,
},
["Push Loot - Scout Report Item [DNT]"] = {
1236683,
},
["Reconstitution du Vide"] = {
1236692,
},
["Dissolution ténébreuse"] = {
1236693,
1237677,
},
["Ombres stabilisées"] = {
1236694,
},
["Fragments brisés"] = {
1236699,
},
["Trame éternelle"] = {
1236703,
1236705,
1236710,
1236910,
},
["Marque de magistère"] = {
1236707,
1236708,
},
["Rugissement de mande-épines"] = {
1236709,
1236715,
1236731,
},
["Fragment de singularité"] = {
1236714,
1236716,
},
["Apparition de petite penderie 2"] = {
1236718,
1236719,
},
["Noyau renforcé"] = {
1236720,
1266014,
1272071,
},
["Précision de Jan’alai"] = {
1236724,
1236725,
1241722,
},
["Ténacité d’Âme-monde"] = {
1236729,
1236730,
1241727,
},
["[DNT] Material Collection - Orb Follow"] = {
1236732,
1236806,
1236809,
1236810,
},
["Force d’Halazzi"] = {
1236733,
1236734,
1241721,
},
["Berceau d’Âme-monde"] = {
1236735,
1236736,
1241724,
1242003,
},
["Égide d’Âme-monde"] = {
1236737,
1236738,
1241725,
1242032,
1242035,
1261443,
},
["Flammes des Sin’dorei"] = {
1236739,
1236740,
1241728,
},
["Acuité des Ren’dorei"] = {
1236741,
1236742,
1241710,
},
["Piétinement verdoyant"] = {
1236746,
1236747,
},
["Paladin Templar 11.2 Class Set 4pc Driver"] = {
1236748,
},
["[DNT] Farstrider Shoots Bow - Missile"] = {
1236756,
1238861,
1238943,
1239059,
},
["[DNT] Glide Suppression"] = {
1236758,
},
["Arcane Bombardment - Ping Boss or Boss Support Enemy [DNT]"] = {
1236762,
},
["[DNT] Hey look free bronze"] = {
1236764,
},
["[DNT] I Have the Power!"] = {
1236765,
},
["[DNT] Summoning Shader"] = {
1236766,
},
["Geyser arcanique"] = {
1236770,
1236774,
1236778,
1236779,
1236780,
1236782,
},
["Flamme intérieure"] = {
1236776,
1242745,
1242747,
},
["Nexus fragilisé"] = {
1236784,
},
["Nexus imprégné du Vide"] = {
1236785,
},
["Éruption d’orbe du Vide"] = {
1236788,
},
["Espionner"] = {
1236789,
1236790,
1236791,
1236793,
1236794,
1236795,
},
["Mine de rien"] = {
1236796,
1236797,
1236798,
},
["Fureur du Vide"] = {
1236802,
1236953,
},
["Puissance domanaar"] = {
1236804,
},
["Inventivité des Domanaar"] = {
1236805,
},
["Faveur de dryade"] = {
1236807,
1236851,
1236853,
1252024,
},
["[DNT] Gain Power"] = {
1236812,
},
["Cover Credit [DNT]"] = {
1236820,
1237130,
},
["Noyau chargé"] = {
1236824,
1282269,
1282373,
1282375,
},
["Ensemble : atours marins de la flotte dorée"] = {
1236826,
},
["Se prépare à sauter"] = {
1236829,
},
["Sautez !"] = {
1236831,
1238951,
1239382,
},
["[DNT] Preparing to Jump"] = {
1236832,
},
["Noyau épuisé"] = {
1236835,
1237766,
1259146,
1259147,
},
["Carte mémoire du Dispositif d’Informations Sécurisé de Qualité Universelle et Éprouvée"] = {
1236836,
},
["Frappe habile"] = {
1236849,
},
["Récupérer une clôture orque"] = {
1236854,
},
["Récupérer une table d’architecte de Mur-de-Givre"] = {
1236855,
},
["Récupérer une table de planification de seigneur de guerre orc"] = {
1236856,
},
["Récupérer un établi chanteguerre"] = {
1236857,
},
["Récupérer un tonneau ficelé orc"] = {
1236858,
},
["Récupérer un tonneau de vin"] = {
1236859,
},
["Récupérer une caisse de transport en bois"] = {
1236860,
},
["Récupérer des coursiers miniatures de jeune"] = {
1236861,
},
["Récupérer un tabouret d’abattage orc"] = {
1236862,
},
["Récupérer un tabouret ficelé loup-de-givre"] = {
1236863,
},
["Récupérer un lit de camp orc"] = {
1236864,
},
["Récupérer un seau de travail de péon"] = {
1236865,
},
["Récupérer une plaque de cuisine de Zuldazar"] = {
1236866,
},
["Récupérer une étagère murale zandalari"] = {
1236867,
},
["Ensemble : tenue de marchand du Zocalo"] = {
1236868,
},
["[Do not use][DNT]Become Tank"] = {
1236876,
},
["[Do not use]Arcane Armor"] = {
1236882,
},
["Caresse... ?"] = {
1236883,
},
["Rune de Vantus : manaforge Oméga"] = {
1236886,
1236887,
1236888,
1236889,
1236890,
1236891,
1236908,
},
["Rune de Vantus : sentinelle du Plexus"] = {
1236892,
},
["Rune de Vantus : Rou’ethar"] = {
1236893,
1236901,
},
["Rune de Vantus : lieuse d’âme Naazindhri"] = {
1236894,
1236902,
},
["Rune de Vantus : tisseforge Araz"] = {
1236895,
1236903,
},
["Rune de Vantus : les chasseurs d’âmes"] = {
1236896,
1236904,
},
["Rune de Vantus : Fractillus"] = {
1236897,
1236905,
},
["Rune de Vantus : roi-nexus Salhadaar"] = {
1236898,
1236906,
},
["Rune de Vantus : Dimensius l’Omni-dévoreur"] = {
1236899,
1236907,
},
["Rune de Vantus : Sentinelle du Plexus"] = {
1236900,
},
["Stormwind Prompt (DNT)"] = {
1236911,
1236912,
1277530,
1277532,
},
["Apply RPE (DNT)"] = {
1236914,
},
["Legion Remix"] = {
1236916,
},
["Orgrimmar Prompt (DNT)"] = {
1236918,
1236920,
},
["RPE Generic Return Text (DNT)"] = {
1236919,
},
["Dragonflight Prompt (DNT)"] = {
1236923,
1236924,
1236926,
1236927,
1236928,
},
["Incinération des défunts"] = {
1236934,
},
["Surcharge critique"] = {
1236935,
1236940,
},
["<DNT> Ping Ultradon"] = {
1236946,
},
["<DNT> Damage Self"] = {
1236947,
},
["<DNT> Kill Credit"] = {
1236948,
1242269,
1244945,
},
["Start Private Convo [DNT]"] = {
1236950,
},
["Esquif"] = {
1236952,
},
["Crachat dévorant"] = {
1236958,
1236959,
1237245,
},
["[DNT]Statue Collision"] = {
1236960,
},
["[DNT] Emote Replacement - Duck"] = {
1236963,
},
["Étincelle chatoyante"] = {
1236974,
1236983,
},
["Carquois chancreux"] = {
1236975,
1236976,
1264291,
},
["[DNT]Anti-Exploit Area Trigger"] = {
1236977,
1241143,
},
["[DNT] Test Sound Void Channel Beam"] = {
1236980,
},
["Jeune faucon-pérégrin"] = {
1236986,
},
["Accumulation de clair de lune"] = {
1236989,
},
["Suffusion de clair de lune"] = {
1236990,
},
["Âme renforcée"] = {
1236996,
},
["Crystal [DNT]"] = {
1236999,
},
["Protection de l’aube"] = {
1237015,
1237017,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_Workbench01.m2"] = {
1237018,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_GrindingWheel01.m2"] = {
1237019,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_GrindingWheel02.m2"] = {
1237020,
},
["Récupérer un réceptacle de l’ossuaire hurlant"] = {
1237022,
},
["Récupérer une polter-urne mystique d’Eskrokar"] = {
1237023,
},
["Récupérer une urne amani oubliée"] = {
1237024,
},
["Collecter une urne rituelle amani cassée"] = {
1237025,
},
["[DNT] Test Sound Void Channel Omni"] = {
1237026,
},
["Récupérer une urne trolle purifiée"] = {
1237028,
},
["Collecter une urne funéraire amani fissurée"] = {
1237029,
},
["Collecter une urne rituelle amani abîmée"] = {
1237030,
},
["Collecter une urne rituelle amani brisée"] = {
1237031,
},
["Piqûre de traqueur du Vide"] = {
1237035,
1237038,
1237040,
1238180,
1258403,
1271226,
},
["[DNT] Test Sound Void Bolt Large"] = {
1237037,
},
["[DNT] Test Sound Void Bolt Medium"] = {
1237042,
},
["[DNT] Test Sound Void Bolt Small"] = {
1237043,
},
["Imprégnation de violence"] = {
1237044,
1239595,
1239597,
},
["Commandement domanaar"] = {
1237050,
1237053,
1237070,
},
["Kneel (DNT)"] = {
1237057,
},
["Fall to Void [DNT]"] = {
1237066,
},
["Décrémentation"] = {
1237069,
},
["Frénésie avide de lumière"] = {
1237073,
1237075,
1263420,
},
["Heurtoir vorace"] = {
1237079,
1331742,
},
["Renforcement éthérien"] = {
1237082,
1237142,
1237202,
1237208,
1245763,
1251149,
},
["Répulsion de protection"] = {
1237085,
},
["Porter une arme en bois clair"] = {
1237087,
1263750,
},
["Afflux de regard du néant"] = {
1237088,
1237226,
},
["Regard assoiffé de sang"] = {
1237090,
1237091,
1237092,
1253410,
1253418,
1257310,
1317906,
},
["Pattes écrasantes"] = {
1237093,
},
["Énergie de phase"] = {
1237094,
1237095,
1237096,
1238017,
},
["Consomption d’âme-monde"] = {
1237102,
1237111,
},
["[DNT] Ping Roots"] = {
1237112,
},
["Détonation déchaînée"] = {
1237113,
},
["[DNT] Ping Followers - Chat"] = {
1237115,
},
["Casting (DNT)"] = {
1237118,
},
["[DNT] Don't run! Walk! Slowly!"] = {
1237121,
},
["Téléportation : écodôme Al’dani"] = {
1237124,
},
["Idole d’ours"] = {
1237132,
1237133,
},
["[DNT] Ping Nearby Summon"] = {
1237136,
},
["Surcharge vorpale"] = {
1237137,
1237140,
},
["Noyau parlant"] = {
1237139,
},
["[DNT] Ping Followers - Photo Spot"] = {
1237141,
},
["[DNT] Match Leader's Facing"] = {
1237143,
},
["Lier la clé mythique au donjon écodôme Al’dani"] = {
1237145,
},
["Bassin de radiation"] = {
1237146,
1237160,
},
["Dîme du Vide"] = {
1237157,
1263342,
},
["Poussée de fanatisme"] = {
1237158,
},
["Simulacre de faille"] = {
1237163,
1237192,
1237194,
1237206,
1237214,
1261016,
1261017,
1261342,
1261343,
1261344,
},
["[DNT] Scoreboard - Points - Token Used"] = {
1237169,
},
["Activation de l’idole d’ours"] = {
1237170,
},
["Épidémie"] = {
1237172,
},
["Destins brisés"] = {
1237186,
},
["Soif accablante"] = {
1237193,
},
["Surfloraison"] = {
1237197,
1237200,
1237207,
1237210,
1265301,
1265302,
},
["[DNT] Dummy Aura - Table Interact complete"] = {
1237209,
1240501,
},
["Q04a - En'liahn Image Visibility Area Trigger [DNT]"] = {
1237213,
},
["Voie de l’écodôme"] = {
1237215,
},
["Champignon lent"] = {
1237219,
},
["Tempête de sable piquante"] = {
1237220,
1237224,
},
["[DNT] Ain't No Rest..."] = {
1237222,
},
["Restauration fluviale"] = {
1237225,
},
["[DNT] Cast Random Aura"] = {
1237228,
},
["[dnt] Eth Barrel applies extra action aura"] = {
1237230,
},
["Champignon étincelant"] = {
1237231,
},
["Used Skyward Ascent (DNT)"] = {
1237234,
},
["Champignon réducteur"] = {
1237237,
},
["Inspiration draconique"] = {
1237241,
},
["Force torrentielle"] = {
1237246,
},
["Divination inter-mondes"] = {
1237247,
},
["Bombardement de Vide"] = {
1237253,
1254853,
1254854,
1254858,
1255176,
1299891,
},
["Lancer neutralisant"] = {
1237256,
},
["Flaque dévorante"] = {
1237257,
1237258,
},
["Renforcer la zone"] = {
1237259,
},
["Retraite détachée"] = {
1237261,
1237288,
},
["Totem torrentiel"] = {
1237262,
},
["Cancel Aura - Tutorial Pretzel Deposit [DNT]"] = {
1237264,
1240549,
},
["Cancel Aura - Tutorial Soup Deposit [DNT]"] = {
1237265,
1240550,
},
["Cancel Aura - Tutorial Brew Deposit [DNT]"] = {
1237266,
1240551,
},
["Cycle temporel"] = {
1237269,
},
["Tissage d’antre"] = {
1237272,
1237285,
1237286,
1237307,
1237309,
1237310,
1237339,
1237903,
},
["Tambours d’alerte"] = {
1237275,
},
["Éjection coronaire"] = {
1237287,
1237345,
1237352,
1238176,
},
["Used Skyward Ascent For Real  (DNT)"] = {
1237290,
},
["Used Surge Forward  (DNT)"] = {
1237292,
},
["Emprunt de puissance"] = {
1237293,
1237294,
1237298,
1237299,
},
["Lier la clé mythique au Fourré Sombrecœur"] = {
1237297,
},
["Explosion gamma"] = {
1237318,
1237319,
1237320,
1237321,
1237325,
1248337,
},
["Equip Glaive Conditioned [DNT]"] = {
1237326,
},
["Equip Glaive [DNT]"] = {
1237327,
},
["[DNT] Test Sound Holy Retribution Bolt Stereo"] = {
1237329,
},
["Ajouter l’affixe Sables du temps à la clé mythique"] = {
1237331,
},
["<DNT> Stun Ultradon"] = {
1237332,
},
["[DNT] Test Sound Holy Retribution Bolt"] = {
1237333,
1237341,
1237343,
},
["<DNT> Summon Wound 2"] = {
1237334,
},
["<DNT> Summon Wound"] = {
1237335,
1237336,
1237337,
},
["Mount Up (DNTT)"] = {
1237338,
},
["<DNT> Ride Vehicle"] = {
1237340,
},
["Haranir – race alliée"] = {
1237342,
},
["Feindre la mort permanent (luméclat, lynx)"] = {
1237346,
},
["[DNT] Test Sound Holy Retribution Channel Omni"] = {
1237349,
},
["Q05 - Ritual of Severing - Summon Vehicle [DNT]"] = {
1237350,
},
["Q05 - Ritual of Severing - Kill Credit + Maintain Auras + Summons [DNT]"] = {
1237351,
},
["<DNT> Clean Up All Weak Spots"] = {
1237353,
},
["Feindre la mort permanent (luméclat, faucon-dragon)"] = {
1237354,
},
["[DNT] Test Sound Holy Retribution Nova Heavy"] = {
1237356,
},
["CONVERSATION 03 - ON SENTRY DEATH"] = {
1237357,
},
["<DNT> Personal Phase for Ballista (LQM)"] = {
1237365,
},
["Cancel - Haranir - Allied Race"] = {
1237366,
},
["Apparition de champignons"] = {
1237371,
},
["Renardeau k’areshi – orange"] = {
1237372,
},
["Alliance Turn In Visual [DNT]"] = {
1237373,
},
["Tangle Cosmetic Despawn [DNT]"] = {
1237374,
},
["Caudépine viride"] = {
1237377,
},
["Horde Turn In Visual [DNT]"] = {
1237378,
},
["Caudépine batailleur"] = {
1237379,
},
["Volée d’assemblage arcanique"] = {
1237381,
1237598,
1237600,
},
["[DNT] Exit - Countdown Timer"] = {
1237382,
1247298,
1251340,
1251341,
1276975,
1276976,
1292059,
},
["<DNT> Summon Nalorakk"] = {
1237387,
},
["[DNT] Summon Angry Voidwalker"] = {
1237389,
},
["<DNT> Summon Ultradon"] = {
1237391,
},
["Déflecteurs de vadrouille dans l’allée"] = {
1237486,
},
["Couverture de vadrouille dans l’allée"] = {
1237487,
},
["Poignes véloces de vadrouille dans l’allée"] = {
1237488,
},
["Brin sort-tramé"] = {
1237489,
},
["Bottes de compétition thalassienne en cuir"] = {
1237490,
},
["Plastron de compétition thalassienne en cuir"] = {
1237491,
},
["Gants de compétition thalassienne en cuir"] = {
1237492,
},
["Masque de compétition thalassienne en cuir"] = {
1237493,
},
["Chausses de compétition thalassienne en cuir"] = {
1237494,
},
["Protège-épaules de compétition thalassienne en cuir"] = {
1237495,
},
["Ceinture de compétition thalassienne en cuir"] = {
1237496,
},
["Bandelettes de compétition thalassienne en cuir"] = {
1237497,
},
["Protège-pied de l’Arbre-Monde"] = {
1237498,
},
["Tunique de contrebande en cuir"] = {
1237499,
},
["Souliers de contrebande en cuir"] = {
1237500,
},
["Gants renforcés de contrebande"] = {
1237501,
},
["Chaperon renforcé de contrebande"] = {
1237502,
},
["Pantalon renforcé de contrebande"] = {
1237503,
},
["Garde-épaules renforcées de contrebande"] = {
1237504,
},
["Lien renforcé de contrebande"] = {
1237505,
},
["Protège-poignets de contrebande en cuir"] = {
1237506,
},
["Manteau d’agent de Lune-d’Argent"] = {
1237507,
},
["Chaussures d’agent de Lune-d’Argent"] = {
1237508,
},
["Protège-mains d’agent de Lune-d’Argent"] = {
1237509,
},
["Couvre-chef d’agent de Lune-d’Argent"] = {
1237510,
},
["Jambières d’agent de Lune-d’Argent"] = {
1237511,
},
["Mantelet d’agent de Lune-d’Argent"] = {
1237512,
},
["Ceinture d’outils d’agent de Lune-d’Argent"] = {
1237513,
},
["Déflecteurs d’agent de Lune-d’Argent"] = {
1237514,
},
["Poignes du général des forestiers"] = {
1237515,
},
["Poignets de lance-hache"] = {
1237516,
},
["Plaque de fût de soigne-monde"] = {
1237517,
},
["Chaussons racinaires de soigne-monde"] = {
1237518,
},
["Fermoir d’écorce de soigne-monde"] = {
1237519,
},
["Tunique de compétition thalassienne en anneaux"] = {
1237520,
},
["Croquenots de compétition thalassienne en anneaux"] = {
1237521,
},
["Poignes de compétition thalassienne en anneaux"] = {
1237522,
},
["Capuche de compétition thalassienne en anneaux"] = {
1237523,
},
["Jambières de compétition thalassienne en anneaux"] = {
1237524,
},
["Épaulettes de compétition thalassienne en anneaux"] = {
1237525,
},
["Ceinturon de compétition thalassienne en anneaux"] = {
1237526,
},
["Crispins de compétition thalassienne en anneaux"] = {
1237527,
},
["Gilet de reconnaissance en écailles"] = {
1237528,
},
["Bottes de reconnaissance en écailles"] = {
1237529,
},
["Gantelets polis de reconnaissance"] = {
1237530,
},
["Calot poli de reconnaissance"] = {
1237531,
},
["Garde-jambes polis de reconnaissance"] = {
1237532,
},
["Spallières polies de reconnaissance"] = {
1237533,
},
["Ruban poli de reconnaissance"] = {
1237534,
},
["Brassards de reconnaissance en écailles"] = {
1237535,
},
["Gilet de reconnaissance de pérégrin"] = {
1237536,
},
["Serres tranchantes de pérégrin"] = {
1237537,
},
["Griffes aiguisées de pérégrin"] = {
1237538,
},
["Visage impassible de pérégrin"] = {
1237539,
},
["Flancart renforcé de pérégrin"] = {
1237540,
},
["Plumes brillantes de pérégrin"] = {
1237541,
},
["Ceinture à trophées de pérégrin"] = {
1237542,
},
["Brassards cuirassés de pérégrin"] = {
1237543,
},
["Renfort d’armure de chasse en forêt"] = {
1237544,
},
["Renfort d’armure de chevalier de sang"] = {
1237545,
},
["Renfort d’armure de reconnaissance thalassienne"] = {
1237546,
},
["Tambours touchés par le Vide"] = {
1237547,
1243972,
},
["Coiffe de chimiste"] = {
1237548,
},
["Chapeau d’alchimiste sin’dorei"] = {
1237549,
},
["Chapeau de mélange d’alchimie thalassien"] = {
1237550,
},
["Tablier de compagnonnage en forge"] = {
1237551,
},
["Tablier de maître-forge sin’dorei"] = {
1237552,
},
["Tenue de parade de tord-le-fer thalassienne"] = {
1237553,
},
["Garde-mains de bricolage"] = {
1237554,
},
["Gants d’ingénierie sin’dorei"] = {
1237555,
},
["Gantelets de maître-ferrailleur thalassiens"] = {
1237556,
},
["Sacoche de botaniste des Chants éternels"] = {
1237557,
},
["Sac à dos d’herboriste sin’dorei"] = {
1237558,
},
["Berceau de soigne-plantes thalassien"] = {
1237559,
},
["Tablier de compagnonnage en joaillerie"] = {
1237560,
},
["Tablier de joaillerie sin’dorei"] = {
1237561,
},
["Grand tablier de façonne-gemmes thalassien"] = {
1237562,
},
["Tablier de tannage"] = {
1237563,
},
["Blouse de maroquinerie sin’dorei"] = {
1237564,
},
["Tenue de parade de peausserie thalassienne"] = {
1237565,
},
["Sac à dos de dépeçage"] = {
1237566,
},
["Sac de chasse sin’dorei"] = {
1237567,
},
["Sac à ouvrage de cherche-nature thalassien"] = {
1237568,
},
["Coiffe de dépeçage"] = {
1237569,
},
["Bassinet de chasse des Chants éternels"] = {
1237570,
},
["Coiffe de marche de cherche-nature thalassienne"] = {
1237571,
},
["Peau tissée d’écailles"] = {
1237572,
},
["Peau tissée d’écailles imprégnée"] = {
1237573,
},
["Bande d’armure sin’dorei"] = {
1237574,
},
["Barde d’arme de Lune-d’Argent"] = {
1237575,
},
["Amulette de pango bénie"] = {
1237577,
1244243,
1259060,
},
["Lien de spore primordial"] = {
1237578,
1244276,
1259124,
1259127,
},
["Bande dévorante"] = {
1237579,
1244238,
1259213,
1259216,
1259229,
},
["Protection des Shul’ka"] = {
1237583,
1237587,
},
["Victoire éthérique"] = {
1237584,
1237613,
},
["<DNT> Stun Cover Spell"] = {
1237585,
},
["Rideau de Vide"] = {
1237586,
1237588,
1237594,
1237595,
},
["[DNT] Ping Nearby Monster"] = {
1237590,
},
["Q05 - Summon Coalesced Spirit 000 [DNT]"] = {
1237596,
},
["Test Missiles"] = {
1237597,
},
["Cosmetic - Arcane Teleport"] = {
1237871,
},
["Template - Character Data Elements (DNT)"] = {
1237604,
},
["Lien avec la réalité"] = {
1237610,
1237620,
},
["Protection de la palissade"] = {
1237611,
},
["Q05 - Summon Rift Shade 000 [DNT]"] = {
1237612,
},
["Marque de capitaine des forestiers"] = {
1237614,
1237623,
1237625,
1259856,
1259861,
1259863,
1260010,
1260100,
},
["Vide débordant"] = {
1237615,
},
["[DNT] Ping Weak Spot Demon Creator"] = {
1237616,
},
["Q05 - Summon Decaying Essence 000 [DNT]"] = {
1237617,
},
["Q05 - Summon Ectoplasmic Ooze 000 [DNT]"] = {
1237619,
},
["Charbon de Jan’alai"] = {
1237621,
1239454,
1239455,
1255269,
},
["Q05 - Summon Ectoplasmic Ooze 001 [DNT]"] = {
1237622,
},
["Q05 - Ritual of Severing completed - Kill Credit with Label to Player Only [DNT]"] = {
1237626,
},
["Loombeast Walk anim replacement [DNT]"] = {
1237630,
},
["Sabre-de-nuit sélénite"] = {
1237631,
},
["<DNT> Shrink"] = {
1237633,
},
["Q05 - Summon Coalesced Spirit 001 [DNT]"] = {
1237637,
},
["Q05 - Summon Decaying Essence 001 [DNT]"] = {
1237641,
},
["Q05 - Summon Ectoplasmic Ooze 002 [DNT]"] = {
1237644,
},
["Q05 - Summon Rift Shade 001 [DNT]"] = {
1237646,
},
["Q05 - Summon Coalesced Spirit 002 [DNT]"] = {
1237648,
},
["Q05 - Summon Ectoplasmic Ooze 003 [DNT]"] = {
1237649,
},
["Q05 - Summon Ectoplasmic Ooze 004 [DNT]"] = {
1237650,
},
["Q05 - Summon Ectoplasmic Ooze 005 [DNT]"] = {
1237651,
},
["Q05 - Summon Decaying Essence 002 [DNT]"] = {
1237653,
},
["Q05 - Summon Rift Shade 002 [DNT]"] = {
1237655,
},
["Q05 - Summon En'liahn [DNT]"] = {
1237658,
},
["Téléportation vers le Puits de ténèbres"] = {
1237675,
},
["Récupérer un râtelier mural robuste"] = {
1237678,
},
["Récupérer un foyer robuste"] = {
1237679,
},
["Récupérer un tabouret robuste"] = {
1237680,
},
["Récupérer un chandelier en chaîne de fer"] = {
1237681,
},
["Récupérer une porte renforcée de fer"] = {
1237682,
},
["Récupérer un belvédère à défenses"] = {
1237683,
},
["Récupérer un foyer sacrenuit"] = {
1237684,
},
["Start Conversation - Truth Response [DNT]"] = {
1237685,
},
["Start Conversation - Lie Response [DNT]"] = {
1237686,
},
["Collect [DNT] Small String of Schmancy Goblin Lights - DO NOT USE - duplicate"] = {
1237692,
},
["Récupérer un cadran solaire de Lune-d’Argent"] = {
1237693,
},
["Éjection de masse"] = {
1237694,
},
["Nova de poussière d’étoiles"] = {
1237695,
},
["Champ de débris"] = {
1237696,
},
["Colère entropique"] = {
1237697,
1237698,
1237699,
1237700,
},
["Crin-féroce d’ivoire"] = {
1237703,
},
["[DNT] Put on a raincloak (random color)"] = {
1237709,
},
["Croisade pervertie"] = {
1237711,
1242247,
1257606,
},
["11.2 Delves - Ethereals01 - V03 - Energy Pipe: Explosion (Hufton)"] = {
1237714,
},
["[DNT] Test Sound Holy Retribution Channel Beam"] = {
1237715,
},
["Ricochet de frappe-argent"] = {
1237716,
1237727,
1237729,
1241148,
1259864,
1259866,
1259867,
1259869,
1259998,
},
["[DNT] HUB - SPAWN TEST"] = {
1237717,
},
["[PH] Pitlord AoE"] = {
1237722,
},
["En équipe !"] = {
1237723,
},
["[PH] Pitlord Finisher"] = {
1237724,
},
["CONVERSATION 07 - ON SENTRY APPROACH - Rommath Spawn"] = {
1237732,
},
["Âme de Velaryn"] = {
1237735,
1237743,
1237750,
},
["Pénitence de la palissade"] = {
1237736,
},
["Ruptures du néant"] = {
1237737,
},
["Émergence du Néant distordu"] = {
1237738,
},
["Consumation par le mana"] = {
1237739,
1237740,
1237753,
1238243,
},
["Échos de Shattrath"] = {
1237741,
1237744,
},
["[DNT] Soul Stacking"] = {
1237742,
},
["Tourelle de siège"] = {
1237746,
},
["Âme d’Adarus"] = {
1237754,
1237765,
1237767,
},
["Âme d’llyssa"] = {
1237756,
1237758,
1237760,
},
["[DNT] Spawn 8 mythic Unbound Soul"] = {
1237757,
},
["Invocation du Vide"] = {
1237761,
},
["<DNT> Ping Bosses on Quest Accept"] = {
1237768,
},
["Invocation à échos"] = {
1237769,
1237770,
1238867,
},
["[DNT] Spawn Rifts"] = {
1237771,
},
["Tension maximale"] = {
1237772,
},
["Frénésie du lynx"] = {
1237774,
},
["Bague de l’âme brisée"] = {
1237777,
},
["Récupérer une table à dessin de calligraphie orque"] = {
1237782,
},
["Récupérer une petite assise de Suramar violette"] = {
1237783,
},
["Récupérer un tapis circulaire gilnéen"] = {
1237784,
},
["Récupérer un coussin de peintre de Lune-d’Argent"] = {
1237785,
},
["Récupérer une petite assise de Lune-d’Argent"] = {
1237786,
},
["Récupérer une assise de Lune-d’Argent triangulaire"] = {
1237788,
},
["Récupérer une assise de Lune-d’Argent circulaire"] = {
1237789,
},
["Récupérer un traversin de Lune-d’Argent"] = {
1237790,
},
["Récupérer des rideaux maintenus sur la gauche en cuir"] = {
1237791,
},
["Récupérer des rideaux fermés en cuir"] = {
1237792,
},
["Récupérer un cache-sommier en cuir"] = {
1237793,
},
["Récupérer des rideaux folkloriques maintenus ouverts"] = {
1237794,
},
["Récupérer des rideaux folkloriques fermés"] = {
1237795,
},
["Récupérer un cache-sommier folklorique durable"] = {
1237796,
},
["Récupérer un banc de repos en bois"] = {
1237797,
},
["Récupérer une fontaine imprégnée de Lumière"] = {
1237798,
},
["Récupérer une minuscule guirlande lumineuse gobeline chic"] = {
1237799,
},
["Récupérer une petite guirlande lumineuse gobeline chic"] = {
1237800,
},
["Récupérer une guirlande lumineuse gobeline chic affaissée"] = {
1237801,
},
["Récupérer une très longue guirlande lumineuse gobeline chic"] = {
1237802,
},
["Récupérer une longue guirlande lumineuse gobeline chic"] = {
1237803,
},
["[DNT] Test Sound Holy Retribution State Large Stereo"] = {
1237806,
},
["[DNT] Spawn 4 Unbound Soul"] = {
1237807,
},
["CONVERSATION 08 - GUARDS ARRIVE"] = {
1237808,
},
["Récupérer une assise de Suramar turquoise"] = {
1237809,
},
["Récupérer une assise de Suramar violette"] = {
1237810,
},
["Récupérer une petite assise de Suramar rouge"] = {
1237811,
},
["[DNT] Test Sound Holy Retribution State Large"] = {
1237813,
},
["[DNT] Test Sound Holy Retribution State Medium"] = {
1237814,
},
["CONVERSATION 09 - BOSS 2: ERASIUS SUNLASH"] = {
1237815,
},
["[DNT] Test Sound Holy Retribution State Small"] = {
1237816,
},
["[DNT] Draenei Home Portal"] = {
1237818,
},
["Shield Strength [DNT]"] = {
1237839,
},
["[DNT] Ping Nearby Cave Draenei"] = {
1237840,
1239602,
},
["Drain de bouclier"] = {
1237842,
1251306,
1254246,
},
["La faim"] = {
1237847,
},
["Lancer de véhicule de rocher"] = {
1237850,
},
["Je dois m’en assurer"] = {
1237851,
},
["Affichage du concentrateur"] = {
1237852,
},
["Frappe fissure-sol"] = {
1237855,
1237856,
},
["Étreinte de l’âme brisée"] = {
1237859,
},
["CONVERSATION 13: BOSS 4 - DEGENTRIUS - ON DEATH"] = {
1237867,
},
["[Do not use]Precast missile from tubes"] = {
1237870,
},
["[Do not use]Precast missile"] = {
1237872,
1240059,
},
["[DNT] Override Name: Tul'amar, Thrice-Exiled"] = {
1237873,
},
["NPE Mode Completed (DNT)"] = {
1237876,
},
["Surcharge télécommandée"] = {
1237881,
},
["[DNT] Phased Enraged Lapbug"] = {
1237883,
},
["Enfouissement…"] = {
1237884,
},
["Floraison d’épine"] = {
1237885,
1238467,
1238474,
},
["[DNT] Phased Creatures"] = {
1237890,
1237892,
},
["Rugissement brise-voile"] = {
1237893,
1238078,
1238079,
},
["Récupérer un chariot de colportage de Surwich"] = {
1237895,
},
["Récupérer un oreiller de fidèle de Sephraliss"] = {
1237896,
},
["Récupérer un oreiller de cou sephrak"] = {
1237897,
},
["Récupérer une table elfe circulaire"] = {
1237898,
},
["Récupérer un drapé mural élégant"] = {
1237899,
},
["Récupérer une fenêtre florale elfe"] = {
1237900,
},
["Récupérer une table majestueuse en bois clair"] = {
1237901,
},
["Porter une caisse amani"] = {
1237908,
},
["Inversion d’incantation d’image miroir invoquée"] = {
1237909,
},
["Derrière les lignes ennemies"] = {
1237913,
1237915,
1237916,
},
["Send Event and Private Conversation, conditioned [DNT]"] = {
1237917,
},
["[DNT] Timewalker's Might"] = {
1237921,
},
["[DNT] Add Need + Advert - Remove Weather Equipment"] = {
1237923,
},
["[DNT] Remove Weather Equipment"] = {
1237924,
},
["[DNT] Cancel \"Cosmetic Aura - Weather-Dependent\" auras"] = {
1237925,
},
["Disable DR Tracker"] = {
1237926,
},
["[DNT] Phased Souls"] = {
1237927,
},
["[DNT] Phase Flier Cosmetic"] = {
1237928,
},
["[DNT] Remix Intro Alt Skip"] = {
1237930,
},
["Brannmorphoseur éthérique"] = {
1237944,
1237975,
1240273,
},
["Costume de Brann Barbe-de-Bronze"] = {
1237945,
},
["Ensemble : tenue de parade de Braisevent"] = {
1237957,
},
["Ensemble : armure de traque temporelle"] = {
1237958,
},
["Ensemble : armure de la Lieuse-de-Vie"] = {
1237959,
},
["Ensemble : armure de Forteramure"] = {
1237960,
},
["Ensemble : armure de tourment"] = {
1237961,
},
["Ensemble : armure forge-sinistre"] = {
1237962,
},
["Appât à crabe des racines"] = {
1237963,
},
["Ensemble : tenue de combat à lames de bourreau"] = {
1237966,
},
["Ensemble : grande tenue des flammes infernales"] = {
1237967,
},
["Ensemble : armure du fouet de flammes"] = {
1237968,
},
["Ensemble : armure de tuerie d’ombres"] = {
1237969,
},
["Ensemble : habits de radiance incendiaire"] = {
1237970,
},
["Focalisation des arcanes"] = {
1237971,
1237977,
1242051,
1242083,
1248492,
1248493,
},
["Ensemble : armure de la vindicte du sang"] = {
1237972,
},
["Ensemble : tenue de combat au toucher mortel"] = {
1237973,
},
["Charge de tempo"] = {
1237978,
},
["Apparition de fleurs"] = {
1237981,
},
["Brannmorphoseur éthérien"] = {
1237983,
1237984,
},
["Brannmorphose"] = {
1237986,
},
["Transmorphose"] = {
1237987,
1237988,
},
["Brume mystique"] = {
1237990,
1238023,
1238029,
1284993,
},
["[DNT] [AUTOGEN] Collect 12PH_NightElf_INE01_Partition_Pillar.wmo - DO NOT USE - duplicate"] = {
1237995,
},
["[DNT] [AUTOGEN] Collect 12PH_NightElf_INE01_Partition_W_S.wmo - DO NOT USE - duplicate"] = {
1237996,
},
["[DNT] [AUTOGEN] Collect 12PH_NightElf_INE01_Partition_W_L.wmo - DO NOT USE - duplicate"] = {
1237997,
},
["[DNT] [AUTOGEN] Collect 12PH_NightElf_INE01_Partition_W_L_Arch.wmo - DO NOT USE - duplicate"] = {
1237998,
},
["Ethereal Control Zone 01 Visual [DNT]"] = {
1238001,
1319510,
},
["Fuite des arcanes"] = {
1238002,
},
["Collect [DNT] Silvermoon Round Interior Pillar - DO NOT USE - duplicate"] = {
1238004,
},
["Ethereal Control Zone 02 Visual [DNT]"] = {
1238005,
},
["Ethereal Control Zone 03 Visual [DNT]"] = {
1238006,
},
["Collect [DNT] Silvermoon Interior Wall - DO NOT USE - duplicate"] = {
1238007,
},
["Collect [DNT] Silvermoon Interior Narrow Wall - DO NOT USE - duplicate"] = {
1238008,
},
["Potion de soins revigorante"] = {
1238009,
1238010,
},
["Q05 - Ritual of Severing Vehicle - Shul'ka Warding 03 - Ward VFX [DNT]"] = {
1238012,
},
["Incandescence de sorcelame"] = {
1238015,
1238016,
},
["Summon Portal [DNT]"] = {
1238018,
1247186,
},
["[DNT] 11.2 - Karesh - Tazavesh - Dome - Sound Squisher"] = {
1238021,
},
["Folie de la faille"] = {
1238024,
1245007,
1264756,
1264757,
1264780,
1264782,
1264975,
1268901,
1268905,
1268994,
1268995,
1275637,
},
["La main dans le sac"] = {
1238027,
},
["C’est reparti !"] = {
1238028,
},
["Je ne vais… pas m’en sortir…"] = {
1238035,
},
["Je vais vous arranger ça."] = {
1238036,
},
["[DNT] Snack"] = {
1238037,
},
["Hé ! Méfiez-vous."] = {
1238038,
},
["Ne restez pas là !"] = {
1238040,
},
["Frappe ionisante"] = {
1238042,
},
["Don d’Aln"] = {
1238045,
},
["C’est passé trop près à mon goût !"] = {
1238046,
},
["Allez, on donne tout !"] = {
1238048,
},
["Le vieux Brann vous couvre !"] = {
1238049,
},
["Cosmetic - Submerged/Emerge"] = {
1238051,
},
["Courroux de la mère"] = {
1238053,
1287244,
1287248,
1298367,
1298369,
1301120,
1301122,
1302337,
1302338,
1302339,
1302340,
1302364,
1302365,
1302366,
1302367,
1302368,
1307505,
1307510,
1307537,
1311037,
1318608,
},
["Pick Event [DNT]"] = {
1238054,
},
["Sentinelle distraite"] = {
1238055,
},
["Rituel de division"] = {
1238056,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_Workbench02.m2"] = {
1238059,
},
["Aiguillons sporiques"] = {
1238084,
1238085,
},
["Q1 Indicator [DNT]"] = {
1238086,
},
["Q2 Indicator [DNT]"] = {
1238087,
},
["Piétinement hargneux"] = {
1238091,
},
["Q01 - See En'liahn's Rift Madness Aura [DNT]"] = {
1238093,
},
["Bestial"] = {
1238100,
},
["Trappeur"] = {
1238102,
},
["Riche"] = {
1238103,
},
["Lancer d’objet"] = {
1238113,
},
["[DNT] Affix Placard"] = {
1238136,
},
["Bobine d’énergie"] = {
1238137,
},
["Push Loot Arcane Transfer Staff (DNT)"] = {
1238138,
},
["Pollinisation du luméclat"] = {
1238158,
},
["Récupérer la tête de la mère des couvées"] = {
1238162,
},
["Pyromaîtrise"] = {
1238171,
1238187,
},
["Déferlement de pollen"] = {
1238173,
},
["Évènement de collecte/butin"] = {
1238174,
1238179,
1238184,
1238192,
1238195,
1238196,
1238199,
1238248,
1247416,
1247417,
1270338,
1270345,
1270397,
1289955,
1290050,
1290051,
1290067,
1290068,
1290072,
1290074,
1290076,
1290603,
1291704,
1292237,
1292240,
1292241,
},
["[DNT] Teleport to Freehold"] = {
1238188,
1238191,
},
["Terre perforante"] = {
1238189,
1238231,
},
["Floraison effrénée"] = {
1238190,
1238200,
1238203,
1255420,
},
["Fente instable"] = {
1238206,
1238210,
1238228,
},
["[DNT] Cancel Aura - Need/Advert - Weather Equip Removal"] = {
1238208,
},
["[DNT] Cancel Need/Advert aura on removal (timed)"] = {
1238209,
},
["PH"] = {
1238211,
1238212,
},
["Le Gouffre intérieur"] = {
1238213,
},
["Transport de barils d’Arcandor"] = {
1238227,
},
["Tir de graine"] = {
1238232,
},
["Nœud"] = {
1238239,
},
["Summon Guardians [DNT]"] = {
1238245,
},
["Invocation de Zul’jarra"] = {
1238246,
},
["Encounter Done (DNT)"] = {
1238253,
},
["Le Puits de l’aube"] = {
1238254,
1242592,
},
["Esprit tournoyant"] = {
1238255,
1320845,
},
["Écho de Xal’atath, lame de l’Empire noir"] = {
1238260,
},
["Bond griffépine"] = {
1238261,
1238262,
1238263,
1269123,
1269126,
},
["Puissance montante"] = {
1238266,
},
["Jeune horreur de l’effroi"] = {
1238270,
},
["Guetteur impartial"] = {
1238271,
},
["Terreur pénombrale"] = {
1238272,
},
["Rha’Dahr"] = {
1238273,
},
["Observateur, bébé (bleu) (sans icône)"] = {
1238274,
},
["Zieuteur Gaz’kreth Jr."] = {
1238275,
},
["Sagesse ancestrale"] = {
1238279,
},
["Acarus siphoneur xantheux"] = {
1238282,
},
["Jimmy"] = {
1238283,
},
["Acarus siphoneur cyan"] = {
1238284,
},
["Brève agonie"] = {
1238286,
},
["Porter un bol vide"] = {
1238288,
1249993,
},
["Préméditation fatale"] = {
1238295,
},
["Décaleur vitriolique"] = {
1238328,
},
["Ver cosmique – Bestiole (rouge)"] = {
1238329,
},
["Palek’ti, la Bouche du néant"] = {
1238330,
},
["Décaleur scintillant"] = {
1238331,
},
["Jeune raie cosmique gracieuse"] = {
1238332,
},
["Lumière cosmique"] = {
1238333,
},
["Sao’rhon"] = {
1238334,
},
["Jeune raie cosmique fouineuse"] = {
1238335,
},
["Vole-Crépuscule"] = {
1238336,
},
["Monsieur Longues-Pattes"] = {
1238337,
},
["Heka’Tarnos, semeur de Discorde"] = {
1238338,
},
["Récupérer une bibliothèque de Val’sharah"] = {
1238339,
},
["Récupérer une petite bibliothèque de Val’sharah"] = {
1238340,
},
["Genouillée cuivrée"] = {
1238341,
},
["Récupérer une table de cuisine kaldorei"] = {
1238342,
},
["Récupérer une bassine kaldorei"] = {
1238343,
},
["[DNT] [AUTOGEN] Add Decor 1696 To Storage"] = {
1238344,
},
["Récupérer des boissons du Zocalo"] = {
1238345,
},
["Genouillée céruléenne"] = {
1238346,
},
["Récupérer un coussin raccommodé rond"] = {
1238347,
},
["Récupérer un traversin raccommodé"] = {
1238348,
},
["Récupérer une fenêtre en bois cloutée de fer"] = {
1238349,
},
["Récupérer une assise charmante"] = {
1238350,
},
["Récupérer une assise charmante à carreaux"] = {
1238351,
},
["Récupérer un four de Totem-du-Tonnerre"] = {
1238352,
},
["Récupérer un foyer de vieux loup"] = {
1238353,
},
["Récupérer un parchemin enroulé"] = {
1238355,
},
["Fureur tonnellesque"] = {
1238362,
},
["Récupérer le tableau « Aspects dans les nuages »"] = {
1238364,
},
["[DNT] Cosmetic - Use (flying compat)"] = {
1238365,
},
["Rayons lumegueule"] = {
1238368,
1238463,
},
["Récupérer le tableau « Cascade natale »"] = {
1238371,
},
["Récupérer une petite bibliothèque de Lune-d’Argent"] = {
1238372,
},
["Récupérer une vitrine sin’dorei"] = {
1238374,
1285933,
},
["Récupérer un rayonnage de bibliothèque de Lune-d’Argent"] = {
1238375,
},
["Récupérer un candélabre elfe de sang"] = {
1238377,
},
["Récupérer une chaise de Lune-d’Argent en bois"] = {
1238378,
},
["Récupérer une caisse de stockage du Reliquaire"] = {
1238379,
},
["Récupérer un tapis sin’dorei rectangulaire"] = {
1238380,
},
["Récupérer un tapis sin’dorei long"] = {
1238381,
},
["Récupérer un tapis sin’dorei circulaire"] = {
1238382,
},
["[DNT] Put on a raincloak (neighborhood watch)"] = {
1238383,
},
["Récupérer une table de Lune-d’Argent circulaire"] = {
1238385,
},
["Récupérer une longue table de Lune-d’Argent"] = {
1238388,
},
["Récupérer une réplique de taupe mécanique sombrefer"] = {
1238389,
},
["Récupérer un arbre du Voile d’hiver"] = {
1238390,
},
["Récupérer une collection de textes sacrés arathis"] = {
1238391,
},
["Récupérer une coupe ornée de joyaux du conseiller"] = {
1238393,
},
["Récupérer de la littérature de Dornogal"] = {
1238394,
},
["Récupérer de la littérature de Taelloch"] = {
1238395,
},
["Récupérer de la littérature de Gundargaz"] = {
1238396,
},
["Récupérer des campanules pourpres sauvages"] = {
1238397,
},
["Récupérer des campanules pourpres élevées"] = {
1238398,
},
["Récupérer des campanules pourpres courbées"] = {
1238399,
},
["Récupérer un plant de laitue algari"] = {
1238400,
},
["Récupérer une roue de la C.H.A.N.C.E. du Gallagio"] = {
1238401,
},
["Récupérer une fusée sans turbopropulsion"] = {
1238402,
},
["[DNT] [AUTOGEN] Collect Relaxing Goblin Beach Chair with Cup Gripper - DO NOT USE - new asset"] = {
1238403,
},
["Récupérer un pouf de Terremine"] = {
1238404,
},
["Récupérer un lit confortable à quatre tubes"] = {
1238405,
},
["Récupérer une bibliothèque de Terremine"] = {
1238406,
},
["Récupérer un flamant rose décoratif « élégant »"] = {
1238407,
},
["Récupérer une cuve rapiécée rouillée"] = {
1238408,
},
["Récupérer un parapluie gobelin renforcé"] = {
1238409,
},
["Récupérer une étagère murale de Terremine"] = {
1238410,
},
["Récupérer un banc boulonné oxydé"] = {
1238411,
},
["Récupérer une chaise de Terremine à ressorts"] = {
1238412,
},
["Récupérer une table ronde de Terremine"] = {
1238413,
},
["Récupérer un tonneau de feu de poubelle"] = {
1238414,
},
["Placer une guirlande lumineuse gobeline chic dans la réserve"] = {
1238415,
},
["Collect [DNT] Spring-Powered Pointer - DO NOT USE - new asset coming"] = {
1238416,
},
["Récupérer une clôture de Terremine"] = {
1238417,
},
["Récupérer un piquet de Terremine"] = {
1238418,
},
["Récupérer un réverbère parfaitement fiable de Terremine"] = {
1238419,
},
["Récupérer un tonneau de stockage couvert de rouille"] = {
1238420,
},
["Récupérer une caisse de stockage couverte de rouille"] = {
1238422,
},
["Récupérer un coffre de stockage à roue dentée"] = {
1238423,
},
["Récupérer une fontaine avec turbopropulsion"] = {
1238424,
},
["Récupérer un étal de marché de Terremine"] = {
1238425,
},
["Récupérer un assortiment de prédateur kaheti"] = {
1238426,
},
["Récupérer un lierre d’angle rampant"] = {
1238427,
},
["Récupérer un petit buisson de buis"] = {
1238428,
},
["Récupérer un petit amas de pavots"] = {
1238429,
},
["Récupérer un candélabre elfe de sang enchanté"] = {
1238430,
},
["Récupérer le tableau « Lisière de Val’sharah »"] = {
1238431,
},
["Récupérer un tome d’intrigue de Lune-d’Argent"] = {
1238432,
},
["Récupérer une boîte en bois ombreforge"] = {
1238433,
},
["Récupérer un panier en osier"] = {
1238434,
},
["Récupérer un panier en osier vide"] = {
1238435,
},
["Récupérer un lit robuste en bois"] = {
1238437,
},
["Plongeon rasoir"] = {
1238439,
1238440,
},
["[DNT] Channel: Infuse Area With Void"] = {
1238441,
},
["[DNT] Hydra Head 1 Cosmetic Channel"] = {
1238452,
},
["How to Train Your Protegee Path Decision - 1 (Farstrider) (DNT)"] = {
1238455,
},
["How to Train Your Protegee Path Decision - 2 (Blood Knight) (DNT)"] = {
1238456,
},
["How to Train Your Protegee Path Decision - 3 (Magister) (DNT)"] = {
1238457,
},
["[DNT] Hydra Head 2 Cosmetic Channel"] = {
1238458,
},
["11.2 Delves - Ethereals - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
1238459,
},
["Tether Pull Trigger [DNT]"] = {
1238460,
1245954,
},
["[DNT] Hydra Head 3 Cosmetic Channel"] = {
1238461,
},
["Frappes balafrées"] = {
1238462,
},
["Niveau du monde héroïque"] = {
1238465,
1238841,
1238853,
1238860,
1238870,
1241193,
},
["[DNT] [AUTOGEN] Collect Schmancy Goblin String Lights - DO NOT USE"] = {
1238470,
},
["[DNT] [AUTOGEN] Collect Chair for Testing Decor Limits - do not use"] = {
1238471,
},
["[DNT] [AUTOGEN] Collect Chair - do not use"] = {
1238472,
},
["Récupérer un cercueil robuste en bois"] = {
1238473,
},
["Récupérer un cercueil ouvert en bois"] = {
1238475,
},
["Récupérer un couvercle de cercueil en bois"] = {
1238476,
},
["Récupérer une porte intérieure robuste en bois"] = {
1238477,
},
["Récupérer une fenêtre de Comté-de-l’Or"] = {
1238478,
},
["Récupérer un perchoir de griffon"] = {
1238479,
},
["Récupérer un petit plateau de fruits"] = {
1238480,
},
["Récupérer une grande fontaine en pierre"] = {
1238481,
},
["Récupérer une petite fontaine en pierre"] = {
1238482,
},
["Collect [DNT] Stormwind Interior Pillar - DO NOT USE"] = {
1238483,
},
["Collect [DNT] Stormwind Interior Wall - DO NOT USE"] = {
1238484,
},
["Collect [DNT] Stormwind Interior Doorway - DO NOT USE"] = {
1238485,
},
["Collect [DNT] Stormwind Interior Narrow Wall - DO NOT USE"] = {
1238486,
},
["Récupérer un présentoir de marché vide de Hurlevent"] = {
1238487,
},
["Période de fringale"] = {
1238488,
1238495,
},
["Récupérer un présentoir de vente de haricots de Hurlevent"] = {
1238489,
},
["Récupérer un présentoir de vente de produits de Hurlevent"] = {
1238490,
},
["Récupérer un présentoir de vente d’épices de Hurlevent"] = {
1238491,
},
["Récupérer un cadeau de Gilnéas"] = {
1238492,
},
["Récupérer un mur de bibliothèque caché"] = {
1238493,
},
["Récupérer un laurier charmant"] = {
1238494,
},
["Récupérer une table couverte en bois"] = {
1238496,
},
["Collect [DNT] Sturdy Wooden Table - DO NOT USE"] = {
1238497,
},
["Récupérer une table robuste en bois"] = {
1238498,
},
["Récupérer une bibliothèque robuste en bois"] = {
1238500,
},
["Récupérer une grande bibliothèque robuste en bois"] = {
1238501,
},
["Charme tressé"] = {
1238502,
},
["Récupérer une tente robuste de plein air"] = {
1238503,
},
["Récupérer une tente-abri robuste"] = {
1238504,
},
["Récupérer un chariot bâché robuste"] = {
1238505,
},
["Récupérer un chariot ouvert robuste"] = {
1238506,
},
["Récupérer un chariot couvert robuste"] = {
1238507,
},
["Récupérer le tableau « Lever de soleil sur le canyon »"] = {
1238508,
},
["Récupérer une étagère robuste en bois"] = {
1238509,
},
["Récupérer un puits solide"] = {
1238510,
},
["Récupérer une brouette robuste en bois"] = {
1238511,
},
["Collect [DNT] Sturdy Wooden Interior Pillar - DO NOT USE"] = {
1238512,
},
["[DNT] [AUTOGEN] Collect Plain Interior Wall - DO NOT USE"] = {
1238513,
},
["Collect {DNT] Plain Interior Doorway - DO NOT USE"] = {
1238514,
},
["[DNT] [AUTOGEN] Collect Plain Interior Narrow Wall - DO NOT USE"] = {
1238515,
},
["Récupérer un pilier intérieur robuste en bois"] = {
1238516,
},
["Récupérer un mur intérieur simple"] = {
1238517,
},
["Récupérer une porte intérieure simple"] = {
1238519,
},
["Récupérer un mur intérieur étroit simple"] = {
1238520,
},
["Récupérer une penderie de Suramar"] = {
1238521,
},
["Récupérer un bureau sin’dorei studieux"] = {
1238522,
},
["Récupérer un foyer à défenses"] = {
1238523,
},
["[DNT] [AUTOGEN] Collect Orgrimmar Interior Wall - DO NOT USE"] = {
1238524,
},
["Récupérer une toile d’araignée de plafond"] = {
1238525,
},
["Récupérer une toile d’araignée en forme de tente"] = {
1238526,
},
["Récupérer une petite toile d’araignée pendante"] = {
1238527,
},
["Récupérer une grande toile d’araignée pendante"] = {
1238528,
},
["Récupérer une toile d’araignée de pilier"] = {
1238529,
},
["Récupérer un grand tambour de Haut-Roc"] = {
1238530,
},
["Récupérer une clôture taurène en cuir"] = {
1238531,
},
["Récupérer un piquet tauren"] = {
1238532,
},
["Récupérer une marmite de soupe taurène"] = {
1238533,
},
["Récupérer du maïs séché du lais Eau-Pâle"] = {
1238534,
},
["Récupérer une bibliothèque abandonnée"] = {
1238535,
},
["Inoculation de la poudre d’Aln"] = {
1238538,
1239029,
1285991,
},
["Récupérer une lanterne de navire sombre"] = {
1238539,
},
["Récupérer un tambour rituel zandalari"] = {
1238542,
},
["Récupérer un bougeoir zandalari"] = {
1238543,
},
["Récupérer une lampe-crâne embrasée zandalari"] = {
1238544,
},
["Récupérer une clôture de Zuldazar"] = {
1238545,
},
["Récupérer un piquet de Zuldazar"] = {
1238546,
},
["Récupérer Akunda la Tapisserie"] = {
1238547,
},
["Récupérer une tapisserie zanchuli"] = {
1238548,
},
["[DNT] [AUTOGEN] Collect Partition Doorway (WMO) - DO NOT USE"] = {
1238549,
},
["[DNT] [AUTOGEN] Collect Partition Pillar (WMO) - DO NOT USE"] = {
1238550,
},
["Récupérer un lit de Karabor"] = {
1238551,
},
["Récupérer une bibliothèque draenique"] = {
1238552,
},
["Récupérer une topiaire draenique sphérique"] = {
1238553,
},
["Récupérer un coffre de stockage draenique"] = {
1238556,
},
["Récupérer un lustre en draenéthyste"] = {
1238557,
},
["Récupérer un brasero sombrefer"] = {
1238558,
},
["Récupérer une tente d’exploration sombrefer"] = {
1238559,
},
["Récupérer un plat de personne affamée"] = {
1238560,
},
["Récupérer une tempête de livres de la Tirisgarde"] = {
1238561,
},
["Récupérer un banc orc en bois"] = {
1238562,
},
["Récupérer une marmite de Draenor"] = {
1238563,
},
["Récupérer des lits superposés rochenoires"] = {
1238564,
},
["Récupérer un coffre renforcé rochenoire"] = {
1238565,
},
["Récupérer un bougeoir d’Orgrimmar"] = {
1238566,
},
["Récupérer un emblème de bataille de la Horde"] = {
1238567,
},
["Récupérer un râtelier d’armes rochenoires"] = {
1238568,
},
["Récupérer une arme de forge orque"] = {
1238569,
},
["Récupérer une bibliothèque loup-de-givre"] = {
1238570,
},
["Récupérer un brasero de signal de Durotar"] = {
1238571,
},
["Récupérer un brasero suspendu de Durotar"] = {
1238573,
},
["Récupérer un piquet orc"] = {
1238574,
},
["Récupérer un repose-pieds chanteguerre"] = {
1238575,
},
["Récupérer une table ronde loup-de-givre"] = {
1238576,
},
["Récupérer un fourneau collectif orc"] = {
1238577,
},
["Récupérer une cible de lancer de haches loup-de-givre"] = {
1238578,
},
["Récupérer le tableau « L’archimage déchu »"] = {
1238579,
},
["Récupérer le tableau « La dernière étude »"] = {
1238580,
},
["Bouclier épineux"] = {
1238581,
1238588,
},
["Récupérer le tableau « Nuit sur le domaine des Joyaux »"] = {
1238582,
},
["Récupérer une chaise à haut dossier elfique ancienne"] = {
1238585,
},
["Récupérer un totem de Haut-Roc"] = {
1238586,
},
["Récupérer un brasero de Totem-du-Tonnerre"] = {
1238587,
},
["Récupérer un canoë taureau-de-pierre"] = {
1238589,
},
["Récupérer un panier du lais Eau-Pâle"] = {
1238590,
},
["Récupérer un petit tambour de Haut-Roc"] = {
1238591,
},
["Collect [DNT] Tauren Hanging Brazier - DO NOT USE - new asset"] = {
1238592,
},
["Récupérer un brasero de brave-guerrier"] = {
1238593,
},
["Récupérer un filet de Courbe-Rive"] = {
1238594,
},
["Récupérer une jarre de Courbe-Rive"] = {
1238595,
},
["Récupérer un coffre de stockage tauren"] = {
1238596,
},
["Récupérer un coffre de stockage de Corne-Céleste"] = {
1238597,
},
["Récupérer un moulin à vent vertical tauren"] = {
1238598,
},
["Récupérer une bannière de la reine banshee"] = {
1238599,
},
["Récupérer un tonneau ficelé de Lordaeron"] = {
1238600,
},
["Récupérer une bonbonne de peste inerte"] = {
1238601,
},
["Récupérer une chaise de Tirisfal en bois"] = {
1238602,
},
["Récupérer une chaise réprouvée à pointes"] = {
1238603,
},
["Récupérer une caisse ficelée de Lordaeron"] = {
1238604,
},
["Récupérer une caisse ficelée de Lordaeron ouverte"] = {
1238605,
},
["Récupérer une lanterne de Lordaeron"] = {
1238606,
},
["Récupérer une lanterne de Lordaeron suspendue"] = {
1238608,
},
["Récupérer une lanterne de chancrefeu"] = {
1238609,
},
["Récupérer une lanterne de chancrefeu suspendue"] = {
1238610,
},
["Récupérer une table réprouvée cloutée"] = {
1238612,
},
["Récupérer une table de planification de guerre réprouvée"] = {
1238613,
},
["Récupérer une table longue réprouvée"] = {
1238614,
},
["Récupérer une grande tente de guerre réprouvée"] = {
1238615,
},
["Récupérer une petite tente de guerre réprouvée"] = {
1238616,
},
["Récupérer un bougeoir de Lordaeron"] = {
1238618,
},
["Récupérer un bougeoir de chancrefeu"] = {
1238619,
},
["Récupérer une torche de Lordaeron"] = {
1238620,
},
["Récupérer une torche de chancrefeu"] = {
1238621,
},
["Récupérer un coffre à pointes de Fossoyeuse"] = {
1238622,
},
["Récupérer un râtelier d’armes à pointes de Lordaeron"] = {
1238624,
},
["Récupérer un plat de homard à la mode de Boralus"] = {
1238625,
},
["Rafale de graines"] = {
1238626,
1238630,
1238638,
1238642,
},
["Récupérer un lit zandalari doré"] = {
1238627,
},
["Récupérer un banc troll usé"] = {
1238628,
},
["Récupérer une bibliothèque de Gonk"] = {
1238629,
},
["Récupérer un pousse-pousse zandalari"] = {
1238631,
},
["Récupérer un tabouret de Zuldazar"] = {
1238632,
},
["Récupérer une forge de Dazar’alor"] = {
1238633,
},
["Récupérer le gong doré de Bwonsamdi"] = {
1238634,
},
["Collect [DNT] Zuldazar Cook's Griddle - DO NOT USE"] = {
1238635,
1250577,
},
["Récupérer une idole de Rezan, le Loa des rois"] = {
1238637,
},
["Récupérer une idole de Pa’ku, la divinité des vents"] = {
1238639,
},
["Récupérer une tonnelle pliante de Dazar’alor"] = {
1238641,
},
["Récupérer un petit masque de Bwonsamdi, le Loa des tombes"] = {
1238643,
},
["Récupérer un autel doré de Loa"] = {
1238645,
},
["Collect [DNT] Zandalari Wall Shelf - DO NOT USE"] = {
1238646,
},
["Récupérer une table zandalari dorée"] = {
1238647,
},
["Communion avec la nature"] = {
1238648,
},
["Récupérer une tente de Dazar’alor rouge"] = {
1238649,
},
["Récupérer un tome venthyr des péchés non pardonnés"] = {
1238650,
},
["Récupérer un cercueil de Brill"] = {
1238651,
},
["Récupérer un couvercle de cercueil de Brill"] = {
1238652,
},
["Récupérer une clôture de Lordaeron"] = {
1238653,
},
["Récupérer un piquet de Lordaeron"] = {
1238654,
},
["[DNT] [AUTOGEN] Collect Green Book of Runes - DO NOT USE"] = {
1238655,
},
["Récupérer une chaise cloutée en bois"] = {
1238657,
},
["Récupérer une table de cuisson pandarène"] = {
1238658,
},
["Récupérer un mur pandaren en pierre"] = {
1238659,
},
["Récupérer un siège curule pandaren"] = {
1238661,
},
["Récupérer une table pandarène carrée"] = {
1238662,
},
["Récupérer une table pandarène en bois"] = {
1238663,
},
["Récupérer un lit gilnéen en bois"] = {
1238664,
},
["Récupérer un banc gilnéen"] = {
1238665,
},
["Récupérer un chaudron gilnéen"] = {
1238666,
},
["Récupérer un poulailler worgen"] = {
1238667,
},
["[DNT] [AUTOGEN] Collect Gilnean Problem Solver - Do Not Use - Updated Asset Available"] = {
1238668,
},
["Récupérer un baril de fête gilnéen"] = {
1238669,
},
["Récupérer une lampe zandalari en pierre"] = {
1238670,
},
["Récupérer un grand masque de Bwonsamdi, le Loa des tombes"] = {
1238671,
},
["Forme amalgamée"] = {
1238672,
},
["Generic - Root Self: 30 seconds (Hufton)"] = {
1238674,
},
["Prédation souterraine"] = {
1238677,
},
["Volonté givre-liée"] = {
1238680,
},
["Marche de l’éther"] = {
1238684,
},
["Festin de détresse"] = {
1238687,
1238725,
1249737,
},
["Éclats de verre du Vide"] = {
1238693,
},
["Arpente-racine : retour"] = {
1238695,
},
["Barrière de verre du Vide"] = {
1238697,
},
["Culture invasive"] = {
1238698,
},
["Rapport de Léona à Vérana à propos d’Adarus"] = {
1238707,
},
["Tenue d’inquisition épique"] = {
1238717,
},
["Tenue d’inquisition rare"] = {
1238718,
},
["Inquisition légendaire"] = {
1238722,
},
["Tenue épique"] = {
1238723,
},
["Tenue d’inquisition commune"] = {
1238724,
},
["Basilic de scories"] = {
1238729,
},
["Récupérer une chaise d’Orgrimmar"] = {
1238730,
},
["Récupérer un brasero robuste"] = {
1238731,
1244146,
},
["Enchaînement d’essence"] = {
1238737,
},
["[DNT] Vote To Abandon Stun Visual - LSH"] = {
1238738,
},
["Sculpte-âme"] = {
1238739,
},
["Danse de l’éther"] = {
1238741,
1238745,
1238748,
},
["Section de cheville"] = {
1238744,
},
["Rainure rénale"] = {
1238747,
},
["Ponction hépatique"] = {
1238749,
},
["Récupérer un brasero élevé de Mur-de-Givre"] = {
1238752,
},
["Récupérer une charrette à bras haranir robuste"] = {
1238753,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Storage_Handcart02.m2"] = {
1238754,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Special_GreatVault02.m2"] = {
1238755,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Storage_RowBoat_Oar01.m2"] = {
1238756,
},
["Récupérer une coiffeuse enchantée élégante"] = {
1238757,
},
["Effigie de famine"] = {
1238760,
},
["Décharge de siphon"] = {
1238761,
1238762,
1238763,
},
["Lance briseterre"] = {
1238779,
1238780,
1238781,
1238782,
},
["[DNT] Ping Sheep"] = {
1238783,
},
["11.2 Delves - Ethereals - AI Behavior: Levitate (Hufton)"] = {
1238786,
},
["Chaudron des échos"] = {
1238789,
},
["Gouffres surchargés"] = {
1238795,
},
["Légendes perdues - terminé"] = {
1238797,
},
["[DNT] Sound - Sound Bus Override - Open World Player Sound Reduction"] = {
1238806,
},
["Oculus démoniaque"] = {
1238810,
},
["[DNT] Ping Sheep Dog"] = {
1238812,
},
["Type d’adversaire et contrôle des foules"] = {
1238815,
},
["[DNT] Azerite Shader"] = {
1238822,
},
["Faucon-dragon spectral rapide"] = {
1238827,
},
["Barrage d’écho"] = {
1238834,
1238838,
1238844,
1238869,
1238872,
1238906,
},
["[DNT] Transparent VFX Ghostly Cosmetic"] = {
1238839,
},
["Frappe fractionnée"] = {
1238840,
},
["Hymne du départ"] = {
1238846,
1238848,
},
["DNT 11.1.5 Repeatable Event - Dastardly Duos - FIXUP  Reset Stats and Scores"] = {
1238850,
},
["Maîtrise : Monstre intérieur"] = {
1238855,
},
["Niveau du monde normal"] = {
1238856,
1238862,
1305100,
},
["Racines frénétiques"] = {
1238857,
},
["[DNT] Cosmetic Saptor Jump Charge"] = {
1238863,
},
["[DNT] Cosmetic Grovecrawler Spit Missile Dest"] = {
1238877,
},
["Nappe de brume concentrée"] = {
1238883,
},
["Tell Player Send Farstrider Event (DNT)"] = {
1238887,
},
["Send Farstrider Defeat Event (DNT)"] = {
1238888,
},
["[DNT] Cosmetic Hydra Beam Channel"] = {
1238889,
},
["Send Blood Knight Defeat Event (DNT)"] = {
1238893,
},
["Tell Player Send Blood Knight Event (DNT)"] = {
1238894,
},
["Les protections"] = {
1238899,
},
["Maîtrise du tombeau"] = {
1238900,
1238902,
},
["Chef-d’œuvre"] = {
1238903,
1271387,
},
["[DNT] Emote WorkNoSheathe + Cloud"] = {
1238905,
},
["Lancer un trait de bois clair"] = {
1238911,
},
["Moissonneur flottant"] = {
1238913,
},
["Petit bouton rouge"] = {
1238914,
1238939,
1238940,
1246977,
},
["Camarade des neiges minuscule"] = {
1238915,
},
["[DNT] Flying Enabled"] = {
1238916,
},
["Activation de conduit"] = {
1238924,
1238928,
},
["Récupérer un chevet d’Orgrimmar"] = {
1238933,
},
["Récupérer un coffre durable en bois"] = {
1238935,
},
["Récupérer un large canapé charmant"] = {
1238936,
},
["Récupérer un placard renforcé de fer"] = {
1238937,
},
["Récupérer un foyer du pavillon du Traqueur"] = {
1238938,
},
["Invocation de piège gobelin"] = {
1238941,
},
["Projectile trappeur"] = {
1238942,
1238952,
1238953,
},
["Colère d’Aln’hara"] = {
1238946,
1239054,
},
["Zappé !"] = {
1238947,
},
["Récupérer une pierre de lune runique de tisse-rêves"] = {
1238948,
},
["Récupérer un bureau de travail en bois"] = {
1238949,
},
["[DNT] [AUTOGEN] Collect Cornerstone 02 - DO NOT USE"] = {
1238950,
},
["Fusion osseuse"] = {
1238954,
1238956,
1238960,
1238964,
1238968,
},
["Un personnage venu d’ailleurs apparaît !"] = {
1238961,
1238966,
1238967,
1239693,
1241045,
1241046,
1241047,
},
["Les renforts arrivent !"] = {
1238963,
1241048,
},
["DNT Rally Portal"] = {
1238965,
},
["Serment vengeur"] = {
1238975,
1238976,
1238977,
1238980,
1238984,
1238985,
1239135,
1239136,
},
["Eagle Event [DNT]"] = {
1238986,
},
["[DNT] Wayward Sheep"] = {
1238988,
},
["Cueillette de baies"] = {
1239001,
},
["[dnt] Cosmetic - Fly and Use"] = {
1239005,
},
["Récupérer un lit à défenses d’Orgrimmar"] = {
1239012,
},
["Récupérer un miroir sur pied renforcé de fer"] = {
1239013,
},
["Récupérer une fenêtre de Suramar ombragée"] = {
1239014,
},
["Récupérer une fenêtre de Suramar élaborée"] = {
1239015,
},
["Récupérer une fenêtre ocre octogonale"] = {
1239016,
},
["Récupérer une fenêtre ocre d’hydromellerie"] = {
1239017,
},
["Récupérer une fenêtre ocre ornée"] = {
1239018,
},
["[DNT] [AUTOGEN] Collect Cornerstone 01 - DO NOT USE"] = {
1239019,
},
["<DNT> Transform Scale"] = {
1239025,
},
["<DNT> Transform Scale Large"] = {
1239026,
},
["Retombées du Vide"] = {
1239036,
1239037,
1239039,
},
["Channeling (DNT)"] = {
1239042,
1239043,
},
["Banc de saumons"] = {
1239051,
1239053,
1239214,
1239218,
},
["Sixième sens"] = {
1239058,
1239120,
1239121,
1239122,
1239151,
},
["Siphoned Already! [DNT]"] = {
1239063,
},
["Délicieux bouquet"] = {
1239067,
},
["Captured Cultist (DNT)"] = {
1239070,
1239071,
1239163,
},
["Apprendre à fabriquer le jouet : Écho de Xal’atath, lame de l’Empire noir"] = {
1239072,
1239110,
},
["Determine Targets for Kill Credit [DNT]"] = {
1239076,
1270482,
1289060,
},
["Tir à la cheville"] = {
1239079,
},
["Aspect de la fin"] = {
1239080,
1239111,
1239112,
1239119,
1239128,
1239129,
1239167,
1239183,
},
["Arme mineure"] = {
1239091,
1239276,
1239282,
},
["Bourrasques"] = {
1239099,
1241004,
1241007,
1241008,
1241009,
},
["Transposeur de l’Ombre-Garde"] = {
1239107,
},
["Assourdissant"] = {
1239117,
},
["[DNT] Cosmetic - Sleeping Murloc"] = {
1239118,
},
["Fall go splat [DNT]"] = {
1239124,
1239125,
},
["Quelque chose ne va pas."] = {
1239126,
},
["Calme cosmique"] = {
1239134,
},
["Brûlure cosmique"] = {
1239137,
},
["Surgisseur de Lumière du Vide"] = {
1239138,
1245962,
1247592,
1247593,
1247594,
1248162,
1248163,
1248462,
1248463,
},
["[DNT] Magical Mischief"] = {
1239140,
},
["P’tit Daz’ti"] = {
1239142,
},
["Conclusion critique"] = {
1239144,
},
["Vous voulez ma hache ?"] = {
1239145,
1239147,
},
["Invitation à Zul’Aman"] = {
1239146,
},
["Surcharge…"] = {
1239148,
},
["Bénédiction : Pression de Nalorakk"] = {
1239152,
1239223,
1239295,
},
["Blessures plus profondes"] = {
1239153,
},
["Voie de l’Omni-dévoreur"] = {
1239155,
},
["Bénédiction : Ruse d’Halazzi"] = {
1239158,
1239217,
1239293,
},
["Récupérer un mur intérieur de Bel’ameth"] = {
1239159,
},
["Récupérer un pilier intérieur rond de Bel’ameth"] = {
1239160,
},
["Récupérer une porte intérieure de Bel’ameth"] = {
1239161,
},
["Récupérer un mur intérieur étroit de Bel’ameth"] = {
1239162,
},
["Bénédiction : Trombe d’Akil’zon"] = {
1239164,
1239215,
1239292,
},
["Débordement élémentaire"] = {
1239170,
},
["Bénédiction : Semperardent de Jan’alai"] = {
1239171,
1239180,
1239181,
1239220,
1239294,
},
["Boule de neige qui roule"] = {
1239176,
1240712,
1255501,
},
["Bénédiction : Semperardent"] = {
1239178,
},
["Récupérer un pilier intérieur rond de Lune-d’Argent"] = {
1239185,
},
["Teleport Clone Behind (DNT)"] = {
1239189,
},
["Magmatique"] = {
1239191,
},
["Récupérer un mur intérieur étroit de Lune-d’Argent"] = {
1239192,
},
["Récupérer un mur intérieur de Lune-d’Argent"] = {
1239193,
},
["Récupérer un pavé rond d’Elwynn"] = {
1239616,
},
["<DNT> Learn 1st and 2nd Durable Information Storage Container Abilities"] = {
1239198,
},
["Attache cosmique"] = {
1239211,
1239213,
},
["Protection frénétique"] = {
1239216,
},
["Tempête frénétique"] = {
1239224,
1239226,
},
["Étude de la Mort"] = {
1239231,
1239232,
},
["Emote [DNT]"] = {
1239235,
},
["[DNT]Check interrupt"] = {
1239238,
},
["[DNT] Loa Blessing - Controller"] = {
1239239,
1239287,
},
["[DNT] Ping 02"] = {
1239250,
1267117,
},
["Écho sombre"] = {
1239252,
},
["Blood Elf - Hold Book + Channel Spell [DNT]"] = {
1239257,
},
["Light Shield [DNT]"] = {
1239258,
1283897,
},
["Return Home - Finish [DNT]"] = {
1239259,
},
["Croix de conquérant"] = {
1239261,
1239262,
1239263,
1239264,
1239271,
1246540,
1251233,
1251234,
1251235,
},
["Conversation Aura: Roar [DNT]"] = {
1239266,
},
["Garde du Vide"] = {
1239268,
1239270,
1249246,
},
["Channel: Void Orb (Can Move) [DNT]"] = {
1239277,
1239369,
},
["[DNT] Cosmetic - Suspended in shadow"] = {
1239285,
},
["Jeter un livre"] = {
1239289,
},
["[DNT] Skyriding Slipstreams Active"] = {
1239297,
},
["Récolte de pommes"] = {
1239300,
},
["Parfum attirant"] = {
1239302,
1239349,
},
["Récupération de fournitures"] = {
1239303,
},
["Distribution de fournitures"] = {
1239304,
},
["Lancer d’élixir"] = {
1239306,
},
["Lancer d’élixir (impact)"] = {
1239308,
},
["Rupture entropique"] = {
1239309,
1239310,
1239312,
1239316,
},
["Brumes épaisses"] = {
1239318,
1239347,
1239606,
},
["Sang d’Aspore"] = {
1239319,
},
["Push Loot Arcane Transfer Staff and Private Convo 1(DNT)"] = {
1239324,
},
["Push Loot Arcane Transfer Staff and Private Convo 2 (DNT)"] = {
1239325,
},
["Push Loot Arcane Transfer Staff and Private Convo 3 (DNT)"] = {
1239326,
},
["Rush [DNT]"] = {
1239328,
},
["Cancel Private Convos (DNT)"] = {
1239329,
},
["Cosmic Burn Visual"] = {
1239330,
},
["Glide [DNT]"] = {
1239331,
},
["Double Jump [DNT]"] = {
1239333,
},
["Récupérer une forge de Mur-de-Givre"] = {
1239337,
},
["Récupérer un brasero de signal ancestral"] = {
1239338,
},
["Récupérer un solutionneur gilnéen"] = {
1239339,
},
["Récupérer une treille de noble gilnéenne"] = {
1239340,
},
["Récupérer une treille de roses en arc"] = {
1239342,
},
["Récupérer un mur gilnéen en pierre"] = {
1239343,
},
["Channel: Void Orb (Flier Carrying) [DNT]"] = {
1239348,
},
["[DNT] Summon Queue Bunny pt. 2"] = {
1239353,
},
["[DNT] Summon Queue Bunny pt. 1"] = {
1239354,
},
["Flèche chancreuse"] = {
1239356,
1239384,
1239385,
1239422,
1239424,
1264364,
},
["[DNT] I'm Queuing"] = {
1239357,
},
["Stabilisation phasique"] = {
1239358,
},
["Zéphyr de gravité"] = {
1239359,
},
["[DNT] Lorewalking Teleport to Base"] = {
1239361,
1239362,
1239378,
1239383,
1239389,
1239406,
1239444,
1239446,
1239452,
1243403,
1262494,
1272381,
1272448,
1277657,
1285969,
1285989,
1286060,
1286175,
1286176,
1286231,
1286232,
1286255,
1286391,
1286425,
1286427,
1287401,
1290136,
1290184,
1290185,
1298105,
1310546,
1322562,
1322750,
1329829,
1329830,
},
["Anomalie de gravité"] = {
1239363,
},
["Éruption chromatique"] = {
1239370,
1239371,
1239387,
1239392,
},
["[DNT] Queue is Moving"] = {
1239373,
},
["[DNT] First in Line"] = {
1239374,
},
["Mort persistante"] = {
1239377,
},
["Send Runaway Automaton Defeat Event (DNT)"] = {
1239379,
},
["Tell Player Send Final RP Event (DNT)"] = {
1239380,
},
["Éclaboussure chromatique"] = {
1239386,
},
["Channel: Void Orb (Boss Carrying) [DNT]"] = {
1239391,
},
["Chevaucher la boule de neige"] = {
1239393,
},
["[DNT] Spawn Portals"] = {
1239395,
1239397,
1239398,
},
["Hold Wine [DNT]"] = {
1239400,
},
["Assaut cosmique"] = {
1239401,
1239494,
},
["Récupérer un encensoir de Ruissecôte"] = {
1239402,
},
["Récupérer un puits épineux de Ruissecôte"] = {
1239404,
},
["Hold Sack [DNT]"] = {
1239411,
},
["Téléportation – phase 4"] = {
1239417,
},
["Surcharge du siphon…"] = {
1239418,
1239419,
1242886,
},
["Sabordez-moi ça !"] = {
1239426,
1239427,
},
["Récupérer un pilori gilnéen"] = {
1239430,
},
["Récupérer une tente d’exploration de Surwich"] = {
1239431,
},
["Collect [DNT] Smoke Sconce - DO NOT USE - new asset"] = {
1239432,
},
["Récupérer des toilettes de petit loup"] = {
1239433,
},
["Récupérer une table gilnéenne en bois"] = {
1239434,
},
["Récupérer une étagère murale gilnéenne"] = {
1239435,
},
["Récupérer un fauteuil à bascule gilnéen"] = {
1239436,
},
["Récupérer une clôture en bois vieillissante"] = {
1239437,
},
["Récupérer un banc de Bel’ameth"] = {
1239438,
},
["[DNT] [AUTOGEN] Collect Ornamental Kaldorei Glaive - DO NOT USE - new asset coming"] = {
1239439,
},
["Récupérer un brasero de temple elfique"] = {
1239440,
},
["Ready Anim [DNT]"] = {
1239441,
},
["Afflux harmonique"] = {
1239442,
1239443,
1270958,
1271011,
1271045,
},
["Départ enflammé"] = {
1239447,
1248467,
1248468,
},
["[DNT] Pulse"] = {
1239458,
1239459,
1241894,
},
["Enable [DNT]"] = {
1239475,
},
["[DNT] Send Event - 12.0 Z4 - Local 14 - Q0708 Accepted (DAS)"] = {
1239476,
},
["Visage royal"] = {
1239480,
},
["[DNT] Shop Spot Bunny - There's a Queue"] = {
1239481,
},
["Énergie potentielle"] = {
1239483,
1270990,
1271048,
},
["[DNT] Shop Spot Bunny - Remove \"There's a Queue\" Aura"] = {
1239484,
},
["[DNT] Summon Queue Bunny pt. 3"] = {
1239485,
},
["Offrande de nourriture"] = {
1239489,
},
["Placement de l’offrande"] = {
1239490,
},
["Acceptation de l’offrande"] = {
1239491,
},
["Incursion chaotique"] = {
1239492,
1239493,
},
["Apparition de Chromie"] = {
1239496,
},
["Lyre lugubre"] = {
1239497,
1239504,
1263887,
1263888,
1263889,
1263891,
},
["Client Scene Checker (DNT)"] = {
1239500,
},
["Phase 1, 2, 3 – cadavres"] = {
1239501,
},
["Tir d’argent"] = {
1239502,
1260723,
},
["Cadavres"] = {
1239505,
1241708,
1258851,
},
["Création d’offrande"] = {
1239511,
},
["Guider l’essence"] = {
1239513,
},
["Heurtoir de l’éther"] = {
1239514,
1239516,
1239521,
},
["10.1.0 Diablo Promo - Summon TG - Spawn Jump"] = {
1239518,
},
["[DNT] Food Supply Tracker"] = {
1239522,
},
["Récupérer une porte intérieure de Lune-d’Argent"] = {
1239527,
},
["Un portail apparaît !"] = {
1239530,
1239712,
},
["Léger brouillard"] = {
1239531,
1239532,
1247638,
1247639,
},
["Déchets cosmiques"] = {
1239533,
},
["Départ de Chromie"] = {
1239534,
},
["Deuxième ration"] = {
1239537,
},
["Dévorer : Cachet de feu"] = {
1239540,
},
["[DNT] Override"] = {
1239564,
1239587,
1239589,
1239593,
1239594,
1239629,
1239630,
1239631,
1239632,
1239634,
},
["Intelligence démoniaque"] = {
1239569,
},
["Cassage de crânes"] = {
1239575,
},
["Flétrissement maintenu"] = {
1239577,
},
["Incontestable"] = {
1239581,
},
["Frostmourne RP Credit [DNT]"] = {
1239584,
},
["[DNT] Fire: Line Wall"] = {
1239600,
},
["Porter l’aquarium"] = {
1239605,
1250000,
},
["[DNT] Cosmetic Bonfire Aura"] = {
1239607,
1257705,
},
["Diagnostic rapide"] = {
1239608,
1246798,
1246799,
},
["Vélocité visionnaire"] = {
1239609,
},
["Connecté"] = {
1239611,
},
["Récupérer une lampe-lune à entrelacs"] = {
1239613,
},
["Récupérer un belvédère en bois"] = {
1239614,
},
["Récupérer une fontaine en pierre"] = {
1239615,
},
["Récupérer un pavé d’Elwynn"] = {
1239617,
},
["Récupérer une paire de pavés d’Elwynn"] = {
1239618,
},
["Récupérer un amas de pavés d’Elwynn"] = {
1239619,
},
["Combat Phase - Void Decal 02 [DNT]"] = {
1239621,
},
["Récupérer une table de bar sculptée en bois"] = {
1239623,
},
["Retrait des fournitures"] = {
1239642,
},
["Folie de la Lumière"] = {
1239648,
1242550,
1243188,
},
["Baisers fougueux"] = {
1239664,
1239665,
1239668,
1239688,
},
["[DNT] FIRE VFX TEST"] = {
1239666,
},
["[DNT] Ping Mean Summon"] = {
1239670,
},
["[DNT] Lightwood Weapon Swap"] = {
1239673,
},
["Récupérer un secrétaire de bureaucrate d’Orgrimmar"] = {
1239679,
},
["Récupérer un foyer d’eaugure"] = {
1239680,
},
["Enchaînement fendoir"] = {
1239681,
},
["Hansart en bois clair"] = {
1239684,
},
["Lancer de hansart en bois clair"] = {
1239685,
},
["Âme démoniaque destructrice"] = {
1239689,
},
["Un autre portail apparaît !"] = {
1239694,
},
["[DNT] AI Brains - Kneeling, Inspecting [WIP]"] = {
1239701,
},
["[DNT] AI Brains - Kneeling, Inspecting"] = {
1239702,
},
["[DNT] Trader Hint"] = {
1239704,
1239777,
1239778,
1239779,
1239780,
1239782,
1239783,
1239786,
1239787,
},
["Brouillard du Vide"] = {
1239705,
1269590,
1271416,
},
["Balayage d’âme"] = {
1239714,
1269049,
},
["Cristal de mémoire k’areshi"] = {
1239717,
1240555,
1240556,
1240557,
1240558,
1240559,
1241321,
1244024,
},
["Plus haut !"] = {
1239719,
},
["Givremors"] = {
1239722,
},
["Portail vacillant"] = {
1239725,
1239752,
1256937,
},
["Possession de meuble"] = {
1239730,
1239734,
1239968,
1247401,
1247402,
},
["Vortex luméclat"] = {
1239738,
1239741,
1239799,
},
["[DNT] Cowering from Weather pt. 1"] = {
1239747,
},
["[DNT] Lightbloom Vortex Cosmetics"] = {
1239748,
},
["Invocation de portail vacillant"] = {
1239749,
},
["TEMPÊTE DE PORTAILS !"] = {
1239753,
},
["Empalement d’âme"] = {
1239754,
1239757,
1239758,
1239761,
},
["Foulée d’âme"] = {
1239756,
},
["Guardian: Taelia  (DNT)"] = {
1239759,
},
["Taelia"] = {
1239760,
},
["Guardian: Salandria  (DNT)"] = {
1239763,
},
["Salandria"] = {
1239764,
},
["Annuler les gardiens"] = {
1239765,
},
["Summon Paladins (DNT)"] = {
1239767,
},
["Piétinement des ombres"] = {
1239770,
},
["Frappe mystique"] = {
1239773,
},
["Faire signe au personnage-joueur"] = {
1239781,
},
["[DNT] Teleport to Oribos"] = {
1239784,
1239785,
},
["Souvenir brisé des Naaru"] = {
1239790,
},
["Choc mystique"] = {
1239792,
},
["Acclamer le personnage-joueur"] = {
1239801,
},
["Terre terraformée"] = {
1239802,
1239804,
},
["Brûle-lumière de vortex"] = {
1239806,
},
["Récupérer un lit de plumes de Shala’nir"] = {
1239813,
},
["Récupérer une clôture kaldorei en pierre"] = {
1239814,
},
["Récupérer un piquet kaldorei en pierre"] = {
1239815,
},
["Récupérer une assise kaldorei"] = {
1239816,
},
["Récupérer une table ronde elfique"] = {
1239817,
},
["Récupérer une étagère murale kaldorei"] = {
1239818,
},
["Récupérer un trésor kaldorei"] = {
1239819,
},
["Récupérer un tonneau de Bel’ameth"] = {
1239820,
},
["Courroux de garde"] = {
1239821,
1260581,
},
["Lumignée"] = {
1239824,
1239825,
1256260,
},
["Récupérer un réverbère en croissant de lune"] = {
1239827,
},
["Rayons lumignés"] = {
1239830,
1239919,
1253796,
},
["[DNT] Market Adds Summon Dummy"] = {
1239834,
},
["AI Brains - WALean Breakable (VAR 01,02) (DNT)"] = {
1239839,
},
["Holding Knife [DNT]"] = {
1239840,
},
["[DNT] Ping Void Stalk"] = {
1239842,
},
["[DNT] Track and Face Demon Creator"] = {
1239843,
1289992,
},
["[DNT] Kill Critter"] = {
1239846,
},
["[DNT] In Plot"] = {
1239847,
},
["Frappe céleste"] = {
1239855,
1239856,
1282766,
},
["Cryo-afflux"] = {
1239860,
1239871,
},
["[DNT]Machine opening + Energy visual buff"] = {
1239862,
1246963,
1246988,
},
["[DNT] Cowering from Weather pt. 2"] = {
1239863,
},
["[DNT]Machine close + closed buff"] = {
1239865,
1247208,
},
["[DNT] - Lightbloom"] = {
1239866,
1239867,
1239869,
},
["[DNT]I am alive!!!!"] = {
1239868,
},
["11.2 Delves - Ethereals01 - V04 - Energy: Destroy Item + Event (Hufton)"] = {
1239876,
},
["Changeforme : sélénien"] = {
1239882,
1260585,
},
["Changeforme : Haranir"] = {
1239883,
},
["Changeforme : ours"] = {
1239885,
},
["[DNT] Nature Casting"] = {
1239898,
},
["Charme mineur d’inertie"] = {
1239917,
1239918,
},
["Charme d’expertise"] = {
1239930,
1239931,
},
["Charme de sauvagerie"] = {
1239932,
1239933,
},
["Charme d’adaptation"] = {
1239935,
1239936,
},
["Charme majeur de la chauve-souris"] = {
1239937,
1239938,
},
["Charme majeur de la mangouste"] = {
1239940,
1239941,
},
["Sanctuaire d’Hash’ey"] = {
1239950,
},
["[DNT] Callum Anim Replacer"] = {
1239952,
},
["[DNT] Callum Cosmetic Anim 01"] = {
1239957,
},
["Explosion déliée"] = {
1239963,
1239967,
},
["Jump to Summon the Worm - Proc [DNT]"] = {
1239969,
},
["Gloire ardente"] = {
1239970,
},
["[DNT] Moonkin Beam Visual"] = {
1239971,
},
["Focalisation détachée"] = {
1239973,
1239974,
},
["État de fantôme"] = {
1239978,
},
["Tourelle du Vide"] = {
1239979,
1239995,
},
["[DNT]World Effect Aura"] = {
1239982,
},
["[Do not use]Essence Implosion"] = {
1239989,
},
["[DNT]time to spawn Enforcer"] = {
1239992,
},
["Create Midnight Flask of Haste (DNT)"] = {
1239993,
1239994,
},
["[Do not use][DNT]Pick add become Enforcer"] = {
1239996,
},
["[DNT]Spotlight Aura"] = {
1239999,
},
["Bienfait des assermentés"] = {
1240000,
1240578,
},
["[Do not use]Check melee or Enforcer"] = {
1240001,
},
["Barrière des serments"] = {
1240002,
},
["Sanglier gangrené mort-défense sans armure"] = {
1240003,
},
["[Do not use]Check Range or Enforcer"] = {
1240004,
},
["[DNT]Cancle aura"] = {
1240009,
},
["Create Midnight Flask of Mastery (DNT)"] = {
1240013,
1240041,
},
["Create Midnight Flask of Versatility (DNT)"] = {
1240014,
1240015,
},
["Create Midnight Flask of Critical Strike (DNT)"] = {
1240016,
1240017,
},
["Préparation de chaudron de flacon de minuit"] = {
1240019,
1240195,
},
["Mot de guérison : gloire"] = {
1240020,
},
["Pour la confrérie !"] = {
1240021,
1240022,
1240341,
1240342,
1240343,
},
["[DNT] Rainbow Teleport Impact"] = {
1240024,
},
["Potentiel infini"] = {
1240028,
1245947,
1249990,
1250078,
1250095,
1250110,
1250120,
1250121,
1250279,
1250321,
1250322,
1251032,
1252696,
1271328,
},
["Tempête de lames bénie"] = {
1240033,
1240034,
1240412,
1240428,
1240429,
},
["Récupérer une treille arathie luxuriante"] = {
1240035,
},
["Récupérer une fontaine corrompue par le Vide"] = {
1240036,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Special_TeleportPad01.m2"] = {
1240037,
},
["Récupérer un canalisateur du sanctum de Lune-d’Argent"] = {
1240038,
},
["Ping Paladin (DNT)"] = {
1240039,
},
["[DNT] Intermission"] = {
1240048,
1240067,
1240068,
1240070,
1240072,
1240073,
1240074,
1240076,
1240077,
1240078,
1240311,
1240312,
1240313,
1240314,
1240530,
},
["Conversation Aura: Talk/Question/No [DNT]"] = {
1240063,
},
["[DNT] Blackout"] = {
1240066,
},
["[DNT]Bound By Fate Prevention Aura"] = {
1240075,
},
["[DNT] Pauldron Cosmetic"] = {
1240081,
},
["Sanctuaire béni par la mer"] = {
1240082,
},
["Ballon de brasserie"] = {
1240088,
},
["Fenêtre de construction : chaudron de flacon de minuit"] = {
1240090,
},
["Eaux assombries"] = {
1240091,
},
["Midnight Flask Cauldron Tracker (DNT)"] = {
1240092,
},
["[DNT] Is in OC Delve"] = {
1240093,
},
["Chutes de lumière"] = {
1240098,
1240100,
1240152,
1260602,
1260603,
1260612,
},
["Bombes à retardement"] = {
1240102,
},
["Recommandation des Rajani"] = {
1240103,
},
["Remarquable"] = {
1240110,
},
["Redirection des arcanes"] = {
1240115,
},
["11.2 Delves - Ethereals01 - V04 - Stuck in Pit Guidance (Hufton)"] = {
1240117,
},
["Invocation d’un clone d’ombre"] = {
1240119,
},
["Drain de l’étoile polaire"] = {
1240123,
},
["[DNT] Faerin and Eitrig [FAE] [TLS] temp convo"] = {
1240125,
},
["Tremblement d’écran auto – Forte + Emote + Apparition de boss"] = {
1240128,
},
["Enchant Visual - Test - RONQ"] = {
1240130,
},
["Tremblement d’écran auto – Faible"] = {
1240132,
},
["Tremblement d’écran auto – Faible + Emote"] = {
1240133,
},
["Fusion de fragments des Titans"] = {
1240134,
1245245,
1245252,
1245271,
},
["Tremblement d’écran auto – Moyen + Emote"] = {
1240135,
},
["Tremblement d’écran auto – Moyen"] = {
1240136,
},
["Influence du Vide"] = {
1240138,
},
["[DNT] Heroic Spirit Healer Visual"] = {
1240147,
},
["Breuvage de massacre"] = {
1240148,
1246677,
},
["Vigilance honorable"] = {
1240157,
},
["Vapeurs revitalisantes"] = {
1240164,
1251599,
},
["11.2 K'aresh - Complex 01 - Rare - Malek'ta - Area Trigger"] = {
1240176,
},
["Feu céleste"] = {
1240185,
},
["Pacte de dévoration"] = {
1240187,
1241345,
},
["Sculpture stellaire"] = {
1240188,
},
["Présence putréfiée"] = {
1240190,
1240232,
},
["Soul Shear - NYI"] = {
1240192,
},
["Morsure de dévoration"] = {
1240201,
1241532,
1241534,
},
["Faveur de Toisevide"] = {
1240202,
1241922,
},
["Faisceau focalisé"] = {
1240203,
},
["[DNT] Heroic Spirit Healer"] = {
1240207,
},
["Frappes pulvérisantes"] = {
1240210,
1240222,
1240257,
},
["La flamme éphémère"] = {
1240217,
},
["Pierre de foyer expresse du maître de P.O.S.T.E."] = {
1240219,
},
["Préparation de chaudron de potion de minuit"] = {
1240225,
1240267,
},
["Essaimeurs lige-Vide"] = {
1240229,
1240231,
1240321,
1240322,
1241525,
1241526,
1241942,
1241943,
},
["La terre torturée"] = {
1240233,
},
["La bise indifférente"] = {
1240235,
},
["Les embruns vivifiants"] = {
1240237,
},
["Create Midnight Mana Potion (DNT)"] = {
1240238,
1240246,
},
["Create Light's Potential Potion (DNT)"] = {
1240239,
1240247,
},
["Create Potion of Zealotry (DNT)"] = {
1240241,
1240248,
},
["Create Potion of Recklessness (DNT)"] = {
1240242,
1240249,
},
["Create Draught of Rampant Abandon (DNT)"] = {
1240244,
1240250,
},
["Create Potion of Devoured Dreams (DNT)"] = {
1240245,
1240252,
},
["Téléportation de persécuteur"] = {
1240254,
},
["Feign Death [DNT]"] = {
1240256,
1250209,
},
["Midnight Potion Cauldron Tracker (DNT)"] = {
1240258,
},
["Récupérer une fenêtre du séminaire des Eaugures"] = {
1240268,
},
["Récupérer une lanterne flottante azur"] = {
1240269,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging01.m2"] = {
1240270,
1262128,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging02.m2"] = {
1240271,
1262129,
},
["[DNT] [AUTOGEN] Collect 12BE_BloodElf_Lighting_LanternFloating01_Off.m2 - DO NOT USE - no off lights"] = {
1240272,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Navigation_RootPortal01.m2"] = {
1240274,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_Chandelier02.m2"] = {
1240275,
},
["Récupérer une bougie sin’dorei purifiée"] = {
1240276,
},
["Récupérer un candélabre orné de Lune-d’Argent"] = {
1240277,
},
["Récupérer une lanterne flottante purifiée"] = {
1240278,
},
["Défi d’Élune"] = {
1240283,
1240285,
},
["Carnage sismique"] = {
1240286,
1240815,
},
["<DNT> Belt Acquire - Set 1st Element for Tootlip"] = {
1240293,
},
["Destruction absolue"] = {
1240310,
},
["[DNT] Cowering from Weather pt. 0"] = {
1240316,
},
["[DNT] Cowering from Weather pt. 3"] = {
1240318,
},
["Fabrication du portail d’accès"] = {
1240320,
1248062,
},
["Visions horrifiques"] = {
1240332,
1243069,
},
["[dnt] trigger volatile energy reservoir"] = {
1240335,
},
["[DNT] Test spell"] = {
1240349,
},
["[DNT] Activate Abductor Gate"] = {
1240353,
},
["Récupérer une assise de Suramar orange"] = {
1240354,
},
["Récupérer une assise de Suramar rouge"] = {
1240355,
},
["Entropie réfractée (cassée)"] = {
1240356,
},
["Rayon de cristal d’énergie"] = {
1240362,
},
["Ping – Velen"] = {
1240369,
},
["Cosmetic Cosmic Missile"] = {
1240370,
},
["Cosmetic Cosmic Missile (Missile)"] = {
1240371,
1291100,
},
["Arcane Missile On Bunny"] = {
1240374,
},
["Explosion rassasiée"] = {
1240376,
},
["Péremption"] = {
1240379,
},
["Renforcement péremptoire"] = {
1240381,
},
["[Do not use]Living Silk Barrier"] = {
1240382,
1240383,
1240393,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging03.m2"] = {
1240384,
1262130,
},
["[DNT] [AUTOGEN] Collect 12BE_BloodElf_Lighting_LanternHanging01_Off.m2 - DO NOT USE - no off lights"] = {
1240385,
},
["[DNT] [AUTOGEN] Collect 12BE_BloodElf_Lighting_LanternHanging02_Off.m2 - DO NOT USE - no off lights"] = {
1240386,
},
["[DNT] [AUTOGEN] Collect 12BE_BloodElf_Lighting_LanternHanging03_Off.m2 - DO NOT USE - no off lights"] = {
1240387,
},
["Trame de la folie"] = {
1240394,
},
["Souffle répugnant"] = {
1240395,
1240397,
},
["Cancel Elemental Auras [DNT]"] = {
1240402,
},
["Regard de la mère de la foudre"] = {
1240406,
},
["Prière de la mère de la foudre"] = {
1240407,
},
["Flèche bénie par la foudre"] = {
1240408,
},
["[DNT] Alert Visual"] = {
1240411,
},
["Collect [DNT] Silvermoon Small Platform - WMO - DO NOT USE"] = {
1240417,
},
["Afflux volatil"] = {
1240434,
1240437,
1240440,
},
["Apparition de clone d’ombre"] = {
1240435,
},
["Collect [DNT] Silvermoon Large Platform - WMO - DO NOT USE"] = {
1240438,
},
["Collect [DNT] Silvermoon Round Platform - WMO - DO NOT USE"] = {
1240439,
},
["Block Fog (DNT)"] = {
1240441,
},
["Collect [DNT] Silvermoon Beam Platform - WMO - DO NOT USE"] = {
1240442,
},
["Collect [DNT] Silvermoon Angled Platform - WMO - DO NOT USE"] = {
1240443,
},
["[DNT] [AUTOGEN] Collect Bel'ameth Beam Platform - WMO - DO NOT USE"] = {
1240444,
},
["[DNT] [AUTOGEN] Collect Bel'ameth Round Platform - WMO - DO NOT USE"] = {
1240445,
},
["[DNT] [AUTOGEN] Collect Bel'ameth Large Platform - WMO - DO NOT USE"] = {
1240446,
},
["Invocation de salle de défi"] = {
1240447,
},
["[DNT] [AUTOGEN] Collect Bel'ameth Small Platform - WMO - DO NOT USE"] = {
1240448,
},
["[DNT] [AUTOGEN] Collect Bel'ameth Angled Platform - WMO - DO NOT USE"] = {
1240449,
},
["[DNT] [AUTOGEN] Collect Orgrimmar Beam Platform - WMO - DO NOT USE"] = {
1240450,
},
["[DNT] [AUTOGEN] Collect Orgrimmar Round Platform - WMO - DO NOT USE"] = {
1240451,
},
["[DNT] [AUTOGEN] Collect Orgrimmar Large Platform - WMO - DO NOT USE"] = {
1240452,
},
["[DNT] [AUTOGEN] Collect Orgrimmar Small Platform - WMO - DO NOT USE"] = {
1240453,
},
["[DNT] [AUTOGEN] Collect Orgrimmar Angled Platform - WMO - DO NOT USE"] = {
1240454,
},
["Collect [DNT] Stormwind Beam Platform - WMO - DO NOT USE"] = {
1240455,
},
["Collect [DNT] Stormwind Round Platform - WMO - DO NOT USE"] = {
1240456,
},
["Collect [DNT] Stormwind Large Platform - WMO - DO NOT USE"] = {
1240457,
},
["Collect [DNT] Stormwind Small Platform - WMO - DO NOT USE"] = {
1240458,
},
["Collect [DNT] Stormwind Angled Platform - WMO - DO NOT USE"] = {
1240459,
},
["Récupérer une chaise d’Orgrimmar à dossier haut"] = {
1240463,
},
["Récupérer un râtelier en bois renforcé de fer"] = {
1240464,
},
["Récupérer un tapis raccommodé en cuir"] = {
1240465,
},
["Cancel Volatile Surge"] = {
1240564,
},
["Champignonné"] = {
1240569,
},
["11.2 Delves - Ethereals01 - V04 - Waygate Piece: Destroy Item (Hufton)"] = {
1240570,
},
["[DNT] [Object Name]"] = {
1240575,
},
["Glissade de tachyons"] = {
1240576,
},
["Récupérer une guirlande lumineuse gobeline chic"] = {
1240580,
},
["Idle Anim Replacement"] = {
1240591,
},
["Set Target 1 [DNT]"] = {
1240592,
},
["Set Target 2 [DNT]"] = {
1240593,
},
["Set Target 3 [DNT]"] = {
1240594,
},
["Set Target 4 [DNT]"] = {
1240595,
},
["Set Target 5 [DNT]"] = {
1240596,
},
["Set Target 6 [DNT]"] = {
1240597,
},
["Set Target 7 [DNT]"] = {
1240598,
},
["Set Target 8 [DNT]"] = {
1240599,
},
["Set Target 9 [DNT]"] = {
1240600,
},
["Set Target 10 [DNT]"] = {
1240601,
},
["Set Target 11 [DNT]"] = {
1240602,
},
["Set Target 12 [DNT]"] = {
1240603,
},
["Set Target 13 [DNT]"] = {
1240604,
},
["Set Target 14 [DNT]"] = {
1240605,
},
["Set Target 15 [DNT]"] = {
1240606,
},
["Set Target 16 [DNT]"] = {
1240607,
},
["Set Target 17 [DNT]"] = {
1240608,
},
["Set Target 18 [DNT]"] = {
1240609,
},
["Set Target 19 [DNT]"] = {
1240610,
},
["Set Target 20 [DNT]"] = {
1240611,
},
["Set Target 21 [DNT]"] = {
1240612,
},
["Set Target 22 [DNT]"] = {
1240614,
},
["Set Target 23 [DNT]"] = {
1240615,
},
["Set Target 24 [DNT]"] = {
1240616,
},
["Set Target 25 [DNT]"] = {
1240617,
},
["Set Target 26 [DNT]"] = {
1240619,
},
["Set Target 27 [DNT]"] = {
1240620,
},
["Set Target 28 [DNT]"] = {
1240621,
},
["Set Target 29 [DNT]"] = {
1240622,
},
["Set Target 30 [DNT]"] = {
1240623,
},
["Set Zone 1 [DNT]"] = {
1240624,
},
["Set Zone 2 [DNT]"] = {
1240625,
},
["Set Zone 3 [DNT]"] = {
1240626,
},
["Set Zone 4 [DNT]"] = {
1240627,
},
["Set Difficulty 1 [DNT]"] = {
1240628,
},
["Set Difficulty 2 [DNT]"] = {
1240629,
},
["Set Difficulty 3 [DNT]"] = {
1240630,
},
["Reset Data [DNT]"] = {
1240631,
1271707,
},
["Krolusk perlescent"] = {
1240632,
},
["[DNT-TEST] Happy Balloon Day! (LSH COPY)"] = {
1240644,
},
["Sain"] = {
1240647,
},
["Destruction de pylône"] = {
1240693,
},
["Aiguille arcanique de taille-mana"] = {
1240700,
},
["Effondrement instable"] = {
1240703,
},
["Brûlure astrale"] = {
1240705,
1240708,
1251092,
},
["Cancel Astral Burn"] = {
1240713,
},
["Poursuite tranchante"] = {
1240714,
1240717,
1240718,
1240726,
},
["Plaque d’éther"] = {
1240725,
1241382,
},
["[DNT] Prelaunch 03 Boss Event"] = {
1240740,
},
["Récupérer une table de Bel’ameth en bois"] = {
1240743,
},
["[DNT] [AUTOGEN] Collect Amirdrassil Stool - DO NOT USE - new asset"] = {
1240744,
},
["Récupérer une tente d’artisanat de Bel’ameth"] = {
1240746,
},
["Void Shard Visual [DNT]"] = {
1240747,
},
["Ride (DNT)"] = {
1240753,
},
["Brûlesort"] = {
1240754,
1240756,
1240763,
1240765,
},
["[Do not use]Breath Noose"] = {
1240766,
},
["Extraction de liane flétrie"] = {
1240769,
},
["Enlever les champignons"] = {
1240775,
},
["Catalyse de corruption"] = {
1240777,
1240778,
1247691,
},
["Supprimé"] = {
1240779,
},
["[DNT] Legion Remix - Global Creature Spawn"] = {
1240780,
},
["Récupérer une petite tente de Bel’ameth"] = {
1240787,
},
["Récupérer un petit tabouret en bois"] = {
1240788,
},
["Récupérer une grande table couverte en bois"] = {
1240789,
},
["Récupérer un petit chevet en bois"] = {
1240790,
},
["Récupérer une caisse sculptée en bois"] = {
1240791,
},
["Récupérer un râtelier d’armes robuste"] = {
1240792,
},
["Récupérer un bougeoir en bois"] = {
1240793,
},
["Récupérer une grande table robuste en bois"] = {
1240794,
},
["Récupérer un tome nain enjolivé"] = {
1240795,
},
["Récupérer une caisse sculptée ouverte en bois"] = {
1240796,
},
["Récupérer un bougeoir-lune à entrelacs"] = {
1240797,
},
["Récupérer un bougeoir ombreforge"] = {
1240798,
},
["Channel: Cosmic Void Books Flying [DNT]"] = {
1240799,
},
["Griffes putrides"] = {
1240802,
},
["Heurtoir énergisé"] = {
1240811,
1240820,
1240821,
1240837,
},
["Dummy Ping, conditioned [DNT]"] = {
1240829,
},
["Haut"] = {
1240840,
},
["Bas"] = {
1240841,
},
["Random Choice - Normal [DNT]"] = {
1240867,
},
["[DNT] Altar A - Altar Active Aura"] = {
1240868,
},
["[DNT] Altar A - Rare Active Aura"] = {
1240871,
1242148,
},
["[DNT] Altar B - Altar Active Aura"] = {
1240876,
},
["[DNT] Altar B - Rare Active Aura"] = {
1240877,
1242406,
},
["[DNT] Altar C - Altar Active Aura"] = {
1240882,
},
["[DNT] Altar C - Rare Active Aura"] = {
1240883,
1242409,
},
["[DNT] [AUTOGEN] Collect Ornate Ironforge Bench - DO NOT USE - new asset coming"] = {
1240888,
},
["[DNT] [AUTOGEN] Collect Pyrewood Glass Bottle - DO NOT USE - duplicate"] = {
1240889,
},
["Periodic Widget Modifier (DNT)"] = {
1240895,
},
["Item - Evergreen - Meteor Scaling Token Dummy"] = {
1240903,
},
["Invocation de phase"] = {
1240904,
1240915,
1241172,
1241174,
},
["Éclipse améliorée"] = {
1240906,
},
["Météorites"] = {
1240907,
1240913,
},
["Vague arcanique d’éradication"] = {
1240916,
},
["[DNT] Arcane Beam Visual"] = {
1240917,
1247559,
1253556,
1254377,
1286700,
},
["Cancel Conv (DNT)"] = {
1240920,
},
["Barrage erratique"] = {
1240925,
1240998,
1241000,
},
["Portail d’accès vacillant"] = {
1240991,
1240995,
},
["Étourdissement arcanique"] = {
1240993,
},
["Peste d’effroi"] = {
1240996,
1242564,
},
["Puissance indésirable"] = {
1240999,
},
["Create Item - Outsider's Gear [DNT]"] = {
1241001,
},
["Effet de disparition de la boule de neige"] = {
1241006,
},
["UI Toast [DNT]"] = {
1241010,
},
["Hurlement des enfers"] = {
1241014,
},
["Ultime avertissement"] = {
1241023,
1241032,
1258336,
},
["Réanimation des défunts"] = {
1241033,
},
["[DNT]Solution Display Filter Aura"] = {
1241034,
},
["Une vie insufflée"] = {
1241035,
},
["Peur déchue"] = {
1241037,
},
["[DNT] 11.1.7 Diablo Promo - Fallen Coward"] = {
1241038,
1250637,
},
["[Do not use]Mystweave Tether"] = {
1241039,
1241040,
1241042,
1241043,
1241044,
1241053,
1241056,
1241060,
},
["[DNT] 11.1.7 Diablo Promo - Diabolic Bovine"] = {
1241041,
},
["[DNT] Prelaunch 04 Boss Event"] = {
1241052,
},
["Rossée atroce"] = {
1241058,
},
["[Do not use]Mystether Rupture"] = {
1241061,
},
["[DNT] Lightbloom Boss 3 Spirit Cosmetic State"] = {
1241064,
},
["Quest Bang [DNT]"] = {
1241065,
},
["Lâcher l’épée"] = {
1241066,
},
["Esprits du val"] = {
1241067,
1241075,
},
["[DNT] Available for Petting"] = {
1241068,
},
["Goinfre transposé"] = {
1241070,
},
["Caresser un animal"] = {
1241073,
},
["Dernier déjeuner de Sthaarbs"] = {
1241076,
},
["Offrande de l’assassin"] = {
1241078,
},
["[Do not use]Soulfire Convergence"] = {
1241084,
},
["Combat Phase - Void Fire (Small) [DNT]"] = {
1241085,
},
["Spores oniriques"] = {
1241091,
},
["Combat Phase - Void Fire (Large) [DNT]"] = {
1241092,
},
["Add Leave Need [DNT]"] = {
1241094,
},
["Résolution de Niuzao"] = {
1241097,
1241109,
},
["Habileté de l’assassin"] = {
1241101,
},
["You Can Leave [DNT]"] = {
1241110,
1289288,
},
["Laisser une publicité"] = {
1241111,
},
["Téléportation vers un portail d’accès vacillant"] = {
1241112,
},
["Q04a - Distance Tracker (Periodic)/Detector Quest - Tracker Ping [DNT]"] = {
1241119,
},
["Push Loot Farstrider Recommendation (DNT)"] = {
1241126,
},
["Push Loot Blood Knight Recommendation (DNT)"] = {
1241127,
},
["You Can't Leave [DNT]"] = {
1241128,
1258072,
},
["Push Loot Magister Recommendation (DNT)"] = {
1241129,
},
["Compromis"] = {
1241135,
1242619,
1242756,
},
["Entropie réfractée"] = {
1241137,
},
["En des temps plus sûrs"] = {
1241138,
},
["Gore Burst [DNT]"] = {
1241145,
},
["Covered in Gore [DNT]"] = {
1241146,
},
["Ruée rance"] = {
1241155,
1241176,
1241249,
},
["Interrogation (DNT)"] = {
1241156,
1241158,
},
["Cris des damnés"] = {
1241157,
1241160,
1241161,
1241177,
},
["Plume de la Lumière"] = {
1241162,
1243559,
1270306,
1282400,
1282401,
1282407,
},
["Plume du Vide"] = {
1241163,
1243560,
1270309,
1282409,
1282410,
1282411,
},
["Utiliser la force"] = {
1241164,
},
["Chambre du Vide : parchevoiles"] = {
1241165,
1241166,
},
["Peste virulente (éclatement)"] = {
1241167,
},
["Peste d’effroi (éclatement)"] = {
1241171,
},
["Récupérer un réverbère naissant"] = {
1241181,
},
["Récupérer un banc d’Orgrimmar étroit"] = {
1241183,
},
["Récupérer une caisse renforcée de fer"] = {
1241184,
},
["Récupérer une table en bois résistant aux intempéries"] = {
1241185,
},
["Récupérer un banc en bois ficelé de cuir"] = {
1241186,
},
["Offrande de restauration"] = {
1241187,
},
["Reshii fortifié"] = {
1241190,
},
["Offrande de rapidité"] = {
1241191,
},
["[DNT] Sequenced Clues"] = {
1241195,
},
["[DNT] Second Clue"] = {
1241197,
},
["[DNT] Third Clue"] = {
1241198,
},
["[DNT] Heroic World Tier Scaling"] = {
1241201,
},
["Récupérer une guirlande lumineuse de Boralus"] = {
1241202,
},
["Récupérer un banc confortable couvert de peaux"] = {
1241203,
},
["Récupérer une grande bibliothèque d’Orgrimmar"] = {
1241204,
},
["Récupérer un petit tapis en cuir"] = {
1241205,
},
["Collect [DNT] Spiky Banded Barrel - DO NOT USE - duplicate"] = {
1241206,
},
["[DNT] Challenge Shul'ka"] = {
1241207,
},
["[DNT] ReverseCast: Challenge Shul'ka"] = {
1241208,
},
["[DNT] Phase Phase burrower Cosmetic"] = {
1241209,
},
["Champlosion"] = {
1241213,
},
["[DNT] Butterfly Druid Ping"] = {
1241215,
},
["[DNT] Vision of Self"] = {
1241218,
},
["Veille de la matriarche"] = {
1241219,
},
["Inoculation détonante"] = {
1241220,
},
["[DNT] Summon Vision of Self"] = {
1241222,
},
["Assaut suintant"] = {
1241223,
},
["Ornements en tisse-arcane"] = {
1241227,
1241262,
},
["[DNT] Six Stacks"] = {
1241229,
},
["[DNT] Five Stacks"] = {
1241230,
},
["[DNT] Prelaunch 14 Boss Event"] = {
1241232,
},
["[DNT] Four Stacks"] = {
1241233,
},
["[DNT] Three Stacks"] = {
1241234,
},
["Bâton de seigneur des maléfices"] = {
1241235,
},
["[DNT] Two Stacks"] = {
1241236,
},
["[DNT] One Stacks"] = {
1241237,
},
["Crachat empoisonné"] = {
1241248,
1256518,
},
["12.0 Delves - DevouringHost01 - V01 - Carry Object: Summon (Hufton)"] = {
1241256,
},
["Livraison de munitions"] = {
1241257,
},
["[DNT] Brain Channel - Leaning forward/down, Inspecting"] = {
1241259,
},
["[DNT] Grab"] = {
1241261,
},
["Char OC91"] = {
1241263,
},
["[DNT] Prelaunch 15 Boss Event"] = {
1241264,
},
["[DNT] Prelaunch 16 Boss Event"] = {
1241266,
},
["Rage de Lumière du Vide"] = {
1241267,
1241268,
},
["Gueule rasoir"] = {
1241278,
},
["Écailles épineuses"] = {
1241279,
1241281,
1241629,
1241630,
1260792,
1260793,
},
["Œuf cendré"] = {
1241280,
1241869,
1243217,
1243222,
1263450,
1267118,
},
["Braises de Belo’ren"] = {
1241282,
},
["Pick Aura [DNT]"] = {
1241284,
},
["Audace de tisse-arcane"] = {
1241289,
1241467,
},
["[DNT] Maintain Advert - Converse with Me"] = {
1241290,
},
["Plongeon lumineux"] = {
1241291,
1241292,
1241293,
},
["Fouissement arcanique"] = {
1241294,
1241297,
1241307,
1241310,
1241312,
1241330,
},
["Vision de vocation véritable"] = {
1241295,
},
["Enchaînement chargeur"] = {
1241298,
1241299,
1241308,
1241309,
},
["Arcanobouclier"] = {
1241303,
1255450,
},
["Alimenter la cosse énergétique"] = {
1241314,
},
["[DNT] OC Delve Belt Initial Setting"] = {
1241315,
},
["Récupérer un tonneau ficelé à pointes"] = {
1241323,
},
["Pierre d’héritage de vocation véritable - Vision"] = {
1241327,
},
["[DNT] Prelaunch 05 Boss Event"] = {
1241332,
},
["Chute mortelle"] = {
1241333,
1241875,
1246709,
},
["Enfouissement roulepoussière"] = {
1241334,
1241336,
1241337,
1241342,
1241343,
1241344,
},
["Plongeon du Vide"] = {
1241339,
1241340,
1241834,
},
["[DNT]Generic Power Bar Color - Grey/Web"] = {
1241348,
},
["[DNT]Machine go Range"] = {
1241349,
},
["[DNT]Machine go LT"] = {
1241350,
},
["Vision du conseil de la déesse"] = {
1241353,
},
["[DNT] Prelaunch 18 Boss Event"] = {
1241364,
},
["Récupérer une plateforme de poutres de Hurlevent"] = {
1241365,
},
["Pierre de foyer démoniaque"] = {
1241367,
},
["Balise chaotique"] = {
1241368,
1241370,
1241371,
1241372,
1241374,
1241375,
1241376,
1241377,
1241378,
1272246,
1272247,
1272248,
1272252,
1272253,
1272254,
1272257,
},
["[DNT] Brain Channel - Lean forward, Inspect (short)"] = {
1241369,
},
["[DNT] Void Stalker Emerge Area Trigger"] = {
1241373,
},
["[DNT] Summoned Chaos"] = {
1241379,
1252159,
},
["<DNT> Push Celestial Invitation"] = {
1241380,
},
["[DNT]cosmic missile"] = {
1241381,
},
["Récupérer une plateforme ronde de Hurlevent"] = {
1241383,
},
["Récupérer une grande plateforme de Hurlevent"] = {
1241384,
},
["Récupérer une petite plateforme de Hurlevent"] = {
1241385,
},
["Récupérer une plateforme inclinée de Hurlevent"] = {
1241386,
},
["Récupérer une plateforme de poutres de Lune-d’Argent"] = {
1241387,
},
["Récupérer une grande plateforme de Lune-d’Argent"] = {
1241388,
},
["Récupérer une petite plateforme de Lune-d’Argent"] = {
1241389,
},
["Récupérer une plateforme inclinée de Lune-d’Argent"] = {
1241390,
},
["Récupérer une plateforme ronde de Lune-d’Argent"] = {
1241391,
},
["Récupérer une plateforme de poutres de Bel’ameth"] = {
1241392,
},
["Récupérer une grande plateforme de Bel’ameth"] = {
1241393,
},
["Récupérer une petite plateforme de Bel’ameth"] = {
1241394,
},
["Récupérer une plateforme inclinée de Bel’ameth"] = {
1241395,
},
["Récupérer une plateforme ronde de Bel’ameth"] = {
1241396,
},
["Récupérer une plateforme de poutres d’Orgrimmar"] = {
1241397,
},
["Récupérer une plateforme ronde d’Orgrimmar"] = {
1241398,
},
["Récupérer une grande plateforme d’Orgrimmar"] = {
1241399,
},
["Récupérer une petite plateforme d’Orgrimmar"] = {
1241400,
},
["Récupérer une plateforme inclinée d’Orgrimmar"] = {
1241401,
},
["[DNT] Prelaunch 11 Boss Event"] = {
1241402,
},
["[DNT] Prelaunch 17 Boss Event"] = {
1241403,
},
["[DNT] Prelaunch 08 Rift Event"] = {
1241404,
},
["[DNT]Power up"] = {
1241407,
},
["[DNT] Prelaunch 10 Boss Event"] = {
1241408,
},
["[DNT] Prelaunch 12 Boss Event"] = {
1241411,
},
["[DNT] Prelaunch 06 Boss Event"] = {
1241415,
},
["[DNT] Prelaunch 09 Boss Event"] = {
1241416,
},
["Repositionnement d’esquive"] = {
1241419,
1241420,
1241513,
},
["[DNT] Modify Gravity"] = {
1241422,
},
["Cosmetic - Entangling Roots Visual - At Feet"] = {
1241424,
},
["Retraite temporelle"] = {
1241425,
},
["Frappe endeuillée"] = {
1241427,
},
["Destrier d’Inarius"] = {
1241429,
},
["Void Beam to Focus [DNT]"] = {
1241461,
},
["Marque de feu azur"] = {
1241500,
1241543,
1241550,
1241555,
1241559,
1241563,
},
["Déflagration rayonnante"] = {
1241502,
},
["Appel du vertueux"] = {
1241511,
},
["No Highlight Exclusion Aura [DNT]"] = {
1241516,
},
["Vide du Puits de ténèbres"] = {
1241518,
},
["Ouverture des portails de la capitale"] = {
1241527,
},
["Intuition adroite"] = {
1241530,
},
["Foi ardente"] = {
1241531,
},
["Sommeil enchanté"] = {
1241536,
1241539,
},
["Glas des cieux"] = {
1241542,
},
["Bénédictions du Puits de soleil"] = {
1241545,
1241552,
1241653,
},
["Entraînement stratégique de la Lame du Crépuscule"] = {
1241557,
1249102,
},
["Active Ambush [DNT]"] = {
1241561,
},
["La barricade du Crépuscule"] = {
1241564,
},
["Afflux d’écorce flétrie"] = {
1241565,
1241568,
1241572,
},
["Ambush Blocker [DNT]"] = {
1241566,
},
["Frappe de l’esprit"] = {
1241575,
1241578,
1241587,
},
["Blood Elf - Hold Void Crystal [DNT]"] = {
1241579,
},
["Embuscade fixée"] = {
1241591,
},
["Crachat arcanique"] = {
1241596,
},
["Morsures purulentes"] = {
1241598,
1241628,
},
["Résolution vindicative"] = {
1241600,
},
["Cascade dévastée"] = {
1241602,
1242243,
1242246,
1242248,
1242249,
1242490,
},
["Préparation à l’entrée dans Tazavesh, le marché dissimulé"] = {
1241604,
1241859,
1241861,
},
["Barrage maudit"] = {
1241609,
1241610,
1241611,
1241614,
1241973,
1253070,
1253072,
1253208,
1253449,
},
["Parchemin de résistance"] = {
1241625,
1249543,
},
["Ornements en soie du feu solaire"] = {
1241632,
},
["Édit de Lumière du Vide"] = {
1241640,
1241678,
},
["Attaques bondissantes"] = {
1241641,
1241644,
1241647,
},
["Édit de la Lumière"] = {
1241646,
1261217,
1265781,
},
["Sacrifice de marcheur du Vide"] = {
1241648,
},
["Récupération de lien"] = {
1241650,
},
["Ensemble : haute couture cramoisie de Lana’thel"] = {
1241657,
},
["Persécution de l’ombre"] = {
1241658,
},
["11.2 - Renown - Renown UI Unlock"] = {
1241660,
},
["12.0 Delves - DevouringHost01 - V01 - Injured Solider: Spawn Spell (Hufton)"] = {
1241673,
},
["Leçons de sagesse"] = {
1241674,
},
["12.0 Delves - DevouringHost01 - V01 - Injured Solider: Interact (Hufton)"] = {
1241675,
},
["Édit du Vide"] = {
1241676,
1261218,
1265793,
},
["Sendrax History (DNT)"] = {
1241684,
},
["Synthèse florifère"] = {
1241685,
},
["Heurtoir d’Ombregriffe"] = {
1241686,
1241692,
1241768,
1241769,
1241770,
1241807,
1241808,
1241836,
1244012,
1244097,
1244100,
1244101,
1244114,
1244293,
1272328,
1272329,
1273152,
1273153,
1281906,
1281954,
},
["[DNT] Obelisk Check"] = {
1241697,
},
["[DNT] Obelisk Spawned"] = {
1241698,
},
["[DNT] Spawn Obelisk"] = {
1241701,
1272255,
},
["Ailes de la liberté"] = {
1241704,
},
["Surnombre"] = {
1241705,
},
["Marche de la folie"] = {
1241707,
1244158,
},
["Cadavres – phase 4"] = {
1241709,
},
["Barrière séraphique"] = {
1241714,
1241717,
},
["[DNT] Obelisk Visuals"] = {
1241731,
},
["[DNT] Void Orb Visual"] = {
1241746,
1242519,
},
["Renifleur racine-rousse gangrené"] = {
1241750,
},
["Offrande requise"] = {
1241752,
1241814,
1252196,
},
["Infusion de portail"] = {
1241753,
1241776,
1241777,
1241778,
1242162,
1242185,
},
["Portail ombre-garde"] = {
1241754,
1241772,
1241781,
},
["[DNT] Void Orb Credit"] = {
1241755,
1242520,
1258108,
},
["Renifleur dent-sombre gangrené"] = {
1241756,
},
["Offrande du pacte"] = {
1241757,
},
["Don de sagacité"] = {
1241759,
},
["Renifleur poil-moisi gangrené"] = {
1241760,
},
["Précision du faucon-dragon"] = {
1241761,
},
["Focalisation frénétique"] = {
1241762,
},
["Renifleur corne-ébouriffe gangrené"] = {
1241763,
},
["Ténacité de la nature"] = {
1241764,
},
["Canalisation de mana"] = {
1241765,
1241787,
1241790,
1241791,
1241793,
1241795,
1241796,
},
["[DNT] On Quest Accept - Event"] = {
1241771,
},
["Autosynthèse"] = {
1241773,
},
["Frénésie fracassante"] = {
1241774,
1241832,
1243875,
},
["Despawn Ambush [DNT]"] = {
1241775,
},
["Griffes imbibées de Sang noir"] = {
1241779,
},
["[DNT] Outsiders helped"] = {
1241780,
},
["Griffe bénie par la Lumière"] = {
1241783,
1241799,
},
["Griffes d’Halazzi"] = {
1241784,
1252814,
},
["Dali"] = {
1241794,
},
["Idole de pierre maudite"] = {
1241801,
1241806,
1241809,
1242326,
},
["[DNT] Arriving to Cave"] = {
1241804,
},
["[DNT] Entering the Cave"] = {
1241811,
},
["12.0 Delves - DevouringHost01 - All - Destroy Items (Hufton)"] = {
1241815,
},
["Transport d’arme d’hast"] = {
1241816,
1243148,
},
["Obélisque de rapidité distordu dans le temps"] = {
1241820,
},
["Sphère maritime"] = {
1241823,
},
["Obélisque de restauration distordu dans le temps"] = {
1241825,
},
["Obélisque de l’assassin distordu dans le temps"] = {
1241826,
},
["[DNT] Give me your buff!"] = {
1241827,
},
["Marche-vague"] = {
1241830,
},
["Entraînement aux réflexes de la Lame du Crépuscule"] = {
1241835,
},
["Onde sacrée"] = {
1241838,
1241840,
},
["« Combustion »"] = {
1241839,
},
["Onde du Vide"] = {
1241841,
1241845,
},
["Essence d’Aln’hara"] = {
1241846,
1259755,
1259762,
},
["Vifs réflexes"] = {
1241851,
},
["Dévotion impie"] = {
1241858,
1270491,
},
["[DNT] Brain Channel - Lean forward, Use (short)"] = {
1241860,
},
["Prey Scouting Map Validation Aura [DNT]"] = {
1241863,
},
["[DNT] Boss 02 Hiding Aura"] = {
1241865,
},
["[DNT] Boss 02 RP Teleport"] = {
1241873,
},
["Forme de la Lumière"] = {
1241878,
1244536,
},
["[DNT] Kobyss Movement Speed Boost - Cosmetic"] = {
1241885,
},
["Réflexes ralentis"] = {
1241886,
},
["12.0 Delves - DevouringHost01 - V01 - Dead Solider: Spawn Spell (Hufton)"] = {
1241907,
},
["[DNT] Speed Boost - Fake"] = {
1241909,
1242100,
},
["En'liahn Periodic Cosmetic Stun [DNT]"] = {
1241921,
},
["Transport de carreau de baliste"] = {
1241928,
},
["Scrutation du vide"] = {
1241929,
},
["Problèmes de portail"] = {
1241931,
},
["Convergence de Lumière du Vide"] = {
1241932,
1242515,
1242517,
1261446,
},
["En'liahn Periodic Cosmetic Stun - Controller for Summoned En'liahn [DNT]"] = {
1241933,
},
["[DNT] Spawn M loop 1"] = {
1241936,
},
["Immolation de l’âme"] = {
1241937,
1242475,
1266696,
},
["Cosmetic - SitChairLow and Eat Apple"] = {
1241939,
},
["[DNT] Summon Fidoficus"] = {
1241941,
1241955,
},
["Mancie pour les personnages alliés"] = {
1241944,
},
["Sacrifice d’hydre"] = {
1241947,
},
["Start RTC: Allies [DNT]"] = {
1241950,
},
["Jump: Allies [DNT]"] = {
1241951,
},
["Bénédiction de requinquage"] = {
1241952,
},
["Q04b - First Aln'haran Tear collapsed - Kill Credit with Label to Player Only [DNT]"] = {
1241953,
},
["Orbe de requinquage"] = {
1241956,
},
["Offrande de brutalité"] = {
1241957,
},
["Anneau de pourriture"] = {
1241962,
1241977,
1241990,
1242004,
},
["[DNT] Spawn M loop 3"] = {
1241963,
},
["Credit: Injured Allies Observed [DNT]"] = {
1241970,
},
["Mancie pour les personnages adverses"] = {
1241971,
},
["Mancie pour les personnages captifs"] = {
1241972,
},
["Jump: Voidstalker Look [DNT]"] = {
1241974,
},
["Start RTC: Voidstalker [DNT]"] = {
1241975,
},
["Credit: Voidstalker Observed [DNT]"] = {
1241976,
},
["Jump: Captured [DNT]"] = {
1241978,
},
["Start RTC: Captured [DNT]"] = {
1241979,
},
["Credit: Captured Observed [DNT]"] = {
1241980,
},
["Bombe à retardement kareshi"] = {
1241991,
1242024,
1242033,
},
["Penne de la Lumière"] = {
1241992,
1242093,
1242232,
1263430,
},
["Offrande de compétition"] = {
1241993,
},
["Détection linéraire"] = {
1241994,
},
["Échos du destin"] = {
1242000,
1242006,
},
["[DNT] Prelaunch 07 Boss Event"] = {
1242001,
},
["Tentative de désarmement"] = {
1242005,
1259286,
1259477,
},
["[DNT] Prelaunch 13 Boss Event"] = {
1242007,
},
["Déflagration soudaine"] = {
1242009,
},
["Ailembrase invoqué"] = {
1242012,
},
["[DNT] Fade"] = {
1242014,
1244256,
},
["[DNT] 11.1.7 Diablo Promo Treasure Goblin - Affix - Health Globes - Bunny"] = {
1242015,
},
["Écrase-moi"] = {
1242017,
},
["Lance d’explosion d’ombre"] = {
1242028,
1242041,
1242045,
1242048,
1242070,
},
["Spasme inquiétant"] = {
1242030,
},
["Échos jumeaux"] = {
1242031,
1242759,
},
["[DNT] Inscribed Oar"] = {
1242037,
},
["Frénésie de pyrite"] = {
1242043,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_Gourd01.m2"] = {
1242052,
},
["Récupérer des courges d’Harandar évidées"] = {
1242053,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_HangingGourds02.m2"] = {
1242054,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_HangingGourds03.m2"] = {
1242055,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_BottleGourd01.m2"] = {
1242056,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_BottleGourd02.m2"] = {
1242057,
},
["Récupérer une gourde d’eau de source à bouchon"] = {
1242058,
},
["Récupérer un porte-plantes haranir"] = {
1242059,
},
["Récupérer une meule ombreforge"] = {
1242063,
},
["Récupérer une scie sur table sombrefer"] = {
1242064,
},
["Récupérer une bibliothèque de Forgefer"] = {
1242065,
},
["Récupérer une petite bibliothèque de Forgefer"] = {
1242066,
},
["Récupérer un réverbère rochenoire"] = {
1242067,
},
["Récupérer une rotonde imprégnée de Lumière"] = {
1242068,
},
["Agressivité croissante"] = {
1242072,
1242074,
},
["Contamination"] = {
1242073,
1269352,
1269355,
1284257,
1284258,
1294930,
1294931,
1294932,
},
["Récupérer un bol de pigments haranir rougeâtre"] = {
1242079,
},
["Récupérer un bol de pigments haranir détrempé"] = {
1242080,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_PaintBowl03.m2"] = {
1242081,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_PaintBowl04.m2"] = {
1242082,
},
["Penne du Vide"] = {
1242091,
1242094,
1242234,
1263435,
},
["[DNT] Speed Boost - Fake - Revealed"] = {
1242103,
},
["Récupérer une bibliothèque de Kharanos"] = {
1242104,
},
["Récupérer une chaise de Forgefer volée"] = {
1242105,
},
["Récupérer une lanterne suspendue de Thelsamar"] = {
1242106,
},
["Récupérer une table de Forgefer en bois"] = {
1242107,
},
["Récupérer une table foudrepique carrée"] = {
1242108,
},
["Récupérer une table naine ronde"] = {
1242109,
},
["Récupérer une table de Forgefer ornée"] = {
1242110,
},
["Récupérer un puits marteau-hardi délabré"] = {
1242111,
},
["Récupérer une fontaine marteau-hardi envahie"] = {
1242112,
},
["[DNT] Speed Boost - Fake - Warning"] = {
1242113,
},
["Tissage de rêves"] = {
1242114,
1242115,
1242116,
},
["Récupérer un chandelier sombrefer"] = {
1242117,
},
["Marée galvanique"] = {
1242118,
},
["Frénésie du réveil"] = {
1242119,
1242122,
1242125,
},
["Feu du phénix"] = {
1242127,
1242129,
},
["Goal Area Trigger (DNT)"] = {
1242132,
},
["Engorgement d’âmes"] = {
1242133,
},
["Entaille aggravée"] = {
1242135,
},
["[TEMP] Abundance - Enchanting - Combat Phase"] = {
1242141,
},
["Rayon de hâle"] = {
1242149,
},
["[DNT] M loop 1 pre"] = {
1242150,
},
["[DNT] LT Shine before spawn"] = {
1242155,
},
["Séquelles du Puits de l’aube"] = {
1242160,
},
["Projectile du Vide"] = {
1242161,
1242387,
},
["[dnt] Ethereal missile"] = {
1242166,
},
["Transport d’aide"] = {
1242168,
},
["Voile nécrotique"] = {
1242172,
1242174,
1242175,
1242178,
1256194,
},
["Récupérer un rideau élégant noué à droite"] = {
1242176,
},
["Chancre de gardelumière"] = {
1242180,
1242200,
1242213,
1254046,
},
["[DNT] Orweyna Walking to War Gear"] = {
1242181,
},
["12.0 Delves - DevouringHost01 - V01 - Ballista: Interact (Hufton)"] = {
1242183,
},
["12.0 Delves - DevouringHost01 - V01 - Ballista: Spawn Spell (Hufton)"] = {
1242190,
},
["Soulèvement sauvage"] = {
1242192,
1275887,
},
["Drain de potentiel"] = {
1242193,
1242201,
1245476,
1253738,
1253741,
},
["Conséquences brûlantes"] = {
1242208,
1242212,
1242222,
},
["Givregarde"] = {
1242228,
},
["Mal de la téléportation"] = {
1242233,
1261411,
},
["Impatience de Nostwin"] = {
1242240,
},
["Propagation chancreuse"] = {
1242244,
},
["Cours du temps"] = {
1242245,
1243496,
},
["Lien de carburant"] = {
1242250,
},
["Portail inquiétant"] = {
1242251,
1242267,
1242268,
1242633,
1242638,
1242641,
1242676,
1242677,
1242695,
},
["Ramassage d’arme"] = {
1242253,
},
["Sève visqueuse"] = {
1242254,
},
["[DNT] 1 Hour Spawn Timer"] = {
1242256,
},
["Pennes imprégnées"] = {
1242260,
1282768,
1282776,
},
["Voleur de bière pelombre"] = {
1242265,
},
["Aile du Vide royale"] = {
1242272,
},
["Disparition des goules inférieures"] = {
1242274,
},
["[DNT] No Flirting"] = {
1242275,
},
["Appel de la Légion : inquisiteur infernal"] = {
1242276,
},
["[DNT] Air Tank Cosmetic"] = {
1242277,
},
["Évent de sang"] = {
1242278,
1242282,
},
["[DNT] machine Shine before spawn"] = {
1242288,
},
["Seigneur de la mort"] = {
1242289,
1256813,
1292072,
1293166,
},
["[DNT] M loop 2 pre"] = {
1242290,
},
["[DNT] M loop 3 pre"] = {
1242291,
},
["[DNT] Pre- machine visual Check"] = {
1242292,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_Mortar01.m2"] = {
1242296,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_PigmentGourd01.m2"] = {
1242297,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_PigmentGourd02.m2"] = {
1242298,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_Bowl01.m2"] = {
1242299,
},
["Récupérer un grand cristal chargé d’éther"] = {
1242300,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Ritual_Crystal02_Floating.m2"] = {
1242301,
},
["Récupérer un cristal chargé d’éther ambiant"] = {
1242302,
},
["Bande frémissante"] = {
1242303,
},
["Custom Hunt [DNT]"] = {
1242305,
},
["Déguisement de sectateur du Crépuscule"] = {
1242307,
1246263,
},
["Récupérer une B.O.Î.T.E. gnome"] = {
1242327,
},
["Récupérer un automate gardien de Gnomeregan"] = {
1242328,
},
["Récupérer un ancien attrape-Gnomes industriel"] = {
1242329,
},
["Récupérer un réverbère gnome mécanique"] = {
1242330,
},
["Récupérer une machine de récupération obsolète"] = {
1242331,
},
["Récupérer un projecteur suspendu de Mécagone"] = {
1242332,
},
["Récupérer un distributeur de nourriture de Mécagnome"] = {
1242333,
},
["Récupérer une méga-bobine Tesla gnome"] = {
1242334,
},
["Récupérer une bobine Tesla gnome"] = {
1242335,
},
["Récupérer un chandelier de Forgefer"] = {
1242336,
},
["Récupérer un emblème de Forgefer en acier"] = {
1242337,
},
["Récupérer un piquet de Forgefer"] = {
1242338,
},
["Récupérer une clôture de Forgefer"] = {
1242339,
},
["Siphonneur de vitesse"] = {
1242340,
1242341,
1242342,
},
["Harmonisation à l’éther"] = {
1242344,
1242345,
1242346,
},
["Amélioration gavée d’âmes"] = {
1242347,
},
["[DNT] Ping Compressed Air"] = {
1242348,
},
["Tsunami arcanique"] = {
1242357,
1245422,
},
["Portal: Voidstorm Muster Point [DNT]"] = {
1242359,
1285019,
},
["Récupérer une petite lampe d’avertissement d’urgence"] = {
1242361,
},
["Récupérer une lampe d’avertissement d’urgence"] = {
1242362,
},
["Récupérer une lampe-œil de Mécagone"] = {
1242363,
},
["Récupérer un soleil artificiel miniature de Mécagone"] = {
1242364,
},
["Récupérer un lance-flammes de sécurité gnome"] = {
1242365,
},
["Récupérer un canapé charmant"] = {
1242366,
},
["Récupérer un grand rouage M.A.I.S.O.N."] = {
1242367,
},
["Appel de la Légion : écorcheuse infernale"] = {
1242368,
},
["12.0 Delves - DevouringHost01 - V01 - Ballista: Part 3 Interact (Hufton)"] = {
1242369,
},
["12.0 Delves - DevouringHost01 - V01 - Barricade: Part 3 Interact (Hufton)"] = {
1242370,
},
["Bond infernal"] = {
1242371,
1242378,
1277058,
1277094,
},
["Knockback Trigger"] = {
1242372,
1250184,
1250196,
1250198,
},
["Summon Anguish [DNT]"] = {
1242379,
1242380,
1242385,
},
["Faille erratique"] = {
1242388,
1243941,
1244112,
1246616,
},
["Vol d’âme infernal"] = {
1242390,
},
["Appel de la Légion : geôlier infernal"] = {
1242391,
},
["Sean's Blocking Aura (DNT)"] = {
1242392,
},
["Saut phasique"] = {
1242410,
1242414,
1242421,
1242432,
},
["[DNT] Delves Boss Underwater Effect"] = {
1242411,
},
["Ping Abandon (DNT)"] = {
1242417,
},
["Explosion brutale"] = {
1242426,
},
["Trap Activated [DNT]"] = {
1242427,
},
["Despawn Ping [DNT]"] = {
1242428,
},
["[DNT]DO not target me if I have this Soulfire Convergence"] = {
1242429,
},
["[DNT]DO not target me if I have Soulfray Annihilation"] = {
1242434,
},
["Conversation d’acceptation de la quête du gardien d’Arator."] = {
1242435,
},
["Charge furibonde"] = {
1242453,
1242543,
},
["Lunettes de précision œil-de-mage"] = {
1242461,
},
["Lentille cristalline de scribe thalassien"] = {
1242462,
},
["Scruteuses de texte sans défaut"] = {
1242463,
},
["Prisme runique thalassien harmonisé"] = {
1242464,
},
["Tranchant saturé de Vide"] = {
1242465,
1242466,
},
["Ensorcelle"] = {
1242467,
1242485,
},
["Vitalité sereine"] = {
1242468,
1285660,
},
["[DNT] Galvanic Tide - Base"] = {
1242491,
},
["[DNT] Voidling"] = {
1242494,
},
["Épouvantable"] = {
1242495,
},
["Catastrophique"] = {
1242496,
},
["Écho psychoclaste"] = {
1242498,
},
["Lancer de pourriture"] = {
1242499,
1242501,
},
["KristyTest"] = {
1242505,
},
["Pierre de foyer cosmique"] = {
1242509,
1261068,
},
["Hors de la page"] = {
1242510,
1252945,
1252959,
1279802,
1286887,
1304315,
},
["Appel de file-dunes"] = {
1242521,
1244891,
},
["Est un balai"] = {
1242527,
},
["Invocation de traqueur dimensionnel"] = {
1242534,
},
["Ping d’Arator pour revenir des quêtes"] = {
1242544,
},
["Griffes fantômes"] = {
1242547,
1242552,
},
["Dissolve In Visual"] = {
1242548,
},
["[DNT] Stop dressing like that"] = {
1242549,
},
["Faux de décomposition"] = {
1242561,
1282565,
},
["Furie sombregueule"] = {
1242590,
1242591,
1242593,
1242595,
1242603,
1242605,
1242606,
1242612,
1242615,
1242617,
1242644,
1243004,
},
["Inoculation chancreuse"] = {
1242597,
},
["Corruption purulente"] = {
1242601,
},
["Obélisque de brutalité distordu dans le temps"] = {
1242607,
},
["Obélisque du Vide distordu dans le temps"] = {
1242609,
},
["Obélisque de compétition distordu dans le temps"] = {
1242610,
},
["Obélisque du pacte distordu dans le temps"] = {
1242611,
},
["Trépas chancreux"] = {
1242616,
1271967,
1271974,
1271975,
1272116,
},
["[DNT] Leviathan Cosmetic Aura"] = {
1242620,
},
["Invocation d’un prétendant de la Garde funeste"] = {
1242621,
},
["[DNT] Reuse Me"] = {
1242624,
},
["Wrath of Void (DNT)"] = {
1242626,
},
["Fureteuses verdoyantes"] = {
1242648,
1258588,
},
["Souffle luméclat"] = {
1242664,
},
["AI Brain - Generic - NPCs Interact - Ad on Aura: ChannelCastDirected and Cower (Hufton)"] = {
1242665,
},
["Descente des ténèbres"] = {
1242666,
},
["Lames-de-l’ombre"] = {
1242678,
1242681,
1280918,
},
["Putriflor"] = {
1242691,
1242749,
1242969,
},
["Aider Alleria"] = {
1242696,
1242709,
},
["Synchronisation harmonique"] = {
1242699,
},
["[DNT] Quest - Accept"] = {
1242701,
1243525,
},
["[DNT] Z3 Quest Accept"] = {
1242702,
},
["[DNT] Test Sound Water Boiling Bolt"] = {
1242741,
1244595,
},
["[DNT] Ping Flyers"] = {
1242744,
},
["Équiper de force un bouclier de garde elfe de sang"] = {
1242746,
1303836,
},
["Maléfice de sangsue renforcé"] = {
1242751,
1242754,
1242755,
1242760,
},
["Hôte indigne"] = {
1242752,
},
["Afflux tonifiant"] = {
1242757,
1242761,
1242767,
1242785,
},
["Sculpte-âme amélioré"] = {
1242763,
},
["Fouettage lacérant"] = {
1242766,
},
["Douce délivrance"] = {
1242768,
1244307,
},
["[DNT] Test Sound Water Underwater Bolt Large"] = {
1242771,
},
["Rune d’évitement renforcée"] = {
1242772,
1242773,
1242774,
},
["Foulée de pérégrin"] = {
1242775,
},
["Âme éthérienne ingérée"] = {
1242777,
1242780,
},
["Menace fantomatique"] = {
1242779,
},
["Fouet arcanique"] = {
1242784,
},
["Atrium Ombreux – Jour 1"] = {
1242786,
},
["Taillade furieuse"] = {
1242790,
1242797,
1242810,
},
["Incubation de flammes"] = {
1242792,
1283491,
},
["Bénédiction de vitesse renforcée"] = {
1242798,
1242799,
1242800,
1242807,
},
["Flammes de la Lumière"] = {
1242803,
},
["Vent de feu éphémère"] = {
1242804,
1242812,
},
["Récupérer une petite bibliothèque d’Orgrimmar"] = {
1242811,
},
["Récupérer une treille robuste en bois"] = {
1242813,
},
["Flammes du Vide"] = {
1242815,
},
["[DNT] Outsider Found"] = {
1242818,
},
["Masse vivante"] = {
1242823,
1242989,
},
["Imprégnation d’énergie de reshii"] = {
1242841,
1242842,
},
["Trésor inattendu"] = {
1242844,
1242845,
},
["12.0 Delves - DevouringHost - Submerge (Hufton)"] = {
1242846,
},
["Dans un esquif"] = {
1242847,
1242848,
1242852,
1242854,
1242859,
1242861,
1242876,
1242898,
1242899,
1242908,
1244239,
1244240,
1244241,
1244288,
1249195,
1249196,
1249197,
},
["[DNT] Show Siphon Energy"] = {
1242849,
},
["Expulsion de parasites"] = {
1242850,
1242864,
1242865,
1254199,
1265015,
1265016,
1275554,
1275555,
1275556,
1275557,
1275558,
1283297,
1283298,
},
["[DNT] Siphon Energy"] = {
1242851,
},
["Floraison d’Aln’hara"] = {
1242855,
},
["Mutilation des échos"] = {
1242860,
1242868,
1242869,
1242887,
1242976,
1256331,
},
["Doute instillé"] = {
1242862,
},
["Scritches and Scratches On Me (DNT)"] = {
1242863,
},
["Cerveaux IA – DruideChatGriffure"] = {
1242870,
},
["Cris d’un ciel oublié : An’xoth"] = {
1242875,
},
["Gravité abyssale"] = {
1242881,
},
["Pétales grinçants"] = {
1242889,
1242890,
},
["[DNT] Take Fish"] = {
1242891,
1242892,
1242893,
1242894,
},
["Cris d’un ciel oublié : An’zuq"] = {
1242895,
},
["Echo Spawn FX [DNT]"] = {
1242896,
},
["Cris d’un ciel oublié : An’shuul"] = {
1242897,
},
["Implosion abyssale"] = {
1242901,
},
["Maintain Summon [DNT]"] = {
1242902,
1302324,
},
["Nova de l’âme"] = {
1242903,
},
["Cendres de Belo’ren"] = {
1242904,
},
["[DNT] Warning Decal"] = {
1242906,
},
["Gangrepointe"] = {
1242909,
1242916,
1242973,
1242997,
1250630,
},
["Infusion de jade"] = {
1242910,
},
["Pétales tranchants"] = {
1242912,
},
["Bénédiction de l’aumônière"] = {
1242914,
1243075,
},
["Techniques interdites"] = {
1242917,
},
["Summon Prey [DNT]"] = {
1242919,
1242922,
1242923,
1242924,
1242925,
1242926,
1242927,
1242928,
1242929,
1242930,
1242931,
1242932,
1242933,
1242934,
1242935,
1242936,
1242937,
1242938,
1242939,
1242940,
1242941,
1242942,
1242943,
1242944,
1242945,
1242946,
1242947,
1242948,
1242949,
1242950,
1302320,
1302321,
1302322,
1302323,
},
["[DNT] Brain Channel - dummy (5 mins/movement breaks)"] = {
1242920,
},
["Train de marchandises"] = {
1242921,
},
["Bienfait sombre"] = {
1242952,
},
["Écho de Nalorakk"] = {
1242953,
},
["Force du nombre"] = {
1242955,
1242960,
},
["Furie du Vide"] = {
1242956,
},
["[DNT] Conversation Starter"] = {
1242959,
},
["AI Brains - Chat Periodic (NO CHANNEL) - Pt 01 - Breakable [DNT]"] = {
1242961,
},
["Override Aura [DNT]"] = {
1242970,
},
["Échos radieux"] = {
1242981,
},
["[DNT] Creature - Summon Cover"] = {
1242985,
},
["Expulsion ombreuse"] = {
1242993,
},
["[DNT] Darkmaw Frenzy Cosmetic"] = {
1242999,
},
["Fureur du dieu de la guerre"] = {
1243002,
1243011,
1243015,
1243029,
1243273,
1243488,
},
["Mécarmure forgée par la Lumière"] = {
1243003,
},
["Persévérance de Momentus"] = {
1243005,
1243008,
},
["Piqûre détachée"] = {
1243010,
1243019,
1243023,
1243027,
},
["Vitesse prédatrice"] = {
1243012,
},
["Fracas de sable"] = {
1243017,
},
["Doubles serres"] = {
1243020,
},
["Fureur des dieux de la guerre"] = {
1243025,
},
["Récupérer un piquet gnome"] = {
1243031,
},
["Récupérer une clôture gnome"] = {
1243032,
},
["Récupérer une caisse à mouvement perpétuel"] = {
1243033,
},
["Récupérer un tonneau-tige scellé par des vis"] = {
1243034,
},
["Récupérer un tonneau-tige auto-fermant"] = {
1243035,
},
["Récupérer une petite caisse mécanique"] = {
1243036,
},
["Récupérer une chaise à boulons"] = {
1243037,
},
["Récupérer un petit rouage M.A.I.S.O.N."] = {
1243038,
},
["Récupérer une pile de rouages gnomes"] = {
1243039,
},
["Récupérer un recalibrateur atomique désactivé"] = {
1243040,
},
["Récupérer un méca-coffre de méca-stockage"] = {
1243041,
},
["Récupérer un râtelier d’armurerie de Mécagone"] = {
1243042,
},
["Récupérer une table de maléfices durable"] = {
1243043,
},
["Récupérer une longue table recouverte de cuir"] = {
1243044,
},
["Récupérer une penderie ouverte d’Orgrimmar"] = {
1243045,
},
["Récupérer un miroir sur pied de Tranchevent"] = {
1243046,
},
["Récupérer une fontaine de Tranchevent"] = {
1243047,
},
["Récupérer une table de pique-nique de déboisement"] = {
1243048,
},
["Récupérer une longue table durable"] = {
1243049,
},
["Récupérer une table de bar de Tranchevent"] = {
1243050,
},
["Récupérer un tonneau ouvert ficelé à pointes"] = {
1243051,
},
["Récupérer une caisse ouverte renforcée de fer"] = {
1243052,
},
["Relique suspendue"] = {
1243061,
},
["Le destin des dévorés"] = {
1243062,
},
["[DNT] Checkpoint Stone Despawn"] = {
1243065,
},
["Fardeau de guerre"] = {
1243078,
1249100,
},
["Méditation au combat"] = {
1243097,
},
["Esprit affluent"] = {
1243104,
},
["Vision horrifique"] = {
1243105,
1243113,
},
["[DNT] Challenge Venel Lightblood"] = {
1243107,
},
["Dispersion de brume"] = {
1243110,
1243112,
},
["Griffe dimensionnelle incorporelle"] = {
1243118,
1243121,
1243308,
1243415,
},
["[DNT] Brain Channel [SITTING] - dummy (5 mins/movement breaks)"] = {
1243123,
},
["12.0 Delves - DevouringHost01 - V01 - Pickup and Carry: Summon (Hufton)"] = {
1243128,
},
["Griffes radieuses"] = {
1243131,
},
["[DNT] Brain Channel - SitGround and Talk Breakable"] = {
1243132,
},
["Frappe dimensionnelle incorporelle"] = {
1243133,
},
["Granule de Vide B"] = {
1243134,
},
["Granule de Vide C"] = {
1243135,
},
["Granule de Vide D"] = {
1243136,
},
["Volée vengeresse"] = {
1243140,
1243141,
1243142,
1243340,
},
["Annulation d’aura : plongée phasique"] = {
1243146,
},
["Piqué de floraison"] = {
1243149,
},
["Eat My Corpse (DNT)"] = {
1243152,
},
["Voie du serpent"] = {
1243155,
},
["Silk Ball [DNT]"] = {
1243160,
},
["Bénédiction : santé triomphante"] = {
1243161,
1273317,
},
["En compagnie de Chana et Iz’ken"] = {
1243163,
},
["Rupture de confinement"] = {
1243165,
1243272,
},
["<DNT> Summon Chana"] = {
1243168,
},
["Bénédiction : victoire de la détente"] = {
1243171,
1273336,
},
["<DNT> Summon Iz'ken"] = {
1243172,
},
["Bénédiction : vagues victorieuses"] = {
1243173,
1273348,
},
["Bénédiction : présence victorieuse"] = {
1243174,
1276083,
},
["Bénédiction : colportage de la victoire"] = {
1243175,
1273359,
},
["Bénédiction : subterfuge victorieux"] = {
1243176,
1273372,
},
["Bénédiction : afflux d’abondance"] = {
1243177,
1273402,
},
["Bénédiction : victoire à tout prix"] = {
1243178,
1273699,
1283756,
},
["Bénédiction : croissance victorieuse"] = {
1243179,
1274177,
},
["Bénédiction : chasse sans fin"] = {
1243184,
1273318,
},
["Bénédiction : chasse à la simplicité"] = {
1243185,
1273339,
},
["Bénédiction : adaptation dévouée"] = {
1243186,
1277714,
},
["Bénédiction : rendement garanti"] = {
1243187,
1276094,
},
["Bénédiction : colportage de la chasse"] = {
1243189,
1273360,
},
["Bénédiction : la chasse futée"] = {
1243190,
1273391,
},
["Bénédiction : guide de la moisson"] = {
1243191,
1273404,
1281578,
},
["Bénédiction : prédation risquée"] = {
1243192,
1274009,
1280904,
},
["Bénédiction : patience en chasse"] = {
1243193,
1274308,
1274311,
},
["Bénédiction : flamme de vitalité"] = {
1243194,
1273324,
},
["Bénédiction : flamme ondulante"] = {
1243195,
1277707,
},
["Bénédiction : flamme flottante"] = {
1243196,
1273353,
},
["Bénédiction : flamme ensorcelante"] = {
1243197,
1276099,
},
["Bénédiction : colportage du feu"] = {
1243198,
1273361,
},
["Bénédiction : flamme rampante"] = {
1243200,
1273395,
},
["Bénédiction : récolte hâtive"] = {
1243201,
1273405,
},
["Bénédiction : verre vorace"] = {
1243202,
1273696,
},
["Bénédiction : flamme d’accomplissement éternel"] = {
1243203,
1274391,
1274452,
},
["Bénédiction : guerre d’usure"] = {
1243204,
1273332,
},
["Bénédiction : guerre contre les menaces"] = {
1243205,
1273345,
1273346,
1273347,
1276233,
},
["Bénédiction : guerre contre les flots"] = {
1243206,
1273354,
},
["Bénédiction : moisson guerrière"] = {
1243207,
1276107,
},
["Bénédiction : colportage de la guerre"] = {
1243208,
1273362,
},
["Bénédiction : préparatifs de temps de guerre"] = {
1243209,
1273399,
},
["Bénédiction : abondance permanente"] = {
1243210,
1273457,
1273519,
1273535,
},
["Bénédiction : festin dangereux"] = {
1243211,
1274138,
},
["Bénédiction : commandement chevronné"] = {
1243213,
},
["Blessing: Eagle-Pangolin (WIP)"] = {
1243214,
},
["Blessing: Eagle/Capybara (WIP)"] = {
1243215,
},
["Blessing: Eagle/Threshadon (WIP)"] = {
1243216,
},
["Sombre viscosité"] = {
1243220,
1243270,
},
["Blessing: Eagle/Snapdragon (WIP)"] = {
1243221,
},
["Blessing: Eagle/Mammoth (WIP)"] = {
1243223,
},
["Vereesa est proche"] = {
1243224,
1243250,
},
["Blessing: Eagle/Spider (WIP)"] = {
1243225,
},
["Blessing: Eagle/Rat (WIP)"] = {
1243226,
},
["Blessing: Eagle/Shark (WIP)"] = {
1243227,
},
["Blessing: Eagle/Giant (WIP)"] = {
1243228,
},
["Blessing: Lynx/Pangolin (WIP)"] = {
1243230,
},
["Blessing: Lynx/Capybara (WIP)"] = {
1243231,
},
["Blessing: Lynx/Threshadon (WIP)"] = {
1243232,
},
["Blessing: Lynx/Snapdragon (WIP)"] = {
1243233,
},
["Blessing: Lynx/Mammoth (WIP)"] = {
1243234,
},
["Blessing: Lynx/Spider (WIP)"] = {
1243235,
},
["Blessing: Lynx/Rat (WIP)"] = {
1243236,
},
["Blessing: Lynx/Shark (WIP)"] = {
1243238,
},
["Blessing: Lynx/Giant (WIP)"] = {
1243239,
},
["Blessing: Dragonhawk/Pangolin (WIP)"] = {
1243240,
},
["Blessing: Dragonhawk/Capybara (WIP)"] = {
1243241,
},
["Blessing: Dragonhawk/Threshadon (WIP)"] = {
1243243,
},
["Blessing: Dragonhawk/Snapdragon (WIP)"] = {
1243244,
},
["Blessing: Dragonhawk/Mammoth (WIP)"] = {
1243245,
},
["Blessing: Dragonhawk/Spider (WIP)"] = {
1243246,
},
["Blessing: Dragonhawk/Rat (WIP)"] = {
1243247,
},
["Blessing: Dragonhawk/Shark (WIP)"] = {
1243248,
},
["Blessing: Dragonhawk/Giant (WIP)"] = {
1243249,
},
["Blessing: Bear/Pangolin (WIP)"] = {
1243252,
},
["Blessing: Bear/Capybara (WIP)"] = {
1243253,
},
["Blessing: Bear/Threshadon (WIP)"] = {
1243254,
},
["Blessing: Bear/Snapdragon (WIP)"] = {
1243255,
},
["Blessing: Bear/Giant (WIP)"] = {
1243256,
},
["Blessing: Bear/Shark (WIP)"] = {
1243257,
},
["Fureteurs luméclats"] = {
1243258,
1243260,
1243261,
},
["Blessing: Bear/Mammoth (WIP)"] = {
1243259,
},
["Blessing: Bear/Spider (WIP)"] = {
1243262,
},
["Blessing: Bear/Rat (WIP)"] = {
1243263,
},
["Survol de la zone"] = {
1243271,
},
["Ysera Corrupted (DNT)"] = {
1243276,
},
["Ysera Death  (DNT)"] = {
1243277,
},
["Ysera Rebirth  (DNT)"] = {
1243278,
},
["Vereesa est proche (Nettoyage)"] = {
1243279,
},
["Entropie instable"] = {
1243282,
},
["[DNT] Collect"] = {
1243303,
},
["Explosion de tempête du Vide"] = {
1243304,
1243305,
},
["Scène client du bombardement"] = {
1243313,
},
["Flamme infinie"] = {
1243320,
},
["Aethas est proche"] = {
1243321,
1243324,
},
["Intro k’areshi"] = {
1243322,
},
["Aethas est proche (Nettoyage)"] = {
1243325,
},
["[DNT] Z1 Quest Accept"] = {
1243331,
},
["[DNT] Z4 Quest Accept"] = {
1243332,
},
["Manifestation du Vide"] = {
1243333,
1243591,
},
["[DNT] The Silversun Compact - Completed"] = {
1243334,
},
["Traité de Solargent"] = {
1243335,
},
["Suffusion du Vide"] = {
1243336,
1258534,
1264038,
},
["Zo’ya"] = {
1243337,
},
["[DNT] Torment Dragonhawk"] = {
1243341,
},
["Tourment de la Lumière"] = {
1243342,
1254235,
},
["Plongeur indifférent"] = {
1243343,
},
["Rafale brisevoile"] = {
1243346,
1243347,
1243508,
1250171,
1250173,
},
["Phénomène floral"] = {
1243352,
},
["Récupérer une bannière du quartier des Nains"] = {
1243353,
},
["Récupérer un sac de couchage grumelot"] = {
1243354,
},
["Récupérer un porte-bougie à défenses"] = {
1243355,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Storage_Basket01.m2"] = {
1243357,
1262125,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Storage_HangingBasket01.m2"] = {
1243358,
1262126,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Furniture_Stool01.m2"] = {
1243359,
},
["Récupérer un rideau mural elfe majestueux"] = {
1243360,
},
["Récupérer une carafe à vin de l’Allée du meurtre"] = {
1243361,
},
["Récupérer un solvin thalassien en libre-service"] = {
1243362,
},
["[DNT] Solentino go home"] = {
1243363,
},
["[DNT] Phase Lost Creeper"] = {
1243364,
},
["Piratage des foules I"] = {
1243365,
},
["Piratage des foules II"] = {
1243366,
},
["Piratage des foules III"] = {
1243367,
},
["[DNT] Excite Crowd Location Marker"] = {
1243378,
},
["[DNT] Targeting Trigger"] = {
1243382,
},
["Paillis !"] = {
1243383,
1243384,
1243385,
},
["Previs Area Trigger"] = {
1243390,
},
["[DNT] Update Phase Delay"] = {
1243395,
},
["(DNT) Start Conversation"] = {
1243398,
1243547,
1247527,
1251802,
},
["En train d’espionner le seigneur de l’ombre Vesheen"] = {
1243399,
},
["[DNT] Ethereal Challenge Room - Initialization"] = {
1243401,
1252804,
},
["Fureur des échos"] = {
1243405,
1243408,
1243447,
1255485,
1261976,
1262063,
},
["Passer à la phase 02"] = {
1243406,
},
["Fente dévorante"] = {
1243409,
1243470,
1243473,
},
["Passer à la phase 03"] = {
1243410,
},
["Frappe de lance dimensionnelle"] = {
1243411,
},
["Passer à la phase finale"] = {
1243420,
},
["Récupérer un lit à vapeur gnome"] = {
1243422,
},
["Récupérer une table à pignons gnome"] = {
1243423,
},
["Récupérer une table à doubles pignons"] = {
1243424,
},
["Récupérer un plat de nouilles menthe caramel"] = {
1243425,
},
["Récupérer une tasse à thé élégante dracthyr"] = {
1243426,
},
["Récupérer un pot de cendremiel décoratif"] = {
1243427,
},
["Récupérer un pain de mine tranché de Dornic"] = {
1243428,
},
["Récupérer une brique de bienvenue terrestre en forme de fromage"] = {
1243429,
},
["[DNT] [AUTOGEN] Collect 12BE_BloodElf_Food_CheeseBoard01.m2 - DO NOT USE - duplicate"] = {
1243430,
},
["Récupérer un traversin élégant"] = {
1243431,
},
["Téléportation phasique"] = {
1243432,
1243437,
1243438,
1243439,
1243441,
1243442,
1243444,
1243445,
1250106,
},
["Maîtrise des orbes"] = {
1243435,
1272960,
},
["Déflagration de pages"] = {
1243443,
1243446,
},
["Serment de vengeance"] = {
1243448,
},
["Envenimement"] = {
1243452,
1310360,
},
["Convergence du Vide"] = {
1243453,
1247738,
1252112,
1270009,
1270263,
},
["Tourbillon sauvage"] = {
1243462,
1243464,
1243782,
},
["En tenue"] = {
1243463,
},
["[DNT] Piloting Warframe Creature - Maintain"] = {
1243465,
},
["[DNT] Piloting Warframe Creature - Summon"] = {
1243466,
},
["Pilotage d’exossature"] = {
1243467,
},
["Étêtard"] = {
1243471,
},
["[DNT] Jump Charge Into Arena"] = {
1243472,
1243475,
1243523,
1243524,
},
["Periodic Slow [DNT]"] = {
1243476,
},
["Slow Trigger [DNT]"] = {
1243477,
},
["Cancel Vehicle and Clientscene Auras [DNT]"] = {
1243481,
},
["Traque des faibles"] = {
1243482,
1243483,
1249998,
1249999,
},
["Technique de Khadgar"] = {
1243492,
},
["Mains fermes"] = {
1243494,
1249432,
},
["LSH Test Heal Absorb"] = {
1243499,
},
["Presse-purée"] = {
1243501,
1243521,
},
["Technique d’Aegwynn"] = {
1243507,
},
["Charge fatale"] = {
1243536,
1243541,
1243546,
1243614,
},
["Perspicacité inépuisable"] = {
1243542,
},
["Le traité de Solargent – Nettoyage"] = {
1243543,
},
["[DNT] Jump Charge Into Arena - Knockback"] = {
1243555,
1243558,
},
["Montagne incandescente"] = {
1243556,
1243566,
1243567,
},
["Offensive accablante"] = {
1243569,
1243585,
1243590,
1243607,
1243608,
1266160,
1285586,
1285588,
1297792,
1297793,
1297794,
1297795,
1298551,
},
["Gravité inversée"] = {
1243571,
1243577,
1243580,
1243581,
},
["Chagrynx du crépuscule"] = {
1243582,
},
["Surveillant forgé par le Vide"] = {
1243589,
},
["Chagrynx féroce"] = {
1243593,
},
["Chagrynx traqueracine"] = {
1243597,
},
["Chagrynx ivoire"] = {
1243598,
},
["En l’air"] = {
1243609,
1243617,
1243621,
1243662,
1243665,
1243666,
1243670,
},
["Widget Test"] = {
1243626,
},
["Barrage psychoclastique"] = {
1243639,
1243642,
},
["Récupérer un couchage de grumelot"] = {
1243650,
},
["Récupérer une haute chaise robuste en bois"] = {
1243651,
},
["(DNT) NPC Ride Vehicle"] = {
1243652,
},
["Voix résonnante"] = {
1243660,
},
["Trigger Visual [DNT]"] = {
1243661,
},
["Echo Charging FX [DNT]"] = {
1243664,
},
["Malédiction persistante"] = {
1243673,
1243674,
},
["Prime : les chasseurs d’âmes"] = {
1243675,
},
["Prime : roi-nexus Salhadaar"] = {
1243676,
},
["Prime : tisseforge Araz"] = {
1243677,
},
["Prime : horreurs de la forge"] = {
1243678,
},
["Prime : Dimensius l’Omni-dévoreur"] = {
1243679,
},
["Sacoche triomphale d’écus de l’aube de champion"] = {
1243680,
},
["Paquet festif d’écus de l’aube héroïques"] = {
1243682,
},
["Glorieux amas d’écus de l’aube mythiques"] = {
1243683,
},
["Prime : Rou’ethar"] = {
1243684,
},
["Bourse d’écus de l’aube de vétéran"] = {
1243685,
1272085,
},
["Sacoche d’écus de l’aube de champion"] = {
1243686,
},
["Paquet d’écus de l’aube héroïques"] = {
1243687,
},
["Espace brisé"] = {
1243689,
1243690,
1243692,
1243693,
1243694,
},
["Fragment spatial"] = {
1243695,
1243696,
1243697,
1243698,
1243699,
},
["Antimatière"] = {
1243700,
1243701,
1243702,
1243703,
1243704,
1250051,
},
["Bris d’égide"] = {
1243707,
},
["[DNT] Jump Charge - Kicked"] = {
1243708,
1248024,
},
["Potion d’arcaniste"] = {
1243710,
1266554,
1326902,
1326922,
1329662,
},
["<DNT> Despawn Target"] = {
1243716,
},
["Spores instables"] = {
1243725,
1243727,
1244177,
1245336,
1245337,
1245383,
},
["Spore-nade"] = {
1243728,
1243737,
},
["Fléchette de Lumière"] = {
1243733,
},
["Titre : ne fait pas du tout partie d’une secte"] = {
1243738,
},
["Secousse d’interruption"] = {
1243743,
},
["Feindre la mort permanent (Désaturer, Dissolution du Vide)"] = {
1243745,
},
["Abîme vorace"] = {
1243753,
1243766,
1243795,
1243825,
},
["[DNT] [AUTOGEN] Collect 12BE_BloodElf_Lighting_LanternHanging01_Off_blue.m2 - DO NOT USE - no off li"] = {
1243756,
},
["[DNT] [AUTOGEN] Collect 12BE_BloodElf_Lighting_LanternHanging02_Off_blue.m2 - DO NOT USE - no off li"] = {
1243757,
},
["[DNT] [AUTOGEN] Collect 12BE_BloodElf_Lighting_LanternHanging03_Off_blue.m2 - DO NOT USE - no off li"] = {
1243758,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging03_blue.m2"] = {
1243759,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging02_blue.m2"] = {
1243760,
},
["Récupérer un brasero de mana suspendu"] = {
1243761,
},
["Vue d’Halazzi"] = {
1243762,
1243764,
},
["Traque-spores"] = {
1243763,
},
["[DNT] Argus Campaign Skip"] = {
1243767,
},
["Small Test Memento"] = {
1243778,
},
["Clôture gnome"] = {
1243780,
},
["Piquet gnome"] = {
1243783,
},
["12.0 Delves - DevouringHost01 - V01 - On Scenario Step 5 (Hufton)"] = {
1243785,
},
["[DNT] Animkit Safety (moving cancels)"] = {
1243786,
},
["Réverbère gnome mécanique"] = {
1243788,
},
["Caisse à mouvement perpétuel"] = {
1243793,
},
["Râtelier d’armurerie de Mécagone"] = {
1243801,
},
["Distributeur de nourriture de Mécagnome"] = {
1243803,
},
["Pollen de revigoration"] = {
1243806,
},
["Baignade dans les eaux d’Har’kuaï"] = {
1243809,
},
["Hurlements d’angoisse"] = {
1243811,
1243813,
1243819,
1255898,
},
["Quitter l’exossature"] = {
1243816,
},
["Parapodes azhiccariens"] = {
1243818,
},
["Parler à Halazzi"] = {
1243826,
1243827,
},
["Mite azhiccarienne"] = {
1243828,
1243839,
1243849,
},
["(DNT) Kill Credit: Boat Destroyed (MA)"] = {
1243834,
},
["Festin faramiteux"] = {
1243843,
},
["Étude"] = {
1243844,
},
["Préparation du bûcher"] = {
1243855,
},
["Aggro Boss [DNT]"] = {
1243858,
},
["Immune to Daze [DNT]"] = {
1243865,
},
["Rupture de Lumière du Vide"] = {
1243866,
},
["Moisson du Vide"] = {
1243873,
1243874,
1243887,
1243901,
1243904,
1243910,
1243911,
1243912,
1243915,
1245002,
},
["Appel du général des forestiers"] = {
1243876,
1258545,
},
["[DNT] TEMP!!! visuals"] = {
1243877,
},
["[DNT] AICast - Phase-Port"] = {
1243878,
1243884,
1243886,
1243888,
1243889,
1243891,
1243895,
1243896,
},
["Suppression d’orbe d’énergie"] = {
1243882,
},
["Trame-sort nécrotique"] = {
1243883,
},
["[DNT] H loop 1 pre"] = {
1243885,
},
["[DNT] H loop 2 pre"] = {
1243890,
},
["[DNT] H loop 3 pre"] = {
1243893,
},
["[DNT] H loop 4 pre"] = {
1243894,
},
["Tempête de plumes fétides"] = {
1243900,
1249474,
1249475,
1256157,
1256247,
},
["Puissance d’Azeroth"] = {
1243903,
1246714,
1246739,
},
["Large Test Memento"] = {
1243906,
},
["Cible de Frénésie fracassante"] = {
1243914,
1243918,
1243921,
1281856,
1281857,
1295278,
},
["Temps d’invasion du Vide"] = {
1243923,
},
["Philtre de puissance"] = {
1243926,
},
["Récupérer un carré de fongizangar"] = {
1243930,
},
["Récupérer un banc arqué en bois"] = {
1243932,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Decor_Spool01.m2"] = {
1243934,
},
["Appesantissement"] = {
1243947,
},
["[DNT] Rowdy Crowd - Periodic"] = {
1243950,
},
["[DNT] Rowdy Crowd - Missile"] = {
1243951,
},
["[DNT] Intro Conversation"] = {
1243952,
1243953,
},
["[DNT] Conversation Blocker"] = {
1243955,
},
["Stipe-putride"] = {
1243961,
},
["Bris radieux"] = {
1243963,
1243967,
},
["Tremper la plume"] = {
1243971,
},
["Application de renfort d’armure de chasse en forêt"] = {
1243975,
1243976,
},
["Application de renfort d’armure de reconnaissance thalassienne"] = {
1243977,
1243978,
},
["Application de renfort d’armure de chevalier de sang"] = {
1243979,
1243980,
},
["Fissure radieuse"] = {
1243987,
},
["Fissure aveuglante"] = {
1243988,
},
["Image miroir de Clone vacillant"] = {
1243990,
},
["Plume de calligraphie inspirée"] = {
1243994,
},
["Singularité arcanique"] = {
1244001,
},
["Matériaux de l’Allée du meurtre"] = {
1244005,
1259297,
},
["Moissonneur corrompu de l’Ombre-Garde"] = {
1244007,
1246543,
1246544,
1246545,
1246868,
},
["Portail du Néant chaotique"] = {
1244008,
1246637,
1246649,
1246837,
1246851,
},
["Temps de rechargement"] = {
1244009,
},
["Completion [DNT]"] = {
1244010,
},
["Target Accept Shared [DNT]"] = {
1244011,
},
["Caisse de fournitures k’areshi"] = {
1244013,
},
["Tazavesh, le marché dissimulé (mode difficile)"] = {
1244018,
},
["Braises perpétuelles"] = {
1244019,
},
["[DNT] Raid Warning - It Could Be Anything"] = {
1244020,
},
["Tenue de parade de garde-racines"] = {
1244021,
},
["Braises sempiternelles"] = {
1244022,
1272405,
},
["Conjuration améliorée"] = {
1244025,
},
["Destin tissé"] = {
1244029,
1244057,
},
["Manipulation spatiale"] = {
1244031,
},
["Port de caisses"] = {
1244032,
1244040,
},
["12.0 Delves - DevouringHost01 - V02 - Intro NPC: Spawn Spell (Hufton)"] = {
1244035,
},
["Pas d’échappatoire"] = {
1244037,
1330559,
},
["Clone vacillant"] = {
1244038,
1244046,
1244050,
},
["Caisse de fournitures des négociants"] = {
1244065,
},
["Plateau d’échantillons d’élixirs"] = {
1244067,
},
["Manifeste du chef des docks"] = {
1244068,
},
["Barrière de glace améliorée"] = {
1244069,
},
["Soleil incendiaire"] = {
1244070,
},
["Lampe personnalisée tazaveshi"] = {
1244071,
},
["Marchandises de contrebande"] = {
1244073,
},
["Quandrix du cartel Xy"] = {
1244074,
},
["Console locale"] = {
1244076,
},
["Onde de choc roulante"] = {
1244077,
},
["Modèle d’écodôme"] = {
1244081,
},
["Cage énergétique portative"] = {
1244082,
},
["Vase énergétique K’areshi"] = {
1244083,
},
["Missive runique k’areshi"] = {
1244084,
},
["Étal éthérien"] = {
1244085,
1248030,
},
["Promenade temporelle"] = {
1244087,
},
["Interposition"] = {
1244088,
1244091,
},
["[DNT] Ethereal Beam Crawler"] = {
1244089,
},
["Réalignement temporel"] = {
1244090,
1244092,
1244093,
},
["Lunettes k’areshi suroptimisées"] = {
1244099,
},
["De l’encre ?"] = {
1244103,
},
["Récupérer une kafatière"] = {
1244104,
},
["Charme d’Aegwynn"] = {
1244105,
},
["Tissage de soie de mana"] = {
1244106,
},
["Charisme de Medivh"] = {
1244107,
},
["Rempart glacial"] = {
1244110,
},
["[DNT] Magic Paintbrush 1"] = {
1244111,
},
["Sentier invisible du traqueur phasique"] = {
1244113,
},
["Récupérer un tome de ruse ombreforge"] = {
1244117,
},
["Récupérer un tome de sagesse pandarène"] = {
1244118,
},
["Récupérer un tome de foi draeneï"] = {
1244119,
},
["Récupérer des notes de travail de calligraphe"] = {
1244120,
},
["Récupérer le tableau « Garde-manger alléchant »"] = {
1244121,
},
["Récupérer le tableau « Fruit de l’arcan’dor »"] = {
1244122,
},
["Récupérer le tableau « Levez les yeux »"] = {
1244123,
},
["Récupérer le tableau « Conjuration saine »"] = {
1244124,
},
["Récupérer le tableau « Les nénuphars »"] = {
1244125,
},
["Récupérer le tableau « Steppes brisées »"] = {
1244126,
},
["Récupérer le tableau « À travers le portail »"] = {
1244127,
},
["Récupérer le tableau « Soleils souriants »"] = {
1244128,
},
["Récupérer le tableau « Perspective de Shu’halo »"] = {
1244129,
},
["Récupérer le tableau « Présage des eaugures »"] = {
1244130,
},
["Récupérer le tableau « Le destin de toute vie »"] = {
1244131,
},
["Récupérer un tome de résilience réprouvée"] = {
1244132,
},
["Récupérer le tableau « Thé et péché »"] = {
1244133,
},
["Récupérer le tableau « Vengeance de la Lumière »"] = {
1244134,
},
["Récupérer un tome ouvert de dévouement draconique"] = {
1244135,
},
["Récupérer un tome du dragon perdu"] = {
1244136,
},
["Récupérer un tome de vision du Reliquaire"] = {
1244137,
},
["Récupérer des archives de scribe kaheti"] = {
1244138,
},
["Récupérer un tome de directives terrestres"] = {
1244139,
},
["Récupérer un large banc couvert de peaux"] = {
1244140,
},
["Récupérer un miroir mural de Tranchevent"] = {
1244141,
},
["Récupérer un abreuvoir de ferme"] = {
1244142,
},
["Récupérer une auge robuste remplie de foin"] = {
1244143,
},
["Récupérer un banc sculpté en pierre"] = {
1244144,
},
["[DNT] [AUTOGEN] Collect Plush Cushioned Chair - DO NOT USE - new asset coming"] = {
1244145,
},
["Récupérer un lampadaire du cap Fondateur"] = {
1244147,
},
["Récupérer un réverbère du cap Fondateur"] = {
1244148,
},
["Récupérer une auge robuste"] = {
1244149,
},
["Collect [DNT] Unlit Tusked Sconce - DO NOT USE"] = {
1244150,
},
["Récupérer un bougeoir suspendu à défenses"] = {
1244151,
},
["Récupérer un tonneau ficelé à cornes"] = {
1244152,
},
["Récupérer un tonneau ouvert ficelé à cornes"] = {
1244153,
},
["Récupérer un banc d’Orgrimmar long"] = {
1244154,
},
["Récupérer une caisse ficelée grossière"] = {
1244155,
},
["Récupérer une caisse ficelée grossière ouverte"] = {
1244156,
},
["Play Movie (DNT)"] = {
1244159,
},
["Œil géant"] = {
1244164,
1310469,
},
["Éruption du nexus"] = {
1244165,
1244170,
},
["Soulèvement entropique"] = {
1244171,
},
["Synchronisation du pouvoir infini"] = {
1244172,
},
["[DNT] Quest Completed"] = {
1244173,
},
["Promotion de recherche"] = {
1244174,
1248762,
1248763,
1248764,
},
["Tenue de plongée phasique"] = {
1244178,
},
["[DNT] Orange on Head"] = {
1244180,
},
["Kristy Test"] = {
1244185,
},
["Mercenaire ombréchange"] = {
1244194,
1244195,
1244199,
1252800,
1252801,
1272902,
},
["Ensemble : tenue de bain liante du Vide"] = {
1244197,
},
["Dimensius l’Omni-dévoreur – mode histoire"] = {
1244202,
},
["[DNT] Invisible model"] = {
1244206,
},
["Siège éthérien"] = {
1244208,
1247731,
},
["Étincelle fracturée de lumière stellaire"] = {
1244210,
},
["Enfile un déguisement"] = {
1244216,
1244219,
},
["Épuration du Vide"] = {
1244220,
},
["Souffle d’effroi"] = {
1244221,
1244225,
1255595,
1255612,
1255979,
1257842,
1280242,
},
["Lame de dévoration"] = {
1244222,
},
["Trait de poison"] = {
1244226,
},
["Coup de chaise"] = {
1244227,
},
["Sombre ultimatum"] = {
1244229,
},
["Tourment continu"] = {
1244235,
1244237,
1277769,
},
["[DNT] Magic Paint"] = {
1244242,
},
["Elekk ourlé d’éclairs"] = {
1244247,
},
["Charge transperçante"] = {
1244249,
1244252,
1244265,
1244964,
},
["Déflagration de siège arcanique"] = {
1244251,
1244255,
},
["Confinement par congélation"] = {
1244257,
1244294,
},
["Elekk carbonisé"] = {
1244259,
},
["Elekk saccagé par le Vide"] = {
1244260,
},
["Elekk forgé par la Légion"] = {
1244261,
},
["Fosse de la voracité"] = {
1244262,
1244263,
},
["Recherches xorothiennes"] = {
1244266,
},
["Morsure urticante"] = {
1244267,
},
["Invocation de monument de jade"] = {
1244268,
},
["[DNT]Sigar Respawn"] = {
1244270,
},
["[DNT] Sync"] = {
1244273,
},
["Provocation des foules"] = {
1244274,
},
["[DNT] In Ethereal Challenge Room"] = {
1244279,
},
["Arsenal : armes éthériennes"] = {
1244280,
},
["Chaos appliqué"] = {
1244284,
},
["Contrôleur de Mâchouille"] = {
1244292,
},
["Douce souffrance"] = {
1244295,
},
["Monter dans l’esquif"] = {
1244304,
},
["Conduit de phase"] = {
1244306,
1250111,
},
["Énergie torrentielle"] = {
1244308,
1244309,
1244311,
1244313,
1290703,
1290704,
},
["Butler [DNT]"] = {
1244322,
},
["Projectiles surpuissants"] = {
1244329,
1277009,
},
["Courant solaire"] = {
1244333,
1260788,
},
["Kill Credit and Ping invis bunny wearing VFX aura [DNT]"] = {
1244342,
},
["Brûlures éternelles"] = {
1244344,
},
["Brûlure lumineuse"] = {
1244345,
1244348,
},
["Lancer colossal"] = {
1244346,
1244366,
1252119,
1257835,
1259292,
1260733,
1261304,
},
["Portes maudites"] = {
1244353,
1244501,
1244541,
},
["Rafale d’ombremaudite"] = {
1244356,
1244357,
1244359,
},
["[DNT] Test Sound Water Nova Large"] = {
1244361,
},
["Forme des arcanes"] = {
1244364,
},
["Récupérer une petite table couverte en bois"] = {
1244372,
},
["Récupérer une petite table robuste en bois"] = {
1244373,
},
["Pipe Test Repro"] = {
1244375,
},
["Bulle de néant"] = {
1244380,
1244390,
1244672,
},
["[DNT] Taunt Crowd - Ping"] = {
1244381,
},
["[DNT] Taunt Crowd - Override"] = {
1244382,
},
["[DNT] Taunt Crowd Circle"] = {
1244383,
},
["[DNT] Taunt Crowd - Aura Stack Credit"] = {
1244384,
},
["[DNT] Taunt Crowd - Aura Stack"] = {
1244385,
},
["[DNT] Taunt Crowd - Credit Event"] = {
1244386,
},
["Souvenir d’époque résonnant"] = {
1244387,
},
["Souvenir d’époque perfectionné"] = {
1244388,
},
["[DNT] Digging - Enemy Spawn Warning"] = {
1244391,
},
["[DNT] Dig Bunny Aura"] = {
1244392,
},
["Activateur de mâchouille"] = {
1244393,
},
["Désactivateur de mâchouille"] = {
1244394,
},
["Menace ciblée"] = {
1244395,
},
["[DNT] Arcane Right Hand"] = {
1244399,
},
["Carreau de baliste"] = {
1244400,
1244616,
1254318,
1254320,
1254322,
},
["Impact de baliste"] = {
1244401,
},
["Lunettes de chasse-essence"] = {
1244402,
},
["Cellule éthérique de la manaforge"] = {
1244405,
1245397,
},
["Gazéther symbiotique"] = {
1244406,
1245429,
1245431,
},
["Goinfre-essence incorporel"] = {
1244410,
1247205,
1247207,
},
["Complainte de la Mort"] = {
1244412,
1249615,
1249618,
1249620,
1249663,
},
["Claquage de néant"] = {
1244413,
},
["Fée de mana corrompue"] = {
1244417,
1247081,
1247297,
1247500,
1247511,
},
["Impulsion accablante"] = {
1244419,
},
["Sort d’apparition d’élève"] = {
1244420,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Crafting_Tool01.m2"] = {
1244422,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Decor_Spoon01.m2"] = {
1244423,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Defense_Barricade01.m2"] = {
1244424,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Defense_Barricade01_Destroyed.m2"] = {
1244425,
},
["Récupérer une jardinière fongique artisanale"] = {
1244426,
},
["Récupérer un bocal fongique scellé"] = {
1244427,
},
["Collecter un bocal fongique ouvert"] = {
1244428,
},
["Récupérer une assise élégante"] = {
1244429,
},
["[DNT] Temp Lower Aggro Radius"] = {
1244430,
},
["Ensemble : tenue azur de cavalier gangrené"] = {
1244438,
},
["Ensemble : mode de gangrecycliste fanatique"] = {
1244440,
},
["Ensemble : tenue des Flammes infernales de saccageur gangrené"] = {
1244442,
},
["Ensemble : tenue arcanique de saccageur gangrené"] = {
1244445,
},
["Ombre-Garde, avec moi !"] = {
1244448,
},
["Éjection (Hufton)"] = {
1244450,
},
["Indicateur social"] = {
1244454,
},
["Social Meter Drain [DNT]"] = {
1244457,
},
["Socialement exsangue"] = {
1244458,
},
["Tumulte amélioré"] = {
1244460,
},
["Invoquer les ombres"] = {
1244461,
1244462,
1244464,
1244465,
},
["Prélèvement terminé"] = {
1244463,
},
["12.0 Delves - DevouringHost01 - V02 - Pickup and Carry: Summon (Hufton)"] = {
1244466,
},
["Noyau de Fulgarion"] = {
1244467,
},
["Les ombres"] = {
1244472,
1250052,
1250943,
},
["Entrée dans les ombres"] = {
1244473,
1244477,
1244859,
},
["Ruse de panthère"] = {
1244475,
1280316,
1280352,
},
["Bave nocive"] = {
1244478,
1301104,
},
["Écodôme Al’dani"] = {
1244479,
},
["Mains de lézard"] = {
1244480,
},
["A Dog-eared Book"] = {
1244481,
},
["Érudition man’ari"] = {
1244490,
},
["Écho forgé"] = {
1244502,
},
["Ombres mouvantes"] = {
1244505,
1244509,
1244525,
1245003,
1247756,
},
["Mysterious Notebook"] = {
1244506,
},
["Multiversal Energy Dynamics and the Murmuration Paradox"] = {
1244512,
},
["Ba'key's Aromatic Broker Cookies Recipes"] = {
1244515,
},
["From Vengeance to Void"] = {
1244517,
},
["The Facets of K'aresh"] = {
1244518,
},
["Coins: An Oath We Exchange"] = {
1244520,
},
["I Have Become Void!"] = {
1244521,
},
["<DNT> Spawn"] = {
1244526,
},
["Croc de ronces"] = {
1244538,
},
["[DNT] Test Sound Water Bubbling Channel Beam"] = {
1244539,
},
["[DNT] Market Adds Ping"] = {
1244540,
1244542,
},
["Appétit guerrier"] = {
1244547,
1244550,
1244553,
},
["Offrande d’éclats célestes"] = {
1244548,
1244549,
1269912,
},
["Crachat du Vide"] = {
1244556,
1270314,
},
["[DNT] Test Sound Water Channel Omni"] = {
1244558,
},
["[DNT] Become  Hostile"] = {
1244559,
},
["Inoculation du Vide"] = {
1244564,
},
["[DNT] Test Sound Water Channel Beam"] = {
1244568,
},
["Récupérer une pile de raviolis de mushan"] = {
1244573,
},
["Récupérer une petite chaise d’Orgrimmar"] = {
1244574,
},
["Récupérer un plat de brochettes de drake"] = {
1244575,
},
["Récupérer un rôti de potamodonte"] = {
1244576,
},
["Récupérer un plat de fruits de fleurs de Valdrakken"] = {
1244577,
},
["Récupérer des côtes de bruffalon"] = {
1244579,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Crafting_Tool02.m2"] = {
1244580,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Decor_KnickKnacks01.m2"] = {
1244581,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Decor_KnickKnacks02.m2"] = {
1244582,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Decor_Bowl01.m2"] = {
1244583,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Decor_Bowl02.m2"] = {
1244584,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Defense_Spear01.m2"] = {
1244585,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Defense_Shield01.m2"] = {
1244586,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Defense_BlowGun01.m2"] = {
1244587,
},
["Récupérer un pot d’Harandar rustique"] = {
1244588,
},
["Collecte de pourrignon lumineux"] = {
1244589,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_Brazier01_Unlit.m2"] = {
1244590,
},
["[DNT] Test Sound Water Bubbling Bolt Medium"] = {
1244593,
},
["Note stridente"] = {
1244596,
},
["Spores prometteuses"] = {
1244614,
},
["Verre du Vide"] = {
1244617,
},
["Décimation !"] = {
1244620,
},
["Fracture runique"] = {
1244623,
},
["Récolte soigneuse"] = {
1244624,
},
["Lumière de floraison"] = {
1244628,
},
["[DNT] Test Sound Water Boiling State Medium"] = {
1244635,
},
["Fureteuses radieuses"] = {
1244660,
},
["[DNT] Test Sound Water Bubbling State Medium"] = {
1244669,
},
["Cosmetic - Petalwing Kidnap Child"] = {
1244670,
},
["Fournaise chaotique"] = {
1244788,
1244860,
},
["Chevaucher le faucon-pérégrin sellé"] = {
1244807,
},
["Tour d’honneur"] = {
1244862,
},
["Stabilisateur de Vide"] = {
1244869,
},
["Mucus du Vide"] = {
1244870,
1244888,
},
["Lac embrasé"] = {
1244877,
1244885,
1244890,
1244918,
},
["Fanal de sauvetage"] = {
1244878,
1244893,
1245367,
1245368,
1245369,
1270083,
1270102,
1280173,
},
["Pince de sculptegreffe"] = {
1244880,
1277820,
},
["Marteau de sculptegreffe"] = {
1244881,
1277821,
},
["Burin de sculptegreffe"] = {
1244884,
1277822,
},
["Lauriers éthériens"] = {
1244887,
},
["Appel de traqueur dimensionnel"] = {
1244892,
},
["Early Death Transition [DNT]"] = {
1244894,
1244898,
},
["Particule de Vide pur"] = {
1244895,
},
["<DNT> Scale Aura"] = {
1244899,
},
["Choc violent !"] = {
1244901,
1277825,
},
["<DNT> Missile to Trigger scale"] = {
1244903,
},
["VO Testing"] = {
1244904,
},
["Blessure runique"] = {
1244906,
1244910,
},
["Glaive runique"] = {
1244907,
1270858,
},
["Burin d’empalement"] = {
1244914,
1277824,
},
["Déchirure de sculptegreffe"] = {
1244919,
1277823,
},
["Rapidité destructrice"] = {
1244928,
},
["Journal de campagne de géologue"] = {
1244930,
},
["Liste des plaisirs mineurs"] = {
1244932,
},
["Peur d’élève"] = {
1244935,
},
["Reevaluate Quest [DNT]"] = {
1244937,
1244957,
1316611,
},
["Particule d’énergie primordiale"] = {
1244939,
},
["Particule de Lumière"] = {
1244940,
},
["Courroux d’Alythess"] = {
1244941,
1244947,
},
["Invocation de Shadra"] = {
1244946,
1244949,
1282655,
},
["Quiet Suicide [DNT]"] = {
1244950,
1244975,
},
["Récupérer une porte sculptée élégante"] = {
1244954,
},
["Récupérer une treille de vrillebois elfe"] = {
1244955,
},
["Shadra [DNT]"] = {
1244961,
},
["[DNT] Luke Test AT Create"] = {
1244968,
},
["Collecteur d’anomalies"] = {
1244969,
1244971,
1244973,
},
["Heurt du Noir bourbier"] = {
1244974,
},
["Marque de Ruvaraad"] = {
1244977,
1244983,
1244990,
},
["Projectile anormal"] = {
1244984,
1244995,
1245014,
},
["Dummy - Can Siphon [DNT]"] = {
1244987,
},
["Appel d’un marteau-tempête"] = {
1244991,
1263276,
},
["Récupérer un brasero de signal pandaren"] = {
1245016,
},
["Récupérer un lutrin d’érudition pandaren"] = {
1245017,
},
["Récupérer une bibliothèque d’érudition pandarène"] = {
1245019,
},
["Récupérer un brûle-encens du temple de Jade"] = {
1245020,
},
["Récupérer la porte des Apogides"] = {
1245021,
},
["Récupérer un piédestal de Dalaran"] = {
1245023,
},
["Récupérer un brasero titanesque de D.A.M.E."] = {
1245024,
},
["Ruse de pérégrin"] = {
1245025,
},
["Récupérer un œil capturé de N’Zoth"] = {
1245026,
},
["Récupérer une bibliothèque de chroniqueur"] = {
1245027,
},
["Récupérer un garde-manger pandaren"] = {
1245028,
},
["Tentacules malades"] = {
1245044,
},
["[DNT] Despawn Sporbits"] = {
1245060,
},
["[DNT] Boss Whirlwind Cosmetic"] = {
1245061,
},
["Relic 04 - Area Trigger - Manifestation Discordance - 5 yards [DNT]"] = {
1245065,
1285014,
},
["Relic 04 - Area Trigger - Manifestation Discordance - 2.5 yards [DNT]"] = {
1245066,
1285015,
},
["Discordance manifeste"] = {
1245071,
},
["[DNT] Underwater Walking"] = {
1245082,
},
["Gangrœil persistant"] = {
1245090,
1245094,
1245116,
1245122,
1245163,
1245166,
1246913,
1246915,
},
["Bassin de peinture"] = {
1245091,
},
["Boss éthérien"] = {
1245096,
1245097,
1245169,
},
["Cosmetic - Haranir Reading Scroll"] = {
1245098,
1277285,
},
["[DNT] Painter Green"] = {
1245099,
},
["[DNT] Painter Random Picker"] = {
1245100,
},
["[DNT] Painter Purple"] = {
1245101,
},
["[DNT] Painter Blue"] = {
1245105,
},
["Show Aura [DNT]"] = {
1245115,
},
["[DNT] Painter Yellow"] = {
1245121,
},
["[DNT] Painter Red"] = {
1245124,
},
["[DNT] Placement"] = {
1245125,
},
["[DNT] Painter Monotone"] = {
1245127,
},
["[DNT] Painter Orange"] = {
1245128,
},
["[DNT] Painter Black"] = {
1245129,
},
["[DNT] Ping Blooming Corpse"] = {
1245133,
},
["Dispositif arcanique improvisé"] = {
1245134,
1245136,
1245137,
1283876,
1283877,
1283899,
1284488,
},
["[DNT] Hey, Free Artifact Weapon!"] = {
1245139,
},
["[DNT] Entry Door - Spawn Visual"] = {
1245144,
},
["Aversion psychodestructrice"] = {
1245148,
1245637,
1246378,
},
["Long Damage Visual Area Trigger"] = {
1245152,
1245170,
1245176,
1245179,
1245195,
1245196,
},
["Ravage du Vide"] = {
1245153,
1245155,
},
["Grande entrée de Ky’veza"] = {
1245156,
},
["[DNT] Shell reward"] = {
1245159,
},
["Nature prédatrice"] = {
1245173,
1245174,
1245178,
1245180,
},
["Granule sombre"] = {
1245177,
1249847,
1249849,
1249850,
1250089,
1250102,
1250236,
1250246,
1250248,
1250755,
1250759,
1260614,
1260620,
1261052,
1261053,
1265760,
1266327,
},
["Pourriture encombrante"] = {
1245181,
1271960,
},
["[DNT] Combat Keeper"] = {
1245182,
},
["[DNT] Reinforced Barrier"] = {
1245184,
},
["Destrier glaçant du Cavalier sans tête"] = {
1245197,
},
["Destrier macabre du Cavalier sans tête"] = {
1245198,
},
["Destrier enflammé du Cavalier sans tête"] = {
1245202,
},
["Transporte des effigies maudites"] = {
1245204,
},
["Destrier sacré du Cavalier sans tête"] = {
1245205,
},
["[DNT] Bonus Collection - Player Choice"] = {
1245209,
},
["Récupérer une porte de fer gueule-de-dragon"] = {
1245211,
},
["Récupérer un poteau pandaren en pierre"] = {
1245212,
},
["Récupérer un réverbère pandaren en pierre"] = {
1245213,
},
["Récupérer un cerf-volant de la Grue rouge"] = {
1245214,
},
["Récupérer des lanternes en papier suspendues"] = {
1245215,
},
["Récupérer une lanterne suspendue porte-bonheur"] = {
1245216,
},
["Récupérer une marmite de Micolline"] = {
1245217,
},
["Récupérer un puits de Pao’don"] = {
1245218,
},
["Récupérer un banc de voyage porte-bonheur"] = {
1245220,
},
["Récupérer une fontaine draconique du temple de Jade"] = {
1245221,
},
["Récupérer un tonneau de bière Brune d’Orage"] = {
1245222,
},
["Récupérer un tapis de vagabondage pandaren"] = {
1245223,
},
["[DNT] [AUTOGEN] Collect Kun-Lai Lacquered Rickshaw - do not use - new asset"] = {
1245224,
},
["Récupérer un piédestal de Kotmogu"] = {
1245225,
},
["Récupérer un orbe de puissance de Kotmogu"] = {
1245226,
},
["Récupérer un chariot de raviolis du Temps figé"] = {
1245227,
},
["[DNT] [AUTOGEN] Collect Hanging Paper Lanterns - do not use - duplicate"] = {
1245228,
},
["Récupérer un drapeau de duel de l’Alliance"] = {
1245229,
},
["Récupérer un drapeau de duel de la Horde"] = {
1245230,
},
["Récupérer un drapeau des sentinelles d’Aile-argent"] = {
1245231,
},
["Récupérer un drapeau des voltigeurs Chanteguerre"] = {
1245232,
},
["[DNT] [AUTOGEN] Collect Kyrian Spirit Healer - DO NOT USE - NPC tech not ready yet"] = {
1245233,
},
["Récupérer un chariot de mine de Rampeterre"] = {
1245234,
},
["Récupérer un cristal d’Abondabîme"] = {
1245235,
},
["Récupérer un canon de distorsion k’areshi désactivé"] = {
1245236,
},
["Récupérer un foyer pandaren"] = {
1245237,
},
["Récupérer un drapeau de duel de concurrent"] = {
1245253,
},
["Récupérer une bannière de champ de bataille de l’Alliance"] = {
1245254,
},
["Récupérer une bannière renforcée de l’Alliance"] = {
1245255,
},
["Récupérer une bannière de champ de bataille de la Horde"] = {
1245256,
},
["Récupérer une bannière renforcée de la Horde"] = {
1245257,
},
["Récupérer une bannière de champ de bataille non contestée"] = {
1245258,
},
["Récupérer un drapeau de champ de bataille de Raz-de-Néant"] = {
1245259,
},
["Récupérer un renforcement de berserker"] = {
1245260,
},
["Récupérer un cristal violet énigmatique"] = {
1245261,
},
["Récupérer un renforcement de soigneur"] = {
1245262,
},
["Récupérer un renforcement de coureur"] = {
1245263,
},
["Récupérer un lit de sage pandaren"] = {
1245264,
},
["Récupérer un renforcement de gardien"] = {
1245265,
},
["Récupérer un renforcement chaotique"] = {
1245266,
},
["Récupérer un renforcement mystérieux"] = {
1245267,
},
["Récupérer un réverbère du marécage de Zangar"] = {
1245268,
},
["Récupérer un petit carré de fongizangar"] = {
1245269,
},
["Récupérer une zangarétagère solide"] = {
1245270,
},
["Récupérer un arbre orange du marécage de Zangar"] = {
1245272,
},
["Récupérer un bol de fongizangars luisants"] = {
1245273,
},
["Récupérer une coupe en fongizangar luisant"] = {
1245274,
},
["Récupérer un arbre bleu du marécage de Zangar"] = {
1245275,
},
["Récupérer un arbre vert du marécage de Zangar"] = {
1245276,
},
["Récupérer un arbre violet du marécage de Zangar"] = {
1245277,
},
["Récupérer un arbre flétri du marécage de Zangar"] = {
1245278,
},
["Récupérer un arbre flétri luisant du marécage de Zangar"] = {
1245279,
},
["Récupérer un fongizangar palpitant"] = {
1245281,
},
["[DNT] [AUTOGEN] Collect Orange Spore Light - endeavor canceled (inside only)"] = {
1245282,
},
["[DNT] [AUTOGEN] Collect Spore Light - endeavor canceled (inside only)"] = {
1245283,
},
["Récupérer une bannière galactique marquée par le Vide"] = {
1245285,
},
["Venin visqueux"] = {
1245286,
},
["[DNT] Spawn LFR/N loop 1"] = {
1245293,
},
["[DNT] Spawn LFR/N loop 2"] = {
1245294,
},
["[DNT] Spawn LFR/N loop 3"] = {
1245295,
},
["[DNT] Spawn LFR/N loop 4"] = {
1245296,
},
["[DNT] LFR/N loop 1 pre"] = {
1245297,
},
["[DNT] LFR/N loop 2 pre"] = {
1245298,
},
["[DNT] LFR/N loop 3 pre"] = {
1245299,
},
["[DNT] LFR/N loop 4 pre"] = {
1245300,
},
["Actualiser la phase et l’aura de zone"] = {
1245303,
1245706,
},
["Annihilation accablante"] = {
1245305,
1275058,
1275625,
},
["Long Damage Visual Area Trigger Mythic"] = {
1245307,
1245316,
1245317,
1245319,
},
["Rayon focalisé"] = {
1245308,
1245309,
1245310,
1245311,
1245312,
1245313,
1245314,
1245428,
1245434,
},
["Eaux agitées"] = {
1245323,
1245328,
},
["Track Pets"] = {
1245325,
1245326,
},
["Activateur de bidule"] = {
1245329,
1245331,
1245334,
1245335,
},
["Justification glorieuse"] = {
1245332,
1245339,
1245353,
},
["[DNT]Relocator Visual - Circle"] = {
1245349,
},
["[DNT]Relocator Visual - Square"] = {
1245350,
1245352,
},
["[DNT]Relocator Visual - Triangle"] = {
1245351,
},
["Vision sanctifiée"] = {
1245354,
},
["Griffon aux parures de Norderon"] = {
1245357,
},
["Griffon de Nid-de-l’Aigle du grand chaman"] = {
1245358,
},
["Griffon des hautes-terres au plumage de braise"] = {
1245359,
},
["Guide céleste braisaile"] = {
1245361,
},
["Perforation primordiale"] = {
1245362,
},
["Provocation en « duel »"] = {
1245366,
},
["Trotte-brise hargneux"] = {
1245370,
},
["[DNT] Override Spells"] = {
1245373,
},
["Chasse-arcane"] = {
1245376,
},
["[DNT]Portal Teleport"] = {
1245379,
},
["[DNT]DespawnRelocators"] = {
1245380,
},
["Piège luméclat"] = {
1245387,
},
["Entaille infernale"] = {
1245388,
1245389,
},
["[DNT] Summon Petalwing"] = {
1245390,
},
["<DNT> Totem"] = {
1245399,
},
["Pipe Test Repro Copy 1"] = {
1245401,
},
["Pipe Test Repro Copy 2"] = {
1245403,
},
["Grow +30% [DNT]"] = {
1245407,
},
["Grow +60% [DNT]"] = {
1245408,
},
["Grow +90% [DNT]"] = {
1245409,
},
["Annulation de l’incantation du siège 1 (ID de la cible d’enlèvement)"] = {
1245415,
},
["[DNT] Roamer Noise"] = {
1245419,
},
["Champ d’obscurité"] = {
1245420,
1245421,
},
["12.0 Delves - DevouringHost01 - V03 - Bomb: Summon (Hufton)"] = {
1245426,
1284476,
},
["[NYI] New Talent Pending"] = {
1245427,
},
["Spawn in VFX"] = {
1245432,
},
["[DNT] K'aresh Fox Noise"] = {
1245435,
},
["Intrusion effectuée"] = {
1245436,
},
["Pierre du Vide k’areshi"] = {
1245440,
},
["[DNT] Flying Timer"] = {
1245441,
},
["[DNT] Perma Portal Visual"] = {
1245442,
},
["Ping du dériveur céleste"] = {
1245444,
1245445,
},
["Dévastation corrompue"] = {
1245446,
1245452,
1245462,
1245486,
1245541,
1272607,
1282856,
},
["<DNT> Summon Skeleton"] = {
1245448,
},
["(DNT) Knockback Self - Forward + Kill"] = {
1245449,
},
["Abattage sélectif"] = {
1245453,
1245455,
},
["[PH] Shieldbloom"] = {
1245454,
},
["Jaillissement de chancrespore"] = {
1245456,
},
["[DNT] Holy Missile to Boss"] = {
1245457,
1245459,
},
["Move Cover Spell (DNT)"] = {
1245461,
},
["Move Forward 02 (DNT)"] = {
1245463,
},
["Move Forward03  (DNT)"] = {
1245464,
},
["Move Forward 04 (DNT)"] = {
1245465,
},
["Spore détonante"] = {
1245466,
1245468,
1245665,
1248033,
1248057,
1248067,
1248068,
},
["Glas de la Faucheuse"] = {
1245470,
1245523,
},
["[DNT] Boss Jump Charge"] = {
1245471,
},
["Sous l’emprise d’un maléfice !"] = {
1245472,
},
["<DNT> Summon Totem"] = {
1245473,
1245475,
},
["Agression d’Erus"] = {
1245477,
1245561,
},
["Boue répugnante"] = {
1245482,
},
["12.0 Delves - DevouringHost01 - V03 - Delayed Cancel Aura P2 (Hufton)"] = {
1245487,
},
["Lentille de concentration"] = {
1245490,
},
["Rugissement farouche"] = {
1245492,
1245505,
},
["Flot du Néant"] = {
1245498,
},
["Cosmetic - Alpha State 0% - W/Sound"] = {
1245501,
},
["Contrôle du Coup de pied du soleil levant"] = {
1245502,
},
["Contrôle du Coup tournoyant de la grue"] = {
1245503,
},
["Contrôle de la Frappe du voile noir"] = {
1245504,
},
["Contrôle de la Paume du tigre"] = {
1245506,
},
["Potion de Hâte de Wenalo"] = {
1245507,
},
["Amélioration de Maîtrise"] = {
1245513,
},
["Élixir de Finesse d’Ilomaï"] = {
1245515,
},
["Onguent critique de Nayeli"] = {
1245516,
},
["Voltigeur du Vide écarlate"] = {
1245517,
},
["Lower Move (DNT)"] = {
1245518,
},
["Upper Move (DNT)"] = {
1245519,
},
["[DNT] Haranir Children Buffs - Pick One"] = {
1245520,
},
["Dégâts subis réduits de 90 % [DNT]"] = {
1245524,
},
["Send Nayeli's Buff Event (DNT)"] = {
1245525,
},
["Send Shao'mal's Buff Event (DNT)"] = {
1245526,
},
["Send Ilomai's  Buff Event (DNT)"] = {
1245527,
},
["Send Wenalo's  Buff Event (DNT)"] = {
1245528,
},
["Periodic Tap List Ping (DNT)"] = {
1245532,
},
["[DNT] Décl convo Épur Malganis – Conversation"] = {
1245533,
},
["[DNT] Décl convo Épur Malganis"] = {
1245534,
},
["Dégénérescence mentale fongique"] = {
1245537,
},
["Move Right (DNT)"] = {
1245540,
},
["TIme to Move (DNT)"] = {
1245545,
},
["Réinitialisation d’énergie"] = {
1245546,
1292777,
},
["Move Aura (DNT)"] = {
1245547,
},
["Syndrome d’obscurité"] = {
1245554,
1283711,
1283712,
},
["[DNT] Boss Emerge"] = {
1245555,
},
["[DNT] Player Jump Charge"] = {
1245556,
1245557,
},
["[DNT] Pyrotechnic Bunny Aura"] = {
1245558,
},
["[DNT] Pyrotechnic Effect"] = {
1245560,
},
["Souvenir cristallisé"] = {
1245562,
1245566,
1245831,
1251835,
1251838,
1251839,
1251841,
1251842,
1251843,
1251844,
1251846,
1251848,
1251850,
},
["12.0 Delves - DevouringHost01 - V03 - Bomb: Spawn Spell (Hufton)"] = {
1245564,
},
["Serres déchirantes"] = {
1245565,
},
["[dnt] Meat to Cauldron"] = {
1245571,
},
["Annuler les armes"] = {
1245589,
},
["Extrait de torture"] = {
1245592,
1252451,
},
["[dnt] Signal Meat to Cauldron"] = {
1245600,
},
["Récupérer un étal de marchandises sacrenuit"] = {
1245601,
},
["Récupérer un lit de Suramar de luxe"] = {
1245603,
},
["Aurochs astral"] = {
1245604,
},
["Récupérer une bibliothèque de Suramar"] = {
1245605,
},
["Récupérer un banc sacrenuit"] = {
1245606,
},
["Récupérer un comptoir d’arquevin"] = {
1245607,
},
["Kill Credit to Demon Creator (DNT)"] = {
1245620,
},
["Pigments du vent"] = {
1245621,
},
["Pression de poudre"] = {
1245629,
},
["Bourrasque sanguironce"] = {
1245635,
},
["Bourrasque lys de mana"] = {
1245636,
},
["Pouvoir manifesté"] = {
1245640,
},
["Vents d’argent"] = {
1245642,
},
["Insanité arcanique"] = {
1245643,
},
["Rakcroc"] = {
1245645,
1245647,
1245652,
1264892,
1280355,
},
["[DNT] Fill Reliquary"] = {
1245648,
},
["Cancel Saddled Up [DNT]"] = {
1245650,
},
["Soumettre la monstruosité"] = {
1245651,
},
["Récupérer une caisse vernie pandarène"] = {
1245655,
},
["Récupérer une tente du pic de la Sérénité"] = {
1245656,
},
["Récupérer une cloche cérémonielle de Shaohao"] = {
1245657,
},
["Élan de la chasse"] = {
1245658,
},
["Hawkstrider Vehicle - Ping Self and Summons [DNT]"] = {
1245661,
},
["Spores détonantes"] = {
1245662,
},
["Reverse Cast Taplist (DNT)"] = {
1245663,
},
["Régurgitation de Kobold"] = {
1245667,
1245715,
},
["[Do not use]Soulweave Chrysalis"] = {
1245670,
},
["[Do not use][DNT]Machine go LT Mage"] = {
1245676,
},
["[DNT]time to spawn LT Mage"] = {
1245678,
},
["[DNT] Post-Wave Transition"] = {
1245679,
},
["Fractillus"] = {
1245688,
},
["Familier de chasse"] = {
1245689,
},
["[dnt] Mushrooms to Cauldron"] = {
1245691,
},
["Spores affamées"] = {
1245696,
1245700,
1245702,
},
["Acuité d’Aln"] = {
1245698,
1264920,
1266686,
},
["Visuel de pierre runique"] = {
1245699,
},
["[dnt] Signal Mushroom to Cauldron"] = {
1245701,
},
["Voile d’Aln"] = {
1245727,
1270820,
1276114,
},
["Plumes corrompues"] = {
1245728,
1245771,
1263436,
1263442,
},
["[Do not use]Final Offering"] = {
1245730,
},
["[DNT] Unstoppable Charge"] = {
1245731,
},
["Clone [DNT]"] = {
1245733,
},
["Shader du Vide"] = {
1245735,
1245736,
1253824,
},
["[DNT]Multi-Interrupt Initial Teleportation"] = {
1245744,
},
["Épuisement proche"] = {
1245745,
},
["Chair vaseuse"] = {
1245746,
},
["Énergie de poudre d’Aln"] = {
1245748,
},
["Frappe chancranite"] = {
1245749,
},
["Lentille de singularité"] = {
1245750,
},
["Play Client Scene (DNT)"] = {
1245755,
1245783,
},
["[DNT] In Reality"] = {
1245762,
},
["Commandement sanglant"] = {
1245767,
1245779,
},
["Dette sanglante"] = {
1245769,
},
["Rupture de chancracine"] = {
1245772,
1245780,
1245790,
1245791,
},
["Putréfaction du Vide"] = {
1245773,
},
["Fureur d’Aspore"] = {
1245774,
},
["[DNT]Technique Enabling Aura"] = {
1245776,
},
["Shadowy Fingers [DNT]"] = {
1245777,
1268902,
},
["Écho de prédation"] = {
1245792,
1245794,
1245795,
1246140,
1284079,
},
["[DNT] Lucia Yanks Player"] = {
1245793,
1245849,
},
["[dnt] Snack to Ground"] = {
1245797,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Decor_Pillow01_Destroyed.m2"] = {
1245802,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_BeanBag01_Destroyed.m2"] = {
1245803,
},
["Sortie définitive"] = {
1245825,
1245826,
1247670,
},
["Orbe cosmique"] = {
1245829,
1245841,
1245851,
1255897,
},
["Generic: Camera Shake with Rumble Sound (Hufton)"] = {
1245833,
},
["[dnt] Snack to Player"] = {
1245836,
},
["Choix de pierre runique"] = {
1245837,
1245938,
1245939,
1245941,
1245943,
},
["[dnt] Summon Snack Emitter"] = {
1245838,
},
["[DNT] Moldering Fighter Explosion"] = {
1245840,
},
["Essence cannibalisée"] = {
1245842,
1245844,
1255546,
1280655,
},
["Décombres croulants"] = {
1245846,
},
["Zah’ran"] = {
1245850,
1272093,
1296394,
},
["[DNT] Cancel Aura + Clear Tracking Quest"] = {
1245853,
},
["Essence de poudre d’Aln"] = {
1245857,
1245919,
1254839,
1254959,
1262694,
1263026,
},
["[DNT] Flag Bunny"] = {
1245862,
},
["[DNT[ Summon Manifestations"] = {
1245864,
1245886,
1245914,
1249525,
},
["Prise (partie 1)"] = {
1245865,
1303834,
},
["Prise (partie 2)"] = {
1245866,
},
["Matière orbitale"] = {
1245874,
1245925,
1246001,
},
["En cours d’invocation"] = {
1245875,
},
["Catch Part 1 (Reverse Cast 2) (DNT)"] = {
1245878,
},
["Catch Part 2 (Reverse Cast 1) (DNT)"] = {
1245879,
},
["Ensemble : collection glaçante du Cavalier"] = {
1245880,
},
["Bénédiction mineure d’Halazzi"] = {
1245881,
},
["Bénédiction mineure de Jan’alai"] = {
1245884,
},
["Bénédiction majeure d’Halazzi"] = {
1245885,
},
["Récupérer une lanterne sacrenuit"] = {
1245894,
},
["Récupérer un piquet de Suramar"] = {
1245895,
},
["Récupérer un bougeoir de Suramar"] = {
1245896,
},
["Récupérer une chaise shal’dorei"] = {
1245897,
},
["Récupérer un grand tapis shal’dorei traditionnel"] = {
1245898,
},
["Récupérer une table de Suramar ornée"] = {
1245899,
},
["Récupérer une table de Suramar couverte ornée"] = {
1245900,
},
["Récupérer une table de Suramar carrée"] = {
1245901,
},
["Récupérer une table de Suramar carrée couverte"] = {
1245902,
},
["Récupérer une petite table de Suramar couverte"] = {
1245903,
},
["Récupérer une table de joaillerie sacrenuit"] = {
1245904,
},
["Récupérer un tapis shal’dorei traditionnel"] = {
1245905,
},
["Récupérer un tapis shal’dorei circulaire"] = {
1245906,
},
["Récupérer une étagère murale sacrenuit"] = {
1245907,
},
["Récupérer une clôture de Suramar"] = {
1245908,
},
["Récupérer une cellule de confinement de Suramar"] = {
1245909,
},
["Récupérer un lampadaire de Suramar"] = {
1245910,
},
["Récupérer une caisse de stockage de Suramar"] = {
1245912,
},
["Lancer d’éclats célestes"] = {
1245915,
},
["Puissance de Brise-Nuit"] = {
1245916,
1254007,
},
["Capsule d’harmonisation"] = {
1245927,
1245936,
1245942,
},
["Play Air Battle Scene (DNT)"] = {
1245930,
},
["[DNT] Leap Timer"] = {
1245931,
},
["[dnt] Fidoficus Eats Snack"] = {
1245933,
},
["Au service d’autrui"] = {
1245937,
},
["[DNT] Aln'sharan's Call"] = {
1245946,
},
["Bénédiction éphémère"] = {
1245950,
},
["Chevaucher Kalgorg"] = {
1245953,
},
["[DNT] Loot Spore - Spawn Warning"] = {
1245966,
},
["[DNT] Change Research Preferences"] = {
1245970,
},
["Croisade valeureuse"] = {
1245979,
1246042,
1246142,
},
["Sphères explosives"] = {
1245980,
1245997,
1245999,
1246002,
},
["[DNT] NPC Ride Kalgorg"] = {
1245990,
},
["Plateau de fromages et mines de Dornic"] = {
1245993,
},
["Brique de bienvenue terrestre en forme de fromage"] = {
1245994,
},
["Pain de mine tranché de Dornic"] = {
1245995,
},
["Échos"] = {
1245996,
},
["Furie fongique"] = {
1245998,
},
["Déverrouillage du trésor caché"] = {
1246003,
},
["Arcane Portal [DNT]"] = {
1246004,
},
["Follow the Echo [DNT]"] = {
1246005,
},
["Braise de la Lumière"] = {
1246008,
},
["Braise du Vide"] = {
1246009,
},
["[DNT] Kill Manifestations"] = {
1246013,
},
["[DNT] Inside House Interior"] = {
1246018,
},
["Perte de masse"] = {
1246020,
},
["Perte de puissance"] = {
1246021,
},
["Fuite harmonisée"] = {
1246022,
},
["Apparition brisée"] = {
1246025,
},
["Push Loot Farstrider Rec (DNT)"] = {
1246034,
},
["Ensemble : collection macabre du Cavalier"] = {
1246036,
},
["Lacération purulente"] = {
1246038,
},
["Ensemble : collection enflammée du Cavalier"] = {
1246039,
},
["Ensemble : collection sacrée du Cavalier"] = {
1246041,
},
["Ça carbure"] = {
1246044,
1246048,
},
["Omégacharge"] = {
1246053,
},
["Quintessence"] = {
1246056,
1246094,
1246463,
1260753,
1261182,
},
["Unicorn Storybook Missile [DNT]"] = {
1246057,
},
["[DNT]Trigger protect soul"] = {
1246058,
},
["[dnt] Local 05 - Q02 - Extra action button aura - Bone"] = {
1246060,
},
["Ordre : exercice d’autorité"] = {
1246061,
1246164,
1246253,
},
["Arme d’hast abyssale"] = {
1246065,
1246068,
},
["Tempête de lames abyssale"] = {
1246066,
1246067,
},
["Récupérer une fenêtre de Suramar"] = {
1246069,
},
["Récupérer une tente de plein air shal’dorei"] = {
1246070,
},
["[DNT] Moldering Fighter Aura"] = {
1246073,
},
["Récupérer un crâne de Dragon du pavillon du Traqueur"] = {
1246075,
},
["Craquelin"] = {
1246076,
},
["Fureur de Lune-d’Argent"] = {
1246078,
1246079,
1246080,
},
["Push Loot Blood Knight Rec (DNT)"] = {
1246081,
},
["Quartier général des archéologues"] = {
1246082,
1251977,
},
["Push Loot Magister Rec (DNT)"] = {
1246083,
},
["Triple Cast Rec Loot (DNT)"] = {
1246084,
},
["Fragment de cristal"] = {
1246085,
1246093,
1246095,
1246096,
1246097,
1246098,
},
["[DNT] Summon Chunks"] = {
1246090,
},
["Cosmetic - Void Teleport Away"] = {
1246091,
},
["Allégeance"] = {
1246099,
1247773,
},
["Portal Advert (DNT)"] = {
1246107,
1246109,
},
["Faire signe à Vereesa"] = {
1246110,
},
["Cancel Extra Action Button [DNT]"] = {
1246111,
},
["Cleanup After Cutscene BSH [DNT]"] = {
1246114,
},
["Play Cutscene BSH [DNT]"] = {
1246115,
},
["Flamme sans écho"] = {
1246116,
1246220,
1246251,
1255177,
},
["Réprimande de la Lumière"] = {
1246117,
1246121,
},
["Gestionnaire d’évènement de mort"] = {
1246119,
},
["Stase de Suramar"] = {
1246123,
},
["Quartz hurlant"] = {
1246124,
},
["[DNT]Waystone Visual"] = {
1246125,
},
["Appel d’Ohn’ahra"] = {
1246126,
},
["[DNT] Call for Help"] = {
1246127,
},
["Appel de la floraison"] = {
1246128,
},
["12.0 Delves - Lightbloom - NPCs Interact - Ad on Aura: Talk & Talk (Hufton)"] = {
1246129,
},
["Affaiblissement de clone d’ombre"] = {
1246130,
},
["Appel d’Al’Akir"] = {
1246131,
},
["Voile de faille"] = {
1246132,
},
["Ornementation florale"] = {
1246141,
},
["Toucher de l’oubli"] = {
1246143,
1246145,
},
["Suppression de lien"] = {
1246144,
},
["Armure d’épines"] = {
1246146,
1246147,
1260798,
1260799,
},
["Soulèvement de poudre d’Aln"] = {
1246149,
1246654,
1246827,
1246829,
1246831,
1262289,
1262303,
1262305,
1262410,
1262422,
1266835,
1268920,
1282001,
1282073,
1282074,
1282137,
},
["Brume de soin"] = {
1246150,
},
["Invocation de Zah’ran"] = {
1246153,
1247674,
1247675,
1247676,
1247677,
1269552,
1315704,
},
["Tissage de racines sauvages"] = {
1246154,
1246156,
1246157,
1263711,
1263714,
1263720,
1263741,
1263759,
},
["Repossession"] = {
1246159,
},
["[dnt] Local 05 - Q02 - Extra action button aura - Elves"] = {
1246163,
},
["Vaillance incandescente"] = {
1246166,
},
["Effigies en feu"] = {
1246170,
1246177,
1257901,
},
["[DNT] Lucia Kalgorg Beam"] = {
1246171,
},
["Désagrégation entropique"] = {
1246175,
1247907,
1254018,
1254019,
},
["Écho du souvenir"] = {
1246176,
},
["Maintien d’écho du souvenir"] = {
1246178,
},
["Play Ship Cannons Scene (DNT)"] = {
1246180,
},
["Récupérer un leurre pandaren"] = {
1246181,
},
["Aura de guérison"] = {
1246184,
1246221,
},
["Portail vacillant activé"] = {
1246187,
},
["Relic 04 - Attune to the Echoless Flame (CHANGE TO START MINI-GAME!) [DNT]"] = {
1246189,
},
["Cosmetic Belf Wine Glass"] = {
1246205,
},
["Fracture brutale"] = {
1246209,
},
["Saute de vent"] = {
1246211,
},
["Fouet racinaire"] = {
1246212,
},
["Fracas de givre"] = {
1246216,
},
["Crépitement de mana"] = {
1246217,
},
["Effroi soudain"] = {
1246218,
},
["Rebond statique"] = {
1246222,
},
["Murmures insupportables"] = {
1246223,
},
["Tempête suffocante"] = {
1246226,
},
["Lianes barbelées"] = {
1246228,
},
["Frimas déchirant"] = {
1246232,
},
["Affliction pourrissante"] = {
1246234,
},
["Ombre fumante"] = {
1246235,
},
["Robot-piège invoqué"] = {
1246236,
},
["Traqueur du Vide invoqué"] = {
1246237,
},
["Rampant invoqué"] = {
1246238,
},
["Ours de guerre invoqué"] = {
1246239,
},
["Tempête invoquée"] = {
1246240,
},
["Faucon-dragon invoqué"] = {
1246241,
},
["Rampant des bosquets invoqué"] = {
1246242,
},
["Rejeton de Lumière invoqué"] = {
1246243,
},
["Âme en peine du Vide invoquée"] = {
1246244,
},
["Marcheur du Vide invoqué"] = {
1246245,
},
["Goule invoquée"] = {
1246246,
},
["Manafiel invoqué"] = {
1246247,
},
["Bondisseur drust invoqué"] = {
1246248,
},
["Ombre invoquée"] = {
1246249,
},
["[dnt] Local 05 - Q02 - Extra action button aura - Critter"] = {
1246252,
},
["[DNT] Spawn H 3 loop"] = {
1246254,
},
["Récupérer un bock traditionnel de la fête des Brasseurs"] = {
1246265,
},
["Récupérer un leurre des Venthyrs"] = {
1246266,
},
["Récupérer une table draconique en pierre"] = {
1246267,
},
["Récupérer une table pentagonale en pierre"] = {
1246268,
},
["Récupérer un bougeoir de Valdrakken"] = {
1246269,
},
["Récupérer un tonneau ficelé de Valdrakken"] = {
1246270,
},
["Récupérer une caisse de stockage de Valdrakken"] = {
1246271,
},
["Récupérer une longue caisse de stockage de Valdrakken"] = {
1246272,
},
["Récupérer une clôture de Valdrakken"] = {
1246273,
},
["Récupérer un piquet de Valdrakken"] = {
1246274,
},
["Récupérer un vase verdoyant de Valdrakken"] = {
1246275,
},
["Récupérer une fontaine des jardins de Valdrakken"] = {
1246276,
},
["Récupérer un télescope de Thaldraszus"] = {
1246277,
},
["Récupérer un lit gigogne draconique"] = {
1246278,
},
["Collect [DNT] Valdrakken Bookcase - DO NOT USE - newer asset in place"] = {
1246279,
},
["Récupérer un chandelier de Valdrakken"] = {
1246280,
},
["Récupérer des tomes d’étude dracthyr"] = {
1246281,
},
["Récupérer de la littérature du Vol draconique bleu"] = {
1246282,
},
["Récupérer de la littérature du Vol draconique vert"] = {
1246283,
},
["Récupérer de la littérature du Vol draconique rouge"] = {
1246284,
},
["Récupérer un tapis circulaire draconique"] = {
1246285,
},
["Récupérer un bandit manchot inoffensif"] = {
1246286,
},
["[DNT] [AUTOGEN] Collect DuelingFlag_HousingProp.m2 - DO NOT USE - tester asset"] = {
1246287,
},
["Récupérer le grand trésor"] = {
1246288,
},
["Récupérer un portail vers la damnation"] = {
1246289,
},
["Ingredient A (Steel Ingot) Visuals"] = {
1246292,
},
["Ingredient B (Water) Visuals"] = {
1246293,
},
["Ingredient C (Phoenix Feather) Visuals"] = {
1246294,
},
["Ingredient D (Wyrmdust) Visuals"] = {
1246297,
},
["AI Advert - Endeavor - Mechagon -  Mechagnome Teleport"] = {
1246310,
},
["Push Action Set to Mechagnome Visitor"] = {
1246311,
},
["M3d1 taille réduite"] = {
1246312,
},
["Invocation de mini équipe médicale"] = {
1246313,
},
["[dnt] Fear"] = {
1246314,
1277156,
},
["[dnt] Despawn (with Delay)"] = {
1246315,
},
["Médicalisation"] = {
1246316,
1246319,
},
["Meddy Dialogue (DNT)"] = {
1246317,
},
["Mini équipe médicale"] = {
1246320,
1246321,
},
["Spotlight (Scaled to Creature)(50 % Alpha)"] = {
1246322,
},
["Découpeur phasique"] = {
1246323,
1246324,
1246328,
1247713,
},
["Frôleur phasique"] = {
1246325,
},
["Mortification !"] = {
1246326,
},
["First Vision Trigger"] = {
1246330,
},
["Deuxième vision"] = {
1246331,
1246449,
},
["Troisième vision"] = {
1246332,
1246450,
},
["KC: Clues [DNT]"] = {
1246334,
},
["Invocation de Médi"] = {
1246335,
},
["Bouton actionné"] = {
1246336,
},
["[DNT] 11.2.7 - Neighborhood - Intiaitive - Mechagon - Phase Aura - (JKM)"] = {
1246337,
},
["Gouffre de la Horde"] = {
1246340,
},
["Gouffre de l’Alliance"] = {
1246341,
},
["Laisser les enfants se cacher"] = {
1246342,
},
["Potion de sang de phase"] = {
1246344,
1246345,
1246346,
1248290,
1248291,
1248294,
1248303,
1248308,
},
["Pouvoir"] = {
1246347,
},
["Liaison du Vide"] = {
1246349,
1246350,
},
["Faim de l’Au-delà"] = {
1246357,
1248322,
},
["Explosion galvanique"] = {
1246359,
},
["[DNT]Disqualified Aura"] = {
1246368,
},
["Chasse phasique"] = {
1246369,
1246371,
},
["Morta’ka contenu"] = {
1246370,
},
["Éveil du luméclat"] = {
1246372,
1246382,
1246527,
1246559,
},
["Vestiges de la conquête"] = {
1246374,
},
["Vestiges de l’entropie"] = {
1246375,
},
["Lame inachevée"] = {
1246376,
1257506,
},
["Cœur du Dévoreur"] = {
1246377,
},
["Aux aguets d’une furie sanguinaire"] = {
1246381,
1246383,
1246465,
1246467,
},
["Seekers 01 (DNT)"] = {
1246420,
},
["Contamination luméclat"] = {
1246443,
},
["Update Interaction [DNT]"] = {
1246444,
},
["Réaction de vacuité"] = {
1246446,
},
["Première vision"] = {
1246447,
},
["Seekers 02 (DNT)"] = {
1246451,
},
["Seekers 03 (DNT)"] = {
1246452,
},
["[dnt] Void Channeling / Precast"] = {
1246459,
1270676,
},
["Entaille de faille"] = {
1246461,
1246462,
1258401,
},
["Lame de ronces"] = {
1246468,
1260787,
},
["[DNT] Remix Intro"] = {
1246470,
},
["[DNT] Apparatus Missile"] = {
1246471,
},
["Autorité empyréenne"] = {
1246481,
},
["Son de traque du filtre de l’arcanomatrice"] = {
1246489,
1246511,
},
["Pas de ronce"] = {
1246492,
},
["Cancel Holding Brew [DNT]"] = {
1246495,
1246498,
1246500,
1246501,
1246503,
1246504,
},
["Charge Straight Forward (DNT)"] = {
1246499,
},
["{DNT} Remove Extras"] = {
1246510,
},
["Sérénité ultime"] = {
1246517,
1250548,
1250581,
},
["Éveil des racines"] = {
1246518,
1246520,
},
["[DNT] Summon Cosmetics"] = {
1246519,
},
["Vehicle Casts: Saddled Up [DNT]"] = {
1246528,
},
["Vehicle Casts: Cancel Saddled Up [DNT]"] = {
1246529,
},
["Cachets arcaniques"] = {
1246530,
1246531,
},
["[DNT]hit by soul orb"] = {
1246532,
},
["Unité entropique"] = {
1246536,
1246537,
},
["[DNT]Ok to break the machine"] = {
1246538,
},
["Lien néantin"] = {
1246541,
1246542,
},
["[DNT] Object Cosmetic"] = {
1246546,
1246548,
},
["Électrochoc empyréen"] = {
1246552,
1246755,
},
["Âme impulsive"] = {
1246555,
},
["Immolation spontanée"] = {
1246556,
1292047,
},
["[DNT] Object Cosmetic - Destroyed"] = {
1246557,
},
["Étreinte de la faux"] = {
1246558,
},
["[ DNT]11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - Area Aura"] = {
1246560,
},
["[DNT] 11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - Update Interactions"] = {
1246561,
},
["Éternel devoir"] = {
1246562,
},
["[DNT]Zo'phex Qualifying Aura"] = {
1246563,
},
["[DNT] Void Rift Audio"] = {
1246564,
},
["[DNT]Menagerie Qualifying Aura"] = {
1246567,
},
["[DNT]Mailroom Qualifying Aura"] = {
1246568,
},
["[DNT]Speakeasy Qualifying Aura"] = {
1246569,
},
["[DNT]Ninja Qualifying Aura"] = {
1246570,
},
["[DNT]Titan Qualifying Aura"] = {
1246571,
},
["[DNT]Pirate Dragon Qualifying Aura"] = {
1246572,
},
["[DNT] 12.1.7 GM3 - System - Arcanist"] = {
1246573,
},
["Mécanobombe"] = {
1246575,
1246722,
},
["Vide implosif"] = {
1246576,
1246723,
},
["Rugissement de Nalorakk"] = {
1246578,
1246725,
},
["Totem conducteur"] = {
1246579,
1246726,
},
["Flèches cherche-cœur"] = {
1246581,
1246727,
},
["Racines entravantes"] = {
1246582,
1246728,
},
["Éruption lumineuse"] = {
1246583,
1246729,
},
["Bris de Vide"] = {
1246585,
1246731,
},
["Gel soudain"] = {
1246586,
1246732,
},
["Mana sauvage"] = {
1246587,
1246733,
},
["Épines explosives"] = {
1246588,
1246734,
},
["[DNT]Empowered Broker Qualifying Aura"] = {
1246590,
},
["[DNT]Aura Checks"] = {
1246606,
},
["Rayon de Lumière concentrée"] = {
1246607,
1246751,
1253690,
1253694,
1276747,
1302809,
1302811,
},
["Master EAB Control [DNT]"] = {
1246608,
},
["Ciseau céleste"] = {
1246610,
1246758,
},
["Précision arcanique"] = {
1246611,
},
["Écharde d’énergie"] = {
1246612,
1246754,
},
["Autorité verdoyante"] = {
1246617,
1246618,
1255371,
1255372,
1280661,
},
["Arsenal : armes abîmées du Marteau du crépuscule"] = {
1246619,
},
["Mucus caustique"] = {
1246621,
1246653,
},
["Surcharge de siphon de mana"] = {
1246622,
},
["[DNT] Control Bunny Clickable Box"] = {
1246623,
},
["Fureur de la forêt"] = {
1246628,
1246629,
1246630,
},
["Kill Credit (DNT) - chose lie"] = {
1246631,
},
["[DNT] 12.1.7 GM3 - System - Outfitter"] = {
1246633,
},
["Réinitialiser"] = {
1246634,
},
["[DNT] 12.1.7 GM3 - System - Attributes"] = {
1246635,
},
["[DNT] 12.1.7 GM3 - System - Antiquarian"] = {
1246636,
},
["[DNT] Free Captive"] = {
1246638,
},
["Activation de divination"] = {
1246639,
},
["Fireball [DNT]"] = {
1246640,
},
["Ingredient D Visuals"] = {
1246644,
},
["Ping Big Bloom [DNT]"] = {
1246647,
},
["[DNT] Overload Cage - Ping Bunny"] = {
1246648,
},
["Dream Burst - Periodic [DNT]"] = {
1246650,
},
["Nuisance"] = {
1246651,
},
["Élixir de Yu’relen"] = {
1246655,
},
["Flacon de soins"] = {
1246659,
},
["Lumisève"] = {
1246660,
1246753,
},
["Rend [DNT]"] = {
1246662,
},
["Pennes infectées"] = {
1246666,
},
["Hammer of Justice [DNT]"] = {
1246667,
},
["Holding Letter [DNT]"] = {
1246668,
},
["Catalyseur sanguin"] = {
1246674,
},
["Teinture ensorceleuse"] = {
1246676,
},
["Potion d’érudition"] = {
1246679,
1296729,
1331902,
},
["Infusion effervescente"] = {
1246688,
1251425,
},
["Potion d’énergie"] = {
1246707,
1319562,
1319597,
},
["Sous l’effet de la peur"] = {
1246711,
},
["[DNT]check stack of aura visual"] = {
1246712,
},
["[DNT] Create Flower"] = {
1246721,
},
["[DNT] Breath Facing"] = {
1246743,
},
["Persuader"] = {
1246748,
},
["Floating Teapot [DNT]"] = {
1246750,
},
["Maîtrise : Gel et fracas"] = {
1246752,
},
["Entraves magiques"] = {
1246756,
1246997,
1247000,
1247001,
},
["Précision des arcanes"] = {
1246757,
},
["Vide résiduel"] = {
1246759,
},
["Mesurer la corruption"] = {
1246762,
},
["Fel Dampening Ward - Apply Shader Aura"] = {
1246766,
},
["Détection récente"] = {
1246770,
},
["Corruption !"] = {
1246771,
},
["[DNT]hit by soul orb(current target)"] = {
1246772,
},
["Pulséclate"] = {
1246775,
1250008,
},
["Thé de fleur-fantôme"] = {
1246776,
1247739,
},
["Récupérer une table de stockage de Tranchevent"] = {
1246777,
},
["Voltigeur du Vide azuré"] = {
1246781,
},
["Ping Corrupted Creature [DNT]"] = {
1246782,
},
["Grande tenue d’arpenteur de Lumière"] = {
1246785,
},
["Noyau stellaire"] = {
1246787,
1246930,
},
["[DNT] Collecting - AICast"] = {
1246788,
},
["[DNT] Galvanic Rifle Override"] = {
1246790,
},
["[DNT] Sky Rift"] = {
1246794,
1247304,
1247308,
1247309,
1247310,
},
["[DNT] Captive Comsetic Aura"] = {
1246795,
},
["[DNT] Infernal Spawn"] = {
1246800,
},
["Invocation d’Heka’tamos"] = {
1246808,
},
["Ritual Cosmetic"] = {
1246809,
1246812,
1246814,
},
["Fracas amélioré"] = {
1246811,
},
["Spore du Vide"] = {
1246813,
},
["L’anneau unique"] = {
1246815,
},
["Armoire d’invincibilité"] = {
1246818,
},
["Magma incendiaire"] = {
1246821,
1246825,
},
["Coquille de pierre"] = {
1246823,
},
["Fin du périple (saison 3)"] = {
1246824,
},
["Flèche chercheuse de genoux"] = {
1246826,
1246833,
},
["[DNT] Unstable Mixture Ping"] = {
1246828,
},
["Plante flétrie – Flagellant"] = {
1246830,
},
["Sapeur ombre-garde"] = {
1246835,
},
["Bottes d’aveuglement fulgurant"] = {
1246841,
1246844,
},
["Surcharge de barrière des arcanes"] = {
1246843,
},
["[DNT] Arcane Barrier Cosmetic"] = {
1246846,
},
["[DNT]Energy"] = {
1246848,
},
["Ronces florissantes"] = {
1246849,
1246852,
},
["Paquet de plusieurs choses"] = {
1246850,
1246853,
1246854,
1246859,
},
["Fausse fixation"] = {
1246857,
1246880,
},
["Essence du luméclat"] = {
1246858,
1246866,
1247036,
1247160,
1308388,
},
["Martin Fury"] = {
1246861,
1246863,
},
["Void Elf Destroy Cannon [DNT]"] = {
1246864,
},
["Extraction de plante flétrie"] = {
1246867,
},
["Akil’zon, Loa de la victoire"] = {
1246869,
},
["[DNT]Relocator Cooldown Aura"] = {
1246873,
},
["Bocal de mayonnaise infinie"] = {
1246876,
1246879,
},
["Accablement de proie"] = {
1246877,
1266249,
},
["[DNT] Talent Tree - Creat Trait Config"] = {
1246878,
1252929,
},
["[DNT] Fixating"] = {
1246883,
},
["[DNT] Ping Ent"] = {
1246885,
},
["Enormous Roar [DNT]"] = {
1246886,
},
["Impact du chagrin"] = {
1246887,
},
["Sphère armillaire ren’dorei ténébreuse"] = {
1246889,
},
["Lyre sin’dorei ornée de joyaux"] = {
1246891,
},
["Statue bien-née resplendissante"] = {
1246892,
},
["Réplique de fresque haranir"] = {
1246893,
},
["Sablier sin’dorei brillant"] = {
1246894,
},
["Harpe de phénix brillante"] = {
1246895,
},
["[DNT] Summon Spores"] = {
1246896,
},
["[DNT] Spawn Infernal"] = {
1246897,
1246900,
},
["[DNT] Infernal Check"] = {
1246899,
1246901,
},
["Pioche sin’dorei animée"] = {
1246902,
},
["Dépôt postal ren’dorei"] = {
1246903,
},
["Balai ensorcelé"] = {
1246904,
},
["Source d’eau scintillante"] = {
1246905,
},
["Marteau sin’dorei animé"] = {
1246906,
},
["Tome envoûté de magie thalassienne"] = {
1246907,
},
["Feu de camp de flambe-racine"] = {
1246908,
},
["Solvin thalassien en libre-service"] = {
1246909,
},
["Brume radieuse"] = {
1246910,
},
["Cosmetic - Void Teleport In"] = {
1246911,
1266245,
1293822,
1296005,
1303931,
},
["Maléfice de lien"] = {
1246914,
},
["Oreiller élégant de Lune-d’Argent"] = {
1246919,
},
["Fade from Black - Loaded Into Wandering Isle zone [DNT]"] = {
1246920,
},
["Pylônes d’imprégnation"] = {
1246921,
1246990,
1246991,
1246993,
1247637,
1247663,
1247664,
1247665,
1247672,
1247971,
1247972,
1250103,
1252185,
},
["Ensemble : collection de cérémonie de Barbe-de-Bronze"] = {
1246924,
},
["Ensemble : collection de cérémonie de l’orateur"] = {
1246928,
},
["Sacoche de selle d’arpenteur du Vide"] = {
1246929,
},
["Halazzi, Loa de la chasse"] = {
1246931,
},
["Jan’alai, Loa de la magie"] = {
1246932,
},
["Nalorakk, Loa de la guerre"] = {
1246933,
},
["Kulzi, Loa de la médecine"] = {
1246934,
},
["Filo, Loa de l’enfance"] = {
1246935,
},
["Pahk, Loa des profondeurs"] = {
1246936,
},
["Tapis en fourrure sin’dorei estampé"] = {
1246937,
},
["Étagère murale haranir en cuir"] = {
1246938,
},
["Lit à baldaquin haranir"] = {
1246939,
},
["Table haranir simple"] = {
1246940,
},
["Tapis raccommodé haranir"] = {
1246941,
},
["Chaise robuste haranir"] = {
1246942,
},
["Oreiller luxueux haranir en cuir"] = {
1246943,
},
["Mot’amra, Loa de la pestilence"] = {
1246944,
},
["Armer l’arcano-émetteur"] = {
1246945,
},
["Ensemble : collection de cérémonie de Marteau-Hardi"] = {
1246946,
},
["Surtension arcanique"] = {
1246947,
},
["Ensemble : collection de cérémonie de Sombrefer"] = {
1246951,
},
["Bile de floraison"] = {
1246952,
1246953,
1260800,
1260801,
1285838,
1285883,
1285885,
1285892,
},
["Abysgliss"] = {
1246955,
},
["Écho primordial"] = {
1246957,
},
["[DNT] Throw Missile"] = {
1246958,
},
["[DNT] Warp Stalker Catch"] = {
1246961,
1246964,
},
["Ping - Combinaison de gelée"] = {
1246962,
},
["Voile psychique"] = {
1246965,
1246968,
},
["Essence ombrale"] = {
1246966,
},
["Récupérer une cantine de Hurlevent"] = {
1246969,
},
["Récupérer une grande table de Hurlevent en bois"] = {
1246970,
},
["Récupérer un banc de Hurlevent en bois"] = {
1246971,
},
["Récupérer un tabouret de Hurlevent en bois"] = {
1246972,
},
["Récupérer une table de Hurlevent en bois"] = {
1246973,
},
["Récupérer un rocher au sommet arrondi"] = {
1246974,
},
["Récupérer un rocher plat"] = {
1246975,
},
["Récupérer un rocher des collines"] = {
1246976,
},
["Salve de lances de poison"] = {
1246986,
1246987,
1247028,
1247030,
1253315,
1253326,
},
["[DNT] Rescue Bark - Ethereal"] = {
1247009,
},
["Héraut de la fin des temps"] = {
1247010,
},
["[DNT] Rescue Bark - Void Elf"] = {
1247017,
},
["Appelée"] = {
1247019,
},
["[DNT] Bonfire - HWT"] = {
1247020,
},
["Fracas intense"] = {
1247025,
},
["Nova de surcharge"] = {
1247029,
},
["Corde de traction"] = {
1247034,
},
["En phase"] = {
1247038,
},
["Explosion fluorescente"] = {
1247039,
},
["Défi d’Astalor"] = {
1247041,
1248063,
},
["12.0 Max - Q02a/Q02b - Quest Accept VO"] = {
1247042,
},
["Hyper imprégnation"] = {
1247045,
},
["Siphonnage du Vide"] = {
1247046,
},
["Bouclier fluorescent"] = {
1247050,
},
["Puissance du luméclat"] = {
1247052,
},
["Focalisation algide"] = {
1247055,
},
["Vrilles foudroyantes"] = {
1247056,
1247057,
},
["Transposeur"] = {
1247065,
1247079,
},
["Récupérer un panneau du cap Fondateur"] = {
1247068,
},
["Récupérer un glaive kaldorei ornemental"] = {
1247069,
},
["Récupérer une raffinerie de kafa grumelote"] = {
1247070,
1262463,
},
["Récupérer une tente grumelote"] = {
1247071,
},
["Récupérer une pile de tasses à kafa"] = {
1247072,
},
["Récupérer un pot de crème à kafa"] = {
1247073,
1262469,
},
["Récupérer une enseigne de l’Abracadabar"] = {
1247074,
1262470,
},
["Récupérer une table à kafa de Dalaran"] = {
1247075,
1262474,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Structure_Statue02.m2"] = {
1247076,
},
["Saut de l’ombre"] = {
1247078,
1247115,
1247117,
},
["Pylône de stase"] = {
1247083,
},
["Tourbillon du Vide"] = {
1247085,
},
["[DNT] Siphon Stave Trail - West"] = {
1247088,
},
["Cône de givre"] = {
1247090,
},
["Enveloppement dans les ombres"] = {
1247091,
},
["[DNT] Siphon Stave Trail - Central"] = {
1247092,
},
["Don de technomancie"] = {
1247093,
},
["[DNT] Siphon Stave Trail - Eastern"] = {
1247096,
},
["Peinture de fresque"] = {
1247108,
},
["Mignon ?"] = {
1247128,
},
["Effrayant ?"] = {
1247129,
},
["Prières efficaces"] = {
1247131,
},
["Rituel de transformation"] = {
1247134,
},
["Livraison de Tuber Eats !"] = {
1247135,
},
["Soumettre les racines à la volonté de Ruilla"] = {
1247148,
},
["Relic 06 - Wire Uncrossing Mini-Game 03 - Kill Credit to Player Only + Cancel Aura [DNT]"] = {
1247151,
},
["Aura de personnage-joueur"] = {
1247155,
1293467,
},
["Arcane Manifestation Death Cosmetic"] = {
1247158,
},
["Massacre de la proie"] = {
1247161,
1247191,
},
["Void Manifestation Death Cosmetic"] = {
1247162,
},
["[DNT] Outsiders Leave"] = {
1247165,
},
["Renvoi de chagrin"] = {
1247167,
},
["Relic 06 - Area Trigger - Poison from Above [DNT]"] = {
1247172,
},
["[DNT]Cancel Root Dash Delivery Aura"] = {
1247173,
},
["Relic 06 - Poison from Above - Cancel Area Trigger Aura + Kill Credit with Label [DNT]"] = {
1247177,
},
["Puits spirituel"] = {
1247178,
},
["[DNT] Hidden Altar - Door Visual"] = {
1247184,
},
["Flagellant brûlé régénérant"] = {
1247185,
},
["Flèche déchirante"] = {
1247196,
1247197,
},
["Apaisement de la terre"] = {
1247203,
},
["[DNT] Brew Tea"] = {
1247204,
},
["Griffe fractale"] = {
1247212,
1247213,
1247215,
},
["[DNT] Boss Channeling Visual - Wider Circle"] = {
1247222,
},
["[DNT] Siphon Stave Trail - Issam"] = {
1247223,
},
["[DNT] Om'taha to Player"] = {
1247225,
},
["[DNT] Sleeping"] = {
1247226,
},
["Dark Mojo Visual"] = {
1247228,
},
["[DNT] Bonfire - Horde"] = {
1247235,
},
["[DNT] Bonfire - Alliance"] = {
1247236,
},
["Tremper"] = {
1247244,
1247247,
1247251,
1247514,
},
["[DNT] Wastes Sparkle"] = {
1247250,
},
["[DND] Trading Post Activity - Credit"] = {
1247256,
},
["[DNT] Burning Writ-Weaver"] = {
1247257,
},
["[DNT] Goddess' Call"] = {
1247258,
},
["[DNT] Memorial Plaque"] = {
1247259,
},
["[DNT] Cancel All Barge Auras - Quest Abandon"] = {
1247260,
},
["[DNT] Bonfire - Goodbye"] = {
1247268,
},
["[DNT] Cancel All Barge Convos"] = {
1247269,
},
["Rayonnement de Russula"] = {
1247270,
},
["Racine du monde"] = {
1247271,
},
["Appel d’On’ohia"] = {
1247272,
},
["[DNT] Bonfire - Silly"] = {
1247273,
},
["Espoir du ciel"] = {
1247274,
},
["[DNT] Bonfire - Nothing"] = {
1247276,
},
["Faisceau purificateur"] = {
1247282,
},
["Désordre du cours du temps"] = {
1247283,
},
["[DNT] Test Targeting"] = {
1247286,
},
["Hex Guard Cosmetic - Hex Mask 01"] = {
1247292,
},
["Hex Guard Cosmetic - Tiki  Mask 01"] = {
1247293,
},
["Hex Guard Cosmetic - Tiki  Mask 02"] = {
1247294,
},
["Tambour de liens renouvelés"] = {
1247311,
1247625,
1247626,
1247627,
1247628,
1247951,
1269166,
},
["Activée"] = {
1247313,
},
["Relic 06 - Accepting Guardianship 01 - Root + Client-Side Scene [DNT]"] = {
1247314,
},
["Relic 06 - Accepting Guardianship 02 - Kill Credit with Label to Player Only [DNT]"] = {
1247315,
},
["Npc Join Player Party"] = {
1247322,
1247558,
1249690,
},
["Récupérer un étal de tonneaux de Hurlevent"] = {
1247323,
},
["Récupérer un panier tressé de la marche de l’Ouest"] = {
1247324,
},
["Récupérer un belvédère de Hurlevent"] = {
1247325,
},
["Récupérer une treille et un bassin de Hurlevent"] = {
1247326,
},
["Récupérer une treille de Hurlevent en arc"] = {
1247327,
},
["Récupérer des toilettes en bois"] = {
1247328,
},
["Récupérer une étagère de calligraphie kaldorei"] = {
1247329,
},
["Récupérer un feu de camp de cuisine"] = {
1247331,
},
["Récupérer une feuille de palmier succulente de Tranchevent"] = {
1247332,
},
["Récupérer un cactus de combat de Tranchevent"] = {
1247333,
},
["Récupérer une tombelette de Tranchevent"] = {
1247334,
},
["Récupérer un palmier de Tranchevent"] = {
1247335,
},
["Récupérer un buisson de myrtilles de Nagrand"] = {
1247336,
},
["Récupérer un buisson d’hosta des Tarides"] = {
1247337,
},
["Récupérer un arbre lance-de-feu d’Azshara"] = {
1247338,
},
["Récupérer un carré d’herbe résistant de Tranchevent"] = {
1247339,
},
["Récupérer un cactus de Durotar en fleur"] = {
1247340,
},
["Récupérer un acacia de Tranchevent"] = {
1247341,
},
["Récupérer de la verveine blanche d’Elwynn"] = {
1247342,
},
["Récupérer un arbre gob de Tranchevent"] = {
1247343,
},
["Récupérer des fleurs d’aster du couchant"] = {
1247344,
},
["Récupérer un pinceau rose de Tranchevent"] = {
1247345,
},
["Récupérer une rose-amère"] = {
1247346,
},
["Récupérer un buisson de brunebaies"] = {
1247347,
},
["Récupérer de la brousse ombreuse du bois de la Pénombre"] = {
1247348,
},
["Récupérer un tapis de lierre rampant"] = {
1247349,
},
["Récupérer un sycomore arbustif du bois de la Pénombre"] = {
1247350,
},
["Récupérer une fleur de floraison spirituelle"] = {
1247351,
},
["Récupérer un rosier rose gilnéen"] = {
1247352,
},
["Récupérer un buisson d’aube de Lune-d’Argent"] = {
1247353,
},
["Récupérer une parcelle de gazon fleuri du cap Fondateur"] = {
1247354,
},
["Récupérer un tas de feuilles d’automne"] = {
1247355,
},
["Récupérer un jeune châtaignier"] = {
1247356,
},
["Récupérer de la brousse ardente de Tranchevent"] = {
1247357,
},
["Récupérer une pierre commémorative draconique"] = {
1247358,
},
["Récupérer un grand miroir draconique"] = {
1247359,
},
["Récupérer un tabouret de Valdrakken en pierre"] = {
1247360,
},
["Récupérer un trône doré de Valdrakken"] = {
1247361,
},
["Récupérer un service à thé élégant dracthyr"] = {
1247362,
},
["Récupérer un coffre au trésor draconique"] = {
1247363,
},
["Récupérer une tonnelle pliante de Valdrakken"] = {
1247364,
},
["Récupérer une caisse elfe en bois"] = {
1247365,
},
["Noyau noir"] = {
1247370,
1247375,
},
["Élu de Nalorakk"] = {
1247374,
1267088,
1282836,
},
["Totem instable"] = {
1247376,
1247516,
1306890,
1306893,
1309924,
1309925,
},
["Xylem suintant"] = {
1247377,
1247644,
},
["Relic 06 - Root Path Client-Side Scenes [DNT]"] = {
1247380,
},
["Relic 06 - PC BattleRoar Animkit to Chase away Poison from Above [DNT]"] = {
1247388,
},
["Récupérer un établi de Hurlevent"] = {
1247389,
},
["Récupérer un bureau de calligraphe de Comté-du-Nord"] = {
1247390,
},
["Récupérer une tente de joaillerie"] = {
1247391,
},
["Récupérer une niche en bois"] = {
1247392,
},
["Récupérer un lit de militaire de l’Alliance"] = {
1247393,
},
["Récupérer un chariot de colportage de Hurlevent"] = {
1247394,
},
["Expédition de K’aresh"] = {
1247398,
},
["[DNT]So'leah Great Vault Credit Aura"] = {
1247399,
},
["Portail vers le bois des Chants éternels"] = {
1247406,
},
["Portail vers la Z2"] = {
1247407,
},
["Portail vers la Z3"] = {
1247408,
},
["Portail vers la Z4"] = {
1247409,
},
["Portail vers le plaisir"] = {
1247410,
},
["Putréfaction de racine"] = {
1247411,
},
["[DNT] Brain Channel - Nature Beam"] = {
1247414,
},
["Voile rouge, frappe imminente"] = {
1247421,
},
["Vaillance ardente"] = {
1247422,
},
["Armes tranchantes"] = {
1247492,
},
["Phase d’auspice funeste"] = {
1247502,
},
["Rayon luméclat"] = {
1247513,
1260803,
1285894,
},
["Vile racine"] = {
1247517,
1259067,
},
["Summon Voidstalkers [DNT]"] = {
1247518,
},
["Combustion explosive"] = {
1247522,
1247524,
},
["Gros fragments d’âme"] = {
1247523,
},
["Sorcellerie sphérique"] = {
1247525,
},
["[DNT] Rootways - Portal"] = {
1247530,
},
["[DNT] Rootway Burst - Portal"] = {
1247532,
},
["Glouton d’âmes"] = {
1247534,
},
["Jaillissement luméclat"] = {
1247536,
},
["Instinct démoniaque"] = {
1247538,
},
["Réfraction cristalline"] = {
1247544,
},
["Summon Voidstalkers - Portals [DNT]"] = {
1247545,
},
["Aggro Ping 50 [DNT]"] = {
1247546,
},
["[DNT] 11.2.7 Sound - Housing - Ambience - Test - Void - Enabler"] = {
1247548,
},
["[DNT] 11.2.7 Sound - Housing - Ambience - Test - Flavor - Enabler"] = {
1247552,
},
["Disponible"] = {
1247553,
},
["Score de Coup critique renouvelé"] = {
1247568,
},
["Hâte renouvelée"] = {
1247569,
1264150,
},
["Maîtrise renouvelée"] = {
1247570,
},
["Polyvalence renouvelée"] = {
1247571,
},
["Libération de Nadia"] = {
1247572,
},
["[DNT] Feed Tea"] = {
1247573,
},
["Clarté d’Akil’zon"] = {
1247577,
1301768,
},
["Rapidité d’Halazzi"] = {
1247578,
},
["Chaleur de Jan’alai"] = {
1247579,
1308662,
},
["Résolution de Nalorakk"] = {
1247580,
},
["Son descendant de l’arcanomatrice"] = {
1247585,
},
["[DNT] Create Bonfire"] = {
1247595,
},
["[DNT]Telekinetic Onslaught Ping"] = {
1247600,
},
["[DNT]Desaturate"] = {
1247602,
1247604,
},
["[DNT] Freedom"] = {
1247603,
},
["Vague gravitationnelle"] = {
1247611,
1247612,
1250836,
1250838,
},
["S’équiper de la tenue de transmogrification"] = {
1247613,
1263886,
1283376,
},
["Channel: Cosmic Void Beam to Target Base [DNT]"] = {
1247614,
},
["[DNT] Launch Housing Tutorial - 01"] = {
1247620,
},
["[DNT] Launch Housing Tutorial Aura - 01"] = {
1247621,
},
["[DNT] Housing Tutorial Tour Cred"] = {
1247622,
},
["Cadeau de Shadra"] = {
1247624,
1248161,
},
["Étoile en bouteille"] = {
1247632,
1247681,
},
["[DNT] [Do not use] UX test break all machine"] = {
1247633,
},
["Épreuve d’Éternia : Sables du temps"] = {
1247636,
1247643,
},
["Salve d’épines de floraison"] = {
1247641,
1260790,
},
["Bandeau de rechange d’Adarus"] = {
1247645,
1247656,
1247724,
},
["Summon Voidstalkers - Portal 1 [DNT]"] = {
1247647,
},
["Summon Voidstalkers - Portal 2 [DNT]"] = {
1247648,
},
["Summon Voidstalkers - Portals and Voidstalkers 1. Cover [DNT]"] = {
1247649,
1292528,
},
["Summon Voidstalker 1 [DNT]"] = {
1247650,
},
["Summon Voidstalker 2 [DNT]"] = {
1247652,
},
["[DNT] Capital City - Embassy"] = {
1247654,
},
["Récupérer une chaise de plage gobeline avec porte-gobelet"] = {
1247660,
},
["Récupérer un tabouret d’Amirdrassil"] = {
1247661,
},
["Bombardier des Brasseurs"] = {
1247662,
},
["Récupérer une étagère elfe ravissante"] = {
1247666,
},
["Tir lumsporeux"] = {
1247669,
},
["Je vois… rien du tout"] = {
1247671,
},
["[DNT] Taunt Crowd - On Channel Interrupted"] = {
1247678,
},
["[DNT] [Do not use] UX test break 1 machine"] = {
1247682,
},
["Fleur d’épines"] = {
1247685,
1247746,
},
["Piège téléporteur artisanal"] = {
1247687,
1247690,
},
["Moisissure"] = {
1247688,
},
["Protéger et soigner Harandar"] = {
1247696,
},
["En fuite"] = {
1247701,
},
["Calculs de Moratari"] = {
1247702,
1247705,
1247710,
},
["[DNT] Boss 2 Approach"] = {
1247703,
1247709,
1247711,
1247715,
},
["[DNT]Shadow soul Edge Glow"] = {
1247714,
},
["[DNT]Arcane soul Edge Glow"] = {
1247717,
},
["Mettre fin au rattrapage"] = {
1247718,
},
["Lancement du rattrapage de The War Within"] = {
1247722,
1247723,
1247725,
1247726,
},
["[DNT] Unit Condition Vis Test - A"] = {
1247732,
},
["[DNT] Unit Condition Vis Test - B"] = {
1247733,
},
["Cute Vote [DNT]"] = {
1247735,
},
["Scary Vote [DNT]"] = {
1247737,
},
["Incantation glaciale"] = {
1247743,
},
["Météo défavorable"] = {
1247744,
},
["Ensemble : plaque de capitaine marqué par le Vide"] = {
1247748,
},
["Ensemble : tenue de combat de frappe marquée par le Vide"] = {
1247749,
},
["Ensemble : costume de lame marquée par le Vide"] = {
1247750,
},
["Ensemble : bandelettes de prophétie marquée par le Vide"] = {
1247751,
},
["Épreuve d’Éternia : Voies temporelles matérialisées"] = {
1247752,
1247755,
},
["Folie luminescente"] = {
1247753,
1247960,
1247981,
1253902,
1253903,
1255708,
1255710,
},
["Voies temporelles matérialisées"] = {
1247757,
1247758,
1247760,
1247761,
1255767,
},
["Harmonisation glaciale"] = {
1247759,
},
["Déstabiliser les voies temporelles"] = {
1247762,
},
["[DNT]Silkworm Power Bar Color"] = {
1247763,
},
["Déstabiliser le temps"] = {
1247764,
},
["[DNT][DO not use] UX test switch range ethereal"] = {
1247765,
},
["[DNT] Shade Pings Sideras"] = {
1247766,
},
["[DNT][DO not use] UX test switch melee ethereal"] = {
1247767,
},
["[DNT][DO not use] UX test switch LT ethereal"] = {
1247768,
},
["Ensemble : paquet de capes éthérées"] = {
1247772,
},
["Fin de l’hiver"] = {
1247775,
1280757,
},
["Ensemble : cache de rubans k’areshi"] = {
1247776,
},
["Tempête de comètes !"] = {
1247778,
},
["Ensemble : cache d’écharpes éthériennes"] = {
1247779,
},
["Récupérer une clôture d’Elwynn"] = {
1247780,
},
["Récupérer un piquet d’Elwynn"] = {
1247781,
},
["Récupérer un chariot de nourriture de Comté-de-l’Or"] = {
1247782,
},
["Récupérer un porte-bougie de vagabond urbain"] = {
1247783,
},
["Récupérer un tonneau de Comté-du-Nord"] = {
1247784,
},
["Récupérer une caisse de stockage en bois"] = {
1247785,
},
["Récupérer une table à dessin d’architecte"] = {
1247786,
},
["Récupérer un râtelier d’armes de Hurlevent"] = {
1247787,
},
["Récupérer un carré d’herbe d’Elwynn"] = {
1247788,
},
["Récupérer une étendue de gazon d’Elwynn"] = {
1247789,
},
["[DNT] [AUTOGEN] Collect Rugged Brazier - DO NOT USE - neighborhood use only"] = {
1247790,
},
["Collect [DNT] Standing Rugged Brazier - DO NOT USE - neighborhood use only"] = {
1247791,
},
["[DNT] [AUTOGEN] Collect Rugged Fire Pit - DO NOT USE - neighborhood use only"] = {
1247792,
},
["Récupérer une tête de brochepelle de Nesingwary"] = {
1247793,
},
["Récupérer une tête d’orignal de Nesingwary"] = {
1247794,
},
["Récupérer une rotonde corrompue par le Vide"] = {
1247795,
},
["Récupérer une chaise grossière en bois"] = {
1247796,
},
["Récupérer un petit carré d’herbe d’Elwynn"] = {
1247797,
},
["Colmatage"] = {
1247800,
},
["[DNT] Hex Glow"] = {
1247801,
},
["Écho vibrant"] = {
1247802,
},
["Granules de Vide"] = {
1247805,
1247806,
},
["Invocation de mercenaire affamé"] = {
1247811,
1247813,
1247821,
1247824,
1247866,
1247868,
},
["Crachexplosion"] = {
1247812,
},
["[DNT] Altar - Auto-Collect"] = {
1247814,
1247815,
1247817,
1247818,
1247819,
1247820,
1247822,
1247823,
1251321,
1251322,
1251575,
1251576,
},
["Écho repoussant"] = {
1247846,
},
["[DNT] Cancel Steward Guardian Aura"] = {
1247884,
},
["Temps stabilisé"] = {
1247901,
},
["[DNT] Heckle"] = {
1247903,
1247905,
1247915,
1248370,
1248371,
1248373,
},
["11.2 Delves - Ethereals01 - V03 - Energy Pipe: Uninteractable Script (Hufton)"] = {
1247906,
},
["Supprimer les transmogrifications actuelles"] = {
1247917,
},
["Dissolution du Vide cosmique + Pouf !"] = {
1247918,
},
["Collecte de baies"] = {
1247920,
1247941,
},
["Cancel Bombing Run Clientscene [DNT]"] = {
1247927,
},
["Purifying Beam (Impact Visual) [DNT]"] = {
1247936,
},
["Fouet ombreux"] = {
1247937,
1248006,
1248007,
1252885,
1271388,
},
["[DNT] Close to Steward"] = {
1247950,
},
["Portail vers la flèche de la Haine"] = {
1247954,
1247959,
},
["Fardeau de la perte"] = {
1247957,
},
["Renvoi de perte"] = {
1247958,
},
["Auspice funeste : option 1"] = {
1247961,
},
["12.0 Max Campaign - Ch 1 - Technicians Servicing Warframe"] = {
1247962,
},
["[DNT] Ping Steward - Cover"] = {
1247964,
},
["Auspice funeste : option 2"] = {
1247968,
},
["Auspice funeste : option 3"] = {
1247969,
},
["[DNT] Healing Wave"] = {
1247970,
},
["Flambée de cicatrice de la lumière"] = {
1247975,
1247976,
1247984,
1255699,
1261558,
1264429,
1264439,
1264450,
1264452,
1265954,
1265960,
1265984,
1265985,
1271433,
},
["Collecte de micropuits"] = {
1247977,
1247986,
},
["Épreuve d’Éternia : Crépuscule de l’infini"] = {
1247979,
1247980,
},
["Zèle extrême"] = {
1247982,
},
["Crépuscule de l’infini"] = {
1247983,
},
["Esprit ressuscité"] = {
1247992,
1247995,
1247996,
1248005,
},
["Meurtre justifié"] = {
1247993,
},
["Épreuve d’Éternia : Reflets crépusculaires"] = {
1247994,
1248051,
},
["Imprégnation volatile"] = {
1247999,
1289647,
},
["Dissipateur thermique"] = {
1248002,
},
["Sombre terminus"] = {
1248009,
},
["Adepte du givrefeu"] = {
1248014,
},
["Reconnaissance astrale"] = {
1248015,
},
["Périmètre explosif"] = {
1248016,
},
["[DNT] Lightbloom Beam"] = {
1248020,
},
["[DNT] Lightbloom Teleport"] = {
1248022,
},
["Botte de limon"] = {
1248023,
},
["[DNT] Log"] = {
1248025,
},
["[DNT] Test Chat Emote"] = {
1248029,
},
["Credit - Market Guardian [DNT]"] = {
1248031,
},
["Procédures de réparation disponibles"] = {
1248034,
},
["[DNT] Ping Thornmaw"] = {
1248036,
},
["Récupérer un coffre au trésor du serpent-nuage doré"] = {
1248037,
},
["Choix de rattrapage"] = {
1248038,
},
["Récupérer un râtelier d’armes des Cinq matins"] = {
1248039,
},
["Récupérer un sanctuaire du poisson fumé des Cinq matins"] = {
1248040,
},
["Récupérer un chariot de ragoût de Patte de Fer"] = {
1248041,
},
["Récupérer une lanterne sourde en fer"] = {
1248042,
},
["Récupérer un réverbère de Hurlevent"] = {
1248043,
},
["Récupérer une réplique d’autel gangresang"] = {
1248044,
},
["[DNT] [AUTOGEN] Collect Dreadscar Battle Planning Map - do not use - new asset"] = {
1248045,
},
["Récupérer une table de planification des Cinq matins"] = {
1248046,
},
["Récupérer une bannière de la Moisson noire"] = {
1248047,
},
["Invocation de tome"] = {
1248048,
1257537,
},
["Consulter le tome"] = {
1248049,
1255165,
},
["Destruction d’orbe"] = {
1248052,
},
["Reflets crépusculaires"] = {
1248053,
1248054,
1249912,
},
["[DNT] Massive Damage"] = {
1248056,
},
["Essence fusionnée"] = {
1248064,
},
["Amélioration de transposition"] = {
1248066,
},
["Portail vers la flèche du Deuil"] = {
1248069,
1248075,
},
["[DNT] Bomb Spore Cosmetic"] = {
1248072,
},
["[DNT] Cancel Clientscene + Abandon Vehicle + Return"] = {
1248079,
},
["[DNT] Follow Trail 01"] = {
1248088,
},
["TransportGUID"] = {
1248092,
},
["[DNT] Reroll"] = {
1248097,
1277475,
},
["[DNT] Dagger Visual"] = {
1248098,
},
["[DNT] Dead Thornmaw Cosmetic"] = {
1248101,
},
["[DNT] Ping Bomb Spore"] = {
1248103,
},
["Parure de corsaire voile-d’écume"] = {
1248104,
},
["Germe déformé par le Vide"] = {
1248105,
1248107,
1248307,
},
["Extraction de fibre"] = {
1248106,
},
["Contrat sur le sang"] = {
1248108,
1248109,
1249932,
},
["[DNT] Cancel Trail 01"] = {
1248110,
},
["Singularité instable"] = {
1248112,
1248116,
1248121,
1248130,
1263984,
1264188,
1264191,
1282770,
},
["Portail vers la fosse de la Rancune (donjon : arène de la Cicatrice du Vide)"] = {
1248113,
1248117,
},
["Espionnage crépusculaire"] = {
1248114,
1266712,
},
["Lancement de la messagère"] = {
1248118,
},
["[DNT] Cosmetic Attack"] = {
1248124,
1248125,
},
["Créance de sang"] = {
1248126,
},
["Dissolution du sacré + Pouf !"] = {
1248127,
},
["Rester – Drame familial"] = {
1248135,
},
["{DNT} Teleport to Northrend"] = {
1248136,
},
["Summon: Mount [DNT]"] = {
1248144,
},
["[DNT] Kill Credit for House Already Owned"] = {
1248145,
},
["[DNT] Summon Flower"] = {
1248149,
1248160,
},
["Lancer de panneau"] = {
1248157,
},
["Ralentir la proie"] = {
1248159,
},
["Au menu ce midi"] = {
1248164,
},
["Récupérer un gong de monastère"] = {
1248166,
},
["Récupérer une bibliothèque de Scareffroi"] = {
1248167,
},
["Récupérer une estrade de Scareffroi"] = {
1248168,
},
["[PH] Trigger Minigame"] = {
1248170,
},
["Au fil de la dague"] = {
1248172,
1249933,
},
["Récupérer un masque tiki furieux"] = {
1248176,
1306499,
},
["Récupérer un masque vaudou mystérieux"] = {
1248177,
},
["Récupérer un masque amani touché par les esprits"] = {
1248178,
},
["Récupérer une table du Vide cosmique"] = {
1248179,
},
["Récupérer une statue bien-née resplendissante"] = {
1248180,
},
["[DNT] Slow Aura"] = {
1248183,
1295373,
},
["[DNT]anim swap overwrite"] = {
1248185,
},
["Téléportation : Allée du meurtre"] = {
1248186,
1253942,
1289775,
},
["Appel fanécorce"] = {
1248194,
1248198,
},
["[DNT] Follow Trail 02"] = {
1248199,
},
["[DNT] Follow Trail 03"] = {
1248200,
},
["[DNT] Follow Trail 04"] = {
1248201,
},
["[DNT] Cancel Trail 02"] = {
1248202,
},
["[DNT] Cancel Trail 03"] = {
1248203,
},
["[DNT] Cancel Trail 04"] = {
1248204,
},
["Poison cristallin"] = {
1248205,
1270889,
},
["[DNT] Scorpion Tail"] = {
1248208,
1261019,
1272451,
},
["Entaille phasique"] = {
1248209,
1248211,
},
["Teleport to Entrance (DNT)"] = {
1248212,
},
["Ligessang"] = {
1248214,
},
["Ensemble : voiles de vol de la sentinelle creuse"] = {
1248215,
},
["[DNT]Littler machine on"] = {
1248216,
},
["Ensemble : gangrecouverture cruelle du molosse embrasé"] = {
1248220,
},
["Ensemble : plumes de la mère aigle"] = {
1248221,
},
["Soutien offensif"] = {
1248222,
1248731,
},
["Ensemble : capes runiques irréprochables du tisse-sort"] = {
1248223,
},
["Ensemble : linceuls du héraut de minuit"] = {
1248224,
},
["Ensemble : brillance éphémère d’augure"] = {
1248225,
},
["Ensemble : brise des tempêtes abattues"] = {
1248226,
},
["Invocation d’Astre"] = {
1248227,
1248732,
},
["Ensemble : capes dorées du bataillon lumineux"] = {
1248228,
},
["Ensemble : souvenirs d’une étoile mourante"] = {
1248230,
},
["Ensemble : capes de l’éclipse soudaine"] = {
1248231,
},
["Ensemble : châles de la fureur canalisée"] = {
1248232,
},
["Ensemble : folie panoptique de l’inquisitrice"] = {
1248233,
},
["Ensemble : capes de l’arme vivante"] = {
1248234,
},
["Grande tenue d’arpenteur du Vide"] = {
1248235,
},
["Colère de la lieuse d’âme"] = {
1248236,
},
["Récupérer un brasero tauren suspendu"] = {
1248238,
},
["Quest Push"] = {
1248241,
1248242,
1248245,
1248246,
1248247,
1248248,
1248249,
1248250,
1248251,
1248252,
1248253,
1248254,
},
["Aggro proche"] = {
1248258,
},
["[DNT] House Denied from Tocho - 01"] = {
1248265,
},
["[DNT] House Denied from Tocho - 02"] = {
1248266,
},
["[DNT] House Denied from Tocho - 03"] = {
1248267,
},
["[DNT] Housing - Tutorials - House Hunting Time Out Convo - Tocho - 01 - Guardian"] = {
1248275,
},
["[DNT] House Hunting Time Out - 01"] = {
1248279,
},
["[DNT] House Hunting Time Out - 02"] = {
1248280,
},
["[DNT] Housing - Tutorials - Clear Auras"] = {
1248284,
},
["[DNT] Brightthorn Entrance"] = {
1248285,
},
["Mettre le cap sur Lune-d’Argent"] = {
1248297,
},
["[DNT] House Purchased"] = {
1248306,
1265354,
},
["Corne-cime kalu’ak"] = {
1248309,
},
["Ensemble : vêture de prophétie détachée"] = {
1248310,
},
["Ensemble : atours de lame détachée"] = {
1248311,
},
["Ensemble : équipement de frappe détachée"] = {
1248312,
},
["Ensemble : plaques intégrales de capitaine détaché"] = {
1248313,
},
["Toucher inhibiteur"] = {
1248319,
1248323,
1248333,
},
["Ethereal Chest (DNT)"] = {
1248326,
},
["Récupérer un planétaire de la Moisson noire"] = {
1248330,
},
["Rayons de prison"] = {
1248332,
},
["Loom'ithar[DNT]"] = {
1248336,
},
["Distributeur automatique de bomballes endommagé"] = {
1248340,
},
["Vol de l’aigle"] = {
1248341,
1248376,
},
["Pitched (DNT)"] = {
1248342,
},
["Landed (DNT)"] = {
1248346,
},
["[DNT] AICast - Killer Heckle"] = {
1248375,
},
["[DNT] Heckler Cosmetic"] = {
1248404,
},
["Hex Guard Cosmetic - Tiki  Mask 03"] = {
1248407,
},
["[DNT] Heckle Death"] = {
1248408,
},
["Vague cosmique"] = {
1248418,
},
["[DNT] Haranir Allied Race Border"] = {
1248426,
},
["[DNT] Haranir Allied Race Border - Area Trigger"] = {
1248427,
},
["Erreur d’impression de bioimprimante tridimensionnelle"] = {
1248428,
1248429,
},
["Dispositif de fusées bioalimenté endommagé"] = {
1248431,
},
["Toucher des arcanes"] = {
1248435,
1248447,
},
["[DNT] 11.2 Raid - Manaforge - Electric Pipe - Sound Squisher"] = {
1248441,
},
["Récupérer un bougeoir à fumée"] = {
1248448,
},
["Aura de paix"] = {
1248451,
1248452,
1250812,
},
["[DNT] Cancel Weapon Visuals"] = {
1248454,
},
["Puissance réciproque"] = {
1248457,
},
["Surcharge stellaire"] = {
1248479,
},
["[DNT] Moldering Fighter Emerge"] = {
1248487,
},
["[DNT] Terrified Spectator Flees"] = {
1248488,
1248489,
},
["Parchemin du temple de Zin-Malor"] = {
1248495,
},
["Faire signe à Astre"] = {
1248496,
},
["[DNT]Tank Teleport"] = {
1248499,
1248502,
1248506,
},
["Poison du maître oublié"] = {
1248501,
1248517,
1249934,
},
["[DNT] Shotgun Visual"] = {
1248503,
},
["Lueur d’arme"] = {
1248504,
1248653,
},
["Sac sans fond d’entropie"] = {
1248507,
},
["RPE Intro Scene Done (DNT)"] = {
1248512,
},
["Grappin arrache-ciel"] = {
1248513,
},
["Titre des célébrations de bronze : féru ou férue de Khaz Algar"] = {
1248520,
},
["Lancer de torche du solstice d’été"] = {
1248524,
},
["[DNT] Cancel Weapon Auras"] = {
1248563,
},
["Aucun témoin"] = {
1248595,
1249946,
},
["[DNT] Spores"] = {
1248596,
},
["Ping des personnages gardiens"] = {
1248598,
1249172,
1258567,
1265597,
},
["[DNT] Spore Fog"] = {
1248600,
},
["Aucun témoin (proc)"] = {
1248601,
},
["Broyage d’herbes du marais"] = {
1248608,
1248609,
1281519,
1281520,
},
["Projecteur de Vide ren’dorei"] = {
1248610,
},
["Réverbère ren’dorei"] = {
1248611,
},
["Cristal chargé d’éther ambiant"] = {
1248612,
},
["Mire-étoiles ren’dorei"] = {
1248613,
},
["Petite lampe de Telogrus"] = {
1248614,
},
["Prototype de fabrication ren’dorei"] = {
1248615,
},
["Orbe de distorsion ren’dorei"] = {
1248616,
},
["Fût ren’dorei robuste"] = {
1248619,
},
["Banc de repos en bronze"] = {
1248620,
},
["Tome flottant touché par le Vide"] = {
1248621,
},
["Étagère simple sin’dorei"] = {
1248622,
},
["Calame de composition animée"] = {
1248623,
},
["Parchemin sin’dorei ouvert"] = {
1248624,
},
["Livre doré des Chants éternels"] = {
1248625,
},
["Plume de phénix sin’dorei"] = {
1248626,
},
["Étagères murales simples"] = {
1248627,
},
["Parchemin sauvage suspendu"] = {
1248628,
},
["Panneau d’Harandar"] = {
1248630,
},
["Superbe bibliothèque monumentale"] = {
1248631,
},
["[DNT] M'arla - Abandon"] = {
1248639,
},
["Catapult - Load (DNT)"] = {
1248641,
1248649,
1248657,
},
["Relic 07 - Back to your Body [DNT]"] = {
1248643,
},
["En l’honneur de la flamme"] = {
1248648,
},
["Assemblage de coiffe"] = {
1248651,
},
["[DNT] Sheathing/Unsheathing Test"] = {
1248658,
},
["Équipement de chasse aux fantômes"] = {
1248660,
1263310,
},
["File d’attente d’incantation : Inexorable"] = {
1248662,
},
["Exosquelette cosmique"] = {
1248666,
1248667,
1265844,
},
["Placement de rune"] = {
1248670,
},
["Verser la mixture du rituel de la mort"] = {
1248677,
1248678,
1248679,
1249487,
1249488,
1249489,
1249490,
1249491,
1249492,
1249493,
1249494,
1249495,
1281538,
1281539,
1281541,
1281568,
1281569,
1281570,
1281575,
1281576,
1281577,
},
["Protection accélérante"] = {
1248689,
1271317,
},
["Commandement despotique"] = {
1248697,
1260808,
1260823,
1260835,
},
["Protection spirituelle"] = {
1248702,
1305071,
},
["Talon brûleciel"] = {
1248704,
1248705,
1248712,
},
["Mâchoires sangsues"] = {
1248706,
1248708,
},
["Vin en main"] = {
1248707,
},
["Flammes divines"] = {
1248716,
1316481,
1316482,
1316483,
1316484,
1316485,
},
["Vitalité cosmique"] = {
1248720,
1248725,
1248729,
1248730,
1248733,
1248744,
},
["Soleils brûlants"] = {
1248724,
1327760,
1327761,
},
["[DNT] Decimus Conversation Choice"] = {
1248727,
},
["Fragment de Lumière"] = {
1248740,
},
["Catalyseur malveillant"] = {
1248741,
1282509,
1248742,
1282516,
1282518,
1282525,
1282600,
1282624,
1282642,
1291736,
1294107,
1297226,
1297227,
1297291,
1297292,
1297294,
},
["Fragments de Lumière"] = {
1248743,
},
["Poings fracassants"] = {
1248747,
},
["Dérive cyclonique"] = {
1248749,
},
["Tas de chrono-requêtes"] = {
1248769,
},
["Frappe lancinante"] = {
1248774,
1248775,
},
["[DNT] Housing Tutorial Tidy Alliance Cred"] = {
1248780,
},
["Convo Trigger (DNT)"] = {
1248782,
},
["[DNT] Housing Tutorial Remove Junk Cred"] = {
1248783,
},
["[DNT] Housing Tutorial Tidy Complete Cred"] = {
1248788,
},
["[DNT]Tazavesh Scenario Complete Check Aura"] = {
1248789,
},
["Complete Event [DNT]"] = {
1248790,
},
["Complete Event in Favor of N [DNT]"] = {
1248791,
},
["Complete Event in Favor of J [DNT]"] = {
1248792,
},
["Élimination des témoins"] = {
1248793,
},
["Personal Phase - Aura [DNT]"] = {
1248794,
},
["Éclat d’arcanocristal radical"] = {
1248795,
},
["Rédhibitoire"] = {
1248798,
},
["[DNT] Flag Decor Tutorial Quests"] = {
1248801,
},
["Push Loot - Ethereal Energy Item [DNT]"] = {
1248804,
},
["[DNT] Container 2 Filled"] = {
1248810,
},
["[DNT] Container 3 Filled"] = {
1248811,
},
["12.0 Delves - DevouringHost01 - V01 - Injured Soldier: Leave (Hufton)"] = {
1248814,
},
["Écho du Vide forgé"] = {
1248816,
},
["{DNT} Teleport to Magni"] = {
1248821,
},
["Poings de jadefeu"] = {
1248823,
},
["[DNT] Research Count"] = {
1248824,
},
["Rythme aérien"] = {
1248833,
1248835,
},
["Saut de l’ouragan"] = {
1248837,
},
["[DNT] Place Decor"] = {
1248841,
},
["[DNT] Bonfire - IR"] = {
1248850,
},
["[DNT] Bonfire - Quests"] = {
1248852,
},
["[DNT] Bonfire - Demons"] = {
1248854,
},
["[DNT] Bonfire - Power"] = {
1248855,
},
["Malédiction d’Ouroboros"] = {
1248856,
1248858,
1248859,
1248860,
1248903,
1295825,
1295836,
1295843,
1305627,
1305628,
1305629,
1315060,
1315159,
},
["Décomposition spectrale"] = {
1248857,
1253779,
1266723,
},
["Mantelet d’étoiles"] = {
1248861,
1248862,
1248864,
1248866,
1248907,
1255768,
1255771,
1255772,
1255773,
1255774,
1266529,
1266530,
1266531,
},
["Réceptacle gorgé de trépas"] = {
1248863,
1248879,
1252864,
},
["Édit du sanctum"] = {
1248867,
1248868,
1248869,
1248870,
1248911,
1265593,
1265780,
1265915,
1265916,
1265919,
},
["Kriss entropique du Néant"] = {
1248871,
1248872,
1248873,
1248874,
1248915,
1266072,
1266077,
1266078,
},
["Lance fielleuse corrosive"] = {
1248875,
1248876,
1248877,
1248878,
1248919,
1295761,
1295762,
1305083,
1305642,
1305643,
1305644,
1315061,
1315162,
},
["Marée de néant immobile"] = {
1248880,
1248881,
1248882,
1248883,
1248923,
1256628,
1266533,
1266534,
1266535,
1279997,
1315480,
1315481,
1315482,
1315483,
},
["Mandat de mort sacrée"] = {
1248884,
1248885,
1248886,
1248887,
1248927,
1261324,
1261341,
1262359,
1262364,
1262365,
},
["Couronne d’ébène de subjugation"] = {
1248888,
1248889,
1248890,
1248891,
1248931,
1261040,
1262376,
1262377,
1262378,
},
["Faveur de Dundun"] = {
1248892,
1248893,
1248894,
1248895,
1248935,
1289519,
1296018,
1296019,
1296039,
1296041,
1296043,
1305673,
1305674,
1305675,
1315063,
1315183,
},
["Capturêve briseur d’âme"] = {
1248896,
1248897,
1248898,
1248899,
1248939,
1296121,
1305682,
1305683,
1305684,
1315064,
1315185,
},
["Summon Interrupt Bot (DNT)"] = {
1248949,
1248953,
1249192,
},
["Morsure de floraison"] = {
1248950,
},
["[DNT] Eternus Advances the Timeline"] = {
1248960,
},
["[DNT] Delve Entrance Clickable"] = {
1248964,
},
["Loot + Event [DNT]"] = {
1248966,
},
["Pièce porte-bonheur"] = {
1248970,
1248971,
},
["Nettoyage des rues de Dalaran"] = {
1248972,
},
["Éclat du Vide"] = {
1248973,
},
["Dissipation absolue"] = {
1248975,
},
["[DNT] Test Interact Aura"] = {
1248978,
},
["Épanouissement floral"] = {
1248982,
1260797,
},
["Travail ininterrompu"] = {
1248984,
},
["Floraison sauvage"] = {
1248987,
1249134,
1249140,
1249142,
1249143,
1249145,
1249146,
1249147,
},
["Ensemble : costume du culte du Crépuscule très usé"] = {
1248993,
},
["[dnt] A Voice Inside: Voidcaster Ping"] = {
1248997,
},
["Baguette de format compact"] = {
1248999,
},
["Flamboiement de la flore"] = {
1249002,
1260785,
},
["Choc interruptible"] = {
1249013,
1249021,
},
["Marche éclipsante"] = {
1249014,
1249020,
1249027,
1249043,
1252875,
1261560,
},
["Frappes élémentaires"] = {
1249016,
1249099,
1249161,
1249170,
},
["Braillement effroyable"] = {
1249017,
1255156,
1265940,
},
["Petite boule de rage"] = {
1249018,
},
["Ménestrel de fête"] = {
1249023,
},
["Trait de floraison"] = {
1249025,
1255324,
1260795,
},
["Interrupt Check (DNT)"] = {
1249028,
},
["[DNT] Marker: Spawned Version of Creature"] = {
1249030,
},
["Barrière de floraison"] = {
1249031,
1260796,
},
["[DNT] Skyriding Area Trigger"] = {
1249038,
},
["Reset Interrupt (DNT)"] = {
1249042,
},
["Chanter « Coup à gauche »"] = {
1249045,
1331083,
},
["Chanter « Coup à droite »"] = {
1249049,
1331084,
},
["Force Spawn [DNT]"] = {
1249050,
},
["Ping Eagles [DNT]"] = {
1249076,
1276790,
},
["Ping Spiders [DNT]"] = {
1249080,
},
["Récupérer une réplique de forge maudite des nathrezims"] = {
1249083,
},
["Récupérer une réplique de la forge d’Odyn"] = {
1249084,
},
["Récupérer un repose-glaive illidari"] = {
1249085,
},
["Récupérer un brasero du Séjour céleste"] = {
1249086,
},
["Récupérer une table de guerre du Séjour céleste"] = {
1249087,
},
["Récupérer une bannière illidari"] = {
1249088,
},
["Récupérer un crâne-sentinelle illidari"] = {
1249089,
},
["Récupérer une bannière valarjar"] = {
1249090,
},
["Récupérer un baril de fête valarjar"] = {
1249091,
},
["Récupérer un mur protecteur valarjar"] = {
1249092,
},
["Lancers de pièces prédestinées"] = {
1249093,
},
["[dnt] 12.0 Z4 - Local 07 - Q02 - Quest Summons Pulse"] = {
1249096,
},
["[dnt] 12.0 Z4 - Local 07 - Q02 - Corpse Return Void Missiles"] = {
1249097,
},
["Libérer Umbric"] = {
1249098,
},
["[DNT] Summon Zul'jarra"] = {
1249101,
1249151,
1268708,
},
["Électrisation !"] = {
1249104,
},
["Make Interactible - Targeted"] = {
1249109,
},
["Recevoir les bandelettes"] = {
1249111,
},
["Reset RPE Cutscene (DNT)"] = {
1249117,
},
["[DNT] Taxi"] = {
1249120,
},
["[DNT] Channel Fel Energy"] = {
1249121,
},
["[DNT] Marker: Geoffrey at the Inn"] = {
1249125,
},
["Mana Wyrm Name Override [DNT]"] = {
1249129,
},
["Ping Zul’jarra"] = {
1249131,
},
["Retrait du heaume de Nanéa"] = {
1249132,
},
["[DNT] Turn Snapdragons"] = {
1249137,
},
["Aura Bombe fumigène (arène)"] = {
1249139,
},
["Canalisation : Focalisateur du Vide sur soi"] = {
1249153,
},
["Canalisation de rayon vers tellurisme"] = {
1249158,
},
["Sourde oreille"] = {
1249162,
},
["[DNT] Summon Om'taha for Bark"] = {
1249163,
1249164,
},
["{DNT} Teleport to Coreway"] = {
1249166,
1257533,
},
["Activation de Nalorakk"] = {
1249177,
},
["Parchemin de pouvoir"] = {
1249178,
},
["Ronce luméclat"] = {
1249179,
},
["[DNT] Dummy Ping - Eagles"] = {
1249180,
},
["[DNT] Manaforge Vandals Rewards Renown Unlock"] = {
1249181,
},
["Boss Death Cosmetic"] = {
1249182,
1249184,
},
["Pactisation"] = {
1249185,
},
["[DNT] Snow Storm"] = {
1249187,
},
["{DNT} Teleport to Meadery"] = {
1249188,
},
["Bourse débordante"] = {
1249190,
},
["Destin délivré"] = {
1249194,
},
["Echo Death Cosmetic"] = {
1249199,
1249200,
},
["Réjouissances exceptionnelles"] = {
1249201,
1249202,
},
["Ruée vers l’inévitable"] = {
1249204,
1249208,
},
["{DNT} Teleport to Taelloch"] = {
1249205,
},
["Grognement discordant"] = {
1249207,
1255164,
},
["[DNT] Timewarped Obelisk Despawn Visual"] = {
1249210,
},
["Destin lié"] = {
1249215,
},
["Récupérer une carte de reconnaissance du Marteau gangrené"] = {
1249218,
},
["Espoir retrouvé"] = {
1249220,
},
["Submerge (DNT)"] = {
1249222,
},
["Entaille empalante"] = {
1249223,
},
["Dirt Credit [DNT]"] = {
1249224,
},
["Récupérer un encensoir de protecteur"] = {
1249225,
},
["Récupérer un râtelier d’armes dracthyr"] = {
1249226,
},
["Récupérer un tapis élégant d’évocation"] = {
1249227,
},
["Récupérer une bannière de croissance d’opale"] = {
1249228,
},
["Récupérer une table d’artisanat draconique"] = {
1249229,
},
["Récupérer un perchoir des coursiers du vent"] = {
1249231,
},
["Récupérer un râtelier de lances du Séjour céleste"] = {
1249232,
},
["Récupérer un miroir sur pied elfe"] = {
1249242,
},
["Récupérer une statue sin’dorei révérencieuse"] = {
1249243,
},
["[DNT] Cloak Currency"] = {
1249244,
1249245,
},
["Sombre soulèvement"] = {
1249251,
1259900,
1259903,
},
["[DNT] Lightbloom Critter"] = {
1249253,
},
["Cosmetic - SitGround and Eat Breakable (Eagle Egg, Right Hand)"] = {
1249254,
},
["Dundun"] = {
1249256,
1298951,
1299672,
},
["Brèche du Vide"] = {
1249257,
1253798,
1253838,
},
["Projectiles des arcanes surpuissants"] = {
1249258,
},
["Soutien d’Hash’ey"] = {
1249259,
1249260,
},
["Effondrement ombreux"] = {
1249261,
1249262,
1249265,
1249266,
1249309,
1249716,
1257697,
1260203,
1260206,
1265398,
},
["12.0 Delves - DevouringHost01 - V03 - Portal Stone: Spawn Spell (Hufton)"] = {
1249263,
1259189,
},
["Scour Thy Soul"] = {
1249268,
1332952,
1332954,
},
["Culpabilité"] = {
1249270,
1316458,
1316459,
1316460,
},
["Destructive Technique"] = {
1249278,
1332605,
},
["Jusqu’à l’os"] = {
1249279,
1327339,
},
["Manœuvre d’adieu"] = {
1249281,
1326511,
1326512,
1326529,
},
["Chirurgie infernale"] = {
1249282,
1326743,
},
["Balle d’argent"] = {
1249284,
1326939,
1326942,
},
["Stygian Fireworks"] = {
1249285,
1332903,
},
["Sciage"] = {
1249286,
1326953,
},
["Lien funeste"] = {
1249287,
1329461,
1329466,
1329490,
1329491,
},
["Danse avec le diable"] = {
1249288,
1332628,
1332630,
1332631,
1332640,
},
["Attribut de marche"] = {
1249321,
1284667,
},
["[DNT] Check Armor"] = {
1249328,
1249329,
1249330,
},
["Maximum de points de vie"] = {
1249331,
1249398,
1249399,
1249400,
1249401,
1249402,
1249403,
1249404,
1249405,
1249406,
},
["Maximum d’énergie"] = {
1249332,
1249339,
1249340,
1249341,
1249342,
1249343,
1249344,
1249345,
1249347,
1249348,
},
["{DNT} Teleport to Bronzebeards"] = {
1249335,
},
["Coup de poignard"] = {
1249336,
},
["[DNT] Kill Credit: Loa Open Arena Door"] = {
1249337,
},
["Essence Siphon"] = {
1249346,
},
["Maximum de concentration"] = {
1249349,
1249350,
1249351,
1249352,
1249353,
},
["Chances de coup critique"] = {
1249359,
1249407,
1249408,
1249409,
1249410,
1249568,
},
["Démon appelé"] = {
1249362,
1249366,
},
["Fatigue consécutive à l’entraînement"] = {
1249363,
},
["Stay Awhile Push [DNT]"] = {
1249364,
},
["Fin d’Argus"] = {
1249365,
1287397,
},
["Récupérer une réplique du tome des secrets gangrenés"] = {
1249367,
},
["[DNT] Mor'duun Cosmetic Aura"] = {
1249368,
},
["Brûlure du soleil"] = {
1249369,
},
["Sel et soufre"] = {
1249370,
1327008,
},
["Mines araignées"] = {
1249371,
1327024,
},
["Saluer l’avant-garde"] = {
1249375,
},
["Maléfice de bruyère"] = {
1249378,
1328400,
1328403,
1328405,
1328413,
1328436,
1328443,
1328444,
},
["Épines agonisantes"] = {
1249379,
1329613,
},
["Nocturne"] = {
1249383,
1329626,
1329629,
1329637,
1329642,
1329643,
1329646,
1329657,
1329660,
},
["Crapauds boursouflés"] = {
1249386,
1329184,
1329194,
1329195,
1329198,
1329201,
1329329,
},
["Phalènes lunaires"] = {
1249388,
1316399,
1332253,
1332257,
1332258,
},
["Présage nocturne"] = {
1249389,
1316428,
1316429,
1328480,
1328500,
},
["Bénédictions de croisade"] = {
1249392,
},
["Reliquaire sanguin"] = {
1249393,
},
["Boîte à secret du héraut"] = {
1249394,
},
["[DNT] Skip Credit"] = {
1249397,
1278088,
},
["Dégâts critiques"] = {
1249411,
1249412,
1249413,
1249414,
1249415,
1249416,
1249569,
1331373,
},
["Chances de parade"] = {
1249417,
1249418,
1249419,
1249420,
1249421,
1249570,
},
["Poisson oraculaire"] = {
1249426,
},
["Harpe de Satyre"] = {
1249427,
},
["Feuille de l’Arbre-Monde"] = {
1249428,
},
["Familier de la mégère"] = {
1249429,
},
["Pousse de géant"] = {
1249431,
1332124,
},
["Foulée légère"] = {
1249434,
1249435,
},
["Nova d’éclat stellaire"] = {
1249454,
1251619,
1251627,
},
["Éclat stellaire"] = {
1249455,
1249456,
1254379,
1254382,
1254385,
},
["Rêverie de fleur-fantôme"] = {
1249460,
},
["Create Translocator [DNT]"] = {
1249461,
},
["Négociation : cartel Zo"] = {
1249462,
1249463,
1291477,
},
["Négociation : cartel Ba"] = {
1249465,
1249466,
1291474,
},
["Négociation : cartel Om"] = {
1249467,
1249468,
1291475,
},
["Glamour enjoué : Éthérien"] = {
1249469,
},
["Boîte morte de Zo"] = {
1249470,
},
["Boîte morte de Ba"] = {
1249471,
},
["Boîte morte d’Om"] = {
1249472,
},
["Transmorphoseur du cartel"] = {
1249473,
},
["Piqué de charognard"] = {
1249477,
1249478,
1249479,
1249481,
1249638,
1249669,
1249781,
1256387,
1286491,
},
["[DNT] Polygon Area Trigger"] = {
1249483,
},
["Souvenir de feu"] = {
1249484,
},
["Sur les traces d’Awe’ohna"] = {
1249499,
},
["{DNT} Teleport to Halls of Awakening"] = {
1249527,
},
["Outils de travail"] = {
1249528,
1251603,
},
["Assaut enflammé"] = {
1249530,
},
["{DNT} Teleport to Dawntower"] = {
1249533,
},
["{DNT} Teleport to Memorial"] = {
1249535,
},
["[DNT] Waves On"] = {
1249537,
1301745,
},
["Parchemin des éléments"] = {
1249538,
},
["Parchemin de fluidité"] = {
1249541,
},
["Garde renforcée"] = {
1249547,
1249548,
1249549,
1249551,
1319337,
},
["Barrière améliorée"] = {
1249552,
1249553,
1249554,
1249555,
},
["Charge d’esquive"] = {
1249556,
1249557,
1249559,
},
["Points de vie"] = {
1249560,
1285022,
},
["Charges d’esquive"] = {
1249571,
},
["{DNT} Teleport to Ship"] = {
1249577,
},
["12.0 Delves - TwilightsBlade02 - V01 - Wall Spears: Ping (Hufton)"] = {
1249581,
},
["[DNT] Spell Ping"] = {
1249589,
1249597,
1249600,
1249767,
1249768,
},
["Relic 07 - \"Sky's Hope\" - Abandon Quest [DNT]"] = {
1249596,
},
["[DNT] Cosmetic AreaTrigger"] = {
1249598,
},
["Prey Killed Cleanup [DNT]"] = {
1249605,
},
["Ensemble : collection d’hiver de noble"] = {
1249608,
},
["Toucher du lac Elrendar"] = {
1249610,
},
["Ensemble : collection d’hiver de marin"] = {
1249611,
},
["Ensemble : collection d’hiver drustvari"] = {
1249614,
},
["Relic 07 - Awe'ohna's Flight Path Completed [DNT]"] = {
1249616,
},
["Sable déchaîné"] = {
1249621,
},
["Ensemble : collection d’hiver touchée par le Vide"] = {
1249622,
},
["{DNT} Teleport to Orweyna"] = {
1249624,
},
["Zénith"] = {
1249625,
},
["{DNT} Teleport to Weaver"] = {
1249628,
},
["{DNT} Teleport to Overlook"] = {
1249636,
},
["Batterie de mana"] = {
1249639,
1257124,
},
["Scission de vacuité"] = {
1249645,
1282745,
},
["Invocation de Cérul"] = {
1249647,
},
["Faveur de reshii"] = {
1249651,
},
["Taillade de vacuité"] = {
1249652,
},
["Récupérer un sac de fournitures amani"] = {
1249653,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Crafting_Tool03.m2"] = {
1249654,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Storage_Barrel01.m2"] = {
1249655,
},
["Récupérer un tonneau fongicien"] = {
1249656,
},
["Claquement de queue"] = {
1249657,
},
["Communion avec le feu"] = {
1249668,
},
["[DNT] Test Sound Lightbloom Bolt Stereo"] = {
1249672,
},
["[DNT] Test Sound Lightbloom Bolt"] = {
1249673,
1249677,
1249683,
},
["[DNT] Ping Other Fence Posts"] = {
1249676,
},
["[DNT] Bright trigger"] = {
1249678,
},
["Venin du ressac"] = {
1249684,
},
["Toile conique"] = {
1249685,
1288955,
},
["[DNT] Free Animal"] = {
1249687,
},
["Tisseuse adorable"] = {
1249688,
},
["[DNT] Fire Beam End"] = {
1249692,
},
["{DNT} Teleport to Edicts"] = {
1249693,
},
["12.0 Delves - TwilightsBlade02 - V01 - Summoner: Spawn Spel, Smalll (Hufton)"] = {
1249694,
},
["Recevoir des fibres"] = {
1249703,
},
["[DNT] Test Sound Lightbloom Channel Omni"] = {
1249704,
},
["[DNT] Dead Shredclaw"] = {
1249710,
},
["Éternia"] = {
1249715,
},
["[DNT] Test Sound Lightbloom Nova Heavy"] = {
1249717,
},
["[DNT] Test Sound Lightbloom Channel Beam"] = {
1249719,
},
["Relic 07 - Blessing Ceremony Witnessed - Kill Credit with Label to Player Only [DNT]"] = {
1249720,
},
["[DNT] Leash Beam"] = {
1249726,
1249729,
1250099,
1250101,
},
["Relic 07 - Sky's Hope Interact Controller [DNT]"] = {
1249727,
},
["[DNT] Test Sound Lightbloom State Large Stereo"] = {
1249732,
},
["[DNT] Test Sound Lightbloom State Large"] = {
1249733,
},
["Insigne de l’armée de la Lumière"] = {
1249734,
},
["Vacillement"] = {
1249735,
},
["Insigne du Déclin de la Légion"] = {
1249740,
},
["Plumes imprégnées"] = {
1249741,
1267007,
1283587,
},
["Flammes de minuit"] = {
1249748,
1250071,
},
["En attente d’énergie"] = {
1249752,
},
["Frappes combo : Coup de pied du soleil levant"] = {
1249753,
},
["Frappes combo : Coup tournoyant de la grue"] = {
1249754,
},
["Frappes combo : Paume du tigre"] = {
1249756,
},
["Frappes combo : Frappe du voile noir"] = {
1249757,
},
["Frappes combo : Poings de fureur"] = {
1249758,
},
["Frappes combo : Vents tranchants"] = {
1249759,
},
["Personal Phase - Spawn Boss [DNT]"] = {
1249760,
1281522,
},
["Frappes combo : Tempête, Terre et Feu"] = {
1249762,
},
["Frappes combo : Piétinement culminant"] = {
1249763,
},
["Frappes combo : Éclair de jade crépitant"] = {
1249764,
},
["Frappes combo : Coup de poing du dragon tourbillonnant"] = {
1249765,
},
["Frappes combo : Frappe du seigneur des Vents"] = {
1249766,
},
["[DNT] Marker: Villager No Interactions"] = {
1249773,
},
["[DNT] Icy Death"] = {
1249776,
},
["{DNT} Play Movie"] = {
1249777,
1249785,
1249913,
1255787,
1255788,
1268906,
1283049,
},
["{DNT} Teleport to Battle"] = {
1249780,
},
["Flèche verdoyante"] = {
1249782,
},
["[DNT] Test Sound Lightbloom State Medium"] = {
1249783,
},
["[DNT] Test Sound Lightbloom State Small"] = {
1249788,
},
["Frappes combo : Canalisation astrale"] = {
1249790,
},
["Frappes combo : Toucher mortel"] = {
1249791,
},
["12.0 Delves - TwilightsBlade02 - V01 - Spear Trap: Closed (Hufton)"] = {
1249794,
},
["Toile bombée"] = {
1249795,
1288947,
},
["Ciel brisé"] = {
1249796,
1249797,
},
["Fil tranchant"] = {
1249802,
},
["{DNT} Teleport to Undermine"] = {
1249807,
},
["[DNT] Summon Own Spirit"] = {
1249808,
},
["Il faut finir le boulot"] = {
1249809,
1249810,
},
["Brigade sucre d’orge"] = {
1249811,
1330937,
},
["Rite de chasse"] = {
1249812,
},
["Briguer la brigade"] = {
1249813,
1330988,
},
["Entrée de Taz’Rah"] = {
1249814,
1249835,
1249992,
},
["Éclaboussures corrosives"] = {
1249820,
},
["Offrir un présent"] = {
1249821,
},
["Distribution de présents dans le quartier"] = {
1249826,
},
["Elemental Arcane Shader - Visual - KM"] = {
1249827,
1249830,
},
["Spirale d’obsidienne"] = {
1249832,
1249833,
},
["Récupérer une plaque de rue du cap Fondateur"] = {
1249842,
},
["Récupérer un panneau de signalisation du cap Fondateur"] = {
1249843,
},
["Récupérer un brasero de dévastation"] = {
1249844,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever (Hufton)"] = {
1249848,
},
["12.0 Delves - TwilightsBlade02 - V01 - Wall Spears: Blocking Volume (Hufton)"] = {
1249853,
},
["Valeera Test Add Rep"] = {
1249855,
},
["[DNT] Arcane Charge Pickup"] = {
1249856,
},
["Vackpack [DNT]"] = {
1249861,
},
["Bénédiction des Rutaani"] = {
1249895,
},
["Bénédiction des fongiciens"] = {
1249896,
},
["[DNT] Apply Area Triggers"] = {
1249909,
},
["[DNT] Arcane Deposit Trigger"] = {
1249910,
1255529,
},
["[DNT] Void Deposit Trigger"] = {
1249911,
},
["[DNT] Arcane Dunk Charge"] = {
1249928,
},
["Balai de livraison"] = {
1249929,
},
["[DNT] Arcane Dunk Charge - Ping"] = {
1249935,
},
["[DNT] Void Dunk Charge - Ping"] = {
1249936,
},
["[DNT] Torch Visual"] = {
1249938,
},
["Relic 07 - Spoke with Tarati & Thornhat - Kill Credit with Label to Player Only [DNT]"] = {
1249939,
},
["Moisson vampirique"] = {
1249953,
1249956,
1250821,
1285815,
1285818,
1285821,
1285825,
1290656,
1302591,
1302596,
},
["Orbe de moisson"] = {
1249969,
1302595,
},
["{DNT} Teleport to Taz'avesh"] = {
1249970,
},
["Collecte de charge arcanique"] = {
1249971,
},
["Feux d’artifice du solstice d’été"] = {
1249972,
1250275,
1250300,
1250302,
1250304,
1250306,
1250308,
1252589,
1252591,
1252594,
1252596,
1252598,
1252600,
1252904,
1253968,
1254036,
1254143,
1254145,
1254147,
1254149,
1254151,
1254153,
1254155,
1254157,
1254160,
1254173,
1254177,
1254184,
1257333,
1258113,
1258188,
},
["[DNT] Midsummer Presence"] = {
1249973,
1250276,
1250301,
1250303,
1250305,
1250307,
1250309,
1252590,
1252592,
1252595,
1252597,
1252599,
1252601,
1252905,
1253969,
1254037,
1254144,
1254146,
1254148,
1254150,
1254152,
1254154,
1254156,
1254158,
1254161,
1254174,
1254178,
1254185,
1257336,
1258114,
1258189,
1258227,
1258228,
},
["Servir des rations"] = {
1249974,
},
["Revitalisation vampirique"] = {
1249975,
1302599,
},
["Teleport to Docks Start[DNT]"] = {
1249976,
1290057,
},
["[DNT] Area Denial Cosmetic"] = {
1249984,
},
["[DNT] Dunk Charge - Despawn Anomalies"] = {
1249987,
},
["{DNT} Teleport to K'aresh overlook"] = {
1249988,
},
["{DNT} Teleport to Eco-Dome Primus"] = {
1249994,
},
["Frappe plaie-des-ombres"] = {
1249996,
1259220,
},
["Aura des points de Remix"] = {
1250003,
},
["{DNT} Teleport to Oasis"] = {
1250005,
},
["Difficulty Debugger (DNT)"] = {
1250006,
1250038,
1250039,
},
["Brise-esprit"] = {
1250010,
1250992,
1251023,
1251024,
1253765,
1253767,
},
["Garde de carapace"] = {
1250021,
},
["Tempête tournoyante"] = {
1250024,
},
["{DNT} Teleport to Shadow Point"] = {
1250025,
},
["Drink Wine [DNT]"] = {
1250028,
},
["Temps restant pour la réanimation"] = {
1250031,
},
["[DNT] Dummy Ping - Ogre"] = {
1250035,
},
["Frappe inspirante"] = {
1250036,
},
["Trousse médicale"] = {
1250037,
},
["Combo harmonique"] = {
1250041,
},
["Technique échoïque"] = {
1250042,
},
["Broom Ride [DNT]"] = {
1250057,
},
["Attraper un fantôme"] = {
1250058,
},
["[DNT] Grant Kill Credit in Radius: Good Neighbor [1]"] = {
1250066,
},
["Fantômes attrapés"] = {
1250072,
},
["[DNT] Remove 1 stack, add to tank"] = {
1250073,
},
["Prey Torment Clone Visuals [DNT]"] = {
1250076,
},
["[DNT] Boss 4 FX Stalker Cosmetics"] = {
1250080,
},
["(DNT) Teleport to Dalaran"] = {
1250082,
},
["Ensemble : costume sylvestre du village"] = {
1250083,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_Lantern01.m2"] = {
1250086,
},
["Récupérer un accueil doré sin’dorei"] = {
1250092,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_Lantern01_Unlit.m2"] = {
1250093,
},
["Protection d’âme"] = {
1250096,
},
["[DNT] Skybox Test"] = {
1250097,
},
["[DNT] Rare FX"] = {
1250107,
},
["[DNT] Decor Tutorial Choice"] = {
1250108,
},
["Ensemble : costume balnéaire du village"] = {
1250109,
},
["Ensemble : costume champêtre du village"] = {
1250112,
},
["Ensemble : costume citadin du village"] = {
1250113,
},
["[DNT] Decor Player Choice"] = {
1250119,
},
["[DNT] Choose Decor Tutorials"] = {
1250122,
},
["[DNT] Choose Skip Tutorials"] = {
1250123,
},
["[DNT] Open Decor Player Choice"] = {
1250125,
},
["[DNT] Missile From Dead Animal"] = {
1250139,
1250140,
1253554,
},
["Empoisonnement secondaire"] = {
1250141,
1250216,
},
["Vapeurs de fiole cramoisie"] = {
1250162,
1250166,
1250741,
1250822,
1289679,
1289684,
1289726,
},
["11.2 K'aresh - Devourer Attack - 3 - Boss - Harvester - COSMETIC [DNT]"] = {
1250165,
},
["[DNT]Energize Binder"] = {
1250174,
},
["[DNT]Energize Binder start"] = {
1250176,
},
["[DNT]Energize Binder Whole"] = {
1250177,
},
["Agilité sans retenue"] = {
1250187,
},
["Courroux ancestral"] = {
1250190,
},
["Wine Tray [DNT]"] = {
1250192,
},
["Rejeton terratracien"] = {
1250199,
1250200,
},
["[dnt] 12.0 - Silvermoon - Jet Says A - Sig Roth B"] = {
1250202,
},
["[dnt] 12.0 - Silvermoon - Roth Says B - Sig Jet C"] = {
1250205,
},
["Tuer Bubulle"] = {
1250210,
},
["Pose de pièges"] = {
1250211,
},
["Sit + Hold Wine [DNT]"] = {
1250217,
},
["Récupérer un petit repose-pieds en bois"] = {
1250219,
},
["Récupérer un râtelier d’armes à défenses"] = {
1250220,
},
["Récupérer une baignoire d’Orgrimmar vide"] = {
1250221,
},
["Récupérer une affiche en pierre runique"] = {
1250222,
},
["Escale : plongée phasique"] = {
1250235,
1255779,
},
["Gangrerune de protection"] = {
1250244,
1250251,
1250258,
},
["Quitter la plongée phasique"] = {
1250247,
1250255,
1257664,
1257665,
},
["Anomalie du Vide"] = {
1250259,
1250523,
1251914,
1251916,
1253962,
},
["Fardeau résilient"] = {
1250270,
},
["Maîtrise des diablotins"] = {
1250280,
},
["11.2 Delves - Fungarians01 - V04 - Pickup and Carry Object: Send Event (Hufton)"] = {
1250281,
},
["[dnt] 12.0 - Silvermoon - Jet Says C - Sig Roth D"] = {
1250283,
},
["[dnt] 12.0 - Silvermoon - Roth Says D - Sig Jet E"] = {
1250284,
},
["Corne-cime résistant aux baleines"] = {
1250285,
},
["Corne-cime marche-glace"] = {
1250287,
},
["Corne-cime arpente-roche"] = {
1250288,
},
["Coffee Tray [DNT]"] = {
1250292,
},
["Occultiste"] = {
1250293,
},
["Hold Coffee [DNT]"] = {
1250294,
},
["Fleur fantôme"] = {
1250314,
},
["Conditionnement au givre"] = {
1250315,
},
["Fleur fantôme verdoyante"] = {
1250317,
},
["Volonté empoisonnée"] = {
1250318,
1250319,
},
["Récompense de régicide"] = {
1250325,
1250331,
},
["Récupérer un râtelier d’armes du pavillon du Traqueur"] = {
1250326,
},
["Récupérer une réplique du tome des anciens"] = {
1250327,
},
["Récupérer une carte de préparation de la Lame d’ébène"] = {
1250328,
},
["Récupérer un tome de la Lame d’ébène"] = {
1250329,
},
["Récupérer un plan de travail d’Achérus"] = {
1250330,
},
["Récupérer un râtelier d’armes de la Lame d’ébène"] = {
1250332,
},
["Récupérer le tableau « L’éternelle félicité de l’automne »"] = {
1250343,
},
["Récupérer le tableau « Cœur de Quel’Thalas »"] = {
1250344,
},
["Récupérer le tableau « Citadelle du Vide infini »"] = {
1250345,
},
["Récupérer le tableau « Rempart de la forêt »"] = {
1250346,
},
["Récupérer le tableau « Le sous-bois verdoyant »"] = {
1250347,
},
["Récupérer une réplique de la forge de l’âme d’Achérus"] = {
1250348,
},
["Récupérer une bannière de la Lame d’ébène"] = {
1250349,
1256817,
},
["Gisement dévasté"] = {
1250351,
},
["Récupérer une réplique de l’autel de la Chasse éternelle"] = {
1250352,
},
["Récupérer une galerie d’archerie du Sentier invisible"] = {
1250353,
},
["Récupérer une réplique des contes de la chasse"] = {
1250354,
},
["Récupérer une bannière du Sentier invisible"] = {
1250355,
},
["Riche gisement dévasté"] = {
1250356,
},
["Avulsion"] = {
1250358,
},
["Frappes ingénieuses"] = {
1250359,
},
["Ectocloquette"] = {
1250360,
},
["Clampant de soie"] = {
1250361,
},
["Crapaud sinistre"] = {
1250362,
},
["Pangolil"] = {
1250363,
},
["Rythme élémentaire"] = {
1250364,
},
["Bébé faucon-dragon vert"] = {
1250365,
},
["Sporoptère azur"] = {
1250366,
},
["Sangsue des marais violette"] = {
1250367,
1267222,
},
["Sangsue des marais verte"] = {
1250368,
},
["Bébé lézard mordeur noir"] = {
1250369,
},
["Tertard beige"] = {
1250371,
},
["Intelligence gangrenée"] = {
1250372,
},
["Rampant des bosquets beige"] = {
1250373,
},
["Oisillon akil"] = {
1250374,
},
["Rituels appliqués"] = {
1250375,
},
["Aura de retour à la maison de Gronde-Plume"] = {
1250376,
1290943,
},
["Suppression d’aura de retour à la maison de Gronde-Plume"] = {
1250377,
1290944,
},
["Illusion spectrale"] = {
1250378,
1250385,
},
["Implosion améliorée"] = {
1250384,
},
["Récupérer une bougie de la Tirisgarde"] = {
1250389,
},
["Récupérer un plan de guerre de la Tirisgarde"] = {
1250390,
},
["Récupérer un brasero de la Tirisgarde"] = {
1250391,
},
["Récupérer une bannière tisse-rêves"] = {
1250392,
},
["Récupérer une bouture de la graine des âges"] = {
1250393,
},
["Ranged Sheath [DNT]"] = {
1250397,
1252713,
},
["Generic - Freeze Animation (Combat Wound)"] = {
1250398,
},
["Personnage assassin révélé"] = {
1250399,
},
["Hold Sword [DNT]"] = {
1250400,
1254383,
},
["Light [DNT]"] = {
1250401,
},
["Plein d’anguilles électriques"] = {
1250406,
},
["Show Off Fire [DNT]"] = {
1250407,
},
["Show Off Arcane [DNT]"] = {
1250408,
},
["[DNT] A"] = {
1250413,
},
["[DNT] B"] = {
1250414,
},
["Effet activé"] = {
1250415,
},
["[DNT] 12.1.7 GM3 - System - Scribe"] = {
1250429,
1250430,
1250431,
},
["11.2 Delves - Ethereals01 - V03 - Energy Pipe: Spawn Spell (Hufton)"] = {
1250435,
},
["[DNT] Tutorial Guardian Accepted"] = {
1250436,
},
["[DNT] Trigger Convo for Steward Farewell"] = {
1250437,
},
["[DNT] Random Aura Picker"] = {
1250463,
},
["Monture en phase"] = {
1250469,
},
["[DNT] Tocho Guardian"] = {
1250470,
},
["[DNT] Tocho Guardian Aura"] = {
1250471,
},
["[DNT] Lyssabel Guardian"] = {
1250472,
},
["[DNT] Steward Met"] = {
1250475,
},
["[DNT]Removing Disqualified Auras Cheat"] = {
1250479,
},
["Ur’zul bilieux"] = {
1250481,
},
["Ur’zul effroyable"] = {
1250482,
},
["Monture de plongée phasique"] = {
1250484,
1250635,
},
["Bête précieuse"] = {
1250486,
},
["Trouver des bêtes précieuses"] = {
1250491,
},
["Murmures angoissants"] = {
1250492,
},
["[DNT] Release Eel Missile"] = {
1250496,
},
["[DNT] Summon Cosmetic Eel"] = {
1250497,
},
["[DNT] House Denied from Lyssabel - 01"] = {
1250498,
},
["[DNT] House Denied from Lyssabel - 02"] = {
1250500,
},
["[DNT] House Denied from Lyssabel - 03"] = {
1250501,
},
["Vague de chaleur de braisaile"] = {
1250508,
},
["Arpente-phase domestique"] = {
1250517,
},
["[DNT] Housing - Tutorials - House Hunting Time Out Convo - Tocho - 02 - Guardian"] = {
1250522,
},
["[DNT] Housing - Tutorials - House Hunting Time Out Convo - Lyssabel - 01 - Guardian"] = {
1250525,
},
["[DNT] Housing - Tutorials - House Hunting Time Out Convo - Lyssabel - 02 - Guardian"] = {
1250526,
},
["Cœur de flèche-lumineuse"] = {
1250527,
},
["Flasque de cargaison"] = {
1250533,
},
["Écho de la malédiction éternelle"] = {
1250541,
1264613,
1264626,
1264709,
},
["Cachet de tranche-esprit"] = {
1250546,
},
["Rare 04 - Solo - The Grudge Pit - Fungarian - Cosmetic Channel [DNT]"] = {
1250556,
},
["Mandat d’exécution du Vide"] = {
1250557,
},
["Crochet tordu de Clenche"] = {
1250561,
1254193,
1254328,
1255298,
1255379,
},
["Mots inspirants"] = {
1250562,
},
["Bannière de guerre de Kroluk"] = {
1250563,
1255816,
},
["Râle d’agonie de Xathuux"] = {
1250564,
1254180,
},
["Toucher angélique"] = {
1250565,
},
["Rage de Nalorakk"] = {
1250567,
1258222,
1258223,
},
["Brèche du cœur"] = {
1250568,
1257692,
},
["Port de heaume"] = {
1250569,
},
["Récupérer une réplique de l’autel des anciens rois"] = {
1250570,
},
["Récupérer une bannière de la Main d’argent"] = {
1250571,
},
["[DNT] RESET - Auras"] = {
1251310,
},
["Récupérer un tapis de couloir du sanctum de la Lumière"] = {
1250572,
},
["Récupérer une réplique du libram des anciens rois"] = {
1250573,
},
["Récupérer un candélabre du sanctum de la Lumière"] = {
1250574,
},
["Récupérer un tribut aux défunts de la Main d’argent"] = {
1250575,
},
["Récupérer un râtelier d’armes de la Main d’argent"] = {
1250576,
},
["Ardospine perdue dans la phase"] = {
1250578,
},
["Récupérer une bannière de la Tirisgarde"] = {
1250579,
},
["Graine de la nature dévorante"] = {
1250580,
1259351,
1259352,
},
["Réplication de gelée"] = {
1250584,
},
["En attente de représailles"] = {
1250586,
},
["Flamme de lien"] = {
1250587,
1283373,
},
["Réservoir de pergélisol"] = {
1250588,
1260321,
},
["Peste rampante"] = {
1250589,
1264146,
1264156,
},
["Remède mycolique"] = {
1250591,
1264293,
},
["Récupérer une pierre tombale du cap Fondateur"] = {
1250592,
},
["Récupérer une petite pierre tombale du cap Fondateur"] = {
1250593,
},
["Récupérer une haute pierre tombale du cap Fondateur"] = {
1250594,
},
["Récupérer une grande pierre tombale du cap Fondateur"] = {
1250595,
},
["Murmures de l’âme crépusculaire"] = {
1250596,
1263445,
},
["Cœur du vent"] = {
1250599,
},
["Œil du Vide submergeant"] = {
1250601,
1255476,
},
["Arbrisseau d’Auberacine"] = {
1250604,
},
["[DNT] Console FX"] = {
1250605,
1250606,
},
["Redistribution de l’alimentation…"] = {
1250607,
1250609,
1250610,
1260303,
},
["Throw Gold Fabric [DNT]"] = {
1250608,
},
["Alimentation de la console"] = {
1250611,
},
["Throw Purple Fabric [DNT]"] = {
1250612,
},
["Force d’anomalie"] = {
1250614,
},
["[DNT] Repair spot triggers"] = {
1250629,
},
["[DNT] Housing - Tutorials - House Hunting Time Out Convo - Tocho - 02 - Close"] = {
1250631,
},
["[DNT] Housing - Tutorials - House Hunting Time Out Convo - Tocho - 01 - Close"] = {
1250632,
},
["[DNT] Housing - Tutorials - House Hunting Time Out Convo - Lyssabel - 02 - Close"] = {
1250633,
},
["[DNT] Housing - Tutorials - House Hunting Time Out Convo - Lyssabel - 01 - Close"] = {
1250634,
},
["[DNT] Show Energy"] = {
1250642,
1250644,
},
["Plaquage au sol"] = {
1250646,
1253860,
1258571,
},
["Ping Repeat Path (DNT)"] = {
1250649,
},
["[DNT] Endeavor Task Personal Highlight"] = {
1250651,
},
["[DNT]Disable Periodic Affix"] = {
1250652,
},
["[DNT] Remove Endeavor Task Personal Highlight"] = {
1250653,
},
["Faim grouillante"] = {
1250654,
},
["[DNT] Spawn N 1 Loop"] = {
1250656,
},
["[DNT] Channel Up Arcane Energy - Both Hands - No Anim"] = {
1250657,
},
["[DNT] Cosmetic Personal Responsibility Target and Target Rim"] = {
1250659,
1252227,
},
["[DNT] Spawn N2 Loop"] = {
1250660,
},
["[DNT] Spawn N 3 Loop"] = {
1250661,
},
["Emprise désespérée"] = {
1250663,
},
["[DNT] N loop 1 pre"] = {
1250664,
},
["[DNT] Arcane Shield"] = {
1250667,
1297689,
},
["[DNT] N loop 2 pre"] = {
1250669,
},
["[DNT] N loop 3 pre"] = {
1250670,
},
["Filtre de l’arcanomatrice"] = {
1250671,
},
["[DNT] Channel Up Arcane Energy - Left Hand - No Anim"] = {
1250673,
},
["[DNT] Channel Up Arcane Energy - Right Hand - No Anim"] = {
1250674,
},
["Récupérer un puits du Vide du Conclave de Halo-du-Néant"] = {
1250677,
},
["Récupérer un piédestal du Conclave"] = {
1250678,
},
["Récupérer un puits de lumière de Halo-du-Néant"] = {
1250679,
},
["Récupérer un autel conjuré du Gardien"] = {
1250680,
},
["Récupérer un tome de corruption"] = {
1250681,
},
["Prime de collection"] = {
1250683,
},
["Supplique radieuse"] = {
1250684,
},
["Émissaire cupide"] = {
1250685,
},
["Obscurité distordue"] = {
1250686,
},
["Ambition d’Eternia"] = {
1250687,
1250688,
},
["[DNT] Housing - Tutorials - TEMP Choice Unblocker"] = {
1250690,
},
["[dnt] Void Visions Projection"] = {
1250697,
},
["[DNT] Housing - Tutorials - 02 - Tidying Started"] = {
1250698,
},
["[DNT] Housing - Tutorials - 02 - Tidying Midpoint"] = {
1250699,
},
["[DNT] Housing - Tutorials - 02 - Tidying Complete"] = {
1250700,
},
["[DNT] Housing - Tutorials - 03 - Decorating Started"] = {
1250703,
},
["[DNT] Housing - Tutorials - 03 - Decorating Midpoint"] = {
1250704,
},
["[DNT] Housing - Tutorials - 03 - Decorating Complete"] = {
1250705,
},
["Rituel des arcanes"] = {
1250706,
1279710,
},
["Convergence nécrotique"] = {
1250708,
1250713,
1251139,
1251144,
1251611,
1256324,
1263735,
1277556,
},
["Arquevin Grande Réserve de dame Marilin"] = {
1250711,
1257810,
1257884,
},
["Réparation de clôture"] = {
1250714,
},
["Kill Credit: Hieron Approached (DNT)"] = {
1250716,
},
["Entraves... temporaires"] = {
1250720,
},
["Collation éternelle"] = {
1250721,
},
["Barrage d’éclairs de feu"] = {
1250722,
},
["Manger un morceau"] = {
1250723,
},
["Maîtrise : Lame d’effroi"] = {
1250728,
},
["Ombregreffe"] = {
1250729,
},
["[DNT] Summon Hunter"] = {
1250730,
},
["Sanctegreffe"] = {
1250731,
},
["Lanterne éteinte"] = {
1250734,
},
["Préoccupation"] = {
1250735,
1250737,
},
["Lanterne allumée"] = {
1250736,
},
["Drake thorignir"] = {
1250740,
},
["FX - Helpers - Dawnwell - 01 - Pool - Aura - EZ"] = {
1250743,
},
["Aura d’acuité"] = {
1250745,
1250746,
},
["Invocation de Gronde-Plume, réinitialisation (AUTO)"] = {
1250749,
1290953,
},
["Étreinte de la nuit"] = {
1250761,
},
["Rare 08 - Solo - Blooming Lattice - Fish, Deep Sea - Speed Increase +Custom Spell 01 Animation [DNT]"] = {
1250771,
},
["Gamescom 2025 [DNT]"] = {
1250774,
},
["Crépuscule fracassant"] = {
1250803,
1253024,
1253032,
1253911,
1262847,
1262912,
1262974,
1262989,
1263093,
1268992,
1271399,
1271739,
},
["[DNT] Cosmetic - Chamber of the Guardian - Despawn Enemy"] = {
1250804,
},
["Fausse autonomie"] = {
1250806,
},
["Décision exécutoire"] = {
1250807,
},
["Venin de soif de l’âme"] = {
1250808,
1250826,
1251862,
},
["[DNT] Cosmetic - Chamber of the Guardian - Despawn Enemy - Caster"] = {
1250809,
},
["Pouvoir révélé"] = {
1250817,
},
["Enchaînement haineux"] = {
1250824,
},
["Décimus révélé"] = {
1250827,
},
["Exposition du Vide"] = {
1250828,
1250832,
1273001,
},
["Saute-tertard"] = {
1250829,
1250831,
},
["[DNT] Cosmetic - Obliterum Forge - Despawn Enemy"] = {
1250830,
},
["Sombre illumination"] = {
1250835,
},
["Throw Sequins[DNT]"] = {
1250841,
},
["Throw Shears [DNT]"] = {
1250852,
},
["Récupérer un trône de seigneur vrykul"] = {
1250856,
},
["Récupérer un holo-communicateur de la Légion"] = {
1250858,
},
["Récupérer une chaîne suspendue en gangracier"] = {
1250859,
},
["Récupérer une torche gangrenée de la Légion"] = {
1250860,
},
["Récupérer une fosse de corruption"] = {
1250861,
},
["Récupérer un brasero gangrené de la Légion"] = {
1250862,
},
["Ajouter l’affixe Crépuscule de l’infini à la clé mythique"] = {
1250864,
},
["Ajouter l’affixe Voies temporelles matérialisées à la clé mythique"] = {
1250865,
},
["Ajouter l’affixe Reflets crépusculaires à la clé mythique"] = {
1250866,
},
["Pierre de foyer du Cours du temps"] = {
1250878,
},
["Basilic de tellurium"] = {
1250879,
},
["Basilic de gangreschiste"] = {
1250880,
},
["Basilic d’aigue-marine"] = {
1250881,
},
["Traqueffroi illidari"] = {
1250882,
},
["Traquechancre illidari"] = {
1250884,
},
["Noble-bois des Terres-de-Sang"] = {
1250886,
},
["Ensemble : garde-épaules de l’oracle paria du désert"] = {
1250890,
},
["Ensemble : anciennes pèlerines de reshii"] = {
1250891,
},
["Cicatrice de Kathra’natir"] = {
1250892,
1250896,
1251118,
1279081,
1279084,
1322550,
},
["Lancer de prospectus"] = {
1250893,
1250895,
},
["Commandement impitoyable"] = {
1250897,
1281559,
},
["Le sombre archange"] = {
1250898,
1251080,
1251331,
1251343,
1263266,
1276051,
1276052,
},
["Souvenirs d’Ysera"] = {
1250906,
1250913,
},
["Essence de langue-de-wyrm distordue dans le temps"] = {
1250908,
},
["[PH] Void Ritual"] = {
1250909,
},
["Extralucide"] = {
1250914,
},
["Langue-de-wyrm distordue dans le temps"] = {
1250915,
},
["Protection de la forêt"] = {
1250923,
},
["Coup de filet"] = {
1250929,
},
["[DNT] Time Poof"] = {
1250930,
},
["12.0 - DawnWell - FX - Chicken - Aura - City Glow - EZ"] = {
1250933,
},
["[DNT] Remix - Legion - Intro - Q03 - Beckon - Talk to Momentus"] = {
1250960,
},
["Guardian: Valeera (DNT)"] = {
1250962,
},
["Frénésie de bronze"] = {
1250963,
},
["Valeera"] = {
1250964,
},
["[DNT] Mote of Bronze"] = {
1250965,
},
["[DNT] Player Got Orb"] = {
1250970,
},
["Entraves de la guerre"] = {
1250983,
},
["Frappes combo : Coup de pied du vent impétueux"] = {
1250987,
},
["Sombre radiation"] = {
1250991,
1285211,
1285504,
},
["Phase Aura [DNT]"] = {
1250995,
},
["Table de guerre de Lune-d’Argent"] = {
1251016,
},
["Écrabouillé"] = {
1251019,
},
["Émergence de failles"] = {
1251021,
1258610,
1258611,
1258622,
},
["Destruction d’autel"] = {
1251022,
},
["Grave blessure"] = {
1251027,
},
["Percesprit"] = {
1251029,
},
["Invocation douloureuse"] = {
1251030,
},
["Récupérer une chaîne verticale en gangracier"] = {
1251031,
},
["[DNT] Drain Chosen"] = {
1251036,
},
["[DNT] Ping Potadpoles"] = {
1251037,
},
["[DNT] Drain Beam"] = {
1251038,
},
["12.0 - Darkwell - FX - Chicken - Pool - Aura - EZ"] = {
1251044,
},
["Jugement du redressement de torts"] = {
1251045,
1251046,
1251049,
1251408,
1251427,
},
["Récupérer une fourchette interdite"] = {
1251048,
1262486,
},
["Ta première erreur"] = {
1251050,
1251051,
1251119,
},
["[DNT] Void Barricade Visual"] = {
1251052,
1254426,
},
["[DNT] Void Focus Cosmetic"] = {
1251057,
},
["Lien tempétueux"] = {
1251059,
1251069,
1323450,
1323453,
1324718,
},
["[DNT] Val'Sharah Nightmare Fog"] = {
1251060,
},
["Disciplines jumelles"] = {
1251077,
},
["Lames tachées de sang"] = {
1251079,
1251081,
1251122,
},
["Monnaie"] = {
1251089,
1251296,
1251591,
1254073,
},
["Dressage de molosses infernal"] = {
1251090,
1251704,
},
["Frappes hémorragiques"] = {
1251091,
1251683,
},
["[DNT] Witness"] = {
1251094,
},
["Lynx Visual [DNT]"] = {
1251095,
},
["Voile du lynx"] = {
1251096,
},
["Toxine cryptesang"] = {
1251111,
1251113,
1251120,
1251997,
},
["Âme captive"] = {
1251112,
1251140,
1251291,
1251335,
},
["Cancel {DNT}"] = {
1251117,
},
["[DNT] Ping Brightwing"] = {
1251124,
},
["Venin et pureté"] = {
1251132,
},
["Minage artisanal"] = {
1251134,
1251135,
1251136,
1251137,
},
["[DNT] Antenorian Portal Cosmetic"] = {
1251142,
},
["Gloire accordée"] = {
1251143,
},
["Essence dégénérescente"] = {
1251145,
},
["Récolte artisanale"] = {
1251147,
1251148,
1251150,
1251151,
},
["Désenchantement artisanal"] = {
1251152,
1257759,
},
["[DNT] Artisan Node"] = {
1251153,
1251154,
1251155,
},
["Dépeçage artisanal"] = {
1251156,
1251157,
1251158,
1251159,
1257758,
},
["[DNT] Event Bonus - Random Reward"] = {
1251171,
},
["Récupérer un chevalet de torture de la Légion"] = {
1251177,
},
["Récupérer une torche gangrenée de seigneur érédar"] = {
1251178,
},
["Récupérer une tapisserie à défenses en cuir"] = {
1251179,
},
["Récupérer une bannière en peau de Tranchevent"] = {
1251180,
},
["Récupérer un autel des flammes corrompues"] = {
1251181,
},
["Récupérer une enclume de sculpte-métal draconique"] = {
1251182,
},
["Matrice de lignes telluriques"] = {
1251183,
1251558,
1251579,
1251626,
1251804,
1251832,
1255817,
1265841,
},
["Récupérer une réplique du marteau de Graphardormu"] = {
1251184,
},
["Récupérer un arrosoir de la Main verte"] = {
1251185,
1262485,
},
["Récupérer un lutrin d’enchères draconique"] = {
1251186,
1262487,
},
["Récupérer un pennon de garde d’obsidienne"] = {
1251187,
1262488,
},
["Récupérer un pennon des Serres-Noires"] = {
1251188,
},
["Récupérer une patte de bélier rôtie"] = {
1251189,
1262489,
},
["Récupérer un chariot de commerce draconique"] = {
1251190,
1262490,
},
["Récupérer une balance d’artisanat"] = {
1251191,
},
["Récupérer un cristal d’enseignement du couvoir Martial"] = {
1251192,
1262491,
},
["Récupérer un ancien appareil weyrn"] = {
1251193,
},
["Pluie d’abondance"] = {
1251194,
1251195,
1251197,
1251254,
1251256,
1270312,
1270327,
1270328,
1270329,
1270335,
1270336,
1270342,
},
["[DNT] Ribbons"] = {
1251196,
},
["Émergence du Vide"] = {
1251199,
},
["Fantômes extirpés"] = {
1251201,
1251204,
},
["[DNT] Dummy Ping - Summoner"] = {
1251210,
},
["[DNT] Dummy Ping - Wranglers"] = {
1251212,
},
["[DNT] Stay A while - AAL Begin"] = {
1251239,
},
["[DNT] Torentia Flight Transform"] = {
1251241,
1251242,
},
["Aigle de la canopée de Haut-Roc"] = {
1251255,
},
["Sabre-de-mana de givre tellurique"] = {
1251257,
},
["Déverrouillage de coffre d’abondance"] = {
1251258,
},
["Ajouter l’affixe Fortification tyrannique à la clé mythique"] = {
1251259,
},
["Conversation vague 1"] = {
1251261,
},
["Conversation vague 2"] = {
1251262,
},
["Conversation vague 3"] = {
1251263,
},
["Sabre-de-mana du Puits de la nuit"] = {
1251264,
},
["Sabre-de-mana d’arquebaie"] = {
1251265,
},
["Raie de mana marquée par la corruption"] = {
1251279,
},
["[DNT] Kill Credit Prep Defense"] = {
1251280,
1276150,
},
["Raie de mana dent-rouge"] = {
1251281,
},
["Raie de mana albinos"] = {
1251283,
},
["Raie de mana lumineuse"] = {
1251284,
},
["Coursier du Crépuscule"] = {
1251295,
},
["Coursoleil doré"] = {
1251297,
},
["Coursier de turquoise"] = {
1251298,
},
["Cauchemar de l’ombre noire"] = {
1251300,
},
["[DNT] Explode + Dissolve"] = {
1251301,
},
["Prêt au prélèvement"] = {
1251303,
},
["Conversation préparatoire de l’évènement"] = {
1251304,
},
["Cheval d’os du triomphe"] = {
1251305,
},
["Cheval d’os du carnage"] = {
1251307,
},
["[DNT] Abundance Tutorial - Q02 - Abandon Spell"] = {
1251308,
1251722,
},
["Cheval d’os de la peste"] = {
1251309,
},
["Cheval d’os de l’oubli"] = {
1251311,
},
["Attribution du Vide"] = {
1251317,
1255751,
1255752,
1255753,
1265478,
},
["Bouclier scénaristique"] = {
1251328,
1332067,
1332068,
},
["[dnt] tracking buff for Heals on Hand"] = {
1251330,
},
["Téléportation du Vide"] = {
1251332,
1293823,
1300994,
},
["Bandage elfe"] = {
1251336,
},
["Rayon du Puits de ténèbres"] = {
1251337,
},
["GLORIEUSE ABONDANCE"] = {
1251339,
},
["Échantillons défensifs"] = {
1251344,
},
["Résine chancreuse"] = {
1251345,
},
["[DNT] Kill Cred: Stage 1"] = {
1251349,
},
["Coussin de la reine des fées"] = {
1251352,
},
["Récupérer un brise-vue de Lune-d’Argent"] = {
1251353,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Decor_Screen02.m2"] = {
1251354,
},
["Récupérer un brise-vue cramoisi en bois clair"] = {
1251355,
},
["Avancée de l’ombre"] = {
1251358,
1251361,
1253312,
1253691,
1262776,
},
["Agonie sans fin"] = {
1251359,
1251360,
},
["Soins à portée de main"] = {
1251363,
},
["Singulièrement rapide"] = {
1251371,
},
["Boule de feu incendiaire"] = {
1251372,
},
["Débordement surrénal"] = {
1251373,
},
["Sinistre moisson"] = {
1251374,
1252099,
1252427,
1292601,
1292605,
1292606,
1292610,
1292612,
1332627,
},
["Stimulant persistant"] = {
1251377,
1332066,
},
["Anomalie spatiale"] = {
1251379,
},
["Puissance Runes"] = {
1251382,
},
["Chowdown Seats Empty [DNT]"] = {
1251383,
},
["Anomalie gravitationnelle"] = {
1251384,
1272378,
},
["Prisme de préservation"] = {
1251386,
1266508,
},
["Rayon du Puits de soleil"] = {
1251387,
},
["Matrice de préservation"] = {
1251388,
1251389,
1294321,
},
["Tombe-ciel tourbillonnant"] = {
1251391,
1264788,
},
["Illusion : corruption de sha"] = {
1251395,
},
["Talbuk à longues cornes noir"] = {
1251396,
},
["Foule-ruines grenat"] = {
1251397,
},
["Talbuk sabot-morne à longues cornes"] = {
1251398,
},
["Talbuk argusséen à longues cornes"] = {
1251399,
},
["Talbuk à longues cornes béryl"] = {
1251400,
},
["[DNT] Mechagon Haze"] = {
1251401,
},
["Canalisation de Vide"] = {
1251403,
},
["Calibrage des défenses"] = {
1251410,
},
["Activation des positions défensives"] = {
1251411,
},
["<DNT> Bear Mount"] = {
1251421,
},
["Armes rangées"] = {
1251423,
1295929,
},
["Prendre les armes"] = {
1251424,
1295930,
},
["<DNT> Instakill"] = {
1251430,
},
["Fleur ardente"] = {
1251432,
},
["Plumesol amani"] = {
1251433,
},
["Photoprotection"] = {
1251435,
},
["Agent engourdissant"] = {
1251441,
1332065,
},
["Récupérer une armoire d’apothicaire sans-couronne"] = {
1251442,
},
["Récupérer des fournitures d’apothicaire sans-couronne"] = {
1251443,
},
["Récupérer une bannière sans-couronne"] = {
1251444,
},
["Récupérer une table d’organisation des Sans-Couronne"] = {
1251445,
},
["Récupérer une réplique du creuset des Sans-Couronne"] = {
1251446,
},
["Récupérer un exemplaire volé du Grand livre du sang"] = {
1251447,
},
["Récupérer une bannière du Conclave de Halo-du-Néant"] = {
1251449,
},
["Récupérer une réplique de l’autel de l’Ombre et de la Lumière"] = {
1251450,
},
["Récupérer une copie des Paroles du Conclave"] = {
1251451,
},
["Récupérer un parchemin du Conclave"] = {
1251452,
},
["Récupérer une treille de jardin luxuriant"] = {
1251453,
},
["Récupérer un œuf fongique irisé"] = {
1251454,
},
["Récupérer un œuf à pois irisé"] = {
1251455,
},
["Récupérer un œuf rayé irisé"] = {
1251456,
},
["Récupérer un lustre à floraison printanière"] = {
1251457,
},
["Récupérer une étagère à floraison printanière"] = {
1251458,
},
["Paralysant"] = {
1251462,
1332064,
},
["Catalyseur sanglant"] = {
1251465,
1332061,
},
["La douleur est une faiblesse"] = {
1251466,
1332062,
1332063,
},
["Talent de sorcellerie"] = {
1251467,
1332059,
1332060,
},
["Vehicle Invis [DNT]"] = {
1251480,
},
["Choc de berserker"] = {
1251481,
1251502,
},
["Carrying Body - Blood Elf [DNT]"] = {
1251482,
},
["[DNT] Abundance - Collection Bar"] = {
1251494,
},
["Portail d’accès d’urgence"] = {
1251499,
1251909,
1254408,
1254409,
},
["Magic Hands [DNT]"] = {
1251501,
},
["Noyau de Fulgarion de Sélune"] = {
1251503,
},
["Énergie du soleil"] = {
1251504,
},
["[DNT] Tender Ping"] = {
1251505,
},
["[DNT] Spotlight Cosmetic"] = {
1251529,
1251561,
1251668,
1251702,
1253973,
1273000,
},
["Vase du Vide"] = {
1251533,
1251534,
},
["Morsure malfaisante"] = {
1251537,
},
["Invocation d’un pylône foudroyant éthérien"] = {
1251540,
},
["Écho des braves parmi les braves"] = {
1251542,
},
["[DNT] Tutorial Q02 - Area Trigger"] = {
1251546,
1251548,
},
["[DNT] Dundun Spawn Jump"] = {
1251547,
},
["Portail vers Tazavesh"] = {
1251551,
},
["Valeera Sanguinar"] = {
1251557,
},
["[DNT] Dundun's Abundance"] = {
1251560,
1251580,
},
["Invocation de l’œil noir"] = {
1251564,
},
["Abondance de Dundun"] = {
1251566,
},
["Poigne de berserker"] = {
1251571,
1251572,
1251573,
1251578,
},
["[DNT] Voidwalker Tank Energy Controller"] = {
1251577,
},
["[DNT] Tutorial - RESET POINTS"] = {
1251581,
1251582,
},
["Marche de l’infini"] = {
1251583,
1253271,
1253793,
1260980,
1260981,
1264962,
1270429,
1270514,
1270546,
1282091,
1282094,
1282187,
1282240,
1283975,
1283976,
1284007,
},
["Ping de points de vie faibles"] = {
1251584,
1264116,
},
["[DNT] Abundance Tutorial - Q02 - Quest Complete"] = {
1251587,
},
["Lancer de crocs de feu"] = {
1251592,
1251595,
1251610,
1251614,
},
["Naloki"] = {
1251593,
},
["Illumination arcanique"] = {
1251594,
1284782,
},
["Rencontres à l’infini avec Moratari"] = {
1251596,
1251602,
},
["Récupérer une colonne de cristal cramoisi"] = {
1251604,
},
["Récupérer un noyau de cristal cramoisi"] = {
1251605,
},
["Récupérer un fragment de cristal cramoisi"] = {
1251606,
},
["[DNT] Random Conversation - Enter"] = {
1251607,
},
["[DNT] Random Conversation - Midway"] = {
1251608,
},
["[DNT] Random Conversation - Exit"] = {
1251609,
},
["Illumination radieuse"] = {
1251613,
},
["[DNT] Abundant Tether"] = {
1251625,
1251710,
1251711,
1251712,
},
["Cosmetic - Sleep Zzz - Very Small Zs - Breakable [DNT]"] = {
1251628,
},
["Mandevent amani"] = {
1251630,
},
["Ensemble : collection sylvestre du village"] = {
1251631,
},
["Explosion pyrotechnique temporelle"] = {
1251632,
},
["Ensemble : collection balnéaire du village"] = {
1251633,
},
["[DNT] Active Conduit"] = {
1251634,
1265868,
},
["Ensemble : collection champêtre du village"] = {
1251635,
},
["Ensemble : collection citadine du village"] = {
1251636,
},
["Récupérer une forge d’artisanat draconique"] = {
1251637,
},
["Récupérer une petite table de bar de Tranchevent"] = {
1251638,
},
["Récupérer un autel élémentaire du Maelström"] = {
1251639,
},
["Récupérer une copie des Paroles du vent et de la terre"] = {
1251640,
},
["Récupérer un piédestal de la sagesse du Maelström"] = {
1251641,
},
["Récupérer des fourrures de long-voyant"] = {
1251642,
},
["Malédiction d’effroi"] = {
1252095,
1260197,
},
["Récupérer une bannière du Maelström"] = {
1251643,
},
["Ping Wyrm [DNT]"] = {
1251646,
},
["Prélèvement de la soie"] = {
1251647,
},
["Cristal de minuit"] = {
1251650,
1251651,
1251652,
},
["Cristal de la pénombre"] = {
1251653,
1251654,
1251655,
},
["Récupérer un bougeoir suspendu à cornes"] = {
1251656,
},
["Échos liés"] = {
1251659,
1251676,
},
["[DNT] Task Highlight Visibility"] = {
1251660,
1282572,
},
["[dnt] Prey Feature - Linear Quest - Q05 - Cleanup Buffs"] = {
1251661,
},
["Relic 05 - Spoke with Commanders - [DNT]"] = {
1251663,
},
["[DNT] Abundance Instructions"] = {
1251664,
},
["[DNT] Bonus Event - Active Aura"] = {
1251677,
},
["Vision de Russula"] = {
1251679,
},
["Dindon des hautes-terres"] = {
1251680,
},
["[dnt] Hold Crystal"] = {
1251681,
},
["Frappe du néant"] = {
1251682,
},
["Dinde excentrique"] = {
1251685,
},
["Ombre déliée"] = {
1251686,
1251701,
},
["[DNT] - Fire"] = {
1251687,
},
["Dinde de guerre aubergine"] = {
1251689,
},
["Dinde adulée"] = {
1251690,
},
["[DNT] Boss 4 Ready Cosmetics"] = {
1251695,
},
["Perce-nuage"] = {
1251696,
},
["Sylverole chutegivre"] = {
1251697,
},
["Mise au tapis"] = {
1251703,
1253859,
1253862,
},
["Mal d’invocation"] = {
1251709,
},
["Rage en bouteille"] = {
1251715,
1332058,
},
["Frappe à l’unisson"] = {
1251717,
1251779,
},
["Deux contre les autres"] = {
1251718,
},
["[DNT] Fix Fence"] = {
1251719,
},
["[dnt] Hand Crystal"] = {
1251720,
},
["Wyrm de mana violet"] = {
1251746,
},
["Bond de tertard"] = {
1251761,
},
["Sylverole roussalin"] = {
1251762,
},
["Sylverole sombrameau"] = {
1251764,
},
["Sylverole brindelilas"] = {
1251765,
},
["Charge de reflux"] = {
1251767,
1251772,
1251785,
1257836,
1264681,
1282915,
},
["Wyrm de mana bleu"] = {
1251770,
},
["Wyrm de mana courroucé"] = {
1251771,
},
["Dernière poursuite"] = {
1251773,
1251775,
1251797,
1251811,
1256336,
1261361,
},
["Tas de bronze"] = {
1251776,
},
["Wyrm de mana du Vide"] = {
1251782,
},
["Présentation du cristal"] = {
1251786,
},
["Dissolution spectrale"] = {
1251787,
},
["Fracture cosmique"] = {
1251789,
1251807,
},
["[dnt] Astalor Absorbs Blood Crystal"] = {
1251796,
},
["Terre dévorante"] = {
1251799,
},
["[DNT] Create Purple Hawkstrider"] = {
1251816,
},
["Guidon de la compagnie de la Lumière"] = {
1251817,
1262496,
},
["Cœur de faim ancienne"] = {
1251822,
1262753,
},
["Courant ascendant d’Akil’zon"] = {
1251827,
},
["Jugement du vertueux"] = {
1251840,
},
["[DNT] Create Amber Treeflitter"] = {
1251851,
},
["[DNT] Create Blue Mana Wyrm"] = {
1251852,
},
["Ténèbres manifestes"] = {
1251853,
},
["[DNT] Create Purple Mana Wyrm"] = {
1251854,
},
["[DNT] Create Holy Red Mana Wyrm"] = {
1251856,
},
["[DNT] Create Green Dragonhawk"] = {
1251858,
},
["[DNT] Create Black Snaplizard"] = {
1251860,
},
["[DNT] Create Pangolil"] = {
1251861,
},
["[DNT] Create Striped Light Ferret"] = {
1251865,
},
["[DNT] Create Dark Swamp Frog"] = {
1251866,
},
["[DNT] Create Brown Amani Eagle"] = {
1251867,
},
["[DNT] Create Tan Potadpole"] = {
1251868,
},
["[DNT] Create Blue Baby Sporebat"] = {
1251869,
},
["[DNT] Create Tan Grovecrawler"] = {
1251870,
},
["[DNT] Create Caterpillar Pet"] = {
1251872,
},
["[DNT] Create Green Swamp Leech"] = {
1251873,
},
["[DNT] Create Void Mana Wyrm"] = {
1251874,
},
["[DNT] Create Blue Tick"] = {
1251875,
},
["Don d’un ancien gardien"] = {
1251876,
1251877,
},
["Récupérer des morceaux de bois peints"] = {
1251879,
},
["Récupérer une pile de morceaux de bois peints"] = {
1251880,
},
["Récupérer une arche cénarienne"] = {
1251881,
},
["Récupérer une carte de reconnaissance du Cercle terrestre"] = {
1251882,
},
["Récupérer un carillon du Maelström"] = {
1251884,
},
["Ensemble : armure de belliciste forgé en étoffe"] = {
1251895,
},
["Ensemble : armure de belliciste forgé en cuir"] = {
1251896,
},
["Ensemble : cotte de mailles de belliciste forgé"] = {
1251897,
},
["Ensemble : armure de plaques de belliciste forgé"] = {
1251898,
},
["Arsenal : armes de belliciste forgé"] = {
1251899,
},
["Récupérer un sac de voyage de Bel’ameth"] = {
1251901,
},
["Barrière en pierre du Vide"] = {
1251903,
},
["[DNT] Ping Blight Bunny"] = {
1251910,
},
["[DNT] No Chronostabilizing"] = {
1251911,
},
["[DNT] Stabilizer Beam"] = {
1251913,
},
["Frayeurs de la pénombre"] = {
1251917,
1251918,
1251921,
1251941,
1251949,
1281634,
1281637,
1282723,
1282724,
},
["Emerrrgl"] = {
1251934,
},
["Racine des profondeurs"] = {
1251939,
},
["Trinquer"] = {
1251943,
},
["Hache cyclonique"] = {
1251953,
1251982,
},
["Matrice de protection en pierre du Vide"] = {
1251983,
1252022,
},
["[DNT] Grapple Point"] = {
1251985,
},
["[DNT] Valeera Bark - Charge"] = {
1251988,
},
["Examen du tournesol…"] = {
1251999,
},
["[DNT] Dummy Sound Aura"] = {
1252001,
},
["Diablotins antiques"] = {
1252002,
},
["Diablotin antique"] = {
1252008,
},
["[DNT] Arcane Craft"] = {
1252016,
},
["Chaise murmurante"] = {
1252019,
1252021,
1264957,
},
["Brewgarden - Horde [DNT]"] = {
1252020,
},
["[DNT] Void Breach"] = {
1252025,
1277019,
},
["[DNT] Cosmetic - Aln Dust Sparkles"] = {
1252028,
},
["Hantée ?"] = {
1252029,
1266270,
},
["[DNT] Potatoad Jump Charge"] = {
1252033,
1252581,
},
["Generic - SpellVisual: EmoteWork w/ Pickaxe, Inherit Alpha, Diffusion, and Materials (Hufton)"] = {
1252045,
},
["[DNT] Test Level Up Houses"] = {
1252051,
},
["Ensemble : armure de belliciste adulé en étoffe"] = {
1252052,
},
["Ensemble : armure de belliciste adulé en cuir"] = {
1252055,
},
["Ensemble : cotte de mailles de belliciste adulé"] = {
1252056,
},
["Ensemble : armure de plaques de belliciste adulé"] = {
1252057,
},
["Arsenal : armes de belliciste adulé"] = {
1252059,
},
["Cosmetic Portal"] = {
1252060,
},
["Ponction entropique"] = {
1252062,
},
["Generic: Hammering w/ Hammer, Inherit Alpha (Hufton)"] = {
1252063,
},
["Ensemble : armure de belliciste astral en étoffe"] = {
1252066,
},
["Hurlement explosif"] = {
1252067,
1277773,
1277774,
},
["Ensemble : armure de belliciste astral en cuir"] = {
1252068,
},
["Ensemble : cotte de mailles de belliciste astral"] = {
1252069,
},
["Ensemble : armure de plaques de belliciste astral"] = {
1252070,
},
["Arsenal : armes de belliciste astral"] = {
1252071,
},
["Sombre appel"] = {
1252072,
1252074,
1252076,
1252134,
1280168,
},
["Disparaissez !"] = {
1252079,
1252081,
1252085,
},
["Halo d’abondance"] = {
1252080,
},
["[DNT] Material Node - Health Aura"] = {
1252082,
1252084,
1252118,
1252133,
1252139,
1252140,
1258190,
1273008,
},
["Démêlage de circuits"] = {
1252086,
},
["Renvoi de tome"] = {
1252088,
},
["Ensemble : tenue de combat trempée d’écume"] = {
1252090,
},
["Tonnerre violent"] = {
1252096,
},
["Couper les vrilles"] = {
1252109,
},
["Ping RP (DNT)"] = {
1252113,
1269293,
1269295,
1269299,
1271670,
},
["Marque de consommation"] = {
1252114,
1252115,
},
["[DNT] Exit Taxi"] = {
1252120,
1252123,
},
["Tableau électrique d’entraînement de Terremine"] = {
1252121,
},
["Planque"] = {
1252124,
},
["Envol du phénix"] = {
1252136,
1252143,
1252144,
},
["Find Crystals Ping (DNT)"] = {
1252142,
},
["Chasse aux cristaux"] = {
1252145,
},
["[DNT] Throw Head"] = {
1252146,
1258977,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Structure_Statue01_Mirrored.m2"] = {
1252150,
},
["Implosion de bulle de néant"] = {
1252157,
1285954,
},
["[DNT] Waygate Make Active"] = {
1252161,
},
["[DNT] Patram's Elite Guard"] = {
1252181,
},
["Invocation d’entretien de Fulgarion"] = {
1252184,
},
["Serpillière"] = {
1252187,
},
["Vol des Val’kyrs"] = {
1252190,
1252191,
1252192,
1252516,
1252517,
1252527,
},
["Élu d’Odyn"] = {
1252193,
},
["Ordres empyréens"] = {
1252198,
},
["[DNT]Generic Full Energy (120 sec)"] = {
1252201,
},
["Faveur de bénédictions d’Azeroth"] = {
1252202,
},
["Invocation de conspirateur de singularité"] = {
1252203,
},
["Voile de ponction"] = {
1252204,
1252211,
1252213,
1252218,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 01: Interact, Tripped (Hufton)"] = {
1252209,
},
["En proie à l’angoisse"] = {
1252210,
1254860,
1274306,
},
["12.0 Delves - TwilghtsBlade02 - V01 - Lever: Spawn Spell (Hufton)"] = {
1252212,
},
["[DNT] Grant Kill Credit in Radius: Good Neighbor [5]"] = {
1252225,
},
["Cliqueur de mascotte magique"] = {
1252228,
},
["Entrance [DNT]"] = {
1252379,
1293663,
},
["Récupérer un abri de plein air d’Ombrelune"] = {
1252380,
},
["Récupérer un piquet draenique"] = {
1252381,
},
["Récupérer une ottomane draenique"] = {
1252382,
},
["Récupérer un chariot en bois pandaren"] = {
1252384,
1262462,
},
["Récupérer une chope de kafa de commandant"] = {
1252385,
1262467,
},
["Récupérer une chope de kafa en céramique"] = {
1252386,
},
["Récupérer un moulin à kafa de Dalaran"] = {
1252387,
1262471,
},
["Coup de soumission"] = {
1252390,
},
["Esprit de K’aresh"] = {
1252394,
},
["Récupérer une tente brodée d’Embarii"] = {
1252395,
},
["Récupérer une table draenique en bois"] = {
1252396,
},
["Récupérer une table draenique carrée"] = {
1252397,
},
["Récupérer une serre d’Ombrelune"] = {
1252398,
},
["Récupérer une étagère murale draenique en bois"] = {
1252399,
},
["Récupérer un râtelier d’armurerie d’Élodor"] = {
1252400,
},
["Récupérer un télescope d’astronome draeneï"] = {
1252401,
},
["Récupérer une lanterne en draenéthyste"] = {
1252402,
},
["Récupérer la mosaïque « Espoir naissant »"] = {
1252403,
},
["Beuglement d’effroi"] = {
1252406,
},
["Éclair détonant"] = {
1252409,
},
["Déflagration de vacuité"] = {
1252414,
1252417,
1252425,
1252429,
},
["Nova de prodige"] = {
1252416,
},
["Marqueur de tombe"] = {
1252420,
1263823,
1263831,
1263834,
1263837,
1263841,
1263865,
1306419,
1306423,
},
["Impact foudroyant (Tempête déchaînée)"] = {
1252431,
},
["Récupérer une petite fontaine de Karabor"] = {
1252441,
},
["Récupérer un tonneau béni par la lune"] = {
1252442,
},
["Récupérer un bassin draenique"] = {
1252443,
},
["Tempête de fléaux"] = {
1252450,
1252621,
1252622,
1252628,
1282676,
1282677,
1282678,
1282679,
},
["Tisseuse (Véhicule)"] = {
1252452,
},
["Teleport - Stormwind [DNT]"] = {
1252453,
},
["Teleport - Orgrimmar [DNT]"] = {
1252454,
},
["[DNT] Intro - Class - Choose Witch"] = {
1252462,
},
["[DNT] Intro - Class - Choose Monster Hunter"] = {
1252471,
},
["[DNT] Intro - Class - Choose Inquisitor"] = {
1252474,
},
["Spawn Treasure [DNT]"] = {
1252475,
1252476,
1277269,
1286087,
},
["Libération des toiles"] = {
1252478,
},
["Liane d’escalade"] = {
1252479,
},
["[DNT] Interact Visual"] = {
1252480,
},
["[DNT] Oil Spill Clean Ping"] = {
1252483,
},
["[DNT] Summon Oil Spill p2"] = {
1252484,
},
["[DNT] Summon Oil Spill p1"] = {
1252485,
},
["Chasse hâtive"] = {
1252486,
},
["Chasse focalisée"] = {
1252487,
},
["Chasse magistrale"] = {
1252488,
},
["Chasse polyvalente"] = {
1252489,
},
["Nettoyer la nappe de naphte"] = {
1252490,
},
["[DNT] Clean Oil Spill Override"] = {
1252491,
},
["[DNT] Apply Oil Clean Override Area"] = {
1252492,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 02: Interact, Tripped (Hufton)"] = {
1252510,
},
["[DNT] Altar - Auto-Collect Missile"] = {
1252513,
1252520,
1252521,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 03: Interact, Tripped (Hufton)"] = {
1252518,
},
["Memory [DNT]"] = {
1252519,
1255961,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 04: Interact, Tripped (Hufton)"] = {
1252523,
},
["Bénédiction du capybara"] = {
1252524,
},
["Cosmetic Orb"] = {
1252528,
},
["Ingrédients récupérés"] = {
1252529,
},
["[DNT] Dak Departs"] = {
1252530,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 05: Interact, Tripped (Hufton)"] = {
1252531,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 06: Interact, Tripped (Hufton)"] = {
1252533,
},
["(DNT) Cosmetic - Sleep Zzz - Primal Dog"] = {
1252534,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 07: Interact, Tripped (Hufton)"] = {
1252538,
},
["Âme-monde"] = {
1252540,
},
["Dissociation"] = {
1252541,
},
["Boucherie !"] = {
1252542,
},
["[dnt] Silvermoon gardener loop - Shovel"] = {
1252547,
},
["Déracinement de carotte"] = {
1252550,
},
["[DNT] Bomb Spore VFX"] = {
1252551,
1252553,
},
["12.0.5 Event - Prop Hunt - Controller Bunny - Area"] = {
1252552,
},
["Ombres tombantes"] = {
1252555,
1252715,
1252886,
1252887,
},
["[dnt] Silvermoon gardener loop - spade dig"] = {
1252556,
},
["12.0 Z1 - Silvermoon Spawning - Cosmetic - Fire Beam Channel (RRN)"] = {
1252557,
},
["Vers le Rêve"] = {
1252560,
1252570,
1252572,
1252580,
1252584,
1252585,
1252588,
1252608,
1252679,
1270967,
},
["[dnt] Cosmetic - Read Book"] = {
1252561,
},
["Bond déchiqueteur"] = {
1252564,
1252567,
},
["Enroulement de la bobine"] = {
1252574,
},
["Spent Wyrm Name Override [DNT]"] = {
1252579,
},
["[dnt] Silvermoon artist loop - painting actively"] = {
1252582,
1298365,
},
["Génération d’orbe"] = {
1252593,
1252605,
},
["Fouille de tonneau"] = {
1252603,
1252619,
1252620,
},
["Mort amalgamée"] = {
1252611,
},
["Sortie du Rêve"] = {
1252615,
1252682,
1252689,
1252692,
},
["Sit (ground) + Hold Wine [DNT]"] = {
1252623,
},
["Attraction de l’entité…"] = {
1252626,
},
["Embuscade ordonnée !"] = {
1252629,
1252643,
1252644,
},
["Couronne de Vaguelette"] = {
1252632,
},
["[DNT] Creature Blocker"] = {
1252636,
},
["Drakefeu azur"] = {
1252638,
},
["Récupérer un siège inclinable de Telredor"] = {
1252639,
},
["Récupérer un grill de Tranchevent"] = {
1252640,
},
["Insoumission"] = {
1252645,
1252695,
},
["Récupérer un tapis circulaire argusséen"] = {
1252647,
},
["Récupérer une treille de ferme draeneï"] = {
1252648,
},
["Récupérer une clôture draenique"] = {
1252649,
},
["Récupérer un emblème de la bénédiction des Naaru"] = {
1252651,
},
["Récupérer un bougeoir en draenéthyste"] = {
1252652,
},
["Récupérer une grande lampe en draenéthyste"] = {
1252653,
},
["Lure Visual [DNT]"] = {
1252654,
1285808,
},
["[DNT] Death Sequence"] = {
1252657,
},
["[DNT] Treasure Hunting Beacon"] = {
1252658,
},
["[DNT] I am prepared to die"] = {
1252659,
},
["Tome d’entraînement au combat"] = {
1252671,
1253373,
},
["Écrasement d’âmes"] = {
1252672,
1252675,
1252676,
1252683,
1252704,
1252729,
1254347,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 08: Interact, Tripped (Hufton)"] = {
1252674,
},
["[DNT] Boss Whirlwind Knockback"] = {
1252677,
},
["Treasure - Unique, Simple 02 - The Cradle - Flavor - Throw Water 01 [DNT]"] = {
1252678,
},
["Treasure - Unique, Simple 02 - The Cradle - Flavor - Throw Water 02 [DNT]"] = {
1252680,
},
["12.0 Delves - TwilightsBlade02 - V01 - Summoner: Spawn Spell, Big (Hufton)"] = {
1252681,
},
["Cosmetic Void Cloud"] = {
1252684,
},
["Entrée en combat"] = {
1252685,
1252686,
1252687,
1252688,
1252694,
1252697,
},
["Trombe déferlante"] = {
1252690,
1252691,
1252733,
1258216,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 09: Interact, Tripped (Hufton)"] = {
1252693,
},
["Avant-garde du néant"] = {
1252703,
},
["Émetteur cosmique illégal"] = {
1252705,
1252710,
1252711,
1252744,
1252747,
1252831,
},
["[DNT] Z Axis Check"] = {
1252707,
},
["[DNT] Scale - 600%"] = {
1252712,
},
["[DNT] Void Assaults - System - Minor Scenario Eligible"] = {
1252717,
},
["[DNT] Scale 500%"] = {
1252718,
1253753,
},
["Harmonisation mycélienne"] = {
1252719,
},
["[DNT] Mod Speed -80%"] = {
1252720,
},
["12.0.5 Event - Prop Hunt - Player Aura - Player"] = {
1252721,
},
["Cell State 01"] = {
1252728,
},
["Cell State 02"] = {
1252730,
1252926,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 01: Interact, Untripped (Hufton)"] = {
1252732,
},
["Voie de la mangouste"] = {
1252742,
},
["Savoir infini"] = {
1252745,
},
["[DNT] Fishing (Brain channel version)"] = {
1252746,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 02: Interact, Untripped (Hufton)"] = {
1252748,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 03: Interact, Untripped (Hufton)"] = {
1252749,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 04: Interact, Untripped (Hufton)"] = {
1252750,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 05: Interact, Untripped (Hufton)"] = {
1252751,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 06: Interact, Untripped (Hufton)"] = {
1252752,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 07: Interact, Untripped (Hufton)"] = {
1252753,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 08: Interact, Untripped (Hufton)"] = {
1252754,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 09: Interact, Untripped (Hufton)"] = {
1252755,
},
["Rupture orbitale"] = {
1252757,
1252758,
},
["Passage empreint de Lumière"] = {
1252762,
1252764,
1252767,
1252808,
1252810,
1252838,
},
["[DNT] Force Reaction - Make Captured Creatures Appear Hostile"] = {
1252768,
},
["Prop Hunt - Player Aura - Player - Hiding"] = {
1252773,
},
["12.0.5 Event - Prop Hunt - Player Aura - Player - Seeking"] = {
1252774,
},
["Learn Argent Pets [DNT]"] = {
1252775,
},
["Affichage du chronomètre"] = {
1252778,
},
["[DNT]Energy Visual Override"] = {
1252781,
1263309,
},
["[DNT]Energize Aura"] = {
1252783,
1252869,
1253524,
1253546,
},
["[DNT] Food Looted"] = {
1252784,
1252785,
},
["La ramener chez elle"] = {
1252789,
},
["12.0.5 Event - Prop Hunt - Player - Port out of play area"] = {
1252795,
},
["Aspirateur biologique"] = {
1252797,
1252799,
},
["Trace de proie"] = {
1252809,
},
["[DNT] Pathing Aura"] = {
1252812,
},
["Flammes de Jan’alai"] = {
1252817,
},
["Cri de victoire d’Akil’zon"] = {
1252818,
},
["Paquet de générosité explosive"] = {
1252822,
1252858,
},
["Réciprocité affaiblissante"] = {
1252824,
1252826,
},
["Arrêter Dundun"] = {
1252827,
},
["Incision du Vide"] = {
1252828,
1255434,
},
["Horion clé à tripes"] = {
1252829,
},
["Dust Cloud (DNT)"] = {
1252830,
},
["Appel aux armes de Nalorakk"] = {
1252832,
1257183,
},
["[DNT] Ghost VFX"] = {
1252833,
},
["Récupérer une carte de commandement de Halo-du-Néant"] = {
1252835,
},
["Récupérer un support d’armes à défenses"] = {
1252836,
},
["Cosmetic - Void Beam [DNT]"] = {
1252837,
1253102,
1265050,
1266272,
},
["Récupérer une treille dentelée d’Orgrimmar"] = {
1252839,
},
["Récupérer un banc couvert de peaux"] = {
1252840,
},
["Eaux calmes"] = {
1252841,
},
["[DNT] Green Spirit VFX"] = {
1252842,
},
["12.0.5 Event - Prop Hunt - Label Bunny - New Round"] = {
1252845,
},
["Apprendre les familiers d’Argent"] = {
1252847,
},
["Rugissement trancheur d’âme"] = {
1252849,
1253788,
1253804,
1253809,
1253820,
1253822,
1253839,
1254266,
1254281,
},
["Énergie oppressante"] = {
1252856,
1260224,
1273087,
1281785,
},
["Âme déchirée"] = {
1252857,
1259708,
1259713,
},
["Arcane Leatherworking (DNT)"] = {
1252859,
},
["[DNT] Energy Visual Override"] = {
1252867,
1253526,
1253545,
},
["Multi-rayon réducteur"] = {
1252868,
},
["Récupérer une forge draenique"] = {
1252870,
},
["Lune rouge"] = {
1252871,
1253582,
},
["[PH] Attacker Aura - Tree A"] = {
1252872,
},
["Pluie apaisante"] = {
1252874,
},
["Double immersion"] = {
1252882,
},
["Dévoration des indignes"] = {
1252883,
1252884,
1257980,
1259359,
1259360,
1259361,
1271684,
},
["[DNT] Death Prevention Aura"] = {
1252888,
1252889,
1254591,
1260465,
1286337,
1286347,
1286361,
1286362,
1286366,
1286370,
1286371,
1286372,
1286373,
1286375,
1286389,
1297732,
1313557,
1313626,
1313632,
1314363,
1314577,
1318371,
1320570,
1320585,
},
["Racines forestières"] = {
1252891,
},
["[DNT] Treasure Hunt Placement"] = {
1252892,
},
["[DNT] Remaining Creature Highlight"] = {
1252900,
},
["[DNT] Check if Treasure Spawned"] = {
1252901,
},
["Farstrider Weaponsmaster name override [DNT]"] = {
1252906,
},
["Lame des arcanes"] = {
1252909,
1252910,
1265561,
},
["[dnt] Carrying Crate 12BE_BloodElf_Storage_Crate01"] = {
1252913,
},
["Récupérer un réverbère en draenéthyste"] = {
1252915,
},
["Récupérer une grande fontaine de Karabor"] = {
1252916,
},
["Récupérer une guirlande lumineuse en draenéthyste"] = {
1252917,
},
["Marcheur du Vide avide"] = {
1252918,
1252919,
1252930,
},
["Treasure - Unique, Simple 05 - Harandar - Flavor - Rescue Baby Potadpole 02 [DNT]"] = {
1252921,
},
["12.0.5 Event - Prop Hunt - Label Bunny - Hide Phase"] = {
1252922,
},
["Étiquette - phase de recherche"] = {
1252923,
},
["12.0.5 Event - Prop Hunt - Label Bunny - Game Over"] = {
1252924,
},
["Débordement d’abondance"] = {
1252925,
},
["Rayon cellulaire"] = {
1252932,
},
["Fracture de réalité"] = {
1252933,
1254836,
},
["Dispersion de graines pour oiseaux"] = {
1252934,
},
["Sur la carte"] = {
1252935,
},
["[DNT]  Treasure Hunt Refresh"] = {
1252937,
},
["Treasure - Unique, Simple 05 - Harandar - Flavor - Ongoing Love from Spawned Rescued Baby Potadpole"] = {
1252938,
},
["Portail vers le refuge de Reflet-d’Argent"] = {
1252940,
},
["Orbe absorbé"] = {
1252941,
1252944,
},
["Imprégnation de feu de brousse"] = {
1252943,
1252947,
1252966,
1252976,
},
["Vérification de l’emplacement"] = {
1252946,
},
["Hold Gem [DNT]"] = {
1252948,
},
["[DNT] Void Sphere Cosmetic"] = {
1252949,
},
["[DNT] Radius Test"] = {
1252950,
},
["Ligne de cellules verticale"] = {
1252973,
},
["Lumière tamisée"] = {
1252974,
},
["Baisse de lumière"] = {
1252975,
},
["Piège un jeune faucon-pérégrin"] = {
1253011,
1253012,
},
["[dnt] Carrying Hay Stack Bale 11EA_Earthen_Storage_HayStack01"] = {
1253013,
},
["Expulsion hydrique"] = {
1253014,
},
["Pêche des abysses – véhicule"] = {
1253017,
1253021,
},
["[DNT] Cancel Maintain"] = {
1253018,
},
["[DNT] Diver Suit - Visual"] = {
1253019,
1253020,
},
["Cristal de l’aube"] = {
1253022,
1253050,
1266624,
1266628,
1266732,
1285070,
1288058,
},
["Trinité du fourré"] = {
1253028,
},
["Rutilance"] = {
1253031,
1254398,
},
["[dnt] Grooming Livestock"] = {
1253034,
},
["Rage contenue"] = {
1253035,
},
["Nu’lan"] = {
1253038,
1253039,
},
["Caisse de reliques vide"] = {
1253042,
},
["Fouille de caisse"] = {
1253043,
},
["Écailles"] = {
1253046,
},
["Création de feu de joie"] = {
1253049,
1253051,
1253075,
1253078,
1253083,
1266984,
},
["Summon Add 01"] = {
1253058,
1253061,
1253063,
},
["Maîtrise de la Lumière"] = {
1253059,
},
["Précision de la Lumière"] = {
1253062,
1285656,
},
["Coup balafrant"] = {
1253065,
1253074,
1253161,
1253166,
1256931,
},
["Phalange de l’ombre"] = {
1253076,
1264237,
1264322,
1264326,
1264754,
1265586,
1284786,
},
["[DNT] Impact Visual"] = {
1253080,
1253513,
1253514,
1255403,
1258527,
1265331,
1270460,
1271321,
1271363,
1276689,
1276923,
1277150,
1277543,
1277926,
1291135,
1291388,
1291442,
1292365,
1292456,
1293278,
1303262,
1303292,
1304571,
1305220,
1308785,
1310658,
1313575,
1314047,
1314105,
1314107,
1314109,
1315595,
1316289,
1316290,
1316297,
1322985,
1323335,
1326582,
1328864,
1330279,
},
["[DNT] Ready Unarmed Animation"] = {
1253081,
},
["Add Ingredient 1 (DNT)"] = {
1253085,
},
["Add Ingredient 2 (DNT)"] = {
1253086,
},
["Présence oppressante"] = {
1253087,
1253098,
},
["Add Ingredient 3 (DNT)"] = {
1253088,
},
["Add Ingrediant 4 (DNT)"] = {
1253091,
},
["Contrôle du courant"] = {
1253093,
},
["Récupérer un regard Aile-de-lune de sentinelle"] = {
1253095,
},
["Récupérer une fontaine gangrenée"] = {
1253096,
},
["Flux rapide"] = {
1253099,
},
["Barrière d’aubastres"] = {
1253103,
1253104,
1253770,
1253771,
1262751,
},
["Hold Bottle [DNT]"] = {
1253105,
},
["Hold Clipboard [DNT]"] = {
1253107,
},
["Dead Drunk [DNT]"] = {
1253109,
},
["Patte de cédraptor flétrie"] = {
1253110,
1255226,
},
["Idole perdue des hash’ey"] = {
1253111,
1282913,
},
["Wakrapuku sylvestre"] = {
1253112,
},
["Libram de faucheur du Vide"] = {
1253113,
},
["Effondrement perpétuel de fissure du Vide"] = {
1253114,
},
["Urne de chaos scellée"] = {
1253115,
1259442,
1259443,
},
["Calice consacré"] = {
1253117,
1259988,
},
["Calice désacralisé"] = {
1253118,
},
["Ordre de saint châtiment"] = {
1253119,
1260076,
1260079,
},
["Souvenir de croisade glorieuse"] = {
1253120,
},
["Dispositif de libération de spores"] = {
1253121,
},
["Grigris d’assurance"] = {
1253122,
},
["Coursier alezan"] = {
1253129,
},
["Coursier de soufre"] = {
1253130,
},
["Engin explosif instable"] = {
1253133,
},
["Farstrider Bowmaster name override [DNT]"] = {
1253134,
},
["Trigger Remove Ingredient 1 Aura (DNT)"] = {
1253135,
},
["Ligne de harpon - canalisation"] = {
1253139,
},
["[DNT] Health Aura - Set to 5"] = {
1253141,
},
["[dnt] Cosmetic - Shoot Bow - Missile, Impact, At Inanimate Solid"] = {
1253142,
},
["[DNT] Health Aura - Set to 99"] = {
1253143,
},
["Bulle de poisson-globe"] = {
1253145,
1288888,
1288890,
},
["[DNT] Pufferfish - Mod Scale"] = {
1253146,
},
["[DNT] Health Aura - Set to 3"] = {
1253147,
},
["12.0 Delves - TwilightsBlade02 - V02 - Cage: Teleport (Hufton)"] = {
1253150,
},
["[DNT] Health Aura - Set to 10"] = {
1253153,
},
["[DNT] Shark Attack - Provoke"] = {
1253154,
},
["Nether Visual [DNT]"] = {
1253156,
1253157,
},
["[DNT] Shark Attack - Vehicle Ride"] = {
1253158,
1278263,
1278264,
},
["[DNT] Shark Attack - Vehicle Cover"] = {
1253159,
},
["[DNT] Shark Attack - Danger Radius"] = {
1253160,
},
["Trigger Ingredient 1 Visual (DNT)"] = {
1253163,
},
["[dnt] Cosmetic - Generic - Attack1H - Inanimate Object - Targets String ID"] = {
1253164,
},
["Hold Scroll [DNT]"] = {
1253178,
},
["Summon Add 02"] = {
1253179,
1253180,
1253181,
},
["[DNT] Do Nothing"] = {
1253184,
},
["Déflagration de génération d’orbe"] = {
1253188,
},
["Énergisation"] = {
1253206,
1287498,
},
["[DNT] Sporbit Despawn - Cosmetic"] = {
1253215,
},
["Étincelle de floraison solaire"] = {
1253226,
},
["Projectiles d’annulation magique"] = {
1253227,
1253228,
1253229,
1253230,
1253237,
},
["[DNT] Door VFX"] = {
1253235,
},
["Corruption des rassasiés"] = {
1253240,
},
["Summon Add 03"] = {
1253245,
1275788,
},
["[DNT] Scale -500%"] = {
1253247,
1253376,
},
["Ruée de floraison solaire"] = {
1253252,
},
["Heurt vorpal"] = {
1253254,
1281756,
},
["Choix de technique : Heurt"] = {
1253258,
},
["Cell State 03"] = {
1253266,
1273135,
},
["Explosion racinaire"] = {
1253267,
},
["Entaille vorpale"] = {
1253269,
},
["Récupérer un élément de décoration de test"] = {
1253273,
},
["Rouge d’Elrendar d’Areyn"] = {
1253282,
1257808,
1257863,
},
["Rouge du Crépuscule de Zalene"] = {
1253287,
1257830,
1257894,
},
["Quitter/abandonner"] = {
1253289,
},
["Trigger Remove Ingredient 2 Aura (DNT)"] = {
1253293,
},
["Trigger Remove Ingredient 3 Aura (DNT)"] = {
1253294,
},
["Trigger Remove Ingredient 4 Aura (DNT)"] = {
1253295,
},
["Mini-broyeur 9000"] = {
1253296,
1253301,
},
["Apprendre Sprint"] = {
1253297,
},
["Rose ricanante de Sheri"] = {
1253299,
1253300,
1257828,
1257892,
},
["Malédiction de vertige"] = {
1253302,
1253303,
},
["Précurseur du Vide"] = {
1253304,
1256301,
1256302,
1256322,
},
["Kill Credit - Dead Scar (NJS)"] = {
1253309,
},
["Spécialiste de l’encouragement"] = {
1253319,
1253323,
},
["Rétablissement vicieux"] = {
1253320,
},
["Cœur endurci"] = {
1253322,
},
["Wagon Reigns to Hawkstrider [DNT]"] = {
1253324,
},
["Trigger Ingredient 2 Visual (DNT)"] = {
1253328,
},
["Bravoure du chasseur"] = {
1253329,
1254098,
},
["Infusion arcanique de Limien"] = {
1253330,
1253331,
1257817,
1257887,
},
["Trigger Ingredient 3 Visual (DNT)"] = {
1253334,
},
["Trigger Ingredient 4 Visual (DNT)"] = {
1253335,
},
["Imitation de Khadgar de Kreynna"] = {
1253336,
1253337,
1257809,
1258410,
1258411,
},
["Hold Gun [DNT]"] = {
1253338,
},
["Hold [DNT]"] = {
1253339,
},
["Hold Poison [DNT]"] = {
1253340,
},
["Hold Poisoned Weapon [DNT]"] = {
1253342,
},
["Cupcake Tray [DNT]"] = {
1253343,
},
["Breuvage au melon musqué de Landraelanis"] = {
1253344,
1253345,
1257811,
1257885,
},
["Vision de marche des nuages de Heron"] = {
1253347,
1256593,
1257801,
},
["Essence de papillon de Nara"] = {
1253350,
1257824,
1257889,
},
["Merlot dansant de Ternesoir"] = {
1253352,
1257823,
1257888,
},
["Arcane Cupcake [DNT]"] = {
1253353,
},
["Blanc brillevoile de Vehn"] = {
1253354,
1257829,
1257893,
},
["Portail vers le sanctum de la Lumière"] = {
1253355,
},
["Sabre abyssal"] = {
1253357,
1265822,
},
["Dualité du Tourment"] = {
1253358,
},
["Fleuret rayonnant"] = {
1253359,
1266012,
},
["Médaillon de mana instable"] = {
1253360,
},
["Affaire sanguine de Quarelestra"] = {
1253361,
1257826,
1257891,
},
["Ascension météorique"] = {
1253377,
},
["[dnt] Pet Livestock"] = {
1253390,
},
["[DNT] Spewing Deathcap Cosmetic"] = {
1253392,
},
["Chemin de l’oubli"] = {
1253399,
},
["[DNT] Lightbloom Arrival Cosmetic"] = {
1253401,
},
["État de la matière"] = {
1253402,
},
["[DNT] Bird Despawn Spell"] = {
1253403,
1253405,
},
["Arcane Wine Glass [DNT]"] = {
1253406,
1304223,
},
["Apprendre Bouclier"] = {
1253412,
},
["Échos célestes"] = {
1253415,
1256312,
},
["Fishing (Tuskarr Pole + Bird Bobber) [DNT]"] = {
1253417,
},
["12.0.5 Event - Prop Hunt - Prop - Basic Furniture - Summon (Hiding)"] = {
1253420,
},
["Prop Hunt - Get Furniture - Chair"] = {
1253421,
},
["Prop Hunt - Get Furniture - 00 Random"] = {
1253422,
},
["Throw Special 12TB_TwilightsBlade_Decor_Skull01 [DNT]"] = {
1253423,
},
["Prop Hunt - Get Furniture - Table"] = {
1253430,
},
["Immunité collective"] = {
1253431,
1253432,
1253434,
},
["Wila’ma, Loa des voyages"] = {
1253437,
},
["Shadra, Loa du subterfuge"] = {
1253438,
},
["Dundun, Loa d’abondance"] = {
1253439,
},
["Puul, Loa du péril"] = {
1253440,
},
["Oe, Loa de la croissance"] = {
1253441,
},
["Flamme solaire"] = {
1253446,
},
["Nova solaire"] = {
1253448,
},
["[DNT] Lightbloom Arrival Cosmetic - Flower"] = {
1253450,
},
["12.0 Delves - TwilightsBlade02 - V02 - Hostage: Interact Spell (Hufton)"] = {
1253453,
},
["Smith's Apprentice name override [DNT]"] = {
1253457,
},
["12.0 Delves - TwilightsBlade02 - V02 - Hostage: Spawn Spell (Hufton)"] = {
1253458,
},
["12.0.5 Event - Prop Hunt - Seeking - Look - Cap"] = {
1253459,
},
["[dnt] Channel: Arcane Beam to Target"] = {
1253465,
1255242,
},
["Tient un terratracien"] = {
1253466,
},
["Cosmetic - WASit01 (Lower/Upper Body - High/Low Priority) (Anim Kit)"] = {
1253467,
1304130,
},
["[DNT] Health - UIWidget"] = {
1253468,
1290137,
},
["[DNT] Health - UIWidget - 1"] = {
1253469,
1255984,
},
["[DNT] Health - UIWidget - 2"] = {
1253470,
1255986,
},
["[DNT] Health - UIWidget - 3"] = {
1253471,
1255987,
},
["[DNT] Health - UIWidget - 4+"] = {
1253472,
1255988,
},
["Cercle flétrissant"] = {
1253482,
1253483,
1253484,
1253485,
1318985,
1320899,
1320900,
1320901,
1320902,
1320903,
},
["Écho sinistre"] = {
1253489,
},
["Parchemin de logistique"] = {
1253492,
},
["Corruption prédatrice"] = {
1253493,
1261203,
},
["Récupérer un plat de festin des Chants éternels"] = {
1253494,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Food_LargePlatter02.m2"] = {
1253495,
},
["Récupérer un plateau de desserts des Chants éternels"] = {
1253496,
},
["Récupérer des raisins de Brume-d’Or"] = {
1253498,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Food_Meat01.m2"] = {
1253499,
},
["Récupérer une tarte aux baies somptueuse"] = {
1253500,
},
["[DNT] [AUTOGEN] Collect Elegant Silvermoon Dessert Tray - DO NOT USE - duplicate"] = {
1253501,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Food_Cheese01.m2"] = {
1253502,
},
["Throw Ingredient 1 (DNT)"] = {
1253503,
},
["Throw Ingredient 2 (DNT)"] = {
1253504,
},
["Throw Ingredient 3 (DNT)"] = {
1253505,
},
["Throw Ingredient 4 (DNT)"] = {
1253506,
},
["Hold Crystal Basket [DNT]"] = {
1253509,
},
["[DNT] Airborne"] = {
1253512,
},
["Jugement de la mégère"] = {
1253515,
1253516,
1253517,
1253518,
1255585,
1255586,
1255587,
1255588,
1330586,
},
["[DNT] Intro - Attributes - Player Choice"] = {
1253522,
},
["[DNT] Intro - Class - Player Choice"] = {
1253523,
},
["[DNT] Intro - Armor - Player Choice"] = {
1253525,
},
["[DNT] Team Name"] = {
1253533,
1253534,
1253535,
1253536,
},
["[dnt] - Show Ranged Weapon on  Back"] = {
1253537,
},
["Chevalière bénie"] = {
1253547,
},
["Bâton de combat sanctifié"] = {
1253548,
},
["Réfraction de racine du monde"] = {
1253549,
},
["Bâton de combat neutralisé"] = {
1253550,
1253551,
},
["[DNT] Patram Cosmetic"] = {
1253553,
},
["[DNT] Skip First Housing Tutorial"] = {
1253555,
},
["[DNT] Borrow Gold from Lyssabel"] = {
1253557,
},
["[DNT] Borrow Gold from Tocho"] = {
1253559,
},
["[DNT] Dead Shredclaw Phase Shift"] = {
1253560,
},
["[DNT] Steward Money Check (RPS)"] = {
1253561,
},
["Increment NPE Status (DNT)"] = {
1253566,
},
["Noyau de mana épuisé"] = {
1253571,
},
["House Purchase Cover Spell [DNT]"] = {
1253572,
},
["Le val Aveuglant"] = {
1253573,
1253576,
},
["[DNT] House Denied Convo - Repeat"] = {
1253578,
},
["[DNT] House Denied - 01"] = {
1253579,
},
["[DNT] Common Chest Missile"] = {
1253581,
1253587,
},
["[DNT] Treasure Missiles"] = {
1253583,
},
["[DNT] Epic Chest Missile"] = {
1253584,
1253586,
},
["12.0 Delves - TwilightsBlade02 - V02 - Door: Interact (Hufton)"] = {
1253585,
},
["[dnt] Carrying TB storage Crate"] = {
1253588,
1303822,
},
["Maîtrise des ténèbres"] = {
1253590,
1253591,
1253827,
1253845,
},
["12.0.5 Event - Prop Hunt - Seeking - Look - Area Trigger"] = {
1253594,
},
["Courroux lunaire"] = {
1253600,
1253609,
},
["[DNT] HS"] = {
1253602,
},
["Tirs multiples"] = {
1253603,
},
["[DNT] Test HS"] = {
1253604,
1253613,
},
["12.0.5 Event - Prop Hunt - Seeking - Look - Area Trigger - Summon Beam"] = {
1253606,
},
["12.0.5 Event - Prop Hunt - Seeking - Look - Area Trigger - Beam"] = {
1253608,
},
["Imposteur !"] = {
1253611,
},
["Camarade Brakko"] = {
1253615,
},
["Moment d’achat de maison"] = {
1253617,
1260705,
},
["Transport de viande"] = {
1253620,
},
["[DNT] Alpha'd Out"] = {
1253622,
1254932,
},
["Ombres brisées"] = {
1253624,
},
["[DNT] HS Missile Spawn Spell - Beam Visual"] = {
1253627,
},
["[DNT] Distant Boss Cosmetic (HCR)"] = {
1253631,
},
["Camarade Touktouk"] = {
1253632,
},
["Camarade Ziny"] = {
1253634,
},
["Chasse d’ombre"] = {
1253647,
},
["Tir d’ombre"] = {
1253650,
},
["[DNT] Flag House Purchased"] = {
1253658,
},
["Désherbeur sombre-croissance"] = {
1253664,
1253666,
1253667,
1254708,
1254709,
},
["Occultation subite"] = {
1253668,
},
["Coup de poignard du Vide"] = {
1253670,
},
["Play Stay A While Scene (DNT)"] = {
1253673,
1278037,
1278038,
1278039,
1278040,
1278041,
1278042,
1278043,
1278044,
1278143,
1278144,
1278270,
1278745,
1278758,
1278881,
1278992,
1279404,
1279435,
1279460,
1281717,
1282191,
1282193,
1282195,
1282508,
1282957,
1283104,
1283108,
1291611,
1292475,
1293194,
1293500,
1293514,
1293859,
1293982,
1294056,
1294517,
1295000,
1295104,
1301525,
1302620,
1304934,
1308904,
1309021,
1309749,
1310350,
},
["[DNT] Let Go"] = {
1253674,
},
["Fouet mental de masse"] = {
1253677,
},
["Journal de Gris-Sillage"] = {
1253678,
},
["Void Add Spawn"] = {
1253679,
},
["[DNT] AADC Spell Override Aura"] = {
1253682,
},
["Protection de paresort"] = {
1253683,
1253686,
1278049,
1284466,
},
["Récupérer une bannière fongicienne"] = {
1253684,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Decor_Banner02.m2"] = {
1253685,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Storage_Barrel_Fel_01.m2"] = {
1253687,
},
["[DNT] Block"] = {
1253689,
1253841,
},
["[DNT] Sword"] = {
1253692,
},
["[DNT] 1 Hit"] = {
1253699,
},
["[DNT] Attack Aura Override"] = {
1253702,
},
["Lien neural"] = {
1253705,
1253707,
1253709,
1253710,
1253773,
1271429,
1280215,
},
["Récupérer une étagère murale couverte de peaux"] = {
1253706,
},
["[DNT] Talking Head: Scenario C2 S1"] = {
1253708,
},
["Récupérer un chandelier à défenses"] = {
1253713,
},
["Récupérer un bougeoir à défenses"] = {
1253714,
},
["Récupérer un tapis en peau de loup"] = {
1253715,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Furniture_Table01.m2"] = {
1253716,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_HangingLight01.m2"] = {
1253717,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_HangingLight02.m2"] = {
1253718,
},
["Récupérer un sac fongicien"] = {
1253719,
},
["Récupérer un chandelier elfe élégant"] = {
1253720,
},
["Récupérer un candélabre doré de Lune-d’Argent"] = {
1253721,
},
["Châtiment supérieur"] = {
1253724,
1253725,
},
["[DNT] Shrink Portal"] = {
1253727,
},
["[DNT] Lysikas Stealth"] = {
1253728,
},
["Clémence de Brise-Nuit"] = {
1253729,
},
["[DNT] Housing - Tutorials - Send Goodbye Ping"] = {
1253731,
},
["[DNT] Ping My Steward Guardian"] = {
1253735,
},
["Chair en lambeaux"] = {
1253739,
},
["[DNT] Force React - All Friendly"] = {
1253742,
},
["Vulnérabilité de faille"] = {
1253744,
},
["Technique d’arme prodigieuse apprise"] = {
1253747,
},
["Mirétoile"] = {
1253750,
1253751,
},
["Rejoindre la bataille"] = {
1253752,
},
["[DNT] Roll"] = {
1253758,
},
["Attraper le focalisateur de lignes telluriques"] = {
1253762,
},
["Cassure cosmique"] = {
1253764,
},
["Autoriser les combats entre véhicules"] = {
1253766,
},
["Réparation de conduit de lignes telluriques"] = {
1253768,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 11: Interact, Untripped (Hufton)"] = {
1253776,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 11: Interact, Tripped (Hufton)"] = {
1253777,
},
["[DNT] Tutorial Q02 - Teleport NOT Available"] = {
1253778,
},
["[DNT] Training Dummy - Update Interactions"] = {
1253787,
1253791,
1253792,
1253814,
},
["Lumibulbe"] = {
1253801,
1253865,
},
["[DNT] Arcane Charge Pickup - Summoned"] = {
1253802,
},
["[DNT] Summon Arcane Charge - Missile"] = {
1253806,
},
["[DNT] Summon Arcane Charge"] = {
1253808,
},
["[DNT] Summon Arcane Charge - Multi"] = {
1253810,
},
["Lunettes d’agent technique des lignes telluriques"] = {
1253816,
1269720,
1277790,
},
["Focalisation surnaturelle"] = {
1253817,
},
["Étoile noire (cosmétique)"] = {
1253818,
},
["Réalignement des lignes telluriques"] = {
1253819,
},
["Exit Visual [DNT]"] = {
1253821,
},
["Récupérer une chaise ailée sin’dorei"] = {
1253829,
},
["Toujours dans le mille"] = {
1253830,
},
["Armes sanctifiées"] = {
1253831,
1253836,
},
["[DNT] Block Stun"] = {
1253837,
1253849,
},
["Serres des arcanes"] = {
1253846,
},
["Dispersion brillante"] = {
1253848,
1253855,
1253864,
1253886,
1253890,
1253910,
1255503,
1282790,
},
["Floraison cadavérique"] = {
1253850,
},
["Teleport Impact [DNT]"] = {
1253853,
},
["[DNT] Ranged Attack"] = {
1253858,
},
["[DNT]Window Beam"] = {
1253861,
},
["Hurlement de dégénérescence mentale"] = {
1253863,
1253872,
},
["[DNT] Maintain Range"] = {
1253866,
},
["Lance des cieux"] = {
1253878,
1263970,
1266620,
1267049,
1286577,
},
["[DNT] Ping Area"] = {
1253885,
1272322,
},
["Conditionnement"] = {
1253887,
},
["Veille des éclaireurs"] = {
1253892,
1286400,
},
["Récupérer un pot de jardinage en bois"] = {
1253894,
},
["Récupérer une jardinière en bois"] = {
1253895,
},
["Récupérer une clôture du cap Fondateur"] = {
1253896,
},
["Récupérer une clôture longue du cap Fondateur"] = {
1253897,
},
["Récupérer une brouette de Tranchevent"] = {
1253898,
},
["Salve d’étoiles du Vide"] = {
1253900,
1253901,
1253904,
},
["Sit [DNT]"] = {
1253912,
},
["Glaives des cieux"] = {
1253915,
1253984,
1254076,
1254077,
},
["Gloire de l’imperator"] = {
1253917,
1253918,
1265487,
1265490,
1266255,
1270853,
},
["[DNT] Dunk Charge - Complete"] = {
1253920,
},
["[DNT] Dunk Charge - Transform Cover"] = {
1253921,
},
["Récupérer un banc de Forgefer orné"] = {
1253922,
},
["Folibri brillant"] = {
1253924,
},
["[DNT] Stabilizer Beam - Area Trigger"] = {
1253925,
},
["Folibri éclatant"] = {
1253927,
},
["Glissespore céruléen"] = {
1253929,
},
["Mais je refuse !"] = {
1253930,
},
["Invocation incomplète"] = {
1253935,
},
["Glissespore rougeâtre"] = {
1253938,
},
["Salves de la mangouste"] = {
1253945,
},
["Channel: Arcane Hands [DNT]"] = {
1253948,
},
["12.0.5 Event - Prop Hunt - Prop - Pick up Furniture (Drop)"] = {
1253949,
},
["Changement de phase P1 -> P2"] = {
1253952,
},
["Gueule de la taille d’un yack"] = {
1253957,
},
["Arcane Hands [DNT]"] = {
1253963,
},
["Marquée par la Lumière"] = {
1253965,
},
["Vol du Vide"] = {
1253970,
1255764,
1255766,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 10: Interact, Untripped (Hufton)"] = {
1253971,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 10: Interact, Tripped (Hufton)"] = {
1253972,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 12: Interact, Untripped (Hufton)"] = {
1253975,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 12: Interact, Tripped (Hufton)"] = {
1253976,
},
["Tir rafale"] = {
1253978,
1253979,
1253986,
1253990,
1282966,
},
["[DNT] Bomb"] = {
1253983,
1253993,
1253997,
},
["Coup de pied de lokdu"] = {
1253988,
},
["Cris des défunts"] = {
1253996,
1254175,
1254200,
1259729,
1259731,
1259733,
},
["Coup de griffe"] = {
1254004,
},
["Souffrance éternelle"] = {
1254010,
1254016,
1254025,
1254043,
},
["Déflagration de banane !"] = {
1254013,
1254050,
},
["Ailes du Vide"] = {
1254020,
1270742,
},
["Crachat de sang"] = {
1254023,
},
["No Time to Paws"] = {
1254034,
},
["Poursuite du prédateur"] = {
1254035,
},
["12.0.5 Event - Prop Hunt - Controller Bunny - Area - Circle Visual"] = {
1254047,
},
["12.0.5 Event - Prop Hunt - Controller Bunny - Area - Hide - Circle Visual"] = {
1254049,
},
["Piège de banane"] = {
1254052,
},
["[DNT] Override Name: Kalgorg"] = {
1254055,
},
["Projection de boue"] = {
1254058,
1254060,
1254062,
1254063,
1254067,
},
["Héritage du ciel de minuit"] = {
1254061,
},
["[DNT] Summoning Boss"] = {
1254070,
1254075,
1254082,
1254085,
1254095,
1254097,
},
["[DNT] Pistol Visual"] = {
1254071,
},
["Tours d’éther"] = {
1254074,
1254078,
},
["Invocation de seigneur du Vide"] = {
1254080,
},
["Projection fracturée"] = {
1254081,
1254086,
},
["Giclée de boue"] = {
1254084,
},
["Fracture de l’ombre"] = {
1254088,
1254299,
},
["Harmonisation avec le Néant"] = {
1254092,
},
["Abandon d’essence"] = {
1254096,
1257268,
1284797,
},
["Récupérer un tonneau de Boralus"] = {
1254099,
},
["Récupérer une bibliothèque d’eaugure"] = {
1254100,
},
["Récupérer un bureau en bois couvert"] = {
1254101,
},
["Récupérer un bureau en bois solide"] = {
1254102,
},
["Récupérer un sac de kafa torréfié ouvert"] = {
1254104,
1262468,
},
["Récupérer un sac de kafa torréfié scellé"] = {
1254105,
},
["Récupérer une machine à café de Dalaran"] = {
1254106,
},
["Récupérer une cruche trolle purifiée"] = {
1254107,
},
["Collecter un vase en corne amani"] = {
1254108,
},
["Collecter un coupe en corne amani"] = {
1254109,
},
["Récupérer une pergola fongique"] = {
1254110,
},
["Balise de phase sancteforge"] = {
1254117,
1254118,
},
["Effondrement de singularité"] = {
1254159,
1254410,
1254411,
},
["Quenottes-des-Mers"] = {
1254162,
},
["Dagues ombreuses"] = {
1254163,
},
["Prolifération fracturée"] = {
1254169,
},
["[DNT] Fish"] = {
1254171,
},
["12.0 Delves - TwilightsBlade02 - V02 - Intro Enemy: Reset (Hufton)"] = {
1254190,
},
["Lutte de l’ombre"] = {
1254191,
1254204,
},
["Sire Glisselot"] = {
1254201,
},
["Retraite stable"] = {
1254202,
},
["May la Poissonnière"] = {
1254207,
},
["Vibriss Lissé"] = {
1254208,
},
["[DNT] Scale +50%"] = {
1254209,
},
["Tisseterre"] = {
1254210,
},
["Ève Lève-Flot"] = {
1254212,
},
["Bob Lécailleur"] = {
1254213,
},
["[DNT] Give Me Swirly Ball"] = {
1254218,
},
["[DNT] Void Rift Decal"] = {
1254226,
},
["Dématérialisation erratique"] = {
1254239,
},
["Jaillissement entravant"] = {
1254240,
1254241,
},
["Rejet du Vide"] = {
1254248,
1255700,
},
["[DNT] Area Trigger Cosmetic"] = {
1254249,
1292649,
},
["Larmes de L’ura"] = {
1254250,
1254257,
1254258,
1254259,
1254262,
},
["Void Portal Summon: Void Being [DNT]"] = {
1254260,
},
["Fléchette du Vide"] = {
1254261,
},
["Dagues du toucher de la mort"] = {
1254265,
},
["Fracas d’étoile"] = {
1254291,
1254292,
1254293,
1254297,
},
["Faiscendre"] = {
1254307,
1254310,
},
["Cosmetic - Fireball Always misses current Target"] = {
1254313,
},
["Read Scroll [DNT]"] = {
1254317,
},
["[DNT] Seal"] = {
1254319,
},
["[DNT] Seal!!"] = {
1254334,
},
["Apprendre Esquive"] = {
1254335,
},
["Trahison étherée"] = {
1254337,
1254340,
1254351,
1254352,
1254434,
1254445,
},
["Cristal de gangrecœur instable"] = {
1254339,
1255200,
1266821,
},
["Énergie projetée"] = {
1254343,
},
["[DNT] Victory!"] = {
1254349,
1254357,
1254371,
1254374,
1254936,
},
["(PH LEGION REMIX MOUNT)"] = {
1254363,
},
["12.0.5 Event - Prop Hunt - Furniture - Can Grab More"] = {
1254366,
},
["12.0.5 Event - Prop Hunt - Furniture - Can Drop"] = {
1254367,
},
["Propulsion ombreuse"] = {
1254370,
},
["Hurlement effrayant"] = {
1254373,
},
["Terratracien maléficié"] = {
1254376,
},
["Compagnon de Gardienne"] = {
1254381,
},
["Vase cosmique"] = {
1254392,
},
["[DNT]Inactive Book"] = {
1254393,
},
["Œuf de terratracien"] = {
1254394,
},
["Lancer de terratracien"] = {
1254399,
},
["Voie des Coursevent"] = {
1254400,
},
["Interrupt [DNT]"] = {
1254402,
},
["Periodic [DNT]"] = {
1254404,
},
["Talking [DNT]"] = {
1254405,
},
["Masses tourmentées"] = {
1254441,
},
["12.0.5 Event - Prop Hunt - Furniture - Walking"] = {
1254454,
},
["Rasement de la Cicatrice du Vide"] = {
1254455,
1254456,
1254457,
1254561,
1254583,
1254769,
1286394,
1286397,
},
["[DNT] Boo!"] = {
1254458,
1254459,
1254467,
1254468,
1254469,
1254485,
1254501,
1254502,
1254503,
1254922,
1254923,
},
["[DNT] Kids Keep Talking 01"] = {
1254470,
},
["[DNT] Kids Keep Talking 02"] = {
1254471,
},
["[DNT] Kids Keep Laughing"] = {
1254472,
},
["[DNT] Kid Done Laughing"] = {
1254473,
},
["[DNT] Kid Done Talking 02"] = {
1254474,
},
["[DNT] Kid Done Talking 01"] = {
1254476,
},
["[DNT] Delay While Moving - 1 sec"] = {
1254481,
},
["[DNT] Done Delaying"] = {
1254482,
},
["[DNT] Random Delay Dummy Aura 1-3 Seconds"] = {
1254483,
},
["[DNT]Animate Codex"] = {
1254493,
},
["[DNT] Fragile Supplies"] = {
1254511,
},
["Que tout brûle"] = {
1254512,
},
["Garde des Voies temporelles"] = {
1254513,
},
["Gelée amalgamée"] = {
1254514,
},
["Prop Hunt - Get Furniture - Tombstone"] = {
1254515,
},
["Marque de survie"] = {
1254519,
},
["Protection gélatineuse"] = {
1254520,
},
["[DNT] Destroy Explosion"] = {
1254522,
},
["Surcharge des arcanes !"] = {
1254525,
},
["Debug Test"] = {
1254530,
},
["Orbe de ravitaillement"] = {
1254534,
1254570,
1254577,
1254752,
},
["[DNT] Ping Arcane Charge Summon"] = {
1254535,
},
["[DNT]Bookcase Sparkle"] = {
1254536,
},
["[DNT]Book Missile"] = {
1254542,
1254544,
1254554,
},
["[DNT]Summon Arcane Tome"] = {
1254543,
},
["[DNT] Summon Arcane Charge on Death"] = {
1254547,
},
["Voie du sombre abandon"] = {
1254551,
},
["Voie de la peste inflexible"] = {
1254555,
},
["Voie de la cime suprême"] = {
1254557,
},
["Voie des profondeurs caverneuses"] = {
1254559,
},
["Voie du noyau fracturé"] = {
1254563,
},
["Hurlement funeste"] = {
1254566,
1254569,
},
["[DNT] Spawn Drust Native Female"] = {
1254568,
},
["Voie de la dévotion à la magie"] = {
1254572,
},
["[DNT]RP Fighting"] = {
1254587,
},
["Apparition de cristaux"] = {
1254592,
},
["[DNT] Mysterious Iridescence - Contagion Checker"] = {
1254593,
},
["Libération d’énergie"] = {
1254595,
},
["[DNT] Outro"] = {
1254597,
1261353,
1261406,
1261408,
1269083,
1269115,
},
["Récupérer une chaise rembourrée de l’amirauté"] = {
1254602,
},
["Récupérer une clôture de Boralus"] = {
1254603,
},
["Récupérer un piquet de Boralus"] = {
1254604,
},
["Récupérer une caisse de transport des Portvaillant"] = {
1254605,
},
["Récupérer une petite table Écope & Cabine"] = {
1254606,
},
["Récupérer une grande table Écope & Cabine"] = {
1254607,
},
["Récupérer un chandelier de l’amiral"] = {
1254608,
},
["Récupérer une penderie Écope & Cabine"] = {
1254609,
},
["Récupérer une bibliothèque coque de proue"] = {
1254610,
},
["Récupérer un poulailler de Brennadam"] = {
1254611,
},
["Récupérer une lanterne de l’amirauté en cuivre"] = {
1254612,
},
["Récupérer un broyeur de Brennadam"] = {
1254613,
},
["Récupérer une pompe à eau chantorage"] = {
1254614,
},
["Récupérer un fourneau chantorage"] = {
1254615,
},
["Récupérer un emblème de Tiragarde"] = {
1254616,
},
["Récupérer une étagère de livres de Boralus"] = {
1254617,
},
["Récupérer une étagère de livres double d’eaugure"] = {
1254618,
},
["Récupérer un lit de l’amiral"] = {
1254619,
},
["Récupérer une chaise Écope & Cabine"] = {
1254620,
},
["Récupérer un chandelier à suspension basse de l’amiral"] = {
1254621,
},
["Récupérer une tonnelle pliante de Boralus verte"] = {
1254623,
},
["Bénédiction radieuse"] = {
1254624,
},
["Récupérer une torche encadrée du cap Fondateur"] = {
1254625,
},
["Récupérer une vieille clôture longue du cap Fondateur"] = {
1254626,
},
["Récupérer une vieille clôture du cap Fondateur"] = {
1254627,
},
["Récupérer un piquet du cap Fondateur"] = {
1254628,
},
["Récupérer un vieux piquet du cap Fondateur"] = {
1254629,
},
["Carnet de notes d’incantation"] = {
1255549,
1255551,
1255552,
},
["Récupérer un moulin à eau du cap Fondateur"] = {
1254630,
},
["Prime de chasse au trésor"] = {
1254631,
1293799,
},
["Récupérer une clôture brisée du cap Fondateur"] = {
1254632,
},
["Récupérer une vieille clôture brisée du cap Fondateur"] = {
1254633,
},
["Disenchant [DNT]"] = {
1254634,
},
["Marée noire"] = {
1254635,
1263253,
1263255,
1263256,
1285719,
1287074,
},
["Récupérer une assise moelleuse"] = {
1254636,
},
["Embrasement de noyau solaire"] = {
1254638,
1257988,
1257989,
},
["Récupérer un bassin fongique de jardin luxuriant"] = {
1254639,
},
["Prisme d’éruption solaire"] = {
1254640,
1255504,
},
["Globule en putréfaction"] = {
1254641,
1257925,
1257969,
},
["Puits tonitruant"] = {
1254642,
1254644,
},
["Désobéissance éveillée"] = {
1254651,
},
["[DNT] Lost Balloon pt. 1"] = {
1254664,
},
["[DNT] Lost Balloon pt. 2 - Maintain Summon"] = {
1254665,
},
["Chakram à ricochets"] = {
1254666,
},
["[DNT] Lost Balloon pt. 3"] = {
1254667,
},
["[DNT] Lost Balloon pt. 4 - Returned Balloon"] = {
1254668,
},
["Serre embrasée"] = {
1254671,
1254672,
},
["Aurore flamboyante"] = {
1254673,
},
["[DNT] Lost Balloon pt. 5 - Balloon Pickup Trigger"] = {
1254674,
},
["[DNT] Lost Balloon pt. 6 - Balloon Invisibility Aura"] = {
1254675,
},
["Griffes du vent"] = {
1254676,
1254677,
},
["Vent courroucé"] = {
1254678,
1254679,
},
["[DNT] Lost Balloon pt. 7 - Cosmetic NPC Summon"] = {
1254680,
},
["[DNT] Grant Kill Credit in Radius: Good Neighbor [20]"] = {
1254681,
},
["Trombechant"] = {
1254682,
1254683,
1254684,
1254685,
},
["[DNT] Brain Channel - Applaud Anim - 3 sec"] = {
1254692,
},
["[DNT] Summon Invasive Roots"] = {
1254693,
},
["Réparer le mécano-tank"] = {
1254695,
},
["[DNT] Launch Quest - HWT"] = {
1254696,
},
["[DNT] Oil Spill Cooldown"] = {
1254698,
},
["Élixir fuyant"] = {
1254699,
1254700,
1261065,
},
["[DNT] Suspicious Rock"] = {
1254701,
},
["[DNT] Ping Rock"] = {
1254702,
},
["[DNT] Highlight Spectral Sight"] = {
1254703,
},
["[DNT] Summon Bonus Power"] = {
1254705,
1254765,
1254920,
1254930,
},
["Zèle de minuit"] = {
1254711,
1254712,
},
["Nightborne Seamless Transfer Screen Effect (DNT)"] = {
1254713,
},
["Pluie régénérante"] = {
1254714,
},
["Rempart du Crépuscule"] = {
1254715,
1254718,
},
["[DNT] Dirt Cosmetic"] = {
1254717,
1254753,
},
["Voile de la tombée du jour"] = {
1254722,
1254929,
},
["[DNT] Quest Complete, Push Quest"] = {
1254723,
},
["Dévotion du Crépuscule"] = {
1254724,
1254891,
},
["Œil de révélation"] = {
1254731,
1254733,
1254751,
1254754,
1254755,
},
["[DNT] Kill Credit - Item Purchased"] = {
1254734,
},
["[DNT] Q03 - Quest Abandon"] = {
1254736,
},
["[DNT] Lockbox Destroyed"] = {
1254737,
},
["[TEST] Mysterious Opalescent Iridescence"] = {
1254749,
},
["12.0.5 Event - Prop Hunt - Controller Bunny - Area - Enter Scenario Only"] = {
1254759,
},
["Frappe paranoïaque"] = {
1254760,
},
["Salve de traits d’époque"] = {
1254761,
1255423,
},
["12.0.5 Event - Prop Hunt - Controller Bunny - Area - Hide And Seek Only"] = {
1254764,
},
["[DNT] Stealth"] = {
1254773,
},
["Fragment de clé de coffre"] = {
1254774,
},
["12.0 Delves - TwilightsBlade02 - V03 - Entangler: Spawn Spell"] = {
1254776,
},
["Récure le sol (avec éponge et bulles) (Haranir)"] = {
1254778,
},
["[DNT] Arcane Blistercreep Cosmetic"] = {
1254781,
},
["Ruée de griffes"] = {
1254816,
},
["Éclair d’entrave"] = {
1254817,
},
["TEST - Material Orb"] = {
1254821,
},
["Fureteur lumecœur"] = {
1254822,
},
["Déclassement"] = {
1254825,
},
["12.0.5 Event - Prop Hunt - Prop - Hiding (invis to non hiders)"] = {
1254831,
},
["[TEST] Mysterious Opalescent Aura"] = {
1254835,
},
["Téléportation : flèche de Coursevent"] = {
1254840,
},
["Chant infini"] = {
1254841,
1254843,
1255203,
1255204,
},
["[DNT] Storm LT Cosmetic Spawning"] = {
1254842,
1254845,
},
["Récupérer un puits chantorage en cuivre"] = {
1254844,
},
["Récupérer un coffre au trésor de Tiragarde"] = {
1254846,
},
["Récupérer un rideau vert de Portvaillant"] = {
1254847,
},
["Récupérer un bougeoir d’eaugure en cuivre"] = {
1254848,
},
["Surprise d’équipement de l’expédition scientifique k’areshi"] = {
1254850,
},
["Récupérer des rideaux maintenus sur la droite en cuir"] = {
1254852,
},
["Lier la clé mythique au donjon Flèche de Coursevent"] = {
1254855,
},
["Nova dévorante"] = {
1254856,
},
["Impact intense"] = {
1254857,
},
["Récupérer une porte d’entrée du cap Fondateur"] = {
1254859,
},
["Choix de zone fait"] = {
1254861,
},
["Réinitialisation de choix de zone"] = {
1254863,
},
["[DNT]Deathless Chest Interaction Aura"] = {
1254875,
},
["[DNT]Cancel Deathless Chest Aura"] = {
1254876,
},
["Surplus des recherches"] = {
1254877,
1254878,
1254879,
1254880,
},
["[DNT] Riding Yak Pack Aura"] = {
1254881,
},
["Vents chauds d’été"] = {
1254882,
1254961,
1256928,
1256929,
1256930,
1256932,
},
["Tenir une poule"] = {
1254883,
},
["[DNT] Riding Yak - Summon"] = {
1254885,
},
["Entaille du Crépuscule"] = {
1254886,
1255244,
1255245,
},
["[DNT] Riding Yak - Maintain Summons"] = {
1254887,
1287215,
},
["[DNT] Grab Hen"] = {
1254888,
},
["Puissance crépusculaire"] = {
1254889,
1254890,
},
["[DNT] Hen Hop On"] = {
1254893,
},
["[DNT] Boss Temp Invis"] = {
1254895,
},
["Explosion de néant"] = {
1254900,
1254910,
1254927,
1266971,
},
["[DNT] Riding Yak - Aura Removals"] = {
1254901,
},
["Plein de gelée"] = {
1254907,
1266464,
},
["Zone de néant"] = {
1254908,
1254909,
1256000,
1256013,
1256014,
1256045,
1286512,
1287010,
1287014,
},
["Compteur de poules"] = {
1254911,
},
["[DNT] Remove Hen Driver Buff Stack"] = {
1254912,
},
["Récupérer le tableau « Le grand exarque »"] = {
1254913,
},
["Récupérer le tableau « La forestière du Vide »"] = {
1254914,
},
["Récupérer le tableau « La messagère »"] = {
1254915,
},
["Récupérer le tableau « Le Rédempteur »"] = {
1254916,
},
["[dnt] Crystalline Vessel visuals"] = {
1254917,
},
["[DNT] Riding Hen Anim Replacement"] = {
1254919,
},
["[DNT] Riding Yak - Override"] = {
1254921,
},
["[DNT] Remove Hen Holder"] = {
1254924,
},
["Est un personnage lanceur de sorts"] = {
1254931,
},
["Appel totémique"] = {
1254933,
1254934,
1254948,
},
["[DNT] Ping Nomi"] = {
1254939,
},
["[dnt] Cast Ritual Override Aura"] = {
1254943,
},
["[DNT] Deposit Candy"] = {
1254946,
},
["Incantation de magie rituelle"] = {
1254947,
1255180,
},
["Incantation rituelle"] = {
1254949,
},
["[DNT] Salute"] = {
1254950,
},
["12.0 Delves - TwilightsBlade02 - V03 - Bound Loa: Xray Vision (Hufton)"] = {
1254952,
},
["Incinérer les racines"] = {
1254955,
},
["Tir précis enflammé"] = {
1254956,
},
["[DNT] Berry Cluster"] = {
1254958,
},
["Rattrapage"] = {
1254960,
},
["Ramassage de baies"] = {
1254962,
1255266,
},
["[DNT] Splat Spill"] = {
1255148,
},
["Cosmetic - SitMedium and Talk Breakable [DNT]"] = {
1255149,
},
["[DNT] Berry Splat Spill"] = {
1255150,
},
["[DNT] Trapped Aura"] = {
1255151,
},
["Rayon néfaste"] = {
1255152,
1261439,
1278899,
},
["Quitter le résumé"] = {
1255153,
},
["Quitter le rattrapage"] = {
1255154,
1255155,
1271820,
},
["Vertical Beam Cosmetic"] = {
1255157,
},
["Satiété du Vide"] = {
1255158,
},
["Panthère MK-0 prototype mécanique"] = {
1255159,
},
["Fontaine des Ombres"] = {
1255161,
1255167,
1255172,
1255444,
},
["Orb Visual [DNT]"] = {
1255162,
},
["Orb Transform [DNT]"] = {
1255163,
1255188,
1255189,
1255190,
1255191,
},
["Contorsion temporelle"] = {
1255166,
},
["Tir de dispersion explosif"] = {
1255170,
1255171,
1255174,
},
["Panthère MK-0 prototype d’acier"] = {
1255179,
},
["Chauve-souris suspendue"] = {
1255182,
},
["[dnt] Fettered Domanaar Dies"] = {
1255185,
},
["Marche de Bellamy"] = {
1255193,
},
["Texte volé"] = {
1255197,
},
["Appel de faucon-dragon"] = {
1255202,
1255206,
},
["Récupérer un coffre de stockage démoniaque"] = {
1255212,
},
["Récupérer une cloche marine de Boralus"] = {
1255213,
},
["Récupérer un tapis encadré de Dornogal"] = {
1255214,
},
["Récupérer un plan de travail de Lumepierre"] = {
1255215,
},
["Récupérer un siège inclinable de Sourceroc"] = {
1255216,
},
["Récupérer un bain de Sourceroc"] = {
1255217,
},
["Tempête d’obsidienne"] = {
1255218,
},
["Pile de textes volés"] = {
1255219,
1255220,
},
["Housing Decor Placeholder"] = {
1255221,
},
["Piège d’arène"] = {
1255225,
},
["[DNT] Winter Veil Power Up"] = {
1255232,
1256135,
1262135,
},
["[DNT] Immune to Charging Thornmaw"] = {
1255233,
},
["Impact des baies"] = {
1255234,
},
["Lancer de baie"] = {
1255235,
},
["[DNT] On Jump Passenger Aura"] = {
1255236,
1277951,
},
["Faucon-dragon mande-flamme"] = {
1255237,
1255239,
},
["[DNT] Bee Hive"] = {
1255238,
},
["Drake de l’Aile-du-Néant de l’étincelle stellaire"] = {
1255246,
},
["Téléportation vers les cavernes de Maisara"] = {
1255247,
},
["Lier la clé mythique au donjon Cavernes de Maisara"] = {
1255252,
},
["[DNT] Remove On Jump Auras"] = {
1255263,
},
["Vainqueur couvepeste gangrebrisé"] = {
1255264,
},
["Catch Up - Return (DNT)"] = {
1255272,
1255273,
},
["[DNT] 1 Hen"] = {
1255274,
},
["[DNT] 2 Hen"] = {
1255275,
},
["[DNT] 3 Hen"] = {
1255276,
},
["Essence liée à Aln"] = {
1255277,
1255460,
},
["Lianes chatoyantes enchevêtrées"] = {
1255278,
1255296,
1255333,
1255357,
1255367,
},
["Conversation du premier ancrage"] = {
1255280,
1255281,
1255282,
},
["Pousser une brouette"] = {
1255304,
},
["Balafre radieuse"] = {
1255310,
1255389,
1257746,
1277597,
},
["Sorbe de rivière"] = {
1255331,
},
["Don de la floraison"] = {
1255332,
},
["hantise"] = {
1255334,
},
["[DNT] - Destroy Items"] = {
1255342,
},
["[DNT]Arakkoa Chakram Weapon Aura"] = {
1255355,
},
["AI Brain - Generic - Spell Visual: Submerge w/ Delay (Hufton)"] = {
1255356,
1286856,
},
["[DNT] Trap Disarmed"] = {
1255364,
},
["Lier la clé mythique au donjon Fosse de Saron"] = {
1255365,
},
["Téléportation : fosse de Saron"] = {
1255366,
},
["Grigris portés"] = {
1255369,
1255670,
},
["{DNT} Teleport to Anduin"] = {
1255381,
},
["Attache du Vide"] = {
1255390,
1269545,
},
["Téléportation : point-nexus Xenas"] = {
1255391,
},
["12.0.5 Event - Prop Hunt - Furniture - In Scenario"] = {
1255395,
},
["Lier la clé mythique au donjon Point-nexus Xenas"] = {
1255396,
},
["Insensible à la perte de contrôle"] = {
1255397,
},
["Butin de grigri"] = {
1255398,
1255400,
1255401,
1255405,
1255406,
1255407,
1255409,
},
["[DNT]On Enter Charge"] = {
1255404,
1255408,
},
["Gnôle curative brutale de bastonneur"] = {
1255411,
},
["[DNT] Mecha Chicken Boost"] = {
1255412,
},
["12.0.5 Event - Prop Hunt - Furniture - NOT Walking"] = {
1255422,
},
["Lier la clé mythique au donjon Terrasse des Magistères"] = {
1255430,
},
["Tonique de Force pour combat de bastonneur"] = {
1255432,
},
["Téléportation : terrasse des Magistères"] = {
1255433,
},
["Tonique d’Agilité pour combat de bastonneur"] = {
1255439,
},
["Tonique d’Intelligence pour combat de bastonneur"] = {
1255440,
},
["Récupérer une torche sur pied du cap Fondateur"] = {
1255442,
},
["Récupérer un pot ficelé de Tranchevent"] = {
1255443,
},
["Récupérer un trône gravé terrestre"] = {
1255445,
},
["Récupérer un banc de Landefrey"] = {
1255446,
},
["Récupérer une bibliothèque de Dornogal"] = {
1255447,
},
["Récupérer une plateforme de repos de la Randonneraie"] = {
1255448,
},
["Druide gangrené forme Aile-du-mépris"] = {
1255451,
},
["Marteau zélé"] = {
1255452,
},
["Ténèbres frémissantes"] = {
1255454,
1255455,
1255457,
},
["Loup-faucon gangrebrisé"] = {
1255456,
},
["Disque de l’archimage gangrebrisé"] = {
1255463,
},
["[DNT]Spawn anim"] = {
1255464,
},
["Justice imminente"] = {
1255466,
1255468,
1255469,
},
["Compagnon du grand maître gangrebrisé"] = {
1255467,
},
["Destrier du généralissime gangrebrisé"] = {
1255471,
},
["Veilleur de grand prêtre gangrebrisé"] = {
1255475,
},
["Présage gangrebrisé de la lame-de-l’ombre"] = {
1255477,
},
["Tempête gangrebrisée du long-voyant"] = {
1255478,
},
["Destrier de l’effroi de l’âme du Néant gangrebrisée"] = {
1255480,
},
["Wyrm de guerre gangrebrisé"] = {
1255482,
},
["Formation de vol"] = {
1255483,
1255668,
1255832,
1255833,
1255835,
1255836,
1255837,
},
["Summon Voidwalkers [DNT]"] = {
1255486,
1255487,
1255488,
},
["Récupérer une lanterne de Bordechute"] = {
1255490,
},
["Récupérer un siège de Landefrey"] = {
1255491,
},
["Récupérer une table de Landefrey"] = {
1255492,
},
["Récupérer un brasero de Dornogal"] = {
1255493,
},
["Récupérer une lanterne suspendue de Dornogal"] = {
1255494,
},
["Récupérer un bougeoir suspendu de Dornogal"] = {
1255495,
},
["Récupérer un réverbère de sentinelle de la galerie Primaire"] = {
1255496,
},
["Roule-neige"] = {
1255498,
},
["Kill Credit and Cancel Scene [DNT]"] = {
1255502,
},
["Menace accablante"] = {
1255527,
1255528,
},
["Image vacillante"] = {
1255530,
1255531,
1255533,
1255550,
1255556,
1269039,
1269222,
1271951,
},
["[DNT] Jewelry Equipped"] = {
1255532,
},
["[DNT] Horde - Kun Lai - Climbing Gear"] = {
1255534,
},
["Enchantement inachevé estudiantin"] = {
1255535,
1255542,
1255545,
},
["[DNT] Horde - Kun Lai - Collectable Items"] = {
1255536,
},
["[DNT] Horde - Kun Lai - Starter Handhold"] = {
1255537,
},
["12.0 Delves - Lightbloom - NPCs Interact - Ad on Aura: Roar & Cower (Hufton)"] = {
1255538,
},
["[DNT] Alliance - Kun Lai - Climbing Gear"] = {
1255539,
},
["[DNT] Alliance - Kun Lai - Collectable Items"] = {
1255540,
},
["[DNT] Alliance - Kun Lai - Starter Handhold"] = {
1255541,
},
["Projection de flammes"] = {
1255547,
},
["[DNT] PDE Reset"] = {
1255548,
},
["Texte antique copié"] = {
1255553,
1255554,
1255589,
1255590,
},
["[DNT] Thornmaw Path Marker"] = {
1255555,
},
["Est un personnage massacreur"] = {
1255559,
},
["Tempête du croisé"] = {
1255567,
},
["Entracte 1"] = {
1255568,
1255571,
},
["Entracte 2"] = {
1255572,
1255573,
},
["Entracte 3"] = {
1255574,
1255575,
},
["Vide crissant"] = {
1255579,
1255680,
1255683,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
