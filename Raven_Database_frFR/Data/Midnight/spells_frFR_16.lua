local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "frFR" then return end

local spells = {
["Contenant à combustion de créature"] = {
382330,
386690,
386691,
386768,
386771,
386776,
386790,
386792,
386835,
386836,
386837,
386838,
},
["C.O.U.A.C."] = {
382331,
386273,
386279,
386313,
386315,
},
["Grenade de distorsion collante"] = {
382333,
384534,
384535,
384536,
384537,
384607,
384608,
386551,
},
["Bricolage : tourelle d’alarme"] = {
382334,
},
["Fusée d’artifice verte"] = {
382335,
383731,
},
["A.I.D.E."] = {
382336,
},
["Atelier de bricolage portable"] = {
382337,
384908,
},
["Paillasse d’alchimie portable"] = {
382338,
384907,
},
["Sacoche de minerai sans fond de tourbebourbe"] = {
382339,
},
["Ciseaux de couture à ressort en khaz’gorite"] = {
382340,
},
["Casque de havage en khaz’gorite"] = {
382341,
},
["Pinces de lapidaire en khaz’gorite"] = {
382342,
},
["Déplaceur gravitationnel"] = {
382343,
384495,
384496,
384501,
384515,
384516,
384518,
384519,
},
["Bricolage : circuit conducteur"] = {
382344,
},
["Fusibles de sécurité divers"] = {
382345,
},
["Fils reliés aléatoirement"] = {
382346,
},
["Trait de flétrissement"] = {
382347,
382410,
382412,
},
["Suralimenteur surchargé"] = {
382348,
},
["Unité de prévention des défaillances critiques"] = {
382349,
384341,
},
["Interrupteur de sûreté calibré"] = {
382350,
},
["Chargeur de fléchettes curatives"] = {
382351,
385347,
415446,
},
["Bouton « J’ai gagné » Mod. 10"] = {
382353,
384068,
384071,
},
["Caisse au cliquetis suspect"] = {
382354,
},
["Contenant à combustion de créature EV-Lan"] = {
382355,
386839,
386840,
386841,
386842,
386843,
386844,
},
["Déplaceur gravitationnel EV-Lan"] = {
382356,
386582,
386584,
386585,
386587,
386588,
386589,
},
["Charge de déconstruction primordiale EV-Lan"] = {
382357,
386521,
386523,
},
["Caisse étrangement silencieuse"] = {
382358,
},
["Bricolage : supercycl-o-tron"] = {
382359,
},
["Rouage tranchant"] = {
382361,
},
["Rouage cliquetant rapidement"] = {
382362,
},
["Rouage soigneusement réglé"] = {
382363,
},
["Rouage tous usages"] = {
382364,
},
["Roquettes parfaitement sûres"] = {
382365,
386243,
386245,
386246,
},
["Pile d’aiguilles infinie"] = {
382366,
386252,
386254,
386255,
386322,
386324,
386364,
386365,
386366,
386367,
},
["Générateur de trou de wyrm : îles aux Dragons"] = {
382367,
},
["Émetteur de précipitations centralisées"] = {
382368,
},
["Émulateur environnemental"] = {
382369,
},
["Lunettes à glousser"] = {
382370,
384585,
},
["Fouille de déchets"] = {
382374,
},
["Poignée de boulons en sérévite"] = {
382375,
},
["Torsade de ressort foudroyante"] = {
382376,
},
["Poudre d’explosion semperardente"] = {
382377,
},
["Rouages huilés"] = {
382378,
},
["Condensateur à décharge"] = {
382379,
},
["Châssis de machine renforcé"] = {
382380,
},
["Binocles de qualité garantie"] = {
382383,
},
["Lunettes de voyage"] = {
382384,
},
["Myoptiques pénétrantes"] = {
382385,
},
["Bésicles stabilisées de factionnaire"] = {
382386,
},
["P.A.N. x2"] = {
382387,
},
["Lentilles oculaires légères"] = {
382388,
},
["Projecteurs de vision périphérique"] = {
382389,
},
["Optiques oscillantes d’exploration"] = {
382390,
},
["Jumelles de campagne"] = {
382391,
},
["Casque de havage en draconium"] = {
382392,
},
["Sacoche de minerai sans fond de carcan-de-pierre"] = {
382393,
},
["Canne à pêche en draconium"] = {
382394,
},
["Pinces de lapidaire en draconium"] = {
382395,
},
["Ciseaux de couture à ressort en draconium"] = {
382396,
},
["Samophlange avec boîtier en draconium"] = {
382397,
},
["Amplificateur cérébral en draconium"] = {
382398,
},
["Samophlange avec boîtier en khaz’gorite"] = {
382399,
},
["Amplificateur cérébral en khaz’gorite"] = {
382400,
},
["Bricolage : déplaceur planaire"] = {
382401,
},
["Kaléidoscope gyroscopique"] = {
382402,
385765,
385860,
385885,
385886,
385891,
385892,
},
["Fusée d’artifice bleue"] = {
382403,
383728,
},
["Fusée d’artifice rouge"] = {
382404,
383730,
},
["Pisto-bottes draconiques"] = {
382405,
},
["Museleur neural Mod. III"] = {
382407,
384129,
},
["Recalibrateur atomique"] = {
382408,
384911,
},
["Conversation Aura: Talk/Point/Roarr [DNT]"] = {
382409,
},
["Froid éveillé"] = {
382414,
384694,
385811,
},
["Danse revigorante"] = {
382415,
384613,
384615,
384624,
384682,
384684,
},
["Black Dragon Ghost Cosmetic [DNT]"] = {
382420,
},
["Éclair de tempête malveillante"] = {
382426,
},
["Grand banquet des Kalu’aks"] = {
382427,
},
["Rancœur"] = {
382428,
388550,
},
["Harpon rubis"] = {
382429,
},
["Sanctification"] = {
382430,
382492,
424616,
424622,
432977,
433671,
},
["[DND] Tool Visual"] = {
382432,
},
["Totem putrechant"] = {
382435,
},
["Porcupine Hide Emote [DNT]"] = {
382438,
},
["[DNT] Fire Prof Gear Conversation"] = {
382439,
},
["Putrechant"] = {
382444,
382448,
},
["[DNT] Launch Boulder"] = {
382451,
},
["Bocal de gelée excédentaire"] = {
382452,
383129,
},
["[DNT] Warn Flyer"] = {
382453,
},
["Frappe d’interruption"] = {
382454,
1320361,
},
["Brasier fumant"] = {
382455,
},
["[DNT] Tuskarr Kite Master"] = {
382456,
},
["[DNT] Olias Finish Ritual"] = {
382457,
},
["Répercussions résonnantes"] = {
382458,
},
["[DNT] Hit by Rock"] = {
382464,
},
["Alimentation de l’outil"] = {
382465,
},
["Communion avec les îles"] = {
382466,
},
["[DNT] Summon Spark"] = {
382467,
},
["[DNT] Spark Maintain"] = {
382468,
},
["[DNT] Investigate Spark"] = {
382469,
},
["Mouton en fuite"] = {
382470,
383566,
},
["Axebeak Holding Fruit [DNT]"] = {
382472,
},
["[DNT] Luna Periodic Test"] = {
382473,
},
["Afflux de putréfaction"] = {
382474,
},
["10.0 Quest - Plains - Toy - Rock of Appreciation - Summon - Feast of Appreciation - Feast"] = {
382475,
},
["Grignotage"] = {
382477,
},
["Glace solide"] = {
382481,
},
["Flux vivant"] = {
382482,
},
["[DNT] Cancel Follow"] = {
382485,
382491,
},
["[DNT] Pandaren Kite Master"] = {
382486,
},
["Cosmetic: Wind Vortex [DNT]"] = {
382487,
385937,
},
["Tome d’Antonidas"] = {
382490,
},
["Tome de Rhonin"] = {
382493,
},
["Channel: Earth to Multiple Targets [DNT]"] = {
382494,
},
["Cosmetic: Earth State [DNT]"] = {
382495,
},
["Satiété"] = {
382496,
427010,
427437,
1235079,
1239149,
},
["Détecteur d’anomalies modèle I"] = {
382498,
382499,
},
["Target Objects [DNT]"] = {
382500,
},
["Contournement de mécanisme"] = {
382501,
382502,
},
["Breuvage sombre"] = {
382504,
},
["Toddy's Torch [DNT]"] = {
382510,
},
["Coups de grâce ombreux"] = {
382511,
},
["Découverte des faiblesses améliorée"] = {
382512,
},
["Plus une trace"] = {
382513,
},
["[DNT] Scaps Pot Stuck on Head"] = {
382531,
},
["Vehicle Defense (DNT)"] = {
382534,
382535,
382635,
382637,
},
["[DNT] Ooze Explosion"] = {
382540,
},
["Yes to Picking Up Kit [DNT]"] = {
382543,
},
["Primalist Death [DNT]"] = {
382544,
421410,
},
["Canalisation de Tharohn vers la console"] = {
382546,
},
["Outil alimenté"] = {
382547,
},
["[DNT] Charged Focus"] = {
382548,
},
["Douleur et récompense"] = {
382549,
382551,
},
["Ronde des saisons"] = {
382550,
},
["Écorcefer amélioré"] = {
382552,
},
["Tempête de rage"] = {
382555,
382556,
},
["Pacification temporaire"] = {
382557,
},
["Egg Wagon Post Summon Ping [DNT]"] = {
382560,
},
["Barrière de glace massive"] = {
382561,
},
["Sad Kits [DNT]"] = {
382562,
},
["[DNT] Thomas New Bottle Cleanup"] = {
382568,
},
["Réduplication"] = {
382569,
},
["Tempête d’insectes"] = {
382570,
382572,
},
["Dédain de Tyr"] = {
382576,
},
["Photo Spot Visual 1 [DNT]"] = {
382594,
},
["Tir fulgurant"] = {
382598,
382617,
384287,
},
["Photo Spot Visual 2 [DNT]"] = {
382599,
},
["Photo Spot Visual 3 [DNT]"] = {
382600,
},
["Summons Wind Eagles (DNT)"] = {
382603,
},
["Toucher des esprits"] = {
382605,
},
["Arcane Explosion - Rannan"] = {
382606,
},
["Camera Use Silence [DNT]"] = {
382608,
},
["[DNT] Conversation Ping"] = {
382610,
393409,
422472,
427571,
448289,
465441,
},
["Channel: Sleep Zzz (With Aggro Change) - Breath (Scale 2, Up 1)"] = {
382619,
},
["[DNT] Ping Boat 1"] = {
382626,
},
["Afflux de puissance"] = {
382628,
385026,
394875,
},
["[DNT] Dropping Bronze Crystal"] = {
382629,
},
["Start Flowers Conversation [DNT]"] = {
382631,
},
["Start Seeds Conversation [DNT]"] = {
382633,
},
["Start Fruit Conversation [DNT]"] = {
382636,
},
["[DNT] Chance to Start Conversation"] = {
382641,
},
["Kill Credit: Deaddrop Dropped [DNT]"] = {
382643,
},
["Summon Spheres (DNT)"] = {
382651,
},
["Tempête concentrique"] = {
382656,
382658,
},
["Cosmetic - Bear Swipe (DNT)"] = {
382659,
},
["Channel: Hold Dragon Tablet (+Broom) [DNT]"] = {
382660,
},
["Channel: Control Magical Tools (Arcane) [DNT]"] = {
382661,
},
["[DNT] Spark Transition"] = {
382664,
},
["Lightning Beam (DNT)"] = {
382665,
},
["Arcane Beam (DNT)"] = {
382666,
},
["Projectile de Raszageth"] = {
382668,
},
["Raszageth Ping (DNT)"] = {
382669,
},
["Storm Sphere (DNT)"] = {
382672,
382675,
},
["Explosion tempétueuse"] = {
382673,
},
["Storm Target Ping (DNT)"] = {
382674,
},
["Invocation d’un Dragonnet rubis"] = {
382680,
382681,
},
["[DNT] Tuskarr kid wearing gnoll backpack"] = {
382689,
},
["[DNT] Trainee Spawn RP"] = {
382690,
},
["Set Health 33%, Stop Regen - Self [DNT]"] = {
382691,
1224455,
},
["[DNT] Gnoll Kid Wear Glasses"] = {
382693,
},
["Heurt de rempart"] = {
382696,
},
["World RP Complete"] = {
382697,
382698,
},
["End of RTC: Raszageth [DNT]"] = {
382699,
},
["World RP Restriction Aura"] = {
382703,
},
["Soin des écailles"] = {
382704,
},
["World RP Cancel Aura"] = {
382706,
},
["Défense volcanique"] = {
382708,
430029,
397010,
425030,
430031,
},
["Suite : en cours de recharge"] = {
382716,
},
["10.0 Summon Invisible Waypoint on Self"] = {
382718,
},
["Dégâts fumants"] = {
382719,
},
["[DNT] Call for help"] = {
382722,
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
["Céphalée due au froid !"] = {
382730,
},
["Énergie du fruit du Dragon"] = {
382733,
392721,
},
["Garde aérienne"] = {
382734,
},
["En compagnie de Zorig"] = {
382736,
386822,
},
["Réflexes défensifs"] = {
382741,
},
["Pris par surprise"] = {
382742,
385907,
430035,
},
["[DNT] Start Conversation 2"] = {
382743,
},
["[DNT] Chance to Start Conversation 2"] = {
382744,
},
["DNT Sanity Check Voracious Hunger"] = {
382745,
},
["Main gauche améliorée"] = {
382746,
},
["Fouet gluant"] = {
382749,
},
["Dépendance au mana"] = {
382750,
},
["[DNT] Anti-Air in Range"] = {
382751,
401267,
},
["Recharge de Suite de Sombrelune : Générale"] = {
382752,
},
["Dans la ligne de mire"] = {
382753,
},
["Temporal Attunement [DNT]"] = {
382754,
382770,
},
["Invocation de Zorig"] = {
382757,
},
["Conversation Aura: Talk Only [DNT]"] = {
382759,
},
["Conversation Amongst Everyone!"] = {
382760,
},
["Force accablante"] = {
382764,
451024,
452225,
452333,
},
["Tuer et parler !"] = {
382769,
},
["Amour mortel !"] = {
382771,
},
["[DNT] Door Beam - 1 - Area Trigger"] = {
382772,
},
["[DNT] Door Beam - 2 - UI Override Button"] = {
382773,
},
["[DNT] Anti-Air Marker"] = {
382774,
},
["Create Fabric Scrap Conversation 1 [DNT]"] = {
382775,
},
["Brume protectrice"] = {
382777,
412972,
},
["Cri brûlant"] = {
382778,
383060,
},
["Create Conversation [DNT]"] = {
382779,
383968,
409806,
410062,
410064,
410187,
467309,
467310,
1270647,
1306926,
},
["[DNT] Cancel Zorig Summons"] = {
382781,
},
["Transform: Visage -> Dragon (Red) [DNT]"] = {
382784,
382785,
},
["Griffes de putréfaction"] = {
382787,
},
["Contrôle éveillé"] = {
382788,
},
["Inondez-les d’amour !"] = {
382789,
},
["Canalisation de soigneur ou soigneuse arcanique"] = {
382793,
},
["Équipage sans repos"] = {
382794,
394801,
},
["Scene: Dragons Arrival [DNT]"] = {
382797,
},
["Contagion flétrissante"] = {
382798,
382802,
382808,
383087,
},
["Bouclier cumulatif"] = {
382800,
},
["Attaque du cœur"] = {
382803,
},
["Signal Flare (Red Dragon) [DNT]"] = {
382804,
},
["Event Test [DNT]"] = {
382807,
},
["Kill Credit: Flare [DNT]"] = {
382809,
},
["Kill Credit: Arrival [DNT]"] = {
382810,
},
["Rejeton tremble-toile"] = {
382811,
},
["Wrathion & Ebyssian 01"] = {
382815,
},
["Wrathion & Ebyssian 02"] = {
382816,
},
["Vent fouetteur"] = {
382817,
},
["Summon Lillistrazsa [DNT]"] = {
382818,
382819,
},
["Bénédiction du vent"] = {
382821,
},
["Vélocité temporelle"] = {
382824,
382826,
384360,
},
["Conduit du bastion de Tyr"] = {
382825,
},
["Escorter Couac"] = {
382828,
},
["Épuration des arcanes"] = {
382829,
},
["Summon Lunker (BIGGER Lava)"] = {
382831,
},
["Cosmetic - Breath Bubbles (Bigger)"] = {
382834,
},
["As de feu"] = {
382835,
},
["Brutalisation"] = {
382836,
429277,
1300243,
1300244,
},
["Deux de feu"] = {
382837,
},
["Trois de feu"] = {
382838,
},
["Quatre de feu"] = {
382839,
},
["Cinq de feu"] = {
382840,
},
["Six de feu"] = {
382841,
},
["Sept de feu"] = {
382842,
},
["Huit de feu"] = {
382843,
},
["As de givre"] = {
382844,
},
["Deux de givre"] = {
382845,
},
["Trois de givre"] = {
382846,
},
["Quatre de givre"] = {
382847,
},
["Cinq de givre"] = {
382848,
},
["Six de givre"] = {
382849,
},
["Sept de givre"] = {
382850,
},
["Huit de givre"] = {
382851,
},
["As de terre"] = {
382852,
},
["Deux de terre"] = {
382853,
},
["Trois de terre"] = {
382854,
},
["Quatre de terre"] = {
382855,
},
["Cinq de terre"] = {
382856,
},
["Six de terre"] = {
382857,
},
["Sept de terre"] = {
382858,
},
["Huit de terre"] = {
382859,
},
["As d’air"] = {
382860,
},
["Deux d’air"] = {
382861,
},
["Trois d’air"] = {
382862,
},
["Quatre d’air"] = {
382863,
},
["Cinq d’air"] = {
382864,
},
["Six d’air"] = {
382865,
},
["Sept d’air"] = {
382866,
},
["Huit d’air"] = {
382867,
},
["Scinde-terre"] = {
382868,
382870,
384960,
385193,
385339,
388095,
392115,
395904,
1217562,
1217563,
1217584,
1217603,
1299145,
},
["Cannon Sphere (DNT)"] = {
382869,
},
["Canon arcanique"] = {
382871,
},
["Unlock Chest Object [DNT]"] = {
382873,
398607,
405385,
},
["[DNT] Generic Pick a Spell by Random Luck"] = {
382874,
},
["Set Health 5%, Stop Regen - Self [DNT]"] = {
382875,
},
["Part de gâteau"] = {
382882,
},
["Siphon de putréfaction"] = {
382883,
382887,
},
["Contentement !"] = {
382885,
},
["Putréfaction siphonnée"] = {
382891,
},
["Transform: Dragon -> Visage (Red) [DNT]"] = {
382892,
382893,
},
["Spécialisation Arme à une main"] = {
382895,
},
["Spécialisation Arme à deux mains"] = {
382896,
},
["Transform: Visage -> Dragon (Blue) [DNT]"] = {
382898,
382901,
},
["Steria Knock Down [DNT]"] = {
382899,
},
["Spécialisation Ambidextrie"] = {
382900,
},
["[DNT] Start Conversation 3"] = {
382902,
},
["[DNT] Chance to Start Conversation 3"] = {
382903,
},
["Transform: Visage -> Dragon (Black) [DNT]"] = {
382905,
382917,
},
["Water Elemental Visual [DNT]"] = {
382906,
},
["[DNT] Kill Credit - Sundered Flame Clue Found"] = {
382907,
},
["Construction de structure"] = {
382911,
},
["Boîte de cartes écailles-de-bronze"] = {
382913,
},
["Defense Cleanup (DNT)"] = {
382914,
},
["Q70041 Abandoned (DNT)"] = {
382915,
},
["Transform: Visage -> Dragon (Green) [DNT]"] = {
382918,
382919,
},
["Transform: Visage -> Dragon (Bronze) [DNT]"] = {
382920,
382921,
},
["Aura de restriction"] = {
382922,
385758,
},
["Transform: Visage -> Dragon (Generic) [DNT]"] = {
382923,
382924,
},
["Transform: Dragon -> Visage (Blue) [DNT]"] = {
382926,
382927,
},
["Transform: Dragon -> Visage (Black) [DNT]"] = {
382928,
382929,
406061,
406062,
},
["Transform: Dragon -> Visage (Green) [DNT]"] = {
382930,
382931,
},
["Transform: Dragon -> Visage (Bronze) [DNT]"] = {
382933,
382934,
},
["Set Health 50%, Stop Regen - Self [DNT]"] = {
382935,
},
["Transform: Dragon -> Visage (Generic) [DNT]"] = {
382936,
382937,
},
["Enseignements adaptatifs"] = {
382938,
},
["Plaques renforcées"] = {
382939,
},
["[DNT] Follow Me"] = {
382942,
},
["Habileté consommée"] = {
382944,
383295,
389308,
},
["Manger de la soupe"] = {
382945,
388735,
412688,
412715,
424589,
1277452,
},
["Frappes féroces"] = {
382946,
392778,
},
["Défense ancestrale"] = {
382947,
},
["Défi perforant"] = {
382948,
},
["[DNT] Sound - Force Anim Fidget Test"] = {
382951,
},
["Kill Credit: Majordomo [DNT]"] = {
382952,
},
["Conversation Aura: Talk/Point [DNT]"] = {
382955,
},
["Suite de Sombrelune : Inferno"] = {
382957,
},
["Dragonflight Darkmoon Deck Shuffler (DNT)"] = {
382958,
},
["Fishing KID"] = {
382962,
},
["Test Spell - Trigger"] = {
382964,
},
["Prospection de Kul Tiras et de Zandalar"] = {
382973,
},
["Prospection de la Légion"] = {
382975,
},
["Prospection de Pandarie"] = {
382977,
},
["Prospection du Cataclysme"] = {
382978,
},
["Prospection du Norfendre"] = {
382979,
},
["Prospection de l’Outreterre"] = {
382980,
},
["Mouture des îles aux Dragons"] = {
382981,
},
["Mouture de l’Ombreterre"] = {
382982,
},
["Channel: Earth Pool + Throw Gems [DNT]"] = {
382983,
},
["Mouture de Kul Tiras et Zandalar"] = {
382984,
},
["Mouture de la Légion"] = {
382986,
},
["Mouture de Draenor"] = {
382987,
},
["Mouture de Pandarie"] = {
382988,
},
["Mouture de Cataclysme"] = {
382989,
},
["Mouture du Norfendre"] = {
382990,
},
["Mouture de l’Outreterre"] = {
382991,
},
["Channel: Earth Pool + Throw Gems - Missile [DNT]"] = {
382992,
},
["Mouture classique"] = {
382994,
},
["Prospection classique"] = {
382995,
},
["Exclusion Aura [dnt]"] = {
382999,
383000,
383001,
},
["Exclusion Aura Cancel [dnt]"] = {
383002,
383003,
383004,
},
["Chrono-boucle"] = {
383005,
},
["Kill Credit: Infirmary Firmed [DNT]"] = {
383006,
},
["Orbite élémentaire"] = {
383010,
},
["Noyau de création"] = {
383012,
},
["Purification du poison"] = {
383014,
383015,
403922,
},
["Totem de tranquillité de l’air"] = {
383019,
},
["Tranquillité de l’air"] = {
383020,
395129,
},
["Channel: Bronze Beam to Target (From Base to Base) [DNT]"] = {
383021,
},
["Dégringolade temporelle"] = {
383022,
},
["Spin! [DNT]"] = {
383023,
},
["time trouble [DNT]"] = {
383024,
},
["Palourde à piquants émoussés"] = {
383026,
},
["Warning: Sendrax Despawned [DNT]"] = {
383028,
},
["Remonter les dégâts"] = {
383033,
},
["Lethanak's Sword [DNT]"] = {
383035,
},
["Ping: Convo 2 [DNT]"] = {
383036,
},
["Ping: Convo 3 [DNT]"] = {
383037,
},
["Strange Whispers [DNT]"] = {
383038,
383042,
},
["Chuchotements étranges"] = {
383039,
},
["Whispers [DNT]"] = {
383040,
383041,
394996,
394997,
394998,
394999,
},
["Pack de cartes de Sombrelune"] = {
383058,
},
["Préparer une montagne de mets draconiques"] = {
383063,
},
["Fenêtre de construction : montagne de mets draconiques en préparation"] = {
383064,
},
["Sieste réconfortante"] = {
383065,
},
["Aura: Jeb's Climbing Gear [DNT]"] = {
383066,
},
["Rage du clan"] = {
383067,
},
["Solidarité fraternelle"] = {
383068,
},
["Impact fracturant"] = {
383070,
383073,
},
["Play RTC: Alexstrasza Meet [DNT]"] = {
383074,
},
["Conférer des techniques de la ligne"] = {
383077,
},
["[DND] Summon Area Trigger Bunny 01"] = {
383080,
},
["Marmite maruuk"] = {
383081,
},
["Entraînement barbare"] = {
383082,
},
["Détruire la prison"] = {
383083,
},
["[DND] Quest Complete"] = {
383085,
},
["Appât à phalène aquatique alifère"] = {
383090,
383093,
},
["[DND] Summon Mover"] = {
383091,
},
["Sauvegarde des Arcanes"] = {
383092,
},
["Appât à dorade nageoire-des-îles"] = {
383094,
383095,
},
["Frappe de vase"] = {
383097,
},
["JdR mondial terminé"] = {
383099,
393794,
394086,
394089,
},
["[DNT] Decay Beam"] = {
383100,
387882,
1315973,
1315999,
},
["Algue étrangleuse"] = {
383102,
383105,
448162,
448166,
448167,
448173,
},
["[DNT] Decay Channeler"] = {
383109,
},
["Contribute Ingredients - Hoard of Draconic Delicacies (DNT)"] = {
383110,
383111,
383114,
383117,
383118,
383119,
383120,
383122,
383123,
383125,
383126,
383127,
},
["[DNT] RP Ping"] = {
383112,
383134,
383140,
433484,
},
["Coups commotionnants"] = {
383115,
383116,
383124,
},
["[DNT] Honorary Dryad"] = {
383131,
},
["Vol rapide"] = {
383137,
383437,
383438,
397214,
421983,
1264115,
},
["Channel: Hold Molten Ore in Tongs [DNT]"] = {
383142,
},
["[DNT] Kill Credit Jimothy"] = {
383144,
},
["[DNT] Kill Credit Jimothy Main"] = {
383145,
},
["Montagne de mets draconiques achevée"] = {
383146,
},
["Putréfaction imprégnée"] = {
383147,
383156,
383161,
},
["Étincelle divine"] = {
383153,
},
["Attaques circulaires améliorées"] = {
383155,
},
["[DNT] Despawn Clones - 2"] = {
383157,
},
["Prison de toile"] = {
383158,
383752,
},
["Tsunami déferlant"] = {
383159,
383204,
383218,
387357,
387598,
387599,
387634,
388712,
427888,
427893,
},
["Amplificateur arcanique azur"] = {
383166,
},
["[DND] Area Trigger Triggered Spell"] = {
383167,
},
["Amplification d’Azur"] = {
383168,
},
["Fer porte-bonheur"] = {
383169,
},
["Attack1H>Death [DNT]"] = {
383170,
383176,
},
["Salute>SitGround Cycle [DNT]"] = {
383175,
},
["Shout>CustomSpell01 [DNT]"] = {
383179,
},
["ReadyUnarmed>ReadyUnarmed [DNT]"] = {
383180,
},
["Bow>Sleep Cycle [DNT]"] = {
383181,
},
["Creuser vers la liberté"] = {
383183,
},
["Conversation Aura: Centaur with Dog [DNT]"] = {
383184,
},
["Illumination mystique"] = {
383186,
383189,
383190,
384258,
384293,
387721,
387722,
387725,
387727,
},
["Yeti Sitting [DNT]"] = {
383187,
},
["Carapace personnelle"] = {
383188,
},
["Semelles chargées"] = {
383201,
},
["Conversation Aura: Talk/Exclamation [DNT]"] = {
383207,
},
["Dummy Aura - For Sound - Apply Aura [DNT]"] = {
383209,
1222416,
},
["Channel: Read Floating Book (Dragon) (RedFX) [DNT]"] = {
383210,
},
["Dummy Aura - For Sound - Cancel Aura [DNT]"] = {
383211,
},
["Regrettablement bien nourri"] = {
383212,
},
["« Rafraîchissement »"] = {
383213,
},
["Khadgar Beam (DNT)"] = {
383214,
},
["Channel: Hold Planter [DNT]"] = {
383215,
},
["Coups exaltants"] = {
383219,
383226,
391960,
391962,
},
["Churnbelly Tea Vomit Effect (DNT)"] = {
383220,
383221,
},
["Justice expéditive"] = {
383228,
},
["Explosion d’escargot"] = {
383229,
},
["[DND] Mover Periodic and Visual"] = {
383230,
},
["[DNT] AIcast Throw Rock"] = {
383234,
383239,
383246,
},
["Salve salivaire"] = {
383236,
383238,
383240,
395860,
395861,
395862,
},
["Entaille en fusion"] = {
383237,
},
["See Time Capsule [DNT]"] = {
383244,
},
["Canalisation d’énergie temporelle"] = {
383245,
},
["Conversation Aura: Talk/Roar/Laugh [DNT]"] = {
383247,
},
["[DNT] Summon Bronze Crystal Chunks - 4a"] = {
383248,
},
["Roar>Laugh [DNT]"] = {
383250,
},
["[DNT] Summon Bronze Crystal Chunks - 2a"] = {
383251,
},
["[DNT] Summon Bronze Crystal Chunks - 1"] = {
383252,
},
["[DNT] Weapon Rack Selector"] = {
383253,
},
["[DNT] In Gauntlet"] = {
383255,
},
["Bien armé"] = {
383257,
},
["[DNT] Summon Bronze Crystal Chunks - 2b"] = {
383258,
},
["Prompte croisade"] = {
383259,
},
["[DNT] Summon Bronze Crystal Chunks - 2c"] = {
383260,
},
["Lame de condamnation"] = {
383263,
},
["Invocation d’un bakar"] = {
383265,
383266,
396382,
396385,
},
["Dragon Riding: AdvFlyRoll [DNT]"] = {
383267,
},
["Canot rohart"] = {
383268,
383279,
},
["[DNT] Gauntlet Controller Aura"] = {
383273,
},
["Invocation d’un ohuna"] = {
383277,
383278,
388720,
388763,
395193,
395198,
},
["Opportunité cachée"] = {
383281,
},
["Dragon chevauché"] = {
383284,
},
["Invocation d’un Dragon rouge"] = {
383285,
},
["Violence sanglante"] = {
383287,
385703,
385704,
1265406,
},
["[DNT] Summon Sled"] = {
383288,
383289,
392313,
404692,
404702,
466136,
},
["Coups ravageurs"] = {
383293,
},
["Invocation de luge, réinitialisation"] = {
383294,
},
["Pensée rationnelle"] = {
383297,
389306,
392776,
},
["Marque en fusion"] = {
383298,
383301,
421597,
421606,
421608,
},
["Sillage du canot"] = {
383299,
},
["Arme du Maelström améliorée"] = {
383303,
},
["Create Time Capsule [DNT]"] = {
383306,
},
["Armes renforcées"] = {
383308,
},
["Cache d’obsidienne"] = {
383309,
},
["[DNT] Kid Ride Sled (with you)"] = {
383318,
},
["Chevaucheur de Dragons désinvolte"] = {
383319,
},
["Invocation d’enfant"] = {
383320,
},
["[DND] Summon Visual"] = {
383321,
},
["Boîte de suite de Sombrelune : Inferno"] = {
383325,
},
["Chevaucheur de Dragons insouciant"] = {
383326,
},
["En transport"] = {
383330,
},
["Boîte de cartes écailles-de-braise"] = {
383333,
},
["Grâce intérieure"] = {
383334,
383335,
},
["Boîte de cartes écailles-d’azur"] = {
383336,
},
["Boîte de cartes écailles-de-jais"] = {
383337,
},
["Héroïsme victorieux"] = {
383338,
},
["Boîte de cartes écailles-de-sagesse"] = {
383339,
},
["Lame sainte"] = {
383342,
},
["Chevaucheur de Dragons truculent"] = {
383348,
},
["Dragon Riding: AdvFlyDown (+AdvFlyDownEnd) [DNT]"] = {
383349,
},
["Énergie inépuisable"] = {
383352,
},
["[DNT] Kill Credit - Wounded Soldier Healed"] = {
383355,
},
["[DNT] Giant Despawn"] = {
383357,
},
["Charges de vol dynamique"] = {
383359,
},
["Fureur de Liadrin"] = {
383361,
383362,
},
["Invocation d’un Dragonnet d’émeraude"] = {
383364,
383370,
},
["Invocation d’un Dragonnet azur"] = {
383365,
383372,
},
["Commande d’éjection"] = {
383368,
},
["Lancer de boule de neige !"] = {
383369,
},
["Commandes de gyrocoptère"] = {
383371,
386969,
},
["Time Portal [DNT]"] = {
383373,
383393,
383400,
383413,
},
["Goulash qalashi"] = {
383374,
383376,
383403,
},
["Vous maléfique"] = {
383377,
383398,
383408,
383589,
},
["Remove ALL Gear Auras [DNT]"] = {
383380,
},
["Rivages de l’Éveil"] = {
383382,
455269,
},
["Recrudescence pourrissante"] = {
383385,
383387,
383390,
383392,
383399,
},
["Travée d’Azur"] = {
383386,
455268,
},
["Gare aux brûlures"] = {
383391,
383395,
},
["Trait de nature"] = {
383397,
383401,
425970,
},
["[DNT] Centaur Hyped"] = {
383402,
},
["Celebration [DNT]"] = {
383411,
469971,
},
["Rétrélicieux de Tourbagaz"] = {
383416,
},
["Exposition - Area Trigger [DNT]"] = {
383417,
},
["Élémentaire de glace primordial"] = {
383422,
},
["Dracthyr Wings Close [DNT]"] = {
383425,
},
["Claquement magique"] = {
383426,
383428,
},
["Connexion du collecteur de cristaux"] = {
383431,
},
["Sceau de flammes"] = {
383432,
383433,
383435,
},
["[DNT] Get Pulled"] = {
383434,
392328,
},
["R.A.D. Kill bunny"] = {
383436,
},
["Armes contondantes"] = {
383442,
},
["Renverser la situation"] = {
383444,
383448,
},
["Entraînement de Dragonnet"] = {
383450,
383453,
383475,
383483,
},
["Arachnophobia Accessibility Test (DNT)"] = {
383463,
},
["Dragonriding: AdvFlyFlapBig [DNT]"] = {
383464,
},
["R.A.D.D.E.R. Kill bunny"] = {
383467,
},
["Fureur revigorante"] = {
383468,
385174,
},
["Décret radieux"] = {
383469,
384052,
},
["Entraves statiques"] = {
383477,
},
["Truffe sauvage"] = {
383480,
383487,
392749,
},
["Fracasser le mal"] = {
383488,
},
["[DNT] Ping Dragon"] = {
383494,
},
["[DNT] Dragon Crystal Reverse Missile - West"] = {
383495,
},
["Orage renforcé"] = {
383496,
387191,
391713,
},
["Mal fracassé"] = {
383497,
},
["Reaction Minigame (DNT)"] = {
383498,
383500,
383505,
383557,
398934,
},
["[DNT] Set Health 50%, Stop Regen - Self"] = {
383506,
},
["Bouton 01"] = {
383507,
},
["Bouton 02"] = {
383508,
},
["Bouton 03"] = {
383509,
},
["Monceau de cartes : îles aux Dragons"] = {
383512,
},
["[DNT] Time Pull Complete - West"] = {
383514,
},
["Traité d’herboristerie draconique"] = {
383515,
},
["Traité de minage draconique"] = {
383516,
},
["Traité de forge draconique"] = {
383517,
},
["[DNT] Crystal Beam - West - 2 - UI Override Button"] = {
383518,
},
["Traité de travail du cuir draconique"] = {
383519,
},
["Traité de couture draconique"] = {
383520,
},
["Traité d’alchimie draconique"] = {
383522,
},
["Traité d’enchantement draconique"] = {
383523,
},
["Traité de joaillerie draconique"] = {
383524,
},
["Rune stridulante"] = {
383525,
385330,
385581,
385582,
385583,
396142,
396143,
396144,
396147,
396148,
},
["Rune bourdonnante"] = {
383527,
385325,
385326,
385327,
},
["Rune hurlante"] = {
383529,
385575,
385576,
385577,
},
["Écorce tordue runique"] = {
383530,
},
["Rune refroidie"] = {
383531,
},
["Cachet écailles-d’azur"] = {
383533,
},
["Cachet écailles-de-sagesse"] = {
383534,
},
["Cachet écailles-de-braise"] = {
383535,
},
["Cachet écailles-de-bronze"] = {
383536,
},
["Antler Strike Tree (DNT)"] = {
383537,
},
["Cachet écailles-de-jais"] = {
383538,
},
["Compendium d’exploration du Cœur"] = {
383539,
},
["Codex des îles crépitant"] = {
383540,
},
["Pilier illuminé des îles"] = {
383541,
},
["Pilier cinétique des îles"] = {
383542,
},
["Bâton de surveillance en écorce tordue"] = {
383543,
},
["Bâton de migration en écorce tordue"] = {
383544,
},
["Bâton d’exploration chevronnée"] = {
383545,
},
["Rune de Vantus : caveau des Incarnations"] = {
383546,
384154,
384248,
384306,
},
["Plume de calligraphe attachée"] = {
383547,
},
["Plume de calligraphe resplendissante"] = {
383548,
},
["Spatule d’alchimie robuste"] = {
383549,
},
["Spatule d’alchimie brillante"] = {
383550,
},
["Rouleau à pâtisserie lisse"] = {
383551,
},
["Rouleau à pâtisserie splendide"] = {
383552,
},
["Dracthyr Wings Close R ONLY [DNT]"] = {
383553,
},
["Missive draconique de l’aurore"] = {
383554,
},
["Missive draconique de la poussée de fièvre"] = {
383555,
},
["Missive draconique des Éclats-de-feu"] = {
383556,
},
["Dracthyr Wings Close L ONLY [DNT]"] = {
383559,
},
["Missive draconique de l’harmonie"] = {
383560,
},
["Missive draconique des Incomparables"] = {
383561,
},
["Missive draconique de la prestelame"] = {
383562,
},
["Chance flamboyante"] = {
383563,
},
["Encre brunie"] = {
383791,
},
["Parchemin d’illusion : projectile de magma"] = {
383565,
},
["Parchemin d’illusion : torrent aquatique"] = {
383567,
},
["[DNT] Push Loot"] = {
383568,
463299,
464882,
469280,
473302,
473498,
473499,
473501,
473717,
1242700,
},
["Parchemin d’illusion : brise tournoyante"] = {
383569,
},
["Parchemin d’illusion : jaillissement arcanique"] = {
383570,
},
["Parchemin d’illusion : vent glaçant"] = {
383571,
},
["Parchemin d’illusion : bouclier anti-sort"] = {
383572,
},
["Parchemin d’illusion : orbe d’ombre"] = {
383573,
},
["Drake-sauvage des falaises : tête conique"] = {
383574,
},
["Drake-sauvage des falaises : crinière rousse"] = {
383575,
},
["Drake-sauvage des falaises : tête à trois cornes"] = {
383576,
},
["Drake des hautes-terres : poils noirs"] = {
383577,
},
["Drake des hautes-terres : tête épineuse"] = {
383578,
},
["Drake des hautes-terres : nuque épineuse"] = {
383579,
},
["Proto-drake renouvelé : livrée de prédateur"] = {
383580,
},
["Proto-drake renouvelé : cornes bovines"] = {
383581,
},
["Proto-drake renouvelé : crête épineuse"] = {
383582,
},
["Vélocidrake vogue-vents : fourrure noire"] = {
383583,
},
["Vélocidrake vogue-vents : tête épineuse"] = {
383584,
},
["Vélocidrake vogue-vents : ébouriffé"] = {
383585,
},
["Proto-drake renouvelé : armure de couleur argent et bleu"] = {
383586,
},
["Proto-drake renouvelé : armure de couleur acier et jaune"] = {
383587,
},
["Contrat : Roharts iskaariens"] = {
383588,
},
["Contrat : concordat de Valdrakken"] = {
383590,
},
["Contrat : Centaures maaruks"] = {
383591,
},
["Contrat : consortium d’artisanat"] = {
383592,
},
["Contrat : expédition du Dracaret"] = {
383593,
384468,
384469,
384470,
},
["Fishing Pool - VFX [DNT]"] = {
383594,
},
["Sans plumes"] = {
383598,
},
["Tempête environnante"] = {
383600,
383601,
},
["Brûlure améliorée"] = {
383604,
383608,
},
["Rafale frénétique"] = {
383605,
},
["Invocation d’ancien armoredon insaisissable"] = {
383607,
},
["[DNT]Titan Ward Orb Reactivation Impact"] = {
383609,
},
["ARRACHER LA COLONNE"] = {
383611,
383612,
},
["Invocation de griffe-givre insaisissable"] = {
383615,
},
["Invocation d’ancien rusard insaisissable"] = {
383617,
},
["[DNT] Override Security"] = {
383619,
},
["Invocation d’ancien rochecroc insaisissable"] = {
383620,
},
["Invocation de lézard-tempête insaisissable"] = {
383621,
},
["Invocation de dracamandre primordiale insaisissable"] = {
383622,
},
["Shiverweb Queen Cosmetic [DNT]"] = {
383623,
},
["Invocation de magmammouth mâle insaisissable"] = {
383624,
},
["Duck Alarm [DNT]"] = {
383625,
},
["Invocation de rusard insaisissable"] = {
383626,
},
["Invocation de loutrèke insaisissable"] = {
383627,
},
["Invocation de regard-de-pierre insaisissable"] = {
383628,
},
["Invocation de mâle insaisissable"] = {
383629,
},
["Invocation de cristalépine insaisissable"] = {
383630,
},
["Invocation de trotte-bois insaisissable"] = {
383631,
},
["Invocation d’ohuna insaisissable"] = {
383632,
},
["Invocation de bakar sauvage insaisissable"] = {
383633,
},
["Invocation de rochecroc insaisissable"] = {
383635,
},
["Duck Feathers [DNT]"] = {
383636,
},
["Channel: Water Spout [DNT]"] = {
383638,
},
["Invocation de mordragon insaisissable"] = {
383639,
},
["Invocation de corveffroi ardent insaisissable"] = {
383640,
},
["Invocation de magmammouth insaisissable"] = {
383641,
},
["Invocation de phénix de lave insaisissable"] = {
383642,
},
["Invocation de lézard-tonnerre insaisissable"] = {
383643,
},
["Invocation de proto-dragon insaisissable"] = {
383644,
},
["Invocation de vorquin insaisissable"] = {
383645,
},
["Invocation de dracamandre insaisissable"] = {
383646,
},
["Invocation de proto-dragon alpha insaisissable"] = {
383647,
},
["Raffinage de sérévite |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
383649,
},
["Armée de la fournaise"] = {
383651,
383656,
385831,
},
["Flammes tempérées"] = {
383659,
},
["Projectiles des arcanes améliorés"] = {
383661,
},
["Cosmetic - Reading Book, Dragon Tome, No frills, Sitting"] = {
383664,
},
["Éruptions incendiaires"] = {
383665,
},
["Holding Bottles [DNT]"] = {
383667,
},
["[DND] Area Trigger Tripped Impact"] = {
383672,
},
["[DND] Area Trigger Low Display"] = {
383674,
},
["Stimulus"] = {
383676,
383677,
393939,
},
["Cosmetic - Cancel -  Reading Book, Dragon Tome, No frills, Sitting"] = {
383678,
},
["Souffle de granit"] = {
383683,
383688,
383689,
},
["Invocation d’ohuna de guerre"] = {
383690,
},
["Frappe du voile noir améliorée"] = {
383695,
},
["Cosmetic - Reading Book, Dragon Tome, No frills, Sitting, 20 seconds [DNT]"] = {
383699,
},
["Marque fatale"] = {
383704,
383706,
},
["[DNT] Set Health 75-85%, Stop Regen - Self"] = {
383708,
},
["[DNT]Titan Ward Ball Kill Credit 2"] = {
383713,
},
["[DNT]Titan Ward Ball Kill Credit 3"] = {
383715,
},
["Cadavres ardents"] = {
383716,
},
["Dans l’enclos"] = {
383717,
403256,
},
["[DNT] Kill Credit - Night Elf Healed"] = {
383723,
},
["[DNT] Temporal Deceleration - NPC - 1"] = {
383727,
},
["[DNT] Archmage Cleary Area Trigger"] = {
383732,
},
["Rester un instant"] = {
383734,
383737,
383740,
384091,
400902,
400903,
404337,
404338,
410989,
417802,
436178,
441114,
449068,
453613,
1277479,
1277521,
1323978,
},
["Artillerie prête"] = {
383738,
386095,
},
["Explosion de tortue"] = {
383742,
},
["[DNT] Temporal Deceleration - Crystal - 1"] = {
383744,
},
["Chevalet d’artiste"] = {
383746,
384125,
384131,
384544,
385178,
},
["Invocation de messager du Consortium d’artisanat"] = {
383747,
},
["Bouteille de vents tournoyants"] = {
383751,
},
["[DNT]Investigate Wards Kill Credit"] = {
383755,
},
["Diminution de cumuls de Vents tournoyants"] = {
383758,
},
["Traité de calligraphie draconique"] = {
383759,
},
["Flamme de vie libérée"] = {
383761,
},
["Immunité amère"] = {
383762,
},
["Stay a While - Player (Reverse Cast) [DNT]"] = {
383763,
},
["Boîte de suite de Sombrelune : Frimas"] = {
383767,
},
["Bear Eat Corpse - Blood Spatter (DNT)"] = {
383769,
},
["Boîte de suite de Sombrelune : Danse"] = {
383770,
},
["P.R.O.F.I.L."] = {
383771,
},
["Boîte de suite de Sombrelune : Veille"] = {
383772,
},
["Algeth'ar Puzzle Box Trigger"] = {
383777,
},
["[DNT] Dispel Rowdy in small radius"] = {
383778,
},
["Rusardeau de compagnie"] = {
383779,
},
["Énigme d’Algeth’ar"] = {
383781,
},
["[DNT] Focusing"] = {
383784,
},
["Encre flamboyante"] = {
383786,
},
["Encre florissante"] = {
383787,
},
["Encre sereine"] = {
383788,
},
["Chevauche-tempête"] = {
383789,
},
["Encre cosmique"] = {
383790,
},
["Raffinage de sérévite |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
383792,
},
["Raffinage de draconium |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
383793,
},
["Diriger Taïvan"] = {
383794,
},
["Raffinage de draconium |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
383795,
},
["Raffinage de khaz’gorite |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
383796,
},
["Raffinage de khaz’gorite |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
383797,
},
["Sifflet d’entraînement d’émeraude"] = {
383798,
398396,
},
["Heure de gloire !"] = {
383799,
},
["Coach vedette !"] = {
383803,
},
["Barrière braseliée"] = {
383804,
1308636,
},
["Lien de brasier"] = {
383805,
},
["[DNT] Kill Credit - Crowd Healed"] = {
383806,
},
["Channel: Tinker Titan Orb Seated [DNT]"] = {
383807,
},
["[DNT] Rift Channel"] = {
383808,
},
["Create Conversation - Peppers [DNT]"] = {
383809,
},
["Coquille de Dragonnet rubis"] = {
383812,
389843,
},
["Chaleur de rubis soporifique"] = {
383813,
},
["Lancer de nova de feu"] = {
383814,
390234,
},
["Prisme du domaine des songes"] = {
383815,
},
["Boussole de Papy Broussard"] = {
383817,
},
["La voie de la survie ?!"] = {
383818,
},
["[DNT] Sentry Visuals"] = {
383822,
},
["Rallier le clan"] = {
383823,
383824,
},
["In Fishing Hole: River [DNT]"] = {
383826,
},
["Tier 1 Lootable [DNT]"] = {
383827,
386900,
387087,
387100,
},
["Tier 2 Lootable [DNT]"] = {
383828,
386899,
387088,
387099,
},
["Net Cooldown Aura [DNT]"] = {
383829,
386898,
387089,
387098,
},
["Possess Yanikkutte [DND]"] = {
383830,
},
["Transform: Yanikkutte [DND]"] = {
383831,
},
["Possess Korave [DND]"] = {
383834,
},
["Transform: Korave [DND]"] = {
383835,
},
["Reconstruction accélérée"] = {
383836,
},
["Barrière ablative"] = {
383840,
384020,
389726,
},
["Traité d’ingénierie draconique"] = {
383844,
},
["Temps de recharge de Taïvan"] = {
383847,
},
["Quasar corrompu"] = {
383850,
383851,
383983,
},
["Saccage amélioré"] = {
383856,
},
["Élimination revigorante"] = {
383857,
383859,
385472,
},
["Hyperthermie"] = {
383860,
383874,
1242220,
},
["Points de vie initiaux"] = {
383861,
},
["Invocation de gouttelette"] = {
383864,
},
["Flèche de lave"] = {
383866,
},
["Digestion partielle"] = {
383875,
},
["Jugement infini"] = {
383876,
383970,
403064,
405278,
},
["Invocation de vomi"] = {
383878,
},
["Ordonner à Taïvan de guider le troupeau"] = {
383879,
},
["Ordonner à Taïvan de se battre"] = {
383881,
386972,
},
["Fureur du roi-soleil"] = {
383883,
},
["Armes déchaînées"] = {
383889,
388049,
},
["[DNT] Dragonspawn Holding Paper"] = {
383914,
},
["Rageplume furieuse"] = {
383920,
387800,
389407,
},
["Create Nightborne Wine [DNT]"] = {
383924,
383933,
383938,
383943,
383946,
},
["Un lien de flammes et de braises"] = {
383926,
},
["Torche de voyage en fer"] = {
383929,
},
["Transport du guet de Mérithra au sanctuaire Ombragé désactivé"] = {
383930,
},
["Globe de glace tranchante"] = {
383931,
388931,
433824,
},
["Forge du Gardeterre"] = {
383932,
},
["Cœur d’eau palpitant"] = {
383934,
432692,
},
["Sanctuaire Ombragé au guet de Mérithra activé"] = {
383937,
},
["Torche guérisseuse"] = {
383939,
},
["Pouvoir déclinant"] = {
383941,
},
["[DNT] Activate All Buildings"] = {
383942,
},
["[DNT] Dragonspawn Painting"] = {
383945,
383973,
},
["Quest End Scene (DNT)"] = {
383947,
},
["Transport de Lunedane au sanctuaire Ombragé activé"] = {
383948,
},
["Transport du sanctuaire Ombragé à Lunedane désactivé"] = {
383949,
},
["Équipement des jeux draconiques"] = {
383950,
386692,
386708,
386709,
386711,
386712,
386713,
},
["Étincelle réactive"] = {
383952,
383955,
},
["Conversation privée"] = {
383961,
383962,
383963,
},
["[DNT] Conversation: Brawl"] = {
383964,
},
["Brûlure lente"] = {
383967,
393036,
393037,
},
["Bombes de grêle"] = {
383972,
383982,
384022,
384024,
396042,
},
["Piège d’enracinement"] = {
383974,
383979,
383986,
384148,
385356,
385359,
391226,
396124,
},
["Invocation de Tempête croissante"] = {
383975,
},
["Frappe de sabot"] = {
383976,
},
["Tempo arcanique"] = {
383980,
383997,
},
["Foudre catastrophique"] = {
383981,
},
["Invocation d’ancien drake insaisissable"] = {
383987,
},
["Invocation d’ancien pelage-algide insaisissable"] = {
383988,
},
["Démarrage de quêtes : aura de restriction"] = {
383990,
},
["Invocation d’une projection de Tyr"] = {
383998,
},
["[DNT] Sandy Death"] = {
383999,
384000,
},
["Barrage nain"] = {
384003,
384004,
},
["Summon Peppers [DNT]"] = {
384008,
},
["Piments zandali crus"] = {
384009,
390482,
},
["Dracthyr Wings Close R ONLY Seated [DNT]"] = {
384010,
},
["Create Charred Peppers [DNT]"] = {
384011,
},
["Ravitaillement en poisson"] = {
384012,
386887,
},
["Scène de l’adversaire de la course"] = {
384013,
},
["Déferlement statique"] = {
384014,
384015,
384016,
384021,
},
["Channel: Tinker Titan Orb [DNT]"] = {
384023,
},
["Éclaboussure d’eau de Plume-Sauvage"] = {
384025,
},
["Expulsion d’éclats"] = {
384026,
384031,
384032,
},
["Grêle de feu"] = {
384033,
384035,
384038,
406689,
},
["Projectile de poisson"] = {
384034,
1266678,
},
["Incantation forcée de projectile de poisson"] = {
384040,
},
["Stratège"] = {
384041,
},
["Supercycl-o-tron"] = {
384044,
384061,
384735,
385021,
454749,
},
["Fragmentation d’essence"] = {
384048,
384054,
384096,
384251,
445466,
1235731,
},
["Prix du pouvoir"] = {
384050,
},
["[DNT] Kill Credit: Get Raw Peppers"] = {
384055,
},
["Zandalari Male Hold Peppers [DNT]"] = {
384059,
},
["Pensées illuminées"] = {
384060,
},
["Célérité du raptor"] = {
384062,
384084,
385469,
},
["Empressement persistant"] = {
384063,
},
["Quartz écrasant"] = {
384065,
},
["Vigueur concentrée"] = {
384067,
},
["Grand pavois impénétrable"] = {
384072,
},
["Invocation d’une mascotte aigle des aquilons – Maître ou maîtresse des écuries"] = {
384075,
},
["[DNT] Firestorm"] = {
384078,
},
["Choc de cristal"] = {
384079,
450037,
1251532,
},
["Déplaceur planaire"] = {
384081,
454748,
},
["Lancer titanesque"] = {
384090,
},
["Charge sur la créature cible"] = {
384093,
},
["Translocation Book Cosmetic"] = {
384094,
},
["Tourelle d’alarme"] = {
384098,
384119,
384122,
454747,
},
["Cri de berserker"] = {
384100,
384102,
},
["Barrière arcanique perturbée"] = {
384101,
},
["[DNT] Reset Counter"] = {
384103,
},
["[DNT] Cosmetic Transform: CDI 0 (Accepts Override Points)"] = {
384105,
},
["Énergie protectrice"] = {
384108,
},
["Lancer destructeur"] = {
384110,
394354,
},
["Compas de cartographe"] = {
384112,
},
["Tranche-tempête"] = {
384113,
384117,
},
["Déflagration de précision"] = {
384114,
},
["Murmure résiduel"] = {
384116,
},
["[DNT] Attack"] = {
384123,
384188,
384189,
429624,
1253695,
1253701,
1266152,
1266155,
1266156,
1266164,
1266189,
1287921,
},
["Restauration de précision"] = {
384126,
},
["[DNT] Detect Scorchling"] = {
384127,
},
["Jaillissement indicible"] = {
384128,
},
["Empressement aviaire"] = {
384130,
},
["Énergie accablante"] = {
384132,
384625,
},
["[DNT] Timeline: Primalist RP"] = {
384133,
},
["Interagir (invoquer un magmammouth dressé)"] = {
384137,
},
["[DNT] Despawn Clones - 1"] = {
384142,
},
["Épanchement du Maelström"] = {
384143,
384669,
410681,
},
["Maelström concentré"] = {
384146,
},
["Phase Blocker For Walk Back to Original Position [DNT]"] = {
384147,
},
["Maelström déchaîné"] = {
384149,
},
["Mentorat shikaar : Hâte"] = {
384156,
},
["Granule de combustion"] = {
384158,
384161,
},
["Mentorat shikaar : Coup critique"] = {
384159,
},
["Volonté du bourreau"] = {
384162,
384173,
406937,
406940,
},
["Souffle des plaines"] = {
384163,
},
["Create Conversation - Spawn Crabs [DNT]"] = {
384164,
},
["Faveur des plaines"] = {
384165,
},
["Scene Transition (DNT)"] = {
384167,
},
["Mentorat shikaar : Polyvalence"] = {
384168,
},
["Mentorat shikaar : Maîtrise"] = {
384169,
},
["[DNT]Refti Run Away"] = {
384170,
},
["Création d’objet : vapeurs"] = {
384171,
},
["Furie de la Terre"] = {
384172,
387864,
388292,
},
["Maître de la flamme"] = {
384174,
1217750,
},
["Holding Cooked Meat [DNT]"] = {
384175,
},
["[DNT] Channel Arcane Beam"] = {
384180,
384439,
389643,
},
["Peppers Name Override [DNT]"] = {
384181,
},
["Brise purificatrice"] = {
384182,
384281,
384282,
384285,
385440,
},
["Vents protecteurs"] = {
384183,
387081,
},
["Bourrasque rapide"] = {
384184,
387080,
},
["[DNT] Channel Staff"] = {
384190,
},
["Pointe de flèche de chasseuse shikaar"] = {
384191,
},
["Rune de Vantus : Éranog"] = {
384192,
384195,
384200,
384201,
384202,
384203,
},
["Compétence de chasseuse shikaar"] = {
384193,
},
["Éclair cendré"] = {
384194,
384197,
1305860,
},
["Channel: Read Floating Book (Dragon) (BronzeFX) [DNT]"] = {
384196,
409191,
},
["Ping Dracthyr (DNT)"] = {
384204,
},
["Rune de Vantus : Terros"] = {
384205,
384206,
384207,
384208,
384209,
384210,
},
["Rune de Vantus : Le Conseil primordial"] = {
384211,
384212,
384213,
384215,
384216,
},
["Rune de Vantus : Amirdrassil"] = {
384214,
425358,
},
["Rune de Vantus : Sennarth, la Glaciale"] = {
384217,
384218,
384219,
384220,
384221,
384222,
},
["Rune de Vantus : Dathéa, transcendée"] = {
384224,
384225,
384226,
384227,
384228,
384229,
},
["Rune de Vantus : garde-couvée Diurna"] = {
384230,
384231,
384232,
384233,
384234,
384235,
},
["Rune de Vantus : Kurog Totem-Sinistre"] = {
384236,
384237,
384238,
384239,
384240,
384241,
},
["Rune de Vantus : Raszageth"] = {
384242,
384243,
384244,
384245,
384246,
384247,
},
["Jet de magma"] = {
384250,
384253,
470210,
},
["10.0 Sound Effect Aura 1 - Strangle - Vehicle Test"] = {
384254,
},
["Modification des talents"] = {
384255,
},
["Pot à magma"] = {
384256,
},
["Prendre un fragment d’essence"] = {
384259,
},
["Bouton Appliquer accélération"] = {
384263,
},
["Circuit conducteur"] = {
384266,
395598,
395599,
395600,
},
["Chagrin d’émeraude"] = {
384270,
},
["Téléportation de retour à la statue"] = {
384274,
400326,
},
["[DNT] Cancel Emerald Grief"] = {
384275,
},
["Cascade de puissance"] = {
384276,
},
["Fragment d’essence"] = {
384278,
},
["Poudre revigorante"] = {
384280,
},
["[DNT] Dead - Resurrect Aura"] = {
384283,
434445,
},
["[DNT] Arcane Stack Aura"] = {
384288,
},
["Embuscade de Smorf"] = {
384290,
},
["Souffle de la tempête alpha"] = {
384291,
},
["Embuscade de Siki"] = {
384294,
},
["Frappe imprégnée de foudre"] = {
384296,
},
["Livraison de fournitures"] = {
384297,
384328,
384402,
},
["Charge zen"] = {
384299,
384301,
384387,
384429,
384504,
384570,
},
["Embuscade de Gerb"] = {
384302,
384325,
386168,
},
["Mini Pet Heart [DNT]"] = {
384303,
},
["Fusée d’artifice noire"] = {
384310,
384313,
},
["Fusée d’artifice bronze"] = {
384311,
384314,
},
["Contrat : Consortium d’artisanat"] = {
384317,
384320,
384321,
454928,
454929,
454930,
},
["[DNT] Rejuvenation"] = {
384322,
},
["Faire rouler un escargot"] = {
384323,
384407,
},
["Projection Activates (Cosmetic)"] = {
384324,
385785,
},
["[DNT]Water Elemental Channel Titan Temple"] = {
384326,
},
["Ultime surtension"] = {
384329,
384332,
384333,
},
["Sortir de l’eau - mort instantanée"] = {
384330,
},
["Smoky poof - area vfx [DNT]"] = {
384334,
},
["No NPC Damage Below Override Points% - Test (ERR)"] = {
384335,
},
["Fusibles de sécurité pour bricolage"] = {
384338,
},
["OnLunkerr Handler (Harpooned Cosmetic!)"] = {
384339,
},
["Witness Rellen [DNT]"] = {
384342,
384563,
384589,
},
["[DNT]Water  Elementals Throwing Things"] = {
384344,
},
["[DNT] Cauldron Vis"] = {
384345,
},
["Armes élémentaires"] = {
384355,
408390,
},
["Maelström tourbillonnant"] = {
384359,
},
["[DNT] Time-Crazed"] = {
384381,
},
["Rat-é !"] = {
384383,
},
["Minuscule erreur"] = {
384384,
},
["Balayage glacial"] = {
384385,
},
["Aura Required [DNT]"] = {
384386,
392824,
446633,
},
["Témoin de Rellen"] = {
384389,
384564,
384588,
},
["Surtension électrique"] = {
384393,
},
["Batterie délogée"] = {
384394,
384399,
},
["Cancel - Aura Required [DNT]"] = {
384395,
},
["[DNT] Crafting a card"] = {
384398,
},
["Ingrédients instables"] = {
384401,
},
["Maelström primordial"] = {
384405,
},
["Attack2H>CombatWound [DNT]"] = {
384408,
},
["Aura d’entraînement : Attack2H/1H/Wound/Dodge"] = {
384409,
},
["Eat Cooked Meat [DNT]"] = {
384410,
384432,
1217200,
},
["Accumulation statique"] = {
384411,
384437,
391612,
1308442,
1308447,
1308486,
},
["Kill Credit: Energy Captured"] = {
384413,
},
["Capture de l’énergie"] = {
384414,
398044,
},
["[DNT] Dismount"] = {
384417,
400324,
434864,
},
["Création d’objet : bouteille énergisée"] = {
384420,
},
["Odeur de viande"] = {
384425,
},
["[UNUSED] Blaze of Glory"] = {
384431,
384433,
},
["Vin du tourbillon"] = {
384435,
},
["Channel: Read Floating Book (Dragon) (BlueFX) [DNT]"] = {
384436,
},
["[DNT] Cauldron Vis - Cleansed"] = {
384440,
},
["Éthérien"] = {
384443,
},
["Invocation de Thorim"] = {
384444,
1219461,
},
["Ascendance de féticheur"] = {
384447,
},
["Frappes de foudre"] = {
384450,
384451,
473333,
1223916,
},
["Burning - Periodic Damage [DNT]"] = {
384453,
},
["Position debout + pêche"] = {
384458,
},
["Contrat : Roharts"] = {
384459,
384460,
384461,
},
["Contrat : Valdrakken"] = {
384462,
384463,
384464,
},
["Contrat : Centaures"] = {
384465,
384466,
384467,
},
["Soies en fusion"] = {
384471,
392218,
},
["Bulle de renforcement"] = {
384475,
},
["Renforcement de barrière"] = {
384478,
},
["Réminiscence de l’histoire de Tapionnuq"] = {
384480,
},
["[DNT] Periodic WS Check"] = {
384482,
386917,
388030,
},
["Camériste Sélistra"] = {
384483,
},
["Cosmetic Spear Stack"] = {
384484,
384488,
},
["Chaussures poisseuses"] = {
384485,
},
["Tube de condensateur à ressort"] = {
384489,
384491,
},
["Le choc des khans"] = {
384497,
},
["Just JumpCharged"] = {
384500,
},
["[DNT] Ghost Disappear"] = {
384502,
},
["[DNT] Ping Celormu 4"] = {
384505,
418285,
},
["[DNT] Ballista Checked"] = {
384506,
},
["Nuage d’or"] = {
384509,
},
["Flamme primordiale"] = {
384511,
384514,
384523,
397114,
},
["Hold Bucket [DNT]"] = {
384513,
},
["Quest Accept: Cover [DNT]"] = {
384517,
437058,
},
["[DNT] Backup Teleport Item"] = {
384521,
443279,
},
["Bénédiction d’Ohn’ahra"] = {
384522,
393088,
},
["Poing titanesque"] = {
384524,
},
["Expliquez-vous"] = {
384525,
384526,
384527,
},
["Coup du Rohart"] = {
384530,
},
["Bénédiction du gardien"] = {
384532,
384560,
},
["Nourrir Kilpi"] = {
384538,
},
["Trompette de Taïvan"] = {
384539,
},
["Porter un poney gonflable"] = {
384540,
},
["Invoquer Kilpi"] = {
384541,
},
["[DNT] Become Teera"] = {
384542,
},
["Fourrure confortable"] = {
384543,
},
["Repoussement de coup de tête de chèvre"] = {
384545,
},
["Incantation forcée de coup de tête de chèvre"] = {
384546,
},
["Donner du poisson à Kilpi"] = {
384549,
},
["[DNT] Maintain Summon Teera Vehicle"] = {
384551,
},
["[DNT]Cancel Sack Carrying Aura"] = {
384556,
},
["Création des emplacements pour les traits de vol à dos de Dragon"] = {
384557,
},
["[DND] Banner Planted Credit"] = {
384559,
},
["Se nourrir"] = {
384561,
},
["[DNT] Forge Inspection"] = {
384562,
},
["Polyvalence de brise-drake"] = {
384565,
},
["[DNT]Sit Ground and Cheer"] = {
384567,
},
["Rugissement territorial"] = {
384571,
},
["[DNT]Cancel Bottle Drinking Aura"] = {
384572,
},
["Channel: Look Through Spyglass (Undead Female) [DNT]"] = {
384573,
},
["Invocation de monstre marin"] = {
384574,
},
["Periodic Damage - Generic [DNT]"] = {
384576,
},
["[DNT] Near the Dim Forge"] = {
384578,
},
["Bourrasques mortelles"] = {
384580,
384584,
384650,
384654,
},
["Dummy ping [DNT]"] = {
384582,
384593,
386358,
401259,
},
["Résolution inexorable"] = {
384583,
384986,
},
["Greet Kilpi [DND]"] = {
384586,
},
["Marteau djaradin"] = {
384587,
},
["[DND] Summon Planted Banner"] = {
384592,
},
["Sang de la garde du khanat"] = {
384594,
384598,
384605,
},
["Bombe anti-magie"] = {
384595,
384596,
384601,
},
["Ready [DNT]"] = {
384600,
},
["[DNT]Earth Elemental Channel Titan Temple"] = {
384602,
},
["Channel: Carry Explorers Supplies (Crate,Barrel,Jug,Scrolls) [DNT]"] = {
384603,
},
["Porter un escargot"] = {
384606,
},
["Tier 1 Rank Testing (DNT)"] = {
384609,
},
["Conversation: Wrathion Getting Ready [DNT]"] = {
384610,
},
["Génie d’exception"] = {
384612,
},
["Statue de dragon ornée"] = {
384614,
384618,
},
["Retour de flammes temporel"] = {
384617,
},
["Channel: Water Spout and Earth Spikes [DNT]"] = {
384619,
},
["Attaque caquetante"] = {
384621,
},
["Piétinement de la forge"] = {
384623,
},
["Caresser le dragonnet"] = {
384627,
},
["Ordre de l’alpha"] = {
384629,
},
["Consommer les gangues"] = {
384636,
},
["Zone de vitesse de Piaffement de sabots"] = {
384639,
},
["Braises ardentes de Kyrakka"] = {
384649,
},
["Surnaturel"] = {
384658,
},
["Brume de putréfaction"] = {
384659,
},
["Troupes exterminatrices"] = {
384660,
384677,
},
["Écaille durable de Granyth"] = {
384661,
433000,
434064,
434270,
},
["Berserk : frénésie"] = {
384668,
},
["[DNT] Cosmetic - Sleep Zzz"] = {
384670,
1236801,
1236823,
},
["Berserk : traqueur de la jungle"] = {
384671,
},
["Pourriture galopante"] = {
384672,
384673,
},
["Belongings Acquired [DNT]"] = {
384676,
},
["Totem Acquired [DNT]"] = {
384681,
},
["Gisement de draconium"] = {
384688,
},
["Gisement de draconium fondu"] = {
384690,
},
["Gisement de sérévite"] = {
384692,
},
["Riche gisement de draconium"] = {
384693,
},
["Spécialisation en forge apprise"] = {
384695,
},
["Rugissement cristallin"] = {
384696,
384697,
384699,
},
["Spécialisation en alchimie apprise"] = {
384700,
},
["Spécialisation en enchantement apprise"] = {
384701,
},
["Spécialisation en ingénierie apprise"] = {
384702,
},
["Spécialisation en herboristerie apprise"] = {
384703,
},
["Spécialisation en joaillerie apprise"] = {
384705,
},
["Spécialisation en dépeçage apprise"] = {
384708,
},
["Spécialisation en couture apprise"] = {
384709,
},
["Bouclier anti-sort illusoire"] = {
384710,
},
["Parchemin de sort illusoire : projectile de magma"] = {
384711,
},
["[DNT] Check Summon Artisan's Courier"] = {
384712,
},
["[DNT] Summon Lava Snail"] = {
384714,
440027,
},
["Sous une couche de plumes"] = {
384715,
384920,
386950,
399338,
399340,
399341,
},
["[DNT] Summon Magma Pot"] = {
384718,
},
["[DNT] Summon Hammer"] = {
384719,
},
["[DNT] Alchemy Spec Point Mentor"] = {
384722,
},
["Invocation de sbires des tempêtes"] = {
384727,
384729,
},
["Inhabituel, renommer"] = {
384731,
},
["Commun, renommer"] = {
384732,
},
["Épique, renommer"] = {
384733,
},
["Smoky poof - Self [DNT]"] = {
384734,
},
["[DNT] Ping Boss"] = {
384737,
412759,
},
["Stincel"] = {
384738,
},
["Vent vigoureux"] = {
384744,
},
["Propulseurs en avant"] = {
384745,
},
["[DNT] Blacksmith Spec Point Mentor"] = {
384746,
},
["[DNT] Enchanting Spec Point Mentor"] = {
384747,
},
["[DNT] Engineering Spec Point Mentor"] = {
384748,
},
["[DNT] Herbalism Spec Point Mentor"] = {
384749,
},
["[DNT] Inscription Spec Point Mentor"] = {
384750,
},
["[DNT] Jewelcrafting Spec Point Mentor"] = {
384751,
},
["[DNT] Leatherworking Spec Point Mentor"] = {
384753,
},
["[DNT] Mining Spec Point Mentor"] = {
384754,
},
["[DNT] Skinning Spec Point Mentor"] = {
384755,
},
["[DNT] Tailoring Spec Point Mentor"] = {
384756,
},
["Invocation de mande-tonnerre"] = {
384757,
},
["[DNT] Mirror Image"] = {
384762,
427424,
1217313,
},
["Miroitement"] = {
384763,
384807,
},
["Coin-coin"] = {
384766,
384767,
},
["Porter un jouet abandonné"] = {
384769,
},
["Déposer un jouet abandonné"] = {
384770,
},
["Wild Arcana Summon (DNT)"] = {
384771,
384772,
},
["Déclenchement de Magie sauvage à la mort"] = {
384774,
},
["Étudier les chaudrons"] = {
384785,
384786,
384788,
},
["Collecte de cartes de Sombrelune"] = {
384787,
},
["Fragments acérés"] = {
384790,
385638,
388998,
},
["Death - instant - self [DNT]"] = {
384793,
},
["Ver à soie surprise"] = {
384794,
},
["[DND] Summon Enchanted Debris"] = {
384795,
},
["Évitement de chasse"] = {
384799,
},
["Réparation du tambour"] = {
384800,
384814,
},
["Clé résonnante"] = {
384802,
},
["[DNT] Ping Soldier to Attack"] = {
384805,
},
["Attribution de trésor alchimique"] = {
384806,
},
["Vent protecteur"] = {
384808,
385753,
},
["Sceau de charité"] = {
384810,
384815,
},
["[DNT] Humming Crystal 01"] = {
384811,
},
["[DNT] Humming Crystal 02"] = {
384812,
},
["[DNT] Humming Crystal 03"] = {
384813,
},
["Jouer avec la nourriture"] = {
384816,
},
["Jouer à chat"] = {
384817,
},
["Découverte de liens"] = {
384818,
},
["Slime Chest [DNT]"] = {
384819,
},
["Darkmoon Card Credit"] = {
384822,
},
["Compassion dynamique"] = {
384824,
388376,
},
["Lancer de l’herbe à chat"] = {
384825,
},
["[DND] Summon Faintly Enchanted Remains"] = {
384826,
},
["Appel de hyènes"] = {
384827,
384929,
385435,
394536,
394540,
},
["[DND] Crystal Visual"] = {
384833,
},
["Cosmetic Flavor[DNT]"] = {
384835,
1234759,
},
["[DNT] Aura - Rocket Base"] = {
384836,
},
["Invocation de petit animal agrandi"] = {
384843,
},
["Spawn Chest [DNT]"] = {
384844,
384846,
390291,
397073,
397074,
401404,
},
["[DNT]Slimed Cub Effect"] = {
384845,
},
["Sacoche sans fond du Reliquaire"] = {
384849,
},
["Coup de poisson !"] = {
384853,
384854,
},
["?Époussetage"] = {
384855,
},
["[DND] Enchanted"] = {
384856,
},
["[DNT] Curious Glyph. Remove Item and Cancel Aura (MJS)"] = {
384857,
},
["Barrage d’orbe"] = {
384858,
384859,
384860,
},
["Parchemin d’illusion : charme d’amour"] = {
384869,
},
["Oreiller violet doux"] = {
384870,
},
["Oreiller plat du Reliquaire"] = {
384871,
},
["Petit oreiller triangulaire"] = {
384872,
},
["Marmousi gris"] = {
384874,
},
["Bannière de la Ligue des explorateurs"] = {
384875,
},
["Bannière du Reliquaire"] = {
384876,
},
["Ensemble : armure de l’expéditionnaire notoire en étoffe"] = {
384877,
},
["Ensemble : armure de l’expéditionnaire notoire en cuir"] = {
384878,
},
["Ensemble : cottes de mailles de l’expéditionnaire notoire"] = {
384879,
},
["Ensemble : armure de plaques de l’expéditionnaire notoire"] = {
384880,
},
["Totem d’éruption de tempête"] = {
384881,
384888,
386427,
},
["Éclair d’éruption de tempête"] = {
384882,
384883,
},
["Overcharged Tesla Coil Active [DND]"] = {
384884,
},
["Coupure de câble d’alimentation"] = {
384885,
384886,
384887,
},
["Lettre de change"] = {
384890,
},
["Défibrillateur d’un réalisme saisissant"] = {
384893,
384895,
384902,
384903,
447366,
},
["Tir au galop"] = {
384896,
384898,
384900,
},
["Sceau de miséricorde"] = {
384897,
384906,
},
["Salve de traits d’os"] = {
384899,
},
["Create Book [DNT]"] = {
384912,
404486,
},
["Récompense"] = {
384914,
384965,
385093,
395081,
397191,
461316,
1218175,
},
["Nesingwary Conversation Trigger [DNT]"] = {
384915,
},
["Étouffement I"] = {
384923,
},
["Étouffement II"] = {
384925,
},
["Invocation d’un Dragon bleu"] = {
384927,
},
["Fyrakka emprisonné"] = {
384928,
},
["[DND] Banner Target"] = {
384932,
},
["Annuler étouffement I"] = {
384934,
},
["Invocation du Téméraire, se réinitialise"] = {
384937,
},
["Contré"] = {
384938,
391956,
},
["Annuler étouffement II"] = {
384939,
},
["Chance florissante"] = {
384948,
},
["Chance sereine"] = {
384949,
},
["Slime Spawn Aura (Dummy)"] = {
384950,
},
["Slime Spawn Aura Remove Stack (Dummy)"] = {
384951,
},
["Transport draconique vers le trône"] = {
384954,
392402,
},
["Invocation d’un Dragon vert"] = {
384955,
},
["[DNT] Crates Visual"] = {
384956,
},
["Graine miasmatique"] = {
384957,
384962,
395247,
395249,
},
["[DNT] Attach Rope to Hornswog"] = {
384959,
},
["Vorquin gardien"] = {
384963,
},
["Plumes ébouriffées"] = {
384967,
},
["Repoussement des Plumes ébouriffées"] = {
384968,
},
["Déclaration vibrante"] = {
384969,
},
["Viande odorante"] = {
384970,
},
["[DNT] Trigger Ruriq to Despawn"] = {
384983,
},
["Conversation Cleanup [DNT]"] = {
384985,
},
["Invocation d’un Dragon de bronze"] = {
384990,
},
["Regard torturant"] = {
384993,
},
["Bonne soupe"] = {
384998,
},
["Résolution éprouvée"] = {
385002,
},
["Imprégnation de terre"] = {
385004,
407679,
407693,
},
["Épreuve de puissance"] = {
385008,
385009,
385012,
385013,
},
["Near Garden Water [DNT]"] = {
385018,
},
["Vitesse mécanique"] = {
385030,
},
["Tir de vent"] = {
385031,
},
["Fin des temps de recharge"] = {
385034,
417703,
},
["Renforcement d’azur"] = {
385035,
},
["Poison flétrissant"] = {
385039,
385046,
385058,
},
["Aura Barrier (DNT)"] = {
385040,
},
["Imprégnation de putréfaction"] = {
385048,
},
["Imprégnation d’énergie des Titans"] = {
385049,
},
["Cosmetic [DNT]"] = {
385050,
418267,
472254,
472256,
1215839,
1239429,
},
["Permanent Feign Death (Cosmetic Only, Sleep Anim) [DNT]"] = {
385057,
},
["Fureur d’Odyn de main gauche"] = {
385061,
},
["Ambition dévorante"] = {
385063,
},
["Dévastation de foudre"] = {
385064,
385065,
387623,
388115,
391940,
},
["Charge bondissante de givre à terre"] = {
385066,
},
["Charge bondissante de terre à givre"] = {
385067,
},
["Soigner le dragonnet"] = {
385070,
},
["École de terrain"] = {
385071,
},
["Invocation d’émulateur environnemental"] = {
385085,
},
["Maintenir une journée paisible"] = {
385087,
},
["Feu des combats"] = {
385088,
},
["Mode photo arcanique"] = {
385089,
},
["Journée paisible"] = {
385091,
452656,
},
["Invocation de totem rohart - son uniquement"] = {
385094,
397396,
},
["P.R.O.F.I.L. arcanique"] = {
385095,
},
["Orbe de bourrasque de vent"] = {
385096,
},
["Répliques vibrantes"] = {
385099,
},
["[DNT] Lava Beam"] = {
385101,
396755,
},
["Donner un coup de pied à la machine"] = {
385105,
},
["Graine drainante"] = {
385108,
},
["Flèche sismique"] = {
385109,
385124,
385158,
395242,
},
["Eagle Carrying Duckling [DNT]"] = {
385110,
},
["Maintenir un gangrorage"] = {
385112,
},
["Invocation de Toluiqi"] = {
385113,
385114,
},
["Vorquin majestueux cuirassé"] = {
385115,
},
["Surprise soyeuse"] = {
385116,
},
["[DNT] Ping Image"] = {
385117,
},
["[DNT] Proc Combat Ping Image"] = {
385118,
},
["Image réfléchie"] = {
385119,
},
["Air arcanique"] = {
385121,
},
["Cyclone paisible"] = {
385123,
},
["Maintenir un cyclone paisible"] = {
385128,
},
["Sceau de l’Ordre"] = {
385129,
},
["Vorquin marche-ligne cuirassé"] = {
385131,
},
["Arcane Air Area Trigger (DNT)"] = {
385132,
},
["Vorquin rapide cuirassé"] = {
385134,
},
["Maintenir la Couronne de glace"] = {
385136,
},
["Souffle de schiste"] = {
385137,
},
["Rouet tisse-dragon ancien"] = {
385139,
385150,
},
["Flèches sismiques"] = {
385147,
},
["Cieux embrasés"] = {
385151,
427417,
427419,
427420,
427421,
},
["Maintenir des cieux embrasés"] = {
385152,
},
["Vortex crépitant"] = {
385153,
385159,
385267,
},
["Maintenir le Néant distordu"] = {
385162,
},
["Seal of the Crusader [NYI]"] = {
385165,
},
["Givre éternel"] = {
385167,
},
["[DNT] Summon Warden"] = {
385175,
},
["Ancient Dragonweave Loom Credit"] = {
385180,
},
["Coassement dominant"] = {
385181,
385187,
},
["Caveau des Incarnations"] = {
385182,
},
["Tient un service à thé"] = {
385184,
1232522,
},
["Haleine puante"] = {
385186,
388060,
},
["Cible marquée !"] = {
385190,
},
["Demande de tir"] = {
385191,
},
["Pierre-écaille"] = {
385192,
},
["Nova de pourriture flétrissante"] = {
385194,
},
["Repoussement de boule de neige"] = {
385195,
},
["Pas encore intégré"] = {
385196,
},
["Liste de matériaux pour la roquette boumthyr"] = {
385201,
},
["Murmure des profondeurs"] = {
385210,
385220,
385221,
385301,
385673,
},
["Murmure du destin"] = {
385213,
385219,
385222,
385358,
385664,
},
["Murmure du chaos"] = {
385214,
385218,
385223,
385663,
},
["Murmure de rage"] = {
385216,
385217,
385658,
},
["[DNT] Trigger Lava Beam"] = {
385224,
385287,
385288,
},
["Toucher de rage"] = {
385225,
385370,
},
["Lava Spray [DNT]"] = {
385226,
},
["[DNT] Rising Tempest Spawn"] = {
385227,
},
["Tient un livre"] = {
385229,
},
["[DNT] Kill Credit: Brawl Complete"] = {
385230,
},
["[DNT] Kill Credit (Flowery 2)"] = {
385231,
},
["On Death Effect (Cosmetic)"] = {
385232,
},
["[DNT] Always Sheathed"] = {
385235,
},
["[DNT] Respawn Geode"] = {
385236,
},
["Poussée initiale de Vents impétueux"] = {
385237,
},
["Escale : citadelle d’Obsidienne"] = {
385238,
},
["placeholder"] = {
385240,
},
["[DNT] Summon Wraith"] = {
385241,
},
["[DNT] Teleport FROM Seat of the Aspects"] = {
385242,
},
["Tient une tablette"] = {
385244,
406947,
},
["Fixation de vortex crépitant"] = {
385245,
},
["[DNT] Despawn Geode"] = {
385259,
},
["Guetteur ohuna conféré"] = {
385260,
},
["Ohuna crépuscaile"] = {
385262,
},
["Attaque électrique"] = {
385263,
385264,
},
["Jeune zenet"] = {
385266,
},
["[DNT] Lava Beam Counter"] = {
385268,
385278,
385279,
},
["Étourdissement de crescendo aérien"] = {
385269,
},
["Secousse fracturante"] = {
385270,
385280,
385284,
385355,
386680,
},
["[DNT] Respawn Counter"] = {
385271,
},
["[DNT] Kill Credit (Flowery)"] = {
385272,
},
["Acier en fusion"] = {
385273,
385281,
385292,
398086,
398096,
},
["Cryptogramme de la tribune"] = {
385274,
},
["Transport de baril explosif"] = {
385289,
},
["Luge magique"] = {
385297,
385298,
},
["Item Purchase Credit [DNT]"] = {
385299,
},
["Piège tout en dents"] = {
385302,
385303,
},
["Refaçonner de l’équipement"] = {
385304,
389190,
389191,
389192,
389193,
389194,
389195,
389196,
425136,
425137,
425138,
425139,
425140,
425142,
425143,
434019,
471040,
471041,
471042,
471043,
471044,
471045,
471046,
471047,
},
["Create Fabric Scrap Conversation 2 [DNT]"] = {
385306,
},
["Create Fabric Scrap Conversation 3 [DNT]"] = {
385307,
},
["Déferlement violent"] = {
385329,
},
["Detonating Crystal Near Death Cosmetic"] = {
385332,
},
["Plante une tente d’exploration de l’expédition du Dracaret."] = {
385333,
398332,
398334,
},
["Stealth Trigger (DNT)"] = {
385334,
},
["Camouflage arcanique"] = {
385335,
},
["De la place pour un dessert"] = {
385336,
},
["Invocation de dessert"] = {
385337,
},
["Peur arcanique"] = {
385341,
},
["Balayage arcanique"] = {
385343,
1239766,
1292515,
},
["Piétinement arcanique"] = {
385344,
},
["[DNT] Hearthstone Bind Reporting"] = {
385345,
},
["Fléchette curative"] = {
385350,
385375,
},
["Ping de Titan de cristal"] = {
385357,
},
["Maladie putréfiante"] = {
385361,
},
["Descente à la source"] = {
385362,
},
["Make Gem [DNT]"] = {
385364,
385381,
},
["Portail d’invocation dimensionnelle"] = {
385365,
385366,
385367,
},
["Bénédiction forcée"] = {
385369,
},
["Apparence arcanique"] = {
385371,
385372,
405367,
405368,
},
["[DNT] Disappear"] = {
385374,
},
["Sendrax Smash [DNT]"] = {
385376,
},
["Projection Visual (Cosmetic)"] = {
385378,
},
["Stase arcanique"] = {
385379,
388852,
393315,
393321,
393441,
393442,
393446,
393448,
403586,
460162,
1244365,
1251164,
},
["Bond temporel"] = {
385384,
404977,
409464,
},
["Knockback Small [DNT]"] = {
385385,
},
["Invocation de l’éclaireuse Tomul"] = {
385388,
},
["Frappe aux jambes"] = {
385390,
},
["Hoquet temporel"] = {
385397,
},
["[DNT] Chance to Hiccup"] = {
385398,
},
["Destruction déchaînée"] = {
385399,
388804,
},
["Invocation de garde du khanat 1"] = {
385400,
},
["Correcteurs à décharge vitaux"] = {
385403,
385404,
393795,
},
["Inertie terrestre"] = {
385407,
},
["Ouille, ouille, ouille !"] = {
385409,
},
["Image rémanente"] = {
385414,
391309,
400745,
431875,
},
["Aspiration divine"] = {
385416,
385417,
},
["[DNT] Alter Time Poof Visual"] = {
385418,
},
["Assemblage d’orbe de défense"] = {
385419,
},
["Frénésie de brise-drake"] = {
385420,
385699,
},
["Sceau d’empressement"] = {
385425,
},
["Insaisissabilité"] = {
385427,
},
["[DNT] Defense Orb Creation"] = {
385428,
},
["Santé des arcanes"] = {
385429,
},
["Attaque de golem arcanique"] = {
385431,
},
["Effluve toxique"] = {
385442,
385451,
},
["Chance des arcanes"] = {
385444,
},
["Forge apprise !"] = {
385448,
385454,
},
["Alchimie apprise !"] = {
385452,
385453,
},
["Enchantement appris !"] = {
385455,
385458,
},
["Carte explosive"] = {
385456,
385651,
385697,
385698,
},
["Sword Rested on Shoulder [DNT]"] = {
385457,
},
["Ingénierie apprise !"] = {
385459,
385592,
},
["Herboristerie apprise !"] = {
385460,
385599,
},
["Storm Punch [DNT]"] = {
385461,
},
["Calligraphie apprise !"] = {
385465,
385596,
},
["Ping Warpcaster Delandra"] = {
385466,
},
["Invocation d’un wyrm de mana"] = {
385467,
},
["Embarquement dans la sautilleuse"] = {
385468,
},
["[DNT] Maintain Summons - Murloc Hopper"] = {
385470,
},
["Invocation de l’invocatrice dimensionnelle Délandra"] = {
385471,
},
["Démence délectable"] = {
385473,
},
["Nettoyage de quête"] = {
385474,
386068,
431759,
},
["Entendre raison…"] = {
385477,
},
["Transport du sanctuaire Ombragé à Lunedane désactivé [PERSONNEL]"] = {
385480,
},
["Repos sur arme"] = {
385485,
},
["[DNT] Summon - Murloc Hopper"] = {
385487,
},
["[DNT] Quest Complete: Send Event"] = {
385488,
},
["Lancer de gâteau pour dragonnet invoqué"] = {
385491,
},
["Rattrapage de cobalt"] = {
385494,
},
["Invocation de bombardier de tempête"] = {
385495,
},
["Tyr's Shield (Area Trigger)"] = {
385496,
},
["Drink Potion [DNT]"] = {
385497,
1251318,
1252032,
1304122,
},
["Tyr's Shield (Visual)"] = {
385498,
},
["[DNT] Position Script"] = {
385499,
},
["Création de carte : plaines d’Ohn’ahra"] = {
385500,
},
["[DNT] Timeline: Balakar Mystic"] = {
385502,
},
["Éveil des roches"] = {
385506,
385516,
386059,
386794,
},
["Souffle de Neltharion"] = {
385519,
385520,
},
["[DNT] Maruuk War Stomp AI Aura"] = {
385521,
},
["Dracthyr Reaction Ping Orgrimmar [DNT]"] = {
385522,
},
["Dracthyr Reaction Aura Orgrimmar [DNT]"] = {
385523,
},
["Miasme étrangleur"] = {
385527,
},
["Fishing (Nat Pagle Pole + Murloc  Bobber) [DNT]"] = {
385529,
},
["Cristaux explosifs"] = {
385530,
},
["Piaffement de sabots"] = {
385533,
392908,
},
["Aide de Célormu"] = {
385534,
385535,
},
["Tir de barrage incendiaire"] = {
385536,
385567,
385568,
448947,
448950,
448957,
448963,
1305865,
1310625,
},
["Tapionnuq Cuddles Kilpi [DND]"] = {
385550,
},
["Channel: Lava Ball (With Pool) (VISUAL HIGHER UP) [DNT]"] = {
385552,
},
["[DNT] Centaur Spirits Ultimate AI Aura"] = {
385554,
},
["Charge d’ours"] = {
385556,
385557,
385877,
385878,
},
["Frappes éoliennes"] = {
385559,
385560,
},
["Foudre concentrée"] = {
385561,
385563,
385564,
},
["[DNT] Cancel Centaur Ultimate AI Aura"] = {
385562,
},
["Près de Raszageth"] = {
385565,
},
["[DNT] Teera Repelling Wind AI Aura"] = {
385566,
},
["Prisons titanesques"] = {
385570,
},
["Fulgurance améliorée"] = {
385571,
},
["Frappe mortelle améliorée"] = {
385573,
},
["Orbe ancien"] = {
385578,
385579,
385781,
},
["Parchemin de sort illusoire : vent glaçant"] = {
385584,
},
["Parchemin de sort illusoire : jaillissement arcanique"] = {
385585,
},
["Joaillerie apprise !"] = {
385586,
385593,
},
["Travail du cuir appris !"] = {
385587,
385594,
},
["Minage appris !"] = {
385588,
385595,
},
["Dépeçage appris !"] = {
385589,
385597,
},
["Couture apprise !"] = {
385590,
385598,
},
["Tirer une fusée de signalisation"] = {
385602,
},
["Apprentissage de métier"] = {
385614,
},
["Parchemin de sort illusoire : brise tournoyante"] = {
385615,
},
["20% des points de vie"] = {
385617,
},
["Invocation de Primalistes"] = {
385618,
385630,
},
["Invocation de combattant primaliste"] = {
385619,
},
["Invocation de lanceur de sorts primaliste"] = {
385620,
},
["[DNT] A Gift for Miguel - Clean Up"] = {
385622,
385623,
},
["Eat a Marmoset [DNT]"] = {
385624,
},
["Auras de résolution"] = {
385633,
},
["Inconscience"] = {
385634,
393433,
395118,
413959,
1269489,
1270354,
},
["PvP Flare Gun (DNT)"] = {
385637,
385642,
385647,
385653,
},
["Auras de prompte vengeance"] = {
385639,
},
["Enemy Projection Visual (Cosmetic)"] = {
385640,
},
["[DNT/Unused] Present Jar"] = {
385654,
},
["Sommeil de Dragon"] = {
385656,
},
["Threat Ping"] = {
385661,
},
["Grâce d’Ohn’ahra"] = {
385665,
},
["Breuvage rajeunissant"] = {
385693,
},
["[DNT/Unused] Present Dagger"] = {
385694,
},
["Maîtrise du tir"] = {
385695,
},
["État de grâce"] = {
385696,
390148,
1246922,
1249540,
1331597,
},
["Crumbling Elemental [DNT]"] = {
385702,
412170,
},
["[DNT/Unused] Present Watering Can"] = {
385705,
},
["Création de carte : Thaldraszus"] = {
385708,
386308,
386311,
},
["Concentration intense"] = {
385709,
387336,
},
["Écho de tempête"] = {
385714,
1238873,
1238874,
1238875,
1238878,
},
["[DNT] Ping - Deathwing Dead"] = {
385715,
},
["Knockback Area Trigger Aura"] = {
385717,
},
["Maraude impitoyable"] = {
385718,
470068,
470070,
},
["Poches pleines à craquer"] = {
385720,
},
["Conjuration d’en-cas"] = {
385721,
},
["Tempête silencieuse"] = {
385722,
385727,
},
["Forcer la mort du boss élémentaire"] = {
385729,
},
["Invocation d’en-cas"] = {
385730,
},
["Aura de mort de boss élémentaire"] = {
385731,
},
["Swouch !"] = {
385732,
1257917,
},
["Kill Random Target"] = {
385733,
},
["Trait de vapeur"] = {
385734,
391948,
},
["Griffe-du-ciel caractérielle"] = {
385738,
},
["Exécution coordonnée"] = {
385739,
389879,
},
["Explosion ovine"] = {
385740,
},
["[DNT] Flight Over - Murloc Hopper"] = {
385741,
},
["Faim excédante"] = {
385743,
1253981,
},
["Cosmetic Lightning Beam"] = {
385744,
},
["[DNT] Cancel Summons - Murloc Hopper"] = {
385746,
},
["Always Malfunction (DNT)"] = {
385749,
},
["[DNT] Teleport Check - Murloc Hopper"] = {
385750,
},
["[DNT] Cancel Everything - Murloc Hopper"] = {
385751,
},
["Lancer de sanglier confit invoqué"] = {
385760,
},
["Création de carte : rivages de l’Éveil"] = {
385763,
386262,
386268,
391957,
},
["Appliquer un kaléidoscope gyroscopique"] = {
385766,
385768,
385770,
},
["Appliquer un pignon pour projectile à propulsion"] = {
385772,
385773,
},
["Furious Dragon Ping Djaradin"] = {
385780,
},
["Renversement de table"] = {
385782,
385790,
386206,
386214,
},
["Fourrure emmêlée"] = {
385786,
385787,
},
["[DNT] Permanent Feign Death"] = {
385788,
},
["Friandise invoquée"] = {
385789,
},
["Scalecracker Bonus Objective [DNT]"] = {
385791,
},
["Invocation d’émetteur de précipitations centralisées"] = {
385792,
},
["Channel: FlySitGround [DNT]"] = {
385801,
},
["Arc de chasse"] = {
385804,
391194,
391213,
391214,
391216,
391994,
},
["Tourbillon violent"] = {
385805,
388046,
},
["Téléportation vers Valdrakken"] = {
385808,
408574,
408746,
},
["Invocation d’É.G.I.D.E."] = {
385809,
385968,
385969,
},
["Frénésie redoutable"] = {
385810,
},
["Entaille aérienne"] = {
385812,
},
["Gravement malade"] = {
385815,
},
["Parchemin de sort illusoire : charme d’amour"] = {
385822,
},
["Parchemin de sort illusoire : orbe d’ombre"] = {
385823,
},
["Affichage de la modification d’énergie"] = {
385829,
},
["Send Event: Summon Mana Wyrm"] = {
385837,
},
["Captain Exposition Flavor [DNT]"] = {
385839,
},
["Bravoure des arcanes"] = {
385841,
},
["Égalisation arcanique"] = {
385844,
385845,
385846,
385847,
397091,
},
["Relâcher le poisson"] = {
385852,
392828,
},
["Lâcher de poisson en l’air"] = {
385853,
},
["Extra Button [DNT]"] = {
385854,
},
["[DNT] Professions Onboarding Skip"] = {
385855,
},
["[DNT] Personality Quiz Drop Aura"] = {
385858,
},
["Carreaux de poisson"] = {
385859,
385861,
386167,
386339,
386557,
},
["Exploisson toxique"] = {
385862,
},
["Forgetempête alertée"] = {
385863,
385866,
385873,
},
["Exploisson arcanique"] = {
385865,
},
["Bulle boueuse"] = {
385867,
},
["Charge des Azmurlocs"] = {
385869,
385870,
},
["[DNT] Azmurloc Charge Called"] = {
385872,
},
["[DNT] Summon Azmurloc - 3a"] = {
385874,
},
["[DNT] Summon Azmurloc - 3b"] = {
385875,
},
["[DNT] Summon Azmurloc - 3c"] = {
385876,
},
["Flèche fracturée"] = {
385879,
},
["Weekly Blocker Aura [DNT]"] = {
385880,
},
["Enseignements de la Moisson noire"] = {
385881,
},
["Assaut massif"] = {
385882,
},
["Maintenance"] = {
385883,
392331,
1227334,
1227335,
},
["Serre brèche-temps"] = {
385884,
},
["Dur comme fer"] = {
385888,
385890,
},
["Initié agité"] = {
385894,
385895,
385896,
},
["Dévastation terrestre"] = {
385898,
385913,
},
["Kill Credit: Injured Whelp Interact"] = {
385900,
},
["[DNT] Summon Companions"] = {
385901,
},
["Cœur fracturé de Krânombrel"] = {
385902,
432699,
},
["Maladie de cristal"] = {
385903,
433522,
433768,
433786,
},
["[DNT] Ready2HL Arms only"] = {
385904,
},
["Destruction des cristaux"] = {
385906,
},
["Sève"] = {
385908,
385932,
},
["Maintenir une pluie torrentielle"] = {
385910,
},
["Rempart éolien"] = {
385911,
},
["Maintenir une tempête de neige"] = {
385915,
},
["Piétinement tectonique"] = {
385916,
397219,
1228308,
},
["Moi et moi-même"] = {
385917,
},
["Grow and Image (DNT)"] = {
385918,
},
["Star de la danse"] = {
385919,
385921,
},
["Goliath alerté"] = {
385920,
385922,
385927,
},
["Flux de pouvoir"] = {
385923,
462309,
},
["[DNT] Murloc Pilot Attire"] = {
385924,
},
["Maintenir une tempête de sable"] = {
385926,
},
["Maintenir une pluie de cendres"] = {
385929,
},
["Explosion dévastatrice"] = {
385930,
400407,
400411,
401198,
},
["Fishing (Chief Telemancer Oculeth + Portal) [DNT]"] = {
385933,
},
["[DNT] RP Chat Bubble"] = {
385934,
424930,
424932,
424933,
424934,
424935,
435271,
436403,
441339,
443296,
443849,
445182,
446157,
450122,
463787,
469216,
469217,
469218,
469219,
1223636,
1226496,
1226902,
1226992,
1227101,
1227169,
1231780,
1231985,
1232092,
1232455,
1232602,
1232656,
1232658,
1232977,
1233294,
1233648,
1233696,
1233816,
1238955,
1239291,
1243688,
1243730,
1243750,
1247302,
1249978,
1250017,
1250018,
1250030,
1250245,
1260895,
1260920,
1260924,
1260925,
1277478,
1277481,
1278075,
1278077,
1278080,
1278801,
1278988,
1279620,
1289318,
1295012,
},
["[DNT] Injured Kneeling"] = {
385935,
},
["[DNT] Apply Aura"] = {
385936,
388208,
433980,
439485,
440453,
},
["Voyage par portail"] = {
385938,
386435,
392960,
},
["Escorter Couic"] = {
385941,
},
["Projectile Propulsion Pinion Windup (DNT)"] = {
385943,
},
["Spawn Chest Missile [DNT]"] = {
385944,
},
["Pic-marteleur"] = {
385945,
},
["Mrltrgglgl Flmrgle"] = {
385947,
385950,
},
["Barrière de dissipation"] = {
385955,
},
["Portail vers l’entrée du caveau d’Azur"] = {
385961,
},
["Cosmetic - SitGround and WAGuard03 Breakable"] = {
385962,
},
["Cosmetic - Kneel and Channel - Green"] = {
385964,
},
["[DND] Telemantic Fishing"] = {
385967,
},
["Imprégnation : givre"] = {
385972,
},
["Infection tellurique"] = {
385975,
},
["Vortex de tonnerre"] = {
385978,
385980,
385986,
},
["Malédiction de vieillesse"] = {
385979,
386078,
1290985,
},
["Imprégnation : terre"] = {
385982,
},
["Imprégnation : putréfaction"] = {
385984,
},
["Imprégnation : Titan"] = {
385985,
},
["Effusion d’arcana"] = {
385987,
386177,
390321,
390324,
390486,
390489,
390499,
390501,
390505,
390509,
390525,
390527,
390564,
390566,
405266,
405268,
},
["Transition phase"] = {
385989,
441425,
},
["[DNT]Strunraan's Tempest"] = {
385991,
387742,
},
["Amélioration de vitesse de Piaffement de sabots"] = {
385992,
},
["Oculaire révélateur"] = {
385993,
},
["Œil de Dragon révélateur"] = {
385994,
385996,
},
["Résonance inexorable"] = {
386000,
386001,
386087,
433772,
},
["Contre-résonance"] = {
386002,
},
["Défense inexorable"] = {
386003,
433770,
},
["Invocation de garde du khanat 2"] = {
386004,
},
["Invocation de garde du khanat 3"] = {
386005,
},
["Trigger Self and Summons + Phase Shift"] = {
386006,
},
["Planche de surf gorloc"] = {
386010,
386048,
},
["Spécialisation Bouclier"] = {
386011,
},
["Invocation d’une rafale"] = {
386015,
},
["Dispersion violente"] = {
386018,
386019,
386021,
},
["Rafale instable"] = {
386022,
},
["Défenses persistantes"] = {
386027,
},
["Déguisement de requin"] = {
386032,
},
["Un requin !"] = {
386036,
},
["Cancel Quest Auras [DNT]"] = {
386038,
},
["Poissons"] = {
386043,
},
["Kill Credit: Otter [DNT]"] = {
386044,
},
["Phase Disqualifier"] = {
386047,
},
["Imprégnation de masse"] = {
386050,
},
["Combat Phase 2 Aura"] = {
386052,
},
["Don de l’enfant"] = {
386054,
},
["[DNT] Summon Bronze Crystal Chunks - 4b"] = {
386055,
},
["S.A.V.I.O.R. Sass (DNT)"] = {
386062,
},
["[DNT] Maruuk Frightful Roar AI Aura"] = {
386064,
},
["Aura Kill [DNT]"] = {
386065,
},
["Collecte d'épines"] = {
386066,
},
["Ping d’invocation pour faire disparaître les créatures invoquées"] = {
386069,
},
["Invocation de nourriture draconique"] = {
386072,
},
["Charge de bouclier améliorée"] = {
386073,
},
["Channel: Storm to Targets [DNT]"] = {
386074,
},
["Storm Stunned [DNT]"] = {
386080,
},
["[DNT] Validate on Boat"] = {
386083,
},
["[DNT] Ballistae Kill Credit"] = {
386086,
},
["Gâteau pour Dragonnet"] = {
386089,
},
["Énergie en expansion"] = {
386090,
},
["[DNT] Teera Stop Jumping AI Aura"] = {
386091,
},
["Résonateur inexorable"] = {
386092,
432995,
433759,
},
["Création de conversation"] = {
386093,
},
["Soulever Flambec"] = {
386094,
},
["Invocation de croc-de-Titan féroce insaisissable"] = {
386098,
},
["Invocation de lézard des tempêtes insaisissable"] = {
386099,
},
["Summon Expanding Bunny"] = {
386100,
},
["Marque de la Harpie"] = {
386102,
386103,
},
["Tome perdu de Tyr"] = {
386104,
},
["Malédictions d’affaiblissement"] = {
386105,
},
["Mod Scale +25% [DNT]"] = {
386109,
},
["Foulée diabolique"] = {
386110,
},
["Invocation de dracamandre eaux-profondes insaisissable"] = {
386114,
},
["Bâton de la préhistoire"] = {
386115,
},
["Restrained - Radza (DNT)"] = {
386117,
},
["Invocation de saboteur"] = {
386119,
386125,
386126,
386320,
386747,
386748,
394943,
},
["Primalist Binding Eagle [DNT]"] = {
386123,
},
["Sparring Aura: DragonSpit (from Victim) [DNT]"] = {
386140,
},
["Proto-whelp Torment Rabbit [DNT]"] = {
386142,
},
["Invocation de proto-terreur-du-ciel insaisissable"] = {
386143,
},
["Create Letter [DNT]"] = {
386145,
449299,
},
["Invocation de nourriture de masse"] = {
386146,
},
["Énergie dévorée"] = {
386148,
},
["Invocation de vorquin hante-falaise insaisissable"] = {
386151,
},
["Lire les runes"] = {
386161,
386169,
386171,
386189,
386190,
},
["Transfert d’arcana"] = {
386162,
},
["Invocation de piquepétale florissant insaisissable"] = {
386166,
},
["Maîtriser l’esprit"] = {
386170,
},
["Bombes de mana"] = {
386173,
},
["Entraînement annihiléen"] = {
386174,
386176,
},
["Idole de piaffement"] = {
386175,
},
["Contrôle de la zone"] = {
386183,
},
["[DNT]Dapper"] = {
386184,
387454,
424711,
},
["Connaissance démoniaque"] = {
386185,
},
["[DNT] Tell Summoner to Shoot Bird"] = {
386186,
},
["Eagle Bound By Primalist [DNT]"] = {
386191,
},
["Ouverture du réceptacle"] = {
386193,
},
["Tir rapide de Nesingwary"] = {
386197,
},
["Acier gangrené"] = {
386200,
},
["Mana corrompu"] = {
386201,
},
["Eagle Free of Primalist [DNT]"] = {
386205,
},
["Préparer de l’encens"] = {
386212,
},
["Caverneux"] = {
386215,
},
["[DNT] Answer Correct"] = {
386218,
},
["Dérivation de puissance"] = {
386220,
387592,
389103,
},
["Tormented [DNT]"] = {
386221,
},
["Gourdin foudroyant"] = {
386227,
386228,
},
["Extraction primordiale : feu"] = {
386230,
},
["Crossing Fate - Quest Launch [DNT]"] = {
386231,
},
["Rugissement vibrant – TEST"] = {
386235,
},
["2h Combat Ready - Quest Vis (DNT)"] = {
386236,
},
["Carrying Slyvern Kits [DNT]"] = {
386238,
},
["It's Just A Coin, What Could it Cost? - Quest Launch [DNT]"] = {
386241,
},
["Invocation de gardien d’âmes"] = {
386244,
386256,
1264329,
},
["Nettoyage de carapace"] = {
386249,
},
["Caverneux libéré"] = {
386250,
},
["Entraînement shikaar"] = {
386257,
},
["Carquois de roquettes parfaitement sûres"] = {
386260,
386299,
386305,
},
["Rempart de tempête"] = {
386263,
386287,
},
["Combustion d’âme"] = {
386265,
},
["Morceaux de poisson salé"] = {
386267,
386278,
},
["Roquette parfaitement sûre"] = {
386271,
386298,
386302,
},
["Colère titanesque"] = {
386272,
397870,
},
["[DNT] Honey Plum Visual (LQM)"] = {
386280,
},
["[DNT] Summon Honey Plum"] = {
386281,
386314,
},
["Kit Auras Removed [DNT]"] = {
386282,
},
["Catalyse"] = {
386283,
399241,
},
["Puissance du champion"] = {
386284,
386286,
},
["Slyvern Kit Jump [DNT]"] = {
386288,
},
["Convocation brûlante"] = {
386289,
386291,
},
["[DNT] Releasing"] = {
386290,
},
["Explosion de roquette parfaitement sûre"] = {
386296,
386297,
386301,
},
["Création de carte : la travée d’Azur"] = {
386300,
386303,
386307,
},
["Bénédiction de Mérithra"] = {
386304,
386326,
394704,
1256577,
1256579,
1256581,
1256682,
1256688,
1256689,
},
["Explosion de barrière"] = {
386310,
398186,
},
["Barrière explosive"] = {
386312,
400977,
400978,
400979,
400980,
},
["Curiosité du félin"] = {
386318,
395172,
},
["[DNT] Cancel Blessing of Merithra"] = {
386321,
},
["« Visée »"] = {
386325,
},
["Illusion de sable"] = {
386334,
},
["Hit Self With Fruit [DNT]"] = {
386343,
},
["Regard de l’inquisitrice"] = {
386344,
386401,
386402,
386448,
386454,
388067,
388068,
},
["Revealed [DNT]"] = {
386345,
},
["Héritage d’onyx"] = {
386348,
},
["[DNT] Collect Honey Plum"] = {
386351,
},
["Iridescence : rouge"] = {
386353,
},
["Convocation sismique"] = {
386354,
386370,
},
["Bidule"] = {
386356,
},
["Marée de sang"] = {
386357,
},
["Vertex Color Black (100%) [DNT]"] = {
386359,
},
["Polymorphic Encyclopedia Cosmetic"] = {
386362,
393779,
},
["Channel: Read Floating Book (Dragon) Inherits Effects [DNT]"] = {
386369,
},
["Illusion arcanique"] = {
386372,
},
["Choix d’un 4e pouvoir d’arcana sauvage"] = {
386373,
},
["Fulmination !"] = {
386374,
},
["Convocation foudroyante"] = {
386375,
386376,
},
["Générer un trou de wyrm"] = {
386379,
},
["Prendre la vague"] = {
386382,
},
["Portail vers un lieu indéterminé !"] = {
386384,
448127,
1247405,
},
["Portail vers les rivages de l’Éveil"] = {
386385,
393331,
393335,
},
["Portail vers les plaines d’Ohn’ahra"] = {
386386,
},
["Portail vers Thaldraszus"] = {
386388,
},
["Œil de l’inquisitrice"] = {
386389,
},
["Portail vers la région active"] = {
386390,
},
["Mort de l’illusion de sable"] = {
386391,
},
["Fishing (Mysterious Fisher Pole + Default  Bobber) [DNT]"] = {
386392,
},
["Yeux de l’inquisitrice"] = {
386393,
386396,
},
["Vétéran aguerri"] = {
386394,
386397,
456447,
457965,
457966,
},
["Destruction d’objet : réceptacle d’arcana énergisé"] = {
386395,
},
["Iridescence : bleue"] = {
386399,
399370,
},
["Dragonwhelp Carry Dragonfruit [DNT]"] = {
386406,
},
["Dragonwhelp Wear Hat: Explorer's League [DNT]"] = {
386407,
},
["Piperlan"] = {
386412,
},
["Poisson épicé"] = {
386413,
386420,
},
["Assortiment d’algues"] = {
386414,
386421,
},
["Gros bout de graisse"] = {
386415,
386422,
},
["Célèbre thé de Nappa"] = {
386416,
386423,
},
["Lait d’épaulard bouillant"] = {
386417,
386424,
},
["Charanchois"] = {
386418,
386425,
},
["Petit os de léviathan"] = {
386419,
386426,
},
["[DNT] Teera Energize"] = {
386428,
},
["[DNT] Maruuk Energize"] = {
386429,
},
["Saison du frai"] = {
386430,
},
["[DNT] Centaur Spirits Max Energy Aura"] = {
386431,
},
["Choix de technique de Granyth"] = {
386432,
},
["Aura de Chant-du-vent"] = {
386433,
},
["Suivi de baliste"] = {
386434,
},
["Convocation glaciale"] = {
386440,
386661,
},
["Festin tribal"] = {
386441,
},
["Magma bouillant"] = {
386443,
},
["Ballista Bolt VFX [DNT]"] = {
386450,
},
["Proto-wyrm couvegrive"] = {
386452,
},
["Téléportation par générateur de trou de wyrm"] = {
386453,
},
["Transport de prunes au miel"] = {
386458,
},
["[DNT] Spawn Honey Plum Randomly Nearby"] = {
386472,
},
["Déferlement primordial"] = {
386474,
387622,
396484,
408686,
},
["Éruption violente"] = {
386477,
386478,
},
["Doigt piqué !"] = {
386481,
},
["KC: Destroy Totem Placed [DNT]"] = {
386484,
},
["Portails d’accès antiques"] = {
386485,
},
["Kill Credit: Repair the Statue"] = {
386487,
},
["Administration de remède"] = {
386489,
},
["Étincelles arcaniques"] = {
386492,
},
["Rune arcanique"] = {
386493,
},
["Jackpot arcanique"] = {
386494,
},
["Viser avec la baliste"] = {
386496,
},
["Suite du destin"] = {
386497,
},
["Gros Kinook"] = {
386505,
},
["10.0 - FX Test -  Breath MaxA"] = {
386506,
},
["Canard musical mécanique"] = {
386508,
},
["Destroy Wagon [DNT]"] = {
386512,
},
["Arcana critique"] = {
386513,
},
["Consommation arcanique"] = {
386515,
386516,
},
["[DNT] Interrupt Immunity"] = {
386517,
},
["Assez !"] = {
386518,
386520,
},
["[DNT] Ch 4 - Combat Phase Aura Negate"] = {
386519,
},
["Orchestrion du canard musical"] = {
386522,
},
["[DNT] EAB Add"] = {
386524,
},
["Bond d’effacement"] = {
386526,
386536,
},
["Fractaliseur de matière fatidique"] = {
386528,
},
["[DNT] Change Companion Color"] = {
386529,
},
["Baliste tueuse de Dragons"] = {
386530,
386538,
},
["[DNT] EAB Area Trigger"] = {
386531,
},
["Fléau en éveil"] = {
386546,
386549,
},
["[DNT] Frost Shield"] = {
386550,
},
["[DNT] Summon Teera Vehicle"] = {
386552,
},
["Aura des roches"] = {
386554,
},
["Portail d’éclair"] = {
386555,
},
["Ascension de tempête"] = {
386558,
},
["Taïvan chevauché"] = {
386560,
},
["Bâton d’exploration chevronnée – Hâte"] = {
386570,
},
["Bâton d’exploration chevronnée (proc)"] = {
386572,
},
["Bouton Appliquer le harpon"] = {
386573,
},
["Choix Essences arcaniques"] = {
386574,
},
["Lubbins"] = {
386575,
},
["[DNT] Reaching Enflightenment"] = {
386576,
392965,
},
["En plein entraînement"] = {
386578,
389616,
},
["Bouton Retirer le harpon"] = {
386580,
},
["[DNT] Get out of the Pot"] = {
386590,
386591,
386938,
},
["[DNT] Teera Exit Vehicle Spell"] = {
386592,
},
["Amulette à plume cendrée"] = {
386599,
386605,
},
["Courroux diabolique"] = {
386601,
386702,
},
["Invocation de stalactite"] = {
386602,
},
["Bzzzzt"] = {
386607,
},
["Primalist Binding Ohn'ahra [DNT]"] = {
386616,
},
["Pacte désespéré"] = {
386619,
},
["Âmes aimables"] = {
386620,
386621,
},
["Plume cendrée"] = {
386622,
450813,
},
["Réveil glaçant"] = {
386623,
386624,
},
["Grésil froid"] = {
386625,
},
["Cosmetic: Slow Fly (20%) [DNT]"] = {
386626,
},
["Challenge Defender [DNT]"] = {
386629,
},
["Invocation de totem de purification"] = {
386636,
},
["Keep Totem Handy [DND]"] = {
386637,
412503,
},
["Parchemin de sort illusoire : torrent aquatique"] = {
386638,
},
["Corps purifié"] = {
386639,
},
["Turning the Wheel - Quest Launch [DNT]"] = {
386641,
},
["Fate's Finale - Quest Launch [DNT]"] = {
386642,
},
["Discard Totem [DND]"] = {
386643,
},
["Bannir supérieur"] = {
386651,
},
["Sombre traité"] = {
386659,
},
["Ramasser une aura de véhicule"] = {
386663,
},
["Ichor des diables"] = {
386664,
},
["Bricolage : amplificateur de polarité"] = {
386667,
},
["[DNT]Centaur Spirits Fight Area Visual"] = {
386668,
},
["Afflux atmosphérique"] = {
386669,
386673,
386706,
},
["Grenade gluante EV-Lan"] = {
386670,
387903,
392614,
392615,
},
["Maintien de polarité"] = {
386674,
},
["Chronoéclair"] = {
386675,
},
["Fishing (Abu'Gar Pole + Boat Bobber) [DNT]"] = {
386676,
},
["Activation d’aimant"] = {
386681,
},
["[DNT]Lord Basilton Summon Zone Aura Version"] = {
386683,
},
["[DNT]Lord Basilton Guardian Zone Aura Version"] = {
386684,
},
["Donation régulière"] = {
386686,
},
["Unité shikaar"] = {
386687,
},
["Pacte de gloutonnerie"] = {
386689,
},
["[DNT] Trade Duck for Orchestrion"] = {
386695,
},
["Déferlement de glace"] = {
386700,
1291706,
},
["[DNT] 10FX Ice Beam"] = {
386703,
},
["Convocation primordiale"] = {
386707,
386755,
386766,
386774,
386824,
396480,
396491,
396498,
396505,
},
["Fire Wall [DNT]"] = {
386710,
},
["Tête de poisson"] = {
386717,
386764,
},
["Comme un Bœuf"] = {
386725,
},
["[DNT] 10FX Ice Beam -> STATE_OMNI"] = {
386727,
},
["Nourrir Bœuf"] = {
386728,
},
["En-cas pour Bœuf"] = {
386729,
},
["Wounded Centaur [DNT]"] = {
386736,
},
["Hyper impact"] = {
386737,
386808,
},
["Aura de bébé loutrèke"] = {
386740,
},
["Vents polaires"] = {
386741,
386743,
},
["[DNT] Summon Rift - 5a - Arakkoa"] = {
386742,
},
["Chair de poisson"] = {
386750,
386767,
},
["[DNT] Summon Rift - 1c - Quillboar"] = {
386751,
},
["[DNT] Summon Rift - 5b - Arakkoa + Timeling"] = {
386753,
},
["Aimantation"] = {
386756,
386773,
},
["Corps de poisson"] = {
386758,
386769,
},
["Froid glacial"] = {
386763,
386770,
394255,
431772,
},
["Brute cuirasaure – familier"] = {
386772,
},
["[DNT] Spawn Kazoo Orchestrion"] = {
386779,
},
["Porte un bébé loutrèke déshydraté"] = {
386780,
},
["Cristal explosif"] = {
386783,
},
["Poser le bébé loutrèke déshydraté"] = {
386784,
386788,
},
["Poser le bébé loutrèke hydraté"] = {
386789,
},
["B.A.C."] = {
386793,
},
["Transfert primordial"] = {
386795,
},
["Channel: Carry Explorers League Supplies (Crate,Barrel,Jug,Scrolls) [DNT]"] = {
386797,
},
["Couardise contagieuse"] = {
386798,
386799,
386800,
},
["Force des montagnes"] = {
386801,
},
["Apparition de créature cachée – Évènement 001"] = {
386803,
},
["50% de points de vie"] = {
386804,
},
["Transport de rusardeau"] = {
386805,
},
["Nitro-survolteurs surchargés"] = {
386806,
},
["Pointes d’acier pénitent"] = {
386818,
388293,
388294,
388400,
},
["Vision d’âme fracturée"] = {
386820,
388297,
388299,
388388,
388403,
388414,
},
["Poignée de la reine condamnée"] = {
386821,
388285,
388390,
388391,
388408,
388415,
},
["Barrières énergisées"] = {
386827,
386828,
},
["Event [DNT]"] = {
386829,
386830,
},
["[DNT]Assisting"] = {
386832,
},
["Channel: Hammer Molten Ore in Tongs (DWARF MALE) [DNT]"] = {
386834,
},
["Défi du bélier"] = {
386846,
},
["Net Placed Controller [DNT]"] = {
386847,
},
["Abonnement de Brise-monde"] = {
386848,
},
["[DNT] Talking Head Conversation 1"] = {
386851,
},
["[DNT] Talking Head Conversation 2"] = {
386852,
},
["[DNT] Talking Head Conversation 3"] = {
386853,
},
["[DNT] Talking Head Conversation 4"] = {
386854,
},
["Victime transie jusqu’aux os"] = {
386855,
},
["[DNT] Talking Head Conversation 5"] = {
386856,
},
["[DNT] Talking Head Conversation 6"] = {
386857,
},
["Apparition de créature cachée – Évènement 002"] = {
386862,
},
["Work on Molten Ore (Dwarf Male) [DNT]"] = {
386863,
386926,
386935,
386939,
419565,
1217587,
},
["Serviteur courroucé"] = {
386864,
},
["Jus empoisonné"] = {
386866,
387348,
393859,
393861,
},
["Gangrésilience"] = {
386869,
},
["Compagnon brutal"] = {
386870,
},
["[DNT] Necromancy Cosmetic Aura"] = {
386871,
386882,
},
["Gain d’énergie passif"] = {
386873,
387593,
},
["Manadrain"] = {
386886,
386892,
},
["Rascasse dos-gelé"] = {
386888,
386893,
},
["Charu-varu"] = {
386889,
386894,
},
["Poisson-gourdin"] = {
386890,
386895,
},
["Blennie lakkamuk"] = {
386891,
386896,
},
["Déblocage de filet supplémentaire"] = {
386897,
},
["Net 04 Timer Aura [DNT]"] = {
386904,
},
["Vider la boîte"] = {
386906,
},
["Oui, chef !"] = {
386907,
386908,
},
["Frapper une pierre"] = {
386909,
},
["Nuage d’éruption de tempête"] = {
386912,
},
["Totems d’éruption de tempête"] = {
386915,
},
["Corruption déchirante"] = {
386922,
},
["Channel: Work on Molten Ore (Dwarf Male) [DNT]"] = {
386924,
},
["[DNT] Play Kazoo Song"] = {
386925,
},
["Remuer la soupe"] = {
386933,
386934,
},
["Déblocage"] = {
386936,
1239225,
},
["L’enclume et le bâton"] = {
386937,
},
["[DNT] Bakar Pet"] = {
386944,
},
["Annulation d’Empaler"] = {
386952,
},
["Bond de canard"] = {
386955,
387030,
},
["Gratitude des vents"] = {
386960,
386961,
},
["Sainte croisade"] = {
386967,
403665,
},
["Annuler l’ordre de Taïvan"] = {
386970,
},
["[DNT] Impact"] = {
386983,
1321838,
},
["Amitié éolienne"] = {
386984,
},
["Kopo"] = {
386985,
},
["Cosmetic - Holding a Tiny Stick"] = {
386987,
},
["Pression de la vapeur !"] = {
386989,
387008,
387451,
},
["Pression de l’eau !"] = {
386990,
387163,
387507,
},
["Exhalaison toxique"] = {
386994,
},
["Cancel Aura - upon quest abandon [DNT]"] = {
386996,
},
["Pacte de la mère des diablotins"] = {
387001,
387003,
387005,
387032,
387541,
},
["Crachat de putréfaction"] = {
387006,
},
["Cosmetic - Throw Stick [DNT]"] = {
387007,
},
["Impulsion de détection du personnage-joueur"] = {
387010,
},
["[DNT] Area Trigger - Flavor Conversation Template"] = {
387015,
},
["Sombre moisson"] = {
387016,
387018,
1257052,
1257056,
1257065,
1270426,
},
["Tirer le Centaure"] = {
387020,
},
["Fléchette de vent"] = {
387021,
},
["Tirer le Centaure – rayon"] = {
387031,
},
["[DNT] Awakened"] = {
387033,
},
["[DNT] Area Trigger - Flavor Conversation - Gelikyr Post - Flight Master"] = {
387034,
},
["Tourbillon brûlant"] = {
387037,
},
["Fureur des Nokhuds"] = {
387039,
389947,
},
["Pacte annihiléen"] = {
387042,
1270693,
},
["Ferveur ardente"] = {
387044,
},
["Dépit annihiléen"] = {
387048,
},
["Libération de Dragonnets"] = {
387051,
},
["Porter un poulain"] = {
387053,
},
["Repas de crabe"] = {
387054,
},
["Mob Channel[DNT]"] = {
387055,
},
["Poser le poulain"] = {
387057,
},
["Pacte des Érédars"] = {
387061,
387062,
1270695,
},
["Coup des arcanes"] = {
387067,
422813,
},
["Sac de vents furieux"] = {
387068,
387094,
387117,
388239,
},
["Autorité bienveillante"] = {
387069,
},
["Étreinte du feu"] = {
387072,
},
["Autorité austère"] = {
387074,
},
["Crescendo torturé"] = {
387075,
387077,
387079,
},
["Autorité"] = {
387076,
},
["Arrêter"] = {
387078,
407845,
},
["Dessin du grand démoniste"] = {
387084,
},
["Immolation améliorée"] = {
387093,
},
["Écraser le pagure coquille-amère"] = {
387104,
},
["Aura pagures coquille-amère"] = {
387105,
},
["[DNT] Supplies Destroyed"] = {
387107,
1272250,
},
["Invocation de Pilote"] = {
387114,
},
["Invocation de Jais"] = {
387115,
},
["Invocation de Zinzin"] = {
387116,
},
["Démarrer une conversation, 1A et 1B terminés"] = {
387119,
408249,
},
["Démarrer une conversation, 1A et 1B acceptés"] = {
387120,
},
["Barrière invoquée"] = {
387122,
},
["[DNT] Instakill Rider"] = {
387126,
},
["[DNT] Teera Weapon Visual"] = {
387128,
},
["[DNT] Maruuk Weapon Visual"] = {
387129,
},
["Invocation de lances"] = {
387131,
387132,
387133,
},
["Thon frimageoire pourri"] = {
387136,
},
["Déplacement de poutre lourde"] = {
387137,
},
["Annuler le déplacement des débris lourds"] = {
387138,
},
["Déplacement de poutre"] = {
387139,
},
["Étoffe-du-temps tissée"] = {
387140,
393818,
393993,
},
["Fragment temporel"] = {
387141,
},
["Temps libéré"] = {
387142,
},
["Surcharge totémique"] = {
387145,
387146,
387147,
387148,
},
["Sol gelé"] = {
387149,
387150,
1306353,
},
["Dévastation glaciale"] = {
387151,
387152,
},
["Contact de la lance !"] = {
387155,
},
["Ritualiste émérite"] = {
387165,
},
["Feu démoniaque ardent"] = {
387166,
},
["Faveur des congrégations"] = {
387168,
387169,
387617,
},
["Héritage empyréen"] = {
387170,
387178,
387441,
1241358,
},
["Braises diaboliques"] = {
387173,
},
["Steamy [DNT]"] = {
387175,
},
["Poser le bufflacien épuisé"] = {
387182,
},
["Faire rouler le bufflacien"] = {
387183,
},
["Dériveur à bulles"] = {
387188,
},
["[DNT] Bone Piles Visual"] = {
387190,
},
["Frappe d’enracinement"] = {
387192,
},
["Gravure des vents"] = {
387193,
387194,
},
["Courroux du bourreau"] = {
387196,
1265570,
1265575,
},
["[DNT] Brazier Visual"] = {
387197,
},
["Faveur grandiose"] = {
387198,
},
["Tempête de Strunraan"] = {
387199,
},
["Étincelle de sauvagerie"] = {
387201,
},
["Réveil intense"] = {
387202,
},
["[DNT] Self Heal 100%"] = {
387203,
},
["Invocation de Sélénin"] = {
387204,
},
["Bec lacérant"] = {
387205,
},
["Prélèvement"] = {
387206,
387562,
389052,
1244330,
1244510,
1244511,
1245248,
},
["[DNT] Necro Ash Visual"] = {
387213,
},
["[DNT] Area Trigger - Flavor Conversation - Gelikyr Post - Inn - Expedition Trio"] = {
387214,
},
["[DNT] Hidden Damage Reduction"] = {
387215,
},
["Choc aquatique"] = {
387216,
},
["Accélération de bronze"] = {
387222,
},
["Vent soigneur"] = {
387224,
391542,
394806,
},
["Robustesse primordiale"] = {
387225,
},
["Ping commentaire"] = {
387226,
},
["Mouvements fluides"] = {
387230,
},
["Armoredon tempeste-grêle"] = {
387231,
},
["Trait de rêve"] = {
387232,
397300,
419520,
419521,
425290,
425291,
1251266,
},
["Apprentissage des escales"] = {
387233,
},
["Croissance subite"] = {
387236,
391837,
},
["Foulée gracieuse"] = {
387240,
},
["Apply Visual Until Canceled"] = {
387242,
},
["Mrgl Grgl"] = {
387243,
},
["Trouble"] = {
387248,
441224,
460927,
},
["Vitalité détournée"] = {
387250,
387260,
},
["Appel du tsunami"] = {
387253,
},
["Sortie gracieuse"] = {
387254,
387256,
},
["Brise la glace…"] = {
387258,
},
["En rogne"] = {
387262,
473165,
},
["Éruption flétrie"] = {
387264,
454588,
},
["Armes naturelles"] = {
387267,
},
["Héritage de Frimarra"] = {
387270,
},
["Tauren Female - Holding Duck [DNT]"] = {
387272,
},
["Visionnaire malveillant"] = {
387273,
453233,
},
["Throw Infused Egg [DNT]"] = {
387274,
},
["Incarnation du chaos"] = {
387275,
},
["Frappe de fusion"] = {
387277,
},
["Bouton Appliquer le moulinet"] = {
387292,
1263606,
},
["Âme hantée"] = {
387301,
387310,
},
["Lancer de noyau élémentaire"] = {
387309,
},
["Récupération de tissu des îles aux Dragons"] = {
387313,
392396,
},
["Feu écarlate"] = {
387315,
},
["Chaleur de rubis"] = {
387316,
391896,
},
["Frappe hébétante"] = {
387341,
387344,
},
["Pointe tectonique"] = {
387343,
398012,
},
["Diablotins liés par le sang"] = {
387349,
},
["Flamme écarlate"] = {
387352,
394275,
},
["Turn-In Ping Summons [DNT]"] = {
387358,
},
["Viande pour la soupe"] = {
387361,
387367,
387370,
},
["Globule imprégné"] = {
387362,
387363,
387466,
387469,
387472,
387474,
},
["[DNT] Meat Explosion"] = {
387364,
387365,
404312,
},
["[DNT] Gravelord Safety Area Visual"] = {
387372,
},
["[DNT] Maruuk RP Visual"] = {
387374,
},
["Tête de harpon en sérévite"] = {
387375,
},
["[DNT] Teera RP Visual"] = {
387376,
},
["[DNT] Cancel Aura - Time Traveling"] = {
387378,
},
["[DNT] Cancel Aura - Cooling Off"] = {
387380,
},
["Montage de tonnelle"] = {
387382,
398327,
398328,
398329,
},
["Pierre en fusion"] = {
387388,
389423,
},
["[DNT] Gracus' Children"] = {
387389,
},
["Autolevel up to 68 (DNT)"] = {
387404,
},
["Annuler l’incantation de Conduire véhicule : Dragonnet affamé"] = {
387405,
},
["Terre éruptive"] = {
387410,
395056,
395057,
428092,
428094,
428100,
},
["[DNT] Sewing Hat"] = {
387415,
},
["Buff Clearer [DNT]"] = {
387421,
},
["Éveil d’esprits"] = {
387428,
387438,
},
["Rugissement profanateur"] = {
387429,
387440,
},
["Concordat gangrené"] = {
387432,
387437,
},
["Force des îles"] = {
387433,
},
["[DNT] Ping Soldiers to Final Locations"] = {
387443,
},
["[DND] Balloon Control"] = {
387444,
},
["Chef du gang des diablotins"] = {
387445,
387458,
1250768,
1250772,
},
["[DNT]Falling Water - Targeting"] = {
387446,
},
["C.H.A.I.S.E."] = {
387447,
},
["Rappel historique"] = {
387448,
387449,
387453,
387498,
},
["[DNT] Summon Falling Water"] = {
387450,
387470,
},
["Appât tempétueux polyvalent"] = {
387459,
387460,
387461,
},
["Grandes dents acérées"] = {
387473,
},
["Arraché du portail"] = {
387485,
},
["Chiens de guerre"] = {
387488,
},
["Teleport to Safe Loc (DNT)"] = {
387489,
387499,
387505,
},
["Armes antoréennes"] = {
387494,
387496,
1250921,
1251000,
},
["Protocole de défense"] = {
387497,
},
["Traction de tripes"] = {
387500,
416159,
},
["Rayon de Traction de tripes"] = {
387503,
416160,
},
["Frappe en rafales"] = {
387504,
454687,
},
["Poisson pour la soupe"] = {
387511,
387514,
387515,
387516,
387517,
387518,
},
["Pluie de viande"] = {
387513,
},
["[DNT] Otter on Head"] = {
387519,
},
["Pas furtif"] = {
387520,
},
["Retour au livre"] = {
387523,
392557,
},
["Volonté de Ner’zhul"] = {
387526,
421970,
},
["Spell [DNT]"] = {
387527,
388493,
399723,
399724,
399725,
399726,
401511,
463930,
1223232,
1223245,
1225379,
1225663,
1226510,
1226513,
1226514,
1226522,
1226523,
1226524,
1226526,
1226540,
1226629,
1226631,
},
["Peau réflectrice"] = {
387528,
387529,
},
["Bathoras makes potion [DNT]"] = {
387531,
},
["Bathoras holding potion [DNT]"] = {
387532,
},
["Kolgar holding gem [DNT]"] = {
387533,
391418,
},
["Animation de la terre"] = {
387534,
},
["[DNT]Summon Meat"] = {
387536,
416188,
420228,
},
["Commandement infernal"] = {
387549,
387552,
},
["Réveil violent"] = {
387550,
387553,
387558,
397213,
},
["Défense territoriale"] = {
387554,
473066,
473096,
473110,
},
["Waterbolt: Target Selector [DNT]"] = {
387555,
},
["Globules imprégnés"] = {
387559,
388610,
388619,
},
["Vapeurs mystiques"] = {
387564,
},
["Déluge concentré"] = {
387571,
},
["Trancheuse qalashi"] = {
387572,
},
["Pilotage de gyrocoptère gobelin"] = {
387575,
387577,
},
["Ambition de Gul’dan"] = {
387578,
387590,
},
["Give Earned Week 1 Credit"] = {
387586,
},
["Dummy ping - pings shrine invis bunny to start precast vfx [DNT]"] = {
387591,
},
["Poignée de harpon en arbre-de-fer renforcée"] = {
387594,
},
["Éruption nécrotique"] = {
387608,
387609,
387610,
387611,
387612,
395032,
416267,
417404,
474084,
474085,
474087,
474152,
1216242,
1225377,
},
["Chant des morts"] = {
387614,
396376,
},
["Torsade des morts"] = {
387615,
387616,
1252586,
1252631,
},
["Vent putréfiant"] = {
387629,
436841,
},
["Brûlure d’âme : Drain de vie"] = {
387630,
394810,
},
["Admiration irrésistible"] = {
387631,
},
["Brûlure d’âme : Cercle démoniaque"] = {
387633,
},
["Brûlure d’âme : Pierre de soins"] = {
387636,
},
["Verdict sous scellé"] = {
387640,
387643,
},
["Brûlure d’âme : Captation de vie"] = {
387641,
419000,
419050,
},
["[DNT] Tuskarr Rescue Event - 001"] = {
387649,
},
["[DNT] Tuskarr Rescue Event - 002"] = {
387650,
},
["[DNT] Tuskarr Rescue Event - 003"] = {
387651,
},
["Surcharge magique démente"] = {
387653,
},
["Bond briseterre"] = {
387659,
387675,
387681,
387720,
387737,
393807,
},
["Cape des maints visages"] = {
387661,
395130,
},
["[DND] Air Elemental Channel Audio"] = {
387662,
},
["[DNT] Tuskarr Rescue Event - 004"] = {
387663,
},
["Feindre la mort permanent (grande flaque de sang, pas d’animation)"] = {
387665,
},
["Kitten Time Bubble [DNT]"] = {
387666,
},
["Terre volatile"] = {
387668,
387684,
},
["Insigne de chasse-tempêtes"] = {
387671,
},
["[DNT] Cancel Caravan 1"] = {
387676,
393080,
},
["Flrgl Sprgl"] = {
387677,
},
["Chasse à dos de Dragon"] = {
387678,
388339,
},
["Étudier les notes sur la grenade gluante EV-Lan"] = {
387679,
},
["Misdirection [DNT]"] = {
387682,
},
["Mordu de la course de bronze"] = {
387685,
},
["Sort d’obscurité de Stéria"] = {
387686,
},
["[DNT] Blubberwall's Fury"] = {
387687,
},
["[DNT] Blubberwall's Charge"] = {
387688,
},
["Étudier les notes sur la charge de déconstruction primordiale EV-Lan"] = {
387689,
},
["Confluence élémentaire instable"] = {
387690,
387767,
387790,
387863,
387865,
387866,
387874,
387876,
387877,
388037,
388242,
},
["Étudier les notes sur le déplaceur gravitationnel EV-Lan"] = {
387692,
},
["Trait électromagnétique 2000"] = {
387694,
388054,
},
["Drapeau"] = {
387695,
},
["Kneel [DNT]"] = {
387700,
},
["Say To Player [DNT]"] = {
387701,
387702,
390476,
},
["Centaur Use Sitting [DNT]"] = {
387704,
},
["[DNT] Cancel Caravan 2"] = {
387705,
393081,
},
["[DNT] Cancel Caravan 3"] = {
387706,
393082,
},
["Boire à la coupe draconique"] = {
387707,
},
["Courroux de Tyr"] = {
387708,
387711,
387714,
387717,
387858,
387900,
400459,
1248710,
1248718,
1248721,
1272484,
1276831,
},
["[DNT] Treemouth defeated"] = {
387709,
},
["Porter une trancheuse"] = {
387710,
},
["[DNT] Gutshot defeated"] = {
387712,
},
["[DNT] Three bosses defeated"] = {
387713,
},
["Ça va faire mal"] = {
387718,
400289,
1277700,
},
["Mucus glissant"] = {
387729,
},
["Ping Duckling Summons Universal (This One Works) [DNT]"] = {
387733,
},
["Barrage tectonique"] = {
387734,
388393,
388396,
},
["Annulation de l’incantation du siège 1 – Sauvetage de Centaure 1"] = {
387735,
},
["Eagle VFX [DNT]"] = {
387741,
},
["Appeler Taïvan"] = {
387744,
},
["Ping sheep and summon dog - player uses whistle [DNT]"] = {
387745,
},
["Lava Emerge [DNT]"] = {
387747,
},
["[DNT] Cause a Hearth Cast"] = {
387751,
},
["Kill Credit: Historical Event"] = {
387753,
},
["Fureur d’Adipo"] = {
387754,
387756,
},
["[DNT] Player Catch Fire - Area Trigger"] = {
387757,
},
["Panacée"] = {
387761,
387763,
},
["Combat Phase 1 Aura"] = {
387771,
},
["[DNT] I Am Beam"] = {
387772,
},
["Activation du détecteur d’artéfacts"] = {
387773,
},
["[DND] Jump Credit"] = {
387774,
},
["[DNT] Talk to Freshscale: Random Response"] = {
387776,
},
["Lumière autoritaire"] = {
387781,
},
["Barricade tempétueuse"] = {
387783,
},
["Whirlpool Visual Spell [DNT]"] = {
387785,
},
["Magie régénératrice"] = {
387787,
},
["Pages errantes"] = {
387789,
387799,
},
["Aperçu divin"] = {
387805,
},
["Énormes rochers"] = {
387811,
387813,
387822,
387850,
387856,
},
["Timing Aura [DNT]"] = {
387816,
387817,
387818,
387819,
387820,
},
["Arme imprégnée d’âme"] = {
387824,
},
["Entaille de fracture"] = {
387826,
},
["Charme en os de poisson volant"] = {
387827,
},
["Filet de pêche iskaarien"] = {
387828,
},
["Destroy Item if Item Cast [DND]"] = {
387829,
},
["Contrôleur d’énergie maruuk"] = {
387830,
},
["Harpon iskaarien"] = {
387831,
},
["Piolet iskaarien"] = {
387832,
},
["Bracelet en basalte poli"] = {
387833,
},
["Barrier Cosmetic"] = {
387834,
},
["Barrier Cosmetic Small"] = {
387835,
},
["Poignée de harpon en arbre-de-fer"] = {
387836,
},
["[DNT] Cancel Centaur Spirits Max Energy Aura"] = {
387837,
},
["Targeting Test [DNT]"] = {
387840,
},
["[DNT] Azmerloth Teleport - Out of Bounds"] = {
387841,
},
["Bombe astrale"] = {
387843,
},
["Nova astrale"] = {
387848,
},
["Tempête coalescente"] = {
387849,
387857,
},
["Channel: Commune with Elements [DNT]"] = {
387853,
},
["Barrière fatidique"] = {
387854,
387855,
},
["Tir de jeune"] = {
387860,
},
["Frappes chargées"] = {
387861,
},
["Cosmetic - Beaver Kit Holding a Log [DNT]"] = {
387872,
},
["Lâcher de fournitures"] = {
387873,
},
["Repoussement de saccageur gangrené"] = {
387883,
},
["Invocation de la guérisseuse Selbekh"] = {
387884,
},
["[DNT] Dismount Gerithus"] = {
387887,
},
["Coup de volée de saccageur"] = {
387888,
},
["Tactique de meneuse"] = {
387889,
387890,
},
["Enfants de Gracus"] = {
387892,
},
["Catastrophe"] = {
387897,
419229,
419230,
419231,
419232,
1234556,
1234561,
1235770,
1235771,
1236163,
1236164,
1253769,
1255662,
1255663,
1256667,
1256676,
1258021,
1258039,
1273068,
},
["Ingot Leaves - Condition Check [DNT]"] = {
387901,
},
["Consume Primal Deconstruction Charge Q2 On Fail (DNT)"] = {
387908,
},
["Tourbillon astral"] = {
387910,
387932,
1270331,
1270340,
1270346,
1270349,
1279630,
},
["[DNT]Warding Console Activation"] = {
387925,
},
["[DNT] Nokhud Force Reaction"] = {
387926,
},
["Illumination rémanente"] = {
387927,
},
["Artifact Fragments (DNT)"] = {
387929,
},
["Granules du destin"] = {
387936,
},
["[DNT] Check for Quest"] = {
387938,
},
["Supplantation de sorts"] = {
387939,
},
["Supplantation de sorts : incantation retardée"] = {
387940,
},
["Essence détournée"] = {
387943,
387982,
387997,
388029,
388198,
388202,
397431,
},
["Lancer d’ourson"] = {
387944,
},
["Fabrication"] = {
387946,
387959,
387961,
388000,
388001,
388002,
1271420,
1272118,
1272129,
1272131,
1272135,
1293012,
},
["[PH] Wind Proto-Drake"] = {
387948,
},
["Bouclier céleste"] = {
387955,
},
["Lancer de missile ourson"] = {
387963,
},
["[DNT] Tuskarr Support"] = {
387964,
},
["Waterwhirl [DNT]"] = {
387967,
},
["[DND] Area Trigger Med Display"] = {
387968,
},
["[DND] Area Trigger High Display"] = {
387969,
},
["Longanimité céleste"] = {
387970,
},
["Enseignements du Satyre"] = {
387972,
},
["Échelle d’activation de véhicule"] = {
387978,
},
["Porter un ourson"] = {
387980,
},
["Jump to Center [DNT]"] = {
387981,
},
["Lumière infinie"] = {
387998,
394709,
1271221,
},
["Frappes massacrantes"] = {
388004,
393931,
},
["Sauveur rayonnant"] = {
388005,
},
["Avenging Wrath: Might (NYI)"] = {
388006,
},
["Défenses dissoutes"] = {
388016,
},
["Annuler la conduite de Taïvan"] = {
388021,
},
["Enseignements ancestraux"] = {
388023,
388024,
388025,
},
["Enseignements de jadefeu"] = {
388026,
467293,
},
["Unique survivant"] = {
388039,
},
["Endurance de la nature"] = {
388042,
},
["Hibou sentinelle"] = {
388045,
},
["[DNT] Waiting for High Five"] = {
388050,
},
["Time Punch: Force Normal [DNT]"] = {
388051,
395734,
},
["Habit en trame-d’azur"] = {
388055,
388061,
388064,
393768,
393987,
},
["Perception de la sentinelle"] = {
388056,
393774,
},
["Cours, Flambec, cours !"] = {
388062,
},
["Rune du caveau"] = {
388063,
388065,
388072,
},
["[DNT] Hold Cauldron"] = {
388066,
},
["[DNT] Hold Meat"] = {
388071,
388073,
},
["Ensemble : vêtements écarlates de Valdrakken"] = {
388075,
},
["Ensemble : vêtements azur de Valdrakken"] = {
388076,
},
["Ensemble : vêtements noirs de Valdrakken"] = {
388077,
},
["Ring Out Bubble"] = {
388078,
388087,
388120,
},
["Ensemble : vêtements verts de Valdrakken"] = {
388079,
},
["Ensemble : vêtements bronze de Valdrakken"] = {
388080,
},
["Jump to Platform [DNT]"] = {
388082,
},
["Bouclier glacial"] = {
388084,
},
["Grignote-magie"] = {
388085,
},
["Proto-dragonnet écarlate"] = {
388086,
},
["Bannière des Dragons rouges"] = {
388088,
},
["Bannière des Dragons noirs"] = {
388089,
},
["Bannière des Dragons bleus"] = {
388090,
},
["Bannière des Dragons de bronze"] = {
388091,
},
["Bannière des Dragons verts"] = {
388092,
},
["[DNT] Centaur Spirits RP Visual"] = {
388093,
},
["Vent destructeur"] = {
388100,
388101,
},
["[DNT] Out of Bounds - Safe"] = {
388102,
},
["Rituel de profanation"] = {
388104,
389029,
395680,
},
["[DNT] Gravelord Area Trigger"] = {
388105,
},
["Balafre d’âme"] = {
388106,
390181,
},
["Initiative"] = {
388108,
391215,
1261044,
1261108,
},
["Cœur de gangrefeu"] = {
388109,
},
["Supplice de la défaite"] = {
388110,
391369,
},
["Tous les moyens sont bons"] = {
388114,
394486,
395020,
395039,
395040,
395041,
395042,
},
["[DNT] Charge to Random Nearby Loc"] = {
388117,
},
["Connaissance de l’adversaire"] = {
388118,
},
["Regard du guetteur céleste"] = {
388119,
388142,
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
["[DNT] OnAccept Line - 1 - Ping Hopper"] = {
388143,
},
["Heard: Story 1 [DNT]"] = {
388144,
},
["Heard: Story 2 [DNT]"] = {
388145,
},
["Heard: Story 3 [DNT]"] = {
388146,
},
["Heard: Story 4 [DNT]"] = {
388147,
},
["Heard: Story 5 [DNT]"] = {
388148,
},
["Heard: Story 6 [DNT]"] = {
388149,
},
["Pierre glissante"] = {
388153,
389426,
396087,
},
["Slippery Rock: Target Selector [DNT]"] = {
388154,
},
["Unlock Next Story [DNT]"] = {
388155,
},
["Slippery Rock: Lose Grip [DNT]"] = {
388156,
},
["[DNT] Speak Line - 2 - Ping Pilot"] = {
388160,
},
["Nouvelle fable de Tarjin"] = {
388161,
},
["Invocation de malabar - Buff’ranka"] = {
388162,
},
["[DNT] Hold SOUP"] = {
388164,
},
["Relique des Centaures maruuks"] = {
388165,
388169,
},
["Artéfact rohart iskaarien"] = {
388167,
388171,
},
["Relique du concordat de Valdrakken"] = {
388168,
388172,
},
["Récompenses de vol à dos de Dragon"] = {
388174,
},
["[DNT] OnSummon Line - Ping Pilot"] = {
388176,
413831,
413833,
},
["[DNT] Test Floating Accuracy"] = {
388178,
},
["Explosion du caveau"] = {
388180,
},
["Tir de cristalépine"] = {
388181,
},
["Bouclier d’éclat"] = {
388185,
388192,
},
["[DNT] Summon Pet Musken - Stablemaster"] = {
388186,
},
["Apprendre les talents de vol à dos de Dragon"] = {
388187,
},
["Scarabée des montagnes frappé"] = {
388188,
},
["Administer Medicine Gossip Cast [DNT]"] = {
388189,
},
["[DNT] Kid Eat SOUP"] = {
388190,
},
["Piétinement de jadefeu"] = {
388193,
388195,
388196,
388197,
388199,
388201,
388203,
388204,
388205,
388207,
457974,
1248812,
1248815,
1268808,
},
["Shard Shield Periodic [DNT]"] = {
388194,
},
["Shard Shield Death [DNT]"] = {
388200,
},
["Stay Awhile Available [DNT]"] = {
388209,
},
["[DNT] Decay Missile Visual"] = {
388210,
},
["Don des Astres"] = {
388212,
},
["Surcharge de gisement élémentaire"] = {
388213,
},
["Buisson de dissimulation"] = {
388214,
401524,
},
["Transport de haches"] = {
388217,
},
["Coalescence apaisante"] = {
388218,
388219,
388220,
},
["Aura de pistage de scarabée"] = {
388221,
},
["Boule de neige géante"] = {
388225,
},
["Summon Emberthal [DNT]"] = {
388226,
388227,
403554,
407450,
},
["Mannequin d’entraînement rohart"] = {
388229,
},
["Énergisation de Vexamus"] = {
388230,
388462,
},
["Usure"] = {
388231,
},
["Tablet 1 Ghosts Killed Ping Summons [DNT]"] = {
388232,
},
["Explosion de gyrocoptère"] = {
388233,
},
["Dummy Copy 01"] = {
388234,
},
["Dummy Copy 02"] = {
388236,
},
["En pleine forme"] = {
388237,
},
["Channel: Storm Eagle Drain Life [DNT]"] = {
388238,
},
["Anguille tête-de-Dragon"] = {
388240,
},
["Vipère marine fumée"] = {
388241,
},
["Indigestion…"] = {
388244,
},
["Apparition de haleur tarasèke"] = {
388246,
},
["Fragment en main"] = {
388247,
},
["Tête de harpon en sérévite dentelée"] = {
388249,
},
["Ligne de harpon en liane-de-mer"] = {
388250,
},
["Ligne de harpon en liane-de-mer tressée"] = {
388251,
},
["Lests de filet en draconium"] = {
388252,
},
["Lests de filet en draconium dense"] = {
388253,
},
["Nœud d’Imbou"] = {
388254,
},
["Double nœud d’Imbou"] = {
388255,
},
["[DNT] Whelp Sauna"] = {
388256,
},
["Ensemble : armure de négoce rohart en cuir"] = {
388257,
},
["Marmite de voyage rohart"] = {
388258,
},
["La folie du pêcheur"] = {
388259,
395743,
395746,
395749,
395757,
395762,
},
["Pourrissement"] = {
388260,
},
["Tête de poisson caoutchouteuse"] = {
388261,
},
["Pouf bleu"] = {
388262,
},
["Traîneau iskaarien"] = {
388263,
},
["Coffres magiques des îles aux Dragons"] = {
388264,
},
["Trésors enfouis et indices à chercher"] = {
388265,
},
["Send Event - Bellocq"] = {
388266,
},
["Outils d’analyse d’occasion"] = {
388267,
},
["Fredonate noire"] = {
388268,
},
["Message scellé magiquement"] = {
388270,
},
["Rempart de Nefarian"] = {
388271,
},
["Paquetages d’éclaireurs de l’expédition égarés"] = {
388272,
},
["Vengeance de Nefarian"] = {
388273,
},
["Extraction : feu éveillé"] = {
388274,
},
["Boussole de pistage"] = {
388275,
},
["Expéditions de catalogage"] = {
388276,
},
["Exploration intrépide"] = {
388278,
},
["Pelle robuste de l’expédition"] = {
388279,
},
["Extraction : givre éveillé"] = {
388280,
},
["Extraction : terre éveillée"] = {
388281,
},
["Extraction : air éveillé"] = {
388282,
},
["Invocation de Ling’Ot"] = {
388286,
388287,
},
["Test - Burning Chain"] = {
388289,
},
["[DND] Attempted to Reclaim Supplies"] = {
388298,
},
["Hors de l’eau"] = {
388300,
},
["Griffure sauvage"] = {
388301,
},
["Bourrasque déchaînée"] = {
388302,
388306,
388309,
},
["Reliques des Titans"] = {
388303,
},
["Piétinement glacé"] = {
388305,
},
["Contrôleur malabar (harponné !) (Pacifier)"] = {
388307,
},
["Tablet 3 Ghost Killed Ping Summons [DNT]"] = {
388311,
},
["Tablet 3 Ping Summons [DNT]"] = {
388312,
},
["Kalec Glowy [DNT]"] = {
388313,
},
["Déplacement de Taïvan"] = {
388315,
},
["Moisson d’âmes"] = {
388317,
1262563,
1262567,
},
["Aide de Kalecgos"] = {
388320,
394760,
396403,
},
["Flèches fracturées"] = {
388321,
388333,
},
["Invocation d’une image miroir de Kalecgos"] = {
388322,
},
["Keep Leather Ball Handy [DND]"] = {
388325,
},
["Taïvan s’est arrêté"] = {
388326,
397183,
397201,
},
["Discard Ball [DND]"] = {
388327,
},
["Récolte à dos de Dragon"] = {
388330,
388338,
},
["Senteur botanique"] = {
388331,
},
["Overload - Hardened (DNT)"] = {
388336,
388394,
388554,
},
["Égide du crépuscule"] = {
388343,
},
["Cosmetic Taxi Path Stalker"] = {
388344,
},
["Invocation de malabar – Siril"] = {
388351,
389394,
},
["Invocation de malabar – Moth’go"] = {
388352,
389396,
},
["[DND] Temporary Elemental Vessel Turn In at AT"] = {
388372,
388419,
},
["Compassion à dos de Dragon"] = {
388380,
},
["Frappe de Rohart"] = {
388383,
},
["Cours monotone"] = {
388392,
},
["Écrasement sous une poutre lourde"] = {
388395,
},
["[DNT] Dead Marker"] = {
388397,
388422,
388423,
},
["[DNT] Remove Pinned by Heavy Beam"] = {
388404,
388405,
388406,
},
["Sauter dans la marmite"] = {
388417,
},
["Fusion des houles"] = {
388421,
},
["Voile de ruine"] = {
388431,
398817,
},
["Soupe d’Iskaara"] = {
388434,
388441,
388442,
388443,
388444,
388445,
},
["Esprit du partage"] = {
388435,
388436,
388437,
388438,
388439,
388440,
},
["Fureur de mande-foudre"] = {
388446,
388450,
388451,
388453,
398696,
398700,
},
["Torche lance-flammes"] = {
388464,
388465,
433178,
433433,
433707,
472816,
473036,
},
["Reapply Carrying Kit Aura and Stealth [DNT]"] = {
388466,
},
["Charred (DNT)"] = {
388470,
},
["Spark Banish - Visual Only"] = {
388476,
},
["Shaman 1 Kill Credit (DNT)"] = {
388482,
},
["Shaman 2 Kill Credit (DNT)"] = {
388483,
},
["Shaman 3 Kill Credit (DNT)"] = {
388484,
},
["Glanage de glands"] = {
388487,
},
["Membre du Dracaret en panique"] = {
388489,
},
["Sauvetage de membre du Dracaret"] = {
388490,
},
["En balade"] = {
388501,
390106,
390107,
390108,
390109,
390110,
417771,
422797,
423827,
423828,
423829,
427495,
427496,
428018,
428020,
428080,
440744,
440752,
440774,
456869,
474226,
},
["Esquille purulente d’Arbec"] = {
388503,
395175,
395178,
},
["Prolifération guérisseuse"] = {
388508,
388509,
388510,
},
["Thé d’abondance"] = {
388517,
388524,
388525,
393988,
},
["Thé de sérénité"] = {
388518,
388519,
388520,
393460,
},
["Destruction de piège"] = {
388521,
},
["Dragons! [DNT]"] = {
388530,
396892,
},
["Send Event, 3A and 3B Accepted"] = {
388531,
},
["Kolgar holding drink [DNT]"] = {
388533,
},
["Player holding drink [DNT]"] = {
388534,
},
["Chanson de bufflouille"] = {
388538,
},
["Rugissement gigantesque"] = {
388542,
394362,
},
["Écorce écrasante"] = {
388544,
},
["Élévation spirituelle"] = {
388551,
388555,
},
["Panser les plaies de Lubbins"] = {
388553,
},
["Tir simple"] = {
388556,
},
["Tome de pouvoir instable"] = {
388559,
388560,
388583,
389343,
391290,
432777,
433915,
433954,
433956,
433957,
433958,
434233,
},
["[DNT] Player Vehicle Summon"] = {
388561,
},
["Accumulation de brume"] = {
388564,
388566,
},
["Arc d’entraînement de poulain"] = {
388565,
},
["Lancer de branche"] = {
388567,
388622,
388623,
388624,
388625,
388626,
388630,
},
["Overload - Molten (DNT)"] = {
388570,
},
["Grosse boule de neige"] = {
388573,
},
["Libération (toile)"] = {
388574,
},
["Missiles de chair"] = {
388575,
388584,
388605,
388971,
389273,
},
["[DNT] Push Quest - Siege on Dragonbane Keep"] = {
388576,
},
["Arcane Subterfuge [DNT]"] = {
388579,
},
["Pincement écrasant"] = {
388585,
},
["Arcane Escape [DNT]"] = {
388586,
},
["Passagers"] = {
388588,
388598,
388599,
388600,
388602,
422785,
427487,
427490,
428079,
440734,
440751,
440773,
456820,
474227,
},
["Gnoll Back Banner [DNT]"] = {
388589,
},
["Lancer de « friandise » des énigmes sagaces"] = {
388590,
},
["Mélange de la « friandise » des énigmes sagaces"] = {
388591,
},
["Guérison paisible"] = {
388593,
},
["Glace liante"] = {
388595,
388757,
388767,
388769,
389953,
389954,
389960,
},
["[PH] Skill Increase"] = {
388597,
},
["Écho réverbérant"] = {
388604,
},
["[DNT] Decay Gnoll Beam"] = {
388607,
},
["MINI Projection Activates (Cosmetic)"] = {
388612,
},
["Ping des adversaires"] = {
388613,
388614,
},
["Résorption"] = {
388615,
},
["Unujaak water bubble [DNT]"] = {
388617,
},
["Âme tempétueuse"] = {
388621,
},
["Affectation de véhicule"] = {
388627,
},
["Transporteur"] = {
388628,
392568,
},
["Contrôle du passager"] = {
388632,
},
["Courant instable"] = {
388638,
388643,
388645,
388646,
388647,
388692,
389507,
389582,
389698,
389699,
},
["Sac de trésors régurgités de Bufflon"] = {
388639,
},
["Thon frimageoire gelé"] = {
388640,
},
["Recognize Iskaaran Fishing Net [DND]"] = {
388641,
},
["Delayed Cast Recognize Iskaaran Fishing Net [DND]"] = {
388642,
},
["Fente perfide"] = {
388644,
},
["Globule de sève instable"] = {
388654,
},
["Cosmetic - SitChairMed (Lower Body Anim Kit) - Breakable [DNT]"] = {
388655,
},
["En tenue de forge"] = {
388658,
},
["Présence apaisante"] = {
388664,
424526,
424530,
1234549,
},
["Channel: Sharpen Sword (T3) [DNT]"] = {
388666,
},
["Air lourd"] = {
388671,
},
["Initiative dynamique"] = {
388672,
},
["Férocité de Xuen"] = {
388674,
},
["Murloc"] = {
388675,
388678,
1291227,
1291228,
1291229,
1291230,
1292324,
},
["First bee warning [DNT]"] = {
388677,
},
["Brumes insaisissables"] = {
388681,
},
["Parée à tirer"] = {
388687,
},
["Mrgrgl supérieure"] = {
388689,
396963,
396965,
396966,
396968,
},
["Bouillie"] = {
388690,
},
["Hidden Key [DNT]"] = {
388693,
388995,
388999,
},
["Dragon Chair Object Activation [DNT]"] = {
388697,
},
["Ping Duckling Summons (This One Works) [DNT]"] = {
388700,
390141,
390143,
390146,
},
["Transfert arcanique"] = {
388704,
},
["[DNT] Remove Quest Item"] = {
388705,
389528,
},
["Transport de paquet de fourrures"] = {
388709,
},
["Trait ensorcelant"] = {
388715,
},
["Water Vortex [DNT]"] = {
388718,
},
["[PH] Perception Increase"] = {
388723,
},
["Fish jump to net [DNT]"] = {
388725,
},
["[PH] Finesse Increase"] = {
388726,
},
["Entrain ardent"] = {
388729,
388733,
},
["« Friandise » gorloc"] = {
388730,
},
["[DNT] Cosmetic Phase Aura - Drakonid"] = {
388732,
},
["[DNT] Brazier Necro Flame"] = {
388734,
},
["[DNT] Cosmetic Phase Aura - Djaradin"] = {
388736,
},
["[DNT] Brazier Soul Flame"] = {
388738,
},
["Putréfaction pure"] = {
388739,
393935,
},
["Simultanéité ancestrale"] = {
388740,
389391,
},
["[DNT] I Am Pelt Bundle"] = {
388742,
},
["Inertie arcanique"] = {
388746,
388753,
388864,
},
["Kill Credit: Destroy Half Arch 1 [DNT]"] = {
388748,
},
["Kill Credit: Destroy Bone Pile [DNT]"] = {
388749,
},
["Kill Credit: Destroy Dragon Rubble [DNT]"] = {
388751,
},
["Kill Credit: Destroy Dragon Table 1 [DNT]"] = {
388752,
},
["10.0 Lowlands - Smoldering Perch - Q03 - Boss - Cygenoth Transformation (CCC)"] = {
388754,
},
["Flèche cherche-âme"] = {
388755,
},
["[DNT] Escape Rope"] = {
388756,
},
["Vagues solitaires"] = {
388758,
388760,
388786,
388788,
},
["[DNT] Post Tyrhold Aura"] = {
388761,
},
["Poigne de fer"] = {
388764,
1270432,
},
["Kill Credit: Destroy Half Arch 1a [DNT]"] = {
388765,
},
["Chevaucher un ohuna"] = {
388766,
},
["Kill Credit: Destroy Dragon Table 2a [DNT]"] = {
388768,
},
["Miasme oppressant"] = {
388770,
388773,
388777,
},
["Kill Credit: Destroy Dragon Brazier [DNT]"] = {
388771,
},
["Sans crabe"] = {
388774,
},
["[DNT] Granyth Energy"] = {
388776,
},
["[DNT] Granyth Energize (Fills in 27s)"] = {
388778,
},
["Voie de la grue"] = {
388779,
389325,
389328,
},
["Forme de Murloc"] = {
388780,
413808,
},
["Disarm Aura [DNT]"] = {
388783,
},
["Weapon Visual Kolgar [DNT]"] = {
388784,
},
["Weapon Visual Duroz [DNT]"] = {
388785,
},
["Abandon de quête : escalade (JDA)"] = {
388787,
},
["Flagellant en sommeil"] = {
388789,
},
["Message urgent de Doc Sinok"] = {
388790,
},
["Maintain Aura: Doc Nanners [DNT]"] = {
388791,
},
["Despawn Instantly [DNT]"] = {
388792,
391010,
391355,
391364,
410665,
425520,
1279793,
},
["Kill Credit: Healed Whelp Interact"] = {
388793,
},
["Run Away [DNT]"] = {
388794,
391007,
391354,
391362,
410547,
425514,
1279782,
},
["Chargement de paquet de fourrures"] = {
388795,
},
["Recette draconique en bouteille"] = {
388800,
},
["Recette ancienne en bouteille"] = {
388802,
},
["Throw Ball Back [DND]"] = {
388803,
},
["Surexcitation"] = {
388805,
1216212,
},
["Catch [DND]"] = {
388806,
},
["Mur de tempête"] = {
388807,
388808,
},
["Grâce de la grue"] = {
388811,
},
["Vivification vivace"] = {
388812,
392883,
},
["Fortification expéditive"] = {
388813,
},
["Boisson fortifer"] = {
388814,
},
["Agrandissement arcanique"] = {
388818,
},
["Compactage arcanique"] = {
388819,
},
["Aspiration de puissance"] = {
388820,
388821,
388822,
454362,
},
["Cosmetic - Baby Turtle Sitting on a Log [DNT]"] = {
388823,
},
["Channel: Watering Plants [DNT]"] = {
388824,
425256,
},
["Appel de technique – Éruption des arcanes"] = {
388826,
},
["Potentiel éclairé"] = {
388828,
},
["Éléments explosifs"] = {
388829,
},
["Fureur de bataille"] = {
388830,
},
["Osoria parle"] = {
388831,
},
["Duck Standing on Turtle [DNT]"] = {
388833,
},
["Appel de technique – Rugissement cristallin"] = {
388834,
388836,
388837,
},
["Gémissement éploré"] = {
388835,
},
["[DNT] Summon Flame Sentry"] = {
388838,
},
["Appel de technique – Destruction déchaînée"] = {
388839,
},
["Appel de technique – mort du personnage-joueur"] = {
388840,
388842,
},
["Tourbillon englobant"] = {
388846,
},
["Diffusion rapide"] = {
388847,
},
["Vortex de la grue"] = {
388848,
},
["Étoile naissante"] = {
388849,
},
["Poings expéditifs"] = {
388854,
},
["Pierre chantante miniature"] = {
388855,
388860,
388878,
388879,
388880,
388881,
396588,
},
["Toucher du tigre"] = {
388856,
},
["Charge bondissante imprégnée"] = {
388859,
},
["RP Skip [DNT]"] = {
388861,
390125,
397821,
419704,
422749,
437087,
1287709,
},
["Chaînes de Mrgrlation"] = {
388869,
},
["[DNT] Decay Gnoll Creature Death"] = {
388871,
},
["Détoxification améliorée"] = {
388874,
},
["Casseur de carapaces"] = {
388875,
},
["Kill Credit: Coneflower [DNT]"] = {
388890,
},
["Kill Credit: Shallowlily [DNT]"] = {
388891,
},
["Kill Credit: Water Vial [DNT]"] = {
388892,
},
["Annulation de Stase arcanique"] = {
388893,
},
["Brossage"] = {
388896,
1249545,
1249546,
1254957,
},
["Ordalie des Nokhuds - aura de rechargement VO"] = {
388904,
},
["Caprices du destin"] = {
388905,
},
["Cleanup: Coneflower [DNT]"] = {
388907,
},
["Cleanup: Shallowlily [DNT]"] = {
388908,
},
["Typhou"] = {
388913,
},
["Push Potion [DNT]"] = {
388915,
},
["Test – Téléportation vers Valdrakken"] = {
388916,
},
["Voile gelé"] = {
388918,
388920,
388949,
390306,
},
["Annulation de Barrière arcanique"] = {
388919,
},
["Duroz Axe Stalker Appearance [DNT]"] = {
388921,
},
["Concordat de Valdrakken"] = {
388922,
},
["Totems volés"] = {
388926,
},
["Souffle désespéré"] = {
388927,
},
["Néga-saut"] = {
388928,
388936,
},
["Froid transperçant"] = {
388929,
389058,
389278,
389285,
389286,
},
["Décret de Coup critique"] = {
388930,
},
["[DNT] Summon Riding Bakar"] = {
388932,
388938,
388989,
388990,
388992,
388994,
391838,
391839,
391841,
},
["Tempétueux"] = {
388935,
389544,
389592,
389608,
1239182,
},
["Damage Taken Reduced by 90% [DNT]"] = {
388937,
},
["Embuscade vicieuse"] = {
388940,
388942,
388982,
388984,
},
["Repos des weyrns – 1re fois"] = {
388943,
},
["Siège du donjon du Fléau-des-Dragons"] = {
388945,
},
["Expéditions de vol à dos de Dragon"] = {
388947,
},
["Push Vessel [DNT]"] = {
388950,
},
["Énergie incontrôlée"] = {
388951,
},
["Fournitures bonus I"] = {
388955,
},
["Suite de quêtes : suite de quêtes de Valdrakken 1"] = {
388956,
},
["Soufflefaille"] = {
388957,
388958,
388976,
},
["Festins tribaux"] = {
388961,
},
["Récits des champions et championnes roharts"] = {
388964,
},
["Invocation d’un énorme malabar"] = {
388965,
},
["Corne de nagelave éternelle"] = {
388966,
},
["Suite de quêtes : suite de quêtes de Valdrakken 2"] = {
388967,
},
["Coins de pêche"] = {
388968,
},
["Nokhudon Proving Grounds Reaction Trigger - Low Health"] = {
388969,
},
["Nokhudon Proving Grounds Reaction Trigger"] = {
388970,
},
["Fournitures bonus II"] = {
388972,
},
["Appel de famille"] = {
388974,
420776,
424701,
424787,
},
["Appel de dracamandre"] = {
388977,
},
["Camarade des Dragons"] = {
388978,
},
["Téléportation touchée par les Titans"] = {
388983,
390398,
},
["Bancs de poissons"] = {
388985,
},
["Hit By \"Treat\" [DNT]"] = {
388986,
},
["Weapon Visual Duroz- Hand [DNT]"] = {
388987,
},
["Barricade de tempête"] = {
388991,
389013,
389015,
},
["Alia Scene (DNT)"] = {
388993,
389004,
},
["Éruption d’énergie"] = {
388996,
},
["[DNT] Throw Ingots"] = {
389000,
},
["[DNT] Throw Ingot"] = {
389003,
},
["Noyau d’énergie d’Iridéus"] = {
389005,
398052,
},
["Annulation des sorts"] = {
389006,
},
["Credit: Attune the Power Core"] = {
389008,
},
["[DNT] Ping Angry Swog"] = {
389009,
},
["Kill Credit: Shallowlily Spawn [DNT]"] = {
389010,
},
["Kill Credit: Power Core Fully Attuned"] = {
389012,
},
["Modificateur de la Fureur d’Odyn"] = {
389014,
},
["Dissonance de longueur d’onde"] = {
389016,
},
["Retour à Maruukaï"] = {
389017,
},
["Day Blocker Aura [DNT]"] = {
389018,
},
["Pluie de balles"] = {
389019,
389020,
468880,
471419,
471574,
},
["D’Iskaara"] = {
389021,
},
["Noyau d’énergie totalement harmonisé"] = {
389023,
},
["Récits des champions et championnes des îles aux Dragons"] = {
389024,
},
["Dual Weapon Visual Kolgar [DNT]"] = {
389025,
},
["Kill Credit: Stone With Hole [DND]"] = {
389026,
},
["Kill Credit: Strong Sea Kelp [DND]"] = {
389027,
},
["Toxique"] = {
389032,
425526,
},
["Vent primordial"] = {
389034,
},
["Vents malveillants"] = {
389037,
389038,
389039,
},
["Invocation de fragments de géode"] = {
389041,
389042,
389043,
},
["Graine en incubation"] = {
389049,
389053,
389311,
389329,
389331,
389334,
389520,
},
["Chance du débutant"] = {
389051,
},
["Portail touché par les Titans"] = {
389057,
389127,
390400,
},
["[DNT] Summon Scale"] = {
389060,
},
["Poignets de soutien"] = {
389061,
},
["Kolgar Axe Stalker Appearance [DNT]"] = {
389062,
},
["Noyau à 20% – commencer une conversation"] = {
389063,
},
["Noyau à 60% – commencer une conversation"] = {
389064,
},
["Noyau à 100% – commencer une conversation"] = {
389065,
},
["Bouton Appliquer traction"] = {
389066,
},
["Traction !"] = {
389067,
},
["Traction ! (limite)"] = {
389069,
},
["Kolgar Drink Beer [DNT]"] = {
389070,
},
["Trigger Summons and Cancel Hunting Party"] = {
389071,
},
["Une collection de moi"] = {
389072,
389087,
389091,
389115,
},
["Enregistrement holographique de feu"] = {
389073,
},
["Grenade gobline généreuse"] = {
389074,
},
["Chose Ale [DNT]"] = {
389076,
},
["Chose Wine [DNT]"] = {
389077,
},
["Chose Tea [DNT]"] = {
389078,
},
["Chose Fruity [DNT]"] = {
389079,
},
["Explosion de pièces"] = {
389083,
389111,
},
["Une dernière gorgée"] = {
389084,
389085,
},
["Morsure de bakar"] = {
389086,
},
["Ensemble d’équipement de chevaucheur de dragon"] = {
389088,
389102,
},
["Enregistrement holographique de givre"] = {
389089,
},
["Odeur insoutenable"] = {
389090,
389107,
},
["Traction des poignets de soutien"] = {
389093,
},
["Enregistrement holographique de vent"] = {
389094,
},
["Enregistrement holographique de terre"] = {
389095,
},
["Éclair de givre maudit"] = {
389096,
},
["Éclair des arcanes maudit"] = {
389098,
},
["Kite Fall [DNT]"] = {
389100,
},
["Calamité de Valthrux"] = {
389101,
},
["Bouton Appliquer le noyau d’énergie"] = {
389105,
},
["Kite Rope - Tuskarr [DNT]"] = {
389108,
},
["Bénédiction de Tranchevent"] = {
389114,
},
["Talisman de Tranchevent"] = {
389116,
},
["Crame"] = {
389118,
},
["Claque"] = {
389119,
},
["[DNT] End Story Ping"] = {
389121,
},
["Tondu"] = {
389122,
},
["Insérer le noyau d’énergie"] = {
389124,
},
["Lasso à trotte-bois"] = {
389130,
394296,
},
["Souls Freed Scene (DNT)"] = {
389132,
},
["Décret de Hâte"] = {
389135,
},
["Décret de Maîtrise"] = {
389136,
},
["[DNT] End Story Ping - Scary"] = {
389137,
},
["Prison primaliste"] = {
389140,
389142,
389156,
},
["Fishing Net In Bounds [DNT]"] = {
389141,
},
["Écho de la caverne"] = {
389143,
},
["Tourment flamboyant"] = {
389144,
389148,
},
["Ottuk Ping [DNT]"] = {
389145,
},
["[DNT]Accelerated Aging"] = {
389147,
389299,
389309,
},
["Décret de Polyvalence"] = {
389151,
},
["Caresse"] = {
389154,
391472,
391971,
394200,
405390,
406024,
410732,
427686,
428973,
431876,
438995,
456849,
457673,
457698,
467800,
470334,
473259,
473314,
1213580,
1242794,
1259154,
1260584,
1263138,
1270728,
1276762,
1291365,
1292019,
1313809,
},
["Butterfly Visual [DNT]"] = {
389155,
},
["Création de tenue de combat nokhud"] = {
389162,
397802,
397803,
},
["Vision intemporelle"] = {
389165,
389169,
},
["Crab Visual [DNT]"] = {
389167,
},
["Troupe nokhud"] = {
389168,
},
["Capuche de crache-feu"] = {
389171,
389173,
},
["Repas de musquard copieux"] = {
389174,
},
["Essence embrasée"] = {
389175,
389233,
389235,
389236,
},
["Beurk"] = {
389177,
},
["Champ de puissance"] = {
389180,
389181,
},
["Flammes erratiques"] = {
389182,
389183,
389184,
389188,
391705,
},
["First Rune Touched (DNT)"] = {
389185,
},
["Rune Drawing (DNT)"] = {
389186,
},
["Kill Credit: Burden Console [DNT]"] = {
389189,
},
["Kill Credit: Vigilance Console [DNT]"] = {
389197,
},
["Kill Credit: Judgment Console [DNT]"] = {
389198,
},
["Cristaux gorlocs"] = {
389199,
},
["Pigment de liliacée"] = {
389200,
},
["Dégel rapide"] = {
389204,
389205,
},
["[DNT] Transform"] = {
389206,
389207,
389208,
444613,
454707,
1300401,
},
["Pierre de portail gelée"] = {
389209,
},
["Invocation de béhémoth gelé"] = {
389210,
389211,
389212,
},
["Conjured Goods [DNT]"] = {
389215,
},
["Conjured Goods Stolen Area Trigger [DNT]"] = {
389216,
},
["[DNT] Bleeding Out"] = {
389217,
},
["Conjured Goods Stolen Proc [DNT]"] = {
389218,
},
["Appareil de confinement"] = {
389219,
},
["Expulsion venteuse"] = {
389221,
},
["[DNT]Plant a Flower"] = {
389222,
389224,
389225,
389226,
389227,
389228,
389230,
389231,
},
["Conjured Goods Stolen Proc Event [DNT]"] = {
389223,
},
["Plantation de fleur"] = {
389232,
389238,
417946,
},
["[DNT] Flower Planted"] = {
389237,
},
["[DNT] Sabellian Rep Turn-In"] = {
389241,
389256,
},
["Lacération de tonnerre"] = {
389242,
},
["Arcane Mana [DNT]"] = {
389248,
389252,
389340,
},
["Pétales dentelés"] = {
389251,
389253,
},
["[DNT] Wrathion Rep Turn-In"] = {
389254,
389305,
},
["Mur fondu - démarrer une conversation"] = {
389259,
},
["[DNT]Give Fang Flap Fire Achievement"] = {
389265,
},
["IGC : Raszageth la Mange-tempêtes (rejouable)"] = {
389281,
},
["[DNT] Incense Bowl"] = {
389282,
},
["Jet de jouet en forme de canard"] = {
389283,
389288,
},
["Clés de mécabécane"] = {
389290,
},
["Dilection de Coup critique"] = {
389292,
},
["Dilection de Hâte"] = {
389293,
},
["Dilection de Maîtrise"] = {
389294,
},
["Dilection de Polyvalence"] = {
389295,
},
["Décret d’Évitement"] = {
389297,
389397,
},
["Décret de Ponction"] = {
389298,
389398,
},
["Décret de Vitesse"] = {
389300,
389400,
},
["Dilection d’Évitement"] = {
389301,
},
["Souvenir de Néanthéria"] = {
389302,
},
["Dilection de Ponction"] = {
389303,
},
["Dilection de Vitesse"] = {
389304,
},
["Horreur touchée par le Vide"] = {
389307,
389310,
},
["Explosion du néant"] = {
389314,
},
["[DNT] Yuma Stopped Walking"] = {
389315,
},
["[DNT] Teleport to Random Dragon Isles Location"] = {
389316,
389332,
389333,
389335,
389336,
389337,
389338,
389339,
389341,
389342,
389344,
389345,
389346,
389347,
389349,
389350,
389352,
389354,
389355,
390226,
},
["Ping Emberthal Summon Tablet 1 [DNT]"] = {
389318,
},
["Ping Emberthal Summon Tablet 2 [DNT]"] = {
389320,
},
["Ping Emberthal Summon Tablet 3 [DNT]"] = {
389321,
},
["Retour au point de départ"] = {
389322,
401465,
},
["[DNT] Sound - Activate Test Sound Aura"] = {
389326,
},
["Conversation scénique d’approche de Tellumor JdR"] = {
389330,
},
["Lancement d’évènement – sort d’invocation d’assassin"] = {
389348,
},
["Conversation scénique de défaite de Tellumor JdR"] = {
389351,
},
["[DNT] Teleport Target"] = {
389356,
},
["Écho de la fournaise"] = {
389363,
},
["Conversation scénique de défaite de Lame-Azur JdR"] = {
389365,
},
["Synergie gangrenée"] = {
389367,
389372,
},
["Conversation scénique des livres de transposition JdR"] = {
389369,
},
["Conversation scénique de défaite de Telash JdR"] = {
389370,
},
["Conversation scénique de défaite de Krânombrel JdR"] = {
389371,
},
["[DNT] I Am Sheep or Taivan"] = {
389373,
},
["Conversation scénique de magie sauvage JdR"] = {
389374,
},
["Expérience de 3e année Octothorpe 302 Point 5"] = {
389375,
},
["[DNT] Summon Pickup"] = {
389377,
},
["Écho des profondeurs"] = {
389378,
},
["Conversation scénique d’approche de Telash Ailegrise JdR"] = {
389379,
},
["Conversation scénique d’approche de Krânombrel JdR"] = {
389380,
},
["Tir de harpon MANQUÉ"] = {
389381,
},
["Conversation scénique d’approche de Lame-Azur JdR"] = {
389382,
},
["[DNT] Kill Credit - Yak Milk Pudding Purchased"] = {
389383,
},
["Écho des hauteurs"] = {
389384,
},
["Bénédiction d’Im’bounata"] = {
389385,
},
["Emberthal Fire Channel [DNT]"] = {
389386,
},
["Champ d’énergie magique"] = {
389388,
},
["Rage d’Im’bounata"] = {
389392,
389408,
395060,
},
["Combat d’argent !"] = {
389393,
},
["Debout sur un trésor"] = {
389399,
},
["Évitement gracieux"] = {
389403,
389624,
389625,
389626,
},
["Ponction régénératrice"] = {
389404,
389984,
389995,
389998,
},
["Empressement du retour"] = {
389405,
390001,
390002,
390004,
},
["Gisement de draconium touché par les Titans"] = {
389406,
},
["Gisement de draconium primordial"] = {
389409,
},
["Caractéristiques d’éveil"] = {
389410,
},
["Cristaux grandissants"] = {
389411,
},
["Gisement de draconium durci"] = {
389413,
},
["Spider Ambient Scene (DNT)"] = {
389415,
},
["Agilité accélérée"] = {
389416,
390112,
390113,
390114,
},
["Réserve d’Intelligence"] = {
389417,
390116,
390117,
390119,
},
["Force soutenue"] = {
389419,
390120,
390121,
390122,
},
["Gisement de draconium ardent"] = {
389420,
},
["Examine Explosives Clue (DNT)"] = {
389421,
},
["Bénédiction de Yu’lon"] = {
389422,
},
["Compagnon ohuna"] = {
389429,
},
["Flamme dissuasive"] = {
389431,
},
["Créer une étincelle d’ingéniosité"] = {
389432,
391331,
},
["Malédiction de Noir-chicot"] = {
389435,
},
["Ice Visual [DNT]"] = {
389436,
},
["Harmonisation du noyau d’énergie"] = {
389437,
},
["[DNT] Test - Wolf Mask"] = {
389440,
},
["Recalibrage…"] = {
389444,
1217248,
},
["Nouveau noyau installé"] = {
389445,
},
["Pulsation annulatrice"] = {
389446,
454600,
},
["Rayon d’avertissement"] = {
389447,
},
["Téléportation scénique de défaite de Telash JdR"] = {
389451,
389491,
},
["Téléportation scénique de défaite de Krânombrel JdR"] = {
389452,
},
["Ice Power [DNT]"] = {
389453,
389454,
},
["[DNT] Teleporter to Academy - Area Trigger Visual"] = {
389455,
},
["Téléportation sur la tour"] = {
389456,
},
["Énergie magique enveloppante"] = {
389457,
},
["Filon de draconium"] = {
389458,
},
["Gisement de sérévite fondue"] = {
389459,
},
["Riche gisement de sérévite"] = {
389460,
},
["Gisement de sérévite touchée par les Titans"] = {
389461,
},
["Gisement de sérévite primordiale"] = {
389462,
},
["Gisement de sérévite durcie"] = {
389463,
},
["Gisement de sérévite ardente"] = {
389464,
},
["Filon de sérévite"] = {
389465,
},
["Steamy Romance Novel Signing [DNT]"] = {
389470,
},
["Toxine de bufflouille"] = {
389472,
389473,
389476,
},
["Aquanova"] = {
389474,
389475,
},
["Déluge gelé"] = {
389477,
389482,
},
["Brise de course des plaines"] = {
389479,
390098,
390099,
390100,
},
["Monte rassurante"] = {
389480,
390102,
390103,
390104,
},
["But du brasier incandescent"] = {
389481,
},
["But des vents impétueux"] = {
389483,
},
["Terreau du gardien"] = {
389484,
},
["[DNT] Spirit Form"] = {
389485,
},
["Étincelle primordiale"] = {
389498,
390529,
390546,
390579,
392038,
},
["Disjonction mentale"] = {
389499,
},
["Insigne de l’expédition du Dracaret"] = {
389500,
389664,
395658,
396830,
},
["Insigne d’engagement du Vol draconique rouge"] = {
389501,
},
["Insigne des Roharts iskaariens"] = {
389502,
389667,
395659,
396832,
},
["Compagnon bakar"] = {
389503,
396532,
396648,
},
["Insigne de centaure maruuk"] = {
389504,
389668,
396835,
},
["Taillade lacérante"] = {
389505,
},
["Insigne du concordat de Valdrakken"] = {
389506,
389669,
395661,
396834,
},
["Adresse draconique"] = {
389508,
},
["Battement arcanique"] = {
389509,
},
["Insigne d’engagement du Vol draconique de bronze"] = {
389512,
},
["Finesse draconique"] = {
389513,
},
["Insigne d’engagement du Vol draconique noir"] = {
389516,
},
["Inventivité draconique"] = {
389519,
},
["Insigne d’engagement du Vol draconique bleu"] = {
389521,
},
["Perception draconique"] = {
389525,
},
["Coup de poing tellurique"] = {
389526,
},
["Écailles résistantes"] = {
389527,
389535,
396590,
},
["Ingéniosité draconique"] = {
389530,
},
["Explosion d’écaille"] = {
389533,
434069,
},
["Piétinement ardent"] = {
389534,
},
["Insigne d’engagement du Vol draconique vert"] = {
389536,
},
["Décret brûlant"] = {
389537,
390164,
390165,
390167,
390168,
396768,
},
["Kill Credit: Makko Journal Page"] = {
389538,
},
["Décret terrestre"] = {
389540,
390170,
390172,
390183,
390190,
396784,
},
["Décret sophique"] = {
389542,
390215,
390216,
390217,
390219,
396791,
},
["Décret gelé"] = {
389543,
390242,
390243,
390244,
390246,
396816,
},
["Décret aérien"] = {
389546,
390247,
390248,
390249,
390251,
396818,
},
["Dilection brûlante"] = {
389547,
390339,
390340,
390341,
390342,
390375,
396822,
},
["Dilection terrestre"] = {
389549,
390345,
390346,
390347,
390348,
396824,
},
["Dilection sophique"] = {
389550,
390222,
390224,
390227,
390229,
396811,
},
["Dilection gelée"] = {
389551,
390350,
390351,
390352,
390353,
396826,
},
["RTC: PAA (DNT)"] = {
389554,
},
["Dilection aérienne"] = {
389558,
390357,
390358,
390359,
390360,
396848,
},
["Glace mordante"] = {
389560,
},
["Mâchouille venimeuse"] = {
389564,
},
["[DNT] Shell basket"] = {
389565,
421372,
},
["Invocation de malabar – Flairafal"] = {
389566,
},
["Grand coup"] = {
389567,
},
["Invocation de malabar – Skald"] = {
389568,
},
["[DNT] Bazual Flying Knockback"] = {
389569,
},
["Rassemblez-les vous-même !"] = {
389571,
389573,
},
["Soutien solidaire"] = {
389574,
389684,
},
["Déversement généreux"] = {
389575,
389685,
},
["Marché profane"] = {
389576,
394747,
},
["Récupération post-traumatique"] = {
389577,
390239,
1271484,
},
["Poings résonnants"] = {
389578,
391400,
},
["Sauvez-les tous !"] = {
389579,
390105,
},
["Annuler soi-même le troupeau"] = {
389580,
},
["[DNT]Goblin Wine Visuals"] = {
389585,
},
["[DNT] Orb Visual 2"] = {
389591,
},
["[DNT] Orb Visual 3"] = {
389593,
},
["[DNT] Yuma Turns Settogosa in to a Welp"] = {
389595,
},
["Kill Credit: Stone Fragment"] = {
389596,
},
["[DNT] Stubborn Ram Zone"] = {
389598,
},
["Kill Credit: Stone Fragment from HORNSWOG"] = {
389607,
},
["Traversée des abysses"] = {
389609,
389614,
},
["Aide des hauteurs"] = {
389610,
},
["Petits amis"] = {
389611,
},
["Maître de la tribune"] = {
389622,
},
["Résolution de Fielsang"] = {
389623,
},
["Mentorat shikaar"] = {
389628,
},
["Décontraction"] = {
389629,
400592,
415842,
1269152,
1269167,
1269168,
1269170,
1269171,
},
["Gloutonnerie de mangeur d’âmes"] = {
389630,
},
["Dragonnet pitoyable"] = {
389632,
},
["Une petite soupe"] = {
389635,
389642,
390128,
390150,
},
["[DNT] Drakonid Wearing Fancy Sunglasses"] = {
389639,
},
["Summon Bubbled Duckling 2 [DNT]"] = {
389646,
389647,
},
["Sous une couche de tripes"] = {
389649,
1315935,
395774,
},
["Summon Bubbled Duckling 3 [DNT]"] = {
389656,
389657,
},
["Summon Bubbled Duckling 4 [DNT]"] = {
389658,
389661,
},
["Morsure ophidienne"] = {
389660,
},
["Summon Bubbled Duckling 5 [DNT]"] = {
389662,
389663,
},
["Projectiles corrompus"] = {
389665,
389666,
},
["[DNT]Tina's Little Top Hat"] = {
389670,
},
["Anneaux corrompus"] = {
389671,
},
["Plus d’amis"] = {
389672,
},
["Poigne vigoureuse"] = {
389679,
389681,
},
["Teleport Taken Ping Summons [DNT]"] = {
389680,
},
["Loc 2 Net 1 Controller Aura [DNT]"] = {
389689,
},
["Mettre en place le filet de pêche [DNT]"] = {
389690,
},
["Collect Fishing Net [DNT]"] = {
389691,
},
["Cachets prolongés"] = {
389697,
},
["Surcharge de gisement en fusion"] = {
389700,
},
["Surcharge de gisement durci"] = {
389701,
},
["Surcharge de gisement primordial"] = {
389702,
},
["Surcharge de gisement des Titans"] = {
389703,
},
["Surcharge de gisement ardent"] = {
389704,
},
["Vague de combustion"] = {
389710,
},
["[DNT] Allow Shikaar Enabler"] = {
389712,
},
["Chaînes de colère"] = {
389715,
},
["Choc ravageur"] = {
389716,
},
["Crystallized Horror Spell [DNT]"] = {
389719,
},
["Pointes calcifiées"] = {
389720,
391171,
},
["Pointes prolongées"] = {
389721,
},
["Poing de gangrefeu"] = {
389724,
1265751,
1265759,
},
["Cosmetic - SitHigh and Drink Breakable (10.0 Explorers Tankard)"] = {
389730,
},
["Extracteur de cristal"] = {
389731,
389735,
389739,
389740,
389742,
408430,
408432,
408433,
408436,
408437,
461178,
},
["Submersion de flammes"] = {
389732,
},
["Chant de la vie"] = {
389733,
393290,
393291,
393292,
393293,
},
["RTC: RTE (DNT)"] = {
389736,
},
["Anéantissement du mal"] = {
389737,
},
["Kill Credit: Watcher Log Create Item Only"] = {
389738,
},
["[DNT] Primalist Tomorrow Wave 01 Start"] = {
389744,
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
436533,
441562,
449004,
453050,
464288,
464289,
464675,
1252743,
1319262,
1319263,
1319264,
1319265,
1319266,
1319267,
1319268,
1326537,
},
["Force des armes"] = {
389757,
400198,
400803,
},
["[DNT] Primalist Tomorrow Wave 02 Start"] = {
389758,
},
["[DNT] Primalist Tomorrow Wave 03 Start"] = {
389759,
},
["[DNT] Primalist Tomorrow Wave 04 Start"] = {
389760,
},
["Affliction maléfique"] = {
389761,
389845,
},
["Illusion : Maîtrise primordiale"] = {
389768,
390839,
},
["Désenchantement de personnage-joueur"] = {
389769,
},
["Portail vers le boss du caveau d’Azur 02"] = {
389770,
},
["Cosmetic Aura: Lasso [DNT]"] = {
389771,
1270783,
},
["[DNT] Dissolve"] = {
389772,
419119,
1314282,
},
["Portail vers le boss du caveau d’Azur 03"] = {
389773,
},
["Toucher de l’effroi"] = {
389775,
389868,
},
["Cosmetic Aura: Rake [DNT]"] = {
389776,
},
["Rameau d’illusion : lave"] = {
389777,
},
["Requin braconné"] = {
389780,
},
["Parure illusoire : feu"] = {
389782,
390951,
393457,
},
["Noir intégral"] = {
389783,
},
["[DNT] Flying Aura"] = {
389784,
},
["Fragment d’Iridéus"] = {
389785,
},
["Portail de raccourci"] = {
389786,
},
["Proie affaiblie"] = {
389788,
389806,
1247415,
},
["Évènement privé"] = {
389793,
389795,
392679,
392680,
},
["Sigils précis"] = {
389799,
389828,
},
["Start Timer [DNT]"] = {
389800,
401483,
},
["Amalgame sophique"] = {
389801,
390831,
},
["Cosmetic Aura: Jar [DNT]"] = {
389802,
},
["Tome lourd"] = {
389804,
},
["Éjection pyroclastique"] = {
389814,
389825,
389826,
389829,
389830,
389851,
389854,
},
["Cachet de dépit"] = {
389815,
389858,
389860,
390163,
},
["Bouffée de guérison"] = {
389817,
390896,
},
["Souffle réparateur"] = {
389818,
390941,
},
["Sous des ailes rouges"] = {
389820,
},
["Porter une pierre runique"] = {
389821,
403563,
},
["Uldaman: Push Dungeon Quest [DNT]"] = {
389822,
},
["[DNT] Hands on Hips!"] = {
389832,
},
["Cosmetic Aura: Watering Can [DNT]"] = {
389833,
394839,
},
["10.0 Dragonriding - Lithragosa Enable Passengers"] = {
389834,
},
["10.0 Dragonriding - Lithragosa Disable Passengers"] = {
389836,
},
["Kill Credit: Tuskarr Incense [DNT]"] = {
389837,
},
["Kill Credit: Fish Offering [DNT]"] = {
389838,
},
["[DNT] Dragonspawn Holding Paper - Breakable"] = {
389852,
},
["Facility Escape Door Close [DNT]"] = {
389857,
},
["Raining [DNT]"] = {
389862,
},
["Baby's Gore Burst [DNT]"] = {
389863,
},
["Ipko Spirit [DNT]"] = {
389864,
},
["Barrage de Coursevent"] = {
389866,
},
["Création d’appât"] = {
389867,
389986,
},
["Tirs dentelés"] = {
389882,
},
["Rune flottante"] = {
389883,
389884,
389885,
},
["Fire Burst (DNT)"] = {
389888,
389891,
389892,
389893,
389894,
},
["Lava Orb Summon (DNT)"] = {
389889,
},
["Bufflacien bloqué"] = {
389895,
},
["Broken Fishing Pole Stalker Appearance [DNT]"] = {
389897,
},
["Convergence arcanique"] = {
389898,
1226260,
1232413,
1232414,
1232415,
1232590,
1232596,
1232598,
1232645,
},
["[DNT] Risen Heroes Weapon Kill Credit"] = {
389901,
},
["Perte d’énergie de la prison des Titans"] = {
389925,
},
["Orb Visual Updater [DNT]"] = {
389939,
},
["[DNT] Clap Ping"] = {
389940,
},
["Invocation d’un malabar (futur festin, braconné)"] = {
389941,
},
["[DNT] Shock Water"] = {
389944,
},
["Recovering Lost Luggage [DNT]"] = {
389945,
},
["Expulsion en arc"] = {
389951,
390295,
},
["Illusion Despawn Visual [DNT]"] = {
389955,
},
["Invocation de malabar (crabe)"] = {
389961,
},
["[DNT] Fetter"] = {
389974,
},
["Embrasement collectif"] = {
389979,
389980,
389981,
},
["Shocking Blow [NYI]"] = {
389982,
},
["[DNT] Ambush Event Conclusion"] = {
389983,
},
["[DNT] Grounding Spear"] = {
389989,
389993,
390494,
},
["[DNT] Summon Magic Broom"] = {
389990,
},
["Savoir et pouvoir"] = {
389991,
},
["Allonge sinistre"] = {
389992,
389996,
390097,
},
["[DNT] Create Thursday Item - Summon Fish - 1"] = {
389994,
},
["Entaille acharnée"] = {
389997,
},
["Vortex ardent"] = {
389999,
},
["Moto"] = {
390000,
},
["Cyclone de givre"] = {
390006,
390111,
390118,
},
["+4 en forge"] = {
390067,
},
["Tourment de berserker"] = {
390123,
},
["Sceptre de spectacle : feu"] = {
390124,
390149,
391196,
},
["Portail d’accès antique : confins de Rusza’thar"] = {
390126,
},
["Supplice de Titan"] = {
390135,
},
["Tourment de maître-lame"] = {
390138,
},
["Supplice de seigneur de guerre"] = {
390140,
},
["Chasse incessante"] = {
390142,
390212,
},
["Heurt volcanique"] = {
390151,
},
["Déflagration convergente"] = {
390153,
390208,
390214,
},
["Frappes insatiables"] = {
390162,
},
["Maîtrise de la peste"] = {
390166,
},
["Khadgar rencontre Ardenthal et Ailegrise au camp d’Antonidas"] = {
390174,
},
["[DNT] Ping Mushroom"] = {
390199,
},
["Shielding players [DNT]"] = {
390201,
},
["[DNT] Shrinking"] = {
390206,
},
["Course frénétique"] = {
390207,
390355,
390496,
390502,
390531,
390537,
390593,
391739,
},
["Activate Vault Rune [DNT]"] = {
390209,
},
["Surcharge sanglante"] = {
390211,
},
["Invocations des arcanes"] = {
390233,
},
["Sceptre de spectacle : givre"] = {
390235,
390273,
391197,
},
["Rupture de viscères"] = {
390236,
1247379,
1280645,
},
["Inactive Vault Rune [DNT]"] = {
390238,
},
["Entraînement de l’aigle"] = {
390240,
390250,
},
["Matière fongique"] = {
390252,
},
["[DNT] Zorig goes home"] = {
390254,
},
["Trigger Explosives (DNT)"] = {
390257,
392616,
},
["Commandant des morts"] = {
390259,
390260,
390264,
},
["Temps des courses de Dragons"] = {
390261,
390429,
},
["Shocking Cosmetic"] = {
390265,
390266,
},
["Voile de dévastation"] = {
390270,
390271,
},
["Contagion abominable"] = {
390279,
},
["Envol amélioré"] = {
390280,
390356,
390877,
390878,
392564,
},
["Se reposer avec son aigle"] = {
390281,
390282,
},
["Bubbled Duckling Weekly Blocker [DNT]"] = {
390284,
},
["Se reposer avec son faucon"] = {
390285,
},
["Émergence de l’eau"] = {
390293,
441746,
},
["Forme décroissante"] = {
390300,
},
["Écailles endurcies"] = {
390301,
397516,
},
["In Fishing Hole: Grimtusk [DNT]"] = {
390304,
},
["Disjonction arcanique"] = {
390305,
},
["Schedule Mail [DNT]"] = {
390307,
},
["Geysers glaçants"] = {
390323,
390327,
390328,
390331,
390332,
390333,
390334,
},
["Conversation d’intro de l’oiseau"] = {
390325,
},
["Fluide algide"] = {
390326,
},
["Mitrailleur de Tirlevier"] = {
390349,
},
["Compagnon venteux"] = {
390363,
390391,
390395,
},
["[DNT] Apply Override"] = {
390369,
390477,
390729,
390733,
390737,
390741,
},
["Stabilisation de l’arcana"] = {
390372,
390728,
390732,
390736,
390740,
},
["Secouer le bocal"] = {
390374,
390478,
390503,
390726,
390727,
390730,
390734,
390738,
390742,
441961,
},
["Talent provisoire"] = {
390376,
},
["Améliorateur d’envol autorisé"] = {
390379,
},
["[DNT] Titan Holographic Memory"] = {
390383,
397542,
},
["Fragment d’orbe ancien"] = {
390384,
390461,
390462,
},
["Fureur des Aspects"] = {
390386,
397744,
431286,
},
["Cancel Drink Auras [DNT]"] = {
390387,
},
["Surcharge d’herbe élémentaire"] = {
390392,
},
["Water Funnel [DNT]"] = {
390394,
},
["Alimentation de portail d’accès"] = {
390396,
},
["Channel: Elemental Beam [DNT]"] = {
390402,
},
["10.0 Explorers - Ch1Q6 - NPCs Move for Ch2"] = {
390405,
},
["Dissipation de la conduction"] = {
390409,
},
["Putréfaction contrôlée"] = {
390418,
},
["Artéfact des Titans restauré"] = {
390420,
},
["Grêle dévastatrice"] = {
390422,
390424,
390425,
390431,
390432,
390433,
394466,
394468,
394469,
394471,
394472,
394474,
},
["Pétales algides"] = {
390423,
},
["10.0. Blues flying to Thladrazsuz (YGR) [DNT]"] = {
390426,
},
["Fourrure très confortable"] = {
390444,
},
["Entreprendre les quêtes du val Brumeux (phase 2)"] = {
390445,
},
["Nouvel ami"] = {
390446,
},
["Ping d’acceptation de quête de la salle des Aspects"] = {
390447,
},
["Activation terminée"] = {
390448,
},
["Spray Water [DNT]"] = {
390452,
1219703,
},
["Tas de fourrures confortable"] = {
390453,
},
["Bouclier titanesque"] = {
390454,
},
["Conversation: Zeppelin Master [DNT]"] = {
390455,
},
["Holding Crab [DNT]"] = {
390456,
},
["Vitesse titanesque"] = {
390457,
},
["Manipulateur de torrent"] = {
390458,
390459,
390517,
},
["Coquille de mande-torrent"] = {
390460,
390497,
},
["Nectar de panthis"] = {
390466,
},
["Tête d’amanite huileuse"] = {
390467,
},
["Graines infernales"] = {
390468,
},
["Marque de l’arctique"] = {
390471,
390472,
},
["Effluence glaçante"] = {
390473,
},
["Add Vigor [DNT]"] = {
390475,
},
["Portail d’accès antique : observatoire du guet du Firmament"] = {
390491,
},
["Bonus de cobalt"] = {
390493,
},
["Venderthvan Name Override [DNT]"] = {
390495,
},
["Portail d’accès antique : Vakthros"] = {
390498,
},
["Portail d’accès antique : Algeth’ar"] = {
390504,
},
["Flétrissure et putréfaction"] = {
390508,
},
["[DNT] Entrance RP Convo"] = {
390510,
},
["Terre déferlante"] = {
390511,
390512,
390513,
390514,
390541,
390542,
390543,
},
["Lever d’Azur"] = {
390516,
390618,
390621,
},
["Kill Credit: Watcher Log Collected + Create Item ALT"] = {
390519,
},
["[DNT] Hold Nezzie"] = {
390520,
},
["Portail d’accès antique : marges des Éons"] = {
390522,
},
["Résistance au givre"] = {
390528,
},
["Bouffée de chaleur"] = {
390533,
},
["Mande-torrent"] = {
390540,
},
["Surbrillance d’Accélération"] = {
390550,
},
["Surbrillance d’Ascension"] = {
390555,
},
["[DNT] Tremors - Targeting"] = {
390556,
},
["Jaillissement fluvial"] = {
390560,
391737,
},
["Regard de Diurna"] = {
390561,
390569,
},
["Pet Saver Area Trigger"] = {
390562,
},
["La couvée"] = {
390573,
394212,
},
["Porter une lance"] = {
390574,
},
["Paladin Hotfix Test A"] = {
390575,
390629,
},
["Paladin Hotfix Test B"] = {
390576,
390630,
},
["Quitter la vérification d’Irion"] = {
390582,
},
["Trancherondin"] = {
390583,
391736,
},
["Équiper la lance"] = {
390585,
},
["Équiper le bouclier"] = {
390587,
426047,
},
["Porter un bouclier"] = {
390590,
},
["Pierre rituelle de monarque"] = {
390592,
390638,
390643,
390646,
390652,
390764,
390827,
390828,
390829,
390830,
390862,
390863,
390866,
390867,
390884,
390886,
390887,
390890,
},
["[DNT] Humanoid Holding Paper"] = {
390594,
},
["Cocon de toile"] = {
390609,
390791,
},
["Overload - Decay (DNT)"] = {
390611,
},
["Frénésie d’os"] = {
390613,
390624,
390805,
390819,
390836,
},
["Des ténèbres jaillit la Lumière"] = {
390615,
390617,
},
["Rhapsodie"] = {
390622,
390636,
425500,
},
["Appel à l’action"] = {
390623,
},
["Dressage de loutrèke"] = {
390631,
},
["Purification améliorée"] = {
390632,
},
["Cri sismique"] = {
390633,
396646,
},
["Devise +1 : renom 8"] = {
390634,
},
["Pluie de destruction"] = {
390635,
390639,
390647,
390683,
390688,
1297093,
1297102,
1297104,
1297105,
1297107,
1297118,
},
["Archives d’Azur : Ardenthal et Telash rencontrent Sindragosa"] = {
390637,
},
["Faction d’azur"] = {
390640,
},
["Feux d’artifice d’azur"] = {
390641,
},
["Poing monolithique"] = {
390644,
394443,
396317,
428047,
},
["Devise +1 : renom 10"] = {
390645,
},
["Remove Pepper Override Spell [DNT]"] = {
390648,
},
["Terre renaissante"] = {
390650,
390653,
},
["Cristal instable"] = {
390654,
},
["Bénédiction de la tortue de pierre"] = {
390655,
},
["Devise +1 : renom 13"] = {
390656,
},
["Unstable Crystal (DNT)"] = {
390657,
},
["Devise +1 : renom 15"] = {
390658,
},
["Devise +1 : renom 17"] = {
390659,
},
["Arcana explosive"] = {
390660,
},
["In Fishing Hole: Roaring Dragonsprings [DNT]"] = {
390662,
},
["In Fishing Hole: Tyrhold [DNT]"] = {
390663,
},
["In Fishing Hole: Burning Ascent [DNT]"] = {
390664,
},
["Devise +1 : renom 20"] = {
390665,
},
["Grant +1 Currency: Renown 23"] = {
390666,
},
["Protection contre les sorts"] = {
390667,
},
["Bulle retentissante"] = {
390671,
},
["Gravats de monolithe"] = {
390672,
390673,
394446,
394448,
396318,
396320,
428061,
428063,
},
["Chasse tectonique"] = {
390678,
390679,
390680,
390681,
390801,
394430,
394431,
394432,
394433,
394434,
},
["Élève brillant"] = {
390684,
},
["Punition douloureuse"] = {
390686,
},
["Étincelle instable"] = {
390690,
},
["Loc 2 Net 2 Controller Aura [DNT]"] = {
390694,
},
["Loc 3 Net 1 Controller Aura [DNT]"] = {
390695,
},
["Loc 3 Net 2 Controller Aura [DNT]"] = {
390698,
},
["Loc 4 Net 1 Controller Aura [DNT]"] = {
390699,
},
["Loc 4 Net 2 Controller Aura [DNT]"] = {
390700,
},
["Loc 5 Net 1 Controller Aura [DNT]"] = {
390701,
},
["Loc 5 Net 2 Controller Aura [DNT]"] = {
390702,
},
["Tige charnue"] = {
390703,
},
["Graine d’hydro-essence"] = {
390704,
},
["Équilibre crépusculaire"] = {
390705,
390706,
390707,
},
["Faille enflammée"] = {
390715,
390717,
394832,
},
["Tarasèke flamécaille"] = {
390716,
},
["Filet supplémentaire – sources draconiques rugissantes"] = {
390723,
},
["Overload - Frozen (DNT)"] = {
390748,
},
["Overload - Frigid (DNT)"] = {
390751,
390754,
390768,
390769,
},
["Givre surchargé"] = {
390758,
},
["Pierre rituelle de la tortue – vérification de terre"] = {
390762,
},
["Énergie tonitruante"] = {
390763,
390817,
},
["Écrasement de mammouth"] = {
390766,
},
["Rétablissement béni"] = {
390767,
390771,
},
["Invocateur du Vide"] = {
390770,
391218,
},
["Blue Dragonflight over Archives Trigger Aura [DNT]"] = {
390773,
},
["[DNT] Teleport to Camp Aylaag A"] = {
390774,
},
["[DNT] Teleport to Camp Aylaag B"] = {
390775,
},
["[DNT] Teleport to Camp Aylaag C"] = {
390776,
},
["Archives d’Azur : dispute entre Sindragosa et Telash"] = {
390779,
},
["Carapace de la tortue primordiale"] = {
390785,
},
["Crachat électrique"] = {
390788,
},
["Invocation d’un malabar – ours de glace primordial"] = {
390789,
},
["10.0 Unique - Azure Span - Tuskarr - Triggered - Elite - Ice Bear (PN)"] = {
390793,
},
["Cancel Aura - Blue Dragonflight over Archives Trigger Aura [DNT]"] = {
390795,
},
["Primal Avatar Cosmetic"] = {
390796,
},
["[DNT] Summon Spiderlings"] = {
390797,
390803,
456121,
463812,
},
["Destruction d’objet de quête : renom 8"] = {
390799,
},
["Destruction d’objet de quête : renom 10"] = {
390807,
},
["Sang-de-feu volatil"] = {
390808,
392997,
},
["Destruction d’objet de quête : renom 13"] = {
390810,
},
["Destruction d’objet de quête : renom 15"] = {
390812,
},
["Destruction d’objet de quête : renom 17"] = {
390813,
},
["Destruction d’objet de quête : renom 20"] = {
390814,
},
["Destroy Quest Item: Renown 23"] = {
390815,
},
["Anim Replace [DNT]"] = {
390816,
1239425,
},
["Create Imitation Crab [DNT]"] = {
390820,
},
["Bâtonnet runique en draconium"] = {
390823,
},
["Overload - Windswept (DNT)"] = {
390824,
390841,
390843,
},
["Bâtonnet runique en khaz’gorite"] = {
390825,
},
["Repentance"] = {
390832,
390844,
},
["Pierre rituelle de la tortue – vérification du feu"] = {
390833,
},
["Lacération primordiale"] = {
390834,
391734,
},
["Bénédiction de la tortue de feu"] = {
390835,
},
["Rage de la tortue primordiale"] = {
390838,
},
["Poison de pince"] = {
390840,
},
["Missive draconique d’inventivité"] = {
390847,
},
["Missive draconique d’ingéniosité"] = {
390848,
},
["Missive draconique de fabrication multiple"] = {
390849,
},
["Missive draconique de vitesse d’artisanat"] = {
390850,
},
["Missive draconique de finesse"] = {
390851,
},
["Missive draconique de perception"] = {
390852,
},
["Missive draconique d’adresse"] = {
390853,
},
["Bâton de désenchantement de Khadgar"] = {
390855,
},
["Spores revigorantes"] = {
390856,
415252,
415375,
415377,
415383,
},
["[DNT] Drake Grotto WQ - 1 - Kill Credit"] = {
390857,
},
["Invocation d’un malabar – élémentaire d’eau primordial"] = {
390858,
},
["Event Ping [DNT]"] = {
390859,
},
["Pierre rituelle de la tortue – vérification de l’eau"] = {
390868,
},
["Bénédiction de la tortue des mers"] = {
390869,
},
["Dance! [DNT]"] = {
390870,
390871,
390901,
},
["Gavée"] = {
390872,
},
["Vrilles infectes"] = {
390873,
390940,
},
["Ouverture de la sacoche"] = {
390875,
},
["Hydroglisseurs d’Iskaara"] = {
390876,
},
["Chœur de guérison"] = {
390881,
390885,
},
["[DNT] Throw Net - Override Button"] = {
390882,
},
["Revigoration élémentaire"] = {
390891,
},
["Balayage de forge"] = {
390892,
390897,
},
["Bulles savonneuses."] = {
390894,
},
["Pierre rituelle de la tortue – vérification des vents"] = {
390898,
},
["Bénédiction de la tortue des vents"] = {
390899,
},
["Lancer le bouquet"] = {
390907,
427700,
},
["Charge persistante"] = {
390911,
},
["Graines explosives"] = {
390912,
390915,
},
["Volée ignoble"] = {
390916,
390922,
390923,
390924,
392135,
395654,
},
["Toucher de la tortue primordiale"] = {
390917,
},
["Invocation de chien cendreux 2"] = {
390928,
390931,
},
["Invocation de chien cendreux 3"] = {
390929,
},
["Griffes de vent"] = {
390930,
},
["Crachat huileux"] = {
390934,
391740,
},
["[DNT] Spell Active Aura - Eclipse Lake WQ 02"] = {
390935,
},
["Souhait de la tortue primordiale"] = {
390936,
},
["[DNT] Watergliders - Override Button"] = {
390937,
},
["Invocation d’un malabar (futur festin)"] = {
390939,
},
["Piqûre aiguë"] = {
390942,
390944,
},
["Cataclysme électrique"] = {
390943,
390957,
390958,
390959,
390960,
390963,
390965,
391036,
},
["[DNT] Carefree Drakerider Rider"] = {
390945,
},
["Frozen Channel: Read Floating Book (Dragon) (BlueFX) [DNT]"] = {
390946,
},
["Oraison"] = {
390947,
454689,
},
["Dragonriding: Reset [DNT]"] = {
390950,
},
["Éclaboussures de magma"] = {
390952,
390953,
390955,
390969,
390970,
},
["Gestion de crise"] = {
390954,
},
["[DNT] Cancel Spells - Eclipse Lake WQ 02"] = {
390966,
},
["Échos prismatiques"] = {
390967,
},
["Break Chains (DNT)"] = {
390973,
},
["Invocation primordiale"] = {
390975,
390986,
391075,
391076,
391122,
},
["Reticle [DNT]"] = {
390976,
},
["Prières du vertueux"] = {
390977,
},
["Pontife"] = {
390980,
390989,
},
["[DNT] Cancel Net - Eclipse Lake WQ 02"] = {
390985,
},
["Terre en destruction"] = {
390990,
390997,
},
["Tissage de lumière"] = {
390992,
390993,
},
["Voix d’harmonie"] = {
390994,
},
["RTC [DAO] Dracthyr Arrive at Orgrimmar [DNT]"] = {
390998,
},
["RTC [DAS] - Dracthyr Arrive at Stormwind [DNT]"] = {
390999,
},
["Invocation de putrions"] = {
391002,
391003,
},
["Se focalise sur le créateur de démon"] = {
391004,
444706,
},
["Refus de mourir"] = {
391006,
},
["Message urgent du héraut"] = {
391008,
},
["Maintain Aura: Herald Flaps [DNT]"] = {
391009,
},
["Corsaire"] = {
391012,
},
["Imprégnation de flammes"] = {
391018,
391247,
1293971,
1298489,
},
["Arcana vaguement stabilisée"] = {
391023,
391025,
},
["Orbe d’arcana"] = {
391024,
},
["Barrière orageuse"] = {
391031,
},
["Griffes primordiales"] = {
391037,
393617,
},
["Blizzard localisé"] = {
391038,
},
["Atmosphère convergente"] = {
391039,
391040,
},
["Channel: Earth Orb [DNT]"] = {
391041,
},
["Pierre de foyer de sage-du-vent ohn’ir"] = {
391042,
},
["Saignement effroyable"] = {
391045,
},
["Pistolet"] = {
391046,
391819,
},
["Bringue rohart"] = {
391048,
391067,
391069,
391070,
391071,
391072,
391073,
391074,
},
["Bouclier de tempête"] = {
391050,
391130,
1306373,
1306375,
1310355,
1310361,
1310363,
1311769,
},
["Cercle terrestre"] = {
391051,
},
["Bringue poissonnière rohart"] = {
391052,
391053,
391059,
391060,
391061,
391062,
391063,
391064,
391065,
},
["Pousse protectrice"] = {
391081,
},
["Fragmented Memory Missile [DNT]"] = {
391087,
},
["Raffinage d’herbes – |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
391088,
438811,
},
["Raffinage d’herbes – |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
391089,
438812,
},
["Grande éclaboussure"] = {
391091,
391629,
414626,
},
["Sélection des dégâts"] = {
391096,
418124,
},
["Perforation cruelle"] = {
391098,
391788,
},
["Évangélisme ténébreux"] = {
391099,
},
["Sélection évitée"] = {
391100,
},
["Pousser la boule de neige"] = {
391103,
},
["Prendre la hache"] = {
391105,
},
["Présence effroyable"] = {
391107,
445268,
445275,
1258804,
1288624,
1288635,
},
["Cancel Axe [DNT]"] = {
391108,
},
["Duroz Axe Stalker Appearance 2 [DNT]"] = {
391111,
},
["Protection des Dragons déchus"] = {
391117,
392255,
},
["Souffle de givre-sort"] = {
391118,
391120,
},
["[DNT] Snowball Size"] = {
391119,
},
["Cutting Winds [DNT]"] = {
391121,
},
["Ombres perforantes"] = {
391125,
391128,
1316791,
1316802,
1316803,
1316804,
1316805,
},
["Conversation Aura: Talk/Cheer/Laugh [DNT]"] = {
391126,
},
["Conversation Aura: Talk/Laugh [DNT]"] = {
391127,
},
["[DNT] Area Aura - Drake Grotto"] = {
391131,
},
["Invocation suprême"] = {
391132,
},
["Fish Bolts Away (cosmetic)"] = {
391135,
},
["Coup d’épaule"] = {
391136,
391143,
436652,
},
["[DNT] Centaur Chef's Hat"] = {
391139,
},
["Fish Bolts Away (cosmetic, lava)"] = {
391141,
},
["Parangon de zélote"] = {
391142,
},
["[DNT] Dryad Waiter"] = {
391145,
},
["[DNT] Destroy Snowball"] = {
391146,
391342,
},
["Couvée d’œufs d’obsidienne"] = {
391148,
391155,
395437,
},
["[DNT] Tremor"] = {
391149,
391150,
},
["[DNT] Free Guard - Ping"] = {
391153,
},
["Roule ma boule"] = {
391157,
391360,
},
["Dragonnet d’obsidienne"] = {
391162,
391163,
391164,
391167,
391168,
391169,
391317,
391332,
391334,
395439,
},
["Bisquius Visual [DNT]"] = {
391170,
},
["[DNT] Kill Credit - Rebellious Cliffs WQ"] = {
391173,
},
["Berserk : cœur de lion"] = {
391174,
},
["Cosmetic - Hold Meat"] = {
391175,
},
["Baguette en écorce tordue enchantée"] = {
391176,
},
["Volée de flammes antiques"] = {
391177,
391180,
391182,
},
["Torche d’éveil primordial"] = {
391179,
},
["Landing RTC Blocker Aura [DNT]"] = {
391181,
},
["[DNT] Area Painting Aura - Rebellious Cliffs"] = {
391183,
},
["Landing RTC Blocker Aura Cancel [DNT]"] = {
391184,
},
["Extrait d’invocation primordiale"] = {
391185,
},
["Remuer"] = {
391187,
391188,
391190,
},
["Flamme de Dragonnet"] = {
391193,
395315,
411735,
},
["Transformation d’œuf d’obsidienne"] = {
391199,
391201,
},
["Ruptures sismiques"] = {
391204,
391206,
391217,
391220,
467066,
},
["[DNT] Icy Boulder"] = {
391207,
},
["Prières revitalisantes"] = {
391208,
},
["Ping de Dragonnet d’obsidienne"] = {
391210,
391211,
391212,
},
["[DNT] Storms - Not Valid For Storms"] = {
391219,
},
["Harmonie avec la Chute d’eau"] = {
391222,
},
["Seated (Med Chair) Talk>Talk [DNT]"] = {
391224,
},
["Conversation Aura: Seated Talk/Exclamation [DNT]"] = {
391225,
},
["Begin Ritual Position [DNT]"] = {
391227,
},
["Toucher aliénant"] = {
391228,
391232,
},
["Exclamation>Yes (Seated Med Chair) [DNT]"] = {
391229,
},
["Courroux de Tarjin"] = {
391231,
},
["Service divin"] = {
391233,
},
["Appareil d’immortalité limitée"] = {
391239,
},
["Immortalité limitée"] = {
391241,
397013,
},
["Chargement de fournitures"] = {
391245,
},
["Find Supply Laden Humanoids (DNT)"] = {
391248,
},
["Roll For Supply Laden (DNT)"] = {
391249,
391250,
391258,
391259,
},
["Moteur de Tyr électrifié"] = {
391252,
},
["Find Supply Laden Beasts  (DNT)"] = {
391256,
},
["Throw Orb [DNT]"] = {
391262,
},
["Ice Hole Freezing [DND]"] = {
391263,
},
["Blessure (30%)"] = {
391266,
},
["Châtiment de la terre"] = {
391268,
391269,
},
["Réflexes affûtés"] = {
391271,
1271964,
},
["Lame accélérée"] = {
391275,
},
["Generic - Scale NPC by 70%"] = {
391276,
},
["[DNT] Snowman!"] = {
391277,
},
["Dracthyr Starting Experience - Stormwind Gate Scene Cancel [DNT]"] = {
391278,
},
["Dracthyr Starting Experience - Orgrimmar Gate Scene Cancel [DNT]"] = {
391279,
},
["Énergie débridée"] = {
391280,
392086,
1293612,
1293616,
},
["Esprits tourmentés"] = {
391284,
},
["Armure foudroyée"] = {
391285,
},
["Risque de glissade"] = {
391287,
},
["Douleur de la mort"] = {
391288,
391371,
},
["Offrande de Mérithra"] = {
391289,
},
["Brûlure de Dragonnet"] = {
391292,
391533,
411734,
},
["Griffe de brèche-temps"] = {
391293,
},
["Ombres maîtrisées"] = {
391296,
},
["Catharsis"] = {
391297,
391314,
391321,
405029,
},
["Fragmentation cristalline"] = {
391302,
},
["Fragmentation élémentaire"] = {
391304,
},
["Retombée imprégnée"] = {
391306,
391592,
396351,
396412,
396538,
},
["Apparition de Cathane à proximité"] = {
391307,
},
["Brise forcissante"] = {
391311,
},
["Haute couture"] = {
391312,
},
["Plongeon en piqué"] = {
391313,
391707,
391725,
},
["Réaction explosive"] = {
391322,
396365,
},
["Nokhudon Proving Grounds VO Cooldown Aura Player Death"] = {
391325,
},
["Volée sismique"] = {
391326,
391328,
391329,
391333,
391856,
391858,
391859,
},
["Téléportation à l’assaut des Primalistes au camp d’Antonidas"] = {
391335,
},
["Déraison"] = {
391338,
},
["Rénovation surpuissante"] = {
391339,
430538,
},
["Appeler un Dragonnet d’obsidienne"] = {
391340,
},
["Bourrasque puissante"] = {
391341,
},
["The Boulder[DNT]"] = {
391343,
},
["[DNT] Snowball Periodic Scale"] = {
391344,
},
["Le Rocher"] = {
391346,
391350,
391666,
391670,
391678,
391684,
391742,
},
["Lacérer et déchirer"] = {
391347,
468633,
1214614,
1231388,
1240436,
1287650,
},
["Cible repoussée sur plateforme latérale"] = {
391351,
},
["Annulation de la bénédiction de la Chute d’eau"] = {
391352,
},
["Message des Maruuks"] = {
391357,
},
["Maintain Aura: Hunting Bird [DNT]"] = {
391358,
},
["[test] Fire Breath RTPC"] = {
391361,
},
["Message d’Iskaara"] = {
391365,
},
["Maintain Aura: Rowie [DNT]"] = {
391366,
},
["Camouflage Visual"] = {
391372,
},
["Bouton Appliquer pour créer l’étincelle"] = {
391373,
},
["[DNT] Conditioned Shiny Visual"] = {
391375,
391377,
391379,
},
["Une situation désespérée"] = {
391381,
},
["Semelles renforcées"] = {
391383,
},
["Bûcher magmatique"] = {
391384,
},
["Faille en fusion"] = {
391385,
},
["Régler le niveau de la clé mythique sur 36"] = {
391388,
},
["Régler le niveau de la clé mythique sur 37"] = {
391390,
},
["Régler le niveau de la clé mythique sur 38"] = {
391391,
},
["Régler le niveau de la clé mythique sur 39"] = {
391392,
},
["Régler le niveau de la clé mythique sur 40"] = {
391393,
},
["Weapon Visual Kolgar 2 [DNT]"] = {
391394,
},
["Gangrecœur erratique"] = {
391397,
},
["Sanguin"] = {
391398,
},
["Afflux d’insanité"] = {
391399,
409129,
},
["Fouet mental : insanité"] = {
391401,
391403,
},
["Putréfaction dégoulinante"] = {
391404,
391463,
},
["Kolgar Conditional Transform [DNT]"] = {
391405,
},
["Hochenblume"] = {
391406,
},
["[test] Sorts renforcés RTPC v2"] = {
391408,
},
["Harmonie de jadefeu"] = {
391412,
},
["Gnoll Back Banner x3 [DNT]"] = {
391413,
},
["Emprise de l’océan"] = {
391414,
461781,
},
["Hochenblume luxuriante"] = {
391415,
421224,
},
["[DNT] Salute!"] = {
391416,
1316701,
},
["Mouvement des océans"] = {
391417,
391426,
391744,
461784,
},
["Loreweaver's Shield TBD"] = {
391420,
},
["Ocean's Motion[DNT]"] = {
391422,
},
["Hochenblume balayée par le vent"] = {
391431,
},
["Saxifrage"] = {
391441,
},
["[DNT] Gelikyr Overlook Ice Beam"] = {
391442,
},
["Wrath of the Sea[DNT]"] = {
391443,
391573,
461801,
},
["Pavot à bulle"] = {
391444,
},
["Colère des océans"] = {
391445,
391449,
461785,
461789,
},
["Écorce tordue"] = {
391447,
},
["Pick Renown Quest Giver Maintain Aura [DNT]"] = {
391448,
},
["Carte invoquée"] = {
391451,
},
["Rince-bouche"] = {
391453,
},
["Wrath of the Sea [DNT]"] = {
391455,
391456,
391462,
391464,
391465,
391466,
391467,
391468,
391469,
391478,
391483,
391484,
391486,
391487,
391490,
391494,
391569,
},
["Renforcement de lave"] = {
391457,
403235,
},
["Terre sanguine"] = {
391458,
391459,
},
["Hochenblume algide"] = {
391460,
},
["Cristal légèrement glacé"] = {
391461,
},
["Spores purifiantes"] = {
391471,
391577,
414883,
414884,
},
["Fabrication d’équipement de pêche de Tavio"] = {
391473,
},
["Area Trigger Death Count TEST"] = {
391474,
},
["Inspiration d’obsidienne"] = {
391482,
},
["Cancel Maintain Auras [DNT]"] = {
391485,
1279784,
},
["Poussière réactive"] = {
391488,
391570,
},
["Obsidian Inhale Trigger"] = {
391489,
},
["Heurt robuste"] = {
391491,
},
["Hochenblume décomposée"] = {
391492,
},
["Minerai fumant"] = {
391493,
},
["Hochenblume touchée par les Titans"] = {
391496,
},
["Explosion de Dragonnet"] = {
391497,
411736,
},
["Hochenblume ardente"] = {
391498,
},
["Saxifrage ardente"] = {
391499,
},
["Saxifrage décomposée"] = {
391500,
},
["Saxifrage algide"] = {
391501,
},
["Saxifrage luxuriante"] = {
391502,
421226,
},
["Saxifrage touchée par les Titans"] = {
391503,
},
["Saxifrage balayée par le vent"] = {
391504,
},
["Pavot à bulle ardent"] = {
391505,
},
["Écorce tordue ardente"] = {
391506,
},
["Pavot à bulle décomposé"] = {
391507,
},
["Écorce tordue décomposée"] = {
391508,
},
["Pavot à bulle algide"] = {
391509,
},
["Écorce tordue algide"] = {
391510,
},
["Pavot à bulle luxuriant"] = {
391511,
421176,
},
["Écorce tordue luxuriante"] = {
391512,
421227,
},
["Pavot à bulle touché par les Titans"] = {
391513,
},
["Écorce tordue touchée par les Titans"] = {
391514,
},
["Pavot à bulle balayé par le vent"] = {
391515,
},
["Écorce tordue balayée par le vent"] = {
391516,
},
["Guépard en chasse"] = {
391522,
391575,
},
["Fuite du guépard"] = {
391523,
391579,
391580,
},
["Annoying Protowhelp: Target Selector [DNT]"] = {
391524,
},
["Gueule béante d’Algeti"] = {
391525,
},
["Proto-dragonnet agaçant"] = {
391526,
},
["Fire Breath: Target Selector [DNT]"] = {
391530,
417199,
},
["Couper la main"] = {
391531,
},
["Couverture d’embuscade"] = {
391532,
},
["Réinitialisation de piège"] = {
391536,
},
["Soutien d’Ashamane"] = {
391538,
391548,
421440,
421442,
1244546,
},
["[DNT] [IGC] Return to the Seat of the Aspects"] = {
391543,
},
["Progression des ténèbres"] = {
391546,
391547,
},
["Surcharge d’herbe touchée par les titans"] = {
391557,
},
["Surcharge d’herbe ardente"] = {
391558,
},
["Surcharge d’herbe balayée par le vent"] = {
391560,
},
["Surcharge d’herbe algide"] = {
391562,
},
["Fishing (Tuskarr Pole + Giant Bobber) [DNT]"] = {
391563,
},
["Surcharge d’herbe putréfiée"] = {
391564,
},
["Froid insidieux"] = {
391566,
391568,
},
["Protection obscure"] = {
391571,
},
["Teinture draconique"] = {
391574,
391662,
},
["Aura d’agressivité réduite"] = {
391576,
},
["[DNT] RP Combat aura - periodic"] = {
391583,
},
["Enlever la glace"] = {
391587,
},
["Lit [DNT]"] = {
391588,
},
["Carré de côtes cuites au charbon"] = {
391589,
},
["Porte-charbon"] = {
391590,
},
["Thé de feuillargent au citron"] = {
391594,
411178,
},
["Thé de cendrelle à la cannelle"] = {
391596,
},
["Œuf rubis naissant"] = {
391597,
391604,
391606,
391607,
394417,
394418,
394419,
394421,
394422,
},
["[DNT] Start PT Chest Scenario"] = {
391598,
},
["[DNT] Spawn PT Lootable Chest"] = {
391601,
},
["Tarte aux baies d’Aruunem"] = {
391603,
},
["Costume de Centaure bon marché"] = {
391605,
391608,
},
["Créer une imprégnation primordiale concentrée"] = {
391609,
},
["Chaînes de vent"] = {
391610,
},
["Moisissure rampante"] = {
391613,
},
["Brochette fleurie des Serres-Rocheuses"] = {
391615,
},
["Salade de rêve druidique"] = {
391618,
412533,
},
["Punch aux fruits du Dragon"] = {
391619,
},
["Homard poché à l’azsunienne"] = {
391620,
},
["Nuage de poison ancien"] = {
391621,
},
["Transports - Crew Runs On (DNT)"] = {
391623,
391691,
},
["Arquevin millésimé rare"] = {
391624,
},
["Souffle de l’ombre"] = {
391625,
466868,
467218,
467220,
472217,
},
["Poisson-chat caramélisé du capitaine"] = {
391626,
},
["Cocktail de crevettes-mantes"] = {
391628,
},
["KC: Campfire [DNT]"] = {
391630,
},
["Lait de chèvre de Venrik"] = {
391635,
412535,
},
["[DNT] Dust Kick-up Passenger"] = {
391636,
},
["Essence de l’ombre de Solethus"] = {
391637,
},
["[DNT] Cancel Dust Kick-up Passenger"] = {
391638,
},
["[DNT] Start PT Timer"] = {
391640,
},
["Nouilles à la brume de mer sautées"] = {
391641,
},
["Wraps impériaux frits"] = {
391643,
},
["Frostbite's KC: Campfire Catch Up Aura [DNT]"] = {
391644,
},
["Poivrons farcis au roquefort"] = {
391645,
412536,
},
["Channel: Red Magic [DNT]"] = {
391646,
},
["Channel: Red Magic Enchant [DNT]"] = {
391647,
},
["Lance-balles"] = {
391648,
},
["Bombes collantes"] = {
391650,
404439,
404442,
1262384,
1321570,
},
["Feu nourri"] = {
391651,
1253807,
},
["Portail d’accès antique : sanctuaire Ombragé"] = {
391652,
},
["Gâteau aux pommettes piquantes"] = {
391653,
412537,
},
["Channel: Red Magic - Moving [DNT]"] = {
391654,
},
["[DNT] Elemental Spawn"] = {
391655,
394534,
},
["Délice de panna cotta aux busseroles"] = {
391657,
},
["Ramassage de teinture draconique"] = {
391658,
},
["Coulée de glace"] = {
391659,
},
["Stalagmite"] = {
391660,
},
["Channel: Carry Bookstack [DNT]"] = {
391661,
391663,
},
["Espresso sélectionné par Moira"] = {
391664,
},
["[DNT] Squish Bug"] = {
391665,
},
["Lancer de teinture draconique"] = {
391667,
},
["Ravitaillement corrompu"] = {
391672,
391674,
},
["Won't Light Until RP Is Done [DNT]"] = {
391675,
},
["Destroy Foci (DNT)"] = {
391676,
},
["Mutation draconique"] = {
391677,
},
["Boussole enchantée"] = {
391679,
},
["Channel: Read Dragon Book (SitChair) [DNT]"] = {
391680,
},
["Volonté d’obsidienne"] = {
391681,
},
["Créer une imprégnation primordiale"] = {
391682,
},
["Eating Fish [DNT]"] = {
391687,
},
["Énergie de portail d’accès -1"] = {
391692,
},
["Plateau de fromages raffinés de Talador"] = {
391693,
412534,
},
["Purge de l’alimentation"] = {
391694,
391699,
},
["Courant mortel"] = {
391696,
391711,
411001,
413562,
},
["[DNT] Self Healing Aura"] = {
391698,
},
["Double griffure"] = {
391700,
},
["Fire Wall Protection (DNT)"] = {
391701,
},
["Gryphon Goggles & Engineering Gear [DNT]"] = {
391708,
},
["Férocité galopante"] = {
391709,
391710,
},
["Tenir une carte de Hearthstone"] = {
391712,
},
["Channel: Look Through Spyglass (Gnome Female) [DNT]"] = {
391721,
},
["Cristal un peu glacé"] = {
391728,
},
["Cristal moyennement glacé"] = {
391729,
},
["Cristal très glacé"] = {
391730,
},
["Frappe typhon"] = {
391732,
400355,
},
["Kill Credit: Watcher Log Collected + Create Item - OG"] = {
391745,
},
["Kill Credit: Watcher Log Collected Credit Only"] = {
391746,
},
["Pétales de ruisselette"] = {
391747,
},
["Barbillons de chardon crochu"] = {
391748,
},
["Don du bosquet"] = {
391749,
},
["Feuilles de terata"] = {
391750,
},
["Bulbes de cloche des rivières"] = {
391751,
},
["Pétales d’acérelle"] = {
391752,
},
["Baies d’hiver"] = {
391753,
},
["Fongifléau"] = {
391754,
},
["Orbe tellurique"] = {
391756,
},
["Fibres de lactacée"] = {
391758,
},
["Baies de cuppressa"] = {
391759,
},
["Malédiction du butin draconique"] = {
391762,
},
["Extrait doré"] = {
391763,
},
["Extrait magenta doré"] = {
391764,
},
["Carapace de magma"] = {
391765,
},
["Fibres de fleur de vigne"] = {
391766,
},
["Graine de gratona"] = {
391767,
},
["Racine de Thaldraszus"] = {
391768,
},
["Éruption du Dragon"] = {
391769,
391770,
391771,
391772,
391773,
392540,
},
["Menu alléchant"] = {
391775,
},
["Armoire aux capes infinies"] = {
391776,
391777,
391789,
392003,
},
["[DNT] Flag Tracking Quest: Garden Party - 0X - Start"] = {
391778,
},
["[DNT] Flag Tracking Quest: Garden Party - XX - End"] = {
391779,
},
["Placard à capes d’Irion"] = {
391780,
},
["Lacération de plaies ouvertes"] = {
391785,
391786,
},
["[DNT] Fish Food"] = {
391787,
},
["Cape de grue fabuleuse"] = {
391796,
},
["Dragonwhelp Wear Hat: Witch [DNT]"] = {
391797,
},
["Sceptre de spectacle : air"] = {
391806,
393353,
393356,
},
["Sceptre de spectacle : terre"] = {
391807,
393369,
393370,
},
["Sceptre de spectacle : ordre"] = {
391808,
393373,
393375,
},
["Parure illusoire : givre"] = {
391809,
393410,
},
["Parure illusoire : air"] = {
391810,
393415,
},
["Parure illusoire : terre"] = {
391811,
393422,
},
["Parure illusoire : ordre"] = {
391812,
393440,
},
["Illusion : air primordial"] = {
391813,
392448,
},
["Illusion : terre primordiale"] = {
391814,
392469,
},
["Illusion : feu primordial"] = {
391815,
392473,
},
["Illusion : givre primordial"] = {
391816,
392475,
},
["Réplique du voile de détermination"] = {
391822,
},
["Gorloc Shore Field Experiment Cancel [DNT]"] = {
391824,
},
["Réplique de Xing-Ho, Souffle de Yu’lon"] = {
391831,
},
["Vélocidrake vogue-vents : armure de couleur argent et bleu"] = {
391832,
},
["Drake des hautes-terres : armure de couleur argent et bleu"] = {
391834,
},
["Xing-Ho, Souffle de Yu’lon"] = {
391835,
391843,
},
["Drake-sauvage des falaises : armure de couleur argent et bleu"] = {
391836,
},
["Drake des hautes-terres : armure de couleur acier et jaune"] = {
391845,
},
["Drake-sauvage des falaises : armure de couleur acier et jaune"] = {
391846,
},
["Réplique de Jina-Kang, Bonté de Chi Ji"] = {
391847,
},
["Vélocidrake vogue-vents : armure de couleur acier et orange"] = {
391848,
},
["Jing-Kang, Bonté de Chi Ji"] = {
391857,
},
["Réplique de Qian-Le, Courage de Niuzao"] = {
391862,
},
["Qian-Le, Courage de Niuzao"] = {
391863,
},
["Cape des mauvais choix"] = {
391868,
},
["Ténacité du tigre"] = {
391872,
391873,
391874,
},
["Impulsion frénétique"] = {
391875,
391876,
},
["Cancel (DNT)"] = {
391884,
391887,
391902,
397390,
397404,
468722,
1214900,
1266304,
},
["Cape énergisée"] = {
391886,
392079,
},
["Stalac-misère"] = {
391893,
391895,
391899,
391905,
391907,
391912,
391917,
391920,
391921,
391922,
391923,
391924,
391925,
391927,
391928,
391929,
391930,
391931,
391932,
391933,
391935,
391936,
391937,
391938,
391941,
391942,
391943,
391945,
},
["Cape violette puissante"] = {
391897,
},
["Fist Weapon Visual - Drakonid Breaker [DNT]"] = {
391901,
},
["[DNT] Shrink"] = {
391904,
},
["Capuche et cape noires assorties"] = {
391906,
},
["Charge caquetante"] = {
391913,
391919,
},
["Embuscade élémentaire"] = {
391914,
},
["Fleur féerique enchantée par magie"] = {
391949,
},
["Cape légèrement corrompue"] = {
391950,
},
["Bouclier féerique enchanté par magie"] = {
391952,
},
["Vitesse féerique enchantée par magie"] = {
391954,
},
["Lancer le piège d’eau"] = {
391963,
392244,
392247,
},
["Hold Stone Figure [DNT]"] = {
391966,
},
["Pendentif prestigieux de protection de Prestéclat"] = {
391968,
},
["Bouclier de vent protecteur de Prestéclat"] = {
391973,
},
["Pipspark's Wind Shield of Protection Dummy"] = {
391976,
},
["Taille-veines"] = {
391978,
},
["Carry Rock [DNT]"] = {
391981,
},
["Invocation d’un portail primaliste"] = {
391984,
},
["Dragon Isles All Creatures Spawn Spell (DNT)"] = {
391986,
391987,
},
["Charge tempétueuse"] = {
391989,
394572,
394581,
439476,
},
["Charge concentrée"] = {
391992,
394582,
},
["Charge dispersée"] = {
391993,
392196,
394583,
395781,
},
["Bolas entravantes"] = {
391999,
},
["Raszageth Phase Transition Info Dummy"] = {
392000,
},
["Caneton bien nourri"] = {
392001,
392004,
392005,
392157,
},
["Récompense de suite de quêtes : essence en bouteille"] = {
392002,
},
["Corne abîmée de Bêla"] = {
392008,
},
["Charge de Bêla"] = {
392009,
392011,
},
["Chèvre surprise"] = {
392010,
392064,
},
["Choc de golem"] = {
392013,
442924,
442928,
452009,
1239731,
},
["Poursuite sismique"] = {
392014,
392015,
392016,
392017,
},
["Météo incendiaire"] = {
392018,
392028,
},
["Point d’ébullition"] = {
392021,
392022,
1265790,
1265968,
1265982,
},
["Djaradin assis"] = {
392024,
},
["[DNT] Aggro VO Check"] = {
392026,
},
["Contournement de l’affichage de l’énergie"] = {
392029,
},
["Jaillissements brûlants"] = {
392033,
392035,
392037,
392043,
},
["Bourrasque condensée"] = {
392034,
392048,
392049,
},
["Traîne un orbe fracassé"] = {
392039,
392040,
},
["Libération d’esprit"] = {
392042,
},
["Météo glaciale"] = {
392044,
392045,
},
["Météo orageuse"] = {
392046,
392050,
},
["[Debug Raszageth] Affaiblir les prisons des Titans de 10%"] = {
392047,
},
["Météo terrestre"] = {
392052,
392056,
},
["Bataille de Dragons"] = {
392057,
},
["Réplique de Gong-Lu, Force de Xuen"] = {
392067,
},
["Wind - centaur flavor [DNT]"] = {
392068,
392102,
392107,
392112,
},
["Gong-Lu, Force de Xuen"] = {
392069,
},
["Ping d’esprit déchu"] = {
392070,
},
["Fleurs du spa"] = {
392071,
},
["Cape de plumes fabuleuse"] = {
392074,
},
["[DNT] Ping Softpaw"] = {
392076,
},
["[DNT] Generic Sound Squisher - Object Obliterator"] = {
392077,
1294001,
},
["Glacé"] = {
392078,
},
["[DNT]Energy Display Override Aura"] = {
392081,
},
["Salve des arcanes"] = {
392082,
392083,
392085,
1244985,
1258452,
1258453,
},
["Cellule arcanique instable"] = {
392090,
392100,
392104,
392148,
},
["Suite de quêtes : escalade"] = {
392092,
},
["Suite de quêtes : catalogage"] = {
392095,
},
["Sables érosifs"] = {
392097,
},
["Pilonneur forge-fer"] = {
392098,
397432,
397442,
397443,
397444,
},
["Dormance nourricière"] = {
392099,
392101,
392103,
},
["Sables rugissants"] = {
392106,
392113,
},
["Wearing Hot Springs Lei [DNT]"] = {
392109,
},
["[DNT] Summon Snowman Base"] = {
392114,
},
["Xylocarde régénérateur"] = {
392116,
392117,
},
["Annulation du déguisement"] = {
392120,
},
["[DNT] Achievement Credit - Earth"] = {
392121,
},
["[DNT] Match Size"] = {
392122,
},
["Cuissot très épicé"] = {
392123,
412531,
},
["Étreinte du rêve"] = {
392124,
392146,
392147,
},
["Livre de téléportation"] = {
392130,
392139,
},
["Morsure infâme"] = {
392131,
392132,
},
["Wearing a Mud mask [DNT]"] = {
392134,
},
["Boule arcanique instable"] = {
392136,
392137,
392138,
},
["[DNT] Achievement Credit - Air"] = {
392140,
},
["Conduits de lave"] = {
392141,
392145,
},
["[DNT] Achievement Credit - Fire"] = {
392142,
},
["[DNT] Achievement Credit - Water"] = {
392143,
},
["[DNT]Gazebo Junk Kill Credit Spell"] = {
392144,
},
["[DNT] Despawn Aura"] = {
392154,
433387,
1295344,
},
["[DNT] Pushed Snowball"] = {
392155,
},
["Caneton téméraire"] = {
392158,
392246,
},
["Barrage de castors"] = {
392159,
392161,
},
["Pierre de puissance azur"] = {
392164,
392165,
392166,
},
["Flore éternelle"] = {
392167,
1244286,
1244315,
1244331,
1244341,
1244470,
},
["Tenue du dimanche de la Tirisgarde"] = {
392169,
},
["Rose du val"] = {
392170,
392171,
},
["DNT - Dragonscale Expedition - Rank 02 Unlock Quest"] = {
392172,
},
["DNT - Dragonscale Expedition - Rank 03 Unlock Quest"] = {
392173,
},
["DNT - Dragonscale Expedition - Rank 04 Unlock Quest"] = {
392174,
},
["DNT - Dragonscale Expedition - Rank 05 Unlock Quest"] = {
392175,
},
["DNT - Dragonscale Expedition - Rank 07 Unlock Quest"] = {
392176,
},
["DNT - Dragonscale Expedition - Rank 09 Unlock Quest"] = {
392177,
392178,
},
["DNT - Dragonscale Expedition - Rank 11 Unlock Quest"] = {
392179,
},
["DNT - Dragonscale Expedition - Rank 13 Unlock Quest"] = {
392180,
396930,
},
["DNT - Dragonscale Expedition - Rank 14 Unlock Quest"] = {
392181,
},
["DNT - Dragonscale Expedition - Rank 15 Unlock Quest"] = {
392182,
},
["DNT - Dragonscale Expedition - Rank 16 Unlock Quest"] = {
392183,
},
["DNT - Dragonscale Expedition - Rank 17 Unlock Quest"] = {
392184,
},
["DNT - Dragonscale Expedition - Rank 19 Unlock Quest"] = {
392185,
},
["DNT - Dragonscale Expedition - Rank 20 Unlock Quest"] = {
392186,
},
["DNT - Dragonscale Expedition - Rank 21 Unlock Quest"] = {
392187,
},
["DNT - Dragonscale Expedition - Rank 22 Unlock Quest"] = {
392188,
},
["DNT - Dragonscale Expedition - Rank 24 Unlock Quest"] = {
392189,
396932,
},
["DNT - Dragonscale Expedition - Rank 25 Unlock Quest"] = {
392190,
},
["Lien ancestral"] = {
392197,
392198,
},
["Talisman de Sargha"] = {
392200,
392209,
392210,
},
["Déferlante de vent"] = {
392207,
},
["Plume des Oubliés"] = {
392208,
},
["[DNT] Get Bone"] = {
392211,
392212,
},
["[DNT] Teleport Visuals"] = {
392213,
},
["Entraînement nokhudon"] = {
392215,
},
["Don du griffon"] = {
392216,
},
["[DNT] Duckling"] = {
392219,
},
["Piétinement primordial"] = {
392222,
},
["Volée de lave"] = {
392227,
392229,
392230,
},
["[DNT] Fishing Rod Kill Credit"] = {
392231,
},
["[DNT] Carry Sack"] = {
392234,
},
["Trophée de chasseur émérite"] = {
392237,
},
["[DNT] Dracthyr Painting"] = {
392238,
},
["[DNT] Blue Dragon Missile Low"] = {
392240,
},
["Bourrasque de protection"] = {
392241,
},
["[DNT] Wave Plush"] = {
392242,
},
["Planeur du spa Rêves sereins"] = {
392245,
393800,
},
["[DNT] Get Plush"] = {
392249,
392251,
392252,
},
["Floraison harmonieuse"] = {
392256,
},
["Bottes sismiques"] = {
392258,
392260,
},
["Caught in Water Trap [DNT]"] = {
392259,
392266,
},
["Recherche de malabars"] = {
392270,
},
["Histoire naturelle"] = {
392271,
},
["Chasse éperdue"] = {
392275,
},
["Recherche de malabars, annulation"] = {
392276,
},
["Garde de la couvée"] = {
392277,
392292,
},
["Torrent de pierres"] = {
392280,
392289,
392307,
392308,
392309,
392314,
392662,
392668,
},
["Se faufiler"] = {
392282,
392291,
},
["Malabar trouvé !"] = {
392286,
},
["Barrage aqueux"] = {
392293,
392294,
392295,
},
["Crachat étincelant"] = {
392298,
},
["Broussailles"] = {
392301,
},
["Tirer la luge"] = {
392311,
},
["Sol luxuriant"] = {
392315,
},
["Water Trap Visual [DNT]"] = {
392316,
},
["Nage en rivière"] = {
392317,
392320,
392321,
392596,
394028,
},
["Coup d’aile destructeur"] = {
392323,
},
["Préparation cataclysmique"] = {
392324,
},
["Verdoiement"] = {
392325,
392329,
},
["Water Beam [DNT]"] = {
392333,
},
["Dispersion de tempête"] = {
392335,
392339,
},
["Coup cataclysmique"] = {
392340,
392359,
392376,
},
["Boire l’Ohn légère"] = {
392343,
},
["[DNT] Read Book"] = {
392344,
},
["[DNT] Get Book"] = {
392345,
},
["Questline Sinfall Completer [DNT]"] = {
392346,
},
["Heurt de lave"] = {
392347,
392472,
},
["[DNT] Have Book"] = {
392348,
},
["Dracthyr Wearing Sunglasses [DNT]"] = {
392350,
},
["Masque de boue vivante"] = {
392351,
},
["Courroux de la tempête"] = {
392352,
},
["[DNT] Paige Test appearance"] = {
392353,
},
["Kill Credit: Dragonriding [DNT]"] = {
392354,
},
["Reforestation"] = {
392356,
392360,
},
["Mécano-armure"] = {
392357,
392361,
},
["Kill Credit: Spear [DNT]"] = {
392358,
},
["Consommation achevée"] = {
392362,
},
["[DNT] Subscribed to Hyena Facts"] = {
392363,
},
["Storyteller Available [DNT]"] = {
392367,
},
["Heard: Sendrax Story [DNT]"] = {
392368,
},
["[DNT] Drakonid Magic Painting"] = {
392371,
},
["[DNT] Create Item - The Black Locus"] = {
392374,
},
["Arme terrestre"] = {
392375,
},
["[DNT] Dracthyr Initial Login (Template Only)"] = {
392377,
},
["Dame Valeplumes"] = {
392380,
},
["Impact déchirant"] = {
392383,
392385,
392386,
392387,
},
["Décoction fatale"] = {
392384,
},
["Gueule de feu"] = {
392394,
395292,
},
["Gueule électrique"] = {
392395,
395303,
},
["Râtelier à parchemins"] = {
392397,
},
["Détonation orageuse"] = {
392398,
392399,
1313127,
},
["Capsule de mana scellée par le vent"] = {
392409,
392421,
},
["Frappe de scarabée"] = {
392411,
392412,
},
["Charge de scarabée"] = {
392413,
392414,
392416,
},
["Charges glacées"] = {
392417,
},
["Desserrement du sceau"] = {
392418,
},
["Arc corrompu de Sartaq"] = {
392419,
},
["Casser le sceau"] = {
392420,
},
["Haab à la rescousse"] = {
392422,
392429,
},
["Télécommande du Petit Bateau à roues"] = {
392427,
},
["Éveil de la terre"] = {
392436,
403209,
},
["[DNT] Shield Equipped"] = {
392437,
},
["Caneton"] = {
392439,
392441,
},
["Dépeçage du cuir"] = {
392440,
},
["Rage du bélier"] = {
392442,
},
["Combo"] = {
392443,
392444,
392446,
392447,
392483,
395026,
},
["Dépeçage des écailles"] = {
392445,
},
["Heurt de terrain"] = {
392449,
},
["Ensemble : armure de cavalier draconique glorieux en mailles"] = {
392450,
},
["Veines enflammées"] = {
392454,
},
["Coup de tête furieux"] = {
392455,
392458,
},
["Pépier"] = {
392456,
},
["Course furieuse"] = {
392459,
392460,
392461,
392462,
392464,
},
["[DNT] Fear Self"] = {
392463,
},
["Gratter"] = {
392466,
},
["[DNT] Growlbossify Success"] = {
392468,
},
["Appâtage"] = {
392470,
},
["Imprégnation de la terre"] = {
392474,
392519,
},
["Setting Bait Catch-Up [DNT]"] = {
392477,
392478,
392479,
},
["Tourbillon de lave"] = {
392480,
},
["[DNT] Bow of Sartaq visual"] = {
392485,
},
["Charge spirituelle"] = {
392492,
392497,
392512,
395231,
395234,
395237,
395238,
1288300,
},
["[DNT] Summon Bread"] = {
392494,
},
["[DNT] Throw Bread"] = {
392495,
},
["Ensemble : tenue de parade de seigneur des runes corrompu"] = {
392499,
},
["Ensemble : harnois de bataille de protecteur de Val’sharah"] = {
392500,
},
["[DNT] Achievement Credit - Nesingwary 001"] = {
392501,
},
["Ensemble : armure de traqueur sylvestre en cuir"] = {
392502,
},
["Caneton nourri"] = {
392504,
},
["Vérification du bateau sur l’eau"] = {
392506,
},
["Nécrorateur"] = {
392507,
},
["[DNT] Entrance Convo"] = {
392515,
},
["[DNT] Full Absorb Storm Damage"] = {
392516,
},
["Caneton en peluche"] = {
392517,
},
["[DNT]Grimrail Assault Skip Protection"] = {
392518,
},
["Dégustation de thé"] = {
392520,
392702,
1270881,
},
["Invocation d’Éruption du Dragon"] = {
392521,
},
["Ensemble : cotte de mailles de mande-flots"] = {
392522,
},
["Decharge Essence [DNT]"] = {
392523,
},
["Trait d’essence"] = {
392524,
1261997,
1262001,
},
["Charge bondissante de bufflouille"] = {
392525,
},
["Ensemble : grande tenue liée par le Vide"] = {
392526,
},
["[DNT] Climbing Gear"] = {
392527,
392544,
392546,
392547,
392548,
392549,
392550,
392552,
392553,
392554,
392555,
392556,
405310,
405311,
405312,
405314,
420308,
420309,
420310,
420311,
446316,
448181,
453610,
457661,
1255543,
1255544,
1289612,
},
["Compteur de hauts faits"] = {
392528,
},
["Lance corrompue de Tolui"] = {
392531,
},
["[DNT] Spear of Tolui visual"] = {
392532,
},
["Helping A Haab Cancel [DNT]"] = {
392534,
},
["[DNT] Shikzar Talked To"] = {
392535,
},
["Triste et en colère"] = {
392538,
},
["Hache de guerre corrompue de Berke"] = {
392541,
},
["Ensemble : tenue de combat liée par le Vide"] = {
392551,
},
["[DNT] Find Bread (Quest)"] = {
392558,
},
["Count Harpooners (DNT)"] = {
392560,
},
["[DNT] War Axe of Berke visual"] = {
392567,
},
["Sang en fusion"] = {
392569,
392570,
407706,
410643,
410651,
1306111,
},
["Pilonneur forge-fer cosmétique"] = {
392571,
},
["Invocation de nuages d’orage primordiaux"] = {
392573,
392574,
392575,
1307502,
1307511,
},
["Explosion de tonnerre"] = {
392576,
435222,
435607,
435615,
436793,
},
["Bond brise-pierre"] = {
392579,
392582,
392583,
402899,
},
["[DNT] Lean with Tuskarr LAdle"] = {
392580,
},
["[DNT] Achievement Credit - Hunt Steps"] = {
392581,
},
["Détecteur d’essence"] = {
392584,
},
["[DNT] Kill Credit: Chest Event"] = {
392585,
},
["[DNT] Cobalt Assembly Achievement Tracker"] = {
392587,
},
["[DND] Great Shot"] = {
392591,
},
["[DNT] Achievement Credit - Complete Grand Hunt"] = {
392593,
400426,
},
["Armes enflammées"] = {
392594,
},
["Faire voile pour Iskaara"] = {
392595,
},
["Placer le code de contournement"] = {
392598,
},
["[DND] Legendary Shot"] = {
392600,
392602,
392605,
392606,
392607,
392608,
392609,
},
["Ensemble : atours du guet solennel"] = {
392601,
},
["Compendium de l’amour"] = {
392603,
},
["[DNT] Controller 2 hour timer"] = {
392604,
},
["Cosmetic Fire Nova with Battle Roar (DNT)"] = {
392610,
},
["[DNT] Stop Looping Anim Kit"] = {
392611,
},
["Dragonspawn Channel Omni 50%, Blue [DNT]"] = {
392617,
407862,
},
["Dégustation de petits fours"] = {
392618,
423222,
},
["Dégustation d’un plateau de fruits"] = {
392619,
423218,
},
["Dégustation de vin"] = {
392620,
},
["Écailles chatoyantes"] = {
392622,
},
["Transport Duration [DNT]"] = {
392623,
392771,
393980,
395100,
397102,
},
["[DNT]Cancel Achievement Auras"] = {
392628,
},
["Greeter Flowers Off [DNT]"] = {
392630,
},
["Souffle pulvérisant"] = {
392631,
392633,
392635,
},
["Greeter Flowers On [DNT]"] = {
392632,
},
["En attente du Dracaret robuste"] = {
392634,
},
["[DNT] Dragonspawn Cooking"] = {
392637,
},
["Wearing Hot Springs Sunglasses [DNT]"] = {
392639,
},
["Une classe incroyable !"] = {
392643,
},
["Cosmetic Aura: Wind Swirl [DNT]"] = {
392644,
},
["Cosmetic Aura: Earth Swirl [DNT]"] = {
392645,
},
["Targeting Dummy [DNT]"] = {
392646,
},
["Nectar brasillant"] = {
392647,
},
["Spécialisation en calligraphie apprise"] = {
392652,
},
["Spécialisation en travail du cuir apprise"] = {
392654,
},
["Spécialisation en minage apprise"] = {
392655,
},
["[DNT] Flying from Archives to Assembly"] = {
392658,
392664,
392667,
},
["Masque de triomphe djaradin"] = {
392661,
392690,
},
["Lâcher de cerf-volant de l’espoir"] = {
392674,
392696,
392711,
392713,
392715,
392716,
392717,
392719,
392720,
392722,
},
["Éclaboussure massive"] = {
392675,
},
["Perform Actionset [DNT]"] = {
392676,
},
["Vortex de glace"] = {
392681,
392682,
392684,
},
["Kite Rope [DNT]"] = {
392683,
},
["Façonnage terrestre"] = {
392685,
},
["Explosion assourdissante"] = {
392686,
392688,
392704,
},
["[DNT]Breath of Life AI Aura"] = {
392689,
},
["Cracktooth's Trophies [DNT]"] = {
392691,
},
["Fierté des Hurans"] = {
392692,
},
["Lancer de fleur de pavot"] = {
392693,
},
["Unique Creature Ping - 1 (DNT)"] = {
392694,
},
["Cage d’âme vide"] = {
392697,
},
["Graine des âmes renouvelées"] = {
392700,
},
["[DNT] Frost Tomb Warning Aura"] = {
392705,
392723,
},
["Unique Creature Ping - 2 (DNT)"] = {
392706,
},
["Ensemble : armure de combat dracthyr en mailles d’obsidienne"] = {
392707,
},
["[DNT] Dragonspawn Taking Notes"] = {
392710,
},
["Crachat frigorifiant"] = {
392724,
},
["Effet de bulles"] = {
392725,
},
["Thé de bercevigne"] = {
392726,
},
["Thé aux perles de pavot"] = {
392727,
},
["Disqualification"] = {
392728,
},
["Taillade acérée"] = {
392734,
404945,
},
["Soin des plaies"] = {
392743,
},
["AlCast : soin"] = {
392745,
},
["Effet de soin"] = {
392746,
},
["Ensemble : habits de Sabellian en étoffe"] = {
392747,
},
["Love Heart - Generic, Low [DNT]"] = {
392748,
},
["[DNT] Training Course Tracking"] = {
392751,
392753,
392756,
392853,
},
["Propulsion de décollage"] = {
392752,
392886,
401659,
},
["Invocation d’un totem de putréfaction"] = {
392754,
392755,
},
["Fragmentation élémentaire : air"] = {
392761,
},
["Saut de bélier"] = {
392762,
392764,
392765,
392766,
},
["FX - Test - ScreenEffect - SK"] = {
392767,
},
["Cancel Aura and Update Phase Shift"] = {
392769,
},
["Attendre le Dracaret intrépide"] = {
392770,
},
["Tourbillon glacial"] = {
392772,
392773,
392774,
392804,
},
["Cover: Gossip Option [DNT]"] = {
392775,
392805,
392809,
392813,
},
["Frappes cruelles"] = {
392777,
},
["Berserker écumant"] = {
392792,
392793,
},
["Unique Creature Ping - 3 (DNT)"] = {
392798,
},
["Heaume de soutien de Cornebois"] = {
392799,
},
["Unique Creature Ping - 4 (DNT)"] = {
392801,
},
["Mange-tempêtes localisée"] = {
392802,
},
["Chèvre perturbatrice"] = {
392806,
392874,
},
["Disruptive Goat: Target Selector [DNT]"] = {
392807,
},
["Unique Creature Area Trigger (DNT)"] = {
392811,
},
["Fragmentation élémentaire : terre"] = {
392812,
},
["[DNT] Create Timed Item"] = {
392814,
},
["[DNT] Destroy Timed Item"] = {
392815,
},
["Unique Creature - Aura (DNT)"] = {
392818,
},
["Fragmentation élémentaire : feu"] = {
392819,
},
["Fragmentation élémentaire : givre"] = {
392820,
},
["Fragmentation élémentaire : ordre"] = {
392821,
},
["Tirer sur le harpon, lave"] = {
392822,
},
["Release Fish [DNT]"] = {
392823,
},
["Super-gang de Carapakhan"] = {
392825,
392827,
},
["Interact  (Summon Trained Magamammoth )"] = {
392830,
392831,
392834,
},
["Bain de boue"] = {
392832,
392833,
392835,
392836,
395941,
},
["[DNT] Toy Spell Visual"] = {
392837,
},
["[DNT] Block Test Phys/Ranged"] = {
392839,
},
["[DNT] Block Test Phys/Magic"] = {
392840,
},
["[DNT] Block Test Phys+Fire/Magic"] = {
392842,
},
["[DNT] Block Test Phys+Fire/Ranged"] = {
392843,
},
["[DNT] Block Test Phys+Fire/Melee"] = {
392844,
},
["[DNT] Block Test Fire/Melee"] = {
392845,
},
["[DNT] Block Test Fire/Ranged"] = {
392846,
},
["[DNT] Block Test Fire/Magic"] = {
392847,
},
["[DNT] Block Test Fire/Magic - Unblockable"] = {
392848,
},
["[DNT] Block Test Phsyical/Magic - No Defense"] = {
392849,
},
["Ensemble : chaînes liées par le Vide"] = {
392850,
},
["[DNT] QA Test +5% Block Chance"] = {
392851,
},
["Fente mortelle"] = {
392854,
},
["Invocation de malabar (crabe de glace)"] = {
392861,
},
["[DNT] Cancel Conversation 1"] = {
392865,
},
["Bêlement infernal"] = {
392867,
392870,
},
["Ensemble : harnois de guerre lié par le Vide"] = {
392868,
},
["[DNT]Pull Centaur Interrupted"] = {
392872,
},
["Disruptive Goat Trigger [DNT]"] = {
392873,
},
["Pyrotechnics, Fire [DNT]"] = {
392875,
},
["[DNT] Block Test Fire/Magic - Ignores Armor"] = {
392877,
},
["[DND] Elemental Air Storm"] = {
392878,
},
["[DND] Elemental Earth Storm"] = {
392879,
},
["[DND] Elemental Fire Storm"] = {
392880,
},
["[DND] Elemental Water Storm"] = {
392881,
},
["Pyrotechnics, Storm [DNT]"] = {
392882,
},
["Fouille frénétique"] = {
392884,
},
["Bar Gossip Suppression [DNT]"] = {
392887,
},
["Panique au pique-nique"] = {
392889,
392892,
392893,
},
["Channel: Blue Beam to Target [DNT]"] = {
392890,
},
["[DNT] Kul Tiras Tankard Cosmetic"] = {
392895,
},
["Montagne endurcie"] = {
392896,
393756,
393758,
397185,
},
["Cosmetic Water Chain Restraint - Right (DNT)"] = {
392897,
},
["Cosmetic Water Chain Restraint - Left (DNT)"] = {
392898,
},
["Expulsion vigoureuse"] = {
392900,
},
["Channel: Spell Practice - Blue [DNT]"] = {
392901,
},
["[DNT]Stun Boss"] = {
392905,
408906,
},
["Engeance de la montagne"] = {
392909,
},
["Réfutation profonde"] = {
392910,
},
["Esprit inébranlable"] = {
392911,
},
["Lightning Shield Bunny [DNT]"] = {
392912,
},
["Goblin Trap Appearance [DNT]"] = {
392913,
},
["Clairvoyance divine"] = {
392914,
},
["Émergence incendiaire"] = {
392926,
},
["Sacré tempérament"] = {
392927,
},
["Dévotion de Tirion"] = {
392928,
414720,
415299,
},
["Fire Storm Trigger (DNT)"] = {
392929,
},
["[DNT] OOB Visual"] = {
392930,
397750,
},
["Adulation"] = {
392938,
392939,
414407,
414408,
414411,
},
["Conversation Aura: Talk Only - upper body [DNT]"] = {
392942,
396209,
},
["Traité de dépeçage draconique"] = {
392944,
},
["Chaos flamboyant"] = {
392945,
392971,
392977,
392981,
392984,
},
["[DNT] Ping Slurpo to Spawn"] = {
392948,
},
["[DNT] Toss Salt"] = {
392949,
},
["Salut infini"] = {
392951,
},
["Flamme ravageuse"] = {
392953,
392955,
},
["Coup de sabot rebelle"] = {
392957,
},
["Imprégnations lumineuses"] = {
392961,
},
["Blocage de sorts"] = {
392966,
},
["[DNT] Timed Aura"] = {
392968,
},
["Hold Bowl of Meat [DNT]"] = {
392969,
},
["[DNT] Spawn Enkine"] = {
392974,
},
["[DNT] Timed Aura - Check"] = {
392976,
},
["Appât épicé"] = {
392978,
},
["[DNT] Standing in Fishing Spot"] = {
392980,
},
["Paume céleste"] = {
392991,
393048,
},
["Lave silencieuse"] = {
392992,
},
["Chemin de jade"] = {
392994,
},
["Provisions arcanostabilisées"] = {
392998,
},
["Bulles gastriques"] = {
393003,
393015,
},
["Frappe-marée"] = {
393006,
393011,
393012,
393013,
393023,
393025,
393026,
393033,
393046,
},
["Peau sensible"] = {
393008,
},
["Maîtrise : invocation astrale"] = {
393014,
},
["[DNT] Council Aggro 1"] = {
393016,
},
["[DNT] Council Aggro 2"] = {
393017,
},
["[DNT] Council Aggro 3"] = {
393018,
},
["Absolument fabuleux"] = {
393021,
},
["Imposition des mains améliorée"] = {
393027,
},
["Ensemble : armure d’éclaireur kvaldir en cuir"] = {
393028,
},
["Lancers furieux"] = {
393029,
},
["Bouclier sacré amélioré"] = {
393030,
},
["Ensemble : harnois de guerre de berserker helarjar"] = {
393032,
},
["Thé de la flamme sereine"] = {
393034,
},
["Courage dans l’adversité"] = {
393038,
393071,
},
["Toucher céleste"] = {
393047,
405044,
},
["Toucher céleste éreintant"] = {
393050,
},
["Piranha mille-morsures"] = {
393059,
},
["Poisson-hérisson céruléen"] = {
393060,
},
["Phalène aquatique alifère"] = {
393061,
},
["Tête-de-Dragon temporel"] = {
393062,
},
["Maquereau ventrécaille"] = {
393063,
},
["Dorade nageoire-des-îles"] = {
393064,
},
["Trésor scintillant"] = {
393065,
},
["Thon frimageoire"] = {
393066,
},
["Batteur de magma"] = {
393067,
},
["Bondisseur prismatique"] = {
393068,
},
["[DNT] Ride Minecart Ready"] = {
393069,
},
["New Class Order"] = {
393070,
},
["Amélioration de l’équipement JcJ"] = {
393073,
},
["Médaille d’honneur"] = {
393075,
432163,
},
["Misaligned [DNT]"] = {
393077,
393078,
},
["[DNT] Caravan 1 Kill Credit"] = {
393084,
},
["[DNT] Caravan 2 Kill Credit"] = {
393085,
},
["[DNT] Caravan 3 Kill Credit"] = {
393086,
},
["Complete Ley Line Crystal Cave Puzzle [DNT]"] = {
393090,
},
["[DNT] Drake Grotto WQ - 2 - Visual"] = {
393091,
},
["Twister Visual DNT"] = {
393092,
},
["Flex>Applaud[DNT]"] = {
393093,
},
["Réalignement tellurique"] = {
393094,
},
["Kiss>Kiss[DNT]"] = {
393095,
},
["Conversation Aura: Talk/Question/Flex/Laugh/Kiss [DNT]"] = {
393096,
},
["[DNT] Opening Aggro - Kadros - PAH"] = {
393097,
},
["Technique interdite"] = {
393098,
393099,
},
["[DNT] Opening Aggro - Embar - PAH"] = {
393100,
},
["[DNT] Opening Aggro - Opalfang - PAH"] = {
393101,
},
["[DNT] Opening Aggro - Dathea - PAH"] = {
393102,
},
["Aligned [DNT]"] = {
393103,
},
["[DNT] Failure - Kadros - PAH"] = {
393104,
},
["[DNT] Failure - Embar - PAH"] = {
393106,
},
["[DNT] Failure - Opalfang - PAH"] = {
393109,
},
["[DNT] Failure - Dathea - PAH"] = {
393110,
},
["[DNT] Gender Swap"] = {
393111,
},
["Draenei Male Jewel Aura [DNT]"] = {
393113,
},
["Ardent défenseur amélioré"] = {
393114,
},
["Contrôleur malabar (harponné !) (Pacifier) (réduction de la menace)"] = {
393119,
407575,
},
["Cyclone itinérant"] = {
393122,
393204,
393211,
},
["Éruption de boue"] = {
393143,
393148,
393149,
393207,
393209,
},
["[DNT] Expedition Backpack"] = {
393146,
},
["Centaur Sign Language: Continue On>No [DNT]"] = {
393147,
},
["Centaur Sign Language: Quest Accept>Quest Turn In [DNT]"] = {
393150,
},
["Couronne de tempête"] = {
393151,
},
["Centaur Sign Language: Give Order>Salute [DNT]"] = {
393164,
},
["Centaur Sign Language: Present>AttackBow/Shout [DNT]"] = {
393165,
},
["Conversation Aura: Centaur Sign Language [DNT]"] = {
393166,
},
["DNT - Knowledge Purchase - Valdrakken Accord"] = {
393200,
},
["DNT - Knowledge Purchase - Dragonscale Expedition"] = {
393201,
},
["DNT - Knowledge Purchase - Iskaara Tuskarr"] = {
393202,
},
["DNT - Knowledge Purchase - Maruuk Centaur"] = {
393203,
},
["Test du rayon du harpon"] = {
393205,
},
["Épuisement élémentaire"] = {
393208,
},
["Porter un œuf d’ohuna"] = {
393210,
},
["Tempête flamboyante"] = {
393213,
393215,
393217,
},
["[DNT] Stalker: Achievement Visual"] = {
393214,
},
["Commencer les quêtes de la phase 7AB du val Brumeux"] = {
393216,
},
["Hellish Bleat [DNT]"] = {
393219,
},
["Déposer l’œuf"] = {
393220,
},
["Voie de l’héritage du gardien"] = {
393222,
},
["Tout le monde applaudit !"] = {
393223,
},
["[DNT] Drakonid Lifting"] = {
393247,
393257,
393260,
396871,
396878,
},
["Ranimer un compagnon ignoble"] = {
393250,
},
["Accélération frénétique"] = {
393251,
},
["Balle"] = {
393253,
1218076,
1218077,
},
["Apprenti iskaarien"] = {
393254,
393255,
},
["Voie du défenseur du nid"] = {
393256,
},
["Ordre d’apprenti"] = {
393261,
},
["Voie des plaines du vent"] = {
393262,
},
["[DNT] Dracthyr Visage F Painting"] = {
393264,
},
["Trait effroyable"] = {
393265,
},
["Voie des Bois pourrissants"] = {
393267,
},
["Happy Hornswog [DNT]"] = {
393269,
},
["[DNT] Eclipse Lake - WQ 01 - Ping - 3"] = {
393272,
},
["Voie du diplôme draconique"] = {
393273,
},
["[DNT] Worldstate Event periodic"] = {
393275,
},
["Voie du trésor d’obsidienne"] = {
393276,
},
["Voie des secrets arcaniques"] = {
393279,
},
["[DNT] Instruct Apprentice - Override Button"] = {
393281,
},
["Voie du réservoir titanesque"] = {
393283,
},
["[DNT] Eclipse Lake - WQ 01 - Accept"] = {
393284,
},
["[DNT] Eclipse Lake - WQ 01 - Abandon/Complete"] = {
393286,
},
["[DNT] Achievement: Vista 10"] = {
393287,
},
["[DNT] Achievement: Vista 01"] = {
393288,
},
["Sagesse de Khadin"] = {
393294,
},
["Dominateur forge-glace"] = {
393295,
},
["Châtiment du givre"] = {
393296,
393297,
},
["Poing enflammé"] = {
393302,
426869,
},
["Barrière de terre"] = {
393305,
},
["Châtiment des flammes"] = {
393309,
393310,
393311,
393312,
393313,
},
["Éradicateur de flammes forgées"] = {
393314,
},
["[DNT]Arctic Slam AI Aura"] = {
393316,
},
["Œufs récupérés"] = {
393317,
},
["Spineshell [DNT]"] = {
393318,
},
["Skullshell [DNT]"] = {
393319,
},
["Crustosteo's Skull Helmet [DNT]"] = {
393320,
},
["Incubation d’ohunas"] = {
393322,
},
["[DNT] Tuskarr Apprentice Collecting"] = {
393323,
},
["Charge nokhud"] = {
393324,
393325,
},
["Givre maudit"] = {
393326,
},
["Despawn Missiles (DNT)"] = {
393329,
},
["Proto-dragonnet d’obsidienne"] = {
393330,
},
["Agression inexorable"] = {
393334,
393348,
393358,
393407,
},
["Tempête concentrée"] = {
393337,
393532,
393533,
},
["[DNT] Eclipse Lake - WQ 01 - Ping - 4"] = {
393338,
},
["[DNT] Eclipse Lake - WQ 01 - Ping - 5"] = {
393342,
},
["Débug de course"] = {
393343,
},
["Marche des canetons"] = {
393345,
393346,
393347,
393352,
},
["Dans la zone de scénario"] = {
393349,
},
["[DNT] Jump to Pedestal"] = {
393354,
},
["Tranquillité de l’esprit"] = {
393357,
},
["[DNT] Aura: In Area Trigger"] = {
393360,
397328,
397344,
},
["Essence de tempête concentrée"] = {
393365,
},
["Déshydratation"] = {
393366,
},
["Souffle trancheterre"] = {
393367,
393385,
},
["Protocole de déstabilisation"] = {
393368,
},
["Soutien de Cénarius"] = {
393371,
393374,
393381,
393418,
},
["Repas incroyablement nourrissant"] = {
393372,
},
["Kill Credit: Rostrum [DNT]"] = {
393376,
},
["Checking If Player is on Rostrum: Periodic [DNT]"] = {
393377,
},
["Checking If Player is on Rostrum [DNT]"] = {
393378,
},
["[DNT] Get on the Pedestal or so help me"] = {
393383,
},
["Tracking Quest for Naming Whelp 01"] = {
393388,
},
["Tracking Quest for Naming Whelp 02"] = {
393389,
},
["Tracking Quest for Naming Whelp 03"] = {
393391,
},
["Tracking Quest for Naming Whelp 04"] = {
393392,
},
["Tracking Quest for Naming Whelp 05"] = {
393393,
},
["Tranchant ardent"] = {
393396,
},
["Afflux de chi"] = {
393400,
393786,
},
["Cancel Convo [DNT]"] = {
393401,
408236,
408352,
408353,
408354,
408360,
408361,
408455,
409078,
409082,
409084,
409097,
409098,
409100,
409101,
409103,
409104,
409105,
409106,
409107,
409108,
409113,
409114,
409115,
420032,
424380,
425504,
429383,
429388,
432191,
432193,
432195,
432197,
432207,
432208,
432209,
432210,
432211,
432212,
432213,
432214,
432215,
444289,
445534,
449399,
1217822,
1217824,
1217830,
1220585,
1221664,
1222998,
1255840,
1255911,
1320961,
1320962,
1326848,
},
["Aura Periodic Talk>Talk (STRINGID target) [DNT]"] = {
393402,
422473,
},
["Défenseur en draconium"] = {
393404,
},
["Flamme volée"] = {
393405,
},
["Charge venteuse"] = {
393408,
393412,
},
["Danse du vent"] = {
393413,
414132,
432180,
432181,
},
["Soutien d’Ursoc"] = {
393414,
},
["Bardiche en draconium"] = {
393416,
},
["[DND] Cancel Not Valid for Storms"] = {
393423,
},
["[DNT] Ping Crystalspine Winner"] = {
393424,
},
["Griffes expéditives"] = {
393427,
},
["[DNT] Ping Crystalspine Winner's pet"] = {
393428,
},
["Châtiment de l’orage"] = {
393429,
393431,
393452,
},
["Augmentation draconique"] = {
393438,
},
["Forte rafale"] = {
393439,
},
["Crow's Nest [DNT]"] = {
393445,
393473,
},
["On Rugged Dragonscale [DNT]"] = {
393447,
},
["Vigie volontaire"] = {
393450,
393474,
},
["Écailles renforcées"] = {
393453,
441180,
},
["Rot en fusion"] = {
393454,
},
["Rêverie d’émeraude"] = {
393455,
},
["Spoliateur forgené"] = {
393459,
},
["Disarm (visual)"] = {
393461,
},
["Annonce du temps de course"] = {
393462,
393529,
},
["Combat imminent"] = {
393463,
},
["Représailles sauvages"] = {
393465,
},
["Don't Fight Me [DNT]"] = {
393466,
},
["Vigie du Dracaret robuste"] = {
393468,
},
["Retour sur le pont"] = {
393469,
393477,
},
["Vigie du Dracaret intrépide"] = {
393475,
},
["On Defiant Dragonscale [DNT]"] = {
393479,
},
["Zone de mort"] = {
393480,
459919,
459921,
1232952,
},
["Lier la clé mythique au donjon Sommet du pic Rochenoire"] = {
393481,
},
["Lier la clé mythique au donjon Flore éternelle"] = {
393482,
},
["Lier la clé mythique au donjon Terres sacrées d’Ombrelune"] = {
393483,
},
["Lier la clé mythique au donjon Auchindoun"] = {
393484,
},
["Lier la clé mythique au donjon Mine de la Masse-Sanglante"] = {
393485,
},
["Lier la clé mythique au donjon Orée-du-Ciel"] = {
393486,
},
["Lier la clé mythique au donjon Temple du Serpent de jade"] = {
393487,
},
["Lier la clé mythique au donjon Brasserie Brune d’Orage"] = {
393488,
},
["Lier la clé mythique au donjon Porte du Soleil couchant"] = {
393489,
},
["Lier la clé mythique au donjon Monastère des Pandashan"] = {
393490,
},
["Lier la clé mythique au donjon Siège du temple de Niuzao"] = {
393491,
},
["Lier la clé mythique au donjon Palais Mogu’shan"] = {
393492,
},
["Lier la clé mythique au donjon Scholomance"] = {
393493,
},
["Lier la clé mythique au donjon Salles Écarlates"] = {
393494,
},
["Lier la clé mythique au donjon Monastère Écarlate"] = {
393495,
},
["Lier la clé mythique au donjon Académie d’Algeth’ar"] = {
393496,
},
["Lier la clé mythique au donjon Salles de l’Imprégnation"] = {
393497,
},
["Lier la clé mythique au donjon Creux des Fougerobes"] = {
393498,
},
["Lier la clé mythique au donjon Caveau d’Azur"] = {
393499,
},
["Lier la clé mythique au donjon L’offensive nokhud"] = {
393500,
},
["Lier la clé mythique au donjon Neltharus"] = {
393501,
},
["Lier la clé mythique au donjon Bassins de l’Essence rubis"] = {
393502,
},
["Lier la clé mythique au donjon Uldaman : l’héritage de Tyr"] = {
393503,
},
["Piège inversé"] = {
393507,
393508,
},
["[DNT] Whelpling Conditional Name Override"] = {
393509,
393664,
393732,
393736,
393737,
},
["Coulée en fusion"] = {
393510,
393511,
393512,
393526,
401187,
408635,
409091,
413075,
},
["Retirer"] = {
393514,
439772,
},
["Instabilité feinte"] = {
393515,
393516,
},
["Event if Q03a/b Both Done [DNT]"] = {
393517,
394039,
},
["Piétinement brûlant"] = {
393521,
393522,
393524,
393525,
393552,
},
["Piège de putréfaction"] = {
393527,
393535,
393545,
},
["Channel: Carry Bookstack Upper [DNT]"] = {
393530,
},
["Atmosphère glaciale"] = {
393531,
393544,
},
["[DNT] Scalewatch Caverns - WQ 01 - Kill Credit"] = {
393534,
},
["Voie de feu"] = {
393537,
393539,
393546,
393548,
393567,
393577,
393578,
393581,
},
["Lancer de lave"] = {
393538,
393540,
393542,
393543,
393553,
393554,
410609,
410641,
},
["10.0 Sound"] = {
393541,
},
["Bourrasque lacérante"] = {
393547,
},
["Inspiration primordiale"] = {
393549,
},
["Souffle d’éclairs"] = {
393556,
393557,
393559,
393560,
393564,
},
["Boute-feu cendréclat"] = {
393573,
393576,
},
["Ignition de flammes"] = {
393582,
},
["Marteau de maître"] = {
393583,
393853,
396958,
455533,
1224093,
},
["Balayage de corne"] = {
393584,
},
["Objets en vente disparus"] = {
393591,
},
["Spécialiste de la vente"] = {
393594,
1218097,
1262247,
},
["Invocation de noyau d’énergie fragmenté"] = {
393600,
},
["Lance de la montagne"] = {
393601,
393610,
393615,
393616,
393619,
},
["Combustion violente"] = {
393604,
393612,
393749,
398204,
398985,
422484,
},
["Dévorer la vie"] = {
393607,
},
["Ensemble de classe de chevalier de la mort Sang (2 pièces)"] = {
393621,
},
["Ensemble de classe de chevalier de la mort Sang (4 pièces)"] = {
393622,
},
["Ensemble de classe de chevalier de la mort Givre (2 pièces)"] = {
393623,
},
["Ensemble de classe de chevalier de la mort Givre (4 pièces)"] = {
393624,
},
["[DNT] Scalewatch Caverns - WQ 01 - Take Key"] = {
393625,
},
["Ensemble de classe de chevalier de la mort Impie (2 pièces)"] = {
393626,
},
["Ensemble de classe de chevalier de la mort Impie (4 pièces)"] = {
393627,
394896,
},
["Ensemble de classe de chasseur de démons Dévastation (2 pièces)"] = {
393628,
},
["Ensemble de classe de chasseur de démons Dévastation (4 pièces)"] = {
393629,
},
["Ensemble de classe de chasseur de démons Vengeance (2 pièces)"] = {
393630,
},
["Ensemble de classe de chasseur de démons Vengeance (4 pièces)"] = {
393631,
},
["Ensemble de classe de druide Équilibre (2 pièces)"] = {
393632,
},
["Ensemble de classe de druide Équilibre (4 pièces)"] = {
393633,
},
["Ensemble de classe de druide Farouche (2 pièces)"] = {
393635,
},
["Ensemble de classe de druide Farouche (4 pièces)"] = {
393636,
},
["Ensemble de classe de druide Gardien (2 pièces)"] = {
393637,
},
["Ensemble de classe de druide Gardien (4 pièces)"] = {
393638,
},
["Ensemble de classe de druide Restauration (2 pièces)"] = {
393639,
},
["Ensemble de classe de druide Restauration (4 pièces)"] = {
393641,
},
["Ensemble de classe d’évocateur Dévastation (2 pièces)"] = {
393642,
},
["Ensemble de classe d’évocateur Dévastation (4 pièces)"] = {
393643,
},
["Ensemble de classe d’évocateur Préservation (2 pièces)"] = {
393644,
},
["Ensemble de classe d’évocateur Préservation (4 pièces)"] = {
393645,
},
["Ensemble de classe de chasseur Maîtrise des bêtes (2 pièces)"] = {
393646,
},
["Ensemble de classe de chasseur Maîtrise des bêtes (4 pièces)"] = {
393647,
},
["Ensemble de classe de chasseur Précision (2 pièces)"] = {
393648,
},
["Ensemble de classe de chasseur Précision (4 pièces)"] = {
393649,
},
["Ensemble de classe de chasseur Survie (2 pièces)"] = {
393650,
},
["Ensemble de classe de chasseur Survie (4 pièces)"] = {
393652,
},
["Ensemble de classe de mage Arcanes (2 pièces)"] = {
393653,
},
["Ensemble de classe de mage Arcanes (4 pièces)"] = {
393654,
},
["Ensemble de classe de mage Feu (2 pièces)"] = {
393655,
},
["Ensemble de classe de mage Feu (4 pièces)"] = {
393656,
},
["Ensemble de classe de mage Givre (2 pièces)"] = {
393657,
},
["Ensemble de classe de mage Givre (4 pièces)"] = {
393658,
},
["Ensemble de classe de moine Maître brasseur (2 pièces)"] = {
393659,
},
["Ensemble de classe de moine Maître brasseur (4 pièces)"] = {
393660,
},
["Ensemble de classe de moine Tisse-brume (2 pièces)"] = {
393661,
},
["Ensemble de classe de moine Tisse-brume (4 pièces)"] = {
393663,
},
["Ensemble de classe de moine Marche-vent (2 pièces)"] = {
393666,
},
["Rupture montagneuse"] = {
393667,
393669,
393671,
393676,
393680,
393687,
393694,
},
["Ensemble de classe de moine Marche-vent (4 pièces)"] = {
393668,
},
["Ensemble de classe de paladin Sacré (2 pièces)"] = {
393670,
},
["Ensemble de classe de paladin Sacré (4 pièces)"] = {
393672,
},
["Ensemble de classe de paladin Protection (2 pièces)"] = {
393673,
},
["Ensemble de classe de paladin Protection (4 pièces)"] = {
393674,
},
["Ensemble de classe de paladin Vindicte (2 pièces)"] = {
393675,
},
["Ensemble de classe de paladin Vindicte (4 pièces)"] = {
393677,
},
["Ensemble de classe de prêtre Discipline (2 pièces)"] = {
393679,
},
["Ensemble de classe de prêtre Discipline (4 pièces)"] = {
393681,
},
["Ensemble de classe de prêtre Sacré (2 pièces)"] = {
393682,
},
["Ensemble de classe de prêtre Sacré (4 pièces)"] = {
393683,
},
["Ensemble de classe de prêtre Ombre (2 pièces)"] = {
393684,
},
["Ensemble de classe de prêtre Ombre (4 pièces)"] = {
393685,
},
["Fragment fracassé"] = {
393686,
1236704,
1236713,
},
["Ensemble de classe de chamane Élémentaire (2 pièces)"] = {
393688,
},
["Ensemble de classe de chamane Élémentaire (4 pièces)"] = {
393690,
},
["Ensemble de classe de chamane Amélioration (2 pièces)"] = {
393691,
},
["Ensemble de classe de chamane Amélioration (4 pièces)"] = {
393693,
},
["Ensemble de classe de chamane Restauration (2 pièces)"] = {
393695,
},
["Invocation de bouilleur"] = {
393696,
394079,
394113,
},
["Ensemble de classe de chamane Restauration (4 pièces)"] = {
393697,
},
["Ensemble de classe de démoniste Affliction (2 pièces)"] = {
393698,
},
["Ensemble de classe de démoniste Affliction (4 pièces)"] = {
393699,
},
["Ensemble de classe de démoniste Démonologie (2 pièces)"] = {
393701,
},
["Ensemble de classe de démoniste Démonologie (4 pièces)"] = {
393702,
},
["Ensemble de classe de démoniste Destruction (2 pièces)"] = {
393703,
},
["Ensemble de classe de démoniste Destruction (4 pièces)"] = {
393704,
},
["[DNT] Kill Credit - Cirrus Flower"] = {
394064,
},
["Ensemble de guerrier Armes (2 pièces)"] = {
393705,
},
["Ensemble de guerrier Armes (4 pièces)"] = {
393706,
},
["Ensemble de guerrier Fureur (2 pièces)"] = {
393708,
},
["Ensemble de guerrier Fureur (4 pièces)"] = {
393709,
},
["Ensemble de classe de guerrier Protection (2 pièces)"] = {
393710,
},
["Ensemble de classe de guerrier Protection (4 pièces)"] = {
393711,
},
["Piqué éolien"] = {
393722,
393772,
393773,
},
["Ensemble de classe de voleur Assassinat (2 pièces)"] = {
393724,
},
["Ensemble de classe de voleur Assassinat (4 pièces)"] = {
393725,
},
["Water Missile [DNT]"] = {
393726,
},
["Ensemble de classe de voleur Hors-la-loi (2 pièces)"] = {
393727,
},
["Ensemble de classe de voleur Hors-la-loi (4 pièces)"] = {
393728,
},
["Ensemble de classe de voleur Finesse (2 pièces)"] = {
393729,
},
["Ensemble de classe de voleur Finesse (4 pièces)"] = {
393730,
},
["Dracthyr: Azure Strike [DNT]"] = {
393733,
},
["Marteau incendiaire"] = {
393735,
393739,
393743,
393747,
},
["Ping Fish [DNT]"] = {
393738,
},
["Dracthyr: Pyre (Impact) [DNT]"] = {
393740,
},
["Dracthyr: Pyre [DNT]"] = {
393741,
},
["Éjections flamboyantes"] = {
393742,
393754,
},
["Floraison indolente"] = {
393744,
393750,
393753,
},
["Dracthyr: (TimeSpiral>ObsidianScales) [DNT]"] = {
393745,
},
["Sparring Aura: AzureStrike/Pyre/TimeSpiral/ObsidianScales [DNT]"] = {
393746,
},
["Engeances de la montagne"] = {
393748,
},
["Évent à vapeur"] = {
393751,
393752,
393997,
437107,
452882,
1286890,
1286892,
1286893,
1286894,
1294228,
1294231,
1294232,
},
["Fully Repair (DNT)"] = {
393757,
396604,
},
["Voie de la valeur"] = {
393764,
},
["Voie de la grande magistrice"] = {
393766,
},
["Event if Expansion Live [DNT]"] = {
393770,
},
["Souffle magmatique"] = {
393783,
393784,
},
["Mode Aventure"] = {
393788,
},
["Bricolage : correcteurs à décharge vitaux"] = {
393796,
},
["Systèmes de défense activés"] = {
393798,
},
["[DNT] Coulisa Flavor - Entrance"] = {
393805,
},
["Torrent de terre"] = {
393806,
393808,
},
["Jet givrant"] = {
393810,
396738,
},
["Toile gelée"] = {
393813,
},
["Water Spout (DNT)"] = {
393814,
},
["Courts-circuits"] = {
393815,
},
["Protocole d’observation"] = {
393816,
},
["Éclats durcis"] = {
393817,
},
["Putting on Hot Springs Sunglasses [DNT]"] = {
393821,
},
["Conflit intérieur"] = {
393822,
},
["Recharge des correcteurs à décharge vitaux"] = {
393829,
},
["Taillade de lave"] = {
393830,
393842,
},
["Venin givrant"] = {
393835,
393843,
},
["Coquillage étouffant"] = {
393836,
395652,
395655,
},
["[DNT] Force Mount into Ready Anim"] = {
393837,
},
["Déchiraile qalashi"] = {
393839,
394390,
},
["Courroux d’Ashkaz"] = {
393840,
393841,
},
["[DNT] Area Trigger - Flavor Conversation A"] = {
393844,
393845,
},
["[DNT] Area Trigger - Flavor Conversation B"] = {
393846,
393847,
},
["[DNT] Area Trigger - Flavor Conversation C"] = {
393848,
393849,
},
["[DNT] Area Trigger - Flavor Conversation D"] = {
393850,
393851,
},
["[DNT] Blind Visual"] = {
393852,
},
["Plateforme de saut des Titans désactivée"] = {
393854,
},
["Appel de sentinelles"] = {
393855,
393946,
393947,
393948,
},
["Water Elemental Stomp (DNT)"] = {
393857,
},
["Water Elemental Stomp - Jump Land (DNT)"] = {
393858,
},
["[DNT]Liang Test"] = {
393860,
},
["Plateforme de saut des Titans – terre à feu"] = {
393863,
},
["Piège à mâchoire"] = {
393864,
393865,
393867,
},
["Orbe de l’écaille d’obsidienne"] = {
393866,
393893,
393896,
},
["Soins rapides améliorés"] = {
393870,
},
["[DNT] Ruby Gardener - Cosmetic"] = {
393871,
394107,
394397,
},
["Pick Renown Breadcrumb Quest Giver [DNT]"] = {
393872,
},
["Through the Nether (DNT)"] = {
393873,
},
["Procession de Centaures de l’île d’Émeraude"] = {
393874,
},
["Summon Reverse Polymorphic Rune [DNT]"] = {
393875,
},
["[DNT] Ruby Gardener - Digging Action"] = {
393877,
393878,
},
["Balayage de flammes"] = {
393880,
393881,
393882,
},
["Plateforme de saut des Titans – feu à terre"] = {
393883,
},
["Affranchissement"] = {
393884,
},
["Zeldis Flung [DNT]"] = {
393885,
},
["Désespoir enflammé"] = {
393886,
393892,
},
["Plateforme de saut des Titans – terre à givre"] = {
393887,
},
["Plateforme de saut des Titans – givre à terre"] = {
393889,
},
["Inversion des dégâts des cartes"] = {
393891,
},
["Casque de la Sanssaint"] = {
393900,
},
["Portail vers le boss du caveau d’Azur 01"] = {
393902,
},
["[DNT] All Whelpling Conditional Name Override"] = {
393904,
},
["Fragmentation titanesque"] = {
393907,
393908,
393909,
393910,
393911,
393912,
},
["Create Item [DNT]"] = {
393913,
459395,
461907,
464517,
464948,
468983,
469254,
471461,
471462,
471464,
471466,
1214510,
1219069,
1219109,
1235536,
1236297,
1236567,
1240487,
1240489,
1262031,
},
["[DNT]Molten Slash AI Aura"] = {
393916,
},
["Ordres de guerre"] = {
393933,
},
["Barrière défectueuse"] = {
393937,
},
["Tissétoile"] = {
393940,
},
["Distorsion de Tissétoile"] = {
393942,
},
["Trame de Tissétoile"] = {
393944,
},
["Ébranlement stellaire"] = {
393954,
},
["Crépuscule mourant"] = {
393956,
393957,
},
["[DNT] Drakonid Sitting/Reading - Left Hand"] = {
393975,
},
["Slyvern Mount Bought [DNT]"] = {
393976,
},
["Sables fugaces"] = {
393977,
},
["Sans sables"] = {
393978,
},
["Sables vif-argent"] = {
393979,
},
["Deuil"] = {
393984,
},
["Sables traînants"] = {
393985,
},
["[DNT]Stealth"] = {
393986,
393990,
393996,
394099,
394105,
},
["Sables bloqués temporellement"] = {
393989,
},
["[DNT] Hold Bomb"] = {
393992,
},
["Sables éreintés"] = {
393994,
},
["Parure en cuir ajustée"] = {
394001,
},
["Étincelle de folie"] = {
394003,
},
["[DNT] Delayed Conditional Name"] = {
394004,
394020,
},
["Cultivation colorée"] = {
394005,
},
["Matériel de minage d’enfer"] = {
394006,
},
["Présentoir professionnel"] = {
394007,
},
["Charme spectaculaire"] = {
394008,
},
["Pêche aux compliments"] = {
394009,
1303610,
},
["Véhicule planeur"] = {
394012,
},
["Brillante élégance"] = {
394015,
},
["Tenue d’artiste"] = {
394016,
},
["Techniques de l’ombre améliorées"] = {
394023,
},
["[DNT] Throw Bomb"] = {
394024,
},
["[DNT] Drop Bomb"] = {
394025,
},
["Divertissement détecté"] = {
394040,
394042,
},
["Parachute de chair"] = {
394041,
},
["[DNT] Scalewatch Caverns - WQ 01 - Give Key"] = {
394051,
},
["DNT - Iskaara Tuskarr - Rank 02 Unlock Quest"] = {
394052,
},
["Pistage des îles aux Dragons"] = {
394053,
394077,
},
["Bénédiction de la Chute d’eau"] = {
394054,
},
["Détermination d’avant-garde"] = {
394056,
},
["DNT - Iskaara Tuskarr - Rank 15 Unlock Quest"] = {
394057,
},
["Connaissances anatomiques"] = {
394059,
},
["Piqûre d’abeille"] = {
394060,
},
["Hôte du rêve"] = {
394065,
394076,
},
["DNT - Valdrakken Accord - Rank 02 Unlock Quest"] = {
394071,
},
["[DNT] Garden Flavor - B"] = {
394075,
},
["Fin des frappes"] = {
394078,
394857,
395063,
397824,
},
["Ami des Faë"] = {
394081,
394083,
},
["[DNT] Flappucino Aura"] = {
394091,
},
["En attente du Vieux Belfyr"] = {
394092,
},
["Poussière dans le vent"] = {
394093,
},
["Firmament fracturé"] = {
394094,
394103,
394106,
394108,
},
["[DNT] Garden Flavor"] = {
394096,
},
["[DNT] Garden Flavor - A"] = {
394097,
},
["[DNT] Garden Flavor - C"] = {
394098,
},
["[DNT] Garden Flavor - D"] = {
394100,
},
["Charge aérienne"] = {
394102,
394129,
394368,
394687,
},
["[DNT] Flappuccino Spell Aura"] = {
394117,
},
["Event (DNT)"] = {
394118,
396057,
},
["Carrying Flowers [DNT]"] = {
394134,
},
["Holding Jar [DNT]"] = {
394135,
},
["Éruption de forge"] = {
394141,
},
["Heard [DNT]"] = {
394143,
394145,
394146,
394147,
394148,
394149,
},
["[DNT] Blazebound"] = {
394151,
},
["Poings de roche"] = {
394157,
394158,
394159,
},
["Zone acceptée"] = {
394163,
},
["[DNT] Cygenoth's True Form"] = {
394166,
},
["[DNT] Gelikyr Kids Flavor Convos"] = {
394169,
},
["Plantation de graine des îles aux Dragons"] = {
394170,
},
["Frappe de points faibles"] = {
394173,
},
["Boudin de Bivigosa"] = {
394174,
},
["Tissage d’azur"] = {
394176,
394177,
394178,
},
["[DNT] Pick Hooves"] = {
394179,
},
["Tissage temporel"] = {
394180,
394181,
394182,
},
["Dracoise artisanale du couvoir"] = {
394184,
394185,
394196,
394197,
},
["Plantation de graine en décomposition des îles aux Dragons"] = {
394188,
},
["Bâtonnet d’enchantement en sérévite"] = {
394189,
},
["Protection de Pesca"] = {
394202,
},
["Restauration de la bénédiction de la Chute d’eau"] = {
394204,
},
["Ténacité de Tseg"] = {
394205,
},
["[DNT] Pickaxe Attack 1h Snow Poof"] = {
394206,
},
["Transmutation"] = {
394207,
},
["Plantation de graine proliférante des îles aux Dragons"] = {
394208,
},
["[DNT] Yeti Wear Hard Construction Hat"] = {
394210,
},
["[DNT] Yeti Hold hobo Sack"] = {
394211,
},
["Mise en terre de germe proliférant"] = {
394213,
394231,
394236,
394247,
394248,
394249,
394250,
394251,
394252,
},
["Inspiration cruelle"] = {
394215,
},
["Vorquin écarlate"] = {
394216,
},
["Vorquin de saphir"] = {
394218,
},
["Vorquin de bronze"] = {
394219,
},
["Vorquin d’obsidienne"] = {
394220,
},
["[DNT] Gelikyr Flavor - Self Ping"] = {
394241,
},
["[DNT] Dracthyr Evoker Login RTC (Post-Movie) Room 01"] = {
394245,
},
["Épiphanie cruelle"] = {
394253,
},
["Coupe-gorge de cobalt"] = {
394258,
394259,
},
["Lancer de piège à crabes"] = {
394261,
394266,
394270,
},
["Courroux brise-monde"] = {
394262,
394267,
394268,
394269,
},
["Enchaînement vicieux"] = {
394263,
394264,
394265,
},
["[DNT] Ensnaring Trap"] = {
394271,
},
["Plantation de graine agitée des îles aux Dragons"] = {
394273,
},
["Position de golem"] = {
394274,
},
["Création de terre agitée"] = {
394276,
},
["Création de feu agité"] = {
394277,
},
["Création d’air agité"] = {
394278,
},
["[DNT] Dracthyr Evoker Login RTC (Post-Movie) Room 02"] = {
394279,
},
["Création d’ordre agité"] = {
394280,
},
["[DNT] Dracthyr Evoker Login RTC (Post-Movie) Room 03"] = {
394281,
},
["[DNT] Dracthyr Evoker Login RTC (Post-Movie) Room 04"] = {
394282,
},
["[DNT] Dracthyr Evoker Login RTC (Post-Movie) Room 05"] = {
394283,
},
["Création de givre agitée"] = {
394284,
},
["Création de putréfaction agitée"] = {
394285,
},
["Création de courroux agité"] = {
394286,
},
["Empalement aquatique"] = {
394288,
},
["Marque de Dgrlrggrth"] = {
394291,
},
["Déstabilisation enflammée"] = {
394293,
394295,
},
["Bubbled [DNT]"] = {
394297,
406721,
},
["Ordre létal"] = {
394298,
},
["Flamme instable"] = {
394299,
394300,
394301,
394302,
},
["Souvenir d’un maréchal tourmenté"] = {
394304,
394305,
},
["Objet inébranlable"] = {
394307,
},
["Mort rapide"] = {
394309,
},
["Instigation"] = {
394311,
},
["Service à thé en os de baleine"] = {
394317,
},
["Service à thé de Dragon"] = {
394318,
},
["Stratagème secret"] = {
394320,
},
["Stratagème sournois"] = {
394321,
},
["Explosifs d’expédition"] = {
394322,
},
["Retirer la charge"] = {
394323,
},
["Faible lueur"] = {
394335,
},
["Pointe saline"] = {
394336,
},
["Roche mère réactive"] = {
394340,
394347,
},
["Drain d’eau"] = {
394345,
394348,
},
["Review Box Positive response [DNT]"] = {
394353,
},
["Griffe gelée"] = {
394355,
},
["[DNT] Alvin the Anvil is, in fact, an Anvil"] = {
394363,
394364,
},
["Trouver la cible"] = {
394366,
1299224,
},
["[DNT] 10FX Earth Beam"] = {
394370,
},
["En plein dans le mille"] = {
394371,
},
["[DNT] Eating Dragonfruit"] = {
394372,
},
["Résolument tendance"] = {
394379,
},
["Tir focalisé"] = {
394384,
},
["Zeldis Sunglasses stolen [DNT]"] = {
394387,
},
["Barrage bestial"] = {
394388,
},
["[DNT] Taivan has Stopped Self Version"] = {
394389,
},
["Mélodies oubliées"] = {
394392,
},
["[DNT] Hold Watering Can"] = {
394396,
},
["Rugissement vorace"] = {
394399,
},
["Potentiel illimité"] = {
394402,
},
["Contrôle du passager secondaire"] = {
394407,
},
["Concentration stellaire"] = {
394412,
},
["Contact avec le cosmos"] = {
394414,
394451,
450356,
450360,
},
["Récemment chauffé"] = {
394420,
},
["Arrosage !"] = {
394424,
},
["Charge inversée"] = {
394425,
394549,
},
["Stabilisation enflammée"] = {
394427,
394482,
},
["Rage sauvage des Nokhuds"] = {
394429,
},
["[DNT] Ping Gerithus"] = {
394445,
},
["Toxines paralysantes"] = {
394450,
},
["Brasier de la garde-couvée"] = {
394452,
394453,
},
["Barrière de la garde-couvée"] = {
394455,
394456,
},
["Résonance des dracoglyphes"] = {
394458,
394515,
394517,
394518,
394521,
394522,
394523,
394526,
394529,
394537,
394538,
394539,
394541,
394542,
394543,
394545,
394546,
394547,
394548,
394551,
394553,
394554,
394555,
394556,
394557,
394592,
394594,
394600,
394601,
394605,
394611,
394612,
394626,
394627,
394629,
394630,
394631,
394632,
394633,
394634,
394635,
394636,
394637,
394638,
394650,
394655,
394656,
394657,
403266,
403310,
403312,
403314,
403316,
403322,
403324,
403328,
404998,
405023,
405026,
405027,
405031,
405033,
405034,
405037,
425984,
425985,
425987,
425988,
425989,
425990,
425991,
425993,
},
["Salve d’éclairs de poison"] = {
394459,
455140,
455141,
1307106,
1307111,
},
["Inspiration du givre et du feu"] = {
394460,
},
["Inspiration de la terre et du feu"] = {
394461,
},
["Inspiration de la terre et du givre"] = {
394462,
},
["Rugissement brûlant"] = {
394464,
395427,
398981,
408620,
408624,
},
["Éruption de terre"] = {
394470,
394473,
394476,
},
["Life Pools Landing Timeline Scene Cancel [DNT]"] = {
394481,
},
["Review Box Used [DNT]"] = {
394484,
},
["Rafale mugissante"] = {
394485,
394838,
454945,
454948,
},
["Dévastation incendiaire"] = {
394487,
394488,
394489,
},
["Pas le bon bateau"] = {
394490,
394491,
},
["Piétinement éruptif"] = {
394492,
394494,
394508,
394665,
},
["Soulèvement volcanique"] = {
394496,
394499,
394501,
394502,
394503,
462317,
462318,
462469,
},
["Soins sanglants"] = {
394504,
},
["Codex élémentaire de puissance ultime"] = {
394505,
},
["Magma tourbillonnant"] = {
394506,
394535,
},
["Plaque brûlante"] = {
394509,
},
["Éruptions du Vide"] = {
394512,
394513,
394516,
394519,
394524,
417890,
417891,
417893,
},
["Flot impétueux"] = {
394525,
394530,
},
["Flamme débordante"] = {
394528,
394560,
394561,
394562,
},
["Courbure temporelle"] = {
394544,
},
["Force radieuse"] = {
394550,
},
["Étincelle-de-vie"] = {
394552,
443176,
443177,
},
["Sang-de-vie vigoureux"] = {
394559,
394570,
},
["Rugissement violent"] = {
394563,
},
["Croissance critique"] = {
394565,
},
["Sang-de-vie émergent"] = {
394571,
},
["Fureur algide"] = {
394573,
394708,
},
["[DNT] Sit + Eat Cooked Meat"] = {
394586,
394587,
},
["Sang-froid"] = {
394588,
394590,
394596,
420170,
},
["Résurrection de molosse"] = {
394591,
},
["Rugissement dolent"] = {
394598,
},
["Tissage lumineux"] = {
394609,
},
["Sunglasses stolen slime pulse [DNT]"] = {
394613,
},
["Zeldis Ooze found [DNT]"] = {
394617,
},
["Torque du temps passé"] = {
394621,
},
["Bouclier d’absolution"] = {
394624,
},
["Charge rapide"] = {
394639,
},
["Heurtoir glacé"] = {
394641,
},
["Bufflouille toxique"] = {
394642,
},
["Empalement impitoyable"] = {
394647,
},
["Jet putréfié"] = {
394649,
394654,
394659,
},
["Accumulation sismique"] = {
394651,
},
["Syndrome des boyaux graisseux"] = {
394658,
},
["Moisson empoisonnée"] = {
394660,
},
["Force: Return to Deck [DNT]"] = {
394661,
394739,
},
["Crachat viscéral"] = {
394662,
},
["Expulsion de gelées"] = {
394663,
394666,
394668,
394690,
394691,
},
["Cierge lumineux"] = {
394667,
},
["Maîtrise élémentaire"] = {
394670,
},
["Force: Teleport to Docks [DNT]"] = {
394671,
394742,
398440,
},
["Maelström élémentaire"] = {
394677,
},
["[DNT] Inside The Tower"] = {
394678,
},
["Maelström du chaos"] = {
394679,
},
["Fuite de Foudre en boule"] = {
394682,
394684,
},
["Vague en fusion"] = {
394685,
394688,
394694,
},
["Givre débordant"] = {
394686,
394710,
394711,
394712,
},
["Âme éveillée"] = {
394692,
},
["Storm Announcement [DNT]"] = {
394695,
},
["Détonation de givre"] = {
394705,
394706,
},
["Souvenir de Tyr"] = {
394713,
},
["Allié de la Lumière"] = {
394714,
394715,
},
["Rage de la rivière"] = {
394717,
},
["Recommandation de Tutaqan"] = {
394718,
},
["Brise-barrage"] = {
394721,
},
["Lumière détournée"] = {
394727,
},
["Terre débordante"] = {
394728,
394732,
394734,
394735,
},
["Prière canalisée"] = {
394729,
},
["Inspiration totémique"] = {
394733,
},
["Dent de sabre vicieux"] = {
394737,
394738,
},
["Raszageth Convo (DNT)"] = {
394740,
},
["Showdown (DNT)"] = {
394741,
},
["Messy Eating [DNT]"] = {
394744,
},
["Tempête débordante"] = {
394748,
394751,
394752,
394753,
},
["Détonation tempétueuse"] = {
394749,
394750,
},
["Brève excursion"] = {
394754,
},
["Serviteur de Khadgar"] = {
394759,
},
["Aucune aura de monture"] = {
394761,
400539,
},
["Expulsion de fluide"] = {
394762,
394764,
},
["Revers tranchant"] = {
394763,
},
["Destruction des arcanes"] = {
394767,
},
["Tempête électrifiée"] = {
394768,
394769,
394773,
},
["[DNT] Move Boss to Cosmetic Phase"] = {
394772,
},
["Cultiver"] = {
394774,
394798,
395015,
},
["Météore flamboyant"] = {
394776,
},
["Typhon de Ty’fon"] = {
394779,
394782,
},
["L’art d’élever un Draconien"] = {
394788,
},
["Rythme du brasseur"] = {
394797,
},
["Cyclone enragé"] = {
394807,
394814,
394817,
},
["Crochet de flammes"] = {
394811,
},
["Déstabilisation givrée"] = {
394818,
394825,
396898,
},
["Rugissement ardent"] = {
394824,
396610,
},
["Électrification"] = {
394826,
1216461,
},
["[DNT] Cancel Primalist RP"] = {
394830,
},
["Attention, danger !"] = {
394831,
},
["Notification de glyphe"] = {
394835,
},
["Kill Credit: Hunt Complete"] = {
394836,
},
["Déstabilisation terrestre"] = {
394837,
394841,
396903,
},
["Terre instable"] = {
394842,
394844,
394846,
394847,
426920,
},
["Blessures septiques"] = {
394845,
},
["Maddened By Storm [DNT]"] = {
394850,
},
["Kill Credit: Dragonbane Keep Complete"] = {
394851,
},
["Bonus de combat remporté"] = {
394852,
395044,
395046,
395047,
395048,
},
["Déstabilisation tempétueuse"] = {
394856,
394859,
396905,
},
["Piqué de bronze"] = {
394861,
},
["Infusion infâme"] = {
394863,
},
["Stabilisation de givre"] = {
394870,
394874,
},
["Mining Tool Equipped (DNT)"] = {
394872,
},
["Kill Credit: Feast Complete"] = {
394877,
},
["Stabilisation de terre"] = {
394878,
394880,
},
["Représailles vicieuses"] = {
394879,
},
["Stabilisation tempétueuse"] = {
394881,
394883,
},
["Ping de Kalendormu"] = {
394882,
394945,
},
["Charge fracturante"] = {
394887,
394891,
394897,
394901,
394905,
394907,
394911,
},
["Opportunisme brutal"] = {
394888,
},
["Ignorer la citadelle d’Obsidienne"] = {
394889,
},
["Phase: NEVER [DNT]"] = {
394892,
},
["Casse-tête enflammé"] = {
394893,
394898,
410351,
410353,
410365,
410369,
410371,
},
["Lames acérées"] = {
394894,
},
["Charge de mastodonte"] = {
394895,
394900,
434920,
436200,
436203,
436217,
436220,
436255,
436256,
443293,
443299,
443382,
443412,
443493,
443495,
443497,
443768,
443776,
},
["Infusion macabre"] = {
394899,
},
["Heurtoir brûlant"] = {
394903,
415408,
415409,
},
["Éruption glaciale"] = {
394912,
},
["Old Gods! [DNT]"] = {
394913,
},
["Mining Gear Equipped (DNT)"] = {
394914,
},
["Reserve Shard: Transport (Horde) [DNT]"] = {
394915,
},
["[DNT] Searing Meat"] = {
394916,
},
["Reserve Shard: Transport (Alliance) [DNT]"] = {
394919,
},
["Destruction sismique"] = {
394921,
394922,
396884,
396888,
},
["Lumière de la Création"] = {
394927,
395998,
},
["Némésis des cieux"] = {
394928,
397118,
397119,
397478,
},
["Double danse"] = {
394930,
},
["Recherche de sensations fortes"] = {
394931,
},
["Chaos bouillonnant"] = {
394934,
},
["Eye of the Storm VFX"] = {
394939,
},
["Éructation abjecte"] = {
394940,
394941,
394942,
},
["Coups de pied fluides"] = {
394944,
},
["Poings fluides"] = {
394949,
394951,
},
["[DNT] Homeward Hound Vehicle Safety"] = {
394955,
},
["Dracthyr Stylish Hat [DNT]"] = {
394957,
},
["Âmes décrépies"] = {
394958,
},
["[DNT] Earth Dissolve In"] = {
394960,
413400,
},
["Accumulation ombreuse"] = {
394961,
},
["[DNT] Frost Dissolve In"] = {
394962,
},
["Sombres rêveries"] = {
394963,
},
["Stalactites stupéfiantes"] = {
394982,
394987,
394989,
},
["Kriss léger"] = {
394983,
},
["Piercing Whispers [DNT]"] = {
394990,
},
["Observing Whispers [DNT]"] = {
394991,
},
["Maddening Whispers [DNT]"] = {
394992,
},
["Contact gelé"] = {
394994,
},
["QA Combat Test Trinket 2 (On Use Effect)"] = {
394995,
},
["[DNT] Update Player Phase/Auras After 14 Sec"] = {
395000,
},
["[DNT] Transport: Create Area Trigger"] = {
395002,
},
["Coup de grâce magistral"] = {
395003,
},
["Énergie détonante"] = {
395006,
},
["[DNT] Bud Check"] = {
395011,
},
["Épée de l’avant-garde"] = {
395014,
},
["Dispersion de lave"] = {
395016,
395017,
},
["Titiller"] = {
395021,
},
["Imprégnation tempétueuse"] = {
395029,
1258889,
},
["[DNT] Flying Aggro Trigger"] = {
395030,
},
["[DNT] Flyer Enters Combat - Land Near Target"] = {
395031,
452248,
},
["[DNT] Scene 02 - Conversation"] = {
395033,
},
["[DNT] Ready Dragon"] = {
395034,
},
["[DNT] Not Ready"] = {
395036,
},
["[DNT] Force to Summon Dragon"] = {
395038,
},
["Âme consumée"] = {
395045,
},
["Effrayer"] = {
395049,
},
["Éclaboussure glaciaire"] = {
395050,
},
["Keep Icicle Brew Handy [DND]"] = {
395051,
},
["Channel: Earth to Target (Stunned) (Between Hands) [DNT]"] = {
395053,
},
["[DNT] Conversation Aura"] = {
395055,
1303305,
},
["Aveuglement d’obsidienne"] = {
395058,
},
["[DNT] Granyth Energy Drain"] = {
395070,
},
["conversation test [DNT]"] = {
395071,
},
["Infini"] = {
395074,
401218,
404159,
404163,
404377,
404390,
404398,
404399,
404401,
404412,
404414,
404416,
404567,
405653,
407257,
408021,
410510,
410815,
412028,
412335,
412336,
413624,
413659,
415478,
416276,
416277,
416960,
421685,
427924,
1249247,
1249248,
},
["[DNT] Tuskarr Holding Lantern"] = {
395075,
},
["Pointes de bouclier"] = {
395076,
395077,
},
["Régurgitation de lave"] = {
395079,
395080,
395082,
395084,
395086,
395094,
},
["[DNT]Corrupt Soul"] = {
395083,
},
["[DNT] Khadgar Ready State"] = {
395089,
},
["Dragonnet"] = {
395095,
},
["Serres flamboyantes"] = {
395097,
},
["Attendre l’Arvillo perdu"] = {
395098,
},
["Chasse aux prix"] = {
395099,
},
["Sola Mors"] = {
395108,
},
["Cieux divisés"] = {
395110,
},
["Mâchoire de lave"] = {
395112,
395113,
},
["Can Have Fallingwater Blessing Outside Misty Vale [DNT]"] = {
395120,
},
["Secousse grondante"] = {
395121,
395125,
420149,
428140,
428143,
},
["DNT - Iskaara Tuskarr - Rank 03 Unlock Quest"] = {
395138,
},
["DNT - Iskaara Tuskarr - Rank 04 Unlock Quest"] = {
395139,
397062,
},
["DNT - Iskaara Tuskarr - Rank 06 Unlock Quest"] = {
395140,
},
["DNT - Iskaara Tuskarr - Rank 07 Unlock Quest"] = {
395141,
},
["DNT - Iskaara Tuskarr - Rank 09 Unlock Quest"] = {
395142,
},
["DNT - Iskaara Tuskarr - Rank 10 Unlock Quest"] = {
395143,
},
["DNT - Iskaara Tuskarr - Rank 11 Unlock Quest"] = {
395144,
397064,
},
["DNT - Iskaara Tuskarr - Rank 12 Unlock Quest"] = {
395145,
},
["DNT - Iskaara Tuskarr - Rank 13 Unlock Quest"] = {
395146,
},
["DNT - Iskaara Tuskarr - Rank 16 Unlock Quest"] = {
395147,
},
["Appel du vent"] = {
395148,
},
["Puissance d’ébène"] = {
395152,
395296,
404269,
411349,
412707,
413654,
423803,
426404,
},
["Sac immaculé de trésors de Bufflon"] = {
395155,
},
["Sac lesté de trésors de Bufflon"] = {
395156,
},
["Fuite !"] = {
395158,
1235121,
1269164,
},
["Coup de poing fourbe !"] = {
395161,
},
["Proto-séisme"] = {
395163,
395164,
395165,
395166,
},
["Cancel Pulling Weeds [DNT]"] = {
395170,
},
["Wearing Several Hot Springs Lei [DNT]"] = {
395171,
},
["Pince brûlante"] = {
395173,
395177,
},
["Display Campaign (DNT)"] = {
395176,
},
["Pouic !"] = {
395179,
},
["Renom auprès de l’expédition du Dracaret"] = {
395181,
},
["Fougue téméraire"] = {
395183,
396749,
},
["Herbalism Tool Equipped (DNT)"] = {
395185,
},
["Élan tempétueux"] = {
395203,
395204,
395206,
},
["Renom auprès du concordat de Valdrakken"] = {
395209,
},
["Saignement téméraire"] = {
395212,
},
["[DNT] Trapped Warden Cosmetic"] = {
395218,
},
["In Upper Seat of the Aspects [DNT]"] = {
395219,
},
["Réapparition de vendeur"] = {
395223,
},
["[DNT] Kill Credit: Watched SotA IGC"] = {
395229,
},
["Tuskarr Weapon Ready [DNT]"] = {
395230,
},
["[DNT] Colossal Causality - Death Cosmetic"] = {
395232,
},
["[DNT] Bloodelf hurt"] = {
395233,
1257109,
},
["Fixe toutes les compétences de métier à 100"] = {
395235,
},
["Fièvre d’Enkine"] = {
395240,
},
["Éclair verdoyant"] = {
395244,
395245,
},
["Check Threat List for Wranglers [DNT]"] = {
395251,
},
["Tempête agitée"] = {
395254,
395259,
395262,
},
["Orbes foudroyants"] = {
395256,
},
["Orbe foudroyant"] = {
395260,
426748,
426757,
436742,
436789,
436794,
},
["Renforcement d’air"] = {
395264,
},
["Minerai iridescent"] = {
395269,
},
["Offensive arcanique"] = {
395270,
395271,
395279,
395406,
395412,
395586,
395665,
395666,
395670,
395671,
395676,
395677,
395678,
395679,
},
["Intensité de la tempête"] = {
395272,
395341,
},
["Floronirique"] = {
395275,
},
["Turn in Convo [DNT]"] = {
395276,
},
["Téléportation : Valdrakken"] = {
395277,
},
["[DNT] Player Storm Buff"] = {
395280,
},
["Peau étrange"] = {
395282,
},
["Portail : Valdrakken"] = {
395286,
395289,
},
["Effet de portail : Valdrakken"] = {
395287,
},
["Cape du feu intérieur"] = {
395290,
},
["Cape de vie déformée"] = {
395293,
},
["Explorers Wagon Light Load [DNT]"] = {
395294,
},
["Heurtoir titanesque"] = {
395299,
395301,
},
["Catastrophe d’Azur"] = {
395300,
395302,
395304,
395309,
395310,
395312,
395314,
395334,
395337,
395338,
395339,
},
["Fishing [DNT]"] = {
395305,
397439,
},
["[DNT] Water Channel"] = {
395307,
},
["Area Trigger: Turn In (Circle + Arrow) [DNT]"] = {
395308,
451468,
466549,
1256034,
1259642,
},
["Émanation arcanique"] = {
395319,
395343,
395348,
395597,
395740,
395741,
},
["[DNT] RP Bed Jump"] = {
395320,
},
["Skinning Tool Equipped (DNT)"] = {
395335,
},
["Capture de proto-drakes"] = {
395340,
},
["Remove Visible Aura [DNT]"] = {
395344,
},
["Pièges explosifs"] = {
395346,
395347,
395359,
395361,
},
["Identité fragmentée"] = {
395351,
395352,
395353,
},
["[DNT] Cancel Player Stormbuff"] = {
395356,
},
["Channel: Show-Off (Multiple Elements) [DNT]"] = {
395357,
},
["Renom auprès des Centaures maruuks"] = {
395358,
},
["Roharts libérés"] = {
395360,
},
["Blessures salées"] = {
395362,
395364,
},
["[DNT] Drop Toy"] = {
395365,
},
["Champ électrique"] = {
395366,
395367,
},
["Défense répétée"] = {
395368,
395370,
},
["Fishing Tool Equipped (DNT)"] = {
395369,
},
["Boss Emote to Wranglers [DNT]"] = {
395371,
},
["Protéger Flynn"] = {
395373,
},
["Trombe tourbillonnante"] = {
395377,
395379,
395380,
395381,
395382,
395383,
},
["Ruée primordiale"] = {
395378,
397085,
397086,
397087,
},
["Tourbillon funeste"] = {
395385,
395386,
395387,
},
["Ajouter l’affixe Foudroiement à la clé mythique"] = {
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
["Préincantation de souffle"] = {
395403,
},
["[DNT] Destroyer Death Ping"] = {
395405,
},
["Iridikron emprisonné"] = {
395409,
},
["[DNT] Destroyer Spawn Ping"] = {
395410,
},
["Vyranoth emprisonné"] = {
395411,
},
["Marque de jadefeu"] = {
395413,
395414,
},
["Remède de contact"] = {
395416,
395428,
},
["Poussée d’adrénaline améliorée"] = {
395422,
395424,
},
["[DNT] Cancel Trouble with Taivan Auras"] = {
395430,
},
["Façonner la tempête"] = {
395433,
395435,
},
["Poissouliers explosifs"] = {
395436,
},
["Déflagration de poissouliers explosifs"] = {
395438,
},
["Crapauds visqueux"] = {
395440,
395444,
395445,
},
["[DNT] Gunfish Boots - Override Button"] = {
395441,
},
["[DNT] Obtain Primal Bear Cub"] = {
395443,
},
["Cachets d’âme"] = {
395446,
},
["Vortex mugissant"] = {
395448,
395450,
395453,
395454,
},
["Intercepteur"] = {
395452,
1300582,
},
["DNT - Dragonscale Expedition - Rank 06 Unlock Quest"] = {
395455,
},
["DNT - Dragonscale Expedition - Rank 08 Unlock Quest"] = {
395456,
},
["Quest Highlight Control [DNT]"] = {
395462,
},
["Rafale ascendante"] = {
395464,
395480,
395486,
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
["Condamner"] = {
395479,
395484,
395485,
395494,
395500,
},
["Vents implacables"] = {
395489,
395491,
395759,
},
["Hâte méprisante"] = {
395492,
395495,
395498,
},
["Foudre débridée"] = {
395493,
395497,
395503,
395508,
},
["Mixeur"] = {
395499,
},
["[DNT] Back to the Seat of the Aspects"] = {
395502,
},
["Chaos foudroyant"] = {
395504,
395509,
395511,
395513,
395514,
},
["Adoration lénifiante"] = {
395505,
395516,
395517,
395518,
395532,
395535,
},
["Trait temporel"] = {
395506,
395507,
},
["Ensemble : armure de l’aspirant cosmique en plaques"] = {
395515,
},
["Ensemble : armure de l’aspirant cosmique en mailles"] = {
395520,
},
["Ensemble : armure de l’aspirant cosmique en cuir"] = {
395522,
},
["Ensemble : armure de l’aspirant cosmique en étoffe"] = {
395523,
},
["Ensemble : armure de guerrier du gladiateur cosmique"] = {
395524,
},
["Ensemble : armure de démoniste du gladiateur cosmique"] = {
395525,
},
["Ensemble : armure de chaman du gladiateur cosmique"] = {
395526,
},
["Ensemble : armure de voleur du gladiateur cosmique"] = {
395527,
},
["Ensemble : armure de prêtre du gladiateur cosmique"] = {
395528,
},
["Ensemble : armure de paladin du gladiateur cosmique"] = {
395529,
},
["Ensemble : armure de moine du gladiateur cosmique"] = {
395530,
},
["Ensemble : armure de mage du gladiateur cosmique"] = {
395533,
},
["Ensemble : armure de chasseur du gladiateur cosmique"] = {
395534,
},
["Ensemble : armure de druide du gladiateur cosmique"] = {
395536,
},
["Ensemble : armure de chasseur de démons du gladiateur cosmique"] = {
395537,
},
["Ensemble : armure de chevalier de la mort du gladiateur cosmique"] = {
395538,
},
["Ensemble : armure de l’aspirant déchaîné en plaques"] = {
395539,
},
["Mange-tempêtes"] = {
395548,
395818,
395884,
395885,
395887,
395889,
},
["Inferno vivant"] = {
395551,
395553,
395554,
395556,
},
["[DNT] Cosmetic Spawn State"] = {
395566,
},
["Ensemble : armure de l’aspirant déchaîné en mailles"] = {
395575,
},
["Ensemble : armure de l’aspirant déchaîné en cuir"] = {
395576,
},
["Ensemble : armure de l’aspirant déchaîné en étoffe"] = {
395577,
},
["Ensemble : armure du gladiateur déchaîné en plaques"] = {
395579,
},
["Ensemble : armure du gladiateur déchaîné en mailles"] = {
395580,
},
["Ensemble : armure du gladiateur déchaîné en cuir"] = {
395581,
},
["[DNT] Generic - 10s Fear"] = {
395582,
},
["Ensemble : armure du gladiateur déchaîné en étoffe"] = {
395583,
},
["Renom auprès des Roharts iskaariens"] = {
395584,
},
["Ensemble : armure de l’aspirant impénitent en plaques"] = {
395585,
},
["Ensemble : armure de l’aspirant impénitent en mailles"] = {
395587,
},
["Ensemble : armure de l’aspirant impénitent en cuir"] = {
395588,
},
["Ensemble : armure de l’aspirant impénitent en étoffe"] = {
395589,
},
["Ensemble : armure du gladiateur impénitent en plaques"] = {
395590,
},
["Ensemble : armure du gladiateur impénitent en mailles"] = {
395591,
},
["Ensemble : armure du gladiateur impénitent en cuir"] = {
395592,
},
["Ensemble : armure du gladiateur impénitent en étoffe"] = {
395593,
},
["Arsenal : armes du gladiateur cosmique"] = {
395595,
},
["[DNT]Hunting Party - Zone 1 - Aura - Timer"] = {
395596,
},
["Temps de préparation"] = {
395601,
395602,
395603,
},
["[DNT] Rocdrop Ping"] = {
395604,
},
["Hurlement pataud"] = {
395606,
},
["Arcane Energy [DNT]"] = {
395607,
},
["Fermeture gelée"] = {
395608,
},
["Arsenal : armes de l’aspirant cosmique"] = {
395614,
},
["Arsenal : armes du gladiateur déchaîné"] = {
395615,
},
["Arsenal : armes de l’aspirant déchaîné"] = {
395616,
},
["Arsenal : armes de l’aspirant impénitent"] = {
395617,
},
["Arsenal : armes du gladiateur impénitent de Revendreth"] = {
395618,
},
["Arsenal : armes du gladiateur impénitent de Maldraxxus"] = {
395619,
},
["Arsenal : armes du gladiateur impénitent du Bastion"] = {
395620,
},
["Arsenal : armes du gladiateur impénitent de Sylvarden"] = {
395621,
},
["Allié plumebleue"] = {
395622,
395623,
},
["Escargot agrandi"] = {
395626,
395632,
},
["[DNT] Send Event: Personal Clones"] = {
395631,
},
["[DNT] Card - Self (YGR)"] = {
395633,
},
["Horrific Conjuration [DNT]"] = {
395634,
},
["Scene [dnt]"] = {
395635,
},
["[DNT]Hunting Party - Zone 2 - Aura - Timer"] = {
395636,
},
["[DNT]Hunting Party - Zone 3 - Aura - Timer"] = {
395637,
},
["[DNT]Hunting Party - Zone 4 - Aura - Timer"] = {
395638,
},
["Invocation terrifiante"] = {
395639,
395640,
395641,
395642,
395643,
395645,
395649,
},
["Forgé dans le givre"] = {
395646,
},
["Déferlement ardent"] = {
395647,
},
["Explosion détrempée"] = {
395648,
},
["Lâcher la balle"] = {
395657,
},
["Insigne de Centaure maruuk"] = {
395660,
},
["Shatter Illustrious Insight (DNT)"] = {
395662,
},
["Combine Lesser Illustrious Insight (DNT)"] = {
395663,
},
["[DNT] Spawn State"] = {
395664,
},
["[DNT] Active State"] = {
395672,
430425,
},
["Dummy Aura Spawn [DNT]"] = {
395673,
398822,
399936,
},
["Invocation d’un serviteur"] = {
395674,
},
["Une bataille à préparer"] = {
395675,
},
["Testing [DNT]"] = {
395682,
400609,
},
["Animation du noyau terrestre"] = {
395683,
395684,
},
["Mugissement brutal"] = {
395685,
},
["Brute Energize Aura [DNT]"] = {
395689,
},
["Éclair imprégné"] = {
395691,
408387,
},
["Brutalité débridée"] = {
395692,
395697,
395699,
395704,
395708,
395709,
395710,
395711,
395712,
395713,
395714,
395747,
396017,
396244,
396245,
},
["Brute Energize Aura Viz [DNT]"] = {
395693,
},
["Morsure effrayante"] = {
395695,
},
["Broyage des îles aux Dragons"] = {
395696,
},
["Peau écailleuse lustrée"] = {
395700,
},
["Assortiment d’arcanocristaux"] = {
395705,
},
["Peau dense"] = {
395706,
},
["Ascendance primordiale"] = {
395707,
395783,
},
["Insérer une pièce"] = {
395716,
},
["Shadowlands sélectionné"] = {
395719,
397733,
},
["Placer le jouet 01 P1"] = {
395720,
},
["Jouet – Apparition"] = {
395723,
},
["Canon à arc-électrique"] = {
395724,
395729,
397885,
},
["Gagner un lot – Jouet 01"] = {
395726,
},
["Téléportation : vallée d’Alterac"] = {
395727,
},
["Anim Replacement Set"] = {
395731,
395732,
395733,
395748,
},
["Explorer Cat Hat [DNT]"] = {
395738,
},
["Retour de l’Irrévocabilité"] = {
395739,
},
["Black Dragon's Challenge Dummy"] = {
395752,
},
["Salve de traits de magma"] = {
395756,
},
["Reforge magmatique"] = {
395763,
395764,
395765,
},
["Prospection de noyaux runiques"] = {
395772,
},
["Lâcher de poisson dans la glace"] = {
395782,
},
["In Fishing Hole: Over Water [DNT]"] = {
395785,
},
["Bassins de l’Essence rubis"] = {
395786,
},
["[DNT]RP Player Range Check Area Trigger"] = {
395788,
},
["Planche de surf tubulaire"] = {
395789,
},
["Téléportation : donjon Loup-de-givre"] = {
395790,
},
["Planche de surf noueuse"] = {
395791,
},
["Pierre de foyer de Thrall"] = {
395792,
398099,
},
["Vol !"] = {
395794,
395858,
},
["Folie du pêcheur"] = {
395795,
395800,
395897,
395927,
},
["Channel: Hold Surfboard Overhead (Kid) [DNT]"] = {
395801,
},
["Lancement – choix du personnage-joueur"] = {
395806,
419532,
},
["Chaperon de géomètre fortifié"] = {
395807,
},
["Channel: Hold Surfboard On Side [DNT]"] = {
395808,
},
["Corde de géomètre fortifiée"] = {
395809,
},
["Coup fracturant"] = {
395810,
395811,
},
["Gants de géomètre fortifiés"] = {
395813,
},
["Pantalon de géomètre fortifié"] = {
395814,
},
["Épaulières de géomètre fortifiées"] = {
395815,
},
["Noyau magmatique"] = {
395816,
},
["Barrière de givre"] = {
395817,
395820,
396005,
},
["Rage impérissable"] = {
395819,
},
["Bénédiction du givre"] = {
395821,
395898,
},
["[DNT] Show Menu"] = {
395822,
},
["[DNT] Contribution Made (10)"] = {
395823,
},
["Entailles dentelées"] = {
395824,
395832,
},
["si Interaction avec jouet (limite)"] = {
395825,
},
["Débloquer"] = {
395826,
403008,
1251085,
1251086,
1251087,
1251088,
},
["Éviscération tranchante"] = {
395827,
},
["Baiser d’Ohn’ahra"] = {
395830,
},
["Éclair déchirant"] = {
395833,
},
["Camail des pionniers raffermi"] = {
395839,
},
["Channel: Surfboard On Back [DNT]"] = {
395840,
},
["Ceinture des pionniers raffermie"] = {
395844,
},
["Poignes des pionniers raffermies"] = {
395845,
},
["Garde-jambes des pionniers raffermis"] = {
395847,
},
["Pointes des pionniers raffermies"] = {
395851,
},
["Coup crasseux"] = {
395855,
},
["Hurlement hanté"] = {
395859,
},
["Ceinture de migration assurée"] = {
395863,
},
["Capuche de migration assurée"] = {
395864,
},
["Gants de migration assurés"] = {
395865,
},
["Jambières de migration assurées"] = {
395867,
},
["Protège-épaules de migration assurés"] = {
395868,
},
["Soliloque soporifique"] = {
395872,
},
["Wakeboarding Rope [DNT]"] = {
395876,
},
["[DNT] Spirit of Thunder Ridge Wisp Visual"] = {
395877,
},
["Gantelets d’exploration experts"] = {
395879,
},
["Spallières d’exploration expertes"] = {
395880,
},
["Grèves d’exploration expertes"] = {
395881,
},
["Heaume d’exploration expert"] = {
395883,
},
["Corselet d’exploration en plaques"] = {
395886,
},
["Surf Exit [DNT]"] = {
395890,
},
["[DNT] Hornswog Chorus Event Timer - Sound Only"] = {
395891,
},
["Roche mère en éruption"] = {
395893,
395894,
395895,
395896,
398067,
},
["Piétinement gelé"] = {
395899,
},
["Pieds sûrs"] = {
395900,
},
["[DNT] Restrict Player Targeting"] = {
395901,
},
["Pas glacial"] = {
395902,
395903,
},
["Taillade givrante"] = {
395924,
},
["Rancune de la tempête"] = {
395929,
395930,
},
["Air en éveil"] = {
395932,
},
["Auto-Grant Talent [DNT]"] = {
395933,
395945,
},
["Invocation d’un totem nécrotique"] = {
395934,
395935,
},
["Givre en éveil"] = {
395940,
},
["Mutilation balayante"] = {
395942,
},
["Mucus brûlant"] = {
395943,
},
["Aura surpuissante"] = {
395944,
},
["Salve purulente"] = {
395947,
395949,
395950,
},
["Bave incendiaire"] = {
395948,
},
["Scories de gastéropode"] = {
395951,
},
["Tissage de mana"] = {
395954,
395955,
395956,
395957,
},
["[DNT] Tuskarr Kid Wear Sunglasses"] = {
395958,
},
["Terre en éveil"] = {
395960,
},
["[DNT] Cancel All Private Conversations"] = {
395966,
},
["Déchiqueteur d’acier"] = {
395967,
},
["Glace croulante"] = {
395969,
395970,
},
["Bénédiction de chronomancien"] = {
395971,
},
["Edge Highlight (Yellow) + Transparency [DNT]"] = {
395973,
},
["Port de lunettes de soleil anti-réverbération"] = {
395978,
},
["[DNT] Kill Credit - Harleen Cued"] = {
395979,
},
["Armes surchauffées"] = {
395982,
},
["Armes purificatrices de l’écaille"] = {
395983,
},
["Soupervisation efficace"] = {
395985,
},
["James's Area Trigger Test"] = {
395986,
},
["Armes chauffantes caustiques"] = {
395989,
},
["Déferlement torrentiel"] = {
395991,
1311644,
1311679,
},
["[DNT] Restricted Player Targeting"] = {
395995,
},
["Démonstration territoriale"] = {
396001,
396003,
},
["Coup de bec vicieux"] = {
396007,
456147,
},
["Larmes de souffrance"] = {
396008,
396009,
396010,
},
["Crise de rage"] = {
396018,
},
["Barrière dorée"] = {
396020,
396021,
396029,
},
["Pointes en fusion"] = {
396022,
},
["Hurlement incinérant"] = {
396023,
},
["Pointe en fusion"] = {
396024,
396025,
396026,
396028,
},
["Fissures en fusion"] = {
396030,
},
["Fissure en fusion"] = {
396031,
},
["Faille enflammée supérieure"] = {
396033,
396094,
396099,
},
["Aura apaisante"] = {
396034,
},
["Rafale tempétueuse"] = {
396036,
},
["Capitaine flamécaille"] = {
396039,
},
["Défense adamantine"] = {
396041,
1227345,
1240833,
},
["Partenaires de couvée"] = {
396043,
},
["Salve de grêle"] = {
396044,
1307297,
},
["Cœur distordu"] = {
396046,
},
["[DNT] Untargetable VFX"] = {
396048,
},
["[DNT] Play Movie - Dragonflight IKE"] = {
396049,
1240582,
},
["Appât à tortue"] = {
396053,
396095,
},
["Feu en éveil"] = {
396055,
},
["Drapeau de victoire du briseur"] = {
396058,
},
["Totem de concentration de l’eau"] = {
396059,
},
["Totem de concentration de l’eau – Désactiver"] = {
396060,
},
["Totem de concentration générique – Désactivé"] = {
396064,
},
["Totem surpuissant"] = {
396066,
},
["Pointes terrestres"] = {
396069,
},
["Sieste féline"] = {
396073,
},
["[DNT] Abandon Quest - Cancel Conversation"] = {
396080,
},
["Œdème élémentaire"] = {
396084,
},
["Unité de transport de Kaja’Cola"] = {
396086,
396427,
466391,
471916,
471919,
471954,
},
["[DNT] Conversation - Avethyra"] = {
396090,
},
["Distributeur de Kaja’Cola"] = {
396096,
396097,
},
["Kaja’Cola : Sprint"] = {
396100,
},
["Kaja’Cola : Dégâts"] = {
396103,
},
["Kaja’Cola : Défense"] = {
396104,
},
["Update Phase Shift and Zone Auras (Demon Creator)"] = {
396110,
},
["Pluie fétide"] = {
396115,
396116,
396117,
},
["Signalement de vorquin insaisissable"] = {
396118,
},
["Duplicateur S.É.C.U.R.I.T.É. 76C"] = {
396119,
401312,
},
["[DNT] Generic Sound Squisher - RTC Audio Annihilator"] = {
396120,
},
["Téléportation : Grim Batol"] = {
396121,
},
["[DNT] Cancel RTC Sound Squisher Aura"] = {
396122,
},
["Téléportation : l’offensive nokhud"] = {
396123,
},
["Téléportation : caveau d’Azur"] = {
396125,
},
["Téléportation : académie d’Algeth’ar"] = {
396126,
},
["Téléportation : Uldaman – l’héritage de Tyr"] = {
396127,
},
["Téléportation : Neltharus"] = {
396128,
},
["Téléportation : creux des Fougerobes"] = {
396129,
},
["Téléportation : salles de l’Imprégnation"] = {
396130,
},
["Téléportation : temple du Serpent de jade"] = {
396132,
473457,
473567,
},
["Rations auto-chauffantes"] = {
396133,
396404,
},
["Summon Predator (DND)"] = {
396134,
},
["Dispositif de déviation de bananes"] = {
396135,
},
["Idées dangereuses"] = {
396136,
396137,
396138,
396139,
},
["Inspiration artistique"] = {
396140,
},
["Terminer un chef-d’œuvre"] = {
396141,
},
["Sentiment de supériorité"] = {
396149,
396150,
396151,
396153,
396154,
},
["Sentiment d’infériorité"] = {
396152,
},
["Arme primordiale aiguisée"] = {
396155,
396156,
396157,
},
["[DNT] Clear Beaver Dam"] = {
396160,
},
["Khaz’gorite"] = {
396162,
},
["Dragon Isles Blacksmithing Knowledge (DNT)"] = {
396163,
},
["Spirit Totem Cosmetic Effect [DNT]"] = {
396165,
},
["Pierre chargée par les éléments"] = {
396169,
},
["Pollen imprégné"] = {
396171,
},
["Il faut savoir persévérer"] = {
396172,
396210,
},
["Os saturé"] = {
396173,
},
["Sables de perfection temporelle"] = {
396176,
},
["Commande du mort"] = {
396181,
},
["Rassasiement rubis"] = {
396184,
},
["Augmentation d’évocateur"] = {
396186,
},
["Poche temporelle"] = {
396190,
},
["Amélioration d’ingénierie"] = {
396199,
},
["[DNT] Ruby Food Check"] = {
396202,
},
["Lancer de nourriture"] = {
396203,
},
["Toxine stimulante"] = {
396208,
396218,
},
["Pile d’or intéressante"] = {
396213,
396214,
396215,
},
["Tempête traqueuse"] = {
396219,
},
["[DNT] Beaver Stuck Tracker"] = {
396221,
},
["Contrôle de présence"] = {
396225,
},
["[DNT] Beaver Stuck Tracker - Set Five Stacks"] = {
396227,
},
["Hold Fish (DNT)"] = {
396228,
396619,
397009,
},
["[DNT] Beaver Stuck Tracker - Remove One Stack"] = {
396229,
},
["Cerf-volant de Yennu"] = {
396236,
},
["Slip Away Land (DNT)"] = {
396237,
},
["Communion primordiale"] = {
396241,
396242,
396243,
397532,
},
["Terre"] = {
396246,
396247,
396248,
405656,
405657,
},
["Bannière d’exploration"] = {
396255,
396256,
396257,
408319,
409870,
},
["Coup rocailleux explosif"] = {
396264,
},
["Détonation rocailleuse"] = {
396265,
},
["Souffrance mortelle"] = {
396266,
},
["Coup rocailleux mortel"] = {
396267,
396268,
396269,
396271,
},
["DNT - Iskaara Tuskarr - Rank 17 Unlock Quest"] = {
396270,
},
["DNT - Iskaara Tuskarr - Rank 18 Unlock Quest"] = {
396272,
},
["DNT - Iskaara Tuskarr - Rank 19 Unlock Quest"] = {
396273,
},
["DNT - Iskaara Tuskarr - Rank 21 Unlock Quest"] = {
396274,
},
["DNT - Iskaara Tuskarr - Rank 23 Unlock Quest"] = {
396276,
},
["[DNT] Cancel Ruby Aura"] = {
396277,
},
["DNT - Iskaara Tuskarr - Rank 24 Unlock Quest"] = {
396279,
},
["Fish Out of Water (DNT)"] = {
396280,
},
["DNT - Iskaara Tuskarr - Rank 25 Unlock Quest"] = {
396281,
},
["DNT - Iskaara Tuskarr - Rank 27 Unlock Quest"] = {
396283,
},
["DNT - Iskaara Tuskarr - Rank 28 Unlock Quest"] = {
396285,
},
["DNT - Iskaara Tuskarr - Rank 29 Unlock Quest"] = {
396293,
},
["DNT - Iskaara Tuskarr - Rank 30 Unlock Quest"] = {
396294,
},
["Maintain Aura: Squire Torrick [DNT]"] = {
396295,
},
["Message clandestin"] = {
396296,
},
["Dragons Reunited Fade (DNT)"] = {
396297,
},
["Need Sparks of Life [DNT]"] = {
396298,
},
["Baril de poudre à canon"] = {
396301,
},
["Étincelle de vie"] = {
396306,
},
["Bombe de poudre"] = {
396307,
396308,
},
["Ensemble de la Garde du lion"] = {
396309,
},
["[DNT] Trigger Conversation + Ping Summon"] = {
396312,
1256082,
},
["Putréfaction contagieuse"] = {
396314,
},
["Écran de tempête"] = {
396315,
},
["Volée de bolas"] = {
396316,
},
["Tenir la balle"] = {
396319,
},
["[DNT] Under Lion's Pride"] = {
396321,
},
["[DNT] Teleport to Outside Titan Facility"] = {
396324,
},
["Inhumation givrée"] = {
396326,
396327,
396329,
396331,
396335,
396374,
},
["Impulsion sismique"] = {
396328,
},
["Coup tempétueux"] = {
396330,
},
["Periodic Test [DNT]"] = {
396334,
},
["Usine de poche"] = {
396336,
396337,
1214986,
1214993,
1216210,
1216258,
1216259,
1216351,
1216352,
1216547,
1216548,
1216549,
1216550,
},
["Explosion de sentinelle"] = {
396341,
},
["Croc fatal"] = {
396353,
},
["[DNT] Has Turtle Bait"] = {
396354,
},
["Déchirure de tendon"] = {
396355,
},
["Dissipation d’azur"] = {
396356,
396373,
},
["Plus cool que toi"] = {
396358,
},
["Entaille aveuglante"] = {
396360,
1270276,
},
["Marque de vent"] = {
396364,
},
["Tourment glacé"] = {
396366,
},
["Jet toxique"] = {
396367,
},
["Kalecgos's Aid (DNT)"] = {
396368,
},
["Marque de foudre"] = {
396369,
},
["Graines récupérées"] = {
396371,
},
["Puissance convoquée"] = {
396375,
},
["[DNT]Root Creature for Seed Bomb"] = {
396378,
},
["Saumon insaisissable"] = {
396381,
},
["Appât pour bakar"] = {
396383,
396387,
},
["Cristaux durcis"] = {
396384,
},
["Écrasement glacial"] = {
396388,
},
["Grêle glaciale"] = {
396393,
396394,
},
["Élite"] = {
396395,
},
["Rustling Bush (DNT)"] = {
396397,
396433,
396636,
396655,
},
["Blizzard algide"] = {
396399,
396400,
396401,
},
["[DNT] Scene 07 - Conversation"] = {
396405,
396408,
},
["Vitesse insaisissable"] = {
396407,
},
["Surcharge primordiale"] = {
396411,
},
["Dolphins [DNT]"] = {
396413,
},
["Déflagration d’ouragan"] = {
396415,
397109,
},
["Portail vers la forêt de Jade"] = {
396416,
},
["Highlight (DNT)"] = {
396419,
396420,
396422,
406537,
412016,
445543,
445592,
445595,
},
["Slippery Salmon Despawn Timer (DNT)"] = {
396421,
},
["Flammes primordiales"] = {
396432,
},
["Recruter sbire"] = {
396436,
},
["Technologie d’évitement"] = {
396437,
},
["[DNT] Test: Area Trigger Print"] = {
396440,
},
["Immense chapeau d’exploration"] = {
396443,
396444,
},
["Atteinte à l’espace personnel"] = {
396446,
},
["Voraxian visits a boat [DNT]"] = {
396448,
},
["Flashy Rocks Aura"] = {
396449,
},
["Lanterne à papillons"] = {
396450,
},
["[DNT] Butterfly Lantern"] = {
396453,
396456,
396458,
},
["Jet cristallin"] = {
396454,
},
["Potion de vitesse fulgurante"] = {
396457,
},
["[DNT] Major Storms Cooldown Timer"] = {
396459,
},
["Whelp Sitting on Head [DNT]"] = {
396461,
},
["DNT - Valdrakken Accord - Rank 03 Unlock Quest"] = {
396465,
},
["Source régénératrice dégivrée"] = {
396466,
396472,
},
["Rupture terrestre"] = {
396467,
396474,
396488,
396489,
396495,
396496,
396503,
},
["Barrière percée"] = {
396469,
},
["DNT - Valdrakken Accord - Rank 05 Unlock Quest"] = {
396470,
},
["Stop Kal Highlight (DNT)"] = {
396471,
},
["Stop Dispel Highlight (DNT)"] = {
396473,
},
["Morceau de bandage primordial"] = {
396481,
},
["Sélection de boisson"] = {
396482,
},
["Déferlement de bulles"] = {
396486,
396492,
},
["Feu convoqué"] = {
396487,
},
["DNT - Valdrakken Accord - Rank 06 Unlock Quest"] = {
396490,
},
["Givre convoqué"] = {
396494,
},
["DNT - Valdrakken Accord - Rank 07 Unlock Quest"] = {
396497,
},
["Highlight Check (DNT)"] = {
396499,
},
["Lancer de chapeau"] = {
396500,
421669,
},
["Rune perce-pierre"] = {
396501,
},
["Terre convoquée"] = {
396502,
},
["Foudre convoquée"] = {
396508,
},
["Expérience désoxygénée"] = {
396509,
},
["Clear Highlights (DNT)"] = {
396510,
},
["Voile blanc"] = {
396514,
},
["Dragonriding Debug Glyph Test [DNT]"] = {
396516,
},
["Jet de lance !"] = {
396528,
396531,
396838,
396841,
396842,
},
["Fils de détente électrifiés"] = {
396529,
396530,
396535,
396541,
396548,
},
["[DNT] Throw Spear!"] = {
396533,
396534,
396843,
},
["Danser jusqu’à ce que mort s’ensuive"] = {
396539,
},
["Tempérament glacial"] = {
396540,
},
["[DNT] Near Raven Hill Mansion"] = {
396542,
},
["Bourse de pièces égarée"] = {
396543,
},
["Sol calciné"] = {
396544,
},
["Ipko Ghost Transform [DNT]"] = {
396547,
},
["[DNT] Send Event: Play ARTC"] = {
396554,
},
["Bannière de guerre de courroux"] = {
396555,
396594,
397186,
},
["Cieux tonitruants"] = {
396559,
},
["[DND] Quest Flag"] = {
396561,
},
["[DNT] Molten Boulder"] = {
396564,
},
["Dragons Reunited Cancel Fade (DNT)"] = {
396567,
},
["Coup de corde !"] = {
396569,
396570,
396572,
396574,
},
["Écailles trempées"] = {
396571,
},
["DNT - Valdrakken Accord - Rank 09 Unlock Quest"] = {
396573,
},
["Arcane Ice [DNT]"] = {
396576,
},
["Cor d’empressement"] = {
396577,
396579,
396584,
396585,
396586,
396587,
},
["[DNT] Crystallized Steelshard Cosmetic Desaturate"] = {
396583,
},
["Dégustation de kafa"] = {
396589,
},
["Téléportation : côte aux Joyaux"] = {
396591,
},
["Rêve avec Wistera"] = {
396593,
},
["Échos de la tempête"] = {
396597,
},
["DNT - Valdrakken Accord - Rank 10 Unlock Quest"] = {
396598,
},
["Destruction d’armure"] = {
396599,
1256561,
},
["[DNT]Leave Area, play RTC2"] = {
396602,
},
["Bêlement strident"] = {
396605,
},
["Talents de fief débloqués pour le compte"] = {
396612,
},
["Venin de pierre"] = {
396614,
1298417,
1298418,
},
["Déchirure des tempêtes"] = {
396617,
},
["Tilapia frétillant"] = {
396621,
},
["Métamorphose : siège raffiné"] = {
396623,
},
["Fissure de la tempête"] = {
396624,
396649,
396779,
396801,
},
["Jet de toxine"] = {
396625,
},
["[DNT] Apply Override Bag of Helpful Goods"] = {
396626,
},
["Fouiller le sac de marchandises utiles"] = {
396627,
456663,
},
["DNT - Valdrakken Accord - Rank 12 Unlock Quest"] = {
396628,
},
["DNT - Valdrakken Accord - Rank 13 Unlock Quest"] = {
396630,
},
["DNT - Valdrakken Accord - Rank 17 Unlock Quest"] = {
396632,
},
["Invocation de malabar (crabe de glace) – pêche sur glace"] = {
396633,
},
["Rustling Bush [DNT]"] = {
396634,
396662,
},
["DNT - Valdrakken Accord - Rank 18 Unlock Quest"] = {
396635,
},
["DNT - Valdrakken Accord - Rank 19 Unlock Quest"] = {
396638,
},
["Appel aux bufflouilles"] = {
396642,
},
["[DNT] Timeless Sight"] = {
396644,
},
["Instinct sauvage"] = {
396645,
},
["Somnolence d’émeraude"] = {
396647,
},
["[DNT]Ice Bomb Area Trigger Spell Visual"] = {
396652,
},
["DNT - Valdrakken Accord - Rank 20 Unlock Quest"] = {
396656,
},
["DNT - Valdrakken Accord - Rank 15 Unlock Quest"] = {
396657,
},
["DNT - Valdrakken Accord - Rank 21 Unlock Quest"] = {
396663,
},
["DNT - Valdrakken Accord - Rank 23 Unlock Quest"] = {
396664,
},
["Oh, t’as ri ?"] = {
396666,
396668,
},
["Tenir beaucoup de cartes de Hearthstone"] = {
396669,
},
["[DNT] Tuskarr Wear Bling Glasses"] = {
396670,
},
["DNT - Valdrakken Accord - Rank 25 Unlock Quest"] = {
396673,
},
["[DNT] ] Chargath Teleport"] = {
396677,
},
["Dernière trombe"] = {
396681,
396691,
396929,
},
["Arvillo perdu"] = {
396683,
},
["Tempête d’insectes véloce"] = {
396684,
396685,
},
["Nova de magma"] = {
396689,
},
["Vol évasif"] = {
396690,
},
["DNT - Valdrakken Accord - Rank 27 Unlock Quest"] = {
396692,
},
["Métamorphose : réverbère"] = {
396693,
},
["Fire Infusion [DNT]"] = {
396694,
},
["Coups brise-terre"] = {
396695,
396696,
396697,
},
["Capsule d’empressement offensif"] = {
396700,
},
["DNT - Valdrakken Accord - Rank 28 Unlock Quest"] = {
396701,
},
["DNT - Valdrakken Accord - Rank 29 Unlock Quest"] = {
396702,
},
["Donner le tonneau"] = {
396703,
396994,
397736,
397739,
},
["DNT - Valdrakken Accord - Rank 30 Unlock Quest"] = {
396704,
},
["Quest Cleanup"] = {
396705,
},
["[DNT]Volcano Spawn"] = {
396707,
},
["Griffe de glace"] = {
396708,
},
["[DNT]Random Arcane Effect Trigger Spell"] = {
396711,
},
["Écharde d’écorce"] = {
396716,
},
["Flag Quest [DNT]"] = {
396726,
466227,
466228,
466229,
466230,
},
["Rôdeuse des caveaux"] = {
396728,
396730,
396732,
},
["Marche-vagues d’Iskaara"] = {
396729,
},
["Salle du trésor"] = {
396731,
398173,
408073,
1318775,
},
["[DNT] Waterwalkers - Override Button"] = {
396733,
},
["Voile de la tempête"] = {
396734,
},
["Cadavre gonflé"] = {
396735,
396745,
396750,
},
["[DNT]Volcanic Eruption"] = {
396736,
},
["Bond colossal"] = {
396739,
396740,
},
["Pince-pince"] = {
396742,
},
["Taivan Test [DNT]"] = {
396744,
},
["[DNT] Reward Baby Turtle"] = {
396747,
},
["Crocs glaciaires"] = {
396751,
396759,
},
["Aperçu du Rêve"] = {
396753,
400736,
},
["Replay Conversation [DNT]"] = {
396754,
},
["Décalage dans le temps"] = {
396757,
415303,
},
["Dream Manifest [DNT]"] = {
396763,
},
["Port de chaussures de marche sur l’eau"] = {
396764,
},
["Vol icarien"] = {
396765,
396772,
},
["Port d’hydroglisseurs"] = {
396766,
},
["Retrait de bricolage"] = {
396767,
},
["Effacer le suivi"] = {
396773,
397589,
397591,
397614,
},
["Bouclier sismique"] = {
396774,
},
["Brutalité terrestre"] = {
396775,
},
["Puissante flasque du renouveau"] = {
396776,
},
["Kit de retrait de bricolage"] = {
396777,
},
["Astiquage debout cassable (boucle)"] = {
396778,
},
["Bouclier glacé"] = {
396780,
},
["Transmission transpositionnelle plénière"] = {
396781,
},
["[DNT] Human Taking Notes"] = {
396785,
},
["Poursuite glaciale"] = {
396786,
396797,
396810,
397088,
397089,
397090,
},
["Égide protectrice des flammes"] = {
396787,
396803,
},
["Frimas tourbillonnant"] = {
396788,
396789,
396792,
396794,
396795,
},
["Piqûre caustique"] = {
396796,
},
["Projecteur arcanique"] = {
396799,
1227322,
1227324,
},
["[DNT] Chasing the Wind Convo Started"] = {
396800,
},
["Source gelée"] = {
396804,
432775,
},
["Shape Earth"] = {
396806,
},
["Éviscération sauvage"] = {
396807,
},
["Planeur arcanique"] = {
396808,
},
["Invisibilité personnelle"] = {
396809,
},
["Assaut gelé"] = {
396814,
396820,
1227501,
1227503,
1227518,
},
["Métamorphose – proto-dragonnet"] = {
396815,
},
["Mucus glaçant"] = {
396823,
396828,
396829,
},
["Trait hivernal"] = {
396825,
},
["[DNT] Quest Accept: Start Conversation"] = {
396831,
1227203,
},
["[DNT]Open Arcane Tome"] = {
396833,
},
["[DNT] Summon Cecilia"] = {
396839,
396840,
},
["[DNT] Despawn Tomul Clone"] = {
396845,
},
["[DNT] Chasing the Wind backup Convo Started"] = {
396847,
},
["Extraction de savoir"] = {
396849,
},
["[DNT] Inside Raven Hill Mansion"] = {
396851,
},
["[DNT] Fire Cloud Area Trigger Spell Visual"] = {
396852,
},
["Larme d’essence"] = {
396854,
422559,
},
["Azureblade Leash Trigger"] = {
396855,
},
["Gaz brûlant"] = {
396858,
},
["Griffes renforcées par les Sha"] = {
396860,
396862,
},
["10.0.5 - Stormwind/Orgrimmar - A/H - Trading Post - Monthly - JZB [DND]"] = {
396864,
},
["Thé de fleurs de pois céruléen"] = {
396867,
},
["Éclatement de bulle d’eau"] = {
396874,
},
["Clessington Raven Hill Force Reaction (DNT)"] = {
396875,
},
["[DNT]Water Bubble Reduction"] = {
396880,
},
["Rempart de vapeur"] = {
396881,
396882,
},
["Petit feu (cosmétique) (moyen)"] = {
396885,
},
["Suppress Transforms [DNT]"] = {
396886,
},
["Téléportation des cadavres"] = {
396893,
},
["Flame Destabilization"] = {
396894,
},
["Armes fracassantes de l’écaille"] = {
396896,
},
["Armes fragiles"] = {
396897,
},
["Cancel Blocker Aura [DNT]"] = {
396900,
1308845,
},
["Contrôleur – talents de fief débloqués pour le compte"] = {
396901,
},
["Soup Scene [DNT]"] = {
396902,
},
["Souffle de jade"] = {
396907,
},
["Faveur d’Odyn"] = {
396908,
396909,
},
["Frost Infusion [DNT]"] = {
396913,
},
["Earth Infusion [DNT]"] = {
396914,
},
["Air Infusion [DNT]"] = {
396915,
},
["Water Infusion [DNT]"] = {
396916,
},
["Fracturing Charge"] = {
396922,
},
["Fournitures de chasse abandonnées"] = {
396923,
},
["Vents propices"] = {
396927,
},
["Appel de bakar !"] = {
396928,
},
["[DNT] Ping Cecilia - Raven Hill"] = {
396933,
},
["[DNT] Bakar Companion"] = {
396935,
},
["War Mode: Get Bloody Token [DNT]"] = {
396945,
},
["Bloody Token [DNT]"] = {
396948,
},
["Enormous Explorer's Hat [DNT]"] = {
396961,
},
["Flasque"] = {
396962,
431969,
},
["[DNT] In Bounds"] = {
396967,
400398,
},
["Décharge dissuasive"] = {
396969,
396971,
396974,
},
["[DNT] In Bounds Heartbeat"] = {
396970,
396973,
},
["Repas partagé"] = {
396972,
},
["Poix enflammée"] = {
396975,
},
["Battle Ready"] = {
396976,
},
["Summon invis bunny [DNT]"] = {
396978,
},
["Maître de la tribune de l’évènement"] = {
396980,
},
["[DNT] Storm Cloud"] = {
396982,
},
["[DNT]10.0 Dungeon - Centaur - Story - Drop PC Combat"] = {
396985,
},
["Cave Whelp Conversation  Suppression [DNT]"] = {
396988,
},
["Wave Boss Spawn Ping for Event Start Backup [DNT]"] = {
396992,
397000,
},
["DNT - Valdrakken Accord - Rank 26 Unlock Quest"] = {
396996,
},
["Kill Credit: Lithragosa [DNT]"] = {
396998,
},
["Kill Credit: Celormu [DNT]"] = {
396999,
},
["Compagnon éclaté"] = {
397001,
397002,
},
["Lancer de filet !"] = {
397003,
397024,
},
["Despawn Summon [DNT]"] = {
397006,
},
["Bar bondissant"] = {
397012,
},
["[DNT] Disable InGameNav Test"] = {
397015,
},
["White Out [DNT]"] = {
397016,
},
["[DNT] Cutting Winds Trigger Visual"] = {
397018,
},
["Tempête de glace instable"] = {
397019,
397021,
},
["Empowering Updraft Visual [DNT]"] = {
397020,
},
["Dans le filet"] = {
397022,
},
["Ping Generic (DNT)"] = {
397025,
},
["[DNT] Throw Net!"] = {
397026,
},
["Pression du vent"] = {
397027,
},
["Invocation de hyène"] = {
397030,
397031,
465385,
},
["Lancer de nourriture pour hyène"] = {
397032,
397033,
397042,
},
["DNT - Iskaara Tuskarr - Rank 26 Unlock Quest"] = {
397034,
},
["Alignement matériel"] = {
397035,
397036,
},
["Déchirure corporelle"] = {
397040,
397041,
},
["[DNT] Summon Vanessa"] = {
397044,
397046,
},
["[DND] Alliance Firework"] = {
397047,
},
["[DND] The Storms Fury"] = {
397049,
},
["Contrôleur de vente des commandes d’artisanat"] = {
397053,
},
["[DNT] Freed the Tuskarr"] = {
397054,
},
["Rooibos rubis"] = {
397055,
},
["Thé d’orge ambré"] = {
397056,
},
["Spawn Ping Backup [DNT]"] = {
397057,
},
["Spell Ping Backup [DNT]"] = {
397058,
},
["Infusion de feuilles de thé vert"] = {
397060,
},
["Café noir"] = {
397061,
},
["DNT - Iskaara Tuskarr - Rank 05 Unlock Quest"] = {
397063,
},
["Lance en os de baleine"] = {
397065,
397066,
},
["Thé ancestral"] = {
397069,
},
["Sifflet de chasse"] = {
397071,
},
["Complete (DNT)"] = {
397079,
397080,
397081,
397082,
397083,
397084,
397397,
446127,
},
["Corne empaleuse"] = {
397092,
397094,
},
["Étreinte du varech"] = {
397093,
397095,
},
["Téléportation vers l’assemblée de Cobalt"] = {
397097,
},
["Téléportation vers la bibliothèque de Cobalt"] = {
397098,
},
["En attente du Jeune Belvo"] = {
397101,
},
["Égide de défense"] = {
397103,
},
["RP Scene Sundered Flame Intro"] = {
397106,
},
["Scène JdR saccage du caveau"] = {
397107,
},
["Barrière marine"] = {
397108,
},
["Dévastation primordiale"] = {
397112,
},
["[DNT] Teach Taxi Nodes"] = {
397116,
},
["Coup tarasèke"] = {
397120,
},
["Décoction hurlevol"] = {
397121,
},
["Fruit somptueux"] = {
397122,
},
["Primal Blizzard [DNT]"] = {
397124,
397127,
},
["[DNT] Boulder Vehicle Area Trigger Visual"] = {
397126,
},
["Amour de rocher"] = {
397128,
},
["[DNT] Boulder Roll"] = {
397136,
},
["Azureblade Player Check [DNT]"] = {
397148,
397152,
},
["[DNT] Despawn Boulder"] = {
397149,
},
["[DNT] T2 Power Two"] = {
397150,
},
["[DNT] Boulder Distance Check"] = {
397153,
},
["Cosmetic Ice Chunks [DNT]"] = {
397154,
},
["[DNT]Boulder Spawn"] = {
397158,
},
["[DNT] Boulder Vehicle Aura Area Trigger (OJF)"] = {
397159,
},
["[DNT] Boulder Explosion Aura Area Trigger"] = {
397160,
},
["Une poussière dans l’œil"] = {
397161,
},
["[DNT] Dirt Cloud Spell Visual"] = {
397162,
},
["[DNT] T3 Power Two"] = {
397164,
},
["Teach Taxi Node"] = {
397165,
397166,
397167,
397168,
397169,
397170,
397171,
397172,
},
["Spawn Viz [DNT]"] = {
397173,
397211,
398470,
406241,
406242,
411416,
411603,
411609,
},
["[DND] Horde Firework"] = {
397176,
},
["Explosion de stalagmite"] = {
397177,
},
["Nouvelle amitié"] = {
397178,
},
["Flag Weekly Tracking Quest [DNT]"] = {
397184,
},
["Water 2.0 Test 000"] = {
397196,
},
["[DNT] Static Discharge"] = {
397197,
},
["Vulnérabilité sonique"] = {
397210,
},
["Clear Sonic Vulnerability (DNT)"] = {
397212,
},
["[DNT] Storm Bolt"] = {
397218,
},
["Renforcement de terre"] = {
397221,
},
["Renforcement d’eau"] = {
397222,
},
["Spawn Area Trigger [DNT]"] = {
397263,
},
["[DNT] Major Storm Weather"] = {
397282,
},
["[DNT] T3 Power One"] = {
397283,
},
["[DNT] T3 Power Three"] = {
397284,
},
["[DNT] T2 Power One"] = {
397285,
},
["[DNT] T2 Power Three"] = {
397286,
},
["[DNT] T1 Power One"] = {
397287,
},
["[DNT] T1 Power Two"] = {
397288,
},
["[DNT] T1 Power Three"] = {
397289,
},
["[DNT] Life Infusion"] = {
397355,
},
["[DNT] Nature Infusion"] = {
397357,
},
["Start Race: Short Duration [DNT]"] = {
397360,
},
["Upward Draft"] = {
397362,
397365,
},
["Ensemble : ornements roses de voyage"] = {
397368,
},
["Ensemble : ornements roses de vagabondage"] = {
397371,
},
["Draft"] = {
397372,
397373,
},
["[DNT] Clear Empower Cooldown"] = {
397374,
},
["La cible est-elle tournée vers moi"] = {
397375,
},
["Ouverture de point d’approvisionnement JcJ – l’Alliance l’emporte"] = {
397377,
440545,
},
["Ouverture de point d’approvisionnement JcJ – la Horde l’emporte"] = {
397378,
440547,
},
["Voile fissuré"] = {
397382,
},
["Voile brisé"] = {
397384,
},
["Plongeon du Dériveur"] = {
397388,
},
["[DNT] Penalty Countdown"] = {
397389,
},
["Tonnerre mortel"] = {
397394,
},
["Œil ténébreux de soigne-vide"] = {
397399,
},
["Gros orteil d’Ossegueule"] = {
397400,
},
["Siluridé merveilleux"] = {
397406,
},
["Spawn FX [DNT]"] = {
397408,
},
["Dead FX [DNT]"] = {
397409,
},
["Ensemble : ornements carotte de voyage"] = {
397413,
},
["Ensemble : ornements carotte de vagabondage"] = {
397414,
},
["[DND] Mount Spawn Check"] = {
397415,
},
["Exit Vehicle [DNT]"] = {
397416,
},
["Khadgar Arrival [DNT]"] = {
397417,
},
["Fall Down [DNT]"] = {
397418,
},
["[DNT] Storm Buff Air Visual"] = {
397422,
},
["[DNT] Storm Buff Earth Visual"] = {
397423,
},
["[DNT] Storm Buff Fire Visual"] = {
397424,
},
["[DNT] Storm Buff Water Visual"] = {
397425,
},
["[DND] Mount Despawn Check"] = {
397426,
},
["Essence de flammes"] = {
397428,
},
["Essence d’eau"] = {
397430,
},
["[DNT] Despawn Gust"] = {
397436,
},
["Post Climbing [DNT]"] = {
397437,
},
["[DNT] Kill Credit: In Primalist Future"] = {
397438,
},
["Contact glacial"] = {
397441,
},
["Manifestation d’air"] = {
397445,
},
["Manifestation d’eau"] = {
397446,
},
["Manifestation de terre"] = {
397447,
},
["Manifestation de feu"] = {
397448,
1231013,
},
["[DNT] Eagle Healing Spell"] = {
397449,
397460,
397461,
397469,
},
["[DNT] Clessington Cast Nova"] = {
397452,
},
["Defias Westfall Force Reaction (DNT)"] = {
397453,
},
["Influence drakefeu"] = {
397454,
398311,
},
["Projection d’acide"] = {
397455,
},
["DEPRECATED"] = {
397456,
},
["(DNT) - Generic - Water Walk - No Visual"] = {
397459,
},
["Rugissement enflammé"] = {
397468,
458675,
},
["[DNT] Summon Fire Lt"] = {
397472,
},
["[DNT] Summon Frost Lt"] = {
397473,
},
["[DNT] Storm Clickable Small"] = {
397484,
},
["[DNT] Wind Buff Aura"] = {
397485,
},
["Entrer dans le donjon Loup-de-givre"] = {
397489,
},
["Annulation des ténèbres de l’île du Crâne-de-Dragon"] = {
397490,
},
["Neutralisation"] = {
397498,
397723,
397891,
397895,
},
["Cogitation de magma"] = {
397507,
},
["Taxi"] = {
397508,
},
["Chaos de magma"] = {
397509,
406868,
408588,
},
["[DNT] Kagni Energy Controller"] = {
397512,
412097,
},
["[DNT] Ride Ignara"] = {
397513,
412201,
412734,
412736,
},
["Immolation désespérée"] = {
397514,
405473,
409359,
},
["Glaceuse haineuse"] = {
397518,
397519,
397520,
397531,
},
["Sérénité malveillante"] = {
397525,
400314,
},
["Channel: Fire Missiles 2. [DNT]"] = {
397529,
},
["Channel: Fire Missiles [DNT]"] = {
397530,
},
["Équipement de base"] = {
397536,
},
["Débris de la grotte"] = {
397537,
400450,
406452,
406522,
407927,
408107,
},
["Égide des éléments"] = {
397538,
397539,
397540,
397541,
},
["Channel: Frost Missiles 2. [DNT]"] = {
397543,
},
["Channel: Frost Missiles [DNT]"] = {
397544,
},
["Limon ancien"] = {
397547,
397548,
397552,
},
["Disabled [T1] [DNT]"] = {
397549,
},
["Disabled [T2] [DNT]"] = {
397550,
},
["Disabled [T3] [DNT]"] = {
397551,
},
["[DNT]Liang Test Spell 2"] = {
397555,
},
["[DNT]Cancel Aura Spell for Basilton"] = {
397561,
},
["[DNT]Kill Order"] = {
397572,
},
["Invocation de soldat"] = {
397584,
397585,
},
["Invocation de voleur"] = {
397586,
397587,
},
["Channel: Frost Orb [DNT]"] = {
397588,
},
["Channel: Flame Thrower [DNT]"] = {
397590,
},
["Channel: Multiple Elements - Fire + Frost Orbs [DNT]"] = {
397594,
},
["Combat Phase [DNT]"] = {
397595,
414527,
463854,
466851,
},
["[DNT] Vexamus Voiceline Aura"] = {
397597,
},
["[DNT] Vancleef's Elixir of Speed"] = {
397606,
},
["Élixir de vitesse de VanCleef"] = {
397607,
},
["[DNT] Good Students' Reward Chest"] = {
397615,
},
["Ossements dérangés"] = {
397616,
397617,
1309983,
},
["Intensité légendaire"] = {
397618,
},
["[DNT] Player Pet Battle Storm Aura"] = {
397699,
},
["[DNT] Scene 08B - Conversation"] = {
397703,
},
["[DNT] Storm Fodder Beaten"] = {
397706,
},
["[DNT] Treant Freeze"] = {
397707,
},
["Transoculaire céleste"] = {
397719,
398838,
398854,
},
["[DNT]Summon Servant"] = {
397724,
},
["Annulation de gardienne Ardenthal"] = {
397731,
398706,
},
["Soutien d’un allié respecté"] = {
397734,
},
["[PH] Leave Tirisfal"] = {
397737,
412542,
},
["[PH] Finish Tirisfal"] = {
397738,
},
["[DNT] Give Kill Credit - TEMP"] = {
397742,
},
["Intensité épique"] = {
397748,
},
["Intensité rare"] = {
397749,
},
["Incense [DNT]"] = {
397751,
},
["Défaite"] = {
397752,
397754,
403669,
407893,
414651,
1245929,
1268879,
1268880,
1289817,
},
["[DNT] Hide Pet Boss"] = {
397756,
},
["[DNT] Storm Recharging Aura"] = {
397757,
},
["[DNT] Wratheye RP Missiles"] = {
397758,
397759,
397763,
},
["[DNT] Kill Credit to Party"] = {
397760,
},
["Manipulateur chargé par la tempête"] = {
397767,
},
["Rocher réverbérant"] = {
397772,
397773,
397774,
},
["Fixate On Laser (DNT)"] = {
397776,
},
["[DNT]Quick Shot"] = {
397778,
397847,
},
["Zone de déferlante"] = {
397784,
397787,
},
["Geyser corrompu"] = {
397788,
397789,
397790,
397791,
397792,
397793,
397800,
},
["[DNT] Tainted Waters"] = {
397794,
},
["Vortex corrompu"] = {
397796,
397797,
397798,
397799,
},
["Cancel [DNT]"] = {
397805,
},
["Fracas d’avalanche"] = {
397806,
397809,
397811,
397813,
397814,
397869,
398256,
398257,
398258,
398260,
398261,
398265,
398682,
398683,
398684,
398685,
398686,
398687,
398688,
398689,
},
["Ordre : agression"] = {
397807,
401347,
401349,
401352,
},
["[DNT] Dragonwhelp Wear Glasses 2"] = {
397808,
},
["Event Pre Start [DNT]"] = {
397816,
},
["[DNT] Hit Flash"] = {
397817,
},
["Contribute: Thumper Part (1) [DNT]"] = {
397818,
},
["Contribute: Dragon Isles Supplies (20) [DNT]"] = {
397819,
},
["Open Window: Explorer- Seismic Survey Site [DNT]"] = {
397820,
},
["Entrer dans la cache"] = {
397822,
},
["Sortir du caveau"] = {
397823,
400692,
},
["Flotteurs surdimensionnés"] = {
397827,
},
["[DNT] Cosmetic Building Effects"] = {
397831,
},
["Implorer Ursoc"] = {
397832,
},
["[DNT] Coalescing Storm"] = {
397833,
},
["Rustpine Cone Visibility Aura [DNT]"] = {
397834,
},
["[DNT] Raging Burst"] = {
397838,
},
["[DNT] Crosswinds"] = {
397842,
397852,
},
["[DNT] Jin'yu 2.0 Player Tester"] = {
397849,
397850,
},
["Travée d’Azur, chapitre 1 terminé"] = {
397851,
1291047,
},
["Essence de forgeacier impressionnante"] = {
397853,
},
["[DNT] Aerial Buffet"] = {
397854,
},
["Essence de forgeacier remarquable"] = {
397855,
},
["Essence de véracier impressionnante"] = {
397856,
},
["Essence de véracier remarquable"] = {
397857,
},
["Pignon autobloquant de Grasmaillon impressionnant"] = {
397858,
},
["Pignon autobloquant de Grasmaillon remarquable"] = {
397859,
},
["Gâchette en vérifer impressionnante"] = {
397860,
},
["Gâchette en vérifer remarquable"] = {
397861,
},
["Essence brunie impressionnante"] = {
397862,
},
["Essence brunie remarquable"] = {
397863,
},
["Essence de trame-sort impressionnante"] = {
397864,
},
["Essence de trame-sort remarquable"] = {
397865,
},
["Cristal d’arme impressionnant"] = {
397866,
},
["Cristal d’arme remarquable"] = {
397867,
},
["[DNT] Zephyr Slam"] = {
397868,
},
["Event Start Conversation [DNT]"] = {
397873,
},
["Cascade glaciale"] = {
397874,
397893,
397896,
397900,
397901,
398211,
398212,
398216,
},
["Mote Conversation [DNT]"] = {
397877,
},
["Onde corrompue"] = {
397878,
},
["[DNT] Storm Boss Cosmetic Channel - Pet - Earth"] = {
397879,
},
["Déluge déferlant"] = {
397880,
397881,
},
["Visuel clé"] = {
397884,
},
["Coup de pied du soleil couchant"] = {
397904,
},
["Clear Disabled (DNT)"] = {
397906,
},
["3 portals convo blocker [DNT]"] = {
397909,
},
["Toucher de déchéance"] = {
397911,
397936,
},
["Brume profanatrice"] = {
397914,
},
["Portal Reactivated convo blocker [DNT]"] = {
397915,
},
["Boss convo blocker [DNT]"] = {
397920,
},
["Frappe de foudre"] = {
397923,
},
["Divinobidules"] = {
398013,
414539,
417726,
},
["Lunettes bizarre-bizarre"] = {
398014,
417727,
},
["VFX - questgiver npc summons portal [DNT]"] = {
398028,
},
["Rustpine Cone Area Trigger Aura [DNT]"] = {
398029,
},
["Rustpine Cone Kill Credit Giver [DNT]"] = {
398030,
},
["Just In Time [DNT]"] = {
398035,
},
["Furbolg wearing Flowers [DNT]"] = {
398043,
},
["Furbolg wearing Glasses [DNT]"] = {
398046,
},
["[PH] Maintain Summons Vehicle Tyr"] = {
398047,
},
["[DNT] - Summon Vehicle Tyr"] = {
398050,
},
["Furbolg wearing Hat [DNT]"] = {
398051,
398053,
},
["Rayon destructeur"] = {
398055,
},
["Talk to player [DNT]"] = {
398056,
},
["Talk to Player [DNT]"] = {
398057,
},
["[PH] Enter Vehicle Tyr - Empty"] = {
398058,
},
["[DNT] Frostwolf Fight Engaged"] = {
398059,
},
["[PH] Exit Vehicle Tyr - Empty"] = {
398060,
},
["[PH] Forced Exit Vehicle Tyr - Empty"] = {
398062,
},
["Amélioration de tempête et de flamme"] = {
398065,
},
["Amélioration de terre et de glace"] = {
398076,
},
["Pouvoir des éléments"] = {
398078,
},
["[DNT] Remove Frostwolf Buffs"] = {
398080,
},
["Source de chaleur éteinte"] = {
398083,
},
["Rolling Out Speed Tier 1 (DNT)"] = {
398087,
},
["Rolling Out Speed Tier 2 (DNT)"] = {
398088,
},
["Rolling Out Speed Tier 3 (DNT)"] = {
398089,
398122,
},
["Source de chaleur – Activée"] = {
398090,
},
["Message d’activation"] = {
398091,
},
["Information"] = {
398108,
},
["[DNT] Test Object"] = {
398114,
},
["Fin du sort"] = {
398119,
},
["Call Aethas [DNT]"] = {
398124,
},
["Trading Post Customer 2 [DNT]"] = {
398125,
},
["Trading Post Customer 3 [DNT]"] = {
398126,
},
["Trading Post Customer 4 [DNT]"] = {
398127,
},
["Trading Post Customer 5 [DNT]"] = {
398128,
},
["Trading Post Customer 1 [DNT]"] = {
398129,
},
["Call Gob Squad [DNT]"] = {
398136,
},
["Call Mankrik [DNT]"] = {
398137,
},
["Call Skeletal Trolls [DNT]"] = {
398138,
},
["Call Gamon [DNT]"] = {
398139,
},
["Monture de médaillon stratifiée – amélioration"] = {
398143,
398144,
411615,
411616,
411617,
412206,
412208,
412280,
412281,
427273,
427274,
427275,
427277,
427278,
427279,
427280,
453986,
453987,
453993,
453994,
453995,
},
["Focalisation sinistre"] = {
398151,
},
["Cri d’angoisse"] = {
398152,
398153,
398154,
},
["Forme de Furbolg crin-d’hiver"] = {
398155,
398157,
398158,
398168,
},
["[DNT] Drakefire Torrent"] = {
398156,
},
["Trace arcanique"] = {
398161,
398171,
398172,
398174,
398177,
1303858,
},
["Instruction de Dionaessa"] = {
398167,
},
["Vagabond"] = {
398170,
},
["[DNT]The Raging Tempest Player Check"] = {
398175,
398176,
},
["Implorer Ursol"] = {
398178,
},
["Call Pascal [DNT]"] = {
398179,
},
["Call Max [DNT]"] = {
398180,
},
["Call Sully [DNT]"] = {
398181,
},
["Call Cleardawn [DNT]"] = {
398182,
},
["Call Flynn [DNT]"] = {
398183,
},
["Tacha"] = {
398184,
398185,
},
["Barrière gelée"] = {
398187,
},
["Granule primordial en éclats"] = {
398188,
},
["[DNT]Cleansing Flames Mead Hall"] = {
398190,
398191,
398192,
},
["La voix du maître"] = {
398193,
},
["Jeb"] = {
398194,
398195,
},
["[DNT] Move sand"] = {
398201,
},
["Teleport arrive visual [DNT]"] = {
398202,
},
["Invisibility aura - cosmetic [DNT]"] = {
398203,
407029,
410893,
448307,
450165,
1256760,
},
["[DNT] Void Hover"] = {
398207,
},
["[DNT] Whelp - Black"] = {
398210,
},
["[DNT] Whelp Energy Power Bar"] = {
398214,
},
["Summon Convo NPC [DNT]"] = {
398215,
398272,
398405,
448295,
470832,
470837,
1282603,
},
["Appel de coursiers du vent"] = {
398217,
},
["[DNT] Whelp Energy Cache"] = {
398218,
},
["[DNT] Whelp Energy Charging"] = {
398219,
},
["[DNT] Fire One Ability One"] = {
398220,
},
["[DNT] Whelp Energy Ground Recharge"] = {
398221,
},
["[DNT] Whelp Daycare - Whelp Racing - Black - Launch (OJF)"] = {
398222,
},
["[DNT] Hellfire Barrage"] = {
398223,
},
["[DNT] Hide Crafting Equipment"] = {
398224,
398242,
},
["Teleport out visual [DNT]"] = {
398226,
},
["[DNT] Discovered"] = {
398227,
398229,
398550,
},
["Coursier du vent de monte"] = {
398230,
},
["Placer le jouet 01 P2"] = {
398231,
},
["Placer le jouet 01 P3"] = {
398232,
},
["[DNT] Hide Gathering Equipment"] = {
398237,
398243,
},
["[DNT] Hide Fishing Equipment"] = {
398239,
398244,
},
["[DNT] Summon Kids' Wind Rider"] = {
398240,
},
["Placer le jouet 03 P1"] = {
398245,
},
["Placer le jouet 02 P1"] = {
398246,
},
["[DNT] Fae Sign R Discovered"] = {
398247,
},
["Placer le jouet 02 P2"] = {
398248,
},
["Placer le jouet 02 P3"] = {
398249,
},
["Défenseur des Crins-d’Hiver"] = {
398250,
398252,
},
["Choc furieux du défenseur des Crins-d’Hiver"] = {
398254,
},
["Artisanat"] = {
398268,
1304125,
},
["[DNT] Remove Inert"] = {
398269,
},
["Se tourner vers le jouet le plus proche"] = {
398270,
},
["Coup du défenseur des Crins-d’Hiver"] = {
398271,
},
["Corde de toile"] = {
398274,
398895,
401024,
434868,
438871,
},
["Suprématie hivernale"] = {
398276,
398317,
398319,
398321,
398546,
398547,
398691,
398692,
398693,
398694,
398695,
399225,
399793,
400744,
},
["[DNT] Travard Channel Silver Scale"] = {
398277,
},
["[DNT] Koranos Channel Silver Scale"] = {
398278,
},
["[DNT] Cancel Wind Rider Aura"] = {
398279,
},
["Foulée-au-vent"] = {
398280,
398283,
},
["Frappe du serpent de jade"] = {
398282,
},
["Furbolg Option 1 [DNT]"] = {
398286,
398904,
},
["Furbolg Option 2 [DNT]"] = {
398287,
398907,
},
["Furbolg Option 3 [DNT]"] = {
398288,
398908,
},
["Furbolg Option 4 [DNT]"] = {
398289,
398910,
},
["[DNT] Ping Yzinia"] = {
398291,
},
["Totem crin-d’hiver"] = {
398292,
398322,
},
["Bénédiction des Crins-d’Hiver"] = {
398293,
410507,
},
["[DNT] Summon Sha"] = {
398297,
},
["[DNT] Sha of Doubt Teleport"] = {
398304,
},
["Furbolg Max Rep RP Event [DNT]"] = {
398305,
},
["[DNT] Drakefire Influence"] = {
398307,
},
["Noble-vent furieux"] = {
398310,
398312,
398313,
},
["Furbolg Language 1st Pass Info Dump [DNT]"] = {
398314,
398315,
398316,
},
["[DNT] Kill Credit + Create Item"] = {
398318,
},
["Fureur des Crins-d’Hiver"] = {
398320,
},
["Devoir du gardien"] = {
398324,
398666,
398668,
398672,
398673,
399785,
400741,
},
["Missiles de tempête de vent"] = {
398325,
},
["[DNT] To Tomb of Tyr"] = {
398330,
},
["Vous plantez une tente d’exploration de l’expédition du Dracaret."] = {
398333,
},
["Explosion de tempête de vent"] = {
398336,
},
["[DNT] Clessington Kill Credit"] = {
398340,
},
["Jet de pièces d’or"] = {
398341,
},
["Pot-de-vin !"] = {
398343,
},
["Focusing Aura [DNT]"] = {
398348,
},
["Tornade enflammée"] = {
398366,
},
["Morsure pétrifiante"] = {
398370,
398373,
},
["Giga impact"] = {
398380,
},
["[DNT] Drakefire Control"] = {
398381,
},
["Coup de totem curatif"] = {
398393,
},
["Charge cornue"] = {
398394,
398553,
},
["Griffes enflammées"] = {
398397,
},
["Griffe sulfureuse"] = {
398398,
398399,
},
["Invocation furieuse"] = {
398400,
398401,
398412,
},
["Ride Wind of the Isles Kill Credit Giver [DNT]"] = {
398402,
},
["Traque furieuse"] = {
398403,
},
["Correction excessive"] = {
398404,
},
["Force furieuse"] = {
398406,
398410,
},
["+10 en dépeçage classique"] = {
398413,
},
["+10 en dépeçage de Cataclysm"] = {
398414,
},
["+10 en dépeçage de Draenor"] = {
398416,
},
["+5 en minage classique"] = {
398424,
},
["+4 en minage de Pandarie"] = {
398426,
},
["+10 en récolte du Norfendre"] = {
398432,
},
["[DNT]Shatter Soul"] = {
398433,
398439,
398442,
},
["+10 en récolte de Draenor"] = {
398434,
},
["+5 en herboristerie classique"] = {
398436,
},
["Sorbet d’eau-de-feu"] = {
398438,
},
["Foulée arcanique"] = {
398446,
431517,
},
["[DNT] Amulet RP Kill Credit"] = {
398454,
},
["Alex and Kal Arrive (DNT)"] = {
398455,
},
["Crachat de cailloux"] = {
398464,
398465,
398467,
412177,
412186,
412187,
412213,
},
["[DNT] Clear Raszageth Auras on Players"] = {
398466,
},
["Lien fracturé"] = {
398468,
398469,
},
["Departing (DNT)"] = {
398472,
},
["Assaut galvanique"] = {
398473,
398474,
398477,
398483,
},
["Porter la lanterne"] = {
398476,
408660,
},
["Rot de soufre"] = {
398479,
398487,
},
["Conditional Emote - Ready [DNT]"] = {
398481,
1216615,
},
["Lancer le jouet 01 P1"] = {
398485,
},
["Présence accablante"] = {
398486,
398511,
398518,
},
["Lancer le jouet 01 P2"] = {
398489,
},
["Lancer le jouet 01 P3"] = {
398490,
},
["Lancer le jouet 02 P1"] = {
398491,
},
["Lancer le jouet 02 P2"] = {
398492,
},
["Lancer le jouet 02 P3"] = {
398493,
},
["Aiguille de magma"] = {
398494,
},
["Aiguille de soufre"] = {
398496,
},
["Aiguille de pierre"] = {
398497,
456851,
1246773,
},
["Croc de lave"] = {
398500,
},
["Croc transperçant"] = {
398501,
449941,
},
["Rusziona est proche"] = {
398502,
},
["Croc sulfurique"] = {
398504,
398505,
},
["[DNT] Aura 1/2"] = {
398506,
},
["[DNT] Summon Rusziona"] = {
398510,
},
["[DNT] Summon Lasztak"] = {
398513,
398514,
},
["Téléportation vers le Nexus"] = {
398516,
},
["Téléportation vers les archives d’Azur"] = {
398517,
399738,
399773,
407248,
407311,
410950,
},
["[DNT] Aura 2/3"] = {
398519,
},
["Poussière animée"] = {
398523,
},
["[DNT] Kill Credit: Bluebill Waddler"] = {
398524,
398525,
},
["[DNT] Aura 3/FIN"] = {
398529,
},
["Magma bouillonnant"] = {
398541,
398542,
398543,
401202,
401203,
401204,
411395,
417924,
417925,
417929,
},
["Aura d’écrabouillage"] = {
398548,
},
["[DNT] Ping Birds G02"] = {
398549,
400547,
},
["Sent Event [DNT]"] = {
398551,
398663,
398664,
},
["[DNT] Ghost Visual"] = {
398552,
},
["Faveur des falaises du Tonnerre"] = {
398555,
},
["[DNT] Conversation 1"] = {
398556,
},
["Cosmetic - Alpha State 1% (SMART)"] = {
398557,
},
["Malveillance conductrice"] = {
398559,
},
["Dummy Aura [DNT]"] = {
398561,
406942,
422267,
433392,
1217889,
1232520,
1232663,
1236304,
1236305,
1307678,
},
["Remove Dummy Aura [DNT]"] = {
398562,
},
["Élémentaire agressif"] = {
398563,
398566,
398571,
398587,
},
["Appareil de l’apocalypse défectueux"] = {
398572,
},
["Lancer l’appareil de l’apocalypse"] = {
398573,
398577,
},
["[DNT] Convo Increment"] = {
398574,
},
["Lancer la quête – aura"] = {
398575,
},
["Porte l’appareil de l’apocalypse"] = {
398576,
},
["Trigger Ambush (DNT)"] = {
398580,
},
["Mauvaise journée"] = {
398585,
},
["Portail vers la forêt du Chant de cristal"] = {
398588,
},
["Écholocalisateur"] = {
398593,
},
["Transporte une tortue"] = {
398597,
},
["Abort Conversation [DNT]"] = {
398600,
399051,
400582,
403725,
406146,
422483,
422497,
423894,
424494,
438289,
452573,
454464,
467500,
468222,
469024,
469158,
474459,
1213651,
1213956,
1216900,
1219107,
1269178,
1269345,
1270107,
1300465,
1300472,
},
["[DNT] Sprout Trees"] = {
398601,
},
["[DNT] Trees Planted"] = {
398602,
},
["Complete Zone 01 Choice (DNT)"] = {
398605,
},
["Kill Credit for Zone Chosen (DNT)"] = {
398606,
398610,
399077,
400338,
403046,
},
["Scorie d’ombreflamme"] = {
398611,
398612,
398613,
398614,
398797,
},
["[DNT] Spirit of Thunder Ridge Eye Visual"] = {
398615,
},
["[DNT] Raszageth Berserk Timer"] = {
398616,
},
["Sortie de stase"] = {
398617,
398619,
398621,
398622,
399716,
399717,
},
["FX Testing - Enchant Visual - Sarah King [DNT]"] = {
398623,
},
["[DNT] Generic Wildlife Trigger"] = {
398624,
},
["[DNT] Generic Wildlife Area Trigger"] = {
398626,
},
["Effarouchement !"] = {
398627,
},
["Canalisation d’air"] = {
398628,
398748,
},
["Mod Phase Shift [DNT]"] = {
398633,
443801,
1302318,
},
["Tir précis explosif"] = {
398634,
1217869,
1217873,
1217929,
},
["[DnT] destroy amulet"] = {
398638,
},
["[DNT] Spawn Onyxia Visual"] = {
398641,
},
["Obtenir un nouveau jouet"] = {
398642,
},
["Création de livre"] = {
398645,
},
["Collecte de chevalière"] = {
398661,
},
["[DND] Frozen Imbued Vision"] = {
398675,
},
["Surin ensanglanté"] = {
398677,
},
["Rescue Research [DNT]"] = {
398680,
},
["Emprise de l’hiver"] = {
398681,
},
["Courant glacé"] = {
398690,
},
["ImmunePC"] = {
398697,
},
["[DNT] Ball Lightning"] = {
398701,
},
["[DNT] Encounter - Despawn unit if the summoner leaves combat (alive)"] = {
398702,
},
["« Pêcher »"] = {
398703,
},
["Armes avides de combat"] = {
398704,
},
["Arme avide de combat"] = {
398705,
},
["Dispositif d’arc"] = {
398714,
398774,
},
["Baliste ancienne"] = {
398717,
398718,
},
["Breuvage régénérateur"] = {
398719,
398720,
},
["[DNT] Client Scene: Ambush SAM"] = {
398723,
},
["[DNT] Placeholder Broadcast: Finale"] = {
398724,
},
["[DNT] Give Kill Credit - Air"] = {
398725,
},
["[DNT] Give Kill Credit - Earth"] = {
398726,
},
["[DNT] Give Kill Credit - Fire"] = {
398727,
},
["[DNT] Give Kill Credit - Water"] = {
398728,
},
["[DNT] Summon Near Spike L"] = {
398731,
},
["[DNT] Summon Near Spike R"] = {
398732,
},
["[DNT] Summon Far Spike L"] = {
398743,
},
["[DNT] Summon Far Spike R"] = {
398744,
},
["si Interaction Jouet 01 P1"] = {
398745,
},
["Honneur de la Garde du Lion"] = {
398746,
},
["Honneur de la Garde du lion"] = {
398747,
},
["[DNT] Spotlight"] = {
398752,
1297888,
1297889,
1297890,
1318364,
1318365,
1318366,
1318445,
1318446,
1318447,
1318566,
1318567,
1318568,
1318579,
1318580,
1318581,
1323051,
1326881,
1326882,
1326883,
},
["Chaîne à pointes G"] = {
398758,
},
["onInteract Toy 01 T2"] = {
398761,
},
["onInteract Toy 01 T3"] = {
398762,
},
["+15 en pêche des îles aux Dragons"] = {
398763,
},
["onInteract Toy 02 T1"] = {
398764,
},
["onInteract Toy 02 T2"] = {
398765,
},
["Chaîne à pointes D"] = {
398766,
},
["onInteract Toy 02 T3"] = {
398767,
},
["Préparation de feu de camp"] = {
398770,
},
["Ping de cible d’inspection"] = {
398775,
},
["Push Actionset [DNT]"] = {
398778,
},
["Dragonspawn Glasses [DNT]"] = {
398781,
},
["Cancel All Drakefire Influence (DNT)"] = {
398783,
},
["Champion des Orcs"] = {
398785,
},
["[DNT] Inside Northshire Abbey"] = {
398802,
},
["Barrière incessante"] = {
398815,
398816,
},
["Visage pictural"] = {
398819,
},
["Boss Is Active [DNT]"] = {
398820,
},
["Boss Is Inactive [DNT]"] = {
398821,
},
["Test de ping de cible d’inspection"] = {
398823,
},
["[DNT] Karranisha Kill Credit"] = {
398824,
},
["[DNT] Raszageth Safe Fall"] = {
398825,
},
["Lancer un canard"] = {
398827,
},
["[DNT] Beast Tracks Visual"] = {
398828,
},
["[DNT] Storm Boss Cosmetic Channel - Pet - Water"] = {
398831,
},
["[DNT] Storm Boss Cosmetic Channel - Pet - Air"] = {
398832,
},
["[DNT] Duck Toss"] = {
398833,
},
["Toys All Over [DNT]"] = {
398835,
},
["[DNT] Storm Boss Cosmetic Channel - Pet - Fire"] = {
398836,
},
["[DNT] Terrified Peon Kill Credit"] = {
398837,
},
["[DNT] Forbidden Reach Level Up Finished - Wrapper"] = {
398839,
},
["Préparer un suprême de canard rôti"] = {
398840,
398841,
},
["Glakis Spawn Viz [DNT]"] = {
398843,
},
["[DNT] Injured Youth Kill Credit"] = {
398844,
},
["[DNT] Ping Rusziona"] = {
398846,
398847,
},
["Triste surprise"] = {
398848,
},
["[DNT] Bag of Cactus Apples Visual"] = {
398850,
},
["Nourriture…"] = {
398851,
},
["[DNT] Beast Tracks Kill Credit"] = {
398853,
},
["[DNT] Send Event <Points> On Removed"] = {
398855,
},
["Axe Acquired [DNT]"] = {
398859,
},
["Seismodor Spawn Viz [DNT]"] = {
398861,
},
["[Debug Raszageth] Affaiblir les prisons des Titans de 1%"] = {
398863,
},
["Invocation d’un proto-drake"] = {
398864,
398865,
399002,
399003,
399011,
399012,
399026,
399027,
},
["Zalethgos est proche"] = {
398866,
},
["[DNT] Summon Zalethgos"] = {
398867,
},
["Nimbulatus Spawn Viz [DNT]"] = {
398869,
},
["Ondin"] = {
398871,
},
["Tremblor"] = {
398873,
},
["[DNT] Push Loot - Water Storm Essence"] = {
398877,
},
["[DNT] Push Loot - Fire Storm Essence"] = {
398878,
},
["[DNT] Push Loot - Air Storm Essence"] = {
398879,
},
["[DNT] Push Loot - Earth Storm Essence"] = {
398880,
},
["Necklace Acquired [DNT]"] = {
398881,
438568,
},
["Annulation d’Invocation d’un proto-drake"] = {
398885,
},
["Dignified Masquerade [DNT]"] = {
398886,
398905,
398913,
},
["[DNT] Start Conditioned Event - Wave 1"] = {
398888,
},
["Headdress Acquired [DNT]"] = {
398889,
},
["[DNT] Start Conditioned Event - Wave 2"] = {
398890,
},
["[DNT] Start Conditioned Event - Wave 3"] = {
398893,
},
["Portail vers les confins Interdits"] = {
398894,
1258181,
},
["[DNT] Dragonwhelp Wear Sunglasses"] = {
398896,
},
["[DNT] Dragonwhelp Wear Glasses 3"] = {
398898,
},
["[DNT] Dragonwhelp Wear Glasses 4"] = {
398899,
},
["Frappe supplémentaire"] = {
398900,
398959,
},
["[DNT] Kill Credit: Try on Glasses"] = {
398903,
},
["Gagner une première pièce"] = {
398906,
},
["Porte des lunettes de soleil en strass"] = {
398909,
},
["Perce-magma"] = {
398912,
398915,
410555,
},
["Peinture sanglante"] = {
398917,
},
["[DNT] Blood Pool Visual"] = {
398918,
},
["Porte des lunettes bleu sombre"] = {
398927,
},
["Porte des lunettes d’enfer"] = {
398928,
},
["[DNT] Timing Aura"] = {
398929,
398935,
},
["Cage éthérée"] = {
398930,
},
["Création arcanique"] = {
398931,
},
["Dés de Sombrelune"] = {
398932,
},
["Hover Disk (DNT)"] = {
398937,
},
["Channel: Arcane to Target [DNT]"] = {
398942,
399016,
399718,
},
["Fureur de Fyrakka"] = {
398943,
409477,
409486,
409498,
409501,
410090,
410091,
410092,
},
["Liquide de corruption aberrant"] = {
398948,
},
["Liquide de refroidissement aberrant"] = {
398949,
},
["Liquide de fonte aberrant"] = {
398950,
},
["Liquide de mélange aberrant"] = {
398951,
},
["Liquide de ventilation aberrant"] = {
398952,
},
["[DNT] Condition Check"] = {
398960,
417299,
430223,
},
["[DNT] Wallclimb"] = {
398964,
406218,
406261,
},
["[DNT] Summon Zhusadormu"] = {
398966,
},
["Zhusadormu est proche"] = {
398967,
},
["[DNT] Vault"] = {
398968,
409234,
},
["Liens des arcanes"] = {
398970,
1255224,
},
["[DNT] Summon Lt. 1"] = {
398971,
},
["[DNT] Summon Lt. 2"] = {
398973,
},
["[DNT] Summon Lt. 3"] = {
398974,
},
["Arcane Erupt Delay (DNT)"] = {
398979,
},
["Barrier (DNT)"] = {
398982,
},
["Perturbation des arcanes"] = {
398983,
398984,
},
["Initiate Spec Traits On Spec Swap [DNT]"] = {
398986,
},
["[DNT] Summon Posidriss"] = {
398992,
},
["Posidriss est proche"] = {
398993,
},
["[DNT] Summon Belastrasza"] = {
398994,
},
["Belastrasza est proche"] = {
398995,
},
["[DNT] Cancel Chomp"] = {
398996,
},
["Cosmetic Aura: Book Creature [DNT]"] = {
398999,
},
["[DNT] Ducky"] = {
399005,
},
["[DNT] Cushion"] = {
399006,
407325,
},
["Téléportation vers l’ossuaire Voilé"] = {
399008,
},
["Mettre à jour les phases et les auras de zone"] = {
399009,
},
["Mettre à jour les phases - délai de 10 s"] = {
399010,
},
["Rituel naga"] = {
399018,
},
["Filet supplémentaire – embouchure de la rivière"] = {
399019,
},
["Filet supplémentaire – Défense-Sinistre"] = {
399020,
},
["Filet supplémentaire – bastion de Tyr"] = {
399021,
},
["Filet supplémentaire – éminence Ardente"] = {
399022,
},
["[DNT] Gathered Propoganda Kill Credit"] = {
399023,
},
["[DNT] Alex Maldra Conversation Kill Credit"] = {
399030,
},
["Ombraise"] = {
399031,
},
["Camp de suffusion : vent cendreux"] = {
399032,
},
["Curry de crabe au lait de coco"] = {
399034,
},
["Steak de talbuk grillé aux épices"] = {
399035,
},
["Saumon de la Furie-du-Sud grillé"] = {
399038,
},
["Festin des ancêtres"] = {
399040,
},
["Boussole perdue"] = {
399041,
},
["Suppression d’aura – Apprentissage de recettes spéciales – Héritage culinaire des Orcs"] = {
399043,
},
["Jouet pour familier – Poisson en caoutchouc – Lancer"] = {
399046,
},
["Jouet pour familier – Baballe – Poisson en caoutchouc"] = {
399048,
},
["Jouet pour familier – Baballe – Déclenchement changement d’action"] = {
399049,
},
["[DNT] Seeking Stormling"] = {
399055,
399056,
},
["Focalisation indomptable"] = {
399057,
},
["In Fishing Hole: Dragonskull Island [DNT]"] = {
399058,
},
["Loc 6 Net 1 Controller Aura [DNT]"] = {
399060,
},
["Fracas de sol"] = {
399065,
},
["Attrape-crabes"] = {
399066,
436972,
436982,
},
["[DNT] Totem Visual"] = {
399070,
},
["Darting Sting Protection (DNT)"] = {
399072,
},
["[DNT] Warm Dragonfruit Pie"] = {
399074,
399075,
},
["[DNT] Lava Orb Visual"] = {
399078,
408449,
},
["Perce-carapace"] = {
399079,
399080,
},
["Charge détoxifiante"] = {
399084,
},
["Trait d’ombrelave"] = {
399086,
},
["[DNT] Catch Fish"] = {
399227,
},
["[DNT] Cosmetic Elemental Binding Water Chain Restraint - Rebel Dragonkin"] = {
399231,
},
["Throw Toy 03 T1"] = {
399232,
},
["Place Toy 03 T2"] = {
399233,
},
["Place Toy 03 T3"] = {
399234,
},
["Throw Toy 03 T2"] = {
399235,
},
["Throw Toy 03 T3"] = {
399236,
},
["onInteract Toy 03 T1"] = {
399237,
},
["onInteract Toy 03 T2"] = {
399238,
},
["onInteract Toy 03 T3"] = {
399239,
},
["Cosmetic Aura: Subdued Book Creature [DNT]"] = {
399243,
},
["[DNT] Get Token"] = {
399244,
399302,
399307,
399313,
},
["[DNT] Summon Lt. 4"] = {
399245,
},
["Place Toy 04 T1"] = {
399246,
},
["Throw Toy 04 T1"] = {
399247,
},
["Place Toy 04 T2"] = {
399248,
},
["Place Toy 04 T3"] = {
399249,
},
["Place Toy 05 T1"] = {
399250,
},
["Place Toy 05 T2"] = {
399251,
},
["Place Toy 05 T3"] = {
399252,
},
["Place Toy 06 T1"] = {
399253,
},
["Place Toy 06 T2"] = {
399254,
},
["Place Toy 06 T3"] = {
399255,
},
["[DNT] Potion Heal Impact"] = {
399256,
},
["Place Toy 07 T1"] = {
399257,
},
["Place Toy 07 T2"] = {
399258,
},
["Place Toy 07 T3"] = {
399259,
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
["[DNT] Summon Lt. 5"] = {
399271,
},
["[DNT] Transition to Feast"] = {
399272,
},
["[DNT] Transition to Feast 2"] = {
399274,
},
["onInteract Toy 04 T1"] = {
399275,
},
["onInteract Toy 04 T2"] = {
399276,
},
["onInteract Toy 04 T3"] = {
399277,
},
["onInteract Toy 05 T1"] = {
399278,
},
["onInteract Toy 05 T2"] = {
399279,
},
["onInteract Toy 05 T3"] = {
399281,
},
["onInteract Toy 06 T1"] = {
399282,
},
["onInteract Toy 06 T2"] = {
399283,
},
["onInteract Toy 06 T3"] = {
399284,
},
["onInteract Toy 07 T1"] = {
399285,
},
["onInteract Toy 07 T2"] = {
399286,
},
["onInteract Toy 07 T3"] = {
399287,
},
["Sillage olfactif 1"] = {
399288,
},
["[DNT] Cleansed Refti"] = {
399290,
},
["[DNT] - Unused Tyr Ability 4"] = {
399293,
},
["Lumière de Tyr"] = {
399294,
},
["Garde-Vérité"] = {
399295,
406385,
406395,
1268904,
},
["[DNT] - Unused Tyr Ability 5"] = {
399296,
},
["Scent Trail 1 area trigger"] = {
399297,
},
["[DNT] Conversation - Saurfang Message - Durak"] = {
399298,
},
["Signal des soigneurs"] = {
399300,
399320,
399784,
404990,
},
["Hotspot Visual 1"] = {
399301,
},
["[DNT] Conversation - Saurfang Message - Thrall"] = {
399303,
},
["[DNT] Conversation - Saurfang Message - Eitrigg"] = {
399305,
},
["[DNT] Get Treasure"] = {
399309,
},
["[DNT] Pick Fight Ping"] = {
399315,
},
["Festin d’honneur"] = {
399316,
},
["[DNT] Remove Guest of Honor & Booterang"] = {
399317,
},
["[DNT] Bronze Dragon Magic Burst"] = {
399318,
},
["Invocation de diablotin sauvage"] = {
399319,
},
["Soigneur dracthyr"] = {
399321,
399789,
},
["Create Mushroom Sample [DNT]"] = {
399323,
},
["Capture Aura [DNT]"] = {
399326,
},
["Puissance du pollen !"] = {
399327,
},
["Pollen Aura [DNT]"] = {
399328,
},
["Cancel Phase [DNT]"] = {
399329,
},
["Complete Zone 02 Choice (DNT)"] = {
399330,
},
["Complete Zone 03 Choice (DNT)"] = {
399331,
},
["Complete Zone 04 Choice (DNT)"] = {
399332,
},
["Complete Zone 05 Choice (DNT)"] = {
399333,
},
["Pollen Ping [DNT]"] = {
399334,
},
["Combo fracassant"] = {
399335,
399336,
399343,
},
["Objet odorant"] = {
399337,
},
["Creuser !"] = {
399339,
},
["Clairvoyance perfide"] = {
399342,
},
["Attraper un escargot au lasso"] = {
399344,
},
["Maintain Summon - Kalecgos [DNT]"] = {
399345,
399350,
399490,
},
["Lasso à escargot"] = {
399347,
},
["[DNT]Summon Slime Object"] = {
399348,
},
["[DNT] To Tyrhold"] = {
399351,
},
["Bisque explosive"] = {
399489,
399499,
},
["Saza Option 1 [DNT]"] = {
399492,
},
["[DNT] Get Keg"] = {
399493,
},
["[DNT] Delete Items"] = {
399495,
},
["[DNT] Complete Clan Tracking Quest"] = {
399498,
},
["Reniflage profond"] = {
399500,
},
["Recalibrage atomique"] = {
399502,
},
["Salve glaciale"] = {
399504,
},
["[DNT] Mid-quest Clan Removal"] = {
399652,
},
["De la peinture partout !"] = {
399654,
},
["Onde de choc physique"] = {
399655,
},
["Salve d’ombrelave"] = {
399656,
},
["Côtelettes de sabot-fourchu charnues"] = {
399657,
},
["Consume Pollen [DNT]"] = {
399659,
},
["[DNT] Cancel Deep Sniff"] = {
399660,
},
["Steak de talbuk grillé"] = {
399661,
},
["Geyser d’ombrelave"] = {
399662,
399663,
399664,
},
["Bee Pollen Accept Aura [DNT]"] = {
399665,
},
["Enchantement défensif"] = {
399666,
},
["Queues d’écrevisses de l’oasis"] = {
399667,
},
["Côtelettes de chimaerok au fromage"] = {
399669,
},
["Pilons de trotteur des plaines"] = {
399670,
},
["Sanglier rôti"] = {
399671,
},
["Planeur de Morqut"] = {
399675,
},
["Nova d’ombrelave"] = {
399678,
},
["Expiration d’Échange d’âme"] = {
399685,
},
["Magma en bouteille"] = {
399687,
399688,
399689,
},
["[DNT]Slime Trail"] = {
399694,
},
["Lancer de nourriture pour poissons"] = {
399695,
399700,
},
["Transformation en Olie"] = {
399696,
399697,
},
["Visage pimpant et pictural"] = {
399705,
},
["[DNT] Conversation - Q0 Accept"] = {
399706,
},
["Harmonie sorcelige"] = {
399707,
},
["Dracamandre imprégnée de foudre"] = {
399708,
},
["Maelström des arcanes"] = {
399719,
},
["Échec du lien élémentaire"] = {
399720,
},
["Bombardement d’azur"] = {
399721,
399722,
399739,
},
["[DNT] Summon Healing Wing"] = {
399727,
399728,
},
["Armure ancestrale du Lion"] = {
399729,
399730,
399731,
399752,
},
["Armure ancestrale de Draenor"] = {
399732,
399734,
399735,
399753,
},
["Timeline Scene  (DNT)"] = {
399733,
399751,
399775,
400046,
403847,
},
["Event if LQ07 Q01/02 Both Accepted [DNT]"] = {
399736,
},
["Téléportation vers les archives"] = {
399740,
1288928,
},
["[DNT] Summon Tank Wing"] = {
399741,
399742,
},
["Invocation d’un cristal transdimensionnel"] = {
399744,
},
["Renforts transdimensionnels"] = {
399746,
399750,
},
["(DNT) Rolie Molie Olie: Override Spells"] = {
399747,
},
["Enter Scenario (DNT)"] = {
399749,
404055,
1239275,
1241231,
1248013,
},
["[DNT] Summon Red Dracthyr"] = {
399754,
399755,
},
["[DNT] Summon Blue Dracthyr"] = {
399756,
},
["[DNT] Summon Blue  Dracthyr"] = {
399757,
},
["Invocation d’Alexstrasza"] = {
399759,
},
["En compagnie d’Alexstrasza"] = {
399760,
},
["Saut d’escargot !"] = {
399761,
},
["Pouvoir retenu"] = {
399763,
},
["Floraison volcanique"] = {
399765,
},
["Get Brew Ingredients Herbs [DNT]"] = {
399766,
},
["Get Brew Ingredients Lichen [DNT]"] = {
399767,
},
["Get Brew Ingredients Meat [DNT]"] = {
399768,
},
["[DNT] Fire Enchant Visual"] = {
399769,
},
["Invocation de flaque d’escargot"] = {
399771,
},
["Invocation de flaque de gelée"] = {
399772,
399776,
},
["Agacement"] = {
399777,
441848,
442034,
457425,
},
["Event if LQ07 Q01/02 Both Completed [DNT]"] = {
399778,
},
["[DNT] Boss Channel Knockback"] = {
399788,
},
["Portal Capture [DNT]"] = {
399934,
401332,
401333,
401334,
401682,
401686,
401694,
},
["Ride Vehicle - Break on Combat"] = {
399939,
},
["[DNT] Ping All Summons"] = {
399945,
},
["Interact Alpha [DNT]"] = {
399946,
},
["Flammes totémiques"] = {
399947,
411632,
},
["Captured Event [DNT]"] = {
399952,
},
["Dummy Despawn Aura [DNT]"] = {
399957,
},
["Dummy Despawn Aura Remove - Seis [DNT]"] = {
399958,
},
["Dummy Despawn Aura Remove - Modor [DNT]"] = {
399959,
},
["flag credits [dnt]"] = {
399964,
},
["Panier à poissons"] = {
399970,
400013,
410942,
},
["[DNT] First Rebel Conversation"] = {
399971,
},
["[DNT] Second Rebel Conversation"] = {
399972,
},
["[DNT] Third Rebel Conversation"] = {
399973,
},
["[DNT] Fourth Rebel Conversation"] = {
399974,
},
["[DNT] Fifth Rebel Conversation"] = {
399975,
},
["[DNT] Vehicle tells Climber to Abandon"] = {
399982,
},
["Rituel de mande-flammes"] = {
399987,
},
["Summon Slime Game Object (DNT)"] = {
399988,
},
["[DNT] Complete Clean-up"] = {
399993,
},
["Flamme énergisante"] = {
400006,
},
["Étourdissement par poisson"] = {
400007,
},
["Ursol's Wisdom [DNT]"] = {
400008,
},
["Creuser plus vite"] = {
400020,
},
["Creuser plus profond"] = {
400025,
411041,
},
["Médaillon du combattant écarlate"] = {
400026,
},
["Insigne d’empressement du combattant écarlate"] = {
400027,
},
["Emblème du combattant écarlate"] = {
400028,
},
["Senegos Goodbye (DNT)"] = {
400047,
},
["Dégustation d’hivermel"] = {
400049,
},
["Bee Aggro Ping [DNT]"] = {
400051,
439529,
},
["Déflagration dissonante"] = {
400052,
},
["Voile d’orgueil"] = {
400053,
},
["Célérité cosmique"] = {
400059,
},
["Collecte de plume"] = {
400061,
},
["Poudre cristalline"] = {
400063,
},
["Channel: Arcane to Target AoE [DNT]"] = {
400064,
},
["Poussière de somnolence"] = {
400066,
},
["[DNT] Skull Cosmetic Aura"] = {
400072,
},
["Lames dévastatrices"] = {
400073,
400206,
},
["[DNT] Ping Whelp"] = {
400074,
},
["[DNT] Kill Credit: Habitat pieces"] = {
400075,
400309,
},
["[DNT] Hozen Pirate Cosmetic Aura"] = {
400076,
},
["Issue diplomatique"] = {
400087,
},
["(DNT) Rolie Molie Olie: Cancel Everything"] = {
400088,
},
["Leçons de Shaohao"] = {
400089,
},
["Leçon de doute"] = {
400097,
},
["Zone de remplissage Sillage olfactif 1"] = {
400098,
},
["Leçon de désespoir"] = {
400100,
400116,
400117,
},
["Leçon de peur"] = {
400103,
},
["Leçon de colère"] = {
400106,
400145,
400146,
},
["Succès diplomatique : la paix est possible"] = {
400107,
},
["Échec diplomatique : combattre jusqu’à la fin"] = {
400108,
},
["[DNT] Emote - Meditate Mists"] = {
400109,
},
["Pour les sans ailes"] = {
400110,
},
["Teleport to Theramore and kill credit [DNT]"] = {
400114,
},
["Discussion diplomatique"] = {
400115,
},
["Fureur des escargots !"] = {
400121,
},
["10.0.5 - Generic - Storm - Weapon Enchant - High"] = {
400122,
},
["[DNT] Silverpine"] = {
400123,
},
["Promenade en forêt"] = {
400126,
400129,
},
["Souffle des arcanes"] = {
400127,
406345,
1237936,
1237937,
1240884,
},
["Déposer Myrrit"] = {
400130,
},
["Renifler"] = {
400131,
},
["S’enfouir"] = {
400132,
408488,
409293,
409304,
411370,
430018,
432976,
438881,
438888,
441618,
441625,
441631,
445995,
446000,
446006,
450670,
450671,
450672,
451160,
456174,
460351,
472853,
473527,
1217739,
1217808,
1217810,
1217816,
1224086,
1224089,
1224090,
1224094,
1224300,
1224302,
1224389,
1224390,
1224391,
1224392,
1251138,
1251795,
1298777,
},
["Porter Myrrit"] = {
400133,
},
["Déchiqueteur ailé"] = {
400135,
400138,
400144,
400159,
400161,
},
["[DNT] Storm Clickable Medium - Water"] = {
400136,
},
["Ami flairan"] = {
400137,
},
["[DNT] Cleanup Action: Despawn Clones"] = {
400147,
},
["[DNT] Storm Clickable Medium - Fire"] = {
400148,
},
["[DNT] Storm Clickable Medium - Earth"] = {
400149,
},
["[DNT] Storm Clickable Medium - Air"] = {
400150,
},
["Teleport - return to quest start [DNT]"] = {
400152,
},
["[DNT] Dig - Activate Objects"] = {
400156,
},
["Collecte sauvage"] = {
400157,
400162,
400164,
400172,
400173,
400230,
400234,
400436,
400940,
400942,
400945,
},
["Trait d’époque"] = {
400165,
1254720,
1254721,
},
["Give Rep [DNT]"] = {
400166,
},
["[DNT] Summon Treasure Chest (LQM)"] = {
400168,
},
["[DNT] Collect Debris Kill Credit"] = {
400175,
},
["[DNT] Place Niffen"] = {
400176,
},
["Orbe de magma instable"] = {
400177,
400179,
400186,
400245,
400246,
400247,
},
["Volée corrodante"] = {
400180,
413606,
413607,
},
["[DNT] Follow - Summon"] = {
400182,
},
["Balade avec Rupert"] = {
400189,
400302,
},
["[DNT] Push Keys"] = {
400195,
},
["Chimère de peur"] = {
400196,
},
["[DNT] Drop Totem"] = {
400199,
},
["Coup de grâce fulgurant"] = {
400205,
},
["Ursoc's Strength [DNT]"] = {
400217,
},
["Épines de fer"] = {
400222,
400223,
},
["Any Artifact Collected [DNT]"] = {
400229,
},
["[DNT] Elemental Full of Snakes"] = {
400231,
},
["Create Orb Artifact [DNT]"] = {
400235,
},
["[DNT] Ebyssian Guardian"] = {
400236,
400238,
400503,
400504,
400780,
400782,
400907,
400910,
400988,
400989,
401036,
401037,
401062,
401063,
},
["Create Titan Artifact [DNT]"] = {
400237,
},
["Nouvelle balade avec Rupert"] = {
400242,
401251,
409023,
409079,
409080,
409081,
},
["ClearAllDebuffs"] = {
400259,
},
["Poudre de neutralisation draconique"] = {
400270,
400336,
},
["Nuit sans lune"] = {
400278,
400360,
},
["Armure de scorie"] = {
400279,
414815,
414816,
},
["[DNT] Release Snake Missile"] = {
400281,
},
["[DNT] Summon Relocated Watersnakes"] = {
400282,
},
["Douleur consumée"] = {
400283,
400284,
400286,
},
["Frost Channel with small blue fireballs [DNT]"] = {
400285,
},
["Sagesse infinie d’Instructauren"] = {
400287,
},
["Ramasser un serpent d’eau"] = {
400293,
},
["[DNT] Collect Watersnake"] = {
400294,
},
["Mod Speed Flight Bonus - Increase [DNT]"] = {
400297,
},
["A Room without a View [DNT]"] = {
400298,
},
["[DNT] Alexstrasza and Belaphon Conversation Credit"] = {
400299,
},
["Sternumerang"] = {
400300,
400348,
400349,
400350,
400354,
403173,
403174,
403175,
403176,
403177,
403178,
},
["Arrivée de la balade avec Rupert"] = {
400304,
},
["Langue furbolg"] = {
400307,
},
["Vision du tueur de Dragon"] = {
400308,
408167,
408173,
},
["RP Party Timeline Scene [DNT]"] = {
400311,
417311,
},
["Diapason en cristal"] = {
400312,
400812,
},
["Bourse d’épices pétillantes"] = {
400319,
400807,
},
["Caillou sismique amplifié"] = {
400323,
},
["Crabe coassant insaisissable"] = {
400325,
},
["Marque-page de cristal luminescent"] = {
400327,
400809,
},
["Pièce en cuir renforcé intacte"] = {
400328,
400814,
},
["Breuvage orc"] = {
400329,
},
["Avalanche éveillée"] = {
400330,
400333,
400342,
},
["Pièges à clous"] = {
400334,
400335,
400344,
},
["[DNT] Djaradin Elder Energy Controller"] = {
400341,
},
["10.1 Ch.2 - Kill Credit Conversation - opening conversation"] = {
400343,
},
["Ouvrir l’arbre des traits"] = {
400345,
400346,
400365,
400366,
},
["Créer une configuration de traits"] = {
400347,
413203,
413218,
467301,
1213236,
1224708,
1248638,
1248719,
1248722,
1298481,
},
["Graines de morteflore inertes"] = {
400351,
},
["Teleport to Winterspring and kill credit [DNT]"] = {
400352,
},
["Rune dissipante des arcanes"] = {
400353,
400811,
},
["Appel de molosse ardent"] = {
400356,
432691,
},
["Trident cérémoniel antique"] = {
400357,
400808,
},
["Heurt osseux"] = {
400358,
400362,
400371,
},
["Boîte vocale gnome"] = {
400359,
400810,
},
["Disparition des tourmentins"] = {
400361,
},
["Anneau de force unifiée"] = {
400364,
},
["Boule de neige Test"] = {
400369,
},
["Protection de la pierre"] = {
400372,
400373,
400374,
400375,
400376,
400378,
400443,
},
["Rations réparties chronologiquement"] = {
400379,
},
["Protection des tempêtes"] = {
400380,
},
["Déplaceur positionnel"] = {
400383,
400384,
400419,
400425,
400434,
},
["Os d’animal tranchant"] = {
400388,
},
["[DNT] Raszageth - Corpse Transfer to Earth Platform"] = {
400389,
},
["[DNT] Elemental Release Snakes"] = {
400390,
},
["Cerf-volant de Morqut traditionnel"] = {
400391,
400815,
},
["Rempart de Voraxian"] = {
400396,
},
["Desceller le parchemin"] = {
400399,
400401,
400402,
400403,
},
["[DNT] Shaw Vanessa Stay awhile"] = {
400404,
},
["[DNT] Chat Bubble"] = {
400406,
435993,
435995,
443188,
470449,
1225777,
},
["[DNT] Ping Vanessa"] = {
400408,
},
["[DNT] Shaw Vanessa Stay awhile START PING"] = {
400410,
400412,
400415,
},
["[DNT] Surigosa - Visage Transform"] = {
400414,
},
["Œil attentif de Voraxian"] = {
400416,
400423,
405024,
},
["[DNT] Wallclimb VFX"] = {
400418,
},
["[DNT] Growth Area"] = {
400421,
},
["Croissance spirituelle"] = {
400422,
},
["Transfert positionnel"] = {
400424,
408285,
},
["Rayon infernal"] = {
400430,
400431,
400432,
402547,
404813,
},
["Course draconique"] = {
400433,
},
["Wild Scavenging Aura [DNT]"] = {
400437,
},
["Eaux déchaînées"] = {
400438,
443508,
},
["Collecte humide"] = {
400440,
400444,
400446,
406187,
406189,
406191,
406193,
406195,
406197,
406199,
},
["Chaud bouillant"] = {
400441,
},
["Collecte ardente"] = {
400442,
400445,
400447,
406188,
406190,
406192,
406194,
406196,
406198,
406200,
},
["Portail expérimental"] = {
400448,
400451,
},
["[DNT] Call Climbers Center"] = {
400452,
409325,
},
["Véhicule à boules de neige Test"] = {
400457,
400458,
},
["Furie titanesque"] = {
400462,
},
["Arrêter de regarder"] = {
400464,
},
["Enchantement de ceinture à objets : amplificateur d’espace"] = {
400465,
},
["Bombe de soupe épicée"] = {
400466,
400467,
},
["Invocation de Durak"] = {
400469,
400470,
},
["[DNT] Out of Bounds"] = {
400471,
1279405,
1280120,
1282447,
1286574,
},
["Rechargement tactique"] = {
400472,
473522,
1301406,
},
["Lava Visual"] = {
400476,
},
["Elemental Empowerment [DNT]"] = {
400479,
},
["Enchaînement brise-pierre"] = {
400481,
400482,
},
["[NYI] Start With Gold"] = {
400485,
},
["Fournaise en fusion"] = {
400486,
400487,
400488,
400490,
462950,
462969,
462971,
463143,
469813,
},
["Planter des bannières"] = {
400489,
400491,
407453,
},
["Hurlement du tueur de Dragons"] = {
400492,
},
["Utilisation de planeur"] = {
400494,
400496,
},
["[DNT] Ride Taxi Drake"] = {
400495,
},
["[DNT] Sabellian Guardian"] = {
400505,
400506,
400779,
400781,
400909,
400912,
401038,
401040,
},
["[DNT] Windburst Missiles"] = {
400507,
400508,
400509,
400510,
},
["Wither Will"] = {
400511,
},
["Chaleur insoutenable"] = {
400512,
400514,
},
["Maintain Summon - Sindragosa [DNT]"] = {
400520,
400521,
400522,
},
["Foulée des grands vents"] = {
400523,
},
["Annuler la carte"] = {
400526,
400527,
},
["En tête des éliminations"] = {
400530,
},
["Flux forestier"] = {
400531,
470581,
},
["[DNT] Ping Birds G03"] = {
400532,
400548,
},
["Synthèse sauvage"] = {
400533,
400534,
422381,
},
["[DNT] Cutscene"] = {
400535,
467533,
467535,
},
["[DNT] Play Movie"] = {
400536,
427377,
1243091,
},
["Potion purifiante"] = {
400537,
400538,
},
["[DNT] Ping Birds G01"] = {
400546,
427902,
},
["Armure de drake"] = {
400549,
},
["Notes d’expédition de la Flamme fracturée"] = {
400550,
},
["Summon Vile Spirits Visual Periodic [DNT]"] = {
400556,
},
["Feindre la mort permanent (petite flaque de sang, pas d’animation)"] = {
400557,
},
["Spéléo !"] = {
400561,
401153,
401154,
401155,
401409,
401410,
401411,
401412,
401414,
},
["Repérage"] = {
400562,
},
["Eon Dummy [DNT]"] = {
400564,
},
["Retour spéléo !"] = {
400565,
},
["Auto-ralentissement différé"] = {
400566,
410982,
},
["Source de chaleur"] = {
400568,
},
["Event Trigger [DNT]"] = {
400570,
},
["Incense Burner Interacted [DNT]"] = {
400581,
},
["Invocation effrénée"] = {
400583,
400584,
400607,
400611,
400612,
},
["Ritual VFX [DNT]"] = {
400590,
},
["[DNT] Elemental Summons in Area Trigger"] = {
400591,
},
["[DNT] Sawing"] = {
400595,
},
["[DNT] Map Marker"] = {
400596,
},
["Annihilation infinie"] = {
400597,
401463,
401482,
},
["[DNT] Teleport Race 001"] = {
400599,
},
["[DNT] Teleport Race 002"] = {
400600,
},
["[DNT] Teleport Race 003"] = {
400601,
},
["[DNT] Teleport Race 004"] = {
400602,
},
["[DNT] Teleport Race 005"] = {
400604,
},
["Dragonwhelp Carry Cheese [DNT]"] = {
400617,
},
["[DNT]Room Center Area Trigger"] = {
400627,
},
["[DNT]Room Conduit 1 Area Trigger"] = {
400628,
},
["Esprit du Buffle"] = {
400629,
},
["Domination des mers"] = {
400631,
400633,
400664,
400793,
},
["Entrer dans l’Excavation"] = {
400637,
},
["Quitter l’Excavation"] = {
400638,
},
["Terminer l’Excavation"] = {
400639,
},
["Frappe diviseuse"] = {
400641,
408239,
408242,
},
["Siphon de pierre de vœu"] = {
400642,
402070,
408768,
408782,
410245,
},
["[DNT] Get Ingredients"] = {
400648,
},
["Etincelle de Tyr"] = {
400649,
400679,
400680,
400681,
400683,
},
["Spawn In Visual [DNT]"] = {
400652,
},
["Grant 375 Artisan's Consortium Rep (DNT)"] = {
400654,
},
["Grant 125 Artisan's Consortium Rep (DNT)"] = {
400658,
},
["Grant 250 Artisan's Consortium Rep (DNT)"] = {
400660,
},
["Grant 500 Artisan's Consortium Rep (DNT)"] = {
400661,
},
["Lancer du tourmenteur"] = {
400662,
400663,
},
["Vol à dos de Dragon"] = {
400666,
},
["Création de spallières"] = {
400673,
421765,
1270705,
},
["Entrer dans le caveau"] = {
400675,
400689,
},
["[DNT] Tied"] = {
400677,
},
["Pluie de dévastation"] = {
400685,
400687,
400688,
458780,
458781,
458782,
458784,
458785,
},
["[DNT]Missing Incense Ghost Aura"] = {
400694,
},
["Poisson-globe épicé"] = {
400695,
400701,
400703,
},
["Ombreflamme imprégnée."] = {
400697,
400753,
},
["Poudre d’embellissement multifonction d’Eskrokar"] = {
400698,
463429,
},
["[DNT] VanCleef's Elixir of Speed"] = {
400699,
},
["Près de Shaw dans la marche de l’Ouest"] = {
400702,
},
["[DNT] Storm's Fury Event Completion"] = {
400704,
},
["[DNT] Grab Heat Source"] = {
400705,
},
["[DNT] Mark of Wind"] = {
400706,
},
["[DNT] Mark of Lightning"] = {
400707,
},
["Sillage de magma"] = {
400712,
400713,
400714,
},
["Nuage de neige"] = {
400716,
},
["Besoin IA : attaquer cible alliée"] = {
400717,
},
["(DNT) Teleport to Zaralek Cavern"] = {
400718,
},
["(DNT) Falling"] = {
400720,
},
["Armes de l’écaille"] = {
400722,
},
["Déchiqueteur lance-roquettes 9001"] = {
400733,
},
["[DNT] Fire Orb + Rocks Spinning"] = {
400738,
},
["Escargots au lasso"] = {
400739,
},
["[DNT]Cancel Snail Lasso Override Aura"] = {
400740,
},
["[DNT] WQ Suppression"] = {
400742,
},
["Bricolage soigné"] = {
400743,
},
["[DNT] Begin Blubberwall's Charge!"] = {
400749,
400754,
},
["[DNT] In Imbu"] = {
400750,
},
["[DNT] Refresh Antidote"] = {
400755,
},
["Tempête de bottes"] = {
400757,
404851,
404890,
404891,
404892,
404894,
},
["Récupérer le botterang"] = {
400759,
},
["[DNT] Send Blue Crystal"] = {
400760,
},
["KCtP: Skip Funeral [DNT]"] = {
400765,
},
["KCtP: Lighting Pyre 1 [DNT]"] = {
400766,
},
["KCtP: Speak to Baine [DNT]"] = {
400767,
},
["Richesses animées"] = {
400770,
400771,
400772,
},
["Serment éternel"] = {
400773,
},
["[DNT]Room Conduit 2 Area Trigger"] = {
400774,
},
["[DNT]Room Conduit 3 Area Trigger"] = {
400775,
},
["[DNT]Room Conduit 4 Area Trigger"] = {
400776,
},
["Précision artérielle"] = {
400783,
},
["Keep Funeral Active [DNT]"] = {
400784,
1281585,
},
["Aberrus Entrance RP Conversation Scene 1"] = {
400785,
},
["[DNT] Spawn Spirits Event"] = {
400786,
400787,
},
["Corruption d’obsidienne"] = {
400790,
},
["[DNT] Conversation - Ancestor Spirits"] = {
400791,
},
["Esprits en visite"] = {
400792,
},
["Incantation IA : Kalecgos ouvre un portail"] = {
400794,
},
["Golem de pierre inachevé"] = {
400797,
400798,
400799,
},
["Portail vers la grotte de Zaralek"] = {
400802,
411122,
},
["Foulée inexorable"] = {
400804,
},
["Friction temporelle"] = {
400813,
},
["Funeral Pyre Fire VFX [DNT]"] = {
400817,
},
["Perturbation entropique"] = {
400818,
400819,
400824,
},
["[DNT] Summon Toxic Watersnakes"] = {
400821,
},
["Forme draconique de Voraxian"] = {
400825,
},
["Lancer de noyaux"] = {
400826,
400827,
},
["KCtP: Lighting Pyre 2 [DNT]"] = {
400830,
},
["[DNT] Totem Activated"] = {
400831,
},
["Cosmétique – Lancer"] = {
400832,
},
["KCtP: Lighting Pyre 3 [DNT]"] = {
400833,
},
["KCtP: Lighting Pyre 4 [DNT]"] = {
400834,
},
["[DNT] Emberthal Scouts Kill Credit"] = {
400837,
},
["Imprégnation de peste"] = {
400838,
404734,
},
["Arme de flambée"] = {
400842,
400843,
400844,
400845,
400846,
},
["Lave tourbillonnante"] = {
400848,
400858,
400859,
400860,
428388,
},
["Rayon de mande-flammes"] = {
400850,
},
["Full [DNT]"] = {
400851,
},
["Évacuation d’énergie"] = {
400852,
400853,
},
["Aider Ébyssian"] = {
400855,
400856,
400861,
},
["Bunny Cosmetic [DNT]"] = {
400862,
},
["Ebyssian Visual [DNT]"] = {
400863,
},
["Quêtes secondaires"] = {
400865,
},
["Gros éternuement"] = {
400866,
400939,
400944,
400952,
},
["[NYI] Rerroller"] = {
400867,
},
["Maîtrise des gadgets"] = {
400868,
},
["[NYI] Resurrection Health Increase"] = {
400870,
},
["[DNT] Near Pringly"] = {
400871,
},
["Relâcher les serpents d’eau"] = {
400872,
400873,
},
["[NYI] Potion Cooldown Reduction"] = {
400874,
},
["Égide azur"] = {
400875,
},
["Morsure fracturante"] = {
400877,
},
["[NYI] Offensive Spell Slot"] = {
400880,
},
["[NYI] Utility Spell Slot"] = {
400881,
},
["Ombrelave bouillonnante"] = {
400882,
400884,
400886,
},
["Agression enflammée"] = {
400883,
400936,
},
["[DNT] Living Bomb"] = {
400888,
},
["Totems de longue-voyance"] = {
400890,
},
["Bulle d’élévation"] = {
400895,
},
["Soulèvement des marées"] = {
400896,
400906,
},
["Bulles flottantes"] = {
400898,
},
["Bulle tenace"] = {
400900,
447024,
},
["[DNT] Whelp Race Clean Up"] = {
400904,
},
["Écume suffocante"] = {
400908,
400946,
400947,
},
["Je vous aurai !"] = {
400911,
400914,
},
["Montre en argent"] = {
400913,
},
["Potion d’invisibilité empruntée"] = {
400915,
},
["[DNT] Return To Daycare"] = {
400917,
},
["Clairvoyance providentielle"] = {
400919,
},
["Chevalière de chasseur de trésors"] = {
400923,
},
["Gladiateur assoiffé de sang"] = {
400924,
},
["Esprit mécanique"] = {
400925,
},
["Amélioration d’arsenal"] = {
400927,
},
["Lunettes de soleil cool"] = {
400930,
404137,
},
["Siphonnage de radiations"] = {
400937,
},
["Death Message [DNT]"] = {
400949,
},
["Grappin zaqali du chaos"] = {
400955,
},
["Grappin empaleur"] = {
400956,
406558,
},
["Impact furieux"] = {
400959,
},
["Brûlure instable"] = {
400960,
400964,
},
["Plaque d’effroi fortifiée"] = {
400962,
},
["[DNT] Titan Radiation"] = {
400967,
},
["Frappes sulfuriques"] = {
400971,
},
["Fureur de l’air"] = {
400972,
},
["Attack [DNT]"] = {
400973,
400983,
406769,
409172,
409189,
},
["Agonie de la fournaise"] = {
400974,
},
["Bête lunaire resplendissante"] = {
400976,
},
["Knockdown [DNT]"] = {
400981,
},
["Détruire le bâton"] = {
400984,
},
["Énergie siphonnée"] = {
400985,
},
["Plaque d’acier infernal"] = {
400986,
411919,
411920,
411922,
},
["Invocation de projection élémentaire"] = {
400987,
},
["Traînée éruptive"] = {
400991,
400992,
400993,
},
["Quitter la course"] = {
400997,
},
["Spear [DNT]"] = {
400998,
},
["[DNT] Whelp Race Complete"] = {
401000,
},
["Récupération de chevalière à corne"] = {
401002,
401021,
401064,
401066,
},
["Secret corrompu"] = {
401003,
},
["[DNT] Whelp Race Fireworks"] = {
401008,
},
["[DNT] World - Generic Camera Pan - With UI"] = {
401009,
},
["[DNT] Elemental Projection Visual Effects"] = {
401011,
},
["Vague 3"] = {
401016,
},
["Sous tension"] = {
401019,
},
["Frappe calamiteuse"] = {
401022,
401998,
406222,
410848,
412277,
},
["Changing Anims [DNT]"] = {
401023,
},
["Liens renoués"] = {
401026,
401027,
},
["Justice de Baine"] = {
401029,
413972,
},
["Help [DNT]"] = {
401031,
},
["Déluge de tirs"] = {
401033,
1277571,
},
["Ensemble : armure de tourbillon de poussière"] = {
401039,
},
["Ensemble : tenue de combat cyclonique"] = {
401041,
},
["Ensemble : tenue de parade d’explosion nuageuse"] = {
401042,
},
["Récupération miraculeuse"] = {
401043,
440674,
459151,
},
["Ensemble : armure tempête de feu"] = {
401044,
},
["Célébration !"] = {
401050,
},
["Fire Stalker Visual - Small [DNT]"] = {
401052,
414769,
},
["Teleport to Questgiver [DNT]"] = {
401053,
},
["Fire Stalker Visual - Medium [DNT]"] = {
401054,
414772,
},
["Fire Stalker Visual - Large [DNT]"] = {
401055,
},
["[DNT] Minor Energy Visual"] = {
401056,
},
["[DNT] Major Energy Visual"] = {
401057,
},
["Energie mineure"] = {
401058,
},
["Energie majeure"] = {
401059,
},
["Œil d’éclaireur"] = {
401060,
},
["Pugiliste"] = {
401061,
},
["Ping Guardian [DNT]"] = {
401070,
},
["Ebyssian Mana [DNT]"] = {
401073,
},
["Robot d’alarme de proximité 3000"] = {
401075,
},
["Cancel Guardian [DNT]"] = {
401076,
1214071,
},
["Gardienne de l’eau"] = {
401081,
401082,
401083,
},
["Invocation de lapin - rayon sentinelle"] = {
401086,
405427,
},
["Détection !"] = {
401087,
1243857,
1277033,
},
["Sentinelle des arcanes"] = {
401088,
},
["Égide réflectrice des arcanes"] = {
401090,
401091,
},
["Dissolvant à pierre"] = {
401093,
401094,
401196,
},
["Vortex d’ombreflamme"] = {
401096,
401098,
},
["Chuchotements sinistres"] = {
401097,
402747,
402750,
402762,
402763,
402765,
403585,
403588,
410827,
},
["Surcharge de tempête"] = {
401100,
443772,
443796,
443834,
463351,
1249380,
1289078,
1316422,
1316423,
},
["Crachat d’ombrelave"] = {
401105,
401106,
401107,
401109,
},
["Assaut de phénix"] = {
401108,
405876,
407681,
},
["[DNT] Kat Test Spell"] = {
401111,
444444,
},
["[DNT] Progress Selector"] = {
401114,
401221,
},
["[DNT] Summon Murlocs"] = {
401115,
},
["Kill Credit: Major Pylon"] = {
401117,
},
["Invocation de Gliss"] = {
401118,
1275699,
},
["Lance embrasée"] = {
401119,
401400,
401401,
401407,
401452,
405686,
405835,
405849,
409749,
427290,
427294,
427318,
427321,
},
["[DNT] Snail Mount Speed 1"] = {
401120,
1279235,
},
["[DNT] Summon Enemies Objective 2"] = {
401121,
},
["Tempête de lames sauvage"] = {
401123,
401336,
401337,
},
["Exécution zélée"] = {
401124,
404271,
404277,
404301,
408659,
},
["Bêtes corrompues"] = {
401125,
409161,
},
["Trahison sauvage"] = {
401126,
},
["Cri désespéré"] = {
401127,
404520,
404565,
1290984,
},
["Poigne sauvage"] = {
401128,
},
["Totem d’élémentaire des ombres"] = {
401129,
402814,
409149,
},
["Esprit, Eau et Putréfaction"] = {
401132,
404788,
404801,
404808,
404809,
404814,
404827,
409121,
},
["Forme sauvage"] = {
401133,
405171,
},
["Danse du chaos"] = {
401134,
405284,
405285,
},
["Souffle sauvage"] = {
401135,
404402,
404428,
404429,
404430,
},
["Glace ancestrale"] = {
401136,
},
["[DNT] Snail Mount Speed 2"] = {
401137,
1279237,
},
["[DNT] Snail Mount Speed 3"] = {
401138,
1279238,
},
["[DNT] Snail Mount Speed 4"] = {
401139,
1279239,
},
["[DNT] Summon Snakes"] = {
401141,
},
["Portail actif"] = {
401144,
},
["Rester un instant et entamer la conversation"] = {
401146,
},
["Terre ignifuge"] = {
401147,
401156,
401160,
401175,
403289,
406861,
},
["[DNT] - Summon Big Fish"] = {
401151,
},
["Drakônide de bronze – Main gauche"] = {
401157,
},
["Invocation de matrice des Titans"] = {
401158,
},
["[DNT] Snail Yeah"] = {
401159,
},
["Barrage de venin"] = {
401161,
401162,
401163,
1273011,
1316807,
1316808,
},
["Squammandant Sarkareth"] = {
401164,
},
["Des visages familiers"] = {
401172,
405279,
407504,
419340,
419364,
},
["[DNT] Elemental Snakes Check"] = {
401174,
},
["Lumière bleue"] = {
401177,
1282436,
},
["Marque du Vide"] = {
401179,
401180,
1280015,
1280016,
1280023,
1280024,
1282399,
},
["Cœur fondu de Rashok"] = {
401183,
402314,
426908,
},
["Radiance fondue"] = {
401186,
409898,
},
["Cancel Quaking on Self"] = {
401188,
},
["Évènement de Fyrakka – plaines d’Ohn’ahra"] = {
401189,
401225,
},
["Gardien du Vide"] = {
401190,
},
["Vortex ragevent"] = {
401191,
401194,
},
["[DNT] Whelp Daycare - Whelp Racing - Launch Boost - Black"] = {
401195,
},
["Distributeur de bombes de feu draconique"] = {
401201,
401208,
408667,
408671,
408675,
408682,
408694,
},
["Carapace d’épines"] = {
401209,
},
["Despawn Summoned Vehicle and Cancel Auras [DNT]"] = {
401210,
},
["Reflet de cristal"] = {
401211,
401212,
},
["Vide interstellaire"] = {
401215,
405833,
410667,
},
["Encens revigorant"] = {
401216,
},
["Ferraille aberrante"] = {
401220,
},
["Tromblon trop complexe"] = {
401222,
},
["[DNT] Objective 1"] = {
401224,
},
["Flammes aberrantes"] = {
401228,
},
["Colère de Fyrakka"] = {
401229,
401234,
403034,
405227,
405231,
},
["Agilité aberrante"] = {
401230,
},
["[DNT] Cameo Event Credit"] = {
401231,
},
["Distribot-o-matic"] = {
401235,
},
["Sceau frémissant"] = {
401238,
},
["Sceau de colère sans-visage"] = {
401239,
},
["Limon doré"] = {
401240,
},
["Frappe de la fournaise"] = {
401241,
},
["Corruption palpitante"] = {
401245,
401250,
},
["pas sûr"] = {
401247,
},
["Coup titanesque"] = {
401248,
410240,
417339,
},
["Conversation: Ch05 Q02 Start [DNT]"] = {
401252,
},
["Bannière de tonnerre des Aspects"] = {
401253,
401262,
},
["Colère frémissante"] = {
401257,
},
["Casse-tête lourd"] = {
401258,
408873,
},
["Halte rocheuse"] = {
401260,
},
["Volonté terrestre"] = {
401261,
},
["Formule expérimentale"] = {
401265,
},
["Apparition d’éclair"] = {
401266,
},
["Invocation corrompue"] = {
401268,
409160,
},
["Ebyssian Transform: Visage to Dragon [DNT]"] = {
401269,
401276,
411274,
},
["Ragoût de ver et tubercules"] = {
401270,
},
["Rapidité des Crins-d’Hiver"] = {
401271,
},
["Force de la couvée"] = {
401272,
},
["Quest Accepted [DNT]"] = {
401273,
404037,
444314,
},
["Mixture étrange"] = {
401277,
1294242,
},
["Mélange nauséabond"] = {
401281,
},
["Durée de vie érodée"] = {
401282,
},
["[DNT] Barrier Visual"] = {
401283,
},
["[DNT] Start Conditioned Event - Wave 4"] = {
401284,
},
["Vague 4"] = {
401285,
},
["Flamme amplifiée"] = {
401287,
401288,
401290,
},
["Essence intemporelle"] = {
401291,
401298,
401302,
},
["Coup de poing de l’épervier"] = {
401292,
401293,
},
["Ebyssian Transform: Dragon -> Visage [DNT]"] = {
401294,
401295,
},
["Enclume de poche en élémentium"] = {
401303,
408513,
408534,
408535,
408536,
408537,
408538,
408539,
408540,
408584,
},
["Brise-combo !"] = {
401307,
},
["Guérison de contre"] = {
401310,
401311,
},
["Carnage d’acier infernal"] = {
401316,
401318,
401319,
401328,
401331,
401335,
},
["Détourner la baliste"] = {
401320,
},
["Pistolet pétaréclair"] = {
401321,
},
["Cosmétique - éclaboussements de poisson dans l’eau"] = {
401323,
},
["Fusée résonnante"] = {
401324,
},
["Éclosions de jeunes vipères"] = {
401341,
},
["Gueules incendiaires"] = {
401348,
401501,
401507,
401509,
401522,
404755,
404776,
404846,
408955,
408966,
},
["Ballista Destroy Self [DNT]"] = {
401351,
},
["Crachat maudit"] = {
401355,
1258159,
},
["Flux d’énergie"] = {
401357,
401359,
462147,
},
["Déflagration dévorante"] = {
401362,
},
["Récupération d’époque"] = {
401365,
411821,
416141,
416241,
416252,
},
["Pack draconique expérimental"] = {
401367,
401375,
},
["Rejoindre l’équipe du Dracaret"] = {
401369,
401371,
401372,
},
["Griffes des profondeurs"] = {
401370,
},
["Noix grillées"] = {
401376,
},
["Baliste de feu"] = {
401379,
},
["Hurlement oppressant"] = {
401383,
401384,
401386,
},
["[DNT] Forbidden Memoire"] = {
401387,
},
["Fyrakk Approaching [DNT]"] = {
401388,
},
["Water [DNT]"] = {
401389,
401429,
401433,
401436,
},
["Calice d’ombre incendiaire"] = {
401395,
},
["Earth [DNT]"] = {
401396,
401424,
401434,
401437,
},
["Lueur robotique"] = {
401402,
401406,
},
["Kill Credit: Djaradin Barricade [DNT]"] = {
401408,
},
["Start Dig: Puzzle 23 [DNT]"] = {
401413,
410209,
},
["Portal KC Ping [DNT]"] = {
401415,
},
["Air [DNT]"] = {
401416,
401430,
401435,
401438,
},
["Conduit de l’Ancien"] = {
401419,
411709,
},
["Piétinement de sable"] = {
401420,
401421,
405813,
405817,
412907,
},
["Pointe d’ombre"] = {
401422,
403699,
},
["Bassin de sable flétri"] = {
401425,
401794,
412944,
418420,
},
["Masquer cette personne"] = {
401426,
},
["Ombreflamme vorace"] = {
401428,
},
["[DNT]Conduit Energy WS Check"] = {
401439,
},
["Kill Credit: Djaradin Supplies [DNT]"] = {
401442,
},
["Santé du pylône – mineure"] = {
401446,
},
["Factionnaire d’obsidienne - aura de temps"] = {
401453,
},
["Tourelle-factionnaire d’obsidienne"] = {
401454,
},
["Rafale d’obsidienne"] = {
401455,
425264,
425489,
},
["Kill Credit: Extinguish Fire [DNT]"] = {
401457,
406797,
},
["Fire [DNT]"] = {
401458,
405593,
409330,
442441,
},
["Urgence incendie"] = {
401461,
406809,
},
["Célérité de contre"] = {
401464,
},
["Vol hurlant"] = {
401468,
401469,
},
["Fiole de flammes"] = {
401470,
401471,
},
["Santé du pylône – majeure"] = {
401478,
},
["Fire Fighting Cancel [DNT]"] = {
401479,
},
["Filet de chasse à l’escargot"] = {
401485,
401486,
},
["Isolation"] = {
401493,
1233239,
},
["[DNT] Cannot use Sacrifice"] = {
401494,
},
["Rat"] = {
401497,
},
["Défenseur obstiné"] = {
401498,
},
["Bombe brûlante"] = {
401500,
401527,
401528,
401531,
401598,
401603,
401621,
402165,
402171,
402172,
},
["Ratissé"] = {
401505,
},
["Fissures d’ombreflamme"] = {
401510,
404431,
408743,
409223,
},
["Orbe chromatique scintillant"] = {
401513,
405620,
},
["Kill Credit: Primalist Portal [DNT]"] = {
401514,
},
["Résonance chromatique"] = {
401515,
},
["Résonance de rubis"] = {
401516,
},
["Résonance de bronze"] = {
401518,
},
["Résonance d’azur"] = {
401519,
},
["Résonance d’émeraude"] = {
401521,
},
["Fiole vide"] = {
401523,
401526,
408267,
},
["Kill Credit if LQ07 Q05 Artifacts have been checked [DNT]"] = {
401529,
},
["Fire Shield [DNT]"] = {
401530,
},
["Remplace Debout par Sommeil"] = {
401535,
},
["Fusée parfaitement sûre"] = {
401537,
401538,
401564,
407854,
408778,
},
["Transformation d’Aile de mort"] = {
401539,
},
["Couverture neigeuse"] = {
401540,
},
["Tas de neige"] = {
401541,
},
["[DNT] Abandon Quest - Let the Healing Begin"] = {
401542,
},
["Restaurer le bijou hakkari"] = {
401544,
},
["Reliques d’un empire déchu"] = {
401546,
},
["[DNT] Return to Book"] = {
401548,
},
["Kit de survie"] = {
401557,
},
["Compteur de la créature"] = {
401569,
},
["Compteur du contrôleur"] = {
401571,
},
["Odeur de puant de vase"] = {
401577,
},
["Esprit vigilant"] = {
401584,
},
["Vitalité draconique"] = {
401614,
403267,
404576,
404577,
404637,
404638,
},
["Remplacez-moi"] = {
401626,
},
["Ouvrage de recherche"] = {
401637,
401782,
401783,
401784,
401786,
},
["Désintégration de masse"] = {
401642,
401653,
401676,
401680,
401704,
402600,
402606,
403067,
411049,
436335,
436336,
},
["Image des arcanes"] = {
401648,
1228033,
1228034,
1297745,
},
["Clés du gyrocoptère"] = {
401654,
},
["Pièges temporel"] = {
401665,
401666,
405920,
405923,
406180,
406479,
406481,
},
["Stase temporelle"] = {
401667,
402618,
417544,
},
["Battement d’ailes ascendant"] = {
401671,
},
["Brasero de la Folie"] = {
401672,
401692,
},
["Pierre de vent sculptée"] = {
401678,
403071,
},
["Accès de folie"] = {
401721,
},
["Glyphe du glaive élu"] = {
401756,
408277,
},
["Glaive élu"] = {
401758,
},
["Arme brandie"] = {
401772,
},
["Glyphe de l’arme brandie"] = {
401773,
408273,
},
["Disparition du créateur de démons"] = {
401781,
},
["Flottement vers le haut"] = {
401795,
1293119,
},
["Atterrissage en douceur"] = {
401799,
465117,
465118,
467053,
1266289,
},
["Ombre corruptrice"] = {
401809,
401854,
406441,
406729,
407112,
},
["Intensification scintillante"] = {
401810,
401811,
401819,
401822,
403047,
},
["Bouclier volcanique"] = {
401858,
401866,
401867,
402066,
},
["Roche brisée"] = {
401873,
401883,
},
["Plaques d’acier additionnelles"] = {
401887,
},
["Griffes terrifiantes"] = {
401898,
404743,
404744,
406597,
406601,
},
["Mécanique optimale"] = {
401909,
},
["Familier"] = {
401935,
453809,
},
["Compagnon perdu"] = {
401938,
},
["Limon élastique"] = {
401979,
401983,
401985,
402295,
407165,
},
["Lotion infecte"] = {
401989,
},
["Sombres murmures"] = {
402054,
402055,
402056,
402058,
402062,
1227564,
1295451,
1301667,
},
["Amélioration de sort"] = {
402060,
},
["Expérience vengeresse"] = {
402061,
},
["Ordre : protection"] = {
402086,
402088,
402089,
402095,
},
["Région découverte"] = {
402110,
},
["Fissure résonnante"] = {
402115,
402116,
402117,
402127,
403272,
403288,
411369,
},
["Chapel gurubashi"] = {
402118,
},
["Trancheuse gurubashi"] = {
402123,
},
["Tisonnier gurubashi"] = {
402125,
},
["Broyeur gurubashi"] = {
402126,
},
["Maléficieur gurubashi"] = {
402128,
},
["Sceptre de maléfication"] = {
402129,
},
["Écraseur gurubashi"] = {
402130,
},
["Fourche de folie mojo"] = {
402131,
},
["Saccage-venin"] = {
402133,
},
["Portesang"] = {
402134,
},
["Déchireuse du seigneur sanglant"] = {
402135,
},
["Vengeance embrasée"] = {
402136,
},
["Réédition des lames de guerre des Hakkari"] = {
402137,
},
["Tranchoir gurubashi"] = {
402138,
},
["Emprise de charme-esprit"] = {
402139,
},
["Bâton houdou gurubashi"] = {
402140,
},
["Jugement des Gurubashi"] = {
402141,
},
["Bâton de cérémonie gurubashi"] = {
402142,
},
["Bottillons d’animiste"] = {
402143,
},
["Garde-jambes d’animiste"] = {
402144,
},
["Gants de tourmente"] = {
402146,
},
["Gantelets irejungles"] = {
402147,
},
["Jambières irejungles"] = {
402148,
},
["Poignées gurubashi"] = {
402150,
},
["Étreinte du seigneur sanglant"] = {
402151,
},
["Cape en peau de tigre gurubashi"] = {
402152,
},
["Expérience graisseuse"] = {
402153,
},
["Coiffure gurubashi"] = {
402155,
},
["Chauffe-jambes rituels"] = {
402156,
},
["Torrent d’obsidienne"] = {
402170,
402188,
402225,
},
["Rayon d’angoisse"] = {
402187,
402191,
402207,
402219,
402253,
402260,
402299,
406303,
406550,
407150,
407218,
409256,
411925,
},
["[DNT] Cancel Cooking UI Aura"] = {
402199,
},
["Pépite d’or"] = {
402202,
402218,
},
["Gelée déferlante"] = {
402209,
402212,
402214,
},
["Résonance d’obsidienne"] = {
402221,
},
["Urne du savoir"] = {
402238,
402240,
402244,
},
["Balafre en fusion"] = {
402420,
402421,
407517,
},
["Fragment d’acier infernal"] = {
402461,
404419,
404420,
404555,
404587,
404588,
404589,
404591,
407491,
407493,
},
["Défense !"] = {
402482,
},
["Nouvelle vague"] = {
402504,
402530,
},
["Remporter la victoire"] = {
402509,
},
["Vague"] = {
402534,
},
["[DNT] The Remains of Tyr - Ping Aggro"] = {
402535,
},
["Transport d’escarlettre"] = {
402557,
},
["[DNT] - Exit Scenario on Delay"] = {
402559,
},
["An’shuul, le vagabond cosmique"] = {
402574,
402583,
},
["Diadème énergisé"] = {
402584,
402595,
},
["Offrir des bijoux hakkaris bleus"] = {
402586,
},
["[DNT] Cancel Snail Mail"] = {
402587,
},
["Offrir des bijoux hakkaris jaunes"] = {
402588,
},
["Offrir des bijoux hakkaris verts"] = {
402590,
},
["Offrir des bijoux hakkaris rouges"] = {
402591,
},
["(DNT) Play Scene"] = {
402593,
},
["Corde de têtes réduites"] = {
402615,
},
["Fiole d’essence sporeliée"] = {
402636,
},
["Ensemble : haruspice zandalar"] = {
402640,
},
["Essence sporeliée"] = {
402642,
},
["Ensemble : prédateur zandalar"] = {
402650,
},
["Ensemble : illusionniste zandalar"] = {
402651,
},
["Ensemble : libre-penseur zandalar"] = {
402652,
},
["Ensemble : confesseur zandalar"] = {
402653,
},
["Ensemble : insensé zandalar"] = {
402654,
},
["Ensemble : augure zandalar"] = {
402655,
},
["Ensemble : démoniaque zandalar"] = {
402656,
},
["Ensemble : redresseur de torts zandalar"] = {
402657,
},
["Ensemble : armure en tissu teintée de sang"] = {
402658,
},
["Ensemble : armure en cuir inondée de sang"] = {
402659,
},
["Ensemble : armure de mailles maculée de sang"] = {
402660,
},
["Ensemble : armure de plaques imprégnée de sang"] = {
402661,
},
["Poisson-globe de lave ardente"] = {
402666,
},
["Brûlure volcanique"] = {
402685,
},
["Flammes furieuses de haine"] = {
402727,
},
["Flammes furieuses de la haine"] = {
402734,
},
["Frappes incinérantes"] = {
402748,
},
["Désagrégation"] = {
402759,
435028,
458494,
1248123,
1292242,
1296386,
1296390,
1296393,
1314014,
1314070,
},
["Représailles brutales"] = {
402766,
402767,
},
["Éon fracassé"] = {
402768,
402784,
402817,
403024,
403032,
403041,
403059,
403088,
413105,
413107,
413142,
413148,
418199,
438878,
},
["Tissage paralysant"] = {
402769,
},
["Hurlement cauchemardesque"] = {
402772,
},
["Coups effrénés"] = {
402775,
402776,
},
["Frappes explosives"] = {
402787,
402797,
},
["[DND] Increment Quests Completed Tracker"] = {
402788,
},
["Pique fracassante"] = {
402800,
402805,
402807,
},
["Énergie corrosive"] = {
402812,
402815,
},
["Pierre-des-Marées ignée"] = {
402813,
},
["Déblocage des tâches d’émissaire de l’expédition du Dracaret"] = {
402873,
},
["Déblocage des tâches d’émissaire des Roharts iskaariens"] = {
402874,
},
["Déblocage des tâches d’émissaire des Centaures maruuks"] = {
402875,
},
["Déblocage des tâches d’émissaire du concordat de Valdrakken"] = {
402876,
},
["Rune 02 activée"] = {
402878,
},
["Rune 01 activée"] = {
402879,
},
["Rune 04 activée"] = {
402880,
},
["Rune 03 activée"] = {
402882,
},
["Recherche du Vide"] = {
402883,
},
["Soulèvement torride"] = {
402888,
402890,
402893,
402901,
402904,
402907,
402910,
402986,
406279,
},
["Sentinelle de pierre"] = {
402889,
},
["Effet de disparition d’objet de jeu"] = {
402892,
469129,
470621,
},
["Flot igné"] = {
402894,
},
["Téléportation hors du caveau"] = {
402895,
},
["Reflux igné"] = {
402896,
},
["Fureur ignée"] = {
402897,
},
["Jusant igné"] = {
402898,
},
["Flux igné"] = {
402903,
},
["Cause vertueuse"] = {
402912,
402916,
},
["[DNT] 10.1 UG - Ch01 - D1 - Spot 1 (JSS)"] = {
402923,
},
["[DNT] 10.1 UG - Ch01 - D1 - Spot 2 (JSS)"] = {
402924,
},
["[DNT] 10.1 UG - Ch01 - D1 - Spot 3 (JSS)"] = {
402925,
},
["Pierre imprégnée de tempête"] = {
402928,
403087,
},
["Pierre de tonnerre résonnant"] = {
402929,
403094,
},
["Pierre léchée par les flammes"] = {
402930,
403225,
},
["Pierre de magma déchaîné"] = {
402931,
403232,
403253,
404741,
},
["Pierre incendiaire fumante"] = {
402932,
403257,
},
["[DNT] 10.1 UG - Ch01 - D1 - Sabellian Found (JSS)"] = {
402933,
},
["Pierre gangrenée instable"] = {
402934,
},
["Pierre de terre indomptable"] = {
402935,
403336,
},
["Pierre d’obsidienne brillante"] = {
402936,
404941,
},
["Pierre de fer resplendissante"] = {
402938,
403376,
405001,
},
["Pierre d’eau diluvienne"] = {
402939,
403381,
},
["Pierre de glace cinglante"] = {
402940,
403391,
},
["Pierre de givre mordant"] = {
402941,
403392,
403393,
405273,
},
["Pierre de vapeur flottante"] = {
402942,
403408,
405118,
},
["Pierre de mana étincelante"] = {
402943,
403503,
},
["Pierre de mojo tourbillonnant"] = {
402944,
403519,
403523,
},
["Pierre arcanique vrombissante"] = {
402947,
405206,
405209,
},
["Pierre de musique harmonique"] = {
402948,
405236,
},
["Pierre d’esprit de la nature"] = {
402949,
405235,
},
["Pierre de mort nécromantique"] = {
402951,
405255,
405256,
},
["Pierre d’épidémie pestilentielle"] = {
402952,
405220,
405221,
405271,
},
["Pierre pastel sombre"] = {
402955,
405257,
},
["Pierre de sang avide"] = {
402957,
404911,
405272,
},
["Pierre de crépuscule prophétique"] = {
402959,
},
["Q06b - Quest Push"] = {
402960,
},
["[DNT] Play Onyxia RTC"] = {
402962,
},
["Catalyseur de tempête"] = {
402963,
402965,
402967,
402970,
1291622,
1291654,
1291677,
},
["Plaques sanctifiées"] = {
402964,
},
["[DNT] Emberthal Guardian Despawn"] = {
402978,
},
["[DNT] 10.1 UG - Ch01 - D1 - Reach Wrathion (JSS)"] = {
402980,
},
["Self-Delete [DNT]"] = {
402982,
},
["[DNT] End Quest"] = {
402990,
402991,
},
["[DNT] Dismount Windrider"] = {
403001,
},
["Marmite zaqali"] = {
403006,
403007,
},
["Bénédiction du champion"] = {
403010,
},
["Focalisateur de cristal"] = {
403011,
406518,
},
["Recherches oubliées"] = {
403013,
403014,
403015,
},
["Œufs mimosas mirobolants"] = {
403018,
},
["Invoquer Peau-de-Miel"] = {
403019,
403022,
403058,
407457,
},
["Test Rock Wall Phase"] = {
403023,
},
["Croisade écarlate"] = {
403026,
405289,
},
["Bouclier éruptif"] = {
403027,
403028,
},
["Corde de boucanier"] = {
403031,
403035,
403037,
468799,
},
["Sursis du croisé"] = {
403042,
403044,
},
["Lance imprégnée"] = {
403048,
403051,
403056,
},
["Barrière d’ombre"] = {
403049,
414523,
420875,
434740,
434909,
1262524,
},
["Brynnsahce vous aide !"] = {
403050,
403053,
403060,
403062,
407263,
},
["[DNT] Listening to Conversation"] = {
403052,
},
["Abandon à la corruption"] = {
403057,
407048,
409453,
},
["Détonation finale"] = {
403061,
},
["Package Dropped - Kill Credit"] = {
403065,
},
["Forme draconique d’Ébyssian"] = {
403068,
},
["Mécagrenouille dorée"] = {
403072,
},
["Marteau d’imprégnation"] = {
403079,
403080,
},
["[DNT] Summon Sprouting Trees"] = {
403083,
403085,
403086,
},
["[DNT] Clessington Encounter RP Kill Credit"] = {
403084,
},
["[DNT] 10.1 Ch 1 - Temp IGC"] = {
403089,
},
["[DNT] 10.1 - Ch 01 - IGC Ended"] = {
403091,
},
["Halte aérienne"] = {
403092,
403216,
403596,
},
["Récupération aérienne"] = {
403093,
},
["Despawn Clones [DNT]"] = {
403104,
423101,
},
["Résidu d’éon"] = {
403106,
403255,
403486,
},
["Destruction incandescente"] = {
403113,
},
["[DND] Summon Vehicle"] = {
403114,
},
["[DND] Teleport to Caldera Instantly"] = {
403116,
},
["[DNT] 10.1 UG - Ch01 - A2 - Speak with the Aspects"] = {
403119,
},
["Invocation d’argali aurique insaisissable"] = {
403121,
},
["Invocation de fourrure-d’ambre enragé insaisissable"] = {
403122,
},
["Invocation d’argali insaisissable"] = {
403123,
},
["[DNT] Test Sound Infinite Dragon Bolt"] = {
403124,
405018,
405019,
},
["Invocation d’ancien argali insaisissable"] = {
403125,
},
["(DNT) Kill Credit - Djaradin Forces Defeated"] = {
403126,
},
["Bannière de clan"] = {
403127,
},
["(DNT) Kill Credit - Dragon Nests Zone Inspected"] = {
403128,
},
["(DNT) Teleport to Dragon Nests"] = {
403129,
412077,
},
["[DND] Notify Player of Envoy Cooldown"] = {
403130,
},
["Amulette du combattant d’obsidienne sertie de joyaux"] = {
403131,
},
["Chevalière du combattant d’obsidienne sertie de joyaux"] = {
403132,
},
["Masque résistant du combattant d’obsidienne"] = {
403133,
},
["Plastron résistant du combattant d’obsidienne"] = {
403134,
},
["Chausses résistantes du combattant d’obsidienne"] = {
403135,
},
["Protège-épaules résistants du combattant d’obsidienne"] = {
403136,
},
["Gants résistants du combattant d’obsidienne"] = {
403137,
},
["Bottes résistantes du combattant d’obsidienne"] = {
403138,
},
["Bandelettes résistantes du combattant d’obsidienne"] = {
403139,
},
["Ceinture résistante du combattant d’obsidienne"] = {
403140,
},
["Capuche adamantine du combattant d’obsidienne"] = {
403141,
},
["Cotte de mailles adamantine du combattant d’obsidienne"] = {
403142,
},
["Jambières adamantines du combattant d’obsidienne"] = {
403143,
},
["Épaulettes adamantines du combattant d’obsidienne"] = {
403144,
},
["Gantelets adamantins du combattant d’obsidienne"] = {
403145,
},
["Bottines adamantines du combattant d’obsidienne"] = {
403146,
},
["Crispins adamantins du combattant d’obsidienne"] = {
403147,
},
["Ceinturon adamantin du combattant d’obsidienne"] = {
403148,
},
["Pelisse du combattant d’obsidienne en trame-sauvage"] = {
403149,
},
["Tunique du combattant d’obsidienne en trame-sauvage"] = {
403150,
},
["Bottines du combattant d’obsidienne en trame-sauvage"] = {
403151,
},
["Gants du combattant d’obsidienne en trame-sauvage"] = {
403152,
},
["Chaperon du combattant d’obsidienne en trame-sauvage"] = {
403153,
},
["Jambières du combattant d’obsidienne en trame-sauvage"] = {
403154,
},
["Protège-épaules du combattant d’obsidienne en trame-sauvage"] = {
403155,
},
["Écharpe du combattant d’obsidienne en trame-sauvage"] = {
403156,
},
["Poignets du combattant d’obsidienne en trame-sauvage"] = {
403157,
},
["Garde-bras du combattant d’obsidienne en draconium"] = {
403158,
},
["Cuirasse du combattant d’obsidienne en draconium"] = {
403159,
},
["Gantelets du combattant d’obsidienne en draconium"] = {
403160,
},
["Grèves du combattant d’obsidienne en draconium"] = {
403161,
},
["Heaume du combattant d’obsidienne en draconium"] = {
403162,
},
["Espauliers du combattant d’obsidienne en draconium"] = {
403163,
},
["Solerets du combattant d’obsidienne en draconium"] = {
403164,
},
["Sangle du combattant d’obsidienne en draconium"] = {
403165,
},
["Médaillon du combattant d’obsidienne"] = {
403166,
},
["Insigne d’empressement du combattant d’obsidienne"] = {
403167,
},
["Emblème du combattant d’obsidienne"] = {
403168,
},
["Vague du jugement"] = {
403169,
},
["Charge irrépressible"] = {
403170,
403171,
},
["Heurt profond"] = {
403179,
},
["Water Phase Failure [DNT]"] = {
403180,
},
["Seau d’escargots"] = {
403181,
},
["(DNT) Cancel Aura, End Client Scene"] = {
403182,
},
["[DNT] Cosmetic Aura: Shadowflame Ground Swirl 01"] = {
403183,
},
["[DNT] Cosmetic Aura: Shadowflame Ground Swirl 01 (2.00)"] = {
403184,
},
["[DNT] Create Clan Banner"] = {
403185,
},
["[DNT] Clear Clan and Set Frostwolf"] = {
403186,
},
["[DNT] Clear Clan and Set Warsong"] = {
403187,
},
["[DNT] Clear Clan and Set Blackrock"] = {
403188,
},
["[DNT] Clear Clan and Set Dragonmaw"] = {
403189,
},
["[DNT] Clear Clan and Set Bleeding Hollow"] = {
403190,
},
["[DNT] Clear Clan and Set Shattered Hand"] = {
403191,
},
["[DNT] Tar Pit"] = {
403198,
},
["Drones d’expulsion"] = {
403201,
},
["Transform - Invisible [DNT] TO DEPRECATE"] = {
403204,
},
["Lave envahissante"] = {
403206,
403229,
},
["Harmonisations draconiques"] = {
403208,
},
["Érosion du noyau"] = {
403210,
},
["[DNT] Currency - DISABLED"] = {
403211,
},
["Bonus de monnaie"] = {
403220,
},
["[DNT] Remove Guest of Honor & Booterang & Fade Back"] = {
403226,
},
["[DNT] Transition to Feast Self"] = {
403227,
},
["Canalisation d’énergie inconnue"] = {
403234,
403236,
403237,
403238,
},
["Abandon [DNT]"] = {
403242,
1232271,
1257083,
1284467,
1301773,
},
["Boîte à outils autonome instable"] = {
403243,
},
["Empoisonnement"] = {
403252,
408072,
410714,
427938,
439903,
440299,
440327,
440330,
446849,
446852,
455209,
465605,
1218002,
1265510,
1265516,
1265518,
1265520,
1265521,
1265522,
1266711,
},
["Application d’anti-venin"] = {
403254,
},
["Explosion de résidu"] = {
403259,
417480,
},
["Cristal plat"] = {
403260,
403261,
403262,
403263,
},
["Harmonisation avec le Vol noir"] = {
403264,
403295,
},
["Harmonisation avec le Vol de bronze"] = {
403265,
403296,
},
["[DNT] Summoning Elementals"] = {
403269,
},
["[DNT] Cover Spell"] = {
403271,
404828,
452184,
465430,
468729,
1225856,
},
["Brynnsahce Hold [DNT]"] = {
403274,
},
["Afflux déchaîné"] = {
403275,
},
["[DNT] Remove Aura Stack"] = {
403276,
},
["[DNT] 10.1 - Ch 01 - C1 - A - Start Boss RP"] = {
403278,
},
["Scenario Transition - 1 - Teleport"] = {
403280,
},
["[DNT] Summon Stone"] = {
403281,
},
["Porte un rocher"] = {
403282,
409394,
433678,
433702,
433703,
433704,
433705,
433706,
},
["[DNT] Check Pet"] = {
403286,
403935,
411669,
411670,
411671,
411672,
411673,
411674,
411675,
411676,
411677,
411678,
411680,
411681,
411682,
},
["[DNT] Summon Fissure"] = {
403290,
},
["[DNT] Cancel Aura Nest Time"] = {
403291,
421870,
},
["[DNT] 10.1 UG - Ch01 - S1 - Battle RP Start"] = {
403293,
407137,
},
["Summon Monster [DNT]"] = {
403294,
424697,
424703,
1240255,
},
["Restauration d’écu d’ombreflamme de dragonnet"] = {
403297,
},
["Échange de bons"] = {
403298,
},
["Restauration d’écu d’ombreflamme de drake"] = {
403313,
},
["Restauration d’écu d’ombreflamme de wyrm"] = {
403315,
},
["[DNT] 10.1 UG - Ch01 - C3 - A - Earth Key"] = {
403317,
},
["Restauration d’écu d’ombreflamme d’Aspect"] = {
403318,
},
["[DNT] 10.1 UG - Ch01 - C3 - A - Fire Key"] = {
403320,
},
["Fumée chaotique"] = {
403321,
},
["Ailes de destruction"] = {
403326,
403655,
},
["[DNT] 10.1 UG - Ch01 - C3 - C - Grand Fire Portal Destroyed"] = {
403330,
},
["S1 - Step Completed - Kill Credit"] = {
403331,
},
["[DNT] 10.1 UG - Ch01 - C4 - A - Earth Pylon Destroyed"] = {
403334,
},
["[DNT] 10.1 UG - Ch01 - C4 - B - Fire Pylon Destroyed"] = {
403335,
},
["[DNT] 10.1 - Ch 01 - C5 - A - Start Boss Fight RP"] = {
403337,
},
["Aberrus Entrance RP Conversation Scene 2"] = {
403340,
},
["[DNT] Inside Northshire Abbey (for barrier vis)"] = {
403341,
},
["Play RTC: Sarkareth [DNT]"] = {
403342,
},
["[DNT] Snail Speed!"] = {
403346,
},
["Griffes du Vide"] = {
403358,
403360,
403364,
403369,
408448,
411236,
411240,
411241,
411242,
456453,
},
["Appel au chaos de Neltharion"] = {
403366,
},
["Appel à la domination de Neltharion"] = {
403368,
},
["Dragon transform swirly, blue [DNT]"] = {
403370,
},
["[DNT] Update Phases and Despawn Clones"] = {
403375,
},
["Appel à la domination"] = {
403380,
408485,
},
["Appel à la souffrance de Neltharion"] = {
403385,
},
["Appel à la souffrance"] = {
403386,
408469,
},
["Bandages, bandages, bandages"] = {
403390,
},
["[DNT] Get Flower"] = {
403394,
},
["Rosseur d’Ariok"] = {
403395,
},
["Récupération de parchemin"] = {
403400,
403407,
},
["Acide !"] = {
403401,
403411,
411804,
},
["Basique !"] = {
403402,
403410,
411805,
},
["Téléportation dispersée"] = {
403406,
},
["Aberrus Entrance RP Conversation Scene 3"] = {
403409,
},
["Pouvoir super génial"] = {
403414,
},
["[DNT] All Terrain Snail Area Trigger"] = {
403420,
},
["Conduit vivant"] = {
403432,
405447,
},
["Pirate Time [DNT]"] = {
403438,
},
["[DNT]Elimination Protocol"] = {
403440,
},
["Barrière de concentration"] = {
403441,
},
["[DNT] Ping Snail"] = {
403444,
},
["[DNT] Quest Push - D1"] = {
403447,
},
["Vase expérimentale"] = {
403449,
403682,
},
["Éruption catastrophique"] = {
403453,
408358,
408359,
411841,
},
["[DNT] Heritage Ceremony"] = {
403454,
403648,
},
["Échapper aux cristaux"] = {
403455,
403457,
403458,
404194,
411793,
412522,
},
["Bénédiction sancteforge"] = {
403460,
403479,
406468,
407467,
},
["[DNT] Snail Up"] = {
403461,
},
["[DNT] Ping Emberthal 1"] = {
403463,
},
["Pulvérisation primordiale"] = {
403464,
},
["[DNT] Ping Emberthal 2"] = {
403465,
},
["[DNT] Ping Emberthal 3"] = {
403466,
},
["[DNT] Ping Emberthal 4"] = {
403468,
},
["Clairvoyance de Nasz’uro"] = {
403477,
403500,
403508,
405061,
405065,
411298,
},
["Flair infaillible de Peau-de-Miel"] = {
403482,
403485,
},
["Élémentium instable"] = {
403483,
},
["Formation astrale"] = {
403484,
403490,
403493,
403496,
403497,
403510,
403527,
403623,
406974,
},
["La volonté inflexible de Hraxian"] = {
403491,
},
["Aura: Use Grinding Wheel [DNT]"] = {
403494,
},
["Jugement de justice"] = {
403495,
408383,
},
["Ascension cosmique"] = {
403505,
403507,
403741,
403766,
403769,
403771,
403800,
403807,
403820,
403822,
403825,
461904,
461910,
},
["Ferveur de zélote"] = {
403509,
403512,
},
["Éternité décapante"] = {
403513,
403618,
403625,
403626,
404205,
405591,
406538,
},
["Invisibilité de tyrolienne"] = {
403514,
},
["Éruption astrale"] = {
403515,
},
["Étreinte du néant"] = {
403517,
403520,
403522,
403524,
403525,
403526,
405340,
},
["Balayage d’ombre"] = {
403528,
403781,
403833,
403846,
407699,
},
["Heurt incendiaire"] = {
403536,
405819,
405821,
405822,
405854,
405902,
406162,
406164,
406186,
406273,
407642,
408684,
408691,
411377,
467223,
1213692,
1213696,
},
["Carte perforée prismatique"] = {
403541,
},
["Siphon [DNT]"] = {
403544,
406458,
},
["Flamme ancienne"] = {
403545,
408821,
},
["Courroux du dragon, le Repos de Tarecgosa"] = {
403552,
},
["Repos azur"] = {
403553,
},
["Commencer le rituel"] = {
403555,
405072,
405146,
405198,
405199,
406429,
408144,
408157,
408379,
408962,
412311,
427572,
},
["Maintain Summon: Emberthal [DNT]"] = {
403557,
407448,
},
["Aura: Emberthal in Trigger [DNT]"] = {
403558,
},
["Élémentaires embrasés"] = {
403565,
},
["Libération pyrique"] = {
403566,
},
["Pièges de stase"] = {
403567,
403568,
403569,
},
["Murs de flammes infernales"] = {
403571,
403574,
403989,
},
["Confinement total"] = {
403576,
403577,
403580,
},
["[DNT] Return to Aberrus"] = {
403582,
},
["Spawn Tracking Test - Despawn Summons (ICR)"] = {
403590,
},
["Crachat incandescent"] = {
403593,
},
["Costume"] = {
403597,
},
["Costume de noble"] = {
403599,
},
["Costume d’aventure"] = {
403609,
},
["Récupération des glyphes"] = {
403610,
},
["Préparation de chaudron de flasques draconiques"] = {
403613,
406000,
406001,
},
["Costume de bricolage"] = {
403614,
},
["Invocation d’Azshara mécanique"] = {
403615,
403635,
},
["Fenêtre de construction : chaudron de flasques draconiques"] = {
403616,
},
["Magie d’ombre de sirotâme"] = {
403620,
403624,
},
["Costume de l’avant-garde"] = {
403621,
},
["Costume de survivaliste"] = {
403622,
},
["Costume de faucheur"] = {
403627,
},
["Souffle des présages"] = {
403631,
403755,
403758,
409632,
409990,
442204,
},
["Costume de porteur de peste"] = {
403633,
},
["Magie spirituelle de sirotâme"] = {
403637,
},
["Magie féroce de sirotâme"] = {
403638,
},
["[DNT] Kalecgos Casting"] = {
403639,
},
["Create Phial of Tepid Versatility Q1 (DNT)"] = {
403640,
},
["Create Phial of the Eye in the Storm Q1 (DNT)"] = {
403641,
},
["Create Phial of Still Air Q1 (DNT)"] = {
403642,
},
["Create Phial of Icy Preservation Q1 (DNT)"] = {
403643,
},
["Create Iced Phial of Corrupting Rage Q1 (DNT)"] = {
403645,
},
["Wounded Tauren [DNT]"] = {
403646,
},
["[DNT] Scenario Transition - Temp RTC"] = {
403647,
},
["Scenario Transition - 3 - Credit"] = {
403649,
},
["Create Phial of Charged Isolation Q1 (DNT)"] = {
403651,
},
["[DNT] Ceremony Flag Tracking Quest"] = {
403652,
},
["Langue : crin-d’hiver"] = {
403660,
404600,
},
["Connaissance : crin-d’hiver"] = {
403661,
},
["[DNT] Cancel Heritage Ceremony"] = {
403663,
},
["Piétinement surpuissant"] = {
403671,
405105,
410199,
},
["Create Phial of Static Empowerment Q1 (DNT)"] = {
403672,
},
["Create Phial of Glacial Fury Q1 (DNT)"] = {
403673,
},
["Brouilleur de matière"] = {
403676,
403691,
404076,
},
["Ombre torrentielle"] = {
403684,
403690,
403723,
403737,
},
["Réaction violente"] = {
403694,
403845,
450664,
},
["Célérité de la Lumière"] = {
403698,
},
["Player Choice: Envoy Quests [DNT]"] = {
403700,
},
["Choose Dragonscale Expedition [DND]"] = {
403701,
},
["Choose Iskaara Tuskarr [DND]"] = {
403702,
},
["Choose Maruuk Centaur [DND]"] = {
403703,
},
["Choose Valdrakken Accord [DND]"] = {
403704,
},
["Sarkareth"] = {
403707,
408480,
410521,
410522,
410527,
412548,
412558,
},
["[DNT] Start Public or Private Conversation 1"] = {
403708,
},
["Barrage rapide"] = {
403709,
403710,
403722,
405022,
405422,
405425,
405482,
405483,
405485,
405486,
405497,
411997,
},
["La Reine écarlate"] = {
403711,
403712,
},
["Présentation"] = {
403714,
},
["[DNT] My Conversation 1 was public!"] = {
403715,
},
["[DNT] CANCEL:  My Conversation 1 was public!"] = {
403716,
},
["Assistance de Sabellian"] = {
403717,
403719,
403720,
},
["[DNT] Start Public or Private Conversation 2"] = {
403721,
},
["Protection du Vol d’ébène"] = {
403726,
},
["Fauchage à gauche"] = {
403731,
405228,
},
["La Dame des rêves"] = {
403732,
403733,
},
["Force d’Irion"] = {
403735,
403736,
403738,
},
["Rugissement incendiaire"] = {
403740,
403747,
404975,
409853,
409854,
413546,
},
["[DNT] 10.1 UG - Ch01 - C1 - C - Grand Earth Portal Destroyed"] = {
403742,
},
["KCtP: Brave 1 Saved [DNT]"] = {
403744,
},
["Lame de justice améliorée"] = {
403745,
},
["Météorite ardente"] = {
403748,
404732,
407253,
},
["Cible d’une expérience ratée"] = {
403749,
403778,
},
["Détruire le pylône de terre"] = {
403750,
403764,
},
["Détruire le jouet"] = {
403751,
},
["Porte un cœur de terre"] = {
403754,
},
["Missile de destruction de jouet"] = {
403757,
},
["Détruire le pylône de feu"] = {
403759,
403763,
},
["KCtP: Brave 2 Saved [DNT]"] = {
403761,
},
["Porte le cœur de feu"] = {
403762,
},
["Void Blossom - Test FX Max A"] = {
403768,
},
["L’Intemporelle"] = {
403770,
},
["Frappe ombreuse"] = {
403772,
403774,
443292,
},
["L’Intemporel"] = {
403773,
},
["Vapeurs acides"] = {
403776,
},
["Darkmoon Deck Dance - Passive Aura (DNT)"] = {
403777,
},
["Vapeurs basiques"] = {
403780,
},
["Plume enflammée"] = {
403786,
},
["Fauchage à droite"] = {
403794,
405230,
},
["Step 1D - Ending Conversation"] = {
403797,
},
["Step 2C - Ending Conversation - Boss"] = {
403798,
},
["KCtP: Brave 3 Saved [DNT]"] = {
403799,
},
["Step 3A - Fire Key Conversation"] = {
403802,
},
["Step 3C - Fire Portalkeeper Slain Conversation"] = {
403803,
},
["[DNT] Mining Boss Spawn Spell"] = {
403804,
},
["[PH] Conflagration"] = {
403806,
405952,
405954,
},
["Step 3B - Earth Key Acquired Conversation"] = {
403809,
},
["À vos recherches !"] = {
403811,
},
["Step 4 - First Pylon Destroyed Conversation"] = {
403812,
},
["On emballe !"] = {
403813,
},
["Step 4C - Barrier Down Conversation"] = {
403817,
},
["Lame de vengeance"] = {
403826,
},
["Foulombre aliénant"] = {
403827,
},
["Step 5A - Boss Arena Entered Conversation"] = {
403829,
},
["Pouvoir ponctionné"] = {
403838,
},
["[DNT] 10.1 UG - Ch01 - C4 - C1 - Pylons Destroyed"] = {
403849,
},
["[DNT] Fishing Boss Spawn Spell"] = {
403854,
},
["Poix flamboyante"] = {
403855,
403856,
403857,
},
["Kill Credit: Ch05 Q05 End [DNT]"] = {
403865,
},
["Réattribution"] = {
403867,
1288210,
1300040,
},
["Pusillanime"] = {
403878,
403880,
403881,
411983,
},
["[DNT] Call Climbers at all Locations"] = {
403882,
},
["Taïvan à la rescousse"] = {
403886,
403887,
403888,
},
["[DNT] Lap Marker Kill Credit"] = {
403889,
},
["Diffusion toxique"] = {
403890,
403893,
},
["Encore des problèmes !"] = {
403891,
403897,
403902,
404153,
},
["[DNT] Track Markers"] = {
403896,
},
["Réalité fracturée"] = {
403903,
403908,
403964,
407919,
407936,
411575,
},
["Napalm de la Griffe noire"] = {
403906,
403907,
},
["(DNT) Play RTC"] = {
403909,
442339,
},
["Temps en décomposition"] = {
403910,
405672,
},
["[DNT] Enchanting Boss Spawn Spell"] = {
403911,
},
["Absorption des souvenirs temporels"] = {
403913,
},
["Exploitation de filon d’or"] = {
403914,
404003,
},
["[DNT] Arcane Missile Spawn"] = {
403915,
},
["Skip Scene (DNT)"] = {
403917,
},
["Partage de souvenir"] = {
403923,
},
["Titan Vault Personal Phase 1"] = {
403928,
},
["Cyclone torride"] = {
403940,
403947,
403948,
404317,
},
["Concentration galvanique"] = {
403941,
403943,
403950,
403959,
403974,
404004,
},
["Concentration profonde"] = {
403949,
},
["[DNT] Leatherworking Boss Spawn Spell"] = {
403953,
},
["Inactivité"] = {
403954,
464696,
1311953,
},
["Marteau et enclume"] = {
403955,
433717,
433718,
433722,
1271674,
},
["Powering Shield [DNT]"] = {
403957,
},
["Recherche d’or"] = {
403958,
},
["Détient une rune de terre"] = {
403961,
403969,
403972,
403980,
},
["Fiole alchimique"] = {
403965,
403990,
404020,
},
["Éveil des Lamineurs"] = {
403966,
403967,
},
["Ire de l’inquisiteur"] = {
403975,
403976,
},
["Galvanic Focus [DNT]"] = {
403981,
403985,
404024,
},
["[DNT] Summon Wrathion (Inside Aberrus)"] = {
403982,
},
["[DNT] Summon Sabellian (Inside Aberrus)"] = {
403986,
},
["[DNT] Wrathion"] = {
403991,
},
["[DNT] Sabellian"] = {
403994,
},
["Shield [DNT]"] = {
403995,
},
["Plat cuit au feu de camp"] = {
403996,
},
["Step 1C - Portal Destroy Clue Conversation"] = {
403998,
},
["Destruction de cuve"] = {
403999,
404006,
404025,
404031,
404032,
409184,
413030,
413088,
413255,
413256,
},
["[DNT] Tailoring Boss Spawn Spell"] = {
404001,
},
["Step 1C - Portal Destroy Clue Conversation Cancel"] = {
404005,
},
["Perte dans l’espace"] = {
404008,
},
["[DNT] Summon Scared Whelp"] = {
404009,
},
["(DNT) Start Conversation (Ignax)"] = {
404011,
1223257,
},
["Friandise pour Dragonnet rubis"] = {
404012,
},
["Check Artifacts [DNT]"] = {
404013,
},
["Invocation d’aberrations"] = {
404016,
},
["Bakar à fourrure noire"] = {
404018,
},
["Reflux"] = {
404019,
404072,
1271740,
},
["Détient une rune de feu"] = {
404026,
404028,
404029,
404030,
},
["Yellow Beam [DNT]"] = {
404034,
},
["Annihilation ombreuse"] = {
404038,
404045,
404068,
405433,
405434,
405436,
},
["Green Beam [DNT]"] = {
404041,
},
["Start Niffen Cave Dive Tutorial [DNT]"] = {
404044,
},
["Marteaux bénis"] = {
404047,
404139,
404140,
410640,
},
["Tuer la garde-portail Cindra"] = {
404049,
},
["[DNT] Spear Throw Random Location"] = {
404050,
},
["Détient une clé de feu"] = {
404052,
404053,
404054,
},
["(DNT) Bomb Countdown"] = {
404058,
},
["Détient un fragment de garde-portail de feu"] = {
404061,
404339,
},
["Détient une clé de terre"] = {
404064,
404065,
404066,
},
["Tuer le garde-portail Rocani"] = {
404067,
},
["(DNT) Kill Credit - Djaradin Ballista Destroyed"] = {
404069,
},
["[DNT] Skinning Boss Spawn Spell"] = {
404071,
},
["[DNT] Drakonid Vat Spawn Slimes Ping"] = {
404073,
},
["Faveur de tempête et de flamme"] = {
404074,
},
["Cuve endommagée"] = {
404075,
404082,
},
["[DNT] Blacksmithing Boss Spawn Spell"] = {
404077,
},
["Faveur de givre et de terre"] = {
404078,
},
["Apparition d’une expérience ratée"] = {
404084,
404085,
},
["[DNT] End Scenario Transition - Kill Credit"] = {
404086,
},
["[DNT] Scenario Transition - Teleport"] = {
404087,
411845,
412587,
418541,
418542,
},
["Q05 - End Scenario RTC"] = {
404088,
},
["Collier de piranha mille-morsures"] = {
404089,
404113,
},
["Morceaux de malabar"] = {
404090,
404114,
},
["Huile de foie de Skrog"] = {
404091,
404115,
},
["Poudre de poisson multifonction de Norukk"] = {
404092,
404116,
},
["Pâte de maquereau fermentée"] = {
404093,
404117,
},
["Encre de calmar des profondeurs"] = {
404094,
404118,
},
["Chair de crabe des îles séchée"] = {
404095,
404119,
},
["Œil de bar"] = {
404096,
404120,
},
["Bruffalon aux sept épices"] = {
404097,
404121,
},
["Argali flambe-dragon"] = {
404098,
404122,
},
["Côtelettes de mammouth triplement calcinées"] = {
404099,
404123,
},
["Canard volcanique"] = {
404100,
404124,
},
["Baie verte"] = {
404101,
404125,
},
["Fruit du Dragon frais"] = {
404102,
404126,
},
["Baie résurgente juteuse"] = {
404103,
404127,
},
["Sagittée de Morsebise séchée"] = {
404104,
404128,
},
["Pomme de terre exquise d’Ohn’ahra"] = {
404105,
404129,
},
["Pâte feuilletée"] = {
404106,
404130,
},
["Cacao amer en poudre de Thaldraszus"] = {
404107,
404131,
},
["Assortiment de quatre fromages"] = {
404108,
404132,
},
["Rations : surprise du scorpide"] = {
404109,
404133,
},
["Rations : soupe de palourdes de Terremine"] = {
404110,
404134,
},
["Rations : ragoût de la marche de l’Ouest"] = {
404111,
404135,
},
["Rations : chili de souffle de dragon"] = {
404112,
404136,
},
["Chrono-effacé"] = {
404141,
405478,
405696,
},
["Chrono-effacement"] = {
404142,
404193,
405448,
},
["Lance retirée"] = {
404145,
},
["[DNT] Rescue Aura Stack - Remove Single"] = {
404146,
},
["[DNT] Rescue Aura Stack"] = {
404147,
404150,
404151,
404174,
404175,
},
["[DNT] Rescue Obstacle Removed - Triple"] = {
404148,
},
["[DNT] Rescue Aura Stack - Rescued"] = {
404149,
},
["[DNT] Rescue Aura Stack - Remove Double"] = {
404155,
},
["[DNT] Rescue Aura Stack - Remove Triple"] = {
404156,
},
["Renforcer votre arme prodigieuse"] = {
404158,
},
["Void Missile (DNT)"] = {
404160,
},
["Step 2 complete (DNT)"] = {
404162,
},
["[DNT] Remove Object"] = {
404165,
},
["Chariot retiré"] = {
404166,
405094,
},
["[DNT] Rescue Obstacle Removed - Double"] = {
404168,
},
["Disparition du Vide"] = {
404169,
1234079,
},
["[DNT] Rescue Obstacle Removed - Single"] = {
404170,
},
["Wagon Removed - No Stack Removal"] = {
404177,
},
["Invocation statique"] = {
404178,
404186,
},
["10.1 - Ch01 - B1 - Abandon Spell"] = {
404179,
},
["10.1 - Ch01 - B1 - Abandon Spell, Resets"] = {
404180,
},
["Black Dragon Missile (DNT)"] = {
404181,
},
["[DNT] 10.1 UG - Ch01 - B1 - Rescued Centaur"] = {
404182,
},
["Rase-mottes"] = {
404183,
404184,
405280,
},
["Earth Beam [DNT]"] = {
404185,
409699,
},
["Lava Beam [DNT]"] = {
404187,
409701,
},
["Hurlement peau de pierre"] = {
404189,
},
["Captivité !"] = {
404192,
},
["Défi au destin"] = {
404195,
404196,
404197,
404240,
404381,
},
["[DNT] Inscription Boss Spawn Spell"] = {
404198,
},
["Des… des bombes ! Dans MON sac à dos ?!"] = {
404201,
},
["[DNT] Herbalism Boss Spawn Spell"] = {
404202,
},
["Grappin arcanique"] = {
404204,
},
["Fente ionique"] = {
404209,
},
["[DNT] D2 - Neltharian Relic 03 Conversation"] = {
404212,
},
["Tempête de sorcellerie"] = {
404216,
404266,
404619,
1241108,
1241113,
},
["Fracture du Vide"] = {
404218,
404246,
410642,
410648,
410650,
410698,
410700,
410701,
410703,
410704,
1296447,
1296455,
1296456,
},
["Rafale arcanique"] = {
404220,
1241107,
},
["Jugement autoritaire"] = {
404222,
},
["Enregistrement de Neltharion"] = {
404225,
404228,
404230,
},
["Pose (DNT)"] = {
404227,
},
["Cancel Pose (DNT)"] = {
404229,
},
["Lames ombreuses"] = {
404233,
},
["Elemental Start-up [DNT]"] = {
404234,
},
["[DNT] Crash Site"] = {
404236,
},
["Step 4 complete (DNT)"] = {
404242,
},
["Bénédiction du sol"] = {
404243,
},
["[DNT] 10.1 Ch01 - D5 - ITN - Teleport"] = {
404244,
},
["[DNT] 10.1 Ch01 - D5 - ITN - Temp RTC"] = {
404245,
},
["Powering Shield 2 [DNT]"] = {
404247,
},
["[DNT] Engineering Boss Cosmetic Aura"] = {
404250,
},
["Renforcement d’artéfact"] = {
404254,
},
["Couler"] = {
404256,
404257,
404258,
},
["Couvée brûlante"] = {
404259,
404267,
404279,
404282,
404284,
404298,
},
["Paquet lâché"] = {
404261,
404262,
404263,
404264,
407259,
407260,
407261,
407262,
463994,
464712,
},
["[DNT] Engineering Boss Spawn Spell"] = {
404268,
},
["Bébé dans le dos"] = {
404278,
},
["Cosmetic - Stun (no Head Swirl) Self"] = {
404281,
},
["Squishable [DNT]"] = {
404285,
404287,
},
["[DNT] Kill Credit - Tell Ebyssian What Happened"] = {
404286,
},
["Pression infinie"] = {
404288,
407496,
},
["Wearing Goggles [DNT]"] = {
404289,
},
["E1 - Tell Ebyssian What Really Happened - Kill Credit"] = {
404290,
},
["[DNT] Alchemy Boss Spawn Spell"] = {
404291,
},
["Chuchotements noyés"] = {
404293,
404294,
404297,
404305,
404393,
404394,
404395,
},
["Accès à l’intérieur"] = {
404295,
404466,
404649,
404662,
1253198,
},
["Technique avec Main de l’Infini"] = {
404296,
410239,
},
["Gelée en liquéfaction"] = {
404299,
404664,
},
["Débitable"] = {
404302,
404304,
},
["Arbitre divin"] = {
404306,
406975,
406983,
1306161,
1306162,
1306923,
1310461,
},
["[DNT] Cooking Boss Spawn Spell"] = {
404309,
},
["Récupération de viande"] = {
404314,
},
["Essence temporelle"] = {
404315,
406523,
406528,
},
["[DNT] Jewelcrafting Boss Spawn Spell"] = {
404321,
},
["[DNT] Wall Crash"] = {
404323,
},
["Despawn Summons [DNT]"] = {
404324,
},
["S1 - Battle RP Starts, Companions Conversation"] = {
404325,
},
["Lancer de rune de terre"] = {
404326,
},
["Lancer de rune de feu"] = {
404327,
},
["Détient une motte de terre"] = {
404328,
404329,
404330,
},
["Step 1D - Ending Conversation - Boss"] = {
404331,
},
["Step 2A - Pylon Clue Conversation"] = {
404332,
},
["Détient un éclat de feu"] = {
404333,
404334,
404335,
},
["(DNT) Explosion and Knockback"] = {
404336,
},
["(DNT) Explosion Trigger 01"] = {
404340,
},
["Détient un fragment de garde-portail de terre"] = {
404341,
404342,
},
["Abandon RP Conversation [DNT]"] = {
404343,
405758,
},
["(DNT) Explosion 02, Kill Credit"] = {
404355,
},
["(DNT) Explosion Trigger 02"] = {
404356,
},
["Prière dirigée"] = {
404357,
},
["Récupération de gemme"] = {
404359,
404362,
404397,
404699,
404700,
406938,
406939,
441085,
441086,
453472,
453473,
},
["Gigoter pour s’approcher"] = {
404360,
},
["Trop loin"] = {
404361,
},
["Sablier vide"] = {
404369,
},
["IU de sort de gelée"] = {
404370,
404698,
},
["Chaleur impossible"] = {
404372,
},
["(DNT) Explosion 03, Kill Credit"] = {
404374,
},
["(DNT) Explosion 04, Kill Credit"] = {
404375,
},
["(DNT) Explosion 05, Kill Credit"] = {
404376,
},
["(DNT) Explosion Trigger 03"] = {
404378,
},
["(DNT) Explosion Trigger 04"] = {
404379,
},
["(DNT) Explosion Trigger 05"] = {
404380,
},
["Soutien des Zaqalis"] = {
404382,
408567,
410207,
411767,
412818,
412820,
},
["Fleur de désolation"] = {
404384,
404403,
404405,
404417,
404422,
404425,
411030,
},
["(DNT) Cancel Aura - B-b-bombs! In My Backpack?!"] = {
404386,
},
["Costumer"] = {
404387,
},
["Éclosion détonante"] = {
404388,
},
["Harpon de chasse"] = {
404389,
},
["Free Kidnapped Niffen [DNT]"] = {
404391,
},
["Sang de revenant"] = {
404407,
404424,
404783,
404784,
404789,
404793,
407488,
408132,
408133,
},
["S1 - Start/Player Load In Conversation"] = {
404410,
},
["Investigate Rubble [DNT]"] = {
404413,
},
["Sorts aléatoires"] = {
404421,
},
["[DNT] 10FX Earth Energy Sphere"] = {
404432,
},
["[DNT] 10.1 UG - Ch01 - C1 - C - Grand Earth Portal Down - Bouldani Ping"] = {
404434,
},
["Lumière de la justice"] = {
404436,
},
["[DNT] Teleport to Lower Platform"] = {
404438,
},
["Gelée de sortie"] = {
404441,
404447,
},
["[DNT] 10.1 UG - Ch01 - C2 - B - Grand Fire Portal Down - Cimbra Ping"] = {
404444,
},
["Vague de chaleur calcinante"] = {
404445,
404448,
},
["Restauration de pilier"] = {
404446,
407747,
},
["Parfum masqué"] = {
404450,
404495,
},
["[DNT] Starter Pirate Gear"] = {
404455,
},
["Souffle abyssal"] = {
404456,
404458,
404474,
404499,
410243,
},
["Shrink into Vial [DNT]"] = {
404457,
404484,
},
["Arme de base"] = {
404459,
},
["Coussin des questions"] = {
404460,
404462,
},
["S1 - Discuss The Plan Conversation"] = {
404463,
},
["Style de vol : vol dynamique"] = {
404464,
},
["Hurlement provocateur"] = {
404467,
423120,
},
["Style de vol : vol régulier"] = {
404468,
},
["Bourrasque tournoyante"] = {
404470,
404473,
404477,
404479,
404481,
404483,
404487,
404488,
404490,
404491,
404492,
404493,
404494,
},
["Changer de style de vol"] = {
404471,
436854,
459987,
459988,
460002,
460003,
},
["Étude de terrain hostile"] = {
404475,
},
["Spawn Ghosts [DNT]"] = {
404476,
404625,
},
["Step 1C - Grand Earth Portal Destroy Clue Conversation Cancel"] = {
404478,
},
["[DNT] Cancel Summon Water Elemental Aura"] = {
404485,
},
["[DNT] Move Wrathion to Endpoint"] = {
404489,
},
["Drop Crystal [DNT]"] = {
404497,
},
["Verrou runique en saphir"] = {
404498,
},
["Drop Crystal Aura [DNT]"] = {
404500,
},
["Souvenir vide"] = {
404505,
404689,
},
["Lueur vide"] = {
404507,
404691,
},
["Pluie cristalline"] = {
404509,
},
["Suppression de l’image"] = {
404510,
411047,
},
["Révocation de l’odeur du Flairan"] = {
404511,
},
["Colère du généralissime"] = {
404512,
},
["Pierres primordiales"] = {
404518,
404861,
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
["Drop Rock  - Knockback  [DNT]"] = {
404524,
},
["Drop Rock [DNT]"] = {
404525,
},
["[DNT] Ground Shake"] = {
404527,
},
["Ombrasement"] = {
404528,
},
["[DNT] Carry basket"] = {
404531,
},
["[DNT] Tyr Silver Hand"] = {
404532,
},
["Piège éruptif"] = {
404534,
404536,
404537,
404765,
404771,
},
["[DNT] Throw Crystal"] = {
404535,
},
["[DNT] Ping Rebel"] = {
404538,
},
["Eaux résonnantes"] = {
404539,
},
["Frappes de croisade"] = {
404542,
406833,
406834,
408385,
1226662,
1307499,
},
["Fragments du temps"] = {
404544,
404650,
405431,
},
["Surcharge élémentaire"] = {
404546,
},
["[DNT] Overcharged Squirrel Explosion"] = {
404549,
},
["Fragments d’acier infernal"] = {
404553,
404593,
404595,
},
["Tracking Quest to Send Mailer [DNT]"] = {
404556,
},
["Verrou runique musical"] = {
404559,
407945,
},
["Naufrageur"] = {
404562,
},
["Recipe Rat Escape Attempt (DNT)"] = {
404569,
404571,
404599,
407367,
407368,
407370,
},
["Viande séchée douteuse"] = {
404578,
},
["Create Jerky [DNT]"] = {
404580,
},
["Négociation"] = {
404583,
},
["Retour de flammes de barrière"] = {
404585,
404687,
410876,
},
["Piétinement de tempête"] = {
404586,
404601,
404624,
},
["[DNT] Snowball Animation Controller Aura"] = {
404590,
},
["Combiner les fragments de recette"] = {
404592,
407373,
},
["[DNT] Snowball Animation - Freeze"] = {
404596,
},
["[DNT] Snowball Animation - Rotate"] = {
404597,
},
["Play RTC: 10.1 - Campaign - C2 - RTC A (YGR) [DNT]"] = {
404598,
},
["Play RTC: 10.1 - Campaign - C2 - RTC B (YGR) [DNT]"] = {
404602,
},
["Play RTC: 10.1 - Campaign - C2 - RTC C (YGR) [DNT]"] = {
404608,
},
["[DNT] Specimen Tank Breakout Spawns"] = {
404609,
},
["Équipement du rat cuisinier"] = {
404614,
},
["Pierre impénétrable"] = {
404615,
404631,
},
["Vitalité réduite"] = {
404616,
},
["[DNT] Snowball - Critter Ride Vehicle"] = {
404618,
},
["Spawn Guard [DNT]"] = {
404623,
},
["Cyclone tranchant"] = {
404626,
404627,
404629,
404630,
},
["Élémentaire de vent"] = {
404628,
},
["Énergie d’ombreflamme"] = {
404632,
406719,
410073,
},
["[DNT] Move Sabellian to Endpoint"] = {
404633,
},
["[DNT] Wrathion Jump"] = {
404635,
},
["Trombe détonante"] = {
404639,
},
["Récupérer feuille, extérieur"] = {
404641,
},
["Siphonnage de pouvoir élémentaire"] = {
404642,
404696,
},
["Puissance de Gholna"] = {
404645,
},
["À bâbord, toutes"] = {
404653,
404654,
404675,
},
["[DNT] Cancel Pull Aura"] = {
404656,
},
["[DNT] Sabellian Jump"] = {
404668,
},
["Dérouler la feuille argentée"] = {
404670,
},
["Bombe fumigène d’Effervesta"] = {
404671,
},
["Attraper une hirondelle"] = {
404674,
},
["Puissance de Vakan"] = {
404676,
},
["Du vent"] = {
404677,
404679,
404685,
},
["Combiner la gelée"] = {
404680,
},
["[DNT] Ride Serpent Drake"] = {
404682,
},
["Quest Hand in [DNT]"] = {
404684,
},
["[DNT] Cheat to Phase 2"] = {
404686,
},
["[DNT] Kid hold sled"] = {
404693,
},
["(DNT) Start Conversation (To Dragon Nests)"] = {
404701,
},
["Appel de familier touché par le vide"] = {
404706,
},
["[DNT] Void Cosmetics"] = {
404714,
},
["Ebyssian Cleanup - Wrathion [DNT]"] = {
404716,
},
["Appel de familier touché par la rage"] = {
404717,
},
["[DNT] Rage Cosmetics"] = {
404718,
},
["[DNT] Squirrel Missile"] = {
404719,
},
["Ebyssian Cleanup - Sabellian [DNT]"] = {
404720,
},
["Knockback + 1 sec stun Self  [DNT]"] = {
404725,
},
["Frappes d’azur"] = {
404726,
},
["Dracthyr Bully Name Override [DNT]"] = {
404729,
},
["[DND] Forbidden Racing: Reach North Complete Credit"] = {
404730,
},
["[DND] Forbidden Racing: Reach 01 Complete Credit"] = {
404731,
},
["Courant ascendant soudain"] = {
404737,
405215,
406025,
407255,
407256,
},
["Barrage saumâtre"] = {
404738,
404739,
},
["Broyage du Cataclysme"] = {
404740,
},
["Aïeuuuh !"] = {
404742,
},
["Déluge d’ombre"] = {
404747,
404748,
404750,
},
["Aura de Fyrakka"] = {
404749,
},
["Instrument de vengeance"] = {
404752,
},
["Hurlement détonant"] = {
404754,
},
["Salve de flamme vivante"] = {
404756,
},
["Shimmermaw Trigger [DNT]"] = {
404761,
},
["Destroy [DNT]"] = {
404763,
413132,
1213650,
1235837,
1235838,
1235839,
},
["Motivation cupide"] = {
404764,
404802,
404804,
412656,
412657,
412658,
412660,
1242381,
1242382,
1242383,
1242384,
1242386,
},
["Feux d’Irion"] = {
404766,
404767,
},
["10.1 - Ch01 - D3 - Abandon Spell"] = {
404768,
},
["Frappe vide"] = {
404769,
},
["Cours intensif"] = {
404770,
404772,
404773,
404774,
404777,
404781,
404795,
},
["[DNT] Summon Flying Squirrel"] = {
404775,
},
["Charge d’exécution"] = {
404778,
404782,
404785,
405428,
},
["Protocole de reconstruction"] = {
404779,
404799,
},
["Terre broyée"] = {
404780,
404938,
404962,
},
["Fyrakka en approche"] = {
404790,
},
["[DNT] Cancel Release Snakes Button Aura"] = {
404791,
},
["Salve d’énergie"] = {
404807,
},
["[DNT] Invis Tyr"] = {
404810,
},
["[DNT] Ping Wrathion - Antechamber - First Hallway Conversation"] = {
404811,
},
["Chant terrifiant"] = {
404815,
},
["[DNT]Grant Effervesta Found Kill Credit"] = {
404816,
},
["[DNT] Ping Wrathion - Antechamber - Second Hallway Conversation"] = {
404817,
},
["Eau vive"] = {
404818,
404824,
404826,
404914,
404915,
},
["[DNT] Ping Sabellian - Drained Djaradin Found Conversation"] = {
404822,
},
["[DNT]Trigger Queen to Walk"] = {
404823,
},
["Gel stagnant"] = {
404831,
},
["[DNT] Root Self Cancel (Sabellian)"] = {
404832,
},
["Annihilation flamboyante"] = {
404833,
},
["Potion lumineuse puante"] = {
404840,
405832,
},
["Gather Evidence [DNT]"] = {
404842,
},
["[DNT] Ping Wrathion -  Upper Platform Entrance Staircase Conversation"] = {
404850,
},
["Résistance au vent"] = {
404853,
},
["Les dégâts augmentent l’aura de vitesse."] = {
404856,
},
["[DNT] Ping Wrathion - Lower Platform Staircase Conversation"] = {
404857,
},
["[DNT] Wind Resistance"] = {
404858,
},
["Porte-spores"] = {
404859,
405727,
405728,
405729,
405734,
},
["Belligerent Dracthyr Ping [DNT]"] = {
404860,
},
["Tempête de botterangs"] = {
404862,
404888,
404893,
404895,
},
["[DNT] Updraft Trigger"] = {
404887,
},
["Miroir de destin"] = {
404908,
412774,
413786,
},
["[DNT] Paint Pool"] = {
404918,
},
["Volée de geysers"] = {
404919,
404924,
404928,
404934,
},
["Devoir du capitaine"] = {
404922,
},
["Captain's Duty [DNT]"] = {
404926,
},
["Captain's Lament [DNT]"] = {
404927,
},
["Ailes d’ébène"] = {
404930,
},
["Rage du capitaine"] = {
404932,
},
["Poussée ascendante"] = {
404933,
},
["Verrou runique en améthyste"] = {
404937,
},
["[DNT]Conduit Stalker Visual Aura"] = {
404944,
},
["Choix de talent supplémentaire"] = {
404946,
},
["Déchirure dévastatrice"] = {
404947,
404951,
404978,
404979,
404980,
404981,
404982,
},
["Plan de lave"] = {
404950,
},
["Invocation du chercheur en chef Sytorian"] = {
404952,
},
["[DNT] Ping Wrathion - Talonstalker Kavia Conversation"] = {
404953,
},
["[DNT] Root Self Cancel (Wrathion)"] = {
404956,
},
["[DNT] Ping Kavia - Talonstalker Kavia Conversation"] = {
404963,
},
["Annuler le tremblement de tous les personnages-joueurs"] = {
404964,
},
["[DNT] Salute Cancel (Talonstalker Kavia)"] = {
404965,
},
["[DNT] Throw Rock Vehicle"] = {
404968,
},
["Lancer un fragment d’imprégnateur"] = {
404970,
},
["[DNT] Infuser Shard Impact"] = {
404971,
},
["Burst [DNT]"] = {
404974,
},
["[DNT] Cancel Rock Vehicle Aura"] = {
404976,
},
["Temps de recharge du Zappeur-Gazier"] = {
404984,
},
["Activation de totem"] = {
404989,
404991,
404992,
404993,
},
["Captain's Demise [DNT]"] = {
404994,
404997,
404999,
},
["Step 2A1 - Destroy Fire Portal Clue Conversation"] = {
405000,
},
["Step 2B - Grand Fire Portal Destroy Clue Conversation"] = {
405002,
},
["Aspilimon 2000"] = {
405006,
405032,
405038,
405054,
405104,
405190,
405200,
405217,
},
["Invocation de Voraxian"] = {
405007,
},
["Tirer le cerf-volant"] = {
405015,
},
["[DNT] Pull Kite Beam"] = {
405017,
},
["Courroux de l’ordre"] = {
405020,
},
["[DNT] Shaman Elemental Totem Vis"] = {
405021,
},
["Channel: Shadowlava [DNT]"] = {
405028,
},
["[DNT] Kite Explode"] = {
405035,
},
["[DNT] Kite Missile - 001"] = {
405039,
},
["Ascension ardente"] = {
405040,
405041,
},
["Essence instable"] = {
405042,
405063,
405074,
405077,
407327,
407452,
407499,
408462,
408486,
408559,
412045,
413550,
1232577,
1232578,
1292506,
},
["Jet d’ombreflamme"] = {
405043,
405048,
},
["[DNT] Kite Missile - 002"] = {
405045,
},
["[DNT] Kite Missile - 003"] = {
405046,
},
["[DNT] Kite Missile - 004"] = {
405047,
},
["[DNT] Summon Wood Piece"] = {
405051,
},
["Aberrus Entrance RP Conversation Scene 5"] = {
405052,
},
["Test Spell - DJT"] = {
405053,
},
["Aberrus Entrance RP Conversation Scene 6"] = {
405060,
},
["Noyau élémentaire assombri"] = {
405064,
},
["Cœur d’orbe bourdonnant"] = {
405066,
405211,
},
["Pouvoir débordant"] = {
405069,
405189,
405191,
1223650,
1223651,
1223663,
1225204,
1232112,
1232473,
1251892,
1252936,
},
["Area Trigger: Player Placement [DNT]"] = {
405071,
},
["Auréole d’ombreflamme"] = {
405076,
405764,
405765,
405766,
406753,
406764,
406770,
},
["Couvre-chef pourrissant"] = {
405081,
},
["Ombre rémanente"] = {
405083,
405084,
},
["Rune fumante"] = {
405091,
406144,
406165,
411738,
411739,
},
["Eau curative"] = {
405097,
},
["[DNT] Play Scene - Raid Finale"] = {
405106,
412925,
},
["Chance de l’invocateur"] = {
405107,
405149,
405150,
405151,
405152,
405153,
405154,
405155,
405156,
405157,
405158,
405159,
405160,
405161,
405170,
405172,
405173,
405174,
405175,
405176,
405178,
405179,
405180,
405181,
405182,
405183,
},
["Bouclier de cautérisation"] = {
405109,
},
["Maléfice crustacé"] = {
405115,
405122,
405137,
405143,
405283,
406675,
},
["Soins de cautérisation"] = {
405116,
},
["Transfert givré"] = {
405117,
},
["[DNT] Raid Finale Rewatch Complete"] = {
405119,
},
["Gisement de sérévite métamorphique"] = {
405120,
},
["Gisement de draconium métamorphique"] = {
405121,
},
["Hochenblume diaprée"] = {
405123,
},
["Pavot à bulle diapré"] = {
405124,
},
["Saxifrage diaprée"] = {
405126,
},
["Écorce tordue diaprée"] = {
405127,
},
["Surcharge de gisement métamorphique"] = {
405131,
405140,
},
["Surcharge d’herbe diaprée"] = {
405134,
},
["Sens de chien de guerre"] = {
405136,
},
["Generic Aura"] = {
405139,
423908,
423909,
424991,
426791,
426792,
426794,
1226686,
1226687,
1226688,
1227008,
1227015,
},
["[DNT] Critter Ping"] = {
405144,
},
["[DNT] Summon Chilled Squirrel"] = {
405145,
},
["Test Spell 1 [DNT]"] = {
405162,
415420,
1223653,
1231365,
},
["[DNT] Ping Sabellian - Djaradin Killed"] = {
405164,
},
["Noyau élémentaire de poche"] = {
405165,
},
["Fixation fatale"] = {
405166,
},
["Explosion de noyau élémentaire assombri"] = {
405167,
},
["[DNT] Ping Wrathion - Before Final Room Conversation"] = {
405177,
},
["[DNT] Cosmetic State Dead"] = {
405186,
449719,
},
["[DNT] Play Scene - The Choosing"] = {
405188,
},
["[DNT] Portal Effect: Seat of the Aspects"] = {
405192,
},
["Portail : siège des Aspects"] = {
405193,
},
["[DNT] Unstable Eruption"] = {
405195,
},
["[DNT] Credit: Portal taken to the Seat of the Aspects"] = {
405196,
},
["Intensification du bourdonnement"] = {
405197,
},
["Orbe activé"] = {
405201,
405202,
},
["Ours empaillé"] = {
405203,
405204,
},
["Montures carrées"] = {
405205,
},
["[DNT] Mouse on Head"] = {
405208,
},
["[DNT] Intruders Become Aggressive (BRS)"] = {
405224,
},
["Adaptabilité sporiférique"] = {
405226,
405232,
406793,
406795,
},
["[DNT]Banish Nevroll"] = {
405234,
},
["Transformation du Dragon"] = {
405237,
},
["Sytorian Death [DNT]"] = {
405239,
},
["Teleport to Reorient Player [DNT]"] = {
405254,
},
["Orb Visibility [DNT]"] = {
405258,
},
["Voraxian and Veritistrasz [DNT]"] = {
405259,
},
["Portail d’accès antique : confins Interdits"] = {
405260,
},
["Faveur du Dracaret"] = {
405261,
},
["Cancel Envoy Rep Buffs [DND]"] = {
405262,
},
["Faveur d’Iskaara"] = {
405263,
},
["Faveur de Maruukaï"] = {
405264,
},
["Faveur de Valdrakken"] = {
405265,
},
["Kill Credit: Shadowflame Spark [DNT]"] = {
405270,
},
["Pêche dans la cuve répugnante"] = {
405274,
},
["Pêche dans la cuve"] = {
405275,
},
["Faisceau des arcanes"] = {
405281,
405306,
405315,
405341,
},
["Libération des chuchotements"] = {
405282,
},
["Couic, couic !"] = {
405288,
},
["Dummy Channel Aura [DNT]"] = {
405294,
},
["Crabby Totem Spawn [DNT]"] = {
405297,
405298,
405299,
},
["Invocation de cuve répugnante"] = {
405301,
},
["Patroclosa Dutiful Ping [DNT]"] = {
405302,
},
["s"] = {
405304,
},
["Érima rejoint la conversation"] = {
405308,
},
["Phase: Not in Combat [DNT]"] = {
405309,
1218437,
},
["Renforcement totémique"] = {
405313,
},
["Squishable Aura [DNT]"] = {
405318,
},
["Ping des passagers 1 et 2"] = {
405323,
},
["Sombre virtuosité"] = {
405327,
},
["Pièces de lancer"] = {
405328,
},
["Malveillance avivée"] = {
405330,
},
["Protection des mers"] = {
405331,
},
["Renforcement de pierre primordiale"] = {
405335,
},
["Hold Shield [DNT]"] = {
405338,
},
["Tauren Name Change [DNT]"] = {
405339,
},
["Vipère de roche agressive"] = {
405342,
405344,
},
["Centaur Name Change [DNT]"] = {
405343,
},
["Bâton d’Azuregos"] = {
405346,
},
["Imprégnation d’émeraude"] = {
405351,
405352,
},
["Drop Shield [DNT]"] = {
405354,
},
["Habits du Vol draconique noir"] = {
405356,
},
["Scout Ping [DNT]"] = {
405357,
},
["Volez haut !"] = {
405358,
},
["Lanceable [DNT]"] = {
405369,
405370,
1218595,
1218596,
1264504,
1264507,
},
["Arcane Appearance (DNT)"] = {
405373,
},
["Marquer les quêtes et ignorer la campagne"] = {
405374,
},
["[DNT] Ground Shadow Aura"] = {
405376,
},
["Abaissement de la chaîne"] = {
405377,
405379,
405380,
405384,
405386,
405387,
405399,
405400,
405401,
405402,
405403,
405404,
},
["Téléportation vers les confins Interdits"] = {
405381,
},
["Patroclosa Guilty Ping [DNT]"] = {
405382,
},
["Contamination d’ombreflamme"] = {
405394,
406779,
406780,
},
["Rage insatiable"] = {
405407,
438041,
},
["Halo vert"] = {
405408,
},
["[DNT] Mushroom Visual"] = {
405411,
414597,
},
["Totem de jet d’eau"] = {
405417,
405647,
406756,
406759,
},
["Projection aqueuse"] = {
405419,
},
["Imprégnation écarlate"] = {
405420,
405421,
},
["Siphon des éléments"] = {
405424,
},
["Chapter Skip Prompt (DNT)"] = {
405429,
405585,
},
["Déflagration obscure"] = {
405437,
405458,
405630,
407293,
},
["Destruction tactique"] = {
405438,
405439,
406202,
406205,
406206,
406207,
406354,
406356,
406361,
406457,
406512,
406678,
413378,
},
["Portail de téléportation"] = {
405442,
405443,
405445,
406803,
406808,
406810,
407306,
407307,
407308,
},
["Imprégnation temporelle"] = {
405444,
405446,
},
["Imprégnation prismatique"] = {
405449,
405451,
},
["Imprégnation de pierre"] = {
405454,
405455,
},
["Pièges de feu draconique"] = {
405459,
405462,
405466,
405731,
405736,
406539,
406704,
406709,
409480,
411188,
417223,
417225,
417229,
},
["Régurgiter"] = {
405460,
},
["Saut 2"] = {
405463,
},
["Saut 3"] = {
405464,
},
["Saut 4"] = {
405465,
},
["Engagé dans la bataille"] = {
405468,
},
["Jeune ver de roche"] = {
405469,
},
["Rockworm Hatchling: Target Selector [DNT]"] = {
405472,
},
["Gauntlet Checker [DNT]"] = {
405475,
},
["Acid Spit: Target Selector [DNT]"] = {
405476,
},
["Lumière de rubis"] = {
405477,
},
["[DNT] Ambergrease Visual"] = {
405479,
},
["Soutien du Vol draconique vert"] = {
405480,
405481,
405489,
405495,
},
["S’abandonne à la corruption"] = {
405484,
406562,
},
["Vol draconique de rubis"] = {
405487,
},
["[DNT]Deactivate All Dragonfire Traps"] = {
405488,
},
["[DNT] Disintegrate"] = {
405494,
},
["Lumière d’obsidienne"] = {
405496,
},
["Vol draconique noir"] = {
405498,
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
["Choisir Rosie"] = {
405506,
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
["Totem de foyer morqut"] = {
405521,
},
["Evoker Preservation 10.1 Class Set 4pc"] = {
405522,
},
["Choisir Limon"] = {
405523,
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
["Choisir Gregg"] = {
405529,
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
["Monk Windwalker 10.1 Class Set 4pc"] = {
405544,
411375,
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
["Ensemble de classe de paladin Vindicte 10.1 (2 pièces)"] = {
405549,
},
["Ensemble de classe de paladin Vindicte 10.1 (4 pièces)"] = {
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
["Ensemble de classe de guerrier Armes 10.1 (2 pièces)"] = {
405577,
},
["Ensemble de classe de guerrier Armes 10.1 (4 pièces)"] = {
405578,
410191,
},
["Ensemble de classe de guerrier Fureur 10.1 (2 pièces)"] = {
405579,
},
["Ensemble de classe de guerrier Fureur 10.1 (4 pièces)"] = {
405580,
},
["Ensemble de classe de guerrier Protection 10.1 (2 pièces)"] = {
405581,
},
["Ensemble de classe de guerrier Protection 10.1 (4 pièces)"] = {
405582,
},
["Invocation de Rosie"] = {
405583,
405584,
},
["Invocation de Gregg"] = {
405587,
405588,
},
["Invocation de Limon"] = {
405589,
405590,
},
["Lumière verdoyante"] = {
405594,
},
["Débordement de magma"] = {
405595,
405596,
405675,
405676,
405678,
405679,
405689,
405690,
405691,
},
["Vol draconique vert"] = {
405598,
},
["Lumière azur"] = {
405604,
},
["[DNT] Start Taxi Path"] = {
405605,
},
["Vol draconique azur"] = {
405606,
},
["Juge, juré et bourreau"] = {
405607,
406157,
453433,
1253174,
1253175,
},
["Résonance d’émeraude mineure"] = {
405608,
},
["Lumière de bronze"] = {
405609,
},
["Vol draconique de bronze"] = {
405610,
},
["Résonance d’azur mineure"] = {
405611,
},
["Résonance de bronze mineure"] = {
405612,
},
["Résonance de rubis mineure"] = {
405613,
},
["Pièce ciblée"] = {
405614,
},
["Résonance d’obsidienne mineure"] = {
405615,
},
["Fureur d’Ignara"] = {
405618,
406585,
},
["Black Dragonflight Cover [DNT]"] = {
405624,
},
["Hurleciel"] = {
405625,
},
["Panier à œufs"] = {
405628,
},
["Déployer le Hurleciel"] = {
405629,
},
["Rage tempétueuse"] = {
405632,
},
["Vol à dos de Dragon stup-œuf-iant"] = {
405634,
},
["Parchemin de perception du reliquaire"] = {
405637,
},
["Essence de divination"] = {
405638,
},
["Cristal de divination d’azur"] = {
405639,
},
["Combustion obscure"] = {
405640,
},
["Crépuscule incendiaire"] = {
405641,
405642,
405643,
},
["Chaleur enveloppante"] = {
405644,
405645,
},
["Parure illusoire : spores"] = {
405650,
405658,
},
["Cendre"] = {
405654,
405655,
},
["Marquer les quêtes et ignorer la campagne – Un couvoir divisé"] = {
405662,
},
["Téléportation vers les confins Interdits (village de Morqut)"] = {
405664,
},
["Brasier flamboyant"] = {
405665,
408097,
408201,
},
["ICR - Fire Channeling"] = {
405666,
},
["Create Test Ring Test"] = {
405667,
},
["Haine immuable"] = {
405670,
405681,
405685,
},
["Désertion"] = {
405692,
1313593,
},
["Ordre : éruption"] = {
405693,
405694,
},
["Vrille"] = {
405697,
405701,
405767,
405831,
407737,
407742,
407743,
1290883,
1290885,
1290888,
1290889,
},
["Vérification des personnages-joueurs – 100 mètres – vérification de canalisation"] = {
405700,
},
["Ombreflamme tourbillonnante"] = {
405702,
405704,
405709,
},
["Objet à proximité"] = {
405703,
405725,
},
["[DNT] Kill Credit: Nest Pieces"] = {
405706,
405710,
405711,
405712,
405713,
},
["Présent de To’no"] = {
405714,
},
["Poudre extinctrice en main"] = {
405715,
},
["Lancer de poudre extinctrice"] = {
405716,
},
["Jarre de gravier"] = {
405718,
},
["Boule puante flairane"] = {
405719,
405724,
405749,
405762,
},
["Embrasement !"] = {
405720,
406914,
},
["Briser la pierre primordiale"] = {
405721,
405774,
405777,
405906,
408818,
},
["Bases de la monte de tatou"] = {
405722,
},
["Accélération vers l’avant"] = {
405723,
408096,
408661,
},
["Moteurs vrombissants"] = {
405726,
},
["Offrir des bijoux hakkaris argentés"] = {
405730,
},
["Offrir des bijoux hakkaris dorés"] = {
405732,
},
["Offrir des bijoux hakkaris bronze"] = {
405733,
},
["Cannon Spawns [DNT]"] = {
405735,
405740,
405741,
405742,
405743,
405744,
405745,
},
["Inversion de pétrification"] = {
405737,
},
["Offrir des bijoux hakkaris violets"] = {
405738,
},
["Offrir des bijoux hakkaris orange"] = {
405739,
},
["Enchantement d’œuf"] = {
405747,
},
["Éclosion d’œuf"] = {
405750,
},
["[DNT] Alexstrasza Advice Script"] = {
405753,
},
["Accélération enroulée"] = {
405754,
},
["Bond impulsif"] = {
405755,
407755,
},
["Lumière profonde"] = {
405757,
},
["Bordée de bananes"] = {
405760,
405769,
405770,
406480,
406564,
406565,
406569,
406571,
406572,
406576,
406577,
406578,
406579,
406580,
406582,
406611,
406612,
406613,
406614,
406615,
406616,
406617,
406618,
406620,
406621,
406622,
406623,
406624,
406625,
406626,
406627,
406628,
406629,
406630,
406631,
406632,
406633,
},
["Piété du gardien des Titans"] = {
405761,
},
["[DNT] Enable Dark Whispers"] = {
405771,
},
["[DNT] Enable Twisted Earth"] = {
405772,
},
["[DNT] Enable Calamitous Strike"] = {
405773,
},
["[DNT] Enable Sweeping Shadows"] = {
405775,
},
["[DNT] Enable Touch of Corruption"] = {
405776,
},
["[DNT] Enable Sunder Reality"] = {
405779,
},
["[DNT] Enable Quaking Fissure"] = {
405781,
},
["Carrying Body [DNT]"] = {
405782,
},
["Maturation accélérée"] = {
405783,
},
["Désarçonnement !"] = {
405784,
},
["[DNT] Enable Umbral Annihilation"] = {
405785,
},
["4 feux"] = {
405786,
},
["3 feux"] = {
405787,
},
["2 feux"] = {
405788,
},
["Ça pue !"] = {
405789,
},
["Ping de disparition"] = {
405791,
448153,
},
["Blue Dragonflight Cover [DNT]"] = {
405792,
},
["1 feu"] = {
405793,
},
["Bronze Dragonflight Cover [DNT]"] = {
405794,
},
["Éveil de mammouth"] = {
405795,
},
["Green Dragonflight Cover [DNT]"] = {
405796,
},
["Summon Boarders [DNT]"] = {
405797,
},
["Chest Cover [DNT]"] = {
405800,
},
["Bâton de garde-spore"] = {
405803,
},
["Extraire la pierre primordiale"] = {
405805,
406002,
},
["Kaboom! (DNT)"] = {
405806,
},
["Leçons de Shaohao – colère"] = {
405807,
},
["Leçons de Shaohao – doute"] = {
405808,
},
["Leçons de Shaohao – peur"] = {
405809,
},
["Leçons de Shaohao – désespoir"] = {
405810,
},
["[DNT] Disperse Shadowflame"] = {
405811,
405895,
},
["Animation de golems"] = {
405812,
405816,
405877,
405878,
408194,
},
["Sombre prédiction de Sayge"] = {
405815,
},
["[DNT] Ring Visual"] = {
405818,
},
["Entaille chargée"] = {
405824,
1236348,
},
["Éruption du conduit"] = {
405828,
},
["Souffle d’ombreflamme"] = {
405829,
405830,
406368,
406369,
410223,
410225,
418468,
418469,
420242,
420244,
420245,
420994,
421925,
429866,
448564,
448566,
449443,
449494,
1291519,
},
["[DNT] Whelp - Bronze"] = {
405836,
},
["[DNT] Whelp - Blue"] = {
405837,
},
["[DNT] Whelp - Green"] = {
405838,
},
["[DNT] Whelp - Red"] = {
405839,
},
["[DNT] Totem Despawn"] = {
405841,
413722,
},
["Invocation de jarre de gravier"] = {
405842,
411946,
411968,
411970,
411971,
},
["Invocation d’une jarre"] = {
405843,
},
["[DNT] Whelp Daycare - Whelp Racing - Bronze - Launch (OJF)"] = {
405844,
},
["[DNT] Whelp Daycare - Whelp Racing - Blue - Launch (OJF)"] = {
405845,
},
["[DNT] Whelp Daycare - Whelp Racing - Green - Launch (OJF)"] = {
405846,
},
["Transmutation : dracothyste"] = {
405847,
},
["[DNT] Whelp Daycare - Whelp Racing - Red - Launch (OJF)"] = {
405848,
},
["Gagner une première feuille"] = {
405852,
},
["Jeton offert"] = {
405853,
},
["[DNT] Has Thrown Jar of Gravel Recently"] = {
405855,
},
["Compliments"] = {
405857,
},
["Taming the Elderwing [DNT]"] = {
405858,
},
["Give Need to Self + Emote [DNT]"] = {
405859,
406107,
},
["Egg Basket WD"] = {
405864,
},
["Egg Basket VD"] = {
405865,
},
["Egg Basket PD"] = {
405866,
},
["Verser l’eau"] = {
405872,
},
["[DNT] Periodic Summon"] = {
405875,
},
["Chaudron d’extrait de putrescence"] = {
405879,
405892,
},
["Jump Aura [DNT]"] = {
405880,
405881,
},
["Activation de piège de feu draconique"] = {
405883,
405884,
405886,
405891,
405912,
405919,
406130,
411125,
},
["[DNT] Fire Spot"] = {
405885,
},
["Tourbillon de marée"] = {
405893,
456320,
},
["Flammes frémissantes"] = {
405894,
},
["Rolling Out End Callout (DNT)"] = {
405897,
},
["Invocation d’Agrul"] = {
405898,
405899,
407152,
407153,
408819,
408820,
},
["Persii"] = {
405901,
},
["[DNT] Summon Area Denial"] = {
405903,
},
["[DNT] Periodic Summon Area Denial"] = {
405904,
},
["Bouillie collante"] = {
405905,
},
["Vue éolienne"] = {
405907,
},
["Rooted (DNT)"] = {
405910,
},
["Create Phial of Elemental Chaos Q1 (DNT)"] = {
405916,
},
["Barrage ignoble"] = {
405917,
405921,
405922,
},
["Implosion ardente"] = {
405918,
},
["[DNT]Golem Dissolve In"] = {
405928,
},
["Calcification"] = {
405930,
},
["La riposte"] = {
405931,
},
["[DNT] Smelly Location Visual"] = {
405932,
},
["Create Sheridon Hastle Effects  [DNT]"] = {
405935,
},
["Ruse de Socrethar"] = {
405936,
},
["Matrice d’entraînement des Titans V"] = {
405937,
},
["Descente bouillonnante"] = {
405940,
405961,
406059,
},
["Cisaille temporelle"] = {
405944,
406408,
},
["Contrecoup temporel"] = {
405946,
406100,
429363,
},
["Descente hurlante"] = {
405948,
},
["Perturbation de protections"] = {
405949,
},
["Technique sargereï"] = {
405955,
},
["Désactivation de piège de feu draconique"] = {
405956,
},
["Flame Trail [DNT]"] = {
405958,
},
["[DNT] Bronk ride cart"] = {
405959,
},
["Souffle de terre"] = {
405962,
},
["[DNT] Rare Announce"] = {
405964,
405973,
405975,
405978,
405979,
405980,
405981,
405982,
405983,
405984,
405985,
405986,
405987,
405988,
405989,
405990,
},
["Fragments d’éon"] = {
405965,
405968,
405970,
406179,
},
["Abandon (DNT)"] = {
405966,
406117,
406181,
408456,
409336,
409407,
457960,
1290778,
},
["Saut ailé"] = {
405967,
},
["Blocage d’écailles"] = {
405969,
},
["S’entraîner avec Amythora"] = {
405972,
},
["Sac de composants crin-d’hiver fait patte"] = {
405974,
},
["[DNT] Unearthed Smelly Visual"] = {
405977,
406037,
406039,
406040,
406048,
407626,
},
["[DNT] Carrying Sack"] = {
405991,
465013,
},
["Create Charged Phial of Alacrity Q1 (DNT)"] = {
406003,
},
["Create Phial of Tepid Versatility Q2 (DNT)"] = {
406004,
},
["Create Phial of the Eye in the Storm Q2 (DNT)"] = {
406005,
},
["Create Phial of Still Air Q2 (DNT)"] = {
406006,
},
["Create Phial of Icy Preservation Q2 (DNT)"] = {
406007,
},
["Create Iced Phial of Corrupting Rage Q2 (DNT)"] = {
406008,
},
["Create Phial of Charged Isolation Q2 (DNT)"] = {
406009,
},
["Create Phial of Static Empowerment Q2 (DNT)"] = {
406010,
},
["Create Phial of Glacial Fury Q2 (DNT)"] = {
406011,
},
["Create Phial of Elemental Chaos Q2 (DNT)"] = {
406012,
},
["Create Charged Phial of Alacrity Q2 (DNT)"] = {
406013,
},
["Create Phial of Tepid Versatility Q3 (DNT)"] = {
406014,
},
["Create Phial of the Eye in the Storm Q3 (DNT)"] = {
406015,
},
["Create Phial of Still Air Q3 (DNT)"] = {
406016,
},
["Create Phial of Icy Preservation Q3 (DNT)"] = {
406017,
},
["Create Iced Phial of Corrupting Rage Q3 (DNT)"] = {
406018,
},
["Create Phial of Charged Isolation Q3 (DNT)"] = {
406019,
},
["Create Phial of Static Empowerment Q3 (DNT)"] = {
406020,
},
["Create Phial of Glacial Fury Q3 (DNT)"] = {
406021,
},
["Create Phial of Elemental Chaos Q3 (DNT)"] = {
406022,
},
["Create Charged Phial of Alacrity Q3 (DNT)"] = {
406023,
},
["Air Rune [DNT]"] = {
406028,
},
["Rune Lock Aura Ping [DNT]"] = {
406029,
},
["Rune Lock Aura Clear All [DNT]"] = {
406030,
406063,
},
["Chute de rocher"] = {
406031,
406035,
406667,
406683,
},
["Trousse de joaillerie primordiale"] = {
406032,
},
["[DNT] Shell"] = {
406033,
},
["Enclume primordiale"] = {
406034,
},
["Destruction de rocher"] = {
406036,
406038,
},
["Sables nourrissants"] = {
406041,
406043,
406054,
},
["[DNT] Activate"] = {
406042,
},
["[DNT] Trigger VFX"] = {
406044,
406060,
},
["Earth Rune [DNT]"] = {
406045,
},
["Fire Rune [DNT]"] = {
406046,
},
["Water Rune [DNT]"] = {
406047,
},
["Attaque de ver de roche"] = {
406049,
},
["[DNT] Fire Storm Boss Cosmetic Idle"] = {
406050,
},
["[DNT] Wind Gust"] = {
406051,
},
["[DNT] Smelly Location Agrul Ping"] = {
406052,
},
["Invocation d’un kifouette"] = {
406053,
},
["Wounded [DNT]"] = {
406056,
410173,
},
["[DNT] Totem Summon"] = {
406070,
},
["[DNT] Summon Weekly (ZCS)"] = {
406071,
},
["[DNT] Summon Bogg (ZCS)"] = {
406072,
},
["Vers le haut"] = {
406073,
406074,
},
["Dig Complete - ALL [DNT]"] = {
406075,
},
["Trouvé dans l’espace"] = {
406076,
},
["Cor de bataille en obsidienne"] = {
406077,
},
["Bases du Hurleciel"] = {
406079,
},
["Ascension rapide"] = {
406080,
},
["Tenir la position"] = {
406081,
},
["Déployer les ailes du planeur"] = {
406082,
},
["[DNT] Launch Quest: Heritage Armors"] = {
406085,
},
["Apaisement du loup"] = {
406087,
406088,
406090,
406096,
413257,
},
["Air Marker [DNT]"] = {
406089,
},
["Earth Marker [DNT]"] = {
406091,
},
["Fire Marker [DNT]"] = {
406092,
},
["Water Marker [DNT]"] = {
406093,
},
["Renforcement de plume"] = {
406094,
},
["Rune Lock Aura Set Up [DNT]"] = {
406097,
},
["[DNT] Consume Buff"] = {
406099,
},
["Ping de déplacement d’Agrul"] = {
406103,
},
["Creuser ici !"] = {
406104,
},
["Drogbar serviable"] = {
406105,
},
["Chaudron de flasques draconiques"] = {
406106,
},
["Écu d’ombreflamme de Dragonnet enchanté"] = {
406108,
},
["Azuregos Arrives (DNT)"] = {
406115,
},
["[DNT] Tracking Quest: Human Heritage"] = {
406118,
},
["[DNT] Tracking Quest: Orc Heritage"] = {
406119,
},
["Puissance des Titans"] = {
406120,
},
["[DNT] Tracking Quest: Goblin Heritage"] = {
406121,
},
["[DNT] Tracking Quest: Worgen Heritage"] = {
406122,
},
["[DNT] Tracking Quest: Tauren Heritage"] = {
406123,
},
["[DNT] Tracking Quest: Gnome Heritage"] = {
406126,
},
["[DNT] Tracking Quest: Blood Elf Heritage"] = {
406127,
},
["[DNT] Tracking Quest: Dwarf Heritage"] = {
406128,
},
["Illusion horrifique"] = {
406133,
},
["[DNT] Loot Specialist Spawn Visual"] = {
406134,
},
["Cocon de chi"] = {
406139,
406220,
432772,
451299,
1260681,
},
["Butin volé !"] = {
406142,
473536,
},
["Inspection du butin"] = {
406143,
473535,
},
["Explosion d’ombrelave"] = {
406145,
406332,
406333,
456711,
},
["KC: Papers 1 [DNT]"] = {
406148,
},
["KC: Papers 2 [DNT]"] = {
406149,
},
["KC: Papers 3 [DNT]"] = {
406150,
},
["Flammes funestes"] = {
406151,
406152,
406153,
406322,
406851,
408857,
},
["Cœur du croisé"] = {
406154,
},
["Enseignements de la Lumière"] = {
406156,
},
["Auxiliaire divin"] = {
406158,
408386,
},
["Vortex de lave"] = {
406160,
406321,
},
["[DND] Forbidden Racing: Reach 02 Complete Credit"] = {
406166,
},
["[DND] Forbidden Racing: Reach 03 Complete Credit"] = {
406167,
},
["[DND] Forbidden Racing: Reach 04 Complete Credit"] = {
406168,
},
["[DND] Forbidden Racing: Reach 05 Complete Credit"] = {
406169,
},
["[DND] Forbidden Racing: Reach 06 Complete Credit"] = {
406170,
},
["[DND] Kill Credit: Above Easy"] = {
406171,
},
["Appareil photo de catalogage du Dracaret"] = {
406174,
406175,
406176,
},
["Entaille temporelle"] = {
406183,
},
["[DNT] Talking Head Conversation Step 1"] = {
406184,
},
["Protection d’ombreflamme"] = {
406201,
},
["[DNT] Air Storm Boss Cosmetic Idle"] = {
406203,
},
["[DNT] Talking Head Conversation Step 2"] = {
406204,
406216,
},
["Lance de vent"] = {
406209,
},
["Fleur de soins"] = {
406210,
},
["[DNT] Talking Head Conversation Step 20"] = {
406211,
},
["Renfort d’armure diapré"] = {
406214,
},
["Jaillissement de soins"] = {
406217,
},
["Pierres-écailles adaptatives"] = {
406219,
406921,
406927,
406928,
},
["Scene Over [DNT]"] = {
406223,
406239,
406245,
},
["Arfus"] = {
406225,
},
["[DNT] Water Storm Boss Cosmetic Idle"] = {
406230,
},
["Bone Attachment Aura [DNT]"] = {
406232,
},
["[DNT] Scenario Abandon"] = {
406235,
},
["[DNT] Abandon HAO Q01 Clean-up"] = {
406236,
},
["Spores de putréfaction persistante"] = {
406244,
407087,
407090,
},
["S1 - Battle RP Starts, Boss Conversation"] = {
406249,
},
["Ombreflamme agitée"] = {
406251,
406254,
406889,
412547,
},
["Evidence Marker [DNT]"] = {
406256,
},
["Garde-épaules couverts de spores"] = {
406266,
},
["Garde-bras en dracothyste adaptatifs"] = {
406267,
},
["[DNT] Whelp Tag Aura"] = {
406270,
},
["[DNT] Tag Perimeter"] = {
406271,
},
["Fuite de Dragonnet"] = {
406274,
406602,
},
["Pièce d’armure trempée dans l’ombreflamme"] = {
406275,
},
["[DNT] Summon Obsidian Hatchling"] = {
406277,
},
["On World Loot Object Click"] = {
406278,
},
["[DNT] Feeding"] = {
406281,
407333,
407334,
407335,
407336,
},
["Explosion onirique"] = {
406282,
406288,
418095,
418113,
418114,
433832,
433850,
1246652,
},
["Bûcher de ruine"] = {
406283,
406360,
},
["Charged Whirl [DNT]"] = {
406285,
406339,
},
["[DNT] Endless Recompense"] = {
406290,
},
["[DNT] Lose/Gain Clothes Sound"] = {
406292,
},
["Placement obtenu"] = {
406293,
},
["Application de renfort d’armure diapré"] = {
406295,
406298,
406299,
},
["Create Circle [DNT]"] = {
406296,
},
["Puissance de feu draconique"] = {
406309,
},
["Délice fruité dracthyr"] = {
406312,
410188,
},
["[DNT] Djaradin Elder Energy Color Override"] = {
406316,
},
["En train de griller"] = {
406319,
406821,
},
["[DNT]Djaradin Elder Energy Power Up Visual"] = {
406320,
},
["Portal Detonation [DNT]"] = {
406323,
406340,
},
["[DNT] Cancel Terrified!"] = {
406325,
},
["Portal 01 Scene [DNT]"] = {
406327,
406462,
},
["Portal 02 Scene [DNT]"] = {
406328,
406463,
},
["Portal 03 Scene [DNT]"] = {
406329,
406464,
},
["Ancestor Ghost Visual"] = {
406331,
},
["Q04 - Ashes on Fire"] = {
406335,
412518,
},
["[DNT] Earth Storm Boss Cosmetic Idle"] = {
406337,
},
["[DNT] Summon Azure Hatchling"] = {
406341,
},
["Fin sinistre"] = {
406346,
406347,
406352,
},
["Chaînes des oubliés"] = {
406348,
406376,
},
["Cœur de wyrm"] = {
406349,
406359,
},
["[DNT] DEBUG - Break Chain"] = {
406353,
},
["Totem Missiles [DNT]"] = {
406355,
406379,
},
["Salve d’ombreflammes"] = {
406366,
},
["[DNT] DEBUG - Ignara Flight Paths"] = {
406371,
},
["Selon sa volonté"] = {
406378,
},
["Maîtrise : marcheur du temps"] = {
406380,
},
["Créer une étincelle d’ombreflamme"] = {
406381,
},
["Core Beams [DNT]"] = {
406386,
},
["[DNT] Summon Emerald Hatchling"] = {
406387,
},
["[DNT] Summon Bronze Hatchling"] = {
406388,
},
["[DNT] Summon Ruby Hatchling"] = {
406389,
},
["Agilité de dérive"] = {
406392,
},
["[DNT] Elemental Projection Despawn Visual"] = {
406394,
},
["Traqueur de récompense d’objectif public"] = {
406397,
406443,
406444,
406445,
406446,
406447,
},
["Zone de puissance d’azur"] = {
406399,
},
["[DNT] Ping Sabellian - First Djaradin Freed"] = {
406402,
},
["[DNT] Helped Moth"] = {
406403,
},
["Défenses olfactives"] = {
406404,
406405,
406406,
406407,
},
["[DNT] Choose Fire"] = {
406409,
},
["[DNT] Choose Air"] = {
406410,
},
["[DNT] Choose Earth"] = {
406411,
},
["[DNT] Choose Water"] = {
406412,
},
["Écu d’ombreflamme de wyrm enchanté"] = {
406413,
},
["Puissance d’azur"] = {
406414,
},
["Particules d’oubli"] = {
406416,
406427,
406428,
},
["Remove Fruit Aura [DNT]"] = {
406417,
},
["Écu d’ombreflamme d’Aspect enchanté"] = {
406418,
},
["Tombeau de larmes"] = {
406423,
406426,
},
["Impact écrasant"] = {
406431,
406806,
},
["[DNT] Balloon Ride End"] = {
406437,
},
["Sacoche de spores guérisseuses"] = {
406442,
406448,
406823,
},
["Rations de steak fumé"] = {
406450,
},
["Remove Meat Aura [DNT]"] = {
406451,
},
["Festin exceptionnel de Rommen"] = {
406453,
},
["Essence volatile"] = {
406454,
406455,
406460,
1248980,
},
["Remove Feast Aura [DNT]"] = {
406456,
},
["Encens de l’amitié"] = {
406459,
},
["Élimination d’intrus"] = {
406467,
406848,
},
["10.1 Campaign - Ch2 - Q1 - Kill Credit - Talk to Sabellian and Wrathion (YGR)"] = {
406469,
},
["Soleil de trou noir"] = {
406472,
406473,
406474,
406475,
406482,
406486,
406503,
406654,
406658,
406665,
406668,
406672,
406673,
411679,
},
["Armure écarlate"] = {
406476,
},
["Encensoir de l’amitié"] = {
406477,
},
["Bonds voraces"] = {
406478,
406493,
406499,
406500,
},
["Set Health 50%, No Regen - Self [DNT]"] = {
406483,
},
["Encouragement complice"] = {
406485,
406542,
},
["Affection complice"] = {
406487,
406496,
406553,
},
["Colère complice"] = {
406488,
406584,
},
["Nourriture complice"] = {
406489,
406548,
},
["Lance-bananes"] = {
406495,
},
["[DNT] Summoned Hozen Pirate Cosmetic Aura"] = {
406501,
},
["Handy Stalactite [DND]"] = {
406502,
407481,
},
["10.1 Campaign -  Ch2 - Q1 - Kill Credit - Kickoff conversation"] = {
406505,
},
["[DNT] Enable P3 Tank Combo"] = {
406509,
},
["Coalescence arcanique"] = {
406510,
},
["[DNT] Have Stolen"] = {
406515,
},
["Failles effroyables"] = {
406516,
407196,
407198,
407199,
407200,
},
["Faille effroyable"] = {
406517,
406525,
406526,
407046,
411926,
},
["[DNT] Wave Event Area Trigger Aura"] = {
406520,
447069,
464151,
1288039,
1288148,
1288352,
1288426,
1295801,
1295802,
},
["[DND] Riding Sled"] = {
406521,
},
["Rempart arcanique de Khadgar"] = {
406524,
},
["Assaut azur"] = {
406529,
},
["Brûlure de faille"] = {
406530,
},
["Essence du temps"] = {
406533,
},
["Renforcement d’Azur"] = {
406534,
},
["Lancer de débris de la grotte"] = {
406535,
},
["S4 - Complete"] = {
406536,
},
["[DNT] I'm on a Boat"] = {
406540,
425827,
426006,
},
["[DNT] Ping Boat"] = {
406546,
425828,
1216440,
},
["[DNT]Pipe Beams"] = {
406551,
},
["[DNT] Disembark"] = {
406552,
425831,
426002,
},
["Stalagmite cristalline"] = {
406555,
406556,
406560,
406606,
},
["Timeline Scene [DNT]"] = {
406563,
419135,
},
["[DNT] Enable P3 Corruption"] = {
406570,
},
["[DNT] Enable Shatter Reality"] = {
406573,
},
["Dragon Breath [DNT]"] = {
406574,
406575,
},
["Miasme brûlant"] = {
406587,
},
["Annihilation obscure"] = {
406589,
},
["Appel d’Ignara (nord)"] = {
406590,
},
["Appel d’Ignara"] = {
406591,
},
["Fonte désastreuse"] = {
406592,
407608,
408070,
},
["Dégâts sur la porte"] = {
406595,
},
["FX Testing - Aura State - Max A"] = {
406596,
},
["Régénération d’Azur"] = {
406598,
},
["Protection du Gardeterre"] = {
406600,
410728,
410729,
410730,
},
["[DNT] Bronze Tag Perimeter"] = {
406603,
},
["Souvenirs anciens de forge"] = {
406604,
407191,
},
["Tables de vantardise djaradines"] = {
406610,
406635,
406711,
406726,
},
["[DNT] Power Drain Visual"] = {
406619,
},
["[DNT] P2 Exit"] = {
406636,
},
["Armoredon ardent"] = {
406637,
},
["[DNT] Have Disguise"] = {
406638,
},
["Puits de souffrance"] = {
406640,
},
["Orbe purificateur"] = {
406641,
406642,
406643,
406644,
},
["[DNT] Remove Disguise"] = {
406645,
442321,
},
["Frappes du templier"] = {
406646,
406648,
406656,
406693,
408275,
1266331,
},
["Taillade du templier"] = {
406647,
447142,
},
["[DNT] Give Disguise"] = {
406649,
},
["Corne de bouk"] = {
406652,
406666,
},
["[DNT] Ping Footsoldier"] = {
406655,
},
["Pyroclasme rebondissant"] = {
406659,
},
["Balayage du templier"] = {
406661,
},
["Éradication d’adversaire"] = {
406671,
457046,
457048,
},
["10.1 - Professions - Blacksmithing - Legendary - Unlearn Crafter Legendary Recipe"] = {
406684,
},
["Éradication imminente"] = {
406690,
},
["Reset Phase [DNT]"] = {
406700,
408527,
408701,
408874,
408877,
408879,
408880,
408882,
408884,
408890,
408892,
408895,
408896,
408898,
424837,
425854,
441499,
1217098,
},
["Vérification des personnages-joueurs – 100 mètres"] = {
406702,
406703,
},
["Construct (DNT)"] = {
406707,
},
["Invocation d’aide"] = {
406708,
},
["Spawn Boss [DNT]"] = {
406710,
},
["Parchemin de téléportation : caveaux de Zskera"] = {
406714,
},
["Faille de vapeur"] = {
406724,
406727,
412979,
},
["Instabilité du creuset"] = {
406730,
},
["Paradoxe spatial"] = {
406732,
406789,
407497,
415305,
},
["Invocation d’aventurier"] = {
406733,
},
["Hors de l’espace"] = {
406734,
407521,
411215,
1234552,
1234553,
1241540,
1248181,
1255271,
1304198,
1304199,
},
["Révéler l’Âme des Dragons"] = {
406737,
},
["[DNT] Sequenced Conversation"] = {
406738,
1292423,
1294950,
},
["[DNT] Arcane Teleport"] = {
406739,
},
["[DNT] First Taunt"] = {
406740,
},
["[DNT] Second Taunt"] = {
406741,
},
["[DNT] Third Taunt"] = {
406742,
},
["Gouttelette sulfurique en suspension"] = {
406743,
406747,
},
["Brûlure sulfurique"] = {
406744,
},
["[DNT] Despawn Djaradin Elder World Bosses"] = {
406751,
},
["Cône de destruction"] = {
406752,
},
["Boule de magma"] = {
406757,
406761,
406762,
406815,
407157,
408516,
408517,
412160,
412161,
},
["[DNT] Arcane Barrier"] = {
406763,
408695,
},
["Soumettre la volonté"] = {
406771,
},
["Open Window: Cave Dive Root [DNT]"] = {
406773,
},
["Coup de l’esprit volant"] = {
406774,
406775,
406776,
},
["Agression croissante"] = {
406778,
},
["[DNT] Arcane Spheres"] = {
406781,
1217230,
},
["Explosion d’ombreflamme"] = {
406783,
1257799,
1257802,
},
["Nuage de spores revigorant"] = {
406785,
},
["Canalisation de Primaliste de terre"] = {
406786,
412167,
412590,
412605,
},
["Panier à œufs SD"] = {
406787,
},
["Epilogue Scene (DNT)"] = {
406790,
},
["Souvenirs anciens"] = {
406791,
},
["Un peu de motivation"] = {
406796,
},
["Concentration prédatrice"] = {
406798,
406802,
448691,
448698,
},
["Larry test"] = {
406805,
},
["Boule de magma TEST"] = {
406807,
},
["Une bonne motivation"] = {
406812,
},
["Une motivation extrême"] = {
406816,
411222,
},
["Vagues magmatiques"] = {
406817,
406818,
406819,
406820,
406822,
406929,
},
["EOB Blocker"] = {
406825,
},
["S2 - Wrathion/Sabellian Banter A"] = {
406829,
},
["S3 - Wrathion/Sabellian Banter B"] = {
406830,
},
["S3 - Wrathion/Sabellian Banter C"] = {
406831,
},
["S4 - Wrathion/Sabellian Banter D"] = {
406832,
},
["Courroux de vindicte"] = {
406835,
1241958,
},
["Handy Hook [DND]"] = {
406836,
407114,
408010,
},
["Marque de champion"] = {
406837,
},
["Canalisation de Primaliste de feu"] = {
406838,
412175,
412185,
412191,
412193,
412194,
412198,
412211,
412584,
},
["Wrathion Swoop - Kill Credit"] = {
406839,
},
["Handhold Mark [DND]"] = {
406841,
},
["[DND] Check Nearby Handhold Marks"] = {
406842,
},
["[DND] Remember Handhold Mark"] = {
406843,
406845,
406846,
},
["[DND] Forget Handhold Marks"] = {
406844,
},
["Réaction négative"] = {
406847,
410917,
410918,
410920,
410934,
},
["Champ de bataille"] = {
406850,
406959,
406960,
415217,
415218,
415219,
415220,
417859,
420733,
},
["Expédition – Camp de suffusion – Conversation 02"] = {
406853,
},
["Expédition – Camp de suffusion – Conversation 03"] = {
406855,
},
["[DNT] Smell Choices Active"] = {
406856,
},
["[DNT] Cancel Phase Aura"] = {
406857,
},
["[DND] Grab Nearest Handhold"] = {
406866,
},
["Ping du passager 4"] = {
406867,
},
["Réponse d’urgence"] = {
406869,
},
["Mortier colvert"] = {
406870,
408230,
},
["Ruée haletante"] = {
406873,
406874,
406875,
406876,
406903,
},
["[DNT] Sniff - No Targets"] = {
406877,
},
["Imprégnation corrosive"] = {
406878,
406886,
407680,
408840,
},
["[DNT] Summon Kelp Elemental"] = {
406880,
},
["[DNT] Summon Lasher"] = {
406881,
417629,
},
["[DNT] Summon Mechanical"] = {
406882,
},
["[DNT] Summon Badger"] = {
406883,
},
["[DNT] Summon Sulfur Worm"] = {
406884,
},
["Ombreflamme éveillée"] = {
406887,
},
["Accord de jadefeu"] = {
406888,
},
["Afflux sauvages"] = {
406890,
},
["[DNT] Close to Smell"] = {
406892,
},
["[DNT] Close to Smell 2"] = {
406893,
},
["Self-Kill [DNT]"] = {
406894,
472284,
},
["Accord des Faë"] = {
406896,
},
["Volcanisme"] = {
406904,
},
["Bombe de polarité"] = {
406905,
406906,
407005,
},
["Chitine régénératrice"] = {
406907,
},
["Fin magmatique"] = {
406908,
406909,
406910,
406926,
},
["Cautérisation brutale"] = {
406911,
},
["[DNT] Rune Effect"] = {
406912,
},
["Event if LQ07 Q03b/04 Both Accepted [DNT]"] = {
406913,
},
["[DNT] Kill Credit: Clue"] = {
406932,
},
["Bien nourrie"] = {
406941,
},
["[DNT] Paint Pool Green"] = {
406948,
},
["Peint en rouge"] = {
406950,
},
["[DNT] Paint Pool Red"] = {
406952,
},
["[DND] Envoy Task Timer"] = {
406955,
},
["[DND] Envoy Task Timer Visible"] = {
406956,
},
["Voies temporelles"] = {
406958,
406961,
409965,
410085,
412730,
413071,
413163,
413164,
413186,
413197,
413201,
413325,
413392,
413415,
413417,
413642,
413983,
413986,
414383,
415128,
415268,
415269,
415787,
415803,
415804,
415806,
415808,
416281,
416283,
417407,
417470,
417471,
417483,
417485,
417502,
417865,
418164,
419647,
419900,
419902,
419943,
420020,
420738,
420773,
421079,
424299,
454826,
},
["Création de potion élémentaire fugace de puissance ultime"] = {
406966,
406967,
406968,
},
["Tir d’arbaleste"] = {
406969,
406976,
411711,
411712,
411871,
},
["[DNT] Coalescing Soul"] = {
406987,
},
["Expulsion corrosive"] = {
406994,
406995,
406998,
407026,
407027,
},
["10.1 - Professions - Jewelcrafting - Legendary - Unlearn Crafter Legendary Recipe"] = {
406996,
},
["Invocation d’orbe de défense automatisé"] = {
407004,
},
["Bombe de polarité EV-Lan"] = {
407006,
407019,
407020,
},
["Bourrasque vigoureuse"] = {
407009,
407017,
},
["Non comestible"] = {
407013,
468482,
},
["Flet des confins"] = {
407018,
},
["Kill Credit to Tap List [DNT]"] = {
407021,
},
["[DNT] Play Scene - UEP"] = {
407022,
413090,
},
["Tempête de feu flamboyante"] = {
407024,
407219,
407223,
407226,
},
["Bombe de goudron collante"] = {
407028,
407031,
407032,
407033,
},
["Fureur des Zaqalis"] = {
407030,
},
["Invocation d’ambresuif"] = {
407034,
},
["Cachées dans le Vide"] = {
407036,
410200,
},
["Toucher de réalité"] = {
407037,
411518,
},
["(DNT) Scouting Scope"] = {
407038,
},
["Prière de cautérisation"] = {
407040,
407041,
407043,
},
["Tir sur doukacque"] = {
407045,
},
["[DNT] Summon Smelly Bag"] = {
407052,
414398,
},
["Odeur"] = {
407056,
1276078,
},
["Suintement de chancre"] = {
407057,
407073,
407099,
407147,
445988,
},
["Despawn All Clones, Cancel Aura, Cancel Conversation [DNT]"] = {
407059,
},
["Flammes respectueuses"] = {
407060,
407061,
407062,
},
["Cailloux au gravier"] = {
407063,
407066,
},
["Ingrédient tenu"] = {
407064,
1276069,
},
["Ruée de lumière"] = {
407065,
407067,
},
["Rayons d’angoisse"] = {
407068,
407069,
},
["Q04 - Inspect Broken Spear - Kill Credit"] = {
407070,
},
["Q04 - Inspect Pile of Ashes - Kill Credit"] = {
407071,
},
["Q04 - Help Bury Centaur - Kill Credit"] = {
407072,
},
["Tracking Quest [DNT]"] = {
407075,
407076,
407078,
407079,
407083,
407084,
441842,
441843,
465734,
},
["Enterrement d’un Shikaar courageux"] = {
407081,
},
["Souvenir d’un forgeron"] = {
407082,
},
["Cheddar charitable"] = {
407089,
407100,
407515,
},
["Début de l’embuscade 001"] = {
407091,
},
["Spores de putréfaction immédiate"] = {
407092,
},
["Fin de l’embuscade 001"] = {
407094,
},
["(DNT) Carrying Crate"] = {
407103,
},
["[DNT] Summon Rock Worm"] = {
407104,
},
["Violent séisme"] = {
407107,
407108,
407110,
},
["[DNT] Runestone"] = {
407113,
},
["Shadowflame RP bolt [DNT]"] = {
407115,
},
["[DND] Sheathe Grappling Hook"] = {
407117,
},
["[DND] Grappling Hook Visual"] = {
407118,
},
["[DND] Launch Grappling Hook"] = {
407119,
},
["Armure forgée par les drakes"] = {
407127,
},
["Drop Sword [DNT]"] = {
407128,
},
["Drop Helmet [DNT]"] = {
407133,
},
["[DNT] Bolster"] = {
407134,
},
["S1 - Battle RP Set Up - Credit"] = {
407135,
},
["Drop Breastplate [DNT]"] = {
407136,
},
["[DNT] RTC - TSC"] = {
407138,
},
["Drop Shoulder [DNT]"] = {
407139,
},
["Drop Gloves [DNT]"] = {
407141,
},
["Armes forgées par les drakes"] = {
407143,
},
["Renardeau fourrure-d’ambre enjoué"] = {
407145,
},
["[DNT] Tracking Quest Check"] = {
407151,
},
["[DNT] Test Sound VO with Stereo Sweetener"] = {
407155,
},
["[DND] Special Handhold"] = {
407158,
},
["Reconquête du chancre"] = {
407159,
},
["Ténèbres fulgurantes"] = {
407160,
407182,
407207,
407210,
407220,
407221,
410984,
413230,
},
["Dracothyste coalescente immaculée"] = {
407161,
},
["Début de l’embuscade 002"] = {
407162,
},
["Lancer de bulle puante"] = {
407163,
407190,
407349,
407352,
407423,
407425,
407435,
407438,
},
["Fin de l’embuscade 002"] = {
407164,
},
["Recalibrateur d’ordre inspiré"] = {
407170,
},
["10.1 - Professions - Engineering - Legendary - Unlearn Crafter Legendary Recipe"] = {
407171,
},
["[DNT] Ping Wave Controller (Start)"] = {
407172,
},
["Téléportation vers la forêt du Chant de cristal"] = {
407175,
},
["Souvenir d’un joaillier"] = {
407178,
},
["Souvenir d’un ingénieur"] = {
407179,
},
["Saisie de bulle puante"] = {
407183,
407350,
407424,
407436,
},
["Lancer de cueillerosée"] = {
407184,
},
["Kill Credit Backup [DNT]"] = {
407185,
},
["Teleport to Safety [DNT]"] = {
407186,
},
["Kill Credit: Wave Start [DNT]"] = {
407188,
},
["Souvenirs anciens de joaillerie"] = {
407194,
},
["Souvenirs anciens d’ingénierie"] = {
407195,
},
["Mortier instable"] = {
407204,
407205,
407312,
419637,
},
["Bougeoir"] = {
407206,
},
["[DNT] Mushrooms in Box Visual"] = {
407209,
},
["Poigne acérée"] = {
407211,
407212,
407230,
},
["Perte d’essence"] = {
407217,
},
["[DNT] Total Progress"] = {
407224,
},
["[DNT] 1 Current Bounces"] = {
407225,
},
["[DNT] Carrying Black Egg"] = {
407227,
},
["[DNT] Cancel Carrying Black Egg"] = {
407228,
},
["[DNT] Award Credit"] = {
407229,
},
["[DNT] Carrying Obsidian Hatchling"] = {
407231,
},
["[DNT] Cancel Carrying Black Egg + Summon"] = {
407232,
},
["Téléportation à Theramore"] = {
407233,
},
["Spores suspectes"] = {
407237,
407240,
407241,
},
["[DNT] Bunny Periodic Backup Check"] = {
407238,
},
["[DNT] Client Scene: EEE"] = {
407239,
},
["Faveur des aspects"] = {
407243,
},
["Faveur de l’Aspect du Vol de bronze"] = {
407244,
},
["Courroux des Anciens"] = {
407245,
407249,
407251,
407258,
},
["Tourbillon de bananes"] = {
407250,
1240350,
},
["Kill Credit: Wave Complete [DNT]"] = {
407252,
},
["Faveur de l’Aspect du Vol noir"] = {
407254,
},
["[DNT] Enable Rushing Darkness"] = {
407265,
},
["[DNT] Carrying Red Egg"] = {
407266,
},
["[DNT] Cancel Carrying Red Egg"] = {
407267,
},
["[DNT] Carrying Ruby Hatchling"] = {
407268,
},
["Event if LQ07 Q06 Ready to Turn in [DNT]"] = {
407269,
},
["[DNT] Cancel Carrying Red Egg + Summon"] = {
407270,
},
["[DNT] Carrying Bronze Egg"] = {
407271,
},
["[DNT] Carrying Green Egg"] = {
407272,
},
["[DNT] Carrying Blue Egg"] = {
407273,
},
["[DNT] Cancel Carrying Bronze Egg"] = {
407274,
},
["Statut amical à Baie-du-Butin"] = {
407275,
},
["[DNT] Cancel Carrying Green Egg"] = {
407276,
},
["[DNT] Cancel Carrying Blue Egg"] = {
407277,
},
["[DNT] Carrying Bronze Hatchling"] = {
407278,
},
["[DNT] Carrying Emerald Hatchling"] = {
407279,
},
["[DNT] Carrying Azure Hatchling"] = {
407280,
},
["[DNT] Cancel Carrying Bronze Egg + Summon"] = {
407281,
},
["[DNT] Cancel Carrying Green Egg + Summon"] = {
407282,
},
["[DNT] Cancel Carrying Blue Egg + Summon"] = {
407283,
},
["[DNT] Garrison: Fix-Up Script"] = {
407286,
},
["Éventail de couteaux sauvages"] = {
407289,
},
["Wrathion Walkaway - Kill Credit"] = {
407291,
},
["Leave Vehicle Ping Summons [DNT]"] = {
407301,
},
["Explosion imprégnée"] = {
407302,
},
["Cosmetic - Void Elemental Spawn [DNT]"] = {
407305,
},
["Obus à dispersion"] = {
407316,
407317,
},
["Bardanes luisantes de Zaralek"] = {
407319,
},
["[DNT] Pressure Plate Activated"] = {
407322,
},
["Poussière luisante de Zaralek"] = {
407326,
},
["Poudre sidérante"] = {
407331,
407332,
},
["[DNT] Push Loot Key"] = {
407342,
409017,
},
["[DNT] Fenris Isle"] = {
407344,
},
["[DNT] 2 Current Bounces"] = {
407353,
},
["Piétinement de bébé pince-de-magma"] = {
407355,
},
["Aura de bébé pince-de-magma"] = {
407356,
},
["Stasis [DNT]"] = {
407358,
},
["[DNT] Update"] = {
407360,
407727,
418111,
421584,
},
["S2 – portail de terre 1 – ouvert"] = {
407361,
},
["S3 – portail de feu 1 – ouvert"] = {
407362,
},
["S3 – portail de feu 2 – ouvert"] = {
407363,
},
["Vestige erratique"] = {
407364,
},
["S3 – portail de feu 3 – ouvert"] = {
407365,
},
["[DNT] Debug Nelth Phase"] = {
407374,
},
["Kill Credit: Shield 1 [DNT]"] = {
407375,
},
["Conversation de Voraxian"] = {
407376,
407384,
407386,
407387,
},
["Kill Credit: Shield 2 [DNT]"] = {
407377,
},
["Impulsion de tempête"] = {
407378,
},
["Invocation de forestier"] = {
407380,
407383,
},
["Impulsion de feu"] = {
407381,
},
["Fin du Kosh’harg"] = {
407382,
},
["Impulsion de terre"] = {
407385,
},
["Destroy Quest Item: Renown 11 (Forbidden Reach)"] = {
407388,
},
["Projection de feu"] = {
407389,
407390,
407391,
},
["Cataloger's Camera [DNT]"] = {
407392,
},
["[DNT] Kite Piece Invis"] = {
407394,
},
["[DNT]Trigger Cinnam to Walk"] = {
407397,
},
["Ensemble : tenue de parade de diplomate saintevague"] = {
407401,
},
["[DNT] Slow 60%"] = {
407403,
},
["[DNT] Ping Kite Piece 001"] = {
407407,
},
["[DNT] Ping Kite Piece 002"] = {
407408,
},
["[DNT] Ping Kite Piece 003"] = {
407409,
},
["Outil de minage des Titans"] = {
407410,
},
["[DNT] Ping Kite Piece 004"] = {
407411,
},
["Carte de contrôle des Titans"] = {
407418,
},
["Séisme déferlant"] = {
407420,
},
["Érosion de rocher"] = {
407422,
},
["[DNT] 3 Current Bounces"] = {
407427,
},
["Éclat de braise instable"] = {
407431,
},
["Atténuation de feu"] = {
407434,
},
["[DNT] 4 Current Bounces"] = {
407439,
},
["Anneaux de lien"] = {
407440,
},
["Left [DNT]"] = {
407443,
},
["Center [DNT]"] = {
407444,
},
["Right [DNT]"] = {
407445,
},
["Éclat de braise tempéré"] = {
407446,
},
["Honeypelt Hold Out Bait - Cosmetic"] = {
407447,
},
["Remove Visual [DNT]"] = {
407449,
},
["Prendre un appât odorant"] = {
407451,
},
["[DNT] Award Credit 2"] = {
407454,
},
["[DNT] Ping Emberthal 5"] = {
407456,
},
["Q07a – changement de nom de relique"] = {
407458,
},
["Q07a - Relic 1 - Kill Credit"] = {
407459,
},
["Q07a - Relic 2 - Kill Credit"] = {
407460,
},
["Q07a - Relic 3 - Kill Credit"] = {
407461,
},
["Water Wieldin' Inhibit [DNT]"] = {
407462,
},
["(DNT) Breadcrumb Blocker"] = {
407463,
},
["Horreurs spectrales"] = {
407469,
},
["Œil de l’esprit"] = {
407470,
},
["Titan Vault Personal Phase 2"] = {
407473,
},
["Despawn Personal Phase 2"] = {
407474,
},
["[DND] Fade To Black and Teleport to Caldera"] = {
407482,
},
["Sac à dos explosif"] = {
407483,
407695,
},
["Perky Amberfur Pup: Target Selector [DNT]"] = {
407484,
},
["Obnoxious Assault [DNT]"] = {
407485,
},
["[DNT] Unlock"] = {
407489,
410846,
463756,
},
["Attaque de proto-dragonnet"] = {
407490,
},
["Roland"] = {
407492,
},
["[DNT] Lock Chest"] = {
407494,
},
["[DNT] Complete Tutorial"] = {
407495,
},
["[DNT] Periodic Say Random"] = {
407498,
},
["Enterrement d’un cadavre shikaar"] = {
407500,
},
["Jet d’échantillon"] = {
407505,
407511,
469242,
469243,
},
["Disruption [DNT]"] = {
407506,
},
["Poings magmatiques"] = {
407508,
407509,
},
["Transport d’un échantillon de minerai curieux"] = {
407510,
411213,
411214,
},
["Déchaînement de chaleur"] = {
407512,
},
["Complete and Reset [DNT]"] = {
407513,
},
["Livraison de pièce"] = {
407518,
407520,
407525,
407526,
},
["Transport de pièce des Titans"] = {
407519,
411176,
},
["Focalisateur de mandefeu"] = {
407523,
407524,
407536,
},
["Déployer le planeur"] = {
407527,
},
["Q05 - Finish Scenario - Kill Credit"] = {
407532,
},
["Party's Over [ DNT]"] = {
407533,
},
["Scenario Transition - 2 - RTC"] = {
407534,
},
["Déployer les sapeurs gobelins"] = {
407535,
407592,
},
["Explosion de mandefeu"] = {
407537,
},
["Q05 – CTR de scénario de fin"] = {
407538,
411844,
412426,
412616,
},
["[DNT] Mushrooms in Box Visual 1"] = {
407541,
},
["[DNT] Mushrooms in Box Visual 2"] = {
407557,
},
["[DNT] Mushrooms in Box Visual 3"] = {
407558,
},
["[DNT] Mushrooms in Box Visual 4"] = {
407559,
},
["[DNT] Mushrooms in Box Visual 5"] = {
407560,
},
["[DNT] Mushrooms in Box Visual 6"] = {
407561,
},
["Embrasement astral"] = {
407562,
407564,
407576,
468717,
},
["Rivalité renforcée"] = {
407563,
407567,
},
["[DNT] Mushrooms in Box Visual 7"] = {
407565,
},
["[DNT] Fenris Keep"] = {
407574,
},
["Local to 0 [DNT]"] = {
407578,
},
["Saut des ombres de Lilian"] = {
407583,
},
["Poigne de la mort de Lilian"] = {
407584,
},
["Flammes rapprochées"] = {
407589,
},
["[DNT]Scent Trail 1 Area Fill"] = {
407598,
},
["Cadre forgé dans le magma"] = {
407600,
},
["Finish Niffen Cave Dive Tutorial [DNT]"] = {
407603,
},
["Pressure Plate Niffen Cave Dive Tutorial Kill Credit [DNT]"] = {
407604,
},
["Convergence des ombres"] = {
407605,
407611,
407640,
},
["Lave écumeuse"] = {
407606,
407607,
407609,
407622,
407629,
407633,
411825,
},
["Transfert malveillant"] = {
407612,
407616,
407623,
407630,
407637,
407825,
407826,
407830,
407860,
407923,
408355,
413416,
413422,
413454,
413457,
413463,
413466,
413468,
413469,
413471,
413472,
413535,
413537,
413543,
413614,
413615,
415085,
415097,
415099,
415106,
415108,
415109,
415114,
415116,
415118,
415120,
415121,
415122,
415123,
415124,
415125,
415126,
415127,
415139,
415576,
420247,
420249,
420258,
},
["Cave C Avoidance [DNT]"] = {
407625,
},
["Désactiver TOUTES les montures"] = {
407635,
421175,
421177,
1214501,
},
["Vol libre"] = {
407638,
},
["[DNT] Drummer Cosmetic Aura"] = {
407639,
},
["Courroux de Djaruun"] = {
407641,
},
["[DNT] Despawn Boss Time"] = {
407645,
1279736,
1280887,
},
["[DNT] Boss Time"] = {
407646,
1279732,
},
["Prérogative du sapeur"] = {
407651,
419639,
},
["Propagation de spores"] = {
407659,
},
["[DNT] Myrrit Vehicle Test"] = {
407660,
},
["Phase 1 Detector"] = {
407661,
},
["Mer mortelle"] = {
407663,
407710,
407712,
407721,
},
["Phase 2 Detector"] = {
407664,
},
["Pièges temporels"] = {
407666,
},
["Overload - Metamorphic (DNT)"] = {
407670,
},
["Earth Circle [DNT]"] = {
407671,
},
["Fire Circle [DNT]"] = {
407672,
},
["[DNT] Maintain Placed Myrrit"] = {
407674,
},
["Feindre la mort permanent (flaque de sang et mouches)"] = {
407677,
},
["Imprégnation de lave"] = {
407678,
407692,
417958,
428472,
428473,
428589,
},
["[DNT] Sniff Highlight"] = {
407683,
},
["[DNT] Cancel Sniff Highlight"] = {
407685,
},
["Wave 1 Complete [DNT]"] = {
407686,
},
["(DNT) Player's a Friendly"] = {
407687,
},
["(DNT) Cosmetic Ready2H"] = {
407688,
},
["Wave 2 Complete [DNT]"] = {
407689,
},
["Wave 3 Complete [DNT]"] = {
407690,
},
["Wave 4 Complete [DNT]"] = {
407691,
},
["Channeling Fire [DNT]"] = {
407694,
419625,
421071,
421472,
422247,
428426,
},
["Channeling Earth [DNT]"] = {
407696,
},
["Invocation partielle"] = {
407702,
},
["Cuir igné"] = {
407704,
407768,
407770,
},
["Protection d’Aberrus"] = {
407707,
},
["Effondrement de la grotte"] = {
407708,
407734,
407735,
407738,
407739,
407776,
407777,
407897,
407899,
407900,
},
["[DNT]Aurantia Guardian Summon"] = {
407709,
},
["[DNT]Aurantia Guardian Maintain Aura"] = {
407711,
},
["Transport d’éclat de pilier"] = {
407723,
408200,
408289,
},
["Earth Incomplete [DNT]"] = {
407724,
},
["Fire Incomplete [DNT]"] = {
407725,
},
["[DNT]Aurantia Pre Guardian Conversation"] = {
407726,
},
["Ombre fracturée"] = {
407728,
407790,
407793,
407842,
1244302,
1244303,
},
["Chute d’éclat de pilier"] = {
407729,
408292,
},
["Chute de pierre d’autel"] = {
407730,
408189,
},
["Choisir un boss djaradin"] = {
407732,
},
["Odorama"] = {
407740,
415024,
},
["[DNT] Flag Niffen Cave Account Tracking"] = {
407744,
},
["talk to olaf credit [ DNT]"] = {
407746,
},
["Wave End Generate Event [DNT]"] = {
407748,
},
["Lécher les cristaux"] = {
407749,
},
["Énergiser Vakan"] = {
407752,
},
["[DNT] Start rando convo"] = {
407753,
},
["Utilisation"] = {
407754,
457472,
},
["Énergiser Gholna"] = {
407759,
},
["Baleog Found credit [ DNT]"] = {
407761,
},
["Baleog Poked credit [DNT]"] = {
407762,
},
["Fureur de la caldeira"] = {
407763,
},
["Feeding [DNT]"] = {
407764,
},
["Shadowflame RP bolt dummy aura [DNT]"] = {
407766,
413600,
},
["Finish [DNT]"] = {
407769,
},
["[DNT] Aggro Sporemoths"] = {
407773,
},
["(DNT) Fire Ballista A"] = {
407781,
},
["Tête hilare de Fyrakka"] = {
407785,
},
["Mur anti-sorts"] = {
407789,
},
["Colère ardente"] = {
407795,
407879,
407911,
411843,
},
["(DNT) Fire Ballista B"] = {
407807,
},
["(DNT) Fire Ballista C"] = {
407809,
},
["(DNT) Fire Ballista D"] = {
407810,
},
["Élève d’Alexstrasza"] = {
407814,
},
["Rempart en fusion"] = {
407815,
407818,
},
["[DNT]Center Conduit Activate Visual"] = {
407824,
},
["Donner le départ"] = {
407827,
},
["Q06a – emplacement 1 dégagé"] = {
407828,
},
["Q06a – emplacement 2 dégagé"] = {
407829,
},
["Q06a – emplacement 1 – ping de monstre"] = {
407833,
},
["Q06a – emplacement 2 – ping de monstre"] = {
407834,
},
["(DNT) Start Conversation (Ebyssian Start)"] = {
407843,
},
["Wake up! [ DNT]"] = {
407844,
},
["Nouvelle consécration"] = {
407846,
},
["[DNT] Instant Cooldowns"] = {
407849,
},
["Inspiration !"] = {
407850,
427578,
1264976,
},
["Channel: Carry Beastling [DNT]"] = {
407859,
},
["Rocher de terre"] = {
407865,
407868,
},
["Planification de l’avenir"] = {
407866,
420358,
},
["Ombrûlure"] = {
407867,
},
["Anachronisme"] = {
407869,
},
["Attraction des Kobolds"] = {
407871,
407873,
},
["Picture Taken [ DNT]"] = {
407872,
},
["talk to Eric credit [ DNT]"] = {
407875,
},
["Eric Found credit [ DNT]"] = {
407877,
},
["Tracker Aura [DNT]"] = {
407882,
},
["Success Ping + KC [DNT]"] = {
407883,
},
["Sound [DNT]"] = {
407885,
407889,
407934,
},
["Caméra d’Éric"] = {
407886,
407887,
407901,
},
["Rochers drogbars"] = {
407895,
407896,
},
["[DNT]Effie Clues Kill Credit"] = {
407898,
},
["Pierres drogbars"] = {
407903,
407904,
407907,
},
["[DEP]"] = {
407905,
},
["Livraison express !"] = {
407908,
407910,
474768,
},
["[DNT]Cancel Aurantia Guardian"] = {
407909,
},
["Puissance des Drogbars"] = {
407913,
407914,
407939,
},
["Chaos de Kobold"] = {
407916,
},
["Destruction d’ébène"] = {
407917,
408270,
408420,
},
["Blaise"] = {
407918,
},
["Ambre"] = {
407921,
},
["Whelpling Shadowflame Crest Fragment Acquisition Kill Credit [DNT]"] = {
407922,
},
["Jusant"] = {
407924,
},
["Flot"] = {
407925,
},
["Bufflouille azur"] = {
407926,
},
["[DNT] Kiln Tempering"] = {
407928,
},
["Bufflouille émeraude"] = {
407930,
},
["Annuna"] = {
407932,
414181,
},
["Bufflouille écarlate"] = {
407933,
},
["Bufflouille de bronze"] = {
407935,
},
["(DNT) Kill Credit - Dragon Nests Cage Opened"] = {
407941,
},
["Enter Prototype (DNT)"] = {
407943,
},
["Laitue"] = {
407946,
},
["Fusées d’ombreflamme"] = {
407949,
408011,
454750,
},
["Byrn"] = {
407955,
},
["Barre de potion"] = {
407970,
407971,
},
["Matériaux saturés"] = {
407974,
},
["[DNT] Key in Mouth Visual"] = {
407976,
},
["Vents nécrotiques"] = {
407978,
407996,
408003,
408006,
408007,
408008,
415254,
415259,
},
["[DNT] Enable Ebon Destruction"] = {
407981,
},
["Lave incandescente"] = {
407982,
},
["[DNT] Enable Sunder Shadow"] = {
407985,
},
["Krolusk dérangé"] = {
407987,
},
["Poudrène dérangé"] = {
407997,
},
["Aile-de-schiste dérangée"] = {
407998,
},
["Statue Check [DNT]"] = {
407999,
},
["Éclats contaminés"] = {
408000,
},
["Galets contaminés"] = {
408001,
},
["Locus tectonique"] = {
408002,
},
["Changement d’élan"] = {
408004,
408005,
},
["Burning Eyes [DNT]"] = {
408012,
},
["Ignition de fusées d’ombreflamme"] = {
408015,
},
["Burning Breath [DNT]"] = {
408016,
},
["Fredonate de jade"] = {
408023,
},
["Nécrogivre"] = {
408026,
408029,
408038,
408044,
408051,
408084,
413605,
415448,
},
["Seigneur Stantley"] = {
408027,
},
["Homstrok sauvage"] = {
408032,
},
["[DNT]Final Aurantia Move Spell"] = {
408033,
},
["Cheddar"] = {
408036,
},
["[DNT] Talking Head Conversation Step 2b"] = {
408037,
},
["Homstrok dévoreur"] = {
408039,
},
["[DNT] Talking Head Conversation Step 11"] = {
408040,
},
["[DNT] Talking Head Conversation Step 13"] = {
408041,
},
["Ombres débilitantes"] = {
408042,
},
["Prélèvement récent"] = {
408045,
},
["Rôdeur abyssal"] = {
408048,
},
["Bricolage : fusées d’ombreflamme"] = {
408052,
},
["Q07a – appât placé"] = {
408053,
},
["Placer un appât odorant"] = {
408056,
},
["Q07b - Boss' Credit Catch Up"] = {
408057,
},
["Fixate [DNT]"] = {
408058,
},
["[DNT] Complete Treasure Mouse 1"] = {
408059,
},
["Djaradin affairé"] = {
408060,
408159,
408178,
408179,
},
["[DNT] Update Interactions"] = {
408061,
421238,
421270,
421500,
421730,
421742,
421743,
421786,
421802,
421822,
421824,
421874,
421895,
422317,
423589,
424244,
424245,
424246,
429044,
458742,
1320809,
},
["Rôdeur gueule d’acier"] = {
408062,
},
["[DNT] Complete Treasure Mouse 2"] = {
408065,
},
["Poing contre poing de broufs"] = {
408067,
408231,
},
["[DNT] Complete Treasure Mouse 3"] = {
408068,
},
["[DNT] Complete Treasure Mouse 4"] = {
408069,
},
["Ferveur de changeforme"] = {
408071,
},
["[DNT] Burrow Highlight"] = {
408074,
},
["[DNT] Cancel Burrow Highlight"] = {
408075,
},
["[DNT] Place Highlight"] = {
408077,
},
["[DNT] Cancel Place Highlight"] = {
408078,
},
["Paulie"] = {
408081,
},
["Burner Interact Blocked [DNT]"] = {
408082,
},
["Coalescence d’ombreflamme"] = {
408085,
},
["Prendre la clé de la malle"] = {
408086,
},
["Paroles débilitantes"] = {
408087,
},
["Rango"] = {
408088,
},
["Maladie débilitante"] = {
408089,
},
["Essaim débilitant"] = {
408090,
},
["[DNT] Apply Area Trigger"] = {
408098,
408174,
408369,
408841,
409068,
409102,
409117,
409120,
409123,
409133,
409135,
409138,
409140,
409142,
409143,
409144,
409145,
409150,
409151,
409153,
409154,
418434,
418546,
420590,
424977,
432668,
436804,
437225,
},
["Commencer le rituel – test"] = {
408099,
},
["Miloh"] = {
408100,
},
["Aura roulante"] = {
408101,
},
["Amador"] = {
408108,
},
["Brouf"] = {
408110,
},
["Aberrus Entrance RP Conversation Scene 7"] = {
408111,
},
["Aberrus Entrance RP Conversation Scene 8"] = {
408112,
},
["Aberrus Entrance RP Conversation Scene 9"] = {
408113,
},
["[DNT] Inside Bubble Limiter"] = {
408114,
},
["Play Incense Music [DNT]"] = {
408115,
},
["Aberrus Entrance RP Conversation Scene 10"] = {
408116,
},
["Justice chaotique"] = {
408123,
},
["Cancel Fixate [DNT]"] = {
408125,
},
["Arcanes chaotiques"] = {
408126,
},
["Rage draconique chaotique"] = {
408127,
},
["Fureur chaotique"] = {
408128,
},
["Jerrie"] = {
408130,
},
["Voile déchiré"] = {
408131,
410822,
},
["[DNT]Aura for POI Blob Condition A Bitter Pill to Swallow"] = {
408137,
},
["[DNT]Cancel Dead Swallow Aura"] = {
408138,
},
["Chancresouffle incinérant"] = {
408139,
408140,
408141,
408177,
413596,
413616,
},
["Montrer les gains"] = {
408143,
},
["[DNT] Crystal Visual"] = {
408145,
466156,
},
["Fusion infernale"] = {
408147,
},
["[DNT] Revert Tutorial status"] = {
408148,
},
["Coquille-de-diamant"] = {
408150,
},
["Aberrus Entrance RP Conversation Scene 11"] = {
408152,
},
["Timide"] = {
408153,
},
["Aberrus Entrance RP Conversation Scene 13"] = {
408154,
},
["07b - final credit"] = {
408155,
408156,
},
["Ti Poucet"] = {
408158,
},
["Sournois"] = {
408161,
},
["Aberrus Entrance RP Conversation Scene 14"] = {
408162,
},
["Coquille-de-rose"] = {
408163,
},
["Aberrus Entrance RP Conversation Scene 15"] = {
408164,
},
["Flambos"] = {
408165,
},
["Aberrus Entrance RP Conversation Scene 16"] = {
408166,
},
["[DNT] Snail Mount Speed 100"] = {
408168,
},
["Aberrus Entrance RP Conversation Scene 17"] = {
408170,
},
["Crise existentielle"] = {
408172,
},
["[DNT] Fight Credit"] = {
408175,
},
["[DNT] Cataloging Run Starting Point"] = {
408176,
},
["Bulle de soufre"] = {
408180,
},
["Q06a – emplacement 3 arrêt de conversation"] = {
408181,
},
["Éruption convergente"] = {
408182,
408190,
408193,
408215,
408219,
408225,
},
["Helpful Elemental - Summon [DNT]"] = {
408185,
417372,
417996,
422453,
},
["Helpful Elemental - Maintain[DNT]"] = {
408186,
417373,
417997,
422454,
},
["Cailloux dérangés"] = {
408187,
},
["Transport de pierre résiliente"] = {
408188,
408192,
408300,
408301,
},
["Élémentaire enragé"] = {
408195,
408196,
408197,
},
["Restauration d’autel"] = {
408198,
},
["Ping Clones [DNT]"] = {
408199,
},
["Aberrus Entrance RP Conversation Scene 18"] = {
408205,
},
["Aberrus Entrance RP Conversation Scene 19"] = {
408206,
},
["Aberrus Entrance RP Conversation Scene 20"] = {
408207,
},
["Aberrus Entrance RP Conversation Scene 21"] = {
408208,
},
["Aberrus Entrance RP Conversation Scene 22"] = {
408209,
},
["Aberrus Entrance RP Conversation Scene 23"] = {
408210,
},
["Aberrus Entrance RP Conversation Scene 25"] = {
408211,
},
["Aberrus Entrance RP Conversation Scene 26"] = {
408212,
},
["Aberrus Entrance RP Conversation Scene 27"] = {
408213,
},
["Aberrus Entrance RP Conversation Scene 28"] = {
408214,
},
["Destruction convergente"] = {
408216,
},
["Retirer les dégâts sur la durée"] = {
408217,
416134,
416136,
416675,
416706,
},
["Glissedrake méandrique : armure de couleur bleue et argent"] = {
408218,
},
["Glissedrake méandrique : armure de couleur jaune et argent"] = {
408220,
},
["Glissedrake méandrique : crinière blanche"] = {
408221,
},
["Glissedrake méandrique : corne de menton recourbée"] = {
408222,
},
["Glissedrake méandrique : gorge avec petits ailerons"] = {
408223,
},
["Orbe convergent"] = {
408224,
},
["10GFX_VoidCosmic_Shader"] = {
408232,
},
["Conférer la pierre de weyrn"] = {
408233,
410318,
410334,
410502,
410504,
410508,
410513,
},
["Activation de pierre de weyrn"] = {
408234,
},
["[DNT] Test Sound Infinite Dragon Channel Beam"] = {
408235,
},
["[DNT] Test Sound Infinite Dragon Nova Heavy"] = {
408237,
},
["[DNT] Totem Visual 2"] = {
408238,
},
["[DNT] Test Sound Infinite Dragon Channel Omni"] = {
408243,
},
["Portal Cosmetic (5 sec duration)"] = {
408244,
},
["Aile-de-schiste strié"] = {
408251,
},
["Aile-de-schiste tachée de suie"] = {
408252,
},
["Aile-de-schiste vorace"] = {
408253,
},
["Aile-de-schiste dévoreur"] = {
408254,
},
["Démons dominateurs"] = {
408256,
},
["Vipierre"] = {
408257,
411721,
411722,
},
["Éléments dominateurs"] = {
408259,
},
["Technique dominatrice"] = {
408260,
},
["Bêtes dominatrices"] = {
408262,
},
["Skaarn"] = {
408264,
},
["Vipère d’escarpe jade"] = {
408265,
},
["Destruction d’essence"] = {
408268,
},
["Rune sifflante"] = {
408271,
409654,
409659,
409660,
},
["Rune de Vantus : Aberrus, le creuset de l’Ombre"] = {
408272,
409611,
410290,
410291,
},
["[DNT] Blue Crystal Visual"] = {
408274,
},
["Contrat : Flairans de Terreau"] = {
408278,
409664,
409665,
409666,
},
["Guardian Transition [DNT]"] = {
408280,
408286,
408295,
408348,
408349,
408350,
408351,
408362,
408363,
408364,
408365,
413213,
413215,
413217,
413234,
413235,
419313,
419314,
419316,
424239,
424240,
424242,
},
["Alliage de l’ombre"] = {
408282,
},
["Annihilateur redoutable de l’ombre"] = {
408283,
408711,
408753,
411024,
411594,
},
["[DNT] Water Bubble Channel Omni"] = {
408287,
},
["Boucle de ceinture de l’ombre"] = {
408288,
409669,
409671,
409672,
},
["[DNT] Spawn Cosmetic Aura"] = {
408293,
439188,
},
["Anneau de sauvetage résistant à la chaleur"] = {
408299,
},
["Aquapo"] = {
408308,
},
["Étoile déferlante"] = {
408310,
468978,
468981,
},
["Phalène cherche-cœur"] = {
408311,
},
["Gliss, le roi de la glisse"] = {
408313,
},
["Terralène"] = {
408314,
},
["Burning Ice Water Visual"] = {
408315,
},
["Bandage de combat imprégné de spores"] = {
408316,
},
["Larmalène"] = {
408317,
},
["Cape de spores ondulante"] = {
408318,
408391,
410230,
410231,
410232,
410233,
415571,
426944,
428427,
},
["[DNT] Yellow Crystal Visual"] = {
408320,
},
["Ligne temporelle sacrée"] = {
408321,
},
["[DNT] Send Yellow Crystal"] = {
408322,
},
["Rithro"] = {
408323,
},
["Epuisée"] = {
408324,
},
["Nelthara"] = {
408325,
},
["Targe d’impact de l’ombre"] = {
408326,
408392,
410227,
410228,
},
["Retour à l’heure du coucher"] = {
408327,
},
["Sénéga"] = {
408328,
},
["Axel"] = {
408330,
},
["Ping Passenger 2 [DNT]"] = {
408331,
},
["Kromos"] = {
408332,
},
["[DNT] Yellow Beam"] = {
408333,
},
["[DNT] Blue Beam"] = {
408334,
},
["[DNT] Encasing Crystal Shatter"] = {
408338,
},
["Ombres du prédateur"] = {
408340,
},
["Aura de roulade"] = {
408346,
},
["Force vampirique"] = {
408356,
},
["[DNT] Marron sent home"] = {
408357,
},
["[DNT] Web Attachment"] = {
408366,
},
["Cœur infernal"] = {
408367,
408370,
408372,
408373,
},
["Courroux du wyrm de givre"] = {
408368,
},
["Téléportation : cime du Vortex"] = {
408371,
},
["Parfum masqué différé"] = {
408374,
},
["Malédiction implacable"] = {
408377,
},
["Prévisualisation du cône de feu"] = {
408378,
},
["En place pour le rituel"] = {
408380,
},
["Enveloppe de cristal"] = {
408381,
},
["Projectile rituel"] = {
408382,
},
["[DNT] Hellsteel Bunker Buster"] = {
408389,
408764,
408772,
408774,
},
["Statuette de puissance anticipée"] = {
408397,
},
["Figurine de la tempête imminente"] = {
408398,
},
["Chronoportation"] = {
408401,
408402,
408405,
408406,
413860,
},
["[DNT] Summon Grummle Packer"] = {
408404,
},
["[DNT] Delay"] = {
408407,
421642,
1296187,
},
["Renfort de Transfert"] = {
408408,
},
["Placer la pierrebraise"] = {
408410,
},
["Accélération arcanique"] = {
408415,
},
["Restauration accélérée"] = {
408416,
},
["Restauration du sanctuaire"] = {
408417,
},
["Alert Security [DNT]"] = {
408418,
},
["Vent de la nature"] = {
408421,
},
["Nuage de paillettes"] = {
408445,
408463,
},
["Totem de soins iskaarien"] = {
408450,
408451,
},
["Marqueur de cible"] = {
408452,
1215672,
},
["Des paillettes !"] = {
408460,
},
["[DNT] Glimmerfish Trigger Area"] = {
408465,
412007,
412008,
},
["Faucheur flairan"] = {
408467,
},
["Prédateur révélé"] = {
408468,
411344,
},
["État de rêve"] = {
408471,
424248,
450346,
},
["Décharge erratique"] = {
408476,
1257099,
1257105,
},
["[DNT] Summon Yak Hide Stitcher"] = {
408489,
},
["Jump Forward [DNT]"] = {
408497,
},
["Mrrrgly Clrrrve"] = {
408499,
408502,
},
["[DNT] Summon Grummle Tanner"] = {
408500,
},
["Régénération furieuse"] = {
408504,
},
["Totem de Minelor"] = {
408512,
465080,
465101,
465182,
},
["[DNT] Water Float"] = {
408520,
},
["Gardien indomptable"] = {
408522,
},
["Patroclosa Ending Ping [DNT]"] = {
408529,
},
["[DNT]General Trigger Periodic"] = {
408545,
},
["Épanouissement tenace"] = {
408546,
},
["Lustrage d’éclat !"] = {
408547,
408564,
408565,
},
["Take Item (DNT)"] = {
408548,
408549,
420900,
420902,
420903,
},
["[DNT] Unstable Essence"] = {
408560,
},
["[DNT] Teleport for Vault failsafe"] = {
408561,
},
["[DNT]Stun"] = {
408566,
},
["[DNT] Add Vehicle"] = {
408569,
},
["Infusion fleurissante"] = {
408571,
},
["Feu de joie du solstice"] = {
408573,
},
["Points de défi"] = {
408590,
},
["Step 4 Combat Critical  (DNT)"] = {
408594,
},
["Combiner les fragments de dracothyste"] = {
408595,
},
["Téléportation vers l’Ombreflamme vivante"] = {
408596,
},
["Time of Day (DNT)"] = {
408597,
},
["Téléportation vers l’évolution des Dracthyrs"] = {
408598,
},
["Téléportation vers l’invasion zaqali"] = {
408599,
},
["Téléportation vers Rashok"] = {
408600,
},
["Téléportation vers Zskarn"] = {
408601,
},
["Téléportation vers Magmorax"] = {
408602,
},
["Téléportation vers Neltharion"] = {
408603,
},
["Téléportation vers le squammandant Sarkareth"] = {
408604,
},
["Explosion de flammes vivantes"] = {
408605,
},
["10.1 Underground - Campaign - Ch 6 - Wrathion Seated COSMETIC (SMART)"] = {
408606,
},
["Globe terradiance"] = {
408607,
408984,
},
["Éclat de cristal instable"] = {
408609,
409002,
409003,
},
["[DNT] Spawn Booterang"] = {
408610,
},
["Scutelle de flagelleur des profondeurs robuste"] = {
408612,
},
["Participant au défi"] = {
408615,
},
["10.1 Underground - Campaign - Ch 6 - Sabellian Seated COSMETIC (SMART)"] = {
408617,
},
["[DNT] Spawn Credit Trigger"] = {
408618,
411999,
},
["Épine de cristalépine fracturée"] = {
408625,
408903,
},
["Vents de vie"] = {
408626,
},
["Aile-de-schiste ignée"] = {
408627,
},
["Water Nova [DNT]"] = {
408628,
},
["[DNT] Whelp Dash"] = {
408629,
408759,
},
["[DNT] Test Sound Shadowflame Bolt"] = {
408630,
408720,
408721,
},
["Amulette de magma drake-forgée"] = {
408631,
409096,
},
["Retenue d’émeraude"] = {
408632,
},
["Failles temporelles"] = {
408633,
},
["Revenir au réservoir"] = {
408634,
},
["-"] = {
408638,
},
["Braise du crépuscule attisée"] = {
408641,
408644,
409067,
},
["Aura d’accélération"] = {
408642,
},
["Diplomate"] = {
408645,
},
["(DNT) Stun, No Casting, No Fall Dmg"] = {
408646,
1312169,
},
["Aile-de-schiste de cobalt"] = {
408647,
},
["Aile-de-schiste incandescent"] = {
408648,
},
["Aile-de-schiste ombreflamme"] = {
408649,
},
["Aile-de-schiste cataloguée"] = {
408651,
},
["Hurlement fumant"] = {
408652,
},
["Porte-roche"] = {
408653,
},
["Aile-de-schiste sablonneuse"] = {
408654,
},
["Museau"] = {
408655,
},
["Soulèvement de rocher"] = {
408656,
450491,
},
["Q06a - Spot 3 - Despawn Clones"] = {
408657,
},
["Aura de dérapage"] = {
408658,
},
["Ride Aura Seat 1 - For Wrathion"] = {
408662,
},
["[DNT] Ping Wrathion - Mount Up"] = {
408663,
},
["[DNT] Ping Sabellian - Mount Up"] = {
408664,
},
["Braises calcinantes"] = {
408665,
453122,
453338,
},
["Ride Aura Seat 1 - For Sabellian"] = {
408666,
},
["[DNT] Flag Remaining NPE Tutorial Complete"] = {
408669,
},
["Q07b - Start, Spawn Bait"] = {
408672,
},
["Caléfaction"] = {
408673,
408674,
},
["Garde de Fer"] = {
408676,
408677,
},
["Drop Chest [DNT]"] = {
408679,
},
["Minor Find - Bunny Visual [DNT]"] = {
408704,
},
["[DNT] Barrier"] = {
408705,
1314278,
1314279,
},
["[DNT] Channel to Artifact Bunny"] = {
408706,
},
["Fire Missiles to Shadowflame Vial [DNT]"] = {
408707,
408708,
},
["[DNT] Points Full Ping"] = {
408709,
411989,
},
["Piétinement de brouf"] = {
408710,
},
["Flammes fendues"] = {
408712,
408713,
408714,
},
["Ombre brisée"] = {
408715,
408716,
408717,
},
["[DNT] Open Treasure Chest"] = {
408722,
408733,
411563,
},
["Q07b - Placed Bait Invis Aura"] = {
408723,
},
["[DNT] Test Sound Shadowflame Channel Omni"] = {
408724,
},
["[DNT] Test Sound Shadowflame Nova Heavy"] = {
408725,
},
["[DNT] Test Sound Shadowflame Channel Beam"] = {
408726,
},
["[DNT] Test Sound Shadowlava Channel Beam"] = {
408727,
},
["[DNT] Test Sound Shadowlava Nova Heavy"] = {
408728,
},
["[DNT] Test Sound Shadowlava Channel Omni"] = {
408729,
},
["[DNT] Test Sound Shadowlava Bolt"] = {
408731,
408732,
408734,
},
["Récupération de papier"] = {
408735,
},
["Pourquoi sauter ici ?"] = {
408739,
408741,
},
["Paradoxe"] = {
408742,
413564,
414916,
417543,
417792,
},
["Archéologue assistant"] = {
408745,
415914,
417676,
422161,
422694,
},
["Update Phases / Zone Auras - Nearby Units"] = {
408748,
},
["Mrrrgle Shrrlt"] = {
408749,
},
["Potentiel destructeur"] = {
408754,
},
["[DNT] Ignara Teleport to Kagni"] = {
408756,
},
["Vol cramoisi"] = {
408760,
},
["Épuisement rubis"] = {
408761,
},
["Totem volcanique"] = {
408767,
408786,
1228141,
1228162,
1230340,
1242036,
1262041,
},
["Éclair d’inspiration"] = {
408770,
408773,
},
["Scorpions des grottes"] = {
408771,
408803,
408810,
},
["Prompt embrasement"] = {
408775,
},
["Fin de l’observation"] = {
408780,
},
["Q09/Q10 - Exit Clones - Event"] = {
408781,
},
["Ashkandur, Fléau de la Confrérie"] = {
408790,
408791,
},
["Scareloc Viz Aura [DNT]"] = {
408792,
},
["Friandises pour escargots"] = {
408794,
},
["[DNT] Sarkareth's Oathbinder"] = {
408796,
},
["Fourrage d’escargot !"] = {
408797,
415048,
},
["Impulsion de lave"] = {
408798,
408799,
},
["[DNT] Channel to Totem"] = {
408812,
},
["Djaruun, pilier de la Flamme ancienne"] = {
408815,
408832,
408836,
},
["Scareloc Trigger [DNT]"] = {
408816,
},
["Tunneling Rockborer [DNT]"] = {
408823,
408826,
},
["Monter un pousse-pousse"] = {
408827,
},
["[DNT] Near Spores"] = {
408829,
},
["[DNT] Summon Glowspore"] = {
408837,
},
["Brume de mana de Brumette"] = {
408842,
},
["Cosmetic RP"] = {
408843,
412141,
412142,
412143,
412144,
412145,
412203,
412204,
412243,
412481,
412696,
412728,
412883,
},
["[DNT] Summon Drums"] = {
408844,
},
["[DNT] Spore Loc Kill Credit"] = {
408845,
},
["Q11 - Cancel Spells"] = {
408846,
},
["Pollen fongique"] = {
408847,
408848,
},
["Ping contrôleur NE M’UTILISEZ PAS"] = {
408849,
},
["Create Artifact Loot [DNT]"] = {
408852,
433090,
433091,
},
["Foi absolue"] = {
408853,
410183,
},
["Create Red Herring loot [DNT]"] = {
408854,
},
["Shadow Missiles to Shadowflame Vial [DNT]"] = {
408859,
408860,
},
["Fire to Shadowflame Vial Missiles [DNT]"] = {
408861,
408862,
408863,
},
["Shadow to Shadowflame Vial Missiles [DNT]"] = {
408864,
408865,
408866,
},
["Poste de collecte"] = {
408867,
408868,
408943,
},
["Analyse…"] = {
408869,
},
["Voraxian Ping (DNT)"] = {
408870,
},
["[DNT] Aberrus - Sound Reducer - Sconce/Tank Volume Reduction"] = {
408871,
},
["Amélioration stimulante"] = {
408872,
},
["Expéditions de la grotte de Zaralek"] = {
408876,
},
["Échantillon de tissu"] = {
408886,
},
["Flamme commotionnelle"] = {
408901,
408904,
},
["[DNT] Drums Visual"] = {
408902,
},
["[DNT] Cast Summon Drums"] = {
408905,
},
["Conduire la diligence de Monsieur Ombre"] = {
408907,
409565,
},
["[DNT] Hold Potion"] = {
408908,
},
["[DNT] Excavation All Cooldown"] = {
408909,
},
["[DNT] Ping Wrathion's Mount - Start Flight Path"] = {
408910,
},
["Appât de magma ancien"] = {
408912,
408913,
408919,
},
["[DNT] Spore Loc Found"] = {
408914,
},
["Appât de magma"] = {
408915,
},
["Jouer des tambours en peau farouche"] = {
408918,
},
["[DNT] Power Stack Test + Credit Tracker"] = {
408922,
},
["Flammes jumelles"] = {
408923,
408927,
409647,
409648,
},
["[DNT] Reverse Cast Ride Seat 1 - Wrathion"] = {
408925,
},
["Flammes corrompues"] = {
408929,
408931,
408933,
470226,
1257542,
},
["Flammes incinératrices"] = {
408930,
408932,
408934,
},
["[DNT] Random Event Cooldown"] = {
408935,
},
["Récupération du Gardeterre"] = {
408937,
},
["Célérité mesurée de Garram"] = {
408938,
},
["[DNT] Reverse Cast Ride Seat 1 - Sabellian"] = {
408941,
},
["Analyse terminée"] = {
408942,
},
["Enter Prototype 02 (DNT)"] = {
408945,
},
["Souffle purificateur"] = {
408946,
408947,
408957,
},
["Roggy"] = {
408949,
},
["Scan Me [DNT]"] = {
408951,
},
["[DNT] Push Loot: Hearthstone"] = {
408952,
},
["[DNT] Hold Raw Gems"] = {
408954,
},
["Calm Gumm"] = {
408958,
},
["Inspiration sublime de Gemmily"] = {
408964,
},
["Évènement Sabellian Ch2 à Ch3"] = {
408968,
},
["Trait draconique"] = {
408970,
},
["Q09 - Market Event"] = {
408974,
},
["Glissedrake du gladiateur d’obsidienne"] = {
408977,
},
["Q09 - Market Crystal Drop"] = {
408978,
408979,
408982,
},
["Q09 - Market - Kill Credit"] = {
408981,
},
["Harmonie terradiance"] = {
408983,
},
["10.1 - Aura Stacks - FOR TESTING ONLY - pt 1 [DNT]"] = {
408986,
},
["10.1 - Aura Stacks - FOR TESTING ONLY - pt 2 [DNT]"] = {
408990,
},
["Q09 - Myrrit - Kill Credit"] = {
408997,
409424,
409430,
409431,
},
["[DNT] Summon Rock Viper"] = {
408998,
},
["Kill Credit - Blue Racer Won"] = {
408999,
},
["Dummy Spell Event"] = {
409006,
},
["Q09 - Boxers - Fight Offer Ping"] = {
409008,
},
["[DNT] Holding Shovel"] = {
409015,
},
["Pâtée infectée"] = {
409018,
409042,
},
["Déterré par séisme"] = {
409019,
},
["Rambling with Rupert - WQ [DNT]"] = {
409020,
409021,
},
["Colis lâché"] = {
409024,
},
["Kill Credit - Teal Racer Won"] = {
409025,
},
["Kill Credit - Roggy Racer Won"] = {
409027,
},
["Kill Credit - Orange Racer Won"] = {
409028,
},
["Émergence flairane"] = {
409029,
},
["Enfouissement flairan"] = {
409031,
},
["Escargot de guerre vicieux"] = {
409032,
409034,
},
["[DNT]Worldstate checker"] = {
409033,
},
["Sens du danger"] = {
409035,
},
["Trait de déplacement"] = {
409036,
409037,
410737,
410776,
},
["Masse figée"] = {
409041,
410357,
410360,
410361,
},
["Threat Ping [DNT]"] = {
409043,
1283315,
},
["Q06a - Abandon Cancels"] = {
409046,
},
["[DNT] Reset Myrrit to Entrance"] = {
409047,
},
["[DNT] RP"] = {
409048,
},
["Sauvetage d’Irion"] = {
409049,
},
["Q06a - Rescue Wrathion"] = {
409050,
},
["Aura du véhicule emprunté"] = {
409052,
},
["[DNT] Pick Up Object"] = {
409053,
409055,
409061,
409118,
409695,
411998,
},
["Lave suintante"] = {
409058,
},
["[DNT] Invisibility Channel"] = {
409072,
},
["Objet de valeur des Flairans de Terreau"] = {
409074,
},
["Célérité du crépuscule"] = {
409077,
},
["[DNT] Whelp - Race - Black - Start - 001"] = {
409083,
},
["[DNT] Hold Up Shovel"] = {
409085,
},
["Gratitude chaleureuse du maître du four"] = {
409087,
},
["Q06a - Skip Ending RP"] = {
409088,
},
["Maîtrise : Main de Lumière"] = {
409089,
},
["Disparition + apparition (jusqu’à annulation)"] = {
409090,
461977,
},
["Souvenir de liens renoués"] = {
409092,
},
["Volée magmatique"] = {
409095,
},
["Invocations cristallines"] = {
409110,
},
["Q07a - Conditional POI Aura - Relic 3"] = {
409111,
},
["Q07a - Conditional POI Aura - Relic 1"] = {
409112,
},
["Kill Credit: Objective Complete - AoE [DNT]"] = {
409116,
},
["Bougie enflammée"] = {
409119,
},
["[DNT] Summon Muster"] = {
409122,
},
["[DNT] Cast Summon Muster"] = {
409124,
},
["Boussole d’explorateur honoraire"] = {
409125,
},
["Play Scene PH [DNT]"] = {
409130,
409131,
409162,
409178,
409180,
409182,
409208,
},
["[DNT] Holding Cloth"] = {
409132,
},
["Play RTC: 10.1 - Campaign - C2 - RTC C (YGR) [DNT] - PH"] = {
409134,
},
["Générosité digne de Rossmar"] = {
409136,
},
["Q06a - Player Opening Invis"] = {
409137,
},
["Pestilence sauvage"] = {
409139,
409183,
},
["[DNT] Cancel Stun"] = {
409141,
},
["Play RTC: 10.1 - Campaign - C2 - RTC A (YGR) [DNT] - PH"] = {
409146,
},
["Mitaines d’excavation flairanes"] = {
409147,
},
["Play RTC: 10.1 - Campaign - C2 - RTC B (YGR) [DNT] - PH"] = {
409148,
},
["Test d’Alex"] = {
409155,
},
["[DNT]Golem Clickable"] = {
409156,
},
["Q05 - Abandon Spell"] = {
409159,
413700,
},
["Friandises pour Timide"] = {
409167,
409176,
409181,
},
["Friandises pour Sournois"] = {
409168,
409203,
409204,
},
["Niffen Diggin' Mits [DNT]"] = {
409169,
},
["Friandises pour Flambos"] = {
409171,
409200,
409201,
},
["Friandises pour Roggy"] = {
409173,
409206,
409207,
},
["Absorption de ténèbres"] = {
409177,
418134,
},
["[DNT] Kill Credit Ping"] = {
409179,
464738,
465359,
},
["Anim [DNT]"] = {
409186,
409202,
445170,
1216065,
1216103,
1216106,
1247561,
1279945,
1279947,
},
["Q02 - Abandon/Complete"] = {
409187,
},
["Emballement élémentaire"] = {
409190,
},
["Totem - Periodic Energize Demon Creator [DNT]"] = {
409192,
},
["Q06a - Cancel Invis Phase"] = {
409194,
},
["Riverbed - Major Find - Clear All + Despawn [DNT]"] = {
409195,
},
["Q06a - Player Opening Invis Aura"] = {
409197,
},
["Cosmetic - Stealth [DNT]"] = {
409199,
},
["Cosmetic - Conversation [DNT]"] = {
409205,
},
["Ping d’escargot"] = {
409209,
409344,
409376,
409380,
},
["Q06 - Accept Spell"] = {
409210,
409211,
409212,
411247,
411248,
},
["Trait d’azur"] = {
409216,
},
["Prouesse d’azur"] = {
409217,
},
["Conférer des souvenirs anciens"] = {
409218,
412255,
},
["[DNT] Room Screen Effect"] = {
409219,
409220,
409221,
},
["[DNT]Conduit Stalker Top Visual Aura"] = {
409222,
},
["Armature de gantelet récupérée"] = {
409224,
},
["Ch04 - Everyone Go [DNT]"] = {
409225,
},
["Ponction de pouvoir"] = {
409226,
},
["Cosmetic - Defender Spawn [DNT]"] = {
409227,
},
["Soutien de Shalasar – Orbes"] = {
409229,
},
["Choisir la quête"] = {
409236,
1234872,
},
["[DNT] Near Deephollow Lake"] = {
409237,
},
["Récupérer la tête"] = {
409244,
414972,
414980,
414981,
},
["Lâcher la tête"] = {
409245,
},
["[DNT] Lifting"] = {
409246,
},
["Generic Blocker Aura [DNT]"] = {
409247,
460442,
464327,
},
["[DNT] Cave C Safety"] = {
409248,
409252,
},
["Head Respawn Trigger[DNT]"] = {
409253,
},
["Scareloc Quest Aura [DNT]"] = {
409254,
},
["[DNT] First Trip to Races"] = {
409255,
},
["Appât à pince-de-magma"] = {
409257,
409265,
409269,
409296,
},
["Explosion extinctrice"] = {
409260,
409261,
409266,
409268,
410901,
414300,
416259,
419278,
419279,
419282,
},
["Personal Detection Area Trigger [DNT]"] = {
409262,
},
["Récupérer la sphère"] = {
409264,
},
["Particules de possibilité"] = {
409267,
409274,
419934,
419954,
},
["Pointes de terre pourfendeuses"] = {
409283,
409287,
409288,
409297,
409590,
410903,
},
["Des chercheurs sous le feu"] = {
409284,
},
["Spray Tutorial [DNT]"] = {
409289,
},
["[DNT] Cursed"] = {
409290,
},
["[DNT] Magma Puddle"] = {
409294,
},
["Recharger la Vigueur"] = {
409295,
409302,
},
["Ombres rémanentes"] = {
409299,
},
["Aberrus Entrance RP Conversation Scene 12"] = {
409300,
},
["Lâcher la sphère"] = {
409301,
},
["Sphere Respawn Trigger[DNT]"] = {
409303,
},
["[DNT] Zaralek Cavern - Ambience Controller for Loamm"] = {
409305,
},
["Bec ardent"] = {
409307,
},
["Appât à flagelleur des profondeurs"] = {
409308,
409309,
},
["Q09 - Start Drogboxer Sparring"] = {
409310,
},
["Start Excavation Ping (DNT)"] = {
409312,
435221,
435226,
},
["Table rase"] = {
409313,
},
["[DNT] Channel to Major Find"] = {
409314,
},
["Stop Excavation Ping (DNT)"] = {
409316,
},
["Test Kill Credit Spell [DNT]"] = {
409318,
},
["Mode observation"] = {
409319,
},
["Lâcher le bras"] = {
409321,
},
["Récupérer le bras"] = {
409322,
},
["Arm Respawn Trigger[DNT]"] = {
409323,
},
["[DNT] Smelly Location Agrul Dig"] = {
409327,
},
["Ombreflamme instable"] = {
409328,
},
["Peau réactive"] = {
409329,
410256,
},
["Imprégnation de nature"] = {
409332,
409334,
409384,
},
["Imprégnation d’ombre"] = {
409340,
409341,
410653,
},
["Imprégnation sacrée"] = {
409342,
409343,
410680,
},
["Scareloc Spawn Viz [DNT]"] = {
409345,
},
["Ténacité de flagelleur"] = {
409347,
},
["Position par défaut"] = {
409350,
},
["Lunettes du combattant d’obsidienne en tissu"] = {
409351,
},
["Lunettes du combattant d’obsidienne en cuir"] = {
409353,
},
["Eaux de mer"] = {
409354,
462424,
462425,
},
["Lunettes du combattant d’obsidienne en mailles"] = {
409355,
},
["Lunettes du combattant d’obsidienne en plaques"] = {
409356,
},
["[DNT] Buzzing Orbs charge"] = {
409357,
},
["In the Attunement Location [DNT]"] = {
409360,
},
["10.1.5 Warlock Expansion - Darkmoon Faire Teleport [DNT]"] = {
409366,
},
["Restauration effectuée"] = {
409369,
423447,
},
["Paré à transpirer"] = {
409370,
},
["Contrôle de bordure"] = {
409371,
409586,
409588,
},
["Perturber la terre"] = {
409373,
409415,
},
["Sifflet"] = {
409378,
},
["Ombre et flamme"] = {
409385,
410808,
1221620,
1221634,
1221647,
1221695,
1221698,
1221746,
1221747,
1221831,
1222390,
},
["Haltérophilie"] = {
409389,
431718,
},
["Pluie diluvienne"] = {
409391,
},
["Push Conversation [DNT]"] = {
409392,
},
["Claquement sismique"] = {
409398,
},
["Shadow Power [DNT]"] = {
409399,
},
["Flame Power [DNT]"] = {
409400,
},
["Fiery Meteor Timer [DNT]"] = {
409401,
},
["Coalescing Void Timer [DNT]"] = {
409402,
},
["Package Dropped"] = {
409409,
409481,
},
["Frénésie sucrée !"] = {
409410,
},
["Searching Through Myrrit Treasure (DNT)"] = {
409419,
409421,
409426,
},
["Searching Through Bag - Crystal Drop (DNT)"] = {
409425,
},
["Étoile silencieuse"] = {
409434,
409600,
410762,
},
["Ichor incendiaire"] = {
409437,
},
["Appel de la voix"] = {
409442,
},
["Voix de l’étoile silencieuse"] = {
409443,
411780,
},
["Inside Tank [DNT]"] = {
409446,
},
["Puissance inimaginable"] = {
409447,
},
["Usurpation de l’Au-delà"] = {
409449,
},
["[DNT] Spellvis for Staff"] = {
409452,
},
["Leave Area Reset [DNT]"] = {
409454,
},
["Afflux de terre"] = {
409456,
409584,
410712,
410715,
410719,
414452,
455590,
457566,
},
["Q09 - Boxers - Cancel Conversation"] = {
409458,
},
["Q09 - Classroom - Cancel Conversation"] = {
409460,
},
["Q09 - Market - Cancel Conversation"] = {
409461,
},
["Défenses renforcées"] = {
409462,
},
["DNT - Loamm Niffen - Rank 19 Unlock Quest"] = {
409466,
},
["Esprit empoisonné"] = {
409470,
},
["Heaumes de drake"] = {
409471,
},
["Purge de lave"] = {
409473,
409474,
409476,
},
["Mot inspiré"] = {
409479,
},
["Tranchants empoisonnés"] = {
409483,
409587,
},
["Convo [DNT]"] = {
409484,
409485,
447147,
447163,
},
["Insigne des Flairans de Terreau"] = {
409490,
409643,
411580,
425591,
},
["Cosmetic - Sleep Zzz - Very Small Zs - Snail"] = {
409491,
},
["Cri affligé"] = {
409492,
},
["Dissipation du Vide"] = {
409496,
409505,
},
["[DNT] Spellvis for Ruby Observer"] = {
409497,
},
["[DNT] Spellvis for Hood"] = {
409500,
},
["Braises flamme-noire"] = {
409502,
},
["[DNT] Spellvis for Shoulders"] = {
409506,
},
["[DNT] Aura: Combat Phase"] = {
409508,
409556,
},
["Placement de bougie"] = {
409509,
409548,
},
["Conduire une bécane"] = {
409511,
409795,
},
["Accès au reliquaire"] = {
409513,
},
["[DNT]Incense Herbs Aura"] = {
409514,
},
["Transporte des pièces de peurloc"] = {
409518,
},
["[DNT]Incense Herbs"] = {
409523,
},
["[DNT]Incense Slime Kill Credit and Aura Cancel"] = {
409529,
},
["FX Test Shader [DNT]"] = {
409531,
422531,
1249816,
},
["[DNT] Enable Repair"] = {
409533,
},
["Assemble Scareloc [DNT]"] = {
409536,
},
["Place Me (DNT)"] = {
409546,
},
["Tambours en écailles lustrées"] = {
409555,
},
["Tambours en peau"] = {
409557,
},
["Blessure temporelle"] = {
409560,
409722,
409992,
409993,
409994,
},
["Boulder Visual"] = {
409577,
},
["Préchargement de l’annulation du verrouillage"] = {
409591,
},
["Rayon élémentaire de feu"] = {
409594,
410331,
410339,
410343,
},
["Façade croulante"] = {
409595,
409596,
409597,
409598,
},
["Ensemble : tenue expérimentale de Dragon noir ouvragée"] = {
409603,
},
["Arrachage d’âme"] = {
409604,
},
["Saccage d’âme"] = {
409605,
409836,
},
["Faucheur d’âmes"] = {
409606,
},
["Téléportation : Azmerloth"] = {
409609,
},
["Téléportation : réservoir du Bastion de Tyr"] = {
409610,
},
["Rune de Vantus : écho de Neltharion"] = {
409617,
409618,
411490,
411491,
411536,
411537,
},
["Rune de Vantus : Kazzara, née des enfers"] = {
409619,
409620,
411469,
411470,
411471,
411507,
411513,
},
["Rune de Vantus : élémentaire d’ombreflamme"] = {
409621,
409622,
411476,
411477,
411514,
411515,
},
["Rune de Vantus : expériences oubliées"] = {
409623,
409624,
411478,
411479,
411516,
411517,
},
["Rune de Vantus : invasion zaqali"] = {
409625,
409626,
411480,
411481,
411523,
411526,
},
["Rune de Vantus : Rashok"] = {
409627,
409628,
411483,
411485,
411527,
411528,
},
["[DNT] World Generic Dismount Pulse"] = {
409631,
},
["Expiration pulvérisante"] = {
409633,
409634,
409635,
409642,
409667,
409875,
417484,
},
["Rune de Vantus : Zskarn, l’Intendant vigilant"] = {
409637,
409638,
411486,
411487,
411530,
411532,
},
["Rune de Vantus : Magmorax"] = {
409639,
409640,
411488,
411489,
411534,
411535,
},
["Rune de Vantus : squammandant Sarkareth."] = {
409641,
409644,
},
["Feux de Fel"] = {
409645,
},
["Compensation d’expédition"] = {
409646,
},
["Préparation…"] = {
409650,
438979,
},
["Braises d’ombrefeu"] = {
409652,
},
["Suivi d’harmonisation d’objet"] = {
409653,
},
["Pique d’harmonisation d’objet"] = {
409655,
409656,
},
["Smelly Disturbed Dirt [DNT]"] = {
409657,
},
["Attune Item Ping (DNT)"] = {
409661,
409662,
409663,
},
["Mode divination"] = {
409668,
431142,
},
["Rugissement de Dragon noir"] = {
409670,
409673,
409674,
},
["Chrono-protection"] = {
409676,
409678,
},
["Saisie…"] = {
409680,
1302187,
},
["Infusion sacrée"] = {
409681,
414214,
},
["Flamme d’ombre"] = {
409682,
},
["Feu enchanté"] = {
409683,
},
["Essence de givre"] = {
409684,
},
["Gel de l’ombre"] = {
409685,
411579,
},
["Givre enchanté"] = {
409686,
},
["Essence d’ombre"] = {
409688,
},
["Ombre enchantée"] = {
409690,
},
["Tacticien patient"] = {
409692,
409729,
},
["Renforcement de magma"] = {
409696,
},
["[DNT]Incense Crystals"] = {
409700,
},
["[DNT]Incense Crystals Aura"] = {
409702,
},
["Souffle de feu effroyable"] = {
409703,
409704,
},
["Ping d’agressivité"] = {
409705,
1287216,
},
["Lancer !"] = {
409707,
413702,
450953,
450954,
},
["Fureur de Ruvaraad"] = {
409708,
},
["Fire Cast [DNT]"] = {
409709,
},
["Suivi de récompense hebdomadaire – Chercheurs sous le feu – pallier 4"] = {
409710,
},
["Earth Cast [DNT]"] = {
409712,
},
["Suivi de récompense hebdomadaire – Chercheurs sous le feu – pallier 3"] = {
409714,
},
["Suivi de récompense hebdomadaire – Chercheurs sous le feu – pallier 2"] = {
409715,
},
["Suivi de récompense hebdomadaire – Chercheurs sous le feu – pallier 1"] = {
409716,
},
["Q09 - End Drogboxer Sparring"] = {
409717,
},
["[DNT] Spell Fizzle"] = {
409718,
},
["Aura d’agressivité"] = {
409719,
},
["[DNT] Enchant Hat"] = {
409720,
},
["Incantation de liberté"] = {
409721,
},
["Sécurité magique du poussiériste"] = {
409723,
},
["Rite de Ruvaraad"] = {
409725,
},
["Invocation de flagelleur des profondeurs insaisissable"] = {
409726,
},
["Invocation de griffe-de-pierre insaisissable"] = {
409727,
},
["Invocation de tranchepierre cristallécailles insaisissable"] = {
409728,
},
["Invocation de vipère insaisissable"] = {
409730,
409740,
},
["[DNT] Defender Aura"] = {
409732,
},
["Invocation de crochet-de-lave insaisissable"] = {
409733,
},
["Invocation de cobra de magma insaisissable"] = {
409734,
},
["Défense d’Ardenthal"] = {
409735,
412541,
},
["Invocation d’arpenteur des profondeurs insaisissable"] = {
409736,
},
["Invocation d’arpenteur des profondeurs colossal insaisissable"] = {
409739,
},
["Invocation de crochet-de-schiste insaisissable"] = {
409741,
},
["Invocation d’arpenteur du soufre insaisissable"] = {
409742,
},
["Invocation d’arpenteur du soufre colossal insaisissable"] = {
409743,
},
["Tempête rasante"] = {
409745,
409747,
},
["Mot de l’ombre : Perfidie"] = {
409746,
},
["Attaque frénétique"] = {
409756,
},
["Attaque fracassante"] = {
409757,
},
["Prendre l’hélicoptère guidé"] = {
409764,
409770,
},
["Infirmité"] = {
409765,
458036,
458219,
},
["[DNT] Agrul Dig"] = {
409767,
},
["[DNT] Wearing Glasses"] = {
409771,
},
["Humeur glaciale"] = {
409772,
411551,
},
["[DNT] Throw Seeds"] = {
409773,
},
["Éclats d’obsidienne"] = {
409776,
},
["[DNT] Book Visual"] = {
409777,
},
["[DNT] Hold Magnifying Glass"] = {
409790,
},
["Force volcanique"] = {
409833,
},
["Instincts espiègles"] = {
409835,
},
["Trousse médicale de campagne"] = {
409839,
409923,
},
["Draconic Phial Cauldron Tracker (DNT)"] = {
409840,
409871,
},
["Drop Potion (DNT)"] = {
409841,
},
["Drop Fire Candle (DNT)"] = {
409844,
},
["Drop Rock (DNT)"] = {
409845,
},
["Éclats flamboyants"] = {
409848,
},
["Champ-gelé"] = {
409850,
413440,
440747,
440759,
455090,
},
["Créations pulvérisantes"] = {
409879,
409882,
409883,
409884,
},
["Dispersion de pierre"] = {
409881,
409969,
},
["Piétinement lacérant"] = {
409885,
},
["[DNT] Smell-o-vision"] = {
409886,
},
["[DNT] Teleport for Vault failsafe 2"] = {
409887,
},
["Ingéniosité odorante de Scridorsa"] = {
409888,
},
["Cendres d’ombreflamme flamboyantes"] = {
409891,
},
["Ivre"] = {
409892,
1216714,
1216719,
1216720,
1259494,
},
["Personnage-joueur"] = {
409897,
417800,
},
["Buff 1 [DNT]"] = {
409901,
},
["Buff 2 [DNT]"] = {
409902,
},
["Buff 3 [DNT]"] = {
409903,
},
["Attrape-truc"] = {
409912,
409926,
434664,
},
["Trousse médicale de campagne – secourisme"] = {
409915,
},
["Attaque étourdissante"] = {
409921,
},
["Perforation dimensionnelle"] = {
409927,
409937,
409939,
411224,
},
["[DNT] Burrow and Teleport"] = {
409948,
},
["Push Loot [DNT]"] = {
409950,
421100,
421108,
421113,
421114,
421116,
421117,
425764,
1217832,
1231802,
1249048,
1256594,
1257862,
1257971,
1257972,
1257973,
1257974,
1257975,
1257976,
1257977,
1257978,
1257979,
1258413,
1265413,
1269188,
},
["Fureur embrasée"] = {
409964,
},
["[DNT] Neltharion Stats"] = {
409970,
},
["Rage d’enfer"] = {
409973,
409975,
409980,
},
["Aller à Tal’gurub"] = {
409982,
409985,
409986,
413838,
},
["Victoire symbolique"] = {
409987,
457062,
457167,
},
["Abandon du joueur"] = {
409989,
},
["Flag Hat Negotiation Step 1 Complete [DNT]"] = {
409991,
},
["[DNT] Holding Fishing Rod"] = {
409995,
},
["[DNT] Practice Cast"] = {
409997,
},
["[DNT] Successful Cast"] = {
409998,
},
["[DNT] Burrow and Teleport 2"] = {
410000,
},
["Imprégnation âmecroc"] = {
410007,
},
["Vagabondage merveilleux d’Outillo"] = {
410017,
},
["Fracture primordiale"] = {
410018,
},
["Célérité naturelle"] = {
410022,
},
["Incantation ombreuse"] = {
410024,
411708,
},
["Energy [DNT]"] = {
410066,
},
["Aiding the Accord - Cave - Quest Complete [DNT]"] = {
410067,
},
["Aiding the Accord - Suffusion - Quest Complete [DNT]"] = {
410068,
},
["Aiding the Accord - Researchers - Quest Complete [DNT]"] = {
410069,
},
["Déferlement d’ombreflamme"] = {
410070,
},
["Voie du flibustier"] = {
410071,
},
["Voie de la putrescence"] = {
410074,
},
["Énergie d’Ombreflamme"] = {
410075,
410077,
410084,
},
["Voie du Gardeterre"] = {
410078,
},
["Voie du domaine des Vents"] = {
410080,
},
["Vitalité âmecroc"] = {
410082,
},
["Dissonance aspirante"] = {
410087,
410088,
},
["Tambour de Dinn"] = {
410127,
},
["Drogbar à boissons"] = {
410128,
},
["Minuit à la foire"] = {
410129,
},
["Tom"] = {
410130,
},
["Brouette de recherches"] = {
410132,
},
["Chope lancée"] = {
410133,
},
["Protection de ligne temporelle"] = {
410134,
410136,
410314,
410316,
414330,
414332,
414333,
414363,
414365,
414654,
414655,
},
["Ragoût brûlant de Fiola"] = {
410135,
},
["Écaille de Dragon perdue"] = {
410137,
410148,
},
["Progression écrasante"] = {
410138,
411639,
411703,
},
["[DNT] Eat Stew"] = {
410141,
},
["[DNT] Horseman Cackle"] = {
410143,
410146,
},
["Rescue credit [DNT]"] = {
410149,
},
["[DNT] Control Aura"] = {
410150,
},
["[DNT] Cancel Control Aura"] = {
410151,
},
["Flag Player can see Hat in Vendor [DNT]"] = {
410152,
},
["Esprit d’ombreflamme"] = {
410153,
410159,
},
["10.1 Zaralek - Glimmerogg - Drogbar - Carry Torch (MDE)"] = {
410154,
},
["[DNT] Capture Mode"] = {
410155,
},
["Flag Hat Negotiation Step 2 Complete [DNT]"] = {
410157,
},
["Flag Hat Negotiation Step 3 Complete [DNT]"] = {
410158,
},
["[DNT] Hold Grub"] = {
410160,
},
["[DNT] Throw Cage - Default"] = {
410161,
},
["[DNT] Myrrit Ride Vehicle"] = {
410162,
410171,
},
["[DNT] Hold Snail"] = {
410164,
},
["[DNT] Myrrit Guardian"] = {
410165,
},
["[DNT] Quit Throw Mode"] = {
410166,
},
["[DNT] Hold Root"] = {
410168,
},
["[DNT] Hot Head"] = {
410170,
},
["Rituel magmatique"] = {
410172,
410177,
410178,
411205,
412264,
412287,
},
["Effondrement imminent"] = {
410179,
410375,
410376,
410377,
410379,
410380,
410382,
410383,
410385,
410386,
410388,
410389,
410390,
410391,
410392,
410393,
410395,
410396,
410397,
410398,
410399,
410400,
410401,
410402,
410403,
410404,
410405,
},
["[DNT] Myrrit Interact"] = {
410180,
},
["Allowed in Caves [DNT]"] = {
410181,
},
["Évacuation de la grotte"] = {
410184,
},
["Eject Player [DNT]"] = {
410185,
},
["Haut-de-forme étrange"] = {
410186,
410192,
},
["Lancement de quête de vol"] = {
410194,
},
["Lancement de quête de vol de la Horde"] = {
410195,
},
["Lancement de quête de vol de l’Alliance"] = {
410196,
},
["[DNT] Oathbinder"] = {
410197,
},
["Rayon élémentaire de glace"] = {
410198,
410337,
410340,
410341,
},
["Rayon élémentaire de terre"] = {
410203,
410329,
410330,
410336,
},
["Rayon élémentaire d’air"] = {
410204,
410335,
410338,
410342,
},
["Bon de multipropriété de Phosphorogg"] = {
410206,
},
["[DNT] Cudgel Screenshake"] = {
410208,
},
["Death Plane [DNT]"] = {
410210,
410212,
411009,
411010,
424149,
424151,
},
["Start Dig [DNT]"] = {
410211,
},
["[DNT] Wallclimb Indicator Visual"] = {
410213,
410237,
},
["Partenaire de fouilles de Myrrit"] = {
410214,
},
["Burrow with Player [DNT]"] = {
410215,
},
["Ténacité terrestre"] = {
410218,
},
["Shadowflame Power [DNT]"] = {
410221,
},
["Gloom Conflagration Timer [DNT]"] = {
410222,
},
["[DNT] Test Spell for Area Fill"] = {
410224,
},
["Immolation ombreuse"] = {
410226,
},
["Targe d’impact en acier infernal"] = {
410229,
455213,
},
["Crème de Ponzo"] = {
410242,
410281,
},
["Maître berger"] = {
410248,
410259,
},
["Barrière radieuse"] = {
410249,
414493,
415828,
1248847,
1248865,
1249595,
1261023,
},
["Destin périlleux"] = {
410253,
439606,
},
["Suzerain"] = {
410260,
1281364,
1281365,
},
["Encas déchirant"] = {
410267,
468484,
},
["[DNT] Spellvis for Spectral State"] = {
410268,
},
["Mannequin de canard géant"] = {
410269,
},
["Vide tenace"] = {
410270,
410271,
1257597,
1257599,
1257602,
1257604,
1257610,
},
["Invocation d’un Drogbar serviable"] = {
410273,
410274,
410282,
410283,
},
["Morceau de chair"] = {
410277,
410279,
410286,
1257612,
1257616,
1257720,
},
["Souris renifleuse"] = {
410280,
},
["Par les cornes"] = {
410284,
},
["Pince claquante"] = {
410288,
465735,
},
["Canalisation d’alpha"] = {
410300,
410826,
},
["Armure de forge-sang"] = {
410301,
410305,
},
["Chargement de cristal"] = {
410306,
},
["[DNT] Personal Aura Test"] = {
410312,
},
["[DNT] Submerge"] = {
410313,
},
["[DNT] Personal Aura A"] = {
410317,
},
["Garde-sort"] = {
410320,
},
["Globule de paillettes gélatineuses"] = {
410322,
410323,
},
["Paillettes gélatineuses"] = {
410324,
},
["Transporte un bébé murloc"] = {
410325,
410378,
410384,
410744,
410796,
},
["[DNT] Personal Aura B"] = {
410326,
},
["Accélération de ligne temporelle"] = {
410327,
410332,
410394,
414496,
414600,
},
["Lancer le bébé murloc"] = {
410328,
410381,
410387,
410746,
410794,
410797,
410799,
},
["Bave des profondeurs"] = {
410333,
},
["Résultats"] = {
410345,
},
["Rejet de ligne temporelle"] = {
410349,
410356,
410359,
413976,
},
["Étirement du temps"] = {
410352,
410355,
413924,
414356,
},
["Harmonisation sauvage"] = {
410354,
410406,
},
["[DNT] Personal Trainer Visual"] = {
410363,
},
["[DNT] Unearth Tablet"] = {
410366,
410367,
410368,
},
["Summon Shards [DNT]"] = {
410372,
},
["Pleurer"] = {
410374,
},
["Faveur de ligne temporelle"] = {
410407,
410411,
410413,
410415,
410416,
},
["Start Dig: Puzzle 24 [DNT]"] = {
410408,
410410,
},
["Scale Block Self Ping [DNT]"] = {
410419,
},
["Remove 1 Stack: Progress + Reaction (Ping Clones+Summon) [DNT]"] = {
410420,
},
["Start Dig: Puzzle 25 [DNT]"] = {
410421,
410423,
},
["Start Dig: Puzzle 26 [DNT]"] = {
410424,
410426,
},
["Start Dig: Puzzle 27 [DNT]"] = {
410427,
410429,
},
["Start Dig: Puzzle 28 [DNT]"] = {
410430,
410432,
},
["Start Dig: Puzzle 01 [DNT]"] = {
410433,
410435,
},
["Start Dig: Puzzle 02 [DNT]"] = {
410436,
410438,
},
["Start Dig: Puzzle 03 [DNT]"] = {
410439,
410444,
},
["Start Dig: Puzzle 04 [DNT]"] = {
410440,
410442,
},
["Start Dig: Puzzle 05 [DNT]"] = {
410445,
410447,
},
["Start Dig: Puzzle 06 [DNT]"] = {
410448,
410450,
},
["Start Dig: Puzzle 08 [DNT]"] = {
410451,
410453,
},
["Start Dig: Puzzle 09 [DNT]"] = {
410454,
410456,
},
["Start Dig: Puzzle 10 [DNT]"] = {
410457,
410459,
},
["Start Dig: Puzzle 11 [DNT]"] = {
410460,
410462,
},
["Start Dig: Puzzle 12 [DNT]"] = {
410463,
410465,
},
["Start Dig: Puzzle 13 [DNT]"] = {
410466,
410468,
},
["Start Dig: Puzzle 14 [DNT]"] = {
410469,
410471,
},
["Start Dig: Puzzle 15 [DNT]"] = {
410472,
410474,
},
["Start Dig: Puzzle 16 [DNT]"] = {
410475,
410477,
},
["Start Dig: Puzzle 17 [DNT]"] = {
410478,
410480,
},
["Start Dig: Puzzle 18 [DNT]"] = {
410481,
410483,
},
["Start Dig: Puzzle 19 [DNT]"] = {
410484,
410486,
},
["Start Dig: Puzzle 20 [DNT]"] = {
410487,
410489,
},
["Start Dig: Puzzle 21 [DNT]"] = {
410490,
410492,
},
["Start Dig: Puzzle 22 [DNT]"] = {
410493,
410495,
},
["Zone de repos"] = {
410499,
},
["Despawn All Personal Phases [DNT]"] = {
410505,
},
["Frappe catastrophique"] = {
410506,
410516,
410535,
410540,
},
["Chaleur explosive"] = {
410509,
451812,
},
["In Personal Phase (Waiting for Clean Up) [DNT]"] = {
410512,
},
["[DNT] Time Traps Stalker - Manage Despawn Aura"] = {
410514,
},
["Baguette de feu"] = {
410519,
},
["Start Dig: Puzzle 07 [DNT]"] = {
410523,
410525,
410974,
410976,
},
["Bravoure"] = {
410530,
410531,
410532,
410964,
413922,
432919,
},
["Effluves fongiques fétides"] = {
410533,
},
["Chute de braises"] = {
410537,
410538,
410539,
421328,
421329,
421332,
421333,
421334,
427252,
},
["Intro de Kazzara"] = {
410541,
},
["[DNT] P2 Energize"] = {
410545,
410619,
410628,
410656,
},
["[DNT] Follow - Summon - Puzzle 1"] = {
410548,
},
["[DNT] Myrrit Guardian - Puzzle 1"] = {
410549,
},
["[DNT] Follow - Summon - Puzzle 2"] = {
410550,
},
["[DNT] Follow - Summon - Puzzle 3"] = {
410551,
},
["[DNT] Myrrit Guardian - Puzzle 4"] = {
410552,
},
["[DNT] Follow - Summon - Puzzle 4"] = {
410553,
},
["[DNT] Myrrit Guardian - Puzzle 27"] = {
410554,
},
["[DNT] Myrrit Guardian - Puzzle 3"] = {
410556,
},
["[DNT] Follow - Summon - Puzzle 5"] = {
410557,
},
["[DNT] Myrrit Guardian - Puzzle 5"] = {
410558,
},
["[DNT] Follow - Summon - Puzzle 6"] = {
410560,
},
["[DNT] Myrrit Guardian - Puzzle 6"] = {
410561,
},
["[DNT] Follow - Summon - Puzzle 7"] = {
410562,
},
["[DNT] Myrrit Guardian - Puzzle 7"] = {
410563,
},
["[DNT] Follow - Summon - Puzzle 8"] = {
410564,
},
["[DNT] Follow - Summon - Puzzle 9"] = {
410565,
},
["[DNT] Follow - Summon - Puzzle 10"] = {
410566,
},
["[DNT] Follow - Summon - Puzzle 11"] = {
410567,
},
["[DNT] Follow - Summon - Puzzle 12"] = {
410568,
},
["[DNT] Follow - Summon - Puzzle 13"] = {
410569,
},
["[DNT] Follow - Summon - Puzzle 14"] = {
410570,
},
["[DNT] Follow - Summon - Puzzle 15"] = {
410571,
},
["[DNT] Follow - Summon - Puzzle 16"] = {
410572,
},
["[DNT] Follow - Summon - Puzzle 17"] = {
410573,
},
["[DNT] Follow - Summon - Puzzle 18"] = {
410574,
},
["[DNT] Follow - Summon - Puzzle 19"] = {
410575,
},
["[DNT] Follow - Summon - Puzzle 20"] = {
410576,
},
["[DNT] Follow - Summon - Puzzle 21"] = {
410577,
},
["[DNT] Follow - Summon - Puzzle 22"] = {
410578,
},
["[DNT] Follow - Summon - Puzzle 23"] = {
410579,
},
["[DNT] Follow - Summon - Puzzle 24"] = {
410580,
},
["[DNT] Follow - Summon - Puzzle 25"] = {
410581,
},
["[DNT] Follow - Summon - Puzzle 26"] = {
410582,
},
["[DNT] Follow - Summon - Puzzle 27"] = {
410583,
},
["[DNT] Follow - Summon - Puzzle 28"] = {
410584,
},
["[DNT] Myrrit Guardian - Puzzle 8"] = {
410585,
},
["[DNT] Myrrit Guardian - Puzzle 9"] = {
410586,
},
["[DNT] Myrrit Guardian - Puzzle 10"] = {
410587,
},
["[DNT] Myrrit Guardian - Puzzle 11"] = {
410588,
},
["[DNT] Myrrit Guardian - Puzzle 12"] = {
410589,
},
["[DNT] Myrrit Guardian - Puzzle 13"] = {
410590,
},
["[DNT] Myrrit Guardian - Puzzle 14"] = {
410591,
},
["[DNT] Myrrit Guardian - Puzzle 15"] = {
410592,
},
["[DNT] Myrrit Guardian - Puzzle 16"] = {
410593,
},
["[DNT] Myrrit Guardian - Puzzle 17"] = {
410594,
},
["[DNT] Myrrit Guardian - Puzzle 18"] = {
410595,
},
["[DNT] Myrrit Guardian - Puzzle 19"] = {
410596,
},
["[DNT] Myrrit Guardian - Puzzle 20"] = {
410597,
},
["[DNT] Myrrit Guardian - Puzzle 21"] = {
410599,
},
["[DNT] Myrrit Guardian - Puzzle 23"] = {
410600,
},
["[DNT] Myrrit Guardian - Puzzle 22"] = {
410601,
},
["[DNT] Myrrit Guardian - Puzzle 24"] = {
410602,
},
["[DNT] Myrrit Guardian - Puzzle 25"] = {
410603,
},
["[DNT] Myrrit Guardian - Puzzle 26"] = {
410604,
},
["[DNT] Myrrit Guardian - Puzzle 2"] = {
410605,
},
["[DNT] Myrrit Guardian - Puzzle 28"] = {
410606,
},
["Réserve de lave en fusion"] = {
410610,
},
["Existence terminée"] = {
410611,
410625,
},
["Marqueur de vapeurs basiques"] = {
410612,
},
["Marqueur de vapeurs acides"] = {
410613,
},
["[DNT]Soul Rip"] = {
410614,
410617,
410618,
410621,
},
["Send Myrrit prompt [DNT]"] = {
410620,
},
["Essence de Galakrond"] = {
410622,
410624,
},
["[DNT] P2 Energy Color"] = {
410623,
},
["Placer Accélération sur barre d’actions"] = {
410627,
},
["Placer Ascension sur barre d’actions"] = {
410630,
},
["Placer Impulsion tournoyante sur barre d’actions"] = {
410632,
},
["Placer Champ temporel de bronze sur barre d’actions"] = {
410633,
},
["Placer Halte aérienne sur barre d’actions"] = {
410634,
},
["Fracture temporelle"] = {
410635,
},
["Placer des sorts de vol à dos de Dragon sur barre d’actions"] = {
410637,
},
["Providence radieuse"] = {
410638,
},
["Send prompt success [DNT]"] = {
410645,
},
["Send wrong prompt [DNT]"] = {
410646,
},
["Ça brille de partout !"] = {
410652,
},
["Griffes d’azur"] = {
410655,
},
["[DNT] P1 Energy Controller"] = {
410663,
},
["[DNT] P3 Energy Controller"] = {
410666,
},
["Vous avez du courrier !"] = {
410669,
},
["Maintain Aura: Newsy [DNT]"] = {
410670,
},
["[DNT] P1 Energy Color"] = {
410672,
},
["Imprégnation des arcanes"] = {
410678,
472965,
1226638,
1226950,
1226951,
1244355,
1245322,
1245430,
},
["Perturbation du réceptacle"] = {
410682,
},
["Floraison symbiotique"] = {
410685,
410686,
439530,
},
["Prolongement de vie"] = {
410687,
},
["Conduit brisé"] = {
410690,
410883,
410889,
},
["Anticipation ardente"] = {
410692,
410693,
},
["Warrior Arms 10.1 Class Set 4pc"] = {
410694,
},
["Umbral Detonation Lockout [DNT]"] = {
410695,
},
["Blistering Twilight Lockout [DNT]"] = {
410696,
},
["Invocation d’anomalie du flux temporel"] = {
410702,
},
["Generic - Cancel Private Conversations"] = {
410707,
},
["Fusion magmatique"] = {
410713,
410734,
},
["Light Powered Right [DNT]"] = {
410716,
},
["Black Dragon Ready Spell Cosmetic"] = {
410723,
},
["Marqueur d’escorté"] = {
410727,
},
["Canalisation de bêta"] = {
410733,
410824,
},
["Attaquer le Murloc"] = {
410735,
},
["Light Powered Left [DNT]"] = {
410736,
},
["Réinitialiser les marqueurs"] = {
410739,
},
["Jeune renouvelé"] = {
410742,
},
["Summon Dark 01 [DNT]"] = {
410745,
},
["[DNT] Parachute"] = {
410763,
},
["Summon Dark 02 [DNT]"] = {
410765,
},
["Summon Dark elementals [DNT]"] = {
410766,
},
["Summon Light [DNT]"] = {
410768,
411595,
},
["Tout réinitialiser"] = {
410772,
},
["Sphères zen"] = {
410777,
1243554,
},
["Powered [DNT]"] = {
410778,
410779,
},
["[DNT] Wagon Area Trigger"] = {
410780,
},
["Gel du temps"] = {
410783,
},
["Transport forcé de bébé murloc"] = {
410785,
410798,
},
["[DNT] Ignore Terrain Phase"] = {
410786,
},
["Géomancie"] = {
410787,
},
["Doux parfum"] = {
410788,
},
["Secousses telluriques"] = {
410792,
411152,
},
["Marqueur de cible murloc"] = {
410795,
},
["Puanteur chaotique"] = {
410800,
},
["Portes de la garnison"] = {
410801,
},
["[DNT] Garrison Defender Aura"] = {
410802,
},
["Egg Visual"] = {
410810,
},
["Tirage d’œuf géant"] = {
410811,
410818,
},
["Trait de temps"] = {
410819,
},
["Canal oméga"] = {
410825,
},
["Progress Tracker [DNT]"] = {
410828,
},
["Beta Progress [DNT]"] = {
410830,
},
["Cancel Beta Progress [DNT]"] = {
410831,
},
["[DNT] Root and convo"] = {
410832,
},
["Omega Progress [DNT]"] = {
410834,
},
["Cancel Omega Progress [DNT]"] = {
410835,
},
["Pylon Progress [DNT]"] = {
410839,
},
["[DNT] Barrier Disabled"] = {
410844,
},
["[DNT] Credit: Onyx Laboratory Upper Platform Reached"] = {
410845,
},
["[DNT] Lock"] = {
410847,
410850,
},
["[DNT] Spell Visual"] = {
410849,
427322,
427338,
427491,
427577,
427647,
447426,
1216458,
},
["Guardian Protection [DNT]"] = {
410851,
},
["Déplacement d’œuf"] = {
410852,
},
["[DNT] Ollie cast visual"] = {
410866,
},
["Linceul flamme-noire"] = {
410871,
},
["Cosmetic - Sleep Zzz - Canceled Upon Combat [DNT]"] = {
410874,
420385,
},
["Frappe de déplacement"] = {
410875,
410890,
},
["Ebyssian Transform: Dragon -> Visage - NO ROAR VERSION [DNT]"] = {
410877,
},
["Esprit fracturé"] = {
410878,
},
["Froid résiduel"] = {
410879,
},
["[DNT] ping ollie"] = {
410880,
},
["[DNT] Left Aura"] = {
410882,
},
["[DNT] Cancel Left"] = {
410884,
},
["[DNT] Right Aura"] = {
410885,
},
["[DNT] Cancel Right"] = {
410886,
},
["Event End [DNT]"] = {
410887,
},
["[DNT] Push Slime loot"] = {
410888,
446277,
},
["[DNT] Garrison Entrance"] = {
410892,
},
["Frost Breath [DNT]"] = {
410896,
},
["[DNT] Snail Slime Visual"] = {
410897,
},
["[DNT] Speed Increase"] = {
410898,
410899,
},
["Send Correct prompt D [DNT]"] = {
410902,
},
["Orbe d’infinité"] = {
410904,
410905,
410906,
410907,
417403,
},
["Nova d’infinité"] = {
410908,
},
["Troupier déplacé dans le temps"] = {
410911,
},
["[DNT] Geyser"] = {
410916,
410938,
},
["Tas de poissons"] = {
410919,
430335,
},
["Pouah, ça pue"] = {
410930,
410932,
},
["Pince claquante colorée"] = {
410931,
},
["Peau gluante"] = {
410933,
410936,
},
["Transfert immatériel"] = {
410939,
410941,
},
["Pierre d’âme de madame Ombre"] = {
410940,
411286,
412234,
413964,
413965,
},
["Invocation de la sagesse de Sénégos"] = {
410944,
},
["[DNT]Golem Dragonfire Power"] = {
410945,
},
["[DNT]Golem Power Bar Color"] = {
410946,
},
["Grimoire de madame Ombre"] = {
410952,
},
["Cœur volcanique"] = {
410953,
410968,
413294,
},
["[DNT] Dirt Mound"] = {
410954,
},
["Newsy Balloon [DNT]"] = {
410956,
},
["Madam Shadow's Grimoire Cancel [DNT]"] = {
410957,
},
["[DNT] Grimoire Kill Credit"] = {
410959,
},
["Test de totem chouettide"] = {
410961,
},
["10.1.5 Warlock Expansion - Madam Shadow Teleport [DNT]"] = {
410963,
},
["Pouls volcanique"] = {
410966,
},
["Irritated Visual"] = {
410967,
},
["[DNT] Enable Living Bomb"] = {
410969,
},
["[DNT] Return Smelly"] = {
410983,
},
["[DNT] Wrathion Bones Flying - Cosmetic"] = {
410985,
},
["[DNT] Q08 - Despawn Clone"] = {
410987,
},
["Aberrus Entrance RP Conversation Scene 4"] = {
410990,
},
["Effet visuel du prince-nuage"] = {
410991,
},
["Wind Dissolve VFX"] = {
410992,
},
["Turbulent Squall VFX"] = {
410993,
},
["Rafale venteuse"] = {
410998,
429877,
429879,
},
["Explosion pressurisée"] = {
410999,
},
["Garde nuageuse"] = {
411000,
},
["Turbulence"] = {
411002,
411003,
1216044,
},
["Bombe cyclonique"] = {
411004,
411005,
},
["Ajouter l’affixe Enchevêtré à la clé mythique"] = {
411013,
},
["Ajouter l’affixe Affligé à la clé mythique"] = {
411014,
},
["Ajouter l’affixe Incorporel à la clé mythique"] = {
411015,
},
["Étoile tombe-ciel"] = {
411016,
},
["Intro magma de Kazzara"] = {
411020,
},
["[DNT] Door"] = {
411026,
411027,
411033,
411042,
411086,
411147,
},
["[DNT] - VFX"] = {
411029,
},
["[DNT] Verify Solution"] = {
411031,
},
["[DNT] Check GUIDS"] = {
411035,
},
["Sphère d’espoir"] = {
411036,
},
["[DNT] Eject Self"] = {
411037,
},
["Sphère de désespoir"] = {
411038,
},
["Camp de suffusion : brûlure du givre"] = {
411039,
},
["[DNT] Language Immunity"] = {
411040,
},
["Or pesant"] = {
411045,
},
["Portail vers Uldum"] = {
411046,
},
["Portail vers les terres Ingrates"] = {
411048,
},
["Portail vers la rade de Tiragarde"] = {
411052,
462565,
},
["Test de sas – Annuler/Décharger"] = {
411053,
},
["Test de sas – Précharger"] = {
411054,
},
["Test de sas – Transférer"] = {
411056,
},
["[DNT] Sweetly Scented"] = {
411058,
},
["Portail vers Nazmir"] = {
411059,
},
["Nouveau tonique flairan « Anti-sniff »"] = {
411060,
},
["Viz Aura [DNT]"] = {
411061,
411175,
411202,
411206,
411208,
},
["[DNT] Chaotic Stench"] = {
411062,
},
["[DNT] Summon Buried Wealth"] = {
411064,
},
["[DNT] Overwhelming Odor"] = {
411066,
},
["Reniflade"] = {
411068,
},
["Présence d'Alexstrasza"] = {
411069,
411071,
412351,
},
["[DNT] Bell Toll - Ping"] = {
411072,
},
["Cancel Auras [DNT]"] = {
411074,
411358,
411699,
430579,
437001,
441024,
443350,
461973,
464935,
472798,
1225017,
1234704,
1235099,
1240477,
1240478,
1243001,
},
["Porter l’artéfact"] = {
411075,
411077,
},
["Téléportation : Azedeuil"] = {
411080,
},
["Présence de Malygos"] = {
411081,
411089,
},
["[DNT] Bell Toll - Aura"] = {
411084,
412565,
},
["[DNT] Bell Toll - Audio"] = {
411085,
412567,
},
["Artéfact extrêmement lourd"] = {
411087,
411088,
},
["DNT - Valdrakken Accord - Rank 26 - Winding Slitherdrake Armor Fixup"] = {
411090,
},
["Présence d'Ysera"] = {
411091,
411103,
},
["Veilleur de soins de bébé murloc"] = {
411095,
},
["Lâcher l’artéfact"] = {
411096,
},
["Ensemble de classe de prêtre Sacré 10.1 (2 pièces)"] = {
411097,
},
["Frappes d’esprit de tempête"] = {
411098,
1250725,
},
["[DNT] Warnings"] = {
411099,
416228,
417363,
418428,
},
["Éclats d’artéfact"] = {
411101,
},
["Complete Ch 5 and Delay for Ch 6 (DNT)"] = {
411104,
},
["[DNT]Aurantia Ping 1"] = {
411105,
},
["[DNT]Aurantia Ping 2"] = {
411106,
},
["[DNT]Aurantia Ping 3"] = {
411107,
},
["Langue maternelle"] = {
411108,
},
["[DNT] Levitating Prototype"] = {
411109,
},
["Linfo"] = {
411110,
},
["Libération fétide"] = {
411111,
},
["Bombe odorante"] = {
411112,
411114,
},
["Saigné"] = {
411116,
413064,
413065,
413066,
},
["Englué"] = {
411117,
},
["Phase: Guards During Fire [DNT]"] = {
411121,
},
["Phase: Guards NOT During Fire [DNT]"] = {
411123,
422571,
422575,
},
["Camp de suffusion terminé"] = {
411135,
},
["Examiner l’appareil"] = {
411137,
},
["Ensemble : parure du renouveau azur"] = {
411139,
},
["[DNT] Summon Sovenir Bag (MDE)"] = {
411142,
},
["Bulles"] = {
411145,
411168,
411169,
421484,
452485,
463209,
463233,
},
["Magma explosif"] = {
411149,
411182,
411848,
},
["Présence de Neltharion"] = {
411155,
411156,
},
["Crachat de sable"] = {
411158,
},
["Crachat de nature"] = {
411160,
},
["Crachat de terre"] = {
411162,
},
["Clé gravée de lumière"] = {
411170,
411171,
411181,
411200,
411204,
411228,
411229,
411232,
411233,
411234,
411235,
411259,
411261,
411262,
411264,
411265,
411277,
411278,
411382,
411384,
411390,
411391,
411392,
},
["[DNT] Elemental Binding"] = {
411172,
411494,
},
["[DNT] Summon Skelethyr"] = {
411180,
},
["Invocation de limon"] = {
411183,
},
["Lâcher de pièce"] = {
411185,
411190,
411192,
411193,
},
["Lâcher d’échantillon"] = {
411196,
411199,
},
["Cancel Viz Aura [DNT]"] = {
411197,
411207,
411209,
},
["Caresser Raidon"] = {
411198,
},
["[DNT] Ethereal"] = {
411201,
462758,
},
["Sels à renifler"] = {
411211,
},
["Cendres en fusion"] = {
411219,
411221,
411223,
411303,
411305,
},
["Flammes d’Ignara"] = {
411230,
},
["Transissement !"] = {
411243,
},
["[DNT]Snail Go Home Aura"] = {
411244,
},
["Summon Elementals[DNT]"] = {
411245,
},
["Maintain  Elementals[DNT]"] = {
411246,
},
["Équipe locale"] = {
411250,
},
["Équipe envoyée"] = {
411252,
},
["Enveloppement"] = {
411254,
411542,
},
["[DNT] Q06a - Despawn Clone"] = {
411255,
},
["Vents de Sanctuaire"] = {
411256,
},
["[DNT]Cancel Smell-o-vision Aura"] = {
411257,
},
["[DNT] Attack Me"] = {
411258,
},
["Invocation d’esprit djaradin"] = {
411260,
},
["[DNT] Remove Flag Aura"] = {
411268,
},
["[DNT] Neltharion Holo Recording"] = {
411271,
},
["[DNT] Warning"] = {
411273,
1247808,
},
["Transformation d’Ébyssian"] = {
411275,
},
["[DNT]Cancel Aurantia Guardian Delay"] = {
411276,
},
["Lasso à bestioles"] = {
411283,
411285,
411296,
411301,
411960,
},
["[DNT] Attackable Target"] = {
411287,
},
["Fumet fantasque"] = {
411292,
},
["Invocation de matrice de savoir des Titans"] = {
411293,
},
["[DNT] Whimsical Whiff"] = {
411294,
},
["Volée poissonneuse"] = {
411300,
},
["Salve cosmique"] = {
411302,
},
["Chauve-souris hurlante et en colère"] = {
411304,
},
["Régurgitation lithique"] = {
411306,
411310,
411313,
411321,
411324,
411328,
},
["[DNT] Random Events"] = {
411350,
416234,
417367,
418500,
421183,
},
["Boulon exposé"] = {
411351,
},
["Force de Tyr"] = {
411353,
411371,
},
["Tunnel flairan"] = {
411356,
412369,
},
["Myccolade"] = {
411357,
411403,
},
["Lancer d’orbe"] = {
411359,
412257,
},
["Redémarrage"] = {
411360,
413322,
},
["[DNT] Hugshroom"] = {
411361,
411362,
411363,
},
["[DNT] Summon Bolt 001"] = {
411365,
},
["Cancel All Private Conversations [DNT]"] = {
411366,
},
["Escargot de lave épicé"] = {
411367,
413311,
},
["Nourrir Magmorax"] = {
411368,
},
["Invocation du duo d’esprits djaradins – A"] = {
411373,
},
["Vulnérabilité à l’ombreflamme"] = {
411376,
},
["Image de Neltharion"] = {
411388,
411389,
},
["Varech entravant"] = {
411394,
411396,
},
["Gangrecristal renforcé"] = {
411398,
411456,
},
["Explosion saumâtre"] = {
411399,
},
["Gifle spectrale"] = {
411404,
},
["Rage spirituelle"] = {
411405,
},
["Barrage bouillonnant"] = {
411407,
411596,
411597,
411604,
411610,
},
["Cauchemar concentré"] = {
411408,
},
["Lâcher le gangrecristal"] = {
411410,
411420,
},
["[DNT] Shady Individual Kill Credit"] = {
411411,
},
["Thé de M. Tournesol"] = {
411412,
456854,
},
["Cristal discret"] = {
411413,
411414,
412593,
412597,
},
["[DNT] Shadow Cosmetic"] = {
411415,
},
["Mr. Sunflower Reaction conversation [DNT]"] = {
411418,
},
["[DNT] Bolt Ride Peeved Vehicle"] = {
411419,
},
["Enter Delves (DNT)"] = {
411423,
},
["Invocation du duo d’esprits djaradins – B"] = {
411425,
},
["Urne des esprits djaradine"] = {
411427,
},
["Demande d’analyse"] = {
411428,
},
["Chrono-tissage"] = {
411429,
411433,
411434,
},
["Crasse d’escargot"] = {
411431,
},
["Scan Target [DNT]"] = {
411435,
},
["Lacérations brutales"] = {
411437,
},
["[DNT] Slam Screenshake"] = {
411440,
},
["[DNT] Summon Bolt 002"] = {
411441,
},
["[DNT] Summon Bolt 003"] = {
411442,
},
["[DNT] Summon Bolt 004"] = {
411443,
},
["[DNT] Summon Bolt 005"] = {
411444,
},
["[DNT] Summon Bolt 006"] = {
411446,
},
["Ritual of Summoning - Summon Portal [DNT]"] = {
411447,
415241,
},
["Ysergle"] = {
411448,
},
["Déflagration de chaleur"] = {
411449,
},
["[DNT] Peeved Despawn Bolts Ping"] = {
411450,
},
["Cosmétique – Prise de notes, Drogbar"] = {
411451,
},
["Vitesse d’escargot"] = {
411454,
411564,
},
["[DNT] Exposed Bolt Despawn"] = {
411455,
},
["Pas visqueux"] = {
411459,
},
["Bave d’Azmerloth"] = {
411460,
},
["[DNT] Test Spell: Missile"] = {
411462,
},
["Assauts de Fyrakka : charge de fumée"] = {
411463,
},
["Mal de l’escargot"] = {
411466,
},
["[DNT] Peeved Reboot Heal"] = {
411468,
},
["Désamorçage élémentaire"] = {
411472,
},
["Bout de rocher"] = {
411474,
},
["Scan Target Cancel [DNT]"] = {
411475,
},
["Poussière de roche"] = {
411484,
},
["Rune de Vantus : squammandant Sarkareth"] = {
411492,
411493,
411538,
411539,
},
["Tirer sur le boulon exposé"] = {
411495,
},
["Préparation de l’hélico"] = {
411497,
467448,
1298055,
1320593,
},
["[DNT] Pull Exposed Bolt Beam"] = {
411498,
},
["Fusée d’artifice"] = {
411502,
},
["[DNT]Gold Spell Effect"] = {
411506,
},
["Orbe des Titans"] = {
411512,
474730,
},
["[DNT] Summon Smelly Object Trigger"] = {
411522,
},
["[DNT] Q07a - RP Finished Aura"] = {
411524,
},
["[DNT] Exit"] = {
411525,
448798,
},
["Aura de son"] = {
411529,
1246509,
},
["Cercle de régénération"] = {
411541,
411544,
414599,
},
["[DNT] Q07xa - On Accept"] = {
411543,
},
["Téléportation temporelle vers Lordaeron"] = {
411545,
},
["[DNT] Pressure Plate On"] = {
411546,
},
["[DNT] Pressure Plate Off"] = {
411548,
},
["Channel Interrupt Proxy [DNT]"] = {
411549,
},
["Éclairs"] = {
411550,
},
["Donner la carte à Myrrit"] = {
411553,
414403,
},
["[DNT] Drogbar Weights"] = {
411554,
},
["Portail temporel vers les marges des Éons"] = {
411555,
},
["[DNT] Exposed Bolt 001 Removed Ping"] = {
411557,
},
["[DNT] Exposed Bolt 002 Removed Ping"] = {
411558,
},
["[DNT] Exposed Bolt 003 Removed Ping"] = {
411559,
},
["[DNT] Exposed Bolt 004 Removed Ping"] = {
411560,
},
["[DNT] Exposed Bolt 005 Removed Ping"] = {
411561,
},
["[DNT] Exposed Bolt 006 Removed Ping"] = {
411562,
},
["Scorpion gangrecristal"] = {
411565,
},
["Eye of Kilrogg Cancel [DNT]"] = {
411567,
},
["Jet de gangrecristal"] = {
411570,
411571,
},
["Coupon de grotte acheté – signaler"] = {
411572,
},
["Magmosnax"] = {
411573,
},
["Altar of Storms Teleport [DNT]"] = {
411574,
},
["Escargorgé"] = {
411581,
},
["Tempête de dynamite"] = {
411585,
411586,
411587,
},
["Taupécha 3000"] = {
411588,
411589,
},
["Analyse récente"] = {
411592,
},
["[DNT] Stink Cloud"] = {
411598,
411963,
424554,
},
["[DNT] Kagni Visuals"] = {
411599,
},
["Odeur immonde"] = {
411600,
},
["Symbole d’amitié"] = {
411602,
},
["Ébullition"] = {
411607,
},
["Beta Despawn [DNT]"] = {
411611,
},
["[DNT] Anvil Visual"] = {
411612,
},
["Lier la clé mythique au donjon de la cime du Vortex"] = {
411613,
},
["Écran de fumée"] = {
411614,
411623,
430709,
441640,
445872,
},
["Impact élémentaire"] = {
411618,
},
["[DNT] Credit: Final Boss Room Entry Reached"] = {
411620,
},
["[DNT] Q08 - Wagon Entrance Scene"] = {
411621,
},
["Explosion tellurique"] = {
411625,
},
["[DNT] Q08 - Wagon Entrance Scene - Abandon"] = {
411627,
},
["Chaînes ardentes"] = {
411633,
},
["Sculpte-volcans"] = {
411634,
},
["Œuf brouillé"] = {
411638,
},
["Rouste détrempée"] = {
411644,
},
["Frost Orb [DNT]"] = {
411645,
},
["Fire Orb [DNT]"] = {
411646,
},
["[DNT] Candle Visual"] = {
411651,
},
["Bannière du cauchemar"] = {
411653,
},
["Seated (Ground) Talk>Talk [DNT]"] = {
411654,
},
["Conversation Aura: Seated Talk - Niffen [DNT]"] = {
411655,
},
["Récupération des dessins"] = {
411656,
411662,
411663,
411665,
},
["Arguments de poids"] = {
411658,
411667,
},
["Baa’lial"] = {
411660,
411791,
},
["Arrogance dominatrice"] = {
411661,
},
["Flame intro bolt [DNT]"] = {
411664,
},
["[DNT] Scrolls Visual"] = {
411668,
},
["[DNT] Experiment Visual"] = {
411683,
},
["Invocation de plume"] = {
411685,
},
["Cancel Frost [DNT]"] = {
411686,
},
["Cancel Fire [DNT]"] = {
411687,
},
["[DNT] Shortcut Switch FX"] = {
411689,
},
["[DNT] Djrumming"] = {
411690,
},
["Progression des objectifs"] = {
411691,
},
["[DNT] Summon Crystal Worm"] = {
411694,
},
["Givre extincteur"] = {
411696,
411702,
411768,
},
["Flamme de dégel"] = {
411698,
411705,
},
["Morsure écumante"] = {
411700,
},
["Création de Vipierre"] = {
411706,
412013,
},
["Sens primordiaux"] = {
411710,
},
["[DNT] RP Conduit Visual Aura"] = {
411723,
},
["Enduit d’obsidienne"] = {
411725,
},
["[DNT] Summon Hearthstone Card"] = {
411726,
},
["Ensemble : chaperon et cape d’inimitié"] = {
411727,
},
["Combinaison de fragments"] = {
411729,
411838,
},
["Invocation de Djaruun"] = {
411740,
},
["[DNT] Disarm"] = {
411741,
413609,
420662,
420675,
},
["Specimen Vial Stalker RP Transform [DNT]"] = {
411746,
},
["Éclats d’élémentium"] = {
411747,
411748,
411749,
411750,
},
["[DNT] Trash Worldstate Check"] = {
411751,
},
["Flame Intro Explosion [DNT]"] = {
411752,
},
["Effet visuel du ministre de l’air"] = {
411753,
},
["Rechargé"] = {
411754,
},
["[DNT]Kill Trash"] = {
411757,
411758,
},
["Flame Intro Bolt Aura [DNT]"] = {
411759,
414810,
},
["Shadow intro bolt [DNT]"] = {
411760,
},
["Shadow Intro Bolt Aura [DNT]"] = {
411761,
414811,
},
["Shadow Intro Explosion [DNT]"] = {
411762,
},
["Explosion infinie"] = {
411763,
},
["Muuurrrrrrrrrrrrrrrrgle"] = {
411765,
},
["Visual: Wrathion Reading [DNT]"] = {
411766,
},
["[DNT] Wrathion Tome - Gives To Player"] = {
411771,
},
["[DNT] Wrathion Tome - Player Has"] = {
411772,
},
["Abandonner la boule de lave"] = {
411776,
},
["[DNT] Q02 - Despawn Clone"] = {
411779,
},
["Cancel Fire Charge [DNT]"] = {
411781,
},
["Cancel Frost Charge [DNT]"] = {
411782,
},
["Pierre d’âme dans la tête"] = {
411783,
},
["Abordage !"] = {
411786,
411790,
},
["Test d’invocation"] = {
411788,
},
["[DNT] Cancel Invis"] = {
411789,
},
["Punition de pylône"] = {
411792,
},
["Anneau flamboyant d’ostentation"] = {
411794,
411826,
411827,
411831,
411833,
411846,
},
["[DNT] Pylon Knockback"] = {
411796,
},
["[DNT] Honeypelt Throws Bait"] = {
411797,
},
["Limon rampant"] = {
411798,
411799,
},
["Granule de Nasz’uro"] = {
411800,
412624,
412637,
},
["Écailles enveloppantes de Voraxian"] = {
411801,
},
["Vérification de personnage-joueur"] = {
411806,
1310091,
1310093,
},
["Frénésie de Fyrakka"] = {
411807,
411810,
411812,
},
["Éjection de limon"] = {
411808,
411811,
411813,
},
["[DNT] Neltharion Hologram Replay"] = {
411815,
},
["[DNT] Q07a - Sabellian Ping"] = {
411816,
},
["10.1 Fyrakk Assaults - Fyrakk is Approaching - Player Visual (ZTO)"] = {
411818,
},
["Transition vers Zskarn Drakônide muté VO"] = {
411819,
},
["Transition vers Zskarn Dracthyr VO"] = {
411820,
},
["[DNT] Q07xa - Clear Aura"] = {
411822,
},
["[DNT] Interact: Instigator Aura"] = {
411823,
},
["Neutralisation des charges"] = {
411828,
411829,
},
["Galet de la grotte"] = {
411834,
411835,
411836,
411840,
},
["Ruine flamboyante"] = {
411837,
411839,
411842,
},
["Appel de vers de magma"] = {
411847,
},
["[DNT] Swimming in Lava"] = {
411857,
},
["Téléportation vers Sarkareth"] = {
411861,
},
["Bile acide"] = {
411862,
},
["HI"] = {
411863,
},
["See 1 [DNT]"] = {
411864,
},
["See 2 [DNT]"] = {
411865,
412319,
},
["See 3 [DNT]"] = {
411866,
},
["See 0 [DNT]"] = {
411867,
},
["Map Hint [DNT]"] = {
411868,
},
["[DNT] Aberrus - Rashok - Sound Boost - Test"] = {
411869,
},
["Galets de la grotte"] = {
411870,
},
["Atterrissage effroyable"] = {
411872,
411873,
411874,
411877,
},
["Appliquer une boucle de ceinture de l’ombre"] = {
411897,
411898,
411899,
},
["Liquide obscur"] = {
411900,
},
["Bouillonnement incendiaire"] = {
411905,
},
["Flammes en bouteille"] = {
411906,
411907,
411908,
411909,
},
["Consommation d’ombreflamme"] = {
411912,
},
["Échappement d’ombreflamme"] = {
411913,
},
["Grand Vizier Ertan VFX"] = {
411915,
},
["Frappe de feu effroyable"] = {
411916,
},
["Émission de feu effroyable"] = {
411917,
411918,
},
["Acier infernal brisé"] = {
411921,
413141,
},
["Mâchoires perforantes"] = {
411923,
411924,
},
["Élévation cosmique"] = {
411927,
411928,
412599,
412600,
},
["Roc-shake aux tuberbaies"] = {
411931,
},
["Aimant désespoirateur"] = {
411933,
},
["Motilité magnétique"] = {
411934,
},
["Sables revigorants"] = {
411935,
411937,
},
["[DNT] Pylon Ping"] = {
411936,
},
["[DNT] Pylon Explosion"] = {
411939,
413792,
},
["[DNT] Robot Explosion"] = {
411941,
},
["<DNT> Main Console"] = {
411943,
},
["<DNT> Ore Processors"] = {
411945,
},
["Aide millénaire"] = {
411949,
411952,
412029,
},
["Tisseportail"] = {
411954,
},
["[DNT]Shadowflame Aura Visual"] = {
411962,
},
["[DNT]Stun Self 5s"] = {
411967,
},
["Défense millénaire"] = {
411969,
},
["Écailles récupérées"] = {
411984,
},
["[DNT] Field Despair Bot Knockback"] = {
411986,
},
["Chrono-fonte"] = {
411994,
412393,
},
["[DNT]Self Damage"] = {
412006,
},
["Cosmetic Visual [DNT]"] = {
412010,
412648,
421433,
},
["Mêlée surcadencée"] = {
412011,
412017,
},
["Entaille cadencée"] = {
412012,
412044,
},
["[DNT] Mass Disintegration"] = {
412014,
412069,
},
["Pennon d’obsidienne"] = {
412015,
},
["Traque de la proie"] = {
412021,
412022,
415954,
1282382,
},
["[DNT] Test Sound VO Mono with Stereo Sweetener"] = {
412026,
},
["Brûlure chronologique"] = {
412027,
},
["Light Trigger - Player"] = {
412037,
},
["Un Gobelin au trésor apparaît !"] = {
412038,
},
["Light Maintain Aura - Player"] = {
412048,
},
["Déchirure temporelle"] = {
412052,
412055,
412060,
412063,
412065,
412099,
412110,
412111,
412125,
412126,
1246796,
},
["Lien infini"] = {
412061,
},
["Analyse thermique"] = {
412062,
},
["Projectile de sang"] = {
412068,
412071,
},
["[DNT]Deactivate Dragonfire Traps Aura"] = {
412070,
},
["Contaminé"] = {
412074,
412075,
},
["DNT Treasure Goblin Portal"] = {
412076,
},
["[DNT] Deep Breath"] = {
412082,
412085,
},
["[DNT] Evil Chromie Trash Gun Robot Spawn - Add Gun"] = {
412086,
},
["Drake de l’Aile-du-Néant cavernicole"] = {
412088,
},
["Sphère purificatrice"] = {
412089,
412090,
412093,
412095,
},
["Piétiner la créature"] = {
412094,
},
["Soulstone Cancel [DNT]"] = {
412098,
413956,
},
["[DNT] Player Cast Robot Magnet Aura - Enter"] = {
412102,
},
["Étude sismique"] = {
412104,
412105,
412119,
412124,
},
["Résistance magnétique"] = {
412106,
},
["[DNT] Player Cast Robot Magnet Aura - Exit"] = {
412108,
},
["Tourisme"] = {
412112,
412654,
},
["Orbe de contemplation"] = {
412128,
412129,
412130,
412131,
418418,
418435,
},
["Frappe temporelle"] = {
412135,
412136,
412137,
412138,
419290,
419737,
420144,
},
["Ajouter l’affixe Protection à la clé mythique"] = {
412150,
},
["Racines avides profondes"] = {
412151,
412155,
412157,
412162,
412163,
412173,
},
["Ténèbres assombries"] = {
412152,
412154,
},
["Unmarred Lasher Visual"] = {
412153,
},
["Annuler les ténèbres"] = {
412158,
},
["Résilience lumineuse"] = {
412168,
},
["Grignotage incessant"] = {
412172,
},
["Déviation magmatique"] = {
412176,
},
["Giga-explosion électro-survoltée"] = {
412200,
412225,
},
["Tempête de sable enveloppante"] = {
412212,
412215,
412238,
412242,
412244,
412246,
412708,
412709,
414922,
},
["Disposer des pierres"] = {
412216,
},
["Emberthal Ch2 Singed on accept Event"] = {
412217,
},
["Avantage sombre"] = {
412222,
},
["Veilleur blessé soigné"] = {
412229,
},
["Volée de fusées"] = {
412233,
412239,
},
["Course à la caisse"] = {
412241,
},
["Déplacement des arcanes"] = {
412252,
412275,
412276,
},
["Coup à énergie statique"] = {
412262,
},
["Lumière rémanente"] = {
412265,
},
["[DNT] No Laughing Matter Guardian - Thomas"] = {
412266,
412267,
},
["Soulèvement des arcanes"] = {
412284,
412289,
},
["Tempête flamme-noire"] = {
412288,
412310,
412620,
},
["[DNT] Alt Faction You"] = {
412291,
412292,
412295,
},
["[DNT] Alt Faction Tabard"] = {
412297,
},
["Appât à créature placé ici récemment"] = {
412299,
},
["Rayon de nettoyeur d’impuretés"] = {
412301,
},
["Plumes flamme-noire"] = {
412312,
412313,
412332,
},
["Nettoyeur d’impuretés"] = {
412315,
},
["Vous vous envolez !"] = {
412320,
},
["Formation"] = {
412321,
436997,
},
["[DNT]Zskarn Achievement Tracker"] = {
412327,
},
["Cap’taine céleste Kragg"] = {
412329,
},
["Poison vert"] = {
412334,
},
["Objet personnel de lumière (5 charges)"] = {
412347,
},
["Tulle temporel renforcé"] = {
412350,
412359,
421447,
},
["[DNT] Death Transformation"] = {
412357,
},
["[DNT] Madam Shadow's Soulstone NPC Cast"] = {
412358,
},
["Explosion calcifiante"] = {
412360,
412361,
},
["Lumière d’Attica"] = {
412363,
426361,
},
["Terradiance aveuglante"] = {
412368,
},
["Couverture de poussière"] = {
412371,
},
["Fragment de terre"] = {
412373,
412377,
412379,
},
["Sables vertigineux"] = {
412378,
},
["[DNT]Curse Kill Credit"] = {
412380,
},
["Lancer de lumière"] = {
412381,
412382,
},
["[DNT] Cancel Convo"] = {
412384,
412392,
412439,
},
["Hurlements terrifiants"] = {
412402,
},
["Amalgame instable"] = {
412403,
413342,
},
["[DNT] Molten Vortex"] = {
412407,
},
["Et pif et paf"] = {
412408,
},
["Alchimie gastronomique"] = {
412414,
412415,
},
["Radula cristalline"] = {
412420,
412459,
},
["Dans un estomac"] = {
412422,
},
["Traînée de bave"] = {
412424,
412425,
},
["Crasse immonde"] = {
412431,
},
["Évacuation gastronomique"] = {
412436,
},
["Saut large"] = {
412441,
412444,
412446,
412460,
412463,
},
["DNT Countdown Timer"] = {
412445,
430559,
1238959,
1240032,
1320111,
},
["Cible d’une attaque"] = {
412447,
},
["Griffes écorcheuses"] = {
412448,
412449,
},
["[DNT] Thomas Finds Stone Conversation"] = {
412451,
},
["Soumettre le démon"] = {
412453,
},
["Foreuse arcanique"] = {
412455,
412457,
412461,
412462,
412465,
},
["Subjugate Cancel [DNT]"] = {
412458,
},
["Ressuscitation"] = {
412468,
},
["[DNT] Cover Death Transformation"] = {
412472,
},
["Surcharge volcanique"] = {
412474,
412476,
412482,
412490,
},
["Chapeau de cryomancien"] = {
412484,
},
["Langues de flammes"] = {
412486,
},
["Chapeau de pyromancien"] = {
412487,
},
["Poisson ventru"] = {
412489,
},
["Chapeau d’archimage"] = {
412491,
},
["A-bras-geddon"] = {
412492,
412493,
412494,
},
["Jambes d’acier"] = {
412495,
412496,
},
["Flaque stagnante"] = {
412497,
412498,
},
["Hurlement de Dragon"] = {
412500,
},
["Aura : parfum de cannelle"] = {
412512,
},
["[DNT] Summon Legion You"] = {
412515,
},
["Aura : parfum d’invisibilité"] = {
412517,
},
["[DNT] Cancel Legion You Aura"] = {
412520,
},
["Vainqueur - Impulsion"] = {
412523,
},
["Pennon de légende d’obsidienne"] = {
412530,
},
["Voie des Naaru"] = {
412555,
},
["Vainqueur - Pose"] = {
412561,
},
["Vainqueur – Pose b"] = {
412568,
},
["[DNT]Conduit Stalker Inactive Visual Aura"] = {
412575,
},
["[DNT] Kill Credit: Suzannah Soulstone"] = {
412576,
},
["[DNT] Thomas Reunites With Suzannah"] = {
412577,
},
["[DNT]Conduit Stalker Active Visual Aura"] = {
412578,
},
["(DNT) Travel Instantly to Valdrakken"] = {
412579,
},
["[DNT] Cultist Stuns Thomas"] = {
412588,
414012,
},
["[DNT] Kill Credit: Gina Soulstone"] = {
412594,
},
["[DNT] Kill Credit: Joel Soulstone"] = {
412596,
},
["Chapeau de druide"] = {
412606,
},
["[DNT] Headless Horseman Spawn Cosmetic"] = {
412608,
},
["[DNT] Complete Quest Cancels"] = {
412615,
},
["[DNT] Shadowflame Tank Broken"] = {
412617,
},
["Foulée d’ébène"] = {
412618,
},
["Dummy - Interact Spell on Creature Record [DNT]"] = {
412619,
},
["Giclure d’ombreflamme"] = {
412622,
412627,
412628,
},
["Éclaboussure d’ombreflamme"] = {
412625,
},
["Bannière de la Flamme fracturée"] = {
412626,
412631,
412633,
},
["[DNT] Laura's Test Spell"] = {
412630,
},
["Light Maintain Aura - Small"] = {
412634,
442506,
},
["Don de vestige radieux"] = {
412635,
412638,
415778,
415780,
416073,
416074,
416100,
416859,
426045,
426083,
426092,
426119,
426128,
426135,
426139,
426163,
426164,
431254,
431257,
431260,
431261,
431262,
431945,
431947,
432019,
432020,
433208,
433209,
433210,
433321,
436872,
436873,
436877,
436912,
436914,
436915,
436916,
442523,
442524,
},
["Ajustement de taille"] = {
412639,
442504,
},
["Light Trigger - Small"] = {
412640,
442563,
},
["[DNT] Legion You Active Aura"] = {
412641,
},
["Transmogrifieur éthérien"] = {
412643,
},
["Marquer les quêtes"] = {
412645,
423727,
423729,
427527,
1214772,
1301616,
1301623,
1301627,
1309884,
1311819,
},
["Light Maintain Aura - Large"] = {
412646,
442514,
},
["Light Maintain Aura - Biggest"] = {
412647,
442515,
},
["Light Trigger - Large"] = {
412649,
442582,
},
["Light Trigger - Biggest"] = {
412650,
442586,
},
["[DNT] Legion You Gear"] = {
412659,
},
["Onde destructrice"] = {
412661,
},
["[DNT] Flame Additive"] = {
412663,
},
["[DNT] Shadow Additive"] = {
412664,
},
["Prendre l’or"] = {
412665,
},
["Light Maintain Aura - Medium"] = {
412666,
442509,
},
["Light Trigger - Medium"] = {
412667,
442574,
},
["Petit pincement"] = {
412669,
},
["[DNT] Base Sword visual"] = {
412670,
},
["Pincements multiples"] = {
412672,
412674,
},
["[DNT] Sword Transform Trigger"] = {
412676,
},
["Cumul d’aura"] = {
412677,
442519,
},
["Gros pincement"] = {
412678,
},
["Shandris Guardian [DNT]"] = {
412679,
412682,
412752,
412753,
},
["Chronomètre de cumul"] = {
412680,
442548,
},
["Suppression de cumul"] = {
412681,
442549,
},
["Salma Saldean Breadbasket Guild Name Override [DNT]"] = {
412683,
},
["Farmer Saldean Breadbasket Guild Name Override [DNT]"] = {
412684,
},
["Invocation d’épée"] = {
412690,
},
["Fire Visual [DNT]"] = {
412691,
413261,
414776,
433755,
473693,
1218518,
},
["Faim implacable"] = {
412695,
412697,
412699,
412762,
},
["Moins une"] = {
412701,
},
["Moins une – Annulation"] = {
412702,
},
["Intemporalité"] = {
412710,
412712,
1289631,
},
["Fils entremêlés"] = {
412713,
},
["Mesurez-vous à moi"] = {
412716,
417080,
},
["[DND] Quest Credit Check"] = {
412717,
},
["Demain aujourd’hui"] = {
412723,
},
["Linceul de Sentinelle"] = {
412731,
412766,
412804,
},
["Domaine inflexible"] = {
412733,
},
["Area Visual [DNT]"] = {
412739,
412743,
414060,
414061,
},
["Clone Testing [DNT]"] = {
412741,
},
["Visible Test Aura [DNT]"] = {
412742,
},
["X.X Hunter - Pet Model Test - Test Spell - SJC"] = {
412744,
},
["Point Visual [DNT]"] = {
412745,
},
["Déchargeur de lumière"] = {
412746,
},
["Lien de lumière"] = {
412747,
415223,
},
["Charges de lumière"] = {
412748,
},
["Porte un ourson perdu dans le temps"] = {
412760,
},
["[DNT] Spider Tank Death Explosion"] = {
412764,
},
["[DNT] AICast: Pings"] = {
412765,
},
["Cinq écus d’ombreflamme de Dragonnet"] = {
412767,
},
["Décomposition anachronique"] = {
412768,
412769,
},
["[DNT] Cancel Bear Cub Aura"] = {
412771,
},
["Domination corrompue"] = {
412772,
412777,
412794,
},
["Dix écus d’ombreflamme de Dragonnet"] = {
412773,
},
["Quinze écus d’ombreflamme de Dragonnet"] = {
412776,
},
["Dix écus d’ombreflamme de Drake"] = {
412779,
},
["Cinq écus d’ombreflamme de Drake"] = {
412780,
},
["Quinze écus d’ombreflamme de Drake"] = {
412786,
},
["Griffes plus acérées"] = {
412795,
},
["Meilleurs réflexes"] = {
412796,
},
["Cerveau plus développé"] = {
412799,
},
["Articulations plus souples"] = {
412801,
},
["Peau plus dure"] = {
412802,
},
["Crachement de chancre"] = {
412803,
412806,
412810,
},
["[DNT] Set Daily Flag for WDC"] = {
412807,
},
["[DNT] Summon Guardian: Maiev Shadowsong"] = {
412808,
412809,
},
["[DNT] Pre-RP Transform"] = {
412812,
},
["[DNT] RP Transform"] = {
412813,
},
["Charmer la foule"] = {
412819,
},
["[DNT] On Platform"] = {
412821,
},
["Muscles plus volumineux"] = {
412828,
},
["Fourrure plus soyeuse"] = {
412829,
},
["Fessiers plus puissants"] = {
412832,
412847,
412848,
417637,
417638,
},
["Vision plus aiguisée"] = {
412833,
},
["Cœur plus puissant"] = {
412834,
},
["Révélation brûlante"] = {
412837,
412838,
412927,
},
["Signe à vos fans"] = {
412844,
417109,
},
["Orbe de mutagène d’Ulderoth"] = {
412846,
},
["Pete le Sournois !"] = {
412853,
412854,
},
["File d’attente pour Les caveaux Drainants"] = {
412855,
},
["File d’attente pour Reliquaire de l’opulence"] = {
412856,
},
["File d’attente pour Le sang de la pierre"] = {
412857,
},
["File d’attente pour Audience avec l’arrogance"] = {
412858,
},
["File d’attente pour L’avant-garde du Geôlier"] = {
412859,
},
["File d’attente pour La bastille noire"] = {
412860,
},
["File d’attente pour Les entraves du destin"] = {
412861,
},
["File d’attente pour Le châtiment"] = {
412862,
},
["File d’attente pour Assise de la Création"] = {
412863,
},
["File d’attente pour Plaines Éphémères"] = {
412864,
},
["File d’attente pour Emprise de la domination"] = {
412865,
},
["File d’attente pour Le Grand Dessein"] = {
412866,
},
["Ritual [DNT]"] = {
412870,
},
["Umbral Detonation Achievement Aura [DNT]"] = {
412871,
},
["Rocher tombant"] = {
412873,
412874,
},
["Fiery Meteor Achievement Aura [DNT]"] = {
412878,
},
["Sac de résidus d’ombreflamme"] = {
412880,
},
["Grand sac de résidus d’ombreflamme"] = {
412881,
},
["Flamme protectrice"] = {
412887,
},
["[DNT]Unstable Embers"] = {
412890,
413110,
},
["[DNT] Excavator Drill Emote"] = {
412896,
},
["Blistering Twilight Achievement Aura [DNT]"] = {
412899,
},
["Charge de lumière ajoutée (ajoute 1 charge) pt 2 (MDE)"] = {
412904,
},
["[DNT] Kill Credit: Cultist Appears"] = {
412908,
},
["Charme d’intelligence"] = {
412909,
1239887,
1239890,
},
["Analyse de la coupe"] = {
412910,
},
["Light Charging Missile (Visual) Pt1.  (MDE)"] = {
412911,
},
["Pennon de légende écarlate"] = {
412912,
},
["[DNT] Q01 - Relic Visual"] = {
412913,
},
["[DNT] Evil Chromie - Track Player Clones Spawned"] = {
412915,
},
["Os et viande"] = {
412916,
},
["Blacktalon Battleshout [DNT]"] = {
412917,
},
["Spawn Shadowflame Remnant [DNT]"] = {
412918,
},
["[DNT] Arcane Familiar - Visual"] = {
412919,
},
["Emprise aveuglante"] = {
412920,
412922,
412924,
},
["[DNT] Research Familiar - Split Up"] = {
412921,
412926,
412931,
},
["[DNT] Timeport to Feralas"] = {
412923,
},
["[DNT] Timeport to Everywhere Inn"] = {
412929,
419247,
419449,
},
["Summon Shadowflame Remnant [DNT]"] = {
412932,
},
["Gavé de connaissances"] = {
412934,
420397,
420398,
},
["[DNT] Spider Tank Electric Emote"] = {
412940,
},
["Loa wearing Mask [DNT]"] = {
412942,
421522,
},
["Inspection de la scène"] = {
412945,
412946,
414779,
414780,
415502,
415503,
415782,
415783,
415885,
415886,
415978,
415980,
416292,
416293,
416306,
416307,
416442,
416443,
416444,
416445,
416657,
416658,
416659,
416660,
418377,
418378,
418379,
418380,
418702,
418703,
418704,
418705,
421568,
421569,
421572,
421577,
},
["Gain d’indice"] = {
412948,
412959,
412962,
413034,
413238,
413953,
413954,
415551,
415553,
415585,
415589,
415594,
415891,
415892,
415895,
415907,
415909,
416294,
416296,
416298,
416299,
416300,
416354,
416355,
416356,
416357,
416358,
416627,
416628,
416629,
416630,
416631,
418369,
418370,
418371,
418372,
418373,
418695,
418696,
418697,
418698,
418700,
421550,
421551,
421565,
421566,
421567,
},
["Ensemble : ornements radieux de vagabondage"] = {
412949,
},
["Ensemble : ornements aquatiques de vagabondage"] = {
412950,
},
["Ensemble : ornements prune de vagabondage"] = {
412951,
},
["Ensemble : ornements décolorés de vagabondage"] = {
412952,
},
["Ensemble : ornements bruns de vagabondage"] = {
412953,
},
["Ensemble : ornements camouflage de vagabondage"] = {
412954,
},
["Ensemble : ornements profonds de vagabondage"] = {
412955,
},
["Ensemble : ornements nuageux de vagabondage"] = {
412956,
},
["Ensemble : ornements herbeux de vagabondage"] = {
412957,
},
["Ensemble : ornements vifs de vagabondage"] = {
412958,
},
["Ensemble : ornements sépia de vagabondage"] = {
412960,
},
["Ensemble : ornements radieux d’errance"] = {
412966,
},
["Ensemble : ornements aquatiques d’errance"] = {
412967,
},
["Ensemble : ornements prune d’errance"] = {
412968,
},
["Ensemble : ornements décolorés d’errance"] = {
412969,
},
["Ensemble : ornements bruns d’errance"] = {
412970,
},
["Ensemble : ornements camouflage d’errance"] = {
412971,
},
["Ensemble : ornements profonds d’errance"] = {
412973,
},
["Ensemble : ornements nuageux d’errance"] = {
412974,
},
["Ensemble : ornements herbeux d’errance"] = {
412975,
},
["Ensemble : ornements vifs d’errance"] = {
412976,
},
["Ensemble : ornements sépia d’errance"] = {
412977,
},
["Shadowflame Remnant Spawn Achievement Aura [DNT]"] = {
412978,
},
["Chronoportail vers le temple de l’Ordre"] = {
412980,
},
["Fire Specimen Vial Transform [DNT]"] = {
412981,
},
["Shadow Specimen Vial Transform [DNT]"] = {
412982,
},
["Shadowflame Specimen Vial Transform [DNT]"] = {
412983,
},
["Rogue Waves Precast VFX"] = {
412984,
412985,
},
["Chronoportail vers le bastion de Tyr"] = {
412986,
},
["[DNT]Jump"] = {
412987,
413782,
413784,
},
["Peste cadavérique"] = {
412989,
},
["[DNT] Zombie Explosion"] = {
412992,
},
["Light Trigger - Small +"] = {
412993,
442565,
},
["Light Maintain Aura - Small+"] = {
412994,
442508,
},
["[DNT] Zombie Aura"] = {
412996,
},
["Absorption de soins"] = {
412998,
},
["Light Maintain Aura - Biggest +"] = {
413006,
442518,
},
["Light Trigger - Biggest +"] = {
413007,
442593,
},
["Chrono-lacération"] = {
413013,
},
["[DNT] Kill Credit: First Soulstone"] = {
413016,
},
["Light Trigger - Medium +"] = {
413017,
442579,
},
["Light Maintain Aura - Medium +"] = {
413018,
442512,
},
["[DNT] Nerubian Caster Channel Emote"] = {
413022,
},
["Radiance antique"] = {
413023,
},
["Charme de mannequin"] = {
413025,
413036,
413038,
},
["Combiner les flammes"] = {
413033,
413037,
413040,
},
["[DNT] Ghoul Random Leap"] = {
413035,
},
["[DNT] Ghoul Leap"] = {
413039,
},
["Espérance de vie cisaillée"] = {
413041,
416716,
},
["[DNT] Ghoul Kill and Eat"] = {
413042,
},
["Échos sombres"] = {
413044,
413047,
},
["Étreinte de l’effroi"] = {
413046,
},
["[DNT] ARTC - CAN"] = {
413048,
},
["[DNT] Timeport to Tiragarde Sound"] = {
413053,
},
["[DNT] Achievement Tracker"] = {
413056,
413077,
},
["Déguisement en chapeau de Boralus"] = {
413057,
},
["[DNT] Cancel Hat Disguise Aura"] = {
413058,
},
["Sifflet de Sentinelle"] = {
413061,
413062,
413063,
413092,
},
["[DNT] Djaruun Area Trigger"] = {
413067,
},
["[DNT]Golem Drain Spell"] = {
413069,
},
["Annulation de l’action en boucle de l’IA"] = {
413081,
},
["Renforcer l’essence spectrale"] = {
413086,
},
["[DNT] Jump to End Location"] = {
413087,
},
["[DNT] Dragon Isles - Sound Squisher - Wind Silencer"] = {
413101,
},
["Ardeur du Vide"] = {
413106,
},
["[DNT] Trigger Despawn"] = {
413108,
},
["Piège temporel !"] = {
413111,
413112,
},
["Accomplit un rituel"] = {
413113,
417799,
},
["À court de temps !"] = {
413115,
},
["Limace de magma"] = {
413119,
},
["Mammouth de siège"] = {
413121,
},
["Lance-traits zaqali"] = {
413122,
},
["Piétinement funeste"] = {
413123,
},
["Escargot de roche"] = {
413125,
},
["Hanneton des grottes"] = {
413126,
},
["Dague tourbillonnante"] = {
413127,
413131,
413136,
},
["Souris des braises"] = {
413128,
},
["Projection funeste"] = {
413129,
413130,
413137,
413138,
},
["Rugissement incinérant"] = {
413133,
467176,
467177,
},
["Frappe d’ombrelave"] = {
413134,
413135,
},
["Fragment de bouclier cyclone"] = {
413157,
413158,
413159,
},
["[DNT] Kill Scarlet Cultist"] = {
413160,
},
["[DNT] Create Family Soulstones"] = {
413161,
},
["Dans les nuages"] = {
413165,
413166,
413167,
},
["[DNT] Summon Aggro Helper"] = {
413173,
472749,
1213722,
},
["Salve temporelle"] = {
413177,
413193,
413194,
413195,
413196,
413202,
413220,
413222,
},
["[DNT] RTC - TGA"] = {
413180,
},
["[DNT] FREEDOM"] = {
413181,
},
["[DNT] Cancel Stuff"] = {
413183,
},
["Mount Hippogryph [DNT]"] = {
413185,
},
["Suprématie de l’orage"] = {
413191,
},
["[DNT] Hunter Killer Ping - Player Collision"] = {
413198,
},
["[DNT] Temporal Conflux"] = {
413200,
},
["[DNT] Black Whelp Dailes Just Unlocked, Set Daily Flag for WDC"] = {
413204,
},
["Antiphase"] = {
413205,
},
["[DNT]Neldris Vat Break Periodic"] = {
413206,
},
["Invocation : jeune araignée sombrœil"] = {
413207,
413216,
},
["Martelé par les sables"] = {
413208,
},
["Alignement des phases"] = {
413209,
},
["[DNT] Cancel Temporal Conflux"] = {
413210,
},
["Touché temporellement"] = {
413211,
},
["Charger le tulle temporel"] = {
413212,
413225,
413233,
},
["[DNT]Thadrion Vat Break Periodic"] = {
413214,
},
["Chrono-jaillissement"] = {
413219,
413315,
415554,
415769,
},
["Chromie normale"] = {
413221,
},
["[DNT] Red Whelp Dailes Just Unlocked, Set Daily Flag for WDC"] = {
413226,
},
["[DNT] Bronze Whelp Dailes Just Unlocked, Set Daily Flag for WDC"] = {
413227,
},
["[DNT] Blue Whelp Dailes Just Unlocked, Set Daily Flag for WDC"] = {
413228,
},
["[DNT] Green Whelp Dailes Just Unlocked, Set Daily Flag for WDC"] = {
413229,
},
["Cumul max"] = {
413239,
},
["Invocation du héraut"] = {
413240,
},
["Emplacement capturé"] = {
413241,
413398,
413437,
415442,
415473,
415486,
415511,
415540,
},
["Annulation des auras de souvenirs anciens"] = {
413244,
},
["[DNT] Rotpaw event"] = {
413245,
},
["Portail temporel vers la salle des Ombres"] = {
413250,
},
["Réparation de brevet de l’Aube d’argent"] = {
413253,
},
["Tempête tombe-ciel"] = {
413262,
},
["Nova tombe-ciel"] = {
413263,
413264,
},
["Électrique"] = {
413269,
413270,
413327,
},
["Impact de rafale descendante"] = {
413271,
},
["Frappe voltaïque"] = {
413280,
413281,
413282,
413283,
413284,
413288,
413293,
413300,
},
["Pierres du Fléau"] = {
413285,
},
["Rafale descendante"] = {
413295,
413296,
413460,
413462,
},
["[DNT] Vat Break Explosion"] = {
413298,
413299,
413309,
413314,
},
["Direction des vents"] = {
413313,
},
["[DNT] Jump Into Rift"] = {
413318,
},
["Vent descendant d’Altairus"] = {
413319,
},
["[DND] On Quest"] = {
413320,
},
["[DND] On Quest Cancel"] = {
413321,
},
["Détruire le sceau de Naxxramas"] = {
413328,
},
["[DNT] Stun Aura"] = {
413333,
},
["Flamme lie-blessures"] = {
413334,
},
["Météore d’ombreflamme"] = {
413339,
413340,
413341,
413343,
413345,
413346,
},
["[DNT] Land In Rift"] = {
413344,
},
["Ping de soins"] = {
413347,
},
["Chaleur soignante"] = {
413348,
},
["Éjection de lave"] = {
413351,
413360,
413364,
413365,
413367,
413379,
},
["[DNT] Summon Prototype"] = {
413354,
},
["[DNT] Whirlwind Aura"] = {
413355,
},
["Cancel Order Hall Bypass [DNT]"] = {
413356,
},
["[DNT] Summon Poodad"] = {
413358,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
