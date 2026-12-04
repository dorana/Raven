local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "frFR" then return end

local spells = {
["Rétribution de la nuit"] = {
1255580,
1255581,
1255582,
1255583,
1320932,
},
["Vidaeus"] = {
1255592,
1255593,
},
["Barrage ombreux"] = {
1255594,
1255624,
},
["Expérience d’alchimie estudiantine"] = {
1255596,
1255597,
1255598,
},
["Aurore radieuse"] = {
1255622,
1255623,
1255627,
},
["Résidu spectral"] = {
1255629,
},
["Sagesse infinie de Moratari"] = {
1255630,
},
["[DNT] Cosmetic - Diver Suit"] = {
1255631,
},
["[DNT] Summon Domanaar Brute"] = {
1255664,
},
["Cosmetic - Void Teleport Away [DNT]"] = {
1255667,
},
["Foulée épineuse"] = {
1255669,
1255673,
1255674,
1255675,
1255676,
1255748,
1318772,
},
["Prévisualisation du portail de la marche infinie"] = {
1255679,
1285065,
1285069,
},
["12.0 Delves - DevouringHost - Voidwhisperer: Submerge (Hufton)"] = {
1255682,
},
["Protocole de violence"] = {
1255685,
},
["[DNT] Voidlust - Guarantee next kill"] = {
1255686,
},
["Protocole de subsistance"] = {
1255687,
},
["Protocole de prédation"] = {
1255688,
},
["[DNT] Massive Smash"] = {
1255689,
},
["Soulèvement cristallin"] = {
1255690,
1255693,
1255695,
1255698,
},
["[DNT] Health Aura - Set to X"] = {
1255694,
},
["Catch Up - TWW - Abandon Wrapper 3 (DNT)"] = {
1255696,
},
["Renforcement d’orbe du Vide"] = {
1255697,
1255908,
1255909,
1257210,
1257211,
1257213,
},
["Rempart planté"] = {
1255702,
1271432,
},
["Récupérer des étagères murales en chaîne terrestre"] = {
1255714,
},
["Récupérer une tente de rangement de Bordechute"] = {
1255715,
},
["Récupérer une clôture algarie"] = {
1255716,
},
["Récupérer un piquet algari"] = {
1255717,
},
["Récupérer une fontaine de Landefrey"] = {
1255718,
},
["Récupérer des bacs du marché de la Placeforge"] = {
1255719,
},
["Récupérer une caisse de stockage terrestre"] = {
1255720,
},
["Récupérer un coffre de stockage de l’hydromellerie"] = {
1255721,
},
["Récupérer une cible du belligérant terrestre"] = {
1255722,
},
["Récupérer une réplique de nacelle de stase de machine d’éveil"] = {
1255723,
},
["Récupérer un grand tonneau de Gundargaz"] = {
1255724,
},
["Récupérer un tonneau de stockage de l’hydromellerie"] = {
1255725,
},
["Récupérer des roses séchées de Gilnéas"] = {
1255726,
},
["Récupérer une plante grimpante d’Hyjal"] = {
1255727,
1262464,
},
["Récupérer un parchemin rituel zandalari antique"] = {
1255728,
1262465,
},
["Récupérer un fragment de pylône"] = {
1255729,
1262472,
},
["Récupérer une lampe-lune à entrelacs inactive"] = {
1255730,
},
["Récupérer une ancre décorative de Portvaillant"] = {
1255731,
1262476,
},
["Récupérer un lit à baldaquin elfe élégant"] = {
1255732,
},
["Récupérer un coffre elfe orné"] = {
1255733,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_HangingLight01_Unlit.m2"] = {
1255734,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_HangingLight02_Unlit.m2"] = {
1255735,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Special_TargetDummy01.m2"] = {
1255736,
},
["Radiance ardente"] = {
1255738,
1255739,
1258599,
1258603,
1258606,
1273071,
1273072,
1273073,
1276639,
1278092,
},
["Incarnation du cœur de la nuit"] = {
1255763,
1258744,
1259275,
},
["Tenir le poisson transpercé"] = {
1255769,
},
["Faux de l’Annihilateur gangrebrisée"] = {
1255777,
},
["[DNT] Arcantina Location Aura"] = {
1255778,
},
["[DNT] On Jump Rocket Chicken"] = {
1255780,
},
["[DNT] Remove On Jump Rocket Chicken"] = {
1255781,
},
["Clé de l’Arcantina"] = {
1255786,
1255801,
1255802,
1258080,
1258081,
1265364,
},
["Push Rogue Ring [DNT]"] = {
1255792,
1255913,
},
["Push Smuggler Ring [DNT]"] = {
1255794,
1255912,
},
["Push Soothsayer Ring [DNT]"] = {
1255796,
1255914,
},
["[DNT] 11.2.5 - Sound - Rostrum Mount - Panthera - Aura Test"] = {
1255799,
},
["Héliolite rayonnante"] = {
1255804,
1255947,
},
["Noyaux énergisés"] = {
1255807,
1255812,
1255818,
},
["[DNT] Orb Pondering"] = {
1255808,
},
["[DNT] Maintain Door Barrier"] = {
1255810,
1255811,
1255815,
1324184,
},
["[DNT] Rocket Chicken Holder"] = {
1255813,
},
["[DNT] On Jump Rocket Aura"] = {
1255814,
},
["Rayon du néant"] = {
1255819,
1255822,
},
["Channel Fel [DNT]"] = {
1255820,
},
["[DNT]Sun Talon Visual Channel"] = {
1255829,
},
["Lames corrompues du roi déchu"] = {
1255831,
},
["Carry Fel Basket [DNT]"] = {
1255834,
},
["Purulence"] = {
1255844,
},
["Catch Up - TWW - Abandon Wrapper 2 (DNT)"] = {
1255847,
},
["Catch Up - TWW - Abandon Wrapper 1 (DNT)"] = {
1255848,
},
["Catch Up - TWW - Abandon Wrapper 4 (DNT)"] = {
1255849,
},
["Leurre révélé"] = {
1255850,
},
["Portail de singularité"] = {
1255852,
},
["Brûlure de braisaile"] = {
1255853,
1255856,
1255857,
},
["Port-Vide"] = {
1255858,
},
["Livraison de pierre runique"] = {
1255859,
1303821,
},
["Récupérer une tente du Reliquaire"] = {
1255873,
},
["[DNT] [AUTOGEN] Collect Horde Warlord's Throne - DO NOT USE - new asset here"] = {
1255874,
},
["Récupérer un trône de seigneur de guerre de la Horde"] = {
1255876,
},
["Récupérer une porte d’entrée de Bel’ameth"] = {
1255877,
},
["Récupérer un aquarium de célébration lunaire"] = {
1255878,
},
["Projectile cosmique"] = {
1255879,
},
["Gelée appelée"] = {
1255880,
},
["Lost (DNT)"] = {
1255882,
},
["Rayon ombreux"] = {
1255884,
1255885,
1269935,
1269936,
},
["Carapace d’oubli"] = {
1255886,
},
["Apparition de portail de rejeton du Vide"] = {
1255890,
},
["Disparition dans le rayon"] = {
1255892,
1255910,
1255915,
1258162,
},
["Sombre dévotion"] = {
1255893,
1255896,
1256352,
},
["Récupérer un feu de camp de Tirisfal"] = {
1255900,
},
["Récupérer une bougie de chancrefeu"] = {
1255901,
},
["Récupérer une réplique de nacelle de foreuse du désert Grondant"] = {
1255902,
},
["Récupérer un candélabre de Gundargaz"] = {
1255903,
},
["Récupérer un berceau de célébration lunaire"] = {
1255904,
},
["Récupérer un grand traversin de célébration lunaire"] = {
1255905,
},
["Récupérer un traversin de célébration lunaire"] = {
1255906,
},
["Récupérer un brise-vue de célébration lunaire"] = {
1255907,
},
["[DNT]Wind Beam"] = {
1255927,
},
["[DNT] Wind Orb"] = {
1255928,
},
["[DNT]Sun Beam"] = {
1255929,
},
["Focalisation de cible"] = {
1255930,
},
["Déclenchements à l’élimination"] = {
1255940,
},
["[DNT] Mecha Chicken Returned"] = {
1255948,
},
["[DNT] Chicken Passenger Ping (turn-in)"] = {
1255958,
},
["[DNT] Hen Holder Cleanup"] = {
1255959,
},
["[DNT] Chains Visual"] = {
1255963,
},
["[DNT] Chicken Jump Charge"] = {
1255965,
},
["Souvenir de givre"] = {
1255967,
},
["Faux de l’Annihilateur"] = {
1255968,
1255977,
},
["TWW Lost Teleport - Dalaran (DNT)"] = {
1255970,
},
["Leurre attrapé !"] = {
1255972,
1263120,
1287727,
},
["Prop Hunt - Furniture - Found"] = {
1255974,
},
["[DNT] Death Explosion"] = {
1255980,
},
["TWW Lost Teleport - Khaz Algar Beach (DNT)"] = {
1255981,
},
["Remove Lost (DNT)"] = {
1255982,
},
["TWW Lost Teleport - Dornogal (DNT)"] = {
1255983,
},
["Démêler les racines"] = {
1255985,
},
["Récupérer une coiffeuse de célébration lunaire"] = {
1255991,
},
["Récupérer un poudrier de célébration lunaire"] = {
1255992,
},
["Récupérer une boîte en bambou de célébration lunaire"] = {
1255993,
},
["Récupérer un plateau de service à thé de célébration lunaire"] = {
1255994,
},
["Récupérer une tasse à thé de célébration lunaire"] = {
1255995,
},
["Récupérer une théière de célébration lunaire"] = {
1255996,
},
["Récupérer un service à thé de célébration lunaire"] = {
1255997,
},
["Récupérer un vase contenant une branche d’érable de célébration lunaire"] = {
1255998,
},
["TWW Lost Teleport - Ringing Deeps (DNT)"] = {
1255999,
},
["Marche sombre"] = {
1256005,
1256006,
1256042,
1256132,
1286327,
},
["Virée sombremur"] = {
1256007,
},
["Zone de néant (périodique)"] = {
1256017,
1257329,
},
["[DNT] Kafanated Flier - Aura Removals"] = {
1256018,
},
["[DNT] Kafanated Gryphon - Summon 01"] = {
1256019,
},
["[DNT] Kafanated Gryphon - Maintain Summons 01"] = {
1256020,
},
["Ferveur téméraire"] = {
1256021,
1256540,
},
["TWW Lost Teleport - Hallowfall (DNT)"] = {
1256023,
},
["[DNT] Kafanated Gryphon - Summon 02"] = {
1256024,
},
["[DNT] Kafanated Gryphon - Maintain Summons 02"] = {
1256025,
},
["Puissance terrifiante"] = {
1256027,
1293726,
},
["[DNT] Tank Visual"] = {
1256028,
},
["Visions rampantes"] = {
1256031,
},
["Jauge de respiration – réduction de X"] = {
1256033,
},
["Jauge de respiration – réduction de 5"] = {
1256036,
},
["Vide de néant"] = {
1256040,
},
["[DNT] Barrel Roll Aura"] = {
1256046,
},
["Tueur ressuscité"] = {
1256049,
},
["Piège : sables du temps"] = {
1256050,
},
["Trou du Vide"] = {
1256051,
1256131,
1256160,
1256162,
1256164,
1256165,
1256167,
},
["Faucon camouflage max 90 à lunette"] = {
1256056,
1256057,
1269952,
},
["Empalement étripeur"] = {
1256059,
1260754,
},
["12.0 Delves - TwilightsBlade02 - V03 - Totem: Interact (Hufton)"] = {
1256060,
},
["[DNT] Player Count Threshold 01"] = {
1256062,
},
["Ensemble : tenue de parade gangrebrisée de commandement sargereï"] = {
1256063,
},
["Ensemble : tenue de parade empreinte de Lumière de commandement sargereï"] = {
1256064,
},
["Ensemble : tenue de parade forgée en enfer de commandement sargereï"] = {
1256065,
},
["Ensemble : tenue de parade marquée par le Vide de commandement sargereï"] = {
1256066,
},
["[DNT] Player Count Threshold 02"] = {
1256067,
},
["[DNT] Player Count Threshold 03"] = {
1256068,
},
["[DNT] Player Count Threshold 04"] = {
1256069,
},
["[DNT] Player Count Threshold 05"] = {
1256070,
},
["Phase finale de Ligne de harpon"] = {
1256071,
1256098,
},
["[DNT] Player Count Threshold 01 - Cancel"] = {
1256072,
},
["[DNT] Player Count Threshold 02 - Cancel"] = {
1256073,
},
["[DNT] Player Count Threshold 03 - Cancel"] = {
1256074,
},
["[DNT] Player Count Threshold 04 - Cancel"] = {
1256075,
},
["[DNT] Player Count Threshold 05 - Cancel"] = {
1256076,
},
["General Trigger 1 [DNT]"] = {
1256077,
},
["Wagon Explode - Instakill [DNT]"] = {
1256080,
},
["Signe de l’Ombreterre"] = {
1256081,
},
["Ping Camera Spot (DNT)"] = {
1256085,
},
["Dummy - Vehicle Alive [DNT]"] = {
1256087,
},
["Apparition d’accessoires"] = {
1256089,
},
["TWW Lost Teleport - Azj'kahet: The Reckoning (DNT)"] = {
1256090,
},
["[DNT] Score - Catch Rating"] = {
1256091,
},
["TWW Lost Teleport - Azj'kahet: Weaver's Lair (DNT)"] = {
1256092,
},
["Annihilation de voile d’ombre"] = {
1256093,
1256107,
1256108,
1256747,
1256764,
1256766,
1256777,
1289670,
},
["[DNT] Panther Mount - Goblin - Helm - Flames"] = {
1256096,
},
["Drainage de puissance"] = {
1256097,
},
["[DNT] Panther Mount - Goblin - Audio"] = {
1256101,
},
["[DNT] Panther Mount - Goblin - Saddle - Flames"] = {
1256102,
},
["[DNT] Panther Mount - Goblin - Saddle - Coils"] = {
1256103,
},
["[DNT] Panther Mount - Goblin - Saddle - Amp"] = {
1256104,
},
["TWW Lost Teleport - Hallowfall Scenario Start (DNT)"] = {
1256109,
},
["Illusion : fracasse-gangrène"] = {
1256110,
},
["Friandise délicieuse"] = {
1256111,
},
["Diver - CANCEL/RESET Points"] = {
1256113,
},
["[DNT] Panther Mount - Iron Horde - Audio"] = {
1256117,
},
["[DNT] Panther Mount - Iron Horde - Nape - Flames"] = {
1256120,
},
["[DNT] Panther Mount - Iron Horde - Saddle - Engine"] = {
1256122,
},
["{DNT} Teleport to Rookery Quest"] = {
1256123,
},
["Penser à manger"] = {
1256127,
},
["Reset Custom Data [DNT]"] = {
1256129,
},
["Présence glaciale"] = {
1256134,
},
["Sit + Hold Coffee [DNT]"] = {
1256137,
},
["Ensemble : munitions de chasse mörgestran"] = {
1256149,
},
["Ensemble : carquois de Coursevent"] = {
1256152,
},
["Arsenal : armes de chevalerie gangreforgée"] = {
1256156,
},
["Ensemble : mantelet du Puits de la nuit"] = {
1256159,
},
["12.0 Delves - TwilightsBlade02 - V03 - Totem: Destroy (Hufton)"] = {
1256163,
},
["Visage intimidant"] = {
1256169,
},
["Pulsation eccentromagique"] = {
1256171,
1266042,
},
["Rage ombreuse"] = {
1256174,
1256180,
},
["12.0.5 Event - Prop Hunt - Hider - Exit"] = {
1256175,
},
["[DNT] Energize Glorp"] = {
1256176,
},
["[DNT] Gloopness"] = {
1256177,
},
["Terminer la plongée"] = {
1256190,
1256191,
1256211,
1259738,
1276961,
},
["Contour de focalisateur de lignes telluriques"] = {
1256195,
},
["[DNT] Mark 11.2 Chapter 2 pre rep buff completion"] = {
1256199,
},
["[DNT] Mark 11.2 Chapter 4 pre rep buff completion"] = {
1256200,
},
["[DNT] Fixup - Grant K'aresh Rep"] = {
1256202,
},
["Diver - CANCEL AURAS"] = {
1256203,
},
["Prop Hunt - Get Furniture - Dining Chair"] = {
1256206,
},
["Installation de focalisateur de lignes telluriques"] = {
1256207,
},
["[DNT] Wound Cosmetic 01"] = {
1256209,
},
["Transport de focalisateur de lignes telluriques"] = {
1256212,
},
["[dnt] 12.0 Z4 - Local 05 - Q02 - Quest complete"] = {
1256213,
},
["[DNT] WV- Cannot Damage Tree"] = {
1256215,
},
["Quitter – demande de confirmation"] = {
1256221,
},
["Jauge de respiration – augmentation de X"] = {
1256226,
},
["Braise solaire"] = {
1256237,
1256244,
1256271,
1256315,
},
["Ick et Krick"] = {
1256246,
},
["[DNT] Port to K'aresh"] = {
1256249,
1271987,
1282167,
1282168,
},
["[DNT] Harbinger Conversation"] = {
1256250,
},
["[DNT] Harbinger Cover"] = {
1256251,
},
["[DNT] Harbinger Delay"] = {
1256252,
},
["[DNT] Mark 11.2 Chapter 1 pre rep buff completion"] = {
1256253,
},
["[DNT] Mark 11.2 Chapter 3 pre rep buff completion"] = {
1256254,
},
["Porte-saronite"] = {
1256255,
},
["Barrière rituelle"] = {
1256261,
1289227,
1289228,
1289626,
},
["{DNT} Teleport to Kill A Queen"] = {
1256262,
},
["[DNT] Spawn Present Stealer"] = {
1256263,
},
["[DNT]  About the Radiant Song Conversation"] = {
1256264,
},
["[DNT] Spawn Present Stealer Jump Loc"] = {
1256265,
},
["TWW Lost Teleport - Undermine Start (DNT)"] = {
1256266,
},
["Rupture impie"] = {
1256267,
1256323,
1256327,
},
["[DNT] Accept Quest Credit - Legion Remix - Death Knight Optional Recruit Accept Cover"] = {
1256269,
},
["Venin mortel"] = {
1256273,
1297338,
1297422,
1315732,
},
["[DNT] Present - Shader"] = {
1256274,
},
["TWW Lost Teleport - K'aresh Start (DNT)"] = {
1256275,
},
["Présent volé récupéré"] = {
1256277,
1272280,
},
["[DNT] Present - Player Returning - Interact"] = {
1256284,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_RopeHanging03_NonAnimated.m2"] = {
1256285,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_RopeHanging06_NonAnimated.m2"] = {
1256286,
1262493,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_StringlightsHanging03_NonAnimated.m2"] = {
1256287,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_Spear01.m2"] = {
1256289,
},
["Récupérer une hache rudimentaire purifiée"] = {
1256290,
},
["Récupérer une table pierre-profonde vénérée"] = {
1256291,
},
["[DNT] [AUTOGEN] Collect 12PM_Primitive_Furniture_Bed01.m2"] = {
1256292,
},
["Étreinte ultime"] = {
1256294,
1256309,
},
["Accélération de masse"] = {
1256295,
},
["Surimprégnation"] = {
1256299,
},
["Énorme détonation gangrenée"] = {
1256300,
},
["Météore précurseur du Vide"] = {
1256303,
1256304,
1256305,
1256306,
1266127,
},
["[DNT] Completed Home Purchase"] = {
1256314,
},
["Marée de néant"] = {
1256317,
1256318,
1256629,
},
["[DNT] Dropping Berries"] = {
1256321,
},
["[DNT] Spawn Stolen Red Present"] = {
1256326,
},
["[DNT] Present - Cannot Spawn More Enemies"] = {
1256328,
},
["Butin de baies"] = {
1256329,
},
["Exit Exile's Reach (DNT)"] = {
1256330,
},
["[DNT] Arrival in Dornegal/Coreway Conversation"] = {
1256332,
},
["Nécromancie"] = {
1256333,
1256385,
},
["Apparition de baies"] = {
1256335,
},
["[DNT] Talking Head: Scenario C4 S1"] = {
1256337,
},
["[DNT] Init Objective"] = {
1256339,
},
["[DNT]  Post echoes of compassion/Pre-Rookery Conversation"] = {
1256343,
},
["[DNT] Talking Head: Scenario C5 S1"] = {
1256346,
},
["[DNT] Post Rookery Nerubian attack conversation"] = {
1256347,
},
["[DNT] Test Knockback"] = {
1256348,
1256349,
},
["[DNT] Talking Head: Scenario C3 S1"] = {
1256350,
},
["Vacuité du Vide"] = {
1256351,
1280086,
},
["Destructeur de monde"] = {
1256353,
1256616,
1256617,
1256618,
1256619,
1266123,
},
["Éruption morte-vivante"] = {
1256354,
1256356,
1256357,
1256378,
1256381,
1256382,
1256383,
},
["Frappe implosive"] = {
1256355,
1280087,
},
["Essence dévorante"] = {
1256358,
1256359,
1280088,
},
["[DNT] To Taelloch"] = {
1256361,
},
["[DNT] Next Move/Find the Foreman"] = {
1256362,
},
["[DNT] Highspeakers Secret/Into the Machine"] = {
1256363,
},
["Déchirure acérée"] = {
1256366,
},
["[DNT] Kill Credit for Flier Riding"] = {
1256373,
},
["[DNT] Kill Credit for Yak Riding"] = {
1256374,
},
["[DNT] Kill Credit for Lost Luckydos"] = {
1256375,
},
["[DNT] Overkafanated Flier - Override"] = {
1256376,
},
["Pixiu de bon augure"] = {
1256380,
},
["Bain de lumière"] = {
1256384,
},
["Déchirure mortelle"] = {
1256388,
1312082,
},
["Rayon de chaînes"] = {
1256390,
},
["L’œuf éternel"] = {
1256391,
},
["Scellage de faille"] = {
1256395,
},
["Add NYI 12PH_Opulent_INE01_Partition_Pillar.wmo to storage"] = {
1256398,
},
["Add NYI 12PH_Opulent_INE01_Partition_W_L.wmo to storage"] = {
1256399,
},
["Add NYI 12PH_Opulent_INE01_Partition_W_S.wmo to storage"] = {
1256400,
},
["Add NYI 12PH_Opulent_INE01_Partition_W_L_Arch.wmo to storage"] = {
1256401,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_IBE01_Partition_W_L.wmo to storage"] = {
1256402,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_IBE01_Partition_W_S.wmo to storage"] = {
1256403,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_Bench_Short01.m2 to storage"] = {
1256404,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_Bench_Short01_NoCloth.m2 to storage"] = {
1256405,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_Shelf_Tall01.m2 to storage"] = {
1256406,
},
["Add [DNT] [AUTOGEN] 11WE_WildElves_Decor_CrystalBall01.m2 to storage"] = {
1256407,
},
["Add [DNT] [AUTOGEN] 11WE_WildElves_Decor_HangingBanner03.m2 to storage"] = {
1256408,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Crafting_Forge01.m2 to storage"] = {
1256409,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Decor_DraperySet03_Small.m2 to storage"] = {
1256410,
},
["[DNT] [AUTOGEN] Collect 12PH_Opulent_INE01_Partition_Pillar.wmo - DO NOT USE - unfinished"] = {
1256411,
},
["[DNT] [AUTOGEN] Collect 12PH_Opulent_INE01_Partition_W_L.wmo - DO NOT USE - unfinished"] = {
1256412,
},
["[DNT] [AUTOGEN] Collect 12PH_Opulent_INE01_Partition_W_S.wmo - DO NOT USE - unfinished"] = {
1256414,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Navigation_FenceCapper01.m2 to storage"] = {
1256415,
},
["[DNT] [AUTOGEN] Collect 12PH_Opulent_INE01_Partition_W_L_Arch.wmo - DO NOT USE - unfinished"] = {
1256416,
},
["Add [DNT] [AUTOGEN] 12TR_Amani_Ritual_Sarcophagus03.m2 to storage"] = {
1256417,
},
["[DNT] [AUTOGEN] Collect 12PH_Opulent_IBE01_Partition_W_L.wmo - DO NOT USE - duplicate"] = {
1256418,
},
["Add [DNT] [AUTOGEN] 11WE_WildElves_Decor_WallShelf02.m2 to storage"] = {
1256419,
},
["[DNT] [AUTOGEN] Collect 12PH_Opulent_IBE01_Partition_W_S.wmo - DO NOT USE - duplicate"] = {
1256420,
},
["Add [DNT] [AUTOGEN] 11WE_WildElves_Decor_Jug01.m2 to storage"] = {
1256421,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone01.m2 to storage"] = {
1256424,
},
["Add [DNT] [AUTOGEN] 12TR_Amani_Ritual_Sarcophagus01.m2 to storage"] = {
1256426,
},
["Add [DNT] [AUTOGEN] 11WE_WildElves_Decor_WallShelf01.m2 to storage"] = {
1256427,
},
["Add [DNT] [AUTOGEN] 12TR_Amani_Ritual_Sarcophagus02.m2 to storage"] = {
1256428,
},
["Récupérer un banc couvert élégant"] = {
1256430,
},
["Récupérer un banc sculpté élégant"] = {
1256432,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_Chair_Dining_Medium01.m2 to storage"] = {
1256433,
},
["Récupérer une grande bibliothèque elfe"] = {
1256434,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone04.m2 to storage"] = {
1256435,
},
["Récupérer une réplique de l’Espoir du ciel"] = {
1256436,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone05.m2 to storage"] = {
1256437,
},
["[DNT] [AUTOGEN] Collect 11WE_WildElves_Decor_HangingBanner03.m2"] = {
1256438,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone02.m2 to storage"] = {
1256439,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Crafting_Forge01.m2 - DUPLICATE do not use"] = {
1256440,
},
["Givre résiduel"] = {
1257654,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone03.m2 to storage"] = {
1256441,
},
["Récupérer des rideaux de Lune-d’Argent attachés"] = {
1256442,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_Desk01.m2 to storage"] = {
1256443,
},
["Récupérer une fontaine de Voileracine"] = {
1256444,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_Shelf_Short01.m2 to storage"] = {
1256445,
},
["Add [DNT] [AUTOGEN] 12PM_Primitive_Furniture_Table01.m2 to storage"] = {
1256446,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Navigation_FenceCapper01.m2 - DUPLICATE do not use"] = {
1256447,
},
["Récupérer un couvercle de sarcophage amani exhumé"] = {
1256448,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_Bench_Exterior01.m2 to storage"] = {
1256449,
},
["Récupérer une étagère murale haranir en cuir"] = {
1256450,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Decor_IncenseBurner01.m2 to storage"] = {
1256451,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_Jug01.m2"] = {
1256452,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_Chair01.m2 to storage"] = {
1256453,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_FancyChair01.m2 to storage"] = {
1256455,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Storage_Barrel01.m2 to storage"] = {
1256457,
},
["Bond épineux"] = {
1256458,
1256510,
1259110,
1289606,
1289607,
1289608,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone01.m2"] = {
1256459,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Storage_Barrel01_Open.m2 to storage"] = {
1256460,
},
["Récupérer un bogue de spores rutaani"] = {
1256461,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Navigation_Fence01.m2 to storage"] = {
1256462,
},
["Récupérer un sarcophage maudit par le rituel"] = {
1256463,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_Chandelier01.m2 to storage"] = {
1256464,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_WallShelf01.m2"] = {
1256465,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_Bed01.m2 to storage"] = {
1256466,
},
["Récupérer une cuve de sarcophage amani exhumé"] = {
1256467,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging04.m2 to storage"] = {
1256468,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone06.m2 to storage"] = {
1256470,
},
["Add [DNT] [AUTOGEN] 11WE_WildElves_Decor_MagicalItem01.m2 to storage"] = {
1256472,
},
["Récupérer un petit siège rembourré élégant"] = {
1256473,
},
["Add [DNT] [AUTOGEN] 11WE_WildElves_Navigation_Signpost01.m2 to storage"] = {
1256474,
},
["Récupérer une pierre tombale sin’dorei magistrale"] = {
1256475,
},
["Add [DNT] [AUTOGEN] 11WE_WildElves_Navigation_Signpost02.m2 to storage"] = {
1256476,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone05.m2"] = {
1256477,
},
["Récupérer une pierre d’honneur sin’dorei"] = {
1256479,
},
["Récupérer une pierre d’honneur en diamant"] = {
1256482,
},
["Récupérer un bureau elfe élégant"] = {
1256484,
},
["Récupérer une bibliothèque elfe sculptée"] = {
1256487,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Furniture_Table01.m2"] = {
1256488,
},
["Récupérer un banc elfe majestueux"] = {
1256489,
},
["Collect Sunsmoke Censer DEPRECATED DONT USE"] = {
1256490,
},
["Récupérer un siège solfurie brodé"] = {
1256491,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_FancyChair01.m2 - DUPLICATE do not use"] = {
1256492,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Storage_Barrel01.m2 - DUPLICATE do not use"] = {
1256493,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Storage_Barrel01_Open.m2"] = {
1256494,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Navigation_Fence01.m2 - DUPLICATE do not use"] = {
1256495,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_Chandelier01.m2 - DUPLICATE do not use"] = {
1256496,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_Bed01.m2 - DUPLICATE do not use"] = {
1256497,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging04.m2 - DUPLICATE do not use"] = {
1256498,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone06.m2"] = {
1256499,
},
["Récupérer une cuve racinaire"] = {
1256500,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Navigation_Signpost01.m2"] = {
1256501,
},
["Récupérer un panneau d’Harandar"] = {
1256502,
},
["SL Timewalking Marker"] = {
1256509,
1256517,
},
["Communication de l’ombre"] = {
1256512,
1256592,
},
["[DNT] Ringing Deeps Ending"] = {
1256516,
},
["Lacération dévorante"] = {
1256519,
1256527,
},
["Bouteille de plongée usagée"] = {
1256521,
},
["Malédiction d’hésitation"] = {
1256526,
},
["Gémissement perturbant"] = {
1256528,
},
["[DNT] To Mereldar"] = {
1256529,
},
["[DNT] Pre Rise of the Reckoning"] = {
1256532,
},
["Shadowlands Timewalking Marker"] = {
1256534,
},
["[DNT] to the Weaver's lair conversation"] = {
1256536,
},
["[DNT] back to Dornegal conversation"] = {
1256541,
},
["[dnt] artist loop - painting actively"] = {
1256542,
},
["Organe de géant de chair"] = {
1256545,
1256585,
},
["Carreau béni par la Lumière"] = {
1256546,
1256559,
},
["Lacération ténébreuse"] = {
1256547,
},
["Bout de chair"] = {
1256553,
1256560,
},
["Effondrement de la matière"] = {
1256555,
1256580,
},
["À mon tour"] = {
1256567,
1256568,
1256569,
1256570,
1256571,
1256578,
1256582,
1256583,
},
["Morbleuvage"] = {
1256575,
},
["Sacrifice interdit"] = {
1256576,
},
["Récupérer un coffre thalassien"] = {
1256587,
},
["Récupérer un narguilé d’Astalor"] = {
1256588,
},
["Récupérer une bouteille de rouge millésime 590 de Quel’Lithien de décoration"] = {
1256589,
},
["Récupérer un porte-voix de l’académie thalassienne"] = {
1256590,
},
["Récupérer un présentoir à vin sin’dorei"] = {
1256591,
},
["Récupérer une garde-robe de Comté-de-l’Or"] = {
1256595,
},
["Récupérer une tente de plein air iskaarienne"] = {
1256596,
},
["Récupérer une enclume de forge iskaarienne"] = {
1256597,
},
["Récupérer une marmite iskaarienne"] = {
1256598,
},
["Récupérer une lampe-poisson suspendue iskaarienne"] = {
1256599,
},
["Récupérer une lanterne suspendue iskaarienne"] = {
1256600,
},
["Récupérer une lanterne sur pied iskaarienne"] = {
1256601,
},
["Récupérer un brûle-encens méditatif rohart"] = {
1256602,
},
["Récupérer un panier de pêche au crabe rohart"] = {
1256603,
},
["Récupérer un établi iskaarien orné de fourrures"] = {
1256604,
},
["Récupérer un sac postal rohart"] = {
1256605,
},
["Récupérer une théière à ailerons iskaarienne"] = {
1256606,
},
["Récupérer un plateau de charcuterie iskaarien"] = {
1256607,
},
["Récupérer une marmite de soupe légendaire de Gros Kinook"] = {
1256608,
},
["Récupérer une arche d’Iskaara"] = {
1256609,
},
["Récupérer une lance orque griffée"] = {
1256610,
},
["Récupérer une peau de sabot-fourchu"] = {
1256611,
},
["[DNT]5 Murloc in bubble"] = {
1258027,
},
["Récupérer l’Histoire des chefs de guerre abîmée"] = {
1256612,
},
["Récupérer une tapisserie vulpérine sablonneuse"] = {
1256613,
},
["Récupérer un bougeoir papillon de jardin luxuriant"] = {
1256614,
},
["Récupérer une couronne à floraison printanière"] = {
1256615,
},
["Arsenal : épées mo’arg"] = {
1256620,
},
["Arsenal : faux d’os"] = {
1256623,
},
["Arsenal : masses immortelles"] = {
1256624,
},
["Arsenal : cornes-masses mo’arg"] = {
1256625,
},
["Arsenal : gemmes des Draeneï sancteforge"] = {
1256626,
},
["[DNT] Boss Weapon"] = {
1256627,
},
["Ruée menaçante"] = {
1256630,
},
["Kill Credit: Defenses Placed (DNT)"] = {
1256632,
},
["Belligérante Touktouk"] = {
1256637,
},
["Belligérant Ziny"] = {
1256639,
},
["Perforation vampirique"] = {
1256640,
1297863,
},
["Belligérant Brakko"] = {
1256642,
},
["Flasque de la brave"] = {
1256656,
1256657,
},
["[DNT] Ansurek 2.5d"] = {
1256659,
},
["[DNT] Ansurek Story mode conversation"] = {
1256675,
},
["Chasseur-phasique cobalt"] = {
1256677,
},
["[DNT] Beckon Chicken-holding player"] = {
1256679,
},
["[DNT] Chicken Turn-In Ping"] = {
1256680,
},
["Aln’tempête"] = {
1256681,
1256684,
},
["Ingestion de champions"] = {
1256685,
},
["Pierre éternelle"] = {
1256686,
},
["Dévoration arcanique"] = {
1256691,
1256693,
},
["Recherche de bois"] = {
1256697,
},
["[DNT] Timerunner's Might"] = {
1256699,
},
["12.0.5 Event - Prop Hunt - Location Bunny - Put a controller here!"] = {
1256700,
},
["[DNT] Legion Remix Dungeon Start"] = {
1256701,
},
["Clientèle chahuteuse"] = {
1256706,
},
["[DNT] Cancel Delivery Aura"] = {
1256715,
},
["[DNT] Void Assaults - System - Major Attack Eligible"] = {
1256718,
1292148,
1298074,
},
["[DNT] Pre Boardroom Cinematic"] = {
1256719,
},
["[DNT] Post Boardroom Cinematic"] = {
1256720,
},
["[DNT]Paladins Full Energy (165 sec)"] = {
1256722,
},
["Lancer la campagne des chroniques de Thrall"] = {
1256723,
1256725,
1256726,
1256735,
},
["[DNT] To K'aresh Conversation"] = {
1256724,
},
["[DNT] To Reshii Ribbons Conversation"] = {
1256728,
},
["DNT - Kill Credit"] = {
1256731,
},
["[DNT] More Reshii Ribbons Conversation"] = {
1256733,
},
["En état de travailler !"] = {
1256736,
},
["Agonie résonnante"] = {
1256737,
},
["Heure de l’évènement – calcul dans le script"] = {
1256738,
1256767,
},
["Reset Custom Hunt [DNT]"] = {
1256742,
},
["[DNT] Manipulated Wastelander Conversation"] = {
1256745,
},
["Fente meurtrière"] = {
1256749,
1256757,
},
["12.0.5 Event - Prop Hunt - Controller Bunny - Area - Waiting Room"] = {
1256752,
},
["[DNT] Like a Knife Through Aether Conversation"] = {
1256756,
},
["[DNT] Epilogue Conversation"] = {
1256768,
},
["Renforcement d’angoisse"] = {
1256771,
1256776,
1270993,
1270995,
},
["[DNT] Tree A - Present Marker"] = {
1256789,
},
["Vestige suintant de la divinité ineffable"] = {
1256790,
},
["Template - Trinket - Use"] = {
1256791,
},
["[DNT] Present - Returned - Reward"] = {
1256794,
},
["Bénédiction d’Aln’sharan"] = {
1256798,
},
["Cadeau d’Aln’sharan"] = {
1256801,
},
["[DNT] Present - Present Stealer - Visual"] = {
1256803,
},
["Ensemble : armure de bataille du profanateur de mondes"] = {
1256805,
},
["Récupérer un petit placard en bois"] = {
1256806,
},
["Récupérer une cuisinière à charbon"] = {
1256807,
},
["Récupérer une bassine en bois solide"] = {
1256808,
},
["Récupérer une baignoire en bois solide"] = {
1256809,
},
["Ensemble : armure de bataille de lance-gangrène zélés"] = {
1256810,
},
["[DNT] Carry Lightwood"] = {
1256812,
},
["[DNT] Summon Dragonhawk Vehicle"] = {
1256815,
},
["Récupérer une tente de produits artisanaux"] = {
1256818,
},
["Récupérer un verre en cristal des Chants éternels"] = {
1256819,
},
["Récupérer un rouge millésime 590 de Quel’Lithien"] = {
1256820,
},
["Récupérer le tableau « Lune-d’Argent en été »"] = {
1256821,
},
["Récupérer le tableau « Dernier jour du semestre »"] = {
1256822,
},
["Récupérer le tableau « Pont surplombant des eaux calmes »"] = {
1256823,
},
["Récupérer le tableau « Portrait de famille »"] = {
1256824,
},
["Récupérer le tableau sans cadre « Brunch et un livre »"] = {
1256825,
},
["Récupérer le tableau « Chants éternels en fleurs »"] = {
1256826,
},
["Récupérer le tableau « Force de la nature »"] = {
1256827,
},
["Récupérer le tableau sans cadre « Protection de la rivière »"] = {
1256828,
},
["Récupérer le tableau sans cadre « Isolation »"] = {
1256829,
},
["Récupérer le tableau sans cadre « Protection déchue »"] = {
1256830,
},
["Récupérer le tableau sans cadre « Chants éternels automnaux »"] = {
1256831,
},
["Récupérer le tableau sans cadre « Reconquête »"] = {
1256832,
},
["Récupérer le tableau « Brunch et un livre »"] = {
1256833,
},
["Récupérer le tableau « Chants éternels automnaux »"] = {
1256834,
},
["Récupérer le tableau « Isolation »"] = {
1256835,
},
["Récupérer le tableau « Reconquête »"] = {
1256836,
},
["Récupérer le tableau « La Lumière fleurit »"] = {
1256837,
},
["Récupérer le tableau « Protection déchue »"] = {
1256838,
},
["Récupérer le tableau « Protection de la rivière »"] = {
1256839,
},
["Teleport - String ID [DNT]"] = {
1256840,
},
["[DNT] Berserker Control Metal"] = {
1256847,
1279132,
},
["[DNT] Domanaar Shackles"] = {
1256848,
},
["Escale : sanctum des Tue-Soleil"] = {
1256854,
},
["Auto-aspersion"] = {
1256857,
},
["Dissipation focalisée"] = {
1256860,
1269649,
},
["Bond de dissipation"] = {
1256861,
1256885,
1269650,
},
["Flèche anti-magie"] = {
1256862,
1257283,
1269652,
},
["Sentinelle mécanique"] = {
1256863,
1269654,
},
["Meuble révélé à proximité"] = {
1256866,
},
["Bouteille de plongée éprouvée"] = {
1256868,
},
["Bouteille de souffle de Nalorakk"] = {
1256869,
},
["Jointures renforcées"] = {
1256871,
},
["Graisse des profondeurs"] = {
1256872,
},
["Ailerons des fosses de Pahk"] = {
1256873,
},
["[DNT] Event End"] = {
1256877,
},
["[DNT] Spec Changed"] = {
1256879,
},
["Épuisement agonisant"] = {
1256881,
1257015,
1257016,
1261028,
1261030,
},
["Dissipation flamboyante"] = {
1256882,
},
["Siphon de vitalité"] = {
1256883,
1256887,
},
["Template - Trinket - Passive Cover"] = {
1256889,
},
["Brume discordante"] = {
1256890,
},
["Courroux céleste"] = {
1256894,
},
["Regard de prophète d’Aln"] = {
1256896,
},
["Scellement de caisse"] = {
1256898,
},
["[DNT] Void Portal Visuals"] = {
1256902,
},
["[DNT] Void Fissure - Periodic Summon Aura"] = {
1256920,
},
["Surcharge de noyétincelle"] = {
1256921,
1257053,
1257126,
1276209,
},
["[DNT] Void Fissure - Summon Creature"] = {
1256923,
},
["Cargaison"] = {
1256924,
1256925,
},
["Explosion hirsute"] = {
1256933,
1256934,
},
["Flanquement"] = {
1256938,
},
["Player Leap [DNT]"] = {
1256954,
},
["Arcane Leap [DNT]"] = {
1256960,
},
["Livraison !"] = {
1256975,
1257007,
1257051,
1257060,
1257062,
},
["[DNT] Void Fissure - Cancel Summoning Aura"] = {
1256994,
},
["Druide/druidesse Restauration"] = {
1256995,
},
["Livraison de caisse !"] = {
1256997,
},
["[DNT] Disable AI Brain"] = {
1256998,
},
["[DNT] Enable AI Brain"] = {
1256999,
},
["Shadow Leap [DNT]"] = {
1257000,
},
["[DNT] Yak Destination Spell Visuals"] = {
1257003,
},
["Artiste victime de blessure"] = {
1257004,
1257096,
},
["[DNT] Riding Yak - Destination Reached"] = {
1257005,
},
["Spores actives"] = {
1257006,
},
["[DNT] Bubble Attack Target Finder (DELETE ME)"] = {
1257008,
},
["Prop Hunt - Get Furniture - Blood Elf Chair"] = {
1257009,
},
["Prop Hunt - Get Furniture - Armillary Chair"] = {
1257012,
},
["Corruption de bois clair"] = {
1257054,
},
["Charogne calamiteuse"] = {
1257058,
},
["Conduit de noyétincelle"] = {
1257063,
1265319,
},
["Radiance du vertueux"] = {
1257064,
1257066,
},
["Dragonnet de l’étincelle stellaire"] = {
1257069,
},
["Récupérer une bannière vulpérine sablonneuse"] = {
1257070,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Crafting_WeaponRack01.m2"] = {
1257071,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Crafting_WeaponRack01_Empty.m2"] = {
1257072,
},
["Récupérer un marteau rudimentaire purifié"] = {
1257073,
},
["Récupérer une toile vierge"] = {
1257074,
},
["Récupérer le tableau sans cadre « La Lumière fleurit »"] = {
1257075,
},
["Venom Weapons [DNT]"] = {
1257076,
},
["Récupérer une caisse en bois robuste ouverte"] = {
1257077,
},
["Afflux de noyétincelle"] = {
1257078,
1257079,
1257091,
1262499,
1265332,
1265334,
1284664,
},
["Charogne convalescente"] = {
1257081,
},
["Échappement en fusion"] = {
1257084,
1257086,
},
["Miasme dévorant"] = {
1257085,
1257087,
1258202,
1272102,
},
["Vague nécrotique"] = {
1257088,
},
["[DNT]Throw Meat"] = {
1257089,
},
["Miasme persistant"] = {
1257093,
1258192,
1276611,
},
["Mort confirmée"] = {
1257095,
},
["Empty Tray [DNT]"] = {
1257098,
},
["Sens du circuit"] = {
1257100,
},
["Balle d’ombre maussade"] = {
1257104,
1260831,
},
["Anguish [DNT]"] = {
1257111,
},
["Empalement de noyétincelle"] = {
1257112,
1257113,
1257114,
1257115,
},
["[DNT] Mechagon Jump Pad [normal]"] = {
1257131,
},
["[DNT] Mechagon Jump Pad"] = {
1257132,
},
["[DNT] Jump Pad Fire Visual"] = {
1257133,
},
["[DNT] Jump Pad Object Summon"] = {
1257134,
},
["[DNT] Jump Pad Trigger Aura [normal]"] = {
1257135,
},
["[DNT] Spawn Aura"] = {
1257136,
1316732,
1322501,
},
["Terratracien infâme"] = {
1257161,
1257163,
1257164,
},
["Ramassage de grigri"] = {
1257162,
},
["[DNT] Update Luck Stacks"] = {
1257165,
},
["Placer des éléments de décoration de L’adieu aux armes dans la réserve"] = {
1257166,
},
["Relique engloutie"] = {
1257171,
1257184,
1257185,
},
["[DNT] Summon Drust Native Female"] = {
1257173,
1257205,
},
["[DNT] Summon Drust Realm Monster"] = {
1257174,
1257201,
1321036,
},
["[DNT] Wave Listener Aura"] = {
1257176,
},
["Insigne des îles Brisées"] = {
1257179,
},
["Annulation de Rester un instant et écouter"] = {
1257182,
},
["[DNT] Summon Maw Shade"] = {
1257194,
1318257,
1318259,
1318282,
1321032,
},
["[DNT] Summon Wicker Man"] = {
1257198,
1318236,
1318240,
1318284,
1321034,
},
["[DNT] Step 04 Wave Aura"] = {
1257199,
},
["Récupérer une créature"] = {
1257214,
1257269,
1257270,
1282606,
1282607,
},
["Impact astral"] = {
1257216,
1257220,
1257221,
},
["Gros aimant"] = {
1257217,
},
["Canvas Vendor Unlock [DNT]"] = {
1257276,
},
["[DNT] Ride Magnet"] = {
1257281,
},
["[DNT] Health - UIWidget - 0"] = {
1257297,
},
["Oubli de l’œil"] = {
1257299,
1257322,
1257327,
1257341,
1262571,
},
["[DNT] Lost a Luckydo"] = {
1257300,
},
["Granule radieux"] = {
1257320,
1257323,
1257325,
},
["[DNT] Summon Tome"] = {
1257340,
1257353,
1257649,
1258015,
1267133,
},
["12.0.5 Event - Prop Hunt - Label Bunny - CHEAT - Advance Next Step"] = {
1257342,
},
["Grenades imprégnées de ténèbres"] = {
1257344,
},
["Grenade imprégnée de ténèbres"] = {
1257346,
},
["12.0.5 Event - Prop Hunt - Label Bunny - CHEAT - Restart Scenario"] = {
1257347,
},
["[DNT]Tazavesh Entrance Teleport"] = {
1257351,
},
["12.0.5 Event - Prop Hunt - Console Bunny - CHEAT - End Scenario"] = {
1257352,
},
["Barrage hirsute"] = {
1257354,
1257355,
},
["Atrium Ombreux"] = {
1257357,
},
["Channel: Cosmic Void Beam to Target Chest [DNT]"] = {
1257358,
},
["[dnt] Ensnared Elves Reverse Cast - Channeled"] = {
1257360,
},
["12.0.7 Event - Prop Hunt - Label Bunny - Seeking"] = {
1257362,
},
["Radiance éblouissante"] = {
1257367,
1257618,
},
["[DNT] Create Void Fissures - Cosmetic (JTL)"] = {
1257498,
},
["[DNT] Victory Emote"] = {
1257499,
},
["Ponction d’essence"] = {
1257500,
},
["[DNT] Storm Emote"] = {
1257501,
},
["12.0.5 Event - Prop Hunt - Console Bunny - CHEAT - Toggle Furniture Stacking"] = {
1257503,
},
["Explosion de ruine"] = {
1257504,
1257510,
},
["Protection sinistre"] = {
1257505,
1270079,
1270085,
},
["Kill Credit - Pull Boss (DNT)"] = {
1257507,
},
["Combat Name Override [DNT]"] = {
1257508,
1270689,
},
["Détonation de noyétincelle"] = {
1257509,
1257512,
1257521,
1257523,
1257524,
1257525,
1257526,
1265873,
1265894,
1265895,
},
["Récupérer un chevalet d’artisanat sin’dorei"] = {
1257513,
},
["[DNT] Debug - Deactivate Dest Conduit (x1)"] = {
1257515,
},
["[dnt] Boss Pull Ping (2) - 50m (DAS)"] = {
1257519,
},
["[dnt] Boss Die or Reset Ping - 50m (DAS)"] = {
1257522,
},
["Floraison sylvestre"] = {
1257531,
},
["[dnt] Boss Pull Ping Player Trigger (1) (DAS)"] = {
1257532,
},
["[DNT] Petalwing Taxi Interact Cosmetics"] = {
1257534,
},
["Accès refusé"] = {
1257536,
},
["Accès refusé !"] = {
1257539,
},
["Porte illidari"] = {
1257547,
},
["Embrasement ombreux"] = {
1257548,
},
["Piège : fumée et miroirs"] = {
1257549,
},
["Kill Credit: Portal Summoned (DNT)"] = {
1257550,
},
["Souvenir de défis d’époque"] = {
1257555,
},
["Égide sacrificielle"] = {
1257556,
1257587,
1257592,
1257873,
1260820,
1260821,
1260824,
},
["Parler à Li Li"] = {
1257558,
1259855,
1285459,
1285944,
1286039,
},
["Pillage royal"] = {
1257559,
},
["Portal: Argus [DNT]"] = {
1257564,
},
["Ruse divine"] = {
1257567,
1257595,
1257601,
1257613,
1257687,
1268596,
1278137,
1278138,
},
["[DNT] Clone With  Name"] = {
1257571,
},
["Brasier du Vide"] = {
1257572,
1257573,
1257578,
1257583,
1257646,
},
["Artisanat du minage"] = {
1257589,
},
["Marque de promotion de Midnight"] = {
1257590,
},
["[DNT] Summon Summoner"] = {
1257591,
},
["[DNT] Pre Dawntower Conversation"] = {
1257594,
},
["Face à la mort"] = {
1257600,
},
["Impact du Crépuscule"] = {
1257609,
1257637,
1260827,
1260829,
},
["[DNT] Post Rise of the Reckoning"] = {
1257645,
},
["Globules flottants"] = {
1257651,
1263157,
1273030,
1281393,
1282537,
1309527,
},
["Salve de givre-ombre"] = {
1257653,
},
["12.0.5 Event - Prop Hunt - Player Vehicle - Finder (Seeker) - Choice"] = {
1257656,
},
["Dévastation fâcheuse"] = {
1257658,
},
["[DNT] Post Into a Skittering City conversation"] = {
1257659,
},
["[DNT] Door VFX, Small"] = {
1257662,
},
["Vernis astral de conquérant"] = {
1257668,
},
["Laque astrale de conquérant"] = {
1257669,
},
["Cosmetic - Beam [DNT]"] = {
1257672,
},
["[DNT] Snowroller Buff"] = {
1257683,
},
["Portejoie"] = {
1257685,
},
["Récupérer un petit lit à défenses d’Orgrimmar"] = {
1257688,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Furniture_Table02.m2"] = {
1257689,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Structure_Cage01.m2"] = {
1257690,
},
["Récupérer une porte tissée de racines"] = {
1257691,
},
["Désorientation dans la faille"] = {
1257694,
1257695,
1257696,
1258078,
},
["Échos ravivés – Terminé"] = {
1257702,
},
["Fragment scintillant"] = {
1257714,
1257718,
1257725,
1257731,
1257735,
1257794,
1257825,
},
["Bulle envoûtante"] = {
1257717,
1258038,
1258060,
1259626,
1260012,
1276710,
1284015,
1294159,
},
["KC: Eagle Feather Collected (DNT)"] = {
1257719,
},
["Swing brutal"] = {
1257723,
},
["TEST - ABUNDANCE"] = {
1257726,
},
["Monstre à tentacouacs"] = {
1257730,
},
["12.0.7 Event - Prop Hunt - Player Vehicle - Finder - OnEnter"] = {
1257732,
},
["Éruption d’éclat"] = {
1257737,
},
["[DNT] Talking Head: Major 01 - Intro"] = {
1257741,
},
["Réplique d’Exodar"] = {
1257742,
},
["Observer le 1er remède"] = {
1257744,
},
["Nova de noyétincelle"] = {
1257748,
1257751,
1257752,
1257754,
},
["[DNT] Non-Player Furniture - Walking"] = {
1257749,
},
["[DNT] Non-Player Furniture - NOT Walking"] = {
1257750,
},
["Artisanat de l’herboristerie"] = {
1257756,
},
["Couture artisanale"] = {
1257760,
},
["Artisanat de l’alchimie"] = {
1257761,
},
["Artisanat de la forge"] = {
1257762,
},
["Artisanat de l’ingénierie"] = {
1257763,
},
["[DNT] First Time Home Entry"] = {
1257764,
},
["Jeu d’ingrédients – Couverture"] = {
1257765,
},
["[DNT] First Time Home Entry Credit"] = {
1257766,
},
["Travail du cuir artisanal"] = {
1257767,
},
["Artisanat de la calligraphie"] = {
1257768,
},
["Joaillerie artisanale"] = {
1257769,
},
["[DNT]Bubble trigger"] = {
1257773,
},
["Traits d’Halazzi"] = {
1257775,
},
["Dragonflight Catch Up Teleport (DNT)"] = {
1257778,
},
["Monstruosité de chair"] = {
1257783,
1257784,
},
["[DNT] First Time Neighborhood Entry Credit"] = {
1257785,
},
["[DNT]Suck the Murloc"] = {
1257793,
},
["[DNT]Fly to bubble"] = {
1257795,
1261307,
},
["Étalage de Lune-d’Argent"] = {
1257796,
1259659,
},
["Piège : sphère du Vide"] = {
1257798,
},
["Shader du Vide fantomatique"] = {
1257803,
},
["Maléfice d’isolation"] = {
1257806,
1257807,
1257813,
},
["Carreau lourd"] = {
1257815,
},
["Brazier Dance, Big [DNT]"] = {
1257837,
},
["Piétinement ancestral"] = {
1257839,
1257847,
1257853,
1257879,
},
["Torche du souvenir"] = {
1257846,
},
["Heurt nécrotique"] = {
1257855,
1257856,
1283703,
},
["Effigie maudite"] = {
1257861,
},
["Hostile Shader [DNT]"] = {
1257865,
},
["[DNT] Choose Trap"] = {
1257866,
},
["Observer le 2e remède"] = {
1257867,
},
["Observer le 3e remède"] = {
1257868,
},
["Hystérie démentielle"] = {
1257869,
},
["Placement d’urne"] = {
1257872,
},
["Renforcement d’ombreflamme"] = {
1257874,
},
["12.0 Devourer - LLS - Q03 - Credit: Urn Placement [DNT]"] = {
1257876,
},
["Graines antiques"] = {
1257878,
1257905,
1257906,
1276152,
1276516,
1276517,
},
["Masque brisé"] = {
1257882,
},
["[DNT]Self Vehicle Check"] = {
1257883,
},
["Écrasement ancestral"] = {
1257895,
1257898,
},
["Apparition de chagrin"] = {
1257902,
},
["Drink Cover (DNT)"] = {
1257907,
},
["Explosion de chair"] = {
1257908,
1257912,
},
["[DNT]How many Murloc inside"] = {
1257909,
},
["[DNT] Profession Check"] = {
1257910,
},
["[DNT]1 Murloc in bubble"] = {
1257911,
},
["[DNT]2 Murloc in bubble"] = {
1257918,
},
["Pathogène sangrerage"] = {
1257927,
},
["Récupérer un marteau de forge de Tranchevent"] = {
1257929,
},
["Récupérer une pioche de minage de Tranchevent"] = {
1257930,
},
["Récupérer une scie à main de bûcheronnage de Tranchevent"] = {
1257931,
},
["Récupérer un burin d’artisanat de Tranchevent"] = {
1257932,
},
["Récupérer une pelle de péon de Tranchevent"] = {
1257933,
},
["[DNT] Gold Enemy Stun"] = {
1257934,
},
["[DNT] 12.0 Z2 - Local 08 - Q05 - Bindings Released KC"] = {
1257935,
},
["Festoyez !"] = {
1257937,
1264415,
},
["[DNT] Gold Enemy Flying"] = {
1257938,
},
["[DNT]10 Murloc in bubble"] = {
1257939,
},
["Tourment du Vide"] = {
1257940,
},
["Annuler infection sangrerage"] = {
1257941,
},
["Toucher de l’archimage"] = {
1257942,
1257947,
1257950,
1258036,
1258134,
},
["Golem gangrené"] = {
1257949,
},
["Récupérer une valve à vapeur triple-testée"] = {
1257951,
},
["Récupérer des plans de science folle"] = {
1257952,
},
["Récupérer des câbles électriques de sécurité"] = {
1257953,
},
["Récupérer une console de contrôle de Mécagone"] = {
1257954,
},
["Récupérer un levier grippé"] = {
1257955,
},
["Récupérer un levier pro turbo à double action"] = {
1257956,
},
["Récupérer une jauge mécanique"] = {
1257957,
},
["Récupérer une double jauge mécanique"] = {
1257958,
},
["Récupérer des pistons animés"] = {
1257959,
},
["Récupérer une courroie solide"] = {
1257960,
},
["Récupérer une lanterne à lumière bleue"] = {
1257961,
},
["Récupérer un dispositif mécanique Z-205"] = {
1257962,
},
["Récupérer un écrou de machine bien huilé"] = {
1257963,
},
["Récupérer une paire de câbles électriques improvisés"] = {
1257964,
},
["[DNT] [AUTOGEN] Collect Gnomeregan Recyli-Kiln - DO NOT USE - duplicate"] = {
1257965,
},
["Récupérer une station de recharge miniature"] = {
1257966,
},
["Récupérer un dispositif de maintenance et de stockage galvanique"] = {
1257967,
},
["Récupérer une chaise suspendue à floraison printanière"] = {
1257968,
},
["Bavure"] = {
1257982,
1257983,
},
["Énergie naissante"] = {
1257984,
},
["Fléau-d’effroi"] = {
1257986,
},
["Invocation d’aigle vilebranche"] = {
1258005,
},
["Freiner"] = {
1258006,
1258007,
1258008,
},
["[DNT] Runic Binding Visual"] = {
1258012,
},
["{DNT} Teleport to Foundation Hall"] = {
1258013,
},
["Récitation"] = {
1258014,
1258051,
},
["Bénédiction de Loa"] = {
1258017,
},
["[DNT] Accept"] = {
1258022,
},
["Kolère du kafa"] = {
1258023,
},
["Incense Smoke Cloud [DNT]"] = {
1258024,
},
["[DNT]3 Murloc in bubble"] = {
1258025,
},
["[DNT]4 Murloc in bubble"] = {
1258026,
},
["[DNT]6 Murloc in bubble"] = {
1258028,
},
["[DNT]7 Murloc in bubble"] = {
1258031,
},
["[DNT]8 Murloc in bubble"] = {
1258034,
},
["[DNT]9 Murloc in bubble"] = {
1258035,
},
["[DNT] Boss 4 RP - Breath Channel"] = {
1258040,
},
["Assaut en essaim"] = {
1258042,
1258052,
},
["[DNT] Boss 4 RP - Missile Area Units"] = {
1258048,
1258056,
},
["Carrying a Fish [DNT]"] = {
1258049,
},
["Portal: Argus to Voidstorm [DNT]"] = {
1258057,
},
["[DNT] Boss 4 RP - Stomp w/FX"] = {
1258061,
},
["War Within Catch Up Teleport Cover (DNT)"] = {
1258062,
},
["[DNT] Kafanated Wyvern - Summon 01"] = {
1258066,
},
["[DNT] Kafanated Wyvern - Maintain Summons 01"] = {
1258067,
},
["[DNT] Kafanated Wyvern - Summon 02"] = {
1258069,
},
["[DNT] Kafanated Wyvern - Maintain Summons 02"] = {
1258070,
},
["Onction"] = {
1258071,
1283268,
1283272,
},
["Arator Teleport (DNT)"] = {
1258073,
},
["Zèle du Vide"] = {
1258074,
},
["[DNT] Wyvern Anim Replacements"] = {
1258075,
},
["Fixe la valeur du besoin"] = {
1258076,
},
["[DNT] Too Kafa Krazed"] = {
1258083,
},
["Vol d’ombre"] = {
1258086,
},
["Reconstitution occulte"] = {
1258092,
1258093,
1258095,
1258096,
1258097,
1258098,
},
["Morceau de glace"] = {
1258099,
},
["[dnt] Runic Locks Bind Idago Right Hand"] = {
1258100,
},
["[DNT] Delay While Moving - 2 sec"] = {
1258101,
},
["[DNT] Delay While Moving - 3 sec"] = {
1258102,
},
["[DNT] Delay While Moving - 1.5 sec"] = {
1258103,
},
["[DNT] Delay While Moving - 2.5 sec"] = {
1258104,
},
["[DNT] Create  Square- Area Area-Trigger"] = {
1258105,
},
["[dnt] Runic Locks Bind Idago Left Hand"] = {
1258107,
},
["Fidèle de Dundun"] = {
1258112,
},
["[dnt] Generic - ArtDualLoop - Neck Down - Looping (DAS)"] = {
1258115,
},
["[DNT]Knockback"] = {
1258116,
},
["[DNT]Tornado cosmic visual"] = {
1258117,
},
["Chacunx pour soi"] = {
1258120,
},
["Moine/Moniale Marche-vent"] = {
1258122,
},
["Housing Teleport (DNT)"] = {
1258123,
1258196,
1263365,
},
["Piège choisi : Vide"] = {
1258124,
},
["[DNT] WTF JUST END ALREADY"] = {
1258125,
},
["Piège choisi : fumée"] = {
1258126,
},
["Piège choisi : sable"] = {
1258127,
},
["[DNT][No Visual]All Tornado despawn time"] = {
1258130,
},
["[DNT] Run Script to Pick Trap Delivery"] = {
1258132,
},
["Moine/Moniale Tisse-brume"] = {
1258138,
},
["Vents amalgamés"] = {
1258140,
},
["[DNT] Send Event - Q0405 Complete"] = {
1258141,
},
["[DNT] Scale for Arator"] = {
1258143,
},
["Saw Content Tutorial (DNT)"] = {
1258144,
},
["Avis à trois étoiles"] = {
1258145,
},
["Avis à une étoile"] = {
1258146,
},
["Portail de l’effroi"] = {
1258147,
1258157,
1258167,
},
["Chakram de vent"] = {
1258148,
1258152,
1258160,
},
["Et paf !"] = {
1258149,
},
["Traçage de cercle rituel"] = {
1258151,
1258156,
},
["Moine/Moniale Maître brasseur"] = {
1258153,
},
["[DNT] Boss 1 RP Stalker Cosmetics"] = {
1258155,
},
["[DNT] Boss 1 RP Caster Cosmetics"] = {
1258165,
},
["Heurt sauté"] = {
1258168,
1258173,
},
["Apparition de regret"] = {
1258175,
},
["Decline Offer (DNT)"] = {
1258182,
},
["[DNT] Boss 1 Heavy Cosmetics"] = {
1258183,
},
["Cosmetic - Generic - AttackSpecial"] = {
1258184,
},
["[DNT]Summon LT"] = {
1258185,
1258186,
},
["Apparition de perte"] = {
1258194,
},
["Dummy Spell (DNT)"] = {
1258195,
},
["[DNT]Pop!"] = {
1258198,
},
["[DNT] - Add soup item after delay"] = {
1258203,
1258204,
},
["12.0.5 Event - Prop Hunt - Funiture - Anchor"] = {
1258208,
},
["[DNT] [AUTOGEN] Collect Sandy Vulpera Banner - do not use - duplicate"] = {
1258211,
},
["Récupérer une petite table carrée de Tranchevent"] = {
1258212,
},
["Récupérer un crâne convoité de champion ogre"] = {
1258213,
},
["[DNT]Boss RP Aura"] = {
1258221,
},
["Lignée de cellules intermédiaire"] = {
1258224,
1258225,
},
["Bâtonnet à maléfice vilebranche"] = {
1258230,
1258246,
1258247,
},
["Pas encore !"] = {
1258240,
},
["Kill Credit - Remember the Sunwell (NJS)"] = {
1258261,
},
["[DNT] Clean Up Summons"] = {
1258266,
},
["[DNT] Riding Yak - Task Complete"] = {
1258269,
},
["[DNT] Count Loot"] = {
1258271,
},
["Litanie de courroux lumaveuglé"] = {
1258275,
1263721,
1263727,
},
["[DNT] Overkafanated Commands"] = {
1258276,
},
["C’est l’heure de planer !"] = {
1258280,
},
["Tirez ! Tirez !"] = {
1258281,
},
["Faites un tonneau !"] = {
1258282,
},
["Flambeau de courroux lumaveuglé"] = {
1258283,
1263725,
},
["On Endeavor [DNT]"] = {
1258287,
1291589,
1310347,
},
["[DNT] Clear Trap"] = {
1258321,
},
["[DNT] Boss Emote Clear"] = {
1258322,
},
["[DNT] Send Event - Q0203 Accepted"] = {
1258335,
},
["Sème-désordre"] = {
1258337,
},
["[DNT] Send Event - Q0203 Complete"] = {
1258341,
},
["Évasion de Fort-de-Durn"] = {
1258342,
1260571,
},
["Grigri récompense"] = {
1258346,
},
["Guérison abyssale"] = {
1258347,
},
["[DNT] Self Ping"] = {
1258348,
},
["Retirer les accessoires"] = {
1258349,
},
["Sharpen Blade [DNT]"] = {
1258350,
},
["[DNT] Bonus Event Aura - Giant Node"] = {
1258351,
1258352,
},
["Retirer les détecteurs"] = {
1258353,
},
["[DNT] Puppet Beams"] = {
1258354,
},
["[DNT] Overkafanated Spline 01 - Alliance"] = {
1258355,
},
["[DNT] Overkafanated Spline 02 - Alliance"] = {
1258356,
},
["Lame à aiguiser"] = {
1258357,
1258405,
},
["Invocation d’une diversion chant d’oiseau"] = {
1258358,
},
["Lancer la campagne des chroniques des Loas"] = {
1258361,
1258363,
1258364,
1258368,
1261186,
1261188,
1261192,
},
["Piège : chant d’oiseau"] = {
1258362,
},
["[DNT] Tamed - Spline 01"] = {
1258370,
},
["[DNT] Tamed - Spline 02"] = {
1258371,
},
["Camouflage repéré !"] = {
1258376,
},
["[DNT] Lil' Exodar Aura Expired"] = {
1258382,
},
["Retourner au donjon"] = {
1258383,
},
["Infection accablante"] = {
1258385,
},
["Grenouille frénétique"] = {
1258386,
1258389,
},
["Maîtrise : Maître d’armes"] = {
1258398,
},
["Toucher herbacé"] = {
1258402,
},
["Aspect du guépard amélioré"] = {
1258407,
},
["Rapporter les livres"] = {
1258408,
1258415,
},
["Entaille toxique"] = {
1258417,
},
["Récupérer une hache de déboisement de Tranchevent"] = {
1258421,
},
["Ping de fusée irradiante"] = {
1258422,
},
["Fusée irradiante"] = {
1258423,
1258424,
1258425,
1258427,
},
["Braise irradiante"] = {
1258426,
},
["Lame de supplice"] = {
1258432,
1258433,
},
["Fêlefrappe"] = {
1258435,
},
["Coup de moisson"] = {
1258438,
},
["Entaille fléau-du-givre"] = {
1258439,
1258445,
1282170,
},
["Infusion nécromantique"] = {
1258448,
1259791,
},
["Lien impérissable"] = {
1258454,
1258455,
1258456,
1258457,
1277258,
},
["Frappes de pourrissement"] = {
1258458,
1258459,
1262929,
1262930,
},
["Mutilation bondissante"] = {
1258460,
1258461,
1258462,
1258463,
1258464,
},
["Giclée infectieuse"] = {
1258469,
1258470,
1259116,
1259155,
1282147,
},
["Sprint titubant"] = {
1258473,
},
["Téléportation vers le cap Fondateur"] = {
1258476,
},
["Fange du Noir bourbier"] = {
1258479,
},
["Téléportation vers les rivages de Tranchevent"] = {
1258484,
},
["Aspect de la tortue amélioré"] = {
1258485,
},
["Emprise de Bourbefange"] = {
1258488,
},
["[dnt] Channel: Shadowlava Beam to Target"] = {
1258491,
},
["Hold Barrel [DNT]"] = {
1258492,
1258497,
},
["Sifflement suivant"] = {
1258493,
1258566,
},
["Siphon flétrissant"] = {
1258498,
1260742,
1261329,
},
["Brûlure de l’esprit"] = {
1258502,
1258503,
},
["Rugissement guttural"] = {
1258509,
},
["[DNT]Blind Ping"] = {
1258515,
},
["[DNT]Blind Trigger"] = {
1258516,
},
["[dnt] Lost Revantusk Reverse Cast - Channeled"] = {
1258517,
},
["Explosion dévorante"] = {
1258521,
1320906,
},
["[DNT] Bloody Explosion"] = {
1258524,
1318456,
},
["Annuler Premiers soins"] = {
1258532,
},
["Saturateur du Vide instable"] = {
1258535,
},
["Entrer dans le raid de la flèche du Vide en mode histoire"] = {
1258536,
},
["Invocation de wyrms"] = {
1258537,
},
["Invocation de wyrm"] = {
1258538,
1258540,
},
["[DNT] Channel: Infuse Area With Shadow"] = {
1258542,
},
["Joaillerie précieuse"] = {
1258544,
},
["[dnt] Channel: Shadow Beam to Target"] = {
1258553,
},
["Attaque-surprise"] = {
1258556,
},
["Do Not use Test"] = {
1258557,
},
["[DNT] Zoom Camera"] = {
1258568,
},
["Céleste sabot-tonnerre"] = {
1258573,
},
["Céleste tempête-d’or"] = {
1258574,
},
["[DNT] Vehicle Ping Test"] = {
1258584,
},
["Tempête menaçante"] = {
1258587,
1258589,
1258591,
1258592,
1258593,
1258767,
1258768,
1258769,
1258770,
1258771,
1258892,
1284022,
1284023,
1284024,
1284025,
1284026,
1284027,
1284029,
1284030,
1284098,
1288778,
1289077,
1289204,
1289299,
1289333,
},
["Maléfice nécrotique"] = {
1258590,
1258604,
1258845,
},
["Champ d’entrave"] = {
1258595,
},
["Pilier de Lumière"] = {
1258597,
1273074,
},
["[dnt] Cosmetic - Generic - Attack1H - Inanimate Object - Current Target"] = {
1258600,
},
["Un massacre !"] = {
1258601,
1258616,
},
["[dnt] Channel Aura on Self: Hold Elaborate Shadow"] = {
1258607,
},
["Tombe la nuit"] = {
1258608,
},
["Malédiction de givre-ombre"] = {
1258609,
},
["Ensemble : tenue de combat de haut garde du triumvirat"] = {
1258612,
},
["Repoussement vigoureux"] = {
1258613,
1292135,
1320887,
},
["Ensemble : vêtements du conservatorium oublié"] = {
1258614,
},
["[PH] Attacker Aura - Heating Up - Tree A"] = {
1258615,
},
["Ensemble : tenue de parade de cherche-lumière d’Érédath"] = {
1258617,
},
["Contrariété totale !"] = {
1258618,
1282633,
},
["Recommandation de la cour des Moissonneurs"] = {
1258627,
},
["Recommandation de l’Hallali"] = {
1258629,
},
["Venin vorace"] = {
1258630,
},
["Recommandation de l’Armée immortelle"] = {
1258631,
},
["Recommandation des Transcendés"] = {
1258633,
},
["Recommandation de Ve’nari"] = {
1258634,
},
["Recommandation des Confirmés"] = {
1258635,
},
["Recommandation de la cour de la Nuit"] = {
1258636,
},
["Recommandation de la cour des Braises"] = {
1258637,
},
["Vrilles déchiqueteuses"] = {
1258639,
1258641,
1258649,
1258663,
1258781,
1258789,
},
["Recommandation des Maîtres des sutures"] = {
1258642,
},
["Récupérer un brise-vue mécanique inefficace"] = {
1258643,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_RopeHanging02_NonAnimated.m2"] = {
1258644,
1262492,
},
["Recommandation de Marasmius"] = {
1258645,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_BBQRoaster01.m2"] = {
1258646,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_Plate01.m2"] = {
1258647,
},
["Recommandation de l’Avancée de la mort"] = {
1258648,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Crafting_Canvas09.m2"] = {
1258650,
},
["Récupérer le tableau « Lanterne des Chants éternels »"] = {
1258651,
},
["Recommandation du Codex des archivistes"] = {
1258652,
},
["Recommandation des Éclairés"] = {
1258653,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_Chandelier01_Void.m2"] = {
1258654,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging04_Void.m2"] = {
1258655,
},
["[DNT]Light Infused"] = {
1258664,
},
["Décomposition fatale"] = {
1258667,
},
["Tourbillons déchaînés"] = {
1258668,
1258669,
1258671,
1258673,
1258676,
1258677,
},
["Lumière du crescendo cosmique"] = {
1258672,
},
["[DNT] Dundun Explodes Enemy"] = {
1258680,
},
["[DNT] Summon Callum"] = {
1258741,
},
["[DNT] Summon Imperia"] = {
1258742,
},
["[DNT] Ping Callum"] = {
1258743,
},
["[DNT] Cancel Summons Aura"] = {
1258745,
},
["Décomposition spatiale"] = {
1258749,
},
["Détonation de sangsues"] = {
1258750,
},
["[DNT] Channel: Draw Shadow Missiles from Target"] = {
1258765,
},
["Lanceur de citrouille"] = {
1258778,
1258782,
},
["[DNT] Maintain Anais Summon"] = {
1258790,
},
["[DNT] Summon Anais"] = {
1258792,
},
["Mur odorant"] = {
1258794,
},
["Heurtoir à trois têtes"] = {
1258797,
1258799,
1264248,
1264249,
1300706,
1300707,
},
["Apprendre une technique de combat"] = {
1258800,
1258801,
},
["Marque de feu rituelle"] = {
1258806,
1258813,
1258823,
1262411,
1262421,
},
["[DNT] Reevaluate Treasure Hunt Criteria"] = {
1258807,
},
["Manchots empereurs jumeaux"] = {
1258810,
1258811,
},
["Torrent de détresse"] = {
1258817,
1258820,
1258826,
},
["Calligraphie du Vide"] = {
1258818,
},
["[DNT] Kill Blingtron Summons"] = {
1258825,
},
["[DNT] Remove Control Metal"] = {
1258828,
1258835,
1258842,
},
["Lames impitoyables"] = {
1258831,
1258833,
},
["Éruption rance"] = {
1258834,
1258839,
},
["[dnt] Death Ping - 30m (DAS)"] = {
1258841,
},
["Courroux en fusion"] = {
1258843,
},
["[DNT] Flag Intro"] = {
1258848,
},
["Thé de fleur-fantôme au fruit solaire"] = {
1258850,
},
["Assistant de P.O.S.T.E."] = {
1258852,
},
["Torrent de châtiment"] = {
1258853,
},
["[DNT][No visual]Tidepiercer's Rush"] = {
1258857,
},
["Acceptation"] = {
1258861,
},
["Récupérer une fenêtre tissée de racines"] = {
1258864,
},
["Collect [DNT] [AUTOGEN] 12XP_Generic_Furniture_Canvas01.m2"] = {
1258871,
},
["Collect [DNT] [AUTOGEN] 12XP_Generic_Furniture_Canvas04.m2"] = {
1258875,
},
["Protection de Lumière"] = {
1258877,
1258878,
},
["[DNT] Hold Head"] = {
1258879,
},
["Piège nécrotique"] = {
1258884,
1258888,
},
["Ténacité de Teldrassil"] = {
1258885,
},
["Sagacité de Nordrassil"] = {
1258886,
},
["Rapidité d’Amirdrassil"] = {
1258887,
},
["Force de Shaladrassil"] = {
1258890,
},
["Marées pulsatiles"] = {
1258894,
1271380,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Special_EnergyFocus01.m2"] = {
1258896,
},
["[DNT] Conversation event"] = {
1258898,
1283914,
1283915,
1283916,
1283917,
},
["Effondrement tectonique"] = {
1258899,
},
["Réparée"] = {
1258900,
},
["Récupérer un grand belvédère de Tranchevent"] = {
1258902,
},
["Fureur mortelle"] = {
1258903,
},
["Puiser dans la mort"] = {
1258904,
},
["Téléportation des personnages-joueurs hors du donjon"] = {
1258907,
},
["[DNT] Make Taplist Cast Summon"] = {
1258910,
},
["[DNT] Summon Zapgut Gland @ Eel Dest"] = {
1258933,
},
["[DNT] Ping Taplist"] = {
1258934,
1284055,
1289159,
1316939,
},
["Changement de phase P2 -> P3"] = {
1258965,
},
["Lacération fongique"] = {
1258966,
},
["Agression ciblée"] = {
1258967,
1258968,
1258972,
1272261,
1290575,
1290576,
},
["Taeshalach"] = {
1258970,
},
["Becrugueux"] = {
1258975,
},
["Arsenal : lances d’Odyn"] = {
1258983,
},
["Cosmetic - ChannelCastOmni Breakable (10.x)"] = {
1258991,
},
["[dnt] Send Missiles at Target - Void Cosmic - WIP - Channeled"] = {
1258993,
},
["12.0 Devourer - LLS - Q05 Failed Portal [DNT]"] = {
1258994,
},
["Poigne plongeante"] = {
1258995,
1258996,
1258997,
1258998,
1259071,
},
["[DNT] Give Totem"] = {
1259000,
1259237,
},
["Lacération du raptor"] = {
1259003,
1259017,
1259019,
1262293,
1262343,
1262361,
},
["[DNT] Murloc Wave Heroic"] = {
1259018,
},
["[DNT] Test Spires of Ascension"] = {
1259022,
},
["Invocation de la faille"] = {
1259023,
},
["[DNT] Step"] = {
1259024,
1259084,
1259097,
1265499,
1315750,
1315751,
1315752,
1315753,
1315754,
},
["Piège : mort de l’oiseau chanteur"] = {
1259031,
},
["[DNT] Auto Attack Anim"] = {
1259032,
},
["Arc infernal"] = {
1259047,
},
["Faveur de Kulzi"] = {
1259061,
},
["[DNT] Cast Necromancy Omni"] = {
1259063,
},
["Libération de personnage prisonnier"] = {
1259069,
1264901,
},
["[DNT] Change PDEC"] = {
1259070,
1259423,
1259462,
1286081,
1286083,
},
["[DNT] Test Plaguefall"] = {
1259072,
},
["[DNT] Test Necrotic Wake"] = {
1259074,
},
["[DNT] Test Halls of Atonement"] = {
1259075,
},
["[DNT] Test De Other Side"] = {
1259076,
},
["[DNT] Test Sanguine Depths"] = {
1259077,
},
["[DNT] Make Vulnerable"] = {
1259078,
},
["[DNT] Face Player"] = {
1259079,
},
["[DNT] Activate Object"] = {
1259082,
},
["Choc de lave"] = {
1259086,
},
["Zap de Zed !"] = {
1259087,
1259088,
},
["Abandon aux ténèbres"] = {
1259090,
1259091,
},
["[DNT]Summon 1"] = {
1259094,
1259098,
},
["[DNT]Summon 3"] = {
1259099,
},
["[DNT]Summon 5"] = {
1259100,
},
["Rite d’agonie"] = {
1259102,
},
["Bandelettes de folie cosmique"] = {
1259103,
1259153,
1263475,
},
["Marqueur cellulaire"] = {
1259105,
1259106,
1259107,
1259117,
},
["[DNT] Replace Auto Attack"] = {
1259108,
},
["[DNT]Player Update Interaction"] = {
1259114,
},
["[DNT] Alnsight Cosmetic Alpha"] = {
1259121,
},
["Frappe brise-os"] = {
1259122,
},
["Start Tailoring Missile [DNT]"] = {
1259123,
},
["Explosion de spores primordiale"] = {
1259128,
1259130,
},
["Livraison de cadeau !"] = {
1259131,
},
["Récupérer une lampe suspendue de mécanicien de Terremine"] = {
1259136,
},
["Récupérer un bougeoir d’allée de Terremine"] = {
1259137,
},
["Récupérer un tonneau de Lune-d’Argent"] = {
1259138,
},
["Récupérer un pommier d’Elwynn"] = {
1259139,
},
["Tirer hors d’une porte"] = {
1259140,
},
["Le dernier noyau"] = {
1259144,
},
["[DNT] Bunny Stacking Aura"] = {
1259150,
1260625,
1282582,
},
["Unstick Ogre (DNT)"] = {
1259151,
},
["Plans (DNT)"] = {
1259152,
},
["Pari de défi des Bastonneurs"] = {
1259156,
},
["Emballer un cadeau réjouissant"] = {
1259157,
},
["[DNT] Challenge Cancel"] = {
1259159,
},
["[DNT][No Visual]Water Jet"] = {
1259160,
1280320,
},
["Récupérer un pommier du cap Fondateur"] = {
1259161,
},
["Récupérer un pointeur à ressorts"] = {
1259162,
},
["Récupérer une fontaine ancestrale de Zul’Aman"] = {
1259163,
},
["Récupérer un puits amani"] = {
1259164,
},
["Récupérer une lampe de table élégante"] = {
1259165,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_Bowl01.m2"] = {
1259166,
},
["Récupérer un jonc troll purifié"] = {
1259167,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack05.m2"] = {
1259168,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Candle02.m2"] = {
1259169,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Candle03.m2"] = {
1259170,
},
["[DNT] Control Metal Foozle"] = {
1259177,
1264203,
},
["[DNT] Puppeteered"] = {
1259178,
1260020,
1260054,
1264015,
1264284,
1265083,
},
["[DNT] Q02 A+B Complete"] = {
1259179,
},
["« Coup de tête » ogre"] = {
1259180,
},
["Haranir – Race alliée – Aucune monture"] = {
1259181,
},
["Cryo-explosion"] = {
1259185,
1259187,
1259188,
1259198,
1259199,
1259202,
},
["Téléportation : Lune-d’Argent"] = {
1259190,
1264716,
1289674,
1306553,
1312050,
},
["Destroy Envelope (DNT)"] = {
1259191,
},
["Lit gigogne draconique"] = {
1259195,
},
["Effet de portail : Lune-d’Argent"] = {
1259201,
1286309,
1293287,
},
["[DNT] Fatal Strike - Knockback"] = {
1259203,
},
["Changement de phase P4 État défaillant"] = {
1259204,
},
["Cryo-plaque"] = {
1259205,
1264695,
},
["Vague de rejetons de Zed"] = {
1259206,
},
["Patauger dans la phase"] = {
1259207,
},
["Highlight Whirling Surge (DNT)"] = {
1259208,
},
["Renaissance gangrenée"] = {
1259209,
},
["Invocation d’orbes sacrés"] = {
1259211,
},
["Highlight Surge Forward (DNT)"] = {
1259214,
},
["Highlight Skyward Ascent (DNT)"] = {
1259215,
},
["[DNT] Fatal Strike - Jump Charge"] = {
1259217,
},
["Trait dévorant"] = {
1259218,
},
["[DNT] Fatal Strike - Jump Charge 02"] = {
1259219,
},
["Récupération de têtes de Torsadins"] = {
1259222,
},
["Generic - No Healing Passive"] = {
1259224,
},
["Garde focalisée"] = {
1259226,
1259254,
1259256,
1259279,
1259288,
1278754,
},
["Décharge ombreuse"] = {
1259227,
},
["Puissance volée"] = {
1259230,
},
["Tonnelle pliante de Valdrakken"] = {
1259233,
},
["Âmes angoissées"] = {
1259235,
},
["Suintement de Vide"] = {
1259239,
1268840,
},
["Tapis circulaire draconique"] = {
1259247,
},
["Accès à la phase B"] = {
1259248,
},
["Dans la phase B"] = {
1259249,
},
["[dnt] Boss Pull Ping AoE Ping (DAS)"] = {
1259250,
},
["Récupérer une tour de Tesla gnome"] = {
1259251,
},
["Récupérer une sacoche à fermoir lunaire"] = {
1259252,
},
["Récupérer une lampe de table de l’Incontinental"] = {
1259253,
},
["Déchirure de l’esprit"] = {
1259255,
1273097,
1297110,
},
["Dans la phase C"] = {
1259258,
},
["Accès à la phase C"] = {
1259259,
},
["Blessures du Vide purulentes"] = {
1259260,
1259402,
},
["Dans la phase D"] = {
1259261,
},
["Accès à la phase D"] = {
1259262,
},
["Kriss de l’Allée du meurtre"] = {
1259264,
1259504,
},
["Frappes spectrales"] = {
1259270,
1259274,
},
["Arcanocristal légèrement stabilisé"] = {
1259273,
1259503,
},
["Tonique de soins d’urgence"] = {
1259276,
1259508,
},
["Ouverture sans défense"] = {
1259278,
},
["Flasque de frappe rapide de l’Allée du meurtre"] = {
1259280,
1259591,
},
["Portal to the Isle of Thunder [DNT]"] = {
1259281,
},
["[DNT] Grant Item"] = {
1259282,
1299787,
},
["Terreur de l’Âme-monde"] = {
1259283,
},
["Wind Cast [DNT]"] = {
1259285,
},
["Récupération lente"] = {
1259287,
},
["Injection cosmique"] = {
1259291,
},
["Ultime regard de Vaelgor"] = {
1259293,
},
["[DNT]Vehicle Tracking Aura"] = {
1259295,
1259296,
},
["Orbes de minuit"] = {
1259298,
},
["Récupérer un chandelier en fer de Tranchevent"] = {
1259312,
},
["Ruban de l’Arpenteur des ombres"] = {
1259314,
},
["Récupérer un chandelier en fer à suspension basse de Tranchevent"] = {
1259315,
},
["Récupérer une petite treille dentelée d’Orgrimmar"] = {
1259316,
},
["Tentation de marche-faille"] = {
1259317,
},
["Récupérer un canoë des rivages de Tranchevent"] = {
1259320,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_Banner01.m2"] = {
1259321,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Urn01.m2"] = {
1259322,
},
["Récupérer une urne antique purifiée"] = {
1259323,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_Banner02.m2"] = {
1259324,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Furniture_Table02.m2"] = {
1259325,
},
["Zone céleste"] = {
1259328,
1259329,
},
["[Do Not Use][testing]"] = {
1259331,
},
["[DNT] Ready State Anim"] = {
1259346,
},
["[DNT] Ping Zul'jarra Encounter Complete RP"] = {
1259350,
},
["[DNT] Summon Podlings"] = {
1259358,
},
["Grosse pierre moussue"] = {
1259363,
1259366,
1266200,
},
["Trône doré de Valdrakken"] = {
1259369,
},
["[DNT] Transform: Knight Anais"] = {
1259383,
},
["Clôture de Valdrakken"] = {
1259384,
},
["Piquet de Valdrakken"] = {
1259386,
},
["Télescope de Thaldraszus"] = {
1259404,
},
["Fragments de cristal"] = {
1259409,
1259413,
},
["Ajouter une tranche"] = {
1259415,
},
["Suffocation circonvolutive"] = {
1259418,
1259419,
1259425,
1259426,
},
["[DNT] TESTER SPELL"] = {
1259420,
},
["Littérature du Vol draconique bleu"] = {
1259422,
},
["Visage givré"] = {
1259424,
},
["Tas de marchandises volées"] = {
1259427,
},
["Ensemble : tenue de parade plumefeu"] = {
1259428,
},
["Littérature du Vol draconique rouge"] = {
1259429,
},
["Ensemble : ailes de fée fléchetteuse"] = {
1259430,
},
["Sillage du prédateur"] = {
1259431,
},
["Littérature du Vol draconique vert"] = {
1259433,
},
["[DNT] Create Icy Patch"] = {
1259437,
},
["Isolement"] = {
1259438,
1259440,
},
["Tonneau ficelé de Valdrakken"] = {
1259441,
},
["Refuser le thé"] = {
1259447,
},
["[DNT] Sense Callum"] = {
1259450,
},
["Caisse de stockage de Valdrakken"] = {
1259451,
},
["Points de vie faibles de la victime"] = {
1259453,
},
["Recherche d’ouverture"] = {
1259457,
},
["Mobilier"] = {
1259458,
},
["Longue caisse de stockage de Valdrakken"] = {
1259461,
},
["[DNT] Imperia Teleport Away"] = {
1259463,
},
["[DNT] Transform: Void Teleport"] = {
1259464,
},
["Poussée accrue"] = {
1259465,
},
["Piège désarmé"] = {
1259467,
},
["Ensemble : observateur céleste"] = {
1259468,
},
["[DNT] Mail Countdown"] = {
1259470,
},
["Piège réarmé"] = {
1259472,
1259706,
},
["Collection : ailes de l’éveil"] = {
1259474,
},
["Prière d’éclat céleste"] = {
1259475,
1259476,
},
["Action rapide"] = {
1259480,
},
["Dé en os de Dragon"] = {
1259481,
},
["Collection : sacoquilles de bébés murlocs"] = {
1259484,
},
["[PH] Summon Attacker Red (Ice)"] = {
1259490,
},
["Acier étincelant"] = {
1259492,
1259493,
},
["Expertise en duel"] = {
1259498,
},
["Escalade de la violence"] = {
1259499,
},
["Charge fracturée"] = {
1259500,
},
["Lancer CTR : CH 1 Q 02 dame Liadrin et Lorthemar (RRN)"] = {
1259501,
},
["Play RTC: CH 1 Q03 The Snakes Retreat (RRN)"] = {
1259505,
},
["Prop Hunt - Get Furniture - [Planter]"] = {
1259507,
1259509,
},
["Prop Hunt - Get Furniture - [BE Table 06]"] = {
1259510,
},
["Prop Hunt - Get Furniture - [BE Table 01]"] = {
1259511,
},
["Prop Hunt - Get Furniture - [Chest]"] = {
1259512,
},
["Prop Hunt - Get Furniture - [Easel]"] = {
1259513,
},
["Prop Hunt - Get Furniture - [Chair]"] = {
1259514,
},
["Prop Hunt - Get Furniture - [Bench]"] = {
1259515,
1259524,
},
["Prop Hunt - Get Furniture - [Chaise]"] = {
1259516,
},
["Prop Hunt - Get Furniture - [Brazier]"] = {
1259517,
},
["Ombre du requiem empyréen"] = {
1259518,
1264325,
1268775,
},
["Prop Hunt - Get Furniture - [Beanbag]"] = {
1259519,
},
["Prop Hunt - Get Furniture - [Book Stack]"] = {
1259520,
},
["Prop Hunt - Get Furniture - [Magic Bauble]"] = {
1259521,
},
["Prop Hunt - Get Furniture - [Storage Bag]"] = {
1259522,
},
["Prop Hunt - Get Furniture - [Stool]"] = {
1259523,
},
["Prop Hunt - Get Furniture - [Harp]"] = {
1259525,
},
["Prop Hunt - Get Furniture - [BLANK]"] = {
1259526,
1259527,
1259528,
1259571,
1259572,
1259573,
1259574,
1259575,
1259576,
1259577,
1259578,
1259579,
1259580,
1259581,
1259582,
1259583,
1259584,
1259585,
1259586,
1259587,
1259588,
1259589,
1259590,
1259592,
1259593,
1259594,
1259595,
1259596,
1259597,
1259598,
1259599,
1259600,
1259601,
1259602,
1259603,
1259604,
1259605,
1259606,
1259607,
1259608,
1259609,
1259610,
},
["Prop Hunt - Get Furniture - BE Grapes"] = {
1259529,
},
["Prop Hunt - Get Furniture - BE Wine Flute]"] = {
1259530,
},
["Prop Hunt - Get Furniture - BE Food Platter"] = {
1259531,
},
["Prop Hunt - Get Furniture - BE Dessert Platter"] = {
1259532,
},
["Prop Hunt - Get Furniture - BE Pitcher"] = {
1259533,
},
["Prop Hunt - Get Furniture - BE Bottle"] = {
1259534,
},
["Prop Hunt - Get Furniture - BE Candelabra"] = {
1259535,
},
["Prop Hunt - Get Furniture - BE Candle"] = {
1259536,
},
["Prop Hunt - Get Furniture - [BE Pillow]"] = {
1259537,
},
["Prop Hunt - Get Furniture - [BE Incense Burner]"] = {
1259538,
},
["Prop Hunt - Get Furniture - [BE Lantern]"] = {
1259539,
},
["Prop Hunt - Get Furniture - [BE Hourglass]"] = {
1259540,
},
["Prop Hunt - Get Furniture - [BE Scroll]"] = {
1259541,
},
["Prop Hunt - Get Furniture - [BE Scroll Stack]"] = {
1259542,
},
["Prop Hunt - Get Furniture - [BE Paint Pot]"] = {
1259543,
},
["Prop Hunt - Get Furniture - [BE Barrel]"] = {
1259544,
},
["Prop Hunt - Get Furniture - [BE Storage Jar]"] = {
1259545,
},
["Prop Hunt - Get Furniture - [BE Storage Jar 2]"] = {
1259546,
},
["Prop Hunt - Get Furniture - [BE Sack]"] = {
1259547,
},
["Prop Hunt - Get Furniture - [BE Sundial]"] = {
1259548,
},
["Prop Hunt - Get Furniture - [BE Book Row]"] = {
1259549,
},
["Prop Hunt - Get Furniture - [NB Bottle]"] = {
1259551,
},
["Prop Hunt - Get Furniture - [NB Basket]"] = {
1259552,
},
["Prop Hunt - Get Furniture - [NB Basket 2]"] = {
1259553,
},
["Prop Hunt - Get Furniture - [NB Spellbook 2]"] = {
1259554,
},
["Prop Hunt - Get Furniture - [NB Book Pile]"] = {
1259555,
},
["Prop Hunt - Get Furniture - [NB Candy Jar]"] = {
1259556,
},
["Prop Hunt - Get Furniture - [NB Centerpiece]"] = {
1259557,
},
["Prop Hunt - Get Furniture - [NB Fence Post]"] = {
1259558,
},
["Prop Hunt - Get Furniture - [NB Floor Pillow]"] = {
1259559,
},
["Prop Hunt - Get Furniture - [NB Pastry]"] = {
1259560,
},
["Prop Hunt - Get Furniture - [NB Fruit Basket]"] = {
1259561,
},
["Prop Hunt - Get Furniture - [NB Harp]"] = {
1259562,
},
["Prop Hunt - Get Furniture - [NB Jewelry Box]"] = {
1259563,
},
["Prop Hunt - Get Furniture - [NB Lantern]"] = {
1259564,
},
["Prop Hunt - Get Furniture - [NB Platter]"] = {
1259565,
},
["Prop Hunt - Get Furniture - [NB Scrollbag]"] = {
1259566,
},
["Prop Hunt - Get Furniture - [NB Wine Cask]"] = {
1259567,
},
["Cache-cache – obtenir un meuble – [lampe en verre elfe de sang]"] = {
1259568,
},
["Cache-cache – obtenir un meuble – [marmite elfe de sang]"] = {
1259569,
},
["Cache-cache – obtenir un meuble – [boîte à outils vide]"] = {
1259570,
},
["Poursuite mortelle"] = {
1259612,
1259613,
1259614,
},
["Expansion cosmique"] = {
1259616,
1260022,
1260023,
1260075,
},
["Récupérer des gants de champion bastonneur"] = {
1259617,
},
["Mal cosmique"] = {
1259618,
1260033,
},
["Protection engorgée"] = {
1259620,
},
["Bâtonnet de Métamorphose d’entraînement"] = {
1259625,
},
["[DNT]Bubble of Reclamation"] = {
1259627,
1259628,
1259629,
1261308,
},
["Seigneur du Fléau Tyrannus"] = {
1259634,
},
["Captif évadé"] = {
1259637,
},
["[DNT] Magnetic Object Turn-in Self-Ping"] = {
1259639,
},
["[DNT] Magnetic Object Grant Credit"] = {
1259640,
},
["[DNT] Magnetic Object Deposit Visual"] = {
1259643,
},
["Tempêtes d’âmes"] = {
1259651,
1259661,
1259663,
1259664,
1259665,
},
["Rôti incroyablement royal"] = {
1259654,
},
["Filet thalassien"] = {
1259655,
},
["Frénésie florale"] = {
1259660,
},
["Bain de Sourceroc"] = {
1259673,
},
["Banc boulonné oxydé"] = {
1259675,
},
["Déchirer les âmes"] = {
1259677,
1259682,
1259683,
1259684,
},
["Coffre de stockage à roue dentée"] = {
1259681,
},
["Cheval de bac à sable"] = {
1259687,
},
["Réplique de nacelle de stase de machine d’éveil"] = {
1259690,
},
["Entrée dans la réalité"] = {
1259711,
},
["Bougeoir suspendu de Dornogal"] = {
1259715,
},
["Play RTC: Ch 1 Q08 Zul'jarra Brings Down the Wind (DNT)"] = {
1259717,
},
["Baliste bénie par le soleil"] = {
1259720,
},
["Guirlande lumineuse gobeline chic"] = {
1259724,
},
["En compagnie d’Ani"] = {
1259760,
1259763,
},
["Rejoindre la chute d’eau avec Ani"] = {
1259770,
},
["Réplique de nacelle de foreuse du désert Grondant"] = {
1259778,
},
["Bacs du marché de la Placeforge"] = {
1259784,
},
["Chevaucher le cheval de bac à sable"] = {
1259787,
},
["Déformation de bouclier"] = {
1259788,
},
["Arbre calciné"] = {
1259793,
},
["Bibliothèque de Dornogal"] = {
1259796,
},
["Invocation de traqueur prisonnier"] = {
1259797,
},
["[DNT] Rally the Shadowguard"] = {
1259798,
1259800,
},
["Coffre de stockage de l’hydromellerie"] = {
1259805,
},
["Periodic Attack (DNT)"] = {
1259806,
},
["Préparation de test de l’acte 1"] = {
1259808,
},
["[DNT] Tree - Alive"] = {
1259809,
},
["Totem brisé"] = {
1259810,
},
["Pestilence habile"] = {
1259811,
},
["Frénésie touchée par Aln"] = {
1259814,
1259819,
},
["Éclats d’âme puissants"] = {
1259815,
},
["Table de Landefrey"] = {
1259818,
},
["Terre perturbée"] = {
1259820,
},
["[DNT]Despawn Timer"] = {
1259828,
},
["[DNT] Summon Pinata"] = {
1259835,
},
["[DNT] Pinata Timer"] = {
1259836,
},
["[DNT] Sling-a-ma-jig Aura Maintain"] = {
1259837,
},
["Graines de la destruction"] = {
1259838,
},
["Récupérer un siège orné de gemmes de Lune-d’Argent"] = {
1259841,
},
["Récupérer un banc de Lune-d’Argent"] = {
1259843,
},
["Récupérer un piquet de Lune-d’Argent"] = {
1259844,
},
["Récupérer une couchette sin’dorei"] = {
1259847,
},
["Récupérer une porte d’entrée des rivages de Tranchevent"] = {
1259849,
},
["Simulacre d’argent"] = {
1259851,
},
["[DNT] Challenge 01 Tracking"] = {
1259868,
},
["[DNT] Challenge 02 Tracking"] = {
1259871,
},
["[DNT] Challenge 03 Tracking"] = {
1259873,
},
["[DNT] Challenge 04 Tracking"] = {
1259874,
},
["[DNT] Challenge 05 Tracking"] = {
1259875,
},
["[DNT] Challenge 06 Tracking"] = {
1259877,
},
["[DNT] Challenge 07 Tracking"] = {
1259878,
},
["[DNT] Challenge 08 Tracking"] = {
1259879,
},
["[DNT] Challenge 09 Tracking"] = {
1259880,
},
["[DNT] Challenge 10 Tracking"] = {
1259881,
},
["Tambours rituels"] = {
1259882,
1259887,
1261451,
1262900,
},
["Jus de prune épineuse"] = {
1259899,
1259901,
1259902,
1259926,
},
["[DNT] Teleport to Zuldazar"] = {
1259916,
},
["[DNT] [AUTOGEN] Collect Legion's Fel Brazier - DO NOT USE - new asset in place"] = {
1259919,
},
["[DNT] Teleport to Zim'Torga"] = {
1259920,
},
["[DNT] Teleport to Har'koa"] = {
1259924,
},
["Channel: Cosmic Void Breath [DNT]"] = {
1259927,
1259929,
1259931,
},
["Channel: Cosmic Void [DNT]"] = {
1259930,
},
["Flûte kaldorei"] = {
1259933,
1259934,
},
["Arcanocristal stable"] = {
1259935,
},
["Démarrage du mode Défi"] = {
1259952,
},
["Acrobaties arcaniques"] = {
1259978,
},
["[DNT] Air Control"] = {
1259982,
},
["Trigger Wrathion (DNT)"] = {
1259996,
},
["Chat saluant chanceux"] = {
1259999,
},
["Clôture algarie"] = {
1260005,
},
["Conversation culinaire avec Ani"] = {
1260006,
},
["Concentration sinistre"] = {
1260008,
1260013,
},
["[DNT]Fortune's Waving Cat Expired"] = {
1260009,
},
["Prop Hunt - Player Aura - Player - Detect Hider (Practice)"] = {
1260011,
},
["Rayons ombreux"] = {
1260015,
1260028,
1260029,
1260030,
1260204,
1266016,
1266017,
1266019,
1266021,
},
["Cheer Ani On EAB - [DNT]"] = {
1260016,
},
["Acclamer Ani"] = {
1260017,
},
["Contrecoup de simulacre"] = {
1260018,
1260019,
},
["Poursuite accélérée"] = {
1260021,
},
["Fixer toutes les compétences de métier à 100"] = {
1260024,
},
["[DNT][No Visual]Cancel Aura"] = {
1260025,
},
["[DNT] Personal Phase Aura - Mor'duun Fight"] = {
1260032,
},
["Piquet algari"] = {
1260044,
},
["[DNT] Level 80 Skip"] = {
1260045,
},
["Grondement primordial"] = {
1260046,
1260052,
},
["[DNT] Coiling Suffication - Blocker"] = {
1260047,
},
["[DNT] Stay Awhile Aura"] = {
1260049,
1277522,
1277524,
},
["Polyèdre pentaurique du professeur"] = {
1260050,
},
["[DNT] Phase 1 Skip"] = {
1260051,
},
["Ani Jump [DNT]"] = {
1260056,
},
["Récupérer un bougeoir draconique"] = {
1260067,
},
["Récupérer un four de Valdrakken"] = {
1260068,
},
["Récupérer un bassin de scribe draconique"] = {
1260069,
},
["Récupérer un grimoire des cinq Vols"] = {
1260070,
},
["Récupérer une clôture de Lune-d’Argent"] = {
1260071,
},
["Récupérer une porte d’entrée de Lune-d’Argent"] = {
1260072,
},
["[Ne pas afficher]Jaillissement d’eau"] = {
1260073,
},
["[DNT] Netherstorm Horde Dresser"] = {
1260074,
},
["[DNT] Netherstorm Horde Chest"] = {
1260077,
},
["[DNT] Netherstorm Horde Crate"] = {
1260078,
},
["Floraison protégée par la lumière"] = {
1260084,
},
["[DNT]Tidepiercer's Rush"] = {
1260085,
},
["[DNT] Netherstorm Horde Barrel"] = {
1260087,
},
["Cataclysme de la faille"] = {
1260088,
1260247,
1263843,
},
["[DNT] Caught Creature - Cosmetic Aura"] = {
1260090,
1294678,
},
["Fenêtre ocre octogonale"] = {
1260096,
},
["Ligne de harpon – canalisation"] = {
1260097,
1293632,
1293634,
},
["[DNT] Event Delay Push"] = {
1260098,
1260099,
},
["Candélabre de Gundargaz"] = {
1260172,
},
["Renforcement instable"] = {
1260173,
1305774,
},
["Floraison protégée par la Lumière"] = {
1260195,
},
["[DNT] Drink Potion"] = {
1260211,
1260232,
1265375,
},
["Tapis encadré de Dornogal"] = {
1260215,
},
["Récupérer une caisse de stockage couverte de rouille ouverte"] = {
1260218,
},
["Récupérer des restes de repas à emporter de Terremine"] = {
1260219,
},
["Récupérer une défense sur pied de Tranchevent"] = {
1260220,
},
["Récupérer un lit en pierre de Kharanos"] = {
1260221,
},
["Récupérer un réverbère ombreforge"] = {
1260222,
},
["Protection de Jaina"] = {
1260225,
1260233,
1260242,
},
["[DNT] Air Control - Brake"] = {
1260231,
},
["Polyvalence de belliciste"] = {
1260237,
},
["Récupération de bijou"] = {
1260239,
},
["Récupérer une penderie naine ornée"] = {
1260241,
},
["Idole grenouille cracheuse fétide"] = {
1260244,
1260522,
1260734,
},
["Récupération de force"] = {
1260245,
1260302,
},
["Distinction de belliciste"] = {
1260249,
},
["Jauge de respiration – réduction"] = {
1260252,
1293688,
},
["Jauge de respiration – augmentation"] = {
1260253,
},
["Poudre d’embellissement infaillible d’Eskrokar"] = {
1260254,
},
["Registre ensanglanté sans-couronne"] = {
1260257,
1260258,
},
["Insigne iridescent de capitaine des forestiers"] = {
1260265,
},
["Coup piégé de frappe-argent"] = {
1260266,
},
["Récolte nocturne"] = {
1260271,
},
["Cendres inspirantes"] = {
1260272,
},
["Récupérer un goulash qalashi"] = {
1260274,
},
["Récupérer un encensoir fume-soleil"] = {
1260275,
},
["Récupérer un siège de terrasse de Tranchevent"] = {
1260276,
},
["Récupérer un pendentif troll purifié"] = {
1260280,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_RopeKnot01.m2"] = {
1260281,
},
["Patient zéro"] = {
1260285,
},
["Vivre l’histoire dans la peau d’un individu troll"] = {
1260305,
1261109,
1261150,
1281858,
1281859,
1281860,
},
["Lance-Gnomes"] = {
1260309,
1260487,
1260575,
},
["Envoi de manacite"] = {
1260310,
},
["Envoi de vantacite"] = {
1260311,
},
["Dummy - Consume Reagents [DNT]"] = {
1260314,
1260496,
},
["Trop lourd à botter"] = {
1260315,
},
["Tendre l’élastique"] = {
1260317,
1260318,
1260486,
1260570,
},
["Pouf de Terremine"] = {
1260326,
},
["Tapis à zhévrures"] = {
1260328,
},
["[DNT] Boss Corpse Phase Shift"] = {
1260329,
},
["Plat de fruits de fleurs de Valdrakken"] = {
1260331,
},
["[DNT] Netherstorm Horde Wagon"] = {
1260332,
},
["Côtes de bruffalon"] = {
1260333,
},
["Plat de nouilles menthe caramel"] = {
1260334,
},
["[DNT] Air Control - Forward Nudge"] = {
1260336,
},
["Plat de homard à la mode de Boralus"] = {
1260337,
},
["Recalibrateur atomique désactivé"] = {
1260349,
},
["Méga-bobine Tesla gnome"] = {
1260352,
},
["Rampant du bosquet non corrompu"] = {
1260354,
},
["Écho d’Aln’sharan"] = {
1260356,
},
["[DNT] Cancel sit in bench vehicle"] = {
1260357,
},
["Récupérer un siège en pierre ombreforge"] = {
1260360,
},
["[DNT] [AUTOGEN] Collect Kharanos Stone Bed - DO NOT USE - new asset present"] = {
1260361,
},
["Récupérer un brasero de signal de Trêve-Ailée"] = {
1260363,
},
["Récupérer une lampe suspendue de Valdrakken"] = {
1260364,
},
["Récupérer un réverbère de Valdrakken"] = {
1260365,
},
["Récupérer un chaudron suspendu de Valdrakken"] = {
1260366,
},
["Souffle d’air"] = {
1260398,
},
["Poumons pleins"] = {
1260411,
},
["Soleil artificiel miniature de Mécagone"] = {
1260425,
},
["Faire surface !"] = {
1260426,
},
["Entaille dimensionnelle"] = {
1260427,
1260448,
1260482,
1260506,
1260513,
1260838,
1260839,
},
["[DNT] Ritual Teleport - Interact"] = {
1260428,
},
["Exaction divine"] = {
1260429,
},
["[DNT] Ritual Teleport - Apply Root + Stun"] = {
1260430,
},
["[DNT] Ritual Teleport - Teleport"] = {
1260431,
1260471,
},
["[DNT] Ritual Teleport - Maintain Summon"] = {
1260434,
},
["[DNT] Ritual Teleport - Ride Vehicle, Reverse Cast"] = {
1260435,
},
["[DNT] Ritual Teleport - Ride Vehicle, Aura"] = {
1260436,
},
["[DNT] Ritual Teleport - Summon"] = {
1260442,
},
["[DNT] Ritual Teleport - Cancel All + Teleport"] = {
1260447,
},
["[DNT]Water Higher"] = {
1260457,
},
["Tapis de Dazar’alor rouge"] = {
1260458,
},
["Vision du Néant"] = {
1260459,
},
["[DNT] Ritual Teleport - Maintain Vis on Passenger"] = {
1260466,
},
["[DNT] Ritual Teleport - Shortsighted Darkness"] = {
1260467,
},
["[DNT] Ritual Teleport - Cancel All"] = {
1260472,
},
["[DNT] Chisel Bunny Cosmetic"] = {
1260473,
},
["[DNT] Ritual Teleport - Take Chisel, AICast"] = {
1260474,
},
["Tapisserie zanchuli"] = {
1260475,
},
["Accepter le cadeau"] = {
1260476,
},
["Retour-o-matic d’Umbric"] = {
1260477,
},
["[DNT] Sling-a-ma-jig Aura Cancel"] = {
1260479,
},
["[DNT] Fling Enemy Visual"] = {
1260481,
1260488,
1260573,
},
["Graine rutaani verdoyante"] = {
1260483,
},
["Chronochance"] = {
1260484,
},
["Tambour rituel zandalari"] = {
1260485,
},
["Squishable Stompable Aura [DNT]"] = {
1260489,
},
["Lampe-crâne embrasée zandalari"] = {
1260492,
},
["[DNT] Callum Conditional Name"] = {
1260493,
},
["Purple Smoke Bubbly [DNT]"] = {
1260499,
},
["Flag Tracking Quest and Push Loot [DNT]"] = {
1260500,
},
["Petit masque de Bwonsamdi, le Loa des tombes"] = {
1260501,
},
["Piquet de Zuldazar"] = {
1260508,
},
["Sourcesprit"] = {
1260511,
1260565,
1260670,
1260677,
1260680,
},
["[DNT] Teleport to Durnholde"] = {
1260521,
},
["[DNT]Wind Orb Controller"] = {
1260563,
},
["Clôture de Zuldazar"] = {
1260564,
},
["Frappe maléficiante"] = {
1260567,
1260744,
},
["Cycles d’énergie"] = {
1260568,
},
["Vent siphonnant"] = {
1260569,
1260572,
1260594,
},
["Table zandalari dorée"] = {
1260577,
},
["Vigueur nécromantique"] = {
1260579,
1260746,
},
["[DNT] Talking Head: Scenario C1 S4"] = {
1260580,
},
["[DNT]Show Energy"] = {
1260582,
},
["Tonneau de Boralus"] = {
1260583,
},
["Annulation d’Afflux volatil"] = {
1260587,
},
["Griffure de chat"] = {
1260589,
},
["Plume rayonnante"] = {
1260592,
1260615,
1265806,
},
["Caisse de transport des Portvaillant"] = {
1260593,
},
["[DNT] Teleport to Seeker Waiting Room"] = {
1260595,
},
["Étagère de livres de Boralus"] = {
1260596,
},
["Fracas spirituel"] = {
1260597,
},
["Livraison neigeuse !"] = {
1260598,
},
["[DNT] Teleport to Tower Entrance"] = {
1260600,
},
["[DNT] Leona Returns"] = {
1260613,
},
["Salve de feu-sorcier"] = {
1260616,
},
["Report sublimé"] = {
1260619,
},
["[DNT] Teleport to Hider Start"] = {
1260621,
},
["Déverrouillage de la console…"] = {
1260622,
},
["[DNT] Set Worldstate value"] = {
1260623,
},
["Écaille-d’effroi de tristegerbe"] = {
1260627,
1260633,
1263141,
1263332,
},
["Lames d’âme"] = {
1260628,
},
["[DNT]Wind Gauntlet Off Visual Spell"] = {
1260629,
},
["Empressement vilebranche"] = {
1260631,
},
["Élan totémique"] = {
1260644,
},
["Aura de poussée - botté de Gnome"] = {
1260646,
},
["Gnome Punter Knockback Aura 01"] = {
1260649,
},
["Récupérer une forge de Hurlevent"] = {
1260651,
},
["Récupérer des archives de la Tirisgarde invoquées"] = {
1260652,
},
["Récupérer une tente illidari"] = {
1260653,
},
["Récupérer une réplique du marteau de Khaz’goroth"] = {
1260654,
},
["Récupérer une grande bougie de la Légion"] = {
1260655,
},
["Récupérer une petite bougie de la Légion"] = {
1260656,
},
["Récupérer une réplique de la chronique des âges"] = {
1260657,
},
["[DNT] Teleport to MyPoint"] = {
1260658,
},
["Récupérer une fontaine sculptée de l’arcan’dor"] = {
1260659,
},
["Récupérer une fontaine de la Nocteflèche"] = {
1260660,
},
["Récupérer une fontaine de jardin de magistrice"] = {
1260661,
},
["[DNT] Gnome Punter Knockback Aura 02 - Knockback"] = {
1260662,
},
["Récupérer un mannequin d’entraînement de Lune-d’Argent"] = {
1260663,
},
["Récupérer une amulette trolle purifiée"] = {
1260664,
},
["[DNT] Holiday Pole Visual"] = {
1260665,
},
["Élémentaliste"] = {
1260667,
},
["Façonner une boule de neige parfaite"] = {
1260672,
},
["Pyrocosme"] = {
1260673,
},
["Xal’atath"] = {
1260687,
},
["Broyeur de Brennadam"] = {
1260691,
},
["Fourneau chantorage"] = {
1260692,
},
["Clôture de Suramar"] = {
1260693,
},
["[DNT] Ritual Circle Drawing - 01"] = {
1260694,
},
["Piquet de Suramar"] = {
1260695,
},
["[DNT] Ritual Circle Drawing 01"] = {
1260696,
},
["[DNT] Portal Bunny Cosmetic"] = {
1260697,
},
["Marmite de soupe taurène"] = {
1260698,
},
["Franchissement"] = {
1260699,
},
["Cellule de confinement de Suramar"] = {
1260700,
},
["Esprit ren’dorei"] = {
1260702,
},
["(DNT) Summon Valeera For 10 Seconds"] = {
1260703,
},
["Coffre de stockage tauren"] = {
1260704,
},
["[DNT] Shadow Chisel"] = {
1260706,
},
["[DNT] Q02ab Accepted"] = {
1260708,
},
["Piqûre vilebranche"] = {
1260709,
1261658,
},
["Table de Suramar carrée couverte"] = {
1260711,
},
["Courroux de l’oubli"] = {
1260712,
1260714,
1260716,
1260718,
1281728,
1281734,
1281735,
},
["[DNT] DEV - 12.0 Z2 Campaign NOT Complete"] = {
1260717,
},
["Table de joaillerie sacrenuit"] = {
1260719,
},
["Arpente-racine : Teldrassil"] = {
1260722,
},
["Caisse de stockage de Suramar"] = {
1260730,
},
["Penderie de Suramar"] = {
1260737,
},
["[DNT] Jump Charge, Shadow"] = {
1260739,
},
["[DNT] Jump Charge, Orin"] = {
1260740,
},
["Récupérer un cube horadrique de Sanctuaire"] = {
1260747,
},
["Fléchette fétide"] = {
1260748,
},
["[DNT] Teleport to Deepholme"] = {
1260749,
},
["Mauvais rêves"] = {
1260751,
},
["Enfant haranir"] = {
1260756,
},
["Fenêtre de Suramar ombragée"] = {
1260757,
},
["Enfant haranir – Annuler aura"] = {
1260759,
},
["Arc de compétition thalassienne"] = {
1260760,
},
["Clôture taurène en cuir"] = {
1260762,
},
["Édit de garde"] = {
1260763,
1260826,
1260832,
},
["[DNT] Scene Blocker"] = {
1260764,
},
["Piquet tauren"] = {
1260765,
},
["Tracer des runes"] = {
1260767,
},
["[DNT] Void Rift Opens"] = {
1260768,
},
["Tente de plein air shal’dorei"] = {
1260769,
},
["Random Choice - Hard [DNT]"] = {
1260772,
},
["Random Choice - Nightmare [DNT]"] = {
1260773,
},
["Tapis shal’dorei circulaire"] = {
1260774,
},
["Slingshot - Generic"] = {
1260775,
},
["Dentelure de traque"] = {
1260776,
},
["[DNT] Cosmetic - Fake Combat"] = {
1260782,
1260791,
1260804,
1260807,
1260817,
},
["Babiole de régisseur"] = {
1260784,
1260809,
1260815,
},
["RPE - Return (DNT)"] = {
1260794,
},
["Arpente-racine : Amirdrassil"] = {
1260806,
},
["Regard de la sentinelle"] = {
1260810,
},
["[DNT] Void Swirls and Precast Hand"] = {
1260812,
},
["Extinction de la Lumière"] = {
1260816,
1284699,
},
["[DNT] Remove Item - A Tattered Ball"] = {
1260822,
},
["Piège : sphère du Vide [originale]"] = {
1260825,
},
["[DNT] 12.0 Dungeon - Windrunner Spire - Sound Squisher"] = {
1260834,
1283555,
1284737,
1286560,
1297944,
1311114,
},
["Dissolve [DNT]"] = {
1260836,
1284983,
1285064,
},
["Pluie abyssale"] = {
1260837,
1260843,
1260847,
1260849,
1260865,
},
["[DNT] Quest Turn In"] = {
1260840,
1285907,
},
["[DNT] Cosmetic - Loa Dissolve In"] = {
1260844,
1292363,
},
["[DNT] Cosmetic - Loa Dissolve Out"] = {
1260854,
},
["Teleport Hakkar (DNT)"] = {
1260858,
1262419,
},
["[DNT] Cosmetic - Loa Channeling"] = {
1260863,
},
["Marque de purotin misérable"] = {
1260864,
},
["Canon hivernal extrême"] = {
1260869,
1262048,
},
["Jaillissement du marais"] = {
1260870,
},
["Rafale hivernale !"] = {
1260871,
1260882,
},
["[DNT] Cosmetic - Mor'duun Dies"] = {
1260872,
1260885,
1285192,
},
["Prop Hunt Power Up Visual: Speed"] = {
1260873,
},
["Catalyseur primordial"] = {
1260874,
1260880,
},
["Récupérer un réverbère fumant"] = {
1260891,
},
["Récupérer une caisse ficelée gilnéenne"] = {
1260897,
},
["Récupérer une petite table gilnéenne"] = {
1260901,
},
["Récupérer une réplique du grimoire des reliques interdites"] = {
1260903,
},
["Récupérer un rouleau de joaillerie taurène"] = {
1260911,
},
["Collect [DNT] Tauren Soup Pot - do not use - new asset"] = {
1260912,
},
["Récupérer un chandelier de guerre zandalari"] = {
1260915,
},
["[DNT] Teleport to Echo Isles"] = {
1260921,
},
["Récupérer une tapisserie pentagonale de Valdrakken"] = {
1260926,
},
["Récupérer un râtelier à outils d’artisanat amani"] = {
1260927,
},
["Récupérer un chaudron bouillecœur hash’ey"] = {
1260928,
},
["Récupérer un tournebroche de chasseur à la lance amani"] = {
1260929,
},
["Récupérer un chaudron amani vide"] = {
1260930,
},
["Récupérer l’idole taillée de Nalorakk, Loa de la guerre"] = {
1260931,
},
["Récupérer une bannière de la tribu amani"] = {
1260932,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Incense01.m2"] = {
1260933,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Structure_SmallTent01.m2"] = {
1260934,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Structure_Awning02.m2"] = {
1260935,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Structure_SmallTent02.m2"] = {
1260936,
},
["Niveau ??"] = {
1260977,
},
["Récupérer l’idole taillée de Jan’alai, Loa du feu"] = {
1260978,
},
["Récupérer un chaudron amani bouillonnant"] = {
1260979,
},
["Summon Add 04"] = {
1260982,
1260983,
},
["Tonneau de vin"] = {
1260985,
},
["[DNT] Name and Ranged Weapon Override: Ferocious Pitfighter"] = {
1260986,
},
["Forge de Mur-de-Givre"] = {
1260987,
},
["Râtelier d’armes rochenoires"] = {
1260988,
},
["[DNT] Infused"] = {
1260989,
},
["Brasero de signal ancestral"] = {
1260990,
},
["Guirlande lumineuse en draenéthyste"] = {
1261008,
},
["Amélioration de Kaiju"] = {
1261009,
},
["Amélioration de Salhadaar"] = {
1261010,
},
["Éventail d’épines"] = {
1261011,
1261013,
1261015,
},
["Changement de phase nul"] = {
1261012,
1295074,
},
["Arpente-racine : Shaladrassil"] = {
1261018,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 15: Interact, Untripped (Hufton)"] = {
1261020,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 15: Interact, Tripped (Hufton)"] = {
1261021,
},
["Arpente-racine : Nordrassil"] = {
1261022,
},
["Bash Tree (DNT)"] = {
1261024,
},
["Télescope d’astronome draeneï"] = {
1261025,
},
["Table d’architecte de Mur-de-Givre"] = {
1261027,
},
["Brasero élevé de Mur-de-Givre"] = {
1261032,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 14: Interact, Untripped (Hufton)"] = {
1261033,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 14: Interact, Tripped (Hufton)"] = {
1261034,
},
["[DNT] Mod Scale + Base"] = {
1261035,
},
["Puissance écœurante"] = {
1261036,
1261038,
},
["[DNT] Remove Item - A Lost Hunting Knife"] = {
1261037,
},
["Curiosité fourvoyée"] = {
1261039,
},
["Chasseur/Chasseuse haranir"] = {
1261041,
},
["Chasseur haranir – Annuler aura"] = {
1261042,
},
["Vénération inconditionnelle"] = {
1261043,
1261163,
1261164,
1261172,
1261178,
1261206,
1261207,
1261208,
1261209,
1261210,
1261211,
1261212,
1261213,
1261397,
1261398,
1261399,
1261400,
1261401,
1261402,
1261403,
1261404,
1261405,
1266791,
1266792,
1266793,
1266794,
},
["Caisse de transport en bois"] = {
1261045,
},
["Un simple échauffement"] = {
1261048,
},
["Frappes larges"] = {
1261049,
},
["Élan puissant"] = {
1261050,
},
["[DNT] Ramparts are Vulnerable Scene"] = {
1261055,
1284939,
},
["Combo écrasant"] = {
1261056,
1261189,
},
["Attendrissage"] = {
1261061,
1261220,
},
["Tonneau ficelé orc"] = {
1261066,
},
["Bassin draenique"] = {
1261071,
},
["Mini Loa"] = {
1261072,
1276972,
},
["Codex d’alchimie sans-couronne"] = {
1261073,
1261074,
},
["Bougeoir en draenéthyste"] = {
1261075,
},
["Règles de subterfuge sans-couronne"] = {
1261076,
1261077,
},
["Etheric Victory [DNT]"] = {
1261078,
},
["Fragments imprégnés"] = {
1261080,
},
["Lits superposés rochenoires"] = {
1261081,
},
["Concentration renforcée"] = {
1261082,
},
["Récupérer une bannière des Exilés en bronze"] = {
1261084,
},
["Récupérer une enclume de forge draeneï"] = {
1261085,
},
["Récupérer une holo-estrade draeneï"] = {
1261086,
},
["Récupérer un holo-chemin draeneï"] = {
1261087,
},
["Récupérer une forge en cristal draeneï"] = {
1261088,
},
["Récupérer une enclume runique de Dalaran"] = {
1261089,
},
["Récupérer une potion noire à bouchon"] = {
1261090,
},
["Récupérer une fourche gilnéenne"] = {
1261091,
},
["Récupérer une cornue d’alchimiste pandarène"] = {
1261092,
},
["Récupérer un chaudron orc gangresang"] = {
1261093,
},
["Récupérer un bassin de clairvoyance étoilé"] = {
1261094,
},
["Ancien haranir"] = {
1261095,
},
["Récupérer une lampe bouteille de Boralus"] = {
1261096,
},
["Récupérer une cargaison de bouteilles zandalari"] = {
1261097,
},
["Récupérer un bassin de méditation d’aspirant"] = {
1261098,
},
["Récupérer un calice venthyr orné de joyaux"] = {
1261099,
},
["Récupérer un gland d’anima protégé par le voile"] = {
1261100,
},
["Récupérer des bougies en malsuif"] = {
1261101,
},
["Récupérer une bouteille d’élixir de dragon"] = {
1261102,
},
["Récupérer une tapisserie des cinq Vols"] = {
1261103,
},
["Familier harmonisé"] = {
1261106,
},
["Ancien haranir – Annuler aura"] = {
1261121,
},
["Lit de camp orc"] = {
1261122,
},
["Calamités en cascade"] = {
1261124,
1261125,
},
["Grippe-âme"] = {
1261147,
1261181,
},
["[DNT] Remove Item - A Rolled-Up Pillow"] = {
1261152,
},
["Raie-tempête renforcée"] = {
1261155,
},
["[DNT] Gift of the Cycle - Treasure Tracking"] = {
1261157,
},
["Grande téléportation"] = {
1261162,
},
["[DNT] Challenge 02 Visual"] = {
1261170,
},
["Pattes collantes"] = {
1261183,
1261184,
},
["[DNT] Cancel Scenes"] = {
1261187,
},
["Bâton-boum"] = {
1261193,
1261215,
1318149,
},
["Récupérer une console stellaire de l’Aldor"] = {
1261194,
},
["Récupérer une marque de l’œil des mages"] = {
1261195,
},
["Récupérer un réservoir de feu du Crépuscule"] = {
1261196,
},
["Récupérer une lampe de table pandarène"] = {
1261197,
},
["Récupérer un brasero mogu intense"] = {
1261198,
},
["Récupérer une bouteille d’anima venthyr"] = {
1261199,
},
["Récupérer un puits couvert de Tranchevent"] = {
1261200,
},
["Récupérer un établi d’apothicaire"] = {
1261201,
},
["Récupérer un portail postal de Siffletimbre"] = {
1261204,
},
["Récupérer une cornue d’alchimiste nérubienne"] = {
1261205,
},
["Orbes de minuit – en course"] = {
1261214,
},
["RP Chat Bubble on Dezco [DNT]"] = {
1261225,
},
["RP Chat Bubble on Faol [DNT]"] = {
1261226,
},
["[DNT] Void Dragon Stomp"] = {
1261228,
},
["Cartouches de feu de brousse"] = {
1261229,
},
["Tapis circulaire argusséen"] = {
1261231,
},
["Lit de Karabor"] = {
1261232,
},
["Cornue d’alchimiste pandarène"] = {
1261233,
},
["Foyer pandaren"] = {
1261234,
},
["Brasero de signal pandaren"] = {
1261235,
},
["Marmite de Micolline"] = {
1261236,
},
["Lanternes en papier suspendues"] = {
1261237,
},
["Table pandarène en bois"] = {
1261238,
},
["Table pandarène carrée"] = {
1261239,
},
["Banc de voyage porte-bonheur"] = {
1261240,
},
["Bibliothèque de chroniqueur"] = {
1261241,
},
["Fontaine draconique du temple de Jade"] = {
1261242,
},
["Mur pandaren en pierre"] = {
1261243,
},
["Poteau pandaren en pierre"] = {
1261244,
},
["Tente du pic de la Sérénité"] = {
1261245,
},
["Lit de sage pandaren"] = {
1261248,
},
["Tapis de vagabondage pandaren"] = {
1261250,
},
["Progression du portail"] = {
1261252,
},
["Chaudron gilnéen"] = {
1261255,
},
["Fourche gilnéenne"] = {
1261256,
},
["Solutionneur gilnéen"] = {
1261258,
},
["Table gilnéenne en bois"] = {
1261259,
},
["Sombre liturgie"] = {
1261260,
},
["Pompe à soufflet"] = {
1261261,
},
["[DNT] Sideras Name Replace"] = {
1261263,
},
["Fauteuil à bascule gilnéen"] = {
1261278,
},
["Pelletage"] = {
1261280,
},
["[dnt] Kifaan Uses Tracking Device"] = {
1261285,
},
["Étagère murale gilnéenne"] = {
1261288,
},
["[DNT]Add 1 murloc to bubble"] = {
1261290,
},
["Faucon-dragon embrasé"] = {
1261291,
},
["Faucon-dragon olivine"] = {
1261293,
},
["Faucon-dragon ombreux"] = {
1261296,
},
["[DNT] Shadow Chisel Impact"] = {
1261297,
},
["Faucon-dragon cramoisi"] = {
1261298,
},
["Faucon-dragon cobalt"] = {
1261302,
},
["Bougeoir à fumée"] = {
1261305,
},
["Spores de lien"] = {
1261306,
1261309,
},
["[DNT] Name Override: Mischievous Shadow"] = {
1261311,
},
["Gargivre"] = {
1261312,
},
["Serre-tranchante amani"] = {
1261316,
},
["Tente d’exploration de Surwich"] = {
1261317,
},
["[DNT] Orin Phase Shift"] = {
1261318,
},
["Conférer un mandat de mort sacrée"] = {
1261321,
},
["Faucon-pérégrin de Lune-d’Argent cramoisi"] = {
1261322,
},
["Faucon-pérégrin céruléen"] = {
1261323,
},
["Enclume runique de Dalaran"] = {
1261327,
},
["[DNT]  Teleport - Red Visual"] = {
1261328,
},
["Holo-estrade draeneï"] = {
1261331,
},
["Persécuteur brutobscure"] = {
1261332,
},
["Défenseur de Fulgarion maîtrisé"] = {
1261334,
},
["Orgueil de la Traque"] = {
1261336,
},
["Ire de la Traque"] = {
1261337,
},
["Cauchemar de la Traque"] = {
1261338,
},
["Portail cosmique"] = {
1261339,
},
["Holo-chemin draeneï"] = {
1261340,
},
["Plongeon bourrasque"] = {
1261345,
1261346,
},
["Bannière des Exilés en bronze"] = {
1261347,
},
["Fouisseur amani béni"] = {
1261348,
},
["Gigamanidé"] = {
1261349,
},
["Pango fanécorce"] = {
1261351,
},
["Forbidden Reach Endeavor [DNT]"] = {
1261354,
},
["Ours amani béni"] = {
1261357,
},
["Forge en cristal draeneï"] = {
1261359,
},
["Ours de guerre ancestral"] = {
1261360,
},
["Matriarche ourse de guerre fanécorce"] = {
1261362,
},
["Soulèvement nécromantique"] = {
1261363,
1261366,
1261367,
1261370,
1261371,
},
["[DNT] Challenge 03 Slow"] = {
1261365,
},
["Ours maléficieux amani"] = {
1261369,
},
["Eversong Woods Endeavor [DNT]"] = {
1261380,
},
["Enclume de forge draeneï"] = {
1261383,
},
["Destrier écarlate délaissé"] = {
1261391,
},
["[DNT] xxSummon Square Area"] = {
1261394,
},
["Force macabre"] = {
1261407,
},
["Kun Lai Endeavor [DNT]"] = {
1261410,
},
["Armure d’âmes"] = {
1261414,
},
["[DNT] Challenge 04 Throw Fruit"] = {
1261415,
1261455,
1261456,
1261457,
1261458,
1261654,
1261670,
},
["Mechagon Endeavor [DNT]"] = {
1261417,
},
["[DNT] Cosmetic Aura - Fish Basket"] = {
1261418,
},
["Volée de luméclat"] = {
1261419,
},
["Trophy (DNT)"] = {
1261421,
},
["Faction Override - Alliance to Horde (DNT)"] = {
1261424,
1286351,
},
["Isle of Quel'Danas - Environment Set Default"] = {
1261426,
},
["Isle of Quel'Danas - Environment Set 00"] = {
1261427,
},
["[DNT] Fish Pickup"] = {
1261428,
},
["Wand Sheath [DNT]"] = {
1261430,
},
["Isle of Quel'Danas - Environment Set 01"] = {
1261431,
},
["Isle of Quel'Danas - Environment Set 02"] = {
1261432,
},
["[DNT]  Teleport - Green Visual"] = {
1261433,
},
["Isle of Quel'Danas - Environment Set 03"] = {
1261434,
},
["Isle of Quel'Danas - Environment Set 04"] = {
1261435,
},
["[DNT]  Teleport - Orange Visual"] = {
1261441,
},
["Bon ragoût"] = {
1261445,
},
["[DNT]  Teleport - Purple Visual"] = {
1261447,
},
["Essence raffinée"] = {
1261452,
},
["Récolte de raisin"] = {
1261453,
},
["[DNT] RP Approach - Clone Attack"] = {
1261454,
1261471,
1261472,
},
["Règne du déchu"] = {
1261460,
},
["Zone"] = {
1261461,
1261462,
},
["[DNT] Summon Leona Q02"] = {
1261463,
1261464,
},
["Récupérer une icône en cristal naaru"] = {
1261465,
},
["Récupérer le conte de l’avant-dernier roi-liche"] = {
1261467,
},
["Récupérer un grand brasero d’Élune"] = {
1261468,
},
["Récupérer un cœur obscur de Galakrond drainé"] = {
1261469,
},
["Récupérer un parchemin de la chute de K’aresh"] = {
1261470,
},
["Récupérer un tome de survie"] = {
1261473,
},
["Récupérer une paire de pavés en ardoise"] = {
1261477,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Structure_Awning01.m2"] = {
1261486,
},
["Récupérer un focalisateur d’énergie de Lune-d’Argent"] = {
1261488,
},
["Pantoufles de compétition thalassienne en tissu"] = {
1261490,
},
["Claquettes de compétition thalassienne en cuir"] = {
1261491,
},
["Bottelettes de compétition thalassienne en mailles"] = {
1261492,
},
["Protège-pieds de compétition thalassienne en plaques"] = {
1261493,
},
["Potion noire à bouchon"] = {
1261495,
},
["[DNT] Channeling Ritual"] = {
1261496,
},
["Bougeoir ombreforge"] = {
1261497,
},
["Emblème de Forgefer en acier"] = {
1261499,
},
["Feu de camp de Tirisfal"] = {
1261501,
},
["Lit à vapeur gnome"] = {
1261504,
},
["Récupérer un pavé en ardoise"] = {
1261506,
},
["Récupérer une fenêtre en bois renforcée de fer"] = {
1261507,
},
["Récupérer un chemin pavé en ardoise"] = {
1261508,
},
["Scie sur table sombrefer"] = {
1261509,
},
["Récupérer un trio de pavés en ardoise"] = {
1261510,
},
["Récupérer une pierre de gué de Suramar"] = {
1261511,
},
["Phased (DNT)"] = {
1261512,
},
["Récupérer une torche de guerre zandalari"] = {
1261513,
},
["Récupérer un coin repas du pavillon du Traqueur"] = {
1261514,
},
["Récupérer une réplique de la saga des Valarjar"] = {
1261515,
},
["Récupérer un cadre de conteur tauren"] = {
1261516,
},
["Récupérer le tableau « Portrait de l’artiste en jeune Gobeline »"] = {
1261517,
},
["Récupérer un brasero de guerre zandalari"] = {
1261518,
},
["[DNT] Clean Up Corpses"] = {
1261519,
},
["Justice amani"] = {
1261520,
1261522,
},
["Race Completed [DNT]"] = {
1261521,
},
["Récupérer un cadre de tannerie de Haut-Roc"] = {
1261523,
},
["Récupérer une bannière de Corne-Céleste"] = {
1261524,
},
["Justice de la Lumière"] = {
1261525,
1309762,
1309766,
1309782,
},
["[DNT] Race Completed"] = {
1261526,
},
["Récupérer la tapisserie « Unité des épines »"] = {
1261527,
},
["Récupérer une lampe à lave du Maelström"] = {
1261528,
},
["Récupérer une bouteille en verre de Bois-du-Bûcher"] = {
1261529,
},
["Artillerie vivante"] = {
1261530,
1261532,
1261535,
1261536,
},
["Récupérer un râtelier de pêche de la baie de Baradin"] = {
1261533,
},
["Phase- Never (DNT)"] = {
1261534,
},
["Récupérer une lampe à fumée"] = {
1261537,
},
["Récupérer une lampe à fumée sur pied"] = {
1261538,
},
["Récupérer un tonneau gilnéen fermé"] = {
1261539,
},
["Brise-minerai"] = {
1261540,
1261546,
1261680,
1261966,
1275695,
1277170,
1278276,
},
["Récupérer un bougeoir sin’dorei orné"] = {
1261542,
},
["Récupérer une forge d’artisanat sin’dorei"] = {
1261544,
},
["Récupérer une fontaine en flèche de Lune-d’Argent"] = {
1261545,
},
["Récupérer un chandelier orné de joyaux de Lune-d’Argent"] = {
1261547,
},
["Récupérer un siège solfurie doré"] = {
1261548,
},
["Couvercle de cercueil de Brill"] = {
1261549,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Sack02.m2"] = {
1261550,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Structure_SmallTent03.m2"] = {
1261551,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Sack01.m2"] = {
1261552,
},
["Mort sacrée"] = {
1261555,
},
["Collect [DNT] [AUTOGEN] 12XP_Generic_Furniture_Canvas03.m2"] = {
1261557,
},
["Collect [DNT] [AUTOGEN] 12XP_Generic_Furniture_Canvas02.m2"] = {
1261561,
},
["Lumière de Moira"] = {
1261563,
},
["Éclipses ascendantes"] = {
1261564,
1261565,
1261566,
},
["Cercueil de Brill"] = {
1261572,
},
["[DNT] Teleport - Creature VFX"] = {
1261574,
},
["Aigle pluminfâme maléficié"] = {
1261576,
},
["Convo Start (DNT)"] = {
1261578,
},
["Griffentaille vorace"] = {
1261579,
},
["Griffentaille insatiable"] = {
1261583,
},
["Griffentaille rôdeur"] = {
1261584,
},
["Griffentaille frénétique"] = {
1261585,
},
["Bibliothèque de Kharanos"] = {
1261587,
},
["Souffle vivefin"] = {
1261589,
},
["Lézard mordeur vicieux"] = {
1261629,
1261648,
},
["Table de Forgefer en bois"] = {
1261644,
},
["[DNT] Bubble Cosmetic"] = {
1261649,
},
["Privation d’ombre"] = {
1261655,
},
["Chandelier de Forgefer"] = {
1261659,
},
["File d’attente du site du rituel : Repos de l’orateur"] = {
1261662,
},
["Invocation de serpent des vents"] = {
1261666,
},
["Réverbère rochenoire"] = {
1261667,
},
["Lycodrac de bronze"] = {
1261668,
},
["Quitter le site du rituel"] = {
1261669,
1265465,
1265782,
1272259,
1290794,
},
["Aquilon de bronze"] = {
1261671,
},
["Tapis de Loch Modan en peau d’ours"] = {
1261672,
},
["12.0 Delves - Hex Trolls - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
1261675,
},
["Mini houiller"] = {
1261676,
},
["Mouche nécrophage de bronze"] = {
1261677,
},
["[DNT] Lasher Spawn Buff Lockout"] = {
1261678,
},
["Tombaile de bronze"] = {
1261681,
},
["Tithe"] = {
1261682,
1333146,
1333161,
1333164,
1333172,
},
["[DNT] Infinite Knowledge"] = {
1261683,
1270148,
},
["[DNT] Interact - Witherbark Boat"] = {
1261685,
},
["[DNT] Teleport Sickness Error Message"] = {
1261686,
},
["Mini cendreuse"] = {
1261687,
},
["Tapis de la cime des Anciens"] = {
1261688,
},
["Débordement de vase"] = {
1261690,
1261705,
1261706,
1261708,
},
["En bateau"] = {
1261691,
1261791,
1261792,
},
["Désenrouler"] = {
1261693,
},
["[DNT] Maintain Summon Rope Drop"] = {
1261694,
},
["Bannière du quartier des Nains"] = {
1261695,
},
["[DNT] Boat Vheicle - Spawn Visual"] = {
1261709,
},
["[DNT] Arcane Rope"] = {
1261711,
},
["[DNT] Tossing"] = {
1261712,
},
["[DNT] Summon Rope Drop"] = {
1261716,
},
["[DNT] Boat Vehicle - Movement"] = {
1261717,
1261786,
},
["Renom auprès de la cour de Lune-d’Argent"] = {
1261718,
},
["Ajouter à l’enclume"] = {
1261721,
1266380,
1266399,
1266412,
},
["Ping de Léona – Dévhorreur vaincu"] = {
1261722,
},
["[DNT] Take Shortcut pt 1"] = {
1261725,
},
["[DNT] Take Shortcut pt 2"] = {
1261728,
},
["Ensemble : conquête ardente"] = {
1261729,
},
["[DNT] Ring Area Trigger"] = {
1261730,
},
["Os"] = {
1261760,
},
["[DNT] Take Shortcut pt 3"] = {
1261761,
},
["Récupérer la publicité « Ce machin dont vous avez toujours rêvé »"] = {
1261767,
},
["Récupérer un ensemble de pierres de gué de Suramar"] = {
1261768,
},
["Rafale de bulles"] = {
1261771,
},
["Vase de saronite"] = {
1261777,
1261799,
},
["Nécro-téléportation"] = {
1261779,
1261783,
1261788,
1261790,
1280089,
1280124,
1280128,
1299579,
1299590,
1299591,
},
["<DNT> - Obelisk Destroyed Visual"] = {
1261789,
},
["Chaînes de Har’koa"] = {
1261793,
1261794,
1261795,
},
["Pointe de lame en porcelaine"] = {
1261796,
1261803,
1261807,
1261822,
1261823,
1261824,
1261826,
1261827,
1261828,
},
["Commencer Zul’Aman"] = {
1261798,
},
["[DNT] Event Boundary - Cancel All"] = {
1261801,
1284942,
},
["Avantage de taille"] = {
1261802,
},
["Near Delve [DNT]"] = {
1261805,
},
["Froid de siphonnage"] = {
1261806,
1261808,
},
["[DNT] Void Orb - Ground Effect - Spawning  (JTL)"] = {
1261814,
},
["Fusil fantôme"] = {
1261815,
1263765,
1263846,
},
["[DNT] Death of Hakkar Convo Trigger - Conversation"] = {
1261819,
},
["[DNT] Death of Hakkar Convo Trigger"] = {
1261820,
},
["Cœur-de-néant fragilisé"] = {
1261831,
},
["Cœur-de-néant corrompu"] = {
1261832,
},
["Dentelure"] = {
1261833,
},
["OnLunkerr Handler (Harpooned!) [DNT]"] = {
1261835,
},
["Cœur-de-néant fanatique"] = {
1261837,
},
["Cœur-de-néant affamé"] = {
1261838,
},
["Fleur-de-faille"] = {
1261839,
},
["Commencer Harandar"] = {
1261841,
},
["Commencer la tempête du Vide"] = {
1261842,
},
["Cryo-piétinement"] = {
1261847,
},
["Récupérer un petit moulin à vent gilnéen"] = {
1261850,
},
["Récupérer un tonneau elfe élégant ouvert"] = {
1261852,
},
["Récupérer une table incurvée élégante"] = {
1261853,
},
["[DNT] End Convo Trigger - Conversation"] = {
1261855,
},
["[DNT] Q05 End Convo Trigger"] = {
1261856,
},
["Récupérer un épouvantotem de la tribu Tombeneige"] = {
1261857,
},
["Récupérer une potion verte gilnéenne"] = {
1261858,
},
["Récupérer une boîte aux lettres gilnéenne"] = {
1261859,
},
["Récupérer une carte gilnéenne"] = {
1261860,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_Cauldron01.m2"] = {
1261861,
},
["Conjure Refreshment - COSMETIC ONLY [DNT]"] = {
1261862,
},
["Œil de faucon des Pérégrins"] = {
1261866,
1262336,
1262337,
1262338,
1262339,
1262341,
1262344,
},
["Trois de rang"] = {
1261869,
},
["Cornue d’alchimiste nérubienne"] = {
1261878,
},
["Activer les défenses"] = {
1261879,
1261880,
1261881,
},
["Bouteille d’élixir de dragon"] = {
1261882,
},
["Stabiliser la singularité"] = {
1261883,
1262599,
},
["[DNT] Stabilize Singularity"] = {
1261884,
1261886,
1261887,
1262608,
},
["Vase verdoyant de Valdrakken"] = {
1261885,
},
["12.0 Delves - TwilightsBlade02 - V03 - Entangler Summon: Spawn Spell (Hufton)"] = {
1261889,
},
["[DNT] Stabilize Singularity - Cancel All"] = {
1261890,
},
["[DNT] Stabilize Singularity - Cancel All + Teleport"] = {
1261891,
},
["Chaudron suspendu de Valdrakken"] = {
1261892,
},
["Œil de lynx de contrebande"] = {
1261893,
1262294,
1262295,
1262297,
1262298,
1262299,
1262300,
},
["Calibres-vifs empoisonnés"] = {
1261895,
1262056,
1262057,
1262108,
1262109,
1262110,
1262111,
},
["Brasero de signal de Trêve-Ailée"] = {
1261896,
},
["[DNT] Maella Attack"] = {
1261897,
},
["Armes hantées"] = {
1261898,
1261917,
1261928,
1261956,
1261957,
1261959,
1261963,
1278258,
},
["Assistance des artéfacts"] = {
1261900,
},
["Poches de tempête du Vide"] = {
1261902,
},
["[DNT] Flight Ring Visual Only"] = {
1261904,
1264112,
},
["Lame du Vide dévorante"] = {
1261906,
1261908,
1261932,
1261934,
1262004,
1262007,
1262168,
1262169,
1262198,
1262395,
},
["Brume électrifiée"] = {
1261909,
},
["Commencer à mélanger les ingrédients"] = {
1261910,
},
["[DNT] Ethereal Gate Attachment (inactive)"] = {
1261912,
},
["Gros-calibres lestés"] = {
1261913,
1262120,
1262121,
1262123,
1262140,
1262141,
1262142,
1262146,
1262147,
},
["Cryo-éclats"] = {
1261915,
1261916,
1261921,
},
["Grimoire des cinq Vols"] = {
1261919,
},
["Entrer dans l’espace détaché"] = {
1261920,
},
["[DNT] Stabilizing Singularity"] = {
1261922,
1261925,
1262601,
},
["Kaiju Egg Visual"] = {
1261924,
},
["[DNT] Ethereal Gate Attachment (active)"] = {
1261926,
},
["[DNT] Player Clone Mod Phase"] = {
1261927,
},
["Bassin de scribe draconique"] = {
1261933,
},
["Œuf de kaiju"] = {
1261935,
},
["Tapisserie des cinq Vols"] = {
1261940,
},
["[DNT] Kill Credit - Item Proxy"] = {
1261942,
},
["Redistribution de l’alimentation"] = {
1261944,
},
["B0P, commissaire des boums"] = {
1261945,
1261968,
1262512,
},
["Éclair d’appel"] = {
1261948,
1262702,
},
["Récupérer un cerf-volant flèche de Corne-Céleste"] = {
1261949,
},
["Récupérer un cerf-volant flèche suspendu"] = {
1261950,
},
["Récupérer un cerf-volant aigle de Corne-Céleste"] = {
1261951,
},
["Récupérer une bannière du clan Totem-de-Sang"] = {
1261952,
},
["Récupérer un tapis du camp Narache"] = {
1261953,
},
["Gland d’anima protégé par le voile"] = {
1261958,
},
["[DNT] Teleport Reset Treasure"] = {
1261960,
},
["Souffle de vitesse"] = {
1261961,
},
["[DNT] Speed Buff Cosmetic"] = {
1261962,
},
["[DNT] Cosmetic Anguish Beam"] = {
1261965,
},
["[DNT] Ping Vehicle - Stun"] = {
1261967,
},
["12.0 Delves - Hex Trolls - NPCs Interact - Ad on Aura - Attack and Knockdown (Hufton)"] = {
1261969,
},
["Faille écrasante"] = {
1261970,
1261973,
1261986,
1261987,
},
["M0LL1, anomalie atomique"] = {
1261971,
},
["Bougies en malsuif"] = {
1261972,
},
["Abattage poissonneux"] = {
1261974,
},
["[DNT] Phase Dive Bunny Area Trigger"] = {
1261975,
},
["[DNT] WQ 12 - Completion"] = {
1261977,
},
["[DNT] Snowroller Table Visual"] = {
1261978,
},
["Pierre de foyer de lumappel"] = {
1261979,
},
["Calice venthyr orné de joyaux"] = {
1261980,
},
["Bassin de méditation d’aspirant"] = {
1261982,
},
["Ombre de Nathreza"] = {
1261984,
1261990,
1261992,
1262710,
},
["[DNT][No visual]Bubble pull bubble"] = {
1261989,
},
["Ajouter un pétale de sang"] = {
1261991,
},
["Bouteille d’anima venthyr"] = {
1261998,
},
["[DNT] Teleport to Nagrand"] = {
1261999,
},
["[DNT] Phase Wading on Remove"] = {
1262000,
},
["[dnt] Arcane Channeling / Precast"] = {
1262003,
},
["Lampe bouteille de Boralus"] = {
1262005,
},
["[DNT]Bubble pull bubble"] = {
1262006,
},
["[DNT] Fear - Periodic"] = {
1262009,
},
["Chaudron orc gangresang"] = {
1262011,
},
["[DNT] Cheerbringer Table Visual"] = {
1262012,
},
["Du combustible pour le feu"] = {
1262017,
1262035,
1262040,
1262159,
},
["Cell Chosen 001"] = {
1262018,
},
["Frappes colossales"] = {
1262020,
1262053,
1262059,
1262195,
1262197,
1262199,
},
["[DNT] Anguish Nova"] = {
1262021,
},
["Surcharge glaciale"] = {
1262022,
1262029,
1262043,
1262098,
1275679,
1275687,
1275801,
1275809,
1275816,
1283835,
},
["[DNT] Ping End Leona"] = {
1262027,
},
["Courroux de Nathreza"] = {
1262028,
1278047,
},
["[DNT] Knock Backwards (movement force)"] = {
1262030,
},
["Toast [DNT]"] = {
1262032,
},
["(DNT) Send Event"] = {
1262037,
1263666,
},
["Livraison explosive !"] = {
1262038,
},
["[DNT] Blaster Power Up"] = {
1262047,
},
["[DNT][No visual]Murloc cancel all aura"] = {
1262052,
},
["Dans l’ombre de l’éclipse"] = {
1262055,
},
["Generic Run around and despawn Spell[DNT]"] = {
1262058,
},
["[DNT] Blaster Table Visual"] = {
1262061,
},
["Channel: Arcane Lightning to Target [DNT]"] = {
1262065,
},
["Ke’tan"] = {
1262066,
1262068,
},
["[DNT] Trap Pickup: Smoke"] = {
1262067,
},
["Rupture de flux"] = {
1262074,
1262084,
1262088,
1262089,
1264026,
1264029,
1264037,
1264040,
1264048,
1264134,
},
["Malédiction coalescente"] = {
1262075,
1262351,
},
["Grenade de lien sacré"] = {
1262076,
1262077,
1262078,
1262079,
1262080,
1262081,
1262082,
1262396,
1262397,
1262398,
1262400,
1262401,
1262402,
1292874,
},
["Impact sacré"] = {
1262083,
1289366,
},
["Invocation d’âme désolée"] = {
1262094,
},
["Croissance maudite"] = {
1262096,
},
["[DNT] Trap Pickup: Void"] = {
1262099,
},
["[DNT] Trap Pickup: Sand"] = {
1262100,
},
["[DNT] Trap Pickup: Song Bird"] = {
1262101,
},
["Récupération de piège de cache-cache : fumée et miroirs"] = {
1262102,
},
["Récupération de piège de cache-cache : sphère du Vide"] = {
1262103,
},
["Ajouter des pétales de sang au mélange"] = {
1262104,
},
["Récupération de piège de cache-cache : distorsion sablonneuse"] = {
1262106,
},
["Récupération de piège de cache-cache : chant d’oiseau"] = {
1262107,
},
["Édit perdu dans le temps"] = {
1262112,
1262220,
1262380,
1262381,
1262382,
1262383,
1262385,
1262386,
},
["Bombes de Vide"] = {
1262115,
1262116,
1262118,
},
["Mélanger les ingrédients"] = {
1262117,
1262219,
1262225,
},
["Remplir la pochette de sable"] = {
1262119,
},
["Récupérer une kafatière de Dalaran"] = {
1262122,
},
["Ajouter un foie"] = {
1262127,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging01_Off.m2"] = {
1262131,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging02_Off.m2"] = {
1262132,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_ChaiseLounge01.m2"] = {
1262133,
},
["[DNT] Drop Icy Patch"] = {
1262134,
},
["Récupérer une mosaïque du Crépuscule en écailles"] = {
1262136,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Urn04.m2"] = {
1262137,
},
["Evaluate Conditions [DNT]"] = {
1262138,
},
["Constellation sombre"] = {
1262148,
1266344,
1266353,
1266388,
1266584,
1266586,
1266587,
1271586,
1271777,
1271789,
1271790,
1271794,
1271795,
1276040,
1276041,
1289691,
1289692,
1289693,
1289694,
1289697,
1289698,
1289699,
},
["Cargaison de bouteilles zandalari"] = {
1262151,
},
["Bassin de clairvoyance étoilé"] = {
1262152,
},
["Fontaine sculptée de l’arcan’dor"] = {
1262154,
},
["[DNT] Ping Vehicle - Speed"] = {
1262155,
},
["[DNT] Stun - Spawn Visual"] = {
1262158,
},
["Éveil des défunts"] = {
1262162,
1262165,
1262171,
1262177,
},
["[DNT] Ping Shark - Stun"] = {
1262174,
},
["[DNT] SendEvent: Q02ab Accepted"] = {
1262175,
},
["[DNT] Ping Vehicle - Kill Credit"] = {
1262183,
},
["[DNT] SendEvent: Q03ab Accepted"] = {
1262190,
},
["[dnt] WMO Area Trigger"] = {
1262211,
},
["AttackUnarmed>Dodge [DNT]"] = {
1262213,
},
["[DNT] Mix 2nd Ingredient"] = {
1262221,
},
["[DNT] Mix 3rd  Ingredient"] = {
1262226,
},
["Canalisation de l’énergie du Vide"] = {
1262235,
},
["Invocation ombreuse"] = {
1262236,
1262241,
},
["Fontaine de la Nocteflèche"] = {
1262238,
},
["Poids léger"] = {
1262242,
1262260,
1262634,
},
["S’abandonner à la chasse"] = {
1262251,
1262342,
1266158,
},
["Hurlement décourageant"] = {
1262253,
},
["Piège choisi"] = {
1262254,
},
["Essence du Vide persistante"] = {
1262255,
1262258,
},
["Apparition de sanglant fourmillant"] = {
1262264,
1268729,
1270420,
},
["[DNT] Hold Crystal in Hand"] = {
1262269,
},
["Cadre de tannerie de Haut-Roc"] = {
1262273,
},
["[DNT] Force Demon Creator to Send Event"] = {
1262274,
},
["[DNT] Send Event: Enter Shooting Seat"] = {
1262277,
},
["Flèche du Vide débordante"] = {
1262278,
1262279,
1262282,
1262284,
1262387,
1262388,
1262389,
1262392,
1262393,
1262394,
1315484,
1315485,
1315486,
1315487,
},
["[DNT] Override Name: Hungering Voidwalker"] = {
1262280,
},
["[DNT] Air Control - Double Jump Hover"] = {
1262290,
},
["[DNT] Channeler Cosmetic Spell"] = {
1262292,
},
["Magnitude maximale"] = {
1262301,
},
["Brasero mogu intense"] = {
1262302,
},
["Lampe de table pandarène"] = {
1262306,
},
["Lampe à fumée sur pied"] = {
1262308,
},
["[DNT]Despawn Portal"] = {
1262313,
},
["Réservoir de feu du Crépuscule"] = {
1262318,
},
["Fureur du raptor"] = {
1262323,
},
["Vidage de cave"] = {
1262329,
1262765,
1262768,
1263438,
},
["[DNT] Artificer Cosmetic Spell"] = {
1262330,
1276602,
},
["Bouteille en verre de Bois-du-Bûcher"] = {
1262331,
},
["11.2.5 Remix - Legion - Debug/Internal - Stamina Test - Cheat Add Stamina"] = {
1262333,
},
["Fendoir du Vide"] = {
1262335,
1280928,
},
["Petit moulin à vent gilnéen"] = {
1262340,
},
["[DNT] Air Control Fall Safety"] = {
1262349,
},
["Lampe à fumée"] = {
1262357,
},
["[DNT] Create Cabbage"] = {
1262366,
},
["Tapisserie « Unité des épines »"] = {
1262370,
},
["Highlight Silence (DNT)"] = {
1262371,
},
["Beaux rêves"] = {
1262372,
},
["[DNT] Teleport to TB"] = {
1262374,
},
["[DNT] Teleport to the Maw"] = {
1262379,
1322719,
},
["Déracinement de chou"] = {
1262403,
},
["Infection bizarre"] = {
1262404,
},
["[DNT] Create Carrot"] = {
1262405,
},
["Rêve dénoué"] = {
1262406,
},
["Calibrage fatal"] = {
1262408,
1262409,
},
["[DNT] Summon Dog"] = {
1262413,
},
["Cancel Bot (DNT)"] = {
1262414,
},
["[DNT] Drustvar Quest Start"] = {
1262417,
},
["Étincelle de radiance"] = {
1262418,
1270579,
1283429,
},
["[DNT]  Quest Complete"] = {
1262420,
},
["Récolte de noix de coco"] = {
1262423,
},
["Cell Chosen By Function"] = {
1262426,
},
["Récolte de bananes"] = {
1262430,
},
["Dédain d’Astalor"] = {
1262431,
},
["Farfouillage de bananes"] = {
1262432,
1262433,
1262434,
},
["Goudron de feu de brousse"] = {
1262435,
},
["Récolte d’ananas"] = {
1262440,
},
["Liaison"] = {
1262442,
},
["[DNT] Ping Truffles"] = {
1262443,
},
["Déracinement de laitue"] = {
1262444,
},
["Collect [DNT] [AUTOGEN] ZANGARLAMPPOST01.M2"] = {
1262445,
},
["Collect [DNT] [AUTOGEN] ZANGARMUSHROOM05.M2"] = {
1262446,
},
["Collect [DNT] [AUTOGEN] ZANGARMUSHROOMSHELF01.M2"] = {
1262447,
},
["Collect [DNT] [AUTOGEN] ZANGARMUSHROOMTREE06.M2"] = {
1262448,
},
["Collect [DNT] [AUTOGEN] ZANGARMUSHROOMWATER02.M2"] = {
1262449,
},
["Collect [DNT] [AUTOGEN] ZANGARMUSHROOMWATER03.M2"] = {
1262450,
},
["Collect [DNT] [AUTOGEN] ZANGARTREEBLUE03.M2"] = {
1262451,
},
["Collect [DNT] [AUTOGEN] ZANGARTREEGREEN03.M2"] = {
1262452,
},
["Collect [DNT] [AUTOGEN] ZANGARTREEPURPLE03.M2"] = {
1262453,
},
["Collect [DNT] [AUTOGEN] ZANGARTREEWITHERED01.M2"] = {
1262454,
},
["Collect [DNT] [AUTOGEN] ZANGARTREEWITHERED02.M2"] = {
1262455,
},
["[DNT] Create Lettuce"] = {
1262456,
},
["Collect [DNT] [AUTOGEN] EBONBLADE_BANNER01.M2"] = {
1262457,
},
["Collect [DNT] [AUTOGEN] G_SporeMushroom.m2"] = {
1262458,
},
["Collect [DNT] [AUTOGEN] SPORELIGHT01.M2"] = {
1262459,
},
["Collect [DNT] [AUTOGEN] SPORELIGHTYELLOW01.M2"] = {
1262460,
},
["[DNT] Truffle Mound"] = {
1262461,
},
["Ping Dirt [DNT]"] = {
1262466,
},
["[DNT] Ping Arfus"] = {
1262473,
},
["Collect [DNT] [AUTOGEN] 8DU_Mechagon_ControlConsole01.m2"] = {
1262477,
},
["Collect [DNT] [AUTOGEN] 8DU_Mechagon_MachinePart05.m2"] = {
1262478,
},
["Collect [DNT] [AUTOGEN] 8DU_Mechagon_MachinePart07.m2"] = {
1262479,
},
["Collect [DNT] [AUTOGEN] 8DU_MECHAGON_LANTERN.m2"] = {
1262480,
},
["Collect [DNT] [AUTOGEN] 8DU_Mechagon_LargeMachine01_BLANK.m2"] = {
1262481,
},
["Récupérer un four de recyclage de Gnomeregan"] = {
1262482,
},
["Collect [DNT] [AUTOGEN] 8DU_Mechagon_ChargingStation02.m2"] = {
1262483,
},
["Collect [DNT] [AUTOGEN] 8DU_Mechagon_JunkyardDoor01.m2"] = {
1262484,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging03_Off.m2"] = {
1262495,
},
["Chaînes de subjugation"] = {
1262509,
1262537,
1262541,
1262704,
1277343,
1277345,
},
["Déflagration horrifiante"] = {
1262525,
},
["Amélioration abyssale"] = {
1262526,
1262527,
},
["[DNT]Transform"] = {
1262531,
},
["[DNT]Aura"] = {
1262538,
},
["[DNT]Jump Charge"] = {
1262539,
1262540,
},
["[DNT] Ping Spar Targets - AICast"] = {
1262543,
},
["[DNT] Stable Area Visual"] = {
1262544,
},
["[DNT] Highlight Enemy"] = {
1262545,
},
["[DNT] Highlight Enemy - Player Aura"] = {
1262546,
},
["Porte une spore détonante"] = {
1262560,
},
["Force de la connexion"] = {
1262562,
},
["Don de la lame"] = {
1262565,
},
["Arc de la tempête"] = {
1262569,
1262580,
1262586,
1262600,
1262614,
},
["12.0 Delves - Twilights Blade - NPCs Interact - Ad on Aura: CustomSpell04 + Cower (Hufton)"] = {
1262570,
},
["Ensemble : atours de minuit de sorcellerie"] = {
1262572,
},
["Ensemble : atours azur de sorcellerie"] = {
1262576,
},
["AI Brain - Generic - NPCs Interact - Ad on Aura: Talk and Talk (Hufton)"] = {
1262578,
},
["Marque du seigneur du Fléau"] = {
1262582,
1262596,
},
["Cell Chosen 002"] = {
1262583,
},
["Ensemble : atours sépia de sorcellerie"] = {
1262584,
},
["Ensemble : atours herbeux de sorcellerie"] = {
1262585,
},
["Cancel Highlights (DNT)"] = {
1262587,
},
["Attack1H>Dodge [DNT]"] = {
1262589,
},
["Aura d’entraînement : 1H>Blessure/1H>Esquive (plus rapide)"] = {
1262590,
},
["Ensemble : atours nuageux de sorcellerie"] = {
1262591,
},
["Ensemble : atours profonds de sorcellerie"] = {
1262592,
},
["Invocation cellulaire"] = {
1262597,
1270284,
},
["Excavation de tombe"] = {
1262598,
1263400,
1276644,
1276645,
1276646,
1276647,
},
["À vos marques"] = {
1262603,
},
["Library [DNT]"] = {
1262606,
},
["[DNT] Untethered Visual"] = {
1262609,
},
["Armes de la muraille"] = {
1262610,
},
["L’ombre des Pandashan"] = {
1262612,
},
["Ensemble : atours de camouflage de sorcellerie"] = {
1262613,
},
["Ensemble : atours brique de sorcellerie"] = {
1262615,
},
["Highlight Disrupt  (DNT)"] = {
1262620,
},
["Highlight Wind Shear (DNT)"] = {
1262621,
},
["Highlight Mind Freeze (DNT)"] = {
1262622,
},
["Faisceau de néant"] = {
1262623,
1262651,
1262656,
1262676,
1262688,
1262999,
1263057,
1283856,
},
["Infusion osseuse"] = {
1262625,
1276648,
},
["Terratétron"] = {
1262626,
},
["Éclatement de cocon"] = {
1262627,
},
["Esprit de l’éveil"] = {
1262628,
1263631,
},
["Déversement arcanique"] = {
1262630,
1264042,
},
["[DNT] Untethered Tether Spawn Visual"] = {
1262631,
},
["Champ fragile"] = {
1262632,
1270246,
},
["Ensemble : atours vifs de sorcellerie"] = {
1262639,
},
["Ensemble : atours délavés de sorcellerie"] = {
1262640,
},
["Ensemble : atours carotte de sorcellerie"] = {
1262641,
},
["Ensemble : atours roses de sorcellerie"] = {
1262642,
},
["Ensemble : grande tenue prune de sorcellerie"] = {
1262644,
},
["Tombes peu profondes"] = {
1262646,
1262726,
1263115,
1276640,
},
["Extinction d’âmes"] = {
1262648,
1262652,
1262663,
1262665,
},
["[DNT] Phase Visuals"] = {
1262657,
},
["Bonne vieille morsure"] = {
1262658,
},
["Heurtoir répressif"] = {
1262660,
1262661,
},
["Texte de faille du Vide JdR"] = {
1262666,
},
["Avatar de Yu’lon"] = {
1262667,
},
["[DNT] Check Auras for Kill Credit"] = {
1262671,
1320865,
},
["Sagesse affluente"] = {
1262672,
1262682,
},
["[DNT] Set Housing Return Location"] = {
1262673,
},
["Ensemble : atours de danse-racines hara’ti"] = {
1262677,
},
["Ensemble : tenue de garde-racines hara’ti"] = {
1262685,
},
["Ethereal Prisoners Target Arrow [DNT]"] = {
1262686,
},
["12.0 Delves - Fungarians03 - V01 - Spell Visual: Dizzy (Hufton)"] = {
1262687,
},
["Ensemble : tenue de reconnaissance hara’ti"] = {
1262689,
},
["Highlight Counterspell (DNT)"] = {
1262690,
},
["Highlight Kick (DNT)"] = {
1262691,
},
["Highlight Counter Shot (DNT)"] = {
1262692,
},
["Ensemble : armure de garde hara’ti"] = {
1262693,
},
["Highlight Muzzle (DNT)"] = {
1262696,
},
["Highlight Solar Beam (DNT)"] = {
1262698,
},
["Highlight Skull Bash (DNT)"] = {
1262700,
},
["Salve luméclat"] = {
1262705,
1262709,
1262715,
1262716,
1262718,
},
["Highlight Spear Hand Strike (DNT)"] = {
1262706,
},
["Highlight Quell (DNT)"] = {
1262708,
},
["Highlight Pummel  (DNT)"] = {
1262712,
},
["Totem maudit"] = {
1262721,
},
["Ensemble : grande tenue cramoisie de sorcellerie"] = {
1262725,
},
["[DNT] Domanaar Void Orb Channel"] = {
1262727,
},
["Ensemble : grande tenue violette de sorcellerie"] = {
1262728,
},
["Ensemble : grande tenue aquatique de sorcellerie"] = {
1262729,
},
["Ensemble : grande tenue neigeuse de sorcellerie"] = {
1262730,
},
["Nourrir – Supplantation"] = {
1262731,
},
["Ensemble : grande tenue ensoleillée de sorcellerie"] = {
1262732,
},
["Exploration d’Argus"] = {
1262734,
},
["Écho de la Lumière éruptif"] = {
1262736,
},
["Écho du Vide éruptif"] = {
1262737,
},
["Arathi Highlands Warlock Check (DNT)"] = {
1262741,
},
["Déflagration de givre"] = {
1262742,
1262745,
1262750,
1262772,
1262842,
1263119,
1276191,
1276239,
1276511,
},
["Carnage en cours"] = {
1262743,
1262744,
},
["Complete Warlock Step (DNT)"] = {
1262748,
},
["Template - Trinket - Stat Effect"] = {
1262752,
},
["Ruée des anciens"] = {
1262756,
},
["Fardeau de leurre"] = {
1262759,
1262771,
1263134,
},
["Salve de tonneaux"] = {
1262764,
},
["Hider Burden - Attracting Attention"] = {
1262767,
1263135,
},
["Highlight Rebuke (DNT)"] = {
1262770,
},
["[DNT] Soothing Mist Held Item Test"] = {
1262780,
},
["Marque de l’œil des mages"] = {
1262824,
},
["Portail postal de Siffletimbre"] = {
1262825,
},
["[DNT] Defense Position Base"] = {
1262826,
},
["Console stellaire de l’Aldor"] = {
1262828,
},
["Établi d’apothicaire"] = {
1262829,
},
["[DNT] Steward Tees Up Teleport"] = {
1262831,
},
["Jeune faucon-pérégrin émeraude"] = {
1262832,
},
["[DNT] Teleport Removal Aura - Cover"] = {
1262833,
},
["Flèche d’anneaux dorés"] = {
1262837,
},
["[DNT] Inquisitive Bee - Self Spawn"] = {
1262839,
},
["Drake-sang du gladiateur galactique"] = {
1262840,
},
["[DNT] Teleport Removal Aura - For Realz"] = {
1262841,
},
["Dualité"] = {
1262843,
},
["Givre ardent"] = {
1262844,
},
["Rossée spirituelle"] = {
1262846,
1262848,
1262854,
1262858,
1262903,
1262913,
1262924,
1262927,
1263142,
1263143,
1263144,
1263145,
1263146,
1263147,
1269144,
},
["Pilier d’anneaux du tonnerre azur"] = {
1262850,
},
["AI Brain - Generic - NPCs Interact - Ad on Aura: Sparring (Hufton)"] = {
1262851,
},
["FX - Helpers - VoidSpire - 01 - Pool - Aura - EZ"] = {
1262852,
},
["Encre virulente"] = {
1262855,
},
["Potion de soins puissante"] = {
1262857,
},
["[DNT] Talking Head: Scenario C1 S2"] = {
1262864,
},
["Récupérer un poteau de Nazjatar"] = {
1262867,
},
["Récupérer des anémones spirituelles"] = {
1262868,
},
["Récupérer un plateau de desserts élégant de Lune-d’Argent"] = {
1262869,
},
["Récupérer un plateau de fête des Chants éternels"] = {
1262870,
},
["Récupérer une bibliothèque vide de chroniqueur"] = {
1262871,
},
["Récupérer une baignoire d’Orgrimmar"] = {
1262872,
},
["Essence de charogne"] = {
1262873,
},
["Écrouabouille Mod. 11"] = {
1262886,
},
["Tas de bonbons"] = {
1262890,
},
["Rayon sporagineux"] = {
1262892,
},
["Stand Here Area Trigger Properties Visual [DNT]"] = {
1262893,
},
["Réhabiliter Ronchon"] = {
1262898,
},
["Couteau de travail du cuir de forge-soleil"] = {
1262899,
},
["Réhabiliter F’liks"] = {
1262904,
},
["Couteau à dépecer de forge-soleil"] = {
1262905,
},
["Réhabiliter T’omm"] = {
1262906,
},
["Réhabiliter N’ala"] = {
1262907,
},
["Permanent Feign Death (Lightbloom, Dragonhawk) - COSMETIC AURA ONLY"] = {
1262909,
},
["Ensemble : tenue de parade de croisade corrompue"] = {
1262915,
},
["Permanent Feign Death (Lightbloom, Lynx) - COSMETIC AURA ONLY"] = {
1262917,
},
["[Do not use][DNT][UX ONLY]Bubble of Reclamation"] = {
1262918,
},
["Pioche de forge-soleil"] = {
1262919,
},
["[Do not use][DNT][UX ONLY]Tidepiercer's Rush"] = {
1262921,
},
["[DNT] Domanaar Tower - Shield Effects + Collision"] = {
1262922,
},
["Do, enfant de Fi’lo"] = {
1262925,
},
["<DNT> 12.0.5 Sites - Generic - Corrupted Creature Spawn"] = {
1262931,
},
["Disable Initial Beckon [DNT]"] = {
1262932,
1275546,
},
["Enable Initial Beckon [DNT]"] = {
1262933,
1275545,
},
["[dnt] shadow power no stance"] = {
1262936,
},
["Puissance en charge"] = {
1262940,
},
["Récupérer une bannière mag’har de l’Outreterre"] = {
1262944,
},
["Récupérer un épouvantail leurre arakkoa"] = {
1262945,
},
["Récupérer un totem du roi-serre"] = {
1262946,
},
["Récupérer un piédestal de projecteur holographique draeneï"] = {
1262947,
},
["Récupérer une nacelle cryogénique du donjon de la Tempête"] = {
1262948,
},
["Récupérer un métier à tisser de tisseuse draeneï"] = {
1262949,
},
["Récupérer un transmetteur draeneï"] = {
1262950,
},
["Récupérer un panneau en cristal"] = {
1262951,
},
["Récupérer une table ronde draeneï dorée"] = {
1262952,
},
["Récupérer une bibliothèque de l’Aldor"] = {
1262953,
},
["Récupérer un bougeoir de Shattrath"] = {
1262954,
},
["Récupérer un réverbère de Shattrath"] = {
1262955,
},
["Récupérer un grand drapé des Exilés"] = {
1262956,
},
["Récupérer un banc en argent de Dalaran"] = {
1262957,
},
["Récupérer un poteau de Dalaran"] = {
1262958,
},
["Réapparition de boss"] = {
1262959,
},
["Récupérer un sac postal varleu"] = {
1262960,
},
["Récupérer une bannière dorée de Dalaran"] = {
1262963,
},
["Récupérer une bibliothèque d’érudition de Dalaran"] = {
1262964,
},
["Récupérer un chandelier solaire du Kirin Tor"] = {
1262965,
},
["Récupérer une caisse du Kirin Tor"] = {
1262966,
},
["Récupérer une plaque de rue de Dalaran"] = {
1262968,
},
["Récupérer une table en verre du Kirin Tor"] = {
1262969,
},
["Récupérer un orbe de sang san’layn"] = {
1262970,
},
["Récupérer de la peste en boîte de la Couronne de glace"] = {
1262971,
},
["Récupérer un kit d’alchimiste pandaren"] = {
1262976,
},
["Récupérer un banc de Halaa"] = {
1262977,
},
["Récupérer une foreuse de foudre mogu reconstituée"] = {
1262979,
},
["Loa de la guerre"] = {
1262986,
},
["Récupérer un tonneau en bois flotté"] = {
1262991,
},
["Récupérer une hutte en bois flotté murloc"] = {
1262992,
},
["Récupérer un tas de débris en bois flotté"] = {
1262993,
},
["Récupérer un étendard en coquillages"] = {
1262994,
},
["Récupérer un carillon à vent murloc"] = {
1262995,
},
["Pulsation purulente"] = {
1262997,
1263000,
},
["Rune de feu déchaîné"] = {
1263002,
1279599,
1286970,
},
["Récupérer un présentoir de Dalaran"] = {
1263006,
},
["Récupérer un pylône de détection des échecs défectueux"] = {
1263007,
},
["Récupérer un auto-marteau de Dalaran"] = {
1263008,
},
["Récupérer un assortiment de joaillerie de Suramar"] = {
1263009,
},
["Récupérer un sac en écailles de Naga"] = {
1263010,
},
["Récupérer un prix éternel d’Azshara"] = {
1263011,
},
["Récupérer un brasero d’Azshara"] = {
1263012,
},
["Récupérer un siège d’âme aspirante"] = {
1263013,
},
["Récupérer un réverbère de Sylvarden"] = {
1263014,
},
["Récupérer une caisse maldraxxi"] = {
1263015,
},
["Récupérer un tome de rituels maldraxxi"] = {
1263016,
},
["Récupérer un tonneau d’anima kyrian"] = {
1263017,
},
["Récupérer un sanctuaire des Faë du creux de la Nuitée"] = {
1263018,
},
["Récupérer une table de maléfices des négociants"] = {
1263019,
},
["Récupérer des paniers suspendus de Sylvarden"] = {
1263020,
},
["Récupérer une grande caisse de stockage de Revendreth"] = {
1263021,
},
["Récupérer un tapis de margrave raccommodé en cuir"] = {
1263022,
},
["Récupérer une bibliothèque du cartel Ta"] = {
1263025,
},
["Déplacements rapides"] = {
1263027,
},
["Dummy - Active [DNT]"] = {
1263028,
1263967,
},
["Récupérer une caisse de capture du cartel Xy"] = {
1263029,
},
["Ensemble : tenue de parade de croisade crépusculaire"] = {
1263030,
},
["Récupérer une fontaine titanesque du bastion de Tyr"] = {
1263035,
},
["Récupérer un siège de terrassement kobold"] = {
1263037,
},
["Récupérer un trio de bougies kobolds"] = {
1263038,
},
["Récupérer un chariot kobold"] = {
1263039,
},
["Récupérer un auvent en bois festonné de bougies"] = {
1263040,
},
["Récupérer une étagère à bougies de la maîtresse des cires"] = {
1263042,
},
["Ensemble : tenue de parade de croisade vengeresse"] = {
1263043,
},
["[DNT] Prop: IsFood"] = {
1263069,
},
["[DNT] Event Boundary - Safe"] = {
1263075,
},
["Flagellant déraciné"] = {
1263077,
1263087,
},
["Chagrynx agacé"] = {
1263081,
},
["Activer/désactiver la recherche de bois"] = {
1263084,
},
["Récupérer un totem des Pitons-du-Tonnerre"] = {
1263085,
},
["Récupérer l’idole taillée d’Halazzi, Loa de la chasse"] = {
1263088,
},
["Annuler Disparition et Faucheur (avec son)"] = {
1263091,
},
["Appel fongique"] = {
1263092,
1263094,
1263108,
},
["[DNT] Void Orb - Ground Effect - FX (JTL)"] = {
1263097,
},
["Luméclat flagellant"] = {
1263101,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy04.m2"] = {
1263103,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy05.m2"] = {
1263105,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_Banner03.m2"] = {
1263106,
},
["Récupérer une statue de nain de jardin luxuriant"] = {
1263112,
},
["[DNT] Clear Quest Test"] = {
1263116,
},
["Random Conversation (DNT)"] = {
1263117,
},
["Répandre la vérité"] = {
1263118,
},
["Trépas séveux"] = {
1263121,
},
["Récupérer une bannière de la silhouette du Kirin Tor"] = {
1263122,
},
["Récupérer une cage suspendue en gangracier"] = {
1263123,
},
["Récupérer un râtelier de pêche clairsemé de Tranchevent"] = {
1263124,
},
["Récupérer une corde à linge gilnéenne"] = {
1263125,
},
["Récupérer un filet de pêche pandaren"] = {
1263126,
},
["Récupérer un elekk en peluche adorable"] = {
1263127,
},
["Récupérer un cerf-volant aigle de Corne-Céleste en vol"] = {
1263128,
},
["Récupérer une plateforme de téléportation k’areshi"] = {
1263132,
},
["Récupérer un râtelier de pêche de Tranchevent"] = {
1263133,
},
["[DNT] Inquisitive Fly Swarm - Self Spawn"] = {
1263139,
},
["Ensemble : tenue de parade de croisade pieuse"] = {
1263140,
},
["Récupérer un brasero naakroïen"] = {
1263150,
},
["Récupérer un pylône de collection ombre-garde"] = {
1263151,
},
["Récupérer un portail du Protectorat k’areshi"] = {
1263152,
},
["Récupérer un siphon d’énergie ombre-garde"] = {
1263153,
},
["[DNT] Void Bait Blocker Aura"] = {
1263233,
},
["Fontaine titanesque du bastion de Tyr"] = {
1263237,
},
["Réverbère de Sylvarden"] = {
1263238,
},
["Tonneau d’anima kyrian"] = {
1263239,
},
["Caisse de capture du cartel Xy"] = {
1263240,
},
["Table de maléfices des négociants"] = {
1263241,
},
["Battement de tambours"] = {
1263242,
1263279,
1263283,
1263314,
1263340,
},
["Bibliothèque du cartel Ta"] = {
1263243,
},
["Cœur du buffle"] = {
1263245,
},
["Paniers suspendus de Sylvarden"] = {
1263247,
},
["[DNT] Void Bait Extra Button"] = {
1263248,
},
["Calcination astrale"] = {
1263250,
},
["[DNT] Pinata Candy Despawn"] = {
1263254,
},
["[DNT] Pinata Candy Loot"] = {
1263258,
},
["[DNT] summon candy"] = {
1263259,
1319832,
},
["Avant-garde – changement de nom de l’Ost dévorant"] = {
1263267,
},
["[DNT] summon candy - Periodic"] = {
1263268,
},
["[DNT] Vanguard Cosmetic Phase"] = {
1263270,
},
["Colère noire"] = {
1263271,
1263275,
1263281,
},
["Siège d’âme aspirante"] = {
1263272,
},
["Logis"] = {
1263273,
},
["[DNT] Spore Stalker Cosmetics"] = {
1263274,
},
["Grande caisse de stockage de Revendreth"] = {
1263278,
},
["Tome de rituels maldraxxi"] = {
1263285,
},
["Ensemble : wendigo laineux"] = {
1263286,
},
["Inspiration encourageante"] = {
1263287,
},
["Sanctuaire des Faë du creux de la Nuitée"] = {
1263293,
},
["AI Brain - Generic - NPCs Interact - Ad on Aura: Force Choke and Strangle (Hufton)"] = {
1263294,
},
["[DNT] Spawn Check: Population"] = {
1263295,
},
["Vide fracassant"] = {
1263297,
1263304,
},
["[DNT] Murloc Wave"] = {
1263301,
},
["[DNT] Decorating - Disable All the Things - Decor Editor"] = {
1263303,
},
["Tapis de margrave raccommodé en cuir"] = {
1263308,
},
["[DNT]Energy Aura"] = {
1263311,
},
["Caisse maldraxxi"] = {
1263313,
},
["Porte une arme"] = {
1263315,
},
["[DNT] Decorating - Disable All the Things - Room Editor"] = {
1263316,
},
["Le vent éveillé"] = {
1263318,
},
["Auto-marteau de Dalaran"] = {
1263319,
},
["Pylône de détection des échecs défectueux"] = {
1263338,
},
["[DNT] Oubliette Cosmetic"] = {
1263341,
},
["Présentoir de Dalaran"] = {
1263344,
},
["Assortiment de joaillerie de Suramar"] = {
1263351,
},
["AI Brain - Twilights Blade - NPCs Interact - Ad on Aura: ChannelCastOmni and Birth (Hufton)"] = {
1263354,
},
["Marque d’exécution"] = {
1263355,
},
["Exécution imminente"] = {
1263357,
},
["Act 1 - Q05 - Portal to K'aresh [DNT]"] = {
1263359,
},
["Elekk en peluche adorable"] = {
1263360,
},
["[DNT]Add Speed Bump"] = {
1263362,
},
["Feux ascendants"] = {
1263363,
},
["Act 1 - Q05 - Portal to K'aresh - Cast After Teleport [DNT]"] = {
1263366,
},
["3 capacités du Vide"] = {
1263367,
},
["2 capacités du Vide"] = {
1263368,
},
["Rôdeur mantelume patteciel"] = {
1263369,
},
["1 capacité du Vide"] = {
1263370,
},
["0 capacité du Vide"] = {
1263371,
},
["Hiding Things (DNT)"] = {
1263379,
1282318,
},
["Decorating Mode (DNT)"] = {
1263381,
},
["Étoiles ascendantes"] = {
1263382,
1263401,
},
["Aile-écorchée ténébreuse"] = {
1263384,
},
["Lupin cramoisi"] = {
1263387,
},
["Cell Chosen 003"] = {
1263391,
},
["Cell Chosen 004"] = {
1263392,
},
["Cell Chosen 005"] = {
1263394,
},
["Cell Chosen 006"] = {
1263395,
},
["Cell Chosen 007"] = {
1263396,
},
["Cell Chosen 008"] = {
1263397,
},
["Cell Chosen 009"] = {
1263398,
},
["Heurt suintant"] = {
1263399,
},
["[DNT] Hold Hammer Aura - Default"] = {
1263404,
},
["[DNT] Hammers On Back Aura - Cosmetic"] = {
1263405,
},
["[DNT] Hold Hammer Aura - Berserker"] = {
1263409,
},
["Impesanteur"] = {
1263410,
},
["Cosmetic Stabbing [DNT]"] = {
1263411,
},
["[DNT] Hold Hammer Aura - Weak"] = {
1263414,
},
["L’ura"] = {
1263421,
1263426,
1263428,
1263431,
1263433,
1263434,
1275540,
},
["[DNT] Hold Hammer Aura - Cleave"] = {
1263423,
},
["Micro-singularité"] = {
1263427,
},
["[DNT] Equip Random Hammers"] = {
1263429,
},
["[DNT] Teleport to Teleport Return"] = {
1263439,
},
["Infusion d’âme crépusculaire"] = {
1263446,
1263447,
},
["Lancer d’arme"] = {
1263448,
},
["Crochet gravitationnel"] = {
1263451,
},
["Récupérer un charme simple tressé d’os"] = {
1263452,
},
["Récupérer un charme tribal marquevent"] = {
1263453,
},
["Récupérer un charme du rêve amani"] = {
1263454,
},
["Récupérer un charme en corde et os dénudé"] = {
1263455,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack01.m2"] = {
1263456,
},
["Récupérer un anneau troll purifié"] = {
1263457,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope01.m2"] = {
1263458,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope02.m2"] = {
1263459,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope03.m2"] = {
1263460,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope04.m2"] = {
1263461,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope05.m2"] = {
1263462,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope06.m2"] = {
1263463,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope07.m2"] = {
1263464,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope08.m2"] = {
1263465,
},
["Récupérer une pomme de pin amani en feu"] = {
1263466,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope02_NoAnim.m2"] = {
1263467,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope03_NoAnim.m2"] = {
1263468,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope04_NoAnim.m2"] = {
1263469,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope05_NoAnim.m2"] = {
1263470,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope08_NoAnim.m2"] = {
1263471,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope09_NoAnim.m2"] = {
1263472,
},
["Le feu aux fesses"] = {
1263476,
1263490,
1263491,
},
["[DNT] Toss Weapon - Impact on Guards"] = {
1263479,
},
["Récupérer un raptor en peluche adorable"] = {
1263485,
},
["Récupérer une bannière de diplomate furie-des-sables"] = {
1263486,
},
["Récupérer un totem d’eaugure"] = {
1263487,
},
["Récupérer un bâtonnet d’enchantement drust"] = {
1263488,
},
["Récupérer un coussin roulé d’aspirant kyrian"] = {
1263489,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope09.m2"] = {
1263493,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope07_NoAnim.m2"] = {
1263495,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope10_Long_NoAnim.m2"] = {
1263496,
},
["Récupérer un tonneau en bois renforcé"] = {
1263497,
},
["Récupérer un tonneau en bois renforcé vide"] = {
1263498,
},
["Récupérer une chaise fongique de jardin luxuriant"] = {
1263499,
},
["Récupérer une fenêtre à floraison printanière"] = {
1263500,
},
["Récupérer un belvédère à floraison printanière"] = {
1263501,
},
["Récupérer un lit en bois raffiné"] = {
1263502,
},
["[DNT]Energy Controller"] = {
1263504,
},
["Ruée phasique"] = {
1263506,
1263509,
1263510,
1263511,
1263512,
1263516,
1263517,
1263518,
1263519,
1263520,
1263521,
1263522,
1277351,
1277352,
1277353,
1277354,
1277355,
1277356,
1280064,
1280065,
1280066,
1280067,
1280070,
1280889,
1284778,
1284790,
1284792,
1284793,
},
["Bombe de Vide surpuissante"] = {
1263507,
},
["Nova ombreuse"] = {
1263508,
},
["Aura de rayonnement"] = {
1263513,
1263515,
},
["Entaille hémorragique"] = {
1263527,
},
["Force répulsive"] = {
1263533,
},
["Rémanence de Vide"] = {
1263540,
1263541,
},
["Infusion de Vide massive"] = {
1263542,
},
["Vestige d’angoisse"] = {
1263543,
1263544,
1263545,
},
["Kit d’alchimiste pandaren"] = {
1263548,
},
["Foreuse de foudre mogu reconstituée"] = {
1263551,
},
["[DNT] Forgotten Oubliette - Interact, Increment PDE"] = {
1263552,
1263554,
1263555,
1263556,
1263607,
},
["Filet de pêche pandaren"] = {
1263553,
},
["[DNT] Forgotten Oubliette - Missile"] = {
1263557,
},
["Orbe de sang san’layn"] = {
1263558,
},
["Peste en boîte de la Couronne de glace"] = {
1263559,
},
["[DNT] Forgotten Oubliette - Feeding Time - Eating Aura"] = {
1263560,
},
["[DNT] Forgotten Oubliette - Feeding Time - Periodic Missile"] = {
1263561,
},
["Banc en argent de Dalaran"] = {
1263562,
},
["Plaque de rue de Dalaran"] = {
1263564,
},
["[DNT] Forgotten Oubliette - Feeding Time - Final Meat Missiles"] = {
1263565,
},
["[DNT] Forgotten Oubliette - Feeding Time - Treasure Missile"] = {
1263567,
},
["Bibliothèque d’érudition de Dalaran"] = {
1263570,
},
["[DNT] Forgotten Oubliette - SendEvent + Blocker"] = {
1263571,
},
["Les échos du passé"] = {
1263572,
},
["Malédiction de transformation"] = {
1263573,
},
["Caisse du Kirin Tor"] = {
1263574,
},
["Poteau de Dalaran"] = {
1263575,
},
["Table en verre du Kirin Tor"] = {
1263577,
},
["Player Action React (DNT)"] = {
1263578,
1265011,
},
["Fracassement givré"] = {
1263580,
1263585,
1263588,
1263590,
},
["Croissance de lumière"] = {
1263581,
1263638,
1263645,
1263662,
1277293,
},
["OnGhost Handler (Harpooned Cosmetic!) [DNT]"] = {
1263584,
},
["Ombre éthérienne"] = {
1263589,
},
["Rouste survoltée"] = {
1263591,
},
["Détonation givrée"] = {
1263597,
},
["Tient une plume"] = {
1263599,
},
["Obédience au Vide"] = {
1263601,
1263615,
1284095,
1284096,
},
["Saut chargé"] = {
1263603,
},
["Chandelier solaire du Kirin Tor"] = {
1263605,
},
["Cosmetic Luminbulb [DNT]"] = {
1263608,
},
["Sac postal varleu"] = {
1263613,
},
["Inversion nécromantique"] = {
1263616,
},
["[DNT]Cynosure Bubble"] = {
1263618,
},
["Rituel de siège entropique"] = {
1263619,
},
["Bannière dorée de Dalaran"] = {
1263620,
},
["Contrainte d’âmes"] = {
1263621,
},
["Cosmose"] = {
1263623,
1263626,
1263821,
},
["Faille de l’oubli"] = {
1263625,
1282133,
1282134,
1282135,
1282136,
},
["Bannière de la silhouette du Kirin Tor"] = {
1263627,
},
["Jaillissement floral"] = {
1263628,
1271385,
},
["Tapis du camp Narache"] = {
1263633,
},
["Faucon-pérégrin spectral"] = {
1263635,
},
["Éructation sporulée"] = {
1263636,
1263637,
1263639,
1263642,
},
["Nacelle cryogénique du donjon de la Tempête"] = {
1263643,
},
["Graine d’espoir radieux"] = {
1263644,
1263652,
1285918,
},
["Graine légèrement luminescente"] = {
1263648,
},
["Dans la réalité"] = {
1263649,
},
["Piédestal de projecteur holographique draeneï"] = {
1263654,
},
["Housing Reaction Debug - Show Table - (STM)"] = {
1263655,
},
["Prédateur invisible"] = {
1263657,
1263658,
1263660,
},
["Housing Reaction Debug - Erase Table"] = {
1263659,
},
["Transmetteur draeneï"] = {
1263663,
},
["Ensemble : héritage de l’île Vagabonde"] = {
1263665,
1263719,
1272412,
},
["Summon Students [DNT]"] = {
1263668,
1263672,
},
["Grand drapé des Exilés"] = {
1263669,
},
["Jugement du seigneur du Fléau"] = {
1263671,
1263691,
1263695,
1263700,
1263701,
},
["[DNT] Sniper Rifle Vehicle - Summon Lysikas"] = {
1263673,
},
["[DNT] Summon Decimus"] = {
1263674,
1263689,
1266804,
1267076,
},
["[DNT] SNiper Rifle Vehicle - Ride Vehicle, Aura"] = {
1263678,
},
["[DNT] SNiper Rifle Vehicle - Ride Vehicle Reverse Cast"] = {
1263679,
},
["Spores de lumière"] = {
1263680,
},
["[DNT] Mirror Player"] = {
1263681,
},
["[DNT] Sniper Rifle Vehicle - Maintain Summon"] = {
1263684,
},
["Burin"] = {
1263685,
},
["Void Energy [DNT]"] = {
1263686,
1263687,
1263694,
},
["[dnt] Summon spell casting bunny"] = {
1263688,
},
["[DNT] Cancel Decimus Aura"] = {
1263690,
},
["Métier à tisser de tisseuse draeneï"] = {
1263692,
},
["Choix de la pierre tombale"] = {
1263693,
1263749,
1263822,
1263830,
1263833,
1263836,
1263860,
1263862,
1306417,
1306422,
},
["KCtP: Speak to Delegate [DNT]"] = {
1263696,
},
["[DNT] Cosmetic - Loa Avatar Mask"] = {
1263703,
1263705,
1263706,
1263707,
},
["AI Mount Cover [DNT]"] = {
1263708,
},
["[DNT]Cosmic Water Visual"] = {
1263709,
},
["Broyage fracassant"] = {
1263710,
},
["Cutscene ZQI - Cleanup [DNT]"] = {
1263712,
},
["Cutscene ZQI - Play [DNT]"] = {
1263713,
},
["Fleur d’espoir radieux"] = {
1263715,
},
["Hymne discordant"] = {
1263718,
1263722,
1263724,
1263728,
1263731,
1263732,
},
["[DNT] Pickup"] = {
1263734,
},
["Récupérer un pommier automnal d’Elwynn"] = {
1263736,
},
["Récupérer un pommier automnal du cap Fondateur"] = {
1263737,
},
["Balai de Lune-d’Argent"] = {
1263739,
},
["[DNT] Create Silvermoon Broom"] = {
1263740,
},
["Start Conversation if Condition is True[DNT]"] = {
1263742,
1263758,
},
["Baston à main nue"] = {
1263745,
},
["Essaim radieux"] = {
1263747,
},
["Start Conversation - Send to Q03b [DNT]"] = {
1263748,
},
["Start Conversation - Send to Q05 [DNT]"] = {
1263751,
1263757,
},
["Kill Credit [DNT] SELF"] = {
1263754,
},
["Start Conversation - Send to Q03a [DNT]"] = {
1263755,
},
["Verrou de Vide"] = {
1263760,
},
["[DNT] Seeker Statue Cosmetic - Talk 01"] = {
1263761,
},
["Kill Credit [DNT] THREAT LIST"] = {
1263769,
},
["Kill Credit [DNT] PERIODIC AURA"] = {
1263771,
},
["[DNT] Seeker Statue Cosmetic - Talk 02"] = {
1263773,
},
["[DNT] Seeker Statue Cosmetic - Talk 03"] = {
1263776,
},
["Détonation sanguine"] = {
1263781,
1263786,
1263789,
},
["Marcher dans la Lumière"] = {
1263782,
1263963,
},
["Écho sacré"] = {
1263783,
1263785,
1266724,
},
["Éclat infini"] = {
1263787,
},
["[DNT] Grant Kill Credit To Self - Good Neighbor [5]"] = {
1263790,
},
["Communauté"] = {
1263791,
},
["Récupérer une pagaie de rivière de Tranchevent"] = {
1263792,
},
["Récupérer un tapis raccommodé à défenses"] = {
1263793,
},
["Récupérer un petit tapis raccommodé"] = {
1263794,
},
["Récupérer un segment de tuyau éthérien"] = {
1263795,
},
["Récupérer un segment d’angle de tuyau éthérien"] = {
1263796,
},
["Récupérer un long segment de tuyau éthérien"] = {
1263797,
},
["Récupérer un segment de coin de tuyau éthérien"] = {
1263798,
},
["Récupérer une baignoire en bois vide"] = {
1263799,
},
["Ruée lumineuse"] = {
1263800,
1263801,
1263802,
1263803,
1263804,
1263805,
},
["Bibliothèque de l’Aldor"] = {
1263810,
},
["Table ronde draeneï dorée"] = {
1263811,
},
["Banc de Halaa"] = {
1263812,
},
["Panneau en cristal"] = {
1263813,
},
["Totem du roi-serre"] = {
1263814,
},
["Réverbère de Shattrath"] = {
1263815,
},
["Bougeoir de Shattrath"] = {
1263817,
},
["Épouvantail leurre arakkoa"] = {
1263818,
},
["Bannière mag’har de l’Outreterre"] = {
1263819,
},
["Entaille invisible"] = {
1263827,
1263840,
1263884,
1263885,
1263890,
1271863,
},
["Dégâts cristallins"] = {
1263828,
1285687,
},
["[DNT] Instakill Other"] = {
1263845,
},
["<DNT> Void Obelisk Spawn"] = {
1263847,
},
["[DNT] Light Trail Scene"] = {
1263848,
},
["Ensemble : tisse-mage charbon élaboré"] = {
1263852,
},
["Coussin roulé d’aspirant kyrian"] = {
1263853,
},
["Ensemble : tisse-mage lavande élaboré"] = {
1263854,
},
["Ensemble : tisse-mage rubis élaboré"] = {
1263856,
},
["Ensemble : tisse-mage doré élaboré"] = {
1263857,
},
["Raptor en peluche adorable"] = {
1263858,
},
["Bannière de diplomate furie-des-sables"] = {
1263859,
},
["Totem d’eaugure"] = {
1263870,
},
["Bâtonnet d’enchantement drust"] = {
1263877,
},
["Alkahest"] = {
1263882,
},
["Désir lugubre"] = {
1263897,
},
["[dnt] 12.0 Z4 - Local 14 - Q10 - Missiles to boss"] = {
1263899,
},
["Parchemin de retour en ville"] = {
1263901,
},
["Balayage invisible"] = {
1263902,
1263903,
1263904,
1263906,
1263908,
},
["[DNT] Rare Pet Cosmetic Sparkles"] = {
1263905,
},
["[DNT] Reputation"] = {
1263907,
},
["[DNT] Light Trail Blocker"] = {
1263910,
},
["Fléchetteuse lunaire"] = {
1263911,
},
["[dnt] Channel: Capture Arcane"] = {
1263914,
},
["[DNT] Chloroceros Bud"] = {
1263915,
},
["Rampante des glaces"] = {
1263916,
},
["Brassards de garde funeste"] = {
1263917,
},
["Mystère"] = {
1263918,
},
["[DNT] Bird Direction"] = {
1263919,
1263921,
1263922,
1263923,
1263924,
1286559,
1286562,
1286565,
1286568,
1286569,
1286583,
1286584,
1318367,
1318368,
1318438,
1318439,
1318440,
1318441,
1318442,
1318443,
1318444,
1318557,
1318558,
1318559,
1318560,
1318561,
1318562,
1318563,
1318570,
1318571,
1318572,
1318573,
1318574,
1318575,
1318576,
1326871,
1326872,
1326874,
1326878,
1326884,
1326885,
1326886,
1331557,
1332968,
},
["Naissance solaire"] = {
1263920,
1264050,
},
["Récupérer un pendentif glorieux de Rukhmar"] = {
1263925,
},
["Récupérer les écrits de Reshad le paria"] = {
1263926,
},
["Récupérer un parchemin des adhérents"] = {
1263927,
},
["Récupérer des outils d’alchimie arakkoa"] = {
1263928,
},
["Récupérer une table circulaire d’Orée-du-Ciel"] = {
1263929,
},
["Récupérer une étagère de bibliothèque grande-arakkoa"] = {
1263930,
},
["Récupérer une étagère d’alchimie grande-arakkoa"] = {
1263931,
},
["Récupérer une étagère grande-arakkoa"] = {
1263932,
},
["Récupérer la statue « La gloire ascendante de Rukhmar »"] = {
1263933,
},
["Armes gangrenées"] = {
1263935,
1263938,
},
["Récupérer un œil de Terokk non corrompu"] = {
1263936,
},
["Téléportation vers Lune-d’Argent"] = {
1263937,
},
["Appétit du prédateur invisible"] = {
1263939,
},
["Orbes du chaos"] = {
1263940,
1263943,
1263950,
1263953,
1263958,
1264232,
},
["Rapidité infernale"] = {
1263941,
},
["Ouste..."] = {
1263942,
},
["[DNT]Goods Tracker - Alchemy"] = {
1263944,
},
["[DNT]Goods Tracker - Books"] = {
1263945,
},
["[DNT]Goods Tracker - Cloth"] = {
1263946,
},
["Summon Students - Twilight Cult [DNT]"] = {
1263948,
1263960,
1264058,
},
["[DNT]Goods Tracker - Food"] = {
1263949,
},
["[DNT]Goods Tracker - Fossils"] = {
1263951,
},
["[DNT] Nanea Shoulders"] = {
1263952,
},
["[DNT]Goods Tracker - Gemstones"] = {
1263954,
},
["[DNT]Goods Tracker - Instruments"] = {
1263955,
},
["[DNT]Goods Tracker - Spices"] = {
1263956,
},
["[DNT]Goods Tracker - Weapons"] = {
1263957,
},
["Prédateur traqueur"] = {
1263962,
},
["Zèle du Vide mobile"] = {
1263966,
},
["Transport de torche"] = {
1263972,
},
["Récupérer une fenêtre Écope & Cabine"] = {
1263973,
},
["Récupérer un segment de coin de tuyau éthérien exposé"] = {
1263974,
},
["Récupérer un segment de tuyau éthérien long et exposé"] = {
1263975,
},
["Near Key [DNT]"] = {
1263976,
},
["[DNT] Cheese Platter NOT USED"] = {
1263981,
},
["Masse condensée"] = {
1263983,
1285807,
1287450,
},
["[DNT] Passenger Shrink"] = {
1263990,
},
["[DNT] Remove Passenger Shrink"] = {
1263991,
},
["[DNT] Phase-Lost Player Vehicle"] = {
1263992,
},
["[DNT] Ride Player"] = {
1263993,
},
["[DNT] Avenging Wrath Cosmetic"] = {
1264002,
},
["Ensemble : grande tenue d’argent de la garde du sud"] = {
1264004,
},
["Invocation : œil de Gul’dan"] = {
1264006,
},
["Player Faction React (DNT)"] = {
1264007,
},
["Espoir florissant"] = {
1264008,
1264012,
},
["Ensemble : grande tenue d’or de la garde du sud"] = {
1264009,
},
["Entrer dans le raid de la marche sur Quel’Danas en mode histoire"] = {
1264010,
},
["Ensemble : grande tenue de cuivre de la garde du sud"] = {
1264011,
},
["Ensemble : grande tenue de fer de la garde du sud"] = {
1264013,
},
["Rancune infernale"] = {
1264017,
1277151,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Urn03.m2"] = {
1264019,
},
["Hold Blood Elf Crate [DNT]"] = {
1264020,
},
["Récupérer un banc en bois matelassé"] = {
1264021,
},
["Récupérer une caisse en bois robuste"] = {
1264022,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Incense02.m2"] = {
1264023,
},
["Dernière lumière"] = {
1264024,
1305425,
1305427,
1308834,
1311977,
1317724,
},
["Transmission d’ombre"] = {
1264027,
1264043,
1264051,
1264085,
1264088,
1264090,
1264099,
1264113,
1264162,
1264220,
1264241,
1264246,
1264252,
},
["Cautérisation des toxines"] = {
1264030,
},
["DF Timewalking Marker"] = {
1264032,
1264065,
},
["[DNT] Heal Zuljarra"] = {
1264033,
},
["[DNT Final Flame]"] = {
1264035,
},
["[DNT] Summon Fire Visual"] = {
1264039,
},
["Récupérer un segment de croisement de tuyau éthérien exposé"] = {
1264045,
},
["Récupérer un segment de coin de tuyau éthérien renforcé"] = {
1264046,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Furniture_Shelf01.m2"] = {
1264049,
},
["Door Control VFX"] = {
1264053,
},
["Void VFX"] = {
1264054,
},
["Don de légendes"] = {
1264055,
},
["[DNT] Lore Object"] = {
1264059,
1264060,
1264061,
1264062,
1264063,
1264064,
1264066,
1264067,
1264068,
1264069,
1264070,
1264071,
1264072,
1264073,
1264074,
1264075,
1264076,
1264077,
1264078,
1264079,
1264080,
},
["Cosmetic - Unicorn Bunny"] = {
1264081,
},
["12.x Holiday - Hallow's End - PH Ghost-of-War - Test Ghost Spell"] = {
1264089,
},
["Images miroirs"] = {
1264095,
},
["Apparitions du Vide"] = {
1264096,
1264104,
1264107,
},
["Fontaine dorée"] = {
1264097,
1264100,
1264133,
1264141,
1264143,
1265025,
1265026,
1265027,
1265028,
},
["[DNT] Hide Weapons"] = {
1264101,
},
["Mâchoires acharnées"] = {
1264105,
1264109,
},
["Poing de champignon"] = {
1264111,
1264124,
1264132,
1264169,
},
["Gangrebouclier renforcé"] = {
1264114,
},
["Fontaine dorée (moyenne)"] = {
1264117,
1264145,
},
["Recommandation de l’expédition du Dracaret"] = {
1264120,
},
["Recommandation des Centaures maruuks"] = {
1264121,
},
["Recommandation des Roharts iskaariens"] = {
1264122,
},
["Recommandation du concordat de Valdrakken"] = {
1264123,
},
["Recommandation des Flairans de Terreau"] = {
1264125,
},
["Recommandation des Gardiens du Rêve"] = {
1264127,
},
["Récupération fouisseuse"] = {
1264131,
},
["Gueule de graviers"] = {
1264135,
},
["Bombardement de schistes"] = {
1264139,
1264142,
1264155,
1264160,
},
["Coquille éternelle"] = {
1264144,
},
["I Can Do This All Day [NYI]"] = {
1264149,
},
["Fontaine dorée (grande)"] = {
1264152,
1264154,
},
["[DNT] Vale of Secrets Visionstone"] = {
1264153,
1264213,
},
["Sombre résilience"] = {
1264164,
},
["Touche du Vide"] = {
1264167,
},
["Bajoues toxiques"] = {
1264168,
},
["[DNT] Light Effects Aura"] = {
1264170,
},
["Aide de Nalorakk"] = {
1264172,
1266516,
1266571,
1266572,
1266573,
1266574,
1290025,
},
["Tasse M.A.L."] = {
1264174,
},
["Apparition du Vide"] = {
1264175,
1264176,
},
["Orbe ornemental"] = {
1264178,
1264179,
},
["Mordillage d’os"] = {
1264180,
},
["Vide en sommeil"] = {
1264181,
},
["Éclair révélateur"] = {
1264182,
},
["Portail vers le rivage Brisé"] = {
1264183,
},
["Rejeton de Vyranoth"] = {
1264184,
},
["Ténèbres entravantes"] = {
1264187,
},
["Cognition gnome"] = {
1264189,
},
["Nécrolien"] = {
1264192,
1264193,
},
["Récupérer un segment d’angle de tuyau éthérien exposé"] = {
1264195,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Brazier01.m2"] = {
1264197,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope01_NoAnim.m2"] = {
1264198,
},
["Récupérer une fontaine fongique de jardin luxuriant"] = {
1264199,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Brazier01_Unlit.m2"] = {
1264200,
},
["[DNT] Extra Control Metal"] = {
1264201,
},
["[DNT] Confessor Revik Cosmetic"] = {
1264204,
},
["[DNT] Spear Transmog"] = {
1264207,
},
["11.0 Delves - Fungarians01 - V04 - Lil Leacher: Say Something (Hufton)"] = {
1264210,
},
["11.0 Delves - Fungarians01 - V04 - Lil Leacher: Spawn Spell (Hufton)"] = {
1264211,
},
["[DNT] Glade of Walking Memories Visionstone"] = {
1264214,
},
["[DNT] Veilroot Clearing Visionstone"] = {
1264216,
},
["Échelle : 50-150 %"] = {
1264218,
},
["[DNT] Verdant Sepulcher Visionstone"] = {
1264219,
},
["Morsure de siphonnage"] = {
1264222,
},
["Début de disparition"] = {
1264224,
},
["Perceval"] = {
1264236,
},
["[DNT] I'm a Cradenza"] = {
1264239,
},
["Protection occulte"] = {
1264240,
1284604,
1324100,
},
["Alpha dehors"] = {
1264242,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_StoneAltar01.m2"] = {
1264245,
},
["[DNT]Shadow Orb Stalker Visual"] = {
1264247,
},
["Vagues ombreuses"] = {
1264250,
1264257,
},
["[DNT] Spawn Fish Waves"] = {
1264254,
},
["Ombres de Krick"] = {
1264259,
},
["11.2 Delves - Fungarians01 - V04 - Teleporter: Area Trigger A (Hufton)"] = {
1264260,
},
["11.2 Delves - Fungarians01 - V04 - Teleporter: Area Trigger B (Hufton)"] = {
1264262,
},
["11.2 Delves - Fungarians01 - V04 - Teleporter: Area Trigger E (Hufton)"] = {
1264268,
},
["Héritage de la Lieuse-de-Vie"] = {
1264269,
},
["[DNT] Purchase"] = {
1264271,
},
["Parachute de saute-champi"] = {
1264273,
},
["[DNT] Defense Choice - Ping Defense"] = {
1264275,
1264276,
1264277,
1264278,
},
["[DNT] Torentia Ravine Cosmetic"] = {
1264283,
},
["Porte de l’Abîme"] = {
1264286,
1264288,
1277359,
},
["Choc pestifère"] = {
1264287,
},
["Mandecorps"] = {
1264289,
},
["Suprématie d’Argus"] = {
1264292,
1276163,
1276166,
1276190,
1276222,
1276318,
},
["Don de chapeluisant"] = {
1264294,
},
["Explosion de vacuité"] = {
1264295,
},
["Bénédiction modeste de la Sournoise"] = {
1264302,
},
["Récupération de champignon chapeluisant"] = {
1264305,
},
["Bombing Run Complete: Vehicle Exit [DNT]"] = {
1264312,
},
["Vehicle Touchdown [DNT]"] = {
1264313,
},
["Vœu de vengeance de capybara"] = {
1264314,
1292164,
},
["Expiration profonde"] = {
1264321,
},
["Explosion de givre-ombre"] = {
1264327,
},
["Focalisation dévastatrice"] = {
1264330,
1277983,
},
["[DNT] Cosmetic Aura - Eagle Gylph (Green)"] = {
1264331,
},
["Expulsion pestiférée"] = {
1264336,
},
["Rapidité empyréenne"] = {
1264337,
},
["Invocation de tempête croissante"] = {
1264338,
},
["Serviteur sombre"] = {
1264345,
},
["Mycélium menaçant"] = {
1264346,
},
["Globules de peste"] = {
1264347,
1264349,
1264352,
1264459,
1264460,
1264461,
},
["Ensemble : tenue de parade élégante des Chevaliers de sang"] = {
1264348,
},
["Ensemble : tenue de parade élégante du havre"] = {
1264350,
},
["Danse de minuit"] = {
1264351,
1264405,
1264407,
1264506,
1264568,
},
["Éclat de luciférine"] = {
1264354,
},
["[DNT] Cosmetic Aura - Bear Gylph (Green)"] = {
1264358,
},
["[DNT] Cosmetic Aura - Lynx Gylph (Green)"] = {
1264360,
},
["Mâchoires infectées"] = {
1264361,
},
["[DNT] Cosmetic Aura - Dragonhawk Gylph (Green)"] = {
1264362,
},
["Démolis-les, Ick !"] = {
1264363,
1264372,
1264416,
1264417,
1264418,
1264434,
1264447,
1264451,
1264454,
1264492,
1264508,
},
["Cendres mouvantes"] = {
1264365,
},
["Récupérer un bol Pattounes et Cie"] = {
1264368,
},
["Récupérer un lit et une couverture Pattounes et Cie"] = {
1264369,
},
["Récupérer un lit Pattounes et Cie"] = {
1264370,
},
["Octroi de réputation"] = {
1264371,
},
["Esprit enfantin"] = {
1264373,
1264375,
1264410,
},
["Éruption de déchire-Vide"] = {
1264374,
},
["Récupérer un tapis en peau de loup de la haine"] = {
1264380,
},
["Récupérer un coffre du démon primordial"] = {
1264381,
},
["Récupérer une partie d’échecs de Sanctuaire"] = {
1264382,
},
["Récupérer un échiquier de Sanctuaire"] = {
1264383,
},
["Récupérer un fou noir des échecs de Sanctuaire"] = {
1264384,
},
["Récupérer une tour noire des échecs de Sanctuaire"] = {
1264385,
},
["Récupérer une reine noire des échecs de Sanctuaire"] = {
1264386,
},
["Récupérer un pion noir des échecs de Sanctuaire"] = {
1264387,
},
["Récupérer un cavalier noir des échecs de Sanctuaire"] = {
1264388,
},
["Récupérer un roi noir des échecs de Sanctuaire"] = {
1264389,
},
["Récupérer un fou blanc des échecs de Sanctuaire"] = {
1264390,
},
["Récupérer une tour blanche des échecs de Sanctuaire"] = {
1264391,
},
["Récupérer une reine blanche des échecs de Sanctuaire"] = {
1264392,
},
["Récupérer un pion blanc des échecs de Sanctuaire"] = {
1264393,
},
["Récupérer un cavalier blanc des échecs de Sanctuaire"] = {
1264394,
},
["Récupérer un roi blanc des échecs de Sanctuaire"] = {
1264395,
},
["Récupérer un sac de frappe des Bastonneurs"] = {
1264396,
},
["Fouet macabre"] = {
1264397,
},
["Bénédiction commune de la Sournoise"] = {
1264399,
},
["Arsenal : armes des Hara’ti"] = {
1264403,
},
["Siphon cosmique"] = {
1264404,
},
["Esprit de l’ancienne"] = {
1264406,
1264408,
},
["Ensemble : tenue de parade élégante des Magistères"] = {
1264409,
},
["Esprit chasseur"] = {
1264411,
},
["Ensemble : tenue de parade élégante chapardée"] = {
1264412,
},
["Ensemble : tenue de parade élégante des Pérégrins"] = {
1264414,
},
["Ensemble : ornements de dignitaire des Pérégrins"] = {
1264420,
},
["Ensemble : ornements de dignitaire des Magistères"] = {
1264421,
},
["Ensemble : ornements de dignitaire des Chevaliers de sang"] = {
1264422,
},
["Ensemble : ornements de dignitaire du havre"] = {
1264423,
},
["Ensemble : ornements de dignitaire chapardés"] = {
1264424,
},
["Ensemble : tenue mondaine chapardée"] = {
1264428,
},
["Ensemble : tenue mondaine des Chevaliers de sang"] = {
1264430,
},
["Ensemble : tenue mondaine des Magistères"] = {
1264432,
},
["Ensemble : tenue mondaine des Pérégrins"] = {
1264433,
},
["Ensemble : tenue mondaine du havre"] = {
1264435,
},
["Brûlure d’acide"] = {
1264441,
1264442,
1292535,
},
["Goutte d’acide"] = {
1264443,
},
["Bénédiction généreuse de la Sournoise"] = {
1264444,
},
["Potion de libre action teintée de Vide"] = {
1264446,
},
["Récupérer une charpente de niche Pattounes et Cie"] = {
1264448,
},
["Récupérer un toit de niche Pattounes et Cie d’Elwynn"] = {
1264449,
},
["Fixation chancelante"] = {
1264453,
1271797,
1280616,
1280618,
1280641,
},
["Fouetté caudal"] = {
1264467,
},
["Teinture teck chaleureux"] = {
1264469,
1277207,
},
["[DNT] Severum Corpse Visual"] = {
1264470,
},
["Éreintement proche"] = {
1264471,
},
["test (Hufton)"] = {
1264473,
},
["Photo-Finie"] = {
1264476,
1264477,
1264726,
},
["Rossée de l’ombre"] = {
1264485,
},
["Mâchoires déchaînées"] = {
1264490,
1264491,
1264708,
1270395,
},
["Changement de limier"] = {
1264493,
},
["Siphon de Puissance du Vide"] = {
1264495,
},
["Court-circuitage…"] = {
1264500,
1264624,
},
["Changement de limier (source)"] = {
1264509,
},
["Casque bloque-lumière"] = {
1264523,
},
["Casque de chantier cogne-roche"] = {
1264524,
},
["Aide porte-minerai ultra-résistant"] = {
1264525,
},
["Ciseaux à tissu sin’dorei à affûtage automatique"] = {
1264526,
},
["Canne à moulinet sin’dorei"] = {
1264527,
},
["Préhenseurs giga-gemmes"] = {
1264528,
},
["Outil multifonction de turbo-ferrailleuse v9"] = {
1264529,
},
["Escalier"] = {
1264534,
},
["Surcharge en cours…"] = {
1264537,
1264629,
},
["Terraséisme"] = {
1264540,
},
["Venin divin"] = {
1264541,
},
["Maintain Summon - Wankani [DNT]"] = {
1264546,
1264547,
},
["[DNT] Level Up Houses - Cover"] = {
1264549,
},
["Spatule d’alchimiste dorée"] = {
1264550,
},
["Rouleau à pâtisserie sin’dorei doré"] = {
1264551,
},
["Plume sin’dorei dorée"] = {
1264552,
},
["Pluie rance"] = {
1264553,
1264559,
1264598,
1264723,
1264761,
},
["[DNT] Disappearing Platform Object Summon"] = {
1264558,
},
["[DNT] Disappearing Platform"] = {
1264560,
},
["Cendres perdues"] = {
1264562,
1264563,
},
["Barrière d’énergie"] = {
1264564,
1264590,
1264594,
1291278,
},
["Cendres de phénix"] = {
1264565,
},
["Réceptacle de Haut-Soleil"] = {
1264567,
},
["Placer un cristal chargé d’éther ambiant dans la réserve"] = {
1264573,
},
["Conditional Emote - Meditate [DNT]"] = {
1264577,
},
["Utiliser l’agenouillement"] = {
1264579,
1279770,
},
["Utilisation – Torse uniquement"] = {
1264580,
},
["Legends - Relic 07 - Ancient Visionstone - Dark Nights [DNT]"] = {
1264591,
},
["Barrière d’ombrelaser"] = {
1264595,
},
["[DNT] Invisible Platform Nudge"] = {
1264596,
},
["[DNT] Platform Despawn Nudge Trigger"] = {
1264597,
},
["Reflet déplacé"] = {
1264603,
},
["Petit faucon-dragon"] = {
1264611,
},
["Appel sylvestre"] = {
1264614,
1264618,
1264680,
},
["Gantelets pugilistiques de sentinelle"] = {
1264616,
1264620,
1264981,
},
["Bruno le bastonneur"] = {
1264621,
},
["Flag [DNT]"] = {
1264622,
},
["Élue de la déesse"] = {
1264633,
},
["Déplacement de soi"] = {
1264638,
1266108,
1278250,
},
["Bronco balistique"] = {
1264643,
},
["Boîte à outils de forge de forge-soleil"] = {
1264644,
},
["Outils de travail du cuir de forge-soleil"] = {
1264645,
},
["Jeu d’aiguilles de forge-soleil"] = {
1264646,
},
["Élan du pan-GO-lin"] = {
1264648,
1264656,
1264982,
},
["Cœur brûlant"] = {
1264650,
1283067,
},
["Faucille de forge-soleil"] = {
1264651,
},
["[DNT] Twister Charge"] = {
1264654,
},
["Réactivation d’orbe"] = {
1264668,
1270251,
},
["Annulation de l’incantation de Copie des armes"] = {
1264669,
},
["Increase Blessing by 1 [DNT]"] = {
1264679,
},
["Vision VFX for Creatures in Vision [DNT]"] = {
1264682,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack02.m2"] = {
1264683,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_Rug02.m2"] = {
1264684,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack09.m2"] = {
1264685,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack10.m2"] = {
1264686,
},
["Attaque dévorante"] = {
1264687,
},
["Effondrement des cieux"] = {
1264688,
},
["Potion de phase du Vide"] = {
1264689,
},
["Pacte du creux"] = {
1264690,
},
["Don naturel"] = {
1264691,
},
["Cryo-frisson"] = {
1264697,
},
["Shadow Phalanx Cosmetic"] = {
1264700,
1264701,
1264702,
1264703,
1264768,
},
["[DNT] Anim Replacement"] = {
1264706,
1265096,
1282568,
},
["[DNT] [TEST] Initial Decor Unlocked"] = {
1264707,
},
["[DNT] Remove Arcane Acrobatics"] = {
1264710,
},
["Teinture sombrefer"] = {
1264712,
1265112,
},
["Teinture blanc osseux"] = {
1264713,
},
["[DNT] Rescued Wankani Teleport in"] = {
1264714,
},
["Teinture pourpre du Kirin Tor"] = {
1264715,
},
["Teinture turquoise du vortex"] = {
1264717,
},
["Surintelligente"] = {
1264718,
1264724,
1264978,
},
["Teinture bleu de l’Alliance"] = {
1264719,
},
["Teinture vert luxuriant"] = {
1264720,
},
["Teinture or"] = {
1264721,
1264760,
},
["Teinture citrouille d’Elwynn"] = {
1264722,
},
["Teinture rouge fleur de feu"] = {
1264725,
},
["Croquetout"] = {
1264733,
},
["Puits tempétueux"] = {
1264762,
},
["AI Brain - Devouring Host - Spell Visual: ChannelCastDirected (Hufton)"] = {
1264763,
},
["[DNT] Aggro LT"] = {
1264766,
},
["Fresque ternie"] = {
1264767,
},
["Danse de Dryade"] = {
1264776,
},
["Pierre runique ancienne"] = {
1264779,
},
["Barbelures mortelles"] = {
1264781,
1264783,
},
["Fresque abandonnée"] = {
1264784,
},
["Flag Tracking Quest - 93560"] = {
1264785,
},
["Fresque oubliée"] = {
1264786,
},
["Parchemin entaillé"] = {
1264789,
},
["Regard de la wyverne"] = {
1264792,
},
["Sabot et lame"] = {
1264797,
},
["Channel: Hold Amani Skewer [DNT]"] = {
1264798,
},
["Death Knight Blood 12.0 Class Set 2pc"] = {
1264799,
},
["Death Knight Blood 12.0 Class Set 4pc"] = {
1264800,
},
["Death Knight Frost 12.0 Class Set 2pc"] = {
1264801,
},
["Death Knight Frost 12.0 Class Set 4pc"] = {
1264802,
1269322,
},
["Death Knight Unholy 12.0 Class Set 2pc"] = {
1264803,
},
["Death Knight Unholy 12.0 Class Set 4pc"] = {
1264804,
1271195,
},
["Demon Hunter Havoc 12.0 Class Set 2pc"] = {
1264805,
},
["Demon Hunter Havoc 12.0 Class Set 4pc"] = {
1264807,
},
["Demon Hunter Vengeance 12.0 Class Set 2pc"] = {
1264808,
},
["Demon Hunter Vengeance 12.0 Class Set 4pc"] = {
1264809,
},
["Druid Balance 12.0 Class Set 2pc"] = {
1264810,
},
["Druid Balance 12.0 Class Set 4pc"] = {
1264811,
},
["Druid Feral 12.0 Class Set 2pc"] = {
1264812,
},
["Druid Feral 12.0 Class Set 4pc"] = {
1264813,
},
["[DNT] Chest Looted Event"] = {
1264814,
},
["Druid Guardian 12.0 Class Set 2pc"] = {
1264815,
},
["Druid Guardian 12.0 Class Set 4pc"] = {
1264816,
},
["Druid Restoration 12.0 Class Set 2pc"] = {
1264817,
},
["Druid Restoration 12.0 Class Set 4pc"] = {
1264818,
},
["Evoker Augmentation 12.0 Class Set 2pc"] = {
1264819,
},
["Evoker Augmentation 12.0 Class Set 4pc"] = {
1264820,
},
["Evoker Devastation 12.0 Class Set 2pc"] = {
1264821,
},
["Evoker Devastation 12.0 Class Set 4pc"] = {
1264822,
},
["Evoker Preservation 12.0 Class Set 2pc"] = {
1264823,
},
["Evoker Preservation 12.0 Class Set 4pc"] = {
1264824,
},
["Hunter Beast Mastery 12.0 Class Set 2pc"] = {
1264825,
},
["Hunter Beast Mastery 12.0 Class Set 4pc"] = {
1264826,
},
["Hunter Marksmanship 12.0 Class Set 2pc"] = {
1264828,
},
["Hunter Marksmanship 12.0 Class Set 4pc"] = {
1264829,
},
["Hunter Beast Survival 12.0 Class Set 2pc"] = {
1264830,
},
["Hunter Beast Survival 12.0 Class Set 4pc"] = {
1264831,
},
["Mage Arcane 12.0 Class Set 2pc"] = {
1264832,
},
["Mage Arcane 12.0 Class Set 4pc"] = {
1264833,
},
["Mage Fire 12.0 Class Set 2pc"] = {
1264834,
},
["Mage Fire 12.0 Class Set 4pc"] = {
1264835,
},
["Mage Frost 12.0 Class Set 2pc"] = {
1264836,
},
["Mage Frost 12.0 Class Set 4pc"] = {
1264837,
},
["Monk Brewmaster 12.0 Class Set 2pc"] = {
1264838,
},
["Monk Brewmaster 12.0 Class Set 4pc"] = {
1264839,
},
["Monk Mistweaver 12.0 Class Set 2pc"] = {
1264840,
},
["Monk Mistweaver 12.0 Class Set 4pc"] = {
1264841,
},
["Monk Windwalker12.0 Class Set 2pc"] = {
1264842,
},
["Monk Windwalker12.0 Class Set 4pc"] = {
1264843,
},
["Paladin Holy 12.0 Class Set 2pc"] = {
1264844,
},
["Paladin Holy 12.0 Class Set 4pc"] = {
1264845,
},
["Paladin Protection 12.0 Class Set 2pc"] = {
1264846,
},
["Paladin Protection 12.0 Class Set 4pc"] = {
1264847,
},
["Paladin Retribution 12.0 Class Set 2pc"] = {
1264848,
},
["Paladin Retribution 12.0 Class Set 4pc"] = {
1264849,
},
["Priest Discipline 12.0 Class Set 2pc"] = {
1264850,
},
["Priest Discipline 12.0 Class Set 4pc"] = {
1264851,
},
["Priest Holy 12.0 Class Set 2pc"] = {
1264852,
},
["Priest Holy 12.0 Class Set 4pc"] = {
1264853,
},
["Priest Shadow 12.0 Class Set 2pc"] = {
1264854,
},
["Priest Shadow 12.0 Class Set 4pc"] = {
1264855,
},
["Rogue Assassination 12.0 Class Set 2pc"] = {
1264856,
},
["Rogue Assassination 12.0 Class Set 4pc"] = {
1264857,
},
["Rogue Outlaw 12.0 Class Set 2pc"] = {
1264858,
},
["Rogue Outlaw 12.0 Class Set 4pc"] = {
1264859,
},
["Rogue Subtlety 12.0 Class Set 2pc"] = {
1264860,
},
["Rogue Subtlety 12.0 Class Set 4pc"] = {
1264861,
},
["Shaman Elemental 12.0 Class Set 2pc"] = {
1264862,
},
["Shaman Elemental 12.0 Class Set 4pc"] = {
1264863,
},
["Shaman Enhancement 12.0 Class Set 2pc"] = {
1264864,
},
["Shaman Enhancement 12.0 Class Set 4pc"] = {
1264865,
},
["Shaman Restoration 12.0 Class Set 2pc"] = {
1264866,
},
["Shaman Restoration 12.0 Class Set 4pc"] = {
1264867,
},
["Récupérer un sac en papier kraft"] = {
1264868,
},
["Warlock Affliction 12.0 Class Set 2pc"] = {
1264869,
},
["Warlock Affliction 12.0 Class Set 4pc"] = {
1264870,
},
["Warlock Demonology 12.0 Class Set 2pc"] = {
1264871,
},
["Warlock Demonology 12.0 Class Set 4pc"] = {
1264872,
},
["Warlock Destruction 12.0 Class Set 2pc"] = {
1264873,
},
["Warlock Destruction 12.0 Class Set 4pc"] = {
1264874,
},
["Warrior Arms 12.0 Class Set 2pc"] = {
1264875,
},
["Warrior Arms 12.0 Class Set 4pc"] = {
1264876,
},
["Warrior Fury 12.0 Class Set 2pc"] = {
1264877,
},
["Warrior Fury 12.0 Class Set 4pc"] = {
1264878,
},
["Warrior Protection 12.0 Class Set 2pc"] = {
1264879,
},
["Warrior Protection 12.0 Class Set 4pc"] = {
1264880,
},
["Demon Hunter Devourer 12.0 Class Set 2pc"] = {
1264881,
},
["Demon Hunter Devourer 12.0 Class Set 4pc"] = {
1264882,
},
["Sauvetage d’Ani"] = {
1264883,
1264884,
1264893,
},
["Teinture noir d’obsidium"] = {
1264885,
},
["Teinture gris de Tornheim"] = {
1264886,
},
["Teinture gris lys crépusculaire"] = {
1264889,
},
["Teinture bleu de Zéphras"] = {
1264891,
},
["Teinture bleu de minuit"] = {
1264894,
},
["Teinture bleu marine de Nazjatar"] = {
1264895,
},
["Tenir le jouet"] = {
1264896,
},
["Étreinte du malheur"] = {
1264897,
1264898,
1264900,
1264906,
1320933,
},
["Esprit du fourré"] = {
1264899,
1264905,
1264911,
},
["Chakram du clair de lune"] = {
1264902,
1264946,
1264949,
1266081,
1266082,
},
["Tranchant radieux"] = {
1264903,
},
["Requiem du Crépuscule"] = {
1264904,
1266096,
},
["Retourner au village avec Ani"] = {
1264908,
},
["Clone (invocation)"] = {
1264910,
},
["Teinture bouleau ordinaire"] = {
1264912,
1277205,
},
["Teinture bouleau des hautes-terres"] = {
1264913,
1277204,
},
["Teinture marbre bien-né"] = {
1264914,
},
["[DNT] Dead Scar Notes"] = {
1264915,
},
["Teinture marron mesquite"] = {
1264916,
1277209,
},
["[DNT] Dath'Remar Plaque"] = {
1264917,
},
["[DNT] Profane Research"] = {
1264918,
},
["[DNT] Hawkstrider Husbandry"] = {
1264919,
},
["Teinture sombrebois"] = {
1264921,
1277215,
},
["[DNT]Void Gate"] = {
1264922,
},
["Teinture terre d’ombre pâle"] = {
1264924,
1277208,
},
["Prop Hunt - Tutorial Chair Demo 01"] = {
1264925,
},
["Teinture acajou"] = {
1264926,
1277206,
},
["Teinture bois de cœur"] = {
1264928,
1277210,
},
["[DNT] House Purchased with Tocho"] = {
1264932,
},
["[DNT] House Purchased with Lyssabel"] = {
1264935,
},
["Teinture or sombre"] = {
1264936,
1265111,
},
["Teinture marron terrestre"] = {
1264938,
},
["Teinture marron cuir de kodo"] = {
1264940,
},
["Teinture taupe de Vol’dun"] = {
1264942,
},
["Teinture rouille de Cabestan"] = {
1264944,
},
["Teinture marron grumegueule"] = {
1264945,
},
["Crescendo cosmique"] = {
1264948,
},
["Teinture terrestrine"] = {
1264950,
},
["Teinture cuivre"] = {
1264952,
1265114,
},
["Prop Hunt - Tutorial Chair Demo 02"] = {
1264953,
},
["Teinture bronze"] = {
1264954,
1265115,
},
["Teinture sable de Kalimdor"] = {
1264955,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy02.m2"] = {
1264956,
},
["Add Player Housing Reaction Dialog (DNT)"] = {
1264959,
1265023,
1270566,
1270575,
1270584,
1270596,
1270605,
1270607,
1270612,
1270613,
1270614,
1270615,
1274137,
1274143,
1274146,
1274149,
1274151,
1274154,
1274155,
1274157,
1274159,
1274162,
1275050,
1275538,
},
["Prop Hunt - Tutorial - Become a Chair 01"] = {
1264961,
},
["[DNT] Override Name"] = {
1264964,
1307591,
1320817,
1320818,
1320819,
1320820,
1320821,
1320822,
1320823,
},
["Commandement radieux"] = {
1264966,
1264969,
},
["Présence voilée"] = {
1264974,
},
["12.0.5 Event - Prop Hunt - Prop - Clipboard"] = {
1264977,
},
["Porte maléficieuse"] = {
1264979,
1264983,
1264984,
1264986,
1265316,
1265333,
1265335,
1265339,
},
["Miasme flétrissant"] = {
1264987,
1264989,
},
["Rôdeur mantelume neigepatte"] = {
1264988,
},
["Couteau écorcheur"] = {
1264990,
1265591,
},
["Inventivité"] = {
1264992,
1265701,
1265702,
1265703,
1265704,
1265705,
1265706,
1265707,
1265708,
},
["Ingéniosité"] = {
1264993,
1265692,
1265693,
1265694,
1265695,
1265696,
1265697,
1265698,
1265699,
1265700,
},
["Adresse"] = {
1264996,
1265728,
1265729,
1265730,
},
["Aplomb artisanal"] = {
1264998,
1265812,
},
["Perception"] = {
1265001,
1265724,
1265725,
1265726,
1265727,
},
["Fabrication multiple"] = {
1265004,
1265594,
1265599,
1265601,
1265602,
1265603,
1265604,
1265606,
1265607,
1265608,
},
["Compétence"] = {
1265005,
1265006,
1265683,
1265684,
1265685,
1265686,
1265687,
1265688,
1265690,
1265691,
1265716,
1265717,
1265718,
1265719,
1265732,
},
["[DNT] Sheet Music"] = {
1265007,
},
["Pas éclair"] = {
1265008,
},
["Prop Hunt - Tutorial - Become a Chair 02"] = {
1265010,
},
["Entaille explosive"] = {
1265012,
},
["Configuration interstitielle 02"] = {
1265017,
},
["Cantique cosmique"] = {
1265019,
},
["12.0.5 Event - Prop Hunt - Prop - Clipboard (Despawn)"] = {
1265022,
},
["Test Spell 5 [DNT]"] = {
1265024,
1328505,
},
["[DNT] Bridge Active"] = {
1265029,
},
["Récupérer des rouleaux de cuir de Tranchevent"] = {
1265031,
},
["Récupérer des cordes pendantes de Tranchevent"] = {
1265032,
},
["Récupérer des cordes suspendues nouées de Tranchevent"] = {
1265033,
},
["Récupérer des cordes suspendues à défenses de Tranchevent"] = {
1265034,
},
["Récupérer des cordes suspendues de Tranchevent"] = {
1265035,
},
["Récupérer des cordes suspendues décorées de Tranchevent"] = {
1265036,
},
["Récupérer des cordes suspendues légèrement décorées de Tranchevent"] = {
1265037,
},
["Tranchant affûté"] = {
1265052,
},
["Barrage des arcanes (Impact)"] = {
1265053,
},
["Teinture griffefer"] = {
1265077,
1265113,
},
["Teinture vert sauge-argent"] = {
1265078,
},
["Teinture vert d’Un’Goro"] = {
1265079,
},
["Teinture vert d’Âprefange"] = {
1265080,
},
["Teinture vert mousse de tombe"] = {
1265081,
},
["Teinture vert des Grisonnes"] = {
1265082,
},
["Teinture fuchsia de Raz-de-Néant"] = {
1265084,
},
["Teinture pourpre du Vide"] = {
1265085,
},
["Teinture lilas de Chantenuit"] = {
1265086,
},
["Teinture arquevin"] = {
1265087,
},
["Teinture améthyste de Baie-de-Lune"] = {
1265088,
},
["Teinture prune réprouvé"] = {
1265089,
},
["Teinture rouge de la Horde"] = {
1265091,
},
["Teinture rose gilnéen"] = {
1265092,
1265121,
},
["Teinture rouge vif mage royal"] = {
1265093,
1265122,
},
["Teinture noyer des Hinterlands"] = {
1265094,
},
["Teinture rouge pavot de pluie"] = {
1265097,
},
["Teinture émeraude du Rêve"] = {
1265098,
},
["Teinture tempête-d’acier"] = {
1265099,
1265116,
},
["Teinture acier kultirassien"] = {
1265100,
1265117,
},
["Teinture turquoise eaugure"] = {
1265101,
},
["Teinture pin"] = {
1265102,
1277200,
},
["Teinture ocre saint-chêne"] = {
1265103,
1277201,
},
["Teinture or zandalari"] = {
1265104,
1265119,
},
["Teinture laiton"] = {
1265105,
1265120,
},
["Teinture jaune furie-des-sables"] = {
1265106,
},
["Teinture jaune soleillette"] = {
1265107,
},
["[DNT] Decimus Flight Transform"] = {
1265108,
1265110,
},
["Teinture or des savanes"] = {
1265109,
},
["[DNT] Shadow Smoke Eyes"] = {
1265118,
},
["Déchiffrage de savoir obscur"] = {
1265125,
1265158,
1267051,
1267052,
1267053,
1267061,
1267062,
},
["Rameau d’essence épanouie"] = {
1265127,
},
["Deuxième tournée"] = {
1265129,
1265138,
1265141,
},
["Lynx de bataille"] = {
1265130,
1265134,
},
["Vaelailela"] = {
1265131,
1265139,
1265143,
1265146,
1280434,
},
["Vitesse drainée"] = {
1265132,
},
["Tonneau vide"] = {
1265133,
1265307,
1265351,
},
["Ponction arrachée"] = {
1265135,
},
["12.0 Delves - TwilightsBlade02 - V02 - Lever: Door Interact (Hufton)"] = {
1265136,
},
["Visiter la maison"] = {
1265142,
1271410,
1271411,
1271640,
},
["Ani Mounts Lynx [DNT]"] = {
1265149,
},
["Charge du soleil"] = {
1265151,
1265155,
1265163,
1265172,
1265192,
1265262,
1265292,
},
["Chevaucher le lynx"] = {
1265226,
},
["Traquenard féroce"] = {
1265305,
1265306,
1265308,
},
["Corne cendrée du gardien défunt"] = {
1265309,
1265311,
1265312,
1265313,
},
["Détonation aveuglante"] = {
1265317,
1265320,
},
["[DNT] Cosmetic Stun"] = {
1265318,
},
["État de noyétincelle"] = {
1265321,
1265322,
1265324,
},
["Bourbier du désespoir"] = {
1265325,
1265369,
},
["Épine fleurie"] = {
1265326,
},
["Aura désacralisée"] = {
1265327,
},
["[DNT] Cosmetic - Holding Drumstick"] = {
1265328,
},
["Bourbier désacralisé"] = {
1265329,
},
["Souffle d’Halazzi"] = {
1265330,
},
["Bouclier de l’arbre gardien"] = {
1265336,
1282103,
},
["[DNT] Open Door"] = {
1265340,
1285435,
1285437,
1285441,
1285505,
1289975,
1289991,
},
["[DNT] Orweyna Unsealing"] = {
1265341,
},
["Représailles de l’arbre gardien"] = {
1265342,
},
["[dnt] Player In Exal Area Maintain Aura"] = {
1265344,
},
["FX - Helpers - VoidSpire - 01 - Topper - Aura - EZ"] = {
1265345,
},
["[DNT] Cosmetic - Eaglette on Head"] = {
1265346,
},
["Lance de Russula"] = {
1265347,
},
["[DNT] Mages Arrive Vignette"] = {
1265348,
1265350,
},
["Puissance incontestable"] = {
1265353,
},
["Soif de rage"] = {
1265356,
1265403,
},
["Tuer ou être tué"] = {
1265361,
1265598,
1265600,
1265641,
1265645,
1265646,
},
["Rugissement sombre"] = {
1265362,
},
["[DNT] Cosmetic - Rummaging Through Objects"] = {
1265366,
1265367,
},
["Bourbier consacré"] = {
1265370,
},
["Aura consacrée"] = {
1265371,
},
["Holding a Rock [DNT]"] = {
1265372,
},
["Boss Timeline Preview Spell"] = {
1265377,
1265388,
1265390,
1265392,
1265394,
1265396,
},
["Fléau de flammes"] = {
1265378,
},
["Prise d’énergie"] = {
1265380,
1265383,
1265404,
1265405,
1265407,
1265408,
1279965,
1279966,
1287476,
1287483,
1300736,
1300737,
1300738,
},
["P’tit traqueur"] = {
1265397,
},
["Emerge [DNT]"] = {
1265411,
},
["Grace Period [DNT]"] = {
1265414,
},
["Start Conversations [DNT]"] = {
1265415,
},
["Boss Timeline Preview Spell Loop"] = {
1265417,
},
["Note de désespoir"] = {
1265418,
1265420,
1265469,
1265584,
},
["Notes de désespoir"] = {
1265419,
},
["Complainte du désespoir"] = {
1265421,
1265422,
1265424,
1265997,
1266638,
},
["Amplifier"] = {
1265423,
},
["Rayon discordant"] = {
1265426,
1265427,
1265463,
1265464,
1265468,
1265585,
1266478,
1266481,
1266490,
1267142,
1281376,
},
["Catalogage de véhicule"] = {
1265428,
},
["Teleport to Start (2.5s Delay) [DNT]"] = {
1265430,
1266094,
1284705,
},
["Teleport to Start (Instant) [DNT]"] = {
1265460,
1266309,
},
["KC: At or Above 50% Bar Fill - Conditional [DNT]"] = {
1265466,
},
["At or Above 50% Bar Fill - Tracker [DNT]"] = {
1265467,
},
["Lancer de fragment de pierre de vœu"] = {
1265476,
},
["Fureur d’Halazzi"] = {
1265479,
1301600,
},
["[DNT] Talking Head: ZA Scenario C3 S1"] = {
1265480,
},
["Soif de sang de la nature"] = {
1265481,
1265485,
},
["[DNT] Cancel Vehicle Aura"] = {
1265483,
},
["[DNT] Add \"Go Home\" Need"] = {
1265486,
},
["Écorchage d’esprit"] = {
1265488,
1265495,
1265496,
1265501,
},
["[DNT] Add \"Close Up Shop\" need / advert"] = {
1265489,
},
["Ricochet de la pierre de vœu"] = {
1265494,
},
["[DNT] Cosmetic - Ball & Chain (Inherit Alpha/Visuals)"] = {
1265498,
},
["[DNT] Force Reaction - Murlocs are Ambient"] = {
1265502,
},
["Chœur macabre"] = {
1265504,
1265505,
1265512,
1265519,
1265589,
1265689,
1267064,
1271666,
},
["[DNT] Attack Aura"] = {
1265507,
},
["Éclat malveillant"] = {
1265511,
},
["Boule de neige éternelle"] = {
1265517,
},
["Invocation de soutien"] = {
1265524,
},
["PH: Prop Hunt - 2 players"] = {
1265526,
},
["Conseil ingénieux"] = {
1265528,
},
["Récupération d’essence"] = {
1265533,
1265535,
1267126,
1267135,
1287718,
1309979,
},
["[DNT] Add Checker"] = {
1265536,
},
["Piégeage"] = {
1265538,
1265545,
1265552,
1265553,
1265554,
1265555,
},
["Bec flamboyant"] = {
1265539,
},
["Blessures noirâtres"] = {
1265540,
},
["Calvaire sans fin"] = {
1265543,
},
["Ruée prédatrice"] = {
1265544,
},
["Retour à Lune-d’Argent"] = {
1265546,
1289222,
},
["Frisson de sang"] = {
1265547,
},
["KC: Summoning Complete [DNT]"] = {
1265548,
},
["Au grand jour"] = {
1265549,
1265595,
},
["[DNT] Add Sit Advert"] = {
1265550,
},
["Voler la réserve"] = {
1265562,
},
["[DNT]Arcane Hands"] = {
1265564,
},
["Courage de vole-relique"] = {
1265565,
},
["Une âme sans repos"] = {
1265566,
},
["[DNT]Fire Orbs"] = {
1265567,
},
["[DNT] Dummy Aura, Bear"] = {
1265571,
},
["[DNT] Dummy Aura, Lynx"] = {
1265572,
},
["[DNT] Dummy Aura, Eagle"] = {
1265573,
},
["[DNT]Pyromancer Staff"] = {
1265576,
},
["[DNT] Brain Channel - Sleep Upper (5 mins/movement breaks)"] = {
1265592,
},
["[DNT] Brain Channel - Drink Coffee (5 mins/movement breaks)"] = {
1265596,
},
["Récupérer le visage d’Akil’zon, Loa de la victoire"] = {
1265622,
},
["Feux follets"] = {
1265624,
1265885,
},
["Brave des Couvegivres"] = {
1265630,
1265632,
1265633,
1265635,
1265637,
1265639,
1265640,
},
["[DNT] Void Portal Beam"] = {
1265638,
1265642,
1265643,
},
["Monologue étourdissant"] = {
1265644,
},
["Autel de renforcement"] = {
1265648,
1266357,
1277676,
},
["Aplomb d’artisanat en alchimie"] = {
1265667,
},
["Aplomb d’artisanat de la forge"] = {
1265668,
},
["Aplomb d’artisanat en enchantement"] = {
1265669,
},
["Aplomb d’artisanat en ingénierie"] = {
1265670,
},
["Aplomb d’artisanat en joaillerie"] = {
1265671,
},
["Aplomb d’artisanat de travail du cuir"] = {
1265672,
},
["Aplomb d’artisanat en calligraphie"] = {
1265673,
},
["Aplomb d’artisanat en couture"] = {
1265674,
},
["[DNT] Ooze Missile"] = {
1265747,
},
["[DNT] Advert: On The Roof"] = {
1265748,
},
["Summon: Nether Ray [DNT]"] = {
1265749,
1265752,
1266280,
1266281,
1266282,
1266283,
},
["[DNT] Sniping"] = {
1265750,
},
["[DNT] Brain Channel - Sweep Floor (short)"] = {
1265754,
},
["[DNT] Add \"To Sweep\" Need"] = {
1265755,
},
["[DNT] Move to Turret"] = {
1265758,
},
["Quitter le rituel"] = {
1265761,
},
["Credit Area Trigger Visual [DNT]"] = {
1265762,
},
["Progression racinaire"] = {
1265764,
},
["Braises de Nihilam"] = {
1265770,
1265772,
1265774,
},
["Un jardin (lum)éclatant"] = {
1265773,
},
["Yeux d’Anténorian"] = {
1265777,
},
["Immobilisation par le gel"] = {
1265778,
},
["Édit du sanctum : élimination"] = {
1265783,
},
["Faucon-pérégrin lumineux"] = {
1265784,
},
["Faucon-pérégrin émeraude"] = {
1265785,
},
["Passe-partout thalassien"] = {
1265786,
1265906,
},
["Curse of Exhaustion [NYI]"] = {
1265797,
},
["Chancre de faiblesse"] = {
1265799,
1271748,
1271798,
1271803,
},
["Voyage régulier"] = {
1265801,
1271712,
},
["Étoiles fracassantes"] = {
1265802,
},
["Gorefiend's Avarice [NYI]"] = {
1265803,
},
["Étoile fracassante"] = {
1265804,
},
["Plume ombreuse"] = {
1265805,
1265808,
1265809,
},
["Bénéficiaire infernal"] = {
1265810,
1272114,
},
["Aplomb d’artisanat en herboristerie"] = {
1265814,
},
["Aplomb d’artisanat en minage"] = {
1265815,
},
["Voile de mort amélioré"] = {
1265816,
},
["Aplomb d’artisanat en dépeçage"] = {
1265817,
},
["Bête vengeresse"] = {
1265818,
},
["Decrease Blessing by 1 [DNT]"] = {
1265821,
},
["[DNT] Void Power Credit - T1"] = {
1265824,
1265837,
},
["Salve stellaire"] = {
1265826,
},
["[DNT] Void Essence Tracker"] = {
1265827,
},
["Artères arcaniques"] = {
1265829,
},
["[DNT] Void Power Credit - T2"] = {
1265838,
1265846,
},
["[DNT] Flower Bloom Trigger"] = {
1265845,
},
["Effloraison"] = {
1265852,
},
["Renforcement d’autel"] = {
1265853,
},
["Fureur résonnante"] = {
1265855,
},
["[DNT] Summon Beach Chair"] = {
1265858,
},
["Résolution glaçante"] = {
1265859,
},
["Faim glaçante"] = {
1265860,
},
["Fossoyeur"] = {
1265861,
1265862,
1265863,
1265935,
1279356,
},
["[DNT] Kill Credit: Fallow Altar"] = {
1265865,
},
["Balayage d’azur"] = {
1265867,
1265871,
1265872,
1279796,
},
["Infusion de peste"] = {
1265869,
},
["[DNT] Altar Name Override"] = {
1265870,
},
["[DNT] Hover Anim Replacement"] = {
1265874,
},
["Horizontal Beam Cosmetic [DNT]"] = {
1265879,
},
["Écho de Sargeras"] = {
1265884,
1277879,
},
["[DNT] Inside Area Emberdawn"] = {
1265898,
},
["Suspension de démon"] = {
1265900,
},
["Poings ensorcelés"] = {
1265910,
1265912,
1265914,
},
["[dnt] Channel: Fire Beam to Target"] = {
1265917,
},
["Frappe crapuleuse"] = {
1265918,
},
["Cosmetic - Attack1H (Target Hit)"] = {
1265923,
},
["Esprit réapproprié"] = {
1265928,
},
["Esprit écorché"] = {
1265929,
},
["Balles dissimulées"] = {
1265931,
},
["[DNT] Combine"] = {
1265934,
},
["Enchantement de diversion"] = {
1265936,
},
["[dnt] Shadow Stuns Nearby Trolls"] = {
1265937,
},
["Vision de Nihilam"] = {
1265939,
},
["Entropie du Néant"] = {
1265941,
},
["Foulée florissante"] = {
1265942,
1265943,
},
["Telogrus Rift - Wrap Up [DNT]"] = {
1265944,
},
["Que règne la terreur"] = {
1265949,
},
["Bannière du savoir"] = {
1265951,
},
["Poudre puissante"] = {
1265952,
},
["Esprits déchaînés"] = {
1265958,
1265962,
1266022,
1266023,
1266027,
},
["Chevauche ou meurs !"] = {
1265959,
},
["Reprenez-vous !"] = {
1265965,
},
["Éveil de l’ancien du savoir"] = {
1265966,
},
["Diversion enchantée"] = {
1265967,
},
["Souvenir déformé"] = {
1265969,
},
["Lancer des ingrédients"] = {
1265970,
1265972,
},
["Armement impie"] = {
1265971,
},
["Choc de Nalorakk"] = {
1265974,
1266053,
1266054,
},
["Représailles enchantées"] = {
1265976,
},
["Destruction du trou"] = {
1265978,
},
["[DNT] Remove Need after 5 sec- Setup Shop"] = {
1265986,
},
["[DNT] Remove Need- Setup Shop"] = {
1265987,
},
["Conversation d’ouverture du portail de L’ura V2"] = {
1265988,
},
["Totem vaudou revitalisant"] = {
1265990,
},
["Puits d’essence"] = {
1265993,
},
["[DNT]L'ura's Shield"] = {
1265995,
},
["[DNT]Alleria Jump Charge"] = {
1265998,
},
["Vide siphonnant"] = {
1265999,
1266000,
},
["Symphonie de la Nuit éternelle"] = {
1266003,
1266004,
1266005,
1266006,
},
["[DNT] Altars Empowered"] = {
1266010,
},
["[DNT] Baby Grovecrawler Interact"] = {
1266018,
},
["Essaim d’alnidés"] = {
1266020,
1266025,
1266038,
1266074,
1266342,
1269347,
},
["[dnt] Missiles to targets"] = {
1266039,
1266264,
},
["Placer le noyau de wyrm gangrené"] = {
1266040,
},
["[DNT] Void Jelly Ping"] = {
1266041,
},
["Imprégnation de magie gangrenée"] = {
1266043,
1266052,
},
["12.0 Devourer - LLS - Q04a/Q04b - Start Event Send [DNT]"] = {
1266051,
},
["[DNT] Radooni - Spears"] = {
1266055,
},
["Traque et frappe"] = {
1266069,
},
["Racine de la guerre détruite"] = {
1266071,
},
["Modificateurs de récupération de points de vie"] = {
1266076,
},
["Bébé rampant des bosquets"] = {
1266080,
},
["Guerre en germe"] = {
1266087,
},
["[DNT] First Area Complete"] = {
1266093,
1284584,
},
["[DNT] Second Area Complete"] = {
1266095,
},
["[DNT] Trigger Convo for Unowned Plot"] = {
1266097,
},
["Rassurance…"] = {
1266098,
},
["Étoile le Dragon porte-bonheur"] = {
1266115,
},
["Portail de déplacement"] = {
1266117,
},
["[dnt] On approach start convo"] = {
1266118,
},
["[DNT] Spectral Slash Immunity"] = {
1266120,
},
["Éruption cuirassée"] = {
1266125,
},
["Commandement de minuit"] = {
1266126,
},
["[DNT] Phase Extension"] = {
1266136,
},
["Vitesse régénératrice"] = {
1266139,
},
["Cosmetic - Pandaren Drink PA Gourd - Sit Ground"] = {
1266140,
},
["Venin de vulnérabilité"] = {
1266142,
},
["Taillade opportune"] = {
1266143,
1280041,
},
["Manger de la soupe SANS BRUIT"] = {
1266144,
},
["Géli le wyrm luminescent"] = {
1266148,
},
["Abandon à la chasse"] = {
1266149,
},
["Malédiction d’inévitabilité"] = {
1266153,
1266154,
},
["[DNT] 20s to full Energy"] = {
1266157,
},
["Éveil de l’ancien de la guerre"] = {
1266161,
},
["Abandon à la guerre"] = {
1266172,
},
["Abandon à la flamme"] = {
1266173,
},
["Abandon à la victoire"] = {
1266174,
},
["[DNT] Loa Barrier Impact"] = {
1266177,
},
["Pangolin"] = {
1266184,
},
["[DNT] Lorewalking Teleport to Base - Elves End"] = {
1266187,
},
["Lynx"] = {
1266197,
},
["Choisir une pierre"] = {
1266205,
},
["Ravitaillement de combat"] = {
1266206,
1266215,
1266239,
},
["Récupérer une bibliothèque de Valdrakken"] = {
1266209,
},
["Drake-sang du gladiateur venimeux"] = {
1266211,
},
["Appel du Crépuscule"] = {
1266213,
},
["Évolution forcée"] = {
1266217,
1266218,
},
["[DNT] Teleport + Dissolve Cosmetic"] = {
1266225,
1272899,
},
["[DNT] HVT"] = {
1266228,
},
["Germes luméclat"] = {
1266230,
},
["[DNT] Flak Missile 01"] = {
1266233,
},
["Contrefaçon de bâton de mage"] = {
1266234,
},
["[DNT] Flak Missile 02"] = {
1266236,
},
["Cosmetic - Counterfeit Staff Spawn"] = {
1266237,
},
["Explosion de cargaison"] = {
1266241,
1266250,
1269261,
},
["[DNT] Flak Missile 03"] = {
1266242,
},
["Carpesol déplacée"] = {
1266243,
},
["[DNT] Third Area Complete"] = {
1266244,
},
["Fleurissement"] = {
1266247,
},
["Tortue cramoisie de bataille sauvage"] = {
1266248,
},
["Gravité faible"] = {
1266252,
},
["[DNT] Phantom Despawn Ping"] = {
1266256,
},
["Glaive des cieux"] = {
1266257,
1266591,
1266592,
},
["[DNT] Stormarion Supplies Cosmetic"] = {
1266258,
},
["12.0 Devourer - LLS - Q06 - Leona Returns Conversation + Scene"] = {
1266259,
},
["[DNT] Bubbles Jr Jump"] = {
1266260,
},
["Éveil de l’ancien protecteur"] = {
1266261,
},
["[DNT] Bubbles Trigger Stalker Aura"] = {
1266262,
},
["[DNT][No need sound]Shark edge glow"] = {
1266263,
},
["[DNT] Enemy Glow"] = {
1266265,
},
["[DNT] Summon Entity"] = {
1266266,
},
["[dnt] Shadow Channeling / Precast"] = {
1266269,
},
["Skybridge Air Defense (DNT)"] = {
1266276,
1266277,
1266279,
},
["[DNT] Summon Picker"] = {
1266278,
},
["[DNT] Entity"] = {
1266284,
},
["Courroux focalisé"] = {
1266296,
},
["Rogue Power Bar (Cosmetic)"] = {
1266297,
},
["[DNT][have water visual]Water"] = {
1266298,
},
["Inspiration fanatique"] = {
1266299,
},
["En proie au fanatisme"] = {
1266300,
},
["[dnt] Spell Barrier"] = {
1266310,
},
["[DNT] Bubbles Jr Teleport"] = {
1266311,
},
["[DNT][No visual] Inside land no Bite"] = {
1266312,
},
["Incendiaire"] = {
1266316,
1266618,
},
["[DNT]Alleria Blasts Door"] = {
1266317,
},
["Sans entrave"] = {
1266318,
},
["Assaut farouche"] = {
1266319,
1266321,
},
["Épines repoussantes"] = {
1266320,
1266322,
},
["Rung [DNT]"] = {
1266323,
},
["Divise-âme"] = {
1266330,
},
["Explosion du Vide résonnante"] = {
1266333,
1266338,
1266341,
},
["[DNT] Prop Hunt: Spellbreaker Outfit"] = {
1266335,
},
["Appropriation d’esprits"] = {
1266337,
1266848,
},
["Rupture de cheville"] = {
1266343,
},
["Maillet fongique"] = {
1266347,
},
["Esprit approprié"] = {
1266350,
},
["Bobines de singularité"] = {
1266351,
1266354,
1266355,
},
["[DNT] Prop Hunt: Remove  Outfit"] = {
1266356,
},
["[DNT] Prop Hunt: Spellbreaker Aura"] = {
1266360,
},
["The Cradle - Boundary Catcher - Caught 01 - Start of the Set [DNT]"] = {
1266361,
},
["The Cradle - Boundary Catcher - Caught 02 - Fade to White"] = {
1266362,
},
["The Cradle - Boundary Catcher - Caught 03 - Teleport [DNT]"] = {
1266363,
},
["[DNT] Prop Hunt: Mage-Hunter Aura"] = {
1266365,
},
["[DNT] Prop Hunt: Mage-Hunter Outfit"] = {
1266367,
},
["[DNT] Bubbles Splash"] = {
1266368,
},
["Aigle"] = {
1266371,
},
["[DNT] Prop Hunt: Arcane Ranger Aura"] = {
1266376,
},
["[DNT] Prop Hunt: Arcane Ranger Outfit"] = {
1266377,
},
["Vents de la Loa"] = {
1266379,
},
["[DNT] Bubbles Jr RP Event"] = {
1266384,
},
["Increase Ingredient Count by 1 + Roll Another Task [DNT]"] = {
1266385,
},
["Chasse aux crânes"] = {
1266390,
1266391,
1266396,
},
["AI Cast AoE 8 yd in front of caster"] = {
1266392,
},
["Feindre la mort permanent (désaturer, dissolution nécrotique)"] = {
1266393,
},
["Texte sacré"] = {
1266394,
},
["Livre de lois d’Anasterian"] = {
1266400,
1266410,
},
["Prise !"] = {
1266402,
1266409,
1266466,
1266506,
1266519,
1266525,
1277195,
1284127,
},
["Annulation du serment"] = {
1266405,
},
["Envol du temps"] = {
1266406,
1266411,
1266414,
1266415,
1266528,
1277281,
1277283,
1277286,
1277291,
},
["Embrasement du texte"] = {
1266407,
},
["[DNT]Cosmic LT Murloc powerful"] = {
1266408,
},
["[DNT] Conduit FX"] = {
1266418,
1266421,
1266432,
1266433,
},
["Reset Ingredient Count [DNT]"] = {
1266419,
},
["Complete Ingredients Task - Cast All [DNT]"] = {
1266420,
},
["Téléportation depuis la tour d’entraînement – Capture et furtivité"] = {
1266422,
},
["Voir le livre de lois d’Anasterian"] = {
1266423,
},
["Récupérer un gros tas de foin de ferme de Tranchevent"] = {
1266426,
},
["Récupérer un tas de foin de ferme de Tranchevent"] = {
1266427,
},
["Récupérer un petit tas de foin de ferme de Tranchevent"] = {
1266428,
},
["Téléportation vers la tour d’entraînement – Capture et furtivité"] = {
1266429,
},
["Increase Blessing by 5 [DNT]"] = {
1266434,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy07.m2"] = {
1266439,
},
["Récupérer le visage de Nalorakk, Loa de la guerre"] = {
1266440,
},
["Récupérer le visage d’Halazzi, Loa de la chasse"] = {
1266441,
},
["Récupérer le visage de Jan’alai, Loa du feu"] = {
1266442,
},
["Collect [DNT] [AUTOGEN] 12PH_Leg_6HU_BLACKSMITH_FORGE03.m2 - DUPLICATE do not use"] = {
1266443,
},
["Nova Test - KM"] = {
1266444,
},
["[DNT]Dissolve In"] = {
1266445,
},
["[DNT]Portal Visual"] = {
1266446,
},
["[DNT]Boss 2 Visual Channel"] = {
1266447,
1266448,
},
["Vide déchirant"] = {
1266449,
1266450,
1281549,
1281550,
1281551,
},
["[DNT]Void Hunter Death Missiles"] = {
1266452,
1266454,
1266455,
},
["[DNT] Ritual Circle Drawing - 02"] = {
1266458,
},
["[DNT] Ritual Circle Drawing - 03"] = {
1266460,
},
["[DNT] Ritual Circle Drawing 02"] = {
1266461,
},
["[DNT] Ritual Circle Drawing 03"] = {
1266462,
},
["[DNT] Ritual Circle Complete Visual"] = {
1266465,
},
["[DNT] Void Bombardment"] = {
1266469,
},
["Présentation de la couronne"] = {
1266470,
},
["Lance de flanquement"] = {
1266480,
1266485,
1267183,
1267186,
1267200,
},
["[DNT] Cosmetic Summoning"] = {
1266482,
},
["Invocation d’une monstruosité"] = {
1266486,
},
["Summoning Complete [DNT]"] = {
1266487,
},
["L’invocation"] = {
1266489,
},
["Ailes du courroux"] = {
1266493,
},
["Premier à entrer, dernier à sortir"] = {
1266497,
1266619,
},
["Blessing Increase to Taplist [DNT]"] = {
1266504,
},
["Œil de minuit"] = {
1266505,
},
["Œuf"] = {
1266507,
1290738,
},
["[dnt] Idago dressing"] = {
1266518,
},
["[DNT] Flag Decor Tracking"] = {
1266522,
},
["Brûlure de Loa"] = {
1266523,
},
["Vitesse du prédateur"] = {
1266524,
},
["Don de prescience du hasard"] = {
1266536,
},
["[DNT] Sniper Scope Visual"] = {
1266539,
1266540,
},
["Assortiment de prédateur kaheti"] = {
1266541,
},
["Puissance de l’ombre"] = {
1266544,
},
["12.0.5 Prop Hunt - Silvermoon SW - LFG NPC - Battlefield - (Group Finder LFG)"] = {
1266547,
},
["Apportez votre soutien à Ani… encore !"] = {
1266551,
},
["Plat de brochettes de drake"] = {
1266555,
},
["Cheer Ani On - O2 - EAB - [DNT]"] = {
1266556,
},
["PH: Prop Hunt - ANY players"] = {
1266557,
},
["Plat de personne affamée"] = {
1266560,
},
["Pile de raviolis de mushan"] = {
1266563,
},
["[DNT] Summon Sparring Partner"] = {
1266564,
1266588,
},
["Fonte de l’esprit"] = {
1266566,
},
["[DNT] Clear Hole 1"] = {
1266567,
},
["[DNT] Ping Past Amani"] = {
1266569,
},
["Averse de néant"] = {
1266570,
},
["[DNT] Clear Hole 2"] = {
1266575,
},
["[DNT] Clear Hole 3"] = {
1266576,
},
["Remplacement d’animation – marche forcée var. 1"] = {
1266577,
},
["Rasaile des nuées"] = {
1266579,
},
["Récupérer un brasero d’Élune"] = {
1266581,
},
["Récupérer une cage de collecte du cartel"] = {
1266582,
},
["Récupérer des étagères de taverne arathie"] = {
1266583,
},
["Récupérer une réplique du libram des morts"] = {
1266585,
},
["[DNT] Cancel Sparring Partner Aura"] = {
1266589,
},
["Linda la Chanceuse"] = {
1266590,
},
["Prop Hunt - Tutorial - Become a Chair 00"] = {
1266594,
},
["Disparition d’Âme-monde"] = {
1266596,
},
["[DNT] Zul'jan Speaks"] = {
1266601,
},
["Brûlure de Jan’alai"] = {
1266602,
},
["Danse de Fauchelaube"] = {
1266603,
1266607,
1266609,
},
["Housing - Camera (DNT)"] = {
1266605,
1266606,
},
["Serpent des vents"] = {
1266610,
},
["Ajout de fragments"] = {
1266611,
},
["Sans bénédiction"] = {
1266612,
},
["Aide d’Akil’zon"] = {
1266613,
},
["Pont de puissance"] = {
1266614,
},
["Aide de Jan’alai"] = {
1266615,
},
["Possession de dague"] = {
1266630,
1266635,
},
["[DNT] Zul'jan Clue"] = {
1266631,
},
["[DNT] Egg Clue"] = {
1266632,
},
["[DNT] Village Clue"] = {
1266633,
},
["[DNT] Create Dagger"] = {
1266634,
},
["[DNT] Push Loot and Raise Dagger"] = {
1266637,
},
["[DNT] Ping Child"] = {
1266639,
},
["Tir destructeur"] = {
1266643,
1266649,
},
["[DNT] Brain Channel - Standing, Inspecting, Thinking"] = {
1266645,
},
["[DNT] Brain Channel - Standing, Inspecting, Thinking (Short)"] = {
1266646,
},
["Noyau de Fulgarion de Maella"] = {
1266654,
},
["[DNT] Create Cores"] = {
1266655,
},
["[DNT] Void Mortar"] = {
1266657,
1266658,
1278083,
1278084,
},
["Prendre l’âme"] = {
1266673,
},
["Alimenter le rituel"] = {
1266674,
},
["Esprit oublié"] = {
1266679,
1266688,
},
["Essence rejetée d’Aln"] = {
1266687,
},
["Prop Hunt - Quest Choice - Spellbreaker"] = {
1266689,
},
["Œuf du Puits de soleil"] = {
1266695,
1266795,
1266798,
1266807,
1266880,
},
["[DNT] 11.2.7 Housing - Sound Squisher - Game Object - RTPC Aura"] = {
1266699,
1277476,
1282270,
},
["Persécuteur sanguin"] = {
1266700,
},
["Manifestation rejetée d’Aln"] = {
1266701,
},
["Raie-tempête liée par le Vide"] = {
1266702,
},
["Raie-tempête élevée en laboratoire"] = {
1266703,
},
["12.0 Delves - TwilightsBlade02 - V02 - Lever: Despawn Invis Wall (Hufton)"] = {
1266705,
},
["Corps hantés"] = {
1266706,
},
["Diversion d’entraînement enchantée révélée"] = {
1266707,
},
["Diversion d’entraînement enchantée"] = {
1266708,
},
["Masque rituel effrayant"] = {
1266709,
1266710,
1266730,
1266731,
},
["Déchirement miroir"] = {
1266713,
1269218,
1269220,
1271955,
1271956,
1282791,
},
["Sanctuaire silencieux"] = {
1266719,
1266720,
},
["Ciel dégagé"] = {
1266721,
},
["Récupérer une pile de trésors kobold"] = {
1266725,
},
["Récupérer une tablette runique maldraxxi"] = {
1266726,
},
["Récupérer un tas d’ordures gob-canique"] = {
1266727,
},
["Récupérer un pinceau rouge de Tranchevent"] = {
1266728,
},
["Récupérer un carré d’herbe sèche de Tranchevent"] = {
1266729,
},
["Spire d’immobilisation"] = {
1266733,
},
["Afflux serein"] = {
1266734,
1266735,
},
["Retour en salle d’attente (source)"] = {
1266737,
},
["Clarté vitale"] = {
1266748,
},
["[DNT] Carry Box"] = {
1266750,
},
["Applaudissements"] = {
1266754,
},
["Félicitations"] = {
1266755,
},
["Acclamations"] = {
1266756,
},
["Mélancolie"] = {
1266761,
},
["Assistant botaniste Lefeuillu"] = {
1266770,
},
["Épuisement spirituel"] = {
1266775,
},
["Imagerie du Vide"] = {
1266776,
},
["Equip Glaive - Leona as Trainer [DNT]"] = {
1266788,
},
["Charognards du Vide"] = {
1266796,
},
["À travers la gangrevigne"] = {
1266799,
},
["Iniquité d’Alzzin"] = {
1266803,
},
["Fruit du démon"] = {
1266805,
},
["Siphon de Lumière"] = {
1266808,
1266809,
1266810,
1266897,
},
["Mande-brume"] = {
1266811,
},
["RP Chat Bubble on Liadrin [DNT]"] = {
1266813,
},
["Butin reconverti"] = {
1266815,
1266817,
},
["Braver la mort"] = {
1266818,
},
["Notes mortelles"] = {
1266819,
},
["Concentration de Lumière"] = {
1266820,
1296952,
},
["Sanglier cloquanguille"] = {
1266826,
},
["Chisel Work [DNT]"] = {
1266829,
},
["Récupérer un paillasson de l’Alliance"] = {
1266832,
},
["Récupérer un paillasson de la Horde"] = {
1266833,
},
["Sporoptère perturbé"] = {
1266834,
},
["Infusion de Lumière du Vide"] = {
1266839,
},
["Hâter le destin"] = {
1266843,
1266844,
},
["Malédiction de Langue-Perçante"] = {
1266846,
},
["Decrease Blessing by 5 [DNT]"] = {
1266863,
},
["Ouverture avec une certaine appréhension…"] = {
1266864,
1266867,
},
["Récupérer un étal de marché sans-couronne"] = {
1266882,
},
["Ombres accablantes"] = {
1266883,
},
["Flammes de Loa"] = {
1266885,
1267031,
1267198,
1273042,
1273313,
1276197,
1276203,
},
["Récupérer la réplique miniature de la Porte des ténèbres"] = {
1266894,
},
["Saisie de trésors"] = {
1266895,
},
["Implosion stellaire"] = {
1266898,
1266903,
},
["Cristaux de l’aube"] = {
1266945,
},
["[DNT] Harmony"] = {
1266949,
},
["[DNT] Discord"] = {
1266950,
},
["[DNT] Cheat"] = {
1266951,
},
["[DNT] Begin"] = {
1266952,
},
["[DNT] Next"] = {
1266953,
1266954,
},
["Don de possibilités"] = {
1266962,
1279742,
},
["Don critique"] = {
1266965,
},
["Don de Hâte"] = {
1266966,
},
["[DNT] Secret"] = {
1266968,
},
["Don de Polyvalence"] = {
1266969,
},
["Don de pouvoir"] = {
1266972,
1279740,
1279753,
},
["Don de toute-puissance"] = {
1266974,
1279746,
},
["Vestige d’ombreflamme"] = {
1266976,
},
["Don de tempérance"] = {
1266977,
1279741,
},
["Persécuteur ténébreux"] = {
1266980,
},
["Tir arcanique"] = {
1266981,
},
["Cri fantomatique"] = {
1266989,
},
["Pseudocoquille arboricole"] = {
1266993,
},
["Salve sauvée"] = {
1266994,
1266996,
1266999,
1267000,
},
["Pseudocoquille chou"] = {
1266997,
},
["Tentacules explosifs"] = {
1267001,
1267013,
},
["Pseudocoquille lavande"] = {
1267002,
},
["Frappes de précision"] = {
1267003,
},
["Pseudocoquille ornée"] = {
1267004,
},
["[DNT] Razorgrin Hop"] = {
1267006,
},
["Au cœur de l’ombre"] = {
1267009,
1267012,
1267021,
},
["Ensemble : tenue de combat du Gardeterre"] = {
1267011,
},
["Potion Tray [DNT]"] = {
1267015,
},
["Totem de flux tempétueux"] = {
1267016,
1267068,
1267089,
1267093,
1267120,
1267745,
1267765,
},
["Bénédiction de Décimus"] = {
1267017,
},
["[DNT] Bonus Larg Material"] = {
1267022,
},
["[DNT] Necro Buff Visible"] = {
1267023,
},
["[DNT] Abandon Vehicle - Self"] = {
1267025,
},
["Appel du bosquet"] = {
1267029,
},
["Ténèbres aveuglantes"] = {
1267033,
},
["Don de vitalité"] = {
1267036,
1279745,
1279748,
1279750,
},
["[DNT] Large traveler trigger controller"] = {
1267037,
},
["Don de robustesse"] = {
1267038,
1279744,
1279751,
},
["Arsenal : clé de pillage perdue"] = {
1267040,
},
["Bénédiction cramoisie"] = {
1267041,
1272710,
},
["Arsenal : clé de pillage trouvée"] = {
1267043,
},
["Élan de zélote"] = {
1267047,
},
["Fidoficus"] = {
1267050,
},
["Conditional Emote - Wind Channel [DNT]"] = {
1267054,
},
["Bénédiction de sentinelle"] = {
1267055,
1267063,
1268669,
1272713,
},
["Ensemble : druidisme de l’ombreflamme"] = {
1267056,
},
["[DNT] [No Visual]Murloc move to point 01"] = {
1267069,
},
["[DNT] [No Visual]Murloc move to point 02"] = {
1267072,
},
["[DNT] [No Visual]Murloc move to point 03"] = {
1267074,
},
["[DNT] Health Bar Aura A"] = {
1267083,
},
["[DNT] [No Visual]Murloc move to point 04"] = {
1267084,
},
["Guillotine du Vide"] = {
1267085,
1267086,
1267087,
},
["Jeune mordeur frétillant"] = {
1267090,
},
["[DNT] Health Bar Aura A, Stack Decrease"] = {
1267092,
},
["Éclairer à la torche"] = {
1267094,
1267095,
},
["[DNT] Health Bar Aura B"] = {
1267101,
},
["[DNT] Health Bar Aura B, Stack Decrease"] = {
1267102,
},
["Pigment de teinture marron"] = {
1267108,
1269235,
},
["Conditional Emote - Loot [DNT]"] = {
1267116,
},
["Souffle de Jan’alai"] = {
1267123,
1269342,
1273039,
1273040,
1275803,
1275804,
1281692,
1281693,
1286857,
1288219,
1288314,
1306269,
1308728,
1308824,
1310951,
},
["Parasite de taille inhabituelle"] = {
1267125,
},
["Uplift Spirit - Ping Whirlwind [DNT]"] = {
1267128,
},
["Élever l’esprit"] = {
1267129,
},
["Élévation de l’esprit"] = {
1267131,
},
["Suppression [DNT]"] = {
1267132,
},
["Heurtoir funeste"] = {
1267136,
1267137,
1267138,
},
["Uplifted Spirit Name Override [DNT]"] = {
1267144,
},
["Uplifting Spirit Jump to Dest [DNT]"] = {
1267147,
},
["[DNT] Teleporting"] = {
1267148,
1267153,
1267156,
},
["Stationnement"] = {
1267149,
},
["[DNT] Summon Bunny"] = {
1267150,
},
["PLACEHOLDER"] = {
1267157,
},
["Frappes nécrotiques"] = {
1267161,
1307112,
},
["Mycéfleur"] = {
1267162,
1267173,
1267185,
1267188,
1267197,
1267223,
1269271,
1270086,
1270089,
1277383,
1286094,
1286097,
1286318,
1286320,
},
["[DNT] Dissolve In/Out"] = {
1267175,
1285199,
},
["Event Push + Visual [DNT]"] = {
1267177,
},
["Ombre frétillante"] = {
1267178,
1267180,
1267181,
1267184,
},
["[dnt] A Voice Inside: Voidcaster Ping Cosmo Corpses"] = {
1267179,
},
["Stylet toxique"] = {
1267182,
},
["[DNT] Randomizer: Set 3 DataElements"] = {
1267187,
},
["[DNT]Shock cosmic Anim"] = {
1267190,
},
["Carnage de griffe-du-Vide"] = {
1267191,
1267195,
1267196,
},
["Gloire de l’avant-garde"] = {
1267203,
1267211,
1267215,
1267228,
1269142,
1269175,
1307639,
},
["Boitillement"] = {
1267205,
1267213,
1267226,
1300938,
},
["Frappe venue d’en haut"] = {
1267206,
},
["Doigts prestes"] = {
1267210,
},
["Uplifted Spirit Apply Area Trigger [DNT]"] = {
1267214,
},
["Expulsion d’anguilles"] = {
1267217,
},
["Spormilian"] = {
1267219,
},
["Détection du danger"] = {
1267220,
},
["Anguille hurlante"] = {
1267221,
},
["[DNT]Shark eat the murloc"] = {
1267310,
},
["Récupérer un chandelier en cristal draeneï"] = {
1267636,
},
["Frappes en miroir"] = {
1267744,
1267816,
},
["Tentation croissante"] = {
1268058,
},
["Clear all Tasks [DNT]"] = {
1268366,
},
["Increase Blessing by 10 [DNT]"] = {
1268404,
},
["Récupérer un tapis cosmique ouvragé"] = {
1268653,
},
["Récupérer un tapis moelleux de Telogrus"] = {
1268654,
},
["Collect [DNT] [AUTOGEN] 12VE_VoidElf_Decor_Rugs03.m2"] = {
1268655,
},
["Récupérer une pierre de faille"] = {
1268656,
},
["Récupérer une source entropique"] = {
1268657,
},
["Récupérer des conservateurs haranir"] = {
1268658,
},
["Rafale de tirs"] = {
1268660,
1269076,
1269078,
},
["Pigment de teinture noire"] = {
1268662,
1269228,
},
["Renouveau enragé"] = {
1268663,
},
["Projecteur de pigments"] = {
1268664,
1268675,
1268683,
},
["[DNT] Locked"] = {
1268665,
},
["Défilement de pigments"] = {
1268668,
},
["Halo de sentinelle"] = {
1268672,
},
["[DNT] Collision Sphere"] = {
1268676,
},
["Bénédiction voilée"] = {
1268677,
1268680,
1268681,
1268682,
1272711,
},
["[DNT] Wagon Seats"] = {
1268685,
},
["Sporbie"] = {
1268686,
},
["Dominus menaçant"] = {
1268687,
},
["Mordiver"] = {
1268690,
},
["[DNT] Decay Ent Cosmetic Belch"] = {
1268692,
1268694,
},
["Tikah’zoïde"] = {
1268693,
},
["TakTik"] = {
1268696,
},
["[DNT] Double Charge Template"] = {
1268697,
1268714,
1268744,
1269080,
},
["Ziorg’pharon"] = {
1268698,
},
["Tempête d’alnidés"] = {
1268699,
1268731,
1268741,
1268898,
1268933,
1268986,
1269338,
1279971,
1279972,
1279973,
1283713,
1283716,
1283717,
1283993,
},
["Aide de Zul’jarra"] = {
1268700,
},
["[DNT][No Visual]Check all adds die or not"] = {
1268701,
},
["Lapin maléficié"] = {
1268704,
},
["Appel magistral"] = {
1268705,
},
["[DNT] Enter Public Transit vehicle"] = {
1268706,
},
["Yeux démoniaques"] = {
1268709,
1269643,
},
["Obscurité insidieuse"] = {
1268711,
},
["Yeux de l’esprit"] = {
1268716,
1269879,
},
["Étoile perdue"] = {
1268718,
},
["Task Complete - TT01 [DNT]"] = {
1268747,
},
["Péril"] = {
1268749,
},
["Pyjama kobold rose à la bougie"] = {
1268750,
},
["Soul Power Begins to Accumulate [DNT]"] = {
1268752,
},
["Pyjama kobold bleu à la bougie"] = {
1268755,
},
["Pyjama kobold brun à la bougie"] = {
1268756,
},
["Spirit Explosion and Projectile Send [DNT]"] = {
1268760,
},
["Pyjama kobold beige à la bougie"] = {
1268764,
},
["Spirit Missile - Cosmetic"] = {
1268766,
},
["Pigment de teinture blanche"] = {
1268770,
1269227,
},
["[DNT] The Pale Eye VFX"] = {
1268771,
},
["Lien à l’ombre"] = {
1268772,
},
["Plateforme de saut fongique de poche"] = {
1268782,
},
["[DNT] Void Supplies Cosmetic"] = {
1268783,
},
["Canalisation de force"] = {
1268784,
},
["Arrêter les œufs"] = {
1268806,
},
["Élixir de l’empereur"] = {
1268807,
},
["Déchiqueteur de vagues gobelin fantastique"] = {
1268809,
},
["[DNT] Prop Hunt - Barker Transform - Chair"] = {
1268811,
},
["[dnt] Void Precast and Missiles"] = {
1268814,
},
["[DNT] Egg Shell"] = {
1268816,
},
["Coalescence brumeuse"] = {
1268817,
},
["[dnt] 12.0 Z4 - Local 07 - Q03 - Periodic Missiles"] = {
1268820,
},
["(DNT) World Quests and Capstones"] = {
1268823,
},
["Skywall [DNT]"] = {
1268824,
},
["Personnalisation érédar"] = {
1268825,
},
["Trempe"] = {
1268828,
},
["Races alliées"] = {
1268829,
},
["(DNT) Arcantina"] = {
1268830,
},
["Ensemble : atours d’érudition draconique en parfait état"] = {
1268831,
},
["Ballista Visual (DNT)"] = {
1268833,
},
["(DNT) Housing"] = {
1268834,
},
["Ensemble : atours du songe d’une nuit d’hiver"] = {
1268835,
},
["[DNT] Destroy Weapon Cosmetic"] = {
1268836,
},
["Répulsion du bouclier de Vide"] = {
1268837,
},
["Récupérer un tapis en fourrure sin’dorei estampé"] = {
1268842,
},
["Récupérer un balai ensorcelé"] = {
1268843,
},
["Récupérer une enclume dorée de Lune-d’Argent"] = {
1268844,
},
["Récupérer un marteau d’artisanat ouvragé"] = {
1268845,
},
["Récupérer une sphère armillaire de foyer"] = {
1268846,
1280666,
},
["Récupérer un sablier sin’dorei brillant"] = {
1268847,
},
["Récupérer une source d’eau scintillante"] = {
1268848,
},
["Récupérer un portemanteau ornemental de Lune-d’Argent"] = {
1268849,
},
["Récupérer un portemanteau doré de Lune-d’Argent"] = {
1268850,
},
["Récupérer une pioche sin’dorei animée"] = {
1268851,
},
["Récupérer un marteau sin’dorei animé"] = {
1268852,
},
["Récupérer une enclume ren’dorei"] = {
1268853,
},
["Récupérer une sphère armillaire ren’dorei ténébreuse"] = {
1268855,
},
["Récupérer un encrier du Vide sombre"] = {
1268856,
},
["Récupérer un cendrier du Vide cosmique"] = {
1268857,
},
["Récupérer un tome flottant touché par le Vide"] = {
1268858,
},
["Récupérer un mire-étoiles ren’dorei"] = {
1268859,
},
["Récupérer une table elfe du Vide"] = {
1268860,
},
["Récupérer une table ronde elfe du Vide"] = {
1268861,
},
["Récupérer un dépôt postal ren’dorei"] = {
1268862,
},
["Récupérer une harpe de phénix brillante"] = {
1268863,
},
["Récupérer un tome envoûté de magie thalassienne"] = {
1268864,
},
["Récupérer une lyre sin’dorei ornée de joyaux"] = {
1268865,
},
["Récupérer une bouilloire cosmique"] = {
1268866,
},
["Récupérer un calice cosmique"] = {
1268867,
},
["Ralentissement amélioré"] = {
1268868,
},
["[DNT] Destroy PortalCosmetic"] = {
1268869,
},
["[DNT] Trigger Blocker"] = {
1268872,
},
["[DNT] Precast Initiated Post-Cast Idle"] = {
1268874,
},
["[DNT] Memory 01 Active"] = {
1268878,
},
["Défi au destin amélioré"] = {
1268881,
},
["[DNT] Kill Credit - Recharging Totem"] = {
1268882,
},
["Ensemble : espauliers tranchécaille"] = {
1268883,
},
["Avarice manifestée"] = {
1268884,
1269050,
},
["KCP: Collect Tools [DNT]"] = {
1268888,
},
["Réceptacle partagé"] = {
1268889,
},
["Odeur du Vide"] = {
1268891,
},
["KCP: Collect Spare Wood [DNT]"] = {
1268893,
},
["Traction de fournitures"] = {
1268895,
1268923,
},
["[DNT] Kill Credit - Conversation"] = {
1268899,
},
["[DNT] Cosmetic Flamethrower Ready"] = {
1268910,
},
["[DNT] Memory 02 Active"] = {
1268912,
},
["[DNT] Memory 03 Active"] = {
1268914,
},
["[DNT] Memory 04 Active"] = {
1268915,
},
["Golem arcanique d’archéologue"] = {
1268919,
},
["Défenseur arcanique de Lune-d’Argent"] = {
1268924,
},
["Gardien arcanique elfe"] = {
1268926,
},
["Pylône du Vide"] = {
1268928,
},
["Hurlement cosmique"] = {
1268948,
1270341,
},
["Assemblage arcanovide"] = {
1268949,
},
["Prélassement crépusculaire"] = {
1268950,
},
["Aura visuelle fissurée"] = {
1268951,
},
["Traction de fournitures terminée"] = {
1268962,
},
["[DNT] Summon Dancer"] = {
1268966,
1268967,
},
["Peau"] = {
1268971,
1268972,
1268976,
1268977,
},
["[DNT] Hide Helm"] = {
1268980,
1268981,
},
["Pigment de teinture bleue"] = {
1268984,
1269226,
},
["Pigment de teinture verte"] = {
1268985,
1269230,
},
["Pigment de teinture jaune"] = {
1268989,
1269234,
},
["Ensemble : garde-épaules en drakolithe"] = {
1268990,
},
["[DNT] Ping Big Mon"] = {
1268991,
},
["Pigment de teinture orange"] = {
1268993,
1269233,
},
["Nourriture du Vide"] = {
1268996,
},
["Pigment de teinture rouge"] = {
1268998,
1269229,
},
["Pigment de teinture turquoise"] = {
1268999,
1269232,
},
["[DNT] Egg Aura"] = {
1269000,
},
["Sac sans fond de chaînes de Chantevide"] = {
1269001,
},
["[DNT] Kill Credit to Pilot"] = {
1269004,
},
["Chevaucher jusqu’à l’île aux Crochets"] = {
1269005,
1269051,
1269053,
1269065,
},
["[DNT] Put up the tent"] = {
1269006,
},
["Entrer dans les flammes"] = {
1269007,
},
["Récupérer une table haranir simple"] = {
1269008,
},
["Récupérer un feu de camp de flambe-racine"] = {
1269009,
},
["Récupérer un coussin de salon luxueux de Lune-d’Argent"] = {
1269010,
},
["Récupérer un lit moelleux de Lune-d’Argent"] = {
1269011,
},
["Récupérer un oreiller élégant de Lune-d’Argent"] = {
1269012,
},
["Récupérer une étagère simple sin’dorei"] = {
1269013,
},
["Récupérer des étagères murales simples"] = {
1269014,
},
["Récupérer un livre doré des Chants éternels"] = {
1269015,
},
["Collecter un parchemin sin’dorei ouvert"] = {
1269016,
},
["Récupérer des rideaux de Lune-d’Argent"] = {
1269018,
},
["Récupérer un tapis raccommodé haranir"] = {
1269019,
},
["Récupérer un parchemin sauvage suspendu"] = {
1269020,
},
["Récupérer un orbe de distorsion ren’dorei"] = {
1269021,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_Rug01.m2"] = {
1269022,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_CampFire01.m2"] = {
1269023,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_CampFire_Unlit01.m2"] = {
1269024,
},
["Récupérer une forge à énergie fumante"] = {
1269025,
},
["Récupérer un trône elfe du Vide"] = {
1269026,
},
["Récupérer un tabouret elfe du Vide"] = {
1269027,
},
["Récupérer une lanterne flottante elfe du Vide"] = {
1269028,
},
["Récupérer un piédestal de rituel tourbillonnant"] = {
1269029,
},
["Récupérer une sacoche de selle d’arpenteur du Vide"] = {
1269030,
},
["Récupérer un fût ren’dorei robuste"] = {
1269031,
},
["Récupérer une réplique de fresque haranir"] = {
1269032,
},
["Récupérer une pierre runique d’Harandar"] = {
1269033,
},
["Récupérer une plume de phénix sin’dorei"] = {
1269034,
},
["Récupérer un calame de composition animée"] = {
1269035,
},
["Récupérer un prototype de fabrication ren’dorei"] = {
1269036,
},
["Récupérer un projecteur de Vide ren’dorei"] = {
1269037,
},
["Régurgitation de rejetons"] = {
1269038,
1269040,
},
["Armes imprégnées de Vide"] = {
1269041,
},
["Âme démoniaque manifestée"] = {
1269042,
},
["Récupérer une réplique de la forge de la Montagne rugissante"] = {
1269043,
},
["Kit des forestiers des arcanes"] = {
1269046,
},
["Ragoût vilebranche copieux"] = {
1269056,
1269118,
},
["Pigment de teinture violette"] = {
1269057,
1269231,
},
["[DNT] Glow FX"] = {
1269068,
},
["Bénédiction de la seconde chance"] = {
1269069,
1269073,
1269074,
1269291,
},
["[DNT] Village Aura"] = {
1269070,
},
["[DNT] Vulpera Squad Spawner Spell"] = {
1269075,
},
["Decrease Blessing by 10 [DNT]"] = {
1269077,
},
["[DNT] Bombing Jelly Ping"] = {
1269082,
},
["[DNT] Bombing Jellyfish Death"] = {
1269084,
},
["[DNT] Double Charge Generic"] = {
1269113,
1269114,
},
["[DNT] Notes Aura"] = {
1269116,
},
["Collecter une pièce NomPièce"] = {
1269117,
},
["[dnt] Boss holds elves in stun during combat"] = {
1269122,
},
["Collecter un style de mur ThèmeMaison"] = {
1269124,
},
["[DNT] Metal Orbit"] = {
1269130,
},
["[DNT] Teleport to Fall-Return"] = {
1269134,
},
["Griffes à venin"] = {
1269136,
},
["Drain."] = {
1269141,
},
["Collecter un matériau de mur TextureComposantPièce"] = {
1269149,
},
["[DNT] Highlight Aura | Quest 93668 - Obj 467126"] = {
1269153,
},
["[dnt] Void Strangles Boss Elves"] = {
1269154,
},
["[dnt] Missiles from targets"] = {
1269156,
},
["Rancœur naturelle"] = {
1269158,
},
["[dnt] Elves self-cast combat stun"] = {
1269165,
},
["[DNT] Prop Hunt - Barker Transform - Chest"] = {
1269176,
},
["[DNT] Prop Hunt - Barker Transform - Brazier"] = {
1269180,
},
["Spectéropode"] = {
1269181,
},
["[DNT] Prop Hunt - Barker Transform - Easel"] = {
1269182,
},
["[DNT] Prop Hunt - Barker Transform - Harp"] = {
1269184,
},
["Déformation"] = {
1269186,
},
["[DNT] Prop Hunt - Barker Transform - Stool"] = {
1269189,
},
["Chute abyssale"] = {
1269190,
1269193,
},
["[DNT] Loa Blessing - Player Choice - ALPHA"] = {
1269191,
},
["[DNT] Prop Hunt - Barker Transform - Planter [Floating Green]"] = {
1269194,
},
["[DNT] Cancel Egg Aura"] = {
1269195,
},
["Necro Burst [DNT]"] = {
1269197,
},
["[DNT] Prop Hunt - Barker Transform - Bench"] = {
1269198,
},
["Récupérer une lampe flottante kyriane"] = {
1269200,
},
["Récupérer le guide complet des bandelettes k’areshi, vol. 11"] = {
1269201,
},
["Récupérer un projecteur à holo-cristaux k’areshi"] = {
1269202,
},
["Récupérer un brûle-encens k’areshi"] = {
1269203,
},
["Récupérer une balance du Serment"] = {
1269204,
},
["[DNT] Shadow Portal"] = {
1269206,
},
["Bang de livraison de campagne de quêtes"] = {
1269208,
},
["[DNT] Shadow Portal - State"] = {
1269213,
},
["Baume de racines"] = {
1269219,
},
["Toucher démonial"] = {
1269221,
},
["Collecter ComposantExtérieur"] = {
1269237,
},
["AI Brain - Twilights Blade - Spell Visual: ChannelCastDirected [both hands] (Hufton)"] = {
1269269,
},
["Claquevigne vicieuse"] = {
1269273,
},
["Pas gangrenés"] = {
1269276,
1269284,
},
["Claquevigne féroce"] = {
1269277,
},
["Claquevigne sanguine"] = {
1269279,
},
["Claquevigne sauvage"] = {
1269280,
},
["Un Vide de curiosité insatiable"] = {
1269281,
1269994,
},
["[DNT] In Proximity Trigger"] = {
1269288,
},
["PH: Prop Hunt - Battlefield - 2 players (1v1)"] = {
1269292,
},
["Invocation d’un chien de gangregarde"] = {
1269298,
},
["Frappes renforcées"] = {
1269300,
},
["[DNT] Light Orb"] = {
1269303,
},
["Maîtrise du combat"] = {
1269306,
1269307,
1269314,
1269391,
1269394,
},
["Berserker frénétique"] = {
1269308,
1269309,
1269310,
},
["Réanimation de victimes"] = {
1269317,
1269318,
1269319,
},
["Kit de Bond de dissipation"] = {
1269320,
},
["Kit de Vélocité"] = {
1269321,
},
["Kit de Champ d’annulation"] = {
1269324,
},
["Kit de Marche-faille"] = {
1269326,
},
["Kit de Sentinelle mécanique"] = {
1269328,
},
["[DNT] Glow"] = {
1269329,
},
["Kit de Camouflage"] = {
1269331,
},
["Mandragore grincheuse"] = {
1269346,
},
["Anim Replacement - New Drunk (No Run)"] = {
1269348,
},
["Mandragore dodue"] = {
1269350,
},
["Mandragore endormie"] = {
1269356,
1300722,
},
["Protection de Zul’jan"] = {
1269357,
},
["Mandragore stridente"] = {
1269358,
},
["Survoltage"] = {
1269360,
},
["Gortham"] = {
1269361,
},
["[DNT] Cancel Flamethrower Aura"] = {
1269363,
},
["Voie prophétique"] = {
1269364,
},
["Ronces perçantes"] = {
1269369,
},
["Archmage Lan'dalock Random Emote - Laugh [DNT]"] = {
1269370,
},
["Archmage Lan'dalock Random Emote - No [DNT]"] = {
1269371,
},
["Archmage Lan'dalock Random Emote - Point [DNT]"] = {
1269372,
},
["Archmage Lan'dalock Random Emote - Question [DNT]"] = {
1269373,
},
["Archmage Lan'dalock Random Emote - Talk [DNT]"] = {
1269374,
},
["Archmage Lan'dalock Random Emote - Yes [DNT]"] = {
1269375,
},
["Esprit de chasse"] = {
1269377,
},
["Fin du temple"] = {
1269390,
},
["[DNT] Tutorial Seeker Statue with Quest Highlight"] = {
1269392,
},
["[DNT]Blood Pool Visual Aura"] = {
1269393,
},
["Fracassement du cosmos"] = {
1269397,
1269398,
1269399,
1269405,
},
["Set Flag [DNT]"] = {
1269400,
1327854,
},
["[DNT] Zul'jan at Temple"] = {
1269402,
},
["Unset Flag [DNT]"] = {
1269403,
1285758,
},
["Interrogatoire nécromantique"] = {
1269407,
1279241,
1300856,
},
["Éjection ombreuse"] = {
1269408,
1270212,
1272074,
1286735,
1286736,
1286737,
},
["Ténacité des Shul’ka"] = {
1269409,
},
["Puissance de l’offensive du Puits de soleil"] = {
1269410,
},
["Bannière sanctifiée"] = {
1269411,
1269412,
1269416,
},
["[DNT] Paladin healing effort"] = {
1269414,
},
["Invocation d’élite du Vide"] = {
1269415,
},
["[DNT]Boss 3 Caster LT RP Spell"] = {
1269418,
},
["Récupérer une petite lampe de Telogrus"] = {
1269419,
},
["Récupérer un banc de repos en bronze"] = {
1269420,
},
["[DNT] Passenger Count"] = {
1269421,
},
["[DNT] Lower Passenger Count"] = {
1269422,
},
["[DNT] Accepting Passengers at Stop"] = {
1269423,
},
["[DNT] Head Empty"] = {
1269424,
1319195,
},
["[DNT] Reached Stop Ping"] = {
1269425,
},
["Acheminement ingénieux"] = {
1269426,
},
["Collecteur de fabrication multiple"] = {
1269427,
},
["Identité inventive"] = {
1269429,
},
["Perforation de crochet"] = {
1269430,
1279582,
1279799,
1280045,
1287459,
1287637,
},
["[DNT] I'm Busy (Manual Cancel)"] = {
1269431,
},
["[DNT] Liadrin Departs"] = {
1269432,
},
["Nécromancie récente"] = {
1269435,
},
["[DNT] Recently Traveled"] = {
1269437,
},
["Ping Dead Hexxer [DNT]"] = {
1269438,
},
["Interrogate Hexxer A [DNT]"] = {
1269439,
},
["[DNT] Akil'zon complete"] = {
1269440,
},
["KC: Hexxer Interrogated [DNT]"] = {
1269441,
},
["Trahison soudaine"] = {
1269442,
},
["Racines étranglantes"] = {
1269443,
},
["Interrogate Hexxer B [DNT]"] = {
1269444,
},
["Interrogate Hexxer C [DNT]"] = {
1269445,
},
["[DNT] Jan'alai complete"] = {
1269446,
},
["[DNT] Tent is Up"] = {
1269448,
},
["[DNT] Take down the tent"] = {
1269449,
},
["Registre d’artisanat"] = {
1269450,
},
["Bricolage utile de mentor"] = {
1269451,
},
["Étoile dorée du Consortium d’artisanat"] = {
1269452,
},
["Ligne efflorescente échouée"] = {
1269453,
},
["Ligne efflorescente fragile"] = {
1269454,
},
["Ligne efflorescente de pêche"] = {
1269455,
},
["Ligne étincelante échouée"] = {
1269458,
},
["Ligne étincelante fragile"] = {
1269459,
},
["Ligne étincelante de pêche"] = {
1269460,
},
["[DNT] Stop It"] = {
1269461,
},
["[DNT] Cancel Tokka  Aura"] = {
1269463,
},
["Grande ligne de pêche de Midnight"] = {
1269472,
1269474,
1269475,
},
["[DNT] Wagon Bot Aura (Razorwind Shores)"] = {
1269481,
},
["Canalisation : rayon nécrotique vers cible"] = {
1269482,
},
["Cleanup After Cutscene EKK ZAK [DNT]"] = {
1269483,
},
["Play Scene EKK ZAK [DNT]"] = {
1269484,
},
["Passée à tabac"] = {
1269486,
},
["Eau bleue, ciel azur"] = {
1269487,
1275730,
},
["Post Teleport Actions [DNT]"] = {
1269490,
},
["KCP: Rootway Taken [DNT]"] = {
1269493,
1284457,
},
["Totem des Pitons-du-Tonnerre"] = {
1269495,
},
["Chandelier en cristal draeneï"] = {
1269496,
},
["Épouvantotem de la tribu Tombeneige"] = {
1269499,
},
["Clôture orque"] = {
1269500,
},
["Piquet orc"] = {
1269501,
},
["Lampe flottante kyriane"] = {
1269502,
},
["Tablette runique maldraxxi"] = {
1269504,
},
["Potion verte gilnéenne"] = {
1269506,
},
["[DNT] Malignant Portal"] = {
1269511,
1269513,
1269514,
1269515,
},
["Appel des âmes perdues"] = {
1269512,
},
["Énorme piège givrant"] = {
1269519,
1269520,
},
["Carte gilnéenne"] = {
1269534,
},
["P’tit stellopode"] = {
1269535,
},
["Boîte aux lettres gilnéenne"] = {
1269540,
},
["Amélioration Métamorphose supérieure"] = {
1269541,
},
["Amélioration Création de diversion"] = {
1269542,
},
["Amélioration Pulsation eccentromagique"] = {
1269543,
},
["Esuritus"] = {
1269547,
},
["Mosaïque du Crépuscule en écailles"] = {
1269550,
},
["Hypo-vitesse X6000"] = {
1269556,
},
["Récupérer un lampaluire du Consortium"] = {
1269559,
},
["Collect [DNT] [AUTOGEN] 12TR_Amani_Cooking_Skewer01.m2"] = {
1269564,
},
["Collect [DNT] [AUTOGEN] 12TR_Amani_Cooking_Skewer02.m2"] = {
1269566,
},
["Collect [DNT] [AUTOGEN] 12TR_Amani_Ritual_LoaShrine_Lynx01.m2"] = {
1269567,
},
["Collect [DNT] [AUTOGEN] 12TR_Amani_Ritual_LoaShrine_Eagle01.m2"] = {
1269569,
},
["Récupérer une enclume d’Harandar"] = {
1269570,
},
["Récupérer un narguilé tazaveshi"] = {
1269571,
},
["Mouture de Midnight"] = {
1269575,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy01.m2"] = {
1269576,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy03.m2"] = {
1269578,
},
["Mucus volatil"] = {
1269591,
1269775,
},
["Dragonflight Timewalking Marker"] = {
1269594,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy06.m2"] = {
1269595,
},
["Mucusocalypse"] = {
1269597,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy08.m2"] = {
1269598,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy10.m2"] = {
1269599,
},
["Portal to Nagrand [DNT]"] = {
1269601,
},
["[DNT] Return Fixup"] = {
1269606,
},
["Récupérer une bannière de l’avant-garde en lambeaux"] = {
1269607,
},
["Send Q03 RP Event (DNT)"] = {
1269610,
},
["Sculptage"] = {
1269612,
1269618,
1269620,
1269621,
1269622,
1279711,
1306484,
1306485,
1309606,
},
["Garde farouche"] = {
1269614,
1269616,
1269617,
1269619,
1269658,
1270277,
},
["Récupérer une chaise en bois sculptée"] = {
1269615,
},
["[DNT] Talking Head: ZA Scenario C2 S4"] = {
1269626,
},
["Architoutou"] = {
1269627,
},
["Orbe d’entropie"] = {
1269631,
},
["[DNT] 12FX Void Beam, Cosmic -> STATE_OMNI - Beam (MDE)"] = {
1269635,
1284416,
},
["Push Event [DNT]"] = {
1269644,
1269665,
1269666,
1269667,
},
["Potion rituelle"] = {
1269646,
},
["Fureur des ombres"] = {
1269653,
},
["Ping Boars [DNT]"] = {
1269672,
},
["Récupérer un pennon haranir"] = {
1269681,
},
["Récupérer une protection des Shul’ka"] = {
1269683,
},
["Récupérer une parcelle de gazon du creux Bois-des-Brumes"] = {
1269684,
},
["Récupérer une étendue de gazon du creux Bois-des-Brumes"] = {
1269685,
},
["Récupérer une parcelle de gazon du cap Fondateur"] = {
1269686,
},
["Récupérer une étendue de gazon du cap Fondateur"] = {
1269687,
},
["Personal Phase - Cleanup [DNT]"] = {
1269688,
},
["Récupérer un pressoir à vin robuste"] = {
1269689,
},
["Récupérer une barricade de baston"] = {
1269690,
},
["Récupérer un brasero mystique du Sombre Maître"] = {
1269691,
},
["Récupérer un rouleau de corde embobiné"] = {
1269693,
},
["Récupérer un filet de pêche de Tranchevent"] = {
1269694,
},
["Collect [DNT] [AUTOGEN] 12PH_Leg_12BE_BloodElf_Structure_Statue02.M2 - DUPLICATE do not use"] = {
1269695,
},
["Récupérer une superbe bibliothèque monumentale"] = {
1269696,
},
["Collect [DNT] [AUTOGEN] 12PH_Leg_12BE_BloodElf_Decor_DraperySet01_Small.M2"] = {
1269697,
},
["Récupérer une flaurore suspendue"] = {
1269698,
},
["Récupérer une réplique de la protection de Wey’nan"] = {
1269699,
},
["Récupérer un lit incliné haranir"] = {
1269700,
},
["Récupérer une lampe en fleur d’Harandar"] = {
1269701,
},
["[DNT] [AUTOGEN] Collect 11WE_WildElves_Lighting_Campfire01_off.m2 - DO NOT USE - no off lights"] = {
1269702,
},
["Récupérer une réplique de la racine du monde"] = {
1269703,
},
["Récupérer un réverbère lumiracine"] = {
1269704,
},
["Récupérer un tonneau d’énergie du Consortium"] = {
1269705,
},
["Récupérer un tonneau d’énergie vide du Consortium"] = {
1269706,
},
["Récupérer un collecteur d’énergie du Consortium"] = {
1269708,
},
["Récupérer une caisse d’énergie du Consortium"] = {
1269709,
},
["Récupérer une caisse d’énergie vide du Consortium"] = {
1269710,
},
["Récupérer une bannière d’énergie du Consortium"] = {
1269711,
},
["Récupérer un réverbère ren’dorei"] = {
1269712,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_Cup02.m2"] = {
1269713,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_Cup03.m2"] = {
1269714,
},
["Récupérer un lion en peluche adorable"] = {
1269715,
},
["Récupérer un loup en peluche adorable"] = {
1269716,
},
["[DNT] Charter Signature Credit"] = {
1269717,
},
["Source de ligne tellurique"] = {
1269766,
},
["Impulsion de ligne tellurique"] = {
1269768,
},
["Rotation d’interconnexion"] = {
1269769,
},
["AI Brain - Time To Go Home (DNT)"] = {
1269771,
1297428,
},
["Effilement"] = {
1269773,
},
["Explosion oculaire"] = {
1269800,
},
["Apply Key Trigger [DNT]"] = {
1269822,
},
["Interconnect Complete Beam [DNT]"] = {
1269863,
1269896,
1269925,
},
["Terreur brusque"] = {
1269867,
1269870,
},
["[DNT] Material Creation - Health"] = {
1269880,
1269882,
1269883,
1269884,
1292124,
1292131,
},
["Apaisement abondant"] = {
1269881,
},
["Regard diabolique"] = {
1269885,
1269886,
1269892,
},
["[DNT] Z1 Quest Complete"] = {
1269887,
},
["[DNT] Z2 Quest Complete"] = {
1269888,
},
["Luma"] = {
1269889,
},
["[DNT] Z3 Quest Complete"] = {
1269890,
},
["[DNT] Z4 Quest Complete"] = {
1269891,
},
["[DNT] Push"] = {
1269893,
},
["[DNT] Abyss Angler - Quest Complete"] = {
1269894,
},
["Ajout d’une apparition de camouflage"] = {
1269895,
},
["Essence malveillante"] = {
1269897,
},
["Planche pourrie"] = {
1269898,
},
["[DNT] Experience"] = {
1269928,
1318067,
},
["Récupérer un bougeoir vignéclat d’Harandar"] = {
1269938,
},
["Marqueur d’anomalies"] = {
1269939,
},
["[DNT] Aelric Puppetshow conversation"] = {
1269941,
},
["Récupérer un réverbère vignéclat d’Harandar"] = {
1269943,
},
["Récupérer une lanterne vignéclat d’Harandar"] = {
1269944,
},
["Wind Channel [DNT]"] = {
1269946,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_11WE_WildElves_Special_Mural05.M2"] = {
1269948,
},
["[DNT] Creature - Self Ping"] = {
1269950,
},
["Récupérer un râtelier d’armes de Lune-d’Argent"] = {
1269951,
},
["Récupérer un tapis de couloir cramoisi de Lune-d’Argent"] = {
1269953,
},
["Sort d’invocation de Tehd"] = {
1269954,
},
["Récupérer un tapis prune des Chants éternels"] = {
1269956,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Decor_PlanterFloating01.m2"] = {
1269959,
},
["Entaille colorée de mythologue"] = {
1269961,
},
["Récupérer une coupe dorée des Chants éternels"] = {
1269963,
},
["Récupérer un coussin confortable pérégrin"] = {
1269964,
},
["Brosse de mythologue"] = {
1269965,
},
["Récupérer une garde-robe dorée en bois clair"] = {
1269968,
},
["Coups d’Akil’zon"] = {
1269969,
},
["[DNT] Dance Region 01"] = {
1269970,
},
["[DNT] Achievement: Blood Elf Transmog"] = {
1269971,
},
["Récupérer un rideau bleu ciel doré"] = {
1269974,
},
["Regret tenace"] = {
1269976,
1269977,
},
["Pont d’os"] = {
1269980,
1270093,
},
["Récupérer une jardinière flottante délicate"] = {
1269989,
},
["Traque-néant"] = {
1269990,
1271138,
},
["Pacte d’épuisement"] = {
1269991,
},
["Récupérer un miroir en verre ensoleillé"] = {
1270008,
},
["[DNT] Dance Region 03"] = {
1270010,
},
["Emprise du cosmos"] = {
1270011,
1270013,
},
["Pacte des langages"] = {
1270032,
},
["Impact vorpal"] = {
1270033,
},
["Dispelled Anomaly [DNT]"] = {
1270043,
},
["La barrière descend"] = {
1270063,
},
["Ronces vicieuses"] = {
1270065,
},
["12.0 Petalwing - Perch"] = {
1270074,
},
["Ensemble : armure de l’aspirant galactique en étoffe"] = {
1270075,
},
["Débordement du Vide"] = {
1270077,
1270078,
1270082,
1270084,
},
["Onde de choc révélatrice"] = {
1270088,
},
["Ensemble : armure de l’aspirant galactique en cuir"] = {
1270090,
},
["Ensemble : cotte de mailles de l’aspirant galactique"] = {
1270091,
},
["Ensemble : armure de l’aspirant galactique en plaques"] = {
1270092,
},
["Chute lente d’Umbric"] = {
1270095,
},
["Assistance de Liadrin"] = {
1270096,
1270097,
},
["Arme envoûtée"] = {
1270098,
},
["Arsenal : armes de l’aspirant galactique"] = {
1270100,
},
["Pièces porte-bonheur"] = {
1270101,
1270103,
},
["Ensemble : armure du belliciste galactique en étoffe"] = {
1270109,
},
["Ensemble : armure du belliciste galactique en cuir"] = {
1270110,
},
["Ensemble : cotte de mailles du belliciste galactique"] = {
1270111,
},
["Ensemble : armure du belliciste galactique en plaques"] = {
1270112,
},
["Arsenal : armes du belliciste galactique"] = {
1270113,
},
["Portail vers le danger"] = {
1270126,
},
["Récupérer une grande table en bois clair"] = {
1270129,
},
["Récupérer une table ornée en bois clair"] = {
1270130,
},
["Récupérer une étagère de livres de magistère"] = {
1270131,
},
["Récupérer un présentoir à bibelots de Lune-d’Argent"] = {
1270132,
},
["Récupérer une étagère flottante en spirale"] = {
1270133,
},
["Récupérer une bibliothèque tournoyante sin’dorei"] = {
1270134,
},
["Récupérer des archives tournantes de Lune-d’Argent"] = {
1270135,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Gourd02.m2"] = {
1270136,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Structure_LargeTent01.m2"] = {
1270137,
},
["Brasero mystique du Sombre Maître"] = {
1270459,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Gourd03.m2"] = {
1270138,
},
["Récupérer une table longue clandestine"] = {
1270139,
},
["Récupérer un grrgl beige tout doux"] = {
1270140,
},
["Récupérer une caisse elfe du Vide robuste"] = {
1270141,
},
["Récupérer un grrgl couleur écume tout doux"] = {
1270142,
},
["Récupérer un grrgl jaune safran tout doux"] = {
1270143,
},
["Récupérer un grrgl vert sauge tout doux"] = {
1270144,
1276128,
},
["Fontaine énigmatique"] = {
1270149,
},
["Projectiles de fontaine énigmatique"] = {
1270150,
},
["Invocation de fontaine énigmatique"] = {
1270151,
},
["Étincelle arcanique instable"] = {
1270166,
1285713,
},
["Robe chic"] = {
1270171,
},
["Clear and Finish Quest (DNT)"] = {
1270172,
},
["État dormant"] = {
1270180,
},
["Préférence d’Azeroth"] = {
1270181,
},
["Lien du Crépuscule"] = {
1270189,
},
["Fin de Tehd et Marius"] = {
1270192,
},
["Parure de protecteur kaldorei"] = {
1270193,
},
["Quête de la colline Meurtrière"] = {
1270194,
},
["Collecter une pièce carrée moyenne"] = {
1270196,
},
["Collecter une grande pièce octogonale"] = {
1270198,
},
["[DNT] Decorating - Disable All the Things - Fixture Editor"] = {
1270200,
},
["(DNT) Saltheril's Soiree"] = {
1270204,
},
["(DNT) Abundance"] = {
1270207,
},
["(DNT) Legends of the Haranir"] = {
1270208,
},
["(DNT) Stormarion Assault"] = {
1270209,
},
["AI Brain - Kobolds - NPCs Interact - Ad on Aura: Talk and Talk (Hufton)"] = {
1270234,
},
["[DNT] Charging Pylon"] = {
1270240,
},
["Berserk primitif"] = {
1270241,
},
["Riposte tranchante"] = {
1270244,
},
["Invocation d’une étincelle arcanique"] = {
1270247,
1285716,
},
["Perforation sauvage"] = {
1270248,
},
["[DNT] Pylon Missle"] = {
1270256,
},
["AI Brain - Generic - NPCs Interact: Set Partner Variable + EmoteTalk (Hufton)"] = {
1270259,
},
["Paralysie rédhibitoire"] = {
1270264,
},
["AI Brain - Generic - NPCs Interact: Initiator Behavior (Hufton)"] = {
1270266,
},
["Cosmetic - Haranir - WABarrelWalk Carry - 11WE_WILDELVES_STORAGE_SACK05 [DNT]"] = {
1270271,
},
["L’enfant de la Lumière et de l’Ombre"] = {
1270272,
},
["Reconstitution de la scène"] = {
1270273,
1286127,
1286323,
1287420,
1287471,
},
["[DNT] Harandir Ghost Effect - Friendly"] = {
1270280,
},
["Ranimation des morts"] = {
1270281,
1270282,
1270283,
},
["Cellule choisie suivant la fonction"] = {
1270285,
},
["Misdirection Missile by Function"] = {
1270286,
},
["Cosmic Void Shell [DNT]"] = {
1270288,
},
["Abundance test - aura"] = {
1270289,
},
["Division du Vide"] = {
1270290,
},
["Marque mystique"] = {
1270294,
},
["Misdirection Missile 01"] = {
1270295,
},
["Misdirection Missile 02"] = {
1270296,
},
["Misdirection Missile 03"] = {
1270297,
},
["Dispositif de récupération"] = {
1270298,
},
["Misdirection Missile 04"] = {
1270299,
},
["Misdirection Missile 05"] = {
1270300,
},
["Misdirection Missile 06"] = {
1270301,
},
["Misdirection Missile 07"] = {
1270302,
},
["Void Clone Despawn [DNT]"] = {
1270303,
},
["Misdirection Missile 08"] = {
1270304,
},
["Misdirection Missile 09"] = {
1270305,
},
["(DNT) Delves"] = {
1270307,
},
["(DNT) Prey"] = {
1270308,
},
["Héritage de l’île Vagabonde"] = {
1270310,
},
["Retour du foyer"] = {
1270311,
},
["Cell Chosen 01"] = {
1270316,
},
["Cell Chosen 02"] = {
1270317,
},
["Cell Chosen 03"] = {
1270318,
},
["Cell Chosen 04"] = {
1270319,
},
["Cell Chosen 05"] = {
1270320,
},
["Cell Chosen 06"] = {
1270322,
},
["Cell Chosen 07"] = {
1270323,
},
["Cell Chosen 08"] = {
1270324,
},
["Cell Chosen 09"] = {
1270326,
},
["Charme de pièces mineur"] = {
1270333,
},
["Cellule de mana volatil reconvertie"] = {
1270337,
},
["Personnalisation de forestiers et forestières-sombres"] = {
1270347,
},
["Costume de champion des Réprouvés"] = {
1270348,
},
["Imprégnations instinctives"] = {
1270350,
},
["Héritage des Sombrelances"] = {
1270355,
},
["Fracas arcanique"] = {
1270356,
},
["Orbe de scellage"] = {
1270357,
1270391,
1270392,
1270393,
},
["Récupérer un arbre à floraison printanière"] = {
1270358,
},
["Récupérer une mare arborée à floraison printanière"] = {
1270359,
},
["Récupérer un grrgl bleu lavande tout doux"] = {
1270360,
},
["Récupérer un grrgl rose tout doux"] = {
1270361,
},
["Récupérer un grrgl doré tout doux"] = {
1270362,
},
["Récupérer un grrgl vert citron tout doux"] = {
1270363,
},
["Récupérer un grrgl orange tout doux"] = {
1270364,
},
["Récupérer un grrgl céruléen tout doux"] = {
1270365,
},
["Récupérer un grrgl bleu Alliance tout doux"] = {
1270366,
},
["Récupérer un grrgl rouge Horde tout doux"] = {
1270367,
},
["Récupérer un grrgl pourpre tout doux"] = {
1270368,
},
["Récupérer un grrgl vert tout doux"] = {
1270369,
},
["Récupérer un grrgl rouge tout doux"] = {
1270370,
},
["Récupérer un grrgl bleu tout doux"] = {
1270372,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack11.M2"] = {
1270373,
},
["Récupérer un chaudron haranir bouillonnant"] = {
1270377,
},
["Récupérer une caisse de stockage amani"] = {
1270378,
},
["[DNT] Send Event Hannan Flies"] = {
1270379,
},
["Récupérer une caisse amani en osier"] = {
1270380,
},
["Récupérer un panier amani simple"] = {
1270381,
},
["Collect [DNT] [AUTOGEN] 12TR_Amani_Storage_Basket02.m2"] = {
1270382,
},
["Récupérer un panier amani fermé par une corde"] = {
1270383,
},
["Collecter un panier à offrandes amani endommagé"] = {
1270384,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Cooking_Ladle01.m2"] = {
1270385,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Structure_Statue03.M2"] = {
1270386,
},
["Ozone nuisible"] = {
1270398,
},
["Summon Riverscale [DNT]"] = {
1270399,
1270402,
},
["[DNT] Summon Holy Creep Area Trigger"] = {
1270404,
},
["[DNT] Summon Holy Creep Area Triggers"] = {
1270405,
},
["Lame hors pair"] = {
1270413,
1270414,
1270416,
},
["Prélèvement « d’encre » du Vide de Léona"] = {
1270423,
},
["Prélèvement de vitae du Vide"] = {
1270424,
},
["12.0 Z3 - REUSE [DNT]"] = {
1270425,
},
["Corruption artérielle"] = {
1270430,
},
["[DNT] Transition with Conv"] = {
1270437,
1270527,
1270558,
1271893,
},
["Récupérer une bouteille de mystère liquide fermée"] = {
1270445,
},
["Influence ancestrale"] = {
1270446,
},
["Parlevent"] = {
1270447,
},
["Connaissance mystique"] = {
1270450,
1270453,
},
["Pointes de pierre"] = {
1270454,
1270455,
1270456,
1270457,
1270468,
1270471,
1270813,
1285030,
1305950,
1321488,
1321843,
1321844,
1321847,
},
["[DNT]Ball Duration Visual Aura"] = {
1270458,
},
["AI Brain - Nerubians - Spell Visual: ChannelCastDirected (Hufton)"] = {
1270472,
},
["[DNT] Akil'zon Name Change - If Player Hasn't complete Quest"] = {
1270477,
},
["Potion super balèze"] = {
1270480,
},
["[DNT]Schedule Counter"] = {
1270485,
},
["Harvested Already! [DNT]"] = {
1270486,
},
["AI Brain - Nerubians - NPCs Interact - Ad on Aura: Talk and Talk (Hufton)"] = {
1270488,
},
["Cosmetic - Haranir - CrateHold Upper Body Carry - 11WE_WildElves_Cooking_Bucket01 [DNT]"] = {
1270489,
},
["[DNT] Ping Steward - Guardian Version"] = {
1270495,
},
["Ombremarque"] = {
1270497,
1270509,
1270513,
1270515,
1270516,
1271655,
1271660,
},
["[DNT] Override Spell 1"] = {
1270499,
1270508,
},
["[DNT] Override Spell 2"] = {
1270500,
},
["[DNT] Override Spell 3"] = {
1270501,
},
["[DNT] Override Spell 4"] = {
1270502,
},
["[DNT] Override Spell 5"] = {
1270503,
},
["[DNT] Override Spell 6"] = {
1270504,
},
["Réaction alchimique"] = {
1270506,
1270525,
1270526,
},
["[DNT] Spell Override Test"] = {
1270507,
},
["Supplication d’esprit"] = {
1270510,
},
["Costume de Murloc de rechange"] = {
1270517,
},
["Couette volante confortable duveteuse"] = {
1270520,
},
["Couette volante confortable rugueuse"] = {
1270521,
},
["Couette volante confortable de Bel’ameth"] = {
1270522,
},
["Couette volante confortable de Lune-d’Argent"] = {
1270523,
},
["Coulée alchimique"] = {
1270524,
},
["Ombre vengeresse"] = {
1270541,
1270542,
},
["Placement de tribut"] = {
1270545,
},
["Ping Cauldron Bunny [DNT]"] = {
1270549,
},
["Willie"] = {
1270553,
},
["Explosion du ragoût"] = {
1270555,
},
["Maléfice toxique"] = {
1270562,
},
["Marque vengeresse"] = {
1270564,
1270588,
},
["Ouverture de la chambre de stase de Shaffar"] = {
1270569,
},
["[DNT] Prop Hunt - Match Quest - Warboard"] = {
1270570,
},
["Consumation contrôlée"] = {
1270580,
1270582,
},
["Post Quest [DNT]"] = {
1270581,
},
["Étreinte des Naaru"] = {
1270583,
},
["Increase Blessing by 3 [DNT]"] = {
1270587,
},
["Conversation: Finished [DNT]"] = {
1270589,
},
["[DNT] Transition Conv Only"] = {
1270591,
},
["Protecteur patient"] = {
1270592,
},
["KCtP: Tribute Placed [DNT]"] = {
1270594,
},
["[DNT] Give Quest"] = {
1270595,
1270597,
1270598,
1270661,
1270666,
1270667,
},
["Ping Cauldron Ghosts [DNT]"] = {
1270599,
},
["[DNT]Cynosure Teleport"] = {
1270606,
},
["Nova de flammes"] = {
1270618,
1270620,
1282007,
1282011,
1286398,
},
["Thé de tranquillité"] = {
1270621,
},
["[DNT] House Denied Repeat Suppression"] = {
1270622,
},
["Collect [DNT] [AUTOGEN] 12TR_Amani_Storage_Basket06.m2"] = {
1270624,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_Weaponrack01.m2"] = {
1270625,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_WeaponrackEmpty01.m2"] = {
1270626,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Structure_Statue04.M2"] = {
1270627,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Structure_LargeTent02.m2"] = {
1270628,
},
["Récupérer une malle elfe du Vide robuste"] = {
1270629,
},
["Dérivateur de trop-plein"] = {
1270634,
},
["Transport de miroir"] = {
1270637,
1270639,
1270640,
},
["Contrebande gangrenée"] = {
1270638,
},
["Demander une livraison de poisson"] = {
1270649,
},
["Ensemble : atours envahissants"] = {
1270653,
},
["AI Brain - Nerubians - Spell Visual: ChannelCastDirected, Right Hand (Hufton)"] = {
1270654,
},
["12.0.5 Event - Prop Hunt - Tagged Hider - Prev"] = {
1270662,
},
["12.0.5 Event - Prop Hunt - Tagged Hider - Next"] = {
1270663,
},
["Ensemble : tenue couvre-ostéon"] = {
1270664,
},
["Luisance de miroir"] = {
1270665,
},
["Suppression de cage"] = {
1270668,
},
["Ensemble : bryotenue ancienne"] = {
1270669,
},
["Ensemble : armure d’épines rampantes"] = {
1270670,
},
["Arsenal : armes des terres des Racines"] = {
1270671,
},
["Chlorocéros exubérant"] = {
1270673,
},
["Chlorocéros vif"] = {
1270675,
},
["[DNT] PvP Match Participation"] = {
1270679,
},
["12.0.5 Event - Prop Hunt - Tagged Hider - Exit"] = {
1270682,
},
["Récupérer un bardeau de toit de Tranchevent"] = {
1270683,
},
["Récupérer une pile de bardeaux de toit de Tranchevent"] = {
1270684,
},
["Récupérer une petite botte de foin"] = {
1270685,
},
["Récupérer une grue de construction de Tranchevent"] = {
1270686,
},
["Élimination du passager 1"] = {
1270687,
},
["GENERIC - Adding a Curio to your collection"] = {
1270688,
},
["Pacte des Nathrezims"] = {
1270690,
},
["Pacte des Satyres"] = {
1270691,
},
["Conversation: Riverscale [DNT]"] = {
1270694,
},
["[DNT] Talent Tree - Create Trait Config"] = {
1270696,
},
["Barrière déformée"] = {
1270697,
},
["Curse Surge - Immunity Aura Cancelled [DNT]"] = {
1270700,
1270775,
},
["Avarice de Fielsang"] = {
1270701,
},
["Fin hâtive"] = {
1270710,
1270843,
1270846,
},
["Euphorie violente"] = {
1270717,
1270731,
},
["Concentration mortelle"] = {
1270718,
},
["Récupérer une enclume amani"] = {
1270720,
},
["Récupérer un établi de maître-forge amani"] = {
1270721,
1306490,
},
["[DNT] Prop Hunt - Match Quest - Warboard 2"] = {
1270726,
},
["Abandon du miroir"] = {
1270732,
},
["Ouverture de la cache de la colonie"] = {
1270733,
},
["Laisse sacrée pour mascotte"] = {
1270734,
},
["Emprise cosmique"] = {
1270735,
1270739,
1271457,
1271470,
1271471,
},
["Clé volée"] = {
1270736,
},
["Positions avancées"] = {
1270737,
},
["{DNT} cancel stolen key"] = {
1270738,
},
["Réseau défensif"] = {
1270741,
},
["Façonnage venimeux"] = {
1270743,
1290345,
},
["Traque : mode difficile"] = {
1270744,
},
["Traque : mode cauchemar"] = {
1270745,
},
["Récupérer une forge amani"] = {
1270747,
},
["Récupérer un crâne rituel amani incrusté d’émeraudes"] = {
1270748,
},
["Récupérer un crâne-maléfice de redimensionnement d’Eskrokar"] = {
1270749,
},
["Récupérer un miroir folklorique purifié"] = {
1270751,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_WallLamp01.m2"] = {
1270752,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Table_Bar_Small01.m2"] = {
1270753,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Gazebo02.M2"] = {
1270754,
},
["Récupérer un tapis de compagnon adorable"] = {
1270755,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Sconce01.M2"] = {
1270756,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Window_Interior01.M2"] = {
1270757,
},
["Récupérer une petite treille robuste en bois"] = {
1270758,
},
["Ruse d’Astalor"] = {
1270768,
},
["Réponse d’Élune"] = {
1270774,
},
["Bouclier de commandement"] = {
1270776,
},
["Cascade corporelle"] = {
1270778,
1271378,
},
["Channel Necromancy [DNT]"] = {
1270780,
},
["[dnt] Void UseStanding"] = {
1270787,
},
["Marque du fauve du roi Mrgl-Mrgl"] = {
1270788,
},
["[DNT] Misplaced Unit Despawn Timer (1 min)"] = {
1270792,
},
["[DNT] In Turn-in Area"] = {
1270793,
},
["Nexus de l’ombre"] = {
1270801,
1270806,
1270807,
1276086,
1276092,
},
["Lieur de joyaux radieux"] = {
1270804,
},
["Pierre de foyer de la Traque"] = {
1270814,
},
["[DNT] Research Console Quest Currency"] = {
1270815,
1270816,
1283085,
},
["Void Ink Collection [DNT]"] = {
1270817,
1271062,
},
["Trait d’inertie"] = {
1270819,
},
["[DNT] Cosmetic - Void Explosion Self"] = {
1270821,
},
["Vol de sort amélioré"] = {
1270827,
},
["Intercession Player Check [DNT]"] = {
1270831,
},
["Programmation désactivée"] = {
1270833,
},
["Canapé éclairé de l’Incontinental"] = {
1270836,
},
["Programmation de la phase 01"] = {
1270837,
},
["[DNT] Incapacitate Jaz'di"] = {
1270838,
},
["Collecter une pièce circulaire lumineuse"] = {
1270839,
1290139,
},
["[DNT] Magnetic Re-pull Cooldown"] = {
1270844,
},
["Confluence de mana"] = {
1270845,
},
["Délivrance de la malédiction améliorée"] = {
1270847,
},
["États d’âme"] = {
1270849,
},
["[DNT] Consecutive Bounce Count"] = {
1270864,
},
["Pensées captives"] = {
1270872,
},
["Arrivée du Concordat argenté à Lune-d’Argent"] = {
1270874,
1270880,
},
["Soldat à rancœur"] = {
1270876,
},
["12.0.5 Event - Prop Hunt - Achievements - Tag as Class - Spellbreaker"] = {
1270877,
},
["Projecteur émotionnel Mod. 7"] = {
1270879,
},
["Épines empoisonnées"] = {
1270882,
},
["Midnight : Fin du périple (saison 1)"] = {
1270883,
},
["Rejet de poison"] = {
1270885,
},
["Effondrement de convergence"] = {
1270887,
1270888,
1270908,
},
["Affolement par le venin"] = {
1270895,
1295657,
1311121,
1311122,
},
["Relic 04 - The Echoless Flame located - Cave Entrance POI Marker Controller [DNT]"] = {
1270897,
},
["Vérification de tirage"] = {
1270902,
},
["Paquet d’écus de l’aube d’aventure"] = {
1270905,
},
["Decrease Blessing by 10 - Self-Resurrect [DNT]"] = {
1270909,
},
["Sacoche vénérable d’écus de l’aube de vétéran"] = {
1270910,
},
["Lancement du Concordat argenté"] = {
1270911,
},
["Aide de Dak’zor"] = {
1270917,
1270920,
},
["[DNT]Ignition"] = {
1270919,
},
["Impact brisétoile"] = {
1270921,
1283590,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_Rug03.m2"] = {
1270925,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_Rug04.m2"] = {
1270926,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Bonfire01.m2"] = {
1270927,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Candle01.m2"] = {
1270928,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Torch01.m2"] = {
1270929,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_Rock01.m2"] = {
1270930,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_Rock02.m2"] = {
1270931,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_Rock03.m2"] = {
1270932,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_Rug05.m2"] = {
1270933,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Bonfire02.m2"] = {
1270934,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Torch02.m2"] = {
1270935,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Torch03.m2"] = {
1270936,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Bonfire01_Unlit.M2"] = {
1270937,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Bonfire02_Unlit.M2"] = {
1270938,
},
["Portail de l’arène de la Cicatrice du Vide"] = {
1270939,
},
["Boundary Exlcusion [DNT]"] = {
1270945,
},
["AI Brain - Generic - Spell Visual: Scavenge w/ EmoteWork (Hufton)"] = {
1270955,
},
["AI Brain - Generic - Spell Visual: Scavenge w/ Cannibalize (Hufton)"] = {
1270956,
},
["Défense de poste du Vide."] = {
1270959,
},
["Relic 04 - Containment Ward Beam from Bunny [DNT]"] = {
1270960,
},
["Livraison d’armes"] = {
1270962,
1270963,
1270964,
1270965,
},
["[DNT] Dragon Pillar Spawn"] = {
1270972,
},
["Q04A Collect Complete - Q04B Not Complete"] = {
1270973,
},
["Teleport and Kill Credit [DNT]"] = {
1270974,
1270988,
},
["Ornements du feu solaire"] = {
1270977,
},
["Divergence du Crépuscule"] = {
1270980,
1270981,
1270982,
1270983,
},
["Témérité du feu solaire"] = {
1270985,
1285051,
},
["Auto-Ping pour les options d’actions Q04A"] = {
1270989,
},
["Q04A Collect Complete - Q04B Complete or Ready to Turn In"] = {
1270991,
},
["Tenez votre position !"] = {
1270994,
},
["Auto-Ping pour les options d’actions Q04B"] = {
1270996,
},
["Q04B Collect Complete - Q04A Complete or Ready to Turn In"] = {
1270997,
},
["Q04B Collect Complete - Q04A Not Complete"] = {
1270999,
},
["Relais arcanique"] = {
1271003,
},
["Frappes glaciales"] = {
1271004,
1271009,
},
["Apparition de focalisateur de lignes telluriques"] = {
1271005,
1271021,
},
["Relic 04 - Containment Ward Beam from Morta'ka Clone [DNT]"] = {
1271006,
},
["[DNT] Voidwalker Transform VFX"] = {
1271015,
},
["Recherche de pénitence"] = {
1271016,
},
["[DNT] Player Immune"] = {
1271018,
},
["[DNT] Player Immune Ends"] = {
1271022,
},
["Récupérer un coffre fongique"] = {
1271024,
},
["Récupérer un coffre abondant d’archéologue"] = {
1271025,
},
["Récupérer un tabernacle du Crépuscule"] = {
1271026,
},
["Abandonner la forme de persécuteur"] = {
1271027,
},
["Récupérer une enseigne de magasin d’alchimie de minuit"] = {
1271028,
},
["Récupérer une enseigne de magasin de forge de minuit"] = {
1271029,
},
["Récupérer une enseigne de magasin de cuisine de minuit"] = {
1271030,
},
["Récupérer une enseigne de magasin d’enchantement de minuit"] = {
1271031,
},
["Récupérer une enseigne de magasin d’ingénierie de minuit"] = {
1271032,
},
["Récupérer une enseigne de magasin de pêche de minuit"] = {
1271033,
},
["Récupérer une enseigne de magasin d’herboristerie de minuit"] = {
1271034,
},
["Récupérer une enseigne de magasin de calligraphie de minuit"] = {
1271035,
},
["Récupérer une enseigne de magasin de joaillerie de minuit"] = {
1271036,
},
["Récupérer une enseigne de magasin de travail du cuir de minuit"] = {
1271037,
},
["Récupérer un butin de garde-cœur"] = {
1271038,
},
["Récupérer un reliquaire emballé de racines"] = {
1271039,
},
["Ciel lié par le Vide"] = {
1271041,
1271042,
1271043,
1271046,
1271052,
},
["Lancer la campagne des chroniques d’Hakkar (décalé)"] = {
1271056,
},
["Lancer la campagne des chroniques d’Hakkar"] = {
1271057,
1271058,
},
["AI Brain - Lightbloom - AIBehavior - Category: Rest (Hufton)"] = {
1271064,
},
["Netherstorm Endeavor [DNT]"] = {
1271068,
},
["Niffen Endeavor [DNT]"] = {
1271069,
},
["Surcharge divine"] = {
1271077,
},
["Choc explosif"] = {
1271079,
1271080,
1271083,
},
["Infusion de Vide 1"] = {
1271082,
},
["Infusion de Vide 2"] = {
1271085,
},
["Capture ?"] = {
1271086,
},
["Infusion de Vide 3"] = {
1271087,
},
["Infusion de Vide 4"] = {
1271088,
},
["[DNT] Catchable Fish - Invis Aura"] = {
1271089,
},
["Griffes abrasives"] = {
1271099,
},
["Rugissement débilitant"] = {
1271101,
},
["Accord terrestre"] = {
1271104,
},
["Focalisation contemplative"] = {
1271105,
},
["[DNT] Quest Boss Kill Credit to Taplist"] = {
1271109,
},
["Tête-à-tête légendaire : Vidaeus"] = {
1271114,
1284796,
},
["Mini rugissement"] = {
1271121,
},
["Liane asphyxiante"] = {
1271136,
},
["[DNT] Cancel Auras - Fish Caught"] = {
1271139,
},
["Rayon accablant surpuissant"] = {
1271144,
},
["Infestation fongique"] = {
1271151,
},
["Chapefuseau"] = {
1271154,
1271156,
1271407,
1281351,
1285013,
},
["Parterre de ronces"] = {
1271158,
1271159,
1271160,
1271161,
1271307,
1271309,
},
["Marche des racines"] = {
1271162,
1285427,
1321053,
},
["Déferlante royale"] = {
1271168,
},
["Étourdissement du Vide"] = {
1271169,
},
["Émergence ombreuse"] = {
1271172,
1271202,
1271208,
},
["Apparition d’enragé fusionné au Vide"] = {
1271184,
},
["Enragé fusionné au Vide"] = {
1271189,
},
["Don de l’ascendance aquatique"] = {
1271192,
},
["Gavage de Vide"] = {
1271193,
1271194,
1271197,
},
["Sang revitalisant"] = {
1271198,
},
["[DNT] Chasing Kill Thief"] = {
1271203,
1271204,
},
["À bout de force"] = {
1271205,
},
["Cascade stellaire"] = {
1271206,
},
["Couinement isolant"] = {
1271209,
1271210,
},
["Chaîne éternelle de Chantevide"] = {
1271211,
},
["[DNT] Create Hawkstrider"] = {
1271212,
},
["Récupérer un tapis rond cénarien"] = {
1271214,
},
["Ensemble : armure de chevalier de la mort du gladiateur galactique"] = {
1271215,
},
["Ensemble : armure de chasseur de démons du gladiateur galactique"] = {
1271216,
},
["Ensemble : armure de druide du gladiateur galactique"] = {
1271217,
},
["Ensemble : armure d’évocateur du gladiateur galactique"] = {
1271218,
},
["Ensemble : armure de chasseur du gladiateur galactique"] = {
1271220,
},
["Récupérer un paillasson de roc-logis"] = {
1271224,
},
["Ensemble : armure de mage du gladiateur galactique"] = {
1271227,
},
["Ensemble : armure de moine du gladiateur galactique"] = {
1271230,
},
["Générateur d’énergie défectueux"] = {
1271231,
},
["Ensemble : armure de paladin du gladiateur galactique"] = {
1271232,
},
["Ensemble : armure de prêtre du gladiateur galactique"] = {
1271235,
},
["Module de bouclier défaillant"] = {
1271237,
},
["[DNT] Ping Combat Leona"] = {
1271238,
},
["Ensemble : armure de voleur du gladiateur galactique"] = {
1271239,
},
["Unité de réparation défectueuse"] = {
1271240,
},
["Ensemble : armure de chaman du gladiateur galactique"] = {
1271241,
},
["Commencer le haut fait"] = {
1271242,
},
["Ensemble : armure de démoniste du gladiateur galactique"] = {
1271243,
},
["Ensemble : armure de guerrier du gladiateur galactique"] = {
1271244,
},
["Arsenal : armes du gladiateur galactique"] = {
1271245,
},
["Ensemble : armure de chevalier de la mort du gladiateur galactique d’élite"] = {
1271246,
},
["Ensemble : armure de chasseur de démons du gladiateur galactique d’élite"] = {
1271247,
},
["Ensemble : armure de druide du gladiateur galactique d’élite"] = {
1271248,
},
["Ensemble : armure d’évocateur du gladiateur galactique d’élite"] = {
1271249,
},
["Ensemble : armure de chasseur du gladiateur galactique d’élite"] = {
1271250,
},
["Ensemble : armure de mage du gladiateur galactique d’élite"] = {
1271251,
},
["Ensemble : armure de moine du gladiateur galactique d’élite"] = {
1271252,
},
["Ensemble : armure de paladin du gladiateur galactique d’élite"] = {
1271253,
},
["Ensemble : armure de prêtre du gladiateur galactique d’élite"] = {
1271254,
},
["Ensemble : armure de voleur du gladiateur galactique d’élite"] = {
1271255,
},
["Ensemble : armure de chaman du gladiateur galactique d’élite"] = {
1271256,
},
["Ensemble : armure de démoniste du gladiateur galactique d’élite"] = {
1271257,
},
["Ensemble : armure de guerrier du gladiateur galactique d’élite"] = {
1271258,
},
["Arsenal : armes du gladiateur galactique d’élite"] = {
1271259,
},
["Repoussement formidable"] = {
1271260,
},
["Afflux pénombral"] = {
1271261,
},
["[DNT] Teleport to Facing"] = {
1271263,
},
["Échelle : +40 %"] = {
1271264,
},
["Métamorphose rapide : mouton"] = {
1271265,
},
["Poser une question tardivement"] = {
1271267,
},
["Récupérer un ancien coffre kaldorei"] = {
1271268,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Cooking_Food01.m2"] = {
1271269,
},
["Récupérer une enseigne de magasin de minage de minuit"] = {
1271270,
},
["Récupérer une enseigne de magasin de dépeçage de minuit"] = {
1271271,
},
["Récupérer une enseigne de magasin de couture de minuit"] = {
1271272,
},
["Récupérer un coffre renforcé amani"] = {
1271273,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Cooking_Food02.m2"] = {
1271274,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Cooking_Food03.m2"] = {
1271275,
},
["Récupérer un plateau de charcuterie d’Harandar"] = {
1271276,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_WoodenSpike01.m2"] = {
1271278,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_WoodenSpike02.m2"] = {
1271279,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Gourd04.m2"] = {
1271281,
},
["Apeurement"] = {
1271282,
1271286,
},
["Recherche affamée"] = {
1271283,
1291444,
1291458,
},
["Réponse de personnage prêtre"] = {
1271284,
},
["Generic  Response"] = {
1271285,
},
["Réponse de personnage démoniste et chasseur de démons"] = {
1271287,
},
["Héritages d’Atal’Aman"] = {
1271291,
},
["[DNT] Unlearn"] = {
1271292,
},
["AI Brain - Generic - Spell Visual: Scavenge w/ EmoteEat (Hufton)"] = {
1271293,
},
["Réponse de personnage paladin"] = {
1271295,
},
["Réponse de personnage évocateur"] = {
1271296,
},
["Mixture rituelle"] = {
1271298,
1271300,
1271302,
},
["Enrôlement"] = {
1271304,
},
["Prélassement lunaire"] = {
1271305,
},
["Démission"] = {
1271306,
1271990,
},
["Faisceau vers le portail 2"] = {
1271310,
},
["Beam to Portal 3 [DNT]"] = {
1271311,
},
["Beam to Portal 4 [DNT]"] = {
1271313,
},
["Don d’Éternia : protection"] = {
1271318,
},
["Bain de sang primordial"] = {
1271323,
1271326,
1271329,
1271331,
1271332,
1271340,
1271353,
1271359,
1271361,
1271362,
1271391,
1271397,
},
["Don d’Éternia : massacre"] = {
1271324,
},
["Don d’Éternia : soutien"] = {
1271325,
},
["[Do Not Translate ] Play Scene"] = {
1271333,
},
["Ombre suffocante"] = {
1271341,
},
["Récupérer un œuf de phénix béni"] = {
1271354,
},
["Flétrissure du Vide"] = {
1271355,
},
["[DNT] Wood Witch Cosmetic Channel"] = {
1271367,
},
["Force Hover and Loc Facing [DNT]"] = {
1271369,
},
["Intercession disponible"] = {
1271374,
},
["Chef-d’œuvre : rempart"] = {
1271383,
},
["Surbrillance de Résurrection au combat"] = {
1271390,
1271398,
1271400,
},
["[DNT] Dissolve Out Slow"] = {
1271392,
},
["[DNT] Channel: Arcane Beam to Target"] = {
1271401,
1286900,
},
["Balise d’espoir"] = {
1271402,
},
["[DNT] Arcantina Key"] = {
1271405,
},
["Lancer Le périple d’Arator"] = {
1271406,
},
["Marteau du Vide"] = {
1271409,
},
["[DNT] Tutorial Quest Complete"] = {
1271415,
},
["Balise d’abondance"] = {
1271425,
},
["Ruée amplifiée"] = {
1271431,
},
["Unlock Normal [DNT]"] = {
1271434,
},
["Chef-d’œuvre : arme"] = {
1271436,
},
["[DNT] Kneel"] = {
1271437,
},
["Unlock Hard [DNT]"] = {
1271440,
},
["Unlock Nightmare [DNT]"] = {
1271442,
},
["Tutorial Personal Phase [DNT]"] = {
1271444,
},
["Visuel de combat sous condition"] = {
1271448,
1271452,
1271462,
},
["Étrangler le garde"] = {
1271449,
1303809,
},
["Unlock [DNT]"] = {
1271453,
},
["12.0.5 Event - Prop Hunt - Achievements - Tag as Class - Nullifier"] = {
1271455,
},
["12.0.5 Event - Prop Hunt - Achievements - Tag as Class - Arcane Ranger"] = {
1271456,
},
["12.0.5 Event - Prop Hunt - Achievements - Seeker - Team Gets All Hiders < 2min"] = {
1271459,
},
["[DNT] Alpha Only - Skip Abundance Tutorial"] = {
1271460,
},
["Hunt Table Controller [DNT]"] = {
1271464,
},
["Reflet de Brillance"] = {
1271466,
},
["12.0.5 Event - Prop Hunt - Achievements - Hider - Unfound - 1.5 min"] = {
1271467,
},
["12.0.5 Event - Prop Hunt - Achievements - Hider - Untagged - Last Hider [AWARD]"] = {
1271472,
},
["12.0.5 Event - Prop Hunt - Achievements - Hider - Drop Found Without Tagged"] = {
1271473,
},
["[DNT] 12.0.5 Event - Prop Hunt - Achievements - Hider - One 1 minute without being tagged [AWARD]"] = {
1271475,
},
["12.0.5 Event - Prop Hunt - Achievements - Vendor - Buy Everything"] = {
1271476,
},
["Décharge de Néant"] = {
1271479,
1295237,
1295243,
},
["Void Fog [DNT]"] = {
1271480,
},
["Récupérer une carte de préparation de bataille de Scareffroi"] = {
1271486,
},
["Récupérer un oreiller haranir ferme"] = {
1271488,
},
["Récupérer un oreiller luxueux haranir en cuir"] = {
1271489,
},
["Récupérer une couverture haranir chaude"] = {
1271490,
},
["Récupérer un champifaille iridescent étrange"] = {
1271491,
},
["Collect [DNT] [AUTOGEN] 12ESW_Main_Topiary_CubeYellow_B02.m2"] = {
1271492,
},
["Récupérer une jarre de stockage sin’dorei"] = {
1271493,
},
["Récupérer un tabouret bloc de bois"] = {
1271494,
},
["Collect [DNT] [AUTOGEN] 12TR_Amani_Crafting_ToolRack01.m2"] = {
1271495,
},
["Récupérer une broche de cuisine de plongée"] = {
1271496,
},
["Récupérer un hamac forestier de Zul’Aman"] = {
1271497,
},
["Récupérer une barricade galactique marquée par le Vide"] = {
1271498,
},
["Récupérer une étagère à trois niveaux de Zul’Aman"] = {
1271499,
},
["Récupérer un cadre à trophée amani"] = {
1271500,
},
["Collecter un trophée de chasse amani mural"] = {
1271501,
},
["Récupérer un repose-armes de Zul’Aman"] = {
1271502,
},
["Récupérer une forge bourgeonnante"] = {
1271503,
},
["Récupérer un appel d’On’ohia"] = {
1271504,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Defense_Bow01.m2"] = {
1271505,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Defense_Quiver01.m2"] = {
1271506,
},
["Récupérer une flèche sifflante haranir"] = {
1271507,
},
["Collect [DNT] [AUTOGEN] 12ESW_main_tree_cypressRed_a02.m2"] = {
1271508,
},
["Récupérer un réverbère de veille doré"] = {
1271509,
},
["Récupérer une lanterne à flamme sanctifiée"] = {
1271510,
},
["Exposition du cœur"] = {
1271511,
},
["Récupérer un mur de mousse luméclat"] = {
1271512,
},
["Récupérer une mangeoire rutaani"] = {
1271515,
},
["Récupérer un abreuvoir à oiseaux rutaani"] = {
1271516,
},
["Récupérer un perchoir rutaani"] = {
1271517,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Ritual_Tome_Bloodknight01_Open.m2"] = {
1271518,
},
["Récupérer un totem rituel amani"] = {
1271519,
},
["Tyrannique"] = {
1271524,
},
["Ruse de Xal’atath"] = {
1271525,
},
["TEST - Underwater Walking"] = {
1271536,
},
["Combustion d’encens"] = {
1271538,
1271548,
},
["AI Brain - TwilightsBlade - Spell Visual: ChannelCastOmniUp (Hufton)"] = {
1271539,
},
["Jauge de respiration – 5 %"] = {
1271541,
1271542,
1271544,
},
["Encens de protection"] = {
1271545,
},
["[DNT] 12.0 Dungeon - Voidscar Arena - Sound Squisher"] = {
1271546,
},
["Faucon des flèches gangrené"] = {
1271549,
},
["20 Energy on Melee Hit [DNT]"] = {
1271550,
1271551,
},
["Récupérer un toit de niche Pattounes et Cie de Durotar"] = {
1271555,
},
["Récupérer un toit de niche Pattounes et Cie des Chants éternels"] = {
1271556,
},
["Ajout de quête"] = {
1271557,
1271597,
1271708,
},
["Récupérer un toit de niche Pattounes et Cie de Sombrevallon"] = {
1271558,
},
["Récupérer une glacière solide"] = {
1271559,
},
["Récupérer une grande bouteille de mystère liquide fermée"] = {
1271560,
},
["Récupérer une petite bouteille de mystère liquide fermée"] = {
1271561,
},
["Récupérer un cadeau de Gilnéas intact"] = {
1271562,
},
["Récupérer une cage de merlebleu dorée"] = {
1271563,
},
["Récupérer un kit de jeu Panneau et panier"] = {
1271564,
},
["[DNT]Void Armor"] = {
1271568,
},
["[DNT] Vendors Visited - 04a"] = {
1271570,
},
["[DNT] Vendors Visited - 04b"] = {
1271571,
},
["[DNT] Vendors Visited - 04c"] = {
1271576,
},
["Frappes déstabilisantes"] = {
1271577,
1271579,
1284963,
},
["[DNT] Vendors Visited - Cover"] = {
1271578,
},
["Cadavre altéré par le Vide"] = {
1271583,
},
["[DNT] Ancient Tablet"] = {
1271584,
},
["[DNT] Vendor - Horde - Cover"] = {
1271588,
},
["[DNT] Vendor - Alliance - Cover"] = {
1271592,
},
["[DNT] Abandoned Telecope"] = {
1271596,
},
["[DNT]Just for Make Timeline good"] = {
1271598,
},
["[DNT] Ansurek Defeat Scene"] = {
1271599,
},
["Écorchage au couteau"] = {
1271610,
},
["[DNT]Void"] = {
1271616,
1271627,
1271628,
1271629,
1271630,
1271631,
1271634,
},
["AI Brain - Generic - NPCs Interact: Set Partner Variable (Hufton)"] = {
1271621,
},
["[DNT] Tainted Page"] = {
1271622,
},
["[DNT] Shadowgraft Harness"] = {
1271625,
},
["AI Brain - Generic - NPCs Interact: Sparring (Hufton)"] = {
1271626,
},
["Crédence perdue dans la phase"] = {
1271633,
},
["Griffe jumelle"] = {
1271635,
1271636,
1271657,
},
["Ombre du Vide"] = {
1271650,
1271653,
1271658,
},
["[DNT] Ribbon, Medium"] = {
1271651,
},
["Traquenard d’adieu"] = {
1271661,
1271662,
1271671,
1271692,
},
["Fureur stellaire"] = {
1271663,
},
["Ping de campagne de Décimus"] = {
1271669,
1271752,
},
["Mode Guerre coché"] = {
1271673,
1271675,
},
["Bombe d’ombre"] = {
1271678,
1271679,
1271690,
1282138,
},
["Amanite folletête"] = {
1271680,
1287298,
},
["Faim maudite"] = {
1271681,
},
["Décochez !"] = {
1271682,
},
["Usure enneigée"] = {
1271683,
},
["Calmer le faucon-pérégrin"] = {
1271685,
},
["Drain de vie surpuissant"] = {
1271689,
},
["Âme fortifiée"] = {
1271694,
},
["Wyrm de mana délié"] = {
1271698,
},
["Cosmetic - Talk Set, Upper [DNT]"] = {
1271700,
1271701,
},
["12.0.5 Event - Prop Hunt - ADMIN"] = {
1271706,
},
["Déchiffrement de runes"] = {
1271713,
1271714,
},
["Récupérer une table de salle à manger amani"] = {
1271716,
},
["Récupérer un brasero amani suspendu"] = {
1271717,
},
["Récupérer une torche de voyage amani"] = {
1271718,
},
["Récupérer un autel de rituel amani"] = {
1271719,
},
["Récupérer un brûle-encens amani"] = {
1271720,
},
["Récupérer un tambour de guerre amani"] = {
1271721,
},
["Récupérer un visage amani colossal en pierre"] = {
1271722,
},
["Récupérer un brasero de Lumière du Vide"] = {
1271723,
},
["Récupérer un mannequin d’entraînement du Vide cosmique"] = {
1271724,
},
["Crachat entropique"] = {
1271725,
},
["Récupérer une console de contrôle domanaar"] = {
1271726,
},
["Récupérer un cristal d’invocation du Vide cosmique"] = {
1271727,
},
["Récupérer un tonneau cosmique"] = {
1271728,
},
["Récupérer une caisse du Vide cosmique"] = {
1271730,
},
["Récupérer une cache de Vide cosmique"] = {
1271731,
},
["Récupérer un orbe gravitationnel du Vide cosmique"] = {
1271732,
},
["Récupérer un orbe du Vide cosmique"] = {
1271733,
},
["Récupérer un orbe de commandement galactique"] = {
1271734,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack12.M2"] = {
1271735,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_Plate01.m2"] = {
1271736,
},
["Rune d’ancrage"] = {
1271737,
},
["Trait d’angoisse"] = {
1271741,
},
["Fendoir tourbillonnant"] = {
1271744,
},
["Agonie dévorante"] = {
1271745,
1271746,
},
["Pluie entropique"] = {
1271747,
1271750,
1271751,
1271756,
1281952,
1281955,
1281957,
},
["Swing cosmique"] = {
1271769,
},
["diver test"] = {
1271772,
},
["Porter la coupe de crabe"] = {
1271776,
1271780,
},
["Cieux de Pa’ku"] = {
1271778,
},
["[DNT] Port to Dornogal"] = {
1271779,
},
["Récupérer un pousse-pousse verni de Kun-Lai"] = {
1271782,
},
["Récupérer l’idole taillée d’Akil’zon, Loa de la victoire"] = {
1271784,
},
["Récupérer une bannière cosmique ouvragée"] = {
1271785,
},
["Récupérer une baignoire elfe élégante"] = {
1271786,
},
["Récupérer une baignoire elfe élégante vide"] = {
1271787,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Sofa_Medium01.m2"] = {
1271791,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_TableLight02.M2"] = {
1271792,
},
["Chancre d’épuisement"] = {
1271800,
1272126,
1272127,
},
["Play RTC: CH 5 Q04 Zul'jarra Is Healed (LQM)"] = {
1271801,
},
["Chancre des langages"] = {
1271802,
1272122,
1272123,
},
["Rampant ivre du Vide"] = {
1271804,
},
["[DNT] Break Stun"] = {
1271805,
},
["Récupérer un brise-vue pandaren doré"] = {
1271810,
},
["[DNT] Phase-Lost Furniture Pickup Ping"] = {
1271811,
},
["[DNT] Housing - Tutorial - 05 - Accept"] = {
1271812,
},
["[DNT] Housing - Tutorial - 05 - Complete"] = {
1271813,
},
["AI Brain - Generic - NPCs Interact: Sparring TEST (Hufton)"] = {
1271815,
},
["Lumière dans l’obscurité"] = {
1271817,
1271896,
1271934,
},
["Colline Meurtrière"] = {
1271821,
1271822,
},
["Set Partner Var TEST (Hufton)"] = {
1271837,
},
["Blessures aggravantes"] = {
1271839,
},
["Razeshi C."] = {
1271843,
},
["Spore de foyer de mycomancie"] = {
1271852,
1286908,
1286909,
1286989,
1286990,
1286991,
1286993,
1299014,
},
["AI Brain - Generic - NPCs Interact - Sparring: One-handed (Hufton)"] = {
1271869,
},
["[DNT] Generic Smoke Screen Aura"] = {
1271872,
},
["[DNT] Port to Silvermoon"] = {
1271884,
},
["Necromancy - Transform Invisible, Uninteractable on Periodic Trigger (JBO)"] = {
1271885,
1287867,
},
["[DNT] Skip Last Housing Tutorial"] = {
1271886,
1282156,
},
["[DNT] [UNUSED]"] = {
1271888,
},
["[DNT] Teleport to Sunken Temple"] = {
1271889,
},
["[DNT] Bench Delay 3 seconds"] = {
1271890,
},
["[DNT] Phase-Lost Furniture Drop-off Ping"] = {
1271899,
},
["Récupérer un écran de Zapotron 3000"] = {
1271900,
},
["[DNT] Wrong Object Warning"] = {
1271902,
},
["Surbrillance de Fureur-du-ciel"] = {
1271904,
},
["[DNT] Housing - Tutorials - Push Back to Adventure"] = {
1271905,
},
["[DNT] Remove Object Aura"] = {
1271906,
},
["Surbrillance d’Intelligence des arcanes"] = {
1271907,
},
["Surbrillance de Cri de guerre"] = {
1271909,
},
["Surbrillance de Marque du fauve"] = {
1271910,
},
["Surbrillance de Mot de pouvoir : Robustesse"] = {
1271911,
},
["Surbrillance de Bénédiction du bronze"] = {
1271912,
},
["Cleanup After Cutscene SFO [DNT]"] = {
1271916,
},
["Toucher sanctifié"] = {
1271918,
1271945,
},
["[DNT] Turn-in Trigger: Cradenza"] = {
1271922,
},
["New Warrior Talent [NYI]"] = {
1271924,
},
["Soins sur le terrain"] = {
1271926,
},
["Récupérer un paillasson naturellement classe"] = {
1271935,
},
["Récupérer un vase simplement décoré et les fleurs"] = {
1271936,
},
["Bouclier sacrificiel"] = {
1271958,
1273829,
},
["Commencer la tête de pont"] = {
1271965,
},
["Crachat de jaune d’œuf"] = {
1271966,
1271968,
1271969,
},
["Victoire éclatante"] = {
1271970,
1271973,
},
["Dominating Victory [DNT]"] = {
1271971,
},
["[DNT] Visibility"] = {
1271977,
1271979,
},
["Invocation de spécialiste de la vente du Gouffre"] = {
1271978,
1271983,
1271984,
},
["Bond de champion"] = {
1271985,
},
["Projection ren’dorei"] = {
1271986,
},
["Vidou"] = {
1271988,
},
["Sortie de la colline Meurtrière – invite de désactivation du mode Guerre"] = {
1271989,
1278112,
},
["Oreiller perdu dans la phase"] = {
1271991,
},
["Plateau de fromages perdu dans la phase"] = {
1271992,
},
["Flamant de décoration de jardin perdu dans la phase"] = {
1271993,
},
["Siège fait main perdu dans la phase"] = {
1271994,
},
["Marmite perdue dans la phase"] = {
1271995,
},
["Candélabre perdu dans la phase"] = {
1271996,
},
["Journaux perdus dans la phase"] = {
1271997,
},
["Mari perdu dans la phase"] = {
1271998,
},
["[DNT] Turn-in Trigger: Pillow"] = {
1271999,
},
["Tissage d’objets détachés"] = {
1272000,
},
["[DNT] Found Object Advert: Credenza"] = {
1272002,
},
["[DNT] Found Object Advert: Pillow"] = {
1272019,
},
["[DNT] Turn-in Trigger: Cheese Platter"] = {
1272022,
},
["[DNT] Turn-in Trigger: Lawn Flamingo"] = {
1272023,
},
["[DNT] Turn-in Trigger: Chair"] = {
1272024,
},
["[DNT] Turn-in Trigger: Cookpot"] = {
1272025,
},
["[DNT] Turn-in Trigger: Candelabra"] = {
1272026,
},
["[DNT] Turn-in Trigger: Books"] = {
1272027,
},
["[DNT] Turn-in Trigger: Husband"] = {
1272028,
},
["[DNT] Found Object Advert: Cheese Platter"] = {
1272029,
},
["[DNT] Found Object Advert: Lawn Flamingo"] = {
1272030,
},
["[DNT] Found Object Advert: Chair"] = {
1272031,
},
["[DNT] Found Object Advert: Cookpot"] = {
1272032,
},
["[DNT] Found Object Advert: Candelabra"] = {
1272033,
},
["[DNT] Found Object Advert: Books"] = {
1272034,
},
["[DNT] Found Object Advert: Husband"] = {
1272035,
},
["Plomberie éthérienne"] = {
1272036,
},
["Technologie éthérienne"] = {
1272037,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_Worgen_Bench_02.M2"] = {
1272039,
},
["Récupérer une boîte aux lettres de Totem-du-Tonnerre"] = {
1272040,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7NE_Nightelf_Chair03.M2"] = {
1272041,
},
["Récupérer une tapisserie amani en tisse-ciel"] = {
1272042,
},
["Récupérer une tapisserie amani en verteliane"] = {
1272043,
},
["Récupérer une tapisserie amani en terrepeau"] = {
1272044,
},
["Récupérer une torche elfe du Vide"] = {
1272045,
},
["Récupérer un feu de camp du Vide cosmique"] = {
1272046,
},
["Collecter une tapisserie amani bleue"] = {
1272047,
},
["Collecter une tapisserie amani verte"] = {
1272048,
},
["Collecter une tapisserie amani marron"] = {
1272049,
},
["Collect [DNT] [AUTOGEN] 12VDL_Arid_Tendril_Top_B01.m2"] = {
1272050,
},
["Collect [DNT] [AUTOGEN] 12VDL_Main_Plant_JellyPod_B02.m2"] = {
1272051,
},
["Collect [DNT] [AUTOGEN] 12VDL_Arid_Plant_GlowShrub_A03.m2"] = {
1272052,
},
["Collect [DNT] [AUTOGEN] 12VDL_Arid_Plant_VoidFingers_B01.m2"] = {
1272053,
},
["Récupérer une cellule de détention liée par le Vide"] = {
1272054,
},
["Récupérer une gueule du Vide chaotique"] = {
1272055,
},
["Collecter une caisse de stockage domanaar ouverte"] = {
1272056,
},
["Récupérer une caisse de stockage domanaar ficelée"] = {
1272057,
},
["Collect [DNT] [AUTOGEN] 12XP_Generic_BearTotem_Ice01.m2"] = {
1272058,
},
["Collect [DNT] [AUTOGEN] 12XP_Generic_ElementalFloatingRocks01.m2"] = {
1272059,
},
["Récupérer un cristal de tourment de l’imperator"] = {
1272060,
},
["Récupérer un œuf de trigore voltaïque"] = {
1272061,
},
["Récupérer un moteur rituel de l’Ost dévorant"] = {
1272063,
},
["Lame traîtresse"] = {
1272065,
1272080,
1273800,
},
["12.0 Z3 - Legends - Relic 07 - Course Client Scene - Delayed Boss Whisper to Mount Up [DNT]"] = {
1272070,
},
["Récupérer une barricade elfe du Vide robuste"] = {
1272087,
},
["Récupérer un tonneau elfe du Vide"] = {
1272088,
},
["Collect [DNT] [AUTOGEN] 12VE_VoidElf_Special_SingularityAnchor01_Base01.m2"] = {
1272089,
},
["Collect [DNT] [AUTOGEN] 12VE_VoidElf_Special_SingularityAnchor01_Bomb01.m2"] = {
1272090,
},
["Creuset des énergies erratiques"] = {
1272091,
},
["Peau de gardien"] = {
1272094,
1272097,
},
["Prestesse foudroyante"] = {
1272101,
},
["[DNT] Twilight Cultist Garb"] = {
1272103,
},
["Déguisement astucieux"] = {
1272108,
1273896,
},
["Crédule"] = {
1272110,
},
["[DNT] Scale for Void Assaults"] = {
1272111,
},
["Curse Surge 05 - Scenario Aura"] = {
1272121,
},
["Dague ankylosante"] = {
1272125,
},
["Mixture paralysante"] = {
1272132,
1272142,
1272146,
},
["Play RTC: CH 5 Q07 Epilogue (LQM)"] = {
1272134,
},
["[DNT] Remove Item - Complete"] = {
1272144,
},
["[DNT] Cancel Aura - Complete"] = {
1272145,
},
["12.0.5 Event - Prop Hunt - Label Bunny - CHEAT - Copy Prop"] = {
1272147,
},
["Don de vitesse"] = {
1272148,
1279743,
1279747,
1279752,
},
["Forgelame"] = {
1272153,
},
["Afflux primordial"] = {
1272154,
},
["Souffler la bougie"] = {
1272157,
},
["Bourse de marnes de Lumière du Vide de Gouffre"] = {
1272164,
},
["Jeune braisaile"] = {
1272165,
},
["Énergie universelle"] = {
1272175,
},
["Récupérer un banc en ardoise amani"] = {
1272177,
},
["Drapeau de la victoire galactique"] = {
1272178,
},
["Pulsation eccentromagique - non achetée"] = {
1272179,
},
["Création de diversion - non achetée"] = {
1272180,
},
["Enchantement de diversion - non acheté"] = {
1272181,
},
["Récupérer un râtelier d’armes elfe du Vide"] = {
1272186,
},
["Récupérer une malle elfe du Vide robuste ouverte"] = {
1272187,
},
["Collect [DNT] [AUTOGEN] 12VE_VoidElf_Storage_Crate04.m2"] = {
1272190,
},
["Récupérer une sacoche de voyage cosmique"] = {
1272191,
},
["Récupérer une tente en flèche ren’dorei"] = {
1272192,
},
["Collect [DNT] [AUTOGEN] 12VE_VoidElf_Structure_Tent02.m2"] = {
1272193,
},
["Déguisement de la secte du Crépuscule incomplet"] = {
1272225,
1272226,
},
["Peaufinage du déguisement"] = {
1272227,
},
["Prendre la capuche"] = {
1272228,
},
["[DNT] Remove From Untethered Space (Targeted)"] = {
1272249,
},
["[DNT] Remove House Hunting Time Out Auras"] = {
1272251,
},
["[DNT] One Time Gift of Gold"] = {
1272256,
},
["Infusion brûlante"] = {
1272260,
},
["[DNT] Clear Auras - Complete"] = {
1272264,
},
["Griffes mutilatrices"] = {
1272265,
},
["Tiens Tifilou"] = {
1272267,
},
["Exsangoissination"] = {
1272269,
1272270,
1272272,
1272297,
},
["Cape ombreuse"] = {
1272271,
1272582,
},
["PH: Prop Hunt - Battlefield - 20 players (4v4)"] = {
1272276,
},
["[DNT] Spawn Stolen Red Present - Tutorial Version"] = {
1272278,
},
["Donne Tifilou"] = {
1272279,
},
["[DNT] Bonfire Used"] = {
1272281,
},
["[DNT] Present - Player Returning - Tutorial Interact"] = {
1272282,
},
["[DNT] Present - Present Stealer - Visual - Tutorial"] = {
1272286,
},
["[DNT] Present - Shader - Tutorial"] = {
1272288,
},
["Mâchement"] = {
1272290,
},
["(DNT) Dungeons"] = {
1272292,
},
["(DNT) Raid"] = {
1272293,
},
["(DNT) World Boss"] = {
1272294,
},
["Bouclier béni par la Lumière"] = {
1272298,
},
["Bénédiction de toute-puissance"] = {
1272300,
1272321,
},
["Har'kuai Flavor - Haranir Youngling Puddle Jump - 01 Jump Charge Dest Extended [DNT]"] = {
1272302,
},
["[DNT] Titanic Failsafe Scene"] = {
1272304,
},
["Rituel cosmique"] = {
1272307,
},
["Économie d’énergie"] = {
1272308,
},
["[DNT] Local Vehicle - Carrying on Back (Cradenza)"] = {
1272309,
},
["Survol nécrotique"] = {
1272314,
},
["Har'kuai Flavor - Haranir Youngling Puddle Jump - 02 Splash Visual [DNT]"] = {
1272316,
},
["Nécromancie du Crépuscule"] = {
1272319,
},
["Explosion focalisée"] = {
1272320,
},
["AI Brain - Generic - Spell Visual: Sleep, 2 min"] = {
1272323,
},
["Écume primordiale"] = {
1272325,
1272344,
1280096,
},
["Potentiel réalisé"] = {
1272326,
},
["test (hufton)"] = {
1272330,
},
["Vortex stellaire"] = {
1272337,
1272450,
1272603,
1275778,
1275780,
1279703,
1279706,
},
["Étoiles filantes"] = {
1272339,
1282909,
1283436,
},
["12.0.5 Event - Prop Hunt - Achievements - Seeker - Team Gets All Hiders < 2min | Timer - 02:02"] = {
1272341,
},
["Poison Missile - Cosmetic"] = {
1272345,
1273400,
},
["[DNT] Cancel Convo and SAW In Progress Aura"] = {
1272348,
1272360,
},
["Bénédiction de zèle"] = {
1272350,
1272353,
1272388,
},
["Bénédiction d’Ori’kassi"] = {
1272351,
},
["Mots de sagesse"] = {
1272352,
},
["Collecter une grande pièce carrée"] = {
1272357,
},
["Clairvoyance prophétique"] = {
1272359,
},
["[DNT] Run \"Time to Go Home\" after delay"] = {
1272361,
},
["[DNT] Time to Go Home"] = {
1272362,
},
["Vision révélatrice"] = {
1272363,
},
["Focalisation aveugle"] = {
1272364,
},
["Récupérer une porte des égouts de Dalaran"] = {
1272373,
},
["Récupérer un tapis scarabée roulé"] = {
1272374,
},
["Récupérer une bannière à anneaux de l’aspirant"] = {
1272375,
},
["Force céleste"] = {
1272376,
},
["Récupérer une étagère murale de Valdrakken"] = {
1272377,
},
["Esprit zélé"] = {
1272380,
1272423,
1272425,
1276243,
1276476,
1276713,
1276719,
},
["Distorsion stellaire"] = {
1272384,
1272458,
1279704,
1279705,
},
["Curse Surge 04 - Scenario Aura"] = {
1272385,
},
["Récupérer un grrgl vert marin tout doux"] = {
1272391,
},
["Récupérer un grrgl marron tout doux"] = {
1272392,
},
["Récupérer un grrgl jaune paille tout doux"] = {
1272393,
},
["Récupérer un grrgl rouge sang tout doux"] = {
1272394,
},
["Récupérer un grrgl couleur boule de gomme tout doux"] = {
1272396,
1275765,
},
["Récupérer un grrgl violet tout doux"] = {
1272397,
},
["Récupérer un grrgl vert olive tout doux"] = {
1272398,
},
["Récupérer un grrgl prune tout doux"] = {
1272399,
},
["Récupérer un grrgl couleur tangerine tout doux"] = {
1272400,
},
["Récupérer un grrgl bleu saphir tout doux"] = {
1272401,
},
["Récupérer un grrgl vert trèfle tout doux"] = {
1272402,
},
["Récupérer un grrgl couleur pêche tout doux"] = {
1272403,
},
["Récupérer une fenêtre de jardin luxuriant"] = {
1272404,
},
["Trident foudroyant"] = {
1272408,
1280255,
1280256,
1280257,
1280263,
1280285,
},
["[DNT] Local Vehicle - Carrying on Back (Husband)"] = {
1272414,
},
["Spirale du feu solaire"] = {
1272415,
},
["Contemplation des abysses"] = {
1272416,
},
["Avatar de vindicte"] = {
1272426,
},
["Avatar du courroux"] = {
1272427,
},
["Avatar de protection"] = {
1272428,
},
["Morceaux de minerai"] = {
1272429,
1272433,
1275965,
1275967,
},
["Lames forgées d’âmes"] = {
1272432,
},
["Préparation des sels"] = {
1272438,
1273026,
},
["[DNT] Kill Credit: Helped Retrieve Objects"] = {
1272442,
},
["Auto-immobilisation et invisibilité (permanent)"] = {
1272445,
},
["Transfert de chi"] = {
1272452,
1272454,
},
["Instinct volatil"] = {
1272453,
1272462,
},
["Cuirasse d’ultradon"] = {
1272460,
},
["Signal de colis interdimensionnel"] = {
1272463,
},
["Taquet supplémentaire"] = {
1272464,
},
["Esprit de la guérisseuse"] = {
1272471,
},
["Avatar sacré"] = {
1272478,
1272489,
},
["Glas cosmique"] = {
1272479,
},
["Cloche cosmique"] = {
1272482,
},
["Récupérer un flacon sin’dorei verni"] = {
1272499,
},
["Récupérer une torche du Conseil des ombres"] = {
1272500,
},
["Récupérer un engrenage multifonction redimensionnable"] = {
1272501,
},
["Récupérer un gadget de défense de domicile"] = {
1272502,
},
["Récupérer un sac d’étouffante"] = {
1272504,
},
["Récupérer un bougeoir solaire de Dalaran"] = {
1272505,
},
["Récupérer un mur de trains joyeux de Mizanjoie"] = {
1272506,
},
["Récupérer une selle de rechange gilnéenne"] = {
1272507,
},
["Récupérer une bannière du cœur de la Forêt"] = {
1272509,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_PA_innBench_01.M2"] = {
1272510,
},
["Récupérer un berceau de flammes de Zul’Aman"] = {
1272511,
},
["Récupérer un brasero de tombe maléficié"] = {
1272512,
},
["Récupérer un attrape-maléfices amani"] = {
1272513,
},
["Collecter un canoë de pêche amani"] = {
1272514,
},
["Collecter une rame amani usée"] = {
1272515,
},
["Récupérer un couchage elfe du Vide"] = {
1272516,
},
["Récupérer un cabinet de curiosités de bon augure"] = {
1272517,
},
["Récupérer un bureau de maître des encres de bon augure"] = {
1272518,
},
["Récupérer un arbre de la fortune de bon augure"] = {
1272519,
},
["Récupérer une lanterne de carpe dorée de bon augure"] = {
1272520,
},
["Récupérer un lion impérial de bon augure"] = {
1272521,
},
["Crachat trouble"] = {
1272527,
1273159,
},
["Spawn Orb [DNT]"] = {
1272537,
},
["Étagère murale de Valdrakken"] = {
1272572,
},
["[DNT] Destroy Summoning Pylon Cosmetic"] = {
1272573,
},
["[DNT] Ping Reinforcements"] = {
1272574,
},
["Bannière du cœur de la Forêt"] = {
1272575,
},
["Brann-O-Vision 3000"] = {
1272576,
},
["Bannière à anneaux de l’aspirant"] = {
1272578,
},
["Voile ombreux"] = {
1272579,
},
["Selle de rechange gilnéenne"] = {
1272580,
},
["Tapis scarabée roulé"] = {
1272588,
},
["[dnt] Q03 - salt ai cast trigger"] = {
1272589,
},
["Tempêtes mantiques"] = {
1272590,
1272592,
1280911,
1280912,
},
["Explosion de parasites"] = {
1272598,
},
["Sainte ferveur"] = {
1272609,
1272666,
},
["[DNT] Gossip Cooldown Aura"] = {
1272610,
},
["[dnt] 12.0 Z1 - Q03 - Extra Action Button Aura (DAS)"] = {
1272612,
},
["Bougeoir solaire de Dalaran"] = {
1272614,
},
["Retirer la tenue de transmogrification"] = {
1272615,
1283375,
},
["Canalisation d’angoisse"] = {
1272616,
},
["Promouvoir le prospectus"] = {
1272650,
1291123,
},
["Miasme des failles"] = {
1272653,
},
["[DNT] Detect Invis - Quest Zone-Specific 1"] = {
1272661,
},
["Porte des égouts de Dalaran"] = {
1272662,
},
["12.0.5 Event - Prop Hunt - Achievements - Hider - Untagged - Full Round [MARKER]"] = {
1272663,
},
["Mur de trains joyeux de Mizanjoie"] = {
1272676,
},
["Arme du vent"] = {
1272678,
},
["Traction aqueuse"] = {
1272679,
},
["Donjon : flèche de Coursevent"] = {
1272680,
},
["Impact boursouflé"] = {
1272683,
},
["Agilité martiale"] = {
1272685,
},
["Gadget de défense de domicile"] = {
1272688,
},
["Agitateur d’angoisse d’Astalor"] = {
1272690,
1272693,
1272720,
},
["Vision ombreuse"] = {
1272691,
},
["[DNT] Umbral Sight - Distract"] = {
1272692,
},
["Piétinement culminant"] = {
1272694,
1272696,
1291484,
},
["FX Testing - Enchant Visual [DNT]"] = {
1272695,
},
["Angoisse excitée"] = {
1272698,
},
["Esprit du vengeur"] = {
1272699,
},
["Esprit de la défenseure"] = {
1272700,
},
["[DNT] Misplaced Unit Despawn Timer (30 sec)"] = {
1272706,
},
["Engrenage multifonction redimensionnable"] = {
1272707,
},
["Channel: Shadow Necromancy Ball (With Pool) [DNT]"] = {
1272709,
},
["Flacon sin’dorei verni"] = {
1272712,
},
["Channel: Void Necro Hands [DNT]"] = {
1272714,
},
["Sac d’étouffante"] = {
1272715,
},
["Révéler les adversaires invisibles"] = {
1272717,
},
["Donjon : Allée du meurtre"] = {
1272718,
},
["Teach Taxi Nodes - Founders Point - (POC)"] = {
1272721,
1272943,
1272944,
},
["Torche du Conseil des ombres"] = {
1272723,
},
["Teach Taxi Nodes - Razorwind Shores - (POC)"] = {
1272724,
},
["Donjon : terrasse des Magistères"] = {
1272725,
},
["Donjon : cavernes de Maisara"] = {
1272727,
},
["Teach Taxi Nodes - Both Neighborhoods - (POC)"] = {
1272728,
},
["Donjon : antre de Nalorakk"] = {
1272730,
},
["Donjon : le val Aveuglant"] = {
1272731,
},
["[DNT] Launch Threshold Breadcrumb"] = {
1272732,
},
["[DNT] To Launch or Not to Launch Breadcrumb"] = {
1272733,
},
["Donjon : arène de la Cicatrice du Vide"] = {
1272734,
},
["Donjon : point-nexus Xenas"] = {
1272735,
},
["Aura d’arrangement de logis"] = {
1272741,
},
["<DNT> Quest Credit"] = {
1272751,
1272752,
1272835,
1272839,
},
["Protection de lumière"] = {
1272756,
1272769,
},
["(DNT) Battlegrounds"] = {
1272757,
},
["[DNT] On Your Plot"] = {
1272762,
},
["12.0.5 Event - Prop Hunt - Achievements - Hider - Unfound - 1.5 min | Timer - 01:30"] = {
1272764,
},
["Wall 4 Trigger"] = {
1272768,
},
["Frappes singulières"] = {
1272770,
},
["Wall 1 Trigger"] = {
1272774,
},
["Traque-crépuscule"] = {
1272775,
},
["Invocation 101"] = {
1272780,
},
["Croc du tigre"] = {
1272781,
},
["Ascension venimeuse"] = {
1272782,
1272784,
},
["[DNT] AoE Un-Phase"] = {
1272783,
},
["Épreuves de chasse à la florafaune"] = {
1272785,
},
["[dnt] Anguish Channeling / Precast"] = {
1272786,
},
["[DNT] Talking Head: ZA Scenario C1 S3"] = {
1272788,
},
["Exploitation d’aura"] = {
1272792,
},
["[dnt] 12.0 Z1 - Prey Linear - Q03 - Periodic Anguish at Paladin"] = {
1272797,
},
["[DNT] Talking Head: ZA Scenario C2 S2"] = {
1272798,
},
["[DNT] Talking Head: ZA Scenario C3 S4"] = {
1272799,
},
["[dnt] Q03 Periodic Anguish Missiles Aura"] = {
1272802,
},
["Récupérer une préparation d’alchimie arakkoa"] = {
1272805,
},
["Récupérer une bouteille d’alchimie arakkoa"] = {
1272806,
},
["[DNT] Talking Head: ZA Scenario C4 S2"] = {
1272807,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7NE_Druid_StoneRune01.M2"] = {
1272808,
},
["Aura +1 000"] = {
1272811,
},
["Rafale abyssale"] = {
1272815,
1272820,
},
["Ingestion améliorée"] = {
1272817,
},
["Griffure infectieuse"] = {
1272824,
},
["Esprit roussi"] = {
1272832,
},
["Aura +10 000"] = {
1272833,
},
["Aura maximale"] = {
1272834,
},
["Aura -10 000"] = {
1272841,
},
["Lame ombreuse"] = {
1272842,
},
["Armure ancestrale des Haranir"] = {
1272845,
},
["Rage folle d’Aln"] = {
1272846,
},
["Invocation 404"] = {
1272848,
1273856,
},
["Tranchant d’initiation"] = {
1272849,
1272850,
},
["Normal Prey Kill Cleanup [DNT]"] = {
1272851,
},
["Scintillombre"] = {
1272852,
},
["Griffon des Malvoie"] = {
1272853,
},
["Médusa"] = {
1272858,
1302962,
},
["[dnt] Channel: Anguish Beam to Target"] = {
1272860,
},
["[DNT] Holding Arm Bone"] = {
1272865,
},
["Aura de lumière"] = {
1272867,
},
["Récupérer une table souterraine décorée"] = {
1272869,
},
["Récupérer un étal de marchandage de Terreau"] = {
1272870,
},
["Récupérer un bol de Terreau en céramique"] = {
1272871,
},
["Récupérer des bougies de Zaralek"] = {
1272872,
},
["Récupérer une arche de Terreau"] = {
1272873,
},
["Récupérer une jarre flairane poisseuse"] = {
1272874,
},
["Récupérer un escargot de transport de Zaralek"] = {
1272875,
},
["Récupérer de l’encens au parfum capiteux"] = {
1272876,
},
["Récupérer une table souterraine sous-décorée"] = {
1272877,
},
["Récupérer un pot sur roues de Terreau"] = {
1272878,
},
["Récupérer un seau du maître du four"] = {
1272879,
},
["Marché de Xal’atath : lié par le Vide"] = {
1272895,
},
["[DNT] Destroy Summoning Pylon - Ping Bunny"] = {
1272898,
},
["[DNT] Niffen Loamm Wheelpot"] = {
1272901,
},
["Tromperie illusoire"] = {
1272903,
1272933,
1272935,
1272972,
1273098,
},
["[dnt] Dispel Magic Visuals"] = {
1272938,
},
["Floraison tellurique"] = {
1272939,
1272942,
},
["[DNT] Niffen Loamm Wheelpot - Giant"] = {
1272940,
},
["[dnt] Summon Coalesced Anguish"] = {
1272945,
},
["Œil d’Anténorian"] = {
1272946,
1272948,
1273005,
1273121,
},
["Détermination de traque-poisson"] = {
1272951,
},
["[DNT] Approach Ping"] = {
1272952,
},
["[DNT] Offering Ping"] = {
1272953,
},
["[DNT] Coalesced Anguish summon missile"] = {
1272956,
1305722,
1305726,
1306751,
},
["Chasseur ou chasseuse de démons elfe du Vide"] = {
1272958,
},
["Curse Surge 02 - Scenario Aura"] = {
1272961,
},
["[DNT] Void Power - Update Stacks"] = {
1272969,
},
["Tentacules cosmiques"] = {
1272971,
},
["[DNT] Title"] = {
1272974,
1273016,
1273018,
1277737,
1277740,
},
["[DNT] Combat Phase Aura"] = {
1272983,
},
["Sombrevoie – tête parlante de Thalyssra – étape 2"] = {
1272985,
},
["Sombrevoie – tête parlante de Thalyssra – étape 3"] = {
1272986,
},
["Sombrevoie – tête parlante de Thalyssra – étape 4"] = {
1272987,
},
["Assassinat précis"] = {
1272989,
},
["12.0.0 [BEH] Holy Bolt Volley - IGC"] = {
1272992,
},
["Muqueuse fraîche"] = {
1272996,
},
["Victuailles de la tempête du Vide"] = {
1272997,
},
["Nécessaire de fin de jeu"] = {
1272998,
},
["Collecter une pièce circulaire sombre"] = {
1273003,
1276735,
},
["Impact de barrage de venin"] = {
1273014,
},
["Célérité silencieuse"] = {
1273017,
},
["12.0.5 Event - Prop Hunt - Achievements - Hider - Full Win None Tagged [MARKER]"] = {
1273022,
},
["[dnt] Q06 - salt ai cast trigger"] = {
1273025,
},
["[DNT] Bones Cosmetic Aura"] = {
1273029,
},
["Cri glaçant"] = {
1273034,
},
["Victimes multiples"] = {
1273035,
},
["Lancer le crâne"] = {
1273036,
1291574,
},
["Lancer l’autre bras"] = {
1273037,
1291601,
},
["Récupérer un jeu de société « En pogne »"] = {
1273056,
},
["Renforts sacrés"] = {
1273058,
1273066,
},
["Bouteille d’alchimie arakkoa"] = {
1273064,
},
["Préparation d’alchimie arakkoa"] = {
1273070,
},
["Exécution de masse"] = {
1273075,
},
["Portail vers Raz-de-Néant"] = {
1273076,
},
["Portail vers Terreau"] = {
1273078,
},
["Mod Scale 90-110% + Illusion Cosmetic"] = {
1273079,
},
["[DNT] Blood Pool"] = {
1273080,
1277897,
},
["Lancer la viande"] = {
1273082,
1273083,
1291387,
},
["Obédience à Astalor"] = {
1273088,
},
["[dnt] 12.0 Z1 - Q06 - Extra Action Button Aura (DAS)"] = {
1273090,
},
["Bouclier de brume d’eau"] = {
1273091,
1273150,
},
["Summon T1 - Writhing Young"] = {
1273092,
1290825,
},
["Summon T2 - Writhing Young"] = {
1273095,
},
["Frappe de guerrier de la Lumière"] = {
1273099,
},
["<DNT> Egg Warning"] = {
1273100,
1273111,
},
["Complete Ingredients Task - Blessing Increase Cover Spell (ERW)"] = {
1273101,
},
["Médaillon de lynx porte-bonheur"] = {
1273106,
},
["Ensemble : habits cramoisis de courtisan"] = {
1273109,
},
["[DNT] Event Complete - Push Loot"] = {
1273127,
},
["Kai"] = {
1273131,
},
["Récupérer un portail de transposition du Consortium désactivé"] = {
1273136,
},
["Récupérer un plat flairan copieux"] = {
1273137,
},
["Récupérer un pilier brasero de Zul’Aman"] = {
1273138,
},
["Collect [DNT] [AUTOGEN] 12DU_MaisaraHills_Ritual_EncounterAltar01.M2"] = {
1273139,
},
["Blessing Visual - Soul Missile [DNT]"] = {
1273142,
},
["Acuité mortelle"] = {
1273147,
1277131,
1277134,
1277136,
},
["Détermination à toute épreuve"] = {
1273148,
},
["(DNT) Arcantina 08 - Nisha and Cyrus"] = {
1273151,
},
["Voie de l’étoile filante"] = {
1273154,
},
["Lacération du raptor !"] = {
1273155,
1275630,
},
["Requiem mortel"] = {
1273158,
1273375,
1286915,
},
["Présence nécrotique"] = {
1273161,
},
["[DNT] Shoot - Recoil"] = {
1273162,
},
["Renforcement d’éclats du Fléau"] = {
1273298,
},
["[dnt] Q06 Periodic Anguish Missiles Aura"] = {
1273299,
},
["[dnt] 12.0 Z1 - Prey Linear - Q06 - Periodic Anguish at Player"] = {
1273300,
},
["Vitesse de la victoire"] = {
1273301,
},
["[dnt] Player Channels Onto Crystal with Astalor"] = {
1273307,
1273310,
},
["Chaleur d’un feu froid"] = {
1273308,
},
["[DNT] Name Override - Karybdos"] = {
1273309,
},
["[DNT] Name Override - Gorgarus"] = {
1273311,
},
["[DNT] Name Override - Carnidon"] = {
1273315,
},
["Chasse sans fin"] = {
1273319,
},
["Faites votre offrande"] = {
1273321,
},
["Flamme d’éther"] = {
1273322,
},
["[DNT] Make Offering Boss Emote"] = {
1273325,
},
["Ténacité !"] = {
1273331,
1283780,
},
["Flux détendu"] = {
1273337,
1286521,
},
["Moment de simplicité"] = {
1273340,
},
["Surbrillance d’amélioration de raid (verrouillage logiciel)"] = {
1273352,
},
["AI Brain - Generic - Spell Visual: Flight Touchdown [SitGroundDown] (Hufton)"] = {
1273355,
},
["Barrière solaire"] = {
1273356,
1273358,
},
["Granule de soleil étincelant"] = {
1273357,
1294776,
},
["Héritages d’Atal’Aman : carquois"] = {
1273365,
},
["Stratégie gagnante"] = {
1273371,
},
["Étape 3"] = {
1273378,
},
["Fil affûté"] = {
1273390,
},
["Flamme rampante"] = {
1273394,
},
["Préparatifs achevés"] = {
1273396,
},
["[DNT] Talking Head: Scenario C1 S1"] = {
1273397,
},
["Pierre de foyer de garde-cœur"] = {
1273401,
1273403,
},
["Angoisse revendiquée"] = {
1273407,
1283553,
},
["Allure glorieuse !"] = {
1273418,
},
["Étape 4"] = {
1273446,
},
["Étape 5"] = {
1273452,
},
["Plénitude permanente"] = {
1273481,
},
["Apparition périodique"] = {
1273728,
1276347,
},
["Rejeton sinueux"] = {
1273804,
1276351,
},
["Impact de rejeton sinueux"] = {
1273816,
1276642,
},
["Les bases de l’invocation"] = {
1273875,
},
["[dnt] 12.0 - Prey Linear - Q05 - Reclaim Anguish Singleton"] = {
1274158,
},
["Random Frontal Missiles [DNT]"] = {
1274242,
1274276,
},
["Chasse patiente"] = {
1274316,
},
["Récupérer une statue de fierté pérégrine"] = {
1274824,
},
["Bouclier du nexus"] = {
1275056,
},
["Miasme noir"] = {
1275059,
},
["[DNT] Arcane Dome - On Enter"] = {
1275121,
},
["Transposeur du sanctum"] = {
1275541,
},
["Kill Credit - Reclaim Anguish (DNT)"] = {
1275547,
},
["Récupérer une holo-jonction draeneï"] = {
1275561,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_WaterWell01.M2"] = {
1275562,
},
["[DNT]6.0 Dungeon - Skyrech - Boss 1 - Deathplane"] = {
1275563,
1275564,
},
["[DNT]6.0 Dungeon - Skyrech - Boss 3 - Deathplane"] = {
1275573,
},
["[DNT]6.0 Dungeon - Skyrech - Boss 4 - Deathplane"] = {
1275574,
},
["[DNT]Sleep Visual Only"] = {
1275582,
},
["[DNT] Void Essence Power Bar"] = {
1275594,
},
["[DNT] Overkafanated Spline 01 - Horde"] = {
1275595,
1286446,
},
["[DNT] Overkafanated Spline 02 - Horde"] = {
1275596,
1286447,
},
["Encens végétal"] = {
1275598,
},
["[DNT] Lorewalking Elves: Catch Up Teleport"] = {
1275600,
1275601,
1275602,
1275603,
1275604,
1275605,
},
["[DNT] Jumping Puzzle Trigger Visual"] = {
1275633,
},
["Filet magique"] = {
1275638,
},
["[DNT] Generic - Update Interaction"] = {
1275652,
},
["[dnt] 12.0 Z1 - Prey Linear - Q02 - Periodic Anguish at Target"] = {
1275656,
},
["Zone de tremblement d’écran"] = {
1275686,
},
["Luxomax 5000"] = {
1275698,
},
["[DNT] Generic Invis"] = {
1275702,
},
["Grande faim"] = {
1275705,
},
["Retirer les boucliers du nexus"] = {
1275708,
},
["Escargot de course"] = {
1275717,
1275722,
1275726,
1275727,
},
["Arsenal : Lame du Crépuscule"] = {
1275718,
},
["Invocation de dauphin affamé"] = {
1275731,
},
["Récupérer un auvent amani fortifié"] = {
1275754,
},
["Disparition du dauphin de transport"] = {
1275756,
},
["Récupérer un grrgl rouge tomate tout doux"] = {
1275763,
},
["Récupérer un grrgl jaune citron tout doux"] = {
1275764,
},
["Récupérer un grrgl menthe tout doux"] = {
1275766,
},
["Récupérer un grrgl magenta tout doux"] = {
1275767,
},
["Récupérer un grrgl coucher de soleil tout doux"] = {
1275768,
},
["Récupérer un grrgl mauve tout doux"] = {
1275769,
},
["[DNT] Hovering, Wreath, Medium"] = {
1275770,
},
["Récupérer un grrgl nacré tout doux"] = {
1275771,
},
["[DNT] Lost Object Hint Visual - Distant Beacon"] = {
1275772,
},
["Récupérer un grrgl noir charbon tout doux"] = {
1275773,
},
["Récupérer un grrgl noir onyx tout doux"] = {
1275774,
},
["Récupérer un grrgl lumineux tout doux"] = {
1275775,
},
["Récupérer un grrgl vert genévrier tout doux"] = {
1275776,
},
["Ajout d’invocation 05"] = {
1275783,
1275784,
},
["Distribution du courrier"] = {
1275790,
1275829,
1276296,
1276316,
1276349,
1276350,
1276362,
1276497,
},
["Infestation visqueuse"] = {
1275800,
},
["Soumission à la guerre"] = {
1275807,
1275808,
1277229,
},
["Poids de la guerre"] = {
1275813,
1275814,
},
["Ruée téméraire"] = {
1275817,
1275818,
},
["[DNT] Kill Credit Area Trigger"] = {
1275819,
},
["Soumission à la flamme"] = {
1275820,
1275821,
1277224,
1284720,
},
["[DNT] Quest Available"] = {
1275840,
1275987,
1275988,
1275989,
1275990,
1275991,
1275992,
1275993,
1275994,
1275995,
1275996,
1275997,
1275998,
1275999,
1276000,
1276001,
1276002,
1276003,
1276004,
1276005,
1276006,
1276007,
1276008,
1276009,
1276010,
1276011,
},
["Retirer les ornements de bouclier du nexus"] = {
1275849,
},
["Protégez les jeunes"] = {
1275854,
1275855,
},
["Soumission à la victoire"] = {
1275860,
1275861,
1277226,
},
["[DNT] Snail Mail Cleanup Cancel Auras"] = {
1275862,
},
["[DNT] Abandon All Snail Mail Quests"] = {
1275869,
1276382,
},
["Bénédictions de pestilence"] = {
1276573,
},
["Ensemble : habits viridiens de courtisan"] = {
1275879,
},
["Ensemble : habits azur de courtisan"] = {
1275881,
},
["Ensemble : habits ombreux de courtisan"] = {
1275882,
},
["Ensemble : habits lumineux de courtisan"] = {
1275883,
},
["Ensemble : vêtements cramoisis d’augure"] = {
1275884,
},
["[DNT] Snail Mail Cleanup"] = {
1275891,
},
["Ensemble : vêtements viridiens d’augure"] = {
1275892,
},
["Ensemble : vêtements azur d’augure"] = {
1275893,
},
["Ensemble : vêtements ombreux d’augure"] = {
1275894,
},
["Ensemble : vêtements lumineux d’augure"] = {
1275896,
},
["[DNT] Snail Mail Pick New Quest - Quest Complete"] = {
1275898,
1276398,
1276400,
1276401,
1276402,
1276403,
1276404,
1276405,
1276406,
1276407,
1276408,
1276409,
1276410,
1276411,
1276412,
1276413,
1276415,
1276416,
1276417,
1276418,
1276419,
1276420,
1276421,
1276422,
1276423,
1276424,
1276425,
},
["[DNT] Snail Mail Pick New Quest"] = {
1275899,
1276659,
1276701,
},
["Conversation – L’éveil des anciens"] = {
1275959,
},
["Tourbillon maudit"] = {
1275961,
},
["Lien dimensionnel"] = {
1276062,
},
["[DNT] Endeavor Cover Aura"] = {
1276064,
},
["[DNT] Update Incense"] = {
1276065,
},
["Bond dans l’inconnu"] = {
1276075,
1311901,
},
["Lâcher l’encens"] = {
1276077,
},
["Ramassage d’encens"] = {
1276079,
},
["Présence victorieuse"] = {
1276084,
},
["Rendement garanti"] = {
1276087,
},
["Chute dans l’inconnu"] = {
1276090,
1311902,
},
["Ensorcellement de la flamme"] = {
1276097,
},
["[DNT] Channel Visual"] = {
1276098,
},
["Moisson guerrière"] = {
1276106,
},
["Enclume dorée de Lune-d’Argent"] = {
1276108,
},
["Portemanteau ornemental de Lune-d’Argent"] = {
1276109,
},
["Portemanteau doré de Lune-d’Argent"] = {
1276110,
},
["Enclume ren’dorei"] = {
1276111,
},
["Marteau d’artisanat ouvragé"] = {
1276112,
},
["Récupérer de la terre de Terreau"] = {
1276120,
},
["[DNT] Create Incense Aura"] = {
1276122,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Decor_DraperySet05.m2"] = {
1276124,
},
["Jeune créature nourrie"] = {
1276125,
},
["Récupérer un grrgl du Vide tout doux"] = {
1276129,
},
["Récupérer un grrgl de gangrène tout doux"] = {
1276130,
},
["Récupérer un grrgl nacré fantomatique doux"] = {
1276131,
},
["Récupérer un grrgl émeraude tout doux"] = {
1276132,
},
["Récupérer un grrgl métallique tout doux"] = {
1276133,
},
["Récupérer un grrgl verdoyant tout doux"] = {
1276134,
},
["Récupérer un grrgl bleu roi tout doux"] = {
1276135,
},
["Récupérer un grrgl turquoise tout doux"] = {
1276136,
},
["Récupérer un grrgl ocre tout doux"] = {
1276137,
},
["Récupérer une pierre de gué à floraison printanière"] = {
1276140,
},
["Récupérer un brise-vue à floraison printanière"] = {
1276141,
},
["Récupérer une paire de pierres de gué à floraison printanière"] = {
1276142,
},
["Récupérer un trio de pierres de gué à floraison printanière"] = {
1276143,
},
["Récupérer un ensemble de pierres de gué à floraison printanière"] = {
1276144,
},
["[DNT] Fake Quest Shader and Sparkles"] = {
1276154,
1281905,
1304228,
},
["Combiner les pièces"] = {
1276160,
},
["Flambée de victoire"] = {
1276175,
},
["Flambée d’embuscade"] = {
1276176,
},
["Flambée d’efficacité"] = {
1276178,
},
["Insensible aux odeurs"] = {
1276179,
},
["Flambée du berserker"] = {
1276180,
},
["Suprématie d’Argus : geôlier antoréen"] = {
1276182,
},
["Reflux gastrique"] = {
1276185,
1276193,
1276220,
1278054,
1278055,
1278056,
},
["Armed [DNT]"] = {
1276187,
},
["Changement de quart de la garde"] = {
1276227,
},
["Lancer Le rassemblement des Elfes"] = {
1276235,
},
["[DNT] Object of Interest Outline"] = {
1276236,
},
["Déguisement d’Orc de l’Arcantina"] = {
1276240,
},
["Lancer La bataille du pont"] = {
1276244,
},
["Lancer L’aube d’un nouveau Puits"] = {
1276246,
},
["Souffle de feu auroral"] = {
1276247,
1276373,
},
["Déguisement d’Orque de l’Arcantina"] = {
1276253,
},
["12.0 Local 13 Q03a Accept Hannan Leaves (JKP)"] = {
1276256,
1282413,
},
["Réintégration"] = {
1276276,
1276278,
1276369,
1276435,
1276440,
},
["Suprématie d’Argus : vierge funeste"] = {
1276282,
},
["Suprématie d’Argus : inquisiteur antoréen"] = {
1276283,
},
["Lacération du lynx porte-bonheur"] = {
1276284,
},
["12.0 [DNT] OLD (JKP)"] = {
1276290,
},
["Curse Surge 03 - Scenario Aura"] = {
1276295,
},
["Invocation d’une grenouille nocive"] = {
1276331,
1276332,
1276740,
1276741,
1276742,
1277379,
1277381,
},
["Bond venimeux"] = {
1276335,
1276336,
1276338,
},
["Sonar"] = {
1276337,
},
["Gelée venimeuse"] = {
1276341,
1276343,
1276344,
1276345,
1276346,
1277039,
1277097,
1281911,
1281912,
1284651,
},
["Vilebranch Totem [DNT]"] = {
1276352,
},
["Invocation d’un loup vilcroc"] = {
1276353,
1276354,
1276781,
1276782,
1277395,
1277396,
},
["[DNT] Create Key Part"] = {
1276360,
1276431,
},
["Invocation d’une mère des couvées"] = {
1276384,
1276385,
1276387,
},
["Tas d’os imprégnés"] = {
1276391,
},
["Éclosions de crachetins"] = {
1276392,
1276393,
1313540,
},
["Halo d’aube agitée"] = {
1276399,
1276427,
1276436,
1276468,
1276470,
},
["Princesse Massacre"] = {
1276430,
},
["Main dominante"] = {
1276433,
},
["[DNT]Spawn visual"] = {
1276439,
},
["Grimoire : seigneur des diablotins"] = {
1276452,
},
["Grimoire : ravageur gangrené"] = {
1276467,
},
["Début de distribution"] = {
1276473,
1276478,
},
["[DNT] See Dolphin Chest 1"] = {
1276474,
},
["[DNT] See Dolphin Chest 2"] = {
1276475,
},
["[DNT] Detect Dolphin Chest 2"] = {
1276479,
},
["[DNT] Detect Dolphin Chest 1"] = {
1276480,
},
["Étincelle brûlante"] = {
1276485,
},
["La dernière lumière"] = {
1276487,
1276495,
1276503,
1276515,
1276523,
1288932,
1289760,
1289766,
1292446,
},
["Explosion de l’âme"] = {
1276488,
},
["Récupérer une statue de gloire pérégrine"] = {
1276489,
},
["[DNT] Leyline Visual"] = {
1276513,
},
["Paradis et enfer"] = {
1276524,
1276525,
1276526,
1276527,
1287445,
},
["[DNT] Has Helped Sniffenseeker 01"] = {
1276546,
},
["[DNT] Has Helped Sniffenseeker 02"] = {
1276548,
},
["[DNT] Has Helped Sniffenseeker 03"] = {
1276549,
},
["[DNT] Has Helped Sniffenseeker 04"] = {
1276550,
},
["[DNT] Has Helped Sniffenseeker 05"] = {
1276551,
},
["[DNT] Has Helped Sniffenseeker 06"] = {
1276552,
},
["[DNT] Sniffenseeker Guardian"] = {
1276553,
},
["[DNT] Sniffenseeker Guardian Aura"] = {
1276554,
},
["[DNT] Demo Shout"] = {
1276555,
},
["[DNT] Unlock - Pangolin"] = {
1276561,
},
["[DNT] Unlock - Capybara"] = {
1276562,
},
["[DNT] Unlock - Threshadon"] = {
1276563,
},
["[DNT] Unlock - Snapdragon"] = {
1276564,
},
["[DNT] Unlock - Mammoth"] = {
1276565,
},
["[DNT] Unlock - Spider"] = {
1276566,
},
["[DNT] Unlock - Rat"] = {
1276567,
},
["[DNT] Unlock - Shark"] = {
1276568,
},
["[DNT] Unlock - Forest"] = {
1276569,
},
["Bénédictions de la médecine"] = {
1276570,
},
["Bénédictions des enfants"] = {
1276571,
},
["Bénédictions des profondeurs"] = {
1276572,
},
["Bénédictions des voyages"] = {
1276574,
},
["Bénédictions du subterfuge"] = {
1276575,
},
["Bénédictions d’abondance"] = {
1276576,
},
["Quitter l’espace détaché"] = {
1276577,
},
["Bénédictions du péril"] = {
1276578,
},
["Bénédictions de la croissance"] = {
1276579,
},
["[DNT] Exit Phase Wading EAB"] = {
1276580,
},
["[DNT] Unit of Interest Gears (<20 yds)"] = {
1276582,
1313469,
},
["Déferlement de roche mère"] = {
1276586,
},
["[DNT] Despawn Dolphin"] = {
1276589,
},
["[DNT] Scent Trail 1 Area Fill"] = {
1276590,
},
["Ennui du dauphin"] = {
1276591,
},
["Invocation venimeuse"] = {
1276603,
},
["Embobinage"] = {
1276626,
},
["Passage au niveau 90 de Midnight"] = {
1276629,
},
["[DNT] Loa Blessings - Reset"] = {
1276633,
},
["Récupérer une table de stockage élégante"] = {
1276634,
},
["Récupérer une bassine elfe élégante"] = {
1276636,
},
["[DNT] Loa Blessings - Unlock"] = {
1276637,
},
["Summon T1 - Soulcaller Spawn"] = {
1276643,
},
["Prendre un air innocent"] = {
1276649,
},
["Anu’shalla, Guide de l’Ombre"] = {
1276650,
},
["[DNT]Spirit Encounter Start"] = {
1276656,
},
["Portails stabilisés"] = {
1276661,
},
["Rune de Vantus : Belo’ren, enfant d’Al’ar"] = {
1276666,
1276669,
},
["[DNT] Test Aura Stacks"] = {
1276668,
},
["Fibre d’agonie vivante"] = {
1276677,
1276678,
1276680,
},
["Combat habile"] = {
1276679,
},
["Rune de Vantus : Glas de minuit"] = {
1276682,
},
["Rune de Vantus : L’ura"] = {
1276683,
},
["Rune de Vantus : Chimaerus, la divinité ineffable"] = {
1276685,
1276686,
},
["Rune de Vantus : imperator Averzian"] = {
1276687,
1276688,
},
["Recherches olfactives – temps mort 01"] = {
1276690,
},
["Rune de Vantus : Vorasius"] = {
1276691,
1276698,
},
["Livraison suivie à la trace"] = {
1276694,
1276696,
1276697,
1276703,
},
["Recherches olfactives – temps mort 02"] = {
1276695,
},
["Recherches olfactives – temps mort 03"] = {
1276699,
},
["Rune de Vantus : roi déchu Salhadaar"] = {
1276704,
1276705,
},
["Rune de Vantus : Vaelgor et Ezzorak"] = {
1276708,
1276709,
},
["Rune de Vantus : avant-garde lumaveuglée"] = {
1276711,
1276712,
},
["Rune de Vantus : Couronne du cosmos"] = {
1276714,
1276715,
},
["[DNT] Sniffenseeker Timeout 01 - Convo"] = {
1276728,
},
["[DNT] Sniffenseeker Timeout 02 - Convo"] = {
1276729,
},
["[DNT] Sniffenseeker Timeout 03 - Convo"] = {
1276732,
},
["Cosmetic - On Fire (Ghostly) [DNT]"] = {
1276733,
},
["Oblation tyrannique"] = {
1276746,
1276767,
},
["Récupérer une effigie de magistère de la Traque"] = {
1276749,
},
["Récupérer une effigie de bricoleur de la Traque"] = {
1276751,
},
["Vents dévastateurs"] = {
1276752,
1276770,
},
["Récupérer une effigie éthérienne de la Traque"] = {
1276753,
},
["Récupérer une effigie de briseur de la Traque"] = {
1276754,
},
["Récupérer une effigie amani de la Traque"] = {
1276755,
},
["Récupérer une effigie rutaani de la Traque"] = {
1276756,
},
["Récupérer une effigie de redresseur de torts de la Traque"] = {
1276757,
},
["Récupérer une effigie de consul de la Traque"] = {
1276758,
},
["Récupérer une effigie d’exécuteur de la Traque"] = {
1276760,
},
["Récupérer une effigie de chevalier errant de la Traque"] = {
1276761,
},
["Récupérer une effigie de misérable de la Traque"] = {
1276763,
},
["Récupérer une effigie de parlépine de la Traque"] = {
1276765,
},
["Récupérer une effigie crépusculaire de la Traque"] = {
1276766,
},
["Récupérer un buste de magistère de la Traque"] = {
1276768,
},
["Récupérer un buste de bricoleur de la Traque"] = {
1276769,
},
["Résurgence de héraut"] = {
1276771,
},
["Récupérer un buste éthérien de la Traque"] = {
1276772,
},
["Récupérer un buste de briseur de la Traque"] = {
1276773,
},
["Récupérer un buste amani de la Traque"] = {
1276774,
},
["Récupérer un buste rutaani de la Traque"] = {
1276775,
},
["Récupérer un buste de redresseur de torts de la Traque"] = {
1276776,
},
["Récupérer un buste de consul de la Traque"] = {
1276777,
},
["Récupérer un buste d’exécuteur de la Traque"] = {
1276778,
},
["Récupérer un buste de chevalier errant de la Traque"] = {
1276779,
},
["Récupérer un buste de misérable de la Traque"] = {
1276780,
},
["Récupérer un buste de parlépine de la Traque"] = {
1276783,
},
["Lore Object [DNT]"] = {
1276784,
1276949,
1276991,
1276992,
1276996,
1276997,
1276998,
},
["Récupérer un buste crépusculaire de la Traque"] = {
1276785,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Crafting_Tongs01.m2"] = {
1276786,
},
["Adaptation du monde"] = {
1276787,
},
["[DNT] Anu'shalla, Shadow's Guidance Unlocked"] = {
1276806,
},
["Monnaie de Ravenholdt"] = {
1276809,
},
["[DNT]Paladins Mythic Full Energy (153s)"] = {
1276825,
},
["[DNT]Paladins Power Bar Color"] = {
1276827,
},
["[DNT] Bee Speed Boost"] = {
1276877,
},
["[DNT] Despawn Bees"] = {
1276879,
},
["[DNT] Arcane Acrobatics BACKUP"] = {
1276882,
},
["Profonde angoisse"] = {
1276883,
},
["Averse du Vide"] = {
1276884,
},
["[DNT] Cat Vehicle Summon NOT USED"] = {
1276888,
},
["[DNT] Endeavor Callout - Horde - Halfway 01"] = {
1276891,
},
["[DNT] Endeavor Callout - Horde - Halfway 02"] = {
1276892,
},
["[DNT] Endeavor Callout - Horde - Halfway 03"] = {
1276893,
},
["Transmutation de noyau du Vide élémentaire"] = {
1276894,
},
["[DNT] Endeavor Callout - Alliance - Halfway 01"] = {
1276895,
},
["[DNT] Endeavor Callout - Alliance - Halfway 02"] = {
1276896,
},
["[DNT] Endeavor Callout - Alliance - Halfway 03"] = {
1276897,
},
["[DNT] Endeavor Callout - Horde - Complete 01"] = {
1276898,
},
["[DNT] Endeavor Callout - Horde - Complete 02"] = {
1276899,
},
["[DNT] Endeavor Callout - Horde - Complete 03"] = {
1276900,
},
["[DNT] Endeavor Callout - Alliance - Complete 01"] = {
1276901,
},
["[DNT] Endeavor Callout - Alliance - Complete 02"] = {
1276902,
},
["[DNT] Endeavor Callout - Alliance - Complete 03"] = {
1276903,
},
["[DNT] Endeavor Callout - Horde - Start 05"] = {
1276904,
},
["[DNT] Endeavor Callout - Horde - Start 01"] = {
1276905,
},
["[DNT] Endeavor Callout - Horde - Start 03"] = {
1276906,
},
["[DNT] Endeavor Callout - Horde - Start 02"] = {
1276907,
},
["[DNT] Endeavor Callout - Horde - Start 04"] = {
1276909,
},
["[DNT] Endeavor Callout - Alliance - Start 05"] = {
1276910,
},
["[DNT] Endeavor Callout - Alliance - Start 01"] = {
1276911,
},
["[DNT] Endeavor Callout - Alliance - Start 03"] = {
1276912,
},
["[DNT] Endeavor Callout - Alliance - Start 02"] = {
1276913,
},
["[DNT] Endeavor Callout - Alliance - Start 04"] = {
1276914,
},
["Say Text (DNT)"] = {
1276917,
},
["[DNT] Shadow Chisel Camera Effect"] = {
1276918,
},
["[DNT] Steward Callouts"] = {
1276932,
},
["[DNT] Event Exit - Surface"] = {
1276944,
1278274,
1287369,
},
["Bouclier imprégné"] = {
1276945,
},
["Curse Surge 01 - Scenario Aura"] = {
1276953,
},
["Gueule chancreuse"] = {
1276956,
1276960,
},
["[DNT] Arcane Acrobatics - Vehicle Auras NOT USED"] = {
1276957,
},
["Rassemblement d’abeilles"] = {
1276965,
1276971,
},
["12.0 Delves - TwilightsBlade02 - V02 - Lil Loa: Summon Text (Hufton)"] = {
1276966,
},
["Ichor mutagène"] = {
1276977,
},
["Vestige de Vide"] = {
1276978,
1277015,
1277029,
},
["[DNT] Flower Area Trigger"] = {
1276979,
},
["Consécration divine"] = {
1276981,
1276982,
1287730,
1287733,
1287734,
},
["Éclaboussure de toxine"] = {
1276988,
},
["Couverture de toxine"] = {
1276995,
},
["Impact d’ichor mutagène"] = {
1277001,
},
["Lapin – Invocation de ligne tellurique défectueuse"] = {
1277004,
},
["Arbitrage"] = {
1277005,
1277038,
1277046,
},
["Ferveur mutagène"] = {
1277014,
1277028,
1288266,
},
["Summon T1 - Spawn Young"] = {
1277017,
},
["Coup de chance occasionnel"] = {
1277030,
},
["[DNT] Abyss Angler - Reward A"] = {
1277035,
},
["[DNT] Abyss Angler - Reward B"] = {
1277036,
},
["[DNT] Abyss Angler - Reward C"] = {
1277037,
},
["Porter la bannière"] = {
1277040,
},
["Bannière rapiécée"] = {
1277041,
},
["Entaille de mutilation"] = {
1277051,
1285998,
},
["[DNT] Terminas Scry Blast Camera Effect"] = {
1277053,
},
["[dnt] Teleport and Kneel"] = {
1277056,
},
["Choisir un porteur de bannière"] = {
1277076,
},
["Filet pour hauts fonds"] = {
1277090,
},
["Filet à triple filetage"] = {
1277091,
},
["Planter la bannière"] = {
1277100,
},
["[dnt] Self Kneel 3 seconds"] = {
1277110,
},
["Cellule de bannière choisie suivant la fonction"] = {
1277111,
},
["Invocation de cellule de bannière"] = {
1277113,
},
["Gangréclair supérieur"] = {
1277116,
},
["Morsure abyssale"] = {
1277117,
},
["[dnt] Name Override Blood Knight"] = {
1277149,
},
["Instrument du divin"] = {
1277162,
},
["[DNT] Portal Closed"] = {
1277163,
},
["[DNT] Portal Open"] = {
1277164,
},
["Ouverture de cache"] = {
1277169,
},
["Récupérer un lit à baldaquin haranir"] = {
1277171,
},
["Récupérer une clôture de lianes fongicienne"] = {
1277172,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Navigation_Fence02.m2"] = {
1277173,
},
["Récupérer un socle de la Traque"] = {
1277174,
},
["Récupérer un socle orné de la Traque"] = {
1277175,
},
["Récupérer une effigie ren’dorei de la Traque"] = {
1277176,
},
["Récupérer une effigie pérégrine de la Traque"] = {
1277177,
},
["Récupérer un buste ren’dorei de la Traque"] = {
1277178,
},
["Récupérer un buste pérégrin de la Traque"] = {
1277179,
},
["Fêlefrappes"] = {
1277183,
},
["Bannières de haut fait"] = {
1277186,
},
["Collection des échecs de Sanctuaire"] = {
1277191,
},
["[DNT] Terminas Cosmetic for UseStanding"] = {
1277193,
},
["Hotfix/General Purpose - Zone Aura: Data Cleanup [DNT]"] = {
1277197,
1319683,
},
["[DNT] Target Missed"] = {
1277202,
},
["[DNT] Lysikas Would Be Proud - Credit"] = {
1277211,
},
["Vitalité impie"] = {
1277235,
},
["Rôdeurs sève-collante"] = {
1277243,
},
["Concentrateur du Crépuscule"] = {
1277264,
},
["Traque : mode normal"] = {
1277272,
},
["[DNT] Set Facing"] = {
1277276,
},
["Relocalisateur instable de l’île de Mécagone"] = {
1277282,
},
["Brise du matin"] = {
1277302,
},
["Combiner les pages de sonnets"] = {
1277307,
},
["Lunettes d’agent technique"] = {
1277314,
1277316,
1277319,
},
["Destruction de bannière"] = {
1277318,
},
["Résurgence du Vide"] = {
1277320,
},
["KCtP: Visionstone Activated [DNT]"] = {
1277322,
},
["[DNT]Boss 3 Initial Knockback"] = {
1277357,
},
["Portes de l’Abîme"] = {
1277358,
},
["Generic Bunny"] = {
1277366,
1277368,
},
["Flag Campaign (DNT)"] = {
1277369,
1285137,
1285180,
1285181,
},
["PH: Prop Hunt - Battlefield - 4 players (2v2)"] = {
1277373,
},
["La forge du Vide"] = {
1277384,
},
["Puissance de Mande-vagues"] = {
1277386,
},
["Récupérer un chandelier incurvé surélevé de Tranchevent"] = {
1277392,
},
["Récupérer un chandelier incurvé de Tranchevent"] = {
1277393,
},
["Récupérer un chandelier incurvé à suspension basse de Tranchevent"] = {
1277394,
},
["Bouclier luméclat"] = {
1277404,
},
["Folibri d’Orweyna"] = {
1277407,
1277409,
1294144,
1294164,
},
["[DNT] Campaign Phasing - Ch 1 - Atal'Aman - ON"] = {
1277408,
},
["[DNT] Campaign Phasing - Ch 1 - Atal'Aman - Off"] = {
1277410,
},
["Portail vers la citadelle de la Couronne de glace"] = {
1277411,
},
["Portail vers l’académie d’Algeth’ar"] = {
1277414,
},
["Portail vers Érédath"] = {
1277416,
},
["Restauration des pages"] = {
1277423,
},
["[DNT]12.0 Dungeon - Generic - Drop PC Combat"] = {
1277432,
},
["Sacoche de l’Âme-monde"] = {
1277436,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Furniture_Table01.m2"] = {
1277437,
},
["<DNT> Direct"] = {
1277438,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Furniture_Table03.m2"] = {
1277439,
},
["Récupérer le trophée doré de triomphe de la marche sur Quel’Danas"] = {
1277440,
},
["Récupérer un trophée doré de triomphe de la faille du Rêve"] = {
1277441,
},
["Récupérer un trophée doré de triomphe de la flèche du Vide"] = {
1277442,
},
["Arsenal de Lumière"] = {
1277443,
},
["Protection du Chi"] = {
1277444,
1277446,
},
["Increase Blessing by 9 [DNT]"] = {
1277450,
},
["Cosmose : Obscurité"] = {
1277470,
},
["Cosmose : Faisceau de néant"] = {
1277471,
},
["Cosmose : Souffle d’effroi"] = {
1277472,
},
["Cosmose : Hurlement du Vide"] = {
1277473,
},
["Conduit actif"] = {
1277474,
},
["Generic - Scale NPC by 100%"] = {
1277480,
},
["[DNT] Stay Awhile Aura - Cancel"] = {
1277523,
1277525,
},
["[DNT] Q15a - Play Conversation"] = {
1277528,
},
["[DNT] Q15a - Skip Conversation"] = {
1277529,
},
["PH: Prop Hunt - Battlefield - 10 players (7v7)"] = {
1277531,
},
["Horde Prompt (DNT)"] = {
1277536,
},
["Teleport to Silvermoon (DNT)"] = {
1277537,
},
["[DNT] Q15a - Conversation Finished"] = {
1277538,
},
["Generic - Scale NPC by -20%"] = {
1277545,
},
["Focalisation du tir"] = {
1277546,
1277549,
},
["[DNT] Hold Mug"] = {
1277552,
1285377,
},
["12.0.5 Prop Hunt - Reward Chest - Reward Chest - Already Opened"] = {
1277560,
},
["Expulsion de Minuit"] = {
1277561,
1277562,
},
["Learned From You Scene (DNT)"] = {
1277563,
},
["Dans les yeux"] = {
1277565,
},
["12.0.5 Event - Prop Hunt - Scenario - Boot from Instance"] = {
1277568,
},
["12.0.5 Event - Prop Hunt - Scenario - Boot from Instance - Confirm"] = {
1277570,
},
["Précision critique"] = {
1277572,
},
["[dnt] 12.0 Z4 - Local 14 - Q08 - Cleanup Buffs"] = {
1277594,
},
["Projection de bois clair"] = {
1277649,
},
["Récupérer un siège coussiné élégant"] = {
1277650,
},
["Generic - Spawn Alpha (25%)"] = {
1277653,
},
["Orweyna Hates Amarakk Scene (DNT)"] = {
1277656,
},
["Infection frémissante"] = {
1277661,
},
["Retombées venimeuses"] = {
1277664,
1277665,
1277666,
},
["Orweyna Can Apologize Scene (DNT)"] = {
1277667,
},
["[DNT] Looted Boar - Transform CDI"] = {
1277668,
},
["Récupérer un service à thé à floraison printanière"] = {
1277669,
},
["Récupérer une table à floraison printanière"] = {
1277670,
},
["Récupérer une table fongique de jardin luxuriant"] = {
1277671,
},
["Récupérer un chaise en bois de bon augure"] = {
1277672,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Barrel02.M2"] = {
1277673,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Barrel02_Open.M2"] = {
1277674,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Bench_Long01.M2"] = {
1277675,
},
["Siphonneuse du Néant"] = {
1277679,
},
["[DNT] Quest Tracking"] = {
1277680,
},
["Arcanergisement !"] = {
1277682,
},
["Héraut"] = {
1277683,
},
["Boss Beam Cosmetic [DNT]"] = {
1277688,
1277689,
},
["12.0.5 Prop Hunt - End of Game, after looting reward chest"] = {
1277695,
},
["Vraiment pas une pierre"] = {
1277697,
},
["[DNT] Cosmetic Phase Aura - Eshaye 2"] = {
1277698,
},
["Vérification des trois bannières de rang"] = {
1277699,
},
["Boîte de frappe"] = {
1277701,
},
["Pierre ambiguë"] = {
1277702,
},
["[DNT] Talking Head: ZA Scenario C1 S1"] = {
1277703,
},
["Trésor de l’autre"] = {
1277704,
1277705,
},
["Flamme ondulante"] = {
1277706,
},
["12.1 Delves - TwilightsBlade02 - V04 - Relics: Rewards Cutoff (Hufton)"] = {
1277712,
},
["Arcane - Transform Invisible, Uninteractable on Periodic Trigger (DNT)"] = {
1277713,
},
["[DNT] Mechagon Jump Pad - Maintain Aura"] = {
1277716,
},
["[DNT] Arator Aura"] = {
1277732,
},
["Bêtes précieuses"] = {
1277733,
},
["[DNT] Dark Orb"] = {
1277735,
},
["Cherche-esprit"] = {
1277744,
1278116,
1278123,
1278126,
1278127,
},
["Charge de spores"] = {
1277745,
1277747,
1277761,
},
["Tir protecteur"] = {
1277749,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_LampPost01.m2"] = {
1277750,
},
["[DNT] [AUTOGEN] Collect - Anim doesn't play - Self-Pouring 590 Quel'Lithien Red"] = {
1277751,
},
["Destruction des bannières quand terminé"] = {
1277758,
},
["Récupérer un belvédère doré de Lune-d’Argent"] = {
1277766,
},
["[DNT] Energy Portal"] = {
1277768,
},
["[DNT] Ethereal Energy Beam"] = {
1277771,
},
["Lancer la cage thoracique"] = {
1277772,
1291596,
},
["Motivation incandescente"] = {
1277776,
1277797,
1279157,
},
["Wind Beam - [DNT]"] = {
1277786,
},
["Conversation d’esquif"] = {
1277789,
},
["Never Say Sorry Scene (DNT)"] = {
1277793,
},
["Coupe brutale"] = {
1277799,
},
["Thisalee And Zen'Tabra Scene (DNT)"] = {
1277800,
},
["Transport de batterie éthérienne"] = {
1277801,
},
["Lancer de batterie"] = {
1277802,
1278135,
1295003,
},
["[DNT] Toss Battery - Impact Damage"] = {
1277803,
},
["Demonic Portal <DNT>"] = {
1277805,
1277806,
},
["Return and Ceremony Scene (DNT)"] = {
1277807,
},
["Entailles féroces"] = {
1277809,
},
["Récupérer une haie de jardin luxuriant"] = {
1277810,
},
["Récupérer un pot fongique de jardin luxuriant"] = {
1277811,
},
["Récupérer un pique-nique fongique de jardin luxuriant"] = {
1277812,
},
["Récupérer une lanterne à floraison printanière"] = {
1277813,
},
["Récupérer un jardin zen à floraison printanière"] = {
1277814,
},
["Récupérer une mare à floraison printanière"] = {
1277815,
},
["Récupérer un vélum entortillâme"] = {
1277817,
},
["Récupérer un vélum en peau de serpent lisse"] = {
1277818,
1306508,
},
["[dnt] 12.0 Z4 - Local 14 - Q08b - Necklace in hand (DAS)"] = {
1277831,
},
["Complete Scene (DNT)"] = {
1277833,
},
["Pour la Horde"] = {
1277849,
},
["[dnt] 12.0 Z4 - Local 14 - Q08b - Gaze at necklace while standing (DAS)"] = {
1277853,
},
["Active Prey Hunt [DNT]"] = {
1277861,
},
["FEU À VOLONTÉ !"] = {
1277863,
},
["Épuisement des déflecteurs d’énergie"] = {
1277869,
},
["[DNT] Summon Ethereal Battery"] = {
1277871,
},
["[DNT] Place Battery on Mech's Back"] = {
1277873,
},
["Épuisement d’énergie"] = {
1277875,
},
["12.1 Delves - TwilightsBlade02 - V04 - Snake: Spawn Spell (Hufton)"] = {
1277878,
},
["12.1 Delves - TwilightsBlade02 - V04 - Snake: Instakill (Hufton)"] = {
1277884,
},
["Ensemble : armure luxueuse de la Traque"] = {
1277891,
},
["Ensemble : armure élégante de la Traque"] = {
1277892,
},
["Ensemble : armure robuste de la Traque"] = {
1277893,
},
["Ensemble : armure distinguée de la Traque"] = {
1277894,
},
["Redirection de puissance"] = {
1277898,
},
["[DNT] Phase Change"] = {
1277907,
1277917,
1277929,
1277944,
1277947,
1277992,
1278000,
},
["Dialog (DNT)"] = {
1277910,
},
["Painting [DNT]"] = {
1277925,
},
["Entrée…"] = {
1277927,
1277930,
1279032,
1279033,
1279036,
1279037,
1279038,
1279039,
1279939,
1279940,
1279941,
1280138,
1280139,
1297301,
1297303,
1297734,
},
["[DNT] Holding Ingredients"] = {
1277938,
},
["[DNT] Incense Materials Cover Spell"] = {
1277939,
},
["Zul'jan Dialog (DNT)"] = {
1277948,
},
["Branchois"] = {
1277952,
},
["Invocation d’une étincelle d’ombre"] = {
1277954,
},
["12.0.5 Event - Prop Hunt - Prop - Basic Furniture - Exit"] = {
1277973,
},
["Glow [DNT]"] = {
1277974,
},
["Tranchoir des arcanes"] = {
1277975,
1277978,
1277979,
1277980,
1277981,
1277982,
},
["Récupérer une lanterne de taverne à suspension courte"] = {
1277985,
},
["Récupérer un grand massif des hauts-fonds de Crocs-Salés"] = {
1277986,
},
["Récupérer un grand massif de cactus de Tranchevent"] = {
1277987,
},
["Récupérer un grand massif de fleurs de Tranchevent"] = {
1277988,
},
["Récupérer un grand massif du havre de Totem-Runique"] = {
1277989,
},
["Récupérer un grand massif des hautes-terres de la Combe-Épineuse"] = {
1277990,
},
["Récupérer un grand massif des Rives des confins"] = {
1277991,
},
["Saut de lance"] = {
1277993,
1278006,
1278008,
},
["Récupérer un grand massif du cap Fondateur"] = {
1277994,
},
["Récupérer un grand massif du creux Bois-des-Brumes"] = {
1277995,
},
["Récupérer un grand massif des Chênes dorés"] = {
1277996,
},
["Récupérer un grand massif de la crête de Rochevoile"] = {
1277997,
},
["Récupérer un coin de chemin pavé en granit"] = {
1277998,
},
["Récupérer une courbe de chemin pavé en granit"] = {
1277999,
},
["Lance à la main"] = {
1278002,
},
["Dynamisation de Fractillus"] = {
1278007,
},
["Récupérer une lanterne de taverne suspendue"] = {
1278013,
},
["Récupérer une lanterne de taverne à suspension longue"] = {
1278014,
},
["[DNT] Has Helped Sniffenseeker - Always On"] = {
1278021,
},
["[DNT] Sniffenseeker Always On Cover"] = {
1278025,
},
["Déchiquetage des chairs"] = {
1278027,
},
["Are We the Baddies Scene (DNT)"] = {
1278036,
},
["Récupérer un autel des Shul’ka"] = {
1278045,
},
["[DNT] Grant Kill Credit To Self - Good Neighbor [5] NO WORLD TEXT"] = {
1278046,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Crate02_Open.M2"] = {
1278050,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Rug03.M2"] = {
1278051,
},
["Déflecteurs énergisés"] = {
1278057,
},
["[DNT] Channel: Read Floating Book, Troll Lich"] = {
1278058,
},
["Channel: Ethereal Arcane Beam to Target [DNT]"] = {
1278059,
},
["Salve éternelle"] = {
1278063,
1278064,
1278065,
1278066,
},
["[DNT] Aln Visibility"] = {
1278069,
},
["[DNT] Dead, Random Pose"] = {
1278070,
},
["Effet visuel arcanique aléatoire"] = {
1278071,
1278239,
},
["[DNT] Random Arcane Charge"] = {
1278072,
},
["Faille tellurique instable"] = {
1278074,
},
["Serpents chancreux"] = {
1278078,
},
["[DNT] Adjustment"] = {
1278081,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_Zandalari_Mask_01.M2"] = {
1278082,
},
["[dnt] 12.0 Z4 - Local 14 - Q10 - Necklace in hand (DAS)"] = {
1278087,
},
["[DNT] Restrain Ultradon"] = {
1278089,
},
["Mode de déplacement abondant de Dundun"] = {
1278093,
1278094,
1278095,
1278096,
1278097,
},
["[DNT] Summon Bomber Skiff"] = {
1278117,
},
["[dnt] 12.0 Z4 - Local 14 - Q10 - Veraan gaze at necklace (DAS)"] = {
1278119,
},
["[DNT] Periodic Channel Trigger"] = {
1278124,
},
["Root Self [DNT]"] = {
1278128,
},
["Zone de sommeil (TEST)"] = {
1278129,
},
["[dnt] Veraan Title Override"] = {
1278130,
},
["Season 17 Warning [DNT]"] = {
1278131,
},
["[dnt] Void-Torn Survivor Override"] = {
1278132,
},
["[DNT] Place Battery in Skiff (Cosmetic)"] = {
1278140,
},
["Chute plongeante"] = {
1278147,
},
["Gueule du Vide chaotique"] = {
1278151,
1278152,
},
["Appairer les cartes"] = {
1278155,
},
["Lances d’ombre"] = {
1278157,
1278160,
1278161,
},
["Exposition des lignes telluriques"] = {
1278211,
},
["Siphoning Visual"] = {
1278212,
},
["Projets étudiants"] = {
1278216,
},
["[SOL] Lancer la cinématique"] = {
1278217,
},
["Folie des champignons"] = {
1278218,
},
["Âmes survivantes ombre-gardes"] = {
1278219,
},
["Lancer des en-cas spectraux"] = {
1278220,
},
["Cosmetic Healing Touch (Caster)"] = {
1278222,
},
["Cosmetic Healing Touch (Target)"] = {
1278224,
},
["Récupérer un long chemin pavé en granit"] = {
1278237,
},
["Récupérer un chemin pavé en granit"] = {
1278238,
},
["Play StayAwhile ZKM 1 [DNT]"] = {
1278240,
},
["Play StayAwhile ZKM 2 [DNT]"] = {
1278241,
},
["StayAwhile Chat Bubble [DNT]"] = {
1278242,
1285651,
1285661,
1285683,
1285684,
},
["Déplacement singulier"] = {
1278244,
},
["[DNT] Credit: Three Jump"] = {
1278255,
},
["[dnt] 12.0 Z4 - Local 01 - Q04 - Player pings eggs on contact (DAS)"] = {
1278259,
},
["Accessoires rituels"] = {
1278260,
},
["[DNT] Fire Clean Ping"] = {
1278261,
},
["Explode TEST (Hufton)"] = {
1278262,
},
["[DNT] Oil Burn"] = {
1278266,
},
["Alterner la position du rayon élevé"] = {
1278268,
1278746,
1278750,
1278770,
1278867,
1278891,
1278897,
1278907,
1278975,
1278979,
1278982,
},
["Channel: Shadow Beam to Target [DNT]"] = {
1278271,
},
["Purification d’autel"] = {
1278275,
1278928,
},
["Volée d’annulation"] = {
1278278,
1278279,
},
["Cancel Stay a While (DNT)"] = {
1278747,
1291394,
},
["[DNT] Bounce"] = {
1278751,
},
["[DNT] Water Orb"] = {
1278752,
1316792,
},
["Récupérer le trophée resplendissant de triomphe de la marche sur Quel’Danas"] = {
1278755,
},
["Récupérer un trophée resplendissant de triomphe de la faille du Rêve"] = {
1278756,
},
["Récupérer un trophée resplendissant de triomphe de la flèche du Vide"] = {
1278757,
},
["(DNT) Post Arcantina TLS Event"] = {
1278760,
},
["[DNT]Affix Cast"] = {
1278763,
1284788,
},
["Flèche écarlate de Benthar"] = {
1278764,
1278765,
1287462,
1287463,
},
["[DNT] Skip Midnight Intro - Flag Campaign"] = {
1278767,
},
["Vrilles"] = {
1278771,
},
["Faveurs malveillantes"] = {
1278772,
1291098,
},
["Danger dans les parages"] = {
1278774,
},
["Alarme magique"] = {
1278775,
1291112,
},
["Trésors des profondeurs"] = {
1278776,
1279964,
},
["[dnt] 12.0 Z4 - Local 05 - Q03 - Boss Cave (DAS)"] = {
1278778,
},
["[DNT] Skip Midnight Intro - Teleport"] = {
1278779,
},
["Manifestations"] = {
1278786,
1291110,
},
["Résilience naturelle"] = {
1278789,
1278800,
},
["[DNT] Door VFX, Z1 Unique"] = {
1278791,
},
["Amical"] = {
1278793,
},
["12.1 Delves - TwilightsBlade02 - V04 - Wall Spears: Ping (Hufton)"] = {
1278794,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 01: Interact, Untripped (Hufton)"] = {
1278797,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 01: Interact, Tripped (Hufton)"] = {
1278798,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 02: Interact, Untripped (Hufton)"] = {
1278868,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 02: Interact, Tripped (Hufton)"] = {
1278869,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 03: Interact, Tripped (Hufton)"] = {
1278870,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 04: Interact, Tripped (Hufton)"] = {
1278871,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 05: Interact, Tripped (Hufton)"] = {
1278872,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 03: Interact, Untripped (Hufton)"] = {
1278873,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 04: Interact, Untripped (Hufton)"] = {
1278874,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 05: Interact, Untripped (Hufton)"] = {
1278875,
},
["[DNT] Create Area Trigger"] = {
1278876,
1284178,
},
["Ensemble : habits de plongée"] = {
1278883,
},
["Ensemble : grande tenue d’abondance"] = {
1278884,
},
["[DNT] Chloe Test"] = {
1278885,
},
["Guide des rêves"] = {
1278886,
1278914,
1292031,
},
["[PH] Hara'ti Set - Yellow"] = {
1278887,
},
["[PH] Hara'ti Set - Blue"] = {
1278888,
},
["[DNT] Chloe Test 2"] = {
1278889,
},
["Conduit d’énergie : explosion"] = {
1278890,
},
["Étalage de Lune-d’Argent copieux"] = {
1278895,
},
["Festin fleuri copieux"] = {
1278909,
},
["Téléportation cosmétique hors limites"] = {
1278911,
},
["Déclencheur hors limites"] = {
1278912,
},
["Farandole quel’dorei copieuse"] = {
1278915,
},
["[DNT] Skip Eversong Intro - Flag Campaign"] = {
1278916,
},
["Célébration d’Harandar copieuse"] = {
1278929,
},
["Horion des arcanes"] = {
1278936,
},
["Semblable au personnage-joueur"] = {
1278961,
},
["[DNT] Reuse"] = {
1278962,
},
["Véhicule semblable au personnage-joueur"] = {
1278966,
},
["Hurlement tremblant"] = {
1278970,
},
["[DNT] Random Arcane Charge - Large"] = {
1278971,
},
["[DNT] Prop Hunt: Spellbreaker Outfit On Vehicle"] = {
1278973,
},
["[DNT] Prop Hunt: Mage-Hunter Outfit On Vehicle"] = {
1278976,
},
["[DNT] Prop Hunt: Arcane Ranger Outfit On Vehicle"] = {
1278977,
},
["[DNT] Loa Blessings - Hook"] = {
1278980,
},
["[DNT] Talking Head: ZA Scenario C2 S3"] = {
1278981,
},
["Définir une cible de substitution"] = {
1278993,
1297518,
},
["[DNT] [AUTOGEN] Collect DR_DRAENEI_HOLORUNES02.M2 - Do not use - duplicate"] = {
1278996,
},
["Récupérer l’Œil d’Achérus"] = {
1278997,
},
["Récupérer un creuset porte-cierges"] = {
1278998,
},
["Récupérer un mannequin d’entraînement amani"] = {
1278999,
},
["Mancie tellurique"] = {
1279026,
},
["[DNT] Housing - Treasure Spawned - Alliance"] = {
1279027,
},
["[DNT] Housing - Treasure Spawned - Horde"] = {
1279048,
},
["Tonneau énergisé"] = {
1279049,
},
["[DNT] Cancel Treasure Aura - Horde"] = {
1279060,
},
["Éclats de Dundun !"] = {
1279071,
},
["Bannière de l’Ost dévorant"] = {
1279076,
},
["[DNT] Force Resurrection"] = {
1279077,
},
["[DNT] Attack Ethereal"] = {
1279101,
1279105,
},
["Invocation d’Ulan"] = {
1279107,
},
["Tunnel actif"] = {
1279108,
},
["Null Zone Ramp - Sound Only"] = {
1279111,
},
["12.1 Delves - Fungarians03 - V04 - Intro NPC: Interact Spell"] = {
1279112,
},
["[DNT] Hookshot Landing"] = {
1279113,
},
["Saut d’Ulan"] = {
1279114,
},
["[DNT] Altar Empowered"] = {
1279115,
1279116,
1279117,
1279119,
},
["Agonie purifiée"] = {
1279118,
1285770,
1285772,
1285774,
1285775,
1289759,
1289788,
1290103,
1322419,
},
["Festin tellurique"] = {
1279121,
},
["[DNT] Convert Accolade Fragments to Field Accolades"] = {
1279122,
},
["Cotte d’alchimie thalassienne"] = {
1279123,
},
["Toque blanche thalassienne"] = {
1279124,
},
["Couvre-chef d’enchantement thalassien"] = {
1279125,
},
["Capuche d’herboristerie thalassienne"] = {
1279128,
},
["Ornements de couture thalassiens"] = {
1279129,
},
["Channel: Confused Sleep (With Aggro Change) - Breath"] = {
1279139,
},
["Masque compagnon"] = {
1279144,
},
["Start Event + Cast Summon [DNT]"] = {
1279160,
},
["[DNT] Cancel Treasure Aura - Alliance"] = {
1279182,
},
["Carapace de grès"] = {
1279185,
1279224,
1280163,
},
["Sadisme délicieux"] = {
1279189,
1279208,
1279211,
1279216,
},
["Convo if Condition Met [DNT]"] = {
1279192,
},
["[DNT] Hookshot Landing Knockback and Parachute"] = {
1279199,
},
["Déclencheur de la zone de rampe"] = {
1279201,
},
["[DNT] Force Abandon Breadcrumb"] = {
1279210,
},
["[DNT] Hookshot"] = {
1279217,
},
["[DNT] 1. Maintain Skiff Summon"] = {
1279220,
1290761,
},
["[DNT]Shield"] = {
1279221,
},
["[DNT] 2. Skiff Summon"] = {
1279222,
1290762,
},
["Lâcher de cadavre"] = {
1279223,
1279236,
1279240,
1279242,
},
["Allied Race Unlock Widget (DNT)"] = {
1279228,
},
["[DNT] Pick Up Basket"] = {
1279243,
},
["[DNT] Na'jini Back Explosives"] = {
1279245,
},
["Maîtrise du cosmos"] = {
1279247,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - Tags"] = {
1279277,
},
["[DNT] Zandelvari"] = {
1279278,
1282671,
},
["[DNT] Tekkan's Mine"] = {
1279279,
},
["Récupérer une cuisinière elfe ornée"] = {
1279319,
},
["Se fait suivre par le mal"] = {
1279344,
},
["[DNT] Arcane Dome - Miniboss"] = {
1279349,
},
["Cauchemar invoqué"] = {
1279350,
},
["Site du rituel"] = {
1279351,
},
["Sentinelle forge-pierre"] = {
1279352,
},
["Tentacules démentiels"] = {
1279353,
},
["Vide écrasant"] = {
1279354,
1279437,
},
["Liaison toxique"] = {
1279357,
1279991,
1286190,
1309344,
},
["Teleport - Parhelion Plaza (DNT)"] = {
1279358,
},
["Teleport - Torment's Rise (DNT)"] = {
1279359,
},
["Teleport - The Darkway (DNT)"] = {
1279360,
1310169,
1310170,
1310171,
},
["Teleport - Shadowguard Point (DNT)"] = {
1279361,
},
["Teleport - Sunkiller Sanctum (DNT)"] = {
1279362,
},
["Teleport - The Gulf of Memory (DNT)"] = {
1279363,
},
["Teleport - The Grudge Pit (DNT)"] = {
1279364,
},
["Teleport - Atal'Aman (DNT)"] = {
1279365,
},
["Teleport - Twilight Crypts (DNT)"] = {
1279366,
},
["Teleport - Collegiate Calamity (DNT)"] = {
1279367,
},
["Teleport - The Shadow Enclave (DNT)"] = {
1279368,
},
["Teleport - Silvermoon City Delves Hub (DNT)"] = {
1279369,
},
["Aura générique"] = {
1279370,
},
["[DNT] Dead Add Visual Area Trigger"] = {
1279372,
1279373,
},
["Récupérer un chandelier à flamme bleue amani"] = {
1279374,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Ritual_Tome02_Open.m2"] = {
1279375,
},
["Récupérer une table cosmique ouvragée"] = {
1279376,
},
["Récupérer un grill de campement de Tranchevent"] = {
1279377,
},
["Récupérer une meule de foin du cap Fondateur"] = {
1279378,
},
["12.1 Delves - Fungarians03 - V04 - Intro NPC: Spawn Spell"] = {
1279381,
},
["[DNT] Voidling Progress"] = {
1279385,
},
["Récupérer une lanterne à bougie en fer"] = {
1279396,
},
["Beast Master Warning [DNT]"] = {
1279398,
},
["[DNT] Lootable Offering Visual"] = {
1279403,
},
["[DNT] Start Convo"] = {
1279406,
},
["Présence maudite"] = {
1279409,
1282280,
1303790,
},
["Chronomètre de rage"] = {
1279411,
},
["[DNT]Start"] = {
1279415,
1279416,
},
["[DNT] FlyChannelCastOmni"] = {
1279421,
},
["Transport de pharmakon fongique"] = {
1279438,
},
["[DNT] Voidling Shader"] = {
1279439,
},
["Cosmetic - TRIBUTE - Jeff Liu - Jheff's Fel Soul Shards [DNT]"] = {
1279442,
},
["Pharmakon fongique"] = {
1279443,
},
["Technique secrète améliorée"] = {
1279444,
},
["[DNT] Teleport Conditional"] = {
1279445,
},
["[DNT] Landlord Shield Attach"] = {
1279457,
},
["Marathon en cours"] = {
1279458,
},
["Iris de l’oubli"] = {
1279463,
1280914,
1282016,
1282017,
1286407,
},
["[DNT] Cancel Scrying Auras + Leave Vehicle"] = {
1279465,
},
["[DNT] Marker"] = {
1279466,
},
["[DNT] Flag Optional Objectives"] = {
1279501,
},
["Méthode de Niskara"] = {
1279510,
},
["Nourrir le Vide"] = {
1279511,
1299724,
},
["Fragment stellaire"] = {
1279512,
1279581,
1281466,
1281473,
1282441,
1285510,
},
["[DNT] Flag Level Up Campaign"] = {
1279520,
1279948,
},
["Contrat oculaire"] = {
1279521,
},
["Après Arator"] = {
1279525,
},
["[DNT] Arcane Dome - Summoned Collision"] = {
1279583,
},
["8 438."] = {
1279585,
},
["Bifurcation"] = {
1279590,
1279592,
1279624,
},
["[DNT] Arcane Dome - Miniboss - Summoned Collision"] = {
1279595,
},
["Rune d’orbes touchés par le Vide"] = {
1279596,
1286690,
1286716,
1286721,
1287255,
1287256,
1287257,
1287258,
1287285,
1287286,
1287287,
1287288,
1287289,
},
["Rune d’auto-guérison"] = {
1279603,
1287908,
},
["Rune de carapace corrompue par le Vide"] = {
1279604,
1287955,
},
["Rune de réflexes de lynx"] = {
1279605,
1287978,
},
["Rune de puissance critique"] = {
1279609,
1287772,
},
["Rune de hâte ardente"] = {
1279610,
1287774,
},
["Rune de ruse magistrale"] = {
1279612,
1287771,
},
["Rune de polyvalence guerrière"] = {
1279613,
1287770,
},
["Rune de surcharge"] = {
1279614,
},
["Rune d’énergie résiduelle"] = {
1279615,
},
["Rune des échos"] = {
1279616,
1289063,
1303048,
1303071,
},
["[DNT] Bounds"] = {
1279617,
},
["[DNT] Toss Battery - Impact Step Credit Check"] = {
1279618,
},
["Quelque chose à dire"] = {
1279619,
},
["Cosmetic - Arcane Teleport In"] = {
1279621,
1295591,
},
["Renvoi sanglant"] = {
1279633,
1279656,
},
["Jin’dan parle"] = {
1279658,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7NB_Nightborn_Fountain03.M2"] = {
1279660,
},
["Récupérer un puits elfe élégant"] = {
1279661,
},
["Récupérer une écurie de jardin luxuriant"] = {
1279662,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Candelabra01.m2"] = {
1279663,
},
["Récupérer une bougie folklorique purifiée"] = {
1279664,
},
["[DNT] [AUTOGEN] Collect 12PH_Opulent_Chair_Dining_Small01.M2"] = {
1279665,
},
["Lancier de l’ombre"] = {
1279668,
},
["Protocole défensif"] = {
1279669,
1283770,
},
["Récupérer un totem territorial amani"] = {
1279670,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Crafting_Anvil01.m2"] = {
1279671,
},
["Récupérer un couchage elfe du Vide ouvert"] = {
1279672,
},
["Collect [DNT] [AUTOGEN] 12AL_ArmyofLight_Defense_WeaponRack01.m2"] = {
1279673,
},
["Récupérer une clôture dorée de reconnaissance effulgente"] = {
1279674,
},
["Transporte une cellule de mana surchargée"] = {
1279687,
1279689,
1282371,
},
["Génération de portail"] = {
1279693,
},
["Portail vers les maleterres de l’Ouest"] = {
1279696,
},
["[DNT] Skip Midnight Intro - Flag Campaign - No Teleport"] = {
1279707,
},
["Chancre de la chambre"] = {
1279708,
},
["[DNT] Soridormi Skip Fx"] = {
1279709,
},
["12.1 Delves - All - Fungal Pharmacon, Spawner: Spawn Spell"] = {
1279712,
},
["12.1 Delves - All - Fungal Pharmacon: Spawn Spell"] = {
1279713,
},
["Cible de tourelles de la tempête du Vide"] = {
1279714,
1279716,
},
["Grof sur Zul’jan"] = {
1279718,
},
["[DNT] Create Rune Object"] = {
1279720,
},
["12.1 Delves - All - Fungal Pharmacon, Spawner: Summon"] = {
1279722,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - Team Hide Time"] = {
1279723,
},
["[DNT] Flavor - Holding Rubble"] = {
1279724,
1283078,
},
["[DNT] Boss Room"] = {
1279731,
1280876,
},
["12.1 Delves - All - Ula'tek Poison Pool: Spell Visual"] = {
1279734,
},
["12.1 Delves - All - Ula'tek Poison Pool: Spawn Spell"] = {
1279749,
},
["Tokka parle de ce qui manque"] = {
1279759,
},
["[DNT] Grant Kill Credit To Self - Good Neighbor [1] NO WORLD TEXT"] = {
1279762,
},
["Feux d’artifice de l'arche de la course"] = {
1279765,
},
["Malédiction du crochet"] = {
1279766,
},
["[DNT] Conditional Event"] = {
1279771,
1279773,
1279956,
},
["[DNT] Tum Ook Rejected"] = {
1279772,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - YOU WIN"] = {
1279774,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - YOU LOST"] = {
1279775,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - IT'S A TIE"] = {
1279778,
},
["[DNT] 12.0 Prey First Four Hunts Bonus Anguish"] = {
1279779,
},
["Maintain Aura: Farstrider Scout [DNT]"] = {
1279780,
},
["Message urgent d’un pérégrin éclaireur"] = {
1279788,
},
["Cosmetic - TRIBUTE - Jeff Liu - Fel Channel [DNT]"] = {
1279794,
},
["Parachute à harpon"] = {
1279801,
},
["Canalisation : Strangulation"] = {
1279803,
},
["Necro Explosion - Destroyed [DNT]"] = {
1279804,
},
["Orweyna's Beam [DNT]"] = {
1279806,
},
["Liadrin's Beam [DNT]"] = {
1279807,
},
["KC: Scroll Collected (DNT)"] = {
1279808,
},
["Mara’kor parle"] = {
1279814,
},
["Collect [DNT] [AUTOGEN] 12AL_ArmyofLight_Defense_Spear01.m2"] = {
1279815,
},
["Collect [DNT] [AUTOGEN] 12PH_Leg_6HU_Barracks_WoodBenchSmall.M2"] = {
1279816,
},
["[DNT]Player Check"] = {
1279817,
},
["[DNT]Player Check Ping"] = {
1279818,
},
["Annuler : Aura de bloqueur"] = {
1279821,
},
["[DNT] emote proc aura"] = {
1279913,
1282574,
},
["[DNT] emote ping"] = {
1279914,
},
["[DNT] Damaged Fence Visuals"] = {
1279915,
},
["[DNT] Interact Sparkles (<20 yds)"] = {
1279916,
},
["[DNT] Skip Midnight Intro - Push Adventuring Quest"] = {
1279932,
},
["Inspiration ancestrale"] = {
1279935,
},
["Portail vers le Marathon des Sombrelances"] = {
1279936,
},
["[DNT] Soridormi Lounging"] = {
1279937,
},
["Haranir - WA Carry Vine (Upper Body Anim Kit) [DNT]"] = {
1279943,
},
["[DNT] Intro Skip - Soridormi - Cover"] = {
1279944,
},
["[DNT] Level Up Skip - Soridormi - Cover"] = {
1279946,
},
["Récupérer les localisateurs de lignes telluriques pour activer"] = {
1279951,
},
["Extraction ardue"] = {
1279953,
1287683,
},
["[DNT] Create Cure"] = {
1279962,
},
["[DNT] Z4 Scouting Map Breadcrumb Complete"] = {
1279963,
},
["Cataplasme détoxifiant"] = {
1279975,
},
["Enter Follower Dungeon [DNT]"] = {
1279984,
},
["Seed of Corruption Is Out [DNT]"] = {
1279998,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - Your Hide Time"] = {
1279999,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - TagsTest"] = {
1280000,
},
["[DNT] Orweyna Healing"] = {
1280005,
},
["Sit (Chair) + Floating Wine [DNT]"] = {
1280014,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - Tags - Your Personal"] = {
1280019,
},
["Colle pour fragment de clé de coffre"] = {
1280020,
},
["Player Checker [DNT]"] = {
1280025,
1280026,
},
["Carapace cosmique"] = {
1280035,
},
["[DNT] Venom  Creation - Fire"] = {
1280037,
},
["Expulsion d’hémoglobine"] = {
1280039,
1298582,
},
["Trahison de mentor"] = {
1280042,
},
["Fissure chaotique"] = {
1280051,
1280054,
1280055,
1280224,
},
["Invocation – Ulan"] = {
1280056,
1280072,
1280094,
1289574,
},
["Play StayAwhile LOA - 2 [DNT]"] = {
1280058,
},
["Play StayAwhile LOA - 1 [DNT]"] = {
1280059,
},
["Enter Follower Dungeon - Maisara Caverns [DNT]"] = {
1280060,
},
["Projectiles divins"] = {
1280062,
},
["Marathon terminé"] = {
1280078,
1280079,
},
["Charge magnostatique"] = {
1280095,
},
["12.1 Delves - DevouringHost01 - V04 - Impenetrable Poison: Spawn Spell"] = {
1280097,
},
["Dons"] = {
1280098,
},
["Ralliement de troupes"] = {
1280103,
},
["Fragment imposant"] = {
1280106,
1280107,
1280113,
1280119,
1280125,
},
["[DNT] Fixate on Pit"] = {
1280108,
1280111,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - Stuns - Your Personal"] = {
1280110,
},
["Seulement la tête"] = {
1280114,
},
["[DNT] Talking Head: Scenario C2 S3"] = {
1280123,
},
["Sillage arc-en-ciel"] = {
1280126,
},
["12.1 Delves - DevouringHost01 - V04 - Impenetrable Poison: Spawn Spell, Large"] = {
1280129,
},
["[DNT] Magnostatic Charge Increase (vehicle target - 5 stacks)"] = {
1280141,
},
["[DNT] Venom  Creation - Shadow"] = {
1280142,
},
["Familier de flammes d’Ofi"] = {
1280143,
},
["Invocation du familier de flammes d’Ofi"] = {
1280144,
},
["Hover Bob [DNT]"] = {
1280145,
},
["[DNT] Magnostatic Charge Increase (vehicle target - 10  stacks)"] = {
1280148,
},
["Soins chamaniques amani"] = {
1280151,
},
["[DNT] Magnostatic Charge Increase (vehicle target - 20  stacks)"] = {
1280152,
},
["Extraction ardue (version du masque)"] = {
1280153,
},
["Ping de masque d’Ofi"] = {
1280154,
},
["Ofi Mask Goes HAM [DNT]"] = {
1280156,
},
["[DNT] Cancel SAW In Progress Aura"] = {
1280157,
},
["Écrasement caustique"] = {
1280161,
1280534,
},
["12.0.5 Prop Hunt - Reward Chest - Base"] = {
1280164,
},
["Abondance d’augure"] = {
1280165,
},
["Parchemin troll de roulade arc-en-ciel"] = {
1280169,
},
["Roulade arc-en-ciel"] = {
1280170,
},
["12.1 Delves - All - Ula'tek Poison Pool: Spawn Spell, Large"] = {
1280171,
},
["Flaque de poison d’Ula’tek"] = {
1280182,
},
["Explosion malveillante"] = {
1280189,
1280199,
1286872,
},
["Attrapez-la…"] = {
1280190,
},
["Zul’jan – Post-cinématique"] = {
1280200,
},
["[Test ] Death Visual"] = {
1280204,
},
["Élan gracieux"] = {
1280206,
1280207,
1280208,
1280209,
1280210,
1284987,
1284989,
},
["Récupérer un miroir elfe purifié"] = {
1280260,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Bed_Small01.M2"] = {
1280261,
},
["[DNT] Have Bees"] = {
1280272,
},
["Étincelles de fleur"] = {
1280273,
},
["[DNT] Need Bees"] = {
1280277,
},
["[DNT] Bee Hint"] = {
1280279,
},
["Démarrage du transport"] = {
1280280,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman A: Periodic > Missile > Summon"] = {
1280283,
},
["[DNT] Magnostatic Charge Share (current target - 5 stacks)"] = {
1280284,
},
["Trait de brume"] = {
1280297,
},
["[DNT] Build Hex Brazier"] = {
1280303,
},
["Entaille sombre"] = {
1280304,
},
["Récupérer une bannière des Cinq matins"] = {
1280311,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7NB_Nightborn_Bookshelf01_filled.M2"] = {
1280312,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Chandelier02.m2"] = {
1280313,
},
["Récupérer un monolithe rituel d’Ula’tek"] = {
1280314,
},
["Récupérer un canalisateur de spécialiste des venins"] = {
1280315,
},
["[DNT] Murloc Wave Mythic"] = {
1280321,
},
["[DNT]Summon 5 Mythic"] = {
1280323,
},
["[DNT]Summon mythic fish"] = {
1280324,
},
["Renom auprès de la tribu des Amani"] = {
1280327,
},
["Renom auprès des Hara’ti"] = {
1280328,
},
["Renom auprès de la Singularité"] = {
1280329,
},
["[DNT] Take Incense"] = {
1280334,
},
["Portail vers le Grand Prix de Gnomeregan"] = {
1280335,
},
["Test Item [DNT] - Apply Poison - DISPEL TYPE"] = {
1280385,
},
["[DNT] Bloodied Corpse"] = {
1280391,
},
["Test Item [DNT] - If X is poisoned"] = {
1280395,
},
["Spell Visual"] = {
1280396,
},
["Test Item [DNT] - While X is poisoned - Buff"] = {
1280397,
},
["Test Item [DNT] - While X is poisoned"] = {
1280398,
},
["Brise-l’aube"] = {
1280401,
},
["Test Item [DNT] - When X is poisoned - DISPEL TYPE and Label Script"] = {
1280402,
},
["Test Item [DNT] - Apply Poison - Label"] = {
1280403,
},
["Test Item [DNT] - When X is poisoned - Label"] = {
1280404,
},
["Test Item [DNT] - Dispelling a poison from X - DISPEL TYPE"] = {
1280416,
},
["Test Item [DNT] - Dispelling a poison from X - Label"] = {
1280417,
},
["Test Item [DNT] - When X has poison dispelled - Dummy Tracker"] = {
1280420,
},
["Test Item [DNT] - When X has poison dispelled"] = {
1280421,
},
["[DNT] Construction Placement Visual State with Requirement Calls"] = {
1280426,
},
["Muselage neural"] = {
1280436,
},
["Avertissement de boss — Critique"] = {
1280439,
},
["Avertissement de boss — Moyen"] = {
1280440,
},
["Avertissement de boss — Faible"] = {
1280441,
},
["[DNT] Charter Complete"] = {
1280446,
},
["Projecteur gnome"] = {
1280448,
1280615,
},
["[DNT] Grant Kill Credit To Self - Turn in Hen"] = {
1280450,
},
["jktest1a"] = {
1280454,
},
["Apprendre Recherche de bois"] = {
1280456,
},
["Mâchoire grappin"] = {
1280458,
1280459,
1280463,
1280464,
1283925,
1283971,
},
["Roulade imminente"] = {
1280462,
},
["Roulade trolle"] = {
1280465,
},
["[DNT] slip ping - current target"] = {
1280466,
},
["Mood - Inky Blackness [DNT]"] = {
1280480,
},
["Canalisation de Xoroth"] = {
1280482,
},
["[DNT] Construction Area Trigger [Special Action Button]"] = {
1280489,
},
["Construction !"] = {
1280491,
1280869,
1280884,
},
["[DNT] Construction Special Action Aura"] = {
1280492,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7NB_Nightborn_Fountain02.M2"] = {
1280493,
},
["Récupérer une bougie kaldorei purifiée"] = {
1280494,
},
["[DNT] Mood Decor - NONE"] = {
1280495,
},
["[DNT] Mood Decor - 1 - Inky Black"] = {
1280496,
},
["[DNT] Mood Decor - 2 - Stinky Bright"] = {
1280497,
},
["[DNT] Mood Decor Player Choice"] = {
1280498,
},
["Mood - Stinky Brightness [DNT]"] = {
1280499,
},
["Void-Festered Wounds [DNT]"] = {
1280528,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Waves - Caustic Crush: Area Trigger + Sound"] = {
1280535,
},
["Cape de contrebande"] = {
1280541,
},
["Drapé d’agent de Lune-d’Argent"] = {
1280542,
},
["Cape de reconnaissance"] = {
1280543,
},
["Couverture brodée des Pérégrins"] = {
1280544,
},
["Cape à la trempe de sang"] = {
1280545,
},
["Voile de brise-sort"] = {
1280546,
},
["Affûtage de l’arme"] = {
1280547,
},
["Avant-garde de la Lumière"] = {
1280554,
},
["Malle de fournitures"] = {
1280556,
},
["Méprisable putritige"] = {
1280560,
},
["Construction de fortune"] = {
1280562,
},
["Tient Tifilou"] = {
1280563,
},
["[DNT] BCT Lines"] = {
1280567,
},
["Essayer de retirer la carapace cosmique"] = {
1280588,
},
["[DNT] Cosmetic - Anim Kit"] = {
1280589,
},
["Area Trigger + Spell Visual"] = {
1280593,
},
["Chope de taverne"] = {
1280595,
},
["[DNT] Endeavor Available - Alliance"] = {
1280596,
},
["[DNT] Endeavor Available - Horde"] = {
1280597,
},
["Points de vie réduits"] = {
1280600,
},
["Projection gnome"] = {
1280607,
},
["[DNT] 12.0 - Housing - Endeavors - Available - Steward FX (RPS)"] = {
1280608,
},
["Tenue de parade du traité de Solargent"] = {
1280609,
},
["Téléportation de mojo"] = {
1280612,
},
["[DNT] Gnome More Please"] = {
1280620,
},
["Alex Test Aura [DNT]"] = {
1280621,
},
["Coupe simple"] = {
1280627,
},
["[DNT] Fall"] = {
1280628,
},
["Plongée – ANNULER/RÉINITIALISER les points"] = {
1280630,
},
["Explosion imminente !"] = {
1280640,
},
["Puissance des Gnomes !"] = {
1280642,
1283443,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7SR_SteppingStone_B01.M2 - duplicate do not use"] = {
1280650,
},
["Volée affaiblissante"] = {
1280659,
},
["Présence de regard-noir"] = {
1280663,
},
["Coup d’épingle !"] = {
1280668,
},
["[DNT] Mood Decor - 3 - Sunset"] = {
1280671,
},
["Cosmetic - TRIBUTE - Doug Jacobs - Hold Mug [DNT]"] = {
1280730,
},
["Cosmetic - TRIBUTE - Doug Jacobs - Drink [DNT]"] = {
1280731,
},
["Mood - Sunset [DNT]"] = {
1280732,
},
["Plaque du Néant"] = {
1280733,
1280940,
},
["Vernis de conquérant galactique"] = {
1280759,
},
["Laque de conquérant galactique"] = {
1280764,
},
["Frisson glaciaire"] = {
1280779,
},
["Fracas glaciaire"] = {
1280780,
},
["[DNT] Mood Decor - 4 - Midnight"] = {
1280782,
},
["Mood - Midnight [DNT]"] = {
1280783,
},
["[DNT] Random Chat - Targeted - Positive"] = {
1280798,
},
["[DNT] Ook Off"] = {
1280822,
},
["[DNT] Tum Ook Transform"] = {
1280823,
},
["[DNT] Frustrated"] = {
1280824,
},
["[DNT] Recently Rejected Tum"] = {
1280825,
},
["[dnt] Surge Visuals"] = {
1280847,
},
["Récupérer des fétus de paille détachés"] = {
1280848,
},
["Coupe sophistiquée"] = {
1280849,
},
["Bock lourd"] = {
1280850,
},
["Plateau en bambou"] = {
1280851,
},
["Fureur de la mère des serpents"] = {
1280852,
1282454,
},
["Fromage décoratif"] = {
1280855,
},
["Cadavre infecté par les spores"] = {
1280864,
1280883,
},
["Livre d’histoire"] = {
1280865,
},
["[DNT] Drowned"] = {
1280867,
},
["Enlever le lanceur ou la lanceuse"] = {
1280870,
},
["Déferlement toxique"] = {
1280871,
1280881,
1286982,
1286984,
1289523,
1289543,
1289553,
1291440,
1291497,
},
["Emprise de Vacuité"] = {
1280872,
},
["Régénération du Vide"] = {
1280880,
},
["[DNT] Boss Defeated"] = {
1280890,
},
["[DNT]Remove trigger"] = {
1280894,
},
["[DNT] End the Phase"] = {
1280898,
},
["[DNT] Hanging"] = {
1280899,
1280932,
},
["[DNT] One Health"] = {
1280900,
},
["[DNT] Noot Mounts"] = {
1280901,
},
["[DNT] Vines"] = {
1280902,
1280903,
1280933,
1280944,
1280945,
},
["Pari du prédateur"] = {
1280905,
},
["Selécume submergeant"] = {
1280907,
1281536,
1281537,
1281540,
1281542,
1281544,
1281663,
1293473,
},
["[DNT]Despicable Putristalk"] = {
1280909,
},
["Récupérer un trophée argenté de triomphe de la faille du Rêve"] = {
1280916,
},
["Récupérer le trophée argenté de triomphe de la marche sur Quel’Danas"] = {
1280917,
},
["Blessure des lames-de-l’ombre"] = {
1280919,
},
["[DNT] On Complete"] = {
1280920,
},
["Update Zone Aura [DNT]"] = {
1280921,
},
["Don de vigueur"] = {
1280923,
1280924,
1280925,
},
["Pluie légère"] = {
1280926,
},
["[DNT] Build! Special Action Highlight"] = {
1280927,
},
["Manuel d’entraînement des Chevaliers de sang"] = {
1280929,
},
["Libram d’écurie de la Main d’argent"] = {
1280930,
},
["Pas glissant"] = {
1280936,
},
["[DNT] Construction Area Trigger [Empty]"] = {
1280937,
},
["[DNT] Bound"] = {
1280941,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12BE_BloodElf_Navigation_SecretDoor03.M2"] = {
1280942,
},
["Eagle Glyph Green [DNT]"] = {
1280943,
},
["[DNT] Create Conversation Trigger"] = {
1280947,
},
["Wave Event Convo A [DNT]"] = {
1280948,
},
["Chope impériale"] = {
1280950,
},
["[DNT] Strangulate"] = {
1280954,
},
["[DNT]Despawn Visual"] = {
1280955,
},
["[DNT] Talking Head: ZA Scenario C4 S3"] = {
1280956,
},
["[DNT] Vine Strangle"] = {
1280957,
},
["[DNT] Kill Self"] = {
1280959,
},
["Maîtrise des postures"] = {
1280961,
},
["Récupérer une flèche robuste"] = {
1280962,
},
["Récupérer une flèche élégante"] = {
1280964,
},
["Récupérer une cheminée extravagante"] = {
1280965,
},
["Récupérer une cheminée-clocher"] = {
1280966,
},
["Récupérer une cheminée à ailettes robuste"] = {
1280967,
},
["Récupérer une cheminée majestueuse"] = {
1280968,
},
["Récupérer une cheminée à ailettes"] = {
1280969,
},
["Récupérer une lucarne en coupole"] = {
1280970,
},
["Récupérer une lucarne majestueuse"] = {
1280971,
},
["Récupérer une fenêtre phénix majestueuse"] = {
1280972,
},
["Récupérer une fenêtre phénix en coupole"] = {
1280973,
},
["Récupérer une entrée discrète"] = {
1280974,
},
["Récupérer une entrée principale"] = {
1280975,
},
["Récupérer une entrée élégante"] = {
1280976,
},
["Récupérer un toit en coupole"] = {
1280977,
1280984,
1280991,
1281073,
1281074,
1281075,
1281078,
1281081,
1281087,
1281088,
1281089,
1281090,
1281091,
1281107,
1281108,
1281109,
1281110,
1281111,
},
["Récupérer une gravure"] = {
1280978,
1280989,
1280990,
},
["Récupérer un toit facetté"] = {
1280979,
1280985,
1280994,
1281066,
1281067,
1281068,
1281071,
1281072,
1281082,
1281083,
1281084,
1281085,
1281086,
1281102,
1281103,
1281104,
1281105,
1281106,
},
["Récupérer un artisan ou une artisane"] = {
1280980,
1280986,
1280995,
},
["Récupérer des arches"] = {
1280981,
1280987,
1280993,
},
["Récupérer un toit en gradins"] = {
1280982,
1280983,
1281003,
1281061,
1281062,
1281063,
1281064,
1281065,
1281092,
1281093,
1281094,
1281095,
1281096,
1281097,
1281098,
1281099,
1281100,
1281101,
},
["Récupérer une fenêtre filigranée"] = {
1280996,
},
["Récupérer une fenêtre à jardinière"] = {
1280997,
},
["Récupérer une fenêtre à battants"] = {
1280998,
},
["Récupérer une lucarne élégante"] = {
1280999,
},
["Récupérer une flèche simple"] = {
1281000,
},
["Récupérer une flèche facettée"] = {
1281001,
},
["Récupérer une flèche cintrée"] = {
1281002,
},
["Récupérer une fenêtre phénix en coupole – prune"] = {
1281004,
},
["Récupérer une fenêtre phénix majestueuse – prune"] = {
1281005,
},
["Récupérer une fenêtre phénix en coupole – charbon"] = {
1281006,
},
["Récupérer une fenêtre phénix majestueuse – charbon"] = {
1281007,
},
["Récupérer une fenêtre phénix en coupole – émeraude"] = {
1281008,
},
["Récupérer une fenêtre phénix majestueuse – émeraude"] = {
1281009,
},
["Récupérer une fenêtre phénix en coupole – océan"] = {
1281011,
},
["Récupérer une fenêtre phénix majestueuse – océan"] = {
1281012,
},
["Coupe robuste"] = {
1281013,
},
["Récupérer une fenêtre phénix en coupole – saphir"] = {
1281014,
},
["Récupérer une fenêtre phénix majestueuse – saphir"] = {
1281015,
},
["Récupérer une lucarne majestueuse – prune"] = {
1281016,
},
["Récupérer une lucarne majestueuse – charbon"] = {
1281017,
},
["Récupérer une lucarne majestueuse – émeraude"] = {
1281018,
},
["Récupérer une lucarne majestueuse – océan"] = {
1281019,
},
["Récupérer une lucarne majestueuse – saphir"] = {
1281020,
},
["Récupérer une flèche cintrée – prune"] = {
1281021,
},
["Récupérer une flèche cintrée – charbon"] = {
1281022,
},
["Récupérer une flèche cintrée – émeraude"] = {
1281023,
},
["Récupérer une flèche cintrée – océan"] = {
1281024,
},
["Récupérer une flèche cintrée – saphir"] = {
1281025,
},
["Récupérer une lucarne élégante – prune"] = {
1281027,
},
["Récupérer une lucarne en coupole – prune"] = {
1281028,
},
["Récupérer une lucarne élégante – charbon"] = {
1281029,
},
["Récupérer une lucarne en coupole – charbon"] = {
1281030,
},
["Récupérer une lucarne élégante – émeraude"] = {
1281031,
},
["Récupérer une lucarne en coupole – émeraude"] = {
1281032,
},
["Récupérer une lucarne élégante – océan"] = {
1281033,
},
["Récupérer une lucarne en coupole – océan"] = {
1281034,
},
["Récupérer une lucarne élégante – saphir"] = {
1281035,
},
["Récupérer une lucarne en coupole – saphir"] = {
1281036,
},
["Récupérer une flèche simple – prune"] = {
1281038,
},
["Récupérer une flèche facettée – prune"] = {
1281039,
},
["Récupérer une flèche robuste – prune"] = {
1281040,
},
["Récupérer une flèche élégante – prune"] = {
1281041,
},
["Récupérer une flèche simple – charbon"] = {
1281042,
},
["Récupérer une flèche facettée – charbon"] = {
1281043,
},
["Récupérer une flèche robuste – charbon"] = {
1281044,
},
["Récupérer une flèche élégante – charbon"] = {
1281045,
},
["Récupérer une flèche simple – émeraude"] = {
1281046,
},
["Récupérer une flèche facettée – émeraude"] = {
1281047,
},
["Jeune vol-solaire"] = {
1281048,
},
["Récupérer une flèche robuste – émeraude"] = {
1281049,
},
["Récupérer une flèche élégante – émeraude"] = {
1281050,
},
["Récupérer une flèche simple – océan"] = {
1281051,
},
["Récupérer une flèche facettée – océan"] = {
1281052,
},
["Récupérer une flèche robuste – océan"] = {
1281053,
},
["Récupérer une flèche élégante – océan"] = {
1281054,
},
["Récupérer une flèche simple – saphir"] = {
1281056,
},
["Récupérer une flèche facettée – saphir"] = {
1281057,
},
["Récupérer une flèche robuste – saphir"] = {
1281058,
},
["Récupérer une flèche élégante – saphir"] = {
1281060,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Folk_Path_SteppingStones01.M2"] = {
1281076,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Folk_Path_SteppingStones02.M2"] = {
1281077,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Folk_Path_SteppingStones03.M2"] = {
1281079,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Folk_Path_SteppingStones04.M2"] = {
1281080,
},
["Récupérer une entrée élégante – prune"] = {
1281112,
},
["Récupérer une entrée élégante – charbon"] = {
1281113,
},
["Récupérer une entrée élégante – émeraude"] = {
1281114,
},
["Récupérer une entrée élégante – océan"] = {
1281115,
},
["Récupérer une entrée élégante – saphir"] = {
1281116,
},
["Récupérer une entrée principale – prune"] = {
1281117,
},
["Récupérer une entrée principale – charbon"] = {
1281118,
},
["Récupérer une entrée principale – émeraude"] = {
1281119,
},
["Récupérer une entrée principale – océan"] = {
1281120,
},
["Récupérer une entrée principale – saphir"] = {
1281121,
},
["[DNT] Ping Ambush"] = {
1281122,
},
["Sombre débâcle"] = {
1281123,
1281131,
1281194,
},
["Récupérer une cheminée en pierre – muscade"] = {
1281125,
},
["Récupérer une cheminée en pierre – rouille"] = {
1281126,
},
["Récupérer une cheminée en pierre – océan"] = {
1281127,
},
["Récupérer une cheminée en pierre – moutarde"] = {
1281128,
},
["Récupérer une cheminée en pierre – forêt"] = {
1281129,
},
["Récupérer une entrée en ferronnerie – muscade"] = {
1281130,
},
["Récupérer une entrée en ferronnerie – rouille"] = {
1281132,
},
["Récupérer une entrée en ferronnerie – océan"] = {
1281133,
},
["Récupérer une entrée en ferronnerie – moutarde"] = {
1281134,
},
["Récupérer une entrée en ferronnerie – forêt"] = {
1281135,
},
["Récupérer une entrée par pont-levis – rouille"] = {
1281136,
},
["Récupérer une entrée par pont-levis – muscade"] = {
1281137,
},
["Récupérer une entrée par pont-levis – océan"] = {
1281138,
},
["Récupérer une entrée par pont-levis – moutarde"] = {
1281139,
},
["Récupérer une entrée par pont-levis – forêt"] = {
1281140,
},
["Récupérer une entrée couverte – muscade"] = {
1281141,
},
["Récupérer une entrée couverte – rouille"] = {
1281142,
},
["Récupérer une entrée couverte – océan"] = {
1281143,
},
["Récupérer une entrée couverte – moutarde"] = {
1281144,
},
["Récupérer une entrée couverte – forêt"] = {
1281145,
},
["Récupérer une décoration en bois"] = {
1281146,
1281149,
1281152,
},
["Récupérer un enjolivement"] = {
1281147,
1281150,
1281153,
},
["Récupérer une pierre"] = {
1281148,
1281151,
1281154,
},
["Récupérer une cheminée en bois – pourpre"] = {
1281155,
},
["Récupérer une cheminée en bois – muscade"] = {
1281156,
},
["Récupérer une cheminée en bois – forêt"] = {
1281157,
},
["Récupérer une cheminée en bois – prune"] = {
1281158,
},
["Récupérer une cheminée en bois – océan"] = {
1281159,
},
["Récupérer une cheminée en bois – ocre"] = {
1281160,
},
["Récupérer une cheminée haute reliquaire – pourpre"] = {
1281161,
},
["Récupérer une cheminée haute reliquaire – muscade"] = {
1281162,
},
["Récupérer une cheminée haute reliquaire – forêt"] = {
1281163,
},
["Récupérer une cheminée haute reliquaire – prune"] = {
1281164,
},
["Récupérer une cheminée haute reliquaire – océan"] = {
1281165,
},
["Récupérer une cheminée haute reliquaire – ocre"] = {
1281166,
},
["Récupérer une cheminée rustique – pourpre"] = {
1281167,
},
["Récupérer une cheminée rustique – muscade"] = {
1281168,
},
["Récupérer une cheminée rustique – forêt"] = {
1281169,
},
["Récupérer une cheminée rustique – prune"] = {
1281170,
},
["Récupérer une cheminée rustique – océan"] = {
1281171,
},
["Récupérer une cheminée rustique – ocre"] = {
1281172,
},
["Récupérer une cheminée enjolivée – pourpre"] = {
1281173,
},
["Récupérer une cheminée enjolivée – muscade"] = {
1281174,
},
["Récupérer une cheminée enjolivée – forêt"] = {
1281175,
},
["Récupérer une cheminée enjolivée – prune"] = {
1281176,
},
["Récupérer une cheminée enjolivée – océan"] = {
1281177,
},
["Criticité"] = {
1281178,
1281184,
1284702,
},
["Récupérer une cheminée enjolivée – ocre"] = {
1281179,
},
["Récupérer une petite cheminée reliquaire – pourpre"] = {
1281180,
},
["Récupérer une petite cheminée reliquaire – muscade"] = {
1281181,
},
["Récupérer une petite cheminée reliquaire – forêt"] = {
1281182,
},
["Récupérer une petite cheminée reliquaire – prune"] = {
1281183,
},
["Regard ardent d’Ula’tek"] = {
1282086,
1308810,
},
["Récupérer une petite cheminée reliquaire – océan"] = {
1281185,
},
["Récupérer une petite cheminée reliquaire – ocre"] = {
1281186,
},
["Récupérer une entrée en bois – pourpre"] = {
1281187,
},
["Récupérer une entrée en bois – muscade"] = {
1281188,
},
["Récupérer une entrée en bois – forêt"] = {
1281189,
},
["Récupérer une entrée en bois – ocre"] = {
1281190,
},
["Récupérer une entrée en bois – prune"] = {
1281191,
},
["Récupérer une entrée en bois – océan"] = {
1281192,
},
["Récupérer une entrée enjolivée – pourpre"] = {
1281193,
},
["Récupérer une entrée enjolivée – muscade"] = {
1281195,
},
["Récupérer une entrée enjolivée – forêt"] = {
1281196,
},
["Récupérer une entrée enjolivée – ocre"] = {
1281197,
},
["Récupérer une entrée enjolivée – prune"] = {
1281198,
},
["Récupérer une entrée enjolivée – océan"] = {
1281199,
},
["Récupérer une entrée rustique – pourpre"] = {
1281200,
},
["Récupérer une entrée rustique – muscade"] = {
1281201,
},
["Récupérer une entrée rustique – forêt"] = {
1281202,
},
["Récupérer une entrée rustique – ocre"] = {
1281203,
},
["Récupérer une entrée rustique – prune"] = {
1281204,
},
["Récupérer une entrée rustique – océan"] = {
1281205,
},
["Récupérer un toit en bois"] = {
1281206,
1281207,
1281208,
1281209,
1281210,
1281211,
1281224,
1281225,
1281226,
1281227,
1281228,
1281229,
1281242,
1281244,
1281245,
1281246,
1281247,
1281248,
},
["Récupérer un toit enjolivé"] = {
1281212,
1281213,
1281214,
1281215,
1281216,
1281217,
1281230,
1281231,
1281232,
1281233,
1281234,
1281235,
1281249,
1281250,
1281251,
1281252,
1281253,
1281254,
},
["Récupérer un toit rustique"] = {
1281218,
1281219,
1281220,
1281221,
1281222,
1281223,
1281236,
1281237,
1281238,
1281239,
1281240,
1281241,
1281255,
1281256,
1281257,
1281258,
1281259,
1281260,
},
["Récupérer une lucarne en bois – pourpre"] = {
1281261,
},
["Récupérer une lucarne en bois – muscade"] = {
1281262,
},
["Récupérer une lucarne en bois – forêt"] = {
1281263,
},
["Récupérer une lucarne en bois – ocre"] = {
1281264,
},
["Récupérer une lucarne en bois – prune"] = {
1281265,
},
["Récupérer une lucarne en bois – océan"] = {
1281266,
},
["Récupérer une lucarne reliquaire"] = {
1281267,
},
["Récupérer une lucarne enjolivée – pourpre"] = {
1281268,
},
["Récupérer une lucarne enjolivée – muscade"] = {
1281269,
},
["Récupérer une lucarne enjolivée – forêt"] = {
1281270,
},
["Récupérer une lucarne enjolivée – ocre"] = {
1281271,
},
["Récupérer une lucarne enjolivée – prune"] = {
1281272,
},
["Récupérer une lucarne enjolivée – océan"] = {
1281273,
},
["Récupérer une tour en bois – pourpre"] = {
1281274,
},
["Récupérer une tour en bois – muscade"] = {
1281275,
},
["Récupérer une tour en bois – forêt"] = {
1281276,
},
["Récupérer une tour en bois – ocre"] = {
1281277,
},
["Récupérer une tour en bois – prune"] = {
1281278,
},
["Récupérer une tour en bois – océan"] = {
1281279,
},
["Récupérer une tour en bois enjolivée – pourpre"] = {
1281280,
},
["Récupérer une tour en bois enjolivée – muscade"] = {
1281281,
},
["Récupérer une tour en bois enjolivée – forêt"] = {
1281282,
},
["Récupérer une tour en bois enjolivée – ocre"] = {
1281283,
},
["Récupérer une tour en bois enjolivée – prune"] = {
1281284,
},
["Récupérer une tour en bois enjolivée – océan"] = {
1281285,
},
["Récupérer une tour en pierre rustique – pourpre"] = {
1281286,
},
["Récupérer une tour en pierre rustique – muscade"] = {
1281287,
},
["Récupérer une tour en pierre rustique – forêt"] = {
1281288,
},
["Récupérer une tour en pierre rustique – ocre"] = {
1281289,
},
["Récupérer une tour en pierre rustique – prune"] = {
1281290,
},
["Récupérer une tour en pierre rustique – océan"] = {
1281291,
},
["Récupérer une tour en bois rustique – pourpre"] = {
1281292,
},
["Récupérer une tour en bois rustique – muscade"] = {
1281293,
},
["Récupérer une tour en bois rustique – forêt"] = {
1281294,
},
["Récupérer une tour en bois rustique – ocre"] = {
1281295,
},
["Récupérer une tour en bois rustique – prune"] = {
1281296,
},
["Récupérer une tour en bois rustique – océan"] = {
1281297,
},
["Récupérer une tour en pierre enjolivée – pourpre"] = {
1281298,
},
["Récupérer une tour en pierre enjolivée – muscade"] = {
1281299,
},
["Grognement de Nalorakk"] = {
1281300,
},
["Récupérer une tour en pierre enjolivée – forêt"] = {
1281301,
},
["Récupérer une tour en pierre enjolivée – ocre"] = {
1281302,
},
["Récupérer une tour en pierre enjolivée – prune"] = {
1281303,
},
["Récupérer une tour en pierre enjolivée – océan"] = {
1281304,
},
["Récupérer une fenêtre en bois"] = {
1281305,
},
["Récupérer une fenêtre reliquaire"] = {
1281306,
},
["Récupérer une fenêtre cintrée"] = {
1281307,
},
["Récupérer une fenêtre à croisillons"] = {
1281308,
},
["Récupérer une fenêtre enjolivée"] = {
1281309,
},
["[no visual][DNT] Target by iceGround within 30s"] = {
1281310,
},
["[no visual][DNT] Target by Calling within 30s"] = {
1281311,
},
["[no visual][DNT] Target by mythic bubble within 30s"] = {
1281312,
},
["Bock"] = {
1281320,
},
["Récupérer des fétus de paille épars"] = {
1281321,
},
["Récupérer des fétus de paille emportés par le vent"] = {
1281322,
},
["Récupérer des fétus de paille piétinés"] = {
1281323,
},
["Récupérer une applique murale du cap Fondateur"] = {
1281324,
},
["Récupérer une applique murale de taverne"] = {
1281325,
},
["[DNT] After Teleport - Maintain Summon"] = {
1281327,
1281497,
},
["Réceptacle rouillé"] = {
1281328,
},
["Parure illusoire invoquée – lumière de floraison"] = {
1281332,
},
["Parure illusoire invoquée – étreinte de la nature"] = {
1281333,
},
["Parure illusoire invoquée – touchée par le Vide"] = {
1281334,
},
["Invocation de vélin"] = {
1281335,
1281336,
1281337,
},
["[DNT]Water Higher out of combat"] = {
1281338,
},
["[DNT] Decimus LBR Transition VFX"] = {
1281339,
},
["Codex sans fin de lumière de floraison"] = {
1281342,
},
["[DNT] Play Scene + Send Event"] = {
1281344,
},
["[DNT] Despawn Decimus Clone"] = {
1281345,
},
["Codex sans fin de grâce de la nature"] = {
1281348,
},
["Codex sans fin touché par le Vide"] = {
1281349,
},
["[DNT] Cancel Convos + Cancel Cutscene Aura"] = {
1281350,
},
["Récupérer un codex sans fin de lumière de floraison"] = {
1281355,
},
["Récupérer un codex sans fin de grâce de la nature"] = {
1281356,
},
["Récupérer un codex sans fin touché par le Vide"] = {
1281357,
},
["Wave Event Convo B [DNT]"] = {
1281362,
},
["[DNT] Jungle Spore"] = {
1281366,
},
["[DNT] Tree B - Present Marker"] = {
1281370,
},
["Submersion du Vide"] = {
1281371,
1281375,
1287837,
},
["Wave Event Convo C [DNT]"] = {
1281384,
},
["Wave Event Convo F [DNT]"] = {
1281385,
},
["Évènement JdR – élimination de boss"] = {
1281387,
},
["Récupérer un trophée argenté de triomphe de la flèche du Vide"] = {
1281392,
},
["[DNT] Blue Armor"] = {
1281395,
},
["Relique ancienne"] = {
1281397,
1281398,
},
["TESTING VFX [DNT]"] = {
1281400,
},
["Pré-saison de Midnight : les Gouffres"] = {
1281407,
1304440,
},
["[DNT] Diver Suit - Speed"] = {
1281414,
},
["[DNT] Red Armor"] = {
1281415,
},
["[DNT] Black Armor"] = {
1281416,
},
["[DNT] White Armor"] = {
1281417,
},
["[DNT] Green Armor"] = {
1281418,
},
["[DNT] Purple Armor"] = {
1281419,
},
["Lances du Vide"] = {
1281420,
1281423,
},
["Necro Explosion - Destroyed - Way Smaller [DNT]"] = {
1281422,
},
["Ritual Underway [DNT]"] = {
1281432,
},
["[DNT] Play Soundkit - Invite Guest Kill Credit Sound"] = {
1281433,
},
["Carrying items [DNT]"] = {
1281451,
},
["Verre de dégustation"] = {
1281452,
},
["Ruptures du Vide"] = {
1281453,
},
["Tranchant ombreux"] = {
1281468,
},
["Fel Channeling [DNT]"] = {
1281476,
},
["[DNT] Conversations"] = {
1281487,
1281492,
1281493,
1281494,
1281495,
1287239,
1288860,
},
["[DNT] Sitting"] = {
1281489,
},
["[DNT] Flower Invis Bunny FX"] = {
1281491,
},
["Élément ornemental"] = {
1281498,
1281505,
1281507,
1281508,
1306322,
1306324,
1306326,
1306331,
},
["[DNT] Achievement - A Most Violent Loa"] = {
1281499,
},
["[DNT] Bee Pings Flowers"] = {
1281500,
},
["[DNT] Ping Star"] = {
1281501,
},
["[DNT] Flowers Pollinated Aura"] = {
1281502,
},
["[DNT] Flowers Pollinated Cover"] = {
1281504,
},
["Bouclier d’urgence"] = {
1281506,
},
["Rage du protecteur"] = {
1281509,
1281510,
1292350,
1292379,
1292380,
1292382,
1292386,
1292392,
1292413,
1292414,
1292415,
1292416,
1292418,
1292421,
1292422,
1292425,
1292472,
1292473,
},
["Voyage au bout de l’enfer"] = {
1281511,
},
["[DNT] Give Ability - Command Lynx - Aura"] = {
1281514,
},
["Contrôle de lynx"] = {
1281515,
},
["Camouflage repéré"] = {
1281516,
},
["Arme imprégnée du Vide"] = {
1281517,
1281760,
},
["Lancer de varech"] = {
1281521,
},
["Voile cendreux"] = {
1281528,
},
["Ruée de l’oubli"] = {
1281532,
1281533,
1281534,
},
["Necro Light Chest [DNT]"] = {
1281571,
},
["Guide de la moisson"] = {
1281572,
1281573,
},
["Liens de Lumière du Vide"] = {
1281574,
1281580,
1281581,
},
["Balayage gravitationnel"] = {
1281582,
},
["Tueur de serpents"] = {
1281600,
},
["Plongeon éclair"] = {
1281602,
1281605,
},
["Enfer blanc"] = {
1281638,
},
["[DNT]On Enter Combat Jump Charge"] = {
1281654,
},
["Châtiment caustique"] = {
1281657,
},
["Je l’avais presque"] = {
1281658,
},
["Aider Noot"] = {
1281659,
},
["[DNT] Zul'jarra Fight Complete"] = {
1281660,
},
["[DNT] Noot Talk"] = {
1281661,
},
["[DNT] Despawn Noot Summon"] = {
1281662,
},
["[DNT] No Monologuing"] = {
1281664,
},
["[DNT] Zul'jarra Guardian"] = {
1281665,
},
["[DNT] Zul'jarra maintain"] = {
1281666,
},
["Planche de fromage"] = {
1281667,
},
["[DNT] Cancel Flamethrower"] = {
1281668,
},
["Balise allumée"] = {
1281673,
1281674,
},
["Cristal de Lune-d’Argent enchanté"] = {
1281676,
},
["Caisse de fournitures de Lune-d’Argent"] = {
1281677,
},
["Lanterne thalassienne enchantée"] = {
1281678,
},
["Tome thalassien enchanté"] = {
1281679,
},
["Nécessaire d’écriture enchanté"] = {
1281680,
},
["[DNT] 6"] = {
1281681,
},
["[DNT] Spell 1"] = {
1281683,
},
["[DNT] Spell 2"] = {
1281684,
},
["[DNT] 3"] = {
1281685,
},
["[DNT] 4"] = {
1281686,
1281687,
1281688,
},
["Enrichir"] = {
1281690,
},
["Braise de Jan’alai"] = {
1281691,
1287065,
},
["[DNT] Palim died"] = {
1281697,
},
["Ping 10yd [DNT]"] = {
1281698,
},
["Ping Vision [DNT]"] = {
1281699,
},
["Ping Anywhere [DNT]"] = {
1281700,
},
["Beignet trop cuit"] = {
1281702,
},
["Portail féérique"] = {
1281721,
1281722,
1281723,
1281732,
1281733,
1281741,
1281753,
1281754,
1281755,
1281757,
},
["Faisceau glacé"] = {
1281724,
1292229,
1293929,
1293931,
1293932,
1294119,
},
["<DNT> Fog Turned On"] = {
1281726,
},
["[DNT] Periodic Test Spell"] = {
1281746,
},
["Terrain d’observation"] = {
1281747,
},
["12.1 Delves - TwilightsBlade02 - V04 - Snake: Feign Death"] = {
1281752,
},
["[DNT] Mass Flower Sparkles"] = {
1281768,
},
["Paquet de ravitaillement d’élève enthousiaste"] = {
1281792,
},
["Bouclier torrentiel"] = {
1281803,
},
["Téléportation vers le perchoir des Maîtres"] = {
1281818,
1281819,
},
["Tempête grondante"] = {
1281841,
1281897,
1281900,
},
["Petite cible de Frénésie fracassante"] = {
1281850,
},
["Constellarium"] = {
1281855,
},
["Coup de chaleur"] = {
1281873,
1281874,
},
["Accablement du Vide"] = {
1281875,
},
["[DNT] Cancel All Convos + Cancel ALO TLS"] = {
1281877,
},
["[DNT] Spell 2A"] = {
1281892,
},
["[DNT] Spell 2B"] = {
1281893,
},
["[DNT] Spell 2C"] = {
1281894,
},
["[DNT] Spell 2D"] = {
1281895,
},
["[DNT]Wind Wall Visual"] = {
1281904,
1319198,
},
["Écume pestilentielle"] = {
1281907,
1281908,
1281910,
1281913,
1281925,
1282078,
1295672,
},
["Purgesprit"] = {
1281909,
},
["Vent tenace"] = {
1281919,
},
["Antidote A d’Ula’tek"] = {
1281936,
},
["Antidote B d’Ula’tek"] = {
1281938,
},
["Antidote C d’Ula’tek"] = {
1281939,
},
["12.1 Delves - Mixed01 - V04 - Envenomed Denizen: Interact"] = {
1281944,
},
["12.1 Delves - Mixed01 - V04 - Envenomed Denizen: Spawn Spell"] = {
1281968,
},
["[DNT] Disable VO"] = {
1281970,
1311011,
},
["[DNT] Credit Timer and Convo cleanup"] = {
1281977,
},
["Range Buff [DNT]"] = {
1281980,
},
["Fade to Black [DNT]"] = {
1281983,
},
["Ride Me [DNT]"] = {
1281984,
1281985,
},
["Teleport to Ground [DNT]"] = {
1281989,
},
["Threat Reduction [DNT]"] = {
1281990,
},
["Update All - Self [DNT]"] = {
1281992,
},
["Dummy - Zul'jan Boss - Visibility Aura [DNT]"] = {
1281993,
},
["[DNT] Teleport to Korthia"] = {
1281996,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Bench - Interact"] = {
1282002,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Bench - onSpawn"] = {
1282003,
},
["Bassin abyssal"] = {
1282004,
1282006,
1282008,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Bench - Exit"] = {
1282015,
},
["Banc animé"] = {
1282018,
1282100,
},
["Ajout d’invocation 06"] = {
1282025,
1282026,
},
["Le Puits de ténèbres"] = {
1282027,
1282028,
},
["Collier de Lumignon"] = {
1282029,
},
["[DNT] Mask VFX"] = {
1282030,
},
["Flag Tracker [DNT]"] = {
1282033,
},
["Au cœur du Puits de ténèbres"] = {
1282034,
1282035,
1282036,
1282037,
1282039,
1282040,
1282043,
1282047,
1282048,
1282049,
1282052,
1284589,
1286406,
1292420,
},
["Vorasius"] = {
1282041,
},
["Roi déchu Salhadaar"] = {
1282042,
},
["Arme de siège"] = {
1282045,
},
["[DNT] Switch Seat Dummy"] = {
1282063,
},
["[DNT]Stabilizing Singularity"] = {
1282064,
},
["[DNT] Tomb Time"] = {
1282066,
1282072,
},
["Regard d’Ula’tek"] = {
1282070,
1282080,
1282084,
1282087,
1308812,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Bench - NOT WALKING"] = {
1282079,
},
["12.1 Delves - Mixed01 - V04 - Ingredients: Large"] = {
1282081,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Bench - WALKING"] = {
1282088,
},
["[DNT] Soulcoil FX - Base"] = {
1282098,
},
["[DNT] Despawn Tomb Time"] = {
1282101,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Bench - Temp Root"] = {
1282104,
},
["[DNT] Revert Objective Test"] = {
1282107,
},
["Nectar de fleur patrimoniale"] = {
1282111,
},
["Infection adaptative"] = {
1282114,
1282116,
1282117,
1282159,
1282184,
1298788,
},
["Flammes d’Atal’Utek"] = {
1282118,
1308806,
},
["[dnt] Quest Item Usable"] = {
1282121,
},
["Bond désespéré"] = {
1282139,
1282140,
1285968,
},
["[DNT] Alndust Split"] = {
1282142,
},
["[DNT] Housing - Tutorials - Feathering the Nest Failsafe - Launch"] = {
1282145,
},
["[DNT] Feathering the Nest Failsafe"] = {
1282146,
},
["[DNT] Cancel Spear Aura"] = {
1282150,
},
["[DNT] This Old Hearth Fixup"] = {
1282153,
},
["[DNT] Summon Nightmare Cache"] = {
1282157,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass"] = {
1282158,
},
["Explosion de floraison"] = {
1282160,
1282161,
1282162,
1282163,
1282164,
1282165,
1282166,
1282198,
1282199,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass - Start"] = {
1282169,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass - Countdown"] = {
1282172,
},
["Insensible aux dégâts"] = {
1282186,
1297619,
},
["Apocalypse du Vide"] = {
1282190,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass - Reset"] = {
1282192,
},
["Nalorakk Tears Snake [DNT]"] = {
1282194,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass - Pause"] = {
1282196,
},
["[DNT] Cancel Clientscene + Abandon Vehicle (No Teleport)"] = {
1282197,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass - Add Minute"] = {
1282200,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass - Subtract Minute"] = {
1282205,
},
["Langue : hara’ni"] = {
1282215,
},
["Collect DO NOT USE - new asset coming - Well-Lit Incontinental Couch"] = {
1282216,
},
["Cosmetic - On Fire [DNT]"] = {
1282219,
1303784,
},
["Cleanup After Cutscene SFO - Cancel Version [DNT]"] = {
1282220,
},
["[DNT] Give Vista Point Rep"] = {
1282224,
1282225,
1282226,
1282227,
},
["Empalement !"] = {
1282228,
},
["[DNT]Light Source"] = {
1282230,
},
["Noyaux du Vide"] = {
1282246,
},
["Fission cosmique"] = {
1282249,
1282372,
1282390,
},
["Déflagration astrale"] = {
1282251,
1282252,
},
["[DNT] Talking Head: Scenario C3 S2"] = {
1282255,
},
["[DNT] Talking Head: Scenario C4 S2"] = {
1282257,
},
["[DNT] Talking Head: ZA Scenario C1 S4"] = {
1282261,
},
["Impact d’âme"] = {
1282263,
},
["Destrier de fer gilnéen"] = {
1282268,
},
["Seconde coupure"] = {
1282271,
1282417,
},
["12.1 Delves - Mixed01 - V04 - Envenomed Denizen: Turn Evil"] = {
1282273,
},
["Roncin de voyage de Moulin-de-l’Ambre"] = {
1282274,
},
["Roncin de rebelle de Bois-du-Bûcher"] = {
1282275,
},
["Roncin de loyaliste de Gilnéas"] = {
1282276,
},
["[DNT] Backup Tomb Time"] = {
1282277,
},
["Crochet-venin"] = {
1282281,
1282283,
1282287,
1291718,
1306635,
1306906,
},
["Proie agrippée"] = {
1282285,
},
["Inondation de luméclat"] = {
1282296,
},
["[DNT] No Tokka"] = {
1282297,
},
["Familier de foudre d’Ofi"] = {
1282299,
},
["Invocation du familier de foudre d’Ofi"] = {
1282310,
},
["Souvenir des défis d’époque"] = {
1282312,
},
["Fulmination d’Atal’Utek"] = {
1282313,
1308975,
},
["Effet de portail : Hurlevent"] = {
1282340,
},
["[DNT] Cosmetic - Light Explosion Self"] = {
1282341,
},
["Cosmetic - TRIBUTE - Chris Burnett - Hold Magnifying Glass [DNT]"] = {
1282342,
},
["Aide des sentinelles"] = {
1282344,
},
["[DNT] Charter Quest Relaunch"] = {
1282349,
},
["Housing - Area Trigger Visuals - Medium Plot"] = {
1282351,
},
["Maelström inexorable"] = {
1282364,
1282365,
1282368,
},
["Enc 0 Immune (DNT)"] = {
1282370,
},
["[DNT] Toss Honeycomb - Aura"] = {
1282376,
},
["[DNT] Toss Honeycomb - Impact Damage"] = {
1282378,
},
["Ornemental – État alpha 15 % avec furtivité"] = {
1282379,
},
["Lancer de rayon de miel"] = {
1282388,
},
["Scenario Transition - Apply [DNT]"] = {
1282391,
},
["Scenario Transition - Cancel [DNT]"] = {
1282392,
},
["Venin amalgamé"] = {
1282403,
1282408,
1299781,
},
["Moisson de noyau"] = {
1282412,
1282423,
1282425,
1282428,
1284580,
},
["Éruption de Lumière"] = {
1282416,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Opulent_Sofa_Medium01.M2"] = {
1282418,
},
["Ensemble : tenue de loyaliste de Gilnéas"] = {
1282420,
},
["Ensemble : tenue de loyaliste de Pierrebraise"] = {
1282421,
},
["Ensemble : tenue de rebelle de Bois-du-Bûcher"] = {
1282424,
},
["Ensemble : tenue de voyage de Moulin-de-l’Ambre"] = {
1282426,
},
["Carnage suintant"] = {
1282427,
1282480,
1282484,
1282499,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Trellis02.M2"] = {
1282432,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Opulent_WallRack02.M2"] = {
1282433,
},
["Créer une cellule de mana surchargée"] = {
1282438,
1283540,
1289848,
},
["[DNT] Event Bonus - Random Event Triggered"] = {
1282443,
1282445,
1282446,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass - Summon"] = {
1282444,
},
["Récupérer une lampe vintage sin’dorei"] = {
1282449,
},
["Arbouin fleuréchine"] = {
1282450,
},
["Arbouin ambréchine"] = {
1282453,
},
["Dégomme-dôme en étercœur"] = {
1282455,
},
["P.A.N. x3"] = {
1282456,
},
["Fusil de compétition thalassienne"] = {
1282457,
},
["Vertige de Lumière"] = {
1282462,
},
["Abeille à fiel"] = {
1282471,
},
["AI Brains - Talk, Question, Yes, No [STANDING] - Pt 01 - Breakable [DNT]"] = {
1282472,
},
["[dnt] Idago Freed Sound"] = {
1282479,
},
["Crochets de l’Autel annelé"] = {
1282487,
1282500,
1282512,
1282526,
1283242,
1289895,
1306584,
1306586,
},
["Don de persévérance"] = {
1282488,
1282490,
},
["Don d’empressement"] = {
1282491,
1282492,
},
["Don de prospérité"] = {
1282493,
1282494,
1286184,
1286218,
},
["Don de gloire"] = {
1282496,
1282497,
},
["Suprématie d’Argus : dame Sacrocingle"] = {
1282501,
},
["Suprématie d’Argus : grande démoniste Alythess"] = {
1282502,
},
["[DND] Throne - Enter - Summon Clone"] = {
1282514,
},
["Toxine des crochets jumeaux"] = {
1282520,
1283345,
1283356,
1300322,
},
["[DNT] Restored Coffer Key"] = {
1282521,
1282530,
},
["Annulation d’invisibilité"] = {
1282524,
},
["Ornemental – Utilisation de la clé à molette (peut être interrompue)"] = {
1282575,
},
["Suicide de fantôme"] = {
1282578,
},
["Pierre de lest"] = {
1282581,
},
["Fabrication d’un canon à froid"] = {
1282583,
},
["[DNT] Cosmetic - Holy Meditation"] = {
1282584,
},
["Lâcher le canon"] = {
1282586,
},
["Sources de folie"] = {
1282589,
1282596,
1282599,
1282613,
1282667,
1282673,
},
["Invocation de sacoche"] = {
1282592,
},
["Toucher apathique"] = {
1282593,
},
["[DNT] Loot Summon to Threat List"] = {
1282594,
},
["Bile catalytique"] = {
1282601,
1282602,
1282616,
1282622,
1282874,
1282931,
1287540,
},
["Perturbation de mana"] = {
1282604,
1282605,
1282610,
},
["[DNT] Cosmetic - Scroll check"] = {
1282614,
},
["[PH] Attacker Aura - Tree B"] = {
1282630,
},
["[PH] Attacker Aura - Heating Up - Tree B"] = {
1282632,
},
["12.1 Delves - All - Ula'tek Poison Pool: Spawn Spell, Large, Low"] = {
1282637,
},
["12.1 Delves - All - Ula'tek Poison Pool: Spawn Spell, Low"] = {
1282640,
},
["[DNT] Alayshen Read Idle"] = {
1282641,
},
["[DNT] Backup"] = {
1282644,
},
["[DNT] Cosmetic - Holy Scroll v2"] = {
1282645,
},
["Corbeaux du clair de lune"] = {
1282647,
1282762,
1282764,
1283965,
1284448,
},
["[DNT] Cosmetic - Holyfire Hand"] = {
1282652,
1312031,
},
["Bout portant"] = {
1282658,
},
["12.1 Delves - Mixed01 - V04 - Ingredients: Small"] = {
1282661,
},
["12.0.1_[TAZ] Play Bartender Cameo Timeline Scene (DNT)"] = {
1282669,
},
["Patrouilles"] = {
1282714,
1291109,
},
["Corps contaminé"] = {
1282716,
1290671,
},
["Corps contaminés"] = {
1282739,
},
["[DNT] Sanctum's Decree"] = {
1282741,
},
["Fantasmatique"] = {
1282743,
},
["Cœur de la meute"] = {
1282747,
},
["Dédain du gardien"] = {
1282750,
1282751,
},
["[DNT] Encounter - Despawn unit if no active encounter"] = {
1282772,
},
["Noyau du Vide ascendant"] = {
1282778,
},
["Forge du Vide ascendante"] = {
1282784,
1282787,
1282876,
},
["Récupérer un tapis de feuilles de jardin luxuriant"] = {
1282788,
},
["Parchemin de réflexion"] = {
1282789,
},
["Akiki"] = {
1282832,
},
["[DNT] Jump to Surface"] = {
1282833,
},
["[DNT] Jump to Surface - Knockback"] = {
1282835,
},
["[DNT] Jump to Surface - LOS Check"] = {
1282838,
1282840,
},
["Cuissardes de Gral"] = {
1282846,
},
["Fade Region [DNT]"] = {
1282847,
1282850,
1282858,
},
["[DNT] 12.1 - Housing - Endeavor - Ohn'ahran Plains - Teleport (RPS)"] = {
1282855,
},
["Détonation de la Lumière"] = {
1282868,
},
["Venin corrodant"] = {
1282869,
1282873,
},
["Vitesse de distorsion"] = {
1282875,
},
["Jaillissement de ligne tellurique"] = {
1282880,
},
["Situations de l’épreuve du style"] = {
1282881,
},
["S’équiper de la tenue de transmogrification de l’épreuve du style"] = {
1282882,
},
["12.1 Delves - TwilightsBlade01 - V04 - Bottomless Pit: Spawn Spell"] = {
1282884,
},
["Communion féline"] = {
1282885,
},
["Protection de poudre d’Aln fugace"] = {
1282888,
},
["12.1 Delves - TwilightsBlade01 - V04 - Boss: Arrival"] = {
1282896,
},
["DNT [Send Event]"] = {
1282898,
},
["[DNT] Cosmetic - Diver Helm"] = {
1282900,
},
["Position assise + pêche"] = {
1282907,
},
["[DNT] Port to Orgrimmar"] = {
1282908,
},
["[DNT] Port to Stormwind"] = {
1282910,
},
["[DNT] Flag Tracking Quest - 95247"] = {
1282912,
},
["[DNT] - BETA - Flag Unlock Content Scaling"] = {
1282922,
},
["[DNT] Talking Head: ZA Scenario C3 S3"] = {
1282923,
},
["Marqueur de porte"] = {
1282928,
1291124,
1291125,
1291126,
},
["Bassin d’âme tumultueux"] = {
1282932,
1282934,
1282942,
1282954,
1282955,
1282963,
1282965,
},
["[DNT] Ambush Alert"] = {
1282933,
},
["Faucon-pérégrin corrompu par le Vide"] = {
1282936,
},
["Rafale de glacelame"] = {
1282937,
1282945,
1282947,
},
["[DNT] Boss Emote - Ambush"] = {
1282939,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - Excellence"] = {
1282940,
1294416,
1294418,
1294425,
},
["Faiblesse de zone"] = {
1282944,
},
["Trésor héroïque"] = {
1282946,
},
["Ouvreur de porte"] = {
1282952,
1282958,
1291127,
1291128,
1291129,
},
["Garde-porte"] = {
1282959,
},
["Vérification de porte"] = {
1282960,
1282961,
1282962,
},
["Orbes balayants"] = {
1282967,
1282968,
1282969,
1282970,
},
["Sombre emprise"] = {
1282981,
1282982,
},
["Repas récent"] = {
1282987,
},
["[DNT] Throw Treat"] = {
1282988,
},
["[DNT] Bakar Snags Treat"] = {
1282989,
},
["Lancer une glande de zap-viscère"] = {
1282990,
},
["[DNT] Feed Credit Ping"] = {
1282992,
},
["[DNT] Shark Explode"] = {
1282998,
},
["[DNT] Shark Explode - Scale"] = {
1282999,
},
["[DNT] Talking Head: Scenario C3 S4"] = {
1283000,
},
["Ensemble : garde de marche-soleil bleue"] = {
1283002,
},
["Offrandes maximales obtenues"] = {
1283004,
},
["Poison mutilant"] = {
1283005,
},
["[DNT] Shark Explode - Missiles"] = {
1283015,
},
["[DNT] Kill Credit - Agility Course - Checkpoint"] = {
1283025,
},
["[DNT] Kill Credit - Agility Course - End"] = {
1283026,
},
["Trigger IGC - TSA [DNT]"] = {
1283035,
},
["Cieux terre-brisée"] = {
1283036,
},
["[DNT] Feed - Override Aura"] = {
1283056,
},
["[DNT] Kill Credit: Shark"] = {
1283059,
},
["[DNT Spawn Storm LT"] = {
1283063,
},
["Sszorak"] = {
1283077,
1286036,
},
["Éclair de maléfice"] = {
1283079,
},
["Monstruosité mutagène"] = {
1283090,
},
["[DNT] Consumptor Summon On Matrean - Periodic Aura"] = {
1283091,
},
["Régénération mutante"] = {
1283094,
},
["12.1 Delves - TwilightsBlade01 - V04 - Intro NPC: Taxi Cast"] = {
1283099,
},
["12.1 Delves - TwilightsBlade01 - V04 - Intro NPC: Taxi Arrival"] = {
1283102,
},
["Zan"] = {
1283105,
},
["Œil d’aigle"] = {
1283111,
},
["[DNT]Energize Whole"] = {
1283125,
},
["[DNT]Energize start"] = {
1283126,
},
["Emprise venimeuse"] = {
1283131,
},
["Ressac bourbeux"] = {
1283138,
1283303,
1283310,
},
["Choc des profondeurs"] = {
1283139,
},
["Déferlement aquatique"] = {
1283140,
1283149,
1283243,
},
["Combinaison d’éclats du Vide ascendants"] = {
1283168,
},
["[DNT] Toxic Water"] = {
1283230,
},
["12.1 Delves - TwilightsBlade01 - V04 - Quest Target A: Spawn Spell"] = {
1283232,
},
["12.1 Delves - TwilightsBlade01 - V04 - Quest Target A1: Interact"] = {
1283235,
},
["GENERIC Spell Visual: Poof"] = {
1283240,
},
["[DNT] Wolf Pup Color Shift"] = {
1283245,
1283445,
1283446,
1283449,
1283451,
},
["Invocation d’arantéliste"] = {
1283246,
},
["12.1 Delves - TwilightsBlade01 - V04 - Quest Target A2: Interact"] = {
1283256,
},
["[dnt] Arcane Conduit Knockback"] = {
1283259,
},
["[DNT] Convo end"] = {
1283261,
},
["12.1 Delves - TwilightsBlade01 - V04 - Quest Target A3: Interact"] = {
1283262,
},
["12.1 Delves - TwilightsBlade01 - V04 - Quest Target A4: Interact"] = {
1283263,
},
["12.1 Delves - TwilightsBlade01 - V04 - Quest Target A5: Interact"] = {
1283264,
},
["Stop Timeline Scene (DNT)"] = {
1283274,
},
["Rappel dimensionnel"] = {
1283277,
1283278,
1283280,
1283330,
1283331,
1283332,
},
["Sol nocif"] = {
1283281,
1283283,
1283290,
1287125,
1287133,
1287165,
1312792,
1312796,
1312797,
1314193,
},
["Attaquer cette cible"] = {
1283282,
},
["Cohésion spirituelle"] = {
1283291,
1283292,
1283294,
1283302,
1283309,
},
["La marée enragée"] = {
1283296,
1299530,
},
["Araignées de l’hiver"] = {
1283304,
1283305,
1283306,
1283307,
1283308,
1283363,
1284010,
},
["Protection de poudre d’Aln diminuée"] = {
1283314,
},
["Contrôle du sanctuaire"] = {
1283317,
},
["Rupture des crochets jumeaux"] = {
1283359,
},
["Léthargie de la Lumière"] = {
1283367,
},
["Subduer Cleanup [DNT]"] = {
1283369,
},
["Éclat de lumière fragmenté"] = {
1283377,
1283379,
},
["Éclat de lumière de bénédiction"] = {
1283378,
},
["Relique de la crypte intrigante"] = {
1283380,
},
["Surcharge de relique"] = {
1283381,
},
["Ensemble : atours de bataille peints de coursenuit"] = {
1283382,
},
["[DNT] Gate Visual"] = {
1283383,
1283384,
},
["Sandalettes arc-en-ciel"] = {
1283386,
},
["[DNT] Gather Zapgut Glands"] = {
1283388,
},
["Dégurgitation de mana"] = {
1283392,
1283396,
1283397,
1283398,
},
["Rayon de déplacement"] = {
1283394,
1283411,
},
["12.1 Delves - TwilightsBlade01 - V04 - Placed T1s: Spawn [Periodic Missile]"] = {
1283408,
},
["AI Brain - Generic - Spell Visual: Sleep"] = {
1283415,
},
["Aller ici"] = {
1283417,
},
["Fin de jeu de Midnight"] = {
1283431,
},
["Chemin tortueux"] = {
1283435,
},
["12.1 Delves - TwilightsBlade01 - V04 - Intro Taxi: Convo"] = {
1283438,
},
["Notification de fin de jeu"] = {
1283440,
},
["12.1 Delves - TwilightsBlade01 - V04 - Intro Taxi: Go T3 Patrol"] = {
1283450,
},
["[DNT] Ping Stray for Flee"] = {
1283452,
},
["Grand Prix terminé"] = {
1283453,
1283454,
},
["[DNT] Flying Ethereal Ping"] = {
1283456,
},
["Beau travail !"] = {
1283458,
},
["Pluie de poudre d’Aln"] = {
1283468,
},
["Protection de poudre d’Aln"] = {
1283469,
},
["[dnt] Channel: Anguish Beam to Target (reversed)"] = {
1283472,
},
["Foi vacillante"] = {
1283473,
},
["Plaque de pango"] = {
1283490,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12SN_Snakeoid_Decor_Tendril07.m2"] = {
1283492,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12SN_Snakeoid_Decor_Tendril08.m2"] = {
1283493,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Opulent_Table_Bar_Small01.M2"] = {
1283494,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Opulent_Sconce01.M2"] = {
1283495,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 8HU_KULTIRAS_ROPELIGHTS02.M2"] = {
1283497,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 8HU_KULTIRAS_ROPELIGHTS03.M2"] = {
1283498,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 8HU_KULTIRAS_ROPELIGHTS04.M2"] = {
1283499,
},
["Collect [DNT] [AUTOGEN] 12PH_LEG_undead_alchemy_table.M2"] = {
1283500,
},
["Récupérer une méridienne de Sourceroc"] = {
1283501,
},
["Baume du cédraptor"] = {
1283502,
},
["Collect [DNT] [AUTOGEN] 12PH_Shop_Spring_CherryBlossom_HangingLight01.m2"] = {
1283504,
},
["Ensemble : atours de bataille peints de porte-soleil"] = {
1283515,
},
["[DNT] Clone Stray"] = {
1283516,
},
["[DNT] Stray Befriended"] = {
1283518,
},
["Esquif du Nexus"] = {
1283519,
},
["Caresser une créature errante"] = {
1283524,
},
["[dnt] Imbuing"] = {
1283526,
},
["[DNT] Player Cred for Stray Dropoff"] = {
1283528,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - View Chest"] = {
1283532,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Summon"] = {
1283534,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Spawn [Periodic]"] = {
1283537,
},
["Réaction du Nexus"] = {
1283538,
},
["Barrière du Nexus"] = {
1283539,
1283543,
},
["Transporter une cellule de mana surchargée"] = {
1283545,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - Victory"] = {
1283548,
},
["Conduite de chiot"] = {
1283549,
1283550,
1310790,
1310791,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman A: Summon"] = {
1283551,
},
["Infiltration !"] = {
1283556,
},
["Transport d’« ingrédient » excentrique"] = {
1283560,
1284223,
1284224,
1284225,
1307689,
1307693,
},
["12.1 Delves - TwilightsBlade01 - V04 - Oddball Ingredient, Boot: Summon"] = {
1283562,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Throw Ingredient, Boot"] = {
1283569,
},
["Dissipation finale du sacré"] = {
1283589,
},
["Piège à venin"] = {
1283609,
1283610,
1283611,
1283617,
},
["Death Knight - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283621,
},
["Death Knight - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283622,
},
["Baiser de la veuve"] = {
1283623,
},
["[DNT] Talking Head: ZA Scenario C1 S2"] = {
1283624,
},
["Demon Hunter- Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283625,
},
["Demon Hunter- Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283628,
},
["Hunter- Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283629,
},
["Hunter- Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283630,
},
["Toucher de la veuve"] = {
1283631,
},
["Mage - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283634,
},
["Mage - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283635,
},
["Rogue - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283637,
},
["Rogue - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283639,
},
["Warlock - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283640,
},
["Warlock - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283641,
},
["Warrior - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283642,
},
["Warrior - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283643,
},
["Set Health 75%, No Regen - Self [DNT]"] = {
1283645,
},
["Druid - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283647,
},
["Druid - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283648,
},
["Druid - Midnight PrePatch - 11.2 Class Set 2pc - Healing"] = {
1283649,
},
["Druid - Midnight PrePatch - 11.2 Class Set 4pc - Healing"] = {
1283650,
},
["Evoker - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283651,
},
["Evoker - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283652,
},
["Evoker - Midnight PrePatch - 11.2 Class Set 2pc - Healing"] = {
1283653,
},
["Evoker - Midnight PrePatch - 11.2 Class Set 4pc - Healing"] = {
1283654,
},
["Shaman - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283655,
},
["Shaman - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283656,
},
["Shaman - Midnight PrePatch - 11.2 Class Set 2pc - Healing"] = {
1283657,
},
["Shaman - Midnight PrePatch - 11.2 Class Set 4pc - Healing"] = {
1283658,
},
["Paladin - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283659,
},
["Paladin - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283660,
},
["Jouet fétiche"] = {
1283661,
1284438,
},
["Paladin - Midnight PrePatch - 11.2 Class Set 2pc - Healing"] = {
1283662,
},
["Paladin - Midnight PrePatch - 11.2 Class Set 4pc - Healing"] = {
1283663,
},
["Monk - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283664,
},
["Monk - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283665,
},
["Monk - Midnight PrePatch - 11.2 Class Set 2pc - Healing"] = {
1283666,
},
["Monk - Midnight PrePatch - 11.2 Class Set 4pc - Healing"] = {
1283667,
},
["Priest - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283668,
},
["Priest - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283669,
},
["Priest - Midnight PrePatch - 11.2 Class Set 2pc - Healing"] = {
1283670,
},
["Priest - Midnight PrePatch - 11.2 Class Set 4pc - Healing"] = {
1283671,
},
["Ensemble : atours de bataille peints de chasselaube"] = {
1283673,
},
["[DNT] Cage"] = {
1283674,
},
["[DNT] Vehicle 01 - Maintain"] = {
1283676,
1285887,
},
["[DNT] Vehicle 01 - Summon"] = {
1283677,
1285886,
},
["Generic: Turn-in Circle, Cyan"] = {
1283682,
},
["[PH] Fire Bomb"] = {
1283686,
1283688,
1283694,
},
["Marteau du Vide ascendant"] = {
1283706,
1283779,
},
["[DNT] Poison Missile Cosmetic"] = {
1283714,
},
["Choc de kapara"] = {
1283722,
},
["S’occuper d’une créature errante"] = {
1283724,
},
["Portal [DNT]"] = {
1283728,
},
["Téléportation vers le sanctum d’Astalor"] = {
1283730,
},
["Choix de piège de cache-cache : sphère du Vide"] = {
1283748,
},
["[DNT] Ping Stray for Follow"] = {
1283752,
},
["Les fruits de la victoire"] = {
1283753,
},
["Le prix de la victoire"] = {
1283754,
},
["Choix de piège de cache-cache : piège de sable"] = {
1283759,
},
["Choix de piège de cache-cache : fumée et miroirs"] = {
1283760,
},
["Choix de piège de cache-cache : chant d’oiseau"] = {
1283762,
},
["[dnt] Health reduction no regen"] = {
1283764,
},
["[DNT] Script-Spawned Creature Monitor"] = {
1283766,
},
["Transmutation d’oublium dévorant"] = {
1283781,
},
["12.0.5 Prop Hunt - Reward Chest - No Reward"] = {
1283789,
},
["Parchemin de recherche"] = {
1283790,
},
["Bulle soufflebranchie"] = {
1283803,
1283804,
},
["[DNT] Walkable Pup Poops"] = {
1283812,
},
["[DNT] Ping Walkable Pup"] = {
1283813,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Complete Spawn Spell"] = {
1283815,
},
["Chiot en laisse"] = {
1283819,
1287395,
},
["[DNT] Ping Leasher"] = {
1283820,
},
["Vérification de la réinitialisation"] = {
1283824,
1283827,
},
["[DNT] Player Cred for Poop Pickup"] = {
1283826,
},
["Fontaine serpentine ombreuse"] = {
1283829,
},
["Fontaine serpentine brûlante"] = {
1283830,
},
["Fontaine serpentine sanglante"] = {
1283831,
},
["Broyeur d’hache"] = {
1283832,
1283834,
1283836,
1283839,
1283840,
1283841,
1285017,
1301081,
1301111,
1301112,
1301113,
1301114,
1302130,
1312846,
},
["Degré de préparation du distributeur de friandises"] = {
1283833,
},
["Cherche-abysse aile-de-Zoth"] = {
1283837,
},
["Cherchefonds aile-de-Zoth"] = {
1283838,
},
["[DNT] Companion Roc Mount - Master - Audio"] = {
1283845,
},
["Guard Salute (DNT)"] = {
1283848,
},
["[DNT] Companion Roc Mount - Head - Avian"] = {
1283851,
},
["[DNT] Companion Roc Mount - Head - Feline"] = {
1283852,
},
["[DNT] Companion Roc Mount - Head - Draconic"] = {
1283853,
},
["12.0.5 Event - Prop Hunt - Winner's Podium - Stats - Last Hider Traveled"] = {
1283859,
},
["Summon Attendant (DNT)"] = {
1283863,
1283864,
},
["12.0.5 Event - Prop Hunt - Winner's Podium - Stats - Highest Hider Traveled"] = {
1283865,
},
["Élémentaire de terre énervé périodique"] = {
1283879,
},
["[DNT] Travel Pack"] = {
1283880,
},
["[DNT] Cooldown Always Secret Test Spell"] = {
1283884,
},
["[DNT] Cooldown Never Secret Test Spell"] = {
1283885,
},
["Créer une grille"] = {
1283886,
},
["Éruption rocheuse"] = {
1283887,
1283889,
},
["[DNT] Aura Never Secret Test Spell"] = {
1283888,
},
["Créer une grille - Morceau de mur"] = {
1283890,
},
["Très gros rocher"] = {
1283891,
1283893,
},
["[DNT] Aura Always Secret Test Spell"] = {
1283894,
},
["[DNT] Spell Cast Always Secret Test Spell"] = {
1283895,
},
["[DNT] Spell Cast Never Secret Test Spell"] = {
1283896,
},
["12.0.5 Prop Hunt - Winner's Podium - LABEL - Last Hider Traveled"] = {
1283898,
},
["12.0.5 Prop Hunt - Winner's Podium - LABEL - Highest Hider Traveled"] = {
1283900,
},
["[DNT] Hawkstrider Packs"] = {
1283902,
},
["[PH] Giant Eagle Sunwalker Mount Blue"] = {
1283906,
},
["Roc solaire peint au crépuscule"] = {
1283908,
},
["Roc solaire peint par la flamme"] = {
1283910,
},
["[PH] Giant Eagle Sunwalker Mount White"] = {
1283911,
},
["Invasion de Némésis"] = {
1283918,
},
["Use Hotel Back Entrance (DNT)"] = {
1283927,
},
["[DNT] Accept Treats"] = {
1283931,
},
["Magie coalescente"] = {
1283942,
},
["Bonus purificateur"] = {
1283944,
},
["Abondance de points de vie"] = {
1283946,
},
["Magie rapide"] = {
1283947,
},
["À toute allure"] = {
1283948,
},
["Résilience rituelle"] = {
1283951,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Cancel Spawn Spell"] = {
1283953,
},
["12.1 Delves - TwilightsBlade01 - V04 - T1 Melee Dupe: Spawn Spell"] = {
1283957,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron 2: Throw Ingredient"] = {
1283967,
},
["Ensemble : totem de marche-soleil bleu"] = {
1283969,
},
["Grande entrée de Vidaeus"] = {
1283973,
},
["Ensemble : totem de marche-soleil sombre"] = {
1283980,
},
["Puissance rituelle"] = {
1283983,
},
["Ensemble : totem de marche-soleil doré"] = {
1283985,
},
["Ensemble : totem de marche-soleil blanc"] = {
1283986,
},
["Boss de l’Ost dévorant"] = {
1283997,
},
["<DNT> Future Power"] = {
1284003,
1284004,
1284135,
1284136,
1284142,
1284143,
1284149,
1284150,
1284157,
1284158,
1284161,
1284162,
},
["Transport de panier"] = {
1284028,
},
["Puits entortillâme"] = {
1284032,
1285620,
1285623,
1290390,
1300735,
},
["Rituel entortillâme"] = {
1284033,
1288772,
1288773,
1288780,
1290407,
},
["Rage détortillée"] = {
1284034,
},
["Téléportation vers Uldaman"] = {
1284037,
},
["[DNT] Dead Fish Poison Cosmetic"] = {
1284047,
},
["[DNT] Push Loot: Zapgut Gland"] = {
1284051,
},
["[DNT] Ping Zapgut Gland"] = {
1284052,
},
["[DNT] Summon Zapgut Gland"] = {
1284053,
},
["[DNT] Zapgut Gland Cosmetic"] = {
1284057,
},
["[DNT] Create Area Trigger @ Eel Dest"] = {
1284058,
},
["Vague rayonnante"] = {
1284059,
1284064,
1284067,
},
["[DNT] Push Loot: Zapgut Gland - Dummy Missile"] = {
1284065,
},
["Reflets dissonants"] = {
1284080,
1284081,
1284085,
},
["Reflet dissonant"] = {
1284082,
1289906,
},
["Réalités dissonantes"] = {
1284083,
},
["[DNT] Alliance Pup Guardian"] = {
1284088,
},
["Promenade de chiot"] = {
1284089,
1284100,
1291661,
1306222,
1306223,
},
["Mount Fix Up (DNT)"] = {
1284090,
},
["Nébuleuse de lien"] = {
1284097,
1284101,
1284102,
1284104,
1284105,
1284106,
1284107,
1284125,
},
["[DNT] Horde Pup Guardian"] = {
1284099,
},
["Barrage de possession"] = {
1284103,
1292034,
1292036,
1292055,
1306988,
},
["Frappes d’évidage"] = {
1284109,
1284110,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Gazebo02.M2"] = {
1284111,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Path_SteppingStones01.M2"] = {
1284112,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Path_SteppingStones02.M2"] = {
1284113,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Path_SteppingStones03.M2"] = {
1284114,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Path_SteppingStones04.M2"] = {
1284115,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Opulent_WallLamp01.M2"] = {
1284116,
},
["Récupérer une lampe luminescente elfe purifiée"] = {
1284117,
},
["En partie vide"] = {
1284120,
},
["Presque entièrement vide"] = {
1284121,
},
["Entièrement vide"] = {
1284122,
},
["Poigne de la vrille"] = {
1284130,
},
["Croissance lente"] = {
1284131,
},
["Cadavres séchés"] = {
1284132,
},
["Parchemin donné"] = {
1284134,
},
["Interférence de don"] = {
1284137,
},
["Échange d’améliorations"] = {
1284138,
},
["Protection accablante"] = {
1284139,
},
["Trouée"] = {
1284140,
},
["Polyvalence rituelle"] = {
1284141,
},
["Baston générale"] = {
1284145,
},
["Chacun ses affaires"] = {
1284146,
},
["Retrait dangereux"] = {
1284147,
},
["Magie inversée"] = {
1284152,
},
["Bannière équilibrée"] = {
1284153,
},
["Titiller l’armée"] = {
1284154,
},
["Prouesse rituelle"] = {
1284155,
},
["Conscience mentale"] = {
1284160,
},
["Magie moins oppressive"] = {
1284163,
},
["[DNT] Interstitial 02 - Complete"] = {
1284170,
},
["Failles magiques"] = {
1284171,
},
["Dangers supplémentaires"] = {
1284172,
},
["Dangers amoindris"] = {
1284173,
},
["Fouille au trésor"] = {
1284174,
},
["Surabondance de trésors"] = {
1284175,
},
["[DNT] Arm Clue"] = {
1284184,
},
["[DNT] Collar Clue"] = {
1284185,
},
["Apparition de fantôme"] = {
1284186,
},
["Aura : peut cliquer sur des écailles"] = {
1284187,
},
["Aura : peut cliquer sur des viscères"] = {
1284188,
},
["Aura : peut cliquer sur une perle"] = {
1284189,
},
["Mélange âcre"] = {
1284190,
},
["Venin vivant"] = {
1284207,
1284209,
1284430,
1284431,
1284432,
1284445,
1284446,
1284455,
1291368,
1292441,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron 3: Throw Ingredient"] = {
1284218,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron 5: Throw Ingredient"] = {
1284219,
},
["Bénédiction du pouvoir abyssal"] = {
1284220,
},
["Écailles pernicieuses"] = {
1284221,
1284353,
},
["Bénédiction des tempêtes mantiques"] = {
1284222,
},
["Pouvoir abyssal"] = {
1284226,
1284227,
1284228,
1284229,
1284246,
},
["[DNT] Flag Havoc Tracking Event"] = {
1284233,
},
["Coagulation de venin"] = {
1284251,
1284252,
1284429,
1284454,
},
["Teinte du Vide"] = {
1284260,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Missile, Boot"] = {
1284283,
},
["Push Loot Hastily Written Note J (DNT)"] = {
1284284,
},
["Push Loot Hastily Written Note N (DNT)"] = {
1284285,
},
["Push Appropriate Letter (DNT)"] = {
1284286,
},
["[DNT] Talking Head: Scenario C4 S4"] = {
1284301,
},
["Jeter au feu"] = {
1284304,
},
["Ajouter les ingrédients"] = {
1284342,
},
["[DNT] Cancel Function Auras"] = {
1284351,
},
["[DNT] Ingredient Ping"] = {
1284354,
},
["[DNT] Ofi Summon"] = {
1284360,
},
["[DNT] No more Ofi"] = {
1284364,
},
["Installation de l’œuf"] = {
1284378,
},
["Couvée"] = {
1284380,
},
["[DNT] Cosmetic Poof"] = {
1284387,
},
["[DNT] Ping Friends"] = {
1284388,
},
["Summoning VFX [DNT]"] = {
1284390,
},
["Shrine Missiles VFX [DNT]"] = {
1284391,
},
["Activate Summoning 1 [DNT]"] = {
1284392,
},
["Activate Summoning 2 [DNT]"] = {
1284393,
},
["Summoned Skeleton VFX [DNT]"] = {
1284395,
},
["Summoning Unit VFX [DNT]"] = {
1284396,
},
["Wave Event Convo 0 [DNT]"] = {
1284397,
},
["Play StayAwhile ERP 1 [DNT]"] = {
1284412,
},
["Play StayAwhile ERP 2 [DNT]"] = {
1284413,
},
["Play StayAwhile TRO 2 [DNT]"] = {
1284414,
},
["Play StayAwhile TRO 1 [DNT]"] = {
1284415,
},
["Abandon Quest / Complete Quest [DNT]"] = {
1284417,
},
["Cancel Tracker [DNT]"] = {
1284418,
},
["KC: 50% Bar Fill [DNT]"] = {
1284420,
},
["Gouttelettes toxiques"] = {
1284434,
1284441,
1284443,
1284444,
1284447,
1284449,
1284451,
1285799,
},
["Heurt de renforcement"] = {
1284458,
1284459,
},
["[DNT]Bronze Affix Marker Spell"] = {
1284462,
},
["[DNT]Bronze Affix Odd Week Marker Aura"] = {
1284464,
},
["[DNT]Bronze Affix Even Week Marker Aura"] = {
1284465,
},
["Sang chancreux"] = {
1284471,
1284483,
1284484,
},
["Miasme débilitant"] = {
1284477,
1284485,
1284486,
},
["Didacticiel des noyaux du Vide nébuleux accepté"] = {
1284478,
},
["Injection de venin sanglant"] = {
1284487,
1284491,
1310126,
},
["[DNT] BOSS 02 Aura"] = {
1284496,
},
["[DNT] BOSS 03 Aura"] = {
1284498,
},
["[DNT] BOSS 01 Teleport"] = {
1284507,
},
["[DNT] BOSS 02 Teleport"] = {
1284508,
},
["[DNT] BOSS 03 Teleport"] = {
1284509,
},
["[DNT] Grant Field Accolade - Currency"] = {
1284514,
},
["[DNT] Destroy Priestess"] = {
1284518,
},
["[DNT] Encounter Event"] = {
1284520,
1285655,
1288553,
1289688,
1289997,
},
["[DNT] BOSS Stun"] = {
1284537,
},
["Evaluate [DNT]"] = {
1284538,
1291406,
},
["[DNT] Ping Trolls"] = {
1284544,
},
["Transport de gelée venimeuse"] = {
1284546,
},
["Vapeurs coalescentes"] = {
1284550,
},
["Déplacement détonant"] = {
1284552,
1284554,
1284592,
},
["Lancer la gelée venimeuse"] = {
1284553,
},
["[DNT] Cancel Sniffenseeker Guardian"] = {
1284555,
},
["Vapeur toxique"] = {
1284561,
1284563,
},
["[DNT] Cosmetic Venom Missile"] = {
1284562,
1284565,
1284585,
},
["Arsenal : armes de brise-drake"] = {
1284566,
},
["[DNT] Circle Visual"] = {
1284568,
1284603,
},
["Arsenal : armes de damniflore"] = {
1284569,
},
["[DNT] Venomancer Cosmetic"] = {
1284570,
},
["[DNT] Reward Controller"] = {
1284571,
},
["Mort de larve"] = {
1284572,
},
["[DNT] Preyseeker's Prize"] = {
1284573,
},
["[DNT] Cancel Vehicle Auras"] = {
1284581,
},
["Transport d’urne d’esprit"] = {
1284587,
},
["Stase vitriolique"] = {
1284588,
1284606,
1284610,
1284626,
1284635,
1284719,
1284721,
1284735,
1284736,
},
["Toxines hélicoïdales"] = {
1284590,
1284799,
1284801,
1284802,
1284810,
1284813,
1284940,
1288336,
1288341,
1301774,
1301776,
1301777,
1301779,
1301781,
1301782,
1301853,
1301854,
1301899,
1311488,
},
["[DNT] Unlocking"] = {
1284593,
},
["Lancer l’urne d’esprit"] = {
1284596,
},
["Nullaeus Spawn [DNT]"] = {
1284598,
},
["[DNT] Wild Witch Controller"] = {
1284600,
},
["Doomsayer Advert (DNT)"] = {
1284605,
},
["Imprégnation de sang"] = {
1284613,
1293969,
1298484,
},
["Transport d’œuf pétrifié"] = {
1284624,
},
["Échardes ombreuses"] = {
1284627,
},
["Ichor stygien"] = {
1284628,
1284633,
},
["Lancer l’œuf pétrifié"] = {
1284629,
},
["[DNT] Lumber Mailer"] = {
1284630,
},
["[DNT] Send Mailer"] = {
1284637,
1284681,
1284682,
1284683,
1284684,
1284685,
1284686,
1284687,
1284688,
1284690,
1284691,
1284692,
},
["Cataclysme cendré doré"] = {
1284640,
1284656,
},
["Bloodsoaked FX"] = {
1284653,
},
["Œuf pétrifié"] = {
1284654,
},
["Jeter l’urne d’esprit"] = {
1284657,
},
["Mort familière"] = {
1284662,
},
["Push event01 [DNT]"] = {
1284673,
},
["Push event02 [DNT]"] = {
1284674,
},
["Push event03 [DNT]"] = {
1284675,
},
["Push event04 [DNT]"] = {
1284676,
},
["Loup de monte déformé par les sha"] = {
1284679,
},
["[DNT] Teleport inside Temple"] = {
1284693,
1284694,
1284695,
},
["Mycélium du seigneur des spores"] = {
1284696,
1284698,
},
["[DNT] All Objectives Complete"] = {
1284704,
},
["[DNT] Cancel Vehicle Auras + Teleport to Start"] = {
1284706,
},
["[DNT] First Area NOT Complete"] = {
1284707,
},
["Bombe de mana bondissante"] = {
1284713,
1284714,
1284717,
1284718,
},
["Flaque de mana"] = {
1284715,
1284716,
},
["Feinte magistrale"] = {
1284726,
1284730,
},
["Énergie du venin"] = {
1284728,
},
["Énergie vitriolique"] = {
1284729,
1285190,
},
["Conduit instable"] = {
1284738,
1285384,
1285402,
1285414,
1285417,
},
["Déluge des arcanes"] = {
1284739,
1284740,
1284741,
},
["[DNT] Look At Testing - Ping Creature"] = {
1284742,
},
["Push Appropriate Convo (DNT)"] = {
1284755,
},
["Shrine Hex VFX [DNT]"] = {
1284757,
},
["Déclamation de sort"] = {
1284779,
},
["Expulsion obscure"] = {
1284785,
1284795,
1298583,
},
["Ordre : Ruée phasique"] = {
1284791,
},
["Patte-suie"] = {
1284800,
},
["Expulsion déflagrante"] = {
1284814,
1284815,
1298587,
},
["[DNT]Route Messaging"] = {
1284820,
1284821,
1284990,
},
["Prisme d’élimination"] = {
1284931,
},
["Matrice d’élimination"] = {
1284933,
},
["Explosion de toxines"] = {
1284941,
1284947,
1284948,
},
["[DNT]Lindormi Path Visual"] = {
1284944,
1284949,
},
["[DNT]Lindormi Path Visual (Missiles Version)"] = {
1284959,
1284960,
},
["Glissespore lumineux"] = {
1284973,
},
["[DNT] Conversation Start: Stage 02"] = {
1284974,
},
["[DNT] Conversation Start: Stage 02 -> Stage 03"] = {
1284975,
},
["Combinaison de délicieux sporencas"] = {
1284976,
},
["Renvoyer le chat perdu à la maison"] = {
1284979,
},
["Symphonie macabre"] = {
1284980,
1284984,
1284994,
1284995,
1284996,
1285707,
1285708,
1286294,
1294752,
},
["[DNT] Cancel Conversations"] = {
1284982,
},
["Explosion étourdissante (proc)"] = {
1284991,
},
["+20 à la pêche de Midnight"] = {
1284998,
},
["Escargot-chardon à pointes"] = {
1284999,
},
["[DNT] Collected one lost animal"] = {
1285004,
},
["Endeavor Vendor [DNT]"] = {
1285005,
},
["[DNT] Collect lost animals"] = {
1285006,
},
["[DNT] Remove collected one lost animal aura"] = {
1285009,
},
["Sphère d’âmes libérée"] = {
1285012,
1285597,
1285902,
1285946,
1291526,
1291527,
},
["Sphère d’âmes"] = {
1285016,
1285029,
1285914,
1291523,
1291524,
1291572,
},
["Lancer la campagne des chroniques de Jaina"] = {
1285045,
1285046,
1285048,
1285049,
},
["Invocation de vol paranormal"] = {
1285050,
},
["Orbe gravitationnel"] = {
1285066,
},
["Récupérer une flèche rituelle dévorante"] = {
1285071,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_SucculentShrub_A01.m2"] = {
1285072,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_SucculentShrub_B02.m2"] = {
1285073,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_SucculentShrub_B01.m2"] = {
1285074,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusSaguaro_B01.m2"] = {
1285075,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusSaguaro_B02.m2"] = {
1285076,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusSaguaro_B03.m2"] = {
1285077,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusSaguaro_C02.m2"] = {
1285078,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusSaguaro_D01.m2"] = {
1285079,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusSaguaro_D02.m2"] = {
1285080,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_Grass_A01.m2"] = {
1285081,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_Grass_B01.m2"] = {
1285082,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_Grass_B02.m2"] = {
1285083,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusSpiked_C01.m2"] = {
1285084,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusSpiked_D01.m2"] = {
1285085,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_SucculentShrub_B03.m2"] = {
1285086,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_Coconut_A01.m2"] = {
1285087,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_Coconut_A02.m2"] = {
1285088,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DesertBrush_A01.m2"] = {
1285089,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DesertBrush_B02.m2"] = {
1285090,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DesertBrush_C01.m2"] = {
1285091,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernDesert_A01.m2"] = {
1285092,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernDesert_A02.m2"] = {
1285093,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernDesert_A03.m2"] = {
1285094,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernDesert_B01.m2"] = {
1285095,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernDesert_B02.m2"] = {
1285096,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DuneGrass_A01.m2"] = {
1285097,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DuneGrass_A02.m2"] = {
1285098,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DuneGrassDry_A01.m2"] = {
1285099,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DuneGrassDry_A02.m2"] = {
1285100,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_GrassLush_A01.m2"] = {
1285101,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_GrassLush_B01.m2"] = {
1285102,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_GrassLush_B02.m2"] = {
1285103,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernLush_A01.m2"] = {
1285104,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernLush_A02.m2"] = {
1285105,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernLush_A03.m2"] = {
1285106,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernLush_B01.m2"] = {
1285107,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernLush_B02.m2"] = {
1285108,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusPricklyPear_B01.m2"] = {
1285109,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusPricklyPear_D02.m2"] = {
1285110,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_ShrubWild_A01.m2"] = {
1285111,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_ShrubWild_A02.m2"] = {
1285112,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FlowerAster_A01.m2"] = {
1285113,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FlowerAster_A03.m2"] = {
1285114,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DesertBrushLush_A01.m2"] = {
1285115,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DesertBrushLush_B02.m2"] = {
1285116,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DesertBrushLush_C01.m2"] = {
1285117,
},
["Récupérer un râtelier d’armes « Armes interdites » de Bob le tavernier"] = {
1285118,
},
["[DNT] Cosmetic Arrow Missile"] = {
1285125,
1285126,
1285127,
},
["[DNT] First Area Complete - Conversation"] = {
1285128,
},
["[DNT] Cancel Missiles"] = {
1285131,
},
["[DNT] Checkpoint Cosmetic Aura"] = {
1285136,
},
["Jonc fleuri de mande-spores"] = {
1285138,
},
["Sporocœur d’Embourbe-pourri"] = {
1285139,
1309012,
},
["[DNT] Ghost Effect"] = {
1285140,
},
["[DNT] Squish Eggs"] = {
1285142,
1285144,
},
["[DNT] Ramp Boost"] = {
1285143,
},
["Obstacle aquatique"] = {
1285145,
},
["Couteaux de lancer"] = {
1285148,
1285149,
1285150,
1285153,
1285167,
1285168,
1285169,
1285171,
1285396,
1295429,
},
["[DNT] Summon Spider - Knockback"] = {
1285152,
},
["[DNT] Smash Cosmetic Aura"] = {
1285154,
},
["[DNT] Smash Cover"] = {
1285156,
1293728,
},
["[DNT] Smash Jump Charge"] = {
1285157,
1293724,
},
["Amanites protectrices"] = {
1285161,
},
["Amanites détonantes"] = {
1285163,
},
["Nullify Guardian Attacks on Creature [DNT]"] = {
1285170,
},
["[DNT] Knife Visual"] = {
1285172,
},
["Punition divine"] = {
1285178,
1285186,
1285189,
1285376,
1318892,
1318936,
1318937,
1318939,
1318940,
1318941,
},
["[DNT] Investigate Dagger"] = {
1285185,
},
["Generator - Aqir Egg - Summon Larva"] = {
1285194,
1285195,
1285200,
},
["[DNT] Talking Head: Scenario C1 S3"] = {
1285208,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_AloeBush_A01.m2"] = {
1285217,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_AloeBush_A02.m2"] = {
1285218,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_AloeBush_B01.m2"] = {
1285219,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_AloeBushBlue_A01.m2"] = {
1285220,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_AloeBushBlue_A02.m2"] = {
1285221,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_AloeBushBlue_B01.m2"] = {
1285222,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BallCactus_A01.m2"] = {
1285223,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BallCactus_A02.m2"] = {
1285224,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BallCactus_B01.m2"] = {
1285225,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Tree_Pine_B01.m2"] = {
1285226,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_SucculentPalm_B02.m2"] = {
1285227,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_SucculentPalm_B03.m2"] = {
1285228,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_SucculentPalm_B04.m2"] = {
1285229,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_SucculentPalm_B05.m2"] = {
1285230,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BushWild_A01.m2"] = {
1285231,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BushWild_A02.m2"] = {
1285232,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BushWild_B01.m2"] = {
1285233,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_Tumbleweed_A02.m2"] = {
1285234,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_Tumbleweed_B01.m2"] = {
1285235,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_Palm_A01.m2"] = {
1285236,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_Palm_B01.m2"] = {
1285237,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_Palm_B02.m2"] = {
1285238,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_Palm_B03.m2"] = {
1285239,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_PalmStump_A01.m2"] = {
1285240,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_PalmStump_A02.m2"] = {
1285241,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_PalmLog_A01.m2"] = {
1285242,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_PalmLog_A02.m2"] = {
1285243,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_Baobab_B01.m2"] = {
1285244,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_Baobab_C01.m2"] = {
1285245,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_Baobab_C02.m2"] = {
1285246,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_BaobabYellow_B01.m2"] = {
1285247,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_BaobabYellow_C01.m2"] = {
1285248,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_BaobabYellow_C02.m2"] = {
1285249,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Tree_PineRed_A01.m2"] = {
1285250,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BushSpriggy_A01.m2"] = {
1285251,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BushSpriggy_C01.m2"] = {
1285252,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BushSpriggy_C02.m2"] = {
1285253,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BushSpriggy_D01.m2"] = {
1285254,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Tree_PineStump_A02.m2"] = {
1285255,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_Blueberry_A01.m2"] = {
1285256,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_Blueberry_B01.m2"] = {
1285257,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_BushBirch_A01.m2"] = {
1285258,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_BushBirch_B01.m2"] = {
1285259,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_BushLeafy_B01.m2"] = {
1285260,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_BushWillow_A01.m2"] = {
1285261,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_BushWillow_A02.m2"] = {
1285262,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_BushWillow_B01.m2"] = {
1285263,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_ClubMoss_B01.m2"] = {
1285264,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_ClubMoss_B02.m2"] = {
1285265,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_Shrub_B01.m2"] = {
1285266,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_ShrubIvy_C01.m2"] = {
1285267,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_Shrub_C01.m2"] = {
1285268,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_ShrubIvy_B01.m2"] = {
1285269,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_ShrubIvy_B02.m2"] = {
1285270,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_ShrubIvy_C02.m2"] = {
1285271,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Tree_Ash_B01.m2"] = {
1285272,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Tree_PineLog_B01.m2"] = {
1285273,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Tree_PineStump_A01.m2"] = {
1285274,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Tree_Ash_B02.m2"] = {
1285275,
},
["[DNT] Test NPC Aura"] = {
1286956,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Rock_ClusterSmall_B01.m2"] = {
1285276,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Rock_ClusterSmall_B02.m2"] = {
1285277,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Rock_Medium_B01.m2"] = {
1285278,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Rock_Medium_B02.m2"] = {
1285279,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Rock_Medium_B03.m2"] = {
1285280,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Rock_B01.m2"] = {
1285281,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Rock_C01.m2"] = {
1285282,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Rock_C02.m2"] = {
1285283,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Rock_D01.m2"] = {
1285284,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BushWildDry_A01.m2"] = {
1285285,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BushWildDry_A02.m2"] = {
1285286,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BushWildDry_B01.m2"] = {
1285287,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_Acacia_B01.m2"] = {
1285288,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_Acacia_B02.m2"] = {
1285289,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_Acacia_B03.m2"] = {
1285290,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_Acacia_B04.m2"] = {
1285291,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_SucculentSmall_C01.m2"] = {
1285292,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_SucculentSmall_C02.m2"] = {
1285293,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_SucculentSmall_C03.m2"] = {
1285294,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Rock_C03.m2"] = {
1285295,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Bloom_Plant_FlowerBush_B02.m2"] = {
1285296,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Bloom_Plant_FlowerBush_B03.m2"] = {
1285297,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Bloom_Plant_BallCactus_B01.m2"] = {
1285298,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Bloom_Plant_BallCactus_B02.m2"] = {
1285299,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Bloom_Plant_BallCactus_C01.m2"] = {
1285300,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Bloom_Plant_Flower_B01.m2"] = {
1285301,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Rock_Medium_B04.m2"] = {
1285302,
},
["Renvoyer le raptor perdu à la maison"] = {
1285373,
},
["[DNT] Gathering Credit"] = {
1285382,
},
["Chasse aux démons primaire"] = {
1285383,
},
["Décharge instable"] = {
1285388,
1285446,
},
["[DNT] Movement Test"] = {
1285391,
},
["Voile domanaar"] = {
1285392,
1294419,
},
["[DNT] Smash Target Warning"] = {
1285399,
},
["Voile levé"] = {
1285401,
1297522,
},
["Clairvoyance domanaar"] = {
1285403,
},
["Levée de voile"] = {
1285404,
},
["En bouillie"] = {
1285405,
1285909,
1293730,
},
["[DNT] Smash - Near Hit"] = {
1285406,
1293729,
},
["Vents de travers déchaînés"] = {
1285419,
1285425,
1285443,
1285444,
1285453,
1285616,
1297096,
1297111,
1312219,
},
["[DNT] Homeowner is Present"] = {
1285424,
},
["[DNT] Weekly - Attend Gathering Area Aura"] = {
1285428,
},
["[DNT] Postal Race Complete - Cover"] = {
1285429,
1287479,
},
["[DNT] Go Go Go"] = {
1285431,
},
["Bourrasques turbulentes"] = {
1285447,
1285587,
},
["[DNT] Blood+ Shadow Active Aura"] = {
1285456,
},
["[DNT] Snow Pile Interact"] = {
1285462,
},
["[DNT] Talking Head: Zul'Aman - Major 01 - Intro"] = {
1285466,
},
["[DNT] Elemental Progress Tracker - Player"] = {
1285467,
},
["Continuer"] = {
1285473,
},
["[DNT] Shadow + Fire Fountain Active Aura"] = {
1285483,
},
["[DNT] Cosmetic Spawnin Missile"] = {
1285484,
1285501,
},
["[DNT] Magic Snow Pile"] = {
1285485,
},
["Cascade cosmique"] = {
1285493,
1285580,
1285581,
},
["Collier du Vide"] = {
1285496,
},
["Piétinement accablant"] = {
1285498,
},
["Morsures frénétiques"] = {
1285499,
1286034,
},
["On Public Scenario 01 (DNT)"] = {
1285502,
},
["Feu virulent"] = {
1285508,
1285509,
},
["Récupérer une pousse de palmier de Zuldazar"] = {
1285511,
},
["Récupérer un palmier de Zuldazar à maturité"] = {
1285512,
},
["Récupérer un palmier de Zuldazar en pleine croissance"] = {
1285513,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Tree_PalmLarge_A01.m2"] = {
1285514,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_FlowerBush_B01.m2"] = {
1285515,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_FlowerBush_B02.m2"] = {
1285516,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_FlowerAccent_C01.m2"] = {
1285517,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_FlowerAccent_D01.m2"] = {
1285518,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_FlowerAccent_D02.m2"] = {
1285519,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_FlowerAccent_D03.m2"] = {
1285520,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Grass_B01.m2"] = {
1285521,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Grass_B02.m2"] = {
1285522,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Grass_B03.m2"] = {
1285523,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Grass_C01.m2"] = {
1285524,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Bush_A01.m2"] = {
1285525,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Bush_C01.m2"] = {
1285526,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Bush_D01.m2"] = {
1285527,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Fern_B01.m2"] = {
1285528,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Fern_B02.m2"] = {
1285529,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Fern_B03.m2"] = {
1285530,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Fern_A01.m2"] = {
1285531,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Fern_A02.m2"] = {
1285532,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_MossClump_A01.m2"] = {
1285533,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_MossClump_A02.m2"] = {
1285534,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_MossClump_A03.m2"] = {
1285535,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_MossClump_A04.m2"] = {
1285536,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_MossClump_A05.m2"] = {
1285537,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Vines_A01.m2"] = {
1285538,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Vines_A02.m2"] = {
1285539,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Vines_A03.m2"] = {
1285540,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_WaterGrass_B01.m2"] = {
1285541,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_WaterGrass_B02.m2"] = {
1285542,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_WaterGrass_C01.m2"] = {
1285543,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_WaterClover_B01.m2"] = {
1285544,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_WaterClover_B02.m2"] = {
1285545,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_WaterClover_C01.m2"] = {
1285546,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_BushLeafy_A01.m2"] = {
1285547,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_BushLeafy_B01.m2"] = {
1285548,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_BushLeafy_B02.m2"] = {
1285549,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_BushLeafy_B03.m2"] = {
1285550,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_BushLeafy_B04.m2"] = {
1285551,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_IvyBush_A01.m2"] = {
1285552,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_IvyBush_B01.m2"] = {
1285553,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_IvyBush_B02.m2"] = {
1285554,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_IvyBush_C01.m2"] = {
1285555,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_IvyBush_C02.m2"] = {
1285556,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_IvyBush_D01.m2"] = {
1285557,
},
["[DNT] Ramp Boost - Air Control"] = {
1285568,
},
["À fond la caisse"] = {
1285572,
},
["[DNT] Ley Lightning Visual"] = {
1285575,
},
["[DNT] Throwing Mail - Aura"] = {
1285577,
},
["[DNT] Active Fountain Aura"] = {
1285578,
1289049,
},
["Au frais"] = {
1285583,
},
["[DNT] Speed Boost Charge"] = {
1285601,
},
["Tempête naissante"] = {
1285602,
1285604,
1285622,
1285665,
1285988,
1286658,
},
["Faction Override - Horde to Alliance (DNT)"] = {
1285603,
},
["[DNT] Teleport to Base at End of Lorewalk"] = {
1285608,
},
["Revenir à sa forme"] = {
1285609,
1285611,
1315104,
1315106,
},
["Entailles venimeuses"] = {
1285617,
1285618,
},
["Flèche du Nexus"] = {
1285621,
},
["Bondir au sol"] = {
1285628,
},
["Effort renforcé"] = {
1285629,
},
["[DNT] Tick - Spawn Idle"] = {
1285632,
},
["[DNT]Show Icons On Map"] = {
1285638,
},
["Marche de l’effroi"] = {
1285640,
1285643,
1285647,
1285697,
1285711,
1285743,
1289900,
1297435,
1297437,
1297445,
1312865,
1312866,
},
["Escorte de bébé kapara"] = {
1285642,
},
["Play StayAwhile AKW - 2 [DNT]"] = {
1285648,
},
["Play StayAwhile AKW - 1 [DNT]"] = {
1285649,
},
["Sac aux mouvements suspects"] = {
1285650,
},
["Play TLS [DNT]"] = {
1285658,
1285675,
1296970,
1297097,
1297315,
1297347,
},
["Lancer la campagne des chroniques de Tyr"] = {
1285666,
1285667,
1285668,
1285670,
1302913,
1302915,
1302916,
1302923,
1302924,
1302925,
},
["Course renforcée"] = {
1285669,
1285686,
},
["Un sac pour cachette !"] = {
1285671,
},
["Annulation d’Un sac pour cachette !"] = {
1285673,
},
["Examen terminé"] = {
1285677,
},
["Embrasement entortillâme"] = {
1285681,
1287301,
1290569,
1293660,
1293664,
},
["[DNT] Klaxid Idle"] = {
1285682,
},
["Voile obscur"] = {
1285685,
},
["[DNT] Arcane Aura"] = {
1285689,
},
["[DNT] Nexus Charged"] = {
1285690,
},
["[DNT] Siphoid Idle"] = {
1285694,
},
["Bond renforcé"] = {
1285695,
},
["Thorium éblouissant"] = {
1285705,
},
["[DNT] Ethereal Trail Aura"] = {
1285706,
},
["Minuit perpétuel"] = {
1285722,
1285723,
1287447,
},
["Ligne d’arrivée"] = {
1285729,
},
["[DNT] Whirlwind Hazard"] = {
1285730,
1285731,
},
["Maelström hurlant"] = {
1285732,
1285828,
1286215,
1287225,
1287243,
1287302,
1301549,
1309058,
},
["Récupérer un panier à pique-nique de bon augure"] = {
1285734,
},
["Récupérer un panier à repas de bon augure"] = {
1285735,
},
["Assaut affamé"] = {
1285744,
1285746,
1285791,
},
["Fuite ondulante"] = {
1285752,
1285759,
},
["Impact de fuite ondulante"] = {
1285753,
1285760,
},
["Serpents en fuite !"] = {
1285755,
1285762,
},
["[DNT] Cosmetic Cast - Shadow"] = {
1285764,
1285765,
1285769,
1285802,
1286363,
1291456,
},
["Appareil photo Épingl-o-matic"] = {
1285766,
},
["[DNT] Highlight Sprint"] = {
1285767,
},
["Ranger l’appareil photo Épingl-o-matic"] = {
1285768,
},
["[DNT] Arcane Spark Periodic"] = {
1285793,
},
["Libération des bêtes"] = {
1285794,
},
["12.1 Ulatek -  Campaign - Ch 1 - Cosmetic - Poison Beam Channel (RRN)"] = {
1285803,
},
["[DO NOT USE]monk ring but 10 min"] = {
1285805,
},
["Nettoyage de jouets"] = {
1285809,
},
["[DNT][Not show]"] = {
1285822,
},
["[DNT]Summon 1 for ux test"] = {
1285826,
},
["Courant meurtrier"] = {
1285827,
},
["Récupérer une marmite sin’dorei couverte"] = {
1285829,
},
["Récupérer une marmite sin’dorei découverte"] = {
1285830,
},
["[DNT] Toss Battery - Pylon Self Damage"] = {
1285837,
},
["Manifestation de l’effroi"] = {
1285840,
1285842,
1285844,
1285846,
1290316,
1308729,
},
["Inaltérable"] = {
1285847,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] ULDUM_CROPS_SUGARCANE01.M2"] = {
1285855,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] ULDUM_CROPS_SUGARCANE06.M2"] = {
1285856,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] ULDUM_CROPS_SUGARCANEROW03.M2"] = {
1285857,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] ULDUM_CROPS_SUGARCANEROW04.M2"] = {
1285858,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] PA_CROP_BIGBANANA.M2"] = {
1285859,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 8RIV_FarmCabbage_Single_01.m2"] = {
1285860,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 8RIV_FarmCabbage_Single_02.m2"] = {
1285861,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10DG_Dragon_Fruit02.m2"] = {
1285862,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 11ETI_Main_Plant_Lettuce_B01.m2"] = {
1285863,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 11ETI_Main_Plant_Lettuce_C01.m2"] = {
1285864,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 11ETI_Main_Plant_Lettuce_C02.m2"] = {
1285865,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Banana_Bunch01.m2"] = {
1285866,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Tree_PalmLarge_B01.m2"] = {
1285867,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Tree_PalmLarge_B02.m2"] = {
1285868,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Oasis_Plant_AccentFern_A01.m2"] = {
1285869,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Oasis_Plant_AccentFern_B01.m2"] = {
1285870,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Oasis_Plant_AccentFern_B02.m2"] = {
1285871,
},
["Repli de la conscience collective"] = {
1287531,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Tree_Banana_A01.m2"] = {
1285872,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Tree_Banana_A02.m2"] = {
1285873,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Tree_Banana_A03.m2"] = {
1285874,
},
["Récupérer un couvercle de marmite sin’dorei"] = {
1285875,
},
["Récupérer une pointe mande-serpent"] = {
1285876,
},
["[DNT] Race Start"] = {
1285880,
1285881,
1293777,
1293779,
1293795,
},
["Fin de la course"] = {
1285882,
},
["[DNT] Speed Zone"] = {
1285884,
},
["[DNT] Race Cancel"] = {
1285888,
},
["[DNT] Player On Race Course"] = {
1285889,
},
["Retour en piste !"] = {
1285890,
},
["Event Send Test (DNT)"] = {
1285891,
},
["[DNT] Ping Sprint Charge Bunny"] = {
1285893,
},
["Chouette déformée par les sha"] = {
1285897,
},
["[DNT] Speed Pickup Cosmetic"] = {
1285899,
},
["Larguer le poison"] = {
1285901,
},
["Mode cadrage de portrait"] = {
1285910,
},
["Fixation déroutante"] = {
1285911,
1286178,
1298229,
1309403,
1310745,
1311682,
1311976,
1312635,
1312854,
},
["Mode cadrage carré"] = {
1285913,
},
["[DNT] Course Boundary 01"] = {
1285916,
},
["12.0.1 Devourer - Q07 - Override Name (SMART) [DNT]"] = {
1285917,
},
["Téléportation à Quel’Danas"] = {
1285921,
},
["Lancer la campagne des chroniques des Titans"] = {
1285927,
1285928,
1285929,
1285930,
},
["Teleport to Dalaran [DNT]"] = {
1285931,
},
["Void - Transform Invisible, Uninteractable on Periodic Trigger (DNT)"] = {
1285932,
},
["Actualiser la phase"] = {
1285945,
1299477,
},
["[DNT] Poison Orb Channeling"] = {
1285952,
},
["Présence d’Ula’tek"] = {
1285961,
1285965,
},
["Explosion d’esquif"] = {
1285966,
1297371,
},
["Invocations spectrales"] = {
1285971,
1286136,
},
["Invocation de spectres"] = {
1285972,
1285973,
},
["Heurt fatal"] = {
1285974,
},
["Afflux caustique"] = {
1285979,
1285985,
},
["Projectiles de poison"] = {
1285980,
1285981,
1289232,
1289241,
1289242,
1289243,
1291587,
1291588,
1291668,
1295016,
1295021,
1295026,
1295027,
1295030,
},
["Tourment cacophonique"] = {
1285986,
1292022,
},
["[DNT] Cosmetic - Shoot Bow and Set on Fire"] = {
1285993,
},
["Éruption de pylône"] = {
1286009,
},
["Runes de Vantus exemplaires"] = {
1286013,
},
["Missives exemplaires"] = {
1286014,
},
["Mouture exemplaire"] = {
1286015,
},
["Encres exemplaires"] = {
1286016,
},
["Contrats exemplaires"] = {
1286017,
},
["Formules exemplaires"] = {
1286018,
},
["[DNT] Aura - Collision"] = {
1286019,
},
["[DNT] Summon - Collision"] = {
1286020,
},
["[DNT] Cancel All"] = {
1286035,
},
["[DNT] Dirty Dogs"] = {
1286053,
},
["Kill Credit (DNT) + Hog Aggro"] = {
1286054,
},
["Initial Set Up Complete (DNT)"] = {
1286057,
},
["Téléportation : Tol Dagor OU base des chroniques"] = {
1286061,
},
["Barrière cible – Son uniquement"] = {
1286064,
},
["[DNT]Visual Improvement Aura"] = {
1286068,
},
["[DNT] Teleport to Uldaman"] = {
1286069,
},
["Afficher le widget"] = {
1286088,
1286091,
},
["Afficher"] = {
1286089,
1286092,
},
["Aqir Spawn Action Cleanup (DNT)"] = {
1286093,
},
["[DNT] 12.1 Ulatek -  Campaign - Ch 1 - Cosmetic - Poison Beam Channel - Ulatek (RRN)"] = {
1286098,
},
["Kill Credit & Teleport (DNT)"] = {
1286103,
},
["Play movie [DNT]"] = {
1286104,
1286108,
1286122,
1286160,
1298000,
},
["Changement de proportions"] = {
1286105,
},
["[DNT] Old dont use"] = {
1286107,
},
["Téléportation : arène de la Cicatrice du Vide"] = {
1286119,
1289777,
},
["[DNT] Volitile Titan - Unstable Aura"] = {
1286129,
},
["[DNT] Fountain Type Visual Aura"] = {
1286130,
1286131,
1286132,
},
["Floraison putride"] = {
1286135,
1286533,
},
["Souvenirs d’Alleria"] = {
1286142,
1286143,
},
["[DNT] Runner Speed Boost + Cosmetic"] = {
1286147,
},
["[DNT] Runner Speed Boost Periodic"] = {
1286148,
},
["[DNT] Immune to Smash"] = {
1286149,
},
["[DNT] Frostbolt Target"] = {
1286159,
},
["Décomposition frénétique"] = {
1286161,
1286168,
},
["Generator - Aqir Larva - Mature into Drone"] = {
1286191,
},
["Generator - Aqir Egg - Summon Larva - Larva Aura"] = {
1286193,
1286235,
},
["Pétrification 2 !"] = {
1286198,
},
["Generator - Aqir Larva - Mature into Scarab"] = {
1286202,
},
["Expulsion involontaire"] = {
1286222,
},
["Entraves du Vide"] = {
1286239,
1286305,
1286306,
},
["Generator - Aqir Larva - Mature Action Set"] = {
1286245,
},
["[DNT] Add to Scenario Big One"] = {
1286249,
},
["[DNT] Shadow Barrier"] = {
1286250,
1312875,
1317725,
1320510,
},
["[DNT] Abandon Q1"] = {
1286265,
},
["[DNT] Root Ghost"] = {
1286267,
},
["[DNT]Died and summon a ghost"] = {
1286268,
},
["Déclencher de la détection de fantôme"] = {
1286269,
},
["[DNT] Cosmetic battle roar"] = {
1286270,
},
["Surprise de la boîte à butin dorée de Landro"] = {
1286271,
},
["Poursuite vindicative"] = {
1286272,
1286274,
1286325,
},
["Bénédiction vigoureuse"] = {
1286273,
},
["[DNT] Cam Shake"] = {
1286302,
},
["Cosmetic - On Fire - 3 seconds current target [DNT]"] = {
1286307,
},
["Crochet-sombre"] = {
1286308,
1286310,
1286324,
1286326,
1286330,
},
["[DNT] Medium Event Selector"] = {
1286313,
},
["Transport et délai de dissolution"] = {
1286314,
},
["Bâton d’entraves"] = {
1286315,
},
["Floraison putride virulente"] = {
1286316,
},
["Transport du bâton d’entraves"] = {
1286317,
},
["Entraves de contention"] = {
1286319,
1286730,
},
["[DNT Poison Breath"] = {
1286321,
},
["Scenario 01 Aura (DNT)"] = {
1286322,
},
["DNT - Shadowguard"] = {
1286328,
},
["DNT - Ethereal"] = {
1286329,
},
["Compte à rebours avant la sortie"] = {
1286331,
},
["Carry Staff of Shackles [DNT]"] = {
1286332,
},
["Crache-poison"] = {
1286333,
1286334,
1286339,
1286340,
},
["Bonus Event (DNT)"] = {
1286336,
},
["Play conversation  [DNT]"] = {
1286341,
},
["The Stormwind Extraction Scenario Launch [DNT]"] = {
1286348,
},
["Réaction sanguine"] = {
1286354,
1286355,
1291544,
1291547,
},
["Porter le bâton de venin"] = {
1286359,
},
["Bâton de venin"] = {
1286360,
},
["Transport de la canne de venin"] = {
1286364,
},
["[DNT]  Fire + Blood Active Aura"] = {
1286365,
},
["Réaction brûlante"] = {
1286368,
1286377,
},
["Vil dégoulinement"] = {
1286369,
1286775,
1294652,
},
["Scénario terminé"] = {
1286378,
},
["[DNT] Shadow Fountain Pool"] = {
1286384,
},
["Accéder aux archives"] = {
1286385,
1286387,
1292074,
},
["Médicalisation récente"] = {
1286395,
1286401,
},
["Plainte de terreur"] = {
1286399,
1308011,
},
["Cosmic Void Poof [DNT]"] = {
1286405,
},
["Étincelle du vide"] = {
1286408,
},
["Esquiver la foudre"] = {
1286423,
1286428,
},
["[DNT] Profaned Sarcophagus Aura"] = {
1286429,
1286432,
},
["[DNT] Lightning"] = {
1286430,
1286431,
1286433,
},
["Ricanement d’esprit"] = {
1286441,
1286449,
1286498,
1310751,
},
["[DNT] 12.0 - Housing - Endeavors - Kun Lai - Spline Switch - Horde (RPS)"] = {
1286445,
},
["[DNT] Storyteller Conversation"] = {
1286450,
},
["[DNT] 12.0 - Housing - Endeavors - Kun Lai - Spline Switch - Alliance (RPS)"] = {
1286459,
},
["Vil déluge"] = {
1286461,
1286464,
1290893,
},
["Bénédiction de la victoire obstinée"] = {
1286499,
},
["Entortillâme malveillant"] = {
1286503,
},
["[DNT] Cosmetic Area Necrotic"] = {
1286505,
},
["[DNT] Add to Ritual Event"] = {
1286524,
1286528,
},
["Récupérer un sac crochet-caustique raccommodé"] = {
1286526,
},
["Récupérer une bourse en peau d’écailles à crochets"] = {
1286527,
},
["Ensemble : grande tenue sombrécaille d’Azshara"] = {
1286531,
},
["Ensemble : grande tenue écaille-profonde d’Azshara"] = {
1286532,
},
["[DNT] Venom Empowered Cosmetic"] = {
1286538,
1286544,
},
["[DNT] Cosmetic Channel - WAChant"] = {
1286539,
},
["[DNT] 12.0.5 Prop Hunt - End of Game, after looting reward chest (object)"] = {
1286550,
},
["[DNT] Remove Guardian Pup Aura"] = {
1286551,
},
["[DNT] RP Ongoing"] = {
1286555,
1286556,
},
["[DNT] Kill Credit: Barricade"] = {
1286561,
},
["[DNT] Fake You Guardian"] = {
1286564,
},
["[DNT] Fake You Guardian Aura - Alliance"] = {
1286567,
},
["Suintement du Vide"] = {
1286571,
},
["Faille béante"] = {
1286572,
},
["Section d’âme"] = {
1286573,
1286617,
1286620,
1286628,
1286725,
1297885,
1307959,
1307967,
1308809,
1312630,
1312824,
1312825,
},
["[DNT] Serpent-Caller Cosmetic"] = {
1286579,
},
["Toast Complete (DNT)"] = {
1286581,
1288515,
},
["Paquet d’écus de brume d’aventure"] = {
1286592,
},
["Sacoche d’écus de brume de champion"] = {
1286602,
},
["Paquet d’écus de brume héroïques"] = {
1286604,
},
["Bourse d’écus de brume de vétéran"] = {
1286605,
1296002,
},
["Aigle ensorcelé corrompu par le Vide"] = {
1286606,
},
["Aiglon marqué par le Vide"] = {
1286610,
},
["Sacoche triomphale d’écus de brume de champion"] = {
1286611,
},
["Paquet festif d’écus de brume héroïques"] = {
1286612,
},
["Glorieux amas d’écus de brume mythiques"] = {
1286613,
},
["Sacoche vénérable d’écus de brume de vétéran"] = {
1286614,
},
["[DNT] March of Time"] = {
1286615,
1286616,
},
["Rage aqir"] = {
1286619,
},
["Caillot fragmenté"] = {
1286621,
1286622,
1286626,
1286627,
1286630,
1286631,
},
["[DNT]Highlight + Quest DoT"] = {
1286624,
},
["[DNT] Teleport to Dalaran"] = {
1286625,
},
["[DNT] Void Torch"] = {
1286633,
},
["Dourson"] = {
1286634,
1289605,
1289806,
},
["[DNT] Spawn VFX"] = {
1286649,
},
["[DNT] Is Spawngroup Alive - Periodic"] = {
1286650,
},
["[DNT] Is Spawngroup Alive - Ping"] = {
1286651,
},
["[DNT] Citizens of Dalaran!"] = {
1286652,
},
["Âme malfaisante"] = {
1286653,
},
["[DNT] Ping Brann"] = {
1286656,
1286657,
1290326,
1290328,
},
["Pouvoir emprunté de la conteuse"] = {
1286661,
1286663,
},
["Fin de possession"] = {
1286662,
1307883,
},
["Pièces illusoires"] = {
1286664,
},
["[DNT] Ping Memory Amani"] = {
1286666,
},
["Téléportation derrière la porte ouest"] = {
1286676,
},
["Téléportation vers la porte ouest"] = {
1286678,
},
["[DNT] Spirit Flame Dunk"] = {
1286679,
1289315,
},
["Vivification spirituelle"] = {
1286681,
1289369,
},
["Imprégnation fantomatique"] = {
1286682,
1289373,
},
["[DNT] Add to Major01"] = {
1286684,
},
["Récupérer un banc de poissons"] = {
1286691,
1286697,
1286698,
},
["Broken Amani Urn - Treasure Tracking"] = {
1286695,
},
["Bulle des abysses"] = {
1286704,
1289603,
},
["Invocation d’une bulle des abysses"] = {
1286705,
},
["On Boss Finale Scenario 01 (DNT)"] = {
1286707,
},
["Filet envenimé"] = {
1286720,
},
["A Tarnished Amani Glaive - Quest Tracking"] = {
1286732,
},
["Marque du sacrifice"] = {
1286734,
1291027,
1291030,
1291031,
},
["[DNT] Spirit Pyre Cosmetic"] = {
1286738,
},
["[DNT] Spirit Flame - Ping 01"] = {
1286739,
},
["[DNT] Spirit Flame - Ping 02"] = {
1286740,
},
["[DNT] Spirit Flame - Ping 03"] = {
1286741,
},
["[DNT] Spirit Flame - Bonfire Aura"] = {
1286742,
},
["[DNT] Summon Spirit Flame - Multi"] = {
1286750,
},
["[DNT] Summon Spirit Flame - Missile"] = {
1286751,
},
["Algalon"] = {
1286758,
1291177,
},
["[DNT] Summon Spirit Flame - Summon"] = {
1286759,
},
["[DNT] Spirit Flame - Summoned"] = {
1286761,
},
["Rituel imprégné d’arcanes"] = {
1286766,
},
["[DNT] Spirit Flame Summon - Ping"] = {
1286768,
},
["Supply Wagon Player Area Trigger [DNT]"] = {
1286771,
},
["[DNT] Summon Undead Buff - Multi"] = {
1286777,
},
["[DNT] Summon Undead Buff - Missile"] = {
1286779,
},
["[DNT] Summon Undead Buff - Summon"] = {
1286780,
},
["[DNT] Summon Vis"] = {
1286781,
},
["Escorte de chariot de fournitures"] = {
1286783,
},
["Ice Block {DNT}"] = {
1286787,
},
["Tissure frissonnante"] = {
1286790,
1286794,
1286795,
1286843,
},
["[DNT] Spirit Flame - Bonfire Complete Aura"] = {
1286798,
},
["Voie de la végétation florissante"] = {
1286801,
},
["Voie du combat impitoyable"] = {
1286804,
},
["Voie de l’aspiration digne"] = {
1286807,
},
["Voie de la contrebande rusée"] = {
1286809,
},
["Voie de l’évolution venimeuse"] = {
1286812,
},
["[DNT] Necromantic Blight Aura"] = {
1286821,
},
["Collecte de bulle des abysses"] = {
1286822,
},
["Embuscade en meute"] = {
1286825,
},
["Annulation de flotteur"] = {
1286826,
1293619,
},
["Voie du temple sacré"] = {
1286828,
},
["Ping de bulle de pêche - disparition"] = {
1286830,
},
["Voie du conquérant endormi"] = {
1286831,
},
["Vapeurs nécrotiques"] = {
1286834,
1286835,
},
["Jaktu's Cursed Blade - Quest Tracking"] = {
1286836,
},
["Inhumage"] = {
1286837,
1286840,
1297906,
1308330,
},
["[DNT] Fire Dunk"] = {
1286844,
1286845,
},
["Infestation algide"] = {
1286847,
1286853,
1286854,
1286861,
1286888,
1286891,
},
["[DNT] Fire Dissolve + transform invis stalker"] = {
1286848,
},
["Cadavres de serpents explosifs"] = {
1286849,
},
["Rage d’entravement"] = {
1286860,
1286881,
1286884,
1294924,
1307367,
1312633,
1318311,
},
["[DNT] Score - Fish Points V2"] = {
1286862,
},
["Contour d’équipe"] = {
1286865,
},
["Chariot de fournitures menacé"] = {
1286870,
},
["Éclatement de venin"] = {
1286873,
1308947,
},
["Impact venimeux"] = {
1286875,
1286876,
1286878,
},
["Rires de Jaktu – évènement"] = {
1286879,
},
["Cast Feign Death (Poison FX)"] = {
1286882,
},
["Bombe obscure"] = {
1286895,
1286901,
1286902,
1310881,
1310882,
1310883,
},
["Recherche d’œuf ornemental"] = {
1286903,
1287935,
1310510,
1320142,
1320143,
1320159,
1320161,
},
["Fureur déchaînée"] = {
1286905,
1295004,
},
["Voile du Crépuscule"] = {
1286912,
1290964,
1292572,
},
["Boss Finale Toast Complete (DNT)"] = {
1286920,
},
["Flammes de glace"] = {
1286921,
1286922,
1294562,
},
["Retraite hal’hadar"] = {
1286938,
},
["Transfer into Scenario (DNT)"] = {
1286939,
1298359,
},
["Transfer back to Overworld (DNT)"] = {
1286941,
},
["Grappin de pêche"] = {
1286943,
},
["Rage débridée"] = {
1286945,
1286946,
1301000,
1301007,
},
["Orage de neige"] = {
1286948,
},
["Bouée sporée"] = {
1286950,
},
["[DNT] Test Screen Effect"] = {
1286952,
},
["d 12.0.7 Showdowns - Naigtal - Nagle Pool - WQ Floating Shroom Jump"] = {
1286962,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Visual"] = {
1286965,
},
["[DNT] Angler Grapple"] = {
1286968,
1287277,
1287279,
1289749,
1289752,
1289753,
1294265,
1294266,
},
["Marque du seigneur des maléfices"] = {
1286971,
},
["Loa Trinket - Quest Tracking"] = {
1286976,
},
["School of Fish - Visual"] = {
1286981,
},
["Fournitures de réparation"] = {
1286983,
1287019,
1288212,
},
["Déferlement venimeux"] = {
1286987,
1286992,
1286997,
1287003,
1287177,
1305959,
1305960,
1305962,
1305963,
1306120,
1312156,
},
["Ligne de harpon – charge bondissante"] = {
1286995,
1293633,
},
["Kyste visqueux"] = {
1287008,
1287205,
1287460,
},
["[DNT] Remove Item - Loa Trinket"] = {
1287016,
},
["Marée de poison"] = {
1287023,
1287024,
1287034,
1288076,
1288078,
1288082,
1288083,
1288086,
1297613,
1297614,
1297615,
1297616,
1313101,
1313109,
},
["12.1 Ulatek - Faction Feature - Temple - Major Event 02 - Repair Supplies 03 - Heal % [DNT]"] = {
1287030,
},
["[DNT] Fish - Glow Aura"] = {
1287031,
},
["Placer le bâton de venin"] = {
1287040,
},
["Placement de bâton de venin"] = {
1287048,
},
["Adepte latent"] = {
1287060,
1287198,
1287264,
1288554,
1289180,
1289182,
1289183,
1289184,
1289985,
1292899,
1307936,
},
["Placer le bâton d’entraves"] = {
1287061,
},
["Placement du bâton d’entraves"] = {
1287062,
},
["Faire signe à Zul’jarra"] = {
1287064,
},
["Bâton de serpents"] = {
1287066,
},
["Porter le bâton d’entraves"] = {
1287067,
},
["Place Staff of Serpents [DNT]"] = {
1287068,
},
["Placement de bâton de serpents"] = {
1287069,
},
["Grâce de Loa"] = {
1287070,
1287081,
},
["Protection supplémentaire"] = {
1287079,
},
["Bourbier infect"] = {
1287082,
1287086,
1287113,
1287172,
1287173,
},
["Forgotten Mask - Quest Tracking"] = {
1287084,
},
["Rempart sylvestre"] = {
1287085,
1287101,
},
["Cracked Skull - Quest Tracking"] = {
1287092,
},
["Annuler la téléportation vers un lieu sûr"] = {
1287093,
},
["[DNT] Damaged Loa Trinket - Quest Tracking"] = {
1287097,
},
["Porter le bâton de serpents"] = {
1287098,
1287163,
},
["Barrière élémentaire"] = {
1287117,
},
["Vie remplie"] = {
1287119,
},
["[DNT] Shadow Fountain Pool area trigger"] = {
1287144,
},
["Réaction ombreuse"] = {
1287145,
1287146,
},
["Glace tourbillonnante"] = {
1287148,
1292798,
1294073,
1294074,
},
["[DNT] Banners of Might - Reduce Stack"] = {
1287154,
1288084,
},
["Piège à esprit"] = {
1287156,
},
["Arrachage de fils"] = {
1287159,
1288140,
},
["[DNT] Snake Shoulders"] = {
1287164,
},
["Fils arrachés"] = {
1287166,
1288139,
},
["[DNT] Speak to Dying Warrior"] = {
1287167,
},
["[DNT] Ping Amani at Battle Start"] = {
1287169,
},
["Cœur des Med’jai"] = {
1287170,
},
["[DNT] Speak to Vengeful Spirit"] = {
1287179,
1289526,
},
["[DNT] Frost Grub Spawn Aura"] = {
1287188,
},
["Métamorphose du serpent"] = {
1287189,
1312144,
1312145,
},
["Inspiration Banner - Area Trigger Visual [DNT]"] = {
1287192,
},
["[DNT] Signal Self"] = {
1287194,
},
["Jet de salive nocive"] = {
1287195,
1287223,
1287224,
},
["[DNT] Enrage"] = {
1287197,
1287212,
},
["Toxine chancreuse"] = {
1287200,
1287222,
1287226,
1287227,
1287230,
},
["[DNT] Speak to Scout"] = {
1287202,
},
["Totem de venin"] = {
1287207,
1287362,
},
["Marque de braise"] = {
1287209,
1289240,
1289252,
},
["[DNT] Venom Totem - Danger Zone"] = {
1287211,
},
["[DNT] Riding Yak - Summon 2"] = {
1287214,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Visual (Purple)"] = {
1287237,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump (Purple)"] = {
1287238,
},
["Anneaux spectraux"] = {
1287250,
1287260,
1287265,
1299010,
1299033,
1299059,
1299063,
1299069,
1300012,
1300530,
1300531,
1302692,
1308927,
1316710,
},
["[DNT]Boss 1 Jump Charge"] = {
1287251,
1287253,
},
["[DNT] Gorger Mining"] = {
1287259,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump (Horizontal)"] = {
1287261,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump Visual (Horizontal)"] = {
1287262,
},
["Sanctuaire des entraves"] = {
1287269,
},
["Lame crochet-venin"] = {
1287271,
},
["Mort instantanée d’autres personnes"] = {
1287274,
},
["Extraction grinçante"] = {
1287278,
1287551,
1287553,
1287578,
1287878,
1287899,
1288052,
1288151,
1288268,
1288493,
1288784,
1289421,
},
["[DNT] Mauler Digging"] = {
1287281,
},
["[DNT] Void Cosmic Precast Base State"] = {
1287283,
},
["Possession de Zul’jan"] = {
1287284,
1287290,
1287673,
},
["Force de Sargeras"] = {
1287291,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump - Lasso"] = {
1287292,
},
["Lame de vipère cinglante"] = {
1287295,
1287305,
},
["Célérité venimeuse"] = {
1287312,
1287314,
1287315,
1287316,
1287320,
},
["Déchirure d’essence"] = {
1287322,
1287426,
1287427,
1287434,
1287983,
1287987,
},
["Déflagration glaçante"] = {
1287324,
1287815,
},
["Siphonnage du venin"] = {
1287331,
1287355,
},
["Fissure givrante"] = {
1287337,
1287343,
1287347,
1287351,
1306285,
},
["Wyrm juvénile surchargé"] = {
1287339,
},
["Teleport Normal (DNT)"] = {
1287348,
1287349,
},
["Transport murloc"] = {
1287350,
},
["Teleport Far Away (DNT)"] = {
1287352,
},
["Mordragon touché par le Vide"] = {
1287357,
},
["Lynx corrompu par le Vide"] = {
1287359,
},
["[DNT] Player In Area"] = {
1287363,
},
["[DNT] React - Trigger"] = {
1287364,
},
["[DNT] React"] = {
1287365,
},
["Mordragon baigné de Vide"] = {
1287374,
},
["Fauconneau touché par le Vide"] = {
1287376,
},
["Jeune lynx touché par le Vide"] = {
1287380,
},
["[DNT] Flag Cooldown Quest"] = {
1287382,
},
["[DNT] Clear Cooldown Quest"] = {
1287383,
},
["[DNT] Adoption!"] = {
1287386,
},
["[DNT] Delayed Adoption"] = {
1287387,
},
["[DNT] Denied Adoption"] = {
1287388,
},
["[DNT] Diver - Boss Despawn"] = {
1287392,
1287393,
},
["[DNT] Cancel Guardian Pup"] = {
1287399,
},
["Recharge de respiration"] = {
1287404,
1287408,
},
["Jauge de respiration – augmentation de 30"] = {
1287405,
},
["[DNT] Breath Refill B"] = {
1287406,
},
["[DNT] Breath Refill C"] = {
1287407,
},
["Préchargement de l’entraînement"] = {
1287409,
1287410,
1287411,
1287412,
},
["Monstre de barrière B3"] = {
1287415,
1287432,
},
["Monstre de barrière B"] = {
1287416,
1287441,
},
["Explosion de machine enragée"] = {
1287422,
},
["Monstre de barrière C"] = {
1287423,
1287424,
},
["Orbes touchés par le Vide"] = {
1287425,
},
["Monstre de barrière B2"] = {
1287429,
1287442,
},
["Échangeur thermique"] = {
1287430,
1287440,
},
["Explosion principale de machine enragée"] = {
1287431,
},
["Vide déchiré"] = {
1287451,
1287452,
},
["Grappin lumineux"] = {
1287466,
},
["Supply Wagon Destination - Circle + Arrow [DNT]"] = {
1287473,
},
["[DNT] Summon Soulcoiler Soul - Missile"] = {
1287481,
},
["[DNT] Summon Soulcoiler Soul - Summon"] = {
1287482,
},
["Annihilation d’âmes"] = {
1287486,
},
["Ping Soulcoiler Soul [DNT]"] = {
1287487,
},
["Mini Kruul"] = {
1287493,
},
["[DNT] Cancel Client Scene Aura"] = {
1287494,
},
["Ruée aérienne"] = {
1287500,
},
["[DNT] Destroying"] = {
1287501,
},
["Piétinement d’œuf"] = {
1287505,
},
["Création de diversion"] = {
1287507,
},
["send event (DNT)"] = {
1287510,
1287712,
},
["Spawn Feather [DNT]"] = {
1287532,
},
["Avancée d’outre-tombe"] = {
1287533,
1287558,
1288792,
},
["Furiostrasza"] = {
1287534,
},
["Parasite venimeux"] = {
1287537,
},
["[DNT] Create Orange Swamp Leech"] = {
1287538,
},
["Ensemble : costume de sire orné"] = {
1287542,
},
["Ornemental – Explosion de Vide (soi-même)"] = {
1287554,
},
["Rune de persistance"] = {
1287555,
1287663,
1287665,
},
["Destroy Repair Supplies Items [DNT]"] = {
1287556,
},
["Vague de boue"] = {
1287559,
},
["Sombres invocations"] = {
1287562,
1287564,
},
["Appel à l’éclosion"] = {
1287563,
1287567,
1287577,
},
["Image rémanente des arcanes"] = {
1287566,
1287658,
1287694,
},
["Frappes fulminantes"] = {
1287568,
1287575,
1287576,
},
["Limon"] = {
1287569,
1287581,
},
["Interruption de possession"] = {
1287572,
1287580,
},
["Bâton noueux des marais"] = {
1287583,
},
["[DNT] Abandon Q3"] = {
1287589,
},
["[DNT] Abandon Q2"] = {
1287590,
},
["Rebond élastique"] = {
1287591,
},
["Jeune tortillant caustique"] = {
1287592,
},
["Ondulant bilieux"] = {
1287593,
},
["Kapara noctepelage"] = {
1287594,
},
["Morserpent luisant"] = {
1287598,
},
["Grenouille croassante imperturbable"] = {
1287599,
},
["Rejeton maudit"] = {
1287600,
},
["Faisceau de boue"] = {
1287602,
1288361,
},
["Jeune mordeur d’automne"] = {
1287603,
},
["[DNT] Create Red Snap Lizard"] = {
1287604,
},
["[DNT] Create Green Python"] = {
1287605,
},
["[DNT] Create Blue Swamp Toad"] = {
1287606,
},
["[DNT] Create Dark Ferret"] = {
1287607,
},
["[DNT] Create Dark Capybara"] = {
1287608,
},
["[DNT] Create Yellow Python"] = {
1287609,
},
["[DNT] Create Caustic Writhling"] = {
1287610,
},
["Lance rituelle perdue"] = {
1287611,
1287631,
1287703,
1288949,
},
["Télékinésie sur la pierre"] = {
1287614,
1287615,
1287616,
1287633,
1287636,
1287640,
1288326,
1288330,
1288331,
1288349,
},
["Lance vénéneuse"] = {
1287628,
},
["[DNT] Time of Day - Midnight"] = {
1287630,
},
["Propagation corrosive"] = {
1287641,
1287642,
1287644,
1287645,
1287660,
1287661,
},
["[DNT] Collar"] = {
1287646,
},
["Chute de spores"] = {
1287652,
1287654,
},
["Mangeur de serpents"] = {
1287653,
1287677,
1287680,
1287681,
},
["Colosse déchaîné"] = {
1287655,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump - Lasso Missle/Beam"] = {
1287657,
},
["Marque de traqueur des profondeurs"] = {
1287659,
},
["Trop en colère pour mourir"] = {
1287666,
},
["[DNT] Jan'alai"] = {
1287668,
},
["Souffle mortifère"] = {
1287670,
1287671,
},
["[DNT] Talking Head: Scenario C4 S3"] = {
1287674,
},
["Soif de Loa"] = {
1287675,
1287676,
1287678,
1287682,
},
["Cosmetic - Necro Teleport In"] = {
1287691,
},
["Mordragon traqueur des profondeurs"] = {
1287693,
},
["Nom aléatoire"] = {
1287697,
1287698,
1287707,
1287757,
1287948,
},
["[DNT] Spellvis for Gal'fon's Bow"] = {
1287701,
},
["Afflux disjoint"] = {
1287702,
},
["[DNT]Paladins Door"] = {
1287710,
},
["Souffle purificatoire"] = {
1287711,
1287715,
1287716,
1287724,
},
["[DNT]Paladins Door Visual"] = {
1287714,
},
["Occultation de l’esprit"] = {
1287722,
1300665,
},
["Aspect du serpent"] = {
1287723,
1287732,
},
["Mandat du Vide"] = {
1287725,
},
["Spécialiste de la vente du quartier"] = {
1287726,
1287729,
1287783,
1288307,
},
["Technique 1"] = {
1287736,
},
["Tombe terrestre"] = {
1287737,
1287741,
1287743,
1287745,
1287746,
1287769,
},
["[DNT] Outside"] = {
1287739,
1287740,
1291509,
},
["12.1 Ula'tek - LS5 - Q03b - Let'aka Fire Visual - Right Hand"] = {
1287749,
},
["[DNT] Summon Skeleton"] = {
1287751,
1287762,
1287776,
1287785,
},
["12.1 Ula'tek - LS5 - Q03b - Let'aka Fire Visual - Left Hand"] = {
1287753,
},
["Fan de divertissements"] = {
1287755,
},
["Déchirement diffus"] = {
1287761,
1287763,
1287764,
1287766,
},
["Jouet rustique"] = {
1287767,
},
["12.1 Ula'tek - LS5 - Q03b - Let'aka Honor Credit"] = {
1287775,
},
["[DNT] Memories of Alleria"] = {
1287778,
1287779,
},
["[DNT] Talking Head: Scenario C1 S5"] = {
1287782,
},
["Insensibilité à l’aura de germination de Tindral"] = {
1287784,
},
["Planche de surf des hauts-fonds de Crocs-Salés"] = {
1287788,
},
["Squelette égaré"] = {
1287789,
},
["Entaille de lame-venin"] = {
1287794,
1287861,
},
["<DNT> Slow Fall"] = {
1287795,
},
["<DNT> Remove Clone"] = {
1287800,
},
["<DNT> Cancel Invis"] = {
1287804,
},
["Désentortillement"] = {
1287805,
1287806,
1287807,
1287811,
},
["[DND] Invis Clone"] = {
1287816,
},
["Chair glacée"] = {
1287819,
},
["Marque rituelle"] = {
1287820,
},
["Le Brillétoile"] = {
1287843,
},
["Random Circumference Point Spine"] = {
1287844,
},
["Random Circumference Point Dark Bone"] = {
1287846,
},
["Random Circumference Point HD Bone"] = {
1287848,
},
["Jeune faucon-dragon secouru"] = {
1287849,
},
["Random Circumference Point Necro Skull"] = {
1287850,
},
["Random Circumference Point Skeletal Arm"] = {
1287851,
},
["Random Circumference Point HD Skull"] = {
1287852,
},
["Technique 2"] = {
1287853,
},
["Alevin brise-esprit imprégné du Vide"] = {
1287856,
},
["Attraction intergalactique"] = {
1287857,
1287858,
1287860,
1287862,
1287871,
1287887,
},
["Copieuse part de tourte à la viande et pain croustillant"] = {
1287864,
},
["Appel de serpents"] = {
1287866,
1287868,
1287869,
},
["Turbo-miel"] = {
1287870,
},
["Venin addictif"] = {
1287874,
},
["12.0.7 Showdowns - Naigtal - Skiff Ride"] = {
1287875,
1302200,
},
["Composition florale à base de plantes grasses"] = {
1287877,
},
["Technique 3"] = {
1287880,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault"] = {
1287881,
},
["[DNT] Option - Angry"] = {
1287888,
},
["12.0.7 Showdowns - Naigtal - Skiff - Rider OLD"] = {
1287889,
},
["Résidu transpositionnel"] = {
1287890,
1287891,
},
["Nova transpositionnelle"] = {
1287892,
1287894,
1287933,
},
["12.0.7 Showdowns - Naigtal - Skiff - Rider - Ability 01"] = {
1287895,
},
["Technique 4"] = {
1287898,
},
["Mojo’ito"] = {
1287902,
},
["12.0.7 Showdowns - Naigtal - Skiff - Start Route"] = {
1287903,
},
["Technique 5"] = {
1287904,
},
["[DNT] Option - Overworked"] = {
1287906,
},
["[DNT] Option - Sad"] = {
1287907,
},
["Tapis en peau de loup"] = {
1287909,
},
["Fusillade cosmique"] = {
1287911,
1287912,
1287913,
},
["Invocation d’une visite amani"] = {
1287914,
},
["Cosmetic - Titan Waygate Teleport [DNT]"] = {
1287916,
},
["Vaincre le Vide"] = {
1287917,
1287919,
},
["Dons de l’Au-delà"] = {
1287922,
1288222,
1288223,
1288225,
},
["Psychokinésie"] = {
1287923,
},
["Psychokinèse"] = {
1287925,
},
["Cosmetic - Ofi Staff"] = {
1287928,
},
["Secousses en cascade"] = {
1287929,
1287930,
1287931,
1287932,
1288031,
1288032,
1288033,
1288034,
},
["Coquille néfaste"] = {
1287934,
1295360,
1297213,
1301504,
1305037,
},
["Tempête de carapaces"] = {
1287936,
1290357,
},
["Fan de bois"] = {
1287958,
},
["Curiosité incarnée"] = {
1287959,
},
["Naturaliste"] = {
1287960,
},
["Botaniste enthousiaste"] = {
1287965,
},
["Gosier sec"] = {
1287967,
},
["Sur les rotules"] = {
1287968,
},
["Aficionado du mobilier"] = {
1287971,
},
["Raplapla"] = {
1287972,
},
["Bannissement du Crépuscule"] = {
1287974,
},
["Marque de Gral"] = {
1287977,
1288012,
1290337,
},
["Portail du caveau"] = {
1287979,
1287981,
1287982,
1287984,
},
["Rassurance"] = {
1287985,
},
["[DNT] Survival Progress"] = {
1288009,
},
["Survie dans l’espace du Néant"] = {
1288010,
},
["Sculpture de cire"] = {
1288011,
1289472,
},
["Drain nécrotique"] = {
1288013,
},
["[DNT] Ping Wax Sculptor: Lyssabel Dawnpetal [cost: 1]"] = {
1288018,
},
["[DNT] Sculptor Working Channel"] = {
1288028,
},
["[DNT] Summon Banner"] = {
1288036,
1288051,
},
["Transition 1 Trigger"] = {
1288038,
},
["Transition 2 Trigger"] = {
1288040,
},
["Transition 3 Trigger"] = {
1288041,
},
["Transition 1"] = {
1288042,
},
["[DNT] Ice Block - Mount"] = {
1288043,
1288109,
1288113,
1288114,
1288137,
},
["Transition 2"] = {
1288044,
},
["Transition 3"] = {
1288045,
},
["Jumeaux"] = {
1288046,
1288401,
1288425,
1292593,
1294225,
1295102,
1295128,
1295129,
1308193,
1308513,
},
["Centrer la charge"] = {
1288048,
},
["Generic Targeting (DNT)"] = {
1288053,
1288067,
},
["Generic - Scale NPC by 20% (0.3 second)"] = {
1288059,
},
["[DNT] Dak'zor gets kidnapped Play Scene"] = {
1288066,
},
["Décryptement d’esprit"] = {
1288068,
},
["[DNT] Change Name - Wax Sculpture"] = {
1288070,
},
["[DNT] Wax Blank"] = {
1288073,
},
["[DNT] Banners of Might - Dissipate"] = {
1288085,
},
["Bottes enchantées par la lave"] = {
1288095,
},
["The Boots are Lava (DNT)"] = {
1288096,
},
["Jeu de la taupe – Apparition"] = {
1288098,
},
["Scarab Missile Launch (DNT)"] = {
1288100,
1288107,
},
["Sermon d’Ula’tek"] = {
1288103,
1288124,
1298868,
1298873,
1298877,
1306239,
1309222,
1309229,
1309261,
1309267,
1309366,
1309374,
1309375,
},
["Ouverture de portail du Vide"] = {
1288108,
},
["What a Mole Summon (DNT)"] = {
1288110,
1288111,
1288112,
1288116,
},
["Lecture des ossements"] = {
1288122,
1288187,
},
["Écho d’Ula’tek"] = {
1288125,
1298876,
},
["Courroux d’Ula’tek"] = {
1288126,
1313418,
},
["Barricade Scaling Spawning 01 - Periodic Trigger [DNT]"] = {
1288129,
},
["Barricade Scaling Spawning 02 - Check For Players and Enemies [DNT]"] = {
1288130,
},
["Barricade Scaling Spawning 03a - Send Event to Spawn T1 [DNT]"] = {
1288134,
},
["Barricade Scaling Spawning 03b - Send Event to Spawn T3 [DNT]"] = {
1288135,
},
["Da-Nel's Arrival [DNT]"] = {
1288150,
},
["Bouclier de cornes"] = {
1288178,
1288180,
},
["Cancel Aqir Special Abilities (DNT)"] = {
1288186,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun"] = {
1288188,
},
["Charge de sauvagerie"] = {
1288190,
},
["Forme d’amitié de Philippa"] = {
1288207,
1290351,
},
["Ouvrir la voie"] = {
1288211,
1290758,
1290771,
1290986,
1290987,
1290988,
1293385,
1293386,
1293387,
1293388,
},
["[DNT] Diver - Fresh Start"] = {
1288215,
1288216,
1288220,
},
["Frein pneumatique"] = {
1288217,
},
["Art des verrues de Woldo"] = {
1288218,
},
["Cadeaux de l’Au-delà"] = {
1288221,
1288226,
1288227,
1288230,
},
["Pause aérienne"] = {
1288224,
},
["Miasme instable"] = {
1288232,
1288260,
1288282,
},
["[DNT] Despawn Periodic"] = {
1288238,
},
["[DNT] Cursed Curios - Simulate NHS Choices"] = {
1288239,
},
["En espace connu"] = {
1288240,
},
["Faim de Lardeur"] = {
1288241,
1290342,
},
["[DNT] NHS Controller Start"] = {
1288256,
},
["Ceinture d’astéroïdes"] = {
1288257,
},
["Définir les points de vie à 25-45"] = {
1288258,
},
["Orbe de mutilation de Mogor"] = {
1288262,
1288301,
1290344,
},
["[DNT] Test Pit of Saron"] = {
1288267,
},
["[DNT] Transform 7TR_Tauren_Pot01"] = {
1288270,
},
["[DNT] Transform 11EA_Earthen_Cooking_Country_HoneyPot03"] = {
1288271,
},
["[DNT] Transform 11GO_Goblin_Decor_TikiCup01"] = {
1288273,
},
["[DNT] Transform 10DG_Dragon_Cup01"] = {
1288275,
},
["[DNT] Transform 12PH_Folk_Mirror_Wall01"] = {
1288277,
},
["[DNT] Transform 12PH_Opulent_Mirror_Wall01"] = {
1288279,
},
["[DNT] Transform 12BE_BloodElf_Lighting_LanternFloating02"] = {
1288280,
},
["[DNT] Transform 12PM_Primitive_Decor_KnickKnack03"] = {
1288281,
},
["[DNT] Transform 12PM_Primitive_Decor_KnickKnack04"] = {
1288283,
},
["[DNT] Transform 12PM_Primitive_Decor_KnickKnack07"] = {
1288284,
},
["[DNT] Transform 12PM_Primitive_Decor_KnickKnack08"] = {
1288285,
},
["[DNT] Transform 12PH_Opulent_TableLight02"] = {
1288286,
},
["[DNT] Transform 12TR_Amani_Ritual_FuneraryUrn04"] = {
1288287,
},
["[DNT] Transform 12PM_Primitive_Storage_Urn02"] = {
1288288,
},
["[DNT] Transform 12PM_Primitive_Defense_Axe01"] = {
1288289,
},
["Obscurité tenace"] = {
1288297,
1303097,
},
["[DNT] Snow Pile"] = {
1288299,
},
["[DNT] Snow Slow"] = {
1288303,
},
["Void Old God Shader - Visual - KM"] = {
1288308,
},
["[DNT] Goal"] = {
1288309,
1288311,
},
["Jouet en bois"] = {
1288310,
},
["Bol de salade croustillante à l’agneau"] = {
1288312,
},
["conversation {DNT}"] = {
1288313,
1289742,
1289959,
1290190,
1290495,
},
["Composition florale"] = {
1288315,
},
["Latch (DNT)"] = {
1288316,
},
["Cidre kaféiné"] = {
1288317,
},
["Assise charmante"] = {
1288318,
},
["Falling (DNT)"] = {
1288319,
1290559,
},
["Charge Area Trigger (DNT)"] = {
1288321,
1290441,
},
["Murlocalypse de Tempête-de-Mana"] = {
1288323,
1288324,
1288337,
1290349,
},
["Biting Larvae Stomp [DNT]"] = {
1288329,
},
["Doublure en peau de reptile"] = {
1288335,
1296550,
1296561,
},
["Cancel Latch (DNT)"] = {
1288338,
},
["Scenario Controller Skyriding (DNT)"] = {
1288351,
},
["Ghostly Object [DNT]"] = {
1288360,
1311569,
},
["[DNT] Ping boss"] = {
1288362,
},
["Marée fantomatique"] = {
1288373,
},
["Invocations fantomatiques"] = {
1288374,
},
["Invocations sinistres"] = {
1288375,
},
["Interférences fantomatiques"] = {
1288376,
1288377,
},
["Capybara frétillant"] = {
1288378,
},
["Cabiai"] = {
1288380,
},
["Jeune lynx curieux"] = {
1288381,
},
["Vine Pull Complete [DNT]"] = {
1288382,
},
["Vine Pulling Sound [DNT]"] = {
1288384,
},
["Twisted Vine [DNT]"] = {
1288385,
},
["[DNT] Contribute Water"] = {
1288398,
},
["[DNT] Achievement Credit"] = {
1288399,
},
["Carry 12TR_AMANI_STORAGE_CRATE01 [DNT]"] = {
1288402,
},
["Ensemble : tisse-pétales solaire"] = {
1288433,
},
["Final Leg Scaling Spawning 01 - Periodic Trigger [DNT]"] = {
1288436,
},
["Final Leg Scaling Spawning 02 - Check For Players and Enemies [DNT]"] = {
1288437,
},
["Ensemble : tisse-pétales écarlate"] = {
1288438,
},
["Final Leg Scaling Spawning 03a - Send Event to Spawn T1 [DNT]"] = {
1288439,
},
["Final Leg Scaling Spawning 03b - Send Event to Spawn T3 [DNT]"] = {
1288440,
},
["Ensemble : tisse-pétales rosi"] = {
1288441,
},
["[DNT] Medium Event - PushLoot"] = {
1288442,
},
["Ensemble : tisse-pétales azur"] = {
1288444,
},
["Charge de vent"] = {
1288452,
},
["[DNT] Thrall Vehicle"] = {
1288453,
1288642,
1290659,
1290668,
1322093,
},
["Lancer d’équipement"] = {
1288458,
1288459,
},
["[DNT] Small Repeatables Selector"] = {
1288460,
},
["Scared Recruit (DNT)"] = {
1288461,
},
["[DNT] Wax Sculpture Player Choice"] = {
1288463,
},
["Génuflexion"] = {
1288473,
},
["Assistance prévue par contrat de Niby"] = {
1288477,
},
["[DNT] Medium Event Scheduler - Upper"] = {
1288481,
},
["[DNT] Cosmetic Void Drain"] = {
1288482,
},
["Throw Equipment (DNT)"] = {
1288483,
1290612,
},
["Diablotimplosion diablement améliorée"] = {
1288487,
1288488,
1288491,
1288495,
1288497,
1288498,
},
["[DNT] Kaldorei Spirit Heal %"] = {
1288489,
},
["[DNT] Ping Wax Sculptor: Tocho Cloudhide [cost: 1]"] = {
1288501,
},
["[DNT] Ping Wax Sculptor: TLA [cost: 1]"] = {
1288502,
},
["[DNT] Ping Wax Sculptor: Dire Kobold [cost: 1]"] = {
1288503,
},
["[DNT] Ping Wax Sculptor: Ancient Kobold [cost: 1]"] = {
1288504,
},
["[DNT] Ping Wax Sculptor: Waxtail Mole [cost: 1]"] = {
1288505,
},
["[DNT] Ping Wax Sculptor: Pet Candle [cost: 1]"] = {
1288506,
},
["[DNT] Ping Wax Sculptor: Fog Beast [cost: 1]"] = {
1288507,
},
["[DNT] Ping Wax Sculptor: Deepflayer [cost: 1]"] = {
1288509,
},
["[DNT] Ping Wax Sculptor: Thrall [cost: 5]"] = {
1288511,
},
["[DNT] Ping Wax Sculptor: Jaina [cost: 5]"] = {
1288512,
},
["[DNT] Ping Wax Sculptor: Sylvanas [cost: 5]"] = {
1288513,
},
["[DNT] Ping Wax Sculptor: Anduin [cost: 5]"] = {
1288514,
},
["[DNT] Cast spells"] = {
1288516,
1289567,
1289571,
1289578,
},
["Invocation de pierre de feu"] = {
1288517,
1288520,
},
["Demoralized Aura (DNT)"] = {
1288519,
},
["(DNT) Ritual Sites"] = {
1288523,
},
["[DNT] stun"] = {
1288526,
},
["Ruse de moine tortollan"] = {
1288528,
1288580,
},
["[DNT] Delay Cast Stun"] = {
1288531,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun - Fire"] = {
1288532,
},
["Gal'fon's Interact [DNT]"] = {
1288534,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun - Fire Impact"] = {
1288535,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun - Fire - Scatter"] = {
1288540,
},
["Gâteaux de secours"] = {
1288541,
1288544,
1288570,
},
["Objets trouvés"] = {
1288543,
1288576,
1288579,
},
["[DNT] Void Assaults - Send Step 00 Credit"] = {
1288552,
},
["Coquille vide"] = {
1288555,
},
["12.1.5  TLS/RTC Start [DNT]"] = {
1288557,
},
["[DNT] Medium Event - Upper Area"] = {
1288562,
},
["[DNT] Medium Event - Lower Area"] = {
1288563,
},
["[DNT] Cursed Curios - Scenario Entry - Legion"] = {
1288566,
},
["[DNT] Fishing Icon Bubble"] = {
1288594,
},
["Ping Leaves [DNT]"] = {
1288598,
1288601,
},
["Monte facile"] = {
1288599,
1299969,
1299971,
},
["[DND] Pet Interact Check"] = {
1288600,
},
["[DNT] Rotleaf Pile"] = {
1288602,
},
["[DNT] Score - Update Current Points"] = {
1288621,
},
["Barricade Explosion 01 - Cover [DNT]"] = {
1288622,
},
["Barricade Explosion 02 - Missile [DNT]"] = {
1288623,
},
["Invocation de gelée venimeuse"] = {
1288638,
},
["[DNT] Came from Razorwind"] = {
1288640,
},
["[DNT] Came from FP"] = {
1288641,
},
["[DNT] Hidden in Well"] = {
1288656,
},
["[DNT] Ping Flametender"] = {
1288678,
},
["Client Scene Linger (DNT)"] = {
1288681,
1292517,
},
["[DNT] Enemy Type Checker"] = {
1288685,
},
["File d’attente du rempart primordial"] = {
1288699,
},
["File d’attente des cavernes de l’Imprégnation"] = {
1288706,
},
["File d’attente de la fureur de l’orage"] = {
1288707,
},
["[DNT] Aura Removals"] = {
1288708,
},
["File d’attente des rebuts"] = {
1288710,
},
["File d’attente de la fureur des Géants"] = {
1288714,
},
["File d’attente de l’ombre de Neltharion"] = {
1288715,
},
["File d’attente du bord du Vide"] = {
1288716,
},
["File d’attente du sillage de l’Incarnation"] = {
1288717,
},
["File d’attente de la trame viride"] = {
1288718,
},
["Annihilation spirituelle"] = {
1288719,
},
["File d’attente du destin d’Amirdrassil"] = {
1288720,
},
["Corruption contenue"] = {
1288722,
1294253,
1294440,
1295156,
1299281,
1299282,
1299283,
1301813,
1301814,
},
["Artéfact volé"] = {
1288723,
},
["[DNT] Ping Tank for Despawn"] = {
1288724,
},
["Récupérer un obélisque sombre"] = {
1288725,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Opulent_Window_Interior02.M2"] = {
1288726,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Opulent_Chandelier02.M2"] = {
1288727,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_BloodElf_Decor_Chair_Porchswing01.M2"] = {
1288728,
},
["Récupérer une balancelle de jardin sin’dorei"] = {
1288729,
},
["Récupérer un collier de jade-venin"] = {
1288742,
},
["Récupérer un talisman d’Ula’tek à plumes"] = {
1288743,
},
["Ténèbres tourbillonnantes"] = {
1288744,
1288746,
1288748,
},
["Collecter un reliquaire serpentin ouvert"] = {
1288745,
},
["Convo (DNT)"] = {
1288749,
1288756,
},
["File d’attente de l’Incursion en fusion"] = {
1288750,
},
["[DNT] Reservation"] = {
1288754,
},
["Appât à vaileron"] = {
1288763,
},
["Appât à plectaileron"] = {
1288766,
},
["Chair de frôle-bourbe"] = {
1288768,
},
["Inspiration Banner 01 - Trigger Spell on Missile Impact [DNT]"] = {
1288770,
},
["Lunettes pressurisées"] = {
1288771,
},
["Étinceline"] = {
1288774,
},
["Aura de la liche"] = {
1288779,
},
["Imprégnation de venin"] = {
1288781,
1288782,
1288783,
1288785,
1288786,
1289295,
1289303,
1290035,
1296184,
1296210,
1302935,
1304499,
1305686,
1305687,
1305688,
1305689,
1307817,
1315065,
1315187,
},
["Piège à essence"] = {
1288787,
1288788,
1288789,
1288790,
1288791,
1295913,
1295914,
1295921,
1295974,
1295975,
1295978,
1305614,
1305664,
1305665,
1305666,
1315062,
1315170,
},
["Idole vent-de-vipère"] = {
1288794,
1288795,
1288796,
1288797,
1288798,
1308277,
1313649,
1314513,
1314541,
1314550,
1314564,
1314565,
1314566,
1314567,
1314568,
1314569,
1314570,
1314572,
1314573,
},
["Totem de Loa poussiéreux"] = {
1288801,
1288802,
1288803,
1288804,
1288805,
1314952,
1314955,
1314971,
1314972,
1314973,
1314974,
1314978,
},
["Inspection du fragment de puissance"] = {
1288808,
},
["Caveaux"] = {
1288825,
},
["Corrosion de l’esprit"] = {
1288829,
1288830,
1292723,
1292724,
1292725,
1292726,
1292727,
1292728,
1292729,
1292730,
1292731,
1292732,
1292733,
1292734,
1292735,
1292736,
1303258,
1303500,
1305036,
1314214,
},
["Récupérer un obélisque du Crépuscule"] = {
1288843,
},
["Protection épuisée"] = {
1288859,
1288861,
},
["[DNT] Use Shield"] = {
1288863,
},
["Réplique de l’Exodar"] = {
1288866,
},
["Accomplir"] = {
1288868,
},
["Floraison mycélienne"] = {
1288875,
},
["[DNT] Scenario: Cursed Keepsake"] = {
1288876,
},
["Grenade d’angoisse"] = {
1288878,
1288881,
},
["Morsure du serpent"] = {
1288879,
1293046,
1293146,
1295838,
1295840,
1295844,
1295876,
1295905,
1305872,
1306847,
1312876,
},
["Combinaison d’esquilles du Vide galactiques"] = {
1288884,
},
["(DNT) Void Assaults - Hostile Activity"] = {
1288886,
},
["Matrice du Vide galactique"] = {
1288889,
1288902,
1296214,
},
["Débloquer le défi : vrilles"] = {
1288893,
},
["Débloquer le défi : corps contaminés"] = {
1288895,
},
["Débloquer le défi : manifestations"] = {
1288900,
},
["[DNT] Summon Soulcoiler Elite - Summon"] = {
1288909,
},
["[DNT] Summon Soulcoiler Elite - Missile"] = {
1288911,
},
["Débloquer le défi : renforcement"] = {
1288912,
},
["Toile suspendue"] = {
1288913,
1288946,
},
["Ping Sarcophagus Bunny [DNT]"] = {
1288915,
},
["Débloquer le défi : alarme magique"] = {
1288916,
},
["Débloquer le défi : patrouilles"] = {
1288917,
},
["Débloquer le défi : faveurs malveillantes"] = {
1288918,
},
["Débloquer le défi : braises"] = {
1288920,
},
["Toile d’angle"] = {
1288922,
1288938,
},
["[DNT] Medium Event Scheduler - Lower"] = {
1288925,
},
["Cuisson de poisson"] = {
1288927,
},
["Giclée de lave"] = {
1288929,
1288930,
},
["Snakeoid Brute Eating Animation [DNT]"] = {
1288940,
},
["Seigneur des diablotins"] = {
1288945,
},
["Ravageur gangrené"] = {
1288950,
},
["Pillar Emerge Effect [DNT]"] = {
1288958,
1289048,
1289054,
},
["Supprimer la barrière"] = {
1288959,
},
["Déclencheur de la zone de la grille d’ombre"] = {
1288960,
},
["Récupérer une couvée d’Ula’tek"] = {
1288966,
},
["Recently Demon Has Been Summoned [DNT]"] = {
1288970,
},
["[DNT] Venom  Creation - Shadow - Multi Summon- ENHANCED"] = {
1288997,
},
["Assemblage de clé"] = {
1289036,
},
["Araignée épuisée"] = {
1289038,
},
["Rituel de l’âme"] = {
1289045,
1289051,
1289056,
1289068,
},
["[DNT] Venom  Creation - Blood - ENHANCED"] = {
1289047,
},
["[DNT] 12.0.7 Showdowns - Naigtal - Event - Floating Shrooms - Treasure - Got Loot"] = {
1289050,
},
["Empaquetage"] = {
1289052,
},
["[DNT] Summon Thaze'ala - Annihilation Time"] = {
1289066,
},
["Visuel de disparition du pilier"] = {
1289070,
1289071,
},
["GÉNÉRAL Fontaine améliorée active"] = {
1289072,
},
["12.1 Ula'tek - LS5 - Q03a - Thaze'ala Attack 1"] = {
1289073,
},
["Fire Grate Area Trigger"] = {
1289074,
},
["12.1 Ula'tek - LS5 - Q03a - Kill Credit to Demon Creator: Soul Annihilated"] = {
1289075,
},
["[DNT] Venom Creation - Fire - ENHANCED"] = {
1289076,
},
["[DNT] Major Attack Completed Aura"] = {
1289083,
},
["Faveur malveillante"] = {
1289089,
1289102,
1289103,
1289105,
1289106,
1289107,
1291648,
1291737,
1291738,
1291739,
1291741,
1291742,
1291743,
1291744,
1291745,
1291746,
1291747,
1291750,
1291751,
1291752,
1291753,
1291754,
1291755,
1291756,
},
["Rituel de l’hydre"] = {
1289093,
1289251,
},
["Defense (DNT)"] = {
1289094,
1289095,
1289096,
1289097,
},
["Voile de venin"] = {
1289098,
},
["Ensemble : justice intègre"] = {
1289099,
},
["Ensemble : hors-la-loi guette-sang"] = {
1289100,
},
["Ensemble : hors-la-loi de la Garde crépusculaire"] = {
1289101,
},
["Ensemble : justice des terres Ingrates"] = {
1289104,
},
["Ensemble : hors-la-loi de minuit"] = {
1289108,
},
["Crachat de tonnerre"] = {
1289109,
1289587,
1289588,
1289602,
1291734,
1291735,
1298329,
},
["[DO NOT USE]Thunder Breathing"] = {
1289110,
},
["[NON UTILISÉ]Tonnerre chute-ciel"] = {
1289111,
},
["Récupérer un œuf d’Ula’tek"] = {
1289113,
},
["Récupérer une couvée d’Ula’tek détruite"] = {
1289118,
},
["Void Old God Dissolve - Visual - KM"] = {
1289120,
},
["Étude des particules sombres"] = {
1289146,
1289150,
},
["Don d’Ula’tek"] = {
1289148,
1291581,
1299890,
1303477,
},
["Anim Replace - Stand -> Ready2HL"] = {
1289151,
},
["Ajouter l’affixe Soutien de Lindormi à la clé mythique"] = {
1289155,
},
["[DNT] Add to Vaults"] = {
1289156,
},
["[DNT] Health Aura - Deduct -1"] = {
1289158,
},
["Révélation de portail"] = {
1289160,
},
["[DNT]Charge"] = {
1289163,
1289167,
1289209,
1290244,
1290245,
},
["Croissance de racines"] = {
1289166,
1289170,
},
["Néantisation de don"] = {
1289168,
},
["Bijou 4 activé"] = {
1289172,
1295028,
},
["Bijou 3 activé"] = {
1289173,
1295023,
},
["Bijou 2 activé"] = {
1289174,
1295020,
},
["Bijou 1 activé"] = {
1289175,
1295014,
},
["[DNT] Deactivate Trinkets"] = {
1289176,
1295017,
},
["Contrecoup venimeux"] = {
1289181,
},
["[DNT]RP Attack Area Trigger"] = {
1289189,
},
["Déluge caustique"] = {
1289192,
1289237,
1289994,
1290324,
1290525,
1290534,
},
["[DNT] Ping Taplist -> Missile -> Summon"] = {
1289193,
},
["[DNT]Summon Poison egg"] = {
1289207,
1289286,
},
["[DNT]Summon Sand egg"] = {
1289208,
1289293,
},
["[DNT]RP Void AoE"] = {
1289211,
},
["Crochet d’Ula’tek"] = {
1289212,
1308794,
1308808,
},
["[DNT]Fire Pyre"] = {
1289219,
},
["Récompense de gardien de la Lumière"] = {
1289221,
},
["Coup de l’hydre"] = {
1289223,
1289224,
},
["Éruption noire"] = {
1289225,
1289226,
1289231,
1289244,
1289254,
},
["Bénédiction des tempêtes"] = {
1289229,
1310311,
},
["[DNT]Blood Stain"] = {
1289233,
},
["[DNT]Bug Juice"] = {
1289235,
},
["Supplication spirituelle"] = {
1289239,
1289245,
},
["Ajoute un visuel de disparition"] = {
1289247,
},
["[DNT] I Don't Feel So Well..."] = {
1289257,
},
["Essence corrosive"] = {
1289258,
1289260,
1289265,
},
["[DNT] Void Creature Death"] = {
1289261,
},
["Blessure venimeuse"] = {
1289262,
},
["Cascade pourrie"] = {
1289267,
1289268,
1289269,
1289270,
},
["Vestige d’Hakkar"] = {
1289281,
},
["Venin solidifié"] = {
1289282,
},
["Relique de Dambala"] = {
1289283,
},
["Effigie de Hethiss"] = {
1289284,
},
["Idole de Sseratus"] = {
1289285,
},
["Icône de Mot’amra"] = {
1289287,
},
["[DNT]Summon Poison"] = {
1289289,
},
["[DNT]Summon Sand"] = {
1289291,
},
["Barrière venimeuse"] = {
1289294,
},
["Hurleur épouvantable du sire"] = {
1289296,
},
["Pas entrelacé"] = {
1289306,
1289828,
1293497,
},
["[DNT] Cosmetic Summon"] = {
1289309,
},
["Régler le niveau de la clé mythique sur 2"] = {
1289311,
},
["[DNT]Blister Creep Visual Aura"] = {
1289314,
1290274,
},
["Met Grave Person (DNT)"] = {
1289324,
},
["Met Person A (DNT)"] = {
1289325,
},
["Met Person B (DNT)"] = {
1289326,
},
["Met Person C (DNT)"] = {
1289327,
},
["[DNT] Cosmetic Cast - Void"] = {
1289331,
1289669,
},
["Lancer de raie-papillon"] = {
1289335,
1289337,
1289338,
},
["[DNT] Spirit Realm"] = {
1289340,
},
["[DNT] Small 09 Target"] = {
1289347,
1289348,
1289349,
},
["En quête de vengeance"] = {
1289350,
},
["Titre : volontaire"] = {
1289351,
},
["Manifester l’angoisse"] = {
1289354,
},
["Titre : citoyen attentionné ou citoyenne attentionnée"] = {
1289357,
},
["Récupérer l’installation du logis : base de cabane de jardin luxuriant"] = {
1289358,
},
["Récupérer l’installation du logis : porte de cabane de jardin luxuriant"] = {
1289359,
1291538,
},
["Par-delà la tombe"] = {
1289360,
},
["Récupérer l’installation du logis : toit de cabane de jardin luxuriant"] = {
1289361,
1291539,
},
["Titre : le pilier du royaume"] = {
1289362,
},
["Titre : le ou la philanthrope"] = {
1289363,
},
["Titre : le sempiternel ou la sempiternelle"] = {
1289364,
},
["Titre : au sommet du monde"] = {
1289365,
},
["Titre : jeune du top dix d’Azeroth"] = {
1289367,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump - Lasso Spell Override"] = {
1289368,
},
["Titre : modèle de l’ère"] = {
1289370,
},
["Titre : grand frère ou grande sœur"] = {
1289371,
},
["[DNT] Rune 01"] = {
1289383,
1289491,
},
["[DNT] Rune 02"] = {
1289389,
1289492,
},
["[DNT] Rune 03"] = {
1289391,
1289493,
},
["Interruption d’incantation"] = {
1289398,
},
["[DNT] Conditional Visibility"] = {
1289399,
},
["Remous des profondeurs"] = {
1289400,
1289521,
1290956,
1292806,
1292807,
1295175,
1295457,
},
["Locate Prey Cancel [DNT]"] = {
1289418,
1329160,
},
["Amélioration corrosive"] = {
1289423,
1292295,
1293602,
},
["Disque de sécurité de Tyr"] = {
1289424,
1298434,
1299904,
},
["<DNT> - Quest Credit"] = {
1289438,
1289439,
1289440,
1289441,
1289442,
1289443,
1289444,
1289445,
1289446,
},
["[DNT] Wax Statue EAB"] = {
1289454,
},
["[DNT] Ping Wax Sculptor: Alexstrasza [cost: 10]"] = {
1289456,
},
["[DNT] Ping Wax Sculptor: Candle Art [cost: 1]"] = {
1289457,
},
["[DNT] Ping Wax Sculptor: Dragon [cost: 10]"] = {
1289458,
},
["[DNT] Ping Wax Sculptor: Awakened Phalanx [cost: 5]"] = {
1289459,
},
["Commission :"] = {
1289460,
},
["[DNT] Ping Wax Sculptor: Mushroom Lasher [cost: 1]"] = {
1289461,
},
["[DNT] Ping Wax Sculptor: Skipper [cost: 1]"] = {
1289462,
},
["[DNT] Ping Wax Sculptor: Strider [cost: 3]"] = {
1289463,
},
["[DNT] Ping Wax Sculptor: Wax Hulk [cost: 3]"] = {
1289464,
},
["[DNT] Ping Wax Sculptor: Torchsnarl [cost: 5]"] = {
1289465,
},
["[DNT] Ping Wax Sculptor: Wax Golem [cost: 10]"] = {
1289466,
},
["[DNT] Ping Wax Sculptor: Rock Snail [cost: 1]"] = {
1289467,
},
["[DNT] Ping Wax Sculptor: Lava Snail [cost: 3]"] = {
1289468,
},
["[DNT] Ping Wax Sculptor: Kobyss [cost: 3]"] = {
1289469,
},
["[DNT] Ping Wax Sculptor: Kobold Friend [cost: 1]"] = {
1289470,
},
["[DNT] Ping Wax Sculptor Special: You [cost: 10]"] = {
1289471,
},
["[DNT] Community Wax Player Choice"] = {
1289474,
},
["Donner de la cire communautaire"] = {
1289475,
},
["Recevoir de la cire communautaire"] = {
1289476,
},
["Don de cire reçu récemment"] = {
1289477,
},
["Don de cire récent"] = {
1289478,
},
["[DNT] Wax Cauldron Bunny Donation Trigger"] = {
1289479,
},
["Dans le chauffe-cire !"] = {
1289480,
1291573,
},
["[DNT] Wax Cauldron Override"] = {
1289481,
},
["Et que ça brille !"] = {
1289482,
1289511,
},
["[DNT] Rune01 Active"] = {
1289485,
},
["[DNT] Rune02 Active"] = {
1289486,
},
["[DNT] Rune03 Active"] = {
1289487,
},
["[DNT] Periodic Rune Selector"] = {
1289488,
},
["[DNT] Rune01 Credit"] = {
1289494,
},
["[DNT] Rune02 Credit"] = {
1289495,
},
["[DNT] Rune03 Credit"] = {
1289496,
},
["[DNT] Ritual Completed"] = {
1289497,
},
["[DNT] Er'inye Spawn Spell"] = {
1289498,
},
["[DNT] Community Wax visuals"] = {
1289499,
},
["[DNT] Ritual Complete - NPC"] = {
1289502,
},
["[DNT] Ritual Complete - Player"] = {
1289507,
},
["Guide spirituel"] = {
1289508,
},
["[DNT] Hot/Cold - Summon"] = {
1289509,
},
["Sécurité expéditive"] = {
1289513,
},
["Renom de site rituel"] = {
1289514,
1292799,
1292800,
},
["Décorations de terrain"] = {
1289516,
1298536,
1298537,
},
["Venom Sigil [DNT]"] = {
1289517,
1289542,
},
["Butin de rituel"] = {
1289518,
1289829,
1289830,
1289831,
1289832,
1289833,
},
["[DNT] Speak to Er'inye"] = {
1289524,
1289551,
1289857,
},
["[DNT] Aol'ggin to Tekkan - After Wave"] = {
1289525,
},
["[DNT] Speak to Tortured Spirit"] = {
1289528,
},
["[DNT] Crossbow Visual"] = {
1289529,
},
["[DNT] Teleport to Ashenvale"] = {
1289533,
},
["Met Final Person (DNT)"] = {
1289538,
},
["Met Chef Person (DNT)"] = {
1289539,
},
["Got Potion (DNT)"] = {
1289540,
},
["[DNT] Teleport to Durotar"] = {
1289541,
1322813,
},
["[DNT]Poison Spawn"] = {
1289544,
},
["[DNT]Sand Spawn"] = {
1289547,
},
["Looted the Treasure [DNT]"] = {
1289548,
},
["[DNT] Jump Attack"] = {
1289559,
},
["Téléportation spectrale"] = {
1289560,
1289568,
1320566,
},
["[DNT] Push Key"] = {
1289564,
},
["[DNT] Push Stew"] = {
1289565,
},
["[DNT] Push Potion"] = {
1289566,
},
["Kill Credit [DNT] Broadcast"] = {
1289569,
1296980,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun - Firing Burst"] = {
1289581,
},
["[DNT] Artifact Channel"] = {
1289582,
},
["Sortie du terrier"] = {
1289585,
},
["Tempête rémanente"] = {
1289589,
1293133,
},
["Le Souffle et le Sang"] = {
1289592,
1289593,
},
["12.0.7 Showdowns - Naigtal - Skiff - Transport Rider"] = {
1289599,
},
["[DNT] Add to Big Micro"] = {
1289601,
},
["[DNT] 12.0.7 Showdowns - Ethereal Transport Skiff - Transport Loot"] = {
1289604,
},
["[DNT] 12.0.7 Showdowns - Ethereal Transport Skiff - Transport Loot Interact"] = {
1289609,
},
["[DNT] Bear's Burden - Grasping Vines"] = {
1289614,
1290175,
1290176,
},
["[DNT] 12.0.7 Showdowns - Ethereal Transport Skiff - Transport Loot Interact Prompt"] = {
1289619,
},
["Récupérer une vrille venimeuse"] = {
1289634,
},
["Récupérer une barricade vile-balafre suintante"] = {
1289635,
},
["Cosmetic - Shadow Spawn"] = {
1289649,
},
["Visage Chosen Identity Tracker [DNT]"] = {
1289650,
},
["[DNT] Serpent Burrow Bunny"] = {
1289652,
},
["[DNT] Energy Missile"] = {
1289656,
1293582,
},
["[DNT] Void Decal 01"] = {
1289657,
},
["[DNT] Void Decal 02"] = {
1289658,
},
["[DNT] Void Decal 03"] = {
1289659,
},
["[DNT] Void Decal 04"] = {
1289660,
},
["[DNT] Void Decal 05"] = {
1289661,
},
["[DNT] Void Decal 06"] = {
1289662,
},
["Tenir le pot de cire"] = {
1289663,
},
["Jardin"] = {
1289667,
},
["Ornement de perle"] = {
1289685,
},
["Lien d’éveil"] = {
1289696,
1295196,
1306178,
1312137,
},
["Appel de la vacuité"] = {
1289700,
},
["[DNT] Empty Soul Spawn"] = {
1289701,
},
["Retour au néant"] = {
1289702,
},
["[DNT] Death Spell"] = {
1289706,
1289708,
1289709,
},
["[DND] Firework - Red - Normal or Triburst"] = {
1289710,
},
["Rejeton d’Ula’tek"] = {
1289715,
1289770,
},
["[DND] Firework - Blue - Straight or Triburst"] = {
1289719,
},
["Actualiser les auras de zone et le changement de phase (créateur de démons)"] = {
1289720,
},
["[DNT] Summon Large Rock Object"] = {
1289721,
},
["Armement sacré"] = {
1289728,
1289890,
1289892,
},
["12.0.7 Showdowns - Naigtal - WQ - Simple - 002 - Submerged Skiff"] = {
1289730,
},
["[DNT] Ritual Site OOB"] = {
1289732,
1289733,
},
["[DNT] Quest Start Ping"] = {
1289736,
},
["Harnais d’ours de guerre fanécorce"] = {
1289737,
1289799,
},
["Transfert d’âme"] = {
1289741,
1289899,
1289902,
1292248,
1292304,
1292305,
1292311,
1293211,
1295084,
1295085,
1296925,
1296928,
1307653,
1308852,
1313515,
},
["Prise ferrisève"] = {
1289743,
},
["Potion de soins concentrée de Lune-d’Argent"] = {
1289744,
1295247,
},
["Brillance liquide"] = {
1289745,
1295132,
},
["Panacée envoûtante"] = {
1289746,
1295015,
},
["[DNT] Large Rock Interact [4] Player is Carrying"] = {
1289748,
},
["Jet bonus de coffre abondant"] = {
1289751,
},
["[DNT] Carry-Check Aura"] = {
1289763,
},
["12.0.7 Showdowns - Naigtal - Skiff - End Looping Route"] = {
1289765,
},
["Portail vers le débarcadère de Tokka"] = {
1289768,
},
["Téléportation : Autel des crochets"] = {
1289772,
},
["Téléportation : antre de Nalorakk"] = {
1289773,
},
["Téléportation : val Aveuglant"] = {
1289776,
},
["Téléportation : bassins de l’Essence rubis"] = {
1289780,
},
["Forme anthropique de combat"] = {
1289789,
1293563,
},
["Amani Endeavor [DNT]"] = {
1289790,
},
["Lier la clé mythique au donjon Autel des crochets"] = {
1289791,
},
["Lier la clé mythique au donjon Allée du meurtre"] = {
1289792,
},
["Lier la clé mythique au donjon Arène de la Cicatrice du Vide"] = {
1289793,
},
["Lier la clé mythique au donjon Antre de Nalorakk"] = {
1289794,
},
["Lier la clé mythique au donjon Val Aveuglant"] = {
1289795,
},
["[DND] Firework - Green - Normal or Triburst"] = {
1289803,
},
["[DND] Firework - Pink - Triburst"] = {
1289816,
},
["[DND] Firework - Explosion"] = {
1289818,
},
["[DND] Firework - Anniversary"] = {
1289819,
},
["Kill Swarm - Damage Spell [DNT]"] = {
1289821,
},
["[DND] Firework - Alliance"] = {
1289823,
},
["[DND] Firework - Horde"] = {
1289824,
},
["[DNT] Ghost Shift"] = {
1289825,
},
["Récupérer un tome des rois"] = {
1289826,
1302059,
},
["[DNT] Challenge Multiplier Tracker"] = {
1289827,
},
["[DNT] Small Repeatable Reset"] = {
1289834,
},
["[DNT] Add to medium06"] = {
1289850,
},
["Bûcher dévorant"] = {
1289855,
1294742,
1305399,
1305421,
1306666,
},
["Corruption éthériennne"] = {
1289867,
},
["Fureur des Loas"] = {
1289870,
1289874,
},
["[DNT] Balloon"] = {
1289876,
1289877,
},
["[DNT] Rope Beam"] = {
1289878,
},
["[DNT] Balloon Scale"] = {
1289880,
1289881,
1299359,
},
["Escorte secrète"] = {
1289883,
1289884,
1289885,
},
["[DNT] Balloon Scale - Periodic"] = {
1289887,
},
["Suivi de la distance d’Escorte secrète"] = {
1289893,
},
["[DNT] Toss Hot Wax"] = {
1289905,
1292677,
},
["Craquage"] = {
1289913,
},
["Cauchemar éternel"] = {
1289915,
},
["Amani tourmenté"] = {
1289919,
1290163,
1290173,
1290180,
1290322,
1295397,
},
["[DNT] Toss Wax Impact"] = {
1289920,
},
["Appel de dévotion"] = {
1289923,
1289971,
1291558,
},
["Puanteur de mande-lianes"] = {
1289925,
1290166,
},
["[DNT] Demonic Language Comprehension"] = {
1289930,
},
["Détermination de glace"] = {
1289932,
},
["[DNT] Spilled Wax trigger visual"] = {
1289933,
},
["Placement de la bougie"] = {
1289934,
},
["La cire, ça colle !"] = {
1289935,
},
["[DNT] Toss Wax Miss Summon"] = {
1289936,
},
["Poursuite dévouée"] = {
1289949,
1289951,
1289981,
},
["[DNT] Wax Cauldron Active"] = {
1289952,
},
["[DNT] Speak to Quartermaster"] = {
1289956,
},
["Parchemin fripé"] = {
1289960,
},
["Generic: Turn-in Circle, Dark Blue, 3x"] = {
1289961,
},
["Couvée chancrécaille"] = {
1289962,
1289970,
1289974,
1290409,
1301799,
1311061,
1315354,
},
["Area Trigger Visual, Dark Red"] = {
1289963,
},
["Area Trigger Visual, Green"] = {
1289965,
},
["12.0.7 Showdowns - Naigtal - Skiff - Exit Skiff (with random delay)"] = {
1289969,
},
["[DNT] Knockback Aura"] = {
1289976,
},
["Fly Through Snakes - Normal [DNT]"] = {
1289977,
},
["Âmes égarées"] = {
1289978,
1290272,
1290310,
},
["Attrape-âme"] = {
1289986,
1290071,
1290327,
1290469,
1290627,
1290630,
},
["Lamentation de Velen"] = {
1290000,
},
["Détortillage"] = {
1290001,
1290003,
1292315,
1306133,
1307890,
},
["Cire dans le pot !"] = {
1290027,
},
["Emprise nécrotique"] = {
1290032,
},
["Globule de venin"] = {
1290033,
},
["Torrent venimeux"] = {
1290034,
1290179,
1290183,
},
["Infusion de venin"] = {
1290037,
},
["[DNT] Recording Start"] = {
1290048,
},
["Potion jetée"] = {
1290049,
},
["Relique détériorée"] = {
1290053,
},
["Caméra de reconnaissance"] = {
1290055,
},
["Hors de portée (avertissement)"] = {
1290062,
},
["Trop proche (avertissement)"] = {
1290087,
},
["Liberté spirituelle"] = {
1290093,
},
["Projectile de liberté spirituelle"] = {
1290094,
},
["[DNT] Pot Pile Visuals"] = {
1290097,
},
["De nouveau à portée optimale"] = {
1290098,
},
["Jet de vomi de serpent"] = {
1290108,
},
["Maux d’estomac"] = {
1290109,
},
["À pleines dents"] = {
1290110,
1290111,
},
["12.1 Ula'tek - LS5 - Name Override for Med'jai [DNT]"] = {
1290112,
},
["Chanter « Faire sonner les deux »"] = {
1290141,
1331085,
},
["Faire sonner les deux"] = {
1290142,
},
["Rester en mouvement"] = {
1290143,
},
["Cœur chantant"] = {
1290148,
1290204,
},
["Attendre Thromnil"] = {
1290158,
},
["Start Conversation - Laborer 1"] = {
1290182,
},
["Domination d’Ula’tek"] = {
1290189,
1290193,
},
["Rayon de l’évènement d’Algalon"] = {
1290191,
1290309,
1290401,
},
["Apogée du rayon de l’évènement d’Algalon"] = {
1290192,
1290317,
1290402,
},
["Imprégnation de toxine"] = {
1290198,
},
["Cosmetic - EmoteWave"] = {
1290200,
},
["Évènement de balise de lumière"] = {
1290206,
},
["Endurance de la liane fleurie"] = {
1290208,
1290216,
1290217,
},
["Apogée de l’évènement"] = {
1290210,
},
["[DNT] Increment Soulcoil Rite"] = {
1290219,
},
["[DNT] Jump-Charge-Pull"] = {
1290220,
},
["Expulsion toxique"] = {
1290224,
},
["[DNT] Candle Pot - Summon"] = {
1290233,
},
["[DNT] Wax Pot Cleanup"] = {
1290234,
},
["Pot plein !"] = {
1290236,
1290247,
},
["[DNT] Major Event - PushLoot"] = {
1290237,
},
["Mèche dans le pot !"] = {
1290238,
},
["Cire trop chaude !"] = {
1290239,
},
["[DNT] Wick Pickup Visual"] = {
1290243,
},
["Pot pas-plein !"] = {
1290246,
},
["Pot mèch-amment chaud !"] = {
1290248,
},
["Pot refroidi !"] = {
1290249,
},
["[DNT] Apply Wick in the Pot"] = {
1290251,
},
["[DNT] Add to Major02"] = {
1290252,
},
["Peau du Vide"] = {
1290254,
},
["[DNT] Major Event Scheduler"] = {
1290255,
},
["12.1 Ulatek -  WQ Complex 28 - Cataloging - Cosmetic - Poison Beam Channel (RRN)"] = {
1290257,
},
["Fouille de varech"] = {
1290262,
},
["Un mal qui ronge de l’intérieur"] = {
1290266,
},
["Clochette"] = {
1290269,
1290977,
},
["[DNT] Ping Public"] = {
1290277,
1290278,
1290279,
},
["[DNT] Ping Private"] = {
1290280,
1290281,
1290283,
},
["Récupérer une marmite taurène purifiée"] = {
1290284,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 7TR_Tauren_Pot02.m2"] = {
1290285,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 8HU_KULTIRAS_HONEYPOT01.m2"] = {
1290286,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 8HU_KULTIRAS_HONEYPOT02.m2"] = {
1290287,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 9MW_IronMaiden_Torch01.m2"] = {
1290288,
},
["Récupérer une torche de garde en fer"] = {
1290289,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10MP_MolePeople_Storage_Pottery01.m2"] = {
1290290,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10MP_MolePeople_Storage_Pottery_Desaturated02.m2"] = {
1290291,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10MP_MolePeople_Storage_Pottery_Desaturated03.m2"] = {
1290292,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 11EA_Earthen_Cooking_Country_CookingPot02.m2"] = {
1290293,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 11EA_Earthen_Cooking_Country_CookingPot02_Closed.m2"] = {
1290294,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 11EA_Earthen_Cooking_Country_CookingPot03_Closed.m2"] = {
1290295,
},
["Collect [DNT] [AUTOGEN] 11EA_Earthen_Cooking_Country_HoneyPot01.m2"] = {
1290296,
},
["Récupérer une marmite terrestre purifiée"] = {
1290297,
},
["Pot, pas chaud !"] = {
1290305,
},
["[DNT] Add to WorldBoss01"] = {
1290311,
},
["[DNT] Add to WorldBoss02"] = {
1290313,
},
["[DNT] Add to WorldBoss03"] = {
1290314,
},
["[DNT] Hide Child"] = {
1290315,
},
["[DNT] Hide Self"] = {
1290325,
},
["Venin éternel"] = {
1290336,
1290480,
1292348,
1295670,
1303196,
1310470,
1319318,
},
["[DNT] Tick - Swim Idle"] = {
1290340,
},
["[DNT] Energy to 100 (80s)"] = {
1290341,
},
["Récupérer une cabane de jardin luxuriant"] = {
1290352,
},
["En suspension"] = {
1290353,
1290376,
},
["Entortillé"] = {
1290358,
1290361,
1290368,
1290369,
1292751,
1292760,
1311760,
1311763,
1311788,
1313728,
},
["Fouille de buissons"] = {
1290359,
},
["Start Conversation - Fisher 1"] = {
1290362,
1290374,
},
["Start Conversation - Speed up"] = {
1290371,
},
["[DNT] Talking Head: Scenario C2 S2"] = {
1290372,
},
["Offrir un présent 02"] = {
1290377,
},
["[DNT] Dalaran Skybox Change"] = {
1290384,
},
["[DNT] Skybox change cover"] = {
1290388,
},
["Start Conversation - End Route"] = {
1290389,
},
["[DNT] Area Visuals"] = {
1290391,
1290411,
1290461,
1290465,
},
["Extinction d’ombres amalgamées"] = {
1290397,
},
["Aura d’ombres amalgamées"] = {
1290399,
},
["[DNT] Imperator Pertinax - Area Trigger - On Player Enter - Ping"] = {
1290404,
},
["Matériau de la manaforge"] = {
1290406,
},
["Œufs explosifs"] = {
1290408,
},
["Charge d’Aqir"] = {
1290412,
},
["Air venimeux"] = {
1290415,
},
["Aide d’Anduin et Faerin"] = {
1290416,
},
["Noble soirée"] = {
1290417,
},
["Curiosité d’Astalor"] = {
1290418,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 6OR_Garrison_Torch01.m2"] = {
1290426,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 7NE_Blackrook_Torch01.m2"] = {
1290427,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 7NE_Blackrook_Torch02.m2"] = {
1290428,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 7NE_Blackrook_Torch03.m2"] = {
1290429,
},
["Egg Proc (DNT)"] = {
1290430,
},
["Collect Loot (DNT)"] = {
1290444,
},
["Portail en surcharge"] = {
1290452,
},
["Jeune-né venimeux"] = {
1290453,
1290456,
1290459,
1290521,
},
["Recalibrage minutieux"] = {
1290457,
},
["[DNT] Ger'Lok Cosmetic Idle"] = {
1290467,
},
["[DNT] Cosmetic Corpse"] = {
1290470,
},
["Démêler les mèches entortillées"] = {
1290474,
},
["Folie éternelle"] = {
1290475,
1290486,
1290489,
1290494,
},
["[DNT] Exit Combat Phase"] = {
1290477,
},
["[DNT] Portal - Summon - Voidwalker"] = {
1290488,
},
["[DNT] Countdown Timer"] = {
1290496,
},
["Espionner la conversation"] = {
1290501,
},
["12.0.5 Event - Prop Hunt - Label Bunny - Hide Phase (For Seekers)"] = {
1290503,
},
["Avertissement : limite"] = {
1290514,
},
["12.0.7 - Lorewalking - Loa - Rampage - Cosmetic - Loot Sparkles (5.00)"] = {
1290519,
},
["12.0.5 Event - Prop Hunt - Label Bunny - Hide Phase (For Hiders)"] = {
1290522,
},
["[DNT] Untangle Win"] = {
1290524,
},
["Fire Buff Area Trigger Visual [DNT]"] = {
1290527,
},
["[DNT]Player Detection Aura"] = {
1290529,
},
["[DNT]Hatch Single"] = {
1290535,
},
["[DNT]Hatch Multiple"] = {
1290540,
},
["[DNT]Player Detection Aura Multiple"] = {
1290541,
},
["Blood Grate Area Trigger"] = {
1290543,
},
["[DNT]Cobra Birth"] = {
1290544,
1290546,
1290547,
},
["[DNT]Cobra Summon"] = {
1290545,
},
["Pluie mutagène"] = {
1290548,
1290549,
1290551,
1290562,
},
["Rugissement résonnant"] = {
1290552,
1290558,
},
["Bouclier du second"] = {
1290553,
1290640,
},
["12.0.5 Event - Prop Hunt - Label Bunny - Seek Phase (For Hiders)"] = {
1290554,
},
["[DNT] Power Source Cosmetic Missile"] = {
1290555,
1290557,
},
["12.0.5 Event - Prop Hunt - Label Bunny - Seek Phase (For Seekers)"] = {
1290556,
},
["Rune de Vantus : marées"] = {
1290561,
1303164,
1303166,
1303170,
1303171,
},
["Client Scene (DNT)"] = {
1290563,
1290731,
},
["Bénédiction des flammes"] = {
1290566,
},
["Morsures consécutives"] = {
1290570,
1290571,
1299067,
1299068,
},
["Résidu gommambré"] = {
1290572,
},
["Démêlage…"] = {
1290580,
},
["Démêlées !"] = {
1290581,
},
["[DNT] Kill Credit: Medium Event"] = {
1290584,
},
["[DNT] Kill Credit: Major Event"] = {
1290585,
},
["[DNT] Small Repeatable Abandon All"] = {
1290586,
},
["Mort instable"] = {
1290605,
1290632,
1290649,
1290658,
},
["Toucher de chair putréfiée"] = {
1290606,
1290625,
},
["[DNT] Ride Vehicle - SpawnGroup Only"] = {
1290607,
},
["Folie cliquetante"] = {
1290611,
},
["Préparer le bain des chiots"] = {
1290615,
},
["Sifflet en os de Minchi"] = {
1290626,
},
["Ping Gal'fon and Let'aka [DNT]"] = {
1290631,
},
["Ping Stage 1 Boss Corpse [DNT]"] = {
1290637,
},
["[DNT] Placing Fire"] = {
1290639,
},
["Piétinement furieux"] = {
1290643,
},
["Paillasse de sieste"] = {
1290644,
},
["Congélation rapide"] = {
1290646,
},
["Mesure du champ de camouflage"] = {
1290653,
},
["Bulles de venin"] = {
1290655,
1300742,
1300743,
1309887,
1309889,
},
["Étiquette – phase de recherche différée"] = {
1290657,
},
["Invocation d’une créature de type bestiole"] = {
1290660,
},
["Submerger -> Émerger"] = {
1290661,
},
["[DNT] Remove Agility Course Auras"] = {
1290664,
},
["Ancrage"] = {
1290665,
},
["Crache-couvées"] = {
1290666,
1290672,
1290676,
1290723,
1290960,
},
["[DNT] Fake You Guardian Aura - Horde"] = {
1290670,
},
["Lien testé"] = {
1290677,
},
["Sifflement vengeur"] = {
1290679,
},
["[DNT] sleep visual"] = {
1290681,
},
["Élan"] = {
1290695,
1290696,
},
["Emerge -> Burst [DNT]"] = {
1290697,
},
["[DNT] East Graveyard"] = {
1290700,
},
["[DNT] Middle Graveyard"] = {
1290701,
},
["[DNT] North Graveyard"] = {
1290702,
},
["MountSpecial -> Brokenheart [DNT]"] = {
1290705,
},
["Invisibilité d’Y’mera"] = {
1290707,
},
["Nova de transfert"] = {
1290711,
1290740,
1290742,
1290743,
1292793,
1292794,
1294334,
1296021,
1296025,
},
["Noyau d’énergie instable"] = {
1290715,
1290718,
1290730,
},
["Déchirure spatiale"] = {
1290720,
1290755,
1290756,
1290757,
1290979,
1293495,
1293496,
1324571,
},
["Commencer les quêtes"] = {
1290739,
},
["Portail vers l’assaut de Givréclair"] = {
1290741,
},
["Voile stygien"] = {
1290744,
},
["<DNT> Play Intro"] = {
1290745,
},
["Arator Combat (DNT)"] = {
1290746,
},
["Explosion mégatonne"] = {
1290751,
1290775,
1290777,
},
["Halduron Combat (DNT)"] = {
1290752,
1290772,
},
["Rayon d’apprentissage !"] = {
1290759,
},
["[DNT] Candlepot Despawn Ping"] = {
1290763,
},
["Où est pot à bougie ?"] = {
1290764,
},
["Portail vers le mont Mugamba"] = {
1290765,
},
["Lien d’invisibilité rompu"] = {
1290768,
},
["Portail vers Vol’dun"] = {
1290769,
},
["Prendre le pot de cire"] = {
1290773,
},
["[DNT] Complete Conversation"] = {
1290776,
},
["[DNT] Void Creature Portal Pointer"] = {
1290781,
1290790,
},
["[DNT] Pot aura cleanup"] = {
1290784,
},
["Saisie du chaton"] = {
1290795,
},
["Fabriquer bougies !"] = {
1290796,
},
["[DNT] candle making zone trigger visual"] = {
1290799,
},
["Déviation arcanique"] = {
1290802,
1290806,
1290808,
},
["Ruban funeste"] = {
1290804,
1290931,
1291063,
},
["Harmonisation spectrale de Léona"] = {
1290807,
},
["Ichor étouffant"] = {
1290809,
1290811,
1290814,
1290878,
1292445,
1292619,
},
["[DNT] Controller"] = {
1290813,
1291243,
1292030,
1306492,
1332652,
1332654,
},
["Éveil de couvées"] = {
1290815,
},
["[DNT] Void Creature Portal Grow"] = {
1290816,
},
["[DNT] Void Creature Portal Opening"] = {
1290821,
},
["[DNT]End of Dungeon Run Ping for BI"] = {
1290857,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Interact"] = {
1290869,
},
["Taxi aérien"] = {
1290873,
},
["Se prépare à s’envoler"] = {
1290874,
},
["[DNT] Spirit Eagle - Maintain"] = {
1290876,
},
["[DNT] Spirit Eagle - Summon"] = {
1290877,
},
["Harmonisation spectrale ombreuse"] = {
1290886,
1290971,
},
["Froid glaçant"] = {
1290892,
1290894,
},
["Givre perçant"] = {
1290934,
1295954,
1297952,
1310662,
},
["Ondulation siphoïde"] = {
1290935,
1290949,
},
["Danse devant tout le monde"] = {
1290939,
1309902,
1309904,
},
["Ensemble : tenue de dragon azur de Varian"] = {
1290952,
},
["Bannière illustre de championnat ombreux"] = {
1290957,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - Hub to Center [DNT]"] = {
1290958,
},
["Expulsion encrée"] = {
1290962,
1291021,
1291022,
},
["Cosmetic - Arcane Teleport Out"] = {
1290970,
},
["Angered Ritualist - Name Override [DNT]"] = {
1290974,
},
["Angered Cryptguard - Name Override [DNT]"] = {
1290976,
},
["Gestation frétillante"] = {
1290990,
1295201,
1295228,
1302950,
1313756,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMounted_Dragon01.m2"] = {
1290992,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_BoarRug01.m2"] = {
1290993,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMounted_Doe01.m2"] = {
1290994,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMounted_Doe02.m2"] = {
1290995,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMounted_Dragon02.m2"] = {
1290996,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMounted_Elekk02.m2"] = {
1290997,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMounted_Lion02.m2"] = {
1290998,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMounted_ShovelTusk02.m2"] = {
1290999,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMounted_Tigger02.m2"] = {
1291000,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMounted_Elk02.m2"] = {
1291001,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMountFrame01.m2"] = {
1291002,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMountFrame02.m2"] = {
1291003,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMounted_Tiger01.m2"] = {
1291004,
},
["Récupérer un bassin verdoyant de bon augure"] = {
1291006,
},
["Récupérer un lion en pierre de bon augure"] = {
1291007,
},
["Récupérer un orchestrion d’expiation résonnante"] = {
1291008,
},
["Récupérer un trône des âmes subjuguées"] = {
1291009,
},
["Récupérer un bocal à lucioles de plage"] = {
1291010,
},
["Récupérer un tapis carré de laine"] = {
1291011,
},
["Récupérer une pierre rituel d’Ula’tek"] = {
1291012,
},
["Récupérer un bûcher venimeux"] = {
1291013,
},
["Récupérer des cordes ligevenin"] = {
1291014,
},
["Projection de Décimus"] = {
1291025,
},
["Parchemin ren’dorei matérialisé"] = {
1291032,
},
["Harnais de lynx en corde"] = {
1291046,
},
["Fin de Changeforme"] = {
1291062,
},
["[DNT] Player Controlling Vehicle"] = {
1291066,
1311992,
},
["[DNT] Player Controlling Lynx"] = {
1291070,
},
["[DNT] Domanaar Boss - Escape"] = {
1291073,
},
["[DNT] Player Inside WMO"] = {
1291074,
},
["Placer la relique sur l’autel"] = {
1291079,
},
["Relique tenue : glaive enflammé"] = {
1291090,
},
["[DNT] Cosmetic Cosmic Missile - Complete Scenario"] = {
1291091,
},
["12.0.5 Event - Prop Hunt - Tagged Hider onSpawn"] = {
1291092,
},
["Inspecter la relique"] = {
1291094,
},
["Lâcher la relique"] = {
1291095,
},
["[DNT] Buffer"] = {
1291108,
},
["Phase Transition Stage 01 -> Intermission 01"] = {
1291111,
},
["Récupérer une petite pile de bois"] = {
1291114,
},
["Récupérer une boîte à outils en bois vide"] = {
1291115,
},
["Récupérer une corbeille d’arquefruits de Suramar"] = {
1291116,
},
["Récupérer une petite opale décorative de Dornogal"] = {
1291117,
},
["Récupérer une opale décorative de Dornogal"] = {
1291118,
},
["Récupérer une grande opale décorative de Dornogal"] = {
1291119,
},
["Fixup [DNT]"] = {
1291122,
},
["Leurre d’interaction"] = {
1291131,
},
["Anneaux de tempête"] = {
1291132,
1291133,
1291134,
1292898,
1319391,
1319392,
1319393,
},
["Trésor de recherches"] = {
1291155,
},
["Rituel sacrilège"] = {
1291157,
1291267,
1291491,
1291492,
},
["Fermez les écoutilles !"] = {
1291158,
},
["Jet de soupe !"] = {
1291159,
1291443,
},
["12.1 Ula'tek - Temple Traversal - Eagle Cosmetic Signal Summon - 1. Maintain [DNT]"] = {
1291162,
},
["12.1 Ula'tek - Temple Traversal - Eagle Cosmetic Signal Summon - 2. Summon [DNT]"] = {
1291164,
},
["Ping d’aigles invisibles"] = {
1291165,
},
["12.1 Ula'tek - Temple Traversal - Flightmaster Phase for Eagles [DNT]"] = {
1291166,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - Hub to East Entrance [DNT]"] = {
1291171,
},
["Attrape-âme – Expulsion"] = {
1291174,
1291178,
},
["Renforts abyssaux"] = {
1291221,
},
["Phase Transition Intermission 01 -> Stage 02"] = {
1291254,
},
["Phase Transition Stage 02 -> Intermission 02"] = {
1291255,
},
["Phase Transition Intermission 02 -> Stage 03"] = {
1291256,
},
["Intervalle – submersion"] = {
1291260,
},
["Placement d’ancre de particule sombre"] = {
1291263,
1291428,
},
["Ramasser la relique"] = {
1291265,
1291430,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - Center to East Entrance [DNT]"] = {
1291270,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - Center to Hub [DNT]"] = {
1291271,
},
["Relique tenue : dagues"] = {
1291272,
},
["Cherche-sable"] = {
1291276,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - East Entrance to Hub [DNT]"] = {
1291279,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - East Entrance to Center [DNT]"] = {
1291288,
},
["Relique tenue : bardiche"] = {
1291307,
},
["Relique tenue : lance"] = {
1291314,
},
["Panda printanier"] = {
1291315,
},
["[DNT] Hour of Need"] = {
1291332,
},
["À travers la faille"] = {
1291336,
1291337,
1291401,
1291402,
1292912,
1297837,
1297841,
1303679,
},
["Cape voilumière"] = {
1291349,
1297319,
1298067,
1300495,
1302114,
1303910,
},
["Dérivalène solscintille"] = {
1291367,
},
["[DNT] Successful Hit On Pylon"] = {
1291370,
},
["[DNT] Moth Torch Summon"] = {
1291374,
},
["Frappes assurées"] = {
1291929,
1291930,
},
["Grant Kill Credit: Candle Workshop [DNT]"] = {
1291376,
},
["[DNT] Summon Venom Pickup Multi"] = {
1291381,
},
["Invocation cataclysmique"] = {
1291390,
},
["[DNT]Label Group 1"] = {
1291391,
},
["[DNT]Label Group 2"] = {
1291392,
},
["[DNT]Label Group 3"] = {
1291393,
},
["Émergence venimeuse"] = {
1291397,
1291404,
1307764,
1308122,
1308123,
},
["Charge acérée"] = {
1291399,
1291400,
},
["[DNT] Port to Acropolis"] = {
1291407,
1291408,
},
["[DNT] Port to Val"] = {
1291409,
1291410,
},
["Ramasser le glaive"] = {
1291426,
},
["[DNT] Blood Barrier"] = {
1291439,
},
["[DNT] Blood Elf Orphan Time Paradox"] = {
1291447,
1293506,
1293509,
},
["[DNT] Blood Elf Orphan Time Paradox 2"] = {
1291450,
},
["Ramasser la hache"] = {
1291451,
},
["Ramasser la lance"] = {
1291452,
},
["Ramasser les dagues"] = {
1291453,
},
["Giboulée acide"] = {
1291454,
1291462,
1291469,
1291470,
1291476,
1292766,
1300504,
1300505,
1300506,
1300507,
1300511,
1300513,
},
["Puissante fournaise"] = {
1291457,
},
["Vapeurs virulentes"] = {
1291461,
1291467,
},
["[DNT] Find Walkable Pup"] = {
1291486,
},
["Cloner l’apparence du chiot"] = {
1291487,
},
["[DNT] Agility Course End - Cover"] = {
1291490,
},
["[DNT]Dead Players Check"] = {
1291493,
},
["Piétinement abyssal"] = {
1291508,
},
["Viles spores"] = {
1291510,
1291512,
1291513,
1291607,
1291612,
},
["Globe d’âmes"] = {
1291520,
},
["Dynamo chronologique"] = {
1291522,
},
["[DNT] Cancel Walkable Pup Only"] = {
1291528,
},
["Slime Encounter 2 Aura for Shadow Adds"] = {
1291529,
},
["Robustesse sanguine"] = {
1291530,
},
["Slime Encounter 3 Aura for Fire Adds"] = {
1291531,
},
["Nouvelle senteur d’âme"] = {
1291532,
1291533,
1291541,
1291550,
1297363,
},
["Récupérer une cabane à floraison printanière"] = {
1291534,
},
["Récupérer l’installation du logis : base de cabane à floraison printanière"] = {
1291535,
},
["Récupérer l’installation du logis : porte de cabane à floraison printanière"] = {
1291536,
},
["Récupérer l’installation du logis : toit de cabane à floraison printanière"] = {
1291537,
},
["Collect Full_Layout_Human_Prefab_M01 room"] = {
1291546,
},
["Bile nocive"] = {
1291555,
1294984,
1295043,
1298880,
1298882,
1298884,
1311673,
},
["Plumage instable"] = {
1291559,
1291603,
1291604,
1291605,
1291610,
},
["Âme corrosive"] = {
1291561,
1301467,
1302170,
1302172,
1302174,
1302175,
1302176,
1302177,
1302178,
1302180,
1302181,
1302182,
1302183,
1302184,
1302212,
1302213,
1302258,
1302259,
1304717,
1304871,
1304882,
1304887,
},
["Swarmer Holding Egg [DNT]"] = {
1291577,
},
["Téléportation vers la terrasse des Magistères"] = {
1291578,
1312047,
},
["Gueule ophidienne"] = {
1291580,
1291657,
1303472,
},
["[DNT] Summon BBEG"] = {
1291582,
},
["Altération corrosive"] = {
1291585,
},
["[DNT] TEST May delete later"] = {
1291592,
},
["Corpse Extender [DNT]"] = {
1291606,
1292033,
},
["Explosion serpentine"] = {
1291608,
},
["Kill Big Egg - Damage Spell [DNT]"] = {
1291609,
},
["Vile spore"] = {
1291613,
},
["Vous êtes le dernier leurre !"] = {
1291616,
},
["Esprit tourbillonnant"] = {
1291619,
1291620,
1291621,
1300239,
1300468,
1309288,
1309541,
},
["Reliquaire porté"] = {
1291623,
1292285,
1292286,
},
["Barrière temporelle"] = {
1291636,
},
["[DNT] Resummon Walkable Pup"] = {
1291639,
},
["Cloner l’apparence du chiot véhicule"] = {
1291643,
},
["[DNT] Clone Pup Vehicle - Cover"] = {
1291645,
},
["Lâcher le pot !"] = {
1291653,
},
["Fixe la vitesse à 2,5"] = {
1291655,
},
["Fixe la vitesse à 10"] = {
1291656,
},
["Cercle vert"] = {
1291658,
},
["[DNT] Succeeded in Finding Forever Family"] = {
1291659,
},
["[DNT] Remove Succeeded in Finding Forever Family"] = {
1291660,
},
["[DNT] Cancel Fake Walking Aura"] = {
1291664,
},
["Jeune hippogriffe déformé par les sha"] = {
1291667,
},
["Area Trigger: Turn In (Circle) [DNT]"] = {
1291669,
},
["[DNT] Hide Adopted Pup"] = {
1291670,
},
["[DNT] Pot Pile Highlight"] = {
1291671,
},
["[DNT] Down with the Catch!"] = {
1291673,
1291680,
},
["Vacillement et étourdissement"] = {
1291674,
},
["[DNT] Soul Channel"] = {
1291679,
1291681,
},
["Alliage odieux"] = {
1291682,
},
["Pierre rituelle de chasse"] = {
1291683,
1295897,
1297382,
},
["[DNT] Blood Elf Orphan Time Paradox 3"] = {
1291684,
},
["Œil-de-serpent torsadé"] = {
1291687,
1297384,
1297385,
},
["Ammolite polie"] = {
1291690,
1296982,
1301037,
1301039,
},
["Crochet décoré"] = {
1291691,
1296870,
1296881,
},
["Ralliement de constriction"] = {
1291693,
},
["Enchantement d’arme – rite des hash’ey"] = {
1291694,
},
["Libérez la bougie !"] = {
1291695,
},
["Appel du seigneur des couvées"] = {
1291699,
1291703,
1291707,
1291708,
},
["Échos cruels"] = {
1291700,
1310762,
1310764,
},
["Œil corrosif"] = {
1291701,
},
["Écaille corrosive"] = {
1291702,
},
["Aile corrosive"] = {
1291705,
1291863,
},
["[DNT] Arcantina Portal Visuals"] = {
1291713,
},
["Lance à pointe venimeuse"] = {
1291716,
1291721,
},
["Assaut icarien"] = {
1291722,
1291765,
1291766,
1291774,
},
["Étreinte vipérine"] = {
1291723,
1291869,
1291878,
1291899,
1303471,
},
["Nuage méphitique"] = {
1291724,
1292064,
1302009,
1302014,
1302015,
1303470,
},
["Regard gorgonéion"] = {
1291725,
1292117,
1302040,
1302873,
1303469,
1303487,
1303502,
},
["Morsure de Zul’jan"] = {
1291726,
},
["Nourrir les poissons-lynx"] = {
1291731,
},
["[DNT] Reset Key to Arcantina Cooldown"] = {
1291732,
},
["Ruée corrompue"] = {
1291733,
},
["Fire Powerup - Despawn [DNT]"] = {
1291740,
},
["[DNT] Umbral Shell - Summons"] = {
1291757,
1291760,
},
["[DNT] Step Tracker"] = {
1291761,
},
["[DNT]Sunwing Death Marker"] = {
1291768,
},
["Bouclier rayonnant"] = {
1291772,
1291773,
1294857,
},
["Déluge de venin"] = {
1291779,
1291780,
1292032,
},
["Minchi"] = {
1291781,
},
["Récupérer un bureau flottant elfe du Vide"] = {
1291783,
},
["Return to Location (DNT)"] = {
1291798,
},
["Récupérer un parchemin runique"] = {
1291799,
},
["Récupérer un encrier du Vide"] = {
1291804,
},
["Judgment, NPC (DNT)"] = {
1291810,
},
["Farstrider Shot (DNT)"] = {
1291811,
},
["[DNT] PSU Dummy Phase"] = {
1291812,
},
["Champ d’induction"] = {
1291815,
},
["[DNT] Wick Winder channel"] = {
1291819,
},
["[DNT] Orweyna Leaves"] = {
1291820,
},
["[DNT] Wick Winder apply stack"] = {
1291821,
},
["Push Trigger (DNT)"] = {
1291823,
},
["Crochet corrosif"] = {
1291832,
},
["Ping Minchi [DNT]"] = {
1291835,
},
["Regard corrosif"] = {
1291861,
},
["Écailles corrosives"] = {
1291862,
},
["Infection purulente"] = {
1291865,
1292524,
},
["Tempête viciée"] = {
1291867,
1291868,
},
["Récupérer une bougie flamme-du-Vide"] = {
1291871,
},
["[DNT] Create Gear"] = {
1291874,
},
["Récupérer un bureau de calligraphe elfe du Vide"] = {
1291875,
},
["Réceptacle rituel de l’Entortillâme"] = {
1291885,
1291894,
1307599,
},
["Détonation de spores"] = {
1291886,
1292539,
},
["[DNT] Unlock Challenges"] = {
1291897,
},
["[DNT] Being Sacrificed"] = {
1291910,
1291912,
},
["Brins collants"] = {
1291911,
1292002,
1292004,
},
["Explosion fétide"] = {
1291913,
},
["Collision puissante"] = {
1291922,
1291923,
1293460,
1296092,
1296094,
1296095,
1296133,
1296135,
1296138,
1300237,
1311871,
},
["Faisceau toxique"] = {
1291924,
},
["Terre contaminée"] = {
1291925,
1291926,
1291927,
},
["Contact infectieux"] = {
1291931,
},
["[DNT] Workshop Ready Aura"] = {
1291936,
},
["Blocage dans le pot !"] = {
1291937,
},
["Bougie terminée !"] = {
1291947,
},
["[DNT] Crafted Candle visual"] = {
1291948,
},
["[DNT] Candle Pull Success ping"] = {
1291956,
},
["Communication"] = {
1291985,
1292496,
1292759,
},
["Brin collant"] = {
1291986,
1291995,
1292000,
},
["[DNT] Agility Course - End"] = {
1291988,
},
["[DNT] Swing Test"] = {
1291989,
1291992,
1291996,
},
["Cosmetic - Chef Hat - Amani [DNT]"] = {
1291994,
},
["Poison dégoulinant"] = {
1292007,
1292010,
},
["[DNT] Cancel the Cancel Aura"] = {
1292014,
},
["Traits ignobles"] = {
1292018,
1292020,
1292023,
},
["[DNT] Reward Treats - 5"] = {
1292026,
},
["[DNT] Reward Treats - 10"] = {
1292027,
},
["Ramasser le détecteur"] = {
1292037,
},
["Inventaire"] = {
1292038,
1292632,
},
["Aide pour se relever"] = {
1292043,
},
["Placement de balise de télémétrie"] = {
1292045,
},
["[DNT] Placing Beacon"] = {
1292046,
1298140,
1298141,
1298142,
1298245,
1298246,
1298247,
},
["Barrière liée"] = {
1292051,
1296065,
},
["Inertie corrosive"] = {
1292053,
},
["Cœur corrosif"] = {
1292056,
},
["Puissance héroïque"] = {
1292058,
},
["Retrait de l’inventaire"] = {
1292061,
},
["Cœur bouillonnant de la garde"] = {
1292065,
},
["Appât venimeux"] = {
1292067,
},
["12.0.7 Showdowns - Naigtal - WQ - Simple - 001 - bouncy mushrooms 1"] = {
1292075,
},
["Fiole de citronnade intrépide"] = {
1292077,
},
["12.0.7 Showdowns - Naigtal - WQ - Simple - 001 - bouncy mushrooms 2"] = {
1292078,
},
["Récupérer une collection de bougies kobolds"] = {
1292079,
},
["Récupérer un grand cristal de l’Exodar"] = {
1292080,
},
["Récupérer une lanterne de la brasserie Brune d’Orage"] = {
1292081,
},
["[DNT] Patrol Task Beacon"] = {
1292084,
},
["Restes sans repos"] = {
1292085,
},
["[DNT] cancel donation channel"] = {
1292090,
},
["Élémentaires d’eau"] = {
1292093,
1292094,
1292095,
1292096,
},
["Rope [DNT]"] = {
1292097,
},
["Fusée de feu d’artifice X-TREME des Flots noirs"] = {
1292102,
},
["[DNT] Shrine Cosmetic"] = {
1292103,
},
["Lancer de champignon"] = {
1292104,
1292105,
1292147,
1300378,
},
["Mémoire de l’Omnium"] = {
1292108,
},
["[DNT] Medium Event Scheduler - All Events"] = {
1292109,
},
["[DNT] Ice Elemental Channel"] = {
1292110,
},
["[DNT] Fade Effect"] = {
1292111,
},
["Présence corrosive"] = {
1292112,
1292144,
},
["Étincelle de l’Omnium"] = {
1292113,
},
["Queue corrosive"] = {
1292114,
},
["Tempête de tourments"] = {
1292127,
1292128,
1292129,
1292130,
1292140,
1292141,
1292146,
1292178,
1292424,
1292659,
1292663,
1293125,
1293126,
},
["Hekte corrosif"] = {
1292153,
},
["Plumage lithique"] = {
1292159,
1292166,
1303467,
},
["Poison Cloud Obstacle - Area Trigger Visual [DNT]"] = {
1292161,
},
["Retour dévoué"] = {
1292162,
},
["Grant Kill Credit: Commission Sculpture [DNT]"] = {
1292187,
},
["Vagues caustiques"] = {
1292188,
1292196,
1292209,
1292211,
1292235,
1292403,
1298570,
1298616,
1298685,
1298687,
1303622,
1308459,
1308460,
1308973,
1309070,
1309074,
1310098,
1311801,
1311802,
1311807,
1313945,
1319282,
},
["Parchemins tortollans"] = {
1292189,
},
["12.0 Max Campaign - Ch 1 - Lightblood - Cosmetic Phase Add"] = {
1292192,
},
["Pouvoir déchaîné"] = {
1292199,
},
["Frappes troublantes"] = {
1292202,
1298972,
},
["Irascibilité"] = {
1292203,
1298974,
},
["Blessures lourdes"] = {
1292205,
1298984,
},
["Emprise du givre"] = {
1292206,
1297953,
},
["Miasme craché"] = {
1292207,
},
["12.0.7 Showdowns - Naigtal - Transport Skiff - Portal Route"] = {
1292210,
},
["FX TEST - Wrath of the Shackled - DNT"] = {
1292212,
1292215,
},
["12.0.7 Showdowns - Naigtal - Transport Skiff - Portal Route - Start"] = {
1292216,
},
["Toucher glaçant"] = {
1292217,
1293536,
1293538,
},
["Totem d’éveil"] = {
1292218,
1295150,
},
["Réseau de mycéliums"] = {
1292221,
},
["Boucliers du Vide"] = {
1292224,
1293851,
},
["Entraves gravitationnelles"] = {
1292225,
1293565,
1293567,
1293843,
},
["Sacrifice arcanique"] = {
1292227,
1295987,
},
["Pustule corrosive"] = {
1292230,
},
["Gueule-du-Vide"] = {
1292231,
1293947,
1294004,
},
["Attaches cosmiques"] = {
1292232,
1294036,
1294037,
1294039,
1294040,
1294041,
},
["Fongimancie"] = {
1292238,
},
["Marche phasique"] = {
1292239,
1296892,
1296893,
1296902,
1296905,
},
["Cycle d’Ouroboros"] = {
1292247,
1292249,
1303468,
},
["Récupérer un orbe d’anima condensé"] = {
1292255,
},
["[DNT] Relic Interact Blocker"] = {
1292259,
},
["Ramasser la hache de Shadra’kor"] = {
1292269,
},
["Évents à vapeur"] = {
1292271,
},
["Horreur cosmique"] = {
1292272,
1294610,
1294611,
1294643,
},
["Quasar tournoyant"] = {
1292273,
1294681,
1294750,
1294751,
},
["Vrille épineuse"] = {
1292274,
1297708,
1297710,
1297711,
1297720,
},
["Amas de champignons ressorts"] = {
1292275,
1297754,
1297755,
1297756,
1297757,
1297800,
},
["Ascenseur toxique"] = {
1292276,
1292544,
},
["Équilibre d’essence"] = {
1292277,
1297829,
1297831,
},
["Fire Aura - Boss Emote [DNT]"] = {
1292283,
},
["Capsule flottante"] = {
1292288,
},
["Bulle de résidus"] = {
1292290,
},
["Sac sans fond de Gebbo"] = {
1292291,
},
["[DNT] Reacting"] = {
1292294,
},
["Coquillage ultra-tranchant"] = {
1292299,
1308341,
},
["Totem de Torga fragile"] = {
1292300,
},
["Acquisition de lasso de contrôle mental"] = {
1292301,
},
["[DNT] Summon Reliquary"] = {
1292302,
1292335,
1292336,
},
["[DNT] Pot knock up"] = {
1292306,
},
["Écho de Jawae"] = {
1292313,
},
["Ramasser le bâton de la Veille de l’aigle"] = {
1292337,
},
["[DNT] Wake Up"] = {
1292341,
},
["Green Rocket Mount [PH]"] = {
1292342,
},
["Fusée de feu d’artifice X-TREME de Baille-Fonds"] = {
1292344,
},
["Pink Rocket Mount [PH]"] = {
1292345,
},
["Ramasser le brasero de la Flamme abandonnée"] = {
1292347,
},
["Ramasser la couronne des Sept créances"] = {
1292351,
},
["Contrôle mental de dévoreur – Lasso"] = {
1292354,
1292355,
},
["Dérivalène solembrase"] = {
1292356,
},
["Ramasser les os de l’Aiguillage"] = {
1292359,
},
["[DNT] Force Cast Tap List"] = {
1292362,
},
["Ramasser la lame du Reflet de Zan’jali"] = {
1292364,
},
["Tok Tok, qui est là ?"] = {
1292366,
},
["[DNT] Time of Day - Sunset"] = {
1292370,
},
["[DNT] Time of Day - Sunrise"] = {
1292371,
},
["[DNT] Time of Day - Noon"] = {
1292372,
},
["[DNT] Time of Day - Revert"] = {
1292373,
},
["Regard malfaisant"] = {
1292388,
1292752,
1292758,
1292761,
1292764,
1294682,
},
["[DNT] 12.1 Delves - Season 2 - Renown - 01 - Reward Rank 1 - Decor"] = {
1292393,
},
["Contrôle de dévoreur"] = {
1292408,
},
["Écume toxique"] = {
1292427,
1292454,
1292457,
},
["Ruée de la mort"] = {
1292428,
1292429,
1292430,
1292431,
1292469,
1292529,
1292549,
1292550,
},
["Piétinement primaire"] = {
1292435,
1292437,
},
["[DNT] Boss Kill"] = {
1292438,
},
["Dévoration de dépouille"] = {
1292442,
1292479,
1292483,
},
["[DNT] Relic At Altar"] = {
1292444,
},
["[DNT] Ping Bunny"] = {
1292455,
},
["Ensemble : munitions de tireuse d’élite"] = {
1292477,
},
["12.0.7 Showdowns - Naigtal - WQ - Simple - 002 - Ethereal Gun"] = {
1292478,
},
["Pluie vaporeuse"] = {
1292480,
1292481,
1292484,
1292485,
},
["Impact du tir"] = {
1292488,
},
["Poisson infect"] = {
1292490,
1296535,
1296872,
},
["[DNT] Erupt"] = {
1292492,
},
["Détecteur de poissons"] = {
1292494,
1295448,
},
["Lance antique"] = {
1292500,
1292501,
1292502,
1292504,
1292530,
},
["Tripes figées"] = {
1292505,
1292552,
1306922,
1306925,
},
["Rugissement vengeur"] = {
1292507,
},
["Hélice du Vide"] = {
1292509,
1292510,
1292511,
1292512,
},
["[DNT] Corpse Explosion - Countdown"] = {
1292513,
},
["Aura d’étincelle du chaos"] = {
1292516,
},
["[DNT] Vehicle Entrance"] = {
1292520,
},
["[DNT] Create Acid Pool"] = {
1292527,
},
["Ruée de flétrissement"] = {
1292534,
1292537,
},
["Examiner la pile de maléfices"] = {
1292538,
},
["[DNT] Hex Pile Knock Over"] = {
1292542,
},
["Ghostly Ritual Circle Area Trigger Visual [DNT]"] = {
1292551,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff - Crashing Damage"] = {
1292555,
},
["Miasme psychotrope"] = {
1292557,
},
["[DNT] Player Inside WMO - Corpse Catcher"] = {
1292559,
1292561,
},
["Spores de Naigtal"] = {
1292563,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff - Heavy Damage"] = {
1292565,
},
["Flèche de bourrasque de sable"] = {
1292582,
1292585,
1292623,
},
["Rupture de contrôle mental"] = {
1292584,
},
["[DNT] Template - Studying"] = {
1292586,
},
["[DNT] Hex Pile Knocked Over"] = {
1292589,
},
["Cosmétique – invisible"] = {
1292595,
1293855,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff - Damage"] = {
1292599,
},
["Object Vehicle - Despawn on Exit [DNT]"] = {
1292600,
},
["12.0.7 Showdowns - Naigtal - Skiff Routes - Bombing Run Crash"] = {
1292620,
},
["12.0.7 Showdowns - Naigtal - Skiff Routes - Bombing Run Splash"] = {
1292624,
},
["Chargement de l’inventaire"] = {
1292631,
},
["[DNT] Active Participant Check"] = {
1292640,
},
["[DNT] Is Active Participant"] = {
1292641,
},
["Acide dans les veines"] = {
1292642,
},
["Lien sacrificiel"] = {
1292643,
},
["Protection des Med’jai"] = {
1292645,
1292664,
},
["[DNT] Safe Zone"] = {
1292646,
1293535,
1309832,
},
["Oubliez ça."] = {
1292658,
},
["[DNT] Ping Shrine"] = {
1292660,
},
["Tirer très fort"] = {
1292661,
},
["Balayage nécrotique"] = {
1292665,
1292666,
},
["[DNT] Heal Nearest Enemy - 2"] = {
1292667,
},
["Esprit de Tok’jara"] = {
1292668,
},
["[DNT] Is Active Participant - Cancel Aura"] = {
1292671,
},
["[DNT] Heal Ally"] = {
1292672,
},
["[DNT] Heal Nearest Enemy - 1"] = {
1292673,
},
["[DNT] PushLoot + Cancel Participation Aura"] = {
1292676,
1299108,
},
["Téléportation imminente"] = {
1292680,
},
["[DNT] Fear on Death"] = {
1292681,
},
["Fin terrifiante"] = {
1292682,
},
["Amorce de rage"] = {
1292689,
},
["Shaja Gives Vial [DNT]"] = {
1292693,
},
["Chaos enchanté"] = {
1292697,
},
["Propulsion arcanique"] = {
1292703,
},
["Pouls de métier"] = {
1292704,
},
["Flamme enchantée"] = {
1292740,
},
["Generic Blue - Transform Invisible, Uninteractable on Periodic Trigger (DNT)"] = {
1292741,
},
["Âme sans repos"] = {
1292744,
},
["Balayage de givre"] = {
1292747,
},
["Giclée toxique"] = {
1292755,
1292757,
1292767,
1292770,
1292772,
},
["Flaque de toxine"] = {
1292774,
},
["Influence corruptrice"] = {
1292776,
},
["Transformation d’Epu"] = {
1292784,
},
["Transformation de Nema"] = {
1292785,
},
["Transformation de Gebbo"] = {
1292786,
},
["Epu vaincue"] = {
1292787,
},
["Gebbo vaincu"] = {
1292789,
},
["Nema vaincu"] = {
1292790,
},
["Flamme de glace"] = {
1292795,
},
["Flammes effrayantes"] = {
1292796,
},
["[DNT] 12.0.7 Event - Prop Hunt - Tutorial - Seeker"] = {
1292801,
},
["[DNT] Destroy Crab Tomalley"] = {
1292802,
},
["Bénédiction de Shaja"] = {
1292803,
1302381,
},
["Éclosion de l’œuf"] = {
1292805,
},
["[DNT] Sky is Falling - 2"] = {
1292808,
},
["Effondrement du ciel"] = {
1292809,
},
["Enfouissement fracasse-glace"] = {
1292816,
1292818,
1292826,
},
["[DNT] Sky is Falling - 1"] = {
1292819,
},
["[DNT] Sky is Falling - Aura"] = {
1292821,
},
["Carapace antivenin"] = {
1292822,
1292846,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff"] = {
1292825,
},
["[DNT] Obliteration Spheres - Damage Aura"] = {
1292827,
},
["[DNT] Rift Vortex - Effect Aura"] = {
1292830,
},
["Vortex de faille"] = {
1292831,
},
["[DNT] Obliteration Spheres - 2"] = {
1292837,
},
["[DNT] Obliteration Spheres - 1"] = {
1292839,
},
["[DNT] Obliteration Spheres - Aura"] = {
1292840,
},
["Bolas lestées"] = {
1292841,
1293095,
1293417,
1293419,
},
["Toxine givrante"] = {
1292842,
1292843,
1292844,
},
["Placement d’ancre de focalisation"] = {
1292845,
},
["Piège à mâchoires acéré"] = {
1292848,
1292901,
1292903,
1293374,
1293406,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff - Enable ExtraAbilities"] = {
1292849,
},
["[DNT] Command Snakeoids"] = {
1292850,
},
["Invocation d’ailesprit"] = {
1292852,
},
["Crocs cristallins"] = {
1292853,
1292870,
},
["[DNT] Anchor Credit"] = {
1292854,
1292855,
1292856,
1293034,
},
["[DNT] Rift Vortex - 1"] = {
1292859,
},
["Connexion d’ancres de focalisation"] = {
1292860,
},
["[DNT] Rift Vortex - 2"] = {
1292861,
},
["[DNT] Rift Vortex - Aura"] = {
1292862,
},
["Chute spirituelle"] = {
1292863,
1305692,
},
["Ectolenteur"] = {
1292867,
},
["Esprit instable"] = {
1292869,
},
["Connexion ancrée"] = {
1292872,
1292877,
1292878,
1293037,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff - Camera Scene - Waiting to Launch"] = {
1292873,
},
["Mouillage"] = {
1292875,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff - Countdown - Nearby"] = {
1292876,
},
["12.0.7 Showdowns - Naigtal - Skiff - On Bombing Run"] = {
1292882,
},
["[DNT] Range Increase"] = {
1292884,
},
["12.0.7 Showdowns - Naigtal - Skiff - Show Health DISABLED"] = {
1292886,
},
["Porte ancrée"] = {
1292888,
},
["Forage foudroyant"] = {
1292889,
1292890,
1293004,
},
["Contrôle du venin"] = {
1292892,
},
["Pièges à âmes"] = {
1292905,
1293042,
1293104,
},
["Transformation de personnage-joueur"] = {
1292909,
},
["Déferlement de krolusks"] = {
1292990,
},
["Sable grouillant"] = {
1292992,
1292993,
},
["Contrat négociable"] = {
1292996,
},
["[DNT] Jump Back 4 yd"] = {
1293009,
},
["[DNT] Summon Decoy"] = {
1293016,
},
["Révélation du Vide"] = {
1293017,
},
["Pluie sssacrificielle d’Ula’tek"] = {
1293018,
1293322,
},
["Dévoreur sous contrôle"] = {
1293019,
},
["Piège morbide"] = {
1293025,
},
["Corpse Trap - Visual"] = {
1293026,
},
["Transpsort"] = {
1293029,
},
["[DNT] Decoy You"] = {
1293032,
},
["Déluge de tourments"] = {
1293043,
1293191,
},
["[DNT] Corpse Trap - 1"] = {
1293047,
1293081,
},
["Serpent-tempête"] = {
1293048,
1296887,
1296895,
1296897,
1296899,
},
["Esprit de rébellion"] = {
1293052,
1293053,
1293055,
},
["Bombe stimulante"] = {
1293054,
1293056,
1293060,
1293094,
1293099,
1293116,
},
["Âme rachetée"] = {
1293058,
},
["[DNT] Port to Transit Platform"] = {
1293061,
1293062,
1293089,
1293090,
},
["[DNT Dripping Water"] = {
1293064,
},
["[DNT] Waiting for Pick-Up"] = {
1293065,
},
["Clairvoyance du Vide"] = {
1293066,
},
["[DNT] Channeling Wax Cauldron"] = {
1293086,
},
["Capsule de résidus"] = {
1293097,
},
["Activer les pièges à âmes"] = {
1293114,
},
["Porter la lame du Reflet de Zan’jali"] = {
1293120,
},
["Saltation"] = {
1293122,
},
["Étripeur caudal"] = {
1293123,
1298559,
1298726,
1298727,
1304527,
},
["[DNT] Clear Voidspire"] = {
1293124,
1294168,
1295592,
},
["Appel de l’orage du serpent"] = {
1293131,
1310396,
1310402,
},
["Fiole sanguine"] = {
1293135,
1293138,
},
["Paquet de bataillon d’écus de l’aube héroïques"] = {
1293136,
},
["Paquet de bataillon d’écus de l’aube de champion"] = {
1293139,
1309602,
},
["Paquet de bataillon d’écus de l’aube de vétéran"] = {
1293143,
},
["12.0.7 Week 4 Timer Widget (DNT)"] = {
1293152,
},
["Suffusion venimeuse"] = {
1293170,
},
["Âme – Dissolution"] = {
1293186,
},
["Orbes de gangrefeu"] = {
1293187,
},
["[DNT] Push Out Visual"] = {
1293192,
},
["Porter la hache de Shadra’kor"] = {
1293193,
},
["Porter le bâton de la Veille de l’aigle"] = {
1293195,
},
["Liens d’éveil"] = {
1293197,
1298715,
},
["Porter le brasero de la Flamme abandonnée"] = {
1293200,
},
["Porter les os d’Aiguillage"] = {
1293201,
},
["Porter la couronne des Sept créances"] = {
1293202,
},
["Chute lointaine"] = {
1293203,
1293205,
},
["Profondeurs avides"] = {
1293212,
1293214,
1300470,
1300508,
},
["Saisie d’âme"] = {
1293213,
1295090,
1295091,
1295093,
},
["Démêlage de la protection magique"] = {
1293215,
1293364,
1293367,
},
["Orbes d’Ula’tek"] = {
1293216,
},
["Vortex d’enlèvement"] = {
1293217,
1293219,
1293220,
1293226,
1293328,
},
["Combiner les ingrédients"] = {
1293231,
},
["[DNT] Kill Credit - Destroy Ethereal Tools"] = {
1293234,
},
["[DNT] Destroy Harvester Machine"] = {
1293237,
},
["Barrage dévorant"] = {
1293243,
},
["Vague d’angoisse"] = {
1293245,
1293250,
1293252,
1293253,
1293255,
1293269,
1293270,
1293271,
1293273,
1293275,
1293276,
1293281,
1293289,
1293291,
},
["12.1 Delves - TwilightsBlade01 - V04 - Boss: Ping"] = {
1293246,
},
["[DNT] Ula'tek Wind Serpents"] = {
1293272,
},
["Émanation régénératrice"] = {
1293274,
1293280,
},
["[DNT] Candle Yank Warning"] = {
1293279,
},
["[DNT] Bonus Event Eligible Aura"] = {
1293290,
},
["Bourb’atath"] = {
1293301,
},
["Nœud de serpents tortueux"] = {
1293304,
},
["Pensées confuses"] = {
1293307,
1314082,
},
["Crochepierre torsadée"] = {
1293311,
1295491,
},
["Venin de renforcement"] = {
1293316,
},
["Bannière de guerre amani en lambeaux"] = {
1293326,
1295725,
1295770,
},
["Vive neige"] = {
1293335,
},
["Expérience infâme"] = {
1293338,
1293339,
1293391,
1299685,
},
["Représailles tourmentées"] = {
1293343,
},
["Contagion résiduelle"] = {
1293344,
},
["Perce du Vide"] = {
1293348,
1293895,
1293915,
1293917,
},
["[DNT] Drop Any Relic"] = {
1293350,
},
["Changer"] = {
1293357,
},
["[DNT] Kill Credit: Hatch Egg"] = {
1293360,
},
["Suicide instantané – Poison"] = {
1293365,
},
["Vigueur venimeuse"] = {
1293366,
},
["[DNT] Wave of Anguish - Aura"] = {
1293372,
},
["[DNT] Scale"] = {
1293376,
},
["[DNT] Voided Venom"] = {
1293377,
1293900,
},
["Dans la maison"] = {
1293382,
},
["[DNT] Visibility Booster"] = {
1293384,
},
["Entonnoir à poison"] = {
1293408,
},
["Override Display (DNT)"] = {
1293413,
},
["(DNT) Override"] = {
1293416,
},
["Rituel d’évolution"] = {
1293420,
},
["[DNT] Evolution Ritual"] = {
1293428,
1316719,
1316721,
},
["À la barre !"] = {
1293430,
},
["Invocation de Tokka"] = {
1293431,
},
["Pas impossible"] = {
1293434,
1293452,
1319700,
},
["[DNT] Port to Cave"] = {
1293435,
1293436,
},
["Boule de feu viciée"] = {
1293437,
},
["[DNT] Port to Transit Hub"] = {
1293438,
1293439,
},
["Lapin’atath"] = {
1293456,
},
["Déprédation de bourreau"] = {
1293457,
},
["Ouverture de chambre forte"] = {
1293463,
},
["Coup d’envoi"] = {
1293466,
1293469,
},
["Don de l’Au-delà"] = {
1293468,
},
["Compagnie de Zul’jarra"] = {
1293470,
1300158,
},
["Invocation de Thaze’ala"] = {
1293471,
},
["12.1 Ula'tek - Warrior - Guardian - Thaze'ala - OnSpawn [DNT]"] = {
1293474,
},
["Libération de charge"] = {
1293475,
},
["[DNT] Despawn Spell"] = {
1293488,
},
["[DNT] Energy to 100 (60s)"] = {
1293490,
},
["Imprégnation d’essence hal’hadar"] = {
1293498,
},
["Ka’bull"] = {
1293499,
1293503,
1293504,
},
["[DNT] Fused Vitality"] = {
1293502,
},
["Lame arcanique"] = {
1293508,
},
["Fracture mystique"] = {
1293511,
},
["Barrage chaotique"] = {
1293519,
1293520,
1293528,
1293529,
},
["Arcane Beam Generic - [DNT]"] = {
1293531,
},
["Procession"] = {
1293533,
},
["Protection de parleflamme"] = {
1293534,
},
["Coup de tête-ballon"] = {
1293541,
1295252,
1295257,
1297411,
1297412,
1297415,
1297424,
},
["[DNT] Well Visual"] = {
1293547,
},
["Balayage entropique"] = {
1293550,
1293551,
},
["Ténèbres débordantes"] = {
1293564,
},
["[DNT] Spawn Event"] = {
1293570,
},
["[DNT] Standing In Fishing Spot"] = {
1293572,
},
["Activateur de Désigner pour mourir"] = {
1293579,
},
["[DNT] AreaTrigger Hit"] = {
1293580,
},
["[DNT] Grub Hit"] = {
1293581,
},
["[DNT] Worm Hit"] = {
1293585,
},
["Prendre le canoë renforcé d’Encrequeue"] = {
1293587,
1293590,
},
["[DNT] Abyss Angler - Reward - Scaling"] = {
1293593,
},
["[DNT] Ride Aura"] = {
1293596,
},
["Surbrillance de Lancer destructeur"] = {
1293603,
},
["Surbrillance de Lancer fracassant"] = {
1293610,
},
["[DNT] Fel Grub Spawn Aura"] = {
1293622,
},
["Esprit inspiré"] = {
1293623,
},
["[DNT] Murloc Wave Normal"] = {
1293626,
},
["[DNT] Murloc Wave World"] = {
1293678,
},
["[DNT] Kill Credit: Find Hatchling"] = {
1293679,
},
["Attraper la mèche"] = {
1293680,
},
["[DNT] Freed Candle Channel"] = {
1293683,
},
["[DNT] Floating Candle Visuals"] = {
1293684,
},
["Faux-semblants"] = {
1293691,
1293707,
},
["12.1 Delves - TwilightsBlade01 - V04 - Bottomless Pit: Change State"] = {
1293702,
},
["[DNT] Void Stone"] = {
1293703,
},
["Immunité cyclique"] = {
1293713,
1293715,
1293716,
1293717,
1293721,
1293723,
1293725,
},
["Lien salvateur"] = {
1293731,
1293759,
},
["[DNT] Lifeline Connection"] = {
1293732,
},
["[DNT] Test Sound Massive - Large Stone"] = {
1293739,
},
["Écouter une autre histoire"] = {
1293744,
1293766,
1321550,
1321551,
1321552,
1321553,
1321554,
1327160,
1327176,
1327189,
1327192,
1327195,
1327197,
},
["Berceau venimeux"] = {
1293746,
},
["[DNT] Test Sound Massive - Medium Stone"] = {
1293747,
},
["[DNT] Test Sound Massive - Short Stone"] = {
1293748,
},
["Flot infect"] = {
1293749,
1294293,
1294599,
1294605,
1302964,
1302966,
},
["[DNT] Test Sound Massive - Scifi Rattle - Large"] = {
1293750,
},
["[DNT] Test Sound Massive - Scifi Rattle - Medium"] = {
1293751,
},
["[DNT]Arcane Rift Visual"] = {
1294325,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff - Bindsight"] = {
1293753,
},
["[DNT] Lifeline Rez"] = {
1293756,
},
["12.1 Delves - All - Ula'tek Poison Pool: Spawn Spell, Large, Tall"] = {
1293757,
},
["Dezi Throw Scrolls 01 - Periodic Trigger [DNT]"] = {
1293770,
},
["Dezi Throw Scrolls 02 - Missile [DNT]"] = {
1293773,
},
["[DNT] Test Sound Massive - Medium Wood"] = {
1293774,
},
["[DNT] Wake of the Darkwell Completion RP"] = {
1293778,
},
["[DNT] Candle Workshop Start Notification"] = {
1293780,
},
["12.0.7 Showdowns - Naigtal - WQ - Simple - 002 - Ethereal Gun Destroyed"] = {
1293791,
},
["Réparation de l’esquif"] = {
1293797,
},
["Toxine du Vide"] = {
1293824,
1294983,
1295046,
},
["Frappe du serpent"] = {
1293825,
1294982,
},
["[DNT] Remove Lifeline Connection"] = {
1293832,
},
["Œuf bercé par le venin"] = {
1293835,
},
["[DNT] Death World"] = {
1293837,
},
["Vie protégée"] = {
1293840,
},
["[DNT] Life Shielded Area Trigger"] = {
1293841,
},
["Passager indésirable"] = {
1293854,
},
["Rage languissante"] = {
1293863,
},
["Canoë bancal"] = {
1293869,
1294083,
},
["Lancer de graille"] = {
1293873,
},
["Bassin de renforcement"] = {
1293879,
},
["[DNT] Empowerment Area Trigger"] = {
1293884,
},
["[DNT] Exited Vehicle"] = {
1293890,
},
["[DNT] Aggro Pulse"] = {
1293892,
},
["12.1 Delves - Fungarians03 - V04 - T3: Target Aura"] = {
1293893,
},
["Lance protectrice de brise-sort"] = {
1293894,
},
["Difficulté"] = {
1293896,
},
["Niveau du monde – héroïque"] = {
1293898,
1295714,
},
["Niveau du monde – mythique"] = {
1293899,
1295715,
},
["12.1 Delves - Fungarians03 - V04 - Taxi: T3 Patrol A"] = {
1293903,
},
["Jumeau né du venin"] = {
1293910,
1293911,
1293925,
1294000,
},
["[DNT] Summon Canoe"] = {
1293912,
1294108,
1294113,
},
["[DNT] Emerge Aura"] = {
1293913,
},
["[DNT] Ping Players"] = {
1293914,
},
["12.1 Delves - Fungarians03 - V04 - T3 Taxi: Anim Replace"] = {
1293916,
},
["Concocter l’émétique de Dezi"] = {
1293933,
1293936,
},
["Eau de purification de Shaja"] = {
1293937,
},
["Purge de venin"] = {
1293939,
1294829,
1296183,
1296329,
1296336,
1308203,
},
["Récompense de l’énigme"] = {
1293943,
},
["Balance Points Mini-Game 07 - Kill Credit to Player Only [DNT]"] = {
1293944,
},
["Ajouter du venin à gauche"] = {
1293951,
},
["Ajouter du venin au milieu"] = {
1293952,
},
["Ajouter du venin à droite"] = {
1293953,
},
["Écrasement de l’abîme"] = {
1293959,
1293981,
},
["Onde de choc meurtrière"] = {
1293960,
},
["Cascade flétrissante"] = {
1293974,
1293975,
1293976,
1293977,
},
["Toxine expérimentale"] = {
1293983,
1293985,
1294197,
},
["[DNT] Candle Shutdown Ping"] = {
1293984,
},
["Fureur d’Ula’tek"] = {
1293992,
},
["[DNT] Waves of Anguish - Delay"] = {
1293993,
},
["[DNT] Waves of Anguish - Periodic"] = {
1293994,
},
["[DNT] Empowerment Tether - Delay"] = {
1293995,
},
["[DNT] Empowerment Tether - Periodic"] = {
1293996,
},
["[DNT] Creeping Rot - Delay"] = {
1293997,
},
["[DNT] Creeping Rot - Periodic"] = {
1293998,
},
["Rage vorace"] = {
1294002,
},
["Morts rituelles"] = {
1294015,
},
["Tauren Male Mask - Kid Visual"] = {
1294016,
},
["[DNT] Ping Players - Aura"] = {
1294024,
},
["[DNT] Entry - Player Choice, Abundant Run x1 Cover"] = {
1294027,
},
["[DNT] Remove Powers and Inventory"] = {
1294038,
},
["[DNT] Item Create"] = {
1294042,
},
["NPC Juggle Torch (Juggling) - until canceled"] = {
1294044,
},
["Explosion de processeur fongique"] = {
1294049,
},
["Vagues de lamentations"] = {
1294050,
1294394,
1294467,
1294469,
},
["[DNT] Empowerment Tether - Summon"] = {
1294052,
},
["Marche spirituelle"] = {
1294059,
1294101,
1294123,
},
["Boîte à butin de sha"] = {
1294060,
},
["[DNT] Sky is Falling - Delay"] = {
1294061,
},
["[DNT] Brazier Aura"] = {
1294069,
1294158,
},
["Ghostly Circle Area Trigger Visual [DNT]"] = {
1294079,
},
["[DNT] Waves of Anguish - Random Locator"] = {
1294085,
},
["12.0.7 Showdowns - Naigtal - Skiff - Rider - Up Top"] = {
1294090,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun - Fire Top - Bomb"] = {
1294091,
},
["Protection contre le venin"] = {
1294093,
1294117,
1294160,
1295264,
},
["[DNT] Sound - Test - RTPC - Player Altitude - Activate Sound Kit"] = {
1294096,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun - Fire - Bomb"] = {
1294097,
},
["[DNT] Creeping Rot - Random Locator"] = {
1294098,
},
["Guardian: Baraat The Longshot (DNT)"] = {
1294100,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun - Bomb - Fire Impact"] = {
1294102,
},
["Baraat le Long-Tireur"] = {
1294103,
},
["Jeune dragonnet du Nexus"] = {
1294114,
},
["Grouilleur craquépine"] = {
1294115,
},
["Emetic Administered - Medic La'una Vomits [DNT]"] = {
1294118,
},
["Proto-dragonnet émeraude"] = {
1294125,
},
["Écureuil infecté"] = {
1294126,
},
["Lapin"] = {
1294130,
},
["Bigorneau rapana"] = {
1294131,
},
["Rat givrepoil"] = {
1294132,
},
["Minuscule tornade"] = {
1294133,
},
["Œil arcanique"] = {
1294137,
},
["[DNT] Brazier Aura 5 Count"] = {
1294139,
},
["Crabe empereur"] = {
1294141,
},
["[DNT] Brazier Aura 10 Count"] = {
1294142,
},
["Avorton de Kun-Lai"] = {
1294162,
},
["Sobering Elixir 02 - Kill Credit to Player Only [DNT]"] = {
1294166,
},
["Élixir dégrisant"] = {
1294170,
},
["Alchimie oubliée"] = {
1294172,
},
["Retirer les toiles d’araignées"] = {
1294176,
},
["Volée d’immolation"] = {
1294179,
1294201,
1294202,
1294291,
1294345,
},
["[DNT] Brazier Aura Trigger"] = {
1294181,
},
["[DNT] Naigtal Fungal Spores VFX"] = {
1294193,
},
["Embrasement de volée d’immolation"] = {
1294205,
},
["Étincelle des marées"] = {
1294209,
1305974,
},
["Serpents volants"] = {
1294214,
1294215,
},
["Exorcisme de corruption"] = {
1294216,
},
["[DNT] Ghostly"] = {
1294224,
1310097,
},
["[DNT] Ghostly Slime Puddle"] = {
1294227,
},
["Sang de Sszorak"] = {
1294235,
},
["Rage de Sszorak"] = {
1294237,
},
["Mélange de Vashnik"] = {
1294244,
1294250,
1294251,
},
["Propulsion d’ailesprit"] = {
1294245,
1305697,
},
["[DNT] Nascent Objectives Passed"] = {
1294249,
},
["[DNT] Exit Stairs Attained"] = {
1294257,
},
["Ordre de mort"] = {
1294261,
1294264,
},
["[DNT] Nascent Event Cleanup"] = {
1294262,
},
["[DNT] Crypt Exit"] = {
1294267,
},
["[DNT] Brazier Aura 50 Count"] = {
1294278,
},
["Sombre atteinte"] = {
1294279,
1294282,
},
["Charme guidesprit"] = {
1294286,
1294287,
},
["Canalisation cosmétique de soins"] = {
1294294,
},
["Bile sanguine"] = {
1294296,
1294298,
1294304,
1294306,
1294318,
1294320,
1295951,
},
["Placement de relique"] = {
1294309,
},
["[DNT] Collect Full_Layout_BloodElf_Prefab_S02 Room"] = {
1294317,
},
["Particule d’investigation omniale"] = {
1294322,
},
["Greffe de moelle chirale"] = {
1294323,
1316938,
},
["Oculus de quête d’impulsion"] = {
1294326,
1296971,
},
["Sifflet en os ophidien"] = {
1294327,
1296883,
1296888,
1296890,
1306743,
1306744,
},
["Venin déchire-esprit"] = {
1294328,
1297051,
1297099,
1297103,
1297145,
},
["Effigie de fidèle d’Ula’tek"] = {
1294329,
},
["Transfusion toxique"] = {
1294333,
1296737,
1296742,
},
["[DNT]Void Infusion"] = {
1294337,
},
["Bile noircie"] = {
1294346,
1294355,
1294359,
1294553,
1294555,
1295949,
},
["Récupérer un sanctuaire d’Akil’zon, Loa de la victoire"] = {
1294349,
},
["Récupérer un socle décoratif amani"] = {
1294364,
},
["Récupérer une borne amani"] = {
1294367,
},
["Récupérer un tapis troll des forêts tissé"] = {
1294369,
},
["Récupérer une tablette de roman d’amour torride"] = {
1294371,
},
["Récupérer une cheville de construction amani"] = {
1294373,
},
["Récupérer une clôture trolle des forêts"] = {
1294375,
},
["Récupérer un piquet troll des forêts"] = {
1294378,
},
["Récupérer un bol à punch de féticheur"] = {
1294388,
},
["Récupérer un sanctuaire de Nalorakk, Loa de la guerre"] = {
1294396,
},
["Récupérer un sanctuaire de Jan’alai, Loa du feu"] = {
1294400,
},
["Récupérer un sanctuaire d’Halazzi, Loa de la chasse"] = {
1294403,
},
["Afficher/masquer le score"] = {
1294424,
},
["Éclaboussure septique"] = {
1294432,
1305637,
1305641,
1306129,
1306232,
1306235,
},
["Destruction de la plateforme centrale"] = {
1294433,
1294434,
1300532,
1301513,
1307268,
1307521,
1312399,
1312411,
},
["Attaquez le pot !"] = {
1294435,
1294436,
},
["[DNT] Sound - Test - RTPC - Test Dungeon Aura - Activate Aura on Player (No Visual)"] = {
1294437,
},
["[DNT] Sound - Test - RTPC - Player Has Test Dungeon Aura - Activate Sound Kit"] = {
1294438,
},
["12.1 Delves - All - Ula'tek Poison Pool - Spawn Spell: Small, Tall"] = {
1294439,
},
["Tempête de spores"] = {
1294464,
},
["[DNT] Vehicle Exit Spell"] = {
1294473,
},
["Fledgling Corpseburster 01 - Summon [DNT]"] = {
1294474,
},
["Ordre épidémique"] = {
1294478,
1294480,
1300330,
},
["Suivi de corruption contenue"] = {
1294479,
},
["[DNT] Vehicle Spawn Spell"] = {
1294484,
1294485,
},
["[DNT] Showdowns - Val - Start Conversation with Umbrawarden"] = {
1294486,
1299159,
1299160,
},
["[DNT] Lost Teleport"] = {
1294492,
1294505,
1294506,
1294507,
1294512,
1294526,
1294528,
1294554,
1299630,
},
["[DNT] Knockdown Blocker"] = {
1294495,
},
["DNT 12.0.5 Event - Prop Hunt - Seeking - Ability - 2 - Dispel Magic - NEW TEST Impact"] = {
1294521,
1294627,
},
["[DNT] Kill Automaton"] = {
1294522,
},
["[PH] Spirit Vission"] = {
1294532,
},
["Accélération flamboyante"] = {
1294539,
1294540,
1294542,
1294547,
},
["Auto-étourdissement éternel"] = {
1294541,
},
["Ranimer l’esprit"] = {
1294556,
1294558,
1294559,
1294560,
},
["Sifflement perçant"] = {
1294557,
},
["Création de parchemin de soins"] = {
1294564,
},
["Tirs paralysants"] = {
1294567,
1294568,
1294569,
1294570,
1307269,
},
["Bifrappe"] = {
1294571,
1294572,
1302194,
},
["[DNT] Wick Pickup Highlight"] = {
1294576,
},
["[DNT] Carrying pot pile visual"] = {
1294577,
},
["[DNT] Dragging wick pile"] = {
1294578,
},
["[DNT] wick pile summon"] = {
1294579,
},
["[DNT] wick pile charge"] = {
1294580,
1312425,
},
["[DNT] wick pile rope channel"] = {
1294581,
},
["[DNT] Endeavor - summon wax slime"] = {
1294583,
},
["[DNT] Repel waxball"] = {
1294584,
},
["[DNT] Endeavor - summon wax ball"] = {
1294589,
},
["[DNT] waxphere anim"] = {
1294590,
},
["[DNT] Wax sphere scale stacks"] = {
1294593,
},
["[DNT] Wax sphere moving periodic"] = {
1294594,
},
["[DNT] wax sphere remove stacks"] = {
1294595,
},
["[DNT] Wax ball expire"] = {
1294596,
},
["12.1 Delves - Mixed01 - V04 - Book: Interact, Vertical"] = {
1294597,
},
["[DNT] Ping Wax Sculptor: Arator [cost: 5]"] = {
1294600,
},
["[DNT] Ping Wax Sculptor: Weird Chicken [cost: 1]"] = {
1294603,
},
["[DNT] Ping Wax Sculptor: Cappy [cost: 3]"] = {
1294606,
},
["[DNT] Ping Wax Sculptor Special: Surprise [cost: 3]"] = {
1294608,
},
["Cavitation de la réalité"] = {
1294612,
},
["Ula’tripes"] = {
1294614,
},
["Monstruosité indicible"] = {
1294616,
},
["Ruine accablante"] = {
1294618,
1294621,
1294623,
},
["[DNT] Grant Corruption Reward"] = {
1294619,
1301830,
1301831,
1301832,
},
["12.1 Delves - Mixed01 - V04 - Skitterfly: Spell Visual"] = {
1294632,
},
["Vague de poison"] = {
1294637,
},
["Annihilation en marche"] = {
1294639,
1294641,
},
["[DNT]Arcane Rift"] = {
1294647,
},
["Surfeur d’étoiles de vidomancie"] = {
1294648,
},
["Vague de venin"] = {
1294654,
},
["[DNT] Capture Point Stacks"] = {
1294657,
1300081,
},
["[DNT] 12.1 Sound - RTPC - Activate Aura on Player (No Visual)"] = {
1294658,
},
["[DNT] Remove Capture Point Stacks"] = {
1294659,
1300080,
},
["[DNT] Capture Point Stacks - Cover"] = {
1294662,
1300071,
},
["Exossature néantine forge-néant"] = {
1294663,
},
["12.1 Delves - Mixed01 - V04 - T3 Regurgitate: Summon"] = {
1294664,
},
["12.1 Delves - Mixed01 - V04 - T3 Regurgitate: Targeting"] = {
1294667,
},
["[PH] Horse with Hat"] = {
1294677,
},
["Vipère chancrécaille"] = {
1294685,
1294686,
1294687,
1305907,
1306349,
1313154,
},
["Aura de leurre"] = {
1294691,
},
["Récupérer la salle d’exposition de Lune-d’Argent"] = {
1294698,
},
["Récupérer le petit bureau de Lune-d’Argent"] = {
1294699,
},
["Récupérer l’armurerie de Lune-d’Argent"] = {
1294700,
},
["Récupérer le bureau spacieux de Lune-d’Argent"] = {
1294701,
},
["Récupérer le grand hall de Hurlevent"] = {
1294702,
},
["Récupérer la salle d’exposition de Hurlevent"] = {
1294704,
},
["Récupérer l’armurerie de Hurlevent"] = {
1294705,
},
["Récupérer la salle de réunion de Bel’ameth"] = {
1294706,
},
["Récupérer la salle de théâtre de Bel’ameth"] = {
1294707,
},
["Récupérer la salle du temple de Bel’ameth"] = {
1294708,
},
["Récupérer la chambre en enfilade de Bel’ameth"] = {
1294709,
},
["Récupérer la salle du conseil d’Orgrimmar"] = {
1294712,
},
["Récupérer la salle de théâtre d’Orgrimmar"] = {
1294713,
},
["Récupérer la salle du puits de pierre d’Orgrimmar"] = {
1294715,
},
["Récupérer la salle d’exposition d’Orgrimmar"] = {
1294717,
},
["Chancre cadavérique"] = {
1294729,
1296439,
1296453,
1307939,
},
["Individu hal’hadar piégé"] = {
1294733,
},
["Créature piégée"] = {
1294734,
},
["Personnage-joueur piégé"] = {
1294735,
},
["Déployable"] = {
1294741,
},
["Vent inflexible du roi"] = {
1294744,
1294745,
1295275,
},
["Malédiction de la plaie"] = {
1294746,
1294747,
1294941,
},
["[DNT] Ping Wax Sculptor: Junk Pile [cost: 1]"] = {
1294748,
},
["[DNT] Capture Point Aura"] = {
1294749,
1300053,
},
["Credit Aura (DNT)"] = {
1294753,
},
["[DNT] Capture Point Done"] = {
1294755,
1300084,
},
["Imprégnation venimeuse"] = {
1294756,
},
["Frénésie venimeuse"] = {
1294762,
1294764,
},
["Busard des terres Ingrates"] = {
1294767,
},
["Generic: Interact"] = {
1294772,
},
["Essaim grondant"] = {
1294775,
},
["[DNT]Warlock Visual"] = {
1294781,
},
["12.1 Delves - Mixed01 - V04 - Book: Interact, Horizontal"] = {
1294783,
},
["Pétrification cristalline"] = {
1294784,
1294805,
1294807,
1294821,
},
["[DNT] Spawn Visual"] = {
1294787,
},
["[DNT] Kill Credit - North"] = {
1294790,
},
["[DNT] Kill Credit - East"] = {
1294791,
},
["[DNT] Kill Credit - South"] = {
1294792,
},
["[DNT] Kill Credit - West"] = {
1294793,
},
["Gaz venimeux"] = {
1294797,
},
["Spores concentrées"] = {
1294801,
},
["12.0.7 Showdowns - Naigtal - Skiff - Enter Phase DISABLED"] = {
1294814,
},
["Skiff Rider Aura - Gun / Repair"] = {
1294817,
},
["Heurt souillé"] = {
1294824,
1294827,
1294834,
1294854,
},
["Détonation souillée"] = {
1294836,
},
["Bulle de piège de stase"] = {
1294842,
},
["Crochets corrosifs"] = {
1294845,
},
["Échos angoissés"] = {
1294846,
},
["Invoquer le mutagéniteur menaçant"] = {
1294847,
},
["Griffe algide"] = {
1294850,
1294851,
1294852,
},
["Évoquer le mutagéniteur menaçant"] = {
1294853,
},
["Provocation dévalorisante"] = {
1294855,
1295117,
},
["Onde de choc galactique"] = {
1294858,
1294951,
},
["Cri retentissant"] = {
1294861,
},
["Egg Kill Credit [DNT]"] = {
1294863,
},
["Cosmetic - Small Squish [DNT]"] = {
1294865,
},
["Marées infinies"] = {
1294867,
1294869,
1295086,
},
["Terre marquée par la corruption"] = {
1294868,
1294870,
},
["Tortue de guerre"] = {
1294871,
1295008,
1295011,
1299027,
1299036,
1299051,
1299058,
1299060,
1299105,
1299106,
},
["[DNT] TEST - Quest Reward Treasure"] = {
1294879,
},
["Création de parchemin de soins, deuxième tentative"] = {
1294885,
},
["Éveil du Crépuscule"] = {
1294886,
},
["Skiff Rider Aura - Bomb"] = {
1294891,
},
["Temple Collapse Cosmetic"] = {
1294899,
1294906,
1294919,
},
["Exterminateur d’infestation de Ruma"] = {
1294901,
1295253,
},
["Angoisse arcanique"] = {
1294902,
},
["Lance-carquefeu"] = {
1294904,
1294908,
1295182,
},
["Prouesse hors pair"] = {
1294905,
},
["Écroulement de débris"] = {
1294923,
},
["Ration copieuse"] = {
1294926,
1297381,
},
["Flamme serpentine"] = {
1294933,
1295395,
1295700,
},
["Riposte hors pair"] = {
1294935,
},
["Plaie profonde"] = {
1294936,
},
["[DNT] First Recording"] = {
1294947,
},
["[DNT] Second Recording"] = {
1294948,
},
["[DNT] Third Recording"] = {
1294949,
},
["[DNT] Ping Target"] = {
1294956,
},
["Azta'rec Spawn [DNT]"] = {
1294959,
},
["12.1 Delves - TwilightsBlade01 - V04 - T3 Taxi: Anim Replace"] = {
1294960,
},
["Annihilation de tortue"] = {
1294962,
1294974,
},
["Extinction d’âme"] = {
1294963,
1294981,
1295045,
},
["Kill Credit x30 (DNT)"] = {
1294970,
},
["Barbotage"] = {
1294985,
},
["Armement récupéré"] = {
1294991,
},
["[DNT]RP Fel Channel"] = {
1294998,
},
["[DNT]  The Coiled Isle to Sanctum"] = {
1294999,
},
["[DNT] Sanctum to The Coiled Isle"] = {
1295001,
},
["[DNT]RP Fel Channel Fel Guard"] = {
1295007,
},
["Visuel d’explosion de batterie arcanique"] = {
1295018,
},
["Flagellation du Vide"] = {
1295019,
},
["Lourd fardeau"] = {
1295024,
},
["Éruption stygienne"] = {
1295025,
1295078,
1295261,
1295563,
},
["Azta’rec"] = {
1295038,
1295148,
},
["Cancel Conversations & Update Phase Shift [DNT]"] = {
1295044,
1308570,
1299300,
},
["Tourbillon virulent"] = {
1295055,
1295072,
1295073,
1295076,
},
["Rituel ancré"] = {
1295056,
},
["Clairvoyance des marées"] = {
1295057,
},
["Pierre marine de Mande-vagues"] = {
1295058,
},
["Cristal agité"] = {
1295061,
},
["[DNT] Summon Battery"] = {
1295075,
},
["Toxicité croissante"] = {
1295077,
},
["Infection explosive"] = {
1295082,
1295166,
1295173,
1295174,
1298815,
1299949,
},
["Infection siphonnante"] = {
1295083,
1295214,
1295224,
1295231,
1295244,
1295380,
1295382,
1295584,
1298816,
1299941,
},
["Vol fongique"] = {
1295087,
},
["[DNT] Void Channeling / Precast"] = {
1295088,
},
["[DNT] Bunny Aura"] = {
1295089,
},
["[DNT] Void Ground Indicator"] = {
1295098,
},
["Crachat concentré"] = {
1295099,
1295107,
},
["[DNT] Halduron Shoots Bow - Missile"] = {
1295108,
},
["Trait coagulé"] = {
1295113,
1295115,
},
["Antichambre sud"] = {
1295118,
},
["Essence rétablie"] = {
1295134,
1295164,
},
["Bouclier collectif"] = {
1295136,
},
["Récupérer un orbe précieux d’Azeroth"] = {
1295137,
},
["Récupérer une fierté de la Horde encadrée"] = {
1295142,
},
["Récupérer une fierté de l’Alliance encadrée"] = {
1295145,
},
["Lueur brillante"] = {
1295147,
},
["Exploratoire oublié"] = {
1295151,
},
["[DNT] Break Targeting + Uninteractible"] = {
1295154,
},
["Enchaînement de griffes"] = {
1295158,
},
["[DNT] Library Hallway"] = {
1295160,
},
["Prey Ghostly Cosmetic"] = {
1295172,
},
["Contrôle d’esprits"] = {
1295177,
1295178,
1295180,
},
["Fiole ignoble de venin volatil"] = {
1295179,
},
["[DNT] Boss Clickie"] = {
1295189,
1320757,
1320763,
1322056,
1325863,
},
["<DNT> Rock"] = {
1295199,
},
["Armure en étoffe"] = {
1295205,
},
["Ping Injured Soldiers [DNT]"] = {
1295206,
},
["Éclatement caustique"] = {
1295209,
},
["Récupérer une chaise longue de plage"] = {
1295210,
},
["[DNT] Moth Hunt Tracking Quest Display Counter"] = {
1295212,
},
["Create Alluring Nostrum (DNT)"] = {
1295215,
1295217,
},
["Create Liquid Luster (DNT)"] = {
1295216,
1295218,
},
["Crochet de malveillance ombreuse"] = {
1295219,
},
["Armures de cuir"] = {
1295220,
},
["Cottes de mailles"] = {
1295221,
},
["Armure de plaques"] = {
1295222,
},
["Bandage éthérien"] = {
1295239,
},
["[DNT] Teleport to Siege"] = {
1295241,
},
["Vapeur injectée de givre"] = {
1295248,
1295333,
1295564,
},
["[DNT] Teleport to Baine Scenario"] = {
1295249,
},
["Stirred Warrior (DNT)"] = {
1295251,
},
["At Advert (DNT)"] = {
1295254,
},
["Vapeur d’appétit du Vide"] = {
1295256,
1295336,
1295575,
},
["Vapeur de spores fongiques"] = {
1295262,
1295335,
},
["Réceptacle d’éveil"] = {
1295263,
1297630,
1297631,
1297632,
1306060,
1313131,
},
["Neutralisation du venin"] = {
1295265,
},
["Vapeur coupe-attaches"] = {
1295266,
1295332,
1295536,
1295552,
},
["Récupérer un arbre à frondes de plage"] = {
1295280,
},
["Récupérer un bassin de chute d’eau de plage"] = {
1295282,
},
["Récupérer un hublot des fonds de plage"] = {
1295284,
},
["Escape Rope [DNT]"] = {
1295291,
1310526,
},
["Corde d’évasion"] = {
1295292,
1295294,
1310528,
1310529,
},
["Générateur d’écran de mana"] = {
1295295,
1295337,
},
["Amplificateur d’onde de choc"] = {
1295296,
1295338,
},
["Plume d’ailesprit"] = {
1295297,
},
["Tête-ballon"] = {
1295299,
1295300,
1295302,
1305887,
1305888,
},
["[DNT] Pause Energy"] = {
1295306,
},
["[DNT] slime prisoner EAB"] = {
1295309,
},
["Résistez !"] = {
1295310,
},
["Balle hors-jeu"] = {
1295317,
1295320,
},
["[DNT]Pull-In Orb Immunity Aura"] = {
1295319,
},
["Garde-carapace de second"] = {
1295323,
1295328,
},
["[DNT] Spore Vehicle - Summon"] = {
1295334,
},
["[DNT] Spore Vehicle Creature Aura"] = {
1295339,
1295378,
1295379,
},
["[DNT] Shrink Aura"] = {
1295340,
},
["[DNT] Spore Knockback"] = {
1295352,
1295355,
},
["Spore pressée"] = {
1295372,
},
["Hurlement pestilentiel"] = {
1295388,
},
["[DNT] Spore Eject"] = {
1295391,
},
["[DNT] Exit Spore"] = {
1295394,
},
["Cornade septique"] = {
1295396,
},
["Frénésie territoriale"] = {
1295399,
},
["Pincement ultime !"] = {
1295402,
},
["Instinct anormal"] = {
1295403,
},
["Killi tacheté"] = {
1295404,
1295412,
},
["Tlhapi toxique"] = {
1295405,
1295413,
},
["Tête-de-serpent d’Ula’tek"] = {
1295406,
1295414,
},
["Poisson de vase sulfureux"] = {
1295407,
1295415,
},
["Dévoreur d’étoile vrillé"] = {
1295408,
1295416,
},
["Perciforme poisseux"] = {
1295409,
1295417,
},
["Poisson-globe pollué"] = {
1295410,
1295418,
},
["Grouille-chancre"] = {
1295411,
1295419,
},
["Île Annelée"] = {
1295420,
},
["Pêche venimeuse"] = {
1295421,
1306775,
},
["Pêche au temple"] = {
1295422,
1306779,
},
["Banc de goinfres torrentiel"] = {
1295423,
},
["Étoile de mer dorée"] = {
1295424,
1295425,
},
["Écorchement"] = {
1295426,
1295427,
},
["[DNT] Summon Wick"] = {
1295438,
},
["Utiliser le poisson"] = {
1295442,
},
["Entraînement par engrenage mod XII"] = {
1295443,
},
["Gangresang résistant"] = {
1295444,
1295445,
},
["Venin klaxide"] = {
1295446,
},
["Dard de klaxide givré"] = {
1295447,
},
["Présence malveillante"] = {
1295449,
1295450,
},
["Écrasement infernal"] = {
1295452,
1295453,
1295454,
1295455,
},
["Transport du solstice d’été"] = {
1295458,
1296289,
},
["Soulèvement galactique"] = {
1295460,
1295468,
},
["[DNT] Where Do I Go"] = {
1295461,
},
["Résidu galactique"] = {
1295465,
},
["Téléportation vers les Tarides"] = {
1295466,
1297706,
},
["Accélérant du Vide"] = {
1295475,
1295476,
1295477,
},
["[DNT] Fungus Spawn Aura - Anim"] = {
1295478,
},
["[DNT] Fungus Bloom Aura"] = {
1295479,
},
["[DNT] Wick Shutdown Ping"] = {
1295480,
},
["[DNT] Fungus Spawn Aura - Fungus"] = {
1295485,
},
["[DNT]Dark Prayer Fixate Cancel"] = {
1295486,
},
["Cage du Vide"] = {
1295496,
1303942,
},
["Couche boueuse"] = {
1295513,
},
["Récupérer un barbecue au charbon de plage"] = {
1295514,
},
["Récupérer un étal de marché tiki de plage"] = {
1295516,
},
["Récupérer une chaise rembourrée de plage"] = {
1295518,
},
["Récupérer une lanterne suspendue de plage"] = {
1295520,
},
["Récupérer un parasol en paille de plage"] = {
1295522,
},
["Récupérer un surf décoré de plage"] = {
1295524,
},
["Récupérer un totem tiki de Murloc de plage"] = {
1295526,
},
["Corne d’abondance amani"] = {
1295534,
1296432,
},
["Morsure envenimée"] = {
1295535,
},
["Suceur de sang"] = {
1295537,
1295546,
},
["[DNT] Void Corruption Aura"] = {
1295547,
},
["Rancune sanguinaire de Vashnik"] = {
1295553,
},
["Test – bouclier du cœur"] = {
1295557,
},
["Set Safe Loc"] = {
1295562,
1303210,
1319417,
},
["Déterrage de racine flétrie"] = {
1295573,
},
["Concentration d’Ula’tek"] = {
1295582,
},
["Écho angoissé"] = {
1295585,
1295586,
1301407,
1301500,
},
["[DNT] No Take Candle! [OLD VERSION]"] = {
1295587,
},
["Autopropulsion"] = {
1295593,
1295594,
},
["Sculpte-Vide"] = {
1295599,
},
["Frappe entravante"] = {
1295601,
},
["Bombardement nébuleux"] = {
1295602,
1295642,
1295645,
1295646,
1295648,
1295652,
},
["Frappe sinueuse"] = {
1295610,
1295619,
1295635,
},
["Exploration de labyrinthe active"] = {
1295616,
},
["Férocité de Sszorak"] = {
1295617,
1307356,
},
["Tombée du crépuscule"] = {
1295618,
1295624,
1295627,
},
["Salles du labyrinthe terminées"] = {
1295620,
},
["Perle de l’allégresse"] = {
1295623,
},
["Chaleur 2"] = {
1295625,
},
["Pas de distorsion"] = {
1295631,
1295634,
1295637,
},
["Idole du nexus hurlant"] = {
1295643,
},
["Carapateur aqir"] = {
1295644,
},
["Marque venimeuse"] = {
1295647,
},
["Trombe galvanisante"] = {
1295649,
},
["Masque antifongique"] = {
1295660,
1295686,
},
["Enchantement apaisant"] = {
1295662,
},
["Saccageaile aqir"] = {
1295663,
},
["Croc obscur"] = {
1295673,
},
["Venin frétillant"] = {
1295676,
1295679,
1295690,
1299185,
},
["Flèche grappin"] = {
1295677,
},
["[DNT] Pot Retaliate"] = {
1295680,
},
["Portail d’Azta’rec"] = {
1295693,
},
["Coup de tête vigoureux"] = {
1295699,
},
["Poison nocif"] = {
1295701,
},
["Bassin nocif"] = {
1295702,
},
["Grande entrée d’Azta’rec"] = {
1295708,
},
["Trouver des renseignements"] = {
1295709,
1301248,
},
["Éraflure venimeuse"] = {
1295710,
},
["Piratage de la console"] = {
1295712,
},
["Drain de 5 min"] = {
1295726,
},
["Sans couardise"] = {
1295729,
},
["[DNT] Screen Effect - Legion"] = {
1295746,
},
["[DNT] Screen Effect - Scourge"] = {
1295747,
},
["Frappe entropique"] = {
1295748,
},
["Traversée d’étendue"] = {
1295750,
1295751,
},
["[DNT] Screen Effect - Void"] = {
1295755,
},
["[DNT] Screen Effect - War"] = {
1295757,
},
["[DNT] Screen Effect - Old Gods"] = {
1295759,
},
["[DNT] Screen Effect - Stormy"] = {
1295765,
},
["12.1 Delves - TwilightsBlade02 - V04 - Relics: Spawn"] = {
1295769,
},
["Fouet de l’abîme"] = {
1295773,
1295781,
1295785,
},
["[DNT] Screen Effect - Titans"] = {
1295774,
},
["Antivenin surnaturel"] = {
1295775,
1305846,
1305921,
},
["Cueillette des Loas"] = {
1295776,
1296433,
},
["Festin de connaissance"] = {
1295777,
1296434,
},
["Côtelettes épicées au venin"] = {
1295783,
},
["12.1 Delves - TwilightsBlade02 - V04 - Relic B: Spawn"] = {
1295786,
},
["Apparition d’horreurs"] = {
1295788,
1295789,
},
["Lance de venin"] = {
1295790,
1295799,
1295800,
},
["Vague de peste"] = {
1295796,
1295798,
1306875,
1312427,
},
["Don d’Ouroboros"] = {
1295803,
},
["Impact de lance de venin"] = {
1295804,
},
["Technologie transposée"] = {
1295810,
},
["[DNT] Earthen Hammer Work"] = {
1295813,
},
["Fin pyrrhique"] = {
1295814,
},
["Contemplation du Cauchemar"] = {
1295822,
},
["Faction des tempêtes"] = {
1295827,
},
["Sphère d’expérience"] = {
1295828,
},
["Lianes rebondissantes élastiques"] = {
1295830,
},
["Glande ruisselante de Vexhul"] = {
1295832,
1295833,
1306785,
},
["[DNT] Desaturation"] = {
1295839,
1297634,
1303914,
1309620,
},
["[DNT] Vine Knockback"] = {
1295847,
1295849,
},
["[DNT] Vine Knockdown"] = {
1295850,
},
["Gaz narcotique"] = {
1295851,
1295877,
},
["Relâcher les lianes rebondissantes"] = {
1295853,
},
["Éclats lacérants"] = {
1295854,
1295858,
1310616,
},
["Sommeil des spores"] = {
1295855,
},
["Récupérer un belvédère tiki de plage"] = {
1295867,
},
["Attraper la liane rebondissante"] = {
1295871,
},
["Récupérer un puits de feu de plage"] = {
1295878,
},
["Idole funeste du seigneur des maléfices"] = {
1295884,
},
["Destin funeste du seigneur des maléfices"] = {
1295885,
},
["Gerbe de givrefeu"] = {
1295886,
1295891,
1295893,
1295895,
1295935,
1295945,
1295948,
1295985,
},
["Ping Hungry Soldiers [DNT]"] = {
1295890,
},
["[DNT]Despawn time"] = {
1295894,
},
["Missive de sorts de magistère"] = {
1295896,
1303933,
1309638,
},
["Rituel polyvalent"] = {
1295898,
},
["Rituel critique"] = {
1295899,
},
["Rituel hâtif"] = {
1295900,
},
["Rituel magistral"] = {
1295901,
},
["Carte stellaire projetée"] = {
1295915,
1300236,
1303893,
},
["Multiprotection de Tokka"] = {
1295922,
1305149,
1305857,
},
["Trait prismatique"] = {
1295923,
1295924,
1295939,
1295944,
1295946,
},
["Lueur de Lindormi"] = {
1295927,
1295986,
},
["[DNT] Lindormi's Glow - Disable"] = {
1295932,
1295959,
},
["Élémentaire de venin"] = {
1295938,
},
["Trait prismatique !"] = {
1295942,
},
["12.1 Delves - DevouringHost01 - V04 - T1: Missile"] = {
1295943,
},
["Déflagration élémentaire"] = {
1295952,
1309818,
},
["12.1 Delves - DevouringHost01 - V04 - Slime: Spawn"] = {
1295956,
},
["[DNT] Lindormi's Glow - Enable"] = {
1295957,
},
["Aigle spectral rapide"] = {
1295958,
},
["[DNT] Pick Up Goober"] = {
1295982,
},
["Dissolution arcanique"] = {
1295988,
1295990,
1295994,
},
["Mourez pour moi"] = {
1295991,
1298270,
},
["Téléportation vers la tempête du Vide"] = {
1295992,
1295993,
1297765,
1297766,
},
["Nuage de toxines"] = {
1295995,
1309108,
},
["Ordre toxique"] = {
1295996,
},
["12.0 - Housing - Jukebox - Play Song from Criteria"] = {
1295999,
1296038,
},
["Commandement de bête"] = {
1296000,
},
["Projectile de spore"] = {
1296007,
1296008,
},
["Capy-barrière"] = {
1296032,
},
["Malédiction aqir"] = {
1296034,
1296548,
1296549,
1296669,
1296903,
1296910,
1297366,
1312692,
},
["Éteindre le juke-box"] = {
1296044,
1296074,
},
["Conduction imprégnée"] = {
1296045,
1296052,
},
["Barrière temporaire"] = {
1296064,
},
["Amorcer le détonateur à distance"] = {
1296075,
},
["[DNT] Holy Hands"] = {
1296077,
1296078,
1302369,
},
["[DNT] Holy Arcane Hands"] = {
1296079,
},
["Transposition télémétrique"] = {
1296082,
},
["Protocole de volée"] = {
1296085,
1296086,
1296088,
},
["Noyau du Vide défectueux"] = {
1296087,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: NE Stair, Periodic"] = {
1296098,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: NE Stair, Summon"] = {
1296102,
},
["[DNT] Jump Back 4 yd From StringID"] = {
1296106,
},
["[DNT] Jump Back 4 yd To StringID"] = {
1296108,
},
["Poser le détonateur à distance"] = {
1296127,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: Intro Room Stair, Summon"] = {
1296131,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: Intro Room Stair, Periodic"] = {
1296132,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: SE Stair, Summon"] = {
1296136,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: SE Stair, Periodic"] = {
1296137,
},
["Ping Underequipped Soldiers [DNT]"] = {
1296139,
},
["Équiper de force une lance amani"] = {
1296142,
},
["Battle-Ready Amani Name Override [DNT]"] = {
1296144,
},
["Illusion : enroulement venimeux"] = {
1296158,
},
["Déclencher les détonateurs"] = {
1296194,
1297375,
},
["Blessures toxiques"] = {
1296203,
},
["Transformation choisie"] = {
1296204,
},
["Fierté des soldats"] = {
1296209,
},
["Ruée nécrotique"] = {
1296213,
1296229,
1296230,
1296385,
1296387,
1296392,
1296436,
},
["Vorasssité charognarde"] = {
1296216,
1298220,
1298221,
1298223,
1298226,
1307801,
1309522,
},
["[DNT]Physical Cone RP Impact"] = {
1296218,
},
["Rugissement fétide"] = {
1296219,
},
["[DNT]Nature Cone RP Impact"] = {
1296224,
},
["Escalade incessante"] = {
1296227,
1296228,
},
["Protège-vision ombreux"] = {
1296231,
},
["[DNT] Throw Umbral Attuning Shard"] = {
1296232,
},
["Transfert de données"] = {
1296233,
},
["[DNT] Kill Credit Unused"] = {
1296234,
},
["Surprise explosive"] = {
1296235,
1296245,
1296249,
1297625,
},
["Raccourcis"] = {
1296236,
},
["Esquive et moment opportun"] = {
1296237,
},
["Identification des consommables"] = {
1296239,
},
["Points de vie, barrière et soins"] = {
1296240,
},
["Énergie et concentration"] = {
1296241,
},
["Renforts adverses"] = {
1296242,
},
["Défense et évitement des dégâts"] = {
1296246,
},
["Pelle fracassante"] = {
1296251,
1296252,
},
["Invocation d’œufs"] = {
1296281,
},
["[DNT] Tortollan Collectible Visual"] = {
1296287,
},
["Téléportation vers les royaumes de l’Est"] = {
1296288,
1297353,
},
["Invocation de protocole de pare-feu hal’hadar"] = {
1296292,
},
["(DNT) Showdowns"] = {
1296293,
},
["Protocole de pare-feu hal'hadar"] = {
1296294,
1296750,
1296755,
},
["Châtiment méphitique"] = {
1296301,
1302723,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman, Long Ramp: Summon, Right"] = {
1296302,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: Long Ramp, Periodic"] = {
1296303,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman, Long Ramp: Summon, Left"] = {
1296304,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman, Long Ramp, Left: Periodic"] = {
1296305,
},
["Griffes caustiques"] = {
1296310,
1297062,
1305891,
1305998,
},
["Livre d’histoires lié à l’ombre"] = {
1296315,
},
["Lame faucheuse"] = {
1296318,
1296366,
1296388,
},
["Pylône de soins"] = {
1296319,
1297058,
},
["Venin desquamant"] = {
1296335,
1296342,
1296343,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: North Bridge, Summon, Right"] = {
1296357,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: North Bridge, Periodic"] = {
1296358,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: North Bridge, Summon, Left"] = {
1296360,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: Giant Carpet, Top, Summon"] = {
1296367,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: Giant Carpet, Top, Periodic"] = {
1296368,
},
["Préparation à l’évacuation"] = {
1296369,
1296384,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: Giant Carpet, Middle, Summon"] = {
1296370,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: Giant Carpet, Middle, Periodic"] = {
1296371,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: Giant Carpet, Bottom, Summon"] = {
1296382,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: Giant Carpet, Bottom, Periodic"] = {
1296383,
},
["Carcasse éruptive"] = {
1296391,
},
["Lance saillante"] = {
1296395,
1296411,
1296414,
1296417,
},
["12.0.7 Showdowns - Naigtal - Mushroom - Unlock - Kill Credit - Naigtal Spore"] = {
1296397,
},
["UNUSED 12.0.7 Showdowns - Naigtal - Event - Floating Shrooms - unlock - level 1"] = {
1296399,
},
["Rafale ardente"] = {
1296400,
1296401,
},
["[DNT]Cancel Cast Down Targeting Aura"] = {
1296406,
},
["Mucus desquamant"] = {
1296413,
1296415,
1296440,
1299149,
},
["Plat de poisson-globe"] = {
1296418,
},
["Brochettes aigres-douces"] = {
1296419,
},
["Âme détramée"] = {
1296420,
},
["UNUSED 12.0.7 Showdowns - Naigtal - Event - Floating Shrooms - unlock - Grapple - level 1 (and 2)"] = {
1296421,
},
["Fausse giclée de venin"] = {
1296429,
},
["Destruction de Kith’ix"] = {
1296435,
1296437,
1296438,
},
["Pile de maléfices"] = {
1296441,
1296444,
},
["[DNT] Observation"] = {
1296442,
},
["Presque du porc"] = {
1296449,
},
["Protéine végétale"] = {
1296450,
},
["Champignon mystérieux"] = {
1296454,
1296457,
1296517,
},
["Fixation fébrile"] = {
1296458,
1296459,
},
["Angoisse d’Astalor"] = {
1296460,
1296463,
1296470,
1308082,
},
["[DNT] Kill Credit: Hatch Single Egg"] = {
1296464,
},
["[DNT] Ritual Pole Destroyed"] = {
1296465,
},
["Caillot de venin neutralisé"] = {
1296471,
1296472,
},
["Marque d’Astalor"] = {
1296474,
},
["Rapidité mystérieuse"] = {
1296480,
},
["Précision mystérieuse"] = {
1296485,
},
["Toxine mystérieuse"] = {
1296486,
},
["Torpeur mystérieuse"] = {
1296487,
},
["Carcasse ressuscitée"] = {
1296490,
},
["Renforcement de vol d’âme"] = {
1296492,
1296552,
1296570,
1296587,
},
["Établi de maître-forge amani"] = {
1296495,
},
["Lance décorative de maître-forge amani"] = {
1296496,
},
["Râtelier de maître-forge amani"] = {
1296497,
},
["Masque maléficieux intense"] = {
1296498,
},
["Masque tiki furieux"] = {
1296499,
},
["Poisson de puits du Vide enchanté"] = {
1296500,
},
["Harpon amani torsadé"] = {
1296501,
},
["Bateau en bouteille des Portvaillant"] = {
1296502,
},
["Lampe d’extérieur en étherlume"] = {
1296503,
},
["Bijou de félin féroce"] = {
1296504,
},
["Fresque « Regard maudit d’Ula’tek »"] = {
1296505,
},
["Tablette amani gravée"] = {
1296506,
},
["Vélum en peau de serpent lisse"] = {
1296509,
},
["Râtelier en peau de serpent étirée"] = {
1296510,
},
["Moby monté"] = {
1296511,
},
["Couchage de la Lame du Crépuscule"] = {
1296512,
},
["Sac à bandoulière tortollan"] = {
1296514,
},
["Linceul voilumière"] = {
1296516,
},
["Protection grondante"] = {
1296518,
1296519,
},
["Mutilation gelée"] = {
1296520,
},
["Quartier de logis"] = {
1296528,
1319119,
1319120,
},
["Portail du Nexus"] = {
1296530,
},
["Récupérer un Music-o-tron 6000"] = {
1296531,
},
["Eaux troubles"] = {
1296538,
1296540,
},
["Rayon réparateur"] = {
1296543,
},
["Dissipation des œufs clonés"] = {
1296547,
},
["Déliement d’âme"] = {
1296563,
},
["Warlock Affliction 12.1 Class Set 2pc"] = {
1296568,
},
["Warlock Affliction 12.1 Class Set 4pc"] = {
1296569,
},
["Warlock Destruction 12.1 Class Set 2pc"] = {
1296571,
},
["Warlock Destruction 12.1 Class Set 4pc"] = {
1296572,
},
["Warlock Demonology 12.1 Class Set 2pc"] = {
1296573,
},
["Warlock Demonology 12.1 Class Set 4pc"] = {
1296574,
},
["Priest Holy 12.1 Class Set 2pc"] = {
1296575,
},
["Priest Holy 12.1 Class Set 4pc"] = {
1296576,
},
["Priest Discipline 12.1 Class Set 2pc"] = {
1296577,
},
["Priest Discipline 12.1 Class Set 4pc"] = {
1296578,
},
["Priest Shadow 12.1 Class Set 2pc"] = {
1296579,
},
["Priest Shadow 12.1 Class Set 4pc"] = {
1296580,
},
["Mage Arcane 12.1 Class Set 2pc"] = {
1296581,
},
["Mage Arcane 12.1 Class Set 4pc"] = {
1296582,
},
["Mage Fire 12.1 Class Set 2pc"] = {
1296583,
},
["Mage Fire 12.1 Class Set 4pc"] = {
1296584,
},
["Mage Frost 12.1 Class Set 2pc"] = {
1296585,
},
["Mage Frost 12.1 Class Set 4pc"] = {
1296586,
},
["Rogue Outlaw 12.1 Class Set 2pc"] = {
1296588,
},
["Rogue Outlaw 12.1 Class Set 4pc"] = {
1296589,
},
["Rogue Assassination 12.1 Class Set 2pc"] = {
1296590,
},
["Rogue Assassination 12.1 Class Set 4pc"] = {
1296591,
},
["Rogue Subtlety 12.1 Class Set 2pc"] = {
1296592,
},
["Rogue Subtlety 12.1 Class Set 4pc"] = {
1296593,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Periodic > Random Missile"] = {
1296595,
},
["[DNT] Scenario Setup"] = {
1296600,
1297089,
},
["Druid Balance 12.1 Class Set 2pc"] = {
1296603,
},
["Druid Balance 12.1 Class Set 4pc"] = {
1296604,
},
["Druid Feral 12.1 Class Set 2pc"] = {
1296605,
},
["Druid Feral 12.1 Class Set 4pc"] = {
1296606,
},
["Druid Guardian 12.1 Class Set 2pc"] = {
1296607,
},
["Druid Guardian 12.1 Class Set 4pc"] = {
1296608,
},
["Druid Restoration 12.1 Class Set 2pc"] = {
1296609,
},
["Druid Restoration 12.1 Class Set 4pc"] = {
1296610,
},
["Demon Hunter Havoc 12.1 Class Set 2pc"] = {
1296611,
},
["Demon Hunter Havoc 12.1 Class Set 4pc"] = {
1296612,
},
["Demon Hunter Vengeance 12.1 Class Set 2pc"] = {
1296613,
},
["Demon Hunter Vengeance 12.1 Class Set 4pc"] = {
1296614,
},
["Demon Hunter Devourer 12.1 Class Set 2pc"] = {
1296615,
},
["Demon Hunter Devourer 12.1 Class Set 4pc"] = {
1296616,
},
["Monk Brewmaster 12.1 Class Set 2pc"] = {
1296617,
},
["Monk Brewmaster 12.1 Class Set 4pc"] = {
1296618,
},
["Monk Mistweaver 12.1 Class Set 2pc"] = {
1296619,
},
["Monk Mistweaver 12.1 Class Set 4pc"] = {
1296620,
},
["Monk Windwalker 12.1 Class Set 2pc"] = {
1296621,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Missile, Random"] = {
1296623,
},
["Rythme continu"] = {
1296624,
1297033,
},
["Shaman Elemental 12.1 Class Set 2pc"] = {
1296625,
},
["Shaman Elemental 12.1 Class Set 4pc"] = {
1296626,
},
["Shaman Enhancement 12.1 Class Set 2pc"] = {
1296627,
},
["Shaman Enhancement 12.1 Class Set 4pc"] = {
1296628,
},
["Shaman Restoration 12.1 Class Set 2pc"] = {
1296629,
},
["Shaman Restoration 12.1 Class Set 4pc"] = {
1296630,
},
["Hunter Beast Mastery 12.1 Class Set 2pc"] = {
1296631,
},
["Hunter Beast Mastery 12.1 Class Set 4pc"] = {
1296632,
},
["Hunter Marksmanship 12.1 Class Set 2pc"] = {
1296633,
},
["Hunter Marksmanship 12.1 Class Set 4pc"] = {
1296634,
},
["Ensemble de classe de chasseur ou chasseuse Survie 12.1 (4 pièces)"] = {
1296635,
},
["Hunter Survival 12.1 Class Set 4pc"] = {
1296636,
},
["Evoker Augmentation 12.1 Class Set 2pc"] = {
1296637,
},
["Evoker Augmentation 12.1 Class Set 4pc"] = {
1296638,
},
["Evoker Devastation 12.1 Class Set 2pc"] = {
1296639,
},
["Evoker Devastation 12.1 Class Set 4pc"] = {
1296640,
},
["Evoker Preservation 12.1 Class Set 2pc"] = {
1296641,
},
["Evoker Preservation 12.1 Class Set 4pc"] = {
1296642,
},
["Warrior Arms 12.1 Class Set 2pc"] = {
1296643,
},
["Warrior Arms 12.1 Class Set 4pc"] = {
1296644,
},
["Warrior Fury 12.1 Class Set 2pc"] = {
1296645,
},
["Warrior Fury 12.1 Class Set 4pc"] = {
1296646,
},
["Warrior Protection 12.1 Class Set 2pc"] = {
1296647,
},
["Warrior Protection 12.1 Class Set 4pc"] = {
1296648,
},
["Death Knight Blood 12.1 Class Set 2pc"] = {
1296650,
},
["Death Knight Blood 12.1 Class Set 4pc"] = {
1296651,
},
["Death Knight Frost 12.1 Class Set 2pc"] = {
1296652,
},
["Death Knight Frost 12.1 Class Set 4pc"] = {
1296653,
},
["[DNT] Collectible Get RW 025"] = {
1297175,
},
["Death Knight Unholy 12.1 Class Set 2pc"] = {
1296654,
1297063,
1297087,
},
["Death Knight Unholy 12.1 Class Set 4pc"] = {
1296655,
},
["Paladin Holy 12.1 Class Set 2pc"] = {
1296656,
},
["Paladin Holy 12.1 Class Set 4pc"] = {
1296657,
},
["Paladin Protection 12.1 Class Set 2pc"] = {
1296658,
},
["Paladin Protection 12.1 Class Set 4pc"] = {
1296659,
},
["Paladin Retribution 12.1 Class Set 2pc"] = {
1296660,
},
["Paladin Retribution 12.1 Class Set 4pc"] = {
1296661,
},
["[DNT] Add Gold"] = {
1296668,
1296685,
1296703,
1296707,
1296711,
1296712,
1296725,
},
["Sanglier luméclat vicieux"] = {
1296670,
1296672,
},
["Barricade de capitaine"] = {
1296671,
},
["[DNT] Stage 01 Summoner"] = {
1296678,
},
["Invocation d’un siphonneur arcanique"] = {
1296679,
},
["12.1 Delves - Fungarians03 - V04 - Burrow: Periodic + Spell Visual"] = {
1296681,
},
["12.1 Delves - Fungarians03 - V04 - Burrow: Missile"] = {
1296684,
},
["12.1 Delves - Fungarians03 - V04 - Burrow: Summon"] = {
1296686,
},
["[DNT] Stage 01 Summoner - 2a. Summon Melee"] = {
1296690,
},
["[DNT] Stage 01 Summoner - 2b. Summon Ranged"] = {
1296691,
},
["[DNT] Crowd"] = {
1296698,
},
["[DNT] Coin Visual"] = {
1296709,
},
["Foi en Ula’tek"] = {
1296714,
},
["Chevaucheur ensorceleur automnal"] = {
1296724,
},
["Pièges sanglants"] = {
1296727,
},
["Marche-mort céruléen"] = {
1296731,
},
["Déchiqueteuse affûtée en bois clair"] = {
1296732,
},
["Mécarmure d’améthyste"] = {
1296734,
},
["Brûlure de bois clair"] = {
1296735,
},
["Négation de pouvoir"] = {
1296743,
1296745,
},
["Le compte à rebours est lancé !"] = {
1296744,
},
["[DNT] Stage 01 Summoner - 3. Override Name & Item Drop"] = {
1296746,
},
["Déchiquetank au capital stable"] = {
1296756,
},
["[DNT] Max Player Level"] = {
1296757,
},
["Déchiquetank à liquidités"] = {
1296758,
},
["Déchiquetank à haut rendement"] = {
1296759,
},
["Déchiquetank spéculatif"] = {
1296760,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Target Found, Missile"] = {
1296862,
},
["12.1 Delves - Fungarians03 - V04 - Atlar: Targeting, Player"] = {
1296863,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Area Trigger, Periodic > Targeting > Missile"] = {
1296864,
},
["[DNT] Collectible Get Missile"] = {
1296865,
},
["Canalisateur poli en bois clair"] = {
1296874,
},
["Explosion de lumière incendiaire"] = {
1296876,
1296979,
},
["Protovenin instable"] = {
1296878,
1296880,
1296882,
1297011,
},
["Ruée des crochets"] = {
1296884,
},
["Ombres éthériennes"] = {
1296889,
1296891,
},
["[DNT] Tortollan Trinket Found Text"] = {
1296894,
},
["[DNT] Cosmetic Gear"] = {
1296904,
1296907,
},
["Frappes de tempête"] = {
1296912,
},
["Entaille flamboyante"] = {
1296921,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Player Enters Trigger"] = {
1296922,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Player Leaves Trigger"] = {
1296923,
},
["Puissance cumulative"] = {
1296930,
},
["La fureur des morts"] = {
1296934,
},
["Contrôleur de la météo de Chantorage"] = {
1296939,
},
["Nuageux"] = {
1296941,
},
["Flèche radieuse"] = {
1296960,
1300187,
},
["Éruption de protovenin"] = {
1296962,
1297052,
},
["Rupture ombreuse"] = {
1296963,
},
["Fissure du Vide"] = {
1296966,
1296967,
},
["œil"] = {
1296968,
},
["Ordre de Mor’zahi"] = {
1296975,
1297022,
1297024,
},
["Dilatation"] = {
1296976,
},
["Protovenin"] = {
1296977,
1296978,
1299021,
1299030,
},
["[DNT]Cloud cosmetic"] = {
1296983,
},
["[DNT]Cloud lightning"] = {
1296984,
1296993,
1297007,
},
["Chevaucheur ensorceleur moussu"] = {
1296985,
},
["Chevaucheur ensorceleur sélénite"] = {
1296986,
},
["Chevaucheur ensorceleur écarlate"] = {
1296987,
},
["Chevaucheur ensorceleur empourpré"] = {
1296988,
},
["Chevaucheur ensorceleur carmin"] = {
1296989,
},
["Égide déformée"] = {
1296997,
},
["[DNT] In-Phase Ch1 Q03"] = {
1296999,
},
["Frappe serpentine"] = {
1297016,
},
["Manque d’équipement !"] = {
1297020,
},
["Éruption de venin purgé"] = {
1297021,
1297215,
},
["Application de transposeur"] = {
1297023,
},
["Insensible aux sorts"] = {
1297027,
},
["Soins urgents !"] = {
1297031,
},
["À manger !"] = {
1297032,
},
["Light - Transform Invisible, Uninteractable on Periodic Trigger (DNT)"] = {
1297039,
},
["[DNT] End Cutscene - Update Zone Auras and Phase Shift"] = {
1297040,
},
["Torche voilumière"] = {
1297041,
},
["Torche d’ombre allumée"] = {
1297043,
},
["Torche d’ombrage allumée"] = {
1297044,
},
["Vapeur curative"] = {
1297050,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Spell Visual, Hovering Orb"] = {
1297057,
},
["Dissipation de Nova de transfert"] = {
1297059,
},
["Récupérer un bougeoir entortillâme"] = {
1297066,
},
["Récupérer un chaudron d’Ula’tek"] = {
1297069,
},
["[DNT]Arena Trigger Visual"] = {
1297072,
},
["Gardien amélioré"] = {
1297073,
},
["Emprise flétrissante"] = {
1297091,
},
["Jeune tortillant corrosif"] = {
1297094,
},
["Crochet-venin instable"] = {
1297098,
},
["Heurtoir gravitationnel"] = {
1297108,
1297112,
1297116,
1297117,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Missile Impact"] = {
1297113,
},
["Âmes amani"] = {
1297114,
1297119,
},
["[DNT] Toxic Snare Heartbeat"] = {
1297146,
},
["[DNT] Pack Ambush Heartbeat"] = {
1297148,
},
["[DNT] Corpse Snake Summon"] = {
1297150,
},
["[DNT] Collectible Get RW 001"] = {
1297151,
},
["[DNT] Collectible Get RW 002"] = {
1297152,
},
["[DNT] Collectible Get RW 003"] = {
1297153,
},
["[DNT] Collectible Get RW 004"] = {
1297154,
},
["[DNT] Collectible Get RW 005"] = {
1297155,
},
["[DNT] Collectible Get RW 006"] = {
1297156,
},
["[DNT] Collectible Get RW 007"] = {
1297157,
},
["[DNT] Collectible Get RW 008"] = {
1297158,
},
["[DNT] Collectible Get RW 009"] = {
1297159,
},
["[DNT] Collectible Get RW 010"] = {
1297160,
},
["[DNT] Collectible Get RW 011"] = {
1297161,
},
["[DNT] Collectible Get RW 012"] = {
1297162,
},
["[DNT] Collectible Get RW 013"] = {
1297163,
},
["[DNT] Collectible Get RW 014"] = {
1297164,
},
["[DNT] Collectible Get RW 015"] = {
1297165,
},
["[DNT] Collectible Get RW 016"] = {
1297166,
},
["[DNT] Collectible Get RW 017"] = {
1297167,
},
["[DNT] Collectible Get RW 018"] = {
1297168,
},
["[DNT] Collectible Get RW 019"] = {
1297169,
},
["[DNT] Collectible Get RW 020"] = {
1297170,
},
["[DNT] Collectible Get RW 021"] = {
1297171,
},
["[DNT] Collectible Get RW 022"] = {
1297172,
},
["[DNT] Collectible Get RW 023"] = {
1297173,
},
["[DNT] Collectible Get RW 024"] = {
1297174,
},
["[DNT] Collectible Get RW 026"] = {
1297176,
},
["[DNT] Collectible Get RW 027"] = {
1297177,
},
["[DNT] Collectible Get RW 028"] = {
1297178,
},
["[DNT] Collectible Get RW 029"] = {
1297179,
},
["[DNT] Collectible Get RW 030"] = {
1297180,
},
["[DNT] Collectible Get RW 031"] = {
1297181,
},
["[DNT] Collectible Get RW 032"] = {
1297182,
},
["[DNT] Collectible Get RW 033"] = {
1297183,
},
["[DNT] Collectible Get RW 034"] = {
1297184,
},
["[DNT] Collectible Get RW 035"] = {
1297185,
},
["[DNT] Collectible Get RW 036"] = {
1297186,
},
["[DNT] Collectible Get RW 037"] = {
1297187,
},
["[DNT] Collectible Get RW 038"] = {
1297188,
},
["[DNT] Collectible Get RW 039"] = {
1297190,
},
["[DNT] Collectible Get RW 040"] = {
1297191,
},
["[DNT] Collectible Get RW 041"] = {
1297192,
},
["[DNT] Collectible Get RW 042"] = {
1297193,
},
["[DNT] Collectible Get RW 043"] = {
1297194,
},
["[DNT] Collectible Get RW 044"] = {
1297195,
},
["[DNT] Collectible Get RW 045"] = {
1297196,
},
["[DNT] Collectible Get RW 046"] = {
1297197,
},
["[DNT] Collectible Get RW 047"] = {
1297198,
},
["[DNT] Collectible Get RW 048"] = {
1297199,
},
["[DNT] Collectible Get RW 049"] = {
1297200,
},
["[DNT] Collectible Get RW 050"] = {
1297201,
},
["[DNT] Collectible Get RW 051"] = {
1297202,
},
["[DNT] Collectible Get RW 052"] = {
1297203,
},
["[DNT] Collectible Get RW 053"] = {
1297204,
},
["[DNT] Collectible Get RW 054"] = {
1297205,
},
["[DNT] Collectible Get RW 055"] = {
1297206,
},
["[DNT] Collectible Get RW 056"] = {
1297207,
},
["[DNT] Collectible Get RW 057"] = {
1297208,
},
["[DNT] Collectible Get RW 058"] = {
1297209,
},
["[DNT] Collectible Get RW 059"] = {
1297210,
},
["[DNT] Collectible Get RW 060"] = {
1297211,
},
["Cate Test Damage"] = {
1297214,
},
["Serpent venimeux – violet"] = {
1297216,
},
["Crochet-venin caustique"] = {
1297217,
},
["Crochet-venin cramoisi"] = {
1297220,
},
["Serpent venimeux – blanc"] = {
1297223,
},
["Crochet-venin aurifère"] = {
1297224,
},
["Tambour de guerre"] = {
1297225,
},
["Cate Test Aura"] = {
1297229,
},
["[DNT] Collectible Get FP 001"] = {
1297230,
},
["[DNT] Collectible Get FP 002"] = {
1297231,
},
["[DNT] Collectible Get FP 003"] = {
1297232,
},
["[DNT] Collectible Get FP 004"] = {
1297233,
},
["[DNT] Collectible Get FP 005"] = {
1297234,
},
["[DNT] Collectible Get FP 006"] = {
1297235,
},
["[DNT] Collectible Get FP 007"] = {
1297236,
},
["[DNT] Collectible Get FP 008"] = {
1297237,
},
["[DNT] Collectible Get FP 009"] = {
1297238,
},
["[DNT] Collectible Get FP 010"] = {
1297239,
},
["[DNT] Collectible Get FP 011"] = {
1297240,
},
["[DNT] Collectible Get FP 012"] = {
1297241,
},
["[DNT] Collectible Get FP 013"] = {
1297242,
},
["[DNT] Collectible Get FP 014"] = {
1297243,
},
["[DNT] Collectible Get FP 015"] = {
1297244,
},
["[DNT] Collectible Get FP 016"] = {
1297245,
},
["[DNT] Collectible Get FP 017"] = {
1297246,
},
["[DNT] Collectible Get FP 018"] = {
1297247,
},
["[DNT] Collectible Get FP 019"] = {
1297248,
},
["[DNT] Collectible Get FP 020"] = {
1297249,
},
["[DNT] Collectible Get FP 021"] = {
1297250,
},
["[DNT] Collectible Get FP 022"] = {
1297251,
},
["[DNT] Collectible Get FP 023"] = {
1297252,
},
["[DNT] Collectible Get FP 024"] = {
1297253,
},
["[DNT] Collectible Get FP 025"] = {
1297254,
},
["[DNT] Collectible Get FP 026"] = {
1297255,
},
["[DNT] Collectible Get FP 027"] = {
1297256,
},
["[DNT] Collectible Get FP 028"] = {
1297257,
},
["[DNT] Collectible Get FP 029"] = {
1297258,
},
["[DNT] Collectible Get FP 030"] = {
1297259,
},
["[DNT] Collectible Get FP 031"] = {
1297260,
},
["[DNT] Collectible Get FP 032"] = {
1297261,
},
["[DNT] Collectible Get FP 033"] = {
1297262,
},
["[DNT] Collectible Get FP 034"] = {
1297263,
},
["[DNT] Collectible Get FP 035"] = {
1297264,
},
["[DNT] Collectible Get FP 036"] = {
1297265,
},
["[DNT] Collectible Get FP 037"] = {
1297266,
},
["[DNT] Collectible Get FP 038"] = {
1297267,
},
["[DNT] Collectible Get FP 039"] = {
1297269,
},
["[DNT] Collectible Get FP 040"] = {
1297270,
},
["[DNT] Collectible Get FP 041"] = {
1297271,
},
["[DNT] Collectible Get FP 042"] = {
1297272,
},
["[DNT] Collectible Get FP 043"] = {
1297273,
},
["[DNT] Collectible Get FP 044"] = {
1297274,
},
["[DNT] Collectible Get FP 045"] = {
1297275,
},
["[DNT] Collectible Get FP 046"] = {
1297276,
},
["[DNT] Collectible Get FP 047"] = {
1297277,
},
["[DNT] Collectible Get FP 048"] = {
1297278,
},
["[DNT] Collectible Get FP 049"] = {
1297279,
},
["[DNT] Collectible Get FP 050"] = {
1297280,
},
["[DNT] Collectible Get FP 051"] = {
1297281,
},
["[DNT] Collectible Get FP 052"] = {
1297282,
},
["[DNT] Collectible Get FP 053"] = {
1297283,
},
["[DNT] Collectible Get FP 054"] = {
1297284,
},
["[DNT] Collectible Get FP 055"] = {
1297285,
},
["[DNT] Collectible Get FP 056"] = {
1297286,
},
["[DNT] Collectible Get FP 057"] = {
1297287,
},
["[DNT] Collectible Get FP 058"] = {
1297288,
},
["[DNT] Collectible Get FP 059"] = {
1297289,
},
["[DNT] Collectible Get FP 060"] = {
1297290,
},
["[DNT] Corpse Snake Heartbeat"] = {
1297304,
},
["Expulsion de venin"] = {
1297313,
1297314,
},
["Lien éternel"] = {
1297317,
1297320,
1297326,
1303519,
1303523,
},
["Traque : tourments"] = {
1297318,
1311952,
},
["Venin d’Ula’tek"] = {
1297336,
},
["Explosion mystique"] = {
1297344,
1297345,
1297346,
},
["[DNT] Kill Credit - Outpost"] = {
1297348,
},
["[DNT] Kill Credit - Fungal Processing"] = {
1297349,
},
["[DNT] Kill Credit - Fungal Forest"] = {
1297350,
},
["[DNT] Kill Credit - Transit Hub"] = {
1297351,
},
["Bordée d’âmes"] = {
1297373,
},
["[DNT] 12.0.7 Showdowns - Ch1 Q03 - Final - Kill Credit"] = {
1297383,
},
["Œil polyvalent"] = {
1297386,
},
["Œil critique"] = {
1297387,
},
["Œil hâtif"] = {
1297388,
},
["Œil magistral"] = {
1297389,
},
["Redirection arcanique"] = {
1297390,
},
["Écraseur d’âmes apophique"] = {
1297404,
},
["Firmami primitif"] = {
1297405,
},
["Saccageur malfeu"] = {
1297407,
},
["Fureur de traque-proie"] = {
1297408,
},
["[DNT] Midsummer Fire"] = {
1297409,
},
["En route pour le massacre"] = {
1297414,
1298343,
1298344,
1299540,
1299592,
1301227,
},
["Frigicus Maximus"] = {
1297417,
},
["Silentin"] = {
1297418,
},
["Trajet aérien – cap Fondateur"] = {
1297419,
},
["Trajet aérien – rivages de Tranchevent"] = {
1297420,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Summon OnSpawn"] = {
1297423,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Summon Worshippers"] = {
1297425,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Periodic > Summon"] = {
1297426,
},
["Goinfre torturé"] = {
1297427,
},
["Sleepy Time (DNT)"] = {
1297438,
},
["Renvoi arcanique"] = {
1297440,
},
["In Founders Point (DNT)"] = {
1297444,
1297452,
},
["Cosmetic - Reading Book (DNT)"] = {
1297447,
},
["Take Flight Path (DNT)"] = {
1297450,
},
["In Razorwind (DNT)"] = {
1297453,
},
["[DNT] Tortollan Collectible Visual - RW 001"] = {
1297456,
},
["[DNT] Tortollan Collectible Visual - RW 002"] = {
1297457,
},
["[DNT] Tortollan Collectible Visual - RW 003"] = {
1297458,
},
["[DNT] Tortollan Collectible Visual - RW 004"] = {
1297459,
},
["[DNT] Tortollan Collectible Visual - RW 005"] = {
1297460,
},
["[DNT] Tortollan Collectible Visual - RW 006"] = {
1297461,
},
["[DNT] Tortollan Collectible Visual - RW 007"] = {
1297462,
},
["[DNT] Tortollan Collectible Visual - RW 008"] = {
1297463,
},
["[DNT] Tortollan Collectible Visual - RW 009"] = {
1297464,
},
["[DNT] Tortollan Collectible Visual - RW 010"] = {
1297465,
},
["[DNT] Tortollan Collectible Visual - RW 011"] = {
1297466,
},
["[DNT] Tortollan Collectible Visual - RW 012"] = {
1297467,
},
["[DNT] Tortollan Collectible Visual - RW 013"] = {
1297468,
},
["[DNT] Tortollan Collectible Visual - RW 014"] = {
1297469,
},
["[DNT] Tortollan Collectible Visual - RW 015"] = {
1297470,
},
["[DNT] Tortollan Collectible Visual - RW 016"] = {
1297471,
},
["[DNT] Tortollan Collectible Visual - RW 017"] = {
1297472,
},
["[DNT] Tortollan Collectible Visual - RW 018"] = {
1297473,
},
["[DNT] Tortollan Collectible Visual - RW 019"] = {
1297474,
},
["[DNT] Tortollan Collectible Visual - RW 020"] = {
1297475,
},
["[DNT] Tortollan Collectible Visual - RW 021"] = {
1297476,
},
["[DNT] Tortollan Collectible Visual - RW 022"] = {
1297477,
},
["[DNT] Tortollan Collectible Visual - RW 023"] = {
1297478,
},
["[DNT] Tortollan Collectible Visual - RW 024"] = {
1297479,
},
["[DNT] Tortollan Collectible Visual - RW 025"] = {
1297480,
},
["[DNT] Tortollan Collectible Visual - RW 026"] = {
1297481,
},
["[DNT] Tortollan Collectible Visual - RW 027"] = {
1297482,
},
["[DNT] Tortollan Collectible Visual - RW 028"] = {
1297483,
},
["[DNT] Tortollan Collectible Visual - RW 029"] = {
1297484,
},
["[DNT] Tortollan Collectible Visual - RW 030"] = {
1297485,
},
["[DNT] Tortollan Collectible Visual - RW 031"] = {
1297486,
},
["[DNT] Tortollan Collectible Visual - RW 032"] = {
1297487,
},
["[DNT] Tortollan Collectible Visual - RW 033"] = {
1297488,
},
["[DNT] Tortollan Collectible Visual - RW 034"] = {
1297489,
},
["[DNT] Tortollan Collectible Visual - RW 035"] = {
1297490,
},
["[DNT] Tortollan Collectible Visual - RW 036"] = {
1297491,
},
["[DNT] Tortollan Collectible Visual - RW 037"] = {
1297492,
},
["[DNT] Tortollan Collectible Visual - RW 038"] = {
1297493,
},
["[DNT] Tortollan Collectible Visual - RW 039"] = {
1297494,
},
["[DNT] Tortollan Collectible Visual - RW 040"] = {
1297495,
},
["[DNT] Tortollan Collectible Visual - RW 041"] = {
1297496,
},
["[DNT] Tortollan Collectible Visual - RW 042"] = {
1297497,
},
["[DNT] Tortollan Collectible Visual - RW 043"] = {
1297498,
},
["[DNT] Tortollan Collectible Visual - RW 044"] = {
1297499,
},
["[DNT] Tortollan Collectible Visual - RW 045"] = {
1297500,
},
["[DNT] Tortollan Collectible Visual - RW 046"] = {
1297501,
},
["[DNT] Tortollan Collectible Visual - RW 047"] = {
1297502,
},
["[DNT] Tortollan Collectible Visual - RW 048"] = {
1297503,
},
["[DNT] Tortollan Collectible Visual - RW 049"] = {
1297504,
},
["[DNT] Tortollan Collectible Visual - RW 050"] = {
1297505,
},
["[DNT] Tortollan Collectible Visual - RW 051"] = {
1297506,
},
["[DNT] Tortollan Collectible Visual - RW 052"] = {
1297507,
},
["[DNT] Tortollan Collectible Visual - RW 053"] = {
1297508,
},
["[DNT] Tortollan Collectible Visual - RW 054"] = {
1297509,
},
["[DNT] Tortollan Collectible Visual - RW 055"] = {
1297510,
},
["[DNT] Tortollan Collectible Visual - RW 056"] = {
1297511,
},
["[DNT] Tortollan Collectible Visual - RW 057"] = {
1297512,
},
["[DNT] Tortollan Collectible Visual - RW 058"] = {
1297513,
},
["[DNT] Tortollan Collectible Visual - RW 059"] = {
1297514,
},
["[DNT] Tortollan Collectible Visual - RW 060"] = {
1297515,
},
["[DNT] Necro Beam"] = {
1297516,
},
["Protection stellaire"] = {
1297521,
},
["R0CKY"] = {
1297523,
1297585,
},
["[DNT] Tortollan Collectible Visual - FP 001"] = {
1297525,
},
["[DNT] Tortollan Collectible Visual - FP 002"] = {
1297526,
},
["[DNT] Tortollan Collectible Visual - FP 003"] = {
1297527,
},
["[DNT] Tortollan Collectible Visual - FP 004"] = {
1297528,
},
["[DNT] Tortollan Collectible Visual - FP 005"] = {
1297529,
},
["[DNT] Tortollan Collectible Visual - FP 006"] = {
1297530,
},
["[DNT] Tortollan Collectible Visual - FP 007"] = {
1297531,
},
["[DNT] Tortollan Collectible Visual - FP 008"] = {
1297532,
},
["[DNT] Tortollan Collectible Visual - FP 009"] = {
1297533,
},
["[DNT] Tortollan Collectible Visual - FP 010"] = {
1297534,
},
["[DNT] Tortollan Collectible Visual - FP 011"] = {
1297535,
},
["[DNT] Tortollan Collectible Visual - FP 012"] = {
1297536,
},
["[DNT] Tortollan Collectible Visual - FP 013"] = {
1297537,
},
["[DNT] Tortollan Collectible Visual - FP 014"] = {
1297538,
},
["[DNT] Tortollan Collectible Visual - FP 015"] = {
1297539,
},
["[DNT] Tortollan Collectible Visual - FP 016"] = {
1297540,
},
["[DNT] Tortollan Collectible Visual - FP 017"] = {
1297541,
},
["[DNT] Tortollan Collectible Visual - FP 018"] = {
1297542,
},
["[DNT] Tortollan Collectible Visual - FP 019"] = {
1297543,
},
["[DNT] Tortollan Collectible Visual - FP 020"] = {
1297544,
},
["[DNT] Tortollan Collectible Visual - FP 021"] = {
1297545,
},
["[DNT] Tortollan Collectible Visual - FP 022"] = {
1297546,
},
["[DNT] Tortollan Collectible Visual - FP 023"] = {
1297547,
},
["[DNT] Tortollan Collectible Visual - FP 024"] = {
1297548,
},
["[DNT] Tortollan Collectible Visual - FP 025"] = {
1297549,
},
["[DNT] Tortollan Collectible Visual - FP 026"] = {
1297550,
},
["[DNT] Tortollan Collectible Visual - FP 027"] = {
1297551,
},
["[DNT] Tortollan Collectible Visual - FP 028"] = {
1297552,
},
["[DNT] Tortollan Collectible Visual - FP 029"] = {
1297553,
},
["[DNT] Tortollan Collectible Visual - FP 030"] = {
1297554,
},
["[DNT] Tortollan Collectible Visual - FP 031"] = {
1297555,
},
["[DNT] Tortollan Collectible Visual - FP 032"] = {
1297556,
},
["[DNT] Tortollan Collectible Visual - FP 033"] = {
1297557,
},
["[DNT] Tortollan Collectible Visual - FP 034"] = {
1297558,
},
["[DNT] Tortollan Collectible Visual - FP 035"] = {
1297559,
},
["[DNT] Tortollan Collectible Visual - FP 036"] = {
1297560,
},
["[DNT] Tortollan Collectible Visual - FP 037"] = {
1297561,
},
["[DNT] Tortollan Collectible Visual - FP 038"] = {
1297562,
},
["[DNT] Tortollan Collectible Visual - FP 039"] = {
1297563,
},
["[DNT] Tortollan Collectible Visual - FP 040"] = {
1297564,
},
["[DNT] Tortollan Collectible Visual - FP 041"] = {
1297565,
},
["[DNT] Tortollan Collectible Visual - FP 042"] = {
1297566,
},
["[DNT] Tortollan Collectible Visual - FP 043"] = {
1297567,
},
["[DNT] Tortollan Collectible Visual - FP 044"] = {
1297568,
},
["[DNT] Tortollan Collectible Visual - FP 045"] = {
1297569,
},
["[DNT] Tortollan Collectible Visual - FP 046"] = {
1297570,
},
["[DNT] Tortollan Collectible Visual - FP 047"] = {
1297571,
},
["[DNT] Tortollan Collectible Visual - FP 048"] = {
1297572,
},
["[DNT] Tortollan Collectible Visual - FP 049"] = {
1297573,
},
["[DNT] Tortollan Collectible Visual - FP 050"] = {
1297574,
},
["[DNT] Tortollan Collectible Visual - FP 051"] = {
1297575,
},
["[DNT] Tortollan Collectible Visual - FP 052"] = {
1297576,
},
["[DNT] Tortollan Collectible Visual - FP 053"] = {
1297577,
},
["[DNT] Tortollan Collectible Visual - FP 054"] = {
1297578,
},
["[DNT] Tortollan Collectible Visual - FP 055"] = {
1297579,
},
["[DNT] Tortollan Collectible Visual - FP 056"] = {
1297580,
},
["[DNT] Tortollan Collectible Visual - FP 057"] = {
1297581,
},
["[DNT] Tortollan Collectible Visual - FP 058"] = {
1297582,
},
["[DNT] Tortollan Collectible Visual - FP 059"] = {
1297583,
},
["[DNT] Tortollan Collectible Visual - FP 060"] = {
1297584,
},
["[DNT] Cosmetic Poison Aura"] = {
1297590,
1309629,
},
["[DNT] Spell Override - Infuse with Void"] = {
1297592,
},
["[DNT] Cancel Override - Infuse With Void (JTL)"] = {
1297593,
},
["[DNT] Dummy Cast"] = {
1297595,
},
["Coup aqueux"] = {
1297602,
},
["Sanctuaire d’abondance"] = {
1297609,
1297610,
},
["Trépas retardé"] = {
1297618,
},
["Lame de venin"] = {
1297620,
},
["En un tir"] = {
1297621,
},
["Beigne de venin"] = {
1297622,
1298894,
},
["Tissage d’âmes"] = {
1297633,
1303916,
1309624,
},
["Gemme d'âme noircie"] = {
1297635,
},
["POUSS1F"] = {
1297638,
1297641,
1297642,
},
["[DNT] Climb Ladder override"] = {
1297640,
},
["Expertise en échelles"] = {
1297643,
},
["Défense conjointe"] = {
1297644,
1297645,
1297646,
1300175,
},
["MUCU5"] = {
1297647,
},
["Propagation des flammes"] = {
1297650,
1314061,
},
["Rite des hash’ey"] = {
1297651,
1297652,
1297654,
},
["Rite de Jan’alai"] = {
1297655,
},
["Dummy Visual Spell"] = {
1297658,
},
["[DNT] Brain Channel - Channel Directed Anim - 2 sec"] = {
1297661,
},
["[DNT] Splashy Splashy"] = {
1297662,
},
["Rite d’Halazzi"] = {
1297663,
},
["Rite d’Akil’zon"] = {
1297664,
},
["Rite de Nalorakk"] = {
1297665,
},
["[DNT]Mirror Image Despawn Visual - ML"] = {
1297668,
},
["Frappe éprouvante"] = {
1297675,
1297677,
},
["Puissance éprouvante"] = {
1297676,
},
["Olivine amani opalescente"] = {
1297679,
},
["Lapis amani perçant"] = {
1297680,
},
["Grenat amani grondant"] = {
1297681,
},
["[DNT]Cosmetic Fel Explosion"] = {
1297687,
1297688,
},
["Brise guérisseuse"] = {
1297696,
},
["Fournitures putrides"] = {
1297698,
1297699,
},
["Sol putride"] = {
1297700,
1297701,
},
["Garde-prisme de traque-proie"] = {
1297702,
},
["Brise-faille de traque-proie"] = {
1297704,
},
["Virulence"] = {
1297707,
1299899,
1300089,
1312189,
},
["Lieur de joyaux miasmatique"] = {
1297709,
1309820,
},
["[DNT] Entry - Player Choice, Abundant Run x2 Cover"] = {
1297717,
},
["[DNT] Entry - Player Choice, Abundant Run x4 Cover"] = {
1297718,
},
["[DNT] Entry - Player Choice, Abundant Run x8 Cover"] = {
1297719,
},
["Ombres masquantes"] = {
1297724,
1298968,
},
["Destin magnifié"] = {
1297728,
},
["[DNT] Vibes Control"] = {
1297736,
},
["Images des arcanes"] = {
1297741,
},
["12.1 Delves - Fungarians03 - V04 - Vignette Condition: Surface Aura"] = {
1297747,
},
["12.1 Delves - Fungarians03 - V04 - Vignette Condition: Underground Aura, D"] = {
1297750,
},
["Cœur avide d’Ula’tek"] = {
1297760,
1297761,
},
["Berserker bestial"] = {
1297763,
},
["Totem de vague de soins"] = {
1297764,
},
["[DNT] Abundance - Area Trigger"] = {
1297768,
},
["Abondance – Projectile"] = {
1297770,
},
["[DNT] Abundance - Area Trigger Visual"] = {
1297771,
},
["Réveil de gardien des âmes"] = {
1297772,
},
["Rupture soudaine"] = {
1297779,
1297780,
1297781,
},
["Empêchement"] = {
1297785,
},
["GLORIEUSE ABONDANCE !"] = {
1297788,
1299207,
},
["Résonance des Entortillâmes"] = {
1297789,
1297949,
1297950,
1298033,
1298061,
1298062,
1298063,
},
["Heurt vigoureux"] = {
1297797,
1297861,
1310033,
},
["[DNT] Tortollan Umbrella"] = {
1297798,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Missile"] = {
1297799,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump - Lasso Spell Override unlock quest"] = {
1297801,
},
["Maîtrise de grappin"] = {
1297804,
},
["[DNT]Shield Visual"] = {
1297805,
},
["Chaudron malecarde vivant"] = {
1297808,
},
["Forme insolite de Dundun"] = {
1297815,
1297821,
},
["Immunité de protection de familier"] = {
1297826,
1297827,
1297830,
},
["12.1 Delves - Fungarians03 - V04 - Vignette Condition: Underground Aura, C"] = {
1297834,
},
["12.1 Delves - Fungarians03 - V04 - Vignette Condition: Underground Aura, B"] = {
1297835,
},
["12.1 Delves - Fungarians03 - V04 - Vignette Condition: Underground Aura, A"] = {
1297838,
},
["Lancer de grappin voilumière"] = {
1297853,
1302777,
},
["[DNT] Interact Blocker"] = {
1297855,
},
["Percer la bouée sporée"] = {
1297857,
},
["Capable de percer la bouée sporée"] = {
1297858,
},
["Altération par le Vide"] = {
1297862,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman: Summon at Point"] = {
1297865,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman: Periodic > Summon at Point"] = {
1297866,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman A: Missile"] = {
1297874,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman: Approach Ping"] = {
1297879,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman A: Area Trigger"] = {
1297882,
},
["Abondance extrême"] = {
1297887,
},
["[DNT] 12.1 Delves - Season 2 - Renown - 04 - Reward Rank 4 - Decor"] = {
1297894,
},
["[DNT] 12.1 Delves - Season 2 - Renown - 06 - Reward Rank 6 - Decor"] = {
1297895,
},
["[DNT] 12.1 Delves - Season 2 - Renown - 08 - Reward Rank 8 - Decor"] = {
1297896,
},
["Source de rage venimeuse"] = {
1297908,
1297911,
},
["Saignement létal"] = {
1297918,
},
["[DNT] Beach ball visual"] = {
1297927,
},
["Appétisssant"] = {
1297936,
},
["Rasssasiée"] = {
1297945,
},
["Atterrissage tranquille"] = {
1297955,
},
["[DNT] Beach ball charge"] = {
1297957,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman B: Summon"] = {
1297961,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman B: Missile"] = {
1297962,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman B: Periodic > Missile > Summon"] = {
1297963,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman B: Area Trigger"] = {
1297964,
},
["[DNT] Step 01 Completed Results"] = {
1297973,
},
["[DNT] Remove Immunity"] = {
1297975,
1297976,
1297979,
1297980,
1297981,
1298071,
1298072,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman C: Summon"] = {
1297982,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman C: Missile"] = {
1297983,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman C: Periodic > Missile > Summon"] = {
1297984,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman C: Area Trigger"] = {
1297985,
},
["Cover Spell [DNT]"] = {
1297991,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman D: Summon"] = {
1297995,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman D: Missile"] = {
1297996,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman D: Periodic > Missile > Summon"] = {
1297997,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman D: Area Trigger"] = {
1297998,
},
["Toxine de crapaud détonante"] = {
1298001,
1305904,
1305906,
1306740,
},
["Play Conversation then launch scenario [DNT]"] = {
1298002,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman E: Summon"] = {
1298003,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman E: Missile"] = {
1298004,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman E: Periodic > Missile > Summon"] = {
1298005,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman E: Area Trigger"] = {
1298006,
},
["Venin givre-cœur"] = {
1298011,
1298137,
1305912,
1305914,
},
["Récupérer une pomme de pin ardente de Zul’Aman"] = {
1298012,
},
["Récupérer une pousse de palmier des marais de Zul’Aman"] = {
1298014,
},
["Récupérer une pagoracine grimpante de Zul’Aman"] = {
1298016,
},
["Zatha’tek, souffle de corruption"] = {
1298023,
},
["Collecter une couvée d’œufs bien nourris"] = {
1298034,
},
["Collecter un amas d’œufs bien nourris"] = {
1298036,
},
["Collecter des œufs bien nourris"] = {
1298038,
},
["Collecter une couvée d’œufs en sommeil"] = {
1298040,
},
["Collecter un œuf en sommeil"] = {
1298042,
},
["Collecter un amas d’œufs en sommeil"] = {
1298048,
},
["Toxine de spore fantasmatique"] = {
1298052,
1298149,
1305920,
1305924,
},
["Invocation d’un méca-Gouffre 8002"] = {
1298053,
1298054,
},
["12.1 Delves - DevouringHost01 - V04 - Boss: Area Trigger"] = {
1298058,
},
["[DNT]Drum Left Playing"] = {
1298065,
},
["[DNT]Drum Right Playing"] = {
1298066,
},
["Conversation launch [DNT]"] = {
1298075,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Target Acquired"] = {
1298078,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Missile Targeting Aura"] = {
1298084,
},
["Jan’thrazet, le Crochâme"] = {
1298085,
1305366,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Periodic > Missile Targeting Aura"] = {
1298086,
},
["Porter du bois de barricade amani"] = {
1298088,
},
["Test – destruction de la plateforme principale"] = {
1298096,
},
["Traque-putride"] = {
1298097,
1298102,
1298104,
},
["[DNT] Generic Timer (30 sec)"] = {
1298098,
},
["Engagement dans l’équipage du second Nema"] = {
1298099,
},
["[DNT] Generic Timer Expired"] = {
1298100,
},
["10 % de points de vie"] = {
1298115,
},
["Kill Credit x1 (DNT)"] = {
1298129,
},
["[DNT] Generic Timer (3 mins)"] = {
1298136,
},
["Surveillance d’élite"] = {
1298148,
},
["Présences élites – Légion sombrétoile"] = {
1298150,
},
["Présences élites – Chevauche-dimension"] = {
1298151,
},
["Vague des marées"] = {
1298152,
1298154,
1298157,
},
["[DNT] Quest Complete: WQ"] = {
1298164,
},
["[DNT] Quest Complete: Rare"] = {
1298165,
},
["[DNT] Quest Complete: Event"] = {
1298166,
},
["[DNT] Quest Complete: World Boss"] = {
1298168,
},
["[DNT] Quest Complete: Overseer/Affix"] = {
1298172,
},
["[DNT] Quest Complete: Elite Rival"] = {
1298176,
},
["Flûte du héraut liécaille"] = {
1298210,
},
["[DNT] Quest Complete: WQ - Grand Theft Kaiju"] = {
1298213,
},
["[DNT] Quest Complete: WQ - Citadel WQs - Apply Ice Cube Aura"] = {
1298214,
},
["[DNT] Quest Complete: WQ - Complete + Update Auras/Phases/Interactions"] = {
1298216,
},
["Réaction poissonneuse"] = {
1298228,
1313303,
},
["Expéditions de Val"] = {
1298232,
},
["Expéditions de Naigtal"] = {
1298233,
},
["[DNT] Quest Complete: World Boss Heroic - Val"] = {
1298234,
},
["[DNT] Quest Complete: World Boss Heroic - Naigtal"] = {
1298235,
},
["Présence"] = {
1298244,
},
["Ordre glacial"] = {
1298248,
},
["Ordre perçant"] = {
1298249,
},
["Spirale de givre"] = {
1298250,
1298251,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Targeting KEN"] = {
1298272,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Missile KEN"] = {
1298274,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Spell Visual, Target Acquired"] = {
1298292,
},
["Section chancreuse"] = {
1298293,
1307279,
1307285,
1307292,
1307295,
1307335,
1307403,
1310746,
1310747,
1310748,
1312821,
1312822,
},
["12.1 Delves - Fungarians03 - V04 - Burrow A: Cleanse"] = {
1298298,
},
["[DNT] In Ragewater Springs"] = {
1298328,
},
["Double morsure"] = {
1298361,
1301065,
},
["Barrière de venin"] = {
1298372,
},
["Profanation de l’Autel annelé"] = {
1298381,
1298391,
1298393,
1298397,
1298399,
1298449,
1298452,
1298453,
1298594,
1298686,
1298690,
1298693,
1298701,
1298767,
1300893,
},
["Lire la tablette amani"] = {
1298382,
1303897,
},
["Toxine corrompue"] = {
1298395,
1298795,
},
["Rempart du protecteur"] = {
1298401,
1298402,
1298403,
},
["Pattern Test (DNT)"] = {
1298408,
1313306,
},
["12.1 Delves - Fungarians03 - V04 - Fungal Pharmacon: Summon, Underground A"] = {
1298429,
},
["Corrosive Victory [DNT]"] = {
1298430,
},
["12.1 Delves - Fungarians03 - V04 - Fungal Pharmacon: Spawn Spell, Underground A"] = {
1298431,
},
["Victoire corrosive"] = {
1298432,
1298433,
},
["Roc peint de la fête du Soleil"] = {
1298439,
},
["Ensemble : totems de feu de la fête du Soleil"] = {
1298441,
},
["Éruption de mojo"] = {
1298444,
1298577,
1298635,
1298637,
1300479,
1300480,
1300491,
1301288,
1301294,
1301303,
1301554,
},
["[DNT] Reset Appetizing Stacks"] = {
1298447,
},
["Rebond 2"] = {
1298524,
},
["[DNT] Beach ball charge 2"] = {
1298525,
},
["Bateau tamponneur"] = {
1298526,
},
["Récupérer un simulacre de l’Omnium de Haut-Soleil"] = {
1298527,
},
["[DNT] Beach Bird Spin"] = {
1298530,
},
["[DNT] Generic Timer (10 sec)"] = {
1298532,
},
["Butin rare"] = {
1298538,
1298540,
1298542,
},
["Objets pillés"] = {
1298543,
},
["[DNT] Quest Complete: Treasure"] = {
1298545,
},
["Courroux de Nalorakk"] = {
1298547,
1298548,
1298549,
},
["Generic Darker Screen (50%, Until Cancelled)"] = {
1298552,
},
["Generic Darker Screen (75%, Until Cancelled)"] = {
1298553,
},
["[DNT] Wave Tracker"] = {
1298560,
},
["AI Brain - Ula'tek - NPCs Interact - Ad on Aura: Hand Thrust and Trance"] = {
1298562,
},
["AI Brain - Ula'tek - Frilled Spitter: Anim Replace"] = {
1298563,
},
["AI Brain - Ula'tek - NPCs Interact - Advertiser: Spell Visual"] = {
1298567,
},
["[DNT] Naga Boss Marker"] = {
1298572,
1298946,
1316767,
},
["[DNT] Void Boss Marker"] = {
1298573,
1298947,
},
["AI Brain - Ula'tek - Spell Visual: Poison Puddle Barf"] = {
1298581,
},
["AI Brain - Ula'tek - Spell Visual: Poison Puddle Barf, Small"] = {
1298584,
},
["[DNT] Boss Marker Visual"] = {
1298589,
1298620,
},
["Bourrasque toxique"] = {
1298590,
1298592,
1298595,
},
["Destroy Shaja's Vial [DNT]"] = {
1298596,
},
["Souffle fourchu"] = {
1298603,
1298609,
1298610,
1302038,
},
["Mol-Loh"] = {
1298617,
},
["AI Brain - Ula'tek - Responding Snakes"] = {
1298628,
},
["AI Brain - Ula'tek - Initiator: Hypnotize Snakes"] = {
1298629,
},
["[DNT] Pick Up Item"] = {
1298631,
},
["12.1 Delves - HexTrolls01 - V04 - Venom Vapor: Spell Visual"] = {
1298641,
},
["Ordres d’hash’ey"] = {
1298647,
1298656,
},
["Dezi's Emetic Created - Push Loot [DNT]"] = {
1298652,
},
["Téléportation vers Naigtal"] = {
1298653,
1298655,
},
["Téléportation vers Val"] = {
1298657,
1298658,
},
["Émétique de Dezi"] = {
1298659,
},
["Barrage de haches"] = {
1298668,
1298669,
1298670,
1298762,
1298765,
},
["Fardeau résiduel"] = {
1298696,
1298697,
1298698,
1305993,
1306152,
},
["[DNT] Uninteractible"] = {
1298720,
},
["[DNT] Tortollan Kid Dive"] = {
1298721,
},
["[DNT] Defender Shenanigans - 01"] = {
1298739,
},
["[DNT] Defender Cover - 01"] = {
1298740,
},
["[DNT] Enemy"] = {
1298742,
},
["[DNT] Defender Shenanigans - 02"] = {
1298743,
},
["[DNT] Defender Shenanigans - 03"] = {
1298744,
},
["[DNT] Defender Shenanigans - 04"] = {
1298745,
},
["[DNT] Defender Cover - 02"] = {
1298746,
},
["[DNT] Defender Cover - 03"] = {
1298747,
},
["[DNT] Defender Cover - 04"] = {
1298748,
},
["[DNT] Tortollan Kid anim replacement"] = {
1298752,
},
["Morsure de givre digestive"] = {
1298763,
1298764,
},
["Délivrance sinistre"] = {
1298779,
},
["[DNT] Dive splash"] = {
1298787,
},
["Balayage écœurant"] = {
1298789,
},
["Parchemin de téléportation de Ruma"] = {
1298793,
1299297,
},
["Égarement"] = {
1298796,
},
["Repositionnement des queues tanks"] = {
1298804,
},
["Écraseur d’âmes corrodé"] = {
1298808,
},
["Charge de phalange"] = {
1298834,
1298842,
1298973,
1300466,
},
["[DNT] Scan For Item"] = {
1298844,
1298857,
1299178,
},
["Rupture corrompue"] = {
1298859,
1298860,
},
["Bénédiction de Tok’jara"] = {
1298863,
},
["[DNT] 12.0.5 Event - Prop Hunt - Game Over - End Score"] = {
1298864,
},
["[DNT] Energy Init"] = {
1298890,
1311545,
},
["[DNT] Energy Drain"] = {
1298892,
},
["[DNT] Energy Full Restore"] = {
1298893,
},
["[DNT] Vine Grip Gradual Slow Aura"] = {
1298895,
},
["[DNT]Brawler - Periodic For RP Swing"] = {
1298897,
1298898,
},
["Heurts brutaux"] = {
1298900,
1298901,
},
["Preuve de Maîtrise"] = {
1298902,
},
["Preuve d’Endurance"] = {
1298903,
},
["Amadouement"] = {
1298904,
},
["Lance de la championne"] = {
1298908,
1298909,
1298910,
1298915,
1298917,
},
["[DNT] Delete Item"] = {
1298918,
},
["Choc brutal"] = {
1298922,
1298924,
1298933,
},
["Pierrier"] = {
1298926,
},
["Cliquetis synchrones"] = {
1298931,
1298935,
},
["12.1 Delves - HexTrolls01 - V04 - Intro NPC: Talk to Me + Area Trigger"] = {
1298937,
},
["Dundunation"] = {
1298943,
1298950,
1299019,
},
["Accès de fureur"] = {
1298948,
},
["Faucheuse caudale"] = {
1298949,
},
["Baie des carapaces 195"] = {
1298954,
},
["Mascarade magique"] = {
1298957,
},
["Convaincre Rommath"] = {
1298960,
1298966,
1298977,
1298979,
1298980,
1298981,
},
["[DNT] Corruption Source"] = {
1298961,
},
["[DNT] Corruption Cancellation - 5 yd"] = {
1298964,
},
["[dnt] Block - Scan For Item"] = {
1298969,
},
["Rune pas-sauté"] = {
1298970,
1302209,
},
["12.1 Delves - HexTrolls01 - V04 - Springstep Rune: Delayed Trigger [Feather Fall]"] = {
1298975,
},
["12.1 Delves - HexTrolls01 - V04 - Rune: Spell Visual"] = {
1298982,
},
["12.1 Delves - HexTrolls01 - V04 - Rune: Interact [event]"] = {
1298983,
},
["12.1 Delves - HexTrolls01 - V04 - Chest, Rune: Interact, Missile"] = {
1298986,
},
["12.1 Delves - HexTrolls01 - V04 - Chest, Rune: Summon"] = {
1298987,
},
["Protocoles endurcis"] = {
1298989,
},
["Collier de greffombre reconverti"] = {
1298992,
1298993,
},
["12.1 Delves - HexTrolls01 - V04 - Gauntlet: Interact [event]"] = {
1299006,
},
["12.1 Delves - HexTrolls01 - V04 - Gauntlet: Spell Visual"] = {
1299007,
},
["[DNT] Elena Test Spell"] = {
1299012,
},
["Tempête sanglante"] = {
1299025,
},
["12.1 Delves - HexTrolls01 - V04 - Chest, Gauntlet: Summon"] = {
1299028,
},
["12.1 Delves - HexTrolls01 - V04 - Chest, Gauntlet: Interact, Missile"] = {
1299029,
},
["Support pour trophée de traque-proie"] = {
1299034,
},
["Tête-à-tête légendaire : Azta’rec"] = {
1299041,
1299681,
},
["Rempart d’Ula’tek"] = {
1299043,
},
["Récupérer Pépé"] = {
1299046,
},
["Jet courbé"] = {
1299073,
1299074,
},
["Impact chaotique"] = {
1299077,
1299078,
1299079,
1315287,
},
["Poing arcanique"] = {
1299087,
},
["Crochet-venin chatoyant"] = {
1299089,
},
["Ornemental - Monture spéciale (avec cible)"] = {
1299097,
},
["[DNT] Ancient Foe Slain Toast"] = {
1299102,
},
["[DNT] Medium Event Completed Toast"] = {
1299103,
},
["[DNT] Major Event Completed Toast"] = {
1299104,
},
["[DNT] Active Participant Check - Test"] = {
1299109,
},
["Impulsion féroce"] = {
1299125,
1299133,
},
["Seamless Test (DNT)"] = {
1299126,
1299131,
},
["Récupérer la grange d’automne de la marche de l’Ouest"] = {
1299150,
},
["Récupérer la grange de printemps de la marche de l’Ouest"] = {
1299151,
},
["12.1 Delves - HexTrolls01 - V04 - Rune Chest: Targeting"] = {
1299152,
},
["Venin synchrone"] = {
1299154,
1299155,
1299189,
1299998,
1299999,
},
["Cible de Flamme de la purification"] = {
1299183,
1299198,
1299229,
1299231,
},
["Crochet à venin"] = {
1299187,
},
["Flagellation venimeuse"] = {
1299188,
},
["Fragmentation de l’esprit"] = {
1299190,
1299191,
1299192,
},
["Tue pour moi !"] = {
1299193,
1299217,
},
["Heurt de cascabelle"] = {
1299206,
},
["Élément de décoration Pépé"] = {
1299212,
},
["[DNT] Summon Treasure Dundun [N]"] = {
1299215,
},
["[DNT] Summon Treasure Dundun [E]"] = {
1299218,
},
["[DNT] Summon Treasure Dundun [S]"] = {
1299219,
},
["[DNT] Summon Treasure Dundun [W]"] = {
1299221,
},
["Typhon déchaîné"] = {
1299234,
1299240,
1299244,
},
["Présence indomptable"] = {
1299251,
1299252,
},
["[DNT] Abundance - Impact Only"] = {
1299253,
},
["Abondance – Retour de projectile"] = {
1299254,
},
["Ssnek’zali"] = {
1299255,
},
["[DNT] Ritual Barrier Visual"] = {
1299263,
},
["Récupérer la cuisine de Hurlevent"] = {
1299265,
},
["Guillotine sinistre"] = {
1299266,
1299267,
1299296,
1299390,
1299392,
1299410,
1307652,
},
["[DNT] Defenders Bark"] = {
1299278,
},
["[DNT] Corruption Cancellation - 7 yd"] = {
1299279,
},
["[DNT] Corruption Cancellation - 10 yd"] = {
1299280,
},
["Exécution sinistre"] = {
1299301,
},
["Visuel Q2"] = {
1299304,
},
["Quest Completion Clone Event Spell - Ruma's Satchel Teleport VFX [DNT]"] = {
1299305,
},
["Fusillade arcanique"] = {
1299307,
1299308,
1299309,
1299310,
},
["Présentoir du solstice d’été"] = {
1299311,
1299912,
1299928,
},
["[DNT] Cleansing Progress in Scenario"] = {
1299312,
},
["Voir les portes d’hast"] = {
1299319,
},
["12.1 Delves - HexTrolls01 - V04 - Intro NPC: End Second Taxi"] = {
1299320,
},
["12.1 Delves - HexTrolls01 - V04 - Venom Vapor/Gauntlet: Firenado"] = {
1299324,
},
["Placer le ballon"] = {
1299336,
},
["Frapper le ballon"] = {
1299338,
},
["Tabard de l’Alliance temporaire"] = {
1299384,
},
["Tabard de la Horde temporaire"] = {
1299385,
},
["Invocation de trésor abondant"] = {
1299386,
1299387,
1299388,
},
["Crochet du cobra"] = {
1299389,
},
["Transporter le bâton"] = {
1299394,
},
["Vague astrale"] = {
1299406,
},
["Enchaînement du cobra"] = {
1299409,
},
["[DNT] Val - Impotus - Post-Questline Title Change"] = {
1299412,
},
["Récupérer une torche de rotation d’Eskrokar"] = {
1299420,
},
["Récupérer une plateforme de transport voilumière"] = {
1299424,
},
["Récupérer une bannière de guerre de troupe effulgente"] = {
1299426,
},
["Récupérer une barricade dorée de défense effulgente"] = {
1299429,
},
["Réparation de la protection"] = {
1299442,
},
["[DNT] Val - Ch2Q03 - Turn in Cosmetic Phase"] = {
1299450,
},
["[DNT]Amani Ghost Stalker Spawner Left"] = {
1299451,
1299452,
1299454,
},
["[DNT] Generic Timer (1 min)"] = {
1299453,
},
["[DNT]Amani Ghost Stalker Spawner Right"] = {
1299455,
1299456,
1299460,
},
["Attache liée au treillis"] = {
1299457,
1299458,
1299543,
},
["Comptoir à parasols"] = {
1299459,
},
["Effluve corrosif"] = {
1299462,
1299463,
1303373,
},
["Angoisse nécrotique"] = {
1299466,
1299467,
},
["Contrôleur de phase"] = {
1299471,
},
["Restauration des points de vie du boss entre deux phases"] = {
1299472,
},
["Phase de bosse – zéro point de vie"] = {
1299473,
},
["[DNT] Knock Backwards (movement force) [no visual]"] = {
1299474,
},
["[DNT] Over the Net!"] = {
1299475,
},
["AI Brains - Talk, Question, Yes, No [SITTING GROUND] - Pt 01 - Breakable [DNT]"] = {
1299476,
},
["Affixes de créatures"] = {
1299478,
},
["(DNT) World Quests and Events"] = {
1299480,
1299482,
1299487,
1299489,
},
["(DNT) Rares and Elites"] = {
1299481,
1299483,
1299488,
1299490,
},
["Frappe cassante"] = {
1299493,
1299494,
1299495,
},
["Domination de la matière noire"] = {
1299496,
1299497,
1299498,
},
["Simulacre de l’Omnium de Haut-Soleil"] = {
1299503,
1300727,
},
["Arsenal : armement sancteforge"] = {
1299505,
},
["Jugement antique"] = {
1299506,
},
["Fonginnet"] = {
1299508,
},
["Vainqueur"] = {
1299509,
},
["Balise de foyer voilumière"] = {
1299513,
1299514,
},
["Balise de rappel voilumière"] = {
1299515,
1299516,
1299517,
1300188,
1300189,
},
["Liseuse de runes voilumière"] = {
1299518,
},
["Matrice de divination de technomancie"] = {
1299519,
},
["Essence de Jan’alai"] = {
1299523,
},
["Cœur venimeux"] = {
1299526,
},
["[DNT] Queue for Cursed Keepsake"] = {
1299529,
1308061,
1308075,
1308114,
1308261,
1308276,
},
["Sous-pièce d’abondance"] = {
1299537,
},
["Armure de glace"] = {
1299546,
},
["Expérience de compagnon d’abondance"] = {
1299553,
},
["Élément de décoration d’abondance"] = {
1299554,
},
["Fournitures d’abondance"] = {
1299555,
},
["Trombe furieuse"] = {
1299561,
1299626,
1299628,
1299646,
1303627,
},
["Assaut dimensionnel"] = {
1299567,
1299568,
},
["Dépenses vitales"] = {
1299572,
},
["Terres et mers maudites"] = {
1299580,
},
["Frappes de phase"] = {
1299593,
},
["[DNT] Kite Ping"] = {
1299599,
},
["Message"] = {
1299603,
1299649,
1299652,
1299653,
1299654,
1299655,
},
["Poisons accumulés"] = {
1299617,
1299618,
1299619,
},
["Récupérer une console sancteforge du grand artificier"] = {
1299662,
},
["Récupérer un briseur de siège sancteforge non alimenté"] = {
1299665,
},
["Conjuration"] = {
1299673,
1299722,
},
["L’Abreuvoir"] = {
1299690,
},
["Libérer l’esprit amani"] = {
1299704,
1299706,
1299708,
1299709,
1299712,
1299747,
1299748,
},
["Récupérer une bougie d’adoration amani"] = {
1299718,
},
["Récupérer des bougies de rituel amani"] = {
1299720,
},
["Simulateur de déchiffrement des données"] = {
1299723,
},
["Vague de soins supérieurs"] = {
1299745,
},
["Déchaînement spirituel"] = {
1299749,
},
["Malédiction entortillâme"] = {
1299750,
1300238,
1303159,
1310021,
},
["Poussez !"] = {
1299751,
},
["[DNT]Morzahi Checker"] = {
1299752,
},
["[DNT]Morzahi Intro"] = {
1299753,
},
["[DNT]Spirits Exit"] = {
1299755,
},
["Incubation toxique"] = {
1299757,
1299758,
1299759,
1299760,
1299761,
1299762,
1299763,
1299919,
1300011,
1311646,
1314845,
1314846,
},
["Faveur de la mère"] = {
1299764,
},
["[DNT] Boss Delay"] = {
1299770,
1300377,
},
["[DNT] Return to Razorwind"] = {
1299771,
},
["12.1 Delves - All - Ula'tek Poison Pools: Aerial Conditioning"] = {
1299772,
},
["Téléportation hors du souvenir maudit"] = {
1299774,
},
["Nuages toxiques"] = {
1299777,
},
["Saccage ursin"] = {
1299828,
1299955,
1299959,
1300045,
1300769,
1304641,
1305055,
},
["Rupture venimeuse"] = {
1299838,
},
["[DNT] Fireball Puddle Impact, Small"] = {
1299857,
},
["Vortex étincelant"] = {
1299860,
1310690,
},
["[DNT] Water Splash"] = {
1299864,
},
["[DNT] Player Wave Tracker Hack"] = {
1299868,
},
["Venin tortollan"] = {
1299878,
1299892,
1299895,
},
["Quest Accept - Update Phase Shift if NOT in Tokka's Landing [DNT]"] = {
1299889,
},
["Quest Accept - Update Phase Shift if NOT in The Forum [DNT]"] = {
1299894,
},
["Gerbe venimeuse"] = {
1299902,
1300044,
1300107,
1300147,
},
["Lancer le disque"] = {
1299903,
},
["Éruption de néant"] = {
1299905,
1299913,
},
["Illusion : floraison solaire estivale"] = {
1299923,
},
["Secrets gangrenés : spécialisation Dévoration choisie"] = {
1299931,
},
["Assaut vindicatif"] = {
1299940,
1300326,
},
["Déluge toxique"] = {
1299960,
1299967,
1300126,
1300131,
1300137,
1300142,
1309275,
1309277,
1309279,
},
["Croc-du-ciel topaze"] = {
1299961,
},
["Croc-du-ciel dos-pourpre"] = {
1299963,
},
["Croc-du-ciel émeraude"] = {
1299965,
},
["Coup de venin"] = {
1299966,
},
["Cœur en combustion"] = {
1299975,
},
["Tête d’Ula’tek submergée"] = {
1299977,
},
["Éternité entortillée"] = {
1299988,
1300514,
1300521,
1300524,
1300976,
1301030,
1303157,
1308227,
1308239,
1308240,
1308241,
1308242,
1308243,
1308244,
1308248,
1308249,
1310020,
},
["Cosmetic - UseStanding Breakable (Holy)"] = {
1300007,
},
["Mot de pouvoir : Bouclier (vision révélatrice)"] = {
1300008,
},
["Bouclier du Vide (vision révélatrice)"] = {
1300009,
},
["Alcool sans alcool"] = {
1300021,
},
["Humeur rampante"] = {
1300036,
1300090,
1300251,
1300252,
1300253,
1300254,
1300255,
1300256,
1300257,
1300258,
},
["Invocation de Gal’fon"] = {
1300041,
},
["Regard de Gal’fon"] = {
1300042,
1300159,
},
["Récupérer une grande barricade de Maruukaï"] = {
1300051,
},
["Invocation de Let’aka"] = {
1300056,
},
["Présence réconfortante de Let’aka"] = {
1300057,
1300160,
},
["Parchemin de souffle profond"] = {
1300058,
},
["Basilics d’Ula’tek"] = {
1300061,
},
["Stratagème dans les ombres"] = {
1300064,
1300067,
1300078,
1300079,
1304638,
1304837,
},
["<DNT> Eligible for Storytime"] = {
1300066,
},
["Parchemin du voilier"] = {
1300069,
},
["[DNT] Pathway Tile - Area Trigger"] = {
1300072,
},
["[DNT] Tile Activate"] = {
1300074,
},
["[DNT] Create Area Trigger - Cancel Nearby Player Baraat Guardian"] = {
1300077,
},
["Fourberie de prédateur"] = {
1300088,
1300101,
1300105,
1300120,
1300122,
1300198,
1300206,
1300218,
1300687,
1300765,
1301753,
1301761,
1301811,
1303625,
},
["[DNT] Create Capture Point Area Trigger"] = {
1300091,
},
["[DNT] Random Amani Guardian Summon"] = {
1300092,
1307598,
},
["[DNT] Invalidate Baraat Guardian Aura"] = {
1300093,
},
["[DNT] Ping Bone Pile"] = {
1300095,
},
["[DNT] Bone Pile Area Aura"] = {
1300096,
},
["Complete Corpesburster Achievement [DNT]"] = {
1300100,
},
["Test de maintien de l’invocation"] = {
1300113,
},
["Maintain Summon Test 2. Summoning"] = {
1300115,
},
["Bourrasque tourbillonnante"] = {
1300116,
1300117,
},
["12.1 Delves - Ethereals02 - V04 - Snake: Spawn [Periodic, FX + Area Trigger]"] = {
1300123,
},
["Push Hidden Aura Actionset [DNT]"] = {
1300129,
},
["12.1 Curse Surge - Hidden Aura - Thaze'ala"] = {
1300132,
},
["[DNT] Lost Arvillo Event"] = {
1300133,
},
["12.1 Curse Surge - Hidden Aura - Gal'fon"] = {
1300134,
},
["12.1 Curse Surge - Hidden Aura - Let'aka"] = {
1300135,
},
["[DNT] Ping Minchi - Heart"] = {
1300144,
},
["Éclosion funeste"] = {
1300146,
1300194,
1300195,
1300201,
1306862,
},
["Boule de venin"] = {
1300150,
},
["Piétinement suintant"] = {
1300162,
1300166,
1300167,
1304836,
1304838,
1304839,
},
["Rune de Vantus : Embourbe-pourri"] = {
1300173,
1300174,
},
["[DNT]Area Trigger visual"] = {
1300190,
},
["JdR Bulle de dialogue"] = {
1300208,
1302719,
1302722,
},
["[DNT] Talking Head Conversation Root of Survival"] = {
1300213,
},
["Éléments fluides"] = {
1300219,
},
["Tremblefouir"] = {
1300227,
1300228,
},
["Puissance dévorante"] = {
1300250,
},
["Sombre floraison"] = {
1300259,
1300260,
1300261,
1300262,
},
["Phéromones funécailles"] = {
1300264,
1300265,
},
["Récupérer une barricade de Maruukaï"] = {
1300266,
},
["Récupérer une barricade oblique de Maruukaï"] = {
1300268,
},
["Récupérer une balle préférée de bakar"] = {
1300270,
},
["Récupérer une table de Maruukaï en bois"] = {
1300272,
},
["Récupérer une table de banquet de Maruukaï"] = {
1300274,
},
["Récupérer un fourneau de cuisine de Maruukaï"] = {
1300277,
},
["Récupérer un tapis de sieste de bakar"] = {
1300279,
},
["Récupérer un grand tapis ouvragé de khanam"] = {
1300281,
1300283,
},
["Récupérer un panier de stockage de Maruukaï"] = {
1300285,
},
["Récupérer un panier de stockage ouvert de Maruukaï"] = {
1300287,
},
["Récupérer un en-cas de bakar"] = {
1300289,
},
["Récupérer un repas de bakar"] = {
1300291,
},
["Récupérer un plateau de nourriture et d’eau pour mascotte"] = {
1300293,
},
["Ohn'ahran Plains Endeavor [DNT]"] = {
1300295,
},
["Coquille funécaille"] = {
1300310,
1300312,
1300314,
1305049,
},
["Lâcher le gros œuf"] = {
1300324,
1300444,
},
["Funécaille affamé"] = {
1300325,
1303405,
},
["Sceau d’Akil’zon"] = {
1300348,
1313723,
1313740,
},
["[DNT] Send Soul"] = {
1300363,
},
["[DNT] Vine Grip Knockback"] = {
1300367,
},
["Force de la chevauchée implacable"] = {
1300369,
},
["[DNT]Cosmetic missile"] = {
1300371,
1300379,
1306336,
1306339,
1306344,
1310492,
},
["Vigilant vacant"] = {
1300386,
},
["Testament"] = {
1300397,
},
["Crachat énergisé"] = {
1300400,
1300408,
1300411,
1300420,
1301229,
1301552,
},
["[DNT] Vine Grip Movement Force"] = {
1300421,
},
["Lames tranchantes"] = {
1300463,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Stake: Spawn, FX"] = {
1300476,
},
["Plongeon de spore"] = {
1300482,
},
["[DNT] Showdowns - Val - Ch1 Q03 - On Abandon (JTL)"] = {
1300487,
},
["Œufs funécailles"] = {
1300489,
},
["[DNT] Ping Soul Guardian"] = {
1300492,
},
["Chasse malveillante"] = {
1300503,
1308781,
},
["Téléportation vers le point de départ de la phase 3"] = {
1300533,
1300534,
1300583,
1300584,
1314455,
},
["[DNT] Salty Souvenir - In Position"] = {
1300535,
1300537,
1300539,
},
["Parchemin du Souvenir salé"] = {
1300536,
1300538,
1300540,
},
["[SNT] Souvenir salé"] = {
1300542,
},
["Faveur offerte"] = {
1300559,
},
["Projectile favorable"] = {
1300572,
},
["Barrage suintant"] = {
1300596,
1300601,
},
["[DNT] Grant Feather"] = {
1300600,
},
["[DNT] Q01 Ch03 - Step 01 Credit"] = {
1300607,
},
["Détortillé"] = {
1300612,
},
["[DNT] Despawn Split Snakes"] = {
1300619,
},
["Annuler la quête associée"] = {
1300645,
},
["Confirmer"] = {
1300654,
1300657,
},
["Édit implacable"] = {
1300662,
},
["À cran"] = {
1300670,
},
["Colère de Jan’alai"] = {
1300672,
},
["[DNT] Mosquito Cosmetic"] = {
1300673,
1303889,
},
["Bourbe de maléfice"] = {
1300677,
1300684,
1300695,
1302154,
},
["Cliquetis toxique"] = {
1300679,
1300682,
},
["Bouclier vengeur"] = {
1300681,
},
["[DNT] Reform Boss Cosmetic"] = {
1300683,
1305417,
},
["Étranglement de l’âme"] = {
1300685,
},
["Réprimande sanglante"] = {
1300690,
},
["Prêt à tirer : Tir explosif"] = {
1300701,
},
["Taillombre"] = {
1300702,
1300708,
1300714,
},
["Test – suppression des œufs"] = {
1300741,
},
["[DNT] Place Tomalley"] = {
1300745,
},
["Invocation de faveur imposante"] = {
1300756,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
