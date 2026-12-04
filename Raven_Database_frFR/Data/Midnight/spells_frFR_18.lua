local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "frFR" then return end

local spells = {
["Polyvalence maudite"] = {
445383,
448326,
448327,
448328,
},
["Hâte scintillante"] = {
445384,
455488,
},
["Art lié à la pierre"] = {
445385,
449111,
449112,
449113,
449114,
},
["Chant de grâce ailée"] = {
445386,
449735,
449736,
449737,
},
["Coups critiques radieux"] = {
445387,
},
["Hâte maudite"] = {
445388,
448334,
448335,
448336,
},
["Chant de rapidité d’enfouissement"] = {
445389,
449743,
449744,
449752,
},
["Glamour enjoué : Sacrenuit"] = {
445390,
1236476,
},
["Glamour enjoué : Draeneï"] = {
445391,
1236465,
},
["Murmure d’évitement cuirassé"] = {
445392,
},
["Chant des crocs aspirants"] = {
445393,
449739,
449740,
449741,
},
["Coups critiques maudits"] = {
445394,
448337,
448338,
448339,
},
["Concentré de concentration"] = {
445395,
},
["Marche de la défense"] = {
445396,
},
["Glamour enjoué : Worgen"] = {
445397,
1236484,
},
["Ingéniosité algarie"] = {
445398,
},
["Écu abîmé enchanté de messagère"] = {
445399,
},
["Glamour enjoué : Nain sombrefer"] = {
445400,
1236463,
},
["Parure illusoire : radiance"] = {
445401,
463680,
},
["Glamour enjoué : Nain"] = {
445402,
1236466,
},
["Autorité de la résolution ardente"] = {
445403,
449209,
449210,
449211,
449212,
449213,
},
["Maîtrise du canon à eau extrême !"] = {
445408,
},
["Cris stridents"] = {
445410,
445413,
},
["Voie du vaisseau amiral arathi"] = {
445414,
},
["Voie de la Sublimation nérubienne"] = {
445416,
},
["Voie de la ville en ruine"] = {
445417,
},
["Voie du port assiégé"] = {
445418,
464256,
},
["Appel d’ailes-stridentes"] = {
445421,
445425,
445524,
445583,
},
["Vide affamé d’Alleria"] = {
445423,
},
["Voie de la forteresse du Crépuscule"] = {
445424,
},
["[DNT] Dread in the Den - Escape Aura"] = {
445427,
},
["Botte sureki"] = {
445434,
},
["Voie de l’hydromellerie enflammé"] = {
445440,
},
["Voie des bougies de protection"] = {
445441,
},
["Voie des chevaucheurs de tempête déchus"] = {
445443,
},
["Voie de la révérence de la Lumière"] = {
445444,
},
["Enchantement test : MM"] = {
445445,
},
["Fouisseur chitineux"] = {
445450,
},
["[DNT] Berrund Summon Maintain"] = {
445469,
},
["Toile de suspension"] = {
445470,
445865,
459512,
464917,
},
["[DNT] Summon: Berrund"] = {
445471,
},
["Throw Rubble [DNT]"] = {
445473,
},
["Barrage sureki"] = {
445475,
},
["[DNT] Stop Berrund"] = {
445476,
},
["Nectar de cendres"] = {
445479,
456574,
},
["Un peu d’allant"] = {
445480,
456575,
462148,
},
["Milkshake Éboulement"] = {
445482,
456413,
},
["Petite douceur collante"] = {
445483,
456577,
},
["Bougie en sucre fondue"] = {
445484,
456363,
},
["[DNT] Start Berrund"] = {
445485,
},
["Bébé arachnoïde"] = {
445486,
},
["Fileur nérubien"] = {
445487,
},
["Trotteuse malade"] = {
445488,
},
["Cavaleur de mousse"] = {
445493,
},
["Conversion de Sang noir"] = {
445499,
},
["[DNT] Crawling Brawl Protection"] = {
445500,
},
["[DNT] Maintain Summon - Lisky"] = {
445502,
},
["Maintain Summon - Lisky [DNT]"] = {
445503,
},
["Désolation des Dragons : aura du scénario des grenouilles"] = {
445512,
},
["[DNT] Despawn Summons"] = {
445515,
1263413,
},
["Tonneau explosif arathi"] = {
445516,
},
["Generic Cart Explode Despawn [DNT]"] = {
445521,
445562,
445568,
},
["[DNT] Finale Client Scene - Alleria Ability Kill Credit"] = {
445526,
},
["[DNT] Quest Accept Bundle"] = {
445529,
},
["Ping Zirix [DNT]"] = {
445533,
},
["Swarm Visuals [DNT]"] = {
445536,
},
["Un défi stimulant"] = {
445538,
1245827,
},
["Annulation de toutes les surbrillances"] = {
445546,
},
["Shake [DNT]"] = {
445547,
},
["Ajustement des défenses"] = {
445549,
},
["Incubation interrompue"] = {
445560,
},
["Delayed Shake [DNT]"] = {
445564,
},
["Chancre de l’Invisible"] = {
445570,
},
["Marteau oméga"] = {
445572,
445576,
},
["Essaim frénétique"] = {
445577,
},
["[DNT] Void Arrow Patch"] = {
445580,
},
["Traitement des ordures"] = {
445586,
445590,
445596,
445604,
445612,
446290,
446302,
446323,
465612,
},
["[DNT] Carrying Keg"] = {
445587,
},
["[DNT] Play Scene ZKR"] = {
445588,
},
["Forgesort aberrante"] = {
445593,
445619,
452030,
452037,
452057,
452059,
452060,
452061,
452062,
452063,
452064,
452065,
452066,
452067,
452068,
452069,
452070,
452071,
452072,
452073,
},
["[DNT] Webbed"] = {
445599,
},
["Light Maintain Aura - Nisa Cindersteel"] = {
445600,
1223719,
},
["Libération !"] = {
445601,
445602,
453357,
453358,
462633,
},
["Actualiser l’apparence de la cape"] = {
445605,
445607,
445608,
445609,
445610,
445611,
445613,
445614,
445615,
445617,
445618,
445620,
445634,
445635,
445636,
445637,
445638,
445639,
445640,
445641,
445642,
445643,
445644,
445645,
445646,
445647,
445648,
445649,
445650,
445651,
445652,
445653,
445654,
445655,
445656,
445657,
445658,
445659,
445660,
445661,
445662,
445663,
445664,
445665,
445666,
445667,
445668,
445670,
445671,
445672,
445673,
445674,
445675,
445676,
445677,
445678,
},
["[DNT] Clear Auras"] = {
445616,
1251808,
1284517,
1330881,
},
["Fils gloutons"] = {
445621,
445623,
},
["Précision titanesque"] = {
445625,
},
["[DNT] Despawn Nebb Guardian"] = {
445626,
},
["[DNT] Cleanup Auras"] = {
445627,
},
["Modificateurs de soins"] = {
445633,
1266070,
},
["[DNT] Alpha Complete"] = {
445679,
},
["Oblivion Wave - (Reuse)"] = {
445680,
445681,
445682,
},
["Sparring Aura: AttackUnarmed/CombatWound [DNT]"] = {
445692,
},
["[DNT] Throwing Junk Aura"] = {
445694,
},
["Summon Effect [DNT]"] = {
445697,
},
["<DNT> Area Trigger"] = {
445709,
445712,
445713,
463669,
},
["Desserrage"] = {
445711,
},
["Marteau de magma"] = {
445718,
},
["Écho radieux"] = {
445722,
450146,
450147,
450372,
450377,
450382,
450386,
450388,
450390,
450392,
},
["Clés de l’accord radieux ×5"] = {
445726,
},
["Défi de l’accord radieux"] = {
445727,
},
["[DNT] Spider Guardian Summon"] = {
445733,
},
["[DNT] Spider Guardian Summon Maintain"] = {
445734,
},
["Crachat gazeux"] = {
445764,
},
["Aura de traque"] = {
445767,
},
["Afflux de bulles"] = {
445771,
445772,
445776,
470590,
},
["Frénésie agitée"] = {
445774,
445805,
},
["Un baiser risqué"] = {
445784,
},
["[DNT] Hallowfall - Hidden Sound Aura"] = {
445786,
},
["[DNT] Caught by Candlefly"] = {
445787,
},
["[DNT] Scenario Reset Auras"] = {
445789,
},
["Despawn Trapper [DNT]"] = {
445792,
},
["Essence fragmentée"] = {
445798,
462700,
462704,
464756,
1235733,
},
["Essence fragmentée : Ingéniosité"] = {
445802,
1239983,
},
["Poulet arathi"] = {
445803,
},
["Bond carnassier"] = {
445804,
445807,
445808,
445810,
445829,
451792,
451793,
},
["Frappes engluées"] = {
445806,
},
["Invocation du poing fort tranche-monde"] = {
445814,
},
["Poulet des prés"] = {
445815,
},
["Tiberius"] = {
445823,
},
["Haricot"] = {
445824,
},
["Impact de nuages de poussière (géant)"] = {
445825,
},
["Vanille"] = {
445826,
},
["Désolation des Dragons : utilisation de l’emote montrer"] = {
445827,
},
["Argos"] = {
445828,
},
["[DNT] Send Event + Despawn"] = {
445831,
469287,
},
["Accumulation alchimique"] = {
445833,
445844,
},
["Illusion noyée"] = {
445834,
445840,
445854,
},
["Conséquence alchimique"] = {
445835,
},
["Transformation d’homme invisible"] = {
445839,
},
["Invocation du dos solide tranche-monde"] = {
445842,
},
["Invocation du sage tranche-monde"] = {
445843,
},
["[DNT] Start Convo 1"] = {
445845,
},
["[DNT] Start Convo 2 Faerin"] = {
445847,
},
["[DNT] Start Convo 3 Alleria"] = {
445848,
},
["[DNT] Start Convo 4 End"] = {
445849,
},
["Illusions noyées"] = {
445851,
445860,
},
["Essence fragmentée : Inventivité"] = {
445852,
1239986,
},
["Quitter la Rétribution"] = {
445855,
},
["Summon Spider [DNT]"] = {
445856,
},
["Essence fragmentée : Fabrication multiple"] = {
445857,
1239984,
},
["Symphonie de la sommité des nuées"] = {
445858,
},
["[DNT] Shine On"] = {
445859,
},
["[DNT]Stomp Barrage"] = {
445862,
445863,
},
["Sombre harmonie"] = {
445866,
},
["[DNT]Beam"] = {
445869,
},
["Canon à eau extrême P.K."] = {
445874,
},
["Vapeur écumante"] = {
445877,
445880,
460354,
463215,
},
["Sombre prix"] = {
445878,
},
["Transformation en damoiselle du lac du Frêne"] = {
445881,
},
["Porcs fangeux"] = {
445882,
445885,
},
["Pompe à fumée de Tocard"] = {
445884,
445893,
450865,
},
["Invocation du capitaine tranche-monde"] = {
445887,
},
["Salve d’échines"] = {
445890,
445901,
445904,
445917,
445918,
},
["Invocation de la commandante Artrude"] = {
445899,
},
["<DNT> Fog Test"] = {
445900,
},
["Lâcher de couteau"] = {
445906,
},
["Canon à eau extrême P.R."] = {
445919,
},
["Pourriture abyssale"] = {
445920,
445921,
453345,
},
["Canon à eau extrême Y.L."] = {
445924,
},
["Sélecteur de canon à eau extrême"] = {
445930,
},
["Embuscade du Vide"] = {
445932,
445933,
446041,
446043,
1234018,
},
["Poison fauchecœur"] = {
445935,
},
["Affichage de canon à eau extrême"] = {
445938,
},
["Série de victimes"] = {
445943,
462139,
},
["Instincts draconiques"] = {
445958,
445959,
},
["Gestation accélérée"] = {
445962,
445963,
446641,
},
["Ensemble : costume de chevaucheur de tempête profonde"] = {
445965,
},
["Ensemble : costume de chevaucheur de tempête frénétique"] = {
445966,
},
["Ensemble : costume de chevaucheur de tempête remarquable"] = {
445967,
},
["Ensemble : costume de chevaucheur de tempête étincelante"] = {
445968,
},
["Ensemble : costume de chevaucheur de tempête brillante"] = {
445969,
},
["Ensemble : costume de chevaucheur de tempête électrocutante"] = {
445970,
},
["[DNT] Collect Stormrider Color Variants - Normal"] = {
445971,
},
["[DNT] Collect Stormrider Color Variants - Mythic"] = {
445972,
},
["Infestation de mites"] = {
445973,
446111,
},
["Pompe à fumée"] = {
445977,
445978,
445979,
450624,
450673,
454602,
},
["Torche vacillante"] = {
445981,
},
["Torche mourante"] = {
445982,
},
["Arsenal : marteaux-tempête sombres de chevaucheur de tempête"] = {
445983,
},
["Conversation Aura - Sitting: Talk Only [DNT]"] = {
445986,
},
["Forgotten Shadecaster"] = {
445989,
445997,
446014,
},
["Arsenal : marteaux-tempête de bronze de chevaucheur de tempête"] = {
445990,
},
["Bonus d’expérience"] = {
445991,
445993,
452720,
452721,
452722,
452723,
452724,
452725,
463056,
1228143,
},
["Arsenal : marteaux-tempête argentés de chevaucheur de tempête"] = {
445992,
},
["Luisant sacré"] = {
446004,
},
["[DNT] Scrit Returns to Camp"] = {
446007,
},
["Illusion : corruption sha"] = {
446009,
},
["[DNT] Phase Transition Effect"] = {
446010,
1224844,
},
["[DNT] Isle of Dorn - Sound Squisher - Zone Tone - Inverse Crusher"] = {
446011,
},
["Essence balafrée"] = {
446012,
},
["Phénix vénérable"] = {
446017,
},
["Perturbation de Cendremiel"] = {
446020,
446028,
},
["Serpent d’empereur astral"] = {
446022,
},
["Sacoche triomphale d’écus gravés de messagère"] = {
446023,
},
["[DNT] Q06 Accept Conversation"] = {
446025,
},
["Poulpette"] = {
446027,
},
["Encrevive aubergine"] = {
446030,
},
["Sautilleur sombremarais"] = {
446031,
},
["Tenir le marteau-tempête"] = {
446033,
446063,
},
["Paquet festif d’écus runiques de messagère"] = {
446038,
},
["Mini-réfrigérateur gobelin"] = {
446042,
450189,
},
["Glorieux amas d’écus dorés de messagère"] = {
446045,
},
["Tisseuse"] = {
446046,
},
["Anub’Rekyute"] = {
446047,
},
["Toileur"] = {
446048,
},
["Grattemord"] = {
446049,
},
["Encrevive verdoyante"] = {
446050,
},
["Expulsion de lave"] = {
446051,
447257,
},
["Dirigeable des archéologues"] = {
446052,
455563,
},
["Suinteux caustique"] = {
446055,
},
["Suinteux ténébreux"] = {
446057,
},
["Limon du Vide"] = {
446058,
},
["Transmutagène tortillant"] = {
446059,
},
["[DNT] Attack Me Aura"] = {
446061,
446062,
446116,
446118,
},
["Focalisation profonde"] = {
446077,
},
["[DNT] Skitterling Sitting & Eating Leech"] = {
446082,
},
["[DNT] Play Scene and timer"] = {
446083,
472978,
},
["Coup de grâce brutal"] = {
446085,
446918,
},
["[DNT] Awaken Golem"] = {
446110,
},
["[DNT] 11.0 Z1 - Max Level - 01 - Trigger Stay a While (RPS)"] = {
446112,
},
["<DNT> Citizen of Dalaran"] = {
446114,
},
["Tique sanguinaire abominable"] = {
446115,
},
["Tique sanguinaire frénétique"] = {
446119,
},
["Barboteuse de Murloc serre-aileron verte"] = {
446137,
},
["Écrasement !"] = {
446139,
460430,
460643,
},
["[DNT]Cancel Husband Nerubian Summon - DEMON CREATOR"] = {
446149,
},
["Barboteuse de Murloc serre-aileron violette"] = {
446151,
},
["[DNT] Wenren Helped 2 Kill Credit"] = {
446152,
},
["Lacération dent-de-rasoir"] = {
446154,
},
["(DNT) Nerubian Taxi to Dornogal"] = {
446161,
},
["[DNT]Cast Klaskin Summons Aura and Helping Klaskin"] = {
446175,
},
["Niveau 7"] = {
446178,
448929,
1260960,
1260961,
},
["Niveau 8"] = {
446180,
448930,
1260963,
1260965,
},
["Niveau 9"] = {
446181,
448931,
1260967,
1260968,
},
["Niveau 10"] = {
446182,
448932,
1260970,
1260971,
},
["Les grèves Fracassées"] = {
446184,
},
["[DNT] Threat Ping"] = {
446206,
1260601,
},
["Détection d’anomalie"] = {
446208,
},
["Transmetteur traître"] = {
446209,
},
["Course Debug"] = {
446211,
},
["[DNT] Kill Credit: Readying Interact"] = {
446216,
},
["[DNT] Bubbles"] = {
446218,
},
["Longue route, yeux fatigués"] = {
446223,
},
["(DNT) Teleport to Dornogal"] = {
446225,
},
["(DNT) Nerubian Taxi to Dornogal (MA)"] = {
446227,
},
["Déflagration repoussante"] = {
446230,
446232,
446254,
},
["Diversion de charognard"] = {
446235,
},
["[DNT] Test Deadmines"] = {
446241,
},
["Conservation d’énergie"] = {
446245,
},
["Escargot moussu"] = {
446247,
446248,
},
["Masse dévorante"] = {
446249,
446251,
446329,
464621,
464624,
},
["Escargot de mer moussu"] = {
446250,
},
["Solidification"] = {
446255,
},
["Influence de Beledar"] = {
446257,
446549,
452526,
452529,
},
["First Aid, Healing [DNT]"] = {
446259,
1315661,
},
["Arachnophobia Face Hider [DNT]"] = {
446262,
},
["[DNT] Berrund Stopped"] = {
446276,
},
["[DNT] Throw Glow Dust"] = {
446279,
},
["Galan's Edict"] = {
446283,
},
["10FX - Weapon Enchant - Sha - All Weapons"] = {
446284,
},
["Servobot terrestre"] = {
446291,
},
["Polype des profondeurs"] = {
446300,
446306,
446307,
446309,
446321,
},
["Horion de tentacule"] = {
446304,
},
["[DNT] Player Control - Aura - Disable Auto Attack"] = {
446318,
},
["[DNT] Player Control - Aura - Set Stats"] = {
446320,
},
["Titan Console"] = {
446324,
},
["Orage de plumes"] = {
446325,
},
["Turn In Convo [DNT]"] = {
446330,
},
["[DNT] Flyer Carrying Box"] = {
446331,
},
["Scrit Follower Summon 2 [DNT]"] = {
446333,
},
["Stone of The Unbound"] = {
446337,
},
["North Watcher"] = {
446340,
},
["[DNT] Light Nova Cosmetic"] = {
446341,
},
["South Watcher"] = {
446343,
},
["Clarté absolue"] = {
446345,
},
["Sacoche d’écus gravés de messagère"] = {
446346,
446407,
},
["Un crâne sur un panneau"] = {
446350,
},
["Éruption de rets"] = {
446351,
},
["Déchiqueteur de vagues à ruades de Kezan"] = {
446352,
},
["Collapsed Tunnel"] = {
446353,
},
["Bûcher sacrificiel"] = {
446359,
446368,
446379,
1218149,
1225788,
1225816,
},
["[DNT] Camp Area Aura"] = {
446370,
},
["Submerged Sign"] = {
446371,
},
["Wax-Drenched Sign"] = {
446377,
},
["Worn-Down Sign"] = {
446380,
},
["[DNT] Toxic Fumes Proximity Warning"] = {
446381,
},
["[DNT] Kill cred for profession talk"] = {
446399,
},
["Protocole de mur de feu"] = {
446401,
},
["Étincelle flamboyante de Beledar"] = {
446402,
},
["Flamme sacrificielle"] = {
446403,
},
["<DNT> Dust"] = {
446411,
1295181,
},
["Dummy Area Aura"] = {
446412,
},
["Luminescence de mouche-bougie"] = {
446413,
},
["<DNT> Impact"] = {
446414,
1295183,
},
["Sécrétion de sucrose"] = {
446416,
446418,
446424,
446445,
446453,
},
["Destructible Explode (DNT)"] = {
446417,
},
["Écrasement de l’ombre"] = {
446419,
},
["[DNT] Attack Ping"] = {
446421,
446443,
460784,
},
["Étreinte écumante"] = {
446422,
446425,
446760,
446765,
},
["Last Flight of The Soundness"] = {
446423,
},
["Apparition de harponneur infestant"] = {
446426,
446432,
446433,
},
["[DNT] Lisky Whistle 01 - Button"] = {
446428,
446600,
},
["Worn-Down Journal"] = {
446429,
},
["Rappeler Lisky"] = {
446431,
},
["Sauteuse"] = {
446434,
},
["Toudoux"] = {
446435,
},
["Cosmetic - Chain Lightning (single)"] = {
446436,
},
["<DNT> Abandon"] = {
446437,
446441,
446442,
},
["Saut saut"] = {
446438,
},
["A Weathered Tome"] = {
446439,
},
["Frange"] = {
446440,
},
["Quolibets provocateurs"] = {
446447,
},
["Petit cavaleur gorge-rouge"] = {
446452,
},
["[DNT] Cancel Button"] = {
446455,
446602,
},
["A Tattered Letter"] = {
446457,
},
["Frappe large"] = {
446462,
},
["Sautillet"] = {
446463,
},
["Tortille"] = {
446464,
},
["Dandin"] = {
446465,
1251806,
},
["Limon fissuré"] = {
446469,
446476,
446479,
446480,
},
["A Scout's Journal"] = {
446471,
},
["Rupture majeure"] = {
446473,
},
["Renfort de limon"] = {
446474,
446484,
446485,
446488,
},
["Tourbillon plein d’expertise"] = {
446478,
},
["Protection royale"] = {
446481,
446482,
448565,
1228284,
},
["Rupture mineure"] = {
446486,
},
["Fouaille-ver ébène"] = {
446490,
},
["Ver-taureau kaheti"] = {
446491,
},
["Fouaille-ver commun"] = {
446492,
},
["P’tit mâche-les-os"] = {
446493,
},
["Sporobête"] = {
446496,
446497,
446499,
446502,
},
["Sporobête violette"] = {
446498,
},
["Hémospore"] = {
446500,
},
["Sporobête émeraude"] = {
446501,
},
["Flawless Bug Disguise Instant [DNT]"] = {
446505,
},
["Mad Nerubian"] = {
446507,
},
["Arachnoïde ailé"] = {
446510,
},
["Aile-venin"] = {
446512,
},
["Sceaduthax"] = {
446513,
},
["Buveur d’os du nid du pilier"] = {
446514,
},
["Beuglement de ruée"] = {
446519,
},
["[DNT] Conduit Clues Kill Credit 01"] = {
446520,
},
["[DNT] Conduit Clues Kill Credit 02"] = {
446521,
},
["[DNT] Conduit Clues Kill Credit 03"] = {
446522,
},
["[DNT] Conduit Clues Kill Credit 04"] = {
446523,
},
["[DNT] Conduit Clues Kill Credit 05"] = {
446524,
},
["Bûcher déchaîné"] = {
446525,
},
["[DNT] Conduit Clues Kill Credit 06"] = {
446526,
},
["[DNT] Conduit Clues Kill Credit 07"] = {
446527,
},
["[DNT] Conduit Clues Kill Credit 08"] = {
446529,
},
["[DNT] Conduit Clues Kill Credit 09"] = {
446530,
},
["Rembourrage moisi"] = {
446532,
},
["Portail : Dornogal"] = {
446534,
446538,
},
["Azjol-Nerub Survivor"] = {
446539,
},
["Téléportation : Dornogal"] = {
446540,
},
["Effet de portail : Dornogal"] = {
446542,
1286852,
},
["[DNT] Player Control - Cast - Cancel All Helpful and Passive Auras"] = {
446544,
},
["Fût d’Haimaz"] = {
446547,
},
["[DNT] Player Control - Aura - Disable and Clear Rest XP"] = {
446551,
},
["Téléportation à Dornogal"] = {
446554,
446557,
1213558,
1218710,
1295614,
},
["[DNT] Player Control - Aura - Mod Speed"] = {
446561,
},
["[DNT] Player Control - Aura - Mod Health Regen"] = {
446568,
},
["[DNT] Player Control - Cast - Cancel All Non Control Auras"] = {
446569,
},
["Lancer de torches"] = {
446571,
},
["[DNT] Vomit"] = {
446574,
},
["Luisant mortéclat"] = {
446583,
},
["Lucillante azur"] = {
446584,
},
["Luisant chatoyant"] = {
446585,
},
["First Sabotage [DNT]"] = {
446588,
},
["Second Sabotage [DNT]"] = {
446589,
},
["[DNT] Ride Bunny"] = {
446599,
},
["Appeler Lisky"] = {
446608,
},
["Shadecaster: Nefferess"] = {
446614,
446647,
},
["Arrivée de renforts"] = {
446615,
452444,
452578,
460223,
},
["[DNT] Character Control - Aura - Post Spell Recovery Stun"] = {
446616,
},
["[DNT] Character Control - Cast - Post Spell Recovery Stun - Cover"] = {
446617,
},
["[DNT] Aura Cleanup"] = {
446619,
},
["Abandonner la boule d’ombre"] = {
446626,
},
["Worldbreaker Rampage [DNT]"] = {
446634,
},
["Codex prismatique"] = {
446635,
446651,
449800,
454537,
462478,
1215222,
},
["Shadecaster: Anub'arak"] = {
446638,
},
["[DNT] Player Control - Aura - Jump Override"] = {
446642,
},
["[DNT] Player Control - Cast - Jump Override - Lock Jump"] = {
446643,
},
["[DNT] Player Control - Cast - Cancel All Control Auras"] = {
446644,
},
["Double impact"] = {
446646,
446664,
},
["Lancer de torche (atterrit) 2.0"] = {
446652,
},
["Braseros touchés ! 2.0"] = {
446654,
},
["<DNT> Invisible"] = {
446656,
467060,
},
["DUMMY - You're in Void! [DNT]"] = {
446659,
},
["En cendres"] = {
446663,
},
["<DNT> Summon Bomb"] = {
446680,
446781,
446808,
1232753,
},
["Explosion de ténèbres"] = {
446682,
446683,
446684,
446688,
446692,
446843,
455902,
},
["Bourse d’écus abîmés de messagère"] = {
446686,
},
["Mutation : voracité"] = {
446690,
},
["Paquet d’écus runiques de messagère"] = {
446691,
},
["Phéromones frénétiques"] = {
446693,
459256,
},
["Mutation : nécrotique"] = {
446694,
},
["Ciremèche"] = {
446734,
},
["[DNT] Clear Clues"] = {
446735,
},
["[DNT] Pilgrim Clue 01"] = {
446736,
},
["[DNT] Pilgrim Clue 02"] = {
446737,
},
["[DNT] Pilgrim Clue 03"] = {
446738,
},
["[DNT] Pilgrim Clue 03 Credit"] = {
446739,
},
["[DNT] Pilgrim Clue 02 Credit"] = {
446740,
},
["[DNT] Pilgrim Clue 01 Credit"] = {
446741,
},
["Magmargot rampant"] = {
446744,
},
["Champignon véloce"] = {
446747,
1237227,
},
["[DNT] Chest Opening"] = {
446748,
},
["Brûletram"] = {
446750,
},
["Shimmering Crystal Summon (DNT)"] = {
446751,
1214429,
},
["On Death Proc (DNT)"] = {
446752,
465884,
465885,
465909,
},
["Longard des profondeurs"] = {
446755,
},
["Knockdown and Quake [DNT]"] = {
446756,
},
["[DNT] Chest Closing"] = {
446757,
},
["Puntable Toy Summon CD [DNT]"] = {
446766,
},
["Buffléchette souterraine"] = {
446767,
},
["Troglonouille"] = {
446768,
},
["Carrying Bench [DNT]"] = {
446770,
},
["[DNT] Player Action - Cast - Smart AreaTrigger Attack - Example - Cover"] = {
446774,
},
["Changement de nom de Zed-Zed"] = {
446775,
},
["[DNT] Player Action - Cast - Smart AreaTrigger Attack - Example - OnHit"] = {
446777,
},
["[DNT] Player Action - Cast - Smart AreaTrigger Attack - Spawn AreaTrigger"] = {
446778,
},
["Larynx d’orateur oppresseur"] = {
446787,
446822,
},
["Sautilleur rougebande"] = {
446791,
},
["[DNT] Visuel de papillote ouverte"] = {
446795,
},
["Agneau de pierre odorant"] = {
446796,
},
["Mousselaine de grès"] = {
446797,
},
["Rosie la ’tite mousse"] = {
446798,
},
["Mousselaine de cobalt"] = {
446799,
},
["Mousselaine de schiste"] = {
446800,
},
["Glaiseux"] = {
446801,
},
["Jus savoureux"] = {
446805,
},
["Cran d’écroumerang"] = {
446811,
},
["[DNT] 11.0 Z1 - Max Level - 03 - Random Pilgrim Chats - 01 (RPS)"] = {
446812,
},
["[DNT] 11.0 Z1 - Max Level - 03 - Random Pilgrim Chats - 02 (RPS)"] = {
446813,
},
["[DNT] 11.0 Z1 - Max Level - 03 - Random Pilgrim Chats - 03 (RPS)"] = {
446814,
},
["[DNT] 11.0 Z1 - Max Level - 03 - Random Pilgrim Chats - 04 (RPS)"] = {
446815,
},
["[DNT] 11.0 Z1 - Max Level - 03 - Random Pilgrim Chats - 05 (RPS)"] = {
446816,
},
["[DNT] Hold Lantern"] = {
446818,
},
["Fileur rak-ush"] = {
446820,
},
["[DNT] Brennok Summon"] = {
446825,
},
["[DNT] Maintain Brennok Summon"] = {
446826,
},
["Inky Blackness [DNT]"] = {
446827,
},
["Coreway Speed-Up FX"] = {
446828,
},
["[DNT] Cancel Inky Black"] = {
446829,
},
["(DNT) Jaina and Thrall arrive in Dornogal"] = {
446830,
},
["Bile infectieuse"] = {
446831,
446844,
446845,
446846,
},
["Imprégnation de poison"] = {
446832,
},
["Relique amorphe"] = {
446835,
456620,
459051,
459052,
459055,
459056,
459060,
459061,
472120,
472195,
},
["[DNT] Stranded Pilgrim Aura"] = {
446840,
},
["[DNT] 11.0 Z1 - Max Level - 04B - Pilgrim Buddy (RPS)"] = {
446854,
},
["[DNT] Ping Rescuer"] = {
446856,
},
["Invocation de freux de la tempête"] = {
446857,
460615,
462790,
},
["Tourbillon balayant"] = {
446862,
446863,
446872,
},
["Perchoir à phalène"] = {
446864,
},
["Ouvrir le butin délié"] = {
446869,
},
["Detection (DNT)"] = {
446871,
},
["GENERIC - Cosmetic Use Standing Loop"] = {
446873,
},
["<DNT> Tracking"] = {
446874,
1299479,
},
["Alyza Ping - Go Home (DNT)"] = {
446876,
},
["Ki’katal la Moissonneuse"] = {
446878,
},
["Aura de marque du chasseur"] = {
446883,
},
["Robustesse nérubienne"] = {
446886,
446887,
},
["Elemental Pearl"] = {
446892,
},
["Carrying [DNT]"] = {
446895,
},
["Fungarian Chest (DNT)"] = {
446900,
},
["[DNT] Stranded Pilgrim Fade"] = {
446903,
},
["[DNT] Stranded Pilgrim Trigger Fade"] = {
446904,
},
["Alyza Can go on adventures (DNT)"] = {
446905,
},
["Alyza Ping - Quest Complete (DNT)"] = {
446907,
},
["[DNT] Council of Dornogal Renown Unlock"] = {
446910,
},
["Un marsuul à l’épaule"] = {
446911,
},
["Donner une perle élémentaire"] = {
446914,
},
["Start Conversation: Noblegarden - Spring Collector - Talking Heads [DNT]"] = {
446922,
447217,
},
["Rouleau de tisse-brune"] = {
446927,
},
["Rouleau de tisse-aube"] = {
446928,
},
["Rouleau de tissétoffe"] = {
446929,
},
["Poignes de l’aube tressée"] = {
446930,
},
["Bottines de l’aube tressée"] = {
446931,
},
["Gants du crépuscule tressé"] = {
446932,
},
["Mules du crépuscule tressé"] = {
446933,
},
["Brassards chauds de point du jour"] = {
446934,
457629,
},
["Brassards frais du coucher de soleil"] = {
446935,
455524,
},
["Mules consacrées"] = {
446937,
},
["Crispins consacrés"] = {
446938,
},
["Corde consacrée"] = {
446939,
},
["Cape consacrée"] = {
446940,
},
["Chaperon consacré"] = {
446941,
},
["Robe consacrée"] = {
446942,
},
["Jambières consacrées"] = {
446943,
},
["Mantelet consacré"] = {
446944,
},
["Gants consacrés"] = {
446945,
},
["Mules en tissu de pionnier"] = {
446955,
},
["Crispins en tissu de pionnier"] = {
446956,
},
["Corde parfaite de pionnier"] = {
446957,
},
["Cape parfaite de pionnier"] = {
446958,
},
["Chaperon parfait de pionnier"] = {
446959,
},
["Robe en tissu de pionnier"] = {
446960,
},
["Jambières parfaites de pionnier"] = {
446961,
},
["Mantelet parfait de pionnier"] = {
446962,
},
["Gants parfaits de pionnier"] = {
446963,
},
["Chapeau de jardinage en tissétoffe"] = {
446964,
},
["Coiffe de pêche en tissétoffe"] = {
446965,
},
["Chapeau d’enchantement en tissétoffe"] = {
446966,
},
["Blouse de couture en tissétoffe"] = {
446967,
},
["Robe d’alchimie en tissétoffe"] = {
446968,
},
["Toque en tissétoffe"] = {
446969,
},
["Chapeau de jardinage artisanal"] = {
446970,
},
["Coiffe de pêche artisanale"] = {
446971,
},
["Chapeau d’enchantement artisanal"] = {
446972,
},
["Robe d’alchimie d’artisan"] = {
446973,
},
["Toque artisanale"] = {
446974,
},
["Manteau d’artisan tailleur"] = {
446975,
},
["Sac en tissétoffe"] = {
446976,
},
["Sac de composants en tisse-aube"] = {
446977,
},
["Sac de composants en tissétoffe"] = {
446978,
},
["Sac en tisse-brune"] = {
446979,
},
["Pochette de préparation"] = {
446982,
},
["Sacoche à ignition"] = {
446983,
455663,
},
["Sac de travail de corroyeur"] = {
446984,
455979,
},
["Sac magiquement « infini »"] = {
446985,
456873,
},
["Boîte à outils de prodige"] = {
446986,
},
["Tissu de Sombrelune"] = {
446987,
455664,
464590,
},
["Sacoche de graines de jardinier"] = {
446988,
456164,
},
["Besace d’excavateur"] = {
446989,
},
["Bourse de joaillerie"] = {
446990,
},
["Doublure en fil auroral"] = {
446991,
457665,
457666,
457667,
457669,
},
["Doublure en fil vespéral"] = {
446992,
457674,
457675,
457677,
457681,
},
["Fil de broderie de conservation"] = {
446995,
},
["Chiffon de polissage brillant"] = {
446996,
},
["Fil de broderie de tissétoffe"] = {
446997,
},
["Chiffon de polissage émeri"] = {
446998,
},
["Fil ensorcelé en tissétoffe"] = {
446999,
457624,
457625,
457626,
},
["Fil ensorcelé du brunant"] = {
447000,
457621,
457622,
457623,
},
["Fil ensorcelé de l’aube"] = {
447001,
457615,
457616,
457617,
457618,
457619,
457620,
},
["Bandage en tissétoffe"] = {
447002,
462166,
},
["[DNT] Ausgazur Holding Gems"] = {
447004,
},
["Reins [DNT]"] = {
447006,
},
["Flagelle-sang faible"] = {
447008,
},
["Croissancile de nocteferme"] = {
447009,
},
["Menace des amanites fantômes"] = {
447010,
},
["Chancre-en-bouton"] = {
447012,
},
["Junk [DNT]"] = {
447013,
},
["Chester"] = {
447016,
},
["[DNT] Advance Waiting Miner"] = {
447017,
},
["Mandibule fissurée"] = {
447018,
},
["Pêche en morceaux"] = {
447020,
},
["[DNT] Miner Wait"] = {
447021,
},
["[DNT] Stop Waiting Miner"] = {
447022,
},
["Kobyss Chest (DNT)"] = {
447026,
},
["Ensemble : tenue de plage des tropiques noire"] = {
447027,
},
["Ensemble : bleu tropical"] = {
447028,
},
["Ensemble : rose tropical"] = {
447029,
},
["Ensemble : tenue de plage des tropiques ensoleillés"] = {
447030,
},
["Obliger le personnage invocateur à monter sur le freux de la tempête"] = {
447038,
453075,
462800,
},
["[DNT] Thunder Elemental Alpha"] = {
447039,
},
["[DNT]Lit up Candle"] = {
447045,
447048,
},
["Ingrédient secret"] = {
447046,
447056,
447060,
447135,
447136,
447167,
447182,
447183,
},
["<DNT> Test"] = {
447052,
453293,
453295,
453297,
454580,
1245111,
},
["Bougie énorme"] = {
447055,
},
["Cendrabeille fumante"] = {
447057,
},
["Toxine fracassang"] = {
447062,
447070,
447071,
},
["Commencer le duel"] = {
447063,
447065,
464146,
464147,
},
["(DNT) Horde Embassy Movers"] = {
447064,
},
["Folie de l’hydromel !"] = {
447072,
458830,
},
["Équiper des armures terrestres"] = {
447073,
447080,
447084,
447089,
447090,
447116,
447117,
447121,
447122,
447123,
447124,
447125,
447126,
},
["Roches brisées"] = {
447074,
447078,
},
["Start Conversation if Both Quests Accepted [DNT]"] = {
447079,
},
["Retour aux îles de l’Écho"] = {
447083,
},
["Chapeau de Boscracine"] = {
447086,
},
["KCtP: Burial Stones Placed [DNT]"] = {
447087,
},
["NOT USED ANYMORE"] = {
447092,
},
["Scarabée vorace"] = {
447093,
447097,
447134,
},
["Caméra espion"] = {
447094,
449642,
449643,
},
["Abandon Vehicle [DNT]"] = {
447096,
447209,
448074,
1255173,
},
["KCtP: Barrowstone 1 Collected [DNT]"] = {
447098,
},
["KCtP: Barrowstone 2 Collected [DNT]"] = {
447100,
},
["KCtP: Barrowstone 3 Collected [DNT]"] = {
447101,
},
["KCtP: Barrowstone 4 Collected [DNT]"] = {
447102,
},
["Tas d’or"] = {
447105,
},
["Pas synergique (Charges)"] = {
447114,
},
["Pas synergique (Aura de progression)"] = {
447115,
},
["Pas synergique (Progression)"] = {
447118,
},
["Globule de poison"] = {
447127,
447129,
447133,
1227458,
},
["Végétation épanouie"] = {
447131,
447132,
},
["Phéromones guerrières"] = {
447137,
},
["[PH] Firebee Mount (Grey Skin, Silver Saddle)"] = {
447149,
},
["Hydromelleuse majestueuse"] = {
447151,
},
["Fils prédateurs"] = {
447153,
447165,
447170,
447175,
447178,
450192,
450195,
450213,
456526,
456529,
456531,
456537,
460687,
460693,
460694,
461821,
461822,
461983,
},
["[PH] Firebee Mount (White Skin, White Saddle)"] = {
447156,
},
["Cendrabeille déchaînée"] = {
447160,
},
["[PH] Firefly2 Mount (Yellow)"] = {
447161,
},
["Potion de force de nombreux membres de Vivombre"] = {
447168,
},
["Masque de mort"] = {
447169,
448792,
449838,
464257,
},
["Ancienne mite luisante"] = {
447173,
},
["Manteau de la mort"] = {
447174,
463597,
1245824,
1250402,
1250403,
},
["Mite luisante cyan"] = {
447176,
},
["[DNT] Recitation Active"] = {
447179,
},
["Fils suffocants"] = {
447180,
},
["[PH] Firefly2 Mount (Purple)"] = {
447181,
},
["Essaimite aigue-marine"] = {
447185,
},
["<DNT> Citizen"] = {
447186,
447191,
447196,
447197,
447199,
},
["Pourfendre le Vide"] = {
447187,
447202,
447205,
},
["Essaimite nicheuse"] = {
447189,
},
["Essaimite ombreuse"] = {
447190,
},
["[DNT] Cancel Recitation Auras - Demon"] = {
447192,
},
["[DNT] Cancel Recitation Auras"] = {
447193,
},
["Chasseur céleste essaimite"] = {
447195,
},
["[DNT] Test Stratholme Live-Side (Main Gate)"] = {
447198,
},
["Cosmetic Aura: Crab on Head [DNT]"] = {
447200,
},
["<DNT> Ping"] = {
447201,
1229366,
1237580,
1270922,
},
["Heurtoir fracassant"] = {
447204,
447232,
447243,
1233583,
},
["Pheromone Aura - Visuals [DNT]"] = {
447212,
},
["Alunira"] = {
447213,
},
["[PH] Gryphon_Air_Mount (White Skin, Gold Saddle)"] = {
447214,
},
["Démêler l’esprit"] = {
447216,
451807,
},
["Cérémonie d’invocation de boss"] = {
447218,
447220,
},
["In the Clear [DNT]"] = {
447219,
},
["Continuer à écouter"] = {
447221,
},
["Start Conversation: Noblegarden - Spring Gatherer - Talking Heads [DNT]"] = {
447222,
},
["[DNT] Recitation Override"] = {
447225,
},
["LOS"] = {
447227,
},
["See Treasures (DNT)"] = {
447229,
},
["Apparition de Skardyn RP"] = {
447230,
451728,
},
["[DNT] Pause Recitation"] = {
447234,
},
["Lost Mosswool"] = {
447235,
447410,
447428,
448292,
},
["Mot sacré"] = {
447246,
},
["Hold Torch [DNT]"] = {
447248,
1304436,
},
["Aura radieuse"] = {
447250,
},
["[DNT] Summon Orweyna Q07b"] = {
447251,
447253,
},
["Rétribution de la forge"] = {
447258,
},
["RP Chat Bubble [DNT]"] = {
447276,
470112,
470120,
470123,
},
["[DNT] Barrel Hat"] = {
447277,
},
["Creature Chest (DNT)"] = {
447305,
},
["Kobold Chest (DNT)"] = {
447306,
},
["Nerubian Chest (DNT)"] = {
447307,
},
["Arathor Chest (DNT)"] = {
447308,
},
["Tri des matériaux recyclés"] = {
447310,
},
["Fouiller les pièces"] = {
447311,
},
["Inventer"] = {
447312,
},
["Démontage d’invention"] = {
447313,
},
["Expéditeur d’illumination studieuse"] = {
447314,
},
["Générateur d’idées débridé"] = {
447315,
},
["Améliorateur de pensée suralimenté"] = {
447316,
},
["Inhibiteur de distraction dangereuse"] = {
447317,
},
["Brassards bouillants"] = {
447318,
},
["Protège-bras ventilés"] = {
447319,
},
["Bandelettes bourdonnantes"] = {
447320,
},
["Crispins cliquetants"] = {
447321,
},
["Ciseaux de couture à ressort en bismuth"] = {
447322,
},
["Ciseaux de couture à ressort en aqirite"] = {
447323,
},
["Projecteur cérébral en bismuth"] = {
447324,
},
["Projecteur cérébral en aqirite"] = {
447325,
},
["Canne à pêche en bismuth"] = {
447326,
},
["Canne à pêche en aqirite"] = {
447327,
},
["Pinces de lapidaire en bismuth"] = {
447328,
},
["Pinces de lapidaire en aqirite"] = {
447329,
},
["Casque de mineur en bismuth"] = {
447330,
},
["Casque de mineur en aqirite"] = {
447331,
},
["Samophlange alimenté en bismuth"] = {
447332,
},
["Samophlange alimenté en aqirite"] = {
447333,
},
["Magot de bismuth de minage"] = {
447334,
},
["Magot d’aqirite de minage"] = {
447335,
},
["Poignée de vis en bismuth"] = {
447336,
},
["Câble fantasque"] = {
447337,
},
["Engrenage virevoltant"] = {
447338,
},
["Interrupteur de sûreté"] = {
447339,
},
["Circuit du chaos"] = {
447340,
},
["Améliorateur d’entropie"] = {
447341,
},
["Potion explosive de vitesse"] = {
447342,
453040,
453051,
},
["Potion explosive de récupération"] = {
447343,
453162,
453166,
},
["Potion explosive de puissance"] = {
447344,
453205,
453245,
},
["Bricolage : foreuse de livraison terrestre"] = {
447350,
},
["Bricolage : injecteur de santé cardiaque"] = {
447351,
},
["P.A.N. ×2"] = {
447352,
},
["Roue dentée en dents de scie"] = {
447353,
},
["Roue dentée suralimentée"] = {
447354,
},
["Roue dentée impeccable"] = {
447355,
},
["Roue dentée ajustable"] = {
447356,
},
["Interrupteur de sûreté recalibré"] = {
447357,
},
["Appareil de détournement de la faute"] = {
447358,
454450,
454454,
},
["Boîte à fusibles compliquée"] = {
447360,
454455,
},
["Bourse de grenades de poche"] = {
447361,
453503,
453508,
},
["Module du chaos dissimulé"] = {
447362,
},
["Balise de redistribution d’énergie"] = {
447363,
455147,
455157,
455227,
455228,
},
["Bouton rouge irrésistible"] = {
447364,
453949,
453959,
453964,
},
["Pylône de pause"] = {
447365,
452993,
453003,
},
["Robot réparateur algari 11O"] = {
447367,
453942,
},
["Projecteur de possibilité professionnelle portable"] = {
447368,
},
["Capsule de sauvetage défectueuse"] = {
447370,
452311,
},
["Appareil photo sans pellicule"] = {
447371,
455023,
},
["Générateur de tunnel spatiotemporel : Khaz Algar"] = {
447372,
},
["Disperseur de foule 2-30"] = {
447373,
},
["Boîte de boum-boums"] = {
447374,
},
["Lunettes d’acolyte"] = {
447375,
},
["Lunettes de spéléologue"] = {
447376,
},
["Lunettes de pistage"] = {
447377,
},
["Lunettes de purotin"] = {
447378,
},
["V1S33UR-4UT0"] = {
447379,
},
["Cauchemar fatal"] = {
447380,
447381,
447382,
447383,
462434,
462435,
},
["[DNT] Resting Miner Kill Credit"] = {
447384,
},
["Summon Goblin (DNT)"] = {
447387,
},
["Goblin Vignette Chest (DNT)"] = {
447388,
},
["Dé 7 porte-bonheur"] = {
447389,
},
["Réactions aléatoires de Reno"] = {
447393,
},
["[DNT] Cosmetic - Excavate Mind"] = {
447394,
},
["(DNT) Kill Credit: Alliance  Banner Placed"] = {
447398,
},
["Essaim sentinelle"] = {
447399,
},
["Mâchoire d’infestation"] = {
447400,
447404,
},
["[DNT]Slime Propagation"] = {
447402,
448037,
},
["Écorcheur-céleste vicieux"] = {
447405,
449325,
},
["[DNT] Test Dire Maul East"] = {
447407,
},
["Déchiqueteur de vagues gobelin perlescent"] = {
447413,
},
["[DNT] Cosmetic - Grimweave Cage"] = {
447414,
},
["[DNT]Slime Adherence"] = {
447416,
},
["Adhérence de gelée"] = {
447417,
448034,
448038,
448080,
},
["Analyse de diagnostic"] = {
447418,
},
["Scan Visual Test"] = {
447420,
},
["Invocation Étang : boss personnel"] = {
447421,
},
["Invocation Étang : mêlée"] = {
447422,
},
["Invocation Étang : à distance"] = {
447423,
},
["Invocation Étang : sorts"] = {
447424,
},
["[DNT] Kill Credit - Pheromones"] = {
447430,
},
["[DNT] Kill Credit - Broken Flask"] = {
447432,
},
["[DNT] Remove Item - Broken Venom Flask"] = {
447437,
},
["[DNT] Remove Item - Pheromones"] = {
447438,
},
["(DNT) Kill Credit: Alliance  Decorations Placed"] = {
447442,
},
["Faille entropique"] = {
447444,
447445,
447448,
450193,
459314,
},
["Traînée de fleurs de cerisier"] = {
447446,
},
["[DNT] Kill Credit Scanner 1"] = {
447449,
},
["[DNT] Kill Credit Scanner 2"] = {
447450,
},
["[DNT] Kill Credit Scanner 3 Containment Break"] = {
447451,
},
["[DNT] Cosmetic - Nerubian - Channel Webbing Effect - ChannelDirected from Flyer"] = {
447453,
},
["Hurlement de la mère des couvées"] = {
447458,
},
["Vagues paralysantes"] = {
447462,
447492,
447529,
451607,
452086,
},
["[PH] MoleMount (Pink Skin, Blue Saddle, Teeth Rodent, Nose Large Pointed)"] = {
447466,
},
["Équiper de force"] = {
447467,
1246071,
},
["Ensemble : tenue de bain tropicale noire"] = {
447468,
},
["[DNT]Strength Potion Override"] = {
447470,
},
["Analyse cognitive"] = {
447473,
},
["Programme de confinement"] = {
447474,
},
["(DNT) Alliance Embassy Movers"] = {
447476,
},
["Harmonisation aux profondeurs"] = {
447479,
447489,
447904,
448241,
448242,
},
["[DNT] Containment Knockback - Cancel Vehicles"] = {
447481,
},
["[DNT] Play Scene 01"] = {
447484,
},
["[DNT] Cancel Play Scene 01"] = {
447488,
448523,
472979,
1217018,
},
["<DNT> Fade to Black"] = {
447494,
1300210,
1300331,
},
["Jet d’acide volatil"] = {
447495,
},
["Analyse d’éveil"] = {
447497,
},
["Cieux dangereux"] = {
447498,
456486,
},
["Béliérithe de cobalt"] = {
447499,
},
["Brûlure nécrotique"] = {
447500,
1277777,
},
["Béliérithe de granit"] = {
447501,
},
["Charge-pierre d’albâtre"] = {
447502,
},
["Charge-pierre de roche mère"] = {
447503,
},
["Porte le sextant"] = {
447512,
},
["Dummy Area Aura 2"] = {
447514,
},
["[DNT] Summon: Haimaz"] = {
447515,
},
["[DNT] Maintain Summon: Haimaz"] = {
447516,
},
["Invocation Côtière : mêlée"] = {
447517,
},
["[DNT] Activate Scanner"] = {
447518,
},
["[DNT] Grimlurk Slain Ping"] = {
447520,
},
["Invocation Côtière : à distance"] = {
447522,
},
["Invocation Côtière : sorts"] = {
447523,
},
["Invocation Côtière : boss personnel"] = {
447526,
},
["[DNT] Deactivate Scanner"] = {
447536,
},
["[DNT] Unseeming Shift - 5 Stacks"] = {
447541,
447543,
457268,
},
["[DNT] Destroy Extractor"] = {
447542,
},
["[DNT] Name Override: Haimaz"] = {
447552,
},
["Synchronisation de roue dentée précieuse"] = {
447558,
},
["Synchronisation de méta-gemme"] = {
447559,
},
["Synchronisation de gemme de bricolage"] = {
447560,
},
["Healing"] = {
447574,
},
["Spotlight for Memory RP [DNT]"] = {
447575,
469015,
},
["Cancel RP and everything [DNT]"] = {
447576,
},
["Rempart du Buffle noir"] = {
447592,
447593,
447594,
447595,
447596,
447597,
447598,
447599,
},
["Kah, roi des profondeurs"] = {
447867,
},
["Traité algari de calligraphie"] = {
447868,
},
["Œuf en poudre gastronomique"] = {
447869,
},
["Brochette variée"] = {
447870,
},
["Bouchée protéinée"] = {
447871,
456576,
},
["Macédoine moelleuse"] = {
447872,
},
["Sauce secrète"] = {
447873,
},
["Biscuits de petites créatures"] = {
447874,
},
["Spécialité d’Azj-Kahet"] = {
447875,
456578,
},
["Délice de poisson-goule"] = {
447876,
},
["NYI NAME NEEDED"] = {
447877,
447879,
447880,
447881,
447882,
447883,
447884,
447885,
447886,
447887,
},
["Gumbo imprégné d’ombre"] = {
447878,
},
["[DNT] Rescued Lisky Teleport in"] = {
447897,
},
["Fluette"] = {
447900,
},
["Sieur Lombreux Mrrgglton Junior"] = {
447902,
},
["Amalgame ombreux"] = {
447903,
},
["[DNT] Recitation Complete - Demon"] = {
447905,
},
["Mortier en fusion"] = {
447909,
447918,
449153,
449154,
453059,
},
["[DNT] Ping Miners"] = {
447919,
},
["Chargepierre d’argile"] = {
447933,
},
["Béliérithe de grès"] = {
447934,
},
["[DNT] Queue String 01"] = {
447936,
},
["[PH] CaveBorerWormMount (Blue Skin, Purple Saddle)"] = {
447938,
},
["[DNT] Queue String 02"] = {
447939,
},
["[DNT] Queue String 03"] = {
447940,
},
["[DNT] Queue String 04"] = {
447941,
},
["[DNT] Queue String 05"] = {
447942,
},
["[DNT] Queue String 06"] = {
447943,
},
["[DNT] Queue String 07"] = {
447944,
},
["[DNT] Queue String 08"] = {
447945,
},
["[DNT] Queue String 09"] = {
447946,
},
["[DNT] Queue String 10"] = {
447948,
},
["Weak Lionfish"] = {
447951,
},
["[PH] CaveBorerWormMount (Forest Skin, Blue Saddle)"] = {
447956,
},
["Rampegueule féroce"] = {
447957,
},
["[PH] CaveBorerWormMount (Nocturne Skin, Red Saddle)"] = {
447958,
},
["En balade – activé"] = {
447959,
},
["En balade – désactivé"] = {
447960,
},
["Posture – Botte sureki"] = {
447962,
},
["[DNT] Queue Advance"] = {
447964,
},
["Toucher obscur"] = {
447965,
447967,
447972,
455086,
455091,
455099,
464055,
464056,
465111,
465112,
},
["Flammes unificatrices"] = {
447968,
},
["Claque-pinces dodues"] = {
447969,
},
["[DNT] Gems Vendor Spawn Spell - Init"] = {
447971,
},
["[DNT]Speed Potion Override"] = {
447973,
},
["Name Change [DNT]"] = {
447974,
1241354,
1241471,
1241472,
1241473,
1241474,
1241475,
1241476,
1241477,
1241478,
1241479,
1241480,
1241481,
1241482,
1241483,
1241484,
1241485,
1241486,
1241487,
1241488,
1241489,
1241490,
1241491,
1241492,
1241493,
1241494,
1241495,
1241496,
1241497,
1241498,
1241499,
1254356,
},
["Potion de vitesse de trot de Vivombre"] = {
447975,
},
["Potion de défense chitineuse de Vivombre"] = {
447976,
},
["[DNT]Defense Potion Override"] = {
447977,
},
["Posture – Décimation sureki"] = {
447978,
},
["Explosion d’obscurité"] = {
447983,
},
["Chant interne"] = {
447989,
},
["Protocole de purge d’anomalie"] = {
447992,
},
["Sommeil endormi – Alternative d’écorcheur"] = {
447994,
},
["Obscurité rayonnante"] = {
447999,
448006,
451445,
451459,
451460,
},
["Cosmetic - Submerged (Emerge on Cancel)"] = {
448003,
},
["Sauter le bureau"] = {
448004,
},
["[DNT] Test Zul'Farrak"] = {
448007,
},
["Arrow Visual"] = {
448008,
458426,
458428,
},
["Sachet d’abats alchimiques"] = {
448009,
462572,
},
["[DNT] Conditional Send Event"] = {
448011,
},
["Submergement"] = {
448018,
466881,
},
["[DNT] Ping Miners - Demon"] = {
448019,
},
["Rascasse faiblarde"] = {
448022,
},
["Éruption obscure"] = {
448033,
448041,
448046,
448089,
448848,
456215,
457032,
457075,
457088,
457096,
457146,
457338,
457400,
463042,
},
["Posture – Barrage sureki"] = {
448036,
},
["tobedeleted (DNT)"] = {
448039,
},
["Don de Lumière"] = {
448040,
448086,
448087,
448088,
1253116,
1259228,
1259741,
},
["[DNT] \"Here's the Plan\" - Bag of Betelsnax kill credit + conversation"] = {
448043,
},
["Delayed Credit [DNT]"] = {
448044,
448045,
},
["Pas d’attaque automatique"] = {
448051,
},
["Cosmetic Aura: On Fire, No Smoke [DNT]"] = {
448052,
},
["Corruption abyssale"] = {
448057,
448064,
},
["Maléfice d’aversion"] = {
448060,
448099,
448100,
},
["Ping canot, obj terminé"] = {
448061,
},
["Clone Despawn [DNT]"] = {
448063,
},
["Crache-miel"] = {
448067,
},
["Rascasse faiblarde : pistage de trésors"] = {
448073,
},
["[DNT] Haimaz Visible Aura"] = {
448079,
},
["Décimation sureki"] = {
448090,
},
["Expérience de personnage-joueur"] = {
448095,
448400,
1247234,
1260881,
1261502,
},
["Vortex du Crépuscule"] = {
448101,
448103,
448104,
},
["[DNT] Throw Hammer and Shield - 1"] = {
448108,
},
["[DNT] Throw Hammer and Shield - 2"] = {
448110,
},
["Piège soyeux"] = {
448111,
448116,
448250,
},
["[DNT] Throw Axe - 1"] = {
448112,
},
["[DNT] Throw Axe - 2"] = {
448113,
},
["[DNT] Throw Spear - 1"] = {
448114,
458156,
},
["[DNT] Throw Spear - 2"] = {
448115,
},
["[DNT] Throw Crossbow- 1"] = {
448117,
},
["[DNT] Throw Crossbow - 2"] = {
448118,
},
["Sublimation"] = {
448119,
451387,
451389,
453575,
455394,
455482,
457594,
457801,
457878,
457880,
458502,
458503,
458524,
458525,
458573,
459687,
463003,
463059,
463095,
},
["Ensemble : maillot de bain de lever de soleil tropical"] = {
448120,
},
["Ensemble : tenue de bain tropicale rose"] = {
448121,
},
["Ensemble : maillot de bain des tropiques ensoleillés"] = {
448123,
},
["Siphonnage de Sang noir"] = {
448125,
},
["Générer un tunnel spatiotemporel"] = {
448126,
1247149,
},
["Portail vers l’île de Dorn"] = {
448128,
},
["Portail vers les abîmes Retentissants"] = {
448129,
},
["Portail vers Sainte-Chute"] = {
448130,
},
["Portail vers Azj-Kahet"] = {
448131,
},
["Portail vers Terremine"] = {
448132,
474404,
1222984,
},
["Téléportation par générateur de tunnel spatiotemporel"] = {
448133,
},
["Tremblements d’onde de choc"] = {
448155,
},
["[DNT] Liadrin at End"] = {
448163,
},
["[DNT] Arathi's End - Q03 - Area - Summon Faerin Lothar"] = {
448164,
},
["[DNT] Shadow Dissolve In"] = {
448168,
},
["Décorations florales"] = {
448169,
},
["Orbes d’obscurité"] = {
448171,
448175,
448176,
448178,
462976,
462982,
},
["Entoilage solide"] = {
448174,
},
["Carapace cuirassée"] = {
448179,
},
["Incantation à effet de zone – IA"] = {
448180,
453175,
472214,
1226424,
1308539,
1308565,
1308573,
1308744,
1308760,
1308761,
1312043,
1315320,
1315321,
1315397,
1315398,
1315400,
1315403,
1315416,
1315452,
1315461,
1315476,
1315597,
1315603,
1315606,
1315608,
1315610,
1315613,
1315616,
1315617,
1315621,
1315624,
1315625,
1315679,
1315729,
1315734,
1316519,
1316787,
1317572,
1320647,
},
["[DNT] Trollbane at End"] = {
448182,
},
["[DNT] Teleport to Boss Room"] = {
448183,
},
["Propagation de gelée"] = {
448185,
},
["Disperseur de foule 2-30"] = {
448186,
},
["[DNT] Teleport Out Of Boss Room"] = {
448187,
464308,
},
["Unité de défense mécanique 1-11"] = {
448188,
},
["[DNT] Front of the Line"] = {
448189,
},
["Lancer de globule de lave"] = {
448190,
},
["Kill Credit: Priest Potion"] = {
448191,
},
["Kill Credit: Teacher Potion"] = {
448192,
},
["Kill Credit: Worker Potion"] = {
448193,
},
["Projectiles cosmiques"] = {
448194,
448234,
448237,
460056,
460344,
460345,
460346,
460380,
460381,
},
["Shadow Teleport Visual Only"] = {
448198,
},
["[DNT] Axe Aura"] = {
448201,
},
["[DNT] Spear Aura"] = {
448202,
},
["[DNT] Crossbow Aura"] = {
448203,
},
["[DNT] Hammer and Shield Aura"] = {
448204,
},
["Équiper des armes terrestres"] = {
448205,
},
["Anéantissement de prototype"] = {
448206,
},
["Drill Activate Explosion [DNT]"] = {
448209,
},
["Expulsion de toiles"] = {
448211,
448213,
448215,
},
["Refuge de coquille"] = {
448212,
},
["Équiper des sacs terrestres"] = {
448221,
448222,
},
["Vaporisation de mucus"] = {
448224,
},
["Friendly Thak"] = {
448236,
},
["Volée révoltante"] = {
448247,
448248,
},
["Spear Stalker Visual (Impact)"] = {
448252,
},
["[ASC] Scène d’aéronef bloqué"] = {
448256,
},
["Accès de rage enchevêtrant"] = {
448257,
},
["[DNT] Stop Earthen Trainee Duel"] = {
448258,
},
["[DNT] Arathi's End - Q03 - Area - Summon Monte Gazlowe"] = {
448264,
},
["[PH] Firebee Mount (Blue Variant)"] = {
448265,
},
["Thak amical : pistage de trésors"] = {
448266,
},
["[DNT] Arathi's End - Q03 - Faerin Lothar Guardian Aura"] = {
448267,
},
["[DNT] Arathi's End - Monte Gazlowe Guardian Aura"] = {
448268,
},
["Charge fouisseuse"] = {
448269,
448270,
448271,
448274,
1299130,
1299135,
1300083,
},
["Assistance requise"] = {
448272,
},
["Ping Faerin"] = {
448273,
460266,
463144,
463424,
},
["Temps de recharge de lumière"] = {
448275,
},
["Arsenal : armes de gangrefeu flamboyant"] = {
448277,
},
["Quiétude intérieure"] = {
448278,
1271482,
},
["Blessure du Vide"] = {
448279,
1272936,
},
["Réorganisation des notes"] = {
448280,
448282,
},
["Suspendre"] = {
448284,
},
["Journal médical d’explorateur"] = {
448286,
454578,
},
["Journal de munitions d’explorateur"] = {
448287,
454579,
},
["[DNT] Ready to Sabotage"] = {
448290,
},
["[DNT] Sabotage"] = {
448291,
448296,
448299,
},
["2 Aura Periodic Talk>Laugh (STRINGID target) [DNT]"] = {
448293,
},
["2 [DNT] Conversation Ping"] = {
448294,
},
["[DNT] Bombing Run Lockout Aura"] = {
448298,
},
["Connexion résonnante"] = {
448300,
448303,
453990,
462692,
462693,
462698,
462699,
},
["Lost Mosswool - Treasure Tracking"] = {
448301,
},
["[DNT] Sabotaged"] = {
448302,
},
["Water Elementall - Treasure Tracking"] = {
448304,
},
["Ping Mount [DNT]"] = {
448316,
},
["[DNT] Teleport In - .5 sec In/Out Fade Black"] = {
448317,
},
["[DNT] Teleport Out - .5 sec In/Out Fade Black"] = {
448318,
464305,
},
["Mushroom Cap - Treasure Tracking"] = {
448319,
},
["Aéronef rapide"] = {
448322,
465200,
1230352,
},
["[DNT] Slagshell Aggro Ping"] = {
448330,
},
["Placer un en-carabée."] = {
448342,
},
["\"BOOM Treats!\" - Summon Bomb Beetle"] = {
448344,
},
["Canalisation : magie aquatique sombre, pré-incantation manuelle, soi"] = {
448345,
},
["Détonation glaciale"] = {
448347,
449015,
},
["Chariot en flammes"] = {
448348,
448353,
448374,
448375,
448376,
448377,
448410,
448411,
448412,
448417,
448421,
},
["Start Ch1 [DNT]"] = {
448349,
},
["Marrlok"] = {
448355,
},
["Guardians: Theleon (DNT)"] = {
448356,
},
["[DNT] Test Stratholme Dead-Side (Service Entrance)"] = {
448357,
},
["Banana Bam"] = {
448360,
},
["Combo Tracker [DNT]"] = {
448361,
},
["Combo Tracker Cancel [DNT]"] = {
448363,
},
["Masques de mort"] = {
448364,
},
["Mangoro Mania"] = {
448367,
},
["Orange O-pocalypse"] = {
448368,
},
["Urtic’huître"] = {
448369,
},
["Monstre effrayant"] = {
448371,
448382,
448453,
},
["Haute-mandataire Brinthe – Promotion – Remplacement de titre"] = {
448373,
},
["Liens du destin"] = {
448378,
448379,
448383,
448385,
462852,
462855,
},
["[DNT] Storm Circle Screen Effect"] = {
448386,
},
["Face Bunny"] = {
448387,
},
["Réputation"] = {
448388,
},
["Sacoche de graines issues des tempêtes"] = {
448389,
},
["Expérience de compagnon"] = {
448393,
461172,
461173,
461174,
464873,
1217109,
1217110,
1217111,
1217548,
1228437,
1239894,
1258623,
1258625,
1258626,
1258805,
1258939,
1258942,
1260883,
1261503,
1270604,
1277957,
1279348,
1286055,
},
["[DNT] Player In Combat"] = {
448413,
},
["Vehicle Preview [DNT]"] = {
448419,
},
["Teleport to Starting Loc (2s Delay) [DNT]"] = {
448422,
1248295,
},
["Teleport to Starting Loc [DNT]"] = {
448423,
1248296,
},
["[DNT] \"BOOM Treats!\" - Nerurbian Bomb Beetle - Visual - Bomb on Back"] = {
448425,
},
["Prix d’achat"] = {
448426,
},
["Gigafrappe"] = {
448428,
449543,
},
["[DNT] 10FX Void Beam, Impact"] = {
448432,
},
["Grâce sureki"] = {
448433,
448436,
},
["[DNT] Leash Credit"] = {
448437,
},
["Transposition intérieure"] = {
448439,
},
["Transposition extérieure"] = {
448440,
},
["Entraves runiques"] = {
448444,
},
["[DNT] Scrit Combat Bark Ping"] = {
448454,
},
["[DNT] Player In Combat Periodic"] = {
448455,
},
["Collante"] = {
448457,
448459,
468955,
},
["Apocalypse cosmique"] = {
448458,
448460,
448461,
448464,
},
["Démonstration provocatrice"] = {
448463,
448470,
},
["Rayon holographique"] = {
448466,
},
["Hurlement de mort"] = {
448468,
448469,
},
["Morsure de kaiju"] = {
448474,
448477,
},
["ForceCast to Taplist (DNT)"] = {
448475,
448478,
452004,
452005,
},
["Monstre effrayé !"] = {
448479,
448481,
},
["Carnage noir"] = {
448480,
448484,
450665,
450666,
},
["11.0 Z2 - Max Level - Q8 - PING - Zee-Zee Stationary - Quest Accept Conversation"] = {
448486,
},
["Protection d’adoration"] = {
448488,
448489,
448494,
448505,
448512,
448617,
462514,
},
["Annuler – Feindre la mort"] = {
448490,
},
["[DNT]Guard Captain Suleyman Energy"] = {
448493,
},
["[DNT]High Priest Aemya Energy"] = {
448495,
},
["[DNT]Generic - Clear Energy"] = {
448497,
},
["[DNT] Cosmetic"] = {
448498,
449916,
452174,
464150,
1219302,
1221284,
1223427,
1223442,
1257985,
1297692,
1307580,
},
["[DNT]Generic Full Energy (15 sec)"] = {
448499,
},
["[DNT]Generic Full Energy (20 sec)"] = {
448500,
},
["[DNT]Generic Full Energy (25 sec)"] = {
448501,
},
["[DNT]Generic Full Energy (30 sec)"] = {
448502,
},
["[DNT]Generic Power Bar Color - Red/Rage"] = {
448503,
},
["[DNT]Generic Power Bar Color - Yellow/Energy"] = {
448504,
},
["[DNT]Generic Power Bar Color - Blue/Mana"] = {
448507,
},
["Skip Credit [DNT]"] = {
448513,
},
["Attaque à l’arme de jet"] = {
448514,
},
["Brutalité sureki"] = {
448519,
},
["Livre d’Inspiration de la Lumière"] = {
448521,
448527,
},
["Storm Elemental Spawn VFX [DNT]"] = {
448525,
},
["BOUM !"] = {
448529,
448608,
448625,
473747,
},
["DEPRECATED Switch Piece"] = {
448544,
},
["Arrow 1 [DNT]"] = {
448550,
},
["Arrow 2 [DNT]"] = {
448551,
},
["Arrow 3 [DNT]"] = {
448552,
},
["Arrow 4 [DNT]"] = {
448553,
},
["Arrow Marker 2 [DNT]"] = {
448556,
},
["Arrow Marker 1 [DNT]"] = {
448557,
},
["Arrow Marker 3 [DNT]"] = {
448558,
},
["Arrow Marker 4 [DNT]"] = {
448559,
},
["Lane Beam [DNT]"] = {
448563,
},
["Gelée palpitante"] = {
448568,
448615,
448628,
},
["[DNT] Kill Cred for Bros"] = {
448578,
469163,
},
["Absorption du Vide"] = {
448580,
},
["Rocher du Vide"] = {
448583,
452379,
},
["Sol sous-marin"] = {
448587,
448605,
448611,
448801,
448804,
},
["Appel de bourdons"] = {
448588,
448599,
},
["[DNT] Heal Proc Value Print"] = {
448589,
},
["[DNT] Advance Waiting Trainee"] = {
448590,
},
["[DNT] Trainee Wait"] = {
448592,
},
["[DNT] Stop Waiting Trainee"] = {
448593,
},
["Jouer au Gambit de la Lumière"] = {
448597,
},
["[DNT] Trigger Phase Transition Cover"] = {
448598,
1224843,
},
["Sphères de feu-sorcier"] = {
448601,
449849,
},
["Sphère de feu-sorcier"] = {
448604,
452321,
452323,
452326,
452328,
452331,
},
["[DNT] Dynamite"] = {
448606,
},
["Murmure stimulant"] = {
448607,
448616,
},
["Souillure du Vide"] = {
448609,
1214747,
},
["Livraison imprudente"] = {
448619,
448920,
448935,
448983,
448987,
449090,
453827,
},
["[RP]Bougie allumée"] = {
448620,
},
["Canalisation : magie aquatique sombre vers cible, renforcement de cible"] = {
448626,
},
["Position adverse"] = {
448631,
},
["Ruée au bouclier"] = {
448635,
448639,
448640,
448962,
448975,
464896,
},
["[DNT] Drill Explosion Delay"] = {
448636,
},
["Tremblements de fouissement"] = {
448644,
448650,
},
["J’ai réussi !"] = {
448645,
},
["Floor is Lava Finished [dnt]"] = {
448646,
448844,
},
["[DNT] Correct Answer"] = {
448652,
},
["[DNT] The Assembly of the Deeps Renown Unlock"] = {
448654,
},
["Malédiction skardyn"] = {
448655,
448690,
448713,
448715,
448780,
},
["[DNT] Remove Correct Answer Aura"] = {
448656,
},
["[DNT] Hallowfall Arathi Renown Unlock"] = {
448657,
},
["Invocation : phénix arcanique"] = {
448658,
},
["Phénix arcanique"] = {
448659,
},
["Éclair d’acide"] = {
448660,
448665,
449836,
},
["[DNT] Cosmetic Hearts"] = {
448661,
},
["Sac chauffant"] = {
448662,
},
["Cage kobyss"] = {
448664,
},
["Krak’boum !"] = {
448666,
448681,
},
["Rafale de coups"] = {
448667,
448668,
448670,
},
["Fauchage fantôme"] = {
448669,
},
["[DNT] Hammer and Shield"] = {
448671,
},
["[DNT] Spears"] = {
448676,
},
["[DNT] The Severed Threads Renown Unlock"] = {
448677,
},
["Rampe-fonds de la veuve"] = {
448680,
},
["[PH] SpiderUndergroundMount (Green)"] = {
448682,
},
["[DNT] Axes"] = {
448683,
},
["Soubresaut"] = {
448684,
},
["Rampe-fonds hérité"] = {
448685,
},
["Rampe-fonds de la cour royale"] = {
448689,
},
["[DNT] Summon Chair"] = {
448719,
448720,
448721,
1252027,
1264960,
},
["Retombées acides"] = {
448723,
448728,
},
["Nettoyer la crasse"] = {
448727,
},
["Delayed Kill Credit [DNT]"] = {
448738,
448743,
},
["Mimic Treasure Chest (DNT)"] = {
448762,
},
["[DNT] Black Blood Burst"] = {
448778,
},
["Ensemble : tenue de plongée bleue"] = {
448781,
},
["Ensemble : tenue de plongée des profondeurs abyssales"] = {
448782,
},
["[DNT] Swabbies Slain"] = {
448783,
},
["Ensemble : tenue de plongée verte"] = {
448784,
},
["Ensemble : tenue de plongée en cuivre"] = {
448785,
},
["Bobine de toile"] = {
448786,
448811,
448893,
449092,
449093,
449160,
449457,
449467,
},
["Vieux textes terrestres"] = {
448788,
},
["[DNT] Dakash Knockback Prevention"] = {
448789,
},
["Glas sacré"] = {
448791,
1246749,
},
["Guide de combat usé"] = {
448795,
},
["Potions conservées"] = {
448797,
},
["GUR Port (DNT)"] = {
448800,
448802,
448806,
},
["Bloodlust Proc Aura [DNT]"] = {
448803,
448805,
453582,
},
["[DNT]Braunpyke Resurrection"] = {
448808,
},
["Renforcement des gouttières"] = {
448810,
},
["Bougie cautérisante"] = {
448815,
448819,
},
["Chaussure puante"] = {
448821,
448823,
450757,
450760,
},
["Chaussures puantes"] = {
448822,
},
["Cage à taupe"] = {
448825,
448826,
448827,
448829,
},
["Trotteuse"] = {
448836,
448838,
},
["Canalisation : magie aquatique sombre, pré-incantation manuelle, UtiliserDebout, soi"] = {
448839,
},
["Recherche de groupe"] = {
448840,
},
["<DNT> Missile"] = {
448841,
1244530,
1245542,
},
["Enfants arathis – Mode difficile"] = {
448842,
},
["Poisson-dieu très ancien de monte bleu"] = {
448845,
},
["Le veilleur des vagues"] = {
448849,
},
["Kah, légende des profondeurs"] = {
448850,
},
["Béhémoth corrompu de Terradiance"] = {
448851,
},
["Accès de rage profanatrice"] = {
448852,
},
["[DNT] Range Circles 10,15,30"] = {
448853,
},
["Dépôt de cargaison"] = {
448855,
},
["Bave de salien atomisée"] = {
448856,
},
["Rage robuste"] = {
448859,
450777,
},
["Ordres assermentés"] = {
448867,
},
["Potion maudite porte-bonheur"] = {
448868,
459271,
},
["Phéromones étranges"] = {
448869,
},
["Pointe rocheuse"] = {
448870,
448877,
448882,
},
["Invocation Chutes anciennes : sorts"] = {
448871,
},
["Invocation Chutes anciennes : à distance"] = {
448872,
},
["Invocation Chutes anciennes : mêlée"] = {
448874,
},
["Invocation Carrière des chandeliers : sorts"] = {
448875,
},
["Souliers fongiques"] = {
448876,
448879,
448881,
},
["Invocation Carrière des chandeliers : mêlée"] = {
448878,
},
["Invocation Carrière des chandeliers : à distance"] = {
448880,
},
["Invocation Chutes anciennes : boss personnel"] = {
448883,
},
["Invocation Carrière des chandeliers : boss personnel"] = {
448884,
},
["Fraîcheur fongique"] = {
448886,
},
["[DNT] Kick Hopper 1"] = {
448890,
},
["[DNT] Kick Hopper 2"] = {
448894,
},
["[DNT] Test Dire Maul West"] = {
448895,
},
["[DNT] Learn Evoker Quest Spells"] = {
448896,
},
["Bousculade lâche"] = {
448897,
},
["[DNT] Drop memory gem"] = {
448899,
},
["[DNT] Unseeming Shift Cosmetic - 20"] = {
448917,
},
["Renforcement de bougie"] = {
448918,
},
["Flammebougie"] = {
448919,
},
["Air émerveillé"] = {
448924,
},
["Catalyseur"] = {
448928,
1240814,
1266521,
1295818,
},
["Ombre du doute"] = {
448934,
},
["Fidèle chapeau"] = {
448937,
448938,
454301,
},
["Ombre entravée"] = {
448939,
},
["Engeance de Beledar"] = {
448941,
},
["Porter un tonneau de Brassecendre"] = {
448943,
},
["[DNT] Ping Haranir"] = {
448951,
},
["Smoke Visual [DNT]"] = {
448954,
},
["Recording Data [DNT]"] = {
448958,
},
["Table Work [DNT]"] = {
448968,
},
["Lynx impérial vermillon"] = {
448978,
},
["Lynx impérial audacieux"] = {
448979,
},
["[PH] ArathiLynxMount (Gold Fur, Yellow Armor)"] = {
448980,
},
["[PH] ArathiLynxMount (White Fur, Purple Armor)"] = {
448981,
},
["[PH] ArathiLynxMount (Black Fur, Black Armor)"] = {
448984,
},
["Résonance des glyphes de vol dynamique"] = {
448988,
},
["Collecte de magie"] = {
448991,
},
["Shoveling [DNT]"] = {
448992,
1233777,
},
["Tending to Souls [DNT]"] = {
448993,
},
["[DNT] Unseeming Shift - 10 Stacks"] = {
448996,
448997,
457269,
},
["[DNT] Destroy Storage Rack"] = {
448998,
},
["[DNT] Near Boss"] = {
449000,
},
["Fin de disparition"] = {
449002,
},
["Acte de foi"] = {
449003,
},
["<DNT> Channel Shield"] = {
449028,
},
["[DNT] Wax Giant Cosmetics"] = {
449030,
},
["Lancer de brouette"] = {
449032,
},
["[DNT] Jaina Ice Beam"] = {
449035,
},
["Trishi"] = {
449046,
},
["[DNT] Waxy Goo Aura Big"] = {
449052,
},
["Invocation Fosse sacrificielle : sorts"] = {
449054,
},
["Invocation Fosse sacrificielle : à distance"] = {
449057,
},
["Invocation Fosse sacrificielle : mêlée"] = {
449058,
},
["Invocation Fosse sacrificielle : boss personnel"] = {
449060,
},
["[DNT] Cosmetic - Thick Chains - Left Hand"] = {
449063,
},
["[DNT] Cosmetic - Thick Chains - Right Hand"] = {
449067,
},
["Mèche flamboyante"] = {
449071,
449089,
450613,
450616,
450619,
},
["Appel d’ouvrier"] = {
449074,
449077,
458273,
458274,
},
["[DNT] Iceberg Aura (RPS)"] = {
449075,
},
["[DNT]Cosmetic - Invisible Channel Beam (No Interrupts)"] = {
449076,
},
["Ride Vehicle (DNT)"] = {
449079,
1236670,
},
["Conversation Aura: Talk/Point/Roarr to PET [DNT]"] = {
449082,
},
["Baliste, feu !"] = {
449087,
449105,
},
["Prouesses tranchantes"] = {
449091,
},
["Poussée sans bouger"] = {
449101,
},
["Arsenal : Quel’Serrar, lames nées-de-la-mer"] = {
449103,
},
["Arsenal : Quel’Serrar, lames nées-du-feu"] = {
449104,
},
["Tonneau de bière délicat"] = {
449106,
},
["Épanouissement artisanal"] = {
449108,
},
["Choc de chargeur"] = {
449110,
},
["Ténacité forgée"] = {
449115,
},
["[DNT] Giant Robot Coming Through (RPS)"] = {
449119,
},
["Grand émoi"] = {
449125,
},
["Sabre de guerre kor’kron"] = {
449126,
},
["Casse-tonneau"] = {
449127,
},
["Sabre de guerre rochenoire"] = {
449132,
},
["Sabre-de-givre de Berceau-de-l’Hiver"] = {
449133,
},
["[DNT] Nerubian - Carry Empty Extractor Bulb"] = {
449134,
},
["Fouet impitoyable"] = {
449135,
449136,
449139,
},
["Loup de guerre sentinelle"] = {
449140,
},
["Défenseur du sanctuaire de Goldrinn"] = {
449141,
},
["Loup de guerre kaldorei"] = {
449142,
},
["Baliste nérubienne"] = {
449144,
462034,
462523,
},
["[DNT] Ride Candlefly Dangling"] = {
449146,
},
["Feu + Fumée + Son"] = {
449147,
},
["Ramasser des effets personnels terrestres"] = {
449150,
},
["[DNT] Despawn Candlefly Mount"] = {
449151,
},
["Jaillissement de chargeur"] = {
449156,
},
["Interprétation"] = {
449158,
449333,
453521,
453522,
453523,
453524,
453525,
453526,
453527,
453528,
453529,
453530,
453531,
453532,
453533,
453534,
453535,
453536,
453537,
453538,
453539,
453540,
453541,
453542,
453543,
453544,
453545,
453546,
453547,
453548,
453549,
453550,
453802,
453803,
455132,
466963,
466964,
466965,
466966,
466967,
466968,
466969,
466970,
466971,
466972,
473377,
1224273,
1224274,
1224275,
1224276,
1224277,
1224279,
1226426,
1226429,
1248425,
},
["Ping guardian (DNT)"] = {
449159,
},
["Souvenirs d’Azeroth"] = {
449161,
},
["Grâce de la machine"] = {
449163,
},
["Récompenses multipliées par cinq"] = {
449164,
},
["Défi mythique"] = {
449166,
},
["Régler le niveau de la clé mythique sur 2"] = {
449168,
},
["En cours"] = {
449170,
},
["Régler le niveau de la clé mythique sur 6"] = {
449171,
},
["[DNT] Spawn Cosmetic"] = {
449172,
456053,
1268854,
1295937,
},
["Worgli le craintif"] = {
449173,
},
["Régler le niveau de la clé mythique sur 4"] = {
449174,
},
["Régler le niveau de la clé mythique sur 5"] = {
449175,
},
["Régler le niveau de la clé mythique sur 7"] = {
449176,
},
["Régler le niveau de la clé mythique sur 8"] = {
449177,
},
["Forge intérieure"] = {
449178,
},
["Régler le niveau de la clé mythique sur 9"] = {
449179,
},
["Régler le niveau de la clé mythique sur 3"] = {
449180,
},
["Esprit d’Ursoc"] = {
449182,
},
["Instincts de la Griffe"] = {
449184,
},
["Tradition du bosquet"] = {
449185,
},
["Invocation Îles de Dorn : sorts"] = {
449186,
},
["Invocation Îles de Dorn : mêlée"] = {
449187,
},
["Invocation Îles de Dorn : à distance"] = {
449188,
},
["Peau de chêne"] = {
449191,
},
["Spores au parfum sucré"] = {
449192,
},
["Forme fluide"] = {
449193,
},
["Invocation Îles de Dorn : boss personnel"] = {
449194,
},
["Bulle précieuse"] = {
449196,
},
["Arachnophobia Cancel [DNT]"] = {
449199,
},
["Désarroi"] = {
449204,
},
["[DNT] \"Making of a Monster\" - Approach Queen Screen Shake & Kill Credit"] = {
449205,
},
["Skitterling - Carry Empty Extractor Bulb [DNT]"] = {
449206,
},
["Flight: Ground Mount Only [DNT]"] = {
449207,
},
["Flight: Ground + Flying Mount [DNT]"] = {
449208,
},
["[DNT] Ping Jaina"] = {
449214,
},
["[DNT] Signal Icebergs"] = {
449220,
},
["[DNT] Signal Bunny"] = {
449224,
},
["[DNT] finish Investigating pt. 3"] = {
449226,
},
["[DNT] Waves"] = {
449227,
},
["Larves"] = {
449229,
},
["[DNT] Backflip Override Aura"] = {
449232,
},
["Crocs caustiques"] = {
449235,
449236,
},
["[DNT] Backflip Override Aura Cancel"] = {
449237,
},
["Maîtrise de la transmutation de Khaz Algar"] = {
449238,
449949,
449950,
},
["Dagran – Vers Ombreveine – Quête acceptée"] = {
449241,
},
["Tempête de flamme"] = {
449242,
449249,
449252,
449255,
449263,
449266,
},
["Activation d’objet – Ouvert"] = {
449244,
449338,
449360,
462870,
},
["Botte toxique"] = {
449245,
},
["[DNT]Spiderling Ping Spell"] = {
449247,
},
["Toxine d’amollissement mental"] = {
449250,
},
["Arathi Captive Name Override [DNT]"] = {
449253,
},
["Reconquête entropique"] = {
449254,
},
["Appel de l’Alliance"] = {
449256,
},
["Trompette de recrue"] = {
449257,
},
["Rufus la vieille taupe"] = {
449258,
},
["[PH] MoleMount (Gray Skin, Purple Saddle, Teeth Tusks, Nose Base)"] = {
449260,
},
["[PH] MoleMountBasic (Yellow Skin, Blue Saddle, Teeth Rodent, Nose Large Pointed)"] = {
449265,
},
["Nez-de-boue cramoisie"] = {
449269,
},
["[PH] MoleMountBasic (Blue Skin, Purple Saddle, Teeth Tusks, Nose Base)"] = {
449271,
},
["Revêtement venimeux"] = {
449273,
1307808,
1307809,
1307811,
},
["Fire Wall Visual [DNT]"] = {
449274,
},
["Renforcement naissant"] = {
449275,
},
["Hululo"] = {
449280,
},
["Puissance des Taunkas"] = {
449281,
},
["Visée des Nains de fer"] = {
449282,
},
["[PH] MoleMountBasic (Green Skin, Black Saddle, Teeth Tusks, Nose Star)"] = {
449283,
},
["Sceau du Norfendre usé"] = {
449284,
},
["Salivation digestive"] = {
449285,
456910,
471176,
1217441,
1217446,
1217526,
1236643,
1239793,
},
["P’tit Manny"] = {
449286,
},
["Cascade de mana"] = {
449293,
449314,
449322,
},
["Transport de fournitures : sol rak-ush azoté"] = {
449294,
},
["[DNT] Carrying Supplies, Interrupted"] = {
449296,
449548,
449552,
},
["Édit de Hâte"] = {
449297,
},
["Thaumaturgy Decision Aura (DNT)"] = {
449301,
449302,
449303,
449304,
449305,
449306,
449307,
449309,
449310,
449311,
449312,
449313,
449391,
449392,
449393,
},
["[DNT] Player Control - Aura - Force Altered Form - Worgen"] = {
449315,
},
["[DNT] Player Control - Cast - Force Secondary  Form - Cover"] = {
449316,
},
["Ombres du conflit"] = {
449318,
},
["[DNT]Toxic Egg Sac"] = {
449320,
},
["Explosion chimique"] = {
449323,
464485,
},
["[DNT] Player Control - Aura - Force Visage Form - Dracthyr"] = {
449328,
},
["Un simple contretemps"] = {
449330,
449336,
460565,
1246023,
},
["Édit d’Endurance"] = {
449340,
},
["Édit d’empressement"] = {
449341,
},
["Édit de régénération"] = {
449342,
},
["Édit de rage"] = {
449343,
},
["[DNT] Thread - Stat Upgrade - Visual"] = {
449345,
452255,
},
["Grâce de la machine – Dégâts d’impact"] = {
449348,
},
["Exécution solfurie"] = {
449349,
},
["Saut de portail du Vide"] = {
449351,
449353,
},
["[DNT] Carrying Supplies, Delivery"] = {
449352,
449361,
449549,
449551,
449553,
449554,
},
["Placer la cuirasse et la poudrière"] = {
449354,
},
["[DNT] Carrying Supplies, Delivery Aura"] = {
449357,
456282,
},
["[DNT] Security Protocol"] = {
449358,
},
["On Quest Accept - Fallside Outpost -  Q1"] = {
449363,
},
["Costume de Thrall"] = {
449364,
},
["Faire place nette !"] = {
449365,
449368,
},
["Fouisseur peau-rose"] = {
449369,
},
["Sang et tonnerre !"] = {
449370,
},
["PH.Jump"] = {
449372,
},
["Ping Adds [DNT]"] = {
449373,
},
["Mushroom Bounce Enabled (DNT)"] = {
449375,
},
["Codex des Haut-Soleil"] = {
449382,
},
["Ascended Add Name Override [DNT]"] = {
449384,
},
["Envoyez les filets !"] = {
449385,
449387,
449388,
},
["Biéralisation synergétique"] = {
449386,
},
["[DNT] Name Override: Berrund"] = {
449389,
},
["Incandescence glorieuse"] = {
449394,
451073,
451223,
},
["Costume d’Illidan"] = {
449395,
1253947,
},
["Vous n’êtes pas prêts !"] = {
449396,
},
["[DNT] Stormriders Despawn"] = {
449401,
},
["[DNT] Stormriders Fade"] = {
449402,
},
["Rôdeur apprivoisé"] = {
449403,
},
["[DNT] Stormriders Trigger Fade"] = {
449404,
},
["Vignette Chest Spawn (DNT)"] = {
449405,
},
["Cor de guerre de recrue"] = {
449406,
},
["[DNT] Spy Trail"] = {
449408,
},
["Charme de la bête souterraine"] = {
449410,
449710,
},
["Expulsion incendiaire"] = {
449411,
451492,
},
["Instant délectable"] = {
449412,
},
["Béliérithe d’ardoise"] = {
449415,
},
["Béliérithe peau-d’ébène"] = {
449416,
},
["Béliérithe de schiste"] = {
449418,
},
["[PH] Proto Ram Earthen (White Skin, Grand Horns, White Saddle)"] = {
449419,
},
["[PH] Proto Ram Earthen (Sand Skin, Grand Horns, Dark Saddle)"] = {
449421,
},
["[DND] Generic Trading Post Quest Suppression"] = {
449423,
1232814,
},
["Téléportation à la Scholomance"] = {
449424,
},
["Téléportation au monastère Écarlate"] = {
449428,
},
["[DNT] Player Mounts Shraubendre - 10"] = {
449442,
},
["Rafale en fusion"] = {
449444,
449446,
449448,
449449,
449470,
449471,
},
["[DNT] \"Here's the Plan\" - Faerin Wearing Shield"] = {
449445,
},
["[DNT] Boss Cave Effect Aura"] = {
449450,
},
["Vole-amour"] = {
449452,
449453,
449459,
},
["Cœur dérobé"] = {
449454,
},
["[DNT] Missing Object Gold Aura"] = {
449458,
},
["[DNT] Investigation Prompt"] = {
449460,
},
["Placement…"] = {
449461,
1283828,
},
["[DNT] Isle of Dorn - Sound Squisher - Game Object"] = {
449462,
},
["Cosmetic - Reading Book [DNT]"] = {
449464,
},
["[PH] Silver Armored Fel Bat Gladiator Mount"] = {
449465,
},
["Gangroptère du gladiateur forgé"] = {
449466,
},
["Cœur fracassé"] = {
449469,
449476,
},
["Renifleur fébrile"] = {
449472,
},
["Étincelle en fusion"] = {
449474,
},
["Rnif"] = {
449475,
},
["Guacamole"] = {
449477,
},
["Elle m’aime…"] = {
449480,
},
["Elle m’aime pas…"] = {
449481,
},
["[DNT] Boss Room Area Aura"] = {
449482,
},
["Flaque d’étincelle en fusion"] = {
449483,
},
["(DNT) Kill Credit: Nerubian Flyer Taken (MA)"] = {
449491,
},
["Transport de fournitures : biscuits de créatures tueuses"] = {
449493,
},
["Transport de fournitures : cartes d’inspection non corrigées"] = {
449500,
},
["Grappe de mystique fongicien"] = {
449504,
449753,
449856,
},
["[DNT] Summon Adventurer"] = {
449506,
},
["[DNT] Image"] = {
449507,
},
["Service de retour de Nostwin"] = {
449508,
449510,
1225968,
1225969,
},
["Dardeur grésillant de Braiselande"] = {
449511,
},
["[DNT] Remove Mirror"] = {
449512,
},
["Piquebraise cendremiel"] = {
449513,
},
["[DNT]Lit up Candle02"] = {
449514,
},
["[DNT]Lit up Candle03"] = {
449515,
},
["[DNT]Lit up Candle04"] = {
449516,
},
["Steam Vent Channel [DNT]"] = {
449517,
},
["[DNT]Lit up Candle05"] = {
449518,
},
["[DNT]Lit up Candle06"] = {
449519,
},
["[DNT]Lit up Candle07"] = {
449521,
},
["[DNT]Lit up Candle08"] = {
449523,
},
["Vous téléporte au siège de la Connaissance"] = {
449526,
},
["[DNT]Cosmetic Flavor"] = {
449529,
},
["[DNT] Fuel Loot Credit"] = {
449533,
},
["[DNT] 11.0 Z1 - Max Level - 11 - Teleport to Start"] = {
449534,
},
["Lorica de fournaise"] = {
449535,
},
["Prêt à bondir"] = {
449537,
467589,
467593,
},
["Saut sur pattes"] = {
449538,
},
["[DNT]Ping Nearby Worms"] = {
449539,
},
["Crochet ensanglanté de chasseur des profondeurs"] = {
449541,
449877,
449885,
449886,
},
["[DNT] Player Detection Aura"] = {
449544,
},
["Charge de venin"] = {
449545,
449546,
},
["Transport de fournitures : surin kobyss salé"] = {
449547,
},
["Veau de Patte Musquée"] = {
449550,
},
["[DNT] Cosmetic Bottle Throw"] = {
449557,
1227674,
},
["Embrasement de l’avenir"] = {
449558,
},
["Météorite"] = {
449559,
449560,
449562,
449569,
456137,
456139,
},
["Fléchette venimeuse nérubienne"] = {
449563,
449892,
},
["Flammes réparatrices"] = {
449564,
},
["Herbes mercuriennes"] = {
449571,
},
["Herbes sinistres"] = {
449572,
},
["Coalescence mercurienne"] = {
449573,
},
["Coalescence inquiétante"] = {
449574,
},
["Coalescence instable"] = {
449575,
},
["Transport de fournitures : bûches de larves"] = {
449576,
},
["Ensemble : porte-manteau de l’aspirant déterré"] = {
449577,
449755,
449773,
},
["Incubation délibérée"] = {
449578,
},
["Talents héroïques"] = {
449579,
},
["Transport de fournitures : soie guerrière de contrebande"] = {
449580,
},
["Incubation téméraire"] = {
449581,
449593,
449594,
449595,
},
["Plus léger que l’air"] = {
449582,
449586,
449590,
449609,
},
["Transport de fournitures : élément de chantage calomnieux"] = {
449583,
},
["Coupure profonde"] = {
449584,
449585,
},
["Ensemble : porte-manteau du gladiateur déterré"] = {
449588,
},
["Transport de fournitures : poudre nutritive d’octobaie"] = {
449589,
},
["Transport de fournitures : fixations de carapace modulaires"] = {
449591,
},
["Web State VFX [DNT]"] = {
449592,
449652,
449656,
},
["Incurvomancie"] = {
449596,
},
["Éviscérer et écharper"] = {
449604,
},
["Transport de fournitures : générateurs de chance polyédriques"] = {
449605,
},
["Transport de fournitures : « éléments de poterie » (INFLAMMABLES)"] = {
449607,
},
["Transport de fournitures : registres d’auberge annotés"] = {
449608,
},
["Transport de fournitures : élevage de limaces de sang"] = {
449611,
},
["Transport de fournitures : rênes de brutosaure"] = {
449612,
},
["Echoing Connection"] = {
449613,
452215,
},
["[DNT] Cosmetic - Woven Cocoon State"] = {
449618,
1232648,
},
["Souvenir d’Al’ar"] = {
449619,
},
["Enseignements de nécrolyte"] = {
449620,
450563,
},
["Souvenirs combinés"] = {
449621,
449623,
449628,
},
["Arachnophonie"] = {
449622,
},
["Anathème de l’âme"] = {
449624,
450538,
},
["Jeune serpent d’empereur astral"] = {
449626,
},
["Enseignements dans l’apathie"] = {
449627,
},
["Ferveur de démoniaque"] = {
449629,
},
["Récolte pernicieuse"] = {
449631,
449826,
},
["Volonté de Sataïel"] = {
449637,
},
["Imprégnation de souvenirs"] = {
449639,
},
["Swarm Area Trigger Visual [DNT]"] = {
449641,
},
["Fureur sauvage"] = {
449645,
449646,
},
["Bombe de feu de siège"] = {
449655,
449662,
449663,
},
["[DNT] Boss Defeat"] = {
449659,
},
["[DNT] Client Scene Start"] = {
449660,
},
["Assommement"] = {
449661,
457094,
1224526,
1227179,
1253314,
},
["Ouvre-Vide"] = {
449664,
},
["[DNT] Hold + Repair Titan Projector"] = {
449665,
},
["Huile d’arme antique"] = {
449666,
451302,
451437,
463198,
},
["Spider wearing Bucket Hat [DNT]"] = {
449683,
},
["Masse en fusion"] = {
449687,
457539,
},
["[DNT] 11.0 Z1 - Guarding Against Quest Cheaters (RPS)"] = {
449688,
},
["Ruée en fusion"] = {
449689,
451965,
},
["Frappe de lames jumelées"] = {
449690,
449797,
449798,
},
["[DNT] Summon - 03 - Done"] = {
449691,
},
["[DNT] Maintain Summons 03 - Done"] = {
449692,
},
["[DNT] Summon - Done"] = {
449694,
},
["[DNT] Maintain Summons - Done"] = {
449695,
},
["Vague d’effroi dévastatrice"] = {
449696,
449774,
},
["Lames imprégnées"] = {
449697,
},
["Blessure de lame-venin"] = {
449698,
},
["Des amis dans les ombres"] = {
449703,
},
["Blessure de lame du Vide"] = {
449705,
449732,
},
["Servitude éternelle"] = {
449707,
},
["Balise d’essaim"] = {
449711,
449713,
449716,
},
["Toiles de ravisseur"] = {
449712,
},
["Larve en nutrition"] = {
449714,
449717,
449728,
},
["Invocation de boîte à outils"] = {
449718,
},
["Protection du garde-tempête"] = {
449721,
449724,
},
["[DNT] Hitsquad Summon"] = {
449723,
449725,
449727,
449760,
},
["Éclair de lumiflamme"] = {
449726,
},
["Détruire le cocon"] = {
449730,
449745,
449746,
449748,
449749,
},
["Faim insoutenable"] = {
449733,
449751,
449754,
449757,
449758,
},
["Éruption acide"] = {
449734,
452806,
462555,
},
["Nettoyage de conduite"] = {
449761,
},
["Manger de l’herbe"] = {
449763,
1295094,
},
["Radiant Fuel Crystal [DNT]"] = {
449766,
459712,
},
["[DNT] Radiant Fuel Crystal Summon Visual"] = {
449775,
},
["Embuscade toxique"] = {
449776,
449786,
},
["(DNT) Elemental Aura"] = {
449779,
},
["[DNT]Summon Worm"] = {
449787,
},
["Camp d’entraînement pour vers"] = {
449789,
},
["Coalescence cristalline"] = {
449792,
},
["Âme succulente"] = {
449793,
},
["Glintwick Candle Gems [DNT]"] = {
449794,
},
["Halo divin"] = {
449806,
},
["Lucane aux yeux de rubis"] = {
449807,
},
["Coquille de bataille rak-ush"] = {
449808,
},
["Lucane vert"] = {
449809,
},
["Lucane beige"] = {
449810,
},
["Prière à la flamme"] = {
449812,
449845,
},
["Sable abrasif"] = {
449815,
},
["Appel de détresse"] = {
449817,
449818,
449829,
449831,
},
["[DNT] Shadow Power Suit Death"] = {
449819,
},
["Frappe suralimentée"] = {
449828,
},
["Torrent bouillant"] = {
449834,
449835,
},
["[DNT] Volatile Fuel Barrel Smoke"] = {
449841,
},
["Impaling Spike Visual"] = {
449850,
},
["Rune de passage du bar"] = {
449854,
},
["Évènement si les deux objectifs sont atteints"] = {
449855,
},
["Lancer Expédition + Renom"] = {
449863,
},
["Transport de marchandises arathies"] = {
449867,
449868,
},
["Compression énergétique"] = {
449874,
},
["[DNT] 11.0 Z1 - Max Level - 12 - Teleport to Start"] = {
449875,
},
["Éclair chargé de jade"] = {
449878,
},
["Cœur-du-Vide"] = {
449880,
449887,
},
["Instinct prédateur"] = {
449895,
},
["Pheromone Cast [DNT]"] = {
449897,
},
["[DNT] Shooting Over"] = {
449906,
449917,
},
["[DNT] Rear Ouchpatcher Anim Aura"] = {
449909,
},
["Detonate Fuel Crystals Timer [DNT]"] = {
449910,
},
["Horizon obscurci"] = {
449912,
},
["[DNT] Cosmetic - Black Cloud, Desaturate, Vertex - Geode (HCR)"] = {
449918,
},
["Hurlement de l’alpha"] = {
449937,
},
["Chaos resplendissant"] = {
449938,
},
["Trombe d’ombre"] = {
449939,
449983,
449985,
450001,
450006,
450021,
450022,
450645,
461513,
462996,
},
["Apocalypse acide"] = {
449940,
449943,
449944,
449945,
449959,
449962,
},
["Instructions cryptiques"] = {
449946,
449948,
},
["Divergence de réalignement de convergence du nexus"] = {
449947,
},
["(DNT) Arcane Puzzle Solved"] = {
449951,
},
["Émission de manaforge errante"] = {
449952,
462341,
},
["Cristal arcanique"] = {
449953,
},
["Lien de puissance éthérien"] = {
449954,
},
["Discussion - Available to Talk (DNT)"] = {
449955,
},
["Set Partner Var (DNT)"] = {
449956,
},
["Coupure fraîche"] = {
449960,
},
["Tactiques démoniaques améliorées"] = {
449961,
453800,
},
["[DNT] Ride Trap Vehicle"] = {
449963,
},
["Trait des marais"] = {
449965,
470582,
},
["Corde de secours"] = {
449968,
450300,
1289675,
},
["[DNT] Sinking Guard Rescued"] = {
449969,
},
["[DNT]Nexus Priestess Conversation"] = {
449971,
},
["[DNT] Rescue Guard Area Trigger Aura"] = {
449977,
},
["Dynamisation d’Anub’arash"] = {
449981,
},
["[DNT] PING"] = {
449984,
452824,
457789,
1217186,
1226881,
1245327,
1263432,
},
["Flag Blocker Quest [DNT]"] = {
449988,
},
["Aura de réinitialisation du pistage de fragment"] = {
449989,
},
["[DNT]Raid Boss Conversation"] = {
449991,
},
["Visage corrompu"] = {
449992,
},
["Jaillissement de dards"] = {
449993,
},
["Explosion symphonique"] = {
450003,
},
["Étincelle des magi"] = {
450004,
453898,
453911,
453912,
453925,
454016,
},
["Dynamisation de Takazj Tournepeau"] = {
450008,
},
["Invocation Profondeurs Démentielles : à distance"] = {
450016,
},
["Invocation Profondeurs Démentielles : mêlée"] = {
450017,
},
["Invocation Profondeurs Démentielles : sorts"] = {
450018,
},
["Invocation Profondeurs Démentielles : boss personnel"] = {
450019,
},
["Collecteur d’énergon : transporteur normalisant"] = {
450025,
},
["Bond grouillant"] = {
450039,
450045,
450061,
},
["Éclate-entrailles"] = {
450055,
},
["Lancer Exploration : Île de Dorn"] = {
450056,
},
["[DNT] Clear Webs"] = {
450057,
464579,
},
["Lancer Exploration : Abîmes Retentissants"] = {
450058,
},
["Lancer Exploration : Sainte-Chute"] = {
450059,
},
["Lancer Exploration : Azj-Kahet"] = {
450060,
},
["Lancer Théâtre"] = {
450062,
},
["Lancer Flair"] = {
450063,
},
["Lance Propager la lumière"] = {
450064,
},
["Notoriété"] = {
450065,
},
["[DNT] Backup Guardian"] = {
450068,
450069,
},
["Spawn Impact [DNT]"] = {
450070,
},
["Cancel Backup [DNT]"] = {
450071,
},
["Dans une toile"] = {
450075,
450076,
450808,
},
["Emprise des profondeurs"] = {
450082,
450087,
},
["Malédiction d’entropie"] = {
450095,
},
["Angoisse manifeste"] = {
450096,
454556,
},
["Synchronisation de gemme prismatique"] = {
450099,
},
["[DNT] AFK Aura"] = {
450112,
},
["[DNT] Summon Fog Creature"] = {
450117,
},
["Attaque d’ombre de Nx"] = {
450119,
},
["[DNT] Summon Loader"] = {
450120,
},
["Assaut tempétueux"] = {
450121,
450124,
},
["[DNT] Player Mounts Shraubendre - 15"] = {
450123,
},
["Rafale de venin"] = {
450125,
450126,
450127,
450764,
},
["Désolation entropique"] = {
450129,
},
["Protocoles d’inertie"] = {
450139,
},
["Brûlures lointaines"] = {
450142,
450145,
450148,
},
["Entaille de givre de Vx"] = {
450151,
450158,
450340,
},
["Charge de Tourbe-Fange"] = {
450153,
450177,
450178,
},
["Réflexes accélérés"] = {
450154,
450156,
},
["[DNT] Blocking Aura"] = {
450160,
},
["Changer le nom de ZZ-01-47 en cas d’abandon."] = {
450164,
},
["[DNT]Generic Power Bar Color - Rage"] = {
450167,
450168,
},
["Résonance de l’Âme-monde"] = {
450173,
},
["Conviction radieuse"] = {
450179,
},
["[DNT] Generic Power Bar Color - Rage"] = {
450181,
},
["Bond pétillant"] = {
450182,
450186,
468003,
},
["Alignement supérieur"] = {
450184,
},
["Munitions du Néant"] = {
450206,
454004,
},
["Amplification stellaire"] = {
450212,
450214,
},
["Alliage de noyau"] = {
450216,
},
["Alliage chargé"] = {
450217,
},
["Alliage sanctifié"] = {
450218,
},
["Alliage de griffefer"] = {
450219,
},
["Solerets en forge perpétuelle"] = {
450220,
},
["Cuirasse en forge perpétuelle"] = {
450221,
},
["Grande ceinture en forge perpétuelle"] = {
450222,
},
["Défenseur en forge perpétuelle"] = {
450223,
},
["Heaume en forge perpétuelle"] = {
450224,
},
["Cuissards en forge perpétuelle"] = {
450225,
},
["Protège-bras en forge perpétuelle"] = {
450226,
},
["Espauliers en forge perpétuelle"] = {
450227,
},
["Gantelets en forge perpétuelle"] = {
450228,
},
["Eustache en forge perpétuelle"] = {
450229,
},
["Dague en forge perpétuelle"] = {
450230,
},
["Épée longue en forge perpétuelle"] = {
450231,
},
["Glaive de guerre en forge perpétuelle"] = {
450232,
},
["Masse en forge perpétuelle"] = {
450233,
},
["Bardiche en forge perpétuelle"] = {
450234,
},
["Maléfilame chargée"] = {
450235,
},
["Hache runique chargée"] = {
450236,
},
["Pilonneur chargé"] = {
450237,
},
["Claymore chargée"] = {
450238,
},
["Hallebarde chargée"] = {
450239,
},
["Écraseur chargé"] = {
450240,
},
["Invocatrice chargée"] = {
450241,
},
["Tranchoir chargé"] = {
450242,
},
["Pas sanctifiés"] = {
450245,
455211,
455212,
455214,
},
["Rempart de Beledar"] = {
450246,
457591,
457592,
457593,
},
["Stylet de siphonnage"] = {
450250,
453573,
458624,
458630,
},
["Stylet en griffefer"] = {
450251,
},
["Miséricorde en griffefer"] = {
450252,
},
["Épée en griffefer"] = {
450253,
},
["Coup de poing en griffefer"] = {
450254,
},
["Grande masse en griffefer"] = {
450255,
},
["Hache en griffefer"] = {
450256,
},
["Bardiche en griffefer"] = {
450257,
},
["Solerets en plaques de purotin"] = {
450258,
},
["Cuirasse en plaques de purotin"] = {
450259,
},
["Grande ceinture sophistiquée de purotin"] = {
450260,
},
["Défenseur sophistiqué de purotin"] = {
450261,
},
["Heaume sophistiqué de purotin"] = {
450262,
},
["Cuissards sophistiqués de purotin"] = {
450263,
},
["Protège-bras en plaques de purotin"] = {
450264,
},
["Espauliers sophistiqués de purotin"] = {
450265,
},
["Gantelets sophistiqués de purotin"] = {
450266,
},
["Faucille excellente"] = {
450267,
},
["Pioche excellente"] = {
450268,
},
["Couteau à dépecer excellent"] = {
450269,
},
["Jeu d’aiguilles excellent"] = {
450270,
},
["Couteau de travail du cuir excellent"] = {
450271,
},
["Outils de travail du cuir excellents"] = {
450272,
},
["Marteau de forge excellent"] = {
450273,
},
["Boîte à outils de forge excellente"] = {
450274,
},
["Faucille d’artisan"] = {
450275,
},
["Pioche d’artisan"] = {
450276,
},
["Couteau à dépecer d’artisan"] = {
450277,
},
["Jeu d’aiguilles d’artisan"] = {
450278,
},
["Couteau de travail du cuir d’artisan"] = {
450279,
},
["Outils de travail du cuir d’artisan"] = {
450280,
},
["Marteau de forge d’artisan"] = {
450281,
},
["Boîte à outils de forge d’artisan"] = {
450282,
},
["Marteau de maître terrestre"] = {
450283,
},
["Structure forgée"] = {
450284,
},
["Pierre à aiguiser en griffefer"] = {
450285,
},
["Pierre-rasoir en griffefer"] = {
450286,
},
["Pierre de lest en griffefer"] = {
450287,
},
["Structure réglable"] = {
450288,
},
["Structure trempée"] = {
450289,
},
["Marteau de réparation forgé dans le cœur"] = {
450291,
455531,
},
["Passe-partout forgé dans le cœur"] = {
450292,
455532,
},
["Colonie"] = {
450294,
450305,
450315,
473232,
},
["Monastère"] = {
450295,
450306,
450316,
},
["Kobold"] = {
450296,
450307,
450317,
},
["Fonderie"] = {
450297,
450308,
450318,
1253079,
},
["[DNT] Rescue Rope Ping"] = {
450298,
1289677,
},
["[DNT] Rescue Rope Beam"] = {
450299,
1289725,
},
["Cité des Fils"] = {
450301,
450309,
450320,
},
["Hydromellerie de Brassecendre"] = {
450302,
450310,
450321,
},
["Ara-Kara"] = {
450303,
450311,
450322,
},
["Brise-Aube"] = {
450304,
450312,
450323,
463434,
463437,
463445,
},
["Machine d’éveil"] = {
450314,
},
["Boss hors instance + créatures rares"] = {
450326,
},
["Raid : mode normal"] = {
450328,
},
["Raid : mode héroïque"] = {
450329,
},
["Élan écrasant"] = {
450334,
450335,
450342,
},
["Tissage royal"] = {
450337,
450341,
},
["Lance-bougie"] = {
450344,
463577,
},
["[DNT] RP Chat Bubble on Merrix"] = {
450351,
},
["[DNT] End Conversation"] = {
450363,
450371,
471290,
471291,
},
["[DNT] RP Chat Bubble on Lufsela"] = {
450370,
},
["Ne regardez jamais derrière vous"] = {
450373,
451447,
},
["Tirs extrapolés"] = {
450374,
},
["Précision de sentinelle"] = {
450375,
},
["Relâcher et recharger"] = {
450376,
},
["Ligne latérale"] = {
450378,
450845,
},
["Impulsion revigorante"] = {
450379,
451173,
},
["Les yeux fermés"] = {
450381,
},
["Arsenal symphonique"] = {
450383,
451194,
},
["Wounded Militia Despawn Timer [DNT]"] = {
450396,
},
["Lame impitoyable"] = {
450400,
},
["+20 à la pêche de Khaz Algar"] = {
450401,
},
["Vergêne murmurant"] = {
450402,
},
["[DND] Talk"] = {
450413,
},
["Kill Credit: Warding Shadelings [DNT]"] = {
450415,
},
["Inspiration ombreuse"] = {
450418,
450419,
},
["[DNT] Puzzle Indicator Light Aura"] = {
450420,
450422,
450423,
},
["Égouttement visqueux"] = {
450424,
450425,
450439,
},
["Expertise du chi"] = {
450426,
},
["Instincts martiaux"] = {
450427,
},
["Salve de salive"] = {
450428,
450430,
},
["Collision de conducteur de bougie"] = {
450429,
},
["Ascension finale"] = {
450435,
450436,
1292778,
1292779,
1292780,
1297075,
1297372,
1297380,
1298400,
},
["Percussive Maintanence [DNT]"] = {
450438,
},
["Spear Stalker Visual (Area Trigger)"] = {
450444,
},
["[DNT] Haywire Bot Knockback"] = {
450445,
},
["[DNT] Periodic Knockback Aura"] = {
450446,
},
["Paix et prospérité"] = {
450448,
},
["Carapace régénérante"] = {
450449,
},
["Célérité sauvage"] = {
450450,
},
["Fracas de griffes"] = {
450451,
455305,
},
["Rugissement tectonique"] = {
450454,
450473,
},
["[DNT] Open Present"] = {
450455,
},
["[DNT] Present Selector"] = {
450456,
},
["[DNT] Present Visuals - Unopened"] = {
450465,
},
["Pull chaud du Voile d’hiver"] = {
450467,
450525,
450649,
},
["Équipage de Cogn’Baff"] = {
450468,
450549,
450555,
450556,
450557,
450562,
450768,
},
["Ensemble d’armes de Grandpère Hiver"] = {
450470,
450679,
450771,
},
["Kit de train rapide"] = {
450471,
450782,
450803,
},
["Arsenal : massue de damniflore"] = {
450472,
},
["Arsenal : marteau de damniflore"] = {
450474,
},
["Arsenal : couteau de damniflore"] = {
450475,
},
["Arsenal : baguette de damniflore"] = {
450476,
},
["Arsenal : arme d’hast de damniflore"] = {
450477,
},
["Arsenal : bouclier de damniflore"] = {
450478,
},
["Arsenal : bâton de damniflore"] = {
450479,
},
["Arsenal : arc de damniflore"] = {
450481,
},
["Arsenal : glaive de guerre de damniflore"] = {
450482,
},
["Arsenal : épée de damniflore"] = {
450484,
},
["Arsenal : estramaçon de damniflore"] = {
450485,
},
["Arsenal : hache de damniflore"] = {
450486,
},
["Arsenal : branche de damniflore"] = {
450487,
},
["Bêêêêê !"] = {
450488,
450490,
},
["11.0 Delves - Order of Night - NPCs Interact - Ad on Aura - Raise Fist and Kneel (Hufton)"] = {
450489,
},
["Channel: LootHold [DNT]"] = {
450494,
},
["[DNT] Rock Jump Knockback"] = {
450498,
},
["Bave affaiblissante"] = {
450505,
472128,
},
["Aspect de l’harmonie"] = {
450508,
450521,
450526,
450531,
450567,
450711,
450763,
450769,
},
["Rage tourbillonnante"] = {
450513,
450515,
},
["Portée du vent"] = {
450514,
},
["Toile de pêche"] = {
450519,
450524,
450537,
450540,
450544,
450676,
450682,
450685,
450691,
450693,
450725,
450727,
450733,
450735,
450736,
450737,
450745,
450758,
450773,
457881,
457887,
457921,
457922,
460661,
},
["Agilité bondissante"] = {
450520,
},
["Déchiqueter la réalité"] = {
450530,
450543,
450582,
450822,
},
["[DNT] Push Quest"] = {
450533,
451134,
451135,
451136,
451138,
451139,
451140,
451141,
451142,
451143,
451144,
451145,
451146,
451147,
451148,
451149,
451150,
451151,
451152,
451153,
451154,
451155,
451156,
451157,
451158,
451159,
451161,
451162,
451163,
451164,
451165,
451166,
451167,
451168,
451170,
451171,
451172,
1246445,
},
["[DNT] Lure Credit"] = {
450539,
},
["Invocation de golems télécommandés"] = {
450542,
},
["Égide entoilée"] = {
450546,
},
["Quête acceptée – Landefrey – lorsque acceptée – Q2"] = {
450547,
},
["Marche de jade"] = {
450552,
450553,
},
["Harmonie des cieux"] = {
450558,
},
["Explosion de Flammille"] = {
450565,
452712,
452713,
},
["Appel de terreur de toile"] = {
450568,
457949,
472002,
472158,
472159,
},
["Flux de chi"] = {
450569,
450571,
450572,
450574,
450581,
450584,
450586,
},
["Terreur de toile"] = {
450573,
450575,
450578,
450592,
465878,
},
["Éjection d’excréments"] = {
450605,
},
["Boulet de Cano"] = {
450611,
452707,
452708,
},
["Fusée de Plic ploc"] = {
450621,
452718,
452719,
},
["Art rapide"] = {
450622,
450627,
},
["Pièce terminée"] = {
450623,
},
["Détermination céleste"] = {
450638,
},
["Toxified Veins"] = {
450660,
},
["Réaction caustique"] = {
450661,
},
["Runes de rupture"] = {
450677,
450861,
450862,
450863,
},
["Barbelures dentelées"] = {
450681,
450710,
450712,
450714,
},
["Porte un seau de minerai"] = {
450683,
},
["Attack Duel [DNT]"] = {
450694,
},
["KCtP: Citizen Interviewed Tally [DNT]"] = {
450695,
},
["Les Cinquante Versets de la résilience"] = {
450696,
},
["Les Cinquante Versets de la radiance"] = {
450699,
},
["Résilience intérieure"] = {
450706,
},
["Fureur focalisée"] = {
450707,
},
["Gardien de dévotion"] = {
450719,
},
["Ire de la dévotion"] = {
450721,
},
["Dinomite"] = {
450726,
458302,
},
["Effusion foudroyante"] = {
450729,
},
["Pierre ignée"] = {
450730,
450741,
450742,
450744,
},
["[DNT] Baelgrim's Fall Phase"] = {
450732,
},
["Forêt de Jade"] = {
450734,
},
["[DNT] Level 60 XP Amp"] = {
450740,
},
["Hurlement abyssal"] = {
450756,
464930,
1240828,
},
["[DNT] Kill Credit: Readying"] = {
450765,
},
["Trait de miel"] = {
450766,
},
["Biscuit de survivaliste"] = {
450770,
},
["Eau purifiée de survivaliste"] = {
450774,
},
["Système de Gouffres – Trésor pillé"] = {
450776,
},
["[DNT] Haimaz Dismount Ladder"] = {
450778,
},
["Projection tourbillonnante"] = {
450779,
450785,
450788,
450797,
450799,
},
["Cheer [DNT]"] = {
450780,
},
["Balayage à la pelle"] = {
450781,
},
["Lancer de parfum"] = {
450783,
450784,
450791,
},
["Salve de cendrevenin"] = {
450786,
},
["[DNT] Ore stack cast visuals"] = {
450787,
},
["Trait entropique"] = {
450790,
450792,
450795,
1254928,
},
["Potion de soins de survivaliste"] = {
450794,
},
["Potion de mana de survivaliste"] = {
450802,
},
["Flamme spontanée"] = {
450807,
},
["Carabine à fusée du cavalier rouge"] = {
450809,
450815,
450816,
450829,
},
["Lance à mine"] = {
450817,
},
["Lueur de bougie filante"] = {
450823,
},
["Lance-ombre de reconnaissance du vizir"] = {
450825,
},
["Courroux du feu"] = {
450831,
453385,
},
["Hold Broom [DNT]"] = {
450833,
459530,
},
["Balafre cosmique"] = {
450834,
},
["Lance-ombre de reconnaissance du général"] = {
450837,
},
["Combiner les éclats"] = {
450842,
},
["Siphon de voile des tempêtes"] = {
450843,
},
["Lance-ombre de reconnaissance de la Tisserande"] = {
450844,
},
["[DNT] Robot Approach Convo"] = {
450868,
},
["[DNT] Robot Takeoff Convo"] = {
450869,
},
["Manœuvre harmonique"] = {
450870,
},
["11.0 Delves - Order of Night - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
450871,
},
["Épines infinies"] = {
450872,
450873,
450886,
450887,
450898,
},
["Chevalière du prieuré"] = {
450877,
},
["Traverser les ombres"] = {
450878,
450879,
},
["See Chest (DNT)"] = {
450880,
},
["Fortification de la Lumière"] = {
450882,
},
["Lancer d’aiguillonneur des cendres"] = {
450885,
},
["[DNT] Trigger Convos"] = {
450888,
450894,
},
["Stratégie équilibrée"] = {
450889,
451508,
451514,
},
["Impact fromager"] = {
450890,
},
["Lancer de fromage"] = {
450891,
},
["Breuvage sans fond"] = {
450892,
},
["Véhicule de lancer de fromage"] = {
450893,
},
["Gros morceaux"] = {
450895,
},
["[DNT] Conversation Auras"] = {
450896,
},
["Appel de la ruche"] = {
450899,
},
["Poignée de varech"] = {
450906,
},
["Tornade de sable"] = {
450907,
},
["[DNT] Flap Upward Hint"] = {
450911,
},
["Voie de la résurgence"] = {
450912,
451084,
},
["Carapace imprégnée de sang"] = {
450914,
},
["Odeur fraîche"] = {
450918,
1217574,
},
["11.0 Delves - Nerubian - NPCs Interact - Ad on Aura - OmniCast and Cower (Hufton)"] = {
450919,
},
["Lumière détonante"] = {
450923,
450926,
450928,
},
["Emprise de la montagne"] = {
450924,
450929,
451696,
},
["Couvée explosive"] = {
450927,
},
["Spore Proc (DNT)"] = {
450932,
},
["Malédiction du martyr"] = {
450933,
},
["Glas de persécution"] = {
450939,
},
["Charge de cendres"] = {
450941,
450946,
450948,
450955,
},
["Fixer toutes les compétences de métier à 100"] = {
450951,
},
["Sol calciné par les cendres"] = {
450957,
},
["Le meilleur de Tocard"] = {
450959,
},
["[DNT] Drop 1 ore"] = {
450963,
},
["Voie des mille frappes"] = {
450965,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Player Detected - OUTSIDE POI 2. PING BACK TO VEHICLE"] = {
450966,
},
["11.0 Z2 - Max Level - CH3 - Q2 - OUTSIDE POI - Goblin Detect Kick"] = {
450967,
},
["Bolide Cogn’Baff"] = {
450968,
450971,
450975,
450977,
451012,
},
["Smash Crate [DNT]"] = {
450972,
},
["Bougie crache-étincelles"] = {
450974,
450995,
},
["Old God Aura to Boss"] = {
450976,
},
["Fierté de la Pandarie"] = {
450979,
},
["Fracassement d’existence"] = {
450980,
451016,
451080,
},
["Fort impact"] = {
450982,
451037,
451039,
},
["Protection et assistance"] = {
450984,
},
["Première ligne"] = {
450985,
451058,
472743,
},
["Contre toute attente"] = {
450986,
451061,
},
["Œil vétéran"] = {
450987,
},
["Affrontement déséquilibré"] = {
450988,
},
["Entraînement efficace"] = {
450989,
},
["Précision martiale"] = {
450990,
},
["Entraînement prédictif"] = {
450992,
451230,
},
["Garde vigilante"] = {
450993,
451233,
},
["Sagesse de la muraille"] = {
450994,
451242,
452684,
452685,
452688,
1250493,
1250495,
1250530,
1250961,
1272821,
},
["Étincelle des présages fracturée"] = {
450997,
},
["Rayon brise-volonté"] = {
450998,
451001,
451004,
451005,
451010,
},
["Blazing Oil Summon [DNT]"] = {
450999,
},
["Cuisiner avec les Heurtacier"] = {
451000,
451187,
452293,
},
["Huile flamboyante"] = {
451002,
},
["[DNT] Player Mounts Shraubendre - 11"] = {
451007,
},
["Debug"] = {
451009,
},
["Influence de mandataire oppresseur"] = {
451011,
},
["Clarté de l’intention"] = {
451017,
451181,
},
["Charge de déluge"] = {
451021,
1237196,
1262605,
},
["[DNT] Kill Credit  - To Bridge Earth and Sky"] = {
451022,
},
["[DNT] WQ Summon Skardyn T0"] = {
451025,
},
["[DNT] Ping Haimaz"] = {
451028,
},
["Mantra de ténacité"] = {
451029,
},
["Rage montante"] = {
451033,
},
["Mantra de pureté"] = {
451036,
451253,
451452,
},
["Âme des arcanes"] = {
451038,
453413,
1223522,
},
["Vigueur du tigre"] = {
451041,
},
["Rugissement des cieux"] = {
451043,
452701,
},
["Éclair de gelée royale"] = {
451044,
},
["[DNT] Ore Timer Visual"] = {
451045,
},
["Cadeau de générosité"] = {
451046,
451051,
451054,
451056,
},
["Drain de santé"] = {
451047,
465568,
},
["[DNT] Dropped Ore Picked Up"] = {
451048,
},
["Véhicule anti-incendie"] = {
451053,
},
["Is Moving (DNT)"] = {
451059,
},
["Moving Check (DNT)"] = {
451062,
},
["Compagnons mielleux"] = {
451064,
451065,
},
["<DNT> Push Loot"] = {
451066,
451068,
463137,
463139,
463159,
463160,
},
["Maillet sureki"] = {
451069,
451072,
451422,
451908,
},
["Outils de raids"] = {
451081,
},
["Toiles entropiques"] = {
451086,
},
["Delve Callout (DNT)"] = {
451087,
451088,
},
["Poser une bombe arathie"] = {
451091,
},
["Détonation de bombe arathie"] = {
451094,
},
["Carapace soyeuse"] = {
451097,
},
["Nova collante"] = {
451098,
},
["Fils entrelacés"] = {
451099,
451100,
},
["Cocon explosif"] = {
451104,
451107,
},
["Rage tacticienne"] = {
451112,
},
["Ombre figée"] = {
451114,
471662,
},
["Explosion abyssale"] = {
451119,
},
["Portail d’Immol’thar"] = {
451123,
},
["Œil d’Immol’thar"] = {
451126,
},
["Yeux d’Immol’thar"] = {
451127,
},
["Évacuation des faibles"] = {
451130,
451131,
451702,
},
["Surcharge de maintenance"] = {
451169,
},
["Ça tangue"] = {
451174,
},
["[DNT] Shadowvein Point Inn Area"] = {
451175,
},
["Contrecoup entropique"] = {
451176,
},
["Stabilité"] = {
451179,
},
["Fracas de 39,5 t"] = {
451183,
451185,
451188,
451202,
451216,
451217,
451219,
451220,
},
["[DNT] Light Stumble Periodic"] = {
451189,
},
["Invocation de feu 1"] = {
451191,
},
["Phasme marron"] = {
451193,
},
["[DNT] Medium Stumble Periodic"] = {
451196,
},
["Pas de feu"] = {
451197,
},
["[DNT] Heavy Stumble Periodic"] = {
451198,
},
["Rapport de la maîtresse de l’espionnage"] = {
451199,
},
["Vine Cosmetic [DNT]"] = {
451200,
},
["[DNT] No Stumble dummy"] = {
451201,
},
["Fly Desync [DNT]"] = {
451205,
451206,
},
["[DNT] Cosmetic - Web Beam Channel --> Left Hand"] = {
451208,
},
["[DNT] Cosmetic - Web Beam Channel --> Right Hand"] = {
451209,
},
["Conduit de lumière stellaire"] = {
451211,
},
["[DNT] Remove all stumbles"] = {
451212,
},
["Ruée du Vide"] = {
451218,
451221,
451222,
451252,
451295,
460051,
1229175,
1232619,
1232621,
1232622,
1232628,
1235308,
1272422,
1272778,
},
["Ombreflamme enveloppante"] = {
451224,
},
["reuse"] = {
451225,
},
["[DNT] Cosmetic - Web Beam Channel --> Special 1"] = {
451226,
},
["[DNT] Grant Kill Credit"] = {
451228,
457355,
458649,
460522,
460533,
460534,
460535,
},
["[DNT] Innkeeper Cosmetic - Web Beam - Special 1"] = {
451229,
},
["[DNT] Innkeeper Cosmetic - Web Beam - Right Hand"] = {
451231,
},
["[DNT] Innkeeper Cosmetic - Web Beam - Left Hand"] = {
451232,
},
["Delves - Check Object (DNT)"] = {
451236,
},
["Cosmetic - Holding Light Orb [DNT]"] = {
451237,
},
["Entaille d’ombreflamme"] = {
451241,
},
["Accrétion ténébreuse"] = {
451248,
},
["Pandémonium des cadeaux"] = {
451249,
451251,
451254,
451455,
451465,
451467,
451469,
451470,
451476,
451477,
451478,
451480,
451481,
451493,
451494,
451503,
451506,
451509,
451521,
452188,
},
["Afflux démoniaque"] = {
451258,
451263,
451266,
452402,
452416,
452435,
452443,
452449,
452452,
452462,
452463,
452489,
452491,
452492,
452493,
452499,
453323,
456641,
469995,
1238696,
1245496,
1245511,
1245514,
1245628,
1245630,
},
["Catalyzing Toxin"] = {
451260,
451282,
},
["Botte"] = {
451265,
},
["[DNT] Apply pickup trigger to dropped ore"] = {
451267,
},
["Holy Fire Flashbang - 1 [DNT]"] = {
451269,
},
["Séquelles de flamméclair"] = {
451272,
451502,
},
["Tempête de pointes"] = {
451273,
451277,
451362,
},
["Toxine concentrée"] = {
451278,
460804,
464640,
464736,
},
["Arme sureki"] = {
451279,
451283,
452055,
452056,
},
["Charge pourrissante"] = {
451280,
451284,
451291,
},
["Vase pourrissante"] = {
451285,
451287,
},
["Holy Fire Flashbang - 2 [DNT]"] = {
451286,
},
["Rempart noir"] = {
451288,
451305,
451310,
459186,
},
["Inertie stellaire"] = {
451289,
},
["<DNT> Remembered"] = {
451290,
},
["<DNT> Name Override"] = {
451293,
1227201,
},
["Prise d’inertie"] = {
451294,
451297,
451298,
},
["Venom Reaction"] = {
451296,
},
["Visibility Aura 1"] = {
451300,
},
["Visibility Aura 2"] = {
451301,
},
["Order of Night Invisible [DNT]"] = {
451307,
},
["Œil de la Reine"] = {
451309,
},
["Invocation d’apparition"] = {
451314,
451700,
451860,
451861,
451862,
451864,
451865,
},
["Kicked [DNT]"] = {
451316,
},
["Moteur en fusion"] = {
451317,
},
["Knockdown Dust [DNT]"] = {
451318,
},
["Moteur erratique"] = {
451319,
461325,
},
["Reactive Toxin"] = {
451320,
},
["Stolen Loader (DNT)"] = {
451322,
},
["Téléportation 5 m derrière la cible"] = {
451323,
},
["Kick [DNT]"] = {
451325,
},
["Generic Timer [DNT]"] = {
451326,
},
["Expédition du Vide"] = {
451332,
451333,
451335,
451510,
},
["Efforts intenses"] = {
451334,
},
["Conversion du chapeau à tentacules"] = {
451336,
},
["Conversion du chapeau en forme de poisson"] = {
451337,
},
["Conversion du chapeau à boire de Nat"] = {
451338,
},
["Conversion des bottes de la baie"] = {
451339,
},
["Conversion du chapeau de pêcheur usé"] = {
451340,
},
["Conversion des bottes de pêche extrême de Nat Pagle"] = {
451341,
},
["Conversion du chapeau de pêche déformé"] = {
451342,
},
["Conversion du chapeau de Nat"] = {
451343,
},
["Conversion de la coiffe de pêche de Sombrelune"] = {
451344,
},
["Conversion des croquenots d’Art l’Hameçon"] = {
451345,
},
["Conversion des godillots d’Art l’Hameçon"] = {
451346,
},
["Conversion des bottines d’Art l’Hameçon"] = {
451347,
},
["Conversion des sandales d’Art l’Hameçon"] = {
451348,
},
["Conversation sur la restauration du moulin à eau"] = {
451363,
},
["Toxine diluée"] = {
451366,
451720,
451727,
453615,
},
["Chandelle réconfortante"] = {
451367,
451368,
},
["Ténèbres de renforcement"] = {
451369,
1237251,
1237593,
1238182,
1246912,
1261165,
1281454,
},
["[DNT] Stability new application"] = {
451370,
},
["[DNT] Remove Stability"] = {
451371,
},
["Stabilisation !"] = {
451372,
451373,
451374,
451375,
},
["Un équilibre parfait !"] = {
451376,
},
["[DNT] Stabilize! Override"] = {
451377,
},
["Tactique téméraire"] = {
451379,
},
["[DNT] Big Stumble"] = {
451388,
},
["[DNT] Lose Stability (minor)"] = {
451390,
},
["Transperceur d’esprit"] = {
451391,
451392,
451393,
451394,
},
["[DNT] Lose Stability (medium)"] = {
451399,
},
["[DNT] Lose Stability (major)"] = {
451400,
},
["[DNT] WQ Summon Skardyn T2"] = {
451401,
},
["Invasive Sporecap (DNT)"] = {
451404,
},
["Blocker Aura 3 [DNT]"] = {
451416,
},
["Béhémoth sombre"] = {
451417,
},
["Manuel de stratégie dédicacé"] = {
451418,
},
["Juste un sac de cire"] = {
451419,
},
["Radiating Gloom"] = {
451420,
451450,
},
["Barrage diaphane"] = {
451423,
451426,
451427,
451428,
451429,
},
["Réussite professionnelle"] = {
451424,
},
["11.0 Delves - Fungarian - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
451431,
},
["Majesté du phénix"] = {
451440,
453329,
},
["[DNT] Depositing Aura"] = {
451444,
},
["[DNT] Ore Deposited"] = {
451446,
},
["[DNT] Ore Deposit Visual"] = {
451449,
},
["Mélange martial"] = {
451454,
451457,
},
["Tourbi-Murgle !"] = {
451461,
451464,
},
["Éléments ordonnés"] = {
451462,
451463,
451754,
},
["Technique passive défensive générale – Tissu"] = {
451472,
456228,
},
["Restauration visqueuse"] = {
451473,
},
["Cône de Purgle !"] = {
451474,
451475,
},
["Beetle Breach [DNT]"] = {
451482,
451537,
},
["Tunnel de rupture"] = {
451483,
},
["Intensité du combattant"] = {
451485,
},
["Rasoir-céleste sureki"] = {
451486,
},
["Rasoir-céleste réapprivoisé"] = {
451487,
},
["[PH] NerubianWarbeastMount (Orange)"] = {
451488,
},
["Siesbarg"] = {
451489,
},
["Rasoir-céleste ascendant"] = {
451491,
},
["Élan de courage"] = {
451495,
},
["Heurtoir du néant"] = {
451496,
451532,
451533,
451543,
},
["Émersion…"] = {
451497,
},
["Vol à la Beurgle !"] = {
451501,
},
["Frappes consécutives"] = {
451515,
},
["Pris sur le fait"] = {
451516,
451517,
451519,
},
["[DNT] REMOVE Carrying Ore"] = {
451518,
},
["[DNT] Leper Gnome Setup"] = {
451520,
},
["Tourbillon pivotant"] = {
451524,
},
["Savoir du temple Brisé"] = {
451529,
451859,
},
["Croissant d’acier"] = {
451530,
451531,
},
["[DNT] Ride Floating Vehicle"] = {
451535,
},
["Bulle joueuse"] = {
451538,
},
["Invocation de corne-de-schiste sabot-agile insaisissable"] = {
451541,
},
["Invocation de perce-grotte insaisissable"] = {
451542,
},
["Vigie de sentinelle"] = {
451546,
451564,
},
["Invocation de fouisseur kaheti insaisissable"] = {
451547,
},
["Invocation de freux de l’orage insaisissable"] = {
451548,
},
["Invocation de trotteuse kaheti insaisissable"] = {
451549,
},
["Invocation de cendrabeille fumante insaisissable"] = {
451550,
},
["Invocation de rampe-fonds kaheti insaisissable"] = {
451551,
},
["Invocation de corne-de-schiste insaisissable"] = {
451552,
},
["Invocation de ver brassetempête insaisissable"] = {
451553,
},
["Invocation de krolusk insaisissable"] = {
451554,
},
["Invocation de loup des tempêtes insaisissable"] = {
451555,
},
["Invocation de rôdeur insaisissable"] = {
451556,
},
["Invocation de creusepierre kaheti insaisissable"] = {
451557,
},
["Invocation de freux de la tempête insaisissable"] = {
451558,
},
["Invocation de creuseur griffe-d’acier insaisissable"] = {
451559,
},
["Invocation de krolusk défense-rasoir insaisissable"] = {
451560,
},
["Invocation de loup du Maelström insaisissable"] = {
451561,
},
["Invocation de cendrabeille insaisissable"] = {
451562,
},
["Loot Enabler [DNT]"] = {
451563,
},
["Orbe de toile"] = {
451567,
},
["Résistance à la réfraction"] = {
451568,
},
["Voile des tempêtes protecteur"] = {
451570,
},
["Jade à focalisation unique"] = {
451573,
},
["Blessure au combat"] = {
451575,
},
["[DNT] Aggro Pull"] = {
451578,
},
["Lancer des étinsels"] = {
451586,
},
["Hold Book [DNT]"] = {
451587,
1250404,
1253167,
1258328,
1258412,
},
["Surveying [DNT]"] = {
451588,
},
["Source lumineuse"] = {
451592,
451595,
451597,
},
["Rayon d’expulsion"] = {
451593,
451594,
451596,
451599,
451600,
451601,
452208,
464947,
468326,
471445,
471450,
},
["Cosmetic - Smoke / Spark - Base Attachment"] = {
451603,
},
["Pas fluides"] = {
451608,
},
["Cible de bombe de toile"] = {
451611,
},
["Flamme du Crépuscule"] = {
451612,
451613,
451617,
},
["Braise du Crépuscule"] = {
451614,
451615,
451616,
},
["[DNT] Ausgazur Covered in Wax"] = {
451697,
},
["Dynamisation d’E.D.N.A"] = {
451705,
},
["Déguisement de mascotte"] = {
451707,
451708,
},
["[DNT] Set Visual"] = {
451731,
},
["Invocation de loup du Maelström cuiracier insaisissable"] = {
451733,
},
["Membrane gluante"] = {
451734,
451736,
},
["Interruption réussie"] = {
451735,
},
["[DNT] Fog Effect"] = {
451737,
},
["[DNT] Void area hazard visual"] = {
451739,
},
["Insigne de vol de chevaucheur de tempête"] = {
451742,
451748,
451750,
},
["Tabard terrestre"] = {
451744,
451745,
451746,
451747,
451749,
},
["Ping Pet Feeder [DNT]"] = {
451756,
},
["Forme-cratères"] = {
451757,
},
["Inventivité explosive"] = {
451760,
},
["Food Toss [DNT]"] = {
451762,
},
["Flamme rayonnante"] = {
451763,
451764,
1254658,
1254659,
1254660,
1254661,
1254662,
1254663,
},
["[DNT]Blue Dragon Teleport In Cosmetic"] = {
451765,
},
["Scanner Teleport [DNT]"] = {
451768,
451942,
451992,
},
["[DNT] Reset Gnomes"] = {
451772,
},
["Lancer d’engrenage"] = {
451778,
},
["Shadowvein Power Substation INVESTIGATION Credit [DNT]"] = {
451780,
},
["Horreur infinie"] = {
451782,
451790,
451791,
451794,
451795,
451796,
451801,
},
["Rituel de lumière diffuse"] = {
451783,
451784,
451785,
451788,
451789,
},
["Destruction de gravats"] = {
451786,
},
["[DNT]Braunpyke Res Cosmetic"] = {
451787,
},
["Conversion de chapeau en trame-sauvage"] = {
451797,
},
["Conversion de chapeau en trame sauvage de virtuose"] = {
451798,
},
["Conduits abyssaux"] = {
451802,
},
["Vert arsenic"] = {
451804,
451813,
},
["Explosion bouffie"] = {
451814,
451815,
},
["[DNT] hazard stop ping"] = {
451819,
},
["Tempête gluante"] = {
451820,
451834,
451841,
},
["Application de renfort d’armure lié à la tempête"] = {
451821,
451824,
451825,
},
["Heurtoir pulvérisant"] = {
451822,
},
["Double menace"] = {
451823,
451835,
451839,
},
["Application de renfort d’armure de défense"] = {
451826,
451827,
451828,
},
["Application de renfort d’armure à double couche"] = {
451829,
451830,
451831,
},
["Évolution cataclysmique"] = {
451832,
452488,
},
["Clé de coffret réparée"] = {
451838,
453185,
1219467,
1239571,
1254739,
1269905,
1269906,
1280013,
},
["Dévoration matérielle"] = {
451840,
451847,
},
["Fusées de toit"] = {
451842,
451852,
},
["Quête du ravin d’Abondabîme"] = {
451844,
},
["Empressement aberrant"] = {
451845,
},
["Clé du Gouffre rare de l’Assemblée des profondeurs achetée"] = {
451846,
},
["Violet royal"] = {
451850,
451851,
},
["Rouge carmin"] = {
451853,
451863,
},
["[DNT]Holy Cosmetic Missiles"] = {
451855,
451858,
},
["[DNT] Aemyra Gossip Script"] = {
451857,
},
["Ombres aberrantes"] = {
451866,
},
["[DNT] Wagon Event Wave 1"] = {
451867,
451870,
},
["Secousse de masse"] = {
451871,
},
["Combustion spontanée"] = {
451875,
},
["Guidage de crabe"] = {
451876,
},
["Éclair bleu"] = {
451877,
451885,
},
["Mettre l’appât dans l’eau"] = {
451878,
456116,
},
["[DNT] Wagon Event Active"] = {
451879,
},
["Assemblage de robot"] = {
451883,
451890,
},
["Ocre jaune"] = {
451889,
451891,
},
["Orbe de mornetoile"] = {
451893,
451913,
451936,
452041,
452045,
},
["Renforcement aberrant"] = {
451895,
},
["[DNT]Grand Gluttony Energy"] = {
451899,
},
["Trait d’étincelle"] = {
451900,
},
["Surekian Gavel (ground visual)"] = {
451907,
},
["Gardien de cire"] = {
451924,
},
["Grâce de Beledar"] = {
451929,
451930,
451931,
},
["Afflux d’azérite III"] = {
451934,
},
["Journal de pêche – En savoir plus – Mulet perlé traînard"] = {
451935,
},
["Vent ombreux"] = {
451939,
456539,
},
["[DNT] Wagon Event Credit"] = {
451941,
},
["Rapidité de jade"] = {
451943,
},
["Journal de pêche – En savoir plus – Perche sanglante"] = {
451944,
},
["Journal de pêche – En savoir plus – Esturgeon cristallin"] = {
451945,
},
["Journal de pêche – En savoir plus – Rhodeus bismuth"] = {
451946,
},
["Journal de pêche – En savoir plus – Brochet de Dorn"] = {
451947,
},
["Journal de pêche – En savoir plus – Bar muet des rivières"] = {
451948,
},
["Journal de pêche – En savoir plus – Poisson-marteau d’Arathor"] = {
451949,
},
["Journal de pêche – En savoir plus – Requin-misère d’Azj-Kahet"] = {
451950,
},
["Journal de pêche – En savoir plus – Truite à branchies dorées"] = {
451951,
},
["Journal de pêche – En savoir plus – Vairon grignoteur"] = {
451952,
},
["Journal de pêche – En savoir plus – Poisson-coque pâle"] = {
451953,
},
["Journal de pêche – En savoir plus – Pseudochromide"] = {
451954,
},
["Journal de pêche – En savoir plus – Cherchepêche rugissant"] = {
451955,
},
["Journal de pêche – En savoir plus – Poisson arc-en-ciel spéculaire"] = {
451956,
},
["Journal de pêche – En savoir plus – Mirétoile murmurant"] = {
451957,
},
["Journal de pêche – En savoir plus – Roussette sanguine"] = {
451958,
451967,
},
["Journal de pêche – En savoir plus – Hémitriptère hérissé"] = {
451959,
},
["Journal de pêche – En savoir plus – Poisson-appât de la reine"] = {
451960,
},
["Journal de pêche – En savoir plus – Poisson-goule maudit"] = {
451961,
},
["Journal de pêche – En savoir plus – Kah, roi des profondeurs"] = {
451962,
},
["Journal de pêche – En savoir plus – Entrée"] = {
451969,
},
["Poing de lave"] = {
451971,
455136,
},
["Annuler Gros viscères"] = {
451973,
},
["Invocation de monstres kobyss"] = {
451979,
},
["Bière robuste de Kreeg"] = {
451981,
},
["Boire de l’alcool"] = {
451982,
1304391,
},
["S’entraîner au ravage"] = {
451985,
451987,
451988,
},
["[DNT] Courier Hazard Knockdown"] = {
451986,
},
["[DNT] Apply knockdown area trigger"] = {
451990,
},
["Random Mount - Periodic [DNT]"] = {
451995,
},
["Forge une hache"] = {
451996,
452017,
},
["Débordement visqueux"] = {
451997,
},
["[DNT] Ride River Raft"] = {
451998,
},
["Fragment de lumière"] = {
451999,
452001,
453956,
454051,
454299,
},
["[DNT] Summon River Raft"] = {
452000,
},
["Encourager !"] = {
452002,
},
["Réinitialisation d’énigme des tuyaux"] = {
452006,
},
["Ruban"] = {
452010,
},
["[DNT] Shadowy Effect"] = {
452011,
},
["Encouragements récents"] = {
452015,
},
["[DNT] Push Kobyss Loot"] = {
452020,
},
["Arcane Phoenix - Dissolve Spell - In"] = {
452021,
},
["Play Failure Sound - Sad or Annoyed"] = {
452022,
},
["Flammes oppressantes"] = {
452023,
452024,
},
["Play Success Sound - Happy"] = {
452026,
},
["Ensemble : tenue de parade terrestre en cuivre"] = {
452029,
},
["Bond de la tempête"] = {
452031,
452033,
452035,
452044,
},
["Balayage sombre"] = {
452032,
1234524,
1234534,
},
["[DNT]Large Egg Collision"] = {
452038,
452856,
},
["Récolte de viscères"] = {
452040,
},
["Arcane Phoenix - Dissolve Spell - State Out"] = {
452042,
},
["Aura Periodic Talk>Talk (STRINGID target) [DNT] Longer Delay"] = {
452046,
},
["[DNT] Conversation Ping - Longer Delay"] = {
452047,
},
["[DNT] Bungee Jump 01"] = {
452051,
},
["[DNT] Bungee Jump 02"] = {
452052,
},
["[DNT] Bungee Jump"] = {
452053,
},
["Coagulation visqueuse"] = {
452054,
},
["[DNT] Raft Motor Cosmetic"] = {
452074,
},
["Décapiteur sureki"] = {
452084,
452085,
452090,
452167,
},
["[DNT]Twilight Drake RP"] = {
452087,
},
["Zed-Zed redémarre la centrale électrique"] = {
452088,
},
["11.0 Z2 - Max Level - Q8 - PING - Dagran Inside Station Conversation 2"] = {
452089,
},
["Manipulation visqueuse"] = {
452091,
},
["[DNT] Lisky is with Player"] = {
452092,
},
["[DNT] Cancel Lisky is with player aura"] = {
452093,
},
["[DNT] Drake Trap Area Trigger"] = {
452095,
},
["[DNT] Jump In Place"] = {
452097,
452102,
},
["Ténèbres figées"] = {
452099,
},
["Steam Summon [DNT]"] = {
452106,
452110,
},
["Marqueur des Marcheurs du temps (Classic)"] = {
452107,
},
["Souvenir de moi-même"] = {
452114,
},
["Croc sinistre"] = {
452118,
},
["[DNT] \"Special Assignment: A Pound of Cure\" - Stalactite Rockets 03 - Stalactite Falls"] = {
452120,
},
["Animation des ombres"] = {
452121,
452127,
452144,
452145,
},
["Sélection aléatoire d’anguille d’élite"] = {
452122,
},
["[DNT] Trigger Conversation"] = {
452123,
},
["Sélection aléatoire de squelette visqueux d’élite"] = {
452124,
},
["Sélection aléatoire de crabe d’élite"] = {
452125,
},
["[DNT]I'm Listening"] = {
452126,
},
["[DNT]Get outta here!"] = {
452129,
},
["Sélection aléatoire de makrura d’élite"] = {
452131,
},
["Sélection aléatoire de dracamandre d’élite"] = {
452132,
},
["[DNT] Carrying Gear Aura"] = {
452138,
},
["Dégagez-moi ça !"] = {
452142,
},
["Pierre tombale nérubienne"] = {
452143,
},
["Cocon d’œufs"] = {
452146,
452251,
452842,
452846,
452847,
452848,
452850,
},
["[DNT]Stop Yapping"] = {
452147,
},
["Direct rigoureux"] = {
452151,
},
["Beaucoup trop facile !"] = {
452152,
},
["Bouclier de chandelle"] = {
452153,
},
["Fourche déchaînée"] = {
452158,
},
["Éclaboussure chimique"] = {
452160,
},
["Surekian Decapitator (ground visual)"] = {
452163,
},
["Complainte funeste"] = {
452164,
},
["Stridence assourdissante"] = {
452169,
452176,
472980,
},
["Chant de la soie"] = {
452171,
},
["Lait infusé au miel de feu"] = {
452172,
452182,
452202,
},
["[DNT] Placeholder Derby Aura"] = {
452175,
},
["Charge fervente"] = {
452177,
452178,
},
["10.2.7 - Troll - Heritage - Northern Stranglethorn - Ward of Laze (ZCS)"] = {
452179,
},
["[DNT] Bubble Illusion"] = {
452180,
452181,
},
["Esprit de vieille peau"] = {
452183,
},
["Protocole d’expulsion"] = {
452186,
},
["Vision tellurique"] = {
452187,
},
["Sac de champignons en colère"] = {
452191,
452197,
452199,
452200,
},
["Guerrier ou guerrière"] = {
452193,
},
["Ponction tellurique"] = {
452196,
453758,
},
["Eurêka"] = {
452198,
},
["Lumière jaillissante"] = {
452203,
},
["Jaillissement lumineux"] = {
452204,
452206,
},
["[DNT]Black Blood Nozzle On"] = {
452211,
},
["Vol draconique sélectionné"] = {
452212,
452213,
},
["Analyse d’anomalie"] = {
452214,
},
["[DNT] Player Can See Ausgazur's Gems - Aura"] = {
452216,
},
["[DNT] AFK Aura - Checking"] = {
452217,
},
["Tonno"] = {
452223,
},
["Cosmetic - Reading Book - All Races [DNT]"] = {
452224,
454034,
},
["Lance-araignée"] = {
452227,
},
["Morsure d’araignée"] = {
452229,
},
["[DNT]Medium Egg Collision"] = {
452234,
452853,
},
["Cri perçant de la chasse"] = {
452235,
},
["[DNT] Spawn Fog Ambusher"] = {
452236,
},
["Coagulation terrifiante"] = {
452237,
452239,
452245,
452299,
452313,
},
["[DNT] REMOVE courier auras"] = {
452238,
},
["[DNT] Spooked Cow -  Ping Spell"] = {
452240,
},
["[DNT] Roaming Mongrel -  Ping Spell"] = {
452241,
456316,
},
["Build Stall [DNT]"] = {
452246,
460232,
},
["Approche RP"] = {
452249,
},
["Fiole de Sang noir"] = {
452261,
452262,
452263,
},
["Créature en train de manger/hacher"] = {
452264,
453001,
453004,
},
["Cancel all Auras [DNT]"] = {
452265,
},
["Niveau ?"] = {
452267,
458732,
1260976,
},
["[DNT]Personal Tabard Kill Credit Spell"] = {
452268,
},
["Rose du bosquet profond"] = {
452269,
},
["La relève de la garde-robe"] = {
452271,
},
["11.0 Delves - Kobyss - NPCs Interact - Ad on Aura - Talk and Talk"] = {
452273,
},
["Visions aberrantes"] = {
452279,
},
["[DNT] Theater Area Trigger"] = {
452281,
},
["Titan Containment [DNT]"] = {
452282,
},
["[DNT] Sit + Eat Meat"] = {
452283,
1294730,
},
["Brin du seigneur"] = {
452288,
},
["Asservir la terre"] = {
452294,
},
["[DNT] Z'kaxt Area Trigger"] = {
452295,
},
["[DNT] Tox Area Trigger"] = {
452296,
},
["[DNT] Van'atka Area Trigger"] = {
452297,
},
["[DNT] Kahtex Area Trigger"] = {
452298,
},
["Montures assorties"] = {
452302,
},
["Cosmetic - Sleep Zzz - Break on Combat"] = {
452303,
},
["Armure ancestrale des Terrestres"] = {
452304,
},
["Escrime bénie"] = {
452306,
452308,
452309,
},
["Signe du passé"] = {
452307,
},
["Expulsion infectée"] = {
452314,
452317,
452320,
},
["[DNT] Dummy Aura - Ribbon obtained"] = {
452322,
},
["Assistance des montures"] = {
452324,
452327,
},
["[DNT] Flap"] = {
452329,
},
["Pluie d’éclairs"] = {
452334,
},
["Brin des sublimés"] = {
452337,
},
["[DNT] Kobyss Pause Animation"] = {
452338,
},
["Jaillissement de Lumière"] = {
452339,
452340,
},
["[DNT] Arathi Pause Animation"] = {
452342,
},
["[DNT] Eyes Aura"] = {
452344,
},
["[DNT] Earthen Pause Animation"] = {
452345,
},
["Eyes Aura [DNT]"] = {
452346,
},
["Elles vous regardent…"] = {
452347,
},
["[DNT] Nerubian Pause Animation"] = {
452348,
},
["Horreur aberrante"] = {
452350,
},
["[DNT] Human Pause Animation"] = {
452352,
},
["[DNT] Goblin Pause Animation"] = {
452353,
},
["[DNT] Orc Pause Animation"] = {
452354,
},
["[DNT] Player Control - Aura - Disable Health Regen"] = {
452355,
},
["[DNT] Draenei Pause Animation"] = {
452357,
},
["[DNT]Flag Personal Tabard Tracking Quest"] = {
452358,
},
["Brin de la reine"] = {
452360,
},
["Brin du Scindé"] = {
452361,
452365,
452366,
452800,
452801,
452804,
},
["Invocation de Serre-sauvage"] = {
452362,
},
["[DNT] DEPRECATED"] = {
452364,
},
["Brin de la sage"] = {
452367,
},
["Not Attacking Aura [DNT]"] = {
452373,
},
["Frappe raide"] = {
452378,
},
["Hache de défenseur de la tempête"] = {
452381,
},
["[DNT]Void Rock smoke"] = {
452383,
},
["Combiner les éclats de carburant"] = {
452385,
},
["Stomp Beetles - Damage Spell [DNT]"] = {
452386,
},
["Cavalier de l’Apocalypse – sort de dissolution – intérieur – GIVRE"] = {
452387,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry Special Egg"] = {
452388,
},
["Cavalier de l’Apocalypse – sort de dissolution – extérieur – GIVRE"] = {
452390,
},
["Cavalier de l’Apocalypse – sort de dissolution – intérieur – SANG"] = {
452391,
},
["Cavalier de l’Apocalypse – sort de dissolution – extérieur – SANG"] = {
452393,
},
["Cavalier de l’Apocalypse – sort de dissolution – intérieur – DÉCOMPOSITION"] = {
452394,
},
["[DNT] Wagon Event Wave 2"] = {
452396,
452397,
},
["[DNT] Wagon Event Wave 3"] = {
452398,
452399,
},
["[DNT] Create Gales"] = {
452400,
},
["Vague d’apathie"] = {
452403,
453263,
},
["Poursuite de la colère"] = {
452404,
},
["Haine focalisée"] = {
452405,
},
["Incendier la douleur"] = {
452406,
453286,
},
["Déchirement de l’âme amélioré"] = {
452407,
},
["Transformation violente"] = {
452409,
},
["Tourment persistant"] = {
452410,
453314,
},
["Fureur déliée"] = {
452411,
1240025,
1240027,
},
["Élève de la souffrance"] = {
452412,
453236,
453239,
},
["Montée du monstre"] = {
452414,
452550,
},
["Intensité démoniaque"] = {
452415,
},
["Explosion de scorpion"] = {
452417,
},
["[DNT] Dynamite Summon"] = {
452420,
},
["Explosifs terrestres"] = {
452421,
},
["Étudier les notes"] = {
452422,
},
["[DNT] Activate Console"] = {
452426,
},
["[DNT] Deactivate Console"] = {
452427,
},
["11.0 Delves - Kobyss - NPCs Interact - Ad on Aura - Roar and Cower (Hufton)"] = {
452431,
},
["Volée de barrage des arcanes"] = {
452438,
},
["Éclair foudroyant"] = {
452445,
463800,
463803,
470056,
470064,
470129,
474712,
},
["Caches de tisse-rats"] = {
452446,
},
["Trésor : caches de tisse-rats"] = {
452447,
},
["Invocation rapide"] = {
452450,
},
["Cavalier de l’Apocalypse – sort de dissolution – extérieur – DÉCOMPOSITION"] = {
452453,
},
["Cavalier de l’Apocalypse – sort de dissolution – intérieur – IMPIE"] = {
452455,
},
["Applaudir"] = {
452458,
452461,
452471,
},
["Installer le mouchard"] = {
452465,
452510,
},
["Cavalier de l’Apocalypse – sort de dissolution – extérieur – IMPIE"] = {
452467,
},
["Restauration de la terre"] = {
452468,
},
["Réparation des fissures"] = {
452469,
},
["Panier de fleurs draconiques"] = {
452473,
},
["[DNT] Ward Stone Aura 01"] = {
452477,
},
["[DNT] Ward Stone Aura 02"] = {
452478,
},
["[DNT] Ward Stone Aura 03"] = {
452479,
},
["Fleur rubis"] = {
452480,
},
["Lys azur"] = {
452481,
},
["Fleur viridienne"] = {
452482,
},
["Iris d’obsidienne"] = {
452483,
},
["Pâquerette touchée par le temps"] = {
452484,
},
["Désolation gangrenée"] = {
452486,
},
["Feu dévorant"] = {
452487,
456640,
},
["Cachet funeste"] = {
452490,
462030,
469991,
},
["Combattre à travers les flammes"] = {
452494,
},
["Regard abyssal"] = {
452497,
},
["[DNT] Caught That Kills You"] = {
452500,
},
["Attrapé qui vous tue"] = {
452501,
},
["Ferveur sombre"] = {
452502,
},
["Attribution des interfaces"] = {
452504,
464242,
464243,
464244,
464245,
464246,
464247,
},
["Colis de la Tisserande"] = {
452505,
},
["Coffre de guerre du général"] = {
452507,
},
["Monuments héroïques"] = {
452508,
},
["Primes et monuments"] = {
452509,
},
["[DNT] Shalewing"] = {
452512,
},
["Ire terrestre"] = {
452514,
452518,
452890,
},
["[DNT] Greench Died"] = {
452517,
},
["Ruse de l’invention"] = {
452519,
},
["Invocation de colosse vive-pierre"] = {
452520,
},
["Invocation de massacreuse de la reine"] = {
452521,
},
["Coffres du vizir"] = {
452522,
},
["Échange diplomatique"] = {
452523,
},
["Perturbations et fouilles"] = {
452525,
},
["Cocooned - TESTING [DNT]"] = {
452527,
},
["Invocation d’ancien P3"] = {
452531,
},
["Malice magiques"] = {
452533,
},
["Invocation de gardien ancien"] = {
452534,
},
["Sphère éthérée"] = {
452535,
452547,
452554,
},
["Main du destin"] = {
452536,
},
["Pièce prédestinée (pile)"] = {
452538,
452917,
},
["Pièce prédestinée"] = {
452542,
452544,
452555,
452557,
452558,
452559,
452740,
452741,
452742,
453010,
453012,
453014,
453016,
},
["[DNT]Dead Red Dragon"] = {
452549,
},
["Chronomètre de drapeau"] = {
452551,
},
["Invocation d’âme corrompue"] = {
452553,
},
["Invocation de sentinelle sombre"] = {
452564,
},
["Intelligence effroyable"] = {
452565,
},
["Vomissure de rebuts"] = {
452567,
},
["Eligibility Aura [DNT]"] = {
452569,
1312040,
},
["Start Event for Linked Quests [DNT]"] = {
452572,
454457,
467495,
468217,
469157,
474458,
1213953,
1216899,
1219106,
1269177,
1269344,
1270106,
},
["[DNT]Grim Batol Elementalist RP Channel"] = {
452577,
},
["Lumberjack Freed [DNT]"] = {
452579,
},
["[DNT]Rain of Fire RP"] = {
452580,
452581,
},
["[DNT] grant item: mangled taro"] = {
452582,
},
["Prendre du taro"] = {
452585,
452587,
},
["[DNT] grant item: pristine taro"] = {
452586,
},
["[DNT]Lava Burst"] = {
452588,
452589,
452628,
452629,
452630,
452631,
},
["Grant Kill Credit + item: garlic collected [DNT]"] = {
452590,
},
["Bobine de fil éternel"] = {
452591,
457985,
457989,
457992,
457994,
457995,
457996,
},
["[DNT]Lava Hand Visual"] = {
452627,
},
["Grant Kill Credit: Sous progress [DNT]"] = {
452632,
},
["Peler de l’ail"] = {
452633,
},
["Brunoise de taro"] = {
452634,
},
["Hacher des herbes"] = {
452635,
},
["Couper des blettes"] = {
452636,
},
["Question : grotte ?"] = {
452637,
},
["Question : recette ?"] = {
452638,
},
["Question : légumes ?"] = {
452639,
},
["[DNT] Sous override"] = {
452640,
},
["Grant Kill Credit: Question asked [any] [DNT]"] = {
452641,
},
["Hippogriffe aigreplume"] = {
452643,
},
["Area Trigger visual (Circle + Arrow) [DNT]"] = {
452644,
},
["Ours de chasse amani"] = {
452645,
},
["[DNT] \"Here's the Plan\" - Listen to Faerin - Gossip Controller Aura"] = {
452646,
},
["Invocation de projecteur de possibilité professionnelle portable"] = {
452647,
},
["KC: Helped Small - House [DNT]"] = {
452648,
},
["[DNT] Credit: Fog Dispersed"] = {
452652,
},
["Paillasse d’alchimie"] = {
452655,
},
["Débrumateur"] = {
452657,
},
["Appeler Klonkeur !"] = {
452658,
452659,
},
["Apparition de souvenir"] = {
452660,
452663,
},
["Monter sur Klonkeur"] = {
452662,
},
["[DNT]Cosmetic Black Blood Missile - Small"] = {
452668,
},
["[DNT] cooking done ping"] = {
452669,
},
["[DNT]Cosmetic Black Blood Missile"] = {
452670,
},
["Décharge concentrée"] = {
452671,
},
["Water Pulse Trap (DNT)"] = {
452672,
},
["Lutrin d’enchantement"] = {
452674,
},
["Atelier de bricolage"] = {
452675,
},
["Table à dessin de calligraphie"] = {
452676,
},
["Établi de joaillerie"] = {
452677,
},
["Établi de travail du cuir"] = {
452678,
},
["Table de couture"] = {
452679,
},
["[DNT] Credit: Start Maintenance"] = {
452680,
},
["[DNT] Danagh Summon"] = {
452682,
},
["[DNT] Maintain Danagh Summon"] = {
452683,
},
["Event if Ch3 Q06.5 Both Completed [DNT]"] = {
452690,
},
["[DNT]Cosmetic Black Blood Missile - Medium"] = {
452691,
},
["[DNT]Cosmetic Black Blood Missile - Large"] = {
452692,
},
["[DNT] Spawn Ooze Send Event"] = {
452695,
},
["[DNT] Cancel Maintenance Auras"] = {
452696,
},
["Feu de cuisine à risque"] = {
452697,
},
["[DNT] Volatile Barrel"] = {
452700,
},
["Cover Pulse (DNT)"] = {
452703,
452704,
},
["Misty"] = {
452706,
},
["[DNT] Summon Guardian: Cave Chef"] = {
452709,
452710,
},
["Ragot"] = {
452711,
},
["Arcane Phoenix - Dissolve Delay and Transport"] = {
452714,
},
["Désolation des Dragons – Aura de scénario de croisé entoilé"] = {
452717,
},
["11.0 Delves - Kobyss - Slippery Syphoner - Submerge and Emerge (Hufton)"] = {
452726,
},
["[DNT] Player In Cave"] = {
452728,
},
["Étripage dominateur"] = {
452730,
},
["Mort de croisé entoilé – Invocation de croisé libéré"] = {
452731,
},
["[DNT] Shortcut 01"] = {
452732,
},
["Mort de croisé entoilé – Invocation d’embusqué"] = {
452734,
},
["Assistance de marchefer"] = {
452735,
},
["[DNT] first taro pull ping"] = {
452744,
},
["Fake Bubble (DNT)"] = {
452747,
},
["Invocation d’écaille de tempête gargantuesque insaisissable"] = {
452749,
},
["Bulle nécrotique"] = {
452750,
},
["[DNT]Dead Red Dragon Center"] = {
452751,
},
["Transform (DNT)"] = {
452756,
},
["Air Sanctuary (DNT)"] = {
452758,
453195,
},
["[DNT] Cosmetic - AI Face Target"] = {
452759,
},
["Accroche frénétique !"] = {
452762,
453032,
},
["Coup radieux"] = {
452764,
},
["Injecteur de santé cardiaque"] = {
452767,
452831,
452832,
452833,
452871,
},
["[PH] NerubianBeetleLargeMount (Blue)"] = {
452768,
},
["[DNT]Shadow Channel Beam (Sparring)"] = {
452770,
},
["[DNT] Cancel Gear Carry"] = {
452771,
},
["Invocation de sombraiguille insaisissable"] = {
452773,
},
["Test Slot"] = {
452775,
452783,
},
["Invocation d’aiguillonneur aile-terreur insaisissable"] = {
452776,
},
["[PH] NerubianBeetleLargeMount (Green)"] = {
452777,
},
["Goliath d’ivoire"] = {
452779,
},
["[PH] NerubianBeetleLargeMount (Purple)"] = {
452780,
},
["Rage surnaturelle"] = {
452785,
},
["Invocation de char d’assaut kaheti insaisissable"] = {
452787,
},
["[DNT] Bountiful"] = {
452796,
463584,
463585,
463586,
463587,
463588,
463589,
463590,
463591,
463592,
463593,
463594,
466981,
469986,
1226982,
1240040,
},
["Catalyse de mutation"] = {
452802,
453960,
},
["[DNT] Sparring Shadow Periodic Aura"] = {
452805,
},
["[DNT] Pause Wave Aura"] = {
452807,
},
["[DNT] Creator Pause Ping"] = {
452808,
},
["[DNT] Creator Start Ping"] = {
452809,
},
["Carapace changeante"] = {
452810,
452812,
452813,
},
["Saut vers le point"] = {
452811,
},
["[DNT] machine despawn ping"] = {
452814,
},
["Cheval de Blanchetête"] = {
452817,
},
["Globule caustique"] = {
452818,
453131,
1289201,
1289993,
1290338,
},
["Souvenir d’armes anciennes"] = {
452819,
452859,
453554,
},
["Cheval de Mograine"] = {
452820,
},
["Memory VFX"] = {
452821,
},
["Cheval de Nazgrim"] = {
452822,
},
["Cheval de Trollemort"] = {
452823,
},
["Z2 - World Boss Area Trigger Aura"] = {
452825,
},
["Emptiness of the Void Targeting [DNT]"] = {
452826,
},
["[DNT] DONATE 5 Carrying Ore"] = {
452827,
},
["Emptiness of the Void visual  [DNT]"] = {
452829,
},
["Showoff (Spark/Machine Speaker)>Applaud [DNT]"] = {
452836,
},
["AMP Unit Condition Test Spell [DNT]"] = {
452838,
},
["Lynx amical"] = {
452841,
},
["Distribution de prospectus"] = {
452849,
1306980,
},
["[DNT]Small Egg Collision"] = {
452854,
452855,
},
["Prise de tête"] = {
452858,
452875,
452877,
},
["Corpse Catcher [DNT]"] = {
452861,
452864,
},
["Bricolages"] = {
452863,
},
["[DNT] Honey Barrel Spawn Conditional Visuals"] = {
452866,
},
["Écho du Brise-peur"] = {
452867,
452872,
},
["Appareil photo P.R.O.F.I.L. suralimenté"] = {
452869,
},
["Foreuse de livraison terrestre"] = {
452870,
452929,
452944,
452948,
452949,
},
["[DNT] Workshop Area Trigger"] = {
452873,
},
["[DNT] Machine Console Explosion"] = {
452874,
},
["[DNT] World State Script - Public Event - Skardyn Swarm Absorb Increment"] = {
452876,
},
["[DNT] Dead Dragon Visual"] = {
452879,
},
["Tempête de poison"] = {
452881,
},
["Nova de vapeur"] = {
452884,
},
["[DNT] Puppet"] = {
452885,
},
["[DNT] murroch inkeeper movekit replacement"] = {
452889,
},
["Injecteur de santé cardiaque {TEST}"] = {
452891,
},
["[DNT] Puppet Strings"] = {
452892,
452908,
455442,
},
["[DNT] Cosmetic - Nerubian Carriage Reins to Beetle"] = {
452893,
},
["Tactiques démoniaques"] = {
452894,
},
["[DNT] Player Vehicle for Mole"] = {
452899,
},
["Injecteur de santé cardiaque {TEST2}"] = {
452900,
},
["Complete Objectives [DNT]"] = {
452901,
1303867,
},
["Artifice rapide"] = {
452902,
},
["[DNT]Bugs Be Upon Ye"] = {
452906,
},
["Mâchoires écrasantes"] = {
452910,
465796,
},
["Affection"] = {
452911,
452931,
},
["Venin de sang de pierre"] = {
452912,
},
["Protection falotière"] = {
452915,
452918,
},
["Pièce prédestinée (face)"] = {
452923,
456479,
},
["[DNT] Cosmetic - Purple Web Beam"] = {
452925,
},
["Pierre de soins démoniaque"] = {
452930,
},
["Transformation en Skardyn"] = {
452933,
},
["[DNT]Achievement Tracker"] = {
452935,
1246717,
1272859,
},
["Matrice de triangulation"] = {
452940,
},
["11.0 Delves - Kobold - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
452942,
},
["11.0 Delves - Kobold - NPCs Interact - Ad on Aura - Roar and Cower (Hufton)"] = {
452950,
},
["[DNT] Boss Golem Cosmetic"] = {
452951,
},
["[DNT] Murroch inkeeper ping"] = {
452952,
},
["Webbing [DNT]"] = {
452964,
},
["[DNT] Ogre Warlock Channel"] = {
452973,
},
["[DNT] AOE Cower"] = {
452974,
452975,
},
["Fureur des racines"] = {
452977,
452983,
453031,
453106,
453368,
453415,
},
["[DNT] Corrupted Egg Periodic Aura"] = {
452979,
},
["Tremblement de Vide"] = {
452980,
452981,
},
["Création de pierre de soins démoniaque"] = {
452982,
452987,
},
["[DNT] Lisky and Skorthuz walk off (SRO)"] = {
452984,
},
["[DNT]Void Beam Channel"] = {
452991,
},
["Soutien de marche-rouage"] = {
452992,
},
["Appeler AR-6-MÈDE !"] = {
452995,
},
["[DNT] Web Orb"] = {
452996,
},
["Familier dynamisé"] = {
452997,
454020,
},
["Toucher des magi amélioré"] = {
453002,
},
["[DNT] Lihtgat Eating"] = {
453006,
},
["Nerubian Swarmer - Carry Spool [DNT]"] = {
453008,
},
["[DNT] Murroch repair dialogue 1"] = {
453011,
},
["[DNT] Energy Reading Override"] = {
453023,
},
["[DNT]  Energy Reading Area Trigger Aura"] = {
453026,
},
["Rage bridée"] = {
453027,
},
["Call Down Beam Visual"] = {
453033,
},
["Agonie instable"] = {
453034,
453035,
},
["Déflagration de potion explosive"] = {
453039,
},
["Poursuite conductrice"] = {
453041,
453042,
453048,
453052,
},
["Nettoyage…"] = {
453047,
},
["[DNT] Mist Channel"] = {
453058,
},
["[DNT] Summon Cogwalker"] = {
453060,
},
["[DNT] Maintain Cogwalker Summon"] = {
453061,
},
["Heurtoir teinté de Vide"] = {
453062,
453064,
},
["Bandana [DNT]"] = {
453065,
},
["Affliction instable renforcée"] = {
453070,
453077,
},
["Volée gluante"] = {
453073,
},
["Tortue d’égout de Dalaran"] = {
453076,
},
["Knockback + 3 sec stun [DNT]"] = {
453078,
},
["Trait de l’ombre amélioré"] = {
453080,
},
["Délaissé"] = {
453083,
},
["Expulsion de limon"] = {
453084,
453088,
453093,
},
["Summon Balloon [DNT]"] = {
453089,
453111,
453312,
460186,
460188,
460189,
},
["[DNT] Cosmetic - Ascended Nerubian Eating Leech"] = {
453104,
},
["Étreinte d’invocation"] = {
453105,
},
["Rocher dentelé"] = {
453116,
453119,
453121,
},
["[DNT] Puppetmaster Web Beam"] = {
453127,
},
["Kobyss Puzzle (DNT)"] = {
453128,
},
["Récompenses limitées"] = {
453132,
},
["[DNT] Fury of N'Zoth"] = {
453133,
453186,
},
["[DNT] Q03 Draenei Conversation"] = {
453134,
},
["Bobine emballée"] = {
453135,
1232286,
},
["[DNT] Q03 Goblin Conversation"] = {
453136,
},
["[DNT] Q03 Human Conversation"] = {
453137,
},
["[DNT] Q03 Orc Conversation"] = {
453138,
},
["Cancel Puzzle (DNT)"] = {
453139,
462932,
1216663,
},
["[DNT] murroch saurolisk ping area"] = {
453143,
},
["Barrage de cendrevenin"] = {
453144,
453145,
},
["[DNT] Cogwalker Anim Replacement"] = {
453148,
},
["[DNT] Cogwalker Mount Anim Replacement"] = {
453150,
},
["[DNT] Cogwalker Anim Replacement Auras"] = {
453151,
},
["Lunettes cool"] = {
453155,
},
["Harmonisation avec Beledar"] = {
453156,
},
["Torche de spéléologue"] = {
453163,
},
["Piqûre nécrotique"] = {
453164,
453174,
},
["Cruauté sournoise"] = {
453172,
},
["Point de défense de saut"] = {
453178,
},
["Don de cire"] = {
453180,
},
["[DNT]Smokey Soil"] = {
453181,
},
["Combes fracassantes"] = {
453187,
453188,
453190,
453192,
},
["Boule de feu fongique"] = {
453191,
},
["Sceptre des lueurs d’espoir"] = {
453193,
},
["Necro Warning (DNT)"] = {
453197,
},
["Tremblement d’éjection"] = {
453200,
1217608,
},
["[DNT] Q04 Beckon Conversation"] = {
453201,
},
["Trachée écrasée"] = {
453202,
453203,
453262,
},
["[DNT] Cindering Wounds"] = {
453204,
},
["Effluves persistants"] = {
453211,
453377,
},
["Rayon d’obsidienne"] = {
453212,
453213,
453214,
453275,
453310,
},
["Recommandation de la Confrérie du thorium"] = {
453215,
},
["Recommandation de la tribu Zandalar"] = {
453217,
},
["Recommandation des Profanateurs"] = {
453218,
},
["Recommandation de la Ligue d’Arathor"] = {
453219,
},
["Recommandation de l’Aube d’argent"] = {
453220,
},
["Recommandation du repaire des Grumegueules"] = {
453221,
},
["Recommandation des Éleveurs de sabres-d’hiver"] = {
453223,
},
["Recommandation des Éleveurs de ravasaures"] = {
453225,
},
["Recommandation du clan Loup-de-Givre"] = {
453226,
},
["Recommandation de la garde Foudrepique"] = {
453227,
},
["Recommandation des Hydraxiens"] = {
453228,
},
["Recommandation des voltigeurs Chanteguerre"] = {
453229,
},
["Recommandation des sentinelles d’Aile-argent"] = {
453230,
},
["Recommandation de la progéniture de Nozdormu"] = {
453231,
},
["[DNT] Player Can Move Through Cave Door"] = {
453238,
},
["Rétablissement de racines"] = {
453242,
453252,
},
["Coagulation explosive"] = {
453247,
},
["Tortue ébène de bataille sauvage"] = {
453255,
},
["Ride [DNT]"] = {
453256,
459719,
},
["Ranimer un scarabée mort-vivant"] = {
453257,
},
["P’tit Flaméo"] = {
453266,
},
["Encombrement"] = {
453267,
453285,
453289,
453302,
453303,
},
["[DNT] Fog Beast Effect"] = {
453269,
},
["Bombe à spores trungalesques"] = {
453273,
453291,
453292,
},
["Fin des temps de recharge d’alchimie"] = {
453274,
},
["Personal Phase Aura [DNT]"] = {
453276,
},
["Spores trungalesques"] = {
453277,
},
["Sacoche d’estafette d’Arathor"] = {
453281,
},
["Capitaine des Surekis"] = {
453287,
453288,
},
["[DNT] Wicklighter Stand anim change"] = {
453296,
},
["Activation des protocoles de retour"] = {
453299,
},
["Invocation de marche-rouage"] = {
453300,
453301,
},
["Éclat de saphir énorme"] = {
453304,
},
["Tied Up (DNT)"] = {
453308,
},
["Tir soyeux"] = {
453309,
},
["Prisme pentaurique du professeur"] = {
453313,
},
["Abondance !"] = {
453315,
1273164,
},
["Expulsion de la ville"] = {
453316,
453351,
453819,
459043,
459044,
},
["Nerubian Swarmer - Carry Scroll [DNT]"] = {
453322,
},
["Champignons en sucre"] = {
453324,
},
["Butin abandonné"] = {
453325,
},
["Téléportation : Machine d’éveil"] = {
453336,
460387,
},
["Téléportation : vestibule de l’Éveil"] = {
453337,
},
["[DNT] Arbauch's Ward Visual"] = {
453347,
},
["Web Visuals Despawn [DNT]"] = {
453361,
},
["Clear Web Cocoon [DNT]"] = {
453363,
},
["Clear Web Visuals [DNT]"] = {
453364,
},
["Web Eject [DNT]"] = {
453365,
},
["Auditeur des hauts faits"] = {
453370,
},
["Awful [DNT]"] = {
453378,
},
["Shut Down Personal Phase [DNT]"] = {
453379,
},
["Poor [DNT]"] = {
453380,
},
["Ardoise polie par l’érosion"] = {
453381,
},
["Ok [DNT]"] = {
453382,
},
["Good [DNT]"] = {
453383,
},
["Souvenir d’épines"] = {
453386,
453390,
453396,
453559,
},
["[DNT] Ping Cogwalker - Walkoff"] = {
453389,
},
["Marque d’éradication"] = {
453391,
453392,
454666,
454673,
454677,
},
["[DNT] Tending the Bar"] = {
453397,
},
["Souvenir de bataille frénétique"] = {
453401,
453410,
453552,
},
["[DNT] Final Vanishing Stalker Slain"] = {
453402,
},
["Feu tourbillonnant"] = {
453405,
},
["Air tourbillonnant"] = {
453409,
},
["Launch Quest - The Dragon Isles Await [DNT]"] = {
453412,
453519,
465294,
465296,
},
["Finalize Dish [DNT]"] = {
453414,
},
["Arrache une mauvaise herbe…"] = {
453417,
},
["Hologramme de Bouton d’or"] = {
453419,
},
["Quitter le didacticiel"] = {
453420,
453430,
},
["Shut Down set Ping Aura [DNT]"] = {
453421,
},
["Check for Players [DNT]"] = {
453422,
},
["[DNT] Scenario - Send Event - Progress Increment 3"] = {
453423,
},
["Sensation d’effets secondaires"] = {
453425,
453427,
},
["La loi des séries"] = {
453428,
},
["Limon volatil"] = {
453429,
453431,
},
["Explosion glacée"] = {
453432,
},
["Nerubian Priest - Hold Scroll [DNT]"] = {
453434,
},
["Bain de lave"] = {
453435,
453437,
},
["Mine de glace gobeline"] = {
453436,
453438,
},
["Présence instable"] = {
453439,
453442,
},
["[DNT]Dummy Test"] = {
453446,
},
["Avant-garde de la justice"] = {
453451,
},
["Cas limite"] = {
453457,
},
["Châtiment récent"] = {
453463,
},
["Summon Rook [DNT]"] = {
453470,
},
["Speak to Shipwright [DNT]"] = {
453476,
},
["Remove Cocoon [DNT]"] = {
453479,
},
["[DNT] Summon Mineral Elemental"] = {
453480,
},
["Autant en emporte le vent"] = {
453481,
},
["11.0 Delves - Nerubian - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
453483,
},
["Souvenir de vie prolongée"] = {
453485,
453486,
453557,
},
["Fusibles de sûreté recalibrés"] = {
453488,
},
["[DNT] Drain Corpse"] = {
453489,
},
["Souvenir de mort trompée"] = {
453490,
453492,
453555,
},
["Téléphone de voiture"] = {
453491,
},
["Nécrotraqueur"] = {
453494,
},
["Decay Spread (DNT)"] = {
453495,
},
["[DNT] Questline Complete Send Event"] = {
453500,
},
["Shroom Destroyed (DNT)"] = {
453502,
},
["11.0 Delves - Nerubian - Submerge and Emerge (Hufton)"] = {
453504,
},
["Ondes de choc surekis"] = {
453507,
453509,
},
["Grenade de poche"] = {
453510,
453782,
},
["Tourbillon de décomposition"] = {
453511,
453512,
453514,
},
["Heurtoir de décomposition"] = {
453513,
},
["[DNT] Summon Alternative Vignette Stalker"] = {
453515,
},
["[DNT] Start Scenario - Silithus"] = {
453516,
},
["Jouet de l’accord radieux"] = {
453517,
},
["Exhalombre"] = {
453518,
},
["[DNT] Scenario - Send Event - Mid Boss Kill Credit"] = {
453520,
},
["Carnage pourfendeur"] = {
453551,
},
["Teinte violet royal"] = {
453558,
},
["Teinte rouge carmin"] = {
453561,
},
["Teinte vert arsenic"] = {
453566,
},
["Pacte des Éréd’ruin"] = {
453568,
},
["[PH] Erupting Protection Seal"] = {
453569,
},
["[PH] Arathor Armor Patch"] = {
453570,
},
["[PH] Crystal Gazer's Gauntlets"] = {
453571,
},
["Bénédiction de Beledar"] = {
453572,
466607,
466608,
466612,
},
["[PH] Avoiding Grasp"] = {
453574,
},
["[PH] Entangled Claymore"] = {
453576,
},
["[DNT] Get POI Bunnies"] = {
453578,
},
["Éraflure"] = {
453580,
1277767,
},
["Garde funeste"] = {
453590,
1251979,
},
["Tracé"] = {
453592,
},
["Marche sanglante"] = {
453595,
},
["[DNT] The Black Blood Power Bar Color"] = {
453596,
},
["Dessinez !"] = {
453597,
},
["Apathie arcanique"] = {
453598,
453599,
},
["Harmonisation de l’éther"] = {
453600,
453601,
453602,
458388,
1243307,
},
["Ping Victory (DNT)"] = {
453603,
},
["Protocole d’extermination"] = {
453611,
453612,
},
["Touché par l’ombre"] = {
453619,
},
["Bougie de taille mascotte"] = {
453621,
},
["Ensemble de classe de moine Maître brasseur ou moniale Maître brasseuse 11.0 (2 pièces)"] = {
453623,
},
["Ensemble de classe de moine Maître brasseur ou moniale Maître brasseuse 11.0 (4 pièces)"] = {
453624,
},
["Ensemble de classe de moine ou moniale Marche-vent 11.0 (4 pièces)"] = {
453625,
454505,
},
["Ensemble de classe de moine ou moniale Marche-vent 11.0 (2 pièces)"] = {
453626,
},
["Ensemble de classe de moine ou moniale Tisse-brume 11.0 (4 pièces)"] = {
453627,
},
["Ensemble de classe de moine ou moniale Tisse-brume 11.0 (2 pièces)"] = {
453628,
},
["Ensemble de classe de chevalier ou chevalière de la mort Sang 11.0 (2 pièces)"] = {
453629,
},
["Ensemble de classe de chevalier ou chevalière de la mort Sang 11.0 (4 pièces)"] = {
453630,
},
["Ensemble de classe de chevalier ou chevalière de la mort Givre 11.0 (4 pièces)"] = {
453631,
},
["Ensemble de classe de chevalier ou chevalière de la mort Impie 11.0 (4 pièces)"] = {
453632,
},
["Ensemble de classe de chevalier ou chevalière de la mort Impie 11.0 (2 pièces)"] = {
453633,
},
["Ensemble de classe de chevalier ou chevalière de la mort Givre 11.0 (2 pièces)"] = {
453634,
},
["Ensemble de classe de guerrier ou guerrière Armes 11.0 (2 pièces)"] = {
453636,
},
["Ensemble de classe de guerrier ou guerrière Armes 11.0 (4 pièces)"] = {
453637,
},
["Ensemble de classe de guerrier ou guerrière Fureur 11.0 (4 pièces)"] = {
453638,
},
["Ensemble de classe de guerrier ou guerrière Fureur 11.0 (2 pièces)"] = {
453639,
},
["Ensemble de classe de guerrier ou guerrière Protection 11.0 (2 pièces)"] = {
453640,
},
["Abort Conversations [DNT]"] = {
453842,
469374,
},
["Ensemble de classe de guerrier ou guerrière Protection 11.0 (4 pièces)"] = {
453641,
},
["Ensemble de classe de démoniste Affliction 11.0 (4 pièces)"] = {
453642,
},
["Ensemble de classe de démoniste Affliction 11.0 (2 pièces)"] = {
453643,
},
["Ensemble de classe de démoniste Démonologie 11.0 (2 pièces)"] = {
453644,
},
["Ensemble de classe de démoniste Démonologie 11.0 (4 pièces)"] = {
453645,
},
["Ensemble de classe de démoniste Destruction 11.0 (4 pièces)"] = {
453646,
},
["Ensemble de classe de démoniste Destruction 11.0 (2 pièces)"] = {
453647,
},
["Ensemble de classe de chasseur ou chasseuse Précision 11.0 (2 pièces)"] = {
453648,
},
["Ensemble de classe de chasseur ou chasseuse Précision 11.0 (4 pièces)"] = {
453650,
},
["Ensemble de classe de chasseur ou chasseuse Maîtrise des bêtes 11.0 (4 pièces)"] = {
453651,
},
["Ensemble de classe de chasseur ou chasseuse Survie 11.0 (2 pièces)"] = {
453652,
},
["Ensemble de classe de chasseur ou chasseuse Survie 11.0 (4 pièces)"] = {
453653,
},
["Ensemble de classe de chasseur ou chasseuse Maîtrise des bêtes 11.0 (2 pièces)"] = {
453654,
},
["Ensemble de classe de paladin ou paladine Vindicte 11.0 (2 pièces)"] = {
453655,
},
["Ensemble de classe de paladin ou paladine Vindicte 11.0 (4 pièces)"] = {
453656,
},
["Ensemble de classe de paladin ou paladine Protection 11.0 (2 pièces)"] = {
453657,
},
["Ensemble de classe de paladin ou paladine Sacré 11.0 (2 pièces)"] = {
453658,
},
["Ensemble de classe de paladin ou paladine Sacré 11.0 (4 pièces)"] = {
453659,
},
["[DNT] Shortcut 1 Progress"] = {
453661,
},
["Ensemble de classe de paladin ou paladine Protection 11.0 (4 pièces)"] = {
453662,
},
["Ensemble de classe de druide ou druidesse Gardien 11.0 (4 pièces)"] = {
453664,
},
["Ensemble de classe de druide ou druidesse Gardien 11.0 (2 pièces)"] = {
453665,
},
["Ensemble de classe de druide ou druidesse Équilibre 11.0 (2 pièces)"] = {
453666,
},
["Ensemble de classe de druide ou druidesse Équilibre 11.0 (4 pièces)"] = {
453667,
},
["Ensemble de classe de druide ou druidesse Restauration 11.0 (4 pièces)"] = {
453668,
},
["Ensemble de classe de druide ou druidesse Restauration 11.0 (2 pièces)"] = {
453669,
},
["Ensemble de classe de druide ou druidesse Farouche 11.0 (2 pièces)"] = {
453670,
},
["Ensemble de classe d’évocateur ou évocatrice Augmentation 11.0 (4 pièces)"] = {
453671,
456220,
456221,
},
["Ensemble de classe d’évocateur ou évocatrice Augmentation 11.0 (2 pièces)"] = {
453672,
},
["Ensemble de classe d’évocateur ou évocatrice Préservation 11.0 (2 pièces)"] = {
453673,
},
["Ensemble de classe d’évocateur ou évocatrice Préservation 11.0 (4 pièces)"] = {
453674,
},
["Ensemble de classe d’évocateur ou évocatrice Dévastation 11.0 (4 pièces)"] = {
453675,
},
["Ensemble de classe d’évocateur ou évocatrice Dévastation 11.0 (2 pièces)"] = {
453676,
},
["Ensemble de classe de prêtre ou prêtresse Sacré 11.0 (2 pièces)"] = {
453677,
},
["Ensemble de classe de prêtre ou prêtresse Sacré 11.0 (4 pièces)"] = {
453678,
},
["Ensemble de classe de prêtre ou prêtresse Discipline 11.0 (4 pièces)"] = {
453679,
},
["Ensemble de classe de prêtre ou prêtresse Discipline 11.0 (2 pièces)"] = {
453680,
},
["Ensemble de classe de prêtre ou prêtresse Ombre 11.0 (2 pièces)"] = {
453681,
},
["Ensemble de classe de prêtre ou prêtresse Ombre 11.0 (4 pièces)"] = {
453682,
},
["Ensemble de classe de chaman ou chamane Élémentaire 11.0 (2 pièces)"] = {
453684,
},
["Ensemble de classe de chaman ou chamane Élémentaire 11.0 (4 pièces)"] = {
453685,
},
["[DNT] Accepting Donations"] = {
453686,
},
["Meurtre certain"] = {
453687,
453693,
},
["Férocité de F’harg"] = {
453704,
},
["Ensemble de classe de chaman ou chamane Restauration 11.0 (2 pièces)"] = {
453705,
},
["Ensemble de classe de chaman ou chamane Restauration 11.0 (4 pièces)"] = {
453706,
},
["Ensemble de classe de chasseur ou chasseuse de démons Vengeance 11.0 (2 pièces)"] = {
453707,
},
["Ensemble de classe de chaman ou chamane Amélioration 11.0 (4 pièces)"] = {
453708,
},
["Frappe détrempée"] = {
453709,
},
["Ensemble de classe de chasseur ou chasseuse de démons Vengeance 11.0 (4 pièces)"] = {
453710,
},
["Ensemble de classe de chasseur ou chasseuse de démons Dévastation 11.0 (2 pièces)"] = {
453711,
},
["Ensemble de classe de chasseur ou chasseuse de démons Dévastation 11.0 (4 pièces)"] = {
453712,
},
["Ensemble de classe de voleur ou voleuse Assassinat 11.0 (2 pièces)"] = {
453713,
},
["Ensemble de classe de voleur ou voleuse Assassinat 11.0 (4 pièces)"] = {
453714,
},
["Ensemble de classe de voleur ou voleuse Hors-la-loi 11.0 (2 pièces)"] = {
453715,
},
["Ensemble de classe de voleur ou voleuse Finesse 11.0 (2 pièces)"] = {
453716,
},
["Ensemble de classe de voleur ou voleuse Finesse 11.0 (4 pièces)"] = {
453717,
},
["Ensemble de classe de voleur ou voleuse Hors-la-loi 11.0 (4 pièces)"] = {
453718,
},
["Ensemble de classe de mage Givre 11.0 (2 pièces)"] = {
453719,
},
["Ensemble de classe de mage Givre 11.0 (4 pièces)"] = {
453720,
},
["Ensemble de classe de mage Feu 11.0 (4 pièces)"] = {
453721,
},
["Ensemble de classe de mage Feu 11.0 (2 pièces)"] = {
453722,
},
["Ensemble de classe de mage Arcanes 11.0 (2 pièces)"] = {
453723,
},
["Ensemble de classe de mage Arcanes 11.0 (4 pièces)"] = {
453724,
},
["[DNT] Bombing Run Drake Guard Tracking Aura"] = {
453725,
},
["Mot de suprématie"] = {
453726,
},
["Ignition semperardente"] = {
453727,
453734,
453762,
453764,
453765,
453796,
453797,
453836,
453837,
453838,
453839,
},
["Altération surdéveloppée"] = {
453729,
},
["Chant radieux"] = {
453731,
},
["Vomi saumâtre"] = {
453732,
453733,
453747,
453748,
453757,
453760,
453761,
},
["Défalguation"] = {
453735,
453736,
453738,
453745,
453749,
458788,
},
["Coup de pied salé"] = {
453739,
},
["Chien fidèle"] = {
453741,
},
["Orbes de défense aérienne"] = {
453742,
453743,
453750,
453756,
453767,
},
["Kit de bougie rapide mèchevive"] = {
453753,
453759,
},
["Châtiment de feu-sacré"] = {
453763,
},
["Nova de feu-sacré"] = {
453766,
},
["Écho de ponction tellurique"] = {
453770,
457507,
},
["Kill Credit: Kick Salt"] = {
453775,
},
["Flammes titanesques"] = {
453776,
},
["Puissance manifestée"] = {
453783,
},
["Béliérithe d’ordonnateur terrestre"] = {
453785,
},
["[DNT] Nerubian Carry Food Tray 01"] = {
453794,
},
["Afflux surpuissants"] = {
453799,
},
["Outils de collecte"] = {
453812,
463323,
},
["Composant du chaos dissimulé"] = {
453813,
453817,
455326,
},
["[DNT] Cruisin' for a Bruisin'"] = {
453815,
453816,
453831,
},
["Fil royal"] = {
453820,
453825,
},
["Temps de recharge du chaos dissimulé"] = {
453823,
},
["Cycle d’énergie"] = {
453828,
},
["Appel de l’éveil"] = {
453840,
453841,
},
["Infusion concentrée"] = {
453844,
},
["Énergie résonante"] = {
453845,
453846,
453850,
},
["Periodic Webbing Aura [DNT]"] = {
453853,
},
["Bond de montagne"] = {
453854,
453855,
},
["La revanche de l’océan"] = {
453863,
453871,
455635,
},
["[DNT] Donating Aura"] = {
453866,
},
["Inspecteur du commerce"] = {
453873,
},
["Régurgitation d’âmes"] = {
453875,
453882,
453885,
453892,
453965,
455667,
},
["Vert militant"] = {
453876,
453878,
453879,
},
["Réserve de Brassecendre"] = {
453877,
453971,
},
["[DNT] Alhainr Flower Aura"] = {
453881,
454604,
},
["Cancel Ribbon Spell Override Aura [DNT]"] = {
453886,
},
["[DNT] Alhainr Ghost Effect"] = {
453890,
},
["Renseignement"] = {
453893,
},
["Violet de minuit"] = {
453894,
},
["[DNT] REMOVE Donating Aura"] = {
453895,
},
["Transformation de Haranir"] = {
453896,
456427,
468982,
474041,
},
["Chant des spores"] = {
453897,
453945,
453946,
453976,
454417,
454597,
1222734,
1222738,
},
["See Harronir Transformed Phase"] = {
453903,
},
["[DNT] Tornado"] = {
453904,
},
["Brutalité démoniaque"] = {
453908,
},
["Bascule"] = {
453913,
},
["Port to Zandalar [DNT]"] = {
453914,
462349,
},
["Port to Depot [DNT]"] = {
453915,
462345,
},
["Cris incessants"] = {
453918,
453936,
453943,
},
["Imprégnation cosmique"] = {
453920,
1234571,
},
["Coffre de tenues royales"] = {
453922,
455871,
},
["Nifflairain"] = {
453923,
},
["[DNT] Shortcut 1 Activation"] = {
453928,
},
["Tenue de combat liée au bataillon d’aventure"] = {
453929,
},
["Tenue de roi squelette"] = {
453930,
},
["Superstar"] = {
453932,
},
["Clé de coffret réparée achetable"] = {
453933,
467093,
1224304,
},
["Clé de coffret réparée en promotion"] = {
453934,
467087,
},
["Éclosion…"] = {
453937,
},
["Entoilement"] = {
453941,
},
["Mini ToS [DNT]"] = {
453952,
},
["Tenue de seigneur doré"] = {
453961,
},
["Tas de cristaux de résonance"] = {
453963,
467198,
},
["Tenue d’aristocratie sanguine"] = {
453966,
},
["Cri de la mère de la guerre"] = {
453967,
},
["Rage sanguine"] = {
453972,
},
["[DNT]Shadow Visual"] = {
453973,
},
["Web Beam - Guard to Prisoners[DNT]"] = {
453974,
},
["Bubble Visual [DNT]"] = {
453975,
},
["Invocation de C.H.I.-1"] = {
453977,
},
["C.H.I.-1"] = {
453978,
453979,
453988,
},
["Invocation de câlins de masse"] = {
453980,
},
["[DNT] Alhainr Nature Dissolve"] = {
453982,
},
["Administration de poison"] = {
453985,
},
["[DNT] Stomp Slime"] = {
453991,
},
["[DNT] Despawn Summoned Spores"] = {
453992,
},
["Administration récente"] = {
453996,
},
["Jaillissement brise-volonté"] = {
453997,
},
["Emprise d’Alhainr"] = {
453998,
},
["Puissance soutenue"] = {
454001,
454002,
},
["C.H.I.-1 assoupi"] = {
454005,
},
["Lave en ébullition"] = {
454013,
454215,
454216,
},
["[DNT] Faerin Sheathe"] = {
454018,
},
["Mande-foudre"] = {
454021,
},
["Électro-choc"] = {
454022,
454025,
},
["[DNT] Nature Dissolve Out + Transform Invis Stalker"] = {
454031,
},
["Mission spéciale débloquée"] = {
454041,
1240182,
1258416,
1271554,
1277255,
1278022,
1289808,
},
["Accords radieux"] = {
454043,
},
["Barrel Collected [DNT]"] = {
454045,
},
["Tunnel Collapsed [DNT]"] = {
454046,
},
["Generic Ride Aura Seat 1 (DNT)"] = {
454048,
},
["Luch Convo (DNT)"] = {
454054,
},
["Rafraîchissement généreux"] = {
454094,
454096,
462660,
1233738,
1233739,
1233740,
1233741,
1233742,
1233743,
1233744,
1233745,
1233746,
1233747,
1233748,
1233749,
1233750,
1233751,
1233752,
1233753,
1233754,
1233755,
1233756,
1233757,
1233758,
1233759,
1233760,
1233761,
1233762,
1233763,
1233764,
1233765,
1233766,
1233767,
1233768,
1233769,
1233770,
1305159,
},
["Personnage généreusement bien nourri"] = {
454188,
462180,
462181,
462182,
462183,
462184,
462185,
462186,
462187,
462188,
462189,
462190,
462191,
462192,
462193,
462194,
462195,
462196,
462197,
462198,
462199,
462200,
462201,
462202,
462203,
462204,
462205,
462206,
462207,
462208,
462209,
462210,
1232076,
1232078,
1232080,
1232082,
1233703,
1233704,
1233705,
1233706,
1233707,
1233708,
1233709,
1233710,
1233711,
1233712,
1233713,
1233714,
1233715,
1233716,
1233717,
1233718,
1233719,
1233720,
1233721,
1233722,
1233723,
1233724,
1233725,
1233726,
1233727,
1233728,
1233729,
1233730,
1233731,
1233732,
1233733,
1284641,
1284642,
1284643,
1284644,
1284647,
1284648,
1284649,
1284650,
1285644,
1305150,
1305153,
1305155,
1305157,
},
["11.0 Delves - Order of Night - NPCs Interact - Ad on Aura - Force Choke and Strangle (Hufton)"] = {
454190,
},
["Charge boueuse"] = {
454198,
454201,
454205,
454206,
454212,
454213,
454304,
},
["Appel d’orage"] = {
454200,
454202,
},
["Enracinement régénérateur"] = {
454211,
1308661,
},
["Cosmetic - Frozen Anim Book Read"] = {
454218,
},
["Teach Engineering Schematic (DNT)"] = {
454222,
454223,
454224,
454225,
454226,
454227,
454228,
454229,
454230,
454231,
454232,
454233,
454234,
454235,
454236,
454237,
454238,
454239,
454240,
454241,
454242,
454243,
454244,
454245,
454246,
454247,
454248,
454249,
454250,
454251,
454252,
454253,
454254,
454255,
454256,
454257,
454258,
454259,
454260,
454261,
454262,
454263,
454264,
454265,
454266,
454267,
454268,
454269,
454270,
454271,
454272,
454273,
454274,
454275,
454276,
454277,
454278,
454279,
454280,
454281,
459300,
461726,
},
["Lave déchaînée"] = {
454283,
},
["[DNT] Lava Pit Visual"] = {
454284,
},
["Destin tenté"] = {
454286,
},
["Void Missile - Cosmetic"] = {
454290,
454298,
1214007,
1214547,
1245590,
1258980,
},
["Pipe de plombier terrestre"] = {
454291,
},
["[DNT] Cosmetic - Desaturate, Vertex (HCR)"] = {
454302,
},
["[DNT] Force Summoner to Cast Radiant Crystal"] = {
454303,
},
["[DNT] Clear"] = {
454306,
},
["[DNT]Check Aura"] = {
454307,
},
["Tenir le coffre"] = {
454309,
},
["Toiles barbelées"] = {
454311,
},
["[DNT] Thunderstorm Allowance"] = {
454313,
},
["Standing on the Tracks [DNT]"] = {
454315,
},
["Sifflet à gros chat"] = {
454320,
454490,
},
["Piège des tourbières"] = {
454340,
454724,
454742,
},
["[PH]Aura >=75"] = {
454346,
},
["[PH]75>Aura >=50"] = {
454347,
},
["[PH]50>Aura >=25"] = {
454348,
},
["Charme des flammes"] = {
454349,
454354,
454356,
},
["Gloire radieuse"] = {
454353,
458359,
462048,
},
["Faire signe"] = {
454364,
454368,
454369,
1228429,
},
["Courants déferlants"] = {
454372,
454376,
},
["Vase incendiaire"] = {
454374,
},
["Extase maléfique améliorée"] = {
454378,
},
["Fracas foudroyant"] = {
454383,
454384,
454386,
},
["Réinitialisation des temps de recharge d’ingénierie"] = {
454387,
},
["Pioche maudite"] = {
454396,
454404,
454405,
461368,
},
["Rouleau de tissétoffe exquis"] = {
454397,
},
["Unga"] = {
454403,
454415,
454420,
454458,
},
["Clique sur une larve à soie d’araignée"] = {
454406,
},
["[DNT] 11.0 Z5 - Cosmetic - 11GFX_Web_BuffChest_State"] = {
454407,
},
["Création d’équipement de mains"] = {
454409,
469459,
},
["Création d’équipement de tête"] = {
454410,
469458,
},
["Création d’équipement de taille"] = {
454413,
469455,
},
["Création d’équipement de poignets"] = {
454414,
469454,
},
["Grub fear aura [DNT]"] = {
454416,
454418,
},
["Destin attribué"] = {
454419,
454421,
},
["La sacoche tranchée"] = {
454431,
455548,
},
["Marche inexorable"] = {
454432,
},
["Arrivée de la mort"] = {
454433,
457333,
457343,
},
["Destinée définie"] = {
454435,
},
["Vomi puant"] = {
454440,
},
["Devenir expert de la pêche algarie"] = {
454441,
},
["La pêche et vous"] = {
454442,
},
["Bar muet des rivières"] = {
454443,
},
["[DNT] WTF Storm"] = {
454444,
},
["[DNT] Droghun Cosmetic Cast"] = {
454449,
},
["[DNT] Highlight"] = {
454452,
1297325,
},
["[DNT] Clear the Bar"] = {
454456,
454459,
},
["[DNT] Gather Fuel Complete Credit"] = {
454460,
},
["Complete Event for Linked Quests [DNT]"] = {
454461,
469203,
},
["Bunga"] = {
454463,
},
["Flight Master (DNT)"] = {
454470,
},
["Aéronef : Ailes 05 – Aile de lanterne"] = {
454473,
},
["Aéronef : arrière 02 – Multi-échappement"] = {
454474,
},
["Aéronef : avant 05 – Lanterne"] = {
454475,
},
["Aéronef : partie supérieure 03 – Zeppelin"] = {
454476,
},
["Skardyn Jump - Rear Chasm 01 [DNT]"] = {
454477,
},
["Rayon de brûlure"] = {
454861,
},
["Aéronef : couleur de la coque 01 – Marron"] = {
454478,
},
["Skardyn Jump - Rear Chasm 02 [DNT]"] = {
454479,
},
["Pluie de la Croisade"] = {
454481,
454486,
454487,
454500,
},
["[DNT] Wardstone Death"] = {
454482,
},
["Bénédiction auguste"] = {
454483,
454494,
},
["Union avec le vent"] = {
454484,
},
["Frappes du tigre"] = {
454485,
},
["Mérou aux épices du crépuscule"] = {
454497,
455542,
},
["Férocité du tigre"] = {
454502,
454508,
},
["Scission malformée"] = {
454521,
},
["[DNT] Skardyn Kill Counter"] = {
454532,
456837,
},
["Theater Troupe: CANCEL OPT-IN Aura [DNT]"] = {
454538,
},
["Pile of Barrels VFX [DNT]"] = {
454540,
},
["Rubble Spawned [DNT]"] = {
454545,
},
["Formules améliorées"] = {
454547,
},
["Broyage amélioré"] = {
454548,
},
["Encres améliorées"] = {
454549,
},
["Contrats améliorés"] = {
454550,
},
["Missives améliorées"] = {
454551,
},
["Runes de Vantus améliorées"] = {
454552,
},
["Coffre d’acteur amateur"] = {
454553,
},
["Coffre d’acteur novice"] = {
454554,
},
["Coffre d’acteur expert"] = {
454555,
},
["Bisou"] = {
454567,
},
["Lancer une coupe"] = {
454572,
454573,
},
["Lancer une tapisserie"] = {
454574,
454575,
},
["Waxbeard Charge No Provoke [DNT]"] = {
454581,
},
["Vols en canot"] = {
454582,
},
["[DNT] Choice Complete Credit"] = {
454590,
463432,
},
["Poursuite dévorante"] = {
454596,
454598,
454599,
},
["Transport de baril de naphte"] = {
454601,
},
["Template Aura Fixer"] = {
454603,
},
["Kill Passenger [DNT]"] = {
454607,
},
["[DNT] Dead Shredder Flower Cosmetc"] = {
454608,
454623,
454624,
},
["Rugir"] = {
454610,
454611,
454612,
466500,
470778,
},
["Panne mécanique"] = {
454614,
454615,
454643,
454644,
460603,
},
["Demon Hunter Havoc 11.0 Class Set 2pc"] = {
454616,
},
["Demon Hunter Havoc 11.0 Class Set 4pc"] = {
454626,
},
["Rhapsodie des lames"] = {
454628,
454665,
},
["Activer ou désactiver l’aimant à débris"] = {
454631,
},
["Flag Tracking  Quest [DNT]"] = {
454635,
},
["Midi"] = {
454637,
},
["Chœur dévorant"] = {
454638,
},
["[DNT] Dead Shredder Flower Cosmetic"] = {
454640,
},
["[DNT] Question 1 Icon Highlight"] = {
454641,
},
["[DNT] Question 2 Icon Highlight"] = {
454642,
},
["[DNT] Question 3 Icon Highlight"] = {
454645,
},
["VFX - Pile of Barrels Explosion [DNT]"] = {
454646,
},
["[DNT] remove highlight auras"] = {
454648,
},
["VFX - Rocks Falling [DNT]"] = {
454651,
},
["Barrel Explosion [DNT]"] = {
454652,
},
["Afficher le rayon d’explosion"] = {
454654,
1232886,
1263829,
},
["[DNT] Alpha 12 Percent"] = {
454655,
},
["[DNT] Alpha 24 Percent"] = {
454656,
},
["[DNT] Alpha 36 Percent"] = {
454657,
},
["[DNT] Alpha 48 Percent"] = {
454658,
},
["[DNT] Alpha 60 Percent"] = {
454659,
},
["[DNT] Alpha 72 Percent"] = {
454660,
},
["[DNT] Alpha 84 Percent"] = {
454661,
},
["[DNT] Alpha 96 Percent"] = {
454662,
},
["[DNT] Summon Alhainr Ghost on Loot"] = {
454672,
},
["Skardyn Jump - Through Camp 02 [DNT]"] = {
454674,
},
["Nova de terre"] = {
454675,
},
["Skardyn Jump - Through Camp 01 [DNT]"] = {
454676,
},
["Nuée de Skardyns – Impact au sol de charge bondissante"] = {
454678,
},
["<DNT> Arrow"] = {
454681,
455475,
},
["Féligre béni des cieux"] = {
454682,
},
["Teleport to Ground Floor [DNT]"] = {
454692,
},
["Renaissance des cendres"] = {
454693,
},
["[DNT] Alpha 0 Percent"] = {
454695,
},
["[DNT] Ping Spawngroup"] = {
454696,
1256511,
1290356,
},
["Toiles tournantes"] = {
454700,
454722,
454751,
},
["Boire"] = {
454702,
454703,
454704,
1216439,
1232924,
1254732,
1269918,
1269919,
1277461,
},
["Croûte endurcie"] = {
454705,
},
["[DNT] Idle Check"] = {
454712,
456978,
457009,
},
["Can See Lynx Treasure [DNT]"] = {
454713,
},
["Cat on a Walk [DNT]"] = {
454717,
},
["Colère noire sauvage"] = {
454718,
454719,
},
["[DNT] Kill Me Ping"] = {
454723,
},
["Fragmentation gravitationnelle"] = {
454725,
1229033,
1231937,
1238713,
1238726,
},
["Lynx avec viande"] = {
454727,
},
["Coup de folie"] = {
454729,
454732,
454736,
458133,
},
["Apport de la chaleur"] = {
454733,
},
["Sac d’or tintinnabulant"] = {
454738,
1282128,
},
["[DNT] Cosmetic - Nerubian Carry Food Tray 04"] = {
454739,
},
["Taille sympathique"] = {
454740,
},
["Baveux"] = {
454741,
},
["Distribution de billet"] = {
454743,
},
["[DNT] Cosmetic - Nerubian Carry Food Cocktails"] = {
454745,
},
["Morsure oups"] = {
454764,
},
["Summoning (DNT)"] = {
454768,
},
["Téléportation à l’archive (MA)"] = {
454773,
},
["Fusion d’âme"] = {
454774,
},
["Téléportation de retour à Dornogal (MA)"] = {
454775,
},
["[DNT] Cosmetic - Nerubian Mechanic - Suspension Web - Beam - 30' Range"] = {
454777,
},
["[DNT] Hallowfall Crystal Inverse Sound Squisher"] = {
454779,
},
["Powered Up (DNT)"] = {
454781,
1217854,
},
["Stomping Shoes (DNT)"] = {
454784,
},
["Défibrillation"] = {
454791,
},
["Fourreau foudroyant"] = {
454792,
},
["Free Lamplighter from Webs [DNT]"] = {
454797,
},
["Ouvresprit"] = {
454798,
},
["Support de flamme vacillante"] = {
454799,
454954,
454961,
},
["[DNT] Kill Credit Scanner 3"] = {
454800,
},
["Sac d’alchimie"] = {
454802,
},
["Sac de joaillerie"] = {
454803,
},
["Sac de minage"] = {
454804,
},
["[DNT] Alhainr Summon Flowers"] = {
454805,
},
["[DNT] Alhainr Flower Aura - Targeting"] = {
454806,
},
["[DNT] Throw Mole"] = {
454811,
},
["[DNT] Mole Bite Cosmetic"] = {
454812,
},
["Vine Beam [DNT]"] = {
454814,
},
["Marteau de circonstance"] = {
454817,
454849,
454850,
454852,
},
["Essaim de hannetons"] = {
454818,
460034,
460047,
460048,
460050,
},
["Stone Beam [DNT]"] = {
454819,
},
["[DNT] Mole Rides Player"] = {
454820,
},
["Emprise de soumission"] = {
454822,
454824,
},
["Grignotage cruel"] = {
454825,
},
["[DNT] Kick Out Blocker Aura"] = {
454827,
},
["[DNT] Ping Mole Trap"] = {
454828,
},
["[DNT] Mole Trap Area Trigger"] = {
454829,
},
["Énergie de base du baron Braunpique"] = {
454834,
},
["[DNT] Mole Rider Count"] = {
454836,
},
["Shaman Enhancement 11.0 Class Set 2pc"] = {
454838,
},
["Druid Feral 11.0 Class Set 4pc"] = {
454839,
},
["Manqué de peu"] = {
454843,
454847,
},
["[DNT] Decrement Mole Count on Creator"] = {
454846,
},
["Carapace résiduelle"] = {
454851,
},
["[DNT] Beekeeper Room Audio Aura"] = {
454853,
},
["Can See Smuggler Treasure [DNT]"] = {
454854,
},
["Title Card [DNT]"] = {
454855,
},
["[DNT] Cancel Vicious Nibbling"] = {
454856,
},
["Blessure infectieuse"] = {
454860,
472330,
},
["Vivacité du feu"] = {
454862,
},
["Carapace anti-magie inférieure"] = {
454863,
},
["Brochettes terrestres"] = {
454864,
454870,
454872,
},
["Create Key [DNT]"] = {
454869,
},
["<DNT> Cancel Arrow 1"] = {
454874,
},
["Entoilage tac’tik"] = {
454876,
},
["Trait tac’tik"] = {
454877,
},
["Glyphe de crochet"] = {
454885,
468603,
},
["Entaille tac’tik"] = {
454888,
},
["[DNT] Kill Credit 02"] = {
454892,
},
["[DNT] Kill Credit 01"] = {
454893,
},
["[DNT] Kill Credit 03"] = {
454894,
},
["Lever la main"] = {
454895,
454896,
454898,
},
["Tour de Tesla"] = {
454899,
},
["Fouet de Tesla"] = {
454900,
},
["Courroux fracturé"] = {
454901,
454902,
454903,
454904,
454906,
},
["Transport de bobine de Tesla"] = {
454908,
},
["Déploiement de bobine de Tesla"] = {
454909,
},
["[DNT] Mole Nibble Effect"] = {
454913,
},
["[DNT] Remove Items 01"] = {
454914,
},
["[DNT] Remove Items 02"] = {
454915,
},
["[DNT] Remove Items 03"] = {
454916,
},
["[DNT] Low Harmony"] = {
454918,
},
["Afflux voltaïque"] = {
454919,
},
["Marqueur des Marcheurs du temps de Classic"] = {
454925,
472070,
},
["Accumulation de bile"] = {
454927,
454944,
},
["Force du tigre"] = {
454943,
},
["Rouet de vandale de la toile"] = {
454947,
454956,
},
["Brochette de chair"] = {
454951,
},
["Kill Credit: Tap List [DNT]"] = {
454952,
},
["Grondement – Son"] = {
454955,
},
["Chasse aux proies"] = {
454957,
},
["Spawn Shadow Reward [DNT]"] = {
454958,
454959,
},
["Rumble - Sound + Visual"] = {
454960,
},
["Note harmonique"] = {
454963,
454966,
458031,
458063,
458064,
},
["Note harmonique supérieure"] = {
454964,
454971,
},
["Terrestre seul en scène"] = {
454967,
},
["Scène centrale"] = {
454968,
},
["Souvenir du monastère"] = {
454969,
454970,
},
["[DNT] Lightspark Report Choice"] = {
454972,
},
["Spoken to (DNT)"] = {
454973,
},
["Mushroom (DNT)"] = {
454974,
},
["Vivacité de l’ombre"] = {
454975,
},
["Vivacité de la nature"] = {
454976,
},
["Vivacité du givre"] = {
454977,
},
["Vivacité de la Lumière"] = {
454978,
},
["Vivacité des arcanes"] = {
454979,
},
["Vivacité de la force"] = {
454980,
},
["Vivacité de la foire"] = {
454982,
},
["Portée arcanique"] = {
454983,
},
["Summon Derill [DNT]"] = {
454984,
},
["Maintain Summon: Derill [DNT]"] = {
454985,
},
["[DNT] 11.0 Z1 - Giant Robot - Scorching Beam - 1 (RPS)"] = {
454992,
},
["[DNT] Surge Forward Hint"] = {
454993,
},
["[DNT] Whirling Surge Hint"] = {
454996,
},
["Pioche de compétition algarie"] = {
454997,
},
["Dague de compétition algarie"] = {
454998,
},
["Sceptre de compétition algari"] = {
454999,
},
["Bouclier de compétition algari"] = {
455000,
},
["Hache de compétition algarie"] = {
455001,
},
["Brochette de compétition algarie"] = {
455002,
},
["Estramaçon de compétition algari"] = {
455003,
},
["Épée de compétition algarie"] = {
455004,
},
["Carabine de compétition algarie"] = {
455005,
},
["Lampe de compétition algarie"] = {
455006,
},
["Pilier de compétition algari"] = {
455007,
},
["Bâton de compétition algari"] = {
455008,
},
["Ténacité du gardien"] = {
455011,
},
["<DNT> Marker"] = {
455014,
},
["[DNT] Scorching Beam Aura"] = {
455015,
},
["Plongeon malfaisant"] = {
455016,
455027,
463272,
463274,
1309655,
1309701,
1309704,
},
["Annulation des auras par grade"] = {
455017,
},
["[DNT] Force Cast Auras"] = {
455018,
},
["Anniversaire de WoW"] = {
455020,
},
["[DNT] Q03a/b/c - Quest Accept Conversation"] = {
455024,
},
["Filet d’enracinement"] = {
455026,
455032,
},
["Disparition des invocations"] = {
455030,
470536,
},
["De la lumière naissent les ténèbres"] = {
455033,
},
["Invocation de Griffier"] = {
455035,
455036,
},
["Invocation de Roudoudou"] = {
455037,
455038,
},
["Invocation de Pétillon"] = {
455039,
455040,
},
["Invocation de Gustavo"] = {
455041,
455042,
},
["Frappe au lever du jour"] = {
455043,
},
["Ramasser un drapeau"] = {
455045,
},
["Bénédictions du Vol draconique de bronze"] = {
455050,
465631,
},
["Eat Grub Achievement Aura [DNT]"] = {
455063,
},
["Tricotage bavard"] = {
455065,
},
["Ping Caterpillar [DNT]"] = {
455067,
},
["Trait de toile vorace"] = {
455069,
},
["Puissance de la forêt"] = {
455070,
},
["Injection rapide"] = {
455072,
},
["Contamination par des spores"] = {
455073,
},
["Festerbloom Call [DNT]"] = {
455074,
},
["Free Pets [DNT]"] = {
455076,
},
["Persévérance du seigneur scarabée"] = {
455078,
455080,
},
["Adepte du Buffle noir"] = {
455079,
},
["Garde agrandi"] = {
455081,
},
["[DNT] Fog collector canceled warning"] = {
455082,
},
["Dynamisation de scarabée carafracas"] = {
455083,
},
["Portal NPC appearance - BC"] = {
455087,
455106,
},
["Afflux de tempête"] = {
455088,
455089,
},
["Suivre le fil"] = {
455092,
},
["[DNT] Golf Ball + Arrows"] = {
455095,
},
["Décharge en arc"] = {
455096,
455097,
470532,
},
["Halo de lumière"] = {
455100,
},
["Vagues écrasantes"] = {
455102,
455133,
455155,
},
["Portal NPC appearance - DF"] = {
455103,
},
["Portal NPC appearance - WoD"] = {
455105,
},
["Granule d’énergie"] = {
455107,
},
["Volée brûlante"] = {
455108,
458147,
},
["[DNT] Goblin Mole Cosmetic"] = {
455109,
},
["Portal NPC appearance - MoP"] = {
455112,
},
["Portal NPC appearance - Legion"] = {
455113,
},
["Portal NPC appearance - BFA"] = {
455114,
},
["Portal NPC appearance - SL"] = {
455115,
},
["[DNT] Goblin Summon Mole Passenger"] = {
455118,
},
["Noire marée"] = {
455120,
455125,
455127,
455128,
455175,
455275,
},
["Lances de pergélisol"] = {
455122,
460590,
},
["Énergie conductrice"] = {
455123,
},
["Tempêtes de l’Éveil"] = {
455129,
455130,
462131,
1238133,
},
["Ombrecœur"] = {
455131,
},
["Bénédiction du phénix"] = {
455134,
455137,
},
["Magus intimidant"] = {
455135,
},
["Élixir de détermination"] = {
455139,
455179,
455180,
},
["[DNT]Truffle Scented"] = {
455142,
},
["Frappes acrobatiques"] = {
455143,
455144,
},
["[DNT] Collect Page"] = {
455145,
455151,
},
["Adoption d’un béliérithe cœur-de-marbre"] = {
455146,
},
["Redémarrage de la console"] = {
455149,
},
["(DNT) Puzzle Solved, Credit"] = {
455150,
},
["Écrasement cruel"] = {
455153,
},
["[DNT]Energize Purple"] = {
455154,
},
["Appel de la progéniture"] = {
455158,
455164,
},
["Brume nocturne"] = {
455159,
},
["[DNT] Page Visual"] = {
455160,
},
["[DNT]Energize"] = {
455161,
460175,
1216506,
1216984,
1263535,
1283128,
},
["Vengeance vivace"] = {
455163,
},
["[DNT] EPE RTC"] = {
455165,
},
["Guide du monde souterrain"] = {
455171,
455172,
},
["[DNT]Energize Start"] = {
455173,
460179,
1216507,
1216983,
},
["Impact volcanique"] = {
455174,
455178,
455181,
},
["Absorption mentale"] = {
455184,
455197,
455283,
},
["Vague vivace"] = {
455185,
},
["Destruction vivace"] = {
455187,
},
["Barrage d’annihilation"] = {
455188,
455196,
455198,
456148,
},
["[DNT] Necropolis Visuals"] = {
455189,
456857,
},
["Bourgeon mortel"] = {
455190,
455192,
455230,
455231,
},
["[DNT] Thick Fog Aura"] = {
455193,
},
["Look At Me! (DNT)"] = {
455194,
},
["[DNT] Antifogmatic Override Aura"] = {
455200,
},
["Chair du Vide figée"] = {
455201,
},
["Écrasement de mine"] = {
455202,
455203,
},
["Suivi de publicité"] = {
455205,
},
["Afflux désarçonnant"] = {
455207,
},
["[DNT] Kill Credit Golf Ball"] = {
455208,
},
["Poison Trap (DNT)"] = {
455210,
},
["Distribution d’en-cas"] = {
455215,
},
["Eaux contaminées"] = {
455219,
455220,
},
["Coups drainants"] = {
455223,
},
["[DNT] Tidal Guardian Lightning Cosmetic"] = {
455224,
},
["Cristaux"] = {
455225,
455226,
},
["[DNT] Bunny Ping"] = {
455235,
},
["Grisonnes"] = {
455238,
},
["[DNT] Suspicious Rock Rumble"] = {
455240,
},
["Dragonblight - Lumber - Scenario Aura [DNT]"] = {
455243,
},
["Vitesse modifiée : 500 %"] = {
455244,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry Dyed Silk Spool - Random Color"] = {
455246,
},
["Morceau de bois étonnamment léger"] = {
455247,
},
["Frappe de bûcheron"] = {
455248,
},
["[DNT] Big Arrows"] = {
455254,
},
["Agglomérat"] = {
455256,
},
["Tornheim"] = {
455257,
},
["Val’sharah"] = {
455258,
},
["Rade de Tiragarde"] = {
455259,
472122,
},
["Champ de spores"] = {
455260,
455278,
455298,
455302,
},
["Drustvar"] = {
455261,
1262217,
},
["Vallée Chantorage"] = {
455262,
},
["Revendreth"] = {
455264,
},
["Sylvarden"] = {
455265,
},
["Zereth Mortis"] = {
455266,
},
["[DNT] Cask-cruncher Landing Knockback"] = {
455270,
},
["Plaines d’Ohn’ahra"] = {
455271,
},
["Don de flamme pure"] = {
455272,
455429,
},
["Coup de poing abyssal"] = {
455273,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry 11NB_Nerubian_Spool04"] = {
455276,
},
["[DNT] Spook Eagles - Ping Spell"] = {
455280,
},
["[DNT] Cask-cruncher Leap"] = {
455282,
},
["[DNT] High Jump"] = {
455285,
455286,
1217543,
},
["Belle éclipse"] = {
455290,
455297,
455541,
},
["Assemblage ancien"] = {
455291,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry Crate 02"] = {
455292,
},
["Soins totaux prodigués"] = {
455294,
},
["Dépôt…"] = {
455295,
455303,
},
["Dégâts totaux infligés"] = {
455296,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry 11NB_Nerubian_Urn06"] = {
455299,
},
["[DNT]Remove Potion Overrides"] = {
455300,
},
["Soins personnels prodigués à Icare"] = {
455306,
},
["[DNT] Cogwalker Projection pt 2"] = {
455309,
},
["[DNT] Q01 - Abandon Cover Spell"] = {
455311,
},
["Dégâts personnels infligés à Icare"] = {
455312,
},
["Poison revitalisant"] = {
455313,
},
["[DNT] Cogwalker Projection pt 1"] = {
455319,
},
["Jusqu’à annulation des dégâts sur la durée"] = {
455320,
},
["Coup de scierie"] = {
455321,
},
["[DNT] Q03a/b - Accept Spell"] = {
455324,
},
["Ragoût de sombretige"] = {
455325,
455331,
455335,
},
["Mine du chaos révélée"] = {
455327,
455328,
},
["Détermination d’adepte des profondeurs"] = {
455329,
1249691,
},
["Malédiction de Ruissargent"] = {
455330,
},
["À fond les tonneaux !"] = {
455333,
},
["Ça monte !"] = {
455336,
455342,
455343,
},
["Vol à la tire : cire bouillonnante"] = {
455337,
},
["Interact 2 [DNT]"] = {
455341,
},
["Soins totaux prodigués à Icare"] = {
455347,
},
["Dégâts totaux infligés à Icare"] = {
455348,
},
["Interact 1 [DNT]"] = {
455349,
},
["Givre de Kx"] = {
455351,
},
["Pointes d’os dentelées"] = {
455352,
},
["Invocation d’un peau-d’acier bouche-rasoir insaisissable"] = {
455353,
},
["[DNT] Holding Bell"] = {
455356,
},
["Ombre de Nx"] = {
455361,
455362,
455364,
},
["Proclamation de la reine"] = {
455363,
},
["Détonation obscure"] = {
455374,
461480,
},
["[DNT] Time Extra Action"] = {
455379,
455381,
455382,
},
["Coup démultiplié"] = {
455380,
},
["Toucher toxique"] = {
455384,
},
["Nuages de phéromones"] = {
455385,
},
["Commandement funeste"] = {
455386,
},
["Réverbération abyssale"] = {
455387,
455416,
},
["Symbiose"] = {
455392,
455534,
455535,
455536,
455537,
463232,
463610,
},
["Infection fétide"] = {
455396,
},
["Faux purulente"] = {
455397,
458123,
458128,
459238,
1235165,
1241077,
1241719,
1241732,
},
["[DNT] Generic - RP - General Trigger: 32 - Area Trigger (ELM)"] = {
455405,
},
["11.0 Delves - Evolved Nerubian - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
455407,
},
["Drapeau terrestre"] = {
455409,
},
["Blocker Aura 2 [DNT]"] = {
455410,
},
["Blocker Aura 1 [DNT]"] = {
455411,
1243377,
},
["Crystal Visual"] = {
455412,
},
["Débâcle atrophique"] = {
455415,
455598,
},
["[DNT] Tadpole Freed Counter"] = {
455418,
},
["Bougie mourante de spéléologue"] = {
455419,
},
["Bougie de spéléologue"] = {
455420,
455427,
455440,
455444,
},
["Apaisement…"] = {
455421,
},
["Têtards libérés"] = {
455422,
},
["[DNT] Test Mana-Tombs"] = {
455423,
},
["Muscle délicieusement éviscéré"] = {
455424,
},
["Invocation de têtards"] = {
455425,
},
["Appât kobyss illusoire"] = {
455426,
},
["Diffusion de barrière"] = {
455428,
},
["Frappe au harpon"] = {
455430,
},
["Impact au harpon"] = {
455431,
1253047,
1293624,
1293638,
1293640,
1293643,
1293647,
},
["Insigne éclatant d’Arathor"] = {
455432,
455433,
455434,
},
["Confident bougie"] = {
455435,
455445,
455448,
455453,
},
["Noyau de combinaison de puissance instable"] = {
455436,
455441,
455454,
455455,
455456,
},
["Marque de lumière de siphonnage"] = {
455446,
},
["Flamme pas si gentille"] = {
455447,
455479,
},
["Marque de Shatug"] = {
455449,
},
["Marque de F’harg"] = {
455450,
},
["Marche vive et farce vive de mèchevive"] = {
455451,
},
["Emblème de tissombre kaheti"] = {
455452,
455467,
},
["Préservation mortelle"] = {
455461,
455466,
455470,
455474,
},
["Rituel sinistre de tissombre kaheti"] = {
455464,
},
["Invocation d’un molosse ombreux"] = {
455465,
},
["Lumière siphonnée"] = {
455468,
},
["Bougie puante terrible"] = {
455472,
},
["[DNT] Pause Anim"] = {
455473,
455492,
},
["<DNT> Cancel Arrow 2"] = {
455477,
},
["<DNT> Cancel All Arrows"] = {
455478,
460837,
1233032,
},
["Cire répugnante"] = {
455481,
},
["Puissance bouleversante"] = {
455483,
},
["Croc amovible"] = {
455484,
},
["Grince-crocs"] = {
455487,
},
["Entaille obscure"] = {
455489,
455491,
},
["Collection de livres arathis"] = {
455494,
},
["Soif profonde"] = {
455495,
},
["Delay Credit Trigger [DNT]"] = {
455497,
455498,
},
["Stratège expert"] = {
455499,
},
["Encensoir lumaurique"] = {
455500,
},
["[DNT] Summon Wasp"] = {
455505,
},
["Dummy Ping Gossip [DNT]"] = {
455510,
},
["Relique nécrotique inerte"] = {
455511,
455512,
455514,
455516,
456699,
458279,
459092,
459093,
459094,
459095,
459096,
459097,
459098,
459099,
459100,
459101,
459102,
459103,
459104,
459105,
459106,
},
["Aube tressée"] = {
455521,
455522,
457627,
},
["Crépuscule tressé"] = {
455523,
457628,
457630,
457655,
},
["Filage de tisse-aube"] = {
455526,
455527,
},
["Filage de tisse-brune"] = {
455529,
455530,
},
["[DNT] Test Underbog"] = {
455540,
},
["Délice en fleurs"] = {
455544,
},
["Épines venimeuses"] = {
455546,
1251556,
1251559,
},
["[DNT] Shurrai Weapon"] = {
455547,
},
["[DNT] Shredder Launch"] = {
455550,
},
["[DNT] Ride Shredder"] = {
455556,
},
["[DNT] Ride Shredder - Aura"] = {
455557,
},
["Colonne de vent"] = {
455558,
},
["Hautement explosif"] = {
455559,
455560,
455562,
455565,
455567,
455568,
469386,
470033,
},
["Oblation diabolique"] = {
455569,
},
["Manœuvre du dresseur de molosses"] = {
455572,
455611,
455615,
455621,
},
["Ombres calmes"] = {
455573,
},
["Ombres galvanisantes"] = {
455577,
},
["[DNT] Catch a Ride - Ping Prospera"] = {
455582,
},
["Destin funeste éternel"] = {
455585,
},
["Crâne d’Alhainr"] = {
455591,
},
["[DNT] Deepsflayer Patrol Ping Spell"] = {
455592,
},
["Relique perdue dans le temps"] = {
455597,
456659,
459067,
459068,
459071,
459072,
459075,
459076,
},
["[DNT] Scenario: Codex of Chromie Queue"] = {
455600,
},
["Relique sanguinaire de Zekvir"] = {
455601,
456682,
456684,
456685,
456686,
459134,
459135,
459136,
459137,
459138,
459140,
459141,
459142,
459143,
459144,
459146,
459147,
459148,
459149,
459150,
},
["Relique de sentience"] = {
455602,
456708,
459108,
459109,
459112,
459113,
459116,
459117,
},
["Aide flairane"] = {
455606,
455612,
1242351,
1242354,
},
["[DNT] Shurrai Energy"] = {
455608,
},
["Assaut de vilebrequin"] = {
455613,
455644,
},
["Call Niffen (DNT)"] = {
455614,
},
["[DNT] Cosmetic - 11GFX Web Root State - Base"] = {
455616,
},
["Geezle Gigazap"] = {
455618,
},
["[DNT] Triangulating VFX Small"] = {
455623,
},
["[DNT] Q01ab Accept Event"] = {
455624,
},
["[DNT] Triangulating VFX Large"] = {
455625,
},
["Show Cinderhoney [DNT]"] = {
455627,
},
["[DNT] Q06ab Accept Conversation"] = {
455628,
},
["[DNT] Q07ab Accept Conversation"] = {
455629,
},
["Chapeau Brillbrille"] = {
455632,
},
["[DNT] Summon Triangulation Matrix"] = {
455633,
},
["[DNT] Triangulation Enemies Ping"] = {
455637,
},
["[DNT] Triangulation Enemies Aura"] = {
455638,
},
["Voile des noyés"] = {
455639,
455642,
},
["Essence ombreuse"] = {
455640,
455643,
455653,
455654,
455966,
},
["[DNT] Widget Controller"] = {
455645,
},
["Hydratation imperturbable"] = {
455646,
},
["Frappe de la Légion surpuissante"] = {
455647,
},
["S’emparer du canot volé"] = {
455648,
455652,
},
["Vague sanguine"] = {
455655,
},
["[DNT] Clean Up Q80566"] = {
455658,
},
["Canot volé de monte"] = {
455659,
},
["Ombres saisissantes"] = {
455662,
458840,
459541,
1225385,
},
["Recherche en histoire"] = {
455665,
},
["[DNT] Cogwalker Close to Rubble Ping"] = {
455668,
},
["[DNT] Force Summoner to Ping Energy Reading Bunny"] = {
455672,
},
["[DNT] Ping Energy Reading Bunny + Cogwalker"] = {
455673,
},
["Écho des Azj’Aqir"] = {
455674,
},
["Scaling Skill Test (DNT)"] = {
455675,
},
["Assaut des profondeurs"] = {
455676,
455682,
455686,
},
["Treillis ombreux"] = {
455679,
},
["Bibelot"] = {
455680,
456522,
456525,
},
["Intuition"] = {
455681,
455683,
1223797,
1223798,
1223799,
},
["[DNT] Read Scroll Statue"] = {
455684,
},
["[DNT] Name Override: Dormant Golem"] = {
455685,
},
["Grant Kill Credit: History found (any) [DNT]"] = {
455687,
},
["Prof Gear Skill Bonus (DNT)"] = {
455688,
455689,
455690,
455691,
455692,
455693,
455694,
455695,
455696,
455697,
455698,
455699,
455700,
455701,
455702,
455703,
455704,
455705,
455706,
455707,
455708,
455709,
455710,
455711,
455712,
455713,
455714,
455715,
455716,
455717,
455718,
455719,
455720,
455721,
455722,
455723,
455724,
455725,
455726,
455727,
455728,
455729,
455730,
455731,
455732,
455733,
455734,
455735,
455736,
455737,
455738,
455739,
455740,
455741,
455742,
455743,
455744,
455745,
455746,
455747,
455748,
455749,
455750,
455751,
455752,
455753,
455754,
455755,
455756,
455757,
455758,
455759,
455760,
455761,
455762,
455763,
455764,
455765,
455766,
455767,
455768,
455769,
455770,
455771,
455772,
455773,
455774,
455775,
455776,
455777,
455778,
455779,
455780,
455781,
455782,
455783,
455784,
455785,
455786,
455787,
455788,
455789,
455790,
455791,
1234137,
1234138,
1234139,
1234140,
1234141,
1234142,
1234143,
1234144,
1234145,
1234146,
1234147,
1234148,
1234149,
1234150,
1234151,
1234152,
1234153,
1234154,
1234155,
1234156,
1234157,
1234158,
1234159,
1234160,
1234161,
1234162,
1234163,
1234164,
1234165,
1234166,
1234167,
1234168,
1234169,
1234170,
1234171,
1234172,
1234173,
1234174,
1234175,
1234176,
1234177,
1234178,
1234179,
1234180,
1234181,
1234182,
1234183,
1234184,
1234185,
1234186,
1234187,
1234188,
1237933,
1237934,
1237935,
},
["Voidfield (DNT)"] = {
455792,
1218001,
},
["Murmures de la cour Soyeuse"] = {
455794,
455796,
455798,
455807,
455811,
},
["[DNT] Void Dissolve + Transform Invis Stalker"] = {
455795,
},
["Force de Cénarius"] = {
455797,
455801,
},
["Malédiction des vrilles"] = {
455800,
455802,
455806,
},
["Appel de faille"] = {
455809,
},
["Écrasement de chou"] = {
455812,
},
["Hold Bag [DNT]"] = {
455813,
1219444,
1253291,
},
["Récolte de chou"] = {
455815,
},
["Mantelet de la Lumière"] = {
455818,
},
["Interdiction du moissonneur"] = {
455819,
},
["Trésor inhabituel"] = {
455820,
455840,
},
["Injection interdictive"] = {
455821,
},
["Trésor rare"] = {
455826,
},
["Trésor épique"] = {
455827,
},
["Tisse-ligne algarie"] = {
455829,
455830,
455832,
456706,
},
["Give Severed Threads Rep [DNT]"] = {
455833,
},
["[DNT]Summon Neurbians"] = {
455834,
},
["Give Assembly of the Deeps Rep [DNT]"] = {
455835,
},
["Give Council of Dornogal Rep [DNT]"] = {
455836,
},
["Give Hallowfall Arathi Rep [DNT]"] = {
455837,
},
["[DNT]Unnamed Beetle Summon"] = {
455844,
},
["Recherche de truffes avec un lucane"] = {
455845,
},
["Brutalisation et contusions"] = {
455847,
},
["Marque de paranoïa"] = {
455849,
},
["Marque de rage"] = {
455850,
},
["Formation instable"] = {
455854,
455856,
},
["Piétinement liquéfiant"] = {
455860,
},
["Frappe-poisson"] = {
455866,
},
["[DNT] Caustic Drone"] = {
455867,
},
["Aiguillons bioactifs"] = {
455870,
457599,
},
["Mini forme"] = {
455874,
},
["Nova réformatrice"] = {
455878,
},
["Torrent résonnant"] = {
455879,
455883,
},
["[DNT] Clear Quest - Go Take Candle!"] = {
455880,
},
["Trouver la cache"] = {
455882,
456056,
456063,
456066,
456071,
456075,
456080,
456085,
456093,
456096,
456099,
456104,
463929,
},
["[DNT] Weave-Rat Control - Resume Ping"] = {
455886,
},
["Mande-foudre voltaïque"] = {
455887,
455888,
},
["[DNT] Weave-Rat Control - Area Trigger"] = {
455889,
463996,
},
["[DNT] Weave-Rat Control - Summon"] = {
455890,
456055,
456062,
456065,
456070,
456074,
456079,
456084,
456092,
456095,
456098,
456103,
463993,
464012,
464013,
464014,
464015,
464016,
464018,
464019,
464020,
464021,
464022,
464023,
},
["Frappe d’azérite"] = {
455893,
},
["Vérificateur de marque"] = {
455897,
455898,
},
["Embrochement des intestins"] = {
455901,
1283406,
},
["Viscosité suintante"] = {
455904,
},
["Haleine calcinante"] = {
455909,
455913,
},
["Frappe-tempête voltaïque"] = {
455910,
},
["[DNT] Weave-Rat Control - Stop Ping"] = {
455911,
},
["Viscosité figée"] = {
455914,
455915,
},
["[DNT] Weave-Rat Control - Summon Object"] = {
455919,
456054,
456060,
456064,
456067,
456073,
456077,
456082,
456090,
456094,
456097,
456102,
},
["Empalement précis"] = {
455923,
455925,
455926,
455930,
},
["Retour à l’antre"] = {
455927,
455929,
459289,
},
["Piqûre d’ombre"] = {
455937,
455938,
},
["Carapace de commandant"] = {
455939,
456119,
},
["[DNT] Steam Aura"] = {
455942,
},
["Rot corrompu"] = {
455943,
},
["Sérénité absolue"] = {
455945,
456499,
},
["[DNT] Patching SFX Aura"] = {
455947,
},
["[DNT] Patching SFX Periodic"] = {
455948,
},
["Bombe de lumière volée"] = {
455957,
455958,
},
["[DNT] Test Blood Furnace"] = {
455963,
},
["[DNT] Boss Cave Area Aura"] = {
455968,
},
["[DNT] Danagh Holding Mem Gem"] = {
455973,
},
["[DNT] Console Sparks"] = {
455980,
1221056,
},
["Réparation de console"] = {
455981,
456001,
456002,
456004,
456005,
456006,
},
["À la recherche d’une cache"] = {
455982,
463933,
},
["Pluie d’éclats"] = {
455984,
455985,
455986,
456091,
},
["[DNT] Ping Chive: Dig Spot A"] = {
455988,
},
["Fléau du givre"] = {
455993,
1228433,
1228436,
1228440,
1228443,
1229279,
1229310,
1229311,
1229520,
1264028,
},
["Immuabilité temporelle"] = {
455995,
},
["Givre fracassé"] = {
455996,
},
["Énergie de départ d’Anub’arash"] = {
455997,
},
["[DNT] Q05a+b Complete Ping"] = {
456000,
},
["Traqueur de progression"] = {
456003,
},
["[DNT] Smoke and Sparks on Console"] = {
456007,
456029,
456030,
456031,
456032,
456033,
},
["Réparation du projecteur de possibilité"] = {
456017,
},
["Un tour dans les airs – Commencements"] = {
456020,
},
["[DNT] summon Chive"] = {
456022,
},
["[DNT] maintain summon Chive"] = {
456023,
},
["Participation au tournoi"] = {
456024,
},
["[DNT] Set Pact Levels, All"] = {
456025,
},
["[DNT] Weave-Rat Control - Aura Cancel"] = {
456026,
},
["Trophée de pêche"] = {
456034,
},
["Planeur de sécurité Va-vite"] = {
456035,
},
["Amplificateur de propulsion Va-vite"] = {
456036,
456041,
},
["Influence de Zekvir"] = {
456037,
464346,
},
["Plongeon Va-vite"] = {
456039,
456040,
},
["Un tour dans les airs – Confort aérien"] = {
456042,
},
["Un tour dans les airs – Au-delà de l’infini"] = {
456043,
},
["[DNT] Test The Botanica"] = {
456050,
},
["Expéditions des lucanes de Rak-Ush débloquées"] = {
456051,
},
["[DNT] Spawn Reverse Cast"] = {
456059,
},
["[DNT] Summoner Cosmetic Channel"] = {
456061,
},
["Carte de Sombrelune crasseuse"] = {
456068,
},
["Fils collants"] = {
456072,
460789,
460798,
460799,
460808,
},
["Dépérissement abyssal"] = {
456101,
},
["Bouillonnement de rage"] = {
456109,
},
["Traduction polymorphique : Nérubien"] = {
456122,
},
["Carapace barbelée"] = {
456124,
},
["Direct toxique"] = {
456125,
456198,
},
["Traque-fil algari"] = {
456126,
},
["Pêche-fil algari"] = {
456127,
},
["Lancer d’épices"] = {
456129,
},
["Apparition des illusions"] = {
456130,
456131,
456132,
},
["Remove Electrifying [DNT]"] = {
456134,
},
["Souffle de l’océan"] = {
456135,
456136,
},
["Giclée volcanique"] = {
456142,
},
["Qu’est-ce qu’une tisse-ligne algarie ?"] = {
456150,
},
["Journal de pêche – En savoir plus – Qu’est-ce qu’une tisse-ligne algarie ?"] = {
456151,
},
["Traque-fil"] = {
456152,
},
["Journal de pêche – En savoir plus – Traque-fil"] = {
456153,
},
["Pêche-fil"] = {
456154,
},
["Journal de pêche – En savoir plus – Pêche-fil"] = {
456155,
},
["Appât compétent"] = {
456156,
1303623,
},
["Appât sanglant"] = {
456157,
458864,
},
["[DNT] Summon History Holder"] = {
456160,
},
["Demi-téléportation"] = {
456163,
},
["[DNT] History attachment: brick"] = {
456165,
},
["Local - Routine Maintenance - Feign Death (Sitting) [DNT]"] = {
456166,
},
["[DNT] poof"] = {
456167,
},
["[DNT] Arbauch Holo Effect"] = {
456168,
},
["Éruption souterraine"] = {
456171,
456172,
},
["Analyse des anomalies"] = {
456173,
},
["[DNT]Grim Batol Death Plane Teleport"] = {
456175,
456196,
},
["Transposition erratique"] = {
456176,
},
["[DNT] history de-summon ping"] = {
456178,
},
["Tournoi de pêche de Mereldar"] = {
456180,
},
["Journal de pêche – En savoir plus – Tournoi de pêche de Mereldar"] = {
456181,
},
["Fureur de la croisade"] = {
456183,
},
["Attribution de butin + Achever la quête"] = {
456185,
},
["[DNT] Golem Holding Memory Gem"] = {
456191,
},
["Vaelisia Ping (DNT)"] = {
456192,
},
["[DNT] Generic - Knockback (Points: 50, Horizontal Speed: 150) with Knockdown Visual"] = {
456199,
},
["Île de Dorn"] = {
456200,
456588,
459835,
},
["Les abîmes Retentissants"] = {
456201,
456589,
459814,
},
["Sainte-Chute"] = {
456202,
456590,
},
["Azj-Kahet"] = {
456203,
456591,
},
["Tribune du sha de la colère"] = {
456206,
456207,
},
["Doubles pinces"] = {
456211,
},
["Marque de Gorribal"] = {
456214,
},
["Malédiction de poisson-goule"] = {
456216,
},
["[DNT] Arbauch Cogwalker Interact"] = {
456217,
},
["[DNT]Very Hungry Ploughworm"] = {
456218,
},
["Activer le recombobulatron"] = {
456225,
},
["Technique passive défensive générale – Cuir"] = {
456226,
},
["Technique passive défensive générale – Mailles"] = {
456227,
},
["Houle océanique"] = {
456229,
},
["Crachat de chair du Vide"] = {
456233,
},
["Compteur d’escalade"] = {
456234,
},
["Délire piquant"] = {
456235,
456245,
},
["Chambre cryogénique"] = {
456237,
456370,
456371,
},
["Hyperpyrexie"] = {
456238,
458169,
},
["[DNT] kobold rummaging visual"] = {
456239,
},
["Hiver interminable"] = {
456240,
},
["Piétinement de Vide"] = {
456243,
},
["Despawn Clones, Cancel Conversations, Update Phases"] = {
456248,
},
["Téléportation malencontreuse"] = {
456251,
456260,
},
["Corruption en chaîne"] = {
456253,
},
["Balise à lucioles"] = {
456259,
462638,
462639,
},
["[DNT] Final Sting"] = {
456264,
},
["Escalade réussie"] = {
456266,
},
["Vite vite !"] = {
456267,
},
["Contrôleur d’escalade"] = {
456268,
},
["Poing de varech"] = {
456269,
},
["Induction instantanée"] = {
456270,
},
["Entaille héroïque"] = {
456284,
},
["Pièce de duel terminée"] = {
456285,
},
["Pièce de l’Odyssée terminée"] = {
456287,
},
["Pièce comique terminée"] = {
456288,
},
["Pièce mélodramatique terminée"] = {
456289,
},
["Pièce tragique terminée"] = {
456290,
},
["Salve du surveillant"] = {
456292,
456298,
},
["Surcharge du gisement de minerai entoilé"] = {
456294,
},
["Invocation de fuseaux-araignées"] = {
456296,
},
["[DNT] Summon Superfan"] = {
456299,
},
["[DNT] Speed - Spawn Spell"] = {
456300,
},
["[DNT] Superfan Waiting"] = {
456304,
},
["[DNT]Despawn Ping"] = {
456305,
},
["Fuseau-araignée"] = {
456307,
},
["Fragmentation infernale"] = {
456310,
},
["« Détecteur d’histoire »"] = {
456313,
},
["[DNT] History Finder override aura"] = {
456314,
},
["Bombardement de mornetoile"] = {
456317,
456324,
456329,
},
["[DNT] Evil Goat Trigger Aura"] = {
456318,
},
["Frappe assombrissante"] = {
456319,
},
["Nova de sombrefeu"] = {
456321,
},
["Embrochement empoisonné"] = {
456326,
},
["Amas de cire"] = {
456331,
456441,
},
["[DNT] Say Chive found something"] = {
456334,
},
["[DNT] It's a...."] = {
456335,
},
["[DNT] Rock!"] = {
456336,
},
["[DNT] Debuff Kill Credit"] = {
456345,
},
["Invocation de horde de zombies"] = {
456350,
456351,
},
["Delve Seaon Credit (DNT)"] = {
456353,
},
["[DNT] Achievement Credit: Wave 10"] = {
456354,
},
["[DNT] Q06b Kill Credit"] = {
456355,
},
["Renforcement de serviteurs"] = {
456362,
},
["Cancel Scene (DNT)"] = {
456365,
467581,
},
["Création d’un amas de cire"] = {
456367,
},
["Normalisation"] = {
456390,
456392,
},
["[DNT] Cave Aura"] = {
456391,
},
["Pêche prudente"] = {
456407,
},
["Rejeter le poisson-goule"] = {
456408,
},
["[DNT] Ping Chive: Dig Spot B"] = {
456415,
},
["[DNT] Ping Chive: Dig Spot C"] = {
456416,
},
["[DNT] Ping Chive: Dig Spot D"] = {
456417,
},
["[DNT] Ping Chive: Dig Spot E"] = {
456418,
},
["[DNT] Ping Chive: Dig Spot F"] = {
456419,
},
["Dilemme archaïque"] = {
456421,
456422,
456423,
},
["[DNT] Titan Aura"] = {
456424,
},
["Fiole infâme de bile kaheti"] = {
456431,
456442,
},
["[DNT] Old shell!"] = {
456432,
},
["[DNT] Clay pot!"] = {
456433,
},
["[DNT] Bit of wood!"] = {
456434,
},
["[DNT] Land mine!"] = {
456435,
},
["[DNT] Ping Fuel Bunny 01 for Credit"] = {
456436,
},
["[DNT] Rope?"] = {
456437,
},
["[DNT] Ping Fuel Bunny 02 for Credit"] = {
456439,
},
["[DNT] Ping Fuel Bunny 03 for Credit"] = {
456440,
},
["Fiole infâme de bile"] = {
456444,
},
["RedBerry Credit [DNT]"] = {
456446,
},
["[DNT] History attachment: shells"] = {
456448,
},
["Dôme des arcanes"] = {
456450,
1293036,
1293038,
1293039,
1304372,
},
["[DNT] History attachment: clay pot"] = {
456454,
},
["[DNT] History attachment: wood"] = {
456455,
},
["[DNT] History attachment: land mine"] = {
456456,
},
["[DNT] History attachment: rope"] = {
456457,
},
["Alerte de sortie de zone"] = {
456460,
},
["[DNT]Abductor Web Beam"] = {
456462,
},
["Zeste d’agrumes"] = {
456464,
},
["Nicky Wave Start Ping [DNT]"] = {
456465,
},
["Fatigue de déplacement en chariot"] = {
456466,
},
["Channel (DNT)"] = {
456467,
456500,
456527,
456528,
462900,
},
["Heurtacier – Aura d’apparition"] = {
456469,
},
["[DNT] Clive tosses landmine"] = {
456475,
},
["Essence de givrefeu"] = {
456476,
456534,
},
["[DNT] Cosmetic - Fire Wings"] = {
456490,
},
["Elemental (DNT)"] = {
456495,
},
["Idole de force brute"] = {
456497,
456498,
456517,
456520,
457967,
458460,
458461,
458462,
458463,
458464,
458465,
458466,
458467,
458468,
458469,
458470,
458471,
458472,
458473,
458474,
459528,
},
["Œuf acide"] = {
456501,
},
["Œuf déformé"] = {
456502,
},
["Œuf cliquetant"] = {
456503,
},
["Œuf infâme"] = {
456504,
},
["[DNT] delayed kill credit: history found"] = {
456507,
},
["[DNT] Cosmetic - Body All Blue"] = {
456508,
},
["[DNT] Ping Chive: Dig Spot MONSTER"] = {
456510,
},
["CM : Invocation de renfort de jumeau maléfique"] = {
456512,
},
["Prison fragile"] = {
456518,
},
["Bibelots de combat"] = {
456542,
},
["Bibelots utilitaires"] = {
456543,
},
["Régal fongueux"] = {
456572,
},
["Tarte de poche savoureuse"] = {
456573,
},
["Appât perspicace"] = {
456586,
1303624,
},
["Appât royal"] = {
456587,
},
["Trésor de poisson-coque"] = {
456592,
},
["Ralentissez !"] = {
456593,
},
["Bénédiction des branchies dorées"] = {
456596,
},
["Collecte de gemme terne"] = {
456597,
},
["[DNT] Enemy Wave Alive Aura"] = {
456599,
},
["[DNT] Enemy Wave Alive Area Trigger"] = {
456600,
},
["[DNT] Question"] = {
456602,
},
["Grant Kill Credit: Gem treated [DNT]"] = {
456603,
},
["[DNT] Gem treatment override aura"] = {
456604,
},
["Traitement thermique"] = {
456605,
},
["Circuit lié"] = {
456606,
456607,
},
["[DNT] gem summon"] = {
456608,
},
["Traitement thermique de gemmes"] = {
456610,
},
["File d’attente pour la reine Ansurek"] = {
456613,
},
["[DNT] Gem Jump"] = {
456616,
},
["Winner Announcement [DNT]"] = {
456618,
},
["[DNT] Fouled Coolant Spawn"] = {
456621,
},
["[DNT] Memory Leak Spawn"] = {
456622,
},
["Positionnement de la matrice"] = {
456624,
456631,
456633,
},
["Monter le Roueur"] = {
456625,
460112,
},
["Tripotée de balles"] = {
456627,
456630,
456634,
456689,
},
["[DNT] Ping Gem: Aura expired"] = {
456628,
},
["Défense d’entrer !"] = {
456632,
456650,
},
["Toile royale"] = {
456636,
456638,
456646,
456647,
},
["[DNT] Cosmetic - Submerge Emerge (Cave Borer)"] = {
456644,
},
["[DNT] Lava Summon"] = {
456645,
},
["Miniature"] = {
456651,
459049,
459053,
459058,
472184,
},
["Éruption de tempête voltaïque"] = {
456652,
},
["Sac de marchandises utiles"] = {
456660,
},
["[DNT] Root Mount"] = {
456661,
},
["Canalisation de bulles"] = {
456667,
},
["[DNT] Rallying Cry"] = {
456669,
},
["[DNT] Serrated Axe"] = {
456670,
},
["[DNT] Test Magisters' Terrace"] = {
456674,
},
["Champ d’atténuation de la magie"] = {
456680,
},
["[DNT] Flag Intro Quests"] = {
456687,
},
["Bénédiction maculée de sang"] = {
456688,
459133,
459139,
459145,
},
["[DNT] Gem pickup summon"] = {
456693,
},
["Piétinement d’obsidienne"] = {
456696,
456697,
456701,
},
["Commandement impie"] = {
456698,
},
["Courroux grandissant"] = {
456700,
},
["[DNT] Codex Appearance"] = {
456705,
},
["Heurtoir furieux"] = {
456714,
},
["Marche entre les phases"] = {
456717,
},
["Corruption de l’ombre"] = {
456718,
},
["Blessure d’ombre"] = {
456719,
},
["Piège de froid"] = {
456722,
},
["[DNT] Fire the Missiles"] = {
456724,
463317,
},
["Pouvoir de l’amitié !"] = {
456726,
456923,
456924,
456925,
456926,
456928,
},
["Trébuchement !"] = {
456727,
},
["Chiens de guerre !"] = {
456731,
456732,
},
["[DNT] \"Here's the Plan\" - Faerin's Shield Worn by Invisible Stalker"] = {
456733,
},
["Régénération d’hydrocarapace"] = {
456735,
},
["[DNT] Taxi Nodes Unlock"] = {
456738,
},
["Vision éthérienne"] = {
456739,
},
["[DNT] Achievement Credit: Wave 20"] = {
456741,
},
["[DNT] Achievement Credit: Wave 30"] = {
456742,
},
["[DNT] Achievement Credit: Wave 40"] = {
456743,
},
["[DNT] Achievement Credit: Wave 50"] = {
456744,
},
["Looted [DNT]"] = {
456749,
},
["Retour à la flamme"] = {
456750,
},
["Super Choc de flammes !"] = {
456753,
},
["Rugissement de bataille !"] = {
456755,
},
["Attraper des viscères"] = {
456757,
},
["Colère agrandie"] = {
456759,
},
["[DNT] Zone Selected"] = {
456761,
},
["Rage des totems !"] = {
456763,
},
["Vent du Crépuscule"] = {
456765,
456769,
456773,
},
["[DNT] Zone 1 Selected"] = {
456768,
},
["Porte le bouclier de Faerin"] = {
456771,
},
["[DNT] Zone 2 Selected"] = {
456774,
},
["[DNT] Zone 3 Selected"] = {
456775,
},
["[DNT] Zone 5 Selected"] = {
456776,
},
["Version locale de l’histoire du Gambit de la Lumière"] = {
456785,
},
["[DNT] Flag Intro + TP to Dornogal"] = {
456787,
},
["Pennon de légende forgé"] = {
456798,
},
["Barbecue de Suzie"] = {
456800,
},
["[DNT] Cosmetic Channel - Chromie Channels at Codex"] = {
456802,
},
["Impact calamiteux"] = {
456803,
},
["Récolteur scintillant"] = {
456805,
},
["Fusées de saut d’appoint"] = {
456807,
456809,
},
["Pouvoir des totems !"] = {
456808,
456821,
},
["Énergie de départ d’E.D.N.A"] = {
456814,
},
["Barrage de tremblepoing"] = {
456817,
456818,
},
["[DNT] Conversation: Codex Unstable"] = {
456819,
},
["Waxbeard RP Intro [DNT]"] = {
456822,
},
["Ailes d’Orweyna"] = {
456824,
456922,
460596,
460598,
461167,
},
["[DNT] Conversation: Codex Break Knockback"] = {
456825,
},
["Paint the Town [DNT]"] = {
456826,
},
["[DNT] Conversation: Cancel Chromie Cast at Codex"] = {
456827,
},
["[DNT] Conversation: Cancel Codex Unstable Cosmetic"] = {
456828,
},
["[DNT] TP to Dornogal Delver's Headquarters"] = {
456832,
},
["Soins-bulle !"] = {
456833,
},
["Peindre la ville"] = {
456834,
},
["Voile de l’au-delà"] = {
456843,
},
["[DNT] Glimmer Moth Despawn"] = {
456846,
},
["Coup de pied dans la terre"] = {
456847,
},
["Massacre du Macro-missile"] = {
456856,
456903,
456934,
456935,
456944,
457106,
457138,
457141,
},
["[DNT] Hannan's Scythe"] = {
456860,
},
["Trait de cérumen"] = {
456862,
},
["Bombes de givre"] = {
456863,
456870,
456871,
},
["Toile d’immobilisation"] = {
456867,
},
["Souffrance d’Azeroth"] = {
456872,
456887,
456890,
460807,
},
["Hidden Fear Aura [DNT]"] = {
456876,
},
["2 Marteau de circonstance"] = {
456878,
},
["Enmrgl !"] = {
456883,
1257926,
},
["Aile-de-soie royale"] = {
456885,
},
["[DNT]Ping Swarms"] = {
456886,
},
["Salve atrophiante"] = {
456895,
},
["Forge une masse"] = {
456900,
456901,
},
["Forge des épées"] = {
456902,
456904,
},
["Balayage cérébral"] = {
456905,
1218051,
},
["Necklace Visual [DNT]"] = {
456906,
},
["[DNT] Q07b Kill Credits"] = {
456908,
},
["Tunnel kobold détruit"] = {
456909,
457047,
},
["Kalec Anim [DNT]"] = {
456911,
},
["[DNT] Clean Up Q82143"] = {
456914,
},
["[DNT] Q80566 On Accept"] = {
456915,
},
["[DNT] Sparkles and Glow (SRO)"] = {
456916,
1226087,
},
["Mission de reconnaissance"] = {
456918,
},
["[DNT] Scout Mission Time"] = {
456919,
},
["[DNT] Zone 2 Bread Crumb Completed Organically"] = {
456929,
},
["[DNT] Zone 3 Bread Crumb Completed Organically"] = {
456930,
},
["[DNT] Scouting Map Zone 2 Abandon"] = {
456931,
},
["[DNT] Scouting Map Zone 3 Abandon"] = {
456932,
},
["Regard de l’ombre"] = {
456938,
},
["Suppuration atrophique"] = {
456939,
},
["Cruauté diabolique"] = {
456943,
1245633,
1245664,
},
["Maîtrise du feu démoniaque"] = {
456946,
},
["[DNT] Scouting Map Zone 1 Abandon"] = {
456953,
},
["Don du roi-soleil"] = {
456954,
},
["[DNT] Zone 1 Bread Crumb Completed Organically"] = {
456955,
},
["Devient un personnage bien nourri"] = {
456961,
1219179,
},
["Teleport to Pocket Dimension (DNT)"] = {
456964,
},
["Éruption d’échine"] = {
456973,
},
["Screen Effect (DNT)"] = {
456974,
},
["[DNT] Nerubian Sage - Cosmetic - Read"] = {
457000,
},
["[DNT] Moth Killcredit"] = {
457011,
},
["[DNT] Complete Easy Tracking Quest"] = {
457014,
},
["[DNT] Complete Medium Tracking Quest"] = {
457015,
},
["[DNT] Complete Hard Tracking Quest"] = {
457016,
},
["Choix de l’évènement de l’île"] = {
457024,
459846,
},
["Cancel Ribbon votes aura [DNT]"] = {
457045,
},
["[DNT] Scenario - Send Event - Progress Increment 5"] = {
457050,
},
["[DNT] Scenario - Send Event - Progress Increment 10"] = {
457051,
},
["Marque de nécrotraqueur"] = {
457052,
457129,
457157,
1273061,
},
["Jusqu’au dernier"] = {
457054,
457193,
},
["Focalisation singulière"] = {
457055,
457236,
1269406,
},
["Flame Rift [NYI]"] = {
457059,
},
["Lessons of Space-Time [NYI]"] = {
457060,
},
["Waxbeard Carts/Adds VO [DNT]"] = {
457061,
},
["Voile nocturne"] = {
457063,
},
["Failles instables"] = {
457064,
},
["Vous avez gagné ?"] = {
457065,
},
["Inertie du désespoir"] = {
457067,
457115,
},
["Piste de sang"] = {
457068,
},
["Towel in Hand [DNT]"] = {
457069,
},
["Arme sur l’épaule"] = {
457084,
1304363,
},
["<DNT> Arrow to Destination"] = {
457086,
457092,
457098,
460811,
460836,
463664,
464081,
464101,
470378,
470386,
470716,
470886,
470917,
470982,
471134,
471252,
471324,
471371,
471493,
471601,
472031,
473590,
473600,
473603,
473604,
473605,
473606,
473607,
473608,
473609,
473610,
473611,
474263,
474426,
474454,
474509,
1222339,
1222856,
},
["[DNT] Nerubian Sage - Cosmetic - Scrolls"] = {
457087,
},
["Waxbeard Shut Up Aura [DNT]"] = {
457089,
},
["Magma naissant"] = {
457090,
457260,
},
["<DNT> Cancel Arrow to Destination"] = {
457095,
457099,
457100,
463665,
464084,
464102,
470380,
470389,
470717,
470891,
470919,
470983,
471135,
471253,
471325,
471372,
471494,
471602,
472032,
473591,
473601,
473612,
473613,
473614,
473615,
473616,
473617,
473618,
473619,
473620,
1222342,
1225206,
1233033,
1233034,
1233035,
1233036,
1233043,
1233045,
1233046,
1233047,
1233048,
1233052,
1233053,
1233054,
1233056,
1233057,
1233058,
1233059,
1233060,
1233061,
1233062,
1233064,
1233065,
},
["[DNT] Push Guard Signpost Bark"] = {
457109,
},
["Death Anim Waxbeard [DNT]"] = {
457113,
},
["Flammes aveugles"] = {
457114,
},
["Cible mobile"] = {
457116,
474293,
474296,
},
["<DNT> Aura"] = {
457121,
},
["[DNT] Shurrai Jump"] = {
457139,
},
["Canon des Flots noirs"] = {
457140,
1213602,
},
["[DNT] Nerubian Sage - Cosmetic - Spools"] = {
457142,
},
["Fureur de l’Aspect"] = {
457145,
},
["[DNT] Wagon Beckon Ping"] = {
457147,
},
["Explosion des Flots noirs"] = {
457148,
},
["Drapeau de la victoire forgé"] = {
457156,
},
["Frappes noires"] = {
457166,
457168,
},
["[DNT] Book Beetle - Cosmetic - Books"] = {
457182,
},
["[DNT] Summon Skitterlings Master"] = {
457184,
},
["[DNT] Summon Nerubians Master"] = {
457185,
},
["[DNT]Thread Beetle - Cosmetic - Spools"] = {
457188,
},
["Vigueur glacée"] = {
457189,
},
["[DNT] Collect Fragment"] = {
457190,
457197,
464145,
464148,
464169,
464170,
464171,
464172,
464173,
464174,
464175,
},
["[DNT] Clean Up Q80565"] = {
457194,
},
["[DNT] Q80565 On Accept"] = {
457195,
},
["[DNT] Scroll Beetle - Cosmetic - Spools"] = {
457196,
},
["Cours de la bataille"] = {
457257,
457271,
},
["[DNT] Unseeming Enemy Active Aura"] = {
457261,
},
["[DNT] Cancel Unseeming Enemy Aura"] = {
457262,
},
["Rage d’Azeroth"] = {
457265,
457275,
457277,
457279,
},
["[DNT] Fragment Visual"] = {
457270,
1213184,
},
["Anub'zekt Insect RP 2 [DNT]"] = {
457274,
},
["Voici un petit coup de pouce !"] = {
457276,
464168,
467063,
},
["[DNT] Fragment Event Dome Visuals"] = {
457278,
},
["Dent de requin crantée"] = {
457304,
},
["[DNT] send boss spawn event on fail"] = {
457318,
},
["[DNT] Shurrai Land"] = {
457320,
},
["Vortex de rage"] = {
457328,
457337,
},
["[DNT] Shurrai Spawn Cleanup"] = {
457330,
},
["[DNT] Test The Nexus"] = {
457340,
},
["Fils des flammes"] = {
457341,
457348,
},
["[DNT] Summon Hot Rod 1"] = {
457346,
},
["Cible marquée pour la moisson"] = {
457354,
457357,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry 11NB_Nerubian_Urn05"] = {
457356,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry 11NB_Nerubian_Urn04"] = {
457360,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry 11NB_Nerubian_Urn03"] = {
457392,
},
["Ensemble : capes en cuivre d’aventures terrestres"] = {
457395,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry 11NB_Nerubian_Urn02"] = {
457396,
},
["Régurgitation de miel"] = {
457398,
457462,
},
["Amuse-bouches piquants copieux"] = {
457401,
},
["Filet confit au gingembre copieux"] = {
457402,
},
["Loup de mer copieux"] = {
457403,
},
["Hachis nagegouffre copieux"] = {
457404,
},
["Soupe sucrée épicée copieuse"] = {
457405,
},
["Poisson-frites copieux"] = {
457406,
},
["Fruits de mer au sel copieux"] = {
457407,
},
["Filets marinés copieux"] = {
457408,
},
["Rôti au miel crépitant copieux"] = {
457409,
},
["Poivrons des grottes farcis copieux"] = {
457410,
},
["Délice du pêcheur copieux"] = {
457411,
},
["Travers collants copieux"] = {
457412,
},
["Viande et patates copieuses"] = {
457413,
},
["Boulettes aigres-douces copieuses"] = {
457414,
},
["Tendre viande séchée au crépuscule copieuse"] = {
457415,
},
["Thé vivifiant consistant"] = {
457416,
},
["Risotto au champifleur copieux"] = {
457417,
},
["Repas copieux de palier 1"] = {
457418,
},
["Repas copieux de palier 2"] = {
457419,
},
["Corruption de Zekvir"] = {
457421,
},
["Grant Kill Credit: Earthen Tool [DNT]"] = {
457422,
},
["Invocation de tempête de sable"] = {
457423,
},
["Murmures instables"] = {
457426,
},
["Invocation de butin"] = {
457429,
463997,
1240118,
},
["[DNT]Can Ride Hotrod"] = {
457433,
},
["Invocation de tourbillon de poussière"] = {
457434,
},
["Ensemble : parure rayonnante de seigneur du pillage"] = {
457435,
},
["Invocations du Néant"] = {
457438,
},
["[DNT] Hotrod Disable"] = {
457439,
},
["Tempêtes des marées"] = {
457442,
},
["Comme une odeur de poisson"] = {
457450,
457452,
},
["Éjection visqueuse"] = {
457451,
457460,
},
["Les armes de la conquête : contrôleur"] = {
457453,
},
["Weapons of Conquest: On Aura Removed Start Quest"] = {
457454,
},
["Emprise de Zekvir"] = {
457457,
},
["[DNT] Ride Recitation Seat Vehicle"] = {
457463,
},
["[DNT] Nerubian Sage - Cosmetic - Read - T3"] = {
457466,
},
["Fontaine ombreuse"] = {
457470,
457498,
457501,
},
["Retour d’auprès de la reine Ansurek"] = {
457471,
1214080,
},
["Jamais ne casse"] = {
457473,
},
["Summon Ping [DNT]"] = {
457474,
457477,
},
["Garde de mande-flots"] = {
457481,
457493,
457496,
},
["Repas copieux de palier 4.2"] = {
457482,
},
["[DNT] Maintain Stool Summon"] = {
457483,
},
["Maître-fourrier des Grisonnes"] = {
457485,
},
["[DNT] Recitation Stool Summon"] = {
457486,
},
["Ragoût à tout copieux"] = {
457487,
},
["Ailes du chagrin brisé"] = {
457489,
},
["[DNT] Create Conversation + Give Item"] = {
457492,
},
["Détissage de fil"] = {
457497,
457500,
457634,
457635,
},
["[DNT] Cosmetic Elemental Shrink"] = {
457508,
457556,
},
["Jarre de cornichons"] = {
457509,
},
["Tir déchire-Vide"] = {
457510,
457511,
1220779,
1220780,
},
["Stratagème sanguin"] = {
457512,
},
["En détresse"] = {
457513,
},
["Infestation de Zekvir"] = {
457516,
457519,
},
["[DNT] Nizrek Trail"] = {
457523,
},
["Hold Teacup [DNT]"] = {
457527,
},
["Bâtonnets de poisson épicés copieux"] = {
457528,
},
["Soutien d’Alleria"] = {
457543,
457545,
},
["[DNT] Artifact Dig Treasure"] = {
457554,
457760,
457762,
457764,
457766,
457770,
457774,
457776,
457778,
457780,
457783,
457785,
},
["Invocation de globe d’eau"] = {
457557,
},
["Connexion à la Toile sombre"] = {
457564,
},
["Crachat de globes d’eau"] = {
457565,
},
["Confinement glaciaire"] = {
457567,
},
["Teleport Back (DNT)"] = {
457568,
},
["Révélation archaïque"] = {
457577,
457579,
457580,
},
["[DNT] Cosmetic - Nerubian Skitterling Eating Leech"] = {
457581,
},
["Lexique des mystères"] = {
457587,
457596,
},
["Mise en place du protocole de défense"] = {
457588,
},
["Enveloppe de Lumière"] = {
457589,
457590,
457662,
462637,
462643,
463438,
463439,
463440,
463442,
},
["Viscères imbibés de bile"] = {
457597,
457598,
457900,
},
["Rune de Vantus : Ulgrax le Dévoreur"] = {
457610,
457611,
},
["Invocation de la reine – son uniquement"] = {
457631,
},
["[DNT] Check Remove Extra Tunic"] = {
457632,
},
["Courant ascendant de freux de la nuée"] = {
457636,
457637,
},
["[DNT] In Recitation Seat"] = {
457638,
},
["[DNT] Cancel: In Recitation Seat"] = {
457639,
},
["[DNT] Ping Creator for In Seat Aura"] = {
457640,
},
["[DNT] Recitation Seat Sparkle"] = {
457644,
},
["Crocilisque doré de seigneur du pillage"] = {
457650,
},
["Caméra du Gambit de la Lumière"] = {
457653,
},
["Crocilisque radieux de Labarrique"] = {
457654,
},
["Crocilisque nocturne de seigneur du pillage"] = {
457656,
},
["Braise brûlante"] = {
457657,
457658,
1254645,
1254649,
},
["Crocilisque buriné de seigneur du pillage"] = {
457659,
},
["[DNT] Excavating - Ping"] = {
457670,
470720,
},
["[DNT]Valion Charge To Ground"] = {
457671,
},
["[DNT] Steam and Fire Elemental Battle - Ping Spell"] = {
457672,
},
["[DNT] Excavating Treasure"] = {
457682,
457759,
457761,
457763,
457765,
457769,
457773,
457775,
457777,
457779,
457782,
457784,
},
["Insigne de zélote sureki"] = {
457683,
},
["Serment de zélote sureki"] = {
457684,
457686,
},
["Bravoure de Baille-Fonds"] = {
457685,
457687,
},
["Claudius"] = {
457689,
},
["Effet de freux de la nuée nouveau-né"] = {
457691,
},
["(DNT) Kill Credit: Portal Stabilized"] = {
457701,
},
["(DNT) Kill Credit: Portal 02 Stabilized"] = {
457702,
},
["(DNT) Kill Credit: Portal 03 Stabilized"] = {
457703,
},
["Other You [DNT]"] = {
457714,
1253073,
},
["Afflux du Maelström"] = {
457727,
},
["Étincendres"] = {
457728,
457729,
},
["Voyage réussi"] = {
457731,
},
["[DNT] Debug Profession Stats"] = {
457732,
},
["Fiole de transfert fait maison"] = {
457733,
},
["Chaleur chatoyante"] = {
457735,
458964,
},
["Shadow Teleport Visual Only [DNT]"] = {
457736,
},
["Sac d’essaims grouillants"] = {
457737,
457740,
},
["Dégâts gangrenés"] = {
457741,
},
["Sous l’assaut d’un essaim"] = {
457742,
},
["[DNT] Excavating"] = {
457743,
},
["Bombe à fusion élémentaire"] = {
457757,
},
["Allez-vous-en"] = {
457758,
},
["EXPLOSION"] = {
457768,
458421,
},
["Showoff (Arcane)>Applaud [DNT]"] = {
457772,
},
["Lecture à voix haute"] = {
457786,
},
["Canot volé"] = {
457790,
457798,
},
["Kill Credit: Bombing Run"] = {
457791,
},
["Invocation de robot grouillant frénétique"] = {
457793,
},
["Invocation de robot grouillant tactique"] = {
457794,
},
["Invocation de robot grouillant utilitaire"] = {
457795,
},
["Attaque féroce"] = {
457796,
},
["Déploiement de fournitures de bataille"] = {
457800,
458829,
},
["Brûlure rituelle"] = {
457804,
457813,
1297624,
},
["[DNT] Unseeming Shift - Check"] = {
457807,
},
["Flèche aérodynamique"] = {
457808,
},
["[DNT] Nerubian - Carry Full Extractor Bulb"] = {
457809,
},
["Skitterling - Carry Full Extractor Bulb [DNT]"] = {
457810,
},
["[DNT] Cosmetic - Nerubian Beetle - Carry 11NB_Nerubian_Special_ExtractorMachine01_Bulb01"] = {
457811,
},
["Sceau du pacte empoisonné"] = {
457815,
457918,
},
["Cosmetic - Reading"] = {
457822,
},
["Transport de balise de main de Gob"] = {
457837,
},
["Déploiement de main de Gob"] = {
457838,
},
["Main de Gob"] = {
457839,
457840,
457841,
},
["Beacon Laser - Cosmetic"] = {
457842,
},
["Stimuler la main d’œuvre"] = {
457853,
},
["Empalement rampant"] = {
457858,
457867,
457868,
457869,
},
["Halte !"] = {
457875,
},
["Carapace acide"] = {
457877,
},
["[DNT] Q07 Accept Event"] = {
457879,
},
["Mémorial kaheti"] = {
457888,
457889,
457890,
457891,
457892,
457893,
457894,
457895,
457896,
457897,
457898,
457899,
},
["[DNT] 11.0 Z3 Hallowfall - Wasp/Bear Fighting Trigger Spell"] = {
457903,
457905,
},
["[DNT] Have Played Light's Gambit"] = {
457904,
},
["Vent dans le dos"] = {
457913,
},
["Flèche aérodynamique déployable"] = {
457916,
},
["[DNT]Empowered Blood Parasites"] = {
457923,
},
["Récupération rafraîchissante"] = {
457924,
},
["Potentiel venimeux"] = {
457925,
},
["Station de récupération déployable"] = {
457926,
},
["Horion de venin"] = {
457928,
},
["Tonneau de récupération"] = {
457929,
},
["[DNT] Give Access Aura to Threat List"] = {
457930,
},
["[DNT] Access Aura"] = {
457931,
},
["Écho suffocant"] = {
457938,
},
["[DNT] Force Summon Reward to Threat List"] = {
457940,
},
["Terreurs de toile"] = {
457943,
},
["[DNT] Delay Reward Summon"] = {
457944,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry 11NB_Nerubian_BookStack01"] = {
457946,
},
["Tornade déchiqueteuse de membres"] = {
457947,
457948,
},
["Regard vigilant de Zekvir"] = {
457951,
457955,
457962,
},
["Jaina Portal [DNT]"] = {
457953,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry 11NB_Nerubian_ScrollStack01"] = {
457957,
},
["[DNT] World State Script - Skardyn Swarm - Breaker Complete Tally"] = {
457963,
},
["[DNT]Egg Glow"] = {
457964,
},
["[DNT] Summon Grimla"] = {
457970,
},
["Fureur de Zekvir"] = {
457971,
457973,
},
["[DNT] Decrease Unseeming Enemy Aura"] = {
457976,
},
["Invocation de canon lourd"] = {
457980,
458851,
},
["Bobine de fil éternel mineure"] = {
457983,
},
["Bobine de fil éternel inférieure"] = {
457984,
},
["Bobine de fil éternel supérieure"] = {
457986,
},
["Hallucination de masse"] = {
457987,
},
["Fragment suintant"] = {
457988,
458013,
},
["Soulèvement glouton"] = {
457990,
457993,
458001,
458002,
458066,
1236576,
1236579,
1236580,
1236581,
1236582,
},
["[DNT] On Aura Removed Start Quest"] = {
457999,
},
["Griffe mentale"] = {
458003,
458004,
},
["[DNT] Cosmetic Spawn"] = {
458009,
458026,
},
["Rayon briseur"] = {
458012,
},
["[DNT] Seeping Fragment"] = {
458014,
458159,
},
["Call adventurers [DNT]"] = {
458020,
},
["Call Liadrin [DNT]"] = {
458022,
},
["Guard Technique [DNT]"] = {
458023,
},
["Blade Technique [DNT]"] = {
458025,
},
["Toucher maléfique"] = {
458029,
458131,
},
["Call Dezco [DNT]"] = {
458030,
},
["Call Kyron [DNT]"] = {
458032,
},
["Circle Visual"] = {
458033,
458042,
},
["Hanter amélioré"] = {
458034,
},
["Présage malveillant"] = {
458041,
458043,
},
["[DNT] Spook Beetles - Ping Spell"] = {
458047,
},
["Élixir Brouillecaboche semi-luxe"] = {
458049,
458052,
458484,
458485,
458486,
464297,
464299,
464300,
},
["Teleport to Azj-Kahet (DNT)"] = {
458051,
},
["Déchiqueteuse à eau"] = {
458057,
458058,
458059,
458060,
458061,
},
["[DNT] 11.0 Z1 - Opalcreg - Opalcreg Worker Saved (DRM)"] = {
458062,
},
["[DNT] 11.0 Z1 - Opalcreg - Q05 - Opalcreg Worker (DRM)"] = {
458065,
},
["Tempête furie-des-mers"] = {
458069,
460072,
470516,
},
["Jaillissement de croûte"] = {
458077,
458084,
458085,
458108,
},
["Charge de chevaucheur de tempête"] = {
458079,
458082,
458083,
458088,
458089,
458130,
458254,
},
["Heurtoir bondissant"] = {
458080,
458086,
},
["[DNT] Bile-Soaked Viscera"] = {
458081,
},
["Escrime du traqueur"] = {
458097,
},
["[DNT]Critter Despawn Aura"] = {
458100,
},
["Résurrections restantes"] = {
458103,
},
["[DNT] NPC Ride Hotrod"] = {
458105,
},
["Entaille glaciaire"] = {
458106,
},
["Remote Warband Bank Summon CD Reduction 1 (DNT)"] = {
458109,
},
["Remote Warband Bank Summon CD Reduction 2 (DNT)"] = {
458110,
},
["[DNT] Wait a Minute Ping"] = {
458111,
},
["Rugissement de hantise"] = {
458113,
1281545,
1290801,
},
["[DNT] Wait a Minute Distract"] = {
458114,
},
["Mutilation saisissante"] = {
458115,
1281547,
},
["Botter l’objet"] = {
458118,
458121,
},
["Jeu de jambes de chasseur"] = {
458122,
458124,
458126,
},
["[DNT] Summon Convoy Treasure"] = {
458127,
},
["Phéromones de carré de soie"] = {
458132,
},
["[DNT] Test Sky"] = {
458134,
1284542,
},
["Ping Catnapper [DNT]"] = {
458135,
},
["[DNT] Pheromone SFX Aura"] = {
458137,
},
["Phéro-évasion"] = {
458140,
458142,
458144,
},
["[DNT] Ping Waiting Miner Queue"] = {
458143,
},
["Influence du vizir"] = {
458146,
},
["Cataplasme de métamorphose"] = {
458155,
458162,
},
["Façade de la Tisserance"] = {
458164,
},
["Grand Rempart"] = {
458167,
},
["En bonne grâce"] = {
458170,
},
["Lotion lavante de Venin Dahn"] = {
458171,
},
["Call CFP [DNT]"] = {
458172,
},
["Clairvoyance du général"] = {
458174,
},
["Expertise du général"] = {
458175,
},
["[DNT] Convoy Treasure - Dummy to PC"] = {
458177,
},
["Phéromones de la reine"] = {
458178,
459199,
},
["Carte de rumeur : espionnage"] = {
458179,
},
["Laisse en toile pour mascotte"] = {
458182,
},
["Carte au trésor : cache de tisse-rats"] = {
458186,
},
["Carte de rumeur : primes"] = {
458187,
},
["Carte au trésor : mémorial oublié"] = {
458188,
},
["Carte de rumeur : perturbation"] = {
458189,
},
["Carte au trésor : excavation kaheti"] = {
458190,
},
["Exogarde"] = {
458192,
458215,
458216,
},
["Indignation des marées"] = {
458193,
458206,
},
["Carapace de Vide de Tala"] = {
458198,
458199,
},
["[DNT] Ouchpatcher Hock Hat Visual"] = {
458203,
},
["[DNT] Drendar Cosmetic Aura"] = {
458208,
},
["Lasers surchargés"] = {
458209,
458217,
458220,
458695,
},
["Bed [DNT]"] = {
458210,
},
["Protector's Bolt [DNT]"] = {
458227,
},
["Nid d’ailes-de-soie royales"] = {
458229,
458230,
},
["Brio de Zekvir"] = {
458238,
458243,
},
["Call Fareeya [DNT]"] = {
458251,
},
["Frost Channeling (DNT)"] = {
458255,
},
["Vaporisateur d’écume"] = {
458256,
458260,
},
["Arraché à la réalité"] = {
458265,
458362,
460675,
},
["Éruption d’éclair"] = {
458266,
458267,
},
["Simulacre cosmique"] = {
458272,
458340,
460452,
460453,
},
["Étincelles non calibrées"] = {
458288,
},
["Houle de mort"] = {
458289,
},
["Explosion sombrefaille"] = {
458293,
458304,
},
["<DNT> Stage 1"] = {
458294,
458330,
458334,
},
["Call Stelin [DNT]"] = {
458296,
},
["<DNT> Stage 2"] = {
458297,
458331,
458336,
},
["<DNT> Stage 3"] = {
458298,
458332,
458337,
},
["<DNT> Stage 4"] = {
458299,
458333,
458338,
},
["Ping Ball [DNT]"] = {
458300,
},
["Conduit obscur"] = {
458301,
458303,
458356,
468584,
},
["Capitaine Garrick"] = {
458306,
},
["[DNT] Venomous Crunch"] = {
458307,
},
["Excavation de palourdes"] = {
458308,
},
["Dame de guerre Breka Hache-Sinistre"] = {
458309,
},
["Crenna Fille-de-la-Terre"] = {
458313,
},
["Henry Garrick"] = {
458314,
},
["Aléatoire"] = {
458315,
458317,
458341,
458379,
458380,
},
["Ball Roll [DNT]"] = {
458316,
},
["Impact titanesque"] = {
458319,
458320,
458327,
458329,
},
["Sujet"] = {
458324,
},
["Danse d’évitement"] = {
458325,
},
["<DNT> Dummy"] = {
458326,
459324,
},
["[DNT] Summon Renzik"] = {
458328,
},
["Mécarmure diamant"] = {
458335,
},
["[DNT] Summon Gazlowe"] = {
458339,
},
["Mérédie Chassebel"] = {
458342,
},
["Shuja Hache-Sinistre"] = {
458346,
},
["Austin Huxworth"] = {
458348,
},
["Kybel"] = {
458349,
},
["Attack NPC [DNT]"] = {
458360,
},
["Invocation de voiture de sport, réinitialisation 1"] = {
458363,
},
["[DNT] \"Here's the Plan\" - Backup \"Listen to Faerin\" Conversation"] = {
458367,
},
["Épineux"] = {
458372,
458376,
458483,
459154,
},
["Défense montée"] = {
458374,
},
["Écho d’étincelle des magi"] = {
458375,
},
["[DNT] Female Earthen/Dwarf Taking Notes"] = {
458385,
463562,
},
["Tout le monde a ses limites"] = {
458386,
},
["Émanations effroyables"] = {
458406,
458408,
},
["Corne éventreuse"] = {
458409,
},
["Despawn Clones, Cancel Conversations, Update Phases, Leave Vehicles"] = {
458420,
},
["Tentative de corruption"] = {
458422,
},
["Trancher !"] = {
458424,
},
["Looted Treasure (DNT)"] = {
458427,
472947,
472971,
472972,
1231246,
1232211,
1235217,
},
["Infusion de lotus"] = {
458431,
},
["Corne sombre"] = {
458434,
},
["Intelligence inspirée"] = {
458437,
},
["Contrôle du trafic aérien nérub’ar"] = {
458440,
},
["[DNT] Awakening The Machine - Wave Reward"] = {
458453,
},
["Hobgoblin Crate Hold [DNT]"] = {
458457,
},
["Teinture infâme"] = {
458475,
},
["Teinture thrombotique"] = {
458476,
},
["Modifier la couleur de la barre de mana (rouge)"] = {
458490,
},
["11.0 Z1 - Max Level - Spell - TEST (RPS)"] = {
458495,
},
["Lames de venin"] = {
458504,
458505,
},
["[DNT] 11.0 Z1 - Max Level - 05 - Lufsela Totem Backpack (RPS)"] = {
458506,
},
["Reliement"] = {
458507,
},
["Déchirure cosmique"] = {
458509,
1231097,
},
["[DNT] Generic - Creature - Alpha Fade Out (1 sec) - Immune + Uninteractible - Combat/Move Interrupts"] = {
458511,
},
["[DNT] Faction Change Cleanup"] = {
458515,
},
["Pierre de catalyseur nérubien lumineux"] = {
458517,
},
["Chevaucher trotteuse"] = {
458518,
458546,
},
["[DNT] World State Script - Skardyn Swarm - Breaker EAST Complete"] = {
458519,
},
["[DNT] Faction Change Timeline Fix"] = {
458520,
},
["[DNT] World State Script - Skardyn Swarm - Breaker CENTER Complete"] = {
458521,
},
["[DNT] World State Script - Skardyn Swarm - Breaker WEST Complete"] = {
458522,
},
["Breaker ANY Complete Credit"] = {
458543,
},
["Peluche d’Anub’arash"] = {
458562,
458622,
},
["Collection d’os"] = {
458572,
},
["Bonbon préféré de Takazj"] = {
458596,
458779,
},
["Chant d’entrave"] = {
458602,
458606,
458763,
458766,
},
["Résister au chant"] = {
458607,
},
["Bouton supplémentaire de lancer de peluche"] = {
458609,
},
["Bourse de pierres de vaillance d’archéologue"] = {
458611,
},
["Bourse de composants d’archéologue"] = {
458612,
},
["Bourse de cristaux d’archéologue"] = {
458613,
},
["Bourse d’or d’archéologue"] = {
458614,
},
["Lancer de peluche"] = {
458615,
},
["Crocs en fusion"] = {
458616,
458625,
},
["[DNT]Slime Burst"] = {
458618,
},
["Laissez-les cuisiner"] = {
458627,
},
["Frying Pan Spawn [DNT]"] = {
458640,
458647,
},
["[DNT] Party Test Spell"] = {
458641,
},
["Chaud bouillant !"] = {
458644,
},
["Brouilleur sonique"] = {
458645,
458655,
458772,
},
["Brouillard de malédiction"] = {
458646,
458648,
},
["Tournesol – Aura d’apparition"] = {
458652,
},
["Auralia – Aura d’apparition"] = {
458658,
},
["Bo"] = {
458660,
},
["Coup de manche"] = {
458661,
},
["Arathi capturé"] = {
458663,
},
["Pointe-cirée capturée"] = {
458664,
},
["Assermentée capturée"] = {
458665,
},
["Lasers arcaniques"] = {
458686,
458693,
458700,
458716,
458787,
458794,
459235,
},
["Call Auralia [DNT]"] = {
458691,
},
["[DNT] 11.0 Z5 - Achievement - \"Skittershaw Spin\" - 02 - Success --> Seat 3"] = {
458696,
},
["Rune de Vantus : horreur liée par le sang"] = {
458701,
458709,
},
["Rune de Vantus : Sikran, capitaine des Surekis"] = {
458702,
458710,
},
["Rune de Vantus : Rasha’nan"] = {
458703,
458711,
},
["Rune de Vantus : toressaim Ovi’nax"] = {
458704,
458712,
},
["Rune de Vantus : princesse-nexus Ky’veza"] = {
458705,
458713,
},
["Rune de Vantus : la cour Soyeuse"] = {
458706,
458714,
},
["Rune de Vantus : reine Ansurek"] = {
458707,
458715,
},
["Call Sunflower [DNT]"] = {
458708,
},
["Call Skitter [DNT]"] = {
458723,
},
["[DNT] 11.0 Z5 - Achievement - \"Skittershaw Spin\" - 01 - Periodic Dummy --> Seat 3"] = {
458727,
},
["Carapace touchée par le Vide"] = {
458735,
},
["Call Rannan  [DNT]"] = {
458736,
},
["Déguisement de la KapitalRisk"] = {
458737,
},
["Vitriol ossifié"] = {
458744,
458745,
},
["[DNT] Elemental Channel"] = {
458751,
},
["Trait sulfurique"] = {
458770,
},
["Bouton supplémentaire de lancer de bonbon"] = {
458773,
},
["Lancer un bonbon"] = {
458774,
},
["Aura de détection d’amour"] = {
458789,
},
["Appel de ravagelins"] = {
458792,
458795,
},
["Annuler le lien d’amitié"] = {
458797,
},
["Terre surchargée"] = {
458799,
},
["[DNT] 11.0 Z5 - Achievement - \"Skittershaw Spin\" - 01 - Periodic Dummy --> Seat 4"] = {
458801,
},
["[DNT] 11.0 Z5 - Achievement - \"Skittershaw Spin\" - 02 - Success --> Seat 4"] = {
458802,
},
["[DNT] 11.0 Z1 - Earthen Shoveling (RPS)"] = {
458803,
},
["Réprimandes incendiaires"] = {
458804,
},
["Mixer l’élixir Brouillecaboche de luxe"] = {
458811,
},
["Élixir Brouillecaboche éternel"] = {
458812,
},
["Interviewee Name Change [DNT]"] = {
458815,
},
["[DNT] Trigger Laugh"] = {
458817,
458892,
458893,
458895,
},
["Titre : témoin du Kirin Tor"] = {
458818,
},
["Reverse Ping Test [DNT]"] = {
458823,
458824,
},
["Visual: Unsheathe + Ready 2h"] = {
458825,
},
["Saccage éthéré"] = {
458826,
459002,
},
["Reverse Ping [DNT]"] = {
458827,
458828,
458847,
463595,
463596,
472665,
472666,
1229281,
1229282,
1249159,
1249160,
1255436,
1255437,
},
["Tourbillombre"] = {
458834,
458836,
},
["Détonation de suppression"] = {
458838,
458844,
458845,
},
["[DNT] 11.0 Z5 - Arathi's End - Cosmetic Void Channeling"] = {
458839,
},
["Administering Test"] = {
458852,
},
["Drain de l’ombre"] = {
458853,
1264328,
},
["Throw Weapon [DNT]"] = {
458858,
},
["Marque du tournoi"] = {
458859,
},
["IGNORER CERVEAU IA"] = {
458861,
},
["Propulseur intégré"] = {
458865,
},
["Appel caché"] = {
458866,
458867,
458868,
458869,
458870,
458871,
},
["Liberté énergisée"] = {
458887,
},
["[DNT] Spawn Ravageling Visual"] = {
458889,
},
["Frénésie ravageuse"] = {
458891,
},
["[DNT] Trigger Alliance Laughter"] = {
458894,
},
["[DNT] Trigger Horde Laughter"] = {
458896,
},
["[DNT] Ping Gem: Aura interrupted"] = {
458899,
},
["<Candles> [DNT]"] = {
458900,
},
["[DNT] gem treatment fail"] = {
458901,
},
["[DNT] Gem Jump to slime"] = {
458903,
},
["Egg Swell (DNT)"] = {
458906,
},
["[DNT] slime gem attachment"] = {
458908,
},
["Abandon Blocker Aura [DNT]"] = {
458914,
},
["Outil amélioré en griffefer"] = {
458929,
458930,
458931,
},
["Arme aiguisée en griffefer"] = {
458932,
458933,
458934,
},
["Arme lestée en griffefer"] = {
458935,
458936,
458937,
},
["[DNT] Stormrook Overloaded Override - Narrow Cone"] = {
458957,
},
["Dissolution de l’illusion"] = {
458977,
},
["Ensemble : golem des moissons en lambeaux"] = {
458981,
},
["[DNT] Test Gundrak"] = {
458995,
},
["[DNT] Slime drops gem visual"] = {
458997,
},
["Ruée vers la liberté"] = {
459001,
},
["Toile – Agrandir et rétrécir"] = {
459014,
},
["Propulseur désintégré"] = {
459017,
459045,
463760,
},
["Acclamer l’Alliance"] = {
459018,
459019,
459020,
},
["Ensemble : golem des moissons rapiécé"] = {
459021,
},
["Terrasse de la Majesté"] = {
459023,
},
["Websplode (DNT)"] = {
459040,
},
["Tuer des gelées"] = {
459042,
},
["Invocation d’un chariot à minerai"] = {
459057,
459062,
},
["Sortie de la boîte"] = {
459063,
},
["Backup Credit [DNT]"] = {
459077,
1255895,
},
["Rugir contre la Horde"] = {
459078,
459079,
459080,
},
["Ensemble : golem des moissons crasseux"] = {
459081,
},
["Ensemble : golem des moissons malmené"] = {
459082,
},
["Clear All Shapeshifts, Transforms and Mirror Images - Self [DNT]"] = {
459084,
},
["Invocation d’une table de rafraîchissements"] = {
459085,
1284108,
},
["Invocation de Val’kyr"] = {
459155,
459156,
459157,
459179,
},
["[DNT] Wagon Bot Aura"] = {
459167,
},
["[DNT] Parachute Failsafe"] = {
459169,
},
["Massacre val’kyr"] = {
459171,
459490,
459493,
},
["Ajouter l’affixe Focalisé à la clé mythique"] = {
459174,
},
["Ajouter l’affixe Épineux à la clé mythique"] = {
459175,
},
["Ajouter l’affixe Téméraire à la clé mythique"] = {
459176,
},
["Ajouter l’affixe Harmonisé à la clé mythique"] = {
459177,
},
["[DNT] Earthen Laborer Carry Cosmetic"] = {
459180,
},
["[DNT] Wagon Hauler Summon"] = {
459181,
},
["[DNT] Wagon Maintain Hauler Summon"] = {
459182,
},
["Tisse-gemme nérubien"] = {
459187,
},
["Main de Reshkigaal"] = {
459193,
},
["[DNT] Summon Hot Rod 2"] = {
459201,
},
["[DNT]Summon Hot Rod 2"] = {
459202,
},
["[DNT] Summon Grimla 2"] = {
459203,
},
["[DNT] Summon Renzik 2"] = {
459204,
},
["[DNT] Summon Gazlowe 2"] = {
459205,
},
["Blindage en cire renforcée"] = {
459206,
},
["Hologemme partiellement chargée"] = {
459211,
},
["[DNT] Wagon Test Aura"] = {
459212,
},
["[DNT] Ride Bot Hauler Wagon"] = {
459213,
},
["[DNT] Attack Players"] = {
459219,
459225,
},
["Parchemin d’inertie"] = {
459222,
459227,
},
["Gain d’inertie"] = {
459224,
},
["[DNT] Dome Visuals"] = {
459226,
},
["Inertie totale"] = {
459228,
},
["Impact à grande vitesse"] = {
459231,
},
["[DNT] RP Chat Bubble on Alleria"] = {
459237,
460447,
},
["[DNT] Rappelling Cosmetic"] = {
459243,
},
["Mort – Garde du convoi"] = {
459249,
},
["[DNT] Radlock End Battle Knockback 1. Target Discovery"] = {
459252,
},
["Repoussement de fin de combat de boss 2. repoussement"] = {
459253,
464208,
},
["Signal du chargeur"] = {
459254,
459263,
},
["[DNT] Pause Aura"] = {
459257,
},
["[DNT] Ping Spawngroup 02"] = {
459259,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry 11NB_Nerubian_Alchemy_Glass01_Full01"] = {
459260,
},
["Mort – Trotteuse"] = {
459262,
},
["Kobold Carry Goods [DNT]"] = {
459265,
},
["Say Ping [DNT]"] = {
459268,
459270,
},
["Éclats cosmiques"] = {
459273,
},
["Coalescence surpuissante"] = {
459281,
},
["Entrer dans les abîmes Retentissants"] = {
459287,
},
["[DNT] Ritual Preparation Visuals"] = {
459294,
},
["[DNT] Test Halls of Lightning"] = {
459297,
},
["[DNT] Ritual Summoning VFX"] = {
459298,
},
["Illumination en bouteille"] = {
459299,
},
["[DNT] Lich Spawn Visuals"] = {
459301,
},
["[DNT] Teleport Out of Scenario Anytime"] = {
459304,
},
["KC: Candle Crown [DNT]"] = {
459306,
},
["Diffuseurs de toiles"] = {
459307,
1224766,
},
["Le sommet Sublime"] = {
459311,
},
["Invocation de voiture de sport, réinitialisation 2"] = {
459317,
},
["[DNT] Pressure Plate Active VFX"] = {
459319,
},
["[DNT] Cancel Channel"] = {
459323,
},
["Arène de Kili-zar"] = {
459325,
},
["[DNT] Spawn Bubble"] = {
459326,
},
["[DNT] Summon Hot Rod 3"] = {
459327,
},
["[DNT] Bubble Aura"] = {
459328,
},
["[DNT]Summon Hot Rod 3"] = {
459329,
},
["[DNT] Summon Grimla 3"] = {
459330,
},
["[DNT] Summon Renzik 3"] = {
459331,
},
["[DNT] Summon Gazlowe 3"] = {
459332,
},
["[DNT] Despawn Bubble"] = {
459336,
},
["Maîtrise du cours du temps"] = {
459337,
},
["[DNT] Summoner Missile"] = {
459339,
},
["[DNT]Rappeling Rope Channel (current target, Spell Hand Left caster, Chest target)"] = {
459346,
},
["[DNT] Timeline Scene: Stay a While - Magni & Dagran"] = {
459351,
},
["Disparition de Titan"] = {
459353,
},
["Kordac Combat Start RP [DNT]"] = {
459356,
},
["Cesser de grimper"] = {
459357,
},
["Activation du lance-ombre"] = {
459363,
459364,
459366,
},
["[DNT] Acid Spit"] = {
459368,
},
["Ombres amalgamées"] = {
459391,
},
["S’équiper d’armes terrestres"] = {
459397,
},
["En état critique"] = {
459404,
},
["Afflictions voraces"] = {
459440,
},
["La panne"] = {
459443,
},
["À dos de moto"] = {
459445,
},
["Bureau de surveillant"] = {
459446,
459447,
},
["Gambison"] = {
459450,
},
["<DNT> Burst of Experience"] = {
459451,
},
["[DNT] Shortcut 02"] = {
459454,
},
["Instinct d’éclaireuse"] = {
459455,
},
["[DNT] Shortcut 2 Progress"] = {
459458,
},
["[DNT] Shortcut 2 Activation"] = {
459459,
},
["Liens goudronnés"] = {
459460,
},
["Charge sautée"] = {
459464,
},
["Ghillie"] = {
459466,
459468,
459470,
},
["Wild Magic Visual [DNT]"] = {
459476,
1304356,
},
["[DNT] Web Visual"] = {
459477,
},
["[DNT] Award Participation - 150"] = {
459480,
},
["[DNT] Quest Abandon"] = {
459482,
462605,
462977,
464573,
465793,
1239092,
1266138,
1266141,
1266416,
1266636,
1267109,
1277541,
1280080,
},
["[DNT] Mount Up on Supercharged Rook - South"] = {
459483,
470683,
},
["[DNT] Mount Up on Supercharged Rook - East"] = {
459484,
},
["Moment opportun"] = {
459488,
1267208,
},
["[DNT] Ping Robot"] = {
459491,
},
["[DNT] Cancel Ping"] = {
459492,
},
["Immobilisation aléatoire de Reno"] = {
459500,
},
["Étourdissement aléatoire de Reno"] = {
459501,
},
["Pointes dentelées"] = {
459502,
},
["Bombe aléatoire de Reno"] = {
459503,
},
["Bombe caustique"] = {
459504,
459505,
459510,
459516,
},
["Fusée éclairante flamboyante"] = {
459506,
},
["Instincts territoriaux"] = {
459507,
462153,
},
["[DNT] Summon Infiltrator"] = {
459511,
},
["[DNT] Dueling Enemies"] = {
459513,
459514,
},
["Onguent d’urgence"] = {
459517,
459521,
},
["Dismount Rider [DNT]"] = {
459518,
},
["Charge bondissante proche"] = {
459519,
},
["[DNT] Lower Stability by 2"] = {
459520,
},
["Métier à tisser de tisseuse"] = {
459523,
},
["Flèche fatale"] = {
459524,
459772,
459773,
},
["Explosion tissée"] = {
459525,
459526,
},
["Causes non naturelles"] = {
459527,
459529,
},
["Voile d’infiltration"] = {
459531,
},
["Pugnacité"] = {
459533,
},
["Doigt sur la gâchette"] = {
459534,
459794,
1279347,
},
["[DNT] Test Shattered Halls"] = {
459536,
},
["[DNT] Test Forge of Souls"] = {
459540,
},
["Arsenal spécialisé"] = {
459542,
},
["[DNT] Test Utgarde Keep"] = {
459543,
},
["[DNT] Test Azjol-Nerub"] = {
459544,
},
["Sans rancune"] = {
459546,
459547,
},
["[DNT] Wold Shutdown"] = {
459548,
},
["À la gorge"] = {
459550,
},
["[DNT] Explosion Cosmetic"] = {
459551,
459553,
1304355,
},
["[DNT] Gazlowe Throws Toolbox"] = {
459557,
459558,
},
["Portée fantomatique"] = {
459559,
},
["Recherche d’outil"] = {
459563,
1224323,
1224326,
},
["Morsure de venin"] = {
459565,
},
["Méga-sauveur 21 Ré-Gé"] = {
459568,
},
["[DNT]Rappeling Rope Channel (current target, Chest caster, Chest target)"] = {
459570,
},
["Collier de basilic"] = {
459571,
459575,
459597,
},
["[DNT] Hail Wagon"] = {
459573,
},
["Grappin automatique de Baille-Fonds"] = {
459577,
463907,
},
["[DNT] Cosmetic - Balloon String - Base --> Chest Blood Back"] = {
459578,
},
["[DNT] Summon Stationary Murloc Balloon (ELM)"] = {
459579,
},
["[DNT] Deed Thrown"] = {
459580,
459581,
468220,
},
["Acquisition du titre de propriété du Gallagio"] = {
459582,
},
["[DNT] Acquire Deed"] = {
459583,
},
["Visée fatale"] = {
459585,
},
["Utilisation du méga-sauveur 21 Ré-Gé"] = {
459588,
1224351,
},
["Exploseur de tank"] = {
459627,
465865,
474061,
},
["Faire parler les gens"] = {
459629,
459630,
462598,
462599,
1227046,
1227047,
},
["Enclume nérubienne"] = {
459631,
459633,
},
["Holding Arathi Mug [DNT]"] = {
459634,
},
["Plaque chitineuse"] = {
459637,
459638,
},
["[DNT] Wounded"] = {
459639,
1231787,
},
["[DNT] Notoriety Treasures - Trading Post Hook"] = {
459641,
},
["[DNT] Notoriety Rumor Task - Trading Post Hook"] = {
459642,
},
["[DNT] Notoriety Caravan - Trading Post Hook"] = {
459643,
},
["[DNT] Waterbending"] = {
459644,
},
["Cosmetic - Slime Trash"] = {
459645,
},
["[DNT] Shortcut 03"] = {
459647,
},
["[DNT] Coreway Transition"] = {
459650,
1279942,
},
["[DNT] Zipline beam visual"] = {
459651,
},
["[DNT] Shortcut 3 Progress"] = {
459653,
},
["[DNT] Shortcut 3 Activation"] = {
459654,
},
["Joyau royal sureki"] = {
459655,
459664,
},
["[DNT] RP Chat Bubble on Anduin"] = {
459657,
},
["[DNT] Conversation: Start 01"] = {
459659,
},
["Mix Noggenfogger Deluxe Maintain [DNT]"] = {
459662,
},
["[DNT] Cancel Summon Veteran Slimediver"] = {
459663,
},
["[DNT] Broken Heart"] = {
459665,
},
["[DNT] cancel zipline aura"] = {
459675,
},
["Perfection aliénante"] = {
459676,
},
["Cage phasique"] = {
459677,
},
["[DNT] Map Purchase Check"] = {
459680,
},
["Union avec les champignons"] = {
459686,
459707,
},
["Venin explosif"] = {
459689,
},
["Sabots fulminants"] = {
459693,
},
["Kill Credit: Delivery Goblin 1"] = {
459696,
},
["Kill Credit: Delivery Goblin 2"] = {
459697,
},
["Kill Credit: Delivery Goblin 3"] = {
459698,
},
["[DNT]Klaskin Is Close Enough"] = {
459704,
},
["Guardians Aura [DNT]"] = {
459708,
},
["[DNT]Cancel Klaskin Close Enough"] = {
459711,
},
["Summon Gazlowe [DNT]"] = {
459715,
},
["Summon Renzik [DNT]"] = {
459716,
470506,
},
["Chaudron nécrotique"] = {
459720,
},
["[DNT] Scatter Treasure"] = {
459721,
459723,
459763,
459764,
},
["Réinitialisation des tuyaux"] = {
459724,
},
["Braises en fusion"] = {
459725,
},
["Appel de maître chasseur"] = {
459730,
459731,
},
["[DNT] Investigate"] = {
459732,
474674,
474675,
474676,
},
["Invocation de Fenryr"] = {
459733,
459735,
},
["Invocation de Hati"] = {
459738,
459739,
},
["Phase Trap [DNT]"] = {
459740,
},
["Composants contagieux"] = {
459741,
},
["[DNT] Clear Paperwork"] = {
459742,
},
["Conteneur de Sang noir"] = {
459744,
},
["[DNT] Conversation: Start 02"] = {
459745,
},
["[DNT] Conversation: Start 03"] = {
459746,
},
["Téléportation près du port de Hurlevent"] = {
459749,
459750,
459752,
},
["Boomball"] = {
459754,
465484,
465557,
1221380,
},
["Téléportation à la barricade de Dranosh’ar"] = {
459765,
459766,
459767,
},
["[DNT] Earthen Carry Cosmetic Random"] = {
459770,
463612,
},
["[DNT] Trigger Spell"] = {
459774,
},
["Pop [DNT]"] = {
459775,
1233275,
1233276,
},
["Résidu cosmique"] = {
459782,
459785,
459831,
},
["Tirs pénétrants"] = {
459783,
},
["Cendres dorées d’Al’ar"] = {
459784,
},
["Ash Pile [DNT]"] = {
459786,
1225799,
},
["[DNT] Horde Skiff Crates"] = {
459788,
},
["[DNT] Horde Carry"] = {
459795,
},
["Barrage de feu rapide"] = {
459800,
},
["Chasse au petit gibier"] = {
459802,
},
["[DNT] Quest Phase Interaction"] = {
459804,
},
["Puissance du roi-tonnerre"] = {
459809,
},
["Aider l’individu gobelin"] = {
459812,
459815,
459816,
459817,
},
["[DNT] Enter Coreway Hall"] = {
459813,
},
["Filaments tranchés"] = {
459819,
462513,
462517,
462875,
474748,
},
["Send Events [DNT]"] = {
459820,
1232139,
1232912,
},
["[DNT] Ballista fire"] = {
459825,
},
["[DNT] Ballista area trigger"] = {
459826,
},
["Poches doublées de soufre"] = {
459828,
459830,
459834,
},
["Absorption de spécialistes en ingénierie"] = {
459833,
459836,
},
["Ouragan fulgurant"] = {
459839,
459841,
},
["Accorder progression du compagnon"] = {
459840,
1222901,
},
["Coup de volant"] = {
459842,
},
["Jonglage de grenades"] = {
459843,
470488,
470492,
1253246,
},
["Tir des arcanes"] = {
459844,
},
["Pointes embrochantes"] = {
459849,
459852,
459853,
470388,
470399,
470402,
},
["[DNT] Credit send batch 2"] = {
459855,
},
["[DNT] Credit send Batch 3"] = {
459856,
},
["Ajout de page"] = {
459857,
459858,
},
["Teleport - Earthcrawl Mines (DNT)"] = {
459860,
},
["Teleport - Fungal Folly (DNT)"] = {
459863,
},
["Teleport - Kriegval's Rest (DNT)"] = {
459865,
},
["Teleport - Dread Pit - (DNT)"] = {
459866,
},
["Teleport - The Waterworks- (DNT)"] = {
459867,
},
["Coup impitoyable"] = {
459868,
459870,
1217375,
1243770,
1249859,
},
["Teleport - The Sinkhole - (DNT)"] = {
459869,
},
["Teleport - Mycomancer Cavern - (DNT)"] = {
459871,
},
["Teleport - Nightfall Sanctum - (DNT)"] = {
459872,
},
["Vendor Stalker [DNT]"] = {
459873,
},
["Teleport - Skittering Breach - (DNT)"] = {
459874,
},
["Adrénaline symbiotique"] = {
459875,
},
["Teleport - Spiral Weave - (DNT)"] = {
459876,
},
["[DNT] High Hollows Proximity Convo"] = {
459879,
},
["Teleport - The Underkeep- (DNT)"] = {
459880,
},
["Teleport - Tak-Rethan Abyss - (DNT)"] = {
459882,
470816,
},
["[DNT] Block Out Of Bounds"] = {
459883,
},
["Férocité primitive impitoyable"] = {
459922,
459962,
},
["Malédiction d’ombresoie"] = {
459923,
},
["Griffes de moissonnage"] = {
459925,
},
["[DNT] Clear Hint Credit"] = {
459927,
462410,
463741,
465105,
465258,
468696,
469126,
472092,
},
["[DNT] Horde Mug"] = {
459929,
},
["Sonde GBBG"] = {
459930,
},
["Passer la boue au crible"] = {
459935,
},
["Venin de l’Outreterre"] = {
459939,
459941,
459954,
},
["Appel des motards"] = {
459943,
},
["[DNT] Summon Bikers"] = {
459945,
},
["Balade en propulseur"] = {
459946,
471596,
471597,
},
["[DNT] Update Phases and Zone Auras"] = {
459947,
},
["Jouer la scène [MMD]"] = {
459951,
460128,
},
["Wrest"] = {
459957,
459958,
},
["Avantage du flanc"] = {
459964,
},
["Changement de costume : Kobold"] = {
459965,
},
["Changement de costume : général ou générale terrestre"] = {
459966,
},
["(DNT) Credit for Map Choice"] = {
459967,
},
["Changement de costume : falotier ou falotière"] = {
459968,
},
["[DNT] Alliance Carry"] = {
459970,
},
["[DNT]Rappeling Rope Cosmetic (caster hand left to caster hand right)"] = {
459972,
1304343,
},
["[DNT] cancel Carrying Plank aura"] = {
459973,
},
["Bombe voyage !"] = {
459974,
459978,
464841,
},
["Winner BCT [DNT]"] = {
459979,
},
["Pre-mount BCT [DNT]"] = {
459980,
},
["[DNT] Ping Clone"] = {
459981,
},
["Tranquillisant pour kodo"] = {
459983,
},
["Kill Credit: Shipment Searched"] = {
459984,
},
["Manipulation"] = {
459985,
1262062,
},
["Essaim déferlant"] = {
459986,
},
["Tranquillisant pour diablosaure"] = {
459991,
},
["Pneus en feu"] = {
459994,
459995,
459997,
459999,
460014,
460021,
460022,
466368,
466373,
1217853,
1217855,
1217858,
1217936,
1217939,
1217940,
},
["[DNT]Snail Drogbar 1"] = {
460000,
},
["[DNT] Boss Above Ground"] = {
460007,
},
["[DNT] Summon Skitterling 01"] = {
460009,
},
["[DNT] Summon Skitterling 02"] = {
460010,
},
["[DNT] Summon Skitterling 03"] = {
460011,
},
["[DNT]Snail Drogbar 2"] = {
460012,
},
["G-99 Ventraterre"] = {
460013,
1215279,
1215281,
1218373,
1218376,
1225618,
},
["[DNT] Clone Cleanup"] = {
460015,
},
["[DNT] Summon Nerubian 01"] = {
460016,
},
["[DNT] Summon Nerubian 02"] = {
460017,
},
["Changement de costume : Kobyss"] = {
460019,
},
["Préparation au choc"] = {
460020,
1281377,
},
["Bile bouillonnante"] = {
460023,
},
["Changement de costume : brave terrestre"] = {
460025,
},
["Changement de costume : Skardyn"] = {
460029,
},
["Celebratory FX [DNT]"] = {
460030,
},
["(DNT) Kalecgos Arrives"] = {
460032,
},
["Questions sur la satisfaction au travail"] = {
460037,
460042,
},
["Entretien express"] = {
460044,
460046,
460061,
460454,
460489,
469273,
469428,
1215374,
1215773,
1215791,
1215792,
},
["Phase Shift [DNT]"] = {
460052,
},
["Ramassage de pioche"] = {
460054,
},
["[DNT] Pickaxe Interact"] = {
460055,
460078,
},
["Raclée de griffe"] = {
460057,
},
["[DNT] Buried Object"] = {
460062,
460067,
460068,
460069,
460071,
},
["Assaut aérien"] = {
460063,
460065,
1239831,
1269682,
},
["[DNT] Torch Activation"] = {
460066,
},
["Tempête funeste"] = {
460075,
460193,
462394,
462450,
462463,
462464,
463051,
472449,
472450,
472452,
472454,
},
["Classement de minage"] = {
460077,
1224373,
},
["AMP Test Spell 3 [DNT]"] = {
460079,
},
["Machines à sous minières"] = {
460080,
},
["Pennon de légende déliée"] = {
460082,
},
["Pennon de stratège délié"] = {
460083,
},
["Chose réelle"] = {
460088,
460117,
},
["[DNT] AOE Snap"] = {
460089,
},
["[DNT] AOE Snapping"] = {
460090,
},
["Vérification du classement"] = {
460091,
},
["Nova d’acide"] = {
460092,
},
["[DNT] Check Leaderboard"] = {
460093,
},
["Pour la Horde."] = {
460095,
},
["Tuez tout ce qui se tortille !"] = {
460096,
},
["Costume de Vol’jin"] = {
460097,
},
["[DNT] Ride Boat"] = {
460098,
},
["[DNT] Detective Transition"] = {
460101,
},
["Brûler l’affiche"] = {
460104,
},
["Défenses de Mannoroth"] = {
460105,
},
["Lok’tar Ogar !"] = {
460113,
460713,
},
["Quelle est cette magie ?"] = {
460114,
},
["Disparaissez."] = {
460115,
},
["Crafting Order - Kill Credit"] = {
460118,
},
["[DNT] Debt Marker Collected"] = {
460121,
},
["Porter une cartouche"] = {
460125,
468668,
469892,
},
["Don de marqueur de dettes"] = {
460131,
},
["Trésor explosif"] = {
460132,
},
["Restitution de marqueurs de dettes"] = {
460137,
460139,
460141,
1221439,
1221440,
},
["Essaim de mines rampantes"] = {
460138,
},
["Costume de Khadgar"] = {
460147,
},
["Nous combattons ensemble !"] = {
460148,
},
["Arrêtez ça."] = {
460149,
},
["Costume de Genn Grisetête"] = {
460151,
},
["Tu ne peux pas m’échapper !"] = {
460155,
},
["Démarreur"] = {
460156,
460158,
462314,
469974,
1213591,
},
["Mortier à I.E.M."] = {
460159,
460163,
460165,
460178,
},
["Échappement polluant"] = {
460164,
469993,
},
["Costume de Gallywix"] = {
460166,
},
["Que ça vous serve de leçon !"] = {
460167,
},
["Cette ville m’appartient !"] = {
460168,
},
["Dites bonjour à mon ami !"] = {
460169,
},
["Combinaison gagnante"] = {
460181,
460418,
460424,
460427,
460619,
460620,
460621,
460635,
460638,
460660,
460672,
460674,
460779,
467942,
469982,
471407,
471408,
471411,
471414,
471415,
1215351,
1215352,
1215353,
},
["Jouer la scène [MMC]"] = {
460192,
},
["Comète préhistorique"] = {
460196,
460202,
460204,
460206,
460224,
460225,
460226,
460227,
},
["[DNT] Time Dissolve In"] = {
460197,
},
["[DNT]Priory Entrance Conversation"] = {
460207,
},
["[DNT]Priory Entrance Conversation B"] = {
460208,
},
["[DNT]Priory Entrance Conversation C"] = {
460209,
460210,
},
["[DNT]Priory Dailcry LTs Defeated"] = {
460211,
},
["[DNT]Priory Dailcry Defeated"] = {
460212,
},
["Portail d’ombre"] = {
460213,
460366,
460367,
460368,
460369,
460370,
460377,
461496,
461779,
462305,
462489,
},
["[DNT]Priory Braunpyke Defeated"] = {
460214,
},
["[DNT]Priory Braunpyke Defeated B"] = {
460215,
},
["[DNT]Priory Braunpyke Resurrected"] = {
460216,
},
["[DNT]Priory Murrpray Defeated"] = {
460217,
},
["Distorsion ténébreuse"] = {
460218,
},
["[DNT]Priory Murrpray Defeated B"] = {
460219,
},
["Important NPC [DNT]"] = {
460231,
},
["Emportement par les flots"] = {
460233,
460236,
},
["[DNT] Summon Pit Crew"] = {
460237,
460238,
473643,
},
["Cirien lumineux"] = {
460239,
},
["[DNT] Noggenfogger's Recommendation"] = {
460242,
460243,
468883,
},
["[DNT] Bungee Jump Summon"] = {
460244,
460274,
460384,
460441,
},
["[DNT] Bungee Jump Ride"] = {
460245,
},
["[DNT] Create Recommendation"] = {
460246,
},
["Voile de brouillard"] = {
460250,
},
["<DNT> Invisible then Fade In [Earth]"] = {
460252,
},
["[DNT] Gain Review Cards"] = {
460253,
},
["Demander des cartes de critiques culinaires"] = {
460255,
},
["[DNT] Bungee Jump Beam"] = {
460256,
460270,
},
["[DNT] Create Diner Card"] = {
460257,
460260,
},
["Récupération des cartes de dîner"] = {
460259,
},
["Granule de rage implacable"] = {
460261,
460263,
460272,
},
["[DNT] fog field visual"] = {
460264,
},
["<DNT> Invisible - Teleport FX on cast then Fade In [Earth]"] = {
460268,
},
["Balayage du dragon ascendant"] = {
460276,
460280,
},
["[DNT] Aemyra Gossip Reply"] = {
460279,
460284,
460292,
460293,
460294,
460295,
460296,
460297,
460299,
460300,
460301,
460302,
},
["[DNT] Stealth field Progress"] = {
460283,
},
["Butin de l’archéologue"] = {
460285,
460823,
460824,
460825,
460826,
460829,
460830,
460831,
473218,
1246363,
},
["[DNT] Stealth field Activation"] = {
460287,
},
["[DNT] 11.0 Z1 - Max Level - Fight Circle Chosen - Kor (RPS)"] = {
460307,
},
["Fragments d’épuration"] = {
460308,
460311,
460315,
},
["Looted Priceless Pumpkin (DNT)"] = {
460309,
},
["[DNT] Ride Abandoned Minecart"] = {
460317,
},
["[DNT] Activate Dummy Scanner"] = {
460318,
},
["[DNT] Deactivate Dummy Scanner"] = {
460319,
},
["[DNT] Despawn Bungee Target Summon"] = {
460326,
},
["Conduire véhicule – Siège 2 – Sombrefer venant d’en haut"] = {
460333,
},
["[DNT] Orweyna Bat Form Transform"] = {
460334,
1234234,
1234240,
},
["Ride Vehicle - Seat 3 - Dark Iron from Above [DNT]"] = {
460336,
},
["Pick Vehicle Seat Checking Creator [DNT]"] = {
460337,
},
["Effusion toxique"] = {
460347,
460348,
460349,
460350,
},
["Granule de paranoïa excessive"] = {
460356,
460357,
463502,
},
["Dégénérescence du Vide"] = {
460358,
460359,
},
["Évitement de Bond grouillant"] = {
460361,
},
["Limites dimensionnelles"] = {
460378,
},
["Invocation d’Esprit"] = {
460385,
},
["Invocation d’Orweyna"] = {
460397,
460398,
1264634,
},
["Costume de Varian Wrynn"] = {
460404,
},
["[DNT] Bungee Jump Cooldown"] = {
460405,
},
["Étincelles instables"] = {
460409,
460420,
},
["Les règles ont changé."] = {
460410,
},
["Retournez d’où vous venez !"] = {
460411,
},
["[DNT] Interrogation Aura"] = {
460412,
},
["[DNT] In cave Entrance"] = {
460414,
},
["[DNT] Abandon Bungee and Jump"] = {
460419,
},
["(DNT) Complete Objectives, Clear Props"] = {
460421,
},
["Bordure de toiles liantes"] = {
460425,
},
["[DNT] Beledar's Influence"] = {
460428,
},
["Huile mécanique"] = {
460429,
},
["Dissolve (DNT)"] = {
460434,
},
["[DNT] Found Scrapes"] = {
460437,
},
["Flambe !"] = {
460444,
},
["[DNT] Red Exclamation"] = {
460451,
},
["Activer O.I.S.E.A.U."] = {
460463,
},
["Désactiver O.I.S.E.A.U."] = {
460467,
},
["Main de provocation"] = {
460468,
463161,
463164,
},
["Champ électrocutant"] = {
460474,
460576,
461008,
461021,
471745,
471746,
1216655,
},
["(DNT) Complete Objectives, Clear Props 2"] = {
460479,
},
["(DNT) Complete Objectives, Clear Props 3"] = {
460483,
},
["Lancer d’ingrédients"] = {
460484,
460832,
460834,
1214692,
1214701,
},
["(DNT) Ingredients Credit"] = {
460488,
1214710,
},
["A.M.É.L.I.O.R.A.T.I.O.N."] = {
460491,
},
["Analyse de conformité du port d’armes"] = {
460493,
},
["Chargement des données"] = {
460495,
},
["Surveillance de l’Intégrité Mécanique"] = {
460497,
},
["De-Energize [DNT]"] = {
460498,
460919,
},
["Armure de seau"] = {
460518,
460519,
},
["Seau de camouflage"] = {
460520,
},
["Costume de Main-Noire"] = {
460524,
},
["Frappe voleuse"] = {
460525,
},
["La fournaise va vous consumer !"] = {
460526,
},
["[DNT] Maintenance"] = {
460528,
460617,
1304336,
},
["C’est tout ce que vous avez dans le ventre ?"] = {
460530,
},
["Lumière stellaire maîtrisée"] = {
460531,
},
["Brûler… vous allez tous BRÛLER !"] = {
460532,
},
["Lumière stellaire épuisée"] = {
460536,
},
["Fumée avec feu"] = {
460537,
},
["Costume de Gul’dan"] = {
460538,
},
["Débarrassez-moi de cette vermine !"] = {
460539,
},
["Changement de costume : Nérubien"] = {
460540,
},
["Changement de costume : mandataire des machines"] = {
460541,
},
["Que la confrontation finale commence !"] = {
460542,
},
["Cirage illégal"] = {
460544,
},
["Costume de Velen"] = {
460546,
},
["Transport de clé à molette"] = {
460547,
},
["Tous s’unissent dans la Lumière."] = {
460548,
},
["Montrez-vous !"] = {
460549,
},
["Costume de Durotan"] = {
460552,
},
["[DNT] RP Chat Bubble on Turalyon"] = {
460554,
},
["Toujours aussi téméraire…"] = {
460559,
},
["Costume de Kael’thas"] = {
460563,
},
["C’était un jeu d’enfant."] = {
460564,
},
["Costume d’Arthas"] = {
460570,
},
["Brassecendre trois fois plus forte"] = {
460571,
460579,
460606,
},
["Deuillegivre a faim…"] = {
460572,
},
["Combien de temps allez-vous tenir ?"] = {
460573,
},
["L’espoir faiblit…"] = {
460574,
},
["Lynx de combat endurci"] = {
460575,
},
["Costume de Tirion"] = {
460578,
},
["Vous devez devenir… le Porte-Cendres…"] = {
460580,
},
["Aidez… moi…"] = {
460581,
},
["Champignon criminel"] = {
460584,
},
["Costume du professeur Putricide"] = {
460586,
},
["Fantastique nouvelle, mes amis !"] = {
460588,
},
["Un développement inattendu !"] = {
460589,
},
["Contrebande abandonnée"] = {
460604,
},
["[DNT] Cosmetic - Drink In Chair"] = {
460611,
},
["Costume de Garrosh Hurlenfer"] = {
460626,
},
["Je suis invincible."] = {
460627,
},
["Je vais vous tuer."] = {
460628,
},
["[DNT] Kill Tracker Visual"] = {
460634,
},
["Costume de Chen Brune d’Orage"] = {
460644,
},
["Soyez sages, les enfants !"] = {
460645,
},
["Oh. On est déjà arrivés ?"] = {
460646,
},
["Ça roule !"] = {
460647,
},
["Teleport to Station [DNT]"] = {
460650,
},
["Capitaine Lancekat"] = {
460655,
460678,
460679,
465886,
465894,
},
["[DNT] Cosmetic Aura"] = {
460662,
460667,
460924,
460929,
467781,
467853,
467858,
1224651,
1224652,
1224686,
1227651,
1263896,
1270401,
1270410,
1270415,
1270417,
1270433,
1275628,
1275629,
1277253,
1277254,
1287457,
1301086,
},
["Jet d’explogivre"] = {
460668,
1214847,
1223814,
1239307,
},
["Gros badaBOUM !"] = {
460669,
460781,
460854,
460867,
472664,
473524,
473526,
1221452,
1221454,
},
["Courant terrestre de Foudre"] = {
460670,
},
["Cela doit cesser."] = {
460681,
},
["Costume d’Anduin Wrynn"] = {
460682,
},
["Invocation de personnage gardien"] = {
460689,
},
["AU SECOURS !"] = {
460691,
},
["Voilà le prix à payer !"] = {
460695,
},
["Ping de Simulacre cosmique"] = {
460696,
},
["BATTEZ EN RETRAITE !"] = {
460701,
},
["Ping de Simulacre cosmique (Déplacement)"] = {
460702,
},
["Cela va trop loin !"] = {
460704,
},
["Costume de Baine Sabot-de-Sang"] = {
460705,
},
["Costume de Corne-d’Ebène"] = {
460706,
},
["[DNT] Cover Summon Caretaker"] = {
460707,
},
["Nous devrions vraiment continuer."] = {
460708,
},
["Ensemble, nous chasserons vos ténèbres !"] = {
460709,
},
["Costume de Saurcroc"] = {
460710,
},
["Nous sommes la véritable puissance de Kalimdor."] = {
460711,
},
["Je suis trop vieux pour ces bêtises."] = {
460712,
},
["Costume de Tyrande"] = {
460714,
},
["Notre fureur s’abattra sur nos adversaires."] = {
460715,
},
["Élune-adore."] = {
460716,
},
["Nous allons tous les tuer."] = {
460717,
},
["Costume de Magni"] = {
460718,
},
["Send Event, trigger spell with delay [DNT]"] = {
460719,
460721,
},
["Il me faut mon marteau."] = {
460722,
},
["Ça, c’est une mauvaise nouvelle…"] = {
460723,
},
["Combattez pour Azeroth."] = {
460729,
},
["Quelles sont les nouvelles ?"] = {
460730,
},
["Costume de Bolvar"] = {
460731,
},
["Invocation d’être lié à la pierre"] = {
460732,
},
["[DNT] Cover Summon Stonebound"] = {
460733,
},
["Invocation de personnage ouvrier des profondeurs"] = {
460734,
},
["[DNT] Cover Summon Deeps Worker"] = {
460735,
},
["Invocation de garde-paix"] = {
460736,
},
["[DNT] Cover Summon Peacekeeper"] = {
460737,
},
["Invocation de personnage artisan"] = {
460738,
},
["[DNT] Cover Summon Artisan"] = {
460739,
},
["Invocation de personnage chevaucheur de tempête"] = {
460740,
},
["[DNT] Cover Summon Stormrider"] = {
460741,
},
["Invocation de mandataire des machines"] = {
460743,
},
["[DNT] Cover Summon Machine Speaker"] = {
460744,
},
["Invocation d’archiviste"] = {
460745,
},
["[DNT] Cover Summon Archivist"] = {
460746,
},
["Invocation de personnage assermenté à Freya"] = {
460747,
},
["[DNT] Cover Summon Freysworn"] = {
460748,
},
["[DNT] Candle King Ambushes Player at Dungeon - Cancel"] = {
460775,
},
["[DNT] Summon Enzo"] = {
460777,
},
["[DNT] Maintain Summon: Enzo"] = {
460778,
},
["[DNT] Biker Wall Aura"] = {
460780,
},
["[DNT] Player Out of Bounds"] = {
460785,
},
["[DNT] Hologram On"] = {
460786,
1303003,
},
["[DNT] Delayed Torch Activation"] = {
460792,
},
["Tremblement de la caméra – Petit"] = {
460795,
},
["Émetteur d’hologramme"] = {
460796,
},
["Tremblement de la caméra – Petit, plus subtil"] = {
460797,
},
["Theater Troupe: CANCEL FALLBACK TIMER Aura [DNT]"] = {
460801,
},
["Update Zone Auras [DNT]"] = {
460810,
},
["[DNT] Skip Level Up Campaign"] = {
460816,
},
["Marque d’Orweyna"] = {
460817,
},
["Butin découvert"] = {
460818,
},
["[DNT] Cosmetic Aura - Blood Smash"] = {
460828,
460833,
},
["Vent cosmétique"] = {
460841,
},
["[DNT] Skip Level Up Campaign + Launch Bread Crumb"] = {
460843,
},
["Cauldron Explosion (DNT)"] = {
460849,
},
["[DNT] Summon Sandworm"] = {
460853,
},
["[DNT] Rocket Shooter"] = {
460855,
1215472,
1215476,
},
["[DNT] Nerubian Cosmetic Aura"] = {
460857,
},
["Surveillance Target [DNT]"] = {
460861,
},
["Enhance Enable [DNT]"] = {
460870,
},
["Beach Trigger [DNT]"] = {
460874,
},
["Platform Trigger [DNT]"] = {
460875,
},
["Cave Trigger [DNT]"] = {
460876,
},
["[DNT] Match Minigame Visuals"] = {
460877,
},
["’Somnolence"] = {
460879,
460881,
},
["[DNT] Glow - All Classes"] = {
460882,
},
["[DNT] Heroes of Old Bronze Shader"] = {
460888,
},
["Bobine surchauffée"] = {
460891,
472938,
},
["Invocation d’un chasseur gangrené (MA)"] = {
460897,
},
["Inhibiteur de distance de banque de bataillon"] = {
460905,
465226,
},
["<DNT> On Task"] = {
460908,
},
["<DNT> Start Job"] = {
460911,
460915,
},
["Learn Warband Bank Distance Inhibitor (DNT)"] = {
460917,
465207,
},
["Tissage irrégulier"] = {
460920,
},
["<DNT> Cancel Task"] = {
460921,
},
["[DNT] Cosmetic Blood Pool"] = {
460934,
1304333,
},
["Parler au chroniqueur Cho"] = {
460935,
473765,
474136,
1215622,
},
["Quitter la campagne des chroniques"] = {
460937,
467538,
472432,
1271818,
1285819,
},
["[DNT] Data Bank"] = {
460943,
},
["Veine d’azérite"] = {
460944,
},
["Extraire de l’azérite"] = {
460945,
460946,
},
["[DNT] Data Brain"] = {
460947,
},
["[DNT] Check Paladins"] = {
460948,
},
["[DNT] Check Mages"] = {
460949,
},
["[DNT] Class Check Success"] = {
460950,
},
["[DNT] Check Warriors"] = {
460951,
},
["[DNT] Check Rogues"] = {
460952,
},
["[DNT] Check Hunters"] = {
460953,
},
["[DNT] Check Warlocks"] = {
460954,
},
["[DNT] Check Druids"] = {
460955,
},
["[DNT] Check Shamans"] = {
460956,
},
["[DNT] Check Priests"] = {
460957,
},
["[DNT] Boss Emote Passed Points 0 @ 300 yds"] = {
460958,
},
["[DNT] Spawn Warning"] = {
460959,
},
["Flash !"] = {
460967,
460968,
},
["Examiner le prototype"] = {
460969,
},
["Passer la campagne de gain de niveau"] = {
460971,
1279190,
1291689,
},
["Briller"] = {
460972,
},
["Cuirasse doublée sombre"] = {
460973,
460985,
},
["Costume de Théotar"] = {
460978,
},
["Une petite tasse de thé ?"] = {
460979,
},
["Grossier personnage !"] = {
460980,
},
["Costume de Denathrius"] = {
460981,
},
["Rire inquiétant"] = {
460982,
},
["Mais qu’est-ce donc là ?"] = {
460983,
},
["Ensemble d’actions de clonage"] = {
460986,
},
["(DNT) Water Elemental - Summon"] = {
460987,
},
["Copier l’apparence"] = {
460992,
},
["[DNT]Kill everything"] = {
460993,
},
["Jaina Summons Water Elemental [DNT]"] = {
460994,
},
["[DNT] Teleport to Zee-Zee Start Location"] = {
460995,
},
["Costume d’Irion"] = {
460996,
},
["Bon, eh bien… Finissons-en."] = {
460997,
},
["[DNT] Teleport + Fade to Black"] = {
460998,
468192,
468307,
},
["Pouah ! J’ai de la boue plein les bottes. C’est répugnant !"] = {
460999,
},
["[DNT] Energy Override"] = {
461000,
},
["(DNT) Maintain Water Elemental"] = {
461001,
},
["Costume de Nozdormu"] = {
461002,
},
["Une autre fois, peut-être."] = {
461003,
},
["Le temps presse."] = {
461004,
},
["Costume de Kalecgos"] = {
461007,
},
["Certainement pas !"] = {
461009,
},
["Ciel clair et vent fort"] = {
461010,
},
["Une pierre de foyer convoitée – Acceptation"] = {
461011,
},
["Screen Effect - Abandon ZZ Vehicle and Return [DNT]"] = {
461012,
},
["Cosmetic - Reading - Upper Only [DNT]"] = {
461014,
},
["Dark Iron From Above - Abandon [DNT]"] = {
461015,
},
["Contrôle l’élémentaire d’eau."] = {
461016,
},
["Nœud de l’histoire"] = {
461017,
},
["Nova de givre renforcée"] = {
461018,
},
["[DNT] Skip NO - Brann Response"] = {
461023,
},
["Geyser de bulles/Collectionneuse de reliques"] = {
461024,
},
["[DNT] Skip YES - Brann Response"] = {
461025,
},
["(DNT) Summon Raging Gemsplitter"] = {
461026,
},
["(DNT) Ping Elemental"] = {
461045,
},
["Activer pour gagner !"] = {
461060,
471720,
472102,
472180,
472181,
472182,
},
["Contemplation paisible"] = {
461063,
},
["Voyant opérationnel"] = {
461066,
},
["Fraude détectée !"] = {
461068,
464776,
},
["Récompense : foudre et flamme"] = {
461083,
464772,
},
["Récompense : foudre et bombe"] = {
461091,
464801,
},
["Costume de Jaina"] = {
461094,
},
["Vous l’avez cherché."] = {
461095,
},
["Geyser de bulles"] = {
461096,
},
["Récompense : pièce et foudre"] = {
461101,
464809,
},
["Faveur des Dieux très anciens"] = {
461112,
},
["La travée Ballottée"] = {
461118,
461119,
467091,
},
["Faveur oubliée"] = {
461122,
},
["Cone of Webs - Silken Chain Weaver copy [DNT]"] = {
461136,
},
["Alleria's Void Portal [DNT]"] = {
461149,
},
["[DNT] Eye VFX"] = {
461157,
},
["[DNT] Eye Gouge"] = {
461159,
461160,
461161,
461162,
},
["[DNT] Lufsela speaks in unison"] = {
461169,
},
["(DNT) Kill Credit Repair Refiners"] = {
461171,
},
["Collectionneuse de reliques"] = {
461175,
461182,
461184,
461186,
461204,
},
["Récompense : flamme et bombe"] = {
461176,
464804,
},
["Sort de départ, phase 2"] = {
461194,
},
["Sort de départ, phase 3"] = {
461195,
},
["Dynamisation d’Anub’arash, P2"] = {
461198,
},
["[DNT]11.0 Battle Pet Items and Unlock"] = {
461199,
},
["Dynamisation de Takazj Tournepeau, P2"] = {
461200,
},
["Première boucle Dynamisation de Takazj Tournepeau, P3"] = {
461201,
},
["Distorsion temporelle renforcée"] = {
461202,
},
["[DNT] Cancel Glow"] = {
461210,
},
["[DNT] Pre-Event Cosmetic Visuals"] = {
461211,
464093,
},
["Dynamisation d’Anub’arash, P3"] = {
461212,
},
["Seconde boucle Dynamisation de Takazj Tournepeau, P3"] = {
461213,
},
["[MODÈLE] Notification d’évènement de l’IU"] = {
461222,
},
["Light (DNT)"] = {
461234,
},
["Émergence d’invocation"] = {
461236,
},
["Émergence de jeune araignée vicieuse"] = {
461238,
},
["Projectiles chargés"] = {
461251,
1221926,
},
["(DNT) Kill Credit: Memento Placed"] = {
461255,
},
["Summon Boats (DNT)"] = {
461259,
},
["Babiole du Consortium"] = {
461260,
},
["Tempête cérébrale"] = {
461261,
461531,
473304,
473307,
473309,
1214748,
1215423,
1215424,
1217227,
},
["Flux du Néant"] = {
461264,
1233443,
1233452,
},
["Triomphe de la vérité"] = {
461273,
461529,
461546,
},
["Low Power Aura [DNT]"] = {
461274,
},
["Explode [DNT]"] = {
461275,
473755,
},
["Teleport to Undermine [DNT]"] = {
461277,
},
["Carrying Towels [DNT]"] = {
461286,
1304326,
},
["Emote Kneel Proto Ram [DNT]"] = {
461296,
},
["Transport de ferraille"] = {
461310,
},
["Collecteur de ferraille"] = {
461311,
},
["[DNT] Fighting"] = {
461319,
},
["[DNT] Scrap VFX"] = {
461320,
},
["Ramassage de ferraille"] = {
461321,
},
["Start Conversation: Khadgar and Jaina Summon Boats (DNT)"] = {
461331,
},
["(DNT) Kill Credit: Player Picked Items"] = {
461332,
},
["Torche de Pyrreth"] = {
461356,
},
["Complete Tracking Quest"] = {
461360,
461363,
461364,
461405,
461406,
461426,
461484,
462392,
462393,
462403,
462674,
463352,
463353,
},
["Ensemble : grande tenue de Némésis"] = {
461365,
},
["Ensemble : armure du jugement éternelle"] = {
461366,
},
["Ensemble : armure Croc-de-sang éternelle"] = {
461367,
},
["Ensemble : tenue de combat du courroux éternelle"] = {
461369,
},
["Ensemble : tenue de combat d’acolyte auguste éternelle"] = {
461370,
},
["Ensemble : armure de Gardeterre éternelle"] = {
461371,
},
["Ensemble : armure de traqueur de Dragon éternelle"] = {
461372,
},
["Ensemble : armure des Dix tempêtes éternelles"] = {
461374,
},
["Ensemble : habits de transcendance éternels"] = {
461375,
},
["Ensemble : tenue de parade de vent du Néant éternelle"] = {
461376,
},
["Ensemble : armure d’Hurlorage éternelle"] = {
461377,
},
["Ensemble : armure de marcheur du Néant éternelle"] = {
461378,
},
["Ensemble : armure du cavalier pâle éternelle"] = {
461379,
},
["Apply Phase [DNT]"] = {
461380,
},
["Cosmic Simulacrum Ping (Damage)"] = {
461385,
},
["Récompense : flamme et pièce"] = {
461389,
464806,
},
["Flamme et pièce"] = {
461390,
},
["Hurlevent"] = {
461393,
470994,
},
["Récompense : pièce et bombe"] = {
461395,
464810,
},
["[DNT][DNT] Sad Face Aura"] = {
461398,
},
["[DNT] UI Event Toast"] = {
461399,
461400,
461410,
461411,
461412,
461413,
461414,
461415,
461416,
1215264,
1215293,
1215294,
1215295,
1215296,
1215297,
1215298,
1215299,
1215300,
1215301,
1215302,
1215303,
},
["Nova d’effondrement"] = {
461401,
},
["Campaign [DNT]"] = {
461417,
},
["[DNT] Bounty Rumor - Completion"] = {
461418,
},
["[DNT] Bounty Rumor - Accept"] = {
461419,
},
["[DNT] Espionage Rumor - Accept"] = {
461420,
},
["[DNT] Espionage Rumor - Completion"] = {
461421,
},
["[DNT] Disruption Rumor - Accept"] = {
461422,
},
["[DNT] Disruption Rumor - Completion"] = {
461423,
},
["Convoy Conversation Timer [DNT]"] = {
461427,
},
["Quest Convo Push [DNT]"] = {
461428,
},
["Stagshell Pheromones - Triggered [DNT]"] = {
461429,
},
["Flyer Pheromone - Triggered [DNT]"] = {
461430,
},
["Pamphlet anti-Gallywix"] = {
461431,
},
["(DNT) Items Placed Kill Credit"] = {
461435,
},
["CM : Parler à Rongetout"] = {
461436,
},
["Libérer la cire"] = {
461440,
},
["Debug Vehicle Power [DNT]"] = {
461441,
},
["Portail vers Dornogal"] = {
461443,
},
["Create Pamphlet [DNT]"] = {
461445,
},
["Lire un pamphlet"] = {
461448,
466422,
},
["(DNT) Toss Spanner Credit"] = {
461449,
},
["(DNT) Toss Bolts Credit"] = {
461450,
},
["Jeton rubis"] = {
461451,
},
["(DNT) Carry Kaja Credit"] = {
461452,
},
["Orbes de résonances"] = {
461453,
},
["Speed Bonus [DNT]"] = {
461455,
},
["Reconstitution de l’énergie"] = {
461457,
},
["Chaleur déferlante"] = {
461460,
},
["Objet acheté"] = {
461462,
},
["Conditioned Kneel [DNT]"] = {
461468,
},
["Fuite explosive"] = {
461472,
461473,
},
["Déchet roulant"] = {
461479,
461536,
464733,
465344,
465434,
465621,
465622,
465623,
465624,
465625,
465742,
465744,
465745,
465746,
465840,
465842,
467736,
1217684,
1217686,
1218325,
1218326,
1218327,
},
["Prière de Nola"] = {
461481,
},
["[DNT] Nola's Last Wish"] = {
461483,
},
["Poisons cultivés"] = {
461487,
461492,
461501,
461504,
461507,
461950,
},
["Spores de diminupignon"] = {
461488,
},
["Ramasser la bombe"] = {
461494,
},
["Ramasser la balise de main de Gob"] = {
461495,
},
["Ramasser la bobine Tesla"] = {
461497,
},
["Tire à la corde"] = {
461503,
},
["Flame [DNT]"] = {
461509,
},
["Mushroom Visual [DNT]"] = {
461514,
},
["Nuage statique"] = {
461515,
},
["Water Visual [DNT]"] = {
461527,
},
["Discernement !"] = {
461539,
},
["Tas de déchets"] = {
461545,
464850,
464859,
},
["Retrait de l’armement"] = {
461547,
},
["[DNT] Entry Sound"] = {
461548,
},
["Plus de déchets"] = {
461549,
},
["[DNT][DNT] Detect Sad Face Aura"] = {
461550,
},
["Éruption de sang"] = {
461553,
},
["Costume d’Alexstrasza"] = {
461556,
},
["Ne perdez jamais espoir."] = {
461557,
},
["Trouvez-vous que j’en impose trop ?"] = {
461558,
},
["Ouvrez les yeux !"] = {
461560,
},
["Costume de Sylvanas"] = {
461561,
},
["Pratique."] = {
461562,
},
["L’Alliance se soumettra à nous."] = {
461563,
},
["Alyx Zone [DNT]"] = {
461568,
},
["[DNT] Achievement Dummy"] = {
461573,
},
["Choc visqueux"] = {
461577,
461842,
461923,
461989,
},
["Contrôle du trafic aérien nérubien"] = {
461583,
},
["Bienfait des enfants de la terre"] = {
461584,
461589,
},
["Corpse Catcher Teleport [DNT]"] = {
461585,
},
["Corpse Catcher Trigger [DNT]"] = {
461586,
},
["Ah, mon fidèle appui."] = {
461592,
},
["J’atteins toujours ma cible."] = {
461593,
},
["Mix Noggenfogger Deluxe Convo [DNT]"] = {
461595,
},
["Vous auriez dû fuir quand vous en avez eu l’occasion."] = {
461597,
},
["Je sais ce qui doit être fait."] = {
461599,
},
["Inventaire terminé"] = {
461603,
461609,
461610,
461611,
465617,
465618,
465619,
465620,
},
["Kill Credit - Basalteous"] = {
461612,
},
["Réanimation d’un allié"] = {
461621,
},
["Combat difficile"] = {
461639,
},
["Soin naturel"] = {
461703,
},
["(DNT) Summon Jazz Mokkitz"] = {
461732,
},
["[DNT] Despawn Enzo"] = {
461745,
},
["Baguette mitrailleuse"] = {
461757,
461759,
461774,
},
["R.P.G.G."] = {
461780,
461790,
461792,
461793,
1216038,
1216039,
1216040,
},
["Jump! (DNT)"] = {
461786,
},
["Réaction mortelle"] = {
461788,
},
["[DNT][DNT] Fear Face Aura"] = {
461794,
},
["[DNT][DNT] Mad Face Aura"] = {
461795,
},
["Glyphe de l’effroi"] = {
461799,
461831,
461834,
461846,
},
["Rétrécissement !"] = {
461800,
463881,
466065,
1249009,
},
["[DNT][DNT] Detect Mad Face Aura"] = {
461802,
},
["[DNT][DNT] Detect Fear Face Aura"] = {
461803,
},
["[DNT][DNT] Need Item Aura"] = {
461804,
},
["[DNT][DNT] Detect Need Item Aura"] = {
461806,
},
["(DNT) Instakill T0"] = {
461811,
},
["Envoi de signaux"] = {
461816,
},
["Donner un élixir Brouillecaboche de luxe"] = {
461823,
},
["Contrôle de bombe de toile"] = {
461832,
},
["(DNT) De-Summon QG Jazz"] = {
461835,
},
["[DNT] Whispers of Xal'atath"] = {
461837,
},
["Étourdissement phasique"] = {
461838,
464121,
},
["Trigger Stun [DNT]"] = {
461840,
},
["Éclair d’effroi"] = {
461843,
461844,
},
["[DNT]Xal'atath Keystone Start"] = {
461847,
},
["Activité hebdomadaire"] = {
461848,
1239744,
},
["Trahison de Xal’atath"] = {
461852,
},
["Marché de Xal’atath"] = {
461870,
},
["[DNT] Summon Ooze"] = {
461871,
},
["Transfusion suintante"] = {
461876,
},
["Éclair de feu !"] = {
461883,
461912,
},
["Occuper la baliste"] = {
461887,
},
["Pétrification !"] = {
461897,
1286180,
},
["Forger un pacte"] = {
461898,
},
["Credit Validation [DNT]"] = {
461901,
462651,
},
["[DNT]Xal'atath Timer Failed"] = {
461909,
},
["Demande de carreau caustique"] = {
461915,
},
["Marché de Xal’atath : Sublimation"] = {
461916,
461918,
461930,
461935,
461936,
1272893,
},
["[DNT]Xal'Atath Dissolve In"] = {
461952,
461987,
},
["Demande de carreau éclat de givre"] = {
461954,
},
["Demande de carreau barbelé"] = {
461955,
},
["Carreau caustique"] = {
461963,
461964,
462002,
462024,
471178,
},
["[DNT] 11.0 Raid - Sound Squisher"] = {
461965,
471295,
},
["Déguisement adéquat"] = {
461967,
},
["Annuler Disparition + apparition (jusqu’à annulation)"] = {
461969,
},
["[DNT]Xal'Atath Dissolve Out"] = {
461979,
461988,
},
["Contrat de bataillon"] = {
461991,
},
["[DNT] Hardhead Mole Defeated Cosmetic"] = {
461995,
},
["[DNT][DNT] You've Got Mail Aura"] = {
461996,
},
["[DNT][DNT] Detect You've Got Mail Aura"] = {
461997,
},
["[DNT] Jetpack Flames"] = {
462000,
},
["Étincelle des héritages"] = {
462005,
},
["Carreau éclat de givre"] = {
462006,
462016,
462025,
471179,
},
["[DNT][DNT] Remove Mail Aura"] = {
462013,
},
["Carreau barbelé"] = {
462017,
462018,
462026,
471180,
},
["(DNT) Weaken Enemy Spell Override"] = {
462019,
},
["Murmure d’Azj-Kahet"] = {
462028,
462029,
},
["Piège implosif"] = {
462031,
462032,
462033,
},
["Donjon"] = {
462046,
1242420,
},
["Cosmetic Zaps [DNT]"] = {
462047,
},
["Galet de sombreflux"] = {
462051,
462060,
},
["Caillou heureux"] = {
462052,
},
["Kill Credit: Queen Ansurek"] = {
462054,
},
["Bougie solétincelle"] = {
462056,
462057,
},
["Chevalier/chevalière de la mort Sang"] = {
462061,
1256916,
},
["Chevalier/chevalière de la mort"] = {
462062,
},
["Chevalier/chevalière de la mort Givre"] = {
462063,
1256915,
},
["Chevalier/chevalière de la mort Impie"] = {
462064,
1256918,
},
["Chasseur/chasseuse de démons"] = {
462065,
},
["Chasseur/chasseuse de démons Dévastation"] = {
462066,
1256955,
},
["Chasseur/chasseuse de démons Vengeance"] = {
462067,
1256959,
},
["Druide/druidesse Équilibre"] = {
462068,
1256996,
},
["Druide/druidesse"] = {
462069,
},
["Druide/druidesse Farouche"] = {
462070,
1256992,
},
["Druide/druidesse Gardien"] = {
462071,
1256993,
},
["Druidesse Restauration"] = {
462073,
},
["Évocateur/évocatrice Augmentation"] = {
462074,
1256942,
},
["Évocateur/évocatrice"] = {
462075,
},
["Évocateur/évocatrice Dévastation"] = {
462076,
1256943,
1286123,
},
["Évocateur/évocatrice Préservation"] = {
462078,
1256944,
},
["Chasseur/chasseuse Maîtrise des bêtes"] = {
462079,
1256939,
},
["Chasseur/chasseuse"] = {
462080,
},
["Chasseur/chasseuse Précision"] = {
462081,
1256940,
},
["Chasseur/chasseuse Survie"] = {
462082,
1256941,
},
["Moine/moniale Maître brasseur"] = {
462087,
1256978,
},
["Moine/moniale"] = {
462088,
},
["Moine/moniale Tisse-brume"] = {
462090,
},
["Moine/moniale Marche-vent"] = {
462091,
1222923,
},
["Paladin/Paladine"] = {
462092,
},
["Paladin/Paladine Sacré"] = {
462093,
1258016,
},
["Paladin/Paladine Protection"] = {
462095,
1256936,
1305063,
},
["Paladin/Paladine Vindicte"] = {
462096,
1258011,
},
["Prêtre/prêtresse"] = {
462097,
},
["Prêtre/prêtresse Discipline"] = {
462098,
1256903,
},
["Prêtre/prêtresse Sacré"] = {
462099,
1238052,
},
["Prêtre/prêtresse Ombre"] = {
462101,
1256905,
},
["Voleur/voleuse Assassinat"] = {
462102,
1256950,
},
["Voleur/Voleuse"] = {
462103,
},
["Voleur/Voleuse Hors-la-loi"] = {
462104,
1256947,
},
["Voleur/Voleuse Finesse"] = {
462105,
1256946,
},
["Chaman/chamane"] = {
462106,
},
["Chaman/chamane Élémentaire."] = {
462107,
},
["Chaman/chamane Amélioration"] = {
462108,
1214207,
},
["Chaman/chamane Restauration"] = {
462110,
1256945,
},
["Guerrier/guerrière Armes"] = {
462115,
1256919,
},
["Guerrier/guerrière"] = {
462116,
},
["Guerrier/guerrière Fureur"] = {
462117,
1257520,
},
["Guerrier/guerrière Protection"] = {
462119,
1256935,
1258163,
},
["Bougie brûlinsecte"] = {
462120,
462124,
},
["Culture de champifleurs bouillonnants"] = {
462121,
},
["Poudre de pétale"] = {
462122,
},
["Lumière étouffée"] = {
462129,
},
["Canalisation de l’agenouillement"] = {
462133,
},
["Carte de reconnaissance des îles aux Dragons"] = {
462136,
},
["Couperet (Achèvement)"] = {
462140,
462239,
462240,
},
["Appât à lampyrides"] = {
462145,
},
["Affiner le déplacement"] = {
462152,
},
["Utilisation de pierre de soins"] = {
462156,
},
["Grant Healthstone [DNT]"] = {
462157,
},
["Visage effroyable"] = {
462158,
462159,
},
["Caillou boueux"] = {
462169,
},
["Invocation consacrée"] = {
462170,
},
["[DNT] Cover Summon Ordained"] = {
462171,
},
["Meilleur ami"] = {
462172,
462173,
},
["Milkshake éboulement"] = {
462176,
},
["Spécial sushi copieux"] = {
462211,
},
["Festin du Jour divin copieux"] = {
462212,
},
["Festin de la Mascarade de minuit copieux"] = {
462213,
},
["Ombreflamme flamboyante"] = {
462216,
462219,
462220,
},
["[DNT][DNT] Happy Face Aura"] = {
462217,
},
["[DNT][DNT] Detect Happy Face Aura"] = {
462218,
},
["Bave corrosive"] = {
462231,
462232,
462233,
1240565,
1240566,
1240567,
},
["Éviscération (Achèvement)"] = {
462241,
462242,
462243,
462244,
462247,
462248,
},
["Décharge de sang"] = {
462267,
463897,
464604,
464605,
464610,
464612,
464615,
464616,
},
["Transport de carreau caustique"] = {
462269,
},
["Transport de carreau éclat de givre"] = {
462270,
},
["Transport de carreau barbelé"] = {
462271,
},
["[DNT] Gun"] = {
462284,
},
["Corpse Phase Viewer Aura [DNT]"] = {
462288,
},
["Corpse Phase Enabler Aura [DNT]"] = {
462290,
},
["[DNT][DNT] Needs Information Aura"] = {
462291,
},
["[DNT][DNT] Detect Needs Information Aura"] = {
462292,
},
["Trigger Phase Trap"] = {
462296,
462297,
462298,
462304,
},
["Image miroir de Kalecgos"] = {
462300,
},
["[DNT]Place Retainer - Dog"] = {
462301,
},
["[DNT][DNT] 95.0 - Housing - Summon Dog Aura (RPS)"] = {
462303,
},
["L’Invisible"] = {
462306,
},
["Recherche de personnes en vie"] = {
462313,
},
["Arachnophobia Confirmation [DNT]"] = {
462315,
},
["Cristallisation ignée"] = {
462320,
462326,
462328,
462329,
462330,
},
["Petit flux"] = {
462336,
},
["Petit reflux"] = {
462338,
},
["[DNT] Finale Client Scene - will watch cutscene kill credit"] = {
462339,
},
["Diadème de Cyrcé"] = {
462342,
468666,
1215495,
1281243,
},
["Ambush! (DNT)"] = {
462343,
},
["Magma vivant"] = {
462346,
462348,
469762,
469764,
},
["Bombe à chaîne"] = {
462347,
462436,
462437,
462451,
},
["Octroi de chaudron cristalforgé"] = {
462350,
},
["Magma écumant"] = {
462351,
462352,
},
["Résistance élémentaire"] = {
462368,
462568,
},
["Piège phasique"] = {
462382,
1246577,
1246724,
},
["Rattrapage de parure nérub’ar"] = {
462389,
462390,
},
["[DNT] Kill Credit - Progress Bar"] = {
462406,
464959,
465103,
465257,
},
["Potion de maîtrise du rat"] = {
462407,
},
["Runes antiques"] = {
462413,
462414,
462417,
},
["[DNT] Thoughtful Pursuits - Give Crystal Ocular Lenses"] = {
462420,
},
["[DNT]Q01 Proxy Convo"] = {
462421,
},
["[DNT]Q01 Accept Convo & Event Push"] = {
462427,
},
["[DNT] Gain Renown Rank"] = {
462431,
},
["Seahorn Credit [DNT]"] = {
462432,
462433,
},
["Premier Ascendant"] = {
462440,
},
["Coffre de fournitures des Soutaillons"] = {
462442,
},
["Prééminence"] = {
462443,
},
["[DNT] Cancel Prismatic Codex"] = {
462444,
},
["[DNT] Thoughtful Pursuits - Give Thought Calculating Apparatus"] = {
462446,
},
["[DNT]Despawn self"] = {
462447,
},
["[DNT] Thoughtful Pursuits - Give Downy Helmet Liner"] = {
462448,
},
["RestartQuest [DNT]"] = {
462452,
},
["Protection réactive"] = {
462454,
462477,
462479,
},
["[DNT] Earthen Metal Bar Cosmetic Aura"] = {
462456,
},
["[DNT]Q04 Copters Destroyed"] = {
462458,
},
["Entrepreneur, SA"] = {
462465,
464720,
},
["[DNT] General - Level 5 Unlock"] = {
462466,
},
["[DNT] General - Level 6 Unlock"] = {
462468,
},
["[DNT] General - Level 7 Unlock"] = {
462470,
},
["[DNT] General - Level 8 Unlock"] = {
462471,
},
["[DNT] Vizier - Level 5 Unlock"] = {
462473,
},
["[DNT] Vizier - Level 6 Unlock"] = {
462474,
},
["[DNT] Vizier - Level 7 Unlock"] = {
462475,
},
["[DNT] Vizier - Level 8 Unlock"] = {
462476,
},
["Benatauk Zone [DNT]"] = {
462483,
},
["Nerubian Flyers Scene Static (DNT)"] = {
462487,
},
["[DNT] Weaver - Level 5 Unlock"] = {
462490,
},
["[DNT] Weaver - Level 6 Unlock"] = {
462491,
},
["[DNT] Weaver - Level 7 Unlock"] = {
462492,
},
["[DNT] Weaver - Level 8 Unlock"] = {
462493,
},
["[DNT] Ready to Interact"] = {
462496,
},
["Cadeau de rubis"] = {
462499,
},
["Énergie de fer imprégnée"] = {
462500,
},
["[DNT] Summon Inventor"] = {
462502,
},
["[DNT] Maintain Summon Inventor"] = {
462503,
},
["[DNT] Cancel Summon Inventor"] = {
462507,
},
["Prière sombre"] = {
462508,
462510,
462511,
462640,
462663,
464291,
472235,
},
["[DNT][DNT] Hearts"] = {
462512,
},
["Hurlement de la meute"] = {
462515,
},
["Cancel Rats Transform [DNT]"] = {
462524,
},
["Citrine de reine guerrière rugissante"] = {
462526,
462964,
469397,
},
["Citrine de léviathan des fonds marins"] = {
462527,
462963,
468990,
},
["Citrine de barreuse légendaire"] = {
462528,
462962,
},
["Citrine bénie de marinière"] = {
462530,
462960,
},
["Citrine bardique de vieux loup"] = {
462531,
462959,
},
["Citrine de collecte des eaux"] = {
462532,
462958,
468422,
},
["Citrine runique de chantelevent"] = {
462534,
465963,
},
["Citrine runique des grands fonds"] = {
462535,
465962,
},
["Citrine runique de porte-tempête"] = {
462536,
465961,
},
["Citrine de surveillance sous-marine"] = {
462538,
462953,
},
["Citrine vogue-bourrasque"] = {
462539,
462952,
},
["Citrine crépitante de sire-tonnerre"] = {
462540,
462951,
},
["Rupture cosmique"] = {
462541,
462552,
462554,
462558,
462562,
462578,
462579,
},
["Aucune disparition de combat"] = {
462544,
},
["[DNT] Can Start Q05 Conversation"] = {
462550,
},
["Carreaux caustiques"] = {
462551,
},
["[DNT] Start Q05 Conversation"] = {
462557,
},
["11.1 - LS03 - Ping Humphrey for Rat Transform Conv [DNT]"] = {
462559,
},
["Retombées cosmiques"] = {
462564,
462566,
462567,
},
["[DNT] High Hollows NPC Convo Proximity"] = {
462571,
},
["Portail vers les hautes-terres du Crépuscule"] = {
462573,
1244524,
},
["11.1 - LS03 - Ping Alley Rat for Gossip Response [DNT]"] = {
462574,
},
["[DNT]Q06 Proxy Convo"] = {
462575,
},
["Lunettes d’arachnophile"] = {
462576,
},
["Eau blanche"] = {
462587,
},
["Échelle : 80 %"] = {
462591,
},
["Échelle : 60 %"] = {
462592,
},
["Pré-expert Minelor"] = {
462595,
},
["[DNT] In RP Combat"] = {
462597,
},
["Breakable WA2HIdle"] = {
462601,
},
["Échelle : 20 %"] = {
462602,
},
["[DNT] Arena Leash Trigger"] = {
462604,
},
["11.1 - LS03 - Ping Objective Rat for Quest Complete [DNT]"] = {
462606,
},
["Carreaux barbelés"] = {
462607,
},
["Carreaux éclat de givre"] = {
462608,
},
["[DNT] Generic Dummy: Show Quest Item in Quest Frame"] = {
462610,
471084,
},
["Par ici, petit poisson !"] = {
462612,
},
["Chargement de baliste possible"] = {
462613,
},
["Signal Flare Cosmetic"] = {
462616,
},
["Tomber dans les pommes"] = {
462617,
},
["Portail vers Lune-d’Argent"] = {
462618,
1234255,
1258128,
1262778,
1278017,
1286187,
},
["Libératiooon !"] = {
462624,
},
["Accéder au portail"] = {
462625,
462731,
},
["Reduce Size - Cosmetic - Kevin Is Hungry"] = {
462626,
},
["JdR Bulle de dialogue de Moira (MMD)"] = {
462629,
},
["Hot dog en brochette"] = {
462641,
},
["Enveloppe de ténèbres"] = {
462642,
462646,
},
["[DNT] Arena Leash Cosmetics"] = {
462645,
},
["[DNT] Dummy Cosmetic Aura (KGR)"] = {
462648,
471261,
},
["[DNT]Despawn Explosion"] = {
462669,
},
["Marché de Xal’atath : Lié par le Vide"] = {
462670,
462671,
462828,
463409,
463410,
1263417,
1263419,
1263422,
},
["Attrape-cire"] = {
462672,
462676,
},
["Aqua Beam [DNT]"] = {
462680,
},
["Cristal de l’oubli"] = {
462681,
463693,
463703,
463704,
463705,
463770,
464002,
465532,
474316,
474324,
},
["Hé, P’tite mèche !"] = {
462682,
462683,
},
["Disoriented (DNT)"] = {
462688,
},
["Explosion spontanée"] = {
462690,
462706,
},
["Communion avec Azeroth"] = {
462694,
462702,
463302,
},
["[DNT] Applying Honey Salve - Sound"] = {
462703,
},
["Extinction de P’tite mèche"] = {
462705,
},
["Riche filon de cire"] = {
462732,
462738,
462749,
462751,
},
["P’tite mèche"] = {
462733,
},
["Frappes imprégnées de Sang"] = {
462735,
},
["Blessure de Sang noir"] = {
462737,
},
["(DNT) Complete Objectives, Clear Portals"] = {
462740,
},
["Protection du frappe-tonnerre"] = {
462742,
462757,
462760,
},
["Nuée de Skardyns"] = {
462743,
},
["Alice Grillspark Name [DNT]"] = {
462745,
},
["Fréquence furieuse"] = {
462747,
},
["Pierre et rocher"] = {
462756,
462809,
462924,
},
["Froid cryogénique"] = {
462762,
1258862,
},
["Tempête de neige arctique"] = {
462764,
462765,
462767,
},
["JdR Bulle de dialogue de Moira (MMC)"] = {
462766,
},
["Épreuve de la Lumière ardente"] = {
462768,
462783,
},
["JdR Bulle de dialogue de Magni (MDH)"] = {
462769,
},
["Rayon d’inspection"] = {
462770,
462771,
462776,
},
["Tourelle de défense défaillante"] = {
462772,
462782,
462786,
462794,
462795,
},
["Note Read Credit"] = {
462773,
},
["Lecture…"] = {
462774,
},
["Targeting Trigger (DNT)"] = {
462775,
462777,
462789,
1232063,
},
["Air ascendant"] = {
462791,
},
["Imprégnations améliorées"] = {
462796,
},
["Send Event (DNT)"] = {
462798,
1236997,
1240346,
},
["Dissipation de Métamorphose"] = {
462801,
},
["Create Kaja Can [DNT]"] = {
462805,
},
["Suprématie du vizir"] = {
462806,
},
["Prouesse de la Tisserande"] = {
462810,
},
["[DNT] Quiet Suicide"] = {
462812,
1232041,
},
["[DNT] Player Detection"] = {
462819,
1217757,
},
["Rempart du général"] = {
462821,
462823,
},
["Breakable WAGuardStand 02"] = {
462825,
},
["0.x.x - Quest - Template - Uproot Interact (Copy Me) [DNT]"] = {
462829,
},
["Bricolage"] = {
462835,
464961,
464963,
1250967,
1251644,
1323439,
},
["Bouclier du seigneur du Feu"] = {
462836,
},
["Cosmetic - WABound02 (With Shackles) Breakable"] = {
462837,
},
["Fusion des éléments"] = {
462840,
},
["Barrière de la mère des couvées"] = {
462842,
},
["Rempart du roi-liche"] = {
462849,
},
["Fureur-du-ciel"] = {
462854,
465660,
465661,
},
["Tir au pot"] = {
462859,
},
["Unité élémentaire"] = {
462866,
},
["Éléments éternels"] = {
462867,
},
["Coffres de la reine"] = {
462874,
},
["Abandon Titan Contaiment [DNT]"] = {
462876,
},
["Invocation de Crog le beau gosse"] = {
462878,
},
["Crog le beau gosse"] = {
462880,
},
["Enchevêtrement arcanique"] = {
462884,
},
["Cemetery Override (DNT)"] = {
462886,
},
["[DNT] Arcane Dome"] = {
462888,
1273122,
},
["[DNT] Idol Active But Mounted"] = {
462889,
},
["Création de fief : arme prodigieuse, Alliance"] = {
462919,
},
["Création de fief : arme prodigieuse, Horde"] = {
462920,
},
["[DNT] Medpack"] = {
462930,
},
["Lancer un kit médical"] = {
462931,
},
["Entretien de routine"] = {
462936,
462938,
},
["Gizmo le Pur"] = {
462942,
},
["[DNT] Area Triggers"] = {
462945,
1267071,
},
["[DNT] Run Detection"] = {
462946,
},
["Rejeton de Bael’Gar"] = {
462966,
462967,
},
["Cœur en fusion"] = {
462968,
463115,
463130,
463149,
},
["Frappe géante"] = {
462974,
466824,
},
["Élémentaire de tempête primordial inférieur"] = {
462990,
},
["Élémentaire de feu primordial inférieur"] = {
462991,
},
["Élémentaire de feu inférieur"] = {
462992,
},
["Élémentaire de tempête inférieur"] = {
462993,
},
["Infusion de Sang noir"] = {
462998,
},
["Filon mère de cire"] = {
463015,
463016,
463017,
463018,
463019,
463020,
463023,
},
["Vous avez déjà obtenu la récompense normale"] = {
463021,
},
["Grrloc gigantesque"] = {
463025,
},
["Kill Credit to Party [DNT]"] = {
463046,
},
["Kill Credit to Self [DNT]"] = {
463047,
},
["Heurtoir rugissant"] = {
463052,
},
["Grenade éclat-d’acier"] = {
463055,
},
["Ricanement sanguinaire"] = {
463058,
463061,
464996,
},
["Renforcement entropique"] = {
463062,
},
["Loyauté"] = {
463070,
},
["[DNT] You've done it now"] = {
463072,
},
["Granules de l’Âme-monde"] = {
463076,
463089,
},
["Parrlok"] = {
463079,
},
["[DNT] Form Bounds Trigger"] = {
463091,
},
["[DNT] Applying Elemental Salve - Sound"] = {
463097,
},
["[DNT] Find Friend"] = {
463106,
463107,
},
["File d’attente d’incantation : Relique d’Uldum"] = {
463114,
},
["Tempête de flamme-froide"] = {
463133,
},
["Meadery Transition [DNT]"] = {
463147,
},
["Guimauve"] = {
463148,
},
["File d’attente d’incantation : Œuf épique de Brann"] = {
463151,
},
["Longe claquante"] = {
463153,
},
["Excavation kaheti"] = {
463166,
},
["Dynamite EV-Lan III"] = {
463169,
469796,
},
["Mana Bomb Channel - Scroll  (DNT)"] = {
463172,
},
["[DNT] Artifact Fragments Found"] = {
463174,
},
["Saut de cerf"] = {
463176,
},
["(DNT) Mana Bomb Puzzle Solved"] = {
463180,
},
["Bombardement de masse"] = {
463184,
463185,
},
["[DNT] Attempt Dig"] = {
463187,
},
["[DNT] See"] = {
463188,
},
["[DNT] Dig"] = {
463189,
},
["File d’attente d’incantation : Huile d’arme antique"] = {
463197,
},
["Protecteur des brumes"] = {
463208,
},
["Max A fx Test - Defile"] = {
463211,
},
["Butin du corps expéditionnaire"] = {
463212,
463213,
},
["Bris de carapace"] = {
463216,
463222,
},
["Entaille d’anima"] = {
463217,
},
["Porte du vent"] = {
463225,
},
["Abandon Vehicle and Return [DNT]"] = {
463226,
},
["File d’attente d’incantation : Harnais de combat de Gryphadin"] = {
463234,
},
["(DNT) Kill credit: Artifacts Destroyed"] = {
463235,
},
["Gardien de brume"] = {
463236,
463256,
463257,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Player Detected - INSIDE BAY 2. PING BACK TO VEHICLE"] = {
463237,
},
["Inside Bay - Teleport and Screen Effect [DNT]"] = {
463238,
},
["Inside Bay - Teleport to Pipe 1 [DNT]"] = {
463239,
},
["Technique majeure CDR"] = {
463240,
463241,
},
["Extrêmabot 9000"] = {
463242,
},
["Poussée de vapeur"] = {
463243,
463246,
},
["Tranquillabot 9000"] = {
463251,
},
["Aider Orweyna"] = {
463259,
463260,
463279,
463280,
463281,
463282,
463283,
463284,
463421,
1219529,
},
["Play Video [DNT]"] = {
463263,
474079,
},
["[DNT] Reward Credit: Wave 5"] = {
463264,
},
["[DNT] Reward Credit: Wave 10"] = {
463266,
},
["[DNT] Reward Credit: Wave 15"] = {
463267,
},
["[DNT] Reward Credit: Wave 20"] = {
463268,
},
["Déblocage des pactes"] = {
463271,
},
["Nature Cosmetic [DNT]"] = {
463277,
},
["[DNT] Terrors of Old Bronze Shader"] = {
463286,
},
["[DNT] Pre-Event Cosmetic Visuals (Boss)"] = {
463287,
},
["[DNT] Kel'Thuzad Spawn In"] = {
463288,
},
["[DNT] Chromie Cast Cosmetic"] = {
463289,
},
["[DNT] No Fall Damage"] = {
463290,
1237185,
},
["[DNT] Collect Projection"] = {
463291,
463292,
},
["[DNT] Player Choice"] = {
463296,
1225212,
},
["[DNT] Complete Quest"] = {
463305,
463306,
463309,
},
["[DNT] Weave-Rat Cache Complete"] = {
463314,
},
["Shutdown Personal Phase"] = {
463319,
},
["Orweyna Roots Spell Maintain [DNT]"] = {
463321,
463337,
},
["[DNT] Grant Talent"] = {
463326,
},
["Vitalité douteuse"] = {
463329,
},
["Rituel d’Orweyna"] = {
463333,
463340,
},
["Technique : Cocon tissé"] = {
463343,
},
["Rumeurs de la ville"] = {
463344,
463372,
463385,
},
["Phéromones : Haut-Creux"] = {
463345,
463386,
},
["Trésors : caches de tisse-rats"] = {
463346,
},
["[DNT]Cancel Orweyna Summon Aura"] = {
463347,
},
["La demande de la Tisserande"] = {
463348,
},
["La notoriété a du bon"] = {
463349,
463378,
463390,
},
["Objectif IA trouvé"] = {
463350,
},
["Bonus du monde : prodige de la Tisserande"] = {
463354,
},
["L’héritage de la Tisserande"] = {
463355,
},
["Monture : rampe-fonds de la veuve"] = {
463358,
},
["Titre : chante-soie"] = {
463359,
},
["Fil tranché de maître-espion"] = {
463360,
463493,
},
["Bonus du monde : tutelle de la Tisserande"] = {
463361,
},
["[DNT] Create Trait Config"] = {
463363,
463566,
463567,
1278802,
1279717,
1279726,
1284177,
1291789,
},
["Potion d’émotions intenses"] = {
463364,
},
["Potion de vérité"] = {
463368,
},
["Rasha’nan"] = {
463369,
463398,
},
["Test de marqueur"] = {
463370,
},
["Technique : munition lourde"] = {
463371,
},
["Phéromones : les Écheveaux"] = {
463374,
},
["Trésors : mémorials oubliés."] = {
463375,
},
["L’ordre du général"] = {
463376,
},
["Bonus du monde : phalange du général"] = {
463377,
},
["Bonus du monde : rempart du général"] = {
463379,
},
["Conviction du général"] = {
463380,
},
["Monture : rampe-fonds hérité"] = {
463381,
},
["Titre : anub"] = {
463382,
},
["Fil tranché de seigneur des cryptes"] = {
463383,
463497,
},
["Technique : Décoction instable"] = {
463384,
},
["Trésor : excavations kahetis"] = {
463387,
},
["La supplique du vizir"] = {
463388,
},
["Bonus du monde : jugeote du vizir"] = {
463389,
},
["Bonus du monde : suprématie du vizir"] = {
463391,
},
["La détermination du vizir"] = {
463392,
},
["Monture : rampe-fonds de la cour royale"] = {
463393,
},
["Titre : la main du vizir"] = {
463394,
},
["Fil tranché d’exécution"] = {
463395,
463498,
},
["[DNT] Zone Aura: Data Clean Up"] = {
463401,
468567,
1217006,
},
["Réanimateur de rochers"] = {
463405,
463623,
463947,
474679,
1216891,
1216896,
},
["Cosmetic - Teleport - Bomb (Bigger)"] = {
463411,
},
["Globules givrés"] = {
463418,
463419,
463420,
},
["Vilain singe"] = {
463427,
463431,
464124,
},
["Enveloppe de Ténèbres"] = {
463441,
463443,
},
["[DNT] Confirmation"] = {
463450,
463451,
463452,
463453,
463454,
},
["Enrage Countdown Hidden Aura [DNT]"] = {
463456,
},
["11.1 - LS03 - Ping Alice the Rat for Non Rat Gossip Response [DNT]"] = {
463458,
},
["Apogée d’entropie"] = {
463459,
},
["Has Aura 01 - Crystal (DNT)"] = {
463460,
},
["Vulnérabilité entropique"] = {
463461,
},
["Cancel Aura - 01 - Crystals (DNT)"] = {
463463,
},
["Vulnérabilité sismique"] = {
463464,
},
["[DNT] Flag quest"] = {
463467,
},
["[DNT] Fog Cave Teleport Safety"] = {
463468,
},
["Invocation de geyser de flammes"] = {
463470,
463486,
463515,
},
["Flamboiement mourant"] = {
463472,
},
["[DNT] Dodge"] = {
463474,
},
["Has Aura 02 - Necklace (DNT)"] = {
463476,
},
["[DNT][DNT] Remove Beans from Inventory"] = {
463477,
},
["Has Aura 03 - Notes (DNT)"] = {
463478,
},
["Cancel Aura - 02 - Necklace (DNT)"] = {
463479,
},
["Cancel Aura - 03 - Notes (DNT)"] = {
463480,
},
["Pierre de foyer de fil notoire"] = {
463481,
},
["Chapeau de marin commémoratif"] = {
463483,
},
["[DNT] Gray Exclamation"] = {
463485,
},
["Cancel Aura - All Props (DNT)"] = {
463494,
},
["Vent brûlant"] = {
463495,
463501,
463505,
463644,
463977,
},
["Seuil de vision"] = {
463508,
},
["Table de profession de repaire de la Tisserande"] = {
463509,
463510,
},
["[DNT] Button"] = {
463511,
},
["Carte de rumeur"] = {
463513,
},
["Lot de cartes de rumeurs"] = {
463514,
},
["Carte au trésor de pacte"] = {
463516,
},
["Lot de cartes au trésor"] = {
463517,
},
["[DNT] Flavor - Holding Ingot"] = {
463521,
},
["Bénédiction prismatique"] = {
463525,
},
["Bénédiction de rubis"] = {
463526,
463528,
},
["[DNT] Earthen Pitchfork Shoveling"] = {
463527,
},
["[DNT] Flavor - Holding Gem"] = {
463530,
},
["Flex! [DNT]"] = {
463532,
},
["Gonflette !"] = {
463533,
},
["Bénédiction d’obsidienne"] = {
463534,
},
["[DNT] Inspect Gem"] = {
463535,
},
["[DNT] Incorrect"] = {
463538,
463727,
},
["[DNT] Alarm Visual"] = {
463540,
},
["Bénédiction d’émeraude"] = {
463541,
463542,
},
["[DNT]Kordac Energy"] = {
463544,
},
["Bénédiction d’azur"] = {
463545,
},
["Interférence arcanique"] = {
463547,
},
["1"] = {
463549,
463551,
},
["<DNT> Flag Tracking Quest"] = {
463559,
1243964,
1277864,
1277865,
1277866,
1277867,
},
["Bulles d’air"] = {
463563,
463565,
},
["[DNT] Update Name"] = {
463575,
},
["Afficher la barre d’expérience"] = {
463583,
},
["Health Balancer [DNT]"] = {
463601,
},
["Poison coalescent"] = {
463602,
463603,
},
["[DNT] UI Dummy Spell"] = {
463614,
},
["Café"] = {
463616,
},
["Le trésor de la Tisserande"] = {
463619,
},
["Invocation de cailloux sans repos"] = {
463630,
},
["Delete Items (DNT)"] = {
463635,
463636,
},
["Immunité à la vapeur"] = {
463637,
},
["Réanimation élémentaire"] = {
463642,
},
["Démolir cette statue ridicule"] = {
463646,
1213781,
1224128,
},
["Void Stealth [DNT]"] = {
463647,
},
["Statue Kill Credit [DNT]"] = {
463648,
},
["Dummy Ping - Current Target [DNT]"] = {
463650,
1217465,
},
["AICast - Current Target [DNT]"] = {
463651,
1217466,
},
["[DNT] Coward Trigger"] = {
463653,
},
["Summon Hot Air Balloon [DNT]"] = {
463654,
1217467,
},
["Summon Aysa [DNT]"] = {
463655,
1217488,
},
["[DNT] Flag"] = {
463656,
464263,
464264,
464265,
464266,
1269781,
1282290,
1302814,
1302828,
1302855,
},
["[DNT] Unflag"] = {
463657,
1218065,
},
["Sous surveillance"] = {
463658,
1284144,
},
["Le trésor du général"] = {
463659,
},
["Reverse Cast Ride Vehicle, Seat 2 [DNT]"] = {
463660,
1217471,
},
["[DNT]Affix Version Picker"] = {
463662,
},
["[DNT] Silithus Skybox"] = {
463666,
},
["Le trésor du vizir"] = {
463668,
},
["Play Conversation (DNT)"] = {
463671,
},
["Saisir une séquence"] = {
463672,
470840,
470841,
},
["Démolition !"] = {
463675,
},
["[DNT]Enemy Targeter"] = {
463687,
},
["Vehicle Ride - Dummy Ping [DNT]"] = {
463688,
1217468,
},
["Vehicle Ride - Teleport [DNT]"] = {
463689,
1217492,
},
["[DNT]Orb Summoner"] = {
463690,
},
["Détection de mine : apparition"] = {
463696,
},
["[DNT] Treasure Found"] = {
463702,
},
["2"] = {
463707,
463716,
},
["3"] = {
463708,
463717,
},
["4"] = {
463709,
463718,
},
["5"] = {
463710,
463719,
},
["6"] = {
463711,
463720,
},
["7"] = {
463712,
463721,
},
["8"] = {
463713,
463722,
},
["9"] = {
463714,
463723,
},
["[DNT] Kill Drone"] = {
463729,
},
["Coagulation sanguine"] = {
463730,
},
["(DNT) Jaina Summons Boats"] = {
463735,
},
["[DNT] RP Chat Bubble on Moira"] = {
463739,
},
["Provocation !"] = {
463742,
},
["Reverse Cast Ride Vehicle, Seat 3 [DNT]"] = {
463744,
1217472,
},
["Reverse Cast Ride Vehicle, Seat 4 [DNT]"] = {
463745,
1217477,
},
["[DNT] Profession Table"] = {
463747,
463783,
463788,
463791,
463792,
463793,
463794,
463795,
},
["Lunettes étoilées"] = {
463749,
},
["[DNT] NPC Cast Cosmetic - Transform"] = {
463751,
},
["Shrink Spark Missile Cover Targeting (DNT)"] = {
463759,
},
["Shrink Spark Missile Periodic Trigger (DNT)"] = {
463761,
},
["Accept Gazlowe Quests [DNT]"] = {
463763,
},
["Turn In Both Bilgewater Quests [DNT]"] = {
463764,
},
["Police des Cadres"] = {
463769,
463899,
},
["Marché de Xal’atath : oubli"] = {
463774,
463927,
463928,
472287,
472288,
472300,
},
["Skiffrider Knockback Area [DNT]"] = {
463776,
},
["Frappe foudroyante"] = {
463798,
466178,
1217918,
1217933,
},
["(DNT) Spanner Carry Credit"] = {
463801,
},
["(DNT) Hold Down Ray Gun"] = {
463802,
},
["Invocation de pierres sans repos"] = {
463807,
},
["Arms Execute FX Test"] = {
463814,
463815,
},
["Fury Execute FX Test"] = {
463816,
463818,
},
["Fury Execute Off-Hand FX Test"] = {
463817,
},
["Flaque de produits chimiques"] = {
463831,
464473,
464489,
},
["Salve de baril du tonnerre"] = {
463840,
463900,
463909,
463910,
463912,
463913,
466224,
474322,
},
["Attraction fatale"] = {
463847,
463848,
463849,
464609,
},
["Emballement de golem"] = {
463852,
463853,
},
["Bird Scanning [DNT]"] = {
463857,
},
["Summon Chen [DNT]"] = {
463862,
1217489,
},
["Summon Li Li [DNT]"] = {
463863,
1217490,
},
["[DNT] Construct Table"] = {
463878,
},
["[DNT] Numbers"] = {
463879,
},
["Transporte de la kaja’mite"] = {
463880,
},
["Prendre le pistolet à rayons"] = {
463882,
},
["[DNT] Anima Echo"] = {
463885,
},
["Plafond branlant"] = {
463891,
},
["Étincelle détraquée"] = {
463894,
464531,
},
["[DNT] RTC + Teleport"] = {
463902,
},
["[DNT] Summon Maru"] = {
463915,
},
["[DNT] Maintain Summon: Maru"] = {
463916,
},
["Ping Release [DNT]"] = {
463917,
465974,
},
["Électricité rémanente"] = {
463919,
463925,
473991,
},
["Generic - Scale NPC by 50%"] = {
463920,
},
["Generic - Scale NPC by 20%"] = {
463921,
},
["Test de la foreuse"] = {
463922,
},
["Choisir une campagne des chroniques"] = {
463923,
},
["[DNT] Quest Start"] = {
463924,
469904,
469905,
469906,
469907,
469908,
469909,
469910,
469911,
469912,
469913,
469914,
},
["Lancer la campagne des chroniques de Xal’atath"] = {
463926,
463932,
467482,
467493,
472434,
472435,
1214051,
1285470,
1285737,
1285749,
1285850,
},
["Retourner voir Chromie"] = {
463934,
463935,
463937,
463938,
472149,
},
["Phéromones agiles de Croquette"] = {
463940,
463954,
},
["[DNT] Teleport to Tirisfal"] = {
463941,
473061,
},
["Chroniques"] = {
463943,
467444,
467445,
1216497,
},
["Libérer la vapeur"] = {
463949,
},
["Rétrécissement partiel"] = {
463950,
},
["[DNT] Orweyna Transform to Bat"] = {
463953,
},
["Globule de feu"] = {
463956,
463974,
},
["Boss Emote [DNT]"] = {
463959,
463982,
463985,
463986,
464491,
1213861,
1222935,
1225628,
1225866,
1233031,
1237845,
1250560,
1269332,
1271236,
1271262,
},
["Hot Dog! [DNT]"] = {
463962,
},
["Periodic Emotes [DNT]"] = {
463963,
463964,
},
["[DNT] Orweyna Transform to Normal"] = {
463969,
},
["Bouh"] = {
463976,
463978,
463979,
},
["[DNT] Teleport to Nyalotha"] = {
463980,
473065,
},
["Répondre à l’appel"] = {
463984,
1232933,
1290448,
},
["Pleur"] = {
463987,
463989,
463991,
},
["[DNT] Scenario - On Added"] = {
463990,
},
["Déni distribué"] = {
463992,
464030,
},
["Check for Player Distance (DNT)"] = {
463998,
},
["Trigger Play Scene Delay [DNT]"] = {
464017,
1225409,
1305915,
},
["Proc Test (DNT)"] = {
464026,
},
["Observation des O.I.S.E.A.U."] = {
464032,
464039,
},
["Fungal Footpads (DNT)"] = {
464033,
},
["Analyse en cours"] = {
464034,
464042,
},
["Temps fragmenté"] = {
464041,
464115,
},
["Sort de fin de Ce qu’il y a de plus beau"] = {
464045,
},
["Goblin Crate Hold [DNT]"] = {
464048,
},
["Delayed Convo [DNT]"] = {
464053,
464054,
},
["[DNT] Trash Pile"] = {
464058,
464842,
},
["[DNT] Correct"] = {
464061,
1219426,
},
["Poignardage de Rubenstein"] = {
464064,
},
["[DNT] Conveyor Weapon FX Test"] = {
464066,
464068,
464085,
},
["[DNT][DNT] Rep with Meerah"] = {
464067,
464069,
464070,
464071,
},
["(DNT) Throw Spanner Dummy"] = {
464072,
},
["[DNT] Conveyor Weapon Cannon FX Test"] = {
464074,
464075,
464076,
},
["[DNT][DNT] Reset Rep with Meerah"] = {
464077,
},
["(DNT) Throw Spanner Collect"] = {
464078,
},
["(DNT) Throw Bolt Dummy"] = {
464079,
},
["(DNT) Throw Bolt Collect"] = {
464080,
},
["Lancer de hot dog"] = {
464082,
},
["Lancer de burger"] = {
464083,
},
["<DNT> teleport"] = {
464089,
},
["Wind Tunnel Visuals"] = {
464092,
464290,
464292,
464318,
464326,
464355,
1219306,
},
["(DNT) Replace Shrunk! with Partially Shrunk"] = {
464094,
},
["Knocked Out [DNT]"] = {
464095,
},
["[DNT]Q05 Cache Proxy Convo"] = {
464096,
},
["[DNT] Lorewalking Icon"] = {
464097,
},
["Carry Target Visual (Circle + Arrow) [DNT]"] = {
464098,
},
["Burger! [DNT]"] = {
464100,
},
["[DNT] Skyriding Treasure Test (DELETE ME WHEN DONE)"] = {
464103,
},
["Aider Joël Viveroquette"] = {
464104,
},
["Aider Cole Viveroquette"] = {
464105,
},
["Relique de connexions cristallines"] = {
464106,
},
["<DNT> Cancel Auras"] = {
464107,
},
["Sables de puissance"] = {
464111,
464118,
},
["Portail vers les îles aux Dragons"] = {
464117,
464137,
},
["Pollution sonore"] = {
464120,
465570,
465573,
465795,
1216986,
1221226,
1221236,
},
["Mâchoires explosives"] = {
464140,
465114,
469452,
},
["Opalecreg à l’acceptation"] = {
464143,
},
["[DNT]Reinforced"] = {
464144,
},
["[DNT]Vicious Bite"] = {
464152,
},
["Maintain Summon - Aysa [DNT]"] = {
464160,
464161,
},
["Maintain Summons - Aysa and Ji [DNT]"] = {
464162,
464864,
},
["[DNT] Floating Projections Jumpad Visuals"] = {
464167,
},
["[DNT] Dissolve Test"] = {
464177,
},
["[DNT] Worldsoul Memory Score Aura"] = {
464178,
},
["[DNT] Add 3 Points to Worldsoul Memory Score"] = {
464184,
},
["Counter Block [DNT]"] = {
464186,
},
["Summon Elemental Rumble (DNT)"] = {
464187,
},
["[DNT] Add 5 Points to Worldsoul Memory Score"] = {
464190,
},
["[DNT] Add 10 Points to Worldsoul Memory Score"] = {
464193,
},
["[DNT] Targeting Functionality Test Pt1 (DELETE ME)"] = {
464195,
},
["[DNT] Worldsoul Memory Reward"] = {
464196,
},
["JdR Bulle de dialogue de Lufsela"] = {
464197,
},
["[DNT] Add 1 Point to Worldsoul Memory Score"] = {
464201,
},
["Lot de cartes au trésor de pacte"] = {
464202,
464203,
464204,
},
["[DNT]Q013 Proxy Convo"] = {
464207,
},
["[DNT] RP Chat Bubble on Dagran in Vault of Mem"] = {
464211,
},
["[DNT] RP Chat Bubble on Merrix at Coreway"] = {
464213,
},
["Kill Credit and Push ActionSet [DNT]"] = {
464215,
},
["[DNT] Clean Up Worldsoul Memory Reward"] = {
464216,
},
["Déclenchement du piège phasique"] = {
464217,
464221,
},
["Ray Gun Explodes Knockbback (DNT)"] = {
464219,
},
["Cœur obscur"] = {
464235,
1233494,
1233498,
1233503,
1234332,
1234339,
1234340,
1234341,
1234342,
1234439,
1235511,
1235512,
1240845,
},
["Kaja Beam [DNT]"] = {
464237,
},
["Event + Convo [DNT]"] = {
464239,
},
["Détritus chauds"] = {
464248,
464249,
},
["[DNT] Stay Awhile"] = {
464252,
1224876,
1225770,
1250233,
1286646,
},
["Foreuse à propulsion"] = {
464261,
},
["[DNT][DNT] Rep with Roasts and Boasts"] = {
464272,
},
["Quintainement"] = {
464273,
},
["KC: Joust Target [DNT]"] = {
464276,
},
["Palefroi taupe"] = {
464278,
464295,
464314,
},
["Season Widget (DNT)"] = {
464281,
1283626,
1283644,
1283675,
1283685,
},
["[DNT] No Placer Facing"] = {
464283,
},
["[DNT] Teleport to BfA"] = {
464284,
466484,
466485,
473062,
473063,
},
["[DNT] Weapons Stockpile Stalker"] = {
464293,
464303,
},
["Explosion de réserve d’armes"] = {
464294,
},
["Arsenal : blasons du royaume"] = {
464296,
},
["[DNT] GO"] = {
464316,
},
["[DNT] RESET"] = {
464317,
},
["[DNT]Kneel and Use - 2s"] = {
464321,
},
["Joute poisseuse"] = {
464322,
},
["[DNT]Carry Barrel"] = {
464323,
},
["Carry Barrel [DNT]"] = {
464324,
1253507,
},
["[DNT]Carry Torch"] = {
464325,
},
["[DNT] Jetpack Cosmetics"] = {
464328,
},
["Mot de pouvoir : Répit"] = {
464344,
},
["Ouverture des portails des terres de Feu"] = {
464372,
},
["Invocation d’esprit ardent"] = {
464373,
464374,
465000,
470486,
470487,
},
["Invocation de marcheflammes"] = {
464377,
464378,
},
["Invocation de boute-flammes"] = {
464380,
464381,
470244,
470247,
},
["Impact explosif"] = {
464382,
464918,
1215025,
1215026,
1215042,
},
["Shrapnel flamboyant"] = {
464392,
},
["Grenade exploflammes"] = {
464394,
467415,
},
["Tri électromagnétique"] = {
464399,
464559,
464589,
465453,
},
["[DNT] Durability Checker"] = {
464400,
},
["Flamme du gardien"] = {
464417,
},
["Highlight Aura (DNT)"] = {
464419,
},
["Ligne de tir"] = {
464431,
466658,
466663,
467419,
467423,
469940,
469943,
469944,
},
["Premonition (DNT)"] = {
464432,
},
["[DNT] High Durability"] = {
464433,
},
["[DNT] Medium Durability"] = {
464434,
},
["[DNT] Low Durability"] = {
464435,
},
["Cosmetic Sleep [DNT]"] = {
464440,
1223526,
},
["Orgrimmar"] = {
464441,
470995,
},
["Ours aux salutations harmonieuses"] = {
464443,
},
["Petit tas de détritus"] = {
464447,
},
["[DNT] Haulbot Helmet"] = {
464454,
},
["[DNT] Anima Echo - No Fade"] = {
464455,
},
["[DNT][DNT] Rep with Lillistrasza"] = {
464457,
},
["Feeding Insurance [DNT]"] = {
464458,
},
["[DNT] Light"] = {
464461,
464462,
464463,
464464,
464465,
1280938,
1286632,
1318299,
},
["Projectile hors limites"] = {
464471,
1216288,
},
["[DNT] Anima Echo Area"] = {
464472,
},
["Symbole de flamme"] = {
464475,
472812,
},
["Symbole de foudre"] = {
464476,
472813,
},
["Fanfare"] = {
464479,
468360,
},
["[DNT]Death and Decay"] = {
464481,
464503,
},
["Symbole de pièce"] = {
464482,
472811,
},
["Remplissage de convoyeur"] = {
464483,
},
["Symbole de bombe"] = {
464484,
472809,
},
["(DNT) Knockback Self"] = {
464490,
1216098,
},
["Langueur figée"] = {
464502,
464510,
},
["[DNT] A Winner Is You"] = {
464511,
},
["KC: Mole-nure [DNT]"] = {
464519,
},
["[DNT] Has Rope"] = {
464520,
},
["[DNT] Statue Interact"] = {
464521,
},
["Drain de bave"] = {
464523,
464526,
},
["KC: Polish Treasure [DNT]"] = {
464524,
},
["Aura fumante"] = {
464532,
},
["L’étendard du général"] = {
464533,
},
["[DNT]Ping Lumberjack"] = {
464535,
},
["Catalyst Widget (DNT)"] = {
464537,
},
["Défi de combat"] = {
464539,
465131,
465134,
1214484,
1214496,
1230946,
1230947,
1254103,
},
["Portail vers l’île de Mécagone"] = {
464540,
},
["DNT Beledar's Blessing"] = {
464541,
464542,
464545,
464546,
},
["Shrink Spark Missile Cover (DNT)"] = {
464543,
},
["Victoire au combat"] = {
464544,
},
["Portail vers Maldraxxus"] = {
464547,
1215143,
},
["Symbole de négation"] = {
464549,
},
["Vehicle Ride - Fade to Black [DNT]"] = {
464550,
1217491,
},
["Ray Gun Explodes Visual (DNT)"] = {
464551,
},
["Mort foudroyante"] = {
464552,
},
["Scatter Items Visual Spanner (DNT)"] = {
464553,
},
["Icône de foudre"] = {
464554,
472095,
},
["Scatter Items Visual Bolts (DNT)"] = {
464556,
},
["Open Delves Page (DNT)"] = {
464557,
1281718,
1281719,
1281720,
1284068,
1295047,
},
["Brosse"] = {
464561,
},
["[DNT] Clear Hint Credit - Day 2"] = {
464562,
},
["Ordonner aux morts"] = {
464563,
464564,
464565,
464566,
464567,
464568,
464569,
},
["Griffure d’orteil"] = {
464570,
},
["Dance Aura (DNT)"] = {
464578,
},
["Hobgoblin Kaja Hold [DNT]"] = {
464580,
},
["Déchiqueteur de vagues gobelin inconstant"] = {
464582,
},
["Spotlight [DNT]"] = {
464583,
},
["Nuage sonore"] = {
464584,
1213817,
},
["Spotlight Small [DNT]"] = {
464585,
},
["[DNT] Echoes Visible Aura"] = {
464596,
},
["Arpentage"] = {
464597,
},
["[DNT] Cancel: Echoes Visible Aura"] = {
464598,
},
["[DNT]Complete Tracking Quest"] = {
464599,
},
["Charge à la lance"] = {
464600,
},
["Bombe de grog"] = {
464601,
},
["[DNT][DNT] Remove Sacks from Inventory"] = {
464602,
},
["[DNT] Take Ring"] = {
464603,
},
["[DNT] Surveying Override"] = {
464606,
465358,
},
["Cosmetic - Chef Hat [DNT]"] = {
464617,
},
["Lancement de note"] = {
464632,
},
["Encens spirituel"] = {
464634,
},
["Lancement de couteau"] = {
464635,
},
["Porte la bombe"] = {
464637,
},
["Décharge aqueuse puissante"] = {
464647,
},
["Rouleaux tournants"] = {
464648,
464654,
464656,
464680,
464681,
464683,
464684,
464685,
464686,
464867,
465314,
465315,
465316,
465317,
465819,
465984,
1214554,
1214561,
1215918,
},
["Une pause qui frappe"] = {
464649,
},
["Rouleaux de flamme"] = {
464660,
},
["Idole emplie de rage"] = {
464661,
464662,
464664,
464665,
464693,
464694,
464695,
464777,
464778,
464781,
464782,
464783,
464784,
464785,
464786,
464787,
464788,
464789,
464790,
464791,
464792,
464793,
464794,
464795,
},
["11.1 - LS03 - Q05 Ping Humphrey Quest Complete [DNT]"] = {
464663,
},
["Rouleaux de foudre"] = {
464668,
},
["Rouleaux de pièce"] = {
464670,
},
["Rouleaux de bombe"] = {
464671,
},
["Couinement de défi"] = {
464672,
},
["Rouleaux de négation"] = {
464674,
},
["Bakar Pup Summon [DNT]"] = {
464676,
469916,
},
["Rouleaux de rage"] = {
464677,
},
["Channel: Carry Potion  [DNT]"] = {
464678,
},
["Alice Note Read Credit [DNT]"] = {
464687,
},
["Carry Dog Toy [DNT]"] = {
464688,
},
["Nettoyage de l’escorte"] = {
464691,
},
["Jeton d’or"] = {
464698,
},
["Golems désactivés"] = {
464699,
},
["Montgolfière"] = {
464704,
464706,
},
["Ticket doré"] = {
464705,
},
["Réinitialiser les roues"] = {
464707,
},
["Escadron d’envol"] = {
464708,
},
["Coup de tête brutal"] = {
464710,
},
["[DNT]Ping Danath and Faerin"] = {
464713,
},
["[DNT]Danath Walk Kill Credit"] = {
464714,
},
["Tirenouille"] = {
464721,
},
["Skedgit Cendrepan"] = {
464722,
},
["Ethereal Teleport Out [DNT]"] = {
464724,
},
["Piquants aiguisés"] = {
464739,
},
["[DNT] Crystal Fragment"] = {
464740,
},
["Lancer les roues"] = {
464742,
},
["Entaille scorbutique"] = {
464744,
},
["Dégager les roues"] = {
464745,
},
["Tirer la pelle"] = {
464747,
468227,
468230,
},
["[DNT] Echo Trail Aura"] = {
464751,
},
["Chute lente de Tirenouille"] = {
464752,
468262,
},
["Ralliement de l’équipage"] = {
464753,
},
["Escadron – inactif"] = {
464754,
},
["Escadron – actif"] = {
464755,
},
["Beuglement maléfique"] = {
464757,
},
["Ailier de vol"] = {
464758,
464759,
},
["[DNT]Ping Danath"] = {
464760,
},
["[DNT]Aura to See Danath"] = {
464762,
},
["[DNT]Cancel Danath Aura"] = {
464763,
},
["[DNT][DNT] Destroy Small Bag and Make Beans"] = {
464764,
},
["[DNT][DNT] Destroy Medium Bag and Make Beans"] = {
464766,
},
["[DNT][DNT] Destroy Large Bag and Make Beans"] = {
464767,
},
["Fureur des terres de Feu"] = {
464769,
468304,
470493,
},
["[DNT]Ping Danath CLone"] = {
464770,
},
["Invocation d’ancres de portail"] = {
464771,
464812,
},
["[DNT]Ping Faerin"] = {
464774,
464832,
},
["Ouverture du portail des terres de Feu"] = {
464775,
},
["Renforcement du diadème de Cyrcé"] = {
464797,
},
["Brrrgl"] = {
464798,
},
["Retombées rémanentes"] = {
464799,
464800,
},
["Recevoir le coup de grâce"] = {
464807,
464813,
},
["Gill’el"] = {
464808,
},
["Apporter le coup de grâce"] = {
464811,
464952,
464979,
468504,
468596,
},
["Véhicule de fuite de Minelor"] = {
464814,
464816,
465218,
465220,
471556,
473079,
},
["[DNT] Kill and Knockback from Dest"] = {
464815,
464818,
464823,
464828,
},
["Radar à butin"] = {
464820,
},
["Target Ping [DNT]"] = {
464821,
},
["Skarmorak vaincu"] = {
464824,
},
["Gros tas de détritus"] = {
464826,
466006,
},
["E.D.N.A. vaincue"] = {
464827,
},
["[DNT] Grant Quest from Gossip"] = {
464830,
},
["Gallybrouzouf poli"] = {
464833,
},
["Gallybrouzouf rouillé"] = {
464834,
},
["Gallybrouzouf doré"] = {
464835,
},
["Gallybrouzouf graissé"] = {
464836,
},
["Gallybrouzouf sanglant"] = {
464837,
},
["Root [DNT]"] = {
464838,
1239344,
1270519,
},
["Personnage chevaucheur imprégné de ténèbres"] = {
464843,
464845,
},
["Méca de poursuite imprégné de ténèbres"] = {
464844,
464846,
},
["Regarder vers l’arrière"] = {
464848,
},
["Regarder vers l’avant"] = {
464849,
470961,
470962,
},
["Tas de détritus"] = {
464853,
464854,
464856,
},
["[DNT] Doomsplosive"] = {
464857,
},
["Explosif fatal abandonné"] = {
464858,
464863,
464865,
1217977,
},
["Maintain Summon - Ji [DNT]"] = {
464860,
464861,
},
["DNT Fishing Lure Dummy"] = {
464862,
},
["[DNT] Emote"] = {
464866,
1258373,
1258374,
1258375,
1258756,
1258758,
1258759,
1258760,
1258774,
1284951,
1286126,
1292329,
1292330,
1292331,
1298160,
1298162,
1298163,
1298169,
1298170,
1298171,
1298173,
1298174,
1298175,
1298178,
1298179,
1298180,
1298181,
1298186,
1298187,
1298188,
1298189,
1298190,
1298191,
1298192,
1298193,
1298194,
1298195,
1298196,
1298197,
1298198,
1298200,
1298201,
1298254,
1298255,
1298256,
1298259,
1298260,
1298275,
1298276,
1298283,
1298285,
1298286,
1298287,
1298310,
1298311,
1298316,
1298319,
1298320,
1298324,
1298342,
1298347,
1298350,
1298351,
1298352,
1298353,
1298354,
1298355,
1306442,
1306443,
1306444,
1306445,
1306446,
1315802,
1316090,
1316091,
1316095,
1316096,
1316282,
1316284,
1316285,
1316286,
1320884,
1320885,
1330342,
1330344,
1330347,
},
["Perce-cœur imprégné de sang"] = {
464870,
464871,
},
["Bombes d’artifice"] = {
464875,
},
["Goblin Drink  KajaCola [DNT]"] = {
464878,
},
["Agrandisseur de cerveau"] = {
464886,
},
["Mur de toile"] = {
464897,
},
["Goblin Sign hold [DNT]"] = {
464899,
},
["[DNT] Grip"] = {
464914,
},
["Lantha Ombrenée"] = {
464927,
},
["Frappe ténébreuse"] = {
464928,
},
["Flot de renforcement"] = {
464934,
},
["Opérationnel"] = {
464940,
},
["Déplacement cristallin"] = {
464953,
},
["[DNT] Complete Quest Nearby"] = {
464954,
},
["Demander la faveur"] = {
464955,
464956,
464957,
464964,
464965,
465002,
},
["Lucas TEST Spell [DNT]"] = {
464960,
},
["[DNT] Send Event - Q02a+b Completed"] = {
464962,
},
["Flot de miasmes"] = {
464966,
},
["Write Letter Sound [DNT]"] = {
464971,
},
["Disable (DNT)"] = {
464974,
},
["[DNT] Q03 Accept"] = {
464975,
},
["Goblin hold luggage [DNT]"] = {
464976,
},
["[DNT] Burning Oil"] = {
464977,
},
["Effluence maléfique"] = {
464984,
},
["Envoyer"] = {
464985,
464986,
},
["Impulsion de distorsion"] = {
464990,
},
["[DNT] Goblin Hold Broom + Sweep"] = {
464994,
},
["Documentation"] = {
465001,
468209,
474054,
1221221,
1262502,
},
["Appareil photo de documentation"] = {
465004,
465005,
468058,
468060,
474055,
474056,
1221222,
1221223,
},
["Conversation Aura: Exclaim>Laugh/Yes/No [DNT]"] = {
465008,
},
["Regard explosif"] = {
465009,
465010,
466491,
467868,
467870,
},
["Goblin hold luggage or sack [DNT]"] = {
465014,
},
["Goblin Hold Clipboard/notes/paper [DNT]"] = {
465020,
},
["Goblin Hold Clipboard/notes/paper + write [DNT]"] = {
465021,
},
["Rugissement bredouillant"] = {
465030,
465033,
},
["[DNT] Cleaning Rubble"] = {
465034,
},
["[DNT] Rat Tricks"] = {
465037,
465038,
465039,
465040,
},
["Le Grisbi"] = {
465041,
},
["[DNT] Fortune Marker - 00 - Main"] = {
465044,
},
["[DNT] Fortune Marker - 01 - Suit: Air"] = {
465045,
},
["[DNT] Fortune Marker - 01 - Suit: Fire"] = {
465046,
},
["[DNT] Fortune Marker - 01 - Suit: Frost"] = {
465047,
},
["[DNT] Fortune Marker - 01 - Suit: Earth"] = {
465048,
},
["Aggro Radius [DNT]"] = {
465049,
},
["Marché de Xal’atath : dévorer"] = {
465051,
465052,
465185,
465187,
1272896,
},
["[DNT] Generic - Devourer Beam"] = {
465053,
},
["[DNT][DNT] Boss Emote at Self"] = {
465054,
},
["Accordez-le-lui"] = {
465055,
465058,
},
["Claquement de magma"] = {
465065,
465067,
465068,
465321,
},
["Marque de fer"] = {
465070,
},
["Déluge de magma"] = {
465072,
465073,
465074,
465329,
},
["Appeler la garde impériale"] = {
465077,
465078,
465556,
465558,
},
["Appeler un ambassadeur ou une ambassadrice du Marteau du crépuscule"] = {
465079,
465081,
465126,
},
["Invocation d’un destructeur garde du feu"] = {
465099,
465100,
},
["[DNT] AreaTrigger Visual"] = {
465104,
465227,
1287015,
1289988,
1294031,
1294520,
},
["[DNT] Skylance"] = {
465106,
465121,
},
["[DNT] Play Soundkit"] = {
465107,
1218251,
1224519,
1232217,
1242038,
1242077,
1291334,
},
["[DNT] War Tank Intro"] = {
465109,
},
["Ping Ringleader [DNT]"] = {
465113,
},
["HobGoblin KajaCola Hold [DNT]"] = {
465115,
},
["[DNT] Remove Reliquary Seal"] = {
465116,
},
["Poney gonflable d’urgence"] = {
465122,
465123,
},
["Brochette de rat"] = {
465125,
},
["Race alliée : Terrestres"] = {
465129,
},
["Vague embrasée"] = {
465130,
465446,
465466,
465467,
470223,
470301,
471694,
1222312,
},
["LONGUE brochette de rat"] = {
465133,
},
["Essence de faille"] = {
465136,
465140,
1280330,
},
["[DNT] Force Player Forward"] = {
465137,
},
["Eject Say [DNT]"] = {
465138,
},
["Dead Say [DNT]"] = {
465139,
},
["[DNT] Grilling"] = {
465142,
1224606,
},
["[DNT] Anima Echo v2"] = {
465143,
},
["[DNT] Conversation Ping - Longer Delay - Longer Range"] = {
465144,
},
["Aura Periodic Talk>Talk (STRINGID target) [DNT] Longer Delay -Longer Range"] = {
465145,
},
["Placement de l’appât…"] = {
465148,
},
["Impact de l’appareil rapetissant"] = {
465150,
470318,
1221353,
},
["11.1 - LS04 - Teleport Up from Sewer"] = {
465151,
},
["[DNT]Dummy Ping"] = {
465152,
},
["Lancer l’appareil rapetissant"] = {
465153,
465154,
470319,
470320,
1221354,
1221355,
},
["Pièce et bombe"] = {
465156,
465158,
},
["Flamme et bombe"] = {
465159,
465160,
},
["[DNT]Cave Stalker Trigger"] = {
465161,
},
["Warp (DNT)"] = {
465162,
465164,
},
["Bandit manchot"] = {
465163,
},
["Grand final"] = {
465165,
465167,
466203,
1214182,
1214183,
},
["Lacération effroyable"] = {
465166,
465168,
465174,
465177,
465189,
465272,
},
["[DNT]Drill Captain Say Random"] = {
465169,
},
["Fusil gravitationnel gobelin"] = {
465170,
465171,
},
["Spectacle caustique"] = {
465176,
469415,
469417,
469420,
469422,
},
["[DNT]Ingest Black Blood"] = {
465178,
},
["Goblin Push Cart [DNT]"] = {
465181,
},
["Tranquillisation"] = {
465184,
},
["Ruée de sanglier"] = {
465186,
465188,
},
["[DNT] Footprint Credit - South"] = {
465197,
},
["[DNT] Southern Trail Credit"] = {
465198,
},
["[DNT] Footprint Credit - North"] = {
465199,
},
["Convo Launcher [DNT]"] = {
465206,
468822,
},
["[DNT] Shahata Stealth"] = {
465208,
},
["Avatar de Ragnaros"] = {
465209,
},
["Implorer le seigneur du Feu"] = {
465210,
466332,
470598,
},
["Rescue Tenant [DNT]"] = {
465215,
},
["Goldmine's Totems [NYI]"] = {
465216,
465217,
},
["Boomballs"] = {
465219,
1219493,
},
["Faveur vaillante"] = {
465222,
},
["Dîme de sang"] = {
465223,
1305444,
1306199,
1306200,
1306201,
1306305,
1306317,
1306727,
},
["Rupture vasculaire"] = {
465228,
},
["Badaboum sonore"] = {
465232,
},
["Brutosaure doré de négoce"] = {
465235,
},
["[DNT]Accept Tour Kill Credit"] = {
465241,
},
["[DNT]Tour Credit 2"] = {
465242,
},
["[DNT]Ping Faerin Nials Danath and Brewston to Walk"] = {
465243,
},
["[DNT]Ping Brewston Faerin to Walk Tour 2"] = {
465244,
},
["Alourdissement gravitationnel"] = {
465245,
465291,
465293,
},
["Annulation d’incantation de Conduire le véhicule"] = {
465246,
},
["Arrachement de jambe"] = {
465247,
},
["Récupération sanguine"] = {
465249,
},
["Spell: 12.0 Housing - Prototype - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
465253,
},
["Rapport à Monte Gazleu"] = {
465254,
},
["Présentation à Rosebud"] = {
465255,
465409,
468194,
468202,
1223616,
},
["Fondations 1 – Aura d’apparition"] = {
465256,
},
["Ajuster les données"] = {
465259,
465260,
469068,
469070,
469073,
469079,
469080,
469081,
469082,
472943,
472958,
472959,
472960,
472961,
472962,
473397,
474035,
474036,
474037,
474038,
474039,
474040,
474045,
474046,
474047,
474048,
474049,
474050,
474051,
474254,
1216578,
1216579,
1216580,
1216581,
1216582,
1216583,
1216584,
1216585,
1216586,
1216587,
1219674,
1220451,
1220452,
1220453,
1220454,
1220456,
1220457,
1220459,
1220460,
1220461,
1220462,
1220463,
1220464,
1220465,
1220466,
1220471,
1220473,
1220474,
1220475,
1220476,
1220477,
1220478,
1220479,
1220480,
1221118,
1221119,
1221120,
1221121,
1221122,
1221123,
1225241,
1226447,
1235989,
1253730,
1253737,
},
["Perforation charnelle"] = {
465261,
465370,
},
["Tir au cœur"] = {
465271,
},
["Eau de barrage"] = {
465279,
468261,
468975,
},
["Recherche de contrebande"] = {
465282,
},
["Cible de balle"] = {
465285,
},
["Invocation de la cible"] = {
465286,
},
["[DNT] Summon Crab"] = {
465288,
},
["[DNT] Summon Gnome"] = {
465299,
},
["[DNT] Clean-Up Bikes"] = {
465300,
},
["Montrer le sceau de Brasston"] = {
465303,
},
["Invocation de cible nulle"] = {
465307,
},
["Tricher pour gagner !"] = {
465309,
},
["Protection du garde du corps"] = {
465310,
},
["[DNT] Ping Bikers"] = {
465311,
},
["Jouer à la balle"] = {
465312,
473391,
1217088,
},
["Chaleur écrasante"] = {
465322,
465325,
465388,
465457,
},
["[DNT]Send Event - End of Tour Quest"] = {
465331,
},
["Maintain Summon - Mr. Crane [DNT]"] = {
465332,
465333,
},
["[DNT]Aura to See Brewston Leave"] = {
465334,
},
["[DNT]Cancel Brewston See Aura"] = {
465335,
},
["Aspirateur à anima"] = {
465336,
465340,
1221227,
1221228,
1249897,
1249905,
},
["[DNT] Final Echoes Visible"] = {
465342,
},
["Trépas sanglant"] = {
465343,
1310571,
},
["[DNT] Jump Up"] = {
465345,
},
["Tri effectué"] = {
465346,
1218180,
},
["Maintain Summon - Jojo [DNT]"] = {
465348,
465349,
465350,
},
["Dans le point d’apparition"] = {
465353,
},
["[DNT] Summon Earthen Barricade"] = {
465355,
},
["[DNT] Build Barricade"] = {
465356,
},
["Tirage quotidien"] = {
465357,
},
["[DNT] Attune Credit"] = {
465361,
},
["Force d’Ossirian"] = {
465362,
465363,
},
["[DNT] Empower Credit"] = {
465364,
},
["Malédiction des sauterelles"] = {
465369,
465373,
466164,
466166,
466181,
},
["Grenade aveuglante"] = {
465371,
465372,
465375,
465378,
1213327,
},
["[ph] Tank Mechanic"] = {
465381,
465382,
465428,
465442,
465454,
465493,
},
["[DNT][DNT] Create Lawn Gnome"] = {
465383,
},
["Ruban de reshii"] = {
465386,
},
["Amas de missiles"] = {
465387,
},
["[DNT] Ossirian Crystal"] = {
465390,
},
["[DNT] Jump Back 2 yd"] = {
465391,
},
["Faiblesse cristalline"] = {
465392,
466087,
},
["[DNT]Cain Tubal Event"] = {
465393,
},
["[DNT]Sheryl Grantower Event"] = {
465394,
},
["[DNT]Jacob Davis Event"] = {
465395,
},
["[DNT]Lily Gilbreath Event"] = {
465396,
},
["[DNT]Luma Noss Event"] = {
465397,
},
["[DNT]Matthew Fernigold Event"] = {
465398,
},
["[DNT][DNT] Create Tea Set"] = {
465399,
},
["[DNT]Eleanor Furthson Event"] = {
465400,
},
["[DNT] Jump Forward 2 yd"] = {
465401,
},
["[DNT] Player in Boss Cave"] = {
465405,
},
["Construction rapide"] = {
465407,
465408,
},
["Maintain G.O.L.E.M. [DNT]"] = {
465415,
465416,
},
["[DNT] Spawn Crystal"] = {
465419,
},
["[DNT] Summon Echo Surveyor"] = {
465422,
},
["[DNT] Attuning Credit"] = {
465423,
},
["[DNT] Attuning Force Demon Creator Cast"] = {
465425,
},
["Lancer de brique"] = {
465426,
},
["[DNT] World Quest Cooldown Aura"] = {
465427,
},
["Tirez-moi dessus"] = {
465429,
},
["[DNT] High Ground Cancel"] = {
465431,
1224904,
},
["Machines liées"] = {
465432,
465474,
465482,
473182,
473186,
473187,
473195,
474667,
1215347,
1215348,
1223399,
1223402,
},
["[DNT] Pet Saver"] = {
465433,
1222084,
},
["[DNT][DNT] Added to Calendar"] = {
465435,
},
["[DNT] Jump to Chair"] = {
465436,
},
["[DNT] Q07a+b Complete Ping"] = {
465437,
},
["[DNT]Send Event - Faerin Tour Accept"] = {
465443,
},
["Armure ultime mod. II"] = {
465444,
},
["[DNT]Faerin Tour Accept Phase Kill Credit"] = {
465445,
},
["Invocation de Terrestre"] = {
465448,
465449,
466594,
466595,
},
["[DNT]Pickpocket Pouch Kill Credit"] = {
465450,
},
["Summon Water and Earth Spirits [DNT]"] = {
465452,
},
["Shovel Proc Counter [DNT]"] = {
465458,
},
["Pelletage de détritus"] = {
465460,
465465,
},
["Démarrage de D.E.B.R.I.S."] = {
465473,
},
["Restitution d’objet précieux…"] = {
465475,
},
["[DNT]Cower Aura"] = {
465476,
467104,
},
["Mort de personnage maître-chien"] = {
465477,
},
["[DNT]Ping Alveria to Fight"] = {
465479,
466645,
},
["[DNT] Riding the Bike"] = {
465480,
},
["Repas nourrissant"] = {
465481,
1219182,
1219183,
1219184,
1219185,
1232086,
1232087,
1232089,
1232091,
1232313,
1232316,
1232317,
1232318,
1232320,
1232321,
1232324,
1232325,
1232490,
1232491,
1232492,
1232493,
1232496,
1232498,
1232500,
1232501,
1232582,
1232584,
1232585,
1233400,
1233401,
1233402,
1233403,
1233404,
1233405,
1233406,
1233407,
1233408,
1254815,
1283372,
1284616,
1284617,
1284618,
1284619,
1294727,
},
["[DNT] Bubbles Jump"] = {
465486,
},
["Éclate-bulles"] = {
465487,
},
["Dig through Trash [DNT]"] = {
465490,
465491,
},
["Fire Event [DNT]"] = {
465494,
465525,
465526,
},
["Energy Controller [DNT]"] = {
465498,
470046,
},
["Photographe de paparazzi"] = {
465500,
},
["Documentation photographique"] = {
465501,
1249945,
},
["[DNT]Faerin Caught Someone"] = {
465513,
},
["[DNT]Spar"] = {
465514,
},
["[DNT]Spar 1"] = {
465515,
},
["[DNT]Moving to Danath"] = {
465516,
},
["[DNT] Echo Surveyor Location Marker"] = {
465517,
},
["Arsenal : blasons dorés du royaume"] = {
465518,
},
["Club de golf"] = {
465519,
},
["Increment Objective [DNT]"] = {
465520,
1213283,
1213774,
1213801,
},
["Préparation du club de golf"] = {
465523,
},
["Observation intense"] = {
465524,
},
["Caisse de caddie"] = {
465527,
},
["Pluie flétrissante"] = {
465529,
465530,
465531,
},
["Lecture de cristal"] = {
465533,
466585,
466586,
},
["[DNT]Joseph Say Random"] = {
465535,
},
["<DNT> WoW Anniversary"] = {
465536,
},
["[DNT]Joseph Speak"] = {
465537,
},
["Éliminer la paperasse"] = {
465543,
},
["Frappe légère"] = {
465554,
},
["[DNT]Move Downstairs Kill Credit"] = {
465560,
},
["[DNT]Move Upstairs Kill Credit"] = {
465564,
},
["Contribuer au creux Frissonnant"] = {
465565,
465578,
},
["[DNT] Marty Throws Deed"] = {
465566,
},
["Goblin Eat Hot Dog [DNT]"] = {
465569,
},
["Contribuer à la Vidange"] = {
465572,
465669,
},
["Contribuer à l’antre Englouti"] = {
465574,
465671,
},
["Échelle : 30 %"] = {
465575,
},
["Trou en un coup"] = {
465577,
465579,
},
["Paiement dispersé"] = {
465580,
465583,
473362,
473363,
473364,
473365,
473374,
473375,
},
["[DNT] Intro Quest Complete"] = {
465581,
},
["Jackpot explosif"] = {
465587,
465687,
465688,
465690,
},
["Goblin Drink Pineapple Tiki [DNT]"] = {
465598,
1214005,
1225304,
},
["Décharge de batterie"] = {
465599,
465602,
465603,
1214538,
1216607,
1216610,
1216611,
1216612,
},
["Trait de batterie"] = {
465604,
},
["Coup de boule !"] = {
465611,
},
["Destroy Item [DNT]"] = {
465613,
},
["Tir d’enracinement"] = {
465615,
1218635,
},
["Titre des célébrations de bronze : randonneur ou randonneuse des Grisonnes"] = {
465629,
},
["Titre des célébrations de bronze : rescapé ou rescapée des Maleterres"] = {
465630,
},
["[DNT]Throngus Unsheath"] = {
465632,
},
["<DNT> Daily Credit"] = {
465633,
465634,
465635,
465636,
465640,
470950,
470955,
470959,
1248217,
},
["[DNT] Dummy Cosmetic Aura - Mounted  (KGR)"] = {
465637,
},
["Flotter dans les airs"] = {
465638,
},
["Bling-bling de Blizzard"] = {
465642,
},
["Ballons d’anniversaire"] = {
465643,
},
["Ballon bleu clair"] = {
465644,
},
["Ballon bleu foncé"] = {
465645,
},
["Ballon en or"] = {
465646,
},
["Livre"] = {
465654,
},
["Jouer la scène [ETS]"] = {
465656,
},
["[DNT] Trash Delivery"] = {
465662,
465728,
465731,
465732,
},
["[DNT] Dump Trash"] = {
465665,
},
["Heurtoir fulgurant"] = {
465666,
},
["[DNT] Ground Pick Up"] = {
465667,
465670,
465678,
},
["[DNT][DNT] Rep with Flynn"] = {
465673,
},
["[DNT][DNT] Rep with Lillistrasza - No Hearts"] = {
465676,
},
["[DNT][DNT] Player Has Danced for Lilli"] = {
465677,
},
["[DNT][DNT] Gifted"] = {
465679,
},
["Inspection surprise"] = {
465680,
465681,
465682,
},
["[DNT] Talk to Chromie"] = {
465689,
},
["Mode Défi – Désactiver l’affixe périodique"] = {
465692,
},
["Protecteur dracthyr – Aura d’apparition"] = {
465695,
},
["Engin de capture"] = {
465697,
471229,
471338,
},
["Film dracthyr"] = {
465698,
},
["Appel de la charogne"] = {
465701,
465704,
465705,
465707,
},
["AI Brain - Riding Vehicle (DNT)"] = {
465708,
1226335,
1226336,
1226337,
},
["Dracthyr Custodian - Spawn Aura - Alliance"] = {
465709,
},
["Invocation de hyène misérable"] = {
465711,
},
["Invocation d’oiseau charognard"] = {
465712,
},
["Puissance électrique"] = {
465713,
},
["Anneau de test"] = {
465714,
},
["Explosion jaillissante"] = {
465715,
465772,
465773,
},
["Cri perçant épouvantable"] = {
465718,
},
["Bénédiction de la marche sur l’eau"] = {
465722,
},
["Chant de discorde"] = {
465723,
},
["Chaînes de tourment"] = {
465724,
},
["Rugissement résilient"] = {
465740,
465749,
},
["Explosion fatale étouffée"] = {
465747,
},
["Bec perforant"] = {
465751,
},
["Heurt de phoque"] = {
465752,
},
["Stunner Cosmetic"] = {
465753,
},
["Dracthyr en stase – Aura d’apparition"] = {
465756,
},
["Protection crustacée"] = {
465758,
},
["Event if Still Upstairs [DNT]"] = {
465759,
},
["Partie truquée !"] = {
465761,
465769,
},
["[DNT]Fox Friends"] = {
465762,
},
["Vapeurs brûlantes"] = {
465763,
},
["Cycle de maintenance"] = {
465765,
},
["Charbon déferlant"] = {
465767,
465770,
},
["[DNT] Spawn Litterlings"] = {
465768,
},
["Danse des crabes"] = {
465771,
},
["Séquence de forçage"] = {
465776,
465777,
467183,
},
["[DNT] Sniper Cosmetic"] = {
465778,
},
["Machine à sous"] = {
465792,
466089,
466214,
466216,
466217,
466218,
},
["Terminer l’objectif de retour"] = {
465800,
},
["Poison d’escarpeur"] = {
465804,
},
["Destruction de magie"] = {
465805,
},
["[PH] Hover Loop"] = {
465809,
},
["[PH] Hover Loop Cancel"] = {
465810,
},
["Rage maternelle"] = {
465811,
},
["[DNT] Reset Factions"] = {
465812,
},
["Venin léthargique"] = {
465813,
},
["Fendoir faucheur"] = {
465815,
},
["[DNT] Client - Dauntless Bombardment"] = {
465816,
},
["Départ de l’Audacieux"] = {
465817,
472311,
},
["Spawned (DNT)"] = {
465818,
},
["Tirs croisés"] = {
465822,
465824,
465826,
},
["Fruit du hasard"] = {
465823,
465825,
},
["Distorsion sanguine"] = {
465827,
465830,
467906,
467937,
},
["[DNT] Scenario - Generic Object Interact - Credit"] = {
465831,
},
["Ténacité porcine"] = {
465832,
},
["High Priest [DNT]"] = {
465834,
465987,
},
["Summon Ingredient Quest Giver [DNT]"] = {
465838,
},
["Maintain Ingredient Quest Giver [DNT]"] = {
465839,
},
["C’est d’la bombe"] = {
465844,
465845,
},
["Jouer la scène [ARS]"] = {
465846,
},
["Gros obus"] = {
465847,
466007,
},
["[DNT] Temporal Distortion"] = {
465850,
467888,
1221671,
1235851,
},
["Dummy plant attack"] = {
465852,
},
["Costume de « Ouaf-Saron »"] = {
465854,
},
["Jet de Sang"] = {
465856,
465859,
465860,
},
["Coalescence de Sang"] = {
465862,
465866,
465867,
469088,
469092,
},
["[DNT] Start conversation"] = {
465868,
465892,
466057,
466257,
466321,
471277,
471278,
471279,
471280,
472425,
472426,
472807,
472879,
472945,
472969,
1218070,
1238280,
1262498,
1270387,
1272379,
1272449,
1286080,
1286259,
1286262,
1286412,
1286420,
1286979,
1287001,
1287052,
1287053,
1287308,
1287313,
1287340,
1287344,
1287346,
1287400,
1287467,
1291363,
1291364,
1292906,
1322752,
},
["Canon arathi"] = {
465869,
},
["Crachat caustique"] = {
465870,
},
["Event if Player drops off before accepting quest [DNT]"] = {
465877,
},
["Lancer la campagne des chroniques des Éthériens"] = {
465880,
468532,
468534,
468535,
468536,
469036,
1214124,
},
["Rugissement destructeur"] = {
465881,
},
["[DNT] Summon Beholder"] = {
465883,
},
["Flamme de bateleur arathi"] = {
465887,
465888,
466386,
1231504,
},
["[DNT][DNT] Roasts and Boasts Contribution"] = {
465890,
},
["[DNT] Check Death Knights"] = {
465895,
},
["[DNT] Check Monks"] = {
465896,
},
["[DNT] Check Demon Hunters"] = {
465897,
},
["[DNT] Check Evokers"] = {
465898,
},
["[DNT] - Destroy Item"] = {
465899,
465900,
466037,
466038,
},
["On Dance Proc (DNT)"] = {
465902,
465903,
},
["Bourrasque ardente"] = {
465904,
466375,
466888,
467040,
467041,
469611,
472124,
1217795,
},
["[DNT] Despawn Oil and Smoke"] = {
465906,
},
["[DNT] Cosmic Void"] = {
465908,
},
["Gravicrasses"] = {
465917,
},
["Bardée de bombes balèzes"] = {
465938,
465952,
466029,
466148,
467373,
467374,
467934,
1223862,
1223946,
1224115,
1230353,
},
["Gravito-étreinte"] = {
465942,
465950,
465951,
465955,
465958,
466048,
466051,
},
["Courant ascendant flamboyant"] = {
465954,
465956,
466556,
466559,
},
["Braises ignées"] = {
465957,
467120,
472118,
472121,
},
["[DNT] Generic Large Creature Poof"] = {
465959,
},
["[DNT] Bronze Vertical Impact"] = {
465960,
},
["[DNT] Bronze Nova Low"] = {
465965,
},
["Chargement des batteries"] = {
465966,
},
["[DNT] Talking Head: Scenario"] = {
465970,
472129,
472131,
472132,
472134,
472135,
472136,
472137,
472138,
472139,
472140,
472141,
472142,
472143,
472144,
472145,
1215804,
1215805,
1215808,
1215811,
1215812,
},
["Tir de dispersion"] = {
465971,
465976,
465977,
465979,
},
["Turbo-trait"] = {
465978,
465980,
465982,
466088,
466121,
1219724,
},
["Rouleaux 7 porte-bonheur"] = {
465983,
},
["Écolo"] = {
465989,
466763,
1214248,
1215326,
1223339,
},
["[DNT] Teleport to Netherstorm"] = {
465993,
},
["[DNT] Scrubbing"] = {
465995,
},
["[DNT] Fixate Enabled"] = {
465997,
},
["Grogneur cuirassé cramoisi"] = {
465999,
},
["Gueule broyeuse imprégnée de ténèbres"] = {
466000,
},
["Frappeur des Flots noirs"] = {
466001,
},
["Grogneur cuirassé violet"] = {
466002,
},
["[DNT] Trigger Radius"] = {
466008,
},
["Fusendo le Furieux"] = {
466011,
},
["Tir accidentel de baril du tonnerre"] = {
466012,
},
["Fusée de livraison ocre"] = {
466013,
},
["Grossiste de Gentepression"] = {
466014,
},
["Spécialité de Rasesurface"] = {
466016,
},
["Investigateur d’innovations"] = {
466017,
},
["Imploseur imprégné de ténèbres"] = {
466018,
},
["Déchiqueteur des flots noirs de luxe mod. II"] = {
466019,
},
["D.E.B.R.I.S.eur gobelin personnalisé"] = {
466020,
},
["Déchiqueteur gobelin pourpre"] = {
466021,
},
["Koordinatrice Kapitale"] = {
466022,
},
["Réévaluateur de ressources"] = {
466023,
},
["Bombardier de Baille-Fonds"] = {
466024,
},
["Manipulateur de marge"] = {
466025,
},
["Machine volante recyclée du gobelin milliardaire"] = {
466026,
},
["Œil-espion imprégné de ténèbres"] = {
466027,
},
["Vilaine machine volante verte"] = {
466028,
},
["[DNT] Idol Disabled"] = {
466032,
},
["[DNT] Torch Disabled"] = {
466033,
},
["[DNT] Cap Disabled"] = {
466034,
},
["Respect du théâtre"] = {
466035,
},
["Haleine de chien mort-vivant"] = {
466043,
},
["Afflux concentré"] = {
466050,
},
["Brann Barbe-de-Bronze"] = {
466052,
},
["Robot"] = {
466053,
},
["Void Excursion [DNT]"] = {
466055,
},
["Changement gravitationnel"] = {
466056,
},
["Invocation de verre du Vide"] = {
466059,
},
["Explosion de morteflamme"] = {
466060,
},
["Canon à feu extrême"] = {
466067,
466068,
466069,
471703,
},
["Chapeau de gelée"] = {
466070,
},
["Invocation d’éclats du Vide"] = {
466074,
},
["name :D"] = {
466082,
},
["On Combat Proc (DNT)"] = {
466085,
466090,
466092,
1284750,
},
["Détraquement"] = {
466093,
467542,
472990,
1216193,
1216194,
1217752,
1217756,
},
["Spell: 12.0 Housing - Prototype - NPCs Interact - Ad on Aura - Play with Dog (Hufton)"] = {
466099,
},
["Charge de musquard"] = {
466101,
466102,
},
["Fracasser l’armure"] = {
466107,
},
["Bombe à la cerise"] = {
466110,
466112,
466119,
466180,
},
["Défense à jetons rouge"] = {
466114,
466162,
466163,
466184,
466281,
466292,
466360,
466363,
466399,
466439,
466450,
466458,
466461,
466478,
},
["Porter une cargaison"] = {
466115,
466567,
1223428,
},
["[DNT] Lightning Floor Visuals"] = {
466120,
1225007,
},
["AI Brains - UseStanding Breakable (DNT)"] = {
466125,
},
["[DNT] Invisible Walls Visuals"] = {
466127,
},
["[DNT]Taskmaster Captain Say Random"] = {
466130,
},
["On Quest Accept - Outcast Hizfran"] = {
466131,
466318,
},
["Gob-trotteur du Gouffre"] = {
466133,
},
["[DNT] Summon Mishi"] = {
466135,
466267,
466268,
466274,
466275,
466510,
466512,
471376,
471561,
472871,
472872,
1213888,
1213889,
1222138,
1222139,
1222171,
1222172,
1238131,
1239771,
1239772,
1240186,
1240209,
1258272,
1258274,
1292881,
1292883,
1293409,
1293410,
},
["Poser une question au chroniqueur Cho"] = {
466138,
},
["Gangroptère du gladiateur adulé"] = {
466144,
},
["Électro-anguille vicieuse"] = {
466145,
466146,
},
["Barrage de bombes bigrement balèzes"] = {
466151,
1218546,
1218550,
1218554,
1218556,
},
["Mauvais boum tardif"] = {
466153,
},
["Brûlures explosives"] = {
466154,
},
["Sacoche de sapeur"] = {
466155,
466158,
},
["[DNT] Spawn Crystal With Delay"] = {
466157,
},
["[DNT] Check Crystals"] = {
466159,
},
["Énergie résiduelle de cristal"] = {
466160,
},
["« Obus » de 1 500 livres"] = {
466165,
466185,
466204,
466248,
466251,
468190,
468200,
},
["Défense à jetons bleue"] = {
466167,
466168,
466174,
466205,
466284,
466285,
466288,
},
["Défense à jetons dorée"] = {
466170,
466171,
466176,
466209,
466238,
},
["Défense à jetons violette"] = {
466172,
466173,
466175,
466207,
466278,
466280,
},
["Bleudou"] = {
466179,
},
["Malédiction de furoncles"] = {
466182,
466186,
466187,
466191,
},
["Coup de poing tonnerre"] = {
466188,
466189,
466190,
466197,
},
["FX - Test - ScreenEffect - Brennan"] = {
466192,
},
["AI Brains - Sit Breakable (DNT)"] = {
466194,
},
["Kill Credit - Priest Ritual"] = {
466198,
474705,
474707,
},
["AI Brains - Eat  Breakable (DNT)"] = {
466201,
},
["AI Brains - Kneel - Breakable (DNT)"] = {
466202,
},
["AI Brains - Talk - Breakable (DNT)"] = {
466206,
},
["AI Brains - Idle - Breakable (DNT)"] = {
466208,
1284803,
1284809,
},
["AI Brains - Kneel + UseStanding Breakable (DNT)"] = {
466210,
},
["Canalisation d’essence du Vide"] = {
466212,
},
["AI Brains - WALean Breakable (DNT)"] = {
466213,
},
["AI Brains - Read Breakable (DNT)"] = {
466215,
},
["[DNT] Jump to hiding spot"] = {
466221,
},
["AI Brains - Fishing Breakable (DNT)"] = {
466222,
},
["Jouer au boomball"] = {
466225,
},
["Choice Menu [DNT]"] = {
466226,
},
["Drapeau de trou"] = {
466231,
},
["Clear All [DNT]"] = {
466232,
1230199,
},
["Transfert électrique"] = {
466235,
1218418,
1218419,
},
["[DNT] Cast on Player - Jump and Hide"] = {
466237,
},
["Collecte des ordures"] = {
466239,
466244,
470445,
470446,
},
["Gris"] = {
466241,
},
["Détonation focalisée"] = {
466246,
1217291,
},
["[DNT][DNT] Daily Hint Timeout"] = {
466250,
},
["[DNT][DNT] Daily Hint"] = {
466253,
},
["Repousseur 499"] = {
466260,
},
["Bombes en sombrefer"] = {
466265,
},
["[DNT][DNT] Rain"] = {
466271,
},
["[DNT] Teleport to Vol'dun"] = {
466287,
466289,
},
["Frappe explosive"] = {
466290,
},
["[DNT] Rollable Garbage"] = {
466295,
466300,
},
["[DNT] More Rubbish"] = {
466297,
},
["[DNT] Teleport to Crucible of Storms"] = {
466301,
473064,
},
["Learn Warband Map to Everywhere All At Once (DNT)"] = {
466302,
466304,
},
["Zapbolt Visual 50% Alpha [DNT]"] = {
466305,
},
["[DNT] Avoidance Warning"] = {
466306,
},
["[DNT]Barrel of Tar Kill Credit"] = {
466309,
},
["Move Spot 01  (DNT)"] = {
466310,
},
["Interrupteur du mort"] = {
466313,
466520,
},
["Fusées hautement explosives"] = {
466314,
473436,
473438,
473440,
},
["[DNT] Dormant"] = {
466315,
469698,
},
["[DNT] Show teleport option"] = {
466320,
},
["[DNT] Summon and sit in bench vehicle"] = {
466322,
466323,
1258858,
1258860,
},
["[DNT] Summon Bench"] = {
466324,
1239703,
1248059,
1289549,
},
["Retour à l’histoire"] = {
466325,
},
["Verrou électrisé"] = {
466327,
1222872,
1222876,
1222877,
1222878,
},
["Fusées jaillissantes"] = {
466338,
},
["Cartouches à fragmentation"] = {
466340,
466345,
466419,
471603,
1213156,
},
["Cartouches fusionnées"] = {
466341,
466344,
466489,
466577,
},
["Cartouches tic-tac"] = {
466342,
466578,
466580,
466581,
1223680,
1229328,
},
["Line Is Open (DNT)"] = {
466346,
},
["[DNT][DNT] Cosmetic - Hold Drink"] = {
466347,
},
["Move Spot 02  (DNT)"] = {
466348,
},
["Move Spot 03  (DNT)"] = {
466349,
},
["Move Spot 04  (DNT)"] = {
466350,
},
["Move Spot 05  (DNT)"] = {
466351,
},
["Présence radieuse"] = {
466352,
},
["Ping Line Owner (DNT)"] = {
466353,
},
["(DNT) Talk to Jazz Kill Credit"] = {
466358,
},
["Rocket Line Trigger"] = {
466359,
},
["[DNT] Idle"] = {
466361,
},
["Moment du Crépuscule"] = {
466371,
},
["Tête pensante"] = {
466376,
466679,
468927,
471055,
1215785,
1218994,
1221858,
1222407,
},
["Moxie"] = {
466377,
466385,
},
["Prendre les choses en main"] = {
466378,
466433,
},
["Pierre volcanique"] = {
466382,
470646,
470661,
470662,
470663,
470664,
470666,
},
["Arrived in Line (DNT)"] = {
466383,
},
["Portail vers K’aresh"] = {
466384,
},
["[DNT] Big Wind"] = {
466389,
},
["[DNT]Crash Lightning"] = {
466392,
},
["[UNUSED] Fire Laser"] = {
466397,
},
["Ventre plein et inspiration"] = {
466400,
},
["[DNT] Soul"] = {
466401,
},
["[DNT]Faerin Summon 1"] = {
466402,
},
["[DNT] Maw 1"] = {
466403,
},
["[DNT]Faerin Tour 1 Maintain Summons"] = {
466404,
},
["[DNT] Maw 2"] = {
466405,
},
["Move Spot 06  (DNT)"] = {
466406,
},
["[DNT]Cancel Faerin Summon 1"] = {
466407,
},
["Move Spot 07  (DNT)"] = {
466408,
},
["[DNT] Item"] = {
466409,
},
["Move Spot 08 (DNT)"] = {
466410,
},
["Move Spot 09 (DNT)"] = {
466412,
},
["Move Spot 10 (DNT)"] = {
466413,
},
["[DNT] Success"] = {
466414,
1266956,
1266958,
},
["[DNT] Spirit Satisfied"] = {
466415,
},
["Stase éphémère"] = {
466417,
466466,
},
["Line Advertisement (DNT)"] = {
466418,
466426,
},
["Fusée instable"] = {
466423,
466481,
},
["Line Holder (DNT)"] = {
466424,
},
["Hotel Line Trigger"] = {
466425,
},
["[DNT] Clear Cooldowns"] = {
466428,
},
["Morsure de Sang noir"] = {
466432,
},
["Furie-des-vents"] = {
466440,
466442,
466443,
469302,
},
["Verrou recâblé"] = {
466441,
1222871,
1222873,
1222874,
1222875,
},
["Tête pensante : Verr"] = {
466459,
},
["Tête pensante : Minh"] = {
466460,
},
["[DNT] Xal'aport"] = {
466463,
466465,
},
["Propulso-roquette instable"] = {
466464,
},
["Bottes fracasse-givre"] = {
466470,
466476,
1221079,
1223236,
1232971,
},
["[DNT]Brewston Area Trigger Kill Credit"] = {
466474,
},
["Lance fracasse-givre"] = {
466477,
466480,
1224674,
},
["[DNT]Ping Faerin when Meeting Brewston"] = {
466479,
},
["Ethereal Ghost Vis [DNT]"] = {
466482,
},
["[DNT]Bag of Parcels Spawntracking Credit"] = {
466483,
},
["[DNT] Cosmetic - Fire Wings, Small"] = {
466487,
466488,
},
["[Do not Use][DNT]Spinning Strike"] = {
466490,
466547,
466561,
466568,
466569,
466570,
466616,
468154,
},
["Main en fusion"] = {
466492,
466493,
},
["Frisson de l’hydre"] = {
466495,
},
["[ph] Detonate Bomb"] = {
466497,
},
["Mot de l’ombre : Némésis"] = {
466502,
466504,
470604,
},
["Défibrillateurs"] = {
466506,
},
["Détonation de la bombe incendiaire"] = {
466507,
},
["Doigt-pistolet furie-des-tempêtes"] = {
466508,
466509,
467253,
470245,
1221302,
1223254,
1225931,
1225933,
},
["Nuage de la tempête furieuse"] = {
466515,
466516,
466517,
468052,
471023,
471031,
},
["Phalanges d’or en fusion"] = {
466518,
466519,
467201,
},
["[DNT] Teleport to Drustvar"] = {
466522,
466523,
1238159,
1238160,
},
["Plaque de tôle"] = {
466524,
},
["Fusée à guidage gobelin"] = {
466532,
467379,
467380,
467381,
467418,
468817,
1216188,
},
["Mines rampantes instables"] = {
466536,
466537,
466538,
466539,
466540,
466541,
466573,
466597,
469061,
469062,
472061,
472339,
472446,
472458,
},
["[DNT]Speak With Citizen"] = {
466543,
},
["Ping Golem - Deliver Crates [DNT]"] = {
466548,
},
["[DNT]Guardian Faerin Leaves"] = {
466551,
},
["AI Brains - Rude (DNT)"] = {
466553,
},
["Je suis Gnome"] = {
466554,
},
["Cleanup After Cutscene FWO [DNT]"] = {
466557,
},
["[Do not Use][DNT]PH.Donut Shaped"] = {
466563,
},
["Ping Golem - Pick Up Crates [DNT]"] = {
466564,
},
["Agitation des bras"] = {
466566,
},
["Ping Golem - Open Slime Valve [DNT]"] = {
466572,
},
["Mini Funeste"] = {
466575,
},
["Mini Kaz"] = {
466576,
},
["[DNT] Check for Tichs"] = {
466582,
},
["Reset Phase + Teleport out of Vault [DNT]"] = {
466584,
},
["[DNT][DNT] Cloudy"] = {
466587,
},
["Boulon électrique"] = {
466588,
},
["Élimination des munitions explosives"] = {
466590,
466591,
466592,
},
["Lancer d’œuf"] = {
466593,
1266874,
1284661,
},
["[DNT] All Complete"] = {
466598,
},
["Portail vers les grottes du Temps"] = {
466599,
466601,
},
["Laser du Vide"] = {
466602,
},
["[ph] Void Triple Laser Line"] = {
466605,
},
["Activation…"] = {
466614,
466894,
466912,
},
["Plaque protectrice"] = {
466615,
471500,
},
["[DNT]Ping Mage to Open Portal"] = {
466617,
},
["Téléportation vers les hautes-terres Arathies"] = {
466618,
1260320,
},
["Horion de flamme"] = {
466620,
470411,
1237624,
1302158,
1307165,
},
["KCtP: Creating Portal [DNT]"] = {
466621,
},
["Worldsoul Memory Dismount [DNT]"] = {
466623,
},
["Carburant pour déchiqueteur"] = {
466628,
466644,
466649,
},
["[DNT][Do not use]Wreckless Leap"] = {
466633,
466664,
1216863,
1216864,
1216865,
1216866,
},
["[DNT] Ping Cho"] = {
466635,
468385,
468386,
472966,
},
["[DNT]Geyarah Wall Walk"] = {
466636,
},
["[DNT]Geyarah Walk Kill Credit"] = {
466637,
},
["Test Aura"] = {
466639,
1236549,
1270729,
1270730,
},
["[DNT]Faerin Summon 2"] = {
466641,
},
["[DNT]Faerin Tour 2 Maintain Summons"] = {
466642,
},
["[DNT]Cancel Faerin Summon 2"] = {
466643,
},
["Sifflet à mécano de Vexie"] = {
466646,
},
["JdR Bulle de dialogue artiste du peuple arathi"] = {
466648,
},
["Téléportation : Tanaris"] = {
466651,
},
["Robot mécano engrené"] = {
466652,
},
["Niveau du réservoir bas."] = {
466654,
},
["Réservoir vide"] = {
466656,
473531,
1214332,
},
["Barrage de fusées du Vide"] = {
466657,
466659,
466660,
466661,
},
["Botté"] = {
466665,
},
["[Do not Use][DNT]PH.Cone"] = {
466667,
466702,
466714,
467733,
469669,
},
["Champ de ferraille 9001"] = {
466671,
},
["Vortex du champ de ferraille"] = {
466673,
},
["Portail vers la vallée Chantorage"] = {
466678,
},
["Maison de cartes"] = {
466680,
466681,
},
["Temps des courses : Sprint à réaction"] = {
466683,
},
["Temps des courses : Face à la Pile"] = {
466684,
},
["Temps des courses : Retour à la Recyclerie"] = {
466685,
},
["Temps des courses : Course à la fortune"] = {
466686,
},
["Tenue explosive chromebustible"] = {
466693,
466810,
1217184,
},
["Slime Spout [DNT]"] = {
466694,
},
["Faceless One [DNT]"] = {
466696,
472211,
472212,
1215309,
},
["Ping Golem - Defend Gart[DNT]"] = {
466697,
},
["[DNT]Leaving Fight STRING ID"] = {
466698,
},
["Ping Golem - Follow [DNT]"] = {
466699,
},
["Charge d’écho"] = {
466700,
},
["[DNT]Danath Start Conversation"] = {
466701,
},
["[DNT]Cancel Faerin Summon After Fight"] = {
466705,
},
["Phase 2"] = {
466706,
1224404,
1224405,
1272966,
1280127,
1293480,
1293481,
},
["Propulsion jusqu’au marché de produits exotiques"] = {
466707,
470853,
},
["[DNT]Ping Guardian Faerin"] = {
466708,
},
["Dieu très ancien"] = {
466712,
467277,
467284,
472348,
1237902,
},
["[DNT] K'aresh Trust Renown Unlock"] = {
466720,
},
["Totem sentinelle"] = {
466721,
466724,
466910,
466922,
466997,
467010,
471707,
471718,
473632,
473633,
474294,
474297,
474300,
474696,
},
["Dérouillée !"] = {
466722,
468026,
470405,
1221231,
},
["Bain de détritus"] = {
466725,
466737,
466742,
466743,
},
["Conversation send if Condition Met [DNT]"] = {
466727,
467398,
467515,
1216768,
1216903,
1220523,
1223609,
1224578,
},
["[DNT] Leave"] = {
466729,
},
["Voie du fidèle"] = {
466732,
466734,
466735,
466736,
467321,
471455,
471456,
472234,
472259,
1233662,
1237819,
},
["[DNT]Thoradin's Wall Send Event"] = {
466741,
},
["[DNT]Danath Faerin Wall Tracker Kill Credit"] = {
466744,
},
["Choc de la casse"] = {
466750,
},
["Chaleur diffusée"] = {
466751,
466752,
1216775,
1228032,
},
["Briser l’entrée de la grotte"] = {
466755,
},
["Kill Credit: Cave Collapse DNT"] = {
466757,
},
["Escapade gobeline"] = {
466758,
},
["Lancement de la bêta"] = {
466765,
},
["Ensemble : couvre-chef de minuit de rôdeur"] = {
466766,
},
["[ph] Intermission Start Push"] = {
466767,
466780,
1225050,
},
["Jeton de casino rouge"] = {
466768,
466770,
},
["Communicateur de Ve’nari"] = {
466769,
466817,
467242,
467243,
},
["JdR Bulle de dialogue d’Angorla"] = {
466773,
},
["Ensemble : couvre-chef azur de rôdeur"] = {
466775,
},
["Ensemble : couvre-chef sépia de rôdeur"] = {
466776,
},
["Ensemble : couvre-chef herbeux de rôdeur"] = {
466777,
},
["Ensemble : couvre-chef nuageux de rôdeur"] = {
466778,
},
["Ensemble : couvre-chef profond de rôdeur"] = {
466779,
},
["Ensemble : couvre-chef de camouflage de rôdeur"] = {
466781,
},
["Ensemble : couvre-chef brique de rôdeur"] = {
466782,
},
["Ensemble : couvre-chef vif de rôdeur"] = {
466783,
},
["Ensemble : couvre-chef délavé de rôdeur"] = {
466784,
},
["Ensemble : couvre-chef glacé de rôdeur"] = {
466785,
},
["Ensemble : couvre-chef rose de rôdeur"] = {
466786,
},
["Ensemble : couvre-chef carotte de rôdeur"] = {
466787,
},
["Jeton de casino bleu"] = {
466788,
466795,
},
["Ensemble : couvre-chef rosé de rôdeur"] = {
466789,
},
["Ensemble : couvre-chef prune de rôdeur"] = {
466790,
},
["Ensemble : couvre-chef cramoisi de rôdeur"] = {
466791,
},
["Ensemble : couvre-chef pourpre de rôdeur"] = {
466792,
},
["Ensemble : couvre-chef aquatique de rôdeur"] = {
466793,
},
["Ensemble : couvre-chef neigeux de rôdeur"] = {
466796,
},
["Ensemble : couvre-chef ensoleillé de rôdeur"] = {
466797,
},
["Jeton de casino violet"] = {
466798,
466801,
},
["Jeton de casino doré"] = {
466803,
466805,
},
["Griffon forgé par le chaos"] = {
466811,
},
["Hippogriffe forgé par le chaos"] = {
466812,
},
["[DNT]Phase Out Marrin Conversation"] = {
466813,
466816,
},
["[DNT]Phase Out Faerin Gives Chase"] = {
466814,
466818,
},
["[DNT]Start Marrin Conversation"] = {
466815,
},
["[DNT] Ping Guardian Earthen"] = {
466822,
472058,
},
["Fioles expérimentales"] = {
466825,
466828,
466829,
466830,
466833,
466839,
466844,
466847,
466848,
},
["[DNT] Debug Active Bikers"] = {
466826,
},
["Ping Golem - Golem Breaks [DNT]"] = {
466831,
},
["Start Conversation + Ping Guardian [DNT]"] = {
466832,
},
["Barrage foudroyant"] = {
466834,
466955,
},
["Aile de l’effroi forgée par le chaos"] = {
466838,
},
["Coursier du vent forgé par le chaos"] = {
466845,
},
["Usure impétueuse"] = {
466846,
},
["L’équipe de nettoyage"] = {
466849,
},
["Je suis dans le groupe !"] = {
466854,
},
["Lumières !"] = {
466855,
474164,
474173,
474177,
474178,
},
["Techno de pointe"] = {
466860,
1215218,
1218318,
},
["[DNT]Cancel Combat Phase"] = {
466861,
},
["[ph] Beam Trigger"] = {
466862,
},
["Summon Invasive Worms [DNT]"] = {
466864,
},
["Chant résonnant"] = {
466866,
},
["Spécialisation aviaire"] = {
466867,
},
["Marque de repérage"] = {
466872,
471429,
1215057,
1219616,
1223759,
},
["Ajouter l’affixe Marché de Xal’atath : Sublimation à la clé mythique"] = {
466873,
},
["Ajouter l’affixe Marché de Xal’atath : Lié par le Vide à la clé mythique"] = {
466874,
},
["Ajouter l’affixe Marché de Xal’atath : oubli à la clé mythique"] = {
466875,
},
["Ajouter l’affixe Marché de Xal’atath : dévorer à la clé mythique"] = {
466876,
},
["Couvert de gelée !"] = {
467252,
},
["Ajouter l’affixe Ruse de Xal’atath à la clé mythique"] = {
466877,
},
["Bourrasque maritime"] = {
466878,
466893,
},
["Ajouter l’affixe Péril de prétendant à la clé mythique"] = {
466879,
},
["[DNT] Floating Projections Bronze Effects"] = {
466884,
},
["Flux de Sang noir"] = {
466889,
467031,
},
["Explosion A.T.O.M.I.K."] = {
466892,
466957,
},
["Plus de mécatriancloches"] = {
466897,
},
["Chœurs"] = {
466898,
},
["Spell Cast if Condition Met [DNT]"] = {
466899,
467244,
474043,
474202,
1225180,
1225184,
1225185,
},
["Opérations routières"] = {
466900,
},
["Hurlement de traqueur"] = {
466904,
},
["Perte de repères sur la réalité"] = {
466905,
},
["Stimulant"] = {
466908,
466929,
},
["PAS DE RAPPEL"] = {
466911,
466915,
470469,
},
["Œil de lanceur de runes"] = {
466916,
466917,
470857,
470864,
470865,
470892,
471858,
472051,
473750,
473751,
},
["[DNT] Floating Projections Area Trigger"] = {
466923,
467067,
},
["Appareil A.T.O.M.I.K."] = {
466925,
466927,
467520,
},
["Kill credit [DNT]"] = {
466928,
1214242,
1219736,
1272184,
},
["[ph] Stop Belt Periodic"] = {
466933,
},
["Coup rejoué"] = {
466934,
},
["[Do not Use][DNT]Ferocious Groundbreaker"] = {
466935,
468196,
471730,
471748,
471848,
},
["Jouer la scène [GTS]"] = {
466936,
},
["Téléporteur d’urgence"] = {
466946,
},
["Abandon !"] = {
466949,
},
["[DNT]Update Phase Self"] = {
466952,
},
["[DNT]Phase out Faerin"] = {
466953,
},
["Ego sous contrôle"] = {
466956,
466958,
467011,
1222542,
1223995,
1225926,
},
["Décharge défectueuse"] = {
466961,
466979,
466984,
466989,
467020,
467044,
467048,
467075,
467108,
467113,
467123,
467131,
467133,
},
["[DNT] Maintain Phase"] = {
466962,
},
["Phalanges d’or"] = {
466976,
},
["JdR Bulle de dialogue d’artiste du peuple gobelin"] = {
466988,
},
["[DNT]Ready 1H Breakable"] = {
466993,
},
["Impulsion vaseuse"] = {
466994,
467000,
},
["Accept Gazlowe Quest [DNT]"] = {
466995,
},
["Launch Quest [DNT] NOT USED"] = {
466996,
},
["[DNT]Flagging Loyalist"] = {
466998,
},
["[DNT]Frightened Citizen"] = {
466999,
},
["[DNT]Destroy Weapon Caches"] = {
467001,
},
["Esprit fébrile"] = {
467006,
467224,
468414,
1215055,
},
["Ping Golem - Into Workshop[DNT]"] = {
467009,
},
["[DNT] Stone"] = {
467014,
},
["[DNT] Collect Legal Papers"] = {
467016,
},
["[DNT] Collect Legal Book"] = {
467017,
},
["[DNT] Collect Battle Plan"] = {
467018,
},
["[DNT] Moving Stone"] = {
467019,
},
["[DNT]Ambush Faerin Phase"] = {
467022,
},
["Generic - Alpha 0% [DNT]"] = {
467023,
},
["Transport de Kaja’Cola"] = {
467024,
1214434,
1214698,
1214699,
1214700,
1214703,
1214705,
1214707,
1248402,
},
["Grenade goblomagnétique rebondissante"] = {
467026,
1215588,
1215594,
1215598,
1215627,
1215659,
1215795,
1215796,
1215797,
1215798,
1215799,
1215800,
1219018,
},
["[DNT]Phase Out Ambush"] = {
467027,
},
["Matrice de conversion d’impact"] = {
467029,
1215304,
1215308,
1215341,
1215359,
1215426,
1215530,
1215542,
1215587,
1215631,
1215861,
1215863,
1215864,
1215919,
1215921,
1215928,
1216075,
},
["Feu d’œuf"] = {
467032,
},
["RAID-R @ 8UT1N"] = {
467033,
468187,
468233,
473679,
1213486,
1213487,
1213488,
1213493,
1213494,
1213495,
1219068,
},
["Bombe mortelle gobeline à technologie inversée"] = {
467034,
1214930,
1214932,
1214972,
1214975,
1214994,
1215105,
1215106,
1215107,
1215108,
1215109,
1215110,
1215111,
1215112,
1215114,
1215115,
1215116,
1215117,
1215118,
1215119,
1215120,
},
["Aimant beaucoup trop grand"] = {
467035,
1215268,
1215273,
1215942,
1215946,
1215947,
1215948,
1215950,
1215951,
},
["Dispositif de fusées bioalimenté"] = {
467036,
1214882,
1216676,
1216677,
1216678,
1216680,
1216681,
1216682,
},
["Puce d’augmentation pistée"] = {
467037,
1214502,
1214796,
1214802,
1214814,
1214827,
1214902,
1214903,
1214904,
1214905,
1214906,
1214907,
1227114,
},
["[DNT] Push Loot: Decoded Notes"] = {
467039,
},
["Transporter des détritus (Gobelin)"] = {
467043,
},
["Flaque glissante"] = {
467046,
467051,
},
["Protection crustacée supérieure"] = {
467054,
},
["Modify Aura Stacks [DNT]"] = {
467062,
},
["Ego contrôlé"] = {
467064,
1220835,
},
["Imprégnation d’énergie"] = {
467068,
467098,
},
["Cristal de drain"] = {
467069,
},
["Dernières cendres"] = {
467070,
},
["Rejoindre la cour"] = {
467071,
467072,
467074,
471039,
},
["Aéronef : couleur de la coque 1 – verte"] = {
467076,
},
["Livraison de colis de Ve’nari"] = {
467078,
},
["Aéronef : partie supérieure 1 – Ballon"] = {
467080,
},
["Aéronef : avant 1 – Harpon"] = {
467081,
},
["Aéronef : arrière 1 – Conduites"] = {
467082,
},
["Aéronef : ailes 1 – Lance-flammes"] = {
467083,
},
["Tenue de combat liée au bataillon de vétérans"] = {
467089,
1224320,
},
["Campement de bataillon : sanctuaire Noctechute"] = {
467092,
},
["Tension résiduelle"] = {
467094,
467128,
1216966,
1217120,
1217122,
1217126,
1219022,
},
["Réparation du cristal"] = {
467095,
},
["Méca-Gouffre 7001"] = {
467097,
},
["[DNT]Flagging Soldier Visual"] = {
467102,
},
["[DNT]Ready 1H Aura"] = {
467110,
},
["Enchâsser l’anneau"] = {
467111,
},
["Kill Credit: Socket Ring"] = {
467112,
},
["[DNT] Kill Credit: Unsocket Ring"] = {
467114,
},
["Dessertir l’anneau"] = {
467115,
},
["Gardien d’Alaenra"] = {
467118,
467119,
},
["Produits chimiques éternels"] = {
467121,
467124,
467138,
},
["[DNT] Dead"] = {
467122,
1256365,
1271891,
},
["Sans-visage"] = {
467134,
},
["After Supply Crate, Ping Nearby Creature [DNT]"] = {
467139,
},
["Éclair surchargé"] = {
467148,
467149,
467150,
},
["Titre des célébrations de bronze : féru ou férue de Classic"] = {
467151,
},
["Titre des célébrations de bronze : féru ou férue de l’Outreterre"] = {
467152,
},
["Titre des célébrations de bronze : féru ou férue du Norfendre"] = {
467153,
},
["Titre des célébrations de bronze : féru ou férue du Cataclysme"] = {
467154,
},
["Titre des célébrations de bronze : féru ou férue de la Pandarie"] = {
467155,
},
["Titre des célébrations de bronze : féru ou férue de Draenor"] = {
467156,
},
["Titre des célébrations de bronze : féru ou férue des îles Brisées"] = {
467157,
},
["Titre des célébrations de bronze : féru ou férue de Zandalar"] = {
467158,
},
["Titre des célébrations de bronze : féru ou férue de Kul Tiras"] = {
467159,
},
["Titre des célébrations de bronze : féru ou férue de l’Ombreterre"] = {
467160,
},
["Titre des célébrations de bronze : féru ou férue des îles aux Dragons"] = {
467161,
},
["[DNT] Stink Smoke"] = {
467163,
},
["[DNT] Sparklesmoke"] = {
467164,
},
["[DNT] Aggro Enemy"] = {
467165,
471559,
1246255,
},
["Barrage de martèlement osseux"] = {
467168,
467169,
467170,
467171,
467172,
467173,
467174,
467175,
},
["Service en cours"] = {
467178,
467179,
467180,
},
["Échec du forçage"] = {
467185,
},
["Tenter de forcer"] = {
467186,
},
["[DNT] Dramatic Failure"] = {
467187,
},
["Un œuf ?"] = {
467188,
},
["[DNT] Bird's Tail Complete"] = {
467196,
},
["[DNT] Show Complete"] = {
467197,
},
["Botanist Ping (DNT)"] = {
467200,
},
["Or dégoulinant"] = {
467202,
},
["Règne en fusion"] = {
467210,
467212,
467213,
467215,
},
["Rapide comme la chasse"] = {
467222,
1215315,
1215316,
},
["Or solide"] = {
467225,
},
["Déposer dans le pot"] = {
467228,
},
["Queen in a Jar [DNT]"] = {
467229,
},
["Tir de dés"] = {
467231,
},
["Summon Queen [DNT]"] = {
467232,
},
["Ténèbres criblées"] = {
467234,
467236,
467238,
},
["[DNT]Healing Potion Kill Credit"] = {
467240,
},
["[DNT] Cosmetic - Sleep Zzz Breakable Death Anim"] = {
467245,
},
["Remise assassine"] = {
467246,
467247,
},
["Cachet de brise-sort"] = {
467248,
},
["Monsieur Requinque"] = {
467250,
467251,
474743,
474753,
},
["[DNT] Cosmetic Fel Transform"] = {
467254,
},
["Sanity Decrease (DNT)"] = {
467256,
467257,
467258,
},
["Annuler Perte de repères sur la réalité"] = {
467261,
},
["Baisse de l’insanité"] = {
467262,
},
["Déchirure d’insanité"] = {
467272,
},
["Frappes dévastatrices"] = {
467274,
},
["Victoire explosive"] = {
467285,
467292,
},
["Propulseur personnel expérimental"] = {
467294,
467295,
469806,
469807,
469809,
469820,
1216418,
},
["[DNT] Cyan Beam"] = {
467296,
},
["Protection (DNT)"] = {
467298,
},
["[DNT]Signet Ring Answer Kill Credit"] = {
467299,
},
["Utilisation de l’invention !"] = {
467300,
},
["Invocation spectrale"] = {
467302,
467313,
},
["Totalement ouvert !"] = {
467303,
1215801,
},
["[DNT] FX - Hype Hustle!"] = {
467305,
},
["Coup de pied du vent impétueux"] = {
467307,
468179,
1250554,
1250566,
1269159,
},
["Create Invention [DNT]"] = {
467308,
},
["[DNT]Refuge Joseph Say Random"] = {
467311,
},
["Nourrir la reine"] = {
467314,
},
["[DNT] Debug - Blaring Drop"] = {
467315,
},
["Renforcement de jade"] = {
467316,
467317,
},
["Réaction incorporelle"] = {
467319,
},
["[DNT]Alveria STOP PLEASE"] = {
467322,
},
["[DNT]Alveria CALM YOURSELF"] = {
467323,
},
["Affliction fantomatique"] = {
467327,
467336,
467337,
467338,
467391,
},
["Ping Pitz - Golem Breaks [DNT]"] = {
467339,
},
["[DNT] Knife"] = {
467340,
},
["Ingredient B - Invention [DNT]"] = {
467342,
},
["[DNT] Lorewalking Teleport to Capital"] = {
467344,
1238290,
},
["Cartouches"] = {
467371,
467372,
1230346,
},
["[DNT] Forging Hammer"] = {
467377,
},
["Placer l’appât du Vide"] = {
467384,
},
["Boîte à outils terrestre"] = {
467392,
},
["Explosion de boss du Vide"] = {
467393,
},
["Gob-planeur"] = {
467395,
},
["[DNT] Battlefield Creature LOD Cover Spell"] = {
467396,
},
["Bannissement impératif"] = {
467397,
467433,
467434,
467517,
473681,
},
["[DNT] Demon"] = {
467402,
},
["Traçage du signal"] = {
467406,
467408,
470518,
470519,
1218636,
1219648,
},
["[DNT] Enforce LOD 1 - Allow Dead"] = {
467416,
},
["[DNT] Enforce LOD 2 - Allow Dead"] = {
467417,
},
["Traqueur capturé"] = {
467420,
},
["Creeper Lasso: Area Trigger Dummy"] = {
467421,
},
["Lasso de rampant : sort d’interaction"] = {
467429,
},
["[DNT] Abandoned"] = {
467435,
},
["Un autre atterrissage réussi"] = {
467436,
467438,
467439,
467462,
},
["[DNT] Scenario Completed Aura"] = {
467440,
},
["Chaussures en ciment"] = {
467441,
1219399,
1219400,
},
["Invocation de Cho impossible"] = {
467455,
},
["[DNT] Scenario - Show Player Score"] = {
467456,
},
["Anneaux de feu"] = {
467458,
467463,
467464,
},
["Invocation d’un méca-Gouffre 7001"] = {
467465,
467470,
},
["Monsieur Traque-et-Tient"] = {
467469,
467485,
1215637,
},
["Youpi !"] = {
467481,
},
["Boîte à cristal arathie"] = {
467490,
},
["Déflagration précise"] = {
467492,
},
["Nettoyarr haute pression"] = {
467496,
467618,
1220433,
},
["Destruction de masse"] = {
467497,
1215733,
1249423,
1249424,
1249425,
1249433,
1249449,
1249453,
1251237,
},
["Écrasement sonique"] = {
467501,
467510,
467560,
467564,
467565,
},
["Barbouilleur à cible A.T.O.M.I.K."] = {
467516,
471518,
},
["Drop tonitruant"] = {
467537,
467580,
467583,
467584,
467991,
467992,
473260,
1217928,
},
["Voie du moulin à eau"] = {
467546,
},
["Voie de la raffinerie d’azérite"] = {
467553,
467555,
},
["[DNT]Ping Faerin Soldier and Beggar (LAG)"] = {
467556,
},
["[DNT]Ping Faerin Sermon"] = {
467557,
},
["Dynamo"] = {
467558,
},
["[DNT] Anima Echo w/ Sparkles"] = {
467569,
},
["[DNT] Debug - Clear Mythic Shield"] = {
467573,
},
["Nuage écœurant"] = {
467574,
467576,
},
["11.0.7 Void Zone – Player Control – Take the Reins"] = {
467579,
},
["Éclat de Vide instable"] = {
467585,
467587,
},
["Lancer la campagne des chroniques des Elfes"] = {
467590,
467591,
467592,
1214128,
1229053,
1285851,
},
["Détonation d’éclat de Vide"] = {
467594,
},
["Piétinement de zombie"] = {
467596,
467597,
},
["Torche ombreforge"] = {
467601,
467607,
467622,
},
["Canon à son"] = {
467602,
467606,
467615,
469380,
},
["[DNT] Laser Temp Cosmetics"] = {
467610,
},
["Barrière mentale"] = {
467616,
},
["[DNT] Spellvis for Scent Trail"] = {
467617,
},
["[DNT] End of Any Story"] = {
467625,
},
["Prêt à lacérer"] = {
467626,
467628,
},
["[DNT] End of Story 01"] = {
467627,
},
["[DNT] End of Story 02"] = {
467629,
},
["[DNT] End of Story 03"] = {
467630,
},
["Vision éthérée"] = {
467633,
467634,
467636,
},
["Doubler la mise"] = {
467635,
},
["Épine infectieuse"] = {
467637,
467638,
467641,
},
["Brasero d’Ombreforge"] = {
467640,
467643,
467645,
467649,
469950,
},
["Le son de la cloche"] = {
467644,
1232992,
},
["[Do not use][DNT]Whirlwind"] = {
467648,
467653,
467701,
468967,
471719,
471743,
},
["[DNT] Aggro Collector"] = {
467658,
},
["[DNT] Warning Collector"] = {
467660,
},
["Avertissement renversant"] = {
467662,
},
["Avertissement du collectionneur"] = {
467664,
},
["Ensemble : armure de l’aspirant écarlate en étoffe"] = {
467668,
},
["Ensemble : armure de l’aspirant écarlate en cuir"] = {
467669,
},
["Ensemble : cotte de mailles de l’aspirant écarlate"] = {
467670,
},
["Ensemble : armure de plaques de l’aspirant écarlate"] = {
467671,
},
["Ensemble : armure de chevalier de la mort du gladiateur écarlate"] = {
467672,
},
["Ensemble : armure de chasseur de démons du gladiateur écarlate"] = {
467673,
},
["Ensemble : armure de druide du gladiateur écarlate"] = {
467674,
},
["Ensemble : armure d’évocateur du gladiateur écarlate"] = {
467675,
},
["Ensemble : armure de chasseur du gladiateur écarlate"] = {
467676,
},
["Ensemble : armure de mage du gladiateur écarlate"] = {
467677,
},
["Ensemble : armure de moine du gladiateur écarlate"] = {
467678,
},
["Ensemble : armure de paladin du gladiateur écarlate"] = {
467679,
},
["Ensemble : armure de prêtre du gladiateur écarlate"] = {
467680,
},
["Ensemble : armure de voleur du gladiateur écarlate"] = {
467681,
},
["Ensemble : armure de chaman du gladiateur écarlate"] = {
467682,
},
["Ensemble : armure de démoniste du gladiateur écarlate"] = {
467683,
},
["Ensemble : armure de guerrier du gladiateur écarlate"] = {
467684,
},
["Ensemble d’élite : armure de chevalier de la mort du gladiateur écarlate"] = {
467685,
},
["Ensemble d’élite : armure de chasseur de démons du gladiateur écarlate"] = {
467686,
},
["Ensemble d’élite : armure de druide du gladiateur écarlate"] = {
467687,
},
["Ensemble d’élite : armure d’évocateur du gladiateur écarlate"] = {
467688,
},
["Ensemble d’élite : armure de chasseur du gladiateur écarlate"] = {
467689,
},
["Ensemble d’élite : armure de mage du gladiateur écarlate"] = {
467690,
},
["Ensemble d’élite : armure de moine du gladiateur écarlate"] = {
467691,
},
["Ensemble d’élite : armure de paladin du gladiateur écarlate"] = {
467692,
},
["Ensemble d’élite : armure de prêtre du gladiateur écarlate"] = {
467693,
},
["Ensemble d’élite : armure de voleur du gladiateur écarlate"] = {
467694,
},
["Ensemble d’élite : armure de chaman du gladiateur écarlate"] = {
467695,
},
["Ensemble d’élite : armure de démoniste du gladiateur écarlate"] = {
467696,
},
["Ensemble d’élite : armure de guerrier du gladiateur écarlate"] = {
467697,
},
["Arsenal : armes de l’aspirant écarlate"] = {
467698,
},
["Arsenal : armes du gladiateur écarlate"] = {
467699,
},
["Arsenal d’élite : armes du gladiateur écarlate"] = {
467700,
},
["Combinaison mécanique ZX-11100"] = {
467705,
},
["[DNT]Refuge Point Entrance Kill Credit"] = {
467707,
},
["Creusage farceur"] = {
467709,
},
["[DNT]Aelthayste Walk Event"] = {
467710,
},
["Frappe vertueuse"] = {
467717,
},
["Flèches sinistres"] = {
467718,
467749,
},
["Enregistrer les données"] = {
467726,
467727,
467728,
467729,
},
["File d’attente pour le mécanolézard"] = {
467734,
467744,
},
["Canonisation"] = {
467750,
467759,
467761,
},
["Déploiement de taupe mécanique"] = {
467755,
467756,
467757,
467758,
469955,
471465,
},
["[DNT] Debug - Spawn TRAP (Zero Power)"] = {
467760,
},
["Lanterne de Vrykul égaré"] = {
467767,
472360,
},
["[DNT] Debug - Spawn TRAP (Half Power)"] = {
467770,
},
["Vigueur vertueuse"] = {
467771,
},
["Nouveau compagnon de Gouffre"] = {
467772,
},
["Traque pieuse"] = {
467773,
467779,
467780,
1224540,
1224541,
},
["Coup de poing en fusion de Capo"] = {
467774,
473626,
},
["Équipe de Fusendo"] = {
467775,
1221293,
},
["Travail terminé !"] = {
467776,
},
["Équipe de Torq"] = {
467783,
1221300,
},
["Pylône surmultiplicateur"] = {
467784,
1215531,
1215548,
1215556,
1215807,
1215819,
1215820,
1215822,
1215823,
1215824,
1222985,
1222986,
1222987,
},
["File d’attente pour le gorille"] = {
467785,
},
["Summon Scene (DNT)"] = {
467786,
},
["[DNT] Debug - Spawn TRAP (Near MAX Power)"] = {
467791,
},
["[DNT] Lorewalking Teleport to Drustvar"] = {
467795,
},
["Téléportation : le moulin à eau"] = {
467798,
},
["Incinerator"] = {
467802,
467811,
467817,
467822,
},
["Invocation d’une raie de mana"] = {
467806,
},
["Invocation d’un traqueur dimensionnel"] = {
467807,
},
["Lier la clé mythique au donjon Opération Vannes ouvertes"] = {
467808,
},
["[DNT] Lorewalking Teleport to Freehold"] = {
467812,
},
["Charge interceptrice"] = {
467815,
1277785,
},
["[Do not Use][DNT]Chase"] = {
467816,
},
["[DNT] Lorewalking Teleport to Vol'dun"] = {
467825,
},
["11.0.7 Void Zone – Immobilize"] = {
467838,
},
["Summon Golem[DNT]"] = {
467842,
},
["[DNT] Echo Area Visual"] = {
467843,
},
["[DNT] Summon Xal'atath"] = {
467850,
},
["Tenir une bombe de Vide"] = {
467851,
},
["[ph] Detonate Void Bomb"] = {
467854,
},
["Faction Override - Horde (DNT)"] = {
467855,
},
["[DNT] Void Sapperbot - Spawn Cosmetics"] = {
467856,
},
["Reprendre les rênes"] = {
467857,
467859,
},
["Lessive Blanc-du-Jour"] = {
467860,
467865,
467872,
467874,
467979,
467984,
},
["Âme des Dragons"] = {
467861,
},
["Bataille de nourriture"] = {
467862,
467876,
},
["Danse des abeilles"] = {
467867,
467977,
467980,
},
["Piège de paria du désert"] = {
467869,
},
["[DNT] Kill Guard"] = {
467878,
},
["[DNT] Arcane Shot Cosmetic - Impact"] = {
467881,
},
["Appel de mort-vivant"] = {
467886,
468018,
468022,
},
["Miam miam"] = {
467887,
},
["Charge pénitente"] = {
467890,
467915,
1300843,
1300849,
1300850,
1300851,
1301141,
},
["[DNT] Wind Dissolve + Transform Invis Stalker"] = {
467893,
},
["Antorus, le Trône ardent"] = {
467894,
},
["Zone d’antigravité"] = {
467895,
467898,
},
["Corde d’ébène"] = {
467897,
},
["Fan ultime de Fusendo"] = {
467901,
},
["Fan ultime de Torq"] = {
467903,
},
["RENFORCEMENT"] = {
467904,
467905,
},
["Vide purulent"] = {
467907,
},
["Poudre sinistre"] = {
467911,
467912,
467913,
467914,
467922,
472084,
},
["Bain de poison"] = {
467918,
},
["Coffre de voiture de sport"] = {
467920,
},
["Devoir ravivé"] = {
467921,
467932,
467933,
},
["Dissipation de faille du Vide"] = {
467923,
},
["Fil alimenté"] = {
467926,
467927,
467928,
468021,
472982,
472988,
472993,
473005,
473020,
},
["Décharge d’électricité"] = {
467930,
1310599,
},
["Eau durable"] = {
467931,
},
["Tempête purificatrice"] = {
467935,
468546,
},
["Mécanolézard vaincu"] = {
467940,
},
["Ensemble : armure de l’aspirant d’obsidienne en étoffe"] = {
467943,
},
["Ensemble : armure de l’aspirant d’obsidienne en cuir"] = {
467944,
},
["Ensemble : cotte de mailles de l’aspirant d’obsidienne"] = {
467945,
},
["Ensemble : armure de plaques de l’aspirant d’obsidienne"] = {
467946,
},
["Ensemble : armure de chevalier de la mort du gladiateur d’obsidienne"] = {
467947,
},
["Ensemble : armure de chasseur de démons du gladiateur d’obsidienne"] = {
467948,
},
["Ensemble : armure de druide du gladiateur d’obsidienne"] = {
467949,
},
["Ensemble : armure d’évocateur du gladiateur d’obsidienne"] = {
467950,
},
["Ensemble : armure de chasseur du gladiateur d’obsidienne"] = {
467951,
},
["Ensemble : armure de mage du gladiateur d’obsidienne"] = {
467952,
},
["Ensemble : armure de moine du gladiateur d’obsidienne"] = {
467953,
},
["Ensemble : armure de paladin du gladiateur d’obsidienne"] = {
467954,
},
["Ensemble : armure de prêtre du gladiateur d’obsidienne"] = {
467955,
},
["Ensemble : armure de voleur du gladiateur d’obsidienne"] = {
467956,
},
["Ensemble : armure de chaman du gladiateur d’obsidienne"] = {
467957,
},
["Ensemble : armure de démoniste du gladiateur d’obsidienne"] = {
467958,
},
["Ensemble : armure de guerrier du gladiateur d’obsidienne"] = {
467959,
},
["Ensemble d’élite : armure de chevalier de la mort du gladiateur d’obsidienne"] = {
467960,
},
["Ensemble d’élite : armure de chasseur de démons du gladiateur d’obsidienne"] = {
467961,
},
["Ensemble d’élite : armure de druide du gladiateur d’obsidienne"] = {
467962,
},
["Ensemble d’élite : armure d’évocateur du gladiateur d’obsidienne"] = {
467963,
},
["Ensemble d’élite : armure de chasseur du gladiateur d’obsidienne"] = {
467964,
},
["Ensemble d’élite : armure de mage du gladiateur d’obsidienne"] = {
467965,
},
["Ensemble d’élite : armure de moine du gladiateur d’obsidienne"] = {
467966,
},
["Ensemble d’élite : armure de paladin du gladiateur d’obsidienne"] = {
467967,
},
["Ensemble d’élite : armure de prêtre du gladiateur d’obsidienne"] = {
467968,
},
["Ensemble d’élite : armure de voleur du gladiateur d’obsidienne"] = {
467969,
},
["Ensemble d’élite : armure de chaman du gladiateur d’obsidienne"] = {
467970,
},
["Ensemble d’élite : armure de démoniste du gladiateur d’obsidienne"] = {
467971,
},
["Ensemble d’élite : armure de guerrier du gladiateur d’obsidienne"] = {
467972,
},
["Vérifier l’emplacement"] = {
468243,
468244,
468419,
468420,
468423,
468424,
},
["Arsenal : armes du gladiateur d’obsidienne"] = {
467973,
467974,
},
["s[DNT] chloe movement force test"] = {
467981,
},
["Sauvetage du juge Landro"] = {
467985,
467986,
468007,
468010,
1223583,
},
["Déguisement de gangster de Terremine"] = {
467987,
},
["[DNT] Codex Spawn Cosmetic Visual"] = {
467989,
},
["Gorille vaincu"] = {
467993,
},
["Ruée bouillonnante"] = {
468002,
},
["[DNT] Sonic Screen FX"] = {
468004,
470394,
},
["Arsenal d’élite : armes du gladiateur d’obsidienne"] = {
468006,
},
["[DNT] Codex Overloaded Cosmetic Visual"] = {
468011,
468014,
468015,
468020,
},
["<DNT> Trading Post Credit"] = {
468013,
},
["Missile dorsal"] = {
468016,
},
["Rune liée à la tempête de lanceur de runes"] = {
468033,
472636,
472637,
},
["Orbe de courbevague sombreflux"] = {
468034,
472336,
472337,
},
["Crâne de pirate maudit"] = {
468035,
472228,
472232,
},
["[DNT] Chromie Stabilize Codex"] = {
468036,
},
["Sacoche triomphale d’écus gravés de Terremine"] = {
468040,
},
["Ping Bees (DNT)"] = {
468042,
},
["[DNT] Chromie Maintains Codex: Chromie"] = {
468043,
},
["Paquet festif d’écus runiques de Terremine"] = {
468045,
},
["[DNT] Trading Post Credit"] = {
468047,
1219007,
1288423,
1288435,
},
["Ping Bees Done (DNT)"] = {
468051,
},
["Hurlement de ralliement"] = {
468053,
468059,
468070,
468134,
468221,
469804,
469832,
470867,
472043,
472044,
472045,
472046,
1251211,
1251464,
1251472,
1283271,
},
["Grappin gobelin"] = {
468063,
468064,
},
["Magnétoméca d’as de la casse"] = {
468068,
},
["Bond arrière"] = {
468073,
},
["Sauter du Zeppelin"] = {
468081,
},
["[DNT] Send Event - Q02 Accepted"] = {
468082,
},
["[DNT] Beckon"] = {
468083,
},
["Ensemble : armure de l’aspirant verdoyant en étoffe"] = {
468085,
},
["Ensemble : armure de l’aspirant verdoyant en cuir"] = {
468086,
},
["Ensemble : cotte de mailles de l’aspirant verdoyant"] = {
468087,
},
["Ensemble : armure de plaques de l’aspirant verdoyant"] = {
468088,
},
["Ensemble : armure de chevalier de la mort du gladiateur verdoyant"] = {
468089,
},
["Ensemble : armure de chasseur de démons du gladiateur verdoyant"] = {
468090,
},
["Ensemble : armure de druide du gladiateur verdoyant"] = {
468091,
},
["Ensemble : armure d’évocateur du gladiateur verdoyant"] = {
468092,
},
["Ensemble : armure de chasseur du gladiateur verdoyant"] = {
468093,
},
["Ensemble : armure de mage du gladiateur verdoyant"] = {
468094,
},
["Ensemble : armure de moine du gladiateur verdoyant"] = {
468095,
},
["Ensemble : armure de paladin du gladiateur verdoyant"] = {
468096,
},
["Ensemble : armure de prêtre du gladiateur verdoyant"] = {
468097,
},
["Ensemble : armure de voleur du gladiateur verdoyant"] = {
468098,
},
["Ensemble : armure de chaman du gladiateur verdoyant"] = {
468099,
},
["Ensemble : armure de démoniste du gladiateur verdoyant"] = {
468100,
},
["Ensemble : armure de guerrier du gladiateur verdoyant"] = {
468101,
},
["Ensemble d’élite : armure de chevalier de la mort du gladiateur verdoyant"] = {
468102,
},
["Ensemble d’élite : armure de chasseur de démons du gladiateur verdoyant"] = {
468103,
},
["Ensemble d’élite : armure de druide du gladiateur verdoyant"] = {
468104,
},
["Ensemble d’élite : armure d’évocateur du gladiateur verdoyant"] = {
468105,
},
["Ensemble d’élite : armure de chasseur du gladiateur verdoyant"] = {
468106,
},
["Ensemble d’élite : armure de mage du gladiateur verdoyant"] = {
468107,
},
["Ensemble d’élite : armure de moine du gladiateur verdoyant"] = {
468108,
},
["Ensemble d’élite : armure de paladin du gladiateur verdoyant"] = {
468109,
},
["Ensemble d’élite : armure de prêtre du gladiateur verdoyant"] = {
468110,
},
["Ensemble d’élite : armure de voleur du gladiateur verdoyant"] = {
468111,
},
["Ensemble d’élite : armure de chaman du gladiateur verdoyant"] = {
468112,
},
["Ensemble d’élite : armure de démoniste du gladiateur verdoyant"] = {
468113,
},
["Ensemble d’élite : armure de guerrier du gladiateur verdoyant"] = {
468114,
},
["Arsenal : armes du gladiateur verdoyant"] = {
468115,
468116,
},
["Arsenal d’élite : armes du gladiateur verdoyant"] = {
468117,
},
["Échos résonnants"] = {
468119,
468120,
472714,
1213814,
1218694,
1221441,
},
["En pleine réflexion"] = {
468122,
1293351,
},
["Poser une question"] = {
468124,
1215711,
1242675,
1263291,
1281995,
1295002,
1295242,
1295250,
1295326,
1322965,
},
["[DNT] Tracking Quest: Learn where to go"] = {
468126,
},
["[DNT] Tracking Quest: Learn Cooktholomew's Real Name"] = {
468127,
},
["[DNT] Push Loot: Case Notes for Pirate Gastronomy"] = {
468130,
},
["[DNT] Debug - Amplification Sequence"] = {
468132,
},
["[DNT] Tracking: Identified Rogue's Thistle"] = {
468137,
},
["[DNT] Tracking: Identified Banana Rum Berries"] = {
468138,
},
["[DNT] Tracking: Identified Fire Breathing Chili Sac"] = {
468139,
},
["[DNT] Tracking: Identified Koatin's OIl"] = {
468140,
},
["[DNT] Tracking: Identified Deadwind Catfish"] = {
468141,
},
["[DNT] Tracking: Identified Giant Growth Fish"] = {
468142,
},
["[DNT] Tracking: Identified Sholazar Nettles"] = {
468143,
},
["[DNT] Tracking: Identified Highland Crawdaddies"] = {
468144,
},
["Bobo brûlant"] = {
468145,
},
["Bourse d’écus abîmés de Terremine"] = {
468148,
},
["[DNT] Ping Duelist Boss"] = {
468150,
},
["Sacoche d’écus gravés de Terremine"] = {
468151,
474279,
},
["Paquet d’écus runiques de Terremine"] = {
468153,
},
["Glorieux amas d’écus dorés de Terremine"] = {
468158,
},
["11.1 UM - LS03 - Q02 - Alley -> Vendor Full Path Version"] = {
468160,
},
["11.1 UM - LS03 - Q02 - CREDIT: Rat Underground Travel"] = {
468161,
},
["Hache de léviathan"] = {
468162,
473656,
},
["Generic - Alpha 0% - No Aggro (30s) [DNT]"] = {
468163,
},
["Remise du titre de propriété du Gallagio"] = {
468171,
470946,
},
["Explosion de la chevrotine"] = {
468173,
468176,
468933,
},
["[DNT] Summon Voidfire"] = {
468178,
},
["Émincé de foie"] = {
468180,
468182,
},
["Pulling"] = {
468185,
},
["Reven"] = {
468186,
},
["11.1 UM - LS03 - Q02 - Alley -> Vendor Abbreviated Path Version"] = {
468188,
},
["Rat Burrow - Alpha 0% - No Aggro (30s) [DNT]"] = {
468189,
},
["[DNT] Teleport to Burrow Exit"] = {
468191,
},
["C’est quoi, ce tic-tac ?"] = {
468193,
},
["Repoussement de véhicule"] = {
468203,
},
["Serpent céleste en bois"] = {
468205,
},
["Feu incendiaire"] = {
468207,
468214,
468216,
468223,
468486,
468487,
468489,
468490,
},
["Vulnérabilité détectée"] = {
468210,
1213370,
1213371,
1213372,
},
["[DNT]Zeppelin"] = {
468212,
},
["Utilisation de l’invention"] = {
468213,
},
["Serpenteau céleste en bois"] = {
468228,
},
["Massacre tarifaire"] = {
468229,
},
["Afflux englouti"] = {
468231,
468232,
468250,
},
["[DNT]Switch Phase"] = {
468238,
},
["[Do not Use][DNT]Explosive Smash"] = {
468239,
},
["Throw Leftovers [DNT]"] = {
468241,
},
["Recherche d’un nouvel emplacement pour la ruche"] = {
468251,
},
["[Do not Use][DNT]PH.Summon"] = {
468257,
},
["Throw Oil [DNT]"] = {
468259,
},
["Throw Wrench [DNT]"] = {
468265,
},
["Barrage !"] = {
468276,
468608,
},
["Doigts de pieds en éventail !"] = {
468290,
},
["Chaise longue confortable"] = {
468291,
},
["Non poli"] = {
468292,
},
["[DNT] Pillow"] = {
468296,
},
["Résolution d’Azeroth"] = {
468302,
},
["[DNT]Place Posters Kill Credit"] = {
468305,
},
["11.1 UM - LS03 - Q02 - Vendor -> Alley Abbreviated Path Version"] = {
468306,
},
["[DNT] Teleport to Burrow Entrance"] = {
468308,
},
["Faveur de Tristanche"] = {
468311,
},
["\"Applied Mixology\" - Finalize the concoction - Kill Credit with Label - Azerite Powder [DNT]"] = {
468313,
},
["\"Applied Mixology\" - Use Azerite Powder Controller [DNT]"] = {
468319,
},
["Siphonneur de Karazhan"] = {
468338,
},
["Fouiller dans le sac…"] = {
468340,
},
["[DNT] Hey Everyone"] = {
468346,
},
["Tapis en fil ensorcelé enchanté"] = {
468353,
},
["Piratage mental"] = {
468355,
},
["\"Applied Mixology\" - Use Mana Cell Energy Controller [DNT]"] = {
468356,
},
["\"Applied Mixology\" - Use Void Essence Controller [DNT]"] = {
468357,
},
["Activation de faille"] = {
468366,
},
["Chaise de monte"] = {
468374,
1252023,
1264958,
},
["Conversation Aura: Talk/Question/Salute [DNT]"] = {
468384,
},
["[DNT]Ping Goblin HOA for Chance Say Random"] = {
468389,
},
["Scène de mandataire"] = {
468390,
},
["Coussépingle"] = {
468392,
},
["[DNT] Subwoofer Visual State"] = {
468396,
},
["Queen's Guardian [DNT]"] = {
468402,
468403,
},
["Empalement brutal"] = {
468405,
},
["Mise à jour de la reine"] = {
468406,
468410,
},
["Ping de reine"] = {
468413,
},
["Rafale de visée"] = {
468421,
468429,
468435,
468444,
474736,
474739,
474749,
474762,
474769,
734277,
1213180,
1251788,
1251798,
1280001,
},
["Visée de forestier"] = {
468426,
},
["Tonneau de marchandises"] = {
468432,
468437,
472292,
},
["Wouf !"] = {
468449,
1238814,
1241247,
},
["Outre-tombe"] = {
468450,
},
["Sanctum de Domination"] = {
468451,
},
["Endurer le fardeau"] = {
468454,
},
["[DNT] Despawn Passengers"] = {
468470,
},
["[DNT] Anima Echo v3"] = {
468476,
},
["[DNT] Wayshrine Sparkle"] = {
468480,
},
["Nouvelle boisson énergétique infusée"] = {
468496,
},
["[DNT] Floating Book Aura"] = {
468497,
},
["Résistance aux haches"] = {
468501,
},
["[DNT] Soulbinder Boss Cosmetic"] = {
468502,
},
["[DNT] Cultivated Poisons"] = {
468506,
},
["Alleria Windrunner"] = {
468510,
468511,
},
["[DNT] Trading Post Tracking - Photo Booth"] = {
468514,
},
["[DNT] Trading Post Tracking - Vista Point Prop"] = {
468515,
},
["\"Applied Mixology\" - Azerite Powder Use Visual [DNT]"] = {
468516,
},
["[DNT] Aura Animkit - Open -> Stand Loop"] = {
468517,
},
["Fouet miasmatique"] = {
468518,
},
["\"Applied Mixology\" - Mana Cell Energy Use Visual [DNT]"] = {
468519,
},
["Vortex tempétueux"] = {
468520,
468521,
468524,
},
["\"Applied Mixology\" - Finalize the concoction - Kill Credit with Label - Mana Cell Energy [DNT]"] = {
468522,
},
["[DNT] Echo Device Missile Cosmetic"] = {
468525,
},
["\"Applied Mixology\" - Void Essence Use Visual [DNT]"] = {
468527,
},
["\"Applied Mixology\" - Finalize the concoction - Kill Credit with Label - Void Essence [DNT]"] = {
468529,
},
["[DNT] Echo Device Trail Scene"] = {
468530,
},
["[DNT] Boost Bunny Aura"] = {
468542,
},
["ReverseCast: Challenge Alpha [DNT]"] = {
468547,
468548,
},
["[DNT] Trading Post Traker - Anniversary Title Obtained"] = {
468550,
},
["Invocation de l’Arpenteur des ombres"] = {
468551,
},
["Pas tout à fait mort"] = {
468565,
},
["Espoir forgé"] = {
468566,
},
["Frappe de Souillefer"] = {
468569,
},
["Héraut des tempêtes"] = {
468571,
},
["Humide"] = {
468573,
},
["Désastre programmé"] = {
468575,
468802,
468818,
468820,
470484,
},
["Shattering Sweep [DNT]"] = {
468576,
468577,
},
["Choc double"] = {
468579,
468580,
},
["[DNT] Quest End/Abandoned"] = {
468582,
},
["[DNT] Cone Slash"] = {
468583,
},
["Fouet de renforcement"] = {
468585,
},
["[DNT] Trading Post Tracker - HS Game Complete"] = {
468586,
},
["Malédiction naga"] = {
468589,
},
["Canalisation des arcanes"] = {
468595,
},
["[DNT] Darkfuse Demolitionist Cosmetic"] = {
468599,
},
["Canalisation du sacré"] = {
468602,
1227023,
1270886,
},
["Débris du barrage"] = {
468604,
468606,
},
["Glyphe de Paume du tigre"] = {
468605,
},
["Playing Ball [DNT]"] = {
468607,
473392,
1217089,
},
["Glyph Dummy Aura"] = {
468609,
},
["Cleanup After Cutscene MCS [DNT]"] = {
468610,
},
["[DNT]In Chains"] = {
468612,
},
["Étincelle bondissante"] = {
468613,
468616,
468618,
468619,
468647,
468648,
468844,
468845,
1218598,
},
["Rugissement de défiance"] = {
468617,
},
["Déchirure supérieure"] = {
468623,
},
["Lacération supérieure"] = {
468624,
},
["Conduit chargé"] = {
468625,
},
["[DNT] Water Cosmetic"] = {
468628,
},
["[DNT] Set World State"] = {
468629,
},
["KC: Civilian Rescued [DNT]"] = {
468634,
},
["[DNT] Tripwire"] = {
468636,
1242833,
1257118,
},
["[DNT] Tripwire Beam"] = {
468637,
},
["Fil de détente des parias du désert"] = {
468640,
},
["[DNT]Q01 Belx Proxy Convo"] = {
468641,
},
["[DNT] Ping Tripwire Creator"] = {
468642,
1257120,
},
["[DNT] Attune Fizzle"] = {
468645,
},
["[DNT] Attune Success"] = {
468646,
},
["Désamorçage du fil de détente"] = {
468650,
},
["Bombardement de Sang noir"] = {
468651,
470302,
},
["Indication"] = {
468652,
},
["[DNT]Summon Keets"] = {
468657,
},
["Carnage élémentaire"] = {
468658,
468660,
472312,
},
["[DNT]Keets Explsion"] = {
468662,
},
["Calamité élémentaire"] = {
468663,
468665,
},
["[DNT]Keets Explosion Do Not Use"] = {
468664,
},
["[DNT]Explosion Effect"] = {
468669,
},
["Profondeurs de Rochenoire (raid en mode normal)"] = {
468675,
468676,
},
["Crablosion"] = {
468679,
468680,
},
["[DNT] Attune Explode"] = {
468681,
},
["Scanner à cristal amélioré"] = {
468682,
471161,
},
["Clé à molette boomerang"] = {
468691,
},
["Dynamite sombrefer"] = {
468692,
468795,
468796,
},
["Destruction incontrôlée"] = {
468694,
469708,
},
["Carquois en peau de serpent"] = {
468695,
},
["[DNT]Darkfuse Smuggler Attack"] = {
468699,
},
["Frappes serpentines"] = {
468701,
1282710,
},
["[DNT] Can See Renzik and Gazlowe End Loc 2"] = {
468702,
},
["Rythme serpentin"] = {
468703,
},
["Bénédiction serpentine"] = {
468704,
},
["[DNT] Floating Projections Bronze Effects - Tanaris"] = {
468706,
},
["[DNT] Chromie Changes Codex CDI"] = {
468708,
},
["[DNT]Summon Glizza"] = {
468709,
},
["[DNT]Summon Razi"] = {
468711,
},
["[DNT] Pamsy's Crew"] = {
468712,
},
["[DNT] Chromie Changes Codex CDI - Passenger"] = {
468715,
},
["Gelée engluante"] = {
468716,
468721,
},
["Balloon Burst (DNT)"] = {
468718,
474648,
1213237,
1213262,
1213264,
1213265,
1213266,
1213267,
1213293,
1213294,
1213295,
1213296,
},
["Placer la charge d’hydroglycérine"] = {
468724,
468726,
},
["Charge d’hydroglycérine"] = {
468727,
},
["Verr prend les choses en main"] = {
468728,
},
["Heurtoir gluant"] = {
468730,
468734,
},
["[DNT] Summon Gold-Crazed Creatures"] = {
468731,
},
["Ouvrir le coffre des objets trouvés"] = {
468732,
},
["Cor de Trépas-d’Orgrim"] = {
468739,
},
["[DNT] Push Loot: Lost & Found Chest"] = {
468742,
},
["Étoiles tourbillonnantes"] = {
468743,
},
["[DNT] Ping Vrykul Area Trigger"] = {
468744,
},
["Force cristalline"] = {
468745,
},
["Coup de poing sauvage"] = {
468750,
},
["Bazooka Visual (DNT)"] = {
468752,
},
["[DNT] Crystalline Zap Visual"] = {
468753,
},
["Décharge cristalline"] = {
468754,
},
["Tir de bazooka"] = {
468755,
468756,
1225223,
},
["Bazooka Ping (DNT)"] = {
468760,
},
["Piétinement éclaboussant"] = {
468765,
},
["Special Assignment Unlocked"] = {
468772,
},
["[DNT] Ping Inert Guard Area Trigger"] = {
468786,
},
["Vrykul Spawn [DNT]"] = {
468787,
},
["[DNT] Cosmetic - Rummage Dirt"] = {
468788,
},
["Gigamort"] = {
468791,
},
["Minh prend les choses en main"] = {
468794,
},
["Écharpe verte"] = {
468797,
},
["Triche"] = {
468801,
},
["Soulèvement visqueux"] = {
468803,
},
["[DNT] Ride Mana Ray"] = {
468804,
470256,
},
["Une dette d’honneur"] = {
468809,
},
["Gigazap"] = {
468811,
468812,
468813,
468815,
468824,
468831,
468863,
469083,
469084,
},
["[DNT] Ping Duelists"] = {
468819,
},
["[DNT] Ping Duelists - On Death/Leave Combat"] = {
468821,
},
["Purifier l’ombre"] = {
468827,
},
["[DNT] Kill Credit: Open Chest"] = {
468834,
},
["[DNT]Q02 Turn In Proxy Convo"] = {
468835,
},
["Étincelles bondissantes"] = {
468841,
468846,
},
["Cheer on Cast [DNT]"] = {
468847,
},
["Pétibonbon"] = {
468855,
468857,
},
["[DNT]Flag Tracking Quest - Cauldron"] = {
468856,
},
["[DNT]Flag Tracking Quest - Abandoned Toolbox"] = {
468858,
},
["[DNT]Flag Tracking Quest - Unsupervised Takeout"] = {
468859,
},
["[DNT]Flag Tracking Quest - Golf Club"] = {
468860,
},
["[DNT]Flag Tracking Quest - Cocktail"] = {
468861,
},
["[DNT]Flag Tracking Quest - Kaja Cooler"] = {
468864,
},
["[DNT]Flag Tracking Quest - Barbecue"] = {
468865,
},
["[DNT]Flag Tracking Quest - Cards"] = {
468866,
},
["A-100-seur DeLux"] = {
468868,
},
["[DNT] Use Spring Taxi"] = {
468870,
468871,
},
["Bitume rouge"] = {
468872,
469794,
469829,
1263617,
},
["Summon Vrykul [DNT]"] = {
468876,
469366,
},
["Double coup dur"] = {
468877,
469490,
469491,
469601,
1220398,
1220399,
1220447,
1223085,
},
["Xal'atath teleporting"] = {
468878,
},
["Secousses et réprimandes"] = {
468886,
468907,
468920,
470656,
},
["\"Market Research\" - Hips Stand and Drink [DNT]"] = {
468905,
},
["Éveil mémoriel"] = {
468906,
1217307,
},
["[DNT]Summon 3 Minus Slimes"] = {
468910,
},
["[DNT]Summon Random Slimes"] = {
468911,
},
["Fendeuse d’oreille"] = {
468915,
},
["[DNT] Stave Bunny - Maintain Summon"] = {
468916,
},
["[DNT] Stave Bunny - Summon"] = {
468917,
},
["[DNT] Start Heaps Arrival Conversation"] = {
468918,
},
["[DNT]Summon 2 Regular Slimes"] = {
468921,
},
["[DNT]Summon 1 Big Slime"] = {
468922,
},
["Ordre implacable"] = {
468931,
468935,
},
["Champignon tournesoleil"] = {
468936,
468938,
1280212,
},
["[DNT] Abandoned Quest: Lost & Found"] = {
468937,
},
["[DNT] In Own Plot"] = {
468939,
},
["SILENCE !"] = {
468940,
},
["[DNT] Stave Bunny Target - Maintain Summon"] = {
468943,
},
["[DNT] Stave Bunny Target - Summon"] = {
468944,
},
["Countdown"] = {
468946,
468947,
468948,
468951,
468953,
},
["Vrykul Spawn Memory Test [DNT]"] = {
468950,
},
["[DNT] Teleport Random"] = {
468956,
},
["Regarder vers le bas"] = {
468957,
},
["Boule magique"] = {
468958,
468968,
468970,
470762,
473032,
473034,
473040,
},
["Impact astronomique"] = {
468960,
},
["[Do not use][DNT]Ferocious Slam"] = {
468972,
},
["Berserk [DNT]"] = {
468973,
},
["Ça suffit"] = {
468979,
468989,
468991,
468995,
470973,
},
["Décibels stridents"] = {
468980,
470701,
},
["[DNT] Remove Item: Well-Worn Journal"] = {
468992,
},
["[DNT]Phase Joseph Kill Credit"] = {
468996,
},
["[DNT] Spawn Wave Bunnies"] = {
468998,
},
["Tuyaux gémissants"] = {
469001,
469002,
},
["Canon ombre-garde"] = {
469003,
},
["Déluge d’étoiles"] = {
469004,
},
["[DNT] Remove Item: Jade Amulet"] = {
469007,
},
["Esquif ombre-garde"] = {
469011,
},
["[DNT] Remove Item: Potion Bottle"] = {
469013,
},
["Ralia Chasserêve"] = {
469014,
},
["Maintien de donneur de quête d’ingrédient"] = {
469017,
},
["[DNT] Remove Item: Mechanical Mouse"] = {
469018,
},
["[DNT] Remove Item: Ivory Locket"] = {
469019,
},
["[DNT] Mech Electric VFX"] = {
469022,
1217966,
},
["[DNT] Q07a - Echoes Visible"] = {
469027,
},
["Symphonie des hurlements"] = {
469030,
},
["Regard de terreur"] = {
469031,
469032,
},
["Mot de l’ombre : Anxiété"] = {
469034,
469035,
469099,
471266,
471268,
},
["Crescendo de l’effroi"] = {
469038,
},
["Affres de la panique"] = {
469039,
},
["[DNT] Echo Surveyor Blastoff"] = {
469040,
},
["Torture agonisante"] = {
469041,
469074,
469108,
469117,
469124,
},
["[DNT] Interrupt Proc"] = {
469042,
},
["Shrapnel brûlant"] = {
469043,
469052,
472333,
},
["Apply Goblin Mask [DNT]"] = {
469044,
},
["Titre des célébrations de bronze : prospecteur ou prospectrice du Cœur du Magma."] = {
469046,
},
["Titre des célébrations de bronze : diplômé ou diplômée de Karazhan"] = {
469048,
},
["[DNT] Board Game Cosmetic"] = {
469050,
},
["On Quest Accept - Alleria Windrunner"] = {
469071,
},
["Ombres gelées"] = {
469072,
},
["[DNT] Battlefield Explosion - Trigger Random Explosion"] = {
469078,
},
["[DNT] Battlefield Explosion - 001"] = {
469089,
},
["Sceau lumineux"] = {
469095,
469098,
},
["[DNT] Can Start Q07/08 Conversation"] = {
469096,
},
["[DNT] Start Q07/08 Conversation"] = {
469097,
},
["[DNT] Trigger on Missle"] = {
469100,
},
["[DNT] Battlefield Explosion - 002"] = {
469102,
},
["[DNT] Battlefield Explosion - 003"] = {
469103,
},
["[DNT] Battlefield Explosion - 004"] = {
469104,
},
["Rune vrykule"] = {
469109,
469111,
},
["[DNT] Battlefield Explosion - 005"] = {
469116,
},
["[DNT]Q09 Proxy Convo"] = {
469118,
},
["Visage en fusion"] = {
469119,
},
["Absence cristalline"] = {
469120,
},
["[DNT] Chromie Transforms"] = {
469125,
},
["Effet périodique de disparition d’objet de jeu"] = {
469130,
470622,
},
["Accord puissant"] = {
469136,
469137,
},
["[DNT] Close to Durzan"] = {
469164,
},
["[DNT] Cancel Close to Durzan"] = {
469165,
},
["\"Market Research\" - Bakishroth Clone Name Change [DNT]"] = {
469171,
},
["[DNT] Tuning Stave Bunny Visual"] = {
469175,
},
["[DNT] Can Start Q010/011 Conversation"] = {
469176,
},
["[DNT] Start Q010/011 Conversation"] = {
469177,
},
["[DNT] Summon Stave"] = {
469178,
},
["[DNT] Maintain - Summon Stave"] = {
469179,
},
["\"An Eye for Trouble\" - Bakishroth the Empowered Flavor Beam [DNT]"] = {
469185,
},
["Débris mécaniques"] = {
469192,
},
["Marque de roquette désintégrante J-16"] = {
469196,
},
["[DNT]Q013 Turn In Proxy Convo"] = {
469197,
},
["Roquette désintégrante J-16"] = {
469200,
469281,
469282,
},
["Récupération venue du ciel !"] = {
469205,
469408,
},
["[DNT]Chain Beam"] = {
469207,
},
["Massue brutale"] = {
469213,
469214,
469215,
1219406,
1219407,
1219418,
1219419,
},
["[DNT] Visiting Neighbor Plot"] = {
469226,
},
["Cleanup After Cutscene FWT [DNT]"] = {
469240,
},
["Cleanup After Cutscene FID [DNT]"] = {
469241,
},
["[DNT] Summon Guard"] = {
469244,
},
["[DNT] Ping Big Kinook"] = {
469249,
},
["[DNT] Ping Lorewalker Cho"] = {
469250,
},
["[DNT] Ping Maru"] = {
469251,
},
["[DNT] Ping Reshad"] = {
469252,
},
["[DNT] Ping Jepetto"] = {
469253,
},
["Lettres"] = {
469255,
469256,
},
["[DNT] Inert Area Trigger"] = {
469264,
469267,
469268,
469269,
},
["[DNT] Summon Companion"] = {
469275,
},
["Digne sacrifice"] = {
469279,
469283,
},
["Gigabobines"] = {
469286,
469293,
469295,
1219100,
1224378,
},
["[DNT] Leaky Gasket Interact"] = {
469288,
469289,
},
["Giga-explosion"] = {
469290,
469326,
469327,
471341,
471619,
1217953,
1218433,
},
["Summon Hyena - Sound Only"] = {
469291,
},
["Summon T0 Slime (3) [DNT]"] = {
469292,
},
["Summon T1 Slime (1) [DNT]"] = {
469294,
},
["Commandes sabotées"] = {
469297,
1220669,
1220848,
},
["Summon Corpse Bird - Sound Only"] = {
469298,
},
["Apparition de débris"] = {
469300,
469323,
},
["Palefroi de la liberté"] = {
469304,
},
["Transport de feux d’artifice"] = {
469307,
},
["La loi du talion"] = {
469309,
469311,
},
["[DNT] Combat Role Unset"] = {
469310,
},
["[DNT] No Curio Selected"] = {
469315,
},
["Opposition au mal"] = {
469317,
},
["Brasier purificateur"] = {
469318,
469572,
},
["Véhicule à feux d’artifice"] = {
469319,
},
["Protection vertueuse"] = {
469321,
},
["Contenance de la Lumière"] = {
469325,
},
["Ingredient A - Visuals"] = {
469336,
},
["Brassecendre infusée"] = {
469338,
},
["Hache enveloppée de toile"] = {
469339,
},
["Réverbération fracassante"] = {
469340,
},
["Hache de garde-tombe"] = {
469341,
},
["Lys d’opale"] = {
469342,
},
["Perle de jade"] = {
469343,
},
["Tonnerre en fusion"] = {
469344,
469346,
1220842,
},
["[DNT] Shadowcrown Suicide Spell"] = {
469354,
},
["Gigabombe"] = {
469359,
469361,
1218983,
1218984,
1226627,
},
["Gigabombe chargée"] = {
469360,
469362,
469373,
469390,
469395,
1218500,
},
["Jet de gigabombe"] = {
469363,
471592,
1226597,
1226633,
1226634,
},
["[DNT] Trigger on Missile"] = {
469367,
},
["I'm Dead !(DNT)"] = {
469368,
},
["Chargement explosif"] = {
469375,
469377,
469378,
469384,
469592,
470047,
470049,
470158,
},
["Porter une boomball !"] = {
469381,
469412,
},
["Toucher de boomball"] = {
469383,
1225112,
1225119,
1225120,
1225121,
},
["Transport de gigabombe"] = {
469387,
},
["Plaie perforante"] = {
469391,
469393,
},
["Basse lourde"] = {
469392,
},
["11.1 Undermine - WQ - Simple 07 - Bilgewater - Credit and Aura Remove [DNT]"] = {
469394,
},
["Return Boomball - COSMETIC"] = {
469398,
},
["Improvisation réverbérante"] = {
469399,
},
["[DNT] Wastelanders Dissolve Out"] = {
469401,
},
["[DNT] Sand Camera Effect"] = {
469402,
},
["[DNT] Sand Dissolve Long"] = {
469403,
},
["Giga-BOUM !"] = {
469404,
1223905,
},
["Hommage !"] = {
469405,
},
["[DNT] Wastelanders Dissolve Out - No Anim"] = {
469406,
},
["[DNT] Moira Thaurissan"] = {
469407,
469418,
469437,
469448,
469450,
469501,
469502,
469503,
469504,
469505,
469506,
469507,
469508,
469509,
469510,
469511,
469512,
469513,
469514,
469515,
469516,
469517,
469518,
469519,
469520,
469522,
469523,
469524,
469525,
469526,
469527,
469528,
469529,
469530,
469531,
469532,
469533,
469534,
469535,
469536,
469538,
469539,
469540,
469541,
469542,
469543,
469544,
469545,
469546,
469547,
469549,
469550,
469551,
469552,
469553,
469554,
469555,
469556,
469557,
469558,
469559,
469560,
469561,
469562,
469563,
},
["Éperons divins"] = {
469409,
},
["Une récompense appropriée"] = {
469411,
469413,
},
["Porte-Lumière"] = {
469416,
469421,
},
["[DNT] Tracking Quest: Learn Where Cooktholomew Bunked from Kelsey"] = {
469419,
},
["[DNT] Tracking Quest: Learn Where Cooktholomew Bunked from Mrs.G"] = {
469423,
},
["Retirer le déguisement"] = {
469424,
},
["Onde résonante"] = {
469425,
469426,
469427,
470964,
471221,
},
["Ondes résonantes"] = {
469429,
},
["Zéphyr de Cyrcé"] = {
469431,
470168,
},
["[DNT] Cosmetic - Emote Reading Book [5sec]"] = {
469432,
},
["[DNT] Force Kelsey Yance: Read a Book"] = {
469438,
},
["Garde inspirée"] = {
469439,
},
["Sursis sacré"] = {
469445,
},
["Égide absolue"] = {
469447,
},
["PH.Cone"] = {
469449,
},
["[DNT] In Area"] = {
469451,
},
["Ingredient B - Visuals"] = {
469453,
},
["Ingredient C - Visuals"] = {
469462,
},
["[DNT] Fortune Marker - 02 - Face: 01 Ace"] = {
469464,
},
["[DNT] Fortune Marker - 02 - Face: 02 Two"] = {
469465,
},
["[DNT] Fortune Marker - 02 - Face: 03 Three"] = {
469466,
},
["[DNT] Fortune Marker - 02 - Face: 04 Four"] = {
469467,
},
["Ingredient D - Visuals"] = {
469468,
},
["[DNT] Fortune Marker - 02 - Face: 05 Five"] = {
469469,
},
["[DNT] Fortune Marker - 02 - Face: 06 Six"] = {
469470,
},
["[DNT] Fortune Marker - 02 - Face: 07 Seven"] = {
469471,
},
["[DNT] Fortune Marker - 02 - Face: 08 Eight"] = {
469472,
},
["Tir précis noir"] = {
469473,
469474,
469594,
469595,
469625,
},
["Portée divine"] = {
469476,
},
["[DNT] Low Breath Warning"] = {
469477,
},
["Griffes de vase"] = {
469478,
469479,
469480,
472878,
},
["[DNT][DNT] Earthen Female Spyglass"] = {
469482,
},
["[DNT] Wastelander Dissolve In"] = {
469483,
},
["[DNT] Crate"] = {
469485,
},
["[DNT] Writ-weaver Dissolve In"] = {
469488,
},
["[DNT] Summoner Reverse Cast"] = {
469494,
},
["[DNT] Ping Stave Bunnies"] = {
469495,
},
["Aura de la grotte"] = {
469498,
469500,
},
["Entaille vertueuse"] = {
469564,
469568,
},
["[DNT] Hammering"] = {
469565,
469567,
1260350,
},
["Vérification du son"] = {
469573,
469631,
},
["[DNT][DNT] Random Teleport"] = {
469574,
},
["Inhyldir la Maudite"] = {
469589,
469590,
},
["[DNT] Ale Spill"] = {
469591,
469603,
},
["[DNT] Wastelanders Dissolve Out 02"] = {
469596,
},
["[DNT] Wind Dissolve + Transform Invis Stalker - Fast"] = {
469598,
},
["[DNT] Mopping"] = {
469600,
},
["Tornades enflammées"] = {
469608,
469621,
469633,
470175,
470190,
470212,
1251260,
1283558,
1283559,
1283561,
1283566,
1310119,
},
["Door VFX"] = {
469609,
},
["Croc de l’ombre"] = {
469610,
},
["Bannière trempée algarie"] = {
469612,
},
["Bannière algarie adulée"] = {
469613,
},
["Bannière algarie déliée"] = {
469614,
},
["[Saison] – Bannière algarie"] = {
469615,
},
["Bannière prestigieuse de championnat forgé"] = {
469616,
},
["Bannière prestigieuse de championnat adulée"] = {
469617,
},
["Bannière prestigieuse de championnat astral"] = {
469618,
},
["[Saison] – Bannière prestigieuse de bravoure"] = {
469619,
},
["Ombre rampante"] = {
469620,
},
["Transport de mini ampli"] = {
469639,
},
["Lâchage de mini ampli"] = {
469640,
469641,
},
["Test d’arme"] = {
469645,
},
["Courroux d’Orweyna"] = {
469649,
469747,
469810,
473911,
473952,
473968,
},
["Trop d’engouement…"] = {
469650,
469662,
1218045,
},
["Racines destructrices"] = {
469654,
},
["Progression de la potion"] = {
469655,
},
["Remove a Stack [DNT]"] = {
469656,
1270698,
1270777,
},
["Ensemble : tenue de parade de lieur de sort de Frimarra"] = {
469657,
},
["Harnois de bataille de berserker de Jotunheim"] = {
469658,
},
["Harnois de bataille de porte-mort ymirjar"] = {
469659,
},
["Ensemble : nécessaire d’éclaireuse de Brunnhildar"] = {
469660,
},
["Ensemble : ornements de traqueur drakkari"] = {
469661,
},
["Ensemble : habits de démoniste ombrelune"] = {
469663,
},
["Ensemble : grande tenue de prêtresse auchenaï"] = {
469664,
},
["Ensemble : grande tenue d’anachorète de Telhamat"] = {
469665,
},
["Ensemble : tenue de combat de mystique rochepoing"] = {
469666,
},
["Ensemble : tenue de combat de soigneur cénarien"] = {
469667,
},
["Distorsion d’écho"] = {
469671,
469705,
},
["[DNT] Brawl Aura"] = {
469693,
},
["Lancer de bière"] = {
469694,
469695,
},
["[DNT]Stomp Termite"] = {
469696,
},
["[DNT]Termite Aura"] = {
469697,
},
["Trempé au combat"] = {
469701,
469703,
469704,
469814,
469822,
},
["Prise à grappin"] = {
469702,
},
["Brûlure incontrôlée"] = {
469715,
469719,
},
["[DNT] Invisible Vehicle"] = {
469720,
},
["Torrent mental"] = {
469722,
469723,
469724,
},
["Gigacommandes"] = {
469725,
469726,
469728,
469740,
470098,
1224019,
1225164,
},
["Cancel Arc Emitter [DNT]"] = {
469727,
},
["[DNT] Surveyor Destroy"] = {
469738,
},
["[DNT] Echo Surveyor Object Attachment"] = {
469745,
},
["[DNT] Balloon Aura - Trading Post - Light Blue"] = {
469748,
},
["Tenir des feux d’artifice"] = {
469749,
},
["Ingrédient requis !"] = {
469750,
},
["[DNT] Balloon Aura - Trading Post - Light Blue - Trading Post Credit"] = {
469751,
},
["[DNT] Balloon Aura - Trading Post - Dark Blue - Trading Post Credit"] = {
469752,
},
["[DNT] Balloon Aura - Trading Post - Bronze - Trading Post Credit"] = {
469755,
},
["[DNT] Balloon Aura - Trading Post - Gold - Trading Post Credit"] = {
469756,
},
["[DNT] Balloon Aura - Trading Post - Dark Blue"] = {
469757,
},
["[DNT] Balloon Aura - Trading Post - Bronze"] = {
469760,
},
["[DNT] Balloon Aura - Trading Post - Gold"] = {
469763,
},
["Magma de cautérisation"] = {
469765,
},
["Détonation de la gigabombe"] = {
469767,
469795,
469808,
},
["Cœur de Roccor"] = {
469768,
},
["Force du fer"] = {
469769,
},
["Appel béni"] = {
469770,
},
["Cosmetic - Goo Spash (Green) [DNT]"] = {
469782,
},
["Cosmetic - Goo Spash (Purple) [DNT]"] = {
469783,
},
["Cosmetic - Goo Spash (Blue) [DNT]"] = {
469785,
},
["11.1 Undermine - Bilgewater - Simple 06 - Cancel Firework Aura"] = {
469786,
},
["Cosmetic - Goo Spash (Red) [DNT]"] = {
469787,
},
["[DNT] Dance Party"] = {
469790,
},
["[DNT]Gryphon Corruption Beam"] = {
469791,
},
["Pour l’Alliance"] = {
469801,
472307,
1267100,
},
["Sable de poche"] = {
469802,
},
["Rot de bulles"] = {
469816,
469818,
},
["[DNT] Blood Stain Visual"] = {
469826,
},
["Retranscription de données scientifiques"] = {
469827,
},
["Participation à l’histoire – Histoire 01"] = {
469830,
},
["Méga barrage de magma"] = {
469833,
469835,
469842,
469851,
469864,
},
["En transe !"] = {
469834,
472298,
472299,
1218351,
},
["Anim Replacement - WAWalk over Walk"] = {
469836,
},
["Participation à l’histoire – Histoire 02"] = {
469837,
},
["Participation à l’histoire – Histoire 03"] = {
469838,
},
["[DNT]Gryphon Visual Spell"] = {
469839,
},
["Customspell02 > Customspell04 [DNT]"] = {
469844,
},
["Sentinelle – Chouette – Dissolution"] = {
469845,
},
["Sentinelle – Chouette – Fin d’état"] = {
469846,
},
["[DNT] Debug"] = {
469852,
},
["|cffFFD200Lâcher la bougie"] = {
469853,
},
["|cffFFD200Lâcher le totem d’air"] = {
469854,
},
["[DNT] Barge Visual"] = {
469856,
},
["[DNT] Ride Barge - Pt 3"] = {
469860,
},
["[DNT] Ride Barge - Pt 2"] = {
469861,
},
["[DNT] Ride Barge - Pt 0"] = {
469862,
},
["[DNT] Ride Barge - Pt 1"] = {
469863,
},
["Profondeurs de Rochenoire (recherche de raid)"] = {
469866,
469867,
469868,
},
["Assaut de la faucheuse"] = {
469870,
},
["Impulsion de foudre"] = {
469871,
},
["Vol régulier rapide"] = {
469875,
},
["Écailles barbelées"] = {
469880,
},
["Feu d’affinage"] = {
469882,
469883,
},
["Réprimandes autoritaires"] = {
469886,
},
["Œil de Kezan"] = {
469888,
469889,
},
["Éclat de givrefeu"] = {
469890,
},
["Nivellement du sol"] = {
469894,
},
["[DNT] Crystalline Charge Visual"] = {
469896,
},
["Charge cristalline"] = {
469897,
},
["Faim gangrenée"] = {
469898,
},
["[DNT] FX"] = {
469902,
},
["Boîte à outils de golem"] = {
469915,
},
["Remontage"] = {
469917,
},
["Rune d’appel de Demeu’rel"] = {
469922,
},
["[DNT] Fireworks"] = {
469923,
},
["Embuscade fantomatique"] = {
469924,
},
["Hostefer en fusion"] = {
469933,
},
["Bâton-guide de sagesse"] = {
469936,
},
["Guide de Coup critique"] = {
469937,
},
["Guide de Hâte"] = {
469938,
},
["Guide de Maîtrise"] = {
469941,
},
["Guide de polyvalence"] = {
469942,
471531,
},
["Grâce rémanente"] = {
469945,
469946,
469947,
469948,
},
["[DNT] Barge Interact"] = {
469949,
},
["Pointe embrasée"] = {
469951,
},
["[DNT] General Angerforge"] = {
469953,
},
["Vague foudroyante"] = {
469957,
},
["<DNT> Tier 2 Set"] = {
469958,
},
["[DNT]Teleport Void Fragment"] = {
469960,
469961,
},
["Vide palpitant"] = {
469963,
469964,
472681,
},
["[DNT] Wounded Ray"] = {
469969,
},
["[DNT] Warp Stalker Emerge"] = {
469972,
},
["Give Lime [DNT]"] = {
469973,
},
["[DNT] Shahata - Summon"] = {
469975,
},
["[DNT] Shahata - Maintain Summon"] = {
469976,
},
["[DNT] Summon Shahata + Bunny"] = {
469978,
},
["[DNT] Spawn Warpstalker"] = {
469979,
},
["Holding Drink [DNT]"] = {
469980,
},
["Barrière bloque-mort"] = {
469981,
472481,
1214843,
1214850,
1215504,
},
["[DNT]Rouse Worker"] = {
469983,
},
["Peau de tempête raffermie"] = {
469989,
},
["[DNT][DNT] Select Scenario Step"] = {
470000,
},
["Éclaboussure tropicale"] = {
470008,
},
["Coup de pied héroïque"] = {
470013,
},
["Invocation d’aboyeur auxiliaire"] = {
470019,
},
["Sort signature"] = {
470021,
},
["[DNT] Dawnbreaker Interior Player Remover"] = {
470023,
470030,
},
["Piétinement d’écho"] = {
470025,
473689,
},
["Lianes étrangle-lames"] = {
470038,
470039,
470041,
470043,
472794,
472819,
472858,
473508,
},
["Heurt de cristal"] = {
470040,
},
["Gros bouton rouge de Torq"] = {
470042,
470286,
},
["Periodic Check (DNT)"] = {
470045,
},
["Energy to 0 [DNT]"] = {
470048,
},
["T.R.I.S.T.E."] = {
470055,
},
["Brasier voltaïque"] = {
470057,
1259101,
},
["Eaux coalescentes"] = {
470076,
470077,
},
["[DNT] Crash - Fade to Black"] = {
470083,
},
["[DNT] Phase Transition Cover"] = {
470084,
},
["Marquage de carte de bingo"] = {
470086,
},
["Flaque d’or en fusion"] = {
470088,
470089,
1218432,
},
["Duo divisé"] = {
470090,
470091,
},
["Étincelle de foudre"] = {
470092,
},
["[DNT] Reliquary Cosmetic Attachment"] = {
470093,
},
["Prototype instable"] = {
470096,
470097,
470102,
470106,
470298,
470324,
470329,
470390,
470400,
473664,
473667,
474252,
1216404,
},
["Rupture du contrôle"] = {
470110,
},
["[DNT] Cosmetic Channel Effect"] = {
470111,
},
["[DNT] Exit Mount Spell"] = {
470114,
1231026,
},
["[DNT] Disable Auto Attack"] = {
470115,
},
["Frappe pure"] = {
470116,
},
["Jouet épée et bouclier"] = {
470119,
},
["Glaive de guerre d’Azzinoth"] = {
470130,
},
["[DNT]Flag Tracking Quest - Unexploded Firework"] = {
470133,
},
["Distribution de journal"] = {
470135,
470139,
},
["Grâce déchue"] = {
470137,
470138,
},
["Informed Citizen - Name Override [DNT]"] = {
470140,
},
["Cosmetic - Reading Scroll, Upper Only"] = {
470141,
},
["Chope"] = {
470142,
},
["Petite lame de scie"] = {
470143,
},
["Malinformed Citizen - Name Override [DNT]"] = {
470145,
},
["[DNT] Lightning Teleport Visual"] = {
470148,
},
["Agrippage"] = {
470154,
},
["[DNT] Teleport to Ground"] = {
470155,
},
["Infusion de magma"] = {
470164,
},
["Super énergie"] = {
470167,
},
["Larrons des sirènes"] = {
470169,
},
["Ailes de la sirène"] = {
470170,
},
["Brigade explosive"] = {
470172,
473075,
473077,
473078,
},
["[DNT]Flag Tracking Quest - Inert Plunger Activated"] = {
470174,
},
["Canalisation des flots"] = {
470178,
},
["Tempête déferlante"] = {
470183,
},
["[DNT] Test Black Rook Hold"] = {
470185,
},
["Act 1 - Q04a/b - Quest Accept Conversation [DNT]"] = {
470189,
},
["Bird Purchase Confirmed [DNT]"] = {
470192,
470193,
},
["Bird Purchase Maintain [DNT]"] = {
470195,
},
["Bird Summon [DNT]"] = {
470196,
},
["Bénédiction marinicole"] = {
470197,
},
["Tir de puces"] = {
470200,
470209,
470228,
},
["Longe de choc"] = {
470202,
},
["Chaleur corrosive"] = {
470211,
},
["Projectile magique"] = {
470215,
},
["Emprise déchirante"] = {
470217,
},
["Folie murmurante"] = {
470221,
},
["Brûlure d’ombreflamme"] = {
470225,
},
["Magma hérétique"] = {
470227,
},
["Canalisation d’ombrelave"] = {
470229,
},
["Message divin"] = {
470231,
},
["Bird Purchase Event [DNT]"] = {
470232,
},
["Filet des Flots noirs"] = {
470236,
},
["Antipuces"] = {
470238,
},
["Aéronef arathi"] = {
470239,
},
["Malédiction noire"] = {
470243,
},
["Coup de folie !"] = {
470248,
470251,
470252,
470253,
470254,
},
["[DNT] Empowering Visual"] = {
470249,
},
["Vision douloureuse"] = {
470255,
},
["[DNT] Cosmetics"] = {
470268,
},
["[DNT] Teleport to Store Location"] = {
470275,
},
["Boue noire"] = {
470276,
},
["[DNT] Q04a+b Complete Conv"] = {
470278,
},
["[DNT] Interact Condition Test Spell"] = {
470281,
},
["Invocation de Corne-de-Mer"] = {
470282,
470283,
},
["[DNT] Interact Condition Test Interaction Spell"] = {
470285,
},
["Trait de gadoue"] = {
470290,
},
["Pas de l’Antre"] = {
470291,
470292,
470293,
},
["[DNT] Intimidation"] = {
470299,
},
["Tournoiement d’essaim"] = {
470303,
},
["[DNT] Trigger Aura"] = {
470304,
},
["Extraction forcée"] = {
470308,
470321,
},
["Service de nourriture"] = {
470309,
470311,
},
["Contrôleur de tonneau antipuces"] = {
470313,
},
["Compteur d’utilisation de tonneau antipuces"] = {
470315,
},
["Verrou runique en améthyste non résolu"] = {
470322,
},
["Trépas explosif"] = {
470330,
},
["Enfouissement frénétique"] = {
470335,
470336,
470339,
470357,
},
["Cancel Serving Food [DNT]"] = {
470342,
},
["Surchargeur"] = {
470347,
},
["Afflux déferlant"] = {
470351,
1242325,
1243506,
1243544,
1243570,
1243578,
1243611,
1243620,
1243624,
1243649,
1243663,
1243669,
1247397,
1293210,
},
["Gallywix"] = {
470365,
470444,
471584,
1214768,
1215244,
1215249,
1219113,
1219127,
1219128,
1219129,
1219130,
1219131,
1219132,
1219133,
1219134,
1219135,
1219136,
1219137,
1219138,
1219139,
1219140,
1219141,
1219142,
1219143,
1219144,
1219145,
1219146,
1219147,
1219148,
1219149,
1219151,
1219152,
1219282,
1222953,
1223277,
1223363,
1223393,
1223406,
1223408,
1223659,
1225712,
1225720,
1225721,
1225722,
1229312,
1229324,
1230798,
1241430,
},
["Sphère d’eau"] = {
470371,
470372,
1293208,
1293209,
},
["Masque de Worgen (F)"] = {
470377,
},
["Pilonnage de déchets"] = {
470382,
470384,
470385,
470393,
470906,
},
["Alarme stridente"] = {
470397,
},
["Appuie sur des boutons !"] = {
470404,
},
["Citoyen libéré"] = {
470407,
},
["Excavating [DNT]"] = {
470408,
470571,
},
["Prendre la pose pour la peinture"] = {
470410,
},
["Cosmetic - Explode, then Burn (Small) [DNT]"] = {
470413,
},
["Kill Credit: Posed for Painting [DNT]"] = {
470417,
},
["Surbrillance d’aide de la spécialisation Élémentaire"] = {
470418,
},
["Surbrillance d’Éclair"] = {
470419,
},
["Surbrillance de Chaîne d’éclairs"] = {
470420,
},
["Surbrillance de Horion de flammes"] = {
470421,
},
["Surbrillance d’Explosion de lave"] = {
470422,
},
["Surbrillance de Horion de terre"] = {
470423,
},
["Surbrillance de Séisme"] = {
470424,
},
["Surbrillance de Gardien des tempêtes"] = {
470425,
},
["Surbrillance d’Élémentaire de tempête"] = {
470426,
},
["Surbrillance d’Ascendance"] = {
470427,
},
["Blood Visual [DNT]"] = {
470428,
},
["Invocation de zoatroïdes"] = {
470429,
470430,
470580,
},
["EXP du périple du Gouffre"] = {
470431,
1258137,
1309854,
},
["Puissance indicible"] = {
470433,
},
["Dernier kilomètre de livraison"] = {
470434,
},
["[DNT] Reliquary Cosmetic Attachment - No Bubble"] = {
470436,
},
["[DNT] Projection Cosmetic"] = {
470437,
},
["[DNT] Knowledge"] = {
470439,
},
["[DNT] Fennad Chain - Left"] = {
470440,
},
["[DNT] Fennad Chain - Right"] = {
470443,
},
["Déchets compacts"] = {
470447,
471175,
471177,
471289,
},
["[DNT] Stay A While Aura"] = {
470448,
},
["<DNT> Launch Player Choice Menu"] = {
470450,
},
["Act 1 - Q04+ - Area - Oztan Isle - Summon Arator [DNT]"] = {
470452,
},
["Act 1 - Q04+ - Oztan Isle - Summoned Arator Guardian Aura [DNT]"] = {
470456,
},
["Chasse avec un renard"] = {
470461,
470463,
470482,
},
["Désassemblage de l’armure"] = {
470464,
470465,
},
["Réassemblage de l’armure"] = {
470467,
},
["[DNT] Wind Effect"] = {
470470,
},
["Frappe de feu-sacré"] = {
470471,
},
["Pénitence ardente"] = {
470472,
},
["Frappe de toile"] = {
470473,
},
["Longe collante"] = {
470474,
},
["[DNT] Cancel All Barge Auras"] = {
470476,
},
["Corrosion d’acide"] = {
470477,
},
["[DNT] Trading Post Kill Credit"] = {
470485,
},
["Lancer malfaisant"] = {
470489,
},
["Tempêtes inexorables"] = {
470490,
470491,
},
["Distribution de bombinettes"] = {
470498,
470499,
470502,
470504,
},
["Guardian Aura [DNT]"] = {
470505,
470577,
},
["[DNT] Maw - Arator Guardian Aura"] = {
470507,
},
["[DNT] Area - The Maw - Summon Arator"] = {
470508,
},
["Gardien resplendissant"] = {
470511,
},
["Sortir de la tempête"] = {
470514,
470530,
471413,
},
["Saisie entoilée"] = {
470515,
470561,
470563,
470565,
470567,
470569,
470576,
470583,
470584,
470585,
470586,
470708,
470711,
},
["Trianguler le signal"] = {
470520,
1219637,
1219638,
},
["Quitter la tempête"] = {
470521,
1216157,
},
["Désamorçage de la bombe"] = {
470522,
470525,
470526,
470527,
470528,
470529,
},
["Tempête en approche"] = {
470523,
1300374,
1300376,
1301993,
1304644,
},
["Hunt Cancel [DNT]"] = {
470524,
},
["[DNT] Luke Geoset Change Test"] = {
470531,
},
["Suzie Vrilleboulon"] = {
470533,
},
["Channel: Earth Beam to Target [DNT]"] = {
470539,
},
["Feuilles jumelles"] = {
470540,
},
["Ping Renzik [DNT]"] = {
470544,
},
["Prompte guérison améliorée"] = {
470549,
},
["Missile: Earth [DNT]"] = {
470550,
},
["Channel: Holy Beam to Target [DNT]"] = {
470551,
1225373,
1259354,
},
["Missile: Holy [DNT]"] = {
470552,
},
["Channel: Lava Beam to Target [DNT]"] = {
470553,
},
["Missile: Lava [DNT]"] = {
470554,
},
["Channel: Lightning Beam to Target [DNT]"] = {
470555,
},
["Missile: Lightning [DNT]"] = {
470557,
},
["12.0 Z2 - BESTIARY SPAWNS ACTIVE"] = {
470560,
},
["Afflux de rénovations"] = {
470562,
},
["Commandement de mine"] = {
470564,
},
["Choking on Smoke [DNT]"] = {
470572,
470573,
},
["Summon Alleria [DNT]"] = {
470578,
},
["Inspected [DNT]"] = {
470589,
},
["Détonation de givrefeu"] = {
470596,
},
["Mot de l’ombre : Nécrose"] = {
470599,
470600,
470601,
470625,
},
["Nécrose rémanente"] = {
470603,
},
["Infusion radieuse"] = {
470605,
470606,
470607,
470623,
},
["Brûlure radieuse"] = {
470608,
},
["Cris de dévastation mentale"] = {
470609,
},
["Cri de dévastation mentale"] = {
470610,
470611,
470615,
470616,
470617,
470618,
470619,
470620,
},
["Nécrose purulente"] = {
470624,
},
["Épines arcaniques"] = {
470628,
},
["Dague incendiaire"] = {
470634,
470636,
},
["Épée du seigneur général"] = {
470639,
470640,
},
["Volée volcanique"] = {
470649,
470650,
470651,
470652,
},
["Induction forcée"] = {
470668,
},
["Boîte à outils gobeline"] = {
470673,
},
["Mécano-noyau gobelin"] = {
470674,
},
["Élixir Brouillecaboche de luxe ultime"] = {
470675,
},
["[DNT] Detective Vision Test"] = {
470681,
},
["[DNT] Detective Vision Target"] = {
470682,
},
["Déflagration graisseflamme"] = {
470684,
},
["Coup de folie mécanique"] = {
470686,
470691,
470693,
470695,
},
["Invocation de sous-fifre du Vide asservi"] = {
470689,
},
["Incursion du Vide"] = {
470697,
},
["[DNT] Winner Name Callout"] = {
470699,
470822,
},
["Ping Alleria [DNT]"] = {
470707,
1221567,
1221569,
},
["<DNT> Arrow to Destination - T07"] = {
470709,
},
["<DNT> Cancel Arrow to Destination - T07"] = {
470710,
1233037,
},
["Snuffling Weekly Tracker<DNT>"] = {
470714,
},
["Kill Credit: Fruit Jumped On (ERW)"] = {
470718,
},
["Jump on Fruit - Proc [DNT]"] = {
470721,
470767,
},
["Act 1 - Q04a - Combat Conversation Area Trigger [DNT]"] = {
470722,
},
["11.1 Delves - Goblin - NPCs Interact - Ad on Aura - Dance and Applaud (Hufton)"] = {
470725,
},
["Fragmentation resplendissante"] = {
470726,
},
["Fracas sauté"] = {
470727,
470756,
},
["Pulvérisateur de gaz"] = {
470734,
470740,
},
["Jump on Fruit - Boss Emote [DNT]"] = {
470741,
},
["<DNT> Fear Nearby"] = {
470742,
},
["<DNT> Knockback"] = {
470751,
471446,
1272064,
},
["<DNT> Bounce Nearby"] = {
470752,
},
["Ping Targets [DNT]"] = {
470754,
1239515,
1266119,
1295758,
},
["11.0 Renown - Delves - Purchasable Rare Delve Key - Discount 1"] = {
470757,
},
["11.0 Renown - Delves - Purchasable Rare Delve Key - Discount 3"] = {
470758,
},
["11.0 Renown - Delves - Purchasable Rare Delve Key - Discount 2"] = {
470759,
},
["Rayon d’ablation"] = {
470760,
470761,
470794,
},
["11.0 Renown - Delves - Purchasable Rare Delve Key - 1"] = {
470763,
},
["11.0 Renown - Delves - Purchasable Rare Delve Key - 3"] = {
470764,
},
["11.0 Renown - Delves - Purchasable Rare Delve Key - 2"] = {
470765,
},
["Poings de kaja’mite"] = {
470766,
},
["Cosmetic - BarPatronStand and Drink Breakable (Draenei Female, Bar Drink)"] = {
470768,
},
["[Do not Use][DNT]Earth Trap"] = {
470769,
470780,
470787,
470809,
470812,
470834,
470835,
472495,
472496,
472497,
472498,
472499,
},
["<DNT> Arrow to Destination - T08"] = {
470770,
},
["<DNT> Cancel Arrow to Destination - T08"] = {
470771,
1233038,
},
["Kaja’ttaque"] = {
470772,
},
["<DNT> Arrow to Destination - T09/T16"] = {
470774,
},
["<DNT> Cancel Arrow to Destination - T09/T16"] = {
470775,
1233039,
1233044,
},
["Discussion fastidieuse"] = {
470776,
470801,
},
["Alignement des cristaux"] = {
470777,
470779,
},
["[DNT] Loot Real Eel"] = {
470799,
470802,
},
["[DNT] Soul Sickness"] = {
470803,
},
["11.1 Delves - Goblin - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
470805,
},
["<DNT> Cancel Gas Diffuser Aura"] = {
470811,
},
["<DNT> Cancel Arrow to Destination AND Cancel Aura"] = {
470813,
470887,
470924,
470992,
474266,
1233040,
1233042,
},
["[DNT] UIAction Test"] = {
470819,
},
["Extraire la citrine chantante"] = {
470821,
},
["Limon nocif"] = {
470831,
470839,
470843,
},
["Spawn cast [DNT]"] = {
470838,
},
["Volée de bave"] = {
470845,
470846,
470847,
},
["[Do not Use][DNT]Wild Bite"] = {
470851,
},
["Kill Credit: Crystal Aligned (ERW)"] = {
470852,
},
["Lance-sang"] = {
470855,
473840,
1215532,
1215537,
},
["Phase Lock"] = {
470861,
470862,
},
["Retirer Brave du peuple"] = {
470863,
},
["AI Say To Player (Override Points) to Demon Creator"] = {
470869,
},
["Goblin Work [DNT]"] = {
470870,
},
["Uppercut purulent"] = {
470873,
},
["RP Chat Bubble on Xal'atath [DNT]"] = {
470874,
1217182,
1235748,
},
["Xal'atath Broken Dome Stay Awhile Heard [DNT]"] = {
470875,
},
["Infestation de puces"] = {
470877,
},
["Entrée théâtrale"] = {
470878,
1251293,
1251350,
},
["Cape de reshii"] = {
470879,
},
["Generic: Root Self for 10 Seconds (Hufton)"] = {
470880,
},
["Moteur : modèle standard de Pozzik"] = {
470881,
},
["Moteur : GNZ souverain des cieux 9000"] = {
470882,
},
["Moteur : G77C Ultra"] = {
470883,
},
["Ouvrir le garage"] = {
470884,
},
["Transition Start Spell [DNT]"] = {
470885,
},
["Manipulation de feux d’artifice supplémentaires"] = {
470888,
},
["[DNT] Forge Device"] = {
470893,
},
["<DNT> Area Trigger Visibility - O2a"] = {
470894,
},
["<DNT> Area Trigger Visibility - O2b"] = {
470896,
},
["<DNT> Area Trigger Visibility - O2c"] = {
470897,
},
["<DNT> Cancel Arrow - O2a"] = {
470898,
},
["<DNT> Cancel Arrow - O2b"] = {
470899,
},
["<DNT> Cancel Arrow - O2c"] = {
470900,
},
["<DNT> Cancel All Auras and Channels - T11 - Party Time"] = {
470901,
1233041,
},
["Frappes fantômes"] = {
470902,
470903,
1239906,
1239907,
},
["[DNT] Placed Crystal Scanner"] = {
470904,
},
["Feux d’artifice distribués"] = {
470905,
},
["Évasion de geôle"] = {
470910,
},
["Notarisation du document"] = {
470911,
},
["Razeshi B."] = {
470914,
},
["Lot de journaux"] = {
470920,
},
["<DNT> Cancel Newspaper Delivery Aura"] = {
470921,
},
["Ping de livraison de journaux"] = {
470922,
},
["Carapace explosive"] = {
470925,
470930,
470953,
470954,
},
["Pause quotidienne – Éclosion"] = {
470927,
},
["Roues : roulécrase"] = {
470928,
},
["Roues : pneus lisses 55 cm"] = {
470929,
},
["Roues : GE86 performance"] = {
470931,
},
["Turbo : carbudingue mod. 0"] = {
470932,
},
["Collecte du titre de propriété notarié"] = {
470933,
},
["Turbo : manivelle"] = {
470934,
},
["Turbo : ébullivapeur"] = {
470935,
},
["Supériorité aérienne"] = {
470937,
},
["Klaxon de base"] = {
470938,
},
["Le buzzer"] = {
470939,
1223295,
},
["Fanfare au complet"] = {
470940,
1223299,
},
["Long et grave classique"] = {
470941,
1223294,
},
["Mélodies maniaques"] = {
470942,
1223296,
},
["Frénésie de plumes"] = {
470943,
},
["Aspect de l’hydre"] = {
470945,
},
["[DNT] Costumed"] = {
470951,
},
["Puissance cisaillante"] = {
470952,
},
["[DNT] Ice Rink"] = {
470956,
},
["[DNT] Scarab Gong Cooldown"] = {
470958,
},
["Cliquetis"] = {
470960,
1294849,
1294859,
1294876,
1294920,
},
["Piétinement draconique"] = {
470967,
},
["Glyphe de familier arcanique"] = {
470970,
470971,
},
["[DNT] Unbound Dissolve Out 2 sec"] = {
470972,
},
["<DNT> Learn Mount"] = {
470975,
},
["Protection foudroyante"] = {
470976,
},
["Électro-explosion surchargée"] = {
470979,
},
["Flatulence corrosive"] = {
470981,
},
["Autorisation de transport de corsaire"] = {
470984,
},
["Ping de collision avec un véhicule"] = {
470985,
},
["Plongeon dans la benne"] = {
470986,
470988,
470989,
},
["[DNT] Void Heart Cosmetic"] = {
470987,
471158,
},
["<DNT> Cancel Vehicle Mod Aura"] = {
470991,
},
["Stabilisateur de biodôme"] = {
470993,
},
["Solde de la Scribe de l’âme"] = {
470996,
},
["[DNT] High Priest Cosmetic"] = {
470997,
},
["[DNT] High Priest Attach Cosmetic"] = {
470998,
},
["Alchimie de Midnight"] = {
471003,
471016,
},
["Forge de Midnight"] = {
471004,
471017,
},
["Cuisine de Midnight"] = {
471005,
471018,
1257771,
},
["Enchantement de Midnight"] = {
471006,
471019,
},
["Ingénierie de Midnight"] = {
471007,
471020,
},
["Pêche de Midnight"] = {
471008,
471021,
1225340,
1257770,
},
["Calligraphie de Midnight"] = {
471010,
471025,
},
["Joaillerie de Midnight"] = {
471011,
471026,
},
["Travail du cuir de Midnight"] = {
471012,
471027,
},
["Minage de Midnight"] = {
471013,
471028,
},
["Dépeçage de Midnight"] = {
471014,
471029,
},
["Couture de Midnight"] = {
471015,
471030,
},
["Herboristerie de Midnight"] = {
471022,
},
["Act 2 - Q01 - K'aresh - Summoned Arator Guardian Aura [DNT]"] = {
471033,
},
["Act 2 - Q01 - Area - K'aresh - Summon Arator [DNT]"] = {
471035,
},
["Notarisation du titre de propriété"] = {
471049,
},
["Suivre le chant"] = {
471053,
471054,
471474,
},
["Veilleuse de Fusendo"] = {
471057,
471142,
},
["Télécommande de l’Écrouabouille"] = {
471058,
471059,
},
["Portail k’areshi"] = {
471060,
471061,
471062,
},
["As-des-Machines"] = {
471063,
},
["Highlight Blocker [DNT]"] = {
471065,
1229284,
},
["Ascendance traditionnelle"] = {
471066,
},
["Glyphe d’ascendance traditionnelle"] = {
471067,
},
["[DNT] Dig Override"] = {
471068,
},
["[DNT] Crystal Scanner Missile"] = {
471069,
},
["Boum dogs"] = {
471070,
471071,
471072,
},
["Piège de chasseuse du Vide d’Alleria"] = {
471079,
},
["Bourdonnement défectueux"] = {
471081,
471082,
},
["Mord-cheville"] = {
471088,
471467,
471470,
471477,
},
["S’équiper de la canne à pêche"] = {
471090,
},
["Destruction gastrique"] = {
471091,
471093,
},
["<DNT> Arrow to Destination - T14 - O1"] = {
471092,
},
["Animal de compagnie 1"] = {
471094,
},
["Binoculars [DNT]"] = {
471095,
1228099,
1258397,
},
["Animal de compagnie 2"] = {
471099,
},
["Animal de compagnie 3"] = {
471100,
},
["[DNT] Root Cosmetic"] = {
471101,
},
["<DNT> Cancel Arrow to Destination - T14 - 01"] = {
471104,
},
["ANNULER animal de compagnie 1"] = {
471105,
},
["ANNULER animal de compagnie 2"] = {
471106,
},
["ANNULER animal de compagnie 3"] = {
471107,
},
["<DNT> Arrow to Destination - T14 - O2a"] = {
471110,
},
["<DNT> Cancel Arrow to Destination - T14 - 02a"] = {
471111,
},
["<DNT> Arrow to Destination - T14 - O2b"] = {
471112,
},
["<DNT> Cancel Arrow to Destination - T14 - 02b"] = {
471113,
},
["<DNT> Arrow to Destination - T14 - O2c"] = {
471114,
},
["<DNT> Cancel Arrow to Destination - T14 - 02c"] = {
471115,
},
["<DNT> Cancel Arrow to Destination AND Cancel Auras"] = {
471116,
},
["[DNT] Push ActionSet O2a - Food Stall Vendor"] = {
471119,
},
["[DNT] Push ActionSet O2b - Cherry Garcia"] = {
471120,
},
["Grac"] = {
471121,
},
["[DNT] Push ActionSet O2c - Skedgit Cinderbangs"] = {
471122,
},
["Intermédiaire des sirènes"] = {
471123,
},
["Contrat : cartels de Terremine"] = {
471128,
471130,
471131,
471132,
},
["Action de nettoyage du personnage"] = {
471129,
},
["[DNT] Waterwalk"] = {
471133,
},
["Nova des arcanes"] = {
471136,
473251,
1270012,
},
["pscar test trinket 2"] = {
471140,
},
["[DND] Greench Pet Summon"] = {
471144,
},
["Maladie de l’âme"] = {
471159,
},
["Act 2 - Q03 - Group Stealth 01 - Alleria's Stealth Area Trigger [DNT]"] = {
471171,
},
["(DNT) Lightning Beam"] = {
471172,
},
["Vargus fait s’effondrer la grotte"] = {
471173,
},
["[DNT] Rune VFX"] = {
471184,
},
["Gémissements horribles"] = {
471187,
},
["Larron des sirènes"] = {
471192,
},
["<DNT> Tutorial"] = {
471196,
},
["<DNT> Maintain Area Trigger"] = {
471201,
},
["Missile: Posion [DNT]"] = {
471202,
},
["Channel: Poison Beam to Target [DNT]"] = {
471203,
1270396,
1286540,
},
["Channel: Necromancy Beam To Target [DNT]"] = {
471204,
1223649,
},
["Missile: Nercromancy [DNT]"] = {
471205,
},
["Missile: Water [DNT]"] = {
471207,
},
["Channel: Water Beam to Target [DNT]"] = {
471208,
},
["[DNT] Ringing Deeps to Undermine"] = {
471209,
1213686,
},
["Méga-aimant d’as de la casse"] = {
471211,
471212,
1219661,
1219662,
},
["Service spécial du Gallagio"] = {
471213,
471214,
},
["[DNT] Reshii Cloak Bark"] = {
471215,
},
["Petite bagarre"] = {
471218,
471219,
471714,
471716,
471721,
471723,
471724,
471725,
471756,
471757,
1215497,
1215869,
1215933,
1215938,
1215944,
1215945,
1215952,
1218235,
1218242,
1220991,
1220997,
1220999,
1221000,
1221006,
1221824,
1221825,
1221826,
},
["Accepter la quête : Xal’atath"] = {
471220,
},
["Escarpeur foudroyant"] = {
471223,
},
["Canon mitrailleur"] = {
471225,
1224669,
},
["[DNT] Capture Device - Impact"] = {
471230,
},
["Croc foudroyant"] = {
471232,
},
["[DNT] Capture Device - Channel, Self"] = {
471233,
},
["Act 2 - Q03 - Area - Fracture of Laacuna - Summon Arator [DNT]"] = {
471234,
},
["Act 2 - Q03 - Area - Fracture of Laacuna - Summon Alleria [DNT]"] = {
471235,
},
["Act 2 - Q03 - Fracture of Laacuna - Summoned Alleria Guardian Aura [DNT]"] = {
471237,
},
["[DNT] Capture Device - Dissolve"] = {
471238,
},
["Act 2 - Q03 - Fracture of Laacuna - Summoned Arator Guardian Aura [DNT]"] = {
471239,
},
["Tempête gardienne"] = {
471240,
471241,
},
["Courir !"] = {
471242,
},
["Récupération de ferraille"] = {
471243,
471254,
471255,
471260,
471292,
},
["Light Dash(DNT)"] = {
471244,
},
["[DNT] Flag Tracking Quest - Flame Gasket Closed"] = {
471248,
},
["[DNT] Flag Tracking Quest - Simple 05 - Treasure Looted"] = {
471249,
},
["[DNT]Flag Tracking Quest - Plunger Looted"] = {
471250,
},
["Hawker Cosmetic"] = {
471251,
},
["Lancer de golf"] = {
471256,
},
["Tir préventif"] = {
471257,
},
["Trait imprégné"] = {
471258,
},
["Vide anti-aérien"] = {
471262,
},
["Chahut"] = {
471274,
471276,
1245372,
},
["Act 2 - Q03 - Spy on Shadowlord Vesheen - Kill Credit to Player Only [DNT]"] = {
471281,
},
["Griffe touchée par la tempête"] = {
471282,
},
["Act 2 - Q03 - Alleria's Void Portal - Teleport to Quest Completion [DNT]"] = {
471284,
},
["Frénésie foudroyante"] = {
471285,
},
["[DNT] Capture Device - Override Aura"] = {
471288,
},
["Fléau massif"] = {
471293,
1232794,
},
["[DNT] Spellvis for Fireworks Hat"] = {
471297,
},
["Emballeur Mod. II"] = {
471299,
471308,
},
["[DNT] Zuldazar To Undermine"] = {
471300,
},
["Métamorphose du Vide"] = {
471306,
473671,
1217605,
1217607,
1225789,
1261907,
},
["Windy State [DNT]"] = {
471307,
},
["[DNT] Undermine to Zuldazar"] = {
471310,
1213698,
},
["S’accrocher désespérément"] = {
471312,
471328,
},
["[DNT] Undermine to Ringing Deeps"] = {
471314,
1213682,
},
["Contamination infâme"] = {
471316,
473602,
},
["Esprit d’acier 1"] = {
471317,
},
["Esprit d’acier 2"] = {
471318,
},
["Esprit d’acier 3"] = {
471320,
},
["Esprit d’acier 4"] = {
471321,
},
["Esprit d’acier 5"] = {
471322,
},
["Act 2 - Q03 - Devouring Seeker - Stealth Detection Circle [DNT]"] = {
471326,
},
["[DNT] Assist Crew - Wave Trigger Ping (REM)"] = {
471329,
},
["[DNT] Flag Tracking Quest - Simple 03 - Treasure Looted"] = {
471330,
},
["[DNT] Reverse Ping Player"] = {
471331,
},
["[DNT] Ping Importer"] = {
471332,
},
["Buisson instantané 9000"] = {
471336,
},
["Push Actionset - Suggest Names 01 [DNT]"] = {
471339,
},
["Push Actionset - Suggest Names 02 [DNT]"] = {
471340,
},
["Push Actionset - Suggest Names 03 [DNT]"] = {
471343,
},
["Sur la cible"] = {
471348,
474257,
},
["Journal de pêche – En savoir plus – « D’or »-ades"] = {
471349,
},
["Pointe de flèche en obsidienne"] = {
471350,
},
["Alimentez-la !"] = {
471352,
},
["[DNT] Spellvis for Tub Fire"] = {
471353,
},
["Apprendre la transmogrification : pelle du mathurin"] = {
471354,
},
["Apprendre la transmogrification : rame du mathurin"] = {
471356,
471357,
},
["Rage foudroyante"] = {
471358,
471370,
},
["« D’or »-ade"] = {
471359,
},
["Achèvement de quête"] = {
471360,
},
["No Winner BCT [DNT]"] = {
471362,
},
["Terremine"] = {
471365,
},
["Corde d’arc extensible"] = {
471366,
},
["[DNT] Flag Tracking Quest - Simple 06 - Treasure Looted"] = {
471367,
},
["L’or sur toute la ligne de Blair"] = {
471368,
},
["Détonation précise"] = {
471369,
474199,
},
["Apprendre la transmogrification : tranche-cou de cavalcade de tempête de seigneur du pillage"] = {
471377,
},
["Apprendre la transmogrification : rapière de cavalcade de tempête de seigneur du pillage"] = {
471378,
},
["Apprendre la transmogrification : sabre d’abordage de cavalcade de tempête de seigneur du pillage"] = {
471379,
},
["Apprendre la transmogrification : sceau de cavalcade de tempête de seigneur du pillage"] = {
471380,
},
["Apprendre la transmogrification : canon à main de cavalcade de tempête de seigneur du pillage"] = {
471381,
},
["Propulseur personnel de pilote d’essai"] = {
471383,
},
["Apprendre la transmogrification : coiffe fringante de second"] = {
471384,
},
["Apprendre la transmogrification : couvre-chef fringant de second"] = {
471385,
},
["Apprendre la transmogrification : tricorne de cavalcade de tempête de seigneur du pillage"] = {
471386,
},
["Apprendre la transmogrification : vieux bandeau de seigneur du pillage"] = {
471387,
},
["Apprendre la transmogrification : vieux chapeau de seigneur du pillage"] = {
471388,
},
["Apprendre la transmogrification : spallières de cavalcade de tempête de seigneur du pillage"] = {
471389,
},
["Apprendre la transmogrification : cape de cavalcade de tempête de seigneur du pillage"] = {
471390,
},
["Apprendre la transmogrification : gilet de cavalcade de tempête de seigneur du pillage"] = {
471391,
},
["Apprendre la transmogrification : crispins de cavalcade de tempête de seigneur du pillage"] = {
471392,
},
["Apprendre la transmogrification : chapardeurs de cavalcade de tempête de seigneur du pillage"] = {
471393,
},
["Apprendre la transmogrification : cordelière de cavalcade de tempête de seigneur du pillage"] = {
471395,
},
["Apprendre la transmogrification : chausses de cavalcade de tempête de seigneur du pillage"] = {
471396,
},
["Apprendre la transmogrification : socques de cavalcade de tempête de seigneur du pillage"] = {
471397,
},
["Invocation de drone"] = {
471398,
1216105,
},
["Carambolage incessant"] = {
471403,
471506,
471507,
471508,
471509,
471510,
471849,
471853,
},
["Pirate des Flots noirs"] = {
471404,
472090,
},
["[DNT] Stomp Dust"] = {
471405,
},
["[DNT] Roller Ball"] = {
471406,
},
["[DNT] Strange Storm"] = {
471409,
},
["Disparition de drone"] = {
471410,
},
["Remous de tempête"] = {
471412,
},
["Griffe imprégnée"] = {
471416,
471417,
},
["Act 2 - Q03 - Gloom Hunter Transform + Name [DNT]"] = {
471418,
},
["[DNT] Curious Cloud"] = {
471420,
},
["[DNT] Ping Cloud Bunny"] = {
471422,
},
["Enduit obscur"] = {
471423,
1216557,
},
["Barrage concentré"] = {
471426,
},
["Efficacité accrue améliorée"] = {
471427,
},
["Le nombre fait la précision"] = {
471428,
},
["[DNT] Spellvis for Suspicious Book"] = {
471430,
},
["Channel: Broker Beam to Target [DNT]"] = {
471431,
1249241,
},
["[NYI] Nitro Boost"] = {
471448,
},
["Malédiction de l’héritage perdu"] = {
471449,
},
["Enter Riot Phase [DNT]"] = {
471451,
},
["Exit Riot Phase [DNT]"] = {
471452,
},
["<DNT> Test Bar"] = {
471457,
},
["Rôtisseur de Vrilleboulon"] = {
471459,
471460,
471463,
471486,
},
["Player Copy [DNT]"] = {
471469,
471471,
471472,
472685,
472687,
472689,
1231068,
1231069,
1231071,
1231177,
1231180,
},
["Using Controller [DNT]"] = {
471475,
},
["Missile: Cosmic Void [DNT]"] = {
471476,
},
["Channel: Cosmic Void Beam to Target [DNT]"] = {
471478,
1231209,
1240150,
1256248,
1259353,
1263864,
1269129,
1269131,
1269132,
1269133,
1269147,
1278122,
1286609,
},
["Brisbrille"] = {
471479,
473464,
},
["Apprendre le sort : Brisbrille"] = {
471488,
},
["[DNT]Cosmic spawn missile"] = {
471489,
472796,
472826,
},
["Explosion de lumiflamme"] = {
471490,
},
["Protection d’Ursol"] = {
471491,
471492,
},
["Slime Bubble [DNT]"] = {
471496,
},
["Mots durables"] = {
471504,
},
["Act 2 - Q05a - Ancestral K'areshi Relic repossessed Kill Credit [DNT]"] = {
471515,
},
["<DNT> Energize"] = {
471519,
},
["<DNT> Energize Aura"] = {
471520,
},
["Signe de l’exploration"] = {
471521,
},
["Fureur de l’éclair"] = {
471525,
},
["Glyphe d’ascendance énergétique"] = {
471527,
},
["Ascendance énergétique"] = {
471528,
},
["Act 2 - Q05a/b - Quest Accept Conversation [DNT]"] = {
471529,
},
["[DNT] Ambush Jump"] = {
471532,
471533,
471534,
471540,
},
["Bourdon ponctuel"] = {
471538,
},
["Cancel Beam [DNT]"] = {
471539,
},
["Pichet Moxie de Verr"] = {
471548,
474376,
},
["Lanterne vacillante"] = {
471549,
},
["Summon: Void Spark [DNT]"] = {
471550,
},
["Enhance Zone [DNT]"] = {
471551,
471558,
},
["Channel: Necromancy Nova (Low) [DNT]"] = {
471552,
},
["Crates [DNT]"] = {
471553,
},
["Plongée phasique"] = {
471554,
474435,
1214374,
1220442,
1228066,
1230109,
1232207,
1232742,
1236571,
1236777,
1237673,
1237674,
1237781,
1237787,
1240870,
1243380,
},
["Roi du carnage"] = {
471557,
1220677,
1220733,
},
["Leash Area Trigger [DNT]"] = {
471560,
},
["Thrayir, les Yeux de la sirène"] = {
471562,
},
["Radio Rebond"] = {
471567,
},
["Void Spark - Destroyed [DNT]"] = {
471569,
},
["[DNT]Player Ping"] = {
471581,
471582,
},
["Mobilisation des mécadrones"] = {
471585,
471593,
471595,
472036,
472038,
472103,
472109,
472110,
472349,
472862,
473386,
473839,
},
["Act 2 - Q07 - Alleria Throw Trap 01 - Throw [DNT]"] = {
471586,
},
["Act 2 - Q07 - Alleria Throw Trap 03 - Demon Creator Summon Personal Invis Trap [DNT]"] = {
471589,
},
["Émeute !"] = {
471590,
},
["Enter Combat Phase [DNT]"] = {
471591,
},
["Cosmetic - Oily Smoke with Sparks (Chest)"] = {
471599,
},
["Forgefer Express"] = {
471605,
473705,
1293516,
},
["Regard de Xal’atath"] = {
471606,
471635,
471641,
472453,
472463,
472471,
472472,
472492,
472493,
},
["[DNT] Xal'athat's Gaze"] = {
471607,
},
["Téléportation vers Forgefer"] = {
471608,
},
["Déguisement en négociant"] = {
471610,
},
["[DNT] Bee on Head"] = {
471612,
},
["[DNT] Despawn Clone"] = {
471613,
},
["[DNT] Freeze Tag - Vulpin Cosmetics"] = {
471615,
},
["Boss d’arène – Suivi de mort"] = {
471617,
},
["[DNT] Exhaust Vents Missiles"] = {
471618,
},
["Ruée de tempête"] = {
471620,
471621,
471622,
},
["Dummy Aura - Disable Costume VOs [DNT]"] = {
471624,
},
["Attaque combo"] = {
471633,
},
["Barrage céleste"] = {
471636,
471644,
471680,
471682,
471683,
471717,
471752,
471753,
471754,
471844,
471861,
472353,
472390,
472391,
472392,
472393,
472394,
472395,
472396,
472397,
472398,
472399,
472400,
472401,
472402,
472403,
472406,
472407,
472408,
472409,
472410,
472416,
472417,
472424,
472881,
1214831,
1214832,
},
["[DNT] Xal'atath's Gaze"] = {
471637,
471642,
},
["[DNT] Biker Weapons Destroyed Kill Credit"] = {
471639,
},
["Canon infernal 3000"] = {
471640,
471647,
},
["Act 2 - Q07 - Combat Start Area Trigger [DNT]"] = {
471649,
},
["[DNT] Accept Conversation"] = {
471651,
1220505,
1221777,
1223734,
1224010,
1272857,
1284000,
1285062,
},
["Diffusion des ordres"] = {
471652,
471659,
1216413,
},
["Puissance ascendante"] = {
471654,
},
["Lancer la campagne des chroniques du roi-liche"] = {
471655,
471656,
471657,
471658,
1214132,
1285800,
},
["Salve prolongée"] = {
471663,
471670,
471674,
471677,
471678,
},
["Rapide comme la nuit"] = {
471664,
471672,
472224,
472226,
472227,
},
["Offensif : Barrage céleste"] = {
471665,
},
["Membrane visqueuse"] = {
471669,
},
["Grenade cramoisie"] = {
471671,
},
["Immunité à l’emprise des profondeurs"] = {
471676,
},
["Plaque de portation de Ve’nari"] = {
471679,
1220617,
1224021,
1249518,
},
["Force des profondeurs"] = {
471681,
},
["On Quest Accept - Flying Segment"] = {
471686,
},
["Cellule thermique"] = {
471687,
471688,
},
["Centrale électrique"] = {
471689,
471690,
},
["Électrobouclier-3000"] = {
471692,
},
["Suralimentation !"] = {
471693,
},
["Serregriffe"] = {
471696,
},
["Apprendre le sort : Serregriffe"] = {
471697,
},
["Act 2 - Q07 - Summon Shadowlord Vesheen [DNT]"] = {
471700,
},
["Act 2 - Q07 - Summon Arator [DNT]"] = {
471702,
},
["Lance-roquettes réduit au silence"] = {
471704,
471705,
471709,
},
["[DNT] Force Cast Clone Despawn"] = {
471710,
},
["[DNT] Test Sound Gold Bolt Small"] = {
471712,
},
["[DNT] Test Sound Gold Bolt Medium"] = {
471713,
},
["Repousse du corail"] = {
471732,
},
["Algue curative"] = {
471733,
},
["[DNT] Test Sound Gold Bolt"] = {
471735,
},
["Éjection de varech"] = {
471736,
471738,
471739,
471740,
1217456,
},
["[DNT] Test Sound Gold Channel Omni"] = {
471737,
},
["Souffle marin"] = {
471744,
},
["Apprendre le sort : crocilisque nocturne de seigneur du pillage"] = {
471747,
},
["Batterie thermique"] = {
471749,
471856,
471869,
},
["Cadeau annonciateur"] = {
471751,
},
["Faveur de l’empereur"] = {
471761,
},
["Ensemble : armure de l’aspirant forgé en étoffe"] = {
471764,
},
["Ensemble : armure de l’aspirant forgé en cuir"] = {
471765,
},
["Ensemble : cottes de mailles de l’aspirant forgé"] = {
471766,
},
["Ensemble : armure de plaques de l’aspirant forgé"] = {
471767,
},
["Ensemble : armure de chevalier de la mort du gladiateur forgé"] = {
471768,
},
["Ensemble : armure de chasseur de démons du gladiateur forgé"] = {
471769,
},
["Ensemble : armure de druide du gladiateur forgé"] = {
471770,
},
["Ensemble : armure d’évocateur du gladiateur forgé"] = {
471771,
},
["Ensemble : armure de chasseur du gladiateur forgé"] = {
471772,
},
["Ensemble : armure de mage du gladiateur forgé"] = {
471773,
},
["Ensemble : armure de moine du gladiateur forgé"] = {
471774,
},
["Ensemble : armure de paladin du gladiateur forgé"] = {
471775,
},
["Ensemble : armure de prêtre du gladiateur forgé"] = {
471776,
},
["Ensemble : armure de voleur du gladiateur forgé"] = {
471777,
},
["Ensemble : armure de chaman du gladiateur forgé"] = {
471778,
},
["Ensemble : armure de démoniste du gladiateur forgé"] = {
471779,
},
["Ensemble : armure de guerrier du gladiateur forgé"] = {
471780,
},
["Ensemble : armure de chevalier de la mort du gladiateur forgé d’élite"] = {
471781,
},
["Ensemble : armure de chasseur de démons du gladiateur forgé d’élite"] = {
471782,
},
["Ensemble : armure de druide du gladiateur forgé d’élite"] = {
471783,
},
["Trombe de flèches"] = {
472671,
472672,
472682,
472691,
474528,
474552,
1282886,
1282893,
1282895,
1282911,
1283130,
},
["Ensemble : armure d’évocateur du gladiateur forgé d’élite"] = {
471784,
},
["Ensemble : armure de chasseur du gladiateur forgé d’élite"] = {
471785,
},
["Ensemble : armure de mage du gladiateur forgé d’élite"] = {
471786,
},
["Ensemble : armure de moine du gladiateur forgé d’élite"] = {
471787,
},
["Ensemble : armure de paladin du gladiateur forgé d’élite"] = {
471788,
},
["Ensemble : armure de prêtre du gladiateur forgé d’élite"] = {
471789,
},
["Ensemble : armure de voleur du gladiateur forgé d’élite"] = {
471790,
},
["Ensemble : armure de chaman du gladiateur forgé d’élite"] = {
471791,
},
["Ensemble : armure de démoniste du gladiateur forgé d’élite"] = {
471792,
},
["Ensemble : armure de guerrier du gladiateur forgé d’élite"] = {
471793,
},
["Ensemble : armure de l’aspirant adulé en étoffe"] = {
471794,
},
["Ensemble : armure de l’aspirant adulé en cuir"] = {
471795,
},
["Ensemble : cottes de mailles de l’aspirant adulé"] = {
471796,
},
["Parley"] = {
471798,
473459,
},
["Apprendre le sort : Parley (mascotte)"] = {
471799,
},
["Temps des courses : Ruée effrénée"] = {
471801,
},
["Temps des courses : Cavalcade de la casse"] = {
471802,
},
["Temps des courses : Croisière du casino"] = {
471803,
},
["Temps des courses : Slalom sablonneux"] = {
471804,
},
["Flèches turbulentes"] = {
471810,
472635,
474681,
1253977,
},
["Pétard"] = {
471811,
},
["Ensemble : armure de plaques de l’aspirant adulé"] = {
471812,
},
["Ensemble : armure de chevalier de la mort du gladiateur adulé"] = {
471813,
},
["Ensemble : armure de chasseur de démons du gladiateur adulé"] = {
471814,
},
["Ensemble : armure de druide du gladiateur adulé"] = {
471815,
},
["Ensemble : armure d’évocateur du gladiateur adulé"] = {
471816,
},
["Ensemble : armure de chasseur du gladiateur adulé"] = {
471817,
},
["Ensemble : armure de mage du gladiateur adulé"] = {
471818,
},
["Ensemble : armure de moine du gladiateur adulé"] = {
471819,
},
["Ensemble : armure de paladin du gladiateur adulé"] = {
471820,
},
["Ensemble : armure de prêtre du gladiateur adulé"] = {
471821,
},
["Ensemble : armure de voleur du gladiateur adulé"] = {
471822,
},
["Ensemble : armure de chaman du gladiateur adulé"] = {
471823,
},
["Ensemble : armure de démoniste du gladiateur adulé"] = {
471824,
},
["Ensemble : armure de guerrier du gladiateur adulé"] = {
471825,
},
["Ensemble : armure de chevalier de la mort du gladiateur adulé d’élite"] = {
471826,
},
["Ensemble : armure de chasseur de démons du gladiateur adulé d’élite"] = {
471827,
},
["Ensemble : armure de druide du gladiateur adulé d’élite"] = {
471828,
},
["Ensemble : armure d’évocateur du gladiateur adulé d’élite"] = {
471829,
},
["Ensemble : armure de chasseur du gladiateur adulé d’élite"] = {
471830,
},
["Ensemble : armure de mage du gladiateur adulé d’élite"] = {
471831,
},
["Ensemble : armure de moine du gladiateur adulé d’élite"] = {
471832,
},
["Ensemble : armure de paladin du gladiateur adulé d’élite"] = {
471833,
},
["Ensemble : armure de prêtre du gladiateur adulé d’élite"] = {
471834,
},
["Ensemble : armure de voleur du gladiateur adulé d’élite"] = {
471835,
},
["Ensemble : armure de chaman du gladiateur adulé d’élite"] = {
471836,
},
["Ensemble : armure de démoniste du gladiateur adulé d’élite"] = {
471837,
},
["Ensemble : armure de guerrier du gladiateur adulé d’élite"] = {
471838,
},
["Réparation du câblage"] = {
471841,
471845,
},
["Percolation violente"] = {
471843,
471846,
471847,
471850,
471854,
471855,
471857,
},
["Siphonnage de souvenirs"] = {
471859,
},
["On Quest Accept - Ch2 - start"] = {
471866,
},
["Conversation scénique 2 JdR"] = {
471871,
},
["[DNT] Inspect Crystal"] = {
471873,
},
["Emerge VFX"] = {
471874,
},
["Hurlement du chef de meute"] = {
471876,
471877,
471878,
472324,
472325,
1223786,
},
["Conversation scénique JdR (aucun casino)"] = {
471880,
},
["Hurlement de la wyverne"] = {
471881,
1222271,
},
["Conversation scénique JdR (contresens)"] = {
471883,
471884,
471885,
471886,
471887,
471888,
},
["Conversation scénique 3 JdR"] = {
471890,
},
["Échelle : 95-105 %"] = {
471891,
},
["Rat rusé"] = {
471893,
},
["Rat de laboratoire"] = {
471895,
},
["Rat trempé d’acide"] = {
471896,
},
["Cancrelat"] = {
471897,
},
["Écoulement alchimique"] = {
471898,
1221526,
},
["Écrabouilleur"] = {
471899,
},
["Lunettes"] = {
471900,
},
["Bouriffe"] = {
471901,
},
["Contremaître"] = {
471902,
},
["Frimouss"] = {
471903,
},
["Somnol"] = {
471904,
},
["Throw Junk [DNT]"] = {
471905,
},
["Déchet à potentiel"] = {
471906,
},
["Crabe de la KapitalRisk"] = {
471908,
},
["Crabe obusier"] = {
471909,
},
["Crabe cavernicole"] = {
471910,
},
["Crabe de Kaja"] = {
471911,
},
["Grenouille tropicale"] = {
471912,
},
["Une simple ordure"] = {
471913,
},
["Crabe coquille-pâle"] = {
471917,
},
["Poing-roquette"] = {
471918,
},
["Porte-barrique des Flots noirs"] = {
471920,
},
["Préposé de la KapitalRisk"] = {
471921,
},
["M. ARCHÉO"] = {
471922,
1213429,
},
["Sapeur à usage personnel"] = {
471923,
},
["Larbin de Gentepression"] = {
471924,
},
["Cameloteur de Baille-Fonds"] = {
471925,
},
["Conduite percée"] = {
471928,
473212,
},
["Jet liquéfiant"] = {
471931,
473328,
},
["Vermine mod. II"] = {
471932,
},
["Fusendo miniature"] = {
471933,
},
["Robocoq vert"] = {
471934,
},
["Méga-méca-gorille"] = {
471935,
},
["Ultrasauteur EX"] = {
471937,
},
["Mécasaure cramoisi"] = {
471939,
},
["Professeur Mandal"] = {
471940,
},
["Mécagophère"] = {
471941,
},
["Mécasaure brise-vague"] = {
471942,
},
["Coassotron à ressort"] = {
471943,
},
["Mécasaure viridien"] = {
471944,
},
["Mini Torq"] = {
471945,
},
["Poule en fer"] = {
471946,
},
["Crocolopulence"] = {
471948,
},
["Conversation scénique 4 JdR"] = {
471949,
},
["Conversation scénique 5 JdR"] = {
471950,
},
["Flammes voyageuses"] = {
471953,
471957,
471992,
474731,
1223999,
},
["Conversation scénique 6 JdR"] = {
471955,
},
["Conversation scénique JdR (moitié)"] = {
471956,
},
["Conversation scénique 7 JdR"] = {
471958,
471989,
},
["Ensemble : armure de l’aspirant astral en étoffe"] = {
471959,
},
["Ensemble : armure de l’aspirant astral en cuir"] = {
471960,
},
["Ensemble : cotte de mailles de l’aspirant astral"] = {
471961,
},
["Ensemble : armure de plaques de l’aspirant astral"] = {
471962,
},
["Ensemble : armure de chevalier de la mort du gladiateur astral"] = {
471963,
},
["Ensemble : armure de chasseur de démons du gladiateur astral"] = {
471964,
},
["Ensemble : armure de druide du gladiateur astral"] = {
471965,
},
["Ensemble : armure d’évocateur du gladiateur astral"] = {
471966,
},
["Ensemble : armure de chasseur du gladiateur astral"] = {
471967,
},
["Ensemble : armure de mage du gladiateur astral"] = {
471968,
},
["Ensemble : armure de moine du gladiateur astral"] = {
471969,
},
["Ensemble : armure de paladin du gladiateur astral"] = {
471970,
},
["Ensemble : armure de prêtre du gladiateur astral"] = {
471971,
},
["Ensemble : armure de voleur du gladiateur astral"] = {
471972,
},
["Ensemble : armure de chaman du gladiateur astral"] = {
471973,
},
["Ensemble : armure de démoniste du gladiateur astral"] = {
471974,
},
["Ensemble : armure de guerrier du gladiateur astral"] = {
471975,
},
["Ensemble : armure de chevalier de la mort du gladiateur astral d’élite"] = {
471976,
},
["Ensemble : armure de chasseur de démons du gladiateur astral d’élite"] = {
471977,
},
["Ensemble : armure de druide du gladiateur astral d’élite"] = {
471978,
},
["Ensemble : armure d’évocateur du gladiateur astral d’élite"] = {
471979,
},
["Ensemble : armure de chasseur du gladiateur astral d’élite"] = {
471980,
},
["Ensemble : armure de mage du gladiateur astral d’élite"] = {
471981,
},
["Ensemble : armure de moine du gladiateur astral d’élite"] = {
471982,
},
["Ensemble : armure de paladin du gladiateur astral d’élite"] = {
471983,
},
["Ensemble : armure de prêtre du gladiateur astral d’élite"] = {
471984,
},
["Ensemble : armure de voleur du gladiateur astral d’élite"] = {
471985,
},
["Ensemble : armure de chaman du gladiateur astral d’élite"] = {
471986,
},
["Ensemble : armure de démoniste du gladiateur astral d’élite"] = {
471987,
},
["Ensemble : armure de guerrier du gladiateur astral d’élite"] = {
471988,
},
["Conversation scénique 8 JdR"] = {
471991,
},
["Conversation scénique 9 JdR"] = {
471994,
},
["Morsure de dent en or"] = {
471996,
472069,
},
["Ombre et lumière"] = {
471997,
471998,
472000,
},
["Global - Replace Stand With ReadyUnarmed (Spawn)"] = {
472003,
},
["Global - Replace Stand With Ready2H (Spawn)"] = {
472004,
},
["Conversation scénique 10 JdR"] = {
472007,
},
["Conversation scénique 11 JdR"] = {
472008,
},
["Arsenal : armes de l’aspirant forgé"] = {
472010,
},
["Arsenal : armes du gladiateur forgé"] = {
472011,
},
["Arsenal : armes du gladiateur forgé d’élite"] = {
472012,
},
["Arsenal : armes de l’aspirant adulé"] = {
472013,
},
["Arsenal : armes du gladiateur adulé"] = {
472014,
},
["Arsenal : armes du gladiateur adulé d’élite"] = {
472015,
},
["Conversation scénique 12 JdR"] = {
472016,
},
["Réserve de Terremine"] = {
472017,
},
["Gloutonnerie énergique"] = {
472019,
},
["Arsenal : armes de l’aspirant astral"] = {
472021,
},
["Arsenal : armes du gladiateur astral"] = {
472022,
},
["Arsenal : armes du gladiateur astral d’élite"] = {
472023,
},
["Conversation scénique 13 JdR"] = {
472024,
},
["Conversation scénique 14 JdR"] = {
472025,
},
["Void Spark - Complete [DNT]"] = {
472026,
},
["Conversation scénique 15 JdR"] = {
472027,
},
["Ab-Sang"] = {
472028,
472177,
472179,
472183,
472193,
472203,
1219478,
1222347,
},
["Conversation scénique 16 JdR"] = {
472029,
},
["Conversation scénique 17 JdR"] = {
472033,
},
["Conversation scénique 18 JdR"] = {
472034,
},
["Conversation scénique 19 JdR"] = {
472037,
},
["[DNT] Xal'aport on Player"] = {
472040,
},
["[Do not use][DNT]Intrepid Strike"] = {
472055,
},
["Chaud chaos"] = {
472056,
472057,
},
["Runes chantantes"] = {
472065,
},
["Marqueur des Marcheurs du temps TBC"] = {
472067,
},
["Marqueur des Marcheurs du temps WLK"] = {
472068,
},
["Verrouillée : foudre"] = {
472075,
},
["Verrouillées : pièce et bombe"] = {
472076,
},
["Hâte instable"] = {
472077,
472085,
472086,
},
["Verrouillée : flamme"] = {
472078,
},
["Verrouillée : pièce"] = {
472079,
},
["Verrouillée : bombe"] = {
472080,
},
["Verrouillées : pièce et foudre"] = {
472082,
},
["Verrouillées : flamme et bombe"] = {
472083,
},
["Verrouillées : flamme et pièce"] = {
472087,
},
["Verrouillées : foudre et bombe"] = {
472088,
},
["Verrouillées : foudre et flamme"] = {
472089,
},
["Réanimation de squelettes"] = {
472093,
472105,
472106,
472107,
472108,
472119,
472147,
},
["[PH] Strengthen Cyrce's Circlet - REUSE"] = {
472099,
},
["Boss gobelin"] = {
472100,
472101,
1216936,
},
["Non verrouillée"] = {
472123,
},
["Turbo-Draineur 5000"] = {
472125,
472127,
472350,
472580,
},
["Expertise d’assainissement singulière 3"] = {
472152,
},
["Le tir magistral"] = {
472153,
472169,
1322569,
},
["Commanding Roar [PH]"] = {
472155,
},
["Gangroptère du gladiateur astral"] = {
472157,
},
["Expertise d’assainissement singulière 2"] = {
472160,
},
["Pensée expansive 2"] = {
472163,
},
["Pensée expansive 3"] = {
472164,
},
["Impulsion mentale"] = {
472165,
},
["Surcharge du champ de ferraille 9001"] = {
472167,
},
["[DNT] Ping Bargus"] = {
472168,
472690,
},
["Recharge du champ de ferraille 9001"] = {
472170,
472171,
},
["Surcharge imminente du champ de ferraille 9001"] = {
472172,
},
["[DNT] Awaken Construct"] = {
472176,
},
["Briser la volonté de Vesheen"] = {
472192,
},
["Tachounet"] = {
472194,
},
["Lancer de tempête"] = {
472198,
472199,
472207,
1231584,
},
["[DNT] Guide Flame"] = {
472200,
},
["[DNT] Guide Flame - Visual"] = {
472201,
},
["[DNT][DNT] Kill Aura Credit Test - Desolace"] = {
472202,
},
["Déploiement du mécanoporteur"] = {
472204,
472206,
472208,
},
["[DNT][DNT] Desolace Credit Check"] = {
472205,
},
["[DNT] Flag Tracking Quest 01"] = {
472209,
},
["Module de redéploiement"] = {
472219,
1215463,
1217281,
},
["Hargne caustique"] = {
472220,
472222,
1221259,
1221791,
},
["Totem d’eau louche de Minelor"] = {
472221,
},
["Hargne galvanisée"] = {
472223,
472225,
1221256,
1221790,
},
["Nouveau totem de terre de Minelor"] = {
472230,
},
["Canon rugissant à déflagration"] = {
472231,
472233,
472237,
472242,
473154,
473219,
474602,
1218505,
1220510,
},
["Renforcement d’Alleria"] = {
472240,
},
["[DNT] - disable flying"] = {
472249,
},
["Renforcer Alleria"] = {
472250,
},
["Polluants en quarantaine"] = {
472251,
472252,
},
["Lanceur lunaire"] = {
472253,
},
["add decor item test"] = {
472255,
},
["Totem de feu réparé de Minelor"] = {
472260,
},
["Survivre à la tempête du Vide !"] = {
472262,
},
["Holding Remote Control [DNT]"] = {
472680,
472698,
1215166,
},
["Act 2 - Q08 - Void storm survived 04 - Trigger Spell on Missile Impact [DNT]"] = {
472268,
1221323,
},
["Act 2 - Q08 - Void storm survived 06 - Kill Credit with Label to Player Only [DNT]"] = {
472272,
},
["Renforcer l’armure"] = {
472273,
},
["Transporte du dépolluant"] = {
472275,
},
["Jet de dépolluant"] = {
472276,
},
["[DNT] Raz'ida CDI change"] = {
472278,
},
["Stomp Trigger [DNT]"] = {
472279,
472280,
},
["Transport des polluants"] = {
472281,
},
["Pickup Trigger [DNT]"] = {
472282,
472283,
},
["Small Visual [DNT]"] = {
472285,
},
["Large Visual [DNT]"] = {
472286,
},
["Ignition d’étincexplosion"] = {
472295,
472296,
472297,
472306,
1214687,
1218338,
},
["Icône de flamme"] = {
472308,
},
["Icône de pièce"] = {
472309,
},
["Icône de bombe"] = {
472310,
},
["[DNT] Clear Zaps"] = {
472313,
},
["Act 2 - Q08 - Area - Shan'dorah - Summon Arator [DNT]"] = {
472314,
},
["Act 2 - Q08 - Arator's Resist Vesheen's Power Area Trigger [DNT]"] = {
472316,
},
["Aider Arator"] = {
472318,
},
["11.0 Delves - Nerubian01 - Stuck Goblin Flailing (Hufton)"] = {
472319,
},
["Vétéran de Forgefer"] = {
472321,
472650,
473169,
473233,
473234,
473237,
473241,
473250,
1223582,
},
["[NYI] Lasso Ability"] = {
472322,
},
["Résister au pouvoir de Vesheen"] = {
472328,
472344,
},
["Frappe rancunière"] = {
472329,
},
["Terrain étudié"] = {
472338,
},
["[DNT] Brother 01 Credit"] = {
472341,
},
["[DNT] Brother 02 Credit"] = {
472342,
},
["[DNT] Brother 03 Credit"] = {
472343,
},
["Foudre et bombe"] = {
472346,
472347,
473030,
473140,
473141,
},
["Machine pacifiste"] = {
472351,
473021,
473031,
473033,
473041,
473045,
473048,
473055,
1213551,
1215044,
1215045,
1215050,
1215052,
1215054,
1215240,
1215958,
1215959,
1215960,
1215962,
1215963,
1215964,
1215970,
1221255,
1221261,
1221264,
1221285,
1221286,
1232541,
1232542,
1232684,
1232696,
1233162,
},
["Convocation pressante"] = {
472352,
},
["Procession divine"] = {
472361,
},
["Point de vue de Brann"] = {
472362,
472422,
472964,
},
["[DNT] Unseeming Shift - +5 Stacks"] = {
472363,
},
["Allez-vous-en !"] = {
472365,
},
["Ne restez pas dans les toiles !"] = {
472366,
},
["Act 2 - Q08 - Arator Halfway to Shadowlord Vesheen 02 - Conversation [DNT]"] = {
472367,
},
["Johnny La Classe"] = {
472369,
},
["Totem d’air surutilisé de Minelor"] = {
472371,
},
["Oil Splash [DNT]"] = {
472372,
},
["Counter Check [DNT]"] = {
472373,
472377,
1215764,
1215765,
1215777,
1215778,
},
["Completion Event [DNT]"] = {
472375,
1215763,
1215780,
},
["Preload (DNT)"] = {
472376,
472379,
473167,
473174,
473175,
1286940,
},
["Mettre en pause l’histoire"] = {
472380,
},
["Missile [DNT]"] = {
472382,
1215935,
1232340,
},
["[DNT] Unbound Dissolve Out 3 sec"] = {
472383,
},
["[DNT] Flickering Lantern - NPC"] = {
472385,
},
["[DNT] Treasure - Complex 01 Complete"] = {
472386,
},
["Afflux conducteur"] = {
472389,
},
["Holding Clothes [DNT]"] = {
472427,
},
["Implosion de force perçante"] = {
472428,
1244993,
},
["Holding Cards [DNT]"] = {
472429,
},
["Holding Pool Floaties [DNT]"] = {
472430,
},
["Évangélisme"] = {
472433,
},
["[DNT] Sahra Color"] = {
472436,
},
["[DNT] Ghost Blue"] = {
472437,
},
["[DNT] Ghost Purple"] = {
472438,
},
["Rose vivante"] = {
472439,
},
["Test de toile grappin"] = {
472441,
472444,
},
["[DNT] Inner Sanctum Arcane Storm"] = {
472442,
},
["Coucou toi !"] = {
472445,
},
["Transport d’un individu gobelin inconscient"] = {
472448,
},
["Cosmetic - Goblin - Sleep (Dead Anim+ZzZ)"] = {
472451,
},
["Bunny Arrow Visual"] = {
472455,
472473,
472494,
473588,
},
["Chapeau confortable"] = {
472456,
1283801,
},
["Canalisation de Naga"] = {
472459,
},
["Chargeur de missiles"] = {
472460,
},
["Réappropriateur imprégné de ténèbres"] = {
472461,
472462,
},
["Grappin-saisissant 9000"] = {
472464,
},
["Potion de marche sur l’eau instable"] = {
472467,
472470,
},
["[DNT] Rage"] = {
472469,
},
["Carburant abominable"] = {
472474,
472475,
472510,
472511,
},
["Fureur ursine"] = {
472476,
472478,
},
["Ensemble : épaulières vraiment sincères"] = {
472477,
},
["Balai de sorcière de l’amour"] = {
472479,
},
["Modificateurs de DPS"] = {
472483,
1266068,
1266075,
},
["Balayeur de Lune-d’Argent"] = {
472487,
},
["Balai de sorcière du crépuscule"] = {
472488,
},
["Balai de sorcière du ciel"] = {
472489,
},
["[DNT]Radiant Light Cancel Flying Aura"] = {
472502,
},
["[DNT] Drain Reshii"] = {
472503,
},
["Ensemble : épaulières sincères de sorcière du ciel"] = {
472509,
},
["Ensemble : épaulières sincères de sorcière du crépuscule"] = {
472514,
},
["Rune de Vantus : Terremine"] = {
472516,
1222234,
1222239,
},
["Rune de Vantus : Libération de Terremine"] = {
472517,
472534,
472535,
472951,
},
["[DNT] Lifeless"] = {
472520,
},
["Rune de Vantus : Roi du chrome Gallywix"] = {
472521,
472591,
},
["11.1 Delves - Nerubians01 - V05 - Hookshot: Pt 2. Jump Charge (Hufton)"] = {
472522,
},
["Crocs envenimés"] = {
472525,
472539,
},
["Geôle du Trembleterre"] = {
472528,
472542,
472545,
472551,
472630,
472631,
474461,
1213676,
1215760,
1220769,
1221060,
},
["Act 2 - Q10 - Maw Gateway used 01 - Despawn Personal Invis Clones + AICast [DNT]"] = {
472529,
},
["[DNT] Crackling Activation"] = {
472530,
},
["Trucidolaserification"] = {
472532,
1216151,
},
["Marmaduke"] = {
472536,
},
["Rune de Vantus : Vexie et les Écrouabouilles"] = {
472541,
472604,
},
["Lancement du personnage-joueur"] = {
472543,
},
["Fureur de la wyverne"] = {
472550,
472552,
},
["Contrôle du désamorceur"] = {
472557,
472646,
},
["Vidage des ordures"] = {
472565,
472657,
474166,
},
["Appuyer sur le bouton jaune"] = {
472572,
},
["Appuyer sur le bouton rouge"] = {
472573,
},
["Appuyer sur le bouton vert"] = {
472574,
},
["Appuyer sur le bouton bleu"] = {
472575,
},
["Gazlowe Hold Clipboard/notes/paper + write [DNT]"] = {
472579,
},
["Green Visual [DNT]"] = {
472581,
},
["Blue Visual [DNT]"] = {
472582,
},
["Red Visual [DNT]"] = {
472583,
},
["Yellow Visual [DNT]"] = {
472584,
},
["Submerged [DNT]"] = {
472585,
1229742,
},
["Protocole de désamorçage"] = {
472587,
},
["Failure Damage [DNT]"] = {
472588,
},
["Radiation des arcanes"] = {
472589,
472767,
1219248,
},
["Vide manifeste"] = {
472590,
472667,
474416,
474417,
474418,
},
["Rune de Vantus : Verr’Minh, chefs de la sécurité"] = {
472592,
472598,
},
["Rune de Vantus : Bandit manchot"] = {
472593,
472599,
},
["Rune de Vantus : Pignonneur Crosseplatine"] = {
472594,
472600,
},
["Rune de Vantus : Stix Jettetout"] = {
472595,
472601,
},
["Rune de Vantus : Rik Rebond"] = {
472596,
472602,
},
["Rune de Vantus : Chaudron du carnage"] = {
472597,
472603,
},
["[DNT] Wounded Broker Effect"] = {
472605,
},
["Replacement Hat"] = {
472624,
},
["11.1 Delves - Nerubians01 - V05 - Squishy Grub (Hufton)"] = {
472638,
},
["Sanglier trotteur"] = {
472639,
472640,
},
["Déploiement du robot mineur S.U.P.E.R rentable 9000"] = {
472641,
472643,
472644,
472645,
472851,
},
["Test de hotfix de bug 02/10/24"] = {
472655,
},
["Extorsion"] = {
472659,
1224443,
},
["Frappe rafale"] = {
472663,
},
["Personnage-joueur lancé"] = {
472684,
},
["Roulage de mécaniques"] = {
472693,
},
["Création renforcée"] = {
472700,
},
["Auxiliaire"] = {
472701,
},
["Réalité déchirée"] = {
472704,
472854,
472860,
472864,
},
["Vague ombreuse"] = {
472706,
474422,
474423,
474425,
1214546,
1214550,
1214608,
},
["Évènement répétable – Duos infâmes – Affichage des scores"] = {
472711,
},
["Augmenter la mise"] = {
472718,
472720,
472721,
},
["Chaussures glissantes"] = {
472719,
},
["Papillote"] = {
472725,
},
["Longe en crin de cheval"] = {
472729,
472731,
},
["Inspection S3CUR1S33"] = {
472737,
472748,
},
["Tirer sur la papillote"] = {
472738,
},
["Crachat éclaboussant"] = {
472745,
472746,
472747,
472754,
472758,
474129,
},
["Le Chant des Brisants"] = {
472752,
},
["Découper des morceaux d’insecte"] = {
472756,
},
["Lancer de caisse gobeline"] = {
472760,
},
["Extraction de Vide"] = {
472764,
1322632,
},
["Giclée visqueuse"] = {
472768,
},
["[DNT] Anima Dissolve + Transform Invis Stalker - Fast"] = {
472769,
},
["Conteneur de vase très rentable"] = {
472770,
},
["[DNT] Anima Dissolve + Transform Invis Stalker - Slow"] = {
472771,
},
["Caisse de vase plutôt rentable"] = {
472772,
},
["Boîte de vase légèrement rentable"] = {
472773,
},
["[DNT] Cristal enchâssé"] = {
472774,
},
["Leak Visual [DNT]"] = {
472775,
},
["Spark Visual [DNT]"] = {
472778,
},
["Hommage"] = {
472779,
},
["Outline Validation [DNT]"] = {
472780,
},
["Jeton : foudre"] = {
472783,
},
["Éclair foudroyant malveillant"] = {
472784,
},
["Tient des parchemins"] = {
472786,
},
["[DNT] Firebud Pollen Collect"] = {
472788,
},
["Summon Flametouched Mana Ray [DNT]"] = {
472789,
},
["Lancer écœurant"] = {
472792,
472793,
472795,
472817,
472818,
472822,
472825,
472827,
472829,
472831,
472836,
472840,
474080,
474286,
474313,
1215845,
1219609,
1253305,
1269927,
1269932,
1270114,
1299667,
},
["COSMETIC - Flametouched Mana Ray [DNT]"] = {
472797,
},
["Grand heurtoir de Brann"] = {
472803,
473634,
473645,
473646,
1213202,
},
["Crédit de mort : tablette"] = {
472804,
},
["Siphon d’innervation"] = {
472808,
},
["[DNT] Unraveling Cosmetic"] = {
472810,
},
["Robot mineur S.U.P.E.R rentable 9000"] = {
472814,
},
["Channel: Carry Sack [DNT]"] = {
472820,
},
["[DNT] Issam Cosmetic"] = {
472823,
},
["Jeton : flamme"] = {
472828,
},
["Pièce"] = {
472830,
},
["Jeton : pièce"] = {
472832,
},
["Jeton : bombe"] = {
472837,
},
["Bombardement incendiaire"] = {
472839,
472844,
472845,
472846,
472847,
},
["Lancer raté"] = {
472841,
},
["Rupture étrangle-lames"] = {
472843,
},
["Tour astucieux avec une corde"] = {
472848,
473716,
473721,
474076,
},
["Insérez le jeton de bombe"] = {
472868,
},
["Utilitaire : Déchirure du Vide"] = {
472869,
},
["Journal de survie d’explorateur"] = {
472873,
472874,
},
["Charge de proximité"] = {
472875,
472884,
472887,
472890,
},
["Nettoyage de toutes les apparitions"] = {
472876,
},
["Insérez le jeton de foudre"] = {
472882,
},
["Undermine Arena Reaction Trigger - Low Health"] = {
472883,
},
["Undermine Arena Reaction Trigger"] = {
472885,
},
["Insérer un jeton de flamme"] = {
472886,
},
["Taillade d’os"] = {
472888,
474065,
},
["Insérer un jeton pièce"] = {
472889,
},
["Undermine Arena VO Cooldown Aura"] = {
472905,
},
["Gant G.R.A.V."] = {
472908,
472909,
472914,
473039,
473044,
473050,
},
["Voleur/voleuse"] = {
472910,
},
["80 % de points de vie"] = {
472911,
},
["Regen IA/Crit"] = {
472912,
1232713,
},
["Undermine Arena VO Cooldown Aura Player Death"] = {
472913,
},
["[DNT] Ping Ritual Site"] = {
472925,
},
["[DNT] Arcane Meltdown"] = {
472926,
},
["Gardien de terre"] = {
472929,
},
["Hunter - Pack Leader - Bear Summon - Dissolve"] = {
472934,
},
["[DNT] Ping Wastelanders for Barks"] = {
472936,
},
["Foudre et flamme"] = {
472944,
472948,
473139,
},
["[DNT] Arcane Explosion on Stave"] = {
472946,
},
["Random Arcane Visual Effect"] = {
472949,
1215890,
1269287,
},
["Visuel de Rayon des arcanes aléatoire"] = {
472950,
},
["Coffre-fort de Némésis"] = {
472952,
1239535,
1270179,
},
["Cast Spell if Condition Met [DNT]"] = {
472963,
},
["Barre du véhicule (avant)"] = {
472968,
},
["Kill Credit Timer 01 [DNT]"] = {
472973,
},
["Kill Credit Timer 02 [DNT]"] = {
472976,
},
["[DNT] Boss Channeling Visual"] = {
472977,
},
["Craaaame !"] = {
472989,
},
["Reputation"] = {
472995,
1249784,
1260591,
},
["Mettre fin à la campagne des chroniques"] = {
472996,
472998,
473000,
473001,
473759,
1256716,
1258360,
1285044,
1285664,
1285926,
},
["Portail vers Mmarl"] = {
472997,
},
["Bobine chargée de dynamite"] = {
472999,
473027,
},
["Bobine de monnaie supérieure"] = {
473002,
},
["[DNT] Affaiblissement méca"] = {
473003,
},
["[DNT] Q02a+b Complete Ping"] = {
473004,
},
["Fragments explosifs"] = {
473009,
1310487,
1310488,
1310489,
},
["Monnaie supérieure"] = {
473017,
},
["Ensemble : habits brillants des cieux"] = {
473025,
},
["Ensemble : habits radieux des cieux"] = {
473026,
},
["Pièce et foudre"] = {
473029,
473142,
473143,
474664,
},
["Rythmes dominants"] = {
473035,
473037,
1216646,
},
["Racine embrochante"] = {
473046,
473047,
},
["Marée fulgurante"] = {
473051,
473052,
},
["En quête de rafraîchissements"] = {
473056,
},
["Morsure étripeuse"] = {
473067,
},
["Nettoyant à cadavres"] = {
473069,
},
["Éveil du marais"] = {
473070,
473081,
},
["Crachat sanglant"] = {
473071,
473076,
},
["Ébullition de Sang noir."] = {
473072,
},
["Divertissement !"] = {
473073,
},
["[DNT] Blocker"] = {
473083,
473084,
1247021,
1249082,
},
["[DNT] Distance Tracker"] = {
473085,
473367,
473368,
1229071,
},
["Fuite d’acide"] = {
473086,
},
["Gros obus nidifiants"] = {
473087,
},
["Flamants roses enragés"] = {
473088,
},
["Aliments périmés"] = {
473089,
},
["Cleanup A [DNT]"] = {
473094,
1218676,
1218677,
},
["Cleanup B [DNT]"] = {
473095,
1218678,
1218679,
},
["Cleanup C [DNT]"] = {
473097,
1218680,
1218681,
},
["Cleanup D [DNT]"] = {
473098,
1218682,
1218683,
},
["Cleanup E [DNT]"] = {
473099,
1218684,
1218685,
},
["Cleanup F [DNT]"] = {
473100,
1218686,
1218687,
},
["Cleanup G [DNT]"] = {
473101,
1218688,
1218689,
},
["Validation Aura - Credit [DNT]"] = {
473102,
},
["Coulée de boue"] = {
473112,
473114,
473116,
473126,
1217802,
},
["Pelle du mathurin"] = {
473118,
},
["Rame du mathurin"] = {
473120,
},
["Tranche-cou de cavalcade de tempête de seigneur du pillage"] = {
473121,
},
["Rapière de cavalcade de tempête de seigneur du pillage"] = {
473122,
},
["Sabre d’abordage de cavalcade de tempête de seigneur du pillage"] = {
473123,
},
["Sceau de cavalcade de tempête de seigneur du pillage"] = {
473124,
},
["Canon à main de cavalcade de tempête de seigneur du pillage"] = {
473125,
},
["Flairepierre Mica"] = {
473127,
},
["Perroquet pillé"] = {
473128,
},
["[DNT] TP To Player"] = {
473129,
},
["[DNT] Arcane Meltdown - NPC"] = {
473130,
},
["Pile de bombes"] = {
473132,
1214345,
},
["Aura [DNT]"] = {
473136,
},
["Déchiqueteur de vagues vintage de Soweezi"] = {
473137,
},
["Alignement de matrice de cristal"] = {
473145,
},
["Complete Siren Isle Puzzle [DNT]"] = {
473146,
},
["Veilleuse en train de se charger"] = {
473147,
},
["Projecteur (adapté à la créature)"] = {
473150,
},
["Explored (DNT)"] = {
473151,
},
["Rocher-en-bouteille"] = {
473162,
473163,
},
["Hyperbobine"] = {
473164,
},
["Extraction rapide"] = {
473168,
473176,
473177,
},
["Personnage nourri grassement"] = {
473173,
473181,
473183,
473184,
},
["Enchaînement voltaïque"] = {
473178,
},
["Coup de poing poussiéreux"] = {
473179,
},
["Déchiqueteur de vagues gobelin en bronze"] = {
473188,
},
["Éruption d’azérite"] = {
473196,
473198,
1213138,
1227386,
},
["Positionnement du trophée"] = {
473204,
1226254,
1226257,
1226258,
},
["Bris runique"] = {
473207,
},
["Summon Slimes [DNT]"] = {
473208,
},
["Activation : bris runique"] = {
473210,
},
["Tir rapide d’espingole"] = {
473211,
},
["[DNT] Summon Void Creeper"] = {
473213,
473731,
},
["[DNT] Transform non party members"] = {
473225,
},
["Puissance maximale"] = {
473227,
},
["Invocation de voiture de sport, réinitialisation 3"] = {
473231,
},
["[DNT] Summon Distressed Fox"] = {
473236,
},
["Ralliement des partisans"] = {
473239,
},
["Heurt d’accroche"] = {
473242,
473243,
473246,
},
["Propulseurs scéniques 0001 JdR"] = {
473247,
},
["[DNT] Spellguard Aura"] = {
473249,
},
["[DNT]TEST - Instant Mana Burn"] = {
473252,
},
["[DNT] Red Caution"] = {
473255,
},
["[DNT] INSTANT Power Burn Test AreaTrigger"] = {
473256,
},
["Dispersion de foule"] = {
473258,
1213950,
},
["Invocation d’un rampant lié."] = {
473272,
},
["Invocation d’un observateur lié"] = {
473274,
},
["Activation d’inventions !"] = {
473276,
1215199,
1221320,
},
["Ours brun de Barbe-de-Bronze"] = {
473280,
473281,
473521,
473703,
1222803,
1222804,
},
["Brouilleur d’ondes 2000"] = {
473282,
},
["Débris dangereux"] = {
473284,
},
["Électrification excessive"] = {
473287,
},
["Walk and Talk [DNT]"] = {
473292,
},
["[DNT] Boss Aura"] = {
473296,
},
["Explorateur Liu"] = {
473300,
},
["[DNT] Geological Report"] = {
473301,
},
["Marin d’eau douce"] = {
473303,
},
["[DNT] Technician Report"] = {
473305,
},
["[DNT] Botanical Report"] = {
473306,
},
["[DNT] Reverse Cast Petting"] = {
473308,
},
["[DNT] Spellvis for Croc Trophy"] = {
473310,
},
["[DNT] Spellvis for Rat Trophy"] = {
473311,
},
["[DNT] Spellvis for Captain Trophy"] = {
473318,
},
["Habillage d’ours"] = {
473326,
},
["Move Position [DNT]"] = {
473329,
},
["Boue visqueuse"] = {
473330,
473332,
473343,
},
["\"Applied Mixology\" - Arcane Swirly State Visual [DNT]"] = {
473334,
},
["Assaut amplifié"] = {
473335,
},
["Hide Feedback Effects (DNT)"] = {
473336,
},
["\"Applied Mixology\" - Azerite Swirly State Visual [DNT]"] = {
473337,
},
["\"Applied Mixology\" - Void Swirly State Visual [DNT]"] = {
473339,
},
["Habillage de wyverne"] = {
473340,
},
["l’inestimable"] = {
473341,
},
["Set Bit [DNT]"] = {
473344,
},
["Voidstorm [DNT]"] = {
473345,
1223300,
},
["Projectile de Sang noir périodique"] = {
473346,
},
["Libération sanglante"] = {
473347,
473348,
1270258,
1270261,
},
["Diffuseur de phéromones"] = {
473352,
473353,
474033,
474034,
},
["[DNT] Container 1 Filled"] = {
473361,
},
["Portail vers la marche de l’Ouest"] = {
473366,
474319,
},
["Précision de l’aigle"] = {
473369,
},
["[DNT] Artifact Ping"] = {
473371,
473372,
473373,
},
["Tension bifurquée"] = {
473376,
},
["Enfer de balles"] = {
473378,
},
["Recherche de cibles"] = {
473379,
},
["[DNT] Artifact Visible"] = {
473381,
},
["Sans viseur"] = {
473385,
},
["Tir de ferraille"] = {
473388,
1218448,
},
["Vide protecteur"] = {
473389,
},
["[DNT] Void Barrier"] = {
473393,
},
["Reconfiguration pour les sorts"] = {
473400,
},
["Reconfiguration pour le combat en mêlée"] = {
473401,
},
["Triche !"] = {
473402,
},
["G.O.L.E.M. junior"] = {
473407,
},
["Champ de mines"] = {
473415,
1283525,
1283529,
1283552,
1283564,
1283614,
1289671,
1289750,
},
["Inspecter le cristal"] = {
473418,
},
["Invoquer Alleria pendant l’attaque"] = {
473422,
},
["Alleria pendant l’attaque"] = {
473423,
},
["Suivre les Ténèbres"] = {
473430,
},
["Nectaro rapido"] = {
473434,
},
["Validation Aura - Recent [DNT]"] = {
473437,
},
["Téléportation : porte du Soleil couchant"] = {
473442,
473542,
},
["Téléportation : palais Mogu’shan"] = {
473444,
473559,
},
["Téléportation : salles Écarlates"] = {
473445,
473560,
},
["Téléportation : monastère Écarlate"] = {
473446,
473562,
},
["Téléportation : Scholomance"] = {
473447,
473563,
},
["Téléportation : monastère des Pandashan"] = {
473452,
473564,
},
["Téléportation : siège du temple de Niuzao"] = {
473455,
473565,
},
["Téléportation : brasserie Brune d’Orage"] = {
473456,
473566,
},
["Téléportation : caveaux Mogu’shan"] = {
473458,
473569,
},
["Téléportation : Cœur de la peur"] = {
473460,
473571,
},
["Summon Wyvern - FX"] = {
473461,
},
["Téléportation : terrasse Printanière"] = {
473462,
473572,
},
["Téléportation : Trône du tonnerre"] = {
473463,
473573,
},
["Téléportation : siège d’Orgrimmar"] = {
473465,
473575,
},
["Puanteur de branchie-putride"] = {
473468,
},
["11.2 K'aresh - LS06 - Q03 - Flamethrower Backpack (SMART)"] = {
473470,
},
["Annulation de Suivre les Ténèbres"] = {
473471,
},
["Pile de rebuts de Jani"] = {
473472,
},
["Branchie-putride odorante"] = {
473474,
473475,
},
["Active Event [DNT]"] = {
473483,
},
["Wave Start Backup [DNT]"] = {
473484,
},
["Wave Start Backup Credit [DNT]"] = {
473485,
},
["Wave 1 Complete Ping [DNT]"] = {
473486,
},
["Surcharge du siphon"] = {
473489,
},
["De la mort à la vie"] = {
473491,
1221200,
},
["Lancer les rouleaux"] = {
473492,
},
["Mauvais remède"] = {
473494,
1244943,
},
["Triche récente"] = {
473497,
},
["Conduire le Transperceciel"] = {
473502,
473503,
},
["Wave 2 Complete Ping [DNT]"] = {
473505,
},
["Éclaboussures d’essence"] = {
473507,
},
["Wave 3 Complete Ping [DNT]"] = {
473509,
},
["Wave 4 Complete Ping [DNT]"] = {
473511,
},
["Festin des damnés"] = {
473513,
1215984,
},
["Kill Credit: Waves Complete [DNT]"] = {
473514,
473517,
473528,
},
["[DNT] Intro - Swap Amps"] = {
473515,
},
["Chuuuuuuut !"] = {
473518,
},
["Carquois de Coursevent"] = {
473523,
},
["Déluge de poings"] = {
473539,
473541,
},
["Puits des ténèbres"] = {
473540,
473576,
1222949,
1223803,
1223804,
},
["[DNT] Arathi Sprinter"] = {
473543,
},
["[DNT] Player Appearance Aura - Tier 4"] = {
473545,
},
["Liu assoupi"] = {
473547,
},
["Bombe nulle"] = {
473548,
1219334,
},
["B.B.B.F.G."] = {
473549,
473594,
473637,
473651,
1217652,
1217653,
1217743,
1217748,
1217751,
1218403,
},
["[DNT] Unreliable Goblin Waveshredder"] = {
473578,
},
["[DNT] Unreliable Goblin Waveshredder Explosion"] = {
473580,
},
["Ascenseur vers le bas"] = {
473582,
},
["Runes de départ"] = {
473585,
},
["Départ du caveau"] = {
473586,
},
["Porter une batterie"] = {
473587,
473807,
},
["Transport de batterie"] = {
473592,
1215775,
1225953,
1225986,
1225991,
1225993,
1225997,
1225998,
1226003,
1226036,
1226050,
1294429,
},
["Tenir la carabine de précision"] = {
473593,
},
["Un trésor !"] = {
473597,
},
["Hantise"] = {
473598,
473752,
473758,
473763,
473764,
473946,
473947,
474466,
1217784,
},
["Count Aura [DNT]"] = {
473599,
},
["Event Checker [DNT]"] = {
473623,
},
["Abandon To the Veiled Market [DNT]"] = {
473625,
},
["Marcheur sombre"] = {
473627,
},
["Lancer de batterie chargée"] = {
473628,
473711,
473712,
},
["Event Choice Debugger [DNT]"] = {
473635,
},
["Maintenance exigeante"] = {
473636,
473638,
},
["Entaille féroce"] = {
473640,
},
["Lancer de flasque"] = {
473642,
473644,
473647,
},
["Flasque brisée"] = {
473648,
473649,
},
["Bombe à ferrailles"] = {
473650,
473652,
473653,
473654,
1213681,
1214083,
1217753,
1217755,
1217765,
1217773,
},
["Engouement !"] = {
473655,
473797,
1218060,
},
["Lance du Vide"] = {
473661,
1223889,
},
["Cri vibrant"] = {
473663,
473668,
473672,
},
["[DNT] Lorewalking Teleport to Stormwind"] = {
473665,
},
["Disque prismatique"] = {
473675,
},
["Charge de l’ours"] = {
473677,
473678,
},
["Piétinement de l’ours"] = {
473680,
473706,
474124,
},
["[DNT] Cosmetic Object"] = {
473682,
},
["Tempête de boulons"] = {
473684,
473686,
},
["Gel explosif cinétique"] = {
473688,
473690,
473713,
473719,
},
["Heurt de clé"] = {
473691,
},
["[DNT] Power Gain Lockout"] = {
473692,
},
["Gadgets électrochargés"] = {
473707,
473708,
473709,
473710,
473720,
474082,
474357,
1215335,
},
["Pistolet électrochargé"] = {
473718,
1216179,
},
["[DNT] Tool Rack Visual"] = {
473723,
473732,
473733,
473734,
473735,
},
["Hazard Counter [DNT]"] = {
473727,
},
["Hazard Counter - Remove [DNT]"] = {
473730,
},
["[DNT] Crash Explosion"] = {
473736,
473737,
},
["Explosifs endommagés"] = {
473738,
},
["Ébouriffeur meeksi"] = {
473739,
},
["Ténèbres totales"] = {
473740,
473769,
},
["Doucepatte meeksi"] = {
473741,
},
["Roulepatte meeksi"] = {
473743,
},
["Touffethé meeksi"] = {
473744,
},
["Voleur de bière meeksi"] = {
473745,
},
["Utilisation de la force"] = {
473746,
},
["Activation de la console – AICast"] = {
473749,
},
["Entraînement de lancement"] = {
473760,
473761,
473762,
},
["pause for chat [DNT]"] = {
473766,
473771,
1217662,
},
["La fuite (dénouement)"] = {
473767,
},
["Kill Credit - Biome D-28"] = {
473768,
},
["Piétinement du feu"] = {
473770,
},
["Taillade pourfendeuse"] = {
473772,
},
["Fouille de la poubelle"] = {
473773,
},
["[DNT] Abandon Teleport Pt 2 (JBO)"] = {
473774,
1214184,
},
["Costume mécanique cobalt"] = {
473777,
},
["Costume mécanique doré"] = {
473778,
},
["Costume mécanique vert"] = {
473779,
},
["Costume mécanique pourpre"] = {
473780,
},
["Utiliser la force – AIcast"] = {
473783,
},
["À la rescousse du chat !"] = {
473785,
},
["Bile fétide"] = {
473788,
473789,
},
["Tenir un parapluie"] = {
473790,
},
["Frénésie d’engouement !"] = {
473791,
473793,
473796,
},
["Taplist Aura [DNT]"] = {
473792,
},
["Spawn Rare [DNT]"] = {
473798,
},
["Fin de D.E.B.R.I.S."] = {
473799,
},
["Cleanup [DNT]"] = {
473800,
556605,
1231274,
1257082,
1264282,
},
["Hazard Starts [DNT]"] = {
473801,
},
["Hazard Ends [DNT]"] = {
473802,
},
["Enemies Spawn [DNT]"] = {
473803,
},
["One Minute Warning [DNT]"] = {
473804,
473805,
},
["Lâcher la batterie"] = {
473808,
473809,
},
["Aura de fanatisme"] = {
473810,
473812,
473813,
473814,
473815,
473818,
473819,
473820,
473822,
473823,
473824,
473826,
473827,
473828,
1214919,
1223890,
1223891,
1223893,
1223894,
},
["Offensif : Aura de fanatisme"] = {
473811,
},
["Châtiment de zélote"] = {
473816,
473817,
473821,
473825,
1214911,
},
["Invocation de Narathe"] = {
473833,
},
["Protection de Narathe"] = {
473834,
1221590,
},
["Vents bâbord"] = {
473842,
},
["Vents tribord"] = {
473843,
},
["Tortue albâtre de bataille sauvage"] = {
473861,
},
["Piétinement de globule"] = {
473876,
},
["Globulé"] = {
473878,
},
["Gold Counter [DNT]"] = {
473889,
473890,
473891,
473892,
473893,
},
["Reglobulification"] = {
473895,
473903,
473913,
1297306,
1297309,
1297310,
},
["Bouclier de globusorption"] = {
473904,
1297307,
},
["Ancien du savoir"] = {
473909,
},
["Éclaboussure de naphte"] = {
473910,
},
["Placement de matrice de défense du Vide"] = {
473917,
},
["Collection d’appareils mécaniques verts"] = {
473926,
},
["Poursuite gangrenée"] = {
473928,
473969,
473986,
473987,
473988,
1218185,
1223664,
1223665,
1223668,
1224285,
},
["Bot Shovel [DNT]"] = {
473929,
},
["Bot Activated [DNT]"] = {
473936,
},
["Channel: Cosmic Void Hands [DNT]"] = {
473938,
1251891,
},
["Channel: Cosmic Void Ball (With Pool) [DNT]"] = {
473939,
},
["Channel: Cosmic Void Beam From Target [DNT]"] = {
473940,
},
["Channel: Cosmic Void Ball [DNT]"] = {
473941,
1220606,
},
["Wouffi mécanique"] = {
473942,
},
["Aboyeur mécanique"] = {
473945,
},
["Pillage d’essence"] = {
473949,
473950,
},
["« Copain canard »"] = {
473953,
},
["Déployer le laser de flammes"] = {
473954,
473955,
},
["[DNT] Scene: Play Cinematic"] = {
473956,
},
["Laser de feu"] = {
473957,
473958,
473979,
},
["Requinte flush"] = {
473961,
473964,
473973,
},
["Recherche d’essence"] = {
473967,
},
["[DNT] Lorewalking Teleport to Orgrimmar"] = {
473971,
},
["Collègue du prêtre kobold"] = {
473974,
},
["Kaja’Cola X-trême"] = {
473977,
},
["Méga-canette de Kaja’Cola X-trême"] = {
473978,
},
["Multipack de Kaja’Cola"] = {
473980,
473981,
473985,
},
["Écorce protectrice"] = {
473992,
},
["Trait de Sang noir"] = {
473993,
},
["Orgrimmar Express"] = {
473999,
474000,
1293517,
},
["Baignade de sang"] = {
474001,
},
["Secousse foreuse"] = {
474004,
},
["Breuvage"] = {
474005,
},
["Cracher du sang"] = {
474008,
},
["[DNT]Copy Appearance"] = {
474010,
474063,
},
["[DNT]Move to boss"] = {
474011,
},
["[DNT]Trigger"] = {
474012,
1219613,
1219614,
},
["[ph]Trigger effect"] = {
474014,
},
["Éclair sauvage"] = {
474015,
474016,
474017,
474018,
474019,
1214327,
},
["Conteneur à râleries 9000"] = {
474020,
474058,
},
["Cloner l’apparence du personnage-joueur"] = {
474022,
1286563,
},
["Ersatz de chair ultra-pasteurisé"] = {
474023,
474027,
1220579,
},
["S’asseoir sur la caisse"] = {
474024,
474139,
1215460,
1223054,
1244066,
1244080,
1281675,
},
["Caisse arathie"] = {
474025,
},
["Harpons de récupération de clientèle"] = {
474029,
474030,
},
["Écrasement du Vide"] = {
474031,
474032,
1239663,
1239667,
1240989,
},
["Énergie résiduelle du Vide"] = {
474044,
},
["Hautebrande Express"] = {
474066,
474077,
474078,
},
["File d’attente d’incantation : Ours brun de Barbe-de-Bronze"] = {
474067,
},
["File d’attente d’incantation : Lien foudroyant"] = {
474070,
},
["Bot Cleanup [DNT]"] = {
474071,
},
["Téléportation vers Hautebrande"] = {
474073,
},
["Coup écœurant"] = {
474075,
},
["Collecteur de Sang noir"] = {
474081,
474083,
474090,
474167,
474172,
474288,
474290,
},
["Mordragon prismatique"] = {
474086,
},
["11.1 Delves - Nerubians01 - V05 - Stuck Goblin Web Shackles (Hufton)"] = {
474088,
},
["Purification de la bougie"] = {
474091,
474093,
474094,
474120,
},
["Houle septique"] = {
474092,
474098,
474125,
},
["Licence de gestion des déchets"] = {
474096,
},
["Repoussement des déchets"] = {
474097,
},
["Cache de fournitures de Sainte-Chute"] = {
474100,
},
["Projectile de sang 3"] = {
474101,
},
["Malédiction de ténèbres"] = {
474102,
474105,
474151,
1215803,
1215849,
1219505,
1253834,
},
["Friandise de mordragon turquoise"] = {
474103,
},
["Friandise de mordragon boueux"] = {
474106,
},
["Friandise de mordragon encré"] = {
474108,
},
["Friandise de mordragon braisée au Kaja’Cola"] = {
474109,
},
["Friandise de mordragon imprégné par la tempête"] = {
474110,
},
["Friandise de mordragon royal"] = {
474111,
},
["Friandise de mordragon cramoisi"] = {
474112,
},
["Friandise de mordragon sablonneux"] = {
474113,
},
["Cartouches du Mékorganisateur"] = {
474119,
474130,
474140,
1216391,
},
["Appel de Pluméole"] = {
474121,
474372,
474603,
474644,
474645,
474650,
474651,
474652,
},
["Repeatable Event - Dastardly Duos - Score Placard - bunny"] = {
474128,
},
["Projectile fiduciaire 3"] = {
474131,
474135,
},
["[DNT]Cosmic"] = {
474132,
},
["[DNT] Camp Assignment - Complete Spell"] = {
474137,
},
["11.1.7 Lorewalking - Elves - Kill Credit - Teldrassil Quests (NJS)"] = {
474138,
},
["Poser une caisse de Sainte-Chute"] = {
474144,
},
["Lancer une caisse de Sainte-Chute"] = {
474145,
},
["Noire Royale"] = {
474147,
1215104,
1215125,
1215147,
},
["Floraison de masse"] = {
474149,
},
["Warbreaker FX TEST"] = {
474158,
},
["Morsure visqueuse"] = {
474160,
},
["Hurlement de ruine"] = {
474163,
},
["Déchets"] = {
474165,
},
["Goutte de Sang noir"] = {
474200,
474205,
},
["Additifs toxiques"] = {
474203,
474209,
474211,
474212,
},
["Création d’un journal kultirassien transcrit"] = {
474207,
},
["Peine à tenir debout"] = {
474215,
474216,
},
["[DNT]Generic Power Bar Color - Purple/Shadow"] = {
474225,
},
["Imprégnation illicite"] = {
474238,
1216919,
1217464,
1230289,
1230557,
1230560,
},
["Estomac vide"] = {
474251,
1287956,
1307054,
},
["[UNUSED] Innovation Volunteer"] = {
474255,
474258,
474259,
474261,
474262,
},
["Kirin Tor Campaign Countdown Widget (DNT)"] = {
474256,
},
["Surcharger les tourelles"] = {
474264,
},
["<DNT> Arrow to Destination 2"] = {
474265,
},
["<DNT> Cancel ALL Arrow to Destination AND Cancel Aura"] = {
474267,
474442,
474455,
474510,
1222858,
1233049,
1233050,
1233051,
},
["Pile of Barrels of Tar VFX [DNT]"] = {
474269,
},
["Frappe de foreuse"] = {
474271,
},
["Kill Credit: Door Rune"] = {
474281,
},
["Formule instable"] = {
474282,
474283,
},
["Frénésie de Moxie"] = {
474285,
},
["Volant d’inertie"] = {
474289,
474291,
474301,
474302,
},
["Poser le baril de goudron"] = {
474299,
},
["Cast Portal [DNT]"] = {
474303,
},
["Ténèbres absolues"] = {
474305,
},
["[DNT] Reset Camp Assignment Quest Spell"] = {
474323,
},
["ReverseCast: Challenge Matriarch [DNT]"] = {
474327,
474328,
},
["Protocole de ravitaillement"] = {
474345,
},
["Kill Credit - Amirdrassil Quests (NJS)"] = {
474348,
},
["Lame de scie destructrice"] = {
474350,
474351,
},
["[DNT]Void Wall"] = {
474358,
},
["Déploiement des drones"] = {
474360,
474361,
474362,
},
["[DNT]Cosmetic Void Channel"] = {
474363,
},
["Mannequin"] = {
474364,
1219647,
1219650,
1220598,
1220612,
1220613,
1222029,
1243085,
1243459,
1289924,
1299200,
},
["Folie gangrenée"] = {
474365,
1229433,
},
["Publicité de suivi d’esprit égaré"] = {
474368,
},
["[DNT] Hold Device"] = {
474392,
},
["[DNT] Fishing Pole"] = {
474394,
},
["Broyeur à rouages"] = {
474406,
},
["[DNT] Knockup Hole Cosmetics"] = {
474409,
},
["Optional Credit [DNT]"] = {
474411,
},
["Dispersion des cendres"] = {
474413,
474433,
474443,
},
["Déguisement des archéologues"] = {
474420,
},
["Radiation de cartouche"] = {
474424,
},
["Évènement répétable – Duos infâmes – Accessoire – Palmier 01"] = {
474427,
},
["Force Stand [DNT]"] = {
474428,
},
["Évènement répétable – Duos infâmes – Accessoire – détruit"] = {
474434,
},
["Conversation Start if Condition Met [DNT]"] = {
474439,
1214249,
1214266,
1224127,
},
["Ruse"] = {
474440,
1223171,
1285692,
},
["Pieds plumeux"] = {
474441,
},
["[DNT] zzVO - Test"] = {
474445,
},
["Némésis envahisseuse repoussée"] = {
474446,
1255265,
},
["Détonation de cartouche"] = {
474447,
},
["Impact grondant"] = {
474448,
},
["[DNT] Cast Around a Player"] = {
474450,
474452,
},
["Méga explosion"] = {
474451,
474453,
},
["Doigts de Gul’dan"] = {
474457,
474462,
1218203,
},
["Tant de raffinement !"] = {
474460,
474468,
},
["Éclair régénérateur"] = {
474463,
},
["Irradiation légère"] = {
474467,
474470,
},
["Insensible à Emprise abyssale"] = {
474469,
},
["Sbire du Gallagio"] = {
474471,
},
["Coffret bien conçu"] = {
474472,
474474,
},
["Attrait du Vide"] = {
474475,
474482,
},
["Début d’énergie"] = {
474477,
1253889,
1253919,
},
["Dynamisation de recharge"] = {
474479,
},
["Méca instable"] = {
474480,
},
["Serviettement récent"] = {
474491,
474493,
},
["Heurtoir repoussant"] = {
474496,
},
["Kill Credit - Thalyssra Quests (NJS)"] = {
474505,
},
["Évacuation de foule"] = {
474514,
474517,
},
["Poison arrête-cœur"] = {
474515,
1216589,
1216590,
1223560,
1223607,
1266545,
},
["Combinaison de plongée"] = {
474520,
474533,
},
["Main de spectreinte"] = {
474522,
474523,
474531,
474537,
},
["Kill Credit - Stellagosa (NJS)"] = {
474529,
},
["Cercle de la nature"] = {
474530,
},
["Super envol"] = {
474535,
1218205,
},
["Évènement répétable – Duos infâmes – Accessoire – Coup reçu"] = {
474538,
},
["Cercle des cieux"] = {
474541,
},
["Vigueur de l’ours"] = {
474542,
},
["Meurtres à l’allée"] = {
474545,
474635,
474714,
474737,
474740,
474763,
734276,
1218347,
1218348,
1222598,
1227012,
1323829,
},
["[DNT] Summon Boss"] = {
474547,
474549,
1294513,
1295549,
},
["Terre secouée"] = {
474551,
474554,
},
["Évènement répétable – Duos infâmes – Accessoire – Pot 01"] = {
474555,
},
["[DNT] Black Blood Crates Back Attached"] = {
474556,
},
["Mécaplaneur en argent"] = {
474560,
},
["Mécaplaneur chapardé"] = {
474566,
},
["[DNT] Noise Pollution"] = {
474569,
1213706,
},
["Implosion supérieure"] = {
474575,
474647,
474649,
},
["Évènement répétable – Duos infâmes – Accessoire – Palmier lumineux"] = {
474597,
},
["Send Event, 1A and 1B Accepted"] = {
474598,
},
["Kill Credit - Runas Quests (NJS)"] = {
474604,
},
["Bottes pneumatiques"] = {
474630,
},
["Blood Elves Teleport: Accept [DNT]"] = {
474632,
},
["Kill Credit - Lor'themar (NJS)"] = {
474636,
},
["Habit de la fête lunaire"] = {
474638,
},
["Habit de la fête lunaire (rose)"] = {
474639,
},
["Habit de la fête lunaire (violet)"] = {
474640,
},
["Habit de la fête lunaire (turquoise)"] = {
474641,
},
["[DNT] Blood of K'aresh Crust"] = {
474642,
},
["Utilitaire : Appel de Pluméole"] = {
474653,
},
["[DNT] Trigger Delay"] = {
474661,
474720,
},
["[DNT] Send Event + Blocker"] = {
474663,
},
["Renouveau d’Aessina"] = {
474678,
474683,
},
["Pulsation électrochargée"] = {
474687,
},
["Déblocage de ronchonus"] = {
474688,
},
["Kill Credit - Dentaria (NJS)"] = {
474689,
},
["Invocation de ronchonus"] = {
474690,
474691,
},
["Kill Credit - Auspicious Gathering"] = {
474692,
},
["[DNT] Test Sound Goblin Energy Large"] = {
474693,
},
["[DNT] Test Sound Goblin Energy Medium"] = {
474694,
},
["[DNT] Test Sound Goblin Energy Small"] = {
474695,
},
["[DNT] Test Sound Goblin Energy Channel Omni"] = {
474697,
},
["Escargot toxique"] = {
474700,
474702,
1217352,
},
["Escargot venimeux"] = {
474709,
},
["La meilleure des attaques"] = {
474710,
},
["Spirale de l’ombre"] = {
474713,
},
["[DNT] Repeatable Quest Active Aura"] = {
474718,
},
["[DNT] Talking Head: Repeatable"] = {
474719,
474732,
474733,
474734,
474735,
},
["Purifié du Vide"] = {
474725,
},
["Influence de quelqu’un"] = {
474726,
},
["Aura démoniaque"] = {
474741,
},
["Ruée d’Inhyldir"] = {
474745,
},
["Compagnon solitaire"] = {
474746,
474747,
474751,
},
["0.x.x - Quest - Template - Placeholder Scrolling Text RTC (Copy Me) [DNT]"] = {
474752,
},
["Bouclier électrochargé"] = {
474755,
1222948,
},
["Scène de Renzik et Gazleu"] = {
474761,
},
["Delve Bountiful Debug (DNT)"] = {
474764,
},
["Livraison rapide"] = {
474765,
474766,
556607,
},
["Summon Vehicle [DNT]"] = {
474770,
},
["Focalisation de succube"] = {
734275,
1213827,
},
["Révélation éclatante"] = {
936051,
1049296,
},
["Cargaison gangrimprégnée"] = {
1201553,
1217099,
1217100,
1219631,
},
["Jeune escarpeur effrayé"] = {
1213135,
},
["Aura de jeune wyverne effrayée"] = {
1213137,
},
["Azérite battante"] = {
1213142,
},
["Acide putréfiant"] = {
1213150,
1213151,
1213152,
},
["Score [DNT]"] = {
1213158,
1213186,
},
["Retour vers l’or"] = {
1213162,
},
["Empalement de harpon"] = {
1213168,
},
["Traveling Gold 01 (DNT)"] = {
1213173,
1213183,
1213185,
1213187,
},
["Gold Missile to Boss (DNT)"] = {
1213178,
},
["Recharger le harpon"] = {
1213179,
1213182,
},
["Repressuriser le harpon"] = {
1213181,
},
["Aura dorée"] = {
1213193,
1216798,
},
["[DNT] Unstable Prototype Countdown"] = {
1213194,
},
["Orgueil doré"] = {
1213195,
1213197,
1213198,
1227600,
},
["Sniper Rifle Visual [DNT]"] = {
1213199,
},
["Prendre un fragment"] = {
1213203,
1213216,
1213217,
1213219,
},
["Échec expérimental"] = {
1213205,
},
["Spinning Blade (DNT)"] = {
1213206,
},
["Lame-scie"] = {
1213214,
1213222,
},
["Or enchanté"] = {
1213239,
},
["[DNT] Ping Nearby"] = {
1213249,
1214074,
1223228,
1237126,
},
["Foreuse perceuse"] = {
1213270,
},
["Excavation instable"] = {
1213285,
1213320,
},
["Pressurisation du réservoir"] = {
1213292,
},
["Override Test [DNT]"] = {
1213302,
},
["Ferraill-o-doc"] = {
1213303,
1213423,
1213424,
1213431,
1214057,
1214140,
1214908,
},
["Phrase d’archéologie de base"] = {
1213330,
},
["Verre"] = {
1213338,
1217728,
1217729,
},
["Arrêt manuel"] = {
1213345,
},
["Pilote de M. ARCHÉO"] = {
1213350,
1220967,
1220969,
},
["Scie d’effroi"] = {
1213354,
},
["Kill Credit - Void Elf Quests (NJS)"] = {
1213359,
},
["Version alpha"] = {
1213363,
},
["Faction Override - Alliance (DNT)"] = {
1213368,
1216062,
1216164,
},
["[DNT] Forge Gather"] = {
1213373,
},
["Choc violent"] = {
1213374,
},
["JdR Bulle de dialogue de Gazleu"] = {
1213378,
},
["[DNT] Book"] = {
1213382,
1214291,
},
["Destroyed (DNT)"] = {
1213389,
},
["Generating Electricity (DNT)"] = {
1213394,
},
["Ping Cranky Nan - Pick Up Crates [DNT]"] = {
1213399,
},
["Ping Pitz - Pick Up Crates [DNT]"] = {
1213404,
},
["Orbe de gangrefeu"] = {
1213409,
1220578,
1220580,
1263156,
},
["Indiquer l’otage"] = {
1213416,
},
["Yeux résistants"] = {
1213430,
},
["Lentille foraine"] = {
1213432,
1213433,
1213434,
1214603,
},
["Tenir l’écritoire et la plume"] = {
1213435,
1217298,
1224427,
},
["Grenade de gelée gobeline"] = {
1213436,
1213437,
1213438,
1214609,
},
["WoW Remix: Legion"] = {
1213439,
},
["[DNT] Conveyor Area Trigger Visual"] = {
1213468,
1213472,
1213475,
},
["Balle ténébreuse"] = {
1213469,
},
["Moi en rogne"] = {
1213497,
1217971,
},
["Glyphe de Coup de pistolet crépusculaire"] = {
1213512,
1213567,
1213581,
},
["Glyphe de Coup de pistolet doré"] = {
1213514,
1213568,
1213582,
},
["Glyphe de Coup de pistolet d’amiral"] = {
1213515,
1213569,
1213583,
},
["Glyphe de Coup de pistolet des Corsandre"] = {
1213517,
1213556,
1213561,
},
["Chant de foi"] = {
1213528,
},
["Téléportation vers Terremine"] = {
1213535,
},
["[DNT] Can Travel Across Districts"] = {
1213542,
},
["Faille énergisante"] = {
1213543,
},
["Modèle de glyphe impérissable"] = {
1213549,
},
["Distributeur automatique de bomballes"] = {
1213554,
1214572,
1214573,
1214581,
1214600,
1214604,
1214624,
1214667,
1216123,
1216129,
1216130,
1216169,
1216176,
1216177,
1225790,
1225791,
1234022,
1234025,
1234026,
1234217,
1248362,
1248372,
1248374,
},
["Kit de mécasaure facile à monter"] = {
1213555,
1215339,
1215365,
1215366,
1215367,
1215368,
1215369,
1215370,
1215574,
1215580,
1215581,
},
["Observation sacrée"] = {
1213557,
},
["Glyphe de Coup de pistolet de la Voile sanglante"] = {
1213570,
1213584,
},
["Cartouche"] = {
1213585,
1217284,
1217285,
1281743,
},
["Vehicle Ride - Create Conversation [DNT]"] = {
1213590,
1217478,
},
["Instinct implacable"] = {
1213597,
},
["Interprétation sacrée"] = {
1213612,
1213974,
},
["Camouflage électrique"] = {
1213615,
1213703,
1284123,
},
["Pneus lisses 55 cm"] = {
1213620,
},
["Pluie de fusées"] = {
1213621,
1213642,
1213648,
1213654,
1213667,
1213668,
},
["Trousse de démarrage du Gouffre"] = {
1213630,
1246296,
1269869,
1298425,
},
["Sac surprise d’apparences du Gouffre"] = {
1213632,
1246295,
1269871,
1298426,
1316982,
},
["Chasseur/chasseuse de démons Dévoration"] = {
1213636,
1256964,
1256968,
},
["Cercle démoniaque : téléportation"] = {
1213645,
1262866,
},
["Champs électriques"] = {
1213652,
},
["Clientèle insatisfaite"] = {
1213658,
},
["Flamant de décoration de jardin"] = {
1213663,
},
["Toxine radicale"] = {
1213671,
},
["Poursuite illusoire"] = {
1213672,
1213677,
1213684,
1213849,
1213855,
1213872,
},
["[DNT] Stealth Walk Anim Replacement"] = {
1213685,
},
["[DNT] Zuldazar to Undermine"] = {
1213687,
},
["Mucus en fusion"] = {
1213688,
1213690,
1214035,
},
["[DNT] Zeppelin Targeting Trigger"] = {
1213693,
},
["Add Decor 404 To Storage"] = {
1213697,
},
["Appel sans réponse"] = {
1213700,
1213838,
1289686,
1289687,
1289704,
},
["Barrage de zeppelin"] = {
1213704,
1213772,
1213790,
},
["[UNUSED] Jumbo Void Laser"] = {
1213750,
},
["Boussole de sacrédit"] = {
1213753,
},
["Unité de recyclage de noyau"] = {
1213757,
1213758,
1213760,
1214704,
1214741,
},
["Robot docteur d’urgence"] = {
1213764,
},
["AI Brains - Talk, Question, Yes, No - Pt 02  [DNT]"] = {
1213765,
1282473,
},
["AI Brains - Talk, Question, Yes, No - Pt 01 - Breakable [DNT]"] = {
1213766,
1284816,
},
["Observation des archivistes"] = {
1213767,
},
["[UNUSED] Black Blood Boo-Boo"] = {
1213768,
},
["KC: Bilgewater Boss Spawn [DNT]"] = {
1213769,
},
["KC: Steamwheedle Boss Spawn [DNT]"] = {
1213770,
},
["Malédiction désespérée"] = {
1213776,
1289690,
},
["Bark Trigger [DNT]"] = {
1213777,
},
["Cancel Quest (DNT)"] = {
1213782,
},
["Throw Goods [DNT]"] = {
1213784,
},
["[DNT] Unstable Prototype Ground State"] = {
1213786,
},
["Conversation Post Teleport [DNT]"] = {
1213788,
1215650,
1215653,
1215656,
1215662,
1215665,
1215668,
},
["FX Testing - Player Shader [DNT]"] = {
1213793,
},
["Teinte verte"] = {
1213794,
1214330,
},
["Teinte violette"] = {
1213796,
1214333,
},
["Clouement"] = {
1213803,
},
["Fusil à clous"] = {
1213805,
},
["Possibilité de métamorphose"] = {
1213809,
},
["AI Brains - WALean01 Breakable (DNT)"] = {
1213811,
},
["Siphon - COSMETIC [DNT]"] = {
1213812,
},
["[DNT] Broker Read Scroll"] = {
1213819,
1213979,
},
["Crépissement"] = {
1213821,
},
["Teinture tenace"] = {
1213823,
1213824,
1213825,
},
["Fredognap"] = {
1213831,
},
["Kill Credit - Magic Message (NJS)"] = {
1213835,
},
["Évènement répétable – Duos infâmes – Adversaire de base – Surbrillance"] = {
1213836,
},
["Verrou d’énergie"] = {
1213837,
1213847,
1213856,
1252116,
1252137,
},
["Ensemble : panoplie tisse-cire intacte"] = {
1213839,
},
["Ensemble : coque mycosée"] = {
1213840,
},
["Boule d’énergie"] = {
1213841,
1270479,
1270481,
1270483,
},
["Ensemble : chaînes de la mer stygienne"] = {
1213842,
},
["Ensemble : égide des étoiles dissimulées"] = {
1213843,
},
["FF - Devourer Attack - 3 - Boss Spawn - COSMETIC"] = {
1213846,
},
["Débordement de courrier"] = {
1213857,
},
["Arsenal : armes de Sainte-Chute"] = {
1213858,
},
["Indignation huileuse"] = {
1213859,
1213860,
1214576,
},
["Sortie ardente de robot mécano"] = {
1213865,
},
["À plus"] = {
1213867,
1213868,
},
["11.2 K'aresh - Tazavesh - Treasure - Complex 03 - Area Trigger Visual [DNT]"] = {
1213876,
},
["[DNT]Flamethower Stalker Fixate"] = {
1213877,
1213878,
},
["Treasure - Complex 03 - Mail Chute 01 - Distribute Mail 01 - Override Spells [DNT]"] = {
1213882,
},
["Treasure - Complex 03 - Mail Chute 01 - Distribute Mail 03 - Mail Distributed Aura [DNT]"] = {
1213887,
},
["[DNT] Hold Luggage"] = {
1213899,
},
["Dompteur de touffethé"] = {
1213903,
},
["Treasure - Complex 03 - Mail Chute 02 - Distribute Mail 01 - Override Spells [DNT]"] = {
1213905,
},
["Treasure - Complex 03 - Mail Chute 02 - Distribute Mail 03 - Mail Distributed Aura [DNT]"] = {
1213913,
},
["Treasure - Complex 03 - Mail Chute 03 - Distribute Mail 01 - Override Spells [DNT]"] = {
1213919,
},
["Treasure - Complex 03 - Mail Chute 03 - Distribute Mail 03 - Mail Distributed Aura [DNT]"] = {
1213921,
},
["Crachat infâme"] = {
1213928,
1213932,
1213959,
1213961,
},
["Pleine-Panse Roulepatte"] = {
1213933,
},
["Treasure - Complex 03 - Mail Chute 04 - Distribute Mail 01 - Override Spells [DNT]"] = {
1213940,
},
["Treasure - Complex 03 - Mail Chute 04 - Distribute Mail 03 - Mail Distributed Aura [DNT]"] = {
1213943,
},
["Conduite d’un déchiqueteur de vagues gobelin inconstant"] = {
1213954,
},
["Canon en fusion"] = {
1213965,
1213969,
1214043,
1216244,
1216275,
},
["Canon à Sang noir"] = {
1213966,
1214025,
},
["Protocole archivistique"] = {
1213973,
},
["Hymne de la Flamme"] = {
1213975,
},
["[DNT] The Cartels of Undermine Renown Unlock"] = {
1213980,
},
["Explosifs imprégnés de ténèbres"] = {
1213981,
1213982,
},
["[DNT] Market Inspector Cosmetic"] = {
1213983,
},
["[DNT] Inspector Read Scroll"] = {
1213984,
},
["[DNT] Gazlowe Tinkering"] = {
1213985,
},
["Détonation imprégnée de ténèbres"] = {
1213988,
},
["[DNT] Panic Portal"] = {
1213989,
},
["Image voltaïque"] = {
1213990,
1213991,
1213992,
1213993,
1213994,
1214009,
1214024,
1214513,
1215965,
1218613,
1224492,
},
["[DNT] Shady Deal Interrupt"] = {
1213995,
},
["Bouclier électrique"] = {
1214000,
},
["Goblin Eat Hot Dog, Sit Chair [DNT]"] = {
1214014,
},
["Geler"] = {
1214015,
},
["11.2 - FF - Devourer Attack - COSMETIC - Shadow Impact"] = {
1214018,
},
["Crochet libre"] = {
1214023,
},
["Transport de bombe de toile"] = {
1214026,
},
["Destruction des cibles de l’assaut"] = {
1214030,
1214031,
},
["Entraves éthérées"] = {
1214032,
1214034,
1214038,
1282054,
1282055,
},
["Pillage roussi par la tempête"] = {
1214033,
},
["Alimentation connectée"] = {
1214044,
},
["Generic - Despawn if Aura Expired [DNT]"] = {
1214047,
},
["Redirection d’énergie vers les boucliers"] = {
1214052,
1217667,
},
["Treasure - Complex 03 - Mail Chute 01 - Distribute Mail 02a - Activate Object [DNT]"] = {
1214054,
},
["Auxiliaires de Brasston"] = {
1214056,
},
["Goblin Hold KajaCola and Talk [DNT]"] = {
1214062,
},
["[DNT] Take Meat"] = {
1214064,
},
["[DNT] Ping Gazlowe"] = {
1214065,
},
["Botter"] = {
1214096,
1214120,
1214122,
1218370,
1235283,
1248683,
},
["Hurlement territorial"] = {
1214099,
},
["Treasure - Complex 03 - Mail Chute 02 - Distribute Mail 02a - Activate Object [DNT]"] = {
1214103,
},
["Treasure - Complex 03 - Mail Chute 03 - Distribute Mail 02a - Activate Object [DNT]"] = {
1214104,
},
["Treasure - Complex 03 - Mail Chute 04 - Distribute Mail 02a - Activate Object [DNT]"] = {
1214105,
},
["Terremine : kaja’mite (lanceur ou lanceuse de sort)"] = {
1214106,
},
["Terremine : kaja’mite (mêlée)"] = {
1214107,
},
["Terremine : kaja’mite (à distance)"] = {
1214108,
},
["Terremine : cartels (à distance)"] = {
1214109,
},
["Terremine : cartels (lanceur ou lanceuse de sort)"] = {
1214111,
},
["Terremine : cartels (mêlée)"] = {
1214112,
},
["[DNT] Ping Nearby Cops"] = {
1214113,
},
["[DNT] Rat!"] = {
1214114,
1214121,
1218545,
1218547,
1218548,
},
["Invocation de Terremine : kaja’mite (boss personnel)"] = {
1214116,
},
["Invocation de Terremine : cartels (boss personnel)"] = {
1214119,
},
["Puissance en hausse"] = {
1214123,
1220717,
},
["Bombe à retardement bottable"] = {
1214126,
},
["[DNT] Maintain Summon Rat!"] = {
1214127,
},
["Mélodie rat-tastique"] = {
1214129,
1214134,
},
["Explosion à retardement"] = {
1214130,
},
["Fusionner les pouvoirs de méga-méca"] = {
1214131,
},
["Treasure - Complex 03 - P.O.S.T. Master 2.0 Teleport Back Impact [DNT]"] = {
1214141,
},
["Rêves de Yule"] = {
1214142,
},
["Lanceur de bombe à retardement"] = {
1214147,
1214148,
1214149,
1217885,
},
["Le diamant Jastor"] = {
1214161,
1214822,
},
["Weapons [DNT]"] = {
1214167,
},
["[DNT] Give Snapdragon Treat"] = {
1214175,
},
["Lumière de torche"] = {
1214180,
},
["Abandon Teleport[DNT]"] = {
1214186,
},
["VIEUX VIEUX"] = {
1214189,
},
["Piétinement d’éruption"] = {
1214190,
1221383,
},
["Test Removal (DNT)"] = {
1214191,
},
["Charger la toile"] = {
1214192,
},
["Mailroom Flavor - Mail Chute 01 - Activate Object [DNT]"] = {
1214193,
},
["Summon Object (DNT)"] = {
1214194,
},
["Mailroom Flavor - Mail Chute 02 - Activate Object [DNT]"] = {
1214195,
},
["Mailroom Flavor - Mail Chute 03 - Activate Object [DNT]"] = {
1214196,
},
["Mailroom Flavor - Mail Chute 04 - Activate Object [DNT]"] = {
1214197,
},
["Marchandises volées"] = {
1214202,
1214231,
},
["Sceller la relique"] = {
1214203,
1216190,
},
["Fumées obscures"] = {
1214209,
},
["11.1 Delves - Nerubians04 - V05 - Pickup Object + Load Ballista: Summon Object (Hufton)"] = {
1214211,
},
["[DNT]Bronze Dragon Sleep Aura"] = {
1214212,
},
["Déclencheur périodique – Aura de phase"] = {
1214215,
},
["Cratérisation"] = {
1214217,
1214222,
1214226,
},
["Capture !"] = {
1214221,
1224385,
1226225,
1271084,
},
["Téléporteur à distance"] = {
1214227,
},
["Learn Warband Scene Test"] = {
1214228,
},
["Blindage de classe Armageddon"] = {
1214229,
},
["Remote Button (DNT)"] = {
1214230,
1225846,
},
["Ping Supporter Proximity [DNT]"] = {
1214232,
},
["Root Aura Bunny Aura [DNT]"] = {
1214235,
},
["Mur de racines"] = {
1214237,
},
["[DNT] Crab Spawn"] = {
1214243,
},
["[DNT] Covered in Kaja'mite"] = {
1214247,
},
["Kaja’force"] = {
1214250,
1214252,
1219679,
},
["Position assise"] = {
1214251,
1215874,
1286438,
},
["Prise de commandes"] = {
1214253,
},
["Ping Ottuk (DNT)"] = {
1214255,
},
["Satisfaction !"] = {
1214260,
},
["Rayon psychoclaste"] = {
1214262,
1214344,
},
["Geyser de gelées"] = {
1214264,
},
["Projection de Sang noir"] = {
1214265,
1214267,
},
["Choix d’effet de lancer"] = {
1214277,
},
["Black Blood Beam Cosmetic"] = {
1214282,
},
["Registre de sacrédit"] = {
1214287,
},
["Concentration de maître-forge"] = {
1214288,
},
["Collecteur de Vide"] = {
1214311,
1214312,
},
["Collecteur de spores du Vide"] = {
1214316,
},
["Éclair à la terre"] = {
1214317,
1214318,
1214319,
1214320,
},
["Retrait de l’appareil ombre-garde"] = {
1214321,
},
["Éclats miniatures de relique amorphe"] = {
1214334,
},
["[DNT] Destroy Items"] = {
1214335,
1214461,
1221459,
1221460,
1246565,
},
["Éclat d’idole en pointe de flèche en porcelaine"] = {
1214336,
},
["Placer les bombes"] = {
1214337,
},
["Explosion de pile de bombes"] = {
1214338,
1214341,
1214343,
},
["Éclats de l’idole de fer pas si incassable"] = {
1214339,
},
["Éclats de bibelot"] = {
1214342,
},
["Révolution !"] = {
1214346,
},
["Treasure (DNT)"] = {
1214348,
1214356,
1248331,
},
["Énormes éclats de relique amorphe"] = {
1214350,
},
["Hobgoblin Crate Hold (Top Only) [DNT]"] = {
1214353,
},
["[DNT] Game Points"] = {
1214354,
},
["Transformation d’éphémère"] = {
1214358,
1214367,
},
["Chargement de baliste"] = {
1214359,
1254325,
},
["Goblin  Chest (DNT)"] = {
1214360,
},
["Vague de Sang noir"] = {
1214363,
1214412,
},
["Ping AWAY [DNT]"] = {
1214368,
},
["DESTRUCTION ABSOLUE !!!"] = {
1214369,
1214448,
1214590,
1230347,
},
["[DNT] Cancel Maintain Danagh Summon"] = {
1214375,
},
["Tenir la bière de Chon"] = {
1214396,
1214516,
1214517,
},
["Régénération sanguine"] = {
1214404,
},
["Tenir la bière de Chen"] = {
1214420,
1214514,
1214515,
},
["Repeatable Event - Dastardly Duos - First Run - Quest Credit"] = {
1214431,
},
["Réglage du cadran"] = {
1214433,
1214452,
},
["Ensemble : habits de runéographe"] = {
1214435,
},
["Ensemble : tenue d’éclaireur de sang"] = {
1214436,
},
["Ensemble : tenue de parade d’écorcheur de l’hydre"] = {
1214437,
},
["Ensemble : armure du déferlement implacable"] = {
1214438,
},
["Ensemble : costume d’aventure des falots"] = {
1214439,
},
["Ensemble : costume de voyage sacré"] = {
1214441,
},
["Infusion de feu démoniaque"] = {
1214442,
},
["Ensemble : tenue décontractée de plage paradisiaque"] = {
1214443,
},
["Ensemble : vêtements imprégnés de soleil"] = {
1214444,
},
["Ensemble : tenue de cogneur rouillée"] = {
1214445,
},
["Ensemble : tenue décontractée de croisière dans les mers du Sud"] = {
1214446,
},
["Ensemble : vêtements en gréement récupéré"] = {
1214447,
},
["[DNT] Give Meat"] = {
1214449,
},
["Ensemble : uniforme d’émissaire de l’Éveil"] = {
1214450,
},
["Arthas Transform [DNT]"] = {
1214456,
1216626,
1218333,
},
["Coup de sang"] = {
1214458,
1214812,
},
["Ping RETURN [DNT]"] = {
1214465,
},
["Laisse du Vide"] = {
1214469,
1247512,
1250719,
1282779,
1282783,
},
["Frappe d’entraînement"] = {
1214474,
},
["Orgueil du prince"] = {
1214476,
},
["Revers d’expert"] = {
1214478,
},
["Revêtements sinistres"] = {
1214483,
},
["Assaut sanglant"] = {
1214486,
},
["En attente de service"] = {
1214487,
},
["Ensemble : atours de mousse de cale"] = {
1214488,
},
["Ensemble : atours de marinier subtilisés"] = {
1214489,
},
["Ensemble : atours tachés de sel"] = {
1214490,
},
["Critique cinglante"] = {
1214492,
1257877,
1257981,
},
["Pas d’incendie"] = {
1214498,
},
["Goblin Sign hold and Sit [DNT]"] = {
1214499,
},
["Canon à tripes"] = {
1214503,
1214505,
},
["Inventivité gobeline"] = {
1214504,
},
["Effet de portail : tempête du Vide"] = {
1214506,
},
["Portail : tempête du Vide"] = {
1214507,
1225695,
},
["Accident de travail"] = {
1214508,
1217992,
1227480,
},
["Void Portal [DNT]"] = {
1214511,
1245870,
},
["Hold Pouch [DNT]"] = {
1214518,
},
["Bureau en boîte"] = {
1214519,
},
["[DNT] Testing Dummy Anim Kit"] = {
1214524,
1233083,
1233087,
},
["Transformation en énergie de phase"] = {
1214525,
1214526,
},
["Observation phasique"] = {
1214528,
},
["Marqueur des Marcheurs du temps de Cata"] = {
1214533,
},
["Act 1 - Q03 - Play Scene - RTC - \"Vereesa's Radiant Song Vision\" [DNT]"] = {
1214534,
},
["[DNT] Flight Path: Explosion"] = {
1214542,
},
["Missile: Shadow Void [DNT]"] = {
1214543,
},
["Rouleaux"] = {
1214544,
},
["Banana Bam Luxx"] = {
1214551,
1248417,
},
["LONGUE brochette de hot dog"] = {
1214552,
},
["Rouleaux étourdissants"] = {
1214553,
},
["Urtic’huître Oméga"] = {
1214555,
1248415,
},
["Orange O-pocalypse Ultime"] = {
1214556,
1248410,
},
["Focalisation explosive"] = {
1214558,
1214562,
},
["Rouleaux crâniens"] = {
1214560,
},
["[DNT] Skitterling Roll"] = {
1214563,
1214569,
},
["Channel: Shadow Void Beam to Target [DNT]"] = {
1214564,
},
["Channel: Shadow Void Beam From Target [DNT]"] = {
1214565,
},
["Channel: Shadow Void Ball [DNT]"] = {
1214566,
},
["Channel: Cosmic Shadow Ball (With Pool) [DNT]"] = {
1214567,
},
["Channel: Shadow Void Hands [DNT]"] = {
1214568,
},
["[DNT] ReadyRifle anim replacement"] = {
1214571,
1215024,
},
["Mangoro Mania Suprême"] = {
1214574,
1248416,
},
["Kaja’Classique Goût Original"] = {
1214575,
1248409,
},
["Fracas d’énergie de Kaja’Cola"] = {
1214577,
1248411,
},
["Afflux de sucre de Kaja’Cola"] = {
1214578,
1248412,
},
["Vague de saveur de Kaja’Cola"] = {
1214579,
1248413,
},
["Pic de douceur de Kaja’Cola"] = {
1214580,
1248414,
},
["Granule de Vide"] = {
1214582,
1214610,
1214619,
},
["Et voici la garde gobeline deluxe !"] = {
1214585,
},
["Clé runique turbulente"] = {
1214587,
},
["Clé runique cyclonique"] = {
1214588,
},
["Clé runique torrentielle"] = {
1214589,
},
["Clé runique tourbillonnante"] = {
1214592,
},
["Clé runique tonnante"] = {
1214593,
},
["Badge de fan de Kaja’Cola"] = {
1214596,
},
["Granule de Vide A"] = {
1214597,
},
["Tuba gobelin"] = {
1214605,
},
["Invocation de ver gangrené"] = {
1214606,
1214613,
},
["Boum de bombes bien balèzes"] = {
1214607,
1214611,
1214616,
1214642,
1216444,
1216445,
},
["Annuler aura : Transport d’un individu gobelin inconscient"] = {
1214615,
},
["(DNT) Override - Put Down the Goblin"] = {
1214617,
},
["Ralliement hilare"] = {
1214620,
1214625,
},
["Bombe de piscine"] = {
1214621,
},
["Châsse de granule du Vide"] = {
1214627,
},
["Toboggan d’or"] = {
1214643,
},
["Lumière gangrenée"] = {
1214646,
},
["Marqueur des Marcheurs du temps de Mists"] = {
1214654,
},
["Grondement exaspérant"] = {
1214656,
},
["Choc sanglant"] = {
1214657,
},
["Marqueur des Marcheurs du temps de Warlords"] = {
1214658,
},
["De l’or !"] = {
1214660,
},
["Technologie de bouclier haut de gamme"] = {
1214670,
1214672,
},
["Écho d’azérite"] = {
1214673,
},
["Éclair de kaja’mite"] = {
1214674,
},
["Secouer et vaporiser"] = {
1214677,
},
["[DNT] Evolved Spawn Spell"] = {
1214678,
},
["Beigne de pioche"] = {
1214679,
},
["[DNT] Snapdragon Progress Update"] = {
1214684,
},
["Armes électrochargées"] = {
1214689,
},
["Roussissement"] = {
1214695,
1220867,
},
["[DNT] Teleporter: Set Data Element"] = {
1214709,
},
["Marqueur des Marcheurs du temps de Legion"] = {
1214713,
},
["[DNT] Devour"] = {
1214721,
1217636,
},
["Ping Supporter Gossip [DNT]"] = {
1214723,
},
["Vaporisation de médicaments"] = {
1214729,
1214732,
},
["Cosmic Empowerment"] = {
1214734,
},
["Provocation démoralisante"] = {
1214738,
1214739,
},
["Fusées surchargées"] = {
1214749,
1214750,
1214755,
1214756,
1214757,
1214758,
1214759,
1214760,
1214761,
1214762,
1214763,
1214764,
1214765,
1214766,
1214767,
1226489,
},
["Orbe d’archiviste défectueux"] = {
1214753,
},
["Work on Molten Ore (Dwarf/Earthen Male) [DNT]"] = {
1214769,
},
["[DNT] Prologue Skip Prompt"] = {
1214773,
1301622,
1301624,
1301628,
1311820,
},
["Goblin Hold Candle and Talk [DNT]"] = {
1214775,
},
["Distorsion maximale"] = {
1214780,
1214801,
},
["Goblin Hold Potion and Talk [DNT]"] = {
1214782,
},
["Transmogrifier"] = {
1214783,
1214790,
1214794,
},
["Goblin Hold Dynamite and Talk [DNT]"] = {
1214786,
},
["Amplificateur de mécano-noyau"] = {
1214787,
1214806,
1214807,
1214808,
1214810,
1216035,
1216036,
},
["Summon Arthas Bunny [DNT]"] = {
1214791,
},
["Summon Arthas Speaker [DNT]"] = {
1214792,
},
["Évènement répétable – Duos infâmes – Adversaire – Suivi des dégâts"] = {
1214793,
},
["Rowdy Crowd (DNT)"] = {
1214795,
1220486,
},
["Annuler aura : Vaporisation de médicaments"] = {
1214797,
},
["Heurt de foreuse"] = {
1214804,
},
["[DNT] Summoning Dead Meat AI Advert"] = {
1214815,
},
["Lich King Transform [DNT]"] = {
1214816,
1215338,
1218632,
1218639,
1241426,
},
["Entrer dans un déchiqueteur anti-antigel"] = {
1214820,
1214821,
},
["C’était moi !"] = {
1214823,
},
["Non, c’était moi !"] = {
1214826,
},
["Annulateur de retour"] = {
1214829,
},
["[DNT] A Threatening Letter"] = {
1214833,
},
["Lancer de conteneur"] = {
1214834,
},
["Bioimprimante tridimensionnelle"] = {
1214836,
1214852,
1214857,
1214864,
1214873,
1215232,
1215247,
1215248,
1215251,
1215253,
1215254,
1215255,
1215256,
1215257,
1215258,
1216399,
1216401,
},
["Bombe d’explogivre"] = {
1214837,
},
["Explogivre"] = {
1214838,
1214984,
},
["[DNT] Interrupt Proc Checker"] = {
1214840,
},
["[DNT] Misplaced Work Order"] = {
1214841,
},
["Bassin de crasse"] = {
1214842,
1214845,
},
["[DNT] Extractor Drill X-78 Safety Guide"] = {
1214846,
},
["Vents de bonne aventure mystérieuse"] = {
1214848,
1287282,
},
["Nid vide"] = {
1214849,
},
["Détonation d’explogivre"] = {
1214855,
1214870,
},
["Peinture : neutre"] = {
1214860,
},
["Peintuire : bleu ondulant"] = {
1214861,
},
["Peinture : vert gobelin"] = {
1214862,
},
["Missile anti-antigel"] = {
1214863,
1214877,
},
["Peinture : rouge hors limite"] = {
1214865,
},
["Peinture : jaune uranium"] = {
1214866,
},
["Pyro-sacoche"] = {
1214872,
1214878,
1214910,
},
["Manifestation violente"] = {
1214874,
},
["Pas gelés"] = {
1214889,
},
["Biocarburant"] = {
1214892,
1216666,
1216667,
1216668,
1248433,
},
["Gravité réduite"] = {
1214896,
1246566,
},
["[DNT] Rocket Drill Safety Manual"] = {
1214898,
},
["[DNT] Second Half of Noggenfogger's Journal"] = {
1214899,
},
["[DNT] First Half of Noggenfogger's Journal"] = {
1214912,
},
["<DNT> Cover Spell"] = {
1214914,
},
["Évènement répétable – Duos infâmes – Score – Actuel (durant le combat)"] = {
1214915,
},
["[DNT] Gallywix's Notes"] = {
1214916,
},
["Saccage-ciel noctechute"] = {
1214920,
},
["Ramassage de cartouche"] = {
1214923,
},
["Souffle de limace"] = {
1214926,
1216468,
1216469,
},
["[DNT] Skip: 9.0 Campaign"] = {
1214929,
},
["Unique en son genre"] = {
1214933,
},
["Double peine"] = {
1214934,
1232618,
},
["Jackpot"] = {
1214937,
},
["Explobidule 3000"] = {
1214939,
1214941,
1214945,
1215195,
},
["Ur’zul le Déchireur"] = {
1214940,
},
["Secousse térébrante"] = {
1214943,
1214952,
},
["Rejeton de Sinestra"] = {
1214946,
},
["Énergie fébrile"] = {
1214947,
1215040,
},
["Invocation d’esprit"] = {
1214950,
1226308,
1248700,
1292495,
1294565,
},
["Coup de poing résolu"] = {
1214953,
},
["Balayage résolu"] = {
1214954,
},
["Pluie clandestine"] = {
1214961,
1214962,
1214968,
1216938,
},
["[DNT] Boss Check"] = {
1214973,
},
["Quilen crinière de cuivre"] = {
1214974,
},
["[DNT] Engulfing Flames"] = {
1214976,
1214983,
1214999,
},
["Arc déferlant"] = {
1214991,
},
["Vermicide"] = {
1214992,
1214995,
1214997,
1214998,
1215000,
},
["Instrument"] = {
1215001,
},
["Carte"] = {
1215003,
1224752,
},
["Cor de haute mer"] = {
1215004,
1215008,
},
["Forme énergétique détruite"] = {
1215005,
},
["Tourelle foudroyante"] = {
1215006,
1218299,
},
["Forme énergétique détruite – Téléportation"] = {
1215007,
},
["Activation du gélardier"] = {
1215009,
},
["Bombe-potion"] = {
1215011,
},
["Pilotage d’un gélardier"] = {
1215012,
},
["Cosmetic - Hold Book"] = {
1215013,
},
["Abandon Cleanup [DNT]"] = {
1215014,
1226989,
1229297,
},
["Comme ça, patron ?"] = {
1215015,
},
["Impulsion de puissance"] = {
1215017,
},
["Aspirateur à gelée"] = {
1215018,
1215019,
1215020,
1223213,
},
["Création de granule"] = {
1215027,
1243126,
},
["Création de granule A"] = {
1215028,
},
["Création de granule B"] = {
1215029,
},
["Création de granule C"] = {
1215030,
},
["Création de granule D"] = {
1215031,
},
["Marque de tuerie"] = {
1215032,
},
["Missiles à mèche lente"] = {
1215033,
1215036,
1215037,
1215056,
1215058,
1215060,
1215062,
},
["Recently Stole Credit"] = {
1215043,
},
["Dead Slime [DNT]"] = {
1215046,
},
["Summon Puddle [DNT]"] = {
1215047,
},
["11.1 Delves - Nerubians01 - V05: TNT Barrel - Bot Ignore + Barrel Health (Hufton)"] = {
1215049,
},
["Déclencheur de lien vital d’urgence"] = {
1215051,
1215066,
},
["Frappe de platine"] = {
1215065,
},
["Push Test (DNT)"] = {
1215069,
},
["RTC - Cancel All Player Actions (DNT)"] = {
1215070,
},
["Turbo débloqué"] = {
1215077,
},
["<DNT> Small Selected"] = {
1215079,
},
["Roquette pacifiste"] = {
1215080,
1226609,
1226611,
1226612,
1226613,
1226614,
1226616,
1226617,
1226645,
},
["<DNT> Medium Selected"] = {
1215081,
},
["<DNT> Large Selected"] = {
1215083,
},
["Cocktail imprégné de ténèbres"] = {
1215084,
},
["Pacifeu"] = {
1215086,
1215982,
},
["[DNT] Electrified Water"] = {
1215088,
},
["Tactique d’esquive"] = {
1215090,
},
["Ensemble de classe de DPS à distance 11.1 (2 pièces)"] = {
1215097,
},
["[DNT] In Rift Event"] = {
1215098,
},
["Esprit d’acier (Hurlevent)"] = {
1215113,
},
["[DNT] Rat Knife"] = {
1215123,
},
["Completion Cleanup [DNT]"] = {
1215126,
1215131,
},
["Potion de silence"] = {
1215127,
1215134,
1215135,
1215272,
1215276,
1215287,
},
["Atterrissage pacifiste"] = {
1215129,
},
["Ensemble de classe de mage Feu 11.1 (2 pièces)"] = {
1215132,
},
["Ensemble de classe de mage Givre 11.1 (2 pièces)"] = {
1215133,
},
["Ensemble de classe de mage Arcanes 11.1 (2 pièces)"] = {
1215136,
},
["Esprit d’acier (Orgrimmar)"] = {
1215138,
},
["Lance-pacifeu"] = {
1215139,
},
["Parachute doré"] = {
1215140,
1215144,
1215149,
},
["Boisson renversée"] = {
1215153,
1215154,
1215158,
1215833,
},
["Invisibility [DNT]"] = {
1215162,
},
["Parasite de Sang noir"] = {
1215165,
},
["[DNT] Void Zone - Player Drop - Spawn Initial Spell"] = {
1215169,
},
["Dugg Guardian [DNT]"] = {
1215170,
1215171,
},
["[DNT]Energy Gain"] = {
1215172,
1229345,
},
["Equipment Spot [DNT]"] = {
1215173,
},
["KCtP: Request Delivered [DNT]"] = {
1215175,
},
["Localisateur d’équipement trop sûr"] = {
1215178,
},
["Equipment Ping [DNT]"] = {
1215181,
1215182,
1215183,
1215184,
1215185,
1215186,
},
["Étoiles de la Pluie clandestine"] = {
1215203,
},
["Accident de tank 00013 JdR"] = {
1215207,
},
["Zone de sabotage"] = {
1215208,
1215209,
},
["Boussole d’expédition"] = {
1215211,
},
["Encensoir du prieuré"] = {
1215214,
},
["Poudrière arathie"] = {
1215215,
},
["Plans d’aéronef"] = {
1215216,
},
["Torche de falotier"] = {
1215217,
},
["Globe fluvial assermenté à Freya"] = {
1215219,
},
["Globe astral portatif"] = {
1215220,
},
["[DNT] Cancel Cosmetic Beams"] = {
1215221,
},
["[DNT] Om'nil Aura"] = {
1215223,
},
["Hover Cosmetic"] = {
1215224,
},
["[DNT] Whirlwind Knockback Fall Damage"] = {
1215225,
},
["Repeatable Event - Dastardly Duos - Player - Triggers and No Dur Loss"] = {
1215233,
},
["Quest Push: O'Thanagor [DNT]"] = {
1215234,
},
["Feindre la mort permanent (pas d’anim, étourd, suivi impossible)"] = {
1215236,
1217923,
},
["Nova bleue – Transmission"] = {
1215237,
},
["Putter préféré de papa"] = {
1215238,
1215321,
},
["Divinité"] = {
1215241,
1216314,
},
["WQ - Complex 03 - Throw Mail at Mailbox [DNT]"] = {
1215243,
},
["Sainteté éternelle"] = {
1215245,
},
["[DNT] Oculeth Hungers"] = {
1215246,
},
["Ensemble : habits du bosquet Tordu"] = {
1215252,
},
["Ensemble : harnois de bataille de zélote du Crépuscule"] = {
1215261,
},
["Ensemble : semblance de chasseuse du Crépuscule"] = {
1215262,
},
["Ensemble : tenue de parade d’acolyte du Crépuscule"] = {
1215263,
},
["Lumière dispersive"] = {
1215265,
1215266,
},
["Apparition de forme énergétique – Téléportation"] = {
1215269,
},
["Plaques métalliques abandonnées"] = {
1215274,
},
["Célérité divine"] = {
1215275,
},
["Bouclier beaucoup trop grand"] = {
1215277,
1215331,
},
["Évènement répétable – Duos infâmes – Ouvrir la porte"] = {
1215280,
},
["Évènement répétable – Duos infâmes – Fermer la porte"] = {
1215282,
},
["Interrupting Potion Visual (DNT)"] = {
1215283,
},
["Portée de N’Zoth"] = {
1215284,
1215285,
},
["Localisation de l’équipement trop sûr"] = {
1215286,
},
["[DNT] Event Kill Count Increaser"] = {
1215290,
},
["[DNT] Event Kill Count Tracker Aura"] = {
1215291,
},
["Prototype de boîte à héroïsme"] = {
1215305,
1215320,
},
["Ensemble : habits de prêtresse de Karabor"] = {
1215307,
},
["Ensemble : tenue de parade d’artificier de Shattrath"] = {
1215310,
},
["Ensemble : équipement de chasse de traqueur des combes de Gorgrond"] = {
1215311,
},
["Location Credit [DNT]"] = {
1215312,
},
["Ensemble : plaque de garde d’anachorète d’Ombrelune"] = {
1215314,
},
["Mécamie Maya"] = {
1215317,
},
["Évènement répétable – Duos infâmes – Bidule de temps restant"] = {
1215318,
},
["Ensemble de classe de prêtre ou prêtresse Sacré 11.1 (2 pièces)"] = {
1215319,
},
["[DNT] Summon Lieutenant"] = {
1215322,
},
["TEST invisible (Hufton)"] = {
1215323,
},
["[DNT] Summon Local Boss"] = {
1215324,
},
["Énergie tourbillonnante"] = {
1215325,
},
["Alerte de bouclier version 0.76"] = {
1215327,
1215328,
1215332,
1215334,
},
["[DNT] Stabilizing Beam"] = {
1215330,
},
["<DNT> Unlock Hotrod"] = {
1215333,
},
["Papa serait fier"] = {
1215336,
},
["Bombe ferrailleuse"] = {
1215337,
},
["Ensemble : semblance de traqueuse envahissante"] = {
1215340,
},
["Ensemble : équipement de soigneur de bataille du rivage Brisé"] = {
1215342,
},
["Ensemble : nécessaire de chasse au drake"] = {
1215343,
},
["Ensemble : tenue de combat de guerrier drekirjar"] = {
1215344,
},
["Assurance !"] = {
1215349,
1215354,
1215503,
1215515,
1215518,
1215534,
1215535,
1215539,
1215540,
1215544,
1215545,
1215550,
1215553,
1217013,
},
["Débordement chaotique"] = {
1215350,
},
["Regobelinateur atomique"] = {
1215362,
},
["Regobelination atomique"] = {
1215363,
},
["En offrir une froide"] = {
1215364,
},
["Adepte du Kaja’Cola"] = {
1215373,
},
["Tournechardon"] = {
1215381,
},
["Cuvée spéciale de Solegrâce"] = {
1215386,
1219516,
1219517,
1219518,
1223585,
},
["Clientèle impatiente"] = {
1215398,
},
["Projectile de boisson"] = {
1215399,
},
["Mécapiétinement"] = {
1215401,
1215403,
},
["Ensemble : tenue de parade de Terrestre éveillé"] = {
1215407,
},
["Ensemble : tenue de parade de Terrestre lié à la pierre"] = {
1215408,
},
["Trait de crasse"] = {
1215414,
},
["Vase collante"] = {
1215415,
1216729,
},
["[DNT]Sleep Aura"] = {
1215416,
},
["Corde de zeppelin"] = {
1215419,
},
["Châssis d’archiviste"] = {
1215422,
},
["Lanterne de machiniste"] = {
1215458,
},
["Gemme scintillante"] = {
1215459,
},
["Caisse de fournitures éveillée"] = {
1215461,
},
["Banque de données d’archiviste"] = {
1215462,
},
["[DNT] Phase Crystal"] = {
1215466,
},
["[DNT] Phase Diving Summon"] = {
1215469,
1217497,
},
["Éclat du caveau scintillant"] = {
1215470,
1216785,
},
["[DNT] Summon Missile"] = {
1215471,
1254549,
},
["Course-vent"] = {
1215478,
},
["[DNT] Summon Reinforcements"] = {
1215479,
},
["<DNT> Highlight Mount Aura"] = {
1215480,
},
["<DNT> Driving"] = {
1215483,
},
["Frappe vorpale"] = {
1215487,
},
["<DNT> Point to DRIVE"] = {
1215489,
},
["<DNT> Area Trigger Indicator"] = {
1215493,
1219618,
1219632,
1219652,
},
["Ensemble de classe de prêtre ou prêtresse Discipline 11.1 (2 pièces)"] = {
1215500,
},
["Ensemble de classe de druide ou druidesse Restauration 11.1 (2 pièces)"] = {
1215502,
},
["Signal aux acolytes"] = {
1215521,
1215522,
1215523,
1216434,
1216437,
1216438,
1217661,
1230645,
1230651,
},
["<DNT> Cancel Aura"] = {
1215525,
},
["[DNT]Croney Leap"] = {
1215526,
1215528,
1215570,
},
["<DNT> Drifting"] = {
1215527,
},
["Ensemble de classe de paladin ou paladine Sacré 11.1 (2 pièces)"] = {
1215533,
},
["Ensemble de classe de chaman ou chamane Restauration 11.1 (2 pièces)"] = {
1215538,
},
["Ensemble de classe de moine ou moniale Tisse-brume 11.1 (2 pièces)"] = {
1215543,
},
["Vissiés"] = {
1215547,
1216508,
1216509,
1216511,
1216513,
},
["Ensemble de classe d’évocateur ou évocatrice Préservation 11.1 (2 pièces)"] = {
1215549,
},
["<DNT> Disable Jobs"] = {
1215552,
},
["Fureur désarmée"] = {
1215560,
},
["Feux d’artifice sur le point d’exploser"] = {
1215564,
},
["<DNT> Detect Turbo"] = {
1215565,
},
["Couper les fils !"] = {
1215566,
},
["<DNT> Not On Job"] = {
1215571,
},
["Bouches d’aération à mana"] = {
1215572,
1215573,
},
["<DNT> Highlight Boost Small"] = {
1215575,
},
["Cadeau explosif"] = {
1215577,
1215584,
1215618,
},
["<DNT> Highlight Boost"] = {
1215579,
},
["<DNT> Highlight Boost Medium"] = {
1215582,
},
["<DNT> Highlight Boost Large"] = {
1215583,
},
["Mauvais câblage"] = {
1215591,
1215595,
},
["[DNT]Arena Boss Energy"] = {
1215593,
},
["[DNT]Arena Boss Energy (Rage)"] = {
1215596,
},
["Cycle de prédation"] = {
1215601,
},
["Feux d’artifice explosifs"] = {
1215603,
1215604,
},
["<DNT> Lock Mount"] = {
1215606,
},
["Ensemble de classe de moine ou moniale Tisse-brume 11.1 (4 pièces)"] = {
1215609,
},
["Ensemble de classe d’évocateur ou évocatrice Préservation 11.1 (4 pièces)"] = {
1215610,
},
["Ensemble de classe de chaman ou chamane Restauration 11.1 (4 pièces)"] = {
1215611,
},
["Réflexion"] = {
1215612,
},
["Ensemble de classe de paladin ou paladine Sacré 11.1 (4 pièces)"] = {
1215613,
},
["Choix fait"] = {
1215614,
},
["Ensemble de classe de druide ou druidesse Restauration 11.1 (4 pièces)"] = {
1215619,
},
["Ensemble de classe de prêtre ou prêtresse Discipline 11.1 (4 pièces)"] = {
1215621,
},
["Ensemble de classe de prêtre ou prêtresse Sacré 11.1 (4 pièces)"] = {
1215623,
},
["Ensemble de classe de mage Arcanes 11.1 (4 pièces)"] = {
1215624,
},
["Ensemble de classe de mage Givre 11.1 (4 pièces)"] = {
1215629,
},
["Ensemble de classe de mage Feu 11.1 (4 pièces)"] = {
1215632,
},
["Ensemble de classe de chasseur ou chasseuse Précision 11.1 (2 pièces)"] = {
1215633,
},
["Ensemble de classe de chasseur ou chasseuse Maîtrise des bêtes 11.1 (2 pièces)"] = {
1215634,
},
["Hobgoblin Paint Bucket Hold [DNT]"] = {
1215640,
1215648,
},
["Porte !"] = {
1215641,
1215642,
1215643,
1216670,
1216672,
1216673,
1221367,
1221368,
1221369,
},
["Ensemble de classe de chasseur ou chasseuse Maîtrise des bêtes 11.1 (4 pièces)"] = {
1215644,
},
["Ensemble de classe de chasseur ou chasseuse Précision 11.1 (4 pièces)"] = {
1215645,
},
["Prendre la commande"] = {
1215646,
},
["Repeatable Event - Dastardly Duos - Powerup - Time Bomb (UNUSED)"] = {
1215649,
},
["Ensemble de classe de chaman ou chamane Élémentaire 11.1 (2 pièces)"] = {
1215675,
},
["Ensemble de classe de chaman ou chamane Élémentaire 11.1 (4 pièces)"] = {
1215676,
},
["Bombe de vase"] = {
1215677,
1215684,
1215686,
},
["Ensemble de classe de démoniste Affliction 11.1 (2 pièces)"] = {
1215678,
},
["Ensemble de classe de démoniste Démonologie 11.1 (2 pièces)"] = {
1215679,
},
["Ensemble de classe de démoniste Destruction 11.1 (2 pièces)"] = {
1215680,
},
["Ensemble de classe de démoniste Destruction 11.1 (4 pièces)"] = {
1215681,
},
["Ensemble de classe de démoniste Démonologie 11.1 (4 pièces)"] = {
1215682,
},
["Ensemble de classe de démoniste Affliction 11.1 (4 pièces)"] = {
1215683,
},
["Ensemble de classe d’évocateur ou évocatrice Dévastation 11.1 (2 pièces)"] = {
1215687,
},
["Ensemble de classe d’évocateur ou évocatrice Augmentation 11.1 (2 pièces)"] = {
1215689,
},
["Ciblage précis"] = {
1215690,
},
["Ensemble de classe d’évocateur ou évocatrice Augmentation 11.1 (4 pièces)"] = {
1215691,
},
["Ensemble de classe d’évocateur ou évocatrice Dévastation 11.1 (4 pièces)"] = {
1215692,
},
["Déflagration infâme"] = {
1215693,
},
["Ensemble de classe de druide ou druidesse Équilibre 11.1 (2 pièces)"] = {
1215695,
},
["Ensemble de classe de druide ou druidesse Équilibre 11.1 (4 pièces)"] = {
1215698,
},
["Ensemble de classe de prêtre ou prêtresse Ombre 11.1 (2 pièces)"] = {
1215702,
},
["Ensemble de classe de prêtre ou prêtresse Ombre 11.1 (4 pièces)"] = {
1215703,
},
["Ténèbres palpitantes"] = {
1215705,
1215706,
1223211,
1223212,
},
["Ensemble de classe de paladin ou paladine Vindicte 11.1 (2 pièces)"] = {
1215707,
},
["Ensemble de classe de paladin ou paladine Vindicte 11.1 (4 pièces)"] = {
1215709,
},
["Ensemble de classe de chaman ou chamane Amélioration 11.1 (2 pièces)"] = {
1215710,
},
["Ensemble de classe de chaman ou chamane Amélioration 11.1 (4 pièces)"] = {
1215712,
},
["Ensemble de classe de guerrier ou guerrière Armes 11.1 (2 pièces)"] = {
1215713,
},
["Ensemble de classe de guerrier ou guerrière Fureur 11.1 (2 pièces)"] = {
1215714,
},
["Ensemble de classe de guerrier ou guerrière Fureur 11.1 (4 pièces)"] = {
1215715,
},
["Ensemble de classe de guerrier ou guerrière Armes 11.1 (4 pièces)"] = {
1215716,
},
["Ensemble de classe de moine ou moniale Marche-vent 11.1 (2 pièces)"] = {
1215717,
},
["Ensemble de classe de moine ou moniale Marche-vent 11.1 (4 pièces)"] = {
1215718,
},
["Ensemble de classe de voleur ou voleuse Assassinat 11.1 (2 pièces)"] = {
1215719,
},
["Ensemble de classe de voleur ou voleuse Hors-la-loi 11.1 (2 pièces)"] = {
1215720,
},
["Ensemble de classe de voleur ou voleuse Finesse 11.1 (2 pièces)"] = {
1215721,
},
["Ensemble de classe de voleur ou voleuse Finesse 11.1 (4 pièces)"] = {
1215722,
},
["Ensemble de classe de voleur ou voleuse Assassinat 11.1 (4 pièces)"] = {
1215724,
},
["Ensemble de classe de voleur ou voleuse Hors-la-loi 11.1 (4 pièces)"] = {
1215725,
},
["Ensemble de classe de chevalier ou chevalière de la mort Impie 11.1 (2 pièces)"] = {
1215726,
},
["Ensemble de classe de chevalier ou chevalière de la mort Givre 11.1 (2 pièces)"] = {
1215727,
},
["Ensemble de classe de chevalier ou chevalière de la mort Impie 11.1 (4 pièces)"] = {
1215728,
},
["Ensemble de classe de chevalier ou chevalière de la mort Givre 11.1 (4 pièces)"] = {
1215729,
1222722,
},
["Ensemble de classe de chasseur ou chasseuse Survie 11.1 (2 pièces)"] = {
1215730,
},
["Ensemble de classe de chasseur ou chasseuse de démons Dévastation 11.1 (2 pièces)"] = {
1215731,
},
["Sacrifice nécessaire"] = {
1215732,
1217055,
},
["Ensemble de classe de druide ou druidesse Farouche 11.1 (2 pièces)"] = {
1215734,
},
["Ensemble de classe de druide ou druidesse Farouche 11.1 (4 pièces)"] = {
1215735,
},
["[DNT]Arena Boss Tracking Aura"] = {
1215746,
},
["[DNT]Generic Power Override Energy -> Mana"] = {
1215749,
},
["[DNT]Generic Power Override Energy -> Rage"] = {
1215750,
},
["[DNT] Curious Cloud - Area Trigger Impact"] = {
1215751,
},
["[DNT] Cosmetic Arcane Beam"] = {
1215754,
1247278,
},
["Mousselaine étanchée"] = {
1215759,
},
["[DNT] grant item: Harvested Energy"] = {
1215767,
},
["Impact goblomagnétique"] = {
1215768,
},
["[DNT] Run Away"] = {
1215769,
1215771,
1215802,
1215876,
1253876,
1257660,
},
["Crépitements arcaniques"] = {
1215784,
},
["Recyclage gobelin"] = {
1215789,
},
["Évènement répétable – Duos infâmes – Aura de pyrotechnie"] = {
1215794,
},
["Fusée vraiment instable"] = {
1215806,
1215809,
},
["Brave du peuple"] = {
1215815,
1215821,
},
["Évènement répétable – Duos infâmes – Caméra"] = {
1215827,
},
["Entité sombre"] = {
1215831,
1219590,
},
["Holding Plate [DNT]"] = {
1215832,
},
["[NOT USED] Push Loot: Welcome Bundle Drop"] = {
1215843,
},
["Collecte d’énergie récoltée"] = {
1215854,
},
["Afflux erratique"] = {
1215855,
1237099,
1257103,
},
["Turn Guardian into NPC [DNT]"] = {
1215856,
1269447,
},
["Méga-magnétisme"] = {
1215858,
1216503,
1216504,
},
["Frappe mécanique"] = {
1215870,
},
["Repeatable Event - Dastardly Duos - Camera Bunny - Approach Me"] = {
1215873,
},
["Tire sur le sol"] = {
1215875,
},
["Taillade cristalline"] = {
1215877,
},
["Évènement répétable – Duos infâmes – Animatronique"] = {
1215882,
},
["Jouet gonflable"] = {
1215883,
1222909,
1298521,
},
["Évènement répétable – Duos infâmes – Animatronique – évent à vapeur"] = {
1215886,
},
["Trucidolaser de poche"] = {
1215887,
1215917,
1216251,
},
["Random Arcane Beam Visual"] = {
1215891,
},
["<DNT> Unlock Car Parts"] = {
1215892,
},
["Entropie dévorante"] = {
1215893,
1215896,
1215897,
1269629,
1269642,
1269647,
1284558,
},
["<DNT> Unlock Parts"] = {
1215894,
},
["Imprégnation d’énergie récoltée"] = {
1215900,
},
["Impact tourbillonnant"] = {
1215903,
},
["Canon à carnage"] = {
1215905,
1215907,
1215909,
},
["Vulnérabilité d’Entropie dévorante"] = {
1215911,
},
["Évènement répétable – Duos infâmes – Animatronique – création d’engrenage"] = {
1215913,
},
["Évènement répétable – Duos infâmes – Animatronique – perte d’engrenage"] = {
1215914,
},
["Bombe de vacuité"] = {
1215922,
1215929,
1215932,
1215937,
1215941,
1215949,
1243600,
1243619,
1244594,
},
["<DNT> Create Trait Config"] = {
1215936,
},
["Découpe un steak"] = {
1215955,
},
["Griffe ébranlante"] = {
1215957,
},
["Découpe du fromage"] = {
1215968,
},
["Steak"] = {
1215972,
},
["Fromage"] = {
1215974,
},
["Mettez le jus !"] = {
1215975,
1215979,
},
["Ensemble de classe de druide ou druidesse Gardien 11.1 (2 pièces)"] = {
1215986,
},
["Ensemble de classe de paladin ou paladine Protection 11.1 (2 pièces)"] = {
1215987,
},
["Ensemble de classe de druide ou druidesse Gardien 11.1 (4 pièces)"] = {
1215988,
},
["Ensemble de classe de paladin ou paladine Protection 11.1 (4 pièces)"] = {
1215989,
},
["Ensemble de classe de chasseur ou chasseuse de démons Vengeance 11.1 (2 pièces)"] = {
1215990,
},
["Ensemble de classe de chasseur ou chasseuse de démons Vengeance 11.1 (4 pièces)"] = {
1215991,
},
["Ensemble de classe de chevalier ou chevalière de la mort Sang 11.1 (2 pièces)"] = {
1215992,
},
["Ensemble de classe de chevalier ou chevalière de la mort Sang 11.1 (4 pièces)"] = {
1215993,
},
["Ensemble de classe de guerrier ou guerrière Protection 11.1 (2 pièces)"] = {
1215994,
},
["Ensemble de classe de guerrier ou guerrière Protection 11.1 (4 pièces)"] = {
1215995,
},
["Ensemble de classe de moine Maître brasseur ou moniale Maître brasseuse 11.1 (2 pièces)"] = {
1215996,
},
["Ensemble de classe de moine Maître brasseur ou moniale Maître brasseuse 11.1 (4 pièces)"] = {
1215997,
},
["Projectile de spectacle"] = {
1215998,
1224307,
},
["Spectacle !"] = {
1216001,
},
["[DNT] Summon Warp Stalker"] = {
1216037,
},
["[DNT]Arcane Beam to Broom"] = {
1216041,
},
["Saut venteux"] = {
1216042,
1283371,
},
["[DNT] Soup Spoon Dummy Bunny"] = {
1216045,
},
["[DNT]Arcane Beam to Spoon"] = {
1216046,
},
["Goblin Hold Robot Toy and Talk [DNT]"] = {
1216052,
},
["Ve’nari voit le fragment d’âme"] = {
1216057,
},
["(DNT) General Credit"] = {
1216058,
},
["Tempête de plumes"] = {
1216059,
1216063,
1216087,
},
["Évènement répétable – Duos infâmes – Score – Après le combat"] = {
1216060,
},
["{DNT] Void Decal 01"] = {
1216061,
},
["Ensemble de classe de chasseur ou chasseuse Survie 11.1 (4 pièces)"] = {
1216064,
},
["(DNT) Override - Deploy Bot 01"] = {
1216072,
},
["Zone de flaque"] = {
1216073,
1216074,
1216077,
},
["Projectile de nourriture"] = {
1216078,
1219115,
},
["(DNT) Override - Deploy Bot 02"] = {
1216079,
},
["(DNT) Override - Deploy Bot 03"] = {
1216081,
},
["(DNT) Override - Deploy Bot 04"] = {
1216082,
},
["(DNT) Override - Deploy Bot 05"] = {
1216084,
},
["(DNT) Override - Deploy Bot 06"] = {
1216085,
},
["[DNT] Light Beam"] = {
1216086,
},
["Nettoyage fait"] = {
1216088,
},
["Seahorn Knockback Area [DNT]"] = {
1216090,
},
["File d’attente pour le Roi du chrome"] = {
1216094,
},
["Retour du Roi du chrome"] = {
1216095,
},
["Ornements du papillon perlescent"] = {
1216097,
},
["Chapeau à feux d’artifice"] = {
1216099,
1216102,
},
["Hobgoblin Incense hold [DNT]"] = {
1216100,
},
["Évènement répétable – Duos infâmes – Projecteur"] = {
1216101,
},
["WQ - Complex 04 - Uncollected Mana - Kill Credit to Player Only [DNT]"] = {
1216107,
},
["[DNT] Researcher Working"] = {
1216109,
},
["Ampoule particulièrement lumineuse"] = {
1216112,
},
["Écume de la fontaine"] = {
1216116,
},
["Skiffrider Missile Aura [DNT]"] = {
1216120,
},
["Cri désincarné"] = {
1216124,
1216126,
1226783,
},
["Cisaillement d’armure"] = {
1216132,
1216133,
},
["[UNUSED]Mana Collection"] = {
1216134,
},
["Lâcher de boule puante"] = {
1216136,
},
["Fureur duobsessionnelle"] = {
1216142,
1216143,
},
["Tir de barrage du cap de l’Ombre"] = {
1216145,
1216146,
},
["Idée particulièrement brillante"] = {
1216147,
},
["Ornements du papillon printanier"] = {
1216148,
},
["WQ - Complex 04 - Barrage Mana Forge 02a - Required Aura from Area Trigger [DNT]"] = {
1216149,
},
["Ornements du monarque de sang"] = {
1216150,
},
["Ornements du papillon de minuit"] = {
1216152,
},
["Esprit d’acier"] = {
1216153,
},
["Boisson légère"] = {
1216158,
},
["Hydratation optimale"] = {
1216159,
},
["Goblin hold Scroll [DNT]"] = {
1216160,
},
["Init"] = {
1216161,
},
["Placement d’un détonateur usagé"] = {
1216162,
},
["[DNT] Void Lightning Pool"] = {
1216163,
},
["Détonateur usagé"] = {
1216166,
},
["Force impressionnante"] = {
1216167,
},
["WQ - Complex 04 - Southeast Mana Forge - Explosion Bunny A [DNT]"] = {
1216168,
},
["Mâchoires venimeuses"] = {
1216170,
},
["WQ - Complex 04 - Southeast Mana Forge - Explosion Bunny B [DNT]"] = {
1216171,
},
["WQ - Complex 04 - Southeast Mana Forge - Explosion Bunny C [DNT]"] = {
1216173,
},
["WQ - Complex 04 - Southeast Mana Forge - Explosion Bunny D [DNT]"] = {
1216174,
},
["WQ - Complex 04 - Southeast Mana Forge - Explosion Bunny E [DNT]"] = {
1216175,
},
["[DNT]Brann Hat"] = {
1216181,
},
["Séquence victorieuse !"] = {
1216182,
1216552,
1216561,
1216813,
1216828,
1216859,
1216874,
1217003,
1217011,
1217078,
1217236,
1217897,
1218143,
1218439,
1218616,
1220706,
1224560,
},
["Dé durable"] = {
1216185,
},
["Incrémentation"] = {
1216195,
1246103,
1309596,
1309597,
},
["Vide suintant"] = {
1216203,
1219494,
1219567,
1225550,
1225551,
1225562,
1231754,
1231755,
},
["WQ - Complex 04 - Barrage Mana Forge 03  - Dummy to Mana Forge Bunny [DNT]"] = {
1216205,
},
["Hobgoblin Crystal Bucket Hold (Top Only) [DNT]"] = {
1216206,
},
["Écho de N’Zoth"] = {
1216207,
1216213,
1216214,
1216215,
1216217,
1216218,
1216219,
1216221,
1216222,
1216223,
1216224,
1216225,
1216226,
},
["Réserve dorée"] = {
1216211,
1221100,
},
["Malchanceux"] = {
1216216,
},
["[DNT]Generic Power Bar Color - Light Blue/Storm"] = {
1216220,
},
["[DNT]Generic Full Energy (45 sec)"] = {
1216227,
},
["Hobgoblin Crate02 Hold (Top Only) [DNT]"] = {
1216228,
},
["WQ - Complex 04 - Northeast Mana Forge - Explosion Bunny A [DNT]"] = {
1216232,
},
["Bouclier fracassant"] = {
1216233,
},
["Artéfacts pillés"] = {
1216235,
},
["WQ - Complex 04 - Northeast Mana Forge - Explosion Bunny B [DNT]"] = {
1216237,
},
["WQ - Complex 04 - Northeast Mana Forge - Explosion Bunny C [DNT]"] = {
1216238,
},
["Éclats fracassés"] = {
1216239,
1224342,
1224343,
1224375,
},
["WQ - Complex 04 - Northeast Mana Forge - Explosion Bunny D [DNT]"] = {
1216240,
},
["WQ - Complex 04 - Northeast Mana Forge - Explosion Bunny E [DNT]"] = {
1216241,
},
["WQ - Complex 04 - Northwest Mana Forge - Explosion Bunny A [DNT]"] = {
1216243,
},
["WQ - Complex 04 - Northwest Mana Forge - Explosion Bunny B [DNT]"] = {
1216245,
},
["WQ - Complex 04 - Northwest Mana Forge - Explosion Bunny C [DNT]"] = {
1216246,
},
["WQ - Complex 04 - Northwest Mana Forge - Explosion Bunny D [DNT]"] = {
1216247,
},
["WQ - Complex 04 - Northwest Mana Forge - Explosion Bunny E [DNT]"] = {
1216248,
},
["[DNT] Wastelander Smoke"] = {
1216249,
},
["[DNT] Nikki Despawn Timer"] = {
1216255,
},
["Rat Vial in Mouth [DNT]"] = {
1216257,
},
["Debug - Trait Test 1"] = {
1216268,
},
["Debug - Trait Test 2"] = {
1216270,
},
["Debug - Trait Test 3"] = {
1216271,
},
["Goblin KajaCola Hold, Sit medium [DNT]"] = {
1216281,
},
["Flottemant rose agaçant"] = {
1216285,
},
["Fortune de pillard"] = {
1216289,
},
["[DNT] Leave Area"] = {
1216295,
},
["Vide-gousset"] = {
1216300,
},
["Munitions à méga-sous-munitions"] = {
1216302,
1216306,
1216307,
1216310,
1216312,
1216313,
1216315,
},
["[DNT] Ping Goblin"] = {
1216304,
},
["Échantillons gratuits des Flots noirs"] = {
1216305,
},
["Glaive cramoisi"] = {
1216318,
1216502,
1216558,
1216918,
1229472,
1287453,
},
["Collation de ferraille"] = {
1216334,
},
["Tourelle à goudron"] = {
1216339,
1216344,
1216562,
},
["[DNT] Broker Hold Drink"] = {
1216392,
},
["Lumière et botanique"] = {
1216393,
1216394,
},
["Livre pudique"] = {
1216398,
},
["Score Bonus Area Trigger"] = {
1216403,
},
["Bonus de score"] = {
1216405,
},
["[UNUSED] Prototype Volunteer"] = {
1216407,
1216408,
1216409,
1216410,
},
["Déploiement de produit"] = {
1216411,
},
["Riding Pool Floaties + Drinking [DNT]"] = {
1216412,
},
["Rayon ardent"] = {
1216414,
1216415,
},
["Serpent-nuage déformé par les sha"] = {
1216422,
},
["Swimming + Cheering [DNT]"] = {
1216423,
},
["Roman d’amour torride non publié"] = {
1216424,
1216427,
},
["Swimming + Shouting [DNT]"] = {
1216426,
},
["Roman d’amour torride divulgâché !"] = {
1216428,
1216429,
},
["Tigre de monte déformé par les sha"] = {
1216430,
},
["Service à thé déformé par les sha"] = {
1216435,
},
["Furie sanguinaire éphémère"] = {
1216459,
},
["Taillade précise"] = {
1216462,
},
["[DNT] Torch - In Combat"] = {
1216477,
},
["Holding Takeout Box [DNT]"] = {
1216478,
},
["Matrice d’électrocution"] = {
1216491,
1216495,
1216524,
1217508,
1217766,
1217791,
1217793,
},
["Bave de limace"] = {
1216493,
},
["11.1 Delves - Goblin - NPCs Interact - Ad on Aura - Laugh and Beg (Hufton)"] = {
1216496,
},
["Tout droit dans la bourse !"] = {
1216498,
1219264,
},
["Champ de bombes"] = {
1216505,
1216515,
1216516,
1216619,
},
["Application de renfort d’armure chargé"] = {
1216517,
1216518,
1216519,
},
["Renfort d’armure chargé"] = {
1216520,
},
["[DNT] Cosmetic Hat"] = {
1216530,
},
["Faucon de feu royal flamboyant"] = {
1216542,
},
["Emblem Acquired [DNT]"] = {
1216543,
},
["<DNT> Summon Sand Elemental"] = {
1216545,
},
["<DNT> Summon Random (LQM)"] = {
1216546,
},
["<DNT> Summon Treasure"] = {
1216551,
1251912,
1260327,
},
["[DNT] KC: Larger Interact"] = {
1216553,
},
["[DNT] KC: Small Interact"] = {
1216554,
},
["Remboursement"] = {
1216556,
},
["Déplacement spatial"] = {
1216559,
},
["Pré-incantation de Croissance"] = {
1216560,
},
["Vivejoie"] = {
1216564,
},
["Bouchées doubles"] = {
1216565,
1216569,
},
["Réinitialisation de Sanguinaire"] = {
1216567,
},
["Réinitialisation de Coup déchaîné"] = {
1216568,
},
["Projectiles gangrenés"] = {
1216570,
1216571,
},
["Bombe voyage"] = {
1216574,
1216577,
1216870,
1218558,
},
["Gorilla Fan Cosmetic"] = {
1216575,
},
["[DNT]Generic Full Energy (35 sec)"] = {
1216588,
},
["Bosquet sacré"] = {
1216591,
},
["Courroux de Kezan"] = {
1216593,
},
["Vigueur de Kezan"] = {
1216594,
},
["Bourse"] = {
1216601,
},
["Toxine croque-rat"] = {
1216603,
1216604,
1216605,
1216606,
},
["Conditional AnimKit - Surrender [DNT]"] = {
1216616,
},
["Unité d’élimination de balances"] = {
1216623,
1216688,
1216690,
1219401,
},
["Boisson énergétique suspecte"] = {
1216625,
1216650,
},
["Aquarium du Gallagio"] = {
1216628,
1216629,
},
["Décontaminer"] = {
1216631,
},
["Jeu du coffre"] = {
1216632,
},
["Cap’taine Glouglou"] = {
1216634,
1219402,
},
["Près des poissons"] = {
1216635,
1216700,
},
["<DNT> Rendu de flèche"] = {
1216636,
},
["Tourbillon sanglant"] = {
1216637,
1216643,
1270805,
},
["Lance de Shahata"] = {
1216644,
1216645,
},
["Installation du camp"] = {
1216648,
1217504,
1217505,
1217506,
1278769,
},
["Polluants excessifs"] = {
1216652,
1216656,
1216662,
},
["Révélation des intrus"] = {
1216654,
1216659,
},
["Placer les caisses"] = {
1216664,
},
["Silence Potion (DNT)"] = {
1216665,
},
["Sieste avec les poissons"] = {
1216669,
},
["Or en main"] = {
1216671,
},
["Rayon du Vide géant"] = {
1216674,
1216679,
},
["Trigger Line [DNT]"] = {
1216689,
},
["[DNT] Summon Windhunter"] = {
1216695,
1218204,
1221434,
},
["Évènement répétable – Duos infâmes – Téléportation de Glubtok (50 % de points de vie)"] = {
1216704,
},
["Heroism Cannister (DNT)"] = {
1216711,
},
["Volt abyssal"] = {
1216712,
1216770,
1216772,
1216773,
1216774,
},
["Ping Ray (DNT)"] = {
1216713,
},
["[DNT] Party Zone Visual - White"] = {
1216715,
},
["Alerte de bouclier"] = {
1216717,
},
["Traverser la faille"] = {
1216723,
},
["Boîte de naphte"] = {
1216731,
1216738,
1216739,
1216740,
},
["[DNT] Oil Canister Soak Visual"] = {
1216736,
},
["Surprise de la boîte à butin de Landro"] = {
1216746,
},
["Chronomètre jetable"] = {
1216749,
},
["[DNT] Ping Locus"] = {
1216751,
},
["Canalisation : Lire le parchemin"] = {
1216754,
},
["Chronomètre jetable ÉNORME"] = {
1216761,
1238804,
},
["[DNT] Party Zone Visual - Rainbow"] = {
1216766,
},
["Lunettes de gélanaute"] = {
1216771,
1218483,
},
["[DNT] Devouring Host - Void Terror Cosmetic"] = {
1216777,
},
["Un nouveau coup de pinceau"] = {
1216778,
1216779,
1216780,
1216781,
1216782,
},
["Charge en avant"] = {
1216784,
1216790,
1216791,
1216792,
1216793,
},
["Voie du Disjoncteur"] = {
1216786,
},
["Porte du naphte"] = {
1216788,
},
["Aura rouge"] = {
1216796,
},
["Aura bleue"] = {
1216797,
},
["Aura violette"] = {
1216799,
},
["Aura !"] = {
1216800,
},
["Transporte une cargaison"] = {
1216801,
1223422,
1223430,
},
["Générateur de polarisation"] = {
1216802,
1216887,
1216893,
1217355,
1217357,
1217358,
},
["Transporte un écritoire"] = {
1216803,
},
["Voici la porte"] = {
1216806,
},
["[DNT] Battery Positive Charge Cosmetics"] = {
1216808,
},
["Heurt de giga-roquette"] = {
1216812,
},
["[DNT] Battery Negative Charge Cosmetics"] = {
1216814,
},
["Pulsar du Vide"] = {
1216815,
1216821,
1216853,
1216858,
1216943,
},
["Trait fongique"] = {
1216819,
1270461,
1300609,
},
["Mord !"] = {
1216823,
1253148,
},
["Contorsion du Sang"] = {
1216826,
1216833,
},
["Aura de laisse du dépôt"] = {
1216829,
},
["[DNT] Vexie Jump Charge"] = {
1216830,
1216835,
},
["Trépas acide"] = {
1216831,
1216834,
1216838,
1216842,
1216843,
},
["Le tout pour le tout !"] = {
1216837,
1216841,
},
["Tient une clé à molette"] = {
1216846,
},
["Fléchette de pistage"] = {
1216851,
},
["Rage chancelante"] = {
1216852,
},
["Flammes galvanisantes"] = {
1216860,
1266253,
},
["Maintain Summon - Narathe [DNT]"] = {
1216861,
1216862,
},
["Bombe d’applaudissements"] = {
1216867,
},
["Canalisation : Lire le livre"] = {
1216868,
},
["Canalisation : Invocation de rocher du Vide"] = {
1216869,
},
["Masque sans-visage des multitudes"] = {
1216877,
1216878,
1216880,
},
["Enrichissement"] = {
1216879,
},
["[DNT] PvP Override"] = {
1216883,
},
["Kaja’Cola Méga-Allégé"] = {
1216884,
},
["Deaths (DNT)"] = {
1216886,
},
["« Remodélisation »"] = {
1216894,
},
["Contrôle du Rêve - Suivi de réinitialisation"] = {
1216895,
},
["WQ - Complex 05 - Summon Assistant Engineer Om'vek [DNT]"] = {
1216897,
},
["Pause quotidienne – Sourcefer"] = {
1216902,
},
["[DNT] 11.2 K'aresh - Cosmetic - Broker - Carry 11ET_Ethereal_Storage_Crate01_Open"] = {
1216904,
},
["WQ - Complex 05 - Throw Random Tool [DNT]"] = {
1216908,
},
["Posi-polarisation"] = {
1216911,
1221001,
1223141,
},
["[DNT]Skardyn Spawn Cosmetic"] = {
1216912,
},
["Stagnation enflammée"] = {
1216913,
},
["Bourse bien remplie"] = {
1216914,
},
["[DNT]Voidstone Cosmetic Spawn"] = {
1216915,
},
["Résidus de naphte inquiétants"] = {
1216916,
1216921,
1216922,
},
["points de vie"] = {
1216920,
},
["Giga-amplification"] = {
1216923,
},
["Conversation Aura: Talk/Point/Question/Showoff(SHADOW) [DNT]"] = {
1216924,
},
["Showoff(Shadow)>Applaud [DNT]"] = {
1216925,
},
["Réinitialisation de spécialisation en forge de Khaz Algar"] = {
1216927,
},
["Dispersion de spores"] = {
1216929,
1216930,
1216959,
1216963,
1216974,
1258937,
1258938,
1258940,
},
["Add Decor 496 To Storage"] = {
1216931,
},
["Néga-polarisation"] = {
1216934,
1221002,
1223144,
},
["WQ - Complex 05 - Quest Item Loot Proc Aura [DNT]"] = {
1216935,
},
["Grande entrée du Père Foreur"] = {
1216937,
},
["Explosion fractale"] = {
1216941,
},
["Gangreflamme incendiaire"] = {
1216945,
1287627,
},
["Flammes infâmes"] = {
1216950,
},
["Mise en place du cristal"] = {
1216952,
},
["Orbes du Vide"] = {
1216964,
},
["Explosion de polarisation"] = {
1216965,
1216989,
},
["Lancer d’ombre"] = {
1216967,
1243942,
},
["[DNT] Amp Interact Toggle"] = {
1216969,
},
["Retour au travail !"] = {
1216970,
},
["Sommeil (plus gros Z)"] = {
1216972,
1224672,
},
["DNT - Edge Glow Visual"] = {
1216975,
},
["Puissance électrique (version déchet)"] = {
1216977,
},
["Dégâts récents de Blizzard"] = {
1216988,
},
["[DNT]Energize Earth"] = {
1216990,
},
["Révéler l’invisible"] = {
1216991,
1216994,
1216995,
},
["Channel: Shadow Hands + Party Face and Kneel [DNT]"] = {
1216992,
},
["Éclat d’âme k’areshi"] = {
1216999,
},
["0.x.x - Quest - Template - Item Loot Proc Aura (Copy Me) [DNT]"] = {
1217002,
},
["Channel: Shadow Hands + Party Face and Channel Omni [DNT]"] = {
1217008,
},
["Réinitialisation de spécialisation en alchimie de Khaz Algar"] = {
1217009,
},
["Marché de Xal’atath : pulsar"] = {
1217015,
1217019,
1272894,
},
["Réinitialisation de spécialisation en enchantement de Khaz Algar"] = {
1217020,
},
["Réinitialisation de spécialisation en ingénierie de Khaz Algar"] = {
1217022,
},
["Réinitialisation de spécialisation en herboristerie de Khaz Algar"] = {
1217023,
},
["Réinitialisation de spécialisation en calligraphie de Khaz Algar"] = {
1217024,
},
["Réinitialisation de spécialisation en joaillerie de Khaz Algar"] = {
1217025,
},
["Réinitialisation de spécialisation en travail du cuir de Khaz Algar"] = {
1217026,
},
["Réinitialisation de spécialisation en minage de Khaz Algar"] = {
1217027,
},
["Réinitialisation de spécialisation en dépeçage de Khaz Algar"] = {
1217028,
},
["Réinitialisation de spécialisation en couture de Khaz Algar"] = {
1217029,
},
["Ensemble de classe de prêtre ou prêtresse Discipline 11.1 (4 pièces)"] = {
1217031,
},
["Réinitialisation de spécialisation en forge de Midnight"] = {
1217033,
1306101,
},
["Réinitialisation de spécialisation en alchimie de Midnight"] = {
1217034,
1306100,
},
["Réinitialisation de spécialisation en enchantement de Midnight"] = {
1217035,
1306102,
},
["Réinitialisation de spécialisation en ingénierie de Midnight"] = {
1217036,
1292554,
1306103,
},
["Réinitialisation de spécialisation en herboristerie de Midnight"] = {
1217037,
1306104,
},
["Réinitialisation de spécialisation en calligraphie de Midnight"] = {
1217038,
1306105,
},
["Réinitialisation de spécialisation en joaillerie de Midnight"] = {
1217039,
1306106,
},
["Réinitialisation de spécialisation en travail du cuir de Midnight"] = {
1217040,
1306107,
},
["Réinitialisation de spécialisation en minage de Midnight"] = {
1217041,
1306108,
},
["Réinitialisation de spécialisation en dépeçage de Midnight"] = {
1217042,
1306109,
},
["Réinitialisation de spécialisation en couture de Midnight"] = {
1217043,
1306110,
},
["Réinitialisation de spécialisation en forge des îles aux Dragons"] = {
1217044,
},
["Réinitialisation de spécialisation en alchimie des îles aux Dragons"] = {
1217045,
},
["Réinitialisation de spécialisation en enchantement des îles aux Dragons"] = {
1217046,
},
["Réinitialisation de spécialisation en ingénierie des îles aux Dragons"] = {
1217047,
},
["Réinitialisation de spécialisation en herboristerie des îles aux Dragons"] = {
1217048,
},
["Réinitialisation de spécialisation en calligraphie des îles aux Dragons"] = {
1217049,
},
["Réinitialisation de spécialisation en joaillerie des îles aux Dragons"] = {
1217050,
},
["Réinitialisation de spécialisation en travail du cuir des îles aux Dragons"] = {
1217051,
},
["Réinitialisation de spécialisation en minage des îles aux Dragons"] = {
1217052,
},
["Réinitialisation de spécialisation en dépeçage des îles aux Dragons"] = {
1217053,
},
["Réinitialisation de spécialisation en couture des îles aux Dragons"] = {
1217054,
},
["Pulvéropied"] = {
1217083,
1217115,
1217231,
1219004,
1219005,
1219054,
1219055,
},
["Énergie éthérienne"] = {
1217091,
},
["Protection éthérienne"] = {
1217096,
1251553,
},
["Maléfice dévorant"] = {
1217097,
},
["Fauchage éthéré"] = {
1217101,
1223417,
1223419,
1251545,
},
["Avantage du sniper"] = {
1217102,
1217104,
},
["Reconstitution éthérée"] = {
1217103,
1223440,
1223446,
1251549,
},
["[PH] Drain Interact"] = {
1217106,
},
["Test Spell 2 [DNT]"] = {
1217121,
},
["Maintain Summon - Air Spirit [DNT]"] = {
1217133,
1217134,
},
["Chute venteuse"] = {
1217136,
},
["Pennon de légende adulé"] = {
1217166,
},
["Xal'atath Stay Awhile Heard [DNT]"] = {
1217168,
},
["Ethereal Trigger [DNT]"] = {
1217176,
},
["Add Decor 495 To Storage"] = {
1217177,
},
["Add Decor 497 To Storage"] = {
1217178,
},
["[DNT] Narathe - The Wastes - START PING"] = {
1217179,
},
["Récupérer une chaise robuste en bois"] = {
1217181,
},
["Area Limit [DNT]"] = {
1217183,
},
["[DNT]Underpin Player Entrance Conversation"] = {
1217187,
1217188,
},
["Donner un coup de pied à la canette"] = {
1217193,
1217218,
1217233,
1218137,
1218138,
1218139,
1218144,
1218145,
1218146,
1218147,
},
["[DNT]Underpin Death"] = {
1217194,
},
["[DNT] Courier Visual"] = {
1217198,
},
["Conduit du Néant"] = {
1217199,
},
["[DNT] RP Chat Bubble on Aethas"] = {
1217208,
},
["Rouleaux de printemps"] = {
1217209,
},
["[DNT] Domesticated"] = {
1217210,
},
["[DNT] Eat or Drink - Boar"] = {
1217211,
},
["Bao copieux"] = {
1217212,
},
["Crabe en sauce"] = {
1217213,
},
["Liste C.H.E.T.T."] = {
1217214,
1219071,
1219077,
1219079,
1219241,
1220582,
},
["Chapeau normal"] = {
1217215,
},
["Well Feasted NOT USED"] = {
1217219,
},
["Lasso de nécroraie : sort d’interaction"] = {
1217220,
},
["[DNT] Kicked"] = {
1217221,
1217234,
},
["Necroray Lasso: Area Trigger Dummy"] = {
1217222,
},
["Bon festin"] = {
1217224,
},
["11.1 Renown - Delves - Purchaseable Rare Delve Key - 2"] = {
1217225,
},
["11.1 Renown - Delves - Purchaseable Rare Delve Key - 1"] = {
1217226,
},
["Cosmetic - Loot Sparkles (Base, 0.5)"] = {
1217228,
},
["Déchiquetank cramoisi"] = {
1217235,
},
["[DNT] RP Chat Bubble on Khadgar"] = {
1217238,
},
["Ramassage du B.B.B.F.G. de Keeza"] = {
1217243,
},
["[DNT] Gun Visual"] = {
1217244,
},
["Le sort vous sourit !"] = {
1217245,
},
["B.B.B.F.G. de Keeza"] = {
1217246,
1217250,
1217253,
1217312,
1218380,
1218390,
},
["Poches vides"] = {
1217249,
},
["Verrouillage…"] = {
1217251,
},
["Bullies Deterred - Start Conversation [DNT]"] = {
1217256,
},
["Bullies Deterred - Start Conversation OR Ping Golem [DNT]"] = {
1217257,
},
["Graine de corruption"] = {
1217259,
1217262,
1217265,
},
["Foreuse en furie"] = {
1217261,
1220396,
},
["[DNT] Promoter RP Intro"] = {
1217263,
1217270,
},
["Crates Moved - Start Conversation [DNT]"] = {
1217267,
},
["Crates Moved - Start Conversation OR Ping Golem [DNT]"] = {
1217269,
},
["[DNT] Despawn Timer Reset"] = {
1217271,
},
["Children Slimed - Start Conversation [DNT]"] = {
1217272,
},
["Children Slimed - Start Conversation OR Ping Golem [DNT]"] = {
1217273,
},
["[DNT] Malfunctioning"] = {
1217274,
},
["Kill Credit: Delivery Goblin 4"] = {
1217276,
},
["Nikki Kill Credit Aura [DNT]"] = {
1217277,
},
["Plus d’une dans mon sac"] = {
1217290,
1217837,
},
["Crépitement à décalage"] = {
1217292,
1217293,
},
["[DNT] 8.0 Carry Sack New Anim"] = {
1217299,
},
["Orbe de phase"] = {
1217305,
},
["S.P.H.E.R.E."] = {
1217306,
},
["[DNT] Cosmetic Passenger"] = {
1217308,
},
["[DNT] Mirror Image Reverse Cast"] = {
1217309,
},
["[DNT] Ping Player Clone"] = {
1217310,
},
["Coup de pied aux tibias"] = {
1217311,
},
["[DNT] Ride Vehicle Seat 2"] = {
1217314,
},
["[DNT] Summon Passenger"] = {
1217315,
},
["[DNT] Zeppelin"] = {
1217317,
1217588,
1218164,
},
["[DNT] Cancel Auras + Despawn Summons"] = {
1217318,
},
["Set Element to see Random Hats (DNT)"] = {
1217323,
},
["Set Element to not see Random Hats (DNT)"] = {
1217324,
},
["Un petit selfie !"] = {
1217326,
},
["Cri envahissant"] = {
1217327,
1217330,
1217331,
1231850,
},
["Invocation d’Arator le Rédempteur"] = {
1217332,
1217334,
},
["Paint - Green [DNT]"] = {
1217338,
},
["Palefroi perdu de la foire folle"] = {
1217340,
},
["Destrier enjoué de Sombrelune"] = {
1217341,
},
["Destrier violet de Sombrelune"] = {
1217342,
},
["Destrier des neiges de Sombrelune"] = {
1217343,
},
["Vague maléfique"] = {
1217345,
1217384,
1224478,
1226465,
1263424,
1315369,
},
["Hobgoblin Paint Bucket Dripping Hold (Left Hand) [DNT]"] = {
1217346,
},
["[DNT] Phase Diving Cosmetic"] = {
1217347,
},
["[DNT] Phase Saboteur Cosmetic"] = {
1217349,
1237904,
},
["Choix du filtre"] = {
1217354,
},
["Numéro d’urgence des brutes de Minh"] = {
1217356,
1217829,
},
["Détonation explosive"] = {
1217359,
},
["Adorations vaines"] = {
1217361,
1217362,
1217368,
1217369,
},
["Bobine de protection des stocks"] = {
1217378,
1217379,
},
["[DNT] Amp Aura Cancel"] = {
1217385,
},
["Tracking Quest - Pandaren Heritage - Alliance [DNT]"] = {
1217416,
},
["Tracking Quest - Pandaren Heritage - Horde [DNT]"] = {
1217417,
},
["Appelez mon agent"] = {
1217418,
1217433,
},
["Invocation d’un esprit worgen"] = {
1217421,
},
["Invocation de l’esprit de Rethiltripe"] = {
1217422,
1217425,
1217440,
1217443,
},
["Invocation de l’esprit d’Odo l’Aveugle"] = {
1217423,
1217426,
1217442,
1217444,
},
["Appel de Jack la claque"] = {
1217427,
},
["Abattage de la meute"] = {
1217429,
1217430,
},
["Appel d’As dans la manche"] = {
1217431,
},
["Appel d’Yeux de serpent"] = {
1217432,
},
["Cœur sanguinaire"] = {
1217434,
},
["Appelez mon courtier"] = {
1217435,
1217449,
},
["Régurgitation toxique"] = {
1217436,
1217438,
1217439,
1227745,
1227748,
1244627,
1295653,
1302803,
1303992,
1304016,
1304022,
},
["Appelez ma mère"] = {
1217437,
1217452,
},
["Conversation: Shul'Ka Leaves [DNT]"] = {
1217448,
},
["Golden Ghost Visual"] = {
1217455,
1220632,
},
["Ordres de capitaine"] = {
1217461,
1217463,
},
["Rupture de l’espace-temps"] = {
1217462,
},
["Souvenirs d’Eitrigg"] = {
1217469,
1217486,
1217534,
},
["Waves Done Ping LW [DNT]"] = {
1217473,
},
["Téléportation depuis un souvenir d’Eitrigg"] = {
1217483,
},
["Splitch splatch"] = {
1217496,
},
["[DNT] Eat"] = {
1217498,
},
["[DNT]Rare Killed"] = {
1217499,
},
["[DNT] Ping Summon - Speed Boost"] = {
1217501,
},
["[DNT] Ping Speed Boost Bunny"] = {
1217503,
},
["Hobgoblin SludgeContainer01 Hold [DNT]"] = {
1217507,
},
["Appel rapide"] = {
1217510,
},
["Fusée festive"] = {
1217512,
1217561,
1223122,
1223123,
1230349,
},
["Fusée festructive"] = {
1217513,
1217514,
1223124,
1223126,
},
["Costume boueux forestier"] = {
1217517,
},
["[DNT] Trolltides Active"] = {
1217519,
},
["Eitrigg's Memories - Teleport"] = {
1217521,
},
["Despawn Lava Waves [DNT]"] = {
1217527,
},
["[DNT] Ping Sphere Target"] = {
1217529,
},
["[DNT] Summoned Orb Area Trigger Creation"] = {
1217531,
},
["[DNT] Death Cosmetic"] = {
1217532,
},
["Barbillons empoisonnés"] = {
1217535,
1217549,
},
["[DNT] Summoned Orb Area Trigger Special Action Button Controller"] = {
1217540,
},
["[DNT] Ground Slam"] = {
1217541,
1217550,
},
["[DNT] Ground Slam - Ping"] = {
1217542,
},
["Gavage gangrené"] = {
1217547,
},
["Convulsion des arcanes"] = {
1217556,
},
["Turalyon's Tale - Teleport"] = {
1217557,
},
["Survoltage !"] = {
1217564,
1217797,
1218233,
1220988,
},
["Activation de l’échantillon gratuit"] = {
1217568,
},
["Health Boost (DNT)"] = {
1217576,
},
["Spore Proc V2 (DNT)"] = {
1217577,
},
["[DNT] Dummy Ping - Apply Costume"] = {
1217580,
},
["[DNT] Venture Barrel"] = {
1217581,
},
["Grow V2 (DNT)"] = {
1217582,
},
["Influence sociale"] = {
1217583,
},
["Fable de Turalyon"] = {
1217585,
1217586,
1217599,
},
["Costume du papillon forestier"] = {
1217591,
},
["Costume de la floraison forestière"] = {
1217592,
},
["Costume des racines forestières"] = {
1217593,
},
["Vagues murmurantes"] = {
1217598,
1217600,
1223524,
},
["Plaie de Lothar"] = {
1217609,
1217620,
1217621,
},
["Lance du Vide surpuissante"] = {
1217611,
},
["[DNT] Mech Boss Stalker"] = {
1217612,
},
["Duos infâmes"] = {
1217613,
1240336,
},
["Rapidité de la raffinerie"] = {
1217614,
},
["Appel de traqueffroi supérieur"] = {
1217615,
},
["Faim démoniaque"] = {
1217617,
},
["Goblin hold Broom [DNT]"] = {
1217618,
1223688,
1223690,
},
["[DNT] Sweep"] = {
1217619,
},
["Résilience de Therazane"] = {
1217622,
},
["[DNT] Unmoored"] = {
1217624,
},
["Conversation scénique tribut JdR"] = {
1217628,
},
["[DNT] Gun Held"] = {
1217630,
},
["Évasion du faucon-dragon"] = {
1217631,
},
["Trait de frénésie"] = {
1217634,
},
["Évènement répétable – Duos infâmes – Animatronique – Engrenage attrapé"] = {
1217637,
},
["Intro de Shadowlands"] = {
1217640,
},
["Factions de Shadowlands"] = {
1217641,
},
["Intro de Dragonflight"] = {
1217642,
},
["Dragonflight : Amirdrasill planté"] = {
1217644,
},
["Dragonflight : Iridikron et le cœur obscur"] = {
1217645,
},
["Warlock Demonology 11.1 Class Set 4pc"] = {
1217647,
},
["Atomiseur de l’arcanomatrice"] = {
1217649,
1226331,
1231803,
1232268,
1235178,
1235822,
},
["Substance coagulante"] = {
1217658,
1217659,
1217660,
},
["Paf paf et paf !"] = {
1217665,
},
["Transformation en raptor élémentaire de feu"] = {
1217668,
},
["Transformation en raptor élémentaire de givre"] = {
1217669,
},
["Transformation en raptor élémentaire de foudre"] = {
1217670,
},
["Hobgoblin KajaCola Hold, Sit Ground [DNT]"] = {
1217671,
},
["Éclaboussure du Vide"] = {
1217673,
},
["Coup aux tripes"] = {
1217675,
},
["Plein de poignards"] = {
1217676,
},
["Blessure superficielle"] = {
1217677,
},
["Add Decor 378 To Storage"] = {
1217678,
},
["TEMP BLOCKOUT PHASE AURA - npcs at amani pass end [DNT]"] = {
1217681,
},
["Rejet roulant"] = {
1217685,
},
["[DNT] Snowball Orb Transform - Broker"] = {
1217690,
},
["Placer la bougie enchantée"] = {
1217691,
},
["Porte des bougies"] = {
1217692,
},
["Tabassage"] = {
1217695,
},
["[DNT] Hazard Missile"] = {
1217697,
},
["Poignardage"] = {
1217698,
},
["[DNT] Hazard Periodic Aura"] = {
1217700,
},
["[DNT] Transmitter"] = {
1217701,
},
["Repeatable Event - Dastardly Duos - Score Placard - Area Trigger"] = {
1217702,
},
["[DNT] Hazard Impact"] = {
1217703,
},
["[DNT] Push Loot from Orb"] = {
1217706,
},
["Ramasser le lot de bougies"] = {
1217708,
},
["[DNT] Harandir Ghost Effect"] = {
1217709,
1235544,
1235550,
},
["Demolition Dome - Summoned Public Client Scene Crowd [DNT]"] = {
1217710,
},
["[DNT] Malfuncitoning Equipment Cosmetic"] = {
1217712,
},
["[DNT] Transmitter Communication"] = {
1217713,
1217716,
},
["[DNT] Worm Idle"] = {
1217714,
},
["[DNT] Bio Worm Spawm Spell"] = {
1217717,
},
["[DNT] Bio Worm Idle Missile"] = {
1217718,
},
["Canardage"] = {
1217721,
},
["Coup piégé"] = {
1217723,
},
["[DNT] Water Cannon"] = {
1217726,
1217800,
},
["Découpe une tarte"] = {
1217730,
},
["Rafale de feu démoniaque"] = {
1217731,
},
["Fauconzooka"] = {
1217732,
},
["Tarte"] = {
1217734,
},
["RP Skip Credit [DNT]"] = {
1217736,
},
["[DNT] Boss to Clip Beam Aura"] = {
1217737,
},
["[DNT] Cosmetic Arcane Lightning FX"] = {
1217738,
},
["[DNT] Prelaunch 01 Rift Event"] = {
1217741,
},
["[DNT] Clip Active Visual"] = {
1217742,
},
["Traînée fongique"] = {
1217744,
1217745,
},
["Tient un objet"] = {
1217747,
},
["Hold Burger [DNT]"] = {
1217749,
1217764,
},
["(DNT) Knockback"] = {
1217754,
1233430,
1291830,
},
["Naissance de goule"] = {
1217759,
},
["Le G-néral"] = {
1217760,
},
["[DNT] Arcane Glow"] = {
1217761,
},
["Temp Candle aura (DNT)"] = {
1217767,
},
["Cosmetic - SitChairHigh (Lower Body Anim Kit) - Breakable [DNT]"] = {
1217768,
},
["Jackpot !"] = {
1217769,
1217798,
1218033,
1218612,
1219034,
},
["Vitesse modifiée : -5 % à 5 %"] = {
1217770,
},
["{DNT} Arcaneform"] = {
1217777,
},
["[DNT] Cosmetic Death Nova"] = {
1217782,
},
["Trigger Circle [DNT]"] = {
1217785,
1248691,
1249496,
1249497,
1249498,
1281548,
},
["Chasse à l’homme"] = {
1217788,
},
["Invocation d’une scorie en fusion"] = {
1217804,
1217805,
1217806,
},
["Transport de totems"] = {
1217807,
},
["Placer le totem d’air"] = {
1217815,
},
["Mâchoires ardentes"] = {
1217817,
1217819,
1217821,
},
["Bullies Deterred - Talked to Bully Conversation [DNT]"] = {
1217818,
},
["Déploiement de sbires"] = {
1217823,
},
["Cancel Convo 1 [DNT]"] = {
1217825,
},
["Cancel Convo 2 [DNT]"] = {
1217826,
},
["Cancel Convo 3 [DNT]"] = {
1217827,
},
["Cancel Convo 4 [DNT]"] = {
1217828,
},
["[DNT]Generic Power Bar Color - Blueish Black/Void"] = {
1217834,
},
["Eject!"] = {
1217836,
},
["[DNT] Patron Rename Spell"] = {
1217838,
},
["Ensemble : modèle"] = {
1217839,
},
["[DNT] Ground Slam - Force Summoner Cast"] = {
1217840,
},
["Création de pièces"] = {
1217841,
1217861,
},
["Rain [DNT]"] = {
1217845,
},
["[DNT] Bike Controller"] = {
1217849,
1217851,
},
["[DNT] News Hawker"] = {
1217850,
},
["[DNT] Clear Voltage"] = {
1217865,
},
["[DNT] Lost Tourist Helped"] = {
1217867,
},
["[DNT] Maintain Advert - I'm Lost"] = {
1217870,
},
["Mauvais présages"] = {
1217882,
1217902,
},
["[DNT] Void Crystal"] = {
1217886,
},
["[DNT] KC: Flying Target"] = {
1217887,
},
["Supplément expérimental CARBURO-Gobelin"] = {
1217891,
1218267,
1218268,
1218269,
1218270,
1218272,
},
["Récupérer un tapis circulaire de laine"] = {
1217904,
},
["Évènement répétable – Duos infâmes – Bonus – Bombe d’applaudissements Interaction"] = {
1217908,
},
["Add Decor 520 To Storage"] = {
1217909,
},
["[NOT USED] Open Mysterious Satchel"] = {
1217910,
},
["Ouvrir la sacoche mystérieuse"] = {
1217911,
1219030,
},
["[DNT] Ground Flyer Spawn Spell"] = {
1217912,
},
["Brûlure sombre"] = {
1217913,
1217915,
},
["[DNT] Flyer Spawn Spell"] = {
1217914,
},
["Récupération de la contrebande"] = {
1217916,
},
["Grande toile"] = {
1217917,
1217919,
1217920,
1217921,
1217922,
},
["Statistiques sur les scores"] = {
1217924,
},
["Tâche terminée !"] = {
1217931,
1217935,
1217944,
1217945,
1217946,
1217947,
1217955,
1219246,
1219249,
1219252,
1219256,
1219258,
1219262,
},
["Puntable Toy Area Trigger Aura [DNT]"] = {
1217934,
},
["Libération de démon"] = {
1217937,
},
["Marche-vie"] = {
1217941,
},
["Lean [DNT]"] = {
1217957,
},
["Pistolet chargé"] = {
1217960,
1217963,
1217983,
},
["Pistolet camouflé"] = {
1217961,
},
["Coureur libre halo-de-brume"] = {
1217965,
},
["Look Here Visual [DNT]"] = {
1217967,
},
["Explosion fatale"] = {
1217975,
},
["Slime Pool [DNT]"] = {
1217976,
},
["Rage motorisée !"] = {
1217985,
},
["[DNT] Conditional CTR Aura"] = {
1217986,
},
["Cartouches combinées"] = {
1217987,
},
["Bonne pioche !"] = {
1217990,
1218114,
1218115,
1218163,
1218553,
1218601,
1219012,
1226058,
},
["Lancer de cargaison"] = {
1217991,
},
["Papillon perlescent"] = {
1217994,
},
["Impulsion de lumière"] = {
1217996,
},
["12.1 Drew Test"] = {
1217997,
},
["Goblin - Wearing Chef Hat [DNT]"] = {
1218000,
},
["Mutagène puissant"] = {
1218003,
1218004,
},
["Détecteur d’hérétiques"] = {
1218005,
},
["[DNT] Void Cosmetic"] = {
1218006,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
