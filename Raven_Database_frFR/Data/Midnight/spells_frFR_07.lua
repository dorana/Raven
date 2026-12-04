local _, database = ...
if database.expansion ~= "Midnight" or database.locale ~= "frFR" then return end

local spells = {
["Assaut intensifié"] = {
141396,
},
["Vent givrant"] = {
141397,
},
["Mode artillerie"] = {
141400,
246301,
},
["Artillerie de précision"] = {
141401,
},
["Invocation de H2-0"] = {
141402,
},
["Création de kyparite"] = {
141406,
},
["Invocation de Mare de feu"] = {
141408,
},
["Invocation de Geler sur place"] = {
141409,
},
["Frappe d’artillerie"] = {
141411,
141417,
141422,
141472,
141473,
141474,
141475,
141476,
141477,
141478,
141479,
160298,
160299,
162075,
162077,
164399,
188736,
217107,
217145,
262888,
278038,
278039,
278040,
},
["Livres déchirés"] = {
141412,
},
["Soutien mutuel"] = {
141414,
},
["Sagesse de Hekima"] = {
141423,
},
["Giclée de poison"] = {
141427,
},
["Blizzard à glacer les os"] = {
141428,
},
["Minuscules coupures de papier"] = {
141429,
},
["Boulette de papier"] = {
141431,
},
["Fin de la scène"] = {
141432,
},
["P’tit méchant loup"] = {
141433,
},
["Gardien de ménagerie"] = {
141434,
},
["Abyssal du Néantespace"] = {
141435,
},
["Capitaine des flots"] = {
141436,
},
["Ondulin souillé"] = {
141437,
},
["Maléficiés pour de bon"] = {
141444,
},
["Traqueur de Glissecroc"] = {
141446,
},
["Saccageur de poche"] = {
141447,
},
["Implorateur du vide inférieur"] = {
141448,
},
["Jeune faucon-phénix"] = {
141449,
},
["Tito"] = {
141450,
},
["Diablotin diabolique"] = {
141451,
438822,
},
["50% Threat Reduction"] = {
141453,
},
["Path of the Last Emperor: Summon Climbing Rope Bunny"] = {
141460,
},
["Sagesse de l’empereur"] = {
141464,
},
["Sang de né-des-morts"] = {
141466,
141469,
141500,
},
["Coupure du papier"] = {
141467,
},
["Explosion de sabotage"] = {
141468,
},
["Ciseaux tranchants"] = {
141470,
141471,
},
["Larmes de Neltharion"] = {
141483,
141505,
143303,
143304,
143305,
143306,
},
["Fusée de mortier"] = {
141486,
141487,
},
["Invocation de Colère embrasée"] = {
141488,
},
["Poudre aveuglante de classe assassin"] = {
141495,
141498,
141515,
},
["Eau dans le réservoir"] = {
141496,
},
["Test Event Trigger"] = {
141497,
},
["Goutte d’eau"] = {
141499,
},
["Défi de Yu’lon"] = {
141501,
141518,
141519,
141520,
141521,
141522,
141523,
141524,
141525,
141526,
141527,
},
["Porte de l'or"] = {
141503,
167588,
},
["Phase Placement Script YU'LON"] = {
141506,
},
["Évaporer"] = {
141507,
437450,
450853,
461542,
464311,
464315,
464320,
1266473,
},
["Poudre éclipsante de classe assassin"] = {
141508,
141509,
141516,
},
["Règne du feu"] = {
141510,
141511,
141512,
141513,
142017,
142348,
143603,
143604,
},
["Tonneau orange"] = {
141514,
},
["Phase Prevention Aura - Jade Temple"] = {
141529,
},
["Path of the Last Emperor: Rope Anchor Visual"] = {
141530,
},
["Phase 01 Detector"] = {
141535,
141676,
141761,
141822,
},
["Voie du dernier empereur"] = {
141543,
},
["Phase 02 Detector"] = {
141549,
141678,
141765,
141824,
},
["Alliance Visual"] = {
141551,
162651,
178737,
178738,
},
["Horde Visual"] = {
141555,
162660,
178736,
178739,
},
["Méca-armure : Alpha"] = {
141558,
},
["Face à Trancherictus"] = {
141560,
},
["Force Player to Summon H2-0"] = {
141568,
},
["Phase 03 Detector"] = {
141569,
141684,
141768,
141826,
},
["Summon Sunwalker Dezco"] = {
141570,
},
["Phase 04 Detector"] = {
141572,
141687,
141773,
141828,
},
["Phase 05 Detector"] = {
141573,
141692,
141779,
141830,
},
["Phase 06 Detector"] = {
141574,
141697,
141781,
141833,
},
["Phase 07 Detector"] = {
141575,
141699,
141783,
141835,
},
["Phase 08 Detector"] = {
141576,
141701,
141786,
141837,
},
["Invocation de l’image d’Irion"] = {
141591,
141593,
141595,
141596,
141603,
141605,
141670,
},
["Phase 09 Detector"] = {
141592,
141704,
141788,
141839,
},
["Phase 10 Detector"] = {
141594,
141707,
141792,
141841,
},
["Victoire de Lei Shi"] = {
141597,
},
["Camouflé"] = {
141606,
141610,
343019,
},
["Alpha Fade Out"] = {
141608,
168015,
},
["Haine en fusion"] = {
141612,
141614,
143400,
},
["Eau ionisée"] = {
141613,
},
["Arme"] = {
141617,
141638,
257068,
262327,
263052,
263053,
396653,
419889,
419890,
419891,
419892,
420072,
420073,
420074,
420075,
423956,
423957,
423958,
423959,
423960,
},
["Déflagration d'éclairs de givre"] = {
141621,
},
["Riposte embrasée"] = {
141624,
},
["Rassembler les explosifs"] = {
141640,
179701,
},
["Barricade de Dranosh’ar explorée"] = {
141642,
},
["Invocation de Baril d’explosifs"] = {
141644,
159741,
159742,
159743,
159744,
159746,
},
["C’était moins une !"] = {
141647,
},
["Traqué"] = {
141648,
303524,
303526,
},
["\"A Little Field Work\" - Completion Credit"] = {
141652,
},
["Ecroulement en arc"] = {
141653,
},
["Remove Scouting Dranosh'ar and Clean-Up"] = {
141654,
},
["Saut d’Irion"] = {
141655,
},
["Création de feuille de thé vert"] = {
141656,
},
["Création de pavot de pluie"] = {
141657,
},
["Création d’herbe à soie"] = {
141658,
},
["Création de lys des neiges"] = {
141659,
},
["Création de berluette"] = {
141660,
},
["Création d’herbe désacralisée"] = {
141661,
},
["Rage primordiale"] = {
141663,
204276,
243818,
244812,
264667,
272678,
275200,
288267,
288269,
289520,
357650,
368511,
1242159,
},
["Sang sombre"] = {
141665,
142150,
},
["Défi de Xuen"] = {
141666,
141671,
141677,
141680,
141685,
141690,
141695,
141698,
141700,
141703,
141706,
},
["Cosmetic - Kneel+Work Breakable"] = {
141667,
},
["Cosmetic - Kneel + Skinning Breakable"] = {
141668,
},
["Phase Placement Script XUEN"] = {
141669,
},
["Image"] = {
141672,
231619,
},
["Image masquée"] = {
141673,
},
["Phase Prevention Aura - Tiger Temple"] = {
141675,
},
["Orb of Power (Create Area Trigger)"] = {
141682,
},
["Orb of Power (Creature Visual)"] = {
141683,
},
["Orbe de guérison"] = {
141688,
},
["Orb of Healing (Creature Visual)"] = {
141689,
},
["Orb of Healing (Create Area Trigger)"] = {
141691,
},
["Présence de né-des-dragons"] = {
141696,
141705,
142487,
},
["Summon Healing Orb A (DNT)"] = {
141702,
},
["Colle très collante"] = {
141708,
},
["Soufre en fusion"] = {
141709,
141710,
141716,
141717,
184404,
},
["Invocation de Pilleur de caravanes"] = {
141714,
},
["Summon Healing Orb B (DNT)"] = {
141718,
},
["Summon Healing Orb C (DNT)"] = {
141719,
},
["Summon Healing Orb D (DNT)"] = {
141720,
},
["Summon Destruction Orb A (DNT)"] = {
141721,
},
["Summon Destruction Orb B (DNT)"] = {
141723,
},
["Summon Destruction Orb C (DNT)"] = {
141724,
},
["Summon Destruction Orb D (DNT)"] = {
141725,
},
["Pierre de Zulu"] = {
141728,
141734,
},
["Launch Task: Scorpar Husks"] = {
141729,
},
["Launch Task: Wooly Clefthoof Pelts"] = {
141730,
},
["Launch Task: Thunderlord Insignias"] = {
141731,
},
["Launch Task: Warm Frostpear Bulbs"] = {
141732,
},
["Launch Task: Kill Gron"] = {
141733,
},
["Add Summon Visual"] = {
141735,
},
["Lorewalker Cho Summons"] = {
141738,
},
["Défi accepté"] = {
141743,
},
["Baume vile-langue"] = {
141746,
},
["Add Summon Visual Wrapper"] = {
141747,
},
["Nuage de venin"] = {
141750,
142561,
156491,
156508,
156510,
},
["Zulu"] = {
141752,
},
["Invocation de Vol’jin"] = {
141755,
284180,
284480,
285299,
},
["Défi de Niuzao"] = {
141756,
141758,
141764,
141766,
141772,
141777,
141780,
141782,
141784,
141787,
141791,
},
["Phase Placement Script NIUZAO"] = {
141757,
},
["Phase Prevention Aura - Ox Temple"] = {
141759,
},
["Attacher la corde"] = {
141760,
141790,
141814,
141907,
141908,
421509,
421523,
421524,
421529,
421530,
421531,
421533,
},
["Path of the Last Emperor: Cancel Lead Climber"] = {
141762,
},
["Sac à dos"] = {
141763,
472705,
},
["Torche vile-langue"] = {
141767,
141769,
},
["Scene: Battle of Razor Hill Prelude"] = {
141774,
},
["Scene: Battle of Razor Hill Prelude - Clean Up"] = {
141776,
},
["Flèche ardente"] = {
141785,
},
["Gahz’rooki"] = {
141789,
},
["Frappe vile-langue"] = {
141794,
},
["Invocation de parangon : Skeer"] = {
141795,
},
["Invocation de parangon : Hisek"] = {
141796,
},
["Invocation de parangon : Ka’roz"] = {
141797,
},
["Invocation de parangon : Korven"] = {
141798,
},
["Invocation de parangon : Kaz’tik"] = {
141799,
},
["Invocation de parangon : Xaril"] = {
141800,
},
["Invocation de parangon : Rik’kal"] = {
141801,
},
["Invocation de parangon : Iyyokuk"] = {
141802,
},
["Invocation de parangon : Kil’ruk"] = {
141803,
},
["Summon Paragons"] = {
141804,
},
["Porte un bandeau"] = {
141805,
},
["Porte une bombe"] = {
141806,
247050,
454619,
466496,
1279688,
},
["Phase Prevention Aura - Crane Temple"] = {
141808,
},
["Défi de Chi Ji"] = {
141813,
141821,
141823,
141825,
141827,
141829,
141831,
141834,
141836,
141838,
141840,
},
["Phase Placement Script CHI-JI"] = {
141815,
},
["Caravan Credit Cover"] = {
141816,
},
["Lance décochée"] = {
141818,
261710,
},
["Lancer de Sombrelance"] = {
141819,
},
["Porte quelque chose"] = {
141842,
},
["Imprégnation d’armure - Ceinture"] = {
141843,
},
["Ne bouge plus, caravane !"] = {
141848,
},
["Invocation de la rapière"] = {
141849,
},
["Œil composé"] = {
141852,
148651,
},
["Jambes puissantes"] = {
141853,
143963,
143964,
148608,
148650,
},
["Maître de l’ambre"] = {
141854,
142616,
148649,
},
["Esprit dominant"] = {
141855,
148648,
205367,
},
["Vastes connaissances alchimiques"] = {
141856,
148656,
},
["Savant fou"] = {
141857,
143277,
144829,
148654,
433079,
},
["Ingénieux"] = {
141858,
148653,
},
["Imprégnation d’armure - Cuirasse"] = {
141861,
},
["Imprégnation d’armure - Bottes"] = {
141863,
},
["Imprégnation d’armure - Gants"] = {
141864,
},
["Imprégnation d’armure - Heaume"] = {
141865,
},
["Imprégnation d’armure - Jambières"] = {
141866,
},
["Imprégnation d’armure - Epaules"] = {
141867,
},
["Clean Up Phase"] = {
141869,
142020,
},
["Test OG Visual Effect"] = {
141871,
},
["Appel d’élémentaire"] = {
141872,
},
["Target in Combat (DNT)"] = {
141875,
},
["Attach Cannon Ball 1"] = {
141879,
},
["Attach Cannon Ball 2"] = {
141880,
},
["Attach Cannon Ball 3"] = {
141881,
},
["Ruée vile-langue"] = {
141882,
141883,
141884,
},
["Attach Battery 1"] = {
141887,
},
["Attach Battery 2"] = {
141888,
},
["Fixer le poney gonflable"] = {
141889,
},
["Dégager le maître d’un coup de pied"] = {
141890,
},
["Fixer le jaune d’œuf"] = {
141891,
},
["Poney gonflable"] = {
141898,
271676,
},
["Batterie"] = {
141904,
153016,
153026,
208248,
1217260,
1234440,
},
["Jaune d’œuf craché"] = {
141912,
},
["Jaune d’œuf"] = {
141914,
},
["Path of the Last Emperor: Climbing Rope"] = {
141915,
},
["Réducteur de corps complets"] = {
141917,
},
["Cosmetic - Beam (Purple)"] = {
141922,
},
["Trigger to Nazgrim"] = {
141924,
},
["Trigger to Riko"] = {
141925,
},
["Trigger to Dark Shaman"] = {
141926,
},
["Basic Damage: Bronze"] = {
141927,
},
["Douleurs grandissantes"] = {
141928,
},
["Mot de pouvoir : Arrrr"] = {
141929,
141959,
},
["La vie en couleur"] = {
141930,
142458,
142459,
142460,
142461,
142462,
142463,
},
["Faire un vrai Irion"] = {
141935,
},
["Invocation de foret de transition"] = {
141936,
},
["Lancer le boulet de canon"] = {
141937,
},
["Adds: Skeer"] = {
141938,
},
["Adds: Hisek"] = {
141939,
},
["Adds: Ka'roz"] = {
141940,
},
["Adds: Korven"] = {
141941,
},
["Adds: Kaz'tik"] = {
141942,
},
["Adds: Xaril"] = {
141943,
},
["Adds: Rik'kal"] = {
141944,
},
["Adds: Iyyokuk"] = {
141945,
},
["Adds: Kil'ruk"] = {
141946,
},
["Equipement d’espionnage : Pas de l’ombre"] = {
141948,
141953,
},
["Lancer la batterie"] = {
141949,
},
["Lancer le poney gonflable"] = {
141951,
385282,
465173,
},
["ENORME EXPLOSION"] = {
141954,
},
["Save/Dismiss Target Pet"] = {
141955,
},
["Path of the Last Emperor: Cancel Helping Seer Hao"] = {
141957,
},
["Trigger Player Defeat"] = {
141958,
143035,
},
["Dés de pirate maudit"] = {
141961,
142060,
},
["Clean up Adds"] = {
141963,
},
["Auto-immolation"] = {
141964,
},
["Bénédiction du pirate"] = {
141968,
},
["Tambours spirituels de Sen’jin"] = {
141970,
},
["Caravan Credit 01"] = {
142001,
},
["Escorte de la caravane"] = {
142003,
},
["Caravan Credit 02"] = {
142006,
},
["Caravan Credit 03"] = {
142007,
},
["Caravan Credit 04"] = {
142008,
},
["Caravan Credit 05"] = {
142009,
},
["Caravan Credit 06"] = {
142010,
},
["Caravan Credit 07"] = {
142011,
},
["Caravan Credit 08"] = {
142012,
},
["Caravan Credit 09"] = {
142013,
},
["Caravan Credit 10"] = {
142014,
},
["Trigger Player Victory"] = {
142019,
},
["Fluide vivant"] = {
142028,
},
["Horreur visqueuse"] = {
142029,
},
["Crassouillet"] = {
142030,
},
["Marque noire"] = {
142037,
257004,
257005,
},
["Barrage de cocktails Molotov"] = {
142041,
142042,
142044,
},
["En train de brûler"] = {
142043,
},
["Summon Vol'jin and Baine"] = {
142045,
142051,
},
["Appel de l’escouade de sapeurs"] = {
142056,
142076,
},
["Malédiction des hautes mers"] = {
142059,
},
["Jet de dé maudit"] = {
142061,
},
["Mod Scale -10%"] = {
142062,
},
["Basic Damage: Silver"] = {
142063,
},
["Basic Damage: Gold"] = {
142064,
},
["Basic Damage: Endless"] = {
142065,
},
["Trigger Advice 01"] = {
142066,
},
["Trigger Advice 02"] = {
142067,
},
["Trigger Advice 03"] = {
142068,
},
["Trigger Advice 04"] = {
142069,
},
["Trigger Advice 05"] = {
142070,
},
["Trigger Advice 06"] = {
142071,
},
["Enflammer la mèche"] = {
142072,
},
["Deckstrier ailé"] = {
142073,
},
["Trigger Start VO"] = {
142075,
},
["Trigger Wrathion Speech"] = {
142079,
142080,
142082,
142334,
143496,
143520,
143521,
143522,
},
["Braises pulvérisantes"] = {
142091,
142092,
142093,
142094,
},
["Old God/Sha Empowered"] = {
142098,
},
["Appel de Mugg"] = {
142099,
},
["Sautillement de Trancherictus"] = {
142100,
},
["Dream Brew Highlight"] = {
142101,
},
["Coup de tonnerre titanesque"] = {
142108,
},
["Gardien maudit"] = {
142109,
},
["Rugissement perturbant"] = {
142111,
160838,
160845,
160847,
160848,
160850,
},
["Échec de l’épreuve"] = {
142112,
147497,
},
["Cursed Pirate Visuals"] = {
142114,
},
["Amélioration personnelle"] = {
142115,
142408,
142409,
143679,
143680,
},
["5.3 Heroic Scenario Loot"] = {
142116,
},
["Hache tourbillonnante"] = {
142123,
142125,
142127,
149479,
162155,
162156,
162157,
180882,
180883,
219166,
219193,
266191,
266192,
1251801,
1251805,
},
["Award - Kor'kron Command Posts"] = {
142126,
},
["Path of the Last Emperor: Create Seer Hao Checkpoint"] = {
142128,
},
["Award - Operation: Darkspear Destruction"] = {
142131,
},
["Award - Kor'kron Supply Lines"] = {
142133,
},
["Ambassadeur de l’Alliance"] = {
142134,
},
["Grêle de lames"] = {
142135,
142136,
142137,
},
["Pluie d’ossements"] = {
142139,
},
["Vie de pirate"] = {
142140,
142143,
},
["Elaglo arrive"] = {
142141,
},
["Nuée de roquettes"] = {
142142,
142144,
142146,
142147,
},
["Path of the Last Emperor: GT 2 to Rope Bunny"] = {
142145,
},
["Hurlement d’horreur"] = {
142152,
},
["Cœur d’Y’Shaarj"] = {
142154,
},
["Heart Corruption Visual"] = {
142155,
},
["Teleporter Spawn"] = {
142156,
},
["Sortie"] = {
142162,
142164,
242656,
354806,
1252447,
1282067,
},
["Kill Credit - Anchor A"] = {
142165,
},
["Kill Credit - Anchor B"] = {
142166,
},
["Kill Credit - Anchor C"] = {
142167,
},
["Kill Credit - Anchor D"] = {
142168,
},
["Kill Credit - Anchor E"] = {
142169,
},
["Pas de l’ombre hémorragique"] = {
142171,
},
["Shotgun Targetting"] = {
142176,
},
["Turtle Jetski Rope Beam"] = {
142179,
142183,
},
["Battle of Sen'jin - Prep"] = {
142182,
},
["Spawn Orbs (Force Cast)"] = {
142184,
},
["Turtle Jetski Water Jet Visual"] = {
142185,
},
["Maintain Wrathion"] = {
142186,
142188,
142277,
142289,
},
["Chevauche les tortues de mer"] = {
142187,
},
["Détonation de globule d’ambre"] = {
142191,
},
["Chaîne du gardien"] = {
142192,
142883,
154263,
154639,
154683,
154831,
349910,
349920,
},
["Path of the Last Emperor: Phase Aura"] = {
142197,
},
["Premier de cordée"] = {
142198,
},
["Bombes de venin"] = {
142199,
142200,
142209,
},
["Force malveillante"] = {
142202,
142203,
142840,
},
["Friandise pour familier inférieure"] = {
142204,
},
["Summon Uncle Bob Intro Controller"] = {
142206,
},
["Disparition d’Irion"] = {
142207,
},
["Toxine aéroportée"] = {
142208,
},
["Challenge Kill Credit"] = {
142213,
},
["Irion devient donneur de quête"] = {
142215,
},
["Tir triple"] = {
142222,
336727,
1296220,
1297854,
1297869,
1297876,
1298632,
1298633,
1307573,
},
["\"Gathering Intelligence\" - Riko Tracking Flagged"] = {
142223,
},
["\"Gathering Intelligence\" - Zaela Tracking Flagged"] = {
142224,
},
["Les dents de la mer"] = {
142225,
},
["\"Gathering Intelligence\" - Nazgrim Tracking Flagged"] = {
142226,
},
["Path of the Last Emperor: Maintain Summon and Vehicle Aura"] = {
142231,
},
["Poulet camoufleur"] = {
142233,
},
["Champion de la castagne"] = {
142234,
142239,
142240,
142241,
142242,
142243,
142244,
142245,
142246,
142247,
142248,
142249,
143625,
},
["Disable Spec Swap"] = {
142236,
},
["Invocation de Requin-baleine"] = {
142237,
},
["Illusion de soin"] = {
142238,
142336,
},
["Test Reputation Set"] = {
142250,
},
["Résurrection de val’kyr en herbe"] = {
142255,
},
["Val’kyr en herbe"] = {
142256,
1294046,
},
["Unborn Val'kyr Focus"] = {
142258,
},
["Invocation de maître Gadrin"] = {
142259,
},
["Faucon-dragon rouge cuirassé"] = {
142266,
},
["Résistance des Tarides"] = {
142271,
},
["Rot de Trés’or"] = {
142274,
142275,
},
["Ballonnement de Trés’or"] = {
142278,
},
["Trés’or"] = {
142279,
},
["Rapidité des Tarides"] = {
142280,
},
["Létalité du scorpion"] = {
142286,
},
["Afaiblissement personnel"] = {
142291,
},
["Vaincu"] = {
142292,
179844,
217410,
325442,
},
["Shuriken envenimé"] = {
142295,
},
["Chopp’ moi ça !"] = {
142297,
},
["Fermer les portes"] = {
142300,
},
["Sang enfiévré"] = {
142302,
},
["Entaille infectieuse"] = {
142303,
418226,
},
["Cancel Fevered Blood"] = {
142304,
},
["Player Summon Wrathion (Xuen Completion)"] = {
142305,
},
["Terre ruinée"] = {
142306,
142307,
142308,
142309,
142310,
142311,
142316,
},
["Summon Wrathion (Xuen Completion)"] = {
142312,
},
["Camouflage de poulet camoufleur"] = {
142313,
},
["Sang caustique"] = {
142315,
235679,
235681,
374327,
1283687,
1283690,
},
["Les démons du passé"] = {
142319,
142390,
},
["Hache à ricochet"] = {
142324,
},
["Fusil à eau pandashan"] = {
142325,
},
["Fureur crépitante"] = {
142327,
1269215,
},
["Sol électrifié"] = {
142329,
145547,
303324,
1213153,
1213154,
1297034,
},
["Invocation de l’image d’Aile de mort"] = {
142330,
142332,
142441,
142443,
},
["Maintenir l’image d’Aile de mort"] = {
142331,
142442,
},
["Trigger Deathwing Speech"] = {
142333,
},
["Ping Wrathion"] = {
142335,
376354,
},
["Ouvrir les portes"] = {
142337,
300793,
},
["Totem d’éclair de poison"] = {
142339,
142341,
145549,
},
["Totem de magma instable"] = {
142340,
142342,
142344,
142346,
},
["Barrière chaotique"] = {
142343,
},
["Chevaucher le tapecul"] = {
142347,
},
["Yeux du Destructeur"] = {
142349,
},
["Tortos Geyser Win Spell"] = {
142350,
},
["Invocation d’un élémentaire du magma"] = {
142352,
142353,
142354,
142355,
142495,
142496,
142497,
142498,
},
["Illusion gobeline"] = {
142364,
},
["Téléportation à Cabestan"] = {
142365,
},
["Membre du groupe d’Irion"] = {
142369,
},
["Contrôle d’Edgar"] = {
142372,
},
["Un"] = {
142373,
},
["Deux"] = {
142374,
},
["Trois"] = {
142375,
},
["Quatre"] = {
142376,
},
["Cinq"] = {
142377,
},
["Six"] = {
142378,
},
["Sept"] = {
142379,
},
["Huit"] = {
142380,
},
["Trait menaçant"] = {
142382,
},
["Sombre tornade"] = {
142383,
142384,
142385,
220246,
220247,
220256,
220259,
220263,
220268,
},
["Calcul"] = {
142386,
142517,
},
["Arc en fusion"] = {
142387,
},
["Boite à coups minuscule"] = {
142394,
},
["5.3 Scenario - Heroic - Push Loot"] = {
142397,
},
["Tornado Stalker Area Trigger"] = {
142399,
},
["Chaleur fumante"] = {
142400,
375317,
},
["Player Summon Wrathion (Yu'lon Completion)"] = {
142402,
},
["Summon Wrathion (Yu'lon Completion)"] = {
142404,
},
["Frappes de braise"] = {
142406,
142407,
},
["Filet sombrelance"] = {
142410,
},
["Chair à canon asservie kor’kronne"] = {
142411,
},
["Flaque de braises"] = {
142413,
},
["Calcul insensé : tranchant enflammé"] = {
142416,
},
["Calcul insensé : "] = {
142417,
},
["Custom - Cosmetic Net Self"] = {
142418,
},
["Zen'tabra Defense"] = {
142419,
},
["Zen'tabra Comment"] = {
142420,
},
["Coup de pied montant"] = {
142422,
},
["Trigger Wrathion's Attack"] = {
142425,
},
["Bouclier de protection"] = {
142427,
251501,
},
["Zen'tabra Intro Aura"] = {
142428,
},
["Mangeaille"] = {
142445,
142446,
372502,
392007,
1270771,
},
["New Test Spell"] = {
142454,
},
["Fire Channelling w/ Portal"] = {
142455,
},
["Transform - Druid Cat Form - Troll"] = {
142456,
},
["Remove Scouting Dranosh'ar - Final"] = {
142457,
},
["Visqueux"] = {
142465,
},
["Clear Dice Debuff"] = {
142467,
},
["Enchantement d’arme (Danse d’acier sanglante)"] = {
142468,
},
["Enchantement d’arme (Esprit conquérant)"] = {
142469,
},
["Totem du ressac"] = {
142472,
142473,
},
["Door Explosion (Sound Only)"] = {
142474,
},
["Fixate Beam Cosmetic"] = {
142477,
180876,
180877,
180878,
},
["Faucon-dragon bleu cuirassé"] = {
142478,
},
["Charge sanguinaire"] = {
142484,
162594,
},
["Player Summon Wrathion (Niuzao Completion)"] = {
142485,
},
["Summon Wrathion (Niuzao Completion)"] = {
142486,
},
["Exposé !"] = {
142489,
271250,
271316,
},
["Phéromones encapsulées"] = {
142492,
142524,
142559,
145285,
145747,
145748,
},
["Déchirure en chaîne"] = {
142499,
142505,
142506,
164579,
},
["Téléportation en mêlée"] = {
142502,
142503,
},
["Calcul insensé : calamité cacophonique"] = {
142504,
},
["Ritualiste de l’ombre mogu"] = {
142508,
142510,
144893,
145245,
149285,
149290,
149303,
},
["Calculateur"] = {
142513,
},
["Calculer"] = {
142514,
},
["Caravane errante de garde-foyer"] = {
142515,
},
["Compte"] = {
142518,
148807,
1295127,
},
["Carte de défi de Pépé Rouspéteur"] = {
142519,
142520,
234134,
},
["Amélioration première"] = {
142523,
},
["Statue de pierre"] = {
142526,
250488,
250489,
250494,
},
["Injection toxique"] = {
142528,
},
["Séquence de diagnostic"] = {
142529,
},
["Danse d’acier sanglante"] = {
142530,
},
["Bloody Dancing Steel (DND)"] = {
142531,
},
["Toxine : bleue"] = {
142532,
},
["Toxine : rouge"] = {
142533,
},
["Toxine : jaune"] = {
142534,
},
["Esprit conquérant"] = {
142535,
},
["Spirit of Conquest (Passive)"] = {
142536,
},
["Fumée de repérage"] = {
142537,
},
["Apparition de dragonnet"] = {
142538,
},
["Essaim mantide"] = {
142539,
145806,
},
["Force Cast - Scouting Dranosh'ar"] = {
142543,
},
["Tornade de Thrall"] = {
142545,
},
["Apothicaire : connaissance"] = {
142546,
},
["Toxine : orange"] = {
142547,
},
["Toxine : violette"] = {
142548,
},
["Toxine : verte"] = {
142549,
},
["Purification d’apothicaire : bleue"] = {
142553,
},
["Purification d’apothicaire : rouge"] = {
142554,
},
["Purification d’apothicaire : jaune"] = {
142555,
},
["Poison : bleu"] = {
142556,
},
["Poison : rouge"] = {
142557,
},
["Poison : jaune"] = {
142558,
},
["Figer dans l’ambre"] = {
142564,
142566,
142618,
142619,
},
["Décompresseur"] = {
142567,
142631,
162668,
162673,
164315,
164396,
164449,
},
["Régénération d’ambre"] = {
142576,
144119,
297558,
297569,
307338,
307339,
},
["Cercle divin"] = {
142581,
142583,
142585,
142586,
142593,
142602,
142603,
142605,
142606,
142607,
142609,
142610,
142611,
142612,
142614,
},
["Transform Visual"] = {
142592,
177819,
282352,
298529,
},
["Forgemaster Spawn Cosmetic"] = {
142594,
},
["Apothicaire : cataplasme volatil"] = {
142598,
},
["Disparition de clone"] = {
142601,
255624,
342877,
},
["Apparition d’araignée"] = {
142604,
},
["Player Summon Wrathion (Chi-ji Completion)"] = {
142615,
},
["Summon Wrathion (Chi-ji Completion)"] = {
142620,
},
["Bière à bulles maudite"] = {
142626,
},
["Tempête de bananes"] = {
142627,
142628,
142629,
142639,
},
["Enchaînement de boucher"] = {
142634,
},
["Investi par Y’Shaarj"] = {
142635,
},
["Mushan mastoc de bastonneur"] = {
142641,
},
["Jeune faucon-phénix passif"] = {
142642,
},
["Souffle de faucon-phénix"] = {
142643,
},
["Embrasement du sang"] = {
142646,
},
["Terre tourbillonnante"] = {
142647,
142648,
453406,
},
["Muer"] = {
142651,
146889,
},
["Téléportation de la cible à soi"] = {
142653,
},
["Ondulin souillé passif"] = {
142656,
},
["Abyssal du Néantespace passif"] = {
142658,
},
["Crassouillet (passif)"] = {
142660,
},
["Bannière de Zandalar"] = {
142669,
},
["Invocation de fleur belligérante"] = {
142670,
},
["Invocation d’Esprit voyageur"] = {
142674,
},
["Implorateur du vide inférieur passif"] = {
142675,
},
["Icône d’équipement (nom du personnage)"] = {
142677,
},
["Coilfang Stalker Passive"] = {
142680,
},
["Player Summon Tiger"] = {
142682,
},
["Invocation d’un tigre"] = {
142683,
},
["Player Summon Jade Serpent"] = {
142684,
},
["Launch Quest: War is Coming"] = {
142688,
},
["Percer le tonneau"] = {
142690,
},
["Transformation en Kil’rek"] = {
142697,
},
["Contrôle d’un kunchong"] = {
142702,
144305,
},
["Gardien de ménagerie passif"] = {
142703,
142704,
},
["Camouflage vert"] = {
142709,
},
["Tito Cosmetic Aura"] = {
142710,
},
["Player Summon Black Ox"] = {
142711,
},
["Player Summon Red Crane"] = {
142713,
},
["Chatoyante"] = {
142714,
},
["Shimmerweed (Create Area Trigger)"] = {
142715,
},
["Shimmerweed (Creature Visual)"] = {
142718,
},
["Crochet monte-charge"] = {
142721,
146489,
146491,
146500,
},
["Systèmes de défense instables"] = {
142722,
144256,
144273,
144281,
144921,
145685,
145687,
145688,
145838,
146529,
147672,
147673,
148505,
149117,
},
["Camouflage bleu"] = {
142724,
},
["Catalyseur : bleu"] = {
142725,
},
["Catalyseur : rouge"] = {
142726,
},
["Catalyseur : jaune"] = {
142727,
},
["Catalyseur : orange"] = {
142728,
},
["Catalyseur : violet"] = {
142729,
},
["Catalyseur : vert"] = {
142730,
},
["Catalyseur : blanc"] = {
142731,
},
["Camouflage jaune"] = {
142732,
},
["Camouflage rouge"] = {
142733,
},
["Réaction : bleu"] = {
142735,
},
["Réaction : rouge"] = {
142736,
},
["Réaction : jaune"] = {
142737,
},
["Réaction : orange"] = {
142738,
},
["Réaction : violet"] = {
142739,
},
["Réaction : vert"] = {
142740,
},
["Réaction : blanc"] = {
142741,
},
["Visuel de tornade"] = {
142742,
},
["Wrathion Cloak Creation State"] = {
142743,
},
["Lancer Tito"] = {
142744,
},
["Ping Xuen"] = {
142746,
},
["Ping Yu'lon"] = {
142747,
},
["Ping Niuzao"] = {
142748,
},
["Pandaren Anvil Hammer"] = {
142749,
},
["Ping Chi-ji"] = {
142750,
},
["Test Spell - For Russell"] = {
142751,
},
["Impact céleste"] = {
142755,
224689,
224694,
},
["Méca-armure : Bêta"] = {
142756,
},
["Réduction périodique"] = {
142758,
},
["Impulsion"] = {
142759,
142765,
182920,
194849,
194853,
194880,
196462,
202202,
213286,
214893,
215263,
215264,
268024,
357243,
357253,
357254,
1325811,
},
["Rage redoutable"] = {
142760,
},
["Jappement agaçant de Tito passif"] = {
142762,
},
["Sphères célestes d’Irion"] = {
142763,
},
["Démolir l’armure"] = {
142764,
},
["Terre brisée"] = {
142766,
142768,
161893,
164934,
164936,
164937,
164938,
188912,
204666,
218407,
218409,
218410,
218412,
},
["Cape terminée"] = {
142767,
},
["Rayon de stase"] = {
142769,
142776,
356031,
},
["Charge démolisseuse"] = {
142773,
142774,
159518,
159519,
159520,
159551,
285277,
285301,
},
["Nova"] = {
142775,
149277,
206794,
242396,
1232136,
1232145,
1272755,
},
["Méca-armure : Gamma"] = {
142777,
},
["Méca-armure : Delta"] = {
142778,
},
["Méca-armure : Epsilon"] = {
142779,
},
["Méca-armure : Oméga"] = {
142780,
},
["Scronch scronch scronch scronch scronch scronch scronch"] = {
142788,
},
["Plus fort, plus rapide… meilleur"] = {
142795,
},
["Path of the Last Emperor: Ask Seer Hao for Rope"] = {
142796,
},
["Vapeurs nocives"] = {
142797,
},
["Anneau explosif"] = {
142798,
142799,
142800,
142801,
142802,
142803,
144191,
144192,
144193,
144194,
144195,
},
["Gros coup de bec"] = {
142804,
},
["Path of the Last Emperor: Rope Anchor Boss Emote"] = {
142805,
},
["Aura de caravane"] = {
142806,
},
["Protection du titan"] = {
142807,
},
["Tranchant enflammé"] = {
142808,
142809,
142811,
},
["Brouillard sinistre"] = {
142812,
142813,
142945,
148095,
148110,
272539,
277105,
},
["Souffle d’Y’Shaarj"] = {
142816,
142842,
},
["kramer state kit beam test"] = {
142817,
},
["Rafale algide"] = {
142819,
450134,
450135,
450136,
},
["Éclats de givre"] = {
142825,
159032,
178520,
},
["Ghost Cow State"] = {
142827,
},
["Pourfendeur illusoire"] = {
142828,
},
["Mystique illusoire"] = {
142833,
},
["Vermine illusoire"] = {
142834,
},
["Tisse-ambre illusoire"] = {
142835,
},
["Gardien illusoire"] = {
142836,
},
["Sha illusoire"] = {
142837,
},
["Banshee illusoire"] = {
142838,
},
["Lance-bananes illusoire"] = {
142839,
},
["Objective Fail Dummy"] = {
142841,
},
["Scenario: Dark Heart of Pandaria (Heroic)"] = {
142843,
},
["Corruption d’Y’Shaarj"] = {
142848,
},
["Path of the Last Emperor: Zephyr Boss Emote"] = {
142860,
},
["Miasme ancien"] = {
142861,
142906,
143018,
143042,
143047,
143983,
149440,
149443,
},
["Barrière ancienne"] = {
142862,
142864,
455293,
},
["Barrière ancienne faible"] = {
142863,
},
["Barrière ancienne puissante"] = {
142865,
},
["Cosmetic - EmoteWork"] = {
142868,
},
["Territoire contesté"] = {
142869,
},
["Donner de l’énergie à Malkorok"] = {
142871,
},
["Ghost Pirate Cosmetic"] = {
142873,
},
["Brawler's Guild Unit Frame"] = {
142875,
},
["Cosmetic - Flies (All Over the Place)"] = {
142876,
},
["Cataplasme volatil"] = {
142877,
142897,
},
["Dragon-faë enchanté"] = {
142878,
},
["Ancien en fleurs"] = {
142880,
},
["Fire Trap (Create Area Trigger)"] = {
142881,
},
["Détruire l’armure"] = {
142882,
},
["Blossoming Ancient Visual Chooser"] = {
142899,
},
["5.3 Scenario - Heroic - Push Loot (Guaranteed Loot)"] = {
142901,
},
["Blossoming Ancient Passive"] = {
142903,
},
["Blossoming Ancient Passive Effect"] = {
142904,
},
["Barre d’attache en fer"] = {
142905,
},
["Utiliser la barre d’attache en fer"] = {
142908,
},
["Invocation de Cheval de guerre en fer"] = {
142909,
},
["Destrier spectral bardé de fer"] = {
142910,
},
["Throw Gold (Visual)"] = {
142911,
},
["Énergie déplacée"] = {
142913,
142928,
},
["Cosmetic - Sleep Zzz Breakable 3x"] = {
142914,
},
["Etendard de bataille sombrelance"] = {
142915,
142916,
},
["Flûte de Xan’tish"] = {
142917,
},
["Lames rasoir"] = {
142918,
142922,
142930,
},
["Bâton de pluie"] = {
142920,
},
["Fixer de Ty’thar"] = {
142921,
},
["Kil’ruk le Saccageur des vents"] = {
142926,
},
["Frappes attendrisseuses"] = {
142927,
142929,
},
["Veines exposées"] = {
142931,
},
["Xaril l’Esprit empoisonné"] = {
142932,
},
["Placer la caisse de fournitures"] = {
142933,
},
["Catalyseur retardé : bleu"] = {
142935,
},
["Catalyseur retardé : rouge"] = {
142936,
},
["Catalyseur retardé : jaune"] = {
142937,
},
["Catalyseur retardé : orange"] = {
142938,
},
["Catalyseur retardé : violet"] = {
142939,
},
["Catalyseur retardé : vert"] = {
142940,
},
["Retour à la pierre"] = {
142944,
144872,
144873,
145483,
145489,
145499,
145514,
145537,
148508,
148509,
148511,
333145,
},
["Reconstitution écarlate"] = {
142947,
145270,
145271,
},
["Pointage"] = {
142948,
144759,
},
["Jambières du nuage blanc"] = {
142951,
},
["Jambières de pouliot"] = {
142952,
},
["Braies de rôdeur krasari"] = {
142953,
},
["Grèves en trillium bénies"] = {
142954,
},
["Jambières du ciel nocturne"] = {
142955,
},
["Braies de lys des neiges"] = {
142956,
},
["Cuissards du rôdeur de la gorge"] = {
142957,
},
["Garde-jambes en trillium du protecteur"] = {
142958,
},
["Cuissards en trillium du vengeur"] = {
142959,
},
["Ceinture du nuage blanc"] = {
142960,
},
["Ceinture de pouliot"] = {
142961,
},
["Ceinture de rôdeur krasari"] = {
142962,
},
["Ceinture en trillium bénie"] = {
142963,
},
["Ceinture du ciel nocturne"] = {
142964,
},
["Ceinture de lys des neiges"] = {
142965,
},
["Ceinture du rôdeur de la gorge"] = {
142966,
},
["Sangle en trillium du protecteur"] = {
142967,
},
["Plates de taille en trillium du vengeur"] = {
142968,
},
["Peau magnifique durcie"] = {
142976,
},
["Implosion d’énergie"] = {
142980,
142986,
142987,
142988,
144069,
},
["Erreur personnalisée"] = {
142981,
},
["Wolf Pack Guardian Clean-Up"] = {
142982,
},
["Claquement"] = {
142996,
194469,
201152,
345669,
},
["Prêt à exploser"] = {
142997,
145987,
145993,
145996,
146365,
147404,
148054,
148055,
148056,
275892,
275893,
275894,
468549,
},
["Overcharged Crawler Mine Spawn Jump"] = {
143001,
},
["Détonation !"] = {
143002,
144026,
149146,
281510,
},
["Challenge Accepted Skip"] = {
143003,
},
["Frappe de corruption"] = {
143007,
143009,
143010,
},
["Trigger Wrathion Speech Skip"] = {
143008,
143012,
},
["Étoffe des Astres"] = {
143011,
},
["Infusion corrompue"] = {
143019,
143021,
143023,
145605,
145608,
145609,
145610,
145611,
145612,
145615,
145617,
},
["Émerveillement enfantin"] = {
143034,
144355,
},
["Défi en cours (Xuen)"] = {
143036,
},
["Défi en cours (Yu’lon)"] = {
143037,
},
["Défi en cours (Chi Ji)"] = {
143038,
},
["Défi en cours (Niuzao)"] = {
143039,
},
["Resurrection"] = {
143041,
},
["Can Skip (Xuen)"] = {
143043,
},
["Can Skip (Yu'lon)"] = {
143044,
},
["Can Skip (Chi-Ji)"] = {
143045,
},
["Can Skip (Niuzao)"] = {
143046,
},
["Jeremy's Test Visual"] = {
143052,
},
["Cape de cruauté artisanale du gladiateur malveillant"] = {
143053,
},
["Pèlerine de prouesse artisanale du gladiateur malveillant"] = {
143054,
},
["Corde de cruauté artisanale du gladiateur malveillant"] = {
143055,
},
["Corde de précision artisanale du gladiateur malveillant"] = {
143056,
},
["Corde de méditation artisanale du gladiateur malveillant"] = {
143057,
},
["Bottines de cruauté artisanales du gladiateur malveillant"] = {
143058,
},
["Bottines d’empressement artisanales du gladiateur malveillant"] = {
143059,
},
["Bottines de méditation artisanales du gladiateur malveillant"] = {
143060,
},
["Crispins de précision artisanaux du gladiateur malveillant"] = {
143061,
},
["Crispins de prouesse artisanaux du gladiateur malveillant"] = {
143062,
},
["Crispins de méditation artisanaux du gladiateur malveillant"] = {
143063,
},
["Drapé de cruauté artisanal du gladiateur malveillant"] = {
143064,
},
["Drapé de prouesse artisanal du gladiateur malveillant"] = {
143065,
},
["Transfert instable"] = {
143433,
143471,
243245,
385081,
385082,
395730,
},
["Drapé de méditation artisanal du gladiateur malveillant"] = {
143066,
},
["Garde-mains artisanaux du gladiateur malveillant en soie"] = {
143067,
},
["Capuche artisanale du gladiateur malveillant en soie"] = {
143068,
},
["Chausses artisanales du gladiateur malveillant en soie"] = {
143069,
},
["Robe artisanale du gladiateur malveillant en soie"] = {
143070,
},
["Amict artisanal du gladiateur malveillant en soie"] = {
143071,
},
["Gants artisanaux du gladiateur malveillant en étoffe lunaire"] = {
143072,
},
["Heaume artisanal du gladiateur malveillant en étoffe lunaire"] = {
143073,
},
["Jambières artisanales du gladiateur malveillant en étoffe lunaire"] = {
143074,
},
["Robe artisanale du gladiateur malveillant en étoffe lunaire"] = {
143075,
},
["Mantelet artisanal du gladiateur malveillant en étoffe lunaire"] = {
143076,
},
["Gants artisanaux du gladiateur malveillant en satin"] = {
143077,
},
["Chaperon artisanal du gladiateur malveillant en satin"] = {
143078,
},
["Jambières artisanales du gladiateur malveillant en satin"] = {
143079,
},
["Robe artisanale du gladiateur malveillant en satin"] = {
143080,
},
["Mantelet artisanal du gladiateur malveillant en satin"] = {
143081,
},
["Cape d’empressement artisanale du gladiateur malveillant"] = {
143082,
},
["Cape de prouesse artisanale du gladiateur malveillant"] = {
143083,
},
["Garde-mains artisanaux du gladiateur malveillant en tisse-gangrène"] = {
143084,
},
["Capuche artisanale du gladiateur malveillant en tisse-gangrène"] = {
143085,
},
["Chausses artisanales du gladiateur malveillant en tisse-gangrène"] = {
143086,
},
["Grande tenue artisanale du gladiateur malveillant en tisse-gangrène"] = {
143087,
},
["Amict artisanal du gladiateur malveillant en tisse-gangrène"] = {
143088,
},
["Gants artisanaux du gladiateur malveillant en peau de dragon"] = {
143089,
},
["Heaume artisanal du gladiateur malveillant en peau de dragon"] = {
143090,
},
["Garde-jambes artisanaux du gladiateur malveillant en peau de dragon"] = {
143091,
},
["Robe artisanale du gladiateur malveillant en peau de dragon"] = {
143092,
},
["Spallières artisanales du gladiateur malveillant en peau de dragon"] = {
143093,
},
["Ceinture de méditation artisanale du gladiateur malveillant"] = {
143094,
},
["Protège-tibias de méditation artisanaux du gladiateur malveillant"] = {
143095,
143144,
},
["Manchettes de méditation artisanales du gladiateur malveillant"] = {
143096,
},
["Gants artisanaux du gladiateur malveillant en cuir de kodo"] = {
143097,
},
["Heaume artisanal du gladiateur malveillant en cuir de kodo"] = {
143098,
},
["Garde-jambes artisanaux du gladiateur malveillant en cuir de kodo"] = {
143099,
},
["Robe artisanale du gladiateur malveillant en cuir de kodo"] = {
143100,
},
["Spallières artisanales du gladiateur malveillant en cuir de kodo"] = {
143101,
},
["Ceinture de cruauté artisanale du gladiateur malveillant"] = {
143102,
},
["Protège-tibias d’empressement artisanaux du gladiateur malveillant"] = {
143103,
143143,
},
["Manchettes de prouesse artisanales du gladiateur malveillant"] = {
143104,
},
["Gants artisanaux du gladiateur malveillant en peau de wyrm"] = {
143105,
},
["Heaume artisanal du gladiateur malveillant en peau de wyrm"] = {
143106,
},
["Garde-jambes artisanaux du gladiateur malveillant en peau de wyrm"] = {
143107,
},
["Robe artisanale du gladiateur malveillant en peau de wyrm"] = {
143108,
},
["Spallières artisanales du gladiateur malveillant en peau de wyrm"] = {
143109,
},
["Baudrier de cruauté artisanal du gladiateur malveillant"] = {
143110,
},
["Bottes d’empressement artisanales du gladiateur malveillant"] = {
143111,
},
["Couvre-bras de précision artisanaux du gladiateur malveillant"] = {
143112,
},
["Gants artisanaux du gladiateur malveillant en peau-de-fer"] = {
143113,
},
["Heaume artisanal du gladiateur malveillant en peau-de-fer"] = {
143114,
},
["Garde-jambes artisanaux du gladiateur malveillant en peau-de-fer"] = {
143115,
},
["Spallières artisanales du gladiateur malveillant en peau-de-fer"] = {
143116,
},
["Tunique artisanale du gladiateur malveillant en peau-de-fer"] = {
143117,
},
["Gants artisanaux du gladiateur malveillant en cuivrepeau"] = {
143118,
},
["Heaume artisanal du gladiateur malveillant en cuivrepeau"] = {
143119,
},
["Garde-jambes artisanaux du gladiateur malveillant en cuivrepeau"] = {
143120,
},
["Spallières artisanales du gladiateur malveillant en cuivrepeau"] = {
143121,
},
["Tunique artisanale du gladiateur malveillant en cuivrepeau"] = {
143122,
},
["Baudrier de précision artisanal du gladiateur malveillant"] = {
143123,
},
["Bottes de cruauté artisanales du gladiateur malveillant"] = {
143124,
},
["Couvre-bras d’empressement artisanaux du gladiateur malveillant"] = {
143125,
},
["Tunique en cuir artisanale du gladiateur malveillant"] = {
143126,
},
["Gants en cuir artisanaux du gladiateur malveillant"] = {
143127,
},
["Heaume en cuir artisanal du gladiateur malveillant"] = {
143128,
},
["Garde-jambes en cuir artisanaux du gladiateur malveillant"] = {
143129,
},
["Spallières en cuir artisanales du gladiateur malveillant"] = {
143130,
},
["Liens de cruauté artisanaux du gladiateur malveillant"] = {
143131,
},
["Liens de précision artisanaux du gladiateur malveillant"] = {
143132,
},
["Solerets de cruauté artisanaux du gladiateur malveillant"] = {
143133,
},
["Solerets d’empressement artisanaux du gladiateur malveillant"] = {
143134,
},
["Garde-poignets d’empressement artisanaux du gladiateur malveillant"] = {
143135,
},
["Garde-poignets de précision artisanaux du gladiateur malveillant"] = {
143136,
},
["Cotte d’anneaux artisanale du gladiateur malveillant"] = {
143137,
},
["Gantelets en anneaux artisanaux du gladiateur malveillant"] = {
143138,
},
["Heaume en anneaux artisanal du gladiateur malveillant"] = {
143139,
},
["Jambières en anneaux artisanales du gladiateur malveillant"] = {
143140,
},
["Spallières en anneaux artisanales du gladiateur malveillant"] = {
143141,
},
["Sangle de méditation artisanale du gladiateur malveillant"] = {
143142,
},
["Bracières de prouesse artisanales du gladiateur malveillant"] = {
143145,
},
["Bracières de méditation artisanales du gladiateur malveillant"] = {
143146,
},
["Armure artisanale du gladiateur malveillant en mailles annelées"] = {
143147,
},
["Gantelets artisanaux du gladiateur malveillant en mailles annelées"] = {
143148,
},
["Heaume artisanal du gladiateur malveillant en mailles annelées"] = {
143149,
},
["Jambières artisanales du gladiateur malveillant en mailles annelées"] = {
143150,
},
["Spallières artisanales du gladiateur malveillant en mailles annelées"] = {
143151,
},
["Armure rivetée artisanale du gladiateur malveillant"] = {
143152,
},
["Gantelets rivetés artisanaux du gladiateur malveillant"] = {
143153,
},
["Heaume riveté artisanal du gladiateur malveillant"] = {
143154,
},
["Jambières rivetées artisanales du gladiateur malveillant"] = {
143155,
},
["Spallières rivetées artisanales du gladiateur malveillant"] = {
143156,
},
["Sangle de cruauté artisanale du gladiateur malveillant"] = {
143157,
},
["Cotte de mailles artisanale du gladiateur malveillant"] = {
143158,
},
["Gantelets artisanaux du gladiateur malveillant en mailles"] = {
143159,
},
["Heaume artisanal du gladiateur malveillant en mailles"] = {
143160,
},
["Jambières artisanales du gladiateur malveillant en mailles"] = {
143161,
},
["Spallières en mailles artisanales du gladiateur malveillant"] = {
143162,
},
["Plastron artisanal du gladiateur malveillant en plaques d’effroi"] = {
143163,
},
["Gantelets artisanaux du gladiateur malveillant en plaques d’effroi"] = {
143164,
},
["Heaume artisanal du gladiateur malveillant en plaques d’effroi"] = {
143165,
},
["Garde-jambes artisanaux du gladiateur malveillant en plaques d’effroi"] = {
143166,
},
["Epaulières artisanales du gladiateur malveillant en plaques d’effroi"] = {
143167,
},
["Plastron artisanal du gladiateur malveillant en écailles"] = {
143168,
},
["Gantelets artisanaux du gladiateur malveillant en écailles"] = {
143169,
},
["Heaume artisanal du gladiateur malveillant en écailles"] = {
143170,
},
["Garde-jambes artisanaux du gladiateur malveillant en écailles"] = {
143171,
},
["Epaulières artisanales du gladiateur malveillant en écailles"] = {
143172,
},
["Fermoir de cruauté artisanal du gladiateur malveillant"] = {
143173,
},
["Fermoir de méditation artisanal du gladiateur malveillant"] = {
143174,
},
["Grèves d’empressement artisanales du gladiateur malveillant"] = {
143175,
},
["Grèves de méditation artisanales du gladiateur malveillant"] = {
143176,
},
["Brassards de prouesse artisanaux du gladiateur malveillant"] = {
143177,
},
["Brassards de méditation artisanaux du gladiateur malveillant"] = {
143178,
},
["Corselet ornementé artisanal du gladiateur malveillant"] = {
143179,
},
["Gants ornementés artisanaux du gladiateur malveillant"] = {
143180,
},
["Bassinet ornementé artisanal du gladiateur malveillant"] = {
143181,
},
["Cuissards ornementés artisanaux du gladiateur malveillant"] = {
143182,
},
["Spallières ornementées artisanales du gladiateur malveillant"] = {
143183,
},
["Ceinturon de précision artisanal du gladiateur malveillant"] = {
143184,
},
["Ceinturon de prouesse artisanal du gladiateur malveillant"] = {
143185,
},
["Bottes de guerre de cruauté artisanales du gladiateur malveillant"] = {
143186,
},
["Bottes de guerre d’empressement artisanales du gladiateur malveillant"] = {
143187,
},
["Plaques de bras d’expertise artisanales du gladiateur malveillant"] = {
143188,
},
["Plaques de bras d’empressement artisanales du gladiateur malveillant"] = {
143189,
},
["Plastron artisanal du gladiateur malveillant en plaques"] = {
143190,
},
["Gantelets artisanaux du gladiateur malveillant en plaques"] = {
143191,
},
["Heaume artisanal du gladiateur malveillant en plaques"] = {
143192,
},
["Garde-jambes artisanaux du gladiateur malveillant en plaques"] = {
143193,
},
["Epaulières artisanales du gladiateur malveillant en plaques"] = {
143194,
},
["Barrière artisanale du gladiateur malveillant"] = {
143195,
},
["Redoute artisanale du gladiateur malveillant"] = {
143196,
},
["Pavois artisanal du gladiateur malveillant"] = {
143197,
},
["Expulser le miasme"] = {
143199,
},
["Ressusciter l’invocation"] = {
143211,
143212,
},
["Tir de précision"] = {
143216,
143217,
166420,
244900,
257440,
257450,
348320,
348321,
428377,
464655,
1217719,
},
["Esprit élevé"] = {
143221,
},
["Invocation de Mélodie"] = {
143223,
},
["Nom de miroir"] = {
143241,
143242,
},
["Terrie's Awesome 8 Yard Debug Spell"] = {
143244,
},
["Ailes de mantide violettes"] = {
143246,
},
["Ailes de mantide jaunes"] = {
143247,
},
["Invocation d’un loup alpha gardien"] = {
143248,
143249,
143250,
},
["Lingot de trillium équilibré"] = {
143255,
},
["Rênes de fer"] = {
143256,
},
["Transformation de monture de cheval de guerre en fer"] = {
143257,
},
["Battle Ring Trainee Defeated Credit"] = {
143259,
},
["Mine du Grand Printemps"] = {
143260,
},
["Assaut implacable"] = {
143261,
195336,
195338,
},
["Summon Deactivated Laser Turret"] = {
143263,
},
["Charger la lame de scie"] = {
143264,
171968,
},
["Projection de lame de scie"] = {
143265,
143266,
143291,
143329,
144028,
164071,
164583,
171970,
},
["Cracked Earth Visual"] = {
143271,
},
["Boss Visual - Size"] = {
143272,
},
["Equarrisseur d’ennemis"] = {
143273,
},
["Equarrir"] = {
143274,
},
["Equarri"] = {
143275,
},
["Transformation génétique"] = {
143278,
143279,
320248,
},
["Sha suintant"] = {
143281,
143286,
},
["Projection de sha"] = {
143297,
143298,
},
["Ping Wrathion CLOAK ACCEPT"] = {
143299,
},
["Ping Wrathions SCRIPT EFFECT"] = {
143302,
},
["Invisible Stalker Transform"] = {
143315,
},
["Achievement - Fight Anger with Anger"] = {
143316,
},
["Communier avec les esprits"] = {
143324,
},
["Abyssal Hellfire Color Override"] = {
143325,
},
["Water Strider Water Walking"] = {
143333,
},
["Direhorn Passive"] = {
143334,
},
["Direhorn Passive Effect"] = {
143335,
},
["Injection"] = {
143339,
143340,
143383,
},
["Régénération de puissance"] = {
143345,
143409,
},
["Modifications génétiques"] = {
143355,
},
["Pulsation magnétique"] = {
143357,
143359,
143360,
143945,
143947,
147379,
147380,
147458,
147459,
285871,
285873,
285882,
},
["Ping Kadrak"] = {
143361,
},
["Player Summon Manticore"] = {
143363,
},
["Invocation de manticore"] = {
143364,
},
["Lotus doré"] = {
143366,
143705,
},
["Mort feinte"] = {
143370,
},
["Recombinateur génétique"] = {
143372,
143373,
},
["Emprise implacable"] = {
143375,
206970,
374776,
},
["Éclat de verre"] = {
143380,
},
["Lueur inquiétante"] = {
143382,
},
["Armure réactive"] = {
143387,
},
["Y'Shaarj Heart Damage Area Trigger"] = {
143388,
},
["Defensive Matrix (Cosmetic Visual)"] = {
143389,
},
["Event Cleanup on Quest Abandon"] = {
143393,
},
["Item - Warlock PvP Set 4P Bonus"] = {
143395,
},
["Wrathion Ping for Ra-Den"] = {
143397,
},
["Abandon Plunder Quest"] = {
143398,
},
["Plunder Quest Tracker"] = {
143399,
},
["Horion mortel"] = {
143401,
},
["Accelerated Archaeology Credit"] = {
143408,
},
["Planter une Bannière loup-de-givre"] = {
143414,
151088,
152318,
},
["Dummy Spacer Aura - 0.5 Second, Always Allow"] = {
143416,
},
["Bannière loup-de-givre hantée"] = {
143419,
},
["Tempête de fer"] = {
143420,
143421,
145565,
145566,
182712,
182722,
},
["Incandescence sha"] = {
143423,
143424,
},
["Tournebroche"] = {
143429,
},
["Mot de l’ombre : Plaie"] = {
143434,
143438,
143443,
143446,
143879,
},
["Explosion caustique"] = {
143436,
143437,
143447,
},
["Laser"] = {
143444,
},
["Départ imminent"] = {
143449,
},
["Blessures sanglantes"] = {
143451,
},
["Ensanglanté"] = {
143452,
243791,
243792,
267064,
320167,
335740,
},
["Blind Strike Precast"] = {
143455,
},
["Energize (-1)"] = {
143457,
},
["Gelée de sha"] = {
143458,
},
["Nappe de sha"] = {
143460,
143461,
143462,
},
["Reformer"] = {
143469,
361282,
361442,
448718,
462126,
},
["Salve de guérison surpuissante"] = {
143473,
145555,
},
["Dessein des parangons"] = {
143482,
143483,
},
["Relâchement"] = {
143484,
387379,
},
["Ouverture du manipulateur de tuyau"] = {
143485,
},
["Deactivated Spawn Handler"] = {
143486,
},
["Écrasement magnétique"] = {
143487,
144466,
147369,
147370,
},
["Activated Spawn Handler"] = {
143488,
},
["Activated Fire Handler"] = {
143489,
},
["Activated Leave Handler"] = {
143490,
},
["Coup destructeur"] = {
143494,
259406,
261646,
274633,
390256,
1250394,
1270274,
1270351,
1315446,
},
["Esprit pandaren"] = {
143495,
145574,
146041,
146045,
146052,
146056,
146076,
146077,
146089,
146094,
146095,
146096,
146097,
146100,
146101,
146102,
146103,
146105,
146138,
146139,
146140,
146143,
146144,
146145,
146146,
146147,
146148,
},
["Lien du Lotus doré"] = {
143497,
},
["Sha en éruption"] = {
143498,
},
["Onde de choc héroïque"] = {
143500,
143713,
143715,
143716,
},
["Bannière kor’kronne"] = {
143501,
143535,
143536,
143591,
},
["Chant guerrier"] = {
143503,
369776,
369780,
},
["Point Blank Shot"] = {
143505,
},
["Ga’nar Intro"] = {
143518,
},
["Ga’nar Intro - Teleport"] = {
143519,
},
["Résidu purifié"] = {
143524,
},
["Summon Deactivated Rocket Turret"] = {
143526,
},
["Summon Deactivated Turret Vehicle"] = {
143528,
},
["Set Health (10%)"] = {
143530,
},
["Siege Engineer Controller Periodic"] = {
143531,
},
["Marteau de courroux ardent"] = {
143534,
},
["Figer"] = {
143538,
143540,
},
["Ancient Clefthoof Bones - Inspect"] = {
143541,
},
["Prêt à se battre"] = {
143542,
287000,
},
["Saut au centre"] = {
143545,
143969,
203437,
252559,
264710,
},
["Sombre méditation"] = {
143546,
143559,
143649,
143728,
143730,
143745,
143843,
174951,
},
["Cosmetic for Fight Starter"] = {
143548,
},
["Cyclone Stalker Area Trigger"] = {
143549,
151166,
},
["Summon Fight Starter"] = {
143552,
},
["Deactivated Turret Death Report"] = {
143558,
},
["Summon Activated Turret Vehicle"] = {
143560,
},
["Summon Activated Rocket Turret"] = {
143561,
146380,
},
["Sables de dessèchement"] = {
143562,
143567,
143736,
},
["Transformation : Traqueur invisible"] = {
143563,
228474,
334636,
334651,
336633,
414161,
},
["Champ de méditation"] = {
143564,
},
["Summon Activated Turret Placeholder"] = {
143565,
},
["Dessèchement"] = {
143566,
211156,
267626,
},
["Rayon de sable"] = {
143569,
},
["Chaleur contenue"] = {
143570,
143572,
143575,
143576,
},
["Corruption croissante"] = {
143574,
143578,
143581,
270447,
314608,
},
["Launch Vignette: Scorpar Ritual"] = {
143577,
},
["Siphon d’essence"] = {
143582,
174964,
186470,
210684,
293037,
318319,
318345,
356320,
1248058,
1254694,
},
["Prendre la Bannière loup-de-givre"] = {
143584,
},
["Test Banner"] = {
143585,
205651,
},
["Annuler la mort"] = {
143588,
236532,
},
["Energiser Nazgrim"] = {
143590,
143876,
143877,
},
["Génération de rage"] = {
143597,
144278,
474340,
},
["Fendoir toxique"] = {
143598,
},
["Pique de méditation"] = {
143599,
143600,
143602,
},
["Epée rouge"] = {
143605,
},
["Epée violette"] = {
143606,
},
["Epée bleue"] = {
143607,
},
["Epée verte"] = {
143608,
},
["Epée jaune"] = {
143609,
},
["Tambour rouge"] = {
143610,
},
["Tambour violet"] = {
143611,
},
["Tambour bleu"] = {
143612,
},
["Tambour vert"] = {
143613,
},
["Tambour jaune"] = {
143614,
},
["Bombe rouge"] = {
143615,
},
["Bombe violette"] = {
143616,
},
["Bombe bleue"] = {
143617,
},
["Bombe verte"] = {
143618,
},
["Bombe jaune"] = {
143619,
},
["Mantide rouge"] = {
143620,
},
["Mantide violet"] = {
143621,
},
["Mantide bleu"] = {
143622,
},
["Mantide vert"] = {
143623,
},
["Mantide jaune"] = {
143624,
},
["Étoffe des Astres et ses nombreux usages"] = {
143626,
},
["Bâton rouge"] = {
143627,
},
["Bâton violet"] = {
143628,
},
["Bâton bleu"] = {
143629,
},
["Bâton vert"] = {
143630,
},
["Bâton jaune"] = {
143631,
},
["Invocation de Zeradar"] = {
143637,
},
["Brise-os"] = {
143638,
145568,
192538,
211936,
211941,
269188,
1220869,
},
["Missile à onde de choc"] = {
143639,
143640,
143641,
143642,
144658,
144660,
144661,
144662,
144663,
144664,
146149,
146152,
146153,
146154,
},
["Feed Frostwolf Mount Visual"] = {
143643,
},
["Peau magnifique durcie et ses nombreux usages"] = {
143644,
},
["Lingot de trillium équilibré et ses nombreux usages"] = {
143646,
},
["Kill Credit: Vragor"] = {
143648,
},
["Coincé !"] = {
143650,
179569,
179578,
179630,
},
["Activated Turret Vehicle Fire Notification"] = {
143651,
},
["Lancer la torche aux flammes féroces"] = {
143654,
},
["Deathtoll Quest Credit"] = {
143656,
},
["Invocation de Durotan"] = {
143663,
149297,
149298,
149320,
149764,
149773,
150150,
151687,
154239,
154240,
154346,
154347,
154500,
154502,
154518,
172923,
},
["Summon Event Bunny"] = {
143665,
155957,
},
["Diminution"] = {
143666,
215891,
233830,
233831,
233832,
239928,
264899,
402972,
1270852,
},
["Vragor Exposition"] = {
143669,
},
["Skel’tik the Baleful Quest Credit"] = {
143670,
},
["Kul Bloodseeker Quest Credit"] = {
143676,
},
["Prendre la Lance de Ga’nar"] = {
143677,
},
["Sang du ver"] = {
143678,
},
["Apothicaire : purification"] = {
143686,
},
["Terrie's Awesome 5 Yard Debug Spell"] = {
143690,
},
["Terrie's Awesome 40 Yard/60 Degree Cone Debug Spell"] = {
143692,
},
["Initialisation"] = {
143694,
196755,
217137,
218127,
246504,
},
["Création d’une bombe d’ambre"] = {
143696,
144245,
},
["Summon Dash Target"] = {
143697,
},
["Audace"] = {
143698,
143699,
202297,
381845,
386270,
},
["Rob-les-Bons-Tuyaux"] = {
143703,
143714,
},
["Conservation de l’énergie cinétique"] = {
143709,
154546,
154550,
},
["Pick Charge Target"] = {
143710,
},
["Summon Activated Laser Turret"] = {
143711,
},
["Confirmation de construction"] = {
143718,
},
["Summon Rifleman"] = {
143721,
},
["Lié spirituellement"] = {
143723,
143724,
144038,
},
["Finaud"] = {
143732,
334160,
},
["Lancer d’ambre"] = {
143733,
143759,
143761,
143966,
},
["Ambre caustique"] = {
143735,
143740,
312211,
312213,
312222,
},
["Transfert par les conduits"] = {
143738,
143758,
143797,
143798,
143799,
144476,
145223,
145224,
145237,
145238,
148926,
},
["Manifestation du désespoir"] = {
143746,
},
["Malkorok Deal 1 Damage"] = {
143747,
},
["Summon Kor'scrage"] = {
143748,
},
["Agression"] = {
143754,
143771,
197954,
361017,
},
["Summon Kor’scrage Stalker"] = {
143756,
},
["Frappes agressives"] = {
143762,
},
["Projection sonique"] = {
143765,
143768,
143778,
},
["Rituel du cyclone"] = {
143769,
},
["Summon Boulders"] = {
143772,
},
["Ajustement d’agression"] = {
143774,
},
["Effacer Congelé"] = {
143779,
},
["Analyse des personnages amis"] = {
143787,
},
["Transporte un canon"] = {
143790,
259056,
},
["Sang corrosif"] = {
143791,
143795,
144072,
145855,
454813,
454816,
464446,
},
["Sang glacé"] = {
143800,
143801,
},
["Marque d’angoisse"] = {
143808,
143812,
143822,
143840,
143842,
144365,
},
["Haut fait de fortification"] = {
143809,
},
["Cho'gall Spawn Visual"] = {
143810,
},
["Darkness Cosmetic"] = {
143811,
},
["Bûcher funéraire"] = {
143818,
447565,
447566,
447567,
447571,
},
["Corruption tordue"] = {
143826,
},
["Verrouillé"] = {
143828,
1303313,
300212,
303152,
303780,
308493,
320051,
320172,
320173,
320457,
320458,
320459,
320460,
320482,
352837,
352884,
355276,
355277,
355278,
376718,
376719,
376720,
376721,
1237384,
1283778,
1303092,
1303301,
1303306,
1303307,
1303311,
1303312,
1303314,
1303972,
1308919,
1309193,
1310203,
},
["Laser Ground Effect Periodic"] = {
143829,
145734,
145741,
},
["Laser Ground Effect"] = {
143830,
145736,
145742,
},
["Invocation d’un éclaireur loup-de-givre"] = {
143832,
},
["Laser Turret Targetting"] = {
143833,
143838,
145639,
145906,
},
["Rifleman Gossip"] = {
143839,
},
["Laser Turret Bunny Scriptcast Fixate"] = {
143844,
},
["Récolte d’âmes"] = {
143845,
153977,
180353,
181880,
184088,
196098,
213724,
217167,
217227,
217230,
217237,
217240,
217254,
217283,
223079,
227169,
229905,
229906,
243883,
260512,
261580,
327056,
344870,
344876,
344878,
1307189,
1307190,
1307193,
1307195,
},
["Essence d’Y’Shaarj"] = {
143846,
143848,
143850,
143857,
143902,
143908,
143913,
},
["Taille de la tour"] = {
143849,
},
["Invocation de Vragor"] = {
143859,
143890,
},
["Launch Task: Kill Thunderlords"] = {
143861,
},
["Launch Task: Stomp Scorpions"] = {
143862,
},
["Launch Task: Warm Frostpear Bulbs (Delay Cover)"] = {
143863,
},
["Laser Visual Forcecast"] = {
143866,
},
["Laser désintégrant"] = {
143867,
146680,
},
["Amélioration de la vague"] = {
143868,
},
["Ravageur"] = {
143872,
143873,
143874,
153709,
156287,
177466,
227876,
228920,
334769,
334934,
},
["Confirmation Prompt Trigger"] = {
143878,
},
["Invocation d’Œil-Vif"] = {
143883,
},
["Summon Unit Trigger"] = {
143885,
},
["Launch Task: Two Task Test"] = {
143886,
},
["Sève de poire-de-givre"] = {
143889,
},
["Summon Ga'nar"] = {
143891,
149075,
},
["New Experimental Stats Driver"] = {
143893,
},
["Magic Gossip"] = {
143894,
},
["Splash Gossip"] = {
143895,
},
["Snare Gossip"] = {
143896,
},
["Invocation de catapulte"] = {
143897,
284783,
},
["Invocation de magie"] = {
143898,
},
["Summon Snare"] = {
143899,
},
["Breach"] = {
143901,
},
["Drop Bundle"] = {
143903,
},
["Bile de ver"] = {
143905,
143907,
143918,
143920,
143921,
197168,
216082,
221368,
221372,
221376,
221378,
449765,
449767,
449769,
449770,
},
["Multistrike"] = {
143911,
143912,
},
["Readiness"] = {
143914,
},
["Scorpar Young Aura"] = {
143915,
},
["Eradiquer"] = {
143916,
184590,
184592,
246593,
},
["Speed"] = {
143922,
},
["Lifesteal"] = {
143923,
},
["Ponction"] = {
143924,
194887,
194888,
198207,
202230,
202231,
215638,
215639,
},
["Force Cast - Toss Torch"] = {
143925,
},
["Thunderlord Cache Quest Credit"] = {
143926,
},
["Avoidance"] = {
143927,
},
["Sturdiness"] = {
143928,
},
["Appel de cyclone"] = {
143930,
},
["Cleave"] = {
143931,
},
["Tracking a Blood Trail - Error Test"] = {
143932,
},
["Across the Dunes: Intro - Summon Vragor"] = {
143933,
},
["Across the Dunes: Intro - Summon Ga’nar"] = {
143934,
},
["General Trigger 1 (Target Self and Summons)"] = {
143935,
177405,
},
["Summon Deactivated Magnet Turret"] = {
143936,
},
["Summon Activated Magnet Turret"] = {
143938,
},
["Ambush Tracking"] = {
143943,
},
["Détresse, chagrin et mélancolie"] = {
143946,
143948,
143949,
143955,
},
["Glider Test"] = {
143951,
160277,
},
["Choc corrupteur"] = {
143958,
144018,
144020,
},
["Pustules de givre"] = {
143968,
},
["Pustules de feu"] = {
143970,
},
["Pustules acides"] = {
143971,
},
["Pluie de cendres"] = {
143973,
143987,
163292,
163293,
163295,
174547,
385928,
},
["Kill Credit: Funeral Pyre"] = {
143976,
},
["Assaut hargneux"] = {
143977,
143979,
143980,
143981,
143982,
143984,
143985,
200348,
},
["Saurok farouche"] = {
143978,
},
["Falling Ash Cosmetic"] = {
143986,
},
["Perte de l’objet"] = {
143988,
143989,
},
["Geyser fétide"] = {
143990,
143992,
143993,
},
["Flamethrower TEST"] = {
143994,
144021,
144023,
144025,
},
["Crawler Mine Controller Periodic"] = {
143995,
},
["Défi de mascotte de combat"] = {
143999,
},
["Across the Dunes: Summon Exile Outrider A"] = {
144000,
},
["Across the Dunes: Summon Exile Outrider B"] = {
144001,
},
["Across the Dunes: Summon Exile Outrider C"] = {
144002,
},
["Across the Dunes: Summon Exile Outrider D"] = {
144003,
},
["Across the Dunes: Summon Exile Outrider E"] = {
144004,
},
["Tempête toxique"] = {
144005,
144006,
144017,
144019,
},
["Brûlure résiduelle"] = {
144007,
},
["Saut de mine rampante"] = {
144008,
149161,
149837,
},
["Crawler Mine Fixate Targetting"] = {
144009,
149148,
},
["Crawler Mine Fixate"] = {
144010,
149147,
},
["Summon Activated Crawler Mine Controller"] = {
144011,
},
["Summon Disassembled Crawler Mine Vehicle"] = {
144012,
},
["Eau de pureté"] = {
144013,
},
["Feu des esprits"] = {
144014,
},
["Scenario: _Crafty"] = {
144015,
},
["Incantation d’Akolik"] = {
144016,
},
["Across the Dunes: Taxi - Begin Ride"] = {
144022,
},
["Tornade toxique"] = {
144029,
144030,
},
["Across the Dunes: Taxi - Summon Ga’nar"] = {
144034,
},
["Across the Dunes: Taxi - Summon Vragor"] = {
144035,
},
["Ping Boss"] = {
144037,
149874,
156500,
168873,
214352,
231732,
281704,
},
["Brise-cristal"] = {
144052,
},
["Spawn Dragon Turtle Boss"] = {
144055,
},
["Etranglement d’esprit"] = {
144057,
144059,
},
["Immondice"] = {
144064,
144066,
},
["Mur de cendres"] = {
144070,
144071,
},
["Orage de jade crépitant"] = {
144076,
144077,
},
["Sensibilité à l’Ombre"] = {
144079,
144176,
},
["Lines in the Sand: Ga’nar’s Wolf Anim Kit"] = {
144083,
},
["Eventreur illusoire"] = {
144084,
145408,
},
["Fourrageur illusoire"] = {
144085,
},
["Embusqué illusoire"] = {
144086,
},
["Garde ailé illusoire"] = {
144087,
},
["Conquérant illusoire"] = {
144088,
145409,
},
["Jet fétide"] = {
144090,
},
["Mande-flammes illusoire"] = {
144091,
145401,
},
["Bannière sire-tonnerre"] = {
144092,
},
["Résonance sonique"] = {
144094,
159114,
},
["Calculé"] = {
144095,
},
["Claque-viande de gronn"] = {
144099,
},
["Chaudron de feu"] = {
144100,
},
["Utiliser le chaudron"] = {
144101,
},
["J’arrive !"] = {
144102,
},
["Explosion de chi focalisée"] = {
144103,
199284,
},
["Chaudron de glace"] = {
144104,
},
["Chaudron de poison"] = {
144105,
},
["Coup d’aile"] = {
144106,
275987,
335853,
396350,
399047,
},
["Toxicité"] = {
144107,
169219,
},
["Bond de Sire-Tonnerre"] = {
144109,
153921,
},
["Soin calculé"] = {
144111,
149553,
},
["Sélection naturelle"] = {
144114,
},
["Enduit de flammes"] = {
144115,
144116,
},
["Eaux revitalisantes"] = {
144117,
144118,
150020,
150022,
176280,
405101,
444127,
1246664,
},
["Barrière d’ambre"] = {
144120,
},
["Clear Tenderizing Strikes"] = {
144122,
},
["Clear Genetic Alteration"] = {
144123,
},
["Clear Hewn"] = {
144124,
},
["Cauldron Ice Check"] = {
144125,
},
["Invocation du boss de la glace"] = {
144128,
},
["Cauldron Fire Check"] = {
144135,
},
["Invocation du boss du feu"] = {
144136,
237277,
},
["Summon Poison Boss"] = {
144137,
},
["Cauldron Poison Check"] = {
144139,
},
["Vertex Color Lime Green"] = {
144140,
},
["Éruption de schiste"] = {
144146,
144147,
144148,
395188,
395195,
395202,
},
["Fade To Black"] = {
144149,
},
["Canon démolisseur"] = {
144153,
144198,
144199,
146843,
146854,
146857,
271244,
271245,
271246,
277632,
286364,
},
["Canons démolisseurs"] = {
144154,
148839,
148840,
148841,
148858,
148860,
148861,
},
["Pose d’atterrissage"] = {
144157,
},
["Feed Wolves Aura"] = {
144169,
},
["Feed Wolves - Clean Up"] = {
144170,
},
["Esprit investi"] = {
144172,
144175,
288117,
},
["Feindre la mort de Grotan"] = {
144173,
},
["Angoisse focalisée"] = {
144174,
1293233,
1293235,
1293236,
},
["Dust Puff When Moving"] = {
144177,
},
["Dust Puff While Moving Effect"] = {
144179,
},
["Queue ardente"] = {
144181,
144182,
},
["Permanent Feign Death (No Anim, Stun, Untrackable)"] = {
144184,
374552,
},
["Lait de glacemère"] = {
144185,
},
["Oasis Waterking Quest Credit"] = {
144186,
},
["Kurak’akan est mort"] = {
144189,
},
["Summon Vragor (Companion Aura)"] = {
144196,
},
["Monter la bulle"] = {
144197,
},
["Perforeuse"] = {
144209,
144218,
144220,
144221,
144296,
148823,
},
["Insectes de Gorgrond"] = {
144211,
},
["Rayon de réparation automatique"] = {
144212,
144213,
145701,
},
["Trait tempête-de-givre"] = {
144214,
},
["Frappe de tempête-de-givre"] = {
144215,
},
["Stalker Clean-up Aura"] = {
144217,
},
["Stalker Clean-up Effect"] = {
144219,
},
["Ash Elemental Spawn"] = {
144222,
},
["Descendre la bulle"] = {
144223,
},
["Laser surchargé"] = {
144228,
},
["Invocation d’élémenbière"] = {
144235,
},
["Identification"] = {
144236,
},
["Fermeture du manipulateur de tuyau"] = {
144242,
},
["Progression de scénario"] = {
144253,
},
["Rayon de mort du tapis roulant"] = {
144282,
144284,
149016,
},
["Sur le tapis roulant"] = {
144287,
},
["Totem de brume empoisonnée"] = {
144288,
},
["Totem de jet fétide"] = {
144289,
},
["Totem cendrefuse"] = {
144290,
},
["Totem de fer rouillé"] = {
144291,
},
["Turret Death Ping"] = {
144292,
},
["Firefly Light Test"] = {
144295,
},
["Invocation d’Urtok"] = {
144298,
},
["Casque de plongée endommagé"] = {
144299,
144301,
216417,
245498,
293934,
293936,
293937,
},
["Generic Dummy Aura 3"] = {
144313,
},
["Mouches du seigneur des Eaux"] = {
144314,
},
["Longue portée"] = {
144325,
144326,
144332,
},
["Ricochet"] = {
144327,
144356,
144375,
258906,
272542,
391649,
},
["Tombe de fer"] = {
144328,
144329,
144334,
},
["Prison de fer"] = {
144330,
144331,
},
["Rayon de purification de la matière"] = {
144335,
},
["Orgueil"] = {
144343,
166361,
173488,
305539,
},
["Summon Sunreaver Onslaught Rep"] = {
144345,
},
["Clear Quest (Sunreaver Onslaught I)"] = {
144346,
},
["Invocation d’un représentant du Kirin Tor"] = {
144347,
},
["Clear Quest (Kirin tor Offensive I)"] = {
144348,
},
["Invocation d’un casque de plongée"] = {
144349,
147196,
},
["Across the Dunes: Summon Intro"] = {
144350,
},
["Marque d’arrogance"] = {
144351,
429241,
429252,
436461,
1234382,
1234383,
1234384,
1234385,
1234386,
},
["Don des titans"] = {
144359,
144363,
146594,
146595,
},
["Bière mortelle d’élémenbière"] = {
144361,
144368,
147371,
},
["Puissance des titans"] = {
144364,
},
["Quest - Default Interact Objective Placement Visual State"] = {
144373,
404406,
},
["Invocation de lave"] = {
144374,
144376,
144377,
145402,
145404,
145405,
352018,
},
["Explosion moqueuse"] = {
144379,
},
["Amélioration d’ego"] = {
144380,
},
["Brûlures de lave"] = {
144383,
145403,
},
["Ailes de la grue"] = {
144385,
},
["Crane Wings Starting Knockback"] = {
144387,
},
["Casser les rochers"] = {
144388,
},
["La foule vous a choisi !!!"] = {
144389,
},
["Marteau brise-roc"] = {
144393,
177407,
304934,
},
["Create Crane Feather Area Trigger"] = {
144395,
},
["Frappes vengeresses"] = {
144396,
144397,
144437,
145584,
},
["Régime de bananes"] = {
144398,
},
["Orgueil croissant"] = {
144400,
},
["Heurtoir puissant"] = {
144401,
},
["Test Damage"] = {
144402,
},
["Basic Tank: Silver"] = {
144412,
},
["Basic Tank: Gold"] = {
144413,
},
["Basic Tank: Endless"] = {
144414,
},
["Basic Tank: Bronze"] = {
144415,
},
["Sève collante"] = {
144424,
211496,
},
["L’héritage de Terokk"] = {
144425,
},
["Scénario : Tournoi des Astres vénérables"] = {
144432,
},
["Faille de dislocation"] = {
144434,
144469,
144589,
144594,
144666,
144667,
},
["Item - Warrior T16 DPS 2P Bonus"] = {
144436,
},
["Rage colossale"] = {
144438,
},
["Item - Warrior T16 DPS 4P Bonus"] = {
144441,
},
["Peine capitale"] = {
144442,
198500,
360150,
360151,
360174,
360175,
360380,
361019,
363746,
363748,
363772,
363774,
368439,
368591,
368592,
368593,
368612,
368707,
},
["Éclatement de bulle"] = {
144443,
147444,
273309,
273335,
411163,
},
["Balayage de serres"] = {
144445,
166774,
176256,
177130,
252540,
454539,
},
["Combo Strike Override 1"] = {
144446,
},
["Combo Strike Override 2"] = {
144447,
},
["Talon Storm"] = {
144453,
144454,
},
["Vents spirituels"] = {
144455,
190842,
190843,
190845,
190850,
191822,
191844,
210880,
251070,
251071,
251113,
251114,
255533,
279705,
279706,
},
["Flight of Arak"] = {
144457,
},
["Laser de dispersion"] = {
144458,
144460,
},
["Brûlure au laser"] = {
144459,
291365,
},
["[DND] Shadowy Ghost Visual"] = {
144465,
180343,
203036,
},
["Armure enflammée"] = {
144467,
},
["Chant inspirant"] = {
144468,
426651,
},
["Chant flamboyant"] = {
144471,
144472,
426653,
},
["Signal d’espoir"] = {
144473,
144474,
144475,
362702,
365823,
365872,
},
["Apparition d’un orbe de victoire"] = {
144478,
144490,
144491,
145241,
145242,
145243,
146716,
},
["Fuite"] = {
144481,
144509,
174631,
197361,
234559,
244444,
246787,
279332,
294974,
312007,
320359,
323322,
373985,
388103,
397704,
399304,
422723,
424807,
429878,
440673,
465224,
1254830,
1271950,
1276984,
1307374,
1307378,
1307380,
1307381,
},
["Déchirer la réalité"] = {
144482,
207042,
207114,
207116,
207129,
207133,
207134,
207135,
},
["Activité sismique"] = {
144483,
144484,
144557,
},
["Impulsion violente"] = {
144485,
149296,
},
["Révéler la famille"] = {
144486,
},
["Goudron explosif"] = {
144492,
144496,
144497,
144498,
144525,
146191,
},
["Nova flamboyante"] = {
144493,
144494,
192003,
436897,
436899,
436964,
},
["Défense téméraire"] = {
144499,
144500,
335582,
},
["[DND] Wolf Boss Visual"] = {
144501,
},
["Item - Warrior T16 Protection 4P Bonus"] = {
144502,
},
["Item - Warrior T16 Protection 2P Bonus"] = {
144503,
},
["Manifestation de la désespérance"] = {
144504,
},
["Hurlement horrifiant"] = {
144506,
388374,
400057,
433728,
},
["Explosion de corruption"] = {
144507,
144654,
203646,
394803,
1302826,
1314158,
},
["Instakill Vehicle"] = {
144508,
},
["Explosion de tourelle"] = {
144510,
1223179,
},
["Monkey Guru - Costume"] = {
144511,
},
["Frapper par derrière"] = {
144512,
},
["Corruption rémanente"] = {
144514,
311261,
},
["Teleport To East  Door"] = {
144518,
},
["Morsure affaiblissante"] = {
144519,
257478,
259880,
384575,
384577,
384579,
},
["DPS"] = {
144521,
},
["Souffle de jadefeu"] = {
144530,
218035,
296782,
},
["Bondir pour tuer"] = {
144531,
144535,
144546,
150612,
150613,
150614,
},
["Trait de jadefeu"] = {
144532,
144541,
144545,
147454,
},
["Mur jadefeu"] = {
144533,
144539,
},
["Brasier jadefeu"] = {
144537,
144538,
},
["Crique ténébreuse"] = {
144549,
},
["Prison corrompue"] = {
144550,
144552,
144559,
144574,
144615,
144636,
144683,
144684,
},
["Garde de bouclier"] = {
144551,
},
["Barrage de mortier"] = {
144553,
144554,
144555,
},
["Appearance - Horde Tank"] = {
144560,
},
["Appearance - Horde Melee"] = {
144561,
},
["Appearance - Horde Caster"] = {
144562,
},
["Emprisonner"] = {
144563,
202614,
202619,
332544,
361879,
},
["Magus du feu de brousse"] = {
144565,
},
["Item - Paladin T16 Protection 4P Bonus"] = {
144566,
},
["Séquence de flammes"] = {
144571,
144572,
},
["Scie-laser"] = {
144573,
144575,
144576,
144918,
145190,
148824,
148825,
},
["Teleport To North Door"] = {
144577,
},
["Teleport To West Door"] = {
144578,
},
["Larmes de Crocs-de-Lune"] = {
144579,
144702,
},
["Item - Paladin T16 Protection 2P Bonus"] = {
144580,
},
["Bénédiction des gardiens"] = {
144581,
},
["Salve de guérison ancestrale"] = {
144583,
},
["Fureur ancestrale"] = {
144585,
269976,
},
["Item - Paladin T16 Retribution 2P Bonus"] = {
144586,
},
["Guerrier de la Lumière"] = {
144587,
210341,
1273089,
},
["Malédiction de Croc-de-Lune"] = {
144590,
},
["Chevauche-vent"] = {
144591,
},
["Etat feu follet superman"] = {
144592,
},
["Item - Paladin T16 Retribution 4P Bonus"] = {
144593,
},
["Pied du géant"] = {
144597,
},
["Cage d’obsidienne"] = {
144598,
144603,
144620,
144621,
},
["Piste des congères"] = {
144599,
},
["test spell"] = {
144600,
},
["test spell 2"] = {
144601,
},
["Appel de la meute"] = {
144602,
144604,
154975,
155668,
162942,
198615,
235886,
235887,
235888,
256488,
272189,
356386,
356387,
356388,
395265,
395288,
},
["Drift Aura"] = {
144605,
},
["Robustesse des buffles"] = {
144606,
144607,
1242197,
},
["Séïsme violent"] = {
144611,
144612,
},
["Item - Paladin T16 Holy 4P Bonus"] = {
144613,
},
["Alimentation de l’étoile de Fer"] = {
144616,
},
["HMC Dummy Effect Periodic Aura B"] = {
144617,
},
["HMC Dummy Effect Periodic Aura C"] = {
144618,
},
["Faveur des rois"] = {
144622,
},
["Trésor hozen englouti"] = {
144623,
},
["Foi inflexible"] = {
144624,
},
["Item - Paladin T16 Holy 2P Bonus"] = {
144625,
},
["Choc titanesque"] = {
144628,
223130,
394876,
400461,
},
["Rafale de jadeflamme"] = {
144630,
},
["Éclair crépitant"] = {
144633,
144634,
144635,
191213,
284106,
284112,
284117,
288205,
470706,
},
["Item - Hunter T16 2P Bonus"] = {
144637,
},
["Balayage spectral"] = {
144638,
144652,
189150,
444333,
},
["Item - Hunter T16 4P Bonus"] = {
144641,
},
["Barrage de chi"] = {
144642,
144643,
144644,
},
["Impact d’étoile de Fer"] = {
144645,
144650,
144653,
148299,
149468,
},
["Shockwave Missile Visual"] = {
144647,
146155,
},
["Expert en explosifs"] = {
144648,
378937,
},
["Projection de corruption"] = {
144649,
},
["Onde infinie"] = {
144651,
144763,
145086,
},
["Empalement d’étoile de Fer"] = {
144655,
},
["Corruption transperçante"] = {
144657,
},
["Battle Pet - Chaos"] = {
144665,
144902,
},
["Horion de carapace"] = {
144669,
274355,
274356,
274357,
1252931,
},
["Parenté brutale"] = {
144670,
145737,
},
["Item - Hunter T16 BM 4P Player Driver"] = {
144671,
},
["Mine rampante"] = {
144673,
144705,
470542,
470543,
},
["Mur d’obsidienne"] = {
144675,
},
["Feu roulant"] = {
144677,
144678,
144679,
144680,
144681,
},
["Ordos Cosmetic State"] = {
144682,
},
["Écrasement de magma"] = {
144688,
374735,
374741,
374753,
},
["Flamme antique"] = {
144691,
144695,
144699,
295365,
295367,
295369,
295372,
295381,
299348,
299350,
303380,
369990,
375583,
},
["Flaque de feu"] = {
144692,
144693,
144694,
155325,
254802,
269155,
269402,
},
["Agonie éternelle"] = {
144696,
144697,
208598,
390268,
},
["Crocs de la lune"] = {
144700,
},
["Regard en soi"] = {
144717,
144724,
144725,
144726,
144727,
146826,
146827,
146828,
146829,
146830,
146831,
146832,
146833,
146834,
146835,
146836,
146837,
},
["Séquence de détonation"] = {
144718,
144732,
144753,
144754,
144755,
157867,
157884,
},
["Essence de corruption"] = {
144733,
148452,
205294,
205297,
205298,
},
["Etincelle temporelle"] = {
144734,
144779,
144840,
},
["Score infini"] = {
144735,
},
["Manifestation de la corruption"] = {
144739,
},
["Faille contaminée"] = {
144741,
144742,
144982,
144984,
},
["Désacralisation"] = {
144745,
144748,
144758,
144762,
144817,
183743,
185590,
317547,
345007,
345008,
1232346,
1234559,
1234689,
1234698,
},
["Désacralisation surpuissante"] = {
144749,
144816,
145829,
},
["Item - Druid T16 Balance 4P Bonus"] = {
144756,
},
["Augmente toutes les résistances de 5"] = {
144757,
},
["Arme désacralisée"] = {
144760,
145880,
},
["Loulou"] = {
144761,
261981,
1224434,
},
["[DND] Moon Moon Dance"] = {
144764,
},
["Explosion de mine rampante"] = {
144766,
},
["Item - Druid T16 Balance 2P Bonus"] = {
144767,
},
["[DND] Moon Moon Jump"] = {
144769,
144830,
},
["Dummy to Fin Longpaw"] = {
144775,
},
["Manifestation Spawn"] = {
144778,
},
["Dysplasie temporelle"] = {
144780,
},
["Rune fantomatique"] = {
144783,
144806,
},
["Reflet de soi"] = {
144784,
144788,
144800,
243159,
},
["Voile de Croc-de-Lune"] = {
144787,
},
["Explosion engloutie"] = {
144791,
},
["Explosion d’étoile de Fer"] = {
144798,
177438,
280095,
},
["Lance-tonnerre"] = {
144805,
144807,
144811,
144812,
144987,
144988,
169232,
},
["Invocation de vilpétale"] = {
144810,
},
["Arme désacralisée surpuissante"] = {
144818,
},
["Puissance du Dieu très ancien"] = {
144819,
144820,
},
["Déchaîné"] = {
144832,
144836,
146173,
146174,
332459,
332472,
354077,
354083,
354085,
354086,
363220,
363222,
363223,
},
["Been Clicked"] = {
144834,
},
["Item - Druid T16 Feral 4P Bonus"] = {
144841,
},
["Phase Two Transform"] = {
144842,
},
["Gonfler d’orgueil"] = {
144843,
144863,
},
["Corruption titanesque"] = {
144848,
},
["Epreuve de sérénité"] = {
144849,
},
["Epreuve de dépendance"] = {
144850,
146712,
},
["Epreuve de confiance"] = {
144851,
},
["Transition Visual"] = {
144852,
145222,
146756,
146845,
},
["Ultime don"] = {
144854,
},
["Item - Druid T16 Feral 2P Bonus"] = {
144864,
},
["Entrée dans le royaume d’Y’Shaarj"] = {
144866,
144867,
144868,
144870,
144878,
147266,
},
["Item - Druid T16 Restoration 2P Bonus"] = {
144869,
},
["Sage soigneur"] = {
144871,
},
["Item - Druid T16 Restoration 4P Bonus"] = {
144875,
},
["Item - Druid T16 Guardian 2P Bonus"] = {
144879,
},
["Déferlante de bière puante"] = {
144882,
146590,
},
["Item - Druid T16 Guardian 4P Bonus"] = {
144887,
},
["Vigueur d’Ursoc"] = {
144888,
},
["Gardien quilen"] = {
144889,
},
["Bug 365757 Fired!"] = {
144890,
},
["Bug 365757 Jump"] = {
144891,
},
["Teleport To South Door"] = {
144895,
},
["Item - Death Knight T16 DPS 2P Bonus"] = {
144899,
},
["Fury Prison"] = {
144900,
},
["Linceul"] = {
144901,
323146,
1251598,
},
["Item - Death Knight T16 DPS 4P Bonus"] = {
144907,
},
["Item - Death Knight T16 DPS 4P Bonus (Hidden)"] = {
144909,
},
["Orgueil fracassant"] = {
144910,
144911,
},
["Explosion de goudron"] = {
144919,
271624,
},
["Protection d’Y’Shaarj"] = {
144920,
144945,
},
["Durcissement de la chair"] = {
144922,
145218,
},
["Éclat terrestre"] = {
144923,
},
["Bolas"] = {
144932,
144935,
158722,
167097,
167098,
215286,
215287,
253493,
253494,
},
["Item - Death Knight T16 Blood 2P Bonus"] = {
144934,
},
["Absorption d’énergie"] = {
144946,
356093,
474415,
},
["Puissance grandissante"] = {
144947,
146999,
248424,
353288,
355049,
},
["Mur d’os"] = {
144948,
145719,
},
["Item - Death Knight T16 Blood 4P Bonus"] = {
144950,
},
["Porte-mort"] = {
144953,
1302277,
},
["Royaume d’Y’Shaarj"] = {
144954,
144958,
145647,
},
["Ambient FX"] = {
144955,
},
["Saut au sol"] = {
144956,
145231,
161346,
},
["Soupe de nouilles"] = {
144957,
146440,
149020,
149026,
},
["Soupe de nouilles de luxe"] = {
144959,
},
["Soupe de nouilles « Les Trésors de la Pandarie »"] = {
144960,
146442,
},
["Item - Shaman T16 Enhancement 2P Bonus"] = {
144962,
},
["Souffle de chaleur brûlante"] = {
144963,
},
["Flot des éléments"] = {
144964,
},
["Burning Heat Breath Effect"] = {
144965,
},
["Item - Shaman T16 Enhancement 4P Bonus"] = {
144966,
},
["Lava Lash Highlight (DND)"] = {
144967,
},
["Biting Frost Breath Effect"] = {
144968,
},
["Combattant en mêlée"] = {
144975,
},
["Lanceur de sorts"] = {
144977,
225958,
},
["Corruption majeure"] = {
144979,
},
["Corruption supérieure"] = {
144980,
},
["Tourbillon corrupteur"] = {
144985,
144989,
145036,
},
["Glyph Boss Credit"] = {
144990,
144991,
144992,
},
["Whirling Corruption Additional Missile"] = {
144994,
},
["Souffle de givre mordant"] = {
144995,
},
["Item - Shaman T16 Elemental 2P Bonus"] = {
144998,
},
["Décharge élémentaire"] = {
144999,
},
["Item - Shaman T16 Elemental 4P Bonus"] = {
145003,
},
["Item - Monk T16 Windwalker 2P Bonus"] = {
145004,
},
["Déchaîner la corruption"] = {
145005,
145006,
145007,
145768,
145769,
306656,
306661,
306678,
306679,
429487,
429521,
},
["Énergiser le briseur de combo"] = {
145008,
},
["Annuler le destin"] = {
145009,
145010,
145014,
145015,
},
["Trophée d’ogre"] = {
145011,
145013,
},
["Inspiration d’ogre"] = {
145012,
145018,
145021,
},
["Item - Monk T16 Windwalker 4P Bonus"] = {
145022,
},
["Tourbillon corrupteur surpuissant"] = {
145023,
145033,
145037,
145833,
},
["Focalisation de Xuen"] = {
145024,
252768,
},
["Sniper à genoux"] = {
145028,
},
["Rewind Fate Visual"] = {
145031,
},
["Feign Death, Sha Victim, Untrackable"] = {
145034,
146331,
146348,
},
["Kit de stand de nouilles"] = {
145038,
149108,
},
["Montée de gronn"] = {
145040,
},
["Monter une chimère"] = {
145041,
145042,
},
["Corruption stimulante"] = {
145043,
147564,
149536,
},
["Item - Monk T16 Brewmaster 2P Bonus"] = {
145049,
},
["Protection de Niuzao"] = {
145051,
442747,
442749,
},
["Orgueil dévorant"] = {
145053,
},
["Item - Monk T16 Brewmaster 4P Bonus"] = {
145055,
},
["Soins purifiés"] = {
145056,
},
["Kit de stand de nouilles de luxe"] = {
145061,
149110,
},
["Kit de stand de nouilles « Les Trésors de la Pandarie »"] = {
145062,
149113,
},
["Stand de nouilles"] = {
145063,
145166,
146424,
146931,
146933,
146936,
},
["Toucher d’Y’Shaarj"] = {
145065,
145071,
145096,
145163,
145599,
147553,
149524,
},
["Hasabel la Garde-portail"] = {
145069,
},
["Item - Warlock T16 2P Bonus"] = {
145072,
},
["Corruption résiduelle"] = {
145073,
145074,
},
["Emprise surpuissante"] = {
145082,
},
["Stand de nouilles de luxe"] = {
145083,
145169,
146934,
146937,
},
["Stand de nouilles « Les Trésors de la Pandarie »"] = {
145084,
145196,
146938,
},
["Courroux ardent"] = {
145085,
146043,
183854,
},
["Basic Healer: Silver"] = {
145087,
},
["Basic Healer: Gold"] = {
145088,
},
["Basic Healer: Endless"] = {
145089,
},
["Basic Healer: Bronze"] = {
145090,
},
["Item - Warlock T16 4P Bonus"] = {
145091,
},
["Poison réactif"] = {
145092,
145093,
145094,
145095,
},
["Danse de la foudre"] = {
145101,
145102,
145104,
145105,
1286434,
},
["Don d’Ysera"] = {
145108,
145109,
145110,
452978,
},
["Amalgame"] = {
145118,
},
["Des renforts !"] = {
145119,
},
["Corruption non contenue"] = {
145126,
145128,
145194,
145679,
},
["Kill Credit: Goren Wave"] = {
145130,
},
["Chronométéore"] = {
145131,
},
["Croc-de-Lune"] = {
145133,
213630,
213645,
},
["Feuille tranchante"] = {
145137,
275782,
1304559,
1304560,
1304561,
1304840,
1323029,
1323030,
1323031,
1323032,
},
["Extraire la corruption"] = {
145139,
145140,
145143,
145144,
145145,
145149,
155226,
},
["Reconnaissance"] = {
145148,
303522,
450772,
450839,
450841,
},
["Draka Exposition 1"] = {
145150,
},
["Griffes de sang"] = {
145152,
319439,
},
["Rêve de Cénarius"] = {
145153,
145162,
158497,
158501,
158504,
372119,
372152,
372523,
},
["Barrière électromagnétique"] = {
145154,
146663,
},
["Noir remboursement"] = {
145159,
},
["Hunter's Mark Chest Test"] = {
145160,
},
["Maître des braises"] = {
145164,
},
["Ember Master Hidden Cooldown"] = {
145165,
},
["Kit de grand stand de nouilles"] = {
145167,
},
["Lavalisk State"] = {
145168,
},
["Kit de grand stand de nouilles de luxe"] = {
145170,
},
["Toucher surpuissant d’Y’Shaarj"] = {
145171,
145175,
145710,
145832,
},
["Frappe d’ogre"] = {
145173,
145181,
},
["Item - Priest T16 Shadow 2P Bonus"] = {
145174,
},
["Item - Priest T16 Shadow 4P Bonus"] = {
145179,
},
["Lance tueuse de géant"] = {
145182,
145184,
145186,
145187,
145189,
},
["Désespoir déchirant"] = {
145183,
145207,
},
["Item - Rogue T16 2P Bonus"] = {
145185,
},
["Lames silencieuses"] = {
145193,
},
["Désespoir déchirant surpuissant"] = {
145195,
145831,
149252,
},
["Kit de grand stand de nouilles « Les Trésors de la Pandarie »"] = {
145197,
},
["Chante-ruche illusoire"] = {
145198,
},
["Désespoir foudroyant"] = {
145199,
145213,
},
["Aqualyte illusoire"] = {
145204,
},
["Bombe d’eau"] = {
145206,
145208,
405555,
405619,
},
["Item - Rogue T16 4P Bonus"] = {
145210,
},
["Forger Aura"] = {
145220,
},
["Magie interdite"] = {
145230,
145240,
},
["Porte-drapeau gueule-de-dragon"] = {
145232,
},
["Lancer de hache en plein cœur"] = {
145235,
},
["Poussière d'étoile"] = {
145236,
},
["Porte-drapeau kor’kron"] = {
145239,
},
["Phase Three Transform"] = {
145246,
145598,
},
["Toxicologue"] = {
145249,
},
["Item - Mage T16 2P Bonus"] = {
145251,
},
["Magie profonde"] = {
145252,
},
["Flammes toutes-puissantes"] = {
145254,
},
["Aspect de Croc-de-Lune"] = {
145255,
},
["Item - Mage T16 4P Bonus"] = {
145257,
},
["Tunnelier illusoire"] = {
145258,
},
["Adepte ardent"] = {
145261,
},
["Explosion algide"] = {
145264,
297208,
329158,
},
["Ceature XForm"] = {
145265,
},
["Scene - Giantland Corpses"] = {
145268,
},
["Période de rodage"] = {
145269,
},
["Create Conveyor Trigger"] = {
145272,
},
["Doute incarné"] = {
145275,
149347,
},
["Désespoir incarné"] = {
145276,
},
["Marteau du magma"] = {
145277,
145287,
},
["Tempête de vent"] = {
145286,
145817,
165820,
167561,
252934,
285151,
304361,
304363,
304365,
304367,
304368,
381911,
433252,
433253,
433256,
433263,
433264,
433265,
435257,
435258,
435259,
435260,
435261,
435262,
},
["Brouillage de la matière"] = {
145288,
145369,
145393,
},
["Champ temporel : Hâte"] = {
145293,
},
["Orbe de lumière"] = {
145299,
145345,
145705,
149008,
},
["Tranches de pommette assaisonnées"] = {
145305,
},
["Item - Priest T16 Healer 2P Bonus"] = {
145306,
},
["Soupe de fleurs épicée"] = {
145307,
},
["Glace à la mangue"] = {
145308,
},
["Délice du fermier"] = {
145309,
},
["Champibons farcis"] = {
145310,
},
["Omelette mousseuse de plumesoie"] = {
145311,
},
["Fracasser la prison de Givrefeu"] = {
145313,
},
["Wall of Ice"] = {
145314,
},
["Invocation de Chronalis"] = {
145316,
},
["Dragonnet de bronze"] = {
145319,
},
["Razor Hill - 5.4 - Shaman Heal Trigger"] = {
145321,
145326,
},
["Totem de Draka"] = {
145322,
},
["Foi dévouée"] = {
145327,
},
["Soigneur pieux"] = {
145330,
},
["Faible d’esprit"] = {
145331,
148440,
},
["Récupérateur de bière"] = {
145333,
},
["Item - Priest T16 Healer 4P Bonus"] = {
145334,
},
["Absolution"] = {
145336,
170866,
210569,
212056,
235437,
235440,
235443,
235449,
310623,
312036,
313783,
321719,
325040,
325560,
329336,
345103,
345202,
346080,
},
["Shoot Magic Ritual Stuff"] = {
145338,
145339,
},
["Faveur d’Exurotus"] = {
145342,
146091,
},
["Parler à Rota Peau-Ferme"] = {
145343,
},
["Headcount: Summon Frostwolf Grunt Conversation Bunny"] = {
145348,
},
["Lasso magnétique"] = {
145351,
145358,
},
["Porte une boule de neige"] = {
145359,
},
["Permanent Feign Death (Stun, Untrackable, Uninteractible, Immune)"] = {
145362,
},
["Permanent Feign Death (Stun, Untrackable, Immune)"] = {
145363,
165097,
169093,
},
["Razor Hill - 5.4 - Attack Training Dummy"] = {
145364,
},
["Draka Exposition 2"] = {
145368,
},
["Razor Hill - 5.4 - Attack Archery Dummy"] = {
145372,
},
["Esprit résolu"] = {
145374,
},
["Frappe des vents"] = {
145375,
262117,
},
["Prison de fureur"] = {
145376,
161613,
161624,
161627,
161647,
},
["Éruption d’eau"] = {
145377,
},
["Item - Shaman T16 Restoration 2P Bonus"] = {
145378,
},
["Barrière de la nature"] = {
145379,
},
["Item - Shaman T16 Restoration 4P Bonus"] = {
145380,
},
["Item - Shaman T16 Restoration 4P Cosmetic"] = {
145384,
},
["Marcheur des esprits champion"] = {
145385,
},
["Pale Capture Quest Credit"] = {
145387,
},
["Anomalie temporelle"] = {
145389,
161039,
161044,
161053,
161056,
198156,
373861,
373862,
377826,
395552,
395555,
407552,
407569,
407570,
407572,
407602,
407617,
410608,
},
["Item - Shaman T16 Restoration 4P Summon Dummy Cast"] = {
145390,
},
["Item - Shaman T16 Restoration 4P Heal Trigger"] = {
145394,
},
["Iron March Light Visual"] = {
145395,
},
["Item - Shaman T16 Restoration 4P Heal Target Dummy"] = {
145399,
},
["Appel de Bip-Bip"] = {
145412,
},
["Appel des brumes"] = {
145430,
229999,
279731,
},
["Item - Monk T16 Mistweaver 2P Bonus"] = {
145439,
},
["Barrière de Yu’lon"] = {
145441,
},
["Armure du mage"] = {
145442,
164309,
183079,
},
["Item - Monk T16 Mistweaver 4P Bonus"] = {
145449,
},
["Onde de brume"] = {
145450,
149112,
},
["Automated Shredder Death Notify"] = {
145453,
},
["Invocation d’Ahura"] = {
145454,
145463,
145473,
},
["Invocation de Maluuf"] = {
145455,
145464,
},
["Invocation de Hogo"] = {
145456,
145465,
145474,
145476,
145478,
},
["Rune de puissance mogu"] = {
145458,
145460,
145461,
255475,
255476,
},
["Invocation d’Akama"] = {
145466,
145475,
145477,
148873,
164798,
165089,
222822,
},
["Sur la plateforme"] = {
145480,
},
["Prison élémentaire"] = {
145482,
},
["Draka et Drek’Thar à proximité"] = {
145491,
},
["The Ascent - Clean up"] = {
145492,
},
["Kill Credit: Draka"] = {
145498,
},
["Into the Boneslag: Summon Lokra"] = {
145501,
},
["Kill Credit: Exurotus"] = {
145502,
},
["Into the Boneslag: Summon Asha"] = {
145503,
},
["Rituel de Drek’Thar"] = {
145504,
},
["Fury of Frostfire - Clean up"] = {
145505,
172696,
},
["Carrying Drek'thar's Totem"] = {
145506,
},
["Fury of Frostfire - Anvillix Clean-Up"] = {
145507,
},
["Etouffement kor’kron"] = {
145509,
145510,
145511,
},
["Corruption décroissante"] = {
145516,
145517,
},
["Rocher antique"] = {
145521,
},
["Frappe animée"] = {
145523,
250490,
1238293,
},
["Portail mineur"] = {
145524,
145531,
149564,
},
["Pot de vin"] = {
145553,
},
["Cosmetic - Burning Hanging Warlock"] = {
145567,
},
["Cindermaw Quest Credit"] = {
145577,
},
["Prêtes pour l’action !"] = {
145580,
},
["Infusion de Granule de feu"] = {
145582,
},
["Coup de poing ardent"] = {
145583,
},
["Mort de Goren enflammé"] = {
145586,
145587,
},
["Nuage sha"] = {
145590,
145591,
227623,
},
["Flaming Goren Death - Kill Credit"] = {
145596,
},
["Goblin Cosmetic"] = {
145597,
},
["Goblin Cosmetic (Dead)"] = {
145600,
},
["5.4 - Cosmetic - Healing Tide Totem Aura"] = {
145601,
},
["Prophétie de l’Outreterre"] = {
145607,
},
["Éclaboussure de lave"] = {
145618,
152809,
163111,
163112,
375397,
392217,
392225,
},
["Prédominance"] = {
145620,
145632,
328865,
},
["Libérer un Gobelin"] = {
145623,
},
["Chaîne de corruption"] = {
145631,
145653,
},
["Entrée en quarantaine"] = {
145633,
},
["Lave ardente"] = {
145636,
145673,
353247,
384449,
},
["Balayage de magma"] = {
145642,
155961,
464379,
470165,
},
["Contrôle d’un puissant démon"] = {
145646,
},
["Tir du cobra"] = {
145654,
193455,
213829,
262838,
284223,
291363,
300646,
300647,
425649,
427406,
},
["Tourment partagé"] = {
145655,
},
["Gamon Cosmetic State"] = {
145662,
},
["Gamon Chain 1"] = {
145669,
},
["Gamon Chain 2"] = {
145670,
},
["Déverrouillage des chaînes"] = {
145671,
179852,
},
["Draka's Earth Elemental Totem"] = {
145678,
},
["10% de points de vie"] = {
145683,
285069,
386604,
},
["Prophetic Nova"] = {
145686,
},
["Crache-magma"] = {
145693,
145695,
398461,
398462,
398463,
},
["Xu Fu, petit de Xuen"] = {
145696,
},
["Chi Chi, gruon de Chi Ji"] = {
145697,
},
["Yu’la, dragonnet de Yu’lon"] = {
145698,
},
["Zao, bufflon de Niuzao"] = {
145699,
},
["Draka Exposition 3"] = {
145703,
},
["Bombe coup de vent"] = {
145712,
145714,
145715,
145716,
145717,
145718,
},
["Tir laser surchargé"] = {
145721,
},
["Glyphe des anges"] = {
145722,
145724,
148275,
},
["Meet Us at Starfall Outpost: Quest Accept Client-Side Scene"] = {
145723,
},
["Parchemin de résurrection"] = {
145728,
442201,
},
["Totem de résistance"] = {
145729,
145730,
145732,
},
["Peur glacée"] = {
145733,
145735,
},
["Item - Hunter T16 BM 4P Pet Driver"] = {
145738,
},
["Mine à pointes"] = {
145740,
146682,
154267,
},
["Chaînes d’esclave"] = {
145744,
148616,
},
["Launch Task: Thunderlord Armbands"] = {
145745,
},
["Into the Boneslag: Summon Gana"] = {
145749,
},
["Into the Boneslag: Summon Makar"] = {
145750,
},
["Permanent Feign Death (No Anim)"] = {
145751,
},
["Détonation de mine à pointes"] = {
145752,
145770,
145772,
148506,
148664,
154269,
},
["Invocation d’un gratte-les-os apprivoisé"] = {
145753,
},
["Charognards de flammes"] = {
145755,
},
["Land of Giants - Clean up"] = {
145756,
},
["Chaîne de l’avant-garde"] = {
145761,
146306,
},
["Frappe de l’avant-garde"] = {
145764,
},
["Tempête de l’avant-garde"] = {
145767,
145771,
},
["Mesures de sécurité de la quarantaine"] = {
145773,
145776,
145779,
},
["Barrière terrestre"] = {
145778,
158708,
171647,
365214,
},
["Croc-en-chaîne"] = {
145788,
145837,
},
["Draka est proche"] = {
145792,
325522,
326106,
},
["Soul Shards of Summoning: Event to Cordana Aura Spacer"] = {
145795,
},
["Companion Clean Up"] = {
145797,
},
["Invocation d’Orgroc"] = {
145798,
},
["Énergie de Garrosh"] = {
145801,
},
["Iron March Client Scene"] = {
145811,
},
["Rage de l’impératrice"] = {
145812,
145813,
},
["Orgueil en pleine croissance"] = {
145818,
},
["Cancel Client Scene"] = {
145819,
204665,
},
["Enveloppe d’ambre"] = {
145828,
},
["Renversement de forgeron"] = {
145854,
149873,
},
["Etat de faille du Vide"] = {
145856,
},
["Cordana Gangrechant"] = {
145859,
},
["Egocentré"] = {
145861,
},
["Système de défense de classe « Armageddon » GB-11010"] = {
145864,
},
["Stake Visual"] = {
145878,
},
["Bière récupérée"] = {
145881,
},
["Ennouillé"] = {
145883,
},
["Nouilles"] = {
145884,
147143,
147144,
},
["Bols"] = {
145885,
145886,
},
["Bouillon bouillant"] = {
145887,
145888,
},
["Suffisance"] = {
145891,
145893,
145894,
145895,
145897,
361992,
},
["Invocation d’une créature du Vide"] = {
145901,
},
["Saccage à la lame dentelée"] = {
145907,
145908,
},
["Immerseus Bonus"] = {
145909,
},
["Fallen Protectors Bonus"] = {
145910,
},
["Norushen Bonus"] = {
145911,
},
["Sha of Pride Bonus"] = {
145912,
},
["Galakras Bonus"] = {
145913,
},
["Iron Juggernaut Bonus"] = {
145914,
},
["Dark Shaman Bonus"] = {
145915,
},
["General Nazgrim Bonus"] = {
145916,
},
["Malkorok Bonus"] = {
145917,
},
["Siegecrafter Blackfuse Bonus"] = {
145918,
},
["Spoils of Pandaria Bonus"] = {
145919,
},
["Thok the Bloodthirsty Bonus"] = {
145920,
},
["Klaxxi Paragons Bonus"] = {
145921,
},
["Garrosh Hellscream Bonus"] = {
145922,
},
["Immerseus Bonus Loot"] = {
145923,
163435,
},
["Fallen Protectors Bonus Loot"] = {
145924,
163533,
},
["Norushen Bonus Loot"] = {
145925,
165021,
},
["Sha of Pride Bonus Loot"] = {
145926,
165037,
},
["Galakras Bonus Loot"] = {
145927,
165038,
},
["Iron Juggernaut Bonus Loot"] = {
145928,
165041,
},
["Dark Shaman Bonus Loot"] = {
145929,
165043,
},
["General Nazgrim Bonus Loot"] = {
145930,
165044,
},
["Malkorok Bonus Loot"] = {
145931,
165045,
},
["Siegecrafter Blackfuse Bonus Loot"] = {
145932,
165048,
},
["Spoils of Pandaria Bonus Loot"] = {
145933,
165046,
},
["Thok the Bloodthirsty Bonus Loot"] = {
145934,
165047,
},
["Klaxxi Paragons Bonus Loot"] = {
145935,
165049,
},
["Garrosh Hellscream Bonus Loot"] = {
145936,
165050,
},
["Rage de casse-crâne"] = {
145937,
166898,
},
["Coup de hache primitif"] = {
145938,
},
["Suffisante croissante"] = {
145940,
},
["Arrogance"] = {
145941,
234113,
234115,
234317,
313216,
313217,
},
["Vanité"] = {
145942,
},
["Lié par le combat"] = {
145943,
},
["Frappe sha"] = {
145944,
},
["Shadowy Ghost Cosmetic Spawn Spell"] = {
145945,
176005,
176006,
},
["Giantstalker - Clean up"] = {
145947,
},
["Brûler les cadavres de Loups-de-givre"] = {
145949,
146516,
},
["Garrosh Hellscream Push Loot 2"] = {
145952,
},
["Garrosh Hellscream Push Loot 2.1"] = {
145954,
},
["Promptitude"] = {
145955,
146019,
146025,
389865,
},
["Garrosh Hellscream Push Loot 2.2"] = {
145956,
},
["Jump Charge 5 Yards in Front of Target"] = {
145970,
},
["Jump Charge 5 Yards in Front of/Away from Target"] = {
145972,
},
["5.4 Tradeskills - Cooking Noodle Cart - Tier 1 - 10p Spawn"] = {
145973,
},
["Canalisation de porte"] = {
145979,
},
["Jump Charge 5 Yards Away from Target"] = {
145980,
},
["Fureur sombre"] = {
145995,
243111,
243113,
243114,
314309,
},
["Force de la pierre"] = {
145998,
1234685,
},
["Hurlement de l’effroi"] = {
146002,
},
["BRÛLER"] = {
146006,
},
["Apparition des morts"] = {
146007,
},
["Suffisance incapacitante"] = {
146009,
},
["Cosmetic - Chains (Above Base -> Left Hand, Thinner, Straight)"] = {
146013,
},
["Cosmetic - Chains (Above Base -> Right Hand, Thinner, Straight)"] = {
146014,
},
["Boule de feu funeste"] = {
146018,
},
["Bris des chaînes"] = {
146026,
149340,
192495,
201375,
222017,
360047,
363186,
},
["Balle en fusion"] = {
146028,
147073,
147160,
257641,
284184,
463811,
},
["Artisanat de forgeron"] = {
146030,
},
["La Bombe"] = {
146033,
},
["Pensée amplifiée"] = {
146046,
1243557,
},
["Item - Attacks Proc Intellect"] = {
146047,
148898,
148907,
},
["Catching His Eye: Summon Cordana Felsong at Starfall Outpost"] = {
146048,
},
["Hurlesang"] = {
146058,
},
["Frappe multiple"] = {
146059,
146176,
146177,
146178,
},
["Invocation d’orgueil amalgamé"] = {
146062,
146084,
146086,
146087,
146088,
},
["Lame des Cent marches"] = {
146068,
146081,
},
["Viens par ici !"] = {
146078,
},
["5.4 Tradeskills - Cooking Noodle Cart - Tier 2 - 10p Spawn"] = {
146079,
},
["5.4 Tradeskills - Cooking Noodle Cart - Tier 3 - 10p Spawn"] = {
146080,
},
["Excellent terrain de chasse d’Hemet : chaise d’Hemet et anim de base"] = {
146082,
},
["Kill Credit - Shadowmoon Valley - Kill Wolfkill - JP3"] = {
146085,
},
["Launch Quest Prune the Podlings"] = {
146090,
},
["Overcharged Visual"] = {
146092,
},
["Fragment - Cosmetic Toss Spell"] = {
146093,
},
["Bâton d’eau résonnante"] = {
146098,
146099,
146582,
146679,
},
["Choc magnétique"] = {
146107,
},
["La première hache"] = {
146108,
},
["Catching His Eye: Cordana Felsong at Crossroads Area Trigger Client-Side Scene"] = {
146109,
},
["Invocation de l’Essence d’Exurotus"] = {
146112,
},
["After Them!: Summon Lokra"] = {
146114,
},
["Summon Essence of Exurotus - Missile"] = {
146115,
},
["Frappe de missile"] = {
146119,
},
["Magnetic Crush Visual"] = {
146123,
},
["Doute de soi"] = {
146124,
},
["Catching His Eye: Cordana Felsong at Cave Entrance Area Trigger Client-Side Scene"] = {
146129,
},
["Cosmetic - Fel Fire Channeling Omni"] = {
146130,
},
["Griffe de la colère ardente"] = {
146141,
146142,
},
["Hemet's Happy Hunting Grounds: Hemet Fires Grenade Launcher"] = {
146151,
},
["Cristal de foliolin"] = {
146156,
146212,
},
["Gangrené"] = {
146161,
146164,
147629,
},
["Tempête ombreuse"] = {
146163,
146167,
146170,
},
["Catching His Eye: Event to Khadgar Aura Spacer"] = {
146165,
},
["Déchaînement de la Fureur"] = {
146168,
},
["Egratigné"] = {
146179,
},
["Coup de vent de la grue"] = {
146180,
146182,
146185,
},
["Launch Task: Lighting the Way"] = {
146181,
},
["Colère des Sombrelances"] = {
146184,
},
["Nova de l’ombre"] = {
146186,
170187,
183768,
188402,
191028,
191144,
191150,
197799,
197800,
202839,
209781,
217079,
218292,
219110,
223621,
260235,
265374,
353782,
376915,
401451,
1226658,
1265961,
1266267,
1282507,
1282757,
},
["Orgueil bestial"] = {
146187,
},
["Éminence"] = {
146189,
146190,
216255,
228729,
353584,
},
["Ominous Portents: Vial of Moonwater Blocking Aura"] = {
146192,
},
["Endurance de Niuzao"] = {
146193,
148010,
148958,
},
["Rafale de Xuen"] = {
146194,
146195,
147891,
148957,
149276,
452117,
452130,
452137,
},
["Shrouding Stones: Shrouding Stone Knockback on Open"] = {
146196,
},
["Essence de Yu’lon"] = {
146197,
146198,
148008,
148954,
440835,
440836,
},
["Esprit de Chi Ji"] = {
146199,
146200,
148009,
148956,
},
["Poisonous Bunny"] = {
146201,
},
["War Beast Killed"] = {
146203,
},
["Morsure de Yu’lon"] = {
146218,
},
["Item - Spells Proc Crit"] = {
146219,
},
["Launch Quest Collect Karabor Axes"] = {
146224,
},
["Launch Quest Collect Karabor Weapons - JP3"] = {
146229,
},
["Launch Quest Deadly Bunnies"] = {
146231,
},
["Catching His Eye: Captured All-Seeing Eye's Chains"] = {
146234,
},
["Création de ceinture"] = {
146236,
146259,
146268,
146276,
168682,
168705,
168718,
168731,
168744,
168757,
181719,
185216,
187906,
187918,
187926,
187934,
240417,
242854,
252887,
254631,
254632,
254633,
254778,
294412,
400676,
421766,
1270702,
},
["Création de bottes"] = {
146237,
146260,
146269,
146277,
168687,
168710,
168723,
168736,
168749,
168762,
181720,
185210,
187901,
187913,
187921,
187929,
240413,
242855,
252884,
254624,
254625,
254626,
254780,
294416,
400678,
421756,
454310,
469460,
1270713,
},
["Création de plastron"] = {
146238,
146261,
146270,
289093,
289094,
289095,
289145,
289146,
289147,
400668,
421761,
424326,
454408,
469461,
1270715,
},
["Création de gants"] = {
146239,
146263,
146271,
146279,
168115,
168686,
168709,
168722,
168735,
168748,
168761,
181724,
185212,
187902,
187914,
187922,
187930,
240422,
242858,
252889,
254634,
254635,
254636,
254777,
294406,
400682,
421758,
1270712,
},
["Création de heaume"] = {
146240,
146264,
146272,
146280,
168685,
168708,
168721,
168734,
168747,
168760,
181725,
185213,
187903,
187915,
187923,
187931,
240414,
242859,
252895,
254646,
254648,
254649,
254783,
289097,
289098,
289099,
289148,
289150,
289151,
400665,
},
["Création de jambières"] = {
146241,
146265,
146273,
146281,
168684,
168707,
168720,
168733,
168746,
168759,
181726,
185214,
187904,
187916,
187924,
187932,
240415,
242860,
252886,
254628,
254629,
254630,
254779,
294414,
400671,
421764,
454411,
469457,
1270708,
},
["Création d’épaulières"] = {
146242,
146266,
146274,
146282,
168683,
168706,
168719,
168732,
168745,
168758,
181731,
185215,
187905,
187917,
187925,
187933,
189834,
289027,
289090,
289092,
289142,
289143,
289144,
454412,
469456,
},
["Création de brassards"] = {
146243,
146267,
146275,
146283,
168084,
168712,
168725,
168738,
168751,
168764,
181721,
185205,
187899,
187911,
187919,
187927,
240411,
240433,
242842,
252890,
254617,
254622,
254623,
254776,
294418,
400674,
421760,
1270716,
},
["Création d’un anneau"] = {
146244,
168103,
185217,
187907,
},
["Scandale"] = {
146245,
253385,
261777,
},
["Création de cape"] = {
146246,
168679,
168702,
168715,
168728,
168741,
168754,
181723,
185219,
187909,
240420,
242857,
252892,
254774,
294408,
400684,
421753,
1270714,
},
["Mort du missile surchargé"] = {
146248,
},
["Voie des fleurs"] = {
146253,
146255,
146256,
146257,
},
["Frappes fatales"] = {
146254,
},
["Moving Target: Summon Lokra"] = {
146258,
},
["Création de robe"] = {
146278,
230490,
},
["Cruauté"] = {
146285,
335070,
392931,
},
["Item - Proc Critical Strike"] = {
146286,
177071,
},
["Moving Target: Summon Makar"] = {
146287,
},
["Moving Target: Summon Asha"] = {
146288,
},
["Paralysie de masse"] = {
146289,
},
["Pollen caustique"] = {
146290,
146291,
},
["Cruel"] = {
146293,
},
["Vélocité céleste"] = {
146296,
},
["Shrouding Stones: Shrouding Stone Destroyed - Northern"] = {
146297,
},
["Shrouding Stones: Shrouding Stone Destroyed - Central"] = {
146301,
},
["Cosmetic - Moonbeam Blue State"] = {
146302,
},
["Fel Captive: Cancel Evl'ii Maintain Summon Aura"] = {
146303,
},
["Ominous Portents: Summon Vehicle"] = {
146304,
},
["Cosmetic - Moonbeam Blue State (scale x0.5)"] = {
146305,
},
["Habile"] = {
146308,
1246366,
},
["Agilité inconstante"] = {
146310,
},
["Maître céleste"] = {
146312,
},
["Restauration titanesque"] = {
146314,
},
["Guerre juste"] = {
146319,
},
["Contemplation intérieure"] = {
146323,
},
["Cutter Laser Target"] = {
146325,
},
["Pollen soporifique"] = {
146328,
},
["Void Creature Summon Periodic Visual Effect"] = {
146334,
146336,
146337,
},
["Pollen paralysant"] = {
146335,
},
["Pollen hypnotisant"] = {
146340,
},
["Mine rampante surchauffée"] = {
146342,
},
["Manœuvres défensives"] = {
146344,
},
["Attraper du grain"] = {
146349,
},
["Pollen hallucinogène"] = {
146350,
146353,
},
["Arme du Vide"] = {
146351,
},
["Porter du grain"] = {
146357,
147336,
147337,
147338,
147339,
},
["Shadowmoon Valley - Karabor Temple - Orc Looter - JP3"] = {
146363,
},
["Deathdealer Turret Visual"] = {
146371,
},
["Laser Targetting"] = {
146372,
},
["Dispensateur de mort"] = {
146373,
146374,
146375,
146376,
146377,
200846,
},
["Deathdealer Turret Control Periodic"] = {
146378,
},
["Summon Deactivated Deathdealer Turret"] = {
146381,
},
["Interrogatoire de démon"] = {
146382,
188048,
189730,
},
["5.4 - Cooking - Noodle Cart - Lin Chao-Wei - Spawn Spell"] = {
146383,
},
["Nutriment du Temps figé"] = {
146385,
146426,
146492,
146493,
},
["Emote State - Bow"] = {
146388,
},
["Tacticien"] = {
146395,
184783,
199854,
},
["Servir le client"] = {
146396,
147457,
},
["Legendary Finale"] = {
146397,
146816,
},
["Choisir un siège"] = {
146398,
},
["Siège libre"] = {
146399,
},
["Régler la partie"] = {
146403,
},
["Apparition de siège"] = {
146405,
},
["Invocation de broche-tripes"] = {
146407,
},
["Piétinement d’elekk"] = {
146410,
151110,
},
["Thunderfall: Summon Lokra Guardian"] = {
146412,
},
["Thunderfall: Lokra Guardian"] = {
146413,
},
["Kata"] = {
146415,
146416,
},
["Summon Activated Deathdealer Turret"] = {
146418,
},
["Fiole d’eau de lune"] = {
146419,
},
["Écritures d’Élune"] = {
146420,
},
["Faire de la soupe de nouilles"] = {
146421,
442972,
442973,
},
["Faire de la soupe de nouilles du nid du dragon"] = {
146422,
442974,
442975,
},
["Faire de la soupe de nouilles « Les Trésors de la Pandarie »"] = {
146423,
},
["Commencer à travailler"] = {
146425,
147574,
455055,
460809,
460922,
1224372,
},
["Essence d’Irion"] = {
146428,
},
["Battle Pet - Spectral"] = {
146429,
},
["Former une ligne"] = {
146434,
},
["Ominous Portents: Moon Water Stacks"] = {
146435,
},
["Ominous Portents: Scripture Activator"] = {
146439,
},
["Soupe de nouilles du nid du dragon"] = {
146441,
},
["Drill-hand Visual"] = {
146447,
173111,
},
["Attend à manger"] = {
146448,
147408,
},
["Livraison de soupe"] = {
146449,
},
["Coup de bide"] = {
146450,
146458,
256500,
256502,
},
["Ambre de résonance"] = {
146452,
146454,
146455,
146499,
146502,
},
["Charge foreuse"] = {
146456,
146459,
146460,
146461,
1313492,
1313498,
1313501,
1313581,
1313631,
1313634,
1313637,
1320759,
},
["Supprimer la file d’attente"] = {
146467,
},
["Ominous Portents: Master Aura"] = {
146468,
},
["Tempête foreuse"] = {
146469,
146470,
146476,
146479,
},
["En train de manger de la soupe aux nouilles"] = {
146472,
},
["En train de manger de la soupe aux nouilles du nid du dragon"] = {
146473,
},
["En train de manger de la soupe aux nouilles « Trésors de la Pandarie »"] = {
146474,
},
["Sombre ascendance"] = {
146480,
146543,
},
["Choc de fissure"] = {
146481,
},
["Ominous Portents: Scripture 1"] = {
146482,
},
["Ominous Portents: Scripture 2"] = {
146483,
},
["Ominous Portents: Scripture 3-4"] = {
146484,
},
["Ominous Portents: Summon the All-Seeing Eye"] = {
146485,
},
["Launch Quest Kill the Icewind Ogres (JP3)"] = {
146486,
},
["Porte du siège"] = {
146487,
},
["Spores fumantes"] = {
146494,
},
["Gardien de lutin"] = {
146495,
146496,
},
["Impatient"] = {
146497,
422415,
422417,
422430,
422432,
},
["Croissance d’ambre"] = {
146501,
},
["Annihiler"] = {
146503,
146504,
201427,
201428,
207620,
207625,
207630,
207631,
209140,
214672,
227518,
235597,
241763,
243035,
},
["Attend dans la file"] = {
146506,
147401,
},
["Retour des ténèbres"] = {
146510,
244676,
},
["Déflagration d’ambre"] = {
146511,
312095,
312257,
},
["Marquez-moi"] = {
146514,
},
["Calcul du score"] = {
146515,
245363,
},
["Désélection de la clientèle"] = {
146519,
},
["Supprimer la nourriture"] = {
146521,
},
["Gangrevomi"] = {
146523,
198446,
198499,
198502,
},
["Karabor Preparation Client Scene"] = {
146524,
},
["Ominous Portents: Scripture 5"] = {
146525,
},
["Indigestion"] = {
146526,
200913,
200914,
200958,
260793,
315215,
335738,
},
["L’heure des nouilles"] = {
146528,
},
["Vivisection"] = {
146534,
},
["Frappe oblitérante"] = {
146537,
1252802,
1252806,
},
["Thrall Chain 01"] = {
146544,
},
["Thrall Chain 02"] = {
146545,
},
["Moon Phase: Dark"] = {
146546,
},
["Moon Phase: Light"] = {
146547,
},
["Phase lunaire"] = {
146548,
146549,
},
["Thrall Chain 03"] = {
146551,
},
["Thrall Chain 04"] = {
146552,
},
["Thrall Chain 05"] = {
146553,
},
["Thrall Chain 06"] = {
146554,
},
["Tambours de rage"] = {
146555,
146613,
},
["Transpercer"] = {
146556,
153563,
158560,
191524,
259983,
318813,
319465,
326718,
328285,
341151,
344984,
384134,
429531,
429746,
1221850,
1240912,
},
["Pensées gelées"] = {
146557,
},
["Cloak Transformation Spell 01"] = {
146560,
},
["Rocket Pack Visual"] = {
146561,
},
["Cloak Transformation Spell 02"] = {
146562,
},
["Cloak Transformation Spell 03"] = {
146563,
},
["Cloak Transformation Spell 04"] = {
146564,
},
["Cloak Transformation Spell 05"] = {
146565,
},
["Cloak Transformation Spell 06"] = {
146566,
},
["Lame de foliolin"] = {
146567,
},
["Reverse Cast 1 Damage"] = {
146568,
146569,
158906,
},
["Launch Quest - Frostfire Ridge - Kill Guttra Wolfchew (JP3)"] = {
146579,
},
["Kor'kron Cosmetic (Dead)"] = {
146587,
},
["Passe-partout"] = {
146589,
148153,
296601,
1223075,
1237238,
},
["Sphère du Vide"] = {
146591,
154081,
1308085,
},
["Glaive du Vide"] = {
146593,
},
["Ombres circulaires"] = {
146598,
},
["Lame du Vide"] = {
146601,
455195,
1241285,
1245412,
1245414,
},
["Tranche-Vide"] = {
146602,
146603,
165674,
165677,
458090,
1229037,
},
["Fuite de bière de blé"] = {
146604,
},
["Déflagration en arc de cercle"] = {
146607,
146609,
146612,
146637,
389082,
389097,
390597,
},
["Catching His Eye: Quest Abandon"] = {
146608,
},
["Dagues du Vide"] = {
146610,
},
["Shadowmoonwell: Quest Completion"] = {
146611,
},
["Sabre de guerre kaldorei vicieux"] = {
146615,
},
["Cheval de guerre squelette vicieux"] = {
146622,
},
["Essence of Wrathion (Aura)"] = {
146624,
},
["Pointe du Vide"] = {
146626,
146627,
147113,
373279,
383896,
396895,
420495,
1246215,
},
["Invocation d’une âme en peine du Vide"] = {
146630,
212870,
309544,
},
["Renforcement d’âme en peine du Vide"] = {
146632,
},
["Danse des ombres"] = {
146636,
338865,
338871,
},
["Médaillon de ténacité artisanal du gladiateur malveillant"] = {
146638,
},
["Shadowmoonwell: Moonwell State Visual"] = {
146647,
},
["Glyphe du squelette"] = {
146652,
148266,
},
["Cosmetic - Chains to Draenor Wolf (Above Base -> Below Chest Blood Front)"] = {
146658,
},
["Glyphe d’évaporation"] = {
146662,
148271,
},
["Totem du Vide"] = {
146667,
146668,
146669,
146670,
147000,
170651,
170653,
170654,
170655,
170656,
170659,
176274,
},
["Void Totem Passive"] = {
146671,
},
["Fouet du Vide"] = {
146676,
147110,
160698,
201680,
265231,
265264,
265268,
267963,
293954,
309698,
309702,
309713,
312690,
317290,
317291,
319241,
350159,
451435,
1252436,
1252437,
1252438,
1282665,
1287943,
1287944,
1287945,
1287946,
},
["Kron’mar: Karg Torturer Dies"] = {
146678,
},
["Jeter une mine à pointes"] = {
146681,
},
["Laser Gun Targetting"] = {
146683,
146684,
},
["Relancer le scénario"] = {
146685,
},
["Fly-by"] = {
146687,
146693,
146694,
146698,
146699,
146700,
146702,
},
["Attaque en vol à toute vitesse"] = {
146689,
},
["Etincelle instable"] = {
146696,
146803,
146820,
146824,
},
["Puits sans fond"] = {
146701,
146703,
146705,
146793,
},
["Rire déstabilisant"] = {
146707,
},
["Déferlante du Vide"] = {
146713,
146714,
153296,
153297,
282395,
282398,
282403,
282405,
282407,
282409,
282413,
282416,
282417,
282418,
282419,
285408,
285409,
285410,
285411,
285412,
285413,
285414,
285415,
285416,
285417,
285418,
292962,
292965,
293967,
293968,
293969,
418318,
418350,
1251754,
1258838,
1260207,
},
["Lancer de hache de Lokra"] = {
146723,
154411,
},
["Cosmetic - Arcane Force Shield (Yellow 5x)"] = {
146724,
},
["Kron’mar: Force-Cast Karg Torturer Dies"] = {
146730,
},
["Monument Visual"] = {
146731,
},
["Bannière de guerre"] = {
146735,
146736,
147176,
147328,
159964,
236320,
236321,
236435,
236437,
236438,
236439,
270477,
},
["Void Wolf Aura"] = {
146737,
},
["Canardé !"] = {
146743,
},
["Tirez-moi dessus !"] = {
146745,
376167,
},
["Monument Clean Up"] = {
146746,
},
["Thunderfall: Summon Karg Rescued Actor"] = {
146749,
},
["Thunderfall: Summon Karg Guardian"] = {
146766,
},
["Appel de l’écraseur"] = {
146769,
146775,
146778,
146780,
},
["Thunderfall: Karg Guardian"] = {
146777,
},
["Bouclier du Vide"] = {
146789,
146790,
157425,
177268,
202455,
286310,
302322,
314035,
316785,
443254,
457969,
1213562,
1215567,
1220595,
1252511,
1253593,
1253828,
1265994,
1293007,
},
["Invocation d’une Terreur des ombres"] = {
146796,
155850,
},
["Broyeur de crânes"] = {
146797,
146848,
398749,
462686,
},
["Thunderfall: Torash Objective Complete"] = {
146800,
},
["Permanent Feign Death -Wolf Carry- JP3"] = {
146811,
},
["Les bois maudits : tentacules esthétiques pour loup maudit"] = {
146813,
},
["Aura d’orgueil"] = {
146817,
146818,
},
["Etincelle de foudre"] = {
146821,
},
["Loup maudit : Au moment de la mort ou au retour du combat"] = {
146838,
},
["Ogre holding Wolf ( JP3)"] = {
146841,
},
["Enchaînement fracassant"] = {
146849,
},
["Kron’mar: Dead w/ Throwing Axe"] = {
146851,
},
["Kron’mar: See Karg Torturer Dead"] = {
146858,
},
["Entaille sanglante"] = {
146863,
147262,
147263,
147264,
147265,
184382,
465213,
},
["Traque dans l’ombre"] = {
146864,
150470,
171126,
259632,
},
["Assaut ténébreux"] = {
146868,
146872,
},
["Cosmetic - Shrink 99% - Until Cancelled - Always Allow - DND"] = {
146870,
},
["Thunderfall: Summon Nerok Guardian"] = {
146871,
},
["Thunderfall: Nerok Guardian"] = {
146873,
},
["Rage farouche"] = {
146874,
273623,
286357,
286358,
1249661,
},
["Coup de pied dans la farine"] = {
146886,
},
["Immature"] = {
146887,
},
["Invocation d’un kunchong immature"] = {
146890,
},
["Invocation d’un kunchong affamé"] = {
146891,
},
["Soul Shards of Summoning: Light Beam"] = {
146894,
},
["Explosion de farine"] = {
146895,
},
["Adam's Ribbon Bug"] = {
146900,
},
["Lames empoisonnées"] = {
146902,
212061,
212064,
389243,
473794,
473795,
},
["Télescope"] = {
146903,
146909,
146910,
146911,
146912,
146913,
147230,
147381,
262636,
},
["Void Wolf Death Aura"] = {
146907,
},
["Lenteur et immobilisation"] = {
146908,
},
["Cosmetic - Chains v2 (Base --> Special 1)"] = {
146914,
},
["Piège à âmes de Gul’dan"] = {
146915,
147002,
},
["See Celestials at Tree"] = {
146917,
},
["Pincée d’épices"] = {
146918,
146919,
147146,
147152,
},
["Apparition"] = {
146920,
158342,
167191,
167195,
181018,
181045,
181046,
181048,
182569,
189057,
193737,
207969,
208247,
209366,
209377,
209396,
210755,
210756,
211008,
213457,
216178,
216686,
216713,
236170,
236172,
236193,
236215,
240045,
241342,
245325,
245625,
246182,
246183,
246951,
246959,
246960,
247934,
250086,
255685,
259018,
259020,
259468,
259469,
259470,
259472,
261373,
261374,
263911,
264597,
265272,
265296,
265338,
265769,
266020,
266315,
266971,
267047,
267584,
267790,
268641,
268737,
271772,
271966,
278885,
279780,
279784,
284396,
288500,
289567,
291603,
292146,
303204,
319793,
319801,
320055,
320107,
320296,
320303,
320470,
320479,
320760,
320765,
320795,
323991,
324753,
324847,
325000,
325048,
325306,
325307,
326924,
326950,
326961,
327019,
327042,
327799,
327837,
327838,
327840,
327843,
327846,
327853,
327854,
327855,
327858,
327869,
327874,
327906,
327916,
328066,
328083,
328088,
328102,
328113,
328114,
328116,
328138,
328144,
328147,
328151,
328153,
328156,
328159,
328240,
328244,
328245,
328252,
328340,
328794,
329024,
329039,
329833,
329847,
330126,
330281,
330283,
330291,
330293,
330306,
330321,
330322,
330328,
330441,
330442,
330533,
330534,
330536,
330539,
330876,
331111,
331281,
331298,
331308,
331556,
331560,
331564,
331602,
331996,
332297,
332465,
333039,
333048,
333052,
333055,
333566,
333569,
333572,
333591,
333594,
333596,
334105,
334841,
336032,
336072,
336173,
336174,
336175,
337226,
338326,
339337,
339611,
340614,
342642,
349790,
350519,
350807,
351191,
351592,
352375,
352395,
352931,
355280,
355289,
355791,
357325,
358279,
358745,
358746,
359118,
359147,
362478,
362485,
363792,
367390,
376648,
376717,
388571,
406252,
406253,
406269,
420196,
430140,
432105,
432484,
434614,
434731,
434858,
434867,
435002,
447109,
450171,
458024,
471283,
473382,
1219465,
1225048,
1225049,
1225052,
1225053,
1231121,
1234346,
1237370,
1237821,
1237982,
1238820,
1238823,
1253944,
1257108,
1272745,
1282597,
1282926,
1283765,
1283768,
1292394,
1294259,
1302034,
1302070,
1302806,
1302866,
1303329,
1303508,
1303510,
1303514,
1303515,
1303516,
1303517,
1303518,
1303522,
1303525,
1304622,
1304686,
1304692,
1304730,
1304732,
1306003,
1307027,
1308124,
1308382,
1308612,
1310144,
1311166,
1311567,
1311652,
1311708,
1311784,
1311960,
1312231,
1312246,
1312352,
1312473,
1312480,
1312739,
1312744,
1312751,
1312847,
1315086,
1315735,
1316325,
1316603,
1316605,
1316607,
1316608,
1317672,
1317691,
1317698,
1317700,
1317706,
1317710,
1318223,
1318224,
1318828,
1318925,
1319338,
1319471,
1319494,
1319495,
1319496,
1319574,
1319599,
1319696,
1319698,
1319699,
1319795,
1319798,
1319799,
1319800,
1319801,
1319802,
1319808,
1320893,
1320985,
1320986,
1320987,
1321109,
1321110,
1321111,
1321533,
1321534,
1321536,
1321537,
1321538,
1321539,
1323712,
1323713,
1323714,
1323715,
1323716,
1323717,
1323718,
1323719,
1323720,
1323721,
1323722,
1323723,
1323724,
1323725,
1323905,
1323906,
1331350,
1331352,
},
["Lingot de trillium équilibré accéléré"] = {
146921,
},
["Peau magnifique durcie accélérée"] = {
146923,
},
["Étoffe des Astres accélérée"] = {
146925,
},
["Écho d’Y’Shaarj"] = {
146926,
},
["Pile de livres"] = {
146928,
},
["Élixir de sagesse durable"] = {
146929,
146939,
},
["Stand de nouilles « Les Trésors de la Pandarie »"] = {
146935,
},
["Ecume puante"] = {
146940,
},
["Frostfire Ridge - Grimfrost Garrison - Wounded Ogre - JP3"] = {
146942,
},
["Apparition de limon"] = {
146944,
146949,
147141,
147166,
302536,
},
["Révocation de la Lumière"] = {
146956,
},
["Glyphe de pilier de lumière"] = {
146959,
148064,
148274,
},
["Phase Three De-Transform"] = {
146966,
146967,
147608,
147893,
148806,
},
["Phase 3 De-Transform Missile"] = {
146972,
},
["Glyphe du maître d’armes"] = {
146974,
148292,
},
["Glyphe de l’élémentaire délié"] = {
146976,
148270,
},
["Echo of Y'Shaarj: Clean Up"] = {
146980,
},
["Les parangons klaxxi"] = {
146983,
},
["Entrée dans le royaume de Garrosh"] = {
146984,
146985,
},
["Phase Four Transform"] = {
146987,
},
["Instakill Ooze"] = {
146990,
},
["Flammes de Galakrond"] = {
146991,
146992,
147029,
147068,
148778,
},
["Enchaînement dentelé"] = {
146995,
236975,
445492,
},
["Frostfire Ridge - Grimfrost Garrison- JP3 Summon Dead Orc - JP3"] = {
146997,
},
["Cosmetic - Chains v2 (Base --> Breath)"] = {
146998,
},
["Gul'var Chain Victim: Fel Chain to Right Foot"] = {
147001,
},
["Cave-in: Summon Treasure"] = {
147005,
},
["Forging the Soul Trap: Forging Gul'dan's Soul Trap 02"] = {
147006,
},
["Cave-in: Summon Spelurk"] = {
147008,
},
["Manifestation de la rage"] = {
147011,
147013,
147035,
},
["Cave-in: Summon Canh Silentsky"] = {
147016,
},
["Trésor de Cahn"] = {
147020,
},
["Eaux tumultueuses"] = {
147023,
147185,
147213,
149164,
197228,
219914,
219915,
415158,
431623,
},
["Saccage de fusée"] = {
147026,
147027,
147030,
147031,
},
["Explosion feuillue"] = {
147037,
},
["Brasier de berserker"] = {
147038,
147588,
},
["Flammes vibrantes"] = {
147042,
147043,
370410,
437965,
},
["Invocation de tombe"] = {
147044,
},
["Sombre communion"] = {
147045,
153153,
153164,
200805,
200809,
211722,
211723,
213971,
326794,
326802,
326806,
326822,
326832,
356021,
1263416,
},
["Tir d’étoile de Fer instable"] = {
147047,
},
["Cratère d’étoile de Fer"] = {
147048,
},
["Tir d’étoile de Fer"] = {
147053,
},
["Cristal chantant"] = {
147055,
},
["Explosion orageuse"] = {
147056,
319930,
390287,
470466,
},
["Glyphe des hymnes inspirés"] = {
147065,
147072,
148278,
},
["Flots impétueux"] = {
147074,
},
["Ooze Killing Trigger"] = {
147077,
},
["General Trigger 2"] = {
147081,
258228,
259315,
262846,
275070,
298283,
316926,
},
["Explosion de colère"] = {
147082,
},
["Résidu de sha inférieur"] = {
147083,
},
["Arme massive"] = {
147085,
147086,
},
["Choc du Vide"] = {
147089,
165702,
1246862,
},
["Magma Totem Passive"] = {
147091,
},
["Trait d’argile vivante"] = {
147092,
149170,
},
["Start Siege Engineer Wing Intro"] = {
147094,
148571,
},
["Fracas de magma"] = {
147097,
147101,
151386,
151387,
},
["Centrifuge NYI"] = {
147098,
147099,
},
["Entaille de la terre"] = {
147103,
174769,
184027,
},
["Trait de pierre"] = {
147104,
149368,
149369,
151018,
151019,
164592,
166585,
169730,
186269,
209910,
213516,
219091,
300439,
308875,
316836,
360569,
369399,
411958,
412285,
416254,
416256,
416257,
416258,
429422,
},
["Ordre impérial"] = {
147106,
},
["Montée des ténèbres"] = {
147108,
},
["Complete Quest - Frostfire Ridge - Kill [Named Leader] (JP3)"] = {
147109,
},
["Casser la bouteille"] = {
147111,
},
["Explosion de bouclier de pierre"] = {
147112,
},
["Bris de bouteille"] = {
147114,
},
["Pilier de lave"] = {
147115,
147116,
},
["Castagne"] = {
147117,
401573,
},
["Furie sanguinaire primordiale"] = {
147118,
173526,
174561,
},
["Face"] = {
147119,
367466,
},
["Appel de bombardement"] = {
147120,
},
["Ping Bottle"] = {
147121,
},
["P’tit Bling-Bling"] = {
147124,
},
["Invocation de Sylène"] = {
147128,
},
["Dread Ship Cosmetic"] = {
147137,
},
["Launch Quest Free the Frostwolves (JP3)"] = {
147142,
},
["Etoile de Fer instable"] = {
147148,
147173,
147177,
147179,
},
["Cri d’Irion"] = {
147149,
},
["Shadowmoon Glider Blaster Test"] = {
147150,
147151,
},
["Résidu purifié inférieur"] = {
147155,
},
["Une faim de loup"] = {
147159,
},
["Guetteur de santé"] = {
147163,
},
["Pourquoi nous battons-nous ?"] = {
147165,
},
["Voir Irion en colère"] = {
147168,
},
["Vagues déferlantes"] = {
147169,
186540,
186543,
228853,
228869,
302622,
302623,
417365,
1253090,
},
["Chanson transperçante"] = {
147170,
},
["Jet d’eau joueur"] = {
147171,
},
["L’arbre des nouvelles saisons"] = {
147172,
},
["Tainted Wolf in Gul'var: Chains"] = {
147174,
},
["Teleport Player to Tree"] = {
147175,
},
["Swirl Zone N"] = {
147178,
},
["5.4 Cooking - Noodle Cart - Noodle Time - Stand Spawn"] = {
147180,
},
["Swirl Zone NE"] = {
147181,
},
["Swirl Zone NW"] = {
147182,
},
["Zone de tourbillons"] = {
147184,
},
["Faille de corruption"] = {
147186,
147199,
147205,
147210,
147211,
},
["Appel de canonnière"] = {
147187,
},
["Swirl Zone SE"] = {
147189,
},
["Swirl Zone SW"] = {
147191,
},
["Intro de l’heure des nouilles"] = {
147197,
},
["Cosmetic - Shadow Fissure (3x)"] = {
147212,
},
["Safe Passage: Summon Archmage Khadgar Outside Throm'var"] = {
147219,
},
["What Must Be Done: Play Burial Scene"] = {
147222,
},
["Livre des Ages"] = {
147226,
},
["Sagesse des âges"] = {
147227,
147228,
243877,
441167,
},
["Enable Unit Frame"] = {
147233,
177629,
177630,
177631,
},
["Déflagration malveillante"] = {
147235,
},
["Énergie malveillante"] = {
147236,
},
["Foudre des Nuages"] = {
147277,
},
["Heaume de la famille Foudre des Nuages"] = {
147278,
},
["Gardien d’esprit"] = {
147279,
1294330,
1306737,
},
["Sagesse perdue dans le temps"] = {
147280,
},
["Robustesse de Niuzao"] = {
147281,
264022,
264023,
440832,
440838,
},
["Sagesse de Yu’lon"] = {
147282,
},
["Espoir de Chi Ji"] = {
147283,
},
["Force de Xuen"] = {
147284,
195267,
},
["Sacrifice brûlant d’Ordos"] = {
147285,
},
["Lancer un défi"] = {
147286,
166508,
},
["Globule d’ambre volatil"] = {
147287,
147292,
},
["Crocs énormes"] = {
147288,
147291,
},
["Croc énorme"] = {
147289,
147290,
167429,
},
["Summon Fading Breath"] = {
147295,
147296,
},
["Ver de pierre du désert : aura de submersion"] = {
147298,
},
["Comsetic - Attack Unarmed w/Breath Blood Impact"] = {
147299,
},
["Pris d’une frénésie sanglante"] = {
147300,
149336,
},
["Garrosh Finale - Horde"] = {
147301,
147314,
147329,
149978,
},
["Garrosh Finale - Alliance"] = {
147302,
147331,
147332,
149979,
},
["test - hw"] = {
147303,
},
["Plume des vents"] = {
147306,
148521,
},
["Chanson guérisseuse"] = {
147309,
},
["Tir de lave"] = {
147311,
},
["Strip See Invis - TONG"] = {
147315,
},
["Explosion du brasier de gloire"] = {
147316,
149332,
},
["Dans une tour"] = {
147317,
},
["Ping Tong"] = {
147318,
},
["Peur écrasante"] = {
147319,
147320,
147324,
147325,
147326,
147327,
257930,
},
["Boîte de sélection"] = {
147330,
},
["Cosmetic - Green Cat Mark State"] = {
147334,
},
["Projection furieuse"] = {
147335,
},
["Désespoir ultime"] = {
147341,
147342,
},
["Fardeau de l’éternité"] = {
147343,
},
["Pluie de bière nauséabonde"] = {
147346,
147347,
147348,
},
["Eau corrompue"] = {
147351,
},
["Agilité du Temps figé"] = {
147355,
},
["Ping Tong 02"] = {
147356,
},
["Intelligence du Temps figé"] = {
147357,
},
["Transformation de glyphe d’élémentaire d’eau"] = {
147358,
},
["Force du Temps figé"] = {
147359,
},
["Rotation de plateau"] = {
147360,
},
["Endurance du Temps figé"] = {
147361,
},
["Reverse Mirror Image Aura"] = {
147366,
},
["Maître d’armes"] = {
147367,
148114,
193536,
193537,
},
["Poil de fer"] = {
147368,
},
["Cosmetic - Tiger Cloak"] = {
147375,
},
["Cosmetic - Crane Cloak"] = {
147376,
},
["Cosmetic - Dragon Cloak"] = {
147377,
},
["Cosmetic - Ox Cloak"] = {
147378,
},
["Effondrement de faille"] = {
147388,
210688,
210750,
252699,
306987,
},
["The Sleeper Has Awakened: Ground Rumble Controller"] = {
147397,
},
["Éclair d’eau"] = {
147398,
180448,
218437,
226840,
355225,
470179,
},
["The Sleeper Has Awakened: Ground Rumble Effect"] = {
147399,
},
["Bouchée"] = {
147400,
},
["Élixir des esprits vagabonds"] = {
147402,
147403,
147405,
147406,
147407,
147409,
147410,
147411,
147412,
},
["Gloire des Naaru"] = {
147414,
147428,
147432,
147443,
147491,
147504,
149805,
},
["Union avec la Nature"] = {
147420,
},
["Create Class Helm"] = {
147433,
147434,
147435,
},
["Eye Need That: Ogzor's Soul Ribbons"] = {
147436,
},
["Sang d’Y’Shaarj"] = {
147437,
147554,
},
["Source de bulles"] = {
147445,
},
["Trait de feu spirituel"] = {
147446,
},
["Frappe sinistre"] = {
147447,
261823,
},
["Frappe de flammes spirituelles"] = {
147448,
},
["Morceaux réunis"] = {
147453,
},
["The Crumble Bundle - Clean-Up"] = {
147455,
},
["Frappe de jadeflamme"] = {
147456,
},
["Stop the Flow: Summoning Circle Explosion"] = {
147460,
},
["Desecration of the Dead: Summon Fel Wolf Visual"] = {
147461,
},
["Stop the Flow: Summoning Circle Soul Ribbons Effect"] = {
147462,
},
["Aggro Radius Marker"] = {
147466,
},
["Shrouding Stones: Shrouding Stone Destroyed - Southern"] = {
147474,
},
["Rosée du matin éternel"] = {
147476,
147482,
},
["Enchaînement tueur de géant"] = {
147477,
},
["Gul'var Chain Victim: Fel Chain to Left Hand"] = {
147480,
},
["Healing Rain Visual"] = {
147490,
383343,
383345,
},
["Vide fantomatique"] = {
147495,
},
["Epreuve réussie"] = {
147499,
207918,
},
["Cosmetic - Burrow Earth Brown Missile V2 State"] = {
147505,
},
["Etendard de bataille loup-de-givre"] = {
147507,
148884,
},
["The Sleeper Has Awakened: Cho'gall Area Trigger 2 Dummy to Cho'gall"] = {
147508,
},
["Voltige"] = {
147518,
363966,
364069,
},
["Torrent de magma"] = {
147524,
147755,
147774,
},
["Ecorcher"] = {
147525,
147526,
147527,
166853,
166857,
166858,
},
["Grenade sous-marine"] = {
147529,
147594,
147599,
182706,
182707,
182708,
182709,
207002,
207003,
207040,
289036,
309021,
},
["Croc de goren"] = {
147530,
},
["Frappe de crocs"] = {
147533,
1301405,
},
["Invocation du redresseur de torts Erryl"] = {
147548,
},
["Lien de la terre"] = {
147549,
},
["Test Flak Cannon"] = {
147550,
},
["Vomi"] = {
147551,
148252,
},
["Courroux implacable"] = {
147562,
},
["Vénération du soleil"] = {
147565,
},
["Invocation du Sang d’Y’Shaarj"] = {
147566,
147567,
},
["Frappe d’abattage"] = {
147580,
},
["Ping Self 02"] = {
147593,
},
["Corbeau des tempêtes"] = {
147595,
223184,
223185,
},
["Shadowmoon Intro: Rope Visual"] = {
147596,
},
["Déverrouillage de cache d’armure"] = {
147597,
148099,
148103,
148104,
},
["Bourse de pièces du Temps figé"] = {
147598,
},
["Videur"] = {
147602,
243596,
244202,
1218468,
1219499,
1254486,
},
["Déverrouillage du trésor englouti"] = {
147604,
},
["Boulet de démolition"] = {
147606,
147607,
147609,
147662,
147906,
147952,
148143,
148144,
148145,
180867,
215569,
215570,
432457,
1213845,
1213848,
},
["Explosion du brasier de berserker"] = {
147611,
},
["Lance-harpon artisanal"] = {
147612,
},
["Courir, c’est nul !"] = {
147614,
147615,
},
["Mod Speed -80%"] = {
147616,
},
["Mod Damage Done 100%"] = {
147617,
},
["Puissance gelée"] = {
147620,
192055,
287459,
321992,
},
["Timer Visual - 30"] = {
147621,
},
["Timer Visual - 25"] = {
147622,
},
["Timer Visual - 20"] = {
147623,
},
["Timer Visual - 16"] = {
147624,
},
["Plaque de pression"] = {
147626,
147639,
193274,
197157,
},
["Gwarrr !"] = {
147628,
},
["Trophée du tueur de géants"] = {
147630,
147750,
147751,
147753,
},
["Casque de plongée maudit"] = {
147636,
},
["Ragebière ogre"] = {
147637,
147663,
},
["Tourbillon faucheur"] = {
147642,
},
["Casque de mousse maudit"] = {
147643,
},
["Faucheur"] = {
147644,
391260,
436749,
436757,
436759,
436762,
1245040,
1245041,
1245042,
1245043,
1250845,
1250846,
1250847,
1250848,
1295754,
},
["Balayage tranchant"] = {
147646,
158453,
244835,
251794,
340619,
373947,
},
["Emprise d’Y’Shaarj"] = {
147647,
147648,
},
["Bond défensif"] = {
147650,
218953,
},
["Balayage supérieur"] = {
147652,
147653,
174776,
},
["Peau toxique"] = {
147654,
},
["Toxine de grenouille gobeuse"] = {
147655,
147656,
},
["Cristal d’arkonite activé"] = {
147660,
},
["Gul'var Chain Victim: Fel Chain to Left Foot"] = {
147664,
},
["Cosmetic - Chains (Base to Right Foot)"] = {
147667,
},
["Vignette - Ancient Ancestor Master"] = {
147668,
},
["Vignette - Ancient Ancestor - Send Event"] = {
147670,
},
["Cosmetic - Chains (Base to Wrist)"] = {
147671,
},
["Gul'var Chain Victim: Fel Chain to Right Hand"] = {
147675,
},
["Étreinte de l’éternité"] = {
147676,
147677,
147678,
147686,
147687,
},
["All is Revealed: Play Scene"] = {
147679,
},
["Verrouillage du levier"] = {
147680,
},
["Serment de tutelle"] = {
147682,
},
["Bouclier défensif"] = {
147689,
201319,
},
["Déverrouillage du levier"] = {
147692,
},
["Cosmetic - Chains v2 Heavy Snow (Base --> Left Hand)"] = {
147693,
},
["Cosmetic - Chains v2 Heavy Snow (Base --> Right Hand)"] = {
147695,
},
["Area Trigger Teleport"] = {
147700,
248409,
248410,
254052,
},
["Enchaînement flamboyant"] = {
147702,
},
["Charge embrasée"] = {
147704,
157347,
157402,
175377,
},
["Pluie de grenouilles"] = {
147709,
147745,
},
["Cloak Reveal - Xuen"] = {
147710,
},
["Malédiction de venin"] = {
147711,
},
["Fureur de la flamme noire"] = {
147717,
},
["Legendary Music 1"] = {
147718,
},
["Legendary Music 2"] = {
147719,
},
["Legendary Music 3"] = {
147721,
},
["Chute de flammes"] = {
147723,
147724,
147725,
147726,
148537,
},
["Abdos"] = {
147727,
},
["Tête coupée d’écaille-cramoisie"] = {
147728,
},
["Test Beam 2"] = {
147729,
},
["Ball"] = {
147730,
},
["Arme de givre"] = {
147732,
295576,
295577,
},
["Explosion d’énergie malveillante"] = {
147733,
},
["All is Revealed: Client-Side Scene Complete 01"] = {
147734,
},
["Pierre du souvenir"] = {
147737,
147738,
147742,
147743,
166944,
166950,
166958,
166960,
},
["Pouvoir d’Y’Shaarj lié"] = {
147754,
},
["Cosmetic - Legendary Cloak Effect"] = {
147761,
},
["Cloak Reveal - Nuizhao"] = {
147764,
},
["Cloak Reveal - Chiji"] = {
147766,
},
["Cloak Reveal - Yulon"] = {
147768,
},
["Brumes de rénovation"] = {
147769,
},
["Cloak Reveal"] = {
147771,
},
["Break the Circle: Task Launcher"] = {
147773,
},
["Glyphe des sha"] = {
147776,
148276,
},
["Rapides du Temps figé"] = {
147782,
147802,
147806,
147809,
147920,
147936,
147937,
147938,
147939,
147940,
147941,
147942,
147944,
147945,
},
["Glyphe d’esprits du raptor"] = {
147783,
148281,
},
["Glyphe d’ancêtres rémanents"] = {
147784,
148282,
},
["Voir les larbins d’Irion dans la taverne"] = {
147793,
},
["Voir le butin d’Irion dans la taverne"] = {
147795,
},
["Dummy Trap Spell"] = {
147796,
},
["Forme de glace"] = {
147801,
198144,
},
["Nuage trouble"] = {
147805,
147807,
},
["Faille dans le temps"] = {
147812,
147840,
},
["Verrouillage du temps"] = {
147813,
147841,
203957,
232636,
375500,
375604,
375616,
417866,
419163,
424609,
},
["Mitraillage"] = {
147823,
147824,
147825,
147830,
238127,
260287,
360391,
375613,
1266151,
1266165,
},
["Floraison de tempête"] = {
147827,
147828,
147829,
},
["Attaquer Thrall"] = {
147831,
},
["Asphyxie aquatique"] = {
147834,
},
["Burn Frostwolf Bodies (Self)"] = {
147835,
},
["The Master of Disguise: Hat 1"] = {
147860,
},
["Karabor Scene - Draenei Attack Tank 01"] = {
147862,
},
["Bombe d’adrénaline"] = {
147868,
147871,
147876,
147877,
},
["The Master of Disguise: Hat 2"] = {
147869,
},
["The Master of Disguise: Hat 3"] = {
147870,
149364,
},
["The Master of Disguise: Hat 4"] = {
147872,
},
["The Master of Disguise: Hat 5"] = {
147873,
},
["Chauffé à blanc"] = {
147885,
},
["End Area Aura"] = {
147890,
},
["Attaquer Garrosh"] = {
147892,
},
["Trait rubis"] = {
147896,
},
["La bombe la plus compliquée du monde"] = {
147897,
147916,
},
["Glyphe des apparences passagères"] = {
147898,
},
["Défense contre Thrall"] = {
147899,
},
["Raptor Transform"] = {
147908,
},
["Ancestor Visual"] = {
147943,
},
["Visuel de boulet de démolition"] = {
147946,
},
["Squelette"] = {
147963,
306811,
306813,
},
["J’ai la bombe"] = {
147966,
},
["Élémentaire délié"] = {
147970,
},
["Évaporation"] = {
147971,
},
["Pilier de lumière"] = {
147974,
},
["Frénésie vampirique"] = {
147977,
147978,
147980,
147981,
},
["Despawn Spirit Cat"] = {
147982,
},
["Rune d’ascendance"] = {
147983,
},
["Curieuse montre en bronze"] = {
147985,
147988,
},
["Tirer le levier"] = {
147986,
195273,
353090,
},
["Éclairs en chaîne"] = {
147987,
1258400,
1258504,
},
["Emeute"] = {
147989,
},
["Tir de fusil"] = {
147990,
148309,
153974,
156270,
159085,
170121,
174412,
360804,
365425,
416162,
1228037,
1233855,
},
["Tir déflagrant"] = {
147991,
279507,
280473,
280476,
},
["Salle en colère"] = {
147992,
},
["Salle moins en colère"] = {
147993,
},
["Tuer les geôliers"] = {
147994,
},
["Interruption de canalisation"] = {
147995,
},
["Invocation de golem cœur-de-braise"] = {
148001,
},
["Explosion pyrotechnique supérieure"] = {
148002,
203286,
255998,
295231,
450421,
},
["Coup flamboyant"] = {
148003,
},
["Invocation de four éternel"] = {
148004,
},
["Feu de four"] = {
148005,
},
["Enchaînement du dragon"] = {
148025,
},
["Invocation du bateau de l’effroi Vazuvius"] = {
148026,
},
["Charge d’Albatross"] = {
148027,
},
["Albatross Ride Trigger"] = {
148028,
},
["Hurlement aigu"] = {
148029,
236594,
260409,
265534,
},
["Renversé"] = {
148030,
172631,
227567,
282514,
296829,
297911,
378118,
},
["Barrière de foi"] = {
148039,
388536,
395180,
},
["Sacred Shield Overridde (Holy)"] = {
148040,
},
["Plaisanteries"] = {
148041,
148042,
188368,
},
["Petit lutin feuille-d’orne"] = {
148046,
},
["Gruon azur"] = {
148047,
},
["Bombinette Boîte-Noire"] = {
148049,
},
["Gouttelette rubis"] = {
148050,
},
["Jonquille boute-en-train"] = {
148051,
},
["Jeune aspic mortel"] = {
148052,
},
["Tient un rat"] = {
148057,
},
["Gouttelette d’Y’Shaarj"] = {
148058,
},
["Sha-ton gluant"] = {
148059,
},
["Danseur brumejade"] = {
148060,
},
["Kovok"] = {
148061,
},
["Flamme inquiétante"] = {
148062,
148551,
},
["Elémenbière puant"] = {
148063,
},
["Phalène cieux-follets"] = {
148065,
},
["Crabe pincépine"] = {
148066,
},
["Jeune grenouille gobeuse"] = {
148067,
},
["Phalène cendraile"] = {
148068,
},
["Phalène cerclefeu"] = {
148069,
},
["Malnutrition"] = {
148072,
},
["Hymnes inspirés"] = {
148074,
},
["Tombe maudite"] = {
148078,
},
["Esprits du raptor"] = {
148079,
},
["Ancêtres rémanents"] = {
148080,
},
["Vaporisation de soins"] = {
148085,
},
["Fantôme de pirate squelettique"] = {
148086,
},
["Laisse de louveteau"] = {
148089,
},
["Summon Genest Visual"] = {
148093,
},
["Cosmetic - Flies (Base, Forward/Up 0.5 yds)"] = {
148094,
},
["Familier élémentaire"] = {
148098,
148101,
},
["Ogre portant des bûches"] = {
148102,
},
["Invocation d’un familier élémentaire"] = {
148118,
},
["Force de la tour"] = {
148119,
148120,
148207,
},
["Cosmetic - Chains (Base to Right Hand)"] = {
148123,
},
["Cosmetic - Chains (Base to Left Hand)"] = {
148124,
},
["Finding Your Center: Quest Abandon"] = {
148125,
},
["The Golden Dream: Summon Outro Bunny"] = {
148126,
},
["Victime d’une hache"] = {
148127,
148436,
149676,
149677,
},
["A Timeless Question Kill Credit"] = {
148129,
},
["Balayage écrasant"] = {
148133,
158141,
158146,
175438,
222452,
357920,
},
["Skybox"] = {
148137,
199644,
310302,
},
["Pas de l’ombre envenimé"] = {
148141,
},
["Ashwing Moth Visual (DNT)"] = {
148142,
},
["Player Farm - Reverse Cast Summon Squatting Virmen"] = {
148151,
},
["Extrusion de lave"] = {
148160,
148161,
207296,
207298,
},
["Essence de la grue rémanente"] = {
148162,
},
["Marcio's Test Live Update [DNL]"] = {
148163,
},
["Yeux de crâne"] = {
148167,
},
["Trait de scorie"] = {
148169,
207315,
},
["Pirate fantôme"] = {
148170,
},
["Cosmetic - HoldRifle and Shoot"] = {
148179,
},
["Trial End Kill Credit"] = {
148180,
},
["Phase Three De-Transform 4"] = {
148185,
},
["Stormsea Landing - Pet Caller"] = {
148189,
},
["Cancel Taxi"] = {
148194,
},
["Karabor Scene - Elekk Stampede 01"] = {
148195,
},
["Conflagration de lave"] = {
148205,
152832,
407636,
},
["« Gentilhomme »"] = {
148206,
},
["Ordon Cosmetic Aura"] = {
148209,
},
["Orc portant une caisse"] = {
148210,
},
["Karabor Scene - Draenei Attack Tank 02"] = {
148216,
},
["Karabor Scene - Draenei Attack Tank 03"] = {
148217,
},
["Karabor Scene - Elekk Stampede 02"] = {
148218,
},
["Karabor Scene - Elekk Stampede 03"] = {
148219,
},
["Karabor Scene - Simple Plume Explosion 01"] = {
148220,
},
["Karabor Scene - Simple Plume Explosion 02"] = {
148221,
},
["Karabor Scene - Simple Plume Explosion 03"] = {
148222,
},
["Karabor Scene - Simple Plume Explosion 04"] = {
148223,
},
["Karabor Scene - Simple Plume Explosion 05"] = {
148224,
},
["Karabor Scene - Simple Plume Explosion 06"] = {
148226,
},
["Karabor Scene - Simple Plume Explosion 07"] = {
148227,
},
["Karabor Scene - Simple Plume Explosion 08"] = {
148228,
},
["Karabor Scene - Simple Plume Explosion 09"] = {
148229,
},
["Karabor Scene - Simple Plume Explosion 10"] = {
148230,
},
["Flèches désacralisées"] = {
148231,
148239,
},
["Lancer une caisse"] = {
148236,
148237,
148358,
152169,
163691,
163697,
171193,
171569,
171570,
175435,
183459,
183460,
183464,
211959,
240088,
286786,
},
["Consommer la gastro-nomie ogre"] = {
148238,
},
["« Petite princesse »"] = {
148244,
},
["« Pirate effrayant »"] = {
148245,
},
["Gros nœud rose"] = {
148246,
},
["Nausée"] = {
148247,
1216076,
1223590,
1223594,
},
["Équipe efficace"] = {
148248,
148249,
},
["Pleure ! Pleure ! Pleure !"] = {
148251,
},
["Frostfire Ridge - Grimfrost Hill - Ogre Wolf Spawn (JP3)"] = {
148297,
},
["Event - AO - Big Jump Aura"] = {
148306,
},
["Rouste"] = {
148313,
148315,
149834,
149835,
151788,
151789,
151791,
253712,
316068,
338004,
342248,
},
["Ordos Bonus Loot"] = {
148314,
151559,
},
["Ordos Bonus"] = {
148316,
},
["Celestials Bonus"] = {
148317,
},
["Celestials Push Loot"] = {
148318,
},
["Lokra's Chains Base"] = {
148319,
},
["Celestials Bonus Loot"] = {
148320,
},
["Big Jump UNUSED"] = {
148335,
},
["Mégalimace vs. Gigantosaure"] = {
148348,
148353,
148355,
},
["Punir l’esclave"] = {
148349,
},
["Feu de drake"] = {
148351,
148352,
148560,
},
["Sanglant"] = {
148354,
150103,
167741,
167746,
},
["Souillesang"] = {
148356,
},
["Orc portant un rocher"] = {
148357,
},
["Cosmetic - Druid Morph w/ Cast"] = {
148360,
},
["Masque de la colère"] = {
148361,
},
["Cosmetic Missile"] = {
148364,
160886,
},
["Masque de la peur"] = {
148366,
270455,
270456,
},
["Masque de la haine"] = {
148367,
},
["Masque de la violence"] = {
148368,
},
["Défenseur céleste"] = {
148369,
149228,
149229,
},
["Technique du déchirevent"] = {
148370,
148371,
},
["Foldingue"] = {
148373,
},
["Battle Pet - Bonkers"] = {
148374,
},
["Hémorragie brutale"] = {
148375,
},
["Encensoir d’éternelle agonie"] = {
148385,
148398,
},
["Cendre noire"] = {
148386,
},
["Serment du gardien de feu"] = {
148387,
},
["Cendre blanche"] = {
148388,
},
["Throw Wolf Dummy Spell (Jp3)"] = {
148389,
},
["Massacre prémédité"] = {
148391,
148397,
148423,
148426,
},
["Rejeton de Galakras"] = {
148392,
},
["Loup de guerre kor’kron"] = {
148396,
},
["The Master of Disguise: Chest 1"] = {
148401,
},
["The Master of Disguise: Chest 2"] = {
148402,
},
["The Master of Disguise: Chest 3"] = {
148403,
},
["Sac de camp"] = {
148404,
},
["The Master of Disguise: Chest 4"] = {
148405,
},
["The Master of Disguise: Chest 5"] = {
148406,
},
["The Master of Disguise: Legs 1"] = {
148407,
},
["The Master of Disguise: Legs 2"] = {
148408,
},
["The Master of Disguise: Legs 3"] = {
148409,
},
["The Master of Disguise: Legs 4"] = {
148410,
},
["The Master of Disguise: Legs 5"] = {
148411,
},
["Summon Master of Disguise Vehicle: Head"] = {
148412,
},
["Frostfire Ridge - Grimfrost - Summon wolf"] = {
148413,
},
["Assister"] = {
148414,
},
["Quitter le groupe"] = {
148416,
},
["Mastodonte kor’kron"] = {
148417,
},
["Chapeau suivant"] = {
148419,
},
["Cosmetic - Chain Breaking"] = {
148420,
152335,
},
["Plastron suivant"] = {
148421,
},
["Pantalon suivant"] = {
148422,
},
["Lancement de défense de Karabor"] = {
148425,
160532,
},
["Porc-épique vengeur"] = {
148427,
},
["Mushan cendrepeau"] = {
148428,
},
["Serment du guetteur de feu"] = {
148429,
},
["Portal Effect: Garrosh Raid Exit"] = {
148431,
},
["Start Siege Engineer Wing Intro Teleport"] = {
148432,
},
["Cosmetic - Seamus Goldenkicks Portal Cast"] = {
148433,
},
["The Master of Disguise: Exit Vehicle"] = {
148434,
},
["Partie terminée"] = {
148441,
177634,
230907,
231959,
231960,
231961,
231962,
},
["Invocation de hurleurs du Vide"] = {
148442,
154001,
},
["Arme d’argile vivante"] = {
148443,
148444,
},
["Porter un rocher"] = {
148445,
149867,
344657,
},
["Vents temporels"] = {
148446,
148447,
},
["Maîtrise d’alchimie"] = {
148448,
148451,
148456,
},
["The Master of Disguise: Credit"] = {
148454,
},
["Iron Juggernaut Death"] = {
148459,
},
["Étreinte d’obsidienne"] = {
148461,
},
["Âme enragée"] = {
148463,
},
["Invocation d’un élémentaire de scories"] = {
148464,
},
["Slag Elemental Spawn"] = {
148465,
},
["Serpent-nuage d’onyx fulminant"] = {
148476,
},
["Generic - Scale NPC by 133%"] = {
148486,
},
["Saurfang RP Event"] = {
148492,
},
["Saurfang RP Axe"] = {
148498,
},
["Armure brisée"] = {
148510,
168460,
},
["Poing de la fournaise"] = {
148517,
148518,
},
["Brume de jade"] = {
148523,
240761,
},
["Herbe faiblement luisante"] = {
148525,
},
["Soie gluante"] = {
148526,
1226913,
1226915,
1227035,
1227036,
1231692,
},
["Couvelin de Gu’chi"] = {
148527,
},
["Conque de carapateur"] = {
148528,
},
["Complainte du marin au temps figé"] = {
148529,
},
["Porc-épique harmonieux"] = {
148530,
},
["Land Trigger"] = {
148531,
148532,
},
["Parole de feu d’Ordos"] = {
148533,
},
["Carillon de la mort d’Ordos"] = {
148534,
148535,
148536,
},
["Dagues de la flamme noire"] = {
148538,
},
["Pluie torrentielle"] = {
148539,
148543,
158839,
161112,
272538,
374145,
374146,
374147,
385909,
409386,
429196,
434285,
434288,
434289,
1229074,
1250268,
},
["Tempête de neige"] = {
148540,
148544,
162309,
198483,
211712,
373198,
381522,
381706,
385914,
},
["Coucher de soleil"] = {
148541,
148546,
232549,
},
["Tempête de cendres"] = {
148542,
148545,
198928,
198929,
422142,
1254024,
1254054,
1254865,
},
["Pierre à pluie"] = {
148547,
},
["Pierre de blizzard"] = {
148548,
},
["Pierre de cendres"] = {
148549,
},
["Pierre du couchant"] = {
148550,
},
["Esprit jadefeu"] = {
148552,
},
["Four éternel"] = {
148553,
},
["Spores étranges"] = {
148554,
172652,
},
["Golden Moss Effect 3"] = {
148555,
},
["Golden Moss Effect 2"] = {
148556,
},
["Golden Moss Effect"] = {
148557,
},
["Mousse dorée"] = {
148558,
},
["Golden Moss Effect 4"] = {
148559,
},
["Grog spectral"] = {
148563,
148564,
148565,
},
["Remove Saurfang RP Axe"] = {
148566,
},
["Petit assistant infect"] = {
148567,
},
["Explosion destructrice"] = {
148572,
148575,
148576,
332683,
332963,
332989,
359856,
359868,
359869,
364138,
404496,
},
["Pulsation cardiaque"] = {
148574,
148591,
},
["Utilisation de la commande de Cogn’Baff volant"] = {
148577,
},
["_JKL Blink Trail Missile Test"] = {
148580,
},
["Attaque à la roquette"] = {
148581,
283905,
298427,
298754,
298763,
302234,
302235,
456725,
},
["Tempête de jade"] = {
148582,
148583,
},
["Mousse puante"] = {
148584,
148585,
148586,
},
["Mutation manquée"] = {
148587,
148589,
},
["Rotten Little Helper Unsummon"] = {
148588,
},
["Kovok Swarm [REPLACE]"] = {
148592,
},
["Going Undercover: Force Reaction"] = {
148593,
150454,
},
["Ouvrir la caisse du déchiqueteur"] = {
148595,
},
["Barnacle Crew Despawn Aura"] = {
148596,
},
["Invocation de l’équipage du Bigorneau"] = {
148597,
},
["Essaim de Kovok"] = {
148598,
},
["Barnacle Crew Despawn"] = {
148599,
},
["Déguisement d’Orque ombrelune"] = {
148600,
150455,
},
["Déguisement d’orc ombrelune"] = {
148601,
150456,
},
["Invocation de loup du Vide"] = {
148602,
159125,
159138,
178707,
},
["Aura de marteau"] = {
148603,
},
["We Ride For Vengeance"] = {
148604,
},
["C’marteau"] = {
148606,
148802,
},
["Déchiqueteur de monte"] = {
148607,
149284,
},
["L’ot’ marteau"] = {
148609,
148800,
},
["Un ot’ marteau"] = {
148613,
148757,
148758,
148759,
290485,
290486,
290488,
290489,
},
["Apporte le rapport de Thurg."] = {
148614,
},
["Start Corrupted Vale Intro"] = {
148615,
},
["Melee Controller"] = {
148617,
},
["Serpent-nuage du gladiateur tyrannique"] = {
148618,
},
["Serpent-nuage du gladiateur dramatique"] = {
148619,
},
["Serpent-nuage du gladiateur orgueilleux"] = {
148620,
},
["Corrupted Vale Cutscene Phase"] = {
148621,
},
["Corrupted Vale Return to Normal Phase"] = {
148622,
},
["Noyau de cautérisation"] = {
148623,
418153,
418155,
},
["Utiliser le noyau"] = {
148624,
},
["Mushan cendrepeau furieux"] = {
148626,
},
["Panneau d’avertissement"] = {
148627,
148628,
148629,
148630,
148631,
148632,
148633,
148634,
148635,
148636,
148637,
148638,
148639,
148640,
148641,
148642,
148643,
148644,
148645,
148646,
148647,
176430,
176431,
176432,
176433,
176434,
176435,
176436,
176437,
},
["Karabor Scene - Karabor Prep"] = {
148657,
},
["\"Let the Hunt Begin\" - Pre-quest Flavor Spawns"] = {
148658,
},
["Messager ombrelune"] = {
148659,
},
["Attraper des marteaux"] = {
148661,
},
["Hammer Hold Aura"] = {
148662,
148666,
148667,
148668,
148669,
148670,
148671,
148672,
148673,
},
["Summon Leifling Guardian (Jp3)"] = {
148665,
},
["Hammer Hold Right"] = {
148674,
148675,
},
["Lancer de marteaux"] = {
148679,
148680,
148682,
148689,
148690,
148691,
148711,
148712,
148713,
},
["Lanterne céleste"] = {
148684,
},
["We Ride For Vengeance: Begin Intro - Timer"] = {
148686,
},
["We Ride For Vengeance: Begin Intro - Event"] = {
148687,
},
["Invocation de Kuruna"] = {
148692,
148716,
},
["Flamering Moth Visual (DNT)"] = {
148693,
},
["Skywisp Moth Visual (DNT)"] = {
148694,
},
["Iron Horde Event: Summon Vorka"] = {
148695,
},
["Iron Horde Event: Summon Iron Horde 1"] = {
148696,
},
["Iron Horde Event: Summon Iron Horde 2"] = {
148697,
},
["Iron Horde Event: Summon Iron Horde 3"] = {
148698,
},
["Iron Horde Event: Summon Iron Horde 4"] = {
148699,
},
["Iron Horde Event: Forcecast Summon Vorka"] = {
148706,
},
["Kill Blackrock Iron Horde Forces: Task Launcher"] = {
148709,
},
["Destroy Iron Horde Banners: Task Launcher"] = {
148710,
},
["Puits de feu"] = {
148718,
},
["Taper dans l’œil : Chaîne de garde de Cordana Gangrechant"] = {
148719,
},
["Invocation d’un maître brasseur spectral"] = {
148732,
},
["Invocation d’un marche-vent spectral"] = {
148733,
},
["Invocation d’un tisse-brume spectral"] = {
148734,
},
["All is Revealed: Client-Side Scene Complete 02"] = {
148735,
},
["Invocation d’un gangrechien"] = {
148736,
148855,
168023,
170129,
180213,
224503,
224504,
360610,
},
["Have a Heart: Chain to Fernus - Left Hand"] = {
148737,
},
["Have a Heart: Chain to Fernus - Right Hand"] = {
148738,
},
["Création de lavallière"] = {
148740,
},
["L’union fait la force"] = {
148741,
148750,
148795,
271546,
271547,
271548,
271550,
280625,
280865,
324872,
351146,
352498,
352527,
358879,
369606,
369608,
369609,
424626,
424627,
424628,
472357,
},
["Création de bibelot"] = {
148746,
},
["Ominous Portents: Play Scene"] = {
148754,
},
["Nuage de phéromones"] = {
148760,
148762,
},
["Complete \"Taking Back What's Ours\" Clean Up"] = {
148766,
},
["Abandon  \"Taking Back What's Ours\" Clean Up"] = {
148769,
},
["Aider Kuruna"] = {
148771,
},
["Planeur doré"] = {
148773,
},
["Relay Close Pipe Handler"] = {
148779,
},
["Ping Kuruna - Journal 1"] = {
148782,
},
["Ping Kuruna - Journal 2"] = {
148783,
},
["Ping Kuruna - Journal 3"] = {
148784,
},
["Thresher Turret Base"] = {
148788,
},
["Area RAF"] = {
148790,
},
["Cuisine à la chaîne"] = {
148791,
},
["Kill Credit: Enter Foreling Forest Kill Credit"] = {
148792,
},
["Placement à la chaîne"] = {
148793,
},
["Livraison à la chaîne"] = {
148794,
},
["Dummy to Foreman/Kill Credit for \"A Light In the Dark\""] = {
148796,
},
["Cor de guerre"] = {
148797,
157965,
170909,
178385,
},
["Lave explosive"] = {
148798,
151579,
305143,
},
["Chaînes impies"] = {
148799,
326618,
},
["Orc Aggro Trigger"] = {
148801,
},
["Frappe déchaînée"] = {
148805,
1251830,
1251893,
1251950,
},
["33% des points de vie"] = {
148808,
},
["Tally (Chain Bonus)"] = {
148809,
},
["Timer Visual - 40"] = {
148811,
},
["Timer Visual - 12"] = {
148812,
},
["Timer Visual - 37.5"] = {
148813,
},
["Timer Visual - 50"] = {
148814,
},
["Lien d’ombre"] = {
148816,
172181,
197396,
197400,
424931,
424946,
424947,
429906,
432847,
1246300,
},
["Chaînes d’ombre"] = {
148820,
148821,
158714,
158721,
175292,
},
["Bug d’affichage d’objet"] = {
148822,
},
["Pénalité (nourriture avariée)"] = {
148830,
},
["Big Leap (Front)"] = {
148832,
},
["Shadowmoon Valley - Foreling Forest - Evil Phlox Switch dummy - Jp3"] = {
148833,
},
["Summon Evil  Leifling Guardian (Jp3)"] = {
148834,
},
["Pénalité"] = {
148835,
},
["New Spears"] = {
148836,
},
["Pierre de lune"] = {
148843,
},
["Bière de fête de Chen"] = {
148846,
},
["Shadowmoon - Foreling Forest - Summon Captured Critter (Jp3)"] = {
148850,
},
["Les gangrecristaux : visuel de barrière magique"] = {
148851,
},
["Ner'zhul Event 1"] = {
148853,
},
["Skull Banner TEST"] = {
148854,
},
["Stormlash Totem TEST"] = {
148856,
},
["Apparition ténébreuse"] = {
148859,
341263,
405746,
413231,
},
["Force Cast - Journal 1 Response"] = {
148863,
},
["Force Cast - Journal 2 Response"] = {
148864,
},
["Cosmetic - Chains (Base to Spell Right Hand)"] = {
148865,
},
["Force Cast - Journal 3 Response"] = {
148866,
},
["Cosmetic - Chains (Base to Spell Left Hand)"] = {
148867,
},
["Thresher Turret Destroyed"] = {
148881,
},
["Panier de pommes"] = {
148885,
148886,
302192,
},
["Tempête âcre"] = {
148888,
148889,
148890,
148891,
},
["En utilisation"] = {
148892,
},
["Etincelles"] = {
148893,
219574,
223131,
},
["Telescope Scene"] = {
148894,
},
["Visions extravagantes"] = {
148897,
},
["Lance-rocher"] = {
148900,
148902,
148929,
149061,
},
["Vicieux"] = {
148903,
},
["Chevauchée de lance-rocher"] = {
148905,
},
["Pouvoir toxique"] = {
148906,
1292200,
1298955,
},
["Marque de salut"] = {
148908,
},
["Item - Heals Proc Intellect"] = {
148909,
},
["Pouvoir apaisant"] = {
148911,
},
["Les gangrecristaux : gangrecristal du sud"] = {
148913,
},
["Delayed Pipe Rejection Jump"] = {
148920,
},
["Contrôle de tourelle batteuse"] = {
148921,
},
["Launch Task: Free Karabor Citizens"] = {
148924,
},
["The Fel Crystals: Central Fel Crystal"] = {
148925,
},
["3 charges"] = {
148927,
151674,
},
["Boulderbolt Visual"] = {
148928,
},
["Shanna Death Visual"] = {
148930,
},
["Flag Finale Tracking Quest"] = {
148931,
},
["Mitraille du batteur"] = {
148941,
},
["Rayon de gel"] = {
148942,
377798,
},
["Shadowmoon Valley - Foreling Forest - Use Standing JP3"] = {
148946,
},
["5.4 Tradeskills - Cooking - Noodle Cart - Vendor Chef Apparel"] = {
148947,
},
["Clone Me! - No Weapons"] = {
148948,
149716,
},
["Protection gangrenée"] = {
148951,
183514,
208775,
210762,
229336,
250555,
},
["Remove Leifling Guardian (Jp3)"] = {
148953,
},
["Boire de la bière pandarène"] = {
148961,
305428,
},
["Explosion de porte"] = {
148964,
},
["Tractor to Dest"] = {
148973,
},
["Lien infect"] = {
148974,
149189,
},
["Immunité contre les obstacles"] = {
148975,
},
["Courage"] = {
148980,
148982,
148983,
345743,
},
["Matrice défensive énergisée"] = {
148990,
},
["Foi"] = {
148991,
148992,
148994,
},
["Summon Distraction Dummy NE"] = {
148993,
},
["Boire de la bière amère"] = {
148995,
},
["Boire de la bière Brune d’Orage"] = {
148996,
},
["Boire de la bière d’Unga"] = {
148997,
},
["Bière du singe espiègle"] = {
148999,
},
["Boire de la bière du singe espiègle"] = {
149000,
305441,
},
["Entangling Roots Trap"] = {
149001,
},
["Espoir"] = {
149002,
149003,
149004,
183604,
183608,
1259994,
},
["Sauf-conduit : invocation de Cordana Gangrechant dans les dunes de Givrevent"] = {
149005,
},
["Boire de la bière détonante"] = {
149006,
},
["Libérer la bestiole"] = {
149007,
},
["Boire de la bière de Pierre-Verte"] = {
149009,
},
["Launch Quest Captured Critters (JP3)"] = {
149010,
},
["Courage consumé"] = {
149011,
},
["Boire de la bière d’ambre"] = {
149012,
},
["Danger Detector Jump"] = {
149013,
},
["Medium Leap (Front)"] = {
149015,
},
["Fuite du danger"] = {
149018,
149496,
},
["Summon Critter Buddy"] = {
149019,
},
["E.I.P. de dragon"] = {
149023,
},
["Boire de la bière flamboyante"] = {
149024,
},
["Corruption éthérienne"] = {
149027,
149031,
},
["[UNUSED]Stopping Kil’jaeden: AoD (1) Cover"] = {
149029,
},
["Danger Detector Jump (in water)"] = {
149030,
},
["Espoir consumé"] = {
149032,
},
["Foi consumée"] = {
149033,
},
["Invocation du cœur de Fernus"] = {
149036,
149073,
},
["Thé aux perles"] = {
149037,
},
["[UNUSED]Stopping Kil’jaeden: Throw Moonwater Barrel"] = {
149046,
},
["Launch Quest Collect Moonstones (JP3)"] = {
149048,
},
["General - Camera Shake: Large Explosion - Only Seen By Caster"] = {
149052,
},
["Marker 1"] = {
149057,
},
["Retour de flamme de lance-rocher"] = {
149058,
},
["Quest Launch: Kill Orcs"] = {
149063,
},
["Course annulée"] = {
149066,
},
["Shockwave Destruction Visual"] = {
149069,
},
["Effort des Pandashan"] = {
149070,
},
["Marker 2"] = {
149072,
},
["Siegecrafter Blackfuse Holiday Decoration"] = {
149077,
},
["Launch Quest: To The Last"] = {
149078,
},
["To Catch a Shadow: Gul'dan's Repulsor Field"] = {
149085,
},
["Sawblade Holiday Visual"] = {
149086,
},
["Création d’un cristal sha"] = {
149087,
},
["Choc d’ogre"] = {
149090,
},
["Crawler Mine Holiday Visual"] = {
149091,
},
["Croquenot ogre"] = {
149095,
},
["Examen des corps"] = {
149096,
183626,
},
["Parler à Ligra"] = {
149103,
},
["Flag Tom Bone Apart Tracking"] = {
149109,
},
["Shadowmoon Valley - Foreling Forest - Friend talks about Squirrel- (JP3)"] = {
149111,
},
["Invocation de catapulte dragon"] = {
149115,
149129,
149247,
149248,
149259,
149260,
149263,
149264,
149269,
149270,
},
["Vision prophétique"] = {
149119,
160941,
},
["To Catch a Shadow: Gul'dan's Repulsor Foot Drag"] = {
149120,
},
["Flag Intro Tracking - Tom Bone Apart"] = {
149122,
},
["Déflagration à retardement"] = {
149123,
149206,
149224,
149257,
149258,
149261,
149265,
149266,
149267,
149271,
149272,
149273,
149380,
149381,
149382,
149431,
149432,
149923,
149924,
149936,
150463,
},
["To Catch a Shadow: Quest Complete - Play Scene"] = {
149124,
},
["To Catch a Shadow: Razuun Growth Effect"] = {
149126,
},
["Stopping Kil'jaeden: Bone Missile"] = {
149128,
},
["Cosmetic - Demonic Circle"] = {
149133,
},
["Gardienne Yrel"] = {
149134,
163757,
177725,
},
["To Catch a Shadow: Razuun Growth Controller"] = {
149135,
},
["Shadow Rise Chain Victim: Fel Chain to Neck"] = {
149136,
},
["Remove Kuruna Area Aura"] = {
149137,
},
["Force Cast - Remove Kuruna Area Aura"] = {
149138,
},
["Hit Marker ( In Multiplayer, Charge it)"] = {
149139,
},
["End Trial"] = {
149141,
},
["Cosmetic - Demonic Circle (scale x2)"] = {
149145,
},
["Rayon astral"] = {
149149,
},
["Powerup Bunny onSpawn - Dash"] = {
149151,
},
["Leave Nothing Behind!"] = {
149152,
},
["Remove Powerup Bunny"] = {
149153,
},
["Spawn Crawler Mine"] = {
149154,
},
["Shadowmoon Join the Iron Horde: Play Scene"] = {
149155,
},
["Marker 3"] = {
149158,
},
["Marker 4"] = {
149159,
},
["Arène des Astres vénérables"] = {
149162,
},
["Evil  Leifling Guardian Adds (Jp3)"] = {
149165,
},
["Auto Launch - \"A Little Action On the Side\""] = {
149166,
},
["Ping Kuruna - \"A Little Action On the Side\" - Quest Accept"] = {
149167,
},
["Ping Kuruna - \"A Little Action On the Side\" - Objective 1"] = {
149168,
},
["Ping Kuruna - \"A Little Action On the Side\" - Objective 2"] = {
149169,
},
["Explosions et brûlures"] = {
149171,
},
["Ramassage du crâne"] = {
149173,
},
["Summon Spell"] = {
149177,
},
["Commotion"] = {
149179,
1214893,
1310321,
},
["Grosse botte en métal"] = {
149181,
},
["Ignored By Smart Heals"] = {
149182,
},
["Brise-crâne"] = {
149183,
369790,
369791,
369792,
1280158,
},
["Choc à la tête"] = {
149184,
},
["Contusion"] = {
149185,
325182,
},
["Frappe broyeuse d’os"] = {
149186,
197974,
},
["Powerup Bunny onSpawn - Jump"] = {
149193,
},
["Catapault Feign Death"] = {
149200,
},
["Trigger to Explosion Bunnies"] = {
149205,
},
["Start Multiplayer Quest"] = {
149208,
},
["[UNUSED]Talk with Cordana"] = {
149211,
},
["Coup de bouclier dramatique"] = {
149212,
171539,
},
["Kill Credit - Destroy Cannon"] = {
149214,
},
["Garrosh Raid - Paragons - Amber Bomb - Spawn"] = {
149215,
},
["Force Cast - Trigger to Explosion Bunnies"] = {
149216,
},
["Explosion - Cannon"] = {
149217,
},
["Appels à l’aide"] = {
149218,
},
["Bourse de sagesse durable"] = {
149222,
},
["Bourse surdimensionnée de sagesse durable"] = {
149223,
},
["Cosmetic - Wearable Warsong Banner"] = {
149226,
},
["Cosmetic - Wearable Blackrock Banner"] = {
149227,
},
["Hors du champ de vision"] = {
149234,
},
["Sombre ruée"] = {
149236,
149237,
149238,
149239,
149240,
160476,
160481,
160498,
},
["Invocation du loup de Ga’nar"] = {
149244,
},
["Métamorphose en écureuil"] = {
149246,
},
["GJC Dummy Effect 1"] = {
149251,
},
["Vignes boguelines"] = {
149253,
},
["Track Humanoids"] = {
149256,
},
["Exploseur de fortin"] = {
149268,
},
["Sacrifié à Ordos"] = {
149274,
149275,
149624,
},
["Acide écarlate"] = {
149280,
},
["Pet Roar (Zao)"] = {
149281,
149282,
},
["Invocation de Korga"] = {
149286,
150153,
151716,
155269,
},
["Agent enflammé"] = {
149287,
},
["Attrape une hache"] = {
149288,
},
["Invocation de lieutenant loup-de-givre"] = {
149289,
150587,
},
["Déflagration rapide"] = {
149292,
},
["Powerup - Area Trigger - Generic - OnSpawn"] = {
149293,
},
["Powerup - Generic Effect"] = {
149294,
},
["Fracasse-char"] = {
149295,
},
["Monter le déchiqueteur détourné"] = {
149299,
},
["Détruire le char araignée"] = {
149300,
},
["Celestials Push Loot Nth time"] = {
149304,
},
["Apparition céleste"] = {
149307,
},
["Frappe de gel"] = {
149318,
},
["Vents célestes"] = {
149322,
},
["Kairoz Quest Complete Spell"] = {
149323,
},
["Dummy Aggro"] = {
149329,
161026,
},
["Trigger Nearby Barrels"] = {
149331,
},
["Châle cœur-de-flammes"] = {
149333,
},
["Cœur-de-flammes"] = {
149335,
149339,
},
["Mandale"] = {
149341,
},
["Launch Task: Test Blackrock Creatures"] = {
149342,
},
["Kill Credit: Ogre King"] = {
149343,
},
["Launch Task: Under the Shadowmoon"] = {
149344,
},
["Trident du Ruisseauracle"] = {
149345,
},
["Appel du ruisseau"] = {
149346,
},
["Griffe de neige"] = {
149349,
},
["Griffes de tigre des congères"] = {
149350,
},
["Mêlée"] = {
149356,
154121,
171438,
248229,
248230,
260421,
262046,
281388,
281389,
296348,
296477,
301622,
312600,
313008,
313009,
313011,
319903,
320580,
320591,
350163,
356309,
358214,
361294,
363720,
364678,
369543,
418991,
418992,
418993,
427989,
471485,
1226507,
1226508,
1226509,
1253873,
1253875,
1253877,
1258511,
1258512,
1259109,
1260755,
1261315,
1265509,
1278944,
1278950,
1282477,
1282478,
1282663,
1282664,
1311556,
1311572,
1317558,
},
["Invocation de Ginni"] = {
149357,
},
["Camouflage de Sire-Tonnerre"] = {
149358,
},
["Ping Ginni: Correct"] = {
149359,
},
["Cri de vengeance"] = {
149360,
149362,
},
["Vision des Naaru"] = {
149361,
},
["Vision of Time Scene 1"] = {
149370,
},
["Vision of Time Scene 2"] = {
149371,
},
["Vision of Time Scene 3"] = {
149372,
},
["Vision of Time Scene 4"] = {
149373,
},
["Vision of Time Scene 5"] = {
149374,
},
["Vision of Time Scene 6"] = {
149375,
},
["Shadowmoon Valley - Foreling Forest - Chief Attack (Jp3)"] = {
149376,
},
["Kron’mar: Despawn Karg Rescued Actor"] = {
149377,
},
["Brûlez !!"] = {
149378,
},
["Pluie enflammée"] = {
149386,
149387,
149389,
149396,
153617,
},
["Siege Engineer Cosmetic Death Explosion [DO NOT TRANSLATE]"] = {
149388,
},
["Trial Step Visual (Blue)"] = {
149390,
},
["Siege Engineer On Fire [DO NOT TRANSLATE]"] = {
149391,
},
["Aide"] = {
149392,
260693,
337326,
342888,
351499,
410174,
410175,
430626,
449764,
1232135,
},
["Siege Engineer Burnt [DO NOT TRANSLATE]"] = {
149393,
},
["Fleur floreline"] = {
149399,
149400,
149405,
151035,
},
["Pollen boguelin"] = {
149404,
},
["Malédiction de la mer"] = {
149406,
149408,
149409,
},
["Téléportation vers le Caveau d’Y’Shaarj"] = {
149407,
},
["Powerup Visual - Dash"] = {
149414,
},
["Powerup Visual - Jump"] = {
149415,
},
["Trial Step Visual (Red)"] = {
149423,
},
["Gronn captif"] = {
149424,
149497,
},
["Trial Step Visual (Green)"] = {
149429,
},
["Trial Step Visual (Purple)"] = {
149430,
},
["Trial Step Visual (Blue) - Summon Bunny"] = {
149433,
},
["Trial Step Visual (Green) - Summon Bunny"] = {
149437,
},
["Brûler la propagande"] = {
149439,
},
["Libérer les gronns"] = {
149446,
},
["Trial Step Visual (Red) - Summon Bunny"] = {
149447,
},
["Trial Step Visual (Purple) - Summon Bunny"] = {
149448,
},
["Trial Step Visual (Camp)"] = {
149450,
},
["Trial Step Visual (Camp) - Summon Bunny"] = {
149452,
},
["Nuage de givre"] = {
149453,
149454,
},
["Cieux noirs"] = {
149455,
149456,
150274,
150280,
151691,
153578,
160741,
160742,
160781,
160782,
160783,
160786,
160790,
160927,
160928,
161165,
},
["Invocation d’Airain"] = {
149461,
},
["Launch Task: Propaganda Tactics"] = {
149462,
},
["Invocation de Thrall"] = {
149464,
154565,
154566,
154646,
154647,
154655,
154656,
154667,
154668,
154674,
161664,
168774,
338587,
338588,
350610,
356862,
},
["Manger - Créature"] = {
149471,
},
["Archer"] = {
149474,
149572,
218643,
218644,
218645,
272677,
},
["Purge of Grommar Scene - Orc Cluster Explosions"] = {
149478,
},
["Summon Distraction Dummy NW"] = {
149480,
},
["Launch Speak to Thrall"] = {
149484,
},
["Kill Credit: Speak to Thrall"] = {
149486,
},
["Jump Forward (Flying)"] = {
149487,
},
["Apply Chat Bubble"] = {
149488,
},
["Taunt Nearby"] = {
149493,
},
["Coup de boutoir"] = {
149499,
149500,
},
["Send Event: Boss Battle Intro"] = {
149504,
},
["Marquage"] = {
149505,
149506,
149507,
149508,
149509,
336132,
400275,
},
["Send Event: Thrall Speak"] = {
149510,
},
["Poudre d’explosion rochenoire"] = {
149511,
},
["Marqué"] = {
149512,
156225,
189502,
197996,
227490,
227491,
227498,
227499,
227500,
229579,
229580,
229581,
229582,
229583,
245410,
251136,
252602,
276244,
299813,
},
["Out of Sight: Summon Vehicle"] = {
149514,
},
["Cancel Telescope"] = {
149515,
},
["Saboter le canon"] = {
149517,
263783,
},
["Summon Distraction Dummy N"] = {
149522,
},
["AE - General Trigger 101"] = {
149527,
},
["Launch Purge of Grommar (3 Player)"] = {
149529,
},
["Kill Credit:Thunderlord Supplies"] = {
149530,
},
["Faction Override -> Foreling"] = {
149534,
},
["Une main secourable"] = {
149539,
},
["La grotte des gronns"] = {
149540,
},
["Launch General Problems Quests"] = {
149542,
},
["Heal"] = {
149548,
235092,
},
["Powerup Visual - Heal"] = {
149549,
},
["Launch Task: Kill Ogres"] = {
149550,
},
["Powerup Visual - Bubble"] = {
149551,
},
["Shield"] = {
149552,
},
["Powerup Visual - Shield"] = {
149554,
},
["Big Leap (Front, Large)"] = {
149559,
},
["Start Trial"] = {
149562,
},
["Téléportation aux docks"] = {
149563,
},
["Cancel Powerup Visual"] = {
149566,
},
["Hall of the Hunter - Initialize Aura"] = {
149568,
},
["En route pour le fief"] = {
149573,
150624,
},
["Dummy - Ping Ga’nar"] = {
149574,
},
["Chrono bleu"] = {
149576,
},
["Start Trial, Marker 1 (blue)"] = {
149578,
},
["Chrono rouge"] = {
149579,
},
["Chrono vert"] = {
149580,
},
["Chrono violet"] = {
149581,
},
["Chrono de fin"] = {
149585,
},
["Total Time"] = {
149587,
},
["Find Total Ticks"] = {
149588,
},
["Start Trial, Marker 3 (red)"] = {
149589,
},
["Kill Credit: Enter Foreling Cave Kill Credit"] = {
149598,
},
["Frappe broyeuse"] = {
149599,
169736,
169737,
186777,
186779,
186780,
372730,
382592,
382593,
382723,
384400,
1305213,
},
["Shadowmoon Valley - Foreling Forest - Free Drainei event - (Jp3)"] = {
149604,
},
["Trigger Toss Frostwolf"] = {
149607,
149608,
},
["Attraper le Loup-de-Givre"] = {
149609,
149613,
},
["Lancer de loup de givre"] = {
149610,
},
["Force Cast Jump Charge"] = {
149611,
149612,
},
["Shadowmoon Stalker - Defensive Leap"] = {
149614,
},
["Event - ao - Nagle area draw test - cube"] = {
149619,
},
["Event - ao - Nagle area draw test - sphere - CRASH"] = {
149622,
},
["Invocation de Ligra"] = {
149623,
150152,
},
["Iron March Bombing Run Scene"] = {
149625,
},
["Mod Threat 40"] = {
149626,
150237,
},
["Mod Threat 60"] = {
149627,
},
["Fureur de la meute"] = {
149628,
222495,
260069,
},
["Start Trial, Marker 1 (blue), Long"] = {
149630,
},
["Grondement terrifiant"] = {
149631,
},
["Kill Credit: Korga"] = {
149632,
},
["Trial Check Pass or Fail"] = {
149635,
},
["Time Limit: 15"] = {
149637,
},
["Trial Passed"] = {
149638,
},
["Fail All Trials"] = {
149639,
},
["Time Limit: 12"] = {
149641,
},
["Gros-Bras"] = {
149643,
149651,
},
["Libérer Aklana"] = {
149644,
},
["Choc de rocher roulant"] = {
149645,
},
["Dodg’em Area Trigger"] = {
149646,
},
["Invocation de Gros-Bras"] = {
149647,
149652,
},
["Sound Bell"] = {
149648,
},
["Fracas de rocher roulant"] = {
149649,
150876,
},
["Time Limit: 9"] = {
149650,
},
["Jump Forward - Land"] = {
149653,
},
["Charge d’elekk"] = {
149656,
149657,
151108,
151109,
152365,
152366,
1249130,
},
["Trial Check Fail"] = {
149658,
},
["Cadavres de gorens"] = {
149659,
},
["Trial Failed"] = {
149660,
},
["Cogner"] = {
149663,
149673,
213846,
455301,
},
["Powerup - Area Trigger - Start Arch"] = {
149665,
},
["Marker - Start Race"] = {
149666,
},
["2 charges"] = {
149667,
151677,
},
["1 charge"] = {
149675,
151678,
},
["Urgence des Naaru"] = {
149678,
},
["Naaru's Urgency UNUSED"] = {
149679,
},
["Puissance des Naaru"] = {
149680,
149681,
149683,
149686,
149687,
149688,
149689,
149691,
149692,
149693,
149694,
153591,
},
["See Start Arch Arrow"] = {
149685,
},
["Course d’elekk"] = {
149690,
},
["Libérer l’orc captif"] = {
149697,
},
["Cosmetic - Chains (Breath to Chest)"] = {
149698,
},
["Bienveillance de K’ara"] = {
149699,
},
["Bienveillance des Naaru"] = {
149703,
149705,
149707,
149736,
},
["Jump Forward - Pre-Land"] = {
149704,
},
["Big Leap (Front, Large) test"] = {
149710,
},
["Big Leap (Front) test"] = {
149711,
},
["Frostwolf Movement Ping"] = {
149712,
149715,
},
["Kill Credit: Goren Wave 2"] = {
149718,
},
["Frappe de Rochenoire"] = {
149719,
149721,
},
["Powerup - Area Trigger - Marker"] = {
149720,
},
["Hit Marker Area Effect"] = {
149724,
},
["Onde de choc de Rochenoire"] = {
149726,
149728,
149730,
149731,
},
["Communing with the Spirits - Complete"] = {
149733,
},
["Manger assis"] = {
149734,
216322,
262289,
},
["Kill Credit: Meet at Stairs"] = {
149735,
},
["Summon Phlox 001"] = {
149737,
},
["Charges Remaining: Abandon Quest"] = {
149739,
},
["Invocation de Crin-Fantôme"] = {
149740,
150162,
151535,
},
["Chevaucher Crin-Fantôme"] = {
149741,
150176,
},
["Charges Remaining: Client-Side Fire Controller at Train A"] = {
149742,
},
["Placer la sacoche explosive"] = {
149743,
151591,
},
["Coup de Rochenoire"] = {
149744,
149745,
149749,
149752,
},
["Powerup - Area Trigger - Camp"] = {
149746,
},
["Summon Phlox 002"] = {
149747,
},
["Charges Remaining: Summon Scene - Train A Fires"] = {
149748,
},
["Summon Phlox 003"] = {
149751,
},
["Aura Very Tall - Yellow - State"] = {
149754,
151532,
245672,
},
["Summon Shelly Hamby 001"] = {
149756,
},
["Lueur givrée"] = {
149757,
},
["Charges Remaining: Summon Satchel Charge B"] = {
149758,
},
["Charges Remaining: Client Scene Train B"] = {
149759,
},
["Charges Remaining: Summon Scene - Train B Fires"] = {
149761,
},
["Force Cast General Trigger 1"] = {
149765,
},
["General Trigger 2 (Target Self and Summons)"] = {
149771,
172701,
177406,
},
["Force Cast Demon Creator General Trigger 2"] = {
149772,
},
["Void Bar"] = {
149780,
},
["Fill Void"] = {
149782,
149808,
},
["Time Limit: 8"] = {
149783,
},
["Time Limit: 7"] = {
149784,
},
["Filling the Void: Kill Credit"] = {
149785,
},
["Avatar de Feu"] = {
149786,
},
["Chiot porte-tonnelet d’Alterac"] = {
149787,
},
["Charges Remaining: Client-Side Fire Controller at Train B"] = {
149788,
},
["Charges Remaining: Summon Scene - Train C Fires"] = {
149789,
},
["Charges Remaining: Client Scene Train C"] = {
149790,
},
["Fusée de D’kaan"] = {
149791,
},
["Kaamurlott"] = {
149792,
},
["Champignon étrange"] = {
149793,
150094,
150119,
150654,
150656,
150657,
233565,
459684,
},
["Our Gun's Bigger: North Tower Flared"] = {
149794,
},
["Our Gun's Bigger: South Tower Flared"] = {
149795,
},
["Metalworker's Strike: Quest Accept Spacer to Maraad 01"] = {
149796,
},
["Hache de Garloc"] = {
149797,
},
["Invocation de Kara"] = {
149798,
},
["Téléportation à Karabor"] = {
149800,
},
["Hippogriffe émeraude"] = {
149801,
},
["Blackfathom Deeps - Entrance - Wounded (Cosmetic)"] = {
149802,
},
["Grondement de Rochenoire"] = {
149803,
150075,
150079,
150080,
},
["Invocation de Draka"] = {
149804,
149822,
154657,
154658,
172925,
325519,
326105,
350608,
357248,
},
["Gianstalker - Done"] = {
149806,
},
["Cancel Void Bar"] = {
149807,
},
["Gobelin au trésor"] = {
149810,
},
["Mort de Crocilave"] = {
149815,
},
["Mort par Crocilave"] = {
149816,
},
["Charges Remaining: Client Scene Train A"] = {
149817,
},
["Réanimation"] = {
149819,
203168,
210130,
210141,
210158,
228104,
229086,
234199,
250084,
280574,
302508,
307183,
307214,
310682,
311518,
323753,
323892,
328977,
346631,
376369,
376869,
386076,
386258,
386269,
386317,
410266,
1250009,
1250193,
1257716,
1257728,
1257729,
},
["Canalisation de la terre"] = {
149820,
},
["Jog"] = {
149821,
},
["Invocation de Drek’Thar"] = {
149823,
154322,
154323,
154562,
154563,
154651,
154652,
165179,
172904,
},
["Send General Trigger 10"] = {
149824,
152878,
},
["Trilo-Glider"] = {
149825,
},
["Far From Invulnerable: Garloc's Axe 02"] = {
149826,
},
["Time Limit: 10"] = {
149829,
},
["Soins de Makar"] = {
149833,
},
["Crawler Mine Immunity"] = {
149836,
},
["Relents putrides"] = {
149839,
152136,
},
["Ambush Trigger"] = {
149840,
},
["Camouflé."] = {
149843,
338030,
},
["Maux de ventre"] = {
149851,
151547,
},
["Event - AO - Northshire Sprint Official"] = {
149853,
},
["Essoufflé"] = {
149854,
166227,
239775,
},
["Ailes aquatiques"] = {
149855,
},
["Morsure vorace"] = {
149856,
199185,
211877,
271782,
368514,
392841,
392855,
438471,
438945,
438949,
438950,
439200,
},
["Water Wings (Under Water)"] = {
149857,
},
["Explosifs rochenoires"] = {
149858,
},
["Choc traumatisant"] = {
149861,
149865,
149866,
149868,
149869,
149875,
151718,
},
["Big Leap (Front, Large) Water Wings"] = {
149863,
},
["Draka and Drek’Thar are near - Clean Up"] = {
149872,
},
["Water Wings Jump Buildup UNUSED"] = {
149876,
},
["Chaud"] = {
149880,
},
["Lame de Kroga"] = {
149882,
},
["Tempête infecte"] = {
149886,
149887,
149888,
152799,
231749,
231750,
231752,
231753,
},
["Event - AO - Elwynn Official"] = {
149889,
},
["Liens de lave"] = {
149891,
151566,
},
["Gueule de la mort"] = {
149893,
149894,
152456,
},
["Bloodsplat no bones"] = {
149899,
},
["Invocation de Tique"] = {
149900,
},
["Portail temporel traversé"] = {
149901,
},
["Jump Forward - Land - Stun"] = {
149902,
},
["Étreinte des Ombres"] = {
149903,
149914,
149925,
},
["Launch Quest Clip King Pinguicula"] = {
149904,
},
["Start Trial, Marker 1 (red), Long"] = {
149905,
},
["Charges Remaining: PC Satchel Charge Controller"] = {
149906,
},
["Far From Invulnerable: Kroga's Blade 02"] = {
149907,
},
["La prise du jour"] = {
149908,
149909,
149910,
149911,
232227,
302951,
302955,
302956,
},
["Send Event Spooky path sit down (Jp3)"] = {
149912,
},
["Filet de chair"] = {
149913,
},
["Chant fracassant"] = {
149916,
194534,
263785,
},
["Time Limit: 20"] = {
149917,
},
["Time Limit: 25"] = {
149918,
},
["Time Limit: 30"] = {
149919,
},
["Marteau de Rakish"] = {
149926,
},
["Yrel Has A Plan: Quest Accept Spacer to Maraad 01"] = {
149928,
},
["Invocation d’ogres"] = {
149929,
149931,
149932,
149953,
149954,
149958,
149986,
149987,
150009,
150462,
},
["Goc's Revenge: See Goc's Gifts Aura"] = {
149930,
},
["Peste frémissante"] = {
149933,
149934,
151923,
},
["Damage Absorber - Gives Speed Boost"] = {
149935,
},
["Dégâts absorbés – Gain de vitesse"] = {
149940,
},
["Frappe violente"] = {
149941,
},
["Cœur de pierre"] = {
149942,
199227,
199230,
199233,
225947,
},
["Frappe de l’exécuteur"] = {
149943,
152550,
152592,
},
["Souffle dément"] = {
149944,
},
["Ritual Summoning"] = {
149946,
},
["Empoisonner l’arme"] = {
149947,
},
["Poison de grotte"] = {
149949,
},
["Noirceur dévorante"] = {
149955,
},
["Briser la terre NE"] = {
149959,
},
["Marteau de la médiatrice"] = {
149962,
154218,
157796,
157797,
},
["Invocation d’un survivant draeneï"] = {
149966,
},
["Briser la terre N0"] = {
149968,
},
["Briser la terre SE"] = {
149969,
},
["Briser la terre SO"] = {
149970,
},
["Dummy 5.0 Talent B"] = {
149971,
},
["Dummy 5.0 Talent C"] = {
149972,
},
["Powerup - Area Trigger - Start Arch - DMF Multiplayer"] = {
149973,
},
["Marker - Start Race - DMF Multiplayer"] = {
149974,
},
["Provoquer les squelettes"] = {
149981,
1297413,
},
["Far From Invulnerable: Rakish's Hammer 02"] = {
149985,
},
["Renouveau de la vie"] = {
149988,
},
["Invocation d’une araignée"] = {
149990,
200739,
309984,
1315902,
},
["Compteur d’esclaves"] = {
149991,
},
["Start Trial, Marker 1 (blue), Multiplayer"] = {
149993,
},
["Kill Credit: Speak to Durotan"] = {
149995,
},
["Save Wolf Home: Draenor Chimaera Chains Left Hand to Left Head"] = {
149999,
},
["Goc's Revenge: Goc's Agreement"] = {
150000,
},
["Cancel Timer Ticks"] = {
150008,
},
["Vision de Thrall"] = {
150012,
150109,
},
["Mort du gobelin au trésor"] = {
150013,
153317,
},
["Invocation de serviteur flamboyant"] = {
150015,
150016,
150067,
},
["Pet Drain Targeting Dummy"] = {
150018,
},
["Powerup Visual - Super Jump"] = {
150021,
},
["Frappe de scories"] = {
150023,
},
["Invocation d’eaux revitalisantes"] = {
150024,
},
["Explosion aqueuse"] = {
150025,
150027,
164538,
164990,
177713,
181357,
231729,
231754,
240725,
},
["Tâter la toge"] = {
150026,
},
["Distordu dans le temps"] = {
150028,
456666,
459064,
459069,
459073,
},
["Libérer le loup captif"] = {
150029,
},
["Faire les poches"] = {
150031,
150731,
},
["Flammes flétrissantes"] = {
150032,
150524,
160374,
358243,
471927,
471930,
472006,
472009,
472197,
473278,
1233381,
},
["Secouer le pagne"] = {
150033,
},
["Cendres asphyxiantes"] = {
150034,
428946,
},
["Absorption guérisseuse"] = {
150035,
},
["Impact de lave"] = {
150038,
150045,
152170,
},
["Attaque de mêlée"] = {
150039,
150042,
},
["Caster Attack"] = {
150040,
150041,
},
["Free Our Brothers and Sisters: Cosmetic Chain to Wolf"] = {
150043,
},
["Invocation d’une illusion"] = {
150046,
150057,
150058,
411499,
},
["Colère volcanique"] = {
150048,
150049,
150055,
},
["Volcanic Tantrum NE"] = {
150050,
},
["Volcanic Tantrum NW"] = {
150051,
},
["Volcanic Tantrum SE"] = {
150052,
},
["Volcanic Tantrum SW"] = {
150053,
},
["Invocation de gardien terrestre"] = {
150061,
},
["Invocation de veille-flammes"] = {
150062,
},
["Bolas State"] = {
150064,
},
["Far From Invulnerable: Garloc's Axe Picked Up"] = {
150065,
},
["Far From Invulnerable: Kroga's Blade Picked Up"] = {
150066,
},
["Caught Cheating"] = {
150068,
},
["Got Away with it"] = {
150069,
},
["Fil de toile"] = {
150070,
150072,
150074,
214451,
1225339,
},
["Goc's Revenge: Summon Yrel at Quest Accept"] = {
150073,
},
["Lancer de terre"] = {
150076,
},
["Lancer de flamme"] = {
150078,
},
["Make Powerup Near Mineral Nodes"] = {
150081,
},
["Morsure pestiférée"] = {
150082,
},
["Faveur du vétéran"] = {
150083,
},
["Maîtriser la Fureur"] = {
150086,
},
["Beam Bunny, Mineral Node"] = {
150087,
},
["Make Powerup Near Mineral Nodes, High Jump"] = {
150088,
},
["Permanent Feign Death (Drowned Anim Kit + Stun) (No Movement)"] = {
150090,
},
["Permanent Feign Death (Sleep Anim Kit + Stun) (No Movement)"] = {
150092,
},
["Far From Invulnerable: Rakish's Hammer Picked Up"] = {
150093,
},
["Flag Tracking Quest - Barrier Destroyed"] = {
150095,
},
["Fusée"] = {
150097,
195410,
195412,
231293,
302595,
383440,
383441,
383443,
},
["Safe Fall"] = {
150098,
},
["Cosmetic - Stun (Permanent)  No swirl above head"] = {
150099,
},
["Powerup Visual - Rocket"] = {
150104,
},
["Launch Task: Kill Goren"] = {
150107,
},
["Goc's Revenge: Quest Abandon"] = {
150112,
},
["Goc's Revenge: Maintain Summon Yrel at Quest Accept"] = {
150113,
},
["Cosmetic Pustule Scale"] = {
150115,
},
["Cosmetic Pustule"] = {
150116,
},
["Pustule explosive"] = {
150118,
152229,
},
["Sanglier de bataille"] = {
150130,
},
["Summon Phlox 002A"] = {
150131,
},
["Emote Travail à la hache"] = {
150135,
},
["Toile de Toile-grouillante"] = {
150138,
150139,
},
["Vortex d’ombre"] = {
150146,
218419,
218426,
},
["Summoning of Arkeddon"] = {
150149,
150190,
},
["Cosmetic Web Creator"] = {
150154,
},
["Goc's Revenge: Goc Mounted"] = {
150155,
},
["Generic - Dummy to Self and Summons"] = {
150156,
},
["Lien de la forge"] = {
150157,
},
["Invocation de Gor’thogg"] = {
150158,
},
["Coup de bouclier en mêlée"] = {
150159,
},
["Invocation de Chevaucheur loup-de-givre"] = {
150163,
150164,
150165,
},
["Goren Emerge"] = {
150166,
},
["Ping Morkra 01"] = {
150167,
},
["Charges Remaining: Client-Side Fire Controller at Train C"] = {
150168,
},
["Invocation de Fureur-des-Neiges"] = {
150170,
153577,
},
["Chevaucher Fureur-des-Neiges"] = {
150173,
},
["Chevaucher les loups"] = {
150175,
},
["Drek’Thar, soignez-moi !"] = {
150179,
},
["La Fureur de Draka"] = {
150182,
},
["Éclats"] = {
150184,
150185,
1308853,
1312363,
1312853,
1312868,
1313394,
},
["Beam to Target, green lightning"] = {
150186,
},
["Dérangé"] = {
150187,
160522,
},
["Smokebelcher Depot: Area Trigger Flavor - D'kaan to Maraad Spacer"] = {
150188,
},
["Totem cristal-de-feu"] = {
150194,
150214,
150221,
153525,
153526,
},
["Frappe d’éruption"] = {
150200,
275174,
},
["Shadowmoon Valley 6.0 - Gloomshade Grove - Summon phlox 001 aura (JP3)"] = {
150201,
},
["Cleanse Curse"] = {
150203,
},
["Reset Storming the Citadel"] = {
150206,
},
["Hurlement de loup alpha"] = {
150207,
},
["Marteau"] = {
150208,
175798,
259728,
281796,
375560,
375562,
},
["Camera Shake - Huge"] = {
150209,
166769,
},
["Puissance interminable"] = {
150210,
151255,
},
["Menace aléatoire"] = {
150211,
150212,
},
["Karabor Scene - Chronalis Crash"] = {
150213,
},
["Éclats de chaleur"] = {
150215,
150217,
},
["Force surnaturelle"] = {
150220,
},
["Summon Borisari 001"] = {
150224,
},
["Cacher l’arme"] = {
150225,
},
["Enfant de la Fureur"] = {
150226,
150305,
},
["Peste bubonique"] = {
150229,
150230,
},
["Décharge de cristal-de-feu"] = {
150231,
150235,
150246,
150263,
153553,
153554,
153555,
153556,
},
["Smoking"] = {
150232,
181734,
},
["Cosmetic Shadowform"] = {
150248,
},
["Despawn Vomit"] = {
150249,
},
["Launch Quest Gloomshade Game Hunter"] = {
150251,
},
["Shadowcaster Cosmetics"] = {
150252,
},
["Vision de la catapulte"] = {
150253,
150254,
150255,
},
["Air Defense Crystal Scene"] = {
150257,
},
["Grappin sire-tonnerre"] = {
150258,
},
["Save Wolf Home: Thunderlord Banner - Male Orc"] = {
150260,
},
["Smokebelcher Depot: Area Trigger Flavor - Maraad to Hansel Spacer"] = {
150266,
},
["Submergé par la glace"] = {
150268,
},
["Placing Resonator Crystal"] = {
150269,
},
["Air Defense Crystal Scene (Broken)"] = {
150270,
},
["Kill Credit: Speak to Ga’nar"] = {
150271,
},
["Ping Morkra 02"] = {
150272,
},
["Soutien d’artillerie : Cieux noirs"] = {
150273,
160743,
160929,
},
["Wind Turbine"] = {
150275,
},
["Invocation d’un gardien d’eau"] = {
150277,
},
["Tir flamboyant"] = {
150278,
150279,
151630,
472750,
},
["Save Wolf Home: Thunderlord Banner - Female Orc"] = {
150282,
},
["Tractor Beam Pull"] = {
150285,
},
["Barrage naturel"] = {
150286,
},
["Tractor Beam Root"] = {
150287,
},
["Jet de lianes"] = {
150301,
150304,
150510,
150646,
150650,
150651,
167234,
},
["Tractor Beam Pull Delay"] = {
150303,
},
["Gronn Theft Autocannon: Summon Draka on Goc"] = {
150308,
},
["Goc's Revenge: Summon Yrel on Goc"] = {
150310,
},
["Goc's Revenge: Maintain Yrel Summons on Goc"] = {
150311,
},
["Goc's Revenge: Player Seat Spell"] = {
150312,
},
["Cachet de Karabor"] = {
150317,
},
["Create Sigil of Karabor"] = {
150318,
},
["Cosmetic - Anthricyst-Style Fire (with Sound)"] = {
150321,
},
["Totem éclat-solaire"] = {
150326,
150329,
153528,
153530,
},
["Célérité perturbante"] = {
150330,
150331,
150332,
},
["Find Total Speed"] = {
150336,
},
["Total Speed, Land Internal"] = {
150337,
},
["Back To Bladespire Fortress: Unlearned Taxi from Wor’gol"] = {
150340,
},
["Follow The Tracks: Ogre Corpses Investigated"] = {
150342,
},
["Invocation de Feulin"] = {
150346,
},
["Vitesse totale au sol"] = {
150347,
153705,
},
["Spawn Warlord"] = {
150348,
},
["Erryl Run Back A"] = {
150349,
},
["Erryl Run Back B"] = {
150350,
},
["Rayon éclat-solaire"] = {
150351,
150352,
150353,
150354,
150356,
150357,
153547,
153548,
153549,
153550,
153551,
},
["OnDamage Proc Detector"] = {
150355,
},
["Yoraal Run Back A"] = {
150358,
},
["Yoraal Run Back B"] = {
150360,
},
["Taalo Run Back"] = {
150363,
},
["Giral Run Back"] = {
150364,
},
["Trait de l’ombre"] = {
150368,
152814,
155587,
156829,
157053,
170177,
170828,
171771,
171805,
171807,
176756,
180392,
183345,
192954,
194192,
195584,
196206,
196657,
198833,
200605,
201837,
202439,
202859,
202997,
204682,
205188,
210014,
210537,
211185,
211375,
215885,
217465,
218183,
225447,
226344,
257231,
258956,
259013,
259016,
260264,
265037,
265070,
265269,
266514,
270923,
270998,
272281,
273627,
274755,
282670,
285228,
288546,
288798,
305913,
308459,
314998,
317791,
319294,
323720,
333298,
333999,
368897,
373852,
389433,
394238,
405050,
409174,
428086,
431659,
433411,
443111,
450536,
455934,
456745,
457118,
457134,
459850,
460070,
464872,
470591,
472724,
473657,
1218458,
1227629,
1232369,
1240168,
1248327,
1255889,
1255975,
1256015,
1256078,
1256524,
1257774,
1258431,
1260830,
1265491,
1266568,
1272984,
1278917,
1278932,
1279106,
1282059,
1288673,
1288957,
1293521,
1299711,
1299713,
1307173,
1318194,
},
["Si rapide !"] = {
150369,
},
["Griffes infectées"] = {
150372,
150373,
207272,
247361,
247362,
432550,
432551,
1241786,
1241792,
},
["Tir de puissance"] = {
150378,
150379,
150381,
150384,
264574,
273907,
},
["Ombre coalescente"] = {
150383,
150385,
150386,
150388,
},
["Foul Taint"] = {
150387,
},
["Impact de pierre"] = {
150389,
150390,
213110,
252131,
372067,
387312,
387739,
440400,
},
["Frappe de bile"] = {
150394,
215810,
},
["Ogre Barricade Death Event: Dust Explosion Effect"] = {
150395,
},
["Ogre Barricade Death Event: Dust Explosion Trigger"] = {
150396,
},
["Souillé"] = {
150397,
179711,
189030,
189031,
189032,
339207,
},
["Cosmetic Summon Splinterbone Skeleton"] = {
150398,
150412,
150413,
150802,
150803,
150804,
150805,
156375,
},
["Bassin de magma"] = {
150399,
306824,
403383,
403384,
427898,
427900,
449536,
1214039,
1214075,
},
["Bassin de la fournaise"] = {
150400,
150401,
},
["Blackrock Flamethrower Periodic"] = {
150402,
},
["Face au lance-flammes"] = {
150403,
},
["Résolution exaspérante"] = {
150404,
},
["Ralliement pour la liberté"] = {
150406,
},
["Shadowmoon Valley 6.0 - Iron Horde - Taxi - (JP3)"] = {
150409,
},
["Horion de givrefeu"] = {
150410,
},
["Cosmetic - Combat Attack Unarmed (ignore target requirements, impact)"] = {
150411,
},
["Save Wolf Home: Throw Torch"] = {
150416,
},
["Blackrock Flamethrower Visual"] = {
150417,
},
["Time Limit: 11"] = {
150420,
},
["Trait illusoire"] = {
150421,
160375,
},
["Spineling Knockback 15 (Self)"] = {
150422,
},
["Time Limit: 99"] = {
150423,
},
["Cosmetic - Combat Attack Slam (ignore target requirements, impact)"] = {
150427,
},
["Blink"] = {
150429,
240081,
},
["Powerup Visual - Blink"] = {
150430,
},
["Booster"] = {
150432,
},
["Réacteurs"] = {
150433,
315642,
},
["Cosmetic - Combat Attack Slam (ignore target requirements, blood spurt impact)"] = {
150434,
},
["Cosmetic - Large Fire"] = {
150437,
},
["Salve du Chaos"] = {
150439,
150440,
150441,
150443,
170636,
170637,
170639,
183596,
183597,
183599,
183602,
183609,
185808,
185809,
185810,
},
["Fixation du lance-flammes"] = {
150444,
},
["[DND] Shadowy Ghost Visual (Light)"] = {
150445,
},
["Auto-dégâts 100%"] = {
150446,
},
["Charge illusoire"] = {
150448,
150457,
150458,
},
["Invocation de Lokra"] = {
150449,
150450,
},
["Crachat cadavérique"] = {
150451,
150453,
},
["HMC Dummy Effect Current Target 1"] = {
150459,
},
["Frenzied Strikes Cooldown Trigger"] = {
150460,
150461,
},
["Libérer l’hélico"] = {
150467,
},
["Powerup Hover"] = {
150468,
},
["Coulée de lave"] = {
150476,
150478,
395200,
395214,
395216,
395274,
},
["Scouting Clues: Area Trigger Dummy to D'kaan"] = {
150477,
},
["Bec et ongles"] = {
150479,
},
["Saut de clampant"] = {
150480,
150482,
150484,
},
["Marker Charge Up"] = {
150481,
},
["Marker Charge Up, Dash Internal"] = {
150491,
},
["Marker Charge Up, Dash"] = {
150492,
},
["Fade To Black (2 sec, Client Side)"] = {
150497,
153398,
154130,
},
["On a Trial, Multiplayer"] = {
150501,
},
["Summon Thaelin's Bomb 001"] = {
150503,
},
["Transitoire"] = {
150505,
252569,
},
["Contre-courant"] = {
150507,
150509,
152500,
302157,
},
["[DND] Maxima Jets"] = {
150512,
},
["Nova de venin"] = {
150513,
224460,
338937,
437417,
438676,
438784,
438789,
438804,
438947,
440699,
440701,
440703,
447278,
450950,
452291,
452392,
453587,
454019,
1309061,
1309067,
},
["Chute de roquette gangrenée"] = {
150515,
150523,
},
["Fel Rocket Takeoff"] = {
150516,
},
["Invocation d’hélicoptère explosif"] = {
150518,
},
["Beam to Target, green lightning, 2 seconds High impact"] = {
150519,
},
["Summon Green Lightning Bunny"] = {
150520,
},
["Summon Thaelin's Bomb 002"] = {
150526,
},
["Summon Exploding Copter 002"] = {
150527,
},
["Renforcement d’arachnide"] = {
150528,
},
["Tailthrasher Basin: Maintain Summon Rangari D'kaan"] = {
150532,
},
["[DND] Maxima Armor"] = {
150535,
},
["Tailthrasher Basin: Summoned Rangari D'kaan's Guardian Aura"] = {
150538,
},
["Examiner les cadavres d’ogres"] = {
150539,
},
["Refaçonner"] = {
150540,
428269,
},
["Monture favorite aléatoire"] = {
150544,
},
["Random Powerup"] = {
150545,
},
["Pierre sous contrôle"] = {
150546,
},
["Powerup Visual - Random"] = {
150547,
},
["Singularité écrasante"] = {
150548,
150549,
},
["Guérison de l’ombre"] = {
150550,
152818,
157702,
186263,
186439,
186440,
187464,
195591,
202440,
260281,
292029,
292034,
292040,
299268,
301184,
1252217,
1277339,
1277340,
},
["Summon Powerup -  Dash"] = {
150552,
},
["Summon Voidwalker Stalker"] = {
150553,
},
["Pulsation revitalisante"] = {
150554,
152745,
},
["Power Lobber Missile - Dash"] = {
150555,
},
["Taylor Text Trigger"] = {
150557,
},
["Explosion de Maxima"] = {
150558,
},
["Corde loup-de-givre"] = {
150560,
},
["Frostwolf Rope Aura"] = {
150561,
},
["Trap - Jump Back"] = {
150563,
},
["Powerup - Area Trigger - Generic TRAP"] = {
150564,
},
["Trap - Wander Cloud"] = {
150566,
},
["Charge Straight Forward"] = {
150567,
},
["Powerup Visual - Wander Cloud"] = {
150571,
},
["Summon Powerup -  Wander Cloud - West"] = {
150576,
},
["Create Power Lobber: Wander Cloud"] = {
150577,
},
["Powerup Visual - Loot"] = {
150578,
},
["Random Loot"] = {
150579,
},
["Create Power Lobber: Jump Back"] = {
150580,
},
["Pool of Visions: Play Scene"] = {
150581,
},
["Root Powerup"] = {
150583,
},
["Akama Run To Staging Area"] = {
150586,
},
["Guerrier huran"] = {
150591,
150592,
150593,
},
["Barrage de flèches"] = {
150598,
150599,
150604,
150606,
150610,
166039,
167249,
167250,
167251,
167266,
167290,
167293,
167294,
167354,
167368,
167369,
200343,
200344,
200345,
200643,
204492,
204500,
204501,
208068,
208069,
208071,
235838,
235839,
235840,
284052,
284053,
1308113,
1308116,
},
["Crushing Singularity Cosmetic Beam"] = {
150602,
},
["Train"] = {
150605,
155926,
156632,
156635,
156650,
156651,
162455,
163868,
163870,
164263,
164265,
164266,
164319,
164320,
164342,
164343,
164550,
164551,
164553,
164620,
164689,
164690,
165231,
165232,
165233,
165234,
167632,
167633,
167634,
174643,
174806,
174807,
174809,
174810,
174812,
176080,
176081,
176082,
176083,
176865,
177416,
177417,
177420,
177421,
177424,
178189,
178215,
178231,
178232,
178255,
178260,
178261,
178264,
178265,
},
["Tir d’archerie"] = {
150607,
150609,
},
["Cast Spell After Delay: Trap"] = {
150617,
},
["Aperçu du Vide"] = {
150619,
},
["Forme de dragon"] = {
150621,
150622,
152718,
177428,
294505,
294875,
306556,
},
["Powerup Visual - Back Jump"] = {
150623,
},
["Bénédiction des rois puissants"] = {
150629,
},
["Summon Burning Bunny Cannon"] = {
150632,
},
["Invocation de cavalier"] = {
150633,
},
["Poigne du Léviathan"] = {
150634,
150638,
},
["Cosmetic Souls"] = {
150635,
150636,
},
["Invocation d’Amnennar"] = {
150637,
150882,
},
["Flore accrochée"] = {
150640,
},
["Réseau de lianes"] = {
150641,
150711,
150712,
},
["Teron'gor Alliance Rep"] = {
150647,
},
["Déchirure fémorale"] = {
150648,
},
["Teron'gor Horde Rep"] = {
150649,
},
["Création d’appareil photo P.R.O.F.I.L. Mod. I"] = {
150653,
},
["Explosion de lianes"] = {
150655,
150658,
151849,
270970,
1290485,
},
["Invoquer le dieu sombre"] = {
150662,
},
["Terre purifiée"] = {
150663,
150664,
150665,
150666,
150853,
150865,
},
["Gargantuan Flora Test"] = {
150667,
},
["Choix de siège gargantuesque"] = {
150668,
},
["Get Gargantuan Flora Buff"] = {
150669,
},
["Siege Break Scene"] = {
150671,
},
["Vérifier entre les orteils"] = {
150675,
},
["Cœur de la fournaise"] = {
150678,
159609,
},
["Suceur d’âme"] = {
150679,
150709,
150710,
152331,
},
["Marcheurs du temps"] = {
150683,
},
["Invocation de diablotins gangrenés"] = {
150684,
150686,
150687,
230888,
230889,
230890,
232260,
},
["Luck"] = {
150689,
},
["Anomalie dans le temps"] = {
150690,
150691,
},
["Invocation d’une hallucination"] = {
150692,
},
["Lave distordue dans le temps"] = {
150698,
150699,
},
["Pierre qui roule"] = {
150701,
150758,
150760,
},
["Comète de givre"] = {
150703,
150704,
},
["Arc d’Ombre"] = {
150706,
},
["Fournitures"] = {
150708,
287421,
},
["Force Conclusion Scene"] = {
150713,
},
["Summon Gnome on Claw Copter"] = {
150718,
},
["Ailes du temps"] = {
150720,
},
["Velen Text Trigger"] = {
150721,
},
["Summon Draenei on Copter"] = {
150723,
},
["Summon Gnome Bomb Copter"] = {
150724,
},
["Summon Gnome Iron Horde Cannon"] = {
150726,
},
["Summon Thaelin's Bomb 003"] = {
150727,
},
["Summon Gnome Bomb Copter 001"] = {
150728,
},
["Summon Thaelin's Copter 001"] = {
150729,
},
["Summon Gnome Bomb Copter 003"] = {
150730,
},
["Siphon de flammes"] = {
150732,
424510,
},
["Flammes déchaînées"] = {
150734,
151575,
},
["Cristal de décharge venimeuse"] = {
150735,
},
["Invocation d’une goule"] = {
150736,
150739,
150740,
},
["Ping - Player is <= 10% Health"] = {
150742,
},
["Cristal de tempête des flots"] = {
150744,
},
["Blue Coloration"] = {
150747,
},
["Lianes du kraal"] = {
150748,
151510,
151783,
154047,
},
["Fragment du Vide"] = {
150749,
150750,
151059,
151075,
151077,
151136,
151140,
151141,
151142,
151143,
250187,
250188,
251117,
251118,
299327,
299394,
299395,
299401,
},
["Heurt sauvage"] = {
150753,
},
["Flung Powerup - Find Multiplayer Target"] = {
150754,
},
["Invocation d’une scorie instable"] = {
150755,
},
["Asservir scories"] = {
150756,
},
["Cri féroce"] = {
150759,
204990,
223503,
},
["Magma déchaîné"] = {
150761,
150766,
150767,
150824,
150825,
150827,
150828,
151194,
151195,
},
["Drain rituel"] = {
150765,
154183,
},
["Claque-terre"] = {
150770,
150790,
150793,
150794,
361211,
},
["Lien d’esprit"] = {
150771,
151191,
151231,
151293,
151294,
166253,
204314,
398337,
},
["Flung Powerup Periodic"] = {
150772,
},
["Flung Powerup, Ping"] = {
150773,
},
["Eléments tissés"] = {
150774,
},
["Ralliement des mineurs"] = {
150775,
150779,
150780,
150801,
},
["Portail du Vide"] = {
150781,
151842,
159571,
159781,
170485,
171920,
249973,
250012,
261614,
261615,
275025,
275246,
275284,
288635,
304301,
306074,
307510,
315269,
319029,
453701,
453755,
463496,
1224394,
1224395,
1224538,
1226313,
1226324,
1231750,
1231751,
1233501,
1233509,
1234436,
1245062,
1245386,
1245845,
1245855,
1245873,
1245877,
1245882,
1245913,
1247533,
1254430,
1256846,
1265605,
1265609,
1265626,
1265628,
1267212,
1267229,
1267230,
1267274,
1269238,
1277953,
1281409,
1283270,
1283275,
1283328,
1283329,
1293389,
1293390,
},
["Void Portal 2"] = {
150782,
},
["Adam's - Test Channel"] = {
150788,
},
["Esprit fureur-de-feu"] = {
150789,
150806,
},
["Piège à corde"] = {
150792,
150809,
151818,
},
["Feu du néant"] = {
150798,
},
["Maître-lame de Rochenoire"] = {
150800,
},
["Frappe traumatisante"] = {
150807,
151092,
},
["QA Test Spell -  [DNT]"] = {
150808,
},
["Shrink Effect"] = {
150810,
},
["Volonté affaiblie"] = {
150811,
335190,
},
["Shrink - Counter"] = {
150812,
},
["Shrink Cast"] = {
150814,
},
["Powerup Visual - Shrink"] = {
150815,
},
["Soulèvement des mineurs"] = {
150816,
},
["Invocation de chien de guerre"] = {
150817,
},
["Dodg'em Boulder Vehicle Base"] = {
150819,
150821,
},
["Prison du Vide"] = {
150820,
150829,
150888,
161835,
162093,
181098,
312110,
417212,
1232632,
1232633,
1247564,
},
["Despawn"] = {
150822,
272919,
284807,
286159,
},
["Summon Draenei on Copter 02"] = {
150831,
},
["Summon Thaelin on Claw Copter 02"] = {
150832,
},
["Shadowmoon Valley 6.0 - Iron Horde - Trigger Summon Scouts finale in the Iron Horde area (JP3)"] = {
150835,
},
["Dodg'em Boulder 01"] = {
150836,
},
["Summon Powerup -  Wander Cloud - East"] = {
150837,
},
["Summon Powerup -  Wander Cloud"] = {
150838,
},
["Dodg'em Boulder 02"] = {
150840,
},
["Dodg'em Boulder 03"] = {
150841,
},
["Dodg'em Boulder 04"] = {
150842,
},
["Summon Zipfizzle Taxi Home (Jp3)"] = {
150844,
},
["Half Power Regen"] = {
150845,
},
["Arme runique (fixer)"] = {
150846,
},
["Subjugué"] = {
150847,
387244,
},
["Frappe lugubre"] = {
150848,
},
["Salve de flèches empoisonnées"] = {
150849,
},
["Grimper à l’échelle de corde"] = {
150851,
},
["Summon Powerup - Jump Back"] = {
150856,
},
["Summon Powerup - Jump Back - East"] = {
150857,
},
["Summon Powerup - Jump Back - West"] = {
150858,
},
["Coupure d’ailes"] = {
150859,
195645,
274782,
},
["Remove Powerup Visual"] = {
150860,
},
["Dodg’em Boulder Player Trigger"] = {
150862,
},
["Trap - Wander Cloud - Dest Area"] = {
150863,
},
["Coiled Rope Usable"] = {
150866,
},
["Manger le champignon"] = {
150867,
},
["Summon Scene"] = {
150870,
160226,
187468,
207598,
207657,
},
["Espace aérien"] = {
150871,
150872,
},
["Tenir"] = {
150877,
304945,
304947,
330845,
1268667,
},
["Amnennar Phylactery Cosmetics"] = {
150878,
},
["Lancer de rochers"] = {
150885,
336945,
336946,
336947,
456778,
},
["Trigger Devour Ogre"] = {
150890,
},
["Dévorer l’ogre"] = {
150891,
},
["Devoured Effect"] = {
150892,
151330,
},
["Ramasser un manœuvre de Triste-Givre"] = {
150895,
},
["Table des cartes de l’Alliance"] = {
150900,
},
["File d’attente pour les îles (difficulté normale)"] = {
150901,
268366,
},
["Tuer les sectateurs"] = {
150902,
231822,
},
["Garrosh"] = {
150903,
},
["Rayon du Vide"] = {
150905,
153259,
156920,
160082,
169905,
170898,
170900,
170902,
170904,
170910,
245175,
250591,
287229,
302633,
304214,
304215,
304216,
311338,
311363,
311366,
312597,
413431,
431633,
443925,
468720,
473728,
1213649,
1214595,
1220961,
1220970,
1220984,
1224352,
1233108,
1233156,
1233157,
1233158,
1233173,
1233174,
1233204,
1233207,
1237252,
1242157,
1242831,
1242832,
1249001,
1249003,
1266026,
1277826,
1284672,
1299686,
1300138,
1300156,
},
["Marker Passed Counter"] = {
150906,
},
["Canalisation de l’ombre"] = {
150909,
155802,
159938,
165807,
173746,
189202,
201031,
201032,
206888,
208082,
213984,
246434,
264838,
306886,
323849,
329651,
},
["Déchiqueter"] = {
150911,
150920,
150923,
1239414,
},
["Sombre sacrifice"] = {
150913,
195069,
},
["Vaporisateur pour sangliers enragés"] = {
150916,
150953,
},
["Dark Sacrifice Hover"] = {
150919,
150922,
},
["Déchiqueté"] = {
150924,
165180,
},
["Powerup - Area Trigger - Generic TRAP - Tripwire"] = {
150925,
},
["Éperons de cristal"] = {
150927,
150963,
},
["Power Lobber Missile - Tripwire"] = {
150929,
},
["Rayon de cristal de mellosite"] = {
150960,
150976,
150977,
150978,
150979,
151050,
151053,
151054,
151536,
151537,
151724,
151725,
},
["Sang de sanglier"] = {
150967,
150968,
},
["Cancel Carrying Aura"] = {
150980,
},
["Dévorer un personnage-joueur"] = {
150984,
},
["10e anniversaire de WoW"] = {
150986,
},
["Random Loot - Wheel of Fortune USE WHEN THERE'S MORE LOOT"] = {
150987,
},
["Random Powerup - Picked up Visual - Dash"] = {
150988,
},
["Digestion"] = {
150989,
312814,
},
["Cri de guerre huran"] = {
150990,
},
["Random Powerup - Picked up Visual - Blink"] = {
150991,
},
["Random Powerup - Picked up Visual - Jump"] = {
150992,
},
["Random Powerup - Picked up Visual - Heal"] = {
150993,
},
["Random Powerup - Picked up Visual - Shield"] = {
150994,
},
["Random Powerup - Picked up Visual - Shrink"] = {
150995,
},
["Saut puissant"] = {
150996,
151002,
151067,
167069,
167070,
},
["Zone d’alimentation"] = {
151007,
151190,
},
["Tourbillon lacérant"] = {
151008,
158128,
},
["Random Powerup - Picked up Visual - Wander Cloud"] = {
151009,
},
["Random Powerup - Picked up Visual - Back Jump"] = {
151011,
},
["Heurt massif"] = {
151012,
151014,
151015,
168083,
183791,
253523,
365870,
365907,
404472,
407011,
407733,
412117,
434252,
1214754,
},
["Powerup Rotating Effect - DashJumpShield"] = {
151017,
},
["Kor’kron Cosmetic (Dead)"] = {
151020,
},
["Powerup - Area Trigger - Generic - Load Data"] = {
151025,
},
["Powerup Rotating Effect - BlinkRocketJump"] = {
151031,
},
["Gronn de Fer"] = {
151032,
154136,
},
["Powerup - Area Trigger - Generic TRAP - Tripwire Zap Visual"] = {
151034,
},
["Adam's - Test Chain Cast"] = {
151036,
},
["Sac de butin"] = {
151037,
307073,
},
["Montée de Gronn"] = {
151038,
},
["Summon Powerup - Tripwire Stake - E"] = {
151042,
},
["Summon Powerup - Tripwire Stake - W"] = {
151043,
},
["Adam's - Test Chain Cast - Dummy Spell"] = {
151046,
},
["Mod Scale 70-130%"] = {
151051,
},
["Random Loot - Base Visual"] = {
151055,
},
["Force rituelle"] = {
151056,
},
["Kill Credit: Portal Destroyed"] = {
151057,
151544,
151727,
},
["Orbe enflammé"] = {
151058,
186841,
186843,
186845,
186848,
187159,
187160,
187162,
187164,
187883,
187884,
187885,
187886,
194461,
226754,
226755,
232632,
232635,
232770,
232771,
232772,
429936,
},
["Lava Burst (Left Hand)"] = {
151060,
},
["Carcasse fraîche"] = {
151064,
151121,
},
["Éclaboussure de feu"] = {
151066,
},
["L’arrivée de Rakosh"] = {
151069,
},
["Trophée osseux"] = {
151073,
151078,
},
["Save Auchenai: Interaction Spell"] = {
151074,
},
["Invert Gravity"] = {
151076,
},
["Fusion du Vide"] = {
151081,
1247018,
},
["Collier de l’amour interdit"] = {
151084,
},
["Talismans de lien"] = {
151085,
},
["Impulsion de vide"] = {
151086,
151254,
152964,
},
["Invocation d’une nappe gangrenée"] = {
151089,
151095,
151096,
151177,
151178,
151179,
},
["Invocation d’une aberration cristalline"] = {
151090,
},
["Invocation d’un éclat cristallin"] = {
151091,
},
["Éclat cristallin"] = {
151093,
},
["Étreinte étrangleuse"] = {
151094,
151097,
151133,
151146,
152226,
152227,
152243,
},
["Aura de gardepeur"] = {
151099,
},
["Gravir les échelons"] = {
151102,
},
["Effrayé"] = {
151104,
169790,
240028,
294404,
410289,
},
["Aberration cristalline"] = {
151105,
},
["Caresser pour rassurer"] = {
151106,
},
["Chevaucher l’elekk"] = {
151111,
},
["Gangrerayon"] = {
151113,
157019,
180122,
182375,
182413,
182415,
182679,
187554,
189952,
194781,
194783,
194810,
194811,
197848,
198303,
198305,
198306,
198307,
198806,
205368,
205370,
205383,
205391,
213901,
219084,
221090,
221105,
221106,
229243,
229244,
229248,
244472,
249995,
418476,
418477,
418480,
1215871,
1215872,
1215961,
1215985,
1218187,
1218195,
1218996,
},
["Invocation d'un elekk"] = {
151115,
},
["Créer"] = {
151120,
273381,
273382,
},
["Cancel Timers - turn in lasso"] = {
151123,
},
["Éclats terriens"] = {
151124,
},
["Éclat de terre"] = {
151125,
151135,
151139,
377619,
390982,
397334,
},
["Briser la barricade"] = {
151126,
151147,
151148,
},
["Update Nearby Powerup Area Triggers"] = {
151129,
},
["Écrasement d’ascenseur"] = {
151130,
},
["Prêt au combat"] = {
151132,
198621,
253900,
345984,
},
["Counter Aura Removed - ping powerup"] = {
151138,
},
["Annuler les flammes"] = {
151145,
},
["Drive Powerup"] = {
151150,
},
["Tir brise-muraille"] = {
151155,
151244,
151256,
152014,
164206,
},
["Lacis"] = {
151156,
172881,
172882,
172883,
173006,
173008,
173011,
203651,
203652,
219270,
227370,
322486,
322487,
328704,
328708,
337563,
337564,
337565,
338474,
338578,
344885,
344886,
344892,
359747,
359748,
359945,
419975,
422416,
441412,
441414,
441417,
441418,
441419,
441420,
441469,
},
["Appel des ténèbres"] = {
151157,
151159,
151161,
151172,
253917,
253921,
1282005,
1282009,
1282010,
},
["Drive Powerup - Dismount"] = {
151158,
},
["Chair à canon du cyclone"] = {
151162,
},
["Cyclone Stalker Area Trigger 2"] = {
151167,
},
["Invocation de l’image du grand maître Vorpil"] = {
151168,
151296,
},
["Cyclone Stalker Area Trigger 1"] = {
151169,
},
["Fouille et butin"] = {
151171,
171161,
175673,
179185,
181399,
203719,
345071,
408738,
410251,
415678,
415679,
415680,
415681,
415682,
415683,
415684,
415685,
439757,
449121,
452956,
452957,
452958,
452959,
452960,
452961,
452962,
454516,
454517,
454518,
465774,
1282123,
},
["Flammes terrifiantes"] = {
151173,
151578,
},
["Totem de lien d’esprit"] = {
151175,
151203,
151211,
304273,
304278,
304281,
325174,
},
["Cracher une pierrentraille"] = {
151180,
},
["Gueule de mort"] = {
151182,
},
["Invocation de gangresang instable"] = {
151183,
151184,
151185,
},
["Crafty Spell"] = {
151186,
},
["Résine démoniaque"] = {
151188,
},
["Mur des Lumières"] = {
151189,
},
["Placer un totem du cyclone"] = {
151192,
},
["Débandade d’ogres"] = {
151201,
},
["Cosmetic - Green Cat Mark State (5.00)"] = {
151205,
},
["Reflux magmatique"] = {
151207,
151208,
151209,
},
["Shadowmoon Scene - Orc Cluster Explosions"] = {
151212,
},
["Sucs gastriques"] = {
151215,
},
["Lien brisé"] = {
151218,
211117,
294366,
294369,
294373,
345902,
1219550,
1219551,
1219554,
},
["Perce-âme"] = {
151220,
338609,
348024,
350475,
},
["Butin"] = {
151222,
173847,
178479,
190347,
205910,
213302,
255610,
256162,
256164,
316606,
316611,
331994,
344794,
362269,
362657,
363759,
366755,
366775,
390903,
390905,
390906,
390991,
425085,
443866,
459628,
467471,
467472,
467473,
467474,
467475,
467476,
467477,
467478,
467479,
},
["Esprit huran"] = {
151223,
151225,
151233,
},
["Crystal Assignments Scene"] = {
151234,
},
["Summon Exploding Copter 003"] = {
151235,
},
["Roltal Summon Visual"] = {
151236,
164535,
},
["Invocation de Romuul"] = {
151237,
155833,
},
["Invocation de Zipétille"] = {
151238,
},
["Mort de Gorr’thog"] = {
151243,
},
["Gouttes du Vide"] = {
151248,
151249,
151250,
151251,
151252,
151280,
151281,
151282,
179194,
},
["Porte un manœuvre de Triste-Givre"] = {
151262,
},
["Bile toxique"] = {
151267,
151268,
151269,
272167,
466808,
},
["Ramasser le masque"] = {
151271,
152249,
},
["Wheel of Pain Knockback"] = {
151272,
},
["Venin"] = {
151275,
231509,
255023,
391428,
},
["See Dead Laughing Skull Sparkles"] = {
151276,
},
["Satchel Charges: Summon Thaelin Darkanvil"] = {
151277,
},
["Trigger Spells"] = {
151279,
},
["Faire exploser les fournitures"] = {
151287,
},
["Amputation"] = {
151290,
153386,
162618,
},
["Summon Lorgosh (Now Durotan)"] = {
151291,
151292,
},
["Ramasser la sacoche explosive"] = {
151295,
},
["Satchel Charges: Throw Satchel to Thaelin"] = {
151297,
},
["Retirer le grappin"] = {
151298,
},
["Chain Vehicle Exit Teleport"] = {
151299,
},
["Bave de magma"] = {
151300,
402989,
402992,
402994,
404721,
407023,
411119,
411417,
411692,
411693,
411695,
411697,
},
["Crachat baveux"] = {
151301,
},
["Satchel Charges: Thaelin Satchel Controller"] = {
151302,
},
["Déchirer le Vide"] = {
151303,
151304,
151305,
151306,
},
["Message horrible"] = {
151308,
},
["Vaillance loup-de-givre"] = {
151310,
},
["Hache spirituelle"] = {
151312,
151323,
},
["Gueule de la terreur"] = {
151314,
151315,
},
["Satchel Charges: 1 Satchel"] = {
151316,
},
["Satchel Charges: 2 Satchels"] = {
151317,
},
["Satchel Charges: 3 Satchels"] = {
151318,
},
["Satchel Charges: 4 Satchels"] = {
151319,
},
["Satchel Charges: 5 Satchels"] = {
151320,
},
["Satchel Charges: 6 Satchels"] = {
151321,
},
["Limbflayer Credit"] = {
151324,
151909,
},
["Sombre esprit"] = {
151326,
},
["Annuler Sombre esprit"] = {
151328,
},
["Saper la magie"] = {
151329,
},
["Gorgrond - Rock Forest - Spineling - Area Trigger Knockback (JP3)"] = {
151331,
},
["Fouettard disjoncte… encore plus"] = {
151333,
},
["Nuke Laughing Skull Scene"] = {
151338,
},
["Smoke Bomb test area trigger"] = {
151339,
},
["Smoke Bomb Test"] = {
151340,
},
["Explosion de la forge"] = {
151342,
151344,
151373,
151395,
151492,
151495,
151497,
151498,
},
["Vérification du pouls"] = {
151343,
196421,
244630,
287942,
},
["Kill Credit: Laughing Skull Survivors"] = {
151345,
},
["Powerup Visual - Fork"] = {
151348,
},
["Powerup Visual - Fork - Beams"] = {
151351,
},
["Void Fragment"] = {
151352,
},
["Invocation de Lorgosh"] = {
151354,
151714,
},
["Invocation de Gol’kosh"] = {
151355,
151356,
151374,
151556,
151557,
151715,
},
["Débandade"] = {
151357,
151358,
151359,
151361,
165622,
165625,
165631,
165635,
},
["Vortex: Lord Magmathar On Death"] = {
151360,
},
["Powerup Visual - Fork - Beams Periodic Launch"] = {
151365,
},
["Jump to Powerup (Get Target) - Fork, Long"] = {
151366,
},
["Camouflage du totem"] = {
151379,
},
["Conversation Trigger to Liadrin"] = {
151382,
151383,
},
["Rouge furie"] = {
151388,
},
["Jump to Powerup (Get Target) - Fork, Long, Widest"] = {
151394,
},
["The Big Cannon: Big Cannon Button Pushed 02"] = {
151402,
},
["Sauter au visage"] = {
151417,
151418,
151458,
151474,
151476,
},
["Invocation d’exhalaison primordiale"] = {
151420,
},
["Conduite"] = {
151421,
182572,
274475,
346949,
363910,
431926,
445987,
1215857,
1215859,
1216125,
1216127,
1226798,
1228045,
1228098,
1228111,
1234720,
},
["Invocation d’huilementale primordiale"] = {
151422,
},
["Invocation de rochenoire primordiale"] = {
151423,
},
["Cancel Vehicle"] = {
151426,
},
["Jump Forward (Flying) - Powerup"] = {
151428,
},
["Thaelin Sombrenclume"] = {
151430,
},
["Kill Credit - Camp 001"] = {
151433,
},
["The Big Cannon: Cosmetic Cannon Fire"] = {
151453,
},
["Powerup Rotating Effect -JumpForkWander"] = {
151460,
},
["Toile incendiaire"] = {
151461,
},
["Toile grimpante"] = {
151471,
},
["Tanks: Cosmetic Cannon Fire"] = {
151477,
},
["Kill Credit - Gorgrond - Spineling Spires - Burning Effect House 002 (JP3)"] = {
151479,
},
["Casser"] = {
151482,
269677,
270539,
366402,
},
["Chauve-souris inactive"] = {
151485,
151500,
},
["Conclusion Scene"] = {
151486,
},
["Invocation de bondisseuse sépultoile corrompue"] = {
151488,
},
["Réaction de Velen"] = {
151494,
151496,
},
["Summon Jagahari (Jp3)"] = {
151504,
},
["Scouting Clues: Quest Accept Dummy to D'kaan"] = {
151508,
},
["Invocation de disciple foudreguerre"] = {
151515,
},
["Œuf vide"] = {
151516,
456505,
},
["Invocation de bondisseuse sépultoile"] = {
151518,
},
["Zone de flambée"] = {
151523,
152185,
152187,
152349,
},
["Mur sonique"] = {
151525,
},
["Controlled Burn"] = {
151530,
},
["The Big Cannon: Big Cannon Button Pushed 01"] = {
151533,
},
["Ordre cristallin"] = {
151534,
152035,
152090,
},
["Altar of Blood (Cosmetic)"] = {
151538,
},
["Cristal d’inferno de la fournaise"] = {
151539,
},
["Cosmetic Scale"] = {
151540,
},
["Bond chancelant"] = {
151541,
151542,
},
["Rugissement effrayant"] = {
151545,
152235,
171155,
386063,
448449,
448452,
},
["Barrière repoussante"] = {
151546,
},
["Totem cristallin"] = {
151549,
151554,
151555,
},
["Invocation de Rokk"] = {
151550,
},
["Domination d’un esclave"] = {
151553,
},
["Tempête des flots"] = {
151560,
151562,
151564,
},
["Décharge venimeuse"] = {
151565,
151569,
151570,
151571,
151573,
151574,
151576,
1241301,
1241302,
},
["Cast Spell After Delay: Fork"] = {
151567,
},
["Before We Can Leave: War Machine Fire 01"] = {
151568,
},
["Destruction de la barrière"] = {
151572,
},
["Lien élémentaire"] = {
151580,
151583,
151604,
151605,
151606,
286963,
374379,
374380,
399242,
400128,
406159,
},
["Champ de suppression"] = {
151581,
151582,
151638,
161306,
161328,
161330,
161331,
161345,
161358,
162588,
162595,
246677,
246685,
246688,
248529,
249081,
347359,
353448,
363740,
1232539,
1257747,
1269283,
1269286,
1282950,
1298991,
},
["Invocation de réfugié de Telmor"] = {
151585,
},
["Conversation Trigger to Maladaar"] = {
151586,
151587,
},
["What the Draenei Found: Effects"] = {
151589,
},
["Turn Creature into Monster/Hostile"] = {
151590,
},
["Before We Can Leave: Explosive Timer"] = {
151592,
},
["Faible"] = {
151593,
160149,
},
["Conversation Trigger to Stormreaver Captive"] = {
151594,
151631,
151633,
151662,
},
["Conversation Trigger to Player"] = {
151595,
151596,
151632,
151634,
151635,
151663,
151664,
},
["No NPC Damage Below 45-90%"] = {
151597,
},
["Before We Can Leave: Satchel Charge Explosion"] = {
151599,
},
["Before We Can Leave: Iron War Machine Explosion"] = {
151600,
},
["Pilier du feu"] = {
151601,
151602,
},
["Ping Creator"] = {
151603,
},
["Cosmetic Death"] = {
151607,
351625,
355194,
356795,
},
["Wants to Drive"] = {
151612,
},
["Déflagration de Fer"] = {
151621,
151628,
151692,
},
["Pilier des flammes"] = {
151623,
151626,
164546,
},
["Abats charnus"] = {
151629,
151636,
151689,
151690,
},
["Remove Quest Invis 11"] = {
151642,
},
["Frostfire Ridge Intro Graveyard Aura"] = {
151645,
},
["Invocation de pillard foudreguerre"] = {
151653,
},
["Frostfire Intro - Client-Side Flavor"] = {
151654,
},
["Kill Credit - Gorgrond - Spineling Spires - Burning Effect House 003 (JP3)"] = {
151655,
},
["Soutien d’artillerie : les cieux les plus noirs"] = {
151659,
},
["Les cieux les plus noirs"] = {
151661,
151694,
},
["Membres coordonnés"] = {
151665,
},
["Kill Credit - Gorgrond - Spineling Spires - Jagahari the Protector Quest - Kill Credit (JP3)"] = {
151671,
},
["Cabosse-armure"] = {
151685,
},
["Invocation de loups-de-givre"] = {
151688,
},
["Scouting Clues: Quest Accept"] = {
151695,
},
["Follow The Tracks: Quest Accept"] = {
151696,
},
["Invocation d’Igrimar"] = {
151713,
},
["Kill Credit - Gorgrond - Spineling Spires - Muddy Waters Quest - Kill Credit (JP3)"] = {
151717,
},
["Arc de lave"] = {
151720,
},
["Feu de machine de guerre"] = {
151721,
},
["Conversation Area Trigger"] = {
151723,
174817,
},
["Invocation de lieutenants loups-de-givre"] = {
151728,
},
["Feu de saccageur"] = {
151730,
},
["Sabot-de-bataille !"] = {
151733,
},
["Explosion de gaz"] = {
151735,
},
["Jagahari rejoint le groupe"] = {
151736,
},
["Accumulation de gaz"] = {
151738,
},
["Invocation de focus du sort"] = {
151739,
},
["Portée de chaîne"] = {
151740,
},
["Invocation de taxi loup-de-givre"] = {
151741,
151743,
154276,
154277,
},
["Chaînes prenantes"] = {
151749,
},
["Rouages"] = {
151753,
155375,
},
["Telmor: Summon Nitrin Guardian"] = {
151754,
},
["Telmor: Maintain Summon - Nitrin Guardian"] = {
151759,
},
["Rochenoire fumant"] = {
151760,
151762,
151773,
},
["Lancer de pierre d’ogre"] = {
151768,
},
["Rochenoire chargé"] = {
151769,
},
["Ogre Lanceroc"] = {
151770,
},
["Invocation de rochenoire chargée"] = {
151771,
},
["Mortar Rocket TEST"] = {
151772,
},
["Send General Trigger 30"] = {
151776,
},
["Force Cast Threat List"] = {
151777,
151779,
151781,
},
["Send General Trigger 31"] = {
151778,
151780,
},
["Gardien de purification"] = {
151782,
151784,
151785,
},
["Tempête de chaînes"] = {
151786,
151799,
},
["Send General Trigger 99"] = {
151787,
152398,
155117,
},
["Faveur d’Aku’mai"] = {
151792,
},
["Jagahari Responds: Quest accepted Bully Beatdown (JP3)"] = {
151793,
},
["Jagahari Responds: Objective Completed- Spikey Shield (JP3)"] = {
151798,
},
["Monstruosité"] = {
151801,
152273,
},
["Telmor: Summon Blood Golem Guardian"] = {
151802,
},
["Telmor: Maintain Summon - Blood Golem Guardian"] = {
151803,
},
["Launch Task: Kill Stormreavers"] = {
151805,
},
["Chaîne attirante"] = {
151806,
},
["Incinération de cadavre"] = {
151807,
},
["Choc bondissant"] = {
151809,
151811,
175450,
175451,
183700,
203945,
203946,
203947,
1245157,
},
["Bombe gelée"] = {
151810,
152190,
152267,
},
["Medium Leap (Front, Short)"] = {
151812,
},
["Pluie perforante"] = {
151813,
151814,
151815,
152884,
424969,
424972,
425001,
},
["Traction bondissante"] = {
151817,
},
["Post Jump-to Slowfall"] = {
151819,
},
["Invocation d’esprits draeneï"] = {
151823,
151825,
},
["Marteau de flammes"] = {
151827,
151830,
151846,
151873,
151882,
},
["Âmes liées"] = {
151831,
284291,
288802,
288804,
288839,
288841,
1295909,
1295910,
1295911,
},
["Marteau de la flamme"] = {
151832,
151833,
151834,
151850,
},
["Déflagration du kraal"] = {
151838,
},
["Boss Emote: Total Time"] = {
151841,
},
["Adam's Hunter's Mark Aura"] = {
151845,
},
["Jagahari Responds: Objective Completed- Spikey Club (JP3)"] = {
151851,
},
["Jagahari Responds: Objective Completed- Jagahari's Charm (JP3)"] = {
151853,
},
["Danger Detector Claxon"] = {
151855,
},
["Frappe d’attraction"] = {
151856,
},
["Catapultes et sabots-fourchus"] = {
151857,
},
["Lien ardent"] = {
151859,
151867,
154961,
162308,
},
["Ligne de pêche"] = {
151865,
175303,
247830,
437883,
},
["Fire Line - I'm New"] = {
151866,
},
["Geomancer Visual"] = {
151868,
},
["Stalker"] = {
151869,
},
["Go go go"] = {
151874,
},
["Extend Trigger"] = {
151876,
},
["Big Plant Death Response"] = {
151877,
},
["Nuke Laughing Skull Credit"] = {
151883,
},
["Morph Powerup: Generic"] = {
151885,
},
["Téléportation : mine de la Masse-Sanglante"] = {
151895,
169762,
},
["Preuve de domination"] = {
151896,
},
["Disparition de serviteurs"] = {
151901,
},
["See Outcast Chat Bubbles"] = {
151902,
},
["Fosse de braises flamboyantes"] = {
151907,
},
["Spirale enflammée"] = {
151911,
151922,
151981,
151982,
151983,
},
["Drive Powerup - Autotarget"] = {
151912,
},
["Detonate"] = {
151913,
},
["Detonate Visual"] = {
151919,
},
["Chevaucher un loup de givre"] = {
151920,
},
["Durotan Cosmetic Prevention Aura"] = {
151921,
},
["Detonate Aftermath"] = {
151926,
},
["Scories ardentes"] = {
151927,
151946,
151956,
152913,
152918,
152938,
152939,
153227,
163726,
163744,
},
["Gelée dégoûtante"] = {
151928,
151929,
},
["Search for Kaz Clean-Up"] = {
151930,
},
["Repas préparé"] = {
151931,
},
["Focalisation sur le personnage-joueur"] = {
151932,
151938,
191157,
191158,
274228,
274229,
},
["Limbflayer Escort Control"] = {
151933,
151939,
},
["Porter de la viande"] = {
151936,
408563,
},
["Go go go Charged Visual 2"] = {
151940,
},
["Go go go Charged Visual"] = {
151941,
},
["Shadowmoon Gronn Warning Sound"] = {
151948,
},
["Shadowmoon Gronn Warning Aura"] = {
151950,
},
["Shadowmoon Gronn Threat"] = {
151951,
},
["Shadowmoon Gronn Threat Aura"] = {
151952,
},
["Cristomancie"] = {
151955,
151958,
},
["Traction d’ogre"] = {
151959,
},
["Rage de l’esclavagiste"] = {
151965,
},
["What the Draenei Found: Summon Outro"] = {
151967,
},
["Arrive at Outcast Camp"] = {
151969,
},
["Œil de Mordresh"] = {
151970,
},
["Shadowmoon Scene - Looming Army"] = {
151972,
},
["Going to Eleven"] = {
151973,
151974,
151975,
151976,
},
["Prise de chaîne"] = {
151990,
151991,
152000,
152024,
156173,
156174,
156175,
},
["Epines de scories"] = {
151992,
},
["Poison purulent"] = {
151998,
151999,
},
["Charges Remaining: Summon Satchel Charge C"] = {
152002,
},
["Épines d’obsidienne"] = {
152015,
152037,
152065,
152066,
},
["Mud Effect"] = {
152017,
},
["Fournitures de la Masse-Sanglante"] = {
152022,
152034,
152036,
},
["Remontant d’Alterac épicé"] = {
152028,
},
["S’agenouiller"] = {
152029,
153964,
194836,
216481,
311758,
312008,
313220,
317228,
317229,
325061,
343497,
343499,
350625,
350627,
429175,
1235420,
1264544,
1279134,
},
["Forbidden Knowledge: Complete"] = {
152053,
},
["Kura's Vengeance: Complete"] = {
152054,
},
["La purge du Voile Shadar : terminée"] = {
152055,
},
["Porter des Orcs"] = {
152056,
159541,
},
["Powerup Visual - Loot - Wander Cloud"] = {
152059,
},
["Shadow Orbs (Spawn Spell)"] = {
152064,
170643,
},
["What the Draenei Found: Complete"] = {
152068,
},
["Ping Iskar 1"] = {
152070,
},
["Bolas électriques"] = {
152073,
152089,
},
["Ping Iskar 0"] = {
152074,
},
["Powerup Visual - Loot - Jump Back"] = {
152075,
},
["Barum and Melani Escape: Summon Barum"] = {
152076,
},
["Flammes surpuissantes"] = {
152091,
152092,
},
["Flung Trap Root"] = {
152093,
},
["Regard givrant"] = {
152094,
152095,
152096,
},
["Invocation de progéniture de la glacemère"] = {
152097,
152098,
152099,
152102,
},
["I just threw Wander Clouds"] = {
152100,
},
["Bave acide"] = {
152101,
152133,
347273,
},
["Invocation du venin d’Aku’mai"] = {
152103,
152104,
152105,
152106,
},
["Grimoire de suprématie"] = {
152107,
},
["Bombardement de feu"] = {
152113,
},
["Clarté d’esprit"] = {
152118,
336067,
},
["Marque de scintillement"] = {
152125,
},
["Couinement"] = {
152132,
1266305,
},
["Throne Room Secondary Condition Aura"] = {
152134,
},
["Throne Room Backup Ogre Aura"] = {
152135,
},
["Optional Boss Killed Cosmetic"] = {
152137,
},
["Jouer la scène du cyclone"] = {
152138,
},
["Fire of Aku'mai Visual"] = {
152140,
},
["Fire of Aku'mai Smoke Visual"] = {
152141,
},
["Vision of Aku'mai Cosmetic"] = {
152142,
},
["Lava Caster Visual"] = {
152148,
},
["What the Draenei Found: Summon Darktalon A"] = {
152149,
},
["Afflux de venin"] = {
152152,
256522,
298543,
298544,
298545,
},
["Dague flottante"] = {
152153,
},
["Powerup Visual - Drive"] = {
152155,
},
["Summon and Drive Powerup -  Jump Back"] = {
152156,
},
["Wants to Drive - Auto Overharge"] = {
152157,
},
["Rituel de l’ombre"] = {
152158,
160603,
425172,
435471,
1238244,
},
["What the Draenei Found: Summon Darktalon B"] = {
152159,
},
["Nuage de bile"] = {
152160,
152161,
152163,
},
["Drive Powerup, me, auto-charge"] = {
152162,
},
["Cosmetic - Orc Male Carrying Iron Horde Crate 01"] = {
152167,
180808,
180809,
},
["Cadavre flottant"] = {
152171,
160467,
178094,
},
["Contrôle des cristaux"] = {
152172,
153162,
},
["Coup de poing du dragon tourbillonnant"] = {
152175,
158221,
196742,
451767,
},
["Coup de pied du four"] = {
152177,
},
["Feu du four"] = {
152178,
},
["Gorgrond Clefthoof: Chain to Left Tusk"] = {
152181,
},
["Gorgrond Clefthoof: Chain to Right Tusk"] = {
152182,
},
["Crachat de lave"] = {
152183,
152184,
229398,
280439,
392471,
},
["Spawn Dead and On Fire"] = {
152186,
167968,
},
["Wrought Iron Havoc: Black Powder Keg - Explosion"] = {
152197,
},
["Gazebosplosion Aura"] = {
152199,
160468,
},
["Karabor Aftermath Aura"] = {
152205,
},
["Racine rejoint le groupe"] = {
152206,
},
["Kill Credit - Gorgrond - Stray Animal -  Rooter the Ravenous Quest - Kill Credit (JP3)"] = {
152207,
},
["Liane étrangleuse"] = {
152210,
152218,
152224,
152231,
152232,
152233,
152287,
},
["Garde du corps"] = {
152212,
152213,
188738,
211945,
212145,
213871,
216090,
217849,
218154,
218603,
219995,
220125,
220212,
220814,
221496,
221625,
221713,
222070,
222080,
222365,
222820,
222827,
222842,
222964,
229258,
231701,
},
["Pâté murloc"] = {
152214,
152215,
152303,
},
["Grand geste embrasé"] = {
152216,
417772,
426524,
427506,
427507,
},
["Summon Rooter (Jp3)"] = {
152219,
},
["Euphorie"] = {
152222,
331937,
338838,
},
["Wrought Iron Havoc: Iron Horde Crate - Open"] = {
152228,
},
["Récolte de cristaux"] = {
152230,
152345,
152346,
},
["Hydratation curative"] = {
152241,
152242,
},
["Adaptation"] = {
152244,
195756,
195845,
195885,
195895,
214027,
234756,
235757,
264702,
273890,
273933,
274072,
274073,
274075,
274076,
274079,
336135,
336136,
336145,
336146,
},
["Déflagration mitrailleuse"] = {
152247,
152248,
158695,
158696,
},
["Tir de pointes"] = {
152251,
},
["Clean Up Throne Room Auras"] = {
152260,
},
["Sceaux surpuissants"] = {
152263,
172319,
},
["Climb the Chain Cancel"] = {
152264,
},
["Poing perforant"] = {
152265,
},
["Volée de coups transperçants"] = {
152266,
},
["Trial Step Road Sign (Green)"] = {
152272,
},
["Trial Step Road Sign State"] = {
152274,
},
["Cancel Secondary Phase Aura"] = {
152275,
},
["Maîtrise de la rage"] = {
152278,
},
["Souffle de Sindragosa"] = {
152279,
155166,
155168,
174552,
175546,
175796,
303753,
1226969,
1231316,
1234304,
1249658,
},
["Frappe de lianes"] = {
152282,
},
["Summon Darktalon A"] = {
152285,
},
["Summon Darktalon B"] = {
152286,
},
["Friabilité"] = {
152289,
152322,
152323,
171028,
171032,
},
["So Fast!"] = {
152297,
},
["Projection de cendres"] = {
152298,
152299,
},
["Murloc écrabouillé"] = {
152300,
},
["Rituel sacrificiel"] = {
152308,
156708,
162584,
1306962,
1306965,
},
["Chaînes d’esprit"] = {
152309,
152336,
294363,
301674,
329467,
},
["Ténébreux violet"] = {
152311,
},
["Area Trigger - Baby Centipede"] = {
152321,
},
["Saboter la machine de guerre"] = {
152324,
155930,
},
["Get the Ogre: Summon Cosmetic Slavemaster Ok'mok"] = {
152326,
},
["Charge croulante"] = {
152329,
152334,
},
["Get the Ogre: Chain to Demon Master"] = {
152330,
},
["Get the Ogre: Captured"] = {
152332,
},
["Get the Ogre: Vehicle Chain Bunny Force Cast"] = {
152337,
},
["Gorgrond - Giant Cauldron - Pick Up Centipede (JP3)"] = {
152340,
},
["Get the Ogre: Wrist Manacles"] = {
152342,
},
["Hors limites (laisse de la Horde BlizzCon 6.0)"] = {
152344,
},
["Vol du phénix"] = {
152348,
342474,
},
["Feu moyen"] = {
152352,
159946,
},
["Coup sciant"] = {
152354,
},
["Grenade à fragmentation"] = {
152358,
152359,
},
["Déluge de lances"] = {
152362,
152363,
331718,
331721,
393432,
463193,
},
["Résurrection de Pierre d’âme"] = {
152364,
},
["Summon Y'kish (Jp3)"] = {
152367,
},
["Barrage oblitérant"] = {
152368,
152371,
152372,
152409,
},
["Charge oblitérante"] = {
152373,
},
["Kill Credit - Gorgrond - Giant Cauldronl -  Live Centipede Quest - Kill Credit (JP3)"] = {
152377,
},
["Hors limites (laisse de l’Alliance BlizzCon 6.0)"] = {
152381,
},
["Armure oblitérante"] = {
152387,
},
["Shadowy Ghost Visual (Purple)"] = {
152388,
250609,
278810,
284675,
295711,
},
["Rage irrépressible"] = {
152393,
152400,
152413,
152415,
152416,
},
["Sharptusk Lake: Maintain Summon - Illona Guardian"] = {
152399,
},
["Talador Farm: Summon Illona Guardian"] = {
152401,
},
["Summon Swiftshadow Attack (Jp3)"] = {
152403,
},
["Send General Trigger 40"] = {
152408,
},
["Aura, Large Blue"] = {
152410,
},
["Aura, Large Green"] = {
152411,
},
["Aura, Large Red"] = {
152412,
},
["Béhémoth"] = {
152419,
152420,
},
["Bloc de glace branlant de Bipsi"] = {
152421,
},
["Rafting Visual (Ice)"] = {
152422,
},
["Send General Trigger 41"] = {
152424,
},
["Barre de progression"] = {
152433,
180725,
185663,
188629,
},
["Remplir la barre de progression"] = {
152435,
152465,
},
["Invocation de la Horde de Fer"] = {
152436,
152450,
152454,
152459,
154642,
156695,
164467,
164472,
},
["Forcecast Summon Iron Horde Wave 1"] = {
152437,
},
["Annuler barre de progression"] = {
152438,
},
["Bastion Rise: Nuke Client-Side Scene"] = {
152444,
},
["Bastion Rise: Client-Side Fire Scene Controller"] = {
152445,
},
["Cratère du marteau"] = {
152446,
152449,
152458,
152472,
},
["Vision obscurcie"] = {
152447,
152448,
152452,
173640,
208597,
268283,
},
["Forcecast Summon Iron Horde Wave 2"] = {
152451,
},
["Lumière réparatrice"] = {
152453,
196809,
196817,
276724,
430981,
1224761,
},
["Forcecast Summon Iron Horde Wave 3"] = {
152455,
},
["Forcecast Summon Iron Horde Boss Wave"] = {
152460,
},
["Crushto Dies Last"] = {
152463,
},
["Send General Trigger 42"] = {
152464,
},
["Tuning Machine"] = {
152466,
},
["Bastion Rise: Fires Scene"] = {
152467,
},
["Summon Visual Bunny"] = {
152473,
},
["Forcecast Summon Visual Bunny"] = {
152474,
},
["Epreuve de fureur-de-feu"] = {
152475,
152604,
152664,
178626,
178627,
},
["Visual Bunny"] = {
152477,
152482,
},
["Dégager les blocs proches"] = {
152479,
},
["Big Lightning Visual"] = {
152483,
},
["Final foudroyant"] = {
152485,
},
["Clear Elekk Lake Visual Bunny"] = {
152487,
},
["Forcecast Clear Elekk Lake Visual Bunny"] = {
152488,
},
["Jet de pétrole"] = {
152490,
},
["Cosmetic - Smoke Transform"] = {
152491,
},
["Sacoche de bombes"] = {
152496,
152497,
152507,
},
["Bird Attack on Pride Leader Response"] = {
152501,
},
["Cannot Move Aura"] = {
152503,
},
["Powerup - Area Trigger - Checkpoint - OnSpawn"] = {
152504,
},
["Cannot Mine Aura"] = {
152505,
},
["Powerup Visual - Checkpoint"] = {
152506,
},
["Powerup - Generic Effect - no zap"] = {
152509,
},
["Trophée du traqueur de gronns"] = {
152510,
152512,
152513,
152514,
},
["Retrait"] = {
152511,
268752,
306360,
312622,
417934,
432925,
434634,
453348,
464275,
1253508,
},
["Poudre noire"] = {
152520,
216230,
319175,
319178,
319190,
1269565,
1269634,
},
["Cosmetic - Autoattack Override - 1H Melee Attack"] = {
152522,
},
["Cosmetic - 1H Melee Attack Mainhand"] = {
152523,
},
["Cosmetic - 1H Melee Attack Offhand"] = {
152524,
},
["Fournitures brûlées"] = {
152525,
},
["Camp brûlé"] = {
152527,
},
["Withdraw Eligible Ping"] = {
152529,
},
["Secouer la tête"] = {
152530,
},
["Lancer d’allumette"] = {
152536,
152537,
152596,
},
["Pot d’huile"] = {
152541,
152546,
},
["Check Point Invis, Blue"] = {
152543,
},
["Check Point Invis, Green"] = {
152544,
},
["Check Point Invis, Red"] = {
152545,
},
["Check Point Invis, Purple"] = {
152547,
},
["Check Point Invis, End"] = {
152549,
},
["Summon Skreek on Red (Y'kish Owl)"] = {
152551,
},
["Pieds couverts d’huile"] = {
152553,
},
["Y'kish Responds: Greatscar Intro- (JP3)"] = {
152554,
},
["Perte d’équilibre"] = {
152556,
},
["Shadow Ritual 2"] = {
152557,
},
["Trou d’énergie noire"] = {
152558,
152588,
},
["Barricade de feu"] = {
152559,
},
["Tracking Quest Complete - Greatscar Intro"] = {
152565,
},
["Inquiétudes du réfugié"] = {
152567,
152595,
},
["Marcio's Test Aura [DNL]"] = {
152570,
},
["Fouiller un défenseur de Karabor"] = {
152572,
},
["Kill Command: Gore"] = {
152575,
},
["Mise à jour de déplacement"] = {
152576,
},
["Magmolatus Dies Last"] = {
152582,
},
["Glissade et chute"] = {
152583,
},
["Temps restant"] = {
152585,
230872,
230885,
230886,
230887,
231668,
232557,
293510,
452815,
},
["Ecrabouillage de braisetoile"] = {
152586,
},
["Pied au plancher"] = {
152597,
152720,
296817,
298626,
298651,
299057,
299060,
299164,
299261,
},
["Kill Command: Trample"] = {
152602,
},
["Souffle de magma"] = {
152613,
},
["Souffle en fusion"] = {
152614,
152615,
},
["Show Race History"] = {
152616,
},
["Get the Ogre: Chain to Rangari D'kaan"] = {
152638,
},
["Kill Command: Swoop"] = {
152640,
},
["Avertissement du journalier"] = {
152641,
},
["Attaquants végétaux"] = {
152646,
},
["Cosmetic - Kick"] = {
152648,
},
["Bestiole en cage"] = {
152651,
152653,
},
["Self Destruction: Play Scene"] = {
152652,
},
["Self Destruction: Thaelin's Cower - QZ-S 1 Aura Vision Rq'd"] = {
152655,
},
["Bouclier de canon"] = {
152656,
},
["Dorogg Encounter Secondary Condition Aura"] = {
152659,
},
["Explosion de bouclier"] = {
152660,
152716,
204208,
312872,
},
["Armes de la Horde de Fer"] = {
152666,
152675,
},
["Invocation de sabot-fourchu"] = {
152667,
},
["Balayage de défenses"] = {
152668,
152669,
152670,
},
["Cancel Dorogg Encounter Secondary Condition Aura"] = {
152671,
},
["Self Destruction: Client-Side Fire Scene Controller"] = {
152673,
},
["Start Lap"] = {
152676,
},
["Coup d’explosion de bouclier"] = {
152677,
},
["Détruire le poteau"] = {
152678,
},
["Revers violent"] = {
152679,
},
["Enchaîner le gronn"] = {
152680,
},
["X Tracker"] = {
152681,
},
["Y Tracker"] = {
152682,
},
["Shadow Rune 1"] = {
152684,
170037,
},
["Rune d’ombre"] = {
152688,
152690,
152696,
164698,
164699,
164700,
170039,
170041,
170042,
},
["Shadow Rune 2"] = {
152691,
170036,
},
["Bondir hors de danger"] = {
152692,
},
["Shadow Rune 3"] = {
152695,
170038,
},
["Self Destruction: Prototype Fires Scene"] = {
152699,
},
["Purple Dark Banish State"] = {
152704,
},
["Explosion de bois (plus petite)"] = {
152705,
161458,
269565,
},
["Libérer le gronn"] = {
152706,
},
["Attaqué"] = {
152714,
268428,
},
["Saboter le matériel du Gronn"] = {
152715,
},
["Summon Red Saberon Servent Snip Scene (Jp3)"] = {
152719,
},
["Summon Saberon Holding Red 000 (Jp3)"] = {
152721,
},
["Summon Saberon Holding Red 001 (Jp3)"] = {
152722,
},
["Summon Saberon Holding Red 002 (Jp3)"] = {
152723,
},
["Sauter vers la recharge"] = {
152725,
},
["Invocation de pétrolier de Fer"] = {
152729,
},
["Forcecast Summon Iron Oiler"] = {
152730,
},
["Ride Vehicle (Pacify)"] = {
152731,
},
["Magnévide"] = {
152732,
152736,
152737,
152743,
152752,
},
["Kill Cultists Transform"] = {
152733,
152738,
},
["Dummy Spell - Y'kish responds to Greatscar Final Fight"] = {
152734,
},
["Sacrifice: Completion Spell"] = {
152739,
},
["Free Yrel: Unarmored 01"] = {
152740,
},
["Onde gelée"] = {
152746,
153173,
194909,
195750,
},
["Charge de Fer"] = {
152747,
152754,
152766,
152798,
152912,
153011,
254162,
254163,
254164,
},
["Monture liée"] = {
152751,
152936,
152957,
},
["Powerup Visual - Pitstop - Powermonger Basic"] = {
152756,
},
["Péon en armure"] = {
152758,
},
["Affres de l’agonie"] = {
152759,
180224,
180225,
180820,
182381,
182382,
196102,
207655,
207656,
272796,
278659,
278941,
1232221,
},
["Powerup - Area Trigger - Pitstop - OnSpawn"] = {
152760,
},
["[UNUSED]Fog of War Machines: Quest Complete/Abandon"] = {
152761,
},
["EN PANNE"] = {
152762,
177394,
},
["Powerup Visual - Pitstop - Rocketeer Basic"] = {
152763,
},
["Powerup Visual - Pitstop - Wanderluster Standard"] = {
152764,
},
["Mod Scale 135-150%"] = {
152765,
},
["Forme fantomatique de Sah’rhee"] = {
152767,
},
["À la bouffe !"] = {
152774,
179382,
181936,
181938,
181939,
181940,
181941,
181942,
185199,
185200,
},
["Ogre Ogre Burning Bright"] = {
152775,
},
["Gronnade"] = {
152777,
152778,
},
["Salutation"] = {
152779,
152780,
152892,
307890,
},
["Aspect du gardien"] = {
152782,
},
["Invocation de talbuk"] = {
152783,
},
["Scale Gronn"] = {
152784,
},
["Invocation de chevaucheur de gronns"] = {
152788,
},
["Mod Scale 65-80%"] = {
152790,
},
["Faucher un gronn"] = {
152793,
},
["Submergeant"] = {
152794,
358347,
},
["Send Event"] = {
152795,
152802,
152810,
152924,
152926,
152928,
153619,
153633,
153682,
153729,
154141,
154156,
154364,
154366,
154388,
154404,
154704,
154707,
154710,
154770,
155537,
155541,
155547,
155804,
155887,
156024,
156616,
156794,
156808,
156809,
156812,
156813,
156873,
156929,
157046,
157499,
157500,
157565,
158129,
158551,
158552,
158561,
158572,
158582,
158583,
158650,
158651,
158793,
158865,
158868,
159476,
159498,
159764,
159767,
159976,
160023,
160831,
161046,
161047,
161051,
161054,
161055,
161058,
161463,
161490,
161491,
161492,
161743,
161754,
162556,
162564,
162635,
162790,
163380,
163548,
163549,
164382,
164386,
164475,
164633,
164658,
164661,
164679,
164680,
164970,
164992,
165157,
165172,
165270,
165852,
165856,
165992,
166410,
166411,
166412,
166776,
166777,
167658,
167662,
167743,
168053,
168055,
168152,
168220,
168221,
168268,
168497,
168818,
168917,
169296,
169314,
169323,
169347,
169618,
169619,
169915,
169947,
170948,
173198,
173970,
174012,
175081,
179305,
180497,
181030,
181109,
181110,
181111,
181898,
182386,
182394,
182396,
182397,
182402,
182403,
182553,
182555,
183177,
183178,
183184,
183186,
183380,
183382,
183387,
183388,
183714,
183716,
184208,
186395,
186664,
186707,
187046,
188834,
189678,
191345,
191356,
196066,
196399,
196825,
196826,
196886,
196887,
197120,
197337,
197338,
197339,
197340,
197519,
197770,
199316,
199326,
199605,
199632,
199757,
200096,
201320,
202280,
202492,
202962,
204124,
204129,
204130,
204131,
204191,
204193,
204194,
204200,
204202,
204203,
204322,
204323,
204325,
204326,
204815,
205130,
205193,
205194,
205195,
207467,
207568,
207570,
207950,
208312,
208315,
208316,
208317,
208324,
208491,
208496,
208982,
209101,
209815,
209975,
210200,
210527,
210530,
212651,
214943,
215091,
215574,
215577,
215579,
228349,
228544,
228580,
229505,
229715,
229719,
232764,
232824,
232914,
233148,
233425,
234407,
234590,
234593,
234595,
234832,
243678,
244082,
244083,
244119,
244563,
246788,
247265,
247295,
247297,
247299,
247903,
247907,
247979,
248109,
248388,
248391,
248393,
248613,
248708,
248710,
248717,
250371,
250860,
251001,
251168,
251169,
251991,
251996,
251997,
252657,
254004,
254096,
254371,
254938,
255347,
255348,
255353,
255355,
255356,
255357,
255358,
255359,
256412,
256426,
256431,
256448,
257009,
257796,
258129,
258392,
259924,
260236,
260238,
260239,
260298,
260299,
260346,
260424,
260499,
260500,
260501,
260502,
260743,
260744,
260745,
260746,
260747,
260748,
262352,
262353,
262354,
262355,
262356,
262452,
262453,
263726,
263968,
264414,
264852,
264853,
264854,
264856,
264978,
264979,
264980,
264981,
269196,
269385,
272141,
272328,
274620,
274652,
274653,
274654,
274655,
274656,
274657,
274658,
274659,
274660,
274661,
274662,
274663,
276670,
277727,
280804,
281552,
281618,
281619,
281623,
281624,
281671,
281717,
282693,
282696,
283639,
283788,
283841,
284746,
284982,
286307,
286677,
287529,
297926,
298560,
301732,
301733,
302541,
305568,
306450,
314781,
317028,
317036,
319270,
319561,
320292,
326117,
326119,
326687,
326688,
328598,
331739,
332286,
333592,
333665,
335405,
340610,
341376,
344062,
381345,
398596,
},
["Trigger"] = {
152796,
152803,
152811,
152925,
152927,
152929,
154138,
154602,
154603,
154604,
187509,
203723,
263870,
281335,
},
["Forcecast"] = {
152797,
152804,
152826,
153406,
154338,
154342,
154387,
154408,
155805,
156811,
156815,
156874,
},
["Vortex du Vide"] = {
152800,
152801,
316754,
316755,
},
["Free Yrel: Unarmed"] = {
152805,
},
["Magma instable"] = {
152806,
403311,
},
["Maître d’esclaves Ok’mok"] = {
152807,
153168,
155875,
},
["Os cliquetants"] = {
152816,
192557,
274036,
},
["Mot de l’ombre : Fragilité"] = {
152819,
},
["Rescue Talbuk: Interaction Spell"] = {
152820,
},
["Invisible Man Transform"] = {
152821,
187027,
195056,
207185,
284366,
},
["Faucher le gronn de Fer"] = {
152823,
},
["Rassemblement"] = {
152825,
207413,
210112,
210113,
245298,
245305,
247989,
370440,
370443,
1219180,
1219181,
},
["Mod Scale 20-30%"] = {
152827,
},
["Distrait"] = {
152828,
},
["Invocation de Totem de soins corrompu"] = {
152830,
},
["Corrupted Healing Totem Aura"] = {
152833,
},
["Soins de Totem de soins corrompu"] = {
152834,
},
["CC Check"] = {
152844,
},
["Free Yrel: Setting It Up - Summon Cosmetic Slavemaster Ok'mok"] = {
152846,
},
["Break CC"] = {
152851,
},
["Spineling Crevice: Chain to Rangari D'kaan"] = {
152857,
},
["Talador Scene - Beach Explosions"] = {
152861,
},
["Ombre du corbeau"] = {
152862,
},
["Éruption de magma suprême"] = {
152864,
178676,
},
["Danger Detector"] = {
152874,
},
["Zone dangereuse"] = {
152875,
},
["Jump Forward to Humanoid2 (Get Target)"] = {
152877,
},
["Rassemblement de talbuks"] = {
152879,
},
["Auto-Detecting Parachute (Grounded)"] = {
152882,
},
["Auto-Detecting Parachute (Check)"] = {
152886,
},
["Planeur auto-pliant"] = {
152887,
},
["Auto-Detecting Parachute (Parent)"] = {
152889,
},
["Furtivité de sabron"] = {
152891,
},
["Soins solaires"] = {
152893,
},
["Throw Y'kish Potion (JP3)"] = {
152895,
},
["Free Yrel: Force Reaction Controller"] = {
152898,
},
["Déguisement d’esclave"] = {
152899,
},
["Send Sah’rhee Spawn Event"] = {
152900,
},
["Self-wrapping Glider Initial"] = {
152901,
},
["Invocation de déchiqueteur de Fer déclassé"] = {
152903,
152904,
161488,
161489,
},
["Fabrication d’un bijou d’air"] = {
152906,
},
["Post Turn Update"] = {
152907,
},
["Auto-Detecting Parachute - Can Use"] = {
152909,
},
["Dissipation de masse totale"] = {
152910,
},
["Auto-Detecting Parachute - Can Use Cooldown"] = {
152915,
},
["Invocation de Beldos"] = {
152920,
153403,
153404,
153446,
},
["Free Yrel: Unarmored 02"] = {
152922,
},
["Free Yrel: Unarmored 03"] = {
152923,
},
["Summon Greatscar Opening Snip Scene"] = {
152931,
},
["Allonge du magma"] = {
152941,
},
["Reinvoke Powerup"] = {
152942,
},
["Attraper la recharge"] = {
152943,
315643,
},
["Frappe sanctifiée"] = {
152954,
163559,
163583,
165064,
165065,
169705,
},
["Attaque des corbeaux contre Grande-Balafre"] = {
152956,
},
["Solution de Gazleu"] = {
152958,
},
["You Can Summon Gazlowe's Solution"] = {
152959,
177843,
},
["Distorsion d’âme"] = {
152960,
},
["Éboulement de débris"] = {
152963,
152965,
152966,
152967,
162579,
162580,
162583,
162585,
162590,
193267,
193270,
193271,
193273,
198717,
198719,
202059,
202063,
202066,
202092,
202093,
202094,
251059,
259763,
259765,
259766,
304203,
306526,
306529,
349997,
350008,
365802,
365810,
369212,
436848,
436849,
452018,
452019,
1286885,
1297940,
1297942,
1297943,
},
["Nova gazeuse explosive"] = {
152968,
},
["Impact de vent explosif"] = {
152969,
},
["Série de morsures"] = {
152971,
152972,
},
["Barrière de protection"] = {
152973,
152975,
309054,
309300,
},
["Existence apocryphe"] = {
152976,
},
["Quête du geôlier : accepter"] = {
152977,
},
["Voile de l’âme"] = {
152979,
},
["You Can't Summon Gazlowe's Solution"] = {
152980,
152981,
},
["Saboteur"] = {
152983,
},
["Canon automatique prêt"] = {
152984,
},
["Explosion Impact venteux + Plume verticale"] = {
152986,
154943,
},
["Tempête du Destructeur"] = {
152987,
161121,
167819,
167935,
177380,
},
["Derniers sacrements"] = {
152992,
174559,
175550,
210226,
210321,
210322,
218425,
218604,
245610,
245622,
304129,
1259482,
1259483,
1264234,
},
["Holy Fill Precast"] = {
152993,
},
["Invocation d’un défenseur (homme)"] = {
152994,
152996,
},
["Invocation d’un défenseur (femme)"] = {
152995,
152997,
},
["Lancer de casse-tête"] = {
153003,
},
["Spellbar Cast Visual"] = {
153004,
},
["Lumière consacrée"] = {
153006,
153024,
156746,
},
["Récupérer votre âme"] = {
153007,
},
["Kill Credit - Gorgrond - Gaint Cauldron -  Quest: Free Bird - Kill Credit (JP3)"] = {
153017,
},
["Pluie de poussière"] = {
153019,
288603,
456177,
},
["Esprit draeneï"] = {
153020,
153021,
},
["Kill Credit - Gorgrond - Gaint Cauldron -  Quest: Free Bird - Kill Credit 02 (JP3)"] = {
153022,
},
["Kill Credit - Gorgrond - Gaint Cauldron -  Quest: Free Bird - Kill Credit 03 (JP3)"] = {
153023,
},
["Bonus emmagasiné"] = {
153025,
},
["Assemblage de défense d’Auchindoun"] = {
153030,
156885,
156887,
156890,
156893,
},
["Thurible State"] = {
153031,
},
["Âme retrouvée"] = {
153033,
},
["Pluie de poussière avec rochers"] = {
153036,
},
["Cible : puissance de feu maximum"] = {
153050,
153078,
153081,
153083,
},
["UNUSED RJH"] = {
153054,
153056,
},
["Brûler et piller"] = {
153055,
},
["Démolir le mur"] = {
153059,
},
["Vous n’êtes pas digne"] = {
153060,
},
["RRP Test Spell"] = {
153061,
193616,
},
["Casser le rocher"] = {
153062,
},
["Vous êtes digne"] = {
153063,
},
["Powerup Visual - Jump, Grabbed"] = {
153065,
},
["Puissance de vapeur"] = {
153066,
},
["Dévastation du Vide"] = {
153067,
153068,
153070,
153072,
313787,
},
["Powerup Visual - Dash, Grabbed"] = {
153069,
},
["Powerup Visual - Heal, Grabbed"] = {
153071,
},
["Invocation de déchiqueteur de Fer fonctionnel"] = {
153073,
153074,
},
["Powerup Visual - Shield, Grabbed"] = {
153075,
},
["Entrer dans l’encensoir"] = {
153076,
},
["Fouiller les buissons"] = {
153077,
153102,
153103,
},
["Pic mortel"] = {
153079,
153089,
162696,
354731,
364926,
},
["Powerup Visual - Fork, Grabbed"] = {
153080,
},
["Powerup Visual - Super Jump, Grabbed"] = {
153082,
},
["Powerup Visual - Rocket, Grabbed"] = {
153085,
},
["Powerup Visual - Blink, Grabbed"] = {
153086,
},
["Powerup Visual - Random, Grabbed"] = {
153087,
},
["De l’autre côté du miroir"] = {
153088,
},
["Powerup Visual - Drive, Grabbed"] = {
153090,
},
["Trigger Elekk Attacks"] = {
153091,
},
["Murmures de l’Étoile noire"] = {
153093,
153094,
},
["Fog of War Machines: Summon Smoke"] = {
153095,
},
["Powerup Visual - Back Jump, Grabbed"] = {
153096,
},
["Powerup Visual - Shrink, Grabbed"] = {
153097,
},
["Powerup Visual - Wander Cloud, Grabbed"] = {
153098,
},
["Powerup Visual - Loot, Grabbed"] = {
153099,
},
["Powerup Visual - Loot - Wander Cloud, Grabbed"] = {
153100,
},
["Powerup Visual - Loot - Jump Back, Grabbed"] = {
153101,
},
["Apparence de chakram"] = {
153105,
},
["Lame tournoyante"] = {
153114,
153123,
153125,
153130,
153131,
153132,
153535,
153536,
153537,
153538,
153544,
153582,
153583,
153584,
153585,
153586,
153587,
153588,
153589,
158190,
175627,
175629,
175638,
175643,
175644,
319689,
324041,
324049,
},
["Morph Last"] = {
153122,
},
["Gronn Theft Autocannon - Clean-uP"] = {
153126,
},
["Quest Start - Potion Preparation - Y'kish talks (Jp3)"] = {
153129,
},
["Quest Complete - Potion Preparation - Y'kish talks (Jp3)"] = {
153134,
},
["Objective Complete - Punishing the Pride - Find Skreek Dead - Y'kish talks (Jp3)"] = {
153135,
},
["Noyade de ténébreux violet"] = {
153136,
},
["Quatre vents"] = {
153139,
156634,
156636,
166623,
166664,
},
["Barum and Melani Escape: Begin"] = {
153140,
},
["Objective Complete - Punishing the Pride - Swiftshadow Escapes - Y'kish talks (Jp3)"] = {
153143,
},
["Cosmetic - Orc Male Carrying Frostwind Rock A01"] = {
153144,
},
["Barum and Melani Escape: Summon Melani"] = {
153145,
},
["Huileux"] = {
153146,
},
["Quest Complete - Punishing the Pride -  Y'kish Paths to Final postion (Jp3)"] = {
153148,
},
["Summon Clickable Quest Box"] = {
153149,
153150,
153151,
},
["Train Depot/Pipeworks Choice"] = {
153152,
153156,
},
["Tracking Quest Complete - Saberon Servent Snip Scene."] = {
153155,
},
["Battez en retraite !"] = {
153157,
},
["Free Yrel: Proving Your Worth - Quest Accept"] = {
153158,
},
["Ce que le Draeneï a trouvé : accepter"] = {
153159,
},
["Griffes déchirantes"] = {
153161,
153163,
421020,
421021,
421022,
},
["Cosmetic - Chains (Base -> Left Hand) - Breaks On Combat"] = {
153166,
},
["Cosmetic - Chains (Base -> Right Hand) - Breaks On Combat"] = {
153167,
},
["Free Yrel: Tracking Her Down - Summon Cosmetic Slavemaster Ok'mok"] = {
153169,
},
["Y’kish rejoint le groupe"] = {
153171,
},
["Kill Credit - Gorgrond - Giant Cauldron - Y'kish the Wingless Quest - Kill Credit (JP3)"] = {
153172,
},
["Summon Swiftshadow Taxi (Jp3)"] = {
153174,
},
["Mitraille brûlante"] = {
153175,
153176,
153180,
153181,
153208,
153211,
153249,
170804,
188893,
460391,
460407,
460415,
460416,
460624,
460625,
},
["Plumes arrachées"] = {
153177,
153178,
171432,
},
["Launch Wander Cloud Variable Dest"] = {
153179,
},
["Cosmetic - Dwarf Male Carrying Frostwind Rock A01"] = {
153182,
},
["Invocation d’ancêtres"] = {
153183,
1264356,
},
["Summon Ancestors"] = {
153184,
},
["Cosmetic - Dwarf Female Carrying Frostwind Rock A01"] = {
153185,
},
["Cosmetic - Worgen Male Carrying Frostwind Rock A01"] = {
153186,
},
["Cosmetic - Worgen Female Carrying Frostwind Rock A01"] = {
153187,
},
["Cosmetic - Orc Female Carrying Frostwind Rock A01"] = {
153188,
},
["Invocation d’arakkoa de basse extraction"] = {
153190,
170798,
},
["Aura"] = {
153192,
158030,
164341,
164488,
172749,
425472,
1231439,
},
["Unshackled: Slave Carrying Rock Master"] = {
153193,
},
["Unshackled: Cancel Slave Carrying Rock"] = {
153194,
},
["Surveillant"] = {
153195,
154368,
},
["Gisement de mine"] = {
153196,
153198,
},
["Supervision"] = {
153197,
171420,
},
["Zone arcanique"] = {
153199,
157852,
},
["Tire-Dague"] = {
153200,
153216,
153225,
153232,
153236,
153240,
153335,
153369,
153370,
153373,
},
["Trajectoire verticale"] = {
153205,
},
["Trajectoire horizontale"] = {
153206,
},
["Line Triggered"] = {
153207,
},
["Missile du démolisseur"] = {
153215,
153229,
153230,
153242,
153246,
153767,
153768,
},
["Abandon Your Vehicle"] = {
153217,
},
["Invocation de poussière de camouflage"] = {
153218,
},
["Cosmetic - Mini Dark Portal Shader"] = {
153219,
},
["Invocation d’un Orc"] = {
153220,
153221,
153222,
},
["Dark Portal Toy Summon Logic"] = {
153223,
},
["Brûlure d’ombre"] = {
153224,
153233,
186889,
},
["Morsure profonde"] = {
153226,
336803,
355214,
},
["Du sang dans l’eau"] = {
153237,
153248,
175378,
175379,
216263,
270547,
276431,
276433,
279893,
279895,
297927,
297942,
358443,
358459,
358460,
358461,
},
["Defiiled Burial Site"] = {
153238,
},
["Free Yrel: Tracking Her Down - PC Area Trigger"] = {
153241,
},
["Centipede Invisible Transfrom (JP3)"] = {
153250,
},
["Search and Rescue: Interaction Spell"] = {
153252,
},
["Free Yrel: Tracking Her Down - Quest Accept 01"] = {
153254,
},
["Free Yrel: Tracking Her Down - Quest Accept 02"] = {
153255,
},
["Vaillance de Beldos"] = {
153258,
},
["Cristal affûté"] = {
153260,
},
["Bénédiction de Muura"] = {
153261,
},
["Cristal poli"] = {
153262,
},
["Send General Trigger"] = {
153263,
153264,
153287,
153288,
154983,
157295,
175016,
175073,
175079,
175080,
175211,
175213,
175214,
175249,
},
["Cristal harmonique"] = {
153265,
},
["Point zéro"] = {
153267,
153273,
},
["Exhumation de cryptes"] = {
153268,
153275,
},
["Spongieux"] = {
153270,
1251020,
},
["Détruire l’objet"] = {
153274,
175001,
383138,
},
["Exhume the Crypts"] = {
153276,
},
["Slain Boss Cosmetic (Dead)"] = {
153277,
},
["Voie de la Lumière"] = {
153278,
},
["Extraie du roc noirfer"] = {
153279,
},
["Free Yrel: Tracking Her Down - Crate Delivered to Killstripe Completed 01"] = {
153283,
},
["Ruse d’Illona"] = {
153284,
},
["Octroyer de la puissance de vapeur"] = {
153290,
},
["Invocation d’image annonciatrice"] = {
153291,
153321,
},
["Requinquage du Vide"] = {
153295,
},
["Free Yrel: Tracking Her Down - Speak with Hagrin Completed 01"] = {
153298,
},
["Free Yrel: Tracking Her Down - Speak with Hagrin Completed 02"] = {
153299,
},
["Free Yrel: Tracking Her Down - Crate Delivered to Killstripe Completed 02"] = {
153300,
},
["Free Yrel: Tracking Her Down - Imperion ogre slain Completed 01"] = {
153301,
},
["Free Yrel: Tracking Her Down - Imperion ogre slain Completed 02"] = {
153302,
},
["Chain From Post"] = {
153303,
},
["Summon My Chain"] = {
153304,
},
["Free Yrel: Tracking Her Down - Speak with Shard Completed 01"] = {
153305,
},
["Free Yrel: Tracking Her Down - Speak with Shard Completed 02"] = {
153306,
},
["Free Yrel: Tracking Her Down - Blackiron Rock mined Completed 01"] = {
153307,
},
["Free Yrel: Tracking Her Down - Blackiron Rock mined Completed 02"] = {
153308,
},
["Tir hébétant"] = {
153310,
},
["Mur de vent"] = {
153311,
153314,
153315,
153593,
153594,
153759,
191032,
261468,
261470,
261471,
261472,
261473,
261474,
261934,
261936,
288700,
288701,
288702,
288703,
288704,
288705,
},
["Poteau à chaînes"] = {
153313,
},
["Fosse de sacrifice"] = {
153316,
153318,
153333,
153334,
153353,
153382,
153384,
},
["Lâcher une pièce"] = {
153319,
178986,
274572,
},
["Pièces lâchées"] = {
153322,
},
["Aggro Trigger"] = {
153325,
167892,
},
["Barrière de cristal"] = {
153326,
},
["Lancer la torche hautement explosive"] = {
153327,
},
["Coup de casse-tête"] = {
153331,
},
["Protection du Vide"] = {
153332,
1233960,
1259118,
1296408,
},
["Roulé à mort"] = {
153336,
153340,
},
["Goo Flow State Purple"] = {
153338,
},
["Marteau en fer"] = {
153341,
},
["Mousquet en fer"] = {
153342,
},
["Free Yrel: PC Chain to Ok'mok"] = {
153345,
},
["Annulation du parachute"] = {
153347,
339157,
},
["Énergie harmonique"] = {
153348,
153349,
},
["Free Yrel: Tracking Her Down - Quest Abandon"] = {
153350,
},
["Invocation de balai"] = {
153355,
233158,
236458,
342988,
1261661,
},
["Vérification de balai"] = {
153359,
},
["Free Yrel: Tracking Her Down - Mining Blackiron Rock - Cover"] = {
153361,
},
["Launch Wander Cloud - Find Target"] = {
153367,
},
["Launch Wander Cloud Fixed Dest"] = {
153374,
},
["Tailthrasher Basin: Summon Cosmetic Rangari D'kaan"] = {
153375,
},
["Yrel"] = {
153377,
154197,
},
["Invocation de mille-pattes d’attaque"] = {
153378,
},
["Invocation d’Yrel"] = {
153381,
154196,
155895,
155956,
158594,
158617,
158761,
160216,
161108,
162562,
168823,
169241,
169477,
172897,
},
["Énergie écarlate étrange"] = {
153383,
153388,
},
["Composants de course"] = {
153385,
153387,
},
["Summon Ostrich Attack (Jp3)"] = {
153390,
},
["Rideau de feu"] = {
153392,
153396,
153400,
213448,
213449,
213450,
},
["Sauter au hasard"] = {
153397,
},
["Transition"] = {
153399,
1312091,
},
["Debug - Garrison - Create Townie, Female"] = {
153402,
},
["Timer"] = {
153405,
468673,
},
["Free Yrel: Tracking Her Down - Cancel PC Chain to Ok'mok"] = {
153408,
},
["Décompte de bombe"] = {
153409,
1299973,
},
["Test Shadow Bolt Volley"] = {
153410,
},
["Gardien d’ombre"] = {
153415,
177763,
},
["Effacer la puissance de vapeur"] = {
153417,
},
["Free Yrel: Escape! - Summon Cosmetic Yrel"] = {
153424,
},
["Live Centipede Item Push"] = {
153427,
},
["Can See Sparkles"] = {
153428,
},
["Scintillement des œufs de gardien"] = {
153429,
},
["Terre sanctifiée"] = {
153430,
161457,
289655,
289657,
357481,
387479,
387480,
387486,
387795,
425556,
},
["Free Yrel: Escape! - Quest Accept 01"] = {
153435,
},
["Free Yrel: Escape! - Quest Accept 02"] = {
153436,
},
["Free Yrel: Escape! - Yrel's Armor"] = {
153438,
},
["Greatscar Sleep Visual"] = {
153447,
},
["Cosmetic Channel 01"] = {
153448,
},
["Free Yrel: Escape! - Yrel Returned - Event to Maraad 01"] = {
153449,
},
["Free Yrel: Escape! - Yrel Returned - Event to Maraad 02"] = {
153450,
},
["Cosmetic Channel 02"] = {
153451,
},
["Summon Swiftshadow Attack Bird(Jp3)"] = {
153455,
},
["Free Yrel: Escape! - Quest Abandon"] = {
153462,
},
["Launch Gorgrond Finale Scenario (H)"] = {
153468,
},
["Debug - Garrison - Remove Townie"] = {
153469,
},
["Casse-crâne"] = {
153470,
160690,
211810,
260643,
427040,
447261,
447268,
},
["Debug - Garrison - Remove Townie, 5"] = {
153471,
},
["Debug - Garrison - Spellbar - NPCs"] = {
153472,
},
["Debug - Garrison - Create Townie, Spread, Female"] = {
153473,
},
["Debug - Garrison - Create Townie, Multi"] = {
153474,
},
["Cosmetic Shadow Channel (Left Hand)"] = {
153476,
},
["Réceptacle d’âme"] = {
153477,
153888,
154187,
155327,
177549,
177550,
},
["Cosmetic Shadow Channel (Right Hand)"] = {
153479,
},
["Cosmetic Soul Missiles 01"] = {
153482,
},
["Donjon terminé"] = {
153483,
},
["Cosmetic Soul Missiles 02"] = {
153484,
},
["Crachat fétide"] = {
153485,
153496,
153680,
153681,
473776,
473782,
473784,
473786,
1306381,
1308862,
},
["Récupération de l’âme"] = {
153486,
154921,
154925,
},
["Récupérer l’âme"] = {
153487,
},
["Saccage-ciel de Fer"] = {
153489,
},
["Sac à dos de lanceur de lave"] = {
153490,
},
["Passe-partout d’esclavagiste"] = {
153491,
},
["À moi la vengeance"] = {
153492,
},
["Mirror Image"] = {
153493,
177699,
185339,
},
["Déferlante malveillante"] = {
153499,
},
["Nappe gangrenée"] = {
153500,
153616,
183141,
183142,
184235,
184242,
184246,
184626,
186290,
230348,
233294,
233596,
233597,
234330,
236969,
236971,
252170,
},
["Remove Reagents"] = {
153502,
},
["Invocation des aggrobots"] = {
153503,
153801,
},
["Summon Distraction Dummy, powermonger,  N"] = {
153504,
},
["Summon Distraction Dummy, powermonger, NE"] = {
153505,
},
["Summon Distraction Dummy, powermonger, NW"] = {
153506,
},
["Dummy Spell - Swiftshadow Lands"] = {
153507,
},
["Quest Complete - Punishing the Pride -  Y'kish Ending Text (Jp3)"] = {
153519,
},
["Powerup Visual - Blank"] = {
153520,
},
["Fabrication d’un bijou solaire"] = {
153521,
},
["Fabrication d’un bijou du cyclone"] = {
153522,
},
["Crachepeste"] = {
153524,
197785,
201835,
270549,
},
["Free Yrel: Escape! - Maraad's Ready State - QZ-S 1 Aura Vision Rq'd"] = {
153532,
},
["Free Yrel: Escape! - Cancel See Maraad's Ready State"] = {
153533,
},
["Free Yrel - Slaves in Line Chains"] = {
153534,
},
["Pierre tribale"] = {
153539,
153540,
153541,
153542,
153543,
},
["Powerup Visual - Pitstop - Tallstrider Basic"] = {
153552,
},
["Tallstrider, Basic Aura"] = {
153566,
},
["Free Yrel: Escape! - D'kaan Summon Controller"] = {
153567,
},
["Free Yrel: Escape! - Summon Cosmetic D'kaan"] = {
153569,
},
["Spellbar - Wanderluster, Tallstrider"] = {
153570,
},
["Free Yrel: Escape! - D'kaan's Kill Shot 01"] = {
153571,
},
["Free Yrel: Escape! - D'kaan's Kill Shot 02"] = {
153572,
},
["Powerup Visual - Pitstop - Wanderluster, Tallstrider Basic"] = {
153573,
},
["Powerup Visual - Pitstop - Rocketeer, Mount Basic"] = {
153575,
},
["Powerup Visual - Pitstop - Powermonger, Tallstrider Basic"] = {
153576,
},
["Flèches"] = {
153579,
153580,
286081,
286082,
286089,
},
["Marche lumineuse"] = {
153592,
},
["Tempête de comètes"] = {
153595,
153596,
167352,
167361,
216316,
216330,
216332,
216337,
223330,
223331,
228601,
242208,
242210,
242216,
285120,
285126,
285127,
287309,
287313,
287325,
287330,
287405,
320772,
320774,
320775,
320784,
321949,
321951,
321953,
321956,
322478,
326670,
326674,
326675,
329877,
329879,
438609,
1247777,
},
["Frappe fulminante"] = {
153599,
},
["Targeted by D’kaan"] = {
153601,
},
["Invocation d’un chevaucheur de Fer"] = {
153603,
},
["Déclenchement d’Arme de givre"] = {
153614,
},
["Purge of Grommar: Black Powder Keg - Explosion - Scalable 6.0"] = {
153615,
},
["Wind Ramp A"] = {
153622,
},
["Chaînes du Vide"] = {
153624,
153980,
},
["Trait d’acier"] = {
153642,
166996,
169414,
},
["Guérison du poison de guêpe hivernale"] = {
153669,
154882,
154884,
154887,
},
["Tempête de pierre"] = {
153670,
153671,
153672,
153708,
153720,
1261266,
1261267,
1261268,
1261303,
},
["Tremper l’armure"] = {
153674,
201055,
},
["Bolide"] = {
153675,
179252,
},
["Spellbar - Powermonger, Tallstrider"] = {
153676,
},
["Suicide silencieux (Arcanes)"] = {
153678,
},
["Écrasement terrestre"] = {
153679,
153732,
153735,
167246,
167514,
},
["Send Trigger"] = {
153683,
234064,
},
["Soul Missile Visual"] = {
153684,
},
["Poix nécrotique"] = {
153689,
153690,
153691,
153692,
},
["Chaînes de gronn de Chute-Tonnerre (main gauche)"] = {
153695,
},
["Chaînes de gronn de Chute-Tonnerre (main droite)"] = {
153696,
},
["Ruée d’eau"] = {
153699,
},
["Lutte des gronns de Chute-Tonnerre"] = {
153700,
},
["Création de minerai de fer draenique"] = {
153702,
},
["Invocation de loup de givre"] = {
153703,
153830,
},
["Boulder Cosmetic"] = {
153704,
},
["Shadowmoon - MRN Test"] = {
153711,
},
["Libération de gronns de Chute-Tonnerre"] = {
153712,
},
["Volatil"] = {
153714,
180456,
180603,
181362,
203027,
217705,
220156,
229971,
237720,
246892,
},
["La lumière de leur amour"] = {
153715,
},
["Serein"] = {
153716,
},
["Trotteur de course"] = {
153722,
179283,
179750,
},
["Gangrétincelle"] = {
153725,
153726,
195745,
},
["Fel Spark Periodic Creation"] = {
153727,
},
["Gronn Theft Autocannon: Maintain Draka Summons"] = {
153728,
},
["Broyeur de douleur"] = {
153730,
},
["Cosmetic Throw"] = {
153734,
},
["Journalier en sanglots"] = {
153738,
154520,
},
["Réfugié en fuite"] = {
153740,
153744,
154525,
},
["Batterie vibrante"] = {
153741,
153751,
},
["Create Area Trigger"] = {
153745,
180949,
180951,
266929,
292439,
302808,
446897,
},
["Fouet d’électrocution"] = {
153748,
153750,
},
["Racer, Basic"] = {
153756,
},
["Avertissement d’attaque"] = {
153758,
},
["Chantier naval"] = {
153760,
},
["Griffes d’Argus"] = {
153762,
153764,
153772,
},
["Invocation de Karmaan"] = {
153763,
},
["Morsure aiguë"] = {
153769,
153770,
167945,
},
["Creuset rochenoire"] = {
153771,
154111,
},
["Frappe lancée"] = {
153774,
},
["Intrusion démoniaque"] = {
153775,
153777,
164127,
164128,
},
["Bombes de Mokrik"] = {
153776,
},
["Bannière de ralliement"] = {
153792,
153799,
153803,
174419,
174420,
174421,
303502,
303503,
303506,
},
["Armure transpercée"] = {
153795,
},
["Event Controller Stack Wave 0"] = {
153796,
165332,
},
["Invocation d’Éruption solaire"] = {
153810,
153827,
160964,
},
["Création de minerai d’argent"] = {
153811,
},
["Création de minerai d’étain"] = {
153812,
},
["Création de minerai d’or"] = {
153813,
},
["Création de minerai de fer"] = {
153814,
},
["Création de minerai de thorium"] = {
153815,
},
["Création de minerai de vrai-argent"] = {
153816,
},
["Création de minerai de mithril"] = {
153817,
},
["Création de minerai de gangrefer"] = {
153818,
},
["Création de minerai d’adamantite"] = {
153819,
},
["Création de minerai d’éternium"] = {
153820,
},
["Création de minerai de khorium"] = {
153821,
},
["Création de minerai de cobalt"] = {
153822,
},
["Création de minerai de saronite"] = {
153823,
},
["Création de minerai d’obsidium"] = {
153824,
},
["Création de minerai d’élémentium"] = {
153825,
},
["Création de minerai de pyrite"] = {
153826,
},
["Event Controller Spawn Wave 1"] = {
153835,
165335,
},
["Event Controller Stack Wave 1"] = {
153836,
165343,
},
["Event Controller Spawn Wave 2"] = {
153837,
165342,
},
["Création d’une langue de serpent"] = {
153838,
},
["Création d’un lichen ancien"] = {
153839,
},
["Création de larmes d’Arthas"] = {
153840,
},
["Création d’un voile d’Azshara"] = {
153841,
},
["Création d’une aveuglette"] = {
153842,
},
["Création d’une églantine"] = {
153843,
},
["Création d’une doulourante"] = {
153844,
},
["Création d’une cendrelle"] = {
153845,
},
["Création d’une ortie blanche"] = {
153846,
},
["Création de dents de dragon"] = {
153847,
},
["Création d’une feuillerêve"] = {
153848,
},
["Création d’un glaurier"] = {
153849,
},
["Création d’une terrestrine"] = {
153850,
},
["Création d’une pâlerette"] = {
153851,
},
["Création d’une gangrelette"] = {
153852,
},
["Création d’une feuille de feu"] = {
153853,
},
["Création d’une fleur de feu"] = {
153854,
},
["Création d’un champignon fantôme"] = {
153855,
},
["Création d’un trèfle doré"] = {
153856,
},
["Création d’un sansam doré"] = {
153857,
},
["Création d’une dorépine"] = {
153858,
},
["Création d’une tombeline"] = {
153859,
},
["Création d’un gromsang"] = {
153860,
},
["Création d’un pétale de cœur"] = {
153861,
},
["Création d’un chapeglace"] = {
153862,
},
["Création d’une glacépine"] = {
153863,
},
["Création d’une moustache de Khadgar"] = {
153864,
},
["Création d’un sang-royal"] = {
153865,
},
["Création d’une fleur-de-liche"] = {
153866,
},
["Création d’une vietérule"] = {
153867,
},
["Création de mage royal"] = {
153868,
},
["Création d’un chardon de mana"] = {
153869,
},
["Création d’une sauge-argent des montagnes"] = {
153870,
},
["Création d’une néantine"] = {
153871,
},
["Création d’une cauchemardelle"] = {
153872,
},
["Création d’un lotus pourpre"] = {
153873,
},
["Création d’un voile-misère"] = {
153874,
},
["Création d’une chagrinelle"] = {
153875,
},
["Création d’une vignétincelle"] = {
153876,
},
["Création d’une étouffante"] = {
153877,
},
["Création d’une soleillette"] = {
153878,
},
["Création d’un chardonnier"] = {
153879,
},
["Création d’une rose de Talandra"] = {
153880,
},
["Création d’un terocône"] = {
153881,
},
["Création d’un lys tigré"] = {
153882,
},
["Création d’un jasmin crépusculaire"] = {
153883,
},
["Création d’une fouettine"] = {
153884,
},
["Création d’une aciérite sauvage"] = {
153885,
},
["Création de minerai de titane"] = {
153890,
},
["Debug - Garrison - Create Townie, Male"] = {
153893,
},
["Debug - Garrison - Create Townie, Spread, Male"] = {
153894,
},
["Fendoir tranchant"] = {
153897,
},
["Invocation de Susanna"] = {
153900,
153951,
},
["Moudre les orchidées fleurs-de-vie"] = {
153901,
},
["Orchidée fleur-de-vie"] = {
153902,
},
["Derviche"] = {
153905,
153907,
261476,
261477,
261478,
261480,
},
["Debug - Garrison - Spellbar - Objects - Loiter"] = {
153910,
},
["Ping Frostwolves"] = {
153911,
153912,
153919,
},
["Debug - Garrison - Spellbar- Parent"] = {
153915,
},
["Debug - Garrison - Create Object, Seat"] = {
153916,
},
["Debug - Garrison - Create Object, Campfire"] = {
153917,
},
["Dans le tas !"] = {
153920,
},
["Teleport to 7"] = {
153922,
},
["Excitation"] = {
153923,
472291,
1214164,
},
["Explosion blasonnée"] = {
153924,
},
["Donner une arme draeneï"] = {
153925,
},
["Debug - Garrison - Create Object, Signpost"] = {
153927,
},
["Ajouter cœur de potamodonte"] = {
153928,
},
["Cœur ajouté"] = {
153930,
},
["Tir éclaboussant"] = {
153931,
},
["Ajouter venin de sporoptère"] = {
153932,
},
["Venin ajouté"] = {
153933,
},
["Ajouter fronde de sumac grimpant"] = {
153934,
},
["Fronde ajoutée"] = {
153935,
},
["Tempête de mitraille"] = {
153936,
153941,
153942,
166999,
167000,
167001,
169415,
169416,
169417,
},
["Adam's Hunter's Mark Invisible"] = {
153938,
},
["Growing Aura"] = {
153939,
153940,
},
["Cosmetic - Blue Fog"] = {
153943,
},
["Ame enchaînée"] = {
153945,
153993,
154002,
154025,
191896,
194119,
},
["Play Rulkan Event"] = {
153947,
},
["Shadow Skeleton Aura"] = {
153948,
182400,
},
["Shadow Skeleton Death Aura"] = {
153949,
},
["Free Our Brothers and Sisters: Cosmetic Slap"] = {
153952,
},
["Invocation de boguelin"] = {
153953,
153975,
},
["Jeter en bas"] = {
153954,
153955,
156789,
165845,
},
["Donner l’arme"] = {
153956,
},
["Fronde choisie"] = {
153957,
},
["Pollinisation"] = {
153958,
153965,
153968,
327334,
367181,
},
["Venin choisi"] = {
153959,
},
["Herbe choisie"] = {
153960,
},
["Mokrik explose"] = {
153963,
},
["Save Wolf Home: Cosmetic Combat Attack Slam"] = {
153966,
},
["Cœur choisi"] = {
153969,
},
["Ajouter herbe du clair de lune"] = {
153970,
},
["Teleport to 5"] = {
153972,
},
["Herbe ajoutée"] = {
153973,
},
["Debug - Garrison - Create Townie, Blacksmith"] = {
153976,
},
["Bâton des âmes"] = {
153978,
154038,
155848,
},
["Debug - Garrison - Create Object, Blacksmith, Anvil"] = {
153979,
},
["Obus enflammé"] = {
153981,
},
["Haut-trotteur mécanique"] = {
153982,
},
["Esprits arrachés"] = {
153991,
153992,
153994,
154000,
174328,
},
["Debug - Garrison - Create Object, Outhouse"] = {
153995,
},
["General Trigger"] = {
153997,
154004,
154005,
154006,
154360,
154601,
154618,
161701,
161708,
161745,
161812,
161853,
161858,
161913,
161949,
162063,
162107,
162464,
162468,
162469,
162492,
162511,
162655,
162721,
162722,
162723,
162724,
162773,
163013,
163014,
163015,
163459,
163461,
164272,
164701,
165252,
175044,
175045,
175046,
175048,
175049,
175050,
175083,
175084,
175201,
175203,
175204,
175205,
175206,
175239,
175242,
175243,
175244,
175251,
175252,
175253,
175254,
175255,
175257,
180738,
180948,
190891,
195316,
197904,
200206,
201232,
204950,
206527,
208624,
232588,
262221,
324873,
345012,
345016,
345017,
345018,
345101,
415411,
},
["Écraseur d’os"] = {
153998,
167107,
259532,
394869,
394886,
},
["Debug - Garrison - Activate Object - Custom 1"] = {
154003,
},
["Give Item - Iron Horde Weapons"] = {
154007,
},
["Noyé"] = {
154010,
262262,
},
["Rage rochenoire"] = {
154017,
},
["Plus d’échappatoire"] = {
154021,
154022,
154024,
167492,
167497,
167498,
167499,
311326,
311327,
315930,
315931,
316437,
318458,
435215,
451204,
451210,
470337,
1293941,
},
["Découpe sanglante"] = {
154023,
},
["Défenseur"] = {
154027,
154051,
402500,
402678,
},
["Médiatrice"] = {
154028,
154050,
},
["Reflet lenticulaire"] = {
154029,
154031,
154032,
154034,
154044,
156091,
156097,
156099,
165782,
1253531,
1253840,
},
["Kill Credit - Shadowmoon Valley 6.0 - Iron Horde -  Quest: Enslaved Draenei - Kill Credit (JP3)"] = {
154030,
},
["Esprit rebelle"] = {
154033,
},
["Dive Bomb Explosion"] = {
154035,
},
["Smart Heal Change"] = {
154036,
},
["Teleport to 12"] = {
154037,
},
["Mutilation frénétique"] = {
154039,
154041,
},
["Appel de Thaelin Sombrenclume"] = {
154040,
154042,
},
["Sol flamboyant"] = {
154043,
236842,
},
["Canalisation d’ombre"] = {
154045,
155680,
161748,
163286,
169475,
440253,
1308656,
},
["Teleport to 3"] = {
154046,
},
["Teleport to 9"] = {
154048,
},
["Magus"] = {
154053,
154056,
},
["Shadow Skeleton Giant Aura"] = {
154054,
},
["Logique de téléportation"] = {
154057,
},
["Debug - Garrison - Create Object, Blacksmith, Forge"] = {
154061,
},
["Debug - Garrison - Create Object, Blacksmith, Trough"] = {
154062,
},
["Anachorète"] = {
154065,
154082,
},
["Monter sur la base de canon fer-noir"] = {
154071,
},
["Rayon"] = {
154072,
154074,
173303,
173304,
182908,
183062,
193372,
193373,
194180,
194261,
194262,
194272,
194463,
194468,
194523,
194953,
196366,
200077,
200081,
201042,
201043,
202046,
213218,
218431,
218433,
221153,
266972,
266973,
266992,
266993,
266994,
267807,
286503,
286504,
306314,
306904,
306905,
306907,
306908,
306909,
306912,
306913,
306914,
308089,
328370,
328412,
328720,
331216,
331503,
336218,
336482,
336547,
336554,
376763,
401173,
406466,
462399,
1252127,
1283607,
1302848,
1302868,
1304835,
1309286,
},
["Shadow Skeleton Giant Death Aura"] = {
154076,
},
["Dummy Spell - Thaelin Responds (Quest Start)"] = {
154077,
},
["Hologrammification"] = {
154084,
154806,
155059,
179375,
201239,
207408,
449225,
},
["Cosmetic - Heavy Snow Chains v2 (Left Hand --> Special 1)"] = {
154085,
},
["Cosmetic - Heavy Snow Chains v2 (Left Hand --> Special 2)"] = {
154086,
},
["Save Wolf Home: Draenor Chimaera Chains Left Hand to Right Head"] = {
154087,
},
["Vorkatex"] = {
154088,
},
["L’aîné - Réinitialisation"] = {
154089,
},
["Coup de fusil"] = {
154090,
285204,
290083,
},
["Explosion de Mokrik"] = {
154091,
},
["Save Wolf Home: Go To Wor’gol Step Complete 01"] = {
154092,
},
["Save Wolf Home: Go To Wor’gol Step Complete 02"] = {
154093,
},
["Piège blafard"] = {
154094,
},
["Save Wolf Home: Zhakta Slain Step Complete 01"] = {
154095,
},
["Save Wolf Home: Zhakta Slain Step Complete 02"] = {
154096,
},
["Invocation de piège"] = {
154097,
1227028,
},
["Save Wolf Home: Trokar Slain Step Complete 01"] = {
154098,
},
["Save Wolf Home: Trokar Slain Step Complete 02"] = {
154099,
},
["Les creusets rochenoires et leurs nombreux usages"] = {
154100,
},
["Save Wolf Home: Korhol Slain Step Complete 01"] = {
154101,
},
["Save Wolf Home: Korhol Slain Step Complete 02"] = {
154102,
},
["Save Wolf Home: Thunderlord Raider’s Slain Step Complete 01"] = {
154103,
},
["Save Wolf Home: Thunderlord Raider’s Slain Step Complete 02"] = {
154104,
},
["Forcecast Summon Blackrock Elemental"] = {
154105,
},
["Invocation d’un élémentaire rochenoire"] = {
154106,
},
["The Farseer: Warleader Gargrak Slain Step Complete 01"] = {
154107,
},
["The Farseer: Warleader Gargrak Slain Step Complete 02"] = {
154108,
},
["Frappe ardente"] = {
154110,
154113,
154115,
154132,
},
["Invocation de Blafard"] = {
154112,
154116,
154117,
154146,
},
["Purge of Grommar Scene - Garrosh and Ner'zhul"] = {
154122,
},
["Debug - Garrison - Create Townie, Infirmary"] = {
154123,
},
["Test - Safe Fall"] = {
154124,
},
["Debug - Garrison - Create Object, Infirmary, Cot"] = {
154126,
},
["Debug - Garrison - Spellbar - Objects - Blacksmith"] = {
154127,
},
["Debug - Garrison - Spellbar - Objects - Infirmary"] = {
154128,
},
["Teleport"] = {
154129,
280783,
280796,
280805,
280814,
280819,
280822,
282064,
283586,
283811,
284790,
286091,
286092,
286731,
299694,
305712,
344236,
},
["Debug - Garrison - Create Object, Infirmary, Operating Table"] = {
154133,
},
["Corpses - Daggermaw Ravine"] = {
154143,
},
["Corpses - Gronn Grotto"] = {
154144,
},
["Barrage de Fer"] = {
154145,
154153,
154154,
154155,
154160,
167856,
167857,
169311,
169312,
},
["Echappée"] = {
154147,
154152,
168509,
},
["Bouton Echap"] = {
154148,
},
["Rayon de lumière"] = {
154150,
1224345,
1233876,
1287905,
},
["Invocation de Rok’nar"] = {
154151,
155104,
},
["Periodic Trigger"] = {
154157,
154365,
154367,
154405,
154600,
154625,
154682,
154703,
154705,
154706,
154708,
154709,
154711,
154712,
154771,
155538,
155542,
155548,
155888,
156122,
156810,
156814,
158447,
161464,
161702,
161709,
161744,
161746,
161755,
161756,
164387,
164388,
164487,
164659,
164662,
164681,
164971,
164993,
165173,
166804,
169324,
182736,
209259,
209271,
228441,
228499,
228530,
228574,
232765,
251300,
324719,
},
["Debug - Garrison - Job - Infirmary - Operating Table, Heal"] = {
154158,
},
["Création d’un lingot d’acier draenique"] = {
154161,
},
["Dynamisation"] = {
154162,
265973,
402538,
402550,
404280,
409467,
409468,
425089,
429944,
431076,
436595,
440705,
440707,
465582,
474344,
474347,
474352,
474353,
474354,
474488,
1213324,
1213325,
1213328,
1213329,
1219680,
1225848,
1226646,
1230626,
1230628,
1250048,
1250049,
1250050,
1255744,
1262354,
1262355,
1262358,
1262360,
1263777,
1263778,
1263779,
1263780,
1264661,
1264662,
1264663,
1264665,
1269639,
1275664,
1275665,
1275666,
1275668,
1297308,
},
["Play Karabor Shield Event"] = {
154166,
},
["Summon Crucible Spell Focus"] = {
154167,
},
["Blacksmithing Daily Cooldown Targetting"] = {
154168,
},
["6.0 Archaeology - Dig site discovery"] = {
154169,
},
["Humeur habituelle"] = {
154172,
157953,
},
["Kaliri adulte"] = {
154180,
},
["Renforcement de l’oiseau de proie"] = {
154181,
154182,
156042,
156043,
156045,
167849,
167850,
167851,
167852,
167853,
},
["TEST"] = {
154184,
165726,
328566,
329994,
1221437,
1271428,
},
["Debug - Garrison - Job - Infirmary - cot, Heal"] = {
154189,
},
["Appel aux armes : alerte de factionnaire"] = {
154190,
},
["Fracas de ténèbres"] = {
154191,
154192,
},
["Spotlight Visual"] = {
154198,
},
["Retrait d’invocation de bannière"] = {
154199,
},
["Fracas des flots"] = {
154202,
154206,
154207,
154208,
154210,
154212,
259370,
259373,
259376,
427694,
},
["Invocation de Sabot-Tonnerre"] = {
154204,
},
["Invocation de Roka"] = {
154205,
},
["Sentinelle - Mort"] = {
154209,
},
["Pale Cave: Maintain Summon - Roka Guardian"] = {
154211,
},
["Factionnaire inactif"] = {
154213,
},
["Appel aux armes : alerte"] = {
154215,
},
["Nova de soins solaires"] = {
154216,
},
["Retour Roka"] = {
154220,
},
["Onde de fouet"] = {
154224,
167439,
188281,
},
["La supervision, c’est fini"] = {
154225,
},
["Lueur runique"] = {
154226,
},
["Debug - Garrison - Create Townie, Infirm Follower"] = {
154229,
},
["Debug - Garrison - Hover"] = {
154230,
},
["Spores collantes"] = {
154231,
154233,
154234,
154249,
154250,
154251,
154252,
154254,
},
["Debug - Garrison - Create Object, Blacksmith, Worktable"] = {
154236,
},
["Gluant"] = {
154241,
},
["Cosmetic - Drink On Ground State"] = {
154242,
},
["Durotan Area Trigger"] = {
154245,
},
["Debug - Garrison - Create Object, Blacksmith, Ingot"] = {
154246,
},
["Pierre chamanique : bénédiction du loup"] = {
154253,
154274,
},
["Bénédiction du loup"] = {
154255,
154256,
},
["Debug - Garrison - Dowse At Trough"] = {
154258,
},
["Pierre chamanique : esprit du loup"] = {
154259,
154275,
155347,
},
["Fureur rayonnante"] = {
154261,
154262,
154264,
154301,
155525,
157786,
157787,
157788,
157789,
299093,
},
["Puissance non exploitée"] = {
154265,
},
["Chevaucher des racines"] = {
154278,
},
["Rituel de Ner’zhul"] = {
154281,
154966,
155023,
163882,
},
["Debug - Garrison - Create Townie, Infirm Follower, Operation table"] = {
154282,
},
["Cosmetic - Chains (Hand Right to Breath)"] = {
154283,
},
["Cosmetic - Chains (Hand Left to Breath)"] = {
154284,
},
["Force Demon Creator to Generate Orc Circle Cheer Event"] = {
154285,
154286,
},
["Mordresh Leash Aura"] = {
154287,
},
["Debug - Garrison - Create Object, Infirmary, Crate"] = {
154289,
},
["Conduit de puissance"] = {
154294,
154315,
166168,
177587,
},
["Très bien nourri"] = {
154295,
},
["Conduit perturbateur"] = {
154296,
},
["Ner'zhul Finale Skybox"] = {
154297,
},
["Chaînes totalement génériques"] = {
154298,
},
["Suicide, Always"] = {
154299,
},
["Debug - Garrison - Create Object, Infirmary, Cloth Bolt"] = {
154300,
},
["Sceller le conduit"] = {
154302,
154900,
154901,
},
["Revenant lié"] = {
154303,
154369,
},
["Play 'The Beginning of the End' Event"] = {
154304,
154308,
},
["Debug - Garrison - Create Townie, Spread, Infirmary"] = {
154305,
},
["Debug - Garrison - Create Townie, Spread, Blacksmith"] = {
154306,
},
["Debug - Garrison - Create Object, Infirmary, Books"] = {
154307,
},
["Debug - Garrison - Infirmary - IV Visual"] = {
154309,
},
["Bound Revenant"] = {
154310,
154355,
},
["Sifflement stagnant"] = {
154311,
154377,
154379,
},
["Gueule haletante"] = {
154312,
},
["Crâne écraseur"] = {
154313,
},
["Heaving Craw"] = {
154314,
},
["Debug - Garrison - Create Object, Infirmary, IV"] = {
154316,
},
["Kill Credit: 'The Beginning of the End'"] = {
154318,
},
["Chest Bump NPC"] = {
154319,
},
["Debug - Garrison - Infirmary - IV tube"] = {
154320,
},
["Play Ner'zhul Ritual On State"] = {
154321,
},
["Ame déchaînée"] = {
154329,
},
["Invocation de Tess Grisetête"] = {
154330,
154344,
},
["Globule putréfié"] = {
154333,
154334,
154336,
154383,
154384,
154431,
394381,
394382,
394383,
},
["Invocation de Kadus"] = {
154337,
154406,
},
["Last Steps: Cancel Scene"] = {
154339,
},
["Debug - Garrison - Create Object, Infirmary, IV with Docking Station"] = {
154340,
},
["General Trigger 20 (Target Self and Summons)"] = {
154341,
199421,
},
["Debug - Garrison - Push Advert - Dehydrate (NOT WORKING. NEEDS UNIQUE SCRIPT)"] = {
154348,
},
["Venomshade Copy Damage Aura"] = {
154349,
},
["Présage de mort"] = {
154350,
154351,
154352,
154353,
175988,
177691,
},
["Terreurs psychiques"] = {
154354,
154356,
154359,
154362,
154382,
},
["Soigner les passagers à 100%"] = {
154358,
},
["Administrer la potion"] = {
154361,
272656,
},
["Moving Target: Summon Iron Wolf"] = {
154378,
},
["Invocation d’Hemma"] = {
154380,
},
["Chevaucher Sabot-de-Roche"] = {
154385,
154389,
},
["Barrage du Vide"] = {
154392,
154399,
154400,
166238,
200693,
200694,
200695,
200697,
278065,
278066,
278068,
278101,
304790,
304791,
439754,
443636,
443637,
443638,
443639,
451255,
451257,
457484,
457495,
1214742,
1214743,
1214744,
1214745,
1216699,
1216702,
1216705,
1216706,
1228133,
1228597,
1228864,
1238047,
1238050,
1242836,
1242837,
1242838,
1247080,
1260000,
},
["Déflagration solaire"] = {
154396,
165473,
275344,
312987,
312988,
312990,
313021,
419675,
1256730,
},
["Invocation d’Hemma et Kadus"] = {
154401,
154402,
},
["Give Item - Ritual Remains"] = {
154407,
},
["Chaleur humide"] = {
154409,
},
["Lancer de lance du Loup de Fer"] = {
154412,
},
["Transpercé"] = {
154413,
296624,
353868,
404847,
},
["Lames en acier"] = {
154417,
},
["Frappe de l’âme"] = {
154418,
264057,
267964,
270557,
428344,
428466,
428469,
},
["Rayons de lumière"] = {
154420,
158556,
158557,
198737,
241623,
241627,
},
["Debug - Garrison - Advert - Converse with passerby"] = {
154422,
},
["Puissance des ancêtres"] = {
154423,
154424,
154425,
154426,
155055,
},
["Debug - Garrison - Advert - Converse with passerby (target self)"] = {
154427,
},
["Pique de magnétite"] = {
154428,
154435,
},
["PvP Test Buff 6.0"] = {
154429,
},
["Vindicte des Naaru"] = {
154430,
},
["Debug - Garrison - Create Object, Bench"] = {
154432,
},
["Intreraction Spell - Greblin Sparkshift"] = {
154434,
},
["Invocation de Cicatriciaile"] = {
154437,
},
["Shadowy Ghost Cosmetic Spawn Spell Purple"] = {
154441,
},
["Thunderfall: Torash and Karg 01"] = {
154443,
},
["Jouer la scène de Ga’nar"] = {
154446,
},
["Piqûre d’araignée"] = {
154447,
202914,
202933,
233022,
},
["Nova de mitraille"] = {
154448,
},
["Lieur d’âme"] = {
154452,
},
["Child of Fury - Credit"] = {
154456,
},
["Surcharge glandulaire"] = {
154460,
154473,
},
["Vague de soins ancestrale"] = {
154461,
},
["Rituel des ossements"] = {
154462,
154468,
154469,
154559,
154671,
156312,
160445,
160537,
168639,
},
["Debug - Garrison - Create Townie, cat"] = {
154463,
},
["Debug - Garrison - Spellbar - NPCs 2"] = {
154464,
},
["Chevaucher la huremère"] = {
154465,
},
["Éjection de la huremère"] = {
154466,
},
["Permanent Feign Death (Flies)"] = {
154470,
235678,
},
["Apprendre la spécialisation de fief : Portail de rappel"] = {
154471,
},
["Lumière du cristal"] = {
154472,
154492,
},
["Donner une arme"] = {
154475,
154485,
267503,
267577,
267594,
326069,
329920,
},
["Invocation de Zanky Poings-Pourris"] = {
154476,
},
["Spawn Broodling"] = {
154479,
},
["Summon Cocoon Spiderling Attack"] = {
154484,
},
["Summon Cocoon Dead Skeleton"] = {
154486,
},
["Launch Frostfire Finale Scenario"] = {
154487,
},
["Cornes transperçantes"] = {
154489,
},
["Spawn Ghosts Visual"] = {
154494,
},
["Puits d’âme"] = {
154507,
154509,
154510,
167291,
167296,
167305,
308427,
335542,
},
["Pâtée toxique"] = {
154508,
},
["Puits d’âme (invocation)"] = {
154512,
},
["Faucheur d’âme"] = {
154514,
343294,
343295,
362771,
362772,
362773,
362774,
362775,
362777,
448229,
459495,
459496,
469180,
1241521,
},
["Champignon"] = {
154515,
154517,
154595,
179123,
179125,
1222409,
1327493,
1327496,
1327497,
},
["Champignons sangsues"] = {
154519,
},
["Râle de la mort"] = {
154522,
154523,
154533,
},
["Plier la volonté"] = {
154527,
},
["Spores sangsues"] = {
154536,
154541,
},
["Debug - Garrison - Create Townie, Guard"] = {
154539,
},
["Boulot, boulot"] = {
154542,
},
["Terreur glapissante"] = {
154543,
},
["Debug - Garrison - Create Object, Guardpost - Brazier"] = {
154544,
},
["Debug - Garrison - Spellbar - Objects - Guards"] = {
154545,
},
["Debug - Garrison - Face Your Direction, unit Target"] = {
154551,
},
["Debug - Garrison - Face Your Direction, object Target"] = {
154553,
},
["Tir de canon à mitraille"] = {
154556,
154557,
155263,
155264,
162710,
162711,
},
["Summon Client-Side Scene: Orc Boat to Wor’gol"] = {
154558,
},
["Croissance de champignon"] = {
154560,
154561,
174532,
174533,
174534,
178951,
},
["Weezer Ability Timer"] = {
154564,
},
["Brise-garde"] = {
154568,
154585,
154589,
154596,
154597,
154598,
},
["Champignon explosif"] = {
154571,
163777,
163796,
163813,
163815,
332946,
1222654,
1222661,
},
["Soul Reaper Visual"] = {
154572,
},
["Invocation de Thrall, Drek’thar et Oreille-Dressée"] = {
154573,
},
["Debug - Garrison - Create Townie, Vendor"] = {
154574,
},
["Debug - Garrison - Create Bunny, Vendor"] = {
154578,
},
["Debug - Garrison - Remove Bunny"] = {
154579,
},
["Debug - Garrison - Remove Bunny, 5"] = {
154580,
},
["Launch Quest The Spider's Venom"] = {
154581,
},
["Debug - Garrison - Create Bunny, Gather Cats"] = {
154582,
},
["Debug - Garrison - Spellbar - Bunnies"] = {
154583,
},
["Debug - Garrison - Push Advert - Catnip"] = {
154586,
},
["Annulation de l’invocation de Thrall, Drek’thar et Oreille-Dressée"] = {
154587,
},
["Debug - Garrison - Spellbar - Adverts"] = {
154590,
},
["Portail de Kilrogg"] = {
154591,
},
["Piece of Cake Abandon Aura"] = {
154593,
},
["Riches to Rags"] = {
154599,
},
["Energize Periodic"] = {
154607,
},
["Summon Vehicle"] = {
154609,
283563,
},
["Summon Illona Vehicle"] = {
154610,
},
["Biospores"] = {
154611,
},
["Secrets du champignon"] = {
154614,
},
["Éclatement"] = {
154617,
},
["Aura d’arrêt d’invocation de Drek’Thar"] = {
154619,
},
["General Trigger 21 (Target Self and Summons)"] = {
154620,
},
["Plein de spores"] = {
154621,
},
["Ping Leafreader"] = {
154622,
},
["Guérison du Vide"] = {
154623,
165031,
175809,
},
["Lancer de pièces détachées"] = {
154624,
},
["Debug - Garrison - Align Facing with Closest Garrison Bunny"] = {
154627,
},
["Manger la spore"] = {
154629,
},
["Gavé de spores"] = {
154630,
},
["Frappe massive"] = {
154632,
},
["Play Scene: Ga’nar Arrives at Beach"] = {
154634,
},
["Invocation d’Oreille-Dressée"] = {
154637,
154638,
156207,
},
["SmeltCraft Scene"] = {
154640,
},
["Invocation de renforts de Fer"] = {
154643,
154644,
154645,
},
["Debug - Garrison - Populate, Increase"] = {
154649,
},
["Invocation de Drek’Thar et Thrall"] = {
154650,
},
["Debug - Garrison - Population, Remove People"] = {
154653,
},
["SmeltCraft - Ping"] = {
154654,
},
["Activation de la tourelle"] = {
154659,
165401,
},
["Sombre prophétie"] = {
154660,
154687,
154689,
154690,
154691,
154692,
154716,
347106,
461126,
461128,
},
["Placer une mine"] = {
154664,
},
["Update Player Phase/Auras After 0.5 Sec"] = {
154665,
},
["Invocation d’une caravane"] = {
154666,
286221,
},
["Sujet : fabricante d’armes Na’shra"] = {
154672,
},
["Invocation de Durotan et Thrall"] = {
154673,
},
["Invocation d’un gisement d’ectofer"] = {
154675,
},
["Invocation d’un filon de trillium"] = {
154676,
},
["Invocation d’un gisement d’acier vivant"] = {
154677,
},
["Dust Cosmetic"] = {
154678,
},
["Dodu"] = {
154685,
},
["Scénario du pic Rochenoire"] = {
154686,
},
["Debug - Garrison - Noodle Cart"] = {
154688,
},
["Debug - Garrison - Create Bunny, Noodle Cart"] = {
154693,
},
["Cogn’Baff compresseur"] = {
154694,
},
["Cogn’Baff excavatueur"] = {
154696,
},
["Cogn’Baff à canon"] = {
154697,
},
["Cogn’Baff mortier"] = {
154698,
},
["Cogn’Baff lance-flammes"] = {
154699,
},
["Création d’une chariotte-inferno"] = {
154701,
},
["Debug - Garrison - Create Bunny, Noodle Cart Vendor Station"] = {
154714,
},
["Debug - Garrison - Noodle Cart, Loiter Bunny"] = {
154717,
},
["Arm Tuurem Refugees: Interaction Spell"] = {
154721,
},
["Armé"] = {
154722,
165949,
179670,
192444,
196769,
265491,
267489,
278786,
291557,
350079,
1294731,
1294843,
},
["Geyser d’âmes"] = {
154724,
154727,
154737,
154739,
},
["Debug - Garrison - Push Advert to Self - Vendor"] = {
154726,
},
["Marteau du gardien"] = {
154729,
154730,
154738,
154740,
154741,
154773,
154775,
154852,
},
["Debug - Garrison - Cooking Noodle Cart - Tier 3 - 10p Spawn"] = {
154732,
},
["Rituel de destruction"] = {
154733,
154734,
154735,
154805,
154822,
154823,
154974,
171717,
},
["Acuité arcanique"] = {
154742,
},
["Muscles"] = {
154743,
},
["Toucher d’Elune"] = {
154748,
},
["Fracasse-sol"] = {
154749,
154757,
154764,
},
["Debug - Garrison - Visual - Eating Noodles"] = {
154750,
},
["Soul Geyser Visual"] = {
154751,
},
["Visuel de Geyser d’âmes"] = {
154752,
154753,
},
["Kill Credit - Gorgrond - Forgotten Caves - Invite Helga - Kill Credit (JP3)"] = {
154754,
},
["Debug - Garrison - Cloud of Indigestion"] = {
154759,
},
["Esprit des loups de givre"] = {
154760,
},
["Système immunitaire affaibli"] = {
154761,
},
["Invocation d’âme ancienne"] = {
154763,
},
["Invocation de spores"] = {
154765,
},
["La fin du canyon"] = {
154776,
154777,
154778,
154783,
},
["Debug - Garrison - Suppress Advert - Converse"] = {
154779,
},
["Debug - Garrison - Suppress Advert on Self - Converse"] = {
154780,
},
["Souffrance immémoriale"] = {
154781,
},
["Bouclier de Jagahari"] = {
154782,
},
["Invocation de lieur d’esprit"] = {
154784,
},
["Debug - Garrison - Smelting"] = {
154786,
},
["L’heure du fracas"] = {
154787,
},
["Immunité de secours"] = {
154788,
},
["Lieur d’esprit"] = {
154789,
},
["Vague d’âmes"] = {
154790,
154794,
},
["Charme de Jagahari"] = {
154791,
154792,
},
["Animation de furtivité"] = {
154795,
},
["Toucher d’Elune (jour)"] = {
154796,
},
["Toucher d’Elune (nuit)"] = {
154797,
},
["Kill Credit - Gorgrond - Forgotten Caves - Invite Greblin - Kill Credit (JP3)"] = {
154804,
},
["Sel de Fonderoc"] = {
154807,
},
["Invocation de vigne"] = {
154810,
},
["Chevaucher la vigne"] = {
154812,
},
["Invocation d’un lotus givré"] = {
154816,
},
["State Applicator"] = {
154818,
},
["Test Interact Spell"] = {
154819,
},
["Bombe de spores"] = {
154824,
154825,
154826,
231456,
231463,
231465,
231466,
231468,
},
["Rugissement d’intimidation"] = {
154827,
165904,
165906,
166170,
166171,
166173,
175414,
222900,
223914,
285825,
312978,
},
["Vigne curative"] = {
154829,
154830,
},
["Gol’kosh Cosmetic Sustain Aura"] = {
154832,
},
["Lancer le charme"] = {
154833,
},
["Scinder l’âme"] = {
154834,
224364,
224373,
},
["Scission d’âme"] = {
154835,
322557,
340707,
1306147,
},
["Vague d’esprit"] = {
154836,
1305638,
},
["Déchaînement d’âmes"] = {
154837,
154839,
},
["Meute de rats"] = {
154838,
230240,
270208,
},
["Stase du Vide"] = {
154840,
160633,
174223,
251353,
251354,
1288128,
1291511,
},
["Capture Point - Defending"] = {
154847,
},
["Debug - Garrison - Visual - Fishing"] = {
154848,
},
["Debug - Garrison - Create Object, Fishing Bucket"] = {
154861,
},
["Invocation de cadavres"] = {
154862,
155461,
},
["Debug - Garrison - Target Says - Guard 01b"] = {
154869,
},
["Award - Frightened Volen"] = {
154871,
},
["Send Durotan Cheer Event"] = {
154872,
},
["Art divinatoire"] = {
154873,
1227628,
},
["Vérifier le caveau"] = {
154874,
154877,
154878,
154879,
},
["Play 'Crystal Assignments' Event"] = {
154875,
},
["Play Client-Side Scene: Orcs Wor’gol to Bladespire"] = {
154881,
},
["Administrer l’antidote"] = {
154883,
154888,
269938,
1216539,
1256543,
1256557,
1282267,
},
["Recalibrage du mécanisme de visée"] = {
154886,
},
["Frappe sautée"] = {
154889,
154891,
},
["Debug - Garrison - Create Object, Tombstone"] = {
154893,
},
["Protocoles de sécurité"] = {
154894,
},
["Invocation de Velen"] = {
154895,
155892,
155906,
155915,
155955,
158760,
241568,
244641,
245499,
},
["Huremère Kuu’rat"] = {
154897,
},
["Cacophonie du tonnerre"] = {
154899,
},
["Debug - Garrison - Create Object, Look at Me Object"] = {
154902,
},
["Hologramme d’Argus"] = {
154903,
},
["Fury of Frostfire: Summon Conversation Stalker"] = {
154905,
},
["Plaque d’armure"] = {
154907,
297166,
342849,
},
["Invocation d’expert de Kil’jaeden"] = {
154908,
},
["Invocation de l’expert de Velen"] = {
154909,
},
["Invocation de l’expert des Naaru"] = {
154910,
},
["Invocation de l’expert des crash"] = {
154911,
},
["Invocation de l’expert d’Argus"] = {
154912,
},
["Fureur de Ga’nar"] = {
154913,
},
["Entaille de lave"] = {
154914,
154915,
155297,
155314,
155318,
155357,
247084,
372027,
},
["Création de prisme de défense"] = {
154917,
154918,
},
["Invocation d’une Porte des ténèbres miniature"] = {
154919,
},
["Aura d’âme"] = {
154920,
351471,
},
["Pacte de vie"] = {
154923,
154924,
159308,
159309,
159317,
159320,
159353,
},
["Invocation d’un familier de Pacte de vie"] = {
154926,
},
["Pacte de vie : Sacrifice"] = {
154927,
159310,
},
["Tempête ténébreuse"] = {
154928,
154929,
154930,
154931,
},
["Torrent de lave"] = {
154932,
154938,
155402,
155847,
155849,
155852,
155890,
400953,
400954,
412046,
412047,
423406,
423410,
423411,
},
["Play Scene"] = {
154933,
155901,
156867,
157598,
157747,
158199,
158286,
158380,
158597,
158614,
159081,
159323,
159341,
159342,
159343,
159352,
159376,
161174,
161175,
161758,
161759,
161760,
161762,
162060,
163413,
166523,
166524,
167257,
169788,
170312,
172784,
178459,
187864,
207842,
213175,
218317,
219979,
229649,
229969,
239255,
239285,
241681,
283670,
289340,
289341,
289342,
289343,
289345,
289346,
357162,
357292,
},
["Tracking Quest Complete - Aklana Rescue"] = {
154937,
},
["Debug - Garrison - Populate, Plateau - Infirmary"] = {
154939,
},
["Debug - Garrison - Populate, Plateau - Blacksmith"] = {
154940,
},
["Play 'Moonbeam' Event"] = {
154941,
},
["Run In"] = {
154944,
},
["Apply Area Trigger"] = {
154945,
},
["Etat du sans-âme"] = {
154947,
},
["Clouer au sol"] = {
154951,
154956,
155365,
155376,
210394,
210395,
210396,
210400,
210416,
210426,
210444,
210700,
210704,
},
["Debug - Garrison - Create Object, Event - Danger - Hide"] = {
154957,
},
["Invocation de cristal d’âme"] = {
154958,
},
["Ventemânes"] = {
154967,
154971,
154973,
154976,
},
["Soul Recovery"] = {
154972,
},
["Debug - Garrison - Event - Danger - Headless Horseman"] = {
154977,
},
["Debug - Garrison - Event - Danger - Destroy Hiding Spots"] = {
154978,
},
["Ner'zhul's Ritual"] = {
154979,
154985,
154995,
},
["Souffle infernal"] = {
154988,
154989,
154991,
154997,
154998,
155026,
392284,
},
["Fauchage"] = {
154992,
155734,
184476,
184478,
184479,
184558,
184632,
184635,
184652,
247492,
259848,
264755,
337392,
337576,
342559,
345447,
345448,
403730,
434412,
1220859,
1223815,
1223830,
1223832,
1223838,
1223839,
1223840,
1223870,
1225823,
1226019,
1226731,
1228053,
1228055,
1228056,
1261679,
1295749,
1301136,
1301137,
1301138,
1301139,
1301140,
1311839,
1311840,
1311841,
},
["Flammes enveloppantes"] = {
154996,
155025,
155029,
155031,
155056,
179737,
},
["Invocation d’Ormus"] = {
155001,
},
["Invocation de rédemption"] = {
155002,
250859,
},
["Déchirer l’âme"] = {
155008,
183132,
216387,
216391,
224541,
224542,
},
["Torrent d’ombre"] = {
155014,
155015,
155016,
155018,
},
["Skull Eater Cosmetic"] = {
155021,
},
["Chaînes d’asservissement"] = {
155024,
},
["Crocs brûlants"] = {
155028,
411730,
},
["Chair brûlée"] = {
155030,
318565,
408204,
},
["Griffes monstrueuses"] = {
155032,
},
["Balayage monstrueux"] = {
155033,
283091,
},
["Frostfire Finale Scenario - Attack Boss"] = {
155034,
},
["Invocation d’Orac"] = {
155035,
},
["Bombe d’âme"] = {
155036,
260227,
346592,
346593,
346594,
346596,
346597,
346598,
346622,
346623,
},
["Déverrouillage de coffre"] = {
155038,
168128,
170675,
356265,
411436,
},
["Pouvoir de fortification"] = {
155040,
158012,
},
["Cor de guerre du maître de l’arène"] = {
155042,
155043,
},
["Debug - Garrison - Push Advert to Self - Infirmary Cot"] = {
155044,
},
["Invocation d’un louveteau de givre"] = {
155045,
},
["Sort d’interaction"] = {
155046,
155071,
},
["Cosmetic - Arakkoa Scout Carrying Frostwind Rock A01"] = {
155048,
},
["Charge de gladiateur"] = {
155054,
},
["Flaque de magma"] = {
155057,
164173,
164177,
164189,
215679,
283957,
374545,
374554,
391476,
403103,
403105,
409878,
411701,
411707,
462984,
462985,
},
["Pourfendre et déchirer"] = {
155060,
155061,
155066,
155385,
155515,
155567,
162279,
162283,
162284,
162285,
270979,
1290981,
1290982,
},
["Bloody Explosion Front"] = {
155063,
},
["Raviver la flamme"] = {
155064,
185828,
225814,
253193,
},
["Griffe déchirante"] = {
155065,
},
["Au tapis"] = {
155068,
},
["Souffle calcinant"] = {
155074,
155745,
},
["Propriétaire de fief"] = {
155075,
},
["Gangrefissure"] = {
155076,
228656,
228657,
},
["Coups accablants"] = {
155077,
155078,
},
["Gisement de la mine"] = {
155079,
},
["Tranchoir de la fournaise"] = {
155080,
158953,
},
["Invocation d’une araignée de glace"] = {
155082,
},
["Enlever le collier d’esclave"] = {
155083,
},
["Cosmetic - Sit (Anim Kit)"] = {
155085,
},
["Draenei Camp Explosion (Flag Quest)"] = {
155086,
},
["Play Client-Side Scene: Draenei Camp Explosion (Beach)"] = {
155087,
},
["Palourde géante de Draenor"] = {
155089,
},
["Invocation de la mère de Froufrou"] = {
155090,
},
["Summon Found Pup 001"] = {
155091,
},
["Lame de l’initié"] = {
155092,
},
["Summon Found Pup 002"] = {
155093,
},
["Summon Found Pup 000"] = {
155094,
},
["Gathering"] = {
155095,
},
["Exclamation jaune"] = {
155096,
155098,
196230,
196231,
},
["Rage de gronn"] = {
155097,
155099,
},
["Libération"] = {
155103,
159378,
160606,
178389,
180442,
180444,
182682,
188455,
188462,
189457,
190979,
192217,
192387,
192493,
194321,
195039,
200272,
202595,
207930,
212117,
222387,
222693,
230905,
231196,
233673,
233758,
233792,
234025,
236723,
245621,
247890,
251546,
251744,
252674,
252830,
253096,
253505,
254830,
254869,
254991,
255889,
256330,
257256,
257322,
257991,
258632,
258654,
260624,
261753,
262085,
263850,
264017,
264831,
272857,
276750,
285718,
289185,
291308,
294518,
296317,
297416,
300656,
302375,
302472,
303675,
312914,
315595,
317764,
319761,
327913,
327914,
330821,
332317,
338710,
340096,
341409,
341410,
342127,
345965,
347724,
348919,
352607,
354178,
360445,
362196,
369194,
369389,
369390,
369440,
369914,
370089,
370488,
371064,
372301,
374581,
374888,
374951,
375292,
376242,
385177,
386807,
388558,
400409,
417462,
430638,
430809,
433001,
433596,
440460,
445796,
449497,
453499,
457538,
461070,
461287,
461471,
466282,
468614,
470913,
473832,
474643,
474646,
1222952,
1223090,
1224419,
1234215,
1235167,
1242230,
1254397,
1256761,
1257538,
1259357,
1272843,
1280243,
1287193,
1287647,
1288072,
1290613,
1292525,
1292543,
1313207,
},
["Orage des âmes"] = {
155105,
155106,
155109,
1288806,
1288872,
1288880,
1288896,
1288897,
1288907,
1288939,
1288948,
},
["Bouclier du Néant"] = {
155110,
155113,
156729,
},
["Hologramme personnel"] = {
155111,
162214,
},
["Coup de faux"] = {
155112,
155115,
},
["Debug - Garrison - Fullfill  Need Value: Converse"] = {
155116,
},
["Debug - Garrison - Face Me if Not Sitting"] = {
155120,
},
["Debug - Garrison - Get Sit State"] = {
155121,
},
["Sauver un Volen"] = {
155122,
},
["Volen effrayé sauvé ou tué"] = {
155124,
},
["Climbing Rope Aura"] = {
155125,
},
["Corde d’escalade"] = {
155126,
},
["Chaînes de captivité"] = {
155136,
},
["Play Client-Side Scene: Telescope Orgrim"] = {
155137,
155477,
156010,
156142,
},
["Araignées"] = {
155139,
},
["<Pool Pony>"] = {
155142,
},
["Debug - Garrison - Target Stays in Place, 5 seconds"] = {
155143,
},
["Rafting Visual (Pool Pony)"] = {
155144,
},
["Surpuissance"] = {
155147,
189097,
428064,
},
["Petit bois"] = {
155148,
1254194,
},
["Vide thermique"] = {
155149,
1247729,
1247730,
},
["Debug - Garrison - Face You if Not Sitting"] = {
155151,
},
["Flowerpicker's Mark"] = {
155154,
},
["Déverrouillage de cage à dragonnet"] = {
155155,
},
["Summon Named Frostwolf 001"] = {
155156,
},
["Update Phases/Remove Spirit World Debuff"] = {
155162,
},
["Update Phases"] = {
155164,
284644,
294488,
295441,
295442,
296611,
308985,
308987,
368681,
370256,
},
["Bouclier de terre réactif"] = {
155171,
155173,
156966,
},
["Chargement"] = {
155180,
155181,
365925,
1238250,
1238251,
1238252,
1238256,
1238257,
1238258,
1238259,
},
["Détection de l’invisibilité et du camouflage"] = {
155183,
312398,
363794,
371325,
372149,
412892,
1223119,
1239985,
},
["Cosmetic (Dead)"] = {
155184,
},
["Confinement"] = {
155185,
155265,
155266,
155267,
191905,
191925,
205596,
224182,
259711,
296019,
296023,
304179,
406069,
473270,
1231675,
},
["Cautérisation des blessures"] = {
155186,
240259,
392638,
},
["Hurlement bestial"] = {
155198,
155208,
},
["Engin de suppression"] = {
155203,
},
["Libération de proto-dragon"] = {
155205,
},
["Frappe intimidante"] = {
155206,
},
["Remove Invisibility"] = {
155210,
},
["Invocation d’amalgame sombre"] = {
155212,
155227,
},
["Suicide (No Log, Wood Burst)"] = {
155214,
},
["Destruction de fournitures minières"] = {
155218,
},
["Graines de dissonance"] = {
155219,
155220,
},
["Loup solitaire"] = {
155228,
164273,
295390,
},
["Paume d’avalanche"] = {
155230,
},
["Corruption supprimée"] = {
155231,
155232,
},
["En sommeil"] = {
155233,
160641,
180159,
255700,
305362,
319129,
327456,
335864,
336357,
373634,
384085,
387456,
390297,
426987,
426988,
428042,
442224,
446123,
468790,
1235986,
1246379,
1246822,
},
["Tempête des âmes"] = {
155234,
155258,
155261,
155293,
155303,
155350,
},
["Play Client-Side Scene: Flowerpicker Homage"] = {
155237,
},
["Acier trempé"] = {
155240,
1265800,
},
["Piston gauche"] = {
155243,
},
["Flowerpicker Homage - Talador"] = {
155244,
},
["Flowerpicker Homage - Frostfire Ridge"] = {
155249,
},
["Flowerpicker Homage - Gorgrond"] = {
155250,
},
["Flowerpicker Homage - Nagrand"] = {
155251,
},
["Flowerpicker Homage - Shadowmoon Valley"] = {
155252,
},
["Flowerpicker Homage - Spires of Arak"] = {
155253,
},
["Flowerpicker Homage - Tanaan Jungle"] = {
155254,
},
["Piston droit"] = {
155255,
},
["Invocation de Rakla"] = {
155257,
},
["Attacking While Invisible"] = {
155262,
},
["Esprits de bon augure"] = {
155271,
},
["Hache vengeresse"] = {
155279,
155292,
},
["Barrage de boulets de canon"] = {
155280,
155281,
155282,
155283,
155284,
155295,
155296,
},
["Cœur du fourneau"] = {
155288,
},
["Frappe au sol"] = {
155294,
},
["Corps en feu"] = {
155298,
166401,
194065,
194067,
194068,
194069,
317615,
},
["Kaz Visuals"] = {
155302,
},
["Corps brûlé"] = {
155304,
},
["Award Loot - PvP - Battleground - Winner - Gold"] = {
155306,
},
["Award Loot - PvP - Battleground - Loser - Bronze"] = {
155307,
},
["Placer le détonateur"] = {
155308,
},
["Invocation de Kaz"] = {
155309,
},
["Pierre chamanique : touché par le Feu"] = {
155313,
155315,
},
["NLC Aura Test"] = {
155316,
},
["Touché par le Feu"] = {
155317,
},
["Irrésistible"] = {
155320,
155321,
155823,
173538,
200853,
335522,
352471,
371791,
371890,
},
["Heurt pétrifiant"] = {
155323,
155326,
155798,
},
["Rubble Open Visual"] = {
155324,
},
["Vomissement du feu"] = {
155328,
},
["Pierre chamanique : touché par la Glace"] = {
155333,
155334,
},
["Touché par la Glace"] = {
155335,
},
["Robustesse ogre"] = {
155337,
},
["Détonation de charges explosives"] = {
155338,
},
["Rafales battantes"] = {
155339,
},
["Pierre chamanique : Rafales battantes"] = {
155343,
155344,
},
["Pierre chamanique : robustesse ogre"] = {
155345,
155346,
},
["Bénédiction du loup découverte"] = {
155348,
},
["Torches"] = {
155349,
},
["Esprit du loup découvert"] = {
155351,
},
["Rafales battantes découvertes"] = {
155352,
},
["Robustesse ogre découverte"] = {
155353,
},
["Touché par le Feu découvert"] = {
155354,
},
["Touché par la Glace découvert"] = {
155355,
},
["Chaîne de flammes"] = {
155356,
},
["Draenei Mine Cave-In Dustfall"] = {
155359,
},
["Lancer de fertilisant"] = {
155372,
},
["Soufflets"] = {
155373,
},
["Talador 6.x: JLR - Side Quest - Jorune Mine - Intro Sequence Flag Quest"] = {
155374,
},
["Tir à l’arc"] = {
155381,
266097,
364068,
392232,
392287,
392740,
392741,
1272991,
1295106,
},
["Marque des chasseurs de D’kaan"] = {
155386,
},
["Flacon d’Agilité de Draenor"] = {
155396,
},
["Heurt de tonnelet"] = {
155397,
155398,
155417,
155418,
},
["Cauterization"] = {
155419,
},
["Follow The Tracks: Area Trigger Dummy to D'kaan"] = {
155420,
},
["S’en prendre à une cible autre qu’un tank"] = {
155423,
155603,
},
["General Trigger 77"] = {
155425,
155431,
155434,
275118,
},
["Survey The Battlefield: Play Scene"] = {
155428,
},
["Incineration Chains"] = {
155429,
},
["Incineration Chains - Pull"] = {
155430,
},
["Bateau de Fer"] = {
155439,
},
["Capsule en approche"] = {
155440,
160773,
165666,
179581,
},
["Raffiner une météorite"] = {
155445,
},
["Feuillombre"] = {
155446,
164676,
},
["Défense d’elekk cuirassé"] = {
155447,
},
["Champignon du destin"] = {
155449,
},
["Invocation de feux"] = {
155453,
},
["Fureur de la Montagne"] = {
155454,
155456,
155457,
155656,
},
["Incineration Chains - Explosion"] = {
155455,
},
["Ruse du loup"] = {
155458,
155565,
},
["Esprit du rylak"] = {
155459,
},
["Fureur de l’elekk"] = {
155460,
163247,
},
["Cœur du sabot-fourchu"] = {
155462,
},
["Profanateur"] = {
155463,
237683,
},
["Into the Boneslag: Abandon"] = {
155464,
},
["After Them!: Abandon"] = {
155465,
},
["Soul Ignition"] = {
155469,
155470,
155472,
},
["Generic - Summons Transfer Threat to Demon Creator"] = {
155473,
},
["Sawpeggio OLD"] = {
155478,
155479,
155483,
},
["Ride Dethroller - Teleport"] = {
155481,
},
["Chevaucher Roule-mort"] = {
155482,
},
["Ecureuil bouilli par le Vide"] = {
155485,
},
["Scie sauteuse"] = {
155490,
155491,
},
["Exposition d’Orgrim"] = {
155495,
},
["Give 99 Mana"] = {
155496,
},
["Shrapnel surchauffé"] = {
155497,
155499,
155500,
155501,
155502,
155503,
},
["Sérum de récupération"] = {
155498,
161203,
188938,
326376,
326377,
},
["Rayon affaiblissant"] = {
155504,
155505,
364030,
369983,
},
["Fêle-côtes"] = {
155510,
},
["Marteleur d’os"] = {
155513,
},
["Generic - 2H Melee Instakill"] = {
155516,
},
["Combattre Orgrim"] = {
155533,
},
["Régénération de la rage"] = {
155534,
173204,
},
["The Iron Front: Flavor Area Trigger Summon Iron Front Survivor"] = {
155535,
},
["Generic - Timer Aura - 2 Seconds"] = {
155536,
},
["Saccage destructeur"] = {
155539,
240928,
240948,
240951,
},
["Tremblement de monde"] = {
155540,
},
["Vindicator Maraad: Dummy Attack w/Knockback"] = {
155544,
},
["Émanations noires"] = {
155545,
},
["Iron Horde Raider: Maraad's Attackers Attack"] = {
155546,
},
["Armure améliorée de Ketya"] = {
155551,
},
["Prévention contre le spam"] = {
155552,
},
["Désactiver le déchiqueteur de Fer"] = {
155553,
},
["Clickable Box"] = {
155554,
},
["Orgrim Fight Phase"] = {
155559,
},
["Chaînes d’Orgrim"] = {
155560,
},
["Failure Aura"] = {
155562,
167451,
},
["Bastion Rise: Client-Side Incoming Event to Maraad"] = {
155566,
},
["Invocation de loup de braise"] = {
155570,
},
["Bondir hors de la lave"] = {
155571,
},
["Attaque d’Yrel"] = {
155573,
},
["Yrel Aura"] = {
155574,
},
["Gardien d’Elune"] = {
155578,
213680,
},
["Inspiration lunaire"] = {
155580,
155627,
},
["Voile de l’ombre"] = {
155586,
221696,
274634,
459292,
},
["Esclave du Vide"] = {
155591,
},
["Flame Vault"] = {
155596,
},
["The Ascent - Clean up (self)"] = {
155602,
},
["Infusion de flammes"] = {
155604,
155650,
155653,
155657,
341399,
341401,
},
["Flame Vault - Effects"] = {
155608,
},
["Cosmetic Lava"] = {
155609,
},
["Braises chercheuses"] = {
155610,
155611,
},
["Fire Trap - Effect"] = {
155626,
},
["Cosmetic - Camouflage State"] = {
155632,
},
["Enflammé"] = {
155634,
155635,
156604,
163130,
166668,
166670,
170511,
171406,
175594,
188045,
192433,
205029,
215663,
223134,
231910,
232399,
232573,
232637,
240191,
240262,
241094,
244473,
248815,
253012,
254388,
282051,
413488,
},
["Esprit de rage"] = {
155636,
},
["Détruire la barrière"] = {
155637,
},
["Cosmetic Explosion"] = {
155638,
},
["Abandon Quest"] = {
155639,
155642,
155660,
156518,
159117,
159154,
159370,
161170,
162396,
163396,
163406,
163449,
164486,
166525,
168936,
169602,
172137,
178400,
183836,
185793,
186014,
186149,
186171,
188430,
188826,
199206,
204329,
204759,
204761,
204796,
204797,
204798,
204799,
204800,
204801,
205469,
205539,
206142,
206719,
206806,
206975,
206976,
207214,
230896,
231076,
231077,
231078,
231079,
231080,
231081,
231082,
231083,
231084,
231085,
231087,
231088,
231091,
231092,
231095,
231096,
231097,
231098,
231099,
231101,
231102,
231103,
231105,
231106,
231107,
231108,
231109,
231110,
231111,
231113,
231116,
231117,
231118,
231119,
231120,
231121,
231122,
231123,
231125,
231126,
231131,
231132,
231134,
231135,
231138,
231139,
231140,
231141,
231148,
231149,
240390,
241284,
243577,
251331,
251534,
251535,
358285,
},
["Durotan Enters Stonemaul"] = {
155640,
},
["Mouches à elekk"] = {
155645,
},
["NPC Reaction"] = {
155647,
},
["Accolade virile"] = {
155649,
155695,
155842,
155844,
155845,
},
["Armer"] = {
155652,
165943,
165946,
167920,
169448,
169449,
171934,
237764,
265138,
269295,
348276,
348524,
},
["Générateur de rage"] = {
155654,
},
["Red CTF Flag Visual"] = {
155655,
},
["Libérer l’esclave"] = {
155666,
},
["Debug - Garrison - Create Object, Wanted Poster"] = {
155667,
},
["Châtiment destructeur"] = {
155673,
169158,
280155,
},
["Germination"] = {
155675,
173138,
173146,
173152,
210861,
210866,
210971,
210974,
212174,
212175,
388796,
388797,
388798,
388799,
419697,
419710,
419724,
419732,
419759,
419797,
419803,
419863,
419894,
419895,
1256732,
1256734,
1256739,
1256741,
1256743,
1256750,
1256751,
1256753,
1256754,
1256759,
},
["Generic Mount-Pet Love Trigger"] = {
155676,
190368,
230419,
230420,
230421,
230422,
241120,
241135,
241137,
241138,
241143,
},
["Replace Death with Drown"] = {
155677,
},
["Rugissement disloquant"] = {
155681,
155691,
155703,
155727,
155730,
155735,
155742,
157960,
157967,
157968,
157969,
157970,
158855,
158856,
158857,
158860,
158862,
158864,
158923,
158924,
170170,
170173,
},
["enchant gloves - test"] = {
155692,
},
["Déclencheur de zone de l’étoile de Fer"] = {
155693,
},
["Lancer le scénario final de la Horde de Fer de Talador"] = {
155696,
},
["Enchaîner Orgrim"] = {
155698,
},
["Ensemencer la terre"] = {
155699,
},
["Target Vehicle"] = {
155702,
},
["Lame rebondissante"] = {
155705,
155711,
284263,
285028,
285047,
285050,
285055,
285056,
285058,
285134,
},
["We Need Three Things: Black Powder Trail - Scene Aura"] = {
155717,
},
["Débarquement de train"] = {
155719,
156164,
163827,
},
["Cyclone fer-noir"] = {
155720,
155721,
155728,
166149,
},
["Noyau de magma"] = {
155723,
},
["Capture Orgrim"] = {
155724,
},
["Tuurem Explosion (Flag Quest)"] = {
155725,
},
["Play Client-Side Scene: Tuurem Explosion"] = {
155726,
},
["Saut de noyau de magma"] = {
155732,
},
["Bassin de scories"] = {
155738,
155743,
163532,
},
["Corbeau de l’effroi"] = {
155741,
},
["Cristal apogide chargé"] = {
155744,
},
["Bébé corbeau de l’effroi"] = {
155748,
},
["General Trigger 45 (Target Self and Summons)"] = {
155749,
},
["Cancel Summon Functional Iron Shredder"] = {
155750,
},
["Magma primordial"] = {
155754,
},
["Charge apogide"] = {
155755,
},
["Khadgar and Durotan Conversation"] = {
155761,
},
["Explosion de lave ancienne"] = {
155763,
},
["Invocation d’âme"] = {
155768,
196053,
196073,
306214,
306236,
306243,
310409,
310410,
318327,
},
["Give 49 Mana"] = {
155770,
},
["Création d’engin de suppression"] = {
155771,
},
["Debug - Garrison - NPC Takes Break - Current Target"] = {
155775,
},
["Invocation de loups de braise"] = {
155776,
},
["Récupération (Germination)"] = {
155777,
419205,
},
["Wildlife Self Fear"] = {
155778,
},
["Gueule noire"] = {
155779,
155781,
197383,
},
["Debug - Garrison - NPC Takes Break - Self Target"] = {
155780,
},
["Maîtrise : Gardien de la nature"] = {
155783,
159195,
},
["Self Destruction: Trigger Scene Advance"] = {
155787,
},
["Geyser de lave"] = {
155789,
155792,
216373,
216385,
216407,
402985,
403365,
403367,
},
["Célérité tranchante"] = {
155794,
155830,
155840,
155841,
155843,
160796,
173878,
173879,
},
["Invocation d’éclats de scories"] = {
155799,
155800,
},
["Debug - Garrison - Push Need - 1-Shot, Despawn"] = {
155801,
},
["Debug - Garrison - Push Need - 1-Shot, Comfort"] = {
155806,
},
["Invocation de Kaduz"] = {
155808,
},
["Lancer l’analyse des données"] = {
155811,
},
["Transition: Kaz leaving Stonemaul"] = {
155812,
},
["See Torture"] = {
155813,
},
["Recrutement de Fer"] = {
155817,
},
["Inflammations brûlantes"] = {
155818,
159182,
161813,
161823,
456782,
},
["Faim irrépressible"] = {
155819,
165127,
},
["Éclats de scories"] = {
155821,
},
["Dummy Consume Blackrock Spell"] = {
155822,
},
["Visions du Vide"] = {
155825,
155828,
155829,
155831,
},
["Versatilité"] = {
155826,
162276,
},
["Poils hérissés"] = {
155835,
204031,
362723,
362725,
},
["Petite étoile de Fer"] = {
155838,
},
["Victimes du feu"] = {
155839,
},
["Bannissement de Samaara"] = {
155846,
},
["Invocation de Kyresh"] = {
155851,
},
["Casque de plongée en peau de grenouille"] = {
155853,
},
["Augmentation du niveau de chaleur"] = {
155855,
},
["Création de minerai rochenoire"] = {
155856,
155857,
155859,
},
["Consommer le minerai rochenoire"] = {
155862,
},
["Borisari Quest Accept"] = {
155863,
},
["Prototype de grenade à impulsion"] = {
155864,
165190,
165191,
165194,
165195,
165206,
},
["Tourbillon ravageur"] = {
155865,
206851,
219114,
},
["Velen's Staff - PH MODEL"] = {
155867,
},
["Invocation du bâton de Velen"] = {
155871,
155896,
155904,
155914,
241612,
},
["Meeting Request: Summon Cosmetic Slavemaster Ok'mok"] = {
155874,
},
["Loot Sparkles"] = {
155876,
},
["Lys des ténèbres"] = {
155877,
},
["Invocation de l’image de Velen"] = {
155880,
},
["RKS Dummy Effect Periodic Aura A"] = {
155882,
},
["RKS Dummy Effect Periodic Aura B"] = {
155883,
},
["RKS Dummy Effect Periodic Aura C"] = {
155884,
},
["Sabotage War Machine 02 - Dummy"] = {
155886,
},
["Recharge de Velen"] = {
155891,
},
["No NPC Damage Below Override Points%"] = {
155893,
352930,
},
["Invocation de Maraad"] = {
155894,
155941,
161665,
164797,
165800,
172898,
178326,
},
["Collision sismique"] = {
155897,
},
["Roulade furieuse"] = {
155898,
155900,
174183,
},
["Expulser la scorie instable"] = {
155907,
155908,
155916,
},
["Explosion de scorie instable"] = {
155910,
155923,
},
["Arcanes surpuissantes"] = {
155911,
177603,
241460,
241462,
},
["Allow Molten Torrent Cast"] = {
155912,
},
["Mine de proximité de la Horde de Fer"] = {
155918,
155919,
},
["Faire flamber"] = {
155921,
168615,
168616,
168617,
168648,
175903,
175904,
185835,
221397,
221399,
225815,
252585,
432440,
432442,
432450,
433362,
444016,
444017,
445740,
},
["Chaînes lacérantes"] = {
155928,
},
["Wind Ramp B"] = {
155929,
},
["Launch Quest - The Iron March"] = {
155931,
},
["The Prototype: Summon Hansel Actor"] = {
155933,
},
["Finale Cinematic"] = {
155940,
176892,
177097,
177100,
177106,
177107,
},
["Limbflayer Stabbing Scenes"] = {
155944,
},
["Darkness Falls Completion"] = {
155953,
},
["Darkness Falls Completion Event"] = {
155954,
},
["État sacré de Velen"] = {
155958,
},
["Wind Ramp C"] = {
155964,
},
["Wind Ramp D"] = {
155965,
},
["Wind Ramp E"] = {
155966,
},
["Wind Ramp L"] = {
155968,
},
["Wind Ramp M"] = {
155969,
},
["Wind Ramp R"] = {
155970,
},
["Wind Ramp T"] = {
155971,
},
["La coulée de Fer : explosion de baril de poudre"] = {
155973,
},
["Debug - Garrison - Population, Remove People and Props"] = {
155975,
},
["Summon Thaelin Suit Transition"] = {
155979,
},
["To the Garrison - Clean Up"] = {
155980,
},
["Summon Suit Transition"] = {
155981,
},
["Summon Suit Guardian"] = {
155982,
},
["Spear Arm Visual"] = {
155983,
},
["Caisse ouverte"] = {
155986,
},
["Maintain Summon: The Suit Guardian"] = {
155988,
},
["Frappe fracassante"] = {
155992,
158053,
159142,
165944,
168766,
301135,
301145,
301146,
301148,
301150,
301156,
302964,
343911,
408969,
408972,
408973,
1218457,
},
["Gardien de l’Étoile noire"] = {
155993,
},
["Plaques brûlantes"] = {
155994,
161570,
162538,
162545,
},
["Presses oblitératrices"] = {
155995,
158139,
160143,
160346,
160578,
160718,
174826,
178334,
},
["Créer un échantillon de poudre"] = {
155999,
},
["Harpon à chaîne"] = {
156005,
},
["Give Boss Kill Credit"] = {
156014,
},
["Regard déchirant"] = {
156015,
156017,
},
["Ruptering Gaze Cosmetic"] = {
156019,
158242,
},
["Création de fief : Alliance, vallée d’Ombrelune"] = {
156020,
},
["Lumière d’Ata’luur"] = {
156021,
},
["Triple balayage"] = {
156022,
156023,
156027,
},
["Lancer de bombes à scories"] = {
156030,
156031,
156033,
156034,
156991,
156996,
156997,
156998,
156999,
159179,
},
["Bombe à scories"] = {
156032,
156035,
156036,
156037,
156044,
156053,
156057,
157015,
176133,
},
["Lâcher le marteau"] = {
156038,
156039,
156040,
},
["Appel des ombres"] = {
156041,
156048,
207816,
331993,
},
["Scorisé"] = {
156047,
156420,
156548,
157018,
157322,
},
["Give Item - Barbed Thunderlord Spear"] = {
156049,
},
["Fragmenteur de projectile d’Orguignard"] = {
156050,
156055,
162202,
},
["Cosmetic - Dark Portal"] = {
156051,
},
["Oglethorpe's Missile Splitter (DND)"] = {
156052,
},
["Cosmetic - Shadow Beam - Duskfall Island"] = {
156054,
},
["Trou à scories"] = {
156056,
156065,
157021,
},
["Coup de pied brutal"] = {
156058,
176194,
176688,
319167,
},
["Megawatt Filament (DND)"] = {
156059,
},
["Filament de mégawatt"] = {
156060,
156061,
162203,
},
["Flacon d’Agilité supérieure draenique"] = {
156064,
156569,
},
["Flacon de polyvalence de Draenor"] = {
156067,
156072,
},
["Flacon de hâte de Draenor"] = {
156069,
},
["Flacon d’Intelligence draenique"] = {
156070,
156563,
},
["Flacon de Force draenique"] = {
156071,
156564,
},
["Flacon d’Agilité draenique"] = {
156073,
156561,
},
["Flacon d’armure de Draenor"] = {
156074,
156567,
162289,
},
["Solution éclair de Thaelin"] = {
156075,
},
["You Can Summon Thaelin's Quick Fix"] = {
156076,
177844,
},
["Flacon d’Endurance draenique"] = {
156077,
156568,
},
["Flacon de hâte supérieure de Draenor"] = {
156078,
},
["Flacon d’Intelligence supérieure draenique"] = {
156079,
156571,
},
["Flacon de Force supérieure draenique"] = {
156080,
156572,
},
["Flacon de polyvalence supérieure de Draenor"] = {
156081,
},
["Flacon d’Esprit supérieur de Draenor"] = {
156082,
},
["UNUSED"] = {
156083,
156481,
156562,
156565,
156566,
156570,
156573,
156574,
156575,
156583,
160961,
160967,
160976,
160980,
160985,
160988,
163345,
163521,
255613,
281918,
296929,
311807,
316282,
316284,
316289,
316290,
316293,
316294,
316430,
316431,
322558,
336831,
1239280,
1239686,
},
["Flacon d’Endurance draenique supérieure"] = {
156084,
156576,
},
["Rituel des Ango’rosh"] = {
156087,
},
["Invocation de grimoire de lien"] = {
156092,
},
["Explosion de bombe de goudron"] = {
156101,
157004,
},
["Invocation de grimoire ango’rosh"] = {
156102,
},
["Lancer transperçant"] = {
156107,
156110,
156111,
156141,
168269,
168273,
168274,
175013,
},
["Bogue de spore gazeuse"] = {
156108,
},
["Ombres convulsives"] = {
156109,
156112,
156214,
176874,
216106,
216107,
},
["Cosmetic - Red Beam"] = {
156117,
},
["Leash Aura"] = {
156118,
},
["Spores gazeuses"] = {
156119,
156133,
156159,
},
["Invocation d’esprit ogre"] = {
156121,
},
["Cosmetic - Blue Beam"] = {
156124,
},
["Crochet à viande"] = {
156125,
156127,
221226,
221231,
221232,
221239,
221462,
221463,
248148,
248151,
257340,
257342,
257348,
257354,
257367,
257394,
257405,
257431,
257434,
275107,
279370,
282065,
301820,
320208,
320314,
320317,
321102,
322548,
322560,
322681,
327028,
327041,
327088,
327461,
327463,
327952,
334606,
454544,
},
["Réducteur de monde"] = {
156132,
162206,
},
["Le Fendoir"] = {
156143,
156147,
},
["Submerged + 30% Grow"] = {
156145,
},
["Liane sauvage"] = {
156148,
156149,
},
["Pensées fluides"] = {
156150,
},
["L’Attendrisseur"] = {
156151,
},
["Blessures hémorragiques"] = {
156152,
156153,
158341,
194051,
194052,
},
["Puissance d’Ango’rosh"] = {
156154,
},
["[DND] Shadowy Ghost Visual - Custom Talador"] = {
156155,
},
["Forcer la réaction"] = {
156161,
177138,
268484,
273393,
398826,
},
["Khadgar and Maraad Conversation"] = {
156166,
},
["Brûler des cadavres"] = {
156167,
156168,
160852,
},
["Scenario Queue/Kill Credit: Speak to Khadgar"] = {
156169,
},
["Rochenoire nauséeux"] = {
156177,
156179,
156186,
156203,
},
["Debug - Garrison - Create Object, Lumberjack, wood"] = {
156183,
},
["Invocation de contrôleur de vestiges"] = {
156188,
},
["Trouver la bête"] = {
156190,
},
["Cosmetic - Large Fire 6FX"] = {
156191,
},
["Charger la bête"] = {
156192,
},
["Invocation de vestiges"] = {
156193,
},
["Cosmetic - Large Fire 6FX 2.00"] = {
156196,
},
["Debug - Garrison - Port to Target"] = {
156200,
},
["Shadowy Ghost Cosmetic Spawn Spell Blue"] = {
156204,
},
["Invocation de Croc-Blanc"] = {
156205,
},
["Invocation d’un traqueur nocturne"] = {
156206,
},
["Ombre persistante"] = {
156210,
156218,
382524,
385960,
386081,
453984,
},
["Rune active"] = {
156219,
426323,
426330,
},
["Debug - Garrison - Create Townie, Lumberjack"] = {
156221,
},
["Damaged Tanked Cosmetic"] = {
156224,
},
["Char endommagé"] = {
156226,
156227,
156229,
156230,
156231,
156232,
158002,
},
["Colère des Arcanes"] = {
156234,
156238,
156239,
160369,
160370,
163968,
178419,
302270,
},
["Prefight Cosmetic Boss Aura"] = {
156237,
},
["Torrent d’acide"] = {
156240,
156243,
156297,
156300,
156309,
156324,
160465,
},
["Prefight Cosmetics - Stalker Periodic Aura - MRN"] = {
156255,
},
["Char boum"] = {
156260,
},
["Effet d’écran"] = {
156262,
210528,
213294,
325311,
346007,
367709,
369625,
},
["Update Phases and Zone Auras"] = {
156263,
},
["Boum le baril explosif"] = {
156265,
},
["Ore Visual"] = {
156268,
347296,
347297,
347583,
347586,
347587,
347590,
347592,
},
["Collision de minerai"] = {
156269,
347298,
347352,
347582,
347585,
347588,
347589,
347591,
},
["Remontrances"] = {
156274,
164684,
},
["Réprimandé"] = {
156281,
166385,
},
["Lancer de champion"] = {
156284,
},
["Nettoyage"] = {
156286,
168871,
172096,
172136,
179540,
179544,
179702,
179788,
179973,
180099,
188754,
238407,
262271,
269743,
291565,
298819,
299311,
299462,
303509,
333830,
334976,
343513,
344584,
344585,
345354,
347752,
355046,
363040,
363177,
372531,
392342,
404056,
406949,
406951,
412220,
418032,
419747,
420363,
430976,
445071,
446761,
459442,
467219,
1218466,
1240460,
1248676,
1250159,
1271602,
},
["Chest-Bump NPC"] = {
156298,
156299,
},
["Mortier rochenoire"] = {
156301,
160963,
161258,
163541,
163544,
163550,
163741,
166084,
176116,
},
["Pétoire à mitraille"] = {
156303,
160943,
166675,
166676,
167516,
168910,
170750,
176283,
177001,
221357,
221358,
221432,
221433,
221438,
283868,
283869,
},
["Choc lourd"] = {
156305,
170607,
229611,
357096,
465905,
},
["Saccage de Fer"] = {
156307,
156308,
},
["Horion de lave"] = {
156310,
273448,
273449,
273453,
},
["Chest-Bump VFX Stalker"] = {
156313,
156315,
156316,
},
["Force Player to Cast Rope"] = {
156317,
},
["Spear Throw - Rope"] = {
156318,
},
["Éclair cautérisant"] = {
156323,
160140,
160177,
1236116,
},
["Ailes de démon"] = {
156326,
},
["Mod Scale 10-30%"] = {
156328,
},
["Pose d’un explosif"] = {
156329,
156360,
156361,
156362,
156364,
},
["Skall Trigger"] = {
156331,
},
["Contrôle de véhicule"] = {
156336,
381248,
387931,
396462,
396464,
400594,
407857,
},
["Maman ?"] = {
156339,
156342,
},
["Dummy to Confused Peachick"] = {
156343,
},
["Casque de plongée de Grommar"] = {
156344,
},
["Tenue de plongée de Grommar"] = {
156347,
156353,
},
["Bombe volcanique"] = {
156348,
156349,
156413,
458651,
458657,
458659,
},
["Chat Bubble"] = {
156354,
382694,
382695,
},
["Mitraille rochenoire"] = {
156357,
160996,
},
["Dépôt de Tristerail"] = {
156363,
161181,
161287,
164736,
164739,
166293,
166324,
166328,
166329,
166583,
167027,
167030,
167042,
167044,
167045,
167046,
167591,
171568,
171756,
171774,
171941,
174940,
174941,
178417,
178494,
178745,
178746,
178747,
178799,
178800,
387282,
387287,
387366,
},
["Cosmetic"] = {
156365,
159522,
179296,
179300,
191722,
276983,
279498,
279592,
279594,
279601,
279602,
280326,
280597,
280925,
280998,
281040,
281348,
281401,
281421,
281434,
313317,
313328,
396723,
397075,
397492,
398071,
398072,
398073,
429361,
472404,
472405,
472411,
472412,
472413,
472414,
472415,
472418,
472419,
472420,
1215152,
1215638,
1215788,
1215851,
1216115,
1216128,
1216888,
1216889,
1223181,
1223185,
1249175,
},
["Tourbillon de sang"] = {
156366,
},
["Vortex sanglant"] = {
156367,
},
["Sang pestiféré"] = {
156368,
},
["Thunderlord Outer Barrier Credit"] = {
156372,
},
["Éclat explosif"] = {
156374,
156388,
156390,
160453,
},
["Cosmetic - Chains (Base -> Breath) - Breaks On Combat"] = {
156376,
},
["Exercise: Force Cast"] = {
156378,
},
["Explosion de la mine de proximité"] = {
156380,
167308,
},
["Transfert d’essence"] = {
156381,
366744,
366749,
},
["Frappe nerveuse"] = {
156385,
156387,
156389,
},
["Play Yuuri Scene"] = {
156394,
},
["Test Cup Visual"] = {
156397,
},
["Revers de Fer"] = {
156398,
},
["Explosion de l’entrepôt"] = {
156399,
},
["Scorie en fusion"] = {
156400,
156401,
156825,
177377,
229394,
229395,
403040,
403043,
427729,
},
["OBLITERATION"] = {
156406,
156439,
175139,
},
["Lanceur de champ de mines"] = {
156407,
},
["Vomir"] = {
156411,
260200,
287030,
1219404,
},
["Placed Proximity Mine"] = {
156416,
},
["Potion d’Agilité draenique"] = {
156423,
156577,
},
["Démolition"] = {
156425,
156448,
156451,
156452,
156454,
156455,
156458,
156496,
156497,
251218,
295987,
307737,
307923,
329033,
393476,
393478,
412383,
412386,
412400,
1213707,
1213785,
1227756,
1266275,
1266286,
1289689,
},
["Potion d’Intelligence draenique"] = {
156426,
156578,
},
["Robo-ruée"] = {
156427,
},
["Potion de Force draenique"] = {
156428,
156579,
},
["Potion de polyvalence draenique"] = {
156430,
156580,
},
["Debug - Garrison - Create Townie, Alchemist"] = {
156431,
},
["Potion de mana canalisé draenique"] = {
156432,
156581,
},
["Debug - Garrison - Create Object, Alchemist - Chair"] = {
156433,
},
["Debug - Garrison - Create Object, Alchemist - Use Standing"] = {
156434,
},
["Invocation de traque-venin sombrepique"] = {
156435,
156911,
},
["Potion de mana draenique"] = {
156436,
156582,
},
["Ruée d’hébétement"] = {
156437,
},
["Tonique de soins"] = {
156438,
172540,
},
["Demolition Random"] = {
156440,
},
["Demolition Player"] = {
156441,
},
["Demolition Falloff"] = {
156442,
},
["Invocation de venimeuse sombrepique"] = {
156443,
},
["Explosion de micro-ondes"] = {
156444,
},
["Potion de régénération draenique"] = {
156445,
156584,
},
["Toile de venimeuse sombrepique"] = {
156447,
},
["Projectile hyper perforant"] = {
156450,
},
["Cordes de Mâche-les-Os"] = {
156456,
156459,
156462,
156463,
},
["Démolition massive"] = {
156460,
156479,
156503,
},
["Visions enivrantes"] = {
156461,
},
["Résonance destructrice"] = {
156467,
156469,
156639,
156673,
156734,
156799,
156800,
156923,
156941,
159200,
160342,
164074,
174106,
174116,
178410,
178413,
},
["Prison de Fielsang"] = {
156468,
},
["Énergie infernale"] = {
156470,
},
["Invocation d’aberration des Arcanes"] = {
156471,
164318,
},
["Tas de gravats"] = {
156480,
},
["Personnalité magnétique"] = {
156482,
156483,
156484,
},
["Éruption magnétique"] = {
156485,
},
["Bombe de siège à retardement"] = {
156489,
158084,
159480,
159481,
159482,
160050,
162286,
174816,
},
["Invocation de lance de Mâche-les-Os"] = {
156490,
},
["Create Reset Area Triggers"] = {
156492,
},
["Lance de mâche-les-os"] = {
156495,
},
["Gravitation du Vide"] = {
156499,
156502,
156516,
},
["Cosmetic Spear"] = {
156504,
},
["Visions insidieuses"] = {
156512,
},
["Dissipation des illusions"] = {
156514,
},
["Essence démoniaque"] = {
156519,
159803,
221431,
221434,
221436,
221437,
229293,
},
["Animate Obliterator"] = {
156525,
},
["Send General Trigger 7"] = {
156526,
},
["Animate Obliterator 2"] = {
156528,
},
["Contrôle du brasier"] = {
156532,
},
["Croissance du brasier"] = {
156533,
},
["Blaze Summon"] = {
156535,
},
["Boss Emote To Player"] = {
156536,
156557,
156558,
},
["Disabled"] = {
156538,
},
["Étoile noire"] = {
156539,
156545,
156551,
178607,
178609,
369774,
397631,
397632,
397633,
397634,
397635,
397636,
1225405,
1225452,
1225453,
1225473,
1226659,
1226660,
1248134,
1248137,
},
["Chevaucher le Blafard gargantuesque"] = {
156540,
},
["Ejection du Blafard gargantuesque"] = {
156541,
},
["Projection affaiblissante"] = {
156542,
156543,
156546,
156547,
156609,
156611,
156612,
156613,
156938,
156971,
},
["Train en marche"] = {
156553,
156554,
165197,
176312,
176822,
176823,
},
["Pierre philosophale draenique"] = {
156560,
157136,
},
["Huile de croissant-sabre"] = {
156585,
},
["Chaudron d’alchimiste"] = {
156586,
160434,
162796,
167622,
},
["Catalyseur alchimique"] = {
156587,
168042,
},
["Catalyseur alchimique (ignescente)"] = {
156588,
},
["Catalyseur alchimique (dionée)"] = {
156589,
},
["Catalyseur alchimique (bourrache)"] = {
156590,
},
["Alchimie primordiale"] = {
156591,
},
["Catalyseur alchimique (orchidée)"] = {
156592,
},
["Catalyseur alchimique (lotus)"] = {
156593,
},
["Livre brûlé"] = {
156594,
},
["Brûler le livre"] = {
156595,
160016,
},
["Debug - Garrison - Create Townie, Laborer"] = {
156597,
},
["Frappes sanguines"] = {
156601,
156610,
},
["Blaze Check Valid Location"] = {
156602,
156625,
156627,
},
["Alchimiste de Draenor"] = {
156608,
},
["Traité sur l’alchimie en Draenor"] = {
156614,
},
["Invocation d’être hostile"] = {
156615,
},
["Ecrabouiller la jeune araignée"] = {
156622,
},
["Deathweb Spiderling Aura"] = {
156623,
},
["Sérum de mutation"] = {
156624,
},
["Boulets et chaînes"] = {
156638,
167049,
254966,
327863,
331014,
331165,
331170,
},
["Munitions ardentes"] = {
156642,
156765,
229352,
229354,
358645,
},
["Horrifié."] = {
156645,
209349,
343024,
},
["Visuel de la cible de Tir rapide"] = {
156649,
},
["Souvenir du vétéran loup-de-givre"] = {
156654,
},
["Morsure de venimeuse sombrepique"] = {
156658,
},
["Explosion d’eau"] = {
156663,
156674,
156680,
156682,
158068,
158072,
158073,
158074,
226848,
268989,
271568,
385293,
400990,
421383,
464509,
},
["Antitoxine contre les araignées"] = {
156664,
},
["Projectile de Fer"] = {
156666,
156669,
167239,
167365,
168994,
172327,
174177,
174209,
176285,
},
["Blindage en noirfer"] = {
156667,
},
["Invocation de Helga"] = {
156668,
},
["Invocation de Grulk"] = {
156670,
156697,
156700,
156703,
156865,
},
["6675"] = {
156675,
},
["Flèche des éléments"] = {
156677,
},
["Explosion sanglante de la tête"] = {
156679,
},
["Engin incendiaire"] = {
156681,
156683,
156685,
156688,
},
["Interception flamboyante"] = {
156686,
},
["Détonation incendiaire"] = {
156687,
},
["Flamme inextinguible"] = {
156689,
156713,
298907,
},
["Helga Cosmetic"] = {
156690,
},
["Helga Leaves Cosmetic"] = {
156691,
},
["Force Player to Summon Helga"] = {
156693,
},
["Projectile explosif"] = {
156698,
156728,
156730,
156731,
},
["Bombardment Tracking Quest Complete"] = {
156699,
},
["Alex Force Skybox Debug"] = {
156707,
},
["Thunderlord Middle Barrier Credit"] = {
156711,
},
["Thunderlord Inner Barrier Credit"] = {
156712,
},
["Give Item - Baby Rylak"] = {
156714,
},
["Bébé rylak"] = {
156715,
},
["Fixation de l’orbe"] = {
156716,
156721,
},
["Venin de la mort"] = {
156717,
},
["Explosion nécrotique"] = {
156718,
258543,
313261,
315907,
323038,
343165,
343169,
343171,
349861,
363024,
},
["Invocation d’armes enchantées"] = {
156724,
156725,
161409,
163644,
163822,
174217,
},
["Ping Spear Stalker"] = {
156732,
},
["Chain - Baby Rylak"] = {
156735,
},
["\"Mole Machine, Go Home!\""] = {
156736,
},
["Hors limites -> crête de Givrefeu (Horde)"] = {
156737,
},
["Hors limites -> callée d’Ombrelune (Alliance)"] = {
156740,
},
["Jet de sable"] = {
156741,
197164,
197165,
246262,
},
["Plumes incendiaires"] = {
156742,
159381,
159382,
1253362,
1253527,
1253528,
},
["Character Upgrade Spell Tier"] = {
156747,
},
["Debug - Garrison - Push Need - 1-Shot, LumberJack - Store Log"] = {
156748,
},
["Debug - Garrison - Push Need - 1-Shot, LumberJack - Store Log - Self"] = {
156749,
},
["LIV-REUR"] = {
156756,
},
["Guérison d’esprit"] = {
156758,
156763,
202048,
305122,
},
["Explosion du laboratoire"] = {
156760,
},
["Invocation d’un bleu de la Horde de Fer"] = {
156761,
},
["Défense au laser"] = {
156771,
156786,
176565,
},
["Téléportation vers la crête de Givrefeu"] = {
156773,
},
["Téléportation vers la Porte des ténèbres, Terres foudroyées"] = {
156774,
347354,
},
["Fouet du Vide tranchant"] = {
156776,
},
["Canon enflammé"] = {
156777,
156778,
173421,
},
["Museleur neural"] = {
156779,
},
["Récupérer l’Éclat des âmes"] = {
156781,
},
["Debug - Garrison - Remove Need, LumberJack - Store Log - Self"] = {
156782,
},
["Podling Vignette Boss"] = {
156783,
},
["Garrison - Human Male - Carrying Lumber"] = {
156784,
},
["Obscurci"] = {
156785,
160131,
267050,
353846,
},
["High Soulpriest Durem Visual"] = {
156787,
},
["Drain Soul Cosmetic"] = {
156792,
156862,
175502,
},
["Vortex de chakrams"] = {
156793,
1252843,
1281396,
1281411,
1281786,
1281809,
1281839,
1281845,
},
["Invocation de char de la Horde de Fer"] = {
156795,
},
["Uncorrupted Spirit Visual"] = {
156797,
156798,
},
["Débordement"] = {
156802,
156804,
159172,
159173,
159183,
213180,
221772,
224320,
224321,
224323,
224354,
224356,
295346,
299704,
299713,
422815,
422820,
422821,
1262281,
},
["A portée"] = {
156805,
197985,
205698,
235174,
243750,
},
["Cancel Summon Thrall, Drek'thar, Durotan"] = {
156820,
},
["Morceaux surchauffés"] = {
156823,
},
["Bûcher infernal"] = {
156824,
},
["Cratère de scories"] = {
156826,
156827,
},
["Debug - Garrison - Create Townie, Jewelcrafter"] = {
156828,
},
["Dans l’eau"] = {
156830,
466852,
466856,
1297722,
},
["Draenor Scaling Aura"] = {
156832,
},
["Epines rochenoires"] = {
156834,
},
["Rayon de corruption"] = {
156835,
159437,
229665,
362506,
362507,
},
["Disenchant Visual - Indefinite"] = {
156837,
},
["Debug - Garrison - Push Need - 1-Shot, Laborer - Store Stone - Self"] = {
156847,
},
["Debug - Garrison - Remove Need, Laborer - Store Stone - Self"] = {
156848,
},
["Canalisation sonique"] = {
156849,
},
["Garrison - Human Male - Carrying Stone"] = {
156850,
},
["Demonic Circle Visual"] = {
156860,
},
["Transformation : Affliction"] = {
156863,
},
["Mur en pierre"] = {
156864,
156931,
156939,
156940,
156946,
156969,
156970,
157008,
157010,
157011,
157012,
161146,
162392,
},
["Transformation : Destruction"] = {
156866,
},
["Invocation de citoyen de Telmor hurlant"] = {
156869,
},
["Apply Aura"] = {
156870,
156871,
156976,
205613,
205657,
205663,
205664,
205665,
205666,
205728,
},
["Invocation de Restalaan et ses gardes"] = {
156875,
},
["Effet de script"] = {
156876,
363876,
},
["Barrage rochenoire"] = {
156877,
156878,
156879,
159289,
173459,
173461,
},
["Invocation de Corki"] = {
156884,
},
["Ecrabouillage de char"] = {
156889,
},
["Invocation sonore"] = {
156894,
},
["Newer Holy Hand Grenade of the Resistance"] = {
156899,
},
["Invocation de Restalaan"] = {
156900,
},
["Surcharge de pression"] = {
156902,
},
["Etincelles de Marmon"] = {
156904,
},
["Ride Out: Summon Suit Actor Outro"] = {
156905,
},
["Créer un familier de Marmon"] = {
156906,
},
["Summon Guard 1"] = {
156907,
165615,
},
["Summon Guard 2"] = {
156908,
165616,
},
["Guide de foi"] = {
156910,
295722,
1279303,
},
["Ride Out: Summon Thaelin Actor Outro"] = {
156912,
},
["Garrison - Human Male - Carrying Ingots"] = {
156915,
},
["Debug - Garrison - Push Need - 1-Shot, Mining - Store ingots - Self"] = {
156916,
},
["Régulateur de pression"] = {
156918,
},
["Transformation : Démonologie"] = {
156919,
},
["Graine de Malice"] = {
156921,
156924,
166451,
},
["Égide d’âme"] = {
156922,
},
["Éruption de scories"] = {
156928,
156930,
157029,
389059,
395656,
},
["Helga Entrance Tmer"] = {
156942,
},
["Create Shipment Test"] = {
156944,
},
["Enorme éruption de scories"] = {
156948,
157032,
},
["Helga monte le gargantuesque"] = {
156949,
156950,
},
["Garrison - LumberJack - Drop Lumber"] = {
156951,
},
["Helga Instant Kill Gargantuan"] = {
156952,
},
["Garrison - Create LumberPile"] = {
156953,
},
["Mine de réplication"] = {
156957,
},
["Mine de fortification"] = {
156958,
},
["Mine de déplacement"] = {
156959,
},
["Mine basique"] = {
156961,
},
["Larme de chaos"] = {
156967,
156968,
169028,
174754,
},
["Visuel de réplication"] = {
156977,
},
["Send General Trigger 333"] = {
156978,
156979,
},
["Rune de Terre broyeuse"] = {
156980,
156981,
157042,
161807,
161839,
161841,
161923,
},
["Visuel de fortification"] = {
156982,
},
["Displacement Visual"] = {
156983,
},
["Explosion d’Ultrablitérateur"] = {
156985,
},
["Justice de Turalyon"] = {
156987,
},
["Clairvoyance d’Uther"] = {
156988,
},
["Piété de Liadrin"] = {
156989,
},
["Vérité de Maraad"] = {
156990,
},
["Briser le sceau"] = {
156992,
315838,
315844,
315846,
356221,
368944,
368945,
368946,
368947,
368948,
368949,
},
["Invocation de Tripesang"] = {
156993,
},
["Restauration du grill"] = {
156995,
},
["Attacher des bombes à scories"] = {
157000,
},
["Onde de chaos"] = {
157001,
157002,
177288,
177289,
217954,
217958,
218118,
248650,
248663,
248665,
},
["Gangrecave"] = {
157003,
},
["Frappe terrible"] = {
157005,
160102,
258155,
},
["Thunderlord Barricade Destroyed - Inner"] = {
157009,
},
["Tir transperce-peau"] = {
157013,
},
["template"] = {
157016,
},
["Bouclier de l’âme"] = {
157017,
352994,
},
["Courroux solaire"] = {
157020,
158429,
177452,
204842,
264125,
283386,
292668,
292669,
312964,
314635,
326690,
387091,
1236972,
},
["Tige de givrelette brisée"] = {
157022,
},
["Tige d’ignescente brisée"] = {
157023,
},
["Ichor de dionée de Gorgrond"] = {
157024,
},
["Pétale de bourrache"] = {
157025,
},
["Pétale de sagittaire de Nagrand"] = {
157027,
},
["Pétale d’orchidée de Talador"] = {
157028,
},
["Rayon sacré"] = {
157030,
158565,
313569,
372969,
1234583,
1234897,
1235193,
},
["Ride Out: The Suit's Rockets"] = {
157033,
},
["Résilience des Naaru"] = {
157035,
},
["Rapidité des Naaru"] = {
157038,
},
["Bond démoniaque"] = {
157039,
157040,
157041,
169157,
169183,
173207,
173697,
176020,
176022,
176340,
179936,
183391,
183408,
185512,
185515,
190011,
190012,
190042,
},
["Sauvé par la Lumière"] = {
157047,
157128,
461578,
},
["Verdict final"] = {
157048,
162221,
198038,
282124,
336872,
337228,
337247,
383327,
383328,
383329,
414949,
1251812,
},
["Coups tonitruants"] = {
157054,
157055,
162355,
},
["Rune de terre avide"] = {
157056,
157059,
157060,
157061,
157212,
},
["Terre avide"] = {
157062,
157063,
157064,
157065,
160957,
161163,
},
["Walter"] = {
157066,
},
["Hydroglycérine rochenoire"] = {
157067,
},
["Wormhole 01"] = {
157074,
},
["Wind Ramp F"] = {
157075,
},
["Wormhole 02"] = {
157079,
},
["Wormhole 03"] = {
157080,
},
["Frappes du Vide"] = {
157081,
157094,
157588,
157589,
166749,
},
["Wind Ramp G"] = {
157082,
},
["Wind Ramp H"] = {
157083,
},
["Wind Ramp I"] = {
157084,
},
["Wind Ramp J"] = {
157085,
},
["Wind Ramp K"] = {
157086,
},
["Wind Ramp N"] = {
157087,
},
["Wind Ramp O"] = {
157088,
},
["Wind Ramp P"] = {
157089,
},
["Wind Ramp Q"] = {
157090,
},
["Wind Ramp S"] = {
157091,
},
["Wind Ramp U"] = {
157092,
},
["Wind Ramp V"] = {
157093,
},
["Reverse Death"] = {
157099,
},
["Wormhole 04"] = {
157104,
},
["Wormhole 05"] = {
157105,
},
["Wormhole 06"] = {
157106,
},
["Wormhole 07"] = {
157107,
},
["Wormhole 08"] = {
157108,
},
["Wormhole 09"] = {
157109,
},
["Wormhole 10"] = {
157110,
},
["Wormhole 11"] = {
157111,
},
["Wormhole 12"] = {
157112,
},
["Wormhole 13"] = {
157113,
},
["Wormhole 14"] = {
157115,
},
["Wormhole 15"] = {
157116,
},
["Wormhole 16"] = {
157117,
},
["Phase Transition Teleport"] = {
157119,
157123,
},
["Savage Vengeance Accepted"] = {
157130,
},
["Récemment Sauvé par la Lumière"] = {
157131,
},
["Sauter sur le pont"] = {
157137,
157198,
},
["Vertèbres brisées"] = {
157139,
},
["Lancer le scénario final de la Chute de Shan Bu"] = {
157140,
},
["Debug - Garrison - Create Townie, dog"] = {
157155,
},
["Téléportation de tunnel spatiotemporel"] = {
157157,
157186,
157187,
157189,
157190,
157192,
163833,
163834,
163835,
163836,
163837,
163838,
163839,
163840,
163841,
163842,
207123,
207130,
207131,
207132,
207136,
250796,
299083,
299084,
324031,
},
["Drill Engine A Death"] = {
157162,
},
["Drill Engine B Death"] = {
157164,
},
["Sectionner le tendon"] = {
157165,
157167,
375430,
},
["Class Specific Res"] = {
157175,
},
["Poigne du Vide"] = {
157176,
157204,
310246,
310247,
313280,
313291,
1233794,
1233797,
},
["Stase de l’Ombre"] = {
157177,
157179,
157188,
157196,
},
["Garrison - Farm - Fear Varmints"] = {
157185,
},
["Invocation de Tocant"] = {
157191,
245931,
},
["Burn Them Down Accepted"] = {
157195,
},
["Deuil d’une légende déchue"] = {
157201,
},
["Debug - Garrison - Suppress Advert - Dogs Chase Me"] = {
157205,
},
["Invocation de gratte-les-os"] = {
157213,
},
["Nature Compétitive"] = {
157224,
157658,
},
["Frénésie de chouettide"] = {
157228,
231042,
},
["Carapace du Vide"] = {
157234,
160312,
165880,
430748,
430754,
430758,
445262,
1231932,
1237689,
1257181,
1264148,
1271770,
},
["Invocation du forestier Aréphéon"] = {
157236,
},
["Thunderlord Barricade Destroyed - Middle"] = {
157237,
},
["Thunderlord Barricade Destroyed - Outer"] = {
157238,
},
["Décharge chaotique"] = {
157240,
243477,
407395,
407396,
407398,
407399,
},
["Complainte des Sans-repos"] = {
157241,
},
["Réverbérations"] = {
157246,
157247,
157248,
157250,
157257,
157410,
157567,
165554,
170372,
431615,
},
["Réplicateur"] = {
157249,
},
["Fureur des Oubliés"] = {
157251,
},
["Chant de l’enclume"] = {
157253,
173709,
176458,
},
["Charge de déplaceur"] = {
157254,
},
["Chassé"] = {
157256,
},
["Énervé"] = {
157259,
348022,
359532,
359533,
},
["Invocation de gyrocoptère"] = {
157260,
157876,
276249,
277238,
280606,
299855,
383484,
383741,
},
["Aura Purple Short"] = {
157262,
},
["Phase Controller"] = {
157263,
},
["Anomalies volatiles"] = {
157265,
158503,
158512,
159158,
159159,
161376,
161377,
161378,
161380,
161381,
161382,
},
["Vigilant Submerge State"] = {
157266,
},
["Réveil de pierre runique"] = {
157278,
158025,
},
["Manger la proie"] = {
157285,
},
["Élémentaire de tempête"] = {
157299,
192249,
},
["Cosmetic - Evil Teleport Visual Only (Spawn)"] = {
157315,
},
["Nova de force"] = {
157316,
157320,
157325,
157327,
157349,
157353,
164227,
203090,
203139,
},
["Élémentaire de tempête primordial"] = {
157319,
},
["Bénédiction de Raleen"] = {
157321,
},
["Nova de force : Fortifiée"] = {
157323,
},
["Invocation de Raleen"] = {
157324,
157456,
},
["Rituel de corruption"] = {
157326,
157419,
159439,
252496,
},
["Break the Seals - Abandon"] = {
157329,
},
["Âme profanée"] = {
157330,
},
["Frappe vitale"] = {
157344,
194588,
},
["Etat de Vide"] = {
157350,
157510,
160041,
},
["Dard paralysant"] = {
157356,
295158,
},
["Nova de force : Réplication"] = {
157357,
164240,
164254,
178416,
},
["Déflagration de terreur"] = {
157360,
},
["Contrôle de vitesse des tonneaux"] = {
157361,
},
["Traînée embrasée"] = {
157364,
157420,
167270,
170778,
170779,
170780,
176343,
176344,
176347,
181772,
},
["Colère du Vide"] = {
157368,
317019,
},
["Furie-des-tempêtes"] = {
157375,
157382,
157384,
269005,
334175,
1239375,
},
["Kuu’rat"] = {
157385,
},
["Signal de l’éclaireur"] = {
157386,
158374,
},
["Signal du chasseur"] = {
157387,
158375,
},
["Signal de tueur"] = {
157388,
158377,
},
["Signal de meneur de guerre"] = {
157390,
158378,
},
["Rampant de l’ombre"] = {
157405,
},
["Vide crépitant"] = {
157406,
161632,
},
["Launch NPC Pet Battle"] = {
157417,
},
["Tête d’Ombrevenin"] = {
157418,
},
["Ping Back"] = {
157423,
219103,
},
["Écrabouillage de rampante de magma"] = {
157429,
},
["Piétinement de rampante de magma"] = {
157430,
},
["Coups critiques"] = {
157442,
157443,
157444,
157445,
157447,
221351,
},
["Profané"] = {
157448,
},
["Cosmetic Phase 3132"] = {
157463,
},
["Destin"] = {
157465,
},
["Éruption enflammée"] = {
157467,
376783,
394652,
413005,
454837,
},
["Éclairs des Arcanes"] = {
157505,
157506,
157507,
157508,
169614,
169615,
271694,
},
["Terres sombres de la Masse-sanglante"] = {
157509,
157511,
},
["Fragment de rochenoire"] = {
157516,
},
["Pépite de vérifer"] = {
157517,
},
["Incantation sacrée"] = {
157518,
},
["Garrison Test Creature Spell 2"] = {
157519,
},
["Garrison Test Creature Spell 3"] = {
157520,
},
["Garrison Test Creature Spell 4"] = {
157521,
},
["Garrison Test Creature Spell 5"] = {
157522,
},
["Garrison Test Creature Spell 6"] = {
157523,
},
["Kill Credit / Aura"] = {
157524,
164814,
},
["Totem de bouclier du Vide"] = {
157526,
},
["Heurtoir marécageux"] = {
157528,
},
["Tracking Quest: Blook"] = {
157539,
},
["Cancel Aura - Demon Creator"] = {
157540,
},
["Cosmetic Phase - Blook"] = {
157541,
},
["Signal de devin"] = {
157543,
},
["Debug - Garrison - Push Advert - Conga"] = {
157544,
},
["Rayon à balayage"] = {
157545,
286700,
310985,
311299,
},
["Summon Sentry Bunny"] = {
157546,
232157,
232166,
232167,
232168,
232172,
232191,
232409,
232416,
232423,
232446,
232447,
232465,
286697,
286707,
291921,
310983,
311297,
},
["Domination de la terre"] = {
157548,
157551,
},
["Summon Gazlowe Actor"] = {
157550,
},
["Chaleur de la terre"] = {
157552,
},
["Envenimé"] = {
157564,
215302,
429926,
433700,
},
["Invocation de l’appareil de Tocant"] = {
157566,
},
["Test multistrike Buff"] = {
157574,
},
["Test crit Buff"] = {
157575,
},
["Test haste Buff"] = {
157577,
},
["Test mastery Buff"] = {
157579,
},
["Test Versatility Buff"] = {
157580,
167104,
},
["Test armor Buff"] = {
157587,
},
["NLC Script Test"] = {
157591,
},
["Choc ondoyant"] = {
157592,
157659,
161049,
161437,
173812,
173813,
173825,
},
["Bug 383622 - No Apply Aura Root"] = {
157596,
},
["Bug 383622 - Un bug ? Quel bug ?"] = {
157597,
},
["Embrayage de la foreuse A ouvert"] = {
157600,
},
["Embrayage de la foreuse B fermé"] = {
157602,
},
["Détecté !"] = {
157623,
232158,
245310,
310992,
311300,
321738,
},
["Invocation de Tuulani et Mehlar"] = {
157626,
},
["Rayons du Vide"] = {
157628,
157638,
157639,
157647,
166232,
},
["Ping Void Claw"] = {
157635,
},
["Pyrotechnie"] = {
157642,
157644,
228086,
228161,
420863,
1214688,
1215776,
},
["Déchirement de la réalité"] = {
157649,
157650,
157655,
},
["The Search for...: Slaves - On Gossip"] = {
157690,
},
["Informations d’esclave"] = {
157691,
157692,
157693,
157694,
157706,
},
["General Trigger 99"] = {
157710,
219474,
234662,
255576,
275120,
},
["Debug - Garrison - Impose Need, Conga"] = {
157720,
},
["Chapeau de fruits hypnotisant"] = {
157737,
},
["At Arms"] = {
157739,
173331,
},
["Invocation de Tuulani et Namuun"] = {
157746,
},
["Spawn"] = {
157767,
158131,
227298,
237834,
272000,
272048,
272943,
273011,
274184,
276853,
281864,
281865,
319739,
336565,
336589,
343544,
343545,
344586,
345664,
350613,
350662,
350663,
350664,
350666,
350668,
350669,
350670,
351347,
351610,
351616,
369511,
462125,
1232899,
},
["Debug - Garrison - Restore Needs"] = {
157806,
},
["Activation de rune de déplacement"] = {
157819,
},
["Replication Power Up Visual"] = {
157820,
},
["Rupture d’invocation"] = {
157827,
},
["Tortigrouche"] = {
157829,
},
["Avis de recherche : Écrase-Tripes le Destructeur"] = {
157833,
157835,
},
["Avis de recherche : prime pour Grondo"] = {
157834,
157836,
},
["Charge à l’épaule"] = {
157843,
157846,
199476,
199477,
199481,
247250,
247252,
259552,
259554,
267049,
278164,
},
["Shoulder Charge Visual"] = {
157844,
157845,
},
["Appel d’éclaireur traqueur de Gronns"] = {
157847,
},
["Appel d’éclaireur guide"] = {
157848,
},
["Void State (50% Alpha)"] = {
157849,
},
["Debug - Garrison - Report ClockHour worldstate test"] = {
157850,
},
["Bombardement alpha"] = {
157854,
157856,
},
["Libérer le Vide"] = {
157855,
171901,
428532,
428538,
},
["Guérison ango’rosh"] = {
157864,
157865,
},
["Invocation d’éclat du Vide"] = {
157866,
157868,
},
["Résistance d’Owynn"] = {
157869,
},
["Burned Cancel"] = {
157871,
},
["Debug - Garrison - Create Object, Seat - Inn"] = {
157873,
},
["Au-delà du Voile"] = {
157874,
159396,
178509,
},
["Fly - !INTERNAL!"] = {
157875,
},
["Renommer le Garde funeste"] = {
157877,
},
["Mod Aura Vision - Quest Zone-Specific 1"] = {
157881,
163469,
172458,
209198,
250328,
250332,
},
["Adam Test Missile"] = {
157883,
},
["Boire la cruche de la Horde de Fer"] = {
157885,
},
["Bombardement oméga"] = {
157886,
},
["Gangrechaîne au cou"] = {
157887,
},
["Invocation d’attaque de rat"] = {
157888,
},
["Mode Submergé par la neige"] = {
157889,
},
["Gangrechaîne à la main droite"] = {
157890,
},
["Gangrechaîne à la main gauche"] = {
157891,
},
["Gangrechaîne au pied droit"] = {
157892,
},
["Gangrechaîne au pied gauche"] = {
157893,
},
["Renommer le Garde de terreur"] = {
157894,
},
["Renommer l’Infernal"] = {
157895,
},
["Renommer l’Abyssal"] = {
157896,
},
["Invocation : Infernal"] = {
157898,
173027,
174548,
175549,
175839,
182831,
184352,
236647,
},
["Oiseau de Rexxar"] = {
157911,
},
["Sujet : chasseur des ombres Rala"] = {
157914,
},
["Plaquage sauté"] = {
157922,
157923,
157925,
157926,
161906,
},
["Summon Owynn Graddock (Seeking The Truth)"] = {
157930,
},
["Tranchoir corrompu"] = {
157932,
185977,
228068,
231304,
232162,
},
["Appât à rats"] = {
157933,
},
["Owynn"] = {
157935,
},
["Cosmetic - Smoke / Spark"] = {
157937,
},
["Hache boomerang"] = {
157949,
429411,
429413,
},
["Crève-cœur imprégné de sang"] = {
157950,
158008,
158009,
158010,
},
["Humeur agressive"] = {
157951,
},
["Adieu l’ogron"] = {
157954,
},
["Invocation de Thisalee"] = {
157955,
170311,
238701,
239120,
239203,
},
["Invocation d’Aren"] = {
157956,
171509,
},
["Maker's Mark: Credit Check"] = {
157958,
},
["Kill Credit 001"] = {
157963,
},
["Pouvoir de réplication"] = {
157964,
166389,
},
["Cosmetic - Druid Morph Impact"] = {
157966,
},
["Manger de la viande debout"] = {
157989,
},
["Manger un os debout"] = {
157990,
},
["Goren creusant"] = {
157991,
},
["Goren mangeant un caillou"] = {
157992,
},
["Earthquake Impact With Sound (Players Only)"] = {
157994,
},
["Debug - Garrison - Push Advert - NPC Banter (Self)"] = {
157996,
},
["Broyeur-d’âmes"] = {
157999,
163157,
176585,
176601,
176602,
},
["Soulgrinder Death Beam"] = {
158000,
},
["Invocation de rylak juvénile"] = {
158003,
},
["Terrier de neige de mille-pattes"] = {
158004,
159282,
},
["Poser la mine en sombrefer"] = {
158005,
},
["Pouvoir de déplacement"] = {
158013,
},
["Charge cabrée"] = {
158014,
158020,
302972,
314852,
330394,
},
["Humeur féroce"] = {
158016,
},
["Humeur sauvage"] = {
158017,
},
["Désigné pour mourir retiré"] = {
158021,
},
["Paf"] = {
158024,
209904,
224666,
310330,
},
["Rugissement affaiblissant"] = {
158026,
158057,
357233,
},
["Appât à furtifs agnathes"] = {
158031,
},
["Chute sécurisée"] = {
158032,
},
["Prise de température"] = {
158033,
},
["Appât à dormeurs tachetés"] = {
158034,
},
["Appât à esturgeons jaunes aveugles"] = {
158035,
},
["Appât à ammonites de feu"] = {
158036,
},
["Appât à scorpions de mer"] = {
158037,
},
["Appât à grangousier des abysses"] = {
158038,
},
["Appât à hokis des flots noirs"] = {
158039,
},
["Stone Cosmetic"] = {
158041,
167302,
167537,
168337,
},
["Prendre le coeur colossal"] = {
158042,
},
["Orcs attirés dans le sol"] = {
158043,
},
["Valdinguer"] = {
158045,
158046,
181353,
},
["Dissipation totale"] = {
158047,
160208,
},
["Garrison - Banter with Target"] = {
158048,
},
["Don du talbuk"] = {
158050,
158056,
158058,
158059,
},
["La porte de l’ombre"] = {
158051,
},
["Frappe fracassante massive"] = {
158054,
176447,
},
["Téléporteur d’Auchindoun"] = {
158055,
164001,
172653,
172654,
172706,
},
["Sacrifice consenti"] = {
158060,
260626,
1250957,
},
["Eaux bénies de pureté"] = {
158061,
},
["Summon Rylak Taxi/Scene"] = {
158062,
},
["Summon Gazlowe Guardian"] = {
158064,
},
["Maintain Summon: Gazlowe Guardian"] = {
158065,
},
["Summon Rylak Taxi"] = {
158077,
},
["Sang cristallisé"] = {
158080,
},
["_JKL GlobalScriptFunctionsTest"] = {
158081,
},
["Aguerri"] = {
158082,
306272,
},
["Ruée perforante"] = {
158085,
165328,
165731,
165732,
165733,
166982,
323752,
336029,
387965,
421400,
},
["Chakram tourbillonnant"] = {
158086,
158088,
},
["Corpse Phase"] = {
158092,
},
["Cri d’interruption"] = {
158093,
158102,
162232,
162256,
162259,
183455,
302398,
304646,
321240,
458397,
1315273,
},
["Célébration forcée"] = {
158483,
},
["Summon Owynn Graddock (The Shadow Gate)"] = {
158096,
},
["Chakram électrifié"] = {
158099,
158100,
158105,
158107,
},
["Enchaînement tourbillonnant"] = {
158101,
},
["Nuage électrifié"] = {
158103,
158115,
158116,
},
["Chaînes de briseur gangrené"] = {
158109,
158121,
158122,
158123,
159000,
},
["Ejection de roquette"] = {
158113,
},
["Chakram attaché"] = {
158114,
158117,
158118,
},
["Rune du geyser de pierre"] = {
158130,
158132,
158135,
158137,
158138,
158169,
158170,
158173,
161886,
161892,
161909,
162382,
170469,
},
["Pulvérisé"] = {
158140,
174452,
174825,
250847,
},
["Chakram"] = {
158142,
158143,
166998,
375891,
375892,
375893,
375894,
},
["Chain - Infant Rylak"] = {
158145,
},
["Clé à molette pour le moteur de la Horde de Fer"] = {
158147,
},
["Éventail de chakrams"] = {
158149,
},
["Balayage éventreur"] = {
158150,
162672,
329563,
},
["Kill Credit - Shadowmoon Valley 6.0 - Darktide Roost - Free Rylak (JP3)"] = {
158152,
},
["Kaléidoscope"] = {
158160,
158161,
158163,
158167,
158178,
158179,
158180,
158181,
158182,
160038,
},
["Gazlowe Throws Fuel to Thaelin"] = {
158164,
},
["Tympans brisés"] = {
158166,
},
["Debug - Garrison - Suppress Advert - Banter (self)"] = {
158174,
},
["Chevaucher un brise-bête"] = {
158184,
},
["Lâcher de ravitaillement"] = {
158191,
},
["Placer le totem"] = {
158194,
254328,
384889,
400932,
408697,
410781,
},
["Porter la caisse de ravitaillement"] = {
158196,
},
["Appeler maman"] = {
158197,
184038,
194861,
255209,
257554,
},
["Rempart"] = {
158198,
},
["Rituel terminé"] = {
158202,
173002,
213417,
235035,
298723,
332827,
},
["Humeur vengeresse"] = {
158203,
},
["Fournitures loup-de-givre"] = {
158211,
},
["Métamorphose en lieur de flamme"] = {
158214,
},
["Appel de la montagne"] = {
158215,
158217,
},
["Send Event to Drek'Thar"] = {
158222,
},
["Des loups et des guerriers"] = {
158228,
},
["Of Wolves and Warriors - Clean Up"] = {
158229,
},
["Bombes à fragmentation"] = {
158240,
158243,
158266,
213974,
},
["Lancer une bombe à fragmentation"] = {
158244,
158265,
166077,
166078,
172572,
},
["Sang chaud"] = {
158246,
158247,
213049,
227683,
227684,
227685,
227686,
227687,
239304,
239305,
299992,
},
["Garrison - Guard - Hold Ready Pose"] = {
158248,
},
["Scene: Rocket Chicken Carries Cog"] = {
158249,
},
["Debug - Garrison - Face Your Opposite Direction, object Target"] = {
158250,
},
["Vérification du matériel"] = {
158251,
},
["Cosmetic - Scary Ghost Form Aura"] = {
158254,
},
["Cristal de surcharge"] = {
158255,
158262,
220006,
},
["Play Scene: End"] = {
158257,
},
["Passer l’armure"] = {
158258,
},
["Minignominie"] = {
158261,
},
["Couard"] = {
158263,
},
["Equipé"] = {
158264,
},
["Souffle de Heurtelune"] = {
158267,
158268,
},
["Sort de monte"] = {
158269,
244993,
348125,
1232173,
1285449,
1285460,
1285717,
1285718,
},
["Camera Shake 1"] = {
158270,
},
["Camera Shake 2"] = {
158274,
},
["Camera Shake 3"] = {
158275,
},
["Consumer l’élémentaire"] = {
158276,
158288,
},
["Purifier l’âme"] = {
158278,
},
["Ambient Camera Shakes"] = {
158279,
},
["RP Theater - Prop - House"] = {
158281,
},
["Ame purifiée"] = {
158282,
158520,
},
["Scene: Rocket Chicken Carries Carbonfrost Flamecore"] = {
158283,
},
["RP Theater - Prop - Tree"] = {
158284,
},
["Scene: Rocket Chicken Carries Condensed Geyser Gas"] = {
158289,
},
["test area trigger"] = {
158294,
},
["test area trigger effect"] = {
158295,
},
["test area trigger2"] = {
158296,
},
["Explosion intimidante"] = {
158302,
},
["Annuler l’incantation de Chevaucher un brise-bête"] = {
158303,
},
["Rage protectrice"] = {
158304,
214464,
242303,
},
["RP Theater - Chimney Smoke"] = {
158306,
},
["Ping Nearby Elekk"] = {
158308,
},
["RP Theater - Prop - Bush"] = {
158310,
},
["Fixation suicidaire"] = {
158311,
158422,
158427,
158451,
},
["RP Theater - Prop - Balcony"] = {
158312,
},
["rp theater - Make Prop Driver Emote - Talk"] = {
158313,
},
["rp theater - Make Prop Driver Emote - Exclaim"] = {
158314,
},
["Chasse de l’ombre"] = {
158315,
201517,
201564,
201595,
},
["Item - Dummy - 6.0 Ilvl Example Aura"] = {
158316,
},
["Scene: Mole Machine Ride"] = {
158317,
},
["test area trigger3"] = {
158318,
},
["Chasse de l’ombre : exécution"] = {
158321,
},
["Rétribution glaciale"] = {
158324,
},
["Invocation d’Owynn Graddock"] = {
158325,
158925,
},
["Apparition d’attaquants"] = {
158326,
158327,
158672,
158673,
180521,
180522,
},
["Invocation d’Orlana Front-Ferme"] = {
158328,
158926,
},
["Bois collecté"] = {
158329,
},
["Grenade à désorientation"] = {
158330,
158470,
158471,
},
["Décharge explosive"] = {
158335,
159293,
159295,
173228,
175635,
219463,
219852,
220013,
249447,
396078,
},
["Zap électrique"] = {
158338,
178442,
298669,
298671,
},
["Balles éclaboussantes"] = {
158339,
},
["Ame affolée"] = {
158344,
},
["Bouclier dissipé"] = {
158345,
},
["Summon Wave Event 001"] = {
158346,
},
["Lumberjack Test Phase Terrain Aura"] = {
158347,
},
["Wave Event Interaction Aura"] = {
158348,
},
["Cornes perçantes"] = {
158349,
},
["Creeping Moss 2"] = {
158351,
},
["Item - Dummy - 6.0 Ilvl Example Aura [Wordy]"] = {
158352,
},
["Explosif de Fer"] = {
158353,
163496,
163497,
170514,
},
["Summon Wave Event - Rylak Rider Boss"] = {
158354,
},
["Allow Interact with Great Rylak"] = {
158359,
},
["Lâcher le cor"] = {
158361,
},
["Equiper le lanceur de lave"] = {
158363,
},
["Invocation d’une âme en peine"] = {
158368,
198276,
198278,
198279,
1245796,
1270080,
},
["Nuage de gaz"] = {
158369,
238443,
238445,
241804,
},
["Cor de chasse sire-tonnerre"] = {
158370,
},
["Temporal Dispell"] = {
158379,
},
["Disparition de batterie vibrante"] = {
158383,
158384,
},
["Lien de Fer"] = {
158388,
158393,
},
["Iron Binding Summon"] = {
158389,
158391,
},
["Iron Binding Instakill"] = {
158390,
},
["Iron Binding Visual"] = {
158394,
158399,
158400,
},
["Téléportation à la porte de l’ombre"] = {
158396,
},
["Garrison - Guard - Hold Ready Pose - Bow"] = {
158401,
},
["Porte de l’ombre fermée"] = {
158403,
},
["Client Scene Teleport"] = {
158406,
178093,
},
["Summon Rylak Wave 001"] = {
158426,
},
["Disparition du nuage de gaz"] = {
158428,
},
["Disparition d’esprit ressuscité"] = {
158430,
},
["Éclair aveuglant"] = {
158431,
167954,
324205,
364905,
},
["Temporal Distortion 2"] = {
158432,
},
["Rayonnement solaire"] = {
158433,
167708,
167710,
222399,
222402,
222405,
},
["Zone solaire"] = {
158438,
158439,
158440,
158441,
160281,
160935,
163330,
},
["Explosion de cristal"] = {
158443,
158444,
182124,
243689,
243690,
396861,
432364,
},
["Attack Unit"] = {
158446,
},
["Dernier du troupeau"] = {
158456,
},
["Désespoir accablant"] = {
158458,
158460,
343916,
},
["Void Horror Cosmetic"] = {
158462,
},
["Invocation de rylak sire-tonnerre"] = {
158463,
},
["Summon Rylak Wave 002"] = {
158466,
},
["Summon Rylak Wave 003"] = {
158469,
},
["Cécité temporaire"] = {
158472,
},
["Actor Dialogue"] = {
158473,
162803,
169873,
},
["Chapeau de safari extrême"] = {
158474,
},
["Aura de pistage"] = {
158475,
159130,
213409,
299179,
300096,
311285,
414784,
},
["Supprimer l’aura de pistage"] = {
158479,
},
["Tourbillon localisé"] = {
158480,
158481,
158492,
174770,
},
["Orlana Event Complete"] = {
158482,
181993,
},
["Patate chaude gobeline"] = {
158484,
158494,
},
["Chapeau de safari"] = {
158486,
},
["C’est la fête !"] = {
158487,
},
["Raté de patate chaude gobeline"] = {
158489,
158510,
},
["Compétition de culturisme gobelin"] = {
158490,
},
["Culturiste gobelin"] = {
158491,
},
["Écrasement bondissant"] = {
158493,
158499,
158813,
},
["Heurt bondissant"] = {
158502,
158811,
158812,
278703,
278705,
1257840,
1257841,
},
["Déflagration de poix"] = {
158505,
158585,
158588,
158593,
},
["Libellule embusquée"] = {
158511,
},
["Play Client-Side Scene: Flight to Wor'gol"] = {
158513,
},
["Disparition d’esprit"] = {
158514,
1284151,
},
["Ballon de plage en cuir"] = {
158515,
},
["Rituel des ombres"] = {
158516,
158517,
158518,
158522,
158524,
164683,
269067,
269076,
269078,
269079,
269081,
},
["Double entaille"] = {
158521,
164218,
167198,
},
["Vertical Tree Chop"] = {
158523,
},
["Ours polaire surprise"] = {
158525,
158526,
158527,
158529,
158604,
},
["Saccage toxique"] = {
158528,
158531,
158532,
},
["Libellule d’embuscade"] = {
158533,
158545,
},
["Fission fétide"] = {
158534,
},
["The Totems that Bind - Gossip"] = {
158536,
},
["The Totems that Bind - Accept"] = {
158538,
},
["Mind Controller (Visual)"] = {
158539,
},
["Mâchouille polaire"] = {
158541,
},
["Garrison - Attack - Leadership (Reinforcements) Bar - Horde"] = {
158543,
},
["Ping Dranei"] = {
158544,
},
["Onde de choc dévastatrice"] = {
158547,
},
["Mains brûlantes"] = {
158548,
256705,
},
["Pris dans l’ombre"] = {
158550,
},
["Scene: Rocket Chicken Ride Out"] = {
158554,
},
["Ballon de plage en cuir v. 2"] = {
158555,
},
["Ballon de plage en cuir v. 3"] = {
158562,
},
["Garrison Lumberjack Test - Carrying Lumber"] = {
158568,
},
["Cosmetic: Arcane Siphon"] = {
158569,
},
["Garrison - Attack - Enemies Killed - Remove Power Bar"] = {
158577,
},
["Manipulateur d’esprit"] = {
158581,
},
["Lier un élémentaire de magma"] = {
158586,
},
["Lumière radieuse"] = {
158589,
158611,
158612,
167167,
168967,
168968,
185003,
185013,
278365,
449026,
449027,
449042,
449073,
449215,
449498,
449528,
449570,
449684,
449686,
449720,
449722,
451096,
453862,
453864,
465366,
471458,
1246136,
1246137,
1246138,
1263762,
1267096,
1267097,
1267110,
},
["Éclair arcanique"] = {
158592,
},
["Dominator Blast Timing Aura"] = {
158598,
},
["Déploiement de tourelle"] = {
158599,
159585,
},
["Rafale de domination"] = {
158601,
158602,
},
["Marque du Chaos"] = {
158605,
158609,
164161,
},
["Coup de jus"] = {
158606,
171176,
303333,
460472,
},
["Test - Larry's Prod"] = {
158613,
},
["Chaîne-grappin"] = {
158615,
158616,
158618,
},
["Fers"] = {
158619,
374638,
374655,
388523,
389080,
},
["End Intermission"] = {
158622,
},
["Void Horror Cosmetic Summon"] = {
158627,
},
["Test Garrison - Strike (Pierce Anim)"] = {
158629,
},
["Timber! [DNT]"] = {
158630,
},
["All is Revealed: Replay Scene"] = {
158633,
},
["Orbes du Chaos"] = {
158639,
160447,
178415,
},
["Dominator Turret Death Visual"] = {
158640,
},
["Soleil jaune"] = {
158642,
},
["Scene: Mole Machine Ride Out"] = {
158645,
},
["Monter sur la chaîne de chargement"] = {
158646,
},
["Dissipation arcanique"] = {
158647,
1236627,
},
["Orbe du Chaos"] = {
158648,
},
["Libérer les flammes"] = {
158653,
},
["Élémentaire lié"] = {
158654,
},
["Ballonnement acide"] = {
158655,
},
["Pas prêt"] = {
158656,
},
["Arme lancée"] = {
158661,
},
["Debug - Garrison - Test Push Advert"] = {
158663,
},
["Lance de meneur de guerre"] = {
158667,
},
["Void Slave Cosmetic"] = {
158668,
},
["Invocation de gardien rat"] = {
158670,
},
["Étoile de mer parasite"] = {
158671,
},
["Summon Rat Guardian 02"] = {
158674,
},
["Multiple sorts - Gardiens rats"] = {
158675,
},
["Prelude"] = {
158676,
},
["Garrison - Attack - Stage 2 - Enemies Killed (Send Event)"] = {
158677,
},
["Ajouter l’ennemi tué"] = {
158678,
},
["Réinitialisation"] = {
158679,
235742,
241020,
265137,
265180,
265184,
345768,
361740,
373906,
397457,
403560,
406541,
407101,
407105,
407106,
407130,
409349,
412817,
417578,
1225565,
1234437,
},
["Debug - Garrison - Attack Event - Spellbar"] = {
158680,
},
["Vagues de flammes"] = {
158685,
158697,
158700,
159104,
159460,
421954,
421961,
421969,
424918,
},
["Exposer l’armure"] = {
158686,
1214733,
},
["Invocation de gardien loup"] = {
158687,
},
["Multiple Sorts - Gardiens loups"] = {
158688,
},
["Phéromones de poisson"] = {
158693,
},
["Effondrement d’entité"] = {
158703,
158705,
},
["Zone des ombres"] = {
158704,
158711,
158848,
158852,
183161,
183162,
183762,
190818,
},
["Terre protectrice"] = {
158706,
158707,
},
["Summon Spirit 001"] = {
158715,
},
["Enchanteur de Draenor"] = {
158717,
},
["Invocation de figurines d’ombre"] = {
158719,
158854,
},
["Lancer une torche (grenade)"] = {
158720,
},
["End Ship Phase"] = {
158724,
},
["Sur un bateau"] = {
158726,
246946,
246948,
247247,
270719,
276918,
},
["Invocation de figurine d’ombre"] = {
158728,
158853,
},
["Destruction de cuirassé"] = {
158730,
178845,
178853,
},
["Aura de corruption du sang"] = {
158731,
},
["Temporal Disturbance is Near"] = {
158736,
},
["Forgeron de Draenor"] = {
158738,
},
["Ingénieur de Draenor"] = {
158740,
},
["Infirmier de Draenor"] = {
158742,
},
["Pêche de Draenor"] = {
158744,
271664,
271665,
},
["Herboriste de Draenor"] = {
158746,
},
["Scribe de Draenor"] = {
158749,
},
["Joaillier de Draenor"] = {
158751,
},
["Travailleur du cuir de Draenor"] = {
158753,
},
["Mineur de Draenor"] = {
158755,
},
["Dépeceur de Draenor"] = {
158757,
},
["Tailleur de Draenor"] = {
158759,
},
["Archéologue de Draenor"] = {
158763,
},
["Cuisinier de Draenor"] = {
158766,
},
["Initié du trésor gelé"] = {
158767,
},
["Velen annule Poigne mortelle"] = {
158787,
},
["Sujet : image de l’archimage Vargoth"] = {
158791,
},
["Don de Gul’dan"] = {
158799,
},
["Ame fauchée"] = {
158800,
158974,
},
["Peau empoisonnée"] = {
158806,
158808,
1295095,
1295096,
},
["Trait spectral"] = {
158809,
177287,
},
["Wolf Shled: Rope to Left Side"] = {
158814,
},
["Wolf Shled: Rope to Right Side"] = {
158815,
},
["Summon Spirit 000"] = {
158817,
},
["Invocation de Qiana"] = {
158818,
},
["Ice Fury Death Visual"] = {
158820,
},
["Ice Block Shatters Visual"] = {
158822,
},
["Pierre de foyer luminescente"] = {
158825,
171258,
171259,
171324,
171325,
171326,
},
["Ice Block Start Visual"] = {
158826,
},
["Ping Ner'zhul"] = {
158829,
},
["Ténèbres intérieures"] = {
158830,
158844,
158845,
158846,
401344,
},
["Sorcier Ping Velen"] = {
158832,
},
["Sorcier Ping Ner’zhul"] = {
158833,
},
["Summon Wizards Duel Target"] = {
158835,
},
["Warm Up Frostfire Finale Scenario"] = {
158837,
},
["Entraves sacrées"] = {
158838,
422244,
1233178,
1233269,
},
["Rayon de Ner’zhul"] = {
158840,
},
["Rayon de Velen"] = {
158841,
},
["Shamanstone Visual Effect"] = {
158842,
},
["Garrison Event"] = {
158843,
},
["Mod Aura Vision - Quest Zone-Specific 2"] = {
158847,
159198,
211295,
364316,
},
["Owynn Visual/Pause Aura"] = {
158858,
},
["En direction du front"] = {
158869,
158870,
},
["Utility Belt Visual Male"] = {
158875,
},
["Souffle de coup critique"] = {
158877,
158880,
158892,
158907,
},
["Souffle de hâte"] = {
158878,
158893,
158895,
158908,
},
["Souffle de maîtrise"] = {
158879,
158894,
158909,
},
["Souffle de polyvalence"] = {
158881,
158896,
158911,
},
["Don de coup critique"] = {
158884,
158887,
158899,
158914,
},
["Don de hâte"] = {
158885,
158900,
158902,
158915,
},
["Don de maîtrise"] = {
158886,
158901,
158916,
},
["Détruire le grill"] = {
158888,
},
["Don de polyvalence"] = {
158889,
158903,
158918,
},
["Souffle de Maîtrise"] = {
158910,
},
["Don de Maîtrise"] = {
158917,
1266967,
},
["Invocation de Nisha"] = {
158921,
258266,
309503,
},
["Forcer le créateur de démon à chevaucher Haratha"] = {
158922,
},
["Invocation de Manduil"] = {
158930,
},
["Invocation d’Elandra"] = {
158932,
},
["Invocation de cristal"] = {
158933,
165618,
},
["Juxtaposition temporelle"] = {
158935,
176849,
},
["Invocation de Kaelynara"] = {
158937,
},
["Venin frappe-de-mort"] = {
158939,
158940,
176072,
243120,
243121,
},
["Orlana Casting Visual"] = {
158941,
},
["Achievement"] = {
158942,
},
["Borgal's Totem Active Visual"] = {
158944,
},
["Attribuer un haut fait"] = {
158945,
},
["Pas d’amélioration pour toi !"] = {
158946,
},
["Entropie"] = {
158947,
165103,
165116,
296895,
296898,
296902,
296903,
296904,
296905,
312934,
314345,
314349,
423393,
457456,
457465,
1261684,
},
["Défi du Mastchoudonte"] = {
158948,
},
["Garrison - Event - Attack - Torch - Building Burning"] = {
158949,
},
["Larme abyssale"] = {
158952,
158978,
},
["Râle des anciens"] = {
158956,
159053,
},
["File d’attente pour Pierre-Verte"] = {
158957,
},
["File d’attente pour Unga Ingou"] = {
158958,
},
["File d’attente pour La crypte des Rois oubliés"] = {
158959,
},
["File d’attente pour Arène de l’Annihilation"] = {
158960,
},
["File d’attente pour Une bière foudroyante"] = {
158961,
},
["File d’attente pour L’assaut de Zan’vess"] = {
158962,
},
["File d’attente pour Festival de Brasse-Lune"] = {
158963,
},
["File d’attente pour La chute de Theramore"] = {
158964,
442469,
442471,
},
["File d’attente pour Une dague dans la nuit"] = {
158965,
442470,
442472,
},
["File d’attente pour Bataille en haute mer"] = {
158966,
442475,
442476,
},
["File d’attente pour Territoire du Lion"] = {
158967,
},
["File d’attente pour Halte de la Domination"] = {
158968,
},
["File d’attente pour Un peu de patience"] = {
158969,
442473,
442474,
},
["File d’attente pour Du sang dans la neige"] = {
158970,
},
["File d’attente pour Le sombre cœur de la Pandarie"] = {
158971,
},
["File d’attente pour Les secrets de Ragefeu"] = {
158972,
},
["Summon Unmanned Iron Shredder 001"] = {
158975,
},
["Hover Ogre Mage w. Staff"] = {
158976,
},
["Explosion de gangre-ombre"] = {
158977,
183598,
183634,
183795,
183817,
189430,
219143,
219145,
229060,
},
["Box Art Pose"] = {
158979,
},
["Invocation de Borgal Poing-Funeste"] = {
158980,
},
["To Capture Gul'dan: Portal to Throm'var"] = {
158981,
},
["Morsure corrosive"] = {
158982,
205113,
205114,
432549,
},
["Dark Portal: Run In"] = {
158983,
},
["Dark Portal: Run Through"] = {
158984,
},
["Dark Portal: Run Away"] = {
158985,
},
["[DND] Warlord Zaela Dread Eye Visual"] = {
158990,
},
["To Capture Gul'dan: Quest Complete - Play Scene"] = {
158991,
},
["Repoussement du pilier de feu"] = {
158994,
},
["Gul'dan's Dome Visual"] = {
158995,
164512,
},
["Summon Unmanned Iron Shredder 002"] = {
158996,
},
["Kill Credit 002"] = {
159003,
},
["Ruée du berserker"] = {
159009,
},
["Kaléidoscope B"] = {
159010,
159011,
159012,
159013,
159014,
},
["Taking Aim"] = {
159016,
},
["Debug - Garrison - Push Need - 1-Shot, Gather Water"] = {
159020,
},
["Bouclier de négation"] = {
159026,
},
["Enchaînement de courroux"] = {
159035,
},
["Lancer de multiples sorts"] = {
159038,
159039,
},
["Teleport Visual"] = {
159040,
167050,
286210,
},
["Résistance de Bwu’ja"] = {
159042,
},
["File d’attente pour Bataille en haute mer en mode héroïque"] = {
159047,
},
["File d’attente pour Le sombre cœur de la Pandarie en mode héroïque"] = {
159048,
},
["File d’attente pour Les secrets de Ragefeu (mode héroïque)"] = {
159049,
},
["File d’attente pour Du sang dans la neige en mode héroïque"] = {
159050,
},
["File d’attente pour Une bière foudroyante en mode héroïque"] = {
159051,
},
["File d’attente pour La crypte des Rois oubliés en mode héroïque"] = {
159052,
},
["Ceinture d’outils"] = {
159057,
},
["Utility Belt Visual Female"] = {
159058,
},
["Garrison - Event - Roll Random Event, Stage 2"] = {
159059,
},
["Bwu’ja"] = {
159060,
},
["Liane entravante"] = {
159061,
159064,
169610,
169611,
169617,
},
["Éclats de feu"] = {
159062,
159065,
},
["Summon Shadow Hunter Bwu'ja (Seeking The Truth)"] = {
159067,
},
["Lanières de peau de bête brute"] = {
159069,
},
["Kargath Trigger"] = {
159070,
159073,
},
["Garrison - Event - Clear Random Event Worldstates"] = {
159071,
},
["Cosmetic Corrutped Growth"] = {
159072,
},
["Champ d’araignées"] = {
159076,
159181,
},
["Garrison - Event - Attack - Place Bomb"] = {
159077,
},
["Lance-tir"] = {
159084,
},
["Loading Chain Visual"] = {
159086,
},
["Ecorce de fer"] = {
159089,
195041,
},
["Cartouches incendiaires"] = {
159090,
256201,
},
["Cartouches de mortier"] = {
159092,
},
["Cartouches de napalm"] = {
159093,
},
["Cosmetic Aura"] = {
159095,
165942,
167079,
180047,
303973,
425743,
427101,
468738,
},
["Bouclier terrestre"] = {
159096,
294282,
},
["Tir de napalm"] = {
159097,
159316,
},
["Oglom the Arm: Steam from Forge"] = {
159099,
},
["Hallucinations"] = {
159102,
159109,
163592,
164694,
182791,
199579,
203152,
203382,
203515,
203516,
280752,
},
["Éclats de résonance"] = {
159106,
159108,
},
["Acide-dorsal"] = {
159118,
},
["Flaque d’acide-dorsal"] = {
159119,
159121,
159686,
},
["Projected  Texture Test Bug - EP"] = {
159120,
},
["Summon Bwu'ja (The Shadow Gate)"] = {
159122,
},
["Scène de la cage est"] = {
159126,
},
["Scène de la cage sud"] = {
159127,
},
["Invocation de Bwu’ja"] = {
159132,
159143,
243356,
243615,
251185,
},
["Hache fracassante"] = {
159137,
},
["Torsion de l’ombre"] = {
159145,
},
["Void Idle Cosmetic 01"] = {
159146,
},
["Garrison - Event - Roll Random Event, Stage 1"] = {
159149,
},
["Garrison - Event - Roll Random Event, Stage 3"] = {
159150,
},
["Hache fracassante de Rexxar"] = {
159152,
},
["Chasser"] = {
159153,
202576,
202579,
202656,
},
["Bloody Explosion (No Vertex Color)"] = {
159155,
},
["Cyclone arcanique"] = {
159157,
159162,
159163,
161335,
162343,
167003,
167004,
167005,
},
["Phase Transition Safe Fall"] = {
159160,
161359,
},
["Rylak ensanglanté"] = {
159161,
},
["Maîtrise : Ténacité primordiale"] = {
159164,
},
["Lâcher"] = {
159165,
159166,
267343,
346202,
361520,
361527,
363134,
363158,
372454,
391985,
393390,
},
["Désamorçage d’explosifs"] = {
159168,
159174,
},
["Mousse rampante"] = {
159169,
163590,
164125,
164637,
165494,
165495,
173229,
173272,
173274,
},
["À table !"] = {
159170,
},
["Goinfrerie"] = {
159175,
},
["Blood Bowl Scene"] = {
159176,
},
["Rooftop Hatchet Scene"] = {
159177,
},
["Plaies ouvertes"] = {
159178,
174125,
188400,
210666,
210670,
},
["Invocation de rylak blessé"] = {
159185,
},
["Cosmetic - Quench Blade"] = {
159187,
},
["Garrison - Event - Attack - Under Attack Icon"] = {
159189,
},
["Le Recousu"] = {
159190,
},
["Summon Rexxar Summon 001"] = {
159191,
},
["Khadgar Transform"] = {
159196,
},
["Mod Aura Vision - Quest Zone-Specific 02"] = {
159197,
160008,
},
["Étreinte d’âme"] = {
159201,
258113,
258119,
319298,
1290604,
1290609,
1290610,
},
["Ghost Image Cosmetic"] = {
159209,
170301,
216360,
},
["Garrison - Event - Attack - Bomb Exploded"] = {
159210,
},
["Baston de monstres"] = {
159213,
160135,
174838,
177815,
},
["Tempête solaire"] = {
159215,
159216,
159218,
159221,
159226,
},
["Souffle nécrotique"] = {
159219,
159220,
288376,
324787,
324788,
324816,
329332,
329333,
333488,
333489,
333493,
334674,
337047,
337073,
337074,
337108,
342137,
342149,
342152,
342154,
342163,
382712,
382720,
382805,
383107,
},
["Emote - Lancer de bombes à scories"] = {
159223,
},
["Pourriture"] = {
159228,
163240,
163241,
203095,
203096,
203097,
203535,
203536,
},
["Suppression de Bouclier de négation"] = {
159229,
},
["Grande Ourse"] = {
159233,
},
["Marque des Sire-Tonnerre"] = {
159234,
159235,
159243,
},
["Marque de la Main-Brisée"] = {
159236,
159239,
},
["Portail tordu de l’ombre"] = {
159237,
},
["Saignement de la Main-Brisée"] = {
159238,
},
["Posture du défenseur"] = {
159241,
271884,
},
["Test: Upgrade Player Garrison"] = {
159244,
},
["Création d’image miroir"] = {
159246,
159247,
160386,
260826,
307170,
},
["Champignon de récupération"] = {
159253,
177820,
},
["Aiguillon de Ganahma"] = {
159254,
166322,
},
["Rune des briseurs gangrenés"] = {
159255,
159279,
},
["Cor de Kairozdormu"] = {
159256,
159281,
},
["Dark Portal: Gul'dan's Freedom"] = {
159260,
},
["Ping Kargath"] = {
159261,
170228,
},
["Tourbillon de glacelame"] = {
159262,
},
["Divine Star area trigger test"] = {
159263,
},
["Cosmetic Water Toss"] = {
159264,
159267,
},
["Frappe arctique"] = {
159266,
},
["Invocation d’un familier"] = {
159268,
159269,
159270,
159271,
159272,
159273,
159274,
159275,
263773,
},
["Corruption de froid intense"] = {
159276,
},
["Summon Rexxar Summon 002"] = {
159277,
},
["Speak with Ariok Credit"] = {
159278,
},
["Champignon vivant"] = {
159280,
160022,
},
["Dégel"] = {
159284,
159285,
159346,
159347,
159348,
159349,
275810,
422617,
422632,
431131,
},
["Emprise terrestre"] = {
159287,
160398,
160402,
236023,
354900,
354901,
354907,
409724,
410836,
},
["Spores vivantes"] = {
159291,
159463,
324824,
},
["Spores de récupération"] = {
159292,
159426,
},
["Mini Restes"] = {
159296,
},
["Jauge de champignons"] = {
159299,
},
["Remplir la jauge de champignons"] = {
159300,
},
["Pressage"] = {
159303,
159305,
159306,
159614,
161549,
161550,
161551,
161554,
161557,
162225,
162226,
162235,
162237,
162240,
271831,
292794,
343833,
1231426,
1266800,
1283802,
1287548,
},
["Invocation de grand final rylak"] = {
159312,
},
["Retirer le choix"] = {
159321,
},
["Qiana/Olin Credit"] = {
159324,
},
["Incendiary Cancel"] = {
159331,
},
["Volonté de fer"] = {
159336,
159337,
175429,
214105,
315532,
315933,
},
["Rexxar lance gobelin"] = {
159351,
},
["Hache de chantefroid lié aux glaces"] = {
159354,
},
["Appel de munitions instables"] = {
159355,
},
["Grésil"] = {
159356,
},
["Flammes de forge"] = {
159364,
159368,
338157,
358728,
359033,
},
["Dialog Trigger"] = {
159369,
},
["Mort d’Urukag"] = {
159371,
},
["Combat prolongé"] = {
159380,
441212,
},
["Rexxar Finale - Stop Rexxar Summon Aura"] = {
159383,
},
["Bombe de Fer"] = {
159386,
168404,
168406,
},
["Techniques de combat avancées"] = {
159388,
},
["Mécanismes de contrôle"] = {
159389,
166313,
},
["Temps de recharge"] = {
159390,
166314,
209442,
},
["Démêler"] = {
159397,
159398,
159399,
159400,
171165,
296823,
421368,
428623,
428625,
428631,
429655,
456571,
1264378,
1264379,
},
["Charge à projection affaiblissante"] = {
159402,
159406,
},
["Invocation d’Ariok"] = {
159403,
161618,
},
["Ariok Summon Aura"] = {
159404,
},
["Brise-combo : Nova de chi"] = {
159407,
},
["Bière fracassante"] = {
159410,
159412,
159413,
159414,
},
["Corbeille de fruits"] = {
159411,
},
["Panier draeneï"] = {
159420,
},
["Voile de Gul’dan"] = {
159435,
164322,
},
["Invocation de chaman sanglant"] = {
159440,
},
["Attaque de l’autel"] = {
159446,
},
["Vérification de Ritualiste sanglant"] = {
159447,
},
["Sack of Draenor Herbs (TEMP)"] = {
159466,
},
["Cosmetic - 6.0 Invasion Ghost Form Aura"] = {
159471,
},
["Ability Timings"] = {
159472,
159512,
159516,
159524,
159529,
159554,
159576,
159590,
159595,
159601,
159694,
159711,
159716,
159719,
159725,
159726,
159779,
159798,
159801,
159917,
159940,
159945,
159950,
159971,
159977,
159983,
159999,
},
["Permanent Feign Death (NO Stun, Untrackable, Immune)"] = {
159474,
188885,
193048,
193842,
196391,
208348,
245302,
246970,
248748,
},
["Morceau de cœur corrompu"] = {
159477,
159478,
},
["Entaille téméraire"] = {
159483,
163750,
163751,
163752,
166377,
166378,
166379,
166380,
184822,
239855,
},
["Chamanisme"] = {
159488,
193876,
},
["Champignon spirituel"] = {
159489,
159499,
159500,
159501,
159570,
160136,
160179,
163138,
163140,
171862,
},
["Bridge Credit"] = {
159491,
},
["Invocation d’un boss"] = {
159505,
262198,
385966,
397775,
415906,
415927,
415933,
415935,
436277,
1221928,
},
["Shattered Hand: Run to Cave"] = {
159506,
},
["Ombrelune : courir à la carrière"] = {
159507,
},
["Blackrock: Run to Tank"] = {
159508,
},
["Grommash : courir au bateau"] = {
159509,
},
["Mouvement ondulant"] = {
159511,
},
["Éclair du Vide"] = {
159514,
159695,
159696,
159698,
160717,
1250600,
},
["Assaut accéléré"] = {
159515,
},
["Explosion pyrotechnique !"] = {
159517,
},
["Chain - Sedated Rylak"] = {
159530,
},
["Horreur d’un autre monde"] = {
159532,
},
["Invocation de loup fantôme"] = {
159533,
310855,
310868,
},
["Don de Yu’lon"] = {
159534,
232879,
},
["Chevauchée du vent"] = {
159535,
201372,
201376,
201381,
201394,
201435,
201447,
390586,
390783,
},
["Cosmetic - SitGround and Eat Meat Breakable"] = {
159549,
},
["Renvoyer un esprit"] = {
159553,
},
["Nuage mortel de Cerus"] = {
159555,
},
["Son de cor de Rexxar"] = {
159559,
},
["Cosmetic - Sit and Eat Meat Breakable Effect"] = {
159560,
},
["Invocation de marchand gobelin"] = {
159563,
159564,
159565,
159566,
},
["Invocation d’Haratha"] = {
159577,
},
["Renvoi d’Haratha"] = {
159578,
},
["Carotte frappée"] = {
159581,
},
["Resource Cost"] = {
159591,
},
["Summon Hungry Wolf 001"] = {
159600,
},
["Corral de Nagrand"] = {
159604,
},
["Nagrand Corral - Remove"] = {
159605,
},
["Jus de crapaud"] = {
159619,
161544,
},
["Sujet : Mulverick"] = {
159622,
},
["Summon Rexxar Final Snip Scene"] = {
159633,
},
["Chasseur de la meute"] = {
159639,
159641,
286001,
286007,
},
["Invisible Creature"] = {
159645,
},
["Retrouver la paix"] = {
159654,
159737,
},
["Caisse de nourriture de Brotoculus"] = {
159664,
},
["Arm Prisoner Scene"] = {
159668,
161978,
},
["Marque de Chanteguerre"] = {
159671,
159675,
159682,
},
["Marque des Loups-de-Givre"] = {
159672,
159676,
159683,
},
["Marque d’Ombrelune"] = {
159673,
159678,
159684,
},
["Marque de Rochenoire"] = {
159674,
159679,
159685,
},
["Arm Prisoner Credit"] = {
159699,
},
["Fire Pillar Target Selector"] = {
159705,
159712,
},
["Pilier de feu activé"] = {
159706,
},
["Fire Pillar Killed"] = {
159717,
},
["Les petits sont libres !"] = {
159718,
161651,
},
["Écailles de pierre"] = {
159733,
},
["Renvoyer un loup fantôme"] = {
159745,
},
["Vagues explosives"] = {
159749,
159750,
159751,
159752,
159755,
159757,
159760,
221235,
221236,
221240,
221241,
221242,
249403,
249404,
249406,
249407,
249408,
1266048,
1266065,
1266067,
},
["Salve d’éclats"] = {
159769,
159775,
159921,
160087,
160088,
160228,
},
["Heurt du tirailleur"] = {
159770,
},
["Bazwix Phase Aura"] = {
159771,
},
["Void Torrent Aura"] = {
159774,
},
["Vitesse du tirailleur"] = {
159780,
},
["Furie de Fer"] = {
159782,
},
["Bouclier du lion"] = {
159783,
},
["Cœur du lion"] = {
159784,
},
["Summon Anima Rexxars Mount 001"] = {
159785,
},
["Peau en fusion"] = {
159786,
159788,
160124,
},
["Sales rats acceptés"] = {
159789,
},
["Hache de la tempête"] = {
159790,
},
["Esprit d’Asha"] = {
159800,
},
["Spawn - Spirit of Asha"] = {
159806,
},
["Marche de Fer"] = {
159847,
159857,
},
["Aide de Loup-de-Givre"] = {
159890,
159891,
},
["Voie des Masse-Sanglante"] = {
159895,
},
["Voie de la Proue de fer"] = {
159896,
},
["Voie du vigilant"] = {
159897,
},
["Voie des cieux"] = {
159898,
},
["Voie du croissant de lune"] = {
159899,
},
["Voie du Rail sombre"] = {
159900,
},
["Voie de la verdure"] = {
159901,
},
["Voie de la Montagne brûlante"] = {
159902,
},
["Rafale givrante"] = {
159904,
},
["Campagne de seigneur de guerre"] = {
159907,
159908,
159909,
159910,
159911,
159912,
159913,
159914,
},
["Frappe de marchefer"] = {
159922,
},
["Ability Timings Targeted"] = {
159933,
},
["Morsure mortelle"] = {
159936,
362413,
},
["Gueule-d’acide"] = {
159939,
},
["Accept Quest \"Downsizing the Darktide\""] = {
159941,
},
["Ring of Fire Scene"] = {
159942,
},
["Guidage d’Asha"] = {
159943,
},
["Défense de marchefer"] = {
159944,
},
["Projection de chaîne"] = {
159947,
159948,
159995,
160061,
160062,
},
["Tir de marchefer"] = {
159949,
},
["Poussière de vie"] = {
159956,
},
["Piétinement trembleterre"] = {
159958,
198073,
209895,
216430,
},
["Carte au trésor : crête de Givrefeu"] = {
159960,
},
["Bannière de guerre marchefer"] = {
159962,
},
["Destinée de marchefer"] = {
159963,
},
["Fire w/ Smoke"] = {
159965,
},
["Bombe marchefer"] = {
159967,
},
["Gangrebombe incendiaire"] = {
159968,
159969,
159980,
168191,
168192,
168198,
168199,
170091,
170092,
170095,
170834,
170835,
170836,
170837,
173210,
173211,
173212,
173546,
174878,
174879,
174880,
178633,
180869,
180870,
180871,
190643,
190644,
190650,
190654,
190656,
190658,
190659,
190661,
190662,
190663,
190665,
190666,
190667,
},
["Mangeur de chair"] = {
159972,
159973,
173245,
},
["Arme croque-roc"] = {
159974,
},
["Choix armurerie/tour des mages"] = {
159975,
160028,
176503,
176587,
},
["Citrouille précieuse"] = {
159978,
},
["Citrouille touchée par le Vide"] = {
159979,
},
["Avant-poste de l’armurerie"] = {
159984,
159985,
160026,
160027,
176505,
176506,
176589,
176590,
180992,
180995,
},
["Avant-poste à tour des mages"] = {
159986,
159987,
160024,
160025,
176508,
176509,
176591,
176592,
180993,
180994,
},
["Projection magnaronique"] = {
159989,
},
["Lightning Beam - The Great Rylak"] = {
159991,
},
["Ring of Fire Credit"] = {
159993,
},
["Aide de loup de givre"] = {
159994,
},
["Spores infestantes"] = {
159996,
163242,
},
["Ed Piper's Base Raid heal"] = {
159998,
},
["Torche marchefer"] = {
160000,
160001,
},
["Summon Anima Final Taxi"] = {
160005,
},
["Arme chauffée à blanc"] = {
160009,
160010,
},
["Réflexes aiguisés"] = {
160011,
261917,
358874,
},
["Quest Bang for Talador Outpost Choice"] = {
160015,
},
["Morsure atroce"] = {
160018,
234669,
242114,
},
["Invocation d’un champignon de récupération"] = {
160021,
},
["Résurrection en cours"] = {
160030,
160031,
160032,
160033,
391110,
},
["Cosmetic - Tend to Pumpkin"] = {
160037,
},
["Agilité primordiale"] = {
160044,
},
["Armure de pierre"] = {
160048,
160049,
},
["Debug - Garrison - Push Need - Attack, Sneaky"] = {
160053,
},
["Debug - Garrison - Push Need - Attack, Approach Building"] = {
160054,
},
["Loup de guerre marchefer"] = {
160055,
},
["Flairer les ennemis"] = {
160056,
},
["Morsure de loup"] = {
160059,
},
["Piqûre mortelle"] = {
160060,
},
["Carapace solide"] = {
160063,
},
["Tir de spores"] = {
160064,
160180,
160254,
173241,
173244,
178696,
178697,
178698,
},
["Poser une mine"] = {
160068,
285344,
285351,
},
["Mine marchefer"] = {
160071,
},
["Lance déchiqueteuse"] = {
160079,
},
["Détecter la vie"] = {
160081,
},
["Sujet : traqueur de gronns Rokash"] = {
160086,
},
["Fleurs cueillies"] = {
160091,
},
["Entaille étripeuse"] = {
160092,
166185,
272106,
369408,
388377,
390194,
396641,
418624,
1233587,
1290138,
},
["Fleurs mystérieuses"] = {
160093,
},
["Suivi du Camoufleur"] = {
160094,
},
["Lancer de boulet de canon"] = {
160095,
261821,
},
["Sujet : Lokra"] = {
160096,
},
["Statue d’ogre"] = {
160105,
},
["Elekk de combat"] = {
160106,
},
["Test - Debug Desaturation Bug - (LWB)"] = {
160108,
},
["Carapace de mère des couvées"] = {
160110,
},
["Toucher brûlant"] = {
160111,
160112,
160354,
174108,
330397,
373869,
},
["Roulade féroce"] = {
160113,
160114,
160116,
160125,
160126,
},
["Take the Hill Credit"] = {
160115,
},
["Kargath Fight Scene"] = {
160117,
},
["Gradins de l’arène"] = {
160118,
},
["Souffle morne"] = {
160119,
},
["Flamboiement de la forge"] = {
160120,
},
["Shadowmoon Garrison Teleport 001"] = {
160121,
},
["Des os pour Tripe-Viande : Lancer les os dans la marmite"] = {
160122,
},
["Test Grow"] = {
160123,
},
["Stamping Presses Animation Trigger"] = {
160127,
},
["Timber! (JP3)"] = {
160130,
},
["Invocation d’un bûcheron de l’Alliance"] = {
160134,
167902,
167969,
168201,
170207,
170500,
},
["Cosmetic - Cower - Recast when out of Combat - MRN"] = {
160139,
},
["Pennon marchefer"] = {
160145,
},
["Shredder Visual"] = {
160146,
},
["Invocation de déchiqueteur"] = {
160148,
165933,
165945,
265179,
265293,
287898,
470825,
},
["Distorsion électrostatique"] = {
160151,
160152,
173000,
173015,
},
["Fusées folles"] = {
160153,
160154,
},
["Task ID: 70987 Test Cast"] = {
160155,
},
["Cosmetic - Ball & Chain (Right Foot)"] = {
160158,
},
["Ride Vehicle - Infinite Range"] = {
160159,
},
["Maraad Cosmetic Weapon"] = {
160160,
},
["Bile cristalline"] = {
160163,
},
["Souffle cristallin"] = {
160164,
},
["Lancer un seau d’eau"] = {
160170,
258656,
},
["Attract Ooze"] = {
160171,
160175,
160176,
},
["Appel d’essaim"] = {
160172,
160173,
316021,
316022,
316023,
316024,
1296473,
},
["Porte en train d’exploser"] = {
160174,
},
["Invocation d’unité de mortiers nains"] = {
160178,
},
["Projectile"] = {
160183,
166803,
167244,
287852,
328004,
328758,
331359,
336101,
427840,
1245360,
1325530,
1325541,
},
["Explosion secondaire"] = {
160185,
},
["Invocation de tireur de mortier nain"] = {
160186,
},
["Armure énergétique"] = {
160188,
},
["Supplantation manuelle"] = {
160189,
},
["Char telaari"] = {
160192,
},
["Portail tellurique"] = {
160196,
171600,
171602,
181914,
181915,
181917,
181918,
185334,
185335,
198818,
199798,
223820,
223821,
},
["Après les mines"] = {
160202,
},
["Set Self to All Phases"] = {
160207,
1234135,
},
["Vortex tellurique"] = {
160212,
},
["Keg Pack Cosmetic"] = {
160213,
},
["<DEPRECATED> Raining Blood Trigger"] = {
160215,
},
["Invocation d’un guetteur de Rangari"] = {
160217,
160220,
},
["Entaille empoisonnée"] = {
160219,
},
["Force Cast - Garrison Trees Summon Loggers - Clearing 001"] = {
160221,
},
["Frappes sanglantes"] = {
160222,
},
["Déclencheur de Frappes sanglantes"] = {
160223,
},
["Explosion d’artéfacts"] = {
160224,
},
["Célérité tellurique"] = {
160230,
160234,
},
["Temps de recharge de Démolisseur wor’var"] = {
160232,
},
["Temps de recharge de char telaari"] = {
160238,
},
["Engin de siège telaari"] = {
160240,
},
["Démolisseur wor’var"] = {
160241,
},
["Pluie mortelle"] = {
160242,
160283,
177293,
280116,
280117,
456338,
456340,
456342,
},
["Bomb Pack Cosmetic"] = {
160249,
272895,
},
["Déplacement oculaire"] = {
160252,
160258,
},
["Badine à feu de Rochenoire"] = {
160253,
168913,
},
["Charge sanglante"] = {
160257,
256144,
292344,
},
["Puissance tellurique"] = {
160267,
},
["Mines After"] = {
160270,
},
["Charge acide"] = {
160271,
160272,
160273,
160280,
},
["Pluie solaire"] = {
160274,
160275,
313136,
313137,
313139,
},
["Ner'zhul Event 2"] = {
160276,
},
["Détonation solaire"] = {
160282,
160288,
160303,
314721,
314722,
},
["Enduit de vif-argent"] = {
160286,
},
["Telaari Tank: Rain of Death - Extra Cosmetic Missiles"] = {
160289,
},
["Onde de choc gelée"] = {
160290,
},
["Enduit de givrefer"] = {
160291,
},
["Traînée d’acide"] = {
160293,
160294,
160295,
174938,
174958,
},
["Lames glaciales"] = {
160296,
},
["Demander une frappe d’artillerie"] = {
160297,
160300,
162333,
163637,
},
["Cosmetic Shaz'gul Void Portal"] = {
160301,
160302,
},
["Shaz'gul Void Portal Summon - Reaver"] = {
160304,
},
["Shaz'gul Void Portal Summon - Voidaxe"] = {
160307,
},
["Shaz'gul Void Portal Summon - Ritualist"] = {
160308,
},
["Traité sur le minage en Draenor"] = {
160315,
},
["Compendium sur les herbes de Draenor"] = {
160319,
},
["Guide du dépeçage sur Draenor"] = {
160321,
},
["Auchindoun Teleporter Visual"] = {
160322,
},
["Griffes empoisonnées"] = {
160323,
160325,
169657,
169658,
172734,
177141,
260018,
465882,
},
["Réplication"] = {
160324,
160341,
178406,
178407,
372425,
372426,
372429,
410026,
411659,
},
["Guide de pêche en Draenor"] = {
160326,
},
["Fishing Guide to Draenor - test"] = {
160327,
},
["Elagage"] = {
160328,
},
["Secourisme en Draenor"] = {
160329,
},
["Tabassage de prisonnier"] = {
160330,
},
["Vortex arcanique"] = {
160338,
163321,
172638,
172639,
221284,
400576,
400577,
1254342,
},
["Bond du zéphyr"] = {
160344,
},
["Ruée toxique"] = {
160345,
252284,
},
["Flaque de venin"] = {
160347,
1303448,
1303450,
1316768,
},
["Esquive d’un train en marche"] = {
160350,
},
["Summon Rune Visual"] = {
160351,
},
["Amanite ardente"] = {
160355,
},
["Tanaan Prisoner: Chain to Left Side"] = {
160356,
},
["Tanaan Prisoner: Chain to Right Side"] = {
160357,
},
["Introduction à la cuisine de Draenor"] = {
160360,
},
["Lactaire aspirant"] = {
160361,
160362,
},
["Make Vehicle"] = {
160363,
},
["Morsure faciale"] = {
160364,
},
["Concassage pétrifié"] = {
160365,
},
["Invocation de mage de guerre"] = {
160366,
},
["Impulsion percutante"] = {
160367,
178418,
},
["Soul Absorption Cosmetic Effect"] = {
160368,
},
["Vitalité de la sangsue"] = {
160372,
},
["Venin corrosif"] = {
160376,
307328,
307367,
308123,
308124,
308873,
1287232,
1296048,
1296565,
},
["Murmures démentiels"] = {
160378,
222046,
222050,
222052,
304774,
305408,
305409,
},
["Destruction invisible"] = {
160380,
165472,
272522,
330936,
},
["Givre cendré"] = {
160383,
},
["Vent pourri"] = {
160384,
},
["Nuda agile"] = {
160385,
},
["Tanaan Prisoner: Chain to Right Side, Dead"] = {
160391,
},
["Déplacement illusoire"] = {
160392,
},
["Forcecast Summon Metamorphic Ooze"] = {
160393,
},
["Invocation de limon métamorphique"] = {
160394,
},
["Force Cast - Khadgar Opens the Portal"] = {
160395,
},
["Larry Test Polymorph Ancient"] = {
160396,
},
["Cosmetic - Ancient On Fire"] = {
160397,
},
["Cosmetic - Ancient Defeated"] = {
160401,
},
["Hache-bec mécanique"] = {
160403,
162209,
},
["Summon - Alliance Garrison Guard"] = {
160404,
},
["Trigger Multi Spell - Garrison Intro (Portal Summons)"] = {
160405,
},
["Onde de choc sismique"] = {
160412,
160414,
335599,
335604,
335637,
335669,
335670,
335676,
335682,
},
["Appel des marées"] = {
160413,
160425,
163755,
163798,
263181,
274713,
297322,
},
["Tuulani Unlock Visual"] = {
160415,
},
["Summon - Alliance Garrison Guard 002"] = {
160416,
},
["Summon - Zipfizzle (Portal Summon)"] = {
160417,
},
["Summon - Packmule (Portal Summon)"] = {
160418,
},
["Summon - Baros Alexston"] = {
160419,
},
["Marteau de la Lumière"] = {
160420,
160426,
427441,
427453,
429826,
1217116,
1235934,
1246643,
},
["Écrasement mental"] = {
160423,
},
["Esprit lucide"] = {
160424,
160678,
},
["Déflagration d’invisibilité"] = {
160428,
},
["Summon - Portal Effects Bunny"] = {
160429,
},
["Apaisant"] = {
160430,
248951,
},
["Réflexes ardents"] = {
160433,
},
["Heurt cendregivre"] = {
160438,
},
["Heurt instable"] = {
160439,
160443,
160458,
160463,
171890,
177949,
260000,
},
["Invisible Weapon"] = {
160440,
},
["Test - Give Sword"] = {
160441,
},
["Heurt de vent pourri"] = {
160442,
},
["Lance-spores"] = {
160446,
163594,
324825,
},
["Viande appétissante"] = {
160448,
160449,
160450,
160459,
160461,
},
["Jouer la scène client : Cordana et Gul’dan acceptent"] = {
160451,
},
["Vents du Néant"] = {
160452,
277055,
381585,
},
["Heurt corrosif"] = {
160457,
},
["Heurt flétrissant"] = {
160462,
},
["Repu et somnolent"] = {
160464,
},
["Client Scene - Cluster Explosions"] = {
160466,
},
["Panique à bord"] = {
160469,
},
["Collect"] = {
160470,
},
["Follower 001"] = {
160471,
},
["Balayage ardent"] = {
160473,
},
["Souffle-flammes"] = {
160479,
160480,
},
["Nagrand Vehicle: Loot Corpses"] = {
160482,
},
["Nagrand Vehicle: Open Objects"] = {
160483,
},
["Sève brûlante"] = {
160484,
160485,
160487,
},
["Missile Swarm Test"] = {
160486,
},
["Mort de Croc-de-Terreur"] = {
160499,
160504,
},
["Artéfact d’A’shran"] = {
160500,
},
["TEST - Kill Credit Highmaul Ogres"] = {
160501,
},
["TEST - Force Kill Credit Highmaul Ogres"] = {
160502,
},
["TEST - Lava Blast"] = {
160507,
},
["Ame tourmentée"] = {
160508,
166452,
188948,
199425,
347148,
},
["Ténèbres envahissantes"] = {
160510,
436704,
},
["Spell"] = {
160511,
},
["TEST - Lava Bomb"] = {
160512,
},
["Pastilles pratiques de plané de Gloria"] = {
160514,
},
["Bond de l’Ombre"] = {
160516,
160517,
},
["Kargath Trigger Cosmetic Aura"] = {
160519,
},
["Jouer la scène client : Dagg libéré"] = {
160520,
160588,
},
["Souffle infâme"] = {
160521,
163973,
163974,
164753,
164754,
172588,
172704,
172732,
220490,
289025,
289026,
395653,
1246182,
1246185,
1246190,
},
["Void Wolf Aura - Vertex Color & Alpha"] = {
160524,
},
["Void Wolf Aura - Eyes and Void Form"] = {
160525,
},
["Void Skeleton Aura"] = {
160530,
160531,
165419,
},
["Givre instable"] = {
160534,
341897,
341904,
341905,
341906,
394819,
394820,
394821,
394823,
426919,
},
["TEST - Lava Grenade Impact"] = {
160536,
},
["Furie intrépide"] = {
160538,
160954,
176786,
},
["Jump Aura"] = {
160556,
160666,
},
["TEST -  Lava Grenade"] = {
160577,
},
["Forcecast Summon Savage Shark"] = {
160579,
},
["Étreinte de l’espoir"] = {
160580,
160583,
},
["Esquive de l’oblitérateur"] = {
160582,
},
["Jugement d’espoir"] = {
160584,
},
["TEST - Fire Vortex"] = {
160585,
},
["TEST - Fire Vortex Impact"] = {
160586,
},
["Faille d’ombre"] = {
160589,
353293,
353294,
353821,
441806,
441808,
455671,
1291185,
1291186,
1291211,
},
["Vent instable"] = {
160591,
},
["Création d’héritage"] = {
160597,
},
["Shattered Hand: Run to Hill"] = {
160601,
},
["Garrison - Event - Attack - Destroyed Icon"] = {
160602,
},
["Libérer les prisonniers"] = {
160604,
160607,
160608,
160609,
160610,
160612,
160613,
160614,
160615,
160616,
160617,
160618,
160619,
160620,
160621,
160622,
160623,
160624,
160625,
160626,
160627,
160628,
160629,
160630,
160631,
160632,
172113,
301534,
301538,
301539,
301540,
301541,
1249239,
},
["Canalisation de prêtre de la serre"] = {
160605,
},
["Dummy Spell - Accept Plant the Flag"] = {
160611,
},
["Garrison - Attack - Enemy - Has Torches (grenades)"] = {
160634,
},
["Forme d’Ombre de prêtre de la serre"] = {
160636,
},
["Flammes instables"] = {
160639,
279899,
279900,
279902,
401394,
1309931,
1309932,
},
["Déguisement de cage"] = {
160640,
174083,
},
["Venin instable"] = {
160642,
423522,
1282288,
1282419,
1292156,
1292157,
1292287,
1292289,
1292576,
1301476,
1301478,
1301481,
1301484,
1310005,
},
["TEST - Fire Jet Pop"] = {
160643,
},
["Déguisement d’arbre"] = {
160645,
323736,
},
["TEST - Fire Jet Pop Impact"] = {
160647,
},
["Projectile abyssal"] = {
160649,
},
["TEST - Comet Attack MAIN"] = {
160651,
},
["Portail du Vide fermé"] = {
160652,
1288106,
},
["Déguisement de mage bicéphale"] = {
160653,
},
["Arme de siège auchenaï"] = {
160655,
},
["Invocation de bûcheron de la Horde"] = {
160657,
},
["Hypnocroak Cosmetics"] = {
160658,
},
["Flammes de Xandros"] = {
160659,
160696,
160697,
160700,
160706,
160709,
},
["Larry Test Polymorph Portal"] = {
160660,
},
["TEST - Summon Trap - JMC"] = {
160661,
},
["Rugissement tremblemur"] = {
160662,
164108,
164109,
164111,
164112,
164113,
164114,
164115,
},
["Fight Started Credit"] = {
160663,
},
["Boîte roulante"] = {
160665,
},
["TEST - Aura of Stealth - JMC"] = {
160667,
},
["Brûlure acide"] = {
160668,
402770,
402771,
},
["TEST - Movement Aura Cast - JMC"] = {
160669,
},
["TEST - Aura of Ghost - JMC"] = {
160670,
},
["Vague de Profanation du Vide"] = {
160673,
},
["Fauche-âme"] = {
160674,
288311,
303909,
},
["Profanation du Vide"] = {
160675,
},
["Canalisation du Vide"] = {
160677,
167217,
170677,
173753,
173754,
207512,
207866,
207873,
236616,
241896,
244806,
245344,
274285,
276941,
287009,
299214,
305531,
310255,
313454,
417495,
447099,
448586,
473829,
1226122,
},
["Bottes fumantes"] = {
160688,
},
["Lueur de caisse"] = {
160691,
},
["Larme de givre"] = {
160693,
},
["Festin élémentaire"] = {
160694,
177951,
259999,
},
["Laser d’Aeluun"] = {
160699,
},
["Garrison - Event - Clear Random Events, Stage 2"] = {
160701,
},
["Éclats de mortier rochenoire"] = {
160702,
160965,
},
["Grenades rochenoires"] = {
160703,
160997,
},
["Obus à tête chercheuse"] = {
160705,
160776,
167688,
},
["Garrison - Event - Clear Random Events, Stage 1"] = {
160707,
},
["Garrison - Event - Clear Random Events, Stage 3"] = {
160710,
},
["Garrison - Event - Roll Random Event, Stage 1 (Force Alternate Stage 1 Attack)"] = {
160713,
},
["Portals Scene"] = {
160714,
},
["Draenei Shackle Visual"] = {
160716,
},
["Burning"] = {
160719,
162977,
164331,
},
["Énergie caustique"] = {
160720,
161242,
},
["Rune en pleine charge"] = {
160721,
174415,
},
["Impact de bombe"] = {
160733,
},
["Vulnérabilité"] = {
160734,
170967,
183239,
383891,
389976,
1257011,
},
["Festin de sang"] = {
160740,
173978,
208230,
216421,
216423,
255239,
},
["Alcool exceptionnel"] = {
160748,
},
["The Might of the Warsong: Client-Side Knockdown"] = {
160751,
},
["Garrison - Event - Roll Random Event, Reset Event Table"] = {
160754,
},
["Mod Scale 140%"] = {
160758,
},
["Create Garrison: Frostfire Ridge Horde"] = {
160767,
},
["The Might of the Warsong: Quest Accept - Play Scene"] = {
160770,
},
["Ankova Credit"] = {
160774,
},
["Gazlowe Kill Credit"] = {
160775,
},
["Cieux noirs ciblés"] = {
160785,
},
["Tronc"] = {
160787,
},
["Ashran Currency Handler"] = {
160798,
},
["Summon - Shelly Hamby  (Portal)"] = {
160800,
},
["Summon - Jarrod Hamby (Portal)"] = {
160801,
},
["Garrison - Attack - Enemy - Has Bombs"] = {
160803,
},
["Garrison - Event - Toggle Stage 2"] = {
160804,
},
["Engager un combat de gladiateurs"] = {
160805,
160806,
160807,
160808,
160809,
},
["Affrontement"] = {
160810,
195425,
232045,
232245,
285758,
1214210,
},
["Shadowmoon Opening"] = {
160811,
},
["Lancer une torche (artillerie)"] = {
160812,
},
["Summon Velen 001 (Walk to Garrison)"] = {
160815,
},
["Corrosion rapide"] = {
160818,
},
["Item - Attacks Proc Critical Strike"] = {
160819,
165835,
165838,
},
["Olin Combat Anim"] = {
160820,
},
["Garrison - Event - Roll Random Event, Stage 2 (Force Artillery)"] = {
160821,
},
["Appeler un broche-tripes"] = {
160822,
},
["Emergement"] = {
160823,
160827,
160833,
},
["Appeler un gratte-les-os"] = {
160824,
},
["Soin de personnage-joueur"] = {
160825,
},
["Summon Karabor Elekk (Walk to Garrison)"] = {
160834,
},
["Force Demon Creator to Ride Elekk"] = {
160837,
},
["Summon Currency Area Trigger"] = {
160842,
},
["Rune Closed Credit"] = {
160849,
},
["Play Client-Side Scene: Iconics Go Up to Top of Hill [Cancel]"] = {
160851,
},
["Summon Maraad 001 (Walk to Garrison)"] = {
160855,
},
["Trigger Multi Spell - Garrison Intro (Walk to Garrison)"] = {
160856,
},
["Summon Yrel 001 (Walk to Garrison)"] = {
160857,
},
["Glande acide"] = {
160858,
},
["Summon Khadgar 001 (Walk to Garrison)"] = {
160859,
},
["[Deprecated] Summon Khadgar 001 (Walk to Garrison) [Deprecated]"] = {
160861,
},
["Summon Cordana Felsong 001 (Walk to Garrison)"] = {
160862,
},
["Ashran Lane Aura"] = {
160866,
},
["Set Health (Uses Override Points) - Emote State: Dead"] = {
160868,
},
["Garrison Attack - Debug Event - Begin"] = {
160870,
},
["Garrison Attack - Debug Event - Start Stage 1"] = {
160871,
},
["Garrison Attack - Debug Event - Progress - Stage 1"] = {
160873,
},
["Garrison Attack - Debug Event - Progress - Stage 2"] = {
160874,
},
["Garrison - Attack - Attack Cleanup"] = {
160875,
},
["Garrison Attack - Debug Event - Progress - Stage 1 and 2"] = {
160876,
},
["Debug - Garrison - Spellbar - Attack Debug Event"] = {
160878,
},
["Scene: Intro Laser"] = {
160882,
},
["Carry Lumber"] = {
160888,
},
["Summon Quartermaster Targetting"] = {
160891,
},
["Invocation de Nazgrel"] = {
160892,
},
["Chain Hurl NPC Knockdown"] = {
160904,
},
["Énergie de K’ara"] = {
160909,
160936,
},
["Dépôt de bois"] = {
160910,
160926,
},
["Mot divin : Barrière"] = {
160912,
160993,
},
["Hélico de Thaelin"] = {
160913,
160975,
},
["Festin des flots"] = {
160914,
173979,
},
["Dilemme constructif : évènement de suivi des écuries - Quête terminée - Alliance 01"] = {
160919,
},
["Dilemme constructif : évènement de suivi de l’atelier - Quête terminée - Alliance 01"] = {
160920,
},
["A Choice to Make: Choice - Stables/Workshop - Alliance"] = {
160921,
},
["Ashran Alliance Currency Turn-in"] = {
160922,
},
["Operation: Surprise Party: Copter Mini-Explosion"] = {
160923,
},
["Play Scene: End Camera"] = {
160931,
},
["Cancel Weather (Rainstorm, Snowstorm)"] = {
160934,
},
["Despawn All Summons (Garrison Intro Only)"] = {
160938,
},
["Dramatic Player Death"] = {
160939,
},
["Operation: Surprise Party: Thaelin's Copter Crash"] = {
160940,
},
["Sujet : Dagg"] = {
160946,
},
["Sujet : Qiana Lunombre"] = {
160947,
},
["Le Haut-fourneau"] = {
160950,
},
["Sujet : Olin Peau-de-Sienne"] = {
160951,
},
["Bouclier d’Yrel"] = {
160955,
},
["Yrel's Glowy Aura"] = {
160956,
},
["Steak d’elekk consistant"] = {
160958,
},
["Jambon de Rochenoire"] = {
160962,
},
["Talbuk caramélisé à la poêle"] = {
160966,
},
["Potamodonte braisé"] = {
160968,
},
["Crêpes de rylak"] = {
160969,
},
["Player Health Tracker - MRN"] = {
160970,
167855,
},
["Saucisses de sabot-fourchu"] = {
160971,
},
["Essence de K’ara"] = {
160972,
160974,
},
["Scorpion à la vapeur"] = {
160973,
},
["Voleur d’œufs"] = {
160977,
161770,
},
["Gobeuse grillée"] = {
160978,
},
["Daube d’esturgeon"] = {
160979,
},
["Croquettes de dormeur tacheté"] = {
160981,
},
["Calamars à la diable"] = {
160982,
},
["Chaudrée de furtifs"] = {
160983,
},
["Terre et mer de Talador"] = {
160984,
},
["Barbecue rochenoire"] = {
160986,
},
["Ragoût givré"] = {
160987,
},
["Surprise de dormeur"] = {
160989,
},
["Sentinelles des Arcanes"] = {
160990,
193936,
},
["Défi !"] = {
160991,
192120,
192121,
},
["Belligérant de l’arène"] = {
160992,
},
["Sentinelle des Arcanes"] = {
160995,
161025,
161057,
161063,
161064,
193931,
193932,
193933,
193934,
193935,
382102,
},
["Crêpes de calamar"] = {
160999,
},
["Chaudrée de Gorgrond"] = {
161000,
},
["Bouillon de croissant-sabre"] = {
161001,
},
["Croissant-sabre grillé"] = {
161002,
},
["Lancer l’œuf sur le sol"] = {
161005,
},
["Illusion de l’Alliance"] = {
161008,
},
["Monter sur la Tourelle"] = {
161012,
165324,
},
["Illusion de la Horde"] = {
161013,
},
["Mo'mor Might Know: Rappelling Rope - Down"] = {
161016,
},
["Mo'mor Might Know: Rappelling Rope Beam"] = {
161018,
},
["Garrison - Event - Danger - Gather at Garrison Owner"] = {
161019,
},
["Cosmetic - Slap"] = {
161022,
},
["Jouer !"] = {
161023,
},
["Play Scene: Ga'nar Arrives at Beach [Flag Quest]"] = {
161024,
},
["Parchemins de Percy"] = {
161028,
},
["Trigger Multispells (Establish Garrison)"] = {
161031,
},
["Présence de K’ara"] = {
161032,
},
["Kill Credit - Shadowmoon Valley 6.0 - Garrison Intro - Establish you Garrison"] = {
161033,
},
["Échelle"] = {
161037,
210874,
263817,
263823,
328712,
342190,
345347,
367678,
431605,
473480,
473481,
},
["Défense de K’ara"] = {
161045,
161048,
161154,
},
["Trigger Multi Spells - Qiana Moonshadow accepts (Follower 001 Mission)"] = {
161050,
},
["Grenade rochenoire"] = {
161060,
161062,
161073,
161150,
161153,
163539,
163742,
},
["Parchemins de Reshad"] = {
161061,
},
["Invocation de Cordana"] = {
161065,
163448,
},
["Maladaar/Liadrin Credit"] = {
161066,
},
["The Others: Summon Caregiver Felaani"] = {
161067,
},
["The Others: Summon Isel"] = {
161068,
},
["Exploding Door Stalker"] = {
161070,
},
["Play Scene: End Orcs"] = {
161071,
},
["Animus frénétique"] = {
161072,
193804,
},
["Alliance Summon Aura"] = {
161074,
},
["Maladaar Summon Aura"] = {
161075,
},
["[INTERNAL] - Destroy Supply Crate"] = {
161076,
},
["Cave Escort Credit"] = {
161078,
},
["Swirling Vortex Restriction Aura"] = {
161079,
},
["Operation: Just Arrowhead - Rangari Arrow Summon Controller"] = {
161081,
},
["Operation: Just Arrowhead - Summon Rangari Arrow Bunny"] = {
161082,
},
["Operation: Just Arrowhead - Rangari Arrow Kill Shot 01"] = {
161083,
},
["Operation: Just Arrowhead - Rangari Arrow Kill Shot 02"] = {
161084,
},
["Scene: Eggtender Thanks"] = {
161086,
},
["Nouveau plan !"] = {
161091,
163927,
163929,
163930,
},
["Agressivité débridée"] = {
161092,
},
["Porter de seau"] = {
161095,
},
["Fissure arcanique"] = {
161096,
388537,
388545,
388546,
388547,
388651,
388653,
454314,
},
["Appel vers l’Au-delà"] = {
161097,
161098,
389478,
},
["Manifestation instable"] = {
161099,
},
["Siphon arcanique"] = {
161101,
224934,
225300,
225304,
227073,
227074,
227075,
227590,
1228100,
1228103,
1231540,
1231543,
1269151,
1269162,
},
["Toile d’araignée"] = {
161105,
161106,
161120,
},
["Yrel Escort Credit"] = {
161107,
},
["Yrel Summon Aura"] = {
161109,
},
["Triomphe de K’ara"] = {
161114,
},
["K'ara's Triumph Visual"] = {
161115,
161116,
161130,
161138,
161151,
},
["Défense transperçante"] = {
161117,
},
["Clear Arena Stands"] = {
161118,
},
["Keli'dan FX Scene"] = {
161119,
},
["Peur gangreprise"] = {
161122,
161124,
161134,
161137,
161139,
161416,
161429,
},
["Quest - Ironfist Harbor - Peon Carrying Supply Crate"] = {
161125,
},
["Quest - Ironfist Harbor - Peon Drop Supply Crate"] = {
161126,
},
["The Others: Summon Hansel Heavyhands"] = {
161127,
},
["Petit croissant-sabre"] = {
161131,
},
["Élixir de clarté"] = {
161135,
},
["Destruction de l’élixir de divinité"] = {
161136,
},
["Départ de Maladaar et Yrel"] = {
161140,
},
["Baiser de l’araignée"] = {
161143,
},
["Play Scene: Epilogue"] = {
161144,
},
["Stand Variation 1 (Medium Priority Anim Kit)"] = {
161149,
},
["Hanz & Franz Doors, Open and loop Opened"] = {
161155,
},
["Arrière-train porcin"] = {
161158,
},
["Munitions rochenoires"] = {
161159,
167709,
167716,
167721,
462036,
},
["Charge Finder"] = {
161160,
},
["Invocation d’Olin"] = {
161166,
},
["Invocation de Liadrin"] = {
161167,
},
["Horde Summon Aura"] = {
161168,
},
["Liadrin Summon Aura"] = {
161169,
},
["Shields Down!: Arkonite Shield - Play Scene"] = {
161171,
},
["Départ de Liadrin et Yrel"] = {
161183,
},
["Shields Down!: Quest Accept 01"] = {
161185,
},
["Shields Down!: Quest Accept 02"] = {
161186,
},
["Shields Down!: Quest Accept 03"] = {
161190,
},
["Poussée du zéphyr"] = {
161191,
161193,
161357,
161428,
161439,
},
["Summon Timothy Leens (Complete Menace in the Mine)"] = {
161194,
},
["Missile Test"] = {
161195,
},
["Heure du repas"] = {
161196,
161530,
161531,
161534,
161539,
161540,
161553,
162415,
163166,
163189,
164014,
},
["Tir de tourelle"] = {
161198,
161500,
200268,
203192,
277621,
},
["Fixation affaiblissante"] = {
161199,
161200,
177660,
},
["Saberon Prisoners - Interaction Spell"] = {
161201,
},
["Série de lacérations"] = {
161206,
},
["Sérum de vilsang"] = {
161207,
161209,
161210,
161233,
161235,
161288,
},
["Rayon de chaîne"] = {
161208,
161271,
164630,
164631,
165259,
165272,
165680,
165681,
165682,
165683,
166827,
166830,
166971,
167113,
167400,
167484,
167485,
167486,
167487,
167501,
167502,
167504,
167505,
167595,
167598,
167599,
167600,
167602,
167603,
167604,
167607,
167609,
167725,
167726,
184284,
184286,
184287,
184288,
189860,
218596,
219071,
226422,
271989,
306749,
312374,
312424,
321769,
321771,
329912,
329914,
329915,
334531,
340119,
346558,
},
["Enchantement de fief"] = {
161211,
},
["Summon Miner 001"] = {
161213,
},
["Summon Miner 002"] = {
161214,
},
["Summon Miner 003"] = {
161215,
},
["Trigger Multi Spell - Miners enter the cave"] = {
161216,
},
["Mot divin : Effet de Barrière"] = {
161217,
},
["Maul Meaty Explosion 01"] = {
161219,
},
["Maul Meaty Explosion 02"] = {
161221,
},
["Croissant-sabre"] = {
161225,
},
["Croissant-sabre énorme"] = {
161226,
},
["Maul Meaty Explosion 03"] = {
161227,
},
["Invocation d’Hédontron"] = {
161228,
161285,
},
["Petit furtif agnathe"] = {
161230,
},
["Petit esturgeon jaune aveugle"] = {
161231,
},
["Petit dormeur tacheté"] = {
161232,
},
["Petite ammonite de feu"] = {
161234,
},
["Entailles étripeuses"] = {
161236,
161239,
161243,
161298,
161309,
162910,
168184,
},
["Petit scorpion de mer"] = {
161237,
},
["Debug - Garrison - Create Townie, Male, Orc"] = {
161240,
},
["Petit grangousier des abysses"] = {
161241,
},
["Area 1"] = {
161244,
},
["Area 2"] = {
161245,
},
["Area 3"] = {
161246,
},
["Area 4"] = {
161247,
},
["Area 5"] = {
161248,
},
["Area 6"] = {
161249,
},
["Marque d’annulation"] = {
161252,
172886,
},
["Assaut primordial"] = {
161256,
171422,
},
["Petit hoki des flots noirs"] = {
161261,
},
["Flame Breath Stalker"] = {
161262,
},
["[PH] Test"] = {
161265,
},
["Hoki des flots noirs"] = {
161266,
},
["Grangousier des abysses"] = {
161267,
},
["Scorpion de mer"] = {
161269,
},
["Ammonite de feu"] = {
161270,
},
["Esturgeon jaune aveugle"] = {
161272,
},
["Dormeur tacheté"] = {
161273,
},
["Furtif agnathe"] = {
161274,
},
["Hoki des flots noirs énorme"] = {
161275,
},
["Enorme grangousier des abysses"] = {
161276,
},
["Scorpion de mer énorme"] = {
161277,
},
["Ammonite de feu énorme"] = {
161279,
},
["Invocation de Bazwix"] = {
161280,
161432,
},
["Esturgeon jaune aveugle énorme"] = {
161281,
},
["Dormeur tacheté énorme"] = {
161283,
},
["Furtif agnathe énorme"] = {
161284,
},
["Chute du Tristerail"] = {
161289,
178486,
},
["Flamme d’Aile-de-Peur"] = {
161291,
},
["Détermination de Tectonique"] = {
161292,
},
["Rage d’Écrase-Fer"] = {
161293,
},
["Rapidité de Croc-Sadique"] = {
161294,
},
["Glitterwing Cosmetics"] = {
161296,
},
["Crachat d’impact"] = {
161299,
161304,
161305,
},
["Chaîne de barre d’attache"] = {
161300,
},
["Crachat collant"] = {
161308,
161310,
161311,
161314,
316361,
396819,
},
["Crachat dégoulinant"] = {
161315,
161316,
161317,
161319,
161321,
161322,
1291993,
1291999,
1292005,
},
["Cosmetic Flamethrower"] = {
161320,
},
["Crachat explosif"] = {
161323,
161324,
161325,
161327,
405492,
405586,
405599,
405600,
405601,
410019,
413068,
},
["Garrison - Orc Male - Carrying Lumber"] = {
161329,
},
["Crachat fécond"] = {
161336,
161342,
161344,
},
["Sauter au deuxième étage"] = {
161347,
},
["Sauter au troisième étage"] = {
161348,
},
["Projection naturelle"] = {
161349,
161350,
},
["Cage de Morketh ouverte"] = {
161352,
},
["Sujet : Lantresor de la Lame"] = {
161361,
},
["Exterminer"] = {
161362,
196142,
203649,
441378,
441416,
441424,
441426,
447954,
},
["Garrison - Attack -  Leadership (Reinforcements) Bar - Alliance"] = {
161374,
},
["Garrison - Attack - Reinforcements Bar - Branch"] = {
161375,
},
["Mordu"] = {
161379,
},
["Bonus d’armure"] = {
161393,
},
["Bonus Armor %"] = {
161394,
},
["Generic - Spawn Alpha (50%)"] = {
161396,
},
["Fusil S.N.U.R.F."] = {
161398,
},
["On échange !"] = {
161399,
},
["Créer Plan de fief : laboratoire d’alchimie, niveau 1"] = {
161400,
164105,
},
["Créer Plan de fief : forge, niveau 1"] = {
161401,
},
["Créer Plan de fief : boutique de gemmes, niveau 1"] = {
161402,
},
["Créer Plan de fief : quartiers du scribe, niveau 1"] = {
161403,
},
["Créer Plan de fief : atelier de couture, niveau 1"] = {
161404,
},
["Créer Plan de fief : cabinet d’enchanteur, niveau 1"] = {
161405,
},
["Créer Plan de fief : tannerie, niveau 1"] = {
161407,
},
["Créer Plan de fief : atelier d’ingénierie, niveau 1"] = {
161408,
},
["Arnokk Area Discovery"] = {
161410,
},
["Projection de magie : Givre"] = {
161411,
172747,
172813,
177709,
},
["Garrison - Fishing Shack - Create Fish Shipment"] = {
161412,
},
["Bling-o-tron 5000"] = {
161414,
162218,
},
["Commencer le combat"] = {
161415,
161426,
317307,
317319,
},
["Immunité des Ogres"] = {
161417,
},
["Teach Taxi Node: Wor'gol"] = {
161419,
},
["Invocation de Morketh"] = {
161420,
162188,
162189,
162192,
162331,
},
["Tracking Aura"] = {
161421,
331513,
353283,
},
["Dans la fosse"] = {
161423,
178129,
1308041,
},
["Tracking Aura Remove"] = {
161424,
},
["Tubercule de racine étoilée"] = {
161427,
161495,
},
["No Mirror Image Test"] = {
161434,
},
["Création de lys étoilé en parfait état"] = {
161435,
},
["Poison Spit Periodic Buff"] = {
161436,
},
["Mission : patrouille de Givrefeu"] = {
161438,
},
["Illusion d’Ombrelune"] = {
161440,
},
["Sort de déclenchement de serviteur"] = {
161441,
163410,
},
["Annuler sort de déclenchement de serviteur"] = {
161442,
163411,
},
["Crachat rebondissant"] = {
161443,
161444,
161451,
161453,
161462,
},
["Bave de décomposition"] = {
161445,
},
["Test for Jon"] = {
161454,
},
["<Recipe Template>"] = {
161455,
},
["AI Minion Clear Target"] = {
161456,
},
["Gelée rebondissante"] = {
161465,
161466,
161467,
161468,
161470,
},
["Limon rebondissant"] = {
161471,
161472,
161473,
161475,
161476,
161478,
},
["Compensation aveugle"] = {
161474,
161479,
161502,
176773,
176776,
249681,
249682,
249684,
249852,
},
["Instabilité rebondissante"] = {
161480,
161481,
161482,
161483,
161485,
},
["Défenseur zélé"] = {
161493,
},
["Passer le temps de construction du bâtiment de fief - Grande parcelle 1"] = {
161494,
},
["Graine rebondissante"] = {
161503,
161504,
161505,
161507,
},
["Souffle fétide"] = {
161509,
215820,
215825,
251355,
261716,
290241,
1244834,
1258594,
},
["Lumière de la vérité"] = {
161513,
161515,
209196,
335059,
},
["Suspendu"] = {
161514,
161516,
222077,
222093,
250549,
253963,
255159,
255160,
326416,
},
["Souffle fragmentaire"] = {
161517,
161519,
161520,
},
["Souffle salissant"] = {
161521,
161524,
161525,
161526,
161528,
171233,
},
["Mannequin d’entraînement mécanique"] = {
161522,
},
["Shooting Gallery Client Scene"] = {
161523,
278470,
},
["Quitter la tourelle"] = {
161529,
},
["Spore volatile"] = {
161532,
},
["Alchemist's Cauldron"] = {
161535,
},
["Clear Tiger Pits Teleport"] = {
161536,
161537,
178130,
178131,
},
["Spawn K'ara Visual"] = {
161538,
},
["Mal de l’ombre"] = {
161542,
170694,
170695,
},
["Invocation de Nadur"] = {
161546,
},
["Élixir de gueule-de-loup"] = {
161548,
},
["Garrison - Orc Male - Carrying Stone"] = {
161555,
},
["Arrachage de plume"] = {
161556,
},
["Énergie diffusée"] = {
161558,
161588,
161589,
},
["Ping Peon"] = {
161566,
},
["Souffle chargé"] = {
161569,
161572,
162239,
162254,
},
["Ping Peasant"] = {
161573,
},
["Énergie débordante"] = {
161574,
161576,
161612,
161700,
163471,
163473,
173029,
263972,
390218,
394195,
},
["Impact chargé"] = {
161575,
161579,
161580,
},
["Saccage du Vide"] = {
161590,
},
["Spore Spawn"] = {
161593,
},
["Piétinement de Fer"] = {
161602,
161603,
161604,
161615,
161616,
161617,
},
["Bol de sang"] = {
161606,
},
["Fissure : étincelles"] = {
161607,
},
["Sort de fleur"] = {
161609,
165960,
165966,
165973,
165976,
},
["Pylon Spell Effect"] = {
161614,
161638,
},
["Altercation à l’autel : aura d’invocation"] = {
161625,
},
["Saberon Follower - Interaction Spell"] = {
161628,
},
["Bombe en fusion"] = {
161630,
161631,
161634,
161635,
},
["Ralentissement givrant"] = {
162059,
162062,
162065,
162066,
162080,
},
["Ping Pylon - Insert Crystal [INTERNAL ONLY]"] = {
161636,
},
["Sur l’autel"] = {
161637,
},
["Apparition de fragment"] = {
161639,
},
["Écailles électrifiées"] = {
161640,
214480,
214481,
256111,
256113,
272658,
272659,
},
["Paonneau royal"] = {
161643,
},
["Porte un cristal"] = {
161644,
},
["Caméléon"] = {
161645,
163702,
163703,
163704,
165400,
165453,
165454,
165457,
},
["Invocation d’un fragment de géode"] = {
161649,
},
["Summon Root Effect Bunny"] = {
161657,
},
["Trigger Multi Spells - Clip King Deathbloom Complete"] = {
161658,
},
["Tonnerre retentissant"] = {
161659,
161660,
161662,
161663,
},
["The Chase Continues: Summon Aura (H)"] = {
161666,
},
["The Chase Continues: Summon Aura (A)"] = {
161667,
},
["Shields Down!: Arkonite Crystal Explosion"] = {
161669,
},
["Invocation de Hataaru"] = {
161671,
165611,
},
["Mo'mor Might Know: Rappelling Rope - Up"] = {
161672,
},
["Charging Up"] = {
161673,
161674,
},
["Lance explosive"] = {
161675,
163445,
189460,
189463,
229052,
229053,
229055,
},
["Dilemme constructif : évènement de suivi des écuries - Quête terminée - Horde 01"] = {
161681,
},
["A Choice to Make: Workshop Tracking Event Quest Complete - Horde 01"] = {
161682,
},
["A Choice to Make: Choice - Stables/Workshop - Horde"] = {
161683,
},
["Disparition de Hataaru"] = {
161685,
},
["Invocation de l’archimage Khadgar"] = {
161686,
161737,
161749,
161752,
161753,
180394,
182193,
199896,
},
["Ping Tiger"] = {
161687,
161688,
},
["Gémissement lugubre"] = {
161689,
},
["Compétence de fief"] = {
161691,
},
["Supplanter la compétence de fief"] = {
161693,
161694,
162130,
162131,
},
["Bleeding Hollow: Khadgar Leaves"] = {
161695,
},
["Statue cosmétique de Rochemagma"] = {
161696,
161698,
},
["Frères de pierre"] = {
161697,
},
["Invocation de gardien du Kirin Tor"] = {
161704,
161751,
},
["Effets de bonus du pylône principal"] = {
161706,
},
["Disenchant Helper (DO NOT DISPLAY)"] = {
161710,
},
["En-cas"] = {
161711,
},
["Œil du tigre"] = {
161716,
196607,
196608,
282716,
284678,
},
["Effets de bonus du pylône secondaire"] = {
161720,
},
["Effets de bonus du pylône tertiaire"] = {
161721,
},
["Portail"] = {
161722,
161727,
162394,
162395,
162659,
162792,
162793,
162797,
163554,
163560,
163562,
163563,
163564,
163565,
163624,
163625,
163639,
163640,
172474,
172477,
172479,
172482,
172485,
172486,
177791,
177792,
177793,
177795,
177796,
183009,
183010,
185996,
195835,
200886,
213358,
216299,
220365,
227391,
229136,
232642,
233343,
245804,
250590,
255746,
303468,
303469,
306515,
312176,
312178,
323343,
326775,
326776,
326777,
326778,
329244,
329246,
329248,
333060,
334109,
334415,
334427,
335564,
341125,
342643,
343140,
362779,
369903,
389545,
416102,
416761,
448197,
448199,
448210,
460053,
460382,
462501,
471271,
1224043,
1227635,
1229522,
1230344,
1230597,
1230598,
1231036,
1233921,
1233934,
1233971,
1233975,
1235241,
1235242,
1237150,
1239596,
1241418,
1245598,
1247033,
1259858,
1259884,
1266015,
1266194,
1266198,
1266202,
1268894,
1268909,
1268911,
1268927,
1270119,
1270127,
1270128,
1275544,
1283520,
1283521,
1284540,
1284545,
1290753,
1311052,
1311728,
1311749,
1311753,
1311770,
1311779,
1311789,
1319653,
1320019,
1320547,
1320621,
1321347,
1324000,
1324047,
1324129,
1324275,
},
["Harmonisation de l’essence"] = {
161724,
375722,
},
["Invocation du pylône principal"] = {
161725,
},
["Invocation du pylône secondaire"] = {
161726,
},
["Invocation du pylône tertiaire"] = {
161728,
},
["Ramassable"] = {
161733,
},
["Pack Boar"] = {
161734,
},
["Summon Ironbarb Skyreaver Vehicle"] = {
161738,
},
["Envoyer en mission d’alchimie"] = {
161739,
},
["Cosmetic - SitChairLow and Eat Meat Breakable"] = {
161740,
},
["Invocation de Luminrath"] = {
161741,
162384,
},
["Tenir la pancarte"] = {
161764,
},
["Hache en fer"] = {
161765,
},
["6FX Bonfire"] = {
161766,
},
["Orbe gardien"] = {
161767,
161768,
215900,
215901,
},
["Bleeding Hollow: Kilrogg Reveal"] = {
161771,
},
["Souffle incinérant"] = {
161772,
161882,
161883,
161884,
},
["Gaz putride"] = {
161774,
240870,
240871,
},
["Extracteur de gaz de goren"] = {
161775,
},
["Invocation de l’adjurateur Luminrath"] = {
161776,
161777,
161897,
162326,
162327,
162328,
},
["Regard du prince noir"] = {
161780,
},
["Felbark Spawn Cosmetics"] = {
161782,
},
["Void Precast Omni"] = {
161783,
},
["Bain de flammes"] = {
161784,
209250,
304392,
378066,
378067,
},
["Hand Attachment Point"] = {
161785,
},
["Debug - Garrison - Impose Need, Enemy Objective (Run) Self"] = {
161786,
},
["Traité sur la calligraphie en Draenor"] = {
161789,
},
["Garrison - Attack - Lightning Strike - Cosmetic"] = {
161790,
283299,
},
["Invocation de serviteur astral"] = {
161793,
},
["Coeur des Valeureux"] = {
161795,
},
["Souffle tonnant"] = {
161796,
161801,
165817,
171900,
171902,
171914,
371276,
},
["Invocation d’astronome lunepâle "] = {
161799,
},
["Venin de givre"] = {
161809,
},
["Crachat nocif"] = {
161811,
161824,
161827,
161833,
176035,
176037,
204970,
204973,
204974,
204976,
474069,
474072,
},
["Tonnerre crépitant"] = {
161814,
161815,
161817,
161819,
197324,
197326,
203201,
409834,
},
["Invocation d’excavateur gobelin"] = {
161829,
161830,
161831,
161832,
},
["Fournitures d’ingénieur"] = {
161836,
},
["Toile fil-de-glace"] = {
161844,
161852,
},
["Tonnerre grondant"] = {
161845,
161848,
161849,
161871,
273076,
273077,
280400,
392640,
392641,
392642,
454026,
1316716,
},
["Wrenchwrecker's Inventory Report"] = {
161864,
},
["Skaggit's Inventory Report"] = {
161866,
},
["Invocation de diablotin agaçant"] = {
161872,
},
["Tonnerre en cascade"] = {
161873,
161874,
161875,
161876,
},
["Le fracas du tonnerre"] = {
161877,
161878,
161879,
161881,
312737,
312742,
312744,
313750,
313753,
313755,
},
["Garrison - Cosmetic - Orc - Accessory"] = {
161885,
},
["Valider"] = {
161888,
162187,
162193,
162194,
162329,
162782,
162933,
162934,
162936,
},
["Champ de perturbation"] = {
161889,
161934,
162325,
162779,
254771,
},
["Terrain givré"] = {
161894,
178583,
},
["Vomissement de givre"] = {
161895,
161896,
},
["Invocation de Khadgar"] = {
161898,
161916,
189902,
191739,
202367,
230064,
},
["Take the Hill: Summon Aura"] = {
161899,
},
["Rune de briseur gangrené"] = {
161901,
},
["Garrison - Force Banter"] = {
161908,
},
["Vomissement de feu"] = {
161914,
161915,
162088,
163421,
163423,
170460,
170463,
},
["Generic - Face Random StringID (100 yds)"] = {
161917,
},
["Sol enflammé"] = {
161918,
163422,
},
["Fureur du redresseur de torts"] = {
161919,
165903,
326470,
},
["Generic - Burning Blade Blademaster Back Banner (Orc Male)"] = {
161926,
},
["Generic - Burning Blade Blademaster Back Banner (Orc Female)"] = {
161927,
},
["Not Without My Honor: Horde - Open Fake Chest Kill Credit"] = {
161928,
},
["Mâchouille perforante"] = {
161932,
161933,
170487,
170489,
171231,
},
["Invocation de l’abjuriste Belmara"] = {
161935,
161936,
161942,
162780,
162781,
162786,
},
["Mâchouille fracassante"] = {
161937,
161939,
},
["Validate"] = {
161941,
},
["Discipline sur le front"] = {
161945,
},
["The Crone: Summon Reshad Actor Outro"] = {
161951,
},
["Arrivée de la Terreur des ombres"] = {
161954,
},
["Mâchouille gloutonne"] = {
161955,
161967,
},
["Invocation de manifestant gobelin"] = {
161958,
161959,
161960,
161961,
161962,
161964,
},
["Invocation d’Apparition noire"] = {
161963,
},
["Invocation du contremaître Thazwix"] = {
161965,
},
["The Crone: Summon Percy Actor Outro"] = {
161966,
},
["Supprime tous les changements de forme, transformations et images miroir."] = {
161969,
},
["Morsure transperçante"] = {
161970,
161971,
1216985,
1271749,
1290565,
},
["Sergeant Create Area Trigger"] = {
161976,
},
["Strike Broken Scene"] = {
161977,
},
["Morsure gloutonne"] = {
161979,
161982,
272192,
278671,
},
["Weapon Visual"] = {
161983,
161991,
161992,
161994,
161998,
161999,
174112,
174113,
174114,
175311,
175312,
175316,
177850,
377318,
383160,
},
["Rage de fer"] = {
161985,
},
["Saccageur de Fer"] = {
161987,
161989,
162000,
162458,
162459,
169087,
186246,
},
["Cosmetic Green Fire - MRN"] = {
161988,
179802,
},
["Aura de pistage Hataaru"] = {
161993,
},
["Cosmetic Fel Fireball"] = {
161995,
},
["Tapis roulants"] = {
162011,
},
["Inspiration héroïque"] = {
162026,
184264,
234042,
299825,
466529,
},
["Captain Create Area Trigger"] = {
162027,
},
["Ame imprégnée"] = {
162028,
},
["Lunarblossom Visual"] = {
162029,
},
["Disparition de tous les pylônes"] = {
162053,
},
["Invocation : Zukaza"] = {
162054,
},
["Lance tournoyante"] = {
162055,
162057,
162058,
},
["Jugement du geôlier"] = {
162056,
},
["Summon Frost Wolf Taxi"] = {
162072,
},
["Queue"] = {
162073,
255372,
255373,
},
["Anneau embrasé"] = {
162078,
175371,
},
["Froides défenses"] = {
162079,
162081,
},
["L’impact"] = {
162082,
162101,
162102,
162104,
},
["Permanent Feign Death (Burned)"] = {
162084,
166794,
},
["Hache en fer imprégné"] = {
162085,
162090,
162091,
162092,
162097,
},
["Garrison - Attack - Assign Invasion Kill Credit"] = {
162094,
},
["Scene: Gyrocopter Carry Crate"] = {
162103,
},
["Torche enflammée"] = {
162110,
},
["Frappe trancheterre"] = {
162111,
},
["Un rendez-vous dans la caverne : invocation de Lantresor de la Lame"] = {
162115,
},
["Guide : Désengagement"] = {
162116,
},
["Arrivé à Gor’mas"] = {
162117,
},
["Cosmetic - Fire FX - Smoldering"] = {
162121,
180075,
},
["Oblitération intelligente"] = {
162123,
},
["Oblitérateurs intelligents"] = {
162124,
162223,
162690,
162730,
},
["Sol effondré"] = {
162125,
},
["Scene: Recovercopter Carry Crate"] = {
162126,
},
["Warm Up Fate of Karabor Scenario"] = {
162129,
},
["Maîtrise des choix"] = {
162134,
171738,
183257,
},
["Méca-sanglier de givre réaliste"] = {
162135,
162210,
},
["Despawn Self and Summons"] = {
162159,
},
["Phase 2 - Leap"] = {
162161,
},
["Terrain surélevé"] = {
162162,
},
["Trigger Borka to Charge"] = {
162164,
},
["Bouquet de roquettes"] = {
162167,
162385,
162386,
},
["Grappling Hook and rope aura"] = {
162168,
},
["Grappin et corde"] = {
162169,
162173,
162330,
},
["Meilleure position"] = {
162171,
162571,
},
["Immobilisation entre changements de position"] = {
162172,
},
["Suivi de la récupération de fournitures"] = {
162176,
162177,
162931,
162932,
},
["Suivi du recouvrement de biens précieux"] = {
162178,
162179,
162928,
162929,
},
["Suivi de percée par la force"] = {
162180,
162181,
162926,
162927,
},
["Projection de magie : Ombre"] = {
162184,
163580,
},
["Projection de magie : Feu"] = {
162185,
163582,
172685,
},
["Projection de magie : Arcanes"] = {
162186,
162397,
162398,
},
["Méca-solaires cyber-génétiques"] = {
162195,
},
["Méca-solaires à vision nocturne"] = {
162196,
},
["Méca-solaires à plasma"] = {
162197,
},
["Méca-solaires tranchegarde"] = {
162198,
},
["Déchiqueteur de Déchiquefer"] = {
162199,
},
["Kit de planeur gobelin"] = {
162204,
},
["Plumerang de Findle"] = {
162205,
},
["Camoufleur 54"] = {
162207,
},
["Couteau gnome ultime"] = {
162208,
169140,
},
["Centrifugeuse spatiotemporelle"] = {
162216,
},
["Télépétoire"] = {
162217,
},
["Balayage bondissant"] = {
162227,
190297,
190298,
194881,
207876,
1251569,
},
["Armure incendiaire"] = {
162231,
177704,
177705,
306015,
334456,
},
["Invocation de gardien crapaud"] = {
162241,
},
["Morsure du démon"] = {
162243,
190226,
344859,
472554,
},
["Armure calcinée"] = {
162249,
},
["Parchemin"] = {
162250,
174779,
275480,
275628,
},
["Artéfact de Cognefort"] = {
162253,
162255,
162266,
},
["Scene: Morketh Runs Off"] = {
162260,
},
["Renvoyer les grenouilles boueuses"] = {
162262,
},
["Éclats d’os"] = {
162265,
259479,
},
["Quête - Explosion de portail de mage, partie 1"] = {
162267,
},
["Destruction du portail"] = {
162268,
164131,
},
["Scene: Morketh Scale Wall"] = {
162269,
},
["Challenge of the Masters: Blade Pulled Horde Kill Credit"] = {
162272,
},
["Faire montre de « pitié »"] = {
162273,
170792,
},
["La montagne vivante"] = {
162287,
},
["Accrétion"] = {
162288,
162893,
356305,
364569,
407876,
411932,
},
["Arme renforcée"] = {
162293,
162336,
162337,
},
["Couper jusqu’à l’os"] = {
162295,
222789,
1270709,
1270840,
},
["Pluie d’acide"] = {
162298,
162299,
162300,
162301,
310385,
325782,
330647,
1227495,
1307485,
1307496,
1307497,
1307500,
1307503,
1307504,
1307506,
1307507,
},
["Pierre vivante"] = {
162302,
162303,
162305,
162307,
},
["Transmorphosé"] = {
162313,
290218,
290886,
290908,
290911,
290918,
290921,
290924,
290927,
290930,
290933,
290936,
290939,
290942,
290945,
290948,
290951,
290954,
290958,
290961,
290964,
290967,
290970,
290976,
290979,
290982,
290985,
290988,
290991,
290994,
290997,
291000,
291003,
291006,
291009,
291012,
291015,
291018,
291021,
291024,
291027,
291030,
291033,
291036,
291039,
291042,
291045,
291048,
291051,
291054,
291057,
291631,
291632,
291633,
291634,
291635,
291636,
291637,
291638,
291639,
291640,
291642,
291643,
291644,
291645,
291646,
291647,
291648,
291649,
291650,
291651,
291652,
291653,
291654,
291655,
291656,
291657,
291658,
291659,
291661,
291662,
291663,
291664,
291665,
291666,
291667,
291668,
291669,
291670,
291671,
291672,
291673,
291674,
291675,
291676,
291677,
291678,
291679,
},
["Sauf-conduit"] = {
162315,
},
["Détruire le cristal astral"] = {
162316,
},
["Quest Complete - Tracking Quest - Stealthed Rangari"] = {
162317,
},
["Rugissement surpuissant"] = {
162321,
312428,
},
["Permanent Feign Death (Untrackable, Uninteractible, Immune)"] = {
162323,
},
["Bombe de jovite"] = {
162332,
177455,
},
["Grenade fumigène"] = {
162334,
261694,
},
["Gel des poumons"] = {
162339,
},
["Barrage cristallin"] = {
162346,
162347,
162370,
162371,
452205,
452210,
452934,
454011,
},
["Marquer les catapultes"] = {
162352,
162354,
162376,
162430,
162515,
162550,
},
["Convertir en ressources de fief"] = {
162367,
170888,
175836,
176549,
189386,
},
["Garrison - Cosmetic - Added Currency"] = {
162368,
},
["Silos de missiles"] = {
162372,
},
["Retour à la poussière"] = {
162373,
162374,
358948,
},
["Flagquest"] = {
162389,
},
["Consommer le bloc d’Astrapi"] = {
162401,
},
["Perle brillante"] = {
162402,
},
["Teinture transmorphique"] = {
162403,
},
["Barrage de projectiles X21-01A"] = {
162407,
162422,
162423,
},
["Libéré d’un poids"] = {
162410,
},
["Collecting"] = {
162411,
},
["Éclaboussure brûlante"] = {
162421,
},
["TEST SPELL"] = {
162425,
316945,
392261,
},
["Shiny Bauble Buff TEST"] = {
162426,
},
["Dans le Néant distordu"] = {
162427,
170305,
172082,
172330,
230298,
},
["Mod Scale -50%"] = {
162428,
},
["Invocation de gelée de lave"] = {
162429,
162453,
162454,
162456,
170117,
},
["Ga'nar Shovel Visual"] = {
162431,
},
["Cosmetic - Shadowy Windwalk State"] = {
162436,
163728,
},
["I Help Ya Kill Dem: Kajassa Summon Controller"] = {
162441,
},
["Cosmetic - Sit and Drink Breakable Effect"] = {
162442,
265885,
280986,
1249255,
},
["Cosmetic - SitGround and Drink Breakable"] = {
162443,
},
["I Help Ya Kill Dem: Summon Shadow Hunter Kajassa"] = {
162444,
},
["Generic - 1H Melee Instakill"] = {
162445,
},
["Chasseresse des ombres Kajassa : Maléfice instantané"] = {
162446,
},
["Chasseresse des ombres Kajassa : Éclairs instantanés"] = {
162447,
},
["Invocation de bloc d’Astrapi "] = {
162449,
},
["Mod Scale -70%"] = {
162457,
},
["Throw (Garrison Ambient)"] = {
162461,
},
["Cosmetic - Spirit Rises from the Corpse (Not on player)"] = {
162462,
},
["Dérive instable"] = {
162465,
162466,
},
["Summon Vulaa"] = {
162470,
},
["Trigger Multi Spells - Loola's Love Complete"] = {
162471,
},
["Garrison - Goblin Explosive Charge"] = {
162473,
},
["Garrison - Goblin Explosive Charge - Detonate"] = {
162474,
},
["Soulèvement tectonique"] = {
162475,
162510,
178568,
},
["Piège d’acier"] = {
162480,
162487,
162488,
162496,
287194,
287209,
287218,
432625,
432627,
432783,
432784,
432786,
432787,
432790,
432791,
},
["Garrison - Goblin Explosive Charge, Self"] = {
162481,
},
["Relier le plan de brise-roc"] = {
162483,
162484,
162485,
162486,
},
["Acquisition de cibles"] = {
162489,
162491,
162507,
},
["Eliminateur de cible VX18-B"] = {
162494,
162500,
162509,
162513,
},
["Fétiche de Samedi"] = {
162495,
},
["En chasse"] = {
162497,
338069,
346230,
346853,
353711,
1241102,
1241120,
1241123,
1241124,
1241147,
1241154,
1241311,
1241319,
1247734,
1256780,
1262568,
1271711,
1292592,
1292597,
1292609,
},
["The Blessing of Samedi: Shadow Hunter J'wan - Play Scene"] = {
162503,
},
["The Blessing of Samedi: Shadow Hunter Maloa - Play Scene"] = {
162504,
},
["The Blessing of Samedi: Shadow Hunter Spar'kuhl - Play Scene"] = {
162505,
},
["Ramasser une grosslarve"] = {
162517,
},
["Pilier terrestre"] = {
162518,
162519,
162520,
162522,
166024,
171045,
370991,
371187,
372322,
372323,
373055,
396343,
397130,
397134,
},
["Eclosion de l’œuf d’Ikky"] = {
162521,
},
["Rempart de fer"] = {
162523,
162547,
},
["Fief : cabane de pêche"] = {
162524,
},
["Apprendre la spécialisation de fief : Cargaison de poissons"] = {
162527,
},
["Vent de jade rafraîchissant"] = {
162530,
196725,
457397,
},
["Munitions exotiques"] = {
162534,
},
["Warm Up Battle for Shattrath Scenario"] = {
162535,
162733,
},
["Munitions incendiaires"] = {
162536,
162541,
173832,
264762,
265092,
265097,
265098,
265099,
},
["Munitions empoisonnées"] = {
162537,
162543,
170661,
173831,
},
["Munitions gelées"] = {
162539,
162546,
173833,
205784,
205785,
},
["Blackrock: Blackhand Reveal"] = {
162540,
},
["Periodic Taunt Impact (Head - Orange - No Sound)"] = {
162542,
162544,
},
["TEMPLATE - Gender Specific Transform"] = {
162549,
},
["Transformation de Troll"] = {
162551,
},
["Nuit infinie"] = {
162552,
},
["Transformation d’Agrea"] = {
162553,
},
["Puissance de géode"] = {
162560,
},
["Derrière le Voile"] = {
162563,
},
["Élixir des ombres majeur"] = {
162565,
},
["Trillium Geode Death Tracker"] = {
162566,
},
["Invocation de mages du Kirin Tor"] = {
162567,
162643,
162646,
},
["Parchemin de téléportation de masse"] = {
162568,
164202,
164203,
},
["Force du briseur"] = {
162569,
},
["Fumée de missile"] = {
162572,
},
["Remettre les plans"] = {
162573,
},
["Assister les Nains"] = {
162575,
},
["Garrison Activate Building Test"] = {
162582,
},
["Annihiliation astrale"] = {
162586,
162597,
162599,
},
["AICast Targetting Template"] = {
162587,
170119,
},
["Salve de vapeurs toxiques"] = {
162589,
162600,
162644,
},
["Consommer la spore"] = {
162592,
},
["Cosmetic - Archimonde Fire (Sha)"] = {
162598,
},
["Prize Visual"] = {
162601,
},
["Ashran Horde QA Test Area Trigger"] = {
162603,
},
["Ashran Alliance QA Test Area Trigger"] = {
162607,
},
["Temp Earth Fury Wall Spawn"] = {
162613,
},
["Pureté lunaire"] = {
162620,
162652,
282773,
282774,
282786,
},
["Compresser la Ventouse"] = {
162626,
},
["Vertex Shade Black (Allow While Dead)"] = {
162629,
},
["Consommer la proie"] = {
162636,
},
["Invocation de Gar’rok"] = {
162645,
},
["Shields Up!: Telaari Crystal Glow"] = {
162648,
},
["Invocation d’Agrea"] = {
162650,
},
["Summon Agrea Aura"] = {
162654,
},
["Ashran Currency Reset"] = {
162656,
},
["Éclat de la Montagne"] = {
162658,
},
["Liquéfaction"] = {
162661,
164459,
265217,
277765,
321786,
321813,
321814,
321815,
436799,
436800,
440899,
440900,
450518,
452395,
453608,
453609,
1285423,
},
["Debug - Garrison - Push Need - Skaggit Becomes a Townie"] = {
162669,
},
["Granule de la Montagne"] = {
162674,
},
["Baril de poudre qui fuit"] = {
162676,
},
["No'losh Spawn Cosmetics"] = {
162677,
},
["Arcana sauvage"] = {
162679,
162686,
162687,
162688,
},
["Annuler la vision"] = {
162681,
162755,
162756,
},
["Blackrock: Dam Staff Scene"] = {
162685,
},
["Collision d’oblitérateur"] = {
162691,
162731,
},
["Tectonique"] = {
162694,
374335,
374790,
374792,
},
["Corde griffe-de-sang"] = {
162695,
162718,
},
["Stat Negation Aura - Agility DPS"] = {
162697,
},
["Stat Negation Aura - Strength DPS"] = {
162698,
},
["Stat Negation Aura - Intellect DPS"] = {
162699,
},
["Stat Negation Aura - Agility Tank"] = {
162700,
},
["Stat Negation Aura - Intellect Healer"] = {
162701,
},
["Stat Negation Aura - Strength Tank"] = {
162702,
},
["Debug - Garrison - Push Need - Put Peon to Work"] = {
162707,
},
["Garrison - Farm - Fear Peons"] = {
162708,
},
["Shields Up!: Telaari Crystal Glow Flavor"] = {
162709,
},
["Debug - Garrison - Push Need - Put Peon to Work, Self"] = {
162712,
},
["Rope Channel (current target)"] = {
162713,
},
["Debug - Garrison - Impose Need, Put Peon to Work (Skaggit)"] = {
162714,
},
["Effet visuel de Grésil"] = {
162715,
},
["Invocation de Tombe-pluie"] = {
162716,
},
["Corbeau de l’effroi harponné"] = {
162717,
},
["Cosmetic Cave Fog"] = {
162719,
},
["Relâcher Olin"] = {
162720,
},
["Challenge of the Masters: Blade Pulled Alliance Kill Credit"] = {
162725,
},
["No'losh Stalker Death Cosmetic"] = {
162727,
},
["Cosmetic - Orc Male Carrying Leather Bags"] = {
162728,
},
["Le sabron tue le corbeau de l’effroi"] = {
162732,
},
["Appel du seigneur sorcier"] = {
162735,
162736,
162737,
},
["En voie d’achèvement"] = {
162743,
163215,
164610,
166877,
172040,
172043,
172056,
172083,
172104,
172105,
172414,
192963,
},
["Canons à flammes"] = {
162745,
162774,
},
["Not Without My Honor: Alliance - Open Fake Chest Kill Credit"] = {
162766,
},
["Salto arrière brise-genou"] = {
162769,
},
["Arakkoa tenant un parchemin"] = {
162770,
},
["Play Client-Side Scene: Head Toward Shattrath"] = {
162771,
},
["Rugissement colossal"] = {
162772,
164582,
332682,
332687,
332692,
332695,
332696,
332698,
346663,
},
["Pierre de combat d’entraînement de test"] = {
162784,
},
["Invocation de Belmara"] = {
162791,
},
["test!!!"] = {
162795,
281461,
},
["Summon Dialog Bunny"] = {
162799,
169872,
178332,
},
["Ennemi cauchemardesque"] = {
162801,
},
["Nightmare Aggro Visual"] = {
162804,
},
["Suite de Fers"] = {
162887,
},
["Nightmare Orb Spawn Flavor"] = {
162888,
},
["Suite de Lune"] = {
162889,
},
["Suite de Guerre"] = {
162890,
},
["Suite de Visions"] = {
162891,
},
["Propulseur d’urgence"] = {
162896,
162897,
},
["Parachute de secours"] = {
162898,
272031,
408304,
409838,
},
["Scène : La seule manière de voyager"] = {
162900,
163628,
},
["Moral au combat"] = {
162902,
},
["Poussière enchantée"] = {
162906,
162948,
},
["Cosmetic - Sleep Zzz Breakable, Low"] = {
162907,
},
["Sang infâme"] = {
162908,
167129,
202314,
202315,
},
["Vision de l’avenir"] = {
162913,
},
["Sablier ailé"] = {
162914,
},
["Esprit des seigneurs de guerre"] = {
162915,
},
["Crâne de guerre"] = {
162916,
},
["Force d’acier"] = {
162917,
},
["Ecusson de chevalier"] = {
162918,
},
["Feu cauchemardesque"] = {
162919,
193395,
193400,
221067,
},
["Bourse du marchand de sable"] = {
162920,
},
["Croa-croa"] = {
162922,
162924,
162970,
},
["Confusion cauchemardesque"] = {
162923,
},
["Ravage de l’armure"] = {
162930,
176721,
185197,
},
["Bureau de la propriété"] = {
162935,
},
["Scene: Miall Runs Off"] = {
162937,
},
["NLC Encounter Grid Test"] = {
162938,
},
["Invocation d’un soldat de l’Alliance"] = {
162943,
},
["Invocation de Miall"] = {
162944,
162945,
163646,
163655,
},
["Tourbillon de plumes"] = {
162946,
162947,
331063,
331064,
},
["Epines lacérantes"] = {
162949,
162951,
165115,
169585,
},
["File d’attente pour Gardiens des Mogu’shan"] = {
162952,
},
["File d’attente pour Caveau des Mystères"] = {
162953,
},
["File d’attente pour Approche de l’effroi"] = {
162954,
},
["File d’attente pour Cauchemar de Shek’zeer"] = {
162955,
},
["File d’attente pour Terrasse Printanière"] = {
162956,
},
["File d’attente pour Baroud d’honneur des Zandalari"] = {
162957,
},
["File d’attente pour Profondeurs oubliées"] = {
162958,
},
["File d’attente pour Salles des Sculpte-Chair"] = {
162959,
},
["File d’attente pour Cime des Tempêtes"] = {
162960,
},
["File d’attente pour Val de l’Éternelle tristesse"] = {
162961,
},
["File d’attente pour Les portes de la Vindicte"] = {
162962,
},
["File d’attente pour Fort-du-Gouffre"] = {
162963,
},
["File d’attente pour La chute"] = {
162964,
},
["Cancel Scene Test"] = {
162965,
},
["Garrison - Goblin Explosives - Dustcloud"] = {
162966,
},
["Garrison - Goblin Explosive Charge - Detonate - Damage"] = {
162967,
},
["Fléchettes terrestres"] = {
162968,
},
["Spore de sommeil"] = {
162969,
},
["Brise-siège enflammé"] = {
162971,
},
["Flamboyant"] = {
162973,
},
["Barre d’attache cauchemardesque"] = {
162979,
163022,
},
["Sifflement"] = {
162981,
275745,
1257858,
},
["Area Trigger - Botani Bloom"] = {
162983,
},
["Pierre de combat d’entraînement bestiale"] = {
162984,
},
["Dummy- Bloom Trap"] = {
162987,
},
["Rochenoire : explosion de bâtiment (renfort)"] = {
162988,
},
["Brise-siège renforcé"] = {
162989,
},
["Éclaboussure paresseuse"] = {
162991,
},
["Cristallisation"] = {
162992,
339690,
342531,
396361,
402798,
402819,
433549,
433666,
433667,
433668,
433670,
433673,
439045,
450041,
450043,
453210,
453250,
463674,
1307129,
},
["Summon Iktis"] = {
162993,
},
["Rênes cauchemardesques"] = {
162997,
},
["Brise-siège en état de supercharge"] = {
163002,
},
["Brise-siège explosif"] = {
163003,
163004,
},
["Cosmetic - SitChairHigh and Eat Meat Breakable"] = {
163005,
},
["Cosmetic - SitChairMed and Eat Meat Breakable"] = {
163006,
},
["Cosmetic - Combat Attack Offhand (Thrust) (No Target)"] = {
163012,
},
["Méca-cavale de cauchemar"] = {
163016,
163024,
},
["Harmonisation de terre"] = {
163018,
},
["Harmonisation de vent"] = {
163019,
},
["Harmonisation de feu"] = {
163020,
411650,
},
["Harmonisation d’eau"] = {
163021,
},
["Shattered Hand: Bridge Explosion"] = {
163023,
},
["Saccageur sinistre"] = {
163025,
},
["Essence vitale évasive"] = {
163026,
163027,
},
["Canalisation de briseur gangrené"] = {
163028,
},
["Escaping Life Essence Area Trigger"] = {
163029,
},
["File d’attente pour Siège du temple du Repos du ver"] = {
163031,
},
["File d’attente pour La chute d’Aile de mort"] = {
163032,
},
["Summon Snowfury (Spawned)"] = {
163033,
},
["Shattered Hand: Felbreaker FX"] = {
163034,
},
["Frappe fuyante"] = {
163035,
},
["Sauter"] = {
163036,
190857,
190862,
199132,
200948,
200972,
218382,
245833,
265670,
274956,
320569,
431092,
},
["Effet bulle (jusqu’à annulation)"] = {
163038,
},
["Décharge de flammes (cosmétique)"] = {
163039,
163045,
},
["Vitriol de Blafard"] = {
163042,
163046,
},
["Sujet : magistère Krelas"] = {
163043,
},
["Sujet : magistrice Serena"] = {
163044,
},
["Paléobombe"] = {
163047,
163051,
},
["Flagellation"] = {
163048,
323654,
337052,
345316,
345569,
349939,
384631,
394757,
394758,
440334,
1242604,
},
["Invocation du fils de Sethe"] = {
163049,
},
["Enchanted Armaments Spawn"] = {
163050,
},
["Garrison - Attack - Complete Kill Credit"] = {
163052,
},
["Rugissement surexcité"] = {
163054,
169775,
},
["Feu de joie violet"] = {
163055,
163056,
},
["Lancer le seau d’eau"] = {
163060,
217784,
},
["Bringing Down the Canyon (Fire)"] = {
163066,
},
["Garrison - Goblin Explosive Charge - Detonate Precast Advert"] = {
163067,
},
["Sectateur pétrifié"] = {
163068,
163072,
170444,
},
["Bringing Down the Canyon (Air)"] = {
163069,
},
["Statue très détaillée"] = {
163070,
},
["Bringing Down the Canyon (Earth)"] = {
163071,
},
["Infection débilitante"] = {
163074,
278190,
},
["Ancienneté"] = {
163076,
},
["Lancer de pierre"] = {
163077,
191509,
191530,
252130,
282893,
369055,
394948,
450180,
1214711,
},
["Imprégnation d’arme"] = {
163089,
163093,
327332,
327403,
327404,
327655,
327660,
327662,
},
["Feindre la mort permanent (ne peut être pisté) (ne peut être étourdi)"] = {
163090,
},
["Permanent Stun (No Visual)"] = {
163091,
},
["Cosmetic - Amber Gas State"] = {
163094,
},
["Imprégné"] = {
163095,
214336,
323463,
332535,
},
["Enchanted Armament - Periodic"] = {
163096,
},
["Invocation d’armes"] = {
163097,
174215,
296035,
296440,
},
["Emprunt d’armes"] = {
163104,
163117,
163118,
},
["Ping Trash Shaman"] = {
163105,
},
["Don't Imbue Aura"] = {
163106,
},
["Remède de Fiona"] = {
163107,
},
["Sulfurieux"] = {
163108,
},
["Force Cast - Wake up the Gnome"] = {
163114,
},
["Trigger Multi Spells - Paralyzed Herbalist"] = {
163115,
},
["Nova d’éclats de terre"] = {
163116,
},
["Voile d’ombres"] = {
163120,
163133,
163135,
163137,
},
["Tâche prolongée"] = {
163121,
163125,
},
["Guitare d’os"] = {
163123,
},
["Tiger Trigger"] = {
163128,
163129,
},
["Emprunt d’arme"] = {
163131,
},
["Summon - Paralyzed Herbalist"] = {
163132,
},
["Summon Iron Horde Battlebeast Vehicle"] = {
163139,
163158,
},
["Invocation d’un champignon spirituel"] = {
163141,
},
["Invocation d’un mange-chair fongique"] = {
163142,
},
["Runes des ténèbres"] = {
163145,
},
["Brume de spore"] = {
163147,
},
["Grand corborateur"] = {
163148,
},
["Récupérer une patte"] = {
163150,
},
["Enchanter l’arme"] = {
163152,
163153,
163167,
178168,
},
["Tiger Target Selector"] = {
163154,
163156,
},
["Disparition des armes actives"] = {
163159,
},
["Abandonner la quête"] = {
163161,
164291,
164293,
165527,
165528,
165539,
165541,
171175,
172669,
176618,
176621,
176733,
176737,
208657,
208995,
208996,
209145,
209146,
210008,
210454,
210455,
211274,
211275,
211598,
211599,
214310,
214365,
214367,
216321,
217388,
218024,
219651,
220474,
221624,
221848,
221849,
221897,
222013,
222055,
222096,
222161,
222184,
222246,
222301,
222315,
223167,
223323,
223489,
225180,
227957,
229723,
230405,
231560,
232042,
233122,
233231,
240129,
243649,
243650,
247210,
250461,
250462,
250587,
251199,
261584,
261585,
262779,
262780,
262792,
263166,
270990,
272387,
273171,
274630,
275694,
290324,
290326,
290327,
290329,
290330,
290331,
301724,
313456,
316619,
316683,
319969,
321682,
324924,
344683,
344684,
345038,
346563,
346567,
346765,
356887,
398160,
398163,
398164,
398165,
398166,
456343,
1293188,
1293284,
},
["Écaille de dragon noircie"] = {
163164,
163216,
},
["Broyage d’âme"] = {
163165,
163238,
163239,
},
["Écaille abyssale"] = {
163168,
163218,
},
["Écaille prismatique"] = {
163171,
163220,
},
["Ominous Portents: Generic Quest Zone-Specific 23 Invisibility"] = {
163172,
},
["Statue du Buffle noir"] = {
163177,
},
["Écaille de dragon glaciale"] = {
163179,
163222,
},
["Dowse"] = {
163183,
},
["Détection de la mort"] = {
163184,
},
["Set Loot"] = {
163185,
},
["Chitine nérubienne"] = {
163186,
163223,
214492,
214493,
214494,
},
["Pause (1 seconde)"] = {
163187,
},
["Écaille de jormungar"] = {
163188,
163224,
},
["Cuir de sabot-fourchu épais"] = {
163190,
163225,
},
["Cuir imprégné de cristaux"] = {
163191,
163226,
},
["Gangrécailles"] = {
163193,
163228,
},
["Dernière flamme"] = {
163194,
1258738,
1258739,
1260083,
1260092,
1260520,
1264704,
1264705,
},
["Peau gangrenée"] = {
163195,
163229,
},
["Le Marto de Bult"] = {
163197,
},
["Écailles de dragon du Néant"] = {
163202,
163230,
},
["Écailles de cobra"] = {
163203,
163231,
},
["Écailles du vent"] = {
163204,
163232,
},
["Prise de notes"] = {
163207,
164999,
256935,
298877,
314224,
315292,
343476,
422585,
422586,
422587,
422591,
422593,
422670,
422671,
422672,
422787,
422788,
422789,
422790,
422791,
422792,
473322,
473325,
474260,
474672,
},
["Throw (Garrison Ambient), Axe Sticks"] = {
163213,
},
["Garrison Ambient, Axe Sticks, bullseye"] = {
163217,
},
["Prisme réfléchissant"] = {
163219,
163260,
170731,
},
["Garrison Ambient, Axe Sticks, Choose loc"] = {
163221,
},
["Points de vaillance +100"] = {
163227,
},
["Piétinement colossal"] = {
163233,
342898,
},
["Invocation de Broyeur-d’âmes"] = {
163234,
},
["Broyer les âmes"] = {
163235,
},
["Disparition à l’arrivée"] = {
163237,
},
["Okk écrase"] = {
163243,
163244,
},
["Rochenoire : armer les prisonniers (H)"] = {
163246,
},
["Récupération de crâne"] = {
163251,
},
["Hors de la grotte"] = {
163255,
},
["Aura de poussée de Froide-Défense"] = {
163258,
},
["Garrison, Practice Axe For Players"] = {
163259,
},
["Garrison Ambient, Axe Sticks, Choose loc, For Players"] = {
163261,
},
["Garrison Ambient, Axe Sticks, Near Bull, 10 oclock"] = {
163262,
},
["Rochenoire : Khadgar vers le barrage"] = {
163263,
},
["Garrison Ambient, Axe Sticks, Near Bull, 2 oclock"] = {
163265,
},
["Aura d’Âme en peine du Vide"] = {
163266,
},
["Réflexion prismatique"] = {
163267,
},
["Camp des corborateurs"] = {
163268,
},
["Sphère de chi"] = {
163271,
163272,
179124,
179126,
327561,
},
["Pièges ogres"] = {
163275,
163278,
163279,
163303,
163304,
163305,
163306,
163307,
163390,
163642,
166568,
177395,
},
["Tendons déchiquetés"] = {
163276,
163498,
},
["Piège ogre"] = {
163277,
177391,
177392,
177396,
},
["Garrison Ambient, Axe Sticks, Near Bull, 7 oclock"] = {
163280,
},
["Garrison Ambient, Axe Sticks, Near Bull, 6 oclock"] = {
163281,
},
["Garrison Ambient, Axe Sticks, Near Bull, 5 oclock"] = {
163282,
},
["Garrison - Target Axe - Lootable"] = {
163285,
},
["Distordu par les Arcanes"] = {
163289,
163297,
},
["Carte de Sombrelune de Draenor"] = {
163294,
},
["Attach Spell Template"] = {
163298,
},
["Porte des armes"] = {
163300,
216352,
259749,
441008,
},
["Rugissement du public"] = {
163302,
213697,
213698,
214996,
214998,
336651,
},
["Attaque délirante"] = {
163312,
163318,
163323,
},
["Rochenoire : explosion de barrage"] = {
163319,
},
["Cendres"] = {
163324,
186985,
187113,
187115,
393785,
},
["Enclume de travail"] = {
163328,
},
["Frostfire - Garrison - Horde - Bind"] = {
163331,
},
["Pyro-souffle"] = {
163332,
163333,
170457,
170458,
},
["Tir-trippes"] = {
163334,
167115,
},
["Garrison - Summon Lightning Strike"] = {
163335,
},
["Souffle d’acide"] = {
163337,
163338,
171906,
171909,
175003,
175915,
289047,
289048,
311831,
311832,
404514,
439558,
},
["Porte des ténèbres : train de l’âme"] = {
163341,
},
["Deaggro > 100yds"] = {
163343,
163344,
},
["Creeping Moss 1"] = {
163347,
},
["Apparition de Vorka"] = {
163348,
},
["Allumage du bûcher"] = {
163349,
},
["Rangari Station Intro"] = {
163350,
163351,
163354,
163355,
},
["Visuel de déconstruction"] = {
163352,
163353,
165526,
165537,
176619,
176620,
176731,
176736,
},
["Fragment arcanique"] = {
163359,
163360,
163365,
163382,
163915,
166192,
166193,
166194,
166195,
166196,
443763,
},
["Sapeurs"] = {
163362,
},
["Broyer l’âme"] = {
163363,
163364,
},
["Coqueluche du public"] = {
163366,
163368,
163369,
163370,
},
["Ga'nar Full Shovel Visual"] = {
163367,
},
["Récolte de spores"] = {
163371,
},
["Volatilité arcanique"] = {
163372,
163374,
163378,
166199,
166200,
166201,
166202,
},
["Revers de gifle"] = {
163375,
},
["Défibrillateur 9000-XL défectueux"] = {
163376,
},
["Gros boum"] = {
163379,
1262513,
1262515,
},
["Ouvrir la porte"] = {
163381,
190586,
190587,
218846,
218863,
218864,
218865,
218867,
218868,
222329,
230980,
286415,
340866,
350470,
},
["Iktis transition out to hub"] = {
163383,
},
["Embuscade bondissante"] = {
163384,
171917,
},
["Garrison - Nagletest - Create Unit"] = {
163385,
},
["Invocation de Thaelin"] = {
163387,
163436,
172899,
279688,
279689,
},
["A Taste of Iron: Summon Aura"] = {
163388,
},
["Serviteur de foule tué"] = {
163392,
},
["Coureur de fond"] = {
163393,
},
["Summon - Paralyzed Troop 001"] = {
163394,
},
["Sac à dos d’ouvrier agricole"] = {
163398,
},
["Summon - Paralyzed Troop 002"] = {
163401,
},
["Summon - Paralyzed Troop 003"] = {
163403,
},
["Vomissement de glace"] = {
163404,
163407,
},
["Sinueuses"] = {
163405,
},
["Interruption"] = {
163408,
179882,
189435,
287410,
291253,
305219,
305220,
305221,
305222,
324694,
344424,
374424,
1310724,
},
["Froidure"] = {
163409,
215182,
215323,
246264,
261172,
261174,
300715,
300961,
303473,
303518,
303567,
353143,
353144,
},
["Fouissement de liane de Gorgrond"] = {
163412,
},
["Taillader et trancher"] = {
163414,
163581,
164588,
164593,
164595,
262308,
263313,
337214,
383873,
383877,
},
["CK Test Transform"] = {
163418,
},
["Rendez-vous à l’avant-poste de Pluie-d’Étoiles : abandon de quête"] = {
163419,
},
["Évènement de Lithic"] = {
163425,
173420,
},
["Percé de flèches"] = {
163426,
},
["Garrison Ambient, Axe Sticks, For Players, Check Target"] = {
163427,
},
["Invocation de Grulkor"] = {
163428,
163873,
171565,
173158,
},
["Exploitation minière draeneï"] = {
163429,
},
["Garrison Ambient, Axe Sticks, dmg, For Players"] = {
163430,
},
["Vent ancestral"] = {
163437,
},
["Aura de vent ancestral"] = {
163438,
},
["Lentille de focalisation prismatique"] = {
163441,
170732,
},
["Invocation du rangari D’kaan"] = {
163442,
},
["Invocation du rangari Kaalya"] = {
163443,
},
["Krikka Spawn"] = {
163444,
},
["Ga'nar Escapes Scene"] = {
163452,
},
["Récolte de rochenoire volatile"] = {
163453,
},
["Porter la rochenoire volatile"] = {
163454,
},
["Lancer de minerai volatil"] = {
163455,
},
["Periodically Check Demon Creator for Stealth"] = {
163460,
},
["Don de vent ancestral"] = {
163462,
},
["Trigger Miall"] = {
163467,
},
["Miall Stand"] = {
163470,
},
["Pouvoir de domination"] = {
163472,
173151,
},
["Cho'gall Teleport"] = {
163474,
},
["Apparition de Miall"] = {
163475,
},
["Kill Credit: Miall"] = {
163476,
},
["Afficher les points d’apparition des blafards"] = {
163478,
163479,
166122,
},
["Depot Leash Aura"] = {
163480,
},
["Credit - Dead Fungal Heart"] = {
163481,
},
["Standing Anim"] = {
163482,
},
["Impact de l’exploitation minière draeneï"] = {
163484,
},
["Chaudron d’alchimiste (orchidée)"] = {
163486,
167619,
},
["Chaudron d’alchimiste (lotus)"] = {
163487,
167618,
},
["Chaudron d’alchimiste (givrelette)"] = {
163488,
},
["Chaudron d’alchimiste (ignescente)"] = {
163489,
167623,
},
["Chaudron d’alchimiste (dionée)"] = {
163490,
167617,
},
["Chaudron d’alchimiste (bourrache)"] = {
163491,
167621,
},
["Chaudron d’alchimiste (sagittaire)"] = {
163493,
167620,
},
["Explosifs de Fer"] = {
163494,
},
["Lancer de bombe explosive"] = {
163501,
189278,
},
["Rune de l’angoisse"] = {
163502,
163503,
},
["Firestorm - v2 Aura"] = {
163504,
},
["Ouvrir : angoisse"] = {
163513,
},
["Ouvrir : ombre"] = {
163514,
},
["Ouvrir : ténèbres"] = {
163515,
},
["Transfert de pouvoir"] = {
163517,
},
["Scene: Miall Scale Wall"] = {
163519,
},
["Bombe puante du Dr Chagrin"] = {
163522,
163523,
},
["Iron Bastion Progress A"] = {
163524,
},
["Iron Bastion Progress B"] = {
163525,
},
["Iron Bastion Progress C"] = {
163526,
},
["Iron Bastion Progress D"] = {
163527,
},
["Iron Bastion Progress E"] = {
163528,
},
["Iron Bastion Progress F"] = {
163529,
},
["Iron Bastion Progress G"] = {
163530,
},
["Sort d’interaction (guérison)"] = {
163531,
},
["Gantelets cuirassés rochenoires"] = {
163536,
163537,
},
["Summon - Ragari"] = {
163542,
},
["Ore Achievement Completed"] = {
163543,
163556,
},
["Aura arcanique"] = {
163546,
298615,
1250712,
1264016,
},
["Invocation d’un esprit arakkoa"] = {
163547,
},
["Ritual Circle Credit A"] = {
163551,
},
["Invocation de Grulkor pour le final"] = {
163552,
},
["Draenei Carrying a Plank"] = {
163553,
},
["Set Player To Check for Combat"] = {
163555,
},
["Exécution (main gauche)"] = {
163558,
},
["Summon - Ragari 002"] = {
163561,
},
["Summon - Ragari 004"] = {
163566,
},
["Summon - Ragari 003"] = {
163567,
},
["Accomplir le haut fait"] = {
163569,
},
["Immunité astrale"] = {
163572,
},
["Sujet : Morketh Hurlame"] = {
163574,
},
["Assassin de l’esclavagiste"] = {
163577,
},
["Invocation de monstres"] = {
163578,
163595,
163596,
1301360,
1301363,
1301364,
1301365,
1322493,
},
["Lancer le combat de génésaures"] = {
163579,
},
["Barre de puissance alternative"] = {
163584,
163585,
403875,
},
["Forcer le personnage-joueur à invoquer des monstres"] = {
163588,
},
["Coup sauvage"] = {
163589,
},
["Scene: Sethekk Ritual Circle A"] = {
163591,
},
["La fierté de Lok-Rath : invocation d’Uruk Tranchefélon"] = {
163593,
},
["Lancer de hachette"] = {
163597,
163598,
173112,
173113,
193265,
212357,
},
["Check Out of Combat"] = {
163600,
},
["Combat Ping Aura"] = {
163601,
},
["Ancien au repos"] = {
163605,
},
["Scie d’os"] = {
163607,
163608,
},
["Piétinement du cercle rituel"] = {
163609,
},
["Ecorché"] = {
163614,
},
["Tournoiement sanglant"] = {
163616,
},
["Iron Bastion Scene"] = {
163618,
},
["Invocation de magi"] = {
163619,
163620,
163621,
163622,
163650,
163651,
163653,
163654,
},
["Téléportation de l’Alliance"] = {
163627,
226284,
},
["Sujet : Miall"] = {
163629,
},
["Ping Firestorm Stalker"] = {
163631,
},
["Firestorm V2 - Targeting"] = {
163632,
},
["Mousson de magma"] = {
163633,
},
["Firestorm V2 - Pick Stalker to Fire"] = {
163634,
},
["Firestorm V2 - Missile"] = {
163636,
},
["Trigger Artillery Strike"] = {
163638,
},
["Forgecristal draeneï"] = {
163643,
},
["Assieds-toi et bosse"] = {
163645,
},
["Invocation de Cro-mec"] = {
163647,
163652,
},
["Ritual Circle Credit B"] = {
163648,
},
["Ritual Circle Credit C"] = {
163649,
},
["Scene: Sethekk Ritual Circle B"] = {
163656,
},
["Scene: Sethekk Ritual Circle C"] = {
163658,
},
["Update Interactions (Area 150 yds)"] = {
163659,
166555,
},
["Nuit de Cho’gall"] = {
163661,
},
["Entaille enflammée"] = {
163662,
163664,
163665,
163668,
163669,
163670,
407544,
407547,
},
["Chaleur vibrante"] = {
163666,
},
["Flamethrower \"Regen\""] = {
163667,
},
["Annuler porter du minerai"] = {
163673,
},
["Cosmetic Grow"] = {
163679,
},
["Cosmetic - Orange Acid Spew"] = {
163680,
},
["Coupe de bois"] = {
163681,
283079,
1239682,
},
["Pelleter"] = {
163682,
},
["Vivemarche"] = {
163683,
},
["Venez avec moi si vous voulez vivre"] = {
163684,
},
["Prisme"] = {
163686,
218418,
235460,
235461,
235462,
235473,
235474,
235475,
},
["Flamme envoûtée"] = {
163687,
163692,
163694,
},
["Incendier la machine de guerre"] = {
163688,
},
["Sphère sanglante"] = {
163689,
166591,
},
["Récompense de vignette : EXP"] = {
163693,
},
["Debug - Garrison - Push Need - Ground Target"] = {
163695,
},
["Éclats résonnants"] = {
163696,
163699,
},
["Prisonnier de Tanaan : chaîne au cou"] = {
163701,
},
["Restauration soudaine"] = {
163705,
},
["Poussière scintillante"] = {
163706,
163707,
278917,
313483,
339517,
346438,
},
["Feu de joie envoûté"] = {
163708,
},
["Porte une botte de foin"] = {
163709,
},
["Tir scintillant"] = {
163710,
173607,
173608,
173609,
},
["Garrison - Attack - Goren Eating Building, Target Impact"] = {
163717,
},
["Summon - Ragari (Exploring The Bloom)"] = {
163718,
},
["Jouer de la harpe"] = {
163720,
311139,
346012,
371097,
386734,
},
["Item - 2H Weapon Proc Instant Damage"] = {
163721,
},
["Item - 2H Weapon Proc Instant AoE Damage"] = {
163722,
},
["Item - Trinket Proc Summon Guardian"] = {
163727,
},
["Invocation d’un embusqué goren"] = {
163729,
163730,
164893,
},
["Choix : Scierie / Arène d’entraînement"] = {
163731,
164025,
},
["Ping Crystal - Deactivate [INTERNAL ONLY]"] = {
163732,
},
["Avant-poste de l’arène d’entraînement"] = {
163734,
163735,
164027,
164029,
171462,
171463,
171865,
171866,
180988,
180990,
},
["Avant-poste de la scierie"] = {
163736,
163737,
164026,
164028,
171440,
171460,
171868,
171869,
180989,
180991,
},
["Apprendre la spécialisation de fief : Pêche aux appâts"] = {
163738,
},
["Apprendre la spécialisation de fief : Troglodyte"] = {
163739,
},
["Corruption sanguine"] = {
163740,
184357,
255558,
255559,
255592,
260670,
1214373,
1241785,
1310013,
1310099,
1310102,
1310104,
},
["Vortex de terre"] = {
163743,
},
["Jet de cendre"] = {
163745,
},
["État de tir de projectile de paria"] = {
163746,
},
["Malfunctioning Crystal Aura [INTERNAL ONLY]"] = {
163748,
},
["Destroy That Dummy"] = {
163749,
},
["Hurlement de Fer"] = {
163753,
163754,
},
["Matriarche veuve"] = {
163758,
},
["Morsure glacée"] = {
163759,
163760,
},
["Invocation de l’Éclaireur Valdez"] = {
163761,
},
["Gardien recouvert de givre"] = {
163764,
163766,
},
["Collier de dents d’ogre"] = {
163767,
},
["Jet de poisson"] = {
163769,
260533,
1292439,
1292440,
1292470,
1292791,
1292792,
1295817,
1295819,
1295821,
},
["Rochenoire : caverne vers la crête"] = {
163770,
},
["Ombrelune : révélation de Ner’zhul"] = {
163772,
},
["Masse sanglante"] = {
163773,
277014,
},
["Cosmetic - Attack Unarmed w/Large Metal Sound (seen only by caster)"] = {
163774,
},
["Cosmetic - Arakkoa Outcast Read Scroll"] = {
163775,
},
["Reverse Cast Launch NPC Pet Battle"] = {
163778,
},
["Goren Emerge from Vertical Wall"] = {
163779,
},
["Blackrock Dam: Force Phase"] = {
163783,
},
["Champignons explosifs"] = {
163784,
1222566,
1222586,
1222594,
},
["Injured Crewman Healing Tracker Dummy"] = {
163787,
},
["Traqueur de soins de matelot blessé"] = {
163788,
},
["Goren Climb a Wall"] = {
163789,
},
["Pansement"] = {
163792,
192960,
249236,
255316,
258650,
258651,
267467,
269034,
274450,
280642,
283345,
284984,
285202,
292072,
297415,
303713,
305584,
308000,
312580,
318032,
343928,
344309,
354656,
361386,
373544,
385014,
387050,
387632,
389988,
390292,
390798,
401534,
411120,
429896,
429975,
436889,
440056,
441147,
472753,
1220960,
1224464,
1225978,
1228234,
1233967,
1237363,
1241221,
1265337,
1277859,
1288446,
},
["Détonation fongique"] = {
163793,
163794,
},
["Anéantir les machines de guerre : invocation de machine de guerre de la Horde de Fer - Alliance"] = {
163795,
},
["Evitement spécial"] = {
163797,
},
["Dark Portal: Looming Army"] = {
163799,
},
["Dispersion d’âme"] = {
163800,
163801,
169694,
188495,
188500,
},
["L’Étoile noire approche"] = {
163805,
},
["Dark Portal: Khadgar Sets Off Bombs"] = {
163806,
},
["Dark Portal: Gul’dan Reveal"] = {
163807,
},
["Déviation de puissance"] = {
163812,
163814,
},
["Destruction de totem"] = {
163819,
192481,
192952,
200413,
262225,
},
["I am a Draenei Wheelbarrow"] = {
163821,
},
["Fouissement de mille-pattes"] = {
163824,
},
["Présence sacrée"] = {
163825,
163826,
},
["Aller au Point de saut"] = {
163828,
},
["Téléportation vers le Point de saut"] = {
163829,
},
["Invocation d’intro de Corbeau de l’effroi"] = {
163831,
},
["Honneur du champion"] = {
163869,
164012,
164107,
164123,
164139,
164151,
164213,
164221,
164407,
164415,
164420,
},
["Pack Talbuk Aura [INTERNAL ONLY]"] = {
163872,
165141,
},
["Uber Mana Regen"] = {
163874,
},
["Talbuk Bridle [INTERNAL ONLY]"] = {
163875,
},
["Mort tentaculaire"] = {
163877,
},
["C5"] = {
163879,
},
["Soif de sang de Casse-Gueule"] = {
163880,
163883,
164015,
164017,
164018,
164019,
},
["Invocation d’un gladiateur"] = {
163881,
163899,
},
["Cosmetic - Mushroom Infection"] = {
163889,
163892,
163894,
},
["Launch A Deal With Darkness"] = {
163890,
},
["Effondrement de toit"] = {
163891,
},
["Labor Beam"] = {
163893,
},
["Tank Interstitial"] = {
163895,
},
["Labor Beam (Wood)"] = {
163896,
},
["We Need An Outpost - Abandon"] = {
163901,
163904,
163905,
},
["Rochers écrasants"] = {
163902,
163903,
},
["Cosmetic - Orange Gas State (12.00)"] = {
163907,
},
["Holding Spear [INTERNAL ONLY]"] = {
163908,
},
["Rayon luisant"] = {
163909,
163910,
163911,
168484,
168486,
},
["Glimmer Beam Visual"] = {
163914,
},
["Capturer le bébé goren"] = {
163917,
},
["AE Ping"] = {
163919,
},
["Intro Narrator"] = {
163922,
},
["Poser la bombe de mana"] = {
163928,
245010,
},
["Don't Target Me!"] = {
163932,
},
["Knockback Inclusion Aura"] = {
163934,
},
["Souhaite-moi bonne chance"] = {
163935,
},
["Knockback Targetting"] = {
163937,
},
["Crushing Rock Knockback"] = {
163938,
},
["Sol brûlant"] = {
163940,
213278,
228910,
228988,
267874,
284424,
377542,
401167,
401168,
401170,
401237,
401244,
401249,
403808,
406988,
406989,
413326,
417610,
417631,
417632,
421788,
424499,
425438,
425451,
426629,
426630,
429265,
430532,
},
["Carrier Has Arrived: Summon Thaelin Darkanvil"] = {
163942,
},
["Eradication fongique : champignon en feu"] = {
163944,
},
["Carrier Has Arrived: NPCs Laughing - QZ-S 1 Aura Vision Rq'd"] = {
163945,
},
["Cosmetic - Orange Gas State - Base (8.00)"] = {
163946,
},
["Pète-flammes QR58"] = {
163949,
},
["Transport de panier de paria"] = {
163951,
},
["Flammes de cautérisateur"] = {
163955,
163959,
163960,
},
["Crushing Rock Teleport"] = {
163956,
},
["Trait de spores"] = {
163957,
440181,
1258893,
},
["Can Use Slam"] = {
163961,
},
["Cancel 163961 on Brute"] = {
163962,
},
["Carrier Has Arrived: Mod Aura Vision - Quest-Specific 1"] = {
163963,
},
["Fire Pillar Steam Timer"] = {
163967,
},
["Etoile de Fer mod. III"] = {
163969,
163971,
163972,
163979,
},
["Fire Pillar Steam Cosmetic"] = {
163970,
},
["Impact ignoble"] = {
163975,
163977,
163978,
1261704,
},
["Boule ignoble"] = {
163981,
163982,
163983,
163985,
163986,
},
["Colère des Arcanes : Déplacement"] = {
163988,
},
["Colère des Arcanes : Fortification"] = {
163989,
},
["Colère des Arcanes : Réplication"] = {
163990,
},
["Bile concentrée"] = {
163991,
163993,
163994,
163995,
1303484,
},
["Marqué : Déplacement"] = {
164004,
},
["Marqué : Fortification"] = {
164005,
},
["Marqué : Réplication"] = {
164006,
},
["A portée : Déplacement"] = {
164007,
},
["A portée : Réplication"] = {
164008,
},
["Opposition à l’invocation d’un embusqué goren"] = {
164011,
},
["Invocation de gronn/Rexxar"] = {
164016,
164056,
164085,
},
["Bannière chanteguerre"] = {
164024,
},
["Rochenoire : portail d’eau de Khadgar"] = {
164031,
},
["Your Base, Your Choice - Abandon"] = {
164032,
164033,
164034,
},
["Shooting Gallery Teleport"] = {
164041,
},
["Taste of Iron Game Aura"] = {
164042,
},
["Cancel Game Aura"] = {
164043,
},
["Nagrand Warriders Encounter: Earth Dust Cloud, Small Trail"] = {
164045,
},
["Shadows of Sketts: Complete"] = {
164046,
},
["Cauchemar de Chapman"] = {
164048,
},
["Invocation d’une monture"] = {
164049,
},
["Invocation du méca-déchiqueteur 5000"] = {
164050,
},
["Kill Credit - Kickboxer Vaandaam"] = {
164055,
},
["Brume de spores rouges"] = {
164057,
},
["Rumble 2"] = {
164060,
},
["Activer l’étoile de Fer"] = {
164062,
168500,
},
["A portée : Fortification"] = {
164069,
},
["Kill Credit - Y'kish"] = {
164070,
},
["Frappe électrique"] = {
164072,
164073,
283013,
309757,
},
["Résonance destructrice : Déplacement"] = {
164075,
164086,
},
["Résonance destructrice : Fortification"] = {
164076,
164088,
},
["Résonance destructrice : Réplication"] = {
164077,
164096,
},
["Coup de pied hydraulique"] = {
164078,
},
["Kill Credit - Bruto"] = {
164079,
},
["Garrison - Attack - Goren Spawn in"] = {
164082,
},
["Transport de creuset"] = {
164083,
},
["Remplir la jauge d’huile"] = {
164089,
},
["Test - Get Adverts"] = {
164097,
},
["Cancel Summons"] = {
164098,
},
["Defending the Mine [INTERNAL ONLY]"] = {
164099,
},
["Shredder Ride Vehicle"] = {
164101,
},
["Moissonneur"] = {
164102,
170099,
},
["Holding Spear"] = {
164104,
164121,
},
["Voie de Belligueule"] = {
164110,
164116,
164117,
164118,
164119,
164120,
},
["Fumée militaire"] = {
164122,
},
["Anims: Hover -> Stand"] = {
164126,
},
["Goren mangeant du cristal"] = {
164129,
},
["Invocation : esprit d’Auchindoun"] = {
164130,
164146,
164147,
164148,
164149,
164150,
164152,
164153,
},
["Investigating"] = {
164132,
},
["Vengeance de Vaandaam"] = {
164133,
164134,
164135,
164136,
},
["Transport d’armes"] = {
164137,
1258238,
},
["Kill Credit Anima"] = {
164138,
},
["Quest Object Interact"] = {
164141,
},
["Débris de déchiqueteur"] = {
164142,
},
["Rapidité de Sasha"] = {
164143,
164144,
164145,
},
["Tir mortel de Kash’drakor"] = {
164154,
164156,
164158,
164159,
},
["Kill Credit Weaponizer Brak"] = {
164155,
},
["Apparition de débris de déchiqueteur"] = {
164157,
},
["Garrison - Attack - Stage 2 - Assign Invasion Kill Credit"] = {
164160,
},
["Kill Credit - Heart of Zangar"] = {
164162,
},
["Balayage élaguant"] = {
164163,
},
["Accept Quest"] = {
164164,
164165,
164289,
164292,
178185,
},
["Asservissement"] = {
164166,
288473,
},
["Garrison - Attack - Assign Invasion Kill Credit, Generic Attack Stage"] = {
164169,
},
["Projectile de débris de déchiqueteur"] = {
164172,
164184,
164185,
},
["Slavemaster Broon Phasing"] = {
164174,
},
["BFC9000"] = {
164175,
},
["Marque du Chaos : Déplacement"] = {
164176,
},
["Marque du Chaos : Fortification"] = {
164178,
},
["Bombe rochenoire"] = {
164183,
164187,
164188,
164236,
164237,
164238,
168102,
168112,
168118,
168370,
168373,
168386,
169013,
169014,
169015,
169016,
},
["Élémentaire asservi"] = {
164190,
},
["Marque du Chaos : Réplication"] = {
164191,
},
["50 000 volts"] = {
164192,
164224,
},
["Garrison - Attack - Assign Invasion Kill Credit, Stage 2"] = {
164195,
},
["Marque de roquette désintégrante G-14"] = {
164196,
},
["Roquette désintégrante G-14"] = {
164197,
},
["Play Client-Side Scene: Weaponizer Brak Leaves"] = {
164199,
},
["Kill Credit Mangled Gronn"] = {
164200,
},
["Vol du fief vers Talador"] = {
164201,
164244,
},
["And Justice for Thrall: Play Cinematic in Scenario w/Teleport"] = {
164204,
},
["And Justice for Thrall: Play Cinematic on Gorehowl w/o Teleport"] = {
164205,
177082,
},
["Justice pour Thrall : fin de la cinématique 02 - Téléportation aux Pierres de la prophétie"] = {
164208,
},
["A couvert"] = {
164209,
164210,
164211,
},
["Rejeton terogriffe"] = {
164212,
},
["Invalidation d’Akaani"] = {
164214,
164215,
164216,
164217,
},
["Garrison - Attack - Assign Invasion Kill Credit, Generic Attack Stage, Sub-boss"] = {
164219,
},
["Loup de guerre loup-de-givre"] = {
164222,
},
["Illusion d’Y’kish"] = {
164223,
164229,
164230,
},
["Voile illusoire"] = {
164226,
},
["Nova de force : Déplacement"] = {
164232,
164252,
},
["Nova de force : Fortification"] = {
164235,
164253,
},
["Achivement Credit"] = {
164239,
164711,
164737,
176322,
176326,
176328,
178379,
187045,
188429,
207766,
215376,
233346,
253603,
316724,
335976,
335978,
336172,
358178,
391315,
391363,
415430,
418804,
455604,
1216776,
1271933,
},
["Blessures béantes"] = {
164241,
},
["Living Mushroom L1 VISUAL"] = {
164245,
},
["Rejuvenating Mushroom L1 VISUAL"] = {
164246,
},
["Régénération d’énergie"] = {
164248,
186452,
256579,
256586,
257247,
257536,
258681,
306224,
310965,
314966,
317554,
324065,
324251,
346590,
347021,
347022,
1245659,
1295303,
},
["Donner l’objet - Rapport de Shelly"] = {
164249,
},
["Invocation de véhicule souterrain goren"] = {
164250,
164333,
164359,
164360,
164361,
170549,
},
["Coup de gros pied"] = {
164251,
276992,
453906,
},
["Démon assommé"] = {
164256,
164267,
},
["Tir pénétrant"] = {
164264,
164271,
164279,
199210,
289850,
},
["Embaucher Ka’la des Loups-de-Givre"] = {
164268,
},
["Faire le coup de poing en Nagrand : vol du fief de l’Alliance à Nagrand."] = {
164269,
},
["Piétinement de tunnel"] = {
164270,
},
["Plan gangrené"] = {
164274,
},
["Ecorce fragile"] = {
164275,
177091,
},
["Terre creusée"] = {
164276,
194175,
202142,
281397,
361396,
460183,
},
["Invocation d’un cristal défectueux"] = {
164277,
},
["Barrage de flèches barbelées"] = {
164278,
164370,
164371,
164373,
164374,
164648,
166896,
166914,
166923,
},
["Explosion de chaleur"] = {
164280,
395541,
395542,
395543,
395544,
},
["Mission : Mort aux corrompus"] = {
164281,
},
["Gul'dan's Prison: Summon Aura A"] = {
164282,
},
["Gul'dan's Prison: Summon Aura B"] = {
164283,
},
["Gul'dan's Prison: Summon Aura C"] = {
164284,
},
["Transition de Rivett"] = {
164285,
},
["Summon Felbreaker A"] = {
164286,
},
["Summon Felbreaker B"] = {
164287,
},
["Summon Felbreaker C"] = {
164288,
},
["Croissance non contenue"] = {
164290,
164294,
164295,
164296,
164302,
164306,
164375,
164554,
164556,
},
["Invocation d’une aberration des Arcanes déplacée"] = {
164299,
},
["Invocation d’une aberration des Arcanes fortifiée"] = {
164301,
},
["Invocation d’une aberration des Arcanes réplicante"] = {
164303,
},
["Felbreaker Soul FX"] = {
164308,
},
["Ashran Lane Mob Scaling Aura"] = {
164310,
178838,
},
["Kickback Targetting"] = {
164312,
},
["Embaucher Daleera Croc-de-Lune"] = {
164316,
},
["Faire le coup de poing en Nagrand : vol du fief de la Horde à Nagrand."] = {
164317,
},
["Créer un déguisement sargereï"] = {
164321,
},
["Frappe précise"] = {
164323,
},
["Communier avec Drek’Thar"] = {
164326,
},
["Malédiction de Sethe"] = {
164329,
},
["Déguisement de goren"] = {
164332,
172033,
175832,
183110,
},
["Impact de la malédiction de Sethe"] = {
164335,
},
["Téléportation au déplacement"] = {
164336,
},
["Colère de Teron’gor"] = {
164338,
},
["Tunnel souterrain"] = {
164339,
},
["Immunité de briseur gangrené"] = {
164344,
},
["Give Item - Perfect Pelts"] = {
164345,
},
["Hatred Undying: Completion Spell"] = {
164346,
},
["Invocation de Bavrian Boudecharbon"] = {
164347,
166725,
},
["Déguisement sargereï"] = {
164352,
164353,
164354,
176567,
176568,
176569,
},
["Halètement desséché"] = {
164357,
},
["Ordres impériaux"] = {
164358,
},
["Collecte de peau de loup"] = {
164365,
},
["Call of the Void Complete"] = {
164372,
},
["Rayon de briseur gangrené"] = {
164376,
164510,
164511,
},
["Grondement 1"] = {
164377,
},
["Porter le cristal"] = {
164379,
179875,
250309,
369753,
369769,
369797,
371552,
408554,
408568,
},
["Canalisation sur le cristal"] = {
164381,
},
["_JKL Performance Test"] = {
164383,
},
["Pose de la bombe incendiaire"] = {
164385,
},
["Globule Cosmetics"] = {
164391,
},
["Cancel Channeling"] = {
164393,
},
["Bagages du chariot du fief"] = {
164395,
},
["Garrison Cart Rope Left"] = {
164400,
},
["Invocation : esprit défenseur"] = {
164401,
164402,
164404,
164405,
},
["Barrage de flèches de Vociguerre"] = {
164403,
},
["Embrasement de Vociguerre"] = {
164406,
},
["Démence de Fouettard"] = {
164409,
164412,
164413,
164414,
},
["Justice de Jonaa"] = {
164416,
164417,
164418,
164419,
},
["Garrison Cart Rope Right"] = {
164422,
},
["Poire volante"] = {
164423,
},
["Feu de joie de Fouettard"] = {
164424,
164425,
164430,
164431,
164432,
},
["Provocation téméraire"] = {
164426,
},
["Invocation de Vexin"] = {
164433,
},
["Cosmetic Jump Charge From Water"] = {
164434,
},
["Explosion de poire"] = {
164435,
},
["Invocation de globule aqueux"] = {
164437,
},
["Canalisation de bouclier"] = {
164442,
},
["Explosion de vase"] = {
164447,
},
["Projectiles de l’ombre"] = {
164450,
},
["Garrison - Update Conditional Spawns"] = {
164451,
},
["Mot de l’ombre : Folie"] = {
164452,
335467,
471800,
},
["Retirer le déguisement de goren"] = {
164453,
165121,
},
["Wor'gol Area Credit"] = {
164454,
},
["Tenir l’épée"] = {
164455,
214969,
},
["Poison ignoble"] = {
164462,
173965,
173968,
},
["Summon - Qiana Moonshadow - Pale Fight"] = {
164473,
},
["Aiguiser les griffes"] = {
164474,
},
["Forme de félin rapide"] = {
164476,
},
["Summon Anima Flight to Outpost"] = {
164477,
166580,
},
["Gueule purulente"] = {
164478,
171526,
},
["Summon Warlock"] = {
164483,
},
["Piétinement de Cognepeur"] = {
164489,
},
["Invocation de globules"] = {
164490,
},
["Heure de la sieste"] = {
164495,
},
["Instantly Despawn Personal Phase"] = {
164496,
165853,
165854,
165910,
172128,
173046,
177800,
251273,
262676,
269345,
270989,
272384,
274629,
275693,
280048,
280138,
284761,
290777,
},
["Flèche flamboyante"] = {
164499,
},
["Fief : mine"] = {
164500,
},
["Garrison - Attack - Stage 3 - Exit - Clean Up Units"] = {
164503,
},
["Soigner à genoux"] = {
164505,
174609,
307389,
},
["Invocation de goudron visqueux"] = {
164509,
164528,
164529,
164534,
},
["Summon NPCs - Lieutenant A"] = {
164514,
164516,
},
["Summon NPCs - Lieutenant B"] = {
164515,
164517,
179716,
},
["Summon NPCs - Durotan"] = {
164518,
164519,
},
["Summon NPCs - Orgrim"] = {
164520,
164521,
},
["Summon NPCs - Everyone + Credit"] = {
164522,
},
["Summon NPCs - Boat"] = {
164523,
164524,
},
["Test Shot"] = {
164525,
},
["Garrison - Goren scoot back"] = {
164526,
},
["Dark Portal: Power Spires N"] = {
164530,
},
["Lame chantante"] = {
164532,
164533,
},
["Start Conversation"] = {
164536,
164537,
175319,
175320,
175322,
175323,
175324,
175325,
175326,
175327,
196954,
198417,
212441,
212442,
212443,
212444,
212445,
243326,
243571,
257353,
257360,
257361,
257362,
257365,
270135,
270138,
277127,
279106,
279107,
279113,
281483,
289130,
289136,
289455,
290018,
290126,
301801,
301932,
301967,
302785,
304195,
320643,
332715,
340775,
341211,
342336,
343471,
344256,
352437,
352770,
352989,
352990,
410921,
410922,
410923,
410924,
410925,
410926,
410927,
410928,
410929,
},
["Toucher gangrené"] = {
164540,
181321,
},
["Détruire le portail"] = {
164541,
227788,
},
["Invocation de prototype de déchiqueteur de Fer"] = {
164544,
},
["Kill Credit - Foreman Zipfizzle"] = {
164548,
},
["More Lazy Peons: Summon Motivated Peon"] = {
164552,
},
["Collapse Portal Force Cast"] = {
164555,
},
["Aura Monté"] = {
164557,
},
["Dismounted Aura"] = {
164558,
},
["[DNT] Cosmetic - Heart & Shy State"] = {
164559,
},
["Kill Credit - Baros Runs to Barracks"] = {
164560,
},
["Force Cast - Kill Credit - Baros Runs to Barracks"] = {
164562,
},
["Désintégration électromagnétique"] = {
164563,
164594,
164596,
},
["Sort de gain de monnaie - POI de la Légion"] = {
164565,
},
["Hattock Backup Kill Credit"] = {
164566,
},
["_JKL Swap Locations Test"] = {
164580,
},
["Send Personal Phase Begin Event On Periodic"] = {
164584,
},
["Invocation d’un écraseur ango’rosh"] = {
164591,
},
["Invocation de Hansel Lourdemains"] = {
164599,
164654,
},
["Griffes aiguisées"] = {
164600,
202110,
204056,
204061,
204155,
210637,
234761,
268517,
268525,
279943,
303080,
394465,
472524,
},
["Poney perplexe"] = {
164601,
},
["Donner l’objet"] = {
164602,
262339,
264008,
304676,
304714,
346365,
},
["Draenor Master Alchemist"] = {
164606,
},
["Canon à poneys"] = {
164607,
},
["Sujet : Robot-bonheur 8000"] = {
164608,
},
["Orbite-Sanglante : hangar"] = {
164609,
},
["Orbite-Sanglante : traînée de feu"] = {
164611,
},
["Sujet : Vivianne"] = {
164614,
},
["Canalisation de flammes"] = {
164615,
164616,
},
["Vignes épineuses"] = {
164621,
},
["Adam's - Test Explosion Spell"] = {
164622,
},
["Gul’dan"] = {
164623,
206500,
207728,
208903,
210277,
210969,
211101,
211162,
212029,
227260,
227290,
227398,
227399,
227400,
227401,
227639,
227682,
231228,
232852,
},
["Coups furieux"] = {
164624,
164627,
164629,
197047,
225593,
225682,
225810,
329121,
329136,
382529,
390354,
},
["Amélioration de portée"] = {
164626,
},
["Summon Qiana Moonshadow 001 (Follower Quest)"] = {
164640,
},
["Eaux infestées"] = {
164642,
164644,
291545,
295852,
296028,
296029,
296030,
297174,
305401,
},
["Activation de Kimzee"] = {
164647,
},
["Summon Luuka (Follower Quest)"] = {
164649,
},
["Invocation d’un démon"] = {
164650,
},
["Présence d’Iyu"] = {
164651,
},
["Canalisation de munition de siège"] = {
164652,
},
["Iyu - Abandon"] = {
164653,
},
["Déferlante infernale"] = {
164655,
190433,
190470,
194641,
194642,
194643,
194644,
194646,
194648,
194649,
194650,
195142,
195143,
200956,
236795,
239649,
},
["Frappe gangrenée"] = {
164656,
169917,
169918,
169919,
171236,
171237,
171238,
184334,
186271,
187994,
187995,
188105,
190223,
191132,
194979,
204092,
205090,
205818,
211744,
211745,
219065,
220854,
222617,
222620,
236491,
236737,
239276,
240151,
240276,
240279,
432597,
1216947,
},
["The Honor of a Blademaster: Summon Lantresor of the Blade - Alliance"] = {
164664,
},
["The Honor of a Blademaster: Summon Lantresor of the Blade - Horde"] = {
164666,
},
["Bounty of Bladespire Credit"] = {
164668,
},
["Evènement de Thaelin"] = {
164677,
},
["Porte des ténèbres : évènement des Nains"] = {
164678,
},
["Sombre éclipse"] = {
164685,
164686,
164704,
164705,
164706,
164710,
164974,
361548,
362276,
362806,
370814,
},
["Obus maudit"] = {
164687,
164688,
173846,
},
["Drapeau d’évènement de Thaelin"] = {
164691,
},
["Trigger Thaelin"] = {
164692,
},
["Rune lunaire 1"] = {
164693,
},
["Rune lunaire 2"] = {
164695,
},
["Rune lunaire 3"] = {
164696,
},
["Fureur d’Auchindoun"] = {
164703,
},
["Colère de Liadrin"] = {
164707,
164708,
},
["Lianes nocives"] = {
164712,
},
["Cosmetic Roots"] = {
164715,
},
["Cancel Brittle Bark"] = {
164718,
},
["Cancel Petrified Bark"] = {
164719,
},
["Matelot blessé"] = {
164720,
},
["+3 en minage et en dépeçage"] = {
164722,
},
["Balayages lacérants"] = {
164730,
164731,
164732,
164733,
164734,
164735,
},
["Morceaux précieux pulvérisés"] = {
164738,
},
["Bile roulante"] = {
164740,
164741,
164742,
164743,
170824,
},
["Bile résiduelle"] = {
164744,
164745,
},
["Dévorer la charogne"] = {
164746,
},
["Quitter le Néant distordu"] = {
164747,
},
["Debug - Garrison - NPC Takes Break - Remove Break Aura"] = {
164748,
},
["Crachat d’entrailles"] = {
164750,
},
["Téléportation à la fortification"] = {
164751,
},
["unused"] = {
164752,
},
["Trait ignoble"] = {
164755,
164756,
164757,
1213778,
1289330,
1289334,
},
["Impact ardent"] = {
164760,
164762,
164763,
168379,
270200,
296392,
296442,
1214133,
1217351,
},
["Magma volatil"] = {
164771,
164773,
164774,
164775,
164776,
164804,
462983,
},
["Barrage pyroclastique"] = {
164777,
164779,
164780,
},
["Déluge de feu"] = {
164783,
164785,
164786,
164787,
},
["Invocation d’un Nain"] = {
164799,
},
["Invocation d’un Humain"] = {
164800,
},
["Invocation d’un pandaren"] = {
164801,
},
["Invocation d’un cheval de labour"] = {
164802,
},
["Flagellant de Gorgrond"] = {
164806,
},
["Téléportation à la réplication"] = {
164810,
},
["Tourelle rochenoire"] = {
164813,
167682,
},
["Fire Crossbow at Target"] = {
164816,
164825,
168476,
168480,
168542,
168543,
172648,
},
["Invocation d’une chimère"] = {
164824,
},
["Fire Bow at Target"] = {
164826,
},
["Fire Crossbow at Ground"] = {
164827,
},
["Invocation d’un orc d’ambiance"] = {
164829,
},
["Taxi: Frostfire Garrison to Anchorite's Rise, Shadowmoon Valley"] = {
164831,
},
["Sujet : rangari Kaalya"] = {
164832,
},
["Barrage de feuilles"] = {
164834,
164836,
165113,
172714,
172715,
275767,
275768,
338490,
338508,
441513,
441515,
},
["Hurlement de carnage"] = {
164835,
},
["Lacération sauvage"] = {
164837,
447429,
447439,
447443,
},
["Lumière aveuglante surpuissante"] = {
164838,
},
["Bolas barbelées"] = {
164839,
171134,
},
["Faucille du vertueux"] = {
164840,
},
["Bouclier d’Ereduun"] = {
164853,
},
["Bond d’ogre"] = {
164854,
},
["Survivaliste"] = {
164856,
164857,
194347,
194348,
391011,
},
["Phase de fin de Zamaya"] = {
164859,
164861,
},
["Battement d’ailes"] = {
164862,
213327,
266934,
332710,
382688,
457306,
1214430,
1214472,
1248368,
1252575,
},
["Remise de monnaie de l’Alliance 25X"] = {
164864,
166484,
167122,
167125,
},
["Scene: The Mother Lode"] = {
164865,
},
["Atterrissage d’ogre"] = {
164868,
165096,
},
["Bleeding Hollow Altar FX"] = {
164869,
},
["Bleeding Hollow Hulk Channel FX"] = {
164871,
},
["Invocation d’un garde-serre de Terokkar"] = {
164873,
164874,
164875,
164876,
},
["Orbite-Sanglante : Œil de Kilrogg"] = {
164877,
},
["Tempête de feuilles"] = {
164878,
173751,
173757,
175194,
175195,
367379,
367380,
},
["Vortex tournoyant"] = {
164880,
},
["Vortex de sang"] = {
164881,
164883,
165151,
},
["Lancer d’œuf de goren"] = {
164884,
},
["Pollen de pétaleffroi"] = {
164885,
164886,
},
["Holy Channeling Test"] = {
164890,
},
["Invocation d’un attaquant en mêlée"] = {
164891,
},
["Invocation d’un attaquant lanceur de sorts"] = {
164892,
},
["Invocation d’un totem de vent flamboyant"] = {
164896,
},
["Invocation du chasseur des ombres Ukambe"] = {
164898,
165056,
},
["Vent flamboyant"] = {
164899,
164903,
},
["Invocation de Jasper Lagangrène"] = {
164900,
165060,
},
["Balayage de lave"] = {
164901,
164956,
},
["Port d’arme d’hast"] = {
164902,
},
["Transformation : paria asservi"] = {
164905,
165033,
},
["Charge du bûcher"] = {
164906,
164908,
164909,
},
["Entaille du Vide"] = {
164907,
224723,
251034,
293931,
315746,
316439,
408422,
408425,
408429,
408431,
408435,
1252089,
1263440,
1263484,
1263492,
1263494,
},
["Impact cinétique"] = {
164915,
164917,
164918,
},
["Puisard"] = {
164924,
164926,
164927,
164928,
},
["Fosse de boue"] = {
164939,
164940,
164941,
164942,
},
["Vie fractionnée"] = {
164943,
164964,
},
["Tempête sale"] = {
164944,
164945,
164946,
164947,
164948,
165269,
},
["Trait terrestre"] = {
164951,
164952,
164953,
250586,
409016,
},
["Rumble 3 (Impact)"] = {
164954,
},
["Ride Vehicle/Maintain Summon"] = {
164968,
},
["Souffle volé"] = {
164969,
169291,
181366,
},
["Épines dansantes"] = {
164973,
169571,
173762,
},
["Choix du personnage-joueur"] = {
164977,
165001,
176719,
176720,
191811,
191814,
197124,
197135,
197143,
197999,
198000,
198257,
198430,
198431,
198902,
198922,
199411,
199654,
199699,
199700,
199985,
199992,
201092,
201343,
201344,
203654,
205790,
213702,
219907,
222871,
222877,
223033,
223050,
223051,
223196,
223244,
223261,
223300,
223393,
223569,
223720,
223833,
226031,
226320,
226346,
226384,
226401,
226500,
226503,
226513,
226596,
226601,
226684,
226688,
226729,
226752,
226771,
305226,
311061,
1226829,
1238790,
1242858,
1244230,
1244231,
1244232,
1244233,
1244234,
1285599,
1293897,
1310084,
1310085,
1310107,
1310109,
1310111,
1310112,
1310113,
1310114,
1310115,
1310632,
},
["Auberge"] = {
164980,
164981,
165002,
165003,
176708,
176709,
176712,
176713,
180997,
181000,
},
["Comptoir"] = {
164982,
164983,
165004,
165006,
176710,
176711,
176715,
176716,
180996,
180998,
},
["Cercle de puissance naturelle"] = {
164984,
164985,
},
["Darkscryer's Dome FX Beam"] = {
164986,
},
["Anneau d’épines"] = {
164987,
},
["Cosmetic Swirl State"] = {
164988,
},
["Petite balade dans les airs"] = {
164995,
},
["Hymne de feu"] = {
164998,
165204,
},
["Garrison - Force Banter - Guard - Danger"] = {
165005,
},
["Imprégner l’effigie"] = {
165007,
},
["Rosée manifeste"] = {
165011,
},
["Sujet : alchimiste Ang’kra"] = {
165012,
},
["Invocation de liquide vivant"] = {
165014,
165015,
},
["Port de cadavre d’araignée"] = {
165016,
},
["Ride Vehicle Cancel"] = {
165018,
},
["Glyphe de la tempête"] = {
165020,
},
["Invocation d’un canon court"] = {
165022,
},
["Invocation d’une effigie illusoire"] = {
165025,
165107,
},
["Placer des effigies illusoires"] = {
165026,
165110,
},
["Dummy Aura - See Qiana Moonshadow (Follower Mission Turn In)"] = {
165027,
},
["Cancel Dummy Aura - See Qiana Moonshadow (Follower Mission Turn In)"] = {
165028,
},
["Escorte avec Maraad"] = {
165032,
},
["Eternuement glacial"] = {
165034,
},
["Gel mental"] = {
165035,
190446,
190447,
205423,
231584,
278813,
280605,
},
["Aura de phase d’apparition de Kilrogg"] = {
165052,
},
["Cancel Phase Aura"] = {
165053,
},
["Siphon noir"] = {
165059,
},
["Orbite-Sanglante : armée furtive"] = {
165061,
},
["Tastes Like Chicken: Quest Complete"] = {
165066,
},
["Kure's Chamber - Summon Bunny Controller"] = {
165067,
},
["Enrichir la flaque"] = {
165068,
},
["Bunny Controller Spell"] = {
165069,
},
["Reverse Cast Summon Camo Outcast"] = {
165070,
},
["Invocation de paria camouflé"] = {
165071,
},
["Pousser l’armée"] = {
165072,
},
["Persuader le jeune foule-prairie"] = {
165073,
},
["New Babies: Quest Completion - Summon Young Meadowstomper 01"] = {
165074,
},
["New Babies: Quest Completion - Summon Oli"] = {
165075,
},
["Fief : jardin de simples"] = {
165077,
},
["New Babies: Quest Completion - Summon Vera"] = {
165079,
},
["Fruitful Ventures: Mod Aura Vision - Quest-Specific 1"] = {
165080,
},
["Elekk triste"] = {
165081,
},
["Fermer la phase personnelle"] = {
165084,
230147,
},
["Éclats de stalactites"] = {
165085,
165086,
},
["Iyu est là"] = {
165087,
},
["Sanctuaire gelé"] = {
165090,
},
["Mod Scale -20%"] = {
165091,
},
["Sanctifié"] = {
165092,
},
["Halètement virulent"] = {
165093,
},
["Decimatus Transform"] = {
165095,
},
["Ténèbres infinies"] = {
165102,
211634,
313039,
313040,
313041,
1241188,
},
["Debug - Garrison - Remove Need, Ground Target"] = {
165104,
},
["Chaîne au pied droit du gronn"] = {
165105,
},
["Chaîne au pied gauche du gronn"] = {
165106,
},
["Chaîne au bras gauche du gronn"] = {
165108,
165109,
176002,
176003,
},
["SMV - Garrison - Alliance - Bind"] = {
165111,
},
["Leurre d’esprit vagabond"] = {
165112,
},
["Shadowy Ghost Visual"] = {
165114,
173216,
209381,
211179,
213677,
231201,
295709,
},
["Ping Hataaru - First Crystal"] = {
165118,
},
["Ping Hataaru - Finished"] = {
165119,
},
["Costume de goren"] = {
165120,
},
["Jaillissement de venin"] = {
165123,
426350,
428450,
1289275,
1290774,
1291594,
1292476,
1303366,
1306230,
},
["Vrilles tiraillantes"] = {
165124,
165125,
165130,
165147,
},
["Interruption de Porte un cristal"] = {
165126,
},
["Elévation"] = {
165131,
165511,
},
["Malédiction de Krong"] = {
165134,
},
["Famine"] = {
165135,
191727,
327092,
},
["New Babies: Quest Completion - Summon Young Meadowstomper 02"] = {
165136,
},
["New Babies: Quest Completion - Summon Young Meadowstomper 03"] = {
165137,
},
["New Babies: Quest Completion - Summon Young Meadowstomper 04"] = {
165139,
},
["New Babies: Quest Completion - Summon Young Meadowstomper 05"] = {
165140,
},
["Play Client-Side Scene: Rexxar's Arrival"] = {
165149,
},
["Coup de lave circulaire"] = {
165152,
},
["Lancer le poisson au dragon"] = {
165153,
},
["[DNT] Cosmetic - Heart State"] = {
165155,
},
["New Babies: Quest Completion Dummy Event to Digrem"] = {
165156,
},
["Téléportation vers le Trône des éléments"] = {
165158,
},
["Garrison - Has Mug"] = {
165159,
},
["New Babies: Quest Completion Digrem Knocked Down"] = {
165160,
},
["Tenir un poisson"] = {
165163,
},
["Summon Portal and Force Cast Summon Drek'Thar"] = {
165165,
},
["Overgrown Outpost - Ignore Movement Force"] = {
165167,
},
["Harmonisation spectrale"] = {
165170,
},
["Brume spectrale"] = {
165171,
165235,
165801,
165869,
},
["Signal sonore de victoire de l’Alliance"] = {
165174,
165176,
},
["Dans les bulbes"] = {
165177,
},
["Au bord du Vide"] = {
165178,
165181,
165675,
166123,
166128,
},
["Récolte de minerai"] = {
165184,
},
["Breloque griffe-de-sang"] = {
165185,
},
["Minerai en parfait état"] = {
165186,
},
["Augmentation de puissance du cristal de Hataaru"] = {
165187,
},
["Debug - Garrison - Push Advert - Attack Enemy (short)"] = {
165188,
},
["Debug - Garrison - Suppress Advert - Attack Enemy"] = {
165189,
},
["Malédiction de Kor’lok"] = {
165192,
},
["Vrille tiraillante"] = {
165198,
},
["Faire pousser une dionée roncevigne"] = {
165199,
},
["Tugging Tendril - Death"] = {
165200,
},
["Hurlement désorientant"] = {
165203,
220060,
1238294,
1252805,
},
["Missile de cristal de Hataaru"] = {
165205,
},
["Mâchouiller un poisson"] = {
165207,
},
["Griffes infectieuses"] = {
165208,
316226,
454840,
454841,
1256584,
1256586,
},
["Impact de cristal de Hataaru"] = {
165212,
},
["Croissance enragée"] = {
165213,
169486,
},
["Invocation d’architecte"] = {
165214,
},
["Force Current Target to Ride Me"] = {
165217,
},
["Vision de lien"] = {
165218,
},
["Bris de pierre"] = {
165220,
165224,
165250,
},
["Infusion ardente"] = {
165223,
},
["Vapeurs de dionée"] = {
165226,
165227,
},
["Lance de traqueur de gronns"] = {
165228,
},
["Sujet : alchimiste Ang’kra - ALLIANCE"] = {
165229,
},
["Invocation d’aubergiste"] = {
165240,
},
["Summon - Khadgar (Opens Portal)"] = {
165242,
},
["Il va y avoir des spores"] = {
165244,
165245,
427328,
},
["Precast / Cast Test Missile"] = {
165251,
},
["Porter un seau (plein)"] = {
165254,
},
["Invocation d’une hydre argienne moribonde"] = {
165256,
},
["Escape Arena Credit"] = {
165265,
},
["Summon - Pippers (Portal)"] = {
165273,
},
["Summon - Garrison Laborer 001 (Portal)"] = {
165274,
},
["Summon - Assistant Brightstone 002 (Portal)"] = {
165275,
},
["Summon - Garrison Laborer 003 (Portal)"] = {
165276,
},
["Summon - Garrison Laborer 004 (Portal)"] = {
165277,
},
["Summon - Starfall Sentinel 001 (Portal)"] = {
165278,
},
["Invocation de tourelle apogide"] = {
165279,
},
["Summon - Delas Moonfang (Portal)"] = {
165280,
},
["Invocation - Tas de bois"] = {
165281,
165285,
},
["Garrison - Dwarf Male - Carrying Lumber"] = {
165284,
},
["Kill Credit - Portal Opens (Back Up)"] = {
165289,
},
["Cosmetic - Emote Eat"] = {
165290,
},
["Transform - Archmage Khadgar - Raven Form"] = {
165291,
},
["Hemet's Happy Hunting Grounds: Hemet Fires Rifle"] = {
165292,
},
["Hemet's Happy Hunting Grounds: Hemet Throws Dynamite"] = {
165293,
},
["Dummy Aura - See Khadgar (Opening Portal)"] = {
165294,
},
["Cancel Dummy Aura - Dummy Aura - See Khadgar (Opening Portal)"] = {
165295,
},
["Grilles enflammées"] = {
165296,
165297,
},
["Flamboiement"] = {
165298,
165299,
165300,
165302,
165303,
1276394,
},
["Invocation de griffon"] = {
165301,
252838,
262018,
277166,
322432,
332912,
},
["Recherche : encre de minuit"] = {
165304,
},
["Communion avec Nobundo"] = {
165306,
},
["Hemet's Happy Hunting Grounds: Hemet Throws Bottle"] = {
165311,
},
["Cosmetic Void Missile"] = {
165316,
165317,
165877,
171058,
},
["Attaque de terre"] = {
165318,
165322,
},
["Petit phalène lumineux"] = {
165319,
},
["Tempête d'orage"] = {
165329,
165330,
},
["Item - Warrior T17 Arms 4P Bonus"] = {
165336,
},
["Item - Warrior T17 Fury 2P Bonus"] = {
165337,
},
["Item - Warrior T17 Protection 2P Bonus"] = {
165338,
},
["Maître du bouclier"] = {
165340,
},
["Item - Warrior T17 Arms 2P Bonus"] = {
165345,
},
["Sommeil de dragon"] = {
165347,
},
["Tonneau de bière d’Hemet"] = {
165348,
},
["Item - Warrior T17 Fury 4P Bonus"] = {
165349,
},
["Conducteur déchaîné"] = {
165350,
},
["Item - Warrior T17 Protection 4P Bonus"] = {
165351,
},
["Item - Monk T17 Brewmaster 4P Bonus"] = {
165352,
},
["Item - Monk T17 Brewmaster 2P Bonus"] = {
165353,
},
["Réflexes fulgurants"] = {
165356,
352949,
354590,
},
["Tourbillon perforant"] = {
165371,
165373,
165384,
165385,
},
["Aura de déclenchement du système de défense"] = {
165382,
},
["Folie du Néant"] = {
165388,
},
["Item - Monk T17 Windwalker4P Bonus"] = {
165402,
},
["Item - Monk T17 Windwalker2P Bonus"] = {
165403,
},
["Item - Monk T17 Mistweaver 2P Bonus"] = {
165404,
},
["Projection de lames de scie"] = {
165405,
},
["Fondu au noir"] = {
165407,
177484,
200621,
204817,
234405,
240188,
260099,
267543,
267544,
268065,
283894,
283895,
287934,
288141,
296001,
},
["Item - Druid T17 Guardian 2P Bonus"] = {
165410,
},
["Anomalie arcanique"] = {
165412,
165413,
165414,
441959,
452865,
1225330,
1225332,
1225561,
1225563,
1225586,
1227776,
},
["Rafale glacée"] = {
165416,
},
["Chercher un animal"] = {
165417,
},
["SpecialUnarmed With Earth"] = {
165420,
},
["Item - Druid T17 Guardian 4P Bonus"] = {
165423,
},
["Tir d’arbalète"] = {
165426,
182106,
189241,
194155,
265499,
276657,
329020,
376942,
377722,
},
["Apparition ombreuse"] = {
165428,
296844,
297007,
},
["Invocation - Talbuk de Luisœil"] = {
165429,
},
["Item - Druid T17 Feral 2P Bonus"] = {
165431,
},
["Item - Druid T17 Feral 4P Bonus"] = {
165432,
},
["Item - Druid T17 Balance 2P Bonus"] = {
165433,
},
["Retour auprès de K’ara"] = {
165434,
},
["Union des ombres"] = {
165435,
165436,
},
["Item - Druid T17 Restoration 2P Bonus"] = {
165437,
},
["Item - Paladin T17 Holy 2P Bonus"] = {
165438,
},
["Item - Paladin T17 Retribution 4P Bonus"] = {
165439,
},
["Item - Paladin T17 Retribution 2P Bonus"] = {
165440,
},
["Larry Test Polymorph Turret"] = {
165444,
},
["Item - Paladin T17 Protection 2P Bonus"] = {
165446,
},
["Barricade de foi"] = {
165447,
385724,
385726,
},
["Item - Warlock T17 Affliction 2P Bonus"] = {
165448,
},
["Item - Warlock T17 Affliction 4P Bonus"] = {
165449,
},
["Item - Warlock T17 Demonology 2P Bonus"] = {
165450,
},
["Item - Warlock T17 Demonology 4P Bonus"] = {
165451,
},
["Item - Warlock T17 Destruction 4P Bonus"] = {
165452,
},
["Item - Warlock T17 Destruction 2P Bonus"] = {
165455,
},
["Recherche : encre du lion"] = {
165456,
},
["Item - Mage T17 Fire 2P Bonus"] = {
165458,
},
["Item - Mage T17 Fire 4P Bonus"] = {
165459,
},
["Recherche : encre jadefeu"] = {
165460,
},
["Recherche : encre céleste"] = {
165461,
},
["Recherche : encre chatoyante"] = {
165463,
},
["Recherche : encre éthérée"] = {
165464,
},
["Recherche : encre marine"] = {
165465,
},
["Recherche : encre aigue-sombre"] = {
165466,
},
["Recherche : encre des rêves"] = {
165467,
},
["Item - Mage T17 Frost 4P Bonus"] = {
165469,
},
["Item - Mage T17 Frost 2P Bonus"] = {
165470,
},
["Item - Mage T17 Arcane 2P Bonus"] = {
165475,
},
["Item - Mage T17 Arcane 4P Bonus"] = {
165476,
},
["Item - Rogue T17 Combat 4P Bonus"] = {
165478,
},
["Item - Rogue T17 Combat 2P Bonus"] = {
165480,
},
["Item - Rogue T17 Subtlety 2P Bonus"] = {
165482,
},
["Drame absolu"] = {
165483,
},
["Téléportation vers Karabor"] = {
165484,
},
["Poudre somnifère"] = {
165488,
275296,
275301,
},
["Sleep Powder Visual"] = {
165489,
},
["Warm Up Defense of Karabor Scenario"] = {
165490,
},
["Invocation de Rexxar"] = {
165492,
165493,
166696,
166703,
167374,
167375,
168957,
220816,
284457,
285773,
285775,
460247,
460306,
},
["Invocation de Trancheur"] = {
165496,
165709,
165725,
},
["Sphère du soleil"] = {
165497,
165498,
},
["The Might of the Alliance: Launch Nagrand 6.0 Finale Scenario"] = {
165499,
},
["The Might of the Alliance: Spin Up Scenario"] = {
165500,
},
["Crache-foudre"] = {
165502,
165503,
},
["Mycène de récupération"] = {
165504,
},
["Déchaînement de griffes"] = {
165506,
165507,
178703,
268739,
268741,
268744,
456255,
},
["Accabler"] = {
165508,
166828,
181510,
197943,
197946,
197947,
287481,
329774,
1226101,
},
["Lames rapides"] = {
165509,
},
["Crâne-Ricanant"] = {
165512,
},
["Item - Rogue T17 Subtlety 4P Bonus"] = {
165514,
},
["Item - Rogue T17 Assassination 2P Bonus"] = {
165516,
},
["Item - Hunter T17 Beast Mastery 2P Bonus"] = {
165517,
},
["Item - Hunter T17 Beast Mastery 4P Bonus"] = {
165518,
},
["Item - Hunter T17 Marksmanship 2P Bonus"] = {
165519,
},
["The Might of the Horde: Spin Up Scenario"] = {
165522,
},
["Item - Hunter T17 Marksmanship 4P Bonus"] = {
165525,
},
["The Might of the Horde: Launch Nagrand 6.0 Finale Scenario"] = {
165529,
},
["Défenseur blessé"] = {
165538,
},
["Item - Hunter T17 Survival 2P Bonus"] = {
165544,
},
["Item - Hunter T17 Survival 4P Bonus"] = {
165545,
},
["Item - Death Knight T17 Frost 2P Bonus"] = {
165547,
},
["Coup de sabot"] = {
165548,
374137,
},
["Échappée de l’arène"] = {
165549,
},
["The Might of the Alliance: Speak with Vindicator Yrel Kill Credit"] = {
165550,
},
["Galvaniser"] = {
165551,
165570,
171853,
171855,
177847,
177848,
226071,
265987,
266923,
1284525,
1284526,
1284527,
1284528,
1284529,
1284530,
1284532,
1284533,
1287199,
1287201,
1290862,
},
["The Might of the Horde: Speak with Durotan Kill Credit"] = {
165552,
},
["Assainissant"] = {
165555,
165560,
},
["Gaz assainissant"] = {
165562,
},
["Décompte pour remonter à dos de monture"] = {
165563,
},
["Recherche : encre lueur-de-lune"] = {
165564,
},
["Cosmetic Lobstrok Undeath"] = {
165565,
},
["Pas en arrière"] = {
165566,
},
["Coup de pied sauté"] = {
165567,
},
["Item - Death Knight T17 Frost 4P Bonus"] = {
165568,
},
["Lame runique givrée"] = {
165569,
170202,
178808,
},
["Item - Death Knight T17 Blood 4P Bonus"] = {
165571,
},
["Remonter sur Côtelette le Porc"] = {
165572,
},
["Item - Death Knight T17 Unholy 4P Bonus"] = {
165574,
},
["Item - Death Knight T17 Unholy 2P Bonus"] = {
165575,
},
["Item - Shaman T17 Restoration 2P Bonus"] = {
165576,
},
["Item - Shaman T17 Elemental 2P Bonus"] = {
165577,
},
["Souffle cadavérique"] = {
165578,
165579,
},
["Item - Shaman T17 Elemental 4P Bonus"] = {
165580,
},
["Quest Complete - Ping the Zealot"] = {
165582,
},
["Venin cauchemardesque"] = {
165586,
168889,
},
["Invocation de caserne"] = {
165588,
},
["Invocation d’armurerie"] = {
165590,
},
["Déclenchement de Série de morsures"] = {
165592,
},
["Invocation de cauchemar"] = {
165593,
168891,
200687,
322283,
},
["Explosion cauchemardesque"] = {
165594,
168890,
194080,
209471,
210048,
332930,
332931,
},
["Regard des Abysses"] = {
165595,
178543,
},
["Illusion Effigy Mirror Image"] = {
165596,
},
["Illusion Effigy Area Trigger"] = {
165597,
},
["Déclenchement de Charge de Fer"] = {
165598,
},
["Amélioration de vitesse de poursuite"] = {
165599,
},
["Techniques de palier 1 déverrouillées"] = {
165600,
},
["Cosmetic - Mayor Nurg's Shredder Fungus"] = {
165602,
},
["Saboter"] = {
165603,
},
["Item - Shaman T17 Enhancement 2P Bonus"] = {
165605,
},
["Infusion solaire"] = {
165606,
171503,
222010,
242544,
303234,
305930,
1252877,
1258205,
},
["Liens du Vide"] = {
165607,
},
["Kill Credit - Iron Demolisher"] = {
165608,
},
["Item - Shaman T17 Enhancement 4P Bonus"] = {
165610,
},
["Invocation de Naïelle"] = {
165612,
},
["Item - Priest T17 Discipline 2P Bonus"] = {
165614,
},
["Summon Guard 3"] = {
165617,
},
["Invocation d’un monstre fongique"] = {
165619,
},
["Item - Priest T17 Holy 2P Bonus"] = {
165621,
},
["Fief - Attaque - Bruit de victoire - Horde - Elevé"] = {
165624,
},
["Test Skybox"] = {
165626,
},
["Garrison - Attack - Victory Sound (Music) - Horde"] = {
165627,
},
["Item - Priest T17 Shadow 2P Bonus"] = {
165628,
},
["Item - Priest T17 Shadow 4P Bonus"] = {
165629,
},
["Entrée de Maladaar et Qiana"] = {
165632,
},
["Entrée de Liadrin et Olin"] = {
165633,
},
["Item - Warrior WoD PvP Arms 2P Bonus"] = {
165636,
},
["Attaque de cristal"] = {
165637,
},
["Item - Warrior WoD PvP Fury 2P Bonus"] = {
165639,
},
["Item - Warrior WoD PvP Protection 2P Bonus"] = {
165641,
},
["Tuer Côtelette le Porc"] = {
165643,
},
["Placer un champ de mines"] = {
165645,
165646,
165649,
165651,
165652,
165654,
165659,
165661,
},
["Vignette - Summon Nizzix Missfire"] = {
165653,
},
["Invocation - Explosion"] = {
165656,
},
["Île des Ombres"] = {
165660,
},
["Pacte sacrificiel"] = {
165662,
175555,
175556,
175900,
320004,
320005,
327574,
327611,
327965,
},
["Chevaucher Côtelette le Porc"] = {
165665,
},
["Égide arcanique"] = {
165667,
214089,
1232707,
1232711,
1232720,
1234422,
1234423,
1234424,
1234425,
1234426,
},
["Âmes coalescentes"] = {
165668,
},
["Item - Warrior WoD Warrior 4P Bonus"] = {
165670,
},
["Explosion de gangreflammes"] = {
165671,
},
["Acide de gangreflamme"] = {
165673,
},
["Item - 1H Weapon Proc Instant Damage"] = {
165678,
},
["Baiser de flammes"] = {
165679,
},
["Vide flagellant"] = {
165685,
},
["Sol instable"] = {
165686,
211750,
256801,
344503,
403207,
403212,
403214,
},
["Totem de monstruosité du Vide"] = {
165689,
},
["Invocation de matelot blessé"] = {
165690,
},
["Item - Monk WoD PvP Brewmaster 2P Bonus"] = {
165691,
},
["Force Cast Summon Injured Crewman"] = {
165693,
},
["Monstruosité du Vide"] = {
165694,
},
["Void Totem Maintain Summon"] = {
165695,
},
["Item - Monk WoD PvP Mistweaver 4P Bonus"] = {
165697,
},
["Item - Druid WoD PvP Feral 4P Bonus"] = {
165698,
},
["Item - Druid WoD PvP Balance 2P Bonus"] = {
165701,
},
["Debug - Garrison - Remove Need, Hotspot (Run)"] = {
165706,
},
["Item - Druid WoD PvP Restoration 4P Bonus"] = {
165707,
},
["Ancien calciné"] = {
165710,
},
["Garrison - Attack - Goren Spawn in, Pre-"] = {
165716,
},
["Destruction d’une machine de guerre"] = {
165724,
},
["Garrison - Attack - Goren Spawn in, Pre-, Attack Guard"] = {
165727,
},
["Apprendre la spécialisation de fief : Gardes de la mine"] = {
165728,
},
["Sujet : Kaz la Hurleuse"] = {
165729,
},
["Tempête de la forge"] = {
165756,
165759,
166649,
166768,
},
["Réanimation de cadavre"] = {
165765,
431420,
431421,
},
["Toile venimeuse"] = {
165776,
165777,
217382,
},
["Éclosion de jeunes araignées"] = {
165780,
},
["Rune de voracité infinie"] = {
165787,
165794,
},
["Garrison - Attack - Boss Intro Sound - Breakers"] = {
165789,
},
["Garrison - Attack - Boss Intro Sound - minions -  Breakers"] = {
165790,
},
["Communion avec le Vide"] = {
165791,
175539,
1248050,
1248055,
1248060,
1262475,
1263376,
1263378,
},
["Missile du Vide"] = {
165792,
165793,
275584,
307268,
},
["Rituel de carbonisation"] = {
165795,
},
["Dans la mêlée"] = {
165796,
202602,
202603,
232342,
235105,
240256,
288281,
288524,
},
["Give Ritual Participant Quest Credit"] = {
165799,
},
["Talbuk telaari"] = {
165803,
},
["Badine à feu du maître de guerre"] = {
165804,
},
["Invocation de Casse-Gueule"] = {
165805,
172365,
172380,
},
["Tempête de Vide"] = {
165806,
165812,
165815,
165818,
167039,
167040,
171689,
171714,
244922,
244925,
244928,
260226,
260229,
260509,
260524,
260525,
286294,
286301,
316011,
316013,
316014,
316016,
426806,
426819,
427353,
427354,
1263532,
1265030,
},
["Amélioration d’arme"] = {
165808,
171652,
171653,
177361,
177362,
178250,
181407,
181411,
181413,
187500,
187504,
187506,
187523,
187527,
187529,
187535,
187550,
187552,
189236,
189237,
189238,
189239,
},
["Incinérateur"] = {
165813,
165823,
165829,
464149,
464163,
464164,
464165,
467821,
1221385,
},
["Voile impie"] = {
165814,
},
["Scène : Ce soir on vous met le feu"] = {
165816,
},
["Ping Maraad - Starting Exarch Quests"] = {
165827,
},
["Jump Charge Demon Creator + Ride Me"] = {
165834,
},
["Amélioration d’armure"] = {
165836,
168095,
168120,
168865,
168867,
171223,
171224,
171640,
171649,
173014,
173023,
178247,
181406,
181408,
181409,
181410,
181412,
181414,
187499,
187501,
187502,
187503,
187505,
187507,
187522,
187524,
187525,
187526,
187528,
187530,
187537,
187538,
187539,
187541,
187546,
187551,
188675,
188677,
225158,
225160,
225161,
},
["Lianes pénétrantes"] = {
165839,
},
["Item - Attacks Proc Versatility"] = {
165840,
},
["Bone Spike Graveyard"] = {
165842,
},
["Distinction de gladiateur"] = {
165844,
181201,
344883,
365043,
396081,
1307761,
1317188,
},
["Linceul de la nuit"] = {
165846,
165876,
},
["Trait du Vide"] = {
165847,
214771,
262802,
272180,
439553,
470219,
1245175,
1283530,
},
["Halètement"] = {
165851,
169714,
217745,
},
["Sort de lien éolien"] = {
165859,
},
["Fin prêt pour les raids"] = {
165860,
},
["Turog Area Trigger"] = {
165861,
},
["Aperçu de l’arène"] = {
165862,
},
["Invocation de Dionor"] = {
165863,
},
["Balayé"] = {
165865,
165868,
},
["Destruction du pont"] = {
165867,
},
["Aspiration du Vide"] = {
165871,
1281379,
},
["Choisir la mascotte à invoquer"] = {
165872,
},
["Salve d’éclairs de Vide"] = {
165874,
165875,
269282,
303627,
309812,
311046,
311576,
314149,
314763,
314771,
315916,
317507,
463104,
1239448,
1239451,
1240722,
1240735,
},
["Abandon \"Flame On\""] = {
165882,
},
["Summon - Alliance Marine 001"] = {
165883,
},
["Infernova"] = {
165884,
},
["Item - Paladin WoD PvP Retribution 2P Bonus"] = {
165886,
},
["Détermination vertueuse"] = {
165889,
},
["Summon - Alliance Marine 002"] = {
165890,
},
["Summon - Alliance Marine 003"] = {
165891,
},
["Aura de chatoipignon"] = {
165892,
},
["Summon - Alliance Marine 004"] = {
165893,
},
["Summon - Alliance Marine 005"] = {
165894,
},
["Item - Paladin WoD PvP Retribution 4P Bonus"] = {
165895,
},
["Robustesse de Cognefort"] = {
165898,
},
["Vie primordiale"] = {
165899,
},
["Couverture d’Elune"] = {
165900,
},
["Brutalité"] = {
165901,
188010,
198114,
1292193,
},
["Item - Paladin WoD PvP Protection 2P Bonus"] = {
165905,
},
["Heurt trancheterre"] = {
165907,
},
["Heurt briseterre"] = {
165908,
},
["Transport de conteneur"] = {
165913,
},
["Lancer de caisse"] = {
165915,
261779,
280146,
280213,
296745,
317747,
321404,
324786,
430535,
430537,
430542,
430543,
},
["Aura de Shinri"] = {
165916,
},
["Magnifier… Améliorer"] = {
165918,
},
["J’ai vu Solis"] = {
165919,
},
["Remove Powerup Bunny (forward cone)"] = {
165928,
},
["Exporesion"] = {
165929,
173737,
427710,
441502,
441504,
445910,
1217589,
1280006,
},
["Apprendre la spécialisation de fief : Chariots de mine"] = {
165930,
},
["Test Camera Shake Spell 1"] = {
165931,
},
["Fusée gobeline"] = {
165932,
},
["Heurt dévaste-terre"] = {
165934,
165935,
166174,
166175,
},
["Atterrissage de fusée gobeline"] = {
165936,
},
["Test Camera Shake Spell"] = {
165937,
165938,
},
["Powerup Visual - Fork - Beams (garrison)"] = {
165940,
},
["Powerup Visual - Fork - Find Valid Fork Targets (garrison), parent"] = {
165941,
},
["Powerup Visual - Fork (garrison)"] = {
165948,
178732,
178733,
},
["Racines profondes"] = {
165950,
206852,
233755,
287610,
},
["Annulation de Racines profondes"] = {
165953,
},
["Activation de fusée gobeline"] = {
165955,
},
["Jump to Powerup (Get Target) - Fork, Long, (garrison)"] = {
165958,
},
["Item - Warlock WoD PvP Demonology 4P Bonus"] = {
165967,
},
["Event - AO - PRIMITIVE - Jump to Powerup  (garrison) cooldown"] = {
165969,
},
["Item - Warlock WoD PvP Destruction 4P Bonus"] = {
165970,
189209,
},
["Lancer télékinétique"] = {
165971,
323142,
323143,
323148,
323150,
323209,
323221,
329262,
1237634,
},
["Rayon de chasseur de fantômes gobelin"] = {
165972,
},
["Magical Flying Cat"] = {
165974,
},
["Morgak's Overwatch Portal to Start"] = {
165975,
},
["Item - Mage WoD PvP Fire 2P Bonus"] = {
165977,
},
["Écrasement télékinétique"] = {
165978,
},
["Machine volante de Kimzee"] = {
165982,
166065,
},
["Monter sur la machine volante"] = {
165984,
183067,
},
["Powerup - Area Trigger - Generic - OnSpawn (garrison)"] = {
165987,
},
["Destruction de spore"] = {
165989,
165990,
},
["Trail of Flame Visual (Large)"] = {
165991,
},
["Cancel Trail of Flame Visual"] = {
165993,
},
["Item - Rogue WoD PvP 2P Bonus"] = {
165995,
},
["Cercle de runes ogre"] = {
165998,
},
["Vitesse spectrale"] = {
165999,
},
["Orbe télékinétique"] = {
166000,
166069,
},
["Item - Hunter WoD PvP 2P Bonus"] = {
166005,
},
["Droit au but !"] = {
166007,
},
["Morgak’s Overwatch Portal to End"] = {
166011,
},
["Item - Hunter WoD PvP Survival 4P Bonus"] = {
166012,
},
["Mitaines brûlantes"] = {
166013,
},
["Composté"] = {
166019,
},
["Item - Death Knight WoD PvP 2P Bonus"] = {
166020,
},
["Frappe morbide"] = {
166021,
},
["Flaming Boomspark (Cosmetic)"] = {
166023,
},
["Remise de monnaie de la Horde 10X"] = {
166025,
},
["Burninator Explodes (Cosmetic)"] = {
166026,
},
["Lueur du Vide"] = {
166027,
},
["Réparations d’objet"] = {
166030,
166153,
166156,
166460,
166481,
166487,
166507,
166509,
166513,
166520,
166526,
166529,
166531,
166574,
166578,
166582,
166586,
166589,
166593,
166599,
166600,
166606,
166611,
166619,
166739,
166744,
166764,
166770,
166788,
166796,
166800,
166801,
166900,
166905,
166909,
166915,
166980,
166985,
167089,
167096,
},
["Écrasez !"] = {
166031,
},
["Visuel de bris de sol"] = {
166042,
},
["Garrison - Construct - Power Up Control Visual"] = {
166043,
},
["Carte au trésor : vallée d’Ombrelune"] = {
166046,
170681,
},
["Carte au trésor : Gorgrond"] = {
166047,
170682,
},
["Carte au trésor : Talador"] = {
166048,
170683,
},
["Carte au trésor : flèches d’Arak"] = {
166049,
170684,
},
["Carte au trésor : Nagrand"] = {
166050,
170685,
},
["Carte au trésor : jungle de Tanaan"] = {
166051,
},
["Ride Vehicle (garrison toy)"] = {
166052,
},
["Sauter de l’avion"] = {
166053,
},
["Sujet : Crin-d’Or l’Ecorcheur"] = {
166054,
},
["Moss Filler"] = {
166055,
},
["Item - Death Knight WoD PvP Frost 4P Bonus"] = {
166056,
},
["Lancement à la roquette"] = {
166058,
},
["Summon Maraad (Blasted Lands Boss Fight)"] = {
166059,
},
["Polymorph"] = {
166060,
181752,
185255,
240134,
246597,
255349,
255350,
259150,
},
["Item - Death Knight WoD PvP Unholy 4P Bonus"] = {
166061,
},
["Marchand de mort"] = {
166062,
387223,
387235,
408376,
},
["Item - Shaman WoD PvP Restoration 4P Bonus"] = {
166063,
},
["Rivett conduit un véhicule"] = {
166064,
},
["Pinceau"] = {
166067,
294174,
},
["Machine volante de Kimzee - Rivett"] = {
166068,
},
["Elekk en peluche"] = {
166071,
168849,
},
["Summon Away Team"] = {
166072,
},
["Summon Away Team (Reverse Cast)"] = {
166073,
},
["Placement de balise"] = {
166074,
1259434,
},
["Annulation de l’invocation de déchiqueteur de Fer fonctionnel"] = {
166076,
},
["Activation de planeur"] = {
166083,
166091,
},
["Tourbillon flamboyant"] = {
166085,
396856,
},
["Vengeance de l’orage"] = {
166087,
166093,
166114,
},
["Téléportation hors du trône"] = {
166090,
},
["Garrison - Construct - Powerup - Vehicle - OnSpawn"] = {
166094,
},
["Cosmetic - Electric Explosion"] = {
166095,
166446,
282582,
},
["Item - Shaman WoD PvP Elemental 4P Bonus"] = {
166096,
},
["Powerup Visual - Fork - Find Valid Fork Targets (garrison)"] = {
166097,
},
["General Trigger 3"] = {
166098,
258229,
262886,
275069,
319987,
320792,
1300357,
1300359,
},
["Powerup Visual - Fork - Beams (garrison), Cosmetic, While NOT Moving"] = {
166099,
},
["Focalisation ancestrale"] = {
166100,
},
["Cromaug Dead - General Trigger 10"] = {
166101,
},
["A- Check if Viziers Dead (Cromaug)"] = {
166102,
166119,
},
["Item - Shaman WoD PvP Enhancement 2P Bonus"] = {
166103,
},
["Zulmork Dead - General Trigger 9"] = {
166104,
},
["A- Check if Viziers Dead (Zulmork)"] = {
166105,
166120,
},
["Vorgorsh Dead - General Trigger 9"] = {
166106,
},
["A- Check if Viziers Dead (Vorgorsh)"] = {
166107,
166121,
},
["Summon - Poison"] = {
166108,
},
["Utilisation de longue-vue"] = {
166109,
263113,
287602,
287612,
},
["Sujet : artificier Romuul"] = {
166111,
},
["Powerup Visual - Fork - Beams (garrison), While Moving"] = {
166112,
},
["Sujet : Fiona"] = {
166113,
},
["Powerup Visual - Fork - (garrison), Track State, NOT moving"] = {
166115,
},
["Sujet : Gidwin Nattes-d’Or"] = {
166116,
},
["Sujet : Tarenar Frappesoleil"] = {
166117,
},
["Cosmetic - Fiery Explosion + Nova"] = {
166124,
},
["Renfort de bassin de ponte"] = {
166125,
},
["Sujet : Roona"] = {
166126,
},
["Sujet : Shelly Hamby"] = {
166127,
},
["Tenir une balle"] = {
166129,
376312,
377111,
385275,
},
["Sujet : apprenti artificier Andren"] = {
166130,
},
["Passage au travers"] = {
166131,
166132,
},
["Cosmetic - Knockdown"] = {
166134,
166447,
},
["Sujet : Rangari Chel"] = {
166135,
},
["Sujet : redresseuse de torts Onaala"] = {
166136,
},
["Ancien brocheperle"] = {
166137,
},
["Radiance aveuglante"] = {
166138,
166139,
166140,
309398,
316996,
316997,
},
["Sujet : Rulkan"] = {
166141,
},
["Interact Spell (Freeing)"] = {
166144,
},
["Lancer de relique"] = {
166145,
354616,
354620,
354637,
354694,
354695,
354701,
},
["Brasille l’ardent"] = {
166146,
},
["Boucher"] = {
166147,
200554,
474002,
474003,
},
["Le boucher"] = {
166148,
},
["Summon Khaano 1"] = {
166151,
},
["Morph Powerup: Jump (garrison)"] = {
166152,
},
["Morph Powerup: Dash (garrison)"] = {
166154,
},
["Morph Powerup: Heal (garrison)"] = {
166155,
},
["1 Second Aura"] = {
166158,
},
["Summon Relic Bunny"] = {
166160,
166251,
},
["Stun + KB Immune"] = {
166164,
},
["Sujet : Abatha l’alchimiste"] = {
166167,
},
["Débordement de conduit de puissance"] = {
166169,
},
["Équilibre"] = {
166176,
169482,
364489,
1294856,
1294860,
1294862,
1294864,
1294889,
},
["Blocage de bouclier"] = {
166177,
},
["Defile"] = {
166182,
},
["Vengeance de Lumière"] = {
166184,
},
["Ritual of Binding: Play Scene - Into the Underpale"] = {
166190,
},
["Illusion de Reshad"] = {
166203,
},
["Rochers ogrons"] = {
166206,
166208,
166209,
},
["Briser l’illusion"] = {
166211,
166212,
},
["Libérer un prisonnier"] = {
166213,
166214,
167022,
167023,
172630,
197448,
197449,
211429,
236504,
240591,
241438,
257814,
265644,
326925,
},
["Bloodmaul Kill Credit"] = {
166215,
166217,
166258,
167102,
177659,
},
["Happy Early Arena Phase Time"] = {
166216,
},
["Neutraliser la Masse-Sanglante"] = {
166220,
166222,
},
["Armes améliorées"] = {
166221,
195777,
},
["Ruée du sanglier"] = {
166224,
166225,
166226,
166288,
239772,
239773,
239774,
239776,
},
["Canalisation de botani"] = {
166228,
},
["Soleil botani"] = {
166229,
166231,
},
["Summoned Actor Controller"] = {
166235,
166236,
166237,
},
["Zipline Stalker Visuals"] = {
166239,
},
["État de zone de l’Ombreterre"] = {
166240,
},
["Personal Phase"] = {
166243,
166254,
166256,
275195,
275198,
283674,
283694,
284681,
290300,
331052,
},
["Porter une relique"] = {
166244,
},
["Annuler phase personnelle"] = {
166245,
},
["Remise de monnaie 01 de l’Alliance 5X"] = {
166246,
},
["Remise de monnaie de l’Alliance 100X"] = {
166247,
166485,
167123,
167126,
177613,
},
["Abandon de Roona"] = {
166248,
},
["Carry Relic Bunny"] = {
166249,
},
["Portail du Broyeur-d’âmes"] = {
166250,
},
["Wave Event Killed"] = {
166257,
},
["Envoyer évènement - Salutations à l’auberge"] = {
166287,
},
["Pierre de glace"] = {
166295,
166301,
},
["Invocation d’adhérent de la griffe-noire"] = {
166297,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
