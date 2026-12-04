local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "frFR" then return end

local spells = {
["Cri de lamentation"] = {
298872,
298876,
},
["BfA 8.2 Patch Quest Launch"] = {
298879,
},
["Gila Filkistouch - prise de notes"] = {
298880,
},
["Cryptogramme du long-voyant"] = {
298883,
},
["Don du long-voyant"] = {
298884,
},
["Invocation du long-voyant"] = {
298885,
},
["Mythe du long-voyant"] = {
298886,
},
["Ultimatum du long-voyant"] = {
298887,
},
["Brasier dévorant"] = {
298891,
298905,
298963,
},
["Étincelle"] = {
298892,
446019,
},
["Gueule crépitante"] = {
298893,
},
["Temp Scene (DNT)"] = {
298896,
},
["C’est parti !"] = {
298898,
298900,
},
["Light Fog (DNT)"] = {
298899,
},
["Déguisement nécrotique"] = {
298906,
306095,
},
["Vents de la résistance"] = {
298910,
},
["Horion de magma"] = {
298911,
470658,
},
["Retourner au Temple noir : jouer le film"] = {
298916,
},
["Fuite de justesse"] = {
298922,
},
["Bling-o-tron 7000"] = {
298926,
298930,
},
["Broyage de masse de zin’anthide"] = {
298927,
},
["Détection d’animosité"] = {
298928,
},
["Encre bordeaux"] = {
298929,
},
["Activation de la forge du Cœur d’Azeroth"] = {
298931,
},
["Bouillonner"] = {
298932,
298949,
298953,
},
["Obturation"] = {
298933,
},
["Semblance élémentaire"] = {
298934,
},
["Invocation de gardien - Ralia"] = {
298937,
},
["Sceller la barrière de feu"] = {
298939,
},
["Explose-boulon"] = {
298940,
298942,
},
["Ping Rupert and Ralia"] = {
298941,
},
["Souffle de vapeur"] = {
298943,
},
["Accident de la route"] = {
298946,
298947,
298957,
},
["Déguisement k’thir bon marché"] = {
298948,
},
["Transistors électromagnétiques"] = {
298950,
},
["Trombe enveloppante"] = {
298951,
},
["Oblation ignée"] = {
298952,
},
["Frénésie bestiale"] = {
298954,
},
["Plongeur de faille"] = {
298955,
},
["Éruption caustique"] = {
298956,
358058,
358059,
358060,
372045,
373927,
395363,
412895,
412901,
412902,
412903,
412905,
449033,
449034,
449037,
1241114,
1241116,
1241117,
1241118,
1241121,
1290154,
},
["Suivi Flag Quest"] = {
298959,
299135,
302637,
},
["Pristy - Advice - Polite (JDA)"] = {
298964,
},
["Carapace de guerre durcie"] = {
298966,
298968,
},
["Pristy - Advice - Angry (JDA)"] = {
298970,
},
["Cinématique d’intro - Nazjatar"] = {
298972,
298976,
299078,
299079,
299081,
},
["Étreindre Richter"] = {
298973,
},
["Speak with Nathanos Kill Credit [DNT]"] = {
298977,
},
["Christy - Advice - Polite (JDA)"] = {
298980,
},
["Christy - Advice - Angry (JDA)"] = {
298981,
},
["Prince - Advice - Polite (JDA)"] = {
298982,
},
["Prince - Advice - Angry (JDA)"] = {
298983,
},
["UtiliserDebout"] = {
298986,
},
["Ciel noyé"] = {
298988,
},
["Appel aux profondeurs"] = {
298989,
298990,
},
["Pierre d’alchimiste abyssale"] = {
298995,
},
["Pierre d’alchimiste écrasante"] = {
298996,
},
["Pierre d’alchimiste sublimée"] = {
298997,
},
["Garde-jambes en osménite"] = {
298998,
},
["Garde-jambes renforcés en osménite"] = {
298999,
},
["Garde-jambes cerclés en osménite"] = {
299000,
},
["Ceinturon en osménite"] = {
299001,
},
["Ceinturon renforcé en osménite"] = {
299002,
},
["Ceinturon cerclé en osménite"] = {
299003,
},
["Bésicles synthétiques abyssales"] = {
299004,
},
["Bésicles synthétiques 5UB-L1-M35"] = {
299005,
},
["Bésicles synthétiques 5UB-L1-M35 chargées"] = {
299006,
},
["Lunettes à engrenages abyssales"] = {
299007,
},
["Lunettes à engrenages 5UB-L1-M35"] = {
299008,
},
["Lunettes à engrenages 5UB-L1-M35 chargées"] = {
299009,
},
["Verres bifocaux bioniques abyssaux"] = {
299010,
},
["Verres bifocaux bioniques 5UB-L1-M35"] = {
299011,
},
["Verres bifocaux bioniques 5UB-L1-M35 chargés"] = {
299012,
},
["Binocles orthogonaux abyssaux"] = {
299013,
},
["Binocles orthogonaux 5UB-L1-M35"] = {
299014,
},
["Binocles orthogonaux 5UB-L1-M35 chargés"] = {
299015,
},
["Jonc orné d’un œil de léviathan"] = {
299016,
},
["Jonc orné d’un œil de léviathan écrasant"] = {
299017,
},
["Jonc orné d’un œil de léviathan sublimé"] = {
299018,
},
["Bottes en cuir des tourbières"] = {
299019,
},
["Bottes renforcées des tourbières"] = {
299020,
},
["Bottes cerclées des tourbières"] = {
299021,
},
["Jambières en cuir des tourbières"] = {
299022,
},
["Jambières renforcées des tourbières"] = {
299023,
},
["Jambières cerclées des tourbières"] = {
299024,
},
["Bottes en écailles rocheuses"] = {
299025,
},
["Bottes renforcées en écailles rocheuses"] = {
299026,
},
["Bottes cerclées en écailles rocheuses"] = {
299027,
},
["Grèves en écailles rocheuses"] = {
299028,
},
["Grèves renforcées en écailles rocheuses"] = {
299029,
},
["Grèves cerclées en écailles rocheuses"] = {
299030,
},
["Gants en tissemer doré"] = {
299031,
},
["Gants renforcés en tissemer"] = {
299032,
},
["Gants cerclés en tissemer"] = {
299033,
},
["Braies en tissemer doré"] = {
299034,
},
["Braies renforcées en tissemer"] = {
299035,
},
["Braies cerclées en tissemer"] = {
299036,
},
["Déploiement"] = {
299037,
299043,
364846,
368801,
368804,
368887,
369119,
398085,
405950,
},
["Reset Choice Quest [DNT]"] = {
299040,
},
["Forçage des circuits synaptiques"] = {
299042,
},
["Construction - Gears Visual - Flame Turret"] = {
299044,
},
["Construction - Gears Visual - Launch Pad"] = {
299045,
},
["Routine : défragmentation"] = {
299047,
},
["Cœur de la forge"] = {
299049,
299050,
},
["Scene Linger (DNT)"] = {
299052,
305665,
306153,
306288,
344301,
344303,
344385,
344934,
354006,
357533,
361474,
},
["Analyse trajectorielle"] = {
299053,
299054,
},
["Routine : recalibrage"] = {
299062,
299064,
},
["Œil à l’affût"] = {
299066,
},
["Enchantement aquatique"] = {
299068,
299069,
299272,
},
["Scene Delay"] = {
299070,
},
["Abandonner Q:56043"] = {
299071,
299073,
299074,
},
["Circulez"] = {
299077,
},
["[DNT] 8.1.5 Outland Shadowmoon Valley Hotfix for Kul Tiran Netherwing Rep Bug WOW8-91333 (ELM)"] = {
299082,
},
["Foudre arachnoïde"] = {
299086,
},
["Incroyablement efficace"] = {
299087,
},
["Contrôle de territoire"] = {
299090,
},
["Vol vers Revendreth"] = {
299092,
344599,
},
["Pinceur craquépine"] = {
299100,
},
["Baguette d’absorption"] = {
299101,
},
["Poussée gauche"] = {
299103,
},
["Générateur de tunnel spatiotemporel : Kul Tiras"] = {
299105,
},
["Générateur de tunnel spatiotemporel : Zandalar"] = {
299106,
},
["Orbe d’annihilation"] = {
299108,
299110,
299111,
},
["Poussée droite"] = {
299113,
},
["Abandonner Q:56044"] = {
299116,
299117,
299118,
},
["Vol vers le Bastion"] = {
299119,
344595,
},
["Vol vers Maldraxxus"] = {
299120,
334503,
344589,
},
["Vol vers Sylvarden"] = {
299121,
344600,
},
["Speak with Lor'themar Credit [DNT]"] = {
299122,
},
["20% Wrapper - Rustbolt Rebellion"] = {
299123,
},
["5% Wrapper - Rustbolt Rebellion"] = {
299124,
},
["Déguisement robotique du marché noir"] = {
299126,
},
["Radio cryptée du marché noir"] = {
299127,
299128,
300275,
},
["Avenir alternatif"] = {
299129,
},
["NRG-100 Interact Creature Visuals"] = {
299130,
},
["Invocation du monocycle d’Iziar"] = {
299132,
},
["Pilotage de modèle W"] = {
299134,
},
["Anim Replacement - Gnome Bar"] = {
299136,
},
["Analyse des banques de données"] = {
299140,
299143,
},
["GLOBAL - Hide Players (DNT)"] = {
299141,
322722,
},
["Insensible"] = {
299144,
347865,
1310611,
},
["Garde-paix de Mécagone"] = {
299158,
},
["Mécaraignée forgeferraille"] = {
299159,
},
["Exclusion du point du nuage de fumée"] = {
299160,
299162,
},
["[DNT] Conversation: Ebonhorn"] = {
299161,
},
["Condition Aura - The Dragon's Spine"] = {
299163,
},
["Arcana instable"] = {
299165,
299166,
1232900,
},
["Impulsion à plasma"] = {
299167,
},
["Choc de sable"] = {
299169,
},
["Assemblage de Mécarouille"] = {
299170,
},
["Combiner les gelées"] = {
299176,
299177,
},
["Écrabouiller !"] = {
299182,
432474,
432480,
444349,
1251018,
},
["Vision de N’Zoth"] = {
299184,
306114,
307237,
307254,
308880,
318448,
1243106,
1243114,
},
["Exclusion du point de charge du mécacycle"] = {
299185,
299187,
},
["Implant d’aventurier expérimental"] = {
299186,
299536,
299537,
},
["Impénétrable"] = {
299189,
331036,
},
["Charge du champion"] = {
299190,
299191,
299195,
299197,
},
["Lame dévastatrice"] = {
299192,
},
["Puissance de la brume"] = {
299196,
},
["Explosion de condensateur"] = {
299198,
},
["Calibrage du mode aérien"] = {
299199,
},
["Soudeuse à plasma"] = {
299201,
299210,
},
["_JKL - ChangeVehicleTest - Ride"] = {
299202,
},
["Congrégation des Kyrians"] = {
299204,
299294,
},
["Congrégation des Venthyrs"] = {
299205,
299295,
},
["Congrégation des Faë nocturnes"] = {
299206,
299351,
},
["Congrégation des nécro-seigneurs"] = {
299207,
},
["Cogne-Chariottes"] = {
299208,
299209,
299211,
},
["[DNT] Objective 02 Participation"] = {
299228,
299229,
},
["[DNT] Rune Tracker"] = {
299230,
299233,
},
["[DNT] Check Runes"] = {
299231,
},
["[DNT] Credit - Objective 02"] = {
299232,
},
["Cosmetic - Void Conduit Influence"] = {
299244,
},
["Nettoyage d’annulation d’auras"] = {
299245,
},
["[DNT] Carry Weapons"] = {
299247,
},
["Souffrez !"] = {
299249,
},
["Obéissez !"] = {
299251,
},
["Avancez !"] = {
299252,
303480,
305387,
305399,
},
["Ne bougez pas !"] = {
299253,
305488,
305499,
},
["Tous ensemble !"] = {
299254,
},
["Isolez-vous !"] = {
299255,
305365,
},
["Cosmetic - SitGround and Drink Breakable (Kaja Cola)"] = {
299262,
},
["Aura de chevauchée de véhicule"] = {
299263,
},
["Sanction"] = {
299276,
},
["Grillé"] = {
299284,
},
["Déplacement temporel - fondu au noir"] = {
299285,
},
["Plaques de sabots allégées en monélite"] = {
299291,
},
["Ondulation dans l’espace"] = {
299306,
299307,
299309,
299310,
302731,
302732,
302770,
302778,
302780,
302864,
302910,
302982,
302983,
},
["[DNT] Keg Tapping"] = {
299339,
},
["Congrégation des Nécro-seigneurs"] = {
299352,
},
["Prise du poulpe"] = {
299379,
},
["Victory Scene (DNT)"] = {
299380,
},
["Et du requin aussi !"] = {
299381,
},
["Nimbus galvanisant"] = {
299388,
299389,
},
["Fog Cloud [DNT]"] = {
299390,
},
["Appel de la foudre"] = {
299392,
},
["Burning Embrace"] = {
299396,
},
["[DNT] Hivemother Rep Turn-In"] = {
299397,
299398,
299399,
303685,
},
["[DNT] Drone Rep Turn-In"] = {
299402,
299403,
299404,
303704,
},
["[DNT] Honey Bee Rep Turn-In"] = {
299405,
299406,
299407,
303709,
},
["[DNT] Queen Rep Turn-In"] = {
299408,
299409,
299410,
303707,
},
["Ombres palpitantes"] = {
299412,
299435,
428510,
},
["Bobine chargée"] = {
299415,
299416,
299417,
301689,
301691,
301692,
456617,
456619,
},
["Appel de l’océan"] = {
299418,
299421,
299427,
299555,
},
["Lance incendiaire"] = {
299419,
},
["Surgit de la fumée"] = {
299420,
},
["Glissade électrique dans la fumée"] = {
299422,
},
["Barrage gelé"] = {
299423,
299424,
299425,
299426,
299532,
392493,
392496,
392498,
1223020,
1223021,
1223024,
},
["Dysfonctionnement : défaillance du servomoteur !"] = {
299431,
},
["Dysfonctionnement : défaillance de l’inhibiteur !"] = {
299432,
},
["Piétinement colérique"] = {
299434,
299806,
299807,
440448,
},
["Dysfonctionnement : défaillance critique !"] = {
299437,
},
["Décret protégé"] = {
299440,
},
["Cosmetic - Chef's Hat visual for Ogres"] = {
299441,
},
["Totem Of Concealment Area Trigger Cancel [DNT]"] = {
299442,
},
["Bouclier répulsif"] = {
299443,
396964,
},
["Lunettes d’apiculteur"] = {
299445,
},
["[DNT] Despawn Stalker"] = {
299446,
},
["Ferrailleur"] = {
299449,
299450,
},
["Routine : réparations d’urgence"] = {
299453,
},
["Améliorations de Séisme"] = {
299454,
},
["Protocole de réplication"] = {
299455,
},
["Pylon 1"] = {
299456,
},
["Protocole de désassemblage"] = {
299457,
301990,
},
["Statue mogu"] = {
299461,
},
["Condensateurs régénérateurs"] = {
299467,
},
["Lames des Arcanes"] = {
299468,
299470,
},
["Tourbillon d’ombre"] = {
299472,
1305945,
},
["Entaille déchirante"] = {
299474,
396674,
404907,
},
["K.A.S.S."] = {
299475,
299477,
299479,
},
["Pylon 2"] = {
299476,
},
["Placer de la chair de palourde"] = {
299478,
},
["Ping Green Drakes"] = {
299480,
},
["Charge titanesque"] = {
299481,
299493,
299614,
},
["Accès interdit"] = {
299482,
304396,
},
["Around Front Door (DNT)"] = {
299483,
},
["Around Cooking Area (DNT)"] = {
299486,
},
["Technique d’herboristerie : Zin’anthide (rang 3)"] = {
299487,
306371,
306372,
},
["Pylon 3"] = {
299488,
},
["Course et bastos"] = {
299496,
299497,
299500,
},
["Techno-virée"] = {
299498,
},
["Maître-lame Inowari"] = {
299501,
299896,
},
["Nano-tranchoir"] = {
299502,
},
["[DNT] Ping Stalker"] = {
299505,
325615,
335824,
},
["Explosion de ferraille"] = {
299535,
302178,
},
["Technique de minage : gisement d’osménite (rang 3)"] = {
299543,
306361,
306362,
},
["Ping Kalec"] = {
299547,
300213,
},
["Téléportation : étage I"] = {
299548,
},
["Déplacer la statue"] = {
299549,
299553,
},
["Premier emplacement"] = {
299556,
},
["Deuxième emplacement"] = {
299558,
},
["Troisième emplacement"] = {
299561,
},
["Grenades à ferraille"] = {
299562,
},
["Fureur du commandant"] = {
299563,
299575,
},
["Téléportation de Hurlevent"] = {
299565,
},
["Arcane Beam A to B [DNT]"] = {
299567,
},
["Parchemin de puissance débordante"] = {
299569,
299576,
299577,
299589,
299693,
300366,
300384,
},
["Téléportation arcanique"] = {
299570,
1254582,
1254588,
1254589,
1254590,
1261168,
1261169,
1261175,
1276119,
},
["Arcane Beam B to C [DNT]"] = {
299571,
},
["Arcane Beam C to D [DNT]"] = {
299573,
},
["Arcane Beam D to A [DNT]"] = {
299574,
},
["Résidu ancien"] = {
299585,
301759,
301764,
},
["Méduse rebondissante"] = {
299586,
299592,
},
["Brume nécrotique"] = {
299590,
},
["Voile de peur"] = {
299591,
299616,
},
["Porte de la peur"] = {
299617,
299708,
299709,
299720,
299721,
299722,
300364,
301426,
301427,
301433,
},
["Croco"] = {
299618,
},
["Invocation de renfort horrifique dans le royaume de la peur"] = {
299621,
},
["Éliminer la corruption"] = {
299622,
},
["Pignonologue Clétoile"] = {
299623,
},
["Picotis"] = {
299626,
},
["Prismatic Barrier, Cosmetic [DNT]"] = {
299627,
},
["Victoire à la bataille de Nazjatar"] = {
299631,
299632,
},
["Musique d’introduction de l’Alliance pour l’évènement JcJ de Nazjatar"] = {
299645,
},
["Musique d’introduction de la Horde pour l’évènement JcJ de Nazjatar"] = {
299646,
},
["Défaite à la bataille de Nazjatar"] = {
299647,
299648,
},
["Giclée d’huile"] = {
299650,
},
["Bordée de grenades"] = {
299654,
299655,
},
["[DNT] Lantern Tracker"] = {
299656,
},
["[DNT] Check Lanterns"] = {
299657,
},
["[DNT] Credit - Objective 03 Complete"] = {
299658,
},
["Technique de minage : veine d’osménite (rang 3)"] = {
299659,
306363,
306364,
},
["Nefarian"] = {
299660,
},
["Contrat : Ankoïens"] = {
299661,
299665,
299666,
299667,
},
["Contrat : Affranchis"] = {
299662,
299668,
299669,
299670,
},
["Nutriment aqueux"] = {
299663,
},
["Contrat : Résistance de Mécarouille"] = {
299664,
299671,
},
["Contrat : Les Rajani"] = {
299672,
308188,
},
["Contrat : Accord d’Uldum"] = {
299673,
308189,
},
["Protection d’azérite"] = {
299681,
299682,
299683,
300065,
300066,
300067,
302929,
302930,
302931,
},
["xxxDummy Visual Spell"] = {
299690,
},
["Propulseur (avec flammes + animations)"] = {
299692,
},
["Feindre la mort permanent (noyé 0%)"] = {
299700,
},
["Passage sombre"] = {
299702,
299703,
299705,
299706,
},
["Choisir un portail"] = {
299711,
},
["Commander Jack"] = {
299715,
},
["Faveur de Yu’lon"] = {
299725,
299810,
},
["Faveur de Xuen"] = {
299727,
299853,
},
["Faveur de Niuzao"] = {
299728,
299812,
},
["Animation personnalisée"] = {
299729,
},
["Cosmetic - Hold Salute (Gnome)"] = {
299730,
},
["Choix d’un Astre vénérable"] = {
299732,
},
["Invocation de proie"] = {
299733,
},
["Invocation de Symétrie"] = {
299735,
299736,
299737,
},
["Double taillade"] = {
299742,
},
["Lame de l’onde"] = {
299743,
},
["Mélopée ankoïenne"] = {
299744,
},
["Appel à la bataille"] = {
299745,
304224,
},
["Rayon d’eau"] = {
299749,
299800,
304221,
367557,
368149,
368172,
368308,
436053,
},
["Coup de poignard des profondeurs"] = {
299750,
},
["Piège à anguille"] = {
299752,
299802,
304211,
},
["Piège à anguille supérieur"] = {
299753,
299803,
},
["Aura de traqueur des grands fonds"] = {
299754,
304212,
},
["Vortex du typhon"] = {
299755,
299804,
304222,
},
["Danse de l’onde"] = {
299756,
299826,
304225,
},
["Cataplasme de guérison"] = {
299757,
},
["Bandage de récupération"] = {
299758,
},
["Camouflage en corail boursouflé"] = {
299759,
},
["Bouclier de parade zanj’ir"] = {
299762,
},
["Cristal de marée"] = {
299764,
},
["Griffe de mordragon porte-bonheur"] = {
299766,
},
["Sens de la stratégie"] = {
299767,
299872,
},
["Coutelas de marin"] = {
299768,
449768,
},
["Coupure"] = {
299769,
299871,
},
["Ailerons des profondeurs"] = {
299770,
},
["Crocs des profondeurs"] = {
299771,
},
["Heurt du tsunami"] = {
299772,
299904,
},
["Coup de conque"] = {
299773,
},
["Coup de coque"] = {
299774,
},
["Charme aux bigorneaux"] = {
299776,
},
["Tempête de marée"] = {
299778,
299881,
},
["Pluie de marée"] = {
299779,
299880,
299899,
},
["Éclaboussure majeure"] = {
299780,
387719,
458166,
},
["Carapace empierrée"] = {
299783,
},
["Force d’alchimiste"] = {
299788,
},
["Agilité d’alchimiste"] = {
299789,
},
["Intelligence d’alchimiste"] = {
299790,
},
["Délai secret"] = {
299793,
},
["Données intégrées"] = {
299794,
299795,
299797,
368221,
},
["Banques de données vides"] = {
299796,
},
["Faveur d’Azshara"] = {
299808,
},
["Souffle sédimentaire"] = {
299809,
299811,
},
["Porteur murloc"] = {
299814,
},
["[DNT] Teleport - Halls of Origination"] = {
299816,
306696,
},
["Pylône final"] = {
299817,
299916,
},
["[DNT] Ping Wolf"] = {
299820,
},
["Crochets corrodés"] = {
299821,
},
["Transformation en loup"] = {
299823,
},
["Lâcher le filet"] = {
299827,
},
["Explosion glaciaire"] = {
299828,
299844,
299854,
},
["[DNT] Flag Tracking Quest: Talked to Barry"] = {
299829,
},
["Test (DNT)"] = {
299840,
310966,
374325,
1285448,
},
["Réplicateur de mécarachnées"] = {
299841,
299842,
299847,
301499,
},
["Bannière de Mécarouille"] = {
299846,
},
["Lucidité des Astres vénérables"] = {
299849,
},
["Aiguillon gelé"] = {
299850,
},
["[DNT] Credit - Objective Complete"] = {
299851,
313446,
315449,
},
["Invocation de Xuen"] = {
299852,
},
["Aimant à gelée"] = {
299858,
},
["Champ de vision"] = {
299860,
299862,
},
["Implant d’aventurier avancé"] = {
299864,
},
["Piège mental"] = {
299865,
299866,
299867,
299870,
304342,
304343,
304346,
304350,
},
["Play Exit RTC Alliance [DNT]"] = {
299868,
},
["Portail : Nazjatar"] = {
299873,
300292,
},
["Effet de portail : Nazjatar"] = {
299874,
300293,
},
["Atterrir dans le port"] = {
299877,
},
["Foncer sur un sceau de puissance"] = {
299886,
},
["Protection de N’Zoth"] = {
299898,
301799,
},
["Application du repos"] = {
299902,
344344,
384058,
1283251,
},
["Fusion ardente"] = {
299905,
299906,
},
["Fake Rock - Player (Reverse Cast)"] = {
299907,
},
["Oreilles indiscrètes"] = {
299908,
},
["Boucle logique de maintenance"] = {
299909,
},
["Bague de redémarrage connectée"] = {
299910,
301861,
},
["Kill Credit - Mechanized Chest"] = {
299912,
},
["Invocation de déboiseur énergisé"] = {
299920,
},
["Le personnage-joueur est proche de la forge du Cœur"] = {
299921,
},
["Invocation de rouillebot énergisé"] = {
299924,
},
["Explosion d’annulation"] = {
299925,
},
["Invocation de mécarachnée énergisée"] = {
299926,
299927,
},
["Alchimie abyssale"] = {
299928,
},
["Barrière du Buffle"] = {
299929,
},
["Actionner"] = {
299945,
311809,
345892,
345964,
},
["Débris du roi"] = {
299950,
},
["Implant d’aventurier extraordinaire"] = {
299952,
},
["Interagir (utiliser le propulseur pour gagner le pont du sous-marin)"] = {
299953,
},
["À genoux devant la reine !"] = {
299963,
299964,
},
["Jet saumâtre"] = {
299965,
},
["Ralliement des Ailerons-de-sang"] = {
299967,
299972,
299976,
299978,
},
["Tussel Tonks Boss Spawn Conversation"] = {
299969,
},
["Choisir un effroi"] = {
299974,
},
["Lame vrombissante"] = {
299979,
299983,
},
["Tussel Tonks Boss Defeated Conversation"] = {
299980,
},
["Siège"] = {
299987,
299993,
300032,
300037,
300080,
300101,
301596,
301598,
302450,
307904,
307907,
333172,
333174,
333176,
},
["Poche remplie d’air"] = {
299997,
303326,
},
["Joaillerie abyssale"] = {
300006,
},
["Enchantement abyssal"] = {
300007,
},
["Calligraphie abyssale"] = {
300008,
300014,
},
["Invocation d’orbe de surtension"] = {
300017,
300059,
},
["Orbe de surcharge"] = {
300019,
300069,
},
["Mount Construction Tracking Quest 1 (no Phase Shift) (Right Bot Job)"] = {
300021,
},
["Résistance acide"] = {
300025,
304105,
},
["Invocation d’une Harpie"] = {
300026,
300035,
300821,
},
["Caparaçon confortable"] = {
300027,
},
["Surtension"] = {
300028,
391977,
445030,
453109,
453112,
453113,
454342,
467824,
1233627,
1233666,
1296871,
},
["Prince Area Trigger"] = {
300029,
},
["Enlèvement de Harpie - Brok"] = {
300030,
},
["Krelun passif"] = {
300033,
},
["Cuisine abyssale"] = {
300034,
300036,
},
["KUJO Intro Conversation"] = {
300042,
305684,
},
["Forge abyssale"] = {
300044,
},
["Conveyor Gauntlet Conversation"] = {
300045,
},
["Cape de charlatan colorée"] = {
300047,
},
["Travail du cuir abyssal"] = {
300048,
},
["Couture abyssale"] = {
300051,
},
["Ingénierie abyssale"] = {
300056,
},
["Quest Boss Hunter Killer - Player Tester"] = {
300060,
300084,
},
["Pêche abyssale"] = {
300068,
},
["Herboristerie abyssale"] = {
300070,
},
["Faveur des veines du monde"] = {
300071,
300843,
300851,
324052,
},
["Dépeçage abyssal"] = {
300072,
},
["Minage abyssal"] = {
300073,
},
["Surpression"] = {
300074,
302208,
},
["Défaillance catastrophique"] = {
300076,
385572,
},
["Parole"] = {
300085,
419587,
},
["En cas d’abandon, tentacules"] = {
300090,
},
["Explosion mécanique"] = {
300092,
403636,
},
["Candélabre"] = {
300093,
},
["Lucidité temporaire"] = {
300100,
},
["Échappement"] = {
300102,
300177,
1235313,
},
["Appel de technique : ouverture de l’ensemble des royaumes"] = {
300103,
300808,
},
["Bannière de guerre de l’Alliance"] = {
300104,
300922,
},
["Soutien de Kee La"] = {
300107,
},
["Étendard de guerre de l’Alliance"] = {
300108,
300314,
},
["Courant d’anima"] = {
300112,
300113,
},
["Long-voyant Ori"] = {
300116,
},
["Téléchargement : Chalumeau de maître-ferrailleur"] = {
300121,
},
["Chalumeau de maître-ferrailleur"] = {
300122,
},
["Boucle logique de synergie"] = {
300123,
},
["Boucle logique de division"] = {
300124,
},
["Boucle logique de récurrence"] = {
300125,
},
["Bague de suralimentation connectée"] = {
300126,
301886,
},
["Bague de court-circuitage connectée"] = {
300127,
301887,
},
["Bague de protection connectée"] = {
300128,
301884,
},
["Protocole d’autodestruction"] = {
300129,
},
["Casque trogg 4 (lunettes)"] = {
300130,
},
["Maître des déchets"] = {
300134,
},
["Pierre de vision"] = {
300135,
300328,
300539,
},
["Destruction d’œuf"] = {
300137,
1297850,
},
["Tourelle de mécaraignée"] = {
300138,
},
["Eau de source"] = {
300139,
300157,
},
["Déflecteurs anodisés"] = {
300140,
},
["Étendard de guerre de la Horde"] = {
300141,
300925,
},
["Bandelettes hyperconductrices"] = {
300142,
301564,
},
["Supraconducteurs plaqués or"] = {
300143,
},
["Bannière de guerre de la Horde"] = {
300144,
300923,
},
["Induction électrostatique"] = {
300145,
},
["Mordragon de varech"] = {
300146,
},
["Mordragon des fonds coralliens"] = {
300147,
},
["Onduleuse silencieuse"] = {
300149,
},
["Fabulicieux"] = {
300150,
},
["Traqueur obscur des profondeurs"] = {
300151,
},
["Étalon des marées"] = {
300152,
},
["Étalon des marées cramoisi"] = {
300153,
},
["Étalon des marées argenté"] = {
300154,
},
["Étincelles de dysfonctionnement"] = {
300156,
},
["[DNT] Chowdown Organizer"] = {
300158,
},
["Gyro-ferraille"] = {
300159,
300160,
},
["[DNT] Cosmetic - Flower Base (Medium)"] = {
300164,
},
["Interface ordinateur-personne"] = {
300168,
},
["Recherche de trésor"] = {
300169,
409420,
409422,
409427,
},
["Cœur mécanique"] = {
300170,
300173,
300174,
300210,
},
["Téléchargement : Implant d’aventurier expérimental"] = {
300176,
},
["Téléchargement : Bloc d’alimentation de robot-bête"] = {
300178,
},
["Téléchargement : Pointeur laser pour mécanotigre"] = {
300179,
},
["Riding Macaw - Exit at Start"] = {
300180,
},
["Téléchargement : Requin terrestre G99.99"] = {
300181,
},
["Téléchargement : Poulet-fusée de secours"] = {
300182,
},
["Téléchargement : Piège à ferraille"] = {
300183,
},
["Téléchargement : Insigne de la Résistance de Mécarouille"] = {
300184,
},
["Téléchargement : Réquisitions de Mécarouille"] = {
300185,
},
["Téléchargement : Barilator de Mécarouille"] = {
300186,
},
["Téléchargement : Gramophone de Mécarouille"] = {
300187,
},
["Canon à limaille"] = {
300188,
},
["Téléchargement : Système de transmission protocolaire"] = {
300189,
},
["Téléchargement : Mécano-friandise"] = {
300190,
},
["Téléchargement : Transmetteur à numérisation holographique"] = {
300191,
},
["Téléchargement : Trousse de réparation d’urgence"] = {
300192,
},
["Téléchargement : Bloc d’alimentation d’urgence"] = {
300193,
},
["Téléchargement : Vairons en conserve"] = {
300194,
},
["Scrap Cannon Cosmetic"] = {
300195,
},
["Téléchargement : ARGOS-371"] = {
300196,
},
["Téléchargement : Coffre de combat"] = {
300197,
},
["Téléchargement : Implant d’aventurier extraordinaire"] = {
300198,
},
["Téléchargement : Implant d’aventurier avancé"] = {
300199,
},
["Bobine foudroyante"] = {
300207,
},
["Téléchargement : Déplaceur temporel personnel"] = {
300208,
},
["Téléchargement : Pulvérobot orange"] = {
300209,
},
["Vol débloqué : Kua’fon"] = {
300214,
},
["Téléchargement : Pulvérobot vert"] = {
300215,
},
["Téléchargement : Pulvérobot bleu"] = {
300216,
},
["Téléchargement : Mécanogriffe-outil"] = {
300217,
},
["Téléchargement : Microbot XD"] = {
300218,
},
["Téléchargement : Différentiel synchronisé à la perfection"] = {
300219,
},
["Téléchargement : Sac à dos anti-gravité"] = {
300220,
},
["Téléchargement : Tourelle de poche de mécarouille"] = {
300221,
},
["Téléchargement : Gang d’Ennuy-o-trons"] = {
300222,
},
["Mur de santé mentale"] = {
300223,
300264,
305934,
},
["Téléchargement : Radio cryptée du marché noir"] = {
300224,
},
["Téléchargement : Carte perforée re-générée"] = {
300225,
},
["Upload: TK32[DNT]"] = {
300226,
},
["Upload: TK33[DNT]"] = {
300227,
},
["Upload: TK34[DNT]"] = {
300228,
},
["Upload: TK35 [DNT]"] = {
300229,
},
["Upload: TK36[DNT]"] = {
300230,
},
["Upload: TK37[DNT]"] = {
300231,
},
["Upload: TK38[DNT]"] = {
300232,
},
["Upload: TK39[DNT]"] = {
300233,
},
["Upload: TK40[DNT]"] = {
300234,
},
["Upload: TK41[DNT]"] = {
300235,
},
["Upload: TK42[DNT]"] = {
300236,
},
["Upload: TK43[DNT]"] = {
300237,
},
["[DNT] Client Scene"] = {
300238,
},
["Upload: TK44[DNT]"] = {
300239,
},
["Écouter"] = {
300243,
300247,
300248,
300249,
300250,
300252,
300253,
300254,
300255,
300256,
300262,
300263,
363968,
457345,
460991,
473360,
1290502,
},
["Rapides furieux"] = {
300244,
},
["Suivi de chemin du taxi"] = {
300246,
},
["Désactivation de sceau ancien"] = {
300258,
300298,
300299,
300301,
300303,
300304,
300305,
300306,
300311,
300327,
300329,
300330,
300339,
300340,
300341,
300343,
300350,
300891,
},
["Déplaceur temporel personnel"] = {
300265,
},
["Pulvérobot orange"] = {
300266,
},
["Pulvérobot vert"] = {
300267,
},
["Pulvérobot bleu"] = {
300268,
},
["Mécanogriffe-outil"] = {
300269,
301054,
},
["Microbot XD"] = {
300270,
301055,
},
["Différentiel synchronisé à la perfection"] = {
300271,
},
["Sac à dos anti-gravité"] = {
300272,
302677,
303841,
},
["Tourelle de poche de Mécarouille"] = {
300273,
302841,
302843,
},
["Gang d’Ennuy-o-trons"] = {
300274,
302882,
302883,
378032,
},
["Œuf de la Frayère"] = {
300276,
},
["Carte perforée re-générée"] = {
300277,
},
["Oscillateur galvanique"] = {
300278,
},
["Bobines d’allumage à chaîne"] = {
300279,
},
["TK34[DNT]"] = {
300280,
},
["TK35[DNT]"] = {
300281,
},
["TK36[DNT]"] = {
300282,
},
["TK37[DNT]"] = {
300283,
},
["TK38[DNT]"] = {
300284,
},
["TK39[DNT]"] = {
300285,
},
["TK40[DNT]"] = {
300286,
},
["TK41[DNT]"] = {
300287,
},
["TK42[DNT]"] = {
300288,
},
["TK43[DNT]"] = {
300289,
},
["TK44[DNT]"] = {
300290,
},
["Caisse de P.1.È.C.3.S."] = {
300291,
},
["[DNT] Chowdown Winner"] = {
300295,
},
["Fêle-crâne"] = {
300296,
},
["Éclosion explosive"] = {
300308,
1290432,
},
["Jet d’eau saumâtre"] = {
300309,
300373,
},
["Eau flottante"] = {
300313,
},
["Ping Alexstrasza"] = {
300315,
300316,
300317,
306353,
306354,
306355,
},
["Shadowy Ghost Pet Visual"] = {
300319,
},
["Idées : Gazleu (Horde)"] = {
300320,
},
["Idées : Gazleu (Alliance)"] = {
300321,
},
["Idées : Prince Erazmin"] = {
300322,
},
["Idées : Suprétincelle (Alliance)"] = {
300323,
},
["Idées : Suprétincelle (Horde)"] = {
300324,
},
["Criquet doré"] = {
300325,
},
["Idées : Waren Biellecœur"] = {
300326,
},
["Idées : Christy Percerouage"] = {
300331,
},
["Feindre la mort permanent (étourdi, impossible à pister, insensible)"] = {
300332,
381913,
},
["Idées : Grizzek"] = {
300333,
},
["Idées : Saffy"] = {
300336,
},
["Idées : recycleur Klakrak"] = {
300338,
},
["Adepte ursin"] = {
300346,
},
["Téléportation de Chromie"] = {
300347,
343942,
},
["Téléportation de Merithra"] = {
300348,
},
["Adepte félin"] = {
300349,
},
["Déferlante de coups"] = {
300351,
300353,
300354,
300355,
320759,
},
["Annulation des auras"] = {
300352,
387891,
430210,
},
["Idées : Flip Chargéclair"] = {
300356,
},
["Idées : Pristie Chargéclair"] = {
300357,
},
["Idées : Riquette"] = {
300358,
},
["Choc des Arcanes"] = {
300359,
},
["Idées : Kolmatt Baragarde"] = {
300360,
},
["Idées : Déviss Voltétincelle"] = {
300361,
},
["Final Word Visual"] = {
300362,
},
["Jeune dragonnet fantomatique"] = {
300367,
},
["Aller en Tiragarde"] = {
300372,
},
["Retrait des malus de combat"] = {
300376,
},
["Aile-du-ciel azur"] = {
300377,
},
["[DNT] Remove Item"] = {
300380,
381600,
381895,
381941,
382462,
414389,
414435,
415966,
440796,
449346,
454946,
1247692,
1278995,
1284595,
1289570,
1289577,
},
["Contrôleur d’affixes"] = {
300383,
},
["Décimateur"] = {
300385,
300388,
300411,
300412,
300426,
360561,
360562,
360565,
360858,
364488,
364493,
364942,
364943,
},
["Minimancien"] = {
300387,
},
["[DNT] Cosmetic - Hozen Squid Hat"] = {
300389,
},
["Après Christy Percerouage"] = {
300390,
},
["Progression 10% - Rébellion à Mécarouille"] = {
300391,
},
["Invocation d’Izira Ligécrou"] = {
300392,
300393,
},
["Éclair de zèle"] = {
300395,
},
["Ping Dragons"] = {
300397,
},
["Téléportation d’Alexstrasza"] = {
300398,
},
["[DNT] Ping Huxzar 1"] = {
300399,
},
["[DNT] Ping Elryna 1"] = {
300400,
},
["[DNT] Ping Snapdragon 1"] = {
300401,
},
["Scène du rituel"] = {
300402,
},
["Poings tonitruants"] = {
300403,
300404,
},
["[DNT] Cosmetic - Hozen Squid Head"] = {
300405,
},
["[DNT] Brew Channel"] = {
300406,
},
["Enveloppant"] = {
300407,
420507,
},
["Séide colossal"] = {
300408,
},
["Régénérant"] = {
300409,
},
["Cosmetic - Hozen Idol"] = {
300413,
},
["Ancrant"] = {
300416,
},
["Jaillissant"] = {
300417,
},
["[DNT] Create Complimentary Brewfest Sampler"] = {
300418,
},
["Berçant"] = {
300419,
},
["Dirigeant"] = {
300421,
301064,
},
["[DNT] Brew Omni"] = {
300422,
},
["Renforçant"] = {
300423,
300984,
300985,
300986,
300987,
336010,
},
["[DNT] Brew Explosion"] = {
300425,
},
["Entrée du Palais"] = {
300430,
305611,
305613,
},
["Téléportation : Opération Mécagone"] = {
300433,
},
["Maléfice avide"] = {
300436,
},
["Purification du cœur corrompu"] = {
300437,
},
["Vitesse de déplacement mineure +"] = {
300438,
},
["Bulle réactive"] = {
300440,
300493,
},
["[DNT] Brewfest Reveler"] = {
300441,
300442,
300443,
300444,
300445,
300446,
300447,
300448,
300449,
300450,
300451,
300452,
300453,
300454,
300455,
300456,
300457,
300458,
300459,
300460,
300461,
300462,
},
["[DNT] Laser Eyes"] = {
300463,
},
["Appareil de calcul de poche"] = {
300465,
},
["Afficher toutes les recettes"] = {
300467,
},
["[DNT] Kua Kill Credit"] = {
300468,
},
["[DNT] Event Creatures Alive"] = {
300469,
},
["Voile de détermination"] = {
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
318389,
391823,
},
["Damaged Visual FX"] = {
300471,
},
["Invocation du boulanger"] = {
300475,
},
["Jump Trigger Visual"] = {
300477,
332479,
338297,
},
["Diviser pour mieux régner"] = {
300478,
300480,
305415,
307331,
307332,
384689,
384691,
403516,
403549,
403727,
},
["Téléportation : sortie du donjon de Mécagone"] = {
300481,
},
["Boss 01 vaincu"] = {
300482,
305618,
305619,
},
["Provocations de la reine Azshara"] = {
300483,
},
["Faux donneur de quête"] = {
300484,
},
["Énergiser le sceau de puissance"] = {
300490,
303175,
303697,
},
["Temps de recharge de saut"] = {
300495,
},
["Éruption zélée"] = {
300500,
301807,
301808,
},
["Avertir les personnages-joueurs du dogme obsessionnel"] = {
300501,
},
["Maîtrise des arcanes"] = {
300502,
385441,
1236712,
1236721,
1241729,
},
["[DNT] Unpowered"] = {
300505,
},
["[DNT] Maintain Summon: Kelya"] = {
300506,
300509,
},
["Réfléchir à de nouvelles inventions"] = {
300507,
},
["Maléfice d’affaiblissement"] = {
300508,
},
["Suicide silencieux (Feu)"] = {
300510,
},
["Masquer les recettes verrouillées"] = {
300511,
},
["[DNT] Ping Kelya 1"] = {
300513,
},
["[DNT] Power Beam"] = {
300516,
300767,
300776,
300778,
300779,
300780,
300781,
300782,
300783,
1230797,
},
["Créatures de l’évènement vaincues"] = {
300517,
},
["Chant d’Azshara"] = {
300524,
303706,
303712,
303717,
},
["Découpe-esprit"] = {
300526,
300529,
300530,
},
["Dissonance cognitive"] = {
300527,
},
["Destruction cognitive"] = {
300528,
},
["Emplettes !"] = {
300533,
300534,
300535,
300536,
300537,
300538,
},
["[DNT] Place Blessing"] = {
300540,
},
["Placer la bénédiction"] = {
300541,
},
["Invocation d’un aubergiste"] = {
300542,
},
["Chant de l’espoir"] = {
300543,
300544,
},
["Rupture puissante"] = {
300545,
300546,
},
["Barrage glacial"] = {
300552,
300553,
300554,
300555,
300556,
304476,
398581,
398582,
398583,
398584,
398586,
1239736,
1239743,
1239746,
1241412,
1297730,
},
["PvP Supply Drop Open - Horde Wins (Nazjatar)"] = {
300558,
},
["PvP Supply Drop Open - Alliance Wins (Nazjatar)"] = {
300559,
},
["[DNT] Summon Magni"] = {
300564,
300565,
311104,
311105,
},
["Pièce centrale révélée"] = {
300567,
},
["Approche du boss anguille"] = {
300568,
},
["Surcharge des archives"] = {
300569,
300572,
},
["Première fontaine de puissance détruite"] = {
300570,
},
["Statue du personnage-joueur"] = {
300571,
300583,
300589,
},
["Invocation de statue du personnage-joueur"] = {
300574,
300588,
},
["Approche du boss de la rage"] = {
300578,
300992,
},
["Volonté de la reine naga"] = {
300579,
},
["Dernière fontaine de puissance détruite"] = {
300580,
},
["Une sombre présence dans le palais"] = {
300581,
},
["Corsandre trahie"] = {
300582,
},
["Corsandre vaincue"] = {
300585,
},
["À l’approche de la Frayère"] = {
300586,
},
["Geyser jaillissant"] = {
300590,
300593,
300595,
427702,
466823,
},
["Approche du Conseil naga"] = {
300591,
},
["Conseil naga vaincu"] = {
300594,
},
["Approche du héraut de N’Zoth"] = {
300597,
},
["Corruption des archives"] = {
300598,
},
["Suivi de quête - construction de monture 1"] = {
300599,
},
["Lance transperçante"] = {
300600,
300601,
300602,
300604,
300607,
302709,
454352,
454357,
},
["[DNT] Summon Alemental Keg"] = {
300603,
302811,
},
["Héraut de N’Zoth vaincu"] = {
300608,
},
["Morsure de crochets"] = {
300610,
357953,
},
["Lien de varech"] = {
300611,
300614,
300653,
300684,
},
["Amélioration synaptique"] = {
300612,
},
["Vérification d’équipement de monte à la connexion"] = {
300617,
},
["Prospection de masse d’osménite"] = {
300619,
},
["Accès : station de recharge"] = {
300623,
300627,
300765,
300794,
},
["Casque trogg 1"] = {
300624,
},
["Tornade du Vide"] = {
300629,
300630,
1227482,
},
["Invocation de Shandris Pennelune"] = {
300632,
301420,
},
["Shandris Pennelune est proche"] = {
300633,
301415,
},
["Cauchemar grandissant"] = {
300635,
300636,
300732,
},
["Corbeau - Tuez-moi"] = {
300637,
},
["Annuler + commencer une conversation"] = {
300639,
},
["La Première arcaniste Thalyssra est proche"] = {
300641,
302227,
},
["Forcer la possibilité d’utilisation des montures terrestres"] = {
300644,
},
["[DNT] Conversation - First Pack Death"] = {
300649,
},
["Brouillard suffocant"] = {
300650,
446328,
446332,
458430,
},
["Progression 20% - Rébellion à Mécarouille"] = {
300652,
300654,
301803,
},
["Invocation d’écaille"] = {
300655,
300823,
},
["[DNT] Ping - Trap Room RP"] = {
300658,
},
["Gelée dévorante"] = {
300659,
1225974,
1252058,
1303526,
},
["Recrues"] = {
300662,
300666,
300680,
},
["Invocation de gardien - Lindie"] = {
300664,
},
["[DNT] Ping Direhorn - Near Grass"] = {
300673,
},
["Invocation de gardien - Alarian"] = {
300677,
},
["[DNT] Update Phases"] = {
300679,
301744,
359620,
368213,
418843,
440618,
440623,
453079,
1288753,
},
["Création d’une belle-de-l’aube"] = {
300692,
},
["Âme résistante"] = {
300695,
316911,
340843,
457427,
},
["Zap-o-matic tournoyant"] = {
300696,
300708,
},
["Invocation de gardien - Bjorn"] = {
300697,
300700,
},
["Pointe givre-venin"] = {
300698,
300699,
},
["Pellicule de givre"] = {
300701,
},
["[DNT] Conversation - First Trap Deactivated"] = {
300703,
},
["[DNT] Conversation - Last Trap Deactivated"] = {
300704,
},
["Corruption septique"] = {
300705,
},
["Vrilles toxiques"] = {
300706,
},
["Téléportation : Radiance d’Azshara"] = {
300710,
},
["Téléportation : béhémoth des flots noirs"] = {
300711,
},
["Téléportation : dame Corsandre"] = {
300712,
},
["Téléportation : la Frayère"] = {
300713,
},
["Potion de fureur débridée"] = {
300714,
300717,
300749,
300750,
300751,
},
["Invocation de lapin à laser"] = {
300716,
315359,
},
["Sol septique"] = {
300719,
300962,
},
["Téléportation : Conseil naga"] = {
300720,
},
["Rayon de Zap-o-matic tournoyant"] = {
300721,
},
["Téléportation : Za’qul"] = {
300723,
},
["Téléportation : Azshara"] = {
300724,
},
["Cancel NRG-100 Auras + Flag Tracking Quest"] = {
300726,
},
["Invocation de gardien - Kee La"] = {
300727,
},
["Porte des ombres"] = {
300728,
319284,
320706,
320853,
323951,
323952,
328248,
329104,
329106,
330957,
337252,
337254,
340570,
341749,
341796,
341820,
345375,
345376,
346422,
346466,
346479,
346482,
346512,
347023,
362198,
374133,
441569,
441570,
441571,
},
["Guillotine de vitalité"] = {
300730,
300731,
},
["Guillotine rassasiée"] = {
300733,
},
["[DNT] Ping - Watcher Boss Defeated"] = {
300737,
},
["Escalade électrique"] = {
300739,
300740,
},
["Potion de guérison sauvage"] = {
300741,
300744,
300752,
300753,
300754,
},
["Insatiable Torment [DNT]"] = {
300742,
},
["Bouclier du Corrupteur"] = {
300746,
},
["Griffe d’Astre vénérable"] = {
300747,
},
["Création d’une belladone"] = {
300748,
},
["Explosion électrique"] = {
300755,
395285,
},
["Agate sage combinée"] = {
300756,
},
["[DNT] Console Visual"] = {
300758,
359941,
},
["Balise de suivi de quête"] = {
300760,
302967,
302968,
302969,
302970,
346867,
1292545,
1294673,
1298241,
1298242,
},
["[DNT] Powered"] = {
300763,
},
["Boulon gélatineux"] = {
300764,
},
["Porter un poulet"] = {
300766,
},
["Lame du vole-vie"] = {
300771,
300772,
347976,
347977,
},
["Vague de gelée"] = {
300774,
300777,
300787,
300816,
324506,
324511,
324513,
324667,
324740,
326242,
326243,
332865,
333420,
333421,
333422,
342771,
342772,
448506,
448570,
448613,
450132,
453036,
453037,
453068,
453069,
},
["Téléportation : raid de Nazjatar"] = {
300775,
},
["Accès acheté"] = {
300790,
},
["[DNT] Cooldown"] = {
300792,
397482,
},
["Toucher de l’invisible"] = {
300796,
300803,
},
["Création d’une courgineuse"] = {
300798,
},
["[DNT] Wayshrine Vehicle"] = {
300799,
},
["Flots tourbillonnants"] = {
300805,
300806,
},
["Rempart mystique"] = {
300813,
300814,
},
["Flux - Plainte (JDA)"] = {
300815,
},
["Enlèvement de Harpie - Horde"] = {
300819,
},
["Compendium bien-né de la fracture"] = {
300830,
302188,
},
["Kill Credit: Heart Forge"] = {
300831,
},
["Pression volcanique"] = {
300832,
},
["Kill Credit: Major Interact"] = {
300833,
},
["[DNT] Summon Dark Iron Cog"] = {
300834,
302812,
},
["Force débordante"] = {
300835,
},
["Ping Alliance to Summon Harpy (DNT)"] = {
300836,
},
["Robot arroseur piégé"] = {
300838,
},
["Limon ardent"] = {
300840,
300841,
},
["Prison liquide"] = {
300842,
},
["Résidu du Vide"] = {
300847,
329575,
329577,
},
["Libération contrôlée"] = {
300848,
},
["Ping Rupert to Summon Harpy (DNT)"] = {
300849,
},
["Console des Titans"] = {
300850,
301632,
},
["Éruption incendiaire"] = {
300852,
300853,
300865,
300868,
300910,
},
["Cover Spell - Trigger Explosives"] = {
300854,
},
["Volée lancinante"] = {
300855,
304870,
304875,
},
["Morsure douloureuse"] = {
300856,
401113,
},
["Substance visqueuse poisseuse"] = {
300859,
},
["[DNT] Cosmetic - Shield Visual"] = {
300862,
},
["Ping Rupert to Cancel Summon (STM)"] = {
300863,
},
["Essence d’Azeroth"] = {
300866,
301483,
},
["Set Player as Loyalist [DNT]"] = {
300871,
},
["Kill Credit: Minor Interact"] = {
300881,
309491,
},
["Mal d’inversion"] = {
300882,
300883,
300888,
300889,
300957,
},
["Destruction de la fontaine de puissance"] = {
300884,
},
["Nova putride"] = {
300885,
},
["Robot arroseur - Chrono de trajectoire"] = {
300886,
300950,
},
["Cocon aqir"] = {
300887,
},
["[DNT] Knockback"] = {
300890,
315182,
316366,
397451,
449122,
452330,
1222792,
1231114,
1237239,
1289972,
1308204,
},
["Vaporisation purifiante"] = {
300894,
},
["Armure forge-néant"] = {
300896,
},
["[DNT] Direhorn Transfer"] = {
300897,
},
["Noyau d’âme croissant"] = {
300898,
300908,
300909,
300945,
},
["Factionnaire vigilant"] = {
300905,
300911,
300912,
},
["Compendium bien-né des tempêtes"] = {
300913,
300919,
302189,
},
["Orbe des noyés"] = {
300914,
300916,
300926,
300931,
},
["Annulation du royaume de la fantaisie"] = {
300915,
},
["Rétribution des tempêtes"] = {
300917,
},
["Salinite"] = {
300918,
},
["Aquaphile"] = {
300921,
},
["Herboristerie d’Ombreterre"] = {
300932,
},
["Sautillon aventureux"] = {
300934,
},
["Progression 5% - Rébellion à Mécarouille"] = {
300936,
},
["Invocation de robot-ferrailleur"] = {
300937,
},
["Perle de mana verte luminescente"] = {
300939,
},
["Perle de mana rouge luminescente"] = {
300940,
},
["Cosmetic - Ranishu Eat Trash Cube - Breakable"] = {
300941,
},
["Qu’y a-t-il dans la boîte ?"] = {
300942,
},
["Ravi"] = {
300947,
},
["Déblocage d’emplacement de la forge du Cœur"] = {
300949,
},
["[DNT] Credit - Step 5 Complete"] = {
300951,
},
["Caustique"] = {
300954,
},
["Rouillé"] = {
300955,
},
["[DNT] Faceless Whisper"] = {
300958,
},
["[DNT] Conversation - Faceless Boss Defeated"] = {
300959,
},
["[DNT] Void Base"] = {
300964,
},
["Batterie de mana ingénieuse"] = {
300969,
300970,
300971,
300989,
307216,
},
["Naga Spawn Visual"] = {
300973,
},
["Perle de mana jaune luminescente"] = {
300974,
},
["Not Ready For Quest Credit"] = {
300977,
300981,
},
["[DNT] Emerald Dragonscale"] = {
300979,
},
["Résidu bouillonnant"] = {
300982,
300983,
},
["[DNT] Hold Barrel"] = {
300988,
322471,
370110,
370798,
},
["[DNT] Ping - Lift Taken"] = {
300995,
},
["Rage d’Azshara"] = {
300997,
303944,
},
["Choc crépitant"] = {
300999,
301002,
301004,
301005,
301006,
314682,
},
["Nova bouillonnante"] = {
301000,
301003,
},
["Ichor sombre"] = {
301008,
301147,
301154,
323461,
323462,
323464,
},
["Piqueur zanj’ir"] = {
301015,
},
["Nagalgue"] = {
301020,
},
["Carapace-diamant lumineux"] = {
301021,
},
["Cherche-nid pince-sable"] = {
301022,
},
["Carapace-luisante perlescent"] = {
301023,
},
["Carapace-luisante lustré"] = {
301024,
},
["Carapace-luisante brillant"] = {
301025,
},
["Piqueur craquépine"] = {
301026,
},
["Cauchemar de la grotte sombre"] = {
301027,
},
["Dévoreur craquépine"] = {
301028,
},
["Embusqué enténébré"] = {
301029,
},
["Rejeton de Nalaada"] = {
301030,
},
["Frénésang dérangé"] = {
301031,
},
["Furie daguedent"] = {
301032,
},
["Octopode sans nom"] = {
301033,
},
["Escargot à carapace molle améthyste"] = {
301034,
},
["Escargot à carapace molle prismatique"] = {
301035,
},
["Limace du clair-obscur"] = {
301036,
},
["Calimaçon"] = {
301037,
},
["Furamar"] = {
301038,
},
["Rage-Tempête"] = {
301039,
},
["Garde-Sable"] = {
301040,
},
["Hydre couvécaille"] = {
301041,
},
["Murgl"] = {
301042,
},
["Têtard nécro-nageoire"] = {
301043,
},
["Varoc de salinite"] = {
301044,
},
["Varoc bourgeonnant"] = {
301045,
},
["Flagellin corail"] = {
301046,
},
["Anguille insaisissable"] = {
301047,
},
["Jeune hippogriffe noyé"] = {
301048,
},
["Snorf doré"] = {
301049,
},
["Grignoteur douceneige"] = {
301050,
},
["Renifleur poil-moisi"] = {
301051,
},
["OOX-35/MG"] = {
301052,
302102,
302148,
},
["Robopoing perdu"] = {
301053,
},
["Microbot 8D"] = {
301056,
},
["Ping de jugement"] = {
301059,
301071,
},
["Ping gardien"] = {
301060,
},
["[DNT] Hold Barrel Run"] = {
301066,
},
["[DNT] Credit - Scenario Complete"] = {
301070,
304268,
316230,
},
["Téléportation : chambre du Cœur"] = {
301072,
},
["[DNT] Summon Interrogator's Whisper"] = {
301077,
},
["Collecte du butin"] = {
301080,
301085,
301086,
301090,
},
["Update Phases - Black Winged Shadow"] = {
301082,
},
["Pêche de gobeur des sources"] = {
301092,
},
["Invocation d’un chasseur corrompu"] = {
301095,
301127,
301128,
301129,
301130,
301131,
301132,
301133,
301134,
344699,
344700,
344701,
344702,
344703,
344704,
344705,
344706,
344707,
344708,
344709,
344711,
344743,
344744,
344745,
344746,
344747,
},
["Entrée dans les catacombes"] = {
301097,
314429,
},
["Ping Companion"] = {
301103,
301235,
},
["[DNT] Summon Hozen Totem"] = {
301105,
302813,
},
["Mur d’eau"] = {
301109,
301802,
396743,
},
["Roulade chargée"] = {
301119,
301123,
},
["Morsure noire"] = {
301121,
301124,
},
["Bulle de Vide"] = {
301126,
301247,
1234321,
1256022,
1256043,
1256044,
},
["Mordos"] = {
301136,
},
["Glisseuse arachnobot"] = {
301137,
},
["Préparation du griffon"] = {
301139,
},
["Sujet : Capitaine"] = {
301140,
},
["Cheat Death - test spell DNT"] = {
301144,
},
["Zéphyr du sommet"] = {
301157,
},
["Récrimination"] = {
301160,
409877,
},
["Suinteux résonnant"] = {
301162,
},
["Déséquilibré"] = {
301163,
301164,
318071,
},
["Gryphon Ride Complete (DNT)"] = {
301165,
},
["Répétition de la performance"] = {
301169,
301244,
303126,
304409,
304410,
},
["Lignes d’énergie"] = {
301171,
301172,
301173,
},
["Choix de talent ultime"] = {
301179,
},
["Mort de robot"] = {
301181,
},
["Cosmetic - Sleep Zzz - Back Sleeper"] = {
301182,
},
["Cosmetic Crash"] = {
301183,
},
["Examen des blessures"] = {
301186,
},
["Console"] = {
301188,
1232540,
},
["Marché mortel"] = {
301192,
},
["Play Scene - Waterfall Ship"] = {
301198,
},
["Scott Test Vehicle Record"] = {
301201,
},
["Scott Test Interactible Conditions"] = {
301202,
},
["Follow Taxi Path"] = {
301203,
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
["Feindre la mort permanent (brûlé)"] = {
301208,
301421,
301422,
302713,
},
["Mordillement"] = {
301234,
340631,
346861,
466308,
},
["Potion de soins abyssale"] = {
301308,
301310,
301311,
301312,
},
["Invocation des trépassés"] = {
301309,
304377,
},
["Circuit long"] = {
301330,
301349,
301381,
301388,
},
["[DNT] Timer Aura"] = {
301334,
395459,
395627,
395628,
395629,
436082,
},
["[DNT] Event Complete"] = {
301339,
},
["Ferraille nappée de rouille"] = {
301358,
},
["Tapis de selle des alizés"] = {
301367,
301378,
301403,
},
["Nova de gelée"] = {
301372,
},
["[DNT] All Waves Complete"] = {
301390,
},
["[DNT] Wave Counter"] = {
301391,
301464,
},
["Mécasnack"] = {
301392,
},
["Poche en cuir des tourbières"] = {
301405,
},
["Décret : Répétition de la performance"] = {
301408,
},
["Pignons supérieurs"] = {
301418,
301423,
301473,
},
["Décharge contrôlée"] = {
301424,
301425,
305787,
},
["Tussel Tonks Boss Aggro Conversation"] = {
301429,
},
["Invocation d’un mur d’eau"] = {
301432,
},
["Champ de force temporaire"] = {
301434,
301561,
},
["Pister Nathanos"] = {
301463,
301720,
301746,
301747,
},
["Agressivité de gelée"] = {
301465,
},
["Cosmetic - Hold Toolbox"] = {
301466,
},
["To Nazjatar! [DNT]"] = {
301467,
301468,
301469,
301470,
},
["Kill Credit - Ritual Incremented"] = {
301471,
},
["Sortie des catacombes"] = {
301472,
},
["Eau renforcée"] = {
301474,
301481,
},
["Désactiver Eau"] = {
301475,
301482,
301763,
},
["Barbelure perforante"] = {
301477,
301492,
301494,
301725,
301929,
301930,
305187,
322735,
322736,
379983,
379986,
},
["Cellule énergétique gratuite"] = {
301479,
},
["Revival Vehicle Record"] = {
301480,
},
["Ritual Complete - Trigger Attack (DNT)"] = {
301485,
},
["Mire aviaire"] = {
301487,
},
["Circuit de férocité"] = {
301490,
},
["Canalisation de tempête"] = {
301493,
},
["Hache écrasante"] = {
301496,
301498,
301533,
456655,
456656,
456658,
},
["Amélioration de cape"] = {
301500,
301579,
301589,
301600,
301601,
301602,
301603,
301604,
301605,
301606,
301608,
301609,
301610,
301613,
319707,
},
["Intérieur de l’arène"] = {
301501,
},
["Raccordement de valve de régulation de la pression"] = {
301505,
301555,
301566,
},
["[DNT] Tier 1 Chest"] = {
301507,
},
["[DNT] Tier 2 Chest"] = {
301508,
},
["[DNT] Tier 7 Chest"] = {
301509,
},
["[DNT] Tier 6 Chest"] = {
301510,
},
["[DNT] Tier 5 Chest"] = {
301511,
},
["[DNT] Tier 4 Chest"] = {
301512,
},
["[DNT] Tier 3 Chest"] = {
301513,
},
["Out of Bounds Tester"] = {
301514,
301515,
},
["Brume déstabilisante"] = {
301516,
},
["Immense pic d’énergie"] = {
301518,
},
["Feu renforcé"] = {
301519,
301563,
},
["Désactiver Feu"] = {
301520,
301568,
},
["Récupération d’écaille chargée"] = {
301522,
},
["Bioélectricité"] = {
301524,
304183,
},
["Renforcement d’écaille dormante"] = {
301527,
},
["Annuler Renforcement d’écaille dormante"] = {
301529,
},
["Supraconducteur"] = {
301531,
},
["Terre renforcée"] = {
301546,
301571,
},
["Désactiver Terre"] = {
301547,
301573,
},
["[DNT] Participation Credit"] = {
301551,
308295,
312842,
313000,
313004,
313027,
313150,
313510,
313544,
313596,
314011,
314098,
314189,
315620,
317379,
},
["Maître de vol : Kelya Tombelune"] = {
301553,
},
["Déflexion anodisée"] = {
301554,
},
["Cosmetic - Smoking"] = {
301560,
301565,
301567,
},
["Appuyer sur le gros bouton rouge"] = {
301572,
},
["Venin convulsif"] = {
301576,
301624,
},
["Renvoyer Shandris"] = {
301577,
},
["Potion de soins spirituels"] = {
301578,
307192,
},
["Nettoyer les flaques proches"] = {
301582,
},
["Lacération ciblée"] = {
301583,
},
["Le portail des sosies"] = {
301584,
301593,
301595,
},
["Provocation d’Azshara 01"] = {
301585,
},
["Hurlement précurseur de Vague toxique"] = {
301586,
},
["Transporte des livres naga"] = {
301588,
},
["Piège mécanique - Personnage-joueur (annuler l’incantation)"] = {
301594,
},
["Image d’Azshara"] = {
301597,
},
["Statue (DNT)"] = {
301614,
},
["Client du bar"] = {
301615,
},
["Propagation"] = {
301616,
},
["Annulation : Propagation"] = {
301617,
},
["Provocation d’Azshara 02"] = {
301618,
},
["[DNT] Mug Offhand"] = {
301619,
},
["Invocation de la clique des sosies"] = {
301620,
},
["Éjection de robo-déjection"] = {
301623,
301872,
},
["Éruption élémentaire"] = {
301625,
},
["Relique de l’Empire noir"] = {
301628,
301699,
},
["[DNT] Flower Patch + Sunshaft"] = {
301630,
},
["Jake Test Interactible Conditions"] = {
301631,
},
["[DNT] Flower Patch"] = {
301635,
},
["Incrémenter l’état du monde"] = {
301636,
348834,
348835,
},
["Mort du sosie"] = {
301637,
},
["Quest Invis 6"] = {
301639,
},
["Chitterspine Corpse Pile"] = {
301640,
},
["Échos gladiatoriaux"] = {
301641,
},
["Repoussement auto 5"] = {
301642,
399938,
},
["Walton Conversation"] = {
301645,
},
["Donner : valeur des ressources (40%)"] = {
301646,
},
["Donner : valeur des ressources (16%)"] = {
301649,
},
["Donner : valeur des ressources (80%)"] = {
301650,
},
["Échelle : 120%"] = {
301651,
},
["Donner : valeur des ressources (6%)"] = {
301652,
},
["Destin tragique"] = {
301653,
301665,
},
["Claim Charged Scale"] = {
301654,
},
["[DNT] Scale of the Blue Aspect"] = {
301655,
},
["Effondrement mental"] = {
301656,
301771,
301773,
301774,
301795,
},
["Longe de l’âme"] = {
301657,
301937,
301944,
444665,
444666,
444667,
444670,
444677,
1225859,
1242867,
1242882,
1242883,
1242900,
1243162,
1245948,
1245978,
},
["Charge vers la destination"] = {
301664,
},
["Explosion de Nature"] = {
301666,
301668,
},
["Téléportation de Kalecgos"] = {
301669,
},
["PTR ONLY Set 8.1.5 Loyalist Choice [DNT]"] = {
301672,
},
["PTR ONLY Set 8.1.5 Non-Loyalist Choice [DNT]"] = {
301673,
},
["[DNT] Ellen Shadow State"] = {
301675,
},
["Sceau d’ombre"] = {
301676,
1317994,
1317997,
},
["Kill Credit: Doppel Gate Event"] = {
301678,
},
["Leurre de tir rapide"] = {
301682,
},
["Potion de mana spirituel"] = {
301683,
307193,
},
["Chaînes d’âmes"] = {
301684,
301710,
342153,
353531,
353532,
354081,
354082,
},
["Suivi de points de vie"] = {
301685,
474287,
},
["Drill Rig Tutorial: Send Event"] = {
301688,
},
["Volée des Pérégrins"] = {
301690,
301694,
301721,
},
["Œil des Pérégrins"] = {
301693,
},
["PH Nazjatar Upgrade"] = {
301695,
301696,
301697,
301698,
301700,
301702,
301703,
301704,
301705,
301706,
},
["Seen Horde (DNT)"] = {
301707,
},
["Damnation éternelle"] = {
301709,
301716,
301717,
301729,
301748,
},
["Mémoire arcanique"] = {
301713,
},
["Kill Credit: Threat List"] = {
301718,
302154,
344116,
344119,
344201,
344319,
},
["Barrage des Pérégrins"] = {
301723,
},
["Souvenir du pacte"] = {
301727,
314461,
},
["[DNT] Tankard Main Hand"] = {
301728,
},
["Destruction éternelle"] = {
301730,
},
["Mise à jour du bavardage de Baine"] = {
301731,
},
["Écrasement pneumatique"] = {
301734,
},
["Arcanocristal benthique : activation"] = {
301736,
301761,
305204,
},
["Arcanocristal benthique : désactivation"] = {
301738,
301762,
},
["Arcanocristal benthique"] = {
301739,
301758,
},
["Plein de déjections"] = {
301740,
},
["Se focaliser sur Tess"] = {
301750,
},
["Largage de déjections"] = {
301751,
},
["Foudre mosaïque"] = {
301753,
301754,
},
["Arcanocristal pyroclasmique"] = {
301765,
301900,
},
["Arcanocristal pyroclasmique : activation"] = {
301766,
301898,
305205,
},
["Arcanocristal pyroclasmique : désactivation"] = {
301767,
301899,
},
["Cœur verdoyant"] = {
301768,
},
["Sombre tourment"] = {
301769,
},
["Pister Tess"] = {
301775,
},
["Jouer la scène : Découverte de l’armée"] = {
301776,
},
["Vide : base"] = {
301777,
},
["Construction - Gears Visual - Reclamation Rig"] = {
301782,
},
["Invocation d’un guerrier humain"] = {
301783,
},
["A apporté sa contribution à la machine de récupération"] = {
301784,
},
["AOE Kill Credit: Reclamation Rig"] = {
301785,
},
["Ping Alliance to Capture Horde (DNT)"] = {
301787,
},
["Holographic Visual"] = {
301789,
301806,
},
["Arcanocristal lithique"] = {
301791,
301859,
},
["[DNT] Check for Toy"] = {
301792,
},
["Arcanocristal lithique : activation"] = {
301793,
301896,
305207,
},
["Arcanocristal lithique : désactivation"] = {
301794,
301897,
},
["Invocation d’un combattant"] = {
301796,
},
["Invocation d’un guerrier elfe de la nuit"] = {
301797,
},
["Invocation d’un Worgen"] = {
301798,
},
["Boss de quête chasseur-tueur - Ajouter les personnages-joueurs à la liste de menace"] = {
301811,
301812,
301813,
},
["Summon Cosmetic"] = {
301814,
},
["Rot de vase"] = {
301816,
302196,
332723,
332725,
332735,
332747,
},
["Danse du Vide"] = {
301819,
301821,
301835,
301837,
301838,
301839,
301840,
301842,
301847,
301933,
},
["Donner : valeur des ressources (60%)"] = {
301824,
},
["Toucher de Silivaz"] = {
301825,
301828,
},
["Exhortation en boucle"] = {
301827,
},
["Toucher de Pashmar"] = {
301829,
301830,
},
["Zèle fanatique"] = {
301832,
314383,
},
["Convulsions venimeuses"] = {
301834,
305290,
},
["Éruption renforcée"] = {
301836,
301849,
301851,
301862,
},
["Coup de piston"] = {
301844,
451128,
456611,
},
["Invocation de Norbis"] = {
301845,
301848,
302310,
},
["Esprit égaré - suppression de l’interaction"] = {
301846,
},
["Summoned Nuke Bot - Abandon Vehicle"] = {
301852,
},
["Bond de robot pirate"] = {
301860,
},
["Rassemblement de l’armée"] = {
301863,
},
["Poussée aquatique"] = {
301865,
},
["Méga assommement"] = {
301866,
},
["Trouver le personnage-joueur"] = {
301868,
},
["Gramophone : Gnomeregan"] = {
301873,
},
["Sélection musicale : aucune"] = {
301874,
},
["Sélection musicale : Gnomeregan"] = {
301878,
},
["Recul d’effet de zone"] = {
301880,
316883,
},
["Eaux profondes renforcées"] = {
301883,
301885,
},
["Éclair de terre renforcé"] = {
301889,
301890,
},
["Robot à peinture orange"] = {
301892,
},
["Robot à peinture bleue"] = {
301893,
},
["Robot à peinture verte"] = {
301894,
},
["État de projection"] = {
301904,
302327,
},
["Teleport to Capper Boss"] = {
301905,
},
["[DNT] Loot Cooldown"] = {
301906,
},
["Cosmetic Fire (Structure)"] = {
301908,
},
["Provocation d’Azshara 03"] = {
301909,
},
["Provocation d’Azshara 04"] = {
301910,
},
["Déjà terminée"] = {
301926,
},
["Accepter « Le laboratoire de Mardivas »"] = {
301927,
},
["Invocation d’Okani"] = {
301934,
302607,
},
["Prêt à trinquer"] = {
301939,
},
["Lien de Manapouf : Stratholme"] = {
301941,
},
["Déjà verrouillé"] = {
301942,
},
["[DNT] Honey Smash"] = {
301943,
},
["Trinquer à la résistance"] = {
301945,
},
["Tempête de feu crépusculaire"] = {
301950,
301954,
301961,
302055,
302090,
302099,
302105,
},
["Cosmetic - BarPatronStand and Drink Breakable (Gnome Mug)"] = {
301953,
},
["[DNT] Credit - Eastern Marker Examined"] = {
301955,
},
["[DNT] Credit - Western Marker Examined"] = {
301956,
},
["[DNT] Credit - Southern Marker Examined"] = {
301957,
},
["[DNT] Credit - Accord Formed"] = {
301958,
},
["Jouer la scène de transition d’Azshara"] = {
301959,
},
["Cosmetic - SitChairLow and Drink Breakable (Gnome Mug)"] = {
301960,
},
["[DNT] Conversation - Amathet RP"] = {
301962,
},
["[DNT] Conversation - Aqir RP"] = {
301964,
},
["[DNT] Conversation - N'Zoth RP"] = {
301965,
},
["[DNT] Conversation - Accord RP"] = {
301966,
},
["[DNT] Credit - Threat Complete"] = {
301970,
},
["[DNT] Launch Amathet Threat"] = {
301971,
},
["Invocation d’un gardien"] = {
301974,
301976,
302619,
302640,
307988,
307989,
307990,
307992,
307994,
307996,
307998,
317522,
318879,
1287927,
1287940,
},
["Invocation d’Oculeth"] = {
301978,
301983,
},
["Téléportation vers la chambre du Cœur"] = {
301979,
315926,
},
["Abandon de quête : Ils ont fait leur choix"] = {
301980,
},
["Potion de clarté mentale"] = {
301981,
},
["Poche remplie d’eau"] = {
301984,
301987,
301988,
},
["Crache-vase répugnant"] = {
301985,
},
["Repoussement de flaque de Salcrass"] = {
301989,
},
["Ziggy"] = {
301992,
},
["Démon des cryptes"] = {
301996,
},
["Nettoyage de la Pierre-des-Marées"] = {
302002,
},
["Hurleuse"] = {
302003,
},
["Cuir des tourbières"] = {
302007,
302010,
302011,
},
["Technique de dépeçage : cuir des tourbières (rang 1)"] = {
302008,
},
["Technique de dépeçage : cuir des tourbières (rang 2)"] = {
302012,
},
["Technique de dépeçage : cuir des tourbières (rang 3)"] = {
302013,
},
["Écaille rocheuse"] = {
302014,
302015,
302016,
},
["Tentative de reconstruction"] = {
302017,
302018,
},
["Démantelé"] = {
302019,
313781,
},
["Parler à Janius"] = {
302020,
},
["BOUM-TASTIQUE 3000"] = {
302021,
},
["Fusée de Norbis"] = {
302022,
302147,
},
["Néri à côté de l’épave"] = {
302024,
},
["Submergé par les murmures"] = {
302026,
},
["Faveur de la reine"] = {
302029,
},
["Dégoût de la reine"] = {
302030,
304757,
304758,
304759,
304760,
304761,
304762,
304763,
304764,
304766,
304768,
304770,
304771,
},
["Crachat de pièce"] = {
302038,
302039,
},
["Indépendant (correct)"] = {
302041,
},
["En formation (correct)"] = {
302042,
},
["Peine ajournée (correct)"] = {
302043,
},
["Obéissez ou souffrez (correct)"] = {
302044,
},
["Répétition de la performance (correct)"] = {
302045,
},
["Échodivision"] = {
302046,
302051,
302085,
},
["Mécontentement de la reine"] = {
302047,
},
["Bave sang-ténèbre"] = {
302048,
},
["[DNT] Ping - \"To Ramkahen\" Started"] = {
302050,
},
["Vérification de haut fait : Cour de la reine"] = {
302054,
},
["Lancer CTR : Magni, Irion"] = {
302057,
302058,
},
["Volée d’éclairs crépitants"] = {
302060,
302088,
302103,
302125,
302128,
},
["Prime du combattant notoire"] = {
302061,
302062,
302063,
302064,
302065,
},
["Prime du prétendant notoire"] = {
302066,
302067,
302068,
302069,
302070,
},
["Prime du duelliste notoire"] = {
302071,
302072,
302073,
302074,
302075,
},
["Prime du rival notoire"] = {
302076,
302077,
302078,
302079,
302080,
},
["Prime de l’élite notoire"] = {
302081,
},
["Canalisation de ligne tellurique"] = {
302084,
302091,
302095,
},
["Ping: Run to Oglethorpe"] = {
302086,
},
["Ping: Explode"] = {
302092,
},
["Ping: Guardian"] = {
302093,
},
["Ping: Battle Pet"] = {
302094,
},
["Wandering Phantasm Cosmetic"] = {
302097,
},
["Paladin Spawn Cosmetic"] = {
302101,
},
["Baie de varech de Néri"] = {
302108,
},
["[DNT] Teleport"] = {
302109,
302113,
302114,
302899,
304807,
311095,
311598,
314190,
314216,
314632,
314645,
314670,
318317,
319583,
319614,
320150,
321238,
321474,
326225,
329983,
335331,
339548,
339762,
342209,
347261,
347271,
351476,
352497,
353526,
353607,
353610,
353662,
358839,
359404,
359405,
359406,
360057,
360276,
360306,
360307,
365582,
366210,
372609,
376189,
376277,
385463,
404622,
406972,
406997,
422412,
425834,
430100,
430107,
430136,
430515,
431746,
433558,
433976,
438352,
441512,
457309,
466098,
466122,
466129,
466134,
466140,
466161,
467226,
468218,
469739,
469741,
469885,
469887,
470798,
470860,
471189,
472066,
473787,
1225740,
1225811,
1226497,
1227094,
1227433,
1227795,
1227911,
1238221,
1239272,
1239408,
1239464,
1239466,
1239467,
1239468,
1239469,
1239470,
1239471,
1239472,
1239529,
1239858,
1239943,
1239945,
1239946,
1239951,
1239959,
1240057,
1240372,
1240861,
1240866,
1243957,
1246474,
1247373,
1250422,
1257710,
1258119,
1259271,
1260727,
1262039,
1265365,
1265368,
1265791,
1266224,
1269327,
1270578,
1270725,
1271531,
1271532,
1271533,
1272461,
1272466,
1273130,
1273149,
1278024,
1278031,
1278032,
1279625,
1281347,
1285817,
1286096,
1286153,
1286179,
1286261,
1286410,
1286419,
1286547,
1286588,
1286999,
1287054,
1287303,
1287345,
1289907,
1293600,
1294893,
1294907,
1294918,
1295255,
1318852,
1319068,
1319275,
},
["Sous l’unité d’oppression aérienne CT-8"] = {
302111,
},
["Crocs du Vide"] = {
302112,
},
["Music Choice: TBD"] = {
302115,
302116,
302118,
302120,
302122,
},
["Charge du vieux Grande-Défense"] = {
302117,
302121,
302124,
302126,
},
["Sélection musicale : liste de lecture complète"] = {
302123,
},
["Vinyle : Gnomeregan éternelle"] = {
302127,
},
["Blackmane Cosmetic State"] = {
302129,
},
["Cosmetic - Tideskorn Squid Head"] = {
302130,
},
["Piège fermé"] = {
302132,
},
["Vinyle : Idée lumineuse de Mimiron"] = {
302133,
},
["Vinyle : Bataille de Gnomeregan"] = {
302134,
},
["Vinyle : Profondeurs d’Ulduar"] = {
302136,
},
["Vinyle : Triomphe de Gnomeregan"] = {
302137,
},
["Piège ouvert"] = {
302138,
302142,
302151,
302152,
},
["Inutilisé"] = {
302140,
317988,
},
["Aile-du-Vide non corrompue"] = {
302143,
},
["Blackmane Supercharged Cosmetic State"] = {
302149,
},
["Carte au trésor perdu de Zem’lan"] = {
302150,
302933,
},
["Épuisement"] = {
302155,
302156,
302523,
361986,
390435,
395263,
414353,
422388,
423695,
424981,
429069,
430131,
441609,
1216104,
1232432,
1244215,
1245045,
1252939,
1307662,
1310320,
},
["Escargots en folie !"] = {
302163,
302168,
302174,
},
["Nacelle d’esclavage de Néri"] = {
302164,
},
["Effluence arcanique déchaînée"] = {
302171,
302176,
302177,
},
["[DNT] Halls of Origination Image"] = {
302172,
},
["Bave étrange"] = {
302179,
302180,
302215,
},
["Bombe de ferraille"] = {
302183,
302195,
302199,
1286942,
},
["[DNT] Mogu'shan Vaults Image"] = {
302184,
},
["Compendium bien-né des flots tourbillonnants"] = {
302187,
},
["Compendium bien-né du rempart mystique"] = {
302190,
},
["Chaos proximal"] = {
302191,
302193,
302203,
302207,
},
["Insertion des abats"] = {
302194,
},
["Cosmetic - Dance Aura"] = {
302212,
},
["Coque énergisée"] = {
302213,
},
["Daphné Funkafon : jouer de la musique"] = {
302214,
},
["Piloter le bombardier OOX/MG"] = {
302217,
},
["OOX-Bomber/MG - Player (Reverse Cast)"] = {
302218,
},
["Summon Norbit Spell U.I."] = {
302220,
},
["Racines de sape"] = {
302224,
302226,
302251,
339936,
339937,
339938,
},
["Invocation de la première arcaniste Thalyssra"] = {
302228,
},
["Renvoi de Thalyssra"] = {
302229,
},
["PTR ONLY Template Character War Campaign fixup [DNT]"] = {
302231,
},
["Annuler : rayon de la corde"] = {
302233,
},
["Explosion muqueuse"] = {
302237,
302240,
302244,
302248,
302249,
},
["Enquête sur les rumeurs"] = {
302238,
302239,
},
["Trouver la clé"] = {
302245,
302246,
},
["À la poursuite de la veine du monde"] = {
302247,
},
["Faille de folie"] = {
302255,
},
["Solesa Naksu [DNT] Name"] = {
302257,
},
["Bouclier de mécacycle récupéré"] = {
302258,
},
["Serviteurs déchus : élémentaire de l’Oubli"] = {
302259,
},
["Savoir de l’arpenteur de vision"] = {
302260,
},
["Savoir de l’arpenteur de vision : souvenirs purifiés +10%"] = {
302261,
},
["Poche de Néri"] = {
302264,
},
["Poche de Poën"] = {
302265,
},
["Cœur de champion"] = {
302273,
},
["Décharge fulminante"] = {
302274,
},
["Image instable"] = {
302280,
},
["Trait scindé"] = {
302282,
},
["Fureur de la reine"] = {
302284,
440188,
},
["Brisépine"] = {
302288,
},
["Drain mental"] = {
302289,
302294,
302304,
},
["Usha Eyegouge Conversation"] = {
302290,
},
["Unité de réparation à nanobots"] = {
302291,
},
["Norbis : alerte de sortie de zone"] = {
302292,
},
["Pince tranchante"] = {
302295,
388745,
464825,
},
["Grumbol Grimhammer Conversation"] = {
302296,
},
["Cosmetic - SitGround and Drink Breakable (Gnome Mug)"] = {
302298,
},
["Progression 20% - Sortie de Norbis"] = {
302306,
},
["Appareil de guidage à distance"] = {
302307,
302308,
302311,
302312,
},
["Kill Credit: Kalecgos Met"] = {
302313,
},
["Recevoir l’équipement de guerrier"] = {
302316,
},
["[UNUSED]Controlling"] = {
302320,
},
["[UNUSED]Enter Mine-Bot Vehicle [DNT]"] = {
302321,
},
["[UNUSED]Remove Mine"] = {
302328,
},
["The Restless Cabal [DNT]"] = {
302334,
},
["Éclat du Crépuscule"] = {
302336,
},
["Moving Mine-Bot 5000 Knockback Effect [DNT]"] = {
302345,
},
["Boîte de vitesses ultra-perfectionnée"] = {
302348,
},
["Carapace des profondeurs"] = {
302350,
302568,
},
["[UNUSED]Tampering Deterrent Field"] = {
302351,
302355,
},
["Pedal to the Metal VO Dummy"] = {
302353,
},
["Burnout VO Dummy"] = {
302354,
302600,
},
["Poissons perfides"] = {
302358,
},
["Acrobaties au fond de l’eau"] = {
302359,
},
["Navigation inter-océans"] = {
302360,
},
["Serre-tempête d’albâtre"] = {
302361,
},
["Aile-tonnerre d’albâtre"] = {
302362,
},
["Bobine du Crépuscule"] = {
302364,
302368,
},
["Gueule du Vide"] = {
302365,
302366,
1235531,
1237929,
1238128,
},
["Vérificateur de rares"] = {
302370,
},
["Focalisation d’anima de vie"] = {
302372,
308598,
343803,
343804,
343805,
343806,
343807,
343808,
343809,
343810,
343811,
343812,
343813,
343814,
343815,
},
["Purifié par la folie"] = {
302373,
},
["Lettre pillée"] = {
302376,
},
["Réserve de marchand"] = {
302380,
},
["Instincts élémentaires"] = {
302381,
},
["Dégâts aux aberrations"] = {
302382,
},
["Coureur des fonds marins"] = {
302383,
},
["Résurrection améliorée"] = {
302385,
305670,
},
["Figurine d’Azeroth : Izira Ligécrou"] = {
302389,
302506,
},
["Socle pour figurine d’Azeroth"] = {
302391,
},
["Figurine d’Azeroth : recherche de combat"] = {
302392,
},
["Figurine d’Azeroth : début du combat"] = {
302393,
},
["Écoulement du Vide"] = {
302394,
302395,
},
["Cosmetic - ChannelCastOmni Breakable (Priest - Void)"] = {
302397,
},
["Cosmetic - ChannelCastOmni Breakable (Druid - Nature)"] = {
302400,
},
["Explosion de figurine d’Azeroth"] = {
302401,
303143,
},
["Cosmetic - Using Wrench Breakable"] = {
302403,
},
["Figurine d’Azeroth : Bondo Grosbloc"] = {
302404,
302511,
303058,
},
["Figurine d’Azeroth : robot-visseur"] = {
302405,
},
["Vision aveugle"] = {
302406,
328141,
328230,
},
["Figurine d’Azeroth : Troggeur"] = {
302407,
302551,
303035,
},
["Socle de présentation pour figurine d’Azeroth : Mécagone"] = {
302408,
302445,
},
["Tenue de Troggeur (figurine)"] = {
302409,
},
["Image des Arcanes"] = {
302410,
},
["Image du Vide"] = {
302411,
},
["Image aqueuse"] = {
302412,
},
["Contrôleur d’énergie"] = {
302413,
312019,
312498,
381759,
382827,
385423,
390784,
391094,
401897,
439749,
443357,
464555,
},
["Socle de présentation utilisé pour figurine d’Azeroth"] = {
302414,
},
["Téléportation : Palais Éternel"] = {
302415,
},
["Figurine d’Azeroth : Suprétincelle"] = {
302416,
302557,
303054,
},
["Décret de la reine : Imbattable"] = {
302417,
302418,
},
["Vue du Vide"] = {
302419,
1220978,
1221016,
1231432,
1233380,
},
["Décret de la reine : Cachez-vous"] = {
302420,
302421,
},
["Figurine d’Azeroth : Gazleu"] = {
302422,
302518,
303053,
},
["Figurine d’Azeroth : CT-8"] = {
302423,
302559,
303057,
},
["Figurine d’Azeroth : roi Mécagone"] = {
302424,
302572,
303055,
},
["Figurine d’Azeroth : Erazmin"] = {
302425,
302519,
303056,
},
["Figurine d’Azeroth : Kolmatt Baragarde"] = {
302426,
302574,
303060,
},
["Canon du chasseur-tueur (figurine)"] = {
302427,
},
["Peut soigner Corne-d’Ébène"] = {
302430,
},
["Niveau de puissance"] = {
302432,
302433,
302434,
302435,
302436,
302437,
302438,
302439,
302440,
302441,
302442,
302443,
302573,
},
["Figurine d’Azeroth : Clétoile"] = {
302444,
302582,
303062,
},
["Chemin de glace"] = {
302452,
302453,
302522,
},
["Fragment de givre corrompu"] = {
302454,
},
["Fragment de flamme corrompu"] = {
302456,
},
["[DNT] Summon Eye Spy Whisper"] = {
302458,
},
["Jambes de nageur"] = {
302459,
},
["[DNT] Pheromone Trail"] = {
302462,
},
["Figurine d’Azeroth - Mort instantanée"] = {
302464,
},
["Navigation intra-océan"] = {
302467,
},
["Lacération fantôme"] = {
302474,
},
["Morsure ignoble"] = {
302475,
388962,
},
["Scanner quasi-multifonction"] = {
302476,
302485,
305256,
},
["Invocation de civil"] = {
302479,
},
["Kill Credit: Scrying Stone used"] = {
302481,
},
["Activate Ward - CustomSpell01"] = {
302482,
},
["Activate Ward - CustomSpell02"] = {
302484,
},
["Invocation d’une main"] = {
302486,
},
["Invocation d’une bombe"] = {
302488,
},
["Répit arcanique"] = {
302490,
},
["Apparitions de Thalyssra"] = {
302492,
},
["Décharge du Vide"] = {
302494,
423324,
423327,
442162,
442163,
442164,
1268670,
},
["Daphné Funkafon : casque de DJ"] = {
302495,
},
["Reliquaire aqueux"] = {
302496,
304540,
304541,
304542,
304543,
304544,
304545,
304609,
304615,
304616,
304651,
304652,
304653,
304654,
304655,
304656,
304657,
304658,
304659,
},
["Sang coagulé du vaincu"] = {
302498,
},
["Fureur du champ de bataille bourgeonnante"] = {
302499,
},
["Figurine d’Azeroth - Seconde chance"] = {
302501,
},
["Environnementaliste benthique"] = {
302502,
},
["Figurine d’Azeroth : Naeno Mégavroum"] = {
302505,
302576,
303059,
},
["Piqûre finale"] = {
302507,
305996,
441485,
441489,
443487,
443491,
450697,
450700,
},
["Trogg Defeated Conversation"] = {
302510,
},
["Orbe sombre"] = {
302512,
302517,
302521,
302524,
302592,
302594,
426825,
426826,
426860,
426865,
426873,
450854,
450855,
450856,
450858,
450859,
450860,
},
["Gunker Defeated Conversation"] = {
302514,
},
["Corps exposé"] = {
302515,
},
["Junker Gang Defeated Conversation"] = {
302516,
},
["HK enroute to the Heaps Conversation"] = {
302520,
},
["CT en route pour la casse de Bondo"] = {
302526,
},
["CT en route pour la tanière des Ronge-Os"] = {
302527,
},
["Largage de la bombe déterrée"] = {
302528,
},
["Lesté"] = {
302529,
304547,
304586,
},
["CT en route pour le dépôt Tolawatt"] = {
302532,
},
["Bombe déterrée"] = {
302533,
},
["Animation de la vase"] = {
302535,
302649,
312787,
},
["Marées déchaînées"] = {
302538,
302539,
302542,
},
["Barrière scintillante"] = {
302543,
},
["Les personnages-joueurs entrent dans la casse de Bondo"] = {
302544,
},
["Javelin of Suramar (DNT)"] = {
302545,
302548,
},
["Sol marin fissuré"] = {
302546,
},
["Intro zone JdR"] = {
302549,
},
["Flots déferlants"] = {
302550,
302579,
302580,
306146,
},
["Poussière sédative"] = {
302552,
},
["Les personnages-joueurs entrent dans la tanière des Ronge-Os"] = {
302553,
},
["Le roi trogg hurle sur les personnages-joueurs"] = {
302554,
},
["Avertissement de CT"] = {
302556,
},
["Fae Boss 01 - Visibility and Conversation"] = {
302566,
},
["Play Scene - Seeing the Army"] = {
302567,
},
["Naga Channel"] = {
302569,
},
["Suivi de figurine d’Azeroth : Chaco"] = {
302575,
},
["Mue de crabe"] = {
302578,
},
["Les personnages-joueurs entrent dans la Pile"] = {
302581,
},
["Figurine d’Azeroth : Explosotron"] = {
302584,
302586,
303061,
},
["[DNT] Teleport - Mogu'shan Palace"] = {
302590,
},
["Heurt du Vide"] = {
302593,
303963,
304635,
313897,
316088,
316383,
1234020,
1269079,
1269081,
},
["Sortie du véhicule"] = {
302598,
},
["Robustesse du front"] = {
302599,
},
["Main de Neptulon"] = {
302602,
},
["Play Scene - Meeting Azshara"] = {
302609,
304957,
},
["test knockback"] = {
302613,
},
["Baie de varech de Néri, courte"] = {
302615,
},
["Flèche de figurine d’Azeroth"] = {
302616,
},
["Shared Aura"] = {
302625,
302627,
302628,
302629,
302630,
302631,
302632,
},
["Néri - ambiance 01"] = {
302626,
},
["Néri - ambiance 08"] = {
302634,
},
["Vésicule remplie d’eau"] = {
302635,
},
["Lieutenant centaure naga présent"] = {
302638,
},
["Poen Pocket Trigger"] = {
302641,
},
["Don des marées"] = {
302642,
},
["Socle de présentation pour figurine d’Azeroth : Nazjatar"] = {
302643,
302644,
},
["Corruption kypari"] = {
302647,
302741,
},
["Figurine d’Azeroth : X- dame Silazsi"] = {
302652,
},
["Figurine d’Azeroth : X- Turg"] = {
302653,
},
["Finished Ralia's Ritual Aura (DNT)"] = {
302654,
},
["Figurine d’Azeroth : X- Ulmath"] = {
302655,
},
["Cosmetic Unlock"] = {
302658,
},
["Neri POI Gate"] = {
302660,
},
["Craquépine de Néri"] = {
302661,
},
["Vim POI Gate"] = {
302663,
},
["Vim POI Tidestone"] = {
302665,
},
["Goémon de Néri, longue"] = {
302666,
},
["Goémon de Néri, courte"] = {
302667,
},
["Mordragon de Néri"] = {
302672,
},
["[DNT] Statue Visual"] = {
302673,
306901,
},
["Hydraxis"] = {
302675,
},
["Neri POI Zin-Azshari"] = {
302679,
},
["Summon Wind (DNT)"] = {
302683,
},
["Néri - Briser des œufs"] = {
302684,
},
["Anti-Gravity Pack[DNT]"] = {
302685,
},
["Attendre"] = {
302686,
333028,
1290160,
},
["Poen POI Nar'anan"] = {
302688,
},
["Négociation du Vide"] = {
302696,
302702,
302960,
303104,
},
["[DNT] Puzzle Solved"] = {
302705,
},
["Néri - ambiance 02"] = {
302715,
},
["Néri - ambiance 03"] = {
302716,
},
["Néri - ambiance 04"] = {
302717,
},
["Néri - ambiance 05"] = {
302719,
},
["Néri - ambiance 06"] = {
302720,
},
["Aura du Soleil"] = {
302721,
317445,
},
["Trophée du gueulethon de la fête des Brasseurs"] = {
302723,
302750,
362988,
},
["[DNT] Summon Collision"] = {
302725,
},
["Retour auprès d’Hydraxis"] = {
302726,
},
["Néri - ambiance 07"] = {
302727,
},
["Néri - ambiance 09"] = {
302728,
},
["Néri - ambiance 10"] = {
302729,
},
["Champion du gueulethon de la fête des Brasseurs"] = {
302730,
},
["Poën - ambiance 01"] = {
302737,
},
["Poën - ambiance 02"] = {
302738,
},
["Poën - ambiance 03"] = {
302739,
},
["Poën - ambiance 04"] = {
302740,
},
["Poën - ambiance 05"] = {
302742,
},
["Poën - ambiance 06"] = {
302743,
},
["Poën - ambiance 07"] = {
302744,
},
["Poën - ambiance 08"] = {
302745,
},
["Poën - ambiance 09"] = {
302746,
},
["Poën - ambiance 10"] = {
302747,
},
["Explosion d’araignée à cervomoteur"] = {
302748,
},
["Viande d’anguille de Poën"] = {
302749,
},
["Carapaces de Poën"] = {
302751,
},
["Eau de Poën"] = {
302752,
},
["Collier de Poën"] = {
302753,
},
["Œufs de raie de Poën"] = {
302754,
},
["Viande de raie de Poën"] = {
302755,
},
["Aura - Ground/Swim Interrupt"] = {
302756,
},
["Parchemins de Poën"] = {
302757,
},
["Gloire du gueulethon de la fête des Brasseurs"] = {
302758,
302759,
304930,
},
["Derrière la protection"] = {
302761,
302762,
},
["Mâchouille de léviathan"] = {
302763,
302773,
},
["Anti-Gravity Backpack Ride [DNT]"] = {
302764,
},
["Anti-Gravity Backpack - Reverse Cast Ride [DNT]"] = {
302765,
},
["Transporte une bestiole sans défense"] = {
302766,
302787,
},
["Modification de la durée d’Isolez-vous"] = {
302767,
},
["Morsure chargée"] = {
302768,
302772,
447921,
},
["Défier la gravité"] = {
302771,
1239219,
},
["Algues lumineuses"] = {
302775,
302776,
},
["[UNUSED]Remove Mine Success Visual [DNT]"] = {
302777,
},
["Vague ondulante surpuissante"] = {
302779,
},
["Modification de durée de En formation"] = {
302781,
},
["Modification de durée de Peine ajournée"] = {
302782,
},
["Modification de la durée d’Obéissez ou souffrez"] = {
302783,
},
["Modification de la durée de Répétition de la performance"] = {
302784,
},
["[DNT] Long Walk"] = {
302786,
302788,
302789,
},
["Bave conductrice"] = {
302792,
302798,
},
["Raie pélagique spectrale rapide"] = {
302794,
},
["Magnétonef spectrale rapide"] = {
302795,
},
["Griffon spectral rapide cuirassé"] = {
302796,
},
["Pterreurdactyle spectral rapide"] = {
302797,
},
["Gossip Cooldown [DNT]"] = {
302801,
},
["[DNT] Bee On Wall"] = {
302802,
},
["Lâche la bestiole sans défense"] = {
302803,
},
["[DNT] Bee On Wall 02"] = {
302804,
},
["[DNT] Bee On Wall 03"] = {
302805,
},
["Hozen de l’évènement vaincu"] = {
302806,
},
["Éclats d’azérite"] = {
302816,
302819,
},
["8.2 Junkyard Dungeon - Sludge Boss - Achievement Critter - 01 Cosmetics"] = {
302817,
},
["Ambiance de Vim 01"] = {
302821,
},
["Ambiance de Vim 02"] = {
302822,
},
["Ambiance de Vim 03"] = {
302823,
},
["Ambiance de Vim 04"] = {
302824,
},
["Ambiance de Vim 05"] = {
302825,
},
["Ambiance de Vim 06"] = {
302826,
},
["Ambiance de Vim 07"] = {
302827,
},
["Ambiance de Vim 08"] = {
302828,
},
["Ambiance de Vim 09"] = {
302829,
},
["Ambiance de Vim 10"] = {
302830,
},
["Quête de Vim - explosion"] = {
302831,
},
["Quête de Vim - chahut"] = {
302832,
},
["Quête de Vim - hydre"] = {
302833,
},
["Quête de Vim - révélation"] = {
302834,
},
["[DNT] Fade Out + Trigger Teleport"] = {
302838,
},
["[DNT] Fade Out"] = {
302839,
312216,
312220,
314007,
388775,
431768,
},
["Mille piqûres douloureuses"] = {
302842,
},
["Sphère holovisuelle"] = {
302845,
},
["Générer de la menace"] = {
302846,
},
["Digestion bio-électrique"] = {
302852,
302857,
302862,
304835,
},
["Taoshi est proche"] = {
302854,
},
["Reine Azshara"] = {
302860,
304752,
304753,
304754,
304755,
304756,
},
["First Pedestal Ping (DNT)"] = {
302871,
},
["Second Pedestal Ping (DNT)"] = {
302872,
},
["Third Pedestal Ping (DNT)"] = {
302873,
},
["Fourth Pedestal Ping (DNT)"] = {
302874,
},
["Ralia Ping (DNT)"] = {
302875,
},
["Validation de l’achèvement de la rencontre"] = {
302876,
},
["Aura initiale"] = {
302877,
},
["Bouclier inexhaustible"] = {
302878,
302879,
302898,
},
["Téléportation : étage J"] = {
302881,
},
["Technique de dépeçage : écaille rocheuse (rang 1)"] = {
302886,
},
["Technique de dépeçage : écaille rocheuse (rang 2)"] = {
302887,
},
["Technique de dépeçage : écaille rocheuse (rang 3)"] = {
302888,
},
["[DNT] Trigger Wall Spears"] = {
302889,
},
["Captation d’essence"] = {
302890,
1255417,
},
["Figurine d’Azeroth : Sapphronetta"] = {
302891,
302894,
303063,
303144,
303145,
},
["Ennuyeux"] = {
302893,
326756,
},
["Ennuyé"] = {
302895,
326761,
338796,
},
["Enregistrement d’énergisation"] = {
302897,
},
["[DNT] Summon Bee"] = {
302901,
1271106,
1271336,
1275660,
},
["[DNT] Trigger Fade + Execute Teleport Delay"] = {
302902,
},
["[DNT] Arrival Ping"] = {
302903,
},
["Fleur attirante"] = {
302906,
},
["Rune de Vantus : reine Azshara"] = {
302913,
302914,
},
["Changement de réalité"] = {
302916,
302952,
302953,
302957,
302961,
302962,
302984,
302985,
},
["Invocation de zoatroïde"] = {
302918,
},
["Piège à lances"] = {
302919,
303743,
303744,
1249670,
1253933,
1278795,
1293592,
1295880,
1295881,
},
["Dame Priscilla Corsandre"] = {
302920,
},
["Siphon"] = {
302921,
324003,
326159,
},
["Surcharge d’azérite"] = {
302922,
},
["[DNT] Zoratroid Death"] = {
302925,
},
["Stand Alone Mythic Area Trigger"] = {
302934,
},
["Face d’œuf"] = {
302935,
},
["Form Ranks Mythic Area Trigger"] = {
302938,
},
["Piétinement pénétrant"] = {
302939,
},
["Repeat Performance Mythic Area Trigger"] = {
302941,
},
["Deferred Sentence Mythic Area Trigger"] = {
302942,
},
["Piéger la proie"] = {
302943,
398782,
},
["Obey or Suffer Mythic Area Trigger"] = {
302944,
},
["DES ABEILLES ?!"] = {
302945,
},
["Vengeance des morts"] = {
302946,
},
["Téléchargement : plans de ressources"] = {
302947,
},
["Heurt conducteur"] = {
302948,
},
["Sort de placement de décret"] = {
302959,
},
["Arrivée d’Azshara"] = {
302974,
},
["Charged Cog Visual"] = {
302975,
},
["Ascension de Corsandre"] = {
302976,
},
["Créer le butin"] = {
302978,
},
["Taillade spirituelle"] = {
302979,
},
["Toute-puissance du prodige"] = {
302986,
302988,
302995,
303017,
303018,
},
["Régénération instable"] = {
302987,
},
["Endless Tincture of Renewed Combat (DNT)"] = {
302996,
},
["Siren's Alchemist Stone (DNT)"] = {
302997,
},
["Figurine articulée de Sapphronetta Flivvers"] = {
303000,
},
["Effet à déclenchement"] = {
303001,
},
["Sous-couche irradiée"] = {
303003,
},
["Brewfest - Alliance - Tapping Of The Keg - Event Starting - SOUND"] = {
303004,
},
["Cœur des Arcanes"] = {
303006,
303209,
303210,
303211,
},
["Fidèle jusqu’au bout"] = {
303007,
303250,
303365,
},
["Flots ondulants"] = {
303008,
303388,
303389,
303390,
303438,
},
["Brewfest - Alliance -InvasionEvent - EventStart - SOUND"] = {
303010,
},
["Brewfest - Alliance - InvasionEvent - EventEnd - SOUND"] = {
303013,
},
["Brewfest - Alliance - Tapping Of The Keg - CountDown Cheers - SOUND"] = {
303014,
},
["Brewfest - Alliance - Tapping Of The Keg - Final Cheer - SOUND"] = {
303015,
},
["Monture aquatique de Nazjatar"] = {
303016,
},
["[DNT] Teleport: Thundetotem"] = {
303019,
},
["Corail d’eau froide en bourgeon"] = {
303020,
},
["Pulvérobot 0D"] = {
303023,
},
["Proclamation d’édit"] = {
303028,
},
["Placeholder [DNT]"] = {
303029,
303030,
303031,
303032,
},
["Édits des Infidèles"] = {
303036,
},
["Edict of the Myrmidon - Controller (DNT)"] = {
303040,
},
["Édit du myrmidon"] = {
303041,
},
["Edict of the Sea Witch - Controller (DNT)"] = {
303042,
},
["Abaissement de la barrière protectrice"] = {
303043,
305186,
},
["Édit de la sorcière des mers"] = {
303044,
},
["Retour sous protection"] = {
303047,
},
["Figurine d’Azeorth : Izira Ligécrou"] = {
303052,
},
["Summon Cole (DNT)"] = {
303064,
},
["Summon Cole - Combat Training (DNT)"] = {
303065,
306397,
},
["Roped (DNT)"] = {
303067,
},
["Summon Rupert - Combat Training (DNT)"] = {
303068,
},
["Brewfest - Horde - Tapping Of The Keg - Event Starting - SOUND"] = {
303069,
},
["Brewfest - Horde - Tapping Of The Keg - Final Cheer - SOUND"] = {
303070,
},
["Brewfest - Horde - Tapping Of The Keg - CountDown Cheers - SOUND"] = {
303071,
},
["Brewfest - Horde - InvasionEvent - EventEnd - SOUND"] = {
303072,
},
["Brewfest - Horde -InvasionEvent - EventStart - SOUND"] = {
303073,
},
["Multiplier Dummy Aura (DNT)"] = {
303074,
},
["Orbe crépitant"] = {
303077,
303082,
303085,
},
["Crackling Orb Cosmetics"] = {
303079,
},
["Jump Behind (DNT)"] = {
303081,
303110,
312755,
312757,
},
["Cole Aura - Phase 1 (DNT)"] = {
303083,
},
["Donner des cellules énergétiques (1) - plateforme de lancement 1"] = {
303086,
},
["Donner des cellules énergétiques (1) - plateforme de lancement 2"] = {
303087,
},
["Donner des cellules énergétiques (1) - plateforme de lancement 3"] = {
303088,
},
["Donner des cellules énergétiques (1) - plateforme de lancement 4"] = {
303090,
},
["Donner des cellules énergétiques (1) - plateforme de lancement 5"] = {
303091,
},
["Donner des cellules énergétiques (1) - plateforme de lancement 6"] = {
303092,
},
["Donner des cellules énergétiques (1) - plateforme de lancement 7"] = {
303093,
},
["Bond statique"] = {
303095,
303096,
},
["Rayon de redimensionnement"] = {
303097,
},
["Azeroth Mini - Response Combat Ping"] = {
303098,
},
["jkwon speel t1a"] = {
303099,
},
["jktes2a jkwon"] = {
303100,
},
["jkwon test3aa"] = {
303101,
},
["jkwontest4aa"] = {
303102,
},
["ERREUR"] = {
303103,
303105,
303178,
303181,
},
["jkwon test 5a"] = {
303106,
},
["Figurine d’Azeroth : Annuler la flèche"] = {
303107,
},
["Cole Aura - Phase 2 (DNT)"] = {
303108,
},
["Étaler les pièces détachées"] = {
303112,
},
["Cole Aura - Phase 3 (DNT)"] = {
303116,
},
["Combat Training Complete (DNT)"] = {
303120,
317091,
},
["Rope Training Complete (DNT)"] = {
303122,
},
["Courant purificateur"] = {
303125,
},
["Bloc d’alimentation"] = {
303128,
},
["Jouer la scène - Bateau à la cascade"] = {
303129,
},
["Figurine d’Azeroth - Personnage-joueur en combat - Défaite"] = {
303130,
},
["Figurine d’Azeroth - Personnage-joueur en combat - Votre tour"] = {
303131,
},
["Explosion de poisson-globe"] = {
303133,
305313,
305314,
305315,
305331,
355423,
},
["Chasseur de cauchemars"] = {
303134,
305180,
},
["Figurine d’Azeroth - Personnage-joueur en combat - Combat terminé"] = {
303136,
},
["Resource Proc Spell (DNT)"] = {
303137,
},
["Play Scene Meet Other Faction (Alliance)"] = {
303138,
},
["Azeroth Mini - Battle You - AOE SPECIAL Attack"] = {
303139,
},
["Azeroth Mini - Battle You - BEGIN - SPECIAL Attack"] = {
303140,
},
["Suppression aérienne"] = {
303151,
},
["Spécialité de Gazleu"] = {
303153,
},
["Figurine d’Azeroth : transformation d’écureuil"] = {
303154,
},
["Mécacréateur"] = {
303155,
},
["Taillade profonde"] = {
303158,
398780,
},
["Figurine d’Azeroth : spécialité de Suprétincelle"] = {
303159,
},
["Bouclier de corail"] = {
303160,
},
["Figurine d’Azeroth : Pascal-R01"] = {
303163,
303169,
303170,
},
["Figurine d’Azeroth : écureuil"] = {
303164,
},
["Heurt des marées"] = {
303167,
398796,
455304,
},
["Figurine d’Azeroth : robot-bête"] = {
303171,
303172,
303173,
},
["Figurine d’Azeroth : nettoyage"] = {
303174,
},
["Lien électrique"] = {
303184,
303186,
304856,
305692,
305693,
},
["Bougie"] = {
303194,
420243,
420246,
420408,
426082,
426824,
428620,
428626,
431086,
431090,
431094,
431096,
431097,
431098,
431108,
431110,
431219,
431221,
431223,
431225,
431227,
431229,
431231,
431233,
},
["Rage abyssale"] = {
303197,
303198,
455307,
},
["Widget Aura"] = {
303208,
},
["Omnipotence"] = {
303212,
},
["FAIS TON TRUC !"] = {
303213,
},
["Ping Rupert (DNT)"] = {
303216,
},
["Esclavage spirituel"] = {
303217,
303219,
},
["Ordres de la reine"] = {
303225,
303244,
309808,
399071,
399073,
},
["Se focaliser sur Taoshi"] = {
303229,
},
["Incantation d’espérance"] = {
303230,
},
["Random Talk Trigger"] = {
303231,
},
["Actions de suppression d’errance"] = {
303235,
},
["Champ anti-intrus"] = {
303252,
303259,
303264,
},
["Fureur du seigneur-marées"] = {
303260,
399069,
},
["Flag Flight Point - Alliance"] = {
303261,
},
["Porte de la fantaisie"] = {
303262,
303270,
303273,
},
["Invocation : warg de mort"] = {
303263,
},
["Royaume de la fantaisie"] = {
303266,
},
["Flag Flight Point - Horde"] = {
303271,
},
["Vision de trépas"] = {
303277,
303431,
303455,
},
["Purge de boule de feu"] = {
303281,
},
["Téléportation vers le centre de la zone"] = {
303291,
},
["Flèches enduites de poison"] = {
303296,
},
["Gibier du chasseur"] = {
303298,
},
["Étreinte de l’océan"] = {
303301,
},
["Fureur de l’océan"] = {
303302,
303303,
303304,
303305,
},
["Sphère d’influence"] = {
303306,
},
["Annulation de champ anti-intrus"] = {
303307,
},
["Coupe de cheveux"] = {
303309,
303323,
303435,
},
["Sortie de la zone de la mission"] = {
303313,
},
["Mort instantanée pour sortie de zone de la mission"] = {
303314,
},
["Peinture du mécanotigre"] = {
303315,
},
["Résonance gênante"] = {
303316,
303318,
},
["Remise de souvenirs"] = {
303317,
304950,
304994,
304995,
307687,
},
["Décharge bioélectrique"] = {
303319,
},
["Transport de parchemins"] = {
303321,
},
["Fourreau de cérémonie ankoïen"] = {
303325,
},
["Pop !"] = {
303327,
449859,
449860,
449862,
471711,
1258150,
1258154,
1266340,
1298878,
},
["Déterminer le montant de la monnaie"] = {
303329,
303331,
303336,
303337,
303340,
303341,
303354,
303394,
303395,
},
["Ruche"] = {
303330,
},
["Fleur de mer éclatante"] = {
303334,
},
["8.2 Nazjatar - Week 1 - Horde - Eel Raid Boss - Spawn SOUND [DNT]"] = {
303335,
},
["[DNT] N'Zoth Whispers"] = {
303338,
303434,
304833,
},
["Élégance"] = {
303346,
338348,
373765,
},
["Aiguillons paralysants"] = {
303350,
305191,
},
["Fez"] = {
303352,
},
["Charge bioélectrique"] = {
303353,
303580,
303583,
303621,
},
["Trésor des mers"] = {
303355,
},
["Frénésie délirante"] = {
303356,
303584,
},
["Sifflet de maître de vol amélioré : Nazjatar"] = {
303357,
},
["Éclair venimeux"] = {
303358,
303558,
},
["[DNT] Aviana Wind  Missile"] = {
303359,
},
["[DNT] Aviana Wind Missile"] = {
303360,
},
["Lance convulsive"] = {
303361,
303560,
},
["Expérience des gardiens des Affranchis"] = {
303362,
},
["Tir d’épine"] = {
303364,
1266090,
},
["Éclaboussure électrifiée"] = {
303368,
303374,
303379,
303443,
303444,
303446,
},
["Salve d’éclairs toxiques"] = {
303373,
},
["Charge libérée"] = {
303376,
303385,
303387,
},
["Appel de gardien à crochets"] = {
303377,
},
["Téléportation vers le camp de la Confluence des marées"] = {
303383,
},
["8.2 Nazjatar - Week 1 - Horde - Eel Raid Boss - Despawn SOUND [DNT]"] = {
303393,
304863,
},
["Menace : Uldum"] = {
303402,
},
["Invocation d’élémentaire de givre"] = {
303405,
},
["Activate Power Meter - Stand"] = {
303407,
},
["Transport d’azérite brute"] = {
303408,
303423,
},
["Activate Power Meter - Hold"] = {
303410,
},
["Activate Power Meter - Decay"] = {
303411,
},
["Activate Power Meter - CustomSpell01"] = {
303413,
},
["Activate Power Meter - CustomSpell02"] = {
303414,
},
["Activate Power Meter - CustomSpell03"] = {
303415,
},
["Activate Power Meter - Open"] = {
303416,
},
["Activate Power Meter - Opened"] = {
303417,
},
["Activate Power Meter - Close"] = {
303418,
},
["Activate Power Meter - Closed"] = {
303419,
},
["Activate Power Meter - Birth"] = {
303420,
},
["Bret Test Item Create"] = {
303425,
},
["Expérience des gardiens ankoïens"] = {
303426,
},
["Lancer d’azérite brute"] = {
303427,
},
["Ritual Complete - Burst (DNT)"] = {
303429,
},
["Déminator 5000"] = {
303442,
},
["Invitation royale"] = {
303445,
},
["Make NPCs Neutral to Alliance ForceReact [DNT]"] = {
303452,
},
["Machinations titanesques"] = {
303457,
},
["Masque sans-visage du trompe-la-mort"] = {
303459,
313414,
313436,
314714,
},
["[DNT] Shared Health"] = {
303461,
303462,
1232682,
1232683,
1232687,
1282451,
1282452,
},
["S’équiper d’armes azéritiques"] = {
303464,
},
["Sagesse du vol"] = {
303466,
},
["Wekemara World Boss - Player Tester"] = {
303477,
303479,
},
["Sujétion de brute"] = {
303478,
303481,
},
["Foudre ciblée"] = {
303482,
303484,
303485,
303495,
},
["Sang de N’Zoth"] = {
303483,
307559,
},
["Water Lightning Visual"] = {
303486,
},
["Natation"] = {
303487,
333688,
403075,
},
["Explosion électrisante"] = {
303488,
303491,
303498,
390920,
390921,
397341,
},
["Rôtisseur de Cachal"] = {
303489,
303490,
303769,
303770,
303785,
},
["Apparition d’une mare de sang"] = {
303492,
},
["Water Channel Visual"] = {
303493,
303494,
},
["Démolition de rocher"] = {
303497,
1313573,
},
["Corail sanguinaire"] = {
303499,
303505,
303520,
444433,
444434,
444435,
444455,
},
["Exit Mine-Bot Vehicle [DNT]"] = {
303507,
},
["[DNT] Caverns of Time Portal Channel"] = {
303508,
},
["Portail vers les Grottes du temps"] = {
303510,
},
["Larry Testing 11508"] = {
303512,
},
["Kate's Dummy Spell [DNT]"] = {
303514,
},
["Désenchevêtrement"] = {
303515,
428913,
428974,
428977,
428979,
1266024,
},
["Vésicule sombre"] = {
303523,
303533,
},
["Super boost"] = {
303525,
},
["[DNT]Summon: Tier 1 Stalker"] = {
303527,
},
["[DNT] Stealth Gauntlet Clean Up"] = {
303528,
},
["Résidu visqueux"] = {
303529,
312332,
359779,
},
["Prouesse d’Azshara"] = {
303531,
303534,
},
["Marées rugissantes"] = {
303532,
303536,
},
["Perfection d’Azshara"] = {
303535,
},
["Ruse d’Azshara"] = {
303537,
},
["[DNT] Mount Acquisition Cover"] = {
303538,
},
["Cruauté d’Azshara"] = {
303539,
},
["Bernard-l’hermite étrangement sage"] = {
303541,
},
["Cri d’effroi"] = {
303543,
},
["Tracking Quest Complete - Weapon - Last Weapon"] = {
303544,
},
["Courants apaisants"] = {
303545,
303546,
378056,
},
["[DNT] Drone Hatch Scene"] = {
303547,
},
["[DNT] Honey Bee Hatch Scene"] = {
303548,
},
["[DNT] Queen Hatch Scene"] = {
303549,
},
["[DNT] Teleport + Fade In"] = {
303551,
},
["Monture serpent"] = {
303555,
},
["Manger du fromage"] = {
303557,
},
["Éclair convulsif"] = {
303559,
},
["[UNUSED]Remove Impediment Visual [DNT]"] = {
303561,
},
["Lance venimeuse"] = {
303562,
},
["Corail rasoir"] = {
303564,
303565,
303568,
303570,
303572,
303573,
304877,
},
["Invocation : araignée de l’effroi"] = {
303578,
303751,
},
["Résidu sanguin"] = {
303589,
303594,
303597,
303682,
},
["Carte-mère critique"] = {
303590,
305340,
306402,
306403,
},
["Carte-mère rapide"] = {
303592,
305341,
306404,
306405,
},
["Lame auréolée d’ombre"] = {
303593,
303598,
304866,
304867,
},
["Carte-mère magistrale"] = {
303595,
305342,
306406,
306407,
},
["Carte-mère polyvalente"] = {
303596,
305343,
306409,
306410,
},
["Cosmetic - Sit + Work on Arm [DNT]"] = {
303599,
},
["Masque sans-visage du souffrant"] = {
303600,
313417,
313438,
314717,
},
["Bénédiction de la lune"] = {
303601,
303860,
1253825,
},
["Rituel de la lune"] = {
303602,
303721,
},
["Hâter la fin"] = {
303604,
},
["Arme d’hast alimentée"] = {
303605,
303606,
},
["Elémentalin irradié"] = {
303608,
},
["Trancheur d’âmes"] = {
303611,
},
["Âme rémanente"] = {
303614,
303913,
1287105,
},
["Boîte à fusées"] = {
303615,
},
["Jeu - Actif"] = {
303617,
},
["Jeu - Actif - Annuler"] = {
303620,
},
["Meilleurs amis"] = {
303624,
303746,
},
["Le meilleur d’entre nous"] = {
303626,
},
["Punch océanique bioluminescent"] = {
303628,
},
["Ténèbres explosives"] = {
303630,
303633,
},
["Marquer le suivi de quête"] = {
303635,
303637,
303638,
303639,
303640,
303641,
303642,
303643,
303645,
303646,
303647,
303648,
303649,
303650,
303652,
303653,
303654,
303655,
303656,
303658,
303659,
303660,
303661,
303662,
303663,
303664,
303665,
303666,
303667,
303668,
303669,
303670,
303671,
},
["Lames imprégnées de tempête"] = {
303677,
303686,
},
["Fragmentation d’os"] = {
303678,
},
["[DNT] Statue Effect"] = {
303683,
},
["Remplissage…"] = {
303688,
452896,
452898,
},
["Tornade crépitante"] = {
303690,
303694,
303729,
},
["[DNT] Awaken"] = {
303691,
},
["Cri inhumain"] = {
303695,
},
["Algue gélatineuse luisante"] = {
303696,
303698,
303699,
304617,
},
["Apprendre Essence d’azérite"] = {
303703,
},
["[DNT] Rep Delay"] = {
303705,
303708,
303710,
},
["Incantation des Arcanes cosmétique"] = {
303711,
303804,
},
["Purotin piégé - récompense 001"] = {
303715,
},
["Tempête de l’éternelle"] = {
303718,
303722,
303723,
303724,
303725,
303726,
303731,
303732,
303733,
303734,
303735,
},
["Feu d’artifice"] = {
303720,
303859,
},
["Annihilation purifiante"] = {
303727,
303736,
303742,
303755,
303757,
303760,
},
["Véhicule serpent"] = {
303730,
},
["Invocation d’élémentaire du glacier"] = {
303738,
303739,
314602,
},
["[DNT] Trigger Ceiling Spears"] = {
303740,
},
["Chute écrasante"] = {
303741,
},
["Factionnaire gelé"] = {
303752,
},
["Saut labourant"] = {
303761,
303762,
303794,
1275900,
1275901,
1275902,
},
["Suppression du drapeau de duel"] = {
303763,
},
["Participation enregistrée"] = {
303764,
},
["Bourdon dos-de-miel"] = {
303766,
},
["Reine de l'essaim dos-de-miel"] = {
303767,
},
["Robot-coffre blindé"] = {
303784,
},
["Catapulte"] = {
303789,
},
["[DNT] Ping Tiles"] = {
303790,
303792,
303806,
},
["[DNT] Air Tile Trigger"] = {
303791,
},
["[DNT] Storm Tile Trigger"] = {
303793,
},
["[DNT] Storm Tile Active"] = {
303796,
},
["Déflagration oppressante"] = {
303800,
},
["Armée d’Azshara"] = {
303802,
306176,
306177,
},
["Peste enflammée"] = {
303803,
303805,
303808,
303811,
},
["[DNT] Fire Tile Trigger"] = {
303807,
},
["Aspire-vairon - Annuler"] = {
303809,
},
["Champ d’oppression"] = {
303810,
},
["[DNT] Fire Tile Active"] = {
303812,
},
["Void Periodic Visual"] = {
303813,
303814,
304331,
304332,
},
["[DNT] Air Tile Active"] = {
303815,
},
["Stage 2 Area Trigger Loc 2 Attack [DNT]"] = {
303817,
},
["Flaque cauchemardesque"] = {
303818,
303819,
303956,
303958,
},
["Water Periodic Visual"] = {
303821,
303822,
304329,
304330,
},
["Conflit"] = {
303823,
303892,
303894,
304086,
304088,
304121,
304375,
304720,
304724,
304775,
308986,
1288369,
},
["Conflit et discorde"] = {
303824,
303834,
303835,
303836,
303837,
303868,
303891,
303897,
304014,
304015,
304016,
304017,
304018,
304019,
304020,
304021,
304022,
304023,
305350,
305352,
},
["Bouclier majestueux"] = {
303829,
},
["Pluie arcanique"] = {
303833,
303879,
303880,
303881,
388884,
388885,
388886,
388887,
388888,
388889,
388895,
388898,
388899,
},
["Effacer Purificateur"] = {
303839,
},
["Breuvage de soins alchimique"] = {
303849,
303851,
},
["Anneau d’amant maudit"] = {
303854,
303855,
304922,
304923,
304924,
304925,
304943,
},
["Conque abyssale"] = {
303856,
303857,
},
["[DNT] Tiles Reset"] = {
303861,
},
["Piège tourbillonnant"] = {
303862,
303863,
},
["[DNT] Ping Shandris"] = {
303865,
342915,
342916,
},
["Supprimer la monnaie"] = {
303866,
},
["Haine de Sa cour"] = {
303872,
303873,
},
["Givre accablant"] = {
303875,
},
["Toxine accablante"] = {
303876,
},
["Récompense rare achetée"] = {
303882,
},
["Flag Tracking Quest [DNT]"] = {
303884,
396944,
397059,
453564,
453565,
455046,
455047,
455048,
455049,
455051,
455053,
455457,
455458,
455459,
455460,
455462,
455463,
469629,
470113,
470121,
470134,
473103,
473104,
473105,
473106,
473107,
473108,
473109,
1215176,
1218654,
1218655,
1218656,
1218657,
1218658,
1218659,
1218660,
1218661,
1218662,
1218663,
1218664,
1218665,
1218666,
1218667,
1234082,
1255976,
1305952,
},
["Pas d’EXP/butin"] = {
303887,
},
["Fracas de tonnerre"] = {
303888,
},
["Conduit de Vide"] = {
303890,
},
["Carnivore des profondeurs"] = {
303893,
},
["Arcane Wall [DNT]"] = {
303896,
},
["Barbecue"] = {
303899,
},
["Invocation : élémentaire d’orgueil"] = {
303900,
},
["[DNT] Ping - Secret Stairs Open"] = {
303901,
},
["8.2 Nazjatar - World Boss - Bonus Roll - Ulmath"] = {
303908,
},
["8.2 Nazjatar - World Boss - Bonus Roll - Wekemara"] = {
303910,
},
["8.2 Nazjatar - World Boss - Bonus Roll Prompt"] = {
303912,
303914,
306687,
},
["Varoc tué"] = {
303918,
},
["Défenses gymnotiques"] = {
303919,
303929,
},
["Graissé"] = {
303924,
},
["Lames tempétueuses"] = {
303935,
303961,
},
["Influence de sorceleuse"] = {
303937,
303943,
},
["Cauchemars amalgamés"] = {
303939,
303942,
303945,
},
["Turbo méca-perfection"] = {
303947,
},
["Mécaraignée"] = {
303948,
},
["Morsure électrisante"] = {
303953,
},
["[DNT] Conversation - Statue Moved"] = {
303959,
},
["[DNT] Conversation - Tile Pressed"] = {
303960,
},
["Lâcher d’œufs"] = {
303962,
305329,
},
["Perte de santé mentale"] = {
303964,
314365,
314366,
},
["Zoatroïde en incubation"] = {
303965,
305322,
305338,
},
["Le cadeau de la méduse"] = {
303966,
305346,
},
["Retour à l’entrée"] = {
303967,
},
["Complètement frappé !"] = {
303968,
},
["Cosmetic [Do Not Translate]"] = {
303983,
303984,
304362,
304364,
304366,
304718,
305031,
305035,
},
["Carte de la dernière veine du monde"] = {
303988,
303989,
},
["Une petite clé mécanique"] = {
303990,
},
["Peinture de l’aéroglisseur"] = {
303991,
},
["Livre des Affranchis"] = {
303994,
},
["Charme ankoïen sculpté"] = {
303995,
},
["Azeroth Mini - Cogstar Visual"] = {
303996,
},
["Passer au crible"] = {
303998,
},
["Azeroth Mini - Cogstar Effect"] = {
303999,
},
["Figurine d’Azeroth - Science"] = {
304001,
304003,
304004,
},
["Figurine d’Azeroth - Transformation de science"] = {
304002,
},
["Exit Macaw Check"] = {
304024,
},
["Glyphe des sombres profondeurs"] = {
304028,
304029,
304030,
},
["Glyphe de furie de vapeur"] = {
304031,
304032,
304033,
},
["Glyphe des vagues glaciales"] = {
304034,
304035,
304036,
},
["Poisson déviant fermenté"] = {
304037,
},
["Glyphe d’abeilles féroces"] = {
304039,
304042,
},
["Abeilles féroces"] = {
304041,
},
["Âme égarée"] = {
304043,
362055,
362342,
362472,
365641,
365650,
365652,
367770,
415007,
},
["Transformation d’élémentaire des sombres profondeurs"] = {
304044,
},
["Transformation d’élémentaire de vapeur"] = {
304045,
},
["Transformation d’élémentaire déferlant"] = {
304046,
},
["Discorde"] = {
304055,
304056,
304081,
304089,
304123,
304125,
304533,
305148,
305723,
365903,
449319,
},
["Conducteur"] = {
304063,
},
["Lier les défunts"] = {
304075,
},
["Drain d’orgueil"] = {
304087,
},
["Faiblesse de masse"] = {
304093,
},
["[DNT] Conversation - Underground Door Opened"] = {
304094,
},
["Réinitialisation de l’enregistrement du véhicule de renaissance"] = {
304099,
},
["[DNT] Conversation - First Door Opened"] = {
304100,
},
["Poche remplie de peinture"] = {
304102,
304103,
304104,
},
["Balise d’annihilation"] = {
304106,
},
["Fusée autoguidée de Klakrak"] = {
304107,
},
["Plaie-des-mers"] = {
304108,
304725,
},
["Vigueur du champ d’honneur"] = {
304109,
},
["Ferraille rouillée"] = {
304110,
304113,
},
["Vitalité du champ d’honneur"] = {
304111,
},
["Étincelle des éléments"] = {
304112,
},
["Spores gangreneuses"] = {
304114,
},
["Brume stimulante"] = {
304115,
},
["Pierre à aiguiser empoisonnée"] = {
304117,
},
["Foreuse améliorée"] = {
304118,
},
["Garde-brassards"] = {
304119,
},
["Vitesse liquide"] = {
304120,
},
["Abattage naturel"] = {
304122,
},
["Équilibrage de la nature"] = {
304124,
},
["Phytothérapie"] = {
304126,
},
["Naga Centaur/Council Reuseable Spell 01"] = {
304127,
},
["Naga Centaur/Council Reuseable Spell 03"] = {
304130,
},
["Naga Centaur/Council Reuseable Spell 04"] = {
304131,
},
["Naga Centaur/Council Reuseable Spell 05"] = {
304132,
},
["Naga Centaur/Council Reuseable Spell 06"] = {
304133,
},
["Défenseur de la Pandarie"] = {
304134,
},
["Naga Centaur/Council Reuseable Spell 07"] = {
304135,
},
["Naga Centaur/Council Reuseable Spell 08"] = {
304136,
},
["Drustvar Dungeon On Path Failing Check"] = {
304138,
},
["Repos de la Nature"] = {
304139,
},
["Naga Centaur/Council Reuseable Spell 11"] = {
304140,
},
["Naga Centaur/Council Reuseable Spell 12"] = {
304141,
},
["Naga Centaur/Council Reuseable Spell 13"] = {
304142,
},
["Naga Centaur/Council Reuseable Spell 14"] = {
304143,
},
["Revendreth Reuseable Spell 01"] = {
304144,
},
["Revendreth Reuseable Spell 02"] = {
304145,
},
["Insigne de chasseur de mages"] = {
304146,
},
["Revendreth Reuseable Spell 03"] = {
304147,
},
["Revendreth Reuseable Spell 04"] = {
304148,
},
["Revendreth Reuseable Spell 05"] = {
304149,
},
["Revendreth Reuseable Spell 06"] = {
304150,
},
["Tourne-sort"] = {
304151,
},
["Revendreth Reuseable Spell 07"] = {
304152,
},
["Revendreth Reuseable Spell 08"] = {
304153,
},
["Revendreth Reuseable Spell 09"] = {
304154,
},
["Revendreth Reuseable Spell 10"] = {
304155,
},
["Revendreth Reuseable Spell 11"] = {
304156,
},
["Revendreth Reuseable Spell 13"] = {
304158,
},
["Revendreth Reuseable Spell 14"] = {
304159,
},
["Vomissement désespéré"] = {
304165,
},
["[DNT] Conversation - Step 05 Complete"] = {
304174,
},
["Ping D.A.M.E."] = {
304181,
},
["Heurt féroce"] = {
304182,
},
["Self Stun - (Visual only)"] = {
304184,
},
["Pointe arcanique"] = {
304186,
},
["Faveur"] = {
304198,
},
["Fléau tentaculaire"] = {
304205,
304207,
304208,
304232,
304248,
},
["Stormling Spawn Visual"] = {
304210,
},
["Aura de condition"] = {
304219,
305537,
309551,
309559,
315471,
315994,
315998,
317637,
317638,
341899,
},
["See Recap Cutscene [ DNT]"] = {
304220,
305210,
305364,
314460,
},
["Hop, derrière la cravate…"] = {
304223,
},
["[DNT] Boss Defeat Backup"] = {
304233,
},
["Faveur : palier 1"] = {
304234,
},
["Lance glacée"] = {
304235,
},
["Souvenirs des profondeurs"] = {
304237,
304238,
304239,
304272,
304336,
304448,
304449,
304450,
304550,
},
["Harpon toxique"] = {
304245,
},
["Esprit altéré"] = {
304246,
},
["Étreinte éternelle"] = {
304247,
304325,
},
["Faim impie"] = {
304249,
},
["[DNT] Clear Quest Highlight"] = {
304250,
},
["Piquants du Vide"] = {
304251,
},
["Œil attentif de Saurcroc"] = {
304252,
},
["Assimilation d’âme"] = {
304254,
334884,
},
["Cosmetic Flare"] = {
304257,
432189,
},
["Algues régénératrices"] = {
304259,
304261,
},
["Mort aux vivants"] = {
304262,
304270,
304277,
},
["Cosmetic Spirit Chains"] = {
304263,
},
["[DNT] Ping - Engine Activated"] = {
304265,
},
["Murmures apaisants"] = {
304274,
},
["Cage d’âme"] = {
304276,
304279,
307845,
307846,
324457,
324458,
327651,
},
["Corruption galopante"] = {
304282,
304285,
304334,
431218,
},
["Activate Titan Console - Stand"] = {
304283,
},
["Activate Titan Console - Open, Opened"] = {
304284,
},
["Activate Titan Console - Custom1"] = {
304286,
},
["Activate Titan Console - Close, Closed"] = {
304287,
},
["Activate Titan Console - Custom2"] = {
304288,
},
["Activate Titan Console - Custom3"] = {
304289,
},
["[DNT] Ping - HoA Linked"] = {
304290,
},
["Fixation de Thrall"] = {
304291,
304293,
},
["Fixation de Saurcroc"] = {
304292,
304294,
},
["Création de la couronne"] = {
304295,
},
["[DNT] Self Screen Shake"] = {
304296,
},
["Mucus répugnant"] = {
304297,
},
["Afficher le bâton"] = {
304299,
},
["Bottes du combattant remarquable en plaques"] = {
304307,
306086,
306087,
},
["Gantelets du combattant remarquable en plaques"] = {
304308,
306084,
306085,
},
["Téléportation hors du temple du Serpent de jade"] = {
304309,
},
["[DNT] Entrance Teleport"] = {
304310,
},
["Intemporel"] = {
304311,
},
["Grèves du combattant remarquable en plaques"] = {
304312,
306082,
306083,
},
["[DNT] Exit Teleport"] = {
304313,
469299,
},
["Bouclier du combattant remarquable"] = {
304314,
306310,
306312,
},
["Sangle du combattant remarquable en plaques"] = {
304315,
306080,
306081,
},
["Garde-bras du combattant remarquable en plaques"] = {
304317,
306078,
306079,
},
["Sabre d’abordage du combattant remarquable"] = {
304318,
305852,
305853,
},
["Fracasseur du combattant remarquable"] = {
304320,
305850,
305851,
},
["Sorcelame du combattant remarquable"] = {
304322,
305848,
305849,
},
["Perforeuse du combattant remarquable"] = {
304323,
305846,
305847,
},
["Arme d’hast du combattant remarquable"] = {
304324,
305844,
305845,
},
["Canalisation du Vide dirigée"] = {
304326,
},
["Hurlement pacificateur"] = {
304349,
},
["Nuées caustiques"] = {
304358,
304359,
304360,
},
["Sable réchauffé par le soleil"] = {
304369,
},
["Ombrécaille"] = {
304370,
},
["Symbole de Gral"] = {
304372,
},
["Service de table du palais Éternel"] = {
304373,
},
["Check"] = {
304378,
},
["Scission d’Ombre"] = {
304379,
304382,
304384,
304391,
342133,
342134,
},
["[DNT] Credit - Ambush Defeated"] = {
304381,
},
["Points de murmure 0 @ cible"] = {
304383,
},
["Compagnon automate"] = {
304385,
304390,
304407,
304408,
304467,
304468,
},
["Bain de fluides"] = {
304388,
},
["Placeholder Cutscene Announce [DNT]"] = {
304393,
},
["Possession de la reine"] = {
304394,
},
["Invocation d’un compagnon automate"] = {
304395,
},
["Sharas’dal"] = {
304397,
},
["Crachat magmatique"] = {
304398,
304401,
304402,
402674,
404392,
404396,
},
["Téléportation : Tranchecolline"] = {
304399,
305209,
},
["HK Cosmetics"] = {
304400,
},
["Barrage glaciaire"] = {
304403,
304406,
},
["Lion automate"] = {
304405,
},
["Magistrat"] = {
304411,
},
["Bottines du combattant remarquable en cuir"] = {
304412,
304413,
304414,
},
["Gantelets du combattant remarquable en cuir"] = {
304415,
304416,
304417,
},
["Jambières du combattant remarquable en cuir"] = {
304418,
304419,
304420,
},
["Sangle du combattant remarquable en cuir"] = {
304421,
304422,
304423,
},
["Garde-bras du combattant remarquable en cuir"] = {
304424,
304425,
304426,
},
["Bottines du combattant remarquable en mailles"] = {
304427,
304428,
304429,
},
["Gantelets du combattant remarquable en mailles"] = {
304430,
304431,
304432,
},
["Jambières du combattant remarquable en mailles"] = {
304433,
304434,
304435,
},
["Sangle du combattant remarquable en mailles"] = {
304436,
304437,
304438,
},
["Garde-bras du combattant remarquable en mailles"] = {
304439,
304440,
304441,
},
["Arc du combattant remarquable"] = {
304442,
304443,
304444,
},
["ForceCast - CustomSpell02"] = {
304445,
},
["Forcecast - Activate Ward - CustomSpell01"] = {
304446,
},
["Gueule de l’hydre"] = {
304451,
304453,
},
["Crachat ténébreux"] = {
304454,
304456,
304457,
},
["[DNT] Enable The Haunting"] = {
304455,
},
["Crachat visqueux"] = {
304459,
304461,
304462,
},
["Incinéré"] = {
304464,
305034,
305037,
},
["Jauge de vie"] = {
304466,
},
["Goliath"] = {
304469,
},
["Tour du Geôlier"] = {
304470,
},
["Masse d’âmes"] = {
304477,
304478,
},
["Éclaboussure bouillonnante"] = {
304479,
339930,
},
["Ping [DNT]"] = {
304480,
333076,
333166,
334020,
337358,
339441,
339537,
387537,
388495,
389022,
393613,
393614,
393755,
393920,
393921,
393922,
393923,
393924,
393925,
393926,
393927,
393928,
397743,
398598,
401206,
403277,
405184,
405185,
408825,
409851,
414529,
416875,
419971,
420357,
420583,
420978,
421078,
422802,
437089,
437106,
441241,
443137,
447108,
456301,
458848,
463683,
1223089,
1225148,
1229047,
1237812,
1238019,
1238022,
1243815,
1288035,
},
["Floraison d’algue"] = {
304481,
446430,
},
["Épuisement arcanique"] = {
304482,
},
["Varech cramponneur"] = {
304494,
304525,
304531,
304535,
},
["Transformation en Janius"] = {
304497,
},
["Quiet Aura [DNT]"] = {
304499,
304742,
},
["Poisson suffocant"] = {
304502,
},
["Râtelier d’armes zanj’ir"] = {
304504,
},
["Panneau d’avertissement shirakess"] = {
304505,
},
["Waterwall Reaction [DNT]"] = {
304506,
},
["Marais des Affres"] = {
304510,
},
["[DNT] Fake Melee"] = {
304513,
304515,
304516,
304517,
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
["Cleansing Light Visual 1"] = {
304521,
},
["Férul est proche"] = {
304522,
},
["Invocation de Férul"] = {
304524,
305960,
312504,
},
["Invocation du grand chambellan"] = {
304527,
},
["Le grand chambellan est proche"] = {
304528,
},
["[DNT] Building"] = {
304536,
},
["Éclaboussure d’algue"] = {
304546,
446409,
},
["Fragment de santé mentale"] = {
304549,
304551,
304552,
313284,
313285,
313305,
313306,
313307,
313315,
313316,
313322,
317892,
317893,
317895,
317913,
},
["Gunker Player Tester"] = {
304554,
304555,
},
["Réhabilitation mentale"] = {
304557,
},
["Lumière purifiante proche"] = {
304558,
},
["Gants troublants en tissemer"] = {
304559,
},
["Gants aliénants en tissemer"] = {
304560,
},
["Gants indicibles en tissemer"] = {
304561,
},
["Braies troublantes en tissemer"] = {
304562,
},
["Braies aliénantes en tissemer"] = {
304563,
},
["Braies indicibles en tissemer"] = {
304564,
},
["Cape du combattant remarquable en satin"] = {
304565,
304566,
304567,
},
["Bottes du combattant remarquable en satin"] = {
304568,
304569,
304570,
},
["Mitaines du combattant remarquable en satin"] = {
304571,
304572,
304573,
},
["Pantalon du combattant remarquable en satin"] = {
304574,
304575,
304576,
},
["Ceinture du combattant remarquable en satin"] = {
304577,
304578,
304579,
},
["Brassards du combattant remarquable en satin"] = {
304580,
304581,
304582,
},
["[DNT] Lightning Strike"] = {
304585,
1266683,
1266685,
1266691,
1266693,
},
["[DNT] Hangin' Out"] = {
304587,
304588,
},
["Trajet en calèche de Sombrehavre"] = {
304590,
304592,
304977,
304978,
347864,
},
["[DNT] Event - Intro Scene 01"] = {
304593,
},
["[DNT] Event - Intro Scene 02"] = {
304594,
},
["[DNT] Event - Zan-Tien Scene"] = {
304595,
},
["Échange de butin"] = {
304596,
304597,
304598,
},
["[DNT] Event - Dokani Scene"] = {
304599,
},
["[DNT] Event - Baruk Scene"] = {
304600,
},
["[DNT] Event - Rajani Scene"] = {
304601,
},
["Malédiction des marées"] = {
304603,
304604,
304605,
304606,
},
["Balise des Titans"] = {
304610,
304622,
304670,
},
["Malédiction des marées : Décomposition"] = {
304611,
},
["Malédiction des marées : Pression"] = {
304612,
},
["Nexus maléfique"] = {
304613,
304625,
},
["Malédiction des marées : Eau sombre"] = {
304614,
304619,
},
["Lampe marine de Terradiance"] = {
304620,
},
["Renvoi en lieu sûr"] = {
304626,
},
["Discipline du Brisant"] = {
304627,
304628,
},
["Chasseur pélagique"] = {
304637,
},
["Emprunter l’ascenseur : niveau 05"] = {
304641,
},
["Clé de l’ascenseur : niveau 10"] = {
304642,
},
["Clé de l’ascenseur : niveau 15"] = {
304643,
},
["Clé de l’ascenseur : niveau 20"] = {
304644,
},
["Carapace brillepointe"] = {
304660,
},
["Enveloppe de boue"] = {
304661,
304662,
},
["Gelée boueuse"] = {
304663,
},
["Gelée lubrifiante"] = {
304664,
},
["Bouclier écaille-de-foudre"] = {
304665,
304666,
},
["Souffle écaille-de-foudre"] = {
304667,
},
["Bouclier des marées"] = {
304668,
},
["Première page de journal"] = {
304669,
304674,
},
["[DNT] Ping - Rajani Guards Reset"] = {
304671,
},
["Totem de la mer"] = {
304672,
},
["Totem des tempêtes marines"] = {
304675,
},
["Nettoyage des pages de journal"] = {
304677,
},
["[DNT] Phase Exception - Stormspeaker"] = {
304678,
},
["Swim Down [DNT]"] = {
304679,
},
["[DNT] Event - Spawn Ra-den"] = {
304680,
},
["Swim UP [DNT]"] = {
304681,
},
["Cosmetic - Blood Channel"] = {
304682,
304683,
},
["Invocation de mordragon"] = {
304685,
304687,
304688,
304689,
304690,
},
["Blood Magic Visual"] = {
304686,
},
["Deuxième page de journal"] = {
304691,
},
["Glande odorante de mordragon"] = {
304692,
},
["Première et deuxième pages de journal"] = {
304694,
},
["Nettoyage des pages du journal"] = {
304695,
},
["Aileron alpha"] = {
304696,
},
["Coup de la conque"] = {
304697,
304698,
},
["Perle abyssale"] = {
304699,
},
["Savoir-faire abyssal"] = {
304700,
316286,
376183,
},
["Carapace-rasoir"] = {
304701,
304703,
304705,
304706,
},
["Troisième page du journal"] = {
304702,
},
["Kill Credit: Catacombs Reached"] = {
304704,
},
["Première, deuxième et troisième pages du journal"] = {
304707,
},
["[DNT] Clean Up Journal Pages"] = {
304708,
},
["Ailerons acérés"] = {
304711,
304712,
},
["Annuler Piqûres"] = {
304713,
},
["Gouttelette de marée"] = {
304715,
304716,
305271,
305286,
},
["Iridescence luisante"] = {
304717,
},
["Reptation dimensionnelle"] = {
304723,
},
["Poudre d’escampette"] = {
304730,
},
["Vitesse assassine"] = {
304732,
},
["Endurance spirituelle"] = {
304734,
},
["Lame à bistourner"] = {
304736,
},
["Régurgitation de proie"] = {
304737,
},
["Surcharge magique"] = {
304738,
},
["Faveur du chasseur de mages"] = {
304739,
305458,
305460,
310549,
},
["Vengeance pandarienne"] = {
304740,
},
["Poison de chasse illégal"] = {
304741,
},
["Random 100yd Dummy, 1 Target limit [DNT]"] = {
304743,
},
["Talk [DNT]"] = {
304744,
306804,
352242,
352249,
352251,
397872,
397876,
397910,
397916,
397921,
},
["Ping Anduin to Start RP W/ Genn  [DNT]"] = {
304748,
},
["Orders Credit: Mages [DNT]"] = {
304749,
},
["Orders Credit: Thunder Bluff [DNT]"] = {
304750,
},
["Orders Credit: Rear Gate [DNT]"] = {
304751,
},
["Crasse"] = {
304765,
351589,
351591,
351603,
},
["Junkyard Dungeon Hardmode Tester"] = {
304772,
},
["CT en route pour la section monstre de chasseur-tueur"] = {
304773,
},
["See Gates of Orgrimmar Cutscene [ DNT]"] = {
304776,
305254,
305790,
314401,
},
["Figurine de chat en cristal"] = {
304777,
304778,
304779,
304780,
304781,
304782,
304783,
304784,
304785,
304786,
},
["Morsure voltaïque"] = {
304793,
},
["Impact de roche marine"] = {
304796,
},
["Étincelle arcanique"] = {
304808,
304809,
304810,
304811,
1270170,
},
["Défibrillation crânienne d’urgence"] = {
304815,
304816,
317864,
317865,
472161,
},
["Réseau de bulles"] = {
304817,
304823,
304825,
},
["Ichor sanglant"] = {
304819,
314726,
},
["Salve de Traits d’eau"] = {
304822,
},
["Bricoler"] = {
304824,
395769,
},
["Bave radioactive"] = {
304826,
},
["Trident de givre"] = {
304827,
},
["Lancer fissible"] = {
304830,
304832,
304834,
},
["Kill Credit: Blackwing Descent Reached"] = {
304836,
},
["Forcer la réaction 2"] = {
304837,
},
["Émission de neutrons"] = {
304838,
304839,
},
["Écrasement de trident"] = {
304842,
},
["Étreinte d’Élune"] = {
304843,
304919,
},
["Procédures de vivification"] = {
304844,
},
["Étriers de rat de l’Antre"] = {
304845,
},
["Procédures purifiantes"] = {
304846,
},
["Participant de la bataille de Nazjatar"] = {
304851,
307930,
},
["Expertise d’assainissement singulière"] = {
304852,
304853,
312544,
312545,
471497,
},
["Recherches de D.A.M.E."] = {
304854,
},
["RTC EXAMPLE (DNT)"] = {
304857,
},
["Talk to me, goose [DNT]"] = {
304862,
},
["Trixie hurle sur les personnages-joueurs"] = {
304868,
},
["Outro d’Azshara"] = {
304869,
},
["Inversion : Buveur de sang"] = {
304873,
},
["Inversion : Noyade"] = {
304876,
},
["Inversion : Terrifié"] = {
304878,
},
["Inversion : Peur de la mort"] = {
304881,
},
["Inversion : Jambes de plomb"] = {
304883,
},
["Inversion : Désynchronisation"] = {
304884,
311314,
},
["Inversion : Paranoïa"] = {
304885,
},
["Inversion : Embrouillé"] = {
304891,
},
["Inversion : Œil trompé"] = {
304893,
},
["Inversion : Fuite de l’esprit faible"] = {
304894,
},
["Radiance d’Azshara"] = {
304895,
},
["Inversion : À nu"] = {
304896,
},
["Inversion : Grommellements incontrôlés"] = {
304897,
},
["Cellule d’anima vorace"] = {
304898,
304899,
},
["Expédition réussie"] = {
304901,
411552,
},
["Distribution benthique"] = {
304904,
},
["Harnais de molosse âme-morte"] = {
304912,
304914,
304917,
343635,
},
["Harnais de limier de l’Antre"] = {
304915,
304916,
304918,
343632,
},
["Azshara Cosmetic Phase"] = {
304926,
305462,
},
["Échos de Mardivas"] = {
304927,
},
["Derniers soupirs"] = {
304931,
},
["JasonTest BadAuraIteration"] = {
304932,
},
["Hurlement de Bien-né"] = {
304933,
},
["Déblayage"] = {
304935,
},
["Apparition du tourment"] = {
304937,
},
["Murmures d’Azshara"] = {
304939,
},
["Forteresse noire"] = {
304942,
335944,
337878,
337879,
356825,
356826,
},
["En train de boire…"] = {
304944,
},
["Déchirure d’ombre"] = {
304946,
473845,
473864,
473867,
473868,
473899,
473902,
473915,
473916,
1253800,
},
["Honor Him Ping [ DNT]"] = {
304955,
},
["Apportez votre contribution !"] = {
304959,
305601,
},
["Obtention de récompenses"] = {
304966,
},
["Armes déchues"] = {
304970,
335945,
337880,
337881,
355695,
355696,
},
["Glas divin"] = {
304971,
312952,
314594,
326011,
375576,
375609,
440337,
1248644,
1248646,
1248652,
1248655,
1248659,
},
["Remplacement"] = {
304972,
471222,
},
["Cris du Vide"] = {
304975,
304976,
319643,
},
["Grottes du Temps"] = {
304981,
304982,
304983,
304984,
304985,
304986,
304987,
304988,
304989,
453147,
},
["Lancement de Bienvenue en Revendreth"] = {
304991,
},
["Bague des brûlures profondes"] = {
304992,
},
["Brûlures profondes"] = {
304993,
},
["Givréclat"] = {
304996,
304997,
305119,
},
["Olivine du cycle orageux"] = {
304998,
305000,
},
["Transport de vase"] = {
305001,
},
["Iris ombreux"] = {
305002,
305003,
},
["Mots de gloire incompréhensible"] = {
305004,
},
["Gloire incompréhensible"] = {
305005,
},
["Parchemin d’Elchaver"] = {
305006,
305007,
},
["Batte hémorragique"] = {
305008,
321928,
},
["Hématome"] = {
305009,
},
["Bénédiction de la reine"] = {
305010,
},
["Téléportation : Nazjatar"] = {
305017,
305019,
1262375,
1285607,
},
["Play Exit IGC Alliance [DNT]"] = {
305018,
},
["Influence de N’Zoth"] = {
305023,
},
["Navrecorne de la Main d’argent"] = {
305032,
},
["Water Channel (Cosmetic)"] = {
305033,
},
["Doigt de fureur gelée"] = {
305042,
305043,
308194,
},
["Poussière foudroyante"] = {
305044,
305045,
308195,
352069,
352070,
447396,
},
["Vents éblouissants"] = {
305046,
},
["Antenne de corruption"] = {
305047,
305049,
308196,
},
["Luciole vigilante"] = {
305050,
305051,
},
["Lentille d’Elchaver"] = {
305052,
305053,
308193,
352072,
352099,
355698,
355699,
},
["Gant de puissance de Yel’Shir"] = {
305054,
305055,
305060,
},
["Vision kyriane"] = {
305056,
},
["Appel du Gardien"] = {
305057,
},
["Anneau"] = {
305058,
305059,
305062,
305063,
305064,
305065,
320514,
426965,
},
["Escort Area Trigger"] = {
305061,
},
["Has Data"] = {
305067,
},
["Chevaucher un sanglier géant"] = {
305068,
321670,
},
["Téléchargement : Transporteur ultra-sécurisé, Mécagone"] = {
305072,
},
["[DNT] Void Beam"] = {
305076,
},
["Armure ancestrale de Kezan"] = {
305084,
313605,
},
["Nouvelle finition"] = {
305086,
305088,
},
["[DNT] \"An End to the End\" - Combat Start Area Trigger"] = {
305087,
},
["Onde bioélectrique"] = {
305094,
},
["La stèle du vice"] = {
305096,
},
["[DNT] Generic - Kyrian Channel Directed"] = {
305097,
},
["[DNT] Generic - Kyrian Channel Omni"] = {
305098,
},
["[DNT] Generic - Kyrian Beam Channel"] = {
305099,
},
["[DNT] Generic - Dark Kyrian Channel Omni"] = {
305100,
},
["Curiosités de Nazjatar"] = {
305101,
},
["[DNT] Generic - Dark Kyrian Channel Directed"] = {
305102,
},
["[DNT] Generic - Dark Kyrian Beam Channel"] = {
305103,
},
["Statue de Denathrius"] = {
305104,
},
["Stabilisateur spirituel synchronisé"] = {
305111,
305118,
318307,
472166,
},
["Prendre la masse"] = {
305114,
305701,
},
["Rejoignez-moi"] = {
305115,
305703,
},
["Devenez moi"] = {
305116,
305452,
317085,
},
["Amélioration benthique"] = {
305120,
305121,
},
["Trans-mogu-fication"] = {
305123,
},
["Folie"] = {
305131,
305132,
305133,
305135,
305137,
305139,
311034,
312380,
324660,
1266768,
1269544,
},
["Carapace renforcée à l’azérite"] = {
305141,
},
["[DNT] Ping Shadow-Pan Bomb"] = {
305144,
},
["Lucidité portative"] = {
305146,
},
["Munitions pandashan"] = {
305149,
305150,
},
["Orbe de réhabilitation mentale"] = {
305152,
307870,
308040,
308064,
308088,
314952,
314955,
},
["Lâcher de munitions"] = {
305154,
},
["Copier"] = {
305156,
305158,
},
["Course de fond"] = {
305157,
305173,
305175,
},
["Téléchargement : Grenade à ferraille"] = {
305160,
},
["Fouisseur"] = {
305162,
428572,
429842,
459681,
459682,
},
["Cannon Blast (DNT)"] = {
305163,
305164,
},
["Global - Failure Message - Not In Combat [DNT]"] = {
305165,
},
["Global - Failure Message - Not Right Now [DNT]"] = {
305166,
},
["Bâton intuitif du combattant remarquable"] = {
305168,
305170,
305171,
},
["Expertise d’accomplissement expérimental"] = {
305169,
},
["Speak with Baine Credit [DNT]"] = {
305176,
},
["Hommage à Saurcroc"] = {
305181,
306700,
},
["Serpent noir de N’Zoth"] = {
305182,
},
["Création d’objet"] = {
305183,
306454,
449788,
},
["Folie : Atteint de visions"] = {
305189,
},
["[DNT] Orange Paint Filled Bladder"] = {
305193,
305304,
},
["[DNT] Green Paint Filled Bladder"] = {
305194,
305305,
},
["[DNT] Blue Paint Filled Bladder"] = {
305195,
305303,
},
["Passer la leçon d’amitié"] = {
305199,
},
["[DNT] Credit - Vil'Thik War Wagon"] = {
305201,
},
["[DNT] Destroyed"] = {
305202,
305257,
309347,
347769,
403951,
},
["[DNT] Light Damage"] = {
305203,
},
["Voler sur le cerf-volant de Chen"] = {
305206,
},
["[DNT] Medium Damage"] = {
305208,
},
["[DNT] Heavy Damage"] = {
305211,
},
["Charge d’azur"] = {
305213,
},
["Charge écarlate"] = {
305214,
},
["Charge viridienne"] = {
305217,
},
["Charge d’améthyste"] = {
305218,
},
["Le chambellan est proche"] = {
305223,
305224,
},
["Cloche d’humilité"] = {
305228,
305357,
},
["Wyverne pour Orgrimmar"] = {
305234,
},
["[DNT] Credit: Egg Chamber"] = {
305235,
},
["Placeholder Clientscene Announce [DNT]"] = {
305255,
},
["Dôme protecteur"] = {
305259,
},
["Play RTC: Magni Celebration"] = {
305263,
305264,
},
["Autorité du Veilleur"] = {
305266,
305309,
},
["[DNT] Egg Chamber Tracker"] = {
305267,
},
["[DNT] Check Egg Chambers"] = {
305268,
},
["Cage aux âmes empochée"] = {
305269,
},
["[DNT] Credit: Objective 02"] = {
305272,
},
["Fiole de potentiel perdu"] = {
305273,
},
["Armes sombres"] = {
305274,
305276,
},
["Victime benthique"] = {
305275,
},
["Braises avides de flammes"] = {
305277,
},
["Soundtest Bag Open Sound Only"] = {
305279,
},
["Charme aile-de-verre"] = {
305282,
305284,
356920,
356921,
},
["Stage 0 - Select Water"] = {
305285,
},
["Extracteur de moelle"] = {
305287,
},
["Protecteur squelettique"] = {
305288,
305289,
308198,
},
["Accord du prisonnier"] = {
305293,
305295,
},
["Orgueil abandonné"] = {
305294,
},
["Retour à l’humilité"] = {
305300,
306368,
},
["Lance-flammes pandashan"] = {
305301,
},
["Collecter l’âme"] = {
305306,
305311,
305312,
},
["Bourse de négociant"] = {
305308,
331668,
331669,
331670,
331671,
},
["Téléportation sécurisée de bateau"] = {
305310,
},
["Âme en chaînes"] = {
305316,
305320,
307266,
307305,
308216,
},
["Speed Limit [DNT]"] = {
305317,
},
["Enchaîner l’âme"] = {
305321,
},
["NPE - Alliance - General Aura"] = {
305324,
},
["Aller à Fourbipolis"] = {
305325,
306977,
},
["Mardivas"] = {
305333,
305370,
},
["Apparition de déchirure du Vide"] = {
305344,
},
["Trident empoisonné"] = {
305349,
},
["Open Sea (DNT)"] = {
305351,
327210,
},
["[DNT] Sleeping Bat"] = {
305358,
},
["Façonner une pierre"] = {
305363,
},
["[DNT][UNUSED]PH Ping"] = {
305374,
},
["Déstabilisation expérimentale"] = {
305380,
305381,
305385,
312620,
312621,
472261,
472263,
472264,
1215082,
},
["Placage retiré"] = {
305393,
},
["Speak with Eitrigg Credit [DNT]"] = {
305396,
305423,
},
["Speak with Gallywix Credit [DNT]"] = {
305397,
},
["Speak with Overlord G Credit [DNT]"] = {
305398,
},
["Chevaucher l’hippocampe"] = {
305400,
305402,
},
["Pas encore capable de voler"] = {
305407,
},
["Effets de mort de Mekkanivelle"] = {
305412,
},
["Light Fog + Rain (DNT)"] = {
305416,
},
["Medium Fog + Rain (DNT)"] = {
305418,
305420,
},
["Heavy Fog + Rain (DNT)"] = {
305421,
305422,
},
["Ship Crash (DNT)"] = {
305425,
325131,
344881,
344882,
346797,
346799,
347654,
},
["Eitrigg Defeated Credit [DNT]"] = {
305426,
},
["Boss Emerge [DNT]"] = {
305430,
465367,
},
["Tir de canon mogu"] = {
305437,
305440,
305444,
},
["You Were Warned"] = {
305442,
305443,
},
["Knocked Down (DNT)"] = {
305445,
344889,
},
["Crashed On Island (DNT)"] = {
305446,
325133,
},
["Créature - régler mana à 10%"] = {
305448,
},
["Traque d’âme"] = {
305453,
305465,
305514,
305517,
305521,
305526,
305664,
306693,
},
["Generic - Cancel Water Walk Aura"] = {
305454,
},
["Yeux rampants"] = {
305457,
305459,
305461,
305495,
},
["Œil rampant"] = {
305463,
},
["Ping Chamberlain"] = {
305466,
},
["Lueur bleue du jardin"] = {
305467,
},
["Vol sur le cerf-volant de Chen"] = {
305468,
},
["Balise titanesque"] = {
305470,
},
["Stormwraith Spawn Visual [DNT]"] = {
305474,
},
["Escort - Visibility and Conversation"] = {
305477,
},
["Powerful Foe - Visibility and Conversation"] = {
305479,
},
["Pièce flottante"] = {
305482,
},
["Ping Fire Bunnies"] = {
305486,
},
["Recrutement de Varlassen"] = {
305487,
},
["Occupant de la Frayère"] = {
305491,
},
["Maintien de gardien : la Traquepeur"] = {
305492,
305493,
},
["Invocation d’Eitrigg/Orc capturé"] = {
305502,
},
["Speak with Eitrigg Credit and Defect! [DNT]"] = {
305505,
},
["Totem Destroyed (DNT)"] = {
305507,
},
["Cosmetic - Fire + Smoke Trail"] = {
305508,
403916,
468393,
},
["Necrotic Ritual (DNT)"] = {
305513,
319128,
319136,
},
["Libérer le yack"] = {
305519,
},
["Riding Scout O Matic 500 (DNT)"] = {
305522,
305523,
},
["Interruption de traque d’âme"] = {
305527,
},
["Speak with Genn Credit [DNT]"] = {
305530,
},
["Switch to Seat 2, Trigger Event (DNT)"] = {
305532,
},
["Passer au siège 1"] = {
305533,
},
["Collecte de fûts de Brune d’Orage"] = {
305535,
306544,
},
["Pose d’explosif"] = {
305538,
305558,
},
["Kill Credit - End Personal Phase"] = {
305540,
},
["Phase de disparition"] = {
305545,
},
["Contrôler le lieu"] = {
305546,
305552,
305553,
305814,
305816,
305864,
306261,
306263,
306269,
307473,
421051,
},
["Invocation de yack - Brune d’Orage"] = {
305547,
},
["Renvoi de l’Explore-matic 5000"] = {
305548,
},
["Effets d’Azshara"] = {
305550,
},
["Conversation d’apparition de boss de Cogne-Chariottes"] = {
305551,
},
["Défense de la baliste"] = {
305555,
},
["Ping Vehicle (DNT)"] = {
305559,
352183,
376665,
},
["Control Location - Attacker Ping"] = {
305560,
},
["Dummy 1"] = {
305563,
},
["Dummy 2"] = {
305564,
},
["Tonneaux sur yack"] = {
305565,
305581,
305582,
305583,
305593,
305594,
305595,
305767,
},
["Placeholder RTC"] = {
305566,
306388,
},
["Lancer le portail du Vide"] = {
305569,
},
["Projectile nécrotique"] = {
305573,
},
["Invocation de Myskia"] = {
305574,
},
["Champ rituel"] = {
305575,
314297,
1307919,
},
["Choisir le portail d’orbe"] = {
305577,
},
["Invocation d’un orbe du Vide"] = {
305579,
312603,
},
["Création d’une endeuillée"] = {
305580,
},
["[DNT] Training Lightblade Tracker"] = {
305585,
},
["Collecte de fûts de Bière Bohème"] = {
305586,
306551,
},
["[DNT] Check Training Lightblades"] = {
305587,
},
["Collecte de fûts de Pression d’Or"] = {
305588,
306639,
},
["Invocation de yack - Bière Bohème"] = {
305590,
},
["Invocation de yack - Pression d’Or"] = {
305591,
},
["Mécanotrotteur de Mécagone"] = {
305592,
},
["Aller sur la côte Sauvage"] = {
305598,
},
["Fin de la conversation"] = {
305600,
314946,
},
["Choisir le portail cible"] = {
305605,
},
["Buuuuuut !"] = {
305607,
},
["Dispersion nécrotique"] = {
305622,
},
["Lévitation de graine"] = {
305623,
},
["Sombre manifestation"] = {
305625,
308903,
308904,
308908,
312111,
312117,
312125,
},
["Ailes noires"] = {
305663,
},
["Renvoi de l’amiral Garrick"] = {
305666,
},
["Donner un coup de pied"] = {
305668,
305669,
313116,
313117,
313206,
},
["Munition explosive"] = {
305672,
305674,
305708,
305717,
305718,
312119,
312121,
312260,
},
["Alerte au Naphtrémens A"] = {
305673,
},
["Sombre égide"] = {
305675,
},
["Alerte au Naphtrémens B"] = {
305677,
},
["Alerte au Naphtrémens C"] = {
305678,
},
["Évent de congélation"] = {
305680,
},
["Trigger Chatty Citizens [ DNT]"] = {
305685,
310030,
310040,
},
["Kill Credit: Bolt of Cloth Found"] = {
305688,
},
["Kill Credit: Old Gods Book Found"] = {
305689,
},
["Flèche vers le haut"] = {
305691,
},
["La tournée des stèles du vice 001"] = {
305695,
},
["La tournée des stèles du vice - nettoyage"] = {
305696,
305704,
},
["La tournée des stèles du vice 002"] = {
305700,
},
["Trigger Eitrigg go stand captive [ DNT]"] = {
305702,
},
["La tournée des stèles du vice 003"] = {
305705,
},
["La tournée des stèles du vice 004"] = {
305707,
},
["Cancel Tied up Aura [ DNT]"] = {
305709,
},
["Ping Nathanos for Rp exit  [DNT]"] = {
305711,
},
["Général Draven"] = {
305713,
305714,
305715,
},
["Redimensionneur"] = {
305716,
313269,
325345,
325346,
},
["Coup de Redimensionneur"] = {
305721,
305724,
305742,
},
["Fracas obsidien"] = {
305722,
314909,
314911,
315098,
},
["[INTERNAL, DNT] Mana Plus"] = {
305725,
},
["[INTERNAL, DNT] Mana Minus"] = {
305726,
},
["Activer l’évent de congélation"] = {
305728,
},
["Activer l’évent de carbonisation"] = {
305733,
},
["Orientation"] = {
305745,
305746,
305748,
},
["Summon Lindie Springstock Guardian (DNT)"] = {
305750,
},
["Javelot de justice"] = {
305752,
},
["Porter un javelot kyrian"] = {
305753,
324308,
},
["Ping Lindie (DNT)"] = {
305754,
},
["Lindie Desummon (DNT)"] = {
305756,
},
["Sans pitié"] = {
305759,
350223,
358588,
358589,
358592,
358596,
358602,
358805,
442612,
442613,
472660,
},
["Œil du Geôlier"] = {
305760,
336355,
347216,
348254,
348782,
348783,
351068,
},
["Création d’une plante-torche du veilleur"] = {
305761,
},
["Loyalist Override Aura [DNT]"] = {
305763,
},
["Création d’une fatalée"] = {
305764,
},
["Unité de charge bondissante"] = {
305768,
},
["Proche du bord du pont"] = {
305770,
},
["Ambition"] = {
305772,
},
["Summon Darkmaul Plains Questgivers (DNT)"] = {
305776,
305777,
305778,
305779,
},
["Test Sound Frostbolt [DNT]"] = {
305783,
},
["Chevaucher le yack"] = {
305789,
305928,
306306,
},
["Bottes aliénantes en cuir des tourbières"] = {
305795,
},
["Bottes troublantes en cuir des tourbières"] = {
305796,
},
["Jambières aliénantes en cuir des tourbières"] = {
305798,
},
["Jambières indicibles en cuir des tourbières"] = {
305799,
},
["Grèves troublantes en écailles rocheuses"] = {
305800,
},
["Bottes indicibles en écailles rocheuses"] = {
305801,
},
["Bottes aliénantes en écailles rocheuses"] = {
305802,
},
["Bottes troublantes en écailles rocheuses"] = {
305803,
},
["Jambières troublantes en cuir des tourbières"] = {
305804,
},
["Bottes indicibles en cuir des tourbières"] = {
305805,
},
["Grèves aliénantes en écailles rocheuses"] = {
305806,
},
["Grèves indicibles en écailles rocheuses"] = {
305807,
},
["Au sud"] = {
305808,
305811,
},
["Au nord"] = {
305809,
},
["Trajet sud"] = {
305812,
},
["Annuler l’incantation sud"] = {
305813,
},
["Boar Charge Convo (DNT)"] = {
305815,
},
["Chevauchée de yack"] = {
305819,
305927,
},
["Annulation de chevauchée de yack"] = {
305821,
305906,
305929,
306173,
},
["Garde-mort nécrotique"] = {
305824,
305825,
305828,
305829,
305854,
306200,
},
["Cancel All Skeletal Army Spells (DNT)"] = {
305830,
},
["Echelon's Watchful Gaze [DNT]"] = {
305831,
},
["[DNT] Solar Beam"] = {
305834,
305878,
315386,
},
["Ceinturon indicible en osménite"] = {
305838,
},
["Ceinturon aliénant en osménite"] = {
305839,
},
["Ceinturon troublant en osménite"] = {
305840,
},
["Garde-jambes indicibles en osménite"] = {
305841,
},
["Garde-jambes aliénants en osménite"] = {
305842,
},
["Garde-jambes troublants en osménite"] = {
305843,
},
["Destructeur tempête-d’acier du combattant remarquable"] = {
305858,
305859,
305860,
},
["Discombobulateur du combattant remarquable"] = {
305861,
305862,
305863,
},
["[DNT] Floating Journal"] = {
305865,
},
["Coup de rayon de miel"] = {
305867,
},
["[DNT] Solar Rays"] = {
305868,
},
["[DNT] Empowered"] = {
305869,
1240049,
1240050,
},
["Statue Visual"] = {
305871,
316415,
},
["Fluide viscéral"] = {
305872,
305875,
305892,
},
["[DNT] Ping Mirror Controller"] = {
305874,
},
["Contrôler le lieu - disparition lente"] = {
305876,
},
["Fourrure miellée"] = {
305877,
},
["[DNT] In Trigger"] = {
305879,
},
["[DNT] Lens Tracker"] = {
305883,
},
["[DNT] Objective Credit"] = {
305884,
306180,
306201,
307356,
307544,
307958,
308039,
308301,
312844,
312999,
313022,
313029,
313156,
313225,
313243,
313466,
313520,
313540,
314015,
314034,
314072,
314094,
314192,
315456,
315461,
315464,
315625,
315665,
315728,
316946,
317318,
317371,
317470,
317520,
317560,
317689,
321158,
},
["Verrou arcanique"] = {
305885,
370678,
1293530,
},
["Reunion (DNT)"] = {
305893,
326678,
},
["Reverse Cast Ride Seat 7"] = {
305895,
},
["[DNT] Credit - Statue Pushed"] = {
305896,
306903,
},
["Venin ardent"] = {
305898,
305902,
},
["Invocation de Drog"] = {
305899,
},
["Des purotins sont proches"] = {
305903,
},
["Serrer les points de suture"] = {
305904,
},
["Échelon tape du pied"] = {
305914,
},
["[DNT] Buried"] = {
305923,
305965,
305967,
305986,
315349,
},
["Stèle du vice"] = {
305924,
},
["Annuler l’incantation : aura de chevauchée"] = {
305925,
},
["[DNT] Summon Amathet Healer"] = {
305931,
},
["[DNT] Summon Amathet Melee"] = {
305932,
},
["[DNT] Summon Amathet Paladin"] = {
305933,
},
["Traitement à haute température radical"] = {
305935,
},
["Sceptre ensorceleur du combattant remarquable"] = {
305936,
305937,
305938,
},
["[DNT] Death Effect"] = {
305939,
},
["Lunettes à engrenages essentielles"] = {
305940,
},
["Lunettes à engrenages supérieures"] = {
305941,
},
["Lunettes à engrenages 4-N0M-4-L13"] = {
305942,
},
["Bésicles synthétiques essentielles"] = {
305943,
},
["Bésicles synthétiques supérieures"] = {
305944,
},
["Bésicles synthétiques 4-N0M-4-L13"] = {
305945,
},
["Binocles orthogonaux essentiels"] = {
305946,
},
["Binocles orthogonaux supérieurs"] = {
305947,
},
["Binocles orthogonaux 4-N0M-4-L13"] = {
305948,
},
["Verres bifocaux bioniques essentiels"] = {
305949,
},
["Verres bifocaux bioniques supérieurs"] = {
305950,
},
["Verres bifocaux bioniques 4-N0M-4-L13"] = {
305951,
},
["Calice du combattant remarquable ciselé"] = {
305952,
305953,
305954,
},
["Ping Chen to Ride Yak"] = {
305955,
},
["Ping Li Li to Ride Yak"] = {
305956,
},
["Demander aux invocations d’enfourcher leurs montures"] = {
305957,
},
["Invocation de Rondel"] = {
305962,
318642,
},
["Jet de tonneau de bière"] = {
305963,
},
["Destruction de tonneau de bière"] = {
305964,
306599,
},
["Zone d’exclusion aérienne !"] = {
305969,
},
["Autorisation de vol"] = {
305970,
},
["Image miroir de cible d’Espionnage"] = {
305972,
305998,
305999,
},
["Honte à vous ! Honte à vous ! Honte à vous !"] = {
305973,
},
["Vignette Triggered Conversation"] = {
305976,
305984,
305985,
306003,
306073,
},
["Des purotins sont proches - nettoyage"] = {
305979,
},
["Jonc orné d’un œil de léviathan sans pareil"] = {
305980,
},
["Jonc orné d’un œil de léviathan éveillé"] = {
305981,
},
["Jonc orné d’un œil de léviathan délié"] = {
305982,
},
["Ping Dredgers"] = {
305983,
},
["Semonce de l’Accusatrice"] = {
305987,
305988,
},
["Ping Dredgers 02"] = {
305989,
},
["Eavesdrop Target Visual"] = {
305990,
},
["Pierre d’alchimiste sans pareille"] = {
305992,
},
["Pierre d’alchimiste éveillée"] = {
305993,
},
["Pierre d’alchimiste déliée"] = {
305994,
},
["Trap Visuals"] = {
306002,
},
["Ping: Honored Fearstalkers"] = {
306006,
},
["[DNT] Ping Gems"] = {
306024,
},
["[DNT] Activated"] = {
306025,
},
["[DNT] Gem Visual"] = {
306027,
},
["Crachat de miel"] = {
306028,
},
["Lecture de stèle du vice"] = {
306069,
306246,
306248,
306250,
306251,
310270,
310276,
310282,
310287,
310294,
310301,
310307,
319046,
319050,
},
["Serviteurs déchus : inquisiteur Gnshal"] = {
306075,
},
["Serviteurs déchus : Rexxar"] = {
306076,
},
["Dette impayée"] = {
306077,
},
["NPC Hide (DNT)"] = {
306088,
306122,
},
["NPC Cancel Hide (DNT)"] = {
306089,
306123,
306155,
},
["Matériaux de destruction"] = {
306091,
},
["Appel de vita"] = {
306092,
},
["Torment Visuals"] = {
306093,
},
["[DNT] Launch Quest"] = {
306094,
442338,
442351,
442354,
443365,
443367,
443368,
469570,
469571,
470001,
470002,
470003,
1228253,
1228255,
1228256,
1228257,
1228258,
1228259,
1228385,
1228387,
1228388,
1228389,
1228390,
1228391,
1228392,
1228393,
1228394,
1228395,
1228396,
1228397,
1228398,
1228399,
1228400,
1228401,
1228402,
1228403,
1228404,
1228405,
1228406,
1228407,
1228408,
1228409,
1228410,
1228411,
1228412,
1228413,
1228414,
1228415,
1228416,
1228417,
1228418,
1228419,
1228420,
1228421,
1228422,
1228423,
1228424,
1228425,
1228426,
1228427,
1228428,
1229085,
1229086,
1229087,
1229088,
1229089,
1229090,
1229091,
1229092,
1229093,
1229094,
1229095,
1229096,
1229097,
1229098,
1229099,
1229100,
1229101,
1229102,
1229103,
1229104,
1229105,
1229106,
1229107,
1229108,
1229109,
1229110,
1229111,
1229112,
1229113,
1229250,
1229251,
1229252,
1229253,
1229254,
1229257,
1229273,
1229277,
1229349,
1229351,
1229356,
1229357,
1229358,
1229359,
1229360,
1229361,
1235856,
1242651,
1242652,
1242655,
1242656,
1242657,
1242658,
1242659,
1242660,
1242661,
1242663,
1252969,
1252970,
1252971,
1252972,
1301556,
1301557,
1301558,
1310048,
1310049,
1310050,
1310057,
1310063,
1310066,
1310067,
1310068,
1310069,
1318528,
1318530,
1318531,
1318533,
1318534,
1326877,
},
["Receive Necrotic Gems (DNT)"] = {
306096,
},
["Cleansing Light Visual 2"] = {
306098,
},
["Cleansing Light Visual 3"] = {
306099,
},
["Zephyr State (DNT)"] = {
306102,
},
["Traction inévitable"] = {
306106,
},
["Ride Austin Huxworth (DNT)"] = {
306112,
},
["Riding Austin Huxworth (DNT)"] = {
306113,
},
["Cancel Austin Huxworth Vehicle (DNT)"] = {
306116,
},
["Mutation infectieuse"] = {
306121,
306775,
},
["Effet de déplacement de cadavre"] = {
306124,
},
["Aspirant d’escorte"] = {
306130,
},
["Armure tactique X-52"] = {
306131,
307174,
313293,
313300,
313421,
313633,
313728,
},
["Kill Credit: Mogu Armies Surveyed"] = {
306134,
},
["Summon Meredy Huntswell (DNT)"] = {
306143,
},
["[DNT] Hauling"] = {
306144,
},
["Summon Austin Huxworth (DNT)"] = {
306145,
},
["[DNT] Check Gems"] = {
306147,
},
["[DNT] Scout Assignment"] = {
306148,
},
["Wyverne pour Tranchecolline"] = {
306151,
},
["Activation du test D"] = {
306157,
},
["Rencontre de Denathrius"] = {
306159,
315617,
},
["Lumière de réanimation"] = {
306161,
},
["Rayon de renaissance"] = {
306162,
},
["Chevaucher la wyverne"] = {
306164,
326310,
},
["Ghoul Attack (DNT)"] = {
306166,
},
["Remove Weapons (DNT)"] = {
306167,
},
["Attraction du Vide"] = {
306168,
357518,
357651,
},
["Retour à la porte"] = {
306170,
306182,
306185,
},
["Invocation de Magni"] = {
306171,
306172,
},
["Voir la conversation"] = {
306174,
306607,
},
["Chevauchée"] = {
306178,
},
["[DNT] Crystal Tracker"] = {
306179,
},
["Aura de pression"] = {
306181,
},
["Vide déchaîné"] = {
306184,
426458,
426461,
426463,
426466,
447019,
1231933,
1231934,
},
["Porteur d’esprit égaré"] = {
306186,
},
["[DNT] Credit - Power Crystal"] = {
306189,
},
["Hurlement de douleur"] = {
306199,
},
["Fléau des orgueilleux"] = {
306210,
306213,
307352,
},
["Téléportation de coffre bonus"] = {
306212,
306215,
306221,
306239,
},
["En voyage"] = {
306217,
1250026,
},
["Retour à la vie"] = {
306218,
306232,
306237,
306244,
341279,
},
["Folie : Échec critique"] = {
306220,
},
["Échec critique"] = {
306222,
},
["Passage vers l’Ombreterre"] = {
306223,
306233,
306238,
306245,
341278,
},
["Conversation d’intro d’Irion"] = {
306227,
},
["[DNT] Ping Prisoner"] = {
306235,
316382,
316933,
},
["Folie : Pieds brûlés"] = {
306241,
},
["Proche de l’inquisiteur Sorin"] = {
306252,
},
["Proche de l’inquisiteur Petre"] = {
306253,
},
["Proche de l’inquisitrice Otilia"] = {
306254,
},
["Pieds brûlés"] = {
306255,
306275,
313963,
315385,
},
["Panthère à l’affût"] = {
306652,
306672,
},
["Charge du chambellan dans la cathédrale"] = {
306262,
},
["[DNT] Barking"] = {
306264,
306265,
},
["Contrôle du lieu"] = {
306266,
345291,
354170,
},
["Vol rapide du grand chambellan"] = {
306267,
},
["[DNT] Prisoner Tracker"] = {
306270,
},
["[DNT] Spawn Boss"] = {
306271,
306558,
336120,
336130,
336131,
345707,
345708,
346457,
},
["Control Location - Boss Spawn"] = {
306274,
},
["[DNT] Kill Credit: Anima Collector 2"] = {
306276,
},
["Secousse de pollen"] = {
306277,
306278,
},
["Exposition instable"] = {
306279,
},
["Toile collante"] = {
306280,
},
["Lightning Bolt (DNT)"] = {
306285,
},
["Téléportation auprès de l’Accusatrice volant dans la cathédrale"] = {
306286,
},
["Rituel interdit"] = {
306290,
440306,
440324,
440326,
440606,
440679,
440680,
440754,
440913,
440914,
442238,
442239,
442253,
454778,
1282570,
1291717,
1291719,
1291720,
1291776,
1291866,
1291902,
1291903,
1292868,
1292871,
},
["[DNT] Kill Credit: Anima Collector 3"] = {
306291,
},
["[DNT] Kill Credit: Anima Collector 1"] = {
306292,
347626,
},
["Mana interdit"] = {
306293,
306295,
306296,
306301,
310611,
312367,
315305,
315306,
},
["Annuler l’évacuation"] = {
306297,
},
["Annuler le changement de phase"] = {
306302,
},
["Rituel de l’Accusatrice"] = {
306303,
},
["Ravenous Soul Creature Cosmetics"] = {
306307,
},
["Soul Flay Invisiblity Cosmetic"] = {
306309,
312233,
},
["Orbe d’animatière"] = {
306316,
306318,
320582,
},
["Trait de pouvoir"] = {
306317,
308959,
308961,
309415,
319682,
327940,
331526,
345389,
345626,
345896,
},
["Ping: Huntmaster Banefist"] = {
306320,
},
["Venin de la trappe"] = {
306321,
},
["Escorte de l’Accusatrice"] = {
306329,
306330,
},
["Accuser Trap Visuals [DNT]"] = {
306335,
},
["See Sylvanas RTC Cutscene [ DNT]"] = {
306343,
},
["Summon Area Trigger"] = {
306345,
307889,
308696,
308697,
308698,
308699,
308700,
308701,
340777,
375272,
},
["Extraction d’anima"] = {
306346,
321250,
321254,
323368,
},
["Knockback Hint (DNT)"] = {
306357,
377541,
},
["Imploration du Vide"] = {
306365,
1221391,
1221395,
1221396,
1239412,
1239413,
1239415,
1244497,
1244498,
1244500,
},
["Annulation : escorte de l’Accusatrice"] = {
306367,
},
["Invocation d’animé décérébré"] = {
306369,
},
["Folie : Myopie"] = {
306370,
},
["Imprégnation d’animatière"] = {
306373,
306416,
306490,
306492,
},
["Myopie"] = {
306375,
309895,
309896,
309897,
309898,
},
["Accusatrice livrée"] = {
306376,
},
["Extraire l’anima"] = {
306378,
323973,
323978,
323980,
328806,
328813,
328825,
328979,
},
["Annulation : visuels de piège de l’Accusatrice"] = {
306379,
},
["Fin d’animatière"] = {
306382,
},
["Ambient Pedestal Ping"] = {
306385,
},
["Magie consommée"] = {
306386,
306387,
},
["Generic - Eject All Player Passengers"] = {
306390,
},
["Invocation d’animé enragé"] = {
306401,
},
["OLD AURA [DNT]"] = {
306411,
},
["Folie : Désynchronisation"] = {
306413,
},
["Razor Hill Army Client Scene Aura"] = {
306414,
},
["Nommé et humilié"] = {
306415,
306428,
306430,
310367,
310371,
310372,
319045,
319051,
},
["Bound (DNT)"] = {
306417,
319104,
319171,
},
["Grogneur loup-de-givre"] = {
306421,
},
["Invocation d’animé désorienté"] = {
306422,
306518,
306561,
},
["Hyène de caravane"] = {
306423,
},
["[DNT] Start Conversation"] = {
306425,
331128,
331135,
331137,
331139,
332190,
347358,
362031,
363071,
369321,
372698,
374901,
382642,
391879,
398263,
401995,
407109,
408409,
420595,
422647,
422825,
431071,
431072,
431073,
431074,
431355,
432435,
433120,
433866,
433924,
434468,
434775,
439176,
446076,
448538,
448540,
450350,
450368,
470496,
473082,
1214527,
1223025,
1223102,
1226580,
1226699,
1226713,
1226716,
1226726,
1226826,
1227647,
1234268,
1235296,
1235759,
1237367,
1237657,
1238934,
1239246,
1239253,
1240139,
1242451,
1244545,
1245753,
1245754,
1248846,
1258487,
1285710,
1285761,
1285771,
1285782,
1285789,
1285796,
1285814,
1285831,
1285832,
1285841,
1285843,
1285848,
1291489,
1294013,
1295005,
1316380,
1317522,
1317523,
1317524,
1317525,
1317526,
1317527,
1317529,
1317530,
1317531,
1317532,
1317533,
1317534,
1317535,
1317536,
1317537,
1317538,
1317539,
1317571,
1317573,
1317575,
1317576,
1317577,
},
["Friandise éthérienne"] = {
306426,
},
["Nommée et humiliée"] = {
306429,
310368,
310369,
310370,
310373,
319048,
319816,
},
["Nouveau nom d’animatière"] = {
306437,
},
["Guide des esprits égarés"] = {
306439,
306460,
306461,
306462,
},
["Meet with Sylvanas Credit [DNT]"] = {
306444,
},
["Lancer de ruche"] = {
306445,
},
["Chape ombreuse"] = {
306447,
306448,
},
["Membre de la congrégation du Bastion"] = {
306451,
},
["DES ABEEEIIILLES !"] = {
306459,
306463,
306467,
309571,
},
["Élixir d’Ouko Doukacque"] = {
306464,
306468,
306472,
},
["Porteur du maillet béni"] = {
306469,
},
["Rune de Vantus : Irion, l’empereur noir"] = {
306475,
306498,
},
["Rune de Vantus : Prophète Skitra"] = {
306476,
306504,
},
["Rune de Vantus : Sombre inquisitrice Xanesh"] = {
306477,
306503,
},
["Rune de Vantus : Conscience collective"] = {
306478,
306502,
},
["Rune de Vantus : Vexiona"] = {
306479,
306499,
},
["Rune de Vantus : Maut"] = {
306480,
306505,
},
["Rune de Vantus : Ny’alotha, la cité en éveil"] = {
306481,
306482,
306483,
306506,
},
["Rune de Vantus : Shad’har l’Insatiable"] = {
306484,
306501,
},
["Rune de Vantus : Drest’agath"] = {
306485,
306500,
},
["Condamnation de zone d’obélisque rituel"] = {
306493,
},
["Invocation d’obélisques rituels"] = {
306495,
},
["Open Void Portal Cosmetics"] = {
306510,
},
["Coup de masse collante"] = {
306511,
306512,
306514,
},
["Hurlement sinistre"] = {
306523,
},
["Semelles en feu"] = {
306524,
},
["Boisson délicieuse"] = {
306525,
},
["Appel de l’alpha"] = {
306527,
},
["Libérer Mobi"] = {
306528,
},
["Folie : Ombres terrifiantes"] = {
306531,
},
["Ombres terrifiantes"] = {
306532,
306545,
310173,
1279355,
},
["Célérité spectrale"] = {
306533,
306536,
306538,
},
["Éclair de l’ombre"] = {
306534,
306537,
},
["Forcer la cible actuelle à me chevaucher"] = {
306535,
328327,
},
["Pieds collants"] = {
306539,
},
["Ping Mobi"] = {
306540,
306549,
306554,
},
["Doug Test - Enter Jailers Tower At Level X"] = {
306543,
},
["[DNT] Web Spinning"] = {
306547,
},
["Frénésie écumante"] = {
306548,
},
["[DNT] Spider Tracker"] = {
306557,
},
["Speak with Lenara Credit [DNT]"] = {
306560,
},
["Bénédiction kyriane"] = {
306563,
306565,
},
["Purgation"] = {
306566,
},
["Compensation maldraxxi"] = {
306571,
306572,
},
["Don de Sylvarden"] = {
306573,
306574,
},
["Gratitude des Venthyr"] = {
306575,
306577,
},
["Annulation d’invocation de yack"] = {
306580,
},
["Rayon de portail du Vide"] = {
306582,
},
["Jambes de plomb"] = {
306583,
},
["Épée délestée"] = {
306590,
},
["Sacoche ensanglantée"] = {
306591,
},
["Sacoche de bienfaits de la nature"] = {
306592,
},
["Bourse de Venthyr"] = {
306593,
},
["Offre d’âmes"] = {
306594,
342027,
},
["Éradication d’âme"] = {
306595,
309696,
},
["Harmonisé"] = {
306596,
362426,
},
["Vide instable"] = {
306597,
306603,
306605,
306626,
306628,
306634,
306641,
316012,
316084,
316085,
316248,
472547,
472549,
1215163,
},
["[DNT] Remove Attunement"] = {
306598,
},
["Bottes de Bellaton"] = {
306604,
},
["Porter du limon miscible"] = {
306606,
},
["Crochet d’éviscération"] = {
306609,
306610,
306611,
},
["Racines de l’Arbre-Rêve"] = {
306615,
306623,
},
["Anneau du chaos"] = {
306617,
306618,
306646,
},
["[DNT] Dark Sermon Cover"] = {
306619,
},
["[DNT] Dark Sermon 01"] = {
306620,
},
["[DNT] Dark Sermon 02"] = {
306621,
},
["[DNT] Dark Sermon 03"] = {
306622,
},
["[DNT] Talk to Aspirants: Neutral Response"] = {
306624,
},
["Cilice de Denathrius"] = {
306625,
},
["Porter de la gelée méphitique"] = {
306630,
},
["Bouclier de sérénité"] = {
306633,
},
["Volée de rage"] = {
306635,
},
["Porter de l’huile visqueuse"] = {
306636,
},
["Explosion de Vide instable"] = {
306637,
},
["Gonflette"] = {
306638,
306668,
466525,
},
["Bassin de brassage"] = {
306640,
306664,
306665,
306666,
306728,
306737,
306741,
306742,
306744,
306781,
306782,
306783,
},
["Plongeon furieux"] = {
306642,
306644,
},
["Bassin du Vide"] = {
306643,
1235206,
},
["Verser la gelée méphitique"] = {
306648,
},
["Verser le limon miscible"] = {
306657,
},
["Verser l’huile visqueuse"] = {
306659,
},
["Émanation d’âme"] = {
306660,
306662,
306670,
319811,
319812,
319813,
324109,
348131,
358189,
358190,
358191,
358192,
},
["Interaction avec l’orbe du Vide"] = {
306663,
},
["Image miroir de vous - Futur"] = {
306675,
},
["Image miroir de vous - Passé"] = {
306676,
},
["Image miroir de vous"] = {
306677,
306699,
307565,
},
["Chasseur d’ombre"] = {
306680,
},
["[DNT] Positive Ping"] = {
306681,
387749,
},
["[DNT] Neutral Ping"] = {
306683,
},
["Serviteurs déchus : Vez’okk l’Enténébré"] = {
306685,
},
["Image de votre vous passé"] = {
306686,
},
["[UNUSED]Crush!"] = {
306689,
},
["Chargé à bloc !"] = {
306690,
401444,
},
["Miasme vivant"] = {
306692,
},
["Image de votre vous futur"] = {
306698,
},
["Val de la pureté"] = {
306701,
307065,
307066,
307081,
307609,
307740,
},
["Porter un tonneau"] = {
306708,
312430,
317397,
},
["Limon miscible"] = {
306713,
},
["Gelée méphitique"] = {
306719,
},
["[DNT] Digging Assignment"] = {
306720,
},
["[DNT] Guard Assignment"] = {
306721,
},
["Huile visqueuse"] = {
306722,
},
["[DNT] Armory Assignment"] = {
306723,
},
["[DNT] Medic Assignment"] = {
306724,
},
["Corne-d’Ébène soigné"] = {
306725,
},
["Annulation de Corne-d’Ébène soigné"] = {
306727,
},
["Renforcé par le vita"] = {
306732,
},
["Frappe ultime"] = {
306734,
315206,
},
["Cataclysme ardent"] = {
306735,
306751,
306948,
306949,
306956,
},
["Bouillie exhalée"] = {
306736,
},
["[DNT] Smash Door"] = {
306743,
},
["Chevaucher l’araignée"] = {
306745,
},
["Décimé"] = {
306746,
309860,
365423,
},
["Descendre de l’araignée"] = {
306747,
313121,
},
["Lueur du bord"] = {
306753,
306754,
306755,
306757,
306759,
306760,
306761,
343487,
1264173,
},
["Création du maillet"] = {
306762,
},
["Souffle de forge"] = {
306770,
},
["Faux gigantesque"] = {
306772,
},
["Corruption putréfiée"] = {
306776,
323171,
339262,
383599,
383602,
383603,
383766,
383768,
},
["Temporary Teleport: Cathedral Interior [DNT]"] = {
306784,
},
["Temporary Teleport: Accuser's Chamber [DNT]"] = {
306790,
},
["Résultats inattendus"] = {
306791,
},
["Temporary Teleport: Cathedral Exterior [DNT]"] = {
306792,
},
["Début du combat"] = {
306793,
332151,
},
["Incitation à la corruption"] = {
306796,
306855,
308090,
},
["Vile ingestion"] = {
306802,
},
["S.A.P.E."] = {
306808,
},
["[DNT] Anima Collector Defender Aura"] = {
306809,
},
["Chaudron squelette"] = {
306810,
},
["Porter la fiole"] = {
306812,
},
["Jared's Script Test Spell"] = {
306815,
},
["[UNUSED]Zapper Disintegration"] = {
306816,
},
["Frappe d’annulation"] = {
306819,
},
["Conversation de l’Accusatrice"] = {
306826,
},
["Décret élyséen"] = {
306830,
307046,
312941,
327839,
339893,
339894,
394985,
440341,
},
["Lancer d’essaim"] = {
306831,
306838,
},
["Annulation : conversation de l’Accusatrice"] = {
306832,
},
["Début de l’évènement de combat"] = {
306835,
},
["Agression téméraire"] = {
306844,
},
["[DNT] Pacify - Silence"] = {
306846,
},
["Concentrated Flame Cooldown (DNT)"] = {
306848,
},
["Battle of the Spires - Spawn Boss"] = {
306859,
},
["Appel d’un traqueur crépitant"] = {
306865,
},
["Appel d’un chasseur du Vide"] = {
306866,
},
["Credit [DNT]"] = {
306868,
306869,
306871,
374759,
404502,
404969,
429905,
452774,
452782,
452784,
452938,
456892,
468293,
470326,
472388,
473271,
473273,
473275,
1215766,
1216054,
1220841,
1231817,
1252034,
1252035,
1252036,
1252037,
1252038,
1252039,
1252040,
1252041,
1252042,
1252043,
1252044,
1259068,
1296042,
1296071,
1296083,
1296084,
},
["Frappe capacitance"] = {
306870,
},
["Projectile d’âme"] = {
306872,
352700,
},
["Explosion électrostatique"] = {
306875,
308864,
},
["Effondrement de l’ombre"] = {
306876,
361463,
},
["Don du Vide"] = {
306878,
306981,
306983,
306996,
307715,
307723,
310833,
1272847,
},
["Slug Jump"] = {
306879,
},
["Poursuite du rituel d’invocation"] = {
306880,
},
["Collecteur d’anima"] = {
306882,
324034,
327012,
332864,
336816,
},
["[DNT] Anima Collector"] = {
306885,
},
["Orgrimmar Army Client Scene Aura"] = {
306887,
},
["Folie : Ne pas regarder"] = {
306888,
306889,
},
["Ne pas regarder"] = {
306890,
},
["Aveuglé."] = {
306891,
},
["Drain d’anima"] = {
306892,
308627,
309556,
309560,
310984,
315698,
315699,
316086,
316843,
319572,
319573,
319574,
319728,
324167,
325421,
327658,
335334,
335681,
335856,
335859,
337221,
337383,
337387,
337395,
340701,
341331,
341335,
341342,
345782,
345783,
345787,
345788,
345790,
345791,
345793,
345795,
353988,
354230,
},
["[DNT][UNUSED] Area Trigger"] = {
306897,
},
["An Abyssal Opportunity - Quest Aura (DNT)"] = {
306906,
},
["[DNT] Condition Aura"] = {
306918,
324696,
324697,
},
["Ombres âme-morte"] = {
306919,
},
["[DNT] 8.2 Hotfix Fixing pacing mission tracking quest not being flagged in 8.1.5 Bug WOW8-107336"] = {
306925,
},
["Souffle ombreux"] = {
306928,
312528,
455838,
},
["Souffle bouillonnant"] = {
306929,
312529,
},
["Souffle entropique"] = {
306930,
312530,
},
["Chape nocive"] = {
306931,
306932,
},
["Chape entropique"] = {
306933,
306934,
},
["Modifier la couleur de la barre d’énergie (ombreux)"] = {
306943,
},
["Modifier la couleur de la barre d’énergie (bouillonnante)"] = {
306944,
},
["Modifier la couleur de la barre d’énergie (entropique)"] = {
306945,
},
["Crachat débilitant"] = {
306946,
306952,
306953,
307350,
307351,
307358,
307408,
},
["Fin de la phase B"] = {
306947,
},
["Folie : Illusions ténébreuses"] = {
306954,
306955,
306960,
319653,
},
["Récemment corrompu"] = {
306968,
},
["Don du Vide (registre véhicule de joueur)"] = {
306970,
},
["Bombe de folie"] = {
306971,
306973,
306978,
316197,
417691,
417706,
},
["Don du Vide (maintien registre véhicule de joueur)"] = {
306980,
},
["Bombe d’insanité"] = {
306984,
306985,
306986,
307564,
316224,
},
["Membrane adaptative"] = {
306988,
306990,
307052,
316847,
316848,
},
["Poudre aux yeux"] = {
306995,
307051,
},
["Recharge d’énergie - Phase B"] = {
306998,
},
["Regard sagace"] = {
307001,
352172,
},
["Maintien du culte"] = {
307004,
},
["Arena Inbounds Marker"] = {
307005,
},
["Folie contagieuse"] = {
307008,
307010,
307011,
307012,
},
["Statue de warg de mort"] = {
307009,
},
["Folie brûlante"] = {
307013,
307056,
307085,
307086,
309733,
},
["Coulée pyroclastique"] = {
307017,
},
["[DNT] Player Count Aura"] = {
307021,
307022,
307025,
370147,
370149,
370154,
410803,
410804,
410805,
414228,
414230,
414234,
415517,
415518,
415519,
415543,
415544,
415545,
},
["Transformation du dragon"] = {
307024,
},
["Renforcement d’Ashjra’kamas"] = {
307026,
},
["[DNT] Controller Periodic"] = {
307027,
410891,
415531,
415535,
432302,
},
["Régler la puissance sur 100%"] = {
307028,
},
["Portail maléfique"] = {
307029,
307043,
307057,
},
["Flaques de lave"] = {
307031,
307053,
},
["Canyon Army Client Scene Aura"] = {
307032,
},
["Invocation de sectateur fanatique"] = {
307034,
},
["Canyon Army Client Scene Aura Cancel"] = {
307036,
},
["Invocation de sectateur sinistre"] = {
307038,
},
["Invocation de sectateur envoûté"] = {
307039,
},
["Invocation de sectateur convaincu"] = {
307040,
},
["Antigène adaptatif"] = {
307042,
},
["Anticorps cauchemardesque"] = {
307044,
},
["GGO - Test Beam Channel"] = {
307054,
},
["Kyste régénérateur"] = {
307058,
},
["Excroissance mycélienne"] = {
307059,
307060,
307061,
307062,
417725,
417731,
},
["Formation kystique"] = {
307063,
307064,
307826,
313118,
313119,
},
["GGO - Test - Spatial Rift"] = {
307067,
},
["GGO - Test - Spatial Rift - Cast"] = {
307068,
},
["Invocation de traqueur en pierre"] = {
307069,
},
["Synthèse"] = {
307071,
307079,
307080,
311018,
317423,
},
["GGO - Test - Void Blink"] = {
307072,
},
["Puissance des Élus"] = {
307075,
307116,
307141,
316009,
316745,
338479,
338500,
338513,
338533,
338545,
338546,
338549,
338550,
338551,
338571,
338572,
338573,
338574,
338575,
},
["Lacératrice de l’effroi"] = {
307082,
307084,
},
["Chaudron éternel"] = {
307087,
307150,
307151,
307153,
307154,
307157,
},
["9.0 Professions - REUSE"] = {
307088,
307090,
307091,
},
["Explosion occipitale"] = {
307089,
307092,
315878,
315891,
},
["Potion d’Agilité spectrale"] = {
307093,
307159,
},
["Potion d’ombres endurcies"] = {
307094,
307160,
},
["Potion de clarté spirituelle"] = {
307095,
307161,
},
["Potion d’Intelligence spectrale"] = {
307096,
307162,
},
["Potion d’Endurance spectrale"] = {
307097,
307163,
},
["Potion de Force spectrale"] = {
307098,
307164,
},
["Réveil de traqueur en pierre"] = {
307099,
307226,
},
["Sérum antivenin spirituel"] = {
307100,
307165,
},
["Flacon spectral de puissance"] = {
307101,
307185,
},
["Flacon spectral d’Endurance"] = {
307103,
},
["Bourse d’alchimiste"] = {
307105,
},
["9.0 Alchemy - Modified Crafting Reagent 02"] = {
307106,
},
["9.0 Alchemy - Modified Crafting Reagent 03"] = {
307107,
},
["9.0 Alchemy - Modified Crafting Reagent 04"] = {
307108,
},
["Traqueur en pierre contrôlé"] = {
307113,
},
["Huile du cœur d’ombre"] = {
307118,
320798,
321382,
},
["Huile d’embaumeur"] = {
307119,
321389,
321393,
321442,
321444,
},
["Poudre de fatalée"] = {
307120,
},
["Poudre de plante-torche du veilleur"] = {
307121,
},
["Poudre d’endeuillée"] = {
307122,
},
["Poudre de courgineuse"] = {
307123,
},
["Poudre de belle-de-l’aube"] = {
307124,
},
["Poudre de belladone"] = {
307125,
},
["Tentacule couvert d’excroissances"] = {
307130,
307131,
307178,
307228,
307259,
313130,
313131,
313418,
313419,
313564,
313618,
313619,
317344,
317348,
317356,
317484,
},
["Apprendre les secrets de N’Zoth"] = {
307132,
315104,
},
["Secrets de forge de N’Zoth"] = {
307133,
},
["Secrets d’ingénierie de N’Zoth"] = {
307134,
},
["Secrets d’alchimie de N’Zoth"] = {
307135,
},
["Secrets de joaillerie de N’Zoth"] = {
307136,
},
["Secrets de travail du cuir de N’Zoth"] = {
307137,
},
["Secrets de couture de N’Zoth"] = {
307138,
},
["General Draven Trigger 001"] = {
307139,
},
["Lingot ombrepeur"] = {
307142,
307611,
},
["Pierre d’ombre"] = {
307143,
},
["Pierres en minerai"] = {
307144,
},
["Transmutation 9.0 : 04"] = {
307145,
},
["Transmutation 9.0 : 05"] = {
307146,
},
["Transmutation 9.0 : 06"] = {
307147,
},
["Transmutation 9.0 : 07"] = {
307148,
},
["Transmutation 9.0 : 08"] = {
307149,
},
["Flacon éternel"] = {
307166,
},
["Prison mentale"] = {
307169,
},
["Focalisateur du Vide"] = {
307172,
307175,
307176,
307219,
307220,
307221,
},
["Chapeau élégant"] = {
307179,
},
["Tentacule terrifiant"] = {
307180,
},
["Belle fleur"] = {
307181,
},
["[DNT] Automaton Caravan"] = {
307182,
},
["Tour du Geôlier : téléportation vers le niveau 5"] = {
307184,
},
["Flacon d’Endurance spectrale"] = {
307187,
},
["Tour du Geôlier : téléportation vers le niveau 10"] = {
307188,
},
["Tour du Geôlier : téléportation vers le niveau 15"] = {
307190,
},
["Tour du Geôlier : téléportation vers le niveau 20"] = {
307191,
},
["Pierre d’alchimiste spirituelle"] = {
307200,
},
["Contrôle de conscience collective de Ka’zir"] = {
307201,
315889,
},
["Voile d’ombre"] = {
307202,
362264,
362265,
362266,
1250738,
1250833,
},
["Déclencheur d’échec de Conscience collective"] = {
307204,
},
["Décimateur du Crépuscule"] = {
307206,
307212,
307218,
307250,
310225,
310237,
310238,
315762,
},
["Échec annulation dispersion de boss"] = {
307210,
},
["Contrôle de conscience collective de Tek’ris"] = {
307213,
315884,
},
["Stack Bosses Failure Prevention Dummy"] = {
307215,
},
["Résonance psionique"] = {
307217,
},
["General Draven Trigger 002"] = {
307229,
},
["General Draven Trigger 003"] = {
307230,
},
["Vide résonnant"] = {
307232,
307236,
317014,
317020,
317022,
317029,
318280,
318485,
318486,
1225878,
1225879,
1225880,
1225883,
1225886,
1225887,
1225889,
},
["Écho du Vide"] = {
307233,
1239409,
1242996,
1243024,
1243026,
1245975,
},
["Visage des ombres mortelles"] = {
307238,
316559,
},
["Adieux terminés"] = {
307239,
},
["Éruption de bouillie"] = {
307240,
311849,
},
["Déserteur de Nazjatar"] = {
307241,
},
["Nazjatar Deserter - Shard Tracker"] = {
307242,
},
["Nazjatar Deserter"] = {
307243,
},
["World State Tracker"] = {
307244,
309017,
},
["Baril d’éther"] = {
307252,
},
["Gyrocoptère de safari d’explorateur"] = {
307256,
449833,
},
["Folie : Assoiffé de sang"] = {
307257,
311344,
},
["Peur du noir"] = {
307261,
430823,
441390,
441633,
1266682,
},
["Marcheur des dunes d’explorateur"] = {
307263,
},
["Rikki"] = {
307264,
},
["Hémorragie horrifique"] = {
307270,
307290,
307293,
307299,
307306,
316866,
},
["Âme torturée et enchaînée"] = {
307272,
},
["Œil frémissant"] = {
307273,
},
["Œil pédonculé"] = {
307276,
307301,
},
["[DNT] Encroaching Shadows (Recently Targeted)"] = {
307280,
},
["Contrôle du Déminator 5000"] = {
307286,
},
["Reverse Cast Dummy Spell (Current Target)"] = {
307288,
},
["Activation de la connexion"] = {
307294,
},
["Stonehead Pickup + Throw Outside (Reverse Cast)"] = {
307295,
},
["Stonehead Pickup + Throw Outside"] = {
307296,
},
["Calia visible"] = {
307298,
},
["Œil arraché"] = {
307300,
},
["Évènement de forestiers"] = {
307302,
},
["Éclair capacitant"] = {
307303,
310121,
},
["Permanent Feign Death [DNT]"] = {
307309,
},
["Parcourir le réseau"] = {
307310,
308356,
343935,
343936,
343938,
343939,
343940,
343941,
343945,
343946,
},
["Tête-de-Caillasse - ramasser (annulation d’incantation)"] = {
307321,
},
["Stonehead Pickup + Throw Inside (Reverse Cast)"] = {
307322,
307341,
},
["Stonehead Pickup + Throw Inside"] = {
307323,
307346,
},
["Stonehead Pickup + Hold (Reverse Cast)"] = {
307324,
},
["Stonehead Pickup + Hold"] = {
307325,
},
["Alimenté par anima"] = {
307326,
},
["Expulsion d’anima"] = {
307327,
307329,
308003,
324248,
324249,
329131,
335721,
339768,
344489,
},
["[DNT] Shadowy Dome State"] = {
307336,
},
["Lien d’âme : Nadjia la Lame fantôme"] = {
307337,
},
["Interconnexion"] = {
307340,
312810,
},
["[DNT] Mending Amber"] = {
307342,
},
["Résidu ténébreux"] = {
307343,
},
["Relâchez-moi (extérieur)"] = {
307347,
307348,
343293,
},
["Conversation : objection du contremaître"] = {
307353,
307360,
},
["Timbre aliénant"] = {
307354,
},
["[DNT] Credit - Mending Amber"] = {
307355,
},
["Cancel Conversation: Welcome"] = {
307362,
},
["Nadjia la Lame fantôme est proche"] = {
307363,
},
["Invocation de Nadjia la Lame fantôme"] = {
307364,
360338,
},
["Ping Messengers"] = {
307366,
},
["Lesser Aqir Dummy"] = {
307369,
},
["Totem agrandisseur"] = {
307378,
},
["Cosmetic - ChannelCastOmni Breakable (Anima Orb)"] = {
307379,
},
["Absorption de duo d’insectes"] = {
307380,
},
["Potion d’exorcismes renforcés"] = {
307381,
307494,
},
["Potion de feu fantomatique"] = {
307382,
307495,
},
["Potion d’éveil divin"] = {
307383,
307496,
},
["Potion de fixation mortelle"] = {
307384,
307497,
},
["[DNT] Hive Tracker"] = {
307385,
},
["Fausse lettre de condamnation"] = {
307386,
},
["[DNT] Spawn Queen"] = {
307387,
},
["Agrandi"] = {
307391,
314785,
},
["Agrandissement"] = {
307392,
},
["Relâchez-moi (intérieur)"] = {
307394,
},
["Assaut malveillant"] = {
307396,
310298,
310311,
310315,
311267,
311268,
311269,
},
["9.0 Hearthstone Test"] = {
307397,
},
["Perte de signal !"] = {
307398,
},
["Blessures d’ombre"] = {
307399,
310455,
314905,
314906,
315882,
},
["[DNT] TEMP: Elevator Skip - UP"] = {
307404,
},
["[DNT] TEMP: Elevator Skip - DOWN"] = {
307406,
},
["Expulsion des émotions"] = {
307407,
307409,
},
["[DNT] Small Emotion Spawn"] = {
307412,
},
["[DNT] Big Emotion Spawn"] = {
307413,
},
["LUIS TEST - Enchant"] = {
307414,
},
["Enchant Visual - Test - LIA"] = {
307418,
},
["Vol avec Draka"] = {
307422,
332742,
},
["Potion de lucidité temporaire"] = {
307423,
},
["Assemblage du maillet tonal"] = {
307426,
},
["[DNT] Kill Credit: Bell 01"] = {
307428,
},
["[DNT] Kill Credit: Bell 02"] = {
307429,
},
["[DNT] Kill Credit: Bell 03"] = {
307430,
},
["Fleshbeast Spawn In"] = {
307431,
},
["Invocation de Meera"] = {
307437,
},
["Meera est proche"] = {
307439,
},
["Étincelle radieuse"] = {
307443,
307747,
312950,
314450,
376103,
376105,
440336,
},
["Projection illusoire"] = {
307445,
307725,
307861,
313349,
},
["Attach to Player [DNT]"] = {
307449,
364880,
365564,
365566,
},
["Appel de technique - Incinération 01"] = {
307450,
},
["Appel de technique - Incinération 02"] = {
307451,
},
["Le Vide déchaîné"] = {
307453,
307491,
307492,
1233929,
},
["Vulnérabilité à l’Étincelle radieuse"] = {
307454,
376104,
},
["Appel de technique - Cataclysme ardent 01"] = {
307455,
},
["Appel de technique - Cataclysme ardent 02"] = {
307456,
},
["Appel de technique - Fin de la phase B"] = {
307457,
},
["Appel de technique - Début de la phase B"] = {
307458,
},
["Carriage Ride Conversation"] = {
307459,
},
["Tue le personnage-joueur 01"] = {
307460,
},
["Consommer la marque"] = {
307461,
},
["Tue le personnage-joueur 02"] = {
307462,
},
["Tue le personnage-joueur"] = {
307463,
329868,
329869,
329870,
331419,
331420,
331421,
333414,
333415,
333416,
},
["Kill Credit: Mark of the Amalgamated"] = {
307466,
},
["[DNT] Dark Beer Bubbles"] = {
307468,
},
["Couverture d’Écrasement et Dissolution"] = {
307469,
},
["Invocation de purotin"] = {
307474,
307934,
324206,
324216,
329902,
337703,
337872,
337906,
337908,
},
["Bavardage hauts faits"] = {
307475,
},
["Arrêt du véhicule purotin"] = {
307477,
},
["Contrôle de Purotin"] = {
307479,
307926,
},
["Lancer de purotin"] = {
307480,
},
["Bouton de lancer"] = {
307481,
},
["[DNT] Decal + Spawn"] = {
307484,
},
["Sonnaille de purification"] = {
307486,
},
["Aura de pâtée vivante"] = {
307487,
},
["Gain de vitesse périodique de la pâtée vivante"] = {
307489,
},
["Entourage de Théotar"] = {
307508,
309026,
},
["Sanity Lost [DNT]"] = {
307509,
},
["Vulnérable à la Lumière"] = {
307511,
324682,
},
["Nimbé de ténèbres"] = {
307512,
382507,
},
["Submergé par la Lumière"] = {
307513,
},
["Matériaux exploités"] = {
307515,
},
["Maîtrise de l’assainissement"] = {
307517,
},
["Chasseur de visions"] = {
307518,
312562,
312583,
312585,
472265,
472266,
472267,
},
["Vue limpide"] = {
307519,
312628,
312629,
472238,
472246,
472248,
},
["Cartographie des visions"] = {
307520,
},
["Réorganisation des visions"] = {
307525,
},
["Manuel d’utilisation de l’orbe"] = {
307527,
470990,
},
["Don des Titans"] = {
307528,
313698,
443264,
472270,
},
["[DNT] Self Periodic Stun"] = {
307534,
319744,
},
["Canalisation d’anima"] = {
307535,
342262,
},
["[DNT] Noodle Cart"] = {
307536,
},
["[DNT] Broken Cart"] = {
307538,
},
["Conversation Blocker: Dark Start [DNT]"] = {
307539,
344777,
376628,
},
["Conversation Blocker: Dark End [DNT]"] = {
307541,
},
["Conversation Blocker: Light Start [DNT]"] = {
307542,
},
["Conversation Blocker: Light End [DNT]"] = {
307543,
},
["Invocation d’un goinfre dévoreur"] = {
307548,
},
["Invocation : menaces des purotins [Venthyrs]"] = {
307549,
},
["Remove All Sanity Aura Stacks [DNT]"] = {
307550,
},
["Choisir une vision"] = {
307551,
},
["Status: 75% Sanity [DNT]"] = {
307554,
},
["Status: 50% Sanity [DNT]"] = {
307555,
},
["Status: 25% Sanity [DNT]"] = {
307556,
},
["Status: 0% Sanity [DNT]"] = {
307557,
},
["Chair de N’Zoth"] = {
307558,
},
["Sang acide"] = {
307560,
307561,
313671,
313676,
},
["Présence de N’Zoth"] = {
307562,
307563,
},
["Attaquer les ennemis les plus proches"] = {
307568,
},
["Ouvrir la porte verrouillée"] = {
307570,
},
["Feindre la mort permanent (kit d’animation assis au sol)"] = {
307573,
},
["Invocation : vandale de la tourbière"] = {
307578,
337460,
},
["Don d’absorption de boss"] = {
307579,
},
["Dismiss Pronk [DNT]"] = {
307580,
},
["[DNT] Generic - Kyrian Beam"] = {
307584,
},
["[DNT] Reverse Missile"] = {
307585,
342685,
356396,
1266046,
1266047,
},
["Abysse dévoré"] = {
307586,
307839,
309853,
310028,
310117,
315291,
},
["[DNT] Energize Taplist: Minus Mob"] = {
307590,
},
["Bonté du bosquet"] = {
307595,
},
["Jardin luxuriant"] = {
307597,
},
["Bosquet inondé de soleil"] = {
307598,
307602,
},
["Appel d’essaim de scarabées"] = {
307599,
},
["[DNT] Ping Dredger"] = {
307600,
},
["Appel d’essaim volant - Groupe 1"] = {
307601,
},
["Jeu d’adresse - maintenir"] = {
307604,
},
["Canopée assombrissante"] = {
307605,
307612,
},
["Jeu d’adresse - attendre"] = {
307606,
},
["Inside Carapace (P2-P3)"] = {
307607,
},
["Jeu d’adresse - chercher"] = {
307614,
},
["Inside Carapace (P4)"] = {
307617,
},
["Modification de vitesse de monture : monture volante légendaire"] = {
307619,
},
["Modification de vitesse de monture : monture volante épique"] = {
307620,
},
["Modification de vitesse de monture : monture volante standard"] = {
307621,
},
["Modification de vitesse de monture : monture terrestre épique"] = {
307622,
},
["Modification de vitesse de monture : monture terrestre standard"] = {
307623,
},
["[DNT] Ping Dredgers Objective Complete"] = {
307624,
307924,
},
["Ascension fanatique"] = {
307625,
307729,
310826,
},
["Invocation d’escorte venthyr"] = {
307626,
307627,
},
["Jeu d’adresse - lancé"] = {
307628,
},
["Invocation d’escorte faë"] = {
307629,
307630,
},
["Invocation d’escorte de nécro-seigneur"] = {
307633,
307634,
},
["Évolution accélérée"] = {
307635,
307636,
307637,
308227,
},
["Cœur des ténèbres"] = {
307639,
307645,
316101,
317137,
},
["Quest - Self Stun (2 sec, Hidden)"] = {
307640,
},
["Jeu d’adresse - impact"] = {
307643,
},
["Sagesse et fureur"] = {
307647,
307652,
},
["Monture en éléthium"] = {
307648,
},
["9.0 Blacksmithing - Crafted Reagent 03"] = {
307649,
},
["9.0 Blacksmithing - Crafted Reagent 04"] = {
307650,
},
["Sylvanage"] = {
307654,
},
["Andouïe"] = {
307655,
},
["Étreinte de la sagesse"] = {
307660,
},
["Arbre prodigue"] = {
307661,
307662,
},
["Cuirasse de cérémonie"] = {
307663,
},
["Solerets de cérémonie"] = {
307664,
},
["Gantelets de cérémonie"] = {
307665,
},
["Heaume de cérémonie"] = {
307666,
},
["Grèves de cérémonie"] = {
307667,
},
["Espauliers de cérémonie"] = {
307668,
},
["Sangle de cérémonie"] = {
307669,
},
["Garde-bras de cérémonie"] = {
307670,
},
["Bouclier de cérémonie"] = {
307671,
},
["Hache de cérémonie"] = {
307672,
},
["Rage accablante"] = {
307673,
374037,
382767,
},
["Masse de cérémonie"] = {
307674,
},
["Rapière de cérémonie"] = {
307675,
},
["Faucheuse de cérémonie"] = {
307676,
},
["Pilonneur de cérémonie"] = {
307677,
},
["Claymore de cérémonie"] = {
307678,
},
["Lame de cérémonie"] = {
307679,
},
["Perforeuse de cérémonie"] = {
307680,
},
["Lance de cérémonie"] = {
307681,
},
["Glaive de guerre de cérémonie"] = {
307682,
},
["[DNT] Inactive"] = {
307693,
},
["Garde-bras ombrepeur"] = {
307705,
332006,
332041,
338976,
},
["Sangle ombrepeur"] = {
307706,
332007,
332042,
338975,
},
["Espauliers ombrepeur"] = {
307707,
332008,
332043,
338974,
},
["Grèves ombrepeur"] = {
307708,
332009,
332044,
338972,
},
["Heaume ombrepeur"] = {
307709,
332010,
332045,
338971,
},
["Gantelets ombrepeur"] = {
307710,
332011,
332046,
338970,
},
["Solerets ombrepeur"] = {
307711,
332012,
332047,
338969,
},
["Cuirasse ombrepeur"] = {
307712,
332013,
332048,
338968,
},
["Illusion du prophète"] = {
307713,
307714,
307788,
},
["Pierre à aiguiser poreuse"] = {
307717,
},
["Pierre à aiguiser d’ombre"] = {
307718,
},
["Pierre de lest poreuse"] = {
307719,
},
["Pierre de lest d’ombre"] = {
307720,
},
["Passe-partout en læstrite"] = {
307721,
346245,
},
["Assistance pour le raid"] = {
307726,
},
["Champignomancien"] = {
307727,
343009,
},
["[DNT] Summon Amber-Mender"] = {
307728,
},
["Barrière des marées"] = {
307731,
307748,
},
["Start Conversation [DNT]"] = {
307734,
374187,
374240,
374279,
375003,
375290,
375780,
376407,
376689,
382943,
398579,
399991,
403004,
418797,
419394,
419439,
419550,
422406,
433479,
433480,
436083,
439080,
439140,
439145,
453353,
453851,
454217,
},
["Force Cast: Max Sanity Lost Auras [DNT]"] = {
307735,
},
["Max Sanity Lost Auras [DNT]"] = {
307736,
},
["Vents du Bastion"] = {
307738,
},
["[DNT] Summon Warrior"] = {
307739,
},
["Maîtrise du bosquet"] = {
307741,
},
["Guérison d’ambre"] = {
307742,
},
["Teleport Behind Target [DNT]"] = {
307745,
390557,
396357,
},
["Nadjia la Lame fantôme"] = {
307749,
307755,
},
["[DNT] Transition to Top Temple"] = {
307750,
307751,
307752,
307754,
},
["Maintenance réseau"] = {
307753,
},
["Se focaliser sur le tank"] = {
307756,
},
["Rayon de mycélium"] = {
307757,
},
["Kill Credit: Black Obelisk"] = {
307758,
},
["[DNT] Force Cast: Ping Location"] = {
307762,
},
["Purification brûlante"] = {
307763,
430291,
430292,
},
["Présentation des souvenirs"] = {
307764,
},
["[DNT] Ping Cosmetic Spawns"] = {
307766,
},
["Éclairage de la foule"] = {
307767,
307782,
},
["Épingle de Saffy"] = {
307768,
},
["Projecteur de scène"] = {
307770,
},
["Annihilation stygienne"] = {
307773,
308044,
347224,
},
["[DNT] Purity Area Trigger"] = {
307774,
},
["Lancer CTR : Vol de Fée"] = {
307777,
307778,
320758,
},
["[DNT] Ping All Cosmetic Spawns"] = {
307779,
},
["Fais dodo"] = {
307780,
307781,
},
["Carcasse récupérable"] = {
307787,
307789,
327021,
},
["Absorption d’esprit"] = {
307790,
},
["Changement de nom : salon du duc fou"] = {
307791,
},
["Intro hauts faits"] = {
307792,
},
["Ping des défenseurs"] = {
307794,
},
["Chercher les personnages-joueurs vivants"] = {
307796,
320187,
337075,
},
["Fragment d’Archonte"] = {
307797,
307804,
307824,
307830,
308015,
},
["Affichage"] = {
307798,
334095,
334098,
334115,
334116,
334118,
334121,
334122,
334124,
334125,
334126,
334127,
334164,
334165,
1266346,
},
["Esprit drainé"] = {
307800,
},
["Fragment d’Archonte - traînée de poussière"] = {
307801,
},
["Immune Silence/Pacify/No Actions [DNT]"] = {
307813,
},
["Sphère d’assombrissement"] = {
307814,
},
["Cancel Chamber Conversations"] = {
307815,
},
["Fragment d’Archonte - participation"] = {
307816,
307825,
},
["Ahurissement"] = {
307819,
},
["Maw Cosmetic Aura"] = {
307823,
},
["Fragment d’Archonte - saut"] = {
307827,
},
["Corruption du Vide surpuissante"] = {
307828,
},
["Fragment d’Archonte - explosion"] = {
307829,
345647,
},
["Fidèle de N’Zoth"] = {
307832,
308996,
313172,
316577,
316587,
},
["Ne danse pas"] = {
307833,
},
["EotJ: Add Points (100)"] = {
307834,
},
["EotJ: Add Points (200)"] = {
307836,
},
["EotJ: Add Points (300)"] = {
307838,
},
["Outside Carapace (P1)"] = {
307857,
},
["Dévoration d’esprit"] = {
307859,
387821,
387823,
388449,
},
["Ping Greeters"] = {
307862,
320736,
320738,
345185,
},
["Secousse mentale"] = {
307864,
},
["Lance du Bastion"] = {
307865,
307871,
307954,
307961,
307963,
312957,
324497,
324499,
324500,
440331,
},
["Assistance temporaire"] = {
307886,
},
["Kill Credit: Spirit Drinker"] = {
307888,
},
["[DNT] Ping Pandaren"] = {
307891,
312436,
},
["Pierre de foyer - éthérée - TEST"] = {
307896,
},
["Maillet utilisé"] = {
307898,
},
["Cosmetic Phase"] = {
307899,
326167,
},
["Summon Tubbins [DNT]"] = {
307901,
309011,
309034,
324584,
},
["Gubbins et Tubbins"] = {
307902,
309009,
309033,
},
["Kill Credit: Threat Objective"] = {
307903,
},
["Chaînes oppressives"] = {
307909,
},
["Mine-Bot 5000 Self Destruct 02 - Explosion Visual [DNT]"] = {
307910,
},
["Cor d’alerte"] = {
307912,
},
["Throw Frond [DNT]"] = {
307913,
344771,
404508,
},
["Liens de ténèbres"] = {
307914,
},
["Kill Credit: Arrived at Dying Tree"] = {
307915,
},
["Lancer CTR : Arrivée de l’arbre mourant"] = {
307916,
307917,
},
["Porter des feuilles au parfum entêtant"] = {
307920,
},
["Cancel Hivemind Area Triggers"] = {
307925,
},
["Visectus - recherche d’ennemis"] = {
307928,
},
["Fragment d’Archonte - apparition d’ennemis"] = {
307929,
},
["Wyrm éternel ensorcelé"] = {
307932,
},
["Purotin statique"] = {
307933,
},
["Kill Credit: Fronds"] = {
307935,
},
["Déchiquetage de psyché"] = {
307937,
307950,
307952,
307955,
308063,
308065,
308066,
309680,
313276,
418238,
418240,
418241,
},
["Kill Credit: Gravel"] = {
307938,
},
["Kill Credit: Shroom"] = {
307939,
},
["Kill Credit: Root"] = {
307940,
},
["Kill Credit: Thorn"] = {
307941,
},
["Periodic Send Event"] = {
307946,
},
["Porter du gravier tombal"] = {
307947,
},
["Throw Gravel [DNT]"] = {
307948,
344772,
},
["Porte un loup"] = {
307949,
},
["Mare d’illusion"] = {
307957,
},
["Invocation d’un geôlier chair-cousue"] = {
307960,
},
["Reconnecté"] = {
307965,
324869,
},
["Annulation explosive"] = {
307966,
307968,
},
["[DNT] Credit - Object Broken"] = {
307973,
},
["Throw Shroom [DNT]"] = {
307975,
344774,
},
["Porter un champyro épicé"] = {
307976,
},
["Invocation d’une horreur suture-d’acier"] = {
307979,
},
["Throw Root [DNT]"] = {
307980,
344773,
},
["Porter une radicelle luminescente"] = {
307981,
},
["Throw Thorn [DNT]"] = {
307982,
344775,
},
["Porter un rameau épineux"] = {
307983,
},
["Départ"] = {
308001,
333678,
346532,
364788,
370441,
386403,
457935,
},
["Restauration d’anima"] = {
308004,
308019,
},
["Ensemble : tenue de combat de vaillance"] = {
308006,
},
["Ensemble : grande tenue de Brume-funeste"] = {
308007,
},
["Ensemble : les éléments"] = {
308008,
},
["Ensemble : armure Sombreruse"] = {
308009,
},
["Ensemble : habits du dévot"] = {
308010,
},
["Ensemble : armure de Sancteforge"] = {
308011,
},
["Ensemble : tenue de parade de magistère"] = {
308012,
},
["Ensemble : armure de bestiaire"] = {
308013,
},
["Ensemble : grande tenue du Cœur-sauvage"] = {
308014,
},
["Anomalie d’anima"] = {
308016,
308041,
},
["[DNT] Encased"] = {
308017,
},
["Carapace fissurée"] = {
308018,
308028,
462822,
1279516,
1280275,
},
["Documents saisis"] = {
308022,
},
["Localisateur de résonance"] = {
308023,
},
["Annuler l’aura"] = {
308024,
},
["Débordement bouillonnant"] = {
308025,
308149,
314735,
314736,
315885,
315886,
315888,
},
["[DNT] Klaxxi Mind Meld"] = {
308031,
},
["[DNT] Klaxxi Mind Meld Sonic Missile"] = {
308032,
},
["[DNT] Klaxxi Mind Meld Periodic"] = {
308033,
},
["Fragment d’Archonte - projectile lumineux"] = {
308034,
},
["Essence de vita"] = {
308035,
},
["Reformer des os"] = {
308037,
308057,
},
["Cosmetic - Beer Beam Channel (Dredger Formation)"] = {
308045,
},
["Invocation de Corl"] = {
308047,
308048,
},
["Porter une théière"] = {
308049,
311008,
},
["Apaiser Corl"] = {
308050,
},
["Maldraxxus - Build an Abom - Tracking Progress Aura"] = {
308051,
},
["Broutus"] = {
308052,
308053,
308054,
},
["Infestation aqir"] = {
308056,
308058,
},
["Spear of Bastion Visual"] = {
308062,
358785,
358789,
},
["Wyrmelin d’anima"] = {
308067,
},
["Frappe du maître"] = {
308068,
308084,
},
["Invocation de Hanrax Hug’oth"] = {
308069,
308070,
},
["Dispersion des spores"] = {
308071,
},
["Balayage sépulcral"] = {
308073,
},
["Couineur l’entourloupeur"] = {
308078,
},
["Infusion des ombres"] = {
308080,
309785,
},
["Enfiler un déguisement"] = {
308081,
},
["Annulation : Gubbins et Tubbins"] = {
308085,
},
["Cancel All Tea Auras"] = {
308086,
},
["Yun porte-bonheur"] = {
308087,
},
["Obélisque noir"] = {
308091,
},
["Évènement de vague"] = {
308092,
},
["Inferno fracassant"] = {
308095,
308096,
308097,
308098,
},
["Balle de sagesse"] = {
308109,
},
["Broutus boit !"] = {
308113,
},
["Boire de la bourbe"] = {
308114,
308117,
},
["Bassin à purotins"] = {
308115,
},
["Âme kyriane"] = {
308116,
},
["Crâne sur tête"] = {
308119,
},
["Envoi de la balle de sagesse"] = {
308120,
},
["Invocation de sauveur : loup fantôme"] = {
308121,
308122,
},
["Traîner le cocon"] = {
308125,
},
["Destruction de champignons"] = {
308126,
},
["Invocation de sauveur : faune"] = {
308127,
308128,
},
["Transporter le cocon"] = {
308129,
309758,
309764,
309765,
327928,
352988,
353381,
},
["Ajouter le tendon renforcé"] = {
308133,
308344,
},
["Ajouter des sutures en acier paralysant"] = {
308134,
308345,
},
["Ajouter l’os gravé de runes"] = {
308135,
308347,
},
["Invocation de rétrospectre"] = {
308144,
308145,
},
["Accumulation entropique"] = {
308167,
308169,
308173,
308177,
},
["Quête du vendeur de masques terminée"] = {
308180,
},
["Chancre corrompu"] = {
308181,
308265,
},
["Meditate Cosmetic"] = {
308191,
},
["Pyrolithe perdue"] = {
308197,
},
["Haillons ectoplasmiques"] = {
308202,
},
["Feu d’artifice de célébration"] = {
308211,
},
["15e anniversaire de WoW"] = {
308212,
},
["Ender Visual"] = {
308213,
},
["Évènement"] = {
308214,
442739,
1230108,
},
["Ballons d'anniversaire rouges"] = {
308217,
},
["Ballons d'anniversaire bleus"] = {
308218,
},
["Épingle très pointue"] = {
308219,
},
["Début du sauvetage"] = {
308220,
},
["Reinforced Gristle - Visual"] = {
308223,
},
["Trigger Remove Reinforced Gristle"] = {
308224,
},
["Trigger Remove Numbingsteel Sutures"] = {
308225,
},
["Trigger Remove Runescribed Bone"] = {
308226,
},
["Numbingsteel Sutures - Visual"] = {
308230,
},
["Runescribed Bone - Visual"] = {
308231,
},
["Lancer un tendon renforcé"] = {
308232,
},
["Lancer des sutures en acier paralysant"] = {
308233,
},
["Lancer un os gravé de runes"] = {
308234,
},
["Consultation des souvenirs…"] = {
308235,
},
["Occultation congréganiste"] = {
308237,
308238,
},
["Observer le passé"] = {
308239,
308243,
320547,
345527,
},
["Chariot à cocons vide"] = {
308240,
},
["BUUUUUUUUUUUUUUUUTTTTT"] = {
308241,
},
["Téléportation : fort Élyséen"] = {
308242,
},
["Rebels on the Road - Quest Accept"] = {
308246,
},
["Bélier de combat foudrepique"] = {
308250,
},
["Invocation du Naphtrémens"] = {
308251,
308252,
},
["Autocorrection"] = {
308253,
},
["Maldraxxus - Event - Hanarx - Comment Aura"] = {
308257,
},
["Chariot à cocons plein"] = {
308261,
},
["Invocation de Messana"] = {
308263,
308264,
},
["Éruption chancreuse"] = {
308266,
308271,
308275,
308305,
},
["Détruire la manille"] = {
308267,
},
["Enveloppement d’ombres"] = {
308268,
308351,
1262901,
1263593,
},
["Cape de Ve’nari"] = {
308270,
345014,
345015,
350923,
},
["Lame runique antique"] = {
308272,
308273,
},
["Couteau runique antique"] = {
308274,
308276,
336552,
},
["Spores d’entrave"] = {
308277,
325094,
},
["Ciel obscurci"] = {
308278,
308286,
308287,
308288,
458416,
458417,
458418,
458419,
1234044,
1234047,
1234049,
1234050,
1234051,
1234052,
1236294,
1244354,
},
["Ajouter la peau de l’abomination"] = {
308281,
308331,
},
["Nacelle de survie"] = {
308282,
},
["Bâton runique antique"] = {
308283,
308285,
},
["Cage"] = {
308290,
},
["Lancer de ballon de plage (autre, lent)"] = {
308291,
},
["Conversation - Xem'altan's Discovery"] = {
308292,
},
["Trigger Collect Skin"] = {
308293,
},
["Abomination Skin - Visual"] = {
308294,
},
["[DNT] Wait 2 Seconds then Phase Shift"] = {
308297,
308298,
},
["[DNT] Knockback Trigger"] = {
308300,
334185,
334186,
},
["[DNT] Running a Muck Clean Up"] = {
308302,
},
["[DNT] Destroy Visual"] = {
308304,
},
["Invocation de diablotins (invocation)"] = {
308309,
},
["Entraînement pour l’épreuve du temps"] = {
308312,
308393,
},
["Peau renforcée en acier choisie"] = {
308314,
},
["Disparition du feu"] = {
308318,
451195,
},
["Ajouter la tête de l’abomination"] = {
308326,
308330,
},
["Âme déterminée choisie"] = {
308327,
},
["Trigger Collect Head"] = {
308328,
},
["Sélectionner le tendon renforcé"] = {
308332,
},
["Sélectionner les sutures en acier paralysant"] = {
308333,
},
["Sélectionner l’os gravé de runes"] = {
308334,
},
["Souffle ionisé"] = {
308335,
308336,
},
["Sort de couverture - récupération"] = {
308338,
},
["Saisie du ballon de plage"] = {
308343,
},
["Forge d’essence"] = {
308348,
308362,
308364,
308379,
308382,
308383,
308384,
},
["Émersion de tentacule"] = {
308349,
316347,
316348,
},
["Bâton d’éther"] = {
308350,
308999,
},
["Explosion de surcharge"] = {
308352,
313930,
},
["Event - Abom"] = {
308353,
},
["Pic de croissance"] = {
308358,
319366,
347526,
347527,
350692,
408303,
},
["Service"] = {
308365,
308370,
1218465,
1239517,
1247588,
1291417,
},
["Tourment déchirant"] = {
308366,
},
["Aqir Drone Spawn Visuals"] = {
308367,
},
["Invocation de rats"] = {
308368,
308371,
308376,
},
["Daisy"] = {
308369,
311796,
},
["Quitter le réseau"] = {
308372,
343937,
},
["Régénération aberrante"] = {
308373,
308456,
},
["Flight Conversation"] = {
308374,
},
["Ichor imprégné de Vide"] = {
308377,
310670,
310964,
310968,
317989,
317990,
},
["Toile du Néant"] = {
308385,
308592,
},
["Briser les entraves"] = {
308386,
308387,
},
["Anima explosif"] = {
308388,
},
["Remove a Stack of Maldraxxus - Build an Abom - Tracking Progress"] = {
308389,
},
["Ajouter Serrer les points de suture"] = {
308391,
308572,
},
["Serrer les points de suture terminé"] = {
308392,
},
["Rayon de Serrage des points de suture"] = {
308394,
},
["Compilation de souvenirs…"] = {
308396,
},
["Côtelettes marinées au caramel"] = {
308397,
},
["LUIS TEST - Enchant - Base Visual"] = {
308398,
},
["Soufflé épineux et ses frites"] = {
308400,
},
["Bond entropique"] = {
308401,
308406,
308408,
},
["Festin étonnamment savoureux"] = {
308402,
308458,
},
["Festin de fine gueule"] = {
308403,
308462,
},
["Ragoût de tarpon à la cannelle"] = {
308404,
},
["Couleuvre à collier noir rôtie"] = {
308405,
},
["Canapés et caviar"] = {
308410,
},
["Gâteaux aux carangues confites"] = {
308411,
},
["Boulettes de farce à la pomme"] = {
308412,
},
["Ravioli iridescent et sa compote de pomme"] = {
308413,
},
["Frappé à la viande saumurée"] = {
308414,
},
["Tourte bœuf-banane"] = {
308415,
},
["Calmolosse"] = {
308416,
},
["Tendrons de séraphin"] = {
308417,
},
["Jarret à l’étouffée"] = {
308419,
},
["Tarpon grillé"] = {
308420,
},
["Saucisses de branchies-argentées"] = {
308425,
},
["Steak gourmand"] = {
308426,
},
["Lames corrompues par le Vide"] = {
308432,
308438,
},
["Traversée vers les Stipes"] = {
308436,
},
["Traversée vers l’Anneau"] = {
308437,
},
["[DNT] Credit: Objective 15"] = {
308441,
},
["Teleport To Target Unit[DNT]"] = {
308447,
},
["Frappe de faille"] = {
308448,
308449,
308481,
308484,
308497,
308508,
},
["Protocole de restauration"] = {
308451,
308453,
308485,
393430,
393561,
},
["Choisir les bras"] = {
308461,
},
["Trigger Collect Arm"] = {
308464,
},
["Trempe l’arme"] = {
308468,
},
["Explosion entropique"] = {
308470,
1216055,
1271065,
1271066,
},
["Braises du fourneau"] = {
308471,
308483,
},
["Dispersion…"] = {
308472,
},
["Ajouter les bras de l’abomination"] = {
308473,
308477,
},
["Flammes vivifiantes"] = {
308478,
1264138,
},
["Feindre la mort permanent (étourdi, impossible à pister, insensible, WADead01)"] = {
308479,
},
["Feindre la mort permanent (étourdi, impossible à pister, insensible, WADead02)"] = {
308480,
},
["Feindre la mort permanent (étourdi, impossible à pister, insensible, WADead03)"] = {
308482,
},
["Pluie d’ombre"] = {
308490,
},
["Flèche résonnante"] = {
308491,
308495,
308498,
312947,
314559,
},
["Sentry In Range [DNT]"] = {
308492,
},
["Ombres instables"] = {
308499,
308502,
308527,
422732,
},
["Déflagration surpuissante"] = {
308500,
},
["Reverse Cast: Missile Shot [DNT]"] = {
308501,
},
["Absorption de dégâts cachés"] = {
308503,
},
["Chair de poule"] = {
308528,
},
["Kill Credit: Fragment Collected"] = {
308551,
319846,
319847,
},
["Scene (DNT)"] = {
308560,
374268,
374337,
374354,
374359,
375019,
377274,
377528,
385836,
392476,
392925,
457958,
467578,
468054,
473156,
},
["Dépeçage d’Ombreterre"] = {
308570,
},
["Trigger Remove Pull the Stitches Tight"] = {
308573,
},
["Cachet de sectateur"] = {
308576,
308577,
308578,
},
["Kneeling (DNT)"] = {
308580,
308586,
308587,
308588,
308589,
},
["Visibility (DNT)"] = {
308581,
308583,
308584,
308585,
},
["Illusion : sables piquants"] = {
308594,
},
["Illusion : sable piquant"] = {
308595,
},
["[DNT] Generic - Void Beam Channel"] = {
308597,
415115,
},
["Slab (DNT)"] = {
308600,
},
["Allonge gélatineuse"] = {
308601,
308602,
},
["The Anathema's Fate Kill Credit"] = {
308603,
},
["Bourdonnement"] = {
308604,
},
["Traînées de nectar"] = {
308609,
},
["Game - Active - Cancel"] = {
308615,
},
["Game - Active"] = {
308616,
},
["Téléportation vers la nécropole"] = {
308619,
311805,
315789,
345893,
},
["Commande de la vendeuse des Marcheurs du temps"] = {
308620,
},
["File d’attente pour les Marcheurs du temps : terres de Feu"] = {
308623,
},
["Champ du magnétopulsateur"] = {
308625,
},
["Staff Cosmetic"] = {
308626,
},
["Kill Credit: Executor of N'Zoth"] = {
308628,
},
["Abomination - DPS V1"] = {
308631,
310728,
},
["Abomination - Sniff V1"] = {
308634,
310723,
},
["Abomination - Ride V1"] = {
308635,
},
["Abomination - Tank V1"] = {
308636,
310733,
},
["Chained (DNT)"] = {
308642,
308644,
308647,
324228,
324229,
358155,
},
["Fusées mécaniques"] = {
308643,
402744,
},
["Rot âcre"] = {
308646,
},
["Rayon du magnétopulsateur"] = {
308649,
},
["Lâcher le bâton"] = {
308650,
},
["Visuel de bouillie volatile"] = {
308652,
},
["Protection de Foltiff"] = {
308654,
},
["Sortir l’épée"] = {
308655,
308663,
308666,
333095,
333236,
333237,
333246,
333247,
333248,
333249,
334462,
},
["Réparation de jouet"] = {
308664,
},
["Infusion d’anima"] = {
308671,
309768,
310771,
311637,
313830,
315744,
317160,
317754,
318009,
318340,
318341,
319849,
319882,
320761,
320860,
328197,
330763,
330781,
331918,
332406,
332538,
333074,
334709,
341271,
343386,
343531,
344750,
346706,
},
["Lambeau d’insanité"] = {
308674,
308675,
308686,
308711,
308784,
308809,
},
["Élément du magnétopulsateur"] = {
308678,
},
["Écailles d’Irion"] = {
308679,
308680,
308682,
308797,
},
["Invocation d’œil du chaos"] = {
308681,
308704,
},
["Tirer le bras"] = {
308683,
308684,
334455,
334457,
},
["Trajet en calèche"] = {
308685,
},
["Unité crânienne du magnétocondensateur"] = {
308691,
308693,
},
["[DNT] Kill Credit: Food or Drink"] = {
308692,
},
["Teleport Outside"] = {
308695,
311199,
},
["Transfert chromatique"] = {
308702,
},
["Illusion : froid éthéré"] = {
308706,
308725,
},
["Intro classique"] = {
308710,
},
["Intro BC"] = {
308712,
},
["Intro Wrath"] = {
308713,
},
["Activer l’ancre d’âme"] = {
308714,
308740,
},
["Intro Cata"] = {
308715,
},
["Intro Mists"] = {
308718,
},
["Intro Warlords"] = {
308719,
},
["Intro Legion"] = {
308720,
},
["Intro BfA"] = {
308721,
},
["Ping Anathema - Death"] = {
308722,
},
["Ping Anathema - Relinquish"] = {
308723,
},
["Souvenir du portail du Courroux"] = {
308724,
},
["Souvenir des Worgens"] = {
308727,
},
["Souvenir des Gobelins"] = {
308732,
},
["Souvenir de la chute du roi-liche"] = {
308736,
},
["L’Âme des dragons - Acte I"] = {
308737,
},
["L’Âme des dragons - Acte II"] = {
308738,
},
["L’Âme des dragons - Acte III"] = {
308739,
},
["L’Âme des dragons - Acte IV"] = {
308741,
},
["Pierre de foyer du voyageur éternel"] = {
308742,
},
["Souvenir du Siège d’Orgrimmar"] = {
308743,
308744,
308745,
},
["Warlord Baron Visual"] = {
308746,
},
["Baballe de Kala"] = {
308747,
},
["Souvenir de la défaite d’Archimonde"] = {
308749,
},
["Slobber Ball Visual"] = {
308750,
},
["[DNT] Extra Action Button"] = {
308753,
311241,
314752,
327026,
334696,
343905,
454627,
},
["Purification rituelle"] = {
308754,
},
["[DNT] Kill Credit: Bathe in Pool"] = {
308755,
},
["[DNT] Kill Credit: Record Your Arrival"] = {
308758,
},
["Consommer un lambeau d’insanité"] = {
308761,
308781,
},
["Recherche de dérailleur à ressort"] = {
308763,
},
["Tremble-monde"] = {
308768,
308812,
339353,
},
["Super soutien"] = {
308769,
308789,
308791,
336397,
},
["Provoc’"] = {
308770,
308772,
308777,
},
["Indicateur d’arène"] = {
308775,
},
["Kill Credit: Ritual Focus"] = {
308778,
},
["Purotin libre"] = {
308782,
},
["Lancer de baballe"] = {
308783,
337218,
},
["Cancel Conversation [DNT]"] = {
308785,
312153,
384176,
417142,
440309,
442735,
442750,
1227971,
1276280,
},
["Transfert entamé"] = {
308788,
308795,
},
["[DNT] Summon Kyrian Guardian"] = {
308792,
308793,
},
["Contrôleur de faction"] = {
308794,
325164,
},
["Effort monstrueux"] = {
308798,
327000,
327020,
},
["Masquer le focalisateur d’artisanat"] = {
308800,
},
["[PH] Maldraxxus Covenant Power"] = {
308802,
},
["Frappes machinales"] = {
308803,
315082,
326999,
330618,
},
["Statue d’obsidienne"] = {
308805,
},
["[DNT] Player Has Looted A Chest"] = {
308806,
},
["Interface abomination"] = {
308808,
},
["Omnivoyant de Ny’alotha"] = {
308814,
},
["Invocation du prince Rénathal"] = {
308815,
309378,
},
["Maintien d’invocation : prince Rénathal"] = {
308816,
309379,
},
["Abeille en bouteille"] = {
308817,
308818,
},
["Thanthaldis - Shadowy Ghost Visual 01 (DNT)"] = {
308822,
},
["Thanthaldis - Shadowy Ghost Visual 02 (DNT)"] = {
308823,
},
["Thanthaldis - Shadowy Ghost Visual 03 (DNT)"] = {
308824,
},
["Thanthaldis  - Shadowy Ghost Visual 04 (DNT)"] = {
308825,
},
["Lever son arme"] = {
308826,
308829,
},
["Reflets du passé"] = {
308827,
308835,
},
["Trêve temporaire"] = {
308828,
},
["Abomination - Visuel - Accessoire - Sac à dos de chute amortie"] = {
308830,
},
["Jorek Ironside - Shadowy Ghost Visual 01 (DNT)"] = {
308831,
},
["Jorek Ironside - Shadowy Ghost Visual 02 (DNT)"] = {
308832,
},
["Jorek Ironside - Shadowy Ghost Visual 03 (DNT)"] = {
308833,
},
["Jorek Ironside - Shadowy Ghost Visual 04 (DNT)"] = {
308834,
},
["Visuel de prototype"] = {
308836,
},
["[DNT] Void Rain"] = {
308837,
},
["Abomination - Visual - Prop - Happiness Bird"] = {
308839,
},
["Foyer à Tranquillien"] = {
308841,
},
["En phase mentale"] = {
308842,
},
["En phase physique"] = {
308843,
},
["Ajouter l’affixe Envoûtant à la clé mythique"] = {
308844,
},
["Vile émission"] = {
308850,
308851,
},
["Abomination - Visual - Prop - Holiday Hat"] = {
308852,
},
["Mascotte de combat périodique"] = {
308853,
312625,
346589,
1224593,
},
["Invocation d’un gardien quilen"] = {
308857,
},
["Anima"] = {
308858,
318062,
318070,
318085,
345126,
347718,
347719,
347748,
},
["[DNT] Player Has Participated"] = {
308860,
},
["Coup de pied de levée du vent"] = {
308863,
},
["Invocations distordues"] = {
308865,
308866,
308867,
308868,
308869,
308878,
},
["Grenade électrostatique"] = {
308870,
308871,
},
["Essence fugace"] = {
308876,
},
["Volée de traits de pierre"] = {
308877,
},
["Formation d’un assemblage"] = {
308879,
309651,
},
["Prêt à tremper l’arme"] = {
308881,
},
["Generic - Spawn Alpha (90%)"] = {
308882,
},
["État Touché par le Vide avec alpha"] = {
308883,
},
["Étreinte du seigneur de pierre"] = {
308886,
},
["Couche d’anima"] = {
308889,
},
["Coup dentelé"] = {
308891,
},
["Création de pointes de lave"] = {
308894,
308905,
},
["Cuir désolé"] = {
308895,
},
["Peau cruelle"] = {
308896,
},
["Peau cruelle lourde"] = {
308897,
},
["Cuir désolé lourd"] = {
308899,
},
["Caught [DNT]"] = {
308901,
353243,
1251412,
1252153,
},
["Création de piliers de lave"] = {
308906,
},
["Éclat crépitant"] = {
308907,
},
["Invocation d’Heirmir"] = {
308909,
308910,
352584,
},
["Toucher de Therazane"] = {
308911,
},
["Toucher du Seigneur des glaces"] = {
308912,
},
["Arcane ardente"] = {
308913,
},
["Force d’ombre"] = {
308914,
},
["Dévorer la manifestation"] = {
308916,
309315,
309316,
},
["Lei du Donneur de vie"] = {
308917,
},
["Baballe !"] = {
308919,
},
["Écumeur Cogn'Baff"] = {
308921,
},
["Cuirassé Cogn'Baff"] = {
308922,
},
["Houx sauvage"] = {
308923,
308929,
},
["Kill Credit: Escaped Dying Tree"] = {
308924,
309646,
},
["Lancer CTR : Sortie de l’arbre mourant"] = {
308925,
308926,
},
["Renne sauvage"] = {
308930,
},
["Tentacle Spawn Cosmetic"] = {
308933,
},
["Ping Fairy"] = {
308934,
309464,
},
["Test personnage-joueur"] = {
308935,
},
["Folie avide"] = {
308940,
308943,
308950,
},
["Affres d’agonie"] = {
308941,
308947,
},
["[DNT] Well 1"] = {
308942,
},
["Sac de serpents"] = {
308944,
308946,
},
["Croc de poison"] = {
308949,
},
["Explosion errante"] = {
308953,
308957,
315388,
315400,
315401,
318901,
1231443,
1231446,
1231478,
1231496,
},
["Éboulis sanguinolent"] = {
308956,
},
["Parasol fait main"] = {
308963,
340430,
},
["Rossée continue"] = {
308967,
308970,
1231046,
},
["Empoussiéré"] = {
308969,
330406,
},
["Champ de projection mentale"] = {
308973,
},
["Porter un parasol"] = {
308974,
},
["Croissance corruptrice"] = {
308976,
308980,
},
["[DNT] Absorb Well 1"] = {
308977,
},
["Porteur de monture"] = {
308981,
},
["Chevauchée de porteur"] = {
308982,
},
["Éruption sanglante"] = {
308983,
},
["Annulation de chevauchée de porteur"] = {
308988,
310156,
},
["Carrying Teapot [DNT]"] = {
308989,
},
["Accès"] = {
308990,
378744,
409522,
},
["[DNT] Blood Shield"] = {
308991,
},
["Bon pour le moral"] = {
308998,
309000,
1231047,
1231048,
},
["[DNT] Well 2"] = {
309002,
},
["Bombe d’anima"] = {
309005,
309066,
309294,
322514,
322515,
329027,
329037,
},
["Agent caché"] = {
309007,
},
["Fairy Magic (Cosmetic)"] = {
309012,
},
["Invocation de petits"] = {
309014,
309409,
},
["Capturer les miaminsectes"] = {
309016,
},
["Pleine vapeur"] = {
309018,
},
["Attisement"] = {
309019,
},
["Canon de pont"] = {
309020,
},
["RP Ping"] = {
309022,
},
["Vague d’oubli"] = {
309023,
445457,
445537,
},
["Summon: Theotar [DNT]"] = {
309025,
},
["Kill Credit: Get to the Waning Grove"] = {
309027,
},
["Kill Credit: Followed Faun to Cave"] = {
309028,
},
["Canalisation sanglante"] = {
309029,
309058,
},
["Projectiles entropiques"] = {
309035,
309373,
448940,
1228136,
1228142,
1272158,
},
["Porter un marteau"] = {
309036,
},
["Travail du cuir d’Ombreterre"] = {
309038,
309039,
},
["Summon Gubbins [DNT]"] = {
309040,
324768,
324772,
},
["Abeille en vol"] = {
309041,
},
["Vide ondulant"] = {
309043,
309044,
},
["Effraction mentale"] = {
309046,
312127,
316463,
316467,
},
["Faveur du Donneur de vie"] = {
309047,
},
["Cancel Guardian Aura"] = {
309048,
309542,
},
["Kill Credit: Small Treasure"] = {
309052,
312364,
312899,
319608,
},
["Kill Credit: Large Treasure"] = {
309053,
312363,
316381,
},
["Entaille redoutable"] = {
309061,
309062,
309063,
},
["Pylône stellaire"] = {
309065,
},
["Renforcement stellaire"] = {
309118,
},
["Tambours de férocité mortelle"] = {
309173,
309658,
},
["Bottines en cuir désolé"] = {
309174,
},
["Gilet en cuir désolé"] = {
309175,
},
["Gantelets en cuir désolé"] = {
309176,
},
["Heaume en cuir désolé"] = {
309177,
},
["Jambières en cuir désolé"] = {
309178,
},
["Espauliers en cuir désolé"] = {
309179,
},
["Sangle en cuir désolé"] = {
309180,
},
["Garde-bras en cuir désolé"] = {
309181,
},
["Bottines en écailles désolées"] = {
309182,
},
["Gilet en écailles désolées"] = {
309183,
},
["Gantelets en écailles désolées"] = {
309184,
},
["Heaume en écailles désolées"] = {
309185,
},
["Grèves en écailles désolées"] = {
309186,
},
["Espauliers en écailles désolées"] = {
309187,
},
["Sangle en écailles désolées"] = {
309188,
},
["Garde-bras en écailles désolées"] = {
309189,
},
["Coup de poing os-lié"] = {
309190,
},
["Ceste en cuir désolé"] = {
309191,
},
["Arc composite"] = {
309192,
},
["Arbalète composite"] = {
309193,
},
["Bottines en peau ombreuse"] = {
309198,
332014,
332049,
338980,
},
["Gilet en peau ombreuse"] = {
309199,
332015,
332050,
338979,
},
["Gantelets en peau ombreuse"] = {
309200,
332016,
332051,
338981,
},
["Heaume en peau ombreuse"] = {
309201,
332017,
332052,
338982,
},
["Jambières en peau ombreuse"] = {
309202,
332018,
332053,
338983,
},
["Espauliers en peau ombreuse"] = {
309203,
332019,
332054,
338984,
},
["Sangle en peau ombreuse"] = {
309204,
332020,
332055,
338985,
},
["Garde-bras en peau ombreuse"] = {
309205,
332021,
332056,
338986,
},
["Bottines fracasse-os"] = {
309206,
332022,
332057,
338988,
},
["Gilet fracasse-os"] = {
309207,
332023,
332058,
338987,
},
["Gantelets fracasse-os"] = {
309208,
332024,
332059,
338989,
},
["Heaume fracasse-os"] = {
309209,
332025,
332060,
338990,
},
["Grèves fracasse-os"] = {
309210,
332026,
332061,
338991,
},
["Espauliers fracasse-os"] = {
309211,
332027,
332062,
338992,
},
["Sangle fracasse-os"] = {
309212,
332028,
332063,
338993,
},
["Garde-bras fracasse-os"] = {
309213,
332029,
332064,
338994,
},
["Cuir des ténèbres"] = {
309214,
},
["Cuir vicié"] = {
309215,
},
["Cuir nécrotique"] = {
309216,
},
["Cuir purifié"] = {
309217,
},
["Ceinture desserrée"] = {
309222,
},
["Bottines ombre-liées"] = {
309230,
},
["Gilet ombre-lié"] = {
309231,
},
["Gantelets ombre-liés"] = {
309232,
},
["Heaume ombre-lié"] = {
309233,
},
["Jambières ombre-liées"] = {
309234,
},
["Espauliers ombre-liés"] = {
309235,
},
["Sangle ombre-liée"] = {
309236,
},
["Garde-bras ombre-liés"] = {
309237,
},
["Bottines en noirécaille"] = {
309238,
},
["Gilet en noirécaille"] = {
309239,
},
["Gantelets en noirécaille"] = {
309240,
},
["Heaume en noirécaille"] = {
309241,
},
["Jambières en noirécaille"] = {
309242,
},
["Espauliers en noirécaille"] = {
309243,
},
["Sangle en noirécaille"] = {
309244,
},
["Garde-bras en noirécaille"] = {
309245,
},
["Conscience sectionnée"] = {
309296,
309297,
309299,
315149,
315163,
315222,
315224,
315263,
},
["Miel floraleau"] = {
309298,
},
["Jaillissement solaire"] = {
309305,
309308,
309310,
309311,
},
["Summon: Sybille [DNT]"] = {
309306,
},
["Reprendre conscience"] = {
309307,
},
["Cancel Mind Phase"] = {
309309,
},
["Porter une caisse de bouteilles ouverte"] = {
309313,
328844,
341255,
341303,
356178,
},
["[DNT] Ping Chaise Left"] = {
309314,
},
["[DNT] Ping Chaise Right"] = {
309319,
},
["[DNT] Aura 1"] = {
309320,
},
["[DNT] Aura 2"] = {
309321,
},
["Vers l’arbre"] = {
309323,
},
["Annuler Vers l’arbre"] = {
309324,
309334,
},
["[DNT] Well Barrier"] = {
309325,
},
["Puits d’inhibition"] = {
309327,
},
["Voir le prince au puits 1 (JRC)"] = {
309330,
},
["Prince au puits 1 (JRC)"] = {
309331,
},
["[DNT] Test Aura"] = {
309332,
345719,
1298580,
},
["Previously (DNT)"] = {
309333,
310962,
},
["Shift Phase, Reset and Despawn [DNT]"] = {
309337,
},
["Trigger Event: Well 1 End"] = {
309339,
309340,
},
["Appliquer l’argile"] = {
309343,
},
["Draka Visual"] = {
309351,
309518,
},
["Éteindre le feu de brasero"] = {
309357,
},
["[DNT] Holding Bucket"] = {
309358,
313233,
313465,
},
["Porte un sanglier"] = {
309361,
},
["Ambush 1 [DNT]"] = {
309374,
},
["[DNT] Scroll of Remembrance"] = {
309375,
309380,
},
["Voir le prince au puits 2 (JRC)"] = {
309381,
},
["Vorpalia"] = {
309383,
},
["Dans l’Antre"] = {
309386,
},
["Invocation d’un orbe directeur"] = {
309393,
},
["Forcer l’incantation de téléportation vers le lieu"] = {
309394,
309791,
312131,
312133,
324212,
324213,
334209,
360776,
},
["Téléportation vers le lieu de reconnaissance de la nécropole"] = {
309395,
309792,
},
["Trait solaire"] = {
309396,
1254669,
1261573,
},
["Réconfort"] = {
309397,
315060,
428643,
1232538,
1245891,
1245923,
},
["Émission stellaire"] = {
309399,
1234569,
1234570,
},
["Orage de grêle"] = {
309400,
309451,
309572,
309573,
},
["Vagues d’assaillants de Tirna Rowen"] = {
309401,
},
["Ping: Animate Warg [DNT]"] = {
309405,
},
["Trigger Event: Well 2 End"] = {
309406,
309407,
},
["Annuler les vagues d’assaillants de Tirna Rowen"] = {
309408,
},
["Maintain Summon: Blisterback [DNT]"] = {
309412,
},
["Summon Blisterback [DNT]"] = {
309413,
},
["Voir le prince au final (JRC)"] = {
309414,
},
["Inspiration du moissonneur"] = {
309417,
},
["Force Cast: Summon [DNT]"] = {
309419,
309486,
313725,
},
["Mod Phase: Personal - Tithelord"] = {
309421,
},
["Ping: Talk + Ambush [DNT]"] = {
309422,
},
["Lazulite instable"] = {
309423,
309425,
309427,
},
["Temple de la Pureté choisi"] = {
309424,
},
["Daily Bang Visual"] = {
309426,
},
["Ping Krelnor"] = {
309428,
},
["Doigts collants"] = {
309429,
},
["Ambush 2 [DNT]"] = {
309430,
309521,
},
["Nova de haine"] = {
309435,
309446,
},
["Glyphe de portions somptueuses"] = {
309440,
309443,
},
["Portions somptueuses"] = {
309441,
},
["[DNT] Brazier"] = {
309448,
},
["[DNT] Quest Complete: Tap List"] = {
309450,
},
["Ensemble : habits du voyageur éternel"] = {
309452,
},
["Radar aveugle"] = {
309453,
},
["Engrandi"] = {
309455,
},
["Âme noble : épuisement"] = {
309457,
},
["Âme noble"] = {
309458,
309459,
},
["Le prophète Skitra"] = {
309461,
},
["Planque de Costel"] = {
309462,
},
["Invocation d’un traqueur gangrené et d’un diablotin (invocation)"] = {
309468,
},
["Invocation de traqueurs gangrenés (invocation)"] = {
309469,
},
["Summon: Ashgul Loc 1 [DNT]"] = {
309474,
},
["Summon: Ashgul Loc 2 [DNT]"] = {
309475,
},
["Invocation d’un gangreseigneur et de diablotins (invocation)"] = {
309478,
},
["Invocation de gangreseigneurs (invocation)"] = {
309481,
},
["Invocation de seigneur des abîmes (invocation)"] = {
309482,
},
["Invocation de la gardienne Vorpalia"] = {
309483,
},
["Vorpalia est proche"] = {
309484,
},
["Summon: Boss Loc 1 [DNT]"] = {
309485,
},
["Ping: Enter Camp [DNT]"] = {
309488,
383029,
},
["[DNT] Messana Ping"] = {
309490,
312385,
},
["Invocation d’un gardien de Rénathal"] = {
309494,
},
["Rénathal est proche"] = {
309496,
},
["Holding Chisel + Gem Work"] = {
309502,
345925,
},
["Force Cast: Maintain Summon [DNT]"] = {
309505,
},
["Maintain Summons: Vulca + Wicklick [DNT]"] = {
309506,
},
["Ken's Test Spell"] = {
309507,
362050,
},
["Summon Vulca [DNT]"] = {
309508,
324579,
},
["Téléportation : Tombe-Vice"] = {
309509,
309970,
325467,
325758,
325897,
325898,
325900,
325901,
},
["Summon Wicklick [DNT]"] = {
309510,
},
["Papi"] = {
309516,
},
["Clean Up Personal Phase"] = {
309517,
},
["Papillonneur héliotrope"] = {
309519,
},
["Ambush 3 [DNT]"] = {
309520,
},
["Voleteur cramoisi"] = {
309522,
},
["Technique : Glyphe de portions somptueuses"] = {
309523,
},
["Récolte d’Ombreterre"] = {
309524,
323316,
},
["Force éternelle"] = {
309526,
},
["Évitement augmenté"] = {
309530,
},
["Ponction augmentée"] = {
309531,
},
["Pas léger"] = {
309532,
},
["Fureur du premier-né"] = {
309533,
309536,
},
["Agilité éternelle"] = {
309534,
},
["Rempart éternel"] = {
309535,
},
["Entrer dans le camp"] = {
309538,
},
["[DNT] Ride Theonara"] = {
309540,
},
["Group Conversation: Ambush Exit [DNT]"] = {
309541,
348417,
348419,
348421,
},
["Rayon de lumière de Tombe-Vice"] = {
309543,
},
["Contrôleur"] = {
309549,
350893,
366523,
368997,
368998,
370238,
372551,
372763,
372764,
373019,
373021,
374555,
374558,
374587,
374637,
374643,
374644,
374647,
383776,
388411,
388412,
388413,
388467,
388468,
388469,
388471,
388492,
},
["Lance agthiane"] = {
309554,
309555,
},
["Tombe-Vice déverrouillé"] = {
309558,
},
["Meurtrissure noire"] = {
309563,
},
["[DNT] Placeholder Broadcast"] = {
309564,
},
["Éveil au Vide"] = {
309569,
312406,
},
["Kill Credit: Follow the Fairy"] = {
309570,
},
["Kill Credit: Fairy Caught Up To"] = {
309574,
},
["Puissance évolutive"] = {
309592,
314893,
},
["Kill Credit: Backup Got to Waning Grove"] = {
309601,
},
["Annulation de la couleur d’affichage"] = {
309605,
310178,
},
["Âme illuminée"] = {
309608,
},
["Intelligence éternelle"] = {
309609,
},
["Pierre de foyer d’ombre"] = {
309610,
323929,
},
["Doctrine de Coup critique"] = {
309616,
},
["Doctrine de Hâte"] = {
309617,
},
["Doctrine de Maîtrise"] = {
309618,
},
["Doctrine de Polyvalence"] = {
309619,
},
["Force enténébrée"] = {
309620,
323932,
324183,
324184,
},
["Grâce éternelle"] = {
309621,
324200,
324202,
},
["Vigueur transcendée"] = {
309622,
324224,
324226,
383892,
},
["Révélation vicieuse"] = {
309623,
324260,
},
["Tenue de parade du Voile d’hiver"] = {
309626,
309692,
309693,
309694,
},
["Direction céleste"] = {
309627,
324748,
},
["Barre d’éléthium enchanté"] = {
309636,
},
["Peau cruelle lourde enchantée"] = {
309637,
},
["Soie enténébrée enchantée"] = {
309638,
},
["Éclat sacré"] = {
309644,
},
["Cristal éternel"] = {
309645,
},
["Steph Test"] = {
309647,
},
["Métamorphose corrompue"] = {
309648,
312346,
},
["Éclair illusoire"] = {
309652,
373932,
433029,
},
["Golem d’anima"] = {
309653,
},
["Admonition"] = {
309654,
},
["Enfermé"] = {
309660,
311222,
},
["Souffle de forge renforcé"] = {
309661,
309665,
309671,
},
["Activer choix supplémentaire"] = {
309670,
},
["Don des tempêtes"] = {
309673,
309676,
309820,
},
["Ornemental"] = {
309677,
312849,
313369,
313487,
313515,
313516,
313517,
313519,
313521,
313522,
313523,
398236,
398251,
1224564,
1224566,
1290719,
},
["Jouer de la flûte"] = {
309678,
317891,
338397,
339737,
345815,
346059,
},
["Psyché déchiquetée"] = {
309681,
316019,
},
["Esprit éclairé"] = {
309683,
309684,
309685,
309686,
},
["Éruption psychique"] = {
309687,
},
["Temple de la Sagesse choisi"] = {
309689,
},
["Esprit éclairé : fardeau"] = {
309690,
},
["Any Choice Made Ping"] = {
309695,
321967,
},
["Rai incendiaire"] = {
309701,
},
["Enduit caustique"] = {
309704,
309707,
},
["Présent du diptarbore"] = {
309710,
},
["Invocation d’un milicien"] = {
309715,
},
["Mener la charge"] = {
309716,
469780,
},
["Statue sombraile (M)"] = {
309722,
},
["Volatile Slurry Visual"] = {
309724,
},
["Bubbling Slurry Visual"] = {
309725,
},
["Entropic Slurry Visual"] = {
309730,
},
["_JKL - Mod Healing Test"] = {
309734,
},
["[DNT] Cosmetic - Heart State (Lower Visual)"] = {
309737,
},
["Ping Faun"] = {
309738,
313380,
313383,
313940,
},
["Ping Ghost Wolf"] = {
309739,
},
["[DNT] Etherwyrm Anima Suck Channel"] = {
309740,
},
["[DNT] Anima Missile Reverse"] = {
309741,
310987,
},
["Choc furieux"] = {
309744,
385005,
387670,
},
["Vers la grotte"] = {
309750,
},
["Annuler Vers la grotte"] = {
309751,
309753,
},
["Territoire dangereux"] = {
309754,
},
["Cloué au sol !"] = {
309759,
},
["Annuler le transport du cocon"] = {
309761,
},
["Start Battle RTC [DNT]"] = {
309769,
309770,
},
["Télescope d’éclairage"] = {
309772,
1283791,
},
["Lien avec l’insecte"] = {
309773,
},
["Bave gangrenée"] = {
309775,
},
["Profanation par le Vide"] = {
309777,
},
["Appâter le composteur"] = {
309778,
348365,
},
["Totem d’appât à gormelins"] = {
309779,
329210,
},
["_JKL - Instant Cast"] = {
309787,
},
["Porter un tonneau [doublon de 306708]"] = {
309789,
},
["Kill Credit: Void Tear"] = {
309793,
},
["[DNT] Rejuvenate Pod"] = {
309795,
309796,
},
["[DNT] Cancel All \"Balance of Nature\" Auras"] = {
309798,
},
["Feindre la mort permanent (flotte)"] = {
309800,
},
["Calligraphie d’Ombreterre"] = {
309804,
309805,
},
["Gormelins appâtés"] = {
309806,
},
["Crachat de jade"] = {
309807,
},
["Éruption de jade"] = {
309809,
309811,
309813,
},
["Perdre le composteur"] = {
309814,
},
["Kill Credit: Primal Alkorn Saved"] = {
309815,
},
["Start Conversation / Flag Tracking Quest"] = {
309816,
},
["Alchimie d’Ombreterre"] = {
309822,
309823,
},
["Forge d’Ombreterre"] = {
309827,
309828,
},
["Cuisine d’Ombreterre"] = {
309830,
309831,
},
["Enchantement d’Ombreterre"] = {
309832,
309833,
},
["Bond de loup"] = {
309844,
309845,
},
["[DNT] Ping: Level 01"] = {
309846,
},
["[DNT] Ping: Level 02"] = {
309847,
},
["[DNT] Ping: Level 03"] = {
309848,
},
["[DNT] Decay"] = {
309851,
},
["[DNT] Energize"] = {
309855,
457542,
},
["[DNT] Praetor Self Heal Periodic"] = {
309856,
},
["[DNT] Communicator"] = {
309862,
},
["Bondir en chargeant sur 5 mètres vers une cible ou dans la direction opposée"] = {
309863,
321003,
},
["Objectif du dompteur de composteur"] = {
309864,
309884,
309885,
},
["Kill Credit: Elder Dunmira Saved"] = {
309867,
},
["Boire du lait"] = {
309868,
},
["Éclore plus tôt"] = {
309870,
},
["Remède de combat"] = {
309871,
},
["[DNT] Test Convo"] = {
309872,
},
["Livrer le composteur"] = {
309873,
309878,
309879,
},
["[DNT] Dunmira Saved"] = {
309874,
},
["[DNT] Alkorn Saved"] = {
309875,
},
["Vérification périodique des points de vie"] = {
309876,
},
["Éruption tumultueuse"] = {
309877,
},
["Dunmira éclose"] = {
309880,
309881,
},
["Emprise de N’Zoth"] = {
309886,
309889,
},
["Mégahertz"] = {
309887,
},
["[DNT] \"Balance of Nature\" Completed"] = {
309888,
},
["Aïe mes circuits - BULL-E"] = {
309891,
},
["Combattant goliath"] = {
309892,
},
["[DNT] Aura Ping Periodic"] = {
309900,
},
["[DNT] Apply Instakill Aura to Taplist"] = {
309902,
},
["[DNT] Kill Me Sequence"] = {
309903,
},
["[DNT] Ping Goliath"] = {
309904,
335157,
},
["Effet de portail : Tourment"] = {
309907,
},
["Anima accablant"] = {
309908,
328010,
348195,
},
["Factionnaire de foudre"] = {
309938,
309962,
309964,
309966,
},
["[DNT] Kill Credit + Sanctuary"] = {
309950,
},
["Œil de N’Zoth"] = {
309961,
311454,
},
["Forcer l’incantation de réseau de commandement"] = {
309967,
},
["Guérison d’anima"] = {
309968,
},
["Fumée et feu"] = {
309969,
},
["Annuler le mode camouflé"] = {
309972,
},
["Invocation de la Conservatrice"] = {
309973,
},
["Invocation de Dévahia"] = {
309974,
},
["Invocation de Ténaval"] = {
309975,
},
["Sauvetage de Venthyr"] = {
309976,
},
["Alkorn éclos"] = {
309979,
309981,
},
["Lame de danse des Ombres"] = {
309982,
309986,
309987,
309992,
},
["Festin d’énergie"] = {
309985,
309995,
309996,
316336,
},
["Voile d’angoisse"] = {
309988,
309990,
312602,
},
["Équipe de Piston"] = {
309989,
},
["Light Cannon Test"] = {
309998,
310002,
},
["Couronne de Vide"] = {
309999,
310000,
310001,
312077,
312482,
314561,
314636,
314927,
314931,
314933,
314936,
314938,
},
["Masque sans-visage du pont brûlé"] = {
310007,
313413,
313435,
314713,
},
["Masque sans-visage de la longue nuit"] = {
310008,
313416,
313437,
314716,
},
["Masque sans-visage de sombre imagination"] = {
310010,
313415,
313433,
314715,
},
["Canalisation d’un canon de lumière"] = {
310013,
},
["Walkup Conversation"] = {
310014,
311770,
},
["Liens chargés"] = {
310018,
310019,
310021,
310022,
},
["Adaptation de Liens chargés"] = {
310020,
},
["Transformation chatoyante"] = {
310026,
310037,
310039,
310041,
329418,
342082,
342830,
},
["Soulèvement de la nacelle"] = {
310029,
},
["Lever de soleil"] = {
310031,
},
["Heurt furieux"] = {
310032,
310033,
310103,
310104,
361204,
361208,
361209,
361288,
361327,
},
["Living Chow Controller"] = {
310035,
},
["Chevaucheur d’araignée"] = {
310038,
},
["Jaillissement tumultueux"] = {
310042,
},
["Invocation de Taloche"] = {
310048,
},
["Invocation de Piston"] = {
310050,
},
["Tissage du bois"] = {
310052,
},
["[DNT] Destroy Construct"] = {
310054,
},
["Invocation de gardien du Vide"] = {
310055,
},
["Contrôle d’assemblage"] = {
310056,
322259,
322273,
322440,
},
["Transporter le cocon vide"] = {
310058,
},
["Annuler le transport du cocon vide"] = {
310059,
},
["[DNT] Trigger Wave Event"] = {
310061,
310350,
},
["Porter Traquebrise"] = {
310067,
},
["Délai de châtiment privé de cible"] = {
310070,
},
["Fournitures exotiques"] = {
310071,
},
["Étreinte de l’esprit"] = {
310073,
311392,
312209,
314372,
315772,
315788,
315834,
315876,
316025,
316027,
316180,
317295,
},
["Annulation des dégâts de zone d’Éveil au Vide"] = {
310074,
},
["Aura d’exclusion d’Éveil au Vide"] = {
310075,
},
["Kill Credit: Composter Herded"] = {
310076,
},
["Ping Docile Composter"] = {
310077,
},
["Éruption incisive"] = {
310078,
310079,
310080,
310081,
310082,
310083,
310090,
313113,
},
["Des bénéfices à engranger : +10"] = {
310084,
},
["Des bénéfices à engranger : +5"] = {
310086,
},
["Des bénéfices à engranger : +20"] = {
310087,
},
["Des bénéfices à engranger : +30"] = {
310088,
},
["Des bénéfices à engranger : +200"] = {
310089,
},
["Shadowy Ghost Visual (Green)"] = {
310091,
},
["[DNT] Kill Credit to Everyone In Phase"] = {
310094,
},
["Nettoyage de Traquebrise"] = {
310096,
},
["Chien disparu"] = {
310097,
},
["Invocation de changelin"] = {
310098,
310100,
310101,
310102,
310111,
},
["N'Zoth Phased Cosmetic"] = {
310099,
},
["Houlette de gormier"] = {
310105,
311721,
333840,
},
["Pompe de portail"] = {
310106,
},
["Maintien du gang Gazélère"] = {
310108,
},
["Sortie de la phase du Vide alpha"] = {
310122,
},
["Invocation de la nacelle"] = {
310123,
},
["Quitter la zone de la nacelle"] = {
310125,
},
["Carapace psychique"] = {
310126,
314585,
314621,
},
["Haine éternelle"] = {
310128,
310130,
310131,
},
["Livraison de la nacelle"] = {
310132,
},
["Warmode Shift - Saurfang and Alliance [DNT]"] = {
310133,
},
["Folie manifeste"] = {
310134,
310135,
},
["Barre d’énergie de rituel du Vide"] = {
310136,
310137,
},
["Aura de chien disparu"] = {
310139,
},
["Forme d’âme"] = {
310143,
321080,
321081,
321119,
321123,
321203,
321204,
326151,
326152,
326153,
326154,
326157,
326158,
326161,
326162,
326165,
326166,
326168,
326169,
326173,
326174,
326178,
326179,
326181,
326182,
326184,
326185,
326186,
326187,
326191,
326192,
326195,
326196,
326197,
326198,
326200,
326201,
326202,
326203,
326204,
326205,
326207,
326208,
326209,
326210,
326212,
326213,
326215,
326216,
333206,
333207,
336693,
344402,
349209,
349210,
349212,
349213,
349214,
349215,
349216,
349217,
349218,
349219,
349220,
349221,
349222,
349223,
349225,
349226,
349366,
349573,
349575,
349577,
349580,
349581,
349585,
349586,
349589,
349601,
349602,
349603,
349604,
349605,
349606,
349607,
359903,
359969,
359970,
359971,
359972,
360020,
360021,
360470,
360471,
360475,
360476,
360478,
360479,
360480,
360481,
360483,
360484,
360485,
360486,
360489,
360490,
360491,
360492,
360493,
360494,
360495,
360497,
360499,
360500,
360501,
360502,
360503,
360504,
360505,
360506,
360628,
360629,
360632,
366133,
366134,
366499,
366500,
366501,
366503,
366504,
366505,
366506,
366507,
366508,
366509,
366510,
366511,
366512,
366513,
366516,
366517,
366519,
366520,
366525,
366526,
366528,
366529,
366530,
366531,
366532,
366533,
366534,
366535,
366536,
366537,
367285,
367286,
441759,
441764,
441765,
},
["\"To Tirna Vaal\" - On Arrival Conversation"] = {
310144,
},
["Puissance Runes - Facile"] = {
310145,
},
["Puissance Runes - Normal"] = {
310147,
},
["Puissance Runes - Difficile"] = {
310148,
},
["Puissance Runes - Extrême"] = {
310149,
},
["Puissance Runes - Ultime"] = {
310150,
},
["Puissance Runes - Victoire"] = {
310151,
310152,
310153,
310154,
310155,
310166,
},
["Ping Riders"] = {
310158,
},
["Focalisation abyssale"] = {
310160,
},
["Détection de gelée"] = {
310161,
313054,
},
["Summon: Crypt Reward 1 [DNT]"] = {
310162,
},
["Summon: Crypt Reward 2 [DNT]"] = {
310164,
},
["Summon: Crypt Reward 3 [DNT]"] = {
310165,
},
["Summon: Crypt Reward 4 [DNT]"] = {
310167,
},
["Summon: Crypt Reward 5 [DNT]"] = {
310168,
},
["Summon: Crypt Reward 6 [DNT]"] = {
310169,
},
["Summon: Crypt Reward 7 [DNT]"] = {
310170,
},
["Summon: Crypt Reward 8 [DNT]"] = {
310171,
},
["Summon: Crypt Reward 9 [DNT]"] = {
310172,
},
["Summon: Crypt Reward 10 [DNT]"] = {
310176,
},
["Manifestation de la peur"] = {
310180,
},
["Angoisse progressive"] = {
310184,
313224,
},
["Flag Tracking Quest: Dunmira Saved"] = {
310187,
},
["Flag Tracking Quest: Alkorn Saved"] = {
310188,
},
["Force humble"] = {
310193,
},
["Fouille des débris"] = {
310194,
},
["Sombrevision"] = {
310195,
},
["Transport de la nacelle"] = {
310199,
316426,
},
["Téléportation de miroir : cryptes de la cathédrale (vers la maison)"] = {
310200,
},
["L’heure du tonneau"] = {
310201,
},
["Tunnel d’évasion"] = {
310202,
1214187,
},
["Tonneaux-surprises"] = {
310209,
},
["Mémo-co"] = {
310210,
},
["Matrice totémique"] = {
310212,
310218,
310219,
310220,
310221,
310222,
},
["Victoire - niveau 01"] = {
310213,
},
["Victoire - niveau 02"] = {
310214,
},
["Victoire - niveau 03"] = {
310215,
},
["Victoire - niveau 04"] = {
310216,
},
["Victoire - niveau 05"] = {
310217,
},
["Kill Credit - Codex Looted"] = {
310223,
},
["Fleur eau-profonde"] = {
310226,
310227,
310228,
310230,
310232,
},
["Invocation de Xennir"] = {
310229,
337183,
337184,
},
["Multiplicateurs de combat"] = {
310233,
},
["Conclusion"] = {
310234,
},
["Morsure pourrissante"] = {
310236,
},
["Souffle de terreur"] = {
310239,
},
["Traque de l’inquisiteur Sorin"] = {
310240,
},
["Summon Temel: Inquisitor 1 [DNT]"] = {
310241,
},
["Des bénéfices à engranger : +100"] = {
310242,
},
["Des bénéfices à engranger : +50"] = {
310243,
},
["Maintain Summon Temel: Inquisitor 1 [DNT]"] = {
310244,
},
["Lecture de la stèle du vice de l’inquisiteur Sorin"] = {
310248,
},
["Récolte d’anima"] = {
310249,
},
["Extérieur"] = {
310250,
},
["Xennir Murmur"] = {
310252,
},
["Des bénéfices à engranger : marchandise gangrenée"] = {
310253,
},
["Traque de l’inquisiteur Petre"] = {
310256,
},
["Maintain Summon Temel: Inquisitor 2 [DNT]"] = {
310257,
},
["Summon Temel: Inquisitor 2 [DNT]"] = {
310258,
},
["Lecture de la stèle du vice de l’inquisiteur Petre"] = {
310259,
},
["Traque de l’inquisitrice Otilia"] = {
310261,
},
["Maintain Summon Temel: Inquisitor 3 [DNT]"] = {
310262,
},
["Summon Temel: Inquisitor 3 [DNT]"] = {
310263,
},
["Lecture de la stèle du vice de l’inquisitrice Otilia"] = {
310264,
},
["Traque de l’inquisiteur Traian"] = {
310266,
},
["Maintain Summon Temel: Inquisitor 4 [DNT]"] = {
310267,
},
["Summon Temel: Inquisitor 4 [DNT]"] = {
310268,
},
["Lecture de la stèle du vice de l’inquisiteur Traïan"] = {
310269,
},
["Regard stupéfiant"] = {
310271,
},
["Traque de la grande inquisitrice Gabi"] = {
310272,
},
["Maintain Summon Temel: Inquisitor 5 [DNT]"] = {
310273,
},
["Summon Temel: Inquisitor 5 [DNT]"] = {
310274,
},
["Lecture de la stèle du vice de la grande inquisitrice Gabi"] = {
310275,
},
["Graine volatile"] = {
310277,
},
["Traque de la grande inquisitrice Radu"] = {
310278,
},
["Maintain Summon Temel: Inquisitor 6 [DNT]"] = {
310279,
},
["Summon Temel: Inquisitor 6 [DNT]"] = {
310280,
},
["Lecture de la stèle du vice de la grande inquisitrice Radu"] = {
310281,
},
["Traque de la grande inquisitrice Magda"] = {
310283,
},
["Maintain Summon Temel: Inquisitor 7 [DNT]"] = {
310284,
},
["Summon Temel: Inquisitor 7 [DNT]"] = {
310285,
},
["Lecture de la stèle du vice de la grande inquisitrice Magda"] = {
310286,
},
["Corruption concentrique"] = {
310289,
310308,
310310,
310418,
310779,
310781,
310786,
310806,
310809,
},
["Traque du grand inquisiteur Dacian"] = {
310290,
},
["Maintain Summon Temel: Inquisitor 8 [DNT]"] = {
310291,
},
["Summon Temel: Inquisitor 8 [DNT]"] = {
310292,
},
["Lecture de la stèle du vice du grand inquisiteur Dacian"] = {
310293,
},
["Traque de l’inquisiteur suprême Nicu"] = {
310295,
},
["[DNT] Soul Ping"] = {
310296,
},
["Maintain Summon Temel: Inquisitor 9 [DNT]"] = {
310297,
},
["Summon Temel: Inquisitor 9 [DNT]"] = {
310299,
},
["Lecture de la stèle du vice de l’inquisiteur suprême Nicu"] = {
310300,
},
["Traque de l’inquisitrice suprême Aurica"] = {
310303,
},
["Maintain Summon Temel: Inquisitor 10 [DNT]"] = {
310304,
},
["Summon Temel: Inquisitor 10 [DNT]"] = {
310305,
},
["Lecture de la stèle du vice de l’inquisitrice suprême Aurica"] = {
310306,
},
["Vulnérabilité volatile"] = {
310309,
},
["Traîner une âme"] = {
310312,
},
["Conversation - Decipher Lens"] = {
310313,
},
["Conversation - Make Connections"] = {
310316,
},
["Disparition de la menace de Wekemara"] = {
310317,
},
["Conversation - Get Notcied"] = {
310318,
},
["Regard du corrupteur"] = {
310319,
310320,
310321,
310334,
310433,
},
["Bourbier de corruption"] = {
310322,
320515,
320516,
},
["Security Bypassed Visual"] = {
310328,
},
["Impact entropique"] = {
310329,
310348,
},
["Observation du Vide"] = {
310331,
310332,
310333,
310540,
},
["Déguisement de D’yet"] = {
310336,
310338,
310339,
},
["Rempli de têtes"] = {
310337,
},
["Apparition d’Aqir acide"] = {
310340,
313441,
},
["Aqir acide"] = {
310343,
310346,
310349,
312662,
313420,
316756,
},
["[DNT] Conversation - First Pack RP"] = {
310344,
},
["Marmonnements d’insanité"] = {
310351,
310352,
310358,
310359,
310380,
310381,
},
["Insanité déchaînée"] = {
310361,
},
["Immunité de l’inquisiteur"] = {
310364,
},
["Sacrifice à N’Zoth"] = {
310397,
},
["Prêt à sacrifier"] = {
310400,
},
["[DNT] Ping - Beam Puzzle Backup"] = {
310401,
},
["Solidifier"] = {
310405,
},
["Dîme d’anima"] = {
310408,
319038,
319059,
348597,
},
["Abomination - sélectionner"] = {
310429,
},
["Inversion : Myopie"] = {
310450,
},
["Inversion : Ne pas regarder"] = {
310451,
},
["Armes de l’Ordre"] = {
310454,
311054,
311075,
311123,
312106,
312951,
314473,
387179,
387181,
387184,
387185,
440345,
},
["[DNT] Create Bearer Scroll"] = {
310456,
},
["[DNT] Create Watcher Scroll"] = {
310457,
},
["[DNT] Create Collector Scroll"] = {
310458,
},
["[DNT] Clean Up Soul Drag"] = {
310459,
},
["Inversion : Pieds brûlés"] = {
310462,
},
["[DNT] Soul Ping End"] = {
310465,
},
["Taille de Fée"] = {
310466,
},
["Faerie Sized - Cancel"] = {
310467,
},
["Cancel Aura: Hunting Inquisitor 01 [DNT]"] = {
310473,
},
["Exécution d’un prisonnier"] = {
310475,
310476,
310477,
},
["Miasme de Vide"] = {
310478,
310499,
},
["Veille de préservation"] = {
310479,
},
["Grenade casse-noisettes"] = {
310484,
321269,
321271,
},
["Mine d’Ombreterre"] = {
310485,
321278,
321283,
321346,
},
["Lance-bolas explosives"] = {
310486,
},
["Bottes à redistribution inertielle"] = {
310490,
322227,
322231,
330914,
},
["Canon de brouillage gravimétrique"] = {
310492,
321635,
341717,
},
["PI3G3-4M3"] = {
310493,
330338,
330609,
343987,
},
["Déphaseur dimensionnel"] = {
310495,
321405,
321422,
},
["Électro-saut"] = {
310496,
321419,
321425,
},
["Mesure de rétorsion"] = {
310497,
321473,
321476,
321503,
},
["Cancel Aura: Hunting Inquisitor 02 [DNT]"] = {
310498,
},
["Bésicles ectoplasmiques souples"] = {
310501,
},
["Cancel Aura: Hunting Inquisitor 03 [DNT]"] = {
310503,
},
["Bésicles ectoplasmiques de conduction"] = {
310504,
},
["Cancel Aura: Hunting Inquisitor 04 [DNT]"] = {
310505,
},
["Cancel Aura: Hunting Inquisitor 05 [DNT]"] = {
310506,
},
["Bésicles ectoplasmiques articulées"] = {
310507,
},
["Cancel Aura: Hunting Inquisitor 06 [DNT]"] = {
310508,
},
["Bésicles ectoplasmiques renforcées"] = {
310509,
},
["Cancel Aura: Hunting Inquisitor 07 [DNT]"] = {
310510,
},
["Cancel Aura: Hunting Inquisitor 08 [DNT]"] = {
310511,
},
["Cancel Aura: Hunting Inquisitor 09 [DNT]"] = {
310512,
},
["Micro-condensateur nécrostatique"] = {
310513,
332979,
332992,
339564,
},
["Cancel Aura: Hunting Inquisitor 10 [DNT]"] = {
310514,
},
["Accélérateurs hydrodynamiques"] = {
310515,
},
["9.0 Engineering - Modified Crafting Reagent 03"] = {
310516,
},
["9.0 Engineering - Modified Crafting Reagent 04"] = {
310517,
},
["Poignée de boulons en læstrite"] = {
310522,
},
["9.0 Professions - REUSE ME"] = {
310523,
},
["Décapant poreux lustrant"] = {
310524,
},
["Ressort enroulé mortel"] = {
310525,
},
["Mécanisme alimenté en asticots"] = {
310526,
},
["9.0 Engineering - Reagent 06"] = {
310528,
},
["9.0 Engineering - Reagent 07"] = {
310529,
},
["9.0 Engineering - Reagent 08"] = {
310532,
},
["Engrandisseur de cible optique"] = {
310533,
321533,
321536,
330038,
},
["Visée réflexe infravert"] = {
310534,
321532,
321535,
329666,
},
["Générateur de tunnel spatiotemporel : Ombreterre"] = {
310535,
},
["Inverseur de vitalité de précision"] = {
310536,
},
["Ingénierie d’Ombreterre"] = {
310539,
310542,
},
["Charges d’Alkorn le Primordial"] = {
310551,
},
["Lancer les charges d’Équilibre de la nature"] = {
310553,
310558,
310569,
},
["Blesser Dunmira"] = {
310559,
},
["Alkorn dépérit"] = {
310560,
312863,
},
["Marmonnements de trahison"] = {
310561,
310563,
},
["Radiance d’Azeroth"] = {
310564,
310565,
314819,
316271,
318741,
318744,
318761,
318762,
318763,
318764,
319258,
},
["Charges de l’ancien Dunmira"] = {
310566,
},
["Trahi"] = {
310567,
},
["Porter un plateau d’aspirant"] = {
310568,
328840,
338429,
358517,
358539,
},
["[DNT] Heal Dunmira"] = {
310570,
},
["[DNT] Damage Alkorn"] = {
310571,
},
["Cancel All \"Balance of Nature\" Auras"] = {
310572,
312822,
},
["Cancel All Deterioration Auras"] = {
310575,
},
["[DNT] Cancel In Pod Choice Vehicle"] = {
310577,
},
["[DNT] Kill Credit: Prepare the Forge"] = {
310585,
324946,
},
["Cosmetic Cloak"] = {
310587,
},
["Summon Soul [DNT]"] = {
310589,
310628,
311777,
311788,
311878,
},
["Cosmetic - Ardenweald Druid State [DNT]"] = {
310590,
},
["Protecteur vigilant"] = {
310592,
310595,
310597,
310599,
310600,
310601,
310602,
},
["[DNT] Raw Material Visual"] = {
310598,
},
["[DNT] Commune with Tirna Vaal"] = {
310612,
},
["Déguisement de désavoué"] = {
310616,
},
["Ping Soul Guardians [DNT]"] = {
310618,
},
["Sol toxique"] = {
310619,
},
["Reverse Cast: Ritual Beam [DNT]"] = {
310621,
311995,
},
["Communion avec Tirna Vaal"] = {
310622,
},
["Communier avec Tirna Vaal"] = {
310624,
},
["Cancel: Soul Ward [DNT]"] = {
310625,
},
["Reverse Cast: Summon Soul [DNT]"] = {
310626,
},
["Porter un morceau d’assemblage"] = {
310630,
312488,
312589,
319398,
319399,
},
["Porter une bobine sur un plateau d’aspirant"] = {
310632,
},
["Porter un morceau de tissu"] = {
310634,
},
["[DNT] Stack Test"] = {
310636,
},
["[DNT] Kill Credit: Aura Stacks"] = {
310637,
},
["Chaleur de la forge"] = {
310638,
},
["Afflux d’anima"] = {
310639,
323373,
331997,
},
["[DNT] Low Heat Warning"] = {
310641,
},
["[DNT] High Heat Warning"] = {
310642,
},
["[DNT] Anima Surge"] = {
310645,
},
["Ajouter du combustible"] = {
310646,
},
["Ouverture du conduit de ventilation"] = {
310647,
},
["Bouche d’aération"] = {
310649,
},
["[DNT] All Dialogue Cooldown"] = {
310650,
},
["[DNT] Forge Heat Area Restriction"] = {
310651,
},
["Bound Soul [DNT]"] = {
310652,
316770,
317279,
317280,
318404,
319576,
329361,
344901,
346745,
350912,
351354,
},
["Invocation de scarabées"] = {
310654,
},
["Animer Alkorn le Primordial"] = {
310655,
},
["Backup Credit"] = {
310657,
342424,
1242169,
},
["Animer l’ancienne Dunmira"] = {
310658,
},
["Invocation d’un scarabée"] = {
310660,
},
["Soul Ritual: Soul to Well [DNT]"] = {
310661,
316885,
325557,
},
["Appât à sole solitaire"] = {
310663,
331688,
},
["Appât à carangue iridescente"] = {
310664,
331692,
},
["Appât à brochet branchies-argentées"] = {
310665,
331690,
},
["Appât à tarpon grêlé"] = {
310666,
331695,
},
["Appât à piranha épineux"] = {
310667,
331699,
},
["Appât à thade élyséen"] = {
310668,
331698,
},
["Canne à pêche à couronne"] = {
310669,
},
["[DNT] Just Right Warning"] = {
310673,
},
["Canne à pêche des négociants - aura d’appât"] = {
310674,
},
["Pêche d’Ombreterre"] = {
310675,
310676,
},
["Répandre de la poussière de Fée"] = {
310677,
},
["[DNT] Cosmetic - Periodic Explosion"] = {
310678,
},
["Ceinturon de crânes"] = {
310679,
},
["[DNT] Armor Piece Cosmetic"] = {
310683,
},
["[DNT] Event Interrupt"] = {
310684,
},
["[DNT] Kill Credit: Assist Forgelite"] = {
310685,
},
["Transform [DNT]"] = {
310686,
400593,
431566,
465540,
467096,
},
["Tenir bon"] = {
310687,
},
["Réversion des dépravés"] = {
310688,
310691,
310692,
310693,
310694,
310695,
310696,
310697,
310698,
310699,
310703,
},
["Flammes ravageuses"] = {
310690,
310705,
310710,
310711,
311194,
311195,
311202,
311947,
311959,
311964,
},
["Porter un orbe d’anima sur un plateau d’aspirant"] = {
310702,
},
["Summon Abomination - Visual"] = {
310707,
},
["Carry Me Away [DNT]"] = {
310716,
},
["Abomination - Ride V2"] = {
310717,
},
["Abomination - Ride V3"] = {
310718,
},
["Abomination - Ride V4"] = {
310719,
},
["Extermination d’élite"] = {
310720,
312456,
472241,
1215782,
1215783,
},
["Humble bénédiction"] = {
310722,
},
["Délestage d’anima"] = {
310724,
},
["Abomination - Sniff V2"] = {
310725,
},
["Abomination - Sniff V3"] = {
310726,
},
["Abomination - Sniff V4"] = {
310727,
},
["Trapped Soul [DNT]"] = {
310729,
},
["Abomination - DPS V2"] = {
310730,
},
["Abomination - DPS V3"] = {
310731,
},
["Abomination - DPS V4"] = {
310732,
},
["Abomination - Tank V2"] = {
310734,
},
["Abomination - Tank V3"] = {
310735,
},
["Abomination - Tank V4"] = {
310736,
},
["Summon Abomination - Reset"] = {
310742,
},
["Consultation du souvenir"] = {
310743,
315330,
},
["Le maître des mensonges"] = {
310747,
},
["Marchandise gangrenée"] = {
310751,
310759,
},
["Téléportation : Durotar"] = {
310752,
},
["Porter des parchemins sur un plateau"] = {
310757,
},
["[DNT] Challenge Aspirant 01"] = {
310760,
},
["[DNT] Challenge Aspirant 02"] = {
310761,
},
["Fiole de poix caustique"] = {
310763,
},
["Récolte dépravée"] = {
310765,
327016,
},
["Invocation d’artéfact ancien"] = {
310767,
},
["Déguisement disponible"] = {
310774,
},
["Stoneborn Can Wake [DNT]"] = {
310778,
},
["Statue vive-pierre (M)"] = {
310782,
310978,
319098,
329351,
},
["Aura d’image miroir"] = {
310787,
},
["Pompage de sang"] = {
310788,
310793,
319005,
319006,
},
["Abomination - Visual - Extra - Crown"] = {
310789,
},
["Generic Ride Aura Seat 1 with Flight"] = {
310791,
},
["Abomination - Visual - Extra - Gas"] = {
310802,
},
["Patience d’Andira"] = {
310805,
328074,
},
["Abomination - Visual - Extra - Arrows"] = {
310810,
},
["Abomination - Visual - Prop - Green Doll"] = {
310811,
},
["La partie est lancée"] = {
310812,
},
["C’est pas marrant !"] = {
310813,
},
["Abomination - Visual - Extra - Bugs"] = {
310815,
},
["Keeping Conversation"] = {
310816,
},
["Réponse appropriée"] = {
310820,
},
["Abomination - Visual - Prop - Skull Protector"] = {
310824,
},
["Réacteur à étincelles"] = {
310827,
},
["Abomination - Visual - Extra - Impaled Skull"] = {
310828,
},
["Frappe désorientante"] = {
310830,
},
["Abomination - Visual - Extra - Papers"] = {
310831,
},
["Dague assombrie"] = {
310834,
},
["Armes chargées"] = {
310835,
},
["Éventail de couteaux de l’Ombre"] = {
310836,
},
["Void Trap Ping"] = {
310837,
},
["Attaque sombre"] = {
310838,
},
["Complainte des profondeurs"] = {
310839,
310840,
},
["Soins de l’ombre"] = {
310842,
},
["Sombre châtiment"] = {
310845,
},
["Sphère solaire"] = {
310849,
},
["Anneau de vapeur vertical"] = {
310850,
},
["[DNT] Feign Death - Azerite Shards"] = {
310853,
},
["Invocation de faune"] = {
310854,
310867,
313367,
313368,
},
["Transport de bobine"] = {
310857,
},
["[DNT] Kill Credit: First Cleansing Completed"] = {
310858,
},
["[DNT] Magni Teleport Out"] = {
310859,
},
["[DNT] Kill Credit: Vesper of Clarity"] = {
310860,
},
["[DNT] Kill Credit: Reflect on Life"] = {
310861,
},
["[DNT] Kill Credit: Don the Vestments"] = {
310862,
},
["Habits rituels kyrians"] = {
310863,
314669,
},
["Cloche sonnée"] = {
310864,
},
["Abomination - Visual - Extra - Collector Dash"] = {
310865,
},
["Sandales en suaire"] = {
310869,
},
["Robe en suaire"] = {
310870,
},
["Pèlerine en suaire"] = {
310871,
},
["Mitaines en suaire"] = {
310872,
},
["Chaperon en suaire"] = {
310873,
},
["Pantalon en suaire"] = {
310874,
},
["Spallières en suaire"] = {
310875,
},
["Ceinture en suaire"] = {
310876,
},
["Brassards en suaire"] = {
310877,
},
["Sandales voilées-de-deuil"] = {
310878,
332030,
332065,
338997,
350378,
},
["Robe voilée-de-deuil"] = {
310879,
332031,
332066,
338996,
},
["Cape voilée-de-deuil"] = {
310880,
332032,
332067,
338995,
},
["Mitaines voilées-de-deuil"] = {
310881,
332033,
332068,
338998,
},
["Chaperon voilé-de-deuil"] = {
310882,
332034,
332069,
339000,
},
["Pantalon voilé-de-deuil"] = {
310883,
332035,
332070,
339001,
},
["Spallières voilées-de-deuil"] = {
310884,
332036,
332071,
339002,
},
["Ceinture voilée-de-deuil"] = {
310885,
332037,
332072,
339003,
},
["Brassards voilés-de-deuil"] = {
310886,
332038,
332073,
339004,
},
["Bottillons en dentelle d’ombre"] = {
310896,
},
["Tunique en dentelle d’ombre"] = {
310897,
},
["Cape en dentelle d’ombre"] = {
310898,
},
["Protège-mains en dentelle d’ombre"] = {
310899,
},
["Capuche en dentelle d’ombre"] = {
310900,
},
["Chausses en dentelle d’ombre"] = {
310901,
},
["Mantelet en dentelle d’ombre"] = {
310902,
},
["Corde en dentelle d’ombre"] = {
310903,
},
["Crispins en dentelle d’ombre"] = {
310904,
},
["Bandage épais en suaire"] = {
310923,
},
["Bandage en suaire"] = {
310924,
},
["Bourse d’artisan"] = {
310933,
332684,
},
["Enchantement de fil ensorcelé 01"] = {
310941,
310946,
},
["Enchantement de fil ensorcelé 02"] = {
310942,
310947,
},
["Enchantement de fil ensorcelé 03"] = {
310943,
310948,
},
["Couture d’Ombreterre"] = {
310949,
310950,
},
["Heurt chargé"] = {
310951,
310952,
310954,
311071,
311072,
368465,
368466,
368712,
368714,
382768,
382780,
382783,
},
["Petit papillon"] = {
310953,
},
["Feindre la mort permanent (attaché, assis)"] = {
310955,
},
["Supplanter l’affichage de la puissance"] = {
310957,
310958,
317552,
324062,
324185,
327013,
391554,
394104,
407698,
},
["Periodic: Cast Missile [DNT]"] = {
310970,
312025,
354470,
},
["Missile: Summon Manifestation [DNT]"] = {
310972,
312026,
354471,
},
["Éveil de l’éther"] = {
310974,
310975,
},
["Summon Manifestation [DNT]"] = {
310977,
312027,
354472,
},
["Vomitus"] = {
310979,
},
["Effet aléatoire de l’Antre"] = {
310981,
310982,
},
["Ailes de Branchet"] = {
310988,
310989,
310993,
337699,
337700,
341685,
347904,
},
["Se tenir ici"] = {
310990,
1269335,
},
["Cosmetic - ChannelCastOmni Breakable (Revendreth Anima)"] = {
310991,
},
["Vol de Branchet"] = {
310994,
310997,
343514,
},
["Porter un siège"] = {
310995,
},
["Atterrissage de Branchet"] = {
310996,
},
["Piège du panier déclenché"] = {
310998,
311771,
},
["Invocation de Grat’cap"] = {
310999,
311006,
323307,
323308,
},
["Porter des reliques avec génuflexions"] = {
311001,
},
["Cosmetic - Hold Candelabra (Dredger)"] = {
311009,
},
["Discussion Credit"] = {
311011,
311012,
},
["Éruption monstrueuse"] = {
311014,
311015,
311016,
},
["Invocation de l’esprit de l’écureuil"] = {
311022,
311024,
328233,
},
["Choc d’effroi"] = {
311023,
314883,
},
["[DNT] Unused"] = {
311026,
321983,
375702,
},
["Médecin de peste"] = {
311033,
},
["Gratitude tacite"] = {
311035,
},
["[DNT] Summon Malfunctioning Gatamatos"] = {
311038,
},
["Voie vers la folie"] = {
311041,
},
["[DNT] Force Cast Meditation"] = {
311044,
},
["Invocation de l’esprit de la loutre"] = {
311047,
311048,
},
["Bain"] = {
311049,
314756,
},
["Arriver"] = {
311053,
},
["Invocation de l’esprit du félin"] = {
311055,
311056,
},
["Maw Cosmetic"] = {
311057,
313045,
326326,
347433,
},
["Sous l’effet de la poussière scintillante"] = {
311058,
},
["Invocation de l’esprit de la chouette"] = {
311059,
311060,
},
["Inspecter le panier"] = {
311062,
},
["[DNT] Soul Mirror Cover"] = {
311063,
},
["[DNT] Trigger 01"] = {
311064,
},
["[DNT] Credit Ping"] = {
311067,
},
["Introspection approfondie"] = {
311068,
311077,
311079,
},
["Enterrer"] = {
311069,
},
["[DNT] Summon Wave 01 Creature"] = {
311070,
},
["Ruée affolée"] = {
311074,
311081,
311084,
},
["[DNT] Summon Wave 02 Creature"] = {
311076,
},
["[DNT] Trigger 02"] = {
311078,
},
["Enfoui"] = {
311080,
},
["[DNT] Trigger 03"] = {
311082,
},
["Kyrians"] = {
311083,
321076,
341774,
},
["Clarté accablante"] = {
311085,
},
["Cancel and Cleanup conversations [DNT]"] = {
311087,
},
["Enterrer le gorm"] = {
311088,
},
["Contrôleur du dôme"] = {
311089,
318797,
318800,
},
["Vide condensé"] = {
311091,
311097,
311098,
},
["Ping Squirrel"] = {
311092,
326677,
},
["Accroché au mur"] = {
311096,
312354,
},
["Annuler l’enfouissement du gorm"] = {
311100,
},
["Annuler toutes les invocations d’esprit"] = {
311101,
},
["[DNT] Magni Teleport In"] = {
311102,
},
["Haleine fraîche mentholée"] = {
311103,
},
["Lacets de tulle"] = {
311107,
},
["Ammi Conversation"] = {
311108,
},
["Démon de la danse"] = {
311113,
311773,
},
["Tenir une pomme"] = {
311114,
},
["Frappe des ailes de Branchet"] = {
311115,
},
["Esprit de la loutre tout juste secouru"] = {
311118,
},
["Esprit du félin tout juste secouru"] = {
311119,
},
["Esprit de la chouette tout juste secouru"] = {
311120,
},
["Carapace dentelée"] = {
311121,
},
["Ligerune"] = {
311125,
},
["Cour de l’Hiver"] = {
311126,
},
["Tombe-Vice"] = {
311127,
},
["[DNT] Ping - Sanctuary RP"] = {
311128,
},
["Énergie apaisante"] = {
311129,
},
["Trait d’anima"] = {
311133,
318221,
318223,
319296,
319297,
323538,
324526,
327014,
328601,
336768,
343622,
362383,
364236,
364241,
},
["Cosmetic - Pouring Liquid"] = {
311134,
316196,
},
["Gatamatos est proche"] = {
311135,
311157,
347859,
},
["Inspecter le capturêve"] = {
311136,
},
["Amélioration d’anima"] = {
311137,
},
["Régénération d’anima"] = {
311138,
326540,
330775,
330937,
345563,
},
["Kill Credit: Dreamcatcher Filled"] = {
311140,
},
["Periodic - Credit for filling Dreamcatcher"] = {
311141,
},
["[DNT] Dismiss Gatamatos"] = {
311142,
},
["Cadence Conversation"] = {
311146,
},
["Conversation du groupe 1"] = {
311147,
},
["Hurlement de tempête"] = {
311148,
311149,
311155,
436420,
436421,
},
["Conversation du groupe 2"] = {
311150,
},
["Conversation du groupe 3"] = {
311151,
},
["Conversation du groupe 4"] = {
311152,
},
["Conversation du groupe 5"] = {
311153,
},
["Annuler tous les choix"] = {
311154,
},
["[DNT] Summon Gatamatos"] = {
311156,
347860,
},
["Régénération cauchemardesque"] = {
311161,
},
["Mère des serpents"] = {
311164,
311165,
311169,
311170,
311171,
},
["Chaise ornée"] = {
311174,
311175,
},
["Aperçu de l’infini"] = {
311176,
314118,
314125,
},
["Imprégné d’anima"] = {
311179,
324623,
346390,
358188,
},
["Défenseur de Tourment"] = {
311180,
},
["Téléportation de miroir : tour des Redelav"] = {
311183,
},
["Souffle des mourants"] = {
311185,
311186,
311187,
311188,
},
["Cosmetic - ChannelCastOmni Breakable (Venthyr - Sinstone + Anima)"] = {
311191,
},
["Puissance élyséenne"] = {
311193,
357996,
364930,
},
["Porter une stèle du vice 1"] = {
311196,
},
["Direction Mécagone !"] = {
311204,
},
["Vive le roi !"] = {
311208,
},
["Force unifiée"] = {
311210,
311211,
311212,
311213,
311304,
311306,
313643,
},
["Étincelle d’inspiration"] = {
311214,
311215,
311216,
311217,
},
["Téléportation : raid de N’Zoth"] = {
311219,
},
["Taupe mécanique pour le Sinistre écluseur (portail)"] = {
311220,
},
["Anneau de purification"] = {
311224,
311226,
},
["Téléportation : Irion"] = {
311227,
},
["Téléportation : Maut"] = {
311228,
},
["Confiscation…"] = {
311229,
},
["Téléportation : prophète Skitra"] = {
311230,
},
["Orbe directeur"] = {
311231,
},
["Téléportation : Ka’zir et Zek’tix"] = {
311232,
},
["Téléportation : sombre inquisitrice Xanesh"] = {
311233,
},
["Téléportation : Vexiona"] = {
311234,
},
["Téléportation : Shad’har l’Insatiable"] = {
311235,
},
["Téléportation : Il’gynoth, la Corruption ressuscitée"] = {
311236,
},
["Téléportation : Ra Den le Spolié"] = {
311237,
},
["Téléportation : Drest’agath"] = {
311238,
},
["Téléportation : carapace de N’Zoth"] = {
311239,
},
["Téléportation : esprit de N’Zoth"] = {
311240,
},
["Œufs vivaces"] = {
311242,
},
["[DNT] Cosmetic Area Trigger"] = {
311243,
},
["Disparition des invocations d’orbe directeur"] = {
311244,
},
["Grâce de Kalisthène"] = {
311245,
},
["[DNT] Placeholder RP Ping"] = {
311246,
},
["Fiole de préservation mentale"] = {
311248,
},
["Placeholder: Covenent Ability"] = {
311251,
},
["Anima drainé"] = {
311253,
311298,
319895,
},
["Coilhead Kill"] = {
311254,
},
["Kill Credit: Dreamcatcher Reached"] = {
311263,
},
["Invocation des profondeurs"] = {
311266,
},
["Certificat d’explorateur"] = {
311270,
},
["Jeter l’énergie"] = {
311271,
},
["Récupérer de l’énergie"] = {
311274,
},
["Cadavre contaminé"] = {
311275,
},
["Missive scélérate"] = {
311276,
},
["Régénération d’éther"] = {
311277,
},
["Porter un tonneau d’anima"] = {
311278,
311286,
},
["Saupoudrage d’anima"] = {
311281,
311282,
311283,
311284,
313090,
},
["Félicia"] = {
311289,
},
["Abomination du bastion"] = {
311290,
},
["Totem carillonneur"] = {
311293,
312955,
324386,
324519,
324520,
324522,
324549,
356790,
356791,
375956,
375961,
375962,
375963,
375964,
375973,
},
["[DNT] Broken Effect"] = {
311294,
},
["File d’attente pour Sombrivage (héroïque)"] = {
311301,
},
["[DNT] Broken Floor"] = {
311307,
},
["Force du gardien"] = {
311308,
311309,
311310,
311311,
},
["Inversion : En proie aux ombres"] = {
311312,
},
["[DNT] Summon Tentacle"] = {
311313,
},
["Conversation: Sitting"] = {
311319,
},
["Coups de grâce"] = {
311320,
311321,
},
["Fendoir maudit"] = {
311323,
},
["Motifs de tourment"] = {
311330,
311334,
311335,
311336,
311395,
},
["File d’attente pour la bataille de Sombrivage (mode héroïque)"] = {
311337,
311341,
},
["Transformation de chien de l’enfer"] = {
311346,
311347,
311350,
311352,
311356,
311357,
},
["[DNT] Tentacle Death"] = {
311351,
311353,
},
["Couronne de fleurs de Gunn"] = {
311354,
},
["Void Realm Phase In"] = {
311358,
},
["Obtenir la monture abeille"] = {
311359,
},
["C’est un ordre !"] = {
311360,
},
["Kill Credit: Eat the Grand Feast"] = {
311365,
},
["Toucher du Corrupteur"] = {
311367,
311401,
},
["Alignement parallèle"] = {
311371,
311372,
},
["[DNT] Generic - Flying Kyrian Beam Channel"] = {
311374,
336607,
},
["[DNT] Generic - Flying Kyrian Channel Omni"] = {
311375,
},
["[DNT] Generic - Flying Kyrian Channel Directed"] = {
311376,
},
["[DNT] Collapsing"] = {
311377,
311379,
},
["Émanations crépusculaires"] = {
311378,
311380,
},
["Kill Credit: Calibrated Mawstone Used"] = {
311381,
},
["Lacération du Vide"] = {
311382,
1254093,
1266715,
1266718,
},
["Synchronisation…"] = {
311384,
},
["Lancer de poudre de boufflante"] = {
311385,
},
["Folie : Entomophobie"] = {
311389,
311390,
311521,
311524,
311525,
311526,
311527,
},
["[DNT] Channel Anima"] = {
311391,
311393,
},
["Déversement"] = {
311394,
1306372,
},
["Rayon de câble statique"] = {
311396,
},
["[DNT] Shock"] = {
311397,
},
["Attaque de lame"] = {
311399,
311400,
},
["Afflux sanguin massif"] = {
311402,
},
["Encre ombreuse"] = {
311405,
},
["Encre lumineuse"] = {
311406,
},
["Codex des défunts récents"] = {
311408,
},
["Contrat : Les Transcendés"] = {
311409,
311458,
},
["Contrat : L’Hallali"] = {
311410,
311459,
},
["Contrat : L’Armée immortelle"] = {
311411,
311460,
},
["Contrat : La cour des Moissonneurs"] = {
311412,
311457,
},
["Broyage de masse de fatalées"] = {
311413,
},
["Broyage de masse de plante-torche du veilleur"] = {
311414,
},
["Broyage de masse d’endeuillées"] = {
311415,
},
["Broyage de masse de courgineuses"] = {
311416,
},
["Broyage de masse de belles-de-l’aube"] = {
311417,
},
["Broyage de masse de belladones"] = {
311418,
},
["Écrit de pillage de tombes"] = {
311423,
311649,
311650,
},
["Codex de l’esprit impassible"] = {
311424,
324028,
324029,
},
["Tome de l’esprit impassible"] = {
311425,
321923,
},
["Carte de Sombrelune de Mort"] = {
311441,
},
["[DNT] [REUSE ME] [MTMM]"] = {
311443,
},
["Suite d’Invincibilité"] = {
311444,
},
["Rune de Vantus : Hurlaile"] = {
311445,
311500,
},
["Rune de Vantus : destructeur affamé"] = {
311446,
311501,
},
["Rune de Vantus : artificier Xy’mox"] = {
311447,
311502,
367123,
367124,
},
["Rune de Vantus : salut du roi-soleil"] = {
311448,
311503,
},
["Rune de Vantus : dame Inerva Sombreveine"] = {
311449,
311504,
},
["Rune de Vantus : conseil du Sang"] = {
311450,
311505,
},
["Rune de Vantus : Fangepoing"] = {
311451,
311506,
},
["Rune de Vantus : généraux de la Légion de pierre"] = {
311452,
311507,
},
["Rune de Vantus : château Nathria"] = {
311453,
311685,
},
["CC Soul Flay Creature Cosmetics"] = {
311455,
},
["Explosion rugissante"] = {
311456,
},
["Écrit de Robustesse surnaturelle"] = {
311461,
},
["Écrit de cris de guerre surnaturels"] = {
311462,
},
["Écrit d’Intelligence surnaturelle"] = {
311463,
},
["As de Putrescence"] = {
311464,
},
["Deux de Putrescence"] = {
311465,
},
["Trois de Putrescence"] = {
311466,
},
["Quatre de Putrescence"] = {
311467,
},
["Cinq de Putrescence"] = {
311468,
},
["Six de Putrescence"] = {
311469,
},
["Sept de Putrescence"] = {
311470,
},
["Huit de Putrescence"] = {
311471,
},
["As de Quiétude"] = {
311474,
},
["Deux de Quiétude"] = {
311475,
},
["Trois de Quiétude"] = {
311476,
},
["Quatre de Quiétude"] = {
311477,
},
["Cinq de Quiétude"] = {
311478,
},
["Six de Quiétude"] = {
311479,
},
["Sept de Quiétude"] = {
311480,
},
["Huit de Quiétude"] = {
311481,
},
["As de Voracité"] = {
311483,
},
["Deux de Voracité"] = {
311484,
},
["Trois de Voracité"] = {
311485,
},
["Quatre de Voracité"] = {
311486,
},
["Cinq de Voracité"] = {
311487,
},
["Six de Voracité"] = {
311488,
},
["Sept de Voracité"] = {
311489,
},
["Huit de Voracité"] = {
311490,
},
["Hâte vorace"] = {
311491,
},
["As d’Invincibilité"] = {
311492,
},
["Deux d’Invincibilité"] = {
311493,
},
["Trois d’Invincibilité"] = {
311494,
},
["Quatre d’Invincibilité"] = {
311495,
},
["Cinq d’Invincibilité"] = {
311496,
},
["Six d’Invincibilité"] = {
311497,
},
["Sept d’Invincibilité"] = {
311498,
},
["Huit d’Invincibilité"] = {
311499,
},
["Thrombose"] = {
311508,
},
["Explosion de sang coagulé"] = {
311509,
},
["Invocation de fantômes"] = {
311511,
311515,
},
["[DNT] Germinating Spore"] = {
311514,
},
["Utiliser le levier !"] = {
311519,
},
["Regard cauchemardesque"] = {
311520,
311522,
311523,
},
["Invoquer Mekkanivelle"] = {
311542,
},
["Flayed Soul Creature Cosmetics"] = {
311543,
},
["Pluie sanglante"] = {
311544,
311545,
311546,
311547,
},
["Hache pivotante"] = {
311549,
343592,
343596,
343598,
343600,
343602,
},
["Peur du Vide"] = {
311550,
311552,
314614,
},
["Ping de combat"] = {
311553,
311554,
431854,
436276,
459361,
},
["[DNT] Origination Protocol Image"] = {
311555,
},
["Folie : Intention fluctuante"] = {
311557,
311560,
},
["Intention fluctuante"] = {
311558,
311631,
311638,
},
["[DNT] Summon Minos Mobs"] = {
311559,
},
["[DNT] Summon Nikolon"] = {
311566,
351247,
},
["[DNT] Dummy Ping - Leave Area Trigger"] = {
311567,
},
["[DNT] Dummy Ping - Enter Area Trigger"] = {
311569,
},
["Réveiller Mekkanivelle"] = {
311573,
},
["Enchaînement monstrueux"] = {
311574,
},
["Organe endommagé"] = {
311577,
},
["Invité"] = {
311578,
333385,
},
["[DNT] Personal Phase"] = {
311580,
315286,
321154,
350822,
},
["[DNT] Instantly Despawn Personal Phase"] = {
311582,
},
["[DNT] Force Nearby Players to Send Event"] = {
311585,
311588,
311590,
},
["[DNT] Send Event 02"] = {
311586,
},
["[DNT] Send Event 03"] = {
311587,
},
["[DNT] Send Event 04"] = {
311589,
},
["Void Orb Stalker Visual"] = {
311591,
},
["Rayon d’orbe du Vide"] = {
311592,
},
["[DNT] Attack of the Dark Kyrian RTC - FTB"] = {
311593,
},
["Réceptacle de visions horrifiques"] = {
311594,
311597,
311599,
313708,
313710,
},
["[DNT] Attack of the Dark Kyrian RTC"] = {
311595,
},
["Visions coalescentes"] = {
311600,
},
["[DNT] Formation Selection"] = {
311601,
311604,
311605,
},
["Kill Credit -Latchpick Looted"] = {
311607,
},
["Kill Credit - Lens Looted"] = {
311608,
},
["Apparition de Psychus"] = {
311609,
},
["Transformation en traqueur de l’Œil de l’esprit"] = {
311610,
},
["Visite de la nécropole"] = {
311611,
323907,
},
["Abomination - Visual - Extra - Flies"] = {
311612,
},
["Abomination - Visual - Prop - Pirate Flag"] = {
311613,
},
["Abomination - Visual - Prop - Top Hat"] = {
311614,
},
["Abomination - Visual - Prop - Dash's Pack"] = {
311615,
},
["Choix de l’extension - Alliance"] = {
311616,
},
["Lentille de décryptage"] = {
311617,
311618,
311640,
},
["Téléportation de l’Œil de l’esprit"] = {
311621,
},
["Suite de Quiétude"] = {
311625,
333812,
},
["Créer une suite d’Invincibilité"] = {
311626,
},
["Créer une suite de Voracité"] = {
311628,
},
["Suite de Putrescence"] = {
311629,
},
["Lancer de gros sac de pièces"] = {
311630,
311635,
},
["Gros sac de pièces"] = {
311633,
311644,
},
["Œil mystérieux"] = {
311636,
321044,
},
["Vent de l’effroi"] = {
311639,
1258174,
1260720,
},
["Kill Credit: All Gorm Burrows Collapsed"] = {
311642,
},
["Foyer au repos de Faol"] = {
311643,
},
["Insigne rajani"] = {
311646,
},
["Insigne de l’Accord d’Uldum"] = {
311647,
},
["Brume écrasante"] = {
311648,
311730,
312546,
337043,
},
["Purifier la pierre"] = {
311651,
},
["Focalisation sur les réparations"] = {
311653,
},
["Invocation de la matriarche gorm"] = {
311658,
312446,
},
["Avalés tout crus !"] = {
311659,
},
["Arrivée de la matriarche gorm"] = {
311662,
},
["Cosmetic - Hold Lantern - Breakable (Venthyr)"] = {
311665,
},
["Cancel Shortcut Summon (DNT)"] = {
311669,
344030,
397930,
},
["Invocation de vol de dragon"] = {
311670,
397925,
},
["Shortcut Summon (DNT)"] = {
311671,
311779,
311874,
344033,
397926,
},
["Cancel Vehicle Shortcut (DNT)"] = {
311673,
344031,
397929,
},
["Gelée peste-née"] = {
311675,
311676,
312833,
},
["Aide draconique"] = {
311677,
397924,
},
["Parchemin de téléportation vers le Nexus"] = {
311678,
},
["Cultist Boss - Arena Visuals"] = {
311679,
},
["Parchemin du camp de Tirisfal"] = {
311681,
},
["Cherche !"] = {
311682,
311735,
311739,
323388,
323419,
327345,
327350,
327423,
340772,
340809,
340810,
340820,
340821,
},
["Gardien des runes"] = {
311683,
311693,
},
["Rune Visual Zap"] = {
311684,
},
["Colonne de gardien des âmes"] = {
311688,
},
["Flèche de gardien des âmes"] = {
311689,
},
["Saut céleste vers les clairières de Tirisfal"] = {
311694,
311695,
},
["Installation du réseau"] = {
311702,
},
["Parchemin de Caer Darrow"] = {
311703,
},
["Parchemin du bois de la Pénombre"] = {
311704,
311709,
},
["Foyer à Baie-du-Butin"] = {
311705,
},
["Ordre en cours…"] = {
311710,
},
["Parchemin des terres Foudroyées"] = {
311711,
311800,
},
["Parchemin de la forêt d’Elwynn"] = {
311712,
},
["Peste reconvertie"] = {
311713,
},
["Épuration"] = {
311715,
352803,
384441,
413393,
433646,
},
["Kill Credit - 1st Portal"] = {
311717,
321816,
},
["Prendre la ville"] = {
311718,
},
["Échec de l’escorte"] = {
311719,
},
["Abomination - Visual - Prop - Tea Table"] = {
311720,
},
["Rebut pestifère"] = {
311723,
},
["Mérite du champ de bataille"] = {
311724,
},
["Obtention d’un élixir"] = {
311725,
},
["Fly to Shield Hill (DNT)"] = {
311728,
311729,
},
["Shield Hill Teleport (DNT)"] = {
311737,
},
["Ride Hippogryph (DNT)"] = {
311740,
311741,
311742,
311751,
},
["Foyer au tombeau d’Uther"] = {
311749,
},
["Empowered Flying [DNT]"] = {
311752,
},
["Empowered Flying - Moving Fast [DNT]"] = {
311753,
},
["Suivi désactivé"] = {
311754,
311968,
},
["Suivi activé"] = {
311755,
311971,
},
["Avertissement : grondement"] = {
311757,
},
["Trap Self [DNT]"] = {
311762,
317352,
319710,
319929,
},
["Maison Malbruyère"] = {
311768,
},
["Gain de santé mentale"] = {
311776,
},
["Invocation d’un élémentaire d’air"] = {
311778,
311780,
},
["Maison Primula"] = {
311781,
},
["Maison Sombreveine"] = {
311782,
},
["Maison Aigrevin"] = {
311783,
},
["Maison Fangenuit"] = {
311784,
},
["Maison Vicecroc"] = {
311785,
},
["Dépôt d’asticots"] = {
311786,
},
["Branchet - véhicule - un monte à bord"] = {
311787,
},
["Rétrécir et retrouver sa taille (1 s)"] = {
311790,
},
["Aura de déplacement de Daisy"] = {
311793,
},
["Twigin's Ride Aura"] = {
311795,
},
["Départ de l’Accusatrice de la crypte"] = {
311797,
},
["Parchemin de Karazhan"] = {
311798,
},
["Invocation d’asticot"] = {
311799,
},
["Conseil utile"] = {
311801,
311802,
311803,
},
["[DNT] Summon Andira"] = {
311804,
312096,
},
["Écouter l’annonce"] = {
311817,
},
["Matriarche gorm repoussée"] = {
311821,
312654,
312673,
},
["Prime du prétendant corrompu"] = {
311822,
311823,
311824,
311825,
311826,
},
["Suivre la matriarche gorm"] = {
311827,
311965,
},
["Attraction mondiale d’agonie périodique"] = {
311828,
},
["80% des points de vie"] = {
311833,
},
["70% des points de vie"] = {
311834,
},
["60% des points de vie"] = {
311835,
},
["Prime du combattant corrompu"] = {
311838,
311839,
311840,
311841,
311842,
},
["FX Test Spell"] = {
311843,
},
["Prime du rival corrompu"] = {
311844,
313403,
313405,
313407,
313411,
},
["Andira est proche"] = {
311846,
312097,
},
["Garder les bougies allumées"] = {
311847,
},
["Cruche de pureté"] = {
311850,
311851,
},
["Invocation d’Erazmin"] = {
311854,
},
["Équipe de raid de la ville"] = {
311855,
},
["Cruche de grenier"] = {
311857,
311858,
},
["Amas de joyaux polyvalent"] = {
311859,
},
["Prime d’élite corrompu"] = {
311860,
},
["Cruche de jade"] = {
311861,
311862,
},
["Amas de joyaux mortel"] = {
311863,
},
["Amas de joyaux magistral"] = {
311864,
},
["Amas de joyaux rapide"] = {
311865,
},
["Doublet de joyaux polyvalent"] = {
311866,
},
["Doublet de joyaux combinés"] = {
311867,
},
["Doublet de joyaux mortel"] = {
311868,
},
["Doublet de joyaux magistral"] = {
311869,
},
["Doublet de joyaux revitalisant"] = {
311870,
325492,
},
["Doublet de joyaux rapide"] = {
311871,
},
["Invocation du cerf-volant de Li Li"] = {
311873,
},
["9.x Jewelcrafting - Cut Prim Stat Gem - STR"] = {
311875,
},
["9.x Jewelcrafting - Cut Prim Stat Gem - AGI"] = {
311876,
},
["9.x Jewelcrafting - Cut Prim Stat Gem - INT"] = {
311879,
},
["Bague mortelle en læstrite"] = {
311880,
},
["Bague rapide en læstrite"] = {
311881,
},
["Bague magistrale en læstrite"] = {
311882,
},
["Bague polyvalente en læstrite"] = {
311883,
},
["Anneau en vicevyr mortel"] = {
311884,
},
["Anneau rapide en oxxéine"] = {
311885,
},
["Anneau magistral en phædrum"] = {
311886,
},
["Anneau polyvalent en solénium"] = {
311887,
},
["[DNT] Demi Lich Minigame Tracking Aura"] = {
311892,
},
["Marqué par le Vide"] = {
311893,
311912,
311986,
},
["Remove a Stack of Demi Lich Minigame Tracking Aura"] = {
311894,
},
["Définir pansement 1"] = {
311895,
},
["Trigger Remove Candle"] = {
311896,
},
["Foyer à Reflet-de-Lune"] = {
311897,
},
["Allumer la bougie"] = {
311899,
1266697,
},
["Kill Credit: Gorm Matriarch Final Found"] = {
311900,
},
["Faveur de Gunn"] = {
311901,
},
["Sautoir mortel en læstrite"] = {
311902,
},
["Sautoir rapide en læstrite"] = {
311903,
},
["Sautoir magistral en læstrite"] = {
311904,
},
["Sautoir polyvalent en læstrite"] = {
311905,
},
["Collier mortel en vicevyr"] = {
311906,
},
["Collier rapide en oxxéine"] = {
311907,
},
["Collier magistral en phædrum"] = {
311908,
},
["Collier polyvalent en solénium"] = {
311909,
},
["Définir pansement 2"] = {
311910,
},
["Définir pansement 3"] = {
311911,
},
["Disparition de toutes les âmes"] = {
311913,
},
["Écoute"] = {
311915,
374669,
374953,
375008,
},
["Fly to Mistmantle (DNT)"] = {
311917,
311918,
},
["Applaudissements !"] = {
311927,
},
["Prospection de masse de læstrite"] = {
311948,
},
["Prospection de masse de solénium"] = {
311949,
},
["Prospection de masse d’oxxéine"] = {
311950,
},
["Prospection de masse de phædrum"] = {
311951,
},
["Prospection de masse de vicevyr"] = {
311952,
},
["Prospection de masse d’éléthium"] = {
311953,
},
["[DNT] Track Gorm Matriarch"] = {
311955,
},
["Fly to Lea Stonepaw (DNT)"] = {
311956,
311958,
},
["[DNT] Tracking Off"] = {
311961,
},
["[DNT] Tracking On"] = {
311962,
},
["Joaillerie d’Ombreterre"] = {
311967,
311969,
},
["Annuler tous les suivis"] = {
311974,
},
["Bound Soul: Kael'thas [DNT]"] = {
311978,
},
["Ancre de santé mentale"] = {
311980,
311983,
311987,
},
["Teleport To Current Target [DNT]"] = {
311982,
400070,
1314439,
1314443,
},
["Learn Zen Pilgrimage (DNT)"] = {
311988,
},
["Ouvrir la vision"] = {
311992,
311996,
},
["Kill Credit: Foreman Magrok confronted"] = {
311994,
},
["Choix de l’extension - Horde"] = {
311997,
343923,
},
["Épine dans la patte"] = {
311999,
312006,
312011,
},
["Ritual Crew [DNT]"] = {
312000,
},
["Summon: The Accuser [DNT]"] = {
312002,
312074,
},
["Summon: Ritualist 1 [DNT]"] = {
312004,
},
["Summon: Ritualist 2 [DNT]"] = {
312005,
},
["Maintain Summon: Soul 3 [DNT]"] = {
312009,
},
["Summon Soul 2 [DNT]"] = {
312012,
},
["Summon Soul 3 [DNT]"] = {
312013,
},
["[DNT] Trigger Larion"] = {
312016,
},
["Retrait d’épine"] = {
312018,
},
["Maintain Summon: Soul 2 [DNT]"] = {
312020,
},
["Summon Soul 1 [DNT]"] = {
312021,
},
["Summon Soul 4 [DNT]"] = {
312022,
},
["Maintain Summon: Soul 4 [DNT]"] = {
312023,
},
["Crapaud marqué par le Vide"] = {
312029,
},
["Louveteau marqué par le Vide"] = {
312030,
},
["Portail vers l’île Vagabonde"] = {
312037,
},
["Porter une pierre"] = {
312038,
344408,
},
["Loyauté envers Sylvanas"] = {
312041,
},
["Aux côtés de Saurcroc"] = {
312042,
},
["Horde unie"] = {
312043,
},
["Participating in Rituals [DNT]"] = {
312045,
},
["Q04 Complete [DNT]"] = {
312046,
},
["Remettre la pierre"] = {
312047,
},
["Summon: Ritualist 3 [DNT]"] = {
312048,
},
["Millésime de Nomi"] = {
312049,
312055,
},
["Livrer l’énergie"] = {
312052,
},
["Clear Mekka Wake"] = {
312059,
},
["Activation de Genny"] = {
312060,
},
["Déguisement de ritualiste venthyr"] = {
312061,
312062,
312064,
},
["Punition de Fée"] = {
312063,
},
["Venthyr Ritualist Disguise [DNT]"] = {
312065,
},
["Fausse identité"] = {
312066,
},
["Judgment Ritual Crew [DNT]"] = {
312067,
},
["Summon: Soul [DNT]"] = {
312068,
},
["Summon: Inquisitor Traian [DNT]"] = {
312069,
},
["Summon: Judge 1 [DNT]"] = {
312070,
},
["Summon: Judge 2 [DNT]"] = {
312071,
},
["Summon: Judge 3 [DNT]"] = {
312072,
},
["Summon: Judge 4 [DNT]"] = {
312073,
},
["Q05 Complete [DNT]"] = {
312076,
},
["Chaînes de fer"] = {
312080,
},
["Abomination - Visual - Extra - Back Hooks"] = {
312081,
},
["Cargaison d’ossements"] = {
312082,
},
["[DNT] Dismiss Andira"] = {
312092,
},
["Visuels d’entraves d’Azshara"] = {
312094,
},
["Bouchée appétissante"] = {
312099,
312311,
312316,
458068,
},
["Collision d’Azshara"] = {
312100,
312103,
},
["Taxi Nodes (DNT)"] = {
312112,
395968,
},
["Cancel Take City"] = {
312115,
},
["Intercession"] = {
312123,
391054,
428227,
461622,
1270818,
1270841,
},
["La Barrière éternelle"] = {
312129,
312137,
312138,
312139,
312140,
312141,
312143,
312144,
312145,
312146,
312147,
312148,
},
["Téléportation vers le toit de la nécropole"] = {
312132,
},
["Téléportation vers le commandement de la nécropole"] = {
312134,
},
["À l’abandon"] = {
312142,
},
["Tient une pointe d’os"] = {
312150,
},
["Discours entendu"] = {
312151,
},
["Combat Phase Aura Two"] = {
312152,
},
["Transformation interdite"] = {
312154,
},
["Égo brisé"] = {
312155,
315664,
315672,
315675,
319015,
},
["Cosmetic - Possessed Fae State"] = {
312156,
320814,
},
["Ashjra’kamas, voile de détermination"] = {
312157,
312158,
312227,
312231,
312232,
312234,
317428,
},
["Affirmation"] = {
312159,
},
["Invocation d’Ismini"] = {
312161,
313482,
},
["Annuler le bombardier"] = {
312164,
},
["Cancel Aura [DNT]"] = {
312167,
317759,
334038,
335739,
336817,
337941,
343992,
347100,
354515,
368153,
381892,
384635,
392829,
400567,
400828,
406568,
408020,
409543,
412763,
413362,
418470,
421185,
430701,
433994,
446653,
448081,
450159,
453360,
454716,
454858,
463692,
465542,
467126,
467871,
468404,
472577,
1214497,
1215179,
1224272,
1224292,
1224358,
1228191,
1228269,
1228270,
1228271,
1232339,
1235673,
1237161,
1240307,
1240496,
1240548,
1240752,
1241645,
1246741,
1250070,
1288971,
},
["Appareil à E-vapeur"] = {
312169,
},
["Say Goodbye [DNT]"] = {
312170,
},
["Image des salles de l’Origine"] = {
312171,
316265,
},
["Opened Crypt For Quest [DNT]"] = {
312172,
},
["Cryptes de l’Expiation"] = {
312173,
},
["Sombre pouls"] = {
312174,
312183,
},
["[INTERNAL, DNT] Mana Full"] = {
312177,
},
["[INTERNAL, DNT] Mana None"] = {
312179,
},
["Check For Key [DNT]"] = {
312180,
312181,
},
["Twigin - Ping"] = {
312184,
},
["Destroy All Atonement Crypt Keys [DNT]"] = {
312185,
},
["Cœur assombri"] = {
312186,
},
["Branchet - véhicule - deux montent à bord"] = {
312187,
},
["Summon: Crypt Reward Quest [DNT]"] = {
312188,
},
["Impact d’orbe du Vide (cosmétique)"] = {
312191,
},
["Monture : Branchet"] = {
312192,
312195,
312238,
323349,
328070,
334617,
353176,
},
["Rituel de l’intrépide"] = {
312193,
},
["[DNT] Flyover/Crowd Client Scene"] = {
312197,
},
["Entrave d’indignité"] = {
312202,
312940,
},
["Bourbier d’Il’gynoth"] = {
312203,
312204,
},
["Wrathion Defeated Teleport"] = {
312206,
312245,
312259,
},
["Peur aléatoire"] = {
312207,
},
["Tyrolienne d’anima"] = {
312208,
312219,
312247,
312254,
312255,
312256,
325926,
325931,
327505,
327506,
334231,
334241,
334244,
334250,
334313,
334317,
334351,
334354,
334357,
334358,
334362,
334363,
334405,
334420,
334421,
334422,
334423,
335018,
335022,
344448,
344461,
344463,
344493,
346169,
},
["Appel de N’Zoth"] = {
312210,
},
["Le nez pour les ennuis"] = {
312215,
},
["[DNT] Fade In"] = {
312217,
319584,
1281759,
},
["Témoin"] = {
312218,
313036,
313037,
},
["Guard Defeated Credit"] = {
312221,
},
["[DNT] Leave Area Trigger"] = {
312223,
},
["Serviteurs déchus : Therum Forge-Profonde"] = {
312226,
},
["Serviteurs déchus : maître d’esclaves Ul’rok"] = {
312228,
},
["Serviteurs déchus : suzerain Shaw"] = {
312229,
},
["Serviteurs déchus : magistère Umbric"] = {
312230,
},
["Send Event: Build Temel [DNT]"] = {
312235,
},
["Invocation d’asticots"] = {
312236,
312240,
313134,
},
["Complete: Cast Other Spells [DNT]"] = {
312239,
},
["Branchet"] = {
312241,
323350,
334619,
353178,
},
["La brume"] = {
312242,
},
["Gangue d’ambre"] = {
312243,
},
["Hibernation d’ambre"] = {
312248,
312249,
},
["Inside Carapace (P2-P3 Right Side)"] = {
312250,
},
["Inside Carapace (P2-P3 Left Side)"] = {
312251,
},
["Fouiller le cadavre"] = {
312269,
},
["Activation du miroir"] = {
312270,
},
["Kill Credit - Necropolis Activated"] = {
312309,
},
["Inside Carapace (P2-P3 Center)"] = {
312312,
},
["Passive Zone Aura"] = {
312313,
},
["Control Location - Reset 1"] = {
312314,
},
["Invocation de familier : Grenich"] = {
312317,
},
["Créature d’ombre"] = {
312318,
},
["Invocation de familier : Grond"] = {
312319,
},
["Entaille de petit"] = {
312320,
},
["Dîme spoliatrice"] = {
312321,
312379,
312397,
312420,
312956,
314462,
},
["Coalescence d’anima"] = {
312324,
312608,
312609,
312612,
},
["À manger"] = {
312325,
},
["Portail du Vide cible"] = {
312326,
},
["Voracité incontrôlable"] = {
312329,
},
["Téléportation de miroir : maison"] = {
312330,
},
["Folie croissante"] = {
312333,
},
["Chaîne de commandement"] = {
312334,
312335,
},
["South Voidwoken Soak"] = {
312337,
},
["Appât à essence d’ombre"] = {
312340,
312341,
},
["Pendentif de lamentation"] = {
312342,
312343,
},
["Shared: Mirror Visuals [DNT]"] = {
312344,
},
["Téléportation de miroir : tour"] = {
312345,
},
["Cartouche explosive"] = {
312347,
312349,
312350,
},
["Le roi parle"] = {
312348,
},
["Voidwoken Soak Visual Area Trigger"] = {
312351,
},
["Voidwoken Soak Visuals"] = {
312352,
},
["Âme claustrée"] = {
312353,
312357,
},
["Esprit ours"] = {
312355,
},
["À l’agonie"] = {
312356,
1250012,
1253905,
},
["Aspersions d’Éveil au Vide"] = {
312358,
},
["Aspersion d’Éveil au Vide ouest"] = {
312359,
},
["Aspersion d’Éveil au Vide est"] = {
312361,
},
["Trap Visuals [DNT]"] = {
312362,
315506,
},
["Téléportation de miroir : douves"] = {
312366,
},
["Téléportation de miroir : maison (depuis les douves)"] = {
312369,
},
["Bivouac"] = {
312370,
},
["Aura maléfique"] = {
312371,
},
["Invocation de familier : vorace"] = {
312373,
},
["Annuler l’étourdissement"] = {
312375,
},
["Chained (Devourer) [DNT]"] = {
312377,
},
["Enchaînés l’un à l’autre"] = {
312383,
324194,
},
["Ping Escort"] = {
312387,
},
["Création d’assassins"] = {
312389,
312391,
316929,
},
["Âme enchaînée"] = {
312394,
314681,
322675,
341361,
341453,
1265563,
},
["Accroché au plafond"] = {
312395,
},
["[DNT] Ping Summon"] = {
312396,
363312,
415786,
444809,
444814,
1249103,
1249150,
1249275,
1249289,
},
["Voidwoken Soak Missile Effect"] = {
312399,
},
["Battle Pet - Generic - Jump Charge Forward [DNT]"] = {
312405,
},
["Noyau d’anima"] = {
312412,
},
["Cancel Soaked Voidwoken"] = {
312416,
},
["Transporter"] = {
312417,
},
["Hurlement dévoreur d’âme"] = {
312419,
},
["Group Conversation: Ritual 1"] = {
312421,
325566,
},
["Group Conversation: Ritual 2"] = {
312422,
325567,
},
["Fouille de sac"] = {
312425,
},
["Rituels venthyrs"] = {
312427,
},
["Test Blindness"] = {
312429,
},
["[DNT] Fog FX"] = {
312432,
},
["Cancel: Venthyr Ritualist Disguise [DNT]"] = {
312433,
},
["Téléportation de miroir : cryptes de la cathédrale (vers les cryptes)"] = {
312435,
},
["Invocation de Kota"] = {
312437,
312439,
},
["Regard de l'inquisitrice"] = {
312438,
},
["Invocation de Sha’lor"] = {
312440,
312441,
},
["[DNT] Override Anims"] = {
312442,
},
["[DNT] Yellow Aura"] = {
312445,
},
["[DNT] Friendly Shader + Threat Increase"] = {
312449,
359209,
},
["[DNT] Hostile Shader"] = {
312450,
},
["Annuler Avalés tout crus"] = {
312452,
312453,
},
["Transformation maléfique"] = {
312455,
},
["Arme vicieuse"] = {
312457,
},
["Réappropriation"] = {
312459,
360115,
360965,
361580,
362052,
364966,
365970,
365973,
365974,
368684,
368691,
368692,
},
["Accroché au buisson"] = {
312460,
},
["[DNT] Praetor Transform"] = {
312462,
},
["Escape (DNT)"] = {
312463,
325531,
},
["Pierre - palier 2"] = {
312465,
},
["Cosmetic Zap Test"] = {
312471,
},
["Tentacule oculaire"] = {
312474,
},
["Sang de Ny’alotha"] = {
312485,
},
["Cauchemar récurrent"] = {
312486,
},
["[DNT] Goliath Transform"] = {
312487,
},
["Dans son propre rôle"] = {
312489,
},
["Cloque brûlante"] = {
312490,
312541,
312698,
313959,
},
["Contempler"] = {
312493,
359624,
},
["[DNT] Mirror Image Spawn + Shader"] = {
312495,
},
["[DNT] Piing Tol'Vir"] = {
312501,
},
["Férul capturé"] = {
312503,
},
["Invocation d’un acarus vorace"] = {
312505,
},
["Conversation Music [DNT]"] = {
312506,
},
["Fuite de Férul"] = {
312507,
},
["[DNT] Pheromone Trail Engaged"] = {
312509,
},
["[DNT] Covered in Pheromones"] = {
312510,
},
["Attaque sonique"] = {
312511,
312512,
312513,
},
["Application de phéromones"] = {
312514,
312579,
312581,
312663,
312664,
312665,
312667,
312668,
312669,
384066,
434225,
434232,
441431,
441850,
441852,
441853,
441857,
441955,
444978,
444980,
445014,
445199,
},
["Venin imprégné d’ambre"] = {
312516,
312517,
},
["N’Zoth"] = {
312521,
316763,
},
["Ping - Nit"] = {
312525,
},
["Attaque du Vide linéaire"] = {
312527,
},
["Chair imprégnée"] = {
312532,
312598,
},
["Gravures runiques"] = {
312533,
312536,
},
["Anima affamé"] = {
312535,
312538,
312539,
},
["[DNT] Void Channel Omni"] = {
312540,
},
["[DNT] Void Channel Directed"] = {
312543,
},
["Essence symbiotique"] = {
312547,
312610,
},
["Sacoche de la chasse"] = {
312549,
312604,
312606,
313068,
313069,
348041,
348042,
357815,
357816,
359122,
},
["Griffes surnaturelles"] = {
312552,
312601,
313012,
},
["Cérémonie blasphématoire"] = {
312560,
312619,
},
["Venin concentré"] = {
312568,
312584,
312587,
},
["Écailles d’anima"] = {
312586,
},
["Main mordue"] = {
312590,
},
["Bon chien"] = {
312592,
},
["Poussières dans le vent de Hurlevent"] = {
312593,
},
["Maîtrise des visions"] = {
312594,
},
["Dissipation de l’illusion"] = {
312596,
312616,
312701,
312716,
315737,
321213,
321435,
351205,
1254707,
},
["Changer l’étape du scénario"] = {
312599,
},
["Ambience (DNT)"] = {
312605,
},
["Invocation d’un orbe"] = {
312611,
312613,
313025,
1217016,
},
["Énergies du Vide"] = {
312614,
1245067,
},
["Orbe du Vide invoqué"] = {
312615,
},
["Annuler toutes les charges de phéromones"] = {
312618,
},
["Dans la salle des Bêtes"] = {
312623,
},
["Flaque de bourbe"] = {
312627,
312634,
312635,
312636,
},
["Porter un automate"] = {
312639,
},
["Début de l’acte 1, Xavius"] = {
312641,
},
["Savourer la violence"] = {
312643,
312647,
},
["Essaim vorace"] = {
312645,
427028,
443507,
443509,
444301,
1234826,
1234827,
1234833,
1250079,
},
["Début de l’acte 2, Gul’dan"] = {
312651,
},
["[DNT] Ping Slime"] = {
312652,
},
["[DNT] Standing Army"] = {
312656,
},
["[DNT] Emberward Lightbeam"] = {
312659,
},
["Broie-âme"] = {
312666,
},
["Victuailles stygiennes"] = {
312670,
312671,
312672,
},
["Début de l’acte 3, Kil’jaeden"] = {
312675,
},
["Blizzard hurlant"] = {
312676,
354198,
354206,
354208,
354212,
354529,
359397,
362494,
362495,
362499,
362893,
362898,
},
["Trait horrifiant"] = {
312680,
},
["En voyage (obsolète, ne pas utiliser)"] = {
312689,
},
["Fontes"] = {
312692,
},
["Bénédiction de N’Zoth"] = {
312693,
},
["Anima protecteur"] = {
312695,
312709,
},
["Annulation d’invocation de loup fantôme"] = {
312704,
},
["Annulation d’invocation de faune"] = {
312705,
313384,
313385,
},
["Dissiper le visuel d’illusion"] = {
312708,
},
["Appel d’essaim volant"] = {
312710,
},
["Appel d’essaim volant - Groupe 2"] = {
312711,
},
["[DNT] Ping Captive"] = {
312713,
1223335,
},
["Cosmetic - Wear Blindfold"] = {
312719,
},
["Réverbérations psychiques"] = {
312721,
312741,
},
["Réplique de la connaissance"] = {
312725,
312764,
312768,
312770,
313046,
313921,
313922,
},
["[DNT] Generic Life Burden Shader"] = {
312726,
},
["[DNT] Create Conversation: Speak to Fotima"] = {
312728,
},
["Discharge (DNT)"] = {
312731,
},
["Le Vide informe"] = {
312734,
312793,
312794,
312795,
312796,
},
["Début de l’acte 4, Argus"] = {
312736,
},
["Invitation du Maître"] = {
312740,
},
["Forge Letter [DNT]"] = {
312746,
},
["Appel du Cauchemar"] = {
312747,
},
["Anima résiduel"] = {
312748,
325184,
325186,
341130,
341136,
341183,
341230,
341249,
341285,
344136,
344137,
344138,
},
["Attraction du Cauchemar"] = {
312750,
},
["Couvée de Ha Li"] = {
312751,
},
["Gargon Brise-Espoir"] = {
312753,
},
["Gargon de bataille Vrednic"] = {
312754,
},
["PH Phalynx"] = {
312756,
},
["PH Epic Phalynx"] = {
312758,
},
["Cerf runique lumerêve"] = {
312759,
},
["[DNT] Kill Credit: Assist Helene"] = {
312760,
},
["Cerf runique lumerêve enchanté"] = {
312761,
},
["Chasseur d’âmes antrelige"] = {
312762,
},
["Durécaille sombre-terrier"] = {
312763,
},
["Danse-Soleil"] = {
312765,
},
["Sabot-sinistre rapide"] = {
312767,
},
["Présence symbiotique"] = {
312771,
312773,
312774,
312775,
312915,
313917,
313918,
313919,
313920,
319943,
},
["Rôdeur doré"] = {
312772,
342334,
},
["Animacarus cliquetant"] = {
312776,
},
["Aile de l’effroi à pointe d’argent"] = {
312777,
},
["Hystérie collective"] = {
312778,
},
["[DNT] Ring Bell Large"] = {
312780,
},
["Convergence"] = {
312782,
312784,
319779,
},
["Cosmetic - Levitate Books - Breakable (Venthyr)"] = {
312786,
},
["Porter le plateau"] = {
312791,
},
["Lancer de vase"] = {
312792,
312819,
312821,
312850,
},
["[DNT] Ring Bell Medium"] = {
312797,
},
["[DNT] Ring Bell Small"] = {
312798,
},
["[DNT] Despawn Clones"] = {
312800,
403354,
418822,
},
["[DNT] Maw Teleport"] = {
312801,
312802,
},
["Tirer le projectile !"] = {
312803,
},
["Rompre le lien avec Tirna Vaal"] = {
312812,
},
["Noble sacrifice"] = {
312813,
},
["Coupure de papier"] = {
312816,
},
["Courrier aérien"] = {
312817,
},
["[DNT] Eject"] = {
312823,
312825,
343542,
},
["[DNT] Mograine Ping"] = {
312829,
},
["[DNT] Chuain Ping"] = {
312834,
},
["Butin filtré"] = {
312835,
312837,
312838,
},
["Souvenirs anamnestiques"] = {
312840,
312841,
312847,
312851,
312852,
312853,
},
["[DNT] Life Burden Channel"] = {
312846,
},
["Cosmetic - UseStanding Breakable (Anima)"] = {
312848,
},
["Secousses concentriques"] = {
312854,
312856,
312857,
312858,
312860,
},
["Fouille la boîte aux lettres"] = {
312859,
312881,
},
["[DNT] Generic Life Burden Shader (Large Creatures)"] = {
312861,
},
["Dunmira dépérit"] = {
312864,
312865,
},
["Flammes cataclysmiques"] = {
312866,
312873,
313789,
},
["Flammes d’insanité"] = {
312867,
313793,
319353,
},
["Invocation périodique de bourdons"] = {
312868,
},
["Invocation de bourdons"] = {
312869,
1285810,
},
["[DNT] Out of Combat"] = {
312870,
},
["[DNT] In Combat"] = {
312871,
312938,
},
["Vase bouillonnante"] = {
312874,
},
["Kill Credit: Portal Summons"] = {
312876,
},
["Dissiper les effets"] = {
312877,
},
["Bubbling Sludge - Ping"] = {
312878,
},
["Maintien d’invocation : transport"] = {
312880,
},
["Invocation : transport"] = {
312882,
},
["Auriculaire passe-partout"] = {
312890,
},
["Trigger Self and Plagueborn Slime"] = {
312892,
},
["[DNT] Observer Base"] = {
312894,
},
["Savoir-faire"] = {
312896,
},
["Augure instable"] = {
312897,
312901,
312902,
},
["[DNT] Abandon Spell"] = {
312898,
319586,
},
["[DNT] Void Channel Epic"] = {
312903,
},
["[DNT] Send Event: Stop 01"] = {
312904,
},
["[DNT] Send Event: Stop 02"] = {
312905,
},
["[DNT] Send Event: Stop 03"] = {
312906,
},
["Chantier en cours"] = {
312907,
},
["Arrêt d’urgence"] = {
312916,
313010,
362515,
362516,
396112,
396114,
},
["Escorte de régisseur"] = {
312918,
},
["Conversation - Alleria et Arator - le personnage-joueur entre dans la cathédrale"] = {
312921,
},
["Analyse de combat"] = {
312923,
313424,
},
["Halo Organique à Leurre Optique"] = {
312924,
313514,
313531,
313535,
317121,
317730,
351978,
351985,
},
["Fake Xavius Credit [DNT]"] = {
312925,
},
["Que l’acte 1 commence !"] = {
312929,
},
["Act 1 ongoing [DNT]"] = {
312935,
},
["Cancel Xavius Exclusion Aura [DNT]"] = {
312937,
},
["Apparition de tentacule"] = {
312939,
},
["Act 2 ongoing [DNT]"] = {
312943,
},
["Vehicle Aura [DNT]"] = {
312944,
},
["Acte 2, c’est parti !"] = {
312945,
},
["Âmes sœurs"] = {
312946,
326434,
326967,
327097,
},
["Fake Gul'dan Credit [DNT]"] = {
312948,
},
["Cancel Gul'dan Exclusion Aura [DNT]"] = {
312949,
},
["Faveur des transcendés"] = {
312953,
325013,
},
["Réprimande retentissante"] = {
312954,
323547,
323558,
323559,
323560,
354835,
354838,
375912,
375913,
375914,
375915,
375916,
385616,
394136,
394138,
394140,
440333,
470669,
470671,
470672,
},
["Révélation des égarés"] = {
312958,
},
["Act 3 ongoing [DNT]"] = {
312959,
},
["Acte 3, c’est parti !"] = {
312960,
},
["Cancel Kil'jaeden Exclusion Aura [DNT]"] = {
312961,
},
["Fake Kil'jaeden Credit [DNT]"] = {
312962,
},
["Un cadeau"] = {
312963,
},
["Gelée absorbante"] = {
312967,
312968,
312971,
},
["Acte 4, c’est parti !"] = {
312969,
},
["Act 4 ongoing [DNT]"] = {
312970,
},
["Cancel Argus Exclusion Aura [DNT]"] = {
312972,
},
["Puissance du soleil"] = {
312973,
},
["Fake Argus Credit [DNT]"] = {
312974,
},
["Âme éteinte"] = {
312975,
},
["Mon île"] = {
312976,
},
["Saluer le public"] = {
312977,
},
["Âme libérée"] = {
312980,
323862,
326285,
326289,
326290,
326291,
},
["Saluer le public !"] = {
312981,
},
["Summon: Mite [DNT]"] = {
312982,
},
["Chariot de prisonniers"] = {
312984,
},
["Collier de crocs"] = {
312985,
312986,
},
["Appui de l’Œil de l’esprit"] = {
312989,
},
["Transporter les tomes interdits"] = {
312993,
},
["[DNT] Add Covenant Ability"] = {
312994,
},
["Interact Forbidden Books [DNT]"] = {
312995,
},
["Renforcé par le Cauchemar"] = {
312996,
},
["Poser les tomes interdits"] = {
312997,
},
["Cauchemar instable"] = {
313002,
313003,
313077,
313109,
313133,
316035,
},
["Ping Self - At Library [DNT]"] = {
313005,
},
["[DNT] Grant Covenant Ability"] = {
313006,
},
["Chrysalide ouverte placée"] = {
313013,
},
["Bec embrasé"] = {
313014,
},
["Récemment arrêté"] = {
313015,
},
["Orbe solaire invoqué"] = {
313018,
},
["Invocation d’un orbe solaire"] = {
313023,
313028,
},
["Tout de crocs"] = {
313026,
},
["Crachat d’anima"] = {
313031,
318181,
},
["Disparition du portail du Vide"] = {
313034,
412726,
},
["Observation faite"] = {
313043,
},
["[DNT] Ritual"] = {
313044,
313969,
382269,
},
["Invocation d’Éricalès"] = {
313047,
313313,
347735,
},
["Maintien de l’invocation d’Éricalès"] = {
313048,
},
["Brazier Anima Visual [DNT]"] = {
313049,
},
["Frappe-monde"] = {
313050,
313051,
},
["Collecter"] = {
313052,
332129,
368334,
457914,
457919,
1226375,
1226430,
1226433,
1226434,
1226435,
1226438,
1226481,
1226490,
1226495,
1243407,
1243414,
1243436,
1243440,
1243469,
1243565,
1243810,
1243812,
1243913,
1243992,
1244003,
1244027,
1244041,
1244047,
1244052,
1244060,
1244063,
1244072,
1244086,
1245660,
1245766,
1245781,
1245785,
1245973,
1245977,
1246000,
1246007,
1246012,
1246014,
1246043,
1246045,
1246046,
1246049,
1246050,
1246051,
1246052,
1246054,
1246055,
1248480,
1248482,
1248484,
1248485,
1248486,
1250115,
1250116,
1250117,
1250118,
1250124,
1257321,
1258748,
1258766,
1258846,
1258936,
1260761,
},
["Bénédiction de Fée"] = {
313053,
},
["Emplacement du camp"] = {
313055,
},
["Ailes de Fée"] = {
313056,
331311,
331325,
},
["Aura - Interruption sol/nage"] = {
313057,
},
["Appât d’anima"] = {
313058,
},
["Anima Lure: Set World State [DNT]"] = {
313059,
},
["Porter un vestige de lumière"] = {
313064,
},
["Empalement lumineux"] = {
313065,
},
["Elya parle"] = {
313070,
},
["Idée parle"] = {
313071,
},
["Pégi parle"] = {
313072,
},
["Quimby parle"] = {
313073,
},
["Fluoresce parle"] = {
313074,
},
["Stuard parle"] = {
313075,
},
["Invocation du roi perce-moelle"] = {
313076,
},
["Maintien de la nacelle"] = {
313078,
},
["Nacelle - point de départ"] = {
313080,
},
["Vindicte du soleil"] = {
313081,
},
["Explosion solaire"] = {
313082,
},
["Zone Yell [DNT]"] = {
313083,
},
["Attaque de nuée"] = {
313084,
313086,
},
["Tourment en bouteille"] = {
313087,
},
["Agonie déchaînée"] = {
313088,
},
["Explosion d’agonie"] = {
313089,
},
["Porter la pique"] = {
313098,
},
["[DNT] Periodic Ping Self"] = {
313099,
313100,
},
["Fiole de soin"] = {
313110,
317821,
},
["Colis"] = {
313111,
},
["Porter une pile de fruits minuscules sur un plateau d’aspirant"] = {
313115,
328847,
},
["[DNT] Carry Crate Dynamic"] = {
313120,
},
["Combattre le masque"] = {
313122,
},
["Porter une cuve d’anima"] = {
313123,
323986,
},
["Drapeaux de contrôle"] = {
313126,
},
["Abomination - Visual - Extra - Maps"] = {
313127,
},
["Décérébré"] = {
313129,
313935,
},
["Apparition du marteau"] = {
313138,
},
["Forgeflamme"] = {
313140,
313141,
313146,
},
["Frappe cacophonique"] = {
313143,
313144,
313145,
},
["\"Always Room for Improvement\" - On Arrival Conversation"] = {
313147,
},
["Griffe d’obsidienne"] = {
313148,
313162,
313194,
318476,
},
["Rayons guérisseurs"] = {
313151,
313152,
313153,
313154,
},
["Porte un champignon"] = {
313155,
},
["Conque abyssale scintillante"] = {
313157,
313158,
},
["Coût en énergie de la frappe du tank"] = {
313159,
},
["Porter des pinces sur un plateau d’aspirant"] = {
313163,
},
["Désactivation du mode difficile"] = {
313164,
},
["Course (remplacement de l’animation)"] = {
313165,
},
["Fureur spontanée"] = {
313168,
313171,
313188,
},
["Noyau durci"] = {
313175,
},
["Semer le doute"] = {
313177,
329435,
},
["Conversation: Escort Start [DNT]"] = {
313178,
376645,
},
["[DNT] Skybox"] = {
313179,
328755,
},
["Conversation: Animate Warg [DNT]"] = {
313180,
},
["\"Eyes Are On You\" Accept Conversation"] = {
313181,
},
["Conversation: View Asylum [DNT]"] = {
313183,
},
["Conversation: Enter Camp [DNT]"] = {
313185,
},
["En phase d’embuscade"] = {
313192,
313214,
},
["Synapses résilientes"] = {
313195,
318193,
},
["Annuler toutes les auras d’embuscade de l’Antre"] = {
313196,
},
["Orbe d’exanimus"] = {
313197,
313202,
313205,
},
["Déchaînement hystérique"] = {
313199,
},
["Illusion immatérielle"] = {
313208,
},
["Images déferlantes"] = {
313210,
313215,
},
["Masochiste"] = {
313211,
313212,
},
["Rebelles sur la route"] = {
313218,
},
["Rebelles sur la route - quête acceptée"] = {
313219,
},
["[DNT] Clear Buff Bot Buffs"] = {
313221,
},
["Group Warning: Theotar Disappears [DNT]"] = {
313223,
},
["Blessure putréfiée"] = {
313227,
},
["Lancer la clé à molette"] = {
313230,
313245,
313248,
313249,
},
["Éteindre le feu"] = {
313232,
313464,
},
["Force Target's Party to Cast Spell Points 0 [DNT]"] = {
313234,
344778,
},
["Cloak Rank [DNT]"] = {
313236,
313237,
313238,
1216620,
1216622,
},
["Images d’absolution"] = {
313239,
},
["Dernière étreinte"] = {
313246,
313272,
},
["Sombre imagination"] = {
313247,
315971,
315975,
315976,
315979,
},
["Folie rampante"] = {
313250,
313253,
314413,
314414,
},
["Ride to Covenant Hall [DNT]"] = {
313256,
},
["Installation de coffre"] = {
313257,
},
["Toucher de la tombe"] = {
313259,
},
["Dynamisation de terreur"] = {
313262,
},
["Cauchemar labyrinthique"] = {
313263,
313266,
313268,
},
["Quilboar Sleep (DNT)"] = {
313265,
},
["Passé douloureux"] = {
313277,
313278,
},
["Vide projeté"] = {
313281,
313282,
},
["Charge placée"] = {
313289,
329601,
329602,
},
["Pont brûlé"] = {
313292,
313294,
313303,
},
["Invocation de Christy"] = {
313295,
313357,
},
["Flammes de l’Antre"] = {
313296,
},
["Invocation de sapeur"] = {
313297,
313302,
},
["Invocation de Mévix"] = {
313298,
313304,
},
["Bombardement kyrian"] = {
313299,
323021,
323493,
323494,
323518,
323519,
334908,
334910,
353231,
},
["Chose de l’Au-delà"] = {
313301,
313321,
313333,
373277,
},
["Porter une bombe de peste"] = {
313308,
},
["Coup de poing perfide"] = {
313311,
},
["Décharge de sapeur A"] = {
313314,
},
["Répulsion de barrière"] = {
313318,
},
["\"Eyes Are On You\" - On Arrival Conversation"] = {
313323,
},
["Freed Expedition Member (DNT)"] = {
313324,
325524,
},
["Héritage mental"] = {
313326,
},
["Chose de l’Au-delà - invisibilité"] = {
313327,
},
["Javelot d’anima"] = {
313329,
313338,
352116,
352117,
},
["Grâce du prince noir"] = {
313330,
},
["Enseignements du Bastion"] = {
313335,
326532,
340757,
340835,
341085,
341168,
},
["Frappe de l’Au-delà"] = {
313336,
},
["Projectile gobelin"] = {
313337,
313339,
313342,
313355,
},
["Porter une stèle du vice"] = {
313341,
313351,
314185,
340629,
},
["Porter une stèle du vice 02"] = {
313346,
},
["Technique de congrégation"] = {
313347,
},
["Traqueur de parchemin"] = {
313350,
},
["Décharge de sapeur C"] = {
313354,
},
["Trigger Remove Synch"] = {
313356,
},
["Décharge de sapeur B"] = {
313358,
},
["Synchronisation"] = {
313360,
452108,
1226993,
1226996,
1227037,
},
["Détérioration mentale"] = {
313362,
313364,
313391,
313610,
313611,
375994,
},
["FX Test Beam"] = {
313366,
},
["Décharge de sapeur FIN"] = {
313371,
},
["Test de chaleur X-trême"] = {
313372,
313393,
313394,
},
["Old Wounds (DNT)"] = {
313373,
},
["Flower Path [DNT]"] = {
313374,
},
["Casser des débris"] = {
313375,
},
["Prêter serment"] = {
313376,
313378,
335923,
},
["Confrontation de la vérité"] = {
313377,
313379,
},
["Parchemin indicible - aura d’apparition"] = {
313390,
},
["Vita abandonné"] = {
313395,
315972,
},
["Test X-plosif"] = {
313396,
313401,
},
["Breuvage purificateur"] = {
313397,
},
["Vide abandonné"] = {
313398,
315974,
},
["Cauchemar abandonné"] = {
313399,
},
["Prime du duelliste corrompu"] = {
313412,
},
["Réacteur ICI"] = {
313422,
},
["Éclair d’exanimus"] = {
313423,
},
["Ping Primrose"] = {
313426,
313546,
313547,
313548,
313772,
},
["Aura d’enveloppe de Confrontation de la vérité - Vérité éludée"] = {
313427,
},
["Masque de sans-visage"] = {
313428,
},
["Vérité éludée"] = {
313429,
313431,
},
["Kill Credit: Talk to Theotar If Have Guardian [DNT]"] = {
313432,
},
["Force Demon Creator's Party to Cast Conversation [DNT]"] = {
313434,
328616,
348418,
348420,
348422,
},
["Échappement d’anima"] = {
313439,
335158,
335159,
335160,
335161,
344421,
344422,
},
["Bouclier invincible"] = {
313440,
315090,
335574,
},
["Invocation de corrupteur clivable"] = {
313442,
},
["Réalité"] = {
313443,
},
["Summon Acidic Aqir Cosmetics"] = {
313444,
},
["Incursion à Ny’alotha"] = {
313445,
},
["Setting Stage [DNT]"] = {
313447,
},
["Vérité constatée"] = {
313448,
},
["Le poids du monde"] = {
313449,
},
["Bombe spéciale sans mèche"] = {
313450,
313451,
},
["Synchronisation en cours"] = {
313452,
},
["Choix de la congrégation : Kyrians"] = {
313455,
},
["Préparer la scène"] = {
313457,
},
["Dans le rôle de Sargeras"] = {
313458,
},
["Carrying Huge Sword [DNT]"] = {
313459,
},
["Bombe sans mèche"] = {
313462,
},
["Drone à mines gobelin"] = {
313467,
},
["Masques de sans-visage"] = {
313471,
},
["BUG - MaintainAura on Debuff - B"] = {
313472,
},
["BUG - MaintainAura on Debuff - A"] = {
313473,
},
["Immunité à la gelée blanche"] = {
313475,
317426,
},
["Matraque gobeline"] = {
313476,
},
["Cancel: Sargeras Costume [ DNT]"] = {
313479,
},
["Carillon"] = {
313480,
},
["[DNT] Parachute Delay"] = {
313481,
400498,
},
["[DNT] Generic - Dark Kyrian Beam Channel on Stalkers"] = {
313485,
},
["Pierre de l’Antre calibrée utilisée"] = {
313486,
},
["Void Hivemind Cosmetics"] = {
313488,
},
["[DNT] Unlock Assaults"] = {
313489,
313490,
},
["Poison Hivemind Cosmetics"] = {
313491,
},
["Coup de tank (mythique)"] = {
313493,
},
["Accepter les sorts"] = {
313494,
},
["Ride Gryphon (DNT)"] = {
313495,
313496,
327263,
},
["ÉcraAaser !"] = {
313497,
},
["Incertitude grandissante"] = {
313498,
313499,
},
["Champ électrifié"] = {
313500,
},
["[DNT] Stoneshaper Ritual"] = {
313501,
},
["Whisper Test (DNT)"] = {
313502,
},
["Carillon de célérité"] = {
313506,
},
["Orbe chargé"] = {
313507,
313508,
313509,
384651,
},
["Pre-Finale Conversation"] = {
313511,
},
["Chaînes de regret"] = {
313512,
},
["[DNT] Break"] = {
313513,
315689,
},
["Chaînes de solitude"] = {
313518,
},
["Saut d’anima"] = {
313524,
313539,
},
["Tir guidé"] = {
313526,
313527,
313528,
317173,
317176,
317387,
},
["Hypnotique"] = {
313532,
313534,
313542,
},
["Poignarder le monde"] = {
313536,
313538,
},
["Arcane Burst (DNT)"] = {
313541,
},
["Cancel: Huge Sword [ DNT]"] = {
313543,
345711,
},
["Terminer le sort"] = {
313545,
316667,
},
["Rune de Vantus : Ra Den le Spolié"] = {
313549,
313550,
},
["Rune de Vantus : Il’gynoth, la corruption ressuscitée"] = {
313551,
},
["Rune de Vantus : Il’gynoth, la Corruption ressuscitée"] = {
313552,
},
["Rune de Vantus : Carapace de N’Zoth"] = {
313553,
313554,
},
["Rune de Vantus : N’Zoth le Corrupteur"] = {
313555,
313556,
},
["Dans le rôle de Nathanos"] = {
313557,
},
["Teldrassil brûle"] = {
313558,
313559,
},
["Ara’lon en mouvement"] = {
313560,
},
["Annuler Ara’lon en mouvement"] = {
313561,
313563,
},
["Selle d’effroi"] = {
313565,
},
["Noyau de haine"] = {
313566,
313582,
},
["Vue perçante de Corraph"] = {
313567,
313570,
},
["Vol de dragon - couverture"] = {
313568,
},
["Vol de dragon"] = {
313571,
},
["Chaussures des âmes souples"] = {
313572,
313573,
},
["Utilité de la pierre de l’Antre découverte (avertissement raid)"] = {
313574,
},
["Lancer « Pierre de l’Antre qui roule »"] = {
313575,
},
["Bombe d’anima déclenchée à la mort"] = {
313576,
313578,
},
["Sortie du roi perce-moelle"] = {
313577,
313617,
},
["Endurance élyséenne"] = {
313579,
314226,
},
["Zèle de l’aspirant"] = {
313580,
314222,
},
["Vent arrière éphémère"] = {
313581,
},
["Transformation en Ogre"] = {
313583,
},
["Event Trigger"] = {
313584,
313585,
313586,
},
["Déchargement de boucliers"] = {
313587,
},
["Apparition de manifestation"] = {
313588,
313589,
},
["Cancel: Nathanos Costume [ DNT]"] = {
313590,
},
["Équestre pédestre"] = {
313591,
},
["Alimenté par Azeroth(R)"] = {
313595,
},
["Piégé par la nécromancie"] = {
313597,
},
["Ogre Transformation (DNT)"] = {
313598,
},
["Quête proposée"] = {
313602,
},
["Plongé dans un livre"] = {
313603,
},
["Quitter Ny’alotha"] = {
313613,
},
["Explosion régénératrice"] = {
313615,
},
["Invocation d’épervier"] = {
313620,
},
["[DNT] Spire State VFX"] = {
313624,
},
["Nécro rituel"] = {
313626,
},
["Psyché déchiquetée - aura"] = {
313627,
},
["Salve de traits d’ambre"] = {
313632,
313936,
314321,
},
["Fontaine d’ambre"] = {
313634,
313637,
313638,
},
["[DNT] Revendreth Anima Beam"] = {
313635,
328512,
},
["Déchiqueteur de psyché"] = {
313640,
313663,
},
["Enveloppe charnelle leste choisie"] = {
313644,
},
["Squelette endurant choisi"] = {
313645,
},
["Peau spéciale choisie"] = {
313646,
},
["Se focaliser sur Ismini"] = {
313647,
},
["Nova de distraction mentale"] = {
313652,
},
["[DNT] Summon Brutal LT"] = {
313653,
},
["Peau indomptable choisie"] = {
313654,
},
["Peau sublime choisie"] = {
313655,
},
["Forme régénératrice choisie"] = {
313656,
},
["Absorber l’azérite"] = {
313657,
},
["Chair transcendée choisie"] = {
313658,
},
["Dévoreur d’âmes"] = {
313659,
313661,
},
["Garrick Ping (DNT)"] = {
313664,
},
["Tir de shrapnel"] = {
313665,
313666,
474310,
},
["[DNT] Dark Gateway"] = {
313668,
},
["Esprit du vent"] = {
313670,
},
["[DNT] Dissolve In"] = {
313677,
1227552,
},
["Cancel: Horse Head Costume [ DNT]"] = {
313678,
},
["Équidé sublime"] = {
313679,
},
["Alaria Injured (DNT)"] = {
313682,
},
["[DNT] Stop Ping"] = {
313683,
},
["Invocation d’éclat d’ambre"] = {
313685,
},
["[DNT] Resume Ping"] = {
313686,
},
["[DNT] Summon: Watcher Emil"] = {
313687,
313758,
},
["Écho entropique"] = {
313688,
313689,
313692,
},
["[DNT] Despawn Units"] = {
313690,
319786,
358893,
},
["Paume de vacuité - appendice"] = {
313691,
},
["Âme endurcie choisie"] = {
313693,
},
["Âme ambitieuse choisie"] = {
313694,
},
["Sélectionner l’abomination assemblée"] = {
313695,
},
["Énergie entropique"] = {
313696,
},
["Pilier de grès"] = {
313699,
},
["Frappe de grès"] = {
313702,
},
["Âme étrange choisie"] = {
313705,
},
["Kill Monitor"] = {
313706,
},
["Stage Hand Magic [DNT]"] = {
313709,
},
["Quitter Tourment"] = {
313711,
324063,
329266,
330346,
340120,
340121,
342838,
344451,
344452,
344453,
344454,
344455,
344456,
344457,
344497,
344644,
348349,
359600,
},
["Dispersion de poudre d’alinth"] = {
313712,
},
["Combat contre « Anduin »"] = {
313713,
},
["Summon: Anduin [ DNT]"] = {
313714,
},
["Un noble destrier"] = {
313715,
},
["Aucune mine"] = {
313717,
},
["Armure tactique X-52 : surcharge"] = {
313719,
},
["Appel d’une terreur cauchemardesque"] = {
313721,
},
["Ombres tournoyantes"] = {
313723,
},
["Summon Sinstone [DNT]"] = {
313724,
},
["Barre d’énergie de Conscience collective"] = {
313726,
},
["One Time Alliance Faction Swap Cleanup"] = {
313727,
},
["Gestion d’énergie de Conscience collective"] = {
313732,
},
["Abomination - Visual"] = {
313735,
},
["Dévastation abyssale"] = {
313737,
313738,
313739,
313740,
313741,
313742,
313743,
},
["[DNT] Dummy"] = {
313745,
398407,
413932,
463475,
464205,
464522,
464574,
464576,
464577,
464910,
474677,
1222217,
1223547,
1223548,
1223580,
1233919,
1241049,
1242839,
1245847,
1256678,
1256799,
1264031,
},
["Destruction abyssale"] = {
313748,
},
["Rempart des héros"] = {
313749,
},
["Lancer de grès"] = {
313752,
313754,
},
["Lancer de régisseurs"] = {
313757,
313769,
},
["Event - Player Starts Over"] = {
313761,
313780,
},
["Héritage du long-voyant"] = {
313766,
},
["Mekkaclonage"] = {
313767,
},
["Averse de pierres"] = {
313768,
},
["Force du forgeron"] = {
313770,
},
["Saurfang from pre-7.0 Should not be visible phase update"] = {
313771,
},
["Échange"] = {
313774,
1255971,
1264545,
1266608,
},
["Clear Skies (DNT)"] = {
313775,
},
["[DNT] Credit - Rare Kill"] = {
313776,
313785,
},
["[DNT] Credit - Elite Kill"] = {
313777,
},
["Poings d’aliénation"] = {
313784,
313786,
313794,
},
["Répression"] = {
313790,
339927,
},
["Flip 1"] = {
313791,
},
["Flip 2"] = {
313792,
},
["[DNT] Cloned LT"] = {
313796,
},
["Enchaînement ravageur"] = {
313798,
},
["Attraction d’anima"] = {
313816,
},
["Cryptogramme du tueur"] = {
313817,
},
["Don du tueur"] = {
313818,
},
["Leçon du tueur"] = {
313819,
},
["Invocation du tueur"] = {
313820,
},
["Mythe du tueur"] = {
313822,
},
["Ultimatum du tueur"] = {
313823,
},
["Cryptogramme de l’archidruide"] = {
313824,
},
["Don de l’archidruide"] = {
313825,
},
["Leçon de l’archidruide"] = {
313826,
},
["Invocation de l’archidruide"] = {
313827,
},
["Héritage de l’archidruide"] = {
313828,
},
["Mythe de l’archidruide"] = {
313829,
},
["Ultimatum de l’archidruide"] = {
313831,
},
["Cryptogramme de la lame-de-l’ombre"] = {
313832,
},
["Don de la lame-de-l’ombre"] = {
313833,
},
["Leçon de la lame-de-l’ombre"] = {
313834,
},
["Invocation de la lame-de-l’ombre"] = {
313835,
},
["Mythe de la lame-de-l’ombre"] = {
313837,
},
["Ultimatum de la lame-de-l’ombre"] = {
313838,
},
["Cryptogramme du généralissime"] = {
313839,
},
["Don du généralissime"] = {
313840,
},
["Leçon du généralissime"] = {
313841,
},
["Invocation du généralissime"] = {
313842,
},
["Mythe du généralissime"] = {
313844,
},
["Ultimatum du généralissime"] = {
313845,
},
["Cryptogramme du seigneur de la mort"] = {
313846,
},
["Don du seigneur de la mort"] = {
313847,
},
["Leçon du seigneur de la mort"] = {
313848,
},
["Invocation du seigneur de la mort"] = {
313849,
},
["Mythe du seigneur de la mort"] = {
313851,
},
["Ultimatum du seigneur de la mort"] = {
313852,
},
["Cryptogramme du seigneur de bataille"] = {
313853,
},
["Don du seigneur de bataille"] = {
313854,
},
["Leçon du seigneur de bataille"] = {
313855,
},
["Invocation du seigneur de bataille"] = {
313856,
},
["Mythe du seigneur de bataille"] = {
313858,
},
["Ultimatum du seigneur de bataille"] = {
313859,
},
["Cryptogramme du grand maître"] = {
313860,
},
["Don du grand maître"] = {
313861,
},
["Leçon du grand maître"] = {
313862,
},
["Invocation du grand maître"] = {
313863,
},
["Héritage du grand maître"] = {
313864,
},
["Mythe du grand maître"] = {
313865,
},
["Ultimatum du grand maître"] = {
313866,
},
["Cryptogramme de l’archimage"] = {
313867,
},
["Don de l’archimage"] = {
313868,
},
["Leçon de l’archimage"] = {
313869,
},
["Invocation de l’archimage"] = {
313870,
},
["Héritage de l’archimage"] = {
313871,
},
["Mythe de l’archimage"] = {
313872,
},
["Ultimatum de l’archimage"] = {
313873,
},
["Cryptogramme du seigneur du Néant"] = {
313874,
},
["Don du seigneur du Néant"] = {
313875,
},
["Leçon du seigneur du Néant"] = {
313876,
},
["Invocation du seigneur du Néant"] = {
313877,
},
["Héritage du seigneur du Néant"] = {
313878,
},
["Mythe du seigneur du Néant"] = {
313879,
},
["Ultimatum du seigneur du Néant"] = {
313880,
},
["Cryptogramme du maître chasseur"] = {
313881,
},
["Don du maître chasseur"] = {
313882,
},
["Leçon du maître chasseur"] = {
313883,
},
["Invocation du maître chasseur"] = {
313884,
},
["Héritage du maître chasseur"] = {
313885,
},
["Mythe du maître chasseur"] = {
313886,
},
["Ultimatum du maître chasseur"] = {
313887,
},
["Cryptogramme du grand prêtre"] = {
313888,
},
["Don du grand prêtre"] = {
313889,
},
["Leçon du grand prêtre"] = {
313890,
},
["Invocation du grand prêtre"] = {
313891,
},
["Mythe du grand prêtre"] = {
313893,
},
["Ultimatum du grand prêtre"] = {
313894,
},
["Œil trois fois brûlé"] = {
313900,
},
["Recensement de l’exécuteur"] = {
313902,
},
["Transmogrifié"] = {
313904,
313906,
313907,
313908,
313909,
313911,
313913,
313914,
313915,
},
["[DNT] Spire Destroyed"] = {
313910,
},
["[DNT] Goliath Vehicle"] = {
313912,
320084,
338720,
338721,
},
["Interrogation"] = {
313916,
},
["[DNT] Ny’alothan Rift VFX"] = {
313924,
},
["Mettre le feu aux poudres"] = {
313925,
},
["Attaque dirigée"] = {
313926,
},
["Attaque omni"] = {
313927,
},
["Rayon d’anima"] = {
313931,
315801,
324587,
473467,
},
["Libération d’ambre"] = {
313932,
},
["Bouclier gluant"] = {
313934,
},
["Void Priest Visuals"] = {
313937,
},
["Barrage de flammes"] = {
313939,
},
["Salve noire"] = {
313941,
313942,
313955,
313960,
318437,
318438,
327675,
327683,
327692,
327693,
328033,
},
["Bâton nécrotique"] = {
313943,
313944,
},
["Frénésie psionique"] = {
313945,
},
["Manifeste de la folie : chapitre 1"] = {
313948,
},
["Porte de Ny’alotha"] = {
313949,
315071,
315080,
315214,
323391,
326057,
},
["Blessure ravageuse"] = {
313951,
},
["Totem de chef ancestral"] = {
313952,
},
["Bourdon instable"] = {
313953,
313956,
},
["Potions de bassin de brassage"] = {
313954,
},
["Essence éthérienne"] = {
313961,
},
["Marée tumultueuse"] = {
313962,
},
["Détecteur d’âmes"] = {
313965,
},
["Piétinement dévastateur"] = {
313967,
},
["Taper !"] = {
313972,
},
["Ny’alotha"] = {
313975,
314778,
314860,
314886,
314910,
314925,
314954,
315126,
315796,
315895,
315901,
315902,
315964,
317819,
317827,
317855,
317856,
317858,
317998,
318003,
318005,
318568,
319268,
319271,
320347,
320612,
},
["Malédiction du Vide"] = {
313977,
1255701,
},
["[DNT] Summon Cursed LT"] = {
313979,
},
["Entaille dévastatrice"] = {
313980,
},
["[DNT] Summon Entropic LT"] = {
313981,
},
["[DNT] Summon Defiled LT"] = {
313982,
},
["Niya en mouvement"] = {
313983,
},
["Annuler Niya en mouvement"] = {
313984,
313987,
},
["Chevaucher Sinistrombre"] = {
313986,
346268,
},
["Crypt Trap [DNT]"] = {
313990,
313992,
313995,
},
["Reverence Credit"] = {
313993,
},
["Clear - Mixing Pool Potions"] = {
313997,
},
["Maintain Summon: Kael'thas [DNT]"] = {
313998,
314417,
314420,
314423,
314425,
315473,
333189,
},
["Guider Kael’thas Haut-Soleil"] = {
313999,
314419,
314421,
314422,
314424,
315475,
333190,
},
["Lancer « Essayez de ne pas exploser »"] = {
314001,
},
["Positionnement de la pierre de l’Antre"] = {
314004,
},
["Siege Engine Area trigger Aura [ DNT]"] = {
314005,
},
["Siege Engine Area trigger Aura Cancel [ DNT]"] = {
314006,
},
["Order Kael'thas [DNT]"] = {
314010,
314029,
314038,
},
["Summon Jrokgar (DNT)"] = {
314012,
},
["Charges de la pierre de l’Antre"] = {
314014,
},
["Charges de pierre de l’Antre vides"] = {
314016,
},
["Ride Jrokgar (DNT)"] = {
314017,
},
["Charges de pierre de l’Antre pleines"] = {
314019,
},
["Sacrifice d’anima"] = {
314023,
314030,
314039,
},
["Lancement réussi !"] = {
314024,
383954,
441275,
463860,
},
["Masqué"] = {
314025,
},
["[DNT] Completion Effect"] = {
314027,
},
["Abomination - Starter"] = {
314031,
},
["Flair incroyable"] = {
314037,
},
["Manifeste de la folie : chapitre 2"] = {
314040,
},
["Manifeste de la folie"] = {
314042,
},
["Ping Threat List [DNT]"] = {
314049,
314821,
315575,
},
["Ping Simona [DNT]"] = {
314052,
},
["Cancel Everything On Abandon [DNT]"] = {
314056,
},
["PvP Rune Berserking Visual"] = {
314057,
},
["Anima Interrupt - With Knockdown [DNT]"] = {
314060,
},
["[DNT] Challenge Aspirant 03"] = {
314061,
},
["Send Event [DNT]"] = {
314062,
319187,
333528,
333615,
356132,
357486,
365978,
371881,
374526,
375220,
376604,
383043,
387430,
390874,
398093,
398094,
398095,
398097,
398112,
400083,
400084,
400316,
400318,
401226,
403036,
408532,
410278,
410308,
410309,
419201,
425842,
429941,
439337,
439463,
449359,
453063,
453092,
453095,
453097,
453102,
458608,
459083,
459561,
1224471,
1224586,
1236508,
1236827,
1238061,
1238062,
1249124,
1253832,
1255659,
1277937,
1277958,
1277959,
1277960,
1277961,
1277962,
1277963,
1284776,
},
["Ping Simona: Despawn [DNT]"] = {
314063,
},
["Reverse Cast: Trapped Soul [DNT]"] = {
314064,
},
["Armure ancestrale des Mécagnomes"] = {
314068,
},
["Armure ancestrale des Vulpérins"] = {
314069,
},
["Coagulum suintant"] = {
314070,
314071,
314073,
},
["Orbe coagulé"] = {
314074,
},
["Transfert d’anima"] = {
314076,
324418,
324759,
324760,
350762,
},
["Zone pestiférée"] = {
314078,
314082,
314088,
},
["Briser le phylactère"] = {
314080,
},
["Drapeau de désassemblage"] = {
314081,
314155,
},
["Coup de pied de la nuit sans lune"] = {
314083,
},
["Connaissance des noms"] = {
314084,
314086,
},
["Dark Ritualist Death Cosmetic"] = {
314085,
},
["Enrichi"] = {
314087,
},
["Cloche du souvenir"] = {
314089,
315988,
315989,
315990,
},
["Morceaux utiles"] = {
314090,
314091,
314093,
314096,
},
["Do Not Offer Q03c [DNT]"] = {
314095,
},
["Rapière de l’intrépide"] = {
314099,
314101,
},
["Morceaux sans valeur"] = {
314100,
},
["Lames ruisselantes de venin"] = {
314106,
314111,
},
["Phase mentale transitoire"] = {
314108,
},
["Focalisateur du Vide renforcé"] = {
314109,
},
["Focalisateur du Vide effroyable"] = {
314110,
},
["Petite monnaie"] = {
314112,
},
["Fuite de l’Accusatrice vers la statue"] = {
314114,
},
["Enzymes à action lente"] = {
314117,
},
["Orbes d’insanité"] = {
314119,
314122,
314133,
314138,
},
["Enzymes à action rapide"] = {
314121,
},
["[DNT] Create Turtles"] = {
314124,
402785,
},
["Achievement Trigger Horde"] = {
314126,
},
["Achievement Trigger Alliance"] = {
314127,
},
["Mind Phase Skybox"] = {
314128,
},
["Ping Self - Prison Break [DNT]"] = {
314131,
},
["Dévorer les pensées"] = {
314135,
},
["Ogre Credit (DNT)"] = {
314136,
},
["AOE Kill Credit: Prisoner Released [DNT]"] = {
314137,
},
["Cancel: Be Reverence Auras [ DNT]"] = {
314140,
},
["Cancel: Anduin Auras [ DNT]"] = {
314141,
},
["Récurage du sol (avec brosse et bulles)"] = {
314143,
},
["Rituel nécrotique"] = {
314144,
316979,
319131,
325406,
325408,
326249,
360295,
360333,
360591,
360625,
364949,
366847,
},
["\"Try Not to Explode\" - Full Conversation"] = {
314145,
},
["Utilité de la pierre de l’Antre découverte"] = {
314146,
314362,
321824,
},
["Brosse un cheval"] = {
314148,
},
["Lance perçante"] = {
314153,
314158,
314160,
},
["Arme imprégnée de Vide"] = {
314156,
},
["Déclencheur de zone de mine inaltérable"] = {
314157,
},
["[DNT] Teleport to Under Archivam"] = {
314159,
},
["Poudre de lotus mortifère"] = {
314163,
314360,
315150,
},
["Invocation du désassembleur"] = {
314164,
314200,
320021,
},
["Déclencheur de zone de mine d’amélioration"] = {
314166,
},
["Chaudron"] = {
314167,
},
["Miroir maudit !"] = {
314168,
314169,
315219,
315220,
},
["Marquer le désassemblage"] = {
314170,
},
["[DNT] Cover"] = {
314171,
422025,
431397,
434748,
462295,
1241897,
1260048,
1282093,
1282122,
1282126,
1282154,
1282834,
1288591,
1289648,
1306717,
1306718,
},
["Pierre de l’Antre Ara’lon"] = {
314172,
},
["Pierre de l’Antre Niya"] = {
314173,
},
["Annulation de pierre de l’Antre Ara’lon"] = {
314174,
314175,
},
["Annulation de pierre de l’Antre Niya"] = {
314176,
314177,
},
["\"Try Not to Explode\" Abandoned"] = {
314178,
},
["Fouet des péchés"] = {
314182,
332860,
},
["Mur du vice"] = {
314183,
343842,
344825,
},
["Heal Wounds Credit"] = {
314201,
},
["Rempart vengeur"] = {
314203,
},
["Cosmetic - Work With Hammer (Dredger)"] = {
314207,
},
["Démontage de l’assemblage"] = {
314208,
},
["Cosmetic - Open Jar (Dredger)"] = {
314209,
},
["[DNT] Hold Mawstone"] = {
314210,
},
["Cosmetic - Carrying Crate (Dredger)"] = {
314211,
},
["Disparition de l’objet du rituel"] = {
314212,
},
["Cosmetic - Holding Platter (Dredger)"] = {
314213,
},
["Paillettes de diamant"] = {
314214,
},
["Lien de Manapouf : profondeurs de Rochenoire"] = {
314215,
},
["Missile: Send Event 1 [DNT]"] = {
314220,
},
["Send Event - Small Manifestation 1 [DNT]"] = {
314221,
},
["Prop Tentacle [DNT]"] = {
314223,
},
["Semelles allume-feu"] = {
314225,
},
["Accelerando de l’ascendant"] = {
314227,
},
["Cloche de l’ancien méditant"] = {
314228,
},
["Ode à l’humilité"] = {
314229,
},
["Yeux de l’Inépuisable"] = {
314230,
},
["Menottes renforcées"] = {
314231,
},
["Heaume sombre de Nuren"] = {
314232,
314691,
},
["Cilice forgé par la haine"] = {
314233,
},
["Sautoir infernal altéré"] = {
314234,
314702,
},
["Chaîne de l’oppresseur"] = {
314235,
},
["Fléau de Merkur"] = {
314236,
},
["Masque du dominateur ailé"] = {
314237,
314725,
},
["Marque de mort cuisante"] = {
314238,
},
["Griffe du mangeur d’âmes"] = {
314239,
},
["Cendres d’âme sacrificielles"] = {
314240,
314732,
},
["Haillons de Tourment"] = {
314241,
},
["Détente mortelle"] = {
314242,
},
["Aspect âme-morte"] = {
314243,
},
["Quartzite durcie des enfers"] = {
314244,
},
["Détection d’âme supérieure"] = {
314245,
},
["Fronde de l’invisible"] = {
314246,
335537,
335541,
335546,
},
["Pacte des traqueurs d’âmes"] = {
314247,
356262,
356263,
364739,
},
["Topaze tachetée d’anima"] = {
314248,
},
["Parchemin du méditant des Arcanes"] = {
314249,
},
["Bibelot ailé"] = {
314250,
},
["Mots interdits ancestraux"] = {
314251,
},
["Finalité d’Urael"] = {
314252,
},
["Prière du sorcier"] = {
314253,
335752,
},
["Souffle tutélaire"] = {
314254,
},
["Huile d’arme teintée d’anima"] = {
314255,
},
["Mules assombries par l’Antre"] = {
314256,
},
["Armure de l’Ordre oubliée"] = {
314257,
},
["Bâton d’équilibre"] = {
314258,
},
["Braise du carillon"] = {
314260,
},
["Ceinture du vengeur antrelige"] = {
314262,
},
["Vacarme"] = {
314264,
314590,
},
["Pierre de piété"] = {
314266,
327370,
},
["Vœu fervent"] = {
314267,
327469,
},
["Second chœur"] = {
314268,
327468,
},
["Marque de foi aveuglante"] = {
314269,
},
["Exaucement"] = {
314270,
},
["Voile assombri"] = {
314271,
},
["Anneau d’entourloupeur élyséen"] = {
314272,
},
["Poignée de lame de Lumière"] = {
314273,
},
["Chevalière hurlante"] = {
314274,
},
["Plume-rasoir"] = {
314275,
},
["Pacte du chantombre"] = {
314276,
},
["Corde de harpe tranchante"] = {
314277,
},
["Bandelettes de zèle excessif"] = {
314278,
},
["Générosité du voyant ailé"] = {
314279,
333264,
},
["Apesanteur spirituelle"] = {
314280,
},
["Souffle du vent carillonneur"] = {
314281,
333262,
},
["Broche de l’esprit du val"] = {
314282,
},
["Bourdon diamantin"] = {
314283,
333261,
},
["Tome de confiscation"] = {
314284,
},
["Sébile de prélèvement"] = {
314285,
},
["Éclat de Slath’gerrar"] = {
314286,
},
["Mot d’endettement"] = {
314287,
},
["Rognure d’âme languissante"] = {
314288,
332873,
332876,
356254,
356255,
356641,
360953,
364937,
},
["Cendres et anima"] = {
314289,
},
["Heaume de guerre kyrian"] = {
314290,
},
["Drape-épaules élyséen"] = {
314291,
},
["Chevalière perce-pierre"] = {
314292,
},
["Anciens prolégomènes"] = {
314293,
},
["Vœu gravé dans l’âme"] = {
314294,
},
["Fers de lance d’éternité"] = {
314295,
314654,
},
["Désastre imminent"] = {
314298,
314299,
},
["Ramasser le spécimen"] = {
314302,
},
["Porter un spécimen"] = {
314303,
315035,
315036,
},
["Invocation de garde-essaim"] = {
314307,
},
["Briseur d’esprit"] = {
314308,
417569,
417577,
417582,
417590,
},
["Cancel Hivemind Area Triggers on Tek'ris"] = {
314313,
},
["Cancel Hivemind Area Triggers on Ka'zir"] = {
314314,
},
["Horde Achievement Trigger Spell"] = {
314318,
},
["Alliance Achievement Trigger Spell"] = {
314319,
},
["Examiner la pierre de l’Antre"] = {
314320,
321825,
321835,
},
["Send Event - Small Manifestation 2 [DNT]"] = {
314327,
},
["Missile: Send Event 2 [DNT]"] = {
314328,
},
["Décharge empoisonnée"] = {
314329,
340279,
340280,
340281,
340283,
340285,
340286,
},
["Essaim cliquetant"] = {
314331,
314335,
443982,
445052,
445053,
445054,
449598,
449610,
457281,
},
["Missile: Send Event 3 [DNT]"] = {
314334,
},
["Send Event - Big Manifestation  [DNT]"] = {
314336,
},
["Aura de haut fait de Drest’agath"] = {
314338,
},
["Manifestation sauvage"] = {
314339,
},
["Éruption infâme"] = {
314340,
330592,
330608,
330614,
},
["Gravitas"] = {
314341,
},
["Anima Destruction - With Explosion [DNT]"] = {
314343,
},
["Globule infâme"] = {
314346,
314348,
},
["Suffocation nocive"] = {
314347,
},
["Création d’esprit"] = {
314350,
314351,
},
["Lancer les évènements de la pierre de l’Antre"] = {
314352,
},
["Lancer les charges de la pierre de l’Antre"] = {
314353,
},
["Annuler tous les mécanismes « Essayez de ne pas exploser »"] = {
314354,
},
["Rompre le lien"] = {
314355,
},
["Lancer CTR : [PPV] Vignette du parangon de pureté"] = {
314358,
},
["Protection de l’avarice"] = {
314359,
},
["Liturgie blasphématoire"] = {
314367,
314369,
},
["Diminuer l’énergie"] = {
314368,
314391,
},
["Localisation de la liche"] = {
314370,
},
["Sombre embuscade"] = {
314373,
},
["Gelée entropique"] = {
314374,
314375,
},
["Augmenter l’énergie"] = {
314376,
314388,
},
["Museler la populace"] = {
314377,
314380,
314381,
314382,
},
["Stèle du vice de Kael’thas"] = {
314379,
},
["Corruption infâme"] = {
314387,
314392,
},
["[DNT] Cleanup"] = {
314389,
350678,
430651,
430886,
431323,
433545,
433692,
469181,
},
["Masse instable"] = {
314395,
314398,
314403,
351626,
351629,
351630,
},
["Armées de N’Zoth"] = {
314397,
},
["Sang explosif"] = {
314400,
},
["[DNT] Summon Malicious Growth"] = {
314402,
},
["Voile de fumée supprimé"] = {
314404,
},
["Pestilence affaiblissante"] = {
314406,
},
["Annuler les auras de la scène"] = {
314407,
},
["Que le dernier acte commence !"] = {
314408,
321125,
},
["Azshara ongoing [DNT]"] = {
314409,
},
["Acte 5, c’est parti !"] = {
314410,
},
["Doute persistant"] = {
314411,
322816,
322817,
},
["Début de l’acte 6, N’Zoth"] = {
314412,
},
["N'Zoth Ongoing [DNT]"] = {
314415,
},
["Rupture instable"] = {
314426,
314463,
314467,
},
["Cistude- augmentation"] = {
314427,
},
["Cistude - diminution"] = {
314428,
},
["Sang rémanent"] = {
314430,
},
["Fontaine sanguine"] = {
314433,
314443,
314449,
},
["Sélectionneur de sort de Shek’zara"] = {
314434,
},
["Arpentenuée- augmentation"] = {
314435,
},
["Arpentenuée - diminution"] = {
314436,
},
["Vulpin- augmentation"] = {
314438,
},
["Invocation d’Ara’lon"] = {
314439,
314441,
},
["Vulpin - diminution"] = {
314440,
},
["Volion - augmentation"] = {
314444,
},
["Lancer les invocations de l’Arbre abattu"] = {
314445,
},
["Volion - diminution"] = {
314446,
},
["Invocation de Niya"] = {
314447,
314448,
326239,
},
["Vaporisation cramoisie"] = {
314452,
314457,
1318731,
},
["Terrapin Visual"] = {
314453,
},
["Fente fracassante"] = {
314454,
},
["En phase de convergence"] = {
314456,
},
["Soutien de Draka"] = {
314465,
314641,
},
["[INTERNAL, DNT] Encounter Cleanup"] = {
314468,
},
["Terreur torrentielle"] = {
314477,
314478,
314483,
},
["Frappe d’anima"] = {
314479,
319617,
323161,
323341,
},
["Cancel Azshara Exclusion Aura [DNT]"] = {
314480,
},
["Fake Azshara Credit [DNT]"] = {
314482,
},
["Appel d’une terreur nocturne"] = {
314484,
},
["Tank Joins (DNT)"] = {
314485,
},
["Gavage"] = {
314488,
443336,
443342,
443361,
443364,
443511,
450042,
450532,
1229474,
1262579,
1262581,
1262594,
1262595,
1262637,
1285031,
1307098,
1307144,
},
["Fake N'Zoth Credit [DNT]"] = {
314490,
},
["[DNT] Fearbreaker"] = {
314495,
},
["Os délicieux"] = {
314497,
},
["8.3 N'Zoth Threats - World Boss - Bonus Roll Prompt - Mogu"] = {
314500,
314501,
},
["Inspiration malveillante"] = {
314503,
314504,
},
["Annulation d’invocation d’Ara’lon"] = {
314505,
314506,
},
["8.3 N'Zoth Threats - World Boss - Bonus Roll Prompt - Grand Empress"] = {
314507,
314512,
},
["8.3 N'Zoth Threats - World Boss - Bonus Roll Prompt - Sun King"] = {
314508,
314513,
},
["8.3 N'Zoth Threats - World Boss - Bonus Roll Prompt - Aqir"] = {
314509,
314514,
},
["Annulation d’invocation de Niya"] = {
314510,
314511,
},
["[DNT] Scene"] = {
314515,
314548,
314712,
314788,
314830,
314832,
315114,
315115,
315159,
319354,
319355,
339134,
416814,
434471,
470916,
1223646,
1223953,
1233374,
1248174,
},
["Virée dans le Vide"] = {
314517,
315344,
320685,
},
["Choc négateur"] = {
314518,
},
["Enter Dungeon (DNT)"] = {
314521,
},
["N'Zoth Defeated [DNT]"] = {
314523,
},
["Tasty Bone Location Ping location"] = {
314525,
},
["Pensées envahissantes"] = {
314526,
},
["Onde tellurique"] = {
314527,
},
["Carrying Suspicious Crate [DNT]"] = {
314528,
},
["Drop Crate [DNT]"] = {
314529,
},
["Leave (DNT)"] = {
314532,
1236773,
},
["Accident de la forêt de Jade MoP"] = {
314534,
},
["Summon Crate [DNT]"] = {
314535,
},
["Introduction de la Horde MoP"] = {
314537,
},
["Introduction de l’Alliance MoP"] = {
314538,
},
["Explosion du bateau-tortue MoP"] = {
314539,
},
["[DNT] Summon Ravenous Fleshfiend"] = {
314541,
},
["Destruction de la statue de jade MoP"] = {
314542,
},
["Tour en montgolfière MoP - rejouer"] = {
314543,
},
["Atterrissage du vaisseau de l’Alliance MoP - rejouer"] = {
314544,
},
["Atterrissage du vaisseau de la Horde MoP - rejouer"] = {
314545,
},
["Confrontation dans la salle du trône de Lordaeron – Alliance"] = {
314547,
},
["Confrontation dans la salle du trône de Lordaeron – Horde"] = {
314549,
},
["Le siège de Lordaeron : renversement de situation"] = {
314550,
},
["Arrivée en Zandalar – Horde"] = {
314551,
},
["Marché de Rastakhan et Bwonsamdi"] = {
314552,
},
["Chien mangeur de vers"] = {
314553,
},
["Arrivée en Kul Tiras"] = {
314554,
},
["Invocation de l’Accusatrice"] = {
314555,
314638,
358160,
},
["La terreur de Sombrivage"] = {
314557,
},
["Des retrouvailles inattendues"] = {
314560,
},
["Introduction de L’avènement d’Azshara – Alliance"] = {
314562,
},
["Introduction de L’avènement d’Azshara – Horde"] = {
314563,
},
["Final du palais Éternel d’Azshara"] = {
314564,
},
["Priest Join (DNT)"] = {
314567,
},
["DPS 1 Joins (DNT)"] = {
314570,
},
["DPS 2 Joins (DNT)"] = {
314571,
},
["Brèche du gladiateur"] = {
314572,
314576,
},
["Vulnérabilité au Vide"] = {
314573,
},
["Dog Ping Sinew Chewers"] = {
314580,
},
["Nexus ténébreux"] = {
314581,
},
["[DNT] Summon Mindrend Tentacle"] = {
314588,
},
["Toxine de distraction mentale"] = {
314593,
},
["Send Event: Fly Away [DNT]"] = {
314595,
},
["Disparition de Kael’thas"] = {
314596,
},
["Blocker: No Kael'thas Aura"] = {
314603,
},
["Salve de corruption"] = {
314604,
},
["Libellume enragée"] = {
314605,
},
["Conviction de Kael’thas"] = {
314613,
314637,
},
["[DNT] All Phases"] = {
314615,
},
["Tué par les ténèbres"] = {
314616,
},
["Griffes écrasantes"] = {
314618,
316598,
455543,
},
["Rituel du Vide de Ny’alotha"] = {
314624,
314626,
314627,
314631,
},
["Détermination des points de vie (aléatoire 1%-5%)"] = {
314629,
},
["CJBall"] = {
314633,
},
["[DNT] Whispers of N'Zoth"] = {
314639,
},
["Annulation d’invocation de l’Accusatrice"] = {
314640,
},
["La Croisée"] = {
314642,
},
["Ride the Carriage [DNT]"] = {
314651,
},
["Visible Ride Aura TBD Seat 7"] = {
314652,
347762,
},
["Visible Ride Aura TBD Seat 8"] = {
314653,
347763,
},
["Sables grouillants"] = {
314659,
314680,
},
["Carriage Interact [DNT]"] = {
314661,
},
["Summon Manifestations 1 [DNT]"] = {
314666,
314672,
314673,
},
["Étincelle de force inébranlable"] = {
314671,
314678,
314679,
},
["[DNT] Credit - 10% Defended"] = {
314674,
},
["Necrotic Weather Effect (DNT)"] = {
314675,
},
["Ping Guardians: Kael'thas Hop On Carriage [DNT]"] = {
314677,
},
["Invocation d’une bête du Bastion"] = {
314683,
},
["Souffle de l’esprit éternel"] = {
314685,
314686,
314689,
},
["Débloquer la console de l’arcade"] = {
314688,
314692,
},
["[DNT] Eternal Forge Located"] = {
314690,
},
["Purian en fermentation"] = {
314693,
},
["Healbot AI Mk I"] = {
314694,
314695,
},
["Lance abyssale"] = {
314696,
1267207,
1268598,
1268646,
1268647,
},
["Conversation scénique JdR"] = {
314697,
315190,
315196,
315199,
315201,
315247,
315250,
315405,
315406,
315407,
315426,
315428,
315429,
315431,
315452,
315485,
315490,
315492,
315522,
315650,
315651,
317951,
317979,
317983,
},
["Épines tranchantes"] = {
314698,
314727,
316679,
316680,
},
["Teleport Cosmetic"] = {
314699,
315460,
},
["[DNT] Kyrian FX 01"] = {
314700,
},
["Canaliser les ténèbres"] = {
314701,
317744,
317778,
317806,
317807,
317868,
317869,
317870,
317871,
},
["Rejeton du Vide"] = {
314703,
1227381,
1250138,
},
["[DNT] Kyrian FX 02"] = {
314704,
},
["Téléportation de Xanesh"] = {
314707,
},
["Lumière du soleil concentrée"] = {
314709,
314711,
314718,
314719,
},
["Augmentation du score de fruits"] = {
314710,
},
["Carillon à vent harmonieux"] = {
314737,
},
["[DNT] Kyrian FX 03"] = {
314738,
},
["[DNT] Kyrian Missile - Base to Chest"] = {
314739,
},
["\"Go for the Heart\" Abandoned"] = {
314740,
},
["Révélation de siphon"] = {
314741,
314747,
314753,
},
["Lancer CTR : Arbre mourant submergé"] = {
314743,
314744,
},
["[DNT] FlyFly"] = {
314746,
},
["Cuve d’anima"] = {
314749,
314783,
323931,
},
["[DNT] Anima Beam"] = {
314750,
},
["[DNT] Empowered Area Aura (0.5 Scale)"] = {
314751,
},
["Dans la zone de la quête"] = {
314757,
343949,
369377,
},
["Cosmetic Dust Base"] = {
314760,
},
["Cosmetic - Drust Spectral Form"] = {
314761,
},
["Régurgitation de coffre"] = {
314762,
},
["Faim incontrôlable"] = {
314764,
},
["Bombe féerique"] = {
314765,
314766,
335706,
335707,
},
["Soutien de Théotar"] = {
314767,
314768,
332321,
},
["Présent de dame Baie-de-Lune"] = {
314772,
332435,
335686,
335914,
335916,
344131,
},
["Annulation des ailes de Fée"] = {
314773,
335494,
335716,
335717,
},
["Kill Credit: Normal Interact"] = {
314775,
},
["Kill Credit: Small Interact"] = {
314776,
},
["Ping pisteuse Samara"] = {
314779,
314780,
},
["Porter une torche sinistre"] = {
314786,
333397,
},
["Puissance fluctuante"] = {
314791,
325130,
337435,
382440,
382445,
440344,
},
["Miroirs de tourment"] = {
314793,
337048,
345417,
345977,
347436,
},
["Aura de victoire"] = {
314795,
},
["Activation de brasero garde-âme"] = {
314799,
},
["Bat-le-désert contaminé"] = {
314800,
},
["Porter la torche garde-âme"] = {
314809,
},
["[DNT] Enable Threat Zones"] = {
314811,
344134,
},
["Éclaboussure visqueuse"] = {
314812,
314813,
},
["Arc brise-âme"] = {
314814,
314815,
},
["Flèche brise-âme"] = {
314817,
},
["[DNT] Red Anima State"] = {
314818,
},
["Vrille gloutonne"] = {
314820,
314824,
},
["Ping Lady Dana'triss [DNT]"] = {
314822,
},
["Explosion de pouvoir"] = {
314823,
},
["Explosion pyrotechnique vengeresse"] = {
314825,
317643,
},
["Attaque supplémentaire"] = {
314827,
},
["Spécialiste des armes à deux mains"] = {
314829,
},
["[DNT] Zone Ambience"] = {
314831,
},
["Bombardement terminé"] = {
314833,
335712,
350255,
366460,
399676,
400501,
},
["Cosmetic Orb Channel"] = {
314837,
},
["Provocation de Krator Gol"] = {
314839,
},
["Porter un nécro-cristal"] = {
314841,
},
["Feindre la mort permanent (étourdi, impossible à pister, insensible, WADead04)"] = {
314842,
},
["Don du corrupteur"] = {
314843,
},
["Arc d’âme-brisée"] = {
314845,
314848,
},
["Imprégnation d’anima"] = {
314846,
317982,
319782,
319783,
346735,
},
["Absolution d’anima"] = {
314849,
},
["Ténèbres croissantes"] = {
314850,
314851,
443760,
446743,
446753,
446836,
},
["Déferlante d’ombre éclair"] = {
314853,
314854,
314855,
},
["Crocs teintés de Vide"] = {
314861,
314862,
},
["Protoplasme assombri"] = {
314863,
},
["Concordat des ombres"] = {
314867,
322105,
},
["Cri des abysses"] = {
314868,
},
["Torrent de poison"] = {
314872,
314876,
},
["Invocation de Congelé"] = {
314873,
},
["Vague d’hystérie"] = {
314880,
},
["Anima-bound Wraps - Turn-in"] = {
314888,
},
["Tentacule explosif"] = {
314894,
314895,
314896,
314897,
315578,
315579,
315580,
315582,
315600,
315601,
},
["Visectus"] = {
314898,
331833,
},
["Cosmetic - Goo Puddle"] = {
314899,
},
["Repaire de la matriarche gorm localisé"] = {
314900,
},
["Emote - Grotte de la matriarche 1"] = {
314901,
314902,
},
["Afflux d’âmes"] = {
314912,
314926,
348134,
},
["Summon Manifestations 2 [DNT]"] = {
314913,
314914,
314915,
},
["Summon Manifestations 3 [DNT]"] = {
314918,
},
["Halo fragmenté"] = {
314920,
314922,
314930,
314956,
314958,
},
["Forme d’aigle"] = {
314921,
},
["Drain de noyau d’anima"] = {
314923,
314924,
},
["Buzzer Beater Achievement Tester"] = {
314928,
},
["Œil du Geôlier : Afflux d’âmes"] = {
314932,
},
["Factionnaire nécrotique"] = {
314934,
},
["Explosion lumineuse"] = {
314935,
361316,
361393,
361654,
428011,
448158,
1230609,
1230612,
1230640,
1237284,
1246549,
1264696,
1282897,
1284126,
1284176,
},
["Forgefrappe"] = {
314937,
},
["Cœur d’harmonisation"] = {
314940,
315005,
315007,
},
["Bouton de zone de rune 1"] = {
314941,
},
["\"Restless Dreamer\" First Conversation"] = {
314945,
},
["Test Summon Void Orb"] = {
314947,
},
["Dome Cosmetic"] = {
314948,
315089,
},
["Œil du Geôlier : Traque"] = {
314949,
},
["Fog FX"] = {
314950,
},
["[DNT] LT Ghost VFX"] = {
314951,
},
["Perche du Vide au four"] = {
314959,
},
["K’Bab"] = {
314960,
},
["Délice douteux"] = {
314961,
},
["Goulash dégoûtant"] = {
314962,
},
["Mâcheur grillé"] = {
314963,
},
["Cancel and Cleanup Quest 01 [DNT]"] = {
314964,
},
["Cancel and Cleanup Quest 04 [DNT]"] = {
314965,
},
["Scene 1A - Jealousy [DNT]"] = {
314968,
},
["Scene 1B - Arrogance [DNT]"] = {
314971,
},
["Scene 1C - Greed [DNT]"] = {
314972,
},
["Scene 2A - Lich King [DNT]"] = {
314976,
},
["Scene 2B - Void Lords [DNT]"] = {
314977,
},
["Scene 2C - Burning Legion [DNT]"] = {
314978,
},
["Scene 3 - All of Them [DNT]"] = {
314979,
},
["Start Inquisition [DNT]"] = {
314981,
},
["Force Cast: Determine Which Step I'm On [DNT]"] = {
314982,
},
["Send Event: Sins 1 [DNT]"] = {
314983,
},
["Send Event: Sins 2 [DNT]"] = {
314984,
},
["Send Event: Sins 3 [DNT]"] = {
314985,
},
["Écho des éons"] = {
314988,
},
["Dans le rôle de Xavius"] = {
314989,
344486,
},
["Cleanup NPCs"] = {
314990,
},
["Dans le rôle d’Illidan"] = {
314991,
},
["Récolte de mana"] = {
314997,
315204,
315205,
315236,
},
["Burin de l’ombre"] = {
315000,
1260707,
},
["Marqueur runique"] = {
315001,
},
["Bouton de zone de rune 2"] = {
315004,
},
["Bouton de zone de rune 3"] = {
315006,
},
["\"The Restless Dreamer\" Abandoned"] = {
315008,
},
["\"The Restless Dreamer\" Completed"] = {
315009,
},
["Serpent-nuage ivoire"] = {
315014,
},
["Missile: Expelled Anima (Kael'thas Visions) [DNT]"] = {
315015,
},
["Chrysalide de la Rêveuse liée"] = {
315016,
},
["Visuels de fermeture de portail"] = {
315017,
},
["Traqueur de factionnaire"] = {
315020,
},
["Missile: Absorb Anima [DNT]"] = {
315021,
},
["Vérification de factionnaire"] = {
315022,
315023,
427826,
},
["Sentry Ping (DNT)"] = {
315024,
315028,
315030,
315031,
315032,
315033,
},
["[DNT] Teleport - Chamber of Heart"] = {
315034,
},
["Vide profond"] = {
315039,
315041,
},
["Despawn All Clones [DNT]"] = {
315044,
376453,
397522,
397546,
407050,
1280216,
},
["Invocation d’un spécimen évolué"] = {
315045,
315047,
315048,
315049,
315050,
315051,
},
["Forme de vision"] = {
315052,
315053,
315110,
456478,
},
["Donjon de combat de mascottes : profondeurs de Rochenoire"] = {
315054,
},
["Cosmetic Kneel"] = {
315055,
},
["Factionnaire visible"] = {
315057,
},
["Haut fait - Duo d’insectes - Sort A"] = {
315058,
},
["Conteneur d’anima"] = {
315061,
},
["Sins Credit"] = {
315068,
315069,
},
["Ping Self and Summons On Lich Death [DNT]"] = {
315078,
},
["Flammes de fureur"] = {
315084,
389694,
395001,
},
["Ombres sinistres"] = {
315085,
344313,
344315,
344830,
345556,
345557,
345558,
},
["Annulation d’attaque auto nécromancien"] = {
315086,
},
["Dents de dragon"] = {
315087,
},
["Apparence de Venthyr"] = {
315091,
},
["Élan d’acier"] = {
315095,
},
["Phase mentale transitoire initiale"] = {
315096,
315103,
315106,
315185,
316986,
317774,
},
["Chambre vivante"] = {
315097,
},
["[DNT]Clear Dialogue And Flag Quests"] = {
315105,
},
["Invocation d’un feu follet d’anima"] = {
315109,
},
["Haut fait - Duo d’insectes - Sort B"] = {
315117,
},
["Haut fait - Duo d’insectes - Sort C"] = {
315120,
},
["Couverture de haut fait - Duo d’insectes"] = {
315128,
},
["Chute en toute confiance"] = {
315130,
},
["Grrloc gargantuesque"] = {
315132,
},
["Entrer dans les visions"] = {
315136,
},
["Le Naphtrémens est tout près"] = {
315137,
},
["Transformation initiale d’Irion"] = {
315140,
320348,
},
["Désactivation de la cuve de peste"] = {
315141,
},
["Annulation de la transformation d’Irion"] = {
315142,
},
["Renforcement du cachet mortetripe"] = {
315144,
315170,
315172,
315173,
},
["Quitter les visions"] = {
315147,
},
["Cosmetic - Runes"] = {
315148,
315167,
315171,
315174,
},
["Exposition à la flamme éternelle"] = {
315151,
315152,
},
["Ping Huln"] = {
315153,
315239,
315824,
315835,
315836,
315837,
321788,
},
["Œil de la corruption"] = {
315154,
315161,
315169,
},
["Entrer dans La fin du Rêve"] = {
315155,
315223,
337455,
},
["Défenses de la bibliothèque"] = {
315156,
315157,
315158,
315164,
315166,
},
["Quitter La fin du Rêve"] = {
315160,
337450,
},
["[DNT] Convo - Pre-Attack"] = {
315162,
},
["Assemblage du miroir"] = {
315165,
},
["Abomination - Visual - Prop - Weapon Pack"] = {
315177,
},
["Chat Whisper Points 0 @ Target"] = {
315181,
},
["Draining Anima [DNT]"] = {
315183,
},
["Grandes illusions"] = {
315184,
315186,
315197,
318392,
318393,
319694,
319695,
319701,
},
["Archivist Visual"] = {
315188,
},
["[DNT] Black Empire Image"] = {
315191,
},
["Livre déchaîné"] = {
315192,
315193,
},
["[COSMETIC, DNT] Intro 2"] = {
315200,
},
["La flamme éternelle"] = {
315209,
},
["[DNT] Countess Mirror Teleport"] = {
315210,
315213,
348831,
},
["Gerbes de flammes"] = {
315212,
315238,
},
["Offrande de mana"] = {
315216,
315227,
315228,
},
["Invocation de Huln"] = {
315217,
323389,
},
["Maintien de l’invocation de Huln"] = {
315218,
},
["Muar"] = {
315221,
},
["Anubisath marqué par le Vide"] = {
315225,
},
["Excroissance osseuse"] = {
315226,
315234,
315245,
315435,
315436,
320428,
320429,
320430,
320431,
323022,
323052,
323055,
},
["Rejeton de l’essaim aqir"] = {
315229,
},
["Libellumes"] = {
315230,
321436,
322245,
322264,
322265,
322266,
},
["Ra’kim"] = {
315231,
},
["Cosmetic - Obelisk"] = {
315232,
},
["Hymne de pureté"] = {
315233,
338911,
},
["Assassin"] = {
315237,
},
["Ouverture délicate"] = {
315240,
},
["Appel du Profond"] = {
315243,
315244,
315246,
},
["Tête fumante"] = {
315248,
},
["Ping Accuser, Kael'thas and Draka"] = {
315249,
},
["Phase 3 : Le prophète"] = {
315253,
},
["Disciples illusoires"] = {
315255,
315256,
},
["Sécurité défaillante"] = {
315260,
315262,
},
["[DNT] Countess Mirror Teleport Back"] = {
315264,
},
["Portail de vita"] = {
315265,
},
["Torche de flottaile"] = {
315266,
},
["Connaissance indicible"] = {
315267,
315272,
},
["Couronne des moissonneurs"] = {
315268,
315570,
315684,
332853,
},
["Œil de la Corruption"] = {
315270,
},
["Équiper"] = {
315271,
},
["Détermination des Réprouvés"] = {
315273,
315310,
},
["[DNT] Summon Dellorah"] = {
315274,
315275,
319459,
},
["Toucher d’insanité"] = {
315276,
315278,
315279,
},
["Téléportation de miroir : vers Maldraxxus"] = {
315280,
},
["Téléportation de miroir : depuis Maldraxxus"] = {
315283,
},
["[DNT] Wave Event 01"] = {
315284,
},
["Gloups"] = {
315285,
419957,
420000,
420005,
420006,
420007,
1256181,
1256182,
1256183,
1256184,
1256185,
},
["Ajouter l’affixe Éveillé à la clé mythique"] = {
315287,
},
["Baguette de morsure de givre"] = {
315288,
315289,
315293,
337194,
},
["Chargeur"] = {
315290,
},
["Couleur de la barre d’énergie"] = {
315294,
348742,
},
["Lièvre marqué par le Vide"] = {
315297,
},
["Chat marqué par le Vide"] = {
315298,
},
["Glaçage cardiaque"] = {
315300,
315312,
315313,
},
["Rat marqué par le Vide"] = {
315301,
},
["Anomalus"] = {
315302,
},
["Scarabée marqué par le Vide"] = {
315303,
},
["Schlingue"] = {
315304,
},
["Allumer les traqueurs"] = {
315307,
},
["Abattre les traqueurs"] = {
315308,
},
["Bride spectrale"] = {
315314,
315315,
},
["Aiguillons souterrains"] = {
315316,
},
["Le haut percepteur - introduction"] = {
315318,
},
["Avoine spectrale"] = {
315319,
347978,
},
["Sabotage du cristal de commandement"] = {
315320,
},
["Bulle d’anima"] = {
315321,
},
["Campement"] = {
315322,
315327,
},
["Ysera"] = {
315323,
315332,
},
["[DNT] Send Event - Stage 1 Done"] = {
315324,
},
["The Tithelord Intro - Mihaela"] = {
315325,
},
["The Tithelord Intro 03 - Clean Up"] = {
315328,
},
["The Tithelord Intro 04 - Clean Up Mihaela Only"] = {
315329,
},
["Tente"] = {
315331,
},
["[DNT] Mirror to Countess"] = {
315333,
},
["Feu de camp"] = {
315334,
315335,
398818,
},
["[DNT] Wave Event 02"] = {
315337,
},
["[DNT] Wave Event 03"] = {
315338,
},
["K’âlin"] = {
315339,
},
["Entre les deux yeux"] = {
315341,
},
["Démarrer capturêve A"] = {
315343,
},
["Attaquer le temple"] = {
315345,
},
["[DNT] Sand Pile"] = {
315346,
},
["Les vives-pierres - nettoyage"] = {
315347,
},
["Ping Ysera"] = {
315348,
335999,
},
["Ysera vaincue"] = {
315351,
315500,
},
["Tentacule corrompu"] = {
315353,
},
["Halitose"] = {
315355,
},
["Changement de monture"] = {
315356,
315357,
},
["Tunnelier aqir"] = {
315360,
},
["Observation de volion"] = {
315361,
},
["Dépit du gladiateur"] = {
315362,
315364,
315391,
315392,
316008,
},
["Chameau pygmée"] = {
315363,
},
["Étreinte de la comtesse"] = {
315365,
},
["Guetteur des dunes maudit"] = {
315367,
},
["Caravane"] = {
315368,
},
["Explosion sacrée"] = {
315369,
},
["Rôdeur pernicieux"] = {
315370,
},
["Défenseur de jade"] = {
315371,
},
["Gruon plumevent"] = {
315372,
},
["Glaive de souffrance"] = {
315373,
},
["Vérification de la distance"] = {
315374,
315375,
315376,
},
["Démarrer capturêve B"] = {
315377,
},
["Démarrer capturêve C"] = {
315378,
},
["Maintien de l’invocation de Shandris"] = {
315380,
},
["Maintien de l’invocation de Qadarin"] = {
315382,
},
["Invocation de Qadarin"] = {
315384,
},
["Portal Eye Cosmetic"] = {
315389,
},
["Chat Whisper Points 0 @ Self"] = {
315390,
},
["Fin du capturêve"] = {
315397,
},
["Dreamcatcher A Credit"] = {
315398,
},
["Tome de transport"] = {
315399,
},
["Téléportation : nécropole"] = {
315402,
320594,
334637,
353033,
},
["Murmure d’Il’gynoth"] = {
315403,
315404,
315478,
315479,
315483,
315486,
315487,
},
["[DNT] Stomp"] = {
315412,
},
["[DNT] Emerging"] = {
315420,
},
["Terminer La fin du Rêve"] = {
315421,
315422,
},
["Dreamcatcher B Credit"] = {
315423,
},
["Dreamcatcher C Credit"] = {
315424,
},
["[DNT] Mikanikos Holding Bubble of Crown Materials"] = {
315425,
},
["Serpent de guerre rajani"] = {
315427,
},
["Sort de transport"] = {
315430,
317839,
318015,
320466,
320754,
326613,
327061,
328607,
328614,
328636,
328637,
334622,
334624,
341485,
359056,
},
["Tome des mets innommables"] = {
315434,
316389,
},
["[DNT] Metals"] = {
315438,
},
["[DNT] Splat"] = {
315439,
},
["Avancée ailée"] = {
315441,
316845,
},
["Dû de la mort"] = {
315442,
324128,
324164,
324165,
337430,
341340,
},
["Membre abominable"] = {
315443,
323710,
323798,
323950,
335486,
335933,
340735,
383312,
383315,
431048,
440346,
1263566,
1263568,
1263569,
},
["Les points de vie d’Ysera déclinent"] = {
315444,
315447,
},
["Ranger le dais"] = {
315445,
},
["Déballer le dais"] = {
315446,
},
["Death Credit"] = {
315448,
},
["Cast Guardians [DNT]"] = {
315450,
},
["Clear Guardians [DNT]"] = {
315451,
345747,
345748,
},
["Trait vaillant"] = {
315454,
342168,
348019,
},
["Placer monture sur barre d’actions"] = {
315462,
315488,
315489,
},
["Cosmetic Hang Upside Down"] = {
315463,
},
["Apparition de couteau"] = {
315467,
315602,
},
["[DNT] Bell Cosmetic 1"] = {
315469,
},
["Knife Cosmetic"] = {
315470,
},
["Annuler l’aura de condition"] = {
315472,
},
["[DNT] Bell Cosmetic 2"] = {
315474,
},
["Insertion"] = {
315476,
},
["[DNT] Bell Cosmetic 3"] = {
315477,
},
["Draven traverse le miroir"] = {
315482,
},
["[DNT] Obsidian"] = {
315484,
},
["Cosmetic - Offhand Book"] = {
315493,
},
["Condamnation de zone de grand obélisque rituel"] = {
315494,
},
["Chaleur ardente"] = {
315497,
318359,
390416,
390417,
391251,
391257,
401862,
402357,
402370,
402499,
402617,
406307,
406728,
407111,
408639,
408640,
408839,
408851,
410676,
411400,
1244188,
1244189,
},
["[INTERNAL, DNT] Kill Trash"] = {
315498,
330494,
},
["[DNT] Eternal Flame"] = {
315499,
},
["Visuels"] = {
315501,
315503,
315693,
},
["[DNT] Trigger Summons"] = {
315504,
},
["Valide"] = {
315509,
},
["Ping Skeletons [DNT]"] = {
315510,
339439,
},
["Piège lieur-d’os"] = {
315511,
339440,
},
["[DNT] Mikanikos Work on Forge"] = {
315518,
315519,
},
["Inanimate Skeleton [DNT]"] = {
315523,
},
["L’œil du Geôlier"] = {
315525,
334745,
},
["[DNT] Summon Alwin"] = {
315528,
},
["Magistral"] = {
315529,
315530,
315531,
320253,
},
["Cosmetic Stoneform"] = {
315536,
330971,
335592,
339421,
345968,
},
["[DNT] Emissary Tracker: Amathet"] = {
315538,
315539,
},
["Book Tornado Visuals [DNT]"] = {
315540,
},
["[DNT] Emissary Tracker: Aqir"] = {
315541,
315542,
},
["Efficace"] = {
315544,
315545,
315546,
320257,
},
["[DNT] Emissary Tracker: Mantid"] = {
315547,
315548,
},
["Polyvalent"] = {
315549,
315552,
315553,
320259,
},
["[DNT] Emissary Tracker: Mogu"] = {
315550,
315551,
},
["Drastique"] = {
315554,
315557,
315558,
320261,
},
["[DNT] Emissary Tracker: N'Zoth (Uldum)"] = {
315555,
315556,
},
["[DNT] Emissary Tracker: N'Zoth (Vale)"] = {
315559,
315560,
},
["Activer l’ancre"] = {
315562,
315893,
},
["Tyrande arrive"] = {
315566,
315568,
},
["Changement de phase de Voras"] = {
315567,
},
["Éclair de lucidité"] = {
315573,
315574,
318239,
},
["Ping Necromancer [DNT]"] = {
315577,
},
["Au temple"] = {
315581,
},
["Malédiction des moissonneurs"] = {
315583,
315612,
},
["Chargé de vita"] = {
315586,
315787,
316522,
},
["Siphonneur"] = {
315590,
315591,
315592,
},
["Autorité de Revendreth"] = {
315593,
329350,
329887,
329896,
340716,
341092,
341093,
341174,
},
["Technique venthyr"] = {
315594,
},
["Immunité aux miasmes"] = {
315596,
},
["Invocation d’Éméni"] = {
315598,
315599,
315934,
315935,
322731,
322732,
341961,
359896,
359897,
},
["Évitant"] = {
315607,
315608,
315609,
},
["Incorporation"] = {
315610,
321207,
},
["Larme d’Azeroth"] = {
315613,
315629,
},
["Alwin est proche"] = {
315614,
},
["Bunny Shouter [DNT]"] = {
315615,
},
["Bijou volduni orné"] = {
315616,
},
["[DNT] Cancel Alwin Aura"] = {
315619,
},
["Carotte aux épices exotiques"] = {
315623,
},
["Entrave mentale"] = {
315624,
},
["Cuivre de guerre de Portvaillant"] = {
315627,
},
["Tome d’eaugure"] = {
315628,
},
["Invocation de Daelos"] = {
315630,
315631,
},
["Tirer le conduit d’enzyme"] = {
315634,
},
["Rayon du conduit d’anima"] = {
315635,
315670,
},
["Conversation to Threat List [DNT]"] = {
315636,
315646,
315652,
315653,
315654,
315655,
},
["Insigne de soldat mort"] = {
315638,
315649,
},
["Ping Self - If Demon Creator Fails Condition"] = {
315639,
},
["[DNT] Maintain Aura: Crown of the Harvesters 01"] = {
315641,
},
["[DNT] Credit - Void Conduit"] = {
315644,
315726,
},
["Kill Credit to Threat List [DNT]"] = {
315657,
},
["Branchement de conduit d’anima"] = {
315661,
315662,
},
["Figurine de Jani"] = {
315663,
},
["Tirer le conduit de bile"] = {
315666,
},
["Kill Credit: Interrogation Complete [DNT]"] = {
315669,
},
["Tentacule ravageur"] = {
315673,
315820,
315862,
},
["Annulation du conduit d’anima"] = {
315676,
},
["Brouillard de l’esprit"] = {
315677,
},
["Faveur de N’Zoth"] = {
315678,
315679,
},
["Éméni"] = {
315680,
325188,
},
["Les collines verdoyantes de Stranglelianes"] = {
315682,
},
["[DNT] Maintain Aura: Crown of the Harvesters 02"] = {
315686,
},
["Instiller la vie"] = {
315687,
},
["Mélange…"] = {
315688,
408294,
},
["Invocation de démons de Tombe-Vice"] = {
315692,
},
["Summon Crystal [DNT]"] = {
315694,
},
["Reséquençage"] = {
315695,
},
["Avancer prudemment"] = {
315700,
315702,
315709,
},
["Summon Gargoyle [DNT]"] = {
315701,
},
["Mépris"] = {
315710,
315715,
315718,
},
["Affres du démembrement"] = {
315712,
315713,
315714,
},
["Feindre la mort permanent (kit d’animation de blessure critique + étourdissement) (aucun mouvement)"] = {
315719,
},
["[DNT] Ping Fans"] = {
315721,
},
["Propulseur d’âme"] = {
315729,
},
["Pureté de l’âme-monde"] = {
315730,
316922,
},
["Ping Speaker"] = {
315731,
348052,
},
["[DNT] Ping Questgivers"] = {
315735,
315861,
327047,
327081,
},
["Chargé de Vide"] = {
315736,
},
["Porte un corps"] = {
315739,
339358,
339429,
},
["Conduit d’anima énergisé"] = {
315741,
315743,
},
["Frappe imprégnée d’anima"] = {
315745,
334660,
},
["Actualisation mondiale d’agonie périodique"] = {
315754,
},
["Autorité conférée"] = {
315755,
},
["Cristal de transmutation"] = {
315756,
},
["Morsure de molosse d’ombre"] = {
315757,
},
["Voile du Vide"] = {
315763,
315774,
1227516,
},
["Pierre de transmutation"] = {
315764,
},
["Interact (Summon General Draven) [DNT]"] = {
315768,
},
["Reverse Cast: Ride [DNT]"] = {
315770,
319947,
356476,
362604,
},
["Ride Gargoyle [DNT]"] = {
315771,
315798,
315799,
315800,
315812,
315813,
362602,
366774,
},
["Anim Test - Cast to Channel"] = {
315775,
},
["Anim Test - Submerge to Submerged to Emerge"] = {
315776,
},
["[DNT] Ping Plague Deviser"] = {
315777,
},
["[DNT] Ping Plague Deviser - Cauldron Last"] = {
315778,
},
["[DNT] Ping Plague Deviser - Venom Last"] = {
315779,
},
["[DNT] Ping Plague Deviser - Spores Last"] = {
315781,
},
["Couvert de boue"] = {
315786,
},
["Initial Rp Credit [DNT]"] = {
315792,
},
["Daelos"] = {
315794,
},
["[DNT] Force Cast - Ping"] = {
315795,
},
["[DNT] Cancel - Instill Life"] = {
315797,
},
["Estropieur"] = {
315802,
315803,
315804,
315805,
315806,
},
["Géode d’azérite lumineuse"] = {
315809,
},
["Protection d’illumination ineffable"] = {
315810,
},
["Écusson du gardien resplendissant"] = {
315811,
},
["Mixture fermentée"] = {
315814,
},
["[DNT] Spell Haste Scaling w/ Group Size"] = {
315815,
},
["Potion épicée"] = {
315817,
},
["Souffle épicé"] = {
315819,
},
["Jugement final"] = {
315822,
315825,
315828,
},
["Évolution"] = {
315827,
315829,
454986,
454987,
1306385,
1306386,
1307602,
1311508,
},
["Capuchonné"] = {
315831,
},
["[DNT] Bell of Transport"] = {
315833,
},
["Naissance d’une gelée"] = {
315839,
},
["Potion d’apathie"] = {
315845,
316100,
},
["Drake des quatre vents"] = {
315847,
},
["Potion écœurante"] = {
315849,
},
["[DNT] Piing Prisoner"] = {
315852,
},
["Shift Phase [DNT]"] = {
315855,
329411,
331351,
342289,
352240,
354181,
422421,
},
["Cancel Shift Phase and Despawn [DNT]"] = {
315856,
343914,
343915,
348399,
},
["Désastre en cascade"] = {
315857,
},
["Base de données des archives"] = {
315863,
},
["Porte ténébreuse"] = {
315864,
},
["Lance un conteneur d’anima"] = {
315869,
},
["Invocation : Maximus"] = {
315870,
},
["Invocation : Floki"] = {
315871,
},
["Anim Test - ReadySpellOmni -> SpellCastOmni -> ChannelCast"] = {
315873,
},
["Anim Test - ReadyOmni to CustomSpell01"] = {
315874,
},
["Fureur de N’Zoth"] = {
315875,
316198,
},
["Relique sacrée"] = {
315879,
317829,
1245872,
},
["Âme d’Éméni choisie"] = {
315883,
},
["Vide de silence"] = {
315887,
315890,
315892,
},
["Cancel Shift Phase [DNT]"] = {
315896,
331352,
354187,
},
["[DNT] IN Redelav Hall"] = {
315898,
},
["Mort de la synapse"] = {
315899,
},
["Disparition d’Aqir acide"] = {
315905,
},
["Contour du tentacule"] = {
315908,
315909,
315917,
315922,
315923,
},
["[DNT] Start 8.3 Main Line"] = {
315911,
315912,
315914,
315915,
},
["Poursuite implacable"] = {
315918,
315945,
389819,
394828,
394829,
444776,
446040,
446044,
1262514,
1262516,
1262517,
},
["Nettoyage - Découper le dévoreur"] = {
315920,
},
["Credit: Dragon Remains"] = {
315925,
},
["Après les quêtes d’Éméni"] = {
315929,
},
["Coup de mandibule"] = {
315947,
},
["Dynamisation de Ra Den"] = {
315950,
},
["Apparition de Voile d’angoisse"] = {
315953,
},
["Balafre noire"] = {
315954,
},
["Bâtonnet de récupération"] = {
315956,
},
["Neutraliser un gorm"] = {
315957,
},
["Téléportation vers Mécagone"] = {
315958,
319451,
},
["Saisi de panique"] = {
315963,
},
["[DNT] Condemn Soul"] = {
315977,
},
["[DNT] Relinquish Soul"] = {
315981,
},
["Neurone corrompu"] = {
315982,
318896,
},
["[DNT] Create Loot"] = {
315986,
},
["Mâche-Courrier"] = {
315987,
},
["Regard malveillant"] = {
315991,
316020,
378262,
421965,
421968,
421974,
},
["Courage et détermination"] = {
315993,
},
["Solitude obsédante"] = {
315999,
},
["[DNT] Spawn Adds"] = {
316000,
316001,
},
["Manger la bouillie volatile"] = {
316002,
},
["Résilience d’aspect"] = {
316006,
},
["Prendre la statue"] = {
316010,
},
["Gelée royale"] = {
316026,
},
["Manger la carcasse nocive"] = {
316030,
},
["Manger la carcasse entropique"] = {
316031,
},
["Enter Garden ping [DNT]"] = {
316032,
},
["Déplacement d’Éméni"] = {
316033,
},
["Ajouter de la nourriture à la monture"] = {
316039,
},
["Éclaboussure figée"] = {
316040,
},
["Invocation d’un esprit fragmenté"] = {
316041,
},
["Réacteurs d’appoint"] = {
316042,
},
["Attraper le bonus"] = {
316043,
},
["Enter Garden credit [DNT]"] = {
316048,
},
["Lier la clé mythique au donjon Opération Mécagone - La casse"] = {
316052,
},
["Lier la clé mythique au donjon Opération Mécagone - L’atelier"] = {
316053,
},
["Gargoyle - Mount Anim Replacements"] = {
316055,
},
["Tire sur la chaîne"] = {
316057,
316059,
},
["Traction de la chaîne de herse"] = {
316058,
},
["Sol explosif"] = {
316061,
316069,
316070,
316071,
429839,
},
["Moteur d’anima"] = {
316064,
316083,
},
["Existence corrompue"] = {
316065,
317276,
},
["[DNT] Shadow of Vexiona VFX"] = {
316067,
},
["Lancer de boue"] = {
316072,
319208,
348018,
},
["Boue suintante"] = {
316075,
316078,
316497,
316498,
1300483,
1300486,
},
["Scène, petite"] = {
316076,
},
["Cristal brisé"] = {
316079,
},
["Entraves de l’esprit"] = {
316082,
323962,
324021,
},
["[DNT] Candle Ping"] = {
316091,
},
["Cri terrifiant"] = {
316093,
350653,
},
["Tenir l’os"] = {
316095,
},
["Dévorer l’anima"] = {
316096,
316419,
316423,
320307,
350503,
350597,
365268,
},
["Guérison aqir"] = {
316097,
},
["[DNT] Enter Phase First Time Cooldown Aura"] = {
316098,
},
["Piqûre vile"] = {
316102,
316103,
316105,
316106,
},
["Extase maléfique"] = {
316107,
324536,
324540,
324557,
417875,
418015,
1253939,
1254057,
},
["[DNT] Failsafe Teleport"] = {
316114,
},
["Adepte de Frappe mortelle"] = {
316141,
},
["Adepte de Coup de tonnerre"] = {
316152,
},
["Épines aqir"] = {
316181,
},
["Start Event [DNT]"] = {
316190,
356074,
356376,
375060,
391908,
407587,
},
["[DNT] Candle Ping 2"] = {
316195,
},
["Terreur éveillée"] = {
316200,
316223,
1313762,
1313763,
1314096,
1314097,
1314100,
1314101,
},
["Mythic Add Creature Cosmetics"] = {
316210,
},
["Vague de terreur"] = {
316211,
358971,
358972,
358973,
358994,
358995,
1264693,
},
["Crachat infect"] = {
316212,
316213,
316214,
},
["Regard de Visectus"] = {
316221,
331824,
337568,
},
["Vaporisation nocive"] = {
316222,
421904,
421908,
421915,
421916,
1294934,
1294958,
},
["[DNT] Hide Players - Exit Vehicle Cancels"] = {
316228,
},
["Corrompue"] = {
316232,
},
["Perdue"] = {
316233,
},
["Frappes enchaînées"] = {
316235,
316916,
384510,
384512,
440231,
1229313,
},
["Maudit !"] = {
316238,
318329,
},
["Placeholder Event Announce: Self [DNT]"] = {
316240,
},
["Obélisque de l’effroi"] = {
316241,
},
["Galet animé"] = {
316244,
},
["Danse des squelettes"] = {
316245,
},
["Peau de pierre inférieure"] = {
316250,
},
["Annuler Sinistrombre"] = {
316251,
},
["Parchemin de téléportation"] = {
316255,
},
["Invocation de Ta’eran"] = {
316268,
316277,
},
["Lightning Pool Trigger Targetting"] = {
316269,
},
["Lightning Pool Trigger Targetting Aura"] = {
316270,
},
["Costume de Dundae"] = {
316272,
},
["Annulation de mêlée de boss sectatrice"] = {
316273,
},
["Toucher de souffrance"] = {
316274,
},
["Maraudeur du désert"] = {
316275,
},
["Terreur-du-ciel bat-le-désert"] = {
316276,
},
["Placeholder Event Announce: Dest [DNT]"] = {
316280,
},
["Chair putréfiée"] = {
316281,
316283,
},
["Savoir-faire ravageur"] = {
316287,
},
["Test [DNT]"] = {
316288,
332441,
341806,
383890,
401185,
407126,
434971,
452083,
1233427,
1279440,
1279578,
},
["Defend Qadarin credit [DNT]"] = {
316291,
},
["Savoir-faire du Vide"] = {
316292,
},
["Cosmetic Boss Submerge"] = {
316299,
316300,
317288,
},
["Pinces"] = {
316311,
317528,
},
["Bubbling Overflow Cosmetic Missile"] = {
316312,
316313,
},
["Motte de terre"] = {
316314,
316315,
317531,
317532,
317533,
},
["[DNT] Sinstone Golem Chest"] = {
316316,
},
["Agiter le grignoteur juteux"] = {
316317,
},
["Tentacules de la chambre du Cœur"] = {
316324,
},
["Essence protégée"] = {
316325,
},
["[DNT] Unstable Memory"] = {
316328,
316365,
},
["Lire les péchés"] = {
316329,
},
["[DNT] Well Fed"] = {
316330,
316335,
316342,
},
["Bourdon malveillant"] = {
316337,
},
["Muselière forge-néant"] = {
316338,
},
["Bourdon barbillombre"] = {
316339,
},
["Grouillant malfaisant"] = {
316340,
},
["À tous sabots"] = {
316341,
325938,
},
["Parasite frétillant"] = {
316343,
},
["[DNT] Treasure Chest Spawn"] = {
316345,
316346,
},
["Colère vorace"] = {
316354,
},
["Repoussement initial de chute de plumes ailée"] = {
316356,
},
["Ailes vestigiales"] = {
316357,
342417,
},
["Essence rémanente des Ailés"] = {
316359,
},
["Avertissement de Baie-de-Lune"] = {
316363,
},
["Renvoi astral"] = {
316367,
},
["Assesseur de l’Ombre"] = {
316368,
},
["Kill Credit: Korayn Found"] = {
316369,
},
["Ping Korayn"] = {
316370,
330559,
330599,
330601,
330603,
334868,
},
["Vortex de Sylvarden"] = {
316379,
316380,
},
["Assesseur du Vide"] = {
316384,
},
["Renvoi d’Ombreflamme"] = {
316386,
},
["Ping - Bloody Lump"] = {
316388,
},
["Porter un coussin"] = {
316394,
316535,
},
["Shandris Depart ping [DNT]"] = {
316395,
345117,
345118,
},
["Porter une plante"] = {
316396,
},
["Le regard du maître"] = {
316397,
317941,
},
["[INTERNAL, DNT] Phase Control - A"] = {
316398,
},
["[INTERNAL, DNT] Phase Control - B"] = {
316399,
},
["Maintain Summons: Thiernax Ride [DNT]"] = {
316400,
},
["Summon: Thiernax Ride [DNT]"] = {
316401,
},
["Exécution améliorée"] = {
316402,
316405,
397569,
397708,
1292024,
},
["[DNT] Ping Vashj to Read"] = {
316407,
},
["Balayer avec une plante"] = {
316408,
},
["Hélicoptère guidé"] = {
316410,
},
["Saccage"] = {
316412,
316519,
336660,
336661,
352260,
},
["[DNT] Generic - Devourer Gorger Beam"] = {
316416,
354217,
},
["Charger la nacelle de sauvetage"] = {
316417,
},
["Cancel Maintain Summons: Thiernax Ride [DNT]"] = {
316418,
},
["Hallali en mouvement"] = {
316420,
343887,
343888,
},
["[DNT] Anima Missile Transform"] = {
316429,
},
["Ping - Dundae"] = {
316436,
},
["Prouesses martiales"] = {
316440,
1273062,
},
["Reflet déformé"] = {
316442,
316443,
},
["[DNT] Ping Followers to Despawn"] = {
316446,
},
["Répare-tout obtenu"] = {
316447,
},
["Attrapez-les !"] = {
316448,
},
["[DNT] Ny'alotha Trinket Aura"] = {
316455,
},
["Dent d’os étourdi"] = {
316456,
316495,
343754,
343757,
},
["[DNT] Ny'alotha Trinket Aura CANCEL"] = {
316457,
},
["Rire illusoire"] = {
316458,
},
["Dent d’os empaqueté"] = {
316462,
},
["Cosmetic - Confused State (Head)"] = {
316465,
1246086,
},
["Nouveau-né dent d’os"] = {
316466,
316554,
316555,
344814,
},
["[DNT] Ride Vehicle"] = {
316471,
316472,
322787,
344320,
348004,
359445,
381667,
414281,
430586,
446893,
453074,
462799,
465410,
465413,
1225031,
1228484,
1233795,
1281731,
1290647,
1293882,
1296129,
},
["Téléportation à la Cour"] = {
316475,
},
["Defense Repaired Credit"] = {
316476,
},
["Courant du Vide"] = {
316477,
},
["[DNT] Eject Passenger"] = {
316478,
},
["Chatouille-cadavres"] = {
316480,
326757,
326758,
326759,
326760,
336794,
},
["Venin perce-cœur"] = {
316483,
316496,
316506,
316513,
316521,
316524,
},
["[DNT] Aspirant Ritual"] = {
316487,
316488,
316489,
317909,
317921,
317933,
},
["Bombe incendiaire mantide"] = {
316492,
316500,
316501,
316512,
316516,
},
["Vif-sabot insaisissable"] = {
316493,
},
["Charge tonitruante"] = {
316499,
316503,
316508,
},
["Dévoré par N’Zoth"] = {
316526,
},
["Célérité des Quatre vents"] = {
316530,
},
["Transformation hideuse"] = {
316532,
316581,
316603,
},
["Sombre explosion"] = {
316538,
},
["Invocation de Thiernax"] = {
316539,
319103,
319172,
},
["Maintain Summons: Thiernax (Guardian) [DNT]"] = {
316540,
319105,
319173,
},
["Folie : Dédoublement de personnalité"] = {
316557,
},
["Cosmetic Noxious Meat Pile"] = {
316570,
},
["Cosmetic Entropic Meat Pile"] = {
316576,
},
["Phéromones d’ambrepince"] = {
316579,
316586,
316592,
},
["Lancer de décombres"] = {
316580,
322734,
323058,
369831,
},
["Marche du voile"] = {
316596,
316654,
347285,
365766,
365879,
},
["[DNT] Kill Credit - Rescue Stewards"] = {
316597,
},
["Et voilà !"] = {
316601,
316602,
316613,
},
["Cancel Maintain Summons: Thiernax (Guardian) [DNT]"] = {
316604,
319106,
319174,
},
["Déflagration nocive"] = {
316607,
316608,
1270859,
1284452,
},
["Fracasse-crâne"] = {
316609,
},
["Langue : vulpérin"] = {
316614,
},
["Dévorer la vitalité"] = {
316615,
316617,
318294,
365400,
365401,
365420,
},
["Connexion runique améliorée"] = {
316616,
},
["Toxine enrageante"] = {
316618,
316633,
316636,
},
["Barrière de l’ombre"] = {
316622,
},
["Détonation psychique"] = {
316623,
316626,
},
["Dissolution claire"] = {
316624,
},
["Flagellant gémissant"] = {
316627,
},
["Minigriffe"] = {
316628,
},
["Expérience 13"] = {
316629,
},
["Taraudeur éveillé"] = {
316637,
},
["[DNT] Ping Stewards"] = {
316638,
},
["[DNT] Benchflip"] = {
316639,
},
["[DNT] Tableflip"] = {
316640,
},
["[DNT] Throw Fencepost"] = {
316641,
},
["Commander Thiernax"] = {
316649,
316650,
},
["Ressusciter !"] = {
316653,
},
["Invocation de Saule"] = {
316655,
317240,
321781,
},
["Saule est proche"] = {
316656,
317239,
},
["Cancel Revive Override Button Aura [DNT]"] = {
316659,
},
["Destruction obsidienne"] = {
316661,
317420,
},
["Essaim sombre"] = {
316663,
316674,
455357,
1298798,
},
["[DNT] Redridge Farmer Vehicle"] = {
316665,
},
["Entropie du Vide"] = {
316666,
316675,
318017,
318025,
318026,
318088,
},
["Changé"] = {
316668,
316729,
},
["Essence du Vide instable"] = {
316672,
1215067,
1215076,
1215087,
1215093,
1215099,
1215101,
1215121,
1215157,
1243586,
1243588,
1243602,
1243605,
1243613,
1243615,
1243616,
1250675,
},
["ReviveCredit [DNT]"] = {
316673,
},
["Parasite germinatif"] = {
316677,
316678,
},
["Cancel Maintain Summons & Override: Eventide Orchard [DNT]"] = {
316685,
},
["Tolblitération"] = {
316687,
316692,
},
["Fusil de confiance"] = {
316689,
},
["Fromage irrésistible"] = {
316693,
343087,
},
["Limonade de Millie"] = {
316696,
},
["Pluie de livres"] = {
316697,
316700,
},
["Infusion mycélienne"] = {
316701,
},
["Noyau de fusion effondré"] = {
316706,
},
["Folie : Promesse de puissance"] = {
316707,
},
["[DNT] Generic - Devourer Mite Beam"] = {
316708,
},
["Noyau de fusion chargé"] = {
316709,
},
["Jouer la scène : Crise à Bois-Brisé"] = {
316715,
},
["Éclair de clairvoyance"] = {
316717,
316744,
318299,
},
["Effet de script - Jouer la scène"] = {
316719,
319080,
},
["[DNT] Start Mogu Assault"] = {
316720,
316721,
},
["Fidèle quilen de Ren"] = {
316722,
},
["Xinlao"] = {
316723,
},
["[DNT] Credit - Tolbliteration"] = {
316726,
},
["Détruire un fétiche sombre"] = {
316731,
},
["[INTERNAL, DNT ]Override Display Power (Bastion Anima)"] = {
316735,
},
["R’frchssmnt"] = {
316736,
316738,
316739,
316740,
316741,
},
["Ping - Slime Combine"] = {
316742,
},
["Irion"] = {
316743,
316747,
316748,
370505,
412562,
},
["Jeter une potion mystère"] = {
316749,
316750,
316757,
316758,
316894,
317480,
},
["Kyste brûlé"] = {
316751,
},
["Mélange de sang"] = {
316752,
},
["Puissance promise"] = {
316759,
316762,
316767,
316772,
},
["Arrivée sanglante"] = {
316765,
},
["Puissance refusée"] = {
316768,
},
["Résurrection supprimée"] = {
316769,
},
["Effondrement de l’esprit"] = {
316771,
},
["Puits de vie"] = {
316773,
316774,
356794,
},
["Phase B End Early"] = {
316775,
316812,
},
["Hidden Cloak Visual, Suppresses Shoulder Sheathing"] = {
316776,
},
["Vérités murmurées"] = {
316780,
316782,
},
["Chaînes d’agonie"] = {
316788,
316789,
},
["Anima Siphon: +40 [DNT]"] = {
316793,
},
["Phase B End Early (Mythic)"] = {
316796,
},
["Retour à la cathédrale"] = {
316797,
},
["Siphon d’anima chargé"] = {
316798,
},
["Vérité ineffable"] = {
316799,
316801,
318303,
318484,
},
["Alpaga toison-vernale"] = {
316802,
},
["Débordement runique"] = {
316803,
440097,
},
["Anima Siphon: Check % [DNT]"] = {
316804,
},
["Dummy Vehicle Ping"] = {
316805,
},
["Conférer du pouvoir"] = {
316807,
316808,
316888,
},
["Remove a Stack of Bestow Power [DNT]"] = {
316810,
},
["Anima Siphon: +10 [DNT]"] = {
316811,
},
["Pulsation maudite"] = {
316813,
},
["Appendice dénaturé"] = {
316815,
316818,
318481,
318482,
318483,
1227295,
1227296,
1227297,
1227300,
1227301,
1303681,
1303682,
1303683,
1303684,
1303685,
},
["Œuf fumant"] = {
316816,
1253424,
},
["Cosmetic Empowerment Channel"] = {
316817,
},
["La fin est proche"] = {
316823,
1227316,
},
["[DNT] Cancel - Anima Siphon"] = {
316824,
},
["Annuler la discussion"] = {
316827,
318202,
348222,
349051,
349205,
367242,
411291,
411295,
414472,
419702,
428462,
428463,
428602,
464608,
466104,
1241469,
1246842,
1265379,
},
["Terre fracturée"] = {
316837,
407979,
407980,
407990,
},
["Frimas amélioré"] = {
316838,
},
["Tutorial - Health (DNT)"] = {
316840,
316841,
},
["Drain d’anima collectif"] = {
316846,
},
["Appât fantasmatique instable"] = {
316850,
},
["Maintain Summon: Soul 1 [DNT]"] = {
316851,
},
["Protection obsidienne"] = {
316852,
401279,
},
["Soufflet"] = {
316853,
},
["Chained to Reliquary [DNT]"] = {
316854,
325556,
},
["Rage des vives-pierres"] = {
316856,
},
["Ping Creature"] = {
316860,
},
["Miasmes terreux"] = {
316861,
316862,
},
["Frappe purulente améliorée"] = {
316867,
},
["Tirer sur le fil"] = {
316868,
},
["Bouclier d’éther"] = {
316869,
},
["Vagabondage"] = {
316872,
449383,
},
["Invocation nécromantique"] = {
316874,
},
["Serment de loyauté"] = {
316884,
316907,
},
["Barrage d’anima"] = {
316886,
316887,
321914,
321915,
321916,
321917,
321922,
322819,
323317,
323318,
323320,
325939,
325940,
325941,
325943,
325948,
337717,
337970,
339025,
339027,
339030,
346632,
346748,
},
["[DNT] Channel Amber Omni"] = {
316889,
},
["[DNT] Cancel - Bestow Power"] = {
316891,
},
["Visions horrifiques - Objectif difficile 2"] = {
316895,
},
["Visions horrifiques - Objectif difficile 1"] = {
316897,
},
["Visions horrifiques - Objectif intermédiaire 1"] = {
316899,
},
["Visions horrifiques - Objectif intermédiaire 2"] = {
316900,
},
["Les yeux de la forêt"] = {
316904,
316909,
},
["Espion à proximité"] = {
316905,
},
["Orbes de santé mentale disponibles"] = {
316910,
},
["Cosmetic - Ritual Component"] = {
316912,
},
["Sonner la chasse"] = {
316914,
},
["Piétiner la nourriture"] = {
316919,
316921,
316924,
},
["Fluides gastriques"] = {
316923,
316925,
317149,
},
["Thiernax Depart ping [DNT]"] = {
316928,
},
["Cast guardian ping spell [DNT]"] = {
316931,
},
["Ébranleur d’esprit"] = {
316932,
316937,
},
["Un minuscule chapeau d’hiver"] = {
316934,
},
["Tutorial - LFD (DNT)"] = {
316938,
},
["Observation d’âme"] = {
316939,
325109,
},
["Apparition d’assassin"] = {
316940,
},
["[DNT] Scene Transition"] = {
316943,
},
["Descente draconique"] = {
316944,
},
["Blade Area Denial Visual"] = {
316948,
},
["[DNT] Cancel Redridge Farmer Vehicle"] = {
316953,
},
["Ping Controller"] = {
316956,
},
["Speak to Herne Credit"] = {
316957,
},
["Bénédiction cendrée"] = {
316958,
317221,
317223,
330382,
337050,
367918,
1262573,
1267140,
},
["Acide dévorant"] = {
316959,
},
["Œil arraché à N’Zoth"] = {
316964,
316985,
316988,
316989,
},
["Appel des lames"] = {
316968,
},
["8.3 Raid - Ny'alotha - Push Loot - Boss 12"] = {
316969,
},
["Portail : la Couronne de glace"] = {
316980,
336360,
336365,
},
["Ping Garrick (DNT)"] = {
316982,
},
["\"Defender of Azeroth\": Speak with Highlord Darion Mograine [DNT]"] = {
316983,
},
["Ping Garrick to ride Boar (DNT)"] = {
316984,
},
["Obélisque du Soleil"] = {
316991,
},
["Tient un cœur d’Animus"] = {
316998,
},
["Aversion ombreuse"] = {
317001,
},
["Aura d’exclusion aérienne"] = {
317002,
317732,
},
["Ping Dead"] = {
317005,
},
["Marque immorale"] = {
317009,
317075,
317076,
337044,
},
["Ping Vashj"] = {
317011,
},
["Porter un tonneau de fruits"] = {
317012,
},
["[DNT] Ping Vashj to Eat Animus core"] = {
317015,
},
["Absorption nécrotique"] = {
317017,
},
["Flèche renforcée"] = {
317018,
317971,
352666,
},
["Projectile d’anima"] = {
317024,
317026,
321267,
325547,
326043,
326048,
326056,
326066,
326067,
328093,
328095,
328100,
328101,
328104,
328105,
328106,
328107,
328108,
328109,
328110,
328111,
328236,
328243,
328911,
332826,
},
["Enseignements de Xavian"] = {
317031,
},
["Réinitialisation de l’évènement"] = {
317056,
},
["Recrutement de lanciers de Ramkahen vétérans"] = {
317057,
},
["Recrutement de mande-étincelles rajani vétérans"] = {
317059,
},
["Tutrice démoniaque"] = {
317062,
317284,
},
["Missions 8.3 - Accord d’Uldum - Troupes débloquées"] = {
317063,
},
["Missions 8.3 - Rajani - Troupes débloquées"] = {
317064,
},
["Moisson mentale"] = {
317066,
317166,
322684,
456044,
},
["Provisions des Bat-le-désert"] = {
317067,
},
["Apparition de boss"] = {
317068,
},
["Cosmetic Anguish"] = {
317069,
},
["Containment Cell Visuals"] = {
317070,
317095,
317096,
317145,
332458,
340472,
343473,
},
["Participer à la bataille de Tirna Glayn"] = {
317071,
},
["Apprendre Exécution"] = {
317072,
},
["Hjalmar the Undying (DNT)"] = {
317074,
317283,
},
["Tutorial - Begin Class Quest (DNT)"] = {
317078,
},
["Téléportation de miroir : manoir Roncebutte"] = {
317079,
},
["[DNT] Ping Vashj to Torture Prisoner"] = {
317080,
},
["Enchaîner"] = {
317081,
317094,
},
["Âme orgueilleuse"] = {
317082,
},
["Immortel"] = {
317083,
358679,
},
["[DNT] Maintain Aura: Summon Prideful Soul"] = {
317084,
},
["Interrogation survoltée"] = {
317086,
},
["Lancer CTR : Au bout du chemin"] = {
317087,
317089,
317098,
},
["Attacher"] = {
317093,
317243,
317244,
317543,
1213508,
1215345,
1215599,
},
["Kill Credit: Corruption Tumor"] = {
317097,
317162,
},
["Apprendre Poison instantané"] = {
317100,
},
["Invocation : chiropteffroi"] = {
317101,
},
["Évocation d’angoisse"] = {
317102,
317107,
317112,
317113,
317114,
319347,
319348,
},
["Visuels de cellule de confinement"] = {
317105,
324119,
},
["Feasting Soul Eater Area Trigger"] = {
317108,
319421,
319422,
},
["Compagnon de meute"] = {
317109,
},
["Lancer CTR : [???] Départ des centurions"] = {
317111,
},
["Alerte de traqueur d’âmes"] = {
317115,
},
["Invitation"] = {
317116,
},
["Transition phase 2"] = {
317123,
317132,
317134,
317144,
317146,
},
["[DNT] Credit - Tutorial Rare Kill"] = {
317124,
},
["Draining Channel [DNT]"] = {
317126,
},
["Humilité de Chyrus"] = {
317128,
},
["Apparition de moissonneur"] = {
317129,
},
["Apprendre Bouclier divin"] = {
317130,
},
["Sang vampirique amélioré"] = {
317133,
},
["Salle des portails"] = {
317135,
},
["Commandement d’âme"] = {
317139,
317182,
317183,
},
["Anim Replacement - Mistress Dyrax"] = {
317140,
},
["Dissolution de paladin (sortie)"] = {
317142,
},
["Dévastation du Crépuscule"] = {
317147,
317155,
317159,
318276,
318477,
318478,
1225038,
1225039,
1225040,
1225042,
1225043,
1225045,
},
["Jardins -> base du temple"] = {
317150,
},
["Gigantesque fendoir"] = {
317151,
317188,
320729,
},
["Transfert de vita"] = {
317152,
},
["Base du temple -> Jardins"] = {
317153,
},
["Modification : prélude de l’Effroi"] = {
317154,
},
["Transfert de Vide"] = {
317156,
},
["Rage destructrice"] = {
317157,
},
["Sagesse de Thénios"] = {
317161,
},
["Masse réactive"] = {
317163,
317164,
},
["Expulsion régénératrice"] = {
317165,
},
["Nécromancien enchaîné"] = {
317167,
},
["[DNT] Ping Mephiles"] = {
317168,
},
["Renforcement nécrotique"] = {
317170,
355948,
355959,
},
["Témoignage de la dromane Aliothe"] = {
317171,
},
["Transfert de cauchemar"] = {
317174,
},
["Féligre mordoré"] = {
317177,
},
["[DNT] Ping Vashj to Start Ritual"] = {
317178,
},
["Pureté de Vésiphone"] = {
317180,
},
["Courage de Xandria"] = {
317181,
},
["Ping - Ladder Boss Opponents"] = {
317184,
317187,
},
["Témoignage de la dromane Tashmur"] = {
317185,
},
["Bloqueur : rester en phase de combat"] = {
317186,
},
["Épaules puissantes"] = {
317192,
},
["Invocation de Thémélios"] = {
317195,
},
["Quest Invisibility 1 (DNT)"] = {
317196,
},
["Frappes de runes"] = {
317198,
},
["Invocation de Stilios"] = {
317199,
},
["Invocation de Koryfis"] = {
317201,
},
["Vision trompeuse"] = {
317203,
},
["Nécessaire de rasage de précision de Coiffeboucle"] = {
317204,
},
["Rasé de près"] = {
317205,
},
["Gutgruk (DNT)"] = {
317207,
},
["Gutgruk the Tough (DNT)"] = {
317208,
},
["Guérison instantanée"] = {
317209,
},
["Crâne touché par le Vide"] = {
317210,
317211,
318407,
},
["Mains touchées par le Vide"] = {
317212,
},
["Fauche-Givre"] = {
317214,
1230301,
1230306,
1233351,
1233609,
1233619,
1233621,
},
["[DNT] Eating"] = {
317215,
362744,
1277477,
},
["Élixir fangenuit"] = {
317216,
},
["Totem du souvenir touché par le Vide"] = {
317217,
317218,
317925,
317938,
},
["Laisse tentaculaire du Vide pour mascotte"] = {
317219,
},
["Necrotic Field (DNT)"] = {
317220,
},
["Lunettes du Vide ultra sensibles"] = {
317222,
},
["[DNT] Ping Vashj and Mephiles to End Ritual"] = {
317235,
},
["Invocation : Morteffroi"] = {
317236,
317248,
},
["Cosmetic - Venthyr Bell"] = {
317246,
},
["Invocation d’une gargouille"] = {
317250,
1242147,
},
["Barrière nécrotique"] = {
317254,
331032,
334794,
},
["Étoiles infinies"] = {
317257,
317260,
317262,
317265,
318274,
318487,
318488,
318489,
318490,
1227210,
1227211,
1227212,
1227215,
1227216,
1227217,
1227218,
},
["[DNT] Infesting"] = {
317261,
},
["Cumuls d’exclusion aérienne"] = {
317263,
},
["Témoignage de Korayn"] = {
317264,
},
["[DNT] Corruiption Effect Debug"] = {
317267,
317441,
317446,
317447,
317448,
317449,
317451,
317452,
317454,
317455,
317456,
317457,
317461,
317462,
317463,
317469,
317471,
317472,
317476,
317477,
317479,
317482,
},
["Widget MEV"] = {
317268,
},
["Ping Stilios"] = {
317269,
317572,
},
["Ping Koryfis"] = {
317270,
317271,
},
["Illusion : Tranchant du Vide"] = {
317273,
},
["Failure Credit (DNT)"] = {
317281,
},
["Ping Themelios"] = {
317282,
317573,
},
["Effondrement de paysage mental"] = {
317292,
},
["Phase mentale"] = {
317296,
},
["[DNT] Ping Body"] = {
317298,
},
["[DNT] Burning"] = {
317299,
317305,
353675,
1306219,
1306237,
},
["Actualiser"] = {
317300,
317316,
343549,
},
["Puissance de Maldraxxus"] = {
317304,
317685,
320050,
325863,
334387,
334388,
339446,
341090,
341091,
341170,
356699,
362180,
362181,
},
["[DNT] Kill Credit - Crystal 1"] = {
317306,
},
["[DNT] Despawn Bodies"] = {
317308,
},
["\"Defender of Azeroth\": 01 Death Gate Master [DNT]"] = {
317309,
},
["Faisceau de canalisation kyrian"] = {
317310,
317746,
321534,
331309,
},
["[DNT] Kill Credit - Crystal 2"] = {
317312,
},
["[DNT] Kill Credit - Crystal 3"] = {
317313,
},
["[DNT] Kill Credit - Crystal 4"] = {
317314,
},
["[DNT] Place Here"] = {
317317,
},
["[DNT] Toss Scroll"] = {
317322,
},
["[DNT] Toss Thing"] = {
317323,
},
["Plateau de parchemins"] = {
317325,
},
["[DNT] Checkpoint 1"] = {
317332,
},
["[DNT] Checkpoint 2"] = {
317333,
},
["[DNT] Checkpoint 3"] = {
317334,
},
["Témoignage de dame Baie-de-Lune"] = {
317335,
},
["[DNT] Checkpoint 4"] = {
317336,
},
["Annuler toutes les conversations"] = {
317338,
},
["Lancer IGC : Résurrection"] = {
317340,
317342,
},
["Âme réticente"] = {
317341,
338646,
},
["Peur paralysante"] = {
317345,
317347,
},
["Porter du bois"] = {
317350,
},
["Invocation de Lindie"] = {
317351,
322525,
},
["Lindie Ressorenstock"] = {
317353,
343532,
},
["Perturbation du Vide"] = {
317357,
317363,
451751,
},
["Griffe infecte"] = {
317362,
},
["Projectiles de liche"] = {
317365,
317366,
317368,
317369,
317393,
317399,
},
["Poursuivre l’attaque"] = {
317373,
317376,
317592,
},
["Âme têtue"] = {
317381,
},
["[DNT] Cosmetic Death Spawn State"] = {
317384,
},
["Condamnation des fenêtres"] = {
317390,
325380,
325407,
325417,
},
["Seconde vue"] = {
317394,
},
["Leurre cible des projectiles de liche"] = {
317396,
},
["Protection (bulle)"] = {
317400,
317402,
},
["Protection - stèle du vice de l’Accusatrice"] = {
317403,
},
["Marteau et burin"] = {
317406,
1219534,
},
["[DNT] Cosmetic Cannibalize Spawn State"] = {
317421,
},
["Conversation après l’intro"] = {
317424,
317671,
},
["Chambre du Cœur - Scène JdR"] = {
317425,
},
["Apprendre Résurrection"] = {
317429,
},
["Traîne Méphilès"] = {
317431,
320169,
320178,
},
["[DNT] Cancel - Dragging Mephiles"] = {
317437,
},
["Doug Test - Cackle"] = {
317438,
},
["Essence de Chi Ji"] = {
317439,
317444,
},
["[DNT] Bat Event Over"] = {
317450,
},
["Gelée dégoulinante"] = {
317453,
317466,
},
["Flag Quest - Convo Seen (DNT)"] = {
317481,
},
["[DNT] Trap Placed"] = {
317486,
317600,
317604,
317606,
317607,
317608,
317609,
317611,
317613,
},
["[DNT] Spear of Courage"] = {
317487,
},
["Blâme (main gauche)"] = {
317489,
},
["Blâmé"] = {
317491,
},
["[DNT] Cosmetic ChannelOmni Spawn State"] = {
317492,
},
["Retard d’étourdissement"] = {
317498,
},
["Lien corrupteur"] = {
317503,
},
["Porter des décombres"] = {
317508,
},
["Tirer la patte"] = {
317509,
},
["Rayon de traction de patte"] = {
317510,
},
["Projectile de Gorm"] = {
317514,
317525,
},
["Fin d’invocation"] = {
317524,
},
["S’équiper d’une scie"] = {
317526,
},
["Aider Marileth"] = {
317534,
},
["Invocation d’un marcheur du Vide"] = {
317536,
},
["Ping Marileth"] = {
317540,
},
["Jeter une potion"] = {
317541,
1227502,
},
["[DNT] Ping NPC"] = {
317542,
1217722,
},
["Patte d’acarus fouisseur"] = {
317544,
},
["Lance-flammes bat-le-désert"] = {
317550,
},
["Voidwalker Missile Left (DNT)"] = {
317556,
},
["Fente renversante"] = {
317559,
317561,
},
["[DNT] Arcane Bolt"] = {
317562,
},
["Piétinement du Vide"] = {
317563,
317587,
448910,
},
["Voidwalker Missile Right (DNT)"] = {
317564,
},
["Dispersion du Vide"] = {
317565,
317612,
423196,
423197,
423221,
423230,
},
["Porter un orbe d’exercice"] = {
317568,
},
["Âme terrifiée"] = {
317569,
317577,
},
["Porter de nombreuses caisses"] = {
317570,
},
["Cosmetic - Slime Lab"] = {
317574,
},
["Épaules puissantes - nettoyage"] = {
317575,
},
["Terrified Soul Area Trigger"] = {
317576,
319423,
319424,
},
["Œil de la chambre du Cœur (couverture)"] = {
317578,
},
["[DNT] Mage Armor"] = {
317580,
},
["Contrecoup tourmenteur"] = {
317589,
342375,
},
["Killing Blow 1H"] = {
317590,
},
["Dueling Warlord Cosmetic Fighting"] = {
317593,
},
["[DNT] Spinning"] = {
317594,
317603,
},
["Destruction du réceptacle d’ambre"] = {
317596,
},
["[DNT] Trap Triggered"] = {
317599,
1327938,
},
["Exultation sanglante"] = {
317610,
317614,
},
["Piège gravitationnel"] = {
317618,
317640,
},
["[DNT] Scourge Attack"] = {
317619,
317629,
},
["Général Kaal vaincu"] = {
317620,
},
["Venin touché par l’Antre"] = {
317622,
317623,
317624,
317626,
317655,
317657,
},
["Cosmetic - Ardenweald Kate tests Stuff Spell [DNT]"] = {
317632,
},
["[DNT] Ping Egg"] = {
317633,
},
["[DNT] Cancel Scourge Attack"] = {
317636,
},
["Puissance transcendante"] = {
317639,
},
["Purification titanesque"] = {
317647,
},
["Lancer le piège"] = {
317650,
317652,
319445,
319979,
320010,
320020,
354272,
354277,
354284,
},
["[DNT] Cocoon"] = {
317651,
317690,
},
["Ping Summoning Controller"] = {
317654,
},
["Venin insidieux"] = {
317661,
323636,
357532,
1302568,
1302621,
1302624,
1302625,
1302662,
1303478,
},
["Rage du Corrupteur"] = {
317669,
},
["Shackled Soul Area Trigger"] = {
317674,
319425,
319426,
},
["[DNT] Throw Bottle Vehicle"] = {
317677,
},
["Nuage d’anima"] = {
317678,
},
["Catapulte d’Arden"] = {
317679,
},
["Projectiles de cloche"] = {
317680,
317681,
},
["Piège amorcé"] = {
317683,
},
["[DNT] Hold Bottle"] = {
317684,
},
["[DNT] Explode"] = {
317686,
433552,
436715,
1295169,
},
["Lancer l’assaut"] = {
317687,
},
["[DNT] Cancel - Carriage Ride"] = {
317688,
},
["Chaînes nécrotiques"] = {
317691,
317709,
317712,
317737,
317738,
321270,
335687,
},
["Apprendre la technique/compétence"] = {
317692,
},
["Invocation d’une âme vengeresse"] = {
317694,
},
["Effet blessures"] = {
317696,
},
["Bonespike Visual"] = {
317698,
},
["Invocation de Tormir"] = {
317701,
},
["[DNT] Throw Javelin"] = {
317702,
317739,
},
["Pas de dégâts de PNJ sous les points de seuil%"] = {
317703,
318002,
369446,
},
["Apprendre Loup fantôme"] = {
317704,
},
["Lianes de lien"] = {
317705,
},
["Projectiles de soins kyrians"] = {
317714,
317715,
},
["Piège déclenché"] = {
317716,
317718,
317721,
317724,
317726,
317728,
},
["Effet vol blessures"] = {
317717,
},
["Vision du Voile"] = {
317719,
},
["Exécution de la phase"] = {
317722,
317725,
},
["Puissance non contenue"] = {
317727,
},
["Libération de Faë"] = {
317734,
332884,
},
["Soins de Tisse-Rêves"] = {
317735,
},
["Calmiflore"] = {
317741,
},
["Croquejuteuse mûre"] = {
317742,
},
["Lianes saisissantes"] = {
317758,
},
["Corruption Death (DNT)"] = {
317762,
},
["Réputation améliorée"] = {
317766,
},
["Saut avec javelot"] = {
317770,
317771,
317815,
317820,
},
["Apparition de parangon"] = {
317772,
},
["Désordre !"] = {
317773,
317789,
319564,
},
["[DNT] Anima State Chest"] = {
317777,
317914,
},
["Éruption de stygies"] = {
317779,
317781,
},
["Ping Warbeast"] = {
317784,
},
["Sacoche de selle d’alpaga"] = {
317795,
},
["Crevasse aux âmes périodique"] = {
317803,
},
["Cosmetic - Bastion Hostile Memory State"] = {
317804,
},
["Plume magique (muette)"] = {
317809,
},
["Soul Hole Area Trigger"] = {
317810,
319427,
319428,
},
["Lianes fauchépines"] = {
317811,
},
["Retirer les lianes fauchépines"] = {
317812,
317813,
},
["Déclencheur des douves"] = {
317814,
},
["Extraction d’histoires"] = {
317817,
},
["Abom Explosion Credit"] = {
317822,
},
["Scène d’explosion d’abomination"] = {
317823,
},
["[DNT] Visions Food Buff"] = {
317828,
},
["[DNT] Credit - Elite Objective Complete"] = {
317831,
317832,
317833,
},
["Kill Credit: Elite Objective"] = {
317834,
},
["Instructions de Niya"] = {
317837,
},
["Rapière fichée dans le loup"] = {
317842,
},
["Lame rayonnante"] = {
317853,
317857,
317862,
317863,
},
["Renforcement draconique"] = {
317859,
317860,
},
["Sang volé"] = {
317861,
},
["Intro du scénario final de Maldraxxus"] = {
317867,
},
["Regard sidérant"] = {
317873,
317874,
318975,
318976,
318977,
},
["Esprit énergisé"] = {
317878,
319444,
351078,
},
["Tutorial - Mounts (DNT)"] = {
317879,
},
["Suie gênante"] = {
317880,
317882,
317883,
317884,
},
["Tutorial - Specs (DNT)"] = {
317881,
},
["Bénédiction du Vide"] = {
317885,
},
["Saut vers la destination, ancrer"] = {
317886,
},
["[DNT] Credit - War Wagon"] = {
317887,
},
["[DNT] Credit - War Wagon Objective Complete"] = {
317888,
},
["[DNT] Ping Vashj to Run Off to Ritual Site"] = {
317889,
},
["Éclat de santé mentale"] = {
317896,
},
["Dague en éclat de pierre"] = {
317899,
},
["Boire la fiole mystérieuse"] = {
317910,
},
["Explosion hémorragique"] = {
317915,
},
["Pointes perforantes"] = {
317916,
},
["Changement de phase de l’extraction de souvenirs"] = {
317917,
},
["Placement d’araignée"] = {
317919,
317922,
317924,
},
["Ruée stygienne"] = {
317923,
},
["[DNT] Enrage Ready"] = {
317930,
},
["Doctrine désavouée"] = {
317936,
331213,
},
["[DNT] Activate Stalkers"] = {
317937,
},
["[DNT] Generic - Kyrian Cast Omni"] = {
317945,
},
["[DNT] Deactivate Stalkers"] = {
317946,
},
["Glue gorm"] = {
317948,
317950,
317952,
317954,
317955,
317960,
},
["[DNT] Ping Vashj to Fight Mor'Bitan"] = {
317949,
},
["Interact (Send Event) [DNT]"] = {
317953,
319580,
319928,
351855,
359771,
362591,
362989,
397361,
},
["Jeteur de sorts"] = {
317957,
},
["Transfert instantané"] = {
317958,
322292,
327811,
329013,
329749,
329750,
337780,
338837,
339913,
342005,
357199,
},
["Flagellation sombre"] = {
317959,
338917,
358836,
365708,
},
["Tempête née-de-poussière"] = {
317962,
317972,
1283123,
},
["Fardeau de connaissance"] = {
317963,
},
["[DNT] Ping Vashj to Shoot Mor'Bitan"] = {
317964,
},
["[DNT] Spear Visual"] = {
317977,
387029,
},
["Cryptogramme d’extraction"] = {
317978,
},
["Frappe déferlante"] = {
317985,
335531,
336447,
},
["Cosmetic - Bastion Friendly Memory State"] = {
317987,
},
["En phase normale"] = {
317992,
},
["Tutorial - Holy Power (DNT)"] = {
317993,
317994,
},
["Gardien inerte"] = {
317995,
},
["Invocation de Fékul"] = {
317996,
},
["Invocation de Kevin"] = {
317997,
350680,
350681,
},
["Vision de l’Au-delà"] = {
317999,
},
["Quest Launch [DNT]"] = {
318004,
416710,
},
["Défi du seigneur de guerre"] = {
318006,
},
["Frappe en duel"] = {
318007,
318012,
318023,
},
["Entrer dans La voie de la totalité"] = {
318008,
},
["Âme oblitérée"] = {
318010,
318011,
},
["Duel Soak Visual Area Trigger"] = {
318018,
},
["Duel Soak Visuals"] = {
318019,
318020,
},
["Lance nécrotique"] = {
318022,
},
["Ramasser l’œuf"] = {
318027,
318029,
318033,
318042,
318047,
318048,
318050,
318054,
},
["Duel - focalisation"] = {
318030,
},
["Invocation d’un défenseur"] = {
318031,
},
["[DNT] Summon Stingers"] = {
318034,
318035,
},
["Invocation de lanceur"] = {
318036,
},
["Duel - couverture"] = {
318037,
},
["Arme langue de feu"] = {
318038,
319778,
334294,
},
["[DNT] Warning Bell"] = {
318041,
318043,
},
["Réserves d’anima"] = {
318046,
321927,
},
["Phaluisant soyeux"] = {
318051,
},
["Aile-écorchée de porte-mort"] = {
318052,
},
["Summon: Quest Crypt 1 [DNT]"] = {
318053,
},
["Puissance des lames"] = {
318055,
318057,
},
["Summon: Quest Crypt 2 [DNT]"] = {
318056,
},
["Humble résolution"] = {
318058,
},
["[DNT] Aqir Egg"] = {
318061,
},
["Anima-Filled [DNT]"] = {
318064,
},
["Porter le cœur"] = {
318066,
},
["Summon: Quest Crypt 3 [DNT]"] = {
318067,
},
["Summon: Quest Crypt 4 [DNT]"] = {
318072,
},
["Assoupissement"] = {
318073,
318074,
318075,
371287,
385103,
443972,
1233303,
1276080,
1301803,
},
["Hache impie"] = {
318080,
318081,
},
["Cœur d’Éméni"] = {
318082,
},
["Stone Fiend on Arm [DNT]"] = {
318083,
},
["Lancer le cœur"] = {
318084,
},
["Maintain Summon Temel [DNT]"] = {
318089,
},
["Traversée des dimensions"] = {
318092,
318093,
319314,
319341,
},
["[DNT] Gyrocopter Rope"] = {
318099,
},
["[DNT] Carry Incubator"] = {
318100,
},
["[DNT] Marked"] = {
318101,
},
["Summon Temel: QUEST [DNT]"] = {
318103,
},
["Ping - Marileth"] = {
318104,
},
["Bourdon de traversée du voile"] = {
318105,
318107,
},
["[DNT] Summon Parts"] = {
318106,
},
["Faveur du prince noir"] = {
318108,
},
["Anneau de nécromancie"] = {
318119,
},
["Glissade de l’ombre"] = {
318121,
318126,
},
["Consumé par le Vide"] = {
318123,
318129,
},
["[DNT] Dark Sermon 04"] = {
318130,
},
["[DNT] Dark Sermon 05"] = {
318131,
},
["[DNT] Dark Sermon 06"] = {
318132,
},
["Bénédiction des Damnés"] = {
318133,
},
["Ping Mograine"] = {
318136,
368016,
},
["Frappe sombre"] = {
318137,
1282013,
},
["[DNT] Advance Stage"] = {
318138,
},
["[DNT] Credit - Egg Hatched"] = {
318139,
},
["Visuel d’ombre au sol"] = {
318140,
},
["Cosmetic Unstable Afterimage"] = {
318142,
},
["Rémanence instable"] = {
318143,
},
["Cosmetic - Moonbeam State"] = {
318144,
},
["Croc creux de chiropteffroi"] = {
318145,
},
["Tuer"] = {
318147,
318204,
327772,
327774,
355269,
429377,
429378,
429379,
436464,
442424,
},
["Cosmetic - Frozen Memory State"] = {
318150,
},
["Aura du cor"] = {
318153,
},
["[DNT] Credit - Yu'gaz Picked"] = {
318155,
},
["Libération de souvenir"] = {
318156,
318167,
318175,
318176,
318177,
318353,
},
["[DNT] Credit - Bitey Picked"] = {
318157,
},
["[DNT] Credit - Reginald Picked"] = {
318160,
},
["[DNT] Credit - Spike Picked"] = {
318161,
},
["Dissolvant à insectes"] = {
318164,
318172,
319189,
331009,
331015,
},
["Bone Wing Visual"] = {
318166,
},
["[DNT] Place Meat"] = {
318168,
},
["[DNT] Ping - Beast Meat"] = {
318169,
},
["[DNT] Credit - Chunk of Meat"] = {
318170,
},
["[DNT] Ping - Bug Meat"] = {
318171,
},
["[DNT] Credit - Bug Meat"] = {
318173,
},
["[DNT] Credit - Void Meat"] = {
318180,
},
["[DNT] Ping - Void Meat"] = {
318182,
},
["Cosmetic - Night Warrior State"] = {
318183,
},
["Le chasseur cornu"] = {
318186,
321057,
},
["Guerrière de la Nuit"] = {
318188,
},
["[DNT] Hop"] = {
318191,
},
["Horizon des évènements"] = {
318196,
319261,
362206,
363735,
411164,
425422,
425423,
425433,
425436,
1233968,
1234898,
1234899,
1234900,
1234901,
1235291,
1252819,
1257711,
1257713,
1257916,
1257921,
1257922,
1257923,
1260359,
},
["Poids de l’infini"] = {
318197,
},
["[DNT] Necro Orb"] = {
318199,
},
["[DNT] Ping - Void Meat (Daily)"] = {
318200,
},
["Éruption sacrée"] = {
318201,
318205,
318206,
318208,
1246213,
},
["[DNT] Ping - Amathet Toys"] = {
318203,
},
["[DNT] Ping - Sandstone Hatchling"] = {
318209,
},
["Déferlement de vitalité"] = {
318211,
318212,
318270,
318495,
318499,
},
["Esprit affûté"] = {
318214,
318216,
318269,
318494,
318498,
},
["Projectile d’éclat d’âme"] = {
318215,
},
["Protection de Saule"] = {
318217,
},
["Élan mortel"] = {
318218,
318219,
318268,
318493,
318497,
1250271,
1250272,
},
["Emballement du pouls"] = {
318220,
318227,
318266,
318492,
318496,
},
["[DNT] Ping - Mogu Anima"] = {
318228,
},
["Tyrolienne de Sylvarden"] = {
318235,
318261,
},
["Invocation d’un élémentaire des cendres"] = {
318236,
319419,
},
["Puissance du seigneur de guerre"] = {
318238,
},
["Death (DNT)"] = {
318240,
},
["Invocation d’aile-voilée"] = {
318241,
},
["[DNT] Ping - Royal Jelly"] = {
318244,
},
["Invocation de spectre"] = {
318246,
318247,
330789,
330790,
},
["[DNT] Credit - Royal Jelly"] = {
318249,
},
["Suivi de dégâts instables"] = {
318253,
},
["Trait de cendres"] = {
318255,
347153,
},
["Surcharge d’anima"] = {
318259,
325599,
325600,
338291,
338293,
},
["Begin Conversation"] = {
318288,
318290,
318291,
318292,
},
["Bénédiction de l’Archonte"] = {
318295,
335435,
345499,
},
["Révocation"] = {
318296,
},
["Sonde thermique"] = {
318298,
},
["Jeune barbillombre"] = {
318300,
318320,
318321,
318328,
318330,
318333,
},
["Poison gélatineux"] = {
318306,
},
["Salve de gelée"] = {
318309,
318311,
318315,
},
["[DNT] Change Name - Bitey"] = {
318310,
},
["[DNT] Play RTC: Kleia's Ascension"] = {
318313,
},
["Alerte zelek"] = {
318314,
},
["Awaken (DNT)"] = {
318318,
},
["[DNT] Minus Kill"] = {
318322,
},
["[DNT] Normal  Kill"] = {
318323,
},
["[DNT] Elite Kill"] = {
318324,
},
["[DNT] Rare Kill"] = {
318325,
},
["[DNT] Rare Elite Kill"] = {
318326,
},
["Listen to Moonberry Credit [DNT]"] = {
318331,
},
["[DNT] Credit - Training Complete"] = {
318332,
},
["[DNT] Level Up"] = {
318338,
},
["Avatar de l’Ombreterre"] = {
318339,
318342,
318344,
},
["[DNT] Generic - Kyrian Ready Omni"] = {
318343,
},
["Sunset (DNT)"] = {
318347,
},
["[DNT] Kill"] = {
318348,
},
["Flot d’âmes"] = {
318350,
318366,
},
["Bière Brune d’Orage"] = {
318352,
},
["Visuals"] = {
318354,
327438,
338943,
1250483,
},
["Nettoyage - guerrière de la Nuit"] = {
318355,
},
["[DNT] Change Name - Yu'gaz"] = {
318356,
},
["[DNT] Change Name - Reginald"] = {
318357,
},
["[DNT] Change Name - Spike"] = {
318358,
},
["Libération d’anima"] = {
318362,
319923,
322343,
325117,
328858,
339073,
339100,
},
["[DNT] Hatchling Dance"] = {
318372,
},
["Suivi du haut fait Engorgement"] = {
318373,
},
["Missile: Summon Manifestation (Flavor) [DNT]"] = {
318374,
},
["Periodic: Cast Missile (Flavor) [DNT]"] = {
318375,
},
["Summon Manifestation (Flavor) [DNT]"] = {
318376,
},
["Ciblage de trait d’ambre"] = {
318377,
},
["Résolution inébranlable"] = {
318378,
},
["Conseil avisé d’Éméni"] = {
318379,
},
["Effet du tour de la chambre du Cœur"] = {
318380,
},
["Charge absorbante"] = {
318382,
318383,
318395,
},
["Conseil avisé de Marileth"] = {
318390,
},
["Puanteur infecte du grand ver"] = {
318391,
318619,
},
["Souffle de l’Au-delà"] = {
318394,
},
["Sang reconstitué"] = {
318396,
},
["[DNT] Flag Daily Tracker"] = {
318398,
},
["Play Scene - Cosmetic Flavor"] = {
318399,
},
["Conseil avisé d’Are’lon"] = {
318400,
},
["Cosmetic - Stoneskin - Gargoyle"] = {
318401,
},
["Trombe cendreuse"] = {
318402,
},
["Pousse une brouette"] = {
318403,
352558,
},
["Choc attendrisseur"] = {
318406,
},
["Murmures discordants"] = {
318409,
318491,
},
["Tempête cendreuse"] = {
318418,
318420,
318605,
},
["Potion verte"] = {
318425,
409636,
},
["Ragoût ragoûtant"] = {
318426,
318987,
},
["Recrutement de vétérans de mêlée"] = {
318427,
},
["Recrutement de tireurs vétérans"] = {
318428,
},
["Recrutement de vétérans montés"] = {
318429,
},
["Recrutement de vétérans de marine"] = {
318430,
},
["Assailli par un essaim"] = {
318452,
},
["Amas d’œufs aqir"] = {
318453,
},
["Puissance purifiante"] = {
318465,
},
["[DNT] Corruption Effect Debug"] = {
318500,
318501,
318502,
318503,
318504,
318505,
318506,
318507,
318508,
318509,
318510,
318511,
318512,
318513,
318514,
318515,
318516,
318517,
318518,
318519,
318520,
318521,
318522,
318523,
318524,
318526,
318527,
318528,
318529,
318530,
318531,
},
["[DNT] Gateway to Beyond"] = {
318533,
318536,
},
["Portail vers l’Au-delà"] = {
318534,
},
["[DNT] Portal Cast Enabled"] = {
318535,
},
["Inanition du Vide"] = {
318537,
},
["[DNT] Jump Out"] = {
318545,
},
["Représentation privée"] = {
318546,
318593,
},
["Quitter l’incubateur"] = {
318549,
},
["Mutation vil’thik"] = {
318550,
},
["Lance d’anima"] = {
318563,
318577,
318578,
318599,
318703,
318885,
318903,
318914,
319345,
332918,
332980,
332988,
},
["Yeux omnivoyants"] = {
318571,
},
["Chasse au renard"] = {
318582,
},
["Le plan"] = {
318591,
},
["Vile déclaration"] = {
318623,
318656,
318673,
318705,
326417,
326418,
},
["Niveau 6"] = {
318624,
430323,
448927,
1260957,
1260958,
},
["Niveau 11"] = {
318627,
446280,
448933,
472931,
1226371,
1260973,
1260975,
1313197,
},
["Niveau 16"] = {
318628,
},
["Invocation de Paranomos"] = {
318633,
},
["Serviteurs !"] = {
318634,
318936,
348772,
},
["Invocation de Grobarouf"] = {
318637,
},
["Invocation du nigaud"] = {
318639,
},
["Viscères corrompus"] = {
318657,
318678,
318688,
318708,
318714,
},
["Petit insaisissable"] = {
318679,
},
["Malin le renard !"] = {
318680,
},
["Trébuchement"] = {
318685,
},
["Attraper Renny"] = {
318692,
318693,
},
["[DNT] Curling"] = {
318695,
},
["[DNT] Immune To Bolster"] = {
318696,
},
["Haine vorace"] = {
318706,
318795,
318811,
318816,
318837,
318845,
319057,
319115,
319476,
},
["Faire signe à Paranomos"] = {
318709,
318719,
},
["Renforcement d’anima"] = {
318718,
},
["Attrapez ce renard !"] = {
318722,
318726,
318733,
318802,
318803,
318882,
318883,
},
["Faire signe à Grobarouf"] = {
318731,
318732,
318749,
318750,
},
["Chrono de fuite"] = {
318735,
},
["Annuler la chasse au renard"] = {
318752,
},
["Pourchasser la souris"] = {
318753,
},
["Faire signe au nigaud"] = {
318756,
318757,
},
["Apparition de psychophage"] = {
318766,
318767,
},
["Jaillissement psychique"] = {
318768,
319013,
},
["Synapses renforcées"] = {
318769,
},
["Anomalie psychophage"] = {
318770,
318969,
},
["Récupérer l’anima"] = {
318776,
318778,
322476,
},
["Ghostly Cosmetic (Hover, Allow While Dead)"] = {
318781,
},
["Invocation de mage"] = {
318782,
318783,
},
["Feu follet d’anima"] = {
318792,
},
["Cancel All Maintain Summons/Despawn Personal Phase [DNT]"] = {
318794,
},
["Entaille de lame"] = {
318796,
},
["Apparition de spectres"] = {
318798,
330788,
},
["Catch Renny: Ardenweald Credit"] = {
318805,
},
["Catch Renny: Bastion Credit"] = {
318806,
},
["Bord tranchant"] = {
318807,
},
["Portail vers le paradis"] = {
318820,
},
["Mort avide"] = {
318825,
318830,
},
["Vaunéant"] = {
318826,
},
["Frappes d’éruption"] = {
318835,
318841,
318857,
},
["Trait de vice"] = {
318844,
319447,
341133,
344946,
},
["Cosmetic Summon In Gargoyle Male"] = {
318858,
324237,
344872,
},
["Bouclier vorace"] = {
318860,
322527,
},
["Mouches persistantes"] = {
318862,
},
["Puanteur infecte de l’Au-delà"] = {
318872,
},
["Catch Renny: Maldraxxus Credit"] = {
318874,
},
["Renny"] = {
318876,
},
["Passif caché de Renny"] = {
318886,
},
["Transfert de Renny"] = {
318887,
},
["Vous êtes digne d’intérêt"] = {
318902,
318904,
},
["Lame boomerang"] = {
318911,
318979,
318992,
},
["Annuler les maintiens d’invocations"] = {
318912,
347828,
347832,
347834,
347835,
},
["Esprit avide"] = {
318920,
318924,
318925,
},
["Téléportation de l’esprit avide"] = {
318928,
},
["Frasques de vulpin"] = {
318939,
},
["Vicelame"] = {
318946,
319009,
},
["Renvoi putride"] = {
318949,
334927,
},
["Au royaume suivant !"] = {
318953,
},
["Sélectionneur de techniques"] = {
318954,
},
["Manoir des serviteurs"] = {
318959,
},
["Poing de Krengaath"] = {
318988,
318996,
318997,
319077,
319087,
319088,
319092,
319093,
319094,
319095,
319096,
},
["Poing de Krengaath - aura de leurre"] = {
318989,
},
["Armure d’emprise de mort"] = {
318998,
},
["Voix du Geôlier"] = {
319000,
},
["Explosion trépidante"] = {
319001,
},
["Plongeon vorace"] = {
319002,
319014,
1245404,
1245406,
1245839,
1248151,
1248153,
1257693,
1259403,
1259824,
},
["Frénésie désespérée"] = {
319011,
},
["Pas brumeux"] = {
319012,
337887,
},
["[DNT] Burrow"] = {
319018,
319024,
319025,
},
["Mue régénératrice"] = {
319021,
319022,
347539,
},
["Bourrasque assombrie"] = {
319026,
},
["Appel de psychophages"] = {
319028,
},
["Kriss amélioré"] = {
319032,
},
["Frapper un arbre"] = {
319034,
},
["Créer un parchemin scellé de Pourriture d’âme"] = {
319035,
},
["[DNT] Mustered Wagon"] = {
319036,
},
["[DNT] Mustering"] = {
319037,
},
["Ébahissement"] = {
319039,
},
["Poids d’éléthium"] = {
319041,
347968,
},
["Lecture de la stèle du vice de l’inquisitrice Stélia"] = {
319043,
},
["Gorgoa"] = {
319044,
326951,
},
["Lecture de la stèle du vice de l’inquisiteur Vilhelm"] = {
319049,
},
["Invocation d’âme vaincue"] = {
319052,
},
["Téléportation au début du scénario"] = {
319055,
},
["Voile d’éléthium"] = {
319056,
356954,
},
["Niveau 21"] = {
319060,
},
["Niveau 26"] = {
319061,
},
["[DNT] Credit Check"] = {
319062,
319072,
},
["Poison douloureux amélioré"] = {
319066,
},
["[DNT] Willowblossom Gossip Convo 1"] = {
319067,
},
["[DNT] Willowblossom Gossip Convo 2"] = {
319068,
},
["[DNT] Willowblossom Gossip Convo 3"] = {
319069,
},
["Bouillie corrosive"] = {
319070,
328531,
338889,
340210,
340211,
340219,
1215412,
1215413,
},
["Charge d’âme"] = {
319071,
319078,
},
["[DNT] Willowblossom Combat Convo 1"] = {
319073,
},
["[DNT] Willowblossom Combat Convo 2"] = {
319074,
},
["[DNT] Create Tonal Mallet"] = {
319075,
},
["Jouer la scène : Argent facile"] = {
319081,
347682,
},
["Rebelle sombraile"] = {
319083,
321933,
321941,
328220,
},
["Leurre brumeux"] = {
319085,
319086,
319089,
},
["Pedestal Used (DNT)"] = {
319102,
},
["Lightspawn Freed (DNT)"] = {
319108,
},
["Association"] = {
319109,
351843,
420286,
463482,
1242050,
1254539,
1255825,
1255826,
1255827,
1255828,
},
["Speak with Alexstrasza Credit"] = {
319114,
},
["[DNT] Ping - Watcher Doors Closing"] = {
319116,
},
["Cosmetic Stalker Siphon"] = {
319117,
},
["Exécuteur vive-pierre inerte"] = {
319118,
},
["Construction Window: Stoneborn Executor [DNT]"] = {
319119,
},
["Dummy [DNT]"] = {
319121,
321423,
413019,
1284128,
1284181,
1284760,
1284761,
1284762,
1284763,
1284764,
1284765,
1284766,
1284767,
1284768,
1284769,
1284770,
1284771,
1284772,
1284773,
1284774,
1285703,
1302798,
1302799,
},
["Contribute Anima [DNT]"] = {
319122,
},
["Ping Alexstrasza for RP"] = {
319123,
},
["[DNT] Wielding Fearbreaker"] = {
319130,
},
["Annulation du ragoût ragoûtant"] = {
319133,
},
["Light Ritual (DNT)"] = {
319137,
},
["Collision de la sylve"] = {
319138,
319140,
},
["Sphère purifiante"] = {
319139,
319141,
319142,
},
["Override: Inquisitor Stelia [DNT]"] = {
319143,
},
["Acarus en possession d’une âme"] = {
319144,
},
["Téléportation vers acarus"] = {
319146,
},
["Poing de Krengaath - effet d’apparition"] = {
319148,
},
["Ping Varlassen 1"] = {
319154,
},
["Déflagration d’anima"] = {
319155,
319156,
340061,
353592,
364194,
368731,
},
["Ask for Secret Credit"] = {
319159,
},
["Aubaine de la Lumière"] = {
319160,
},
["[DNT] Cancel Convo - Uldir Diagnostic"] = {
319161,
},
["[DNT] Cancel Convo - Network Diagnostics"] = {
319162,
},
["[DNT] Cancel Convo - Uldaman Diagnostics"] = {
319163,
},
["[DNT] Cancel Convo - Ulduar Diagnostics"] = {
319164,
},
["[DNT] Cancel Convo - Chamber Intro"] = {
319165,
},
["Return with Book Credit"] = {
319166,
},
["Annulation du déclencheur de repoussement"] = {
319169,
},
["[DNT] Titan Channel"] = {
319170,
},
["Countercurse Channel Done credit"] = {
319176,
},
["Lancer une contre-malédiction"] = {
319177,
345021,
345227,
},
["Cosmetic Glow"] = {
319179,
},
["Portail de canalisation"] = {
319180,
319183,
},
["Lancer une contre-malédiction !"] = {
319181,
},
["[DNT] Generic - Dark Kyrian Drain Beam Channel on Stalkers"] = {
319182,
},
["Rugissement pétrifiant"] = {
319186,
},
["Champ de fleurs"] = {
319191,
320101,
342761,
342774,
342781,
},
["Rayon de dévoreur"] = {
319193,
319436,
},
["Kill Credit: Destroy Statue [DNT]"] = {
319195,
388737,
},
["Kill Credit: Dig Dirt [DNT]"] = {
319196,
},
["Kill Credit: Destroy Planks 2 [DNT]"] = {
319198,
},
["Kill Credit: Destroy Planks 3 [DNT]"] = {
319200,
},
["Kill Credit: Open Shutters [DNT]"] = {
319201,
319396,
},
["Conversation - Finir à ma façon"] = {
319202,
},
["Kill Credit: Light Candle 1 [DNT]"] = {
319203,
},
["Kill Credit: Light Candle 2 [DNT]"] = {
319204,
},
["Kill Credit: Light Candle 3 [DNT]"] = {
319205,
},
["Diffuseur d’éléthium"] = {
319206,
319209,
347969,
347970,
356851,
356852,
},
["Cendres pétrifiantes"] = {
319207,
},
["Papillonnage"] = {
319210,
320127,
320130,
320209,
320212,
},
["Voix apaisante"] = {
319211,
320267,
},
["Chrysalide renforcée"] = {
319213,
320009,
},
["Somnambule"] = {
319216,
320235,
},
["Cocon curatif"] = {
319217,
320221,
320224,
320225,
320226,
348121,
350041,
},
["Tutorial -  Remind Use Item"] = {
319220,
},
["Explosion de paillettes"] = {
319224,
319400,
},
["Projectile après Cri pétrifiant"] = {
319225,
},
["Crocs corrompus"] = {
319226,
319228,
},
["Écrasement animaïque"] = {
319227,
},
["Invocation courroucée"] = {
319229,
},
["Pacte impie"] = {
319230,
319232,
319233,
319236,
319238,
319240,
319243,
319245,
319248,
319249,
319255,
},
["[DNT] Scene - Restart Forge"] = {
319242,
319888,
320205,
320206,
},
["Siphon des pécheurs"] = {
319250,
319253,
},
["Siphon de rage"] = {
319251,
319490,
},
["Kill Credit: Light Candle 4 [DNT]"] = {
319252,
},
["Rayon d’attraction"] = {
319254,
},
["Ping Bunny + Update Phase [DNT]"] = {
319256,
},
["Désactivation des contre-mesures"] = {
319257,
},
["[DNT] Cancel - Webbed"] = {
319263,
},
["[DNT] Magni Exclusion"] = {
319264,
319265,
},
["Évènement de repoussement d’appât"] = {
319267,
},
["Summon Ash Elemental Add Unlurk FX"] = {
319272,
},
["Muselière d’éléthium"] = {
319276,
},
["Bourrasque de l’ombre"] = {
319277,
319282,
},
["Vétéran de la Quatrième guerre"] = {
319278,
},
["Alambic d’éléthium"] = {
319279,
},
["Balise d’éléthium"] = {
319280,
},
["Calebasse de vie en éléthium"] = {
319281,
},
["Visuel générique de nuée de poussière - Visuel d’arrivée de Charge ou de Bond"] = {
319283,
},
["Larme d’éléthium"] = {
319285,
},
["Le mot de la fin"] = {
319286,
},
["Lanterne d’éléthium"] = {
319287,
},
["Encensoir d’éléthium"] = {
319288,
},
["Absorption animaïque"] = {
319291,
},
["[DNT] Scene - Uldum Intro"] = {
319299,
319302,
319303,
},
["Ping Varlassen 2"] = {
319300,
},
["Vérification du cercle de champignons"] = {
319301,
},
["Invocation macabre"] = {
319306,
},
["Invocation d’un élémentaire des cendres - diffusion locale de données"] = {
319307,
},
["Pollinisation luisante"] = {
319308,
},
["Kill Credit: End of the Road"] = {
319312,
319313,
},
["Rose de minuit"] = {
319315,
},
["Énergie animaïque"] = {
319316,
},
["[DNT] Credit - Zan-Tien Lore"] = {
319317,
},
["[DNT] Credit - Dokani Lore"] = {
319318,
},
["[DNT] Credit - Baruk Lore"] = {
319319,
},
["[DNT] Credit - Rajani Lore"] = {
319320,
},
["[DNT] Event - Serpent Masters Read"] = {
319321,
319329,
},
["[DNT] Event - Will of Stone Read"] = {
319322,
319331,
},
["[DNT] Event - Power Through Blood Read"] = {
319323,
319330,
},
["[DNT] Event - Origins Read"] = {
319324,
319332,
},
["Apparition de la matriarche"] = {
319333,
319378,
319379,
},
["Annulation de la matriarche"] = {
319337,
},
["[DNT] Blood Casting"] = {
319338,
},
["[DNT] Blood Channel"] = {
319339,
},
["[DNT] Channel Lightning"] = {
319340,
},
["[DNT] Subjugation"] = {
319342,
},
["Tonnerre sismique"] = {
319343,
},
["Tribut de l’infini"] = {
319346,
321428,
},
["Réincarnation améliorée"] = {
319352,
},
["[DNT] Phalynx Transform"] = {
319358,
},
["Kill Credit: Find Fragment [DNT]"] = {
319359,
359612,
},
["Test  AOE Sinstone Golem Spell"] = {
319360,
319362,
},
["Invocation de Gargant’uzz"] = {
319361,
},
["Planter le champignon"] = {
319368,
390237,
},
["Échappement effroyable"] = {
319375,
},
["[DNT] Mirror Bunny Ping"] = {
319377,
},
["[DNT] Teleport - Back to Palace"] = {
319381,
},
["[DNT] Generic - Dark Kyrian Beam Channel Omni on Stalkers"] = {
319382,
},
["Effroi chaotique"] = {
319383,
319384,
319385,
319404,
},
["Sortie…"] = {
319387,
},
["Formule de dessèchement"] = {
319388,
319418,
},
["Ping Tizo"] = {
319389,
},
["Fortitude nécrotique"] = {
319392,
},
["Kill Credit: Destroy Planks 1 [DNT]"] = {
319393,
},
["Destruction du Vide"] = {
319401,
319402,
319944,
1215161,
},
["[DNT] Scene - Restart Engine"] = {
319405,
319410,
319413,
},
["Péché amalgamé"] = {
319406,
319409,
},
["Rakheo Area Trigger"] = {
319407,
},
["Phaïstos, genèse des éons"] = {
319408,
319590,
319901,
320241,
334043,
348164,
},
["Niveau 31"] = {
319412,
},
["[DNT] Javelin Throw"] = {
319415,
},
["Âme arrachée"] = {
319416,
351281,
},
["Bestioles grouillantes"] = {
319417,
319440,
319443,
329238,
329239,
345414,
346862,
346863,
},
["Piqûres virevoltantes"] = {
319429,
319536,
},
["[DNT] POI Prereq"] = {
319430,
},
["Copy Appearance"] = {
319431,
319542,
},
["Cosmetic Transform: Revendreth Statues"] = {
319433,
},
["Cosmetic Cancel All Stoneborn Transforms"] = {
319434,
},
["Coquille sans âme"] = {
319435,
},
["Invisible et traqueur"] = {
319437,
319461,
},
["Invocation de Grouillemortis"] = {
319438,
},
["[DNT] Ping - Reset Gossip"] = {
319448,
},
["Décompte contrôleur des pointes"] = {
319450,
319464,
319468,
319577,
319833,
331555,
331559,
331563,
},
["Pointe"] = {
319452,
319455,
319469,
319837,
},
["[DNT] Suppress Gossip"] = {
319453,
},
["Appel de l’ancien druide"] = {
319454,
426784,
426790,
},
["Tirer la vrille"] = {
319456,
},
["[DNT] Ping - Questline Complete"] = {
319458,
},
["Comment Ping Emeni"] = {
319462,
},
["Pulsation de combat de Dionae"] = {
319463,
319467,
319471,
},
["Lancer le scénario final de Maldraxxus"] = {
319466,
},
["[DNT] Reset Names"] = {
319472,
},
["[DNT] Ping - Mount Up"] = {
319474,
},
["Clémence pour les désavoués"] = {
319475,
},
["Ping Dredgers [DNT]"] = {
319491,
},
["Uprooting Creature - Uprooting [DNT]"] = {
319492,
},
["Œil du Geôlier : palier actuel 00"] = {
319493,
},
["Œil du Geôlier : palier actuel 01"] = {
319494,
},
["Œil du Geôlier : palier actuel 02"] = {
319495,
},
["Œil du Geôlier : palier actuel 03"] = {
319496,
},
["Uprooting Creature - Cleanup [DNT]"] = {
319498,
},
["Dummy Bat Hanging Anim"] = {
319499,
},
["Cosmetic - Slime Cauldron"] = {
319502,
},
["Œil du Geôlier : palier actuel 04"] = {
319503,
},
["Entraves accablantes"] = {
319505,
319509,
},
["Déchaînement haineux"] = {
319506,
},
["Dépeçage minutieux"] = {
319508,
319511,
322727,
322776,
322792,
},
["Mort de la matriarche"] = {
319512,
},
["Anomalie indéterminée"] = {
319513,
319520,
},
["Siphon de haine"] = {
319514,
319529,
319532,
319533,
},
["[DNT] Reuse Me [MTMM]"] = {
319515,
},
["[DNT] See Mikanikos Hammer"] = {
319516,
},
["Uprooting Creature - Complete [DNT]"] = {
319518,
},
["Quitter la bataille"] = {
319523,
},
["Lancer de marteau kyrian"] = {
319525,
},
["Invocation périodique d’assaillants"] = {
319527,
319530,
336765,
336766,
},
["[DNT] Summon Kyrian"] = {
319528,
321429,
321430,
321431,
325592,
325598,
330787,
331002,
335065,
335066,
339462,
},
["État du sans-âme"] = {
319539,
},
["Ténèbres (nécromantiques)"] = {
319540,
},
["Souffle ailé"] = {
319541,
319559,
319569,
374797,
},
["Calice débordant"] = {
319544,
336839,
357747,
},
["[DNT] Kill Credit: Vesper"] = {
319550,
},
["Climat de tempête de poussière"] = {
319554,
},
["Construction hâtive de barricade"] = {
319556,
},
["Barricadé"] = {
319557,
},
["Marteau de purotin"] = {
319565,
},
["Harry"] = {
319566,
},
["Override: Inquisitor Vilhelm [DNT]"] = {
319570,
},
["Communing channel done credit"] = {
319578,
},
["Recherche de proie d’anima"] = {
319579,
319582,
},
["[DNT] Countdown"] = {
319581,
344064,
416721,
},
["[DNT] Grant Supplies"] = {
319587,
319596,
},
["Eject All Players [DNT]"] = {
319588,
},
["Bond fracasse-pierre"] = {
319592,
319941,
319962,
},
["[DNT] Talking Heads 01"] = {
319593,
},
["[DNT] Talking Heads 02"] = {
319594,
327153,
},
["[DNT] Talking Heads 03"] = {
319595,
327157,
},
["Sacrifié à N’Zoth"] = {
319601,
},
["Débloquer le raccourci"] = {
319605,
319649,
},
["Shortcut - Floor 11"] = {
319607,
},
["[DNT] Fade to White"] = {
319612,
342205,
351497,
},
["[DNT] Fade From White"] = {
319613,
325536,
},
["[DNT] Completion Dummy Ping"] = {
319615,
},
["Dynamisation d’Échelon"] = {
319616,
},
["Préparer une frappe d’anima"] = {
319618,
},
["Piège téléporteur"] = {
319619,
319627,
319634,
319636,
320155,
320183,
320834,
334199,
},
["[DNT] Paralytic Toxin"] = {
319621,
},
["Réalignement de ciblage en maldracite"] = {
319622,
},
["Tourbillon d’anima"] = {
319623,
},
["Dernier étage"] = {
319624,
},
["Parasite fantasmatique"] = {
319626,
319765,
473577,
},
["Hide Death Knights (DNT)"] = {
319630,
},
["Summon Shandris (DNT)"] = {
319631,
319635,
320110,
320111,
320119,
323677,
323678,
},
["Âme réappropriée"] = {
319637,
},
["Effet de zone : mort instantanée"] = {
319638,
332910,
},
["[DNT] Anima Ward Ping"] = {
319640,
},
["Teleport to Ledge [DNT]"] = {
319641,
356135,
},
["Door of Shadows Teleport Visuals [DNT]"] = {
319642,
},
["Réflexes empyréens"] = {
319644,
},
["[DNT] Gauntlet Right"] = {
319647,
},
["Marché du négociant"] = {
319648,
},
["Coup de tête vicieux"] = {
319650,
},
["Drain dévorant"] = {
319654,
319655,
},
["Carry Sinstone Medium 3 [DNT]"] = {
319656,
},
["Afflux d’essence"] = {
319657,
320862,
},
["[DNT] Gauntlet Left"] = {
319658,
},
["[DNT] Breastplate"] = {
319659,
},
["[DNT] Neckplate"] = {
319660,
},
["Modifier la couleur de la barre d’énergie (bleue)"] = {
319662,
346322,
},
["Annulation de l’incantation du siège 7"] = {
319663,
},
["[DNT] Credit - Minus Kill"] = {
319665,
},
["[DNT] Transition to Boss Phase"] = {
319667,
319670,
327424,
},
["[DNT] Transition To Boss Phase"] = {
319668,
},
["Portée spectrale"] = {
319669,
},
["Trait de puissance accablante"] = {
319673,
332357,
},
["AICast: Despawn Personal Phase [DNT]"] = {
319675,
340697,
353003,
},
["Étourdissement et renversement"] = {
319680,
},
["Blocker: No Phase Aura"] = {
319681,
},
["8.3 N'Zoth Raid - Obsidian Destroyer - Boss - [INTERNAL] Damage Add - 01 Damage - TJS"] = {
319683,
},
["Coup sectionnant"] = {
319685,
},
["Enter Torghast (DNT)"] = {
319692,
},
["[DNT] Fearstalker Slain By Accuser"] = {
319700,
},
["Torrent de sang"] = {
319702,
319703,
326389,
1303230,
1303235,
},
["[DNT] Place Crystal"] = {
319704,
},
["[DNT] Red Shadowy Effect"] = {
319705,
},
["[DNT] Sabotage Obelisk"] = {
319708,
},
["Bond d’embuscade"] = {
319711,
319714,
},
["Ruée de mastodonte"] = {
319713,
319715,
319718,
},
["Fracas de la guerrière de la Nuit"] = {
319716,
320052,
320053,
320059,
320065,
349950,
349952,
349953,
349955,
355272,
355274,
355275,
355281,
},
["Saut de l’Antre vers Cocyrus"] = {
319721,
319722,
328867,
328941,
348311,
350000,
350001,
350004,
},
["Projection souillée"] = {
319723,
},
["[DNT] Generic - Kyrian Impact"] = {
319725,
},
["[DNT] Eridia Conversation"] = {
319726,
},
["Rugissement empyréen"] = {
319727,
},
["Reverse Cast: Drain Anima [DNT]"] = {
319730,
},
["[DNT] HoO Interior"] = {
319731,
},
["Chair de gelée vivante"] = {
319732,
324366,
324377,
},
["Appel des pierres"] = {
319733,
319734,
},
["[DNT] Activate Obelisk"] = {
319736,
},
["Invocation du dompteur de gorms Tizo"] = {
319740,
},
["Lumière réfléchie"] = {
319742,
319771,
319772,
321411,
321493,
},
["[DNT] Rendle Work on Gargon"] = {
319747,
319748,
},
["CH03 Personal Phase"] = {
319750,
},
["Saut de l’Antre vers les plans de la Tourmente"] = {
319751,
319752,
},
["Saut de l’Antre vers le Creuset des damnés"] = {
319754,
319756,
},
["Throughput Conduit Entry"] = {
319755,
},
["Survival Conduit Entry"] = {
319757,
},
["Utility Conduit Entry"] = {
319758,
},
["[DNT] Cancel Conversation"] = {
319759,
319768,
338602,
345190,
361131,
361862,
363803,
364056,
364260,
365079,
366481,
366482,
366483,
366485,
366487,
366502,
366568,
366569,
366570,
366572,
366761,
366772,
366783,
368752,
368834,
369228,
369441,
369449,
370116,
371474,
371481,
373697,
373719,
373847,
374078,
374435,
374464,
374843,
383324,
383360,
383966,
392857,
392975,
394360,
394374,
394510,
394511,
396837,
397345,
397944,
399955,
400560,
403055,
403343,
403572,
403581,
404081,
408240,
426100,
435099,
435346,
435530,
435562,
436301,
440690,
440692,
440693,
463400,
464254,
1221546,
1221547,
1221548,
1221669,
1224336,
1224361,
1224687,
1235103,
1236672,
1236673,
1308969,
},
["Contrôleur de familier errant"] = {
319762,
},
["ForceCast: Conversation 1 [DNT]"] = {
319763,
},
["Conversation 1 [DNT]"] = {
319764,
},
["Œil du Geôlier : ajouter des points"] = {
319766,
319769,
335346,
335348,
335350,
335352,
335353,
340449,
343018,
345040,
345049,
345603,
347464,
347465,
347466,
347467,
347468,
347469,
347470,
347471,
347472,
347473,
347474,
347475,
347476,
347477,
347478,
347479,
348182,
348183,
348594,
354832,
},
["Start Private Conversation [DNT]"] = {
319767,
},
["Appel de gelée"] = {
319776,
319777,
324459,
324490,
326247,
326248,
326273,
327062,
327063,
327064,
327067,
327068,
327224,
327228,
327229,
327230,
327232,
327581,
327584,
327585,
327586,
327587,
327597,
327598,
327599,
327600,
327603,
327604,
327605,
327608,
327609,
327612,
327613,
327614,
328663,
333417,
333418,
333419,
335514,
335517,
335524,
335525,
339209,
339210,
339211,
339217,
339218,
339219,
1255703,
1255705,
1305120,
1305121,
1305124,
},
["Consommation de gelée"] = {
319780,
},
["[DNT] Sin'dane Ping"] = {
319784,
},
["Night Warrior Charge (DNT)"] = {
319785,
},
["Empowered Visuals Only [DNT]"] = {
319810,
},
["Morsure royale"] = {
319821,
},
["Protection du grand chambellan"] = {
319823,
},
["[DNT] Play RTC: Workshop Move Out"] = {
319824,
},
["Pointe en métal"] = {
319834,
319838,
331554,
331558,
331562,
},
["[DNT] Credit - Banner Interact"] = {
319839,
},
["[DNT] Credit - Zara'thik War Banner"] = {
319841,
},
["Ping Breach Controller"] = {
319842,
},
["Golem d'anima"] = {
319865,
},
["Royaume des morts"] = {
319874,
319887,
319897,
319900,
319902,
319909,
321226,
333626,
333627,
},
["État de Barrière d’âme"] = {
319884,
},
["Ping Breach Members"] = {
319885,
},
["Repoussement d’âme"] = {
319886,
},
["Chair ichoreuse"] = {
319889,
319890,
},
["Cristal d’anima fracturé"] = {
319892,
},
["Tainted Anima Crystal Ping"] = {
319893,
},
["Projectile de siphon d’anima corrompu"] = {
319896,
},
["Remplacement d’attaque auto"] = {
319905,
320578,
320590,
},
["Tranchage"] = {
319906,
},
["Souffle d’anima"] = {
319910,
319917,
},
["Vision de péché"] = {
319911,
},
["Horreur désagrégée"] = {
319916,
},
["Désagrégation d’abomination"] = {
319920,
319921,
320075,
320391,
320392,
320393,
320406,
321959,
},
["PvP Mechanic Purge Debuffs"] = {
320265,
},
["Téléportation de miroir : sanctuaire du Fou"] = {
319932,
},
["Transformation du cristal d’anima souillé"] = {
319933,
},
["[DNT] Teleport: Dredhaven"] = {
319934,
},
["Nuage infectieux"] = {
319935,
319938,
323480,
323481,
330972,
330973,
331483,
331484,
331485,
331502,
333482,
333485,
333486,
345245,
},
["Projection d’anima"] = {
319937,
323728,
334079,
339346,
343415,
},
["Dans le rôle de Gul’dan"] = {
319945,
},
["Test Jump Up"] = {
319946,
},
["Grashaal Ride [DNT]"] = {
319948,
},
["Teleport to Balcony [DNT]"] = {
319950,
},
["Tempête de shurikens améliorée"] = {
319951,
},
["Void Control <NYI>"] = {
319953,
},
["Reverse Cast Ride Seat 2"] = {
319955,
320318,
},
["Écroulement de chair"] = {
319956,
},
["[DNT] Diffuse Flower"] = {
319961,
},
["Mirror Teleport: The Shrouded Asylum - 1b"] = {
319963,
},
["Démarrer"] = {
319964,
341823,
},
["Destruction minérale"] = {
319965,
},
["Désagrégation frénétique"] = {
319966,
363027,
363028,
},
["[DNT] Collect Rune of Adroit Ingenuity"] = {
319967,
},
["Contrôleur du trésor"] = {
319968,
},
["[DNT] Ping Plague Deviser to Say Goodbye (First Location)"] = {
319971,
},
["Fleur à diffusion"] = {
319972,
},
["Conçu pour la guerre"] = {
319973,
332841,
332842,
},
["Obscurité persistante"] = {
319978,
},
["Face au danger"] = {
319982,
325068,
325437,
372126,
372127,
},
["Convenances du désert"] = {
319983,
333218,
333221,
333251,
},
["Viscère de l’âme"] = {
319984,
},
["Annulation de l’attaque à distance"] = {
319985,
},
["Attribution de butin"] = {
319986,
319988,
319989,
327197,
357674,
357675,
357681,
368570,
368575,
368589,
374076,
377468,
377515,
377571,
377721,
377757,
377905,
456076,
1232106,
},
["Morsure fétide"] = {
319994,
323885,
},
["Anima crépitant"] = {
319995,
320006,
},
["Drum Cosmetic"] = {
319999,
},
["Enchaînement sinistre"] = {
320002,
},
["Incision"] = {
320007,
320019,
320465,
1237166,
1237167,
1237267,
1250379,
},
["Choc putride"] = {
320018,
},
["Skeletal Archer Cosmetics"] = {
320024,
},
["[DNT] Cosmetic Boss Channel"] = {
320025,
},
["Réanimé"] = {
320026,
},
["Death's Door (DNT)"] = {
320027,
338598,
},
["Exit Torghast (DNT)"] = {
320030,
},
["Treasure Key Placeholder"] = {
320031,
320032,
},
["Flamme de la connaissance"] = {
320033,
},
["Contrecoup agonisant"] = {
320035,
},
["Barrière nécromantique"] = {
320036,
},
["Charogne pestiférée"] = {
320040,
},
["Illusion scintillante"] = {
320041,
320071,
320077,
320078,
320098,
320134,
320773,
320776,
},
["[DNT] Anima Barrier"] = {
320042,
},
["[DNT] Barrier Periodic"] = {
320044,
},
["Assimilation d’anima"] = {
320046,
},
["[DNT] Anima Missile"] = {
320047,
357133,
357134,
},
["Pouvoir de la guerrière de la Nuit"] = {
320049,
349949,
355270,
355442,
},
["Monitor"] = {
320054,
},
["Écoulement toxique"] = {
320062,
320066,
320068,
329603,
},
["Guérison de la guerrière de la Nuit"] = {
320064,
349951,
355273,
},
["Return [DNT]"] = {
320073,
338859,
339077,
339078,
339082,
339083,
339084,
339085,
339086,
339087,
339088,
339089,
1241968,
},
["Oribos - Portail entre les étages - Montée - Nord"] = {
320074,
},
["Portail : étages d’Oribos"] = {
320076,
},
["Barbillon fantaisiste"] = {
320081,
},
["Portal: Oribos Floors - Down"] = {
320082,
},
["Oribos - Portail entre les étages - Descente - Nord"] = {
320083,
},
["Shandris Joins (DNT)"] = {
320086,
},
["Tyrande Joins (DNT)"] = {
320087,
},
["[DNT] Paragon Shield Channel"] = {
320088,
},
["Téléportation : zone A"] = {
320089,
},
["Vortex d’acier"] = {
320091,
320094,
320095,
324082,
},
["Grande corne du cerf runique"] = {
320092,
320096,
},
["Sang et gloire"] = {
320102,
320112,
320114,
320287,
},
["Guide des âmes"] = {
320108,
320118,
},
["Ramasser la clé"] = {
320109,
355288,
355290,
355293,
},
["Forme de brume"] = {
320116,
324599,
329413,
},
["Déplacement des personnages-joueurs vers l’arène"] = {
320117,
320315,
320316,
320330,
},
["Gelée injectée"] = {
320121,
320128,
320129,
332581,
},
["La magie nous entoure"] = {
320122,
},
["Appel d’alliés brumeux"] = {
320123,
320131,
},
["[DNT] Spell Visual - Necro Casting"] = {
320124,
},
["[DNT] Has Spear"] = {
320126,
},
["Jet de gelée"] = {
320135,
333921,
458610,
},
["Jet de vase"] = {
320138,
320159,
320161,
320163,
320367,
320368,
320369,
320373,
320375,
343667,
343668,
343669,
343670,
343671,
470277,
1291914,
},
["Damnation diabolique !"] = {
320141,
320142,
},
["Attraper la lance"] = {
320146,
},
["Charme féérique"] = {
320148,
},
["PvP Mechanic Dueling Ring Area Trigger"] = {
320149,
},
["[DNT] Flavor Area Trigger"] = {
320151,
},
["Portail : Oribos"] = {
320160,
344597,
344598,
359102,
359473,
},
["État de gloire"] = {
320165,
},
["Portail : sanctum de Sylvarden"] = {
320166,
},
["Lancer de scie circulaire"] = {
320168,
326523,
326536,
},
["Summon Garrick - Combat Training (DNT)"] = {
320175,
},
["Œil du Geôlier : invocation d’un molosse d’ombre maléfique"] = {
320176,
},
["Spores nocives"] = {
320179,
320180,
320182,
324118,
333136,
341993,
342022,
1215628,
1215630,
1215636,
},
["Œil du Geôlier : invocation d’un factionnaire antrelige"] = {
320181,
},
["Perte d’éclat"] = {
320185,
320188,
320234,
},
["Œil du Geôlier : invocation d’un traqueur antrelige"] = {
320189,
},
["Œil du Geôlier : invocation d’un tisse-âme antrelige"] = {
320190,
},
["Œil du Geôlier : invocation d’un garde antrelige"] = {
320191,
},
["Œil du Geôlier : invocation d’un inquisiteur antrelige"] = {
320192,
},
["Œil du Geôlier : invocation d’un entraveur antrelige"] = {
320193,
},
["[DNT] Cosmetic Kyrian Melee Periodic"] = {
320194,
},
["Œil du Geôlier : invocation d’un garde sombre antrelige"] = {
320195,
},
["[DNT] Cosmetic Kyrian Melee Faked Attack"] = {
320198,
},
["[DNT] Cosmetic Kyrian Melee Faked Combo"] = {
320199,
},
["Aiguille de suture"] = {
320200,
334487,
},
["Œil du Geôlier : invocation du dispensateur de mort Ankoros"] = {
320201,
},
["Œil du Geôlier : invocation de Grallox"] = {
320202,
},
["Œil du Geôlier : invocation de l’intercepteur Blieforn"] = {
320203,
},
["Summon Garrick - (STM)"] = {
320211,
},
["Nécro-trait"] = {
320214,
339223,
342358,
1254433,
},
["Gormelin explosif"] = {
320215,
},
["Évocation"] = {
320218,
424354,
},
["Checking Main Ability Used (DNT)"] = {
320220,
},
["Tutorial - Check Resource"] = {
320222,
},
["Tutorial - Player Has Enough Points (DNT)"] = {
320223,
},
["Enveloppe épuisée"] = {
320227,
},
["Dissolution du cocon"] = {
320228,
320231,
},
["Dispositif explosif"] = {
320230,
320232,
},
["Aggro Ping [DNT]"] = {
320233,
},
["Apparition de dévoreur"] = {
320236,
320237,
331258,
366138,
368559,
},
["Stacking Test 1"] = {
320238,
},
["[DNT] Kill Mor'Bitan -- AOE"] = {
320239,
},
["Stacking Test 2"] = {
320240,
},
["[DNT] Remove Phaestus"] = {
320242,
},
["Gelée suintante"] = {
320243,
320255,
320256,
320263,
320282,
320283,
320290,
320312,
320778,
343918,
},
["La frappe finale"] = {
320245,
347594,
},
["Combat Pt 2 Base Tutorial - Point System Start"] = {
320246,
},
["Combat Tutorial Pt 2 - Ability Reminder"] = {
320247,
},
["Combat Tutorial Pt 2 - Clear Tutorials"] = {
320250,
},
["Combat Tutorial Pt 2 - Point Usage Reminder"] = {
320251,
},
["Combat Tutorial Pt 2 - Tutorial Finished"] = {
320260,
},
["Comment Ping Vashj"] = {
320270,
},
["Displacement Trap DEBUG"] = {
320271,
320275,
},
["Transfert spectral"] = {
320272,
320277,
320278,
333222,
345701,
},
["Paul's Test Spell"] = {
320273,
},
["Check Player Class, Change Trigger (DNT)"] = {
320274,
},
["Barre d’énergie de Sang et gloire"] = {
320276,
},
["Dynamisation de Sang et gloire (temps de recharge)"] = {
320279,
},
["Transfert de masse"] = {
320281,
},
["Tutorial - Check Combo Points"] = {
320284,
},
["Écrasement de gelée"] = {
320285,
343673,
},
["Écraser la gelée"] = {
320286,
320777,
343674,
344002,
},
["Tenir la lanterne d’anima"] = {
320288,
329000,
333398,
},
["Rogue - Eviscerate Proc (DNT)"] = {
320289,
},
["Harmonie avec la mort"] = {
320293,
320294,
342360,
},
["Apparition de runes"] = {
320295,
376722,
},
["Aigreur rémanente"] = {
320297,
356975,
},
["Os suintants"] = {
320298,
320304,
320308,
320309,
},
["Trait nécromantique"] = {
320300,
},
["Champ onirique"] = {
320302,
370062,
},
["Lance de Kalliope"] = {
320311,
},
["Colère ravalée"] = {
320313,
},
["Limon revitalisant"] = {
320319,
},
["Poussière de chance"] = {
320322,
320401,
},
["Comment Ping Helpers"] = {
320323,
},
["Garrick Charge to Dest (DNT)"] = {
320324,
},
["Charge Check (DNT)"] = {
320325,
320595,
320597,
},
["Onde explosive déplacée"] = {
320326,
320327,
320329,
320723,
320727,
320730,
324090,
},
["Refouler"] = {
320333,
},
["Ping - Ardenweald Approach"] = {
320339,
},
["Warrior - Charge Proc (DNT)"] = {
320340,
320344,
},
["Extraction de masse"] = {
320341,
},
["Réveil de création"] = {
320358,
334612,
348371,
},
["Ébranlement amélioré"] = {
320361,
},
["Ichor d’embaumement"] = {
320363,
320365,
320366,
327664,
334476,
},
["[DNT] Upstairs"] = {
320371,
355555,
},
["[DNT] Downstairs"] = {
320372,
355556,
},
["Protection améliorée (NYI)"] = {
320383,
},
["Combat Tutorial Pt 2 - Rage (DNT)"] = {
320385,
},
["Glaives rebondissants"] = {
320386,
},
["Glaive parfaitement équilibré"] = {
320387,
},
["Combat Tutorial Pt 2 - Rage Reminder"] = {
320388,
},
["[DNT] Stewards Riding Bron"] = {
320389,
320395,
320396,
320399,
},
["Slam Check (DNT)"] = {
320394,
},
["Sous une couche de gelée."] = {
320400,
},
["[DNT] Right Chains"] = {
320403,
},
["Ping Passenger 2"] = {
320404,
},
["[DNT] Left Chains"] = {
320410,
},
["[DNT] Chain Ping"] = {
320411,
320414,
},
["Fragments du chaos"] = {
320412,
},
["Regard meurtrier"] = {
320415,
1268713,
},
["Chemin embrasé"] = {
320416,
},
["Sigil de supplice amélioré"] = {
320418,
},
["Ruée du chaos"] = {
320421,
427793,
428160,
428393,
},
["Ping - Whisper Vyn"] = {
320423,
},
["Déblaiement des débris"] = {
320425,
320426,
},
["Traînée lumineuse"] = {
320427,
},
["Ping - Bone Growth"] = {
320432,
},
["Utilisation du catalyseur"] = {
320433,
},
["Ping - Angier"] = {
320434,
},
["Ping - Xennir"] = {
320435,
},
["Ping - Wig'nit"] = {
320436,
},
["Ping - Guard Talk"] = {
320454,
320855,
},
["Section des tendons"] = {
320463,
323793,
},
["Puits d’ombre"] = {
320464,
320571,
320573,
320574,
345931,
},
["_JKL - Spell Visual Scene Script Test"] = {
320469,
},
["Apparition de leviers"] = {
320471,
376655,
1283771,
},
["Levier"] = {
320475,
320477,
324356,
324373,
408503,
418471,
418472,
418473,
1283775,
1283776,
},
["Griffes corrodées"] = {
320512,
},
["Pointes déchirantes"] = {
320517,
320518,
320519,
338959,
338960,
338963,
345754,
345755,
},
["Fléau affaiblissant"] = {
320529,
320542,
},
["[DNT] Hold Broom"] = {
320533,
},
["Anguille sous roche"] = {
320559,
},
["AICast: Hollow Rock Disguise [DNT]"] = {
320565,
},
["Skip Engine of Nalak'sha Scenario [DNT]"] = {
320570,
},
["Skip Halls of Origination Scenario [DNT]"] = {
320572,
},
["[DNT] Summon Trigger"] = {
320575,
},
["Limon anéantissant"] = {
320576,
328762,
},
["Avantages d’avoir Tête-de-Caillasse pour ami"] = {
320577,
},
["Lâchez-moi (descendre)"] = {
320579,
339199,
},
["Create Light Snack [DNT]"] = {
320581,
},
["Charge Knockback (DNT)"] = {
320583,
320585,
320605,
320767,
},
["[DNT] Spell Visual - Necromancer Channeling"] = {
320584,
336780,
},
["Plumes de volion"] = {
320588,
},
["Lancer de chair"] = {
320589,
325469,
326745,
334747,
336158,
338653,
338939,
},
["Nuée d’ennemis"] = {
320592,
427024,
},
["Relent écœurant"] = {
320596,
320697,
320699,
320700,
441097,
441116,
441126,
441130,
},
["Dans le rôle de Kil’jaeden"] = {
320599,
},
["Grognement exaspérant"] = {
320602,
},
["Dans le rôle d’Argus l’Annihilateur"] = {
320603,
},
["Combat Pt 2 DOT Tutorial (DNT)"] = {
320604,
},
["Aggro Radius Check (DNT)"] = {
320606,
320649,
320705,
320741,
320766,
328550,
},
["Proper Attack Check (DNT)"] = {
320607,
},
["Ranged - Root (DNT)"] = {
320608,
},
["Check Corruption DoT (DNT)"] = {
320609,
},
["Tourbillon fracassant"] = {
320611,
320617,
},
["Décrépitude"] = {
320613,
320615,
},
["Gavage de sang"] = {
320614,
320630,
},
["Siphon de gelée"] = {
320616,
320618,
320619,
320620,
320627,
341080,
},
["Combat Pt 2 DoT Tutorial"] = {
320622,
320625,
320626,
320629,
},
["[DNT] Messana Ping 2"] = {
320623,
},
["[DNT] Messana Ping 3"] = {
320624,
},
["Éruption putride"] = {
320631,
},
["Laser de la nécropole"] = {
320632,
},
["Slime Siphon - Spawn Nodules"] = {
320633,
},
["Invocation d’une infection fragmentée"] = {
320634,
},
["Liens vengeurs"] = {
320635,
},
["Gaz fétide"] = {
320637,
320646,
328146,
},
["Cascade de cendres"] = {
320638,
320648,
320650,
},
["Stupéfaction !"] = {
320640,
},
["Révélation !"] = {
320641,
441796,
441932,
448309,
1231279,
},
["Combo violent"] = {
320644,
},
["Check Shadow Word: Pain DoT (DNT)"] = {
320652,
},
["Invocation de Reldorn"] = {
320653,
},
["Mobilité"] = {
320658,
321467,
},
["Outils de Niya : bardanes"] = {
320659,
},
["Outils de Niya : poison"] = {
320660,
},
["Outils de Niya : plantes"] = {
320662,
},
["Secouez-moi !"] = {
320669,
},
["Moisson en chaîne"] = {
320674,
320748,
320749,
320751,
320752,
320762,
337054,
368583,
376034,
376036,
376037,
376038,
376039,
376045,
376047,
376048,
376055,
},
["Decal Test - LIA - DO NOT USE"] = {
320675,
},
["Détermination de Xandria"] = {
320677,
320680,
},
["Ping Reldorn"] = {
320681,
320682,
320683,
321055,
321288,
},
["Portal Down Visual"] = {
320684,
},
["Épuisement de la brèche"] = {
320686,
},
["Patrouille véloce"] = {
320687,
321527,
},
["Harvest Thoughts"] = {
320689,
320690,
},
["Bird Cave Personal Phase SHift"] = {
320691,
},
["Start Conversation and Fight"] = {
320694,
},
["Xav"] = {
320695,
},
["Griffe d’os"] = {
320696,
},
["Téléporteur de la bibliothèque"] = {
320698,
325099,
},
["Ressource d’anima"] = {
320704,
320712,
},
["Bannière de guerre vicieuse"] = {
320707,
320709,
320716,
332736,
347629,
347630,
},
["Set Clear Skies DEBUG (DNT)"] = {
320713,
},
["Set Medium Fog DEBUG (DNT)"] = {
320714,
},
["Appétit sanglant"] = {
320717,
},
["Shaman - Melee Checker (DNT)"] = {
320719,
},
["Mort par étincelles"] = {
320721,
},
["[DNT] Void Chest Effect"] = {
320725,
},
["Exhumation colossale"] = {
320726,
},
["Comité d’accueil en mouvement"] = {
320731,
320808,
321180,
},
["Annuler Comité d’accueil en mouvement"] = {
320733,
320809,
321181,
321182,
},
["Knockback (DNT)"] = {
320735,
},
["Lancer CTR : Le grand méchant Drust arrive"] = {
320742,
320743,
},
["Afflux terrestre"] = {
320746,
320747,
320756,
344478,
},
["Ping Garrick Check Finish (DNT)"] = {
320757,
},
["Vague de mana"] = {
320763,
1217525,
},
["Quest Interact Visual"] = {
320764,
},
["Check Moonfire DoT (DNT)"] = {
320769,
},
["Fureur incontrôlée"] = {
320770,
343006,
},
["Éclat glacial"] = {
320771,
},
["[DNT] Ritual Tower Personal Phase"] = {
320781,
},
["Invocation de cristal de puissance"] = {
320787,
326899,
},
["Étau du froid"] = {
320788,
320790,
323730,
357298,
397385,
},
["Écureuil-bombe mécanique"] = {
320793,
320825,
320830,
},
["9.0 Carry Maldraxxus Barrel"] = {
320796,
},
["Escort Spawn Safety"] = {
320797,
},
["Porter des débris"] = {
320799,
},
["Rôdeur des marges"] = {
320800,
320820,
},
["Griffe famélique"] = {
320803,
},
["Bombe-écureuil expérimentale"] = {
320804,
320811,
320823,
},
["Frappe lunulaire"] = {
320805,
},
["Quest Tracker Gallath"] = {
320810,
},
["[DNT] Broker Channel on Cage"] = {
320812,
},
["Burning Cataclysm"] = {
320817,
},
["Ultime marché"] = {
320822,
},
["Main du Vide"] = {
320824,
320826,
},
["Quest Tracker Renavyth"] = {
320828,
},
["Check Pet (DNT)"] = {
320833,
},
["Hyperharmonisation d’anima"] = {
320838,
},
["Equip Saw + Mace"] = {
320841,
},
["Barrage aérien de poulet-fusée"] = {
320844,
321011,
321061,
},
["Quest Tracker Phantoriax"] = {
320845,
},
["Apprendre Porte des ombres"] = {
320846,
},
["Quest Tracker Indri"] = {
320850,
},
["Apprendre Apprivoiser une bête"] = {
320852,
},
["Frappe dirigée"] = {
320854,
},
["Tas de cadavres"] = {
320857,
321108,
334119,
334182,
335007,
335008,
1287896,
},
["Apprendre des techniques de chasseur"] = {
320858,
},
["Heurt impie"] = {
320859,
},
["Don't See Kee-La (DNT)"] = {
320867,
},
["Dictionnaire horrifique"] = {
320868,
320964,
},
["Lanières teintées de Lumière"] = {
320869,
},
["Focalisation résonnante rapide"] = {
320870,
321008,
},
["Zèle du vandale"] = {
320871,
321152,
},
["Réserve rapide"] = {
320872,
321153,
},
["Lanterne incendiaire"] = {
320873,
},
["Bénédiction de prêtre déchu"] = {
320874,
350068,
},
["Litanie dévorante"] = {
320875,
},
["Retour de flammes sacrées"] = {
320876,
},
["Marque de protection vertueuse"] = {
320877,
321168,
},
["Pierre infernale sacrée"] = {
320878,
321171,
},
["Dévoreur d’idées"] = {
320879,
},
["Roue de la douleur"] = {
320880,
},
["Fluorite de sadisme"] = {
320881,
321179,
},
["Tisonniers mentaux incandescents"] = {
320882,
},
["Sac de rats morts"] = {
320883,
},
["Impulseur"] = {
320884,
},
["Impulsion modifiée"] = {
320885,
},
["Cathartige"] = {
320886,
321197,
},
["Psaume de délivrance"] = {
320887,
336165,
336167,
351631,
391316,
391318,
391320,
},
["Exploseur mental"] = {
320888,
},
["Journal des songes nécrotiques"] = {
320889,
},
["Portefeuille psychique"] = {
320890,
},
["Commandement de contagion"] = {
320891,
},
["Ficelles du marionnettiste"] = {
320892,
},
["Encensoir de cruauté"] = {
320893,
},
["Poignes d’anima"] = {
320894,
},
["Écharpe épaisse en toile de jute"] = {
320895,
},
["Linceul enchanté"] = {
320896,
},
["Couverture chaude"] = {
320897,
321286,
},
["Parchemin du chercheur"] = {
320898,
321629,
},
["Graisse pour baguette"] = {
320899,
},
["Lentille du Pandémonium"] = {
320900,
},
["Chapeau lestemage"] = {
320901,
321634,
},
["Gravure de bombardier"] = {
320902,
},
["Invitation au chaos"] = {
320903,
321661,
321665,
321667,
},
["Écaille-de-mana"] = {
320904,
},
["Prisme de saphir"] = {
320905,
},
["Parchemin d’explosition"] = {
320906,
321594,
},
["Miroir parfaitement poli"] = {
320907,
},
["Âme glacée d’ensorceleur"] = {
320908,
},
["Enseignements surnaturels"] = {
320909,
},
["Bouclier de constellation"] = {
320910,
321417,
},
["Médaillon résolu"] = {
320911,
},
["Flasque de Tundrid"] = {
320912,
},
["Chaussettes calorifères"] = {
320913,
},
["Sablier de chronomancien"] = {
320914,
},
["Glaçon macabre"] = {
320915,
333393,
348007,
},
["Protection de Triune"] = {
320916,
333373,
},
["Octachore en bouteille"] = {
320917,
},
["Échos d’Élisande"] = {
320919,
},
["Paradoxe du briseur temporel"] = {
320920,
356346,
},
["Bandelettes en étoffe runique"] = {
320921,
},
["Griffonnages du magicien fou"] = {
320922,
},
["Détecteur de pulsation arcanique"] = {
320923,
},
["Fil de tisse-cosmos"] = {
320924,
},
["Lame dimensionnelle"] = {
320925,
321706,
330766,
},
["Art du mage de transfert"] = {
320926,
},
["Diamant nébuleux"] = {
320927,
},
["Effigie chaotique"] = {
320928,
322214,
},
["Chevalière sombre-murmure"] = {
320930,
},
["Semblance de Glouton"] = {
320931,
},
["Marque d’emprunt de puissance"] = {
320932,
342824,
},
["Anti-projections"] = {
320933,
},
["Insigne de ligeroyaume"] = {
320934,
},
["Cœur d’Endereth"] = {
320935,
322326,
322335,
},
["Âme sur un plateau"] = {
320936,
322247,
322249,
},
["Torche de détonation"] = {
320937,
},
["Barbillons infernaux"] = {
320938,
},
["Fiole de dissolution"] = {
320939,
322136,
},
["Œil d’Endereth"] = {
320940,
},
["Sac vidâme"] = {
320941,
322157,
},
["Chaînes asphyxiantes"] = {
320942,
},
["Pacte de résistance"] = {
320943,
322360,
},
["Pacte des flammes infernales"] = {
320944,
},
["Pacte d’intimité infernale"] = {
320945,
322421,
},
["Baiser de témérité"] = {
320946,
},
["Cendres maudites"] = {
320947,
},
["Chaîne assoiffée"] = {
320948,
},
["Murmures du Geôlier"] = {
320949,
},
["Vermine sacrificielle"] = {
320950,
},
["Griffe d’Endereth"] = {
320951,
337038,
},
["Visage de létalité"] = {
320952,
350958,
},
["Lame courte ombreuse"] = {
320953,
},
["Résolution de Zovaal"] = {
320954,
},
["Art du passage sanguinaire"] = {
320955,
322168,
},
["Langue désincarnée"] = {
320956,
322454,
322455,
},
["Pacte du démoniste"] = {
320957,
},
["Laisse en chaîne"] = {
320968,
320969,
320970,
355583,
},
["[DNT] Ping Krexus to do RP"] = {
320971,
},
["Présence encourageante"] = {
320972,
320979,
},
["[DNT] Relocation"] = {
320977,
},
["[DNT] Ping Vashj and Draka to Leave Necropolis"] = {
320978,
},
["Forgé par les conquêtes"] = {
320982,
321243,
321245,
321248,
341266,
341268,
347578,
354495,
354501,
354503,
354506,
354508,
354512,
354513,
354611,
354618,
354621,
354622,
354623,
354624,
354627,
372882,
372883,
372884,
372885,
372886,
372887,
372888,
},
["Couleur de vertex : orange"] = {
320983,
},
["Summon Kee-La (DNT)"] = {
320984,
321015,
321016,
},
["[DNT] Hand of Courage"] = {
320987,
},
["[DNT] Summon Hand of Courage"] = {
320988,
},
["Taillade rapide"] = {
320989,
321001,
323786,
},
["Fade to Black (DNT)"] = {
320990,
321004,
406497,
},
["Élan retentissant"] = {
320991,
320999,
},
["[DNT] Found All"] = {
320992,
},
["Meditating (DNT)"] = {
320996,
},
["Summon Master Hight (DNT)"] = {
320997,
},
["Image miroir du danse-brume régalien"] = {
320998,
331591,
},
["Rempart impie"] = {
321000,
},
["Bondir en chargeant sur 5 mètres dans la direction opposée à la cible"] = {
321002,
},
["Knowledge! (DNT)"] = {
321007,
},
["Obscurité durable"] = {
321012,
},
["Brumes sanctifiées"] = {
321019,
321020,
334673,
334676,
},
["Réparation de centurion"] = {
321024,
321025,
322142,
348192,
356522,
},
["Encre paisible"] = {
321029,
},
["[DNT] Reclaim Anima Ping"] = {
321031,
},
["Annihilate [DNT]"] = {
321032,
},
["Explosion abjecte"] = {
321039,
321041,
},
["Récupération du cœur"] = {
321042,
},
["Taillade vitale"] = {
321043,
},
["Bannière de guerre assoiffée de sang"] = {
321045,
321050,
321053,
},
["Abandonner « Notre dernier combat »"] = {
321058,
},
["Annuler les vagues d’assaillants"] = {
321059,
},
["Hanging Hook Visual"] = {
321060,
},
["Péché pardonné"] = {
321063,
321070,
},
["Dans le rôle d’Azshara"] = {
321064,
},
["Bannière de guerre infrangible"] = {
321065,
321066,
321071,
},
["AI Cast - Empowering"] = {
321074,
},
["Faë nocturnes"] = {
321077,
341779,
},
["Nécro-seigneurs"] = {
321078,
341782,
},
["Venthyrs"] = {
321079,
341778,
},
["[DNT] Play Scene Placeholder"] = {
321082,
321083,
321084,
321093,
321097,
321098,
},
["Druid Ritual (DNT)"] = {
321089,
321091,
},
["Téléportation de miroir : Tombe-Vice - niveau supérieur"] = {
321092,
},
["Téléportation de miroir : Tombe-Vice - niveau inférieur"] = {
321094,
},
["Serres perforantes"] = {
321099,
},
["Bouffée de poussière au déplacement"] = {
321100,
},
["Effet de bouffée de poussière au déplacement"] = {
321101,
},
["Drainer la force vitale"] = {
321105,
},
["Recevoir la première technique"] = {
321109,
321110,
},
["Feu croisé d’essence"] = {
321111,
321112,
321115,
},
["Conversation Area"] = {
321118,
},
["OLD DO NOT USE [DNT]"] = {
321121,
},
["Que l’acte 7 commence !"] = {
321122,
322676,
},
["Âme brisée"] = {
321127,
340784,
340786,
344919,
1226493,
1296107,
},
["Senthii clear out Ping [DNT]"] = {
321128,
},
["Tuer G’huun"] = {
321129,
},
["Lancer d’organes"] = {
321130,
321131,
},
["Ember Court - Scenario - Group Queue [DNT]"] = {
321137,
},
["Ember Court - Scenario - Teleport Out [DNT]"] = {
321138,
},
["Coup ralentissant"] = {
321141,
},
["Kill Credit - Wig'nit Location"] = {
321142,
},
["Que l’acte 6 commence !"] = {
321143,
321145,
},
["G'huun Fight ongoing [DNT]"] = {
321144,
},
["DNT - TEST PvP UPGRADE SPELL"] = {
321146,
},
["Summon Meredy + Cole (DNT)"] = {
321147,
321148,
321149,
},
["Luminosité incendiaire"] = {
321155,
321156,
},
["Kill Credit - Command Lattice"] = {
321157,
},
["Receive Ice Mote - (DNT)"] = {
321160,
},
["Grille laser"] = {
321161,
323201,
},
["Art de la guérison fantasmatique"] = {
321162,
},
["Freezing Trap Override (DNT)"] = {
321163,
},
["Heurt déferlant"] = {
321166,
},
["Activation Taxi 01"] = {
321169,
},
["Freezing Trap Ping (DNT)"] = {
321170,
},
["Summon Ralia + Stalker (DNT)"] = {
321174,
321175,
321176,
},
["Appel du familier 2"] = {
321186,
},
["Cancel Summon Aura (DNT)"] = {
321187,
},
["Rat de l’Antre mort"] = {
321189,
362524,
362554,
362555,
},
["[DNT] Dummy Reverse Missile"] = {
321190,
},
["[DNT] Event Placeholder"] = {
321191,
},
["Maintien d’invocation : Reldorn"] = {
321193,
},
["Transport d’abomination"] = {
321194,
},
["Expulsion de gelée"] = {
321195,
321209,
321210,
473924,
473925,
473927,
},
["Feindre la mort permanent (vol)"] = {
321196,
365932,
},
["Courage par procuration"] = {
321198,
},
["Délesté"] = {
321199,
},
["Cancel G'huun Exclusion Aura [DNT]"] = {
321202,
},
["Update Happiness [DNT]"] = {
321205,
},
["Sucs digestifs"] = {
321208,
322156,
1302319,
},
["[DNT] Curator Vehicle"] = {
321211,
322005,
},
["Illusion marquante"] = {
321212,
},
["[DNT] Name Override"] = {
321214,
},
["Réveil des ténèbres"] = {
321215,
321216,
321229,
321231,
},
["Contagion rapide"] = {
321217,
321224,
321228,
344566,
},
["Dissolve Aura"] = {
321219,
},
["[DNT] Summon Pelagos"] = {
321221,
321222,
326276,
326531,
326905,
355095,
355096,
362013,
362015,
363664,
},
["Porter de l’anima de Tirna Vaal"] = {
321223,
},
["Nuage d’acide"] = {
321225,
321227,
462283,
},
["Limon coagulant"] = {
321230,
321246,
321447,
323130,
333743,
333747,
},
["Crochets de suspension"] = {
321232,
321903,
},
["Ingestion"] = {
321235,
354890,
367489,
367494,
367496,
377184,
377187,
377222,
378764,
411858,
411859,
445794,
445795,
453865,
453938,
453939,
453940,
459285,
459286,
459419,
459428,
461408,
473662,
1222244,
1222307,
1222383,
1233011,
1233012,
1234565,
1235157,
1235158,
1235426,
1235556,
1235563,
1235589,
1235632,
1235636,
1237204,
1237217,
1237218,
1237232,
1237233,
1242769,
1242770,
1251766,
1261710,
1263995,
1263997,
1299588,
},
["Porter un tonneau de gelée orange en étant agenouillé"] = {
321236,
},
["Porter un tonneau de gelée orange et le verser"] = {
321237,
},
["[DNT] Summon Dredger"] = {
321239,
321252,
},
["Porter un tonneau vide et s’agenouiller"] = {
321241,
},
["Ultime moisson"] = {
321247,
321253,
321258,
327241,
327242,
327243,
333635,
333768,
333770,
},
["Champ d’anima"] = {
321256,
321336,
323791,
323792,
324388,
324392,
328135,
333153,
345535,
345536,
345589,
348473,
},
["Dans le rôle de D.A.M.E"] = {
321261,
},
["Floraison acérée"] = {
321263,
321300,
321301,
321302,
321303,
321304,
321305,
321306,
321307,
321308,
321515,
},
["Invocation d’huile visqueuse"] = {
321265,
},
["Nécro-dissolution"] = {
321266,
344898,
350114,
1285693,
1296477,
1312046,
},
["Contagion figée"] = {
321268,
328175,
333737,
340271,
340273,
},
["Victimes collatérales de la peste"] = {
321272,
},
["[DNT] Ping Flying Captive"] = {
321273,
},
["Infection rapide"] = {
321275,
321976,
331966,
331967,
340225,
340227,
340355,
340356,
340357,
340358,
},
["Bile figée"] = {
321279,
321521,
},
["Expulsion figée"] = {
321280,
321282,
322369,
},
["Tir rapide amélioré"] = {
321281,
},
["Heurt figé"] = {
321285,
},
["Entraînement sur cible"] = {
321287,
376456,
376457,
},
["Mot de pouvoir : Câlin"] = {
321289,
},
["Bombe de feu de brousse améliorée"] = {
321290,
},
["Mort et folie"] = {
321291,
321973,
322098,
390628,
},
["Boule de lumière"] = {
321296,
},
["Yeux de la Bête"] = {
321297,
},
["Chain Harvest"] = {
321310,
321311,
},
["Étrange excroissance"] = {
321313,
},
["Noir"] = {
321314,
},
["Carton d’invitation : baronne Vashj"] = {
321317,
321546,
},
["Injection de gelée"] = {
321318,
321319,
321320,
329110,
333531,
333532,
333534,
335641,
341108,
341109,
341110,
358234,
358235,
358236,
},
["Heurt de pestilence"] = {
321321,
},
["Discover: Honor 1 [DNT]"] = {
321322,
},
["[DNT] Play RTC"] = {
321323,
353985,
420674,
420688,
431832,
},
["Rayon de l’étrange excroissance"] = {
321325,
},
["Select: Honor 1 [DNT]"] = {
321327,
},
["Unselect: Honor 1 [DNT]"] = {
321328,
},
["Lancer de cadavre"] = {
321331,
321863,
324443,
342787,
},
["Téléportation vers Tombe-Vice"] = {
321332,
338221,
},
["Update Spawns (Choices) [DNT]"] = {
321333,
},
["Chancre des assemblages"] = {
321339,
423851,
},
["Scout-o-Matic Ping (DNT)"] = {
321340,
},
["Gor'groth Scene (DNT)"] = {
321342,
326626,
},
["Vent de taille"] = {
321344,
},
["Puissance du moissonneur"] = {
321345,
321347,
321348,
},
["Brume absorbante"] = {
321349,
321723,
321724,
},
["Déguisement mimétique"] = {
321350,
321359,
361096,
361102,
361103,
361104,
361105,
361106,
361107,
361108,
361111,
361112,
361113,
361114,
361115,
361116,
361117,
365624,
365634,
365662,
},
["I am the Prince of Parties [DNT]"] = {
321351,
},
["Clear: Party Leader Aura [DNT]"] = {
321353,
},
["Make Me: Party Leader [DNT]"] = {
321354,
},
["Cellule d’anima"] = {
321357,
348100,
354267,
355590,
355678,
355680,
355681,
356051,
356052,
356053,
357921,
359510,
359511,
359512,
},
["Focalisation magique"] = {
321358,
321363,
334180,
},
["Orbes de mort"] = {
321360,
},
["Orbe nécrotique"] = {
321362,
321372,
321373,
321399,
},
["Barrage cramoisi"] = {
321364,
321365,
321366,
},
["Recharger l’anima"] = {
321367,
324046,
327280,
327416,
},
["Égide glaciale"] = {
321368,
321370,
321754,
321755,
},
["Quête lancée"] = {
321376,
},
["Cercle de prière"] = {
321377,
321379,
},
["Invocation d’un crochet de suspension"] = {
321400,
},
["Explosion gloutonne"] = {
321401,
},
["Congestion"] = {
321402,
334653,
457359,
457388,
1217381,
1217383,
1220890,
1220891,
},
["Renaissance impie"] = {
321403,
},
["Explosion virulente"] = {
321406,
329200,
329855,
329952,
},
["[DNT] Conversation 01"] = {
321407,
321408,
},
["[DNT] Force Conversation"] = {
321409,
},
["Crochet de récolte"] = {
321410,
330485,
330490,
330492,
330493,
330497,
330518,
},
["[DNT]Abom Visual"] = {
321412,
},
["Feindre la mort permanent (étourdi, impossible à pister, insensible, anima du Bastion)"] = {
321414,
},
["Idées claires améliorées"] = {
321420,
},
["Player Choice Window: Guests of Honor [DNT]"] = {
321421,
},
["Send Invitation: Honor 1 [DNT]"] = {
321424,
},
["Ingénierie parfaite"] = {
321427,
},
["Intuition du magicien fou"] = {
321433,
},
["Lancer de Crassouille"] = {
321434,
},
["More Wings: Area Trigger Dummy"] = {
321437,
},
["Nova d’anima"] = {
321438,
346251,
},
["[DNT] Collect Lucent Heart"] = {
321440,
},
["Protection cramoisie"] = {
321441,
},
["Agenda des festivités de Témel"] = {
321443,
},
["Intelligence du magicien fou"] = {
321445,
},
["9.0 Bastion - Steward Workshop - More Wings Dummy Aura"] = {
321449,
},
["Player Choice Window: Guests [DNT]"] = {
321451,
343884,
},
["Player Choice Window: Amenities [DNT]"] = {
321452,
},
["Player Choice Window: Decorations [DNT]"] = {
321454,
},
["Player Choice Window: Entertainment [DNT]"] = {
321455,
},
["Player Choice Window: Refreshments [DNT]"] = {
321456,
},
["Player Choice Window: Security [DNT]"] = {
321457,
},
["Ingénierie défectueuse"] = {
321459,
},
["Send Invitation: Honor 2 [DNT]"] = {
321462,
},
["Send Invitation: Honor 3 [DNT]"] = {
321463,
},
["Send Invitation: Honor 4 [DNT]"] = {
321464,
},
["Send Invitation: Honor 5 [DNT]"] = {
321465,
},
["Send Invitation: Honor 6 [DNT]"] = {
321466,
},
["Entraves de lien"] = {
321468,
321469,
},
["Déphaseur dimensionnel défectueux"] = {
321470,
},
["Devinettes"] = {
321471,
336499,
},
["[DNT] Dummy Ping Kleia"] = {
321472,
},
["[TEMP] Teleport to Maldraxxus"] = {
321475,
334190,
},
["Pélagos est proche"] = {
321477,
},
["Invocation de Pélagos"] = {
321478,
321782,
363242,
363243,
363678,
363679,
363680,
},
["Discover: Honor 2 [DNT]"] = {
321479,
},
["Discover: Honor 3 [DNT]"] = {
321480,
},
["Discover: Honor 4 [DNT]"] = {
321481,
},
["Discover: Honor 5 [DNT]"] = {
321482,
},
["Discover: Honor 6 [DNT]"] = {
321483,
},
["Carton d’invitation : dame Baie-de-Lune"] = {
321484,
321551,
},
["Carton d’invitation : la comtesse"] = {
321485,
321584,
},
["Carton d’invitation : Mikanikos"] = {
321486,
321555,
},
["Carton d’invitation : invité d’honneur 5"] = {
321487,
},
["Carton d’invitation : invité d’honneur 6"] = {
321488,
},
["Select: Honor 2 [DNT]"] = {
321490,
},
["Select: Honor 3 [DNT]"] = {
321491,
},
["Select: Honor 4 [DNT]"] = {
321492,
},
["Select: Honor 5 [DNT]"] = {
321494,
},
["Select: Honor 6 [DNT]"] = {
321495,
},
["Unselect: Honor 2 [DNT]"] = {
321496,
},
["Unselect: Honor 3 [DNT]"] = {
321497,
},
["Unselect: Honor 4 [DNT]"] = {
321498,
},
["Unselect: Honor 5 [DNT]"] = {
321499,
},
["Unselect: Honor 6 [DNT]"] = {
321500,
},
["Sac à dos de Pélagos"] = {
321501,
},
["Fantasmes"] = {
321504,
321506,
321517,
332153,
332155,
},
["Délai de crochet de suspension"] = {
321509,
},
["Herbes revigorantes"] = {
321510,
},
["Marchandises inter-royaume"] = {
321512,
},
["Bombe larvaire"] = {
321514,
},
["Graines cingleflammes"] = {
321516,
322177,
322202,
},
["Invocation osséine"] = {
321520,
333618,
337986,
},
["Contagion brûlante"] = {
321522,
322099,
322100,
},
["Entraves spectrales"] = {
321525,
},
["Adepte du mana"] = {
321526,
},
["Burning Escape (DNT)"] = {
321537,
322355,
},
["Discover: VIP 1 [DNT]"] = {
321545,
},
["Select: VIP 1 [DNT]"] = {
321548,
},
["Unselect: VIP 1 [DNT]"] = {
321549,
},
["Discover: VIP 2 [DNT]"] = {
321550,
},
["Select: VIP 2 [DNT]"] = {
321552,
},
["Unselect: VIP 2 [DNT]"] = {
321553,
},
["Discover: VIP 3 [DNT]"] = {
321554,
},
["Select: VIP 3 [DNT]"] = {
321556,
},
["Unselect: VIP 3 [DNT]"] = {
321557,
},
["Kou et Koa"] = {
321559,
},
["Slime Pool Cosmetic"] = {
321560,
333915,
},
["Recharge d’énergie rouge"] = {
321561,
},
["Recharge d’énergie bleue"] = {
321562,
},
["Gelée envahissante"] = {
321563,
333808,
334528,
},
["Invocation d’Iraile"] = {
321566,
321567,
},
["Iraile"] = {
321568,
},
["Invocation d’Iraile, réinitialisation"] = {
321569,
},
["Coup de lance d’Heirmir"] = {
321571,
},
["Retour au bercail"] = {
321572,
},
["Ping - Draka"] = {
321573,
},
["Gateway Visual"] = {
321574,
},
["Serviteurs increvables"] = {
321575,
},
["Aura immortelle"] = {
321576,
328575,
328686,
},
["Crochet de suspension"] = {
321577,
},
["Vision souveraine"] = {
321578,
},
["Trait de fée"] = {
321579,
337406,
},
["Aiguille de tisse-temps"] = {
321580,
330743,
330745,
},
["Attendre le jugement de la reine"] = {
321581,
},
["En attente du jugement de la reine"] = {
321582,
321587,
},
["Discover: VIP 4 [DNT]"] = {
321583,
},
["Discover: VIP 5 [DNT]"] = {
321585,
},
["Carton d’invitation : Alexandros Mograine"] = {
321586,
},
["Discover: VIP 6 [DNT]"] = {
321588,
},
["Carton d’invitation : capitaine de l’Hallali Korayn"] = {
321589,
},
["Discover: VIP 7 [DNT]"] = {
321590,
},
["Carton d’invitation : marchedroit Adrestès"] = {
321591,
},
["Discover: VIP 8 [DNT]"] = {
321592,
},
["Carton d’invitation : Rondel et Férul"] = {
321593,
},
["Discover: VIP 9 [DNT]"] = {
321596,
},
["Carton d’invitation : Choufa"] = {
321597,
},
["Discover: VIP 10 [DNT]"] = {
321598,
},
["Carton d’invitation : gardien de la crypte Kassir"] = {
321599,
},
["Discover: VIP 11 [DNT]"] = {
321600,
},
["Carton d’invitation : dromane Aliothe"] = {
321601,
},
["Discover: VIP 12 [DNT]"] = {
321602,
},
["Carton d’invitation : grand maître Vole"] = {
321603,
},
["Discover: VIP 13 [DNT]"] = {
321604,
},
["Carton d’invitation : Kléia et Pélagos"] = {
321605,
},
["Discover: VIP 14 [DNT]"] = {
321606,
},
["Carton d’invitation : Marileth, catalyseur de peste"] = {
321607,
},
["Discover: VIP 15 [DNT]"] = {
321608,
},
["Carton d’invitation : Sika"] = {
321609,
},
["Discover: Decoration 1 [DNT]"] = {
321610,
},
["Contrat : Décorations traditionnelles"] = {
321611,
},
["Discover: Decoration 2 [DNT]"] = {
321612,
},
["Contrat : Miroirs mystères"] = {
321613,
},
["Discover: Decoration 3 [DNT]"] = {
321614,
},
["Contrat : Réminiscences mortelles"] = {
321615,
},
["Discover: Decoration 4 [DNT]"] = {
321616,
},
["Contrat : Décorations 4"] = {
321617,
},
["Discover: Entertainment 1 [DNT]"] = {
321618,
},
["Contrat : Rituels d’expiation"] = {
321619,
},
["Discover: Entertainment 2 [DNT]"] = {
321620,
},
["Contrat : Aperçu du monde sauvage"] = {
321621,
},
["Discover: Entertainment 3 [DNT]"] = {
321622,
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
["Extérieur de la carapace (P1)"] = {
321631,
321632,
},
["Piège à trou noir"] = {
321636,
},
["Contrat : Calice Perdu"] = {
321637,
},
["Discover: Entertainment 4 [DNT]"] = {
321638,
},
["Contrat : Divertissements 4"] = {
321639,
},
["Discover: Refreshment 1 [DNT]"] = {
321640,
},
["Contrat : Thé de Tubbins"] = {
321641,
},
["Discover: Refreshment 2 [DNT]"] = {
321642,
},
["Contrat : Desserts divins"] = {
321643,
},
["Discover: Refreshment 3 [DNT]"] = {
321644,
},
["Contrat : Champignons surprise !"] = {
321645,
},
["Discover: Refreshment 4 [DNT]"] = {
321646,
},
["Contrat : Rafraîchissements 4"] = {
321647,
},
["Discover: Security 1 [DNT]"] = {
321648,
},
["Contrat : Volontaires venthyrs"] = {
321649,
},
["Discover: Security 2 [DNT]"] = {
321650,
},
["Contrat : Renforts vives-pierres"] = {
321651,
},
["Pointes d’os"] = {
321652,
321757,
331237,
331240,
331242,
331243,
341815,
341816,
1292614,
1305702,
1305706,
1305766,
1305770,
},
["Flèche blanche"] = {
321653,
},
["Discover: Security 3 [DNT]"] = {
321655,
},
["Contrat : Armée de Maldraxxus"] = {
321656,
},
["Discover: Security 4 [DNT]"] = {
321657,
},
["Contrat : Sécurité 4"] = {
321658,
},
["Bardanes épineuses"] = {
321659,
321660,
321931,
333526,
},
["Scenario Start [DNT]"] = {
321663,
},
["Éruption punitive"] = {
321669,
},
["Choix de la congrégation : Maldraxxus"] = {
321679,
335949,
},
["Sélectionneur de flaques"] = {
321680,
},
["Congrégation de Maldraxxus"] = {
321681,
},
["Chair recomposée"] = {
321687,
324631,
324867,
331180,
346969,
350228,
350229,
},
["Ritual Scene - Main Beam (DNT)"] = {
321690,
},
["Ritual Scene - Harpy Beam (DNT)"] = {
321691,
},
["Ritual Scene - Hrun Beam (DNT)"] = {
321692,
},
["Ritual Scene - Ogre Citadel (DNT)"] = {
321693,
},
["[DNT] Anima Channel"] = {
321694,
},
["Décollage visqueux"] = {
321698,
321784,
329178,
},
["La force du nombre"] = {
321700,
345749,
},
["Veines glaciales améliorées"] = {
321702,
},
["Crachat purificateur"] = {
321703,
321705,
339389,
339390,
},
["Barrière flamboyante améliorée"] = {
321708,
},
["Left Hand Is Full [DNT]"] = {
321716,
},
["[DNT] Spawn Manifestation"] = {
321718,
},
["[DNT] Summon Manifestaton Small"] = {
321721,
},
["[DNT] Summon Steward"] = {
321722,
328688,
328689,
328690,
328691,
328692,
328693,
335943,
},
["Menace grandissante"] = {
321725,
},
["[DNT] Ping Steward: Enter Combat"] = {
321726,
321731,
},
["[DNT] Leave Combat"] = {
321727,
321728,
321732,
1242120,
1242121,
},
["Bond mortel"] = {
321729,
321734,
321744,
1233459,
1270557,
1270560,
},
["[DNT] Summon Pride Boss"] = {
321735,
321736,
},
["Right Hand Is Full [DNT]"] = {
321737,
},
["[DNT] Summon Manifestation"] = {
321741,
},
["Barrière prismatique améliorée"] = {
321745,
},
["Réverbération d’anima"] = {
321746,
321801,
},
["Lancer CTR : Embuscade de l’Antre"] = {
321750,
321751,
},
["Drainée"] = {
321753,
327624,
327960,
},
["Poursuite du porteur"] = {
321759,
329779,
},
["[DNT] Warm Up Lich Assault Scenario"] = {
321760,
},
["Annulation de traque"] = {
321761,
},
["Invocation de Kléia"] = {
321762,
351083,
351084,
352266,
352267,
353770,
353772,
363229,
363230,
},
["Armure d’écorce"] = {
321764,
},
["Brandir la lame runique"] = {
321765,
321767,
321800,
335925,
},
["Reverse Cast Ride Hanging Hook - Vehicle Seat 1"] = {
321766,
},
["Holding Chalice[DNT]"] = {
321773,
},
["Anima tournoyant"] = {
321776,
321777,
},
["Disparition brumeuse"] = {
321779,
},
["Animer les morts"] = {
321780,
323954,
323957,
324022,
324024,
324026,
324027,
},
["Ombres vivantes"] = {
321785,
321789,
},
["Catastrophe imminente"] = {
321792,
322167,
322170,
337055,
},
["Kill Credit - Stand"] = {
321794,
},
["Reverse Cast: Shadow Infusion [DNT]"] = {
321795,
},
["Permanent Feign Death (Stun, Untrackable, Immune, Bastion Anima, WASit01/Stun)"] = {
321796,
},
["[DNT] Spawn: Endlurker"] = {
321797,
},
["Ping - Sword Raisers"] = {
321803,
},
["Lever son épée"] = {
321804,
},
["Carry Barrel (Necromancer)"] = {
321805,
},
["Necrotic Storm (Cosmetic 01)"] = {
321806,
},
["Fouet osseux"] = {
321807,
},
["Adjust World State: Cleanliness (JDA)"] = {
321808,
},
["Adjust World State: Danger (JDA)"] = {
321809,
},
["Adjust World State: Decadence (JDA)"] = {
321810,
},
["Adjust World State: Excitement (JDA)"] = {
321811,
},
["Adjust World State: Formality (JDA)"] = {
321812,
},
["[DNT] Ping - Walk In"] = {
321817,
},
["Entrailles immondes"] = {
321821,
335164,
},
["Entrailles volatiles"] = {
321822,
},
["Pieu d’anima"] = {
321827,
326980,
},
["Trois petits chats"] = {
321828,
321830,
},
["Le grand ménage"] = {
321829,
328014,
336662,
337923,
},
["Balle aux prisonniers"] = {
321832,
321833,
321834,
321836,
336752,
336755,
336759,
336762,
336813,
386662,
},
["Raté"] = {
321837,
},
["Update Spawns (Upgrade) [DNT]"] = {
321838,
},
["Apprendre à voler"] = {
321839,
},
["Ping Self: Start Work (+Attribute) [DNT]"] = {
321840,
},
["Ping Self: Stop Work [DNT]"] = {
321841,
},
["Lance d’entraînement"] = {
321842,
},
["[DNT] Training Sequence"] = {
321848,
},
["[DNT] Expecting Strike"] = {
321849,
},
["[DNT] Block Cover"] = {
321850,
},
["[DNT] Attack Cover"] = {
321851,
},
["[DNT] Expecting Sweep"] = {
321852,
},
["[DNT] Parry Cover"] = {
321853,
355860,
},
["[DNT] Kill Credit: Hit"] = {
321854,
355848,
},
["[DNT] Cancel Auras"] = {
321855,
355345,
361970,
365429,
390385,
414175,
427227,
428437,
428925,
429155,
430650,
443420,
457933,
1217799,
1220420,
1265753,
1288892,
1318397,
1318448,
1318453,
1318565,
1318578,
1326880,
},
["[DNT] Kill Credit: Streak"] = {
321858,
355844,
},
["Affligé"] = {
321859,
},
["[DNT] Small Empowered Area"] = {
321860,
355674,
},
["Client Scene Fae Audience [DNT]"] = {
321867,
},
["Invocation de Mikanikos"] = {
321870,
},
["Loup glacé"] = {
321873,
321886,
326180,
326183,
326194,
341709,
},
["[DNT] Abandon \"Through Glass\" Cleanup"] = {
321876,
},
["[DNT] Ornate Chair"] = {
321880,
321882,
},
["Taquet"] = {
321881,
},
["Dragon's Flight - Feather Fall (DNT)"] = {
321883,
},
["Sombre exil"] = {
321887,
321889,
321892,
321894,
321895,
321898,
323198,
323199,
327531,
432525,
},
["Invocation de chancraile"] = {
321888,
},
["Fixation de loup glacé"] = {
321891,
326223,
},
["QA Debug - SpellGetStartCooldownCategory success debugger"] = {
321896,
},
["Update All Spawns [DNT]"] = {
321897,
},
["Potion d’essence de dissimulation"] = {
321899,
},
["Plateforme supérieure"] = {
321900,
},
["Plateforme inférieure"] = {
321901,
},
["Crochet de suspension - petite abom - délai"] = {
321902,
},
["Necrotic Storm (Cosmetic 02)"] = {
321904,
},
["Carapace brûlante"] = {
321905,
321909,
},
["Siège du Premier"] = {
321906,
},
["Évaporation d’anima"] = {
321907,
},
["Champ nécrotique"] = {
321912,
330104,
},
["Contrôle d’abomination"] = {
321913,
},
["[DNT] Conditional Quest Glow"] = {
321918,
1218329,
1219524,
},
["Play Socialize Anims [DNT]"] = {
321919,
},
["Play Flatter Anims [DNT]"] = {
321921,
},
["Puissance de classe"] = {
321924,
},
["Give Credit for My Work [DNT]"] = {
321932,
},
["Libérer l’ennemi charmé"] = {
321934,
},
["Crasse flétrissante"] = {
321935,
322410,
337002,
},
["Munition empyréenne"] = {
321936,
323313,
323319,
323372,
323375,
324427,
324444,
345539,
345540,
345542,
345543,
},
["Feu fantomatique"] = {
321937,
},
["Lancer musclé de passager"] = {
321939,
},
["Statue vive-pierre (F)"] = {
321940,
340483,
},
["Dispositif explosif localisé"] = {
321948,
342961,
342962,
},
["Caresse de la Lumière"] = {
321950,
322103,
},
["Bat Wings"] = {
321957,
},
["Éveil divin"] = {
321958,
},
["Duel Me [DNT]"] = {
321960,
},
["Charger la baliste"] = {
321962,
},
["Duel Me (Target) [DNT]"] = {
321963,
},
["Pollen stupéfiant"] = {
321968,
323137,
343128,
357499,
358219,
},
["Duel Attacks [DNT]"] = {
321969,
},
["Munition balistique"] = {
321970,
},
["Holding Fae Chalice [DNT]"] = {
321972,
},
["Globules viraux"] = {
321975,
321999,
},
["Canaliser l’anima"] = {
321980,
},
["[DNT] Back Up - Start Assault Scenario"] = {
321982,
},
["[DNT] Mograine: Barrier"] = {
321984,
},
["Fumée aveuglante"] = {
321985,
321986,
321987,
},
["Porter un vase rempli de cristaux en étant agenouillé"] = {
321988,
},
["Clean Up (DNT)"] = {
321989,
343753,
},
["Porter une bougie"] = {
321990,
333472,
344880,
},
["[DNT] Channel Anima (Shield)"] = {
321991,
},
["Présence hypothermique"] = {
321995,
},
["Magic Show [DNT]"] = {
321996,
},
["Magic Show: Visuals [DNT]"] = {
321998,
},
["Ombres ressuscitées"] = {
322000,
322002,
322004,
322014,
322063,
329080,
},
["Déguisement : rat de l’Antre"] = {
322006,
},
["[DNT] Crystal Amplify Tracking Aura"] = {
322007,
},
["[DNT] Remove a Stack of Crystal Amplifier Tracking Aura"] = {
322008,
},
["[DNT] Crystal Amplifier Ping"] = {
322009,
},
["[DNT] Generic - Flying Kyrian Channel Omni With Area"] = {
322011,
},
["[DNT] Kill Summoners"] = {
322012,
},
["Frénésie insaisissable"] = {
322013,
},
["Exorcismes renforcés"] = {
322015,
},
["[DNT] Kel'Thuzad Summon Bone Guard"] = {
322016,
},
["[DNT] Bat Vehicle"] = {
322017,
},
["Cancel Storm (DNT)"] = {
322018,
},
["Blue Slime Pool Cosmetic Visual"] = {
322019,
},
["Red Slime Pool Cosmetic Visual"] = {
322020,
},
["Thé de Tubbins"] = {
322021,
},
["Décret de champion"] = {
322023,
322054,
},
["Croc de molosse d’ombre"] = {
322024,
},
["Frontière de la haine"] = {
322025,
},
["Barricade tranchante"] = {
322026,
},
["Bannière de guerre de Zovaal"] = {
322027,
},
["Lame d’hélice"] = {
322028,
},
["Éventail d’épées"] = {
322029,
},
["Cœur d’ouragan"] = {
322030,
329122,
},
["Semelles maculées"] = {
322031,
322081,
},
["Inertie ardente"] = {
322032,
329316,
},
["Sauterelle desséchée"] = {
322033,
},
["Pierre de la citadelle immobile"] = {
322034,
},
["Commandement pléonexien"] = {
322035,
329165,
},
["Pierre à aiguiser ensanglantée"] = {
322036,
},
["Bravade du victorieux"] = {
322037,
},
["Succulent carpaccio"] = {
322038,
},
["Couteau ébréché"] = {
322039,
322084,
},
["Calice de long marcheur"] = {
322040,
},
["Tresse de coureur"] = {
322041,
},
["Visière emportée par le vent"] = {
322042,
},
["Cordes vocales résonantes"] = {
322043,
322091,
},
["Cor de guerre du mastodonte"] = {
322044,
},
["Regard intimidant"] = {
322045,
},
["Particule de rage"] = {
322046,
},
["Coup de poing du bastonneur"] = {
322047,
},
["Chevalière de la fureur interminable"] = {
322048,
},
["Périapte de fureur"] = {
322049,
},
["Marque de masochisme"] = {
322050,
},
["Détermination du seigneur de guerre"] = {
322051,
},
["Intimidateur du Seigneur des lames"] = {
322052,
},
["Trancheur de tendon"] = {
322053,
},
["Théière de Tubbins"] = {
322057,
},
["Proposer du thé"] = {
322061,
322733,
336677,
336680,
336688,
},
["Aider"] = {
322064,
343954,
350208,
352978,
},
["Living Shadows (Permanent) [DNT]"] = {
322066,
},
["No Free Hands [DNT]"] = {
322067,
},
["Placeholder Scene"] = {
322068,
333164,
377239,
},
["[DNT] Countess to Crypt Teleport"] = {
322083,
},
["Réinitialisation des auras"] = {
322085,
},
["Couleur de la barre de puissance"] = {
322086,
383684,
406308,
442460,
442461,
442462,
442463,
},
["Froid de l’Au-delà"] = {
322087,
322088,
},
["[DNT] Pelagos Vehicle"] = {
322089,
329048,
345562,
},
["[DNT] Grubby Vehicle"] = {
322090,
},
["Invocation de Thalès"] = {
322094,
},
["Aider Thalès"] = {
322095,
},
["Dans le rôle de N’Zoth"] = {
322096,
},
["Toucher mortel amélioré"] = {
322113,
},
["Promesse de la Lumière"] = {
322115,
},
["Invocation de Yu’lon, le Serpent de jade"] = {
322118,
331644,
358521,
},
["Chemin"] = {
322121,
322122,
},
["Transport d’âmetoile"] = {
322123,
},
["Remise de missive"] = {
322124,
},
["Missive volée"] = {
322125,
},
["[DNT] Flight Test"] = {
322126,
},
["Tissage d’anima"] = {
322130,
322132,
},
["Frénésie d’anima"] = {
322135,
},
["Pinceurs broyeurs"] = {
322139,
},
["Choc inquiétant"] = {
322141,
},
["Lancement de javelot"] = {
322143,
342500,
},
["Lame d’anima"] = {
322146,
},
["Gormelins digesteurs"] = {
322148,
322322,
},
["Kill Credit: Stolen Missives delivered"] = {
322152,
},
["Suppression d’objets"] = {
322153,
323770,
},
["Choc cathartige"] = {
322154,
},
["Chemins d’anima"] = {
322155,
322182,
322183,
322187,
322242,
322243,
322244,
322246,
322248,
322258,
322260,
322261,
322263,
322267,
322268,
322269,
322270,
322275,
322276,
322286,
322287,
322288,
322289,
322293,
322294,
322297,
322298,
322303,
322305,
322307,
322308,
322309,
322316,
322317,
322318,
322319,
322327,
322328,
322329,
322330,
322333,
322336,
322338,
322339,
322341,
},
["Méfiance croissante"] = {
322169,
322207,
322212,
342480,
342481,
},
["Select: VIP 4 [DNT]"] = {
322180,
},
["Unselect: VIP 4 [DNT]"] = {
322181,
},
["Unselect: VIP 5 [DNT]"] = {
322184,
},
["Select: VIP 5 [DNT]"] = {
322185,
},
["Unselect: VIP 6 [DNT]"] = {
322186,
},
["Select: VIP 6 [DNT]"] = {
322188,
},
["Unselect: VIP 7 [DNT]"] = {
322189,
},
["Select: VIP 7 [DNT]"] = {
322190,
},
["Unselect: VIP 8 [DNT]"] = {
322191,
},
["Select: VIP 8 [DNT]"] = {
322192,
},
["Javelot chargé"] = {
322193,
325359,
327135,
337484,
338352,
342969,
342970,
},
["Unselect: VIP 9 [DNT]"] = {
322194,
},
["Select: VIP 9 [DNT]"] = {
322195,
},
["Unselect: VIP 10 [DNT]"] = {
322196,
},
["Select: VIP 10 [DNT]"] = {
322197,
},
["Select: VIP 11 [DNT]"] = {
322198,
},
["Unselect: VIP 11 [DNT]"] = {
322199,
},
["Select: VIP 12 [DNT]"] = {
322200,
},
["Unselect: VIP 12 [DNT]"] = {
322201,
},
["Select: VIP 13 [DNT]"] = {
322203,
},
["Unselect: VIP 13 [DNT]"] = {
322204,
},
["Select: VIP 14 [DNT]"] = {
322205,
},
["Unselect: VIP 14 [DNT]"] = {
322206,
},
["Select: VIP 15 [DNT]"] = {
322208,
},
["Unselect: VIP 15 [DNT]"] = {
322209,
},
["Lance de courage"] = {
322215,
327501,
327504,
327527,
},
["9.0 Carry Maldraxxus Armor"] = {
322217,
},
["Lancer d’armure"] = {
322221,
322235,
},
["S’asseoir par terre / Canaliser un sort debout"] = {
322222,
},
["Boussole d’anima"] = {
322225,
},
["Pousser une brouette vide"] = {
322226,
},
["[REUSE ME] [MTMM]"] = {
322228,
},
["En tête !"] = {
322229,
},
["Dictate to Floating Scroll [DNT]"] = {
322230,
},
["Pluie contagieuse"] = {
322232,
331399,
},
["Carry Bundle of Letters [DNT]"] = {
322234,
326993,
},
["Toucher de gelée"] = {
322236,
322239,
322240,
322311,
322313,
331460,
},
["Suivi par les deux régisseurs"] = {
322238,
330563,
},
["Ciblage d’Orbe de méfiance"] = {
322250,
},
["Départ de la course"] = {
322251,
369893,
370014,
370326,
370329,
370419,
370426,
372239,
373495,
373571,
373578,
373851,
373857,
374088,
374091,
374143,
374144,
374182,
374183,
374244,
374246,
374412,
374414,
374592,
374593,
374825,
375236,
375261,
375262,
375356,
375358,
375477,
375479,
375810,
376062,
376195,
376366,
376805,
376817,
377025,
377026,
377692,
377745,
378415,
378430,
378753,
378775,
379036,
379397,
381978,
382000,
382632,
382652,
382717,
382755,
383473,
383474,
383596,
383597,
386211,
386331,
387548,
387563,
392228,
392559,
395088,
396688,
396710,
396712,
396714,
396934,
396943,
396960,
396977,
396984,
396997,
397050,
397129,
397131,
397141,
397143,
397147,
397151,
397155,
397157,
397175,
397179,
397182,
397187,
397189,
398027,
398034,
398049,
398054,
398100,
398107,
398113,
398116,
398120,
398123,
398141,
398213,
398228,
398264,
398309,
398326,
398408,
398428,
403192,
403205,
403502,
403533,
403679,
403729,
403746,
403784,
403795,
403830,
403884,
403898,
403934,
403992,
404002,
404558,
404640,
404644,
406234,
406257,
406294,
406297,
406398,
406400,
406401,
406420,
406421,
406422,
406438,
406439,
406440,
406506,
406507,
406508,
406696,
406697,
406698,
406766,
406767,
406768,
406799,
406800,
406801,
406923,
406924,
406925,
406943,
406944,
406945,
407214,
407215,
407216,
407529,
407530,
407531,
407593,
407594,
407595,
407619,
407620,
407621,
407717,
407718,
407719,
407756,
407757,
407758,
409713,
409738,
409758,
409759,
409760,
409761,
409762,
409763,
409766,
409768,
409774,
409775,
409778,
409780,
409782,
409783,
409786,
409787,
409791,
409792,
409793,
409794,
409796,
409797,
409799,
409800,
409801,
409802,
409803,
409804,
409807,
409808,
409811,
409812,
409814,
409815,
409817,
409818,
409820,
409821,
409855,
409857,
409859,
409860,
409861,
409862,
409863,
409864,
409865,
409866,
409867,
409868,
410748,
410749,
410750,
410751,
410752,
410753,
410754,
410755,
410756,
410757,
410758,
410759,
410853,
410854,
410855,
410856,
410857,
410858,
410859,
410860,
410861,
410862,
410863,
410864,
411311,
411312,
411314,
411315,
411316,
411317,
411318,
411319,
411320,
411322,
411323,
411325,
411326,
411327,
411329,
411330,
411331,
411332,
411333,
411334,
411335,
411336,
411337,
411338,
411339,
411340,
411341,
411342,
411343,
411345,
411346,
411347,
413655,
413690,
413695,
413778,
413779,
413780,
413851,
413852,
413854,
413940,
413941,
413942,
413966,
413967,
413968,
414016,
414017,
414018,
414349,
414350,
414351,
414368,
414372,
414374,
414616,
414617,
414618,
414740,
414741,
414742,
414751,
414755,
414756,
414773,
414774,
414775,
414829,
414830,
414831,
414891,
414892,
414893,
415587,
417042,
417043,
417044,
417226,
417230,
417231,
417604,
417605,
417606,
417758,
417760,
417761,
417869,
417870,
417871,
417948,
417949,
417950,
418026,
418027,
418028,
418142,
418143,
418144,
418287,
418288,
418289,
418461,
418465,
418466,
419432,
419433,
419434,
419679,
419680,
419681,
420157,
420158,
420159,
420742,
420917,
420965,
420975,
420988,
421060,
421437,
421438,
421439,
421451,
421452,
422015,
422017,
422018,
422020,
422021,
422174,
422175,
422176,
422178,
422179,
422400,
422401,
422402,
422403,
422404,
423378,
423380,
423381,
423382,
423383,
423562,
423568,
423577,
423579,
423580,
425090,
425091,
425092,
425333,
425334,
425335,
425449,
425450,
425452,
425597,
425598,
425601,
425740,
425741,
425742,
426038,
426039,
426040,
426109,
426110,
426111,
426347,
426348,
426349,
426583,
426584,
426585,
427231,
427234,
427235,
431833,
431834,
431835,
431898,
431899,
431900,
439233,
439234,
439235,
439236,
439238,
439239,
439241,
439243,
439244,
439245,
439246,
439247,
439248,
439249,
439250,
439251,
439252,
439254,
439257,
439258,
439260,
439261,
439262,
439263,
439265,
439266,
439267,
439268,
439269,
439270,
439271,
439272,
439273,
439274,
439275,
439276,
439277,
439278,
439281,
439282,
439283,
439284,
439286,
439287,
439288,
439289,
439290,
439291,
439292,
439293,
439294,
439295,
439296,
439298,
439300,
439301,
439302,
439303,
439304,
439305,
439307,
439308,
439309,
439310,
439311,
439313,
439316,
439317,
439318,
439319,
439320,
439321,
466395,
466619,
466624,
466626,
466629,
466631,
466632,
466634,
468954,
471625,
471626,
471627,
471628,
471629,
471630,
471631,
471632,
473850,
473851,
473852,
1227229,
1284967,
1284968,
1284969,
1284970,
1284971,
1284972,
1310769,
1310770,
},
["Fixation mortelle"] = {
322253,
},
["Excroissance filandreuse"] = {
322254,
322272,
322290,
331531,
},
["Éruption mortelle"] = {
322256,
},
["Rayon de l’excroissance filandreuse"] = {
322257,
},
["Griffure désespérée"] = {
322271,
},
["Frappe vaillante"] = {
322281,
},
["Invocation d’une cavale de cauchemar"] = {
322284,
322285,
},
["En pleine course !"] = {
322291,
},
["Transport du cœur de l’arbre"] = {
322295,
332408,
344488,
},
["Très bien reposé"] = {
322296,
},
["Brancardier kyrian (cosmétique)"] = {
322300,
},
["Potion d’anima sacrificiel"] = {
322301,
322302,
},
["Rénathal et la Conservatrice"] = {
322310,
},
["Noir de jais"] = {
322314,
},
["Ping invocations 01"] = {
322315,
},
["Pisteur de cadavre"] = {
322320,
333871,
},
["Randomize Guests [DNT]"] = {
322321,
},
["Ping invocations 02"] = {
322323,
},
["Anima sacrificiel"] = {
322324,
},
["Placer une fleur d’anima"] = {
322325,
},
["Cosmetic - Anima Bloom"] = {
322342,
},
["[DNT] Ping Herculon"] = {
322344,
},
["[DNT] Area Kill Credit"] = {
322345,
325645,
1330704,
},
["Course de brouettes"] = {
322347,
337338,
},
["[DNT] Ping Kleia"] = {
322348,
331776,
},
["[DNT] Periodic Dummy Ping + Threat Mod"] = {
322349,
353080,
},
["[DNT] AOE Taunt"] = {
322351,
353085,
1226154,
},
["FX Test Enchant - High"] = {
322354,
},
["Bile rance"] = {
322356,
342026,
342088,
342093,
342103,
},
["Souche brûlante"] = {
322358,
},
["Soutien aérien"] = {
322363,
322426,
322428,
322430,
322435,
322452,
335843,
337985,
},
["Frappe dévote"] = {
322370,
},
["Select: Decoration 1 [DNT]"] = {
322377,
},
["Unselect: Decoration 1 [DNT]"] = {
322378,
},
["Select: Decoration 2 [DNT]"] = {
322379,
},
["Unselect: Decoration 2 [DNT]"] = {
322380,
},
["Unselect: Decoration 3 [DNT]"] = {
322381,
},
["Select: Decoration 3 [DNT]"] = {
322382,
},
["Unselect: Decoration 4 [DNT]"] = {
322383,
},
["Select: Decoration 4 [DNT]"] = {
322384,
},
["Select: Entertainment 1 [DNT]"] = {
322385,
},
["Unselect: Entertainment 1 [DNT]"] = {
322386,
},
["Select: Entertainment 2 [DNT]"] = {
322387,
},
["Unselect: Entertainment 2 [DNT]"] = {
322388,
},
["Select: Entertainment 3 [DNT]"] = {
322389,
},
["Unselect: Entertainment 3 [DNT]"] = {
322390,
},
["Unselect: Entertainment 4 [DNT]"] = {
322391,
},
["Select: Entertainment 4 [DNT]"] = {
322392,
},
["Select: Refreshment 1 [DNT]"] = {
322393,
},
["Unselect: Refreshment 1 [DNT]"] = {
322394,
},
["Select: Refreshment 2 [DNT]"] = {
322395,
},
["Unselect: Refreshment 2 [DNT]"] = {
322396,
},
["Select: Refreshment 3 [DNT]"] = {
322397,
},
["Unselect: Refreshment 3 [DNT]"] = {
322398,
},
["Select: Refreshment 4 [DNT]"] = {
322399,
},
["Unselect: Refreshment 4 [DNT]"] = {
322400,
},
["Select: Security 1 [DNT]"] = {
322401,
},
["Unselect: Security 1 [DNT]"] = {
322402,
},
["Select: Security 2 [DNT]"] = {
322403,
},
["Unselect: Security 2 [DNT]"] = {
322404,
},
["Select: Security 3 [DNT]"] = {
322405,
},
["Unselect: Security 3 [DNT]"] = {
322407,
},
["Select: Security 4 [DNT]"] = {
322408,
},
["Unselect: Security 4 [DNT]"] = {
322409,
},
["Course terminée"] = {
322412,
369996,
370253,
370254,
370255,
370713,
371205,
371590,
373922,
373951,
},
["Vérifier la position"] = {
322413,
},
["Crevasse rocheuse"] = {
322416,
322417,
322418,
328170,
},
["Captured Glimmerfly - Maintain Cosmetic Visuals"] = {
322419,
},
["Invocation de dévot"] = {
322424,
322466,
322467,
},
["Niveau d’anima"] = {
322425,
327058,
327065,
},
["Taillade tranchante"] = {
322429,
375919,
},
["En avant toutes !"] = {
322447,
},
["Consommation"] = {
322450,
336416,
336976,
337963,
339709,
360778,
360801,
378022,
381934,
1287897,
},
["Renvoi d’anima"] = {
322465,
},
["Éruption de furoncles"] = {
322468,
322469,
},
["[DNT] Display Color Override"] = {
322472,
},
["Éruption de peste"] = {
322473,
322474,
322475,
322479,
322480,
322481,
322482,
322483,
322484,
322485,
331289,
331290,
333941,
339195,
},
["Start Plague Crash Phase"] = {
322477,
},
["Apparition de bassin de gelée"] = {
322489,
},
["Floor Scene"] = {
322498,
322528,
322529,
322531,
322532,
322533,
322534,
322536,
324414,
328783,
},
["Invocation de zombie"] = {
322501,
334549,
},
["Faille d’anima"] = {
322504,
322511,
322520,
322543,
322549,
322575,
322707,
322742,
322935,
341988,
341991,
341995,
347723,
349972,
350232,
350738,
350754,
351287,
352362,
352363,
352406,
352409,
352410,
352480,
352481,
352482,
354185,
354285,
},
["Péché concentré"] = {
322506,
},
["Breuvage céleste"] = {
322507,
425965,
},
["À gauche"] = {
322508,
},
["À droite"] = {
322509,
},
["Breuvage céleste amélioré"] = {
322510,
},
["Aura de bombardement"] = {
322513,
},
["Perte d’anima"] = {
322526,
326263,
326278,
326281,
},
["Rayon de lumière réfléchi"] = {
322530,
},
["Aura d’interruption de Consomption"] = {
322535,
},
["Queen's Audience Chamber Taxi Up"] = {
322539,
322586,
},
["Extraction de puissance"] = {
322541,
},
["Queen's Audience Chamber Taxi Down"] = {
322542,
322666,
},
["Incubation accélérée"] = {
322550,
322551,
},
["Alignement de miroir"] = {
322553,
},
["Nettoyage de l’appât à gormelins"] = {
322556,
343975,
345614,
},
["[DNT] General Trigger 77"] = {
322559,
},
["Marquer la proie"] = {
322561,
322565,
322570,
},
["Rupture d’ombre"] = {
322564,
322566,
322571,
424493,
431299,
},
["Main des Ulterres"] = {
322569,
322576,
},
["Fixation de Marquer la proie"] = {
322572,
},
["Coalescence d’une manifestation"] = {
322573,
322574,
},
["Effets lumineux"] = {
322582,
},
["Rappel élyséen"] = {
322584,
},
["Cuirasse en ombre-acier"] = {
322587,
},
["Solerets en ombre-acier"] = {
322588,
},
["Gantelets en ombre-acier"] = {
322589,
},
["Heaume en ombre-acier"] = {
322590,
},
["Grèves en ombre-acier"] = {
322591,
},
["Espauliers en ombre-acier"] = {
322593,
},
["Sangle en ombre-acier"] = {
322594,
},
["Garde-bras en ombre-acier"] = {
322595,
},
["Lien de l’esprit"] = {
322614,
322648,
322649,
331172,
331432,
},
["Échos de haine"] = {
322650,
322661,
322760,
},
["Expulsion d’acide"] = {
322651,
322654,
322655,
322658,
322706,
322709,
},
["Réinitialisation variable des dégâts sur la durée"] = {
322656,
},
["Lancer courageux"] = {
322659,
},
["[DNT] Placeholder RTC: Sin'dane Confrontation"] = {
322660,
},
["Puissance liée"] = {
322664,
326122,
},
["Effet invoqué"] = {
322667,
},
["[DNT] Kel'Thuzad Ping"] = {
322668,
},
["Incarne Jaina"] = {
322669,
},
["[DNT] Player Too Close"] = {
322671,
},
["[DNT] Extreme Anima Removal"] = {
322672,
},
["[DNT] Placeholder RTC: Sin'dane Moment"] = {
322673,
333614,
},
["Incarne le capitaine zandalari"] = {
322674,
},
["Jaina ongoing [DNT]"] = {
322677,
},
["Cancel Jaina Exclusion Aura [DNT]"] = {
322679,
},
["Stun [DNT]"] = {
322680,
},
["Cancel Blizzard [DNT]"] = {
322687,
},
["Invocation de point laser"] = {
322688,
},
["Horion d’anima"] = {
322689,
322690,
},
["Quest Aura Removal"] = {
322691,
378401,
},
["Scène finale"] = {
322692,
322693,
},
["Cancel Chained (DNT)"] = {
322699,
},
["[DNT] Maw Trip: Raid Warning"] = {
322701,
},
["Croque-mitaine spectral"] = {
322702,
},
["Justice de Mograine"] = {
322704,
322705,
},
["ANNULATION de Croque-mitaine spectral"] = {
322710,
},
["Lumière viciée réfractée"] = {
322711,
322913,
322918,
323006,
324044,
337929,
},
["Esprit agrippé"] = {
322713,
},
["Voler avec Xandria"] = {
322714,
325221,
334761,
351962,
352198,
},
["Détruit tout sur son passage"] = {
322715,
},
["Harmonisé avec le sanctuaire"] = {
322717,
},
["Tient une pierre"] = {
322718,
},
["Revigoration du bosquet"] = {
322721,
342937,
},
["Adjust World State: Bonus Happiness (JDA)"] = {
322728,
},
["Portail de Zolramus"] = {
322738,
322741,
334907,
},
["Charge onirique"] = {
322745,
322752,
322765,
322769,
322770,
338800,
345462,
},
["Suivez-moi"] = {
322755,
431848,
},
["Courroux de Zolramus"] = {
322756,
322757,
323344,
},
["Equilibrer l’arme"] = {
322761,
322763,
},
["Stèle du vice inférieure"] = {
322764,
322970,
},
["Barrage fervent"] = {
322768,
322772,
322780,
},
["Lance une pierre en l’air"] = {
322782,
},
["Échelle : 90-100%"] = {
322791,
345408,
372691,
},
["Unlock Ember Court [DNT]"] = {
322794,
},
["Crochets à viande"] = {
322795,
},
["Incision pernicieuse"] = {
322796,
327814,
331415,
339163,
},
["Ordre de bombardement"] = {
322798,
},
["+10 à la compétence en dépeçage"] = {
322799,
},
["Modifier la couleur de la barre d’énergie (rouge)"] = {
322800,
335561,
},
["Déflagration psychique"] = {
322802,
341367,
358468,
},
["Lien de crochet de suspension"] = {
322804,
},
["Éruption méphitique"] = {
322805,
},
["Charge onirique - Repoussement auto"] = {
322807,
},
["Allumer les bougies"] = {
322809,
},
["Aura d’échelle d’Ombreterre"] = {
322810,
},
["Graine des abysses"] = {
322814,
322815,
335817,
},
["Summon Fire Elemental [DNT]"] = {
322820,
333628,
},
["Constriction aérienne"] = {
322821,
},
["Rage du chercheur"] = {
322822,
322987,
},
["Pendentif gangre-né"] = {
322824,
326467,
},
["Torche gangre-née"] = {
322825,
},
["Bouclier gangre-né"] = {
322826,
},
["Lames d’os parfaitement affûtées"] = {
322827,
},
["Bibelot en verre démoniaque"] = {
322828,
},
["Bandelettes de fureur"] = {
322829,
323076,
},
["Breuvage du traqueur sombre"] = {
322830,
323115,
},
["Iris fantasmatique"] = {
322831,
323153,
},
["Médaillon regard-noir"] = {
322832,
},
["Bouclier de la fureur interminable"] = {
322833,
323220,
352138,
352139,
},
["Sabot de rage"] = {
322834,
},
["Marque de l’ogre"] = {
322835,
326486,
},
["Chevalière changeante"] = {
322836,
},
["Œil cadavérique"] = {
322837,
326502,
},
["Battement frénétique"] = {
322838,
348338,
},
["Battement leste"] = {
322839,
324917,
},
["Battement puissant"] = {
322840,
},
["Aile-furie"] = {
322841,
324919,
},
["Chaînes ignobles"] = {
322842,
},
["Collet à pointes du tourmenteur"] = {
322843,
},
["Bandeau de focalisation"] = {
322844,
326510,
},
["Aiguille perce-cœur"] = {
322845,
326553,
},
["Croc de l’Antre résonnant"] = {
322846,
326558,
},
["Amadou sinistre"] = {
322847,
},
["Flux d’immolation"] = {
322848,
},
["Tablier de manavore"] = {
322849,
326559,
},
["Pierre d’envol"] = {
322850,
},
["Déchiqueteur d’âmes de Zovaal"] = {
322851,
326581,
},
["Peau cendreuse"] = {
322852,
322997,
},
["Bourse de veneur"] = {
322853,
},
["Écharpe de veneur"] = {
322854,
},
["Fétiche fantasmatique"] = {
322855,
},
["Art de la cavalcade infinie"] = {
322856,
},
["Chevalière de bestiaire"] = {
322857,
331186,
},
["Bandelettes de bestiaire"] = {
322858,
},
["Mocassins d’ascension"] = {
322859,
},
["Anneau d’éclats haineux"] = {
322860,
331357,
331362,
331363,
},
["Flûte de Skoldus"] = {
322861,
},
["Viande de mangeur d’âmes séchée"] = {
322862,
},
["Collier d’os"] = {
322863,
},
["Flûte en parfait état de Skoldus"] = {
322864,
},
["Sacoche de fin tireur"] = {
322865,
331365,
331366,
350350,
},
["Rations de l’acrobate"] = {
322866,
331179,
},
["Vision de l’acrobate"] = {
322867,
},
["Crampons cadavériques"] = {
322868,
331187,
331188,
348662,
},
["Rasoir de l’acrobate"] = {
322869,
331369,
},
["Fémur de félin"] = {
322870,
331193,
},
["Vents constants"] = {
322872,
},
["Sigil de scutelle"] = {
322873,
},
["Écu chélonien"] = {
322874,
331300,
},
["Emblème d’euphorie"] = {
322875,
331190,
},
["Bandages de Cuir-Fauve"] = {
322876,
},
["Barbelures de pergélisol"] = {
322877,
},
["Courage du trappeur"] = {
322878,
331283,
331284,
},
["Sauce appétissante"] = {
322880,
},
["Stratagème du couard"] = {
322881,
331355,
331356,
336747,
336748,
364469,
},
["Chair décousue"] = {
322883,
322884,
322886,
322887,
323309,
323311,
323312,
},
["[DNT] Teleport Player"] = {
322885,
325269,
328057,
},
["Découdre la chair"] = {
322888,
},
["Transport d’eau imprégnée d’anima"] = {
322889,
},
["[DNT] Summon Captive"] = {
322894,
},
["Rafale lugubre"] = {
322895,
322898,
322903,
322969,
322976,
323891,
324103,
324104,
},
["Mirror Teleport: Sinfall Exterior"] = {
322896,
},
["Mirror Teleport: Sinfall Interior"] = {
322897,
},
["Autolevel (DNT)"] = {
322899,
},
["Appel de larves gormelines"] = {
322905,
322909,
},
["Laquais"] = {
322906,
},
["[DNT] Lich Name Randomization"] = {
322911,
},
["[DNT] Kill Barriers"] = {
322912,
},
["Se focaliser sur Kaal"] = {
322914,
},
["Se cacher derrière une rupture"] = {
322916,
322919,
322957,
},
["Submersion poussiéreuse"] = {
322920,
},
["Lance de l’Archonte"] = {
322921,
322923,
322924,
322958,
322959,
322962,
322966,
328417,
330480,
330483,
333773,
333774,
333775,
351488,
352719,
352720,
},
["Ember Court - Scenario - Tutorial: Queue Solo [DNT]"] = {
322925,
},
["Heurt destructeur"] = {
322936,
1235214,
1245784,
1245788,
1245789,
},
["Retour à la calèche"] = {
322937,
},
["Récolte d’essence"] = {
322938,
322939,
409896,
},
["Rune d’anima"] = {
322940,
323002,
323050,
338803,
340731,
340732,
340740,
345463,
},
["Invité d’honneur"] = {
322955,
},
["Que la Lumière soit"] = {
322956,
},
["Boisson fortifiante : Détermination"] = {
322960,
},
["Un chapeau pour le thé"] = {
322964,
322971,
322973,
},
["Countdown to Gust of Wind [DNT]"] = {
322975,
},
["Visions de lumière viciée"] = {
322977,
322982,
339237,
},
["[DNT] Summon Bell"] = {
322979,
},
["[DNT] Area Trigger Aura on Summon"] = {
322981,
},
["Carillon de pureté"] = {
322983,
323054,
},
["[DNT] Ping Chime: Minus Mob"] = {
322986,
},
["Rayon de Kyrian antrelige"] = {
322988,
},
["En quête de sérénité"] = {
322989,
},
["[DNT] Ping Chime: Normal Mob"] = {
322990,
},
["[DNT] Ping Chime: Lt. Mob"] = {
322992,
},
["[DNT] Ping Chime: Elite Mob"] = {
322994,
},
["Stèle du vice émergente"] = {
322998,
},
["Éclats de verre"] = {
323001,
},
["Profondes réflexions"] = {
323004,
325010,
},
["Discuter des saveurs du thé"] = {
323005,
325015,
},
["Savourer l’arôme"] = {
323007,
325016,
},
["Déchaînement d’anima"] = {
323010,
337490,
},
["Anima déchaîné"] = {
323011,
323060,
327274,
327275,
},
["Bouclier d’anima"] = {
323013,
333874,
},
["Brûlure sacrée"] = {
323017,
323018,
},
["[DNT] On Mob Death"] = {
323027,
},
["Puissance du Geôlier"] = {
323028,
323032,
323045,
323324,
323331,
},
["Hold Candles [DNT]"] = {
323030,
},
["Poison débilitant virulent"] = {
323033,
},
["Invocation d’un démon protocolaire"] = {
323034,
345856,
},
["Démon majordome protocolaire"] = {
323035,
345857,
},
["Rémiges tranchantes"] = {
323037,
},
["Add Advert to Boot the Beaut [DNT]"] = {
323039,
323040,
323041,
323042,
},
["[DNT] Painted Light Red"] = {
323047,
},
["Update Spawns (Random) [DNT]"] = {
323049,
},
["Impact: EmoteTalk [DNT]"] = {
323053,
},
["Courroux de la dromane"] = {
323059,
},
["L’archonte"] = {
323061,
},
["Lumière amalgamée"] = {
323062,
},
["Aura de prévention du Lien de crochet de suspension"] = {
323063,
},
["Annulation de l’aura de prévention du Lien de crochet de suspension"] = {
323065,
},
["Réseau de commandement activé"] = {
323066,
},
["Lumière de bénédiction"] = {
323070,
},
["Liste des invités"] = {
323073,
},
["Solvant volatil"] = {
323074,
336093,
},
["Résonance maléfique"] = {
323075,
323092,
323096,
323112,
323113,
},
["[DNT] Painted Light Green"] = {
323077,
},
["[DNT] Painted Light Purple"] = {
323078,
},
["Trousseau de clés de Kevin"] = {
323079,
323427,
},
["Anima brut"] = {
323080,
330683,
336562,
},
["Gelée purificatrice peste-née"] = {
323081,
323476,
323478,
},
["Summon Maldracite Laser - Aura"] = {
323087,
},
["Fragment de vie"] = {
323088,
323100,
323958,
345496,
345505,
},
["Voyager avec Bloup"] = {
323089,
},
["Frappe préventive de Pesti"] = {
323090,
323416,
},
["Enrobage glissant de Limus"] = {
323091,
323385,
323536,
},
["Invocation d’un cristal de maldracite"] = {
323093,
},
["[DNT] Missile"] = {
323094,
323099,
342221,
420489,
421585,
421586,
421588,
},
["Forme ultime"] = {
323095,
323524,
},
["Relais rocheux"] = {
323101,
},
["Summon Maldracite Laser - Aura - Cancel"] = {
323102,
},
["Voler jusqu’à la nécropole avec Xandria"] = {
323103,
},
["Faveur de l’Archonte"] = {
323104,
345474,
345484,
345485,
345502,
345537,
345538,
},
["Collision télékinétique"] = {
323116,
323124,
323126,
323222,
323223,
1252635,
},
["Vol sombre"] = {
323117,
323227,
323260,
323337,
324755,
324757,
338627,
338930,
338944,
338951,
339011,
339020,
339798,
339805,
339994,
340114,
340122,
340434,
343494,
343495,
353151,
},
["[DNT] Zone Aura: Unempowered Bell"] = {
323119,
},
["[DNT] Zone Aura: Empowered Bell"] = {
323120,
},
["Carillon de pureté surpuissant"] = {
323121,
},
["Barre d’énergie de Frappe haineuse"] = {
323122,
},
["Tempête stellaire d’anima"] = {
323123,
323133,
323136,
323576,
345493,
345498,
345503,
345504,
},
["Barre d’énergie du boss abomination"] = {
323125,
},
["Tonalité parfaite"] = {
323127,
323128,
323132,
},
["Répulsion télékinétique"] = {
323129,
323134,
323135,
},
["Obéissance forcée"] = {
323138,
324639,
},
["Bewildering Pollen (Lockout Aura)"] = {
323145,
},
["[DNT] Ping Alexandros and Xandria to Fight Antolyte"] = {
323147,
},
["Étreinte ténébreuse"] = {
323149,
325697,
},
["Empalement d’anima"] = {
323155,
323157,
},
["Sabotage acerbe"] = {
323159,
323207,
},
["Accusé"] = {
323162,
},
["Accusation"] = {
323164,
331299,
},
["Lighting Kit 1"] = {
323165,
},
["Imprégner le cocon"] = {
323169,
324624,
},
["Jugement : orgueil"] = {
323170,
},
["Right Answer [DNT]"] = {
323172,
},
["Puissance laser de la maldracite"] = {
323175,
},
["[DNT] General Trigger 6 - Distract"] = {
323176,
},
["Larmes de la forêt"] = {
323177,
323187,
323197,
323202,
323203,
323263,
},
["Jugement : colère"] = {
323179,
},
["Jugement : lâcheté"] = {
323181,
},
["Jugement : cupidité"] = {
323183,
},
["Jugement : hypocrisie"] = {
323185,
},
["Cancel: Accused Aura [DNT]"] = {
323196,
},
["[DNT] Crystal Ping"] = {
323200,
},
["Do Not Give Attribute Credit [DNT]"] = {
323204,
},
["Wrong Answer [DNT]"] = {
323205,
},
["Parasol - Venthyr Female [DNT]"] = {
323206,
},
["Avantage : eau imprégnée d’anima"] = {
323208,
},
["Aura Cast Unit Test"] = {
323214,
323219,
},
["Renouveau d’anima"] = {
323229,
323394,
323395,
323400,
338802,
},
["Souffrance déchaînée"] = {
323230,
323232,
323236,
354114,
1236954,
1236955,
1236956,
1237687,
},
["Periodic: Cast Missile (Ember Court) [DNT]"] = {
323233,
},
["Missile: Summon Manifestation (Ember Court) [DNT]"] = {
323234,
},
["Summon Manifestation (Ember Court) [DNT]"] = {
323235,
},
["Flaque d’anima"] = {
323250,
},
["Avantage : couronne d’honneur"] = {
323289,
},
["Avantage : garde-robe ensorcelée"] = {
323290,
},
["Avantage : champignons rebondissants"] = {
323291,
},
["Avantage : cloche de ralliement"] = {
323293,
},
["Avantage : théière porte-bonheur de Tubbins"] = {
323294,
},
["Avantage : os de Nonosse"] = {
323295,
},
["Avantage : bassin à purotins festif"] = {
323296,
},
["Avantage : avantage 9"] = {
323297,
},
["Avantage : Permis de courses de brouettes"] = {
323298,
},
["Avantage : avantage 11"] = {
323299,
},
["Avantage : avantage 14"] = {
323300,
},
["Avantage : avantage 13"] = {
323301,
},
["Avantage : avantage 12"] = {
323302,
},
["Avantage : avantage 15"] = {
323303,
},
["Voler jusqu’au temple du Courage avec Xandria"] = {
323306,
},
["Upgrade Catalyst To Rare (temp name)"] = {
323310,
},
["[DNT] Necro Ping"] = {
323314,
329816,
},
["[DNT] General Trigger 7 - Get Brush"] = {
323321,
},
["FX Test Enchant - Low"] = {
323326,
},
["Crochet à viande de Choc attendrisseur"] = {
323327,
332629,
},
["Transport de rocher"] = {
323335,
406609,
407983,
408279,
},
["[DNT] Spider Ping"] = {
323338,
328119,
},
["Témel !"] = {
323339,
323340,
},
["Ténèbres tenaces"] = {
323347,
323365,
323378,
419670,
419671,
},
["Sentence de Xandria"] = {
323366,
323403,
},
["Colère de Xandria"] = {
323367,
},
["Test de Tourment"] = {
323369,
323817,
323818,
324132,
},
["Ghost Shadowy Visual"] = {
323370,
},
["[DNT] Ping Questgiver"] = {
323371,
325135,
},
["Parasol « 100% sûr » de Théotar"] = {
323374,
323408,
323472,
},
["[DNT] Near Training Gem"] = {
323377,
},
["[DNT] Summon Area Trigger"] = {
323379,
324962,
325576,
335369,
},
["Libération de péché"] = {
323380,
323381,
328341,
},
["[DNT] Anima Pick Up Visual"] = {
323383,
},
["Impact de ramassage d’anima"] = {
323384,
},
["[DNT] Clean Up"] = {
323386,
338645,
422309,
422311,
1285468,
},
["Rituel de malheur"] = {
323392,
323393,
323398,
323401,
323412,
323414,
328791,
328861,
328872,
328893,
335338,
335345,
343986,
},
["Vagabondage de Bloup"] = {
323396,
323399,
327186,
},
["Suivi des soins"] = {
323397,
},
["Renvoi de culpabilité"] = {
323402,
},
["Message important"] = {
323404,
},
["Stèle du vice fracassante"] = {
323405,
},
["Incision déchiquetée"] = {
323406,
},
["Étape : envoyer les rafraîchissements (JDA)"] = {
323417,
},
["Marque de la Croisade inférieure"] = {
323421,
},
["Marque de la Croisade"] = {
323422,
334208,
},
["Marque de la Croisade supérieure"] = {
323423,
},
["Parasol volant non identifié"] = {
323424,
},
["Atterrissage de gelée"] = {
323426,
},
["Dissolution du Bastion"] = {
323429,
325635,
},
["Zone de fin"] = {
323430,
},
["Dévorer le monde"] = {
323433,
323873,
},
["Stigmate d’orgueil"] = {
323437,
338903,
},
["Exit Vignette"] = {
323439,
},
["Vignette Area Trigger"] = {
323440,
},
["Affaiblissement d’orgueil caché"] = {
323441,
},
["Assaut caustique"] = {
323444,
},
["Toxine d’anima"] = {
323446,
},
["Charme de Reldorn"] = {
323447,
323448,
},
["Handmade Parasol (Permanent) [DNT]"] = {
323449,
},
["Channel Counter"] = {
323451,
323452,
323512,
323513,
},
["[DNT] Moonberry Dye"] = {
323453,
},
["Visual [DNT]"] = {
323454,
324282,
396939,
404787,
405163,
405889,
406715,
409193,
409393,
409731,
409737,
409753,
409781,
409823,
409827,
410302,
410304,
410348,
410350,
411619,
411951,
411953,
412404,
412511,
413952,
416239,
422249,
422640,
433864,
433868,
454499,
463995,
464229,
470568,
471868,
472381,
472623,
474706,
474708,
1219669,
1223043,
1224016,
1224529,
1224530,
1224549,
1224648,
1226644,
1227354,
1227364,
1227374,
1231321,
1231647,
1232744,
1235124,
1243647,
1256886,
1257050,
1263162,
1265049,
1270642,
1270854,
1270878,
1270891,
1270892,
1285021,
1285023,
1287952,
},
["Chute lente + Chute amortie"] = {
323459,
342286,
1285736,
},
["Jake Test Spell [DNT]"] = {
323460,
},
["Holding Chalice [DNT]"] = {
323465,
},
["Supplantation de la couleur d’affichage"] = {
323466,
331569,
382054,
404575,
408412,
408444,
440590,
1217175,
1224574,
1225230,
1235414,
1236166,
1247531,
1251590,
1289861,
1289862,
},
["Chute de purotin"] = {
323467,
},
["[DNT] Anima Impact"] = {
323469,
},
["Lancer de fendoir"] = {
323471,
323489,
323496,
327389,
},
["Invocation du général Draven"] = {
323475,
},
["Rituel de défi"] = {
323479,
},
["Sauvetage !"] = {
323484,
323487,
},
["I'm Busy [DNT]"] = {
323490,
},
["Solvant volatil : humanoïde"] = {
323491,
},
["Effet mythique de Bombe d’anima"] = {
323495,
},
["Solvant volatil : aberration"] = {
323497,
},
["Solvant volatil : bête"] = {
323498,
},
["Solvant volatil : démon"] = {
323500,
},
["Solvant volatil : draconien"] = {
323502,
},
["Solvant volatil : élémentaire"] = {
323504,
},
["Solvant volatil : géant"] = {
323506,
},
["Solvant volatil : créature mécanique"] = {
323507,
},
["Solvant volatil : mort-vivant"] = {
323509,
323510,
},
["[DNT] Fake Combat"] = {
323522,
323532,
1263298,
1318896,
},
["[DNT] Fake Attack"] = {
323525,
323530,
323533,
323534,
1263299,
1263300,
},
["Étape : lancer Cérémonie de clôture ! (JDA)"] = {
323527,
},
["Pénétrer dans Tourment"] = {
323528,
328145,
328160,
334551,
338288,
339269,
339304,
342935,
344389,
344642,
},
["Étape : lancer Tribut (JDA)"] = {
323529,
},
["Dévitaliser"] = {
323531,
},
["Héraut des festivités"] = {
323535,
},
["[DNT] Channel Anima (Ritual Crystals)"] = {
323539,
},
["Murmure féérique"] = {
323541,
},
["Suintement visqueux"] = {
323542,
323543,
},
["Frénésie vorace"] = {
323546,
323557,
337045,
355315,
},
["Orgueil grandissant"] = {
323548,
323549,
324659,
333423,
},
["Statue de brute vive-pierre"] = {
323550,
},
["Salve de puissance"] = {
323552,
},
["Credit - Sinstone A Examined [DNT]"] = {
323555,
},
["Bataille de nourriture !"] = {
323562,
323574,
},
["Lancer de la gélatine"] = {
323563,
327880,
},
["Salir"] = {
323565,
323571,
},
["Projection violette"] = {
323566,
1216110,
},
["Essence renversée"] = {
323567,
323569,
332332,
332334,
},
["Projection verte"] = {
323568,
1216108,
},
["Peste roulante"] = {
323572,
328031,
330098,
331922,
},
["Charge ensanglantée"] = {
323575,
328032,
},
["Free Hands [DNT]"] = {
323580,
},
["Miroir nathrian"] = {
323581,
323582,
345767,
},
["Dessert Destruction [DNT]"] = {
323584,
},
["Portail de la nécropole"] = {
323585,
338899,
338900,
},
["En cours de vérification"] = {
323586,
384104,
388416,
416077,
},
["Bénédiction des Yeux"] = {
323591,
},
["Venin de veuve"] = {
323592,
},
["Holding Cake [DNT]"] = {
323595,
344322,
},
["Clé du niveau 6"] = {
323596,
},
["Procession spectrale"] = {
323597,
323743,
},
["Clé du niveau 11"] = {
323598,
},
["Clé du niveau 16"] = {
323600,
},
["Clé du niveau 21"] = {
323601,
},
["Mains propres"] = {
323602,
},
["Ambroisie au miel houblonné"] = {
323603,
},
["Miel houblonné"] = {
323604,
},
["Fixation obsessive"] = {
323605,
323650,
323656,
},
["Sombre dévastation"] = {
323608,
323681,
324170,
1304925,
1304929,
1304930,
1304945,
1304946,
1304947,
1316062,
},
["Bottines de l’âme"] = {
323609,
323612,
},
["Sacrifice inébranlable"] = {
323610,
},
["Fardeau du pécheur"] = {
323611,
},
["Péché débordant"] = {
323613,
323635,
},
["Pulsation croissante de cocon du jardin"] = {
323616,
},
["Imprégnation d’esprit"] = {
323617,
347873,
347875,
347876,
347877,
347878,
347879,
347880,
347881,
347882,
347883,
347884,
347885,
},
["Objet inhabituel du jardin de Sylvarden"] = {
323628,
},
["Objet rare du jardin de Sylvarden"] = {
323630,
},
["[DNT] Consume Souls"] = {
323631,
},
["Objet épique du jardin de Sylvarden"] = {
323632,
},
["[DNT] Eating Souls"] = {
323633,
333869,
},
["La traque"] = {
323639,
323802,
323996,
333762,
333883,
337431,
345335,
345396,
345422,
345423,
348302,
362220,
362221,
362222,
362224,
370965,
370966,
370967,
370968,
370969,
370970,
370971,
370973,
440340,
1227669,
1227809,
1227811,
1227823,
1227838,
1227846,
1227847,
1237067,
1245835,
1246167,
1246168,
1246169,
1252509,
1252535,
1301674,
1305801,
1305802,
1305805,
1305808,
},
["Bave touchée par l’Antre"] = {
323642,
323643,
323644,
323645,
},
["Holding Mushroom 1 [DNT]"] = {
323653,
},
["Éruption gazeuse"] = {
323655,
323661,
323664,
341694,
341695,
341696,
},
["Poison massacreur"] = {
323658,
323659,
323660,
323662,
},
["Sorts kyrians"] = {
323663,
},
["Corruption putride"] = {
323670,
},
["Credit - Sinstone B Examined [DNT]"] = {
323671,
},
["Credit - Sinstone C Examined [DNT]"] = {
323672,
},
["Jeux d’esprit"] = {
323673,
323701,
323705,
323706,
323707,
337051,
375901,
375902,
375903,
375904,
375905,
440339,
},
["Frappes ravageuses"] = {
323675,
323676,
},
["Chair putride"] = {
323680,
},
["Faille aspirante"] = {
323683,
323685,
323825,
},
["Grasping Rift Creature Cosmetics"] = {
323686,
},
["Blessures putrides"] = {
323689,
323726,
},
["Pourriture d’âme"] = {
323693,
323718,
323733,
323734,
325640,
331623,
337444,
340655,
358272,
386997,
386998,
440348,
},
["Viande contaminée"] = {
323694,
},
["Orbe de communication"] = {
323697,
},
["Donner congé"] = {
323699,
},
["Ping Self: Start Work (-Attribute) [DNT]"] = {
323700,
},
["Exanimation"] = {
323702,
323709,
},
["Tubbins's Tea (Permanent) [DNT]"] = {
323704,
},
["Rempart nécrotique"] = {
323713,
349868,
},
["Plongeon kyrian"] = {
323715,
323717,
332689,
332690,
332870,
332872,
},
["Poudre magique"] = {
323723,
},
["Feuilles temporelles"] = {
323725,
},
["Déguisement lunaire"] = {
323729,
},
["Anim Replacement - Hover"] = {
323731,
},
["Téléportation de miroir : Tombe-Vice"] = {
323738,
},
["Impact résiduel"] = {
323739,
},
["Visage éphémère"] = {
323741,
},
["Téléportation de miroir : chambre Oubliée"] = {
323742,
},
["Appel au Bastion"] = {
323746,
323751,
},
["Piétinement de la chair"] = {
323748,
},
["Réceptacle d’expiation"] = {
323749,
323848,
335365,
335368,
},
["Player Choice 1"] = {
323754,
},
["Vitalité d’âme"] = {
323755,
},
["Initial Spawns [DNT]"] = {
323756,
337266,
},
["Repli stratégique"] = {
323757,
323758,
},
["Résidu de chair"] = {
323759,
},
["Escarmouche éternelle"] = {
323760,
323879,
323889,
},
["Liens éternels"] = {
323761,
323923,
},
["Caractéristiques sacrées"] = {
323762,
},
["Téléportation de miroir : province des Braises"] = {
323763,
},
["Convoquer les esprits"] = {
323764,
337433,
391528,
440335,
},
["Ping de la fille du massacre"] = {
323765,
},
["Défi d’Éméni"] = {
323766,
},
["Incantation IA - Réparation"] = {
323767,
},
["Kill Credit: Open Battered Chest"] = {
323774,
},
["Step: Start Tribute (JDA)"] = {
323776,
},
["Colère tyrannique"] = {
323778,
},
["Choking Gas Visuals"] = {
323784,
},
["Fleur-de-nuit sauvage"] = {
323787,
},
["Manifestation de l’envie"] = {
323788,
323789,
},
["Script de la scène"] = {
323795,
},
["Combiner les poussières d’âme"] = {
323796,
},
["Combiner les éclats sacrés"] = {
323797,
},
["Tap Ping"] = {
323803,
},
["Chercheur sombre"] = {
323804,
},
["Stand Var 0"] = {
323805,
},
["Contour lumineux"] = {
323806,
328196,
},
["Flou perçant"] = {
323810,
323821,
335915,
},
["Bile palpitante"] = {
323811,
},
["Barre de charge de Dispositif explosif"] = {
323812,
},
["Piercing Blur Cosmetic Shadowy Visual"] = {
323814,
},
["Barre d’énergie de Dispositif explosif"] = {
323815,
},
["Vengeresse désavouée"] = {
323816,
},
["Rempart éternel (haut)"] = {
323820,
},
["Gelée vorace"] = {
323826,
323843,
348448,
},
["Infused - TESTING VISUALS"] = {
323830,
},
["Emprise mortelle"] = {
323831,
},
["Damné"] = {
323833,
323834,
},
["Réanimation damnée"] = {
323835,
323837,
},
["Dispersion de poudre"] = {
323836,
},
["Ouvrir la porte brumeuse"] = {
323839,
323844,
},
["Ruée funeste"] = {
323845,
323846,
323880,
},
["Neutraliser le catalyseur"] = {
323847,
},
["Soul Cosmetics"] = {
323850,
},
["Pulsation de l’Au-delà"] = {
323852,
323853,
},
["Parole de Nathria"] = {
323858,
323859,
},
["Enfouissement virulent"] = {
323860,
323861,
},
["Sacoche de peste de Marileth"] = {
323866,
323870,
},
["Aura de forge"] = {
323868,
},
["Spotlight Cosmetic"] = {
323869,
},
["Play Scene (DNT)"] = {
323872,
324492,
344999,
346561,
346600,
406718,
456357,
},
["Credit - Ingredient A Mixed [DNT]"] = {
323874,
},
["Credit - Compelled Venthyr Resolved [DNT]"] = {
323875,
},
["Empoisonner la bouteille"] = {
323876,
},
["Laser digital X-trême Echo"] = {
323877,
323895,
323900,
323903,
323992,
324011,
324047,
},
["Enveloppement brumeux"] = {
323881,
323888,
},
["Oblitérer l’âme"] = {
323882,
323890,
323994,
325114,
325115,
325116,
},
["Tailler les haies"] = {
323883,
323886,
325465,
},
["Mojo majeur de Bownsamdi"] = {
323884,
},
["Credit - Poison Ready [DNT]"] = {
323887,
},
["Âme de l’Antre"] = {
323906,
346798,
},
["Os gravé de runes"] = {
323911,
324358,
},
["Téléportation : siège du Primat"] = {
323912,
324272,
338624,
345729,
},
["Chair ondoyante"] = {
323913,
},
["Fil-rasoir"] = {
323914,
},
["Fermeté de l’éprouvé"] = {
323915,
},
["Émission sulfurique"] = {
323916,
324263,
347684,
},
["La liste"] = {
323917,
},
["Orteils calcifiés"] = {
323918,
324463,
},
["Ratiches grinçantes"] = {
323919,
324242,
},
["Préavis"] = {
323920,
},
["Peau sublime d’Éméni"] = {
323921,
328210,
},
["Vive-pierre tenant une cuve d’anima"] = {
323922,
},
["Javelot perce-ailes"] = {
323925,
},
["Volutombre"] = {
323927,
323928,
324072,
324108,
348749,
},
["Téléportation vers le jardin de Sylvarden"] = {
323933,
324002,
},
["Recherche d’une arme"] = {
323937,
323955,
323956,
},
["Suivi de quête Indigo"] = {
323939,
},
["Suivi de quête Calix"] = {
323942,
},
["Suivi de quête Sawn"] = {
323948,
},
["Suivi de quête Moriaz"] = {
323949,
},
["Déliement"] = {
323953,
323993,
324053,
324056,
324060,
336250,
374541,
470895,
},
["Trancher la tête"] = {
323959,
323963,
344247,
344249,
345574,
345575,
345576,
},
["Disparition du parangon"] = {
323960,
},
["Résister au contrôle"] = {
323966,
},
["Se soustraire au contrôle"] = {
323968,
},
["Demeure de la Mort"] = {
323970,
},
["Ressusciter ici"] = {
323974,
},
["[DNT] Kill Credit: Colossus"] = {
323975,
},
["[DNT] Kill Credit: Goliath 02"] = {
323976,
},
["Entre tunnel/météo"] = {
323977,
343644,
},
["[DNT] Kill Credit: Goliath 01"] = {
323979,
},
["Lien vital"] = {
323981,
323983,
323984,
},
["[DNT] Cancel Barrel Aura"] = {
323985,
},
["Courant revigorant"] = {
323987,
325025,
},
["Présence angoissante"] = {
323989,
323990,
},
["Mort d’un progéniteur"] = {
323995,
},
["Éclair du Tigre renforcé"] = {
323999,
335913,
360829,
},
["Donneur d’indice"] = {
324005,
},
["Marchande G’eza - Test de joueur"] = {
324006,
324007,
},
["Lacération des âmes"] = {
324012,
336749,
},
["Ping: Combat Stage Started (JDA)"] = {
324013,
},
["Ping: Entertainment Stage Started (JDA)"] = {
324014,
},
["Portail de Sylvarden"] = {
324015,
},
["Nécrosphère"] = {
324018,
324032,
},
["Atterrissage chaotique"] = {
324019,
},
["No Combat Credit [DNT]"] = {
324020,
362698,
},
["Carte de Sombrelune de Voracité"] = {
324035,
},
["Carte de Sombrelune de Quiétude"] = {
324036,
},
["Carte de Sombrelune de Putrescence"] = {
324037,
},
["Flacon d’esprit d’équipe"] = {
324038,
},
["Carte de Sombrelune d’Invincibilité"] = {
324039,
},
["Soupçon d’esprit d’équipe"] = {
324040,
},
["Cosmetic - Cursed Ardenweald Druid State"] = {
324042,
},
["AI Cast - Ingredient Mixed [DNT]"] = {
324055,
},
["Lancer de brise-os"] = {
324061,
},
["Désarmer"] = {
324067,
},
["Duel du sort"] = {
324069,
324121,
338833,
},
["Pointe d’os dentelée"] = {
324073,
324074,
325333,
328547,
328548,
328549,
335940,
341277,
343217,
385424,
394036,
394038,
455366,
},
["Pilote d’expédition d’honneur"] = {
324075,
},
["Duel of Fate Trigger"] = {
324076,
},
["Kill Credit: For Honor"] = {
324077,
324078,
},
["Summon Vol'jin (DNT)"] = {
324080,
324081,
},
["Teinte"] = {
324084,
353614,
},
["Radiance éclatante"] = {
324086,
324092,
325742,
325747,
325752,
327107,
337778,
372986,
},
["Renfort d’armure désolé"] = {
324087,
},
["Renfort d’armure désolé lourd"] = {
324088,
},
["Essence de Z’rali"] = {
324089,
},
["Transcender la chair"] = {
324091,
},
["Clue 01  (DNT)"] = {
324093,
},
["Clue 02  (DNT)"] = {
324095,
},
["Chacun pour soi"] = {
324099,
},
["Téléportation : Toxxulanar"] = {
324100,
},
["[DNT] Greeter Image Spawn"] = {
324101,
},
["[DNT] Armor Rack Credit"] = {
324107,
},
["Marque de l’inquisiteur"] = {
324110,
},
["Activation de caisse des négociants"] = {
324111,
},
["Trait pernicieux"] = {
324112,
326829,
338003,
},
["Lancer de déchets"] = {
324115,
354572,
},
["[DNT] Spawn Slime"] = {
324116,
324120,
},
["Sorts de couverture - interaction"] = {
324117,
324124,
324302,
330056,
330058,
},
["Poison bu"] = {
324125,
},
["À la bonne vôtre !"] = {
324126,
},
["Invocation d’un coffre à souvenirs"] = {
324130,
},
["[DNT] Spawn Caster"] = {
324133,
324134,
},
["[DNT] Spawn Melee"] = {
324135,
324136,
324137,
},
["[DNT] Summon Kleia"] = {
324138,
325731,
326904,
331177,
331792,
331793,
},
["[DNT] Spawn Void Lord"] = {
324139,
324140,
},
["Bannière du conquérant"] = {
324143,
325788,
325862,
335931,
343714,
},
["[DNT] Ping Kleia 02"] = {
324144,
},
["Foulée sombre"] = {
324146,
324148,
324154,
},
["Tir écorcheur"] = {
324149,
337046,
},
["[DNT] Spawn Voidcaller"] = {
324151,
324152,
},
["Ciseler"] = {
324155,
324157,
338716,
},
["Marque de l’écorcheur"] = {
324156,
},
["État du vortex"] = {
324158,
},
["Porter un gland d’anima"] = {
324159,
324681,
},
["Traumatisme surmonté"] = {
324161,
},
["[DNT]UseStanding: Fungus"] = {
324162,
},
["AI Cast - Propose Toast [DNT]"] = {
324166,
},
["Lancer un gland d’anima"] = {
324168,
},
["Kill Credit: Seed Hunting"] = {
324169,
},
["[DNT] Bench Kicker"] = {
324173,
324174,
},
["Projectile de Ruée funeste"] = {
324175,
324176,
324177,
},
["Pousser une brouette de champignons"] = {
324178,
},
["Clé du niveau 26"] = {
324179,
},
["Clé du niveau 31"] = {
324180,
},
["Clé du niveau 36"] = {
324181,
},
["Clé du niveau 41"] = {
324182,
},
["Créature des marais"] = {
324187,
},
["Invocation du parangon de pureté"] = {
324188,
},
["Grâce purificatrice"] = {
324189,
324191,
},
["Summon Ashamane (DNT)"] = {
324192,
},
["Summon Ashamane  (DNT)"] = {
324193,
},
["Missive de Polyvalence"] = {
324195,
},
["Missive de Maîtrise"] = {
324196,
},
["Missive de Coup critique"] = {
324197,
},
["Missive de Hâte"] = {
324198,
},
["Camouflage d’Ashamane"] = {
324203,
324207,
},
["Charge de chasseur des ombres"] = {
324204,
},
["Charge de Vol’jin"] = {
324208,
},
["Effondrement gazeux"] = {
324209,
324211,
324217,
324218,
},
["Téléportation vers le lieu de reconnaissance des négociants"] = {
324214,
324219,
334210,
},
["Ashamane's Stealth (DNT)"] = {
324215,
},
["Portemort"] = {
324220,
335936,
},
["Rituel kyrian"] = {
324223,
},
["Forme de mort"] = {
324227,
324233,
},
["Lame de coupe"] = {
324230,
324232,
},
["Disparition des Venthyrs du donjon des catacombes"] = {
324234,
},
["Door of Shadows Cosmetic Dissolve In"] = {
324235,
},
["Retraite de couverture du général Kaal"] = {
324244,
},
["Chantier de reconstruction"] = {
324246,
},
["Sinful Revelation - Passive (DNT)"] = {
324250,
},
["Summon Hir'eek (DNT)"] = {
324255,
324261,
},
["Récupération verdoyante"] = {
324262,
428715,
428716,
428721,
428730,
},
["Porte des ombres (arrivée)"] = {
324265,
336934,
},
["Summon Shadra (DNT)"] = {
324267,
324268,
},
["Porte des ombres (départ)"] = {
324269,
},
["Graine d’anima mûre"] = {
324273,
324274,
},
["[DNT] Crown and Seed Cosmetic"] = {
324275,
},
["[DNT] Vyraz Spawns Ping"] = {
324276,
},
["[DNT] Mining Maldraxxian Living Ore - Effects"] = {
324277,
},
["[DNT] Purify Armor Pieces"] = {
324278,
},
["[DNT] Marileth Ping"] = {
324279,
},
["Récupération de flamme éternelle"] = {
324280,
},
["Cellule de confinement"] = {
324281,
345763,
345764,
345765,
345990,
348006,
348031,
348032,
},
["Os imprégnés de gelée"] = {
324284,
},
["Porter une bannière"] = {
324286,
384988,
388150,
388179,
388191,
},
["Constellation divine"] = {
324287,
324337,
324339,
324340,
342065,
345609,
},
["Lance grimpante"] = {
324289,
324336,
324341,
},
["Visage ténébreux"] = {
324291,
},
["Forge d’âmes"] = {
324292,
357623,
},
["Cri rauque"] = {
324293,
},
["Show Attributes Sidebar [DNT]"] = {
324294,
},
["Ambush Test"] = {
324296,
324299,
},
["Barre d’énergie du bouclier de gelée"] = {
324300,
},
["Tome rituel"] = {
324303,
},
["Barre d’énergie de la gelée"] = {
324304,
},
["Saturation d’anima"] = {
324307,
324317,
},
["[DNT] Heirmir Ping"] = {
324313,
},
["Bâton de renégat"] = {
324316,
324319,
},
["Ember Court: Owner Aura (Periodic) [DNT]"] = {
324318,
},
["Kill Credit [DNT]"] = {
324320,
334029,
334395,
338355,
338725,
338830,
339138,
345283,
345284,
347099,
350409,
350779,
350820,
351647,
351751,
351802,
351803,
351804,
351817,
352004,
370755,
371173,
371658,
372928,
372984,
373066,
374404,
377916,
378265,
379042,
382198,
382202,
382208,
382209,
382655,
382881,
382910,
383053,
383054,
383056,
383711,
383720,
383721,
384199,
385430,
385437,
385439,
385445,
385447,
385526,
386261,
387530,
388494,
390390,
398169,
398425,
398554,
398972,
399068,
399083,
400118,
400167,
400170,
400178,
400194,
400257,
400551,
400552,
400553,
400558,
401143,
401499,
404253,
404863,
404886,
406567,
406930,
407455,
407588,
407634,
408312,
410767,
413055,
414037,
414292,
416079,
416838,
417024,
418169,
418195,
418494,
418495,
418496,
418761,
419122,
419142,
420506,
420957,
421995,
423446,
423528,
424480,
424485,
424486,
427131,
430943,
431069,
432413,
433278,
434280,
435418,
435419,
435430,
435431,
435432,
435462,
435495,
436183,
438858,
439423,
440304,
441401,
441847,
441862,
441873,
442724,
442738,
446263,
446366,
446375,
447095,
448214,
450161,
450398,
450655,
450656,
450657,
451534,
451544,
451545,
451566,
453108,
458398,
458435,
459046,
459758,
460632,
461271,
461620,
461899,
462380,
462484,
462485,
462652,
463141,
463341,
464049,
464050,
464051,
464052,
464153,
464154,
464155,
464156,
464715,
464831,
466704,
466887,
470957,
471879,
472258,
472974,
472975,
474371,
1214868,
1215151,
1215723,
1215772,
1215939,
1215954,
1215976,
1216117,
1216184,
1216452,
1216707,
1217118,
1218449,
1218455,
1218460,
1219200,
1219300,
1220630,
1222962,
1222971,
1224017,
1224440,
1224910,
1225153,
1225376,
1225538,
1226519,
1226762,
1226764,
1226765,
1227003,
1227326,
1227504,
1227506,
1227522,
1228517,
1231451,
1231474,
1235607,
1236529,
1236885,
1237190,
1237582,
1237912,
1237994,
1238081,
1238313,
1238688,
1244236,
1244338,
1248961,
1248968,
1251768,
1252422,
1254243,
1254327,
1256258,
1260491,
1270789,
1276486,
1277010,
1278048,
1279527,
1279781,
1282460,
1282476,
1284743,
1284744,
1284745,
1284746,
1284747,
1284748,
1286181,
1286182,
1286866,
1288138,
1288353,
1288445,
1288448,
1288468,
1296493,
1296494,
1319904,
},
["Masque de Bwonsamdi"] = {
324322,
324324,
},
["Mutisme"] = {
324325,
324338,
324379,
},
["Malédiction funeste améliorée"] = {
324326,
},
["Escarmouche"] = {
324327,
328198,
334325,
1257107,
},
["Maw Bestiary Test"] = {
324328,
},
["Force Cast: Play Socialize Anims [DNT]"] = {
324342,
},
["[DNT] Combat Blocker"] = {
324344,
},
["[DNT] Swirl Cosmetic"] = {
324347,
},
["Répit crépusculaire"] = {
324355,
},
["Attirer"] = {
324359,
324364,
358494,
},
["Vents ravageurs"] = {
324362,
324372,
},
["Poursuite crépusculaire"] = {
324367,
},
["Barrage atténué"] = {
324368,
324369,
324370,
342654,
},
["Rouleau de corde"] = {
324371,
406461,
},
["Longévité alchimique"] = {
324375,
},
["Longévité culinaire"] = {
324376,
},
["Faux glaciale"] = {
324381,
},
["Pointes glaciales"] = {
324387,
324391,
},
["[DNT] Test Sound Anima Bastion Bolt"] = {
324389,
},
["Pointes tombales"] = {
324390,
},
["Rapière équipée"] = {
324404,
},
["Énergie interdite"] = {
324409,
},
["[DNT] Eat Me"] = {
324410,
},
["Draining Essence (DNT)"] = {
324411,
324412,
335387,
335388,
335391,
335392,
},
["Manger le cocon"] = {
324413,
},
["[DNT] Ping Alexandros and Xandria to Chat about Bastion"] = {
324415,
},
["Invocation de gelée méphitique"] = {
324416,
},
["Anima de Vol’jin"] = {
324419,
},
["[DNT] Test Sound Anima Bastion Nova"] = {
324420,
},
["Projectile d’Attaque éclair redoutable"] = {
324421,
324423,
},
["VERS : groupe 1"] = {
324422,
},
["VERS : point de départ"] = {
324426,
340135,
340136,
340137,
340138,
},
["Gauntlet Controller Aura"] = {
324430,
},
["Toucher des Affres"] = {
324433,
337930,
},
["Flag Quest: WQ13a (Theotar) [DNT]"] = {
324434,
},
["Flag Quest: WQ13b (Vulca) [DNT]"] = {
324435,
},
["Flag Quest: WQ13c (Gubbins and Tubbins) [DNT]"] = {
324436,
},
["Flag Quest: WQ13d (Lost Sybille) [DNT]"] = {
324437,
},
["Jambes cartilagineuses"] = {
324440,
324523,
},
["Néphrite de foyer"] = {
324441,
324547,
},
["[DNT] Test Sound Anima Bastion Channel Beam"] = {
324446,
},
["Lacération tranchante"] = {
324447,
},
["Manifestation de la mort"] = {
324449,
324514,
},
["Barde en cuir désolé"] = {
324454,
324456,
},
["Appel à Zolramus"] = {
324455,
325850,
},
["Invocation de gelée vivante"] = {
324460,
},
["[DNT] Sha'lor Gormling Reactions"] = {
324461,
324462,
},
["[DNT] Cancel Sha'lor Gormling Reactions"] = {
324468,
},
["VERS : voie sans issue 1"] = {
324472,
},
["Pré-incantation"] = {
324474,
326029,
},
["Fontaine d’anima"] = {
324475,
327465,
327472,
327473,
327475,
327482,
327485,
327493,
328467,
328470,
328471,
328472,
329340,
338007,
338009,
338012,
338013,
346585,
},
["VERS : groupe 2"] = {
324476,
},
["Lance chargée d’anima"] = {
324483,
},
["[DNT] Test Sound Anima Bastion Channel Omni"] = {
324486,
},
["VERS : voie sans issue 2"] = {
324487,
},
["VERS : groupe 3"] = {
324489,
},
["Ping Summons [DNT]"] = {
324495,
},
["Lancer le combat du général Kaal"] = {
324496,
},
["VERS : voie sans issue 3"] = {
324502,
},
["[DNT] Summon: Famu the Infinite"] = {
324507,
324508,
},
["Marcheur préhensile"] = {
324509,
324510,
324512,
324517,
},
["Renforcement d’os gravé de runes"] = {
324516,
},
["Thé des ombres vivantes"] = {
324521,
},
["Piétinement pestiféré"] = {
324527,
331236,
333424,
333425,
333426,
446477,
459022,
459024,
},
["Ping Scout"] = {
324529,
},
["VERS : groupe 4"] = {
324530,
},
["[DNT] Brazier Visual 01"] = {
324531,
},
["VERS : groupe 5"] = {
324532,
},
["[DNT] Brazier Visual 02"] = {
324533,
},
["Death Elemental Cosmetics"] = {
324534,
},
["Mal élevé"] = {
324535,
340612,
346526,
346527,
346584,
346802,
},
["Libellumes capturées"] = {
324537,
324551,
330812,
343958,
359105,
},
["VERS : voie sans issue 4"] = {
324538,
},
["Défi en cours"] = {
324539,
},
["Flèches d’anima"] = {
324541,
},
["[DNT] Beam"] = {
324543,
},
["Interact (Fade to Black and Summon) [DNT]"] = {
324544,
324570,
324580,
324585,
333407,
},
["Harmonisation de néphrite de foyer"] = {
324545,
324559,
},
["Annuler les libellumes"] = {
324546,
},
["Inspection des environs"] = {
324548,
324633,
},
["Summon Lost Sybille [DNT]"] = {
324550,
},
["VERS : voie sans issue 5"] = {
324552,
},
["VERS : fin"] = {
324553,
},
["Histoire de Sybille l’égarée"] = {
324554,
},
["Reverse Cast: Lost Sybille Ride [DNT]"] = {
324555,
},
["Credit - Dredger 1 (Cob)  Questioned Credit  [DNT]"] = {
324556,
},
["Teleport to Mad Duke's Parlor [DNT]"] = {
324558,
},
["Credit - Dredger 2 (Dob)  Questioned Credit  [DNT]"] = {
324560,
},
["Credit - Dredger 3 (Slob)  Questioned Credit  [DNT]"] = {
324561,
},
["Cascade d’anima"] = {
324563,
324564,
324565,
324566,
324643,
324646,
324647,
324648,
},
["Summon Theotar [DNT]"] = {
324571,
},
["Reverse Cast: Theotar Ride [DNT]"] = {
324572,
},
["Histoire de Théotar"] = {
324573,
},
["Histoire de Vulca"] = {
324576,
},
["Reverse Cast: Vulca Ride [DNT]"] = {
324577,
},
["Sort de débutant"] = {
324578,
},
["Histoire de Gubbins et Tubbins"] = {
324582,
347809,
},
["Reverse Cast: Tubbins Ride [DNT]"] = {
324583,
},
["Vérification de cible du Défi"] = {
324588,
},
["Conversation - Dungeon Intro Start"] = {
324590,
},
["Époussetage de la théière porte-bonheur"] = {
324591,
},
["AICast: Find Teapot [DNT]"] = {
324592,
},
["Vers Oribos"] = {
324594,
351237,
},
["Porte un burin + taille des gemmes (assis)"] = {
324597,
},
["État cendreux"] = {
324598,
},
["Drinking Tea With Parasol (Sitting) [DNT]"] = {
324602,
},
["Vents cendreux"] = {
324603,
},
["Drinking Two Teas (Sitting) [DNT]"] = {
324606,
},
["Protection fumante"] = {
324607,
},
["Piétinement chargé"] = {
324608,
425149,
},
["Arme animée"] = {
324609,
},
["Planter une graine d’âme"] = {
324625,
},
["Libération de l’esprit réhabilité"] = {
324626,
},
["Check: Skip to Start 2 Location [DNT]"] = {
324628,
347702,
},
["[DNT] Kill Credit: Activate Extractor"] = {
324630,
},
["Appel revigorant"] = {
324634,
324636,
324638,
},
["Arrachage de parasol"] = {
324640,
},
["AICast: Find Parasol [DNT]"] = {
324641,
},
["Has Tools [DNT]"] = {
324642,
},
["[DNT] Expel Anima"] = {
324644,
},
["[DNT] Broker Chain on Cage"] = {
324645,
},
["Brandir le parasol"] = {
324651,
},
["Peste débilitante"] = {
324652,
331238,
446475,
},
["Invocation du parangon d’humilité"] = {
324653,
},
["[DNT] Test Sound Anima Bastion Bolt Heavy"] = {
324654,
},
["[DNT] Kneel Stun"] = {
324655,
},
["Trait de démence"] = {
324657,
},
["[DNT] Ruiner Smash"] = {
324658,
},
["Flèche d’anima"] = {
324661,
324664,
},
["Plasma ionisé"] = {
324662,
},
["Descente du duc"] = {
324666,
},
["[DNT] Combat Tracker"] = {
324668,
376809,
},
["Tasse de thé"] = {
324669,
},
["Explosion archonique"] = {
324670,
324671,
324705,
},
["Quitter le scénario"] = {
324672,
},
["Ping Ghost"] = {
324673,
},
["Parasol - Venthyr Male [DNT]"] = {
324676,
},
["Summon: Venthyr Loc 1 [DNT]"] = {
324677,
},
["Summon: Venthyr Loc 2 [DNT]"] = {
324678,
},
["Force Cast: Ambushers [DNT]"] = {
324679,
324828,
},
["Corruption - Élan mortel 1"] = {
324680,
},
["Coup en traître"] = {
324683,
},
["Soif de graines"] = {
324684,
},
["Invocation de gland d’anima"] = {
324685,
},
["Ping Stoneborn"] = {
324686,
},
["Porte de la Mort"] = {
324690,
324698,
324702,
324729,
326960,
334644,
334944,
},
["Torrent de cendres"] = {
324691,
324692,
358625,
},
["Anima Band Test"] = {
324700,
},
["Dissolution d’Essence de Z’rali"] = {
324703,
},
["Porte de cellule"] = {
324704,
324769,
324820,
325354,
328353,
328369,
329469,
},
["Zrali Cosmetic Dissolve"] = {
324707,
},
["Hold Tea - Venthyr [DNT]"] = {
324710,
325899,
},
["AICast: Find Toolkit [DNT]"] = {
324715,
},
["Inspection des outils de vitrier"] = {
324716,
},
["Bénédiction du vestige d’âme"] = {
324717,
},
["Déclencheur de sauveur d’âme"] = {
324720,
},
["Porte ouverte"] = {
324721,
},
["Lacération d’éclats"] = {
324722,
},
["Révélateur d’indice"] = {
324723,
331482,
331517,
},
["Nova impie"] = {
324724,
337069,
344467,
344481,
344482,
344483,
344484,
344485,
347788,
},
["Ardenweald - Garden - Tutorial - Abandon"] = {
324726,
},
["Base d’indice"] = {
324727,
},
["Aura du défenseur"] = {
324736,
},
["Invocation de régisseur"] = {
324739,
328519,
329312,
332574,
341232,
341233,
341297,
341299,
},
["Téléportation d’archonte"] = {
324741,
},
["Enrage Trigger"] = {
324742,
},
["Livraison de flasque"] = {
324743,
324792,
325806,
325809,
325838,
325841,
},
["Celestial Guidance - Proc (DNT)"] = {
324747,
},
["Carry Tray [DNT]"] = {
324749,
},
["Invocation de chien d’os"] = {
324751,
324752,
},
["Simple d’esprit"] = {
324754,
},
["Coffre au trésor"] = {
324756,
},
["Frappe pourfendeuse"] = {
324758,
325163,
},
["Manifestation de la cupidité"] = {
324761,
324763,
},
["Rapport du bois de la Pénombre"] = {
324764,
},
["Rapport des Carmines"] = {
324765,
},
["Rapport d’Elwynn"] = {
324766,
},
["Transformation en gland"] = {
324767,
344527,
358856,
},
["Balise fongique"] = {
324770,
},
["Lâcher le coffre au trésor"] = {
324771,
324774,
},
["Caractéristiques éternelles"] = {
324773,
},
["Accablé par la Lumière"] = {
324775,
},
["Protection de roncépine"] = {
324776,
},
["Renforcé par l’ombre"] = {
324777,
},
["Sanglier en train de manger"] = {
324778,
},
["Ardenweald - Garden - Tutorial - Phase 3 abandon"] = {
324780,
},
["Porter un cocon"] = {
324782,
},
["Ardenweald - Garden - Tutorial - Phase 4 abandon"] = {
324783,
},
["Ardenweald - Garden - Tutorial - Phase 5 abandon"] = {
324784,
},
["Discours galvanisant"] = {
324785,
351979,
},
["Frères bagarreurs"] = {
324790,
324794,
351989,
351991,
},
["Carry Bottle [DNT]"] = {
324791,
},
["Match Target's Facing [DNT]"] = {
324793,
337591,
337596,
},
["Déflagration de gelée"] = {
324795,
408719,
412483,
412485,
412549,
},
["Lance-gelée"] = {
324796,
},
["Time Lost [DNT]"] = {
324801,
},
["Tracking Spell [DNT]"] = {
324802,
324805,
325008,
325102,
342493,
342530,
},
["Vendor Access [DNT]"] = {
324803,
},
["Rituel de délivrance"] = {
324804,
},
["Mission Access [DNT]"] = {
324806,
},
["Dismiss [DNT]"] = {
324807,
325422,
358931,
358933,
},
["Status: 0% Time [DNT]"] = {
324808,
},
["Status: 25% Time [DNT]"] = {
324809,
},
["Status: 50% Time [DNT]"] = {
324810,
},
["Status: 75% Time [DNT]"] = {
324811,
},
["[DNT] Ping Kyrian to follow Alexandros"] = {
324815,
},
["Punch Repeatedly [DNT]"] = {
324817,
351990,
},
["Cancel: Punch Repeatedly [DNT]"] = {
324818,
},
["Bricoler la serrure"] = {
324819,
},
["Flèche d’aspirant"] = {
324821,
326099,
},
["Arc d’aspirant"] = {
324822,
},
["[DNT] Flag: Bridge Crossed"] = {
324823,
},
["[DNT] Summon Darion"] = {
324826,
324827,
325479,
327516,
333606,
333657,
},
["Summon: Ghoul Loc 1 [DNT]"] = {
324829,
},
["Summon: Ghoul Loc 2 [DNT]"] = {
324830,
},
["Déformé par la Lumière"] = {
324832,
},
["Marche osseuse"] = {
324833,
},
["Brûlé par la Lumière"] = {
324834,
},
["Corruption - Élan mortel 2"] = {
324837,
},
["[DNT] Ping Xandria and Draka to Chat"] = {
324838,
},
["Corruption - Élan mortel 3"] = {
324839,
},
["Décomposition nécrotique"] = {
324840,
324841,
395937,
395938,
},
["[DNT] Body Backpack"] = {
324843,
},
["Giclée monstrueuse"] = {
324844,
},
["Corruption - Vide résonnant 3"] = {
324845,
},
["Corruption - Vide résonnant 2"] = {
324848,
},
["Corruption - Vide résonnant 1"] = {
324850,
},
["Corruption - Efficace 3"] = {
324851,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
